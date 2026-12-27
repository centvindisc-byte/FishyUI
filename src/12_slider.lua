-------------------------------------------------------------------------------------------------------
-- Slider: a thick squircle track. Accent light fills it up to the knob, with small pixels that move
-- while the slider is in use, then rest; past the knob the track is plain. The knob stretches as it's
-- dragged and settles with a small snap, a value bubble floats above it while held, and reaching the top
-- end throws a few pixels. Small step counts get tick marks.
-------------------------------------------------------------------------------------------------------
-- The track's height is one of the shape settings. Everything else follows it: at the usual 20 px the
-- corner is 7, the knob 16 and the knob's corner 5.
local function sliderHeight() return Shape.Get("SliderHeight", 20) end
local function sliderCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.35 + 0.5)) end
local function sliderKnobCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.27 + 0.5)) end

function Container:AddSlider(idx, info)
    info = info or {}
    local W = self.W
    local Slider = {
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
    }

    local compact = Slider.Compact
    local holder = New("Frame", {
        Name = "Slider",
        BackgroundTransparency = 1,
        LayoutOrder = self:NextOrder(),
    }, self.Frame)
    local thick = sliderHeight()

    local function format(value)
        local text = Slider.Rounding > 0 and string.format("%." .. Slider.Rounding .. "f", value) or tostring(math.floor(value + 0.5))
        return Slider.Prefix .. text .. Slider.Suffix
    end

    -- A compact slider is one line: name, track, value. The name and the value keep the room their
    -- longest text needs, so the value never sits on the track and the track doesn't move while dragged.
    local trackLeft, trackRight = 0, 0
    if compact then
        local longest = math.max(textWidth(format(Slider.Min), 12, Enum.Font.GothamBold), textWidth(format(Slider.Max), 12, Enum.Font.GothamBold))
        trackLeft = math.max(62, textWidth(Slider.Text, 13, Enum.Font.GothamMedium) + 10)
        trackRight = longest + 16 + 8
    end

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
        Size = UDim2.fromOffset(0, 18),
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
    local rim = Themed(New("UIStroke", { Thickness = 1, Transparency = 0.78 }, tube), { Color = trackRim })
    local fill = AccentFill(tube, 3, sliderSequence, "Sliders")
    Shape.Bind(New("UICorner", {}, fill), sliderCorner)
    local pixels = PixelField(fill, 4, sliderPixels, 0.25)
    local knob = GlassKnob(tube, thick - 4, nil, 6)
    Shape.Bind(New("UICorner", {}, knob), sliderKnobCorner)

    local bubble, bubbleScale

    -- Tick marks for coarse sliders
    local ticks = {}
    local steps = (Slider.Max - Slider.Min)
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
            table.insert(ticks, { Frame = tick, Pct = pct })
        end
    end

    local function showValue(text)
        chip.Text = text
        chip.Size = UDim2.fromOffset(textWidth(text, 12, Enum.Font.GothamBold) + 4, 18)
        if bubble then
            bubble.Text = text
            bubble.Size = UDim2.fromOffset(chip.Size.X.Offset + 12, 20)
        end
    end

    -- The value bubble is only built the first time the slider is held.
    local function showBubble(visible)
        if not bubble then
            if not visible then return end
            bubble = Themed(Text(tube, {
                Name = "Bubble",
                Text = format(Slider.Value),
                TextSize = 11,
                TextTruncate = Enum.TextTruncate.None,
                TextXAlignment = Enum.TextXAlignment.Center,
                AnchorPoint = Vector2.new(0.5, 1),
                Size = UDim2.fromOffset(chip.Size.X.Offset + 12, 20),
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

    local function round(value)
        local multiplier = 10 ^ Slider.Rounding
        return math.floor(value * multiplier + 0.5) / multiplier
    end

    local function percentOf(value)
        if Slider.Max == Slider.Min then return 0 end
        return math.clamp((value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1)
    end

    -- Ticks only change when the level crosses one (or the theme has changed since they were painted).
    local paintTick = PropertyCache()

    local hovered, dragging = false, false
    local level, levelVelocity = 0, 0
    local function draw()
        local stretch = math.min(7, math.abs(levelVelocity) * 3)
        local size = thick - 4 + (dragging and 3 or (hovered and 1 or 0))
        -- The knob keeps 2 px inside the track at both ends, and the fill ends 2 px past the knob.
        -- Whole pixels, because UDim2 cuts offsets down and the pixels would come out up to 1 px off.
        local inset = math.floor(thick * (1 - level) + 0.5)
        local width = tube.AbsoluteSize.X / W.Scale.Scale
        fill.Size = UDim2.new(level, inset, 1, 0)
        pixels:Fit(level * width + inset, thick)
        knob.Position = UDim2.new(level, inset - thick / 2, 0.5, 0)
        knob.Size = UDim2.fromOffset(size + stretch, size - math.min(3, stretch * 0.35))
        if bubble then bubble.Position = UDim2.new(level, inset - thick / 2, 0, -5) end
        for _, tick in ipairs(ticks) do
            local lit = tick.Pct <= level + 0.001
            paintTick(tick.Frame, "BackgroundColor3", lit and Glass.Knob or Glass.Rim)
            paintTick(tick.Frame, "BackgroundTransparency", lit and 0.35 or 0.7)
        end
    end
    tube:GetPropertyChangedSignal("AbsoluteSize"):Connect(draw)
    if compact then
        -- In a narrow card the name gives way first, so there is always a track to drag.
        local function share()
            local room = holder.AbsoluteSize.X / W.Scale.Scale
            local left = math.floor(math.clamp(room - trackRight - 56, 0, trackLeft))
            label.Size = UDim2.new(0, math.max(0, left - 8), 1, 0)
            tube.Position = UDim2.new(0, left, 0.5, 0)
            tube.Size = UDim2.new(1, -left - trackRight, 0, thick)
        end
        holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(share)
        share()
    end
    local levelSpring = Spring(420, 0.72, 0, function(value, velocity)
        level, levelVelocity = math.clamp(value, 0, 1), velocity
        draw()
    end, 0.0005)

    Shape.Bind(holder, function()
        thick = sliderHeight()
        holder.Size = UDim2.new(1, 0, 0, compact and math.max(26, thick) or 24 + thick)
        tube.Size = UDim2.new(1, tube.Size.X.Offset, 0, thick)
        draw()
    end)

    function Slider:SetValue(value)
        value = tonumber(value)
        if not value then return end
        value = round(math.clamp(value, Slider.Min, Slider.Max))
        local changed = value ~= Slider.Value
        Slider.Value = value
        showValue(format(value))
        levelSpring:Set(percentOf(value))
        if changed then
            if W.Holder.Visible then pixels:Wake(1.5) end
            if dragging and value == Slider.Max then PixelBurst(knob, 9) end
            if dragging then playSound("Tick") end -- a fine grain of glass per step while sliding
            Library:SafeCallback(Slider.Callback, value)
            Library:SafeCallback(Slider.Changed, value)
            Library:SafeCallback(Slider.Mirror, value) -- a pinned satellite showing this slider
            Library:UpdateDependencyBoxes()
        end
    end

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
    end)
    hit.MouseButton2Click:Connect(function()
        if Slider.Disabled or not W.PinControl then return end
        W.PinControl({ Kind = "Slider", Key = tostring(idx or Slider.Text), Title = Slider.Text, Object = Slider })
    end)
    hit.MouseLeave:Connect(function()
        hovered = false
        draw()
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
    bindTooltip(W, hit, function()
        if Slider.Disabled and info.DisabledTooltip then return info.DisabledTooltip end
        return Slider.Tooltip
    end)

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
        label.Text = text
    end

    function Slider:SetDisabled(disabled)
        Slider.Disabled = disabled
        label.TextTransparency = disabled and 0.5 or 0
        chip.TextTransparency = disabled and 0.5 or 0
        fill.BackgroundTransparency = disabled and 0.5 or 0
        knob.BackgroundTransparency = disabled and 0.45 or 0
    end

    function Slider:SetVisible(visible)
        holder.Visible = visible
    end

    local start = round(math.clamp(tonumber(info.Default) or Slider.Min, Slider.Min, Slider.Max))
    Slider.Value = start
    showValue(format(start))
    levelSpring:Snap(percentOf(start))
    Slider:SetDisabled(Slider.Disabled)
    if info.Visible == false then holder.Visible = false end

    if idx then Library.Options[idx] = Slider end
    return Slider
end
