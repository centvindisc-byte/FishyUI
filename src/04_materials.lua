-------------------------------------------------------------------------------------------------------
-- Materials
-------------------------------------------------------------------------------------------------------

-- The glass itself: a rim that catches the light, a spot of it that lies on the pane, and the shadow below. The light
-- always comes from the top left. The three are pictures of the library's own (tools/art/glass.py draws them); where an
-- executor can't show a file, older ones from Roblox take the place of the first and the last.
-- How much of the light an edge catches. The setting runs over all of its range, but the eye asks for more of the
-- little that a calm look has.
Looks.EdgeClear = Looks.Shared(function() return 1 - (1 - Glass.EdgeTransparency) ^ 0.22 end)

-- A 9-sliced rim, for a pane whose corner is `radius`. Without `transparency` it is as clear as the look says.
local GlassEdge, GlassShadow, Sheen
do
local LIGHT = 60 -- where it comes from, as a gradient counts it
local RIM_PNG = "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgBAMAAAAQtmoLAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAmYh3qrvM3e5m/1VEMyIR6eF2PQAAAzVJREFUeAFiQAOCaEDJmAEfcE2v6EAB7WUhQpY4lbOkr0IHHR3lqY7KE7CrZ60CqmhPdUEGjiIuoaE4dLB2Adoxayi3gSCATpiZmZmZmZMmTFWYqjBV4bSGSgdVWM1Rc4zVPe/6uTzw6qWPtee+kLNjtgVeBTr/ev79GelYVb/uW1DakEudf97EccsqrecfL2ukLJ9wwD9//jaTMVDsc7WUMo2b0IWyobQVcrmoqtfKKOOWsICiNEIOg1X1QRnFD98Xy8cQkUBdY27invplB86bxxFDGA00N/B9Gs7H7OA6IaGcwMNGZj+PEZ3Q7MC3Fal5MJFsMPoTUlxWHzZp8f3BijFJQ0u/AwzYziOJpbRUYor6RgQc5tHABE+fPCMeiIKzoWupjT6XYSAKTsQTiZ2GqNcpBsAJPN1ICse/rzAFrIXkTve+lKMAhRBHsMQJD3GjqISAR+BrPiETQMFgIXwL31bKCXg1w5u/lONGUoKOwuXXVASkhJhOAfrfux7EjSSFEPR7KXUzIgQSgoEfZ2p4grzwYSeXFgzSCpue4EMCWYHCpsdNPCYtBIRw1a1wjboRGmHT6aA7YeOZID6k/yV0/n+hKBSFolAUDrgSymCdW8HrRuBC8E2QFfCHYk0ZVLsVaha4ECL+MhjmQjAi6z0wbENQ/odo73wPjNjQhL+NyQnd8ythpF9e4B0TKgHqUJB8SNUTACDQKC+smwYoaCjInPBr4QoAGCknjMGbD64FgFFECFG5E055QECo3O+URmTjaUDCKMhs1DvpGCCjmISAv3q3n5sLyGhW+AgMRDbd8AACuib8woHuw2cgAWd9BYz4HyhVt6ZBgtGYcFpqDAZ6Jz/2QBIdE/bGmHig+nZyo8TZaMTs5zHwBJ9ROsFjiFUk+Zei985pAFPC5KT/Tuw88j4rgAk07DB476Zn2QF82w6GwcPeO48xkAULU41bz3Me9l34MAEgL0Go5d+7HOcPPzvtgXwjTIiImGEBMX9qLYDJIA0NjcTifw7zzj/FeUtDUZSGOiWbDfMOnb+5by1YMpLU+TfMnz8um4OHzh2c4AE7REMY2Ywbv2AbOCEOUXJogFx+A/cKp6h0Qnr2AAAAAElFTkSuQmCC"
local SHADOW_PNG = "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAAAkFBMVEX///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////9oY44IAAAAL3RSTlMABQsQFhshJisxNjxBR0xRV1xiZ3J9bXeCjYiSmJ2jqK6zw77OydneuOTp1O/0+shYPioAAASgSURBVHgB7JJBcsMgEARJSJwQQIBt//+rGU2tpCsLXFy1fbarm9U4400wDMMwDMP4GGChfJxl+s8BViRccq/mipjUi/xLiUTMJBx6yr/VMOJIGNTTTvkN/Ci4AUawYSRBXk893b9KWMEEucKAn3rYIQ8h/KnAHxCBBiawQO+nHna4Y4wpxW74W1SggQnKAvq9x/Gphz3l7JTkjAgm7B/Ce02BnJ/Phz7lTasn+FtCAo8gn0H3/lNf3CDlTDhuoPbv+uqGqXuCskD2Rz+eX2pzE7RacAQW9C7x8uP8W2l3N8W9lQ2f4Sro9wf4a3u4SR6toiB0F8gAOvzqAplB3wGwP/qf8wFPFmCJHSdggAwA+6N/SQGWKDNgQM8BIv2vFQEvFsR/duxAQ2AYCAKoE7RahTZtk2a37f9/5cnaRSEXLA7zBXlmsjBdEVgAUsB6yPsOgmOVEiyC7gDO5ANIZ2cEegIWQNyzDyDv0SKQQ2gBPgFcxQdQrk8EAmg1MIz6AzL5ACjrLxiHdgcCsAa2mAr7ALikuGkHfwFC0BuoDZAXgGoHegchAAAAAAAAAAAAAAAAAAAAAAAAAAAA8M8BspPqSke3D+Am2+lsK+2YCetKx48P4OG608lQ2AeY5kV2Un59AC/LVrrMUxvwIwDbKeMv72aZZjcMQ9Ey93HIAYc50/3vrle2frg48nv5Rhs4x1dxBqTEaVHtI1AV+Eeh859KgP4VwMsIvJEIXPcWuPoJcAL1HvyaE/AWSPK9BPLEW4BvQdM+zm8bvgUeAvY9oDK9j4DOlH0PPCvgzitCehNWXf8ov+8qehOGzsQCIMnABE8h9WB4jD9QB+gSnMVvQmdklOmx66dH+FPfjTpzhkb/FeCZFU8twwgXkSKY7+fPFAAuYRTy7JKnVtKxJSKo6mVY7+Wvw1JXCEA6uoSA2wOKINcjGWz34DfijzqnALgD/xdwJ8ccgUITxm4Z5u3JF/+0zcPSjWiA4gCc6bF4do4mwKBu+wkKPzwK+Klva/DRAPH8nAU4AtsEY9B0CxTWdRPWugK/dI3h2wZwAP8X4HvAEaAJ1iDX1Vh37dIPwySqYeiXtqvHSueWjwZwAHwHhAsceAxgoNK8KKuxgYO0QG/GqizyVIGPB0C4xOGu8Hw2TSCDQCGEQsNhbIQ1gq4LHF8FxDcN+Oys8ogiYINLeAsQAhQKrUthaV0Aj+MHt/DCfEkAHIFrgOfgeougkKRZlosry9IE+Oh2Rf9/5Yu2WFwDagMpxEol4lIqJjzF7/I5AEkEbGBWqRBCCIcogIWsgiACPcTxzSIV890AfAwOpGAcPIrohD948t2bwAZW4XQmCXEBfj5ZPPP91ukQAWdgQoDC4QgJWMjqBPjxALw5Pp/fBOC9T4oQbApwgIWwDijeqMTxvfdKHQOEYBTIAUFIC0cnusFT/J58NuAHgRTIARLyApzohOf2+2+1cgisAAe/Ap3xfHzU3XvVvFXtt9YMOuO9+Y4BK6A+UHksdgOOEqyXyxTuXG73x8u3+/33+1/2+waGi/DyDzw82ft85PHqta2fI3eLCeNQ22VD/31Go2AUAADM4AHK4zgnUwAAAABJRU5ErkJggg=="
local GLOW_PNG = "iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAMAAACdt4HsAAAAYFBMVEX///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////8GYpHzAAAAH3RSTlMACBAZISkxOkJKUlpja3N7hIyUnKWttb3Fztbe5u/3CRh9FwAAAWNJREFUeAG00oEKgzAMRVGT///mOgxedzEEELFdt4G8Y581tpfjS4DL+xNgvrA/AoIfwoMxADHuwMQIhJbzrBlwXILzEDMQ/hjwZwLIhwCOkeguoQNEa5JHYNbfAQhPlSClqVDLn1/kJVTUggHnUVSBrAUDytdCYJBnSYj/L1kBQRwAgbMwEEQt1HD+YgSQJy6B94A8BIIB0hauCuRlCFABjVZBQyUA2H92oeUXLQC8AYgZWN6CAO5vwRWcZw8GfP80EBwCee8BgAbE0x1oQB6CDkEDx3MAlgg6xL1BnhBvAm8BwaUODaiwO3AKalDIHeARmOgVFOchGHB+3oEFAA6hqkMcq+Azvx0R4vWXY5iAbBXW18CLCr/e64QEAAAIQmD/1oYYMMK9q9xEH6Mvkq8yHZOfsz8Uf2n8VPmte7BwtHm4crw7YDDiOGQ55jloOuo6bDvuu3C48rh0ufa5eLr6vvYell6Ibj8Hbi0AAAAASUVORK5CYII="
local own -- the picture is the library's
function Looks.EdgeScale(radius) return math.max(radius, 1) / (own and 36 or L.SliceBaseRadius) end
local light = Looks.Shared(function() -- along it, from the top left: white, then the glass's own, then a little of the accent
    if Looks.Current.paint.Edge then return Looks.Blend(Glass.EdgeMid, Glass.EdgeMid, Glass.EdgeLow, 0.4) end
    local white = Color3.new(1, 1, 1)
    return Looks.Blend(white, Glass.EdgeMid:Lerp(white, 0.3), Glass.Accent:Lerp(white, 0.35), 0.5)
end)
local rim = Looks.Shared(function() return Looks.Current.paint.Edge and Color3.new(1, 1, 1) or Glass.Rim:Lerp(Color3.new(1, 1, 1), 0.6) end)
function GlassEdge(parent, radius, zIndex)
    own = Looks.Picture("rim1.png", RIM_PNG)
    local edge = Themed(New("ImageLabel", {
        Name = "GlassEdge",
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = own or "rbxassetid://108437916503362",
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = own and Rect.new(47, 47, 49, 49) or Rect.new(50, 50, 78, 78),
        ZIndex = zIndex,
    }, parent), { ImageColor3 = rim, ImageTransparency = Looks.EdgeClear })
    edge.SliceScale = Looks.EdgeScale(radius)
    Themed(New("UIGradient", { Rotation = LIGHT, Transparency = Ramp(0, 0, 0.5, 0.5, 1, 0.05) }, edge), { Color = light })
    return edge
