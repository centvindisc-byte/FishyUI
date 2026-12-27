-------------------------------------------------------------------------------------------------------
-- Toggle: a squircle switch. The knob stretches as it slides across and lands with a small bounce; on,
-- the track fills with accent light and the same moving pixels as a slider. Checkbox mode draws a check
-- mark stroke by stroke inside an etched well.
-------------------------------------------------------------------------------------------------------
local SWITCH_WIDTH, SWITCH_HEIGHT, SWITCH_KNOB = 44, 24, 18
local SWITCH_RADIUS, SWITCH_KNOB_RADIUS = 8, 6 -- plain arcs this size are within 0.2 px of a true squircle

function Container:AddToggle(idx, info)
    info = info or {}
    local W = self.W
    local row = AccessoryRow(self, 30)
    local Toggle = {
        Type = "Toggle",
        Value = info.Default == true,
        Text = info.Text or tostring(idx),
        Risky = info.Risky == true,
        Disabled = info.Disabled == true,
        Tooltip = info.Tooltip,
        Callback = info.Callback,
        Changed = nil,
    }
    local checkbox = info.Checkbox == true or Library.ForceCheckbox
    row.Label.Text = Toggle.Text

    -- The button doubles as the hover plate. It stays inside the card's padding and is round enough to
    -- read as a lozenge: wider than the padding it would be clipped square by the card's own corner.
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

    Themed(row.Label, {
        TextColor3 = function()
            if Toggle.Risky then return Glass.Danger end
            return Toggle.Value and Glass.TextPrimary or Glass.TextSecondary
        end,
    })

    local render, pixels
    if checkbox then
        local box = New("Frame", {
            Name = "Checkbox",
            Size = UDim2.fromOffset(20, 20),
            LayoutOrder = 1000,
            ZIndex = 3,
        }, row.Accessories)
        FieldMaterial(box, 6)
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
        local _, reveal = CheckGlyph(box, 5)

        render = function(instant)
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
    else
        local track = Themed(New("Frame", {
            Name = "Switch",
            Size = UDim2.fromOffset(SWITCH_WIDTH, SWITCH_HEIGHT),
            BorderSizePixel = 0,
            LayoutOrder = 1000,
            ZIndex = 3,
        }, row.Accessories), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
        Shape.Corner(track, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
        local rim = Themed(New("UIStroke", { Thickness = 1, Transparency = 0.78 }, track), { Color = trackRim })
        local fill = AccentFill(track, 4, toggleSequence, "Toggles")
        Shape.Corner(fill, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
        fill.Size = UDim2.fromScale(1, 1)
        fill.BackgroundTransparency = 1
        pixels = PixelField(fill, 5, togglePixels, 0.25)
        pixels:Fit(SWITCH_WIDTH)
        pixels.Label.Visible = false
        local knob = GlassKnob(track, SWITCH_KNOB, nil, 6)
        Shape.Corner(knob, SWITCH_KNOB_RADIUS, "SwitchCorner", SWITCH_RADIUS)

        -- The knob's shape comes from two springs: travel (0 = off, 1 = on) and press.
        local travel, travelVelocity, press = Toggle.Value and 1 or 0, 0, 0
        local function drawKnob()
            local stretch = math.min(8, math.abs(travelVelocity) * 1.6) + press * 5
            local width = SWITCH_KNOB + stretch
            local height = SWITCH_KNOB - math.min(3, stretch * 0.3)
            local left = SWITCH_HEIGHT / 2
            local center = left + (SWITCH_WIDTH - SWITCH_HEIGHT) * travel
            -- stretch toward the side the knob is heading, so it reads as being pulled across
            center += (travel > 0.5 and -1 or 1) * (width - SWITCH_KNOB) / 2 * (press > 0.01 and 1 or 0)
            knob.Position = UDim2.fromOffset(center, SWITCH_HEIGHT / 2)
            knob.Size = UDim2.fromOffset(width, height)
        end
        local travelSpring = Spring(520, 0.62, travel, function(value, velocity)
            travel, travelVelocity = value, velocity
            drawKnob()
        end, 0.002)
        local pressSpring = Spring(600, 0.7, 0, function(value)
            press = value
            drawKnob()
        end, 0.002)
        Toggle._press = pressSpring

        render = function(instant)
            local on = Toggle.Value
            pixels.Label.Visible = on
            if instant then
                travelSpring:Snap(on and 1 or 0)
                fill.BackgroundTransparency = on and 0 or 1
                rim.Transparency = on and 0.55 or 0.78
            else
                travelSpring:Set(on and 1 or 0)
                Tween(fill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 })
                Tween(rim, Motion.Hover, { Transparency = on and 0.55 or 0.78 })
                if on and W.Holder.Visible then pixels:Wake(1.5) end
            end
        end
        function Toggle._dim(dimmed)
            fill.BackgroundTransparency = Toggle.Value and (dimmed and 0.5 or 0) or 1
            knob.BackgroundTransparency = dimmed and 0.45 or 0
        end
    end

    local function paintDisabled()
        row.Label.TextTransparency = Toggle.Disabled and 0.5 or 0
        if Toggle._dim then Toggle._dim(Toggle.Disabled) end
    end

    hit.MouseEnter:Connect(function()
        if not Toggle.Disabled then
            Tween(hit, Motion.Hover, { BackgroundTransparency = 0.94 })
            if pixels and Toggle.Value then pixels:Wake(0.9) end
            playSound("Hover")
        end
    end)
    hit.MouseLeave:Connect(function()
        Tween(hit, Motion.Hover, { BackgroundTransparency = 1 })
        if Toggle._press then Toggle._press:Set(0) end
    end)
    hit.MouseButton1Down:Connect(function()
        if not Toggle.Disabled and Toggle._press then Toggle._press:Set(1) end
    end)
    hit.MouseButton1Up:Connect(function()
        if Toggle._press then Toggle._press:Set(0) end
    end)
    hit.MouseButton1Click:Connect(function()
        if Toggle.Disabled then return end
        Toggle:SetValue(not Toggle.Value)
        playSound(Toggle.Value and "ToggleOn" or "ToggleOff")
    end)
    -- Right-click pops the control out as its own satellite, so a HUD can be built from the controls
    -- actually being used. Pinning twice just re-deploys the pod that already exists.
    hit.MouseButton2Click:Connect(function()
        if Toggle.Disabled or not W.PinControl then return end
        W.PinControl({ Kind = "Toggle", Key = tostring(idx or Toggle.Text), Title = Toggle.Text, Object = Toggle })
    end)
    bindTooltip(W, hit, function()
        if Toggle.Disabled and info.DisabledTooltip then return info.DisabledTooltip end
        return Toggle.Tooltip
    end)

    function Toggle:SetValue(value)
        Toggle.Value = value == true
        render(false)
        Tween(row.Label, Motion.Hover, {
            TextColor3 = Toggle.Risky and Glass.Danger or (Toggle.Value and Glass.TextPrimary or Glass.TextSecondary),
        })
        Library:SafeCallback(Toggle.Callback, Toggle.Value)
        Library:SafeCallback(Toggle.Changed, Toggle.Value)
        Library:SafeCallback(Toggle.Mirror, Toggle.Value) -- a pinned satellite showing this toggle
        Library:UpdateDependencyBoxes()
    end

    function Toggle:OnChanged(callback)
        Toggle.Changed = callback
    end

    function Toggle:SetText(text)
        Toggle.Text = text
        row.Label.Text = text
    end

    function Toggle:SetDisabled(disabled)
        Toggle.Disabled = disabled
        paintDisabled()
    end

    function Toggle:SetVisible(visible)
        row.Row.Visible = visible
    end

    attachAccessories(Toggle, self, row.Accessories)
    render(true)
    paintDisabled()
    if info.Visible == false then row.Row.Visible = false end

    Toggle.Container = row.Row
    if idx then Library.Toggles[idx] = Toggle end
    return Toggle
end

function Container:AddCheckbox(idx, info)
    info = info or {}
    info.Checkbox = true
    return self:AddToggle(idx, info)
end
