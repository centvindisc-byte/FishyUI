-------------------------------------------------------------------------------------------------------
-- Preferences: the font family, and which setup steps to skip. Saved alongside the theme choice so
-- a returning user drops straight into the interface. A factory reset clears all of it.
-------------------------------------------------------------------------------------------------------
local PREFS_FILE = THEME_FILE_FOLDER .. "/setup.json"

local Prefs = {
    FontFamily = "Gotham",
    SkipTheme = false,
    SkipFont = false,
    Pill = "", -- where the minimised pill was left: "Right:0.46", or "Float:0.5:0.1"
}

local function savePrefs()
    if typeof(writefile) ~= "function" then return end
    pcall(function()
        if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
            makefolder(THEME_FILE_FOLDER)
        end
        writefile(PREFS_FILE, HttpService:JSONEncode(Prefs))
    end)
end

local function loadPrefs()
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return end
    pcall(function()
        if not isfile(PREFS_FILE) then return end
        local decoded = HttpService:JSONDecode(readfile(PREFS_FILE))
        if typeof(decoded) ~= "table" then return end
        for key, value in pairs(decoded) do
            if typeof(value) == typeof(Prefs[key]) then Prefs[key] = value end
        end
    end)
end

local function clearPrefs()
    Prefs.FontFamily, Prefs.SkipTheme, Prefs.SkipFont = "Gotham", false, false
    Prefs.Pill = ""
    if typeof(delfile) == "function" and typeof(isfile) == "function" then
        pcall(function()
            if isfile(PREFS_FILE) then delfile(PREFS_FILE) end
            if isfile(THEME_FILE) then delfile(THEME_FILE) end
        end)
    else
        savePrefs()
    end
end

-- The words of the first-run setup. The interface used to come in ten languages; SetLanguage and T are still
-- here for scripts that call them, and a language saved back then is ignored.
local WORDS = {
    title_theme = "Pick your color", title_font = "Choose your font",
    subtitle = "You can change this anytime in Customize.", continue_ = "Continue",
    dont_show_again = "Don't show this again", factory_reset = "Factory Reset",
}
local function T(key) return WORDS[key] or key end

function Library:SetLanguage() return true end
function Library:T(key) return T(key) end

-------------------------------------------------------------------------------------------------------
-- Fonts
--
-- Weights are what a family is known to have until the engine is asked, which it is the first time the
-- Fonts page opens. Room is how much wider than Gotham the family sets, for places that have to measure.
-- Label is the size of its name on the Fonts page, where it isn't 10: some faces draw small.
-------------------------------------------------------------------------------------------------------
local FontFamilies = {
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
for _, entry in ipairs(FontFamilies) do
    entry.Family = Font.fromEnum(entry.Font).Family
    entry.Weights = entry.Weights or { 400, 700 }
    Looks.Fonts[entry.Name] = entry
end

local WEIGHTS = { [100] = "Thin", [200] = "ExtraLight", [300] = "Light", [400] = "Regular", [500] = "Medium", [600] = "SemiBold", [700] = "Bold", [800] = "ExtraBold", [900] = "Heavy" }

local function familyFont(entry, weight)
    return Font.new(entry.Family, Enum.FontWeight[WEIGHTS[math.clamp(math.floor(weight / 100 + 0.5), 1, 9) * 100]])
end

-- Asks the engine which weights a family really has. Yields; false when it can't say.
local function learnWeights(entry)
    if entry.Learned then return true end
    local ok, info = pcall(function() return TextService:GetFamilyInfoAsync(entry.Family) end)
    if not ok or typeof(info) ~= "table" or typeof(info.Faces) ~= "table" then return false end
    local found, list = {}, {}
    for _, face in pairs(info.Faces) do
        local weight = typeof(face.Weight) == "EnumItem" and face.Weight.Value or tonumber(face.Weight)
        if weight and WEIGHTS[weight] and not found[weight] then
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
    local entry = Looks.Fonts[look.font or Prefs.FontFamily] or FontFamilies[1]
    local weight = look.set.Weight or 500
    local bold = math.min(900, weight + 200)
    local id = entry.Name .. weight
    Library.FontFamily = entry.Name
    if Fonts.Id == id then return false end
    Fonts.Id = id
    Fonts.Bold, Fonts.Medium = familyFont(entry, bold), familyFont(entry, weight)
    Fonts.Mono = if entry.Name == "Mono" then Fonts.Bold else FONT_MONO
    Fonts.Room = (entry.Room or 1) * (1 + math.max(0, bold - 700) / 200 * 0.08)
    Library.Scheme.Font = Fonts.Bold
    return true
end

function Library:SetFontFamily(name)
    local look = Looks.Current
    if look.font and not self:_mayRestyle() then return true end -- the player's own look keeps its font
    Prefs.FontFamily = (Looks.Fonts[name] or FontFamilies[1]).Name
    savePrefs()
    if look.font then
        look.font = nil
        Looks.Save()
    end
    if applyFonts() then Shape.Apply() end
    applyTheme()
    return true
end
