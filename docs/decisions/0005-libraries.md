# 0005: Libraries

**Decision:** each library in `xmake.lua` is pinned to its newest release without a bug that gets
in the way: usually the newest stable release, otherwise the release before it, or a prerelease
that fixes the bug, with the reason in a comment beside the pin. `xmake-requires.lock` locks what
those libraries use in turn. A newer release is tried, and the pin moves once the build and a check
in game 1.63 pass. ImGui stays at 1.88.

**Decided:** the project owner: the rule on 2026-12-17, ImGui staying and spdlog moving to 1.17.0
on 2026-12-18.

**Built:** yes. mimalloc is at 3.6.1 and spdlog at 1.17.0
([libraries](../research/libraries.md)).

**Why:**

- Pins keep every build the same, and a newer release gets in only after a check, so a library's
  release can't break the build or the game unnoticed. Unpinned, the build broke when xmake took
  mimalloc 3.5.3, which leaves out a function TiltedCore calls
  ([libraries](../research/libraries.md#mimalloc)).
- Newer releases carry fixes, so the pins don't stay on 1.25.2's versions for their own sake.
  spdlog 1.11.0 was kept only because the official project keeps it, with no recorded reason; 1.17.0
  built without a change, and its logs wrote as before in game 1.63
  ([libraries](../research/libraries.md#spdlog)).
- ImGui is the exception: mods call it through CET's Lua bindings, and newer ImGui releases change
  functions they call. The official project's move to ImGui 1.91.1 needed a follow-up that kept
  older calls working ([libraries](../research/libraries.md#imgui)). Mods for game 1.63 were written
  for 1.88 and use nothing newer, so moving up would bring risk and no gain to them.

**Options set aside:**

- The newest release of each library at every build: the build changes under you, as mimalloc's
  did.
- Freezing every library at 1.25.2's versions: fixes in them never arrive.
- Moving ImGui up now: it means porting the official update with its binding changes, and testing
  popular 1.63 mods, for no gain to them.

**Look again if:** a library has a new release (try it), or a mod for game 1.63 needs a newer ImGui.
