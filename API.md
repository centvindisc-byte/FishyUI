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

- `Notify(text, seconds=4, soundId?)` or `Notify({ Title?, Description?, Time=4, Type?, Icon? })`, Type "Success" "Warning" "Error" "Info". Returns an object with `:Destroy(reason?)`, `:ChangeTitle(s)`, `:ChangeDescription(s)`, `Destroyed`.
  With `Steps=10, Step=0` it shows progress and stays until `:ChangeStep(n)` reaches Steps. `Persist=true` stays until destroyed, and so does `Time=instance`, until that is destroyed.
  Also `SoundId? Volume=3 BigIcon?` (Icon's place) `IconColor? TitleColor? DescriptionColor?` (Color3) `Callback(reason)` once it goes: "user", "timer" or "script".
- The player finds any control with the search in the menu's header (Ctrl+F). Nothing to set up.
- `Toggle(bool?)` shows or hides the menu. `Unload()` removes everything. `OnUnload(fn)`.
- `SetTheme(name)`: Dusk (default) Slate Sand Amethyst Glacier Sakura Aurora Onyx Frost Neon Ember Midnight Smoke. A look the player made wins over this and the next two.
- `SetAccentGradient(ColorSequence?)`, `ApplyScheme({ BackgroundColor?, MainColor?, AccentColor?, OutlineColor?, FontColor?, RedColor?, DarkColor? })` (Color3s), `GetScheme()`
- `SetFontFamily(name)`: Gotham Builder Roboto Nunito Ubuntu Source Titillium Josefin Oswald Merriweather Fredoka Mono
- `SetFont(Font or Enum.Font)`: any other family. `SetBackgroundImage(image)`: behind the window's content.
- `SetDPIScale(percent)`, `SetNotifySide("Left"|"Right"|"TopLeft"|"TopRight"|"BottomLeft"|"BottomRight")` (Left and Right are at the bottom; phones keep them at the top), `SetSoundEnabled(bool)`, `SetSoundVolume(0..1)`, `PlaySound(name)` (Hover Tick End Press ToggleOn ToggleOff Tab Open Close Lift Drop Deploy Ask Notify Success Warning Error), `FactoryReset()`
- `OpenCustomize(page?, part?)` (page "Paint" "Glass" "Shape" "Fonts" "Looks"), `CloseCustomize()`: the player's look editor, only while the menu is open
- `CreateLoading(info)`: a loading screen, also before CreateWindow; the menu stays shut until it is done. See Loading screen.
- `GiveSignal(connection)`: disconnected on Unload. `SafeCallback(fn, ...)`: runs fn in its own thread, errors become warnings
  (notifications too with `NotifyOnError=true`); returns what fn returned unless it waited.
- `SetIconModule({ GetAsset = function(name) })`: every icon name goes to it first (tabs, cards, notifications, pieces), so call it before them. No set comes with FishyUI.
- Fields: `Toggles Options Labels Buttons` (by idx; labels and buttons without one stand in the list part), `Tabs` (by name), `ActiveTab`, `Unloaded`, `Toggled` (menu open), `IsMobile`, `Theme`, `ThemeOrder` (the player's looks), `ToggleKeybind`
  (KeyCode, key name or KeyPicker), `KeybindFrame` (the list of keybinds; set `.Visible`, only after CreateWindow), `KeybindMenu` (`SetCollapsed(bool)`, `ToggleCollapsed()`), `ForceCheckbox=false`

## Outside the menu

All of it works before CreateWindow too and goes on Unload.

- Glass pieces on the screen the player can drag. Each returns an object with `Connections`, `Destroyed`, `Destroy()`:
  `AddDraggableLabel(text, icon?, "left"|"right")` or `({ Text, Icon?, IconPosition? })`: `.Label`, `SetText(s)`, `SetVisible(bool)`, `SetIcon(icon)`, `SetIconPosition(side)`.
  `AddDraggableButton(text, fn, excludeScaling?, excludeDragging?)` or `({ Text, Callback?, ExcludeScaling?, ExcludeDragging? })`: `.Button`, `SetText(s)`; fn gets the object.
  `AddDraggableImageButton(icon, size=24, fn, ...)` or `({ Icon, IconSize=24, Callback? })`: `.Button`, `.IconImage`, `SetIcon(icon)`, `SetIconSize(n)`.
  `AddDraggableMenu(title)` returns `frame, container, titleLabel, line, padding` instead: put your own instances in `container`, it grows with them.
- `SetWatermark(s)`, `SetWatermarkVisibility(bool)` (hidden at first): one such label.
- `AddTooltip(text, disabledText?, instance)`: only while the menu is open. Returns `.Disabled`, `Destroy()`.
- For your own frames: `MakeDraggable(frame, handle, whileMenuClosed=false)`, `MakeResizable(frame, handle, fn?)` (down to `Library.MinSize`),
  `AddOutline(frame)`, `MakeOutline(frame, corner?, zIndex?)`, `MakeLine(frame, { Position, Size })`.
- Colors that follow the look: `AddToRegistry(instance, { BackgroundColor3 = "MainColor" })` (or a function giving the value), `RemoveFromRegistry(instance)`.
  `Library.Scheme` holds the colors now: BackgroundColor MainColor AccentColor OutlineColor FontColor RedColor DestructiveColor DarkColor WhiteColor Font. Change them there, then `UpdateColorsUsingRegistry()`.
  `GetLighterColor(c)`, `GetDarkerColor(c)`, `GetBetterColor(c, add)`.
- Icons as images: `GetIcon(name)` or `GetCustomIcon(name or id)` gives `{ Url, ImageRectOffset, ImageRectSize }` or nil, `CreateIcon(icon, props?, isButton?)`, `ApplyIcon(image, icon)`, `ApplyLucideIcon(image, icon, rotation?)`.
- Small helpers: `GetTextBounds(text, font, size, width?)` (waits; width, height), `GetKeyString(KeyCode)`, `MouseIsOverFrame(frame, Vector2)`, `Validate(table, defaults)`.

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
- Tab: `AddLeftGroupbox(name, icon?, visible=true, collapsed=false, fixed=false)` (`fixed`: the player can't fold it), `AddRightGroupbox(...)` or `AddGroupbox({ Side=1, Name, IconName?, Description?, Visible=true, Collapsed=false, DisableCollapsing=false, MaxHeight? })`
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

Shared by Toggle, Slider, Dropdown and Input: options `Text? Tooltip? Disabled=false DisabledTooltip? Visible=true Callback? Changed?` (the function OnChanged sets), field
`Value`, methods `SetValue(v)`, `OnChanged(fn)`, `SetText(s)`, `SetDisabled(bool)`, `SetVisible(bool)`. Callback and OnChanged get the new Value.

Everything AddX returns, pickers and buttons too, has `Destroy()` (it leaves the tables, lists, search and dependencies as well) and the fields `Idx Type Visible Disabled Destroyed`.
After setting a field yourself, `Display()` draws it and `RunChanged()` runs the callbacks.

| Call | Options | Value and extras |
|---|---|---|
| `AddToggle(idx, o)` | `Default=false Risky=false` (red) | bool; in `Toggles`. `AddKeyPicker`, `AddColorPicker` |
| `AddCheckbox(idx, o)` | same | same, drawn as a check box |
| `AddSlider(idx, o)` | `Min=0 Max=100 Default=Min Rounding=0` (decimals) `Prefix="" Suffix="" Compact=false` (one line) `HideMax=true` (false: "5/100") `FormatDisplayValue(slider, n)` (returns the text to show) `AllowRightClickInput=true` (false: no typing) | number. `SetMin(n)`, `SetMax(n)`, `SetPrefix(s)`, `SetSuffix(s)`; the player can click the number to type one |
| `AddDropdown(idx, o)` | `Values={} Default? Multi=false AllowNull=false` (a second click clears) `Searchable=false` (always over 8 values) `DisabledValues={}` (shown, not pickable) `SpecialType?` "Player" or "Team" `ExcludeLocalPlayer=true EnablePlayerImages=false` `MaxVisibleDropdownItems=7` `DragSelect=false` (Multi: pull over rows) `ValueImages={ [value] = icon }` `FormatValue(v)` or `FormatListValue(v)` and `FormatDisplayValue(v)` (return the text for the list, for the field) | the picked value or nil; Multi: a set `{ [value] = true }`. `SetValues(list)`, `AddValues(list)`, `SetDisabledValues(list)`, `AddDisabledValues(list)`, `SetValueImages(map)`, `AddValueImages(map)`, `SetDragSelect(bool)`, `GetActiveValues()` (Multi: a list; `true` as argument: how many) |
| `AddInput(idx, o)` | `Default="" Placeholder="" Numeric=false MaxLength? Finished=false` (true: only on Enter) `ClearTextOnFocus=false ClearTextOnBlur=false` (Finished: back to Value without Enter) `VerifyValue(s)` (makes it Finished; returns true to accept) `AllowEmpty=true EmptyReset="---"` (what an empty or refused text becomes) | always a string: `tonumber(x.Value)` |
| `AddButton(o)`, `(idx, o)` or `(text, fn, idx?)` | `Text="Button" Func? DoubleClick=false` (asks again) `Confirm?` (a question; Func runs only after a yes) `Icon? Risky=false Disabled=false Visible=true Tooltip? DisabledTooltip?` | in `Buttons`, no Value. `SetText SetIcon SetDisabled SetVisible`, `AddKeyPicker` (a key that runs Func); `:AddButton(o)` puts another beside it |
| `AddLabel(text, wrap=false, idx?)`, `(o)` or `(idx, o)` | `Text DoesWrap=false Size=13 Visible=true`; rich text; wrap for more than one line | in `Labels`. `SetText SetVisible`, field `TextLabel`; `AddKeyPicker`, `AddColorPicker` unless wrapped |
| `AddDivider(text?)` or `(o)` | `Text? Margin=0 MarginTop? MarginBottom?` | `SetVisible` |
| `AddStats(o)` or `(idx, o)` | `Text?` (title) `Suffix="" Max?` (a full bar) `Bars=true Sort=true` (highest first; off with Max) | live numbers: `Set(name, number or text, shown?)`, `Remove(name)`, `Clear()`, `SetText SetVisible` |
| `AddPalette(idx, o)` | `Text="Accent Gradient" Tooltip?` | the accent as a bar that opens Customize. `Open()`, `SetVisible(bool)` |
| `AddImage(idx, o)` | `Image` (asset id, address, or an icon name) `Color=white Transparency=0 BackgroundTransparency=0` (of the field behind it) `ScaleType=Enum.ScaleType.Fit RectOffset? RectSize? Height=200` | `SetImage SetColor SetTransparency SetScaleType SetRectOffset SetRectSize` |
| `AddVideo(idx, o)` | `Video` (asset id) `Playing=false Looped=false Volume=1 Height=200` | `Play() Pause()`, `SetVideo SetPlaying SetLooped SetVolume` |
| `AddViewport(idx, o)` | `Object` (a part or model) `Clone=true` (false: takes the object itself) `Camera? AutoFocus=true Interactive=false` (drag turns it, wheel or pinch zooms) `Height=200` | `SetObject(object, clone=false)`, `Focus()`, `Rotate(yaw, pitch)` (degrees), `Zoom(studs)`, `LookAt(position?)`, `SetDistance(n)`, `GetDistance()`, `SetCamera(camera)`, `SetCameraCFrame(cf)`, `GetCameraCFrame()`, `SetFieldOfView(n)`, `SetInteractive(bool)` |
| `AddUIPassthrough(idx, o)` | `Instance` (your own Frame or other GuiObject) `Height=24` | `SetInstance(frame)` |
| `AddDependencyBox()` | | a Box shown only while all match: `SetupDependencies({ { Toggles.A, true }, { Options.Mode, "Fast" } })` |
| `AddDependencyGroupbox()` | | the same as a card of its own, under the groupbox it is called on |

`AddSettings({ Width=250 })` on a Toggle, Label, Input, Dropdown or Button puts a gear there and returns a Box that opens under it, for any elements; also `Open()`, `Close()`, `Toggle()`, `SetWidth(n)`.

Image, Video, Viewport and UIPassthrough also have `Visible=true`, `SetHeight(n)`, `SetVisible(bool)` and `Destroy()`; they are in `Options`, never in configs.

A Dropdown's `Values` is a list, in which `Library:DropdownDivider(title?)` draws a line, or a map `{ [value] = "shown text" }`. "Player" and "Team" lists keep themselves up to date and give names (strings).

### Attached to a Toggle or a Label (KeyPicker: or a Button)

`parent:AddKeyPicker(idx, o)` and `parent:AddColorPicker(idx, o)` return the **parent**. Get the picker from `Options[idx]`.

- KeyPicker: `Default="None"` (KeyCode name such as "F", or "MB1" "MB2" "MB3") `Mode="Toggle"` ("Hold", "Always", "Press": runs on each press; always so on a Button) `Modes={"Always","Toggle","Hold"}`
  (what the player may pick) `Text?` (parent's) `SyncToggleState=false` (the key flips the parent Toggle) `NoUI=false` (true: not in the keybind list)
  `DefaultModifiers={}` (held with it: "LAlt" "RAlt" "LCtrl" "RCtrl" "LShift" "RShift" "Tab" "CapsLock") `Blacklisted Whitelisted BlacklistedModifiers WhitelistedModifiers={}` (what the player may pick)
  `WaitForCallback=false` (Press: ignores presses until the functions are done) `Callback(active)` `Clicked(active)` `ChangedCallback(keyName, modifierKeyCodes)`. Value: key name; also `Mode Modifiers DisplayValue` ("LCtrl + F").
  `GetState()` returns whether it is active, `SetValue("F")` or `SetValue({ "F", "Hold", { "LCtrl" } })`, `OnClick(fn(active))`, `OnChanged(fn(keyName))`, `DoClick()`, `SetText(s)`, `SetMenuVisibility(bool)` (in the keybind list).
- ColorPicker: `Default=white Transparency?` (a number adds an alpha rail) `Title?` (parent's) `Callback(color)`. Value: Color3; also `Transparency=0 Hue Sat Vib`.
  `SetValueRGB(Color3, transparency?)`, `SetValue({ h, s, v } or Color3, transparency?)`, `SetHSVFromRGB(Color3)` (the fields only), `OnChanged(fn(color))`, `Open()`.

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
  `SaveJSON()` and `LoadJSON(text)` (a config as text), `SetLoadingOrder(true, { "Dropdown", "Toggle" })`, `SaveAutoloadConfig(name)`, `DeleteAutoLoadConfig()`,
  `SetAutosave(bool)` (every change goes into the config in use), `GetAutosave()`. In its card the player picks a config to load it
- ThemeManager: `SetLibrary(Library)`, `SetFolder(s)`, `ApplyToTab(tab)`, `ApplyToGroupbox(box)`, `ApplyTheme(name or scheme)`, `SaveCustomTheme(name)`,
  `GetCustomTheme(name)`, `GetCustomThemeList()`, `Delete(name)`, `SaveDefault(name)`, `LoadDefault()`,
  `SetDefaultTheme(scheme)` (the start, until the player has a look), `GetDefaultTheme()`, `DeleteDefaultTheme()`, `SaveJSON()`, `LoadJSON(text)`, `CreateGroupBox(tab)`
- Without file functions both save nothing and raise no error.

## Mistakes to avoid

1. `Default` never runs the Callback. To act on a default, call your function yourself.
2. `SetValue` runs the Callback too, even when nothing changed (a Slider only when it did). Don't call it for the same element inside its own Callback.
3. `OnChanged` keeps one function: a second call replaces the first. It runs besides Callback.
4. A number as a Dropdown's `Default` is a position in `Values`. For Multi pass a list: `Default = { "Red", "Blue" }`.
5. `Toggles.X` for toggles and checkboxes, `Options.X` for all the rest, pickers included. `Buttons.X` for a button with an idx.
6. Reusing an idx replaces the earlier element in the table and in configs.
7. Stop your loops and undo your changes in `Library:OnUnload(fn)`.