end

-- The light runs along an edge while its pane moves, and comes back to where it was. Returns a function that turns it
-- away by so many degrees, or gives it a push.
function Looks.Swing(edge)
    local gradient, shown = edge:FindFirstChildOfClass("UIGradient"), LIGHT
    local spring = Spring(110, 0.6, LIGHT, function(angle)
        angle = math.floor(angle / 2 + 0.5) * 2
        if angle ~= shown then
            shown = angle
            gradient.Rotation = angle
        end
    end, 0.4)
    return function(away, push)
        if Motion.Less then return end
        spring.value -= away
        spring.velocity = math.clamp(spring.velocity + (push or 0), -900, 900)
        Animator.Wake(spring)
    end
end

-- Soft halo around a glass surface, heavier below it. The picture is a hollow ring, so its inner edge has to line up
-- with the surface edge: `spread` px of halo per side needs SliceScale = spread / GlowRingInset.
function GlassShadow(parent, spread, transparency, zIndex)
    local shadow = Themed(New("ImageLabel", {
        Name = "Shadow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, spread * 2, 1, spread * 2),
        BackgroundTransparency = 1,
        Image = Looks.Picture("shadow1.png", SHADOW_PNG) or "rbxassetid://99623734860368",
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(50, 50, 78, 78),
        SliceScale = spread / L.GlowRingInset,
        ZIndex = zIndex,
    }, parent), { ImageColor3 = "Shadow" })
    if typeof(transparency) == "number" then shadow.ImageTransparency = transparency else Themed(shadow, { ImageTransparency = transparency }) end
    return shadow
