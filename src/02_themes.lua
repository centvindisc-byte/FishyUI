-------------------------------------------------------------------------------------------------------
-- Themes
--
-- A player makes their own look in the Customize editor. No menu offers these any more: they are the
-- starting points a look is painted over, and what a script gets when it asks for one of them by name.
--
-- Every theme defines the same tokens. Colours tint the glass; the numeric tokens change the material
-- itself (how clear the pane is, how much light the edge catches, whether there is a sheen at all).
-------------------------------------------------------------------------------------------------------
local Themes = {
    -- Dusk gray: matte, quiet lines, a soft gray blue accent. What a new player starts with (Looks.START).
    Dusk = {
        PaneTop = Color3.fromRGB(50, 51, 55), PaneMid = Color3.fromRGB(41, 42, 46), PaneBottom = Color3.fromRGB(35, 36, 39),
        Rim = Color3.fromRGB(178, 181, 192), EdgeMid = Color3.fromRGB(170, 173, 184), EdgeLow = Color3.fromRGB(140, 143, 154),
        LensTint = Color3.fromRGB(214, 217, 228), Field = Color3.fromRGB(14, 14, 17),
        Accent = Color3.fromRGB(162, 177, 204), AccentDeep = Color3.fromRGB(137, 153, 184), Knob = Color3.fromRGB(244, 245, 249),
        Glyph = Color3.fromRGB(168, 171, 182), Shadow = Color3.fromRGB(6, 6, 9),
        TextPrimary = Color3.fromRGB(241, 242, 246), TextSecondary = Color3.fromRGB(186, 189, 199), TextMuted = Color3.fromRGB(148, 151, 162),
        Deep = Color3.fromRGB(25, 26, 29), CardFill = 0.66,
        PaneTransparency = 0.06, Calm = 0.6, EdgeTransparency = 0.88, BorderTransparency = 0.72, SheenTransparency = 0.97,
        CardTransparency = 0.94, FieldTransparency = 0.62, ShadowTransparency = 0.62,
    },

    -- The same, darker and cooler.
    Slate = {
        PaneTop = Color3.fromRGB(36, 41, 51), PaneMid = Color3.fromRGB(26, 30, 38), PaneBottom = Color3.fromRGB(20, 23, 30),
        Rim = Color3.fromRGB(150, 164, 188), EdgeMid = Color3.fromRGB(146, 160, 184), EdgeLow = Color3.fromRGB(116, 130, 156),
        LensTint = Color3.fromRGB(200, 214, 238), Field = Color3.fromRGB(6, 8, 12),
        Accent = Color3.fromRGB(134, 170, 210), AccentDeep = Color3.fromRGB(106, 143, 187), Knob = Color3.fromRGB(242, 246, 251),
        Glyph = Color3.fromRGB(152, 164, 184), Shadow = Color3.fromRGB(2, 4, 8),
        TextPrimary = Color3.fromRGB(238, 242, 248), TextSecondary = Color3.fromRGB(176, 186, 202), TextMuted = Color3.fromRGB(136, 147, 166),
        Deep = Color3.fromRGB(15, 18, 24), CardFill = 0.66,
        PaneTransparency = 0.06, Calm = 0.6, EdgeTransparency = 0.88, BorderTransparency = 0.72, SheenTransparency = 0.97,
        CardTransparency = 0.94, FieldTransparency = 0.62, ShadowTransparency = 0.62,
    },

    -- The same in a warm gray, with a sand accent.
    Sand = {
        PaneTop = Color3.fromRGB(53, 51, 50), PaneMid = Color3.fromRGB(42, 40, 39), PaneBottom = Color3.fromRGB(34, 33, 32),
        Rim = Color3.fromRGB(190, 184, 176), EdgeMid = Color3.fromRGB(182, 176, 168), EdgeLow = Color3.fromRGB(152, 146, 138),
        LensTint = Color3.fromRGB(230, 223, 214), Field = Color3.fromRGB(16, 15, 14),
        Accent = Color3.fromRGB(214, 186, 150), AccentDeep = Color3.fromRGB(191, 160, 121), Knob = Color3.fromRGB(250, 247, 243),
        Glyph = Color3.fromRGB(180, 174, 166), Shadow = Color3.fromRGB(8, 7, 6),
        TextPrimary = Color3.fromRGB(245, 243, 240), TextSecondary = Color3.fromRGB(197, 192, 185), TextMuted = Color3.fromRGB(160, 154, 146),
        Deep = Color3.fromRGB(27, 26, 25), CardFill = 0.66,
        PaneTransparency = 0.06, Calm = 0.6, EdgeTransparency = 0.88, BorderTransparency = 0.72, SheenTransparency = 0.97,
        CardTransparency = 0.94, FieldTransparency = 0.62, ShadowTransparency = 0.62,
    },

    -- Violet glass.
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

    -- Clear ice: thinner, brighter glass with a pale cyan edge that catches much more light.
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

    -- Blossom at night: rose glass over deep plum.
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

    -- Northern lights: teal glass deepening into violet, with a mint glow.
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

    -- Matte black stone with gold inlay: nearly opaque, no sheen, the edge barely catches light.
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

    -- Light frosted glass with dark ink: the one light theme.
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

    -- Synthwave: a hot magenta edge that glows, cyan light, and a coloured halo instead of a shadow.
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

    -- Smoked amber glass, warm like a banked fire.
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

    -- OLED black: flat and fully opaque, a crisp hairline instead of lensed glass.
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

    -- Neutral smoked glass in greyscale, with a dark knob so white accents still read.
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

-- Grey text has to stay readable over a sharp game, so both greys move toward the main text colour.
-- The window has nothing blurred behind it either, so it lets less of the game through than
-- PaneTransparency asks for, and the cards and the sidebar hold a quiet fill behind their words.
for _, theme in pairs(Themes) do
    local dark = theme.PaneMid.G < 0.5
    local secondary, muted = theme.TextSecondary, theme.TextMuted
    theme.TextSecondary = secondary:Lerp(theme.TextPrimary, dark and 0.6 or 0.25)
    theme.TextMuted = dark and secondary:Lerp(theme.TextPrimary, 0.42) or muted:Lerp(theme.TextPrimary, 0.5)
    theme.Warning, theme.Danger, theme.Success = Color3.fromRGB(255, 198, 112), Color3.fromRGB(255, 112, 132), Color3.fromRGB(110, 232, 160)
    theme.Deep = theme.Deep or dark and theme.PaneMid:Lerp(Color3.new(), 0.62) or Color3.new(1, 1, 1)
    theme.Ink = theme.PaneBottom:Lerp(Color3.new(), dark and 0.3 or 0.8)
    theme.WindowClear = math.min(theme.PaneTransparency * 0.5, 0.16)
    theme.CardFill = theme.CardFill or (dark and 0.5 or 0.64)
    theme.Calm = theme.Calm or 0 -- how much quieter the pixels, the line on top and the light in popups are
    theme.PopupClear = 0 -- the menu's words are right behind a popup
end

-- Live palette: the current look's tokens. A new look morphs it in place.
local Glass = table.clone(Themes.Dusk)

local THEME_FILE_FOLDER = "FishyUI"
local THEME_FILE = THEME_FILE_FOLDER .. "/theme.txt" -- the theme a player picked before there were looks
local THEME_MORPH_TIME = 0.45

-------------------------------------------------------------------------------------------------------
-- Looks
--
-- A look is plain data: a theme to start from, the parts a player painted, and the settings they moved.
-- Looks.Resolve turns it into tokens for the palette above and gradients for the painted surfaces.
-- Everything a player left alone follows from the window's colour, so the text always fits it.
-------------------------------------------------------------------------------------------------------
local Looks = {
    MAX_STOPS = 8,
    FILE = THEME_FILE_FOLDER .. "/looks.json",
    DEFAULT_NAME = "My look",
    START = "Dusk", -- the theme a player who never changed anything sees, and what a reset goes back to
    READABLE = 3.4, -- the least contrast small text may have with what is behind it

    -- The order is part of the share code, so new parts go at the end. Fill: the part takes a gradient.
    Parts = {
        { Key = "Window", Fill = true }, { Key = "Sidebar", Fill = true }, { Key = "Cards", Fill = true },
        { Key = "Toggles", Fill = true }, { Key = "Sliders", Fill = true }, { Key = "Accent", Fill = true },
        { Key = "Buttons", Fill = true }, { Key = "Fields", Fill = true }, { Key = "Tabs", Fill = true },
        { Key = "Popups", Fill = true }, { Key = "Titles" }, { Key = "Text" }, { Key = "Small", Name = "Small text" },
        { Key = "Icons" }, { Key = "Knobs" }, { Key = "Borders" }, { Key = "Edge", Name = "Edge light" }, { Key = "Shadow" },
    },
    PartNamed = {},
    -- Settings: least, most, and the share code's letter.
    Settings = {
        Clear = { 0, 60, "a" }, Cards = { 0, 100, "b" }, Edge = { 0, 100, "c" }, Shine = { 0, 60, "d" },
        Shadow = { 0, 100, "e" }, Popups = { 0, 40, "f" },
        WindowCorner = { 0, 28, "g" }, CardCorner = { 0, 20, "h" }, ButtonCorner = { 0, 16, "i" },
        SwitchCorner = { 0, 12, "j" }, SliderHeight = { 12, 28, "k" }, Border = { 0, 3, "l" },
        Weight = { 100, 900, "m" }, TextSize = { 85, 120, "n" },
    },

    Current = { base = "Dusk", paint = {}, set = {} },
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

-- Sorted stops -> a valid ColorSequence: it has to run from 0 to 1 with rising times.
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

-- Moves a colour away from the text, a step at a time, until the text reads on it. `under` is what shows
-- through a surface of this strength.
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
            -- Borders and the light along the edge follow the window. White lines are glass on a blue window and a
            -- frame drawn around a black one, so they dim with it, led by the darker of the colors in a gradient.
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

    -- Colours that stand alone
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

    -- What the text has to be read against is worst with a white game behind light text, or a black one
    -- behind dark text. The window gives way first, colour by colour; past that it lets less through.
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

    -- Text a player coloured gives way too, when nothing behind it was painted to fit.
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
    -- Red for danger on a red window, or pink on a white one, gives way like the rest of the text.
    if guard then
        local card = painted.Cards and painted.Cards.Color or tokens.PaneMid:Lerp(tokens.Deep, tokens.CardFill)
        for _, token in ipairs({ "Danger", "Warning", "Success" }) do
            for _ = 1, 30 do
                local on = painted.Buttons and painted.Buttons.Color or card
                if math.min(Looks.Contrast(tokens[token], card), Looks.Contrast(tokens[token], on)) >= Looks.READABLE then break end
                tokens[token] = tokens[token]:Lerp(light and white or black, 0.08)
            end
        end
        -- The accent as a mark (a tick by a title, the open tab's icon, the ring round a choice) has to show on
        -- the card it sits on. Filled controls keep it exactly.
        for _ = 1, 30 do
            if Looks.Contrast(tokens.Accent, card) >= (light and 3 or 2) and Looks.Contrast(tokens.Accent, tokens.PaneMid) >= 1.8 then break end
            tokens.Accent = tokens.Accent:Lerp(light and white or black, 0.08)
        end
    end
    return tokens, painted
end

-- What a setting reads when the player hasn't moved it.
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

-------------------------------------------------------------------------------------------------------
-- Share codes: "FISHY1" and then short fields between dots, letters and digits only. A code is read by
-- matching those fields and clamping what they hold; anything else in it is ignored and nothing is run.
-------------------------------------------------------------------------------------------------------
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

-- A name nothing else has: "Blue", then "Blue 2". The library's own themes keep theirs, since scripts ask for them.
function Looks.FreeName(name)
    local free, n = name, 1
    while free == Looks.DEFAULT_NAME or rawget(Themes, free) or Looks.Find(free) do
        n += 1
        free = name .. " " .. n
    end
    return free
end

-- "Blue to purple"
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

-------------------------------------------------------------------------------------------------------
-- On disk: one file for every script that uses the library, so a player's look follows them.
-------------------------------------------------------------------------------------------------------
function Looks.Save()
    if typeof(writefile) ~= "function" then return end
    local saved = {}
    for i, entry in ipairs(Looks.Saved) do saved[i] = { name = entry.name, code = Looks.Encode(entry.look) } end
    pcall(function()
        if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
            makefolder(THEME_FILE_FOLDER)
        end
        writefile(Looks.FILE, HttpService:JSONEncode({ version = 2, current = Looks.Encode(Looks.Current), mine = Looks.Current.mine == true, saved = saved }))
    end)
end

-- The look from last time, or the theme an earlier version of the library saved. nil for a new player.
function Looks.Load()
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return nil end
    local look
    pcall(function()
        if isfile(Looks.FILE) then
            local data = HttpService:JSONDecode(readfile(Looks.FILE))
            look = Looks.Decode(data.current)
            if look then look.mine = data.mine == true end
            -- Violet was the start before Dusk, and a file from then says so even where nobody chose it.
            if not data.version and data.current == "FISHY1.bAmethyst" and not look.mine then look = nil end
            table.clear(Looks.Saved)
            for _, entry in ipairs(typeof(data.saved) == "table" and data.saved or {}) do
                local kept = typeof(entry) == "table" and Looks.Decode(entry.code)
                local name = kept and Looks.FreeName(Looks.CleanName(entry.name)) -- "Dusk" was free before the library had one
                if kept and name ~= "" and #Looks.Saved < 24 then table.insert(Looks.Saved, { name = name, look = kept }) end
            end
        elseif isfile(THEME_FILE) then
            local name = readfile(THEME_FILE)
            if name ~= "Amethyst" and rawget(Themes, name) then look = { base = name, paint = {}, set = {} } end
        end
    end)
    return look
end

-- The names a script's own theme list shows: the look in use and the ones the player saved.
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
-- Scripts read colours out of Library.Themes[Library.Theme]; a player's own look answers there too.
setmetatable(Themes, { __index = function(_, name)
    if name == Looks.DEFAULT_NAME then return Glass end
    local entry = Looks.Find(name)
    return entry and (Looks.Resolve(entry.look)) or nil
end })

-- Text and marks on the accent: dark on a pale accent, white on a strong one.
local function onAccent()
    local accent = Glass.Accent
    local pale = 0.3 * accent.R + 0.59 * accent.G + 0.11 * accent.B > 0.55
    return pale and Glass.Ink or Color3.new(1, 1, 1)
end

-- The window makes up for the light a sharp game takes from it with a haze of its own tint. A window the
-- player painted keeps their colours as they are.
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
