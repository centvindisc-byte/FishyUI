-------------------------------------------------------------------------------------------------------
-- FishyUI, a generic example
--
-- Nothing here is tied to a game. Every control is a placeholder that reports what it did, so the file
-- doubles as a tour of the API: each element type, the options that change how it behaves, the kinds of
-- tabs and cards, and the library-level settings underneath. API.md has every call and default.
--
-- Run it straight off the repo:
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/examples/demo.lua"))()
--
-- Things worth trying that no line of this file can show you:
--   pull a sidebar tab to another place (hold it a moment first with a finger)
--   minimise the menu and drag the pill along the edges and around the corners, or pull it off to let it float
--   the palette button at the top right: tap any part of the menu and paint it
--   the glass next to it, or Ctrl+F, finds any control on any tab
-------------------------------------------------------------------------------------------------------

-- Works both ways: bundled after the library (the test build puts the two in one file, so `Library` is
-- already there) and run on its own, where it has to fetch the library itself. One that already has a menu
-- is from an earlier run: it goes, and a fresh one takes its place.
local loaded = Library
if loaded and loaded.Window then
    loaded:Unload()
    loaded = nil
end
local Library = loaded or (function()
    local url = "https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"
    -- HttpGet is the executor's. In Studio there is none, and reading a member that isn't there raises
    -- an error, so the look is wrapped; there GetAsync does it.
    local hasHttpGet = pcall(function() return game.HttpGet end)
    return loadstring(hasHttpGet and game:HttpGet(url) or game:GetService("HttpService"):GetAsync(url))()
end)()

local Options, Toggles = Library.Options, Library.Toggles

local function notify(title, text) Library:Notify({ Title = title, Description = text, Time = 3 }) end

local function report(what)
    return function(value)
        if typeof(value) == "table" then
            local parts = {}
            for key, flag in pairs(value) do
                table.insert(parts, flag == true and tostring(key) or string.format("%s=%s", key, tostring(flag)))
            end
            value = #parts > 0 and table.concat(parts, ", ") or "none"
        end
        notify(what, "Value: " .. tostring(value))
    end
end

local Window = Library:CreateWindow({
    Title = "FishyUI",
    Footer = "generic example",
    Icon = "sparkles",
    ToggleKeybind = Enum.KeyCode.RightShift,
})

-------------------------------------------------------------------------------------------------------
-- ELEMENTS: one of everything that stacks inside a groupbox
-------------------------------------------------------------------------------------------------------
local Elements = Window:AddTab("Elements", nil, "Every control type, with the options that change them")

local TogglesBox = Elements:AddLeftGroupbox("Toggles")
TogglesBox:AddToggle("BasicToggle", {
    Text = "Basic toggle",
    Default = true,
    Tooltip = "Hover text appears after a short delay",
    Callback = report("Basic toggle"),
})
-- A gear with controls of its own. Labels, dropdowns, inputs and buttons can have one too.
local Gear = TogglesBox:AddToggle("GearToggle", { Text = "With a gear" }):AddSettings()
Gear:AddSlider("GearSlider", { Text = "Strength", Default = 5, Min = 1, Max = 10 })
Gear:AddToggle("GearDetail", { Text = "Only at night" })
TogglesBox:AddToggle("RiskyToggle", {
    Text = "Risky toggle",
    Risky = true,
    Tooltip = "Risky draws the label in the danger colour",
})
TogglesBox:AddToggle("DisabledToggle", {
    Text = "Disabled toggle",
    Disabled = true,
    DisabledTooltip = "Disabled elements explain themselves on hover",
})
TogglesBox:AddCheckbox("BasicCheckbox", { Text = "Checkbox variant", Default = true })
TogglesBox:AddCheckbox("SecondCheckbox", { Text = "Another checkbox" })