end

-- The light that falls on a pane of the window's glass, from above and the left, and what of it gathers in the accent's
-- color at the far corner, as it does under a thick piece of glass. Returns the function that makes them fit another corner.
local function clear()
    local top = Glass.SheenTransparency
    return Ramp(0, top, 0.55, top + (1 - top) * 0.65, 1, 1)
end
local spot = Looks.Shared(function()
    local shine = 1 - Glass.SheenTransparency
    return 1 - math.min(shine ^ 0.6, 0.1 + shine * 0.7)
end)
-- White on pale glass, whose own tint is a dark one.
local spotColor = Looks.Shared(function() return Looks.Luminance(Glass.LensTint) < 0.4 and Color3.new(1, 1, 1) or Glass.LensTint end)
local pooled = Looks.Shared(function() return 1 - math.min(0.13, (1 - spot()) * 1.1) end)
function Sheen(parent, radius)
    local own, corners = Looks.Picture("glow1.png", GLOW_PNG), {}
    local sheen = New(own and "ImageLabel" or "Frame", { Name = "Sheen", Size = UDim2.new(1, 0, 0.55, 0), ZIndex = 2 }, parent)
    if own then
        -- Not all of the spot's width, so that its middle lies a quarter of the way along.
        sheen.BackgroundTransparency, sheen.Image = 1, own
        sheen.ImageRectOffset, sheen.ImageRectSize = Vector2.new(16, 32), Vector2.new(48, 32)
        Themed(sheen, { ImageColor3 = spotColor, ImageTransparency = spot })
        -- Over the cards, as what lies on a pane does, and too faint to cost their words anything.
        local pool = Themed(New("ImageLabel", {
            Name = "Pool", BackgroundTransparency = 1, Image = own, ImageRectOffset = Vector2.new(0, 0), ImageRectSize = Vector2.new(48, 32),
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Size = UDim2.fromScale(0.7, 0.6), ZIndex = 49,
        }, parent), { ImageColor3 = "Accent", ImageTransparency = pooled })
        corners[2] = Corner(pool, radius)
    else
        sheen.BackgroundColor3 = Color3.new(1, 1, 1)
        Themed(New("UIGradient", { Rotation = 90 }, sheen), { Transparency = clear })
    end
    corners[1] = Corner(sheen, radius)
    return function(value)
        for _, corner in ipairs(corners) do corner.CornerRadius = UDim.new(0, value) end
    end
