--!optimize 0
-------------------------------------------------------------------------------------------------------
-- FishyUI SaveManager
--
-- Drop-in replacement for Obsidian's addon of the same name, so a script that already does
--
--     SaveManager:SetLibrary(Library)
--     SaveManager:SetFolder("MyHub")
--     SaveManager:IgnoreThemeSettings()
--     SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
--     SaveManager:BuildConfigSection(Tab)
--     SaveManager:LoadAutoloadConfig()
--
-- keeps working with only the loadstring URL changed.
--
-- What the player gets: picking a config loads it, and with autosave on every change goes into the one in use, a
-- moment after the last of them. Nothing runs in between.
--
-- Configs are JSON: one entry per registered element, tagged with its type so it can be handed back to
-- the right SetValue on load. Color3 and EnumItem have no JSON form, so they travel as strings.
-------------------------------------------------------------------------------------------------------
local HttpService = game:GetService("HttpService")

local SaveManager = {
    Library = nil,
    Folder = "FishyUI",
    SubFolder = "",
    Ignore = {},
    LoadingOrder = nil, -- element types, first to last; see SetLoadingOrder
}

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
-- Per-type serialisation. Each entry records its type so loading never has to guess.
-------------------------------------------------------------------------------------------------------
SaveManager.Parser = {
    Toggle = {
        Save = function(idx, object) return { type = "Toggle", idx = idx, value = object.Value == true } end,
        Load = function(idx, data, library)
            local object = library.Toggles[idx]
            if object then object:SetValue(data.value) end
        end,
    },
    Slider = {
        Save = function(idx, object) return { type = "Slider", idx = idx, value = tostring(object.Value) } end,
        Load = function(idx, data, library)
            local object = library.Options[idx]
            if object then object:SetValue(tonumber(data.value)) end
        end,
    },
    Input = {
        Save = function(idx, object) return { type = "Input", idx = idx, text = tostring(object.Value or "") } end,
        Load = function(idx, data, library)
            local object = library.Options[idx]
            if object then object:SetValue(data.text) end
        end,
    },
    Dropdown = {
        Save = function(idx, object)
            -- Several picks are stored as a list: JSON has no set, and one of numbers would come back as something else.
            return { type = "Dropdown", idx = idx, value = if object.Multi then object:GetActiveValues() else object.Value, multi = object.Multi == true }
        end,
        Load = function(idx, data, library)
            local object = library.Options[idx]
            if object then object:SetValue(data.value) end
        end,
    },
    ColorPicker = {
        Save = function(idx, object)
            return {
                type = "ColorPicker",
                idx = idx,
                value = object.Value:ToHex(),
                transparency = object.Transparency,
            }
        end,
        Load = function(idx, data, library)
            local object = library.Options[idx]
            if not object then return end
            local ok, color = pcall(Color3.fromHex, data.value)
            if ok then object:SetValueRGB(color, tonumber(data.transparency)) end
        end,
    },
    KeyPicker = {
        Save = function(idx, object)
            return { type = "KeyPicker", idx = idx, key = tostring(object.Value), mode = tostring(object.Mode), modifiers = object.Modifiers }
        end,
        Load = function(idx, data, library)
            local object = library.Options[idx]
            if object then object:SetValue({ tostring(data.key), data.mode, data.modifiers }) end
        end,
    },
}

-------------------------------------------------------------------------------------------------------
-- Setup
-------------------------------------------------------------------------------------------------------
function SaveManager:SetLibrary(library)
    self.Library = library
    return self
end

function SaveManager:SetIgnoreIndexes(list)
    for _, key in ipairs(list or {}) do
        self.Ignore[key] = true
    end
    return self
end

function SaveManager:SetFolder(folder)
    self:Flush()
    self.Folder, self.Current, self.Written = folder, nil, nil -- the config in use was one of the old folder's
    self:BuildFolderTree()
    if self.Refresh then self.Refresh() end
    return self
end

function SaveManager:SetSubFolder(folder)
    self:Flush()
    self.SubFolder, self.Current, self.Written = folder or "", nil, nil
    self:BuildFolderTree()
    if self.Refresh then self.Refresh() end
    return self
end

