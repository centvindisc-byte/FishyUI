-------------------------------------------------------------------------------------------------------
-- Themes
--
-- A player makes their own look in the Customize editor. No menu offers these any more: they are the
-- starting points a look is painted over, and what a script gets when it asks for one of them by name.
--
-- Every theme defines the same tokens, in the order of the two lists below: written out by name they were a
-- fortieth of the whole file. Colours tint the glass; the numeric tokens change the material itself (how clear
-- the pane is, how much light the edge catches, whether there is a sheen at all).
-------------------------------------------------------------------------------------------------------
local Themes = {
    -- Dusk gray: matte, quiet lines, a soft gray blue accent. What a new player starts with (Looks.START).
    Dusk = { "323337 292A2E 232427 B2B5C0 AAADB8 8C8F9A D6D9E4 0E0E11 9DB3E0 7B93C8 F4F5F9 A8ABB6 060609 F1F2F6 BABDC7 9497A2", "0.04 0.88 0.72 0.97 0.62 0.62", Deep = "191A1D", CardFill = 0.66, Calm = 0.6 },
    -- The same, darker and cooler.
    Slate = { "242933 1A1E26 14171E 96A4BC 92A0B8 74829C C8D6EE 06080C 86AAD2 6A8FBB F2F6FB 98A4B8 020408 EEF2F8 B0BACA 8893A6", "0.04 0.88 0.72 0.97 0.62 0.62", Deep = "0F1218", CardFill = 0.66, Calm = 0.6 },
    -- The same in a warm gray, with a sand accent.
    Sand = { "353332 2A2827 222120 BEB8B0 B6B0A8 98928A E6DFD6 100F0E D6BA96 BFA079 FAF7F3 B4AEA6 080706 F5F3F0 C5C0B9 A09A92", "0.04 0.88 0.72 0.97 0.62 0.62", Deep = "1B1A19", CardFill = 0.66, Calm = 0.6 },
    -- Violet glass.
    Amethyst = { "261642 0F091B 07030F E2D2FF E8E0FF C0A6F8 DECEFF 000000 CD91FF 9D5BFF FFFFFF B2A0CD 030108 F8F6FD C0B7D8 968BB4", "0.3 0.66 0.5 0.9 0.72 0.55" },
    -- Clear ice: thinner, brighter glass with a pale cyan edge that catches much more light.
    Glacier = { "183250 0A1526 040712 CEEAFF DEF0FF 94C6F4 C8E6FF 000814 7CD0FF 3E96EE FFFFFF 9AB8D2 01040A F4FAFF B4CCE2 809AB4", "0.44 0.46 0.34 0.82 0.66 0.62", Clear = 0.09 },
    -- Blossom at night: rose glass over deep plum.
    Sakura = { "4E1E38 1C0A18 0B040C FFD8EA FFE4F0 F6A2CC FFD2E6 0A0006 FF8EC2 E85298 FFFFFF D6AAC0 080206 FFF7FB E6C0D2 B28A9E", "0.3 0.62 0.48 0.9 0.72 0.55" },
    -- Northern lights: teal glass deepening into violet, with a mint glow.
    Aurora = { "10423E 091822 0D0618 C6FFEC D6FFF2 96CEEE BEFAE4 000808 62F2C2 26C696 FFFFFF 9ACEC0 010606 F2FFFA B0DED0 7CAA9E", "0.3 0.6 0.45 0.88 0.72 0.55", Clear = 0.09 },
    -- Matte black stone with gold inlay: nearly opaque, no sheen, the edge barely catches light.
    Onyx = { "24221F 131211 0A0A09 96886E D2C4AA 968468 ECD4A4 000000 EAC278 C69646 FCF6EA ACA292 000000 F6F1E8 C0B7A8 8A8276", "0.04 0.9 0.7 1 0.6 0.35" },
    -- Light frosted glass with dark ink: the one light theme.
    Frost = { "FCFDFF EAEFF8 D6DEEE A0AECC FFFFFF CED8EC 2E4074 2E4074 4070F0 2852D6 FFFFFF 606A84 1E2848 161A28 465068 7A8498", "0.16 0.3 0.42 0.78 0.93 0.72" },
    -- Synthwave: a hot magenta edge that glows, cyan light, and a coloured halo instead of a shadow.
    Neon = { "240836 0D0419 04020C FF54CC FF8CDE 5CDEFF FF7ADE 000000 48ECFF FF48C0 FFFFFF CC98E0 961496 FFF4FC DEB6E8 A27AB2", "0.2 0.42 0.08 1 0.58 0.62" },
    -- Smoked amber glass, warm like a banked fire.
    Ember = { "522610 1F0E08 0C0604 FFD6B2 FFE4CC F0A064 FFD0A2 080200 FF9E4A E86A28 FFFAF4 D6B092 0A0402 FFF8F0 E8C4A8 B08A6E", "0.28 0.62 0.5 0.88 0.72 0.55" },
    -- OLED black: flat and fully opaque, a crisp hairline instead of lensed glass.
    Midnight = { "08080A 030304 000000 484854 787882 50505A FFFFFF FFFFFF 8EA2FF 6270F2 F2F2F8 8E8E98 000000 EEEEF4 A2A2AC 666670", "0.02 1 0.25 1 0.95 0.3" },
    -- Neutral smoked glass in greyscale, with a dark knob so white accents still read.
    Smoke = { "303036 151518 08080A ECECF2 F0F0F6 B2B2BE F0F0F8 000000 EEEEF6 AAAAB8 1C1C20 AAAAB2 000000 F8F8FA C0C0C6 8C8C94", "0.34 0.6 0.55 0.88 0.72 0.55", Clear = 0.1 },
}
local THEME_KEYS = {
    "PaneTop PaneMid PaneBottom Rim EdgeMid EdgeLow LensTint Field Accent AccentDeep Knob Glyph Shadow TextPrimary TextSecondary TextMuted",
    "PaneTransparency EdgeTransparency BorderTransparency SheenTransparency FieldTransparency ShadowTransparency",
}
for name, given in pairs(Themes) do
    local theme = { Warning = Color3.fromRGB(255, 198, 112), Danger = Color3.fromRGB(255, 112, 132), Success = Color3.fromRGB(110, 232, 160) }
    for i, keys in ipairs(THEME_KEYS) do
        local value = given[i]:gmatch("%S+")
        for key in keys:gmatch("%S+") do theme[key] = if i == 1 then Color3.fromHex(value()) else tonumber(value()) end
    end
    -- Grey text has to stay readable over a sharp game, so both greys move toward the main text colour. The calm
    -- themes let next to nothing of it through, so theirs can stay apart: titles, then text, then small print.
    -- The window has nothing blurred behind it either, so it lets less of the game through than
    -- PaneTransparency asks for, and the cards and the sidebar hold a quiet fill behind their words. Clear: how much it
    -- lets through, where a white game would still wash out the small text.
    local dark = theme.PaneMid.G < 0.5
    local primary, secondary, muted = theme.TextPrimary, theme.TextSecondary, theme.TextMuted
    theme.TextSecondary = secondary:Lerp(primary, given.Calm and 0.3 or dark and 0.6 or 0.25)
    theme.TextMuted = if given.Calm then muted:Lerp(secondary, 0.4) elseif dark then secondary:Lerp(primary, 0.42) else muted:Lerp(primary, 0.5)
    theme.Deep = given.Deep and Color3.fromHex(given.Deep) or dark and theme.PaneMid:Lerp(Color3.new(), 0.62) or Color3.new(1, 1, 1)
    theme.Ink = theme.PaneBottom:Lerp(Color3.new(), dark and 0.3 or 0.8)
    theme.WindowClear = given.Clear or math.min(theme.PaneTransparency * 0.5, 0.16)
    theme.CardFill = given.CardFill or (dark and 0.5 or 0.64)
    theme.Calm = given.Calm or 0 -- how much quieter the pixels, the line on top and the light in popups are
    theme.PopupClear = 0 -- the menu's words are right behind a popup
    Themes[name] = theme