local SlidersBox = Elements:AddLeftGroupbox("Sliders")
SlidersBox:AddSlider("WholeNumbers", {
    Text = "Whole numbers",
    Default = 50, Min = 0, Max = 100,
    Suffix = "%",
    Callback = report("Whole numbers"),
})
SlidersBox:AddSlider("Decimals", {
    Text = "Two decimals",
    Default = 1.25, Min = 0, Max = 5, Rounding = 2,
    Suffix = "x",
})
SlidersBox:AddSlider("Prefixed", {
    Text = "Prefixed",
    Default = 250, Min = 0, Max = 1000,
    Prefix = "$",
    HideMax = false,
})
SlidersBox:AddSlider("OwnWords", {
    Text = "In words of its own",
    Default = 2, Min = 1, Max = 3,
    FormatDisplayValue = function(_, value) return ({ "Slow", "Normal", "Fast" })[value] end,
})
SlidersBox:AddSlider("Stepped", {
    Text = "Few steps (tick marks)",
    Default = 3, Min = 1, Max = 6,
    Tooltip = "Sliders with a small range draw ticks",
})
SlidersBox:AddSlider("Compact", {
    Text = "Compact",
    Default = 4, Min = 1, Max = 10,
    Compact = true,
})

local ButtonsBox = Elements:AddRightGroupbox("Buttons")
ButtonsBox:AddButton({
    Text = "Primary",
    Icon = "zap",
    Func = function() notify("Button", "Primary pressed.") end,
}):AddButton({
    Text = "Secondary",
    Func = function() Library:Notify("Secondary pressed", 3) end,
})
ButtonsBox:AddButton({
    Text = "Destructive (second click)",
    DoubleClick = true,
    Risky = true,
    Tooltip = "Asks for a second press while a fuse burns down",
    Func = function() notify("Confirmed", "Destructive action ran.") end,
})
ButtonsBox:AddButton({
    Text = "Destructive (question)",
    Confirm = "Confirm puts this question before Func.",
    Risky = true,
    Func = function() notify("Confirmed", "The answer was yes.") end,
}):AddKeyPicker("ButtonKey", { Default = "None" })
ButtonsBox:AddButton({ Text = "Disabled", Disabled = true, DisabledTooltip = "Turned off for now" })

local TextBox = Elements:AddRightGroupbox("Labels")
TextBox:AddLabel("A plain single-line label")
TextBox:AddLabel("Rich text works too: <font color=\"#8be9a0\">success</font>, <font color=\"#ff7084\">danger</font>.")
TextBox:AddDivider("A divider may have a title")
TextBox:AddLabel("A wrapping label carries a longer explanation across as many lines as it needs, which is the right place for a sentence or two about what a section actually does.", true)

-- Names, numbers and bars. The highest is on top; Set changes a row or adds it.
local StatsBox = Elements:AddRightGroupbox("Stats")
local Speeds = StatsBox:AddStats({ Text = "Measured", Suffix = "k/s" })
Speeds:Set("First", 40)
Speeds:Set("Second", 31)
Speeds:Set("Third", 12)
StatsBox:AddStats({ Max = 100, Suffix = "%" }):Set("Full", 73)
StatsBox:AddStats({ Text = "Words, and no bars", Bars = false, Sort = false }):Set("Running for", "2h 14m")

local Tabbox = Elements:AddRightTabbox()
local TabOne = Tabbox:AddTab("First", "house")
TabOne:AddToggle("TabboxToggleA", { Text = "Inside tab one" })
TabOne:AddSlider("TabboxSliderA", { Text = "Amount", Default = 2, Min = 0, Max = 10, Compact = true })
local TabTwo = Tabbox:AddTab("Second")
TabTwo:AddToggle("TabboxToggleB", { Text = "Inside tab two" })
local TabThree = Tabbox:AddTab("Third")
TabThree:AddLabel("Tabboxes share one card between several panels.", true)

local LimitedBox = Elements:AddLeftGroupbox("A card with limits")
LimitedBox:SetDescription("SetMaxHeight makes a long card scroll. A click on a card's title folds it.")
LimitedBox:SetMaxHeight(170)
for i = 1, 6 do LimitedBox:AddCheckbox("Limited" .. i, { Text = "Line " .. i }) end