function SaveManager:ConfigFolder()
    if self.SubFolder ~= "" then
        return string.format("%s/settings/%s", self.Folder, self.SubFolder)
    end
    return self.Folder .. "/settings"
end

local function pathOf(self, name) return string.format("%s/%s.json", self:ConfigFolder(), name) end

function SaveManager:BuildFolderTree()
    safeMakeFolder(self:ConfigFolder())
end
SaveManager.CheckFolderTree = SaveManager.BuildFolderTree

-- The theme card's controls, and what the examples call theirs: the look is the player's, not a config's.
function SaveManager:IgnoreThemeSettings()
    self:SetIgnoreIndexes({
        "ThemeManager_Theme",
        "ThemeManager_Gradient",
        "ThemeManager_CustomName",
        "ThemeManager_CustomList",
        "ThemePick",
        "AccentGradient",
        "FontPick",
        "LanguagePick",
        "CursorStyle",
        "DPI",
        "NotifySide",
    })
    return self
end

-------------------------------------------------------------------------------------------------------
-- Save / load / delete
-------------------------------------------------------------------------------------------------------
-- What the controls are set to, as the text of a config: the text and true, or "", false and why not.
function SaveManager:SaveJSON(name)
    local library = self.Library
    if not library then return "", false, "no library" end
    local data = { name = name, objects = {} }
    for idx, object in pairs(library.Toggles) do
        if not self.Ignore[idx] then
            table.insert(data.objects, self.Parser.Toggle.Save(idx, object))
        end
    end
    for idx, object in pairs(library.Options) do
        local parser = self.Parser[object.Type]
        if parser and not self.Ignore[idx] then
            table.insert(data.objects, parser.Save(idx, object))
        end
    end
    local ok, encoded = pcall(HttpService.JSONEncode, HttpService, data)
    if not ok then return "", false, "encode failed" end
    return encoded, true
end

function SaveManager:Save(name)
    if not fileSupport then return false, "no file access" end
    if not name or name == "" then return false, "no config name" end
    if name ~= self.Current then self:Flush() end
    local encoded, ok, err = self:SaveJSON(name)
    if not ok then return false, err end
    self:BuildFolderTree()
    local written = pcall(writefile, pathOf(self, name), encoded)
    if not written then return false, "write failed" end
    self.Current, self.Dirty, self.Written = name, false, encoded
    return true
end

