-------------------------------------------------------------------------------------------------------
-- Sound: one family of short, soft taps and chimes, all in the same key (D, without its sharp edges) and made by
-- the few lines below, so there is nothing to download and nothing borrowed. Each one is computed the first time it is
-- heard and kept as a small file. Where files can't be written, Roblox's own click stands in.
--
-- How loud each one is was set by measuring it (tools/sound.sh): what repeats lies far below what happens once, and
-- what happens once is about equally loud.
-------------------------------------------------------------------------------------------------------
local SoundService, voiceSounds, applySoundPrefs
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
SoundService = service("SoundService")
local CLICK_ASSET = "rbxasset://sounds/electronicpingshort.wav"
local RATE = 22050

Prefs.SoundEnabled = true
Prefs.SoundVolume = 0.6

-- Volume, how far two in a row may differ, the least time between two, the speed of the stand-in, and the notes. A
-- note: when it starts (ms), its pitch and where that goes (Hz), how long it takes to come and to fade (ms), its
-- level, and how much breath is in it. The starts follow the motion they go with.
local VOICES = {
    Hover = { 0.11, 0.05, 0.05, 2.6, { 0, 1175, 1175, 2, 7, 1, 0.5 } },
    Tick = { 0.17, 0.03, 0.035, 2.3, { 0, 880, 840, 1, 8, 1, 0.35 } },
    End = { 0.22, 0.02, 0.08, 0.8, { 0, 220, 165, 2, 22, 1, 0.3 } },
    Press = { 0.42, 0.02, 0, 1.9, { 0, 587, 540, 1, 18, 1, 0.45 }, { 0, 294, 280, 2, 24, 0.5, 0 } },
    ToggleOn = { 0.29, 0.01, 0, 1.65, { 0, 587, 587, 2, 26, 0.7, 0.3 }, { 60, 880, 880, 2, 48, 1, 0.1 } },
    ToggleOff = { 0.29, 0.01, 0, 1.12, { 0, 880, 880, 2, 24, 0.7, 0.3 }, { 60, 587, 580, 2, 44, 1, 0.1 } },
    Tab = { 0.3, 0.02, 0, 0.72, { 0, 700, 1500, 45, 40, 0, 0.9 }, { 20, 440, 440, 3, 42, 1, 0.1 } },
    Open = { 0.31, 0, 0, 0.95, { 0, 294, 294, 6, 70, 0.7, 0.15 }, { 45, 440, 440, 6, 80, 0.8, 0 }, { 95, 587, 587, 6, 110, 1, 0 } },
    Close = { 0.3, 0, 0, 0.66, { 0, 587, 587, 5, 50, 0.8, 0.15 }, { 45, 440, 440, 5, 60, 0.8, 0 }, { 95, 294, 290, 5, 90, 1, 0 } },
    Lift = { 0.22, 0.02, 0, 1.4, { 0, 440, 587, 4, 24, 1, 0.3 } },
    Drop = { 0.36, 0.02, 0, 1.0, { 0, 294, 235, 1, 34, 1, 0.5 }, { 0, 587, 560, 1, 14, 0.4, 0.2 } },
    Deploy = { 0.28, 0, 0, 1.35, { 0, 587, 587, 3, 60, 1, 0.2 }, { 70, 740, 740, 3, 90, 1, 0 } },
    Ask = { 0.33, 0, 0, 1.2, { 0, 587, 587, 5, 110, 1, 0.1 }, { 0, 880, 880, 5, 90, 0.6, 0 } },
    Notify = { 0.27, 0, 0.15, 1.2, { 0, 880, 880, 4, 100, 0.8, 0.1 }, { 90, 1175, 1175, 4, 160, 1, 0 } },
    Success = { 0.29, 0, 0.15, 1.3, { 0, 587, 587, 4, 80, 0.7, 0.1 }, { 80, 880, 880, 4, 90, 0.8, 0 }, { 160, 1175, 1175, 4, 170, 1, 0 } },
    Warning = { 0.26, 0, 0.15, 0.9, { 0, 740, 740, 4, 70, 1, 0.1 }, { 130, 740, 740, 4, 130, 1, 0.1 } },
    Error = { 0.28, 0, 0.15, 0.75, { 0, 440, 440, 4, 80, 0.9, 0.2 }, { 110, 311, 306, 4, 150, 1, 0.1 } },
}

