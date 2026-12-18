# CET for Cyberpunk 2077 Legacy (1.63 Hotfix 1): guidance for AI agents

**Everything in this repository is for one game version: Cyberpunk 2077 1.63 Hotfix 1** (exe file
version 3.0.72.54038). It's the final Legacy version, the last one before game 2.0, and it gets no
more patches. Players choose to stay on it, so this version of Cyber Engine Tweaks (CET) is for
them.

- Judge every change by what it does in game 1.63 Hotfix 1. That something works on game 2.x, or
  that the official CET has it, doesn't show that it works here.
- Don't add support for another game version, and don't move anything to 2.x.

This repository, `CyberEngineTweaks-Legacy`, is unofficial. Its `main` is the official CET 1.25.2,
the last release for that game version, with later official fixes ported back.

## Where things are

| Path | What it holds |
| --- | --- |
| `src/` | CET's code |
| `scripts/`, `fonts/` | Shipped beside CET: Lua libraries for mods, and the overlay's fonts |
| `vendor/` | The community RED4ext.SDK, as a submodule, and the ASI loader shipped beside CET |
| `docs/decisions/` | One record per decision: what, why, and the options set aside ([README](docs/decisions/README.md)) |
| `docs/research/` | What was checked about game 1.63, its tools, the libraries, and the ported fixes ([README](docs/research/README.md)) |
| `docs/development/` | How to test in game 1.63 ([README](docs/development/README.md)) |
| `tests/probes/` | Probe mods for the in-game checks, run by hand, never built or shipped ([README](tests/probes/README.md)) |

## Branches and tags

| Name | What it is |
| --- | --- |
| `main` | 1.25.2 and our changes. Work goes here, or on a short-lived branch from it. |
| `v1.25.2` | The official 1.25.2 that `main` starts from. Locked. |
| `v1.25.2.1-community`, `v1.25.2.2-community`, ... | One tag for each release of this version. |

- Port single commits from the official repository,
  `https://github.com/maximegmd/CyberEngineTweaks`, added as a remote such as `upstream`. Never
  merge its `master`: it's for game 2.x.
- CET takes its version from the nearest git tag, and mods read it. So a release's tag has to start
  with `v1.25.2`, and has to exist before the release is built.

## Porting a fix

- Use `git cherry-pick -x`, one commit for each fix, so it keeps its author and names the original.
- When you change anything to make it fit, say what in a last line of the commit message:
  `[Community version: ...]`.
- A commit that applies cleanly can still be wrong here. Check each of these:
  - **What it was written on.** Compare the files it changes with the official version it comes
    from, for earlier changes it relies on.
  - **What came after it.** Look for later official commits that correct it.
  - **What 1.25.2 does in the same place,** such as what it frees. 1.25.2 is known to work on game
    1.63, and the later code only on 2.x.
  - **What it calls in the game.** Addresses, and functions found by hash, are for game 2.x.
- Leave out new features, and anything that changes how existing 1.63 mods look or behave, unless
  the owner asks for it.
- Keep `vendor/RED4ext.SDK` on the community version of the SDK for game 1.63 Hotfix 1: the branch
  `game-1.63-hf1-community` of the owner's fork, which is upstream's `046877f9` with fixes ported
  back. Fix the SDK there, not in this repository.
- Add each change that players or mod authors can notice to the list in [README.md](README.md).

## Building and checking

- `xmake f -y -m release`, then `xmake`, then `xmake package`, on Windows, with the submodules
  checked out. From a shell where xmake picks MinGW, such as Git Bash, add `--plat=windows`. A
  release build treats warnings as errors.
- This repository's GitHub build, `.github/workflows/build.yml`, is turned off for now, so pushes
  aren't built there. Each run uploads the built CET as a download, and the build includes
  TiltedCore, whose license says "All Rights Reserved". Permission to hand out builds that include
  it isn't settled yet. Once it is, the build may be turned back on, for built releases.
- `xmake.lua` takes `usedhashes.kark` and `tweakdbstr.kark` from WolvenKit 8.10.0, the same files as
  in the official 1.25.2. Newer ones are for game 2.x.
- A build that passes says nothing about the game. Say plainly what was tried in game 1.63, and what
  wasn't. Test in game as [Testing in game 1.63](docs/development/testing-in-game.md) says, and
  record the results in `docs/research/`.

## Libraries

- Pin each library in `xmake.lua` to its newest release with no bug that gets in the way. That's
  usually the newest stable release. When that one has such a bug, use the release before it, or a
  prerelease that fixes it, and say why in a comment beside the pin.
- `xmake-requires.lock` locks what those libraries use in turn. Keep every entry: a fresh machine
  needs them all.
- When a library has a newer release, try it, and move the pin once the build and a check in game
  1.63 pass. xmake doesn't refresh its list of releases by itself: run `xmake repo --update`
  first.
- Keep ImGui at 1.88: mods call it through CET's Lua bindings, and a newer ImGui changes functions
  they call. Moving up means porting the official update with its binding changes, which keep
  older calls working, and testing popular 1.63 mods.

## License

- This version is under the [GPLv3](LICENSE) with the official project's
  [additional permissions](LICENSE-EXCEPTION). Keep [LICENSE-MIT](LICENSE-MIT): the official code
  up to `213151f` was released under it.
- Only add code whose license is compatible with the GPLv3, and list each library the build links in
  [ThirdParty_LICENSES](ThirdParty_LICENSES).

## Rules

- Read a decision's record in `docs/decisions/` before changing what it covers, and record each new
  decision there, as its [README](docs/decisions/README.md) says. A decision the owner hasn't
  answered is marked "proposed", and nothing builds on it until they do.
- Findings about game 1.63, its tools, the libraries, and the ported fixes go in `docs/research/`,
  labeled with how they're known, as its [README](docs/research/README.md) says.
- Commit, push, tag, or publish a release only when the owner says so, for that commit or release.
- Always call this version unofficial, and never send its problems to the official project.
- No personal data in public files: for local paths, use placeholders such as `<game folder>`.
