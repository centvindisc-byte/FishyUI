-------------------------------------------------------------------------------------------------------
-- Tabs
--
-- The sidebar lists tabs; each tab opens a drawer of sub-tabs, one per groupbox or tabbox on its page.
-- Clicking a sub-tab glides the page to that card, and scrolling the page moves the sub-tab bead along.
-- A tab can be pulled to another place (a finger holds it for a moment first): it stays on the pointer, the others
-- make way, the list scrolls at its ends, and the order is there again next time. Pulled away from the list and let
-- go there, it goes back to where it was.
-- The open tab and its cards lie on one piece of glass, which glides from tab to tab. A script can put tabs in groups
-- with a heading (Group), and a badge on one (Badge).
-------------------------------------------------------------------------------------------------------
function Build.Tabs(W)
    local Window, Sidebar, Content, DragLayer, Scale = W.Window, W.Sidebar, W.Content, W.DragLayer, W.Scale
    local PAD = L.SidebarPad
    local TabDrag -- the lifted tab, if any
    local All = {} -- every tab in its order; Window.Tabs has those that aren't hidden
    -- Tabs of a group stand together, where the first of them is.
    local grouped = false
    local function together(list)
        if not grouped then return list end
        local out, taken = {}, {}
        for _, tab in ipairs(list) do
            if not tab.Group then
                table.insert(out, tab)
            elseif not taken[tab.Group] then
                taken[tab.Group] = true
                for _, other in ipairs(list) do if other.Group == tab.Group then table.insert(out, other) end end
            end
        end
        return out
    end
    local function shownTabs()
        All = together(All)
        local list = {}
        for _, tab in ipairs(All) do if tab.Visible then table.insert(list, tab) end end
        return list
    end
    -- Puts something before the first whose number is higher.
    local function place(list, item, order)
        drop(list, item)
        item.Rank = order
        local at = #list + 1
        for i = #list, 1, -1 do if list[i].Rank > order then at = i end end
        table.insert(list, at, item)
    end

    ---------------------------------------------------------------------------------------------------
    -- Active-tab lens and drop slot
    ---------------------------------------------------------------------------------------------------
    local IndicatorTrack = New("Frame", {
        Name = "Indicator",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, L.TabHeight),
        Visible = false,
        ZIndex = 6,
    }, Sidebar)
    -- As tall as the open tab with its cards. The tab's own part, at the top, is lit, and has the arrow.
    local Body = Themed(New("Frame", {
        Name = "Body", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 0.93, ZIndex = 5,
    }, IndicatorTrack), { BackgroundColor3 = "LensTint" })
    Corner(Body, L.TabRadius)
    GlassEdge(Body, L.TabRadius, 8)
    local Head = ChosenPlate(Body, L.TabRadius, 6)
    Head.AnchorPoint, Head.Position = Vector2.new(0.5, 0), UDim2.fromScale(0.5, 0)
    local tileSize = Library.IsMobile and 28 or 24
    LitTile(Head, 7, tileSize, tileSize, tileSize / 4 + 1).Position = UDim2.new(0, L.RailX, 0.5, 0)
    local fold, Arrow = FoldMark(Head, 8, "TextSecondary")
    Arrow.Visible = false

    local Indicator = LiquidMover(IndicatorTrack, Body, Springs.TabLens)
    -- Its height is that of the lists that are open. While one closes and the next one opens it is that of both, so
    -- the glass takes what it holds along.
    local renderLens, snapLens, putHead = Indicator.Render, Indicator.Snap, PropertyCache()
    local function measure()
        local open = 0
        for _, tab in ipairs(Window.Tabs) do
            if not (TabDrag and TabDrag.tab == tab) then open += tab.Mover.drawer end
        end
        open = math.floor(open + 0.5)
        Indicator.length = L.TabHeight + open
        putHead(Head, "Size", UDim2.new(1, 0, 1, -open))
    end
    function Indicator.Render()
        measure()
        renderLens()
    end
    function Indicator:Snap()
        measure()
        snapLens(self)
    end
    Indicator:SetTarget(function()
        local tab = Window.ActiveTab
        if not tab then return 0 end
        -- While the active tab is carried, the lens waits in the gap where it will land.
        return if TabDrag and TabDrag.tab == tab then tab.SlotY else tab.Entry.Position.Y.Offset
    end)

    local function light()
        local tab = Window.ActiveTab
        local on = tab ~= nil and tab.Visible and W.Shape ~= "up"
        if IndicatorTrack.Visible ~= on then IndicatorTrack.Visible = on end
    end

    -- The gap a carried tab will land in; built the first time a tab is picked up.
    local SlotBody, SlotRim, DropSlot
    local function buildDropSlot()
        if DropSlot then return end
        local SlotTrack = New("Frame", {
            Name = "DropSlot",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, L.TabHeight),
            ZIndex = 5,
        }, Sidebar)
        SlotBody = Themed(New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ZIndex = 5,
        }, SlotTrack), { BackgroundColor3 = "LensTint" })
        Corner(SlotBody, L.TabRadius)
        SlotRim = Themed(New("UIStroke", { Transparency = 1 }, SlotBody), { Color = "Rim" })
        DropSlot = LiquidMover(SlotTrack, SlotBody, Springs.Slot)
        DropSlot:SetTarget(function() return TabDrag and TabDrag.tab.SlotY or 0 end)
    end

    ---------------------------------------------------------------------------------------------------
    -- Layout
    ---------------------------------------------------------------------------------------------------
    local function drawerHeight(tab)
        if not tab.Open or #tab.Sections == 0 then return 0 end
        return L.DrawerPadTop + #tab.Sections * L.SubHeight + L.DrawerPadBottom
    end

    local function beadY(index)
        return L.DrawerPadTop + (index - 1) * L.SubHeight + (L.SubHeight - L.BeadHeight) / 2
    end

    -- A tab's way to its place: down the list, or along the bar, and how far its drawer is open. A new place taken up
    -- on the way keeps the speed it had.
    local function newMover(tab)
        local mover = { Whole = true, at = 0, speed = 0, to = 0, drawer = 0, pace = 0, drawerTo = 0 }
        function mover:Step(dt)
            if TabDrag and TabDrag.tab == tab then return false end -- in the hand
            self.at, self.speed = Animator.Solve(self.at, self.speed, self.to, Feel.Move, 1, dt)
            self.drawer, self.pace = Animator.Solve(self.drawer, self.pace, self.drawerTo, Feel.Move, 1, dt)
            if math.abs(self.at - self.to) + math.abs(self.drawer - self.drawerTo) > 0.3 or math.abs(self.speed) + math.abs(self.pace) > 6 then return true end
            self.at, self.speed, self.drawer, self.pace = self.to, 0, self.drawerTo, 0
            return false
        end
        local put = PropertyCache()
        function mover:Render()
            if TabDrag and TabDrag.tab == tab then return end
            local at = math.floor(self.at + 0.5)
            if W.Shape == "up" then return put(tab.Entry, "Position", UDim2.fromOffset(at, 0)) end
            put(tab.Entry, "Position", UDim2.new(0.5, 0, 0, at))
            if not tab.Drawer then return end -- a heading
            local drawer = math.floor(self.drawer + 0.5)
            put(tab.Drawer, "Size", UDim2.new(1, 0, 0, drawer))
            put(tab.Entry, "Size", UDim2.new(1, 0, 0, L.TabHeight + drawer))
        end
        function mover:Go(at, drawer, animate)
            self.to, self.drawerTo = at, drawer
            if animate and (self.at ~= at or self.drawer ~= drawer) then return Animator.Wake(self) end
            self.at, self.speed, self.drawer, self.pace = at, 0, drawer, 0
        end
        function mover:Fresh() put = PropertyCache() end -- something else has placed it
        return mover
    end

    -- What a tab needs above it when it starts a group: its heading, or only a line between the two.
    local function lead(tab, before)
        if not grouped or W.Shape == "up" or tab.Group == (before and before.Group) then return 0 end
        if W.Slim or W.Phone then return before and L.GroupLine or 0 end
        if not tab.Group then return L.GroupLine end
        return L.GroupHeight + (before and 4 or 0)
    end
    -- `rooms`: where the headings end, by their group, or by the tab for one that starts a stretch without a group.
    local Heads = {}
    local function layoutHeads(rooms, animate)
        for key, head in pairs(Heads) do
            if not rooms[key] then head.Entry.Visible, head.Fresh = false, true end
        end
        for key, bottom in pairs(rooms) do
            local head = Heads[key]
            if not head then
                head = { Fresh = true, Entry = Themed(Text(Sidebar, {
                    Name = "Heading", FontFace = FONT_MEDIUM, TextSize = 11, AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(1, -22, 0, L.GroupHeight), ZIndex = 10,
                }), { TextColor3 = "TextMuted" }) }
                head.Mover = newMover(head)
                Heads[key] = head
            end
            local words = typeof(key) == "string" and not W.Slim and not W.Phone
            if not words and not head.Line then
                head.Line = Themed(New("Frame", { Name = "Line", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 0.85, ZIndex = 10 }, head.Entry), { BackgroundColor3 = "Rim" })
            end
            head.Entry.Text = words and key or ""
            if head.Line then head.Line.Visible = not words end
            local moves = animate and not head.Fresh
            head.Mover:Go(words and bottom - L.GroupHeight or bottom - math.floor((L.GroupHeight + L.GroupLine + L.TabGap) / 2), 0, moves)
            if not moves then head.Mover:Render() end
            head.Fresh, head.Entry.Visible = false, true
        end
    end

    local canvasHeight = nil
    -- A list that goes on further down fades out where it ends. Not over a sidebar or a window painted in colors of its own.
    local More = Themed(New("Frame", { Name = "More", AnchorPoint = Vector2.new(0, 1), Visible = false, ZIndex = 14 }, W.Main), {
        BackgroundColor3 = function() return Looks.WindowFoot():Lerp(Glass.Deep, Glass.CardFill * 0.84) end,
    })
    Shape.Corner(More, 10, "CardCorner", 12)
    New("UIGradient", { Rotation = 90, Transparency = Ramp(0, 1, 0.7, 0.12, 1, 0) }, More)
    local putMore = PropertyCache()
    function W.FadeTabs()
        local place, size = Sidebar.Position.Y.Offset, Sidebar.Size.Y.Offset
        local left = W.Shape ~= "up" and canvasHeight and canvasHeight + PAD - (W.Holder.Size.Y.Offset + size - PAD) - Sidebar.CanvasPosition.Y / Scale.Scale or 0
        local on = left > 1 and not Looks.Painted.Sidebar and Looks.Foot.BackgroundTransparency() ~= 1
        putMore(More, "Visible", on)
        if not on then return end
        putMore(More, "BackgroundTransparency", 1 - math.min(1, math.ceil(left / 4) / 6))
        putMore(More, "Position", UDim2.new(0, 8, 1, place + size))
        putMore(More, "Size", UDim2.fromOffset(L.SidebarWidth - 8, 34))
    end
    Sidebar:GetPropertyChangedSignal("CanvasPosition"):Connect(function() W.FadeTabs() end)
    W.Holder:GetPropertyChangedSignal("Size"):Connect(function() W.FadeTabs() end)

    -- Stacks tabs with each open drawer pushing the rest down. A `floating` tab (being carried) keeps a
    -- tab-height gap reserved but its entry is left where it is.
    local barTile -- under the open tab's icon, in the bar of an upright phone
    local barStep = 0 -- how wide a tab of the bar is
    local function layoutBar(animate, order)
        local wide = W.Holder.Size.X.Offset + Sidebar.Size.X.Offset - PAD * 2 -- as W.Arrange set it: reading it back would lay the window out again
        local count = #Window.Tabs
        barStep = math.floor(count <= 5 and wide / math.max(1, count) or math.max(56, wide / 5.5)) -- half of the next one shows that there are more
        for i, tab in ipairs(order or Window.Tabs) do
            tab.SlotY = (i - 1) * barStep
            tab.Entry.AnchorPoint, tab.Entry.Size = Vector2.zero, UDim2.new(0, barStep, 1, 0)
            tab.Mover:Go(tab.SlotY, 0, animate)
            if not animate then tab.Mover:Render() end
        end
        Sidebar.CanvasSize = UDim2.fromOffset(count * barStep + PAD * 2, 0)
        canvasHeight = count * barStep
        local at = table.find(order or Window.Tabs, Window.ActiveTab)
        if not at then
            if barTile then barTile.Visible = false end
            return
        end
        if not barTile then barTile = LitTile(Sidebar, 5, 44, 27) end
        barTile.Visible = true
        local spot = { Position = UDim2.fromOffset(math.floor((at - 0.5) * barStep), 19) }
        if animate then Tween(barTile, Motion.Move, spot) else barTile.Position = spot.Position end
        if TabDrag then return end
        -- The open tab is kept in sight.
        local scroll = { CanvasPosition = Vector2.new(math.clamp((at - 0.5) * barStep - wide / 2, 0, math.max(0, count * barStep - wide)) * Scale.Scale, 0) }
        if animate then Tween(Sidebar, Motion.Move, scroll) else Sidebar.CanvasPosition = scroll.CanvasPosition end
    end

    local function layout(animate, order)
        if W.Shape == "up" then
            if grouped then layoutHeads({}) end
            W.FadeTabs()
            return layoutBar(animate, order)
        end
        local y, before, rooms = 0, nil, {}
        for _, tab in ipairs(order or Window.Tabs) do
            local room = lead(tab, before)
            if room > 0 then rooms[tab.Group or tab] = y + room end
            y += room
            before = tab
            local mover, drawer = tab.Mover, drawerHeight(tab)
            tab.SlotY = y
            -- A tab already resting where it belongs is left alone.
            if mover.to ~= y or mover.drawerTo ~= drawer or not animate then
                mover:Go(y, drawer, animate)
                if not animate then mover:Render() end
            end
            y += L.TabHeight + drawer + L.TabGap
        end
        local canvas = math.max(0, y - L.TabGap)
        if canvas ~= canvasHeight then
            canvasHeight = canvas
            Sidebar.CanvasSize = UDim2.fromOffset(0, canvas + PAD * 2)
        end
        if grouped then layoutHeads(rooms, animate) end
        local open = Window.ActiveTab
        local lists = open ~= nil and #open.Sections > 0 and not W.Flat and not (TabDrag and TabDrag.tab == open)
        if Arrow.Visible ~= lists then Arrow.Visible = lists end
        if lists then fold(open.Open, not animate) end
        if animate then Indicator:Wake(0.7) else Indicator:Snap() end
        W.FadeTabs()
    end

    -- A tab's badge: a word or a number at its end, or a dot, which is also what is left of it on an icon alone. The
    -- open tab shows none.
    local function dressBadge(tab)
        local value, tag = tab.Badge, tab.Tag
        local up = W.Shape == "up"
        local narrow = up or W.Slim
        local words = value and value ~= true and not narrow and tostring(value)
        local wide = words and math.clamp(math.ceil(textWidth(words, 10, Enum.Font.GothamBold) * 1.08) + 12, 18, 64) or 0
        if not up then tab.Label.Size = UDim2.new(1, -(L.LabelX + math.max(W.Phone and 20 or 28, wide + 16)), 1, 0) end
        if not value then
            if tag then tag.Visible = false end
            return
        end
        if not tag then
            tag = Themed(Text(tab.Button, { Name = "Badge", TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 12 }), { TextColor3 = solidAccent, BackgroundColor3 = "Accent" })
            tab.Tag, tab.TagCorner = tag, Corner(tag, 6)
        end
        tag.Text, tag.BackgroundTransparency = words or "", words and 0.82 or 0
        tab.TagCorner.CornerRadius = UDim.new(0, words and 6 or 2)
        tag.AnchorPoint = words and Vector2.new(1, 0.5) or Vector2.new(0.5, 0.5)
        tag.Size = words and UDim2.fromOffset(wide, 16) or UDim2.fromOffset(6, 6)
        tag.Position = if words then UDim2.new(1, -8, 0.5, 0) elseif up then UDim2.new(0.5, 11, 0, 11) elseif W.Slim then UDim2.new(0, L.RailX + 10, 0.5, -9) else UDim2.new(1, -16, 0.5, 0)
        tag.Visible = tab ~= Window.ActiveTab
    end

    -- `new`: a tab just added has nothing in flight, so what already looks right is left alone.
    local function paintTab(tab, new)
        local on = tab == Window.ActiveTab
        local function ease(inst, property, value)
            if not new or inst[property] ~= value then Tween(inst, Motion.Hover, { [property] = value }) end
        end
        ease(tab.Label, "TextColor3", on and Glass.TextPrimary or Glass.TextSecondary)
        tab.Label.FontFace = on and Fonts.Bold or Fonts.Medium
        ease(tab.Mark, tab.MarkColor, on and onAccent() or Glass.Glyph)
        if tab.MarkLine then ease(tab.MarkLine, "Transparency", on and 1 or 0.35) end
        if tab.Tag then dressBadge(tab) end
        ease(tab.Button, "BackgroundTransparency", 1)
    end

    -- Drawer effects carry a per-tab token so delayed steps from an earlier open/close never land on top
    -- of a newer one when a tab is clicked quickly.
    local function openDrawer(tab)
        tab.Open = true
        tab.EffectToken += 1
        local token = tab.EffectToken
        tab.BuildDrawer()
        for i, section in ipairs(tab.Sections) do
            local label = section.Label
            label.TextTransparency = 1
            label.Position = UDim2.fromOffset(L.LabelX + 8, 0)
            task.delay(0.06 + i * 0.035, function()
                if tab.EffectToken ~= token then return end
                Tween(label, Motion.Enter, { TextTransparency = 0, Position = UDim2.fromOffset(L.LabelX, 0) })
            end)
        end
    end

    local function closeDrawer(tab)
        tab.Open = false
        tab.EffectToken += 1
        if not tab.Bead then return end
        for _, section in ipairs(tab.Sections) do
            Tween(section.Label, Motion.Exit, { TextTransparency = 1, Position = UDim2.fromOffset(L.LabelX, 0) })
        end
    end

    -- The pages lie one above the other in the order of their tabs, as one strip: the open page leaves the way the
    -- new one comes from. In the bar of an upright phone they lie side by side. The new page's columns follow a little
    -- behind it, the right one last. Another tab opened on the way takes the strip as it lies and the speed it has.
    local pager = { Whole = true, at = 0, speed = 0, lag = 0, lagSpeed = 0, strip = {}, put = PropertyCache() } -- `at`: how far the open page is from its place
    local function slidePages(old, new, way)
        local flat, full = W.Shape == "up", W.Holder.Size.Y.Offset + Content.Size.Y.Offset
        if flat ~= pager.flat then pager:Finish() end
        pager.flat, pager.full = flat, flat and W.Holder.Size.X.Offset or full
        local strip, shift, seen = pager.strip, nil, false
        for i, page in ipairs(strip) do -- it is still on its way out: turned around
            if page.Tab == new then
                shift, seen = page.At, true
                table.remove(strip, i)
                break
            end
        end
        if not shift then
            -- The page further down starts where the cards of the one above it end.
            local above = way > 0 and old or new
            shift = way * (flat and pager.full or math.min(full, above and above.Tall or full))
        end
        for _, page in ipairs(strip) do page.At -= shift end
        if old then table.insert(strip, { Tab = old, At = -shift }) end
        pager.new, pager.way, pager.at = new, way, pager.at + shift
        pager.lag, pager.lagSpeed = seen and 0 or 1, 0
        if #strip < 2 then pager.put = PropertyCache() end
        pager:Render()
        Animator.Wake(pager)
    end
    function pager:Step(dt)
        self.at, self.speed = Animator.Solve(self.at, self.speed, 0, Feel.Move, 1, dt)
        self.lag, self.lagSpeed = Animator.Solve(self.lag, self.lagSpeed, 0, Feel.Glide, 1, dt)
        if math.abs(self.at) > 0.4 or self.lag > 0.01 or math.abs(self.speed) > 8 then return true end
        self.at, self.speed, self.lag, self.lagSpeed = 0, 0, 0, 0
        return false
    end
    function pager:Place(tab, at, left, right)
        local put = self.put
        put(tab.Page, "Position", self.flat and UDim2.fromOffset(at, 0) or UDim2.fromOffset(0, at))
        if self.flat or W.Phone or not tab.Left or not left then return end
        put(tab.Left, "Position", UDim2.fromOffset(0, left))
        put(tab.Right, "Position", UDim2.new(0.5, L.ColumnGap / 2, 0, right))
    end
    function pager:Render()
        if not self.new then return end
        local at, lag = math.floor(self.at + 0.5), self.way * self.lag
        self:Place(self.new, at, math.floor(lag * 14 + 0.5), math.floor(lag * 40 + 0.5))
        for i = #self.strip, 1, -1 do
            local page = self.strip[i]
            if math.abs(at + page.At) >= self.full - 1 or self.at == 0 then
                page.Tab.Page.Visible = false
                self:Place(page.Tab, 0, 0, 0)
                table.remove(self.strip, i)
            else
                self:Place(page.Tab, at + page.At)
            end
        end
    end
    function pager:Finish() -- there at once
        self.at, self.speed, self.lag, self.lagSpeed = 0, 0, 0, 0
        self:Render()
    end

    local function selectSection(tab, section, instant)
        local previous = tab.ActiveSection
        if previous == section then return end
        tab.ActiveSection = section
        if not tab.Bead then return end -- the drawer is drawn from this when it is built
        if previous then Tween(previous.Label, Motion.Hover, { TextColor3 = Glass.TextMuted }) end
        tab.Bead:SetTarget(beadY(section.Index))
        if instant then
            section.Label.TextColor3 = Glass.TextPrimary
            tab.Bead:Snap()
        else
            Tween(section.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
        end
    end

    ---------------------------------------------------------------------------------------------------
    -- Rearranging tabs
    ---------------------------------------------------------------------------------------------------
    -- How far the list is scrolled, and what a tab's place in it is in the window's own coordinates.
    local function scrolled()
        local at = Sidebar.CanvasPosition
        return (W.Shape == "up" and at.X or at.Y) / Scale.Scale
    end
    local function slotInWindow(slot)
        local place = Sidebar.Position
        if W.Shape == "up" then return Vector2.new(place.X.Offset + PAD + slot - scrolled(), W.Holder.Size.Y.Offset + place.Y.Offset + PAD) end
        return Vector2.new(place.X.Offset + PAD, place.Y.Offset + PAD + slot - scrolled())
    end

    local function showDropSlot(visible)
        if not DropSlot then return end
        if visible then DropSlot:Snap() end
        Tween(SlotBody, visible and Motion.Enter or Motion.Exit, { BackgroundTransparency = visible and 0.94 or 1 })
        Tween(SlotRim, visible and Motion.Enter or Motion.Exit, { Transparency = visible and 0.55 or 1 })
    end

    -- Which place the carried tab is nearest to, measured among the others laid out without it, so the answer doesn't
    -- flicker as the gap opens and closes.
    local function slotFor(at, others)
        local place, before = 0, nil
        for i, tab in ipairs(others) do
            place += lead(tab, before)
            before = tab
            local size = if W.Shape == "up" then barStep else L.TabHeight + L.TabGap + drawerHeight(tab)
            if at < place + size / 2 then return i end
            place += size
        end
        return #others + 1
    end

    -- A tab stays in its group, and one that is none of a group doesn't come between those that are.
    local function allowed(tab, slot, others)
        if not grouped then return slot end
        local first, last
        for i, other in ipairs(others) do
            if tab.Group and other.Group == tab.Group then first, last = first or i, i end
        end
        if first then return math.clamp(slot, first, last + 1) end
        while others[slot - 1] and others[slot] and others[slot].Group and others[slot].Group == others[slot - 1].Group do slot += 1 end
        return slot
    end

    -- The tab in the hand. It is on the pointer for as long as it is held, and goes to its place on a spring with the
    -- speed it was let go at.
    local Carrier = { Whole = true, x = 0, y = 0, vx = 0, vy = 0 }
    function Carrier:Step(dt)
        local drag = TabDrag
        if not drag then return false end
        local tab, up = drag.tab, W.Shape == "up"
        if drag.releasing then
            local home = slotInWindow(tab.SlotY)
            self.x, self.vx = Animator.Solve(self.x, self.vx, home.X, Feel.Move, 1, dt)
            self.y, self.vy = Animator.Solve(self.y, self.vy, home.Y, Feel.Move, 1, dt)
            if math.abs(home.X - self.x) + math.abs(home.Y - self.y) > 0.4 or math.abs(self.vx) + math.abs(self.vy) > 8 then return true end
            drag.releasing()
            return false
        end
        self.x, self.y = drag.start.X + drag.dx, drag.start.Y + drag.dy

        -- Held near an end of the list, it scrolls: the nearer, the faster.
        local place = Sidebar.Position
        local room = up and W.Holder.Size.X.Offset + Sidebar.Size.X.Offset or W.Holder.Size.Y.Offset + Sidebar.Size.Y.Offset
        room -= PAD * 2
        local at = (up and self.x - place.X.Offset or self.y - place.Y.Offset) - PAD
        local size, most = up and barStep or L.TabHeight, math.max(0, (canvasHeight or 0) - room)
        local push = if at < 16 then at - 16 elseif at + size > room - 16 then at + size - room + 16 else 0
        local before = scrolled()
        local now = math.clamp(before + math.clamp(push * 12, -520, 520) * dt, 0, most)
        local scrolls = push ~= 0 and math.abs(now - before) > 0.01
        if scrolls then Sidebar.CanvasPosition = (up and Vector2.new(now, 0) or Vector2.new(0, now)) * Scale.Scale end

        -- Well away from the list it isn't being put anywhere, and the list closes again as it was.
        local away = up and math.abs(drag.dy) > 90 or not up and self.x - place.X.Offset > 144
        local others = table.clone(drag.first)
        drop(others, tab)
        local slot = away and drag.slot0 or allowed(tab, slotFor(at + now, others), others)
        if slot ~= drag.slot then
            drag.slot = slot
            table.insert(others, slot, tab)
            drag.order = others
            layout(true, others)
            playSound("Tick")
        end
        return scrolls
    end
    -- Landing hands the entry back to the sidebar, so a tab that just landed is left where the sidebar put it.
    function Carrier:Render()
        if not TabDrag then return end
        TabDrag.tab.Entry.Position = UDim2.fromOffset(math.floor(self.x + TabDrag.width / 2 + 0.5), math.floor(self.y + 0.5))
        Indicator:Wake(0.1)
        if DropSlot then DropSlot:Wake(0.1) end
    end

    local function beginTabDrag(tab)
        if TabDrag then return end
        W:ClosePopup()
        W:HideTooltip()
        local up, wasOpen = W.Shape == "up", tab.Open
        if wasOpen then
            tab.Open = false
            tab.EffectToken += 1
        end
        if tab.Bead then
            for _, section in ipairs(tab.Sections) do section.Label.TextTransparency = 1 end
        end
        local start = slotInWindow(up and tab.Entry.Position.X.Offset or tab.Entry.Position.Y.Offset)
        local width = up and barStep or Sidebar.Size.X.Offset - PAD * 2
        TabDrag = { tab = tab, width = width, wasOpen = wasOpen, start = start, dx = 0, dy = 0, first = table.clone(Window.Tabs), order = Window.Tabs, began = os.clock() }
        TabDrag.slot0 = table.find(Window.Tabs, tab)
        TabDrag.slot = TabDrag.slot0
        Carrier.x, Carrier.y, Carrier.vx, Carrier.vy = start.X, start.Y, 0, 0

        tab.Entry.Parent, tab.Entry.AnchorPoint = DragLayer, Vector2.new(0.5, 0)
        tab.Entry.Size = UDim2.fromOffset(width, up and Sidebar.Size.Y.Offset - PAD * 2 or L.TabHeight)
        tab.Drawer.Size = UDim2.new(1, 0, 0, 0)
        tab.Entry.Position = UDim2.fromOffset(start.X + width / 2, start.Y)

        tab.EntryScale = tab.EntryScale or New("UIScale", { Scale = 1 }, tab.Entry)
        tab.LiftShadow = tab.LiftShadow or GlassShadow(tab.Entry, 14, 1, 8)
        Tween(tab.EntryScale, Motion.Enter, { Scale = L.LiftScale })
        Tween(tab.LiftShadow, Motion.Enter, { ImageTransparency = 0.35 })
        tab.LiftRim = tab.LiftRim or Themed(New("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 1,
        }, tab.Button), { Color = "Rim" })
        Tween(tab.LiftRim, Motion.Enter, { Transparency = 0.35 })
        Tween(tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
        Tween(tab.Mark, Motion.Hover, { [tab.MarkColor] = Glass.Accent }) -- its tile stays behind
        -- Solid while it is carried, or the names it passes over show through its own.
        tab.Button.BackgroundColor3 = glassAt(0.3)
        Tween(tab.Button, Motion.Press, { BackgroundTransparency = 0.04 })
        Indicator:SetPressed(false)
        Sidebar.ScrollingEnabled = false
        if not up then
            buildDropSlot()
            if Window.ActiveTab ~= tab then showDropSlot(true) end
        end
        playSound("Lift")
        layout(true)
        Animator.Wake(Carrier)
    end

    -- Lets go of the carried tab. `instant` lands it at once; `back` puts everything where it was.
    local function endTabDrag(instant, speed, back)
        local drag = TabDrag
        if not drag then return end
        local tab = drag.tab
        if back then
            drag.order = drag.first
            layout(true, drag.order)
        end

        local function land()
            if TabDrag ~= drag then return end
            TabDrag = nil
            local changed = false
            for i, other in ipairs(drag.order) do changed = changed or Window.Tabs[i] ~= other end
            Window.Tabs = drag.order
            local at = 0
            for i, other in ipairs(All) do -- the hidden ones stay where they are
                if other.Visible then
                    at += 1
                    All[i] = drag.order[at]
                end
            end

            tab.Entry.Parent, tab.Entry.AnchorPoint = Sidebar, W.Shape == "up" and Vector2.zero or Vector2.new(0.5, 0)
            tab.Mover:Fresh()
            tab.Mover:Go(tab.SlotY, 0)
            tab.Mover:Render()
            Tween(tab.EntryScale, Motion.Move, { Scale = 1 })
            Tween(tab.LiftShadow, Motion.Move, { ImageTransparency = 1 })
            Tween(tab.Button, Motion.Move, { BackgroundTransparency = 1 })
            task.delay(Motion.Move.Time, function()
                if not (TabDrag and TabDrag.tab == tab) then tab.Button.BackgroundColor3 = Glass.LensTint end
            end)
            Tween(tab.LiftRim, Motion.Move, { Transparency = 1 })
            showDropSlot(false)
            Sidebar.ScrollingEnabled = true

            if drag.wasOpen and Window.ActiveTab == tab and #tab.Sections > 0 then
                openDrawer(tab)
            end
            layout(not instant)
            for _, other in ipairs(Window.Tabs) do paintTab(other) end
            if not changed then return end
            local names = Window:GetTabOrder()
            if Window.OnTabOrderChanged then return task.spawn(Window.OnTabOrderChanged, names) end
            Prefs.TabOrder[W.Info.Title] = names
            savePrefs("TabOrder", W.Info.Title)
        end

        if instant then return land() end
        if drag.releasing then return end
        drag.releasing = land
        speed = speed / Scale.Scale
        Carrier.vx, Carrier.vy = math.clamp(speed.X, -900, 900), math.clamp(speed.Y, -900, 900)
        playSound("Drop")
        Animator.Wake(Carrier)
    end
    W.EndTabDrag = function() endTabDrag(true) end

    -- The order the player gave the tabs last time, once the script has added them all. A script that listens to
    -- OnTabOrderChanged keeps the order itself.
    local ordering = false
    local function recallOrder()
        local names = Prefs.TabOrder[W.Info.Title]
        if ordering or typeof(names) ~= "table" then return end
        ordering = true
        task.defer(function()
            ordering = false
            if not Library.Unloaded and not Window.OnTabOrderChanged and not Window.Ordered then Window:_order(names) end
        end)
    end

    ---------------------------------------------------------------------------------------------------
    -- Tabs
    ---------------------------------------------------------------------------------------------------
    -- Every call that adds a tab takes a table, or its name, icon, description and place.
    local function asInfo(name, icon, description, order)
        if typeof(name) == "table" then return name end
        return { Name = name, Icon = icon, Description = description, Order = order }
    end
    -- Nobody sees the tab now.
    local function sleep(tab)
        tab.Own.Scope.hidden = true
        if tab.ActiveSubTab then tab.ActiveSubTab.Own.Scope.hidden = true end
    end
    -- With no tab open the first one opens, unless the script does that itself.
    local function openAny()
        task.defer(function()
            local tab = Window.Tabs[1]
            if tab and not Window.ActiveTab and not Library.Unloaded then tab:Show() end
        end)
    end
    -- After a change to who shows, or in which order.
    local function reorder()
        Window.Tabs = shownTabs()
        W.RefillPill()
        light()
        layout(true)
    end

    -- What cards go on: a page, or the part of one that a sub-tab shows. `list` puts a card on the tab's own list.
    local function newSheet(Tab, list)
        local host, LeftColumn, RightColumn = Tab.Own, nil, nil
        host:Mount(function()
            local Columns = New("Frame", {
                Name = "Columns",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 2,
            }, not Tab.ParentTab and Tab.Frame or nil)
            local function column(side)
                local frame = New("Frame", {
                    Name = side,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                }, Columns)
                New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, frame)
                return frame
            end
            LeftColumn, RightColumn = column("Left"), column("Right")
            Tab.Columns, Tab.Left, Tab.Right, Tab.Sides = Columns, LeftColumn, RightColumn, { LeftColumn, RightColumn }
            W.ArrangeColumns(Tab)
        end)
        Tab.Groupboxes = {}

        local function columnOf(side)
            local right = side == 2 or typeof(side) == "string" and side:lower() == "right"
            return function() return right and RightColumn or LeftColumn end
        end
        local function cardInfo(side, name, icon, visible, collapsed, fixed)
            return { Side = side, Name = name, IconName = icon, Visible = visible, Collapsed = collapsed, DisableCollapsing = fixed }
        end

        function Tab:AddGroupbox(info)
            local groupbox = newGroupbox(W, host, columnOf(info.Side), Tab:NextOrder(), info, Tab.Groupboxes)
            list(groupbox.Name, groupbox)
            return groupbox
        end
        function Tab:AddLeftGroupbox(...) return Tab:AddGroupbox(cardInfo(1, ...)) end
        function Tab:AddRightGroupbox(...) return Tab:AddGroupbox(cardInfo(2, ...)) end

        function Tab:AddTabbox(info)
            info = info or {}
            local tabbox = newTabbox(W, host, columnOf(info.Side), Tab:NextOrder(), info)
            local section = list(info.Name or "Tabbox", tabbox)
            if info.Name then return tabbox end
            local addTab, relist = tabbox.AddTab, tabbox.Relist
            local function retitle() -- without a name of its own it goes by those of its tabs
                local names = {}
                for _, tab in ipairs(tabbox.Tabs) do if tab.Visible then table.insert(names, tab.Name) end end
                section.Title = table.concat(names, " / ")
                if section.Label then section.Label.Text = section.Title end
            end
            function tabbox.Relist()
                retitle()
                relist()
            end
            function tabbox:AddTab(...)
                local tab, key = addTab(tabbox, ...)
                retitle()
                return tab, key
            end
            return tabbox
        end
        function Tab:AddLeftTabbox(name) return Tab:AddTabbox({ Side = 1, Name = name }) end
        function Tab:AddRightTabbox(name) return Tab:AddTabbox({ Side = 2, Name = name }) end

        -- The box a script can put over a page: a card with a rim in its tone, and its sign on a tile.
        local lastWarning, notice -- notice: its parts, built when first used
        local function showWarning(warning)
            local function tone() return if lastWarning.IsNormal then solidAccent() else Glass.Warning end
            if not notice then
                if warning.Visible == false then return end
                local box = New("Frame", {
                    Name = "WarningBox",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 1,
                    Visible = false,
                }, Tab.Frame)
                Themed(CardMaterial(box, L.CardRadius), { Color = tone, Transparency = function() return 0.6 end })
                -- The words stack in a frame of their own: a list lays out every child, and the sign stands beside it.
                local words = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, box)
                Pad(words, 52, 11, 14, 12)
                stackLayout(words, 2)
                local tile = Themed(New("Frame", {
                    Name = "Tile", BackgroundTransparency = 0.8, Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(28, 28), ZIndex = 3,
                }, box), { BackgroundColor3 = tone })
                Corner(tile, 8)
                notice = { Box = box, Tile = tile }
                notice.Title = Themed(Text(words, { TextSize = 14, Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 1 }), { TextColor3 = "TextPrimary" })
                notice.Text = Themed(Text(words, {
                    FontFace = FONT_MEDIUM,
                    TextSize = 13,
                    RichText = true,
                    TextWrapped = true,
                    TextTruncate = Enum.TextTruncate.None,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 2,
                }), { TextColor3 = "TextSecondary" })
            end
            local sign = if warning.IsNormal then "info" else "triangle-alert"
            if notice.Name ~= sign then
                notice.Name = sign
                if notice.Sign then notice.Sign:Destroy() end
                notice.Sign = Symbol(notice.Tile, sign, nil, 17, 4)
                if notice.Sign then
                    notice.Sign.Position = UDim2.fromScale(0.5, 0.5)
                    Themed(notice.Sign, { ImageColor3 = tone })
                else -- the pictures are not there
                    notice.Sign = Themed(Text(notice.Tile, { Text = warning.IsNormal and "i" or "!", TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 4 }), { TextColor3 = tone })
                end
                notice.Tile.BackgroundColor3 = tone()
                notice.Box:FindFirstChildOfClass("UIStroke").Color = tone()
            end
            notice.Box.Visible = warning.Visible ~= false
            notice.Title.Text = warning.Title or "Notice"
            notice.Text.Text = warning.Text or ""
        end

        function Tab:UpdateWarningBox(warning)
            local queued = lastWarning ~= nil
            lastWarning = merge(lastWarning or {}, warning) -- what this one leaves out stays as it was
            lastWarning.Visible = (warning or {}).Visible
            if host.Built then
                showWarning(lastWarning)
            elseif not queued then
                host:Mount(function() showWarning(lastWarning) end)
            end
        end

        function Tab:SelectSection(name)
            for _, section in ipairs(Tab.Sections) do
                if section.Name == name then
                    host:Build()
                    return Tab:_select(section)
                end
            end
        end
    end

    -- `kind`: "Key" for a page of one card, "Custom" for an empty frame that the script fills.
    local function addTab(kind, ...)
        local info = asInfo(...)
        local name, icon, description = tostring(info.Name or "Tab"), info.Icon, info.Description
        W.EndTabDrag()

        -- What the page holds is built the first time the tab is opened (see 10_containers.lua).
        local host = newHost(W)
        host.Name = name
        local Tab = newContainer(W, host)
        host.Owner, Tab.Own = Tab, host
        Tab.Name, Tab.Description = name, description
        Tab.Sections, Tab.Open, Tab.EffectToken, Tab.SlotY = {}, false, 0, 0
        local parts = not kind and info.SubTabs == true -- it holds sub-tabs
        local function isActive() return Window.ActiveTab == Tab end

        -----------------------------------------------------------------------------------------------
        -- Sidebar entry
        -----------------------------------------------------------------------------------------------
        local Entry = New("Frame", {
            Name = "Tab_" .. name,
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, L.TabHeight),
            ZIndex = 10,
        }, Sidebar)

        -- The button is also the plate that lights up under the pointer and while the tab is carried.
        local Button = Themed(New("TextButton", {
            Name = "Button",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, L.TabHeight),
            ZIndex = 10,
        }, Entry), { BackgroundColor3 = "LensTint" })

        Corner(Button, L.TabRadius)

        local function markColor() return isActive() and onAccent() or Glass.Glyph end
        Tab.IconImage = Symbol(Button, icon, name, L.IconSize + 2, 11)
        if Tab.IconImage then
            Tab.IconImage.Position = UDim2.new(0, L.RailX, 0.5, 0)
            Themed(Tab.IconImage, { ImageColor3 = markColor })
            Tab.Mark, Tab.MarkColor = Tab.IconImage, "ImageColor3"
        else
            -- Its first letter in a line like the icons', which the open tab's own tile takes the place of.
            Tab.MarkTile = New("Frame", {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, L.RailX, 0.5, 0),
                Size = UDim2.fromOffset(17, 17),
                BackgroundTransparency = 1,
                ZIndex = 11,
            }, Button)
            Corner(Tab.MarkTile, 5)
            Tab.MarkLine = Themed(New("UIStroke", { Thickness = 1.4 }, Tab.MarkTile), { Color = "Glyph", Transparency = function() return isActive() and 1 or 0.35 end })
            Tab.Mark, Tab.MarkColor = Themed(Text(Tab.MarkTile, {
                Text = Looks.Initial(name), TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
                Size = UDim2.fromScale(1, 1), ZIndex = 12,
            }, true), { TextColor3 = markColor }), "TextColor3"
        end

        Tab.Label = Themed(Text(Button, {
            Name = "Label",
            Text = name,
            TextSize = 14,
            Position = UDim2.fromOffset(L.LabelX, 0),
            Size = UDim2.new(1, -(L.LabelX + 28), 1, 0),
            ZIndex = 11,
        }), {
            TextColor3 = function() return isActive() and Glass.TextPrimary or Glass.TextSecondary end,
            FontFace = function() return isActive() and Fonts.Bold or Fonts.Medium end,
        })

        local Drawer = New("Frame", {
            Name = "Drawer",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Position = UDim2.fromOffset(0, L.TabHeight),
            Size = UDim2.new(1, 0, 0, 0),
            ZIndex = 10,
        }, Entry)
        Tab.Entry, Tab.Button, Tab.Drawer = Entry, Button, Drawer
        Tab.Fold = function() end -- turned the arrow each tab had; the open tab's turns by itself now
        if (info.Group or "") ~= "" then Tab.Group, grouped = tostring(info.Group), true end
        -- `value`: a word, a number, or true for a dot; nothing takes it away.
        function Tab:SetBadge(value)
            Tab.Badge = value ~= "" and value or nil
            dressBadge(Tab)
        end
        if info.Badge then Tab:SetBadge(info.Badge) end

        -----------------------------------------------------------------------------------------------
        -- Page: header, warning box, two columns of cards
        -----------------------------------------------------------------------------------------------
        local Page, Scroller
        local programmaticScroll, about = 0, nil
        -- What the page's header says. A script can have it say something else for as long as it wants: no title is its own.
        function Tab:_info(title, text)
            host:Build()
            if not title then
                local sub = Tab.ActiveSubTab
                title, text = Tab.Name, sub and sub.Description or Tab.Description
            end
            local label = Tab.PageTitle
            local more = text and text ~= ""
            label.Text = title
            if W.Phone then return W.PlaceTitle(Tab) end
            label.Position = UDim2.fromOffset(L.PagePadding + 4, more and 9 or 0)
            -- Clears the header buttons (customize, minimise) on the right.
            label.Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, more and 24 or L.PageHeaderHeight)
            if more and not about then
                about = Themed(Text(label.Parent, {
                    FontFace = FONT_MEDIUM,
                    TextSize = 12,
                    Position = UDim2.fromOffset(L.PagePadding + 4, 33),
                    Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, 16),
                    ZIndex = 6,
                }), { TextColor3 = "TextMuted" })
            end
            if about then about.Text = more and text or "" end
        end
        host:Mount(function()
            Page = New("Frame", {
                Name = "Page_" .. name,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Visible = Window.ActiveTab == Tab,
                ZIndex = 5,
            })
            local PageHeader = New("Frame", {
                Name = "Header",
                BackgroundTransparency = 1,
                Active = true,
                Size = UDim2.new(1, 0, 0, L.PageHeaderHeight),
                ZIndex = 5,
            }, Page)
            W:BindDrag(PageHeader)
            Tab.PageTitle = Themed(Text(PageHeader, {
                Name = "Title",
                TextSize = 20,
                ZIndex = 6,
            }), { TextColor3 = "TextPrimary" })
            Tab:_info()
            Tab.Page = Page
            if kind == "Custom" then
                Tab.Container = New("Frame", {
                    BackgroundTransparency = 1, Position = UDim2.fromOffset(0, L.PageHeaderHeight), Size = UDim2.new(1, 0, 1, -L.PageHeaderHeight), ZIndex = 5,
                }, Page)
                return
            end

            Scroller = New("ScrollingFrame", {
                Name = "Scroller",
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, L.PageHeaderHeight),
                Size = UDim2.new(1, -4, 1, -L.PageHeaderHeight), -- its bar stands clear of the window's edge
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 3,
                ScrollBarImageTransparency = 0.6,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ZIndex = 5,
            }, Page)
            Themed(Scroller, { ScrollBarImageColor3 = "Glyph" })
            Pad(Scroller, L.PagePadding, 2, L.PagePadding - 4, 14)
            New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, Scroller)
            Tab.Scroller, Tab.Frame, Tab.Container = Scroller, Scroller, Page
            if kind then
                local card = Container.NewCard(Scroller, "KeyCard", 2)
                Tab.Frame, Tab.Container = card, card
            end
            if kind or parts then return end

            -- The page runs out softly at the bottom instead of being cut. Not over a window painted in a gradient,
            -- which has another color at every point.
            local foot = Themed(New("Frame", { Name = "Foot", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, -10, 0, 22), ZIndex = 9 }, Page), Looks.Foot)
            New("UIGradient", { Rotation = 90, Transparency = Ramp(0, 1, 0.5, 0.5, 1, 0.05) }, foot)

            -- Scroll spy: the sub-tab bead follows whichever card has reached the top of the page.
            Scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                if os.clock() < programmaticScroll or #Tab.Sections == 0 then return end
                -- Runs on every scrolled frame: each card's position is read once, not once per comparison.
                local top, scale = Scroller.AbsolutePosition.Y, Scale.Scale
                local current = Tab.Sections[1]
                local currentY = current.Box.Card.AbsolutePosition.Y
                for _, section in ipairs(Tab.Sections) do
                    local y = if section == Tab.Sections[1] then currentY else section.Box.Card.AbsolutePosition.Y
                    if (y - top) / scale <= 48 and y >= currentY then
                        current, currentY = section, y
                    end
                end
                selectSection(Tab, current, false)
            end)
        end)
        host.Attach = function() Page.Parent = Content end

        local function scrollTo(y)
            Tween(Scroller, Motion.Move, { CanvasPosition = Vector2.new(0, math.clamp(Scroller.CanvasPosition.Y + y, 0, math.max(0, Scroller.AbsoluteCanvasSize.Y - Scroller.AbsoluteSize.Y))) })
        end
        local function scrollToSection(section)
            programmaticScroll = os.clock() + Motion.Move.Time + 0.05
            scrollTo(section.Box.Card.AbsolutePosition.Y - Scroller.AbsolutePosition.Y - 2 * Scale.Scale)
        end

        -- Brings a card or a control into view, and rings it once so the eye finds it.
        function Tab:_reveal(inst, ring)
            if not inst or not Scroller then return end
            local at, room = inst.AbsolutePosition.Y - Scroller.AbsolutePosition.Y, Scroller.AbsoluteSize.Y
            if at < 0 or at + inst.AbsoluteSize.Y > room then scrollTo(at - room * 0.3) end
            if not ring then return end
            local mark = New("Frame", { Name = "Mark", BackgroundTransparency = 1, Position = UDim2.fromOffset(-6, -3), Size = UDim2.new(1, 12, 1, 6), ZIndex = 9 }, inst)
            Corner(mark, 8)
            local line = Themed(New("UIStroke", { Thickness = 1.5, Transparency = 1 }, mark), { Color = "Accent" })
            Tween(line, Motion.Enter, { Transparency = 0.1 })
            task.delay(1.2, function() Tween(line, Motion.Move, { Transparency = 1 }) end)
            task.delay(1.2 + Motion.Move.Time, function() mark:Destroy() end)
        end

        -----------------------------------------------------------------------------------------------
        -- Show / interaction
        -----------------------------------------------------------------------------------------------
        function Tab:Show()
            if TabDrag or Tab.Destroyed then return end
            W.Beside(true)
            W:HideTooltip()
            if Window.ActiveTab == Tab then
                if #Tab.Sections > 0 and not W.Flat then
                    if Tab.Open then closeDrawer(Tab) else openDrawer(Tab) end
                    layout(true)
                end
                return
            end

            local previous = Window.ActiveTab
            FieldDriver.Release()
            -- How far down its cards reach, read before anything moves: after a change it would lay the window out again.
            if previous and rawget(previous, "Scroller") then previous.Tall = L.PageHeaderHeight + previous.Scroller.AbsoluteCanvasSize.Y / Scale.Scale + 10 end
            host:Open()
            if Tab.ActiveSubTab then Tab.ActiveSubTab.Own:Open() end
            Window.ActiveTab = Tab
            playSound("Tab")
            for _, other in ipairs(Window.Tabs) do
                if other ~= Tab and other.Open then closeDrawer(other) end
            end
            if previous then sleep(previous) end
            light()
            slidePages(previous and previous.Host.Built and previous or nil, Tab, previous and table.find(All, Tab) < table.find(All, previous) and -1 or 1)
            Page.Visible = true -- after the strip: on a phone just turned, that puts away what was on its way out
            if #Tab.Sections > 0 and not W.Flat then
                openDrawer(Tab)
            end
            layout(true)
            if previous then
                paintTab(previous)
                W.Swing(0, pager.way * 260)
            end
            paintTab(Tab)
        end

        -- Leaves the open tab, and nothing open in its place.
        function Tab:Hide()
            if not isActive() then return end
            W.Beside(true)
            sleep(Tab)
            Window.ActiveTab = nil
            if Page then Page.Visible = false end
            FieldDriver.Release()
            if Tab.Open then closeDrawer(Tab) end
            reorder()
            paintTab(Tab)
            openAny()
        end
        function Tab:Update()
            local on = not Tab.Off
            if on == Tab.Visible and on then return end
            W.EndTabDrag()
            Tab.Visible, Entry.Visible = on, on
            if not on then
                Tab:Hide()
                pager:Finish()
            end
            if Tab.Destroyed then
                drop(All, Tab)
                if Library.Tabs[name] == Tab then Library.Tabs[name] = nil end
            end
            reorder()
            openAny()
        end
        function Tab:SetOrder(order)
            W.EndTabDrag()
            place(All, Tab, order)
            reorder()
        end
        Tab:SetTooltip(info.Tooltip)

        Button.MouseEnter:Connect(function()
            if Window.ActiveTab ~= Tab and not TabDrag then
                Tween(Button, Motion.Hover, { BackgroundTransparency = 0.94 })
                Tween(Tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
            end
        end)
        Button.MouseLeave:Connect(function()
            if TabDrag and TabDrag.tab == Tab then return end -- carried, it has a plate of its own
            Tween(Button, Motion.Leave, { BackgroundTransparency = 1 })
            if Window.ActiveTab ~= Tab then
                Tween(Tab.Label, Motion.Leave, { TextColor3 = Glass.TextSecondary })
            end
            Indicator:SetPressed(false)
        end)
        Button.MouseButton1Down:Connect(function()
            if Window.ActiveTab == Tab and not TabDrag then Indicator:SetPressed(true) end
            host:Build() -- a press is a click about to happen: have the page ready for it
        end)
        Button.MouseButton1Up:Connect(function() Indicator:SetPressed(false) end)
        Button.MouseButton1Click:Connect(function()
            -- The release that ends a carry also fires a click; that one must not switch tabs.
            if Tab.SuppressClick then
                Tab.SuppressClick = false
                return
            end
            Tab:Show()
        end)

        -- Pull it to pick it up. A finger holds it still for a moment first, or it scrolls the list; it lifts when it is
        -- ready to go. A press that slips a little and puts nothing anywhere is still a click.
        Button.InputBegan:Connect(function(input)
            if not isPointer(input) or TabDrag then return end
            Tab.SuppressClick = false
            local touch, start = input.UserInputType == Enum.UserInputType.Touch, input.Position
            local lifted, missed, ready = false, false, nil
            local function lift()
                if TabDrag or missed or Library.Unloaded or #Window.Tabs < 2 or not Tab.Visible then return end
                lifted, Tab.SuppressClick = true, true
                beginTabDrag(Tab)
            end
            if touch then ready = task.delay(L.DragHold, lift) end
            follow(input, function(position)
                local delta = position - start
                if not lifted and not missed and delta.Magnitude >= L.DragSlop then
                    if touch then missed = true else lift() end
                end
                if not lifted or not TabDrag or TabDrag.releasing then return end
                TabDrag.dx, TabDrag.dy = delta.X / Scale.Scale, delta.Y / Scale.Scale
                Animator.Wake(Carrier)
            end, function(speed, cancelled)
                if ready then pcall(task.cancel, ready) end
                if not lifted or not TabDrag then return end
                local slip = TabDrag.slot == TabDrag.slot0 and os.clock() - TabDrag.began < 0.25
                endTabDrag(slip, speed, cancelled)
                if slip and not cancelled then Tab:Show() end
            end)
        end)

        -----------------------------------------------------------------------------------------------
        -- Sections (sub-tabs)
        -----------------------------------------------------------------------------------------------
        local function buildSubTab(section)
            local SubButton = New("TextButton", {
                Name = "Sub_" .. section.Name,
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, L.DrawerPadTop + (section.Index - 1) * L.SubHeight),
                Size = UDim2.new(1, 0, 0, L.SubHeight),
                ZIndex = 11,
            }, Drawer)
            section.Label = Themed(Text(SubButton, {
                Name = "Label",
                Text = section.Title,
                FontFace = FONT_MEDIUM,
                TextSize = 13,
                TextTransparency = Tab.Open and 0 or 1,
                Position = UDim2.fromOffset(L.LabelX, 0),
                Size = UDim2.new(1, -(L.LabelX + 8), 1, 0),
                ZIndex = 12,
            }), { TextColor3 = function() return Tab.ActiveSection == section and Glass.TextPrimary or Glass.TextMuted end })

            SubButton.MouseEnter:Connect(function()
                if Tab.ActiveSection ~= section then Tween(section.Label, Motion.Hover, { TextColor3 = Glass.TextSecondary }) end
            end)
            SubButton.MouseLeave:Connect(function()
                if Tab.ActiveSection ~= section then Tween(section.Label, Motion.Leave, { TextColor3 = Glass.TextMuted }) end
            end)
            SubButton.MouseButton1Click:Connect(function()
                selectSection(Tab, section, false)
                scrollToSection(section)
            end)
        end

        -- A line from the tab's icon down along its cards, and on it what marks the open one, moved along by `Tab.Bead`:
        -- three of the menu's pixels. Another marker only has to be drawn here, and its height given as L.BeadHeight.
        local function buildMarker()
            Tab.Line = Themed(New("Frame", {
                Name = "Line", BackgroundTransparency = 0.82, Position = UDim2.fromOffset(L.RailX - 1, L.DrawerPadTop + 1), ZIndex = 10,
            }, Drawer), { BackgroundColor3 = "LensTint" })
            local track = New("Frame", {
                Name = "Bead",
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(L.RailX - 2, 0),
                Size = UDim2.new(0, 4, 0, L.BeadHeight),
                ZIndex = 11,
            }, Drawer)
            local mark = Themed(New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 11 }, track), { BackgroundColor3 = "Accent" })
            Looks.Cells(mark, 1, 3, 12)
            return track, mark
        end

        local function fitLine() Tab.Line.Size = UDim2.fromOffset(2, #Tab.Sections * L.SubHeight - 4) end

        -- The marker and the sub-tabs, built the first time the drawer opens.
        function Tab.BuildDrawer()
            if Tab.Bead then return end
            local track, mark = buildMarker()
            Tab.Bead = LiquidMover(track, mark, Springs.Bead)
            fitLine()
            for _, section in ipairs(Tab.Sections) do buildSubTab(section) end
            if Tab.ActiveSection then
                Tab.Bead:SetTarget(beadY(Tab.ActiveSection.Index))
                Tab.Bead:Snap()
            end
        end

        -- A card came or went: the drawer is drawn again with those that show.
        local every = {}
        local function relist()
            if Tab.Destroyed then return end
            local list = {}
            for _, section in ipairs(every) do
                if section.Box.Visible then
                    table.insert(list, section)
                    section.Index = #list
                end
            end
            Tab.Sections = list
            if not table.find(list, Tab.ActiveSection) then Tab.ActiveSection = list[1] end
            if Tab.Bead then
                Drawer:ClearAllChildren()
                Tab.Bead = nil
                if Tab.Open then Tab.BuildDrawer() end
            end
            if W.Shape ~= "up" then layout(true) end
        end

        local function addSection(sectionName, box)
            local index = #Tab.Sections + 1
            local Section = { Name = sectionName, Title = sectionName, Index = index, Box = box }
            table.insert(every, Section)
            Tab:Hold(box)
            function box.Relist()
                if box.Destroyed then drop(every, Section) end
                relist()
            end
            if not box.Visible then return Section end
            table.insert(Tab.Sections, Section)
            if not Tab.ActiveSection then Tab.ActiveSection = Section end

            if Tab.Bead then
                buildSubTab(Section)
                fitLine()
            end
            if Window.ActiveTab == Tab and not Tab.Open and not W.Flat then
                Tab.Open = true
                Tab.BuildDrawer()
                for _, s in ipairs(Tab.Sections) do s.Label.TextTransparency = 0 end
            end
            if W.Shape ~= "up" then layout(false) end -- the bar of an upright phone doesn't show cards
            return Section
        end

        function Tab:_select(section)
            selectSection(Tab, section, false)
            scrollToSection(section)
        end
        if kind == "Key" then
            -- A field for a key and a button under it that hands the callback what was typed.
            function Tab:AddKeyBox(callback)
                local idx = {}
                local field = Tab:AddInput(idx, { Placeholder = "Key" })
                Library.Options[idx] = nil -- it is nobody's setting
                Tab:AddButton("Execute", function() callback(field.Value) end)
            end
        elseif parts then
            -- Its page has a bar of segments under the header, and each sub-tab has a sheet and a host of its own.
            local bar = newTabbox(W, host, function() return Scroller end, 2, {}, true)
            host:Mount(function()
                bar.Track.Position, bar.Track.Size = UDim2.fromOffset(L.PagePadding, L.PageHeaderHeight + 2), UDim2.new(1, -L.PagePadding * 2, 0, 30)
                bar.Track.Parent = Page
                Scroller.Position, Scroller.Size = UDim2.fromOffset(0, L.PageHeaderHeight + 44), UDim2.new(1, -4, 1, -L.PageHeaderHeight - 44)
            end)
            Tab:Hold(bar)
            Tab.SubTabs = bar.Tabs
            function bar.Opened(sub, previous)
                if previous then previous.Own.Scope.hidden = true end
                Tab.ActiveSubTab = sub
                if Tab.Destroyed then return end
                if sub and not host.Scope.hidden then sub.Own:Open() end
                if not host.Built then return end
                Scroller.CanvasPosition = Vector2.zero
                Tab:_info()
            end
            function Tab:AddSubTab(...)
                local given, own = asInfo(...), newHost(W)
                local sub = bar:AddTab(given.Name or "Tab", given.Icon)
                own.Name, own.Owner = name .. "/" .. sub.Name, Tab
                sub.Own, sub.ParentTab, sub.Sections, sub.Description = own, Tab, {}, given.Description
                function own.Attach()
                    sub.Columns.Parent, sub.Scroller = sub.Frame, Scroller
                    sub.Frame.UIListLayout.Padding = UDim.new(0, L.ColumnGap)
                end
                newSheet(sub, function(title, box)
                    local section = { Name = title, Title = title, Box = box }
                    box.Within = sub
                    sub:Hold(box)
                    table.insert(sub.Sections, section)
                    function box.Relist() if box.Destroyed then drop(sub.Sections, section) end end
                    return section
                end)
                function sub:_select(section)
                    sub:Show()
                    scrollToSection(section)
                end
                local show = sub.Show
                function sub:Show()
                    show()
                    if not isActive() then Tab:Show() end
                end
                function sub:SetOrder(order)
                    place(bar.Tabs, sub, order)
                    bar.Arrange()
                end
                sub:SetOrder(tonumber(given.Order) or #bar.Tabs)
                sub:SetTooltip(given.Tooltip)
                if bar.ActiveTab == sub then
                    Tab.ActiveSubTab, own.Scope.hidden = sub, host.Scope.hidden
                    if not own.Scope.hidden then own:Schedule() end
                    if given.Description and host.Built then Tab:_info() end
                end
                return sub
            end
        elseif not kind then
            newSheet(Tab, addSection)
        end

        Tab.Mover = newMover(Tab)
        endTabDrag(true) -- one in the hand was picked up from a list without this one
        place(All, Tab, tonumber(info.Order) or #All + 1)
        Window.Tabs = shownTabs()
        Library.Tabs[name] = Tab
        recallOrder()
        if not Window.ActiveTab then
            Window.ActiveTab = Tab
            host.Scope.hidden = false
            host:Schedule()
            light()
        end
        if W.Shape == "up" then W.DressTab(Tab) end
        if W.Slim then W.SlimTabs() end
        layout(false)
        -- Adding a tab never changes which one is active, so only the new tab needs painting. Repainting
        -- them all made building N tabs start N² tweens.
        paintTab(Tab, true)
        return Tab
    end

    function Window:AddTab(...) return addTab(nil, ...) end
    function Window:AddKeyTab(...) return addTab("Key", ...) end
    function Window:AddCustomTab(...)
        local tab = addTab("Custom", ...)
        return tab.Container, tab
    end
    function Window:ShowTabInfo(name, description)
        if Window.ActiveTab then Window.ActiveTab:_info(tostring(name), description) end
    end
    function Window:HideTabInfo()
        if Window.ActiveTab then Window.ActiveTab:_info() end
    end

    -- A slim sidebar shows the icons alone: no names, and no cards under them.
    function W.SlimTabs()
        W.EndTabDrag()
        for _, tab in ipairs(All) do
            if tab.Open == W.Slim then
                if tab.Open then closeDrawer(tab) elseif tab == Window.ActiveTab and #tab.Sections > 0 then openDrawer(tab) end
            end
            tab.Label.Visible = not W.Slim
            if tab.Badge then dressBadge(tab) end
            tab:SetTooltip(tab.Tooltip)
        end
        layout(false)
    end

    -- Phones: a tab is a line in the sidebar, or an icon over its name in the bar.
    function W.DressTab(tab)
        local up = W.Shape == "up"
        local icon, label = tab.Button:FindFirstChild("Icon"), tab.Label
        tab.Button.Size = up and UDim2.fromScale(1, 1) or UDim2.new(1, 0, 0, L.TabHeight)
        if icon then icon.Position = up and UDim2.new(0.5, 0, 0, 19) or UDim2.new(0, L.RailX, 0.5, 0) end
        Sized[label], label.TextSize = nil, up and 11 or 14
        if not up then sized(label) end
        label.TextXAlignment = up and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        label.Position = up and UDim2.fromOffset(1, 35) or UDim2.fromOffset(L.LabelX, 0)
        if up then label.Size = UDim2.new(1, -2, 0, 15) end
        dressBadge(tab)
        if not up then tab.Entry.AnchorPoint = Vector2.new(0.5, 0) end
    end
    -- One column where there is only room for one, the right one's cards after the left one's.
    function W.ArrangeColumns(tab)
        local columns = tab.Columns
        if not columns then return end
        local up, list = W.Shape == "up", columns:FindFirstChildOfClass("UIListLayout")
        if up and not list then
            New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, columns)
        elseif list and not up then
            list:Destroy()
        end
        for order, name in ipairs({ "Left", "Right" }) do
            local column = columns[name]
            if up then column.LayoutOrder = order end
            column.Size = up and UDim2.fromScale(1, 0) or UDim2.new(0.5, -L.ColumnGap / 2, 0, 0)
            column.Position = up and UDim2.new() or UDim2.new(order == 1 and 0 or 0.5, order == 1 and 0 or L.ColumnGap / 2, 0, 0)
        end
    end
    function W.PlaceTitle(tab)
        local x = L.PagePadding + 4 + (W.TitleIndent or 0)
        tab.PageTitle.Position = UDim2.fromOffset(x, 0)
        tab.PageTitle.Size = UDim2.new(1, -(x + L.HeaderReserve), 0, L.PageHeaderHeight)
    end

    function W.ArrangeTabs()
        if TabDrag then W.EndTabDrag() end
        local up = W.Shape == "up"
        light()
        if barTile then barTile.Visible = up end
        for _, tab in ipairs(All) do
            W.DressTab(tab)
            tab.Mover:Fresh()
            if rawget(tab, "Columns") then W.ArrangeColumns(tab) end
            for _, sub in ipairs(tab.SubTabs or {}) do if rawget(sub, "Columns") then W.ArrangeColumns(sub) end end
            if rawget(tab, "PageTitle") then W.PlaceTitle(tab) end
        end
        layout(false)
    end

    function Window:GetTabOrder()
        local names = {}
        for i, tab in ipairs(All) do names[i] = tab.Name end
        return names
    end

    -- Reorders tabs by name (e.g. an order saved from OnTabOrderChanged). Unknown names are ignored and
    -- tabs missing from the list keep their relative order at the end.
    function Window:SetTabOrder(names)
        Window.Ordered = true
        Window:_order(names)
    end
    function Window:_order(names)
        endTabDrag(true)
        local ordered = {}
        for _, tabName in ipairs(names) do
            for _, tab in ipairs(All) do
                if tab.Name == tabName then -- two may share a name
                    drop(All, tab)
                    table.insert(ordered, tab)
                    break
                end
            end
        end
        for _, tab in ipairs(All) do table.insert(ordered, tab) end
        All = ordered
        reorder()
    end
end
