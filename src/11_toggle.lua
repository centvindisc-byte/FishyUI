-------------------------------------------------------------------------------------------------------
-- Toggle: a squircle switch. The knob draws out as it slides across, and can be taken and slid by hand; on,
-- the track fills with accent light and the same moving pixels as a slider, off it is quiet, and one that is
-- risky fills with red. Checkbox mode draws a check
-- mark stroke by stroke inside an etched well.
-------------------------------------------------------------------------------------------------------
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
-- Many scripts set a toggle to what it is already, some on every frame. told.already(on, instant): is that what it
-- shows, or is on its way to? told.forget(): something else has moved it.
local function Told()
    local shown, moved, still = nil, 0, false -- `still`: put there at once, with nothing on its way any more
    return {
        already = function(on, instant)
            local now = os.clock()
            if on == shown and (still or not instant) then return true end
            shown, still = on, instant and now - moved > 0.5
            if not instant then moved = now end
            return false
        end,
        forget = function() shown = nil end,
    }
end

local SWITCH_WIDTH, SWITCH_HEIGHT, SWITCH_KNOB = 44, 24, 18
local SWITCH_OFF = 14 -- the knob of a switch that is off
local SWITCH_RADIUS, SWITCH_KNOB_RADIUS = 8, 5 -- plain arcs this size are within 0.2 px of a true squircle

