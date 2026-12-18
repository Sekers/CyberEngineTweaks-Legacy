# 0004: What gets ported, and how

**Decision:** fixes from later official versions are ported one commit at a time, with
`git cherry-pick -x`, keeping their authors, and judged by what they do in game 1.63 Hotfix 1. New
features, and anything that changes how existing 1.63 mods look or behave, are left out unless the
owner asks for them. When a port changes what 1.25.2 does on game 1.63, a follow-up commit of our
own puts 1.25.2's behavior back, as long as the port's fix still holds.

**Decided:** the project owner, 2026-12-17.

**Built:** yes: 30 official commits ported, with our follow-ups
([what they did in game](../research/fixes-in-game.md)).

**Why:**

- 1.25.2 is known to work on game 1.63. Later official code was written and tested for game 2.x,
  so a commit that applies cleanly can still be wrong here.
- Some ports changed what 1.25.2 does in ways that break mods on game 1.63, and our follow-ups put
  it back ([fixes in game](../research/fixes-in-game.md)). The ported memory changes stopped turning
  nil into a struct, which crashed or broke mods that passed or returned nil for one: `f5e1eb5`
  restores it, and `75aa80f` and `4bd5125` put back what 1.25.2 frees and clears. `143383d` loads a
  module again after it failed, as 1.25.2 did before the port for circular requires, and `9bc4db1`
  completes the port for abstract classes.
- A change of our own, "Set up Lua once", was dropped and never reached this repository: game 1.63
  loads its scripts once, before TweakDB, so it isn't needed there
  ([game 1.63](../research/game-1-63.md)).
- Players chose to stay on game 1.63 with the mods they have, so this version fixes what's broken
  and leaves the rest as they know it.

**Left out for now, with why:**

- `7745e25`, the cursor loop: its correction, `16557fe`, needs game 2.x.
- `5ad09c0` and `61bd621`, a TweakDB crash: they need the SDK's `UpsizeFlatDataBufferToMax`, which
  the community SDK ([0006](0006-the-community-sdk.md)) could carry.
- `0e4d8cd`, a newer ASI loader that fixes a crash of the game's error reporter, and `7aca66d`,
  ImGui's mouse position when the render resolution differs from the window's.
- New features: ImGui 1.91 ([0005](0005-libraries.md)), docking, the new window, Arabic text, and
  JIT.
- Anything only for game 2.x, the mod.io fix included.

**Options set aside:**

- Merging the official `master`: it's for game 2.x.
- Porting only the Mod Organizer 2 changes: known crashes and leaks would stay.

**Look again if:** a mod for game 1.63 needs one of the features left out, or a left-out fix turns
out to matter on game 1.63.
