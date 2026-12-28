-------------------------------------------------------------------------------------------------------
-- Containers
--
-- Groupboxes, tabbox tabs and dependency boxes are all containers: a vertical stack of elements. The
-- element builders (Elements.Toggle, Elements.Slider, ...) live in the files that follow this one.
--
-- Every container carries `W`, the window's internal context. Elements use it for:
--   W.Scale                        the window UIScale (absolute sizes divide by W.Scale.Scale)
--   W:OpenPopup(frame, onClose)    show a floating panel above everything; one at a time
--   W:ClosePopup()
--   W:PlacePopup(frame, anchor, gap)  position a popup under an element, flipping above if needed
--   W:ShowTooltip(target, text) / W:HideTooltip(target)
--
-- A control is two things: its state and methods, which exist as soon as a script adds it, and its view, the
-- instances on screen, which its tab builds the first time it is opened. A menu nobody has clicked through
-- yet holds one tab's worth of instances, and a saved config sets values without touching any. So a method
-- may only touch the view once it is built; the build itself draws the control from its state.
-------------------------------------------------------------------------------------------------------
local Elements, Host, newHost, FieldRow, Container, newContainer, stackLayout, bindTooltip, AccessoryRow, attachAccessories, newGroupbox, newTabbox
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
Elements = {}

-- One per tab: the queue of views still to be built, and whether anybody can see the tab.
Host = {}
Host.__index = Host

-- Fields scripts may read an instance from. Reading one early builds the tab it is on.
local VIEW_FIELDS = { Frame = true, Card = true, Container = true, Instance = true, Holder = true, Page = true, Scroller = true, Button = true, Label = true }

function newHost(W)
    local host = setmetatable({
        W = W,
        Built = false,
        Queue = {},
        Tracks = {}, -- sizes to read once the views are in place
        Scope = newThemeScope(true),
    }, Host)
    host.Meta = { __index = function(object, key)
        if not VIEW_FIELDS[key] or host.Built then return nil end
        host:Build()
        return rawget(object, key)
    end }
    return host
end

-- Runs `build` now when the tab has been built, else keeps it for then. The open tab is built at the end of
-- the frame's scripts, so a script that adds forty controls in a row gets them all in one go.
function Host:Mount(build)
    if self.Built then
        local outer = themeScope
        themeScope = self.Scope
        local ok, err = pcall(build)
        themeScope = outer
        if not ok then error(err, 0) end
        return
    end
    table.insert(self.Queue, build)
    if not self.Scope.hidden then self:Schedule() end
end

function Host:Schedule()
    if self.Built or self.Scheduled then return end
    self.Scheduled = true
    task.defer(function()
        self.Scheduled = false
        if not self.Scope.hidden and not Library.Unloaded then self:Build() end
    end)
end

function Host:Build()
    if self.Built or Library.Unloaded then return end
    self.Built = true
    local queue, outer = self.Queue, themeScope
    self.Queue, self.Building = nil, true
    themeScope = self.Scope
    for _, build in ipairs(queue) do
        local ok, err = xpcall(build, debug.traceback)
        if not ok then warn("[FishyUI] could not build a control: " .. tostring(err)) end
    end
    self.Attach()
    themeScope, self.Building = outer, false
    -- Every size is read before anything is changed by one, first for what decides the size of something else:
    -- a read after a write makes the engine lay the window out again on the spot.
    local tracks = self.Tracks
    self.Tracks = nil
    for _, early in ipairs({ true, false }) do
        local changes = {}
        for _, track in ipairs(tracks) do
            if track.Early == early then
                track:Measure()
                table.insert(changes, track.Read(track.Width))
            end
        end
        for _, change in ipairs(changes) do change() end
    end
end

-- A width somebody follows, in the design's own pixels: what the scale of the window does to it is taken out.
local Track = {}
Track.__index = Track
function Track:Measure()
    self.Scale = self.W.Scale.Scale
    self.Width = self.Inst.AbsoluteSize.X / self.Scale
end

-- Widths that changed since the last look, answered together: a phone that is turned changes every one of
-- them, and a read right after a write lays the whole window out again. While the window only grows or shrinks
-- as a whole nothing in it changes its width, so those wait until its scale has come to rest.
local resized, resting = {}, {}
local function answerResized(now)
    local tracks = resized
    resized = {}
    if Library.Unloaded then return end
    for _, early in ipairs({ true, false }) do
        local changes = {}
        for track in pairs(tracks) do
            if track.Early == early then
                local width, scale = track.Width, track.Scale
                track:Measure()
                local moved = math.abs(track.Width - width)
                if moved < 1 and track.Scale ~= scale and not now then
                    track.Width = width
                    if next(resting) == nil then
                        task.delay(0.12, function()
                            for waiting in pairs(resting) do resized[waiting] = true end
                            resting = {}
                            answerResized()
                        end)
                    end
                    resting[track] = true
                elseif moved > 0.01 then
                    table.insert(changes, track.Read(track.Width))
                else
                    track.Width = width
                end
            end
        end
        for _, change in ipairs(changes) do change() end
    end
