# FishyUI

A liquid-glass Roblox UI library by Fishy Studios, built as a drop-in replacement for
[deividcomsono/Obsidian](https://github.com/deividcomsono/Obsidian).

Same file layout, same API. An existing Obsidian script switches over by changing one URL.

```lua
local repo = "https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/"

local Library      = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager  = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()
```

## Quick start

```lua
local Window = Library:CreateWindow({
    Title = "My Hub",
    Footer = "v1.0",
    ToggleKeybind = Enum.KeyCode.RightShift,
})

local Main = Window:AddTab("Main", nil, "Core features")
local Box = Main:AddLeftGroupbox("Automation")

Box:AddToggle("AutoFarm", {
    Text = "Auto Farm",
    Default = false,
    Callback = function(value) print("auto farm:", value) end,
})
Box:AddSlider("Radius", { Text = "Radius", Default = 45, Min = 10, Max = 120, Suffix = " studs" })

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
ThemeManager:SetFolder("MyHub")
SaveManager:SetFolder("MyHub")

local Settings = Window:AddTab("Settings")
ThemeManager:ApplyToTab(Settings)
SaveManager:BuildConfigSection(Settings)
SaveManager:LoadAutoloadConfig()
```

A complete, game-agnostic showcase of every element and setting lives in
[`examples/demo.lua`](examples/demo.lua).

## What makes it different

Beyond API parity, FishyUI adds a set of things most Roblox UI libraries don't have:

- **Liquid glass throughout** — a nine-sliced lensed edge, specular highlights and spring-driven motion.
  Every animation runs on one shared `Heartbeat` driver that sleeps when nothing is moving.
- **Customize** — an editor of the same glass opens beside the menu. Tap any part of the menu to paint it, in
  one colour or a gradient of up to eight at any angle; change the glass, corners, borders, font, boldness and text size;
  save looks by name and share them with a code. Text colours follow what is behind them, so they stay readable.
- **Magnetic tabs** — hold a sidebar tab and pull to carry it anywhere; the others part to leave a gap
  and it flies back on release.
- **Liquid pill** — minimise, and the window pours into a small pill on the edge of the screen. It slides along
  all four edges and around the corners like a drop, comes off when pulled, opens the tabs when pointed at (or
  tapped), tucks itself away when left alone, and stays where it was put.
- **Sound design** — soft glass ticks on toggles, a grain per slider step, a low sweep on tab changes,
  with a master volume.
- **Pixel sliders and switches** — small pixels move in the filled part of a slider while it is used,
  then rest. A menu nobody touches redraws nothing.
- **Tab icons** — picked from the tab's name when a script gives none. A script's own icon always wins.

## API

### Window

```lua
Library:CreateWindow({
    Title = "",            -- sidebar heading
    Footer = "",           -- centred footer text
    Brand = "Fishy Studios", -- subtitle under the title; "" hides it
    Center = true,
    AutoShow = true,
    Size = UDim2.fromOffset(760, 600),
    CornerRadius = 14,
    NotifySide = "Right",
    ToggleKeybind = Enum.KeyCode.RightControl,
    Bubble = true,         -- minimise into the pill; false hides the window completely
})
```

`Window:AddTab(name, icon, description)`, `Window:SetTitle`, `Window:SetFooter`,
`Window:SetCornerRadius`, `Window:SetAlwaysOnTop`, `Window:GetTabOrder`, `Window:SetTabOrder`,
`Window.OnTabOrderChanged`.

### Tabs and containers

`Tab:AddLeftGroupbox(name, icon)`, `Tab:AddRightGroupbox(name, icon)`,
`Tab:AddLeftTabbox(name)`, `Tab:AddRightTabbox(name)`, `Tab:UpdateWarningBox({ Visible, Title, Text })`,
`Tab:SelectSection(name)`.

### Elements

| Call | Notable options |
|------|-----------------|
| `AddToggle(idx, info)` | `Text`, `Default`, `Risky`, `Disabled`, `Tooltip`, `Callback` |
| `AddCheckbox(idx, info)` | same as toggle, drawn as a checkbox |
| `AddSlider(idx, info)` | `Min`, `Max`, `Default`, `Rounding`, `Prefix`, `Suffix`, `Compact` |
| `AddDropdown(idx, info)` | `Values`, `Default`, `Multi`, `AllowNull`, `Searchable`, `SpecialType` |
| `AddInput(idx, info)` | `Placeholder`, `Numeric`, `Finished`, `MaxLength`, `ClearTextOnFocus` |
| `AddButton(info)` | `Text`, `Func`, `DoubleClick`, `Risky`, `Disabled`; chain `:AddButton` for a row |
| `AddLabel(text, wrap)` | `wrap = true` for a multi-line paragraph |
| `AddStats(idx, info)` | rows of names and numbers with a bar under each: `Text`, `Suffix`, `Max`, `Bars`, `Sort`; the index is optional |
| `AddDivider()` | hairline with a glass diamond |
| `AddPalette(idx, info)` | the accent as a bar; it opens Customize on the accent |
| `AddDependencyBox()` | `:SetupDependencies({ { Toggles.X, true } })` |

Labels and toggles accept accessories: `:AddKeyPicker(idx, info)` and `:AddColorPicker(idx, info)`.

A click on a key opens a small card: press the new key, and pick Toggle, Hold or Always under it. A right click opens
it without waiting for a key. `Modes = { "Toggle" }` on a key picker leaves only the modes it lists.

One line fills or changes a row of stats:

```lua
local Pollen = Box:AddStats({ Text = "Measured pollen", Suffix = "k/s" })
Pollen:Set("Pine Tree Forest", 40)      -- a number gets a bar; the highest is on top and has the longest one
Pollen:Set("Time running", "2h 14m")    -- a text is shown as it is
Pollen:Set("Honey", 1200000, "1.2m")    -- the third value is what to write in place of the number

local Bag = Box:AddStats({ Max = 100, Suffix = "%" }) -- Max says what a full bar is
Bag:Set("Bag", 73)
```

`Bars = false` leaves the bars out, `Sort = false` keeps the order the rows were added in. `:Remove(name)`, `:Clear()`,
`:SetText(title)` and `:SetVisible(bool)` do what they say. Set a row as often as you like: several changes in one go
are drawn once, and nothing is drawn while its tab is closed.

Every element registers into `Library.Options` / `Library.Toggles` and exposes `SetValue`, `OnChanged`,
`SetText`, `SetVisible` and `SetDisabled`.

### Library

`Library:Notify({ Title, Description, Time, Type, Icon })` (`Type`: "Success", "Warning", "Error" or "Info"; `Icon`: a
name from the tab icons; both optional), `Library:Toggle(bool)`, `Library:Unload()`,
`Library:OnUnload(fn)`, `Library:SetTheme(name)`, `Library:SetAccentGradient(sequence)`,
`Library:ApplyScheme(table)`, `Library:GetScheme()`, `Library:SetDPIScale(percent)`,
`Library:SetNotifySide(side)`, `Library:SetFontFamily(name)`,
`Library:SetSoundEnabled(bool)`, `Library:SetSoundVolume(0-1)`,
`Library:FactoryReset()`, `Library:OpenCustomize(page, part)`, `Library:CloseCustomize()`.

A script picks the starting look with `CreateWindow({ Theme = "Onyx" })` or `SetTheme`: Dusk (the default), Slate, Sand, Amethyst, Glacier, Sakura,
Aurora, Onyx, Frost, Neon, Ember, Midnight or Smoke, or a look the player saved. Once a player has made a look of
their own it wins over what a script sets while it loads. `Library.ThemeOrder` lists the player's looks.

Notifications stack in the bottom corner (at the top on phones), four at a time; the rest wait their turn.
A click puts one away and the pointer resting on one holds it.

## Addons

**ThemeManager** — `SetLibrary`, `SetFolder`, `ApplyToTab`, `ApplyToGroupbox`, `ApplyTheme`,
`SaveCustomTheme`, `GetCustomTheme`, `Delete`, `LoadDefault`, `SaveDefault`.

**SaveManager** — `SetLibrary`, `SetFolder`, `SetSubFolder`, `SetIgnoreIndexes`, `IgnoreThemeSettings`,
`BuildConfigSection`, `Save`, `Load`, `Delete`, `RefreshConfigList`, `SetAutoloadConfig`,
`LoadAutoloadConfig`.

Both degrade gracefully: without executor file functions they simply no-op, so the UI still runs in Studio.

## Speed

A tab's page and controls are built the first time it is opened. Until then a control is only its state: `SetValue`,
callbacks, configs and keybinds all work, and reading a field that holds an instance (`Toggle.Container`,
`Label.Instance`, `Groupbox.Frame`, `Tab.Page`, ...) builds that tab on the spot. Nothing runs per frame at rest.

`bash tools/speed/run.sh` counts what a version asks of the engine, next to `main` and the limits in
`tools/speed/limits.txt`, and fails when one is passed. `bash tools/speed/run.sh look` compares what is on screen
through about 200 moments. `run.sh phone` and `run.sh look-phone` do
the same on a phone, both ways up. All run outside Roblox, so none says anything about frame rate.

## Layout

| Path | What |
|------|------|
| `Library.lua` | The library as one file — the loadstring target. Generated; do not edit by hand. |
| `addons/ThemeManager.lua` | The Customize button, custom theme save/load |
| `addons/SaveManager.lua` | Config save / load / autoload |
| `examples/demo.lua` | Generic showcase of every element and setting |
| `src/` | The library's actual source, split by concern |
| `tools/build.sh` | Concatenates `src/*.lua` into `Library.lua`, leaving comments and indentation behind |
| `tools/art/` | Draws the one shared picture (pixels and icons) and writes it into `src/09_pixels.lua` |

## Building

`Library.lua` is generated. Edit the files in `src/`, then:

```bash
./tools/build.sh
```

The files in `src/` are concatenated in filename order and share one scope, so anything referenced must
be defined in an earlier file. The build gates on that: it runs `luau-analyze` and fails on a syntax
error or on an unknown global that isn't a known Roblox, Luau or executor name — which is what catches a
call to something defined further down the list.

The build also writes `build/FishyUI_test.lua`, the library plus the demo in one pasteable file.

## Licence

MIT.