end
end

-- A line of light round a pane of glass instead of an even outline: bright where it faces the light, nearly gone along
-- the sides, and back a little at the far corner.
Looks.LIT = Ramp(0, 0, 0.45, 0.6, 1, 0.25)
function Looks.LitLine(stroke)
    New("UIGradient", { Rotation = 65, Transparency = Looks.LIT }, stroke)
    return stroke
end

-- 0 on a dark theme, 1 on a pale one like Frost, whose wells and cards have to be lighter than its pane
-- instead of darker.
local function paleness()
    local c = Glass.PaneMid
    return math.clamp((c.R * 0.3 + c.G * 0.6 + c.B * 0.1 - 0.35) / 0.3, 0, 1)
end

-- Solid glass, for lists and for what floats over the game on its own (the pill, the keybind list,
-- notifications), where words must not show through words: the window's colors with the light a see-through pane would
-- have let in. `t` runs from its top to its bottom.
-- On a window painted in several colors it keeps near its middle one: the whole run squeezed into a list is a
-- rainbow. Popups painted their own color share it with everything that floats.
local function glassAt(t)
    local popups, window = Looks.Painted.Popups, Looks.Painted.Window
    if popups then return Looks.Sample(popups.Stops, t) end
    local reach = if window and #window.Stops > 1 then 0.3 else 1
    local tint = Glass.LensTint
    -- Less of that light on a black window, whose rim has dimmed as well: black stays black.
    local dark = (1 - paleness()) * (0.2 + 0.8 * math.clamp((math.max(Glass.Rim.R, Glass.Rim.G, Glass.Rim.B) - 0.58) / 0.42, 0, 1)) * (1 - 0.7 * Glass.Calm)
    local haze = Color3.new(tint.R * 0.54, tint.G * 0.56, tint.B * (0.76 - 0.2 * Glass.Calm))
    local top, mid = Glass.PaneMid:Lerp(Glass.PaneTop, reach):Lerp(haze, 0.42 * dark), Glass.PaneMid:Lerp(haze, 0.3 * dark)
    local low = Glass.PaneMid:Lerp(Glass.PaneBottom, reach):Lerp(haze, 0.2 * dark):Lerp(Glass.AccentDeep, 0.08)
    if t < 0.5 then return top:Lerp(mid, t * 2) end
    return mid:Lerp(low, t * 2 - 1)
end
local solidGlass = Looks.Shared(function() return Looks.Blend(glassAt(0), glassAt(0.5), glassAt(1)) end)
-- The accent as words and small marks on it, moved toward the text's color until it can be read.
local function solidAccent()
    local on, color = glassAt(0.5), Glass.Accent
    for _ = 1, 20 do
        if Looks.Contrast(color, on) >= Looks.READABLE then break end
        color = color:Lerp(Glass.TextPrimary, 0.1)
    end
    return color
end
-- Its rim is a little stronger than the window's, as it has no edge of glass to stand out by.
local function solidRim() return math.max(0, Glass.BorderTransparency - 0.12) end

