# Cyber Engine Tweaks

> **Unofficial community version for Cyberpunk 2077 1.63 Hotfix 1.** It's the official Cyber Engine Tweaks 1.25.2, the last release for that game version, with later official fixes ported back. The official project doesn't support it, so please don't report problems with it there. For any newer game version, use the [official releases](https://github.com/maximegmd/CyberEngineTweaks/releases).

[![Patreon](https://img.shields.io/badge/Patreon-donate-purple.svg)](https://www.patreon.com/tiltedphoques) [![GPLv3 license](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0) [![Discord](https://img.shields.io/discord/717692382849663036.svg?label=&logo=discord&logoColor=ffffff&color=7389D8&labelColor=6A7EC2)](https://discord.gg/Epkq79kd96)

* Bitcoin: bc1q0neujk5e8v8sc3934ajn8z8zav7hl6557fjj54
* Bitcoin Cash: qps5ze9p8fxmu4rszyxwy3g0ctlmrhvc3uqq0fzsnl
* Dogecoin: DMoReR33D87D6rYeUkyQb2BsEHJTqfBFva
* Ethereum: 0x7Cd23BE1C507Da85ABF0B05c7A3C03e6d3d0233B

## What's this?

**Cyber Engine Tweaks** is a framework giving modders a way to script mods using [Lua](https://www.lua.org/) with access to all the internal scripting features. It also comes with a [Dear ImGui](https://github.com/ocornut/imgui/tree/v1.82) to provide GUI for different mods you are using, along with console and TweakDB editor for more advanced usage. It also adds some patches for quality of life, all of which can be enabled/disabled through the settings menu or config files (requires game restart to apply).

This version works with game version 1.63 Hotfix 1 only.

### Changes from the official 1.25.2

Made in December 2026. Each fix ported back from a later official version is its own commit, with its original author; `git log v1.25.2..` lists them all.

- Mods' files work when Cyber Engine Tweaks runs through Mod Organizer 2.
- Fixes for crashes and hangs: adding a hook while the game runs, calling the original function from an override, damaged settings files, making abstract classes, `NewProxy`, and `TweakDBID`.
- Less memory lost when passing game data to and from mods.
- Overlay fixes: crashes beside other overlays, finding the game's window, and mods that load more than a few textures.
- Mods' databases can't load outside code or open other database files.
- Clearer error messages from mods, and smaller fixes.

### Current patches

| Patch      | Description     |
| :------------- | :------------------------------ |
| AMD SMT | For AMD CPUs that did not get a performance boost after CDPR's patch |
| Remove pedestrians and traffic | Removes most of the pedestrians and traffic |
| Disable Async Compute | Disables async compute, this can give a boost on older GPUs (Nvidia 10xx series for example)|
| Disable Temporal Antialiasing | Disables antialiasing, not recommended but you do what you want! |
| Skip start menu | Skips the menu asking you to press space bar to continue (Breaching...) |
| Suppress Intro Movies | Disables logos played at the beginning |
| Disable Vignette | Disables vignetting along screen borders |
| Disable Boundary Teleport | Allows players to access out-of-bounds locations |
| Disable Windows 7 VSync | Disables VSync on Windows 7 to bypass the 60 FPS limit |

### Current mod development options
| Development      | Description     |
| :------------- | :------------------------------ |
| Draw ImGui Diagnostics Window | Toggles drawing of internal ImGui diagnostics window to show what is going on behind the scenes (good for mod debugging) |
| Remove Dead Bindings | Removes bindings for mods that were not loaded |
| Enable ImGui Assertions | Enables all ImGui assertions (use this option to check mods for errors before shipping!) |
| Debug Menu | Enables the debug menus in game |
| Dump Game Options | Dumps all game options into main log file |

## Usage and configuration

[Read the wiki](https://wiki.redmodding.org/cyber-engine-tweaks/)

[Official mod examples](https://github.com/WolvenKit/cet-examples)

[Usage with Proton](https://wiki.redmodding.org/cyber-engine-tweaks/getting-started/installing/untitled)

## Contributing

If you wish to contribute to the main repo, try to follow the coding style in the code, otherwise not much to say, don't use code that is not yours unless the license is compatible with the GPLv3.

As for the wiki, please ask on discord for write permissions.

## License

This version is free software: you can redistribute it and/or modify it under the terms of the [GNU General Public License v3.0](LICENSE), with the same [additional permissions](LICENSE-EXCEPTION) as the official Cyber Engine Tweaks: it may be combined with Cyberpunk 2077, and mods that run on it may use any license.

Cyber Engine Tweaks 1.25.2, and the official changes up to and including commit `213151f`, were released under the MIT License. That notice is kept in [LICENSE-MIT](LICENSE-MIT). Third-party components keep their own licenses, listed in [ThirdParty_LICENSES](ThirdParty_LICENSES).