-------------------------------------------------------------------------------------------------------
-- INPUTS: dropdowns, text fields, keybinds, colours and dependencies
-------------------------------------------------------------------------------------------------------
local Inputs = Window:AddTab("Inputs", nil, "Pickers, fields and conditional sections")

local DropdownBox = Inputs:AddLeftGroupbox("Dropdowns")
DropdownBox:AddDropdown("SingleChoice", {
    Text = "Single choice",
    Values = { "Alpha", "Bravo", "Charlie" },
    Default = 1,
    Callback = report("Single choice"),
})
DropdownBox:AddDropdown("NullableChoice", {
    Text = "Clearable",
    Values = { "One", "Two", "Three" },
    AllowNull = true,
    Tooltip = "Picking the active item again clears it",
})
DropdownBox:AddDropdown("MultiChoice", {
    Text = "Multi select",
    Values = { "Red", "Green", "Blue", "Violet" },
    Multi = true,
    Default = { "Red", "Blue" },
    Callback = report("Multi select"),
})
DropdownBox:AddDropdown("SearchableChoice", {
    Text = "Searchable (long list)",
    Values = { "Ash", "Birch", "Cedar", "Elm", "Fir", "Hazel", "Larch", "Maple", "Oak", "Pine", "Rowan", "Willow" },
    Default = "Maple",
})
DropdownBox:AddDropdown("RichChoice", {
    Text = "Pictures, lines, locked",
    Values = { "House", "Map", Library:DropdownDivider("Not yet"), "Gift" },
    Default = "Map",
    ValueImages = { House = "house", Map = "map", Gift = "gift" },
    DisabledValues = { "Gift" },
})
DropdownBox:AddDropdown("MappedChoice", {
    Text = "Shown in other words",
    Values = { low = "Low quality", high = "High quality" },
    Default = "high",
    Tooltip = "Its value is the key, low or high",
})
DropdownBox:AddDropdown("PlayerChoice", {
    Text = "Players in server",
    SpecialType = "Player",
    Tooltip = "Rebuilds itself as players join and leave",
})

local FieldBox = Inputs:AddLeftGroupbox("Text fields")
FieldBox:AddInput("PlainText", {
    Text = "Plain text",
    Placeholder = "Type anything",
    Callback = report("Plain text"),
})
FieldBox:AddInput("LimitedText", {
    Text = "With a length limit",
    Placeholder = "Up to 16 characters",
    MaxLength = 16,
})
FieldBox:AddInput("NumbersOnly", {
    Text = "Numbers only",
    Numeric = true,
    Placeholder = "0",
    Tooltip = "Letters are rejected and the field shakes them off",
})
FieldBox:AddInput("OnEnter", {
    Text = "Commit on Enter",
    Finished = true,
    Placeholder = "Press Enter to apply",
    Callback = report("Commit on Enter"),
})
FieldBox:AddInput("Checked", {
    Text = "Checked by the script",
    Default = "fish",
    VerifyValue = function(text) return #text >= 3 end,
    EmptyReset = "fish",
    Tooltip = "Less than three letters are refused",
})

local BindBox = Inputs:AddRightGroupbox("Keybinds and colours")
BindBox:AddLabel("Standalone keybind"):AddKeyPicker("StandaloneKey", {
    Default = "K",
    Mode = "Toggle",
    Text = "Standalone",
})
BindBox:AddToggle("BoundToggle", { Text = "Toggle driven by a key" })
    :AddKeyPicker("BoundKey", { Default = "J", Mode = "Toggle", Text = "Bound toggle", SyncToggleState = true })