end

-- Follows the width of `inst`: `read` is given it, unscaled, and returns what to do about it.
function Host:Track(inst, read, early)
    local track = setmetatable({ Inst = inst, Read = read, Early = early == true, W = self.W }, Track)
    inst:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if resting[track] or not track.Width then return end
        if self.Scope.hidden then -- a closed tab: nobody sees it, so it waits until the tab opens
            self.Late = self.Late or {}
            self.Late[track] = true
            return
        end
        if next(resized) == nil then task.defer(answerResized, false) end
        resized[track] = true
    end)
    if self.Building then
        table.insert(self.Tracks, track)
    else
        track:Measure()
        read(track.Width)()
    end
end

-- The tab opened: what changed its width while it was closed is answered before it is seen.
function Host:CatchUp()
    local waiting, late = self.Waiting, self.Late
    self.Waiting = nil
    for _, draw in ipairs(waiting or {}) do draw() end
    if not late then return end
    self.Late = nil
    for _ = 1, 2 do -- twice, because a field gets its width from its row's
        for track in pairs(late) do resized[track] = true end
        answerResized(true)
    end
end

-- Runs `draw` before the next frame, or when the tab opens if nobody can see it now.
function Host:Shown(draw)
    if self.Scope.hidden then
        self.Waiting = self.Waiting or {}
        table.insert(self.Waiting, draw)
    else
        task.defer(draw)
    end
end

-- Can anybody see this tab right now? Changes made out of sight need no animation.
function Host:Seen()
    return self.Built and not self.Scope.hidden and self.W.Holder.Visible
end

Container = {}
Container.__index = function(self, key)
    local method = Container[key]
    if method ~= nil then return method end
    local host = rawget(self, "Host")
    if not VIEW_FIELDS[key] or not host or host.Built then return nil end
    host:Build()
    return rawget(self, key)
end

function newContainer(W, host)
    return setmetatable({ W = W, Host = host, Order = 0 }, Container)
end

function Container:Mount(build) self.Host:Mount(build) end

-- The object a script gets back for a control.
function Container:Control(state)
    if self.W.Found and state.Type ~= "Label" and state.Type ~= "Stats" then table.insert(self.W.Found, { state, self }) end
    return setmetatable(state, self.Host.Meta)
end

function Container:NextOrder()
    self.Order += 1
    return self.Order
end

function stackLayout(frame, padding)
    return New("UIListLayout", {
        Padding = UDim.new(0, padding),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, frame)
end

function bindTooltip(W, target, getText)
    target.MouseEnter:Connect(function()
        local text = getText()
        if text and text ~= "" then W:ShowTooltip(target, text) end
    end)
    target.MouseLeave:Connect(function() W:HideTooltip(target) end)
end

-- A named field: the name to its left where both fit on one line, above it where they don't. `need` says how
-- wide the field has to be. Returns the function that looks again, for when either changes.
function FieldRow(container, holder, label, field, need)
    local width, put = 0, PropertyCache()
    local function fit()
        if width == 0 then return end
        local name, room = textWidth(label.Text, 13, Enum.Font.GothamMedium) * 1.04 + 12, width
        local wants = need()
        local beside = name + wants <= room
        -- Short ones are all as wide, so the fields of a card end up under each other.
        local wide = math.floor(beside and math.min(room - name, math.max(wants, room * 0.52, 104)) or room)
        put(holder, "Size", UDim2.new(1, 0, 0, beside and L.RowHeight or L.RowHeight + 22))
        put(label, "Size", beside and UDim2.new(1, -wide - 8, 1, 0) or UDim2.new(1, 0, 0, 18))
        put(field, "AnchorPoint", Vector2.new(1, 1))
        put(field, "Position", UDim2.fromScale(1, 1))
        put(field, "Size", UDim2.new(0, wide, 0, L.RowHeight))
        return wide
    end
    container.Host:Track(holder, function(now)
        width = now
        return fit
    end)
    return fit
end

-- A row with the label on the left and, on the right, the element's own control and whatever keycaps and
-- colour orbs are added to it. The control sits in the row by itself until something joins it; then the
-- two share a strip, and the label gives up width as the strip grows.
function AccessoryRow(container, order, words) -- `words`: only text, which stands closer until something joins it
    local row = New("Frame", {
        Name = "Row",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, words and 22 or L.RowHeight),
        LayoutOrder = order,
    })
    local label = Themed(Text(row, {
        Name = "Label",
        FontFace = FONT_MEDIUM,
        TextSize = 13,
        RichText = true,
        Size = UDim2.new(1, -10, 1, 0),
        ZIndex = 2,
    }), { TextColor3 = "TextSecondary" })
    local view = { Row = row, Label = label }
    local control, strip

    function view.SetControl(inst, width)
        control = inst
        inst.AnchorPoint, inst.Position = Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5)
        inst.Parent = row
        label.Size = UDim2.new(1, -width - 10, 1, 0)
    end

    function view.Strip()
        if strip then return strip end
        if words then row.Size = UDim2.new(1, 0, 0, L.RowHeight) end
        strip = New("Frame", {
            Name = "Accessories",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            ZIndex = 3,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5),
        }, strip)
        if control then
            control.AnchorPoint, control.Position = Vector2.zero, UDim2.new()
            control.Parent = strip
        end
        strip.Parent = row
        container.Host:Track(strip, function(width)
            return function() label.Size = UDim2.new(1, -width - 6, 1, 0) end
        end)
        return strip
    end
    return view
