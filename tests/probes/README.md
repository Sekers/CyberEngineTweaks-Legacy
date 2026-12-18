# Probe mods

CET Lua mods that check this version's fixes in game 1.63. They're installed and run by hand, as
[Testing in game 1.63](../../docs/development/testing-in-game.md) describes, and the build neither
compiles nor packages them. Each folder is laid out like the game folder, so it can be added to Mod
Organizer 2 as a mod of its own.

Each probe writes one `key=value` line per check to its own log, `mods\<probe>\<probe>.log`, and
to CET's console, `scripting.log`.

## `mo2probe`

Mods' files under Mod Organizer 2 ([research](../../docs/research/mod-organizer-2.md)). Its checks
run as soon as CET loads it, and it adds a line when `onInit` and `onOverlayOpen` come. It also
writes its lines to `results.txt` in its own folder.

| Key | This version | The official 1.25.2 |
| --- | --- | --- |
| `require_helper`, `require_sub` | `helper-ok`, `inner-ok` | the same |
| `read_data`, `io_lines`, `loadfile`, `dofile` | `data-ok`, `2`, `chunk-ok`, `chunk-ok` | the same |
| `dir`, `dir_sub` | each file named plainly | a file in MO2's overwrite folder named by a path climbing out of the game folder |
| `write`, `readback`, `rename` | `ok`, `written by mo2probe`, `true/` | `fail:: Invalid argument` for the first two, and `nil/Argument oldPath is invalid! ('written.txt')` |
| `outside_refused` | `yes` | `yes` |
| `db` | `rows:1`, and `db.sqlite3` in MO2's overwrite folder | `rows:1`, but no database file anywhere |

## `nilprobe`

The fixes for nil, failed modules, and abstract classes ([research](../../docs/research/fixes-in-game.md)).
Its checks run 10 seconds after the game first has a player, which game 1.63 has at the main menu
too. It also overrides three member functions that return a struct, and once V is in the world,
returns nil to the game's first three calls of each, logging every 10 seconds how often the game
called them.

| Key | This version |
| --- | --- |
| `t2_nil_required`, `t2_control` | `0`, `5` |
| `t4_first`, `t4_second` | `true:nil` both, with the module's error logged twice |
| `t5_abstract_new` | `nil`, with no crash |
| `member_nil`, `member_report` | `HUDManager.GetCurrentTargetID` gets nil when V scans, and the game runs on |
| `t1_*`, `t1c_*`, `t1d_*` | the override count stays `0`: overrides of static functions don't run, so these show only that |

The `member_report` lines show which of the three functions the game called during a run.
