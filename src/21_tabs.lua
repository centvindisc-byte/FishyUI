-------------------------------------------------------------------------------------------------------
-- Tabs
--
-- The sidebar lists tabs; each tab opens a drawer of sub-tabs, one per groupbox or tabbox on its page.
-- Clicking a sub-tab glides the page to that card, and scrolling the page moves the sub-tab bead along.
-- A tab can be pulled to another place (a finger holds it for a moment first): it stays on the pointer, the others
-- make way, the list scrolls at its ends, and the order is there again next time. Pulled away from the list and let
-- go there, it goes back to where it was.
-------------------------------------------------------------------------------------------------------
BuildTabs = function(W)
    local Window, Sidebar, Content, DragLayer, Scale = W.Window, W.Sidebar, W.Content, W.DragLayer, W.Scale
    local CHIP_WIDTH = L.SidebarWidth - L.SidebarInset * 2
    local TabDrag -- the lifted tab, if any
    local function without(list, excluded)
        local out = {}
        for _, item in ipairs(list) do
            if item ~= excluded then table.insert(out, item) end
        end
        return out
    end
    -- The plate behind the open part of a tab is fainter than the tab's own.
    local function beadClear() return 1 - (1 - plateClear()) * 0.6 end

    ---------------------------------------------------------------------------------------------------
    -- Active-tab lens and drop slot
    ---------------------------------------------------------------------------------------------------
    local IndicatorTrack = New("Frame", {
        Name = "Indicator",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(1, 0), -- the sidebar cuts off what is outside it, so the outline stays inside
        Size = UDim2.new(1, -2, 0, L.TabHeight - 2),
        Visible = false,
        ZIndex = 6,
    }, Sidebar)
    local IndicatorLens = ChosenPlate(IndicatorTrack, 11, 6, true)
    LitTile(IndicatorLens, 7, 28, 28).Position = UDim2.new(0, L.RailX - 1, 0.5, 0)
    local grain = Looks.Grain(IndicatorLens, 7, 78, 30, 424, Ramp(0, 1, 0.3, 0.9, 1, 0.3), { ImageColor3 = "Accent", ImageTransparency = function() return Looks.Faint(0.25) end })
    if grain then
        grain.AnchorPoint = Vector2.new(1, 0.5)
        grain.Position = UDim2.new(1, W.Phone and -6 or -30, 0.5, 0) -- clear of the arrow, which phones don't have
    end
    local Indicator = LiquidMover(IndicatorTrack, IndicatorLens, Springs.TabLens)
    Indicator.length = L.TabHeight - 2
    Indicator:SetTarget(function()
        local tab = Window.ActiveTab
        if not tab then return 0 end
        -- While the active tab is carried, the lens waits in the gap where it will land.
        return (if TabDrag and TabDrag.tab == tab then tab.SlotY else tab.Entry.Position.Y.Offset) + 1
    end)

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
            BorderSizePixel = 0,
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
            self.drawer, self.pace = Animator.Solve(self.drawer, self.pace, self.drawerTo, 260, 1, dt)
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

    -- Stacks tabs with each open drawer pushing the rest down. A `floating` tab (being carried) keeps a
    -- tab-height gap reserved but its entry is left where it is.
    local canvasHeight = nil
    local barTile -- under the open tab's icon, in the bar of an upright phone
    local barStep = 0 -- how wide a tab of the bar is
    local function layoutBar(animate, order)
        local wide = W.Holder.Size.X.Offset + Sidebar.Size.X.Offset -- as W.Arrange set it: reading it back would lay the window out again
        local count = #Window.Tabs
        barStep = math.floor(count <= 5 and wide / math.max(1, count) or math.max(58, wide / 5.35))
        for i, tab in ipairs(order or Window.Tabs) do
            tab.SlotY = (i - 1) * barStep
            tab.Entry.AnchorPoint, tab.Entry.Size = Vector2.zero, UDim2.new(0, barStep, 1, 0)
            tab.Mover:Go(tab.SlotY, 0, animate)
            if not animate then tab.Mover:Render() end
        end
        Sidebar.CanvasSize = UDim2.fromOffset(count * barStep, 0)
        canvasHeight = count * barStep
        local at = table.find(order or Window.Tabs, Window.ActiveTab)
        if not at then return end
        if not barTile then barTile = LitTile(Sidebar, 5, 44, 27) end
        barTile.Visible = true
        local spot = { Position = UDim2.fromOffset(math.floor((at - 0.5) * barStep), 18) }
        if animate then Tween(barTile, Motion.Move, spot) else barTile.Position = spot.Position end
        if TabDrag then return end
        -- The open tab is kept in sight.
        local scroll = { CanvasPosition = Vector2.new(math.clamp((at - 0.5) * barStep - wide / 2, 0, math.max(0, count * barStep - wide)) * Scale.Scale, 0) }
        if animate then Tween(Sidebar, Motion.Move, scroll) else Sidebar.CanvasPosition = scroll.CanvasPosition end
    end

    local function layout(animate, order)
        if W.Shape == "up" then return layoutBar(animate, order) end
        local y = 0
        for _, tab in ipairs(order or Window.Tabs) do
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
            Sidebar.CanvasSize = UDim2.fromOffset(0, canvas)
        end
        if animate then Indicator:Wake(0.7) else Indicator:Snap() end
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
        if tab.MarkTile then ease(tab.MarkTile, "BackgroundTransparency", on and 1 or 0.9) end
        for _, part in ipairs(tab.ChevronParts) do
            ease(part, tab.ChevronColor, on and Glass.TextSecondary or Glass.TextMuted)
        end
        ease(tab.Hover, "BackgroundTransparency", 1)
    end

    local function paintTabs()
        for _, tab in ipairs(Window.Tabs) do paintTab(tab) end
    end

    -- Drawer effects carry a per-tab token so delayed steps from an earlier open/close never land on top
    -- of a newer one when a tab is clicked quickly.
    local function openDrawerEffects(tab)
        tab.EffectToken += 1
        local token = tab.EffectToken
        tab.Fold(true)
        tab.BuildDrawer()
        for i, section in ipairs(tab.Sections) do
            local label = section.Label
            label.TextTransparency = 1
            label.Position = UDim2.fromOffset(L.SubLabelX + 8, 0)
            task.delay(0.06 + i * 0.035, function()
                if tab.EffectToken ~= token then return end
                Tween(label, Motion.Enter, { TextTransparency = 0, Position = UDim2.fromOffset(L.SubLabelX, 0) })
            end)
        end
        tab.BeadBody.BackgroundTransparency = 1
        task.delay(0.14, function()
            if tab.EffectToken ~= token then return end
            Tween(tab.BeadBody, Motion.Enter, { BackgroundTransparency = beadClear() })
        end)
    end

    local function closeDrawerEffects(tab)
        tab.EffectToken += 1
        tab.Fold(false)
        if not tab.Bead then return end
        Tween(tab.BeadBody, Motion.Exit, { BackgroundTransparency = 1 })
        for _, section in ipairs(tab.Sections) do
            Tween(section.Label, Motion.Exit, { TextTransparency = 1, Position = UDim2.fromOffset(L.SubLabelX, 0) })
        end
    end

    -- The pages lie one above the other in the order of their tabs, as one strip: the open page leaves the way the
    -- new one comes from. In the bar of an upright phone they lie side by side. The new page's columns follow a little
    -- behind it, the right one last. Another tab opened on the way takes the strip as it lies and the speed it has.
    local pager = { Whole = true, at = 0, speed = 0, lag = 0, lagSpeed = 0, strip = {} } -- `at`: how far the open page is from its place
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
        tab.Page.Position = self.flat and UDim2.fromOffset(at, 0) or UDim2.fromOffset(0, at)
        if self.flat or W.Phone or not tab.Left or not left then return end
        tab.Left.Position, tab.Right.Position = UDim2.fromOffset(0, left), UDim2.new(0.5, L.ColumnGap / 2, 0, right)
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
        if W.Shape == "up" then return Vector2.new(place.X.Offset + slot - scrolled(), W.Holder.Size.Y.Offset + place.Y.Offset) end
        return Vector2.new(place.X.Offset, place.Y.Offset + slot - scrolled())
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
        local place = 0
        for i, tab in ipairs(others) do
            local size = if W.Shape == "up" then barStep else L.TabHeight + L.TabGap + drawerHeight(tab)
            if at < place + size / 2 then return i end
            place += size
        end
        return #others + 1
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
        local at = up and self.x - place.X.Offset or self.y - place.Y.Offset
        local size, most = up and barStep or L.TabHeight, math.max(0, (canvasHeight or 0) - room)
        local push = if at < 16 then at - 16 elseif at + size > room - 16 then at + size - room + 16 else 0
        local before = scrolled()
        local now = math.clamp(before + math.clamp(push * 12, -520, 520) * dt, 0, most)
        local scrolls = push ~= 0 and math.abs(now - before) > 0.01
        if scrolls then Sidebar.CanvasPosition = (up and Vector2.new(now, 0) or Vector2.new(0, now)) * Scale.Scale end

        -- Well away from the list it isn't being put anywhere, and the list closes again as it was.
        local away = up and math.abs(drag.dy) > 90 or not up and self.x - place.X.Offset > CHIP_WIDTH * 0.75
        local others = without(drag.first, tab)
        local slot = away and drag.slot0 or slotFor(at + now, others)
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
            tab.Fold(false)
        end
        if tab.Bead then
            tab.BeadBody.BackgroundTransparency = 1
            for _, section in ipairs(tab.Sections) do section.Label.TextTransparency = 1 end
        end
        local start = slotInWindow(up and tab.Entry.Position.X.Offset or tab.Entry.Position.Y.Offset)
        local width = up and barStep or CHIP_WIDTH
        TabDrag = { tab = tab, width = width, wasOpen = wasOpen, start = start, dx = 0, dy = 0, first = table.clone(Window.Tabs), order = Window.Tabs, began = os.clock() }
        TabDrag.slot0 = table.find(Window.Tabs, tab)
        TabDrag.slot = TabDrag.slot0
        Carrier.x, Carrier.y, Carrier.vx, Carrier.vy = start.X, start.Y, 0, 0

        tab.Entry.Parent, tab.Entry.AnchorPoint = DragLayer, Vector2.new(0.5, 0)
        tab.Entry.Size = UDim2.fromOffset(width, up and W.Holder.Size.Y.Offset * Sidebar.Size.Y.Scale + Sidebar.Size.Y.Offset or L.TabHeight)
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
        playSound("Press")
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
            local changed = drag.order ~= Window.Tabs
            if changed then
                changed = false
                for i, other in ipairs(drag.order) do changed = changed or Window.Tabs[i] ~= other end
            end
            Window.Tabs = drag.order

            tab.Entry.Parent, tab.Entry.AnchorPoint = Sidebar, W.Shape == "up" and Vector2.zero or Vector2.new(0.5, 0)
            tab.Mover:Fresh()
            tab.Mover:Go(tab.SlotY, 0)
            tab.Mover:Render()
            Tween(tab.EntryScale, Motion.Move, { Scale = 1 })
            Tween(tab.LiftShadow, Motion.Move, { ImageTransparency = 1 })
            Tween(tab.Button, Motion.Move, { BackgroundTransparency = 1 }).Completed:Connect(function()
                if not (TabDrag and TabDrag.tab == tab) then tab.Button.BackgroundColor3 = Glass.LensTint end
            end)
            Tween(tab.LiftRim, Motion.Move, { Transparency = 1 })
            showDropSlot(false)
            Sidebar.ScrollingEnabled = true

            if drag.wasOpen and Window.ActiveTab == tab and #tab.Sections > 0 then
                tab.Open = true
                openDrawerEffects(tab)
            end
            layout(not instant)
            paintTabs()
            if not changed then return end
            local names = Window:GetTabOrder()
            if Window.OnTabOrderChanged then return task.spawn(Window.OnTabOrderChanged, names) end
            Prefs.TabOrder[W.Info.Title] = names
            savePrefs()
        end

        if instant then return land() end
        if drag.releasing then return end
        drag.releasing = land
        speed = speed / Scale.Scale
        Carrier.vx, Carrier.vy = math.clamp(speed.X, -900, 900), math.clamp(speed.Y, -900, 900)
        playSound("ToggleOff")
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
    function Window:AddTab(name, icon, description)
        if typeof(name) == "table" then
            icon, description, name = name.Icon, name.Description, name.Name
        end

        -- What the page holds is built the first time the tab is opened (see 10_containers.lua).
        local host = newHost(W)
        host.Name = name
        local Tab = setmetatable({ Name = name, Description = description, Sections = {}, Open = false, EffectToken = 0, SlotY = 0, CardOrder = 0 }, host.Meta)
        Tab.Host = host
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
            Text = "",
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, L.TabHeight),
            ZIndex = 10,
        }, Entry), { BackgroundColor3 = "LensTint" })

        Corner(Button, L.TabRadius)
        local Hover = Button

        local function markColor() return isActive() and onAccent() or Glass.Glyph end
        local image, spot = resolveIcon(icon), nil
        if not image then
            spot = sheetIcon(icon, name)
            image = spot and sheet()
        end
        if image then
            Tab.IconImage = Themed(New("ImageLabel", {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, L.RailX, 0.5, 0),
                Size = UDim2.fromOffset(L.IconSize + 2, L.IconSize + 2),
                BackgroundTransparency = 1,
                Image = image,
                ImageRectOffset = spot or Vector2.zero,
                ImageRectSize = spot and Vector2.new(ICON_CELL, ICON_CELL) or Vector2.zero,
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = 11,
            }, Button), { ImageColor3 = markColor })
            Tab.Mark, Tab.MarkColor = Tab.IconImage, "ImageColor3"
        else
            -- Its first letter on a tile, which the open tab's own tile takes the place of.
            Tab.MarkTile = Themed(New("Frame", {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, L.RailX, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                BorderSizePixel = 0,
                ZIndex = 11,
            }, Button), { BackgroundColor3 = "LensTint", BackgroundTransparency = function() return isActive() and 1 or 0.9 end })
            Corner(Tab.MarkTile, 7)
            Tab.Mark, Tab.MarkColor = Themed(Text(Tab.MarkTile, {
                Text = Looks.Initial(name), TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None,
                Size = UDim2.fromScale(1, 1), ZIndex = 12,
            }, true), { TextColor3 = markColor }), "TextColor3"
        end

        Tab.Label = Themed(Text(Button, {
            Name = "Label",
            Text = name,
            TextSize = 14,
            Position = UDim2.fromOffset(L.IconX + L.IconSize + 12, 0),
            Size = UDim2.new(1, -(L.IconX + L.IconSize + 12 + 28), 1, 0),
            ZIndex = 11,
        }), {
            TextColor3 = function() return isActive() and Glass.TextPrimary or Glass.TextSecondary end,
            FontFace = function() return isActive() and Fonts.Bold or Fonts.Medium end,
        })

        Tab.Fold, Tab.Chevron, Tab.ChevronParts, Tab.ChevronColor = FoldMark(Button, 11, function() return isActive() and Glass.TextSecondary or Glass.TextMuted end)
        Tab.Chevron.Visible = false

        local Drawer = New("Frame", {
            Name = "Drawer",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Position = UDim2.fromOffset(0, L.TabHeight),
            Size = UDim2.new(1, 0, 0, 0),
            ZIndex = 10,
        }, Entry)
        Tab.Entry, Tab.Button, Tab.Hover, Tab.Drawer = Entry, Button, Hover, Drawer

        -----------------------------------------------------------------------------------------------
        -- Page: header, warning box, two columns of cards
        -----------------------------------------------------------------------------------------------
        local Page, Scroller, LeftColumn, RightColumn
        local programmaticScroll = 0
        if W.Phone then description = nil end -- no room to spare for it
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
                Text = name,
                TextSize = 20,
                Position = UDim2.fromOffset(L.PagePadding + 4, description and 12 or 0),
                -- Clears the header buttons (customize, minimise) on the right.
                Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, description and 24 or L.PageHeaderHeight),
                ZIndex = 6,
            }), { TextColor3 = "TextPrimary" })
            if W.Phone then W.PlaceTitle(Tab) end
            if description then
                Themed(Text(PageHeader, {
                    Text = description,
                    FontFace = FONT_MEDIUM,
                    TextSize = 12,
                    Position = UDim2.fromOffset(L.PagePadding + 4, 36),
                    Size = UDim2.new(1, -(L.PagePadding + L.HeaderReserve), 0, 16),
                    ZIndex = 6,
                }), { TextColor3 = "TextMuted" })
            end

            Scroller = New("ScrollingFrame", {
                Name = "Scroller",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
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
            New("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, L.PagePadding),
                PaddingLeft = UDim.new(0, L.PagePadding),
                PaddingRight = UDim.new(0, L.PagePadding - 4),
            }, Scroller)
            New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, Scroller)

            local Columns = New("Frame", {
                Name = "Columns",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 2,
            }, Scroller)
            local function column(side)
                local frame = New("Frame", {
                    Name = side,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(side == "Left" and 0 or 0.5, side == "Left" and 0 or L.ColumnGap / 2, 0, 0),
                    Size = UDim2.new(0.5, -L.ColumnGap / 2, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }, Columns)
                New("UIListLayout", { Padding = UDim.new(0, L.ColumnGap), SortOrder = Enum.SortOrder.LayoutOrder }, frame)
                return frame
            end
            LeftColumn, RightColumn = column("Left"), column("Right")
            Tab.Columns, Tab.Left, Tab.Right = Columns, LeftColumn, RightColumn
            if W.Phone then W.ArrangeColumns(Tab) end
            Tab.Page, Tab.Scroller = Page, Scroller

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

        local function scrollToSection(section)
            local offset = section.Box.Card.AbsolutePosition.Y - Scroller.AbsolutePosition.Y + Scroller.CanvasPosition.Y - 2 * Scale.Scale
            local maxScroll = math.max(0, Scroller.AbsoluteCanvasSize.Y - Scroller.AbsoluteSize.Y)
            programmaticScroll = os.clock() + Motion.Move.Time + 0.05
            Tween(Scroller, Motion.Move, { CanvasPosition = Vector2.new(0, math.clamp(offset, 0, maxScroll)) })
        end

        -- Brings a card or a control into view, and rings it once so the eye finds it.
        function Tab:_reveal(inst, ring)
            if not inst or not Scroller then return end
            local at, room = inst.AbsolutePosition.Y - Scroller.AbsolutePosition.Y, Scroller.AbsoluteSize.Y
            local maxScroll = math.max(0, Scroller.AbsoluteCanvasSize.Y - room)
            if at < 0 or at + inst.AbsoluteSize.Y > room then
                Tween(Scroller, Motion.Move, { CanvasPosition = Vector2.new(0, math.clamp(Scroller.CanvasPosition.Y + at - room * 0.3, 0, maxScroll)) })
            end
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
            if TabDrag then return end
            W:ClosePopup()
            W:HideTooltip()
            if Window.ActiveTab == Tab then
                if #Tab.Sections > 0 and not W.Phone then
                    Tab.Open = not Tab.Open
                    if Tab.Open then openDrawerEffects(Tab) else closeDrawerEffects(Tab) end
                    layout(true)
                end
                return
            end

            local previous = Window.ActiveTab
            FieldDriver.Release()
            -- How far down its cards reach, read before anything moves: after a change it would lay the window out again.
            if previous and previous.Host.Built then previous.Tall = L.PageHeaderHeight + previous.Scroller.AbsoluteCanvasSize.Y / Scale.Scale + 10 end
            host.Scope.hidden = false
            host:Build()
            freshenScope(host.Scope)
            host:CatchUp()
            Window.ActiveTab = Tab
            playSound("Tab")
            for _, other in ipairs(Window.Tabs) do
                if other ~= Tab and other.Open then
                    other.Open = false
                    closeDrawerEffects(other)
                end
            end
            if previous then
                previous.Host.Scope.hidden = true
            end
            Page.Visible = true
            slidePages(previous and previous.Host.Built and previous or nil, Tab, previous and table.find(Window.Tabs, Tab) < table.find(Window.Tabs, previous) and -1 or 1)
            if #Tab.Sections > 0 and not W.Phone then
                Tab.Open = true
                openDrawerEffects(Tab)
            end
            layout(true)
            if previous then paintTab(previous) end
            paintTab(Tab)
        end

        Button.MouseEnter:Connect(function()
            if Window.ActiveTab ~= Tab and not TabDrag then
                Tween(Hover, Motion.Hover, { BackgroundTransparency = 0.94 })
                Tween(Tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
            end
        end)
        Button.MouseLeave:Connect(function()
            if TabDrag and TabDrag.tab == Tab then return end -- carried, it has a plate of its own
            Tween(Hover, Motion.Leave, { BackgroundTransparency = 1 })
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
                if TabDrag or missed or Library.Unloaded or #Window.Tabs < 2 then return end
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
                Text = "",
                AutoButtonColor = false,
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
                Position = UDim2.fromOffset(L.SubLabelX, 0),
                Size = UDim2.new(1, -(L.SubLabelX + 8), 1, 0),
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

        -- What marks the open card in the list, moved along by `Tab.Bead`: a plate behind its name. Another marker
        -- only has to be drawn here, and its height given as L.BeadHeight.
        local function buildMarker()
            local track = New("Frame", {
                Name = "Bead",
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(L.SubLabelX - 12, 0),
                Size = UDim2.new(1, 12 - L.SubLabelX, 0, L.BeadHeight),
                ZIndex = 11,
            }, Drawer)
            local plate = ChosenPlate(track, 8, 11)
            Themed(plate, { BackgroundTransparency = function() return Tab.Open and beadClear() or 1 end })
            return track, plate
        end

        -- The marker and the sub-tabs, built the first time the drawer opens.
        function Tab.BuildDrawer()
            if Tab.Bead then return end
            local BeadTrack, body = buildMarker()
            Tab.BeadBody = body
            Tab.Bead = LiquidMover(BeadTrack, Tab.BeadBody, Springs.Bead)
            for _, section in ipairs(Tab.Sections) do buildSubTab(section) end
            if Tab.ActiveSection then
                Tab.Bead:SetTarget(beadY(Tab.ActiveSection.Index))
                Tab.Bead:Snap()
            end
        end

        local function addSection(sectionName, box)
            local index = #Tab.Sections + 1
            local Section = { Name = sectionName, Title = sectionName, Index = index, Box = box }
            table.insert(Tab.Sections, Section)
            if index == 1 then Tab.Chevron.Visible = not W.Phone end -- a phone has no room for the list of cards under a tab
            if not Tab.ActiveSection then Tab.ActiveSection = Section end

            if Tab.Bead then buildSubTab(Section) end
            if Window.ActiveTab == Tab and not Tab.Open and not W.Phone then
                Tab.Open = true
                Tab.BuildDrawer()
                Tab.Fold(true)
                Tab.BeadBody.BackgroundTransparency = beadClear()
                for _, s in ipairs(Tab.Sections) do s.Label.TextTransparency = 0 end
            end
            if W.Shape ~= "up" then layout(false) end -- the bar of an upright phone doesn't show cards
            return Section
        end

        local function nextCardOrder()
            Tab.CardOrder += 1
            return Tab.CardOrder
        end

        function Tab:AddLeftGroupbox(groupName, groupIcon, collapsed)
            local groupbox = newGroupbox(W, host, function() return LeftColumn end, groupName, groupIcon, nextCardOrder(), collapsed)
            addSection(groupName, groupbox)
            return groupbox
        end

        function Tab:AddRightGroupbox(groupName, groupIcon, collapsed)
            local groupbox = newGroupbox(W, host, function() return RightColumn end, groupName, groupIcon, nextCardOrder(), collapsed)
            addSection(groupName, groupbox)
            return groupbox
        end

        local function addTabbox(getColumn, tabboxName)
            local tabbox = newTabbox(W, host, getColumn, nextCardOrder())
            local section = addSection(tabboxName or "Tabbox", tabbox)
            local addTab = tabbox.AddTab
            function tabbox:AddTab(tabName)
                local tab = addTab(tabbox, tabName)
                if not tabboxName then
                    local names = {}
                    for _, t in ipairs(tabbox.Tabs) do table.insert(names, t.Name) end
                    section.Title = table.concat(names, " / ")
                    if section.Label then section.Label.Text = section.Title end
                end
                return tab
            end
            return tabbox
        end

        function Tab:AddLeftTabbox(tabboxName) return addTabbox(function() return LeftColumn end, tabboxName) end
        function Tab:AddRightTabbox(tabboxName) return addTabbox(function() return RightColumn end, tabboxName) end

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
                }, Scroller)
                Themed(CardMaterial(box, L.CardRadius), { Color = tone, Transparency = function() return 0.6 end })
                -- The words stack in a frame of their own: a list lays out every child, and the sign stands beside it.
                local words = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, box)
                New("UIPadding", { PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 52), PaddingRight = UDim.new(0, 14) }, words)
                stackLayout(words, 2)
                local tile = Themed(New("Frame", {
                    Name = "Tile", BackgroundTransparency = 0.8, BorderSizePixel = 0, Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(28, 28), ZIndex = 3,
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

        function Tab:SelectSection(sectionName)
            for _, section in ipairs(Tab.Sections) do
                if section.Name == sectionName then
                    host:Build()
                    selectSection(Tab, section, false)
                    scrollToSection(section)
                    return
                end
            end
        end

        Tab.Mover = newMover(Tab)
        endTabDrag(true) -- one in the hand was picked up from a list without this one
        table.insert(Window.Tabs, Tab)
        recallOrder()
        if not Window.ActiveTab then
            Window.ActiveTab = Tab
            host.Scope.hidden = false
            host:Schedule()
            IndicatorTrack.Visible = W.Shape ~= "up"
        end
        if W.Shape == "up" then W.DressTab(Tab) end
        layout(false)
        -- Adding a tab never changes which one is active, so only the new tab needs painting. Repainting
        -- them all made building N tabs start N² tweens.
        paintTab(Tab, true)
        return Tab
    end

    -- Phones: a tab is a line in the sidebar, or an icon over its name in the bar.
    function W.DressTab(tab)
        local up = W.Shape == "up"
        local icon, label = tab.Button:FindFirstChild("Icon"), tab.Label
        tab.Button.Size = up and UDim2.fromScale(1, 1) or UDim2.new(1, 0, 0, L.TabHeight)
        if icon then icon.Position = up and UDim2.new(0.5, 0, 0, 18) or UDim2.new(0, L.RailX, 0.5, 0) end
        Sized[label], label.TextSize = nil, up and 11 or 14
        if not up then sized(label) end
        label.TextXAlignment = up and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        label.Position = up and UDim2.fromOffset(1, 34) or UDim2.fromOffset(L.IconX + L.IconSize + 12, 0)
        label.Size = up and UDim2.new(1, -2, 0, 15) or UDim2.new(1, -(L.IconX + L.IconSize + 12 + 20), 1, 0)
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
            column.LayoutOrder = order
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
        IndicatorTrack.Visible = not up and Window.ActiveTab ~= nil
        if barTile then barTile.Visible = up end
        for _, tab in ipairs(Window.Tabs) do
            W.DressTab(tab)
            tab.Mover:Fresh()
            if rawget(tab, "Columns") then W.ArrangeColumns(tab) end
            if rawget(tab, "PageTitle") then W.PlaceTitle(tab) end
        end
        layout(false)
    end

    function Window:GetTabOrder()
        local names = {}
        for i, tab in ipairs(Window.Tabs) do names[i] = tab.Name end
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
        local ordered, used = {}, {}
        for _, tabName in ipairs(names) do
            for _, tab in ipairs(Window.Tabs) do
                if tab.Name == tabName and not used[tab] then -- two may share a name
                    table.insert(ordered, tab)
                    used[tab] = true
                    break
                end
            end
        end
        for _, tab in ipairs(Window.Tabs) do
            if not used[tab] then table.insert(ordered, tab) end
        end
        Window.Tabs = ordered
        layout(true)
    end
end
