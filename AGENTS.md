# CET for Cyberpunk 2077 Legacy (1.63 Hotfix 1): guidance for AI agents

**Everything on this branch is for one game version: Cyberpunk 2077 1.63 Hotfix 1** (exe file
version 3.0.72.54038). It's the final Legacy version, the last one before game 2.0, and it gets no
more patches. Players choose to stay on it, so this version of Cyber Engine Tweaks (CET) is for
them.

- Judge every change by what it does in game 1.63 Hotfix 1. That something works on game 2.x, or
  that the official CET has it, doesn't show that it works here.
- Don't add support for another game version, and don't move anything to 2.x.

This branch, `game-1.63-hf1-community`, is unofficial. It's the official CET 1.25.2, the last
release for that game version, with later official fixes ported back.

## Branches and tags

| Name | What it is |
| --- | --- |
| `master` | A copy of the official project's `master`, for the newest game. Never commit to it. |
| `game-1.63-hf1-official` | The official 1.25.2, the same commit as the tag `v1.25.2`. Locked. |
| `game-1.63-hf1-community` | 1.25.2 and our changes. Work goes here, or on a short-lived branch from it. |
| `v1.25.2.1-community`, `v1.25.2.2-community`, ... | One tag for each release of this version. |

- Never merge `master` into this branch: it's for game 2.x. Port single commits.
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
  checked out. A release build treats warnings as errors.
- GitHub builds each push, with `.github/workflows/build.yml`.
- `xmake.lua` takes `usedhashes.kark` and `tweakdbstr.kark` from WolvenKit 8.10.0, the same files as
  in the official 1.25.2. Newer ones are for game 2.x.
- A build that passes says nothing about the game. Say plainly what was tried in game 1.63, and what
  wasn't.

## License

- This version is under the [GPLv3](LICENSE) with the official project's
  [additional permissions](LICENSE-EXCEPTION). Keep [LICENSE-MIT](LICENSE-MIT): the official code
  up to `213151f` was released under it.
- Only add code whose license is compatible with the GPLv3, and list each library the build links in
  [ThirdParty_LICENSES](ThirdParty_LICENSES).

## Rules

- Commit, push, tag, or publish a release only when the owner says so, for that commit or release.
- Always call this version unofficial, and never send its problems to the official project.
- No personal data in public files: for local paths, use placeholders such as `<game folder>`.