end

-- `view()` is the element's AccessoryRow once it is built.
function attachAccessories(element, container, view)
    local function strip() return view().Strip() end
    function element:AddKeyPicker(idx, info)
        Elements.KeyPicker(container, strip, element, idx, info)
        return element
    end
    function element:AddColorPicker(idx, info)
        Elements.ColorPicker(container, strip, element, idx, info)
        return element
    end
end

-------------------------------------------------------------------------------------------------------
-- Groupbox: a card with a title and the element stack.
-------------------------------------------------------------------------------------------------------
local function CardHeader(parent, title, icon)
    local header = New("Frame", {
        Name = "Header",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 20),
        LayoutOrder = 1,
    }, parent)
    -- The icon a script gave, else the one that fits the title, else a bead of light.
    local own = resolveIcon(icon)
    local spot = not own and sheetIcon(icon, title)
    local textX = 13
    if own or spot then
        local image = Themed(New("ImageLabel", {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.fromOffset(16, 16),
            BackgroundTransparency = 1,
            Image = own or sheet(),
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = 3,
        }, header), { ImageColor3 = "Accent" })
        if spot then image.ImageRectOffset, image.ImageRectSize = spot, Vector2.new(ICON_CELL, ICON_CELL) end
        textX = 24
    else
        local bead = Themed(New("Frame", {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(4, 13),
            ZIndex = 3,
        }, header), { BackgroundColor3 = "Accent" })
        Corner(bead, 2)
    end
    local label = Themed(Text(header, {
        Text = title,
        TextSize = 14,
        Position = UDim2.fromOffset(textX, 0),
        Size = UDim2.new(1, -textX, 1, 0),
        ZIndex = 3,
    }), { TextColor3 = "TextPrimary" })
    return header, label
end

-- The card stacks its own content: its material is all corner, gradient and stroke, which no layout moves.
local function newCard(column, name, order)
    local card = New("Frame", {
        Name = name,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = order,
    }, column)
    CardMaterial(card, L.CardRadius)
    New("UIPadding", {
        PaddingTop = UDim.new(0, L.CardPadding),
        PaddingBottom = UDim.new(0, L.CardPadding),
        PaddingLeft = UDim.new(0, L.CardPadding),
        PaddingRight = UDim.new(0, L.CardPadding),
    }, card)
    stackLayout(card, 9)
    return card, card
end

function newGroupbox(W, host, getColumn, title, icon, order, visible, collapsed, fixed)
    local groupbox = newContainer(W, host)
    groupbox.Name = title
    local key, card, fold = string.format("%s/%s/%s", W.Info.Title, tostring(host.Name), title), nil, nil
    while host[key] do key ..= "+" end -- another card of that name is kept apart
    host[key] = true
    groupbox.Visible = visible ~= false
    groupbox.Collapsed = collapsed == true
    if Prefs.Folds[key] ~= nil and not fixed then groupbox.Collapsed = Prefs.Folds[key] end
    -- Folds the card to its header, or opens it. What the player did with a click is kept for next time.
    function groupbox:SetCollapsed(value, instant)
        if self.Collapsed == (value == true) then return end
        self.Collapsed = value == true
        if fold then fold(instant == true or not host:Seen()) end
    end
    function groupbox:SetVisible(value)
        self.Visible = value
        if card then card.Visible = value end
    end
    host:Mount(function()
        local body
        card, body = newCard(nil, "Groupbox_" .. title, order)
        card.Visible = groupbox.Visible
        local header, label = CardHeader(body, title, icon)
        local turn
        if not fixed then
            label.Size -= UDim2.fromOffset(22, 0)
            local mark
            turn, mark = FoldMark(header, 3, "TextMuted")
            mark.Position = UDim2.new(1, -7, 0.5, 0)
        end
        local content = New("Frame", {
            Name = "Content",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 3,
        }, body)
        stackLayout(content, L.ElementGap)
        groupbox.Card, groupbox.Frame = card, content
        local layout, gap = content:FindFirstChildOfClass("UIListLayout"), body:FindFirstChildOfClass("UIListLayout")
        local full, spring = 0, nil
        function fold(instant)
            local open = groupbox.Collapsed and 0 or 1
            if turn then turn(open == 1, instant) end
            if not spring then
                -- The space above the content folds with it.
                gap.Padding = UDim.new()
                New("UIPadding", { PaddingTop = UDim.new(0, 9) }, content)
                spring = Spring(Feel.Move, 1, 1 - open, function(part)
                    content.Visible = part > 0
                    content.ClipsDescendants = part < 1
                    content.AutomaticSize = part < 1 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
                    content.Size = UDim2.new(1, 0, 0, part < 1 and math.floor(part * full + 0.5) or 0)
                end, 0.002)
            end
            if instant then return spring:Snap(open) end
            content.Visible = true
            full = layout.AbsoluteContentSize.Y / W.Scale.Scale + 9
            spring:Set(open)
        end
        if groupbox.Collapsed then content.Visible = false end
        if turn then
            turn(not groupbox.Collapsed, true)
            -- Out to the card's edges, and down to where the first control's own reach begins.
            local hit = New("TextButton", { Name = "Fold", BackgroundTransparency = 1, Position = UDim2.fromOffset(-L.CardPadding, -L.CardPadding), Size = UDim2.new(1, L.CardPadding * 2, 1, L.CardPadding + 6), ZIndex = 4 }, header)
            hit.MouseButton1Click:Connect(function()
                groupbox:SetCollapsed(not groupbox.Collapsed)
                Prefs.Folds[key] = if groupbox.Collapsed == (collapsed == true) then nil else groupbox.Collapsed
                savePrefs()
                playSound(groupbox.Collapsed and "ToggleOff" or "ToggleOn")
            end)
        end
        card.Parent = getColumn()
    end)
    return groupbox