-- Sets the controls from the text of a config, Obsidian's too.
function SaveManager:LoadJSON(text)
    local library = self.Library
    if not library then return false, "no library" end
    local ok, decoded = pcall(HttpService.JSONDecode, HttpService, text)
    if not ok or typeof(decoded) ~= "table" or typeof(decoded.objects) ~= "table" then
        return false, "decode failed"
    end
    local order = self.LoadingOrder
    if order then
        local place = {}
        for i, entry in ipairs(decoded.objects) do place[entry] = (table.find(order, entry.type) or #order + 1) * 1e6 + i end
        table.sort(decoded.objects, function(a, b) return place[a] < place[b] end)
    end

    self.Loading = true
    for _, entry in ipairs(decoded.objects) do
        -- One bad entry must not abandon the rest of the config.
        pcall(function()
            local parser = self.Parser[entry.type]
            if not parser or self.Ignore[entry.idx] then return end
            task.spawn(pcall, parser.Load, entry.idx, entry, library) -- a callback that waits or loops doesn't hold up the others
        end)
    end
    self.Loading = false
    if library._changed then library._changed() end -- the config in use is saved with what the text brought
    return true
end

function SaveManager:Load(name)
    if not fileSupport then return false, "no file access" end
    if not name or name == "" then return false, "no config name" end
    if not self.Library then return false, "no library" end
    self:Flush() -- what was changed under the config before this one
    local path = pathOf(self, name)
    if not safeIsFile(path) then return false, "config does not exist" end
    local read, text = pcall(readfile, path)
    if not read then return false, "read failed" end
    local ok, err = self:LoadJSON(text)
    if ok then self.Current, self.Dirty, self.Written = name, false, nil end
    return ok, err
end

-- Loads the types in `order` first, in that order: SetLoadingOrder(true, { "Dropdown", "Toggle" }).
function SaveManager:SetLoadingOrder(on, order)
    self.LoadingOrder = if on then order or self.LoadingOrder else nil
end

function SaveManager:Delete(name)
    if not fileSupport or typeof(delfile) ~= "function" then return false, "no file access" end
    local path = pathOf(self, name)
    if not safeIsFile(path) then return false, "config does not exist" end
    local ok, err = pcall(delfile, path)
    -- Otherwise every start would try to load a config that is gone.
    if ok and self:GetAutoloadConfig() == name then self:SetAutoloadConfig("") end
    if ok and self.Current == name then self.Current, self.Written = nil, nil end
    return ok, err
end

function SaveManager:RefreshConfigList()
    local list = {}
    for _, path in ipairs(safeListFiles(self:ConfigFolder())) do
        if typeof(path) == "string" and path:sub(-5) == ".json" then
            local name = path:match("([^/\\]+)%.json$")
            if name then table.insert(list, name) end
        end
    end
    table.sort(list)
    return list
end

-------------------------------------------------------------------------------------------------------
-- Autoload
-------------------------------------------------------------------------------------------------------
function SaveManager:SetAutoloadConfig(name)
    if not fileSupport then return false end
    self:BuildFolderTree()
    return pcall(function()
        writefile(self:ConfigFolder() .. "/autoload.txt", tostring(name))
    end)
end

function SaveManager:GetAutoloadConfig()
    if not fileSupport then return nil end
    local path = self:ConfigFolder() .. "/autoload.txt"
    if not safeIsFile(path) then return nil end
    local ok, name = pcall(readfile, path)
    if ok and typeof(name) == "string" and name ~= "" then return name end
    return nil
end

-- Obsidian's names for the two.
function SaveManager:SaveAutoloadConfig(name)
    if not table.find(self:RefreshConfigList(), name) then return false, "config does not exist" end
    return self:SetAutoloadConfig(name)
end

function SaveManager:DeleteAutoLoadConfig()
    if not self:GetAutoloadConfig() then return false, "autoload config is not set" end
    return self:SetAutoloadConfig("")
end

function SaveManager:LoadAutoloadConfig()
    self.Started = true
    local name = self:GetAutoloadConfig()
    if not name then return false end
    local ok, err = self:Load(name)
    if self.Refresh then self.Refresh() end
    if self.Library then
        self.Library:Notify({
            Title = "Config",
            Description = ok and ("Auto loaded " .. name) or ("Could not auto load: " .. tostring(err)),
            Time = 4,
        })
    end
    return ok
end

-------------------------------------------------------------------------------------------------------
-- Autosave
-------------------------------------------------------------------------------------------------------
function SaveManager:GetAutosave()
    if not fileSupport then return false end
    local path = self:ConfigFolder() .. "/autosave.txt"
    local ok, text = pcall(readfile, path)
    return ok and text == "on"
end

-- Writes what has changed since the last save, if anything has. A script may have set things to what they were.
function SaveManager:Flush()
    if not self.Dirty or not self.Current then return end
    self.Dirty = false
    if self:SaveJSON(self.Current) ~= self.Written or not safeIsFile(pathOf(self, self.Current)) then self:Save(self.Current) end
end

-- Notes every change from now on.
local function watch(self)
    local library, latest, since = self.Library, 0, nil -- since: the first change that waits to be written
    local function look()
        local now = os.clock()
        local left = math.min(latest + 0.8, since + 10) - now -- a script may never stop changing something
        if left > 0.01 then return task.delay(left, look) end
        since = nil
        self:Flush()
    end
    library._changed = function()
        if self.Loading or library.Unloaded then return end -- a script that undoes its changes on Unload isn't the player
        self.Dirty, latest = true, os.clock()
        if since then return end
        since = latest
        task.delay(0.8, look)
    end
    if not self.Watched then
        self.Watched = true
        table.insert(library.UnloadSignals, 1, function() self:Flush() end) -- before the script's own turn things off
    end
end

-- Keeps the config in use up to date by itself. Without one, "default" is made, and loads on the next start.
function SaveManager:SetAutosave(on)
    local library = self.Library
    if not fileSupport or not library then return false end
    self:BuildFolderTree()
    local written = pcall(writefile, self:ConfigFolder() .. "/autosave.txt", on and "on" or "off")
    if on and not written then return false end
    if not on then
        self:Flush()
        library._changed = nil
        return true
    end
    -- One that is still to be loaded on this start is the one in use.
    if not self.Current and (self.Started or not self:GetAutoloadConfig()) then
        local name, n = "default", 1
        while safeIsFile(pathOf(self, name)) do -- one from before isn't written over
            n += 1
            name = "default " .. n
        end
        self:Save(name)
        self:SetAutoloadConfig(name)
    end
    watch(self)
    return true
end

-------------------------------------------------------------------------------------------------------
-- UI
-------------------------------------------------------------------------------------------------------
function SaveManager:BuildConfigSection(tab, icon)
    local library = self.Library
    if not library or not tab then return end
    local groupbox = tab:AddRightGroupbox("Configuration", icon)
    local quiet = true -- while this file sets the controls itself

    local function say(text)
        library:Notify({ Title = "Config", Description = text, Time = 3 })
    end
    local picked, autoload, autosave
    -- The controls as they are for the config in use.
    local function refresh()
        quiet = true
        picked:SetValues(self:RefreshConfigList())
        picked:SetValue(self.Current)
        autoload:SetValue(self.Current ~= nil and self:GetAutoloadConfig() == self.Current)
        autosave:SetValue(self.Current ~= nil and self:GetAutosave())
        quiet = false
    end
    self.Refresh = refresh

    picked = groupbox:AddDropdown("SaveManager_ConfigList", {
        Text = "Config",
        Tooltip = "Pick one to load it",
        Placeholder = "None yet",
        Values = self:RefreshConfigList(),
        Callback = function(name)
            if quiet or not name or name == self.Current then return end
            local ok, err = self:Load(name)
            refresh()
            say(ok and ("Loaded " .. name) or ("Could not load: " .. tostring(err)))
        end,
    })
    autosave = groupbox:AddToggle("SaveManager_Autosave", {
        Text = "Autosave",
        Callback = function(on)
            if quiet then return end
            if not self:SetAutosave(on) then say("This executor can't save files.") end
            refresh()
        end,
    })
    autoload = groupbox:AddToggle("SaveManager_Autoload", {
        Text = "Load it on start",
        Callback = function(on)
            if quiet then return end
            if on and not self.Current then say("Pick or create a config first.") else self:SetAutoloadConfig(on and self.Current or "") end
            refresh()
        end,
    })
    groupbox:AddButton({
        Text = "Save now",
        Func = function()
            if not self.Current then return say("Create a config first.") end
            local ok, err = self:Save(self.Current)
            say(ok and ("Saved " .. self.Current) or ("Could not save: " .. tostring(err)))
        end,
    }):AddButton({
        Text = "Delete",
        Risky = true,
        Confirm = "The config in use is deleted. Your settings stay as they are now.",
        DoubleClick = true, -- an older Library.lua doesn't know Confirm
        Func = function()
            local name = self.Current
            if not name then return say("Pick a config first.") end
            local ok, err = self:Delete(name)
            refresh()
            say(ok and ("Deleted " .. name) or ("Could not delete: " .. tostring(err)))
        end,
    })

    groupbox:AddDivider()

    local field = groupbox:AddInput("SaveManager_ConfigName", {
        Text = "New config",
        Placeholder = "Name",
    })
    groupbox:AddButton({
        Text = "Create",
        Func = function()
            -- Signs that can't be in a file name would make the write fail or land in another folder.
            local name = field.Value:gsub('[%c\\/:*?"<>|]', " "):match("^%s*(.-)%s*$")
            if name == "" then return say("Name the config first.") end
            local ok, err = self:Save(name)
            refresh()
            if ok then field:SetValue("") end
            say(ok and ("Created " .. name) or ("Could not create: " .. tostring(err)))
        end,
    })

    if self:GetAutosave() then watch(self) end -- the config in use comes with LoadAutoloadConfig, so nothing is saved yet
    refresh()
    self:SetIgnoreIndexes({ "SaveManager_ConfigName", "SaveManager_ConfigList", "SaveManager_Autosave", "SaveManager_Autoload" })
end

return SaveManager