-- Window-grade glass: theme-tinted body lit from the top-left, and a rim. The popups are
-- of it too, so they read as one material; they sit over the menu's own words, so theirs lets less through.
local function PaneMaterial(frame, radius, edgeZ, isWindow)
    frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Themed(frame, { BackgroundTransparency = isWindow and "WindowClear" or "PopupClear" })
    local corner = Corner(frame, radius)
    local wash = Themed(New("UIGradient", {
        Rotation = 115,
    }, frame), isWindow and paintBinding("Window", 115, Looks.WindowColor) or paintBinding("Popups", 90, solidGlass))
    if isWindow then
        Themed(wash, { Transparency = function() return Ramp(0, 0.05 * (1 - Glass.Calm), 1, 0.08 * (1 - Glass.Calm)) end })
    end

    local border = Looks.LitLine(Themed(Shape.Border(frame), { Color = "Rim", Transparency = "BorderTransparency" }))

    return { Corner = corner, Border = border, Edge = GlassEdge(frame, radius, edgeZ) }
end
local PopupMaterial = PaneMaterial

-- What covers a page's cards where it runs out.
Looks.Foot = {
    BackgroundColor3 = Looks.Shared(Looks.WindowFoot),
    BackgroundTransparency = Looks.Shared(function() return Looks.Painted.Window and #Looks.Painted.Window.Stops > 1 and 1 or 0 end),
}

-- What sits behind words, on a card and in the sidebar: a quiet fill of the window's own deep colour, so
-- the game stays out of the text.
local plateColors = {}
local function plateColor(part)
    plateColors[part] = plateColors[part] or Looks.Shared(function() return Looks.Painted[part] and Color3.new(1, 1, 1) or Glass.Deep end)
    return plateColors[part]
end

-- The empty part of a switch or a slider.
local trackTransparency = Looks.Shared(function() return 0.5 + 0.28 * math.max(paleness(), Glass.Field.G) end)
-- The knob of a switch that is off, sunk a little into the card. On a pale track it isn't, or it would be gone. A
-- window the player painted keeps the look it was saved with.
local function restingMark()
    local pale = not Looks.Painted.Window and math.max(paleness(), math.clamp(Glass.Field.G * 2 - 1, 0, 1)) or 0
    return Glass.Glyph:Lerp(Glass.Deep, 0.4 * (1 - pale))
end
-- A control keeps an outline a finger can find where the window's own border has gone quiet.
local trackRim = Looks.Shared(function()
    return if Looks.Current.paint.Borders then Glass.Rim else Glass.Rim:Lerp(Glass.LensTint, math.max(paleness(), 0.85))
end)

-- Joins: the hollow curves where a piece of solid glass meets the edge of the screen it is stuck to. Each is
-- a square window onto a ring: the ring's hole is the curve, the ring itself is the glass.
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
        return New("UIStroke", {}, circle)
    end
    join.GlassStroke, join.RimStroke = ring(1, 0), ring(2, 1)
    Themed(join.RimStroke, { Color = "Rim", Transparency = solidRim })
    Themed(join.GlassStroke, { Color = function() return glassAt(math.max(0, join.t)) end })

    -- Puts it at one end of a body that spans x0, y0 to x1, y1 in `parent`: `last` picks the end further
    -- along the edge, clockwise. `n` is its size, `height` that of `parent`.
    function join.Place(put, side, last, n, x0, y0, x1, y1, height)
        put(join.Clip, "Visible", n >= 1)
        if n < 1 then return end
        -- It laps a little over the body, so the light along the body's side doesn't show through the glass.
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
        -- The ring's middle sits in the corner of the square that is away from both the body and the edge.
        put(join.Ring, "Position", UDim2.fromOffset(mx, my))
        put(join.Ring, "Size", UDim2.fromOffset(n * 2, n * 2))
        put(join.GlassStroke, "Thickness", math.ceil(n * 0.45) + lap + 2)
        -- Painted with the color the body has beside it.
        local t = math.floor(math.clamp((cy + n / 2) / math.max(1, height), 0, 1) * 20 + 0.5) / 20
        if t ~= join.t then
            join.t = t
            join.GlassStroke.Color = glassAt(t)
        end
    end
    return join
end

-- Groupbox card: a surface of its own on the pane, a little lighter where the light falls on it.
local CardMaterial
do
local clear = Looks.Shared(function() return 1 - Glass.CardFill end)
local rim = Looks.Shared(function() return Looks.Current.paint.Borders and 0.25 or 0.45 + Glass.BorderTransparency * 0.3 end)
local fill = paintBinding("Cards", 90, Looks.Shared(function()
    return Looks.Blend(Glass.Deep:Lerp(Glass.LensTint, 0.07), Glass.Deep, Glass.Deep, 0.4)
end))
function CardMaterial(frame, radius)
    frame.BackgroundColor3 = Color3.new(1, 1, 1)
    Themed(frame, { BackgroundTransparency = clear })
    Themed(New("UIGradient", {}, frame), fill)
    Shape.Corner(frame, radius, "CardCorner", 12)
    return Looks.LitLine(Themed(Shape.Border(frame), { Color = "Rim", Transparency = rim }))
end
end

-- Etched well for inputs and dropdown fields: darker than its surroundings and shaded at the top, where
-- the lip casts a shadow. Kept at least half-opaque so the field stays visible over busy content on
-- see-through themes.
-- `plain` is for a check box: one filled with the painted color of the fields would look ticked.
local FieldMaterial
do
local function well(plain)
    local function painted() return not plain and Looks.Painted.Fields end
    return {
        BackgroundColor3 = Looks.Shared(function() return painted() and Color3.new(1, 1, 1) or Glass.Field end),
        BackgroundTransparency = Looks.Shared(function()
            if painted() then return 0.12 end
            return math.min(Glass.FieldTransparency, 0.5 + 0.4 * math.max(paleness(), Glass.Field.G))
        end),
    }
end
local PLAIN, PAINTED = well(true), well(false)
function FieldMaterial(frame, radius, plain)
    Themed(frame, plain and PLAIN or PAINTED)
    Shape.Corner(frame, radius, "ButtonCorner", 9)
    local shade = New("UIGradient", {
        Transparency = Ramp(0, 0, 1, 0.35),
        Rotation = 90,
    }, frame)
    if not plain then Themed(shade, paintBinding("Fields", 90)) end
    return Themed(Shape.Border(frame, 0.78), { Color = trackRim })
end
end

-- A locked field sinks back into its card. Returns the function that looks again.
local function LockField(field, stroke, control, words, name)
    local rest = Library.Registry[field].BackgroundTransparency
    local function clear()
        local usual = rest()
        return control.Disabled and usual + (1 - usual) * 0.5 or usual
    end
    Themed(field, { BackgroundTransparency = clear })
    return function()
        words.TextTransparency = control.Disabled and 0.5 or 0
        if name then name.TextTransparency = words.TextTransparency end
        field.BackgroundTransparency = clear()
        Tween(stroke, Motion.Now, { Transparency = control.Disabled and 0.9 or 0.78 }) -- over what the pointer has started
    end
end

-- The lit part of a slider or a switch: the accent running left to right, its last stretch the brightest.
local function AccentFill(parent, zIndex, color, part)
    local fill = New("Frame", {
        Name = "Fill",
        BackgroundColor3 = Color3.new(1, 1, 1),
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

-- The bright squircle a finger holds on to.
local GlassKnob
do
-- Themes with a pale accent have a dark Knob, which would vanish on an empty track.
local body = Looks.Shared(function() return (Looks.Current.paint.Knobs or Glass.Knob.G > 0.5) and Glass.Knob or Color3.new(1, 1, 1) end)
local ring = Looks.Shared(function() return Looks.Current.paint.Knobs and Looks.Luminance(Glass.Knob) < 0.2 and Color3.new(1, 1, 1) or Glass.Ink end)
function GlassKnob(parent, size, radius, zIndex)
    local knob = Themed(New("Frame", {
        Name = "Knob",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(size, size),
        ZIndex = zIndex,
    }, parent), { BackgroundColor3 = body })
    if radius then Corner(knob, radius) end
    -- A dark knob is ringed in light, or it would be a hole in the track.
    Themed(New("UIStroke", { Transparency = 0.65 }, knob), { Color = ring })
    return knob
end
end

-- A line round `parent`, in a color of the look.
local function Outline(parent, color, transparency)
    return Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = transparency }, parent), { Color = color })
