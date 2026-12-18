# 0006: The community SDK

**Decision:** `vendor/RED4ext.SDK` follows the branch `game-1.63-hf1-community` of the owner's
RED4ext.SDK fork: upstream's `046877f9`, its last commit for game 1.63, with upstream's later
`<string>` fix (`c60d4306`), an `<bit>` include, and an AGENTS.md. SDK fixes go there, not into
this repository. On that fork, `046877f9` itself is the branch `game-1.63-hf1-official`, locked.

**Decided:** the project owner, 2026-12-17.

**Built:** yes.

**Why:**

- `046877f9` doesn't compile with current MSVC: `CString.hpp` uses `std::string` without
  `<string>`, and `Scripting/Stack-inl.hpp` uses `std::bit_cast` without `<bit>`. Older compilers
  included them some other way. With both, all 35 of its source files compile with MSVC 14.44 and
  14.51 (measured 2026-12-17).
- Upstream's later commits describe game 2.x's layouts and addresses, so moving to them isn't an
  option for game 1.63.
- A branch of its own keeps SDK fixes apart from CET's, reviewable on their own, and usable by other
  projects for game 1.63.

**Options set aside:**

- Fixing the SDK's headers inside this repository: the fixes would be tied to CET, and lost on the
  next submodule update.
- Including the missing headers through a compiler option, such as `/FI`: it hides the SDK's
  problem instead of fixing it.

**Look again if:** the community SDK moves to a repository of its own, or a port needs more from
the SDK, such as the TweakDB fix ([0004](0004-what-gets-ported.md)).