end

-------------------------------------------------------------------------------------------------------
-- Tabbox: a card whose header is a segmented glass track; a liquid plate slides between the segments.
-------------------------------------------------------------------------------------------------------
function newTabbox(W, host, getColumn, order)
    local tabbox = setmetatable({ Tabs = {}, ActiveTab = nil, Name = "Tabbox" }, host.Meta)
    local track, body, lensTrack, lens
    local trackWidth = 0

    local function segmentGeometry(index)
        local inner = trackWidth - 6
        local width = inner / math.max(1, #tabbox.Tabs)
        return 3 + (index - 1) * width, width
    end

    local function relayout(instant)
        for i, tab in ipairs(tabbox.Tabs) do
            local button = rawget(tab, "Button")
            if button then
                local x, width = segmentGeometry(i)
                button.Position = UDim2.fromOffset(x, 0)
                button.Size = UDim2.new(0, width, 1, 0)
            end
        end
        local active = tabbox.ActiveTab
        if active then
            local x, width = segmentGeometry(table.find(tabbox.Tabs, active))
            lens.length = width
            lens:SetTarget(x)
            if instant then lens:Snap() end
        end
    end
    local function snapLayout() relayout(true) end

    host:Mount(function()
        local card
        card, body = newCard(nil, "Tabbox", order)
        track = New("Frame", {
            Name = "Segments",
            Size = UDim2.new(1, 0, 0, L.RowHeight),
            LayoutOrder = 1,
        }, body)
        FieldMaterial(track, 9)
        lensTrack = New("Frame", {
            Name = "Lens",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, 3),
            Size = UDim2.new(0, 0, 1, -6),
            ZIndex = 3,
        }, track)
        lens = LiquidMover(lensTrack, ChosenPlate(lensTrack, 7, 3, false, true), {
            Axis = "X", Width = 0, MaxStretch = 16, StretchPerSpeed = 0.04,
            Squash = 2, PressX = 0, PressY = 0,
        })
        tabbox.Card = card
        card.Parent = getColumn()
        host:Track(track, function(width)
            trackWidth = width
            return snapLayout
        end)
    end)

    function tabbox:AddTab(name)
        local tab = newContainer(W, host)
        tab.Name, tab.Tabbox = name, tabbox

        function tab:Show()
            if tabbox.ActiveTab == tab then return end
            tabbox.ActiveTab = tab
            playSound("Tab")
            if not track then return end
            for _, other in ipairs(tabbox.Tabs) do
                if rawget(other, "Frame") then
                    other.Frame.Visible = other == tab
                    Tween(other.Label, Motion.Hover, { TextColor3 = other == tab and Glass.TextPrimary or Glass.TextMuted })
                end
            end
            relayout(false)
        end

        table.insert(tabbox.Tabs, tab)
        if not tabbox.ActiveTab then tabbox.ActiveTab = tab end
        host:Mount(function()
            local content = New("Frame", {
                Name = "Tab_" .. name,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 3,
                Visible = tabbox.ActiveTab == tab,
            }, body)
            stackLayout(content, L.ElementGap)
            tab.Frame = content
            tab.Button = New("TextButton", {
                Name = name,
                BackgroundTransparency = 1,
                ZIndex = 4,
            }, track)
            tab.Label = Themed(Text(tab.Button, {
                Text = name,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Center,
                Position = UDim2.fromOffset(4, 0),
                Size = UDim2.new(1, -8, 1, 0),
                ZIndex = 5,
            }), { TextColor3 = function() return tabbox.ActiveTab == tab and Glass.TextPrimary or Glass.TextMuted end })
            tab.Button.MouseButton1Click:Connect(function() tab:Show() end)
            if not host.Building then relayout(true) end
        end)
        return tab
    end

    return tabbox
