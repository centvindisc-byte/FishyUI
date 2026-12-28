-------------------------------------------------------------------------------------------------------
-- Telemetry: live session and network numbers shown by the pill. Samples once a second; listeners
-- registered with OnTick run right after each sample. Frames are only counted while something that shows
-- the frame rate is on screen, so an open or closed menu runs nothing per frame.
-------------------------------------------------------------------------------------------------------
local Telemetry = {
    SessionStart = os.clock(),
    Fps = 0,
    Ping = nil,
    Region = "--",
    Listeners = {},
    Running = false,
}

do
function Telemetry.Strength(ping)
    if not ping or ping <= 0 then return 0 end
    if ping <= L.PingGood then return 3 end
    if ping <= L.PingFair then return 2 end
    return 1
end

function Telemetry.StrengthColor(strength)
    if strength >= 3 then return Glass.Accent end
    if strength == 2 then return Glass.Warning end
    return Glass.Danger
end

-- 00:12:45
function Telemetry.Clock(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%02d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds % 3600 / 60), seconds % 60)
end

function Telemetry.OnTick(callback)
    table.insert(Telemetry.Listeners, callback)
end

function Telemetry.Tell()
    for _, listener in ipairs(Telemetry.Listeners) do
        Library:SafeCallback(listener)
    end
end

local function readPing()
    local ok, value = pcall(function() return service("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
    if ok and typeof(value) == "number" and value > 0 then return value end
    local player = Players.LocalPlayer
    if player then
        local okPing, seconds = pcall(player.GetNetworkPing, player)
        if okPing and typeof(seconds) == "number" and seconds > 0 then return seconds * 1000 end
    end
    return nil
end

function Telemetry.Start()
    if Telemetry.Running then return end
    Telemetry.Running = true

    -- The player's country/region as Roblox reports it. The server's region isn't visible to clients.
    task.spawn(function()
        local player = Players.LocalPlayer
        if not player then return end
        local ok, code = pcall(function() return service("LocalizationService"):GetCountryRegionForPlayerAsync(player) end)
        if ok and typeof(code) == "string" and code ~= "" then Telemetry.Region = code end
    end)

    local function tick()
        if Library.Unloaded then return end
        Telemetry.Ping = readPing()
        Telemetry.Tell()
        Telemetry.Timer = task.delay(1, tick)
    end
    task.defer(tick)
end

-- Counts frames for as long as `wanted(what)` says somebody shows them. The first figure comes after a
-- quarter of a second, before a readout has faded in, then one every second.
local fpsWanted, fpsConnection = {}, nil
function Telemetry.CountFrames(what, wanted)
    fpsWanted[what] = wanted or nil
    if next(fpsWanted) == nil then
        if fpsConnection then fpsConnection:Disconnect() end
        fpsConnection = nil
    elseif not fpsConnection then
        local frames, elapsed, every = 0, 0, 0.25
        fpsConnection = RunService.Heartbeat:Connect(function(dt)
            frames += 1
            elapsed += dt
            if elapsed < every then return end
            Telemetry.Fps = math.floor(frames / elapsed + 0.5)
            frames, elapsed = 0, 0
            if every < 1 then
                every = 1
                Telemetry.Tell()
            end
        end)
    end
end

function Telemetry.Stop()
    table.clear(fpsWanted)
    if fpsConnection then fpsConnection:Disconnect() end
    fpsConnection = nil
    if Telemetry.Timer then task.cancel(Telemetry.Timer) end
    Telemetry.Timer = nil
end
end
