-- FishyUI | generated from src/ by tools/build.sh. Edit the files in src/, not this one.

-- ===== 01_header.lua =====
--[[
FishyUI — liquid glass UI library by Fishy Studios
Drop-in API replacement for deividcomsono/Obsidian
Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
]]
local cloneref = (typeof(cloneref) == "function" and cloneref) or function(obj) return obj end
local function service(name) return cloneref(game:GetService(name)) end
local CoreGui = service("CoreGui")
local GuiService = service("GuiService")
local HttpService = service("HttpService")
local LocalizationService = service("LocalizationService")
local Players = service("Players")
local RunService = service("RunService")
local StarterGui = service("StarterGui")
local Stats = service("Stats")
local TextService = service("TextService")
local TweenService = service("TweenService")
local UserInputService = service("UserInputService")
local Workspace = service("Workspace")
local IS_STUDIO_PREVIEW = RunService:IsStudio() and not RunService:IsRunning()
local ENV = (typeof(getgenv) == "function" and getgenv()) or _G
local FONT_BOLD = Font.fromEnum(Enum.Font.GothamBold)
local FONT_MEDIUM = Font.new(FONT_BOLD.Family, Enum.FontWeight.Medium)
local FONT_MONO = Font.fromEnum(Enum.Font.RobotoMono)
local Fonts = { Bold = FONT_BOLD, Medium = FONT_MEDIUM, Mono = FONT_MONO, Room = 1 }

-- ===== 02_themes.lua =====
local Themes = {
Amethyst = {
PaneTop = Color3.fromRGB(38, 22, 66), PaneMid = Color3.fromRGB(15, 9, 27), PaneBottom = Color3.fromRGB(7, 3, 15),
Rim = Color3.fromRGB(226, 210, 255), EdgeMid = Color3.fromRGB(232, 224, 255), EdgeLow = Color3.fromRGB(192, 166, 248),
LensTint = Color3.fromRGB(222, 206, 255), Field = Color3.fromRGB(0, 0, 0),
Accent = Color3.fromRGB(205, 145, 255), AccentDeep = Color3.fromRGB(157, 91, 255), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(178, 160, 205), Shadow = Color3.fromRGB(3, 1, 8),
TextPrimary = Color3.fromRGB(248, 246, 253), TextSecondary = Color3.fromRGB(192, 183, 216), TextMuted = Color3.fromRGB(150, 139, 180),
PaneTransparency = 0.3, EdgeTransparency = 0.66, BorderTransparency = 0.5, SheenTransparency = 0.9,
CardTransparency = 0.94, FieldTransparency = 0.72, ShadowTransparency = 0.55,
},
Glacier = {
PaneTop = Color3.fromRGB(24, 50, 80), PaneMid = Color3.fromRGB(10, 21, 38), PaneBottom = Color3.fromRGB(4, 7, 18),
Rim = Color3.fromRGB(206, 234, 255), EdgeMid = Color3.fromRGB(222, 240, 255), EdgeLow = Color3.fromRGB(148, 198, 244),
LensTint = Color3.fromRGB(200, 230, 255), Field = Color3.fromRGB(0, 8, 20),
Accent = Color3.fromRGB(124, 208, 255), AccentDeep = Color3.fromRGB(62, 150, 238), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(154, 184, 210), Shadow = Color3.fromRGB(1, 4, 10),
TextPrimary = Color3.fromRGB(244, 250, 255), TextSecondary = Color3.fromRGB(180, 204, 226), TextMuted = Color3.fromRGB(128, 154, 180),
PaneTransparency = 0.44, EdgeTransparency = 0.46, BorderTransparency = 0.34, SheenTransparency = 0.82,
CardTransparency = 0.93, FieldTransparency = 0.66, ShadowTransparency = 0.62,
},
Sakura = {
PaneTop = Color3.fromRGB(78, 30, 56), PaneMid = Color3.fromRGB(28, 10, 24), PaneBottom = Color3.fromRGB(11, 4, 12),
Rim = Color3.fromRGB(255, 216, 234), EdgeMid = Color3.fromRGB(255, 228, 240), EdgeLow = Color3.fromRGB(246, 162, 204),
LensTint = Color3.fromRGB(255, 210, 230), Field = Color3.fromRGB(10, 0, 6),
Accent = Color3.fromRGB(255, 142, 194), AccentDeep = Color3.fromRGB(232, 82, 152), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(214, 170, 192), Shadow = Color3.fromRGB(8, 2, 6),
TextPrimary = Color3.fromRGB(255, 247, 251), TextSecondary = Color3.fromRGB(230, 192, 210), TextMuted = Color3.fromRGB(178, 138, 158),
PaneTransparency = 0.3, EdgeTransparency = 0.62, BorderTransparency = 0.48, SheenTransparency = 0.9,
CardTransparency = 0.94, FieldTransparency = 0.72, ShadowTransparency = 0.55,
},
Aurora = {
PaneTop = Color3.fromRGB(16, 66, 62), PaneMid = Color3.fromRGB(9, 24, 34), PaneBottom = Color3.fromRGB(13, 6, 24),
Rim = Color3.fromRGB(198, 255, 236), EdgeMid = Color3.fromRGB(214, 255, 242), EdgeLow = Color3.fromRGB(150, 206, 238),
LensTint = Color3.fromRGB(190, 250, 228), Field = Color3.fromRGB(0, 8, 8),
Accent = Color3.fromRGB(98, 242, 194), AccentDeep = Color3.fromRGB(38, 198, 150), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(154, 206, 192), Shadow = Color3.fromRGB(1, 6, 6),
TextPrimary = Color3.fromRGB(242, 255, 250), TextSecondary = Color3.fromRGB(176, 222, 208), TextMuted = Color3.fromRGB(124, 170, 158),
PaneTransparency = 0.3, EdgeTransparency = 0.6, BorderTransparency = 0.45, SheenTransparency = 0.88,
CardTransparency = 0.94, FieldTransparency = 0.72, ShadowTransparency = 0.55,
},
Onyx = {
PaneTop = Color3.fromRGB(36, 34, 31), PaneMid = Color3.fromRGB(19, 18, 17), PaneBottom = Color3.fromRGB(10, 10, 9),
Rim = Color3.fromRGB(150, 136, 110), EdgeMid = Color3.fromRGB(210, 196, 170), EdgeLow = Color3.fromRGB(150, 132, 104),
LensTint = Color3.fromRGB(236, 212, 164), Field = Color3.fromRGB(0, 0, 0),
Accent = Color3.fromRGB(234, 194, 120), AccentDeep = Color3.fromRGB(198, 150, 70), Knob = Color3.fromRGB(252, 246, 234),
Glyph = Color3.fromRGB(172, 162, 146), Shadow = Color3.fromRGB(0, 0, 0),
TextPrimary = Color3.fromRGB(246, 241, 232), TextSecondary = Color3.fromRGB(192, 183, 168), TextMuted = Color3.fromRGB(138, 130, 118),
PaneTransparency = 0.04, EdgeTransparency = 0.9, BorderTransparency = 0.7, SheenTransparency = 1,
CardTransparency = 0.95, FieldTransparency = 0.6, ShadowTransparency = 0.35,
},
Frost = {
PaneTop = Color3.fromRGB(252, 253, 255), PaneMid = Color3.fromRGB(234, 239, 248), PaneBottom = Color3.fromRGB(214, 222, 238),
Rim = Color3.fromRGB(160, 174, 204), EdgeMid = Color3.fromRGB(255, 255, 255), EdgeLow = Color3.fromRGB(206, 216, 236),
LensTint = Color3.fromRGB(46, 64, 116), Field = Color3.fromRGB(46, 64, 116),
Accent = Color3.fromRGB(64, 112, 240), AccentDeep = Color3.fromRGB(40, 82, 214), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(96, 106, 132), Shadow = Color3.fromRGB(30, 40, 72),
TextPrimary = Color3.fromRGB(22, 26, 40), TextSecondary = Color3.fromRGB(70, 80, 104), TextMuted = Color3.fromRGB(122, 132, 152),
PaneTransparency = 0.16, EdgeTransparency = 0.3, BorderTransparency = 0.42, SheenTransparency = 0.78,
CardTransparency = 0.95, FieldTransparency = 0.93, ShadowTransparency = 0.72,
},
Neon = {
PaneTop = Color3.fromRGB(36, 8, 54), PaneMid = Color3.fromRGB(13, 4, 25), PaneBottom = Color3.fromRGB(4, 2, 12),
Rim = Color3.fromRGB(255, 84, 204), EdgeMid = Color3.fromRGB(255, 140, 222), EdgeLow = Color3.fromRGB(92, 222, 255),
LensTint = Color3.fromRGB(255, 122, 222), Field = Color3.fromRGB(0, 0, 0),
Accent = Color3.fromRGB(72, 236, 255), AccentDeep = Color3.fromRGB(255, 72, 192), Knob = Color3.fromRGB(255, 255, 255),
Glyph = Color3.fromRGB(204, 152, 224), Shadow = Color3.fromRGB(150, 20, 150),
TextPrimary = Color3.fromRGB(255, 244, 252), TextSecondary = Color3.fromRGB(222, 182, 232), TextMuted = Color3.fromRGB(162, 122, 178),
PaneTransparency = 0.2, EdgeTransparency = 0.42, BorderTransparency = 0.08, SheenTransparency = 1,
CardTransparency = 0.95, FieldTransparency = 0.58, ShadowTransparency = 0.62,
},
Ember = {
PaneTop = Color3.fromRGB(82, 38, 16), PaneMid = Color3.fromRGB(31, 14, 8), PaneBottom = Color3.fromRGB(12, 6, 4),
Rim = Color3.fromRGB(255, 214, 178), EdgeMid = Color3.fromRGB(255, 228, 204), EdgeLow = Color3.fromRGB(240, 160, 100),
LensTint = Color3.fromRGB(255, 208, 162), Field = Color3.fromRGB(8, 2, 0),
Accent = Color3.fromRGB(255, 158, 74), AccentDeep = Color3.fromRGB(232, 106, 40), Knob = Color3.fromRGB(255, 250, 244),
Glyph = Color3.fromRGB(214, 176, 146), Shadow = Color3.fromRGB(10, 4, 2),
TextPrimary = Color3.fromRGB(255, 248, 240), TextSecondary = Color3.fromRGB(232, 196, 168), TextMuted = Color3.fromRGB(176, 138, 110),
PaneTransparency = 0.28, EdgeTransparency = 0.62, BorderTransparency = 0.5, SheenTransparency = 0.88,
CardTransparency = 0.94, FieldTransparency = 0.72, ShadowTransparency = 0.55,
},
Midnight = {
PaneTop = Color3.fromRGB(8, 8, 10), PaneMid = Color3.fromRGB(3, 3, 4), PaneBottom = Color3.fromRGB(0, 0, 0),
Rim = Color3.fromRGB(72, 72, 84), EdgeMid = Color3.fromRGB(120, 120, 130), EdgeLow = Color3.fromRGB(80, 80, 90),
LensTint = Color3.fromRGB(255, 255, 255), Field = Color3.fromRGB(255, 255, 255),
Accent = Color3.fromRGB(142, 162, 255), AccentDeep = Color3.fromRGB(98, 112, 242), Knob = Color3.fromRGB(242, 242, 248),
Glyph = Color3.fromRGB(142, 142, 152), Shadow = Color3.fromRGB(0, 0, 0),
TextPrimary = Color3.fromRGB(238, 238, 244), TextSecondary = Color3.fromRGB(162, 162, 172), TextMuted = Color3.fromRGB(102, 102, 112),
PaneTransparency = 0.02, EdgeTransparency = 1, BorderTransparency = 0.25, SheenTransparency = 1,
CardTransparency = 0.965, FieldTransparency = 0.95, ShadowTransparency = 0.3,
},
Smoke = {
PaneTop = Color3.fromRGB(48, 48, 54), PaneMid = Color3.fromRGB(21, 21, 24), PaneBottom = Color3.fromRGB(8, 8, 10),
Rim = Color3.fromRGB(236, 236, 242), EdgeMid = Color3.fromRGB(240, 240, 246), EdgeLow = Color3.fromRGB(178, 178, 190),
LensTint = Color3.fromRGB(240, 240, 248), Field = Color3.fromRGB(0, 0, 0),
Accent = Color3.fromRGB(238, 238, 246), AccentDeep = Color3.fromRGB(170, 170, 184), Knob = Color3.fromRGB(28, 28, 32),
Glyph = Color3.fromRGB(170, 170, 178), Shadow = Color3.fromRGB(0, 0, 0),
TextPrimary = Color3.fromRGB(248, 248, 250), TextSecondary = Color3.fromRGB(192, 192, 198), TextMuted = Color3.fromRGB(140, 140, 148),
PaneTransparency = 0.34, EdgeTransparency = 0.6, BorderTransparency = 0.55, SheenTransparency = 0.88,
CardTransparency = 0.94, FieldTransparency = 0.72, ShadowTransparency = 0.55,
},
}
for _, theme in pairs(Themes) do
local dark = theme.PaneMid.G < 0.5
local secondary, muted = theme.TextSecondary, theme.TextMuted
theme.TextSecondary = secondary:Lerp(theme.TextPrimary, dark and 0.6 or 0.25)
theme.TextMuted = dark and secondary:Lerp(theme.TextPrimary, 0.42) or muted:Lerp(theme.TextPrimary, 0.5)
theme.Warning, theme.Danger, theme.Success = Color3.fromRGB(255, 198, 112), Color3.fromRGB(255, 112, 132), Color3.fromRGB(110, 232, 160)
theme.Deep = dark and theme.PaneMid:Lerp(Color3.new(), 0.62) or Color3.new(1, 1, 1)
theme.Ink = theme.PaneBottom:Lerp(Color3.new(), dark and 0.3 or 0.8)
theme.WindowClear = math.min(theme.PaneTransparency * 0.5, 0.16)
theme.CardFill = dark and 0.5 or 0.64
theme.PopupClear = 0 -- the menu's words are right behind a popup
end
local Glass = table.clone(Themes.Amethyst)
local THEME_FILE_FOLDER = "FishyUI"
local THEME_FILE = THEME_FILE_FOLDER .. "/theme.txt" -- the theme a player picked before there were looks
local THEME_MORPH_TIME = 0.45
local Looks = {
MAX_STOPS = 8,
FILE = THEME_FILE_FOLDER .. "/looks.json",
DEFAULT_NAME = "My look",
READABLE = 3.4, -- the least contrast small text may have with what is behind it
Parts = {
{ Key = "Window", Fill = true }, { Key = "Sidebar", Fill = true }, { Key = "Cards", Fill = true },
{ Key = "Toggles", Fill = true }, { Key = "Sliders", Fill = true }, { Key = "Accent", Fill = true },
{ Key = "Buttons", Fill = true }, { Key = "Fields", Fill = true }, { Key = "Tabs", Fill = true },
{ Key = "Popups", Fill = true }, { Key = "Titles" }, { Key = "Text" }, { Key = "Small", Name = "Small text" },
{ Key = "Icons" }, { Key = "Knobs" }, { Key = "Borders" }, { Key = "Edge", Name = "Edge light" }, { Key = "Shadow" },
},
PartNamed = {},
Settings = {
Clear = { 0, 60, "a" }, Cards = { 0, 100, "b" }, Edge = { 0, 100, "c" }, Shine = { 0, 60, "d" },
Shadow = { 0, 100, "e" }, Popups = { 0, 40, "f" },
WindowCorner = { 0, 28, "g" }, CardCorner = { 0, 20, "h" }, ButtonCorner = { 0, 16, "i" },
SwitchCorner = { 0, 12, "j" }, SliderHeight = { 12, 28, "k" }, Border = { 0, 3, "l" },
Weight = { 100, 900, "m" }, TextSize = { 85, 120, "n" },
},
Current = { base = "Amethyst", paint = {}, set = {} },
Saved = {}, -- { name, look }
Fonts = {}, -- the font families by name, filled in by 06_prefs
Painted = {}, -- live: part -> { Sequence, Angle, Color }
}
for i, part in ipairs(Looks.Parts) do
part.Index, part.Name = i, part.Name or part.Key
Looks.PartNamed[part.Key] = part
end
function Looks.Luminance(c)
local function lin(v) return v <= 0.04045 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4 end
return 0.2126 * lin(c.R) + 0.7152 * lin(c.G) + 0.0722 * lin(c.B)
end
function Looks.Contrast(a, b)
local x, y = Looks.Luminance(a), Looks.Luminance(b)
return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end
function Looks.Copy(look)
local copy = { base = look.base, paint = {}, set = table.clone(look.set), font = look.font, still = look.still, raw = look.raw, mine = look.mine, name = look.name }
copy.tokens = look.tokens and table.clone(look.tokens)
for key, paint in pairs(look.paint) do
local stops = {}
for i, stop in ipairs(paint.stops) do stops[i] = { color = stop.color, position = stop.position } end
copy.paint[key] = { stops = stops, angle = paint.angle }
end
return copy
end
function Looks.Sample(stops, t)
if t <= stops[1].position then return stops[1].color end
for i = 2, #stops do
local a, b = stops[i - 1], stops[i]
if t <= b.position then
local span = b.position - a.position
return span > 0 and a.color:Lerp(b.color, (t - a.position) / span) or b.color
end
end
return stops[#stops].color
end
function Looks.Sequence(stops)
local points = { ColorSequenceKeypoint.new(0, stops[1].color) }
local last = 0
for _, stop in ipairs(stops) do
local time = math.clamp(stop.position, 0, 1)
if time > last + 0.001 and time < 0.998 then
table.insert(points, ColorSequenceKeypoint.new(time, stop.color))
last = time
end
end
table.insert(points, ColorSequenceKeypoint.new(1, stops[#stops].color))
return ColorSequence.new(points)
end
function Looks.Readable(color, text, under, strength)
local toward = Looks.Luminance(text) > 0.4 and Color3.new() or Color3.new(1, 1, 1)
for _ = 1, 40 do
if Looks.Contrast(under:Lerp(color, strength), text) >= Looks.READABLE then break end
color = color:Lerp(toward, 0.06)
end
return color
end
function Looks.Resolve(look)
local tokens = table.clone(Themes[look.base] or Themes.Amethyst)
local painted = {}
local paint, set = look.paint, look.set
local guard = not look.raw
local white, black = Color3.new(1, 1, 1), Color3.new()
for key, value in pairs(look.tokens or {}) do tokens[key] = value end
local window = paint.Window and paint.Window.stops
if window then
local mean = Looks.Sample(window, 0):Lerp(Looks.Sample(window, 1), 0.5):Lerp(Looks.Sample(window, 0.5), 0.34)
local hue, sat = mean:ToHSV()
local grey = math.min(1, sat * 2) -- a grey window gets grey light, not a tint of red
local function tint(s, v) return Color3.fromHSV(hue, s * grey, v) end
local dark = 0.3 * mean.R + 0.59 * mean.G + 0.11 * mean.B < 0.6
if dark then
local least, sum = 1, 0
for i = 0, 4 do
local c = Looks.Sample(window, i / 4)
local shine = 0.3 * c.R + 0.59 * c.G + 0.11 * c.B
least, sum = math.min(least, shine), sum + shine / 5
end
local lit = math.clamp((least + sum) / 2 / 0.38, 0, 1)
lit = lit * lit * (3 - 2 * lit)
local function follow(from, to) return from + (to - from) * lit end
tokens.Rim, tokens.EdgeMid, tokens.EdgeLow = tint(0.26, follow(0.58, 1)), tint(0.2, follow(0.5, 1)), tint(0.4, follow(0.45, 0.96))
tokens.LensTint, tokens.Field, tokens.Glyph = tint(0.16, 1), tint(0.6, 0.02), tint(0.14, 0.88)
tokens.TextPrimary, tokens.TextSecondary, tokens.TextMuted = tint(0.03, 1), tint(0.08, 0.95), tint(0.11, 0.9)
tokens.PaneTransparency, tokens.EdgeTransparency = 0.3, paint.Edge and 0.6 or follow(0.8, 0.6)
tokens.BorderTransparency = follow(0.66, 0.5)
tokens.SheenTransparency, tokens.FieldTransparency, tokens.ShadowTransparency = follow(0.95, 0.88), 0.72, 0.55
tokens.Shadow, tokens.Ink, tokens.Deep = tint(0.6, 0.03), tint(0.7, 0.08), mean:Lerp(black, 0.8)
tokens.CardFill = 0.5
else
tokens.Rim, tokens.EdgeMid, tokens.EdgeLow = tint(0.3, 0.76), white, tint(0.14, 0.93)
tokens.LensTint, tokens.Field, tokens.Glyph = tint(0.6, 0.42), tint(0.6, 0.42), tint(0.4, 0.4)
tokens.TextPrimary, tokens.TextSecondary, tokens.TextMuted = tint(0.5, 0.13), tint(0.45, 0.24), tint(0.4, 0.3)
tokens.PaneTransparency, tokens.EdgeTransparency, tokens.BorderTransparency = 0.16, 0.3, 0.42
tokens.SheenTransparency, tokens.FieldTransparency, tokens.ShadowTransparency = 0.78, 0.93, 0.72
tokens.Shadow, tokens.Ink, tokens.Deep = tint(0.6, 0.28), tint(0.5, 0.1), white
tokens.CardFill = 0.64
end
tokens.WindowClear, tokens.PopupClear = dark and 0.15 or 0.08, 0
tokens.Knob = white
end
local function single(key) return paint[key] and paint[key].stops[1].color end
tokens.TextPrimary = single("Titles") or tokens.TextPrimary
tokens.TextSecondary = single("Text") or tokens.TextSecondary
tokens.TextMuted = single("Small") or tokens.TextMuted
tokens.Glyph = single("Icons") or tokens.Glyph
tokens.Knob = single("Knobs") or tokens.Knob
tokens.Rim = single("Borders") or tokens.Rim
tokens.Shadow = single("Shadow") or tokens.Shadow
if paint.Edge then tokens.EdgeMid, tokens.EdgeLow = single("Edge"), single("Edge") end
if paint.Accent then
local stops = paint.Accent.stops
tokens.Accent = stops[#stops].color
tokens.AccentDeep = #stops > 1 and stops[1].color or stops[1].color:Lerp(black, 0.2)
end
if paint.Borders then tokens.BorderTransparency = 0.12 end -- a picked color shows as picked
if set.Clear then tokens.WindowClear = set.Clear / 100 end
if set.Cards then tokens.CardFill = set.Cards / 100 end
if set.Edge then tokens.EdgeTransparency = 1 - set.Edge / 100 end
if set.Shine then tokens.SheenTransparency = 1 - set.Shine / 100 end
if set.Shadow then tokens.ShadowTransparency = 1 - set.Shadow / 100 end
if set.Popups then tokens.PopupClear = set.Popups / 100 end
local light = Looks.Luminance(tokens.TextSecondary) > 0.4
local game = light and white or black
local function through() return 1 - (1 - tokens.WindowClear) * 0.93 end
if guard and (window or set.Clear) then
local least = set.Clear and not window and math.min(set.Clear / 100, 0.15) or 0
local lead = window and Looks.Sample(window, 0.5) or tokens.PaneMid
while tokens.WindowClear > least do
local best = lead:Lerp(light and black or white, 0.75)
if Looks.Contrast(best:Lerp(game, through()), tokens.TextMuted) >= Looks.READABLE then break end
tokens.WindowClear = math.max(least, tokens.WindowClear - 0.02)
end
end
local function surface(key, text, under, strength)
local source = paint[key]
if not source then return end
local stops = {}
for i, stop in ipairs(source.stops) do
local color = stop.color
if guard and text then color = Looks.Readable(color, text, under, strength) end
stops[i] = { color = color, position = stop.position }
end
painted[key] = { Sequence = Looks.Sequence(stops), Angle = source.angle or 90, Color = stops[1].color, Stops = stops }
return stops
end
local stops = surface("Window", tokens.TextMuted, game, 1 - through())
if stops then
if #stops == 1 then -- one flat colour still gets the glass's own shading
local c = stops[1].color
stops = { { color = c, position = 0 }, { color = c:Lerp(light and black or white, 0.2), position = 1 } }
painted.Window.Sequence, painted.Window.Angle = Looks.Sequence(stops), 115
end
tokens.PaneTop, tokens.PaneMid, tokens.PaneBottom = Looks.Sample(stops, 0), Looks.Sample(stops, 0.5), Looks.Sample(stops, 1)
tokens.Deep = light and tokens.PaneMid:Lerp(black, 0.68) or white
end
local pane = tokens.PaneMid:Lerp(game, through())
surface("Sidebar", tokens.TextMuted, pane, 0.8)
surface("Cards", tokens.TextSecondary, pane, math.max(0.4, tokens.CardFill))
surface("Buttons", tokens.TextPrimary, pane, 0.8)
surface("Fields", tokens.TextPrimary, pane, 0.85)
surface("Tabs", tokens.TextPrimary, pane, 0.7)
surface("Popups", tokens.TextMuted, game, 1 - tokens.PopupClear)
surface("Accent")
surface("Toggles")
surface("Sliders")
if guard then
for key, token in pairs({ Titles = "TextPrimary", Text = "TextSecondary", Small = "TextMuted" }) do
if paint[key] then
local bright = Looks.Luminance(pane) < 0.18 and white or black
for _ = 1, 40 do
if Looks.Contrast(tokens[token], pane) >= Looks.READABLE then break end
tokens[token] = tokens[token]:Lerp(bright, 0.08)
end
end
end
end
if guard then
local card = painted.Cards and painted.Cards.Color or tokens.PaneMid:Lerp(tokens.Deep, tokens.CardFill)
for _, token in ipairs({ "Danger", "Warning", "Success" }) do
for _ = 1, 30 do
local on = painted.Buttons and painted.Buttons.Color or card
if math.min(Looks.Contrast(tokens[token], card), Looks.Contrast(tokens[token], on)) >= Looks.READABLE then break end
tokens[token] = tokens[token]:Lerp(light and white or black, 0.08)
end
end
for _ = 1, 30 do
if Looks.Contrast(tokens.Accent, card) >= (light and 3 or 2) and Looks.Contrast(tokens.Accent, tokens.PaneMid) >= 1.8 then break end
tokens.Accent = tokens.Accent:Lerp(light and white or black, 0.08)
end
end
return tokens, painted
end
function Looks.Setting(key)
local set = Looks.Current.set[key]
if set then return set end
local tokens = Looks.Resolve(Looks.Current) -- not the palette, which may be on its way to another look
local percent = {
Clear = tokens.WindowClear, Cards = tokens.CardFill, Edge = 1 - tokens.EdgeTransparency,
Shine = 1 - tokens.SheenTransparency, Shadow = 1 - tokens.ShadowTransparency, Popups = tokens.PopupClear,
}
if percent[key] then return math.floor(percent[key] * 100 + 0.5) end
return ({ CardCorner = 12, ButtonCorner = 9, SwitchCorner = 8, SliderHeight = 20, Border = 1, Weight = 500, TextSize = 100 })[key]
end
function Looks.Encode(look)
local out = { "FISHY1", "b" .. look.base }
for _, part in ipairs(Looks.Parts) do
local paint = look.paint[part.Key]
if paint then
local field = string.format("p%d_%d_", part.Index, (paint.angle or 90) % 360)
for _, stop in ipairs(paint.stops) do
field ..= stop.color:ToHex():upper() .. string.format("%02X", math.floor(stop.position * 100 + 0.5))
end
table.insert(out, field)
end
end
local fields = {}
for key, value in pairs(look.set) do
table.insert(fields, "s" .. Looks.Settings[key][3] .. string.format("%d", math.floor(value + 0.5)))
end
for key, value in pairs(look.tokens or {}) do
if typeof(value) == "Color3" then
table.insert(fields, "t" .. key .. "_" .. value:ToHex():upper())
else
table.insert(fields, "n" .. key .. "_" .. string.format("%d", math.floor(value * 1000 + 0.5)))
end
end
table.sort(fields)
for _, field in ipairs(fields) do table.insert(out, field) end
if look.font then table.insert(out, "f" .. look.font) end
if look.still then table.insert(out, "x") end
if look.raw then table.insert(out, "r") end
return table.concat(out, ".")
end
function Looks.Decode(code)
if typeof(code) ~= "string" or #code > 6000 then return nil end
code = code:gsub("%s", "")
if not code:match("^FISHY1%.") then return nil end
local look = { base = "Amethyst", paint = {}, set = {} }
local function color(hex) return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)) end
for field in code:gmatch("[^%.]+") do
local kind, rest = field:sub(1, 1), field:sub(2)
if kind == "b" and rawget(Themes, rest) then
look.base = rest
elseif kind == "p" then
local index, angle, hexes = rest:match("^(%d%d?)_(%d%d?%d?)_(%x+)$")
local part = index and Looks.Parts[tonumber(index)]
if part and #hexes % 8 == 0 then
local stops = {}
for i = 1, math.min(#hexes / 8, part.Fill and Looks.MAX_STOPS or 1) do
local at = (i - 1) * 8
table.insert(stops, { color = color(hexes:sub(at + 1, at + 6)), position = math.clamp(tonumber(hexes:sub(at + 7, at + 8), 16) / 100, 0, 1) })
end
table.sort(stops, function(a, b) return a.position < b.position end)
look.paint[part.Key] = { stops = stops, angle = tonumber(angle) % 360 }
end
elseif kind == "s" then
local letter, value = rest:match("^(%l)(%d%d?%d?)$")
for key, range in pairs(Looks.Settings) do
if range[3] == letter then look.set[key] = math.clamp(tonumber(value), range[1], range[2]) end
end
elseif kind == "t" or kind == "n" then
local key, value = rest:match("^(%a+)_(%x+)$")
local like = key and Glass[key]
if kind == "t" and typeof(like) == "Color3" and #value == 6 then
look.tokens = look.tokens or {}
look.tokens[key] = color(value)
elseif kind == "n" and typeof(like) == "number" and tonumber(value) then
look.tokens = look.tokens or {}
look.tokens[key] = math.clamp(tonumber(value) / 1000, 0, 1)
end
elseif kind == "f" and Looks.Fonts[rest] then
look.font = rest
elseif field == "x" then
look.still = true
elseif field == "r" then
look.raw = true
end
end
return look
end
function Looks.CleanName(name)
name = tostring(name or ""):gsub("%c", ""):gsub("^%s+", ""):gsub("%s+$", "")
local ok, cut = pcall(function() return utf8.offset(name, 25) end)
return if ok and cut then name:sub(1, cut - 1) else name:sub(1, 96)
end
function Looks.FreeName(name)
local free, n = name, 1
while free == Looks.DEFAULT_NAME or rawget(Themes, free) or Looks.Find(free) do
n += 1
free = name .. " " .. n
end
return free
end
function Looks.Describe(stops)
local function word(color)
local h, s, v = color:ToHSV()
if v < 0.16 then return "Black" end
if s < 0.14 then return v > 0.85 and "White" or "Grey" end
local names = { "Red", "Orange", "Yellow", "Green", "Mint", "Cyan", "Blue", "Purple", "Pink", "Red" }
local ends = { 0.035, 0.11, 0.19, 0.4, 0.46, 0.54, 0.69, 0.81, 0.955, 1.01 }
for i, stop in ipairs(ends) do
if h < stop then return names[i] end
end
return "Red"
end
local first, last = word(stops[1].color), word(stops[#stops].color)
return first == last and first or first .. " to " .. last:lower()
end
function Looks.Save()
if typeof(writefile) ~= "function" then return end
local saved = {}
for i, entry in ipairs(Looks.Saved) do saved[i] = { name = entry.name, code = Looks.Encode(entry.look) } end
pcall(function()
if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
makefolder(THEME_FILE_FOLDER)
end
writefile(Looks.FILE, HttpService:JSONEncode({ current = Looks.Encode(Looks.Current), mine = Looks.Current.mine == true, saved = saved }))
end)
end
function Looks.Load()
if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return nil end
local look
pcall(function()
if isfile(Looks.FILE) then
local data = HttpService:JSONDecode(readfile(Looks.FILE))
look = Looks.Decode(data.current)
if look then look.mine = data.mine == true end
table.clear(Looks.Saved)
for _, entry in ipairs(typeof(data.saved) == "table" and data.saved or {}) do
local kept = typeof(entry) == "table" and Looks.Decode(entry.code)
local name = kept and Looks.CleanName(entry.name)
if kept and name ~= "" and #Looks.Saved < 24 then table.insert(Looks.Saved, { name = name, look = kept }) end
end
elseif isfile(THEME_FILE) then
local name = readfile(THEME_FILE)
if rawget(Themes, name) then look = { base = name, paint = {}, set = {} } end
end
end)
return look
end
local ThemeOrder = { Looks.DEFAULT_NAME }
function Looks.Find(name)
for i, entry in ipairs(Looks.Saved) do
if entry.name == name then return entry, i end
end
return nil
end
function Looks.Relist()
table.clear(ThemeOrder)
table.insert(ThemeOrder, Looks.DEFAULT_NAME)
for _, entry in ipairs(Looks.Saved) do table.insert(ThemeOrder, entry.name) end
end
setmetatable(Themes, { __index = function(_, name)
if name == Looks.DEFAULT_NAME then return Glass end
local entry = Looks.Find(name)
return entry and (Looks.Resolve(entry.look)) or nil
end })
local function onAccent()
local accent = Glass.Accent
local pale = 0.3 * accent.R + 0.59 * accent.G + 0.11 * accent.B > 0.55
return pale and Glass.Ink or Color3.new(1, 1, 1)
end
local function windowGradientColor()
if Looks.Painted.Window then return Looks.Painted.Window.Sequence end
local tint = Glass.LensTint
local haze = Color3.new(tint.R * 0.6, tint.G * 0.6, tint.B * 0.6)
local lift = if Glass.PaneMid.G < 0.5 then math.min(Glass.PaneTransparency, 0.3) * 0.9 else 0
return ColorSequence.new({
ColorSequenceKeypoint.new(0.0, Glass.PaneTop:Lerp(haze, lift)),
ColorSequenceKeypoint.new(0.5, Glass.PaneMid:Lerp(haze, lift)),
ColorSequenceKeypoint.new(1.0, Glass.PaneBottom:Lerp(haze, lift)),
})
end
local function edgeGradientColor()
return ColorSequence.new({
ColorSequenceKeypoint.new(0.00, Looks.Current.paint.Edge and Glass.EdgeMid or Color3.new(1, 1, 1)),
ColorSequenceKeypoint.new(0.40, Glass.EdgeMid),
ColorSequenceKeypoint.new(1.00, Glass.EdgeLow),
})
end
local function sheenTransparency()
local top = Glass.SheenTransparency
return NumberSequence.new({
NumberSequenceKeypoint.new(0, top),
NumberSequenceKeypoint.new(0.55, top + (1 - top) * 0.65),
NumberSequenceKeypoint.new(1, 1),
})
end

-- ===== 03_core.lua =====
local Assets = {
GlassEdge = "rbxassetid://108437916503362",
GlassGlow = "rbxassetid://99623734860368",
Spark = "rbxassetid://86707188750389",
}
local Motion = {
Reflow = TweenInfo.new(0.46, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
DragReflow = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
Settle = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
Hover = TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
Press = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
Pop = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
Drop = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
Collapse = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut),
Expand = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
Reveal = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
FadeIn = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
FadeOut = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
Scroll = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
Intro = TweenInfo.new(0.52, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
IntroSoft = TweenInfo.new(0.38, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
Outro = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
Slide = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
}
local L = {
ViewportFill = 0.94,
MinWindow = Vector2.new(600, 400),
FooterHeight = 28,
ResizeGrip = 18,
HeaderButton = 28,
HeaderButtons = 2, -- minimise and customize
SliceBaseRadius = 18, -- GlassEdge / GlassGlow textures are authored for an 18px corner
GlowRingInset = 28, -- GlassGlow's hollow centre starts this far in (at SliceScale 1)
SidebarWidth = 208,
SidebarInset = 12,
BrandHeight = 56,
TabHeight = 38,
TabGap = 4,
TabRadius = 10,
IconX = 12,
IconSize = 16,
SubHeight = 28,
DrawerPadTop = 2,
DrawerPadBottom = 6,
BeadWidth = 4,
BeadHeight = 14,
DragHold = 0.22, -- a tab held this long can be picked up; pulled any sooner it stays, so a hasty click never moves it
DragSlop = 8, -- how far a held tab has to be pulled
LiftScale = 1.05,
MagnetRange = 44, -- within this distance of its gap, in any direction, a carried tab is pulled in
PageHeaderHeight = 60,
PagePadding = 14,
ColumnGap = 12,
CardPadding = 12,
CardRadius = 12,
ElementGap = 8,
WindowEdgeMagnet = 72, -- the same for the window
WindowMargin = 12,
TapSlop = 6,
PingGood = 100,
PingFair = 200,
}
L.RailX = L.IconX + L.IconSize / 2 -- the sub-tab rail runs straight down from the tab icon's centre
L.SubLabelX = L.RailX + 14
L.HeaderReserve = 14 + L.HeaderButtons * L.HeaderButton + (L.HeaderButtons - 1) * 6 + 14
L.RailPushDepth = 0.42 -- fraction of the window dragged off-screen that pours it into the pill
local Springs = {
TabLens = { Height = L.TabHeight, Stiffness = 170, Damping = 0.8, MaxStretch = 22, StretchPerSpeed = 0.045, Squash = 5, PressX = 4, PressY = 2, FlareRest = 0.62, FlarePeak = 0.24 },
Bead = { Height = L.BeadHeight, Stiffness = 210, Damping = 0.75, MaxStretch = 9, StretchPerSpeed = 0.035, Squash = 1, PressX = 0, PressY = 0 },
Slot = { Height = L.TabHeight, Stiffness = 260, Damping = 0.78, MaxStretch = 12, StretchPerSpeed = 0.04, Squash = 3, PressX = 0, PressY = 0 },
ListLens = { Height = 28, Stiffness = 320, Damping = 0.82, MaxStretch = 10, StretchPerSpeed = 0.03, Squash = 3, PressX = 0, PressY = 0 },
}
local Library = {
LocalPlayer = Players.LocalPlayer,
IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
ScreenGui = nil,
Window = nil,
KeybindFrame = nil,
Toggled = false,
Unloaded = false,
Options = {},
Toggles = {},
Labels = {},
Buttons = {},
DependencyBoxes = {},
Signals = {},
UnloadSignals = {},
Icons = {},
Themes = Themes,
ThemeOrder = ThemeOrder,
Theme = Looks.DEFAULT_NAME,
Language = "en", -- the interface is in English; scripts may still read this
FontFamily = "Gotham",
AccentGradient = nil, -- the ColorSequence a script last gave SetAccentGradient
Registry = {}, -- instance -> { property = token name | function }
ActivityLog = {}, -- newest-first { time, title }
ActivityListeners = {},
CornerRadius = 14,
DPIScale = 1,
NotifySide = "Right",
ShowCustomCursor = true,
Cursor = "Default",
CursorStyles = { "Default" },
ForceCheckbox = false,
ShowToggleFrameInKeybinds = true,
ToggleKeybind = Enum.KeyCode.RightControl,
Scheme = {
BackgroundColor = Glass.PaneMid,
MainColor = Glass.PaneTop,
AccentColor = Glass.AccentDeep,
OutlineColor = Glass.PaneTop,
FontColor = Glass.TextPrimary,
RedColor = Glass.Danger,
DarkColor = Glass.PaneBottom,
WhiteColor = Color3.new(1, 1, 1),
Font = FONT_BOLD,
},
}
local function New(class, props, parent)
local inst = Instance.new(class)
for k, v in pairs(props) do inst[k] = v end
if parent then inst.Parent = parent end
return inst
end
local function Tween(inst, info, goal)
local t = TweenService:Create(inst, info, goal)
t:Play()
return t
end
local function Corner(parent, radius)
return New("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end
local Shape = { Bound = {}, Corners = {} }
function Shape.Get(key, default) return Looks.Current.set[key] or default end
function Shape.Bind(inst, apply)
Shape.Bound[inst] = apply
apply(inst)
return inst
end
function Shape.Corner(parent, radius, key, default)
local id = key .. radius
local apply = Shape.Corners[id]
if not apply then
apply = function(corner) corner.CornerRadius = UDim.new(0, math.floor(radius * Shape.Get(key, default) / default + 0.5)) end
Shape.Corners[id] = apply
end
return Shape.Bind(New("UICorner", {}, parent), apply)
end
local function borderWidth(stroke) stroke.Thickness = Shape.Get("Border", 1) end
function Shape.Border(parent, transparency)
return Shape.Bind(New("UIStroke", {
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
LineJoinMode = Enum.LineJoinMode.Round,
Transparency = transparency or 0,
}, parent), borderWidth)
end
local Sized = {}
local function textScale() return Shape.Get("TextSize", 100) / 100 end
local function sized(inst)
local size = inst.TextSize
Sized[inst] = size
if textScale() ~= 1 then inst.TextSize = size * textScale() end
return inst
end
function Shape.Apply()
local scale = textScale()
for inst, size in pairs(Sized) do
if inst.Parent == nil then Sized[inst] = nil else inst.TextSize = size * scale end
end
for inst, apply in pairs(Shape.Bound) do
if inst.Parent == nil then Shape.Bound[inst] = nil else apply(inst) end
end
end
local playSound
local function resolveToken(source)
if typeof(source) == "function" then return source() end
return Glass[source]
end
local ThemeWritten = {}
local themeScope = nil -- { hidden = bool, stale = bool }
local ThemeScopeOf = {} -- instance -> scope
local REGISTRY_SWEEP_EVERY = 1000
local registryAdds, sweepQueued = 0, false
local function pruneRegistry()
local registry = Library.Registry
for inst in pairs(registry) do
if inst.Parent == nil then
registry[inst] = nil -- closed popups and destroyed rows
ThemeWritten[inst] = nil
ThemeScopeOf[inst] = nil
end
end
for inst in pairs(Shape.Bound) do
if inst.Parent == nil then Shape.Bound[inst] = nil end
end
for inst in pairs(Sized) do
if inst.Parent == nil then Sized[inst] = nil end
end
end
local function Themed(inst, props)
local bound = Library.Registry[inst]
local written = ThemeWritten[inst]
if not bound then
bound = {}
Library.Registry[inst] = bound
ThemeScopeOf[inst] = themeScope
registryAdds += 1
if registryAdds >= REGISTRY_SWEEP_EVERY and not sweepQueued then
sweepQueued = true
task.defer(function()
sweepQueued, registryAdds = false, 0
if not Library.Unloaded then pruneRegistry() end
end)
end
end
if not written then
written = {}
ThemeWritten[inst] = written
end
for property, source in pairs(props) do
local value = resolveToken(source)
bound[property] = source
written[property] = value
inst[property] = value
end
return inst
end
local function repaint(inst, bound, changedOnly)
if not changedOnly and inst.Parent == nil then
Library.Registry[inst] = nil -- closed popups and destroyed rows
ThemeWritten[inst] = nil
ThemeScopeOf[inst] = nil
return
end
local written = ThemeWritten[inst]
if not written then
written = {}
ThemeWritten[inst] = written
end
for property, source in pairs(bound) do
local value = resolveToken(source)
if written[property] ~= value or not (changedOnly or property == "Rotation") then
written[property] = value
inst[property] = value
end
end
end
local function applyTheme(changedOnly, noTabs)
for inst, bound in pairs(Library.Registry) do
local scope = ThemeScopeOf[inst]
if scope and (scope.hidden or noTabs) then
scope.stale = true
else
repaint(inst, bound, changedOnly)
end
end
end
local function freshenScope(scope)
if not scope.stale then return end
scope.stale = false
for inst, bound in pairs(Library.Registry) do
if ThemeScopeOf[inst] == scope then repaint(inst, bound, false) end
end
end
local function PropertyCache()
local last = {}
return function(inst, property, value)
local seen = last[inst]
if not seen then
seen = {}
last[inst] = seen
elseif seen[property] == value then
return
end
seen[property] = value
inst[property] = value
end
end
local function accentSequence()
local paint = Looks.Painted.Accent
return paint and paint.Sequence or ColorSequence.new(Glass.AccentDeep, Glass.Accent)
end
local function toggleSequence()
local paint = Looks.Painted.Toggles
return paint and paint.Sequence or accentSequence()
end
local function sliderSequence()
local paint = Looks.Painted.Sliders
return paint and paint.Sequence or accentSequence()
end
local PLAIN = ColorSequence.new(Color3.new(1, 1, 1))
local function paintBinding(part, rotation, color)
return {
Color = function()
local paint = Looks.Painted[part]
if paint then return paint.Sequence end
return color and color() or PLAIN
end,
Rotation = function()
local paint = Looks.Painted[part]
return paint and paint.Angle or rotation
end,
}
end
function Library:Log(title)
table.insert(self.ActivityLog, 1, { time = os.date("%H:%M:%S"), title = tostring(title) })
while #self.ActivityLog > 20 do table.remove(self.ActivityLog) end
for _, listener in ipairs(self.ActivityListeners) do
self:SafeCallback(listener)
end
end
local function syncScheme()
local scheme = Library.Scheme
scheme.BackgroundColor = Glass.PaneMid
scheme.MainColor = Glass.PaneTop
scheme.AccentColor = Glass.AccentDeep
scheme.OutlineColor = Glass.PaneTop:Lerp(Glass.AccentDeep, 0.35)
scheme.FontColor = Glass.TextPrimary
scheme.DarkColor = Glass.PaneBottom
end
local TEXT_DEFAULTS = {
BackgroundTransparency = 1,
BorderSizePixel = 0,
TextSize = 14,
TextXAlignment = Enum.TextXAlignment.Left,
TextYAlignment = Enum.TextYAlignment.Center,
TextTruncate = Enum.TextTruncate.AtEnd,
}
local FONT_BOUND = {
Bold = { FontFace = function() return Fonts.Bold end },
Medium = { FontFace = function() return Fonts.Medium end },
Mono = { FontFace = function() return Fonts.Mono end },
}
local function Text(parent, props, fixed)
local label = Instance.new("TextLabel")
for k, v in pairs(TEXT_DEFAULTS) do
if props[k] == nil then label[k] = v end
end
for k, v in pairs(props) do
if k ~= "FontFace" then label[k] = v end
end
local font = props.FontFace
Themed(label, FONT_BOUND[if font == FONT_MONO then "Mono" elseif font == FONT_MEDIUM then "Medium" else "Bold"])
if not fixed then sized(label) end
label.Parent = parent
return label
end
local function textWidth(text, size, font)
local width = TextService:GetTextSize(text, size, font, Vector2.new(4000, 200)).X
return math.ceil(width * textScale() * Fonts.Room)
end
local function merge(defaults, overrides)
local out = {}
for k, v in pairs(defaults) do out[k] = v end
for k, v in pairs(overrides or {}) do out[k] = v end
return out
end
local function without(list, excluded)
local out = {}
for _, item in ipairs(list) do
if item ~= excluded then table.insert(out, item) end
end
return out
end
local function screenArea()
local gui = Library.ScreenGui
local size = gui and gui.Parent and gui.AbsoluteSize
if size and size.X > 0 then return size end
local cam = Workspace.CurrentCamera
return cam and cam.ViewportSize or Vector2.new(1280, 720)
end
local function screenTop()
local gui = Library.ScreenGui
if gui and gui.Parent then return math.max(0, -gui.AbsolutePosition.Y) end
return GuiService:GetGuiInset().Y
end
local function viewportSize()
local cam = Workspace.CurrentCamera
return cam and cam.ViewportSize or Vector2.new(1280, 720)
end
local function toPixels(udim2)
local vp = viewportSize()
return Vector2.new(udim2.X.Scale * vp.X + udim2.X.Offset, udim2.Y.Scale * vp.Y + udim2.Y.Offset)
end
local function resolveIcon(icon)
if typeof(icon) == "number" then return "rbxassetid://" .. icon end
if typeof(icon) == "string" then
if icon:match("^rbxasset") or icon:match("^https?://") then return icon end
if tonumber(icon) then return "rbxassetid://" .. icon end
return Library.Icons[icon]
end
return nil
end
local function resolveKeyCode(bind)
if typeof(bind) == "EnumItem" then return bind end
local name = bind
if typeof(bind) == "table" then name = bind.Value end
if typeof(name) == "string" then
local ok, key = pcall(function() return Enum.KeyCode[name] end)
if ok then return key end
end
return nil
end
local KEY_SHORT_NAMES = {
LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl",
LeftAlt = "LAlt", RightAlt = "RAlt", LeftSuper = "LCmd", RightSuper = "RCmd", Return = "Enter",
Backspace = "Back", CapsLock = "Caps", Escape = "Esc", PageUp = "PgUp", PageDown = "PgDn",
MB1 = "MB1", MB2 = "MB2", MB3 = "MB3",
Zero = "0", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
}
local function keyDisplayName(name)
if not name or name == "" or name == "None" then return "None" end
return KEY_SHORT_NAMES[name] or name
end
local function isPointer(input)
return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end
local function isMove(input)
return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end
local function readPingMs()
local ok, value = pcall(function()
return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and typeof(value) == "number" and value > 0 then return value end
local player = Players.LocalPlayer
if player then
local okPing, seconds = pcall(player.GetNetworkPing, player)
if okPing and typeof(seconds) == "number" and seconds > 0 then return seconds * 1000 end
end
return nil
end
local function mountGui(gui)
local candidates = {}
if IS_STUDIO_PREVIEW then
table.insert(candidates, StarterGui)
else
if typeof(gethui) == "function" then
local ok, hui = pcall(gethui)
if ok and typeof(hui) == "Instance" then table.insert(candidates, hui) end
end
table.insert(candidates, CoreGui)
if Players.LocalPlayer then
table.insert(candidates, Players.LocalPlayer:WaitForChild("PlayerGui"))
end
end
for _, parent in ipairs(candidates) do
if pcall(function() gui.Parent = parent end) and gui.Parent == parent then return end
end
end
function Library:GiveSignal(connection)
table.insert(self.Signals, connection)
return connection
end
function Library:SafeCallback(callback, ...)
if typeof(callback) ~= "function" then return end
local ok, err = pcall(callback, ...)
if not ok then warn("[FishyUI] callback error: " .. tostring(err)) end
end
local Animator = { active = {}, pending = {}, stepping = false, connection = nil, frame = 0 }
local ANIMATOR_MAX_STEP = 1 / 240
function Animator.Wake(object)
if Library.Unloaded then return end
if Animator.stepping then
Animator.pending[object] = true -- tables must not grow while they are being iterated
else
Animator.active[object] = true
end
if Animator.connection then return end
Animator.connection = RunService.Heartbeat:Connect(function(dt)
dt = math.min(dt, 1 / 20)
local steps = math.max(1, math.ceil(dt / ANIMATOR_MAX_STEP))
local step = dt / steps
Animator.frame += 1
Animator.stepping = true
for object in pairs(Animator.active) do
local moving = false
for _ = 1, steps do
moving = object:Step(step)
if not moving then break end
end
if object.Render then object:Render() end
if not moving then Animator.active[object] = nil end
end
Animator.stepping = false
for object in pairs(Animator.pending) do
Animator.active[object] = true
Animator.pending[object] = nil
end
if next(Animator.active) == nil then
Animator.connection:Disconnect()
Animator.connection = nil
end
end)
end
function Animator.Stop()
if Animator.connection then Animator.connection:Disconnect() end
Animator.connection = nil
table.clear(Animator.active)
table.clear(Animator.pending)
end
local function Spring(stiffness, dampingRatio, value, onStep, epsilon)
epsilon = epsilon or 0.01
local damping = 2 * math.sqrt(stiffness) * dampingRatio
local spring = { value = value, velocity = 0, target = value }
function spring:Step(dt)
self.velocity += (stiffness * (self.target - self.value) - damping * self.velocity) * dt
self.value += self.velocity * dt
if math.abs(self.target - self.value) < epsilon and math.abs(self.velocity) < epsilon * 10 then
self.value, self.velocity = self.target, 0
return false
end
return true
end
function spring:Render()
onStep(self.value, self.velocity)
end
function spring:Set(target)
if target == self.target and self.value == target and self.velocity == 0 then return end
self.target = target
Animator.Wake(self)
end
function spring:Snap(target)
self.value, self.target, self.velocity = target, target, 0
onStep(target, 0)
end
onStep(value, 0)
return spring
end

-- ===== 04_materials.lua =====
local function themedTransparency(inst, property, source)
if typeof(source) == "number" then
inst[property] = source
else
Themed(inst, { [property] = source })
end
end
local function GlassEdge(parent, radius, transparency, zIndex)
local edge = Themed(New("ImageLabel", {
Name = "GlassEdge",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Image = Assets.GlassEdge,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(50, 50, 78, 78),
SliceScale = math.max(radius, 1) / L.SliceBaseRadius,
ZIndex = zIndex or 1,
}, parent), { ImageColor3 = function() return Looks.Current.paint.Edge and Color3.new(1, 1, 1) or Glass.Rim end })
themedTransparency(edge, "ImageTransparency", transparency)
Themed(New("UIGradient", {
Rotation = 104,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.00, 0),
NumberSequenceKeypoint.new(0.50, 0.30),
NumberSequenceKeypoint.new(1.00, 0.08),
}),
}, edge), { Color = edgeGradientColor })
return edge
end
local function GlassShadow(parent, spread, transparency, zIndex)
local shadow = Themed(New("ImageLabel", {
Name = "Shadow",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, spread * 2, 1, spread * 2),
BackgroundTransparency = 1,
Image = Assets.GlassGlow,
ScaleType = Enum.ScaleType.Slice,
SliceCenter = Rect.new(50, 50, 78, 78),
SliceScale = spread / L.GlowRingInset,
ZIndex = zIndex or 0,
}, parent), { ImageColor3 = "Shadow" })
themedTransparency(shadow, "ImageTransparency", transparency)
return shadow
end
local function Specular(parent, inset, transparency, zIndex)
local line = New("Frame", {
Name = "Specular",
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 1),
Size = UDim2.new(1, -inset, 0, 1),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = transparency,
BorderSizePixel = 0,
ZIndex = zIndex or 1,
}, parent)
New("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, 1),
}),
}, line)
return line
end
local function paleness()
local c = Glass.PaneMid
return math.clamp((c.R * 0.3 + c.G * 0.6 + c.B * 0.1 - 0.35) / 0.3, 0, 1)
end
local function glassAt(t)
local popups, window = Looks.Painted.Popups, Looks.Painted.Window
if popups then return Looks.Sample(popups.Stops, t) end
local reach = if window and #window.Stops > 1 then 0.3 else 1
local tint = Glass.LensTint
local dark = (1 - paleness()) * (0.2 + 0.8 * math.clamp((math.max(Glass.Rim.R, Glass.Rim.G, Glass.Rim.B) - 0.58) / 0.42, 0, 1))
local haze = Color3.new(tint.R * 0.54, tint.G * 0.56, tint.B * 0.76)
local top, mid = Glass.PaneMid:Lerp(Glass.PaneTop, reach):Lerp(haze, 0.42 * dark), Glass.PaneMid:Lerp(haze, 0.3 * dark)
local low = Glass.PaneMid:Lerp(Glass.PaneBottom, reach):Lerp(haze, 0.2 * dark):Lerp(Glass.AccentDeep, 0.08)
if t < 0.5 then return top:Lerp(mid, t * 2) end
return mid:Lerp(low, t * 2 - 1)
end
local function solidGlass()
return ColorSequence.new({
ColorSequenceKeypoint.new(0, glassAt(0)),
ColorSequenceKeypoint.new(0.5, glassAt(0.5)),
ColorSequenceKeypoint.new(1, glassAt(1)),
})
end
local function solidAccent()
local on, color = glassAt(0.5), Glass.Accent
for _ = 1, 20 do
if Looks.Contrast(color, on) >= Looks.READABLE then break end
color = color:Lerp(Glass.TextPrimary, 0.1)
end
return color
end
local function solidRim() return math.max(0, Glass.BorderTransparency - 0.12) end
local function PaneMaterial(frame, radius, edgeZ, isWindow)
frame.BackgroundColor3 = Color3.new(1, 1, 1)
frame.BorderSizePixel = 0
Themed(frame, { BackgroundTransparency = isWindow and "WindowClear" or "PaneTransparency" })
local corner = Corner(frame, radius)
Themed(New("UIGradient", {
Rotation = 115,
Transparency = isWindow and NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(1, 0.08) }) or NumberSequence.new(0),
}, frame), isWindow and paintBinding("Window", 115, windowGradientColor) or paintBinding("Popups", 90, solidGlass))
local border = Themed(Shape.Border(frame), { Color = "Rim", Transparency = "BorderTransparency" })
New("UIGradient", {
Rotation = 110,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0.00, 0),
NumberSequenceKeypoint.new(0.45, 0.72),
NumberSequenceKeypoint.new(1.00, 0.4),
}),
}, border)
local specular = Specular(frame, radius * 4, 0.35, edgeZ - 1)
local edge = GlassEdge(frame, radius, "EdgeTransparency", edgeZ)
return { Corner = corner, Border = border, Specular = specular, Edge = edge }
end
local function cardTransparency() return 1 - Glass.CardFill end
local function cardRim() return Looks.Current.paint.Borders and 0.4 or 0.68 + Glass.BorderTransparency * 0.3 end
local function plateColor(part)
return function() return Looks.Painted[part] and Color3.new(1, 1, 1) or Glass.Deep end
end
local function trackTransparency() return 0.5 + 0.28 * math.max(paleness(), Glass.Field.G) end
local function trackRim()
return if Looks.Current.paint.Borders then Glass.Rim else Glass.Rim:Lerp(Glass.LensTint, math.max(paleness(), 0.85))
end
local function PopupMaterial(frame, radius, edgeZ)
local pane = PaneMaterial(frame, radius, edgeZ)
Themed(frame, { BackgroundTransparency = "PopupClear" })
return pane
end
local SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM, SIDE_LEFT = 1, 2, 3, 4
local function EdgeJoin(parent, zIndex)
local join = { t = -1 }
join.Clip = New("Frame", { Name = "Join", BackgroundTransparency = 1, ClipsDescendants = true, Visible = false, ZIndex = zIndex }, parent)
join.Ring = New("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5) }, join.Clip)
local function ring(z, inside)
local circle = New("Frame", {
BackgroundTransparency = 1, Position = UDim2.fromOffset(inside, inside), Size = UDim2.new(1, -inside * 2, 1, -inside * 2), ZIndex = z,
}, join.Ring)
New("UICorner", { CornerRadius = UDim.new(0.5, 0) }, circle)
return New("UIStroke", { Thickness = 1 }, circle)
end
join.GlassStroke, join.RimStroke = ring(1, 0), ring(2, 1)
Themed(join.RimStroke, { Color = "Rim", Transparency = solidRim })
Themed(join.GlassStroke, { Color = function() return glassAt(math.max(0, join.t)) end })
function join.Place(put, side, last, n, x0, y0, x1, y1, height)
put(join.Clip, "Visible", n >= 1)
if n < 1 then return end
local lap = 3
local before = if side <= SIDE_RIGHT then not last else last -- lies left of, or above, the body
local cx, cy, mx, my
if side % 2 == 1 then
cx, cy = before and x0 - n or x1 - lap, side == SIDE_TOP and y0 or y1 - n
mx, my = before and 0 or n + lap, side == SIDE_TOP and n or 0
put(join.Clip, "Size", UDim2.fromOffset(n + lap, n))
else
cx, cy = side == SIDE_LEFT and x0 or x1 - n, before and y0 - n or y1 - lap
mx, my = side == SIDE_LEFT and n or 0, before and 0 or n + lap
put(join.Clip, "Size", UDim2.fromOffset(n, n + lap))
end
put(join.Clip, "Position", UDim2.fromOffset(cx, cy))
put(join.Ring, "Position", UDim2.fromOffset(mx, my))
put(join.Ring, "Size", UDim2.fromOffset(n * 2, n * 2))
put(join.GlassStroke, "Thickness", math.ceil(n * 0.45) + lap + 2)
local t = math.floor(math.clamp((cy + n / 2) / math.max(1, height), 0, 1) * 20 + 0.5) / 20
if t ~= join.t then
join.t = t
join.GlassStroke.Color = glassAt(t)
end
end
return join
end
local function CardMaterial(frame, radius)
frame.BorderSizePixel = 0
Themed(frame, { BackgroundColor3 = plateColor("Cards"), BackgroundTransparency = cardTransparency })
Shape.Corner(frame, radius, "CardCorner", 12)
Themed(New("UIGradient", {}, frame), paintBinding("Cards", 90))
return Themed(Shape.Border(frame), { Color = "Rim", Transparency = cardRim })
end
local function FieldMaterial(frame, radius, plain)
local function painted() return not plain and Looks.Painted.Fields end
frame.BorderSizePixel = 0
Themed(frame, {
BackgroundColor3 = function() return painted() and Color3.new(1, 1, 1) or Glass.Field end,
BackgroundTransparency = function()
if painted() then return 0.12 end
return math.min(Glass.FieldTransparency, 0.5 + 0.4 * math.max(paleness(), Glass.Field.G))
end,
})
Shape.Corner(frame, radius, "ButtonCorner", 9)
local shade = New("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 0.35),
}),
Rotation = 90,
}, frame)
if not plain then Themed(shade, paintBinding("Fields", 90)) end
return Themed(Shape.Border(frame, 0.78), { Color = trackRim })
end
local function AccentFill(parent, zIndex, color, part)
local fill = New("Frame", {
Name = "Fill",
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = zIndex,
}, parent)
Themed(New("UIGradient", {}, fill), {
Color = color,
Rotation = function()
local paint = Looks.Painted[part] or Looks.Painted.Accent
return paint and paint.Angle or 0
end,
})
return fill
end
local function GlassKnob(parent, size, radius, zIndex)
local knob = Themed(New("Frame", {
Name = "Knob",
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(size, size),
BorderSizePixel = 0,
ZIndex = zIndex,
}, parent), {
BackgroundColor3 = function() return (Looks.Current.paint.Knobs or Glass.Knob.G > 0.5) and Glass.Knob or Color3.new(1, 1, 1) end,
})
if radius then Corner(knob, radius) end
Themed(New("UIGradient", { Rotation = 90 }, knob), {
Color = function() return ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 1, 1):Lerp(Glass.AccentDeep, 0.14)) end,
})
Themed(New("UIStroke", { Thickness = 1, Transparency = 0.65 }, knob), {
Color = function() return Looks.Current.paint.Knobs and Looks.Luminance(Glass.Knob) < 0.2 and Color3.new(1, 1, 1) or Glass.Ink end,
})
return knob
end
local function GlassLens(parent, radius, zIndex)
local body = Themed(New("Frame", {
Name = "Lens",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 0.86,
BorderSizePixel = 0,
ZIndex = zIndex,
}, parent), {
BackgroundColor3 = function() return Looks.Painted.Tabs and Color3.new(1, 1, 1) or Glass.LensTint end,
BackgroundTransparency = function() return Looks.Painted.Tabs and 0.25 or 0.86 end,
})
Corner(body, radius)
Themed(New("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 0.55),
}),
}, body), paintBinding("Tabs", 90))
local rim = Themed(New("UIStroke", {
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
Thickness = 1,
Transparency = 0.5,
}, body), { Color = "Rim" })
New("UIGradient", {
Rotation = 102,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0.02),
NumberSequenceKeypoint.new(0.5, 0.75),
NumberSequenceKeypoint.new(1, 0.3),
}),
}, rim)
local edge = GlassEdge(body, radius, 0.62, zIndex + 1)
Specular(body, radius * 2, 0.4, zIndex + 2)
return body, edge
end
local function Pulse(parent, zIndex)
local size = math.max(parent.AbsoluteSize.X, parent.AbsoluteSize.Y)
local ring = Themed(New("Frame", {
Name = "Pulse",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(0, 0),
BackgroundTransparency = 0.72,
BorderSizePixel = 0,
ZIndex = zIndex or 5,
}, parent), { BackgroundColor3 = "Accent" })
Corner(ring, 999)
Tween(ring, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
Size = UDim2.fromOffset(size * 1.3, size * 1.3),
BackgroundTransparency = 1,
})
task.delay(0.6, function() ring:Destroy() end)
end
local function HeaderButton(parent, name, rightOffset, bare)
local plateRest, rimRest = bare and 1 or 0.9, bare and 1 or 0.7
local button = New("TextButton", {
Name = name,
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, rightOffset, 0, 14),
Size = UDim2.fromOffset(L.HeaderButton, L.HeaderButton),
ZIndex = 20,
}, parent)
local plate = Themed(New("Frame", {
Name = "Plate",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = plateRest,
BorderSizePixel = 0,
ZIndex = 20,
}, button), { BackgroundColor3 = "LensTint" })
Corner(plate, 9)
local rim = Themed(New("UIStroke", { Thickness = 1, Transparency = rimRest }, plate), { Color = "Rim" })
local scale = New("UIScale", { Scale = 1 }, button)
button.MouseEnter:Connect(function()
Tween(plate, Motion.Hover, { BackgroundTransparency = 0.8 })
Tween(rim, Motion.Hover, { Transparency = 0.4 })
Tween(scale, Motion.Pop, { Scale = 1.08 })
playSound("Hover")
end)
button.MouseLeave:Connect(function()
Tween(plate, Motion.Hover, { BackgroundTransparency = plateRest })
Tween(rim, Motion.Hover, { Transparency = rimRest })
Tween(scale, Motion.Pop, { Scale = 1 })
end)
button.MouseButton1Down:Connect(function() Tween(scale, Motion.Press, { Scale = 0.9 }) end)
button.MouseButton1Up:Connect(function() Tween(scale, Motion.Pop, { Scale = 1.08 }) end)
button.MouseButton1Click:Connect(function() playSound("Press") end)
return button
end
local function PopupClose(panel, W)
local button = New("TextButton", {
Name = "Close",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -10, 0, 10),
Size = UDim2.fromOffset(18, 18),
ZIndex = 30,
}, panel)
local plate = Themed(New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 0.9,
BorderSizePixel = 0,
ZIndex = 30,
}, button), { BackgroundColor3 = "LensTint" })
Corner(plate, 9)
local bar = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(9, 2),
BorderSizePixel = 0,
ZIndex = 31,
}, button), { BackgroundColor3 = "TextSecondary" })
Corner(bar, 1)
button.MouseEnter:Connect(function()
Tween(plate, Motion.Hover, { BackgroundTransparency = 0.76 })
Tween(bar, Motion.Hover, { Size = UDim2.fromOffset(11, 2), BackgroundColor3 = Glass.TextPrimary })
playSound("Hover")
end)
button.MouseLeave:Connect(function()
Tween(plate, Motion.Hover, { BackgroundTransparency = 0.9 })
Tween(bar, Motion.Hover, { Size = UDim2.fromOffset(9, 2), BackgroundColor3 = Glass.TextSecondary })
end)
button.MouseButton1Click:Connect(function() W:ClosePopup() end)
return button
end
local function LiquidMover(track, body, config, flare)
local vertical = config.Axis ~= "X"
local baseA, baseB = vertical and track.Position.X or track.Position.Y, vertical and track.Size.X or track.Size.Y
local mover = {
value = 0,
velocity = 0,
target = 0,
targetFn = nil,
length = config.Height or config.Width,
press = 0,
pressVelocity = 0,
pressTarget = 0,
holdUntil = 0,
}
local function currentTarget()
if mover.targetFn then return mover.targetFn() end
return mover.target
end
local function render()
local speed = math.abs(mover.velocity)
local stretch = math.min(config.MaxStretch, speed * config.StretchPerSpeed)
local start = mover.value - stretch * (mover.velocity >= 0 and 0.65 or 0.35)
local thin = (stretch / config.MaxStretch) * config.Squash
local press = math.max(0, mover.press)
if vertical then
track.Position = UDim2.new(baseA.Scale, baseA.Offset, 0, start)
track.Size = UDim2.new(baseB.Scale, baseB.Offset, 0, mover.length + stretch)
body.Size = UDim2.new(1, -(thin + press * config.PressX) * 2, 1, -press * config.PressY * 2)
else
track.Position = UDim2.new(0, start, baseA.Scale, baseA.Offset)
track.Size = UDim2.new(0, mover.length + stretch, baseB.Scale, baseB.Offset)
body.Size = UDim2.new(1, -press * config.PressX * 2, 1, -(thin + press * config.PressY) * 2)
end
if flare then
local glow = math.min(1, speed / 700)
flare.ImageTransparency = config.FlareRest - (config.FlareRest - config.FlarePeak) * glow
end
end
local targetFrame, frameTarget = -1, 0
function mover:Step(dt)
if targetFrame ~= Animator.frame then
targetFrame, frameTarget = Animator.frame, currentTarget()
end
local target = frameTarget
local damping = 2 * math.sqrt(config.Stiffness) * config.Damping
self.velocity += (config.Stiffness * (target - self.value) - damping * self.velocity) * dt
self.value += self.velocity * dt
local pressDamping = 2 * math.sqrt(420) * 0.45
self.pressVelocity += (420 * (self.pressTarget - self.press) - pressDamping * self.pressVelocity) * dt
self.press += self.pressVelocity * dt
if os.clock() >= self.holdUntil
and math.abs(target - self.value) < 0.05 and math.abs(self.velocity) < 0.5
and math.abs(self.pressTarget - self.press) < 0.002 and math.abs(self.pressVelocity) < 0.02 then
self.value, self.velocity = target, 0
self.press, self.pressVelocity = self.pressTarget, 0
return false
end
return true
end
mover.Render = render
function mover:SetTarget(value)
if typeof(value) == "function" then
self.targetFn = value
else
self.targetFn, self.target = nil, value
end
targetFrame = -1 -- a new target takes effect on the very next step
Animator.Wake(self)
end
function mover:Wake(holdFor)
if holdFor then self.holdUntil = math.max(self.holdUntil, os.clock() + holdFor) end
Animator.Wake(self)
end
function mover:Snap()
self.value, self.velocity = currentTarget(), 0
render()
end
function mover:SetPressed(pressed)
self.pressTarget = pressed and 1 or 0
Animator.Wake(self)
end
return mover
end
local Turned = { New = {}, Lists = {} } -- Lists: scrolling frame -> its pieces
function Turned.Clip(scroller, changes)
local pieces = Turned.Lists[scroller]
local top = scroller.AbsolutePosition.Y
local bottom = top + scroller.AbsoluteWindowSize.Y
for i = #pieces, 1, -1 do
local piece = pieces[i]
if not piece.Parent then
table.remove(pieces, i)
else
local size = piece.AbsoluteSize
local middle, reach = piece.AbsolutePosition.Y + size.Y / 2, math.max(size.X, size.Y) / 2
local inside = middle - reach >= top - 0.5 and middle + reach <= bottom + 0.5
if piece.Visible ~= inside then changes[piece] = inside end
end
end
end
function Turned.Look(scrollers)
local changes = {}
for scroller in pairs(scrollers) do
if Turned.Lists[scroller] then Turned.Clip(scroller, changes) end
end
for piece, inside in pairs(changes) do piece.Visible = inside end
end
function Turned.Sort()
Turned.Due = false
local touched, waiting = {}, {}
for _, piece in ipairs(Turned.New) do
local scroller = piece:FindFirstAncestorWhichIsA("ScrollingFrame")
if scroller then
local pieces = Turned.Lists[scroller]
if not pieces then
pieces = {}
Turned.Lists[scroller] = pieces
local function look()
if #Turned.New > 0 then Turned.Sort() end
Turned.Look({ [scroller] = true })
end
for _, property in ipairs({ "CanvasPosition", "AbsoluteSize", "AbsoluteCanvasSize" }) do
scroller:GetPropertyChangedSignal(property):Connect(look)
end
scroller.Destroying:Connect(function() Turned.Lists[scroller] = nil end)
end
table.insert(pieces, piece)
touched[scroller] = true
elseif piece.Parent and not piece:FindFirstAncestorWhichIsA("ScreenGui") then
table.insert(waiting, piece) -- not in the window yet
end
end
Turned.New = waiting
Turned.Look(touched)
end
function Turned.Add(piece)
table.insert(Turned.New, piece)
if Turned.Due then return end
Turned.Due = true
task.delay(0, Turned.Sort)
end
local function Chevron(parent, zIndex)
local holder = New("Frame", {
Name = "Chevron",
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
Size = UDim2.fromOffset(10, 10),
ZIndex = zIndex,
}, parent)
local lines = {}
for i, rotation in ipairs({ 45, -45 }) do
lines[i] = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 0.5, i == 1 and -2 or 2),
Size = UDim2.fromOffset(6, 1.5),
Rotation = rotation,
BorderSizePixel = 0,
ZIndex = zIndex,
}, holder)
Turned.Add(lines[i])
end
return holder, lines
end
local function CheckGlyph(parent, zIndex)
local holder = New("Frame", {
Name = "Check",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
BackgroundTransparency = 1,
Size = UDim2.fromOffset(12, 12),
ZIndex = zIndex,
}, parent)
local short = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(2.9, 7.3),
Size = UDim2.fromOffset(0, 2),
Rotation = 45,
BorderSizePixel = 0,
ZIndex = zIndex,
}, holder), { BackgroundColor3 = onAccent })
local long = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(7.3, 5.6),
Size = UDim2.fromOffset(0, 2),
Rotation = -50,
BorderSizePixel = 0,
ZIndex = zIndex,
}, holder), { BackgroundColor3 = onAccent })
Corner(short, 1)
Corner(long, 1)
Turned.Add(short)
Turned.Add(long)
local token = 0
local function reveal(visible, instant)
token += 1
local my = token
if instant then
short.Size = UDim2.fromOffset(visible and 4.5 or 0, 2)
long.Size = UDim2.fromOffset(visible and 9 or 0, 2)
return
end
if visible then
Tween(short, TweenInfo.new(0.1, Enum.EasingStyle.Quad), { Size = UDim2.fromOffset(4.5, 2) })
task.delay(0.08, function()
if my == token then Tween(long, TweenInfo.new(0.16, Enum.EasingStyle.Quad), { Size = UDim2.fromOffset(9, 2) }) end
end)
else
Tween(long, Motion.FadeOut, { Size = UDim2.fromOffset(0, 2) })
Tween(short, Motion.FadeOut, { Size = UDim2.fromOffset(0, 2) })
end
end
return holder, reveal
end

-- ===== 05_telemetry.lua =====
local Telemetry = {
SessionStart = os.clock(),
Fps = 0,
Ping = nil,
Region = "--",
Listeners = {},
Running = false,
}
function Telemetry.Strength(ping)
if not ping or ping <= 0 then return 0 end
if ping <= L.PingGood then return 3 end
if ping <= L.PingFair then return 2 end
return 1
end
function Telemetry.StrengthColor(strength)
if strength >= 3 then return Glass.Accent end
if strength == 2 then return Glass.Warning end
return Glass.Danger
end
function Telemetry.Clock(seconds)
seconds = math.max(0, math.floor(seconds))
return string.format("%02d:%02d:%02d", math.floor(seconds / 3600), math.floor(seconds % 3600 / 60), seconds % 60)
end
function Telemetry.OnTick(callback)
table.insert(Telemetry.Listeners, callback)
end
function Telemetry.Tell()
for _, listener in ipairs(Telemetry.Listeners) do
Library:SafeCallback(listener)
end
end
function Telemetry.Start()
if Telemetry.Running then return end
Telemetry.Running = true
task.spawn(function()
local player = Players.LocalPlayer
if not player then return end
local ok, code = pcall(function() return LocalizationService:GetCountryRegionForPlayerAsync(player) end)
if ok and typeof(code) == "string" and code ~= "" then Telemetry.Region = code end
end)
local function sample()
Telemetry.Ping = readPingMs()
Telemetry.Tell()
end
local function tick()
if Library.Unloaded then return end
sample()
Telemetry.Timer = task.delay(1, tick)
end
task.defer(tick)
end
local fpsWanted, fpsConnection = {}, nil
function Telemetry.CountFrames(what, wanted)
fpsWanted[what] = wanted or nil
if next(fpsWanted) == nil then
if fpsConnection then fpsConnection:Disconnect() end
fpsConnection = nil
elseif not fpsConnection then
local frames, elapsed, every = 0, 0, 0.25
fpsConnection = RunService.Heartbeat:Connect(function(dt)
frames += 1
elapsed += dt
if elapsed < every then return end
Telemetry.Fps = math.floor(frames / elapsed + 0.5)
frames, elapsed = 0, 0
if every < 1 then
every = 1
Telemetry.Tell()
end
end)
end
end
function Telemetry.Stop()
table.clear(fpsWanted)
if fpsConnection then fpsConnection:Disconnect() end
fpsConnection = nil
if Telemetry.Timer then task.cancel(Telemetry.Timer) end
Telemetry.Timer = nil
end

-- ===== 06_prefs.lua =====
local PREFS_FILE = THEME_FILE_FOLDER .. "/setup.json"
local Prefs = {
FontFamily = "Gotham",
SkipTheme = false,
SkipFont = false,
Pill = "", -- where the minimised pill was left: "Right:0.46", or "Float:0.5:0.1"
}
local function savePrefs()
if typeof(writefile) ~= "function" then return end
pcall(function()
if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
makefolder(THEME_FILE_FOLDER)
end
writefile(PREFS_FILE, HttpService:JSONEncode(Prefs))
end)
end
local function loadPrefs()
if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return end
pcall(function()
if not isfile(PREFS_FILE) then return end
local decoded = HttpService:JSONDecode(readfile(PREFS_FILE))
if typeof(decoded) ~= "table" then return end
for key, value in pairs(decoded) do
if typeof(value) == typeof(Prefs[key]) then Prefs[key] = value end
end
end)
end
local function clearPrefs()
Prefs.FontFamily, Prefs.SkipTheme, Prefs.SkipFont = "Gotham", false, false
Prefs.Pill = ""
if typeof(delfile) == "function" and typeof(isfile) == "function" then
pcall(function()
if isfile(PREFS_FILE) then delfile(PREFS_FILE) end
if isfile(THEME_FILE) then delfile(THEME_FILE) end
end)
else
savePrefs()
end
end
local WORDS = {
title_theme = "Pick your color", title_font = "Choose your font",
subtitle = "You can change this anytime in Customize.", continue_ = "Continue",
dont_show_again = "Don't show this again", factory_reset = "Factory Reset",
}
local function T(key) return WORDS[key] or key end
function Library:SetLanguage() return true end
function Library:T(key) return T(key) end
local FontFamilies = {
{ Name = "Gotham", Font = Enum.Font.Gotham, Weights = { 400, 500, 700, 900 } },
{ Name = "Builder", Font = Enum.Font.BuilderSans },
{ Name = "Roboto", Font = Enum.Font.Roboto },
{ Name = "Nunito", Font = Enum.Font.Nunito, Label = 11 },
{ Name = "Ubuntu", Font = Enum.Font.Ubuntu },
{ Name = "Source", Font = Enum.Font.SourceSans, Label = 12 },
{ Name = "Titillium", Font = Enum.Font.TitilliumWeb, Label = 12 },
{ Name = "Josefin", Font = Enum.Font.JosefinSans, Label = 11 },
{ Name = "Oswald", Font = Enum.Font.Oswald, Label = 12 },
{ Name = "Merriweather", Font = Enum.Font.Merriweather, Room = 1.08 },
{ Name = "Fredoka", Font = Enum.Font.FredokaOne, Weights = { 400 } },
{ Name = "Mono", Font = Enum.Font.RobotoMono, Room = 1.12 },
}
for _, entry in ipairs(FontFamilies) do
entry.Family = Font.fromEnum(entry.Font).Family
entry.Weights = entry.Weights or { 400, 700 }
Looks.Fonts[entry.Name] = entry
end
local WEIGHTS = { [100] = "Thin", [200] = "ExtraLight", [300] = "Light", [400] = "Regular", [500] = "Medium", [600] = "SemiBold", [700] = "Bold", [800] = "ExtraBold", [900] = "Heavy" }
local function familyFont(entry, weight)
return Font.new(entry.Family, Enum.FontWeight[WEIGHTS[math.clamp(math.floor(weight / 100 + 0.5), 1, 9) * 100]])
end
local function learnWeights(entry)
if entry.Learned then return true end
local ok, info = pcall(function() return TextService:GetFamilyInfoAsync(entry.Family) end)
if not ok or typeof(info) ~= "table" or typeof(info.Faces) ~= "table" then return false end
local found, list = {}, {}
for _, face in pairs(info.Faces) do
local weight = typeof(face.Weight) == "EnumItem" and face.Weight.Value or tonumber(face.Weight)
if weight and WEIGHTS[weight] and not found[weight] then
found[weight] = true
table.insert(list, weight)
end
end
if #list == 0 then return false end
table.sort(list)
entry.Weights, entry.Learned = list, true
return true
end
local function applyFonts()
local look = Looks.Current
local entry = Looks.Fonts[look.font or Prefs.FontFamily] or FontFamilies[1]
local weight = look.set.Weight or 500
local bold = math.min(900, weight + 200)
local id = entry.Name .. weight
Library.FontFamily = entry.Name
if Fonts.Id == id then return false end
Fonts.Id = id
Fonts.Bold, Fonts.Medium = familyFont(entry, bold), familyFont(entry, weight)
Fonts.Mono = if entry.Name == "Mono" then Fonts.Bold else FONT_MONO
Fonts.Room = (entry.Room or 1) * (1 + math.max(0, bold - 700) / 200 * 0.08)
Library.Scheme.Font = Fonts.Bold
return true
end
function Library:SetFontFamily(name)
local look = Looks.Current
if look.font and not self:_mayRestyle() then return true end -- the player's own look keeps its font
Prefs.FontFamily = (Looks.Fonts[name] or FontFamilies[1]).Name
savePrefs()
if look.font then
look.font = nil
Looks.Save()
end
if applyFonts() then Shape.Apply() end
applyTheme()
return true
end

-- ===== 07_sound.lua =====
local SoundService, voiceSounds, applySoundPrefs
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
SoundService = service("SoundService")
local CLICK_ASSET = "rbxasset://sounds/electronicpingshort.wav"
Prefs.SoundEnabled = true
Prefs.SoundVolume = 0.6
local VOICES = {
ToggleOn = { Speed = 1.65, Volume = 0.30 },
ToggleOff = { Speed = 1.12, Volume = 0.24 },
Tick = { Speed = 2.30, Volume = 0.07, MinGap = 0.035 }, -- slider steps
Tab = { Speed = 0.72, Volume = 0.26 }, -- the low "whoosh" on page changes
Open = { Speed = 0.95, Volume = 0.32 },
Close = { Speed = 0.66, Volume = 0.26 },
Hover = { Speed = 2.60, Volume = 0.045, MinGap = 0.05 },
Deploy = { Speed = 1.35, Volume = 0.24 },
Press = { Speed = 1.90, Volume = 0.16 },
}
local lastPlayed
voiceSounds, lastPlayed = {}, {}
local function voiceSound(name)
local existing = voiceSounds[name]
if existing and existing.Parent then return existing end
local voice = VOICES[name]
local sound = New("Sound", {
Name = "FishyUI_" .. name,
SoundId = CLICK_ASSET,
PlaybackSpeed = voice.Speed,
Volume = voice.Volume,
RollOffMaxDistance = 0,
}, SoundService)
voiceSounds[name] = sound
return sound
end
function playSound(name)
if not Library.SoundEnabled or Library.Unloaded then return end
local voice = VOICES[name]
if not voice then return end
local now = os.clock()
if voice.MinGap and now - (lastPlayed[name] or 0) < voice.MinGap then return end
lastPlayed[name] = now
pcall(function()
local sound = voiceSound(name)
sound.Volume = voice.Volume * Library.SoundVolume
sound.TimePosition = 0
sound:Play()
end)
end
Library.SoundEnabled = true
Library.SoundVolume = 0.6
function Library:SetSoundEnabled(enabled)
self.SoundEnabled = enabled == true
Prefs.SoundEnabled = self.SoundEnabled
savePrefs()
end
function Library:SetSoundVolume(volume)
self.SoundVolume = math.clamp(tonumber(volume) or 0.6, 0, 1)
Prefs.SoundVolume = self.SoundVolume
savePrefs()
end
function Library:PlaySound(name)
playSound(name)
end
function applySoundPrefs()
Library.SoundEnabled = Prefs.SoundEnabled ~= false
Library.SoundVolume = tonumber(Prefs.SoundVolume) or 0.6
end
end

-- ===== 09_pixels.lua =====
local ICON_CELL, carriedPicture, sheet, sheetIcon, togglePixels, sliderPixels, FieldDriver, PixelField, PixelBurst
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SHEET_PNG = "iVBORw0KGgoAAAANSUhEUgAABAAAAAEYBAMAAAAwjpnhAAAAG1BMVEX///////////////////////////////////8HBRbfAAAACXRSTlMAKFB9r+taqv8mVsscAAAcaUlEQVR42u1dPXPcRrY9AKmmI7vJQHa0DzMBxdA/wT/B8UbQBEOFJAPtWAHXYiDPMpCYPWqCITbZ2OvV5rIk59RXFTnBEPrYKlvBqCnZr5awDbygu9EXPRiSkvbVC3BPlaTRDNBfuH37nntvNwBGoxEEEsXbz/H7PoD5L/DbvQh5CiCQKI693x6YP3fNzaG51n5+HiF/acp4Zu59KFH88iV+vfMFfrv/OX5/RO4JJIo35NonpGz7+1tzz8sv8NsPX+LXb73flfl84Uv8+h1puzL//vIlfv27+f+8KeM7rw1N7n/Ic6DZYAFgAWCwADBYABgMBoPROD9AaDgm5biWAysAc4YHX/gSv/7jc/z+2PDSZ4bDWj45T+6134cR8n8Z7urz1GPz502E/IXhwPcNbz4m/DbwOOy3hHc/83iw/xvl8bb9T0g7Kcduav/ZBmAjkMECwGABYLAAMBgMBqNZfgDLH20s/LkXr6Yc9M4X+O17wmGPSRzbj5Nbnmzj2P809dgybfz8GanD5+AWlovD49m0jSBlpuTeecOv92mnSRv+1fD+sw3ARiCDBYDBAsBgAWAwGAxGs/wAln9Sf8D3hIsGJGa973HcZybv3HLcOZL37ue873u89iHh0Y89nqu8+9+QmL3ltD7/fenl9Nsyfib9+47EyZVpx5OG959tADYCGSwADBYABgsAg8FgMJrlB5gzPPQxyXn3Y+J2f/sPJrf8occzHxgO+oJwWspT52ti5ZRn+zw59PgsCMd+WbOHXnl10DJsLH3uc/z+lPD1fVJ3k/vPNgAbgQwWAAYLAIMFgMFgMBjN8gP4nPGxt0fd/mb3lz8l+e3HHk99bH6/4+W4/0zy6v14NuWxDzwui5oyvvX4scUFUi/No/c/0/bVceam9Z9tADYCGSwADBYABgsAg8FgMJrlB6Dn5f3Ly2/3c8gpz/X3nM8TDkrPvafxaHpGneXYNu/9ufkzK6ZOc9x9/k7rp5z8kbf//h7pI+XYTe4/2wBsBDJYABgsAAwWAAaDwWA0yw8wR/a9v/Ti1cfeeXr0vPwXJG7+xsulpzFoe6/dQ1+X8055bN25dqFXdt1+evrbQ+8sP//cvbCmrU3tP9sAbAQyWAAYLAAMFgAGg8FgNMsPQPPev4U7T+4F2QdPuaOfv055aUjO05vzeHJaw3mDmt9D8s69Z179LwjP9cu84J3JX/fePxvHf1Lzjr+m9p9tADYCGSwADBYABgsAg8FgMJrlBwi899/d9+LNlOs+IWfl7cOdcffkjHPyAu899995HHauJsf+Xg0Pfu7ltVfWMu9sv5+9c//pOXkXPL7c5P6zDcBGIIMFgMECwGABYDAYDEYz/QAK1fPzH3k81L5Pz+5RD2fw1JeGK//dy5m3efVPyD76hzX1Uj4czHh3H83lT0n7fiDv/rvr8XyF6vn+d0kdTe4/2wBsBDJYABgsAAwWAAaDwWA00w9wbN6P9y3c2fiPPa76xvDZO4TrWh7s55/freGyPxMO/Ii88/4ZaQPlqXM19aek3J+99/GlpC1PvDZa3v625rz+JvefbQA2AhksAAwWAAYLAIPBYDCa5wewPPMXkvNuuWpKeOYzwlN/IPnt/jv0Qo/bnhbLDma8n2+fNtKLy9+r2U8P0uYX5t/nXswepIy7mM4FaGL/2QZgI5DBAsBgAWCwADAYDAajmX4Aeg6ePUvugbfH3HJImvdel3d+l3DN0NsLb/mqPevumVe+5cnzpO7jGk79xIu5/+zlxd/zyg69WP63mH4nQBP7zzYAG4EMFgAGCwCDBYDBYDAYzfMDHHt72Z97+ef0d8slvyc8lvLZN+S8e1qG5bk23v2IxMPf1Jyb99iLx9PzDPdpBwgHp1z6qRdXD0m/7Dl5c9479prYf7YB2AhksAAwWAAYLAAMBoPBaJYfYK7mXfUvyBn4Kfk+RTWP/WXNeXtvzPf3yRn7d+Fy5S3nnSO5689r4uKUu77w9rTPezF3W/9bL/d+znvHXh2Xbnr/2QZgI5DBAsBgAWCwADAYDAajWX6AeRLbfl6TG3/f46D0jLv7hE9SjnqPxMSfeWfi75tr7B77O2SvuiJ1759SluXvT2e8Q8/W9fSUvfa0H03uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQOPbL0gu+hyJZdPceMsv75D98288jhp4OfbPZuzDv1cT6647J4+CnqEPTMfE7Zn792e8/4/eQ7l1U/vPNgAbgQwWAAYLAIMFgMFgMBjN9ANQf4DNRX9qzsSn587TveePavLZQ8KjHxpO+v2MfHcbU39Yc/884bL++/vou/UsN35E8vRnvffvrfnuqXc+QJP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDhF5M+njGO/AoB73v5dQfe7FwhWqcuu7d9ve9vezweLJ/Jj688uGV7b9b7wGJ1ytU3w0wT/jydw3vP9sAbAQyWAAYLAAMFgAGg8FgNMsPMF/DFe25+HXn2lNO/EvN/vSAvNvu6Zf49Z/kHXsK1f3pj8mf/RqOO0fi17QM+m69u6Revw4aU98nnN5/D2CT+882ABuBDBYABgsAgwWAwWAwGM3yA9iY+EvCh/3c+G9RjTtTruzz4NDLofc5qOWnD8hZeX83OesPPa5N75/3zu+/QM7YA6oxd8uL35L2+7F+G5f/oeH9ZxuAjUAGCwCDBYDBAsBgMBiMZvkBaGz5ey8f/iV5Px09D+9nw0lfkn/ve/ntc+S9efe8OLqC28P+xDsvP6w51y6oybu3mK/JnZ/33tt3z+PIdA//44b3n20ANgIZLAAMFgAGCwCDwWAwmuUH8PeX07ixf+68ve4t2eP+qGZ/vS2H5tfvexX78fjU47mhudeey3+ftIGeaQDC048Jx/7OO/+f5sS/8c7sb3L/2QZgI5DBAsBgAWCwADAYDAajWX6AeZKbrmoumPPOxT/28uK/q4l1W25613y+QPLn6f75fUzH4cu1ycu7rzvDz7ZvH9Xz9uYIP39EOLbv87C59U3uP9sAbAQyWAAYLAAMFgAGg8FgNMsPQHPj7bvujsk75uj+9pc1e9R9nmpz52ks3M+N9/nwI3JP6nHhlyQeTtuS1nDfhzUc+SmJx8/XtKPp/WcbgI1ABgsAgwWAwQLAYDAYjGb5Aea98+oUqjny9kz8CyT2TfPm7xLOmqKaGz9Hzqmb987he0HevXffe5ceCFd+a77zz8Xz4+j+2fl++22M/DnJk39Zc15f0/rPNgAbgQwWAAYLAIMFgMFgMBjN8gNcIDzXf7+dz0EfGK5p95q/Je+1u+PxUPruPHqvhT0nz49xBzNy5FOPH6ua32hM/rlp4y81+/ODGp7e1P6zDcBGIIMFgMECwGABYDAYDEaz/AD+u+hDbz+5fX/eY+8sPHpm/g/eu/Us6Jn5dz0eSnly3Tl6ATmnz56n9w+St3/s5fY/IvnuIcmz98/8V4QHz5MYfFP7zzYAG4EMFgAGCwCDBYDBYDAYzfIDXPgSv/7T5Lw/J3nvinDhl2R/+kMvt93msz8ke+OVx4ln7aNPCYdNPQ6sUN3/Tjn5vse1KY+ndRyTmD59D6CfD9Dk/rMNwEYggwWAwQLAYAFgMBgMBoPBYDQEQfmpmyXvXYr449S94vInr85V4AfUO6OOuhKrl4rYfKBX6ttEPPBKw+Bc3QC8C/WgTA3N9NfdwTnHVNdT7Z2I8QEPjgjAwnUcvG9Bqy3/XrEhARSHyXvce+7HP6OOup4sXAfw4469c6v8wV3ZkzhIILaQX6s2D+dpoNiauu7KH66VfxP0cZBUv+7n12oLrKlWbMia9tXdf17M25LXgZU4Oe0JifXF8svJNh3dln+vfjYILlVLXG1VbwSAFnCp0u2yN39aPHXkZ9QBrAPSv/Y6AHxmr+y4X5bLTkjgErABhGs71fGdMTBnU+zu4idplHtNmWqdqL15g7SNfCuB0LXGjEH4zeF7KwHrB+jIIq2rEVdatiUd9/yxtFYZ3SLFSuy1Uz8d7/lj6arf+yINYtqc8IapeBGITmn5hkShCuXVASzIAhe9azvA5MiNaFSMDZwf5DImKlgTspiQu0ULxeQI1c4BotuNvRqy8Xg8rj6FIdqLYRujqQGXQFcGXaeEg5phl4WyI0G/xaTSL4licqQQLH+oI0hEOBwijKfnmXsGladBBmkDxeFuRQIWJCYKqjhCQAWlBQBLsbcEHQ69KaFbIaLTG74gMflKFf1qHQDWcZhOd+Jg+/am7Z/AycAgRXlzvn0TFzs43E4DIjjF4fbtXnVqiNWtdnul69UxGAy8pTxLASD35mZcKAHRlkE7ni0A3V6Ew5sIb3Sn+rEDJOT/k6+2b/fHmJaVdxSADvIkq1MBHUx6qRm2/M846Gm4QRIbsjhMMFTk5nVMdmSugpMjfEqLKg42lVdHgCSrTFg72h3kvcqo976pTLt1s5rcrtQBLMg8iaY6+WMCZH82MtxB6maprTvKkKVhlCdIXN8ibWHspnRqdFoA0D51yIX+dbypJy5teOFfGwOegum1JSZJliL0a5kkHeRkmdBjMNh0c1f0+gbfxOcXABEVI2CoplWAzN2iPXJtd4O0IXGYANlNJ4ULMt8OMRpC3k7J9JTFYZLdVETcV7vdtRxQQXe1SzRnGAMiqujO7lZLBu2KkrENq9QBrGMkkFU7sYYddGOcYMF0VnQN4nLklAD2gFdAXLjBMWvrkIjtlQjFeKz8SSdWr5LBCwMAyAdZGgCIKipOBcjGqqALhqcCpTaydsdAuFaZjdsiwsiSGKHHQMRwc1dslWUFK/G5BWADPyVAdguXpgQgO/3+K9JYatlmOSTrGCHWM3vopqeQRQJkyq34V1rttgSggnbLiHqBWHcmRJ4462i1rf91XVp38jGkKmBB5gmQ+lIM0V4GrN4K2iXc4AcxCkBByFIAYqu/MxVQtXs4GPTH1QVzdau1tOLsmyKIgSirsfJ0dQNVlAuGbyYixuuxntnjo4p2jHI9LhvGKNNj0FkBdm0DO7Sg5fMKwKrMdwDgJA1u+DZa6jpSp+oiTOwgWT0kZJ4gyoE0QOYsvACvAGDPiXsEACNg6FZ+YNmoAIycqhYtFOODzbEzNIR0a2tGrch1jKYCXAKZXmYTxJgR/1qVwUp/C1jpb8nwqlsWIHrfxIAT2w4m2wmAQWXB1GzBt3A/6vejAAAUnVFJMNU6z2jN/2KkY3C7KsoZYozQkXqwojwRV2NEcA0UUWFX6d5mjUKvFwDRstOJ2oHdbtlC0/6LlwFoxYkaQpgd6Wcb4BUEMiAJYvK8A11MUX4hkI9fjxMgG7+emI6eINQqIJ8kIkLibLFBkg2G5aAbaRqOPJlakHmCGD4pUjhRZPkdE+h7tYFacpzYSf+GDC6RKkRklx5qGCy0tDVekqMCy7iiP96ozEoBFIhtyzVSdU7HBxRknljzWOAVwiUJhQQY6ukUwBHC7NYUHZ7hB+iUpmqWRstOpvsHibbyTQOXlgDRrtgxIQiv39syhEoBSPVllJLppYLYfyNT7cCtXWm0jOFWGCfbKM0da4shG25ITYJ1HcYHRurQK0PuO7sUoD52wjeo+GWqDlGip0MkWJBAsLZTim2HLD1by67a/BqAK5FdjDIlu+Y5hatRhQmkUy5IqE/OabIrKBl/hCLQzVOIITHJAWTqY2NTu6tPziMAIYCIrqdGrBda0B6alS2jbbN0tiFrFZTUxl5iL5N09Zx2QiawKtbei6FVAaRZHfyU6Ouym0YFlHVUV2htAUTZezhENbnJe71er2cHrgAu42ATF5GpchkmS0/oXA/XAGBXlfaoQhuTXq/XO0JLaysyerL6BBIE52ymRILlCEeGUCZIkGKwbUxLAHEOLJSKSYlzCYAol3GnxnEZr8cwFoF5DrvjI+PwGJ3eykL3Ss8kIgBx1SIqEMOqWK1utZgZK0BYvSSifMdelxm9KwvPriYKQOB/qqtUOeJBuRhrO1qcvkbGAGSeaEteGLU7ciXsWfp2GT/pD7dKXbSbQq8VtxUK51nsbiABLnYrjgFX0NnIESL/aznO/9ZcQsSEl11etlGD8ywtoa/Gy1H7y2ATQQcoSn/sYM84PM7wO2bmWWdKEK9FYS0ERdZJo2KJ9epUQDGyTRy566zXqDLJk4oCAJbajjGKXgwnACWhWnZ/z0ahWRCx2kJaQmF9Y9I+4hMn7kPbxB0cOl9GW+bI0rBNfRoFcB5drbVklgIjrTtlVq5mnRUznajF0I7Po1nCejVuzeuoOPjqHd3M2mbMq/PcrdSXSwHI0jC2KlZEzgwxKiCzFcdISlVsLGZRFW5bh7YAMkqtxYaUmVU7xDoM/Efd7/f7/Sjs9/v9vi09oKtvlRiKyAg4ACFPrPdnhxCSVGvjgjBFaVkP8WlEM5fU6ZEVwO7RQRLn3hhEdpAl0IveyS04XyqnqnGUfB0nGG5hKsrQ9S2YmoZ2YVzdQdcNYqY+iRPjDbBWlITME6T/5dYZaBPQGaOGJ5fXpVGc6DoGZYuCKjfcjIGli6W3XEFJYPhHICrqbL0aq8YNrfpYe4akx9k7GJXGW2CWr06AvDqXL/+BFN0C8Pp1AmSbnQhYsW1/ZXlgF6dHnjvIANyGKFshjJZR0jhNZC5MuChOxsmVdwgGrbbbbep3zLEMZGqKUIl2u92+dLo9tdRuy6Dd1n+3yiFRwaVYbJDVO4O0KjYEsa2cL8CyHaKK98o64rJFpo7QSFE2GAyU854n2MEasgQLOHGezBgQzsuVVTSKmeZJAKgwFlHhHGJZyQYTU0ppeouoqCjQqflbTA40wc92N8cKsWm7MgK32i77NMvnYgTNWJUKW+aJTSZ2EmRZChQJxCUMkLzDEhB4Ki/TXoR81tr4HhgiWNmSGJ19nbYCxLsGOOKchEky061JAuT4LAbEdechzLFciQlA5Y4FpGRl2cPKFl5ZfVuqXc0Gi9KMc0pBz8Re36UcYKV/w1csZKgnibZiq66IWgWQJ9Be8h0rU6aYwbYjgLtp/hUQFO+4BER5ipAGUZRc6S7KKQHIxr4FNi0dE4WlT44ALH1yhKClXJEACH8TSK2KLWCD3CLLjC9gIyCRR6uKcRmJqSMpW2TrCLp2ebLP9jK2tXtj5epxi0TmMiWvBovFWeaNxImS2opX9BmKKE+mJyiRP08PhHGCDEEbN0YJgO7iojZds7HR+gEQkD7NUAAjXImuBot2Wko6FeOKgOJEC+jZiQylEZh5xv2uQnuxxow8DwsYDBQGg8FAFfRak8Bxg4h0qWKL0q/auWFVgFksNN22qtiuwpkLvpZ17AXtdnul8jBkjtUbwBBYaoEqn9dYWsTrs0jAReCmKg6nbGXjDioc77XfaRqQecGIIgGwCSBciQHRXgR0YN/EkPcQ4zK2bZ+CWQpARFhaLOkRMudDdHYBhq8oM3pXFuBws6qzzo2s6uwvVdOqxORgk4SuRZQnVsVmpV9VGhY4LJ/XHmLY67SP2V9qTR1FORWsv07ITLTCGNmfAeBHMii3UyDfPqMnKgCy/lcJWV1kxUpAjeWgp09v0/3noPeVDpaMFfTSg2JysO3bo3m9DqIKoAOUSXAZJHa3PZGEArKdd3lcswUg643HlNW8CxG05lFGQt0tTLaTjIauMQJOFFDsOH4PVZqAeUL8BfY6q9uF77HRIzw+8rSx0oN4snk0OagMzO54fGYmnQsBRZ6ZMqIzVc96/R2xcaecD9mgP07DGFEx/mo78Y0qJ9LUdivtVKMADsZjS49LP5/odnsRmfLCxmuKDxIAYDB4L2tPBaZqgdSNyIKZcFlqu6otf61i3Zy2JqBzumvtoK9bMI+26mC2dWSDwV+RVBz2KhvjIoDs9nbi9+7MnpQhoAXPdC15cFLz3ZQAkB8Ge4DA4WBKa14kgXfi0xGeAsgT12w7BmKr3aapYmKj3W63L8UfqgFq3NYAsNrv9/v9r9GPvbZW5k15Yxldv+wijhdpP7WKdeaLZYERpQWXYn2dsGkAiqomEsFHnPsm2iB97/2PZZTpsnmIU0vP7BkL532KTx9RragETWKQfuzIKgAqh0bL6nXBLmcS6Ghba/k/IQA1KMnKJWeiW9nQrdXzRuqyAxsJIa6+oFTtq3+KAaD7p26H2BthnKUg6QxZGizHxq1nSjFzUxge/grU7CAKABLYwxrE1fcRAGuZOAurGl4x/K8yY203Nqx4RGVHTIA9nKE1p+UO6CCpKoAaWZLFmC5nIsJkPB4jjKl35T0FYNqv4QYg0KuMS/Jcbbn2Z0poz6v1/JI0rb1y9oatRWMVt8s1TESAxBA5CbcPES53Y9HdKL0IZoy0M995lyGQVRWAoUrh0nupgD29+IelRNUuPYUzEULblI+kSVZdKPOcF9rtNT2iNY8lCD3jE5bFmHKnFEApJ/KkzEfN1MW4g3x7MBikWBZr/xcawOaFblqFXSbpWJ6dqTCGCoEoh4gM1w6dhrOSq7nSstVhxp3ewRgKHYyGWL5SWncI2ytbbenSj0i2S1mHUZlEAWRKaLIUv98acKIWAGCtfGRJdenJTC0L9qu1ogxgjK33aWx0wTrwKaBEXNRJGs1iKaPKC3ZFiacVQKmfqFZS4YoRkyHCLZl/qACIM4lgmQ9OtnTcwjL2EAtk6NhAKRH7Uq3sjidjFQAoxuPJNTMRonywmegobFgmU2aGVI1L2nPLrRCkDoSeBaDCGNhNpvPuzm3QrgELMp/hA02nHlhRUtxBihUZbiEf6JQ1IQtjudSa1rSFQ3ymx3Tdcp5oWgGUqaoqpF/BTJIsBc72ugKhZ8j5j9wTANmhXhwAGKa4FOvdAaNy3oRXCyx3kK5GNlBKxb4U2cH2QAVAdDIYbJcDPEIGKB00K2vPNseqmBwMyNy0mXuuDgAxEmoBWFthFWfmiAR0ESUD+mklAfXkiNr99j97Ni113VkjIwz1AjQqKe5Pt6YWkXrBskm+HZf5OK0AgEyPAc0myDaVzdHbPSrG5/AGzQMFVvrAR33o/Cgz6Fci48cmW88yfKa/IVM6G24Fy3Z3gJ2e15fW1CdRsdByk3MGo9y7Hv+NSFmW6mp3fddK5jOnW9eXrm5ry+Mn6o2pUoACn8UJRIua2LUO0uRr3a0+Kq7uLI3W/pskoOI2vel2KY3yxjUAV8rEgABAtrlVuz1S1hpbFREdboU3rokNEjiR0woAuLm1dHW7OrJZv76ppwlApqTvtaw208lsSiZHXgrdVnjjjaSB4xMllwAELZoMQzTAx/RpLG9QNTMkee2narATJZe+OQ56slpHsFG5K0ujlavBojd5lrukb2mlN1Sz6/Z8un62Jr11Pfzm9fGiJLKYANmm3rlrB/jTdQDJ1/LfdWMiqa61Y+pStS5u1HgfszRa+ub1h53yEwK4SeouDqd1vxOxoRua187S2kQoq/s4bYllacZBPf05U6GsuFOce7vIT9VgNxUCGUhSB4C9QFbvGqLiPdfdCd2+gBYNcpnfJ5X2+CXWSuMRgqWWxGSnbDuNr6hU2/aySFBM7Voww628RSCULuM6S8PaMOpuimBJFskHCECA/wC6bX/X7/m3h4ut6R3D5/Q419QxvalaTOvhK9Sxe9bW6vpt2lNYbQFndGThOn7cgdhCr+bHK1HvtDGdOUqrLbLt/f9NAD7ogIipExneodrpOmpK6055aWlO5uA9+nbOtkw3ZDCzvOl2V7+ZOUoixgAMBoPBYLw7/hdvjxLdpBWLygAAAABJRU5ErkJggg=="
local SHEET_FILE = THEME_FILE_FOLDER .. "/sheet1.png"
local FIELD_WIDTH, FIELD_FRAMES, FIELD_ROW
FIELD_WIDTH, FIELD_FRAMES, FIELD_ROW, ICON_CELL = 1024, 6, 40, 40
local FIELD_RATE = 1 / 12
local ICON_NAMES = {
"house", "sprout", "scroll", "hexagon", "globe", "user", "settings", "swords", "eye", "crosshair", "zap", "coins",
"shopping", "gift", "map", "gauge", "timer", "bug", "sparkles", "activity", "shield", "wrench", "palette", "gamepad",
}
local ICON_WORDS = {
{ "house", "home main dashboard welcome" }, { "sprout", "farm field garden plant grow harvest" }, { "scroll", "quest mission task" },
{ "hexagon", "hive honey" }, { "eye", "esp visual render wallhack see" }, { "crosshair", "aim target silent gun weapon" },
{ "swords", "combat fight kill boss mob pvp battle" }, { "shield", "defen protect safe anti" }, { "shopping", "shop store buy market sell" },
{ "gift", "reward gift code redeem event" }, { "coins", "money cash coin token currency gem" }, { "map", "teleport travel location warp" },
{ "globe", "world map server island" }, { "user", "player character local self" }, { "bug", "bee pet debug" },
{ "zap", "boost power speed exploit" }, { "timer", "timer time cooldown" }, { "gauge", "performance fps stat" },
{ "activity", "status live info log" }, { "sparkles", "auto feature egg" }, { "palette", "theme colour color appearance" },
{ "settings", "setting config option interface ui" }, { "gamepad", "game mode mini" }, { "wrench", "misc tool other util extra" },
}
local sheetImage -- the picture's content id, or false where it can't be loaded
local function decodeBase64(text)
local values = {}
for i = 1, 64 do
values[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(i)] = i - 1
end
local out = {}
for i = 1, #text, 4 do
local a, b, c, d = text:byte(i, i + 3)
local bits = values[a] * 262144 + values[b] * 4096 + (values[c] or 0) * 64 + (values[d] or 0)
local bytes = string.char(bits // 65536, bits // 256 % 256, bits % 256)
out[#out + 1] = values[d] and bytes or bytes:sub(1, values[c] and 2 or 1)
end
return table.concat(out)
end
function carriedPicture(file, data)
local image = false
if typeof(getcustomasset) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" then
pcall(function()
if not isfile(file) then
if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
makefolder(THEME_FILE_FOLDER)
end
writefile(file, decodeBase64(data))
end
local id = getcustomasset(file)
if typeof(id) == "string" and id ~= "" then image = id end
end)
end
return image
end
function sheet()
if sheetImage == nil then sheetImage = carriedPicture(SHEET_FILE, SHEET_PNG) end
return sheetImage
end
function sheetIcon(given, title)
if not sheet() then return nil end
local index
if typeof(given) == "string" and given ~= "" then
local name = given:lower()
for i, icon in ipairs(ICON_NAMES) do
if name == "home" or name:sub(1, #icon) == icon then
index = name == "home" and 1 or i
break
end
end
end
if not index then
local words = " " .. title:lower():gsub("[^%w]+", " ")
for _, entry in ipairs(ICON_WORDS) do
for word in entry[2]:gmatch("%S+") do
if words:find(" " .. word, 1, true) then
index = table.find(ICON_NAMES, entry[1])
break
end
end
if index then break end
end
end
if not index then return nil end
return Vector2.new((index - 1) * ICON_CELL, FIELD_FRAMES * FIELD_ROW)
end
local function pixelColor(part)
local paint = Looks.Painted[part] or Looks.Painted.Accent
local accent = paint and paint.Stops[#paint.Stops].color or Glass.Accent
if 0.2126 * accent.R + 0.7152 * accent.G + 0.0722 * accent.B > 0.85 then
return Glass.Ink:Lerp(Glass.AccentDeep, 0.25)
end
return Color3.new(1, 1, 1)
end
function togglePixels() return pixelColor("Toggles") end
function sliderPixels() return pixelColor("Sliders") end
FieldDriver = { live = {}, frame = 0, connection = nil }
function FieldDriver.Stop()
if FieldDriver.connection then FieldDriver.connection:Disconnect() end
FieldDriver.connection = nil
table.clear(FieldDriver.live)
end
function PixelField(parent, zIndex, color, rest)
local image = sheet()
local label = Themed(New(image and "ImageLabel" or "Frame", {
Name = "Pixels",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 3, 0.5, 0), -- clear of the squircle's corners
Size = UDim2.new(1, -6, 0, FIELD_ROW / 2),
BackgroundTransparency = image and 1 or 0,
BorderSizePixel = 0,
ZIndex = zIndex,
}, parent), { [image and "ImageColor3" or "BackgroundColor3"] = color })
local gradient
if image then
label.Image = image
label.ImageTransparency = rest
else
local points = {}
for i = 0, 8 do points[i + 1] = NumberSequenceKeypoint.new(i / 8, i % 2 == 0 and 1 or 0.55 + rest * 0.45) end
gradient = New("UIGradient", { Transparency = NumberSequence.new(points) }, label)
end
local field = { Label = label, width = 0, height = FIELD_ROW / 2, restAt = 0, held = false, rest = rest }
function field:Draw()
if image then
label.ImageRectOffset = Vector2.new(0, FieldDriver.frame * FIELD_ROW)
else
gradient.Offset = Vector2.new(FieldDriver.frame / FIELD_FRAMES * 0.25, 0)
end
end
function field:Fit(width, height)
width = math.max(0, math.floor(width - 5.5))
height = height or FIELD_ROW / 2
if width == self.width and height == self.height then return end
if height ~= self.height then label.Size = UDim2.new(1, -6, 0, height) end
self.width, self.height = width, height
if image then label.ImageRectSize = Vector2.new(math.min(width * FIELD_ROW / height, FIELD_WIDTH), FIELD_ROW) end
end
function field:Wake(seconds)
if Library.Unloaded or Looks.Current.still then return end
self.restAt = math.max(self.restAt, os.clock() + seconds)
if FieldDriver.live[self] then return end
FieldDriver.live[self] = true
if image then Tween(label, Motion.Hover, { ImageTransparency = math.max(0, rest - 0.2) }) end
if FieldDriver.connection then return end
local since = 0
FieldDriver.connection = RunService.Heartbeat:Connect(function(dt)
since += dt
if since < FIELD_RATE then return end
since = 0
FieldDriver.frame = (FieldDriver.frame + 1) % FIELD_FRAMES
local now = os.clock()
for live in pairs(FieldDriver.live) do
live:Draw()
if not live.held and now >= live.restAt then
FieldDriver.live[live] = nil
if image then Tween(live.Label, Motion.Settle, { ImageTransparency = live.rest }) end
end
end
if next(FieldDriver.live) == nil then FieldDriver.Stop() end
end)
end
function field:Hold(held)
self.held = held
self:Wake(held and 0 or 0.9)
end
field:Draw()
return field
end
function PixelBurst(knob, zIndex)
for i = 0, 7 do
local angle = i / 8 * math.pi * 2 + 0.3
local bit = New("Frame", {
Name = "Bit",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(4, 4),
BackgroundColor3 = Glass.Accent,
BorderSizePixel = 0,
ZIndex = zIndex,
}, knob)
Tween(bit, Motion.Intro, {
Position = UDim2.new(0.5, math.cos(angle) * (15 + i % 3 * 7), 0.5, math.sin(angle) * (12 + i % 2 * 7)),
BackgroundTransparency = 1,
})
task.delay(Motion.Intro.Time, function() bit:Destroy() end)
end
end
end

-- ===== 09_symbols.lua =====
local TIMER_CELLS, TIMER_CELL, Symbol, FoldMark, CheckMark, PixelTimer
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SYMBOL_PNG = "iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local SYMBOL_FILE = THEME_FILE_FOLDER .. "/symbols2.png"
local SYMBOLS = { "keyboard", "check", "triangle-alert", "circle-x", "bell", "info", "search", "grip", "chevron-down", "chevron-up" }
TIMER_CELLS, TIMER_CELL = 27, 10
local symbolImage
local function symbols()
if symbolImage == nil then symbolImage = carriedPicture(SYMBOL_FILE, SYMBOL_PNG) end
return symbolImage
end
function Symbol(parent, name, title, size, zIndex)
local image, spot
local place = table.find(SYMBOLS, name)
if place then
image, spot = symbols(), Vector2.new((place - 1) * ICON_CELL, 0)
else
spot = sheetIcon(name, title or "")
image = spot and sheet()
end
if not image then return nil end
return New("ImageLabel", {
Name = "Icon", BackgroundTransparency = 1, Image = image, ImageRectOffset = spot, ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL),
ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = zIndex,
}, parent)
end
function FoldMark(parent, zIndex, color)
local mark = Symbol(parent, "chevron-down", nil, 15, zIndex)
if not mark then
local holder, lines = Chevron(parent, zIndex)
holder.Position, holder.Rotation = UDim2.new(1, -16, 0.5, 0), 90
for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = color or "TextSecondary" }) end
return function(open) Tween(holder, Motion.Settle, { Rotation = open and -90 or 90 }) end, holder, lines, "BackgroundColor3"
end
mark.Position = UDim2.new(1, -16, 0.5, 0)
Themed(mark, { ImageColor3 = color or "TextSecondary" })
return function(open)
mark.ImageRectOffset = Vector2.new((table.find(SYMBOLS, open and "chevron-up" or "chevron-down") - 1) * ICON_CELL, 0)
end, mark, { mark }, "ImageColor3"
end
function CheckMark(parent, zIndex)
local mark = Symbol(parent, "check", nil, 14, zIndex)
if not mark then
local _, reveal = CheckGlyph(parent, zIndex)
return reveal
end
mark.Position, mark.ImageTransparency = UDim2.fromScale(0.5, 0.5), 1
Themed(mark, { ImageColor3 = onAccent })
return function(on, instant)
if instant then mark.ImageTransparency = on and 0 or 1 else Tween(mark, Motion.Hover, { ImageTransparency = on and 0 or 1 }) end
end
end
function PixelTimer(parent, color, zIndex)
local image = symbols()
local holder = New("Frame", { Name = "Fuse", BackgroundTransparency = 1, Size = UDim2.fromOffset(TIMER_CELLS * TIMER_CELL, 4), ZIndex = zIndex }, parent)
local function strip(tint, transparency)
return New(image and "ImageLabel" or "Frame", {
BorderSizePixel = 0,
BackgroundColor3 = tint,
BackgroundTransparency = image and 1 or transparency,
Size = UDim2.fromScale(1, 1),
ZIndex = zIndex,
}, holder)
end
local empty, lit = strip(Glass.TextMuted, 0.78), strip(color, 0)
if image then
for _, label in ipairs({ empty, lit }) do
label.Image, label.ImageRectOffset = image, Vector2.new(0, ICON_CELL)
label.ImageRectSize = Vector2.new(TIMER_CELLS * TIMER_CELL * 2, 8)
end
empty.ImageColor3, empty.ImageTransparency, lit.ImageColor3 = Glass.TextMuted, 0.78, color
end
return holder, function(count)
lit.Size = UDim2.new(0, count * TIMER_CELL, 1, 0)
if image then lit.ImageRectSize = Vector2.new(count * TIMER_CELL * 2, 8) end
end
end
end

-- ===== 10_containers.lua =====
local Elements, Host, newHost, FieldRow, Container, newContainer, stackLayout, bindTooltip, AccessoryRow, attachAccessories, newGroupbox, newTabbox
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
Elements = {}
Host = {}
Host.__index = Host
local VIEW_FIELDS = { Frame = true, Card = true, Container = true, Instance = true, Holder = true, Page = true, Scroller = true, Button = true, Label = true }
function newHost(W)
local host = setmetatable({
W = W,
Built = false,
Queue = {},
Tracks = {}, -- sizes to read once the views are in place
Scope = { hidden = true, stale = false },
}, Host)
host.Meta = { __index = function(object, key)
if not VIEW_FIELDS[key] or host.Built then return nil end
host:Build()
return rawget(object, key)
end }
return host
end
function Host:Mount(build)
if self.Built then
local outer = themeScope
themeScope = self.Scope
local ok, err = pcall(build)
themeScope = outer
if not ok then error(err, 0) end
return
end
table.insert(self.Queue, build)
if not self.Scope.hidden then self:Schedule() end
end
function Host:Schedule()
if self.Built or self.Scheduled then return end
self.Scheduled = true
task.defer(function()
self.Scheduled = false
if not self.Scope.hidden and not Library.Unloaded then self:Build() end
end)
end
function Host:Build()
if self.Built or Library.Unloaded then return end
self.Built = true
local queue, outer = self.Queue, themeScope
self.Queue, self.Building = nil, true
themeScope = self.Scope
for _, build in ipairs(queue) do
local ok, err = xpcall(build, debug.traceback)
if not ok then warn("[FishyUI] could not build a control: " .. tostring(err)) end
end
self.Attach()
themeScope, self.Building = outer, false
local tracks = self.Tracks
self.Tracks = nil
for _, early in ipairs({ true, false }) do
local changes = {}
for _, track in ipairs(tracks) do
if track.Early == early then
track.Width = track.Inst.AbsoluteSize.X
table.insert(changes, track.Read(track.Width))
end
end
for _, change in ipairs(changes) do change() end
end
end
function Host:Track(inst, read, early)
local track = { Inst = inst, Read = read, Early = early == true }
local function follow()
local width = inst.AbsoluteSize.X
if width == track.Width then return end
track.Width = width
read(width)()
end
inst:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow)
if self.Building then table.insert(self.Tracks, track) else follow() end
end
function Host:Seen()
return self.Built and not self.Scope.hidden and self.W.Holder.Visible
end
Container = {}
Container.__index = function(self, key)
local method = Container[key]
if method ~= nil then return method end
local host = rawget(self, "Host")
if not VIEW_FIELDS[key] or not host or host.Built then return nil end
host:Build()
return rawget(self, key)
end
function newContainer(W, host)
return setmetatable({ W = W, Host = host, Order = 0 }, Container)
end
function Container:Mount(build) self.Host:Mount(build) end
function Container:Control(state) return setmetatable(state, self.Host.Meta) end
function Container:NextOrder()
self.Order += 1
return self.Order
end
function stackLayout(frame, padding)
return New("UIListLayout", {
Padding = UDim.new(0, padding),
SortOrder = Enum.SortOrder.LayoutOrder,
HorizontalAlignment = Enum.HorizontalAlignment.Center,
}, frame)
end
function bindTooltip(W, target, getText)
target.MouseEnter:Connect(function()
local text = getText()
if text and text ~= "" then W:ShowTooltip(target, text) end
end)
target.MouseLeave:Connect(function() W:HideTooltip(target) end)
end
function FieldRow(container, holder, label, field, height, need)
local W, width = container.W, 0
local function fit()
if width == 0 then return end
local name, room = textWidth(label.Text, 13, Enum.Font.GothamMedium) * 1.04 + 12, width
local wants = need()
local beside = name + wants <= room
local wide = math.floor(beside and math.min(room - name, math.max(wants, room * 0.52)) or room)
holder.Size = UDim2.new(1, 0, 0, beside and height or height + 22)
label.Size = beside and UDim2.new(1, -wide - 8, 1, 0) or UDim2.new(1, 0, 0, 18)
field.AnchorPoint, field.Position = Vector2.new(1, 1), UDim2.fromScale(1, 1)
field.Size = UDim2.new(0, wide, 0, height)
return wide
end
container.Host:Track(holder, function(now)
width = now / W.Scale.Scale
return fit
end)
return fit
end
function AccessoryRow(container, height, order)
local row = New("Frame", {
Name = "Row",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, height),
LayoutOrder = order,
})
local label = Themed(Text(row, {
Name = "Label",
FontFace = FONT_MEDIUM,
TextSize = 13,
RichText = true,
Size = UDim2.new(1, -10, 1, 0),
ZIndex = 2,
}), { TextColor3 = "TextSecondary" })
local view = { Row = row, Label = label }
local control, strip
function view.SetControl(inst, width)
control = inst
inst.AnchorPoint, inst.Position = Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5)
inst.Parent = row
label.Size = UDim2.new(1, -width - 10, 1, 0)
end
function view.Strip()
if strip then return strip end
strip = New("Frame", {
Name = "Accessories",
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, 0, 0.5, 0),
Size = UDim2.fromScale(0, 1),
AutomaticSize = Enum.AutomaticSize.X,
ZIndex = 3,
})
New("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = Enum.HorizontalAlignment.Right,
VerticalAlignment = Enum.VerticalAlignment.Center,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 6),
}, strip)
if control then
control.AnchorPoint, control.Position = Vector2.zero, UDim2.new()
control.Parent = strip
end
strip.Parent = row
local W = container.W
container.Host:Track(strip, function(width)
width /= W.Scale.Scale
return function() label.Size = UDim2.new(1, -width - 10, 1, 0) end
end)
return strip
end
return view
end
function attachAccessories(element, container, view)
local function strip() return view().Strip() end
function element:AddKeyPicker(idx, info)
Elements.KeyPicker(container, strip, element, idx, info)
return element
end
function element:AddColorPicker(idx, info)
Elements.ColorPicker(container, strip, element, idx, info)
return element
end
end
local function CardHeader(parent, title, icon)
local header = New("Frame", {
Name = "Header",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 20),
LayoutOrder = 1,
}, parent)
local own = resolveIcon(icon)
local spot = not own and sheetIcon(icon, title)
local textX = 14
if own or spot then
local image = Themed(New("ImageLabel", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Size = UDim2.fromOffset(16, 16),
BackgroundTransparency = 1,
Image = own or sheet(),
ScaleType = Enum.ScaleType.Fit,
ZIndex = 3,
}, header), { ImageColor3 = "Accent" })
if spot then image.ImageRectOffset, image.ImageRectSize = spot, Vector2.new(ICON_CELL, ICON_CELL) end
textX = 24
else
local bead = Themed(New("Frame", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 2, 0.5, 0),
Size = UDim2.fromOffset(4, 12),
BorderSizePixel = 0,
ZIndex = 3,
}, header), { BackgroundColor3 = "Accent" })
Corner(bead, 2)
end
local label = Themed(Text(header, {
Text = title,
TextSize = 14,
Position = UDim2.fromOffset(textX, 0),
Size = UDim2.new(1, -textX, 1, 0),
ZIndex = 3,
}), { TextColor3 = "TextPrimary" })
return header, label
end
local function newCard(column, name, order)
local card = New("Frame", {
Name = name,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = order,
}, column)
CardMaterial(card, L.CardRadius)
New("UIPadding", {
PaddingTop = UDim.new(0, L.CardPadding),
PaddingBottom = UDim.new(0, L.CardPadding + 2),
PaddingLeft = UDim.new(0, L.CardPadding),
PaddingRight = UDim.new(0, L.CardPadding),
}, card)
stackLayout(card, 9)
return card, card
end
function newGroupbox(W, host, getColumn, title, icon, order)
local groupbox = newContainer(W, host)
groupbox.Name = title
host:Mount(function()
local card, body = newCard(nil, "Groupbox_" .. title, order)
CardHeader(body, title, icon)
local content = New("Frame", {
Name = "Content",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 3,
}, body)
stackLayout(content, L.ElementGap)
groupbox.Card, groupbox.Frame = card, content
card.Parent = getColumn()
end)
return groupbox
end
function newTabbox(W, host, getColumn, order)
local tabbox = setmetatable({ Tabs = {}, ActiveTab = nil, Name = "Tabbox" }, host.Meta)
local track, body, lensTrack, lens
local trackWidth = 0
local function segmentGeometry(index)
local inner = trackWidth / W.Scale.Scale - 6
local width = inner / math.max(1, #tabbox.Tabs)
return 3 + (index - 1) * width, width
end
local function relayout(instant)
for i, tab in ipairs(tabbox.Tabs) do
local button = rawget(tab, "Button")
if button then
local x, width = segmentGeometry(i)
button.Position = UDim2.fromOffset(x, 0)
button.Size = UDim2.new(0, width, 1, 0)
end
end
local active = tabbox.ActiveTab
if active then
local x, width = segmentGeometry(table.find(tabbox.Tabs, active))
lens.length = width
lens:SetTarget(x)
if instant then lens:Snap() end
end
end
local function snapLayout() relayout(true) end
host:Mount(function()
local card
card, body = newCard(nil, "Tabbox", order)
track = New("Frame", {
Name = "Segments",
Size = UDim2.new(1, 0, 0, 30),
LayoutOrder = 1,
}, body)
FieldMaterial(track, 9)
lensTrack = New("Frame", {
Name = "Lens",
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0, 3),
Size = UDim2.new(0, 0, 1, -6),
ZIndex = 3,
}, track)
lens = LiquidMover(lensTrack, GlassLens(lensTrack, 7, 3), {
Axis = "X", Width = 0, Stiffness = 260, Damping = 0.8, MaxStretch = 16, StretchPerSpeed = 0.04,
Squash = 2, PressX = 0, PressY = 0,
})
tabbox.Card = card
card.Parent = getColumn()
host:Track(track, function(width)
trackWidth = width
return snapLayout
end)
end)
function tabbox:AddTab(name)
local tab = newContainer(W, host)
tab.Name = name
function tab:Show()
if tabbox.ActiveTab == tab then return end
tabbox.ActiveTab = tab
playSound("Tab")
if not track then return end
for _, other in ipairs(tabbox.Tabs) do
if rawget(other, "Frame") then
other.Frame.Visible = other == tab
Tween(other.Label, Motion.Hover, { TextColor3 = other == tab and Glass.TextPrimary or Glass.TextMuted })
end
end
relayout(false)
end
table.insert(tabbox.Tabs, tab)
if not tabbox.ActiveTab then tabbox.ActiveTab = tab end
host:Mount(function()
local content = New("Frame", {
Name = "Tab_" .. name,
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 3,
Visible = tabbox.ActiveTab == tab,
}, body)
stackLayout(content, L.ElementGap)
tab.Frame = content
tab.Button = New("TextButton", {
Name = name,
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
ZIndex = 4,
}, track)
tab.Label = Themed(Text(tab.Button, {
Text = name,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Center,
Size = UDim2.fromScale(1, 1),
ZIndex = 5,
}), { TextColor3 = function() return tabbox.ActiveTab == tab and Glass.TextPrimary or Glass.TextMuted end })
tab.Button.MouseButton1Click:Connect(function() tab:Show() end)
if not host.Building then relayout(true) end
end)
return tab
end
return tabbox
end
function Container:AddDependencyBox()
local parent, order = self, self:NextOrder()
local box = newContainer(self.W, self.Host)
box.Dependencies = {}
local shown = nil
local frame
self:Mount(function()
frame = New("Frame", {
Name = "DependencyBox",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = order,
Visible = shown ~= false,
}, parent.Frame)
stackLayout(frame, L.ElementGap)
box.Frame = frame
end)
function box:SetupDependencies(dependencies)
box.Dependencies = dependencies
box:Update()
end
function box:Update()
local visible = true
for _, dependency in ipairs(box.Dependencies) do
local element, expected = dependency[1], dependency[2]
if element and element.Value ~= expected then
visible = false
break
end
end
if visible ~= shown then
shown = visible
if frame then frame.Visible = visible end
end
end
table.insert(Library.DependencyBoxes, box)
return box
end
function Library:UpdateDependencyBoxes()
for _, box in ipairs(self.DependencyBoxes) do box:Update() end
end
function Container:AddLabel(first, second)
local idx, info
if typeof(first) == "table" then
info = first
elseif typeof(second) == "table" then
idx, info = first, second
else
info = { Text = first, DoesWrap = second }
end
local Label = self:Control({ Type = "Label", Text = info.Text or "" })
local order, visible = self:NextOrder(), true
local textInst, row
self:Mount(function()
if info.DoesWrap then
textInst = Themed(Text(nil, {
Name = "Label",
Text = Label.Text,
FontFace = FONT_MEDIUM,
TextSize = 13,
RichText = true,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Top,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LineHeight = 1.15,
LayoutOrder = order,
}), { TextColor3 = "TextSecondary" })
Label.Instance = textInst
else
row = AccessoryRow(self, 22, order)
textInst = row.Label
textInst.Text = Label.Text
Label.Instance = row.Row
end
if not visible then Label.Instance.Visible = false end
Label.Instance.Parent = self.Frame
end)
if not info.DoesWrap then attachAccessories(Label, self, function() return row end) end
function Label:SetText(text)
Label.Text = text
if textInst then textInst.Text = text end
end
function Label:SetVisible(value)
visible = value
if textInst then Label.Instance.Visible = value end
end
if idx then Library.Labels[idx] = Label end
return Label
end
local function buildDivider(parent, order)
local row = New("Frame", {
Name = "Divider",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 10),
LayoutOrder = order,
}, parent)
for side = 0, 1 do
local line = Themed(New("Frame", {
AnchorPoint = Vector2.new(side, 0.5),
Position = UDim2.new(side, 0, 0.5, 0),
Size = UDim2.new(0.5, -9, 0, 1),
BackgroundTransparency = 0.55,
BorderSizePixel = 0,
}, row), { BackgroundColor3 = "Rim" })
New("UIGradient", {
Rotation = side == 0 and 0 or 180,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(1, 0.3),
}),
}, line)
end
local dot = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(4, 4),
BackgroundTransparency = 0.15,
BorderSizePixel = 0,
}, row), { BackgroundColor3 = "Accent" })
Corner(dot, 1)
end
function Container:AddDivider()
local order = self:NextOrder()
self:Mount(function() buildDivider(self.Frame, order) end)
end
local CONFIRM_WINDOW = 1.6
local function buttonRest() return Looks.Painted.Buttons and 0.15 or 0.88 end
function Container:AddButton(first, second)
local info
if typeof(first) == "table" then
info = first
elseif typeof(second) == "table" then
info = second
else
info = { Text = first, Func = second }
end
local W, host = self.W, self.Host
local order = self:NextOrder()
local strip
self:Mount(function()
strip = New("Frame", {
Name = "Buttons",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 32),
LayoutOrder = order,
}, self.Frame)
New("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, 8),
}, strip)
end)
local buttons, hidden = {}, {}
local function relayout()
local count = 0
for _, button in ipairs(buttons) do
if not hidden[button] then count += 1 end
end
for _, button in ipairs(buttons) do
local holder = not hidden[button] and rawget(button, "Holder")
if holder then holder.Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0) end
end
strip.Visible = count > 0
end
local function makeButton(buttonInfo)
local Button = self:Control({
Type = "Button",
Text = buttonInfo.Text or "Button",
Func = buttonInfo.Func or buttonInfo.Callback,
Disabled = buttonInfo.Disabled == true,
Risky = buttonInfo.Risky == true,
DoubleClick = buttonInfo.DoubleClick == true,
Tooltip = buttonInfo.Tooltip,
})
local place = #buttons + 1
local label, rim, armedToken
local function paintDisabled()
label.TextTransparency = Button.Disabled and 0.55 or 0
rim.Transparency = Button.Disabled and 0.85 or 0.68
end
local function build()
local holder = Themed(New("TextButton", {
Name = "Button",
Text = "",
AutoButtonColor = false,
BorderSizePixel = 0,
LayoutOrder = place,
ClipsDescendants = true,
Visible = not hidden[Button],
}), {
BackgroundColor3 = function() return Looks.Painted.Buttons and Color3.new(1, 1, 1) or Glass.LensTint end,
BackgroundTransparency = buttonRest,
})
Shape.Corner(holder, 9, "ButtonCorner", 9)
Themed(New("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 0.5),
}),
}, holder), paintBinding("Buttons", 90))
rim = Themed(Shape.Border(holder, 0.68), { Color = Button.Risky and "Danger" or "Rim" })
label = Themed(Text(holder, {
Text = Button.Text,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Center,
Size = UDim2.new(1, -12, 1, 0),
Position = UDim2.fromOffset(6, 0),
ZIndex = 4,
}), { TextColor3 = Button.Risky and "Danger" or "TextPrimary" })
paintDisabled()
local scale, fuse
local function press(info, value)
if not scale then
if value == 1 then return end
scale = New("UIScale", { Scale = 1 }, holder)
end
Tween(scale, info, { Scale = value })
end
local function disarm()
armedToken = nil
label.Text = Button.Text
Tween(label, Motion.Hover, { TextColor3 = Button.Risky and Glass.Danger or Glass.TextPrimary })
Tween(fuse, Motion.FadeOut, { Size = UDim2.new(0, 0, 0, 2) })
end
holder.MouseEnter:Connect(function()
local tip = Button.Disabled and buttonInfo.DisabledTooltip or Button.Tooltip
if not Button.Disabled then
Tween(holder, Motion.Hover, { BackgroundTransparency = buttonRest() - 0.1 })
Tween(rim, Motion.Hover, { Transparency = 0.3 })
playSound("Hover")
end
if tip and tip ~= "" then W:ShowTooltip(holder, tip) end
end)
holder.MouseLeave:Connect(function()
Tween(holder, Motion.Hover, { BackgroundTransparency = buttonRest() })
Tween(rim, Motion.Hover, { Transparency = Button.Disabled and 0.85 or 0.68 })
press(Motion.Pop, 1)
W:HideTooltip(holder)
end)
holder.MouseButton1Down:Connect(function()
if Button.Disabled then return end
press(Motion.Press, 0.965)
end)
holder.MouseButton1Up:Connect(function() press(Motion.Pop, 1) end)
holder.MouseButton1Click:Connect(function()
if Button.Disabled then return end
Pulse(holder, 3)
playSound(Button.Risky and "Close" or "Press")
if Button.DoubleClick and not armedToken then
local token = {}
armedToken = token
label.Text = "Click again to confirm"
Tween(label, Motion.Hover, { TextColor3 = Glass.Warning })
fuse = fuse or Themed(New("Frame", {
Name = "Fuse",
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, 0),
BorderSizePixel = 0,
ZIndex = 4,
}, holder), { BackgroundColor3 = "Warning" })
fuse.Size = UDim2.new(1, 0, 0, 2)
Tween(fuse, TweenInfo.new(CONFIRM_WINDOW, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
task.delay(CONFIRM_WINDOW, function()
if armedToken == token then disarm() end
end)
return
end
if armedToken then disarm() end
Library:SafeCallback(Button.Func)
end)
Button.Holder = holder
holder.Parent = strip
relayout()
end
function Button:SetText(text)
Button.Text = text
if label and not armedToken then label.Text = text end
end
function Button:SetDisabled(disabled)
Button.Disabled = disabled
if label then paintDisabled() end
end
function Button:SetVisible(visible)
hidden[Button] = not visible or nil
if label then
Button.Holder.Visible = visible
relayout()
end
end
function Button:AddButton(a, b)
local subInfo = typeof(a) == "table" and a or (typeof(b) == "table" and b or { Text = a, Func = b })
return makeButton(subInfo)
end
table.insert(buttons, Button)
host:Mount(build)
return Button
end
return makeButton(info)
end
end

-- ===== 11_toggle.lua =====
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SWITCH_WIDTH, SWITCH_HEIGHT, SWITCH_KNOB = 44, 24, 18
local SWITCH_RADIUS, SWITCH_KNOB_RADIUS = 8, 6 -- plain arcs this size are within 0.2 px of a true squircle
local function buildSwitch(row, Toggle)
local track = Themed(New("Frame", {
Name = "Switch",
Size = UDim2.fromOffset(SWITCH_WIDTH, SWITCH_HEIGHT),
BorderSizePixel = 0,
LayoutOrder = 1000,
ZIndex = 3,
}), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
Shape.Corner(track, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
local rim = Themed(New("UIStroke", { Thickness = 1 }, track), { Color = trackRim })
local knob = GlassKnob(track, SWITCH_KNOB, nil, 6)
Shape.Corner(knob, SWITCH_KNOB_RADIUS, "SwitchCorner", SWITCH_RADIUS)
local fill, pixels
local function light()
fill = AccentFill(track, 4, toggleSequence, "Toggles")
Shape.Corner(fill, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
fill.Size = UDim2.fromScale(1, 1)
fill.BackgroundTransparency = 1
pixels = PixelField(fill, 5, togglePixels, 0.25)
pixels:Fit(SWITCH_WIDTH)
end
local travel, travelVelocity, press = Toggle.Value and 1 or 0, 0, 0
local function drawKnob()
local stretch = math.min(8, math.abs(travelVelocity) * 1.6) + press * 5
local width = SWITCH_KNOB + stretch
local height = SWITCH_KNOB - math.min(3, stretch * 0.3)
local left = SWITCH_HEIGHT / 2
local center = left + (SWITCH_WIDTH - SWITCH_HEIGHT) * travel
center += (travel > 0.5 and -1 or 1) * (width - SWITCH_KNOB) / 2 * (press > 0.01 and 1 or 0)
knob.Position = UDim2.fromOffset(center, SWITCH_HEIGHT / 2)
knob.Size = UDim2.fromOffset(width, height)
end
local travelSpring = Spring(520, 0.62, travel, function(value, velocity)
travel, travelVelocity = value, velocity
drawKnob()
end, 0.002)
local pressSpring -- made by the first press
local view = {}
function view.render(instant)
local on = Toggle.Value
if on and not fill then light() end
if fill then pixels.Label.Visible = on end
if instant then
travelSpring:Snap(on and 1 or 0)
if fill then fill.BackgroundTransparency = on and 0 or 1 end
rim.Transparency = on and 0.55 or 0.78
else
travelSpring:Set(on and 1 or 0)
if fill then Tween(fill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 }) end
Tween(rim, Motion.Hover, { Transparency = on and 0.55 or 0.78 })
if on then pixels:Wake(1.5) end
end
end
function view.dim(dimmed)
if fill then fill.BackgroundTransparency = Toggle.Value and (dimmed and 0.5 or 0) or 1 end
knob.BackgroundTransparency = dimmed and 0.45 or 0
end
function view.press(amount)
if not pressSpring then
if amount == 0 then return end
pressSpring = Spring(600, 0.7, 0, function(value)
if value == press then return end
press = value
drawKnob()
end, 0.002)
end
pressSpring:Set(amount)
end
function view.wake()
if Toggle.Value then pixels:Wake(0.9) end
end
row.SetControl(track, SWITCH_WIDTH)
return view
end
local function buildCheckbox(row, Toggle)
local box = New("Frame", {
Name = "Checkbox",
Size = UDim2.fromOffset(20, 20),
LayoutOrder = 1000,
ZIndex = 3,
})
FieldMaterial(box, 6, true)
local fill = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 4,
}, box), { BackgroundColor3 = function() return Looks.Painted.Toggles and Looks.Painted.Toggles.Color or Glass.Accent end })
Corner(fill, 6)
local fillScale = New("UIScale", { Scale = 0.6 }, fill)
local reveal = CheckMark(box, 5)
local view = {}
function view.render(instant)
local on = Toggle.Value
if instant then
fill.BackgroundTransparency = on and 0 or 1
fillScale.Scale = on and 1 or 0.6
else
Tween(fill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 })
Tween(fillScale, on and Motion.Pop or Motion.FadeOut, { Scale = on and 1 or 0.6 })
end
reveal(on, instant)
end
row.SetControl(box, 20)
return view
end
function Container:AddToggle(idx, info)
info = info or {}
local W, host = self.W, self.Host
local Toggle = self:Control({
Type = "Toggle",
Value = info.Default == true,
Text = info.Text or tostring(idx),
Risky = info.Risky == true,
Disabled = info.Disabled == true,
Tooltip = info.Tooltip,
Callback = info.Callback,
Changed = nil,
})
local checkbox = info.Checkbox == true or Library.ForceCheckbox
local order, visible = self:NextOrder(), info.Visible ~= false
local row, view -- the row, and what draws the switch or the checkbox in it
local function labelColor()
if Toggle.Risky then return Glass.Danger end
return Toggle.Value and Glass.TextPrimary or Glass.TextSecondary
end
local function paintDisabled()
row.Label.TextTransparency = Toggle.Disabled and 0.5 or 0
if view.dim then view.dim(Toggle.Disabled) end
end
self:Mount(function()
row = AccessoryRow(self, 30, order)
row.Label.Text = Toggle.Text
Themed(row.Label, { TextColor3 = labelColor })
view = if checkbox then buildCheckbox(row, Toggle) else buildSwitch(row, Toggle)
local hit = Themed(New("TextButton", {
Name = "Hitbox",
Text = "",
AutoButtonColor = false,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, 8, 1, 6),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 1,
}, row.Row), { BackgroundColor3 = "LensTint" })
Corner(hit, 11)
hit.MouseEnter:Connect(function()
if not Toggle.Disabled then
Tween(hit, Motion.Hover, { BackgroundTransparency = 0.94 })
if view.wake then view.wake() end
playSound("Hover")
end
local tip = Toggle.Disabled and info.DisabledTooltip or Toggle.Tooltip
if tip and tip ~= "" then W:ShowTooltip(hit, tip) end
end)
hit.MouseLeave:Connect(function()
Tween(hit, Motion.Hover, { BackgroundTransparency = 1 })
if view.press then view.press(0) end
W:HideTooltip(hit)
end)
if view.press then
hit.MouseButton1Down:Connect(function()
if not Toggle.Disabled then view.press(1) end
end)
hit.MouseButton1Up:Connect(function() view.press(0) end)
end
hit.MouseButton1Click:Connect(function()
if Toggle.Disabled then return end
Toggle:SetValue(not Toggle.Value)
playSound(Toggle.Value and "ToggleOn" or "ToggleOff")
end)
view.render(true)
paintDisabled()
if not visible then row.Row.Visible = false end
Toggle.Container = row.Row
row.Row.Parent = self.Frame
end)
function Toggle:SetValue(value)
Toggle.Value = value == true
if row then
local seen = host:Seen()
view.render(not seen)
if seen then
Tween(row.Label, Motion.Hover, { TextColor3 = labelColor() })
else
row.Label.TextColor3 = labelColor()
end
end
Library:SafeCallback(Toggle.Callback, Toggle.Value)
Library:SafeCallback(Toggle.Changed, Toggle.Value)
Library:UpdateDependencyBoxes()
end
function Toggle:OnChanged(callback)
Toggle.Changed = callback
end
function Toggle:SetText(text)
Toggle.Text = text
if row then row.Label.Text = text end
end
function Toggle:SetDisabled(disabled)
Toggle.Disabled = disabled
if row then paintDisabled() end
end
function Toggle:SetVisible(value)
visible = value
if row then row.Row.Visible = value end
end
attachAccessories(Toggle, self, function() return row end)
if idx then Library.Toggles[idx] = Toggle end
return Toggle
end
function Container:AddCheckbox(idx, info)
info = info or {}
info.Checkbox = true
return self:AddToggle(idx, info)
end
end

-- ===== 12_slider.lua =====
local sliderCorner
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local function sliderHeight() return Shape.Get("SliderHeight", 20) end
function sliderCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.35 + 0.5)) end
local function sliderKnobCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.27 + 0.5)) end
local function buildSlider(container, Slider, info, idx, order, format)
local W, host = container.W, container.Host
local compact = Slider.Compact
local first, last = info.Min or 0, info.Max or 100 -- the range it was added with
local holder = New("Frame", {
Name = "Slider",
BackgroundTransparency = 1,
LayoutOrder = order,
})
local thick = sliderHeight()
local trackLeft, trackRight = 0, 0
local function measure()
if not compact then return end
local longest = math.max(textWidth(format(first), 12, Enum.Font.GothamBold), textWidth(format(last), 12, Enum.Font.GothamBold))
trackLeft = math.max(62, textWidth(info.Text or tostring(idx), 13, Enum.Font.GothamMedium) + 10)
trackRight = longest + 16 + 8
end
measure()
local label = Themed(Text(holder, {
Name = "Label",
Text = Slider.Text,
FontFace = FONT_MEDIUM,
TextSize = 13,
Size = compact and UDim2.new(0, trackLeft, 1, 0) or UDim2.new(1, -90, 0, 18),
ZIndex = 2,
}), { TextColor3 = "TextSecondary" })
local chip = Themed(Text(holder, {
Name = "Value",
TextSize = 12,
FontFace = FONT_BOLD,
TextTruncate = Enum.TextTruncate.None,
TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, compact and 0.5 or 0),
Position = compact and UDim2.new(1, 0, 0.5, 0) or UDim2.new(1, 0, 0, 0),
ZIndex = 2,
}), { TextColor3 = "TextPrimary" })
local tube = Themed(New("Frame", {
Name = "Tube",
AnchorPoint = Vector2.new(0, compact and 0.5 or 1),
Position = compact and UDim2.new(0, trackLeft, 0.5, 0) or UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, -trackLeft - trackRight, 0, thick),
BorderSizePixel = 0,
ZIndex = 2,
}, holder), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
Shape.Bind(New("UICorner", {}, tube), sliderCorner)
Themed(New("UIStroke", { Thickness = 1, Transparency = 0.78 }, tube), { Color = trackRim })
local fill = AccentFill(tube, 3, sliderSequence, "Sliders")
Shape.Bind(New("UICorner", {}, fill), sliderCorner)
local pixels = PixelField(fill, 4, sliderPixels, 0.25)
local knob = GlassKnob(tube, thick - 4, nil, 6)
Shape.Bind(New("UICorner", {}, knob), sliderKnobCorner)
local bubble, bubbleScale
local ticks = {}
local steps = last - first
if Slider.Rounding == 0 and steps >= 2 and steps <= 12 then
for i = 1, steps - 1 do
local pct = i / steps
local tick = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(pct, thick * (0.5 - pct), 0.5, 0),
Size = UDim2.fromOffset(2, 6),
BorderSizePixel = 0,
ZIndex = 5,
}, tube)
Corner(tick, 1)
local entry = { Frame = tick, Pct = pct }
Themed(tick, { BackgroundColor3 = function() return entry.Lit and Glass.Knob or Glass.Rim end })
table.insert(ticks, entry)
end
end
local shownText, chipWidth
local function showValue(text)
if text == shownText then return end
shownText = text
chipWidth = textWidth(text, 12, Enum.Font.GothamBold) + 4
chip.Text = text
chip.Size = UDim2.fromOffset(chipWidth, 18)
if bubble then
bubble.Text = text
bubble.Size = UDim2.fromOffset(chipWidth + 12, 20)
end
end
local function showBubble(visible)
if not bubble then
if not visible then return end
bubble = Themed(Text(tube, {
Name = "Bubble",
Text = shownText,
TextSize = 11,
TextTruncate = Enum.TextTruncate.None,
TextXAlignment = Enum.TextXAlignment.Center,
AnchorPoint = Vector2.new(0.5, 1),
Size = UDim2.fromOffset(chipWidth + 12, 20),
BackgroundTransparency = 0,
BorderSizePixel = 0,
ZIndex = 8,
}), { BackgroundColor3 = "Accent", TextColor3 = onAccent })
Corner(bubble, 6)
bubbleScale = New("UIScale", { Scale = 0 }, bubble)
end
Tween(bubbleScale, visible and Motion.Pop or Motion.FadeOut, { Scale = visible and 1 or 0 })
end
local hit = New("TextButton", {
Name = "Hitbox",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, -4),
Size = UDim2.new(1, 0, 1, 8),
ZIndex = 10,
}, tube)
local paintTick = PropertyCache()
local hovered, dragging = false, false
local level, levelVelocity = 0, 0
local tubeWidth = 0
local function draw()
local stretch = math.min(7, math.abs(levelVelocity) * 3)
local size = thick - 4 + (dragging and 3 or (hovered and 1 or 0))
local inset = math.floor(thick * (1 - level) + 0.5)
fill.Size = UDim2.new(level, inset, 1, 0)
pixels:Fit(level * (tubeWidth / W.Scale.Scale) + inset, thick)
knob.Position = UDim2.new(level, inset - thick / 2, 0.5, 0)
knob.Size = UDim2.fromOffset(size + stretch, size - math.min(3, stretch * 0.35))
if bubble then bubble.Position = UDim2.new(level, inset - thick / 2, 0, -5) end
for _, tick in ipairs(ticks) do
local lit = tick.Pct <= level + 0.001
tick.Lit = lit
paintTick(tick.Frame, "BackgroundColor3", lit and Glass.Knob or Glass.Rim)
paintTick(tick.Frame, "BackgroundTransparency", lit and 0.35 or 0.7)
end
end
host:Track(tube, function(width)
tubeWidth = width
return draw
end)
local placeCompact
if compact then
host:Track(holder, function(width)
local room = width / W.Scale.Scale
placeCompact = function()
local left = math.floor(math.clamp(room - trackRight - 56, 0, trackLeft))
label.Size = UDim2.new(0, math.max(0, left - 8), 1, 0)
tube.Position = UDim2.new(0, left, 0.5, 0)
tube.Size = UDim2.new(1, -left - trackRight, 0, thick)
end
return placeCompact
end, true)
end
local drawn = thick
local measured = Fonts.Room * textScale()
Shape.Bind(holder, function()
thick = sliderHeight()
holder.Size = UDim2.new(1, 0, 0, compact and math.max(26, thick) or 26 + thick)
if measured ~= Fonts.Room * textScale() then -- the look's text has grown or shrunk
measured = Fonts.Room * textScale()
measure()
if placeCompact then placeCompact() end
local text = shownText
if text then
shownText = nil
showValue(text)
end
end
if thick == drawn then return end
drawn = thick
tube.Size = UDim2.new(1, tube.Size.X.Offset, 0, thick)
for _, tick in ipairs(ticks) do tick.Frame.Position = UDim2.new(tick.Pct, thick * (0.5 - tick.Pct), 0.5, 0) end
draw()
end)
local function percentOf(value)
if Slider.Max == Slider.Min then return 0 end
return math.clamp((value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1)
end
level = percentOf(Slider.Value)
local levelSpring = Spring(420, 0.72, level, function(value, velocity)
level, levelVelocity = math.clamp(value, 0, 1), velocity
draw()
end, 0.0005)
local function setFromScreenX(x)
local left, width = tube.AbsolutePosition.X, tube.AbsoluteSize.X
if width <= 0 then return end
local edge = thick / 2 * W.Scale.Scale
local pct = math.clamp((x - left - edge) / math.max(1, width - edge * 2), 0, 1)
Slider:SetValue(Slider.Min + (Slider.Max - Slider.Min) * pct)
end
local function setDragging(active)
dragging = active
playSound(active and "Press" or "ToggleOff")
pixels:Hold(active)
showBubble(active)
draw()
end
hit.MouseEnter:Connect(function()
hovered = true
if not Slider.Disabled then pixels:Wake(0.9) end
playSound("Hover")
draw()
local tip = Slider.Disabled and info.DisabledTooltip or Slider.Tooltip
if tip and tip ~= "" then W:ShowTooltip(hit, tip) end
end)
hit.MouseLeave:Connect(function()
hovered = false
draw()
W:HideTooltip(hit)
end)
hit.InputBegan:Connect(function(input)
if not isPointer(input) or Slider.Disabled then return end
setDragging(true)
setFromScreenX(input.Position.X)
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if isMove(changed) then setFromScreenX(changed.Position.X) end
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End then return end
moveConnection:Disconnect()
endConnection:Disconnect()
setDragging(false)
end)
end)
local view = { Holder = holder, Label = label }
function view.show(seen)
showValue(format(Slider.Value))
if seen then
levelSpring:Set(percentOf(Slider.Value))
elseif levelSpring.value ~= percentOf(Slider.Value) or levelSpring.velocity ~= 0 then
levelSpring:Snap(percentOf(Slider.Value))
end
end
function view.changed(seen)
if seen then pixels:Wake(1.5) end
if dragging and Slider.Value == Slider.Max then PixelBurst(knob, 9) end
if dragging then playSound("Tick") end -- a fine grain of glass per step while sliding
end
function view.disable(disabled)
label.TextTransparency = disabled and 0.5 or 0
chip.TextTransparency = disabled and 0.5 or 0
fill.BackgroundTransparency = disabled and 0.5 or 0
knob.BackgroundTransparency = disabled and 0.45 or 0
end
return view
end
function Container:AddSlider(idx, info)
info = info or {}
local host = self.Host
local Slider = self:Control({
Type = "Slider",
Min = info.Min or 0,
Max = info.Max or 100,
Rounding = info.Rounding or 0,
Suffix = info.Suffix or "",
Prefix = info.Prefix or "",
Text = info.Text or tostring(idx),
Compact = info.Compact == true,
Disabled = info.Disabled == true,
Tooltip = info.Tooltip,
Callback = info.Callback,
Changed = nil,
})
local order, visible = self:NextOrder(), info.Visible ~= false
local view
local function format(value)
local text = Slider.Rounding > 0 and string.format("%." .. Slider.Rounding .. "f", value) or tostring(math.floor(value + 0.5))
return Slider.Prefix .. text .. Slider.Suffix
end
local function round(value)
local multiplier = 10 ^ Slider.Rounding
return math.floor(value * multiplier + 0.5) / multiplier
end
function Slider:SetValue(value)
value = tonumber(value)
if not value then return end
value = round(math.clamp(value, Slider.Min, Slider.Max))
local changed = value ~= Slider.Value
Slider.Value = value
local seen = view and host:Seen()
if view then view.show(seen) end
if changed then
if view then view.changed(seen) end
Library:SafeCallback(Slider.Callback, value)
Library:SafeCallback(Slider.Changed, value)
Library:UpdateDependencyBoxes()
end
end
function Slider:OnChanged(callback)
Slider.Changed = callback
end
function Slider:SetMin(min)
Slider.Min = min
Slider:SetValue(Slider.Value)
end
function Slider:SetMax(max)
Slider.Max = max
Slider:SetValue(Slider.Value)
end
function Slider:SetText(text)
Slider.Text = text
if view then view.Label.Text = text end
end
function Slider:SetDisabled(disabled)
Slider.Disabled = disabled
if view then view.disable(disabled) end
end
function Slider:SetVisible(value)
visible = value
if view then view.Holder.Visible = value end
end
Slider.Value = round(math.clamp(tonumber(info.Default) or Slider.Min, Slider.Min, Slider.Max))
self:Mount(function()
view = buildSlider(self, Slider, info, idx, order, format)
view.show(false)
if Slider.Disabled then view.disable(true) end
if not visible then view.Holder.Visible = false end
view.Holder.Parent = self.Frame
end)
if idx then Library.Options[idx] = Slider end
return Slider
end
end

-- ===== 13_dropdown.lua =====
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local DROPDOWN_ITEM_HEIGHT = Library.IsMobile and 37 or 32
local DROPDOWN_FOOT = 34
local DROPDOWN_MAX_VISIBLE = 7
local DROPDOWN_SEARCH_AFTER = 8
function Container:AddDropdown(idx, info)
info = info or {}
local W = self.W
local Dropdown = self:Control({
Type = "Dropdown",
Values = info.Values or {},
Multi = info.Multi == true,
AllowNull = info.AllowNull == true,
SpecialType = info.SpecialType,
Text = info.Text,
Disabled = info.Disabled == true,
Tooltip = info.Tooltip,
Callback = info.Callback,
Changed = nil,
})
local order, visible, titled = self:NextOrder(), info.Visible ~= false, info.Text ~= nil
Dropdown.Value = Dropdown.Multi and {} or nil
local function entries()
local list = {}
if Dropdown.SpecialType == "Player" then
for _, player in ipairs(Players:GetPlayers()) do
if player ~= Players.LocalPlayer or info.ExcludeLocalPlayer == false then
table.insert(list, { Key = player.Name, Label = player.DisplayName })
end
end
elseif Dropdown.SpecialType == "Team" then
for _, team in ipairs(service("Teams"):GetTeams()) do
table.insert(list, { Key = team.Name, Label = team.Name })
end
elseif #Dropdown.Values > 0 then
for _, value in ipairs(Dropdown.Values) do
table.insert(list, { Key = value, Label = tostring(value) })
end
else
local keys = {}
for key in pairs(Dropdown.Values) do table.insert(keys, key) end
table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
for _, key in ipairs(keys) do
table.insert(list, { Key = key, Label = tostring(Dropdown.Values[key]) })
end
end
return list
end
local function isSelected(key)
if Dropdown.Multi then return Dropdown.Value[key] == true end
return Dropdown.Value == key
end
local function selectedLabels()
if Dropdown.Multi or Dropdown.SpecialType or #Dropdown.Values == 0 then
local names = {}
for _, entry in ipairs(entries()) do
if isSelected(entry.Key) then table.insert(names, entry.Label) end
end
return names
end
local value = Dropdown.Value
if value == nil or not table.find(Dropdown.Values, value) then return {} end
return { tostring(value) }
end
local holder, label, field, fieldStroke, display, fold, refit
local fieldWidth = 0
local function refreshDisplay()
if not display then return end
local names = selectedLabels()
if #names == 0 then
display.Text = info.Placeholder or "Select..."
display.TextColor3 = Glass.TextMuted
else
local text = table.concat(names, ", ")
if #names > 1 and textWidth(text, 13, Enum.Font.GothamMedium) > fieldWidth - 44 then text = #names .. " picked" end
display.Text = text
display.TextColor3 = Glass.TextPrimary
end
end
local remark -- redraws the marks of an open list after its value changed
local function fire()
refreshDisplay()
if remark then remark() end
Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
Library:UpdateDependencyBoxes()
end
local open = false
local function openDrawer()
if open or Dropdown.Disabled then return end
open = true
local list = entries()
local searchable = info.Searchable == true or #list > DROPDOWN_SEARCH_AFTER
local searchHeight = searchable and 38 or 0
local longest = 0
for _, entry in ipairs(list) do longest = math.max(longest, #entry.Label) end
local width = field.AbsoluteSize.X / W.Scale.Scale
for _, entry in ipairs(list) do
if #entry.Label > longest - 3 then width = math.max(width, math.min(320, textWidth(entry.Label, 13, Enum.Font.GothamMedium) * 1.05 + 62)) end
end
width = math.ceil(width)
local footHeight = Dropdown.Multi and #list > 1 and DROPDOWN_FOOT or 0
local listHeight = math.min(#list, DROPDOWN_MAX_VISIBLE) * DROPDOWN_ITEM_HEIGHT
local height = 12 + searchHeight + math.max(listHeight, DROPDOWN_ITEM_HEIGHT) + footHeight
local panel = New("Frame", {
Name = "DropdownDrawer",
Size = UDim2.fromOffset(width, 0),
ClipsDescendants = true,
ZIndex = 1,
}, nil)
PopupMaterial(panel, 12, 40)
W:PlacePopup(panel, field, 6, height)
local search
if searchable then
local glass = Symbol(panel, "search", nil, 15, 3)
if glass then
glass.Position = UDim2.fromOffset(21, 22)
Themed(glass, { ImageColor3 = "TextMuted" })
end
Themed(New("Frame", {
Position = UDim2.fromOffset(10, searchHeight + 1), Size = UDim2.new(1, -20, 0, 1), BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 3,
}, panel), { BackgroundColor3 = "Rim" })
search = Themed(New("TextBox", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(36, 4),
Size = UDim2.new(1, -46, 0, searchHeight - 2),
Text = "",
PlaceholderText = "Search",
FontFace = FONT_MEDIUM,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
ZIndex = 3,
}, panel), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
sized(search)
end
local scroller = New("ScrollingFrame", {
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.fromOffset(0, 6 + searchHeight),
Size = UDim2.new(1, 0, 1, -(12 + searchHeight + footHeight)),
CanvasSize = UDim2.new(),
ScrollBarThickness = 2,
ScrollingDirection = Enum.ScrollingDirection.Y,
ZIndex = 2,
}, panel)
Themed(scroller, { ScrollBarImageColor3 = "Accent" })
local lensTrack = New("Frame", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(6, 0),
Size = UDim2.new(1, -12, 0, DROPDOWN_ITEM_HEIGHT),
Visible = false,
ZIndex = 2,
}, scroller)
local lensBody = GlassLens(lensTrack, 7, 2)
local lens = LiquidMover(lensTrack, lensBody, Springs.ListLens)
local VIEW_HEIGHT = height - (12 + searchHeight + footHeight)
local rows, shown, built, reveals = {}, {}, {}, {}
remark = function()
for _, reveal in pairs(reveals) do reveal() end
end
local function buildRow(index)
local entry = shown[index]
local rowY = (index - 1) * DROPDOWN_ITEM_HEIGHT
local item = New("TextButton", {
Name = entry.Label,
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(6, rowY),
Size = UDim2.new(1, -12, 0, DROPDOWN_ITEM_HEIGHT),
ZIndex = 3,
}, scroller)
table.insert(rows, item)
local itemLabel = Text(item, {
Text = entry.Label,
FontFace = FONT_MEDIUM,
TextSize = 13,
Position = UDim2.fromOffset(10, 0),
Size = UDim2.new(1, -40, 1, 0),
TextColor3 = isSelected(entry.Key) and Glass.TextPrimary or Glass.TextSecondary,
ZIndex = 4,
})
local plate, rim, check
local function buildMark()
plate = New("Frame", {
Name = "Plate", Position = UDim2.fromOffset(0, 1), Size = UDim2.new(1, 0, 1, -2), BackgroundColor3 = Glass.LensTint,
BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
}, item)
Corner(plate, 8)
rim = New("UIStroke", { Color = Glass.Rim, Thickness = 1, Transparency = 1 }, plate)
check = Symbol(item, "check", nil, 16, 4) or New("Frame", { Size = UDim2.fromOffset(6, 6), AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0 }, item)
check.Position = UDim2.new(1, -16, 0.5, 0)
check[check:IsA("ImageLabel") and "ImageColor3" or "BackgroundColor3"] = solidAccent()
end
local chosen
local function reveal(snap)
local on = isSelected(entry.Key)
if on == chosen then return end
chosen = on
local color = on and Glass.TextPrimary or Glass.TextSecondary
if on and not plate then buildMark() end
if plate then
check.Visible = on
if snap then
plate.BackgroundTransparency, rim.Transparency = on and 0.86 or 1, on and 0.6 or 1
else
Tween(plate, Motion.Hover, { BackgroundTransparency = on and 0.86 or 1 })
Tween(rim, Motion.Hover, { Transparency = on and 0.6 or 1 })
end
end
if snap then itemLabel.TextColor3 = color else Tween(itemLabel, Motion.Hover, { TextColor3 = color }) end
end
reveal(true)
reveals[index] = reveal
item.MouseEnter:Connect(function()
lens:SetTarget(rowY)
if not lensTrack.Visible then lens:Snap() end
lensTrack.Visible = true
if not isSelected(entry.Key) then
Tween(itemLabel, Motion.Hover, { TextColor3 = Glass.TextPrimary })
end
end)
item.MouseLeave:Connect(function()
if not isSelected(entry.Key) then
Tween(itemLabel, Motion.Hover, { TextColor3 = Glass.TextSecondary })
end
end)
item.MouseButton1Click:Connect(function()
if Dropdown.Multi then
Dropdown.Value[entry.Key] = (not Dropdown.Value[entry.Key]) or nil
fire()
else
if Dropdown.Value == entry.Key and Dropdown.AllowNull then
Dropdown.Value = nil
else
Dropdown.Value = entry.Key
end
fire()
W:ClosePopup()
end
end)
end
local function fillView()
local maxTop = math.max(0, #shown * DROPDOWN_ITEM_HEIGHT - VIEW_HEIGHT)
local top = math.clamp(scroller.CanvasPosition.Y, 0, maxTop)
local first = math.max(1, math.floor(top / DROPDOWN_ITEM_HEIGHT) - 1)
local last = math.min(#shown, math.ceil((top + VIEW_HEIGHT) / DROPDOWN_ITEM_HEIGHT) + 2)
for index = first, last do
if not built[index] then
built[index] = true
buildRow(index)
end
end
end
local function build(filter)
for _, row in ipairs(rows) do row:Destroy() end
table.clear(rows)
table.clear(shown)
table.clear(built)
table.clear(reveals)
local needle = filter and filter ~= "" and filter:lower() or nil
for _, entry in ipairs(list) do
if not needle or entry.Label:lower():find(needle, 1, true) then
table.insert(shown, entry)
end
end
scroller.CanvasSize = UDim2.fromOffset(0, #shown * DROPDOWN_ITEM_HEIGHT)
fillView()
end
scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(fillView)
build(nil)
if search then
search:GetPropertyChangedSignal("Text"):Connect(function()
lensTrack.Visible = false
build(search.Text)
end)
end
if footHeight > 0 then
local function link(text, side, act)
local button = Themed(New("TextButton", {
Name = text, Text = text, AutoButtonColor = false, BackgroundTransparency = 1, TextSize = 13,
TextXAlignment = side == 0 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(side, 1), Position = UDim2.new(side, 16 - 32 * side, 1, -4), Size = UDim2.new(0.5, -16, 0, footHeight - 4), ZIndex = 4,
}, panel), { TextColor3 = solidAccent, FontFace = FONT_BOUND.Bold.FontFace })
sized(button)
button.MouseButton1Click:Connect(act)
end
local function set(on)
local changed = false
for _, entry in ipairs(shown) do
if isSelected(entry.Key) ~= on then Dropdown.Value[entry.Key], changed = on or nil, true end
end
if changed then fire() end
end
link("Pick all", 0, function() set(true) end)
link("Clear", 1, function() set(false) end)
end
Tween(fieldStroke, Motion.Hover, { Transparency = 0.35 })
fold(true)
W:OpenPopup(panel, function()
open, remark = false, nil
Tween(fieldStroke, Motion.Hover, { Transparency = 0.78 })
fold(false)
Tween(panel, Motion.FadeOut, { Size = UDim2.fromOffset(width, 0) })
task.delay(Motion.FadeOut.Time, function() panel:Destroy() end)
end)
Tween(panel, Motion.Reveal, { Size = UDim2.fromOffset(width, height) })
end
function Dropdown:SetValue(value)
if Dropdown.Multi then
local selected = {}
if typeof(value) == "table" then
for key, flag in pairs(value) do
if typeof(key) == "number" then
selected[flag] = true
elseif flag then
selected[key] = true
end
end
end
Dropdown.Value = selected
else
Dropdown.Value = value
end
fire()
end
function Dropdown:SetValues(values)
Dropdown.Values = values or {}
local valid = {}
for _, entry in ipairs(entries()) do valid[entry.Key] = true end
if Dropdown.Multi then
for key in pairs(Dropdown.Value) do
if not valid[key] then Dropdown.Value[key] = nil end
end
elseif Dropdown.Value ~= nil and not valid[Dropdown.Value] then
Dropdown.Value = nil
end
if open then W:ClosePopup() end
if refit then refit() end
refreshDisplay()
end
function Dropdown:GetActiveValues()
if not Dropdown.Multi then return Dropdown.Value ~= nil and 1 or 0 end
local active = {}
for key in pairs(Dropdown.Value) do table.insert(active, key) end
return active
end
function Dropdown:OnChanged(callback)
Dropdown.Changed = callback
end
function Dropdown:SetText(text)
Dropdown.Text = text
if label then label.Text = text end
if refit then refit() end
end
function Dropdown:SetDisabled(disabled)
Dropdown.Disabled = disabled
if display then display.TextTransparency = disabled and 0.5 or 0 end
end
function Dropdown:SetVisible(value)
visible = value
if holder then holder.Visible = value end
end
local default = info.Default
if Dropdown.Multi then
if typeof(default) == "table" then
for key, flag in pairs(default) do
if typeof(key) == "number" then Dropdown.Value[flag] = true elseif flag then Dropdown.Value[key] = true end
end
end
elseif typeof(default) == "number" and #Dropdown.Values > 0 and Dropdown.Values[default] ~= nil then
Dropdown.Value = Dropdown.Values[default]
elseif default ~= nil then
Dropdown.Value = default
end
if Dropdown.SpecialType then
Library:GiveSignal(Players.PlayerAdded:Connect(refreshDisplay))
Library:GiveSignal(Players.PlayerRemoving:Connect(refreshDisplay))
end
local parent = self
self:Mount(function()
holder = New("Frame", {
Name = "Dropdown",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, titled and 54 or 32),
LayoutOrder = order,
Visible = visible,
})
if titled then
label = Themed(Text(holder, {
Text = Dropdown.Text,
FontFace = FONT_MEDIUM,
TextSize = 13,
Size = UDim2.new(1, 0, 0, 18),
}), { TextColor3 = "TextSecondary" })
end
field = New("TextButton", {
Name = "Field",
Text = "",
AutoButtonColor = false,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 32),
ZIndex = 2,
}, holder)
fieldStroke = FieldMaterial(field, 9)
display = Text(field, {
FontFace = FONT_MEDIUM,
TextSize = 13,
Position = UDim2.fromOffset(12, 0),
Size = UDim2.new(1, -40, 1, 0),
ZIndex = 3,
})
fold = FoldMark(field, 3)
field.MouseButton1Click:Connect(function()
if open then W:ClosePopup() else openDrawer() end
end)
field.MouseEnter:Connect(function()
if not open then Tween(fieldStroke, Motion.Hover, { Transparency = 0.6 }) end
local tip = Dropdown.Disabled and info.DisabledTooltip or Dropdown.Tooltip
if tip and tip ~= "" then W:ShowTooltip(field, tip) end
end)
field.MouseLeave:Connect(function()
if not open then Tween(fieldStroke, Motion.Hover, { Transparency = 0.78 }) end
W:HideTooltip(field)
end)
local function need()
local length, long = 0, "Nothing yet"
for _, entry in ipairs(entries()) do
if #entry.Label > length then length, long = #entry.Label, entry.Label end
end
if Dropdown.Multi then long = "10 picked" end
return textWidth(long, 13, Enum.Font.GothamMedium) * 1.06 + 46
end
if titled then
local fit = FieldRow(parent, holder, label, field, 32, need)
refit = function()
fieldWidth = fit() or fieldWidth
refreshDisplay()
end
end
if Dropdown.Multi then
parent.Host:Track(field, function(width)
fieldWidth = width / W.Scale.Scale
return refreshDisplay
end)
Shape.Bind(display, function() if fieldWidth > 0 then refreshDisplay() end end)
end
refreshDisplay()
Themed(display, { TextColor3 = function()
return display.Text == (info.Placeholder or "Select...") and Glass.TextMuted or Glass.TextPrimary
end })
if Dropdown.Disabled then display.TextTransparency = 0.5 end
holder.Parent = parent.Frame
end)
if idx then Library.Options[idx] = Dropdown end
return Dropdown
end
end

-- ===== 14_input.lua =====
function Container:AddInput(idx, info)
info = info or {}
local W = self.W
local Input = self:Control({
Type = "Input",
Value = tostring(info.Default or ""),
Numeric = info.Numeric == true,
Finished = info.Finished == true,
MaxLength = info.MaxLength,
Text = info.Text,
Disabled = info.Disabled == true,
Tooltip = info.Tooltip,
Callback = info.Callback,
Changed = nil,
})
local order, visible, titled = self:NextOrder(), info.Visible ~= false, info.Text ~= nil
local text0 = Input.Value -- what the box holds; the same as Value except while something is being typed
local holder, label, counter, field, box, refit -- the view, once it is built
local sanitizing = false
local function updateCounter()
if counter then counter.Text = string.format("%d/%d", #box.Text, Input.MaxLength) end
end
local function commit(text)
Input.Value = text
Library:SafeCallback(Input.Callback, text)
Library:SafeCallback(Input.Changed, text)
Library:UpdateDependencyBoxes()
end
self:Mount(function()
holder = New("Frame", {
Name = "Input",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, titled and 56 or 34),
LayoutOrder = order,
Visible = visible,
})
if titled then
label = Themed(Text(holder, {
Text = Input.Text,
FontFace = FONT_MEDIUM,
TextSize = 13,
Size = UDim2.new(1, -50, 0, 18),
}), { TextColor3 = "TextSecondary" })
end
if Input.MaxLength then
counter = Themed(Text(holder, {
TextSize = 11,
FontFace = FONT_MEDIUM,
TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
Size = UDim2.fromOffset(50, 18),
}), { TextColor3 = "TextMuted" })
end
field = New("Frame", {
Name = "Field",
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 34),
ClipsDescendants = true,
ZIndex = 2,
}, holder)
local fieldStroke = FieldMaterial(field, 9)
box = Themed(New("TextBox", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(12, 0),
Size = UDim2.new(1, -24, 1, 0),
Text = text0,
PlaceholderText = info.Placeholder or "",
TextSize = 13,
FontFace = FONT_MEDIUM,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
ClearTextOnFocus = info.ClearTextOnFocus == true,
ZIndex = 3,
}, field), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
sized(box)
local focusLine, focusGlow
local function light()
focusLine = Themed(New("Frame", {
Name = "FocusLine",
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, 0),
Size = UDim2.new(0, 0, 0, 2),
BorderSizePixel = 0,
ZIndex = 4,
}, field), { BackgroundColor3 = "Accent" })
New("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.2, 0),
NumberSequenceKeypoint.new(0.8, 0),
NumberSequenceKeypoint.new(1, 1),
}),
}, focusLine)
focusGlow = Themed(New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0.5, 0, 1, 0),
Size = UDim2.new(0.8, 0, 0, 22),
BackgroundTransparency = 1,
Image = Assets.Spark,
ImageTransparency = 1,
ZIndex = 3,
}, field), { ImageColor3 = "Accent" })
end
local shakeToken = 0
local function shake()
shakeToken += 1
local token = shakeToken
for i, offset in ipairs({ -4, 4, -3, 2, 0 }) do
task.delay((i - 1) * 0.04, function()
if token ~= shakeToken then return end
field.Position = UDim2.new(field.AnchorPoint.X, offset, 1, 0)
end)
end
end
box:GetPropertyChangedSignal("Text"):Connect(function()
if sanitizing then return end
local text = box.Text
local clean = text
if Input.Numeric then
clean = clean:gsub("[^%d%.%-]", "")
end
if Input.MaxLength and #clean > Input.MaxLength then
clean = clean:sub(1, Input.MaxLength)
end
if clean ~= text then
sanitizing = true
box.Text = clean
sanitizing = false
if Input.Numeric then shake() end
end
updateCounter()
if not Input.Finished and clean ~= Input.Value then commit(clean) end
end)
box.Focused:Connect(function()
if not focusLine then light() end
Tween(focusLine, Motion.Settle, { Size = UDim2.new(1, 0, 0, 2) })
Tween(focusGlow, Motion.Settle, { ImageTransparency = 0.7 })
Tween(fieldStroke, Motion.Hover, { Transparency = 0.4 })
end)
box.FocusLost:Connect(function(enterPressed)
if focusLine then
Tween(focusLine, Motion.FadeOut, { Size = UDim2.new(0, 0, 0, 2) })
Tween(focusGlow, Motion.FadeOut, { ImageTransparency = 1 })
end
Tween(fieldStroke, Motion.Hover, { Transparency = 0.78 })
if Input.Finished and enterPressed and box.Text ~= Input.Value then commit(box.Text) end
end)
bindTooltip(W, field, function()
if Input.Disabled and info.DisabledTooltip then return info.DisabledTooltip end
return Input.Tooltip
end)
updateCounter()
if Input.Disabled then
box.TextEditable = false
box.TextTransparency = 0.5
end
if titled and not Input.MaxLength then
refit = FieldRow(self, holder, label, field, 32, function()
return math.max(110, textWidth(info.Placeholder or "", 13, Enum.Font.GothamMedium) + 28)
end)
end
holder.Parent = self.Frame
end)
function Input:SetValue(text)
text = tostring(text or "")
text0 = text
if box then
sanitizing = true
box.Text = text
sanitizing = false
updateCounter()
end
commit(text)
end
function Input:OnChanged(callback)
Input.Changed = callback
end
function Input:SetText(text)
Input.Text = text
if label then label.Text = text end
if refit then refit() end
end
function Input:SetDisabled(disabled)
Input.Disabled = disabled
if box then
box.TextEditable = not disabled
box.TextTransparency = disabled and 0.5 or 0
end
end
function Input:SetVisible(value)
visible = value
if holder then holder.Visible = value end
end
if idx then Library.Options[idx] = Input end
return Input
end

-- ===== 15_keypicker.lua =====
local BuildKeybindFrame
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local KeybindEntries = {}
local keybindInput = false -- whether the shared listeners are connected
local MOUSE_BIND_NAMES = {
[Enum.UserInputType.MouseButton1] = "MB1",
[Enum.UserInputType.MouseButton2] = "MB2",
[Enum.UserInputType.MouseButton3] = "MB3",
}
local function inputBindName(input)
if input.UserInputType == Enum.UserInputType.Keyboard then return input.KeyCode.Name end
return MOUSE_BIND_NAMES[input.UserInputType]
end
local KEYS = { Width = 238, MaxWidth = 330, Head = 40, Row = 34, Foot = 10, Radius = 16, Join = 14, Pad = 14 }
local keybindRows = {} -- picker -> { Row, Cap, Key, Label, Mode }
local keybindDirty, keybindQueued = false, false
local keybindPanel -- { Paint, Count, Resize }, once the list is built
local function keybindRow(rows, picker)
local existing = keybindRows[picker]
if existing and existing.Row.Parent == rows then return existing end
local row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, KEYS.Row), ZIndex = 3 }, rows)
local cap = New("Frame", { Name = "Cap", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), BorderSizePixel = 0, ZIndex = 3 }, row)
Corner(cap, 6)
local rim = New("UIStroke", { Thickness = 1 }, cap)
local key = Text(cap, { TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, Size = UDim2.fromScale(1, 1), ZIndex = 4 })
local label = Text(row, { FontFace = FONT_MEDIUM, TextSize = 13, ZIndex = 3 })
local mode = Text(row, {
FontFace = FONT_MEDIUM, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.None,
AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 50, 1, 0), ZIndex = 3,
})
local entry = { Row = row, Cap = cap, Rim = rim, Key = key, Label = label, Mode = mode, Paint = PropertyCache() }
keybindRows[picker] = entry
return entry
end
local function refreshKeybindFrame()
keybindQueued = false
local frame = rawget(Library, "KeybindFrame")
if not frame then keybindDirty = true end
if Library.Unloaded or not frame or not frame:FindFirstChild("Rows") then return end
if not frame.Visible then
keybindDirty = true
return
end
keybindDirty = false
local rows = frame.Rows
local listed, order, lit, capWidth, nameWidth = {}, 0, 0, 27, 0
for _, picker in ipairs(KeybindEntries) do
if not picker.NoUI and picker.Value ~= "None" then
listed[picker] = keyDisplayName(picker.Value)
capWidth = math.max(capWidth, textWidth(listed[picker], 12, Enum.Font.GothamBold) + 14)
nameWidth = math.max(nameWidth, textWidth(picker.Text, 13, Enum.Font.GothamMedium) * 1.06)
end
end
for _, picker in ipairs(KeybindEntries) do
if listed[picker] then
order += 1
local active = picker:GetState()
if active then lit += 1 end
local entry = keybindRow(rows, picker)
local paint = entry.Paint
paint(entry.Row, "Position", UDim2.fromOffset(0, (order - 1) * KEYS.Row))
paint(entry.Cap, "Size", UDim2.fromOffset(capWidth, 24))
paint(entry.Cap, "BackgroundColor3", active and Glass.Accent or Glass.LensTint)
paint(entry.Cap, "BackgroundTransparency", active and 0 or 0.88)
paint(entry.Rim, "Color", Glass.Rim)
paint(entry.Rim, "Transparency", active and 0.4 or 0.7)
paint(entry.Key, "Text", listed[picker])
paint(entry.Key, "TextColor3", active and onAccent() or Glass.TextSecondary)
paint(entry.Label, "Position", UDim2.fromOffset(capWidth + 10, 0))
paint(entry.Label, "Size", UDim2.new(1, -capWidth - 62, 1, 0))
paint(entry.Label, "Text", picker.Text)
paint(entry.Label, "TextColor3", active and Glass.TextPrimary or Glass.TextSecondary)
paint(entry.Mode, "Text", if active then "On" elseif picker.Mode == "Toggle" then "Off" else picker.Mode)
paint(entry.Mode, "TextColor3", active and solidAccent() or Glass.TextMuted)
end
end
for picker, entry in pairs(keybindRows) do
if not listed[picker] then
entry.Row:Destroy()
keybindRows[picker] = nil
end
end
keybindPanel.Paint(keybindPanel.Count, "Text", lit > 0 and lit .. " on" or "")
keybindPanel.Resize(math.clamp(math.ceil(KEYS.Pad * 2 + capWidth + nameWidth + 64), KEYS.Width, KEYS.MaxWidth), KEYS.Head + order * KEYS.Row + (order > 0 and KEYS.Foot or 0))
end
function Library:UpdateKeybindFrame()
if keybindQueued then return end
keybindQueued = true
task.defer(refreshKeybindFrame)
end
function BuildKeybindFrame(screenGui)
local put = PropertyCache()
local frame = New("Frame", {
Name = "Keybinds",
BackgroundTransparency = 1,
Position = UDim2.new(0, 0, 0.4, 0),
Size = UDim2.fromOffset(KEYS.Width, KEYS.Head),
Visible = false,
ZIndex = 150,
}, screenGui)
local body = New("TextButton", { Name = "Body", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, frame)
Corner(body, KEYS.Radius)
Themed(New("UIGradient", { Rotation = 90 }, body), { Color = solidGlass })
Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, body), { Color = "Rim", Transparency = solidRim })
GlassEdge(body, KEYS.Radius, 0.8, 2)
local shadow = GlassShadow(body, 21, "ShadowTransparency", 0)
shadow.Parent = frame
local joins = { EdgeJoin(frame, 2), EdgeJoin(frame, 2) }
local icon = Symbol(frame, "keyboard", nil, 17, 3)
if icon then
icon.Position = UDim2.fromOffset(25, 22)
Themed(icon, { ImageColor3 = "TextMuted" })
end
Themed(Text(frame, { Text = "Keybinds", TextSize = 14, Position = UDim2.fromOffset(icon and 42 or KEYS.Pad, 12), Size = UDim2.new(1, -110, 0, 20), ZIndex = 3 }), { TextColor3 = "TextPrimary" })
local count = Themed(Text(frame, {
FontFace = FONT_MEDIUM, TextSize = 12, Text = "", TextXAlignment = Enum.TextXAlignment.Right,
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -KEYS.Pad, 0, 12), Size = UDim2.fromOffset(60, 20), ZIndex = 3,
}), { TextColor3 = "TextMuted" })
New("Frame", {
Name = "Rows", BackgroundTransparency = 1, Position = UDim2.fromOffset(KEYS.Pad, KEYS.Head), Size = UDim2.new(1, -KEYS.Pad * 2, 1, -KEYS.Head), ZIndex = 3,
}, frame)
local screen, size = Vector2.zero, Vector2.new(KEYS.Width, KEYS.Head)
local at = { x = 0, y = 0, vx = 0, vy = 0, toX = 0, toY = 0, join = KEYS.Join, side = SIDE_LEFT }
local written -- the position this file last gave the frame, to notice one a script gives it
local function settle() -- the resting place for where it is now
screen = screenGui.AbsoluteSize
local side = at.side
at.toX, at.toY = math.clamp(at.toX, 0, math.max(0, screen.X - size.X)), math.clamp(at.toY, 0, math.max(0, screen.Y - size.Y))
local low = KEYS.Join + 4 -- room for the joins
if side == SIDE_LEFT or side == SIDE_RIGHT then
at.toX = side == SIDE_LEFT and 0 or screen.X - size.X
at.toY = math.clamp(at.toY, low, math.max(low, screen.Y - size.Y - low))
elseif side then
at.toY = side == SIDE_TOP and 0 or screen.Y - size.Y
at.toX = math.clamp(at.toX, low, math.max(low, screen.X - size.X - low))
end
end
function at:Step(dt)
local moving = false
for axis, to in pairs({ x = self.toX, y = self.toY }) do
local speed = "v" .. axis
local off = to - self[axis]
if math.abs(off) > 0.2 or math.abs(self[speed]) > 4 then
self[speed] += (900 * off - 52 * self[speed]) * dt
self[axis] += self[speed] * dt
moving = true
else
self[axis], self[speed] = to, 0
end
end
local want = self.side and KEYS.Join or 0
if math.abs(want - self.join) > 0.3 then
self.join += (want - self.join) * math.min(1, dt * 22)
moving = true
else
self.join = want
end
return moving
end
function at:Render()
local x, y, side = math.floor(self.x + 0.5), math.floor(self.y + 0.5), self.side
written = UDim2.fromOffset(x, y)
put(frame, "Position", written)
local over = KEYS.Radius + 1
local l = side == SIDE_LEFT and x + over or 0
local t = side == SIDE_TOP and y + over or 0
local r = side == SIDE_RIGHT and screen.X - x - size.X + over or 0
local b = side == SIDE_BOTTOM and screen.Y - y - size.Y + over or 0
put(body, "Position", UDim2.fromOffset(-l, -t))
put(body, "Size", UDim2.new(1, l + r, 1, t + b))
put(shadow, "Position", UDim2.new(0.5, (r - l) / 2, 0.5, (b - t) / 2))
put(shadow, "Size", UDim2.new(1, l + r + 42, 1, t + b + 42))
local n = math.floor(self.join + 0.5)
if side then
for i, join in ipairs(joins) do
join.Place(put, side, i == 2, n, side == SIDE_LEFT and -x or 0, side == SIDE_TOP and -y or 0,
side == SIDE_RIGHT and screen.X - x or size.X, side == SIDE_BOTTOM and screen.Y - y or size.Y, size.Y)
end
else
for _, join in ipairs(joins) do put(join.Clip, "Visible", false) end
end
end
local function rest() -- there at once
settle()
at.x, at.y, at.vx, at.vy = at.toX, at.toY, 0, 0
at.join = at.side and KEYS.Join or 0
at:Render()
end
keybindPanel = { Paint = put, Count = count, Resize = function(width, height)
if width == size.X and height == size.Y then return end
local before = size
size = Vector2.new(width, height)
put(frame, "Size", UDim2.fromOffset(width, height))
if at.side == SIDE_RIGHT then at.toX -= width - before.X elseif at.side == SIDE_BOTTOM then at.toY -= height - before.Y end
rest()
end }
local function near(x, y, reach)
local gaps = { y, screen.X - x - size.X, screen.Y - y - size.Y, x }
local side = SIDE_LEFT
for i, gap in ipairs(gaps) do if gap < gaps[side] then side = i end end
return gaps[side] < reach and side or nil
end
frame:GetPropertyChangedSignal("Visible"):Connect(function()
if not frame.Visible then return end
rest()
if keybindDirty then refreshKeybindFrame() end
end)
frame:GetPropertyChangedSignal("Position"):Connect(function()
if frame.Position == written then return end
local p = frame.AbsolutePosition - screenGui.AbsolutePosition
screen = screenGui.AbsoluteSize
at.toX, at.toY, at.side = p.X, p.Y, near(p.X, p.Y, 6)
put = PropertyCache() -- its position is not what was last written
rest()
end)
screenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if not frame.Visible then return end
local was = screen
if at.side == SIDE_LEFT or at.side == SIDE_RIGHT then at.toY *= screenGui.AbsoluteSize.Y / math.max(1, was.Y) end
rest()
end)
body.InputBegan:Connect(function(input)
if not isPointer(input) then return end
local start, x, y = input.Position, at.toX, at.toY
local pulling = false
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if not isMove(changed) then return end
local delta = changed.Position - start
if not pulling and Vector2.new(delta.X, delta.Y).Magnitude < L.TapSlop then return end
pulling = true
local side = near(x + delta.X, y + delta.Y, at.side and 44 or 22)
if side ~= at.side then
if side == nil or at.side == nil then playSound("Tick") end
at.side, at.join = side, 0
end
at.toX, at.toY = x + delta.X, y + delta.Y
settle()
Animator.Wake(at)
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
moveConnection:Disconnect()
endConnection:Disconnect()
end)
end)
settle()
at.toY = screen.Y * 0.4
rest()
return frame
end
Elements.KeyPicker = function(container, accessories, parent, idx, info)
info = info or {}
local W, host = container.W, container.Host
local default = info.Default
if typeof(default) == "EnumItem" then default = default.Name end
local KeyPicker = container:Control({
Type = "KeyPicker",
Value = default or "None",
Mode = info.Mode or "Toggle",
Modes = info.Modes or { "Always", "Toggle", "Hold" },
Text = info.Text or (parent and parent.Text) or tostring(idx),
NoUI = info.NoUI == true,
SyncToggleState = info.SyncToggleState == true,
Callback = info.Callback,
ChangedCallback = info.ChangedCallback,
Toggled = false,
Changed = nil,
Clicked = nil,
})
local cap, face, faceStroke, capLabel -- the view, once it is built
local listening, listenStart = false, 0
local breathe, shownKey
local function showKey(text)
if not cap or text == shownKey then return end
shownKey = text
capLabel.Text = text
cap.Size = UDim2.fromOffset(math.max(34, textWidth(text, 11, Enum.Font.GothamBold) + 16), 22)
end
local function tap()
if not cap or not host:Seen() then return end
Tween(face, Motion.Press, { Position = UDim2.fromOffset(0, 2) })
task.delay(0.1, function() Tween(face, Motion.Pop, { Position = UDim2.fromOffset(0, 0) }) end)
end
local function stopListening()
listening = false
if breathe then breathe:Cancel() end
faceStroke.Transparency = 0.55
faceStroke.Color = Glass.Rim
showKey(keyDisplayName(KeyPicker.Value))
end
local function build(accessories)
cap = New("TextButton", {
Name = "Keycap",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Size = UDim2.fromOffset(34, 22),
Visible = not (Library.IsMobile and parent and parent.Type == "Toggle"), -- no keys there, and the name needs the room
LayoutOrder = 500,
ZIndex = 4,
}, accessories)
local base = Themed(New("Frame", {
Name = "Depth",
Size = UDim2.fromScale(1, 1),
BorderSizePixel = 0,
ZIndex = 4,
}, cap), { BackgroundColor3 = "Ink", BackgroundTransparency = function() return 0.45 + 0.4 * paleness() end })
Corner(base, 6)
face = Themed(New("Frame", {
Name = "Face",
Size = UDim2.new(1, 0, 1, -3),
BackgroundTransparency = 0.84,
BorderSizePixel = 0,
ZIndex = 5,
}, cap), { BackgroundColor3 = "LensTint" })
Corner(face, 6)
New("UIGradient", {
Rotation = 90,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 0.5),
}),
}, face)
faceStroke = Themed(New("UIStroke", { Thickness = 1, Transparency = 0.55 }, face), { Color = "Rim" })
capLabel = Themed(Text(face, {
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Center,
TextTruncate = Enum.TextTruncate.None,
Size = UDim2.fromScale(1, 1),
ZIndex = 6,
}), { TextColor3 = "TextPrimary" })
Shape.Bind(capLabel, function()
local text = shownKey
shownKey = nil
if text then showKey(text) end
end)
cap.MouseButton1Click:Connect(function()
if listening then return end
listening = true
listenStart = os.clock()
showKey("...")
faceStroke.Color = Glass.Accent
breathe = TweenService:Create(faceStroke, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.05 })
breathe:Play()
end)
cap.MouseButton2Click:Connect(function()
local width, rowHeight = 110, 26
local height = 8 + #KeyPicker.Modes * rowHeight
local panel = New("Frame", { Name = "ModeMenu", Size = UDim2.fromOffset(width, 0), ClipsDescendants = true }, nil)
PopupMaterial(panel, 9, 30)
W:PlacePopup(panel, cap, 6, height)
for i, mode in ipairs(KeyPicker.Modes) do
local item = New("TextButton", {
Text = "",
AutoButtonColor = false,
BackgroundColor3 = Glass.LensTint,
BackgroundTransparency = mode == KeyPicker.Mode and 0.86 or 1,
Position = UDim2.fromOffset(4, 4 + (i - 1) * rowHeight),
Size = UDim2.new(1, -8, 0, rowHeight),
ZIndex = 2,
}, panel)
Corner(item, 6)
Text(item, {
Text = mode,
FontFace = FONT_MEDIUM,
TextSize = 12,
TextColor3 = mode == KeyPicker.Mode and Glass.TextPrimary or Glass.TextSecondary,
Position = UDim2.fromOffset(10, 0),
Size = UDim2.new(1, -20, 1, 0),
ZIndex = 3,
})
item.MouseButton1Click:Connect(function()
KeyPicker.Mode = mode
KeyPicker.Toggled = false
Library:UpdateKeybindFrame()
W:ClosePopup()
end)
end
W:OpenPopup(panel, function()
Tween(panel, Motion.FadeOut, { Size = UDim2.fromOffset(width, 0) })
task.delay(Motion.FadeOut.Time, function() panel:Destroy() end)
end)
Tween(panel, Motion.Reveal, { Size = UDim2.fromOffset(width, height) })
end)
showKey(keyDisplayName(KeyPicker.Value))
end
function KeyPicker:GetState()
if KeyPicker.Mode == "Always" then return true end
if KeyPicker.SyncToggleState and parent and parent.Type == "Toggle" then return parent.Value end
return KeyPicker.Toggled
end
local function fire(state)
KeyPicker.Toggled = state
if KeyPicker.SyncToggleState and parent and parent.Type == "Toggle" and parent.Value ~= state then
parent:SetValue(state)
end
tap()
Library:SafeCallback(KeyPicker.Callback, state)
Library:SafeCallback(KeyPicker.Clicked, state)
Library:UpdateKeybindFrame()
end
function KeyPicker:SetValue(data)
local key, mode = data, nil
if typeof(data) == "table" then key, mode = data[1], data[2] end
if typeof(key) == "EnumItem" then key = key.Name end
KeyPicker.Value = key or "None"
if mode and table.find(KeyPicker.Modes, mode) then KeyPicker.Mode = mode end
showKey(keyDisplayName(KeyPicker.Value))
Library:SafeCallback(KeyPicker.ChangedCallback, KeyPicker.Value)
Library:SafeCallback(KeyPicker.Changed, KeyPicker.Value)
Library:UpdateKeybindFrame()
end
function KeyPicker:OnClick(callback) KeyPicker.Clicked = callback end
function KeyPicker:OnChanged(callback) KeyPicker.Changed = callback end
function KeyPicker._began(name)
if listening then
if name == "MB1" then
if os.clock() - listenStart > 0.25 then stopListening() end
return
end
if name == "Escape" then
stopListening()
elseif name == "Backspace" then
stopListening()
KeyPicker:SetValue({ "None", KeyPicker.Mode })
else
stopListening()
KeyPicker:SetValue({ name, KeyPicker.Mode })
end
return
end
if UserInputService:GetFocusedTextBox() then return end
if KeyPicker.Mode == "Toggle" then
fire(not KeyPicker:GetState())
elseif KeyPicker.Mode == "Hold" then
fire(true)
end
end
function KeyPicker._ended()
if not listening and KeyPicker.Mode == "Hold" then fire(false) end
end
function KeyPicker._listening() return listening end
if not keybindInput then
keybindInput = true
Library:GiveSignal(UserInputService.InputBegan:Connect(function(input)
local name = inputBindName(input)
if not name then return end
for _, picker in ipairs(table.clone(KeybindEntries)) do
if picker.Value == name or picker._listening() then task.spawn(picker._began, name) end
end
end))
Library:GiveSignal(UserInputService.InputEnded:Connect(function(input)
local name = inputBindName(input)
if not name then return end
for _, picker in ipairs(table.clone(KeybindEntries)) do
if picker.Value == name then task.spawn(picker._ended) end
end
end))
end
host:Mount(function() build(accessories()) end)
table.insert(KeybindEntries, KeyPicker)
Library:UpdateKeybindFrame()
if idx then Library.Options[idx] = KeyPicker end
return KeyPicker
end
end

-- ===== 16_colorpicker.lua =====
local hueSequence
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local PICKER_WIDTH = 232
local PICKER_INNER = PICKER_WIDTH - 24
local PICKER_FIELD_HEIGHT = 140
function hueSequence()
local keypoints = {}
for i = 0, 6 do
table.insert(keypoints, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)))
end
return ColorSequence.new(keypoints)
end
local function railThumb(parent)
local thumb = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0, 0.5),
Size = UDim2.fromOffset(6, 18),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 5,
}, parent)
Corner(thumb, 3)
New("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.5 }, thumb)
return thumb
end
local function trackPointer(region, onMove)
region.InputBegan:Connect(function(input)
if not isPointer(input) then return end
local function report(position)
local topLeft, size = region.AbsolutePosition, region.AbsoluteSize
onMove(
math.clamp((position.X - topLeft.X) / math.max(1, size.X), 0, 1),
math.clamp((position.Y - topLeft.Y) / math.max(1, size.Y), 0, 1)
)
end
report(input.Position)
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if isMove(changed) then report(changed.Position) end
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End then return end
moveConnection:Disconnect()
endConnection:Disconnect()
end)
end)
end
Elements.ColorPicker = function(container, accessories, parent, idx, info)
info = info or {}
local W = container.W
local ColorPicker = container:Control({
Type = "ColorPicker",
Value = info.Default or Color3.new(1, 1, 1),
Transparency = info.Transparency,
Title = info.Title or (parent and parent.Text) or tostring(idx),
Callback = info.Callback,
Changed = nil,
})
local hue, saturation, brightness = ColorPicker.Value:ToHSV()
local orbButton, orb, openPanel -- the orb is built with its tab
container:Mount(function()
orbButton = New("TextButton", {
Name = "ColorOrb",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Size = UDim2.fromOffset(22, 22),
LayoutOrder = 600,
ZIndex = 4,
}, accessories())
orb = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(18, 18),
BackgroundColor3 = ColorPicker.Value,
BorderSizePixel = 0,
ZIndex = 4,
}, orbButton)
Corner(orb, 6)
Themed(New("UIStroke", { Thickness = 1.5, Transparency = 0.35 }, orb), { Color = "Rim" })
New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(214, 214, 222)) }, orb)
local orbScale = New("UIScale", { Scale = 1 }, orb)
orbButton.MouseEnter:Connect(function() Tween(orbScale, Motion.Pop, { Scale = 1.12 }) end)
orbButton.MouseLeave:Connect(function() Tween(orbScale, Motion.Pop, { Scale = 1 }) end)
orb.BackgroundTransparency = ColorPicker.Transparency or 0
orbButton.MouseButton1Click:Connect(function() openPanel() end)
end)
local panelRefs -- live widgets while the panel is open
local function render()
if not orb then return end
orb.BackgroundColor3 = ColorPicker.Value
orb.BackgroundTransparency = ColorPicker.Transparency or 0
if not panelRefs then return end
panelRefs.Field.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
panelRefs.Cursor.Position = UDim2.fromScale(saturation, 1 - brightness)
panelRefs.HueThumb.Position = UDim2.fromScale(hue, 0.5)
panelRefs.Preview.BackgroundColor3 = ColorPicker.Value
if panelRefs.AlphaThumb then
panelRefs.AlphaThumb.Position = UDim2.fromScale(ColorPicker.Transparency or 0, 0.5)
panelRefs.AlphaGradient.Color = ColorSequence.new(ColorPicker.Value)
end
if not panelRefs.Hex:IsFocused() then
panelRefs.Hex.Text = "#" .. ColorPicker.Value:ToHex():upper()
end
end
local function commit()
ColorPicker.Value = Color3.fromHSV(hue, saturation, brightness)
render()
Library:SafeCallback(ColorPicker.Callback, ColorPicker.Value)
Library:SafeCallback(ColorPicker.Changed, ColorPicker.Value)
end
function openPanel()
container.Host:Build()
local hasAlpha = ColorPicker.Transparency ~= nil
local height = 12 + 18 + 8 + PICKER_FIELD_HEIGHT + 12 + 12 + (hasAlpha and 22 or 0) + 12 + 30 + 12
local panel = New("Frame", { Name = "ColorPanel", Size = UDim2.fromOffset(PICKER_WIDTH, 0), ClipsDescendants = true }, nil)
PopupMaterial(panel, 12, 30)
W:PlacePopup(panel, orbButton, 8, height)
Themed(Text(panel, {
Text = ColorPicker.Title,
TextSize = 12,
Position = UDim2.fromOffset(12, 12),
Size = UDim2.new(1, -42, 0, 18),
ZIndex = 2,
}), { TextColor3 = "TextPrimary" })
PopupClose(panel, W)
local y = 38
local field = New("Frame", {
Position = UDim2.fromOffset(12, y),
Size = UDim2.fromOffset(PICKER_INNER, PICKER_FIELD_HEIGHT),
BorderSizePixel = 0,
ZIndex = 2,
}, panel)
Corner(field, 8)
local whiteWash = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 3 }, field)
Corner(whiteWash, 8)
New("UIGradient", { Transparency = NumberSequence.new(0, 1) }, whiteWash)
local blackWash = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 4 }, field)
Corner(blackWash, 8)
New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, blackWash)
local cursor = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(14, 14),
BackgroundTransparency = 1,
ZIndex = 6,
}, field)
Corner(cursor, 7)
New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, cursor)
local cursorShade = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, 4, 1, 4),
BackgroundTransparency = 1,
ZIndex = 5,
}, cursor)
Corner(cursorShade, 9)
New("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.6 }, cursorShade)
y += PICKER_FIELD_HEIGHT + 12
local hueRail = New("Frame", {
Position = UDim2.fromOffset(12, y),
Size = UDim2.fromOffset(PICKER_INNER, 12),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 2,
}, panel)
Corner(hueRail, 6)
New("UIGradient", { Color = hueSequence() }, hueRail)
local hueThumb = railThumb(hueRail)
y += 12 + 10
local alphaThumb, alphaGradient
if hasAlpha then
local alphaRail = New("Frame", {
Position = UDim2.fromOffset(12, y),
Size = UDim2.fromOffset(PICKER_INNER, 12),
ZIndex = 2,
}, panel)
FieldMaterial(alphaRail, 6)
local alphaFill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 3 }, alphaRail)
Corner(alphaFill, 6)
alphaGradient = New("UIGradient", { Color = ColorSequence.new(ColorPicker.Value), Transparency = NumberSequence.new(0, 1) }, alphaFill)
alphaThumb = railThumb(alphaRail)
trackPointer(alphaRail, function(x)
ColorPicker.Transparency = x
commit()
end)
y += 12 + 10
end
y += 2
local preview = New("Frame", {
Position = UDim2.fromOffset(12, y + 2),
Size = UDim2.fromOffset(26, 26),
BackgroundColor3 = ColorPicker.Value,
BorderSizePixel = 0,
ZIndex = 2,
}, panel)
Corner(preview, 13)
Themed(New("UIStroke", { Thickness = 1, Transparency = 0.4 }, preview), { Color = "Rim" })
local hexWell = New("Frame", {
Position = UDim2.fromOffset(46, y),
Size = UDim2.fromOffset(PICKER_INNER - 34, 30),
ZIndex = 2,
}, panel)
FieldMaterial(hexWell, 8)
local hex = Themed(New("TextBox", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(10, 0),
Size = UDim2.new(1, -20, 1, 0),
FontFace = FONT_MONO,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
ClearTextOnFocus = false,
ZIndex = 3,
}, hexWell), { TextColor3 = "TextPrimary" })
hex.FocusLost:Connect(function()
local ok, color = pcall(Color3.fromHex, (hex.Text:gsub("#", "")))
if ok and color then
hue, saturation, brightness = color:ToHSV()
commit()
else
render()
end
end)
panelRefs = {
Field = field, Cursor = cursor, HueThumb = hueThumb, Preview = preview,
AlphaThumb = alphaThumb, AlphaGradient = alphaGradient, Hex = hex,
}
trackPointer(field, function(x, fraction)
saturation, brightness = x, 1 - fraction
commit()
end)
trackPointer(hueRail, function(x)
hue = x
commit()
end)
render()
W:OpenPopup(panel, function()
panelRefs = nil
Tween(panel, Motion.FadeOut, { Size = UDim2.fromOffset(PICKER_WIDTH, 0) })
task.delay(Motion.FadeOut.Time, function() panel:Destroy() end)
end)
Tween(panel, Motion.Reveal, { Size = UDim2.fromOffset(PICKER_WIDTH, height) })
end
ColorPicker.Open = openPanel
function ColorPicker:SetValueRGB(color, transparency)
hue, saturation, brightness = color:ToHSV()
if transparency ~= nil then ColorPicker.Transparency = transparency end
commit()
end
function ColorPicker:SetValue(hsv, transparency)
hue, saturation, brightness = hsv[1], hsv[2], hsv[3]
if transparency ~= nil then ColorPicker.Transparency = transparency end
commit()
end
function ColorPicker:OnChanged(callback)
ColorPicker.Changed = callback
end
if idx then Library.Options[idx] = ColorPicker end
return ColorPicker
end
end

-- ===== 17_notify.lua =====
local notifyStack, notifyGui, toastsShown, toastsWaiting
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local NOTIFY_WIDTH = TIMER_CELLS * TIMER_CELL + 26
local NOTIFY_MAX = 4
local NOTIFY_LEAST = 1.2 -- seconds a toast keeps the screen even while others wait
local NOTIFY_KINDS = { -- what `Type` picks: an icon and the color of icon and timer
success = { "check", "Accent" },
warning = { "triangle-alert", "Warning" },
error = { "circle-x", "Danger" },
info = { "info", "Accent" },
}
toastsShown, toastsWaiting = {}, {}
local function getNotifyStack()
if notifyStack and notifyStack.Parent then return notifyStack end
local gui = Library.ScreenGui
if not gui then
if notifyGui and notifyGui.Parent then
gui = notifyGui
else
gui = New("ScreenGui", { Name = "FishyUINotifications", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1001 }, nil)
mountGui(gui)
notifyGui = gui
end
end
notifyStack = New("Frame", { Name = "Notifications", BackgroundTransparency = 1, ZIndex = 300 }, gui)
New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, notifyStack)
return notifyStack
end
local function inHeader()
local W = Library.IsMobile and Library.Window and Library.Window._W
return W and W.Shape == "side" and W.Holder.Visible and not W.Customizing and W or nil
end
local function roomFor()
local W = Library.IsMobile and Library.Window and Library.Window._W
if inHeader() then return 1 end
return W and W.Shape == "up" and W.Holder.Visible and 2 or NOTIFY_MAX
end
local function placeStack(stack)
local menu = inHeader()
if menu then
local corner = menu.Holder.AbsolutePosition - Library.ScreenGui.AbsolutePosition
stack.AnchorPoint, stack.Size = Vector2.new(1, 0), UDim2.new(0, NOTIFY_WIDTH, 1, -8)
stack.Position = UDim2.fromOffset(corner.X + menu.Holder.AbsoluteSize.X - L.HeaderReserve * menu.Scale.Scale - 4, corner.Y + 5)
stack.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
return 0.5, true
end
local side = if Library.NotifySide == "Left" then 0 else 1
local low = not Library.IsMobile
if not low then side = 0.5 end
local W = Library.Window and Library.Window._W
local margin = if low and W and W.PillBeside(side == 0 and SIDE_LEFT or SIDE_RIGHT, 330) then 60 else 16
stack.AnchorPoint = Vector2.new(side, low and 1 or 0)
stack.Size = UDim2.new(0, NOTIFY_WIDTH, 1, low and -32 or -(GuiService:GetGuiInset().Y + 20))
stack.Position = UDim2.new(side, margin * (1 - 2 * side), low and 1 or 0, low and -16 or GuiService:GetGuiInset().Y + 4)
stack.UIListLayout.VerticalAlignment = low and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
return side
end
local function makeRoom()
local pick = toastsShown[1]
for _, toast in ipairs(toastsShown) do
if toast._lifetime <= 60 then pick = toast break end
end
if pick and pick._hurry then pick._hurry() end
end
local notifyOrder = 0
local function showToast(self, info, lifetime, notification)
local stack = getNotifyStack()
local side, slim = placeStack(stack)
local away = side == 0.5 and UDim2.fromOffset(0, -160) or UDim2.fromOffset((side * 2 - 1) * (NOTIFY_WIDTH + 40), 0)
local kind = NOTIFY_KINDS[tostring(info.Type):lower()]
local color = if kind and kind[2] ~= "Accent" then Glass[kind[2]] else solidAccent()
local hasTitle, hasText = info.Title and info.Title ~= "", info.Description and info.Description ~= ""
notifyOrder += 1
local slot = New("Frame", {
Name = "Toast",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
LayoutOrder = notifyOrder,
}, stack)
local toast = New("TextButton", {
Text = "",
AutoButtonColor = false,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
Position = away,
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 2,
}, slot)
Corner(toast, 14)
New("UIGradient", { Rotation = 90, Color = solidGlass() }, toast)
New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Glass.Rim, Transparency = solidRim(), Thickness = 1 }, toast)
GlassEdge(toast, 14, 0.8, 3)
local icon = Symbol(toast, info.Icon, nil, 19, 5) or Symbol(toast, kind and kind[1], not kind and tostring(hasTitle and info.Title or info.Description) or nil, 19, 5)
or Symbol(toast, "bell", nil, 19, 5)
if icon then
local plate = New("Frame", {
Name = "Plate", Position = UDim2.fromOffset(slim and 8 or 13, slim and 6 or 13), Size = UDim2.fromOffset(slim and 28 or 36, slim and 28 or 36), BackgroundColor3 = color, BackgroundTransparency = 0.82,
BorderSizePixel = 0, ZIndex = 4,
}, toast)
Corner(plate, slim and 8 or 10)
icon.Position, icon.ImageColor3, icon.Parent = UDim2.fromScale(0.5, 0.5), color, plate
end
local body = New("Frame", {
Name = "Body",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
ZIndex = 3,
}, toast)
New("UIPadding", {
PaddingTop = UDim.new(0, if slim then (hasTitle and 4 or 12) elseif hasTitle then 13 else 22),
PaddingBottom = UDim.new(0, if slim then (hasTitle and 11 or 18) elseif hasTitle then 22 else 32),
PaddingLeft = UDim.new(0, if not icon then 14 elseif slim then 46 else 60),
PaddingRight = UDim.new(0, 14),
}, body)
New("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }, body)
if hasTitle then
Text(body, {
Text = info.Title,
TextSize = slim and 13 or 14,
TextColor3 = Glass.TextPrimary,
Size = UDim2.new(1, 0, 0, if hasText then (slim and 16 or 18) elseif slim then 32 else 36),
LayoutOrder = 1,
ZIndex = 3,
})
end
if hasText then
Text(body, {
Text = info.Description,
FontFace = FONT_MEDIUM,
TextSize = slim and 12 or 13,
RichText = true,
TextColor3 = Glass.TextSecondary,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Top,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 2,
ZIndex = 3,
})
end
local fuse, light = PixelTimer(toast, color, 4)
fuse.AnchorPoint, fuse.Position = Vector2.new(0, 1), UDim2.new(0, 13, 1, slim and -4 or -9)
local closed = false
local born, held = os.clock(), false
local left, pace, tick = TIMER_CELLS, math.clamp(lifetime / TIMER_CELLS, 0, 86400), nil -- pixels still lit, seconds each lasts
notification._lifetime = lifetime
table.insert(toastsShown, notification)
function notification:Destroy()
if closed then return end
closed = true
local place = table.find(toastsShown, notification)
if place then table.remove(toastsShown, place) end
if tick then pcall(task.cancel, tick) end
Tween(toast, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Position = away })
task.delay(0.22, function()
Tween(slot, Motion.Reveal, { Size = UDim2.new(1, 0, 0, 0) })
local following = table.remove(toastsWaiting, 1)
if following then following() end
if #toastsWaiting > 0 then makeRoom() end
task.delay(Motion.Reveal.Time, function() slot:Destroy() end)
end)
end
task.defer(function()
if closed then return end
local height = toast.AbsoluteSize.Y
Tween(slot, Motion.Reveal, { Size = UDim2.new(1, 0, 0, height) })
Tween(toast, Motion.Drop, { Position = UDim2.fromOffset(0, 0) })
local function burn()
tick = task.delay(pace, function()
left -= 1
light(math.max(0, left))
if left <= 0 then
tick = nil
notification:Destroy()
else
burn()
end
end)
end
if not held then burn() end
toast.MouseEnter:Connect(function()
held = true
if tick then pcall(task.cancel, tick) end
end)
toast.MouseLeave:Connect(function()
if held and not closed then burn() end
held = false
end)
notification._hurry = function()
if closed or held then return end
if tick then pcall(task.cancel, tick) end
pace = math.min(pace, math.max(0.05, NOTIFY_LEAST - (os.clock() - born)) / left)
burn()
end
if #toastsWaiting > 0 then makeRoom() end
end)
toast.MouseButton1Click:Connect(function() notification:Destroy() end)
end
function Library:Notify(info, duration)
if typeof(info) ~= "table" then
info = { Title = "", Description = tostring(info), Time = duration }
end
local lifetime = tonumber(info.Time or duration) or 4
self:Log(info.Title ~= nil and info.Title ~= "" and info.Title or info.Description)
local notification = {}
if #toastsShown < roomFor() and #toastsWaiting == 0 then
showToast(self, info, lifetime, notification)
return notification
end
local function show() showToast(self, info, lifetime, notification) end
table.insert(toastsWaiting, show)
function notification:Destroy()
local place = table.find(toastsWaiting, show)
if place then table.remove(toastsWaiting, place) end
end
makeRoom()
return notification
end
function Library:SetNotifySide(side)
self.NotifySide = side
if notifyStack then
notifyStack:Destroy()
notifyStack = nil
table.clear(toastsShown)
table.clear(toastsWaiting)
end
end
end

-- ===== 19_customize.lua =====
local CUSTOMIZE_WIDTH, CUSTOMIZE_GAP, CUSTOMIZE_PAD = 420, 16, 14
local FIELD_COLUMNS = 24
local CELL_FILE = THEME_FILE_FOLDER .. "/cell1.png"
local CELL_PNG = "iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local BuildCustomize, ColorField
do
local cellImage
local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new()
local function gesture(region, onStart, onMove, onEnd)
region.InputBegan:Connect(function(input)
if not isPointer(input) then return end
local function at(position)
local topLeft, size = region.AbsolutePosition, region.AbsoluteSize
return math.clamp((position.X - topLeft.X) / math.max(1, size.X), 0, 1),
math.clamp((position.Y - topLeft.Y) / math.max(1, size.Y), 0, 1)
end
if onStart(at(input.Position)) == false then return end
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if isMove(changed) then onMove(at(changed.Position)) end
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End then return end
moveConnection:Disconnect()
endConnection:Disconnect()
onEnd()
end)
end)
end
local TINT, SHADE, GREY_FROM = 0.88, 0.85, (FIELD_COLUMNS - 1) / FIELD_COLUMNS
local function fieldColor(x, y)
if x >= GREY_FROM then return Color3.new(1 - y, 1 - y, 1 - y) end
local hue = math.clamp(x / GREY_FROM, 0, 0.9999)
if y < 0.5 then return Color3.fromHSV(hue, 1 - TINT * (1 - 2 * y), 1) end
return Color3.fromHSV(hue, 1, 1 - SHADE * (2 * y - 1))
end
local function fieldPlace(color)
local hue, sat, value = color:ToHSV()
if sat < 0.06 then return GREY_FROM + 0.5 / FIELD_COLUMNS, 1 - value end
local y = if value > 0.97 then (1 - (1 - sat) / TINT) / 2 else 0.5 + (1 - value) / SHADE / 2
return hue * GREY_FROM, math.clamp(y, 0, 1)
end
function ColorField(parent, x, y, width, rows, zIndex, onStart, onMove, onEnd)
local cell = width / FIELD_COLUMNS
local field = New("Frame", {
Name = "ColorField",
Position = UDim2.fromOffset(x, y),
Size = UDim2.fromOffset(width, math.floor(cell * rows + 0.5)),
BackgroundColor3 = WHITE,
BorderSizePixel = 0,
ZIndex = zIndex,
}, parent)
New("UIGradient", { Color = hueSequence() }, field)
local function layer(name, color, position, size, z, transparency, rotation)
local frame = New("Frame", {
Name = name, BackgroundColor3 = color, Position = position, Size = size, BorderSizePixel = 0, ZIndex = z,
}, field)
New("UIGradient", { Rotation = 90, Transparency = transparency, Color = rotation }, frame)
return frame
end
layer("Tint", WHITE, UDim2.new(), UDim2.fromScale(1, 0.5), zIndex + 1, NumberSequence.new(1 - TINT, 1), PLAIN)
layer("Shade", BLACK, UDim2.fromScale(0, 0.5), UDim2.fromScale(1, 0.5), zIndex + 1, NumberSequence.new(1, 1 - SHADE), PLAIN)
layer("Greys", WHITE, UDim2.fromScale(GREY_FROM, 0), UDim2.fromScale(1 - GREY_FROM, 1), zIndex + 2, NumberSequence.new(0), ColorSequence.new(WHITE, BLACK))
if cellImage == nil then cellImage = carriedPicture(CELL_FILE, CELL_PNG) end
if cellImage then
Themed(New("ImageLabel", {
Name = "Cells",
BackgroundTransparency = 1,
Image = cellImage,
ScaleType = Enum.ScaleType.Tile,
TileSize = UDim2.fromScale(1 / FIELD_COLUMNS, 1 / rows),
Size = UDim2.fromScale(1, 1),
ZIndex = zIndex + 3,
}, field), { ImageColor3 = function() return Glass.PaneMid:Lerp(Glass.Deep, 0.72) end })
end
field.Active = true
gesture(field, function(fx, fy) return onStart(fieldColor(fx, fy), fx, fy) end, function(fx, fy) onMove(fieldColor(fx, fy), fx, fy) end, onEnd)
return field
end
local PART_OF = {
Switch = "Toggles", Checkbox = "Toggles", Tube = "Sliders", Field = "Fields", Segments = "Fields", Keycap = "Fields",
SidePlate = "Sidebar", Indicator = "Tabs", Lens = "Tabs", LightLeak = "Accent", Bead = "Accent", Icon = "Icons",
Title = "Titles", Label = "Text", Value = "Titles", Brand = "Small", Footer = "Small", Button = "Buttons",
Knob = "Knobs",
}
local function partOf(inst)
local name = inst.Name
if name == "Button" and inst.Parent.Name ~= "Buttons" then return nil end
if name == "Knob" and inst.Parent.Name ~= "Switch" and inst.Parent.Name ~= "Tube" then return nil end
if name:sub(1, 9) == "Groupbox_" or name == "Tabbox" then return "Cards" end
return PART_OF[name]
end
local function visitParts(root, visit)
for _, child in ipairs(root:GetChildren()) do
if child:IsA("GuiObject") and child.Visible then
local part = partOf(child)
if part then visit(child, part) end
visitParts(child, visit)
end
end
end
local function holds(inst, point)
local topLeft, size = inst.AbsolutePosition, inst.AbsoluteSize
return point.X >= topLeft.X and point.Y >= topLeft.Y and point.X <= topLeft.X + size.X and point.Y <= topLeft.Y + size.Y
end
local function shownArea(inst, root)
local topLeft, size = inst.AbsolutePosition, inst.AbsoluteSize
local left, top, right, bottom = topLeft.X, topLeft.Y, topLeft.X + size.X, topLeft.Y + size.Y
local parent = inst.Parent
while parent do
if parent.ClipsDescendants then
local from, extent = parent.AbsolutePosition, parent.AbsoluteSize
left, top = math.max(left, from.X), math.max(top, from.Y)
right, bottom = math.min(right, from.X + extent.X), math.min(bottom, from.Y + extent.Y)
end
if parent == root then break end
parent = parent.Parent
end
return left, top, right, bottom
end
local function restingStops(part)
local function one(color) return { { color = color, position = 0 } } end
local function two(a, b) return { { color = a, position = 0 }, { color = b, position = 1 } } end
if part == "Window" then
local points = windowGradientColor().Keypoints
return two(points[1].Value, points[#points].Value)
elseif part == "Popups" then
return two(Glass.PaneTop, Glass.PaneBottom)
elseif part == "Accent" or part == "Toggles" or part == "Sliders" then
local points = accentSequence().Keypoints
return two(points[1].Value, points[#points].Value)
end
return one(Glass[({
Sidebar = "Deep", Cards = "Deep", Buttons = "LensTint", Fields = "Field", Tabs = "LensTint", Titles = "TextPrimary",
Text = "TextSecondary", Small = "TextMuted", Icons = "Glyph", Knobs = "Knob", Borders = "Rim", Edge = "EdgeMid", Shadow = "Shadow",
})[part]])
end
local DIRECTIONS = { [0] = "Right", [45] = "Down right", [90] = "Down", [135] = "Down left", [180] = "Left", [225] = "Up left", [270] = "Up", [315] = "Up right" }
local PAGES = {
{ Name = "Paint", Icon = "palette" }, { Name = "Glass", Icon = "sparkles" }, { Name = "Shape", Icon = "hexagon" },
{ Name = "Fonts" }, { Name = "Looks", Icon = "user" },
}
local function accentText()
local under, color = Glass.PaneMid:Lerp(Glass.Deep, Glass.CardFill), Glass.Accent
for _ = 1, 20 do
if Looks.Contrast(color, under) >= 4 then break end
color = color:Lerp(Glass.TextPrimary, 0.12)
end
return color
end
function Looks.Hairline(sample)
return Themed(New("UIStroke", { Transparency = 0.72, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, sample), { Color = "Glyph" })
end
function Looks.RingColor(color) return Looks.Luminance(color) > 0.8 and Color3.fromRGB(52, 52, 60) or WHITE end
local function icon(parent, name, size, zIndex, tone)
local spot = sheetIcon(name, "")
if not spot then return nil end
return Themed(New("ImageLabel", {
Name = "Glyph",
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
Image = sheet(),
ImageRectOffset = spot,
ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL),
Size = UDim2.fromOffset(size, size),
ZIndex = zIndex,
}, parent), { ImageColor3 = tone })
end
function BuildCustomize(W)
local ScreenGui, Holder, Scale, Window = W.ScreenGui, W.Holder, W.Scale, W.Window
local lastPage, lastPart = 1, "Window"
function W.OpenCustomize(page, part)
if W.Customizing then
if page then W.Customizing.Show(page, part) end
return
end
if not Holder.Visible or Library.Unloaded then return end
W:ClosePopup()
W:HideTooltip()
local home = W.CustomizeHome or Holder.Position
W.CustomizeHome = home
local undo = {}
local pageFrame, pageRender, current, step, saveToken, editing
local ringTarget
local closed = false
local connections = {}
local place, show -- below
local function repaint()
local tokens, painted = Looks.Resolve(Looks.Current)
Looks.Painted = painted
for key, value in pairs(tokens) do Glass[key] = value end
applyTheme(true)
if pageRender then pageRender() end
end
local function queueRepaint()
if step then return end
step = RunService.Heartbeat:Connect(function()
step:Disconnect()
step = nil
if not closed then repaint() end
end)
end
local function remember(edit)
if edit and edit == editing and saveToken then return end
editing = edit
table.insert(undo, Looks.Copy(Looks.Current))
if #undo > 40 then table.remove(undo, 1) end
end
local function settle()
if step then
step:Disconnect()
step = nil
end
if applyFonts() then Shape.Apply() end
repaint()
local before = undo[#undo]
if before and Looks.Encode(before) == Looks.Encode(Looks.Current) then
table.remove(undo)
editing = nil
return
end
Looks.Current.mine, Looks.Current.name = true, nil
Library.Theme = Looks.DEFAULT_NAME
syncScheme()
Library:UpdateKeybindFrame()
saveToken = {}
local token = saveToken
task.delay(0.5, function()
if saveToken ~= token then return end
saveToken = nil
Looks.Save()
end)
end
local function wear(look)
editing = nil
Library:_showLook(look, 0.3)
if pageRender then pageRender(true) end
Looks.Save()
end
local Pane = New("Frame", {
Name = "Customize",
AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundTransparency = 1,
ZIndex = 1,
}, ScreenGui)
local PaneScale = New("UIScale", { Scale = 1 }, Pane)
GlassShadow(Pane, 22, "ShadowTransparency", 0)
local Body = New("Frame", { Name = "Body", Size = UDim2.fromScale(1, 1), Active = true, ClipsDescendants = true, ZIndex = 1 }, Pane)
local material = PaneMaterial(Body, Library.CornerRadius, 50, true)
local Sheen = New("Frame", {
Name = "Sheen", Size = UDim2.new(1, 0, 0.55, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2,
}, Body)
local sheenCorner = Corner(Sheen, Library.CornerRadius)
Themed(New("UIGradient", { Rotation = 90 }, Sheen), { Transparency = sheenTransparency })
local context = setmetatable({ Scale = PaneScale, Holder = Pane, PinControl = false }, { __index = W })
function context:ShowTooltip() end
function context:HideTooltip() end
local function words(parent, text, size, x, y, width, tone, options)
options = options or {}
return Themed(Text(parent, {
Text = text, TextSize = size, FontFace = options.Bold and FONT_BOLD or FONT_MEDIUM,
TextXAlignment = options.Align or Enum.TextXAlignment.Left,
Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, options.Height or 18), ZIndex = options.Z or 8,
}, true), { TextColor3 = tone })
end
local function link(parent, text, size, x, y, width, tone, onClick, options)
options = options or {}
local role = options.Medium and "Medium" or "Bold"
local button = Themed(New("TextButton", {
Name = "Link", Text = text, TextSize = size, AutoButtonColor = false, BackgroundTransparency = 1,
TextXAlignment = options.Align or Enum.TextXAlignment.Left, TextTransparency = 0.08,
Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, options.Height or 28), ZIndex = 9,
}, parent), { TextColor3 = tone, FontFace = function() return Fonts[role] end })
button.MouseEnter:Connect(function() Tween(button, Motion.Hover, { TextTransparency = 0 }) end)
button.MouseLeave:Connect(function() Tween(button, Motion.Hover, { TextTransparency = 0.08 }) end)
button.MouseButton1Click:Connect(function()
playSound("Press")
onClick()
end)
return button
end
local function card(parent, y, height)
local frame = New("Frame", {
Name = "Card", Position = UDim2.fromOffset(CUSTOMIZE_PAD, y), Size = UDim2.new(1, -CUSTOMIZE_PAD * 2, 0, height), ZIndex = 3,
}, parent)
CardMaterial(frame, L.CardRadius)
return frame
end
local function cardTitle(frame, text, x, y)
x, y = x or 14, y or 12
local bead = Themed(New("Frame", {
Name = "Mark", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(x, y + 11), Size = UDim2.fromOffset(4, 13), BorderSizePixel = 0, ZIndex = 8,
}, frame), { BackgroundColor3 = "Accent" })
Corner(bead, 2)
return words(frame, text, 15, x + 12, y, 150, "TextPrimary", { Bold = true, Height = 22 })
end
local Head = New("Frame", { Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), ZIndex = 5 }, Body)
local Foot = New("Frame", { Name = "Foot", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 56), ZIndex = 5 }, Body)
local box -- what `place` settled on: { kind, width, height, header, tabs }
local Cover = New("TextButton", {
Name = "PaintCover", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 4,
}, W.Overlay)
local Ring = New("Frame", { Name = "PaintRing", BackgroundTransparency = 1, Visible = false, ZIndex = 6 }, W.Overlay)
local ringCorner = Corner(Ring, 12)
Themed(New("UIStroke", { Thickness = 2 }, Ring), { Color = "TextPrimary" })
local function moveRing(target)
ringTarget = target
if not target or current ~= 1 then
Ring.Visible = false
return
end
local whole = target == Holder
local room, topLeft, size = 4, Vector2.zero, Holder.AbsoluteSize / Scale.Scale
if not whole then
local left, top, right, bottom = shownArea(target, W.Main)
if right <= left or bottom <= top then
Ring.Visible = false
return
end
room = math.min(right - left, bottom - top) > 60 * Scale.Scale and 2 or 5
topLeft, size = W:ToLocal(Vector2.new(left, top)), Vector2.new(right - left, bottom - top) / Scale.Scale
end
local goal = {
Position = UDim2.fromOffset(topLeft.X - room, topLeft.Y - room),
Size = UDim2.fromOffset(size.X + room * 2, size.Y + room * 2),
}
local own = target:FindFirstChildOfClass("UICorner")
ringCorner.CornerRadius = UDim.new(0, (whole and Library.CornerRadius or own and own.CornerRadius.Offset or 6) + room)
if Ring.Visible then
Tween(Ring, Motion.Reflow, goal)
else
Ring.Position, Ring.Size, Ring.Visible = goal.Position, goal.Size, true
end
end
local function findTarget(part)
if part == "Window" or part == "Edge" or part == "Shadow" or part == "Borders" then return Holder end
local best, bestArea
visitParts(W.Main, function(inst, of)
if of ~= part or math.min(inst.AbsoluteSize.X, inst.AbsoluteSize.Y) < 3 * Scale.Scale then return end
local left, top, right, bottom = shownArea(inst, W.Main)
local area = math.max(0, right - left) * math.max(0, bottom - top)
if area > 0 and (not best or area > bestArea) then best, bestArea = inst, area end
end)
return best
end
local build = {}
local function scrollSafe(region, onStart, onMove, onEnd)
local page
gesture(region, function(x, y)
page = pageFrame
page.ScrollingEnabled = false
return onStart(x, y)
end, onMove, function()
page.ScrollingEnabled = true
onEnd()
end)
end
build[1] = function(frame, height)
local width = box.width - CUSTOMIZE_PAD * 2
local inner = width - 28
local small = height < 330
local swatch = small and 34 or 42
local stripHeight = swatch + (small and 30 or 38)
local cell = inner / FIELD_COLUMNS
local fieldY, rampGap, tileSize = small and 38 or 46, small and 8 or 12, small and 28 or 36
local fixed = fieldY + rampGap + tileSize + (small and 30 or 36)
local rows = math.clamp(math.floor((height - stripHeight - 8 - fixed) / cell), 4, 14)
local editor = card(frame, 0, math.floor(fixed + rows * cell + 0.5))
editor.Active = true
local title = cardTitle(editor, "")
local kept = {} -- a part's other colours, while it is switched to solid
local selected = 1
local part = Looks.PartNamed[lastPart]
local put = PropertyCache() -- while a colour is dragged this runs every frame, and little of it moves
local function stopsOf() -- the stops on show; reading them changes nothing
local paint = Looks.Current.paint[part.Key]
return paint and paint.stops or restingStops(part.Key), paint
end
local function own() -- the stops to edit; a part becomes painted the moment it is edited
local stops, paint = stopsOf()
if not paint then
paint = { stops = stops, angle = part.Key == "Window" and 90 or (part.Key == "Accent" or part.Key == "Toggles" or part.Key == "Sliders") and 0 or 90 }
Looks.Current.paint[part.Key] = paint
end
return paint.stops, paint
end
local gradientLink, solidLink
local modeLine = Themed(New("Frame", { Name = "Mode", Size = UDim2.fromOffset(0, 2), BorderSizePixel = 0, ZIndex = 8 }, editor), { BackgroundColor3 = "Accent" })
local function setGradient(on)
local count = #stopsOf()
if on == (count > 1) then return end
remember()
local _, paint = own()
if on then
local first = paint.stops[1].color
local hue, sat, value = first:ToHSV()
paint.stops = kept[part.Key] or {
{ color = first, position = 0 },
{ color = sat < 0.06 and first:Lerp(value > 0.5 and BLACK or WHITE, 0.4) or Color3.fromHSV((hue + 0.11) % 1, sat, value), position = 1 },
}
paint.stops[1].color = first
else
kept[part.Key] = paint.stops
paint.stops = { { color = paint.stops[selected].color, position = 0 } }
end
selected = 1
settle()
end
gradientLink = link(editor, "Gradient", 13, inner - 60, 8, 74, "TextPrimary", function() setGradient(true) end, { Align = Enum.TextXAlignment.Right })
solidLink = link(editor, "Solid", 13, inner - 112, 8, 44, "TextMuted", function() setGradient(false) end, { Align = Enum.TextXAlignment.Right })
local field
local knobs, chips = {}, {}
local dragged -- where the finger is; a colour alone doesn't always say
local function paintSelected(color, x, y)
local stops = own()
stops[selected].color = color
dragged = { x, y }
queueRepaint()
end
field = ColorField(editor, 14, fieldY, inner, rows, 4, function(color, x, y)
remember()
local size = field.AbsoluteSize
for i, knob in ipairs(knobs) do
local dx, dy = (knob.Position.X.Scale - x) * size.X, (knob.Position.Y.Scale - y) * size.Y
if i ~= selected and dx * dx + dy * dy < (13 * PaneScale.Scale) ^ 2 then
selected = i
pageRender()
return
end
end
playSound("Press")
paintSelected(color, x, y)
end, paintSelected, function()
dragged = nil
settle()
end)
local rampY = fieldY + math.floor(rows * cell + 0.5) + rampGap
local ramp = New("Frame", {
Name = "Ramp", Position = UDim2.fromOffset(14, rampY + (tileSize - 26) / 2), Size = UDim2.fromOffset(inner - tileSize - 14, 26),
BackgroundColor3 = WHITE, BorderSizePixel = 0, Active = true, ZIndex = 4,
}, editor)
Corner(ramp, 9)
local rampGradient = New("UIGradient", {}, ramp)
Looks.Hairline(ramp)
local tile = New("TextButton", {
Name = "Direction", Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(14 + inner - tileSize, rampY),
Size = UDim2.fromOffset(tileSize, tileSize), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 4,
}, editor)
Corner(tile, 11)
local tileGradient = New("UIGradient", {}, tile)
Looks.Hairline(tile)
local arrow = New("Frame", {
Name = "Arrow", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(18, 18), ZIndex = 5,
}, tile)
local arrowParts = {}
for i, spot in ipairs({ { 9, 9, 16, 0 }, { 13.6, 6.2, 8, 45 }, { 13.6, 11.8, 8, -45 } }) do
arrowParts[i] = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(spot[1] / 18, 0, spot[2] / 18, 0), Size = UDim2.fromOffset(spot[3], 2),
Rotation = spot[4], BorderSizePixel = 0, ZIndex = 6,
}, arrow)
end
tile.MouseButton1Click:Connect(function()
remember()
local _, paint = own()
paint.angle = (math.floor(paint.angle / 45 + 0.5) * 45 + 45) % 360
playSound("Tick")
settle()
end)
gesture(ramp, function(x)
local stops = stopsOf()
if #stops < 2 then return false end
local nearest, distance = 1, math.huge
for i, stop in ipairs(stops) do
if math.abs(stop.position - x) < distance then nearest, distance = i, math.abs(stop.position - x) end
end
remember()
selected = nearest
pageRender()
end, function(x)
local stops = own()
local mine = stops[selected]
if math.abs(mine.position - x) < 0.012 then return end
mine.position = math.clamp(x, 0, 1)
table.sort(stops, function(a, b) return a.position < b.position end)
selected = table.find(stops, mine)
queueRepaint()
end, settle)
local hexBox, addLink, flipLink, removeLink, resetLink, directionLabel
local y = rampY + tileSize + (small and 1 or 4)
hexBox = Themed(New("TextBox", {
Name = "Hex", BackgroundTransparency = 1, ClearTextOnFocus = false, Text = "", TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
Position = UDim2.fromOffset(14, y), Size = UDim2.fromOffset(74, 26), ZIndex = 9,
}, editor), { TextColor3 = "TextPrimary", FontFace = function() return Fonts.Bold end })
hexBox.FocusLost:Connect(function()
if closed or not hexBox.Parent or current ~= 1 then return end
local hex = hexBox.Text:gsub("[#%s]", "")
if #hex == 3 then hex = hex:gsub("%x", "%0%0") end
if #hex == 6 and not hex:find("%X") then
remember()
own()[selected].color = Color3.fromHex(hex)
settle()
end
pageRender()
end)
addLink = link(editor, "Add", 13, 98, y, 34, accentText, function()
local count = #stopsOf()
if count >= Looks.MAX_STOPS then return end
remember()
local stops = own()
if count == 1 then
table.remove(undo)
return setGradient(true)
end
local at, gap = 0.5, -1
for i = 1, #stops - 1 do
local size = stops[i + 1].position - stops[i].position
if size > gap then at, gap = (stops[i + 1].position + stops[i].position) / 2, size end
end
local fresh = { color = Looks.Sample(stops, at), position = at }
table.insert(stops, fresh)
table.sort(stops, function(a, b) return a.position < b.position end)
selected = table.find(stops, fresh)
settle()
end, { Height = 26 })
flipLink = link(editor, "Flip", 13, 140, y, 34, accentText, function()
remember()
local stops = own()
for _, stop in ipairs(stops) do stop.position = 1 - stop.position end
table.sort(stops, function(a, b) return a.position < b.position end)
selected = #stops - selected + 1
settle()
end, { Height = 26 })
removeLink = link(editor, "Remove", 13, 180, y, 56, accentText, function()
remember()
table.remove(own(), selected)
selected = 1
settle()
end, { Height = 26 })
resetLink = link(editor, "Reset", 13, inner - 138, y, 44, "TextMuted", function()
remember()
Looks.Current.paint[part.Key], kept[part.Key] = nil, nil
selected = 1
settle()
end, { Height = 26, Align = Enum.TextXAlignment.Right })
directionLabel = words(editor, "", 12, inner - 84, y, 98, "TextMuted", { Align = Enum.TextXAlignment.Right, Height = 26 })
local strip = card(frame, editor.Size.Y.Offset + 8, stripHeight)
local list = New("ScrollingFrame", {
Name = "Parts", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
CanvasSize = UDim2.fromOffset(#Looks.Parts * 62 + 12, 0), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, ZIndex = 4,
}, strip)
local pickRing = Themed(New("UIStroke", { Thickness = 2.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), { Color = "Accent" })
local swatches, chipStrokes = {}, {}
local modeShown, picked -- what was drawn last
local function pick(key, target)
part, lastPart, selected = Looks.PartNamed[key], key, 1
moveRing(target or findTarget(key))
pageRender()
local x = (part.Index - 1) * 62
local from, room = list.CanvasPosition.X, width - 80
if x < from or x > from + room then Tween(list, Motion.Reflow, { CanvasPosition = Vector2.new(math.max(0, x - room / 2), 0) }) end
end
for i, entry in ipairs(Looks.Parts) do
local x = 10 + (i - 1) * 62
local button = New("TextButton", {
Name = entry.Key, Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
Position = UDim2.fromOffset(x, 0), Size = UDim2.new(0, 62, 1, 0), ZIndex = 5,
}, list)
local dab = Themed(New("Frame", {
Name = "Dab", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, small and 7 or 10), Size = UDim2.fromOffset(swatch, swatch), BorderSizePixel = 0, ZIndex = 6,
}, button), { BackgroundColor3 = function()
if entry.Fill then return WHITE end
local paint = Looks.Painted[entry.Key]
return paint and paint.Color or restingStops(entry.Key)[1].color
end })
if entry.Fill then
Themed(New("UIGradient", {}, dab), {
Color = function()
local paint = Looks.Painted[entry.Key]
return paint and paint.Sequence or Looks.Sequence(restingStops(entry.Key))
end,
Rotation = function()
local paint = Looks.Painted[entry.Key]
return paint and paint.Angle or 0
end,
})
end
Corner(dab, swatch * 0.3)
local name = words(button, entry.Name, 11, 0, (small and 9 or 13) + swatch, 62, function() return part == entry and Glass.TextPrimary or Glass.TextMuted end,
{ Align = Enum.TextXAlignment.Center, Height = 16 })
button.MouseButton1Click:Connect(function()
playSound("Press")
pick(entry.Key)
end)
swatches[entry] = { Dab = dab, Name = name, Line = Looks.Hairline(dab) }
end
pageRender = function()
local stops, paint = stopsOf()
selected = math.clamp(selected, 1, #stops)
local many = #stops > 1
local fill = part.Fill == true
put(title, "Text", part.Name)
put(gradientLink, "Visible", fill)
put(solidLink, "Visible", fill)
put(modeLine, "Visible", fill)
if fill and modeShown ~= many then
modeShown = many
Themed(gradientLink, { TextColor3 = many and "TextPrimary" or "TextMuted" })
Themed(solidLink, { TextColor3 = many and "TextMuted" or "TextPrimary" })
modeLine.Position = many and UDim2.fromOffset(14 + inner - 56, 33) or UDim2.fromOffset(14 + inner - 104, 33)
modeLine.Size = UDim2.fromOffset(many and 56 or 36, 2)
end
local sequence = Looks.Sequence(stops)
rampGradient.Color, tileGradient.Color = sequence, sequence
local angle = paint and paint.angle or 90
if not paint and (part.Key == "Accent" or part.Key == "Toggles" or part.Key == "Sliders") then angle = 0 end
put(tileGradient, "Rotation", angle)
put(arrow, "Rotation", angle)
put(tile, "Visible", many)
put(ramp, "Size", UDim2.fromOffset(many and inner - tileSize - 14 or inner, 26))
local ink = Looks.Luminance(Looks.Sample(stops, 0.5)) > 0.45 and BLACK or WHITE
for _, line in ipairs(arrowParts) do put(line, "BackgroundColor3", ink) end
for i = #knobs, #stops + 1, -1 do
knobs[i]:Destroy()
chips[i]:Destroy()
knobs[i], chips[i], chipStrokes[i] = nil, nil, nil
end
for i, stop in ipairs(stops) do
if not knobs[i] then
knobs[i] = New("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 9 }, field)
Corner(knobs[i], 9)
New("UIStroke", { Thickness = 3 }, knobs[i])
chips[i] = New("Frame", { Name = "Stop", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(18, 18), BorderSizePixel = 0, ZIndex = 6 }, ramp)
Corner(chips[i], 6)
chipStrokes[i] = New("UIStroke", {}, chips[i])
end
local on = i == selected
local x, y = fieldPlace(stop.color)
if on and dragged then x, y = dragged[1], dragged[2] end
local knob, chip = knobs[i], chips[i]
put(knob, "BackgroundColor3", stop.color)
put(chip, "BackgroundColor3", stop.color)
put(chipStrokes[i], "Color", Looks.RingColor(stop.color))
put(knob:FindFirstChildOfClass("UIStroke"), "Color", Looks.RingColor(stop.color))
put(knob, "Position", UDim2.fromScale(x, y))
put(knob, "Size", on and UDim2.fromOffset(30, 30) or UDim2.fromOffset(22, 22))
put(knob, "ZIndex", on and 10 or 9)
put(chip, "Position", UDim2.new(stop.position, 13 * (1 - 2 * stop.position), 0.5, 0))
put(chip, "ZIndex", on and 7 or 6)
put(chipStrokes[i], "Thickness", on and 3 or 1.5)
put(chip, "Visible", many)
end
if not hexBox:IsFocused() then hexBox.Text = "#" .. stops[selected].color:ToHex():upper() end
put(addLink, "Visible", fill and #stops < Looks.MAX_STOPS)
put(flipLink, "Visible", many)
put(removeLink, "Visible", #stops > 2)
put(resetLink, "Visible", paint ~= nil)
put(directionLabel, "Text", DIRECTIONS[math.floor(angle + 0.5)] or "")
put(directionLabel, "Visible", many)
if picked ~= part then
picked = part
pickRing.Parent = swatches[part].Dab
for entry, bits in pairs(swatches) do
bits.Line.Enabled = part ~= entry
bits.Name.TextColor3 = part == entry and Glass.TextPrimary or Glass.TextMuted
end
end
end
local function tap(point)
if holds(W.MinimizeButton, point) then return Library:Toggle(false) end
if holds(W.CustomizeButton, point) then return W.Customizing.Close() end
for _, tab in ipairs(Window.Tabs) do
if tab ~= Window.ActiveTab and holds(tab.Button, point) and holds(W.Sidebar, point) then
tab:Show()
task.delay(Motion.Intro.Time, function()
if not closed and current == 1 then moveRing(findTarget(part.Key)) end
end)
return
end
end
local best, bestPart, bestArea
visitParts(W.Main, function(inst, of)
if of == "Knobs" then return end -- too small to mean; the swatch picks it
local left, top, right, bottom = shownArea(inst, W.Main)
if point.X < left or point.Y < top or point.X > right or point.Y > bottom then return end
local size = inst.AbsoluteSize
local area = size.X * size.Y
if not best or area <= bestArea then best, bestPart, bestArea = inst, of, area end
end)
playSound("Press")
pick(bestPart or "Window", best or Holder)
end
local tapping = Cover.InputBegan:Connect(function(input)
if isPointer(input) then tap(input.Position) end
end)
table.insert(connections, tapping)
Cover.Visible = true
pageRender()
task.defer(function()
if not closed and current == 1 then moveRing(findTarget(part.Key)) end
end)
return function()
tapping:Disconnect()
Cover.Visible = false
end
end
local function controls(frame, title, gap)
local holder = New("Frame", {
Name = "Card", Position = UDim2.fromOffset(CUSTOMIZE_PAD, 0), Size = UDim2.new(1, -CUSTOMIZE_PAD * 2, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 3,
}, frame)
CardMaterial(holder, L.CardRadius)
New("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, holder)
stackLayout(holder, gap)
local host = newHost(context)
host.Scope.hidden, host.Attach, host.Schedule = false, function() end, function() end
local container = newContainer(context, host)
container.Frame = holder
local head = New("Frame", { Name = "Title", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = container:NextOrder() }, holder)
cardTitle(head, title, 0, 0)
return container
end
local function settings(frame, title, height, rows, extra)
local gap = math.clamp(math.floor((height - 26 - 22 - #rows * 44 - (extra and 30 or 0)) / (#rows + (extra and 1 or 0))), 10, 16)
local container = controls(frame, title, gap)
local sliders, quiet = {}, false
for _, row in ipairs(rows) do
local key, range = row[1], Looks.Settings[row[1]]
local first = Looks.Setting(key) or Library.CornerRadius
sliders[key] = container:AddSlider(nil, {
Text = row[2], Min = range[1], Max = range[2], Default = first, Suffix = row[3],
Callback = function(value)
if quiet or Looks.Current.set[key] == value then return end
remember(key)
Looks.Current.set[key] = value
if row[4] then
if key == "WindowCorner" then Window:SetCornerRadius(value) end
Shape.Apply()
end
settle()
end,
})
end
local refreshExtra = extra and extra(container)
container.Host:Build()
pageRender = function(restart)
if not restart then return end
quiet = true
for key, slider in pairs(sliders) do slider:SetValue(Looks.Setting(key) or Library.CornerRadius) end
quiet = false
if refreshExtra then refreshExtra() end
end
end
local function choice(container, text, key)
local quiet = false
local toggle = container:AddToggle(nil, { Text = text, Default = not Looks.Current[key], Callback = function(on)
if quiet then return end
remember()
Looks.Current[key] = not on or nil
settle()
end })
return function()
quiet = true
toggle:SetValue(not Looks.Current[key])
quiet = false
end
end
build[2] = function(frame, height)
settings(frame, "Glass", height, {
{ "Clear", "See-through", "%" }, { "Cards", "Card strength", "%" }, { "Edge", "Edge light", "%" },
{ "Shine", "Shine", "%" }, { "Shadow", "Shadow", "%" }, { "Popups", "See-through popups", "%" },
})
end
build[3] = function(frame, height)
settings(frame, "Shape", height, {
{ "WindowCorner", "Window corners", " px", true }, { "CardCorner", "Card corners", " px", true }, { "ButtonCorner", "Button corners", " px", true },
{ "SwitchCorner", "Switch corners", " px", true }, { "SliderHeight", "Slider height", " px", true }, { "Border", "Border width", " px", true },
}, function(container) return choice(container, "Moving pixels", "still") end)
end
local function segments(parent, x, y, width, height, list, fontOf, onPick)
local well = New("Frame", { Name = "Segments", Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height), ZIndex = 4 }, parent)
FieldMaterial(well, 8)
local each = (width - 6) / #list
local lens = New("Frame", { Name = "Choice", BackgroundTransparency = 1, Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(each, height - 6), ZIndex = 5 }, well)
GlassLens(lens, 6, 5)
local labels, on = {}, 1
for i, text in ipairs(list) do
local button = New("TextButton", {
Name = "Segment", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
Position = UDim2.fromOffset(3 + (i - 1) * each, 0), Size = UDim2.new(0, each, 1, 0), ZIndex = 8,
}, well)
labels[i] = words(button, text, 12, 0, 0, each, function() return on == i and Glass.TextPrimary or Glass.TextMuted end, { Align = Enum.TextXAlignment.Center, Height = height })
if fontOf then Themed(labels[i], { FontFace = function() return fontOf(i) end }) end
button.MouseButton1Click:Connect(function()
playSound("Tab")
onPick(i)
end)
end
return well, function(index, instant)
lens.Visible = index ~= nil
on = index
for i, label in ipairs(labels) do label.TextColor3 = on == i and Glass.TextPrimary or Glass.TextMuted end
if not index then return end
local goal = { Position = UDim2.fromOffset(3 + (index - 1) * each, 3) }
if instant then lens.Position = goal.Position else Tween(lens, Motion.Reflow, goal) end
end
end
local TEXT_PARTS = { "Titles", "Text", "Small" }
build[4] = function(frame, height)
local width = box.width - CUSTOMIZE_PAD * 2
local inner = width - 28
local alive = true
local columns, tileGap = 4, 6
local tileWidth = math.floor((inner - (columns - 1) * tileGap) / columns)
local tileHeight = 42
local rows = math.ceil(#FontFamilies / columns)
local fonts = card(frame, 0, 40 + rows * (tileHeight + tileGap) + 6)
cardTitle(fonts, "Font")
local rings, samples = {}, {}
for i, entry in ipairs(FontFamilies) do
local tile = Themed(New("TextButton", {
Name = "Face", Text = "", AutoButtonColor = false, BackgroundTransparency = 0.92, BorderSizePixel = 0,
Position = UDim2.fromOffset(14 + (i - 1) % columns * (tileWidth + tileGap), 40 + (i - 1) // columns * (tileHeight + tileGap)),
Size = UDim2.fromOffset(tileWidth, tileHeight), ZIndex = 4,
}, fonts), { BackgroundColor3 = "LensTint" })
Shape.Corner(tile, 9, "ButtonCorner", 9)
rings[entry.Name] = Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile), {
Color = function() return Library.FontFamily == entry.Name and Glass.Accent or Glass.Rim end,
})
samples[i] = words(tile, "Aa", 18, 0, 3, tileWidth, "TextPrimary", { Align = Enum.TextXAlignment.Center, Height = 22 })
Themed(samples[i], { FontFace = function() return familyFont(entry, math.min(900, Looks.Setting("Weight") + 200)) end })
local name = words(tile, entry.Name, entry.Label or 10, 0, 25, tileWidth, "TextMuted", { Align = Enum.TextXAlignment.Center, Height = 13 })
Themed(name, { FontFace = function() return familyFont(entry, 500) end })
tile.MouseEnter:Connect(function() Tween(tile, Motion.Hover, { BackgroundTransparency = 0.84 }) end)
tile.MouseLeave:Connect(function() Tween(tile, Motion.Hover, { BackgroundTransparency = 0.92 }) end)
tile.MouseButton1Click:Connect(function()
playSound("Press")
remember()
Looks.Current.font = entry.Name
settle()
pageRender(true)
end)
end
local style = card(frame, fonts.Size.Y.Offset + 8, 82)
words(style, "Boldness", 13, 14, 12, 74, "TextSecondary", { Height = 28 })
local weightWell, showWeight, weightsShown
local function family() return Looks.Fonts[Library.FontFamily] end
local function drawWeights()
local entry = family()
if weightsShown ~= entry.Weights then
weightsShown = entry.Weights
if weightWell then weightWell:Destroy() end
local names = {}
for i, weight in ipairs(entry.Weights) do names[i] = #entry.Weights <= 4 and WEIGHTS[weight] or "Aa" end
weightWell, showWeight = segments(style, 90, 11, inner - 76, 30, names, function(i) return familyFont(entry, entry.Weights[i]) end, function(i)
remember()
Looks.Current.set.Weight = entry.Weights[i]
settle()
pageRender(true)
end)
end
local want, nearest = Looks.Setting("Weight"), 1
for i, weight in ipairs(entry.Weights) do
if math.abs(weight - want) < math.abs(entry.Weights[nearest] - want) then nearest = i end
end
showWeight(nearest)
end
local function askWeights()
local entry = family()
if entry.Learned then return end
task.spawn(function()
if learnWeights(entry) and alive and not closed and family() == entry then drawWeights() end
end)
end
local sizes = {}
for percent = Looks.Settings.TextSize[1], Looks.Settings.TextSize[2], 5 do table.insert(sizes, percent) end
words(style, "Size", 13, 14, 44, 74, "TextSecondary", { Height = 28 })
local sizeText = words(style, "", 12, 14 + inner - 44, 44, 44, "TextPrimary", { Bold = true, Align = Enum.TextXAlignment.Right, Height = 28 })
local track = Themed(New("Frame", {
Name = "Size", Position = UDim2.fromOffset(92, 48), Size = UDim2.fromOffset(inner - 78 - 54, 20), BorderSizePixel = 0, Active = true, ZIndex = 4,
}, style), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
Shape.Bind(New("UICorner", {}, track), function(corner) corner.CornerRadius = UDim.new(0, 7) end)
Themed(New("UIStroke", { Transparency = 0.78 }, track), { Color = trackRim })
local fill = AccentFill(track, 5, sliderSequence, "Sliders")
Corner(fill, 7)
local knob = GlassKnob(track, 16, 5, 7)
local function pickSize(x)
local percent = sizes[math.clamp(math.floor(x * (#sizes - 1) + 0.5) + 1, 1, #sizes)]
if Looks.Setting("TextSize") == percent then return end
remember("TextSize")
Looks.Current.set.TextSize = percent
playSound("Tick")
Shape.Apply()
settle()
pageRender(true)
end
scrollSafe(track, pickSize, pickSize, function() end)
local cell = inner / FIELD_COLUMNS
local above = fonts.Size.Y.Offset + 82 + 16
local fieldRows = math.clamp(math.floor((height - above - 46 - 38) / cell), 3, 8)
local color = card(frame, above, math.floor(46 + fieldRows * cell + 0.5) + 38)
cardTitle(color, "Text color")
local chosen = 1
local targets = { "All", "Titles", "Text", "Small" }
local _, showTarget = segments(color, 14 + inner - 206, 9, 206, 28, targets, nil, function(i)
chosen = i
pageRender(true)
end)
local field, dot, dragged
local function paintText(tone, x, y)
dragged = { x, y }
for i, key in ipairs(TEXT_PARTS) do
if chosen == 1 or chosen == i + 1 then Looks.Current.paint[key] = { stops = { { color = tone, position = 0 } }, angle = 90 } end
end
queueRepaint()
end
field = ColorField(color, 14, 46, inner, fieldRows, 4, function(tone, x, y)
frame.ScrollingEnabled = false
remember()
playSound("Press")
paintText(tone, x, y)
end, paintText, function()
frame.ScrollingEnabled = true
dragged = nil
settle()
end)
dot = New("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(24, 24), BorderSizePixel = 0, ZIndex = 9 }, field)
Corner(dot, 8)
local dotRing = New("UIStroke", { Thickness = 3 }, dot)
local foot = 46 + math.floor(fieldRows * cell + 0.5) + 4
local reset = link(color, "Reset", 13, 14 + inner - 44, foot, 44, "TextMuted", function()
remember()
for i, key in ipairs(TEXT_PARTS) do
if chosen == 1 or chosen == i + 1 then Looks.Current.paint[key] = nil end
end
settle()
end, { Height = 30, Align = Enum.TextXAlignment.Right })
local readable = New("TextButton", { Name = "Readable", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.fromOffset(14, foot), Size = UDim2.fromOffset(206, 30), ZIndex = 9 }, color)
local mark = New("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(32, 18), ZIndex = 9 }, readable)
FieldMaterial(mark, 7, true)
local markFill = AccentFill(mark, 10, toggleSequence, "Toggles")
markFill.Size = UDim2.fromScale(1, 1)
Shape.Corner(markFill, 7, "SwitchCorner", 8)
local markKnob = GlassKnob(mark, 14, 6, 11)
words(readable, "Keep text readable", 13, 42, 0, 164, "TextSecondary", { Height = 30, Z = 9 })
readable.MouseButton1Click:Connect(function()
remember()
Looks.Current.raw = not Looks.Current.raw or nil
playSound(Looks.Current.raw and "ToggleOff" or "ToggleOn")
settle()
end)
local checked
pageRender = function(restart)
if restart then
drawWeights()
askWeights()
for name, ring in pairs(rings) do
local on = Library.FontFamily == name
ring.Thickness, ring.Transparency = on and 2 or 1, on and 0 or 0.75
ring.Color = on and Glass.Accent or Glass.Rim
end
showTarget(chosen)
local percent = Looks.Setting("TextSize")
local x = (percent - sizes[1]) / (sizes[#sizes] - sizes[1])
sizeText.Text = percent .. "%"
fill.Size = UDim2.new(x, math.floor(20 * (1 - x) + 0.5), 1, 0)
knob.Position = UDim2.new(x, math.floor(20 * (1 - x) + 0.5) - 10, 0.5, 0)
end
local key = TEXT_PARTS[chosen == 1 and 2 or chosen - 1]
local paint = Looks.Current.paint[key]
local tone = paint and paint.stops[1].color or restingStops(key)[1].color
local x, y = fieldPlace(tone)
if dragged then x, y = dragged[1], dragged[2] end
dot.Position, dot.BackgroundColor3 = UDim2.fromScale(x, y), tone
dotRing.Color = Looks.RingColor(tone)
local painted = false
for i, part in ipairs(TEXT_PARTS) do
if (chosen == 1 or chosen == i + 1) and Looks.Current.paint[part] then painted = true end
end
reset.Visible = painted
local on = not Looks.Current.raw
if checked ~= on then
markFill.BackgroundTransparency = on and 0 or 1
local place = UDim2.new(0, on and 23 or 9, 0.5, 0)
if checked == nil then markKnob.Position = place else Tween(markKnob, Motion.Settle, { Position = place }) end
checked = on
end
end
pageRender(true)
return function() alive = false end
end
build[5] = function(frame)
local width = box.width - CUSTOMIZE_PAD * 2
local tileWidth = math.floor((width - 12) / 2)
local tileHeight = math.floor(tileWidth * 0.52)
local shown = {}
local function mini(entry, i, y)
local tokens, painted = Looks.Resolve(entry.look)
local mine = i == 0
local accent = painted.Accent and painted.Accent.Sequence or ColorSequence.new(tokens.AccentDeep, tokens.Accent)
local at = UDim2.fromOffset(CUSTOMIZE_PAD + i % 2 * (tileWidth + 12), y + i // 2 * (tileHeight + 34))
local tile = New("TextButton", {
Name = "Look", Text = "", AutoButtonColor = false, BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = at, Size = UDim2.fromOffset(tileWidth, tileHeight), ZIndex = 4,
}, frame)
Shape.Corner(tile, 12, "CardCorner", 12)
local wash = New("UIGradient", {
Rotation = painted.Window and painted.Window.Angle or 115,
Color = painted.Window and painted.Window.Sequence or ColorSequence.new({
ColorSequenceKeypoint.new(0, tokens.PaneTop), ColorSequenceKeypoint.new(0.5, tokens.PaneMid), ColorSequenceKeypoint.new(1, tokens.PaneBottom),
}),
}, tile)
if mine then
Themed(wash, { Color = windowGradientColor, Rotation = paintBinding("Window", 115).Rotation })
Themed(New("UIStroke", { Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile), { Color = "Accent" })
else
New("UIStroke", { Color = tokens.Rim, Transparency = 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile)
end
local function bit(x, y2, w, h, token, transparency, radius)
local f = New("Frame", { Position = UDim2.fromScale(x, y2), Size = UDim2.fromScale(w, h), BackgroundColor3 = tokens[token] or WHITE, BackgroundTransparency = transparency, BorderSizePixel = 0, ZIndex = 5 }, tile)
if mine and tokens[token] then Themed(f, { BackgroundColor3 = token }) end
if radius then Corner(f, radius) end
return f
end
for j = 0, 2 do bit(0.06, 0.14 + j * 0.17, 0.17, 0.08, j == 0 and "LensTint" or "Glyph", j == 0 and 0.4 or 0.7, 3) end
local plate = bit(0.29, 0.1, 0.65, 0.8, "Deep", 0.5, 8)
if mine then
Themed(plate, { BackgroundColor3 = function() return Looks.Painted.Cards and Looks.Painted.Cards.Color or Glass.Deep end })
elseif painted.Cards then
plate.BackgroundColor3 = painted.Cards.Color
end
for _, spot in ipairs({ { 0.34, 0.4 }, { 0.8, 0.1 } }) do
local light = New("UIGradient", { Color = accent }, bit(spot[1], 0.24, spot[2], 0.13, nil, 0, 4))
if mine then Themed(light, { Color = accentSequence }) end
end
for j = 0, 1 do bit(0.34, 0.5 + j * 0.16, 0.34 - j * 0.1, 0.06, "TextPrimary", 0.35, 2) end
local caption = words(frame, entry.name, 13, at.X.Offset + 2, at.Y.Offset + tileHeight + 6, tileWidth - 62, "TextPrimary", { Bold = true })
table.insert(shown, tile)
table.insert(shown, caption)
if mine then
table.insert(shown, words(frame, "In use", 12, at.X.Offset + tileWidth - 62, at.Y.Offset + tileHeight + 6, 60, accentText, { Align = Enum.TextXAlignment.Right }))
else
tile.MouseButton1Click:Connect(function()
remember()
playSound("Open")
local look = Looks.Copy(entry.look)
look.name, look.mine = entry.name, true
wear(look)
end)
table.insert(shown, link(frame, "Delete", 12, at.X.Offset + tileWidth - 62, at.Y.Offset + tileHeight + 2, 60, "TextMuted", function()
local _, index = Looks.Find(entry.name)
if index then table.remove(Looks.Saved, index) end
Looks.Relist()
Looks.Save()
pageRender(true)
end, { Medium = true, Align = Enum.TextXAlignment.Right, Height = 26 }))
end
end
local tools = card(frame, 0, 136)
local inner = width - 28
local function row(y, name, placeholder, action, onClick)
local box2 = Themed(New("TextBox", {
Name = name, BackgroundTransparency = 1, ClearTextOnFocus = false, Text = "", PlaceholderText = placeholder, TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, Position = UDim2.fromOffset(14, y), Size = UDim2.fromOffset(inner - 112, 36), ZIndex = 8,
}, tools), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = function() return Fonts.Medium end })
local button
button = link(tools, action, 13, 14 + inner - 108, y, 108, accentText, function() onClick(box2, button) end, { Align = Enum.TextXAlignment.Right, Height = 36 })
Themed(New("Frame", { Position = UDim2.fromOffset(14, y + 37), Size = UDim2.new(1, -28, 0, 1), BackgroundTransparency = 0.85, BorderSizePixel = 0, Visible = y < 80, ZIndex = 5 }, tools), { BackgroundColor3 = "Rim" })
return box2, button
end
local ownWords, answers = {}, {}
local function answer(button, text)
ownWords[button] = ownWords[button] or button.Text
local token = {}
answers[button], button.Text = token, text
task.delay(1.6, function() if answers[button] == token and button.Parent then button.Text = ownWords[button] end end)
end
row(10, "NewName", "Name this look", "Save", function(input, button)
local paint = Looks.Current.paint.Window
local name = Looks.CleanName(input.Text)
if name == "" then
name = Looks.FreeName(paint and Looks.Describe(paint.stops) or "Look")
elseif name == Looks.DEFAULT_NAME or rawget(Themes, name) then
name = Looks.FreeName(name)
end
local entry = Looks.Find(name)
if entry then
entry.look = Looks.Copy(Looks.Current)
elseif #Looks.Saved >= 24 then
return answer(button, "Full, delete one")
else
table.insert(Looks.Saved, 1, { name = name, look = Looks.Copy(Looks.Current) })
end
input.Text = ""
Looks.Relist()
Looks.Save()
pageRender(true)
answer(button, "Saved")
end)
row(50, "MyCode", "Share this look with a code", "Copy my code", function(input, button)
local code = Looks.Encode(Looks.Current)
local copy = typeof(setclipboard) == "function" and setclipboard or typeof(toclipboard) == "function" and toclipboard
if copy and pcall(copy, code) then
answer(button, "Copied")
else
input.Text = code -- no clipboard here: the code is there to select
end
end)
row(90, "Paste", "Paste a friend's code here", "Use it", function(input, button)
local look = Looks.Decode(input.Text)
if not look then return answer(button, "Not a code") end
remember()
input.Text = ""
look.mine = true
wear(look)
answer(button, "Done")
end)
pageRender = function(restart)
if not restart then return end
for _, inst in ipairs(shown) do inst:Destroy() end
table.clear(shown)
mini({ name = "Now", look = Looks.Current }, 0, 146)
for i, entry in ipairs(Looks.Saved) do mini(entry, i, 146) end
frame.CanvasSize = UDim2.fromOffset(0, 146 + math.ceil((#Looks.Saved + 1) / 2) * (tileHeight + 34) + 6)
end
pageRender(true)
end
local tabLens, tabLabels, leavePage = nil, {}, nil
function show(index, part, instant)
if typeof(index) == "string" then
for i, page in ipairs(PAGES) do
if page.Name == index then index = i end
end
end
if not PAGES[index] then index = 1 end
if part and Looks.PartNamed[part] then lastPart = part end
if index == 1 then W:ClosePopup() end
if leavePage then leavePage() end
leavePage, pageRender = nil, nil
if pageFrame then pageFrame:Destroy() end
current, lastPage = index, index
moveRing(nil)
local top = box.header + box.tabs + 8
local height = box.height - top - 58
pageFrame = New("ScrollingFrame", {
Name = "Page", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, top), Size = UDim2.new(1, 0, 0, height),
CanvasSize = UDim2.new(), AutomaticCanvasSize = index ~= 5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None, ScrollingDirection = Enum.ScrollingDirection.Y,
ScrollingEnabled = index ~= 1, ScrollBarThickness = index ~= 1 and 3 or 0, ScrollBarImageTransparency = 0.5, ZIndex = 5,
}, Body)
Themed(pageFrame, { ScrollBarImageColor3 = "Accent" })
leavePage = build[index](pageFrame, height)
for i, tab in ipairs(tabLabels) do
local on = i == index
if tab.Icon then Themed(tab.Icon, { [tab.Icon:IsA("TextLabel") and "TextColor3" or "ImageColor3"] = on and "Accent" or "Glyph" }) end
if tab.Label then Themed(tab.Label, { TextColor3 = on and "TextPrimary" or "TextMuted" }) end
end
tabLens:SetTarget(CUSTOMIZE_PAD + (index - 1) * tabLens.length)
if instant then tabLens:Snap() end
end
local function buildFrame()
Head:ClearAllChildren()
Foot:ClearAllChildren()
table.clear(tabLabels)
local side = box.kind == "side"
local function cross(x, y)
local close = New("TextButton", {
Name = "Close", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(36, 36), ZIndex = 9,
}, Head)
for _, turn in ipairs({ 45, -45 }) do
local bar = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 2), Rotation = turn, BorderSizePixel = 0, ZIndex = 9,
}, close), { BackgroundColor3 = "TextPrimary" })
Corner(bar, 1)
end
close.MouseButton1Click:Connect(function() W.Customizing.Close() end)
end
if box.header > 0 then
words(Head, "Customize", 20, CUSTOMIZE_PAD + 4, 12, 240, "TextPrimary", { Bold = true, Height = 24 })
words(Head, "Tap any part of your menu to paint it", 12, CUSTOMIZE_PAD + 4, 36, 320, "TextMuted", { Height = 16 })
cross(box.width - CUSTOMIZE_PAD - 14, 28)
elseif side then
cross(box.width - CUSTOMIZE_PAD - 12, 26)
end
local room = box.width - CUSTOMIZE_PAD * 2 - (side and 40 or 0)
local each = room / #PAGES
local y, high = box.header + (box.header > 0 and 0 or 8), box.tabs - (box.header > 0 and 0 or 8)
local track = New("Frame", {
Name = "Lens", BackgroundTransparency = 1, Position = UDim2.fromOffset(CUSTOMIZE_PAD, y), Size = UDim2.fromOffset(each, high), ZIndex = 5,
}, Head)
local lensBody, lensEdge = GlassLens(track, L.TabRadius, 5)
tabLens = LiquidMover(track, lensBody, {
Axis = "X", Width = each, Stiffness = 260, Damping = 0.8, MaxStretch = 26, StretchPerSpeed = 0.04, Squash = 3, PressX = 4, PressY = 2,
FlareRest = 0.62, FlarePeak = 0.24,
}, lensEdge)
for i, page in ipairs(PAGES) do
local button = New("TextButton", {
Name = page.Name, Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
Position = UDim2.fromOffset(CUSTOMIZE_PAD + (i - 1) * each, y), Size = UDim2.fromOffset(each, high), ZIndex = 8,
}, Head)
local tab = { Icon = page.Icon and icon(button, page.Icon, 19, 9, "Glyph") }
if not page.Icon then
tab.Icon = words(button, "Aa", 16, 0, 0, 40, "Glyph", { Align = Enum.TextXAlignment.Center, Bold = true, Height = 20, Z = 9 })
tab.Icon.AnchorPoint = Vector2.new(0.5, 0.5)
end
if tab.Icon then tab.Icon.Position = UDim2.new(0.5, 0, side and 0.5 or 0, side and 0 or 17) end
if not (side and tab.Icon) then
tab.Label = words(button, page.Name, 12, 0, 0, each, "TextMuted", { Align = Enum.TextXAlignment.Center, Bold = true, Z = 9 })
tab.Label.Position = tab.Icon and UDim2.fromOffset(0, high - 21) or UDim2.new(0, 0, 0.5, -9)
end
tabLabels[i] = tab
button.MouseButton1Down:Connect(function() tabLens:SetPressed(true) end)
button.MouseButton1Up:Connect(function() tabLens:SetPressed(false) end)
button.MouseLeave:Connect(function() tabLens:SetPressed(false) end)
button.MouseButton1Click:Connect(function()
if current == i then return end
playSound("Tab")
show(i)
end)
end
link(Foot, "Undo", 13, CUSTOMIZE_PAD + 4, 8, 44, "TextPrimary", function()
local before = table.remove(undo)
if before then wear(before) end
end, { Height = 36 })
link(Foot, "Surprise me", 13, CUSTOMIZE_PAD + 60, 8, 104, "TextPrimary", function()
remember()
local look = Looks.Copy(Looks.Current)
look.name, look.mine = nil, true
local hue, turn = math.random(), (math.random() < 0.5 and -1 or 1) * (0.06 + math.random() * 0.14)
local bright = math.random() < 0.2
local sat, value = bright and 0.12 + math.random() * 0.2 or 0.55 + math.random() * 0.4, bright and 0.97 or 0.4 + math.random() * 0.6
local spark = (hue + 0.42 + math.random() * 0.2) % 1
look.paint = {
Window = { angle = 45 * math.random(0, 7), stops = {
{ color = Color3.fromHSV(hue, sat, value), position = 0 }, { color = Color3.fromHSV((hue + turn) % 1, sat, value * 0.92), position = 1 },
} },
Accent = { angle = 0, stops = {
{ color = Color3.fromHSV(spark, bright and 0.85 or 0.62, bright and 0.8 or 1), position = 0 },
{ color = Color3.fromHSV((spark + 0.07) % 1, bright and 0.75 or 0.5, bright and 0.92 or 1), position = 1 },
} },
}
wear(look)
end, { Height = 36 })
local done = Themed(New("TextButton", {
Name = "Done", Text = "Done", TextSize = 14, AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = WHITE,
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -CUSTOMIZE_PAD, 0, 6), Size = UDim2.fromOffset(124, 38), ZIndex = 8,
}, Foot), { FontFace = function() return Fonts.Bold end })
done.Text = ""
Shape.Corner(done, 12, "ButtonCorner", 9)
Looks.Hairline(done)
Themed(New("UIGradient", {}, done), { Color = accentSequence })
words(done, "Done", 14, 0, 0, 124, onAccent, { Bold = true, Align = Enum.TextXAlignment.Center, Height = 38, Z = 9 })
done.MouseButton1Click:Connect(function()
playSound("Close")
W.Customizing.Close()
end)
end
function place(instant)
local screen, top = screenArea(), screenTop()
local wide, tall = Holder.Size.X.Offset, Holder.Size.Y.Offset
local paneHeight = math.clamp(tall, 560, 640)
local fit = math.min(1, screen.X * 0.96 / (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH), screen.Y * L.ViewportFill / math.max(tall, paneHeight)) * Library.DPIScale
local touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local spot, menu, scale
if fit >= (touch and 0.78 or 0.6) then
local left = (screen.X - (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH) * fit) / 2
spot = { kind = "wide", width = CUSTOMIZE_WIDTH, height = paneHeight, header = 60, tabs = 50, scale = fit,
at = Vector2.new(left + (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH / 2) * fit, screen.Y / 2) }
menu, scale = Vector2.new(left + wide * fit / 2, screen.Y / 2), fit
elseif screen.X > screen.Y then
local width, height = math.clamp(math.floor(screen.X * 0.45), 300, 400), math.min(screen.Y - 24, 560)
local roomX, roomY = screen.X - width - 36, screen.Y - top - 12
spot = { kind = "side", width = width, height = height, header = 0, tabs = 46, scale = 1, at = Vector2.new(screen.X - 12 - width / 2, screen.Y / 2) }
scale = math.min(roomX / wide, roomY / tall)
menu = Vector2.new(12 + roomX / 2, top + roomY / 2)
else
local width, height = math.min(screen.X - 16, 460), math.clamp(math.floor(screen.Y * 0.56), 380, 520)
local roomY = screen.Y - top - height - 24
spot = { kind = "tall", width = width, height = height, header = 0, tabs = 58, scale = 1, at = Vector2.new(screen.X / 2, screen.Y - 8 - height / 2) }
scale = math.min((screen.X - 20) / wide, roomY / tall)
menu = Vector2.new(screen.X / 2, top + 4 + roomY / 2)
end
local reshaped = not box or box.kind ~= spot.kind or box.width ~= spot.width or box.height ~= spot.height
box = spot
Pane.Size = UDim2.fromOffset(spot.width, spot.height)
local goal = { Position = UDim2.fromOffset(menu.X, menu.Y) }
if instant then
Holder.Position, Scale.Scale = goal.Position, scale
Pane.Position, PaneScale.Scale = UDim2.fromOffset(spot.at.X, spot.at.Y), spot.scale
else
Tween(Holder, Motion.Settle, goal)
Tween(Scale, Motion.Settle, { Scale = scale })
local from = spot.kind == "tall" and Vector2.new(0, 60) or Vector2.new(60, 0)
Pane.Position, PaneScale.Scale = UDim2.fromOffset(spot.at.X + from.X, spot.at.Y + from.Y), spot.scale * 0.94
Tween(Pane, Motion.Settle, { Position = UDim2.fromOffset(spot.at.X, spot.at.Y) })
Tween(PaneScale, Motion.Settle, { Scale = spot.scale })
end
if reshaped then
buildFrame()
show(current or lastPage, nil, true)
end
end
W.Customizing = {
Place = function(instant)
place(instant)
if ringTarget then task.defer(function() if not closed then moveRing(ringTarget) end end) end
end,
Show = show,
Refresh = function() if pageRender then pageRender(true) end end,
Corner = function(radius)
material.Corner.CornerRadius, sheenCorner.CornerRadius = UDim.new(0, radius), UDim.new(0, radius)
material.Specular.Size = UDim2.new(1, -radius * 4, 0, 1)
material.Edge.SliceScale = math.max(radius, 1) / L.SliceBaseRadius
end,
Close = function(instant)
if closed then return end
closed = true
W.Customizing, pageRender = nil, nil
if step then -- closed in the middle of a drag
step:Disconnect()
step = nil
repaint()
end
if leavePage then leavePage() end
for _, connection in ipairs(connections) do connection:Disconnect() end
if saveToken then
saveToken = nil
Looks.Save()
end
Cover:Destroy()
Ring:Destroy()
local scale = W:FitScale()
local back = W:KeepOnScreen(home, scale) -- the phone may have been turned since
if instant then
W.CustomizeHome = nil
Tween(Holder, TweenInfo.new(0), { Position = back })
Tween(Scale, TweenInfo.new(0), { Scale = scale })
Holder.Position, Scale.Scale = back, scale
Pane:Destroy()
return
end
task.delay(Motion.Settle.Time, function()
if not W.Customizing then W.CustomizeHome = nil end
end)
Tween(Holder, Motion.Settle, { Position = back })
Tween(Scale, Motion.Settle, { Scale = scale })
Tween(PaneScale, Motion.Outro, { Scale = PaneScale.Scale * 0.9 })
Tween(Pane, Motion.Outro, { Position = Pane.Position + (box.kind == "tall" and UDim2.fromOffset(0, box.height + 40) or UDim2.fromOffset(box.width + 60, 0)) })
task.delay(Motion.Outro.Time, function() Pane:Destroy() end)
end,
}
current = PAGES[page] and page or nil
if typeof(page) == "string" then
for i, entry in ipairs(PAGES) do
if entry.Name == page then current = i end
end
end
if part and Looks.PartNamed[part] then lastPart = part end
playSound("Open")
place(false)
Ring.Visible = false
task.delay(Motion.Settle.Time, function()
if not closed and current == 1 then moveRing(findTarget(lastPart)) end
end)
end
end
end
local function CustomizeGlyph(parent, zIndex)
local spot = sheetIcon("palette", "")
if spot then
return Themed(New("ImageLabel", {
Name = "Glyph", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(17, 17),
BackgroundTransparency = 1, Image = sheet(), ImageRectOffset = spot, ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL), ZIndex = zIndex,
}, parent), { ImageColor3 = "TextPrimary" })
end
for i = -1, 1 do
Corner(Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, i * 6, 0.5, i == 0 and -3 or 2), Size = UDim2.fromOffset(5, 5), BorderSizePixel = 0, ZIndex = zIndex,
}, parent), { BackgroundColor3 = i == 0 and "TextPrimary" or "Accent" }), 3)
end
return nil
end
function Library:OpenCustomize(page, part)
local W = self.Window and self.Window._W
if W and W.OpenCustomize then W.OpenCustomize(page, part) end
end
function Library:CloseCustomize()
local W = self.Window and self.Window._W
if W and W.Customizing then W.Customizing.Close() end
end
function Container:AddPalette(idx, info)
info = info or {}
local W, order, visible, holder = self.W, self:NextOrder(), true, nil
local Palette = self:Control({ Type = "Palette", Text = info.Text or "Accent Gradient" })
self:Mount(function()
holder = New("Frame", {
Name = "Palette",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 46),
LayoutOrder = order,
Visible = visible,
})
Themed(Text(holder, {
Name = "Label",
Text = Palette.Text,
FontFace = FONT_MEDIUM,
TextSize = 13,
Size = UDim2.new(1, 0, 0, 18),
}), { TextColor3 = "TextSecondary" })
local ramp = New("TextButton", {
Name = "Ramp",
Text = "",
AutoButtonColor = false,
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Size = UDim2.new(1, 0, 0, 20),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 2,
}, holder)
Shape.Bind(New("UICorner", {}, ramp), sliderCorner)
Themed(New("UIGradient", {}, ramp), { Color = accentSequence })
local rim = Themed(Shape.Border(ramp, 0.6), { Color = "Rim" })
ramp.MouseEnter:Connect(function()
Tween(rim, Motion.Hover, { Transparency = 0.25 })
playSound("Hover")
end)
ramp.MouseLeave:Connect(function() Tween(rim, Motion.Hover, { Transparency = 0.6 }) end)
ramp.MouseButton1Click:Connect(function() Palette:Open() end)
bindTooltip(W, ramp, function() return info.Tooltip or "Change the accent" end)
holder.Parent = self.Frame
end)
function Palette:Open() Library:OpenCustomize("Paint", "Accent") end
function Palette:SetVisible(value)
visible = value
if holder then holder.Visible = value end
end
if idx then Library.Options[idx] = Palette end
return Palette
end

-- ===== 20_window.lua =====
local BuildTabs, BuildPill, BuildSetupFlow
local WindowDefaults = {
Title = "",
Footer = "",
Icon = nil,
Position = UDim2.fromOffset(6, 6),
Size = UDim2.fromOffset(760, 600),
AutoShow = true,
Center = true,
AlwaysOnTop = false,
CornerRadius = 14,
NotifySide = "Right",
ShowCustomCursor = true,
ToggleKeybind = Enum.KeyCode.RightControl,
Brand = "Fishy Studios", -- subtitle under the window title in the sidebar header; "" hides it
Theme = nil, -- the theme to start with; a look the player made themselves wins over it
ThemeSelect = nil, -- false = never show the first-run setup
Blur = false, -- the game behind is no longer blurred; Blur and BlurSize are accepted and do nothing
Bubble = true, -- minimise into a glass pill on the edge of the screen instead of vanishing
Satellites = false, -- the floating info pods are gone; the option is accepted and does nothing
BubbleText = nil, -- defaults to Title, or "Menu" when there is no title
}
function Library:CreateWindow(info)
info = merge(WindowDefaults, info)
self.CornerRadius = info.CornerRadius
self.NotifySide = info.NotifySide
self.ShowCustomCursor = info.ShowCustomCursor
self.ToggleKeybind = info.ToggleKeybind
loadPrefs() -- the font chosen on a previous run, before anything is built
applySoundPrefs()
local look = Looks.Load()
Looks.Relist()
if info.Theme and rawget(Themes, info.Theme) and not (look and look.mine) then
look = { base = info.Theme, paint = {}, set = {}, name = info.Theme }
self.Theme = info.Theme
end
if look then
Looks.Current = look
local tokens, painted = Looks.Resolve(look)
Looks.Painted = painted
for key, value in pairs(tokens) do Glass[key] = value end
end
applyFonts()
info.OwnCornerRadius = info.CornerRadius
info.CornerRadius = Looks.Current.set.WindowCorner or info.CornerRadius
self.CornerRadius = info.CornerRadius
syncScheme()
local Window = {
AlwaysOnTop = info.AlwaysOnTop,
Tabs = {},
ActiveTab = nil,
OnTabOrderChanged = nil,
OnThemeChanged = nil,
}
local W = { Info = info, Window = Window }
self.Window = Window
local screen = viewportSize()
local phone = Library.IsMobile and math.min(screen.X, screen.Y) < 600
W.Phone, W.Shape = phone, phone and (screen.X > screen.Y and "side" or "up") or "desk"
if phone then
L.SidebarWidth, L.HeaderButton, L.PageHeaderHeight, L.FooterHeight, L.PagePadding = 172, 36, 48, 0, 10
L.HeaderReserve = 8 + L.HeaderButtons * L.HeaderButton + 8
end
local size = toPixels(info.Size)
size = Vector2.new(math.max(size.X, L.MinWindow.X), math.max(size.Y, L.MinWindow.Y))
local ScreenGui = New("ScreenGui", {
Name = "FishyUI",
ResetOnSpawn = false,
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = info.AlwaysOnTop and 1000 or 100,
}, nil)
self.ScreenGui = ScreenGui -- joins the game further down, in one piece
local Holder = New("Frame", {
Name = "Window",
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0.5),
Position = info.Center and UDim2.fromScale(0.5, 0.5) or (info.Position + UDim2.fromOffset(size.X / 2, size.Y / 2)),
Size = UDim2.fromOffset(size.X, size.Y),
Visible = false,
ZIndex = 1,
}, ScreenGui)
local Scale = New("UIScale", { Scale = 1 }, Holder)
GlassShadow(Holder, 22, "ShadowTransparency", 0)
local Main = New("Frame", {
Name = "Main",
Size = UDim2.fromScale(1, 1),
ClipsDescendants = true,
ZIndex = 1,
}, Holder)
local MainPane = PaneMaterial(Main, info.CornerRadius, 50, true)
local Sheen = New("Frame", {
Name = "Sheen",
Size = UDim2.new(1, 0, 0.55, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 2,
}, Main)
local SheenCorner = Corner(Sheen, info.CornerRadius)
Themed(New("UIGradient", { Rotation = 90 }, Sheen), { Transparency = sheenTransparency })
W.ScreenGui, W.Holder, W.Scale, W.Main = ScreenGui, Holder, Scale, Main
local Overlay = New("Frame", {
Name = "Overlay",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 150,
}, Holder)
local Scrim = New("TextButton", {
Name = "Scrim",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(-4000, -4000),
Size = UDim2.new(1, 8000, 1, 8000),
Visible = false,
ZIndex = 1,
}, Overlay)
W.Overlay = Overlay
local activePopup
function W:OpenPopup(frame, onClose)
if activePopup then W:ClosePopup() end
frame.ZIndex = 10
frame.Parent = Overlay
if not frame:FindFirstChild("PopupCatcher") then
New("TextButton", {
Name = "PopupCatcher",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 0,
}, frame)
end
Scrim.Visible = true
activePopup = { Frame = frame, OnClose = onClose }
end
function W:ClosePopup()
local popup = activePopup
if not popup then return end
activePopup = nil
Scrim.Visible = false
if popup.OnClose then popup.OnClose() else popup.Frame:Destroy() end
end
Scrim.MouseButton1Click:Connect(function() W:ClosePopup() end)
Scrim.MouseButton2Click:Connect(function() W:ClosePopup() end)
function W:ToLocal(absolute)
return (absolute - Holder.AbsolutePosition) / Scale.Scale
end
function W:PlacePopup(frame, anchor, gap, height)
local topLeft = W:ToLocal(anchor.AbsolutePosition)
local anchorSize = anchor.AbsoluteSize / Scale.Scale
local width = frame.Size.X.Offset
local windowSize = Holder.Size
local x = width >= anchorSize.X - 1 and topLeft.X or (topLeft.X + anchorSize.X - width)
x = math.clamp(x, 8, math.max(8, windowSize.X.Offset - width - 8))
local below = topLeft.Y + anchorSize.Y + gap
if below + height > windowSize.Y.Offset - 8 and topLeft.Y - gap - height > 8 then
frame.AnchorPoint = Vector2.new(0, 1)
frame.Position = UDim2.fromOffset(x, math.max(height + 8, topLeft.Y - gap))
else
frame.AnchorPoint = Vector2.new(0, 0)
frame.Position = UDim2.fromOffset(x, math.clamp(below, 8, math.max(8, windowSize.Y.Offset - height - 8)))
end
end
local Tooltip, TooltipText, TooltipScale -- built for the first tooltip shown
local function buildTooltip()
Tooltip = New("Frame", {
Name = "Tooltip",
Size = UDim2.fromOffset(0, 0),
AutomaticSize = Enum.AutomaticSize.XY,
Visible = false,
ZIndex = 50,
}, Overlay)
PopupMaterial(Tooltip, 8, 20)
New("UIPadding", {
PaddingTop = UDim.new(0, 6),
PaddingBottom = UDim.new(0, 6),
PaddingLeft = UDim.new(0, 9),
PaddingRight = UDim.new(0, 9),
}, Tooltip)
TooltipText = Themed(Text(Tooltip, {
FontFace = FONT_MEDIUM,
TextSize = 12,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
AutomaticSize = Enum.AutomaticSize.XY,
Size = UDim2.fromOffset(0, 0),
ZIndex = 51,
}), { TextColor3 = "TextSecondary" })
New("UISizeConstraint", { MaxSize = Vector2.new(240, 400) }, TooltipText)
TooltipScale = New("UIScale", { Scale = 1 }, Tooltip)
end
local tooltipTarget, tooltipToken = nil, 0
function W:ShowTooltip(target, text)
tooltipTarget = target
tooltipToken += 1
local token = tooltipToken
task.delay(0.35, function()
if token ~= tooltipToken or tooltipTarget ~= target or not target.Parent then return end
if not Tooltip then buildTooltip() end
TooltipText.Text = text
local topLeft = W:ToLocal(target.AbsolutePosition)
local targetSize = target.AbsoluteSize / Scale.Scale
Tooltip.Position = UDim2.fromOffset(
math.clamp(topLeft.X, 8, math.max(8, Holder.Size.X.Offset - 260)),
topLeft.Y + targetSize.Y + 6
)
TooltipScale.Scale = 0.94
Tooltip.Visible = true
Tween(TooltipScale, Motion.Pop, { Scale = 1 })
end)
end
function W:HideTooltip(target)
if target and target ~= tooltipTarget then return end
tooltipTarget = nil
tooltipToken += 1
if Tooltip then Tooltip.Visible = false end
end
local BrandHeader = New("Frame", {
Name = "BrandHeader",
BackgroundTransparency = 1,
Position = UDim2.fromOffset(L.SidebarInset + 8, 14),
Size = UDim2.new(0, L.SidebarWidth - L.SidebarInset * 2 - 8, 0, L.BrandHeight - 14),
ZIndex = 6,
}, Main)
local hasBrand = info.Brand ~= ""
local TitleLabel = Themed(Text(BrandHeader, {
Name = "Title",
Text = info.Title ~= "" and info.Title or "FishyUI",
TextSize = 16,
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, hasBrand and -8 or 0),
Size = UDim2.new(1, 0, 0, 20),
ZIndex = 6,
}), { TextColor3 = "TextPrimary" })
if hasBrand then
Themed(Text(BrandHeader, {
Name = "Brand",
Text = info.Brand,
FontFace = FONT_MEDIUM,
TextSize = 11,
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 10),
Size = UDim2.new(1, 0, 0, 14),
ZIndex = 6,
}), { TextColor3 = "TextMuted" })
end
local sidebarTop = L.BrandHeight + 12
local Sidebar = New("ScrollingFrame", {
Name = "Sidebar",
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.fromOffset(L.SidebarInset, sidebarTop),
Size = UDim2.new(0, L.SidebarWidth - L.SidebarInset * 2, 1, -(sidebarTop + L.FooterHeight + 6)),
CanvasSize = UDim2.new(),
ScrollBarThickness = 0,
ScrollingDirection = Enum.ScrollingDirection.Y,
ZIndex = 5,
}, Main)
local SidePlate = Themed(New("Frame", {
Name = "SidePlate",
Position = UDim2.fromOffset(8, 8),
Size = UDim2.new(0, L.SidebarWidth - 12, 1, -16),
BorderSizePixel = 0,
ZIndex = 1,
}, Main), {
BackgroundColor3 = plateColor("Sidebar"),
BackgroundTransparency = function() return Looks.Painted.Sidebar and 0.2 or 1 - Glass.CardFill * 0.84 end,
})
Shape.Corner(SidePlate, 10, "CardCorner", 12)
Themed(New("UIGradient", {}, SidePlate), paintBinding("Sidebar", 90))
local Content = New("Frame", {
Name = "Content",
BackgroundTransparency = 1,
Position = UDim2.fromOffset(L.SidebarWidth, 0),
Size = UDim2.new(1, -L.SidebarWidth, 1, -L.FooterHeight),
ClipsDescendants = true,
ZIndex = 5,
}, Main)
local DragLayer = New("Frame", {
Name = "DragLayer",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 100,
}, Holder)
W.Sidebar, W.Content, W.DragLayer = Sidebar, Content, DragLayer
local FooterLabel = Themed(Text(Main, {
Name = "Footer",
Text = info.Footer,
FontFace = FONT_MEDIUM,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Center,
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, 0),
Size = UDim2.new(1, -160, 0, L.FooterHeight),
Visible = not phone,
ZIndex = 15,
}), { TextColor3 = "TextMuted" })
local ResizeGrip = New("TextButton", {
Name = "ResizeGrip",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(1, 1),
Position = UDim2.new(1, -5, 1, -5),
Size = UDim2.fromOffset(L.ResizeGrip, L.ResizeGrip),
Visible = not phone,
ZIndex = 25,
}, Main)
local gripLines = {}
for _, stroke in ipairs({
{ center = Vector2.new(9.5, 9.5), size = Vector2.new(9, 1.5), rotation = 45 },
{ center = Vector2.new(10.75, 13), size = Vector2.new(5, 1.5), rotation = 0 },
{ center = Vector2.new(13, 10.75), size = Vector2.new(1.5, 5), rotation = 0 },
}) do
table.insert(gripLines, Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(stroke.center.X, stroke.center.Y),
Size = UDim2.fromOffset(stroke.size.X, stroke.size.Y),
Rotation = stroke.rotation,
BackgroundTransparency = 0.35,
BorderSizePixel = 0,
ZIndex = 26,
}, ResizeGrip), { BackgroundColor3 = "Glyph" }))
end
local windowResize
local function paintGrip(active)
for _, line in ipairs(gripLines) do
Tween(line, Motion.Hover, {
BackgroundColor3 = active and Glass.Accent or Glass.Glyph,
BackgroundTransparency = active and 0 or 0.35,
})
end
end
ResizeGrip.MouseEnter:Connect(function() paintGrip(true) end)
ResizeGrip.MouseLeave:Connect(function()
if not windowResize then paintGrip(false) end
end)
ResizeGrip.InputBegan:Connect(function(input)
if not isPointer(input) or W.Customizing then return end
windowResize = { start = input.Position, size = Holder.Size, pos = Holder.Position }
paintGrip(true)
local connection
connection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End then return end
connection:Disconnect()
windowResize = nil
paintGrip(false)
end)
end)
Library:GiveSignal(UserInputService.InputChanged:Connect(function(input)
if not windowResize or not isMove(input) then return end
local scale = Scale.Scale
local vp = screenArea()
local delta = input.Position - windowResize.start
local startW, startH = windowResize.size.X.Offset, windowResize.size.Y.Offset
local w = math.clamp(startW + delta.X / scale, L.MinWindow.X, math.max(L.MinWindow.X, vp.X * L.ViewportFill / scale))
local h = math.clamp(startH + delta.Y / scale, L.MinWindow.Y, math.max(L.MinWindow.Y, vp.Y * L.ViewportFill / scale))
local p = windowResize.pos
Holder.Size = UDim2.fromOffset(w, h)
Holder.Position = UDim2.new(p.X.Scale, p.X.Offset + (w - startW) * scale / 2, p.Y.Scale, p.Y.Offset + (h - startH) * scale / 2)
end))
local function dockWindow(origin)
local ss = ScreenGui.AbsoluteSize
local p = Holder.Position
local half = Vector2.new(Holder.Size.X.Offset, Holder.Size.Y.Offset) * Scale.Scale / 2
local center = Vector2.new(p.X.Scale * ss.X + p.X.Offset, p.Y.Scale * ss.Y + p.Y.Offset)
local top = GuiService:GetGuiInset().Y
local x, y = center.X, center.Y
if Window.ActiveTab then
local depth = half.X * 2 * L.RailPushDepth
if half.X - center.X > depth then
W.EnterPill("Left", origin)
return
elseif (center.X + half.X) - ss.X > depth then
W.EnterPill("Right", origin)
return
end
end
if phone then
Tween(Holder, Motion.Drop, { Position = origin })
return
end
if center.X - half.X < L.WindowEdgeMagnet then
x = half.X + L.WindowMargin
elseif ss.X - (center.X + half.X) < L.WindowEdgeMagnet then
x = ss.X - half.X - L.WindowMargin
end
if center.Y - half.Y - top < L.WindowEdgeMagnet then
y = top + L.WindowMargin + half.Y
elseif ss.Y - (center.Y + half.Y) < L.WindowEdgeMagnet then
y = ss.Y - half.Y - L.WindowMargin
end
if math.abs(x - center.X) > 0.5 or math.abs(y - center.Y) > 0.5 then
Tween(Holder, Motion.Drop, { Position = UDim2.fromOffset(x, y) })
end
end
function W:BindDrag(handle)
handle.InputBegan:Connect(function(input)
if not isPointer(input) or W.Customizing then return end
if W.Shape == "up" then return W.PullSheet(input) end
local start, origin = input.Position, Holder.Position
local moved = false
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if not isMove(changed) then return end
local delta = changed.Position - start
moved = moved or delta.Magnitude > 2
Holder.Position = UDim2.new(origin.X.Scale, origin.X.Offset + delta.X, origin.Y.Scale, origin.Y.Offset + delta.Y)
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End then return end
moveConnection:Disconnect()
endConnection:Disconnect()
if moved then dockWindow(origin) end
end)
end)
end
BrandHeader.Active = true
W:BindDrag(BrandHeader)
local phoneScale, Grabber = 1, nil
function W.PullSheet(input)
local start, rest = input.Position.Y, Holder.Position
local pulled = 0
local moveConnection, endConnection
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if not isMove(changed) then return end
pulled = math.max(0, changed.Position.Y - start)
Holder.Position = rest + UDim2.fromOffset(0, pulled)
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
moveConnection:Disconnect()
endConnection:Disconnect()
if pulled > 90 then
W.AfterPour = function() Holder.Position = rest end
Library:Toggle(false)
elseif pulled > 0 then
Tween(Holder, Motion.Drop, { Position = rest })
end
end)
end
function W.Arrange()
if not phone then return end
local room = screenArea()
local up = room.Y > room.X
local shape = up and "up" or "side"
if up then
phoneScale = math.clamp((room.X - 12) / 322, 1, 1.25)
local height = math.min(room.Y * 0.72, 640)
Holder.Size = UDim2.fromOffset(math.floor((room.X - 12) / phoneScale), math.floor(height / phoneScale))
Holder.Position = UDim2.new(0.5, 0, 1, -math.floor(height / 2) - 4)
else
phoneScale = math.clamp((room.X - 16) / 636, 1, 1.25)
local width, height = math.min(room.X - 16, 820), room.Y - 12
Holder.Size = UDim2.fromOffset(math.floor(width / phoneScale), math.floor(height / phoneScale))
Holder.Position = UDim2.fromScale(0.5, 0.5)
end
Scale.Scale = W:FitScale()
W.Shape = shape
BrandHeader.Visible = not up
local indent = 0
if up then
local bar = 60
Sidebar.Position, Sidebar.Size = UDim2.new(0, 10, 1, -bar - 4), UDim2.new(1, -20, 0, bar - 4)
Sidebar.ScrollingDirection = Enum.ScrollingDirection.X
SidePlate.Position, SidePlate.Size = UDim2.new(0, 6, 1, -bar - 6), UDim2.new(1, -12, 0, bar)
Content.Position, Content.Size = UDim2.fromOffset(0, 8), UDim2.new(1, 0, 1, -bar - 18)
if not Grabber then
Grabber = Themed(New("Frame", {
Name = "Grabber", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(34, 4),
BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 22,
}, Main), { BackgroundColor3 = "Rim" })
Corner(Grabber, 2)
end
else
local free = GuiService.TopbarInset
local left, top = (room.X - Holder.Size.X.Offset * phoneScale) / 2, 6
local below = if free.Min.X > left + 20 then math.max(0, (free.Max.Y - top) / phoneScale - 8) else 0
local head = L.BrandHeight + 2 + below
BrandHeader.Position = UDim2.fromOffset(L.SidebarInset + 8, 10 + below)
Sidebar.Position, Sidebar.Size = UDim2.fromOffset(L.SidebarInset, head), UDim2.new(0, L.SidebarWidth - L.SidebarInset * 2, 1, -head - 14)
Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
SidePlate.Position, SidePlate.Size = UDim2.fromOffset(8, 8), UDim2.new(0, L.SidebarWidth - 12, 1, -16)
Content.Position, Content.Size = UDim2.fromOffset(L.SidebarWidth, 0), UDim2.new(1, -L.SidebarWidth, 1, 0)
indent = math.max(0, math.ceil((free.Min.X - left) / phoneScale) - L.SidebarWidth - L.PagePadding)
end
W.TitleIndent = indent
if Grabber then Grabber.Visible = up end
for _, button in ipairs({ W.MinimizeButton, W.CustomizeButton }) do
button.Position = UDim2.new(1, button.Position.X.Offset, 0, up and 14 or 6)
end
if W.ArrangeTabs then W.ArrangeTabs() end
end
local MinimizeButton = HeaderButton(Main, "Minimize", phone and -8 or -14, true)
local MinimizeBar = Themed(New("Frame", {
Name = "Bar",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(11, 2),
BorderSizePixel = 0,
ZIndex = 21,
}, MinimizeButton), { BackgroundColor3 = "TextPrimary" })
Corner(MinimizeBar, 1)
MinimizeButton.MouseEnter:Connect(function() Tween(MinimizeBar, Motion.Hover, { Size = UDim2.fromOffset(13, 2) }) end)
MinimizeButton.MouseLeave:Connect(function() Tween(MinimizeBar, Motion.Hover, { Size = UDim2.fromOffset(11, 2) }) end)
MinimizeButton.MouseButton1Click:Connect(function() Library:Toggle(false) end)
local CustomizeButton = HeaderButton(Main, "Customize", phone and -8 - L.HeaderButton or -14 - L.HeaderButton - 6, phone)
CustomizeGlyph(CustomizeButton, 21)
CustomizeButton.MouseButton1Click:Connect(function() Library:OpenCustomize() end)
W.MinimizeButton, W.CustomizeButton = MinimizeButton, CustomizeButton
function W:OnThemeChanged() end
setmetatable(self, { __index = function(library, key)
if key ~= "KeybindFrame" or library.Unloaded then return nil end
library.KeybindFrame = BuildKeybindFrame(ScreenGui)
return rawget(library, "KeybindFrame")
end })
function W:FitScale()
if phone then return phoneScale * Library.DPIScale end
local vp = screenArea()
local s = Holder.Size
local fit = math.min(1, vp.X * L.ViewportFill / s.X.Offset, vp.Y * L.ViewportFill / s.Y.Offset)
return math.max(0.4, fit) * Library.DPIScale
end
function W:KeepOnScreen(position, scale)
if phone then return position end -- W.Arrange has put it where it belongs
local area, top = screenArea(), screenTop()
local half = Vector2.new(Holder.Size.X.Offset, Holder.Size.Y.Offset) * scale / 2
local function fit(at, share, low, high, size)
local center = share * size + at
if low > high then return at end -- no room to be choosy
return at + math.clamp(center, low, high) - center
end
return UDim2.new(
position.X.Scale, fit(position.X.Offset, position.X.Scale, half.X, area.X - half.X, area.X),
position.Y.Scale, fit(position.Y.Offset, position.Y.Scale, math.min(top + half.Y, area.Y - half.Y), area.Y - half.Y, area.Y)
)
end
function Window:_rescale()
W.Arrange()
if W.Customizing then return W.Customizing.Place(true) end
Scale.Scale = W:FitScale()
Holder.Position = W:KeepOnScreen(Holder.Position, Scale.Scale)
end
Telemetry.Start()
BuildTabs(W)
BuildPill(W)
W.Pods = {}
W.OpenAttachments = function() end
W.PinControl = function() end
BuildCustomize(W)
W.OpenCursors = function() end
mountGui(ScreenGui)
W.Arrange()
local camera = Workspace.CurrentCamera
if camera then
Library:GiveSignal(camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
Window:_rescale()
if W.OnViewportChanged then W.OnViewportChanged() end
end))
end
Library:GiveSignal(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() Window:_rescale() end))
if phone then
Library:GiveSignal(GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() Window:_rescale() end))
end
Library:GiveSignal(UserInputService.InputBegan:Connect(function(input)
if not Library.PlayerActed and Holder.Visible and isPointer(input) then
local at, topLeft, extent = input.Position, Holder.AbsolutePosition, Holder.AbsoluteSize
Library.PlayerActed = at.X >= topLeft.X and at.Y >= topLeft.Y and at.X <= topLeft.X + extent.X and at.Y <= topLeft.Y + extent.Y
end
if UserInputService:GetFocusedTextBox() then return end
local key = resolveKeyCode(Library.ToggleKeybind)
if key and input.KeyCode == key then Library:Toggle() end
end))
function Window:SetCornerRadius(radius)
Library.CornerRadius = radius
MainPane.Corner.CornerRadius = UDim.new(0, radius)
MainPane.Specular.Size = UDim2.new(1, -radius * 4, 0, 1)
MainPane.Edge.SliceScale = math.max(radius, 1) / L.SliceBaseRadius
SheenCorner.CornerRadius = UDim.new(0, radius)
if W.Customizing then W.Customizing.Corner(radius) end
end
function Window:SetFooter(text)
FooterLabel.Text = text
end
function Window:SetTitle(text)
TitleLabel.Text = text
W.RetitlePill(text)
end
function Window:SetAlwaysOnTop(value)
Window.AlwaysOnTop = value
ScreenGui.DisplayOrder = value and 1000 or 100
end
Window._W = W
Window.Holder = Holder
Window.Main = Main
function Window:ShowSetup(callback)
BuildSetupFlow(W, callback or function() Library:Toggle(true) end)
end
if info.AutoShow then
if info.ThemeSelect == false then
Library:Toggle(true)
else
BuildSetupFlow(W, function() Library:Toggle(true) end)
end
end
return Window
end

-- ===== 21_tabs.lua =====
BuildTabs = function(W)
local Window, Sidebar, Content, DragLayer, Scale = W.Window, W.Sidebar, W.Content, W.DragLayer, W.Scale
local CHIP_WIDTH = L.SidebarWidth - L.SidebarInset * 2
local TabDrag -- the lifted tab, if any
local IndicatorTrack = New("Frame", {
Name = "Indicator",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, L.TabHeight),
Visible = false,
ZIndex = 6,
}, Sidebar)
local IndicatorLens, IndicatorEdge = GlassLens(IndicatorTrack, L.TabRadius, 6)
local Indicator = LiquidMover(IndicatorTrack, IndicatorLens, Springs.TabLens, IndicatorEdge)
Indicator:SetTarget(function()
local tab = Window.ActiveTab
if not tab then return 0 end
if TabDrag and TabDrag.tab == tab then return tab.SlotY end
return tab.Entry.Position.Y.Offset
end)
local SlotBody, SlotRim, DropSlot
local function buildDropSlot()
if DropSlot then return end
local SlotTrack = New("Frame", {
Name = "DropSlot",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, L.TabHeight),
ZIndex = 5,
}, Sidebar)
SlotBody = Themed(New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 5,
}, SlotTrack), { BackgroundColor3 = "LensTint" })
Corner(SlotBody, L.TabRadius)
SlotRim = Themed(New("UIStroke", { Thickness = 1, Transparency = 1 }, SlotBody), { Color = "Rim" })
DropSlot = LiquidMover(SlotTrack, SlotBody, Springs.Slot)
DropSlot:SetTarget(function() return TabDrag and TabDrag.tab.SlotY or 0 end)
end
local function drawerHeight(tab)
if not tab.Open or #tab.Sections == 0 then return 0 end
return L.DrawerPadTop + #tab.Sections * L.SubHeight + L.DrawerPadBottom
end
local function beadY(index)
return L.DrawerPadTop + (index - 1) * L.SubHeight + (L.SubHeight - L.BeadHeight) / 2
end
local canvasHeight = nil
local dots -- under the open tab, in the bar of an upright phone
local function layoutBar(animate)
local wide = Sidebar.AbsoluteSize.X / Scale.Scale
local count = #Window.Tabs
local step = count <= 5 and wide / math.max(1, count) or math.max(58, wide / 5.35)
for i, tab in ipairs(Window.Tabs) do
tab.SlotY, tab.RestY = 0, nil
tab.Entry.AnchorPoint = Vector2.zero
tab.Entry.Position, tab.Entry.Size = UDim2.fromOffset(math.floor((i - 1) * step), 0), UDim2.new(0, math.floor(step), 1, 0)
end
Sidebar.CanvasSize = UDim2.fromOffset(math.floor(count * step), 0)
canvasHeight = nil
local at = table.find(Window.Tabs, Window.ActiveTab)
if not at then return end
if not dots then
dots = New("Frame", { Name = "Dots", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(23, 3), ZIndex = 11 }, Sidebar)
for i = 0, 4 do
Themed(New("Frame", { BorderSizePixel = 0, Position = UDim2.fromOffset(i * 5, 0), Size = UDim2.fromOffset(3, 3), ZIndex = 11 }, dots), {
BackgroundColor3 = function() return Glass.AccentDeep:Lerp(Glass.Accent, i / 4) end,
})
end
end
dots.Visible = true
local spot = { Position = UDim2.new(0, math.floor((at - 0.5) * step), 1, -3) }
local scroll = { CanvasPosition = Vector2.new(math.clamp((at - 0.5) * step - wide / 2, 0, math.max(0, count * step - wide)) * Scale.Scale, 0) }
if animate then
Tween(dots, Motion.Settle, spot)
Tween(Sidebar, Motion.Settle, scroll)
else
dots.Position, Sidebar.CanvasPosition = spot.Position, scroll.CanvasPosition
end
end
local function layout(animate, order, floating, tweenInfo)
if W.Shape == "up" then return layoutBar(animate) end
local y = 0
for _, tab in ipairs(order or Window.Tabs) do
tab.SlotY = y
if tab == floating then
y += L.TabHeight + L.TabGap
else
local drawer = drawerHeight(tab)
local moving = tab.EntryTween
if moving and moving.PlaybackState == Enum.PlaybackState.Completed then moving = nil end
if moving or tab.RestY ~= y or tab.RestDrawer ~= drawer then
tab.RestY, tab.RestDrawer = y, drawer
local entryGoal = { Position = UDim2.new(0.5, 0, 0, y), Size = UDim2.new(1, 0, 0, L.TabHeight + drawer) }
local drawerGoal = { Size = UDim2.new(1, 0, 0, drawer) }
if moving then moving:Cancel() end
tab.EntryTween = nil
if animate then
tab.EntryTween = Tween(tab.Entry, tweenInfo or Motion.Reflow, entryGoal)
Tween(tab.Drawer, tweenInfo or Motion.Reflow, drawerGoal)
else
tab.Entry.Position, tab.Entry.Size = entryGoal.Position, entryGoal.Size
tab.Drawer.Size = drawerGoal.Size
end
end
y += L.TabHeight + drawer + L.TabGap
end
end
local canvas = math.max(0, y - L.TabGap)
if canvas ~= canvasHeight then
canvasHeight = canvas
Sidebar.CanvasSize = UDim2.fromOffset(0, canvas)
end
if animate then Indicator:Wake(0.7) else Indicator:Snap() end
end
local function paintTab(tab)
local on = tab == Window.ActiveTab
Tween(tab.Label, Motion.Hover, { TextColor3 = on and Glass.TextPrimary or Glass.TextSecondary })
if tab.IconImage then
Tween(tab.IconImage, Motion.Hover, { ImageColor3 = on and Glass.Accent or Glass.Glyph })
end
for _, part in ipairs(tab.ChevronParts) do
Tween(part, Motion.Hover, { [tab.ChevronColor] = on and Glass.TextSecondary or Glass.TextMuted })
end
Tween(tab.Hover, Motion.Hover, { BackgroundTransparency = 1 })
end
local function paintTabs()
for _, tab in ipairs(Window.Tabs) do paintTab(tab) end
end
local function openDrawerEffects(tab)
tab.EffectToken += 1
local token = tab.EffectToken
tab.Fold(true)
tab.BuildDrawer()
Tween(tab.Rail, Motion.FadeIn, { BackgroundTransparency = 0.8 })
for i, section in ipairs(tab.Sections) do
local label = section.Label
label.TextTransparency = 1
label.Position = UDim2.fromOffset(L.SubLabelX + 8, 0)
task.delay(0.06 + i * 0.035, function()
if tab.EffectToken ~= token then return end
Tween(label, Motion.FadeIn, { TextTransparency = 0, Position = UDim2.fromOffset(L.SubLabelX, 0) })
end)
end
tab.BeadBody.BackgroundTransparency = 1
tab.BeadGlow.ImageTransparency = 1
task.delay(0.14, function()
if tab.EffectToken ~= token then return end
Tween(tab.BeadBody, Motion.FadeIn, { BackgroundTransparency = 0 })
Tween(tab.BeadGlow, Motion.FadeIn, { ImageTransparency = 0.5 })
end)
end
local function closeDrawerEffects(tab)
tab.EffectToken += 1
tab.Fold(false)
if not tab.Rail then return end
Tween(tab.Rail, Motion.FadeOut, { BackgroundTransparency = 1 })
Tween(tab.BeadBody, Motion.FadeOut, { BackgroundTransparency = 1 })
Tween(tab.BeadGlow, Motion.FadeOut, { ImageTransparency = 1 })
for _, section in ipairs(tab.Sections) do
Tween(section.Label, Motion.FadeOut, { TextTransparency = 1, Position = UDim2.fromOffset(L.SubLabelX, 0) })
end
end
local function playPageIntro(tab)
tab.IntroToken += 1
local token = tab.IntroToken
for i, section in ipairs(tab.Sections) do
local card = section.Box.Card
local stroke = card:FindFirstChildOfClass("UIStroke")
card.BackgroundTransparency = 1
if stroke then stroke.Transparency = 1 end
task.delay(0.03 + (i - 1) * 0.045, function()
if tab.IntroToken ~= token then
card.BackgroundTransparency = cardTransparency()
if stroke then stroke.Transparency = cardRim() end
return
end
Tween(card, Motion.Intro, { BackgroundTransparency = cardTransparency() })
if stroke then Tween(stroke, Motion.Intro, { Transparency = cardRim() }) end
end)
end
end
local function selectSection(tab, section, instant)
local previous = tab.ActiveSection
if previous == section then return end
tab.ActiveSection = section
if not tab.Bead then return end -- the drawer is drawn from this when it is built
if previous then Tween(previous.Label, Motion.Hover, { TextColor3 = Glass.TextMuted }) end
tab.Bead:SetTarget(beadY(section.Index))
if instant then
section.Label.TextColor3 = Glass.TextPrimary
tab.Bead:Snap()
else
Tween(section.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
end
end
local function slotInWindow(slotY)
return Vector2.new(Sidebar.Position.X.Offset, Sidebar.Position.Y.Offset + slotY - Sidebar.CanvasPosition.Y)
end
local Carrier = { entry = nil, x = 0, y = 0, vx = 0, vy = 0, tx = 0, ty = 0, rotation = 0, homing = nil, onLanded = nil }
function Carrier:Step(dt)
if self.homing then
local home = self.homing()
self.tx, self.ty = home.X, home.Y
end
local stiffness = self.homing and 240 or 700
local damping = 2 * math.sqrt(stiffness) * (self.homing and 0.6 or 0.85)
self.vx += (stiffness * (self.tx - self.x) - damping * self.vx) * dt
self.vy += (stiffness * (self.ty - self.y) - damping * self.vy) * dt
self.x += self.vx * dt
self.y += self.vy * dt
local lean = math.clamp(self.vx * 0.01, -7, 7)
self.rotation += (lean - self.rotation) * math.min(1, dt * 14)
local settled = math.abs(self.tx - self.x) < 0.3 and math.abs(self.ty - self.y) < 0.3
and math.abs(self.vx) < 3 and math.abs(self.vy) < 3 and math.abs(self.rotation) < 0.1
if not settled then return true end
if self.homing then
self.homing = nil
local landed = self.onLanded
self.onLanded = nil
if landed then landed() end
end
return false
end
function Carrier:Render()
if self.entry then
self.entry.Position = UDim2.fromOffset(self.x + CHIP_WIDTH / 2, self.y)
self.entry.Rotation = self.rotation
end
Indicator:Wake(0.1)
DropSlot:Wake(0.1)
end
local function showDropSlot(visible)
if visible then
DropSlot:Snap()
Tween(SlotBody, Motion.FadeIn, { BackgroundTransparency = 0.94 })
Tween(SlotRim, Motion.FadeIn, { Transparency = 0.55 })
else
Tween(SlotBody, Motion.FadeOut, { BackgroundTransparency = 1 })
Tween(SlotRim, Motion.FadeOut, { Transparency = 1 })
end
end
local function slotFor(centerY, others)
local y = 0
for i, tab in ipairs(others) do
local height = L.TabHeight + drawerHeight(tab)
if centerY < y + height / 2 then return i end
y += height + L.TabGap
end
return #others + 1
end
local function beginTabDrag(tab)
if TabDrag then return end
W:ClosePopup()
local wasOpen = tab.Open
if wasOpen then
tab.Open = false
tab.EffectToken += 1
tab.Fold(false)
end
if tab.Rail then
tab.Rail.BackgroundTransparency = 1
tab.BeadBody.BackgroundTransparency = 1
tab.BeadGlow.ImageTransparency = 1
for _, section in ipairs(tab.Sections) do section.Label.TextTransparency = 1 end
end
buildDropSlot()
tab.RestY = nil -- it leaves its place
tab.Drawer.Size = UDim2.new(1, 0, 0, 0)
if tab.EntryTween then
tab.EntryTween:Cancel()
tab.EntryTween = nil
end
local start = slotInWindow(tab.Entry.Position.Y.Offset)
TabDrag = { tab = tab, wasOpen = wasOpen, start = start, order = table.clone(Window.Tabs) }
TabDrag.slot = table.find(TabDrag.order, tab)
tab.Entry.Parent = DragLayer
tab.Entry.Size = UDim2.fromOffset(CHIP_WIDTH, L.TabHeight)
tab.Entry.Position = UDim2.fromOffset(start.X + CHIP_WIDTH / 2, start.Y)
tab.EntryScale = tab.EntryScale or New("UIScale", { Scale = 1 }, tab.Entry)
tab.LiftShadow = tab.LiftShadow or GlassShadow(tab.Entry, 14, 1, 8)
Tween(tab.EntryScale, Motion.Pop, { Scale = L.LiftScale })
Tween(tab.LiftShadow, Motion.Pop, { ImageTransparency = 0.35 })
tab.LiftRim = tab.LiftRim or Themed(New("UIStroke", {
ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 1,
}, tab.Button), { Color = "Rim" })
Tween(tab.LiftRim, Motion.Pop, { Transparency = 0.35 })
Tween(tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
tab.Button.BackgroundColor3 = glassAt(0.3)
Tween(tab.Button, Motion.Press, { BackgroundTransparency = 0.04 })
Indicator:SetPressed(false)
Sidebar.ScrollingEnabled = false
if Window.ActiveTab ~= tab then showDropSlot(true) end
Carrier.entry, Carrier.homing, Carrier.onLanded = tab.Entry, nil, nil
Carrier.x, Carrier.y, Carrier.tx, Carrier.ty = start.X, start.Y, start.X, start.Y
Carrier.vx, Carrier.vy, Carrier.rotation = 0, 0, 0
Animator.Wake(Carrier)
layout(true, TabDrag.order, tab, Motion.DragReflow)
end
local function moveTabDrag(dx, dy)
local drag = TabDrag
if not drag or drag.releasing then return end
local tab = drag.tab
local x, y = drag.start.X + dx, drag.start.Y + dy
local others = without(Window.Tabs, tab)
local listCenter = y - Sidebar.Position.Y.Offset + Sidebar.CanvasPosition.Y + L.TabHeight / 2
local slot = slotFor(listCenter, others)
if slot ~= drag.slot then
drag.slot = slot
table.insert(others, slot, tab)
drag.order = others
layout(true, drag.order, tab, Motion.DragReflow)
Tween(tab.EntryScale, Motion.Press, { Scale = L.LiftScale + 0.025 })
task.delay(Motion.Press.Time, function()
if TabDrag == drag and not drag.releasing then Tween(tab.EntryScale, Motion.Pop, { Scale = L.LiftScale }) end
end)
end
local home = slotInWindow(tab.SlotY)
local pull = math.clamp(1 - (Vector2.new(x, y) - home).Magnitude / L.MagnetRange, 0, 1)
pull *= pull
Carrier.tx, Carrier.ty = x + (home.X - x) * pull, y + (home.Y - y) * pull
Animator.Wake(Carrier)
end
local function endTabDrag(instant)
local drag = TabDrag
if not drag then return end
local tab = drag.tab
local function land()
if TabDrag ~= drag then return end
TabDrag = nil
Carrier.entry, Carrier.homing, Carrier.onLanded = nil, nil, nil
local changed = false
for i, t in ipairs(drag.order) do
if Window.Tabs[i] ~= t then
changed = true
break
end
end
Window.Tabs = drag.order
tab.Entry.Parent = Sidebar
tab.Entry.Rotation = 0
tab.Entry.Size = UDim2.new(1, 0, 0, L.TabHeight)
tab.Entry.Position = UDim2.new(0.5, 0, 0, tab.SlotY)
Tween(tab.EntryScale, Motion.Drop, { Scale = 1 })
Tween(tab.LiftShadow, Motion.Settle, { ImageTransparency = 1 })
Tween(tab.Button, Motion.Settle, { BackgroundTransparency = 1 }).Completed:Connect(function()
if not (TabDrag and TabDrag.tab == tab) then tab.Button.BackgroundColor3 = Glass.LensTint end
end)
Tween(tab.LiftRim, Motion.Settle, { Transparency = 1 })
showDropSlot(false)
Sidebar.ScrollingEnabled = true
if drag.wasOpen and Window.ActiveTab == tab and #tab.Sections > 0 then
tab.Open = true
openDrawerEffects(tab)
end
layout(true)
paintTabs()
if changed and Window.OnTabOrderChanged then
task.spawn(Window.OnTabOrderChanged, Window:GetTabOrder())
end
end
if instant then
land()
return
end
if drag.releasing then return end
drag.releasing = true
Tween(tab.EntryScale, Motion.Settle, { Scale = 1.02 })
Carrier.homing = function() return slotInWindow(tab.SlotY) end
Carrier.onLanded = land
Animator.Wake(Carrier)
end
W.EndTabDrag = function() endTabDrag(true) end
function Window:AddTab(name, icon, description)
if typeof(name) == "table" then
icon, description, name = name.Icon, name.Description, name.Name
end
local host = newHost(W)
local Tab = setmetatable({ Name = name, Description = description, Sections = {}, Open = false, EffectToken = 0, IntroToken = 0, SlotY = 0, CardOrder = 0 }, host.Meta)
Tab.Host = host
local function isActive() return Window.ActiveTab == Tab end
local Entry = New("Frame", {
Name = "Tab_" .. name,
AnchorPoint = Vector2.new(0.5, 0),
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, L.TabHeight),
ZIndex = 10,
}, Sidebar)
local Button = Themed(New("TextButton", {
Name = "Button",
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, L.TabHeight),
ZIndex = 10,
}, Entry), { BackgroundColor3 = "LensTint" })
Corner(Button, L.TabRadius)
local Hover = Button
local image, spot = resolveIcon(icon), nil
if not image then
spot = sheetIcon(icon, name)
image = spot and sheet()
end
if image then
Tab.IconImage = Themed(New("ImageLabel", {
Name = "Icon",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, L.RailX, 0.5, 0),
Size = UDim2.fromOffset(L.IconSize + 2, L.IconSize + 2),
BackgroundTransparency = 1,
Image = image,
ImageRectOffset = spot or Vector2.zero,
ImageRectSize = spot and Vector2.new(ICON_CELL, ICON_CELL) or Vector2.zero,
ScaleType = Enum.ScaleType.Fit,
ZIndex = 11,
}, Button), { ImageColor3 = function() return isActive() and Glass.Accent or Glass.Glyph end })
else
local ring = New("Frame", {
Name = "Icon",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, L.RailX, 0.5, 0),
Size = UDim2.fromOffset(7, 7),
BackgroundTransparency = 1,
ZIndex = 11,
}, Button)
Corner(ring, 3)
Themed(New("UIStroke", { Thickness = 1.2, Transparency = 0.2 }, ring), { Color = "Glyph" })
end
Tab.Label = Themed(Text(Button, {
Name = "Label",
Text = name,
TextSize = 14,
Position = UDim2.fromOffset(L.IconX + L.IconSize + 12, 0),
Size = UDim2.new(1, -(L.IconX + L.IconSize + 12 + 28), 1, 0),
ZIndex = 11,
}), { TextColor3 = function() return isActive() and Glass.TextPrimary or Glass.TextSecondary end })
Tab.Fold, Tab.Chevron, Tab.ChevronParts, Tab.ChevronColor = FoldMark(Button, 11, function() return isActive() and Glass.TextSecondary or Glass.TextMuted end)
Tab.Chevron.Visible = false
local Drawer = New("Frame", {
Name = "Drawer",
BackgroundTransparency = 1,
ClipsDescendants = true,
Position = UDim2.fromOffset(0, L.TabHeight),
Size = UDim2.new(1, 0, 0, 0),
ZIndex = 10,
}, Entry)
Tab.Entry, Tab.Button, Tab.Hover, Tab.Drawer = Entry, Button, Hover, Drawer
local Page, Scroller, LeftColumn, RightColumn
local programmaticScroll = 0
if W.Phone then description = nil end -- no room to spare for it
host:Mount(function()
Page = New("Frame", {
Name = "Page_" .. name,
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
Visible = Window.ActiveTab == Tab,
ZIndex = 5,
})
local PageHeader = New("Frame", {
Name = "Header",
BackgroundTransparency = 1,
Active = true,
Size = UDim2.new(1, 0, 0, L.PageHeaderHeight),
ZIndex = 5,
}, Page)
W:BindDrag(PageHeader)
Tab.PageTitle = Themed(Text(PageHeader, {
Name = "Title",
Text = name,
TextSize = 20,
Position = UDim2.fromOffset(L.PagePadding + 4, description and 12 or 0),
Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, description and 24 or L.PageHeaderHeight),
ZIndex = 6,
}), { TextColor3 = "TextPrimary" })
if W.Phone then W.PlaceTitle(Tab) end
if description then
Themed(Text(PageHeader, {
Text = description,
FontFace = FONT_MEDIUM,
TextSize = 12,
Position = UDim2.fromOffset(L.PagePadding + 4, 36),
Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, 16),
ZIndex = 6,
}), { TextColor3 = "TextMuted" })
end
Scroller = New("ScrollingFrame", {
Name = "Scroller",
BackgroundTransparency = 1,
BorderSizePixel = 0,
Position = UDim2.fromOffset(0, L.PageHeaderHeight),
Size = UDim2.new(1, 0, 1, -L.PageHeaderHeight),
CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollBarThickness = 3,
ScrollBarImageTransparency = 0.5,
ScrollingDirection = Enum.ScrollingDirection.Y,
ZIndex = 5,
}, Page)
Themed(Scroller, { ScrollBarImageColor3 = "Accent" })
New("UIPadding", {
PaddingTop = UDim.new(0, 2),
PaddingBottom = UDim.new(0, L.PagePadding),
PaddingLeft = UDim.new(0, L.PagePadding),
PaddingRight = UDim.new(0, L.PagePadding),
}, Scroller)
New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, Scroller)
local Columns = New("Frame", {
Name = "Columns",
BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 2,
}, Scroller)
local function column(side)
local frame = New("Frame", {
Name = side,
BackgroundTransparency = 1,
Position = UDim2.new(side == "Left" and 0 or 0.5, side == "Left" and 0 or L.ColumnGap / 2, 0, 0),
Size = UDim2.new(0.5, -L.ColumnGap / 2, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
}, Columns)
New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, frame)
return frame
end
LeftColumn, RightColumn = column("Left"), column("Right")
Tab.Columns = Columns
if W.Phone then W.ArrangeColumns(Tab) end
Tab.Page, Tab.Scroller = Page, Scroller
Scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
if os.clock() < programmaticScroll or #Tab.Sections == 0 then return end
local top, scale = Scroller.AbsolutePosition.Y, Scale.Scale
local current = Tab.Sections[1]
local currentY = current.Box.Card.AbsolutePosition.Y
for _, section in ipairs(Tab.Sections) do
local y = if section == Tab.Sections[1] then currentY else section.Box.Card.AbsolutePosition.Y
if (y - top) / scale <= 48 and y >= currentY then
current, currentY = section, y
end
end
selectSection(Tab, current, false)
end)
end)
host.Attach = function() Page.Parent = Content end
local function scrollToSection(section)
local offset = (section.Box.Card.AbsolutePosition.Y - Scroller.AbsolutePosition.Y) / Scale.Scale + Scroller.CanvasPosition.Y - 2
local maxScroll = math.max(0, Scroller.AbsoluteCanvasSize.Y / Scale.Scale - Scroller.AbsoluteSize.Y / Scale.Scale)
programmaticScroll = os.clock() + Motion.Scroll.Time + 0.05
Tween(Scroller, Motion.Scroll, { CanvasPosition = Vector2.new(0, math.clamp(offset, 0, maxScroll)) })
end
function Tab:Show()
if TabDrag then return end
W:ClosePopup()
W:HideTooltip()
if Window.ActiveTab == Tab then
if #Tab.Sections > 0 and not W.Phone then
Tab.Open = not Tab.Open
if Tab.Open then openDrawerEffects(Tab) else closeDrawerEffects(Tab) end
layout(true)
end
return
end
local previous = Window.ActiveTab
host.Scope.hidden = false
host:Build()
freshenScope(host.Scope)
Window.ActiveTab = Tab
playSound("Tab")
for _, other in ipairs(Window.Tabs) do
if other ~= Tab and other.Open then
other.Open = false
closeDrawerEffects(other)
end
end
if previous then
previous.Host.Scope.hidden = true
if previous.Host.Built then previous.Page.Visible = false end
end
Page.Visible = true
Scroller.Position = UDim2.fromOffset(0, L.PageHeaderHeight + 10)
Tween(Scroller, Motion.Settle, { Position = UDim2.fromOffset(0, L.PageHeaderHeight) })
playPageIntro(Tab)
if #Tab.Sections > 0 and not W.Phone then
Tab.Open = true
openDrawerEffects(Tab)
end
layout(true)
if previous then paintTab(previous) end
paintTab(Tab)
end
Button.MouseEnter:Connect(function()
if Window.ActiveTab ~= Tab and not TabDrag then
Tween(Hover, Motion.Hover, { BackgroundTransparency = 0.94 })
Tween(Tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
end
end)
Button.MouseLeave:Connect(function()
if TabDrag and TabDrag.tab == Tab then return end -- carried, it has a plate of its own
Tween(Hover, Motion.Hover, { BackgroundTransparency = 1 })
if Window.ActiveTab ~= Tab then
Tween(Tab.Label, Motion.Hover, { TextColor3 = Glass.TextSecondary })
end
Indicator:SetPressed(false)
end)
Button.MouseButton1Down:Connect(function()
if Window.ActiveTab == Tab and not TabDrag then Indicator:SetPressed(true) end
host:Build() -- a press is a click about to happen: have the page ready for it
end)
Button.MouseButton1Up:Connect(function() Indicator:SetPressed(false) end)
Button.MouseButton1Click:Connect(function()
if Tab.SuppressClick then
Tab.SuppressClick = false
return
end
Tab:Show()
end)
Button.InputBegan:Connect(function(input)
if not isPointer(input) or TabDrag or W.Shape == "up" then return end
Tab.SuppressClick = false
local start = input.Position
local lifted, held = false, false
local moveConnection, endConnection
local ready = task.delay(L.DragHold, function()
held = true
if TabDrag or Library.Unloaded then return end
Tab.EntryScale = Tab.EntryScale or New("UIScale", { Scale = 1 }, Tab.Entry)
Tween(Tab.EntryScale, Motion.Hover, { Scale = 1.03 })
end)
moveConnection = UserInputService.InputChanged:Connect(function(changed)
if not isMove(changed) then return end
local delta = changed.Position - start
if not lifted then
if delta.Magnitude < L.DragSlop or TabDrag then return end
if not held then
pcall(task.cancel, ready)
moveConnection:Disconnect()
return
end
lifted = true
Tab.SuppressClick = true
beginTabDrag(Tab)
end
moveTabDrag(delta.X / Scale.Scale, delta.Y / Scale.Scale)
end)
endConnection = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
pcall(task.cancel, ready)
moveConnection:Disconnect()
endConnection:Disconnect()
if lifted then endTabDrag() elseif held and Tab.EntryScale then Tween(Tab.EntryScale, Motion.Hover, { Scale = 1 }) end
end)
end)
local function buildSubTab(section)
local SubButton = New("TextButton", {
Name = "Sub_" .. section.Name,
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, L.DrawerPadTop + (section.Index - 1) * L.SubHeight),
Size = UDim2.new(1, 0, 0, L.SubHeight),
ZIndex = 11,
}, Drawer)
section.Label = Themed(Text(SubButton, {
Name = "Label",
Text = section.Title,
FontFace = FONT_MEDIUM,
TextSize = 13,
TextTransparency = Tab.Open and 0 or 1,
Position = UDim2.fromOffset(L.SubLabelX, 0),
Size = UDim2.new(1, -(L.SubLabelX + 8), 1, 0),
ZIndex = 12,
}), { TextColor3 = function() return Tab.ActiveSection == section and Glass.TextPrimary or Glass.TextMuted end })
SubButton.MouseEnter:Connect(function()
if Tab.ActiveSection ~= section then Tween(section.Label, Motion.Hover, { TextColor3 = Glass.TextSecondary }) end
end)
SubButton.MouseLeave:Connect(function()
if Tab.ActiveSection ~= section then Tween(section.Label, Motion.Hover, { TextColor3 = Glass.TextMuted }) end
end)
SubButton.MouseButton1Click:Connect(function()
selectSection(Tab, section, false)
scrollToSection(section)
end)
end
function Tab.BuildDrawer()
if Tab.Rail then return end
Tab.Rail = Themed(New("Frame", {
Name = "Rail",
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.fromOffset(L.RailX, 0),
Size = UDim2.fromOffset(1, L.DrawerPadTop + (#Tab.Sections - 0.5) * L.SubHeight),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 10,
}, Drawer), { BackgroundColor3 = "Rim" })
local BeadTrack = New("Frame", {
Name = "Bead",
BackgroundTransparency = 1,
Position = UDim2.fromOffset(L.RailX - L.BeadWidth / 2, 0),
Size = UDim2.fromOffset(L.BeadWidth, L.BeadHeight),
ZIndex = 11,
}, Drawer)
Tab.BeadGlow = Themed(New("ImageLabel", {
Name = "Glow",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(1, 18, 1, 16),
BackgroundTransparency = 1,
Image = Assets.Spark,
ImageTransparency = 1,
ZIndex = 11,
}, BeadTrack), { ImageColor3 = "Accent" })
Tab.BeadBody = Themed(New("Frame", {
Name = "Body",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 12,
}, BeadTrack), { BackgroundColor3 = "Accent" })
Corner(Tab.BeadBody, 2)
Tab.Bead = LiquidMover(BeadTrack, Tab.BeadBody, Springs.Bead)
for _, section in ipairs(Tab.Sections) do buildSubTab(section) end
if Tab.ActiveSection then
Tab.Bead:SetTarget(beadY(Tab.ActiveSection.Index))
Tab.Bead:Snap()
end
end
local function addSection(sectionName, box)
local index = #Tab.Sections + 1
local Section = { Name = sectionName, Title = sectionName, Index = index, Box = box }
table.insert(Tab.Sections, Section)
Tab.Chevron.Visible = not W.Phone -- a phone has no room for the list of cards under a tab
if not Tab.ActiveSection then Tab.ActiveSection = Section end
if Tab.Rail then
buildSubTab(Section)
Tab.Rail.Size = UDim2.fromOffset(1, L.DrawerPadTop + (index - 0.5) * L.SubHeight)
end
if Window.ActiveTab == Tab and not Tab.Open and not W.Phone then
Tab.Open = true
Tab.BuildDrawer()
Tab.Fold(true)
Tab.Rail.BackgroundTransparency = 0.8
Tab.BeadBody.BackgroundTransparency = 0
Tab.BeadGlow.ImageTransparency = 0.5
for _, s in ipairs(Tab.Sections) do s.Label.TextTransparency = 0 end
end
layout(false)
return Section
end
local function nextCardOrder()
Tab.CardOrder += 1
return Tab.CardOrder
end
function Tab:AddLeftGroupbox(groupName, groupIcon)
local groupbox = newGroupbox(W, host, function() return LeftColumn end, groupName, groupIcon, nextCardOrder())
addSection(groupName, groupbox)
return groupbox
end
function Tab:AddRightGroupbox(groupName, groupIcon)
local groupbox = newGroupbox(W, host, function() return RightColumn end, groupName, groupIcon, nextCardOrder())
addSection(groupName, groupbox)
return groupbox
end
local function addTabbox(getColumn, tabboxName)
local tabbox = newTabbox(W, host, getColumn, nextCardOrder())
local section = addSection(tabboxName or "Tabbox", tabbox)
local addTab = tabbox.AddTab
function tabbox:AddTab(tabName)
local tab = addTab(tabbox, tabName)
if not tabboxName then
local names = {}
for _, t in ipairs(tabbox.Tabs) do table.insert(names, t.Name) end
section.Title = table.concat(names, " / ")
if section.Label then section.Label.Text = section.Title end
end
return tab
end
return tabbox
end
function Tab:AddLeftTabbox(tabboxName) return addTabbox(function() return LeftColumn end, tabboxName) end
function Tab:AddRightTabbox(tabboxName) return addTabbox(function() return RightColumn end, tabboxName) end
local WarningBox, warningStroke, warningGlyph, warningTitle, warningText -- built when first used
local function showWarning(warning)
if not WarningBox then
if warning.Visible == false then return end
WarningBox = New("Frame", {
Name = "WarningBox",
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundColor3 = Glass.Warning,
BackgroundTransparency = 0.9,
BorderSizePixel = 0,
LayoutOrder = 1,
Visible = false,
}, Scroller)
Corner(WarningBox, L.CardRadius)
warningStroke = New("UIStroke", { Color = Glass.Warning, Transparency = 0.45, Thickness = 1 }, WarningBox)
local words = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, WarningBox)
New("UIPadding", {
PaddingTop = UDim.new(0, 10),
PaddingBottom = UDim.new(0, 12),
PaddingLeft = UDim.new(0, 40),
PaddingRight = UDim.new(0, 12),
}, words)
stackLayout(words, 2)
warningGlyph = New("TextLabel", {
BackgroundColor3 = Glass.Warning,
BorderSizePixel = 0,
Position = UDim2.fromOffset(12, 11),
Size = UDim2.fromOffset(18, 18),
Text = "!",
FontFace = FONT_BOLD,
TextSize = 13,
TextColor3 = Color3.fromRGB(30, 20, 5),
ZIndex = 3,
}, WarningBox)
Corner(warningGlyph, 9)
warningTitle = Text(words, { TextSize = 13, TextColor3 = Glass.Warning, Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 1 })
warningText = Themed(Text(words, {
FontFace = FONT_MEDIUM,
TextSize = 12,
RichText = true,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Top,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 2,
}), { TextColor3 = "TextSecondary" })
end
WarningBox.Visible = warning.Visible ~= false
local tone = warning.IsNormal and Glass.Accent or Glass.Warning
WarningBox.BackgroundColor3 = tone
warningStroke.Color = tone
warningGlyph.BackgroundColor3 = tone
warningGlyph.Text = warning.IsNormal and "i" or "!"
warningTitle.TextColor3 = tone
warningTitle.Text = warning.Title or "Notice"
warningText.Text = warning.Text or ""
end
local lastWarning
function Tab:UpdateWarningBox(warning)
local queued = lastWarning ~= nil
lastWarning = warning or {}
if host.Built then
showWarning(lastWarning)
elseif not queued then
host:Mount(function() showWarning(lastWarning) end)
end
end
function Tab:SelectSection(sectionName)
for _, section in ipairs(Tab.Sections) do
if section.Name == sectionName then
host:Build()
selectSection(Tab, section, false)
scrollToSection(section)
return
end
end
end
table.insert(Window.Tabs, Tab)
if not Window.ActiveTab then
Window.ActiveTab = Tab
host.Scope.hidden = false
host:Schedule()
IndicatorTrack.Visible = W.Shape ~= "up"
end
if W.Shape == "up" then W.DressTab(Tab) end
layout(false)
paintTab(Tab)
return Tab
end
function W.DressTab(tab)
local up = W.Shape == "up"
local icon, label = tab.Button:FindFirstChild("Icon"), tab.Label
tab.Button.Size = up and UDim2.fromScale(1, 1) or UDim2.new(1, 0, 0, L.TabHeight)
if icon then icon.Position = up and UDim2.new(0.5, 0, 0, 17) or UDim2.new(0, L.RailX, 0.5, 0) end
Sized[label], label.TextSize = nil, up and 11 or 14
if not up then sized(label) end
label.TextXAlignment = up and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
label.Position = up and UDim2.fromOffset(1, 29) or UDim2.fromOffset(L.IconX + L.IconSize + 12, 0)
label.Size = up and UDim2.new(1, -2, 0, 15) or UDim2.new(1, -(L.IconX + L.IconSize + 12 + 20), 1, 0)
if not up then tab.Entry.AnchorPoint = Vector2.new(0.5, 0) end
tab.RestY = nil
end
function W.ArrangeColumns(tab)
local columns = tab.Columns
if not columns then return end
local up, list = W.Shape == "up", columns:FindFirstChildOfClass("UIListLayout")
if up and not list then
New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, columns)
elseif list and not up then
list:Destroy()
end
for order, name in ipairs({ "Left", "Right" }) do
local column = columns[name]
column.LayoutOrder = order
column.Size = up and UDim2.fromScale(1, 0) or UDim2.new(0.5, -L.ColumnGap / 2, 0, 0)
column.Position = up and UDim2.new() or UDim2.new(order == 1 and 0 or 0.5, order == 1 and 0 or L.ColumnGap / 2, 0, 0)
end
end
function W.PlaceTitle(tab)
local x = L.PagePadding + 4 + (W.TitleIndent or 0)
tab.PageTitle.Position = UDim2.fromOffset(x, 0)
tab.PageTitle.Size = UDim2.new(1, -(x + L.HeaderReserve), 0, L.PageHeaderHeight)
end
function W.ArrangeTabs()
if TabDrag then W.EndTabDrag() end
local up = W.Shape == "up"
IndicatorTrack.Visible = not up and Window.ActiveTab ~= nil
if dots then dots.Visible = up end
for _, tab in ipairs(Window.Tabs) do
W.DressTab(tab)
if rawget(tab, "Columns") then W.ArrangeColumns(tab) end
if rawget(tab, "PageTitle") then W.PlaceTitle(tab) end
end
layout(false)
end
function Window:GetTabOrder()
local names = {}
for i, tab in ipairs(Window.Tabs) do names[i] = tab.Name end
return names
end
function Window:SetTabOrder(names)
if TabDrag then return end
local byName, ordered, used = {}, {}, {}
for _, tab in ipairs(Window.Tabs) do byName[tab.Name] = tab end
for _, tabName in ipairs(names) do
local tab = byName[tabName]
if tab and not used[tab] then
table.insert(ordered, tab)
used[tab] = true
end
end
for _, tab in ipairs(Window.Tabs) do
if not used[tab] then table.insert(ordered, tab) end
end
Window.Tabs = ordered
layout(true)
end
end

-- ===== 22_pill.lua =====
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local PILL = {
Tuck = { Length = 62, Depth = 9, Radius = 5, Join = 9 },
Rest = { Length = 104, Depth = 40, Radius = 15, Join = 13 },
ListWidth = 188, ListHead = 44, ListFoot = 42, ListRow = 34, ListRadius = 18, ListJoin = 16,
FloatHeight = 42,
Magnet = 72, -- let go this close to an edge, it clings to it
Catch = 30, -- carried this close to an edge, it clings to it straight away
Pull = 74, -- pulled this far from its edge, it comes off
TuckAfter = 4,
HoverDelay = 0.12,
LeaveDelay = 0.25,
}
local PILL_TOUCH = {
Tuck = { Length = 66, Depth = 11, Radius = 6, Join = 10 },
Rest = { Length = 110, Depth = 44, Radius = 16, Join = 14 },
ListWidth = 196, ListHead = 46, ListFoot = 38, ListRow = 44, ListRadius = 18, ListJoin = 16,
FloatHeight = 46,
Magnet = 72, Catch = 34, Pull = 84, TuckAfter = 4, HoverDelay = 0.12, LeaveDelay = 0.25,
}
local TOP, RIGHT, BOTTOM, LEFT = SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM, SIDE_LEFT
local PILL_SIDES = { "Top", "Right", "Bottom", "Left" }
local LookText = Text
BuildPill = function(W)
local function Text(parent, props) return LookText(parent, props, true) end
local Window, Holder, Scale, info = W.Window, W.Holder, W.Scale, W.Info
local titleText = info.BubbleText or ((info.Title ~= "" and info.Title) or "Menu")
local size = if Library.IsMobile then PILL_TOUCH else PILL
local shownOnce = false
local token = 0
local pill -- built the first time the window is minimised
local function build()
local self = { mode = "Hidden", docked = true, s = 0, sGoal = 0, sSpeed = 0 }
local Gui = New("ScreenGui", {
Name = "FishyUIPill",
ResetOnSpawn = false,
IgnoreGuiInset = true,
ScreenInsets = Enum.ScreenInsets.None,
ClipToDeviceSafeArea = false,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
DisplayOrder = W.ScreenGui.DisplayOrder + 1,
}, nil)
local Shape = New("Frame", { Name = "Bubble", BackgroundTransparency = 1, Visible = false }, Gui)
local Shadow = GlassShadow(Shape, 17, "ShadowTransparency", 1)
local Body = New("Frame", {
Name = "Body",
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
Size = UDim2.fromScale(1, 1),
ZIndex = 2,
}, Shape)
local put = PropertyCache()
local BodyCorner = Corner(Body, size.Rest.Radius)
Themed(New("UIGradient", { Rotation = 90 }, Body), { Color = solidGlass })
local BodyEdge = GlassEdge(Body, size.Rest.Radius, 0.8, 3)
local BodyRim = Themed(New("UIStroke", { Thickness = 1, Transparency = solidRim() }, Body), { Color = "Rim" })
local joins = {}
for i = 1, 2 do
joins[i] = EdgeJoin(Shape, 3)
joins[i].size = 0
end
local Clip = New("Frame", { Name = "Clip", BackgroundTransparency = 1, ClipsDescendants = true, Size = UDim2.fromScale(1, 1), ZIndex = 4 }, Shape)
local Inner = New("Frame", { Name = "Inner", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, Clip)
local function signal(parent)
local holder = New("Frame", { Name = "Signal", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(11, 11), ZIndex = 5 }, parent)
local bits = {}
for column = 0, 2 do
for row = 0, column do
bits[#bits + 1] = {
Column = column,
Frame = New("Frame", {
BorderSizePixel = 0,
Position = UDim2.fromOffset(column * 4, 8 - row * 4),
Size = UDim2.fromOffset(3, 3),
ZIndex = 5,
}, holder),
}
end
end
local strength
local function paint()
for _, bit in ipairs(bits) do
local lit = bit.Column < (strength or 0)
bit.Frame.BackgroundColor3 = if lit then Telemetry.StrengthColor(strength) else Glass.Glyph
bit.Frame.BackgroundTransparency = lit and 0 or 0.65
end
end
return holder, function(now, repaint)
if now == strength and not repaint then return end
strength = now
paint()
end
end
local Icon = Themed(New("ImageLabel", {
Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(20, 20), ScaleType = Enum.ScaleType.Fit, ZIndex = 5,
}, Inner), { ImageColor3 = solidAccent })
local Letter = Themed(Text(Inner, {
Name = "Letter", Text = "", TextSize = 16, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(24, 20),
TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 5,
}), { TextColor3 = solidAccent })
local Signal, paintSignal = signal(Inner)
local Ping = Themed(Text(Inner, {
Name = "Ping", Text = "--", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(36, 16),
TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, ZIndex = 5,
}), { TextColor3 = "TextPrimary" })
local Title = Themed(Text(Inner, {
Name = "Label", Text = titleText, TextSize = 14, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 41, 0.5, 0), Size = UDim2.new(1, -112, 0, 20), Visible = false, ZIndex = 5,
}), { TextColor3 = "TextPrimary" })
local titleWidth, floatWidth
local function fitTitle()
titleWidth = math.min(180, math.ceil(textWidth(titleText, 14, Enum.Font.GothamBold) / textScale() * 1.06) + 4)
floatWidth = 41 + titleWidth + 14 + 11 + 8 + 34 + 8
end
fitTitle()
local Sliver = New("Frame", { Name = "Sliver", BackgroundTransparency = 1, Position = UDim2.fromScale(0.5, 0.5), Visible = false, ZIndex = 5 }, Inner)
local slivers = {}
for i = 1, 3 do
slivers[i] = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Size = UDim2.fromOffset(3, 3), ZIndex = 5 }, Sliver)
Corner(slivers[i], 1)
end
local Hit = New("TextButton", { Name = "Hitbox", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, ZIndex = 6 }, Shape)
local function showIcon(on)
local tab = Window.ActiveTab
local image = tab and tab.IconImage
put(Icon, "Visible", on and image ~= nil)
put(Letter, "Visible", on and image == nil)
if not on then return end
if image then
put(Icon, "Image", image.Image)
put(Icon, "ImageRectOffset", image.ImageRectOffset)
put(Icon, "ImageRectSize", image.ImageRectSize)
else
put(Letter, "Text", (tab and tab.Name or titleText):sub(1, 1):upper())
end
end
local List -- built the first time it opens
local function refresh(repaint)
local strength = Telemetry.Strength(Telemetry.Ping)
local ping = Telemetry.Ping and tostring(math.floor(Telemetry.Ping + 0.5)) or "--"
if self.mode == "Tuck" then
if strength ~= self.sliverShown or repaint then
self.sliverShown = strength
for i, bit in ipairs(slivers) do
bit.BackgroundColor3 = if i <= math.max(1, strength) then Telemetry.StrengthColor(strength) else Glass.Glyph
bit.BackgroundTransparency = i <= math.max(1, strength) and 0 or 0.6
end
end
return
end
paintSignal(strength, repaint)
if Ping.Text ~= ping then Ping.Text = ping end
if List and self.mode == "List" then List.Refresh(strength, ping, repaint) end
end
Themed(Sliver, { BackgroundColor3 = function()
task.defer(function() if not Library.Unloaded and Shape.Visible then refresh(true) end end)
return solidAccent()
end })
local screen, inset = Vector2.new(1, 1), { 0, 0, 0, 0 }
local function measure()
screen = Gui.AbsoluteSize
local safe, whole = W.ScreenGui.AbsolutePosition, Gui.AbsolutePosition
local far = whole + screen - (safe + W.ScreenGui.AbsoluteSize)
inset = { safe.Y - whole.Y - 10, far.X - 10, far.Y - 10, safe.X - whole.X - 10 }
for i, v in ipairs(inset) do inset[i] = math.max(0, v) end
end
local function sideLength(side) return if side % 2 == 1 then screen.X else screen.Y end
local function sideStart(side)
if side == TOP then return 0 end
if side == RIGHT then return screen.X end
if side == BOTTOM then return screen.X + screen.Y end
return screen.X * 2 + screen.Y
end
local function around() return (screen.X + screen.Y) * 2 end
local function sideAt(s)
s = s % around()
for side = LEFT, RIGHT, -1 do
if s >= sideStart(side) then return side, s - sideStart(side) end
end
return TOP, s
end
local function nearest(p)
local x, y = math.clamp(p.X, 0, screen.X), math.clamp(p.Y, 0, screen.Y)
local gaps = { y, screen.X - x, screen.Y - y, x }
local side = TOP
for i = 2, 4 do if gaps[i] < gaps[side] then side = i end end
local along = ({ x, y, screen.X - x, screen.Y - y })[side]
return sideStart(side) + along, gaps[side], side
end
local function closest(s, from)
local lap = around()
return s + math.floor((from - s) / lap + 0.5) * lap
end
local function settleAt(s)
local side, u = sideAt(s)
local length = sideLength(side)
local low = size.Rest.Length / 2 + size.Rest.Join + 12
local from, to = low, length - low
if Library.IsMobile then
if side == RIGHT then to = math.min(to, length * 0.56) end
if side == LEFT then from = math.max(from, length * 0.44) end
if side == BOTTOM then from, to = math.max(from, length * 0.36), math.min(to, length * 0.64) end
end
if from > to then from, to = length / 2, length / 2 end
return s + math.clamp(u, from, to) - u
end
local function rectOn(side, from, to, depth)
if side == TOP then return from, 0, to, depth end
if side == RIGHT then return screen.X - depth, from, screen.X, to end
if side == BOTTOM then return screen.X - to, screen.Y - depth, screen.X - from, screen.Y end
return 0, screen.Y - to, depth, screen.Y - from
end
local function clingRect(s, length, depth)
local side, u = sideAt(s)
local edge = sideLength(side)
local past = u + length / 2 - edge
if past <= 0 then
past = u + length / 2
if past >= length then
return rectOn(side, u - length / 2, u + length / 2, depth + inset[side])
end
side = (side - 2) % 4 + 1 -- still leaving the edge before this one
end
local t = math.clamp(past / length, 0, 1)
local here, there = depth + (length - depth) * (1 - t) ^ 1.45, depth + (length - depth) * t ^ 1.45
local following = side % 4 + 1
local along, down = here + inset[following], there + inset[side]
if side == TOP then return screen.X - along, 0, screen.X, down end
if side == RIGHT then return screen.X - down, screen.Y - along, screen.X, screen.Y end
if side == BOTTOM then return 0, screen.Y - down, along, screen.Y end
return 0, 0, down, along
end
local function listHeight()
local rows = math.max(1, #Window.Tabs) * size.ListRow
return math.min(size.ListHead + rows + size.ListFoot, screen.Y - 2 * size.ListJoin - 16)
end
local edge = { 0, 0, 0, 0 } -- left, top, right, bottom
local speed, goal = { 0, 0, 0, 0 }, { 0, 0, 0, 0 }
local radius, radiusGoal, joinGoal = 0, 0, 0
local function aim()
local mode = self.mode
if mode == "Window" then
goal[1], goal[2], goal[3], goal[4] = W.PillWindowRect(Gui)
radiusGoal, joinGoal = Library.CornerRadius * W:FitScale(), 0
return
end
if not self.docked then
local w, h = floatWidth, size.FloatHeight
if mode == "List" then w, h = size.ListWidth, listHeight() end
local x = math.clamp(self.at.X, w / 2 + 6, math.max(w / 2 + 6, screen.X - w / 2 - 6))
local y = math.clamp(self.at.Y, h / 2 + 6, math.max(h / 2 + 6, screen.Y - h / 2 - 6))
goal[1], goal[2], goal[3], goal[4] = x - w / 2, y - h / 2, x + w / 2, y + h / 2
radiusGoal, joinGoal = mode == "List" and size.ListRadius or h / 2, 0
return
end
local side, u = sideAt(self.s)
if mode == "List" then
local flat = side % 2 == 1
local along, depth = flat and size.ListWidth or listHeight(), flat and listHeight() or size.ListWidth
local half = along / 2
local room = sideLength(side)
u = math.clamp(u, half + size.ListJoin + 4, math.max(half + size.ListJoin + 4, room - half - size.ListJoin - 4))
goal[1], goal[2], goal[3], goal[4] = rectOn(side, u - half, u + half, depth + inset[side])
radiusGoal, joinGoal = size.ListRadius, size.ListJoin
return
end
local shape = mode == "Tuck" and size.Tuck or size.Rest
local depth, length = shape.Depth, shape.Length
if mode == "Drag" then
depth += math.clamp((self.pull or 0) * 0.42, 0, 26)
depth *= 1 - math.min(0.2, math.abs(self.sSpeed) / 9000)
end
goal[1], goal[2], goal[3], goal[4] = clingRect(self.s, length, depth)
local near = math.min(u, sideLength(side) - u)
local drop = mode == "Drag" and math.clamp(1 - near / (length * 0.55), 0, 1) or 0
radiusGoal, joinGoal = shape.Radius + (depth * 0.8 - shape.Radius) * drop, shape.Join + 9 * drop
end
local press -- a finger or the mouse button, held on the pill
local arrived -- called once everything has come to rest
local frameSeen = -1
function self:Step(dt)
local moving = false
local held = self.mode == "Drag"
local k = press and 1800 or 110
local gap = self.sGoal - self.s
if math.abs(gap) > 0.05 or math.abs(self.sSpeed) > 1 then
self.sSpeed += (k * gap - 2 * math.sqrt(k) * self.sSpeed) * dt
self.s += self.sSpeed * dt
moving = true
elseif self.sSpeed ~= 0 or gap ~= 0 then
self.s, self.sSpeed = self.sGoal, 0
end
if moving or frameSeen ~= Animator.frame then
frameSeen = Animator.frame
aim()
end
local window = self.mode == "Window"
for i = 1, 4 do
local off = goal[i] - edge[i]
local out = if i <= 2 then off < 0 else off > 0
local stiff = if window then 460 elseif out then 620 elseif held then 340 else 250
local damp = 2 * math.sqrt(stiff) * (if window then 1 elseif out then 0.7 else 0.78)
if math.abs(off) > 0.15 or math.abs(speed[i]) > 3 then
speed[i] += (stiff * off - damp * speed[i]) * dt
edge[i] += speed[i] * dt
moving = true
else
edge[i], speed[i] = goal[i], 0
end
end
if math.abs(radiusGoal - radius) > 0.1 then
radius += (radiusGoal - radius) * math.min(1, dt * 18)
moving = true
else
radius = radiusGoal
end
for _, join in ipairs(joins) do
local want = join.want or 0
if math.abs(want - join.size) > 0.2 then
join.size += (want - join.size) * math.min(1, dt * 26)
moving = true
else
join.size = want
end
end
return moving
end
local function placeJoin(join, side, last, x0, y0, x1, y1, r, shapeX, shapeY, shapeH)
local key = side * 2 + (last and 1 or 0)
if join.key ~= key then join.key, join.size = key, 0 end
local room, trail, deep
if side == TOP then room, trail, deep = last and screen.X - x1 or x0, last and -speed[3] or speed[1], y1
elseif side == RIGHT then room, trail, deep = last and screen.Y - y1 or y0, last and -speed[4] or speed[2], screen.X - x0
elseif side == BOTTOM then room, trail, deep = last and x0 or screen.X - x1, last and speed[1] or -speed[3], screen.Y - y0
else room, trail, deep = last and y0 or screen.Y - y1, last and speed[2] or -speed[4], x1 end
join.want = math.clamp(math.min(joinGoal + math.clamp(trail * 0.03, -5, 16), deep - r, room), 0, 40)
if joinGoal == 0 then join.want = 0 end
local n = math.floor(math.min(join.size, math.max(0, room)) + 0.5)
join.Place(put, side, last, n, math.max(x0, 0) - shapeX, math.max(y0, 0) - shapeY, math.min(x1, screen.X) - shapeX, math.min(y1, screen.Y) - shapeY, shapeH)
end
function self:Render()
local x0, y0, x1, y1 = math.floor(edge[1] + 0.5), math.floor(edge[2] + 0.5), math.floor(edge[3] + 0.5), math.floor(edge[4] + 0.5)
x1, y1 = math.max(x1, x0 + 4), math.max(y1, y0 + 4)
local clings = self.docked and self.mode ~= "Window"
local on = { clings and y0 <= 1, clings and x1 >= screen.X - 1, clings and y1 >= screen.Y - 1, clings and x0 <= 1 }
local r = math.floor(math.min(radius, (x1 - x0) / 2, (y1 - y0) / 2) + 0.5)
local over = r + 1
local bx0, by0 = on[LEFT] and -over or x0, on[TOP] and -over or y0
local bx1, by1 = on[RIGHT] and screen.X + over or x1, on[BOTTOM] and screen.Y + over or y1
put(Shape, "Position", UDim2.fromOffset(bx0, by0))
put(Shape, "Size", UDim2.fromOffset(bx1 - bx0, by1 - by0))
put(BodyCorner, "CornerRadius", UDim.new(0, r))
put(BodyEdge, "SliceScale", math.max(r, 1) / L.SliceBaseRadius)
local spread = math.clamp(r * 1.3, 12, 28)
put(Shadow, "SliceScale", spread / L.GlowRingInset)
put(Shadow, "Size", UDim2.new(1, spread * 2, 1, spread * 2))
local padX0, padY0 = (on[LEFT] and over + inset[LEFT] or 0), (on[TOP] and over + inset[TOP] or 0)
local padX1, padY1 = (on[RIGHT] and over + inset[RIGHT] or 0), (on[BOTTOM] and over + inset[BOTTOM] or 0)
put(Inner, "Position", UDim2.fromOffset(padX0, padY0))
put(Inner, "Size", UDim2.new(1, -padX0 - padX1, 1, -padY0 - padY1))
local walls = {}
for side = 1, 4 do if on[side] then walls[#walls + 1] = side end end
if #walls == 0 or #walls > 2 then
for _, join in ipairs(joins) do
join.want = 0
put(join.Clip, "Visible", false)
join.key = nil
end
else
local a, b = walls[1], walls[2] or walls[1]
if a == TOP and b == LEFT then a, b = b, a end -- clockwise, the left edge comes before the top one
placeJoin(joins[1], a, false, x0, y0, x1, y1, r, bx0, by0, by1 - by0)
placeJoin(joins[2], b, true, x0, y0, x1, y1, r, bx0, by0, by1 - by0)
end
if self.opening then self.opening(x0, y0, x1, y1) end
local rest = arrived and self.mode ~= "Window" and math.abs(self.s - self.sGoal) < 3 and math.abs(self.sSpeed) < 40
for i = 1, 4 do rest = rest and math.abs(edge[i] - goal[i]) < 2 end
if rest then
local call = arrived
arrived = nil
task.defer(call)
end
end
local function wake() Animator.Wake(self) end
local restTimer, hoverTimer, leaveTimer
local function stop(timer)
if timer then pcall(task.cancel, timer) end
end
local function layout()
local mode = self.mode
local list, tuck, float = mode == "List", mode == "Tuck", not self.docked
local side = sideAt(self.s)
local flat = float or side % 2 == 1
local small = mode == "Drag" and not float -- on the move only the icon stays
local full = not list and not tuck and mode ~= "Window"
if List then put(List.Frame, "Visible", list) end
put(Sliver, "Visible", tuck)
put(Title, "Visible", float and full)
put(Signal, "Visible", full and not small)
put(Ping, "Visible", full and not small)
showIcon(full)
if tuck then
for i, bit in ipairs(slivers) do
put(bit, "Position", UDim2.new(0.5, flat and (i - 2) * 7 or 0, 0.5, flat and 0 or (i - 2) * 7))
end
elseif full then
local icon, bars, ping
if small then
icon = UDim2.fromScale(0.5, 0.5)
elseif float then
icon, bars, ping = UDim2.new(0, 23, 0.5, 0), UDim2.new(1, -56, 0.5, 0), UDim2.new(1, -26, 0.5, 0)
elseif flat then
icon, bars, ping = UDim2.new(0.5, -30, 0.5, 0), UDim2.new(0.5, -1, 0.5, 0), UDim2.new(0.5, 30, 0.5, 0)
else
icon, bars, ping = UDim2.new(0.5, 0, 0.5, -26), UDim2.new(0.5, 0, 0.5, 8), UDim2.new(0.5, 0, 0.5, 32)
end
put(Icon, "Position", icon)
put(Letter, "Position", icon)
if bars then
put(Signal, "Position", bars)
put(Ping, "Position", ping)
end
end
local reach = tuck and (Library.IsMobile and 34 or 6) or 0
put(Hit, "Position", UDim2.fromOffset(-reach, -reach))
put(Hit, "Size", UDim2.new(1, reach * 2, 1, reach * 2))
put(Hit, "Visible", not list and mode ~= "Window")
Telemetry.CountFrames("pill", list)
end
local setMode
local function restSoon()
stop(restTimer)
restTimer = task.delay(size.TuckAfter, function()
if not Library.Unloaded and self.mode == "Rest" and self.docked and not self.press then setMode("Tuck") end
end)
end
setMode = function(mode)
self.mode = mode
stop(hoverTimer)
layout()
refresh(true)
if mode == "Rest" then restSoon() end
if List and mode ~= "List" then List.Watch(false) end
wake()
end
self.SetMode = setMode
local beginPress
local function buildList()
local Frame = New("Frame", { Name = "List", BackgroundTransparency = 1, Visible = false, ZIndex = 6 }, Inner)
local head = New("TextButton", {
Name = "Head", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, size.ListHead), ZIndex = 6,
}, Frame)
local name = Themed(Text(head, { Text = titleText, TextSize = 14, Position = UDim2.fromOffset(18, 2), Size = UDim2.new(1, -52, 1, 0), ZIndex = 7 }), { TextColor3 = "TextPrimary" })
local arrow, lines = Chevron(head, 7)
arrow.Position = UDim2.new(1, -22, 0.5, 1)
for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = "TextMuted" }) end
local rows = New("ScrollingFrame", {
Name = "Rows", BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
Position = UDim2.fromOffset(0, size.ListHead), Size = UDim2.new(1, 0, 1, -size.ListHead - size.ListFoot), CanvasSize = UDim2.new(), ZIndex = 6,
}, Frame)
local foot = New("Frame", { Name = "Foot", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -4), Size = UDim2.new(1, 0, 0, 26), ZIndex = 6 }, Frame)
local bars, paintBars = signal(foot)
bars.Position = UDim2.new(0, 23, 0.5, 0)
local function stat(x, anchor, align, token, font)
return Themed(Text(foot, {
TextSize = 12, FontFace = font, AnchorPoint = Vector2.new(anchor, 0), Position = x, Size = UDim2.new(0, 56, 1, 0),
TextXAlignment = align, TextTruncate = Enum.TextTruncate.None, ZIndex = 7,
}), { TextColor3 = token })
end
local ping = stat(UDim2.fromOffset(35, 0), 0, Enum.TextXAlignment.Left, "TextPrimary", FONT_BOLD)
local fps = stat(UDim2.new(0.5, 14, 0, 0), 0.5, Enum.TextXAlignment.Center, "TextSecondary", FONT_MEDIUM)
local time = stat(UDim2.new(1, -18, 0, 0), 1, Enum.TextXAlignment.Right, "TextSecondary", FONT_MEDIUM)
local list = { Frame = Frame, Title = name }
function list.Refresh(strength, pingText, repaint)
paintBars(strength, repaint)
local clock = Telemetry.Clock(os.clock() - Telemetry.SessionStart):gsub("^00:", "")
for label, text in pairs({ [ping] = pingText .. " ms", [fps] = (Telemetry.Fps > 0 and Telemetry.Fps or "--") .. " fps", [time] = clock }) do
if label.Text ~= text then label.Text = text end
end
end
local made = {}
function list.Fill()
for i, tab in ipairs(Window.Tabs) do
local row = made[tab]
if not row then
row = {}
row.Button = New("TextButton", {
Name = "Tab_" .. tab.Name, Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
Size = UDim2.new(1, 0, 0, size.ListRow), ZIndex = 6,
}, rows)
row.Plate = Themed(New("Frame", {
Position = UDim2.fromOffset(9, 1), Size = UDim2.new(1, -18, 1, -3), BorderSizePixel = 0, BackgroundTransparency = 1, ZIndex = 6,
}, row.Button), { BackgroundColor3 = "LensTint" })
Corner(row.Plate, 9)
row.Rim = Themed(New("UIStroke", { Thickness = 1, Transparency = 1 }, row.Plate), { Color = "Rim" })
local tint = function() return Window.ActiveTab == tab and solidAccent() or Glass.TextSecondary end
if tab.IconImage then
row.Glyph = Themed(New("ImageLabel", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 27, 0.5, 0), Size = UDim2.fromOffset(17, 17), BackgroundTransparency = 1,
Image = tab.IconImage.Image, ImageRectOffset = tab.IconImage.ImageRectOffset, ImageRectSize = tab.IconImage.ImageRectSize,
ScaleType = Enum.ScaleType.Fit, ZIndex = 7,
}, row.Button), { ImageColor3 = tint })
else
row.Glyph = Themed(Text(row.Button, {
Text = tab.Name:sub(1, 1):upper(), TextSize = 14, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 27, 0.5, 0),
Size = UDim2.fromOffset(20, 20), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7,
}), { TextColor3 = tint })
end
row.Label = Themed(Text(row.Button, {
Text = tab.Name, FontFace = FONT_MEDIUM, TextSize = Library.IsMobile and 15 or 13,
Position = UDim2.fromOffset(46, 0), Size = UDim2.new(1, -62, 1, 0), ZIndex = 7,
}), { TextColor3 = function() return Window.ActiveTab == tab and Glass.TextPrimary or Glass.TextSecondary end })
row.Button.MouseEnter:Connect(function()
if Window.ActiveTab ~= tab then Tween(row.Plate, Motion.Hover, { BackgroundTransparency = 0.92 }) end
playSound("Hover")
end)
row.Button.MouseLeave:Connect(function()
if Window.ActiveTab ~= tab then Tween(row.Plate, Motion.Hover, { BackgroundTransparency = 1 }) end
end)
row.Button.InputBegan:Connect(function(input) beginPress(input) end)
row.Button.MouseButton1Click:Connect(function()
if self.carried then return end
tab:Show()
Library:Toggle(true)
end)
made[tab] = row
end
local on = Window.ActiveTab == tab
row.Button.Position = UDim2.fromOffset(0, (i - 1) * size.ListRow)
row.Plate.BackgroundTransparency = on and 0.86 or 1
row.Rim.Transparency = on and 0.55 or 1
row.Label.TextColor3 = on and Glass.TextPrimary or Glass.TextSecondary
row.Glyph[tab.IconImage and "ImageColor3" or "TextColor3"] = on and solidAccent() or Glass.TextSecondary
end
rows.CanvasSize = UDim2.fromOffset(0, #Window.Tabs * size.ListRow)
end
head.InputBegan:Connect(function(input) beginPress(input) end)
foot.InputBegan:Connect(function(input) beginPress(input) end)
head.MouseButton1Click:Connect(function()
if not self.carried then Library:Toggle(true) end
end)
local watching = {}
local function outside(position, slack)
local p = Vector2.new(position.X, position.Y) - Gui.AbsolutePosition
return p.X < goal[1] - slack or p.X > goal[3] + slack or p.Y < goal[2] - slack or p.Y > goal[4] + slack
end
function list.Watch(on)
for _, connection in ipairs(watching) do connection:Disconnect() end
table.clear(watching)
stop(leaveTimer)
leaveTimer = nil
if not on then return end
watching[1] = UserInputService.InputChanged:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseMovement or press then return end
if not outside(input.Position, 14) then
stop(leaveTimer)
leaveTimer = nil
elseif not leaveTimer then
leaveTimer = task.delay(size.LeaveDelay, function()
leaveTimer = nil
if self.mode == "List" and not press then setMode("Rest") end
end)
end
end)
watching[2] = UserInputService.InputBegan:Connect(function(input)
if isPointer(input) and outside(input.Position, 0) and self.mode == "List" then setMode("Rest") end
end)
end
return list
end
function self.OpenList()
if self.mode ~= "Rest" and self.mode ~= "Tuck" then return end
List = List or buildList()
List.Fill()
local side = sideAt(self.s)
local frame = List.Frame
frame.Size = UDim2.fromOffset(size.ListWidth, listHeight())
local flat = not self.docked or side % 2 == 1
frame.AnchorPoint = Vector2.new(if side == LEFT and self.docked then 1 elseif flat then 0.5 else 0, if side == TOP and self.docked then 1 elseif flat and self.docked then 0 else 0.5)
frame.Position = UDim2.fromScale(frame.AnchorPoint.X, frame.AnchorPoint.Y)
stop(restTimer)
playSound("Open")
setMode("List")
List.Watch(true)
end
local function pointer(input)
return Vector2.new(input.Position.X, input.Position.Y) - Gui.AbsolutePosition
end
local function middle() return Vector2.new((edge[1] + edge[3]) / 2, (edge[2] + edge[4]) / 2) end
local function save()
local side, u = sideAt(self.sGoal)
Prefs.Pill = if self.docked then string.format("%s:%.4f", PILL_SIDES[side], u / sideLength(side))
else string.format("Float:%.4f:%.4f", self.at.X / screen.X, self.at.Y / screen.Y)
savePrefs()
end
local function carry(p)
if self.docked then
local s, away = nearest(p)
self.pull = math.max(0, away - size.Rest.Depth / 2)
if self.pull > size.Pull then
self.docked, self.at, self.pull = false, p - press.grab, 0
self.sSpeed, self.sGoal = 0, self.s
playSound("Tick")
setMode("Drag")
return
end
self.sGoal = closest(s, self.s)
else
self.at = p - press.grab
local s, away = nearest(p)
if away < size.Catch then
self.docked, self.s, self.sGoal, self.sSpeed = true, s, s, 0
playSound("Tick")
setMode("Drag")
return
end
end
wake()
end
local function letGo()
self.pull = 0
if self.docked then
self.sGoal = settleAt(self.s + math.clamp(self.sSpeed * 0.2, -520, 520))
playSound("ToggleOff")
else
local s = nearest(self.at)
local gaps = { goal[2], screen.X - goal[3], screen.Y - goal[4], goal[1] }
local side = TOP
for i = 2, 4 do if gaps[i] < gaps[side] then side = i end end
if gaps[side] < size.Magnet then
local along = ({ self.at.X, self.at.Y, screen.X - self.at.X, screen.Y - self.at.Y })[side]
s = settleAt(sideStart(side) + math.clamp(along, 1, sideLength(side) - 1))
self.docked, self.s, self.sGoal, self.sSpeed = true, s, s, 0
playSound("Tick")
end
end
save()
layout() -- still only the icon until it has come to rest
arrived = function()
if self.mode == "Drag" and not press then setMode("Rest") end
end
wake()
end
beginPress = function(input)
if not isPointer(input) or press or self.mode == "Window" or self.mode == "Hidden" then return end
local touch = input.UserInputType == Enum.UserInputType.Touch
press = { start = pointer(input), grab = pointer(input) - middle(), moved = false }
self.press, self.carried = press, false
stop(hoverTimer)
local wasList = self.mode == "List"
local moved, ended
moved = UserInputService.InputChanged:Connect(function(change)
if not isMove(change) or (touch and change ~= input) or self.mode == "Window" or self.mode == "Hidden" then return end
local p = pointer(change)
if not press.moved then
if (p - press.start).Magnitude < (touch and 10 or L.TapSlop) then return end
press.moved, self.carried = true, true
if wasList then press.grab = Vector2.zero end
setMode("Drag")
end
carry(p)
end)
ended = input.Changed:Connect(function()
if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
moved:Disconnect()
ended:Disconnect()
local was = press
press, self.press = nil, nil
if Library.Unloaded or self.mode == "Window" or self.mode == "Hidden" then return end -- a key opened the window meanwhile
if was.moved then
letGo()
elseif not wasList then
if touch then self.OpenList() else Library:Toggle(true) end
end
end)
press.moveSignal = moved
end
Hit.InputBegan:Connect(beginPress)
Hit.MouseEnter:Connect(function()
if press or UserInputService:GetLastInputType() == Enum.UserInputType.Touch then return end
stop(hoverTimer)
hoverTimer = task.delay(size.HoverDelay, function()
if not press and not Library.Unloaded then self.OpenList() end
end)
end)
Hit.MouseLeave:Connect(function() stop(hoverTimer) end)
Telemetry.OnTick(function()
if Shape.Visible and self.mode ~= "Window" and self.mode ~= "Drag" then refresh() end
end)
local fading = {}
local function fade(alpha, tweenInfo)
for _, tween in ipairs(fading) do tween:Cancel() end
table.clear(fading)
for _, item in ipairs({
{ Body, "BackgroundTransparency", 0 }, { BodyRim, "Transparency", solidRim() }, { BodyEdge, "ImageTransparency", 0.8 }, { Shadow, "ImageTransparency", Glass.ShadowTransparency },
}) do
local value = 1 - (1 - item[3]) * alpha
if tweenInfo then
table.insert(fading, Tween(item[1], tweenInfo, { [item[2]] = value }))
else
item[1][item[2]] = value
end
end
end
local function snap()
aim()
for i = 1, 4 do edge[i], speed[i] = goal[i], 0 end
radius = radiusGoal
self:Render()
end
local function place()
measure()
local kind, a, b = tostring(Prefs.Pill):match("^(%a+):([%d%.]+):?([%d%.]*)$")
a, b = tonumber(a), tonumber(b)
if kind == "Float" and a and b then
self.docked, self.at = false, Vector2.new(math.clamp(a, 0, 1) * screen.X, math.clamp(b, 0, 1) * screen.Y)
self.s = sideStart(RIGHT) + screen.Y / 2
else
local side = table.find(PILL_SIDES, kind) or RIGHT
local t = table.find(PILL_SIDES, kind) and a or (Library.IsMobile and 0.38 or 0.46)
self.docked = true
self.s = settleAt(sideStart(side) + math.clamp(t, 0.01, 0.99) * sideLength(side))
end
self.sGoal, self.sSpeed = self.s, 0
end
function self:Cling(side, y)
measure()
local along = side == RIGHT and y or screen.Y - y
self.docked = true
self.s = settleAt(sideStart(side) + math.clamp(along, 1, screen.Y - 1))
self.sGoal, self.sSpeed = self.s, 0
save()
end
function self:Pour(done)
measure()
fitTitle()
self.opening = nil
if self.mode == "Hidden" then
self.mode = "Window"
layout()
snap()
fade(0)
Shape.Visible = true
fade(1, TweenInfo.new(0.07, Enum.EasingStyle.Linear))
task.delay(0.07, done)
else
done()
end
end
function self:Shrink()
fade(1)
setMode("Drag")
arrived = function()
if self.mode == "Drag" and not press then setMode("Rest") end
end
end
function self:Grow(reveal)
measure()
setMode("Window")
aim()
local width = goal[3] - goal[1]
self.opening = function(x0, _, x1)
if x1 - x0 < width * 0.8 then return end
self.opening = nil
reveal()
fade(0, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
local mine = token
task.delay(0.2, function()
if mine ~= token or self.mode ~= "Window" then return end
self:Hide()
end)
end
end
function self:Hide()
stop(restTimer)
stop(hoverTimer)
if List then List.Watch(false) end
Telemetry.CountFrames("pill", false)
Shape.Visible = false
self.mode, self.opening, arrived = "Hidden", nil, nil
end
function self:Beside(side, height)
return sideAt(self.sGoal) == side and goal[4] > screen.Y - height
end
function self:Retitle()
Title.Text = titleText
if List then List.Title.Text = titleText end
fitTitle()
if self.mode ~= "Hidden" then
layout()
wake()
end
end
function self:Refit()
local side, u = sideAt(self.sGoal)
local t = u / math.max(1, sideLength(side))
local fx, fy = self.at and self.at.X / screen.X, self.at and self.at.Y / screen.Y
measure()
self.s = settleAt(sideStart(side) + t * sideLength(side))
self.sGoal, self.sSpeed = self.s, 0
if self.at then self.at = Vector2.new(fx * screen.X, fy * screen.Y) end
if self.mode == "List" then setMode("Rest") end
if self.mode ~= "Hidden" then snap() end
end
Library:OnUnload(function()
stop(restTimer)
stop(hoverTimer)
stop(leaveTimer)
if List then List.Watch(false) end
if press and press.moveSignal then press.moveSignal:Disconnect() end
Gui:Destroy()
end)
W.ScreenGui:GetPropertyChangedSignal("DisplayOrder"):Connect(function() Gui.DisplayOrder = W.ScreenGui.DisplayOrder + 1 end)
mountGui(Gui)
place()
self.Shape, self.Gui = Shape, Gui
return self
end
local function thePill()
if not pill and not Library.Unloaded then pill = build() end
return pill
end
function W.HidePill()
if pill then pill:Hide() end
end
function W.PillBeside(side, height)
if not pill or not pill.docked or pill.mode == "Hidden" or pill.mode == "Window" then return false end
return pill:Beside(side, height)
end
function W.RetitlePill(text)
if info.BubbleText then return end
titleText = text ~= "" and text or "Menu"
if pill then pill:Retitle() end
end
function W.PillWindowRect(gui)
local middle = Holder.AbsolutePosition + Holder.AbsoluteSize / 2 - gui.AbsolutePosition
local half = Vector2.new(Holder.Size.X.Offset, Holder.Size.Y.Offset) * W:FitScale() / 2
return middle.X - half.X, middle.Y - half.Y, middle.X + half.X, middle.Y + half.Y
end
function Window:_setVisible(visible, usePill)
token += 1
local mine = token
if not visible then
W:ClosePopup()
W:HideTooltip()
end
local showing = pill and pill.mode ~= "Hidden"
if (not (info.Bubble or usePill) and not showing) or not shownOnce then
if visible then
shownOnce = true
Scale.Scale = W:FitScale()
end
Holder.Visible = visible
return
end
W.EndTabDrag()
local p = thePill()
if visible then
if not showing then
Scale.Scale = W:FitScale()
Holder.Visible = true
return
end
playSound("Open")
p:Grow(function()
if mine ~= token then return end
local fit = W:FitScale()
Scale.Scale = fit * 0.96
Holder.Visible = true
Tween(Scale, Motion.Hover, { Scale = fit })
end)
elseif Holder.Visible or not showing then
if W.BeforePour then W.BeforePour(p) end
W.BeforePour = nil
playSound("Close")
p:Pour(function()
if mine ~= token then return end
Holder.Visible = false
if W.AfterPour then W.AfterPour() end
W.AfterPour = nil
p:Shrink()
end)
elseif p.mode == "Window" then
p:Shrink() -- asked to close again before it had finished opening
end
end
function W.EnterPill(sideName, home)
local side = sideName == "Left" and LEFT or RIGHT
W.BeforePour = function(p)
p:Cling(side, Holder.AbsolutePosition.Y + Holder.AbsoluteSize.Y / 2 - p.Gui.AbsolutePosition.Y)
end
W.AfterPour = function() Holder.Position = home end
Library.Toggled = false
Window:_setVisible(false, true)
end
local previousViewport = W.OnViewportChanged
W.OnViewportChanged = function()
if previousViewport then previousViewport() end
if pill then pill:Refit() end
end
setmetatable(Window, { __index = function(_, key)
if key ~= "Bubble" or not info.Bubble then return nil end
local p = thePill()
return p and p.Shape
end })
end
end

-- ===== 24_themeselect.lua =====
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SETUP_CARD_W, SETUP_CARD_H, SETUP_GAP = 148, 92, 14
local SETUP_COLUMNS, SETUP_ROWS = 5, 2
BuildSetupFlow = function(W, onDone)
local ScreenGui = W.ScreenGui
local steps = {}
if not Prefs.SkipTheme then table.insert(steps, "theme") end
if not Prefs.SkipFont then table.insert(steps, "font") end
if #steps == 0 then
if onDone then onDone() end
return
end
W.HidePill()
local gridW = SETUP_COLUMNS * SETUP_CARD_W + (SETUP_COLUMNS - 1) * SETUP_GAP
local designW = gridW + 72
local designH = 104 + SETUP_ROWS * (SETUP_CARD_H + 22 + SETUP_GAP) + 16 + 52 + 34
local overlay = New("Frame", {
Name = "Setup",
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 500,
}, ScreenGui)
Tween(overlay, Motion.FadeIn, { BackgroundTransparency = 0.35 })
local panel = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(designW, designH),
ZIndex = 501,
}, overlay)
local panelScale = New("UIScale", { Scale = 1 }, panel)
GlassShadow(panel, 40, "ShadowTransparency", 500)
PopupMaterial(panel, 20, 560)
local function fitScale()
local vp = screenArea()
return math.min(1, vp.X * 0.92 / designW, vp.Y * 0.92 / designH)
end
panelScale.Scale = fitScale() * 0.96
Tween(panelScale, Motion.Expand, { Scale = fitScale() })
W.OnSetupViewport = function() panelScale.Scale = fitScale() end
local title = Themed(Text(panel, {
Text = "",
TextSize = 22,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.fromOffset(0, 30),
Size = UDim2.new(1, 0, 0, 28),
ZIndex = 502,
}), { TextColor3 = "TextPrimary" })
local subtitle = Themed(Text(panel, {
Text = "",
FontFace = FONT_MEDIUM,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Center,
Position = UDim2.fromOffset(0, 60),
Size = UDim2.new(1, 0, 0, 18),
ZIndex = 502,
}), { TextColor3 = "TextMuted" })
local dots = {}
local dotRow = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0),
BackgroundTransparency = 1,
Position = UDim2.fromOffset(designW / 2, 84),
Size = UDim2.fromOffset(#steps * 18, 8),
ZIndex = 502,
}, panel)
for i = 1, #steps do
local dot = Themed(New("Frame", {
Position = UDim2.fromOffset((i - 1) * 18, 0),
Size = UDim2.fromOffset(8, 8),
BorderSizePixel = 0,
ZIndex = 502,
}, dotRow), { BackgroundColor3 = "Accent" })
Corner(dot, 4)
dots[i] = dot
end
local content = New("Frame", {
BackgroundTransparency = 1,
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.fromOffset(designW / 2, 104),
Size = UDim2.fromOffset(gridW, designH - 104 - 86),
ZIndex = 502,
}, panel)
local skipBox = New("TextButton", {
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(36, designH - 62),
Size = UDim2.fromOffset(260, 26),
ZIndex = 502,
}, panel)
local skipMark = New("Frame", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
Size = UDim2.fromOffset(18, 18),
ZIndex = 503,
}, skipBox)
FieldMaterial(skipMark, 5, true)
local skipFill = Themed(New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 504,
}, skipMark), { BackgroundColor3 = "Accent" })
Corner(skipFill, 5)
local _, skipCheck = CheckGlyph(skipMark, 505)
local skipLabel = Themed(Text(skipBox, {
Text = "",
FontFace = FONT_MEDIUM,
TextSize = 12,
Position = UDim2.fromOffset(26, 0),
Size = UDim2.new(1, -26, 1, 0),
ZIndex = 503,
}), { TextColor3 = "TextMuted" })
local skipChecked = false
skipBox.MouseButton1Click:Connect(function()
skipChecked = not skipChecked
Tween(skipFill, Motion.Hover, { BackgroundTransparency = skipChecked and 0 or 1 })
skipCheck(skipChecked)
end)
local continueButton = New("TextButton", {
Text = "",
AutoButtonColor = false,
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.fromOffset(designW - 36, designH - 68),
Size = UDim2.fromOffset(190, 42),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 502,
}, panel)
Corner(continueButton, 12)
Themed(New("UIGradient", { Rotation = 25 }, continueButton), { Color = accentSequence })
Themed(New("UIStroke", { Thickness = 1, Transparency = 0.5 }, continueButton), { Color = "Rim" })
local continueScale = New("UIScale", { Scale = 1 }, continueButton)
local continueLabel = Themed(Text(continueButton, {
Text = "",
TextSize = 14,
TextXAlignment = Enum.TextXAlignment.Center,
Size = UDim2.fromScale(1, 1),
ZIndex = 503,
}), { TextColor3 = onAccent })
continueButton.MouseEnter:Connect(function() Tween(continueScale, Motion.Pop, { Scale = 1.03 }) end)
continueButton.MouseLeave:Connect(function() Tween(continueScale, Motion.Pop, { Scale = 1 }) end)
local index = 1
local refreshLabels
local function clearContent()
for _, child in ipairs(content:GetChildren()) do
if child:IsA("GuiObject") then child:Destroy() end
end
end
local function selectable(x, y, width, height, onClick)
local card = New("TextButton", {
Text = "",
AutoButtonColor = false,
BackgroundTransparency = 1,
Position = UDim2.fromOffset(x, y),
Size = UDim2.fromOffset(width, height),
ZIndex = 502,
}, content)
local scale = New("UIScale", { Scale = 1 }, card)
card.MouseEnter:Connect(function() Tween(scale, Motion.Pop, { Scale = 1.04 }) end)
card.MouseLeave:Connect(function() Tween(scale, Motion.Pop, { Scale = 1 }) end)
card.MouseButton1Click:Connect(onClick)
return card
end
local function buildTheme()
local knob
local frame
local function paint(color, x, y)
Looks.Current.paint.Window = { stops = { { color = color, position = 0 } }, angle = 90 }
knob.Position, knob.BackgroundColor3, knob.Visible = UDim2.fromScale(x, y), color, true
if frame then return end
frame = RunService.Heartbeat:Connect(function()
frame:Disconnect()
frame = nil
local tokens, painted = Looks.Resolve(Looks.Current)
Looks.Painted = painted
for key, value in pairs(tokens) do Glass[key] = value end
applyTheme(true, not W.Holder.Visible)
end)
end
local field = ColorField(content, 0, 14, gridW, 7, 503, paint, paint, function()
Looks.Current.mine, Looks.Current.name = true, nil
Library:_showLook(Looks.Current)
Looks.Save()
end)
knob = New("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(32, 32), BorderSizePixel = 0, Visible = false, ZIndex = 508 }, field)
Corner(knob, 10)
New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 3 }, knob)
end
local function buildFont()
local rings = {}
local cardW, cardH = 180, 74
local columns = 4
local function paint()
for name, ring in pairs(rings) do
local on = Library.FontFamily == name
Tween(ring, Motion.Hover, { Thickness = on and 2 or 1, Transparency = on and 0 or 0.6 })
end
end
for i, entry in ipairs(FontFamilies) do
local column, row = (i - 1) % columns, math.floor((i - 1) / columns)
local offsetX = (gridW - (columns * cardW + (columns - 1) * SETUP_GAP)) / 2
local card = selectable(offsetX + column * (cardW + SETUP_GAP), row * (cardH + SETUP_GAP), cardW, cardH, function()
Library:SetFontFamily(entry.Name)
paint()
refreshLabels()
end)
local plate = Themed(New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 0.88,
BorderSizePixel = 0,
ZIndex = 503,
}, card), { BackgroundColor3 = "LensTint" })
Corner(plate, 12)
rings[entry.Name] = Themed(New("UIStroke", { Thickness = 1, Transparency = 0.6 }, plate), { Color = "Accent" })
New("TextLabel", {
BackgroundTransparency = 1,
Text = "Aa",
FontFace = familyFont(entry, 700),
TextSize = 24,
TextColor3 = Glass.TextPrimary,
Position = UDim2.fromOffset(0, 9),
Size = UDim2.new(1, 0, 0, 30),
ZIndex = 504,
}, plate)
New("TextLabel", {
BackgroundTransparency = 1,
Text = entry.Name,
FontFace = familyFont(entry, 500),
TextSize = 12,
TextColor3 = Glass.TextMuted,
Position = UDim2.fromOffset(0, 44),
Size = UDim2.new(1, 0, 0, 18),
ZIndex = 504,
}, plate)
end
paint()
end
function refreshLabels()
local step = steps[index]
title.Text = T("title_" .. step)
subtitle.Text = T("subtitle")
continueLabel.Text = T("continue_")
skipLabel.Text = T("dont_show_again")
for i, dot in ipairs(dots) do
dot.BackgroundTransparency = i == index and 0 or 0.65
end
end
local function showStep(newIndex)
index = newIndex
clearContent()
skipChecked = false
skipFill.BackgroundTransparency = 1
skipCheck(false, true)
local step = steps[index]
if step == "theme" then
buildTheme()
else
buildFont()
end
refreshLabels()
content.Position = UDim2.fromOffset(designW / 2, 116)
Tween(content, Motion.Settle, { Position = UDim2.fromOffset(designW / 2, 104) })
end
local closed = false
local function finish()
if closed then return end
closed = true
W.OnSetupViewport = nil
savePrefs()
Tween(panelScale, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = fitScale() * 0.9 })
Tween(overlay, Motion.FadeOut, { BackgroundTransparency = 1 })
task.delay(0.28, function()
overlay:Destroy()
if onDone then onDone() end
end)
end
continueButton.MouseButton1Click:Connect(function()
if closed then return end
local step = steps[index]
if skipChecked then
if step == "theme" then Prefs.SkipTheme = true
else Prefs.SkipFont = true end
end
if index < #steps then
showStep(index + 1)
else
finish()
end
end)
showStep(1)
local previousViewport = W.OnViewportChanged
W.OnViewportChanged = function()
if previousViewport then previousViewport() end
if W.OnSetupViewport then W.OnSetupViewport() end
end
end
end

-- ===== 30_api.lua =====
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
function Library:Toggle(value)
if self.Unloaded or not self.Window then return end
if value == nil then value = not self.Toggled end
local W = self.Window._W
if W and W.Customizing and not value then W.Customizing.Close(true) end
self.Toggled = value
self.Window:_setVisible(value)
end
function Library:_showLook(look, seconds)
if self.Unloaded then return end
local reshaped = false
for key in pairs(Looks.Settings) do reshaped = reshaped or look.set[key] ~= Looks.Current.set[key] end
Looks.Current = look
local tokens, painted = Looks.Resolve(look)
if self.ThemeMorph then
self.ThemeMorph:Disconnect()
self.ThemeMorph = nil
end
self.Theme = look.name or Looks.DEFAULT_NAME
local function finish()
Looks.Painted = painted
for key, value in pairs(tokens) do Glass[key] = value end
applyTheme()
syncScheme()
self:UpdateKeybindFrame()
local W = self.Window and self.Window._W
if W and W.Customizing then W.Customizing.Refresh() end
end
if applyFonts() then reshaped = true end
local window = self.Window
local W = window and window._W
if reshaped then Shape.Apply() end
if W and reshaped then window:SetCornerRadius(look.set.WindowCorner or W.Info.OwnCornerRadius) end
if seconds and seconds > 0 then
local from, elapsed = {}, 0
for key in pairs(tokens) do from[key] = Glass[key] end
local parts = {}
for key in pairs(Looks.Painted) do parts[key] = true end
for key in pairs(painted) do parts[key] = true end
local mixes = {}
for key in pairs(parts) do
local a, b = Looks.Painted[key], painted[key]
if a and b then mixes[key] = { a = a, b = b } end
end
Looks.Painted = table.clone(painted)
self.ThemeMorph = RunService.Heartbeat:Connect(function(dt)
elapsed += dt
if elapsed >= seconds then
self.ThemeMorph:Disconnect()
self.ThemeMorph = nil
return finish()
end
local alpha = TweenService:GetValue(elapsed / seconds, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
for key, target in pairs(tokens) do
local start = from[key]
if typeof(start) == "number" then
Glass[key] = start + (target - start) * alpha
elseif start then
Glass[key] = start:Lerp(target, alpha)
end
end
for key, mix in pairs(mixes) do
local points = {}
for i = 0, 4 do
local t = i / 4
points[i + 1] = ColorSequenceKeypoint.new(t, Looks.Sample(mix.a.Stops, t):Lerp(Looks.Sample(mix.b.Stops, t), alpha))
end
Looks.Painted[key] = {
Sequence = ColorSequence.new(points), Color = mix.b.Color, Stops = mix.b.Stops,
Angle = mix.a.Angle + (mix.b.Angle - mix.a.Angle) * alpha,
}
end
applyTheme(true, not (W and W.Holder.Visible))
end)
else
finish()
end
if W then
W:OnThemeChanged()
if window.OnThemeChanged then task.spawn(window.OnThemeChanged, self.Theme) end
end
end
function Library:_mayRestyle()
return not Looks.Current.mine or self.PlayerActed == true
end
function Library:SetTheme(name)
if self.Unloaded then return false end
local saved = Looks.Find(name)
if not saved and not rawget(Themes, name) then return name == Looks.DEFAULT_NAME end
if not self:_mayRestyle() then return true end
local look = saved and Looks.Copy(saved.look) or { base = name, paint = {}, set = {} }
look.name, look.mine = name, saved ~= nil
self.AccentGradient = nil
self:_showLook(look, THEME_MORPH_TIME)
Looks.Save()
return true
end
function Library:SetAccentGradient(sequence)
self.AccentGradient = sequence
if not self:_mayRestyle() then return end
local stops
if sequence then
stops = {}
for _, point in ipairs(sequence.Keypoints) do
table.insert(stops, { color = point.Value, position = point.Time })
end
end
Looks.Current.paint.Accent = stops and { stops = stops, angle = 0 } or nil
local tokens, painted = Looks.Resolve(Looks.Current)
Looks.Painted = painted
Glass.Accent, Glass.AccentDeep = tokens.Accent, tokens.AccentDeep
applyTheme(true)
local W = self.Window and self.Window._W
if W and W.Customizing then W.Customizing.Refresh() end
end
function Library:FactoryReset()
clearPrefs()
self.AccentGradient = nil
self:_showLook({ base = "Amethyst", paint = {}, set = {} }, THEME_MORPH_TIME)
Looks.Save()
local window = self.Window
if window and window.ShowSetup then
self:Toggle(false)
task.delay(0.35, function() window:ShowSetup() end)
end
return true
end
local SCHEME_TO_TOKEN = {
BackgroundColor = "PaneMid",
MainColor = "PaneTop",
AccentColor = "AccentDeep",
OutlineColor = "Rim",
FontColor = "TextPrimary",
RedColor = "Danger",
DarkColor = "PaneBottom",
}
function Library:ApplyScheme(scheme)
if typeof(scheme) ~= "table" then return false end
if not self:_mayRestyle() then return true end
local look = Looks.Copy(Looks.Current)
look.tokens = look.tokens or {}
for key, value in pairs(scheme) do
local token = SCHEME_TO_TOKEN[key] or key
local current = Glass[token]
if current ~= nil and typeof(value) == typeof(current) then
look.tokens[token] = value
end
end
if scheme.PaneMid or scheme.MainColor or scheme.BackgroundColor then
look.paint = {}
for _, key in ipairs({ "Clear", "Cards", "Edge", "Shine", "Shadow", "Popups" }) do look.set[key] = nil end
elseif scheme.Accent or scheme.AccentColor then
look.paint.Accent, look.paint.Toggles, look.paint.Sliders = nil, nil, nil
end
local given = look.tokens
if given.PaneMid and not scheme.Deep then
local dark = given.PaneMid.G < 0.5
given.Deep = dark and given.PaneMid:Lerp(Color3.new(), 0.62) or Color3.new(1, 1, 1)
given.CardFill = scheme.CardFill or (dark and 0.5 or 0.64)
given.Ink = (given.PaneBottom or Glass.PaneBottom):Lerp(Color3.new(), dark and 0.3 or 0.8)
end
if scheme.PaneTransparency and not scheme.WindowClear then
given.WindowClear, given.PopupClear = math.min(scheme.PaneTransparency * 0.5, 0.16), 0
end
self:_showLook(look)
if self.PlayerActed then Looks.Save() end
return true
end
function Library:GetScheme()
local copy = {}
for key, value in pairs(Glass) do copy[key] = value end
return copy
end
function Library:SetCursor()
return true
end
function Library:SetDPIScale(percent)
self.DPIScale = percent / 100
if self.Window then self.Window:_rescale() end
end
function Library:OnUnload(callback)
table.insert(self.UnloadSignals, callback)
end
function Library:Unload()
if self.Unloaded then return end
if self.Window and self.Window._W.Customizing then self.Window._W.Customizing.Close(true) end
self.Unloaded = true
if self.ThemeMorph then self.ThemeMorph:Disconnect() end
Animator.Stop()
Telemetry.Stop()
FieldDriver.Stop()
for _, connection in ipairs(self.Signals) do
pcall(function() connection:Disconnect() end)
end
for _, callback in ipairs(self.UnloadSignals) do
task.spawn(callback)
end
if self.ScreenGui then pcall(function() self.ScreenGui:Destroy() end) end
table.clear(toastsShown)
table.clear(toastsWaiting)
if notifyStack then pcall(function() notifyStack:Destroy() end) end
if notifyGui then pcall(function() notifyGui:Destroy() end) end
for name, sound in pairs(voiceSounds) do
pcall(function() sound:Destroy() end)
voiceSounds[name] = nil
end
table.clear(self.Registry)
table.clear(ThemeWritten)
table.clear(ThemeScopeOf)
table.clear(Shape.Bound)
table.clear(Sized)
table.clear(Turned.New)
table.clear(Turned.Lists)
end
ENV.Library = Library
return Library
end