end

-------------------------------------------------------------------------------------------------------
-- Dependency boxes: containers that only show while other elements hold given values.
-------------------------------------------------------------------------------------------------------
function Container:AddDependencyBox()
    local parent, order = self, self:NextOrder()
    local box = newContainer(self.W, self.Host)
    box.Dependencies, box.Within = {}, self

    -- Every control change re-checks every box (a slider does it on each step of a drag), so the frame is
    -- only touched when the answer actually flips.
    local shown = nil
    local frame
    self:Mount(function()
        frame = New("Frame", {
            Name = "DependencyBox",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = order,
            Visible = shown ~= false,
        }, parent.Frame)
        stackLayout(frame, L.ElementGap)
        box.Frame = frame
    end)

    function box:SetupDependencies(dependencies)
        box.Dependencies = dependencies
        box:Update()
    end

    function box:Update()
        local visible = true
        for _, dependency in ipairs(box.Dependencies) do
            local element, expected = dependency[1], dependency[2]
            local value = element and element.Value
            if typeof(value) == "table" then value = value[expected] and expected end -- one pick of several
            if element and value ~= expected then
                visible = false
                break
            end
        end
        if visible ~= shown then
            shown, box.Hidden = visible, not visible
            if frame then frame.Visible = visible end
        end
    end

    table.insert(Library.DependencyBoxes, box)
    return box
end

function Library:UpdateDependencyBoxes()
    if self._changed then self._changed() end -- SaveManager listens here for its autosave
    for _, box in ipairs(self.DependencyBoxes) do box:Update() end
end

-------------------------------------------------------------------------------------------------------
-- Label
-------------------------------------------------------------------------------------------------------
function Container:AddLabel(first, second)
    local idx, info
    if typeof(first) == "table" then
        info = first
    elseif typeof(second) == "table" then
        idx, info = first, second
    else
        info = { Text = first, DoesWrap = second }
    end

    local Label = self:Control({ Type = "Label", Text = info.Text or "" })
    local order, visible = self:NextOrder(), true
    local textInst, row
    self:Mount(function()
        if info.DoesWrap then
            textInst = Themed(Text(nil, {
                Name = "Label",
                Text = Label.Text,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                RichText = true,
                TextWrapped = true,
                TextTruncate = Enum.TextTruncate.None,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LineHeight = 1.15,
                LayoutOrder = order,
            }), { TextColor3 = "TextSecondary" })
            Label.Instance = textInst
        else
            row = AccessoryRow(self, order, true)
            textInst = row.Label
            textInst.Text = Label.Text
            Label.Instance = row.Row
        end
        if not visible then Label.Instance.Visible = false end
        Label.Instance.Parent = self.Frame
    end)
    if not info.DoesWrap then attachAccessories(Label, self, function() return row end) end

    function Label:SetText(text)
        Label.Text = text
        if textInst then textInst.Text = text end
    end

    function Label:SetVisible(value)
        visible = value
        if textInst then Label.Instance.Visible = value end
    end

    if idx then Library.Labels[idx] = Label end
    return Label
end

