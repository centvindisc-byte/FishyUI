-------------------------------------------------------------------------------------------------------
-- Slider: a thick squircle track. Accent light fills it up to the knob, with small pixels that move
-- while the slider is in use, then rest; past the knob the track is plain. The knob is on the pointer for as long as
-- it is held, a value bubble floats above it, and it leans softly on either end. Small step counts get tick marks,
-- and the knob rests in each. A click on the number types one.
-------------------------------------------------------------------------------------------------------
-- The track's height is one of the shape settings. Everything else follows it: at the usual 20 px the
-- corner is 7, the knob 10 by 16 and the knob's corner 4.
local sliderCorner
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local function sliderHeight() return Shape.Get("SliderHeight", 20) end
local function sliderGrip() return math.floor(sliderHeight() / 2) end -- how wide the knob is
function sliderCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.35 + 0.5)) end
local function sliderKnobCorner(corner) corner.CornerRadius = UDim.new(0, math.floor(sliderHeight() * 0.2 + 0.5)) end

-- Builds the view of `Slider` and returns what its methods need to draw with.
local function buildSlider(container, Slider, info, order, format)
    local W, host = container.W, container.Host
    local compact = Slider.Compact
    local holder = New("Frame", {
        Name = "Slider",
        BackgroundTransparency = 1,
        LayoutOrder = order,
    })
    local thick, grip = sliderHeight(), sliderGrip()

    -- A compact slider is one line: name, track, value. The value keeps the room its longest text needs, so it never
    -- sits on the track or the name, and neither moves while dragged. No room is less than a usual text needs: the
    -- tracks of a few short ones end at the same place.
    local trackLeft, trackRight, valueRoom = 0, 0, 0
    local function measure()
        valueRoom = math.max(textWidth(format(Slider.Min), 12, Enum.Font.GothamBold), textWidth(format(Slider.Max), 12, Enum.Font.GothamBold)) + 14
        if not compact then return end
        trackLeft = math.max(62, textWidth(Slider.Text, 13, Enum.Font.GothamMedium) + 10)
        trackRight = math.max(46, valueRoom)
    end
    measure()

    local label = Themed(Text(holder, {
        Name = "Label",
        Text = Slider.Text,
        FontFace = FONT_MEDIUM,
        TextSize = 13,
        Size = compact and UDim2.new(0, trackLeft, 1, 0) or UDim2.new(1, -valueRoom, 0, 18),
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
        ZIndex = 2,
    }, holder), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
    Shape.Bind(New("UICorner", {}, tube), sliderCorner)
    Themed(New("UIStroke", { Transparency = 0.78 }, tube), { Color = trackRim })
    local lit = Looks.Lit(Slider, sliderSequence)
    local fill = AccentFill(tube, 3, lit, "Sliders")
    Shape.Bind(New("UICorner", {}, fill), sliderCorner)
    local pixels = PixelField(fill, 4, sliderPixels, 0.1)
    local knob = GlassKnob(tube, thick - 4, nil, 6)
    Shape.Bind(New("UICorner", {}, knob), sliderKnobCorner)

    local bubble, bubbleScale

    local put = PropertyCache()
    -- Tick marks for coarse sliders. A tick the range no longer has a step for is kept, out of sight.
    local ticks = {}
    local function layTicks()
        local steps = Slider.Max - Slider.Min
        local count = Slider.Rounding == 0 and steps >= 2 and steps <= 12 and math.floor(steps - 1) or 0
        for i = 1, math.max(count, #ticks) do
            local entry = ticks[i]
            if not entry then
                entry = { Frame = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(2, 6), ZIndex = 5 }, tube) }
                Corner(entry.Frame, 1)
                Themed(entry.Frame, { BackgroundColor3 = function() return entry.Lit and Glass.Knob or Glass.Glyph end })
                ticks[i] = entry
            end
            entry.Pct = i / steps
            if i <= count then put(entry.Frame, "Position", UDim2.new(entry.Pct, (grip + 4) * (0.5 - entry.Pct), 0.5, 0)) end
            if count < #ticks then put(entry.Frame, "Visible", i <= count) end
        end
    end
    layTicks()

    local shownText, chipWidth
    local function showValue(text)
        if text == shownText then return end
        shownText = text
        chipWidth = textWidth(text, 12, Enum.Font.GothamBold) + 4
        -- The number stands out and its unit steps back. A text with marks of its own is left as it is.
        local number, unit = text:match("^([%d%.,%-]+)([^%d<>&]+)$")
        put(chip, "RichText", number ~= nil)
        chip.Text = if number then number .. '<font transparency="0.35">' .. unit .. "</font>" else text
        put(chip, "Size", UDim2.fromOffset(chipWidth, 18))
        if bubble then
            bubble.Text = text
            put(bubble, "Size", UDim2.fromOffset(chipWidth + 12, 20))
        end
    end

    -- The value bubble is only built the first time the slider is held.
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
                ZIndex = 8,
            }), { BackgroundColor3 = "Accent", TextColor3 = onAccent })
            Corner(bubble, 6)
            bubbleScale = New("UIScale", { Scale = 0 }, bubble)
        end
        Tween(bubbleScale, visible and Motion.Enter or Motion.Exit, { Scale = visible and 1 or 0 })
    end

    local hit = New("TextButton", {
        Name = "Hitbox",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, -4),
        Size = UDim2.new(1, 0, 1, 8),
        ZIndex = 10,
    }, tube)

    -- Ticks only change when the level crosses one (or the theme has changed since they were painted).
    local paintTick = PropertyCache()

    local hovered, dragging = false, false
    -- What is seen is kept apart from the value, which follows the pointer at once. `hand` is where the hand is on the
    -- track, past its ends too, while it holds the knob.
    local hand, notches
    local level, speed = 0, 0 -- where the knob is, 0 to 1, and how fast it goes, in pixels a second
    local handSpeed = 0
    local gap, gapSpeed = 0, 0 -- how far it still is from a hand that took hold elsewhere on the track
    local held, heldSpeed = 0, 0 -- how firmly it is held
    local lean, leanSpeed = 0, 0 -- how hard it leans on an end
    -- The track's width, kept up to date by its own signal: reading it back after a write
    -- makes the engine lay the whole window out again on the spot, once per step of a drag.
    local tubeWidth = 0
    local function draw()
        local across = grip + 4
        -- The knob keeps 2 px inside the track at both ends, and the fill ends 2 px past the knob.
        -- Whole pixels, because UDim2 cuts offsets down and the pixels would come out up to 1 px off.
        local inset = math.floor(across * (1 - level) + 0.5)
        put(fill, "Size", UDim2.new(level, inset, 1, 0))
        pixels:Fit(level * tubeWidth + inset, thick)
        -- It draws out behind itself as it moves, and gives a little against an end.
        local stretch = math.min(4, math.abs(speed) / 160)
        local shift = (level > 0.5 and 1 or -1) * lean - math.sign(speed) * stretch / 2
        put(knob, "Position", UDim2.new(level, inset - across / 2 + shift, 0.5, 0))
        -- Held it is clear glass, with the light of the track in it.
        put(knob, "BackgroundTransparency", 1 - (Slider.Disabled and 0.7 or 1) * (1 - math.floor(math.clamp(held * 1.7 - 0.7, 0, 1) * 10 + 0.5) * 0.045))
        put(knob, "Size", UDim2.fromOffset(grip + held * 3 + stretch - lean * 2, thick - 4 + held * 2 - stretch * 0.3 + lean))
        if bubble then put(bubble, "Position", UDim2.new(level, inset - across / 2, 0, -5)) end
        for _, tick in ipairs(ticks) do
            local lit = tick.Pct <= level + 0.001
            tick.Lit = lit
            paintTick(tick.Frame, "BackgroundColor3", lit and Glass.Knob or Glass.Glyph)
            paintTick(tick.Frame, "BackgroundTransparency", lit and 1 or 0.6) -- they would get lost among the pixels
        end
    end
    host:Track(tube, function(width)
        tubeWidth = width
        return draw
    end)
    local placeCompact
    if compact then
        -- In a narrow card the name gives way first, so there is always a track to drag.
        host:Track(holder, function(room)
            placeCompact = function()
                local left = math.floor(math.clamp(room - trackRight - 52, 0, trackLeft))
                put(label, "Size", UDim2.new(0, math.max(0, left - 8), 1, 0))
                put(tube, "Position", UDim2.new(0, left, 0.5, 0))
                tube.Size = UDim2.new(1, -left - trackRight, 0, thick)
            end
            return placeCompact
        end, true)
    end

    local function refit()
        measure()
        if placeCompact then placeCompact() elseif not compact then put(label, "Size", UDim2.new(1, -valueRoom, 0, 18)) end
    end

    local drawn = thick
    local measured = Fonts.Room * textScale()
    Shape.Bind(holder, function()
        thick, grip = sliderHeight(), sliderGrip()
        holder.Size = UDim2.new(1, 0, 0, compact and math.max(L.RowHeight, thick) or 22 + thick)
        if measured ~= Fonts.Room * textScale() then -- the look's text has grown or shrunk
            measured = Fonts.Room * textScale()
            refit()
            local text = shownText
            if text then
                shownText = nil
                showValue(text)
            end
        end
        if thick == drawn then return end
        drawn = thick
        tube.Size = UDim2.new(1, tube.Size.X.Offset, 0, thick)
        layTicks()
        draw()
    end)

    local function percentOf(value)
        if Slider.Max == Slider.Min then return 0 end
        return math.clamp((value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1)
    end
    level = percentOf(Slider.Value)

    -- Wide steps are notches: the knob rests in each and slips over to the next.
    local function notched(at)
        if not notches then return at end
        local place = at * notches
        local near = math.floor(place + 0.5)
        local off = (place - near) * 2
        return (near + math.sign(off) * math.abs(off) ^ 2.2 / 2) / notches
    end
    local feel = { Whole = true }
    function feel:Step(dt)
        local travel = math.max(1, tubeWidth - grip - 4)
        local goal, leans = percentOf(Slider.Value), 0
        if hand then
            goal = notched(math.clamp(hand, 0, 1))
            handSpeed += ((goal - level + gap) * travel / dt - handSpeed) * (1 - math.exp(-dt / 0.04))
            gap, gapSpeed = Animator.Solve(gap, gapSpeed, 0, Feel.Grip, 1, dt)
            level, speed = goal + gap, handSpeed + gapSpeed * travel
            leans = math.min(1, math.max(-hand, hand - 1, 0) * travel / 40)
        else
            local pace
            level, pace = Animator.Solve(level, speed / travel, goal, Feel.Move, Feel.Give, dt)
            speed = pace * travel
            if level < 0 or level > 1 then
                level, leanSpeed, speed = math.clamp(level, 0, 1), leanSpeed + math.min(8, math.abs(speed) / 40), 0
            end
        end
        local grasp = dragging and 1 or hovered and 0.4 or 0
        held, heldSpeed = Animator.Solve(held, heldSpeed, grasp, dragging and Feel.Quick or Feel.Move, Feel.Give, dt)
        lean, leanSpeed = Animator.Solve(lean, leanSpeed, leans, Feel.Quick, Feel.Give, dt)
        if math.abs(level - goal) * travel > 0.15 or math.abs(speed) > 3 or math.abs(gapSpeed) * travel > 3
            or math.abs(held - grasp) + math.abs(lean - leans) > 0.02 or math.abs(heldSpeed) + math.abs(leanSpeed) > 0.4 then return true end
        level, speed, gap, gapSpeed, held, heldSpeed, lean, leanSpeed = goal, 0, 0, 0, grasp, 0, leans, 0
        return false
    end
    function feel:Render()
        pixels.drive = dragging and 3 + math.min(15, math.abs(speed) / 40) or nil
        draw()
    end

    local grabbed = 0 -- how far from its middle the knob was taken, in screen pixels
    local function slide(x)
        local left, width = tube.AbsolutePosition.X, tube.AbsoluteSize.X
        if width <= 0 then return end
        local edge = (grip + 4) / 2 * W.Scale.Scale
        local was = hand
        hand = (x - grabbed - left - edge) / math.max(1, width - edge * 2)
        if was and (hand >= 1 and was < 1 or hand <= 0 and was > 0) then
            leanSpeed += math.min(8, math.abs(speed) / 40)
            playSound("End")
        end
        task.spawn(Slider.SetValue, Slider, Slider.Min + (Slider.Max - Slider.Min) * math.clamp(hand, 0, 1))
        Animator.Wake(feel)
    end
    -- Taken by the knob it stays as it lies in the hand; taken anywhere else on the track it comes over.
    local function take(x, near)
        local steps = math.floor((Slider.Max - Slider.Min) * 10 ^ Slider.Rounding + 0.5)
        notches = steps >= 1 and tubeWidth / steps >= 10 and steps or nil
        local was = level
        hand, handSpeed = level, 0
        grabbed = x - tube.AbsolutePosition.X - ((grip + 4) / 2 + level * (tubeWidth - grip - 4)) * W.Scale.Scale
        if not near then
            grabbed = 0
            slide(x)
        end
        gap, gapSpeed = was - notched(math.clamp(hand, 0, 1)), near and 0 or speed / math.max(1, tubeWidth - grip - 4)
    end
    local function setDragging(active)
        dragging = active
        playSound(active and "Press" or "ToggleOff")
        pixels:Hold(active)
        showBubble(active)
        Animator.Wake(feel)
    end

    hit.MouseEnter:Connect(function()
        if not Slider.Disabled then
            hovered = true
            pixels:Hover(true)
            playSound("Hover")
            Animator.Wake(feel)
        end
        Slider:_tip(hit)
    end)
    hit.MouseLeave:Connect(function()
        hovered = false
        pixels:Hover(false)
        Animator.Wake(feel)
        W:HideTooltip(hit)
    end)
    hit.InputBegan:Connect(function(input)
        if not isPointer(input) or Slider.Disabled or dragging then return end
        local touch = input.UserInputType == Enum.UserInputType.Touch
        local start, page = input.Position, nil
        local middle = tube.AbsolutePosition.X + ((grip + 4) / 2 + level * (tubeWidth - grip - 4)) * W.Scale.Scale
        local near = math.abs(start.X - middle) <= (grip / 2 + (touch and 14 or 3)) * W.Scale.Scale
        local function hold(x)
            -- The page stays where it is while a finger slides.
            page = touch and hit:FindFirstAncestorWhichIsA("ScrollingFrame")
            if page then page.ScrollingEnabled = false end
            setDragging(true)
            take(x, near)
        end
        -- A finger on the track may be about to scroll the page: it has the slider once it goes sideways, or lifts.
        if near or not touch then hold(start.X) end
        local gone = false
        follow(input, function(position)
            if Slider.Disabled then return end
            if not dragging and not gone then
                local x, y = math.abs(position.X - start.X), math.abs(position.Y - start.Y)
                if math.max(x, y) < 8 then return end
                gone = y > x
                if not gone then hold(position.X) end
            end
            if dragging then slide(position.X) end
        end, function(released, cancelled)
            if not dragging then
                if gone or cancelled or Slider.Disabled then return end
                hold(start.X)
            end
            if page then page.ScrollingEnabled = true end
            hand, gap, gapSpeed = nil, 0, 0
            -- The value is where it was let go. Only a trace of the speed is left to be seen.
            speed = math.clamp(released.X / W.Scale.Scale * 0.3, -160, 160)
            setDragging(false)
        end)
    end)

    -- A click on the number turns it into a box to type in.
    local box
    local typing = New("TextButton", {
        Name = "Type", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 4, 1, 0), Size = UDim2.new(1, 12, 1, 3), ZIndex = 11, -- the track's own reach begins right under it
    }, chip)
    typing.MouseButton1Click:Connect(function()
        if Slider.Disabled or box or info.AllowRightClickInput == false then return end
        box = New("TextBox", {
            Name = "Number", BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right, TextSize = 12 * textScale(), FontFace = Fonts.Bold,
            TextColor3 = solidAccent(), Text = string.format("%." .. Slider.Rounding .. "f", Slider.Value), ClearTextOnFocus = false,
            AnchorPoint = chip.AnchorPoint, Position = chip.Position, Size = UDim2.fromOffset(math.max(compact and trackRight - 10 or 64, chipWidth), 18), ZIndex = 12, -- clear of a compact track
        }, holder)
        New("Frame", {
            BackgroundColor3 = solidAccent(), AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1),
            Size = UDim2.fromOffset(math.max(28, chipWidth), 1), ZIndex = 12,
        }, box)
        chip.Visible = false
        box.FocusLost:Connect(function()
            local text = box.Text
            -- Half the world writes 1,5 for 1.5. Before three digits a comma parts the thousands, unless a zero leads.
            local whole, part = text:match("^(%D*%d+),(%d+)%D*$")
            if part and (#part ~= 3 or whole:match("^%D*0$")) then text = text:gsub(",", ".") end
            local number = not Slider.Disabled and (tonumber(text) or tonumber((text:gsub("[^%d%.%-]", ""))))
            box:Destroy()
            box, chip.Visible = nil, true
            if number then task.spawn(Slider.SetValue, Slider, number) end
        end)
        box:CaptureFocus()
        box.CursorPosition, box.SelectionStart = #box.Text + 1, 1
    end)

    local view = { Holder = holder, Label = label, Refit = refit }
    function view.range() -- the script gave it another one
        refit()
        layTicks()
        draw()
    end
    -- Shows the slider's value: at once when nobody is looking, else on its spring.
    function view.show(seen)
        showValue(format(Slider.Value))
        if hand then return end
        if seen then
            if level ~= percentOf(Slider.Value) then Animator.Wake(feel) end
        else
            level, speed = percentOf(Slider.Value), 0
            draw()
        end
    end
    function view.changed(seen)
        if seen then pixels:Wake(1.2) end
        if dragging then playSound("Tick", 0.9 + 0.25 * percentOf(Slider.Value)) end -- a fine grain per step, higher as it goes up
    end
    function view.disable(disabled)
        label.TextTransparency = disabled and 0.5 or 0
        chip.TextTransparency = disabled and 0.5 or 0
        fill:FindFirstChildOfClass("UIGradient").Color = lit()
        fill.BackgroundTransparency = disabled and 0.6 or 0
        pixels:Show(not disabled, true)
        draw()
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
        HideMax = info.HideMax,
    }, idx, info, Library.Options)
    local order = self:NextOrder()
    local view

    local function format(value)
        local own = info.FormatDisplayValue and info.FormatDisplayValue(Slider, value)
        if own ~= nil then return tostring(own) end
        local text = Slider.Rounding > 0 and string.format("%." .. Slider.Rounding .. "f", value) or tostring(math.floor(value + 0.5))
        text = Slider.Prefix .. text .. Slider.Suffix
        return if Slider.HideMax == false then text .. "/" .. Slider.Prefix .. Slider.Max .. Slider.Suffix else text
    end

    -- The nearest step inside the range. While a script moves its two ends one after the other, Min may be past Max.
    local function fit(value)
        local least, most, steps = Slider.Min, math.max(Slider.Min, Slider.Max), 10 ^ Slider.Rounding
        value = math.floor(math.clamp(value, least, most) * steps + 0.5) / steps
        if value > most then value = math.floor(most * steps) / steps elseif value < least then value = math.ceil(least * steps) / steps end
        return math.clamp(value, least, most)
    end

    function Slider:SetValue(value)
        value = tonumber(value)
        if not value or value ~= value then return end
        value = fit(value)
        local moved = value ~= Slider.Value
        Slider.Value = value
        local seen = view and host:Seen()
        if view then view.show(seen) end
        if moved then
            if view then view.changed(seen) end
            changed(Slider, value)
        end
    end

    function Slider:SetMin(min)
        Slider.Min = min
        if view then view.range() end
        Slider:SetValue(Slider.Value)
    end

    function Slider:SetMax(max)
        Slider.Max = max
        if view then view.range() end
        Slider:SetValue(Slider.Value)
    end

    function Slider:SetPrefix(prefix)
        Slider.Prefix = tostring(prefix or "")
        if view then
            view.show(false)
            view.Refit()
        end
    end

    function Slider:SetSuffix(suffix)
        Slider.Suffix = tostring(suffix or "")
        if view then
            view.show(false)
            view.Refit()
        end
    end

    function Slider:SetText(text)
        Slider.Text = text
        if view then
            view.Label.Text = text
            view.Refit()
        end
    end

    Slider.Value = fit(tonumber(info.Default) or Slider.Min)
    self:Mount(function()
        view = buildSlider(self, Slider, info, order, format)
        view.show(false)
        if Slider.Disabled then view.disable(true) end
        if not Slider.Visible then view.Holder.Visible = false end
        view.Holder.Parent, Slider.Holder = self.Frame, view.Holder
        function Slider._paint()
            view.disable(Slider.Disabled)
            view.show(false)
        end
    end, Slider)
    return Slider
end
end
