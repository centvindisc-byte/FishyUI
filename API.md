# FishyUI API for AI

All you need to write a script with FishyUI, in about 3,200 tokens. Don't open `Library.lua` (over 90,000 tokens, names shortened).
Close to Obsidian's API but not the same: use only what is listed here.

## Template

```lua
local env = getgenv()
if env.Library and env.Library.Unload then env.Library:Unload() end -- a second run replaces the first

local repo = "https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))() -- optional
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))() -- optional
local Toggles, Options = Library.Toggles, Library.Options

local Window = Library:CreateWindow({ Title = "My Hub", Footer = "v1.0", ToggleKeybind = Enum.KeyCode.RightShift })
local Main = Window:AddTab("Main", "house", "Core features")
local Farm = Main:AddLeftGroupbox("Farming")

Farm:AddToggle("AutoFarm", { Text = "Auto farm", Callback = function(on)
    while on and Toggles.AutoFarm.Value and not Library.Unloaded do -- a callback may wait and loop
        -- work, using Options.Radius.Value
        task.wait(0.5)
    end
end }):AddKeyPicker("AutoFarmKey", { Default = "F", SyncToggleState = true })
Farm:AddSlider("Radius", { Text = "Radius", Default = 45, Min = 10, Max = 120, Suffix = " studs" })

local Settings = Window:AddTab("Settings", "settings")
ThemeManager:SetLibrary(Library)
ThemeManager:SetFolder("MyHub")
ThemeManager:ApplyToTab(Settings)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetFolder("MyHub")
SaveManager:BuildConfigSection(Settings)
SaveManager:LoadAutoloadConfig() -- last, once every element exists
```

## Notation

`Name=x`: option with its default. `Name?`: optional, nil by default. `idx`: unique string, the element's key in `Toggles` or
`Options` and in saved configs. Methods use `:`.

## Library

