-- Probe for the community version's fixes, in a loaded save: each check writes one line,
-- key=value, to this mod's log and to CET's console. The abstract class check runs last, since
-- it crashes the game when the fix doesn't hold.

local function note(key, value)
    local line = key .. "=" .. tostring(value)
    print("[nilprobe] " .. line)
    pcall(function() spdlog.info(line) end)
end

local function vec(v)
    if v == nil then return "nil" end
    local ok, s = pcall(function() return string.format("%s,%s,%s,%s", v.x, v.y, v.z, v.w) end)
    return ok and s or tostring(v)
end

local overrideCalls = 0
local returnNil = false
local nilBudget = 0
local gameNil = 0
local attached = false
local armElapsed = 0
local armed = false
local memberTargets = {
    { class = "HUDManager", func = "GetCurrentTargetID", calls = 0, nils = 0, budget = 3 },
    { class = "ProgressBarSimpleWidgetLogicController", func = "GetFullSize", calls = 0, nils = 0, budget = 3 },
    { class = "InventoryItemDisplay", func = "GetShapeSize", calls = 0, nils = 0, budget = 3 },
}
local reportElapsed = 0

-- The first n - 1 of n values, nils included, without table.unpack, which LuaJIT may lack.
local function withoutLast(n, first, ...)
    if n <= 1 then return end
    return first, withoutLast(n - 1, ...)
end

registerForEvent("onInit", function()
    local ok, err = pcall(function()
        Override("Vector4", "EmptyVector", function(wrapped)
            overrideCalls = overrideCalls + 1
            return nil
        end)
    end)
    note("override_registered", ok and "yes" or ("fail:" .. tostring(err)))
    -- A class's static function that returns a struct; nil only during the probe's own call.
    local ok3, err3 = pcall(function()
        Override("DefaultTransition", "GetUpVector", function(wrapped)
            overrideCalls = overrideCalls + 1
            if returnNil then return nil end
            if nilBudget > 0 then
                nilBudget = nilBudget - 1
                gameNil = gameNil + 1
                note("game_call_nil", gameNil)
                return nil
            end
            return wrapped()
        end)
    end)
    note("override2_registered", ok3 and "yes" or ("fail:" .. tostring(err3)))
    -- Member functions the game calls in play, each returning a struct: nil for the game's first
    -- three calls once armed, the real result otherwise.
    for _, t in ipairs(memberTargets) do
        local okT, errT = pcall(function()
            Override(t.class, t.func, function(self, ...)
                local n = select("#", ...)
                local args = { ... }
                local wrapped = args[n]
                t.calls = t.calls + 1
                if armed and t.budget > 0 then
                    t.budget = t.budget - 1
                    t.nils = t.nils + 1
                    note("member_nil", t.class .. "." .. t.func .. " #" .. t.nils)
                    return nil
                end
                return wrapped(withoutLast(n, ...))
            end)
        end)
        note("member_override", t.class .. "." .. t.func .. " " .. (okT and "yes" or ("fail:" .. tostring(errT))))
    end
    pcall(function()
        Observe("PlayerPuppet", "OnGameAttached", function(self)
            attached = true
            note("player_attached", "yes")
        end)
    end)
end)

-- Once V is in the world, the game's next three calls get nil from the override.
local function arm(delta)
    if armed then
        reportElapsed = reportElapsed + delta
        if reportElapsed >= 10 then
            reportElapsed = 0
            local parts = {}
            for _, t in ipairs(memberTargets) do
                table.insert(parts, t.func .. " calls " .. t.calls .. " nils " .. t.nils)
            end
            note("member_report", table.concat(parts, "; "))
        end
        return
    end
    if not attached then return end
    armElapsed = armElapsed + delta
    if armElapsed < 15 then return end
    armed = true
    nilBudget = 3
    note("armed", "the game's next 3 calls get nil; calls so far " .. overrideCalls)
end

local ran = false
local elapsed = 0

registerForEvent("onUpdate", function(delta)
    arm(delta)
    if ran then return end
    local player = Game.GetPlayer()
    if not player then
        elapsed = 0
        return
    end
    elapsed = elapsed + delta
    if elapsed < 10 then return end
    ran = true

    note("game_calls_before", overrideCalls)

    -- An override that returns nil for a struct: the empty struct, no crash.
    local ok1, v1 = pcall(function() return GetSingleton("Vector4"):EmptyVector() end)
    note("t1_singleton", ok1 and vec(v1) or ("error:" .. tostring(v1)))
    local ok1b, v1b = pcall(function() return Vector4.EmptyVector() end)
    note("t1_type", ok1b and vec(v1b) or ("error:" .. tostring(v1b)))
    note("t1_override_calls", overrideCalls)
    local before = overrideCalls
    local ok1c, v1c = pcall(function() return DefaultTransition.GetUpVector() end)
    note("t1c_class_passthrough", (ok1c and vec(v1c) or ("error:" .. tostring(v1c))) .. " calls+" .. (overrideCalls - before))
    returnNil = true
    before = overrideCalls
    local ok1d, v1d = pcall(function() return DefaultTransition.GetUpVector() end)
    returnNil = false
    note("t1d_class_nil", (ok1d and vec(v1d) or ("error:" .. tostring(v1d))) .. " calls+" .. (overrideCalls - before))

    -- nil for a required struct: the empty struct, so a length of 0, no error.
    local ok2, len = pcall(function() return GetSingleton("Vector4"):Length(nil) end)
    note("t2_nil_required", ok2 and tostring(len) or ("error:" .. tostring(len)))
    local ok2b, len2 = pcall(function() return GetSingleton("Vector4"):Length(Vector4.new(3, 4, 0, 0)) end)
    note("t2_control", ok2b and tostring(len2) or ("error:" .. tostring(len2)))

    -- A module that failed runs again on the next require(), failing again with its error.
    local a1, e1 = pcall(require, "bad")
    local a2, e2 = pcall(require, "bad")
    note("t4_first", tostring(a1) .. ":" .. tostring(e1))
    note("t4_second", tostring(a2) .. ":" .. tostring(e2))

    -- An abstract class's new() with properties: nil, no crash.
    note("t5_start", "AIActionHelperTask.new with properties")
    local ok5, obj = pcall(function() return AIActionHelperTask.new({ m_initialized = true }) end)
    note("t5_abstract_new", ok5 and tostring(obj) or ("error:" .. tostring(obj)))

    note("done", "yes")
end)