-- Draws a switch and returns `render(instant)`, `dim()`, `press(amount)` and `hover(on)`.
local function buildSwitch(row, Toggle)
    local track = Themed(New("Frame", {
        Name = "Switch",
        Size = UDim2.fromOffset(SWITCH_WIDTH, SWITCH_HEIGHT),
        LayoutOrder = 1000,
        ZIndex = 3,
    }), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
    Shape.Corner(track, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
    local rim = Themed(New("UIStroke", {}, track), { Color = trackRim })
    local knob = GlassKnob(track, SWITCH_KNOB, nil, 6)
    Shape.Corner(knob, SWITCH_KNOB_RADIUS, "SwitchCorner", SWITCH_RADIUS)

    -- A switch that has never been on has no light and no pixels to show yet.
    local fill, shade, pixels
    local lit = Looks.Lit(Toggle, toggleSequence)
    local function light()
        fill = AccentFill(track, 4, lit, "Toggles")
        shade = fill:FindFirstChildOfClass("UIGradient")
        Shape.Corner(fill, SWITCH_RADIUS, "SwitchCorner", SWITCH_RADIUS)
        fill.Size = UDim2.fromScale(1, 1)
        fill.BackgroundTransparency = 1
        pixels = PixelField(fill, 5, togglePixels, 0.1)
        -- Only in the part the knob leaves free, and from a crowded spot of the picture.
        pixels.from = 64
        pixels.Label.Size = UDim2.fromOffset(20, 20)
        pixels:Fit(26)
        pixels:Draw()
    end

    -- The knob's shape comes from two springs: travel (0 = off, 1 = on) and press.
    local travel, travelVelocity, press = Toggle.Value and 1 or 0, 0, 0
    local put = PropertyCache()
    local clear = 0 -- of the knob at rest. Held it is clear glass, the more so the more light is behind it
    local function drawKnob()
        local stretch = math.min(9, math.abs(travelVelocity) * 1.5) + press * 5
        local size = SWITCH_OFF + (SWITCH_KNOB - SWITCH_OFF) * travel
        local width = size - 2 * travel + stretch -- on, a little taller than wide, like a slider's
        local height = size - math.min(3, stretch * 0.3)
        local left = SWITCH_HEIGHT / 2
        -- Pressed, it widens toward the side it will go to.
        local center = left + (SWITCH_WIDTH - SWITCH_HEIGHT) * travel + (0.5 - math.clamp(travel, 0, 1)) * press * 5
        put(knob, "Position", UDim2.fromOffset(center, SWITCH_HEIGHT / 2))
        put(knob, "Size", UDim2.fromOffset(width, height + press * 2))
        put(knob, "BackgroundTransparency", 1 - (1 - clear) * (1 - (0.12 + 0.43 * math.clamp(travel, 0, 1)) * math.clamp(press, 0, 1)))
    end
    local travelSpring = Spring(Feel.Move, Feel.Drop, travel, function(value, velocity)
        travel, travelVelocity = value, velocity
        drawKnob()
    end, 0.002)
    local pressSpring -- made by the first press

    -- Off it is quiet glass, on it is the bright thing in the row; locked it is dimmer either way.
    local function knobLook()
        local on, color = Toggle.Value, Glass.Knob
        if not on then
            color = restingMark()
        elseif not Looks.Current.paint.Knobs and Glass.Knob.G <= 0.5 then
            color = Color3.new(1, 1, 1)
        end
        return color, Toggle.Disabled and (on and 0.3 or 0.5) or 0
    end
    Themed(knob, {
        BackgroundColor3 = function() return (knobLook()) end,
    })
    local function fillClear() return Toggle.Value and (Toggle.Disabled and 0.6 or 0) or 1 end

    local view, told = {}, Told()
    local hovered = false
    function view.render(instant)
        local on = Toggle.Value
        if told.already(on, instant) then
            if on and not instant then pixels:Wake(1.2) end
            return
        end
        if on and not fill then light() end
        if fill then
            pixels:Show(on and not Toggle.Disabled, instant)
            pixels:Hover(on and hovered and not Toggle.Disabled)
        end
        local color
        color, clear = knobLook()
        rim.Transparency = on and 0.55 or 0.78
        if instant then
            travelSpring:Snap(on and 1 or 0)
            if fill then fill.BackgroundTransparency = fillClear() end
            knob.BackgroundColor3 = color
        else
            travelSpring:Set(on and 1 or 0)
            if fill then Tween(fill, Motion.Hover, { BackgroundTransparency = fillClear() }) end
            Tween(knob, Motion.Hover, { BackgroundColor3 = color })
            drawKnob()
            if on then pixels:Wake(1.2) end
        end
    end
    function view.dim()
        told.forget()
        view.render(true)
        if not fill then return end
        shade.Color = lit()
        Tween(fill, Motion.Now, { BackgroundTransparency = fillClear() }) -- over the light of a switch that has just been flipped
    end
    function view.press(amount)
        if not pressSpring then
            if amount == 0 then return end
            pressSpring = Spring(Feel.Quick, Feel.Give, 0, function(value)
                if value == press then return end
                press = value
                drawKnob()
            end, 0.002)
        end
        pressSpring:Set(amount)
    end
    -- Taken by the knob or the track it goes where the hand goes, and to the nearer side when let go; a flick decides
    -- by itself. Calls done(on) once it was slid; a press that never went sideways stays a click.
    function view.hold(input, scale, done)
        local x = (input.Position.X - track.AbsolutePosition.X) / scale
        local start, from, room, page = input.Position, nil, SWITCH_WIDTH - SWITCH_HEIGHT, nil
        view.press(1)
        follow(input, function(position)
            local away = position - start
            if x < -8 or x > SWITCH_WIDTH + 8 then return end
            if not from then
                if math.abs(away.X) < 5 or math.abs(away.Y) > math.abs(away.X) then return end
                from, view.sliding = travel - away.X / scale / room, true
                page = input.UserInputType == Enum.UserInputType.Touch and track:FindFirstAncestorWhichIsA("ScrollingFrame")
                if page then page.ScrollingEnabled = false end
                told.forget()
            end
            travelSpring:Snap(math.clamp(from + away.X / scale / room, 0, 1))
        end, function(speed, cancelled)
            view.press(0)
            if not from then return end
            view.sliding = false
            if page then page.ScrollingEnabled = true end
            local pace = speed.X / scale / room
            travelSpring.velocity = math.clamp(pace, -8, 8)
            if cancelled then done(Toggle.Value) else done(if math.abs(pace) > 12 then pace > 0 else travel > 0.5) end
        end)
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
    FieldMaterial(box, 7, true)
    local lit = Looks.Lit(Toggle, toggleSequence)
    local fill = AccentFill(box, 4, lit, "Toggles")
    fill.AnchorPoint, fill.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
    Shape.Corner(fill, 7, "ButtonCorner", 9)
    local shade = fill:FindFirstChildOfClass("UIGradient")
    local function clear() return Toggle.Value and (Toggle.Disabled and 0.6 or 0) or 1 end
    local function size() return UDim2.fromScale(Toggle.Value and 1 or 0.6, Toggle.Value and 1 or 0.6) end
    local reveal = CheckMark(box, 5)

    local view, told = {}, Told()
    function view.render(instant)
        local on = Toggle.Value
        if told.already(on, instant) then return end
        if instant then
            fill.BackgroundTransparency, fill.Size = clear(), size()
        else
            Tween(fill, Motion.Hover, { BackgroundTransparency = clear() })
            Tween(fill, on and Motion.Enter or Motion.Exit, { Size = size() })
        end
        reveal(on, instant)
    end
    function view.dim()
        shade.Color = lit()
        told.forget()
        view.render(true)
        Tween(fill, Motion.Now, { BackgroundTransparency = clear() })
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
    }, idx, info, Library.Toggles)
    local checkbox = info.Checkbox == true or Library.ForceCheckbox
    local order = self:NextOrder()

    local row, view -- the row, and what draws the switch or the checkbox in it
    local aim -- the color its name is on its way to
    local function labelColor()
        if Toggle.Risky then return Looks.RiskyText() end
        return Toggle.Value and Glass.TextPrimary or Glass.TextSecondary
    end
    local function paintDisabled()
        row.Label.TextTransparency = Toggle.Disabled and 0.5 or 0
        view.dim()
    end

    self:Mount(function()
        row = AccessoryRow(self, order)
        row.Label.Text = Toggle.Text
        Themed(row.Label, { TextColor3 = labelColor })
        view = if checkbox then buildCheckbox(row, Toggle) else buildSwitch(row, Toggle)

        -- The button doubles as the hover plate. It stays inside the card's padding and is round enough to
        -- read as a lozenge: wider than the padding it would be clipped square by the card's own corner.
        local hit = Themed(New("TextButton", {
            Name = "Hitbox",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 8, 1, 6),
            BackgroundTransparency = 1,
            ZIndex = 1,
        }, row.Row), { BackgroundColor3 = "LensTint" })
        local round
        hit.MouseEnter:Connect(function()
            if not Toggle.Disabled then
                round = round or Corner(hit, 11) -- most are never pointed at
                Tween(hit, Motion.Hover, { BackgroundTransparency = 0.94 })
                if view.hover then view.hover(true) end
                playSound("Hover")
            end
            Toggle:_tip(hit)
        end)
        hit.MouseLeave:Connect(function()
            Tween(hit, Motion.Leave, { BackgroundTransparency = 1 })
            if view.press then
                view.press(0)
                view.hover(false)
            end
            W:HideTooltip(hit)
        end)
        local slid = 0 -- when it was last slid: the click that ends that must not flip it back
        if view.hold then
            hit.InputBegan:Connect(function(input)
                if Toggle.Disabled or not isPointer(input) then return end
                view.hold(input, W.Scale.Scale, function(on)
                    slid = os.clock()
                    if on == Toggle.Value or Toggle.Disabled then return view.render(false) end
                    task.spawn(Toggle.SetValue, Toggle, on)
                    playSound(on and "ToggleOn" or "ToggleOff")
                end)
            end)
        end
        hit.MouseButton1Click:Connect(function()
            if Toggle.Disabled or view.sliding or os.clock() - slid < 0.05 then return end
            local on = not Toggle.Value
            task.spawn(Toggle.SetValue, Toggle, on)
            playSound(on and "ToggleOn" or "ToggleOff")
        end)

        paintDisabled()
        if not Toggle.Visible then row.Row.Visible = false end
        Toggle.Container, Toggle.TextLabel, Toggle._strip = row.Row, row.Label, row.Strip
        row.Row.Parent, Toggle.Holder = self.Frame, row.Row
        function Toggle._paint()
            row.Label.TextColor3 = labelColor()
            paintDisabled()
        end
    end, Toggle)

    function Toggle:SetValue(value)
        Toggle.Value = value == true
        if row then
            local seen, color = host:Seen(), labelColor()
            view.render(not seen)
            if not seen then
                row.Label.TextColor3 = color
            elseif color ~= aim or row.Label.TextColor3 ~= color then
                Tween(row.Label, Motion.Hover, { TextColor3 = color })
            end
            aim = color
        end
        for _, addon in ipairs(Toggle.Addons) do if addon.SyncToggleState then addon.Toggled = Toggle.Value end end
        changed(Toggle)
    end

    function Toggle:SetText(text)
        Toggle.Text = text
        if row then row.Label.Text = text end
    end

    return Toggle
end

function Container:AddCheckbox(idx, info)
    return self:AddToggle(idx, merge(info or {}, { Checkbox = true }))
end
end
