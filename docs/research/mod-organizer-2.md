# Mod Organizer 2

How CET handles mods' files when the game runs through Mod Organizer 2 (MO2), which serves files
from its own folders through a virtual file system.

**Checked** 2026-12-17, measured: a clean copy of game 1.63 Hotfix 1 through MO2 2.5.2 (usvfs
0.5.6.1), in a profile with nothing else installed, at the main menu, one launch each. The probe
mod was [`mo2probe`](../../tests/probes/README.md), installed as an MO2 mod of its own.

## The official 1.25.2

CET loaded the probe mod from MO2's folder, and its `onInit` and `onOverlayOpen` ran.

- Worked: `require` of the mod's own files, `io.open` and `io.lines` for reading, `loadfile`, and
  `dofile`.
- Failed: writing a new file, with "Invalid argument", which also left `os.rename` nothing to
  rename.
- `db` answered queries, but no database file was written anywhere.
- `dir` named a file MO2 keeps in its overwrite folder by a path climbing out of the game folder,
  `..\..\..\..\..\..\..\..\overwrite\...`.

So under MO2, 1.25.2 fails on what a mod writes and on `dir`. The official change below also starts
mods later, after MO2's files are there, but 1.25.2's earlier start didn't keep this mod from
loading.

## This version

With this version (the code of `c259f95`) in its place, everything above worked:

- the new file, its rename, and the mod's `db.sqlite3` went to MO2's overwrite folder
- `dir` named each file plainly
- a path outside the mod's folder was still refused
- CET's log said "CET launched with MO2."

**From source:** the change is the official project's pull request #877, commits `ad1438f`,
`548aeea`, `5371080`, and `ac08c10`, all from October 2023, ported as `be75576` to `e0ff7ab`.

## Mods for game 1.63 together

**Measured** the same day, the same setup: 22 mods from a game 1.63 setup managed by Vortex, each
copied into MO2 as a mod of its own, with this version in place of the official 1.25.2. All four CET
mods (Native Settings UI, BetterLootMarkers, Simple Flashlight, and Metro System) loaded with no
errors. RED4ext 1.15.0 loaded the six RED4ext plugins among them, and redscript 0.5.14 compiled
their scripts. A 1.63 save loaded and played, and the overlay opened, showing BetterLootMarkers'
window.
