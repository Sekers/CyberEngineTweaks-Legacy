# 0002: `main` and the tags

**Decision:** work goes on `main`: the official 1.25.2 with fixes ported back. The tag `v1.25.2`
marks the official 1.25.2 that `main` starts from, locked by a ruleset against updates and
deletion. Each release gets a tag `v1.25.2.1-community`, `v1.25.2.2-community`, and so on.

**Decided:** the project owner: the release tags on 2026-12-17, `main` and the locked tag in place
of an official branch on 2026-12-18.

**Built:** yes, but no release is tagged yet ([0007](0007-source-only-for-now.md)).

**Why:**

- CET takes its version from the nearest git tag, through `git describe --tags`, and mods read it.
  A release's tag that starts with `v1.25.2` keeps the version mods see at 1.25.2, and the suffix
  tells this version's releases apart from the official one.
- `main` is the name GitHub, tools, and people expect for the main line. A repository only for game
  1.63 needs no game version in its branch names.
- The tag already marks exactly the official 1.25.2, so a locked branch beside it would only repeat
  it. Comparing against the tag, and downloading its code, work the same on GitHub.

**Options set aside:**

- `game-1.63-hf1-community` and `game-1.63-hf1-official`, the names on the owner's fork, where they
  had to stand apart from `master`, for game 2.x.
- An official branch beside the tag: the same commit twice.

**Look again if:** a second line of releases is needed, such as one built on another official
version.
