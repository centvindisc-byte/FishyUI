-------------------------------------------------------------------------------------------------------
-- Input: an etched glass field. Focusing it lights its rim in the accent; a numeric field that's handed a
-- letter shakes it off. A locked one sinks back into its card.
-------------------------------------------------------------------------------------------------------
do
function Container:AddInput(idx, info)
    info = info or {}
    local Input = self:Control({
        Type = "Input",
        Value = tostring(info.Default or ""),
        Numeric = info.Numeric == true,
        Finished = info.Finished == true or info.VerifyValue ~= nil, -- a text half typed can't be judged
        MaxLength = info.MaxLength,
        Text = info.Text,
        Placeholder = info.Placeholder or "",
        ClearTextOnFocus = info.ClearTextOnFocus == true,
        ClearTextOnBlur = info.ClearTextOnBlur == true,
        AllowEmpty = info.AllowEmpty ~= false,
        EmptyReset = info.EmptyReset or "---",
        VerifyValue = info.VerifyValue,
    }, idx, info, Library.Options)
    local order, titled = self:NextOrder(), info.Text ~= nil

    local function short(text) -- MaxLength counts letters, which can be several bytes each
        local over = Input.MaxLength and utf8.offset(text, Input.MaxLength + 1)
        return over and text:sub(1, over - 1) or text
    end
    -- What stands in for a text that is refused.
    local function judged(text)
        local reset = Input.EmptyReset
        if not Input.AllowEmpty and not text:find("%S") or Input.VerifyValue and text ~= reset and Input.VerifyValue(text) ~= true then return reset end
        return text
    end
    Input.Value = short(Input.Value)
    if Input.VerifyValue then Input.Value = judged(Input.Value) end
    local text0 = Input.Value -- what the box holds; the same as Value except while something is being typed

    local holder, label, counter, field, box, refit -- the view, once it is built
    local sanitizing = false
    local lock -- paints it locked or not

    local function updateCounter()
        if counter then counter.Text = string.format("%d/%d", utf8.len(box.Text) or #box.Text, Input.MaxLength) end
    end

    local function commit(text)
        Input.Value = text
        changed(Input, text)
    end

    self:Mount(function()
        holder = New("Frame", {
            Name = "Input",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, titled and L.RowHeight + 22 or L.RowHeight),
            LayoutOrder = order,
            Visible = Input.Visible,
        })
        if titled then
            label = Themed(Text(holder, {
                Text = Input.Text,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                Size = UDim2.new(1, 0, 0, 18),
            }), { TextColor3 = "TextSecondary" })
        end

        field = New("Frame", {
            Name = "Field",
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, L.RowHeight),
            ClipsDescendants = true,
            ZIndex = 2,
        }, holder)
        local fieldStroke = FieldMaterial(field, 9)
        box = Themed(New("TextBox", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -24, 1, 0),
            Text = text0,
            PlaceholderText = Input.Placeholder,
            TextSize = 13,
            FontFace = FONT_MEDIUM,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ClearTextOnFocus = Input.ClearTextOnFocus,
            ZIndex = 3,
        }, field), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
        sized(box)
        if Input.MaxLength then
            counter = Themed(Text(field, {
                TextSize = 11,
                FontFace = FONT_MEDIUM,
                TextXAlignment = Enum.TextXAlignment.Right,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -12, 0, 0),
                ZIndex = 3,
            }), { TextColor3 = "TextMuted" })
        end
        local sink = LockField(field, fieldStroke, Input, box, label)
        function lock()
            box.TextEditable = not Input.Disabled
            sink()
        end
        Input._paint, Input._field, Input._words, Input._inset, Input._taken = lock, field, box, counter and 16 or 5, 12

        local wobble -- what a letter in a numeric field runs into; more of them only push it on
        local function shake()
            wobble = wobble or Spring(Feel.Quick, 0.35, 0, function(value)
                field.Position = UDim2.new(field.AnchorPoint.X, math.floor(value + 0.5), 1, 0)
            end, 0.4)
            wobble.velocity = -200
            Animator.Wake(wobble)
        end

        box:GetPropertyChangedSignal("Text"):Connect(function()
            if sanitizing then return end
            local text = box.Text
            local clean = text
            if Input.Numeric then
                clean = clean:gsub("[^%d%.%-]", "")
            end
            clean = short(clean)
            if clean ~= text then
                sanitizing = true
                box.Text = clean
                sanitizing = false
                if Input.Numeric then shake() end
            end
            updateCounter()
            if not Input.Finished and clean ~= Input.Value then
                if judged(clean) == clean then task.spawn(commit, clean) else task.spawn(Input.SetValue, Input, clean) end
            end
        end)

        box.Focused:Connect(function()
            Tween(fieldStroke, Motion.Hover, { Transparency = 0.1, Color = Glass.Accent })
        end)
        box.FocusLost:Connect(function(enterPressed)
            Tween(fieldStroke, Motion.Leave, { Transparency = 0.78, Color = trackRim() })
            if not Input.Finished or box.Text == Input.Value then return end
            if enterPressed then task.spawn(Input.SetValue, Input, box.Text) elseif Input.ClearTextOnBlur then box.Text = Input.Value end
        end)
        bindTooltip(field, function() return Input:_says() end, self.W)
        updateCounter()
        if Input.Disabled then lock() end
        local count = 0 -- the room the count of letters takes
        local fit = titled and FieldRow(self, holder, label, field, function()
            local longest = Input.MaxLength and textWidth(("n"):rep(math.min(Input.MaxLength, 60)), 13, Enum.Font.GothamMedium) or 0
            return math.max(110, longest + count + 28, textWidth(Input.Placeholder, 13, Enum.Font.GothamMedium) + count + 28)
        end)
        function refit()
            if counter then
                local wide = textWidth(("0"):rep(#tostring(Input.MaxLength) * 2) .. "/", 11, Enum.Font.GothamMedium) + 8
                Input._inset, Input._taken, count = Input._inset + wide - count, Input._taken + wide - count, wide
                counter.Size = UDim2.new(0, count, 1, 0)
                if Input._line then Input._line.Position = UDim2.new(1, -Input._inset, 0.5, 0) end
                Input:_fit()
            end
            if fit then fit() end
        end
        Shape.Bind(holder, refit) -- another text size needs another width
        holder.Parent, Input.Holder = self.Frame, holder
    end, Input)

    function Input:SetValue(text)
        text = judged(short(tostring(text or "")))
        text0 = text
        if box then
            sanitizing = true
            box.Text = text
            sanitizing = false
            updateCounter()
        end
        commit(text)
    end

    function Input:SetText(text)
        Input.Text = text
        if label then label.Text = text end
        if refit then refit() end
    end

    return Input
end
end
