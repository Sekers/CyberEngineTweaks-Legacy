# 0001: A repository of its own

**Decision:** the community version lives in this repository, `CyberEngineTweaks-Legacy`, not on a
branch of a GitHub fork of the official project. The owner's fork of the official project stays,
for pull requests to it.

**Decided:** the project owner, 2026-12-18.

**Built:** yes.

**Why:**

- Players can find it. GitHub's repository search leaves forks out unless the search asks for
  them (from documentation: GitHub's "Searching in forks", read 2026-12-18).
- Pull requests land here. On a fork, a new pull request targets the upstream repository by
  default (GitHub community discussion #11729), which would send this version's changes to the
  official project, which doesn't support game 1.63.
- Problems are reported here. Issues are off by default on a fork.
- One repository, one purpose. The fork's `master` serves pull requests to the official project,
  for game 2.x, and this repository serves game 1.63.
- Porting doesn't need a fork: fixes are cherry-picked from the official repository added as a
  remote, and keep their authors either way ([0004](0004-what-gets-ported.md)).
- Long-lived forks with their own users and releases usually get a repository of their own:
  Valkey, OpenTofu, NeoForge, yt-dlp, mpv, and LibreOffice aren't GitHub forks (checked through
  GitHub's API, 2026-12-18).
- The name is the official repository's, plus "Legacy", the name players use for game 1.63
  Hotfix 1, so a search for CyberEngineTweaks finds it.

**Options set aside:**

- The fork, with the community branch as its default: hidden from search, its pull requests
  aimed at the official project, and its default branch serving two purposes. GitHub doesn't
  document which upstream branch its "Sync fork" button would merge into that branch.
- Making the fork leave GitHub's fork network: the owner would lose the fork that pull requests to
  the official project come from, and it can't be undone.
- An organization for Legacy projects: it pays off with a second Legacy repository or a
  co-maintainer. Transferring a repository later keeps its issues and stars and redirects its
  links (from documentation: GitHub's "About repository transfers").
- Other names: `CP77Legacy-CyberEngineTweaks` reads less naturally, `cyber-engine-tweaks-legacy`
  may be missed by a search for CyberEngineTweaks, and `CET-Legacy` is too generic.

**Look again if:** a second Legacy repository or a co-maintainer comes along, or the official
project starts keeping versions for game 1.63.
