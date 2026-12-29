-------------------------------------------------------------------------------------------------------
-- Preferences: the font family and where the pill was left, saved alongside the look. A factory reset
-- clears all of it. The file is still called setup.json, so what players saved before is kept.
-------------------------------------------------------------------------------------------------------
local Prefs = {
    TabOrder = {}, -- a window's title -> the names of its tabs, as the player arranged them
    Folds = {}, -- "window/tab/card" -> whether the player folded it
    FontFamily = "Gotham",
    Pill = "", -- where the minimised pill was left: "Right:0.46", or "Float:0.5:0.1"
    SoundEnabled = true,
    SoundVolume = 0.6,
}

-- What the file holds now, as far as it can be used.
local function prefsOnDisk()
    local found = {}
    pcall(function()
        for key, value in pairs(HttpService:JSONDecode(Looks.Read("setup.json"))) do
            if typeof(value) == typeof(Prefs[key]) then found[key] = value end
        end
    end)
    return found
end

-- Saves Prefs[key], or only what it holds for `part`. The rest of the file stays as it is: another script's window may
-- have written there since this one read it.
local function savePrefs(key, part)
    local all = prefsOnDisk()
    if part then
        all[key] = all[key] or {}
        all[key][part] = Prefs[key][part]
    else
        all[key] = Prefs[key]
    end
    for name, value in pairs(Prefs) do
        if all[name] == nil then all[name] = value end
    end
    Looks.Write("setup.json", all)
end

function Looks.LoadPrefs()
    for key, value in pairs(prefsOnDisk()) do Prefs[key] = value end
end

function Looks.ClearPrefs()
    Prefs.FontFamily, Prefs.Pill, Prefs.SoundEnabled, Prefs.SoundVolume, Prefs.TabOrder, Prefs.Folds = "Gotham", "", true, 0.6, {}, {}
    if typeof(delfile) ~= "function" then return Looks.Write("setup.json", Prefs) end
    pcall(function()
        for _, file in ipairs({ "setup.json", "theme.txt" }) do
            if Looks.Read(file) then delfile("FishyUI/" .. file) end
        end
    end)
end

-- The interface used to come in ten languages. SetLanguage and T are still here for scripts that call them,
-- and a language saved back then is ignored.
function Library:SetLanguage() return true end
function Library:T(key) return key == "factory_reset" and "Factory Reset" or key end

-------------------------------------------------------------------------------------------------------
-- Fonts
--
-- Weights are what a family is known to have until the engine is asked, which it is the first time the
-- Fonts page opens. Room is how much wider than Gotham the family sets, for places that have to measure.
-- Label is the size of its name on the Fonts page, where it isn't 10: some faces draw small.
-------------------------------------------------------------------------------------------------------
Looks.Families = {
    { Name = "Gotham", Font = Enum.Font.Gotham, Weights = { 400, 500, 700, 900 } },
    { Name = "Builder", Font = Enum.Font.BuilderSans },
    { Name = "Roboto", Font = Enum.Font.Roboto },
    { Name = "Nunito", Font = Enum.Font.Nunito, Label = 11 },
    { Name = "Ubuntu", Font = Enum.Font.Ubuntu },
    { Name = "Source", Font = Enum.Font.SourceSans, Label = 12 },
    { Name = "Titillium", Font = Enum.Font.TitilliumWeb, Label = 12 },
    { Name = "Josefin", Font = Enum.Font.JosefinSans, Label = 11 },
    { Name = "Oswald", Font = Enum.Font.Oswald, Label = 12 },
    { Name = "Merriweather", Font = Enum.Font.Merriweather, Room = 1.08 },
    { Name = "Fredoka", Font = Enum.Font.FredokaOne, Weights = { 400 } },
    { Name = "Mono", Font = Enum.Font.RobotoMono, Room = 1.12 },
}
for _, entry in ipairs(Looks.Families) do
    entry.Family = Font.fromEnum(entry.Font).Family
    entry.Weights = entry.Weights or { 400, 700 }
    Looks.Fonts[entry.Name] = entry
end

Looks.Weights = { [100] = "Thin", [200] = "ExtraLight", [300] = "Light", [400] = "Regular", [500] = "Medium", [600] = "SemiBold", [700] = "Bold", [800] = "ExtraBold", [900] = "Heavy" }

function Looks.Face(entry, weight)
    return Font.new(entry.Family, Enum.FontWeight[Looks.Weights[math.clamp(math.floor(weight / 100 + 0.5), 1, 9) * 100]])
end

-- Asks the engine which weights a family really has. Yields; false when it can't say.
function Looks.LearnWeights(entry)
    if entry.Learned then return true end
    local ok, info = pcall(function() return TextService:GetFamilyInfoAsync(entry.Family) end)
    if not ok or typeof(info) ~= "table" or typeof(info.Faces) ~= "table" then return false end
    local found, list = {}, {}
    for _, face in pairs(info.Faces) do
        local weight = typeof(face.Weight) == "EnumItem" and face.Weight.Value or tonumber(face.Weight)
        if weight and Looks.Weights[weight] and not found[weight] then
            found[weight] = true
            table.insert(list, weight)
        end
    end
    if #list == 0 then return false end
    table.sort(list)
    entry.Weights, entry.Learned = list, true
    return true
end

-- Sets the faces everything is written in from the look, or from the font a script or the setup chose.
-- Titles and buttons are two steps bolder than the rest. True when something changed.
local function applyFonts()
    local look = Looks.Current
    local entry = Looks.Fonts[look.font or Prefs.FontFamily] or Looks.Families[1]
    local weight = look.set.Weight or 500
    local bold = math.min(900, weight + 200)
    local id = entry.Name .. weight
    Library.FontFamily = entry.Name
    if Fonts.Id == id then return false end
    Fonts.Id = id
    Fonts.Bold, Fonts.Medium = Looks.Face(entry, bold), Looks.Face(entry, weight)
    Fonts.Mono = if entry.Name == "Mono" then Fonts.Bold else FONT_MONO
    Fonts.Room = (entry.Room or 1) * (1 + math.max(0, bold - 700) / 200 * 0.08)
    Library.Scheme.Font, Looks.Synced.Font = Fonts.Bold, Fonts.Bold
    return true
end

function Library:SetFontFamily(name)
    local look = Looks.Current
    if look.font and not self:_mayRestyle() then return true end -- the player's own look keeps its font
    Prefs.FontFamily = (Looks.Fonts[name] or Looks.Families[1]).Name
    savePrefs("FontFamily")
    if look.font then
        look.font = nil
        Looks.Save()
    end
    if applyFonts() then Shape.Apply() end
    applyTheme()
    return true
end
