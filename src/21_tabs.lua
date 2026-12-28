-------------------------------------------------------------------------------------------------------
-- Tabs
--
-- The sidebar lists tabs; each tab opens a drawer of sub-tabs, one per groupbox or tabbox on its page.
-- Clicking a sub-tab glides the page to that card, and scrolling the page moves the sub-tab bead along.
-- Tabs are magnetic: press one and pull, and it lifts off the sidebar to be carried anywhere; the other
-- tabs part to open a gap, and on release it flies back and snaps in.
-------------------------------------------------------------------------------------------------------
BuildTabs = function(W)
    local Window, Sidebar, Content, DragLayer, Scale = W.Window, W.Sidebar, W.Content, W.DragLayer, W.Scale
    local CHIP_WIDTH = L.SidebarWidth - L.SidebarInset * 2
    local TabDrag -- the lifted tab, if any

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
    -- The accent as a tile under the open tab's icon: on the plate in the sidebar, by itself in the bar of an
    -- upright phone.
    local function litTile(parent, zIndex, width, height)
        local tile = New("Frame", {
            Name = "Tile",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(width, height),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = zIndex,
        }, parent)
        Corner(tile, 8)
        Themed(New("UIGradient", { Rotation = 45 }, tile), { Color = accentSequence })
        return tile
    end
    -- A plate tinted with the accent, or with what the player painted the tabs, thinning out to the right. The open
    -- tab has one and so has the open card in its list, which is how the two read as one thing.
    local function tintedPlate(parent, radius, zIndex)
        local plate = New("Frame", {
            Name = "Lens",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = zIndex,
        }, parent)
        Corner(plate, radius)
        Themed(New("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 0.63),
            }),
        }, plate), paintBinding("Tabs", 0, accentSequence))
        return plate
    end
    local function plateClear() return Looks.Painted.Tabs and 0.25 or 0.62 end

    local IndicatorLens = tintedPlate(IndicatorTrack, 11, 6)
    Themed(IndicatorLens, { BackgroundTransparency = plateClear })
    Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 0.6 }, IndicatorLens), { Color = "Accent" })
    litTile(IndicatorLens, 7, 28, 28).Position = UDim2.new(0, L.RailX, 0.5, 0)
    local grain = Looks.Grain(IndicatorLens, 7, 78, 30, 424, NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.9),
        NumberSequenceKeypoint.new(1, 0.3),
    }), { ImageColor3 = "Accent", ImageTransparency = function() return Looks.Faint(0.25) end })
    if grain then
        grain.AnchorPoint = Vector2.new(1, 0.5)
        grain.Position = UDim2.new(1, W.Phone and -6 or -30, 0.5, 0) -- clear of the arrow, which phones don't have
    end
    local Indicator = LiquidMover(IndicatorTrack, IndicatorLens, Springs.TabLens)
    Indicator:SetTarget(function()
        local tab = Window.ActiveTab
        if not tab then return 0 end
        -- While the active tab is carried, the lens waits in the gap where it will land.
        if TabDrag and TabDrag.tab == tab then return tab.SlotY end
        return tab.Entry.Position.Y.Offset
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
        SlotRim = Themed(New("UIStroke", { Thickness = 1, Transparency = 1 }, SlotBody), { Color = "Rim" })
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

    -- Stacks tabs with each open drawer pushing the rest down. A `floating` tab (being carried) keeps a
    -- tab-height gap reserved but its entry is left where it is.
    local canvasHeight = nil
    local barTile -- under the open tab's icon, in the bar of an upright phone
    local function layoutBar(animate)
        local wide = W.Holder.Size.X.Offset + Sidebar.Size.X.Offset -- as W.Arrange set it: reading it back would lay the window out again
        local count = #Window.Tabs
        local step = count <= 5 and wide / math.max(1, count) or math.max(58, wide / 5.35)
        for i, tab in ipairs(Window.Tabs) do
            tab.SlotY, tab.RestY = 0, nil
            tab.Entry.AnchorPoint = Vector2.zero
            tab.Entry.Position, tab.Entry.Size = UDim2.fromOffset(math.floor((i - 1) * step), 0), UDim2.new(0, math.floor(step), 1, 0)
        end
        Sidebar.CanvasSize = UDim2.fromOffset(math.floor(count * step), 0)
        canvasHeight = nil
        local at = table.find(Window.Tabs, Window.ActiveTab)
        if not at then return end
        if not barTile then barTile = litTile(Sidebar, 5, 44, 27) end
        barTile.Visible = true
        local spot = { Position = UDim2.fromOffset(math.floor((at - 0.5) * step), 18) }
        -- The open tab is kept in sight.
        local scroll = { CanvasPosition = Vector2.new(math.clamp((at - 0.5) * step - wide / 2, 0, math.max(0, count * step - wide)) * Scale.Scale, 0) }
        if animate then
            Tween(barTile, Motion.Settle, spot)
            Tween(Sidebar, Motion.Settle, scroll)
        else
            barTile.Position, Sidebar.CanvasPosition = spot.Position, scroll.CanvasPosition
        end
    end

    local function layout(animate, order, floating, tweenInfo)
        if W.Shape == "up" then return layoutBar(animate) end
        local y = 0
        for _, tab in ipairs(order or Window.Tabs) do
            tab.SlotY = y
            if tab == floating then
                y += L.TabHeight + L.TabGap
            else
                local drawer = drawerHeight(tab)
                local moving = tab.EntryTween
                if moving and moving.PlaybackState == Enum.PlaybackState.Completed then moving = nil end
                -- A tab already resting where it belongs is left alone.
                if moving or tab.RestY ~= y or tab.RestDrawer ~= drawer then
                    tab.RestY, tab.RestDrawer = y, drawer
                    local entryGoal = { Position = UDim2.new(0.5, 0, 0, y), Size = UDim2.new(1, 0, 0, L.TabHeight + drawer) }
                    local drawerGoal = { Size = UDim2.new(1, 0, 0, drawer) }
                    if moving then moving:Cancel() end
                    tab.EntryTween = nil
                    if animate then
                        if tab.Entry.Size == entryGoal.Size and tab.Drawer.Size == drawerGoal.Size then
                            entryGoal.Size = nil -- it only makes way for another tab's list
                        else
                            Tween(tab.Drawer, tweenInfo or Motion.Reflow, drawerGoal)
                        end
                        tab.EntryTween = Tween(tab.Entry, tweenInfo or Motion.Reflow, entryGoal)
                    else
                        tab.Entry.Position, tab.Entry.Size = entryGoal.Position, entryGoal.Size
                        tab.Drawer.Size = drawerGoal.Size
                    end
                end
                y += L.TabHeight + drawer + L.TabGap
            end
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
        ease(tab.Mark, tab.MarkColor, on and onAccent() or Glass.Glyph)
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
                Tween(label, Motion.FadeIn, { TextTransparency = 0, Position = UDim2.fromOffset(L.SubLabelX, 0) })
            end)
        end
        tab.BeadBody.BackgroundTransparency = 1
        task.delay(0.14, function()
            if tab.EffectToken ~= token then return end
            Tween(tab.BeadBody, Motion.FadeIn, { BackgroundTransparency = plateClear() })
        end)
    end

    local function closeDrawerEffects(tab)
        tab.EffectToken += 1
        tab.Fold(false)
        if not tab.Bead then return end
        Tween(tab.BeadBody, Motion.FadeOut, { BackgroundTransparency = 1 })
        for _, section in ipairs(tab.Sections) do
            Tween(section.Label, Motion.FadeOut, { TextTransparency = 1, Position = UDim2.fromOffset(L.SubLabelX, 0) })
        end
    end

    -- The pages lie one above the other in the order of their tabs, as one strip: the open page leaves the way the
    -- new one comes from. In the bar of an upright phone they lie side by side. The new page's columns follow a
    -- little behind it, the right one last.
    local pager = {}
    local function slidePages(old, new, way)
        if pager.old then
            pager.old.Page.Position = UDim2.new()
            pager.old.Page.Visible = false
        end
        if pager.new then pager:Rest() end
        pager.old, pager.new, pager.way, pager.flat = old, new, way, W.Shape == "up"
        pager.value, pager.velocity, pager.lag, pager.lagSpeed = 1, 0, 1, 0
        -- The page further down starts where the cards of the one above it end.
        local above = way > 0 and old or new
        local full = W.Holder.Size.Y.Offset + Content.Size.Y.Offset
        pager.length = if pager.flat then W.Holder.Size.X.Offset else math.min(full, above and above.Tall or full)
        pager:Render()
        Animator.Wake(pager)
    end
    function pager:Step(dt)
        self.velocity += (-210 * self.value - 26.7 * self.velocity) * dt
        self.value += self.velocity * dt
        self.lagSpeed += (-120 * self.lag - 18.6 * self.lagSpeed) * dt
        self.lag += self.lagSpeed * dt
        if math.abs(self.value) + math.abs(self.lag) > 0.004 or math.abs(self.velocity) + math.abs(self.lagSpeed) > 0.04 then return true end
        self.value, self.lag = 0, 0
        return false
    end
    function pager:Place(tab, at, left, right)
        tab.Page.Position = self.flat and UDim2.fromOffset(at, 0) or UDim2.fromOffset(0, at)
        if self.flat or W.Phone or not tab.Left then return end
        tab.Left.Position, tab.Right.Position = UDim2.fromOffset(0, left), UDim2.new(0.5, L.ColumnGap / 2, 0, right)
    end
    function pager:Rest() self:Place(self.new, 0, 0, 0) end
    function pager:Render()
        local at, lag = math.floor(self.value * self.length + 0.5), self.way * self.lag
        self:Place(self.new, self.way * at, math.floor(lag * 26 + 0.5), math.floor(lag * 80 + 0.5))
        if not self.old then return end
        if self.value > 0.003 then
            self.old.Page.Position = self.flat and UDim2.fromOffset(self.way * (at - self.length), 0) or UDim2.fromOffset(0, self.way * (at - self.length))
        else
            self.old.Page.Visible, self.old.Page.Position = false, UDim2.new()
            self.old = nil
        end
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
    -- Magnetic tabs
    ---------------------------------------------------------------------------------------------------
    -- Top-left of a tab slot in the window's own (unscaled) coordinates, allowing for sidebar scroll.
    local function slotInWindow(slotY)
        return Vector2.new(Sidebar.Position.X.Offset, Sidebar.Position.Y.Offset + slotY - Sidebar.CanvasPosition.Y)
    end

    -- Carries the lifted tab on a 2D spring so it has a little weight and leans into sideways motion like a
    -- card in hand. On release it homes in on its gap with a looser, bouncier spring, then lands.
    local Carrier = { entry = nil, x = 0, y = 0, vx = 0, vy = 0, tx = 0, ty = 0, rotation = 0, homing = nil, onLanded = nil }
    function Carrier:Step(dt)
        if self.homing then
            local home = self.homing()
            self.tx, self.ty = home.X, home.Y
        end
        local stiffness = self.homing and 240 or 700
        local damping = 2 * math.sqrt(stiffness) * (self.homing and 0.6 or 0.85)
        self.vx += (stiffness * (self.tx - self.x) - damping * self.vx) * dt
        self.vy += (stiffness * (self.ty - self.y) - damping * self.vy) * dt
        self.x += self.vx * dt
        self.y += self.vy * dt
        local lean = math.clamp(self.vx * 0.01, -7, 7)
        self.rotation += (lean - self.rotation) * math.min(1, dt * 14)

        local settled = math.abs(self.tx - self.x) < 0.3 and math.abs(self.ty - self.y) < 0.3
            and math.abs(self.vx) < 3 and math.abs(self.vy) < 3 and math.abs(self.rotation) < 0.1
        if not settled then return true end
        if self.homing then
            self.homing = nil
            local landed = self.onLanded
            self.onLanded = nil
            if landed then landed() end
        end
        return false
    end

    -- Landing hands the entry back to the sidebar and clears `entry`, so a chip that just landed is left
    -- where the sidebar put it.
    function Carrier:Render()
        if self.entry then
            self.entry.Position = UDim2.fromOffset(self.x + CHIP_WIDTH / 2, self.y)
            self.entry.Rotation = self.rotation
        end
        Indicator:Wake(0.1)
        DropSlot:Wake(0.1)
    end

    local function showDropSlot(visible)
        if visible then
            DropSlot:Snap()
            Tween(SlotBody, Motion.FadeIn, { BackgroundTransparency = 0.94 })
            Tween(SlotRim, Motion.FadeIn, { Transparency = 0.55 })
        else
            Tween(SlotBody, Motion.FadeOut, { BackgroundTransparency = 1 })
            Tween(SlotRim, Motion.FadeOut, { Transparency = 1 })
        end
    end

    -- Gap index for the carried tab's centre, measured against the other tabs laid out without it so the
    -- answer doesn't flicker as the gap opens and closes.
    local function slotFor(centerY, others)
        local y = 0
        for i, tab in ipairs(others) do
            local height = L.TabHeight + drawerHeight(tab)
            if centerY < y + height / 2 then return i end
            y += height + L.TabGap
        end
        return #others + 1
    end

    local function beginTabDrag(tab)
        if TabDrag then return end
        W:ClosePopup()
        local wasOpen = tab.Open
        if wasOpen then
            tab.Open = false
            tab.EffectToken += 1
            tab.Fold(false)
        end
        -- A rotated frame stops clipping its children, so the drawer's contents are hidden outright.
        if tab.Bead then
            tab.BeadBody.BackgroundTransparency = 1
            for _, section in ipairs(tab.Sections) do section.Label.TextTransparency = 1 end
        end
        buildDropSlot()
        tab.RestY = nil -- it leaves its place
        tab.Drawer.Size = UDim2.new(1, 0, 0, 0)
        if tab.EntryTween then
            tab.EntryTween:Cancel()
            tab.EntryTween = nil
        end

        local start = slotInWindow(tab.Entry.Position.Y.Offset)
        TabDrag = { tab = tab, wasOpen = wasOpen, start = start, order = table.clone(Window.Tabs) }
        TabDrag.slot = table.find(TabDrag.order, tab)

        tab.Entry.Parent = DragLayer
        tab.Entry.Size = UDim2.fromOffset(CHIP_WIDTH, L.TabHeight)
        tab.Entry.Position = UDim2.fromOffset(start.X + CHIP_WIDTH / 2, start.Y)

        tab.EntryScale = tab.EntryScale or New("UIScale", { Scale = 1 }, tab.Entry)
        tab.LiftShadow = tab.LiftShadow or GlassShadow(tab.Entry, 14, 1, 8)
        Tween(tab.EntryScale, Motion.Pop, { Scale = L.LiftScale })
        Tween(tab.LiftShadow, Motion.Pop, { ImageTransparency = 0.35 })
        tab.LiftRim = tab.LiftRim or Themed(New("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 1,
        }, tab.Button), { Color = "Rim" })
        Tween(tab.LiftRim, Motion.Pop, { Transparency = 0.35 })
        Tween(tab.Label, Motion.Hover, { TextColor3 = Glass.TextPrimary })
        Tween(tab.Mark, Motion.Hover, { [tab.MarkColor] = Glass.Accent }) -- its tile stays behind
        -- Solid while it is carried, or the names it passes over show through its own.
        tab.Button.BackgroundColor3 = glassAt(0.3)
        Tween(tab.Button, Motion.Press, { BackgroundTransparency = 0.04 })
        Indicator:SetPressed(false)
        Sidebar.ScrollingEnabled = false
        if Window.ActiveTab ~= tab then showDropSlot(true) end

        Carrier.entry, Carrier.homing, Carrier.onLanded = tab.Entry, nil, nil
        Carrier.x, Carrier.y, Carrier.tx, Carrier.ty = start.X, start.Y, start.X, start.Y
        Carrier.vx, Carrier.vy, Carrier.rotation = 0, 0, 0
        Animator.Wake(Carrier)
        layout(true, TabDrag.order, tab, Motion.DragReflow)
    end

    -- `dx`/`dy`: pointer movement since the press, in unscaled window pixels.
    local function moveTabDrag(dx, dy)
        local drag = TabDrag
        if not drag or drag.releasing then return end
        local tab = drag.tab
        local x, y = drag.start.X + dx, drag.start.Y + dy

        local others = without(Window.Tabs, tab)
        local listCenter = y - Sidebar.Position.Y.Offset + Sidebar.CanvasPosition.Y + L.TabHeight / 2
        local slot = slotFor(listCenter, others)
        if slot ~= drag.slot then
            drag.slot = slot
            table.insert(others, slot, tab)
            drag.order = others
            layout(true, drag.order, tab, Motion.DragReflow)
            Tween(tab.EntryScale, Motion.Press, { Scale = L.LiftScale + 0.025 })
            task.delay(Motion.Press.Time, function()
                if TabDrag == drag and not drag.releasing then Tween(tab.EntryScale, Motion.Pop, { Scale = L.LiftScale }) end
            end)
        end

        -- Within MagnetRange of its gap the chip is pulled in, harder the closer it gets.
        local home = slotInWindow(tab.SlotY)
        local pull = math.clamp(1 - (Vector2.new(x, y) - home).Magnitude / L.MagnetRange, 0, 1)
        pull *= pull
        Carrier.tx, Carrier.ty = x + (home.X - x) * pull, y + (home.Y - y) * pull
        Animator.Wake(Carrier)
    end

    -- Flies the chip home and settles it back into the sidebar. `instant` lands it at once.
    local function endTabDrag(instant)
        local drag = TabDrag
        if not drag then return end
        local tab = drag.tab

        local function land()
            if TabDrag ~= drag then return end
            TabDrag = nil
            Carrier.entry, Carrier.homing, Carrier.onLanded = nil, nil, nil

            local changed = false
            for i, t in ipairs(drag.order) do
                if Window.Tabs[i] ~= t then
                    changed = true
                    break
                end
            end
            Window.Tabs = drag.order

            tab.Entry.Parent = Sidebar
            tab.Entry.Rotation = 0
            tab.Entry.Size = UDim2.new(1, 0, 0, L.TabHeight)
            tab.Entry.Position = UDim2.new(0.5, 0, 0, tab.SlotY)
            Tween(tab.EntryScale, Motion.Drop, { Scale = 1 })
            Tween(tab.LiftShadow, Motion.Settle, { ImageTransparency = 1 })
            Tween(tab.Button, Motion.Settle, { BackgroundTransparency = 1 }).Completed:Connect(function()
                if not (TabDrag and TabDrag.tab == tab) then tab.Button.BackgroundColor3 = Glass.LensTint end
            end)
            Tween(tab.LiftRim, Motion.Settle, { Transparency = 1 })
            showDropSlot(false)
            Sidebar.ScrollingEnabled = true

            if drag.wasOpen and Window.ActiveTab == tab and #tab.Sections > 0 then
                tab.Open = true
                openDrawerEffects(tab)
            end
            layout(true)
            paintTabs()
            if changed and Window.OnTabOrderChanged then
                task.spawn(Window.OnTabOrderChanged, Window:GetTabOrder())
            end
        end

        if instant then
            land()
            return
        end
        if drag.releasing then return end
        drag.releasing = true
        Tween(tab.EntryScale, Motion.Settle, { Scale = 1.02 })
        Carrier.homing = function() return slotInWindow(tab.SlotY) end
        Carrier.onLanded = land
        Animator.Wake(Carrier)
    end
    W.EndTabDrag = function() endTabDrag(true) end

    ---------------------------------------------------------------------------------------------------
    -- Tabs
    ---------------------------------------------------------------------------------------------------
    function Window:AddTab(name, icon, description)
        if typeof(name) == "table" then
            icon, description, name = name.Icon, name.Description, name.Name
        end

        -- What the page holds is built the first time the tab is opened (see 10_containers.lua).
        local host = newHost(W)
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
            local ring = New("Frame", {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0, L.RailX, 0.5, 0),
                Size = UDim2.fromOffset(7, 7),
                BackgroundTransparency = 1,
                ZIndex = 11,
            }, Button)
            Corner(ring, 3)
            Tab.Mark, Tab.MarkColor = Themed(New("UIStroke", { Thickness = 1.5, Transparency = 0.1 }, ring), { Color = markColor }), "Color"
        end

        Tab.Label = Themed(Text(Button, {
            Name = "Label",
            Text = name,
            TextSize = 14,
            Position = UDim2.fromOffset(L.IconX + L.IconSize + 12, 0),
            Size = UDim2.new(1, -(L.IconX + L.IconSize + 12 + 28), 1, 0),
            ZIndex = 11,
        }), { TextColor3 = function() return isActive() and Glass.TextPrimary or Glass.TextSecondary end })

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
                Size = UDim2.new(1, 0, 1, -L.PageHeaderHeight),
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 3,
                ScrollBarImageTransparency = 0.5,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ZIndex = 5,
            }, Page)
            Themed(Scroller, { ScrollBarImageColor3 = "Accent" })
            New("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, L.PagePadding),
                PaddingLeft = UDim.new(0, L.PagePadding),
                PaddingRight = UDim.new(0, L.PagePadding),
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
            local offset = (section.Box.Card.AbsolutePosition.Y - Scroller.AbsolutePosition.Y) / Scale.Scale + Scroller.CanvasPosition.Y - 2
            local maxScroll = math.max(0, Scroller.AbsoluteCanvasSize.Y / Scale.Scale - Scroller.AbsoluteSize.Y / Scale.Scale)
            programmaticScroll = os.clock() + Motion.Scroll.Time + 0.05
            Tween(Scroller, Motion.Scroll, { CanvasPosition = Vector2.new(0, math.clamp(offset, 0, maxScroll)) })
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

        -- Hold, then pull past DragSlop, to pick the tab up. It swells a little when it is ready to go.
        Button.InputBegan:Connect(function(input)
            if not isPointer(input) or TabDrag or W.Shape == "up" then return end
            Tab.SuppressClick = false
            local start = input.Position
            local lifted, held = false, false
            local moveConnection, endConnection
            local ready = task.delay(L.DragHold, function()
                held = true
                if TabDrag or Library.Unloaded then return end
                Tab.EntryScale = Tab.EntryScale or New("UIScale", { Scale = 1 }, Tab.Entry)
                Tween(Tab.EntryScale, Motion.Hover, { Scale = 1.03 })
            end)
            moveConnection = UserInputService.InputChanged:Connect(function(changed)
                if not isMove(changed) then return end
                local delta = changed.Position - start
                if not lifted then
                    if delta.Magnitude < L.DragSlop or TabDrag then return end
                    if not held then
                        pcall(task.cancel, ready)
                        moveConnection:Disconnect()
                        return
                    end
                    lifted = true
                    Tab.SuppressClick = true
                    beginTabDrag(Tab)
                end
                moveTabDrag(delta.X / Scale.Scale, delta.Y / Scale.Scale)
            end)
            endConnection = input.Changed:Connect(function()
                if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
                pcall(task.cancel, ready)
                moveConnection:Disconnect()
                endConnection:Disconnect()
                if lifted then endTabDrag() elseif held and Tab.EntryScale then Tween(Tab.EntryScale, Motion.Hover, { Scale = 1 }) end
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
            local plate = tintedPlate(track, 8, 11)
            Themed(plate, { BackgroundTransparency = function() return Tab.Open and plateClear() or 1 end })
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
            Tab.Chevron.Visible = not W.Phone -- a phone has no room for the list of cards under a tab
            if not Tab.ActiveSection then Tab.ActiveSection = Section end

            if Tab.Bead then buildSubTab(Section) end
            if Window.ActiveTab == Tab and not Tab.Open and not W.Phone then
                Tab.Open = true
                Tab.BuildDrawer()
                Tab.Fold(true)
                Tab.BeadBody.BackgroundTransparency = plateClear()
                for _, s in ipairs(Tab.Sections) do s.Label.TextTransparency = 0 end
            end
            if W.Shape ~= "up" then layout(false) end -- the bar of an upright phone doesn't show cards
            return Section
        end

        local function nextCardOrder()
            Tab.CardOrder += 1
            return Tab.CardOrder
        end

        function Tab:AddLeftGroupbox(groupName, groupIcon)
            local groupbox = newGroupbox(W, host, function() return LeftColumn end, groupName, groupIcon, nextCardOrder())
            addSection(groupName, groupbox)
            return groupbox
        end

        function Tab:AddRightGroupbox(groupName, groupIcon)
            local groupbox = newGroupbox(W, host, function() return RightColumn end, groupName, groupIcon, nextCardOrder())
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

        local WarningBox, warningStroke, warningGlyph, warningTitle, warningText -- built when first used
        local function showWarning(warning)
            if not WarningBox then
                if warning.Visible == false then return end
                WarningBox = New("Frame", {
                    Name = "WarningBox",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Glass.Warning,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Visible = false,
                }, Scroller)
                Corner(WarningBox, L.CardRadius)
                warningStroke = New("UIStroke", { Color = Glass.Warning, Transparency = 0.45, Thickness = 1 }, WarningBox)
                -- The words stack in a frame of their own: a list lays out every child, and the mark stands beside it.
                local words = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, WarningBox)
                New("UIPadding", {
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 40),
                    PaddingRight = UDim.new(0, 12),
                }, words)
                stackLayout(words, 2)
                warningGlyph = New("TextLabel", {
                    BackgroundColor3 = Glass.Warning,
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(12, 11),
                    Size = UDim2.fromOffset(18, 18),
                    Text = "!",
                    FontFace = FONT_BOLD,
                    TextSize = 13,
                    TextColor3 = Color3.fromRGB(30, 20, 5),
                    ZIndex = 3,
                }, WarningBox)
                Corner(warningGlyph, 9)
                warningTitle = Text(words, { TextSize = 13, TextColor3 = Glass.Warning, Size = UDim2.new(1, 0, 0, 18), LayoutOrder = 1 })
                warningText = Themed(Text(words, {
                    FontFace = FONT_MEDIUM,
                    TextSize = 12,
                    RichText = true,
                    TextWrapped = true,
                    TextTruncate = Enum.TextTruncate.None,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 2,
                }), { TextColor3 = "TextSecondary" })
            end
            WarningBox.Visible = warning.Visible ~= false
            local tone = warning.IsNormal and Glass.Accent or Glass.Warning
            WarningBox.BackgroundColor3 = tone
            warningStroke.Color = tone
            warningGlyph.BackgroundColor3 = tone
            warningGlyph.Text = warning.IsNormal and "i" or "!"
            warningTitle.TextColor3 = tone
            warningTitle.Text = warning.Title or "Notice"
            warningText.Text = warning.Text or ""
        end

        local lastWarning
        function Tab:UpdateWarningBox(warning)
            local queued = lastWarning ~= nil
            lastWarning = warning or {}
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

        table.insert(Window.Tabs, Tab)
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
        tab.RestY = nil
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
        if TabDrag then return end
        local byName, ordered, used = {}, {}, {}
        for _, tab in ipairs(Window.Tabs) do byName[tab.Name] = tab end
        for _, tabName in ipairs(names) do
            local tab = byName[tabName]
            if tab and not used[tab] then
                table.insert(ordered, tab)
                used[tab] = true
            end
        end
        for _, tab in ipairs(Window.Tabs) do
            if not used[tab] then table.insert(ordered, tab) end
        end
        Window.Tabs = ordered
        layout(true)
    end
end
