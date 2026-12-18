# 0007: Source only for now

**Decision:** until TiltedCore's license allows handing out builds that include it, this version is
published as source only: no built releases, and no GitHub build. GitHub Actions is off for this
repository.

**Decided:** the project owner, 2026-12-17 and 2026-12-18.

**Built:** yes.

**Why:**

- CET's build compiles TiltedCore into its DLL, and TiltedCore's license says "All Rights Reserved"
  (checked 2026-12-17, [libraries](../research/libraries.md#tiltedcore)). CET's additional
  permissions cover only the game and mods, so only TiltedCore's owner can allow others to hand out
  a build that contains it.
- Each run of the GitHub build uploads the built CET as a download that anyone signed in to GitHub
  can get, which is the same as publishing a release.
- The source can be public: TiltedCore isn't in it. xmake fetches it from its owner's GitHub when
  building, as the official project's `BUILD.md` has everyone do, and building it for your own use
  hands nothing out.

**Options set aside:**

- Building every push but uploading only for release tags: no release can be tagged yet, and a
  wrong condition would publish the DLL.
- Replacing TiltedCore: it's used in about 400 places in 59 files, and the change would take this
  version far from the official one, making later ports harder.
- Publishing built releases now: they aren't ours to hand out.

**Look again if:** TiltedCore's owner allows it, or puts TiltedCore under a license that does.
