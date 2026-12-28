-------------------------------------------------------------------------------------------------------
-- Dialog: a question over the menu, with its answers as buttons. It runs out of the button that asks it, or out of
-- the middle of the menu, like every other popup. Only the answers close it, and a click beside it where it may.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, PAD = 292, 16
local INNER = WIDTH - PAD * 2

-- An answer to press, filled with the color of a token. `bare`: only its words, until it is pointed at.
-- `state.Off`: it can't be clicked now.
function Looks.Answer(parent, text, fill, bare, state)
    local clear = bare and 1 or fill == "LensTint" and 0.84 or 0.1
    local button = Themed(New("TextButton", {
        Name = "Answer", Text = tostring(text), AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = clear, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
    }, parent), {
        BackgroundColor3 = fill, FontFace = FONT_BOUND.Bold.FontFace,
        TextColor3 = function() return if fill == "Accent" then onAccent() elseif fill == "Danger" then (Looks.Luminance(Glass.Danger) > 0.45 and Glass.Ink or Color3.new(1, 1, 1)) else Glass.TextPrimary end,
    })
    Corner(button, 9)
    sized(button)
    button.MouseEnter:Connect(function() Tween(button, Motion.Hover, { BackgroundTransparency = clear - (state and state.Off and 0 or 0.08) }) end)
    button.MouseLeave:Connect(function() Tween(button, Motion.Leave, { BackgroundTransparency = clear }) end)
    return button
end