-- The notes as a sound file: each a soft mallet, a tone with two fainter ones above it that die away sooner, and
-- breath, which is noise around its pitch.
-- Waits now and then, so no frame has to do more than a part of it.
local function render(voice)
    local length = 0
    for i = 5, #voice do length = math.max(length, voice[i][1] + voice[i][4] + voice[i][5] * 6) end
    local count, seed, peak, done = math.ceil(length / 1000 * RATE), 7, 0, 0
    local mix, sin, step = table.create(count, 0), math.sin, math.pi * 2 / RATE
    for i = 5, #voice do
        local note = voice[i]
        local start, rise, fall = math.floor(note[1] / 1000 * RATE), note[4] / 1000 * RATE, note[5] / 1000 * RATE
        local to, off, level, breath, long = note[3], note[2] - note[3], note[6], note[7], note[4] > 30
        local turn, low, band, env = 0, 0, 0, 1
        local fades, bends = math.exp(-1 / fall), math.exp(-1 / (rise + fall))
        for at = 1, math.min(count - start, math.ceil(rise + fall * 6)) do
            local now = 1
            if at < rise then now = 0.5 - 0.5 * math.cos(math.pi * at / rise) else env *= fades end
            now *= env
            off *= bends
            turn += (to + off) * step
            seed = (seed * 16807) % 2147483647
            local pull, soft = (to + off) * step * 1.5, now * now
            low += pull * band
            band += pull * (seed / 1073741823.5 - 1 - low - 0.9 * band)
            local value = mix[start + at] + now * (level * (sin(turn) + soft * 0.2 * sin(turn * 2) + soft * soft * 0.07 * sin(turn * 3.01)) + breath * band * (long and 1 or soft))
            mix[start + at] = value
            peak = math.max(peak, math.abs(value))
            done += 1
            if done % 2500 == 0 then task.wait() end
        end
    end
    local file = buffer.create(44 + count * 2)
    buffer.writestring(file, 0, "RIFF    WAVEfmt                     data")
    for place, value in pairs({ [4] = 36 + count * 2, [16] = 16, [20] = 65537, [24] = RATE, [28] = RATE * 2, [32] = 1048578, [40] = count * 2 }) do buffer.writeu32(file, place, value) end
    for i, value in ipairs(mix) do
        buffer.writei16(file, 42 + i * 2, math.floor(value / peak * 23000 * math.min(1, (count - i) / 100)))
    end
    return buffer.tostring(file)
end

local lastPlayed, making
voiceSounds, lastPlayed, making = {}, {}, {}

local function voiceSound(name)
    local existing = voiceSounds[name]
    if existing and existing.Parent then return existing end
    local voice = VOICES[name]
    local own = carriedPicture(THEME_FILE_FOLDER .. "/s1_" .. name .. ".wav", function() return render(voice) end)
    if Library.Unloaded then return end -- while it was computed
    local sound = New("Sound", {
        Name = "FishyUI_" .. name,
        SoundId = own or CLICK_ASSET,
        RollOffMaxDistance = 0,
    }, SoundService)
    sound:SetAttribute("Speed", own and 1 or voice[4])
    voiceSounds[name] = sound
    return sound
end

-- Plays a UI voice. Silently does nothing when sound is off or the asset failed to load.
-- Assigns the upvalue declared in 03_core.lua rather than shadowing it with a new local.
function playSound(name, pitch)
    -- After an unload a stray callback would otherwise mint a fresh Sound that nothing ever cleans up.
    if not Library.SoundEnabled or Library.Unloaded or Library.SoundVolume == 0 then return end
    local voice = VOICES[name]
    if not voice then return end
    local now = os.clock()
    if now - (lastPlayed[name] or 0) < voice[3] then return end
    lastPlayed[name] = now
    task.spawn(pcall, function()
        if making[name] then return end
        making[name] = true
        local sound = voiceSound(name)
        making[name] = nil
        -- No two in a row are quite the same, as with anything that is really tapped.
        sound.Volume = voice[1] * Library.SoundVolume * (1 - voice[2] * 4 * math.random())
        sound.PlaybackSpeed = sound:GetAttribute("Speed") * (pitch or 1) * (1 + voice[2] * (math.random() * 2 - 1))
        sound.TimePosition = 0
        sound:Play()
    end)
end

Library.SoundEnabled = true
Library.SoundVolume = 0.6

function Library:SetSoundEnabled(enabled)
    self.SoundEnabled = enabled == true
    Prefs.SoundEnabled = self.SoundEnabled
    savePrefs()
end

function Library:SetSoundVolume(volume)
    self.SoundVolume = math.clamp(tonumber(volume) or 0.6, 0, 1)
    Prefs.SoundVolume = self.SoundVolume
    savePrefs()
end

function Library:PlaySound(name)
    playSound(name)
end

function applySoundPrefs()
    Library.SoundEnabled = Prefs.SoundEnabled ~= false
    Library.SoundVolume = tonumber(Prefs.SoundVolume) or 0.6
end
end
