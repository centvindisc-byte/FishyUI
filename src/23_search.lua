-------------------------------------------------------------------------------------------------------
-- Search: finds any tab, card or control by its words and goes there. The glass in the header opens it, or
-- Ctrl+F while the menu is open. What there is to find is read when somebody types, so it costs nothing until then.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, HEAD, ROW, SHOWN, MOST = 290, 44, 40, 7, 40
BuildSearch = function(W, button)
    local Window = W.Window

    -- Where a control is, from the inside out: boxes that only show at times, a card's segment, the card, the tab.
    -- Second, the control that has it under its gear.
    local function around(box)
        local gear
        while true do
            if not box.Visible or box.Tabbox and not box.Tabbox.Visible then return nil end
            if box.Type == "Settings" then gear = box.Parent end
            if not box.Within then return box, gear end
            box = box.Within
        end
    end
    local function tabOf(box)
        local tab = box.Host.Owner
        return table.find(Window.Tabs, tab) and tab
    end
    local function show(tab, box, inst)
        if Window.ActiveTab ~= tab then tab:Show() end
        local at = box
        while at do
            if at.Tabbox then at:Show() end
            if at.SetCollapsed then at:SetCollapsed(false, true) end
            at = at.Within
        end
        -- Its place is known once what just opened has been laid out.
        if box then task.defer(function() if not Library.Unloaded then tab:_reveal(inst and inst() or (box.Tabbox or box).Card, inst ~= nil) end end) end
    end

    local function find(text)
        local query, found = text:lower():match("^%s*(.-)%s*$"), {}
        if query == "" then return found end
        local function add(name, path, weight, go)
            local plain = tostring(name):gsub("<.->", "")
            local low, all = plain:lower(), (plain .. " " .. path):lower()
            for word in query:gmatch("%S+") do if not all:find(word, 1, true) then return end end
            local at = low:find(query, 1, true)
            local rank = if at == 1 then 0 elseif at and low:sub(at - 1, at - 1):find("%W") then 1 elseif at then 2 else 3
            table.insert(found, { Name = plain, Path = path, Rank = rank * 10 + weight, Index = #found, Go = go })
        end
        for _, tab in ipairs(Window.Tabs) do
            add(tab.Name, "Tab", 0, function() show(tab) end)
            local function cards(of, path)
                for _, section in ipairs(of.Sections) do
                    if not section.Box.Tabs and section.Box.Visible then add(section.Title, path, 1, function() show(tab, section.Box) end) end
                end
            end
            cards(tab, tab.Name)
            for _, sub in ipairs(tab.SubTabs or {}) do
                if sub.Visible then
                    add(sub.Name, tab.Name, 0, function() sub:Show() end)
                    cards(sub, tab.Name .. "  /  " .. sub.Name)
                end
            end
        end
        for _, entry in ipairs(W.Found) do
            local control, box, gear = entry[1], around(entry[2])
            local tab, inner = box and tabOf(box), entry[2]
            if tab and control.Text and control.Text ~= "" and control.Visible ~= false then
                add(control.Text, tab.Name .. (box.Name and box ~= tab and "  /  " .. box.Name or ""), 2, function() show(tab, inner, function() return (gear or control).Holder end) end)
            end
        end
        table.sort(found, function(a, b) return if a.Rank == b.Rank then a.Index < b.Index else a.Rank < b.Rank end)
        return found
    end

    local open = false
    function W:OpenSearch()
        if open or not W.Holder.Visible or W.Customizing then return end
        open = true
        local height = HEAD + SHOWN * ROW + 8
        local panel = New("Frame", { Name = "SearchPanel", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        PopupMaterial(panel, 12, 40)
        W:PlacePopup(panel, button, 8, height)
        local glass = Symbol(panel, "search", nil, 15, 3)
        if glass then
            glass.Position = UDim2.fromOffset(22, HEAD / 2)
            Themed(glass, { ImageColor3 = "TextMuted" })
        end
        Themed(New("Frame", { Position = UDim2.fromOffset(10, HEAD), Size = UDim2.new(1, -20, 0, 1), BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 3 }, panel), { BackgroundColor3 = "Rim" })
        local box = Themed(New("TextBox", {
            Name = "Search", BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -50, 0, HEAD), Text = "", PlaceholderText = "Search the menu",
            TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, ZIndex = 3,
        }, panel), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
        sized(box)
        local list = New("ScrollingFrame", {
            Name = "Results", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, HEAD + 5), Size = UDim2.new(1, 0, 1, -HEAD - 9),
            CanvasSize = UDim2.new(), ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 2,
        }, panel)
        Themed(list, { ScrollBarImageColor3 = "Accent" })
        local none = Themed(Text(list, { FontFace = FONT_MEDIUM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, ROW), ZIndex = 3 }), { TextColor3 = "TextMuted" })

        local rows, found = {}, {}
        local function go(i)
            local item = found[i]
            if not item then return end
            W:ClosePopup()
            item.Go()
        end
        local function row(i)
            local made = rows[i]
            if made then return made end
            made = { Button = New("TextButton", { Name = "Result", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.fromOffset(6, (i - 1) * ROW), Size = UDim2.new(1, -12, 0, ROW), ZIndex = 3 }, list) }
            local plate = Themed(New("Frame", { Size = UDim2.new(1, 0, 1, -2), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 }, made.Button), { BackgroundColor3 = "LensTint" })
            Corner(plate, 8)
            made.Name = Themed(Text(made.Button, { FontFace = FONT_MEDIUM, TextSize = 13, Position = UDim2.fromOffset(10, 4), Size = UDim2.fromOffset(WIDTH - 34, 16), ZIndex = 4 }), { TextColor3 = "TextPrimary" })
            made.Path = Themed(Text(made.Button, { FontFace = FONT_MEDIUM, TextSize = 11, Position = UDim2.fromOffset(10, 20), Size = UDim2.fromOffset(WIDTH - 34, 14), ZIndex = 4 }), { TextColor3 = "TextMuted" })
            function made.Light(on) Tween(plate, on and Motion.Hover or Motion.Leave, { BackgroundTransparency = on and 0.9 or 1 }) end
            made.Button.MouseEnter:Connect(function() made.Light(true) end)
            made.Button.MouseLeave:Connect(function() made.Light(i == 1) end)
            made.Button.MouseButton1Click:Connect(function() go(i) end)
            rows[i] = made
            return made
        end
        local function draw()
            found = find(box.Text)
            local count = math.min(#found, MOST)
            for i = 1, math.max(count, #rows) do
                local made = row(i)
                made.Button.Visible = i <= count
                if i <= count then made.Name.Text, made.Path.Text = found[i].Name, found[i].Path end
            end
            if rows[1] then rows[1].Light(true) end -- Enter goes there
            list.CanvasPosition, list.CanvasSize = Vector2.zero, UDim2.fromOffset(0, count * ROW)
            none.Visible, none.Text = count == 0, box.Text == "" and "A tab, a card or a control" or "Nothing found"
        end
        box:GetPropertyChangedSignal("Text"):Connect(draw)
        box.FocusLost:Connect(function(entered) if entered and open then go(1) end end)
        draw()
        local pour = Motion.Pour(W, panel, button, WIDTH, height, true)
        W:OpenPopup(pour.Shell, function()
            open = false
            box:ReleaseFocus()
            pour.Close()
        end)
        box:CaptureFocus()
    end
    button.MouseButton1Click:Connect(function() W:OpenSearch() end)
end
end
