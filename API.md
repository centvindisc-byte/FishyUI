# FishyUI API for AI

All you need to write a script with FishyUI, in about 2,600 tokens. Don't open `Library.lua` (over 90,000 tokens, names shortened).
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
- `CreateLoading(info)`: a loading screen, also before CreateWindow; the menu stays shut until it is done. See Loading screen.
- Fields: `Toggles Options Labels` (by idx), `Unloaded`, `Toggled` (menu open), `IsMobile`, `Theme`, `ThemeOrder` (the player's looks), `ToggleKeybind`
  (KeyCode, key name or KeyPicker), `KeybindFrame` (the list of keybinds; set `.Visible`, only after CreateWindow), `ForceCheckbox=false`

## Window, tabs, cards

- Window: `AddTab(name, icon?, description?)` returns Tab. `SetTitle(s)`, `SetFooter(s)`, `SetCornerRadius(n)`, `SetAlwaysOnTop(bool)`,
  `GetTabOrder()`, `SetTabOrder({ names })`,
  `AddDialog({ Title="Are you sure?", Description="", Dismissable=true, Buttons={ { Text="Cancel" }, { Text="Delete", Risky=true, Func=fn } } })`: a question
  over the menu (`Primary=true` for the main answer); returns an object with `:Dismiss()`. Fields you may set: `OnTabOrderChanged = function(names)`, `OnThemeChanged = function(name)`.
- Tab: `AddLeftGroupbox(name, icon?, collapsed=false)`, `AddRightGroupbox(...)` return a Box (`Box:SetCollapsed(bool)`; the player folds one by its title). `AddLeftTabbox(name?)`, `AddRightTabbox(name?)` return a
  Tabbox; `Tabbox:AddTab(name)` returns a Box. `Show()`, `SelectSection(groupboxName)`,
  `UpdateWarningBox({ Visible=true, Title="Notice", Text="", IsNormal=false })` (a banner on top of the page).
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
| `AddImage(idx, o)` | `Image` (asset id, address, or an icon name) `Color=white Transparency=0 BackgroundTransparency=0` (of the field behind it) `ScaleType=Enum.ScaleType.Fit RectOffset? RectSize? Height=200` | `SetImage SetColor SetTransparency SetScaleType SetRectOffset SetRectSize` |
| `AddVideo(idx, o)` | `Video` (asset id) `Playing=false Looped=false Volume=1 Height=200` | `Play() Pause()`, `SetVideo SetPlaying SetLooped SetVolume` |
| `AddViewport(idx, o)` | `Object` (a part or model) `Clone=true` (false: takes the object itself) `Camera? AutoFocus=true Interactive=false` (drag turns it, wheel or pinch zooms) `Height=200` | `SetObject(object, clone=false)`, `Focus()`, `Rotate(yaw, pitch)` (degrees), `Zoom(studs)`, `LookAt(position?)`, `SetDistance(n)`, `GetDistance()`, `SetCamera(camera)`, `SetCameraCFrame(cf)`, `GetCameraCFrame()`, `SetFieldOfView(n)`, `SetInteractive(bool)` |
| `AddUIPassthrough(idx, o)` | `Instance` (your own Frame or other GuiObject) `Height=24` | `SetInstance(frame)` |
| `AddDependencyBox()` | | a Box shown only while all match: `SetupDependencies({ { Toggles.A, true }, { Options.Mode, "Fast" } })` |

A Dropdown's `Values` is a list, or a map `{ [value] = "shown text" }`. "Player" and "Team" lists keep themselves up to date and give names (strings).

Image, Video, Viewport and UIPassthrough also have `Visible=true`, `SetHeight(n)`, `SetVisible(bool)` and `Destroy()`; they are in `Options`, never in configs.

### Attached to a Toggle or a Label

`parent:AddKeyPicker(idx, o)` and `parent:AddColorPicker(idx, o)` return the **parent**. Get the picker from `Options[idx]`.

- KeyPicker: `Default="None"` (KeyCode name such as "F", or "MB1" "MB2" "MB3") `Mode="Toggle"` ("Hold", "Always") `Modes={"Always","Toggle","Hold"}`
  (what the player may pick) `Text?` (parent's) `SyncToggleState=false` (the key flips the parent Toggle) `NoUI=false` (true: not in the keybind list)
  `Callback(active)` `ChangedCallback(keyName)`. Value: key name; also `Mode`. `GetState()` returns whether it is active, `SetValue("F")` or
  `SetValue({ "F", "Hold" })`, `OnClick(fn(active))`, `OnChanged(fn(keyName))`.
- ColorPicker: `Default=white Transparency?` (a number adds an alpha rail) `Title?` (parent's) `Callback(color)`. Value: Color3; also `Transparency`.
  `SetValueRGB(Color3, transparency?)`, `SetValue({ h, s, v }, transparency?)`, `OnChanged(fn(color))`, `Open()`.

## Loading screen

```lua
local Loading = Library:CreateLoading({ Title = "My Hub", TotalSteps = 3 })
Loading:SetMessage("Loading") Loading:SetDescription("Finding the game") Loading:SetCurrentStep(1)
-- CreateWindow and everything on it
Loading:Continue() -- closes it (Destroy does the same) and opens the menu
```

- Options: `Title="FishyUI" Icon? IconSize=UDim2.fromOffset(30,30) LoadingIcon?` (a ring) `LoadingIconColor? LoadingIconTweenTime=1` (seconds a turn; 0 stops) `CurrentStep=0`
  `TotalSteps=10 WindowWidth=450 WindowHeight=275 ContentWidth=450` (with the side page) `SidebarWidth=250 ShowSidebar=false AutoResizeHeight=false` (grow with the text) `AlwaysOnTop=true`
- `SetTotalSteps(n)`, `SetLoadingIcon(icon)`, `SetLoadingIconColor(Color3)`, `SetLoadingIconTweenTime(n)`, `SetWindowWidth SetWindowHeight SetContentWidth SetSidebarWidth` (n)
- Side page: `Loading.Sidebar` is a Box, so it takes every element; `ShowSidebarPage(bool)`.
- Error page: `SetErrorMessage(s)`, `SetErrorButtons({ Retry = { Title?, Variant="Primary"` ("Secondary" "Destructive" "Ghost") `, Callback(Loading)? } })`, `ShowErrorPage(bool)`.
- One at a time: `Library.ActiveLoading`. Fields: `CurrentStep TotalSteps IsError Destroyed ScreenGui`.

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