-------------------------------------------------------------------------------------------------------
-- Stats: names on the left, their numbers on the right, and a row of pixels under each number. The longest
-- row is the best one, or a full one where the script says what full is. Several changes in one go are drawn
-- once, only what is different is written, and nothing is while nobody can see it.
-------------------------------------------------------------------------------------------------------
function Container:AddStats(first, second)
    local idx, info = nil, first
    if typeof(first) ~= "table" then idx, info = first, second end
    info = info or {}
    local host, W = self.Host, self.W
    local Stats = self:Control({ Type = "Stats", Text = info.Text, Values = {} })
    local rows, added, lines = {}, 0, {}
    local order, visible, queued, wide = self:NextOrder(), true, false, 0
    local put = PropertyCache()
    local frame, title

    local function line(i) -- the row's labels and bars, made as they are needed
        local made = lines[i]
        if made then return made end
        made = {
            Name = Themed(Text(frame, { Name = "Name", FontFace = FONT_MEDIUM, TextSize = 13 }), { TextColor3 = "TextSecondary" }),
            Value = Themed(Text(frame, { Name = "Value", TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.None }), { TextColor3 = "TextPrimary" }),
        }
        lines[i] = made
        return made
    end
    local function dark(made) -- no bar
        if made.Rest then made.Rest(0, 0, 1, 0, 0) end
        if made.Bar then made.Bar(0, 0, 1, 0, 0) end
    end

    local function draw()
        queued = false
        if not frame or not frame.Parent or Library.Unloaded then return end
        local y, best = 0, info.Max or 0
        if Stats.Text then
            title = title or Themed(Text(frame, { Name = "Title", FontFace = FONT_MEDIUM, TextSize = 12, Size = UDim2.new(1, 0, 0, 16) }), { TextColor3 = "TextMuted" })
            y = 24
        end
        if title then
            put(title, "Text", Stats.Text or "")
            put(title, "Visible", Stats.Text ~= nil)
        end
        for _, row in ipairs(rows) do best = math.max(best, row.Amount or 0) end
        if info.Sort ~= false and not info.Max then
            table.sort(rows, function(a, b)
                local x, z = a.Amount or -math.huge, b.Amount or -math.huge
                if x == z then return a.Added < b.Added end
                return x > z
            end)
        end
        local cells = math.clamp(math.floor(wide / 10), 1, Looks.BAR_CELLS)
        for i, row in ipairs(rows) do
            local made = line(i)
            local number, unit = row.Shown:match("^([%d%.,%-]+)([^%d<>&]+)$")
            local room = textWidth(row.Shown, 13, Enum.Font.GothamBold) + 6
            put(made.Name, "Text", row.Name)
            put(made.Name, "Position", UDim2.fromOffset(0, y))
            put(made.Name, "Size", UDim2.new(1, -room - 8, 0, 17))
            put(made.Value, "RichText", number ~= nil)
            put(made.Value, "Text", if number then number .. '<font transparency="0.35">' .. unit .. "</font>" else row.Shown)
            put(made.Value, "Position", UDim2.new(1, -room, 0, y))
            put(made.Value, "Size", UDim2.fromOffset(room, 17))
            local bar = row.Amount and info.Bars ~= false
            if bar then
                local lit = best > 0 and row.Amount > 0 and math.clamp(math.floor(cells * row.Amount / best + 0.5), 1, cells) or 0
                if info.Max then
                    made.Rest = made.Rest or Looks.Bar(frame, 2, "TextMuted", put)
                    made.Rest(y + 21, cells, cells, wide, 0.78)
                end
                made.Bar = made.Bar or Looks.Bar(frame, 3, solidAccent, put)
                made.Bar(y + 21, lit, cells, wide, info.Max and 0 or math.min(0.6, (i - 1) * 0.2))
            else
                dark(made)
            end
            y += bar and 33 or 25
        end
        for i, made in ipairs(lines) do
            put(made.Name, "Visible", i <= #rows)
            put(made.Value, "Visible", i <= #rows)
            if i > #rows then dark(made) end
        end
        put(frame, "Size", UDim2.new(1, 0, 0, math.max(0, y - 8)))
        put(frame, "Visible", visible and y > 0)
    end

    local function changed()
        if queued or not frame then return end
        queued = true
        host:Shown(draw)
    end

    self:Mount(function()
        frame = New("Frame", { Name = "Stats", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = order }, self.Frame)
        Stats.Instance = frame
        host:Track(frame, function(width)
            wide = width
            return draw
        end)
        Shape.Bind(frame, changed) -- another text size needs other widths
    end)

    -- Sets one row, and adds it the first time. A number gets a bar and the suffix; a text is shown as it is.
    -- `shown` is what to write in place of the number, and no amount takes the row away.
    function Stats:Set(name, amount, shown)
        name = tostring(name)
        local at
        for i, row in ipairs(rows) do if row.Name == name then at = i end end
        Stats.Values[name] = amount
        if amount == nil then
            if at then table.remove(rows, at) end
            return changed()
        end
        local number = typeof(amount) == "number" and amount == amount and math.abs(amount) < math.huge and amount or nil
        shown = tostring(shown or (number and math.floor(number * 100 + 0.5) / 100 .. (info.Suffix or "")) or amount)
        local row = rows[at]
        if not row then
            added += 1
            row = { Name = name, Added = added }
            table.insert(rows, row)
        elseif row.Amount == number and row.Shown == shown then
            return
        end
        row.Amount, row.Shown = number, shown
        changed()
    end
    function Stats:Remove(name) Stats:Set(name) end
    function Stats:Clear()
        rows = {}
        table.clear(Stats.Values)
        changed()
    end
    function Stats:SetText(text)
        Stats.Text = text
        changed()
    end
    function Stats:SetVisible(value)
        visible = value
        changed()
    end

    if idx then Library.Labels[idx] = Stats end
    return Stats
end

-------------------------------------------------------------------------------------------------------
-- Divider: two hairlines drawing in toward a small glass diamond.
-------------------------------------------------------------------------------------------------------
local function buildDivider(parent, order)
    local row = New("Frame", {
        Name = "Divider",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 10),
        LayoutOrder = order,
    }, parent)
    for side = 0, 1 do
        local line = Themed(New("Frame", {
            AnchorPoint = Vector2.new(side, 0.5),
            Position = UDim2.new(side, 0, 0.5, 0),
            Size = UDim2.new(0.5, -9, 0, 1),
            BackgroundTransparency = 0.55,
        }, row), { BackgroundColor3 = "Rim" })
        New("UIGradient", {
            Rotation = side == 0 and 0 or 180,
            Transparency = Ramp(0, 1, 1, 0.3),
        }, line)
    end
    local dot = Themed(New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(4, 4),
        BackgroundTransparency = 0.15,
    }, row), { BackgroundColor3 = "Accent" })
    Corner(dot, 1)