`CreateWindow(info)` returns Window. One window per loaded library.
`Title="" Footer="" Brand="Fishy Studios"` (line under the title, "" hides it) `Size=UDim2.fromOffset(760,600)` (at least 600x400)
`Center=true Position=UDim2.fromOffset(6,6)` (used when Center=false) `AutoShow=true ToggleKeybind=Enum.KeyCode.RightControl`
`Theme? CornerRadius=14 NotifySide="Right" AlwaysOnTop=false Bubble=true` (minimise into a pill; false hides) `BubbleText?` (Title)
`Icon?` (beside the title) `BackgroundImage?` (asset id) `Font?` `Compact=false` (slim sidebar) `Resizable=true DisableSearch=false`
`UnlockMouseWhileOpen=false` (frees the mouse in first person) `MobileButtonsSide="Right"` (the pill's first place on a phone)

- `Notify(text, seconds=4)` or `Notify({ Title?, Description?, Time=4, Type?, Icon? })`, Type "Success" "Warning" "Error" "Info". Returns an object with `:Destroy()`, `:ChangeTitle(s)`, `:ChangeDescription(s)`.
  With `Steps=10, Step=0` it shows progress and stays until `:ChangeStep(n)` reaches Steps.
- The player finds any control with the search in the menu's header (Ctrl+F). Nothing to set up.
- `Toggle(bool?)` shows or hides the menu. `Unload()` removes everything. `OnUnload(fn)`.
- `SetTheme(name)`: Dusk (default) Slate Sand Amethyst Glacier Sakura Aurora Onyx Frost Neon Ember Midnight Smoke. A look the player made wins over it.
- `SetAccentGradient(ColorSequence?)`, `ApplyScheme({ BackgroundColor?, MainColor?, AccentColor?, OutlineColor?, FontColor?, RedColor?, DarkColor? })` (Color3s), `GetScheme()`
- `SetFontFamily(name)`: Gotham Builder Roboto Nunito Ubuntu Source Titillium Josefin Oswald Merriweather Fredoka Mono
- `SetDPIScale(percent)`, `SetNotifySide("Left"|"Right")`, `SetSoundEnabled(bool)`, `SetSoundVolume(0..1)`, `PlaySound(name)`, `FactoryReset()`
- `OpenCustomize(page?, part?)` (page "Paint" "Glass" "Shape" "Fonts" "Looks"), `CloseCustomize()`: the player's look editor
- `GiveSignal(connection)`: disconnected on Unload. `SafeCallback(fn, ...)`: runs fn in its own thread, errors become warnings.
- Fields: `Toggles Options Labels` (by idx), `Unloaded`, `Toggled` (menu open), `IsMobile`, `Theme`, `ThemeOrder` (the player's looks), `ToggleKeybind`
  (KeyCode, key name or KeyPicker), `KeybindFrame` (the list of keybinds; set `.Visible`, only after CreateWindow), `KeybindMenu` (`SetCollapsed(bool)`, `ToggleCollapsed()`), `ForceCheckbox=false`

## Window, tabs, cards

- Window: `AddTab(name, icon?, description?, order?)` or `AddTab({ Name, Icon?, Description?, Tooltip?, Order?, SubTabs=false })` returns Tab.
  `AddKeyTab(...)` (same arguments) is a page of one card, with every element of a Box and `AddKeyBox(function(key) end)`.
  `AddCustomTab(...)` returns an empty Frame to fill yourself, and its Tab.
  `SetTitle(s)` (or `ChangeTitle`), `SetFooter(s)`, `SetCornerRadius(n)`, `SetAlwaysOnTop(bool)`, `SetBackgroundImage(id)` ("" removes it), `Toggle(bool?)`,
  `GetTabOrder()`, `SetTabOrder({ names })`, `ShowTabInfo(title, description?)` (what the open page's header says), `HideTabInfo()` (back to its own).
  Sidebar, not on phones: `SetCompact(bool)` (icons alone), `IsSidebarCompacted()`, `GetSidebarWidth()`, `SetSidebarWidth(n)`.
  Fields you may set: `OnTabOrderChanged = function(names)`, `OnThemeChanged = function(name)`.
- `Window:AddDialog({ Title="Are you sure?", Description="", Dismissable=true, Buttons={ { Text="Cancel" }, { Text="Delete", Risky=true, Func=fn } } })`: a question
  over the menu (`Primary=true` for the main answer); returns an object with `:Dismiss()`. Or `AddDialog(idx, { Title, Description, Icon?, TitleColor?, DescriptionColor?,
  AutoDismiss=true, OutsideClickDismiss=true, FooterButtons={ [key]={ Title, Variant="Primary", Order=0, WaitTime=0, Callback=function(dialog) end } } })`,
  Variant "Primary" "Secondary" "Destructive" "Ghost". Both have `SetTitle(s)`, `SetDescription(s)`, `AddFooterButton(key, o)`, `RemoveFooterButton(key)`,
  `SetButtonDisabled(key, bool)`, `SetButtonOrder(key, n)`. `Library.Dialogues[idx]` while open.
- Tab: `AddLeftGroupbox(name, icon?, collapsed=false)`, `AddRightGroupbox(...)` or `AddGroupbox({ Side=1, Name, IconName?, Description?, Visible=true, Collapsed=false, DisableCollapsing=false, MaxHeight? })`
  (Side 1 "Left", 2 "Right") return a Box. `AddLeftTabbox(name?)`, `AddRightTabbox(name?)` or `AddTabbox({ Side=1, Name?, MaxHeight? })` return a
  Tabbox; `Tabbox:AddTab(name, icon?, maxHeight?)` returns a Box. `Show()`, `SetVisible(bool)` (hidden, it is not in the sidebar, and the first tab opens in its place), `SetOrder(n)`, `SetTooltip(s)`, `Destroy()`,
  `SelectSection(groupboxName)`, `UpdateWarningBox({ Visible=true, Title="Notice", Text="", IsNormal=false })` (a banner on top of the page).
  With `SubTabs=true` it holds only `AddSubTab(name, icon?, description?, order?)` (or a table), each a Tab of its own with a segment under the header.
- Box: `SetVisible(bool)`, `Show()`, `Hide()`, `Destroy()`, `SetMaxHeight(n?)` (taller scrolls), `AddTabbox({ MaxHeight? })` (inside the card). A groupbox also `SetCollapsed(bool)`, `ToggleCollapsed()`
  (the player folds one by its title), `SetDescription(s?)`, and fields `Visible Collapsed`. A tabbox has the first four and `SetMaxHeight` too; `Show()` on one of its tabs opens it.
- icon: an asset id, or house sprout scroll hexagon globe user settings swords eye crosshair zap coins shopping gift map gauge timer bug
  sparkles activity shield wrench palette gamepad. Without one it is picked from the name.

## Elements

Every Box and dependency box has these. `AddX` returns the element.

Shared by Toggle, Slider, Dropdown and Input: options `Text? Tooltip? Disabled=false DisabledTooltip? Visible=true Callback?`, field
`Value`, methods `SetValue(v)`, `OnChanged(fn)`, `SetText(s)`, `SetDisabled(bool)`, `SetVisible(bool)`. Callback and OnChanged get the new Value.

| Call | Options | Value and extras |
|---|---|---|
| `AddToggle(idx, o)` | `Default=false Risky=false` (red) | bool; in `Toggles`. `AddKeyPicker`, `AddColorPicker` |
| `AddCheckbox(idx, o)` | same | same, drawn as a check box |
| `AddSlider(idx, o)` | `Min=0 Max=100 Default=Min Rounding=0` (decimals) `Prefix="" Suffix="" Compact=false` (one line) | number. `SetMin(n)`, `SetMax(n)`, `SetPrefix(s)`, `SetSuffix(s)`; the player can click the number to type one |
| `AddDropdown(idx, o)` | `Values={} Default? Multi=false AllowNull=false` (a second click clears) `Searchable=false` (always over 8 values) `DisabledValues={}` (shown, not pickable) `SpecialType?` "Player" or "Team" `ExcludeLocalPlayer=true` | the picked value or nil; Multi: a set `{ [value] = true }`. `SetValues(list)`, `AddValues(list)`, `SetDisabledValues(list)`, `GetActiveValues()` (Multi: a list) |
| `AddInput(idx, o)` | `Default="" Placeholder="" Numeric=false MaxLength? Finished=false` (true: only on Enter) `ClearTextOnFocus=false` | always a string: `tonumber(x.Value)` |
| `AddButton(o)` or `(text, fn)` | `Text="Button" Func? DoubleClick=false` (asks again) `Confirm?` (a question; Func runs only after a yes) `Risky=false Disabled=false Tooltip? DisabledTooltip?` | no idx, no Value. `SetText SetDisabled SetVisible`; `:AddButton(o)` puts another beside it |
| `AddLabel(text, wrap=false)` or `(idx, { Text, DoesWrap })` | rich text; wrap for more than one line | in `Labels` with an idx. `SetText SetVisible`; `AddKeyPicker`, `AddColorPicker` unless wrapped |
| `AddDivider()` | | returns nothing |
| `AddStats(o)` or `(idx, o)` | `Text?` (title) `Suffix="" Max?` (a full bar) `Bars=true Sort=true` (highest first; off with Max) | live numbers: `Set(name, number or text, shown?)`, `Remove(name)`, `Clear()`, `SetText SetVisible` |
| `AddPalette(idx, o)` | `Text="Accent Gradient" Tooltip?` | the accent as a bar that opens Customize. `Open()`, `SetVisible(bool)` |
| `AddDependencyBox()` | | a Box shown only while all match: `SetupDependencies({ { Toggles.A, true }, { Options.Mode, "Fast" } })` |
| `AddDependencyGroupbox()` | | the same as a card of its own, under the groupbox it is called on |

A Dropdown's `Values` is a list, or a map `{ [value] = "shown text" }`. "Player" and "Team" lists keep themselves up to date and give names (strings).

### Attached to a Toggle or a Label

`parent:AddKeyPicker(idx, o)` and `parent:AddColorPicker(idx, o)` return the **parent**. Get the picker from `Options[idx]`.

- KeyPicker: `Default="None"` (KeyCode name such as "F", or "MB1" "MB2" "MB3") `Mode="Toggle"` ("Hold", "Always") `Modes={"Always","Toggle","Hold"}`
  (what the player may pick) `Text?` (parent's) `SyncToggleState=false` (the key flips the parent Toggle) `NoUI=false` (true: not in the keybind list)
  `Callback(active)` `ChangedCallback(keyName)`. Value: key name; also `Mode`. `GetState()` returns whether it is active, `SetValue("F")` or
  `SetValue({ "F", "Hold" })`, `OnClick(fn(active))`, `OnChanged(fn(keyName))`.
- ColorPicker: `Default=white Transparency?` (a number adds an alpha rail) `Title?` (parent's) `Callback(color)`. Value: Color3; also `Transparency`.
  `SetValueRGB(Color3, transparency?)`, `SetValue({ h, s, v }, transparency?)`, `OnChanged(fn(color))`, `Open()`.

## Addons

- SaveManager: `SetLibrary(Library)`, `SetFolder("Hub/Game")`, `SetSubFolder(s)`, `SetIgnoreIndexes({ idx })`, `IgnoreThemeSettings()`, `BuildConfigSection(tab)`,
  `Save(name)`, `Load(name)`, `Delete(name)` (these three return ok, error), `RefreshConfigList()` (names), `SetAutoloadConfig(name)`, `GetAutoloadConfig()`, `LoadAutoloadConfig()`,
  `SetAutosave(bool)` (every change goes into the config in use), `GetAutosave()`. In its card the player picks a config to load it
- ThemeManager: `SetLibrary(Library)`, `SetFolder(s)`, `ApplyToTab(tab)`, `ApplyToGroupbox(box)`, `ApplyTheme(name or scheme)`, `SaveCustomTheme(name)`,
  `GetCustomTheme(name)`, `GetCustomThemeList()`, `Delete(name)`, `SaveDefault(name)`, `LoadDefault()`
- Without file functions both save nothing and raise no error.

## Mistakes to avoid

1. `Default` never runs the Callback. To act on a default, call your function yourself.
2. `SetValue` runs the Callback too, even when nothing changed (a Slider only when it did). Don't call it for the same element inside its own Callback.
3. `OnChanged` keeps one function: a second call replaces the first. It runs besides Callback.
4. A number as a Dropdown's `Default` is a position in `Values`. For Multi pass a list: `Default = { "Red", "Blue" }`.
5. `Toggles.X` for toggles and checkboxes, `Options.X` for all the rest, pickers included. Buttons are in neither.
6. Reusing an idx replaces the earlier element in the table and in configs.
7. Stop your loops and undo your changes in `Library:OnUnload(fn)`.