BindBox:AddLabel("Each press runs it"):AddKeyPicker("PressKey", {
    Default = "P",
    DefaultModifiers = { "LCtrl" },
    Mode = "Press",
    Text = "Pressed",
    Callback = function() notify("Keybind", Options.PressKey.DisplayValue .. " was pressed.") end,
})
BindBox:AddLabel("Solid colour"):AddColorPicker("SolidColor", {
    Default = Color3.fromRGB(157, 91, 255),
    Title = "Solid colour",
    Callback = report("Solid colour"),
})
BindBox:AddLabel("Colour with alpha"):AddColorPicker("AlphaColor", {
    Default = Color3.fromRGB(98, 242, 194),
    Transparency = 0.35,
    Title = "Colour with alpha",
})

local DependBox = Inputs:AddRightGroupbox("Dependencies")
DependBox:AddToggle("MasterSwitch", { Text = "Reveal the section below" })
local Dependent = DependBox:AddDependencyBox()
Dependent:AddSlider("DependentSlider", { Text = "Only visible when on", Default = 30, Min = 0, Max = 100 })
Dependent:AddDropdown("DependentDropdown", { Text = "Also hidden", Values = { "Left", "Right" }, Default = 1 })
Dependent:SetupDependencies({ { Toggles.MasterSwitch, true } })
local DependentCard = DependBox:AddDependencyGroupbox()
DependentCard:AddLabel("A card of its own, shown while the list above says Right.", true)
DependentCard:SetupDependencies({ { Toggles.MasterSwitch, true }, { Options.DependentDropdown, "Right" } })

-------------------------------------------------------------------------------------------------------
-- MEDIA: a tab that holds tabs, with pictures, videos, 3D and a frame of the script's own
-------------------------------------------------------------------------------------------------------
local Media = Window:AddTab({ Name = "Media", Icon = "eye", Description = "Pictures, 3D and frames of your own", SubTabs = true })
local Pictures = Media:AddSubTab("Pictures", "palette")
local Models = Media:AddSubTab("3D and frames", "hexagon")

local ImageBox = Pictures:AddLeftGroupbox("Image")
ImageBox:AddImage("Picture", { Image = "gift", Height = 120 })
ImageBox:AddLabel("Tint"):AddColorPicker("PictureTint", {
    Default = Color3.new(1, 1, 1),
    Callback = function(value) Options.Picture:SetColor(value) end,
})

local VideoBox = Pictures:AddRightGroupbox("Video")
VideoBox:AddVideo("Clip", { Looped = true, Height = 120 })
VideoBox:AddInput("ClipId", {
    Text = "Asset id",
    Numeric = true,
    Finished = true,
    Placeholder = "Of a video",
    Callback = function(value) Options.Clip:SetVideo(value) end,
})
VideoBox:AddButton("Play", function() Options.Clip:Play() end):AddButton("Pause", function() Options.Clip:Pause() end)

local cube = Instance.new("Part")
cube.Size, cube.Color = Vector3.new(4, 4, 4), Color3.fromRGB(157, 179, 224)
local ModelBox = Models:AddLeftGroupbox("Viewport")
ModelBox:AddViewport("Model", { Object = cube, Interactive = true, Height = 160 })
ModelBox:AddLabel("Drag turns it, the wheel or two fingers zoom.", true)
ModelBox:AddButton("Turn", function() Options.Model:Rotate(30, 0) end):AddButton("Focus", function() Options.Model:Focus() end)

local mine = Instance.new("Frame")
mine.Size, mine.BorderSizePixel = UDim2.fromScale(1, 1), 0
Library:AddToRegistry(mine, { BackgroundColor3 = "AccentColor" }) -- it follows the look
Library:UpdateColorsUsingRegistry()
Models:AddRightGroupbox("Passthrough"):AddUIPassthrough("OwnFrame", { Instance = mine, Height = 40 })

-------------------------------------------------------------------------------------------------------
-- KEY: a tab of one card, with a box to type a key in. AddCustomTab gives an empty page instead.
-------------------------------------------------------------------------------------------------------
local Key = Window:AddKeyTab("Key", "shield", "A page for a key system")
Key:AddLabel("Any key will do.")
Key:AddKeyBox(function(key) notify("Key", "You typed: " .. key) end)