end

-- What marks the chosen one of several, everywhere: a plate tinted with the accent, or with what the player painted
-- the tabs. A wide one thins out to the right; a `short` one, in a strip of choices, is the same all over.
-- A theme's palest accents tint it less, or the white name on it wouldn't read; in steps, so a change of theme rarely
-- repaints it.
local plateClear = Looks.Shared(function()
    if Looks.Painted.Tabs then return 0.25 end
    return if Looks.Painted.Accent or Looks.Painted.Window then 0.62 else 0.62 + 0.04 * math.ceil(math.max(0, Looks.Luminance(Glass.Accent) - 0.5) * 12.5)
end)
local function ChosenPlate(parent, radius, zIndex, rim, short)
    local plate = Themed(New("Frame", {
        Name = "Lens",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = zIndex,
    }, parent), { BackgroundTransparency = plateClear })
    Corner(plate, radius)
    Themed(New("UIGradient", {
        Transparency = NumberSequence.new(0, short and 0 or 0.63),
    }, plate), paintBinding("Tabs", 0, accentSequence))
    if rim then Outline(plate, "Accent", 0.6) end
    return plate
end
-- The accent as a tile under an icon.
local function LitTile(parent, zIndex, width, height, radius)
    local tile = New("Frame", {
        Name = "Tile",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(width, height),
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = zIndex,
    }, parent)
    Corner(tile, radius or 8)
    Themed(New("UIGradient", { Rotation = 45 }, tile), { Color = accentSequence })
    return tile
