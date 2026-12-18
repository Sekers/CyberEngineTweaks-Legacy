# Libraries

The libraries CET builds with, where a version or a license matters to this version
([0005](../decisions/0005-libraries.md), [0007](../decisions/0007-source-only-for-now.md)).

## mimalloc

**From source** (mimalloc's tags 3.4.3 to 3.7.2 and 2.2.4 to 2.5.5, read 2026-12-17): commit
`8b7781a5`, "fix aliased mi_malloc_size/mi_malloc_usable_size" (2026-07-31), moved both functions
into the part of `src/alloc-override.c` that's built only when mimalloc overrides malloc.
`mimalloc.h` still declares them.

- Missing without the override: 3.4.4 to 3.5.4, and 2.4.4 to 2.5.2.
- Back: 3.6.0 and 2.5.3 define them outside that part again.

**Measured** (2026-12-17, xmake 3.1.3, MSVC 14.51): xmake's `mimalloc` package builds without the
override, and TiltedCore calls `mi_malloc_size`, so the build failed to link against 3.5.3
(`LNK2001: unresolved external symbol mi_malloc_size`). It links against 3.6.1, the pin.

xmake took 3.5.3 because its list of packages was out of date: it never refreshes it by itself.
`xmake repo --update` does.

## spdlog

**Measured** (2026-12-18): this version built with spdlog 1.17.0, which bundles fmt 12.1, with no
code change and no warning, in a release build that treats warnings as errors. In game 1.63, CET's
main log, its console log, the game's script log, and a mod's own log all wrote as before, with no
errors.

**From source** (spdlog 1.11.0's and 1.17.0's headers, compared without whitespace, 2026-12-18), in
what CET uses:

- The rotating file sink, which writes CET's and the mods' logs: it writes and rotates the same way,
  and only gained methods CET doesn't call.
- The file helper: the same, but for a guard that skips writing with no open file, which fixes a
  crash when the disk is full.
- `base_sink`, which CET's console sink builds on, and the logger's levels, flushing, and sinks:
  reformatted only.
- The registry: lookup and registration are the same. Since 1.17, setting a new default logger
  no longer removes the old default from the registry, so spdlog's own console logger stays
  registered, unused, after CET makes its main logger the default. CET never lists, drops, or writes
  to it.
- The log pattern: `%!`, the function's name, is the same. `%z`, the UTC offset, was rewritten for
  Windows, and printed the same offset in game.
- Mods' messages are logged as an argument to a fixed `"{}"` pattern in both versions, so braces in
  them can't break the log.

The official project has kept spdlog 1.11.0 since 2023, with no recorded reason.

## ImGui

**From source** (the official project's history): its move to ImGui 1.91.1 (`13e6fab`, 2024-10-24)
needed a follow-up, `dea67f4`, "Updated ImGui sol bindings for API breaking changes", which keeps
the older functions mods call as stand-ins for the new ones. One of its comments reads "KEEPING SO
AMM DOESN'T BREAK". Mods for game 1.63 were written for ImGui 1.88, which this version keeps.

## TiltedCore

**From source** (2026-12-17): TiltedCore's `LICENSE` reads "Copyright (c) 2019 Tilted Phoques. All
Rights Reserved." CET's `LICENSE-EXCEPTION` grants permissions for Cyberpunk 2077 and for mods,
and nothing for TiltedCore.

- CET uses it in 59 source files: its containers (`TiltedPhoques::Vector` in 312 places, `Map`,
  `UniquePtr`) on its own allocator, which runs on mimalloc; its scratch and stack allocators; its
  locked objects (`Lockable`, `Locked`); and its `TaskQueue` and `Signal`.
- It's compiled into CET's DLL, not shipped as a file of its own.
- xmake's `tiltedcore` package fetches its source from its owner's GitHub repository,
  `tiltedphoques/TiltedCore`, at a tag checked by its SHA-256.