end

function Container:AddDivider()
    local order = self:NextOrder()
    self:Mount(function() buildDivider(self.Frame, order) end)
end

-------------------------------------------------------------------------------------------------------
-- Button: a glass key. Pixels come up at its ends when it is pointed at, it fills with the accent while it is
-- held, dips under the finger, sends a pulse of light through itself, and a
-- DoubleClick button asks for a second press while a fuse burns down underneath.
-------------------------------------------------------------------------------------------------------
local CONFIRM_WINDOW = 1.6
-- What each state of a button looks like. One the player painted keeps its paint in all of them.
local ButtonLook = {}
Looks.Button = ButtonLook -- Customize has buttons too
function ButtonLook.Color(button)
    if Looks.Painted.Buttons then return Color3.new(1, 1, 1) end
    return button.Risky and not button.Disabled and Glass.Danger or Glass.LensTint
end
function ButtonLook.Clear(button)
    if button.Disabled then return 0.95 end
    return Looks.Painted.Buttons and 0.15 or button.Risky and 0.82 or 0.83
end
function ButtonLook.Rim(button) return button.Disabled and 0.9 or button.Risky and 0.55 or 0.76 end
function ButtonLook.Light(button) return button.Risky and Glass.Danger or Glass.Accent end
function ButtonLook.Text(button) return button.Risky and Looks.RiskyText() or Glass.TextPrimary end

