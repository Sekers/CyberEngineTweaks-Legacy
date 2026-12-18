# 0003: License

**Decision:** this version is under the GPLv3, with the official project's additional permissions
in `LICENSE-EXCEPTION`. `LICENSE-MIT` stays, for the official code up to `213151f`, which was
released under it. `ThirdParty_LICENSES` lists each library the build links.

**Decided:** the project owner, 2026-12-17.

**Built:** yes.

**Why:**

- The official project moved from the MIT License to the GPLv3 after commit `213151f`. Fixes ported
  from later official versions are under the GPLv3, so this version, which carries them, is too.
- The MIT License asks that its notice be kept with the code it covers, which is most of 1.25.2.
- The official project's two additional permissions keep the same terms for players and mod
  authors: CET may be combined with Cyberpunk 2077, and mods that run on it may use any license.

**Options set aside:**

- The MIT License for the whole version: it can't carry fixes from the GPLv3 versions.
- The GPLv3 without the additional permissions: it would treat the game and mods differently from
  the official project, for no gain.

**Look again if:** the official project changes its license again.
