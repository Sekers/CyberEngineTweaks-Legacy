# Fixes in game

What the fixes this version carries did in game 1.63 Hotfix 1, beyond the Mod Organizer 2 changes
([MO2](mod-organizer-2.md)).

**Checked** 2026-12-17, measured: this version at the code of `c259f95`, on a clean copy of game
1.63 Hotfix 1 through Mod Organizer 2 2.5.2, with 22 mods for game 1.63 beside it. The probe mod was
[`nilprobe`](../../tests/probes/README.md). The checks ran at the main menu, and the override check
in the world, in a loaded save.

## Results

| Check | Result |
| --- | --- |
| nil for a required struct: `GetSingleton("Vector4"):Length(nil)` | `0`, no error: an empty struct. A real vector gave `5`, as it should |
| A module that failed, loaded again: `require("bad")` twice, where `bad.lua` raises an error | It ran again: its error was logged twice, once for each `require` |
| An abstract class's `new()` with properties: `AIActionHelperTask.new({ m_initialized = true })` | `nil`, and no crash |
| An override that returns nil for a struct, called by the game: `HUDManager.GetCurrentTargetID`, which returns an `EntityID` | The game called it when V scanned. The override returned nil to its first three calls, and the game ran on and called it six more times. No crash |

Notes:

- CET's `require` logs a module's error and returns nil. It doesn't raise, so a mod sees `nil` both
  times, but the module's code runs again.
- **From source:** without `f5e1eb5`, the code after the ported memory changes (`05af742`, from
  the official `a3176de`) copies the struct from a null pointer when an override returns nil for
  it, and crashes ([game 1.63](game-1-63.md#function-results)). That build wasn't run here.

## What overrides reach

**Measured** the same day: overrides of static script functions, `Vector4.EmptyVector` and
`DefaultTransition.GetUpVector`, never ran: not when Lua called the function itself, and not while
V walked, sprinted, and jumped, when the game's movement code calls `GetUpVector`. Each counted
0 calls. An override of a member function, `HUDManager.GetCurrentTargetID`, ran for the game's own
calls. So a check of what an override returns has to use a member function the game calls.

## Not shown in game

- nil for an optional struct or `script_ref` before other arguments, which the ported memory
  changes shifted by one argument: the fix (`f5e1eb5`) is read and built, not run.
- Memory freed: the Variants and structs `75aa80f` frees, and the result memory `4bd5125` clears.
  Nothing visible in game shows either.

## The ported memory changes

The official memory changes (`a3176de`, in the official 1.37.1, ported as `05af742`), with
`7b2cbd9` (ported as `224cd3f`), broke mods in 2025, mostly through nil (the official project's
issue #1038). The follow-ups `75aa80f`, `f5e1eb5`, and `4bd5125` restore 1.25.2's handling.

- **Left:** objects that only 1.25.2's leaks kept alive, inside a struct a game function returns or
  a `script_ref` argument. No case is known.
- The 22 mods ran with no errors in CET's or their own logs.
- **If mods break** through these changes, the fallback is to drop `05af742` and `224cd3f`, with
  the three follow-ups built on them, `75aa80f`, `f5e1eb5`, and `4bd5125`, and adapt the later
  commits that change the same code, such as `b026009` and `9bc4db1`. That goes back to 1.25.2's
  memory handling and its leaks.
