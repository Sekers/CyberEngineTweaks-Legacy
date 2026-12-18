# Game 1.63

What game 1.63 Hotfix 1's exe does in the places the ported fixes depend on.

**Checked** 2026-12-17, from source: the exe of game 1.63 Hotfix 1 (file version 3.0.72.54038), in
Ghidra 12.2's full analysis. Nothing here ran in game.

## Scripts and TweakDB

- 1.63 loads its scripts once, synchronously, at the engine start's "Scripts" step, and a failed
  load ends the game.
- TweakDB loads later, in a job named "BaseGameEngine/Initialization/LoadTweakDB".

So a change of our own drafted for this version, "Set up Lua once", isn't needed on 1.63, and was
dropped ([0004](../decisions/0004-what-gets-ported.md)).

## Function results

- The caller owns a game function's result: neither native nor scripted calls destroy it, and out
  parameters are moved into the caller's memory.
- `CClass::CreateInstance` allocates every class, script structs included, from the class's
  `GetAllocator()`.
- A script class's `Assign` from a null source reads its properties at null plus their offsets.
  That's the crash when an override returns nil for a struct and nothing turns the nil into an
  empty struct first ([fixes in game](fixes-in-game.md)).

These are what the follow-ups that clear a function's result before the call (`4bd5125`) and take
nil for a struct again (`f5e1eb5`) rest on.
