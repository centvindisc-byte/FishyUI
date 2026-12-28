-------------------------------------------------------------------------------------------------------
-- Dialog: a question over the menu, with its answers as buttons. It runs out of the button that asks it, or out of
-- the middle of the menu, like every other popup. Only the answers close it, and a click beside it where it may.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, PAD, KEY = 292, 16, 32
local WIDE = WIDTH - PAD * 2

-- An answer to press: a button of the menu, and the main one is lit like a switch that is on. `look`: Risky, Main,
-- Bare (only its words, until it is pointed at) and Off (it can't be clicked now).
function Looks.Answer(parent, text, look)
    local main = look.Main
    local function clear() return if main then 0 elseif look.Bare then 1 else Looks.Button.Clear(look) end
    local rim = if main then 0.6 elseif look.Bare then 1 else Looks.Button.Rim(look)
    local button = Themed(New("TextButton", { Name = "Answer", ZIndex = 3 }, parent), {
        BackgroundColor3 = function() return main and Color3.new(1, 1, 1) or Looks.Button.Color(look) end, BackgroundTransparency = clear,
    })
    Shape.Corner(button, 9, "ButtonCorner", 9)
    Themed(New("UIGradient", {}, button), main and { Color = accentSequence } or paintBinding("Buttons", 90))
    local edge = Themed(Shape.Border(button, rim), { Color = look.Risky and "Danger" or main and "Accent" or "Rim" })
    local label = Themed(Text(button, {
        Text = tostring(text), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 1, 0), ZIndex = 4,
    }), { TextColor3 = function() return main and onAccent() or Looks.Button.Text(look) end, TextTransparency = function() return look.Off and 0.55 or 0 end })
    button.MouseEnter:Connect(function()
        if look.Off then return end
        Tween(button, Motion.Hover, { BackgroundTransparency = math.max(0, clear() - 0.1) })
        Tween(edge, Motion.Hover, { Transparency = 0.15 })
        playSound("Hover")
    end)
    button.MouseLeave:Connect(function()
        Tween(button, Motion.Leave, { BackgroundTransparency = clear() })
        Tween(edge, Motion.Leave, { Transparency = rim })
    end)
    return button, label
end
-- What Obsidian calls the kinds of answers.
function Looks.Variant(name)
    return { Risky = name == "Destructive", Main = (name or "Primary") == "Primary", Bare = name == "Ghost" }
end

