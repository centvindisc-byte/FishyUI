-------------------------------------------------------------------------------------------------------
-- Dialog: a question over the menu, with its answers as buttons. It runs out of the button that asks it, or out of
-- the middle of the menu, like every other popup. Only the answers close it, and a click beside it where it may.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, PAD = 292, 16
BuildDialog = function(W)
    local Window = W.Window
    function W:Ask(info, anchor)
        local text = tostring(info.Description or info.Text or "")
        local bounds = TextService:GetTextSize(text, 13 * textScale(), Enum.Font.GothamMedium, Vector2.new((WIDTH - PAD * 2) / Fonts.Room / 1.05, 2000))
        local textHeight = text ~= "" and math.ceil(bounds.Y * 1.04) + 4 or 0
        local height = PAD + 20 + (textHeight > 0 and textHeight + 6 or 0) + 16 + 32 + PAD

        local panel = New("Frame", { Name = "Dialog", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        PopupMaterial(panel, 14, 40)
        Themed(Text(panel, { Name = "Title", Text = tostring(info.Title or "Are you sure?"), TextSize = 15, Position = UDim2.fromOffset(PAD, PAD), Size = UDim2.fromOffset(WIDTH - PAD * 2, 20), ZIndex = 3 }), { TextColor3 = "TextPrimary" })
        Themed(Text(panel, {
            Name = "Description", Text = text, FontFace = FONT_MEDIUM, TextSize = 13, RichText = true, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
            Position = UDim2.fromOffset(PAD, PAD + 26), Size = UDim2.fromOffset(WIDTH - PAD * 2, textHeight), ZIndex = 3,
        }), { TextColor3 = "TextSecondary" })

        local spot = anchor
        if spot then
            W:PlacePopup(panel, spot, 8, height)
        else
            local size = W.Holder.Size
            panel.Position = UDim2.fromOffset(math.floor((size.X.Offset - WIDTH) / 2), math.floor(math.max(8, (size.Y.Offset - height) / 2)))
            spot = New("Frame", { Name = "Middle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, panel.Position.Y.Offset + height / 2), Size = UDim2.fromOffset(80, 2) }, W.Holder)
        end

        local Dialog = {}
        local answers = info.Buttons or { { Text = "Cancel" }, { Text = "OK", Func = info.Func, Primary = true } }
        local wide = (WIDTH - PAD * 2 - 8 * (#answers - 1)) / math.max(1, #answers)
        for i, answer in ipairs(answers) do
            if typeof(answer) == "string" then answer = { Text = answer } end
            local fill = answer.Risky and "Danger" or answer.Primary and "Accent" or "LensTint"
            local clear = (answer.Risky or answer.Primary) and 0.1 or 0.84
            local button = Themed(New("TextButton", {
                Name = "Answer", Text = tostring(answer.Text or answer[1] or "OK"), AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = clear, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
                Position = UDim2.fromOffset(PAD + (i - 1) * (wide + 8), height - PAD - 32), Size = UDim2.fromOffset(wide, 32), ZIndex = 3,
            }, panel), {
                BackgroundColor3 = fill, FontFace = FONT_BOUND.Bold.FontFace,
                TextColor3 = function() return if fill == "Accent" then onAccent() elseif fill == "Danger" then (Looks.Luminance(Glass.Danger) > 0.45 and Glass.Ink or Color3.new(1, 1, 1)) else Glass.TextPrimary end,
            })
            Corner(button, 9)
            sized(button)
            button.MouseEnter:Connect(function() Tween(button, Motion.Hover, { BackgroundTransparency = clear - 0.08 }) end)
            button.MouseLeave:Connect(function() Tween(button, Motion.Leave, { BackgroundTransparency = clear }) end)
            button.MouseButton1Click:Connect(function()
                playSound("Press")
                if info.AutoDismiss ~= false then Dialog:Dismiss() end
                Library:SafeCallback(answer.Func or answer.Callback, Dialog)
            end)
        end

        local pour = Motion.Pour(W, panel, spot, WIDTH, height, true)
        local shade = New("TextButton", { Name = "Shade", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0 }, pour.Shell)
        Corner(shade, Library.CornerRadius)
        Tween(shade, Motion.Enter, { BackgroundTransparency = 0.55 })
        shade.MouseButton1Click:Connect(function() if info.Dismissable ~= false then Dialog:Dismiss() end end)

        local open = true
        function Dialog:Dismiss() if open then W:ClosePopup() end end
        playSound(info.Risky and "Warning" or "Ask")
        W:OpenPopup(pour.Shell, function()
            open = false
            if spot ~= anchor then task.delay(Motion.Move.Time, function() spot:Destroy() end) end
            Tween(shade, Motion.Exit, { BackgroundTransparency = 1 })
            pour.Close()
        end, info.Dismissable == false)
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
