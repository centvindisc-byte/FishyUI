-------------------------------------------------------------------------------------------------------
-- Toggle: a squircle switch. The knob stretches as it slides across and lands with a small bounce; on,
-- the track fills with accent light and the same moving pixels as a slider. Checkbox mode draws a check
-- mark stroke by stroke inside an etched well.
-------------------------------------------------------------------------------------------------------
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SWITCH_WIDTH, SWITCH_HEIGHT, SWITCH_KNOB = 44, 24, 18
local SWITCH_RADIUS, SWITCH_KNOB_RADIUS = 8, 6 -- plain arcs this size are within 0.2 px of a true squircle

-- Draws a switch and returns `render(instant)`, `dim(dimmed)`, `press(amount)` and `wake()`.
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

    -- A switch that has never been on has no light and no pixels to show yet.
    local fill, pixels
    local function light()
        fill = AccentFill(track, 4, toggleSequence, "Toggles")
        Shape.Corner(fill, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
        fill.Size = UDim2.fromScale(1, 1)
        fill.BackgroundTransparency = 1
        pixels = PixelField(fill, 5, togglePixels, 0.25)
        pixels:Fit(SWITCH_WIDTH)
    end

    -- The knob's shape comes from two springs: travel (0 = off, 1 = on) and press.
    local travel, travelVelocity, press = Toggle.Value and 1 or 0, 0, 0
    local put = PropertyCache()
    local function drawKnob()
        local stretch = math.min(8, math.abs(travelVelocity) * 1.6) + press * 5
        local width = SWITCH_KNOB + stretch
        local height = SWITCH_KNOB - math.min(3, stretch * 0.3)
        local left = SWITCH_HEIGHT / 2
        local center = left + (SWITCH_WIDTH - SWITCH_HEIGHT) * travel
        -- stretch toward the side the knob is heading, so it reads as being pulled across
        center += (travel > 0.5 and -1 or 1) * (width - SWITCH_KNOB) / 2 * (press > 0.01 and 1 or 0)
        put(knob, "Position", UDim2.fromOffset(center, SWITCH_HEIGHT / 2))
        put(knob, "Size", UDim2.fromOffset(width, height))
    end
    local travelSpring = Spring(520, 0.62, travel, function(value, velocity)
        travel, travelVelocity = value, velocity
        drawKnob()
    end, 0.002)
    local pressSpring -- made by the first press

    local view = {}
    local hovered = false
    function view.render(instant)
        local on = Toggle.Value
        if on and not fill then light() end
        if fill then
            pixels:Show(on, instant)
            pixels:Hover(on and hovered)
        end
        if instant then
            travelSpring:Snap(on and 1 or 0)
            if fill then fill.BackgroundTransparency = on and 0 or 1 end
            rim.Transparency = on and 0.55 or 0.78
        else
            travelSpring:Set(on and 1 or 0)
            if fill then Tween(fill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 }) end
            Tween(rim, Motion.Hover, { Transparency = on and 0.55 or 0.78 })
            if on then pixels:Wake(1.2) end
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
    function view.hover(on)
        hovered = on
        if fill then pixels:Hover(on and Toggle.Value) end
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
            Tween(fillScale, on and Motion.Pop or Motion.PopOut, { Scale = on and 1 or 0.6 })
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

        hit.MouseEnter:Connect(function()
            if not Toggle.Disabled then
                Tween(hit, Motion.Hover, { BackgroundTransparency = 0.94 })
                if view.hover then view.hover(true) end
                playSound("Hover")
            end
            local tip = Toggle.Disabled and info.DisabledTooltip or Toggle.Tooltip
            if tip and tip ~= "" then W:ShowTooltip(hit, tip) end
        end)
        hit.MouseLeave:Connect(function()
            Tween(hit, Motion.Leave, { BackgroundTransparency = 1 })
            if view.press then
                view.press(0)
                view.hover(false)
            end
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
