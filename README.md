# FishyUI

A liquid-glass Roblox UI library by Fishy Studios, with the file layout and the calls of
[deividcomsono/Obsidian](https://github.com/deividcomsono/Obsidian).

**Writing a script with an AI? Give it [`API.md`](API.md) and nothing else.** It has every call, option, default and value, a
template to start from and the usual mistakes, in about 6200 tokens, with what nearly every script uses in the first 2,700
(`Library.lua` is over 90,000):

```
https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/API.md
```

An Obsidian script that keeps to the calls in `API.md` switches over by changing the URLs. FishyUI has no mouse cursor of its
own, and its cards can't be pulled out of the window: calls for those two are accepted and do nothing.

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

- **Liquid glass**: panes whose edge catches the light from one side, a light that runs along it while the window moves, and
  popups that pour out of what was tapped. A switch or a slider turns to clear glass under the finger.
- **Motion that stays on your hand**: sliders, tabs, the window and the pill sit exactly on the pointer while you hold them,
  keep their speed when you let go, and settle at once. It is the same at 30 and at 240 frames a second, anything
  can be caught or turned around half-way, and one shared driver sleeps when nothing moves.
- **Search**: the field above the tabs (on phones the glass in the header), or Ctrl+F, finds any tab, card or control by its words, goes there and rings it.
- **Cards that fold**: a click on a card's title folds it, and it is still folded next time.
- **Customize**: an editor of the same glass opens beside the menu. Tap any part of the menu to paint it, in
  one colour or a gradient of up to eight at any angle; change the glass, corners, borders, font, boldness and text size;
  save looks by name and share them with a code. Text colours follow what is behind them, so they stay readable.
- **Tabs in your own order**: pull a tab to another place with the mouse, or hold it for a moment with a finger. The list
  scrolls along, pulling it away from the list puts it back, and the order is remembered.
- **Pill**: minimise, and the window pours into a small pill on the edge of the screen. A click or a tap opens the menu again;
  a right click, or holding it, shows the tabs, and a held press can slide on to one. It can be thrown along all four
  edges and around the corners, comes off when pulled, tucks itself away when left alone, and stays where it was put.
- **Sounds of its own**: seventeen soft taps and chimes in one key, computed on the player's machine by a few lines of code, so
  nothing is downloaded. What repeats, like slider steps, is far quieter than what happens once.
- **Pixel sliders and switches**: small pixels move in the filled part of a slider while it is used,
  then rest. A menu nobody touches redraws nothing.
- **Reduce Motion**: a player who turned it on in Roblox's settings sees everything at its place at once.
- **Icons**: 188 of them come along. Tabs, cards, buttons and notifications without one get one that fits their words. A script's
  own icon always wins, and `Icon = false` is none.
- **Every screen**: phones and tablets both ways up, small windows, 4K. The menu fits itself without a line of code.

## API

[`API.md`](API.md) is the whole reference, for people as much as for an AI. The build checks that it names every call and
option there is and that the size it gives is right, and `run.sh test` that its template runs and its defaults are true. In short:

| Call | What |
|------|------|
| `Library:CreateWindow(info)` | the window: `Title`, `Footer`, `Brand`, `Size`, `ToggleKeybind`, `Theme`, `Profile` (a player card under the tabs), ... |
| `Window:AddTab(name, icon, description)` | a tab in the sidebar; as a table it also takes `Group` (a heading above its tabs) and `Badge`; with `SubTabs = true` it holds more tabs, added with `AddSubTab` |
| `Window:AddKeyTab(name)`, `AddCustomTab(name)` | a page with a box to type a key in; an empty page to fill yourself |
| `Tab:AddLeftGroupbox(name, icon)`, `AddRightGroupbox`, `AddLeftTabbox`, `AddRightTabbox` | cards in its two columns |
| `AddToggle`, `AddCheckbox`, `AddSlider`, `AddDropdown`, `AddInput` | controls with a `Value`, kept in `Library.Toggles` or `Library.Options` |
| `AddButton`, `AddLabel`, `AddDivider`, `AddStats`, `AddPalette` | the rest of a card |
| `AddImage`, `AddVideo`, `AddViewport`, `AddUIPassthrough` | pictures, videos, 3D models and frames of your own in a card |
| `AddKeyPicker`, `AddColorPicker`, `AddSettings` | go on a control: a key, a colour, a gear that opens a small card with more controls |
| `AddDependencyBox`, `AddDependencyGroupbox` | a part of a card, or a card, that shows only while other controls have given values |
| `Library:Notify(info)`, `Window:AddDialog(info)` | a notification, a question |
| `Library:CreateLoading(info)` | a loading screen with steps, a side page and an error page |
| `Library:AddDraggableLabel(text)`, `AddDraggableButton`, `AddDraggableMenu`, `SetWatermark` | pieces on the screen outside the menu |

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

Notifications stack in a corner, the bottom right one unless a script says otherwise (at the top on phones), four at a time; the rest wait their turn.
A click or a swipe puts one away and the pointer resting on one holds it. One can change while it shows:

```lua
local Loading = Library:Notify({ Title = "Loading", Steps = 3 })      -- stays until its last step
Loading:ChangeStep(2)
Loading:ChangeDescription("Almost there")
```

### Questions

`Confirm` on a button asks before its `Func` runs, and `Window:AddDialog` asks anything else:

```lua
Box:AddButton({ Text = "Reset stats", Risky = true, Confirm = "This can't be undone.", Func = reset })

Window:AddDialog({ Title = "Leave the server?", Buttons = {
    { Text = "Stay" },
    { Text = "Leave", Primary = true, Func = leave },
} })
```

`AddDialog("name", info)` keeps the question at `Library.Dialogues.name` while it is open. Its text and answers can change
meanwhile, and an answer can be locked for its first seconds.

## Addons

**ThemeManager** adds a card to pick, save and reset looks (`ApplyToTab`), and **SaveManager** one for configs (`BuildConfigSection`):
picking one loads it, and with autosave on every change is kept by itself. What else they can do is in [`API.md`](API.md).

Without the executor's file functions both save nothing and raise no error, so the UI still runs in Studio.

## Speed

A tab's page and controls are built the first time it is opened. Until then a control is only its state: `SetValue`,
callbacks, configs and keybinds all work, and reading a field that holds an instance (`Toggle.Container`,
`Label.Instance`, `Groupbox.Frame`, `Tab.Page`, ...) builds that tab on the spot. Nothing runs per frame at rest.

`bash tools/speed/run.sh` counts what a version asks of the engine, next to `main` and the limits in
`tools/speed/limits.txt`, and fails when one is passed. Its other modes:

| Mode | What it does |
|------|------|
| `look` | compares what is on screen through about 300 moments with another version |
| `phone`, `look-phone` | the counts and the comparison on a phone, both ways up |
| `test` | checks that calls do what they say. A fixed bug gets a check in one of the `tools/speed/test*.luau` files |
| `fit` | opens every control, page and popup on 65 setups (screens, scales, looks, long words, a screen that changes). Fails when words are cut off, things lie on each other, edges don't line up, or something is too small to read or to touch |
| `feel` | measures the motion: how far a control is behind the hand, how far it runs past its place and when it is still, at 30 to 240 frames a second |
| `compat` | checks that scripts and saved configs from older versions still work, also while a player has one file of the old version and one of the new |

All need the [`luau`](https://github.com/luau-lang/luau/releases) command and run outside Roblox, in a stand-in for its
client, so none says anything about frame rate.

## Layout

| Path | What |
|------|------|
| `API.md` | The reference: every call, option and default. Short enough to give to an AI. |
| `Library.lua` | The library as one file, which is what a script loads. Generated; do not edit by hand. |
| `addons/ThemeManager.lua` | A card to pick, save and reset looks, and to open Customize |
| `addons/SaveManager.lua` | A card for configs: save, load, autoload, autosave |
| `examples/demo.lua` | Showcase of every element and setting |
| `examples/default_look.lua` | A small menu to compare looks with |
| `examples/sounds.lua` | Plays every sound, the old one next to the new one |
| `src/` | The library's actual source, split by concern |
| `tools/build.sh` | Builds `Library.lua` from `src/*.lua` |
| `tools/bundle.py` | What it does that with: leaves out comments and spacing, and shortens the names of locals |
| `tools/check_api.py` | Fails the build when `API.md` lacks a call or an option, or names one that isn't there, and when the size it gives is wrong |
| `tools/speed/` | The counts, comparisons and checks above, and the stand-in for Roblox they run in |
| `tools/sound.sh` | Writes every sound to `build/sounds/` and measures how loud it is |
| `tools/art/` | Draws the shared pictures (pixels, icons, glass) and writes them into `src/09_pixels.lua`, `src/09_symbols.lua` and `src/04_materials.lua` |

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

The icons are from [Lucide](https://lucide.dev) (ISC, some from Feather, MIT): see `LICENSE-LUCIDE`.