-------------------------------------------------------------------------------------------------------
-- INTERFACE: the library's own settings
-------------------------------------------------------------------------------------------------------
local Interface = Window:AddTab("Interface", nil, "Theme, typography, feedback and window behaviour")

local looks = { "Dusk", "Slate", "Sand", "Amethyst", "Glacier", "Sakura", "Aurora", "Onyx", "Frost", "Neon", "Ember", "Midnight", "Smoke", Library:DropdownDivider("Yours") }
for _, name in ipairs(Library.ThemeOrder) do table.insert(looks, name) end -- the ones the player saved
local AppearanceBox = Interface:AddLeftGroupbox("Appearance")
AppearanceBox:AddDropdown("ThemePick", {
    Text = "Theme",
    Values = looks,
    Default = Library.Theme,
    Callback = function(value) Library:SetTheme(value) end,
})
AppearanceBox:AddPalette("AccentBar", { Text = "Accent" })
AppearanceBox:AddButton({ Text = "Customize", Func = function() Library:OpenCustomize() end })
AppearanceBox:AddLabel("Paint any part of the menu in one colour or a gradient, change the glass and the corners, save your looks and share them with a code.", true)

local TypographyBox = Interface:AddLeftGroupbox("Font")
TypographyBox:AddDropdown("FontPick", {
    Text = "Font",
    Values = { "Gotham", "Builder", "Roboto", "Nunito", "Ubuntu", "Source", "Titillium", "Josefin", "Oswald", "Merriweather", "Fredoka", "Mono" },
    Default = Library.FontFamily,
    Callback = function(value) Library:SetFontFamily(value) end,
})

local FeelBox = Interface:AddRightGroupbox("Feel")
FeelBox:AddToggle("SoundEnabled", {
    Text = "Interface sounds",
    Default = Library.SoundEnabled,
    Tooltip = "Soft taps and chimes, all in one key",
    Callback = function(value) Library:SetSoundEnabled(value) end,
})
FeelBox:AddSlider("SoundVolume", {
    Text = "Master volume",
    Default = Library.SoundVolume * 100, Min = 0, Max = 100, Suffix = "%",
    Callback = function(value) Library:SetSoundVolume(value / 100) end,
})

local WindowBox = Interface:AddRightGroupbox("Window")
WindowBox:AddDropdown("DPI", {
    Text = "Interface scale",
    Values = { "75%", "100%", "125%", "150%" },
    Default = "100%",
    Callback = function(value) Library:SetDPIScale(tonumber((value:gsub("%%", "")))) end,
})
WindowBox:AddDropdown("NotifySide", {
    Text = "Notifications",
    Values = { "Left", "Right", "TopLeft", "TopRight" },
    Default = "Right",
    Callback = function(value) Library:SetNotifySide(value) end,
})
WindowBox:AddLabel("Menu keybind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu" })
Library.ToggleKeybind = Options.MenuKeybind
WindowBox:AddToggle("ShowKeybinds", {
    Text = "Show keybind list",
    Callback = function(value) Library.KeybindFrame.Visible = value end,
})
WindowBox:AddToggle("SlimSidebar", {
    Text = "Slim sidebar",
    Tooltip = "Only the icons. A phone keeps its own layout",
    Callback = function(value) Window:SetCompact(value) end,
})

