-------------------------------------------------------------------------------------------------------
-- Input: an etched glass field. Focusing it lights its rim in the accent; a numeric field that's handed a
-- letter shakes it off. A locked one sinks back into its card.
-------------------------------------------------------------------------------------------------------
do
function Container:AddInput(idx, info)
    info = info or {}
    local W = self.W
    local Input = self:Control({
        Type = "Input",
        Value = tostring(info.Default or ""),
        Numeric = info.Numeric == true,
        Finished = info.Finished == true,
        MaxLength = info.MaxLength,
        Text = info.Text,
        Disabled = info.Disabled == true,
        Tooltip = info.Tooltip,
        Callback = info.Callback,
        Changed = nil,
    })
    local order, visible, titled = self:NextOrder(), info.Visible ~= false, info.Text ~= nil or info.MaxLength ~= nil -- the count has the line above too
    Input.Visible = visible
    local function short(text) -- MaxLength counts letters, which can be several bytes each
        local over = Input.MaxLength and utf8.offset(text, Input.MaxLength + 1)
        return over and text:sub(1, over - 1) or text
    end
    Input.Value = short(Input.Value)
    local text0 = Input.Value -- what the box holds; the same as Value except while something is being typed

    local holder, label, counter, field, box, refit -- the view, once it is built
    local sanitizing = false
    local lock -- paints it locked or not

    local function updateCounter()
        if counter then counter.Text = string.format("%d/%d", utf8.len(box.Text) or #box.Text, Input.MaxLength) end
    end

    local function commit(text)
        Input.Value = text
        Library:SafeCallback(Input.Callback, text)
        Library:SafeCallback(Input.Changed, text)
        Library:UpdateDependencyBoxes()
    end

    self:Mount(function()
        holder = New("Frame", {
            Name = "Input",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, titled and L.RowHeight + 22 or L.RowHeight),
            LayoutOrder = order,
            Visible = visible,
        })
        if titled then
            label = Themed(Text(holder, {
                Text = Input.Text or "",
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
            PlaceholderText = info.Placeholder or "",
            TextSize = 13,
            FontFace = FONT_MEDIUM,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ClearTextOnFocus = info.ClearTextOnFocus == true,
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
        local sink = LockField(field, fieldStroke, Input, box)
        function lock()
            box.TextEditable = not Input.Disabled
            sink()
        end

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
            if not Input.Finished and clean ~= Input.Value then commit(clean) end
        end)

        box.Focused:Connect(function()
            Tween(fieldStroke, Motion.Hover, { Transparency = 0.1, Color = Glass.Accent })
        end)
        box.FocusLost:Connect(function(enterPressed)
            Tween(fieldStroke, Motion.Leave, { Transparency = 0.78, Color = trackRim() })
            if Input.Finished and enterPressed and box.Text ~= Input.Value then commit(box.Text) end
        end)
        bindTooltip(W, field, function()
            if Input.Disabled and info.DisabledTooltip then return info.DisabledTooltip end
            return Input.Tooltip
        end)
        updateCounter()
        if Input.Disabled then lock() end
        local count = 0 -- the room the count of letters takes
        local fit = titled and FieldRow(self, holder, label, field, function()
            local longest = Input.MaxLength and textWidth(("n"):rep(math.min(Input.MaxLength, 60)), 13, Enum.Font.GothamMedium) or 0
            return math.max(110, longest + count + 28, textWidth(info.Placeholder or "", 13, Enum.Font.GothamMedium) + count + 28)
        end)
        function refit()
            if counter then
                count = textWidth(("0"):rep(#tostring(Input.MaxLength) * 2) .. "/", 11, Enum.Font.GothamMedium) + 8
                counter.Size, box.Size = UDim2.new(0, count, 1, 0), UDim2.new(1, -24 - count, 1, 0)
            end
            if fit then fit() end
        end
        Shape.Bind(holder, refit) -- another text size needs another width
        holder.Parent, Input.Holder = self.Frame, holder
    end)

    function Input:SetValue(text)
        text = short(tostring(text or ""))
        text0 = text
        if box then
            sanitizing = true
            box.Text = text
            sanitizing = false
            updateCounter()
        end
        commit(text)
    end

    function Input:OnChanged(callback)
        Input.Changed = callback
    end

    function Input:SetText(text)
        Input.Text = text
        if label then label.Text = text end
        if refit then refit() end
    end

    function Input:SetDisabled(disabled)
        Input.Disabled = disabled
        if box then lock() end
    end

    function Input:SetVisible(value)
        visible, Input.Visible = value, value
        if holder then holder.Visible = value end
    end

    if idx then Library.Options[idx] = Input end
    return Input
end
end