end

-- A soft light that spreads from where `parent` was pressed and fades, like a drop let into it.
local function Pulse(parent, zIndex)
    if Motion.Less then return end
    local corner, extent = parent.AbsolutePosition, parent.AbsoluteSize
    local at, size = (UserInputService:GetMouseLocation() - Vector2.new(0, screenTop()) - corner) / extent, math.max(extent.X, extent.Y) * 2.2
    if at.X < 0 or at.X > 1 or at.Y < 0 or at.Y > 1 then at = Vector2.new(0.5, 0.5) end
    local own = Looks.Picture("glow1.png")
    local clear = own and "ImageTransparency" or "BackgroundTransparency"
    local light = Themed(New(own and "ImageLabel" or "Frame", {
        Name = "Pulse",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(at.X, at.Y),
        Size = UDim2.fromOffset(12, 12),
        BackgroundTransparency = 1,
        [clear] = own and 0.2 or 0.72,
        ZIndex = zIndex or 5,
    }, parent), { [own and "ImageColor3" or "BackgroundColor3"] = "Accent" })
    if own then light.Image = own else Corner(light, 999) end
    Tween(light, Motion.Move, { Size = UDim2.fromOffset(size, size), [clear] = 1 })
    task.delay(Motion.Move.Time, function() light:Destroy() end)
end

-- One of the buttons in the window's top-right corner. They lie on one key, so each lights up its own part of it
-- when it is pointed at; that plate is made the first time. `place` counts them from the right.
local function HeaderButton(parent, name, place)
    local button = New("TextButton", {
        Name = name,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -L.PagePadding - place * L.HeaderButton, 0, 14),
        Size = UDim2.fromOffset(L.HeaderButton, L.HeaderButton),
        ZIndex = 20,
    }, parent)
    local plate
    local function light(on)
        if not plate then
            plate = Themed(New("Frame", {
                Name = "Plate",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, -6, 0, 24),
                BackgroundTransparency = 1,
                ZIndex = 20,
            }, button), { BackgroundColor3 = "LensTint" })
            Corner(plate, 7)
        end
        Tween(plate, on and Motion.Hover or Motion.Leave, { BackgroundTransparency = on and 0.8 or 1 })
    end
    local scale = New("UIScale", { Scale = 1 }, button)
    button.MouseEnter:Connect(function()
        light(true)
        Tween(scale, Motion.Enter, { Scale = 1.08 })
        playSound("Hover")
    end)
    button.MouseLeave:Connect(function()
        light(false)
        Tween(scale, Motion.Leave, { Scale = 1 })
    end)
    button.MouseButton1Down:Connect(function() Tween(scale, Motion.Press, { Scale = 0.9 }) end)
    button.MouseButton1Up:Connect(function() Tween(scale, Motion.Enter, { Scale = 1.08 }) end)
    button.MouseButton1Click:Connect(function() playSound("Press") end)
    return button
end