BuildDialog = function(W)
    local Window = W.Window
    -- `anchor`: what asks, or nil for the middle of the menu. `idx`: the name a script gave the question.
    function W:Ask(info, anchor, idx)
        local answers, open, height, pour = {}, true, 0, nil
        local level = self.Level -- asked in a popup, it lies on that
        local panel = New("Frame", { Name = "Dialog", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        PopupMaterial(panel, 14, 40)
        local function titleColor() return info.TitleColor or Glass.TextPrimary end
        local icon = info.Icon and Symbol(panel, info.Icon, nil, 18, 3)
        local x = icon and 26 or 0
        if icon then
            icon.Position = UDim2.fromOffset(PAD + 9, PAD + 10)
            Themed(icon, { ImageColor3 = titleColor })
        end
        local title = Themed(Text(panel, { Name = "Title", Text = tostring(info.Title or "Are you sure?"), TextSize = 15, Position = UDim2.fromOffset(PAD + x, PAD), Size = UDim2.fromOffset(INNER - x, 20), ZIndex = 3 }), { TextColor3 = titleColor })
        local words = Themed(Text(panel, {
            Name = "Description", Text = tostring(info.Description or info.Text or ""), FontFace = FONT_MEDIUM, TextSize = 13, RichText = true, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
            TextYAlignment = Enum.TextYAlignment.Top, Position = UDim2.fromOffset(PAD, PAD + 26), ZIndex = 3,
        }), { TextColor3 = function() return info.DescriptionColor or Glass.TextSecondary end })

        -- Puts everything in its place, and gives the open question the height that takes.
        local function arrange()
            local tall = 0
            if words.Text ~= "" then
                tall = math.ceil(TextService:GetTextSize(words.Text, 13 * textScale(), Enum.Font.GothamMedium, Vector2.new(INNER / Fonts.Room / 1.05, 2000)).Y * 1.04) + 4
            end
            words.Size = UDim2.fromOffset(INNER, tall)
            table.sort(answers, function(a, b) return a.Order < b.Order end)
            local wide, y = (INNER - 8 * (#answers - 1)) / math.max(1, #answers), PAD + 20 + (tall > 0 and tall + 6 or 0)
            for i, answer in ipairs(answers) do
                answer.Button.Position, answer.Button.Size = UDim2.fromOffset(PAD + (i - 1) * (wide + 8), y + 16), UDim2.fromOffset(wide, 32)
            end
            height = y + (#answers > 0 and 48 or 0) + PAD
            if pour then pour.Fit(height, math.floor(math.max(8, (W.Holder.Size.Y.Offset - height) / 2))) end
        end

        local Dialog = {}
        local function with(key, change) -- one of the answers
            for _, answer in ipairs(answers) do
                if answer.Key == key then return change(answer) end
            end
        end
        function Dialog:Dismiss() if open then W:ClosePopup(level) end end
        function Dialog:SetTitle(text) title.Text = text end
        function Dialog:SetDescription(text)
            words.Text = text
            arrange()
        end
        function Dialog:RemoveFooterButton(key)
            with(key, function(answer)
                answer.Button:Destroy()
                drop(answers, answer)
                arrange()
            end)
        end
        function Dialog:SetButtonDisabled(key, value)
            with(key, function(answer)
                answer.Off = value
                Tween(answer.Button, Motion.Hover, { TextTransparency = value and 0.55 or 0 })
            end)
        end
        function Dialog:SetButtonOrder(key, order)
            with(key, function(answer)
                answer.Order = order
                arrange()
            end)
        end
        function Dialog:AddFooterButton(key, given)
            Dialog:RemoveFooterButton(key)
            local variant, wait = given.Variant, given.WaitTime or 0
            local fill = if variant == "Destructive" then "Danger" elseif variant == "Ghost" or variant == "Secondary" then "LensTint" else "Accent"
            local answer = { Key = key, Order = given.Order or 0 }
            local button = Looks.Answer(pour and panel.Inner or panel, given.Title or key, fill, variant == "Ghost", answer)
            answer.Button = button
            table.insert(answers, answer)
            button.MouseButton1Click:Connect(function()
                if answer.Off then return end
                playSound("Press")
                Library:SafeCallback(given.Callback, Dialog)
                if info.AutoDismiss ~= false then Dialog:Dismiss() end
            end)
            if wait > 0 then -- it can only be clicked after that many seconds
                Dialog:SetButtonDisabled(key, true)
                task.delay(wait, function() if open then Dialog:SetButtonDisabled(key, false) end end)
            end
            arrange()
        end

        if info.FooterButtons then
            for key, given in pairs(info.FooterButtons) do Dialog:AddFooterButton(given.Id or key, given) end
        else
            for i, answer in ipairs(info.Buttons or idx and not info.Func and {} or { "Cancel", { Text = "OK", Func = info.Func, Primary = true } }) do
                if typeof(answer) == "string" then answer = { Text = answer } end
                Dialog:AddFooterButton(i, {
                    Title = answer.Text or answer[1] or "OK", Variant = answer.Risky and "Destructive" or answer.Primary and "Primary" or "Secondary", Order = i,
                    Callback = function() -- gone before the script hears of it
                        Dialog:Dismiss()
                        Library:SafeCallback(answer.Func or answer.Callback)
                    end,
                })
            end
        end
        arrange()

        local spot = anchor
        if spot then
            W:PlacePopup(panel, spot, 8, height)
        else
            local size = W.Holder.Size
            panel.Position = UDim2.fromOffset(math.floor((size.X.Offset - WIDTH) / 2), math.floor(math.max(8, (size.Y.Offset - height) / 2)))
            spot = New("Frame", { Name = "Middle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, panel.Position.Y.Offset + height / 2), Size = UDim2.fromOffset(80, 2) }, W.Holder)
        end

        pour = Motion.Pour(W, panel, spot, WIDTH, height, true)
        local shade = New("TextButton", { Name = "Shade", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 0 }, pour.Shell)
        Corner(shade, Library.CornerRadius)
        Tween(shade, Motion.Enter, { BackgroundTransparency = 0.55 })
        local stays = info.Dismissable == false or info.OutsideClickDismiss == false
        shade.MouseButton1Click:Connect(function() if not stays then Dialog:Dismiss() end end)

        playSound("Open")
        W:OpenPopup(pour.Shell, function()
            open, Dialog.Destroyed = false, true
            Library.ActiveDialog = nil
            if idx then Library.Dialogues[idx] = nil end
            if spot ~= anchor then task.delay(Motion.Move.Time, function() spot:Destroy() end) end
            Tween(shade, Motion.Exit, { BackgroundTransparency = 1 })
            pour.Close()
        end, stays, level)
        Library.ActiveDialog = Dialog
        if idx then Library.Dialogues[idx] = Dialog end
        return Dialog
    end

    -- A question of a script's own, as (info) or (idx, info). The menu opens for it.
    function Window:AddDialog(first, second)
        if not Library.Toggled then Library:Toggle(true) end
        if typeof(first) == "table" then return W:Ask(first) end
        return W:Ask(second or {}, nil, first)
    end
end
end
