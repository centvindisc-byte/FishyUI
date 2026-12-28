-------------------------------------------------------------------------------------------------------
-- Dropdown: an etched field that pours open into a glass drawer. A quiet light follows the pointer from
-- item to item; what is picked lies on the same tinted plate as the open tab, with a check on a lit tile. Long
-- lists get a search line, and lists that take several picks "Pick all" and "Clear".
-------------------------------------------------------------------------------------------------------
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local DROPDOWN_ITEM_HEIGHT = Library.IsMobile and 37 or 32
local DROPDOWN_FOOT = 38
local DROPDOWN_MAX_VISIBLE, DROPDOWN_LEAST = 7, 4 -- with room for fewer than the least, it covers its field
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
    Dropdown.Visible = visible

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
    local holder, label, field, fieldStroke, display, fold, refit, lock
    local fieldWidth = 0

    local function showDisplay(text, color)
        if display.Text ~= text then display.Text = text end
        if display.TextColor3 ~= color then display.TextColor3 = color end
    end
    local function refreshDisplay()
        if not display then return end
        local names = selectedLabels()
        if #names == 0 then
            showDisplay(info.Placeholder or "Select...", Glass.TextMuted)
        else
            local text = table.concat(names, ", ")
            if #names > 1 and textWidth(text, 13, Enum.Font.GothamMedium) > fieldWidth - 44 then text = #names .. " picked" end
            showDisplay(text, Glass.TextPrimary)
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
        local searchHeight = searchable and 38 or 0
        -- As wide as its longest name, so none is cut off, and never narrower than the field.
        local longest = 0
        for _, entry in ipairs(list) do longest = math.max(longest, #entry.Label) end
        local width = field.AbsoluteSize.X / W.Scale.Scale
        for _, entry in ipairs(list) do
            if #entry.Label > longest - 3 then width = math.max(width, math.min(320, textWidth(entry.Label, 13, Enum.Font.GothamMedium) * 1.05 + 62)) end
        end
        -- One edge always lines up with the field's: the left one, or the right one where the window ends too soon.
        local at, own, window = W:ToLocal(field.AbsolutePosition), field.AbsoluteSize / W.Scale.Scale, W.Holder.Size
        local right = at.X + own.X
        local fromRight = at.X + width > window.X.Offset - L.PagePadding
        if fromRight and right - width < L.PagePadding then width = holder.AbsoluteSize.X / W.Scale.Scale end
        width = math.floor(width + 0.5)
        local footHeight = Dropdown.Multi and #list > 1 and DROPDOWN_FOOT or 0
        local edges = 12 + searchHeight + footHeight
        -- As many rows as fit under the field or above it, else as many as the window has room for.
        local most = (math.max(window.Y.Offset - at.Y - own.Y, at.Y) - 15 - edges) // DROPDOWN_ITEM_HEIGHT
        if most < DROPDOWN_LEAST then most = (window.Y.Offset - 16 - edges) // DROPDOWN_ITEM_HEIGHT end
        most = math.clamp(most, 1, DROPDOWN_MAX_VISIBLE)
        local function heightOf(count) return edges + math.clamp(count, 1, most) * DROPDOWN_ITEM_HEIGHT end
        local height = heightOf(#list)

        local panel = New("Frame", {
            Name = "DropdownDrawer",
            Size = UDim2.fromOffset(width, 0),
            ClipsDescendants = true,
            ZIndex = 1,
        }, nil)
        PopupMaterial(panel, 12, 40)
        W:PlacePopup(panel, field, 6, height)
        if fromRight then panel.Position = UDim2.fromOffset(right - width, panel.Position.Y.Offset) end
        local pour

        local search
        if searchable then
            local glass = Symbol(panel, "search", nil, 15, 3)
            if glass then
                glass.Position = UDim2.fromOffset(21, 22)
                Themed(glass, { ImageColor3 = "TextMuted" })
            end
            Themed(New("Frame", {
                Position = UDim2.fromOffset(10, searchHeight + 1), Size = UDim2.new(1, -20, 0, 1), BackgroundTransparency = 0.82, ZIndex = 3,
            }, panel), { BackgroundColor3 = "Rim" })
            search = Themed(New("TextBox", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(36, 4),
                Size = UDim2.new(1, -46, 0, searchHeight - 2),
                Text = "",
                PlaceholderText = "Search",
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                ClearTextOnFocus = false,
                ZIndex = 3,
            }, panel), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
            sized(search)
        end

        local scroller = New("ScrollingFrame", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 6 + searchHeight),
            Size = UDim2.new(1, 0, 1, -edges),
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
        local lensBody = Themed(New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.92, ZIndex = 2 }, lensTrack), { BackgroundColor3 = "LensTint" })
        Corner(lensBody, 8)
        local lens = LiquidMover(lensTrack, lensBody, Springs.ListLens)
        -- It fades in under the pointer, and out when the pointer has left the list.
        local lightLens = Fader({ { lensBody, "BackgroundTransparency" } })
        lightLens(0)
        local pointed

        -- Rows are built only as they scroll into view, plus a couple either side. Opening a long list used
        -- to build every row at once and each search keystroke rebuilt
        -- them all, a visible hitch on a slow device; the rows on screen come out exactly the same.
        local VIEW_HEIGHT = height - edges
        local rows, shown, built, reveals = {}, {}, {}, {}
        remark = function()
            for _, reveal in pairs(reveals) do reveal() end
        end

        local function buildRow(index)
            local entry = shown[index]
            local rowY = (index - 1) * DROPDOWN_ITEM_HEIGHT
            local item = New("TextButton", {
                Name = entry.Label,
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(6, rowY),
                Size = UDim2.new(1, -12, 0, DROPDOWN_ITEM_HEIGHT),
                ZIndex = 3,
            }, scroller)
            table.insert(rows, item)
            local blocked = Dropdown.DisabledValues[entry.Key]
            local itemLabel = Text(item, {
                Text = entry.Label,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(0, width - 52, 1, 0), -- its full width at once: the list is narrower while it pours
                TextColor3 = isSelected(entry.Key) and Glass.TextPrimary or Glass.TextSecondary,
                TextTransparency = blocked and 0.55 or 0,
                ZIndex = 4,
            })

            -- What a picked row lies on, and its check, built the first time it is picked.
            local plate, mark
            local function buildMark()
                plate = ChosenPlate(item, 8, 2)
                plate.Size, plate.BackgroundTransparency = UDim2.new(1, 0, 1, -2), 1
                mark = LitTile(item, 4, 20, 20, 6)
                mark.Position = UDim2.new(0, width - 30, 0.5, 0)
                local check = Symbol(mark, "check", nil, 14, 5)
                if check then check.Position, check.ImageColor3 = UDim2.fromScale(0.5, 0.5), onAccent() end
            end
            local chosen
            local function reveal(snap)
                local on = isSelected(entry.Key)
                if on == chosen then return end
                chosen = on
                local color = on and Glass.TextPrimary or Glass.TextSecondary
                if on and not plate then buildMark() end
                if plate then
                    mark.Visible = on
                    local clear = on and plateClear() or 1
                    if snap then plate.BackgroundTransparency = clear else Tween(plate, Motion.Hover, { BackgroundTransparency = clear }) end
                end
                if snap then itemLabel.TextColor3 = color else Tween(itemLabel, Motion.Hover, { TextColor3 = color }) end
            end
            reveal(true)
            reveals[index] = reveal

            item.MouseEnter:Connect(function()
                lens:SetTarget(rowY)
                if not lensTrack.Visible then lens:Snap() end
                lensTrack.Visible = true
                if not pointed then lightLens(1, Motion.Hover) end
                pointed = index
                if not isSelected(entry.Key) then
                    Tween(itemLabel, Motion.Hover, { TextColor3 = Glass.TextPrimary })
                end
            end)
            item.MouseLeave:Connect(function()
                task.defer(function()
                    if pointed ~= index or not item.Parent then return end
                    pointed = nil
                    lightLens(0, Motion.Leave)
                end)
                if not isSelected(entry.Key) then
                    Tween(itemLabel, Motion.Leave, { TextColor3 = Glass.TextSecondary })
                end
            end)
            item.MouseButton1Click:Connect(function()
                if blocked then return end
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
                    if open then W:ClosePopup() end -- a callback may have opened a dialog in its place
                end
            end)
        end

        local function fillView()
            local maxTop = math.max(0, #shown * DROPDOWN_ITEM_HEIGHT - VIEW_HEIGHT)
            -- Clamped here too: after a filter shrinks the list the scroller may not have pulled its own
            -- position back in yet, and the rows that will be in view must exist before that happens.
            local top = math.clamp(scroller.CanvasPosition.Y / W.Scale.Scale, 0, maxTop)
            local first = math.max(1, math.floor(top / DROPDOWN_ITEM_HEIGHT) - 1)
            local last = math.min(#shown, math.ceil((top + VIEW_HEIGHT) / DROPDOWN_ITEM_HEIGHT) + 2)
            for index = first, last do
                if not built[index] then
                    built[index] = true
                    buildRow(index)
                end
            end
        end

        local nothing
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
                end
            end
            scroller.CanvasSize = UDim2.fromOffset(0, #shown * DROPDOWN_ITEM_HEIGHT)
            fillView()
            if #shown == 0 and not nothing then
                nothing = Themed(Text(scroller, { FontFace = FONT_MEDIUM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, DROPDOWN_ITEM_HEIGHT), ZIndex = 4 }), { TextColor3 = "TextMuted" })
            end
            if nothing then nothing.Visible, nothing.Text = #shown == 0, needle and "Nothing found" or "Nothing here yet" end
            if pour then pour.Fit(heightOf(#shown)) end
        end
        scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(fillView)
        build(nil)
        if search then
            search:GetPropertyChangedSignal("Text"):Connect(function()
                lensTrack.Visible, pointed = false, nil
                lightLens(0)
                build(search.Text)
            end)
        end

        if footHeight > 0 then
            local function link(text, side, act)
                local button = Themed(New("TextButton", {
                    Name = text, Text = text, BackgroundTransparency = 0.88, TextSize = 12,
                    AnchorPoint = Vector2.new(side, 1), Position = UDim2.new(side, 6 - 12 * side, 1, -6), Size = UDim2.new(0.5, -9, 0, footHeight - 8), ZIndex = 4,
                }, panel), { TextColor3 = "TextPrimary", BackgroundColor3 = "LensTint", FontFace = FONT_BOUND.Bold.FontFace })
                Corner(button, 8)
                Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.6 }, button), { Color = "Rim" })
                button.MouseEnter:Connect(function() Tween(button, Motion.Hover, { BackgroundTransparency = 0.78 }) end)
                button.MouseLeave:Connect(function() Tween(button, Motion.Leave, { BackgroundTransparency = 0.88 }) end)
                sized(button)
                button.MouseButton1Click:Connect(act)
            end
            -- Only what the search shows, so a filtered list picks just that.
            local function set(on)
                local changed = false
                for _, entry in ipairs(shown) do
                    if isSelected(entry.Key) ~= on and not Dropdown.DisabledValues[entry.Key] then Dropdown.Value[entry.Key], changed = on or nil, true end
                end
                if changed then fire() end
            end
            link("Pick all", 0, function() set(true) end)
            link("Clear", 1, function() set(false) end)
        end

        Tween(fieldStroke, Motion.Hover, { Transparency = 0.35 })
        fold(true)
        pour = Motion.Pour(W, panel, field, width, height)
        W:OpenPopup(pour.Shell, function()
            open, remark = false, nil
            Tween(fieldStroke, Motion.Leave, { Transparency = Dropdown.Disabled and 0.9 or 0.78 })
            fold(false)
            pour.Close()
        end)
    end

    -------------------------------------------------------------------------------------------------
    -- API
    -------------------------------------------------------------------------------------------------
    -- What a list of several may be given: a set, a list, or one value.
    local function picks(value)
        local set = {}
        for key, flag in pairs(typeof(value) == "table" and value or { value }) do
            if typeof(key) == "number" and typeof(flag) ~= "boolean" then set[flag] = true elseif flag then set[key] = true end
        end
        return set
    end

    function Dropdown:SetValue(value)
        Dropdown.Value = if Dropdown.Multi then picks(value) else value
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
        if refit then refit() end
        refreshDisplay()
        for _, box in ipairs(Library.DependencyBoxes) do box:Update() end
    end

    function Dropdown:AddValues(values)
        local list = table.clone(Dropdown.Values)
        for key, value in pairs(typeof(values) == "table" and values or { values }) do
            if typeof(key) == "number" then table.insert(list, value) else list[key] = value end
        end
        Dropdown:SetValues(list)
    end
    -- Values the player sees but can't pick. A script still can.
    function Dropdown:SetDisabledValues(values)
        Dropdown.DisabledValues = picks(values)
        if open then W:ClosePopup() end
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
        if refit then refit() end
    end

    function Dropdown:SetDisabled(disabled)
        Dropdown.Disabled = disabled
        if lock then lock() end
        if open and disabled then W:ClosePopup() end
    end

    function Dropdown:SetVisible(value)
        visible, Dropdown.Visible = value, value
        if holder then holder.Visible = value end
        if open and not value then W:ClosePopup() end
    end

    -- Defaults: an index into an array, a value, or for multi a set / array of values.
    local default = info.Default
    if typeof(default) == "number" and #Dropdown.Values > 0 and (Dropdown.Values[default] ~= nil or not table.find(Dropdown.Values, default)) then default = Dropdown.Values[default] end
    Dropdown.Value = if Dropdown.Multi then picks(default) else default
    Dropdown.DisabledValues = picks(info.DisabledValues or {})

    if Dropdown.SpecialType then
        Library:GiveSignal(Players.PlayerAdded:Connect(refreshDisplay))
        Library:GiveSignal(Players.ChildRemoved:Connect(refreshDisplay))
    end

    -------------------------------------------------------------------------------------------------
    -- View
    -------------------------------------------------------------------------------------------------
    local parent = self
    self:Mount(function()
        holder = New("Frame", {
            Name = "Dropdown",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, titled and L.RowHeight + 22 or L.RowHeight),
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
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, L.RowHeight),
            ZIndex = 2,
        }, holder)
        fieldStroke = FieldMaterial(field, 9)
        display = Text(field, {
            FontFace = FONT_MEDIUM,
            TextSize = 13,
            Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -40, 1, 0),
            ZIndex = 3,
        })
        local mark
        fold, mark = FoldMark(field, 3)

        field.MouseButton1Click:Connect(function()
            if open then W:ClosePopup() else openDrawer() end
        end)
        field.MouseEnter:Connect(function()
            if not open and not Dropdown.Disabled then Tween(fieldStroke, Motion.Hover, { Transparency = 0.6 }) end
            local tip = Dropdown.Disabled and info.DisabledTooltip or Dropdown.Tooltip
            if tip and tip ~= "" then W:ShowTooltip(field, tip) end
        end)
        field.MouseLeave:Connect(function()
            if not open and not Dropdown.Disabled then Tween(fieldStroke, Motion.Leave, { Transparency = 0.78 }) end
            W:HideTooltip(field)
        end)

        -- Wide enough for the longest thing it may have to say.
        local function need()
            local length, long = 0, info.Placeholder or "Select..."
            for _, entry in ipairs(entries()) do
                if #entry.Label > length then length, long = #entry.Label, entry.Label end
            end
            if Dropdown.Multi then long = "10 picked" end
            return textWidth(long, 13, Enum.Font.GothamMedium) * 1.06 + 46
        end
        if titled then
            local fit = FieldRow(parent, holder, label, field, need)
            refit = function()
                fieldWidth = fit() or fieldWidth
                refreshDisplay()
            end
        end
        if Dropdown.Multi then
            parent.Host:Track(field, function(width)
                if field:FindFirstChildOfClass("UIScale") then return function() end end -- it only gives a little as its list comes back
                fieldWidth = width
                return refreshDisplay
            end)
        end
        Shape.Bind(display, refit or refreshDisplay) -- another text size needs another width
        Themed(display, { TextColor3 = function()
            return display.Text == (info.Placeholder or "Select...") and Glass.TextMuted or Glass.TextPrimary
        end })
        local sink = LockField(field, fieldStroke, Dropdown, display)
        function lock()
            sink()
            if mark:IsA("ImageLabel") then mark.ImageTransparency = Dropdown.Disabled and 0.5 or 0 end
        end
        if Dropdown.Disabled then lock() end
        holder.Parent, Dropdown.Holder = parent.Frame, holder
    end)

    if idx then Library.Options[idx] = Dropdown end
    return Dropdown
end
end
