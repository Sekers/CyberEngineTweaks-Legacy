# Research

What was checked about game 1.63 Hotfix 1, the tools around it, the libraries CET builds with, and
the fixes ported to this version, one note per subject.

## Writing a note

- Say what was checked, when, and on which versions: the game's, CET's (a commit or a tag), and each
  tool's.
- Label each finding with how it's known:
  - **Measured:** run and observed, in game or on a PC.
  - **From source:** read in code, linked or named with its version or commit.
  - **From documentation:** with the page named and the date read.
  - **Unverified:** an assumption or a secondhand report.
- Say what a result doesn't establish.
- Use placeholders for local paths, such as `<game folder>`, and keep personal data out.

## Notes

| Note | Subject |
| --- | --- |
| [game-1-63.md](game-1-63.md) | What game 1.63's exe does that the ported fixes depend on: when scripts and TweakDB load, and who owns a function's result |
| [mod-organizer-2.md](mod-organizer-2.md) | How the official 1.25.2 and this version handle mods' files under Mod Organizer 2, and mods for game 1.63 running together |
| [fixes-in-game.md](fixes-in-game.md) | What the fixes this version carries did in game 1.63, what overrides can reach, and what's left to show |
| [libraries.md](libraries.md) | mimalloc, spdlog, ImGui, and TiltedCore: the versions, what changed, and TiltedCore's license |
