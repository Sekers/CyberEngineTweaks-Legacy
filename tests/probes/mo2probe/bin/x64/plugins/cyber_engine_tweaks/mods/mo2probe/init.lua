-- Probe for CET under MO2: each check writes one line, key=value, to results.txt in this
-- mod's folder, to the mod's own log, and to CET's console.

local lines = {}

local function note(key, value)
    local line = key .. "=" .. tostring(value)
    table.insert(lines, line)
    print("[mo2probe] " .. line)
    pcall(function() spdlog.info(line) end)
end

local function flush(name)
    local f, err = io.open(name, "w")
    if not f then
        print("[mo2probe] flush " .. name .. " failed: " .. tostring(err))
        return
    end
    f:write(table.concat(lines, "\n"), "\n")
    f:close()
end

note("init", "ran")
note("version", type(GetVersion) == "function" and GetVersion() or "n/a")

local okReq, helper = pcall(require, "helper")
note("require_helper", okReq and type(helper) == "table" and helper.value or ("fail:" .. tostring(helper)))

local okSub, inner = pcall(require, "sub/inner")
note("require_sub", okSub and type(inner) == "table" and inner.value or ("fail:" .. tostring(inner)))

local data, dataErr = io.open("data.txt", "r")
if data then
    note("read_data", data:read("*l"))
    data:close()
else
    note("read_data", "fail:" .. tostring(dataErr))
end

local okLines, linesErr = pcall(function()
    local n = 0
    for _ in io.lines("data.txt") do n = n + 1 end
    return n
end)
note("io_lines", okLines and linesErr or ("fail:" .. tostring(linesErr)))

local okLoad, chunk = pcall(loadfile, "chunk.lua")
if okLoad and type(chunk) == "function" then
    note("loadfile", chunk())
else
    note("loadfile", "fail:" .. tostring(chunk))
end

local okDo, doValue = pcall(dofile, "chunk.lua")
note("dofile", okDo and doValue or ("fail:" .. tostring(doValue)))

local okDir, entries = pcall(dir, ".")
if okDir and type(entries) == "table" then
    local names = {}
    for _, e in ipairs(entries) do
        table.insert(names, tostring(e.name) .. "|" .. tostring(e.relativePath) .. "|" .. tostring(e.type))
    end
    table.sort(names)
    note("dir", #names .. ":" .. table.concat(names, ","))
else
    note("dir", "fail:" .. tostring(entries))
end

local okSubDir, subEntries = pcall(dir, "sub")
if okSubDir and type(subEntries) == "table" then
    local names = {}
    for _, e in ipairs(subEntries) do table.insert(names, tostring(e.name)) end
    table.sort(names)
    note("dir_sub", #names .. ":" .. table.concat(names, ","))
else
    note("dir_sub", "fail:" .. tostring(subEntries))
end

local w, wErr = io.open("written.txt", "w")
if w then
    w:write("written by mo2probe\n")
    w:close()
    note("write", "ok")
else
    note("write", "fail:" .. tostring(wErr))
end

local r, rErr = io.open("written.txt", "r")
if r then
    note("readback", r:read("*l"))
    r:close()
else
    note("readback", "fail:" .. tostring(rErr))
end

local okRen, renA, renB = pcall(os.rename, "written.txt", "renamed.txt")
note("rename", okRen and (tostring(renA) .. "/" .. tostring(renB)) or ("fail:" .. tostring(renA)))

local outside, outsideErr = io.open("../../cyber_engine_tweaks.log", "r")
note("outside_refused", outside == nil and ("yes:" .. tostring(outsideErr)) or "no")
if outside then outside:close() end

local okDb, dbErr = pcall(function()
    db:exec("CREATE TABLE IF NOT EXISTS probe (v TEXT)")
    db:exec("INSERT INTO probe VALUES ('x')")
    local count = 0
    for row in db:nrows("SELECT v FROM probe") do count = count + 1 end
    return count
end)
note("db", okDb and ("rows:" .. tostring(dbErr)) or ("fail:" .. tostring(dbErr)))

flush("results.txt")

registerForEvent("onInit", function()
    note("onInit", "ran")
    flush("results.txt")
end)

registerForEvent("onOverlayOpen", function()
    note("onOverlayOpen", "ran")
    flush("results.txt")
end)
