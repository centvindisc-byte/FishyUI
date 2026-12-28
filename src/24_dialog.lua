-------------------------------------------------------------------------------------------------------
-- Dialog: a question over the menu, with its answers as buttons. It runs out of the button that asks it, or out of
-- the middle of the menu, like every other popup. Only the answers close it, and a click beside it where it may.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, PAD, KEY = 292, 16, 32
BuildDialog = function(W)
    local Window = W.Window
    function W:Ask(info, anchor, Dialog)
        local wide = WIDTH - PAD * 2
        local panel = New("Frame", { Name = "Dialog", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        PopupMaterial(panel, 12, 40)
        local function words(name, text, size, font, color)
            return Themed(Text(panel, {
                Name = name, Text = text, FontFace = font, TextSize = size, RichText = name == "Description", TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
                AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(PAD, PAD), Size = UDim2.fromOffset(wide, 0), ZIndex = 3,
            }), { TextColor3 = color })
        end
        local title = words("Title", tostring(info.Title or "Are you sure?"), 15, nil, "TextPrimary")
        local text = tostring(info.Description or info.Text or "")
        local body = text ~= "" and words("Description", text, 13, FONT_MEDIUM, "TextSecondary")
        -- Puts the text under a title that is `head` high, and says how high the dialog is with it.
        local function place(head, tall)
            if body then
                local most = W.Holder.Size.Y.Offset - 16 - PAD * 2 - head - 8 - 16 - KEY
                if tall > most then -- the answers stay in sight
                    tall, body.AutomaticSize, body.TextTruncate, body.Size = most, Enum.AutomaticSize.None, Enum.TextTruncate.AtEnd, UDim2.fromOffset(wide, most)
                end
                body.Position = UDim2.fromOffset(PAD, PAD + head + 8)
                head += 8 + tall
            end
            return PAD + head + 16 + KEY + PAD
        end
        local height = place(textHeight(title.Text, 15, wide), textHeight(text, 13, wide))

        local spot = anchor
        if spot then
            W:PlacePopup(panel, spot, 8, height)
        else
            local size = W.Holder.Size
            panel.Position = UDim2.fromOffset(math.floor((size.X.Offset - WIDTH) / 2), math.floor(math.max(8, (size.Y.Offset - height) / 2)))
            spot = New("Frame", { Name = "Middle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, panel.Position.Y.Offset + height / 2), Size = UDim2.fromOffset(80, 2) }, W.Holder)
        end

        Dialog = Dialog or {}
        local answers = info.Buttons or { { Text = "Cancel" }, { Text = "OK", Func = info.Func, Primary = true } }
        for i, answer in ipairs(answers) do
            if typeof(answer) == "string" then answer = { Text = answer } end
            -- The buttons of the menu; the main answer is lit like a switch that is on.
            local look, main = { Risky = answer.Risky }, answer.Primary and not answer.Risky
            local function clear() return main and 0 or Looks.Button.Clear(look) end
            local rim = main and 0.6 or Looks.Button.Rim(look)
            local from, to = math.floor((i - 1) * (wide + 8) / #answers), math.floor(i * (wide + 8) / #answers) - 8
            local button = Themed(New("TextButton", {
                Name = "Answer", 
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, PAD + from, 1, -PAD), Size = UDim2.fromOffset(to - from, KEY), ZIndex = 3,
            }, panel), { BackgroundColor3 = function() return main and Color3.new(1, 1, 1) or Looks.Button.Color(look) end, BackgroundTransparency = clear })
            Shape.Corner(button, 9, "ButtonCorner", 9)
            Themed(New("UIGradient", {}, button), main and { Color = accentSequence } or paintBinding("Buttons", 90))
            local edge = Themed(Shape.Border(button, rim), { Color = answer.Risky and "Danger" or main and "Accent" or "Rim" })
            Themed(Text(button, {
                Text = tostring(answer.Text or answer[1] or "OK"), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 1, 0), ZIndex = 4,
            }), { TextColor3 = function() return main and onAccent() or Looks.Button.Text(look) end })
            button.MouseEnter:Connect(function()
                Tween(button, Motion.Hover, { BackgroundTransparency = math.max(0, clear() - 0.1) })
                Tween(edge, Motion.Hover, { Transparency = 0.15 })
                playSound("Hover")
            end)
            button.MouseLeave:Connect(function()
                Tween(button, Motion.Leave, { BackgroundTransparency = clear() })
                Tween(edge, Motion.Leave, { Transparency = rim })
            end)
            button.MouseButton1Click:Connect(function()
                playSound("Press")
                if info.AutoDismiss ~= false then Dialog:Dismiss() end
                Library:SafeCallback(answer.Func or answer.Callback, Dialog)
            end)
        end

        local pour = Motion.Pour(W, panel, spot, WIDTH, height, true)
        -- That height was measured with one of the engine's older fonts. Once drawn, the words say their own.
        local function fit()
            local scale = W.Scale.Scale
            pour.Fit(math.floor(place(title.AbsoluteSize.Y / scale, body and body.AbsoluteSize.Y / scale or 0) + 0.5))
        end
        for _, label in ipairs({ title, body or nil }) do label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit) end
        local shade = New("TextButton", { Name = "Shade", BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 0 }, pour.Shell)
        Corner(shade, Library.CornerRadius)
        Tween(shade, Motion.Enter, { BackgroundTransparency = 0.55 })
        shade.MouseButton1Click:Connect(function() if info.Dismissable ~= false then Dialog:Dismiss() end end)

        local open = true
        function Dialog._again() W:Ask(info, nil, Dialog) end
        function Dialog:Dismiss()
            if W.Unanswered == Dialog then W.Unanswered = nil end
            if open then
                open = false
                W:ClosePopup()
            end
        end
        playSound(info.Risky and "Warning" or "Ask")
        W:OpenPopup(pour.Shell, function()
            -- Put away with the menu, a question that has to be answered comes back with it.
            if open and W.MustAnswer then W.Unanswered = Dialog end
            open, W.MustAnswer = false, false
            if spot ~= anchor then task.delay(Motion.Move.Time, function() spot:Destroy() end) end
            Tween(shade, Motion.Exit, { BackgroundTransparency = 1 })
            pour.Close()
        end, info.Dismissable == false)
        W.MustAnswer = info.Dismissable == false
        return Dialog
    end

    -- A question of a script's own. The menu opens for it. Obsidian's comes with an idx, and names its answers.
    function Window:AddDialog(first, second)
        local info = typeof(first) == "table" and first or second or {}
        if info.FooterButtons then
            local answers = {}
            for idx, button in pairs(info.FooterButtons) do
                table.insert(answers, { Text = button.Title or idx, Order = button.Order or 0, Risky = button.Variant == "Destructive", Primary = (button.Variant or "Primary") == "Primary", Func = button.Callback })
            end
            table.sort(answers, function(a, b) return if a.Order == b.Order then tostring(a.Text) < tostring(b.Text) else a.Order < b.Order end)
            info = merge(info, { Buttons = answers, Dismissable = info.OutsideClickDismiss })
        end
        if not Library.Toggled then Library:Toggle(true) end
        return W:Ask(info)
    end
end
end