-- The small "−" in a popup's top corner. Popups still close on an outside click, but anything you dial
-- in by dragging — a colour, a gradient stop — takes the pointer well outside the panel, so there has to
-- be a deliberate way out that doesn't depend on where you let go.
local function PopupClose(panel, W)
    local button = New("TextButton", {
        Name = "Close",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 10),
        Size = UDim2.fromOffset(18, 18),
        ZIndex = 30,
    }, panel)
    local plate = Themed(New("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 0.9,
        ZIndex = 30,
    }, button), { BackgroundColor3 = "LensTint" })
    Corner(plate, 6)
    local bar = Themed(New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(9, 2),
        ZIndex = 31,
    }, button), { BackgroundColor3 = "TextSecondary" })
    Corner(bar, 1)
    button.MouseEnter:Connect(function()
        Tween(plate, Motion.Hover, { BackgroundTransparency = 0.76 })
        Tween(bar, Motion.Hover, { Size = UDim2.fromOffset(11, 2), BackgroundColor3 = Glass.TextPrimary })
        playSound("Hover")
    end)
    button.MouseLeave:Connect(function()
        Tween(plate, Motion.Leave, { BackgroundTransparency = 0.9 })
        Tween(bar, Motion.Leave, { Size = UDim2.fromOffset(9, 2), BackgroundColor3 = Glass.TextSecondary })
    end)
    button.MouseButton1Click:Connect(function() W:ClosePopup() end)
    return button
end

-- Liquid lens motion. A spring pulls the lens toward its target; the faster it travels the more it
-- stretches along the path (mostly at the trailing end) and thins across it, then it relaxes to a
-- perfectly still rest. Retargeting mid-flight bends the motion instead of restarting it, and a target
-- function lets the lens follow something that is itself animating.
-- `track` owns position and length along the axis; `body`, centred inside it, owns the squash and press.
local function LiquidMover(track, body, config, flare)
    local vertical = config.Axis ~= "X"
    local baseA, baseB = vertical and track.Position.X or track.Position.Y, vertical and track.Size.X or track.Size.Y
    local mover = {
        Whole = true, Late = true,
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

    local put = PropertyCache()
    local function render()
        local speed = math.abs(mover.velocity)
        local stretch = math.min(config.MaxStretch, speed * config.StretchPerSpeed)
        local start = math.floor(mover.value - stretch * (mover.velocity >= 0 and 0.65 or 0.35) + 0.5)
        stretch = math.floor(stretch + 0.5)
        local thin = (stretch / config.MaxStretch) * config.Squash
        local press = math.max(0, mover.press)
        if vertical then
            put(track, "Position", UDim2.new(baseA.Scale, baseA.Offset, 0, start))
            put(track, "Size", UDim2.new(baseB.Scale, baseB.Offset, 0, mover.length + stretch))
            put(body, "Size", UDim2.new(1, -(thin + press * config.PressX) * 2, 1, -press * config.PressY * 2))
        else
            put(track, "Position", UDim2.new(0, start, baseA.Scale, baseA.Offset))
            put(track, "Size", UDim2.new(0, mover.length + stretch, baseB.Scale, baseB.Offset))
            put(body, "Size", UDim2.new(1, -press * config.PressX * 2, 1, -(thin + press * config.PressY) * 2))
        end
        if flare then
            local glow = math.min(1, speed / 700)
            flare.ImageTransparency = config.FlareRest - (config.FlareRest - config.FlarePeak) * glow
        end
    end

    -- The target can only move between frames (it follows tweens and layout), so a target function is
    -- read once per frame rather than once per substep; the indicator's reads an instance property.
    local targetFrame, frameTarget = -1, 0

    function mover:Step(dt)
        if targetFrame ~= Animator.frame then
            targetFrame, frameTarget = Animator.frame, currentTarget()
        end
        local target = frameTarget
        self.value, self.velocity = Animator.Solve(self.value, self.velocity, target, Feel.Move, Feel.Drop, dt)
        self.press, self.pressVelocity = Animator.Solve(self.press, self.pressVelocity, self.pressTarget, Feel.Quick, Feel.Give, dt)

        -- holdUntil keeps the lens awake while its target is still being tweened, so it can't fall
        -- asleep on the first frame of a move before the target has started going anywhere.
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

-- Roblox doesn't cut off a turned object at the edge of a scrolling frame: an arrow scrolled out of the sidebar
-- would go on being drawn over the title and out in the open. `Turned` hides such a piece while any of it is past
-- the edge. It looks when the list scrolls or changes size, and once after the piece is made.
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

-- Measures everything before it changes anything, so the window is laid out once at most.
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

-- Right-pointing chevron drawn from two hairlines; rotate the returned frame to 90 to point down.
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
            ZIndex = zIndex,
        }, holder)
        Turned.Add(lines[i])
    end
    return holder, lines
end
