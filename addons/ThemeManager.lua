-------------------------------------------------------------------------------------------------------
-- FishyUI ThemeManager
--
-- Drop-in replacement for Obsidian's addon of the same name, so a script that already does
--
--     ThemeManager:SetLibrary(Library)
--     ThemeManager:SetFolder("MyHub")
--     ThemeManager:ApplyToTab(Tab)
--
-- keeps working with only the loadstring URL changed.
--
-- FishyUI themes are richer than a five-colour scheme: alongside the colours each one carries material
-- values (how clear the pane is, how much light the edge catches, whether there is a sheen at all).
-- Players make their own look in the Customize editor, and the theme list shows the ones they saved. The
-- library's older themes still answer to their names; a custom theme is a flat table of tokens on disk.
-------------------------------------------------------------------------------------------------------
local ThemeManager = {
    Library = nil,
    Folder = "FishyUI",
    Options = {},
}

-- Executor file helpers. Without an executor these all no-op, so the addon is safe in Studio.
local fileSupport = typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"

-- Some executors throw where they should say no.
local function safeIsFile(path)
    local ok, is = pcall(isfile, path)
    return ok and is
end

local function safeIsFolder(path)
    local ok, is = pcall(isfolder, path)
    return ok and is
end

-- One folder at a time, from the top: not every executor makes the ones above it as well.
local function safeMakeFolder(path)
    if typeof(makefolder) ~= "function" then return end
    local at = ""
    for part in path:gmatch("[^/\\]+") do
        at = at == "" and part or at .. "/" .. part
        if not safeIsFolder(at) then pcall(makefolder, at) end
    end
end

local function safeListFiles(path)
    if typeof(listfiles) ~= "function" then return {} end
    local ok, list = pcall(listfiles, path)
    return ok and list or {}
end

-------------------------------------------------------------------------------------------------------
-- Colour serialisation. Color3 has no JSON form, so every colour travels as a hex string.
-------------------------------------------------------------------------------------------------------
local HttpService = game:GetService("HttpService")

local function encode(scheme)
    local encoded = {}
    for key, value in pairs(scheme) do encoded[key] = if typeof(value) == "Color3" then "#" .. value:ToHex() else value end
    return HttpService:JSONEncode(encoded)
end

-- Obsidian's themes leave the # out.
local function decode(theme)
    local decoded = {}
    for key, value in pairs(theme) do
        local hex = typeof(value) == "string" and #value:gsub("^#", "") == 6 and value:match("^#?(%x+)$")
        decoded[key] = hex and Color3.fromHex(hex) or value
    end
    return decoded
end

-------------------------------------------------------------------------------------------------------
-- Setup
-------------------------------------------------------------------------------------------------------
function ThemeManager:SetLibrary(library)
    self.Library = library
    return self
end

function ThemeManager:BuildFolderTree()
    safeMakeFolder(self.Folder .. "/themes")
    safeMakeFolder(self.Folder .. "/settings")
end

function ThemeManager:CheckFolderTree()
    self:BuildFolderTree()
end

function ThemeManager:SetFolder(folder)
    self.Folder = folder
    self:BuildFolderTree()
    return self
end

-------------------------------------------------------------------------------------------------------
-- Applying
-------------------------------------------------------------------------------------------------------
-- `theme` is a look the player saved, one of the library's own themes, or a flat table of tokens.
function ThemeManager:ApplyTheme(theme)
    local library = self.Library
    if not library then return false end

    if typeof(theme) == "string" then
        local custom = self:GetCustomTheme(theme)
        if custom then
            library:ApplyScheme(custom)
            return true
        end
        return library:SetTheme(theme)
    end

    if typeof(theme) == "table" then
        library:ApplyScheme(decode(theme))
        return true
    end
    return false
end

function ThemeManager:ThemeUpdate()
    -- Kept for API compatibility: FishyUI repaints from its own registry the moment the palette changes,
    -- so there is nothing to push here.
    return true
end

function ThemeManager:GetCustomTheme(name)
    if not fileSupport or not name or name == "" then return nil end
    local path = string.format("%s/themes/%s.json", self.Folder, name)
    if not safeIsFile(path) then return nil end
    local ok, decoded = pcall(function()
        return HttpService:JSONDecode(readfile(path))
    end)
    if not ok or typeof(decoded) ~= "table" then return nil end
    return decode(decoded)
end

function ThemeManager:SaveCustomTheme(name)
    if not fileSupport or not name or name == "" then return false, "no file access" end
    local library = self.Library
    if not library then return false, "no library" end
    self:BuildFolderTree()
    return pcall(function() writefile(string.format("%s/themes/%s.json", self.Folder, name), encode(library:GetScheme())) end)
end

-- The look in use as text, and back.
function ThemeManager:SaveJSON()
    if not self.Library then return "", false, "no library" end
    return encode(self.Library:GetScheme()), true
end

function ThemeManager:LoadJSON(text)
    local ok, decoded = pcall(HttpService.JSONDecode, HttpService, text)
    if not ok or typeof(decoded) ~= "table" then return false, "decode failed" end
    return self:ApplyTheme(decoded)
end

function ThemeManager:Delete(name)
    if not fileSupport or typeof(delfile) ~= "function" then return false, "no file access" end
    local path = string.format("%s/themes/%s.json", self.Folder, name)
    if not safeIsFile(path) then return false, "theme does not exist" end
    local ok, err = pcall(delfile, path)
    return ok, err
end

