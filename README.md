# FishyUI

A liquid-glass Roblox UI library by Fishy Studios, with the file layout and the calls of
[deividcomsono/Obsidian](https://github.com/deividcomsono/Obsidian).

**Writing a script with an AI? Give it [`API.md`](API.md) and nothing else.** It has every call, option, default and value, a
template to start from and the usual mistakes, in about 2,600 tokens (`Library.lua` is over 90,000):

```
https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/API.md
```

An Obsidian script that keeps to the calls in `API.md` switches over by changing one URL. Obsidian has a few more that
FishyUI doesn't, such as draggable labels, custom cursors and icon modules.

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

FishyUI adds a set of things most Roblox UI libraries don't have:

- **Liquid glass throughout** — a nine-sliced lensed edge, specular highlights and spring-driven motion.
  Every spring runs on one shared driver that sleeps when nothing is moving.
- **Customize** — an editor of the same glass opens beside the menu. Tap any part of the menu to paint it, in
  one colour or a gradient of up to eight at any angle; change the glass, corners, borders, font, boldness and text size;
  save looks by name and share them with a code. Text colours follow what is behind them, so they stay readable.
- **Magnetic tabs** — pull a sidebar tab to carry it anywhere (a finger holds it for a moment first); the others part to
  leave a gap. Let go over the list, it stays in its new place; anywhere else it flies back.
- **Liquid pill** — minimise, and the window pours into a small pill on the edge of the screen. It slides along
  all four edges and around the corners like a drop, comes off when pulled, tucks itself away when left alone, and
  stays where it was put. A click or a tap opens the menu; a right click, or holding it, lists the tabs.
- **Sound design** — soft taps on toggles and tabs, a grain per slider step, chimes for notifications, all in one key and
  computed on the player's machine, with a master volume.
- **Pixel sliders and switches** — small pixels move in the filled part of a slider while it is used,
  then rest. A menu nobody touches redraws nothing.
- **Tab icons** — picked from the tab's name when a script gives none. A script's own icon always wins.

## API

[`API.md`](API.md) is the whole reference, for people as much as for an AI. The build checks that it names every call and
option there is, and `run.sh test` that its template runs and its defaults are true. In short:

| Call | What |
|------|------|
| `Library:CreateWindow(info)` | the window: `Title`, `Footer`, `Brand`, `Size`, `ToggleKeybind`, `Theme`, ... |
| `Window:AddTab(name, icon, description)` | a tab in the sidebar |
| `Tab:AddLeftGroupbox(name, icon)`, `AddRightGroupbox`, `AddLeftTabbox`, `AddRightTabbox` | cards in its two columns |
| `AddToggle`, `AddCheckbox`, `AddSlider`, `AddDropdown`, `AddInput` | controls with a `Value`, kept in `Library.Toggles` or `Library.Options` |
| `AddButton`, `AddLabel`, `AddDivider`, `AddStats`, `AddPalette` | the rest of a card |
| `AddKeyPicker`, `AddColorPicker` | go on a toggle or a label |
| `AddDependencyBox` | a part of a card that shows only while other controls have given values |
| `Library:Notify(info)` | a notification |

### Keybinds

A click on a key opens a small card: press the new key, and pick Toggle, Hold or Always under it. A right click opens
it without waiting for a key. `Modes = { "Toggle" }` on a key picker leaves only the modes it lists.

### Stats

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

### Looks and notifications

A script picks the starting look with `CreateWindow({ Theme = "Onyx" })` or `SetTheme`: Dusk (the default), Slate, Sand, Amethyst, Glacier, Sakura,
Aurora, Onyx, Frost, Neon, Ember, Midnight or Smoke, or a look the player saved. Once a player has made a look of
their own it wins over what a script sets while it loads. `Library.ThemeOrder` lists the player's looks.

Notifications stack in the bottom corner (at the top on phones), four at a time; the rest wait their turn.
A click puts one away and the pointer resting on one holds it.

## Addons

**ThemeManager** adds a card to pick, save and reset looks (`ApplyToTab`), and **SaveManager** one to save, load and autoload
configs (`BuildConfigSection`). What else they can do is in [`API.md`](API.md).

Without the executor's file functions both save nothing and raise no error, so the UI still runs in Studio.

## Speed

A tab's page and controls are built the first time it is opened. Until then a control is only its state: `SetValue`,
callbacks, configs and keybinds all work, and reading a field that holds an instance (`Toggle.Container`,
`Label.Instance`, `Groupbox.Frame`, `Tab.Page`, ...) builds that tab on the spot. Nothing runs per frame at rest.

`bash tools/speed/run.sh` counts what a version asks of the engine, next to `main` and the limits in
`tools/speed/limits.txt`, and fails when one is passed. `bash tools/speed/run.sh look` compares what is on screen
through about 200 moments. `run.sh phone` and `run.sh look-phone` do
the same on a phone, both ways up. `run.sh test` checks that calls do what they say: a fixed bug gets a check in
`tools/speed/test.luau`. All need the [`luau`](https://github.com/luau-lang/luau/releases) command and run outside Roblox, in a
stand-in for its client, so none says anything about frame rate.

## Layout

| Path | What |
|------|------|
| `API.md` | The reference: every call, option and default. Short enough to give to an AI. |
| `Library.lua` | The library as one file — the loadstring target. Generated; do not edit by hand. |
| `addons/ThemeManager.lua` | The Customize button, custom theme save/load |
| `addons/SaveManager.lua` | Config save / load / autoload |
| `examples/demo.lua` | Generic showcase of every element and setting |
| `examples/default_look.lua` | A small menu to compare looks with |
| `src/` | The library's actual source, split by concern |
| `tools/build.sh` | Builds `Library.lua` from `src/*.lua` |
| `tools/bundle.py` | What it does that with: leaves out comments and spacing, and shortens the names of locals |
| `tools/check_api.py` | Fails the build when `API.md` lacks a call or an option, or names one that isn't there |
| `tools/speed/` | The counts, comparisons and checks above |
| `tools/art/` | Draws the two shared pictures (pixels and icons) and writes them into `src/09_pixels.lua` and `src/09_symbols.lua` |
| `tools/sound.sh` | Measures how loud every sound is |

## Building

`Library.lua` is generated. Edit the files in `src/`, then:

```bash
./tools/build.sh
```

It needs `python3`, and uses `luau-analyze` and `luau-compile` where they are installed. The files in `src/` are joined in
filename order and share one scope, so anything referenced must be defined in an earlier file. The build stops on a syntax
error, on a name that is used before it is defined or isn't a known Roblox, Luau or executor one, on a public call or option
that `API.md` doesn't name, and when the short file isn't the same program as `src/`.

It also writes two files into `build/`, which isn't in the repository:

- `Library.map.lua` has the same lines as `Library.lua` with the real names and the place in `src/` each comes from. An error
  in `Library:1234` is explained on line 1234 there.
- `FishyUI_test.lua` is the library plus the demo in one pasteable file.

## Licence

MIT.
