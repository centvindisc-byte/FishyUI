-------------------------------------------------------------------------------------------------------
-- Search: finds any tab, card or control by its words and goes there. The glass in the header opens it, or
-- Ctrl+F while the menu is open. What there is to find is read when somebody types, so it costs nothing until then.
-------------------------------------------------------------------------------------------------------
do
local WIDTH, HEAD, ROW, SHOWN, MOST = 290, 44, 40, 7, 40
local TOP = HEAD + 7 -- where the results start
function Build.Search(W, button)
    local Window = W.Window

    -- Where a control is, from the inside out: boxes that only show at times, a card's segment, the card, the tab.
    -- Second, the control that has it under its gear.
    local function around(box)
        local gear
        while true do
            if not box.Visible or box.Tabbox and not box.Tabbox.Visible then return nil end
            if box.Type == "Settings" then
                gear = box.Parent
                if not gear.Visible then return nil end
            end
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

    -- string.lower knows only English: the capitals of Cyrillic and of the accented Latin letters are done here.
    local function lower(text)
        return (text:lower():gsub("([\195\208])([\128-\175])", function(lead, c)
            local at = c:byte()
            if lead == "\195" then return at < 159 and lead .. string.char(at + 32) or nil end
            return if at < 144 then nil elseif at < 160 then lead .. string.char(at + 32) else "\209" .. string.char(at - 32)
        end))
    end
    local function find(text)
        local query, found = lower(text):match("^%s*(.-)%s*$"), {}
        if query == "" then return found end
        local function add(name, path, weight, tab, go)
            local plain = tostring(name):gsub("</?%a.->", "")
            local low, all = lower(plain), lower(plain .. " " .. path)
            for word in query:gmatch("%S+") do if not all:find(word, 1, true) then return end end
            local at = low:find(query, 1, true)
            local rank = if at == 1 then 0 elseif at and low:sub(at - 1, at - 1):find("%W") then 1 elseif at then 2 else 3
            table.insert(found, { Name = plain, Path = path, Rank = rank * 10 + weight, Index = #found, Tab = tab, Go = go })
        end
        for _, tab in ipairs(Window.Tabs) do
            add(tab.Name, "Tab", 0, tab, function() show(tab) end)
            local function cards(of, path)
                for _, section in ipairs(of.Sections) do
                    if not section.Box.Tabs and section.Box.Visible then add(section.Title, path, 1, tab, function() show(tab, section.Box) end) end
                end
            end
            cards(tab, tab.Name)
            for _, sub in ipairs(tab.SubTabs or {}) do
                if sub.Visible then
                    add(sub.Name, tab.Name, 0, tab, function() sub:Show() end)
                    cards(sub, tab.Name .. "  /  " .. sub.Name)
                end
            end
        end
        local before
        for _, entry in ipairs(W.Found) do
            local control, box, gear = entry[1], around(entry[2])
            local tab, inner = box and tabOf(box), entry[2]
            local same = control.Type == "KeyPicker" and control.Text == before -- the key of the switch just found
            before = control.Text or before
            if tab and not same and control.Text and control.Text ~= "" and control.Visible and control.Parent.Visible then
                add(control.Text, tab.Name .. (box.Name and box ~= tab and "  /  " .. box.Name or ""), 2, tab, function() show(tab, inner, function() return (gear or control).Holder end) end)
            end
        end
        table.sort(found, function(a, b) return if a.Rank == b.Rank then a.Index < b.Index else a.Rank < b.Rank end)
        return found
    end

    local open = false
    function W:OpenSearch()
        if open or W.MustAnswer or not W.Holder.Visible or W.Customizing then return end
        open = true
        local height = TOP + ROW + 4
        local panel = New("Frame", { Name = "SearchPanel", Size = UDim2.fromOffset(WIDTH, 0), ClipsDescendants = true })
        PopupMaterial(panel, 12, 40)
        local most = math.clamp(math.floor((W:PlacePopup(panel, button, 8, height) - TOP - 4) / ROW), 1, SHOWN)
        local glass = Symbol(panel, "search", nil, 15, 3)
        if glass then
            glass.Position = UDim2.fromOffset(25, HEAD / 2)
            Themed(glass, { ImageColor3 = "TextMuted" })
        end
        Themed(New("Frame", { Position = UDim2.fromOffset(12, HEAD), Size = UDim2.new(1, -24, 0, 1), BackgroundTransparency = 0.82, ZIndex = 3 }, panel), { BackgroundColor3 = "Rim" })
        local box = Themed(New("TextBox", {
            Name = "Search", BackgroundTransparency = 1, Position = UDim2.fromOffset(47, 0), Size = UDim2.new(1, -59, 0, HEAD), Text = "", PlaceholderText = "Search the menu",
            TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, ZIndex = 3,
        }, panel), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = FONT_BOUND.Medium.FontFace })
        sized(box)
        local list = New("ScrollingFrame", {
            Name = "Results", BackgroundTransparency = 1, Position = UDim2.fromOffset(0, TOP), Size = UDim2.new(1, 0, 0, ROW),
            CanvasSize = UDim2.new(), ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 2,
        }, panel)
        Themed(list, { ScrollBarImageColor3 = "Accent" })
        local none = Themed(Text(list, { FontFace = FONT_MEDIUM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, ROW - 2), ZIndex = 3 }), { TextColor3 = "TextMuted" })

        local rows, found, put = {}, {}, PropertyCache()
        local function go(i)
            local item = found[i]
            if not item then return end
            W:ClosePopup()
            item.Go()
        end
        -- A result has the icon of the tab it is in. The first one has the look of what is chosen: Enter goes there.
        local function row(i)
            local made = rows[i]
            if made then return made end
            local first, room, spot = i == 1, WIDTH - 60, UDim2.new(0, 19, 0.5, -1)
            local button = New("TextButton", { Name = "Result", BackgroundTransparency = 1, Position = UDim2.fromOffset(6, (i - 1) * ROW), Size = UDim2.new(1, -12, 0, ROW), ZIndex = 3 }, list)
            if first then
                local plate = ChosenPlate(button, 8, 2)
                plate.Position, plate.Size = UDim2.new(0.5, 0, 0.5, -1), UDim2.new(1, 0, 1, -2)
                LitTile(button, 3, 26, 26).Position = spot
                if not Library.IsMobile then
                    local wide = textWidth("Enter", 11, Enum.Font.GothamBold) + 14
                    room -= wide + 6
                    local key = Themed(Text(button, {
                        Name = "Enter", Text = "Enter", TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, BackgroundTransparency = 0.84,
                        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, -1), Size = UDim2.fromOffset(wide, 20), ZIndex = 4,
                    }), { BackgroundColor3 = "LensTint", TextColor3 = "TextSecondary" })
                    Corner(key, 6)
                end
            else
                local plate = Themed(New("Frame", { Size = UDim2.new(1, 0, 1, -2), BackgroundTransparency = 1, ZIndex = 2 }, button), { BackgroundColor3 = "LensTint" })
                Corner(plate, 8)
                button.MouseEnter:Connect(function() Tween(plate, Motion.Hover, { BackgroundTransparency = 0.92 }) end)
                button.MouseLeave:Connect(function() Tween(plate, Motion.Leave, { BackgroundTransparency = 1 }) end)
            end
            local tint = first and onAccent or "TextSecondary"
            local function words(size, y, tall, color)
                return Themed(Text(button, { FontFace = FONT_MEDIUM, TextSize = size, Position = UDim2.fromOffset(41, y), Size = UDim2.fromOffset(room, tall), ZIndex = 4 }), { TextColor3 = color })
            end
            made = { Button = button, Name = words(13, 4, 16, "TextPrimary"), Path = words(11, 20, 14, "TextMuted") }
            made.Letter = Themed(Text(button, { TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(9, 9), Size = UDim2.fromOffset(20, 20), ZIndex = 4 }), { TextColor3 = tint })
            made.Icon = Themed(New("ImageLabel", {
                Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = spot, Size = UDim2.fromOffset(17, 17), ScaleType = Enum.ScaleType.Fit, ZIndex = 4,
            }, button), { ImageColor3 = tint })
            button.MouseButton1Click:Connect(function() go(i) end)
            rows[i] = made
            return made
        end
        local pour = Motion.Pour(W, panel, button, WIDTH, height, true)
        local function draw()
            found = find(box.Text)
            local count = math.min(#found, MOST)
            for i = 1, math.max(count, #rows) do
                local made, item = row(i), found[i]
                made.Button.Visible = i <= count
                if i <= count then
                    made.Name.Text, made.Path.Text = item.Name, item.Path
                    Looks.ShowTab(put, made.Icon, made.Letter, item.Tab)
                end
            end
            list.CanvasPosition, list.CanvasSize = Vector2.zero, UDim2.fromOffset(0, count * ROW)
            none.Visible, none.Text = count == 0, box.Text == "" and "A tab, a card or a control" or "Nothing found"
            -- As high as what it shows.
            local tall = math.clamp(count, 1, most) * ROW
            list.Size = UDim2.new(1, 0, 0, tall)
            pour.Fit(TOP + tall + 4)
        end
        box:GetPropertyChangedSignal("Text"):Connect(draw)
        box.FocusLost:Connect(function(entered) if entered and open then go(1) end end)
        draw()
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