function ThemeManager:GetCustomThemeList()
    local list = {}
    for _, path in ipairs(safeListFiles(self.Folder .. "/themes")) do
        if typeof(path) == "string" and path:sub(-5) == ".json" then
            local name = path:match("([^/\\]+)%.json$")
            if name then table.insert(list, name) end
        end
    end
    table.sort(list)
    return list
end

-------------------------------------------------------------------------------------------------------
-- The default theme, reapplied on the next run
-------------------------------------------------------------------------------------------------------
function ThemeManager:SaveDefault(name)
    if not fileSupport then return false end
    self:BuildFolderTree()
    local ok = pcall(function()
        writefile(self.Folder .. "/settings/theme.txt", tostring(name))
    end)
    return ok
end

-- The colors a script starts with, until the player has a look of their own.
function ThemeManager:SetDefaultTheme(theme)
    return self:ApplyTheme(theme)
end

-- The name SaveDefault wrote and true, or "none" and false.
function ThemeManager:GetDefaultTheme()
    local path = self.Folder .. "/settings/theme.txt"
    local ok, name = pcall(function() return isfile(path) and readfile(path) end)
    if ok and typeof(name) == "string" and name ~= "" then return name, true end
    return "none", false, "default theme is not set"
end

function ThemeManager:DeleteDefaultTheme()
    if not select(2, self:GetDefaultTheme()) then return false, "default theme is not set" end
    return self:SaveDefault("")
end

function ThemeManager:LoadDefault()
    local name, set = self:GetDefaultTheme()
    return set and self:ApplyTheme(name)
end

-------------------------------------------------------------------------------------------------------
-- UI
-------------------------------------------------------------------------------------------------------
function ThemeManager:CreateThemeManager(groupbox)
    local library = self.Library
    if not library or not groupbox then return end

    groupbox:AddDropdown("ThemeManager_Theme", {
        Text = "Theme",
        Values = library.ThemeOrder, -- the library keeps this list in step with what the player saves
        Default = library.Theme,
        Callback = function(value)
            library:SetTheme(value)
            self:SaveDefault(value)
        end,
    })

    if library.OpenCustomize then
        library.Options.ThemeManager_Gradient = groupbox:AddButton({
            Text = "Customize",
            Func = function() library:OpenCustomize() end,
        })
    else
        groupbox:AddPalette("ThemeManager_Gradient", { Text = "Accent gradient" })
    end

    groupbox:AddDivider()

    groupbox:AddInput("ThemeManager_CustomName", {
        Text = "Custom theme name",
        Placeholder = "my theme",
    })

    local customList = self:GetCustomThemeList()
    groupbox:AddDropdown("ThemeManager_CustomList", {
        Text = "Saved themes",
        Values = customList,
        AllowNull = true,
        Default = customList[1],
    })

    local function refreshList()
        local list = self:GetCustomThemeList()
        self.Options.CustomList:SetValues(list)
    end

    groupbox:AddButton({
        Text = "Save",
        Func = function()
            -- Signs that can't be in a file name would make the write fail or land in another folder.
            local name = tostring(self.Options.CustomName.Value or ""):gsub('[%c\\/:*?"<>|]', " "):match("^%s*(.-)%s*$")
            if name == "" then
                library:Notify({ Title = "Theme", Description = "Name the theme first.", Time = 4 })
                return
            end
            local ok, err = self:SaveCustomTheme(name)
            refreshList()
            if ok then self.Options.CustomList:SetValue(name) end
            library:Notify({
                Title = "Theme",
                Description = ok and ("Saved " .. name) or ("Could not save: " .. tostring(err)),
                Time = 4,
            })
        end,
    }):AddButton({
        Text = "Load",
        Func = function()
            local name = self.Options.CustomList.Value
            if not name then return end
            self:ApplyTheme(name)
            self:SaveDefault(name)
            library:Notify({ Title = "Theme", Description = "Loaded " .. name, Time = 4 })
        end,
    })

    groupbox:AddButton({
        Text = "Delete",
        Risky = true,
        DoubleClick = true,
        Func = function()
            local name = self.Options.CustomList.Value
            if not name then return end
            local ok, err = self:Delete(name)
            refreshList()
            library:Notify({
                Title = "Theme",
                Description = ok and ("Deleted " .. name) or ("Could not delete: " .. tostring(err)),
                Time = 4,
            })
        end,
    }):AddButton({
        Text = "Refresh",
        Func = refreshList,
    })

    groupbox:AddButton({
        Text = "Reset look",
        Func = function()
            library:SetAccentGradient(nil)
            local start = library.StartTheme or "Amethyst"
            library:SetTheme(start)
            self:SaveDefault(start)
            library:Notify({ Title = "Theme", Description = "The look is back to " .. start, Time = 4 }) -- it may have been on it already
        end,
    })

    -- Mirror the elements the addon created so its own methods can read them back.
    self.Options.Theme = library.Options.ThemeManager_Theme
    self.Options.CustomName = library.Options.ThemeManager_CustomName
    self.Options.CustomList = library.Options.ThemeManager_CustomList
end

function ThemeManager:ApplyToGroupbox(groupbox)
    self:CreateThemeManager(groupbox)
end

function ThemeManager:CreateGroupBox(tab, icon)
    return tab:AddLeftGroupbox("Themes", icon)
end

function ThemeManager:ApplyToTab(tab, icon)
    self:CreateThemeManager(self:CreateGroupBox(tab, icon))
end

return ThemeManager
