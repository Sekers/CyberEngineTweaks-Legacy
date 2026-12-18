# Testing in game 1.63

How this version's in-game checks are run: on a copy of game 1.63 Hotfix 1 kept only for tests,
through Mod Organizer 2 (MO2), so a test never changes the game you play. The checks behind the
[research](../research/README.md) ran this way, with MO2 2.5.2.

## The setup

1. **A clean copy of game 1.63 Hotfix 1,** with no mods in its folder. Its
   `bin\x64\Cyberpunk2077.exe` has file version 3.0.72.54038, and SHA-256
   `f6ec84511e8cecc24d32f6d3f32b606f0a303855cb68af0b90335d7e0ad59859`.
2. **An MO2 instance for that copy,** with a profile for tests. The instance used here loads
   `version.dll` (CET's loader) and `winmm.dll` (RED4ext's) as forced libraries for
   `Cyberpunk2077.exe`.
3. **This version as an MO2 mod:** `xmake package` writes `package\`, laid out like the game folder.
   Copy its contents into a new mod folder in the instance, and turn the mod on in the test profile.
4. **The probe mods,** from [`tests/probes`](../../tests/probes/README.md), each as a mod of its
   own, laid out the same way.
5. **CET's overlay key,** before the first launch: with no key bound, CET's first-time setup window
   takes all input. In MO2's overwrite folder, create
   `bin\x64\plugins\cyber_engine_tweaks\bindings.json`:

   ```json
   {
       "cet": {
           "overlay_key": 54043195528445952
       }
   }
   ```

   That binds the key left of 1. The value packs up to four Windows virtual-key codes, 16 bits each,
   the first key in the top 16 bits (`VKBindings::EncodeVKCodeBind` in `src/VKBindings.cpp`): one key
   is its code shifted left by 48, here `0xC0 << 48`. A second key's code is shifted left by 32, so
   Ctrl and then a key with code `K` is `(0x11 << 48) | (K << 32)`.

## Before each run

- **Back up the game's saves and settings:** `<Saved Games>\CD Projekt Red\Cyberpunk 2077` and
  `%LOCALAPPDATA%\CD Projekt Red\Cyberpunk 2077`. Game 1.63 and game 2.x share both.
  - Game 1.63 rewrites `UserSettings.json` in its own format at its first start: a 2.x file of
    version 154 became version 106, with 119 of its 342 options gone (measured 2026-12-17).
  - A profile's own saves (`LocalSaves`) didn't take effect in the instance used here: the game
    listed the real saves folder. So game 1.63 sees, and can write to, the saves you play with.
- **Put both back afterwards,** before game 2.x runs again.

## A run

1. Start the game from MO2. At the first start of an exe from a new folder, Windows' firewall may
   ask whether the game may use the network. While that prompt is up, it stays in front, and keys
   don't reach the game.
2. To load a save, use **Load Game** and pick a 1.63 save. **Continue** loads the newest save, which
   may be a 2.x one: game 1.63 refuses it with "Unable to load save data. The file was saved on a
   newer version of the game."
3. Close the game normally, then read the results in MO2's overwrite folder, under
   `bin\x64\plugins\cyber_engine_tweaks\`: `cyber_engine_tweaks.log`, `scripting.log` (the console),
   `gamelog.log`, and each mod's `mods\<mod>\<mod>.log`. Some lines are written only when the game
   exits.
4. Record what ran and what it showed in the [research](../research/README.md), and say what
   wasn't tried.
