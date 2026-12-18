set_xmakever("2.7.2")

set_languages("cxx20")
set_arch("x64")

add_rules("mode.debug","mode.releasedbg", "mode.release")
add_rules("plugin.vsxmake.autoupdate")
add_rules("c.unity_build")

add_cxflags("/bigobj", "/MP")
add_defines("RED4EXT_STATIC_LIB", "UNICODE", "_UNICODE", "_CRT_SECURE_NO_WARNINGS")

local vsRuntime = "MD"

if is_mode("debug") then
    add_defines("CET_DEBUG")
    set_symbols("debug")
    set_optimize("none")
    set_warnings("all")
    set_policy("build.optimization.lto", false)

    vsRuntime = vsRuntime.."d"
elseif is_mode("releasedbg") then
    add_defines("CET_DEBUG")
    set_symbols("debug")
    set_optimize("fastest")
    set_warnings("all")
    set_policy("build.optimization.lto", true)

    vsRuntime = vsRuntime.."d"
elseif is_mode("release") then
    add_defines("NDEBUG")
    set_symbols("hidden")
    set_strip("all")
    set_optimize("fastest")
    set_runtimes("MD")
    set_warnings("all", "error")
    set_policy("build.optimization.lto", true)
end

set_runtimes(vsRuntime);

add_requireconfs("*", { configs = { debug = is_mode("debug"), lto = not is_mode("debug"), shared = false, vs_runtime = vsRuntime } })

-- Each library is pinned to its newest release without a bug that gets in our way, and moved on
-- deliberately, with a test in game 1.63. ImGui and spdlog stay as 1.25.2 has them: mods call ImGui
-- directly, and the official versions since 1.25.2 keep spdlog 1.11.0 too. xmake-requires.lock pins
-- what these libraries use in turn.
set_policy("package.requires_lock", true)

add_requires("spdlog 1.11.0")
add_requires("nlohmann_json 3.12.0")
add_requires("hopscotch-map 2.4.0")
add_requires("minhook 1.3.4")
add_requires("mem 1.0.0")
add_requires("tiltedcore 0.2.9")
add_requires("sqlite3 3.55.0+0")
add_requires("xbyak 7.06")
add_requires("stb 2026.03.18")
add_requires("sol2 3.5.0", { configs = { includes_lua = false } })
add_requires("openrestry-luajit v2.1-20230119", { configs = { gc64 = true } })
-- mimalloc 3.4.4 to 3.5.4 leave out mi_malloc_size, which TiltedCore calls, unless mimalloc
-- overrides malloc. 3.6.0 has it again.
add_requireconfs("tiltedcore.mimalloc", { version = "3.6.1", override = true, configs = { rltgenrandom = true } })

local imguiUserConfig = path.absolute("src/imgui_impl/imgui_user_config.h")
add_requires("imgui v1.88-docking", { configs = { wchar32 = true, freetype = true, user_config = imguiUserConfig } })

target("RED4ext.SDK")
    set_kind("static")
    set_group("vendor")
    add_files("vendor/RED4ext.SDK/src/**.cpp")
    add_headerfiles("vendor/RED4ext.SDK/include/**.hpp")
    add_includedirs("vendor/RED4ext.SDK/include/", { public = true })
    on_install(function() end)

target("cyber_engine_tweaks")
    add_defines("WIN32_LEAN_AND_MEAN", "NOMINMAX", "WINVER=0x0601", "SOL_ALL_SAFETIES_ON", "SOL_LUAJIT=1", "SOL_EXCEPTIONS_SAFE_PROPAGATION", "SPDLOG_WCHAR_TO_UTF8_SUPPORT", "SPDLOG_WCHAR_FILENAMES", "SPDLOG_WCHAR_SUPPORT", "IMGUI_USER_CONFIG=\""..imguiUserConfig.."\"") -- WINVER=0x0601 == Windows 7xmake
    set_pcxxheader("src/stdafx.h")
    set_kind("shared")
    set_filename("cyber_engine_tweaks.asi")
    add_files("src/**.cpp")
    add_headerfiles("src/**.h", "build/CETVersion.h")
    add_includedirs("src/", "build/")
    add_syslinks("User32", "Version", "d3d11")
    add_packages("spdlog", "nlohmann_json", "minhook", "hopscotch-map", "imgui", "mem", "sol2", "tiltedcore", "sqlite3", "openrestry-luajit", "xbyak", "stb")
    add_deps("RED4ext.SDK")
    add_configfiles("src/CETVersion.h.in")

    on_package(function(target)
        import("net.http")

        os.rm("package/*")

        -- The names for game 1.63, from WolvenKit 8.10.0: the same files as in the official 1.25.2. Its main branch has game 2.x's.
        os.mkdir("package/bin/x64/plugins/cyber_engine_tweaks/tweakdb")
        http.download("https://github.com/WolvenKit/WolvenKit/raw/309ee322c13345b1c8a2afb5d3069999f224a75d/WolvenKit.Common/Resources/usedhashes.kark", "package/bin/x64/plugins/cyber_engine_tweaks/tweakdb/usedhashes.kark")
        http.download("https://github.com/WolvenKit/WolvenKit/raw/309ee322c13345b1c8a2afb5d3069999f224a75d/WolvenKit.Common/Resources/tweakdbstr.kark", "package/bin/x64/plugins/cyber_engine_tweaks/tweakdb/tweakdbstr.kark")

        os.mkdir("package/bin/x64/plugins/cyber_engine_tweaks/scripts")
        os.cp("scripts/*", "package/bin/x64/plugins/cyber_engine_tweaks/scripts")

        os.mkdir("package/bin/x64/plugins/cyber_engine_tweaks/fonts")
        os.cp("fonts/*", "package/bin/x64/plugins/cyber_engine_tweaks/fonts")

        os.cp("vendor/asiloader/*", "package/bin/x64/")

        os.cp("LICENSE", "package/bin/x64/")
        os.cp("LICENSE-EXCEPTION", "package/bin/x64/")
        os.cp("LICENSE-MIT", "package/bin/x64/")
        os.cp("ThirdParty_LICENSES", "package/bin/x64/plugins/cyber_engine_tweaks/ThirdParty_LICENSES")

        os.cp(target:targetfile(), "package/bin/x64/plugins/")
    end)
    on_install(function(target)
        cprint("${green bright}Installing Cyber Engine Tweaks ..")
        assert(os.isdir("$(installpath)"), format("The path in your configuration doesn't exist or isn't a directory.\n\tUse the follow command to set install path:\n\txmake f --installpath=%s", [["C:\Program Files (x86)\Steam\steamapps\common\Cyberpunk 2077\bin\x64\plugins"]]))
        os.cp(target:targetfile(), "$(installpath)")
        cprint("Cyber Engine Tweaks installed at: ${underline}%s", "$(installpath)")
    end)

option("installpath")
    set_default("installpath")
    set_showmenu(true)
    set_description("Set the path to install cyber_engine_tweaks.asi to.", "e.g.", format("\t-xmake f --installpath=%s", [["C:\Program Files (x86)\Steam\steamapps\common\Cyberpunk 2077\bin\x64\plugins"]]))