function Build.Dialog(W)
    local Window = W.Window
    local away = {} -- put away without an answer, the last one asked last
    function W.AskAgain()
        local asked = Library.Toggled and not W.MustAnswer and table.remove(away)
        if asked then asked._again() end
    end
    -- `anchor`: what asks, or nil for the middle of the menu. `idx`: the name a script gave the question.
    -- `Dialog`: asked again, with the answers it had, `given`.
    function W:Ask(info, anchor, idx, Dialog, given)
        info = table.clone(info)
        local old = idx and Library.Dialogues[idx]
        if old and old ~= Dialog then old:Dismiss() end
        local answers, open, pour = {}, true, nil
        local level = self.Level -- asked in a popup, it lies on that
        local panel = New("Frame", { Name = "Dialog", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        local inner = panel -- what its parts lie on
        PopupMaterial(panel, 12, 40)
        local function titleColor() return info.TitleColor or Glass.TextPrimary end
        local icon = info.Icon and Symbol(panel, info.Icon, nil, 18, 3)
        local x = icon and 26 or 0
        if icon then
            icon.Position = UDim2.fromOffset(PAD + 9, PAD + 10)
            Themed(icon, { ImageColor3 = titleColor })
        end
        local function words(name, text, size, font, color)
            return Themed(Text(panel, {
                Name = name, Text = tostring(text), FontFace = font, TextSize = size, RichText = name == "Description", TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
                AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 3,
            }), { TextColor3 = color })
        end
        local title = words("Title", info.Title or "Are you sure?", 15, nil, titleColor)
        title.Position, title.Size = UDim2.fromOffset(PAD + x, PAD), UDim2.fromOffset(WIDE - x, 0)
        local body = words("Description", info.Description or info.Text or "", 13, FONT_MEDIUM, function() return info.DescriptionColor or Glass.TextSecondary end)
        body.Size = UDim2.fromOffset(WIDE, 0)

        -- Puts the text under a title that is `head` high, and says how high the dialog is with it.
        local function place(head, tall)
            local foot = #answers > 0 and 16 + KEY or 0
            body.Visible = body.Text ~= ""
            if body.Visible then
                local most = W.Holder.Size.Y.Offset - 16 - PAD * 2 - head - 8 - foot
                if tall > most then -- the answers stay in sight
                    tall, body.AutomaticSize, body.TextTruncate, body.Size = most, Enum.AutomaticSize.None, Enum.TextTruncate.AtEnd, UDim2.fromOffset(WIDE, most)
                end
                body.Position = UDim2.fromOffset(PAD, PAD + head + 8)
                head += 8 + tall
            end
            return PAD + head + foot + PAD
        end
        local function middle(height) return math.floor(math.max(8, (W.Holder.Size.Y.Offset - height) / 2)) end
        -- Its height is first measured with one of the engine's older fonts. Once drawn, the words say their own.
        local function fit()
            if not pour or not open then return end
            local scale = W.Scale.Scale
            local height = math.floor(place(title.AbsoluteSize.Y / scale, body.AbsoluteSize.Y / scale) + 0.5)
            pour.Fit(height, not anchor and middle(height) or nil)
        end
        local function arrange()
            table.sort(answers, function(a, b) return if a.Order == b.Order then tostring(a.Key) < tostring(b.Key) else a.Order < b.Order end)
            for i, answer in ipairs(answers) do
                local from, to = math.floor((i - 1) * (WIDE + 8) / #answers), math.floor(i * (WIDE + 8) / #answers) - 8
                answer.Button.AnchorPoint, answer.Button.Position, answer.Button.Size = Vector2.new(0, 1), UDim2.new(0, PAD + from, 1, -PAD), UDim2.fromOffset(to - from, KEY)
            end
            fit()
        end

        Dialog = Dialog or {}
        local function with(key, change) -- one of the answers
            for _, answer in ipairs(answers) do
                if answer.Key == key then return change(answer) end
            end
        end
        function Dialog._again() W:Ask(info, nil, idx, Dialog, answers) end
        function Dialog:Dismiss()
            drop(away, Dialog)
            Dialog.Destroyed = true
            if idx and Library.Dialogues[idx] == Dialog then Library.Dialogues[idx] = nil end
            if open then
                open = false
                W:ClosePopup(level)
                W.AskAgain()
            end
        end
        function Dialog:SetTitle(text)
            info.Title = text
            title.Text = tostring(text)
        end
        function Dialog:SetDescription(text)
            info.Description = text or ""
            body.Text, body.AutomaticSize, body.TextTruncate, body.Size = tostring(text or ""), Enum.AutomaticSize.Y, Enum.TextTruncate.None, UDim2.fromOffset(WIDE, 0)
            fit()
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
                answer.Look.Off = value
                Tween(answer.Label, Motion.Hover, { TextTransparency = value and 0.55 or 0 })
            end)
        end
        function Dialog:SetButtonOrder(key, order)
            with(key, function(answer)
                answer.Order = order
                arrange()
            end)
        end
        local function add(key, order, text, look, run, wait)
            Dialog:RemoveFooterButton(key)
            local button, label = Looks.Answer(inner, text, look)
            table.insert(answers, { Key = key, Order = order, Button = button, Label = label, Text = text, Look = look, Run = run })
            button.MouseButton1Click:Connect(function()
                if look.Off then return end
                playSound("Press")
                if info.AutoDismiss ~= false then Dialog:Dismiss() end
                Library:SafeCallback(run, Dialog)
            end)
            if wait and wait > 0 then -- it can only be clicked after that many seconds
                Dialog:SetButtonDisabled(key, true)
                task.delay(wait, function() if not Dialog.Destroyed then Dialog:SetButtonDisabled(key, false) end end)
            end
            arrange()
        end
        function Dialog:AddFooterButton(key, given)
            add(key, given.Order or 0, given.Title or key, Looks.Variant(given.Variant), given.Callback, given.WaitTime)
        end

        if given then
            for _, answer in ipairs(given) do add(answer.Key, answer.Order, answer.Text, answer.Look, answer.Run) end
        elseif info.FooterButtons then
            for key, given in pairs(info.FooterButtons) do Dialog:AddFooterButton(given.Id or key, given) end
        else
            for i, answer in ipairs(info.Buttons or idx and not info.Func and {} or { "Cancel", { Text = "OK", Func = info.Func, Primary = true } }) do
                if typeof(answer) == "string" then answer = { Text = answer } end
                add(i, i, answer.Text or answer[1] or "OK", { Risky = answer.Risky, Main = answer.Primary and not answer.Risky }, answer.Func or answer.Callback)
            end
        end

        local height = place(textHeight(title.Text, 15, WIDE - x), textHeight(body.Text, 13, WIDE))
        local spot = anchor
        if spot then
            W:PlacePopup(panel, spot, 8, height)
        else
            panel.Position = UDim2.fromOffset(math.floor((W.Holder.Size.X.Offset - WIDTH) / 2), middle(height))
            spot = New("Frame", { Name = "Middle", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, panel.Position.Y.Offset + height / 2), Size = UDim2.fromOffset(80, 2) }, W.Holder)
        end
        pour = Motion.Pour(W, panel, spot, WIDTH, height, true)
        inner = panel.Inner
        for _, label in ipairs({ title, body }) do label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit) end
        local shade = New("TextButton", { Name = "Shade", BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 0 }, pour.Shell)
        Corner(shade, Library.CornerRadius)
        Tween(shade, Motion.Enter, { BackgroundTransparency = 0.55 })
        local stays = info.Dismissable == false or info.OutsideClickDismiss == false
        shade.MouseButton1Click:Connect(function() if not stays then Dialog:Dismiss() end end)

        playSound(info.Risky and "Warning" or "Ask")
        W:OpenPopup(pour.Shell, function()
            -- Put away with the menu, a question that has to be answered comes back with it.
            local unanswered = open
            open, W.MustAnswer, Library.ActiveDialog = false, false, nil
            if unanswered then
                if stays then table.insert(away, Dialog) else Dialog:Dismiss() end
            end
            if spot ~= anchor then task.delay(Motion.Move.Time, function() spot:Destroy() end) end
            Tween(shade, Motion.Exit, { BackgroundTransparency = 1 })
            pour.Close()
        end, stays, level)
        W.MustAnswer, Library.ActiveDialog = stays, Dialog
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