end

-- Live palette: the current look's tokens. A new look morphs it in place.
local Glass = table.clone(Themes.Dusk)

-------------------------------------------------------------------------------------------------------
-- Looks
--
-- A look is plain data: a theme to start from, the parts a player painted, and the settings they moved.
-- Looks.Resolve turns it into tokens for the palette above and gradients for the painted surfaces.
-- Everything a player left alone follows from the window's colour, so the text always fits it.
-------------------------------------------------------------------------------------------------------
local Looks = {
    MAX_STOPS = 8, -- that a player can add; a script's gradient may have the 20 a ColorSequence takes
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
    Order = {}, -- the names a script's own theme list shows: the look in use and the ones the player saved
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
        -- Red for danger on a red window, or pink on a white one, gives way like the rest of the text.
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
    local usual = Looks.Current.set[key]
        or ({ CardCorner = 12, ButtonCorner = 9, SwitchCorner = 8, SliderHeight = 20, Border = 1, Weight = 500, TextSize = 100 })[key]
    if usual or key == "WindowCorner" then return usual end -- the script says how round the window is
    local tokens = Looks.Resolve(Looks.Current) -- not the palette, which may be on its way to another look
    local part = ({
        Clear = tokens.WindowClear, Cards = tokens.CardFill, Edge = 1 - tokens.EdgeTransparency,
        Shine = 1 - tokens.SheenTransparency, Shadow = 1 - tokens.ShadowTransparency, Popups = tokens.PopupClear,
    })[key]
    return math.floor(part * 100 + 0.5)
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
                for i = 1, math.min(#hexes / 8, part.Fill and 20 or 1) do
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

-- string.lower knows only English: the capitals of Cyrillic and of the accented Latin letters are done here.
function Looks.Lower(text)
    return (text:lower():gsub("([\195\208])([\128-\175])", function(lead, c)
        local at = c:byte()
        if lead == "\195" then return at < 159 and lead .. string.char(at + 32) or nil end
        return if at < 144 then "\209" .. string.char(at + 16) elseif at < 160 then lead .. string.char(at + 32) else "\209" .. string.char(at - 32)
    end))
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
        local ends = { 0.035, 0.11, 0.19, 0.4, 0.46, 0.54, 0.69, 0.81, 0.955, 1.01 } -- the last one is past every hue
        for i, stop in ipairs(ends) do
            if h < stop then return names[i] end
        end
    end
    local first, last = word(stops[1].color), word(stops[#stops].color)
    return first == last and first or first .. " to " .. last:lower()
end

-------------------------------------------------------------------------------------------------------
-- On disk: one file for every script that uses the library, so a player's look follows them.
-------------------------------------------------------------------------------------------------------
-- What `file` in the library's folder holds, or nil.
function Looks.Read(file)
    if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return nil end
    local ok, text = pcall(function() return isfile("FishyUI/" .. file) and readfile("FishyUI/" .. file) end)
    return ok and text or nil
end

-- Writes text there, or a table as JSON.
function Looks.Write(file, data)
    if typeof(writefile) ~= "function" then return end
    pcall(function()
        if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder("FishyUI") then makefolder("FishyUI") end
        writefile("FishyUI/" .. file, typeof(data) == "table" and HttpService:JSONEncode(data) or data)
    end)
end

do
local known -- what the file held when this window last read or wrote it
local function onDisk()
    local text = Looks.Read("looks.json")
    if not text then return end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, text)
    data = ok and typeof(data) == "table" and data or {}
    local names = {}
    if typeof(data.saved) ~= "table" then data.saved = {} end
    for _, entry in ipairs(data.saved) do
        if typeof(entry) == "table" then names[entry.name or ""] = true end
    end
    return data, names
end
local function keep(entry)
    local look = typeof(entry) == "table" and Looks.Decode(entry.code)
    local name = look and Looks.FreeName(Looks.CleanName(entry.name)) -- "Dusk" was free before the library had one
    if look and name ~= "" and #Looks.Saved < 24 then table.insert(Looks.Saved, { name = name, look = look }) end
end

-- Another script's window may have written there since: the looks it saved or deleted by name are taken over, and the
-- look in use is only written where it changed here, and a script's never over one the player made there. `anyway`: the
-- player asked for this one.
function Looks.Save(anyway)
    local current, mine = Looks.Encode(Looks.Current), Looks.Current.mine == true
    local now = { version = 2, current = current, mine = mine, saved = {} }
    local there, names = onDisk()
    if there and known then
        for i = #Looks.Saved, 1, -1 do
            local name = Looks.Saved[i].name
            if known.names[name] and not names[name] then table.remove(Looks.Saved, i) end
        end
        for _, entry in ipairs(there.saved) do
            if typeof(entry) == "table" and not known.names[entry.name] and not Looks.Find(entry.name) then keep(entry) end
        end
        Looks.Relist()
        if not anyway and there.current and (current == known.current or there.mine == true and not known.mine and not mine) then
            now.current, now.mine = there.current, there.mine == true
        end
    end
    names = {}
    for i, entry in ipairs(Looks.Saved) do now.saved[i], names[entry.name] = { name = entry.name, code = Looks.Encode(entry.look) }, true end
    known = { current = current, mine = mine, names = names }
    Looks.Write("looks.json", now)
end

-- The look from last time, or the theme an earlier version of the library saved. nil for a new player.
function Looks.Load()
    local data, names = onDisk()
    known = { names = names or {} }
    if not data then
        local name = Looks.Read("theme.txt")
        return if name and name ~= "Amethyst" and rawget(Themes, name) then { base = name, paint = {}, set = {} } else nil
    end
    local look = Looks.Decode(data.current)
    if look then look.mine = data.mine == true end
    -- Violet was the start before Dusk, and a file from then says so even where nobody chose it.
    if not data.version and data.current == "FISHY1.bAmethyst" and not look.mine then look = nil end
    known.current, known.mine = look and Looks.Encode(look), look ~= nil and look.mine
    table.clear(Looks.Saved)
    for _, entry in ipairs(data.saved) do keep(entry) end
    return look
end
end

function Looks.Find(name)
    for i, entry in ipairs(Looks.Saved) do
        if entry.name == name then return entry, i end
    end
    return nil
end
function Looks.Relist()
    table.clear(Looks.Order)
    table.insert(Looks.Order, Looks.DEFAULT_NAME)
    for _, entry in ipairs(Looks.Saved) do table.insert(Looks.Order, entry.name) end
end
-- Scripts read colours out of Library.Themes[Library.Theme]; a player's own look answers there too.
setmetatable(Themes, { __index = function(_, name)
    if name == Looks.DEFAULT_NAME or name == Looks.Current.name then return Glass end
    local entry = Looks.Find(name)
    return entry and (Looks.Resolve(entry.look))
end })

-- Text and marks on the accent: dark on a pale accent, white on a strong one.
local function onAccent()
    local accent = Glass.Accent
    local pale = 0.3 * accent.R + 0.59 * accent.G + 0.11 * accent.B > 0.55
    return pale and Glass.Ink or Color3.new(1, 1, 1)
end

-- A gradient of three colors, the second one halfway or at `middle`.
function Looks.Blend(first, second, third, middle)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, first), ColorSequenceKeypoint.new(middle or 0.5, second), ColorSequenceKeypoint.new(1, third),
    })
end

-- The window makes up for the light a sharp game takes from it with a haze of its own tint. A window the
-- player painted keeps their colours as they are.
function Looks.WindowColor()
    if Looks.Painted.Window then return Looks.Painted.Window.Sequence end
    local tint = Glass.LensTint
    local haze = Color3.new(tint.R * 0.6, tint.G * 0.6, tint.B * 0.6)
    local lift = if Glass.PaneMid.G < 0.5 then math.min(Glass.PaneTransparency, 0.3) * 0.9 else 0
    -- The calm themes are gray by themselves: a little of the accent falls in from the top left.
    local top, mid = Glass.PaneTop:Lerp(Glass.AccentDeep, 0.16 * Glass.Calm), Glass.PaneMid:Lerp(Glass.AccentDeep, 0.05 * Glass.Calm)
    return Looks.Blend(top:Lerp(haze, lift), mid:Lerp(haze, lift), Glass.PaneBottom:Lerp(haze, lift))
end
-- Its color near the bottom, where pages run out.
function Looks.WindowFoot()
    local points = Looks.WindowColor().Keypoints
    return points[math.max(1, #points - 1)].Value:Lerp(points[#points].Value, 0.6)
end

