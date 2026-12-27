-------------------------------------------------------------------------------------------------------
-- Telemetry: live session and network numbers shown by the bubble. Samples once a second;
-- listeners registered with OnTick run right after each sample.
-------------------------------------------------------------------------------------------------------
local Telemetry = {
    SessionStart = os.clock(),
    Fps = 0,
    Ping = nil,
    Region = "--",
    Listeners = {},
    Running = false,
}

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

function Telemetry.Start()
    if Telemetry.Running then return end
    Telemetry.Running = true

    -- The player's country/region as Roblox reports it. The server's region isn't visible to clients.
    task.spawn(function()
        local player = Players.LocalPlayer
        if not player then return end
        local ok, code = pcall(function() return LocalizationService:GetCountryRegionForPlayerAsync(player) end)
        if ok and typeof(code) == "string" and code ~= "" then Telemetry.Region = code end
    end)

    local function sample()
        Telemetry.Ping = readPingMs()
        for _, listener in ipairs(Telemetry.Listeners) do
            Library:SafeCallback(listener)
        end
    end

    local frames, elapsed = 0, 0
    Library:GiveSignal(RunService.Heartbeat:Connect(function(dt)
        frames += 1
        elapsed += dt
        if elapsed < 1 then return end
        Telemetry.Fps = math.floor(frames / elapsed + 0.5)
        frames, elapsed = 0, 0
        sample()
    end))
    task.defer(sample)
end
