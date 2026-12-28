-------------------------------------------------------------------------------------------------------
-- Dropdown: an etched field that pours open into a glass drawer. A liquid lens follows the pointer from
-- item to item; single picks carry a bead of light, multi picks draw a check mark. Long lists get a
-- search field.
-------------------------------------------------------------------------------------------------------
local DROPDOWN_ITEM_HEIGHT = 28
local DROPDOWN_MAX_VISIBLE = 7
local DROPDOWN_SEARCH_AFTER = 8

function Container:AddDropdown(idx, info)
    info = info or {}
    local W = self.W
    local Dropdown = self:Control({
        Type = "Dropdown",
        Values = info.Values or {},
        Multi = info.Multi == true,
        AllowNull = info.AllowNull == true,
        SpecialType = info.SpecialType,
        Text = info.Text,
        Disabled = info.Disabled == true,
        Tooltip = info.Tooltip,
        Callback = info.Callback,
        Changed = nil,
    })
    local order, visible, titled = self:NextOrder(), info.Visible ~= false, info.Text ~= nil
    Dropdown.Value = Dropdown.Multi and {} or nil

    -- Values may be an array, or a dictionary (key -> display text). Special types list live players/teams.
    local function entries()
        local list = {}
        if Dropdown.SpecialType == "Player" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer or info.ExcludeLocalPlayer == false then
                    table.insert(list, { Key = player.Name, Label = player.DisplayName })
                end
            end
        elseif Dropdown.SpecialType == "Team" then
            for _, team in ipairs(service("Teams"):GetTeams()) do
                table.insert(list, { Key = team.Name, Label = team.Name })
            end
        elseif #Dropdown.Values > 0 then
            for _, value in ipairs(Dropdown.Values) do
                table.insert(list, { Key = value, Label = tostring(value) })
            end
        else
            local keys = {}
            for key in pairs(Dropdown.Values) do table.insert(keys, key) end
            table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
            for _, key in ipairs(keys) do
                table.insert(list, { Key = key, Label = tostring(Dropdown.Values[key]) })
            end
        end
        return list
    end

    local function isSelected(key)
        if Dropdown.Multi then return Dropdown.Value[key] == true end
        return Dropdown.Value == key
    end

    -- The words for what is selected, in the list's order.
    local function selectedLabels()
        if Dropdown.Multi or Dropdown.SpecialType or #Dropdown.Values == 0 then
            local names = {}
            for _, entry in ipairs(entries()) do
                if isSelected(entry.Key) then table.insert(names, entry.Label) end
            end
            return names
        end
        -- One pick from a plain list, by far the most common: no need to walk through it.
        local value = Dropdown.Value
        if value == nil or not table.find(Dropdown.Values, value) then return {} end
        return { tostring(value) }
    end

    -- The view, once it is built
    local holder, label, field, fieldStroke, display, chevron
    local countBadge, countText -- built the first time not every name fits
    local fieldWidth = 0

    local function refreshDisplay()
        if not display then return end
        local names, hidden = selectedLabels(), 0
        if #names == 0 then
            display.Text = info.Placeholder or "Select..."
            display.TextColor3 = Glass.TextMuted
        else
            -- Whole names as far as they fit, then how many more there are.
            local room = fieldWidth / W.Scale.Scale - 74
            local text, fitted = names[1], 1
            while fitted < #names do
                local longer = text .. ", " .. names[fitted + 1]
                if textWidth(longer, 13, Enum.Font.GothamMedium) > room then break end
                text, fitted = longer, fitted + 1
            end
            display.Text = text
            display.TextColor3 = Glass.TextPrimary
            hidden = #names - fitted
        end
        if hidden > 0 and not countBadge then
            countBadge = Themed(New("Frame", {
                Name = "Count",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -30, 0.5, 0),
                Size = UDim2.fromOffset(24, 16),
                BorderSizePixel = 0,
                ZIndex = 3,
            }, field), { BackgroundColor3 = "Accent" })
            Corner(countBadge, 5)
            countText = Themed(Text(countBadge, {
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Center,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 4,
            }), { TextColor3 = onAccent })
        end
        if countBadge then
            countBadge.Visible = hidden > 0
            countText.Text = "+" .. hidden
        end
    end

    local remark -- redraws the marks of an open list after its value changed
    local function fire()
        refreshDisplay()
        if remark then remark() end
        Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
        Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
        Library:UpdateDependencyBoxes()
    end

    -------------------------------------------------------------------------------------------------
    -- Drawer
    -------------------------------------------------------------------------------------------------
    local open = false

    local function openDrawer()
        if open or Dropdown.Disabled then return end
        open = true
        local list = entries()
        local searchable = info.Searchable == true or #list > DROPDOWN_SEARCH_AFTER
        local searchHeight = searchable and 36 or 0
        local width = field.AbsoluteSize.X / W.Scale.Scale
        local listHeight = math.min(#list, DROPDOWN_MAX_VISIBLE) * DROPDOWN_ITEM_HEIGHT
        local height = 10 + searchHeight + math.max(listHeight, DROPDOWN_ITEM_HEIGHT)

        local panel = New("Frame", {
            Name = "DropdownDrawer",
            Size = UDim2.fromOffset(width, 0),
            ClipsDescendants = true,
            ZIndex = 1,
        }, nil)
        PopupMaterial(panel, 10, 40)
        W:PlacePopup(panel, field, 6, height)

        local search
        if searchable then
            local well = New("Frame", {
                Position = UDim2.fromOffset(6, 6),
                Size = UDim2.new(1, -12, 0, 28),
                ZIndex = 2,
            }, panel)
            FieldMaterial(well, 8)
            search = Themed(New("TextBox", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(1, -20, 1, 0),
                Text = "",
                PlaceholderText = "Search",
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                ClearTextOnFocus = false,
                ZIndex = 3,
            }, well), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
            sized(search)
        end

        local scroller = New("ScrollingFrame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, 5 + searchHeight),
            Size = UDim2.new(1, 0, 1, -(10 + searchHeight)),
            CanvasSize = UDim2.new(),
            ScrollBarThickness = 2,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ZIndex = 2,
        }, panel)
        Themed(scroller, { ScrollBarImageColor3 = "Accent" })

        local lensTrack = New("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(6, 0),
            Size = UDim2.new(1, -12, 0, DROPDOWN_ITEM_HEIGHT),
            Visible = false,
            ZIndex = 2,
        }, scroller)
        local lensBody = GlassLens(lensTrack, 7, 2)
        local lens = LiquidMover(lensTrack, lensBody, Springs.ListLens)

        -- Rows are built only as they scroll into view, plus a couple either side. Opening a long list used
        -- to build every row at once (a multi-select row is ~18 instances) and each search keystroke rebuilt
        -- them all, a visible hitch on a slow device; the rows on screen come out exactly the same.
        local VIEW_HEIGHT = height - (10 + searchHeight)
        local rows, shown, built, reveals = {}, {}, {}, {}
        remark = function()
            for _, reveal in pairs(reveals) do reveal() end
        end

        local function buildRow(index)
            local entry = shown[index]
            local rowY = (index - 1) * DROPDOWN_ITEM_HEIGHT
            local item = New("TextButton", {
                Name = entry.Label,
                Text = "",
                AutoButtonColor = false,
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(6, rowY),
                Size = UDim2.new(1, -12, 0, DROPDOWN_ITEM_HEIGHT),
                ZIndex = 3,
            }, scroller)
            table.insert(rows, item)
            local itemLabel = Text(item, {
                Text = entry.Label,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(1, -40, 1, 0),
                TextColor3 = isSelected(entry.Key) and Glass.TextPrimary or Glass.TextSecondary,
                ZIndex = 4,
            })

            -- A chosen row carries a bar of accent on its left, the same mark a card title has.
            local mark
            local function buildMark()
                mark = New("Frame", {
                    Name = "Mark",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 2, 0.5, 0),
                    Size = UDim2.fromOffset(3, 14),
                    BackgroundColor3 = Glass.Accent,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 4,
                }, item)
                Corner(mark, 2)
            end
            local draw
            if Dropdown.Multi then
                local box = New("Frame", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -8, 0.5, 0),
                    Size = UDim2.fromOffset(16, 16),
                    ZIndex = 4,
                }, item)
                FieldMaterial(box, 5, true)
                local fill = New("Frame", {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = Glass.Accent,
                    BorderSizePixel = 0,
                    ZIndex = 5,
                }, box)
                Corner(fill, 5)
                local _, check = CheckGlyph(box, 6)
                draw = function(on, snap)
                    if snap then
                        fill.BackgroundTransparency = on and 0 or 1
                    else
                        Tween(fill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 })
                    end
                    check(on, snap)
                end
            end
            local chosen
            local function reveal(snap)
                local on = isSelected(entry.Key)
                if on == chosen then return end
                chosen = on
                local clear, color = on and 0 or 1, on and Glass.TextPrimary or Glass.TextSecondary
                if on and not mark then buildMark() end
                if snap then
                    if mark then mark.BackgroundTransparency = clear end
                    itemLabel.TextColor3 = color
                else
                    if mark then Tween(mark, Motion.Hover, { BackgroundTransparency = clear }) end
                    Tween(itemLabel, Motion.Hover, { TextColor3 = color })
                end
                if draw then draw(on, snap) end
            end
            reveal(true)
            reveals[index] = reveal

            item.MouseEnter:Connect(function()
                lensTrack.Visible = true
                lens:SetTarget(rowY)
                if not isSelected(entry.Key) then
                    Tween(itemLabel, Motion.Hover, { TextColor3 = Glass.TextPrimary })
                end
            end)
            item.MouseLeave:Connect(function()
                if not isSelected(entry.Key) then
                    Tween(itemLabel, Motion.Hover, { TextColor3 = Glass.TextSecondary })
                end
            end)
            item.MouseButton1Click:Connect(function()
                if Dropdown.Multi then
                    Dropdown.Value[entry.Key] = (not Dropdown.Value[entry.Key]) or nil
                    fire()
                else
                    if Dropdown.Value == entry.Key and Dropdown.AllowNull then
                        Dropdown.Value = nil
                    else
                        Dropdown.Value = entry.Key
                    end
                    fire()
                    W:ClosePopup()
                end
            end)
        end

        local function fillView()
            local maxTop = math.max(0, #shown * DROPDOWN_ITEM_HEIGHT - VIEW_HEIGHT)
            -- Clamped here too: after a filter shrinks the list the scroller may not have pulled its own
            -- position back in yet, and the rows that will be in view must exist before that happens.
            local top = math.clamp(scroller.CanvasPosition.Y, 0, maxTop)
            local first = math.max(1, math.floor(top / DROPDOWN_ITEM_HEIGHT) - 1)
            local last = math.min(#shown, math.ceil((top + VIEW_HEIGHT) / DROPDOWN_ITEM_HEIGHT) + 2)
            for index = first, last do
                if not built[index] then
                    built[index] = true
                    buildRow(index)
                end
            end
        end

        local function build(filter)
            for _, row in ipairs(rows) do row:Destroy() end
            table.clear(rows)
            table.clear(shown)
            table.clear(built)
            table.clear(reveals)
            local needle = filter and filter ~= "" and filter:lower() or nil
            for _, entry in ipairs(list) do
                if not needle or entry.Label:lower():find(needle, 1, true) then
                    table.insert(shown, entry)
                    if isSelected(entry.Key) and not lensTrack.Visible then
                        lensTrack.Visible = true
                        lens:SetTarget((#shown - 1) * DROPDOWN_ITEM_HEIGHT)
                        lens:Snap()
                    end
                end
            end
            scroller.CanvasSize = UDim2.fromOffset(0, #shown * DROPDOWN_ITEM_HEIGHT)
            fillView()
        end
        scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(fillView)
        build(nil)
        if search then
            search:GetPropertyChangedSignal("Text"):Connect(function()
                lensTrack.Visible = false
                build(search.Text)
            end)
        end

        Tween(fieldStroke, Motion.Hover, { Transparency = 0.35 })
        Tween(chevron, Motion.Settle, { Rotation = -90 })
        W:OpenPopup(panel, function()
            open, remark = false, nil
            Tween(fieldStroke, Motion.Hover, { Transparency = 0.78 })
            Tween(chevron, Motion.Settle, { Rotation = 90 })
            Tween(panel, Motion.FadeOut, { Size = UDim2.fromOffset(width, 0) })
            task.delay(Motion.FadeOut.Time, function() panel:Destroy() end)
        end)
        Tween(panel, Motion.Reveal, { Size = UDim2.fromOffset(width, height) })
    end

    -------------------------------------------------------------------------------------------------
    -- API
    -------------------------------------------------------------------------------------------------
    function Dropdown:SetValue(value)
        if Dropdown.Multi then
            local selected = {}
            if typeof(value) == "table" then
                for key, flag in pairs(value) do
                    if typeof(key) == "number" then
                        selected[flag] = true
                    elseif flag then
                        selected[key] = true
                    end
                end
            end
            Dropdown.Value = selected
        else
            Dropdown.Value = value
        end
        fire()
    end

    function Dropdown:SetValues(values)
        Dropdown.Values = values or {}
        -- Selections that no longer exist have to go, or the field keeps naming entries that are gone
        -- and GetActiveValues keeps reporting them. An open drawer is closed because its rows were
        -- built from the old list.
        local valid = {}
        for _, entry in ipairs(entries()) do valid[entry.Key] = true end
        if Dropdown.Multi then
            for key in pairs(Dropdown.Value) do
                if not valid[key] then Dropdown.Value[key] = nil end
            end
        elseif Dropdown.Value ~= nil and not valid[Dropdown.Value] then
            Dropdown.Value = nil
        end
        if open then W:ClosePopup() end
        refreshDisplay()
    end

    function Dropdown:GetActiveValues()
        if not Dropdown.Multi then return Dropdown.Value ~= nil and 1 or 0 end
        local active = {}
        for key in pairs(Dropdown.Value) do table.insert(active, key) end
        return active
    end

    function Dropdown:OnChanged(callback)
        Dropdown.Changed = callback
    end

    function Dropdown:SetText(text)
        Dropdown.Text = text
        if label then label.Text = text end
    end

    function Dropdown:SetDisabled(disabled)
        Dropdown.Disabled = disabled
        if display then display.TextTransparency = disabled and 0.5 or 0 end
    end

    function Dropdown:SetVisible(value)
        visible = value
        if holder then holder.Visible = value end
    end

    -- Defaults: an index into an array, a value, or for multi a set / array of values.
    local default = info.Default
    if Dropdown.Multi then
        if typeof(default) == "table" then
            for key, flag in pairs(default) do
                if typeof(key) == "number" then Dropdown.Value[flag] = true elseif flag then Dropdown.Value[key] = true end
            end
        end
    elseif typeof(default) == "number" and #Dropdown.Values > 0 and Dropdown.Values[default] ~= nil then
        Dropdown.Value = Dropdown.Values[default]
    elseif default ~= nil then
        Dropdown.Value = default
    end

    if Dropdown.SpecialType then
        Library:GiveSignal(Players.PlayerAdded:Connect(refreshDisplay))
        Library:GiveSignal(Players.PlayerRemoving:Connect(refreshDisplay))
    end

    -------------------------------------------------------------------------------------------------
    -- View
    -------------------------------------------------------------------------------------------------
    local parent = self
    self:Mount(function()
        holder = New("Frame", {
            Name = "Dropdown",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, titled and 54 or 32),
            LayoutOrder = order,
            Visible = visible,
        })
        if titled then
            label = Themed(Text(holder, {
                Text = Dropdown.Text,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                Size = UDim2.new(1, 0, 0, 18),
            }), { TextColor3 = "TextSecondary" })
        end
        field = New("TextButton", {
            Name = "Field",
            Text = "",
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 32),
            ZIndex = 2,
        }, holder)
        fieldStroke = FieldMaterial(field, 9)
        display = Text(field, {
            FontFace = FONT_MEDIUM,
            TextSize = 13,
            Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -60, 1, 0),
            ZIndex = 3,
        })
        local lines
        chevron, lines = Chevron(field, 3)
        chevron.Position = UDim2.new(1, -14, 0.5, 0)
        chevron.Rotation = 90
        for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = "TextSecondary" }) end

        field.MouseButton1Click:Connect(function()
            if open then W:ClosePopup() else openDrawer() end
        end)
        field.MouseEnter:Connect(function()
            if not open then Tween(fieldStroke, Motion.Hover, { Transparency = 0.6 }) end
            local tip = Dropdown.Disabled and info.DisabledTooltip or Dropdown.Tooltip
            if tip and tip ~= "" then W:ShowTooltip(field, tip) end
        end)
        field.MouseLeave:Connect(function()
            if not open then Tween(fieldStroke, Motion.Hover, { Transparency = 0.78 }) end
            W:HideTooltip(field)
        end)

        if Dropdown.Multi then
            parent.Host:Track(field, function(width)
                fieldWidth = width
                return refreshDisplay
            end)
            Shape.Bind(display, function() if fieldWidth > 0 then refreshDisplay() end end)
        else
            refreshDisplay()
        end
        Themed(display, { TextColor3 = function()
            return display.Text == (info.Placeholder or "Select...") and Glass.TextMuted or Glass.TextPrimary
        end })
        if Dropdown.Disabled then display.TextTransparency = 0.5 end
        holder.Parent = parent.Frame
    end)

    if idx then Library.Options[idx] = Dropdown end
    return Dropdown
end
