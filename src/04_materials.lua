-------------------------------------------------------------------------------------------------------
-- Materials
-------------------------------------------------------------------------------------------------------

-- A transparency argument may be a fixed number or a theme token / function, in which case it follows
-- the theme (materials like Onyx or Midnight dial the edge light right down).
local function themedTransparency(inst, property, source)
    if typeof(source) == "number" then
        inst[property] = source
    else
        Themed(inst, { [property] = source })
    end
end

-- 9-sliced rim: crisp on the boundary, falling away inward, so a surface reads as lensed glass.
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

-- Soft halo around a glass surface. GlassGlow is a hollow ring, so its inner edge has to line up with
-- the surface edge: `spread` px of halo per side needs SliceScale = spread / GlowRingInset.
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
    local line = Themed(New("Frame", {
        Name = "Specular",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 1),
        Size = UDim2.new(1, -inset, 0, 1),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = zIndex or 1,
    }, parent), { BackgroundTransparency = function()
        return 1 - (1 - transparency) * (1 - Glass.Calm)
    end })
    New("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, line)
    return line
end

-- 0 on a dark theme, 1 on a pale one like Frost, whose wells and cards have to be lighter than its pane
-- instead of darker.
local function paleness()
    local c = Glass.PaneMid
    return math.clamp((c.R * 0.3 + c.G * 0.6 + c.B * 0.1 - 0.35) / 0.3, 0, 1)
end

-- Solid glass, for lists and for what floats over the game on its own (the pill, the keybind list,
-- notifications), where words must not show through words: the window's colors with the light a see-through pane would have let in. `t` runs from its top to its bottom.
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
local function solidGlass()
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, glassAt(0)),
        ColorSequenceKeypoint.new(0.5, glassAt(0.5)),
        ColorSequenceKeypoint.new(1, glassAt(1)),
    })
end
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

-- Window-grade glass: theme-tinted body lit from the top-left, rim, top-edge specular and lensed edge.
-- The window, bubble, popups and notifications all use it so they read as one material.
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

-- What sits behind words, on a card and in the sidebar: a quiet fill of the window's own deep colour, so
-- the game stays out of the text.
local function plateColor(part)
    return function() return Looks.Painted[part] and Color3.new(1, 1, 1) or Glass.Deep end
end

-- The empty part of a switch or a slider.
local function trackTransparency() return 0.5 + 0.28 * math.max(paleness(), Glass.Field.G) end
-- A control keeps an outline a finger can find where the window's own border has gone quiet.
local function trackRim()
    return if Looks.Current.paint.Borders then Glass.Rim else Glass.Rim:Lerp(Glass.LensTint, math.max(paleness(), 0.85))
end

-- Popups sit over the menu's own words, so theirs is the same glass without the parts that let more through.
local function PopupMaterial(frame, radius, edgeZ)
    local pane = PaneMaterial(frame, radius, edgeZ)
    Themed(frame, { BackgroundTransparency = "PopupClear" })
    return pane
end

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
        return New("UIStroke", { Thickness = 1 }, circle)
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

-- Groupbox card: a surface of its own on the pane.
local function CardMaterial(frame, radius)
    frame.BorderSizePixel = 0
    Themed(frame, { BackgroundColor3 = plateColor("Cards"), BackgroundTransparency = cardTransparency })
    Shape.Corner(frame, radius, "CardCorner", 12)
    Themed(New("UIGradient", {}, frame), paintBinding("Cards", 90))
    return Themed(Shape.Border(frame), { Color = "Rim", Transparency = cardRim })
end

-- Etched well for inputs and dropdown fields: darker than its surroundings and shaded at the top, where
-- the lip casts a shadow. Kept at least half-opaque so the field stays visible over busy content on
-- see-through themes.
-- `plain` is for a check box: one filled with the painted color of the fields would look ticked.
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

-- The lit part of a slider or a switch: the accent running left to right, its last stretch the brightest.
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

-- The bright squircle a finger holds on to.
local function GlassKnob(parent, size, radius, zIndex)
    local knob = Themed(New("Frame", {
        Name = "Knob",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(size, size),
        BorderSizePixel = 0,
        ZIndex = zIndex,
    }, parent), {
        -- Themes with a pale accent have a dark Knob, which would vanish on an empty track.
        BackgroundColor3 = function() return (Looks.Current.paint.Knobs or Glass.Knob.G > 0.5) and Glass.Knob or Color3.new(1, 1, 1) end,
    })
    if radius then Corner(knob, radius) end
    Themed(New("UIGradient", { Rotation = 90 }, knob), {
        Color = function() return ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 1, 1):Lerp(Glass.AccentDeep, 0.14)) end,
    })
    -- A dark knob is ringed in light, or it would be a hole in the track.
    Themed(New("UIStroke", { Thickness = 1, Transparency = 0.65 }, knob), {
        Color = function() return Looks.Current.paint.Knobs and Looks.Luminance(Glass.Knob) < 0.2 and Color3.new(1, 1, 1) or Glass.Ink end,
    })
    return knob
end

-- Selection lens: nearly clear glass, brighter at the top, lit rim and a hairline specular.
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

-- A soft ring of light that swells out from the centre of `parent` and fades: the press response.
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

-- Small squircle button for the window's top-right corner. A `bare` one shows its plate only when hovered.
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

-- The small "−" in a popup's top corner. Popups still close on an outside click, but anything you dial
-- in by dragging — a colour, a gradient stop — takes the pointer well outside the panel, so there has to
-- be a deliberate way out that doesn't depend on where you let go.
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

-- Liquid lens motion. A spring pulls the lens toward its target; the faster it travels the more it
-- stretches along the path (mostly at the trailing end) and thins across it, then it relaxes to a
-- perfectly still rest. Retargeting mid-flight bends the motion instead of restarting it, and a target
-- function lets the lens follow something that is itself animating.
-- `track` owns position and length along the axis; `body`, centred inside it, owns the squash and press.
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

    -- The target can only move between frames (it follows tweens and layout), so a target function is
    -- read once per frame rather than once per substep; the indicator's reads an instance property.
    local targetFrame, frameTarget = -1, 0

    function mover:Step(dt)
        if targetFrame ~= Animator.frame then
            targetFrame, frameTarget = Animator.frame, currentTarget()
        end
        local target = frameTarget
        local damping = 2 * math.sqrt(config.Stiffness) * config.Damping
        self.velocity += (config.Stiffness * (target - self.value) - damping * self.velocity) * dt
        self.value += self.velocity * dt

        -- Press has its own looser spring so a release springs back with a little give.
        local pressDamping = 2 * math.sqrt(420) * 0.45
        self.pressVelocity += (420 * (self.pressTarget - self.press) - pressDamping * self.pressVelocity) * dt
        self.press += self.pressVelocity * dt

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
            BorderSizePixel = 0,
            ZIndex = zIndex,
        }, holder)
        Turned.Add(lines[i])
    end
    return holder, lines
end

-- Check mark drawn from a short and a long stroke, which turn about their middles and meet at the bottom; `reveal(visible)` draws or erases it.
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