local TellBox = Interface:AddLeftGroupbox("Messages")
TellBox:AddDropdown("NotifyType", { Text = "Type", Values = { "Info", "Success", "Warning", "Error" }, Default = 1 })
TellBox:AddButton("Notify", function()
    Library:Notify({ Title = "Notification", Description = "A click puts it away.", Type = Options.NotifyType.Value, Time = 4 })
end):AddButton("Steps", function()
    local progress = Library:Notify({ Title = "Working", Description = "It stays until its last step.", Steps = 5 })
    for step = 1, 5 do
        task.wait(0.5)
        progress:ChangeStep(step)
    end
end)
TellBox:AddButton("Ask", function()
    Window:AddDialog("DemoQuestion", {
        Title = "A question",
        Description = "The last answer can be clicked after two seconds.",
        Icon = "info",
        FooterButtons = {
            No = { Variant = "Ghost", Order = 1 },
            Yes = { Order = 2, Callback = function() notify("Question", "Yes.") end },
            Sure = { Title = "Very sure", Variant = "Destructive", Order = 3, WaitTime = 2 },
        },
    })
end):AddButton("Loading screen", function()
    local Loading = Library:CreateLoading({ Title = "FishyUI", TotalSteps = 3, ShowSidebar = true })
    Loading:SetMessage("Loading")
    Loading:SetDescription("The menu comes back when this is done.")
    Loading.Sidebar:AddLabel("This page takes every control.", true)
    for step = 1, 3 do
        task.wait(0.7)
        Loading:SetCurrentStep(step)
    end
    Loading:Continue()
end)

-- What lies on the screen outside the menu. It can be dragged.
local OutsideBox = Interface:AddLeftGroupbox("Outside the menu")
OutsideBox:AddToggle("Watermark", { Text = "Watermark", Callback = function(value)
    Library:SetWatermark("FishyUI")
    Library:SetWatermarkVisibility(value)
end })
local piece
OutsideBox:AddToggle("FloatingButton", { Text = "Button on the screen", Callback = function(value)
    if piece then piece:Destroy() end
    piece = value and Library:AddDraggableButton("Menu", function() Library:Toggle() end) or nil
end })

local ResetBox = Interface:AddRightGroupbox("Reset")
ResetBox:AddButton({
    Text = "Factory reset",
    Risky = true,
    DoubleClick = true,
    Tooltip = "Goes back to the look and font the menu started with",
    Func = function() Library:FactoryReset() end,
})
ResetBox:AddButton({
    Text = "Unload",
    Risky = true,
    DoubleClick = true,
    Func = function() Library:Unload() end,
})

-------------------------------------------------------------------------------------------------------
-- ABOUT: the parts that aren't controls
-------------------------------------------------------------------------------------------------------
local About = Window:AddTab("About", nil, "What you can do with the menu itself")
About:UpdateWarningBox({
    Visible = true,
    Title = "Generic example",
    Text = "Nothing on these tabs touches the game. Replace them with your own sections.",
})

local FeatureBox = About:AddLeftGroupbox("Try these")
FeatureBox:AddLabel("Tabs in your order: pull a sidebar tab, or hold it a moment first with a finger. The others part to leave a gap, and it stays where you let go.", true)
FeatureBox:AddDivider()
FeatureBox:AddLabel("Pill: minimise the window and it pours into a pill on the edge of the screen. Slide it along the edges and around the corners, or pull it off to let it float. Shoving the window off a side minimises it too.", true)

local ApiBox = About:AddRightGroupbox("Reading values")
ApiBox:AddLabel("Every element registers itself, so a script reads state without keeping its own copy.", true)
ApiBox:AddButton({ Text = "Print current values", Func = function()
    Library:Notify({
        Title = "Current values",
        Description = string.format("Basic toggle: %s\nWhole numbers: %s\nSingle choice: %s",
            tostring(Toggles.BasicToggle.Value),
            tostring(Options.WholeNumbers.Value),
            tostring(Options.SingleChoice.Value)),
        Time = 6,
    })
end })

-------------------------------------------------------------------------------------------------------
-- Library-level hooks
-------------------------------------------------------------------------------------------------------
Window.OnTabOrderChanged = function(order)
    print("[FishyUI] tab order:", table.concat(order, ", "))
end

Library:OnUnload(function()
    print("[FishyUI] unloaded")
end)

Library:Notify({ Title = "FishyUI", Description = "Generic example loaded. RightShift toggles the menu.", Time = 5 })
