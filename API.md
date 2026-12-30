# FishyUI API

All of FishyUI in about 6200 tokens. Most scripts need only the first 2,700: skip "Rarely needed" unless you miss something.
Don't open `Library.lua` (over 90,000 tokens, names shortened). The calls are close to Obsidian's, but use only what is listed here.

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
Farm:AddToggle("AutoFarm", { Text = "Auto farm" }):AddKeyPicker("AutoFarmKey", { Default = "F", SyncToggleState = true })
Farm:AddSlider("Radius", { Text = "Radius", Default = 45, Min = 10, Max = 120, Suffix = " studs" })

local Settings = Window:AddTab("Settings", "settings")
ThemeManager:SetLibrary(Library)
ThemeManager:SetFolder("MyHub")
ThemeManager:ApplyToTab(Settings)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetFolder("MyHub")
SaveManager:BuildConfigSection(Settings)
SaveManager:LoadAutoloadConfig() -- once every element exists

task.spawn(function() -- one loop per feature, outside callbacks, so it never runs twice
    while not Library.Unloaded do
        if Toggles.AutoFarm.Value then
            -- work, using Options.Radius.Value
        end
        task.wait(0.5)
    end
end)
```

## Notation

`o` is a table of options: `Name=x` has the default x, `Name?` is nil by default. All methods use `:`.
`idx` is a unique string, the element's key in `Library.Toggles` (toggles, checkboxes) or `Library.Options` (the rest) and in saved configs.

## Window, tabs, cards

- `Library:CreateWindow(o)` returns the Window, one per loaded library: `Title="" Footer="" Brand="Fishy Studios"` (line under the title, "" hides it)
  `Icon?` (beside the title) `Size=UDim2.fromOffset(760, 600)` (at least 600x400) `ToggleKeybind=Enum.KeyCode.RightControl Theme? AutoShow=true`
- `Window:AddTab(name, icon?, description?)` returns a Tab.
- `Tab:AddLeftGroupbox(name, icon?)`, `Tab:AddRightGroupbox(name, icon?)` return a Box, the card that elements go in.
- `Tab:AddLeftTabbox()`, `Tab:AddRightTabbox()` return a Tabbox, one card with several pages: `Tabbox:AddTab(name, icon?)` returns a Box.
- All of them have `SetVisible(bool)` and `Destroy()`. `Show()` on a Tab or a page of a Tabbox opens it.
- `Tab:UpdateWarningBox({ Visible=true, Title="Notice", Text="", IsNormal=false })`: a banner on top of the page (`IsNormal`: a hint, not a warning).
- `Window:AddDialog({ Title="Are you sure?", Description="", Dismissable=true, Buttons={ { Text="Cancel" }, { Text="Delete", Risky=true, Func=fn } } })`: a question
  over the menu, which opens for it. An answer closes it and runs its Func; `Primary=true` marks the main one. `Dismissable`: a click beside it closes it too. Returns an object with `:Dismiss()`.
- icon: an asset id, or one of these Lucide names. Other Lucide names that begin with one of them work too ("shield-half").
  Without an icon, tabs, cards, buttons and notifications pick one that fits their words; `false` (tabs, cards, buttons) is none.
  house sprout scroll hexagon globe user settings swords eye crosshair zap coins shopping-bag gift map-pin gauge timer bug sparkles activity shield
  wrench palette gamepad-2 keyboard check triangle-alert circle-x bell info search grip chevron-down chevron-up fish leaf trees carrot apple flower-2
  egg paw-print bone cat dog bird rabbit turtle feather worm cloud sun moon snowflake flame droplet wind mountain waves tent-tree anchor ship plane
  rocket car train-front gem crown trophy medal star heart skull ghost sword axe pickaxe hammer bomb target radar scan key lock lock-open eye-off
  users user-plus bot brain cpu server database wifi battery plug power terminal code folder save download upload copy clipboard-list trash-2 pencil
  link image camera video music volume-2 mic message-circle mail phone send calendar clock hourglass history refresh-cw repeat play pause square
  skip-forward plus minus x circle-check circle-help list layers layout-dashboard layout-grid package backpack briefcase wallet banknote piggy-bank
  shopping-cart store tag percent chart-line trending-up sliders-horizontal toggle-right mouse-pointer-click move maximize footprints person-standing
  dumbbell hand magnet flask-conical wand-sparkles dices puzzle book-open ticket party-popper utensils candy flag compass route castle door-open bed
  lightbulb infinity hash type monitor smartphone shirt heart-pulse pill shield-check ban log-out text-cursor-input square-stack

## Elements

On any Box. Each call returns the element, unless it says otherwise.

Toggle, Slider, Dropdown and Input share the options `Text? Tooltip? Disabled=false DisabledTooltip? Visible=true Callback?`, the field `Value` and the methods
`SetValue(v) OnChanged(fn) SetText(s) SetDisabled(bool) SetVisible(bool)`. `Callback` and `fn` get the new Value; `fn` runs once Callback is through. `SetValue` comes back after both, so a loop belongs in a thread of its own. Every element has `Destroy()`.

- `AddToggle(idx, o)`, `AddCheckbox(idx, o)`: `Default=false Risky=false` (red). Value: bool.
- `AddSlider(idx, o)`: `Min=0 Max=100 Default=Min Rounding=0` (decimals) `Prefix="" Suffix="" Compact=false` (one line) `HideMax=true` (false: "5/100")
  `AllowRightClickInput=true` (a click on the number types one) `FormatDisplayValue(slider, n)` (returns the text shown). Value: number.
  `SetMin(n) SetMax(n) SetPrefix(s) SetSuffix(s)`.
- `AddDropdown(idx, o)`: `Values={} Default? Multi=false AllowNull=false` (a second click clears) `Placeholder="Select..." Searchable=false` (always over 8 values)
  `SpecialType?` ("Player" or "Team": a list that keeps itself up to date and gives names) `ExcludeLocalPlayer=true DisabledValues={}` (shown, not pickable).
  Value: what is picked, or nil. With Multi a set `{ [value] = true }`, and `GetActiveValues()` gives a list.
  `Values` is a list, or a map `{ [value] = "shown text" }`. `SetValues(list)` (drops picks that are gone, without the Callback) `AddValues(list) SetDisabledValues(list) AddDisabledValues(list)`.
- `AddInput(idx, o)`: `Default="" Placeholder="" Numeric=false MaxLength? Finished=false` (true: only on Enter) `ClearTextOnFocus=false`.
  Value: always a string, so `tonumber(x.Value)`.
- `AddButton(text, fn)` or `(o)`: `Text="Button" Func? Confirm?` (a question; Func runs only after a yes) `DoubleClick=false` (asks for a second click) `Icon? Risky=false`
  `Disabled=false DisabledTooltip? Tooltip? Visible=true`. `SetText(s) SetIcon(icon) SetDisabled(bool) SetVisible(bool)`. `button:AddButton(...)` puts another beside it.
- `AddLabel(text, wrap=false)` or `({ Text, DoesWrap=false, Size=13, Visible=true })`: rich text; wrap for more than one line. `SetText(s) SetVisible(bool)`.
- `AddDivider(text?)`
- `AddStats({ Text?, Suffix="", Max?, Bars=true, Sort=true })`: rows of live numbers with bars, the highest first. `Max` says what a full bar is, and keeps the order.
  `Set(name, number or text, shownText?) Remove(name) Clear() SetText(s) SetVisible(bool)`.
- `AddDependencyBox()` returns a Box that shows only while all of these match: `box:SetupDependencies({ { Toggles.A, true }, { Options.Mode, "Fast" } })`. A Multi dropdown matches when that value is among its picks.
- `element:AddSettings({ Width=250 })` on a Toggle, Dropdown, Input, Button or unwrapped Label puts a gear there and returns a Box that opens under it.
- `AddImage`, `AddVideo`, `AddViewport` (3D) and `AddUIPassthrough` (your own Frame): see Rarely needed.

`parent:AddKeyPicker(idx, o)` (on a Toggle, Button or unwrapped Label), and `parent:AddColorPicker(idx, o)` (on a Toggle or unwrapped Label) return the **parent**.
The picker itself is `Options[idx]`:

- KeyPicker: `Default="None"` (a KeyCode name such as "F", or "MB1" "MB2" "MB3") `Mode="Toggle"` ("Hold", "Always", or "Press": runs on each press, always so on a Button)
  `Modes={ "Always", "Toggle", "Hold" }` (what the player may choose) `SyncToggleState=false` (the key flips the parent Toggle) `Text?` (parent's) `NoUI=false`
  (true: not in the keybind list) `Callback(active)`. Value: the key's name. `GetState()` is whether it is active.
  `SetValue("F")` or `SetValue({ "F", "Hold" })`, `OnChanged(fn(keyName))`.
- ColorPicker: `Default=white Transparency?` (a number adds a slider for it) `Title?` (parent's text) `Callback(color)`. Value: Color3; field `Transparency`.
  `SetValueRGB(Color3, transparency?) OnChanged(fn(color))`.

## Library

- `Notify(text, seconds=4)` or `Notify({ Title?, Description?, Time=4, Type?, Icon? })`, Type "Success" "Warning" "Error" "Info". Returns an object with
  `:ChangeTitle(s) :ChangeDescription(s) :Destroy()`. With `Steps=10` it shows progress, and stays until `:ChangeStep(n)` reaches Steps. `Persist=true` stays until destroyed.
- `Toggle(bool?)` shows or hides the menu. `Unload()` removes everything, `OnUnload(fn)` runs fn then. `GiveSignal(connection)` disconnects it then.
- `SetTheme(name)`: Dusk (default) Slate Sand Amethyst Glacier Sakura Aurora Onyx Frost Neon Ember Midnight Smoke. A look the player made wins over what a script sets.
- `SetFontFamily(name)`: Gotham (default) Builder Roboto Nunito Ubuntu Source Titillium Josefin Oswald Merriweather Fredoka Mono
- `SetDPIScale(percent)`, `SetNotifySide(side)` ("Right" or "BottomRight", "Left" or "BottomLeft", "TopRight" "TopLeft"), `SetSoundEnabled(bool)`, `SetSoundVolume(0..1)`
- `OpenCustomize()`: the player's look editor, only while the menu is open.
- Fields: `Unloaded`, `Toggled` (menu open), `IsMobile`, `ToggleKeybind` (KeyCode, key name or KeyPicker), `KeybindFrame` (the list of keybinds: set its `Visible` to true
  after CreateWindow to show it).
- The player can search (Ctrl+F), fold cards, reorder tabs and restyle the menu. Nothing to set up.

**Screens** need no code either. Where the window doesn't fit, it first gets a little smaller as a whole, then shows less of a page at once, so words stay readable; it has its own size back once there is room.
Without a `Size` from you it is drawn at 115 % on tablets and up to 200 % on screens above 1440p. `SetDPIScale` always wins, 100 included, and `Library.DPIScale` says only what that was set to.

**Phones** need no code of their own. The menu fills the screen (upright in one column, the right cards under the left ones) and minimises into a pill to tap. `SetDPIScale` stops at 100,
notifications come at the top. Keys are hidden on toggles and buttons, so never make a key the only way to do something.

## Mistakes to avoid

1. `Default` never runs the Callback. To act on a default, call your function yourself.
2. `SetValue` runs the Callback even when nothing changed (a Slider only when it did). Don't call it for the same element inside its own Callback.
3. `OnChanged` keeps one function: a second call replaces the first. It runs after Callback.
4. A number as a Dropdown's `Default` is a position in `Values`. For Multi pass a list: `Default = { "Red", "Blue" }`.
5. `Toggles.X` for toggles and checkboxes, `Options.X` for all others, pickers included. Reusing an idx replaces the earlier element there and in configs.
6. Stop your loops and undo your changes in `Library:OnUnload(fn)`.

# Rarely needed

## More for elements

- Every element has the fields `Idx Type Visible Disabled Destroyed`. After setting a field yourself, `Display()` draws it and `RunChanged()` runs the callbacks. The option `Changed` is what OnChanged sets.
- With an idx, `AddButton(idx, o)` or `(text, fn, idx)`, `AddLabel(idx, o)` or `(text, wrap, idx)` and `AddStats(idx, o)` are in `Library.Buttons` and `Library.Labels` (stats too); without one in the list part of those. `label.TextLabel` is the instance.
- `AddDivider({ Text?, Margin=0, MarginTop?, MarginBottom? })`, `SetVisible(bool)`
- Dropdown: `MaxVisibleDropdownItems=7 EnablePlayerImages=false DragSelect=false` (Multi: pull over rows) `ValueImages={ [value] = icon } FormatValue(v)` (returns the text for a value; `FormatListValue` only in the list,
  `FormatDisplayValue` only in the field). `SetDragSelect(bool) SetValueImages(map) AddValueImages(map)`, `GetActiveValues(true)` (how many). `Library:DropdownDivider(title?)` in `Values` draws a line.
- Input: `VerifyValue(s)` (makes it Finished; returns true to accept) `AllowEmpty=true EmptyReset="---"` (replaces an empty or refused text) `ClearTextOnBlur=false` (Finished: left without Enter, it goes back to Value)
- KeyPicker: `DefaultModifiers={}` (held with it: "LAlt" "RAlt" "LCtrl" "RCtrl" "LShift" "RShift" "Tab" "CapsLock") `Whitelisted Blacklisted WhitelistedModifiers BlacklistedModifiers={}` (what the player may pick)
  `WaitForCallback=false` (Press: ignores presses until the functions are done) `Clicked(active)` (as Callback) `ChangedCallback(keyName, modifierKeyCodes)`. Fields `Mode Modifiers DisplayValue` ("LCtrl + F").
  `SetValue({ "F", "Hold", { "LCtrl" } })`, `OnClick(fn(active)) DoClick() SetText(s) SetMenuVisibility(bool)` (in the keybind list)
- ColorPicker: `SetValue({ h, s, v } or Color3, transparency?) Open()`, fields `Hue Sat Vib`; `SetHSVFromRGB(Color3)` sets only those.
- A gear's Box: `Open() Close() Toggle() SetWidth(n)`
- `AddPalette(idx, { Text="Accent Gradient", Tooltip? })`: the accent as a bar that opens Customize. `Open()`
- `AddDependencyGroupbox()`: a dependency box as a card of its own, under the groupbox it is called on.

## More for windows, tabs and cards

- `CreateWindow`: `Center=true Position=UDim2.fromOffset(6, 6)` (with Center=false) `CornerRadius=14 NotifySide="Right" AlwaysOnTop=false Font? BackgroundImage? Resizable=true DisableSearch=false`
  `Compact=false` (icons alone in the sidebar) `UnlockMouseWhileOpen=false` (frees the mouse in first person) `BubbleText?` (the pill's words; Title) `MobileButtonsSide="Right"` (the pill's first place on a phone)
  `Profile?` (true: the player's picture, name and the footer at the bottom of the sidebar; or `{ Name?, Text?, Image? }`; not on phones)
  `Bubble=true` (false: no pill, the menu just hides, and a phone can't open it again unless you call `Library:Toggle()`)
- Window: `SetTitle(s)` or `ChangeTitle`, `SetFooter(s) SetCornerRadius(n) SetAlwaysOnTop(bool) SetBackgroundImage(id)` ("" removes it) `Toggle(bool?) GetTabOrder() SetTabOrder({ names })`
  `ShowTabInfo(title, description?)` (what the open page's header says) `HideTabInfo()` (back to its own). Not on phones: `SetCompact(bool) IsSidebarCompacted() GetSidebarWidth() SetSidebarWidth(n) SetProfile(true, table or nil)`.
  Fields you may set: `OnTabOrderChanged = function(names)`, `OnThemeChanged = function(name)`.
- `AddTab(name, icon?, description?, order?)` or `({ Name, Icon?, Description?, Tooltip?, Order?, Group?, Badge?, SubTabs=false })`. Tabs with the same Group (a text) stand together under it as a heading. Badge: a short text, a number, or true for a dot.
  With SubTabs the Tab holds only `Tab:AddSubTab(...)` (same arguments), each a Tab of its own in a bar on the page.
  `AddKeyTab(...)` is a page of one card, a Box with `AddKeyBox(function(key) end)`. `AddCustomTab(...)` returns an empty Frame to fill yourself, and its Tab.
- Tab: `SetOrder(n) SetTooltip(s) SetBadge(text, number, true or nil) SelectSection(cardName)`, `AddLeftGroupbox(name, icon?, visible=true, collapsed=false, fixed=false)` (fixed: the player can't fold it), `AddLeftTabbox(name?)`, the right ones too.
  `AddGroupbox({ Side=1, Name, IconName?, Description?, Visible=true, Collapsed=false, DisableCollapsing=false, MaxHeight? })`, `AddTabbox({ Side=1, Name?, MaxHeight? })`: Side 1 "Left", 2 "Right"; a card higher than MaxHeight scrolls.
- Box: `Show() Hide() SetMaxHeight(n?) AddTabbox({ MaxHeight? })` (inside the card). A groupbox also `SetCollapsed(bool) ToggleCollapsed() SetDescription(s?)`, fields `Visible Collapsed`. `Tabbox:AddTab(name, icon?, maxHeight?)`.
- `Window:AddDialog(idx, { Title, Description, Icon?, TitleColor?, DescriptionColor?, AutoDismiss=true, OutsideClickDismiss=true, FooterButtons={ [key]={ Title, Variant="Primary", Order=0, WaitTime=0, Callback(dialog)? } } })`:
  Variant "Primary" "Secondary" "Destructive" "Ghost"; WaitTime: seconds before it can be clicked. `Library.Dialogues[idx]` while open.
- Any dialog: `SetTitle(s) SetDescription(s) AddFooterButton(key, o) RemoveFooterButton(key) SetButtonDisabled(key, bool) SetButtonOrder(key, n)`. The key of one in `Buttons` is its number.

## More for the library

- `Notify`: `SoundId? Volume=3 BigIcon?` (replaces Icon) `IconColor? TitleColor? DescriptionColor?` (Color3) `Step=0 Time=instance` (stays until that is destroyed) `Callback(reason)` ("user", "timer" or "script") once it goes.
  `Notify(text, seconds, soundId?)`, `:Destroy(reason?)`, field `Destroyed`
- `SetAccentGradient(ColorSequence?) ApplyScheme({ BackgroundColor?, MainColor?, AccentColor?, OutlineColor?, FontColor?, RedColor?, DarkColor? }) GetScheme() SetFont(Font or Enum.Font) SetBackgroundImage(image)`
  `FactoryReset()` (look, font and sounds) `OpenCustomize(page?, part?)` ("Paint" "Glass" "Shape" "Fonts" "Looks") `CloseCustomize()`
- `PlaySound(name)`: Hover Tick End Press ToggleOn ToggleOff Tab Open Close Lift Drop Deploy Ask Notify Success Warning Error
- `SafeCallback(fn, ...)` runs fn, waits for it and returns what it returned. An error becomes a warning, with `Library.NotifyOnError = true` a notification too.
- `SetIconModule({ GetAsset = function(name) end })`: every icon name goes to it first, so set it before the tabs. No set comes with FishyUI.
- Fields: `Tabs` (by name) `ActiveTab Theme ThemeOrder` (the player's looks) `ForceCheckbox=false`, `KeybindMenu` with `SetCollapsed(bool) ToggleCollapsed()`

## Pictures, videos, 3D, your own frames

On any Box; in `Options`, never in configs. All have `Visible=true Height=200` (a passthrough 24) `SetVisible(bool) SetHeight(n)`. The other `Set...` take the option's new value.

- `AddImage(idx, o)`: `Image` (asset id, address or icon name) `Color=white Transparency=0 BackgroundTransparency=0` (the field behind it) `ScaleType=Enum.ScaleType.Fit RectOffset? RectSize?`.
  `SetImage SetColor SetTransparency SetScaleType SetRectOffset SetRectSize`
- `AddVideo(idx, o)`: `Video` (asset id) `Playing=false Looped=false Volume=1`. `Play() Pause() SetVideo SetPlaying SetLooped SetVolume`
- `AddViewport(idx, o)`: `Object` (a part or model) `Clone=true` (false: takes the object itself) `Interactive=false` (drag turns it, wheel or pinch zooms) `AutoFocus=true Camera?`. `SetInteractive SetObject(object, clone=false) Focus()`
  `Rotate(yaw, pitch)` (degrees) `Zoom(studs) LookAt(position?) SetDistance(n) GetDistance() SetCamera SetCameraCFrame(cf) GetCameraCFrame() SetFieldOfView(n)`
- `AddUIPassthrough(idx, { Instance = frame })`: any GuiObject. `SetInstance`

## Loading screen

```lua
local Loading = Library:CreateLoading({ Title = "My Hub", TotalSteps = 3 }) -- before CreateWindow; the menu stays shut
Loading:SetMessage("Loading") Loading:SetDescription("Finding the game") Loading:SetCurrentStep(1)
-- CreateWindow and everything on it
Loading:Continue() -- closes it and opens the menu, as Destroy does
```

- Options: `Title="FishyUI" Icon? IconSize=UDim2.fromOffset(30, 30) LoadingIcon?` (a ring) `LoadingIconColor? LoadingIconTweenTime=1` (seconds a turn; 0 stops it) `CurrentStep=0 TotalSteps=10 WindowWidth=450 WindowHeight=275`
  `ContentWidth=450` (with the side page) `SidebarWidth=250 ShowSidebar=false AutoResizeHeight=false` (grows with the text) `AlwaysOnTop=true`
- `SetTotalSteps SetLoadingIcon SetLoadingIconColor SetLoadingIconTweenTime SetWindowWidth SetWindowHeight SetContentWidth SetSidebarWidth` take the option's new value.
- `ShowSidebarPage(bool)`: a page beside it. `Loading.Sidebar` is its Box.
- `SetErrorMessage(s) SetErrorButtons({ [key]={ Title?, Variant="Primary", Callback(Loading)? } }) ShowErrorPage(bool)`, variants as in dialogs
- One at a time: `Library.ActiveLoading`. Fields `CurrentStep TotalSteps IsError Destroyed ScreenGui`

## Outside the menu

On `Library`, before CreateWindow too. All of it goes on Unload.

- `SetWatermark(s) SetWatermarkVisibility(bool)` (hidden at first)
- Glass pieces the player can drag. `AddDraggableLabel(text, icon?, side?)` or `({ Text, Icon?, IconPosition? })`, `AddDraggableButton(text, fn, excludeScaling?, excludeDragging?)` or `({ Text, Callback?, ExcludeScaling?, ExcludeDragging? })`,
  `AddDraggableImageButton(icon, size=24, fn, ...)` or `({ Icon, IconSize=24, Callback? })`. fn gets the object they return:
  `SetText(s) SetVisible(bool) SetIcon(icon) SetIconPosition("left" or "right") SetIconSize(n) Destroy()`, fields `Label` or `Button`, `IconImage Connections Destroyed`.
- `AddDraggableMenu(title)` returns `frame, container, titleLabel, line, padding`: put your own instances in `container`, it grows with them.
- `AddTooltip(text, disabledText?, instance)`: only while the menu is open. Returns an object with `Disabled` and `Destroy()`.
- Your own frames: `MakeDraggable(frame, handle, whileMenuClosed=false) MakeResizable(frame, handle, fn?)` (down to `Library.MinSize`) `AddOutline(frame) MakeOutline(frame, corner?, zIndex?) MakeLine(frame, { Position, Size })`
- Colors that follow the look: `AddToRegistry(instance, { BackgroundColor3 = "MainColor" })` (or a function giving the value) `RemoveFromRegistry(instance)`. `Library.Scheme` has the names:
  BackgroundColor MainColor AccentColor OutlineColor FontColor RedColor DestructiveColor DarkColor WhiteColor Font. Change them there, then call `UpdateColorsUsingRegistry()`.
- `GetLighterColor(c) GetDarkerColor(c) GetBetterColor(c, add) GetTextBounds(text, font, size, width?)` (waits; width, height) `GetKeyString(KeyCode) MouseIsOverFrame(frame, Vector2) Validate(table, defaults)`
- Icons as images: `GetIcon(name)` or `GetCustomIcon(name or id)` gives `{ Url, ImageRectOffset, ImageRectSize }` or nil, for `CreateIcon(icon, props?, isButton?)` and `ApplyIcon(image, icon)` or `ApplyLucideIcon(image, icon, rotation?)`, which take a name as well.

## More for the addons

Without file functions both save nothing and raise no error.

- SaveManager: `SetIgnoreIndexes({ idx })` (never saved) `SetSubFolder(s)`, `Save(name) Load(name) Delete(name)` (return ok, error) `RefreshConfigList()` (names) `SaveJSON() LoadJSON(text)` (a config as text)
  `SetAutoloadConfig(name)` or `SaveAutoloadConfig`, `GetAutoloadConfig() DeleteAutoLoadConfig() SetAutosave(bool) GetAutosave()`, `SetLoadingOrder(true, { "Dropdown", "Toggle" })` (these types first)
- ThemeManager: `ApplyToGroupbox(box) CreateGroupBox(tab) ApplyTheme(name or scheme) SaveCustomTheme(name) GetCustomTheme(name) GetCustomThemeList() Delete(name) SaveJSON() LoadJSON(text)`
  `SaveDefault(name) LoadDefault() GetDefaultTheme() DeleteDefaultTheme()`, `SetDefaultTheme(scheme)` (until the player has a look)