function Container:AddButton(first, second)
    local info
    if typeof(first) == "table" then
        info = first
    elseif typeof(second) == "table" then
        info = second
    else
        info = { Text = first, Func = second }
    end

    local W, host = self.W, self.Host
    local order = self:NextOrder()
    local strip
    self:Mount(function()
        strip = New("Frame", {
            Name = "Buttons",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, L.RowHeight),
            LayoutOrder = order,
        }, self.Frame)
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8),
        }, strip)
    end)

    local buttons, hidden = {}, {}
    -- Width is shared between the buttons that are actually showing, so hiding one lets the rest
    -- expand to fill the strip instead of leaving a gap.
    local function relayout()
        local count = 0
        for _, button in ipairs(buttons) do
            if not hidden[button] then count += 1 end
        end
        for _, button in ipairs(buttons) do
            local holder = not hidden[button] and rawget(button, "Holder")
            if holder then holder.Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0) end
        end
        strip.Visible = count > 0
    end

    local function makeButton(buttonInfo)
        local Button = self:Control({
            Type = "Button",
            Text = buttonInfo.Text or "Button",
            Func = buttonInfo.Func or buttonInfo.Callback,
            Disabled = buttonInfo.Disabled == true,
            Risky = buttonInfo.Risky == true,
            DoubleClick = buttonInfo.DoubleClick == true,
            Tooltip = buttonInfo.Tooltip,
        })
        local place = #buttons + 1
        local label, rim, armedToken, paintDisabled

        local function build()
            local holder = Themed(New("TextButton", {
                Name = "Button",
                LayoutOrder = place,
                ClipsDescendants = true,
                Visible = not hidden[Button],
            }), {
                BackgroundColor3 = function() return ButtonLook.Color(Button) end,
                BackgroundTransparency = function() return ButtonLook.Clear(Button) end,
            })
            Shape.Corner(holder, 9, "ButtonCorner", 9)
            Themed(New("UIGradient", {
                Transparency = Ramp(0, 0, 1, 0.2),
            }, holder), paintBinding("Buttons", 90))
            rim = Themed(Shape.Border(holder), { Color = Button.Risky and "Danger" or "Rim" })

            label = Themed(Text(holder, {
                Text = Button.Text,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Center,
                Size = UDim2.new(1, -12, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                ZIndex = 4,
            }), { TextColor3 = function() return ButtonLook.Text(Button) end })
            function paintDisabled()
                label.TextTransparency = Button.Disabled and 0.55 or 0
                rim.Transparency = ButtonLook.Rim(Button)
                Tween(holder, Motion.Now, { BackgroundColor3 = ButtonLook.Color(Button), BackgroundTransparency = ButtonLook.Clear(Button) }) -- over what its own press has started
            end
            paintDisabled()

            -- The pixels at both ends, made the first time it is pointed at.
            local grain
            local function light(on)
                if not grain and on then
                    grain = Looks.Grain(holder, 3, holder.AbsoluteSize.X / W.Scale.Scale - 8, 25, 328, Looks.ENDS, { ImageColor3 = function() return ButtonLook.Light(Button) end })
                    if not grain then return end
                    grain.AnchorPoint, grain.Position, grain.Size = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.new(1, -8, 0, 25)
                    grain.ImageTransparency = 1
                end
                if grain then Tween(grain, on and Motion.Hover or Motion.Leave, { ImageTransparency = on and Looks.Faint(0.1) or 1 }) end
            end
            local pointedAt, held = false, false
            local function hold(on)
                if on == held or (on and Looks.Painted.Buttons) then return end
                held = on
                -- Two, because the pointer leaving starts another for the second, which ends all that one does.
                Tween(holder, Motion.Hover, { BackgroundColor3 = on and ButtonLook.Light(Button) or ButtonLook.Color(Button) })
                Tween(holder, Motion.Hover, { BackgroundTransparency = on and 0 or ButtonLook.Clear(Button) - (pointedAt and 0.1 or 0) })
                Tween(label, Motion.Hover, { TextColor3 = on and onAccent() or ButtonLook.Text(Button) })
                if grain then grain.ImageColor3 = on and onAccent() or ButtonLook.Light(Button) end
            end

            -- Only a pressed button needs a scale, and only a waiting DoubleClick one a fuse: the strip that
            -- burns down until its second press.
            local fuse, give
            local function press(depth)
                if not give then
                    if depth == 0 then return end
                    local scale = New("UIScale", {}, holder)
                    give = Spring(Feel.Quick, Feel.Give, 0, function(value) scale.Scale = 1 - value * 0.035 end, 0.004)
                end
                give:Set(depth)
                if depth == 1 then give.velocity += 20 end -- the quickest click still shows
            end

            local function disarm()
                armedToken = nil
                label.Text = Button.Text
                Tween(label, Motion.Hover, { TextColor3 = ButtonLook.Text(Button) })
                Tween(fuse, Motion.Exit, { Size = UDim2.new(0, 0, 0, 2) })
            end

            holder.MouseEnter:Connect(function()
                local tip = Button.Disabled and buttonInfo.DisabledTooltip or Button.Tooltip
                if not Button.Disabled then
                    pointedAt = true
                    Tween(holder, Motion.Hover, { BackgroundTransparency = ButtonLook.Clear(Button) - 0.1 })
                    Tween(rim, Motion.Hover, { Transparency = 0.15, Color = ButtonLook.Light(Button) })
                    light(true)
                    playSound("Hover")
                end
                if tip and tip ~= "" then W:ShowTooltip(holder, tip) end
            end)
            holder.MouseLeave:Connect(function()
                pointedAt = false
                hold(false)
                Tween(holder, Motion.Leave, { BackgroundTransparency = ButtonLook.Clear(Button) })
                Tween(rim, Motion.Leave, { Transparency = ButtonLook.Rim(Button), Color = Button.Risky and Glass.Danger or Glass.Rim })
                light(false)
                press(0)
                W:HideTooltip(holder)
            end)
            holder.MouseButton1Down:Connect(function()
                if Button.Disabled then return end
                press(1)
                hold(true)
            end)
            holder.MouseButton1Up:Connect(function()
                press(0)
                hold(false)
            end)
            holder.MouseButton1Click:Connect(function()
                if Button.Disabled then return end
                Pulse(holder, 3)
                playSound(Button.Risky and "Close" or "Press")
                if Button.DoubleClick and not buttonInfo.Confirm and not armedToken then
                    local token = {}
                    armedToken = token
                    label.Text = "Click again to confirm"
                    Tween(label, Motion.Hover, { TextColor3 = Glass.Warning })
                    fuse = fuse or Themed(New("Frame", {
                        Name = "Fuse",
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, 0),
                        ZIndex = 4,
                    }, holder), { BackgroundColor3 = "Warning" })
                    fuse.Size = UDim2.new(1, 0, 0, 2)
                    Tween(fuse, TweenInfo.new(CONFIRM_WINDOW, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
                    task.delay(CONFIRM_WINDOW, function()
                        if armedToken == token then disarm() end
                    end)
                    return
                end
                if armedToken then disarm() end
                if buttonInfo.Confirm then
                    return W:Ask({ Title = Button.Text, Text = buttonInfo.Confirm, Buttons = { "Cancel", { Text = Button.Text, Risky = Button.Risky, Primary = true, Func = Button.Func } } }, holder)
                end
                Library:SafeCallback(Button.Func)
            end)
            Button.Holder = holder
            holder.Parent = strip
            relayout()
        end

        function Button:SetText(text)
            Button.Text = text
            if label and not armedToken then label.Text = text end
        end
        function Button:SetDisabled(disabled)
            Button.Disabled = disabled
            if label then paintDisabled() end
        end
        function Button:SetVisible(visible)
            -- Buttons share one horizontal strip, so hiding a sub-button must not take its siblings
            -- with it; the strip itself only disappears once every button in it is hidden.
            hidden[Button], Button.Visible = not visible or nil, visible
            if label then
                Button.Holder.Visible = visible
                relayout()
            end
        end
        function Button:AddButton(a, b)
            local subInfo = typeof(a) == "table" and a or (typeof(b) == "table" and b or { Text = a, Func = b })
            return makeButton(subInfo)
        end

        table.insert(buttons, Button)
        host:Mount(build)
        return Button
    end

    return makeButton(info)
end
end
