-------------------------------------------------------------------------------------------------------
-- Window
--
-- CreateWindow builds the glass shell and the shared context `W`, then hands W to Build.Tabs (sidebar,
-- pages, magnetic tabs) and Build.Pill (what it minimises into), which are defined in the next files.
-------------------------------------------------------------------------------------------------------
-- What the player chose on a previous run, before anything is built: their look, or the theme the script asks for.
local function startLook(self, theme)
    applySoundPrefs()
    local look = Looks.Load()
    Looks.Relist()
    if theme and rawget(Themes, theme) and not (look and look.mine) then
        look = { base = theme, paint = {}, set = {}, name = theme }
        self.Theme = theme
    end
    if look then
        Looks.Current = look
        local tokens, painted = Looks.Resolve(look)
        Looks.Painted = painted
        for key, value in pairs(tokens) do Glass[key] = value end -- not Looks.Wear: a fade a script began before the window still has to end
    end
    applyFonts()
    syncScheme()
    if self.ActiveLoading then applyTheme() end
end

-- The glass of a window, with room for popups and tooltips above it. The loading screen is made of it too.
local function newShell(W, name, radius, onTop)
    local ScreenGui = New("ScreenGui", {
        Name = "FishyUI",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ClipToDeviceSafeArea = false, -- hanging over the side of a phone, the window goes on under the notch
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = onTop and 1000 or 100,
    })

    -- Holder carries position, size and scale; the pane inside it clips. Shadow and overlays sit outside the clip.
    local Holder = New("Frame", {
        Name = name,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = false,
        ZIndex = 1,
    }, ScreenGui)
    local Scale = New("UIScale", { Scale = 1 }, Holder)
    GlassShadow(Holder, 22, "ShadowTransparency", 0)

    local Main = New("Frame", {
        Name = "Main",
        Size = UDim2.fromScale(1, 1),
        ClipsDescendants = true,
        ZIndex = 1,
    }, Holder)
    local MainPane = PaneMaterial(Main, radius, 50, true)
    local roundSheen = Sheen(Main, radius)
    W.Swing = Looks.Swing(MainPane.Edge)

    W.ScreenGui, W.Holder, W.Scale, W.Main = ScreenGui, Holder, Scale, Main

    ---------------------------------------------------------------------------------------------------
    -- Overlay: popups, the scrim that closes them, and tooltips. Lives outside the pane so nothing clips it.
    ---------------------------------------------------------------------------------------------------
    local Overlay = New("Frame", {
        Name = "Overlay",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 150,
    }, Holder)
    local Scrim = New("TextButton", {
        Name = "Scrim",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(-4000, -4000),
        Size = UDim2.new(1, 8000, 1, 8000),
        Visible = false,
        ZIndex = 1,
    }, Overlay)
    W.Overlay = Overlay

    -- One at a time, but for what opens out of a popup itself: that lies on it, at the next `level`.
    local popups = {}
    function W:OpenPopup(frame, onClose, stays, level) -- `stays`: a click beside it doesn't close it
        level = level or 1
        W:ClosePopup(level)
        frame.ZIndex = 9 + level
        W:HideTooltip() -- what was pointed at lies behind it now
        frame.Parent = Overlay
        -- Only GuiButtons sink input. A popup's own body and its Frame-based controls (a colour field, a
        -- hue rail, a gradient ramp) let the click fall straight through to the scrim behind them, which
        -- closes the popup the instant you touch it. This catcher sits at the back of every popup and
        -- swallows anything the panel itself didn't sink, so the scrim only ever sees genuine outside
        -- clicks. It is behind everything, so the controls above it still receive their own input.
        if not frame:FindFirstChild("PopupCatcher") then
            New("TextButton", {
                Name = "PopupCatcher",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 0,
            }, frame)
        end
        Scrim.Visible = true
        table.insert(popups, { Frame = frame, OnClose = onClose, Stays = stays })
    end

    function W:ClosePopup(level)
        while #popups >= (level or 1) do
            local popup = table.remove(popups)
            Scrim.Visible = #popups > 0
            if popup.OnClose then popup.OnClose() else popup.Frame:Destroy() end
        end
    end
    function W.Beside(all) if popups[1] and not popups[#popups].Stays then W:ClosePopup(all == true and 1 or #popups) end end
    Scrim.MouseButton1Click:Connect(W.Beside)
    Scrim.MouseButton2Click:Connect(W.Beside)

    function W:ToLocal(absolute)
        return (absolute - Holder.AbsolutePosition) / Scale.Scale
    end

    -- The part of the window that is on the screen, in the window's own pixels: left, top, right, bottom.
    local function inView(all) -- `all`: of the screen, whatever the window covers
        local from = W:ToLocal(ScreenGui.AbsolutePosition)
        local to = from + screenArea() / Scale.Scale
        if all then return from.X, from.Y, to.X, to.Y end
        return math.max(0, from.X), math.max(0, from.Y), math.min(Holder.Size.X.Offset, to.X), math.min(Holder.Size.Y.Offset, to.Y)
    end

    -- Puts a popup under `anchor` (or above it when there isn't room), aligned to the anchor's left edge
    -- when the popup is at least as wide, otherwise to its right edge. Popups above grow upward. `clear` keeps
    -- it off the buttons at the top, where the window is tall enough for that. At the sides it ends where the cards
    -- do. Returns how high it could be under there.
    function W:PlacePopup(frame, anchor, gap, height, clear)
        local topLeft = W:ToLocal(anchor.AbsolutePosition)
        local anchorSize = anchor.AbsoluteSize / Scale.Scale
        local width = frame.Size.X.Offset
        local left, top, right, bottom = inView()
        if clear and bottom - math.max(top, L.PageHeaderHeight) >= height + 16 then top = math.max(top, L.PageHeaderHeight) end
        local x = width >= anchorSize.X - 1 and topLeft.X or (topLeft.X + anchorSize.X - width)
        local pad = L.PagePadding
        x = math.min(math.clamp(x, left + pad, math.max(left + pad, right - width - pad)), math.max(right - width - pad, pad))
        local below = topLeft.Y + anchorSize.Y + gap
        if below + height > bottom - 8 and topLeft.Y - gap - height > top + 8 then
            frame.AnchorPoint = Vector2.new(0, 1)
            -- Growing upward: keep the top edge inside the window.
            frame.Position = UDim2.fromOffset(x, math.max(top + height + 8, math.min(topLeft.Y - gap, bottom - 8)))
        else
            frame.AnchorPoint = Vector2.new(0, 0)
            -- Growing downward: a tall popup (the gradient editor) under a low anchor would otherwise
            -- hang off the bottom of the window, so pull it up until it fits.
            frame.Position = UDim2.fromOffset(x, math.min(math.clamp(below, top + 8, math.max(top + 8, bottom - height - 8)), math.max(bottom, height + 16) - height - 8))
        end
        return bottom - 8 - below
    end

    local Tooltip, TooltipText, TooltipScale, fadeTooltip -- built for the first tooltip shown
    local function buildTooltip()
        Tooltip = New("Frame", {
            Name = "Tooltip",
            Size = UDim2.fromOffset(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            Visible = false,
            ZIndex = 50,
        }, Overlay)
        local pane = PopupMaterial(Tooltip, 8, 20)
        -- The padding is for the words; the light on the glass goes all the way round.
        pane.Edge.Position, pane.Edge.Size = UDim2.fromOffset(-9, -6), UDim2.new(1, 18, 1, 12)
        Pad(Tooltip, 9, 6, 9, 6)
        TooltipText = Themed(Text(Tooltip, {
            FontFace = FONT_MEDIUM,
            TextSize = 12,
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.None,
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 51,
        }), { TextColor3 = "TextSecondary" })
        TooltipScale = New("UIScale", { Scale = 1 }, Tooltip)
        fadeTooltip = Fader({
            { Tooltip, "BackgroundTransparency", "PopupClear" }, { pane.Border, "Transparency", "BorderTransparency" },
            { pane.Edge, "ImageTransparency", Looks.EdgeClear }, { TooltipText, "TextTransparency" },
        })
    end

    local tooltipTarget, tooltipToken, tooltipSeen = nil, 0, 0
    function W:ShowTooltip(target, text)
        tooltipTarget = target
        tooltipToken += 1
        local token = tooltipToken
        -- The next one comes at once when one was just showing. None comes over an open popup or while something is held.
        task.delay(os.clock() - tooltipSeen < 0.3 and 0.05 or 0.35, function()
            if token ~= tooltipToken or tooltipTarget ~= target or not target.Parent or next(Following) then return end
            if popups[1] and not target:IsDescendantOf(popups[#popups].Frame) then return end
            if not Tooltip then buildTooltip() end
            TooltipText.Text = text
            local width = math.min(240, textWidth(text, 12, Enum.Font.GothamMedium) * 1.05 + 2)
            TooltipText.Size = UDim2.fromOffset(width, 0)
            local topLeft = W:ToLocal(target.AbsolutePosition)
            local targetSize = target.AbsoluteSize / Scale.Scale
            local left, _, right = inView(not target:IsDescendantOf(Holder))
            local under = topLeft.Y + targetSize.Y + 6
            -- It may stick out of the window, not of the screen.
            local above = under + 12 + textHeight(text, 12, width) + 8 > W:ToLocal(ScreenGui.AbsolutePosition + screenArea()).Y
            Tooltip.AnchorPoint = Vector2.new(0, above and 1 or 0)
            Tooltip.Position = UDim2.fromOffset(math.clamp(topLeft.X, left + 8, math.max(left + 8, right - width - 26)), above and topLeft.Y - 6 or under)
            if W.Slim and (target == W.SearchButton or target:IsDescendantOf(W.Sidebar)) then -- beside its icon, clear of the next one
                Tooltip.AnchorPoint, Tooltip.Position = Vector2.new(0, 0.5), UDim2.fromOffset(L.SidebarWidth + 4, topLeft.Y + targetSize.Y / 2)
            end
            if not Tooltip.Visible then
                TooltipScale.Scale = 0.92
                fadeTooltip(0)
            end
            Tooltip.Visible = true
            fadeTooltip(1, Motion.Hover)
            Tween(TooltipScale, Motion.Enter, { Scale = 1 })
        end)
    end

    function W:HideTooltip(target) -- or what lies in it
        if target and not (tooltipTarget and (target == tooltipTarget or tooltipTarget:IsDescendantOf(target))) then return end
        tooltipTarget = nil
        tooltipToken += 1
        if not Tooltip or not Tooltip.Visible then return end
        local token = tooltipToken
        tooltipSeen = os.clock()
        fadeTooltip(0, Motion.Exit)
        Tween(TooltipScale, Motion.Exit, { Scale = 0.95 })
        task.delay(Motion.Exit.Time, function()
            if token == tooltipToken then Tooltip.Visible = false end
        end)
    end
    return ScreenGui, Holder, Scale, Main, MainPane, roundSheen
end

function Library:CreateWindow(info)
    local ownSize = info and info.Size ~= nil
    info = merge({
        Title = "",
        Footer = "",
        Icon = nil, -- beside the title
        Position = UDim2.fromOffset(6, 6),
        Size = UDim2.fromOffset(760, 600),
        AutoShow = true,
        Center = true,
        AlwaysOnTop = false,
        CornerRadius = 14,
        NotifySide = "Right",
        ShowCustomCursor = true,
        ToggleKeybind = Enum.KeyCode.RightControl,

        -- FishyUI extras
        Brand = "Fishy Studios", -- subtitle under the window title in the sidebar header; "" hides it
        Theme = nil, -- the theme to start with; a look the player made themselves wins over it
        ThemeSelect = nil, -- the first-run setup is gone; the option is accepted and does nothing
        Blur = false, -- the game behind is no longer blurred; Blur and BlurSize are accepted and do nothing
        Bubble = true, -- minimise into a glass pill on the edge of the screen instead of vanishing
        Satellites = false, -- the floating info pods are gone; the option is accepted and does nothing
        Profile = nil, -- true: who is playing, at the bottom of the sidebar; or { Name, Text, Image }
        -- Also taken: Resizable, DisableSearch, BackgroundImage, Font, UnlockMouseWhileOpen, Compact, and on phones
        -- MobileButtonsSide.
        BubbleText = nil, -- defaults to Title, or "Menu" when there is no title
    }, info)

    self.CornerRadius = info.CornerRadius
    self.NotifySide = info.NotifySide
    self.ShowCustomCursor = info.ShowCustomCursor
    self.ToggleKeybind = info.ToggleKeybind

    startLook(self, info.Theme)
    info.OwnCornerRadius = info.CornerRadius
    info.CornerRadius = Looks.Current.set.WindowCorner or info.CornerRadius
    self.CornerRadius = info.CornerRadius

    local Window = {
        AlwaysOnTop = info.AlwaysOnTop,
        Tabs = {},
        ActiveTab = nil,
        OnTabOrderChanged = nil,
        OnThemeChanged = nil,
    }
    local W = { Info = info, Window = Window, Found = {} } -- Found: what the search looks through
    self.Window = Window

    -- On a phone the window has the size the screen gives it, at a scale a thumb and an eye can use, and its
    -- parts are laid out for that (W.Arrange). `W.Shape`: "desk", or "side" and "up" for how a phone is held.
    local screen = viewportSize()
    local phone = Library.IsMobile and math.min(screen.X, screen.Y) < L.PhoneUnder
    Looks.SizeSet = ownSize and not phone
    W.Phone, W.Flat = phone, phone -- Flat: no cards listed under a tab
    W.Shape = phone and (screen.X > screen.Y and "side" or "up") or "desk"
    local above = not phone and not info.DisableSearch -- the search stands above the tabs; a phone has it in the header
    L.HeaderButtons = (above or info.DisableSearch) and 2 or 3
    if Library.IsMobile then
        L.TabHeight, L.SubHeight, L.SearchHeight = 38, 28, 36
        Springs.TabLens.Height, Springs.Slot.Height = L.TabHeight, L.TabHeight
    end
    if phone then L.SidebarWidth, L.HeaderButton, L.PageHeaderHeight, L.FooterHeight, L.PagePadding = 172, 36, 48, 0, 10 end
    -- What the title of a page leaves clear on the right, so it never runs under the header's buttons.
    L.HeaderReserve = L.PagePadding + L.HeaderButtons * L.HeaderButton + (phone and 8 or 14)

    local vp = viewportSize()
    local size = Vector2.new(info.Size.X.Scale * vp.X + info.Size.X.Offset, info.Size.Y.Scale * vp.Y + info.Size.Y.Offset)
    size = Vector2.new(math.max(size.X, L.MinWindow.X), math.max(size.Y, L.MinWindow.Y))

    local ScreenGui, Holder, Scale, Main, MainPane, roundSheen = newShell(W, "Window", info.CornerRadius, info.AlwaysOnTop)
    local before = self.ScreenGui -- a second window: the first goes with it on unload
    if before then self:OnUnload(function() before:Destroy() end) end
    self.ScreenGui = ScreenGui -- joins the game further down, in one piece
    Holder.Position = info.Center and UDim2.fromScale(0.5, 0.5) or (info.Position + UDim2.fromOffset(size.X / 2, size.Y / 2))
    Holder.Size = UDim2.fromOffset(size.X, size.Y)

    ---------------------------------------------------------------------------------------------------
    -- Sidebar header: the window title with the brand beneath it
    ---------------------------------------------------------------------------------------------------
    local BrandHeader = New("Frame", {
        Name = "BrandHeader",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(L.SidebarInset + 6, 10), -- on the left edge of the tabs' tiles
        Size = UDim2.new(0, L.SidebarWidth - L.SidebarInset * 2, 0, L.BrandHeight - 14),
        ZIndex = 6,
    }, Main)
    local hasBrand, title = info.Brand ~= "", info.Title ~= "" and info.Title or "FishyUI"
    local WindowIcon = info.Icon and Symbol(BrandHeader, info.Icon, nil, 28, 6)
    local textX = WindowIcon and 37 or 0
    if WindowIcon then
        WindowIcon.Position = UDim2.new(0, 12, 0.5, 0)
        if WindowIcon.ImageRectSize.X > 0 then Themed(WindowIcon, { ImageColor3 = "Accent" }) end -- a picture keeps its own colors
    end
    local TitleLabel = Themed(Text(BrandHeader, {
        Name = "Title",
        Text = title,
        TextSize = 16,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, textX, 0.5, hasBrand and -9 or 0),
        Size = UDim2.new(1, -textX, 0, 20),
        ZIndex = 6,
    }), { TextColor3 = "TextPrimary" })
    local BrandLabel
    if hasBrand then
        BrandLabel = Themed(Text(BrandHeader, {
            Name = "Brand",
            Text = info.Brand,
            FontFace = FONT_MEDIUM,
            TextSize = 11,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, textX, 0.5, 10),
            Size = UDim2.new(1, -textX, 0, 14),
            ZIndex = 6,
        }), { TextColor3 = "TextMuted" })
    end

    ---------------------------------------------------------------------------------------------------
    -- Sidebar and content area
    ---------------------------------------------------------------------------------------------------
    local sidebarTop = L.PageHeaderHeight + 2 - L.SidebarPad -- the first tab starts where the cards do, or the search above it
    if above then sidebarTop += L.SearchHeight + 3 end
    local Sidebar = New("ScrollingFrame", {
        Name = "Sidebar",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(L.SidebarInset - L.SidebarPad, sidebarTop),
        CanvasSize = UDim2.new(),
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ZIndex = 5,
    }, Main)
    Pad(Sidebar, L.SidebarPad, L.SidebarPad, L.SidebarPad, L.SidebarPad)

    -- The sidebar's own plate, a little inside the window's edge.
    local SidePlate = Themed(New("Frame", {
        Name = "SidePlate",
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.new(0, L.SidebarWidth - 8, 1, -16),
        ZIndex = 1,
    }, Main), {
        BackgroundColor3 = plateColor("Sidebar"),
        BackgroundTransparency = function() return Looks.Painted.Sidebar and 0.2 or 1 - Glass.CardFill * 0.84 end,
    })
    Shape.Corner(SidePlate, 10, "CardCorner", 12)
    Themed(New("UIGradient", {}, SidePlate), paintBinding("Sidebar", 90))

    local Content = New("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(L.SidebarWidth, 0),
        Size = UDim2.new(1, -L.SidebarWidth, 1, -L.FooterHeight),
        ClipsDescendants = true,
        ZIndex = 5,
    }, Main)

    -- Carried tabs float here: above the pane and unclipped, so they can be taken anywhere.
    local DragLayer = New("Frame", {
        Name = "DragLayer",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 100,
    }, Holder)

    W.Sidebar, W.Content, W.DragLayer = Sidebar, Content, DragLayer

    ---------------------------------------------------------------------------------------------------
    -- Footer text and resize grip
    ---------------------------------------------------------------------------------------------------
    local FooterLabel = Themed(Text(Main, {
        Name = "Footer",
        Text = info.Footer,
        FontFace = FONT_MEDIUM,
        TextSize = 11,
        AnchorPoint = Vector2.new(0, 1),
        Visible = not phone,
        ZIndex = 15,
    }), { TextColor3 = "TextMuted" })
    -- The footer closes the sidebar, and the cards get its strip along the bottom. One too long for that keeps the
    -- strip to itself, and leaves the sidebar to the tabs, as no footer does.
    local placeProfile -- the card of who is playing takes the footer's place, and shows its words
    local function placeFooter()
        if phone then return end
        local room = L.SidebarWidth - L.SidebarInset * 2 - 12
        if placeProfile then room = L.SidebarWidth - 74 end
        local short = textWidth(FooterLabel.Text, 11, Enum.Font.GothamMedium) <= room
        FooterLabel.TextXAlignment = short and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        FooterLabel.Position = short and UDim2.new(0, L.SidebarInset + 6, 1, -14) or UDim2.new(0, L.SidebarWidth, 1, 0)
        FooterLabel.Size = short and UDim2.fromOffset(room, 18) or UDim2.new(1, -L.SidebarWidth - 30, 0, L.FooterHeight)
        Content.Size = UDim2.new(1, -L.SidebarWidth, 1, short and -15 or -L.FooterHeight)
        Sidebar.Size = UDim2.new(0, L.SidebarWidth - 8, 1, -sidebarTop - (short and FooterLabel.Text ~= "" and L.FooterHeight + 6 or 8))
        FooterLabel.Visible = not (placeProfile and short)
        if placeProfile then placeProfile(short and FooterLabel.Text or "") end
        if W.FadeTabs then W.FadeTabs() end
    end
    placeFooter()

    -- Who is playing: a picture, a name and a line under it. Only where a script asks for it, and not on phones,
    -- whose sidebar has no room to spare.
    local ProfileCard
    function Window:SetProfile(who)
        if phone then return end
        if ProfileCard then ProfileCard:Destroy() end
        ProfileCard, placeProfile = nil, nil
        if not who then return placeFooter() end
        who = typeof(who) == "table" and who or {}
        local player = Players.LocalPlayer
        local name = tostring(who.Name or player and player.DisplayName or "Player")
        local card = Themed(New("Frame", {
            Name = "Profile", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, L.SidebarInset + 2, 1, -14), BackgroundTransparency = 0.94, ZIndex = 15,
        }, Main), { BackgroundColor3 = "LensTint" })
        Corner(card, 10)
        GlassEdge(card, 10, 18)
        local face = Themed(New("Frame", { Name = "Face", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 18, 0.5, 0), Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 0.86, ZIndex = 16 }, card), { BackgroundColor3 = "LensTint" })
        Corner(face, 13)
        -- The first letter shows until the picture is there.
        Themed(Text(face, { Text = Looks.Initial(name), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, Size = UDim2.fromScale(1, 1), ZIndex = 16 }, true), { TextColor3 = "TextPrimary" })
        local image = resolveIcon(who.Image) or not who.Image and player and "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=48&h=48"
        if image then Corner(New("ImageLabel", { Name = "Picture", BackgroundTransparency = 1, Image = image, Size = UDim2.fromScale(1, 1), ZIndex = 17 }, face), 13) end
        local title = Themed(Text(card, { Name = "Title", Text = name, TextSize = 13, AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(1, -46, 0, 16), ZIndex = 16 }), { TextColor3 = "TextPrimary" })
        local line = Themed(Text(card, { Name = "Footer", FontFace = FONT_MEDIUM, TextSize = 11, Position = UDim2.fromOffset(38, 21), Size = UDim2.new(1, -46, 0, 14), ZIndex = 16 }), { TextColor3 = "TextMuted" })
        ProfileCard = card
        function placeProfile(footer)
            local slim, text = L.SidebarWidth < 104, tostring(who.Text or footer)
            card.Size = UDim2.fromOffset(slim and 36 or L.SidebarWidth - 20, slim and 36 or 40)
            line.Text, line.Visible, title.Visible = text, text ~= "" and not slim, not slim
            title.Position = UDim2.new(0, 38, 0.5, text ~= "" and -8 or 0)
            Sidebar.Size = UDim2.new(0, L.SidebarWidth - 8, 1, -sidebarTop - (slim and 53 or 57))
        end
        placeFooter()
    end

    local gripSize = Library.IsMobile and 34 or L.ResizeGrip -- a finger needs more of it than the arrow shows
    local ResizeGrip = New("TextButton", {
        Name = "ResizeGrip",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -2, 1, -2), -- its arrow lies below the page, clear of cards and scrollbar
        Size = UDim2.fromOffset(gripSize, gripSize),
        Visible = not phone and info.Resizable ~= false,
        ZIndex = 25,
    }, Main)
    local gripLines = {}
    -- Shaft from (6,6) to the tip at (13,13), plus the two arrowhead strokes meeting at the tip.
    for _, stroke in ipairs({
        { center = Vector2.new(9.5, 9.5), size = Vector2.new(9, 1.5), rotation = 45 },
        { center = Vector2.new(10.75, 13), size = Vector2.new(5, 1.5), rotation = 0 },
        { center = Vector2.new(13, 10.75), size = Vector2.new(1.5, 5), rotation = 0 },
    }) do
        table.insert(gripLines, Themed(New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(gripSize - L.ResizeGrip + stroke.center.X, gripSize - L.ResizeGrip + stroke.center.Y),
            Size = UDim2.fromOffset(stroke.size.X, stroke.size.Y),
            Rotation = stroke.rotation,
            BackgroundTransparency = 0.35,
            ZIndex = 26,
        }, ResizeGrip), { BackgroundColor3 = "Glyph" }))
    end

    local windowResize, madeAt
    local function paintGrip(active)
        for _, line in ipairs(gripLines) do
            Tween(line, Motion.Hover, {
                BackgroundColor3 = active and Glass.Accent or Glass.Glyph,
                BackgroundTransparency = active and 0 or 0.35,
            })
        end
    end
    ResizeGrip.MouseEnter:Connect(function() paintGrip(true) end)
    ResizeGrip.MouseLeave:Connect(function()
        if not windowResize then paintGrip(false) end
    end)
    ResizeGrip.InputBegan:Connect(function(input)
        if not isPointer(input) or W.Customizing then return end
        windowResize = true
        paintGrip(true)
        local start, p, startW, startH = input.Position, Holder.Position, Holder.Size.X.Offset, Holder.Size.Y.Offset
        follow(input, function(position)
            local scale = Scale.Scale
            local vp = screenArea()
            local delta = position - start
            local w = math.clamp(startW + delta.X / scale, L.MinWindow.X, math.max(L.MinWindow.X, vp.X * L.ViewportFill / scale))
            local h = math.clamp(startH + delta.Y / scale, L.MinWindow.Y, math.max(L.MinWindow.Y, vp.Y * L.ViewportFill / scale))
            Holder.Size = UDim2.fromOffset(w, h)
            -- Anchored at the centre, so shift by half the growth to keep the top-left corner put. Made narrow while
            -- it hangs off the left, it stays in reach.
            Holder.Position = W.KeepInReach(UDim2.new(p.X.Scale, p.X.Offset + (w - startW) * scale / 2, p.Y.Scale, p.Y.Offset + (h - startH) * scale / 2), scale)
        end, function()
            windowResize, madeAt = false, Scale.Scale -- it stays as large as it was made, until the screen or the menu scale changes
            paintGrip(false)
        end)
    end)

    ---------------------------------------------------------------------------------------------------
    -- Window drag: from the sidebar header or any page header. The window stays where it is dropped, partly off
    -- the screen too, as long as enough of a header shows to drag it back by. Pushed further than that off the
    -- left or right, it pours into the pill on that side.
    ---------------------------------------------------------------------------------------------------
    -- Where the window's top left corner may lie at `scale`: left, right, top, bottom.
    local function reach(scale)
        local area, size = screenArea(), Holder.Size
        return (L.HeaderReserve + L.Grip - size.X.Offset) * scale, -- the header's buttons don't drag
            area.X - (L.SidebarInset + 8 + L.Grip) * scale,
            phone and 6 or math.clamp(area.Y - size.Y.Offset * scale, 0, screenTop()),
            area.Y - (BrandHeader.Position.Y.Offset + 30) * scale
    end
    local function cornerAt(position, scale)
        local area = screenArea()
        return position.X.Scale * area.X + position.X.Offset - Holder.Size.X.Offset * scale / 2,
            position.Y.Scale * area.Y + position.Y.Offset - Holder.Size.Y.Offset * scale / 2
    end

    -- `position`, moved as little as it takes to be able to grab the window there.
    function W.KeepInReach(position, scale)
        local x, y = cornerAt(position, scale)
        local left, right, top, bottom = reach(scale)
        return position + UDim2.fromOffset(math.max(left, math.min(x, right)) - x, math.max(top, math.min(y, bottom)) - y)
    end

    -- The window let go of: it runs out and stops, without going past where it stops. Whatever else moves the window
    -- meanwhile takes it over.
    local coast = { Whole = true, x = 0, y = 0, vx = 0, vy = 0 }
    local function glide(to, speed, stiffness)
        coast.x, coast.y, coast.vx, coast.vy = Holder.Position.X.Offset, Holder.Position.Y.Offset, speed.X, speed.Y
        coast.to, coast.stiffness, coast.seen = to, stiffness, Holder.Position
        Animator.Wake(coast)
    end
    function coast:Step(dt)
        if Holder.Position ~= self.seen then return false end
        local to = self.to
        self.x, self.vx = Animator.Solve(self.x, self.vx, to.X.Offset, self.stiffness, 1, dt)
        self.y, self.vy = Animator.Solve(self.y, self.vy, to.Y.Offset, self.stiffness, 1, dt)
        local moving = math.abs(self.x - to.X.Offset) + math.abs(self.y - to.Y.Offset) > 0.4 or math.abs(self.vx) + math.abs(self.vy) > 6
        -- Whole pixels: UDim2 cuts an offset down, and the window would come to rest a pixel off.
        self.seen = moving and UDim2.new(to.X.Scale, math.floor(self.x + 0.5), to.Y.Scale, math.floor(self.y + 0.5)) or to
        Holder.Position = self.seen
        return moving
    end
    -- Past where it may go it still follows, less and less.
    local function beyond(over, room) return room * (1 - math.exp(-over / (room * 2.5))) end

    local movedTo -- where a phone's sideways window was dropped
    local function drop(origin, speed)
        local x = cornerAt(Holder.Position, Scale.Scale)
        local left, right = reach(Scale.Scale)
        if x < left - 12 or x > right + 12 then -- a little slack: brought back just far enough, a slip of the finger isn't a shove
            if Window.ActiveTab then return W.EnterPill(x < left and "Left" or "Right", origin) end
        end
        speed = Vector2.new(math.clamp(speed.X, -750, 750), math.clamp(speed.Y, -750, 750))
        local to = W.KeepInReach(Holder.Position + UDim2.fromOffset(speed.X * 0.08, speed.Y * 0.08), Scale.Scale)
        to = UDim2.new(to.X.Scale, math.floor(to.X.Offset + 0.5), to.Y.Scale, math.floor(to.Y.Offset + 0.5))
        movedTo, W.RestAt = to, to
        glide(to, speed, Feel.Glide)
    end

    -- The finger that has the window. Another one on it takes it over; a phone that is turned lets go of it.
    local held
    local function hold(input, onMove, onEnd)
        held = input
        follow(input, function(position) if held == input then onMove(position) end end, function(speed) if held == input then onEnd(speed) end end)
    end

    function W:BindDrag(handle)
        handle.InputBegan:Connect(function(input)
            -- The editor holds the window in place next to itself.
            if not isPointer(input) or W.Customizing or Library.CantDragForced then return end
            if W.GoingHome then W.GoingHome:Cancel() end
            if W.Shape == "up" then return W.PullSheet(input) end
            coast.seen = nil -- caught
            local start, origin = input.Position, Holder.Position
            local _, from = cornerAt(origin, Scale.Scale)
            local _, _, top, bottom = reach(Scale.Scale)
            top, bottom = math.min(top, from) - from, math.max(bottom, from) - from
            local moved, last = false, start
            hold(input, function(position)
                local delta = position - start
                W.Swing(0, (position.X - last.X) * 9 + (position.Y - last.Y) * 5)
                last = position
                moved = moved or delta.Magnitude > 2
                local y = math.clamp(delta.Y, top, bottom)
                y += math.sign(delta.Y - y) * beyond(math.abs(delta.Y - y), 24)
                Holder.Position = origin + UDim2.fromOffset(delta.X, y)
            end, function(speed)
                if moved then drop(origin, speed) end
            end)
        end)
    end
    BrandHeader.Active = true
    W:BindDrag(BrandHeader)

    ---------------------------------------------------------------------------------------------------
    -- Phones. Sideways: the names on the left, two columns beside them. Upright: a sheet from the bottom
    -- with one column, the tabs in a bar under it, and a grabber that pulls it down to the pill.
    ---------------------------------------------------------------------------------------------------
    local phoneScale, Grabber = 1, nil
    function W.PullSheet(input)
        coast.seen = nil
        local rest = W.RestAt or Holder.Position
        local start, pulled = input.Position.Y - Holder.Position.Y.Offset + rest.Y.Offset, 0
        hold(input, function(position)
            pulled = position.Y - start
            Holder.Position = rest + UDim2.fromOffset(0, pulled > 0 and pulled or -beyond(-pulled, 10))
        end, function(speed)
            -- Far enough or fast enough it goes; pushed back up at the last moment it stays.
            if speed.Y > -200 and (pulled > 90 or pulled > 12 and speed.Y > 700) then
                W.AfterPour = function() Holder.Position = rest end
                Library:Toggle(false)
            elseif pulled ~= 0 then
                glide(rest, speed, Feel.Move)
            end
        end)
    end

    function W.Arrange()
        if not phone then return end
        held, W.AfterPour = nil, nil
        local room = screenArea()
        local up = room.Y > room.X
        local shape = up and "up" or "side"
        if W.Shape ~= shape then W:ClosePopup() end -- what is open lies where its button was
        W.Shape = shape
        if up then
            phoneScale = math.clamp((room.X - 12) / 322, 0.95, 1.25)
            local width, height = math.min(room.X - 12, 540), math.min(room.Y * 0.72, 640) -- a small tablet is wider than one column needs
            Holder.Size = UDim2.fromOffset(math.floor(width / phoneScale), math.floor(height / phoneScale))
            Holder.Position = UDim2.new(0.5, 0, 1, -math.floor(height / 2) - 4)
        else
            phoneScale = math.clamp((room.X - 16) / 636, 0.9, 1.25)
            local width, height = math.min(room.X - 16, 820), math.min(room.Y - 12, 540)
            Holder.Size = UDim2.fromOffset(math.floor(width / phoneScale), math.floor(height / phoneScale))
            Holder.Position = W.KeepInReach(movedTo or UDim2.fromScale(0.5, 0.5), W:FitScale())
        end
        W.RestAt = Holder.Position
        Scale.Scale = W:FitScale()
        BrandHeader.Visible = not up
        local indent = 0
        if up then
            local bar = 60
            Sidebar.Position, Sidebar.Size = UDim2.new(0, 6, 1, -bar - 8), UDim2.new(1, -12, 0, bar + 4)
            Sidebar.ScrollingDirection = Enum.ScrollingDirection.X
            SidePlate.Position, SidePlate.Size = UDim2.new(0, 6, 1, -bar - 6), UDim2.new(1, -12, 0, bar)
            Content.Position, Content.Size = UDim2.fromOffset(0, 8), UDim2.new(1, 0, 1, -bar - 18)
            if not Grabber then
                Grabber = Themed(New("Frame", {
                    Name = "Grabber", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(34, 4),
                    BackgroundTransparency = 0.5, ZIndex = 22,
                }, Main), { BackgroundColor3 = "Rim" })
                Corner(Grabber, 2)
            end
        else
            -- Roblox's own buttons lie on the top left corner. Where the window reaches under them, its title and
            -- its names start below.
            local free = GuiService.TopbarInset
            local left, top = (room.X - Holder.Size.X.Offset * phoneScale) / 2, (room.Y - Holder.Size.Y.Offset * phoneScale) / 2
            local below = if free.Min.X > left + 20 then math.max(0, (free.Max.Y - top) / phoneScale - 8) else 0
            local head = L.BrandHeight + 2 + below
            BrandHeader.Position = UDim2.fromOffset(L.SidebarInset + 6, 12 + below)
            Sidebar.Position, Sidebar.Size = UDim2.fromOffset(8, head - L.SidebarPad), UDim2.new(0, L.SidebarWidth - 8, 1, -head - 8 + L.SidebarPad)
            Sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
            SidePlate.Position, SidePlate.Size = UDim2.fromOffset(8, 8), UDim2.new(0, L.SidebarWidth - 8, 1, -16)
            Content.Position, Content.Size = UDim2.fromOffset(L.SidebarWidth, 0), UDim2.new(1, -L.SidebarWidth, 1, 0)
            -- More of those buttons (voice, camera) can reach past the names: the page's title moves over.
            indent = math.max(0, math.ceil((free.Min.X - left) / phoneScale) - L.SidebarWidth - L.PagePadding)
        end
        W.TitleIndent = indent
        if Grabber then Grabber.Visible = up end
        for _, button in ipairs({ W.MinimizeButton, W.CustomizeButton, W.SearchButton or nil }) do
            button.Position = UDim2.new(1, button.Position.X.Offset, 0, up and 14 or 6)
        end
        W.HeaderKey.Position = UDim2.new(1, -10, 0, up and 17 or 9)
        if W.ArrangeTabs then W.ArrangeTabs() end
        W.AskAgain()
    end

    ---------------------------------------------------------------------------------------------------
    -- Header buttons: minimise, and customize next to it
    ---------------------------------------------------------------------------------------------------
    -- They share one piece of glass, split by hairlines.
    local HeaderKey = Themed(New("Frame", {
        Name = "HeaderKey",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -L.PagePadding, 0, 15),
        Size = UDim2.fromOffset(L.HeaderButtons * L.HeaderButton, 30),
        BackgroundTransparency = 0.88,
        ZIndex = 19,
    }, Main), { BackgroundColor3 = "LensTint" })
    Corner(HeaderKey, 10)
    Themed(New("UIStroke", { Transparency = 0.7 }, HeaderKey), { Color = "Rim" })
    GlassEdge(HeaderKey, 10, 19)
    for i = 1, L.HeaderButtons - 1 do
        Themed(New("Frame", {
            Name = "Split",
            Position = UDim2.new(i / L.HeaderButtons, 0, 0, 8),
            Size = UDim2.new(0, 1, 1, -16),
            BackgroundTransparency = 0.8,
            ZIndex = 20,
        }, HeaderKey), { BackgroundColor3 = "Rim" })
    end
    W.HeaderKey = HeaderKey
    local MinimizeButton = HeaderButton(Main, "Minimize", 0)
    local MinimizeBar = Themed(New("Frame", {
        Name = "Bar",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(11, 2),
        ZIndex = 21,
    }, MinimizeButton), { BackgroundColor3 = "TextPrimary" })
    Corner(MinimizeBar, 1)
    MinimizeButton.MouseEnter:Connect(function() Tween(MinimizeBar, Motion.Hover, { Size = UDim2.fromOffset(13, 2) }) end)
    MinimizeButton.MouseLeave:Connect(function() Tween(MinimizeBar, Motion.Leave, { Size = UDim2.fromOffset(11, 2) }) end)
    MinimizeButton.MouseButton1Click:Connect(function() Library:Toggle(false) end)

    -- Customize: the look editor, which opens beside the window.
    local CustomizeButton = HeaderButton(Main, "Customize", 1)
    Looks.CustomizeSign(CustomizeButton, 21)
    CustomizeButton.MouseButton1Click:Connect(function() Library:OpenCustomize() end)
    local SearchButton, SearchWords = not info.DisableSearch and not above and HeaderButton(Main, "Search", 2), nil
    if above then
        SearchButton = Themed(New("TextButton", {
            Name = "Search", Position = UDim2.fromOffset(L.SidebarInset + 4, sidebarTop - L.SearchHeight - 5), Size = UDim2.fromOffset(L.SidebarWidth - 24, L.SearchHeight), ZIndex = 9,
        }, Main), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
        Corner(SearchButton, L.TabRadius)
        local rim = Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.78 }, SearchButton), { Color = trackRim })
        SearchWords = Themed(Text(SearchButton, {
            Name = "Hint", Text = "Find a tab or setting", FontFace = FONT_MEDIUM, TextSize = 12, Position = UDim2.fromOffset(L.LabelX - 4, 0), Size = UDim2.new(1, -(L.LabelX + 4), 1, 0), ZIndex = 10,
        }), { TextColor3 = "TextMuted" })
        SearchButton.MouseEnter:Connect(function() Tween(rim, Motion.Hover, { Transparency = 0.5 }) end)
        SearchButton.MouseLeave:Connect(function() Tween(rim, Motion.Leave, { Transparency = 0.78 }) end)
        SearchButton.MouseButton1Click:Connect(function() playSound("Press") end)
        bindTooltip(SearchButton, function() return W.Slim and "Find a tab or setting" end, W)
    end
    local lens = SearchButton and Symbol(SearchButton, "search", nil, 15, 21)
    if lens then
        lens.Position = above and UDim2.new(0, L.RailX - 4, 0.5, 0) or UDim2.fromScale(0.5, 0.5) -- in line with the tabs' icons
        Themed(lens, { ImageColor3 = "TextPrimary" })
    end
    W.MinimizeButton, W.CustomizeButton, W.SearchButton = MinimizeButton, CustomizeButton, SearchButton

    -- A button that is Modal frees the mouse for as long as it shows.
    if info.UnlockMouseWhileOpen then MinimizeButton.Modal = true end

    function W:OnThemeChanged() W.FadeTabs() end

    ---------------------------------------------------------------------------------------------------
    -- Keybind list and scale
    ---------------------------------------------------------------------------------------------------
    -- Most menus never show the keybind list, so it is built when a script first reaches for it.
    self.Tabs, self.Dialogues = {}, {}
    local other = getmetatable(self).__index
    setmetatable(self, { __index = function(library, key)
        if key ~= "KeybindFrame" and key ~= "KeybindMenu" and key ~= "KeybindContainer" or library.Unloaded then return other(library, key) end
        Build.KeybindFrame(ScreenGui)
        return rawget(library, key)
    end })

    -- On a small screen the window gets smaller, and so less of a page shows at once, before its words get hard to read.
    -- It has the size it was given again as soon as there is room.
    local wanted, fitted = size, nil
    local function fitSize()
        local now = Holder.Size
        if phone or now.X.Scale ~= 0 or now.Y.Scale ~= 0 then return end
        if fitted and now ~= fitted then wanted = Vector2.new(now.X.Offset, now.Y.Offset) end -- pulled bigger or smaller, or set by a script
        local scale, room = Looks.Scale(), screenArea() * L.ViewportFill
        local least = if scale > 1 and not Library.IsMobile then scale else math.min(scale, Library.IsMobile and 1 or scale * 0.85)
        local at = math.clamp(math.min(room.X / wanted.X, room.Y / wanted.Y), least, scale)
        local function side(axis) return math.clamp(math.floor(room[axis] / at), math.min(L.MinWindow[axis], wanted[axis]), wanted[axis]) end
        fitted = UDim2.fromOffset(side("X"), side("Y"))
        if now ~= fitted then Holder.Size = fitted end
    end

    function W:FitScale()
        if phone then return phoneScale * math.min(1, Library.DPIScale) end -- it fills the screen already
        local vp = screenArea()
        local s = Holder.Size
        return math.min(madeAt or Looks.Scale(), math.max(0.4, math.min(vp.X * L.ViewportFill / s.X.Offset, vp.Y * L.ViewportFill / s.Y.Offset)))
    end

    function Window:_rescale()
        madeAt = nil
        W.Arrange()
        fitSize()
        if W.Customizing then return W.Customizing.Place(true) end
        -- Told as moves too, or one still on its way would write over them.
        local scale = W:FitScale()
        local at = if phone then W.RestAt else W.KeepInReach(W.CustomizeHome or Holder.Position, scale)
        Tween(Scale, Motion.Now, { Scale = scale })
        Tween(Holder, Motion.Now, { Position = at })
        Scale.Scale, Holder.Position = scale, at
    end

    Telemetry.Start()
    Build.Tabs(W)
    Build.Pill(W)
    if SearchButton then Build.Search(W, SearchButton) end
    Build.Dialog(W)
    -- The floating info pods and pinned controls are gone. A script that reached for them finds an empty list.
    W.Pods = {}
    W.OpenAttachments = function() end
    W.PinControl = function() end
    Build.Customize(W)
    W.OpenCursors = function() end

    screenKnown, topKnown = nil, nil
    mountGui(ScreenGui)
    if not info.Center and not phone then -- the place is that of its top left corner, however large it is drawn
        fitSize()
        Holder.Position = info.Position + UDim2.fromOffset(Holder.Size.X.Offset * W:FitScale() / 2, Holder.Size.Y.Offset * W:FitScale() / 2)
    end
    Window:_rescale() -- a place given for a larger screen may lie outside this one

    local drawnAt = Looks.Scale()
    local function screenChanged()
        screenKnown, topKnown = nil, nil
        Window:_rescale()
        W.OnViewportChanged()
        if drawnAt ~= Looks.Scale() then -- to or from a 4K screen
            drawnAt = Looks.Scale()
            Library:_rescaleRest()
        end
    end
    local camera = Workspace.CurrentCamera
    if camera then
        Library:GiveSignal(camera:GetPropertyChangedSignal("ViewportSize"):Connect(screenChanged))
    end
    -- A phone's notch moves to another side when it is turned, which the camera doesn't say.
    Library:GiveSignal(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(screenChanged))

    if phone then
        Library:GiveSignal(GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(screenChanged))
    end

    Library:GiveSignal(UserInputService.InputBegan:Connect(function(input)
        if not Library.PlayerActed and Holder.Visible and isPointer(input) then
            local at, topLeft, extent = input.Position, Holder.AbsolutePosition, Holder.AbsoluteSize
            Library.PlayerActed = at.X >= topLeft.X and at.Y >= topLeft.Y and at.X <= topLeft.X + extent.X and at.Y <= topLeft.Y + extent.Y
        end
        if Library.Window ~= Window or UserInputService:GetFocusedTextBox() then return end -- keys are for the newest window
        if input.KeyCode == Enum.KeyCode.F and W.OpenSearch and not W.Listening and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then W:OpenSearch() end
        local key = resolveKeyCode(Library.ToggleKeybind)
        if key and input.KeyCode == key and not W.Listening then Library:Toggle() end
    end))

    ---------------------------------------------------------------------------------------------------
    -- Public window API
    ---------------------------------------------------------------------------------------------------
    local picture
    function Window:SetCornerRadius(radius)
        Library.CornerRadius = radius
        MainPane.Corner.CornerRadius = UDim.new(0, radius)
        MainPane.Edge.SliceScale = Looks.EdgeScale(radius)
        roundSheen(radius)
        if picture then picture.UICorner.CornerRadius = UDim.new(0, radius) end
        if W.Customizing then W.Customizing.Corner(radius) end
    end

    function Window:SetFooter(text)
        FooterLabel.Text = text
        placeFooter()
    end

    local function showTitle() TitleLabel.Text = W.Slim and (WindowIcon and "" or Looks.Initial(title)) or title end
    function Window:SetTitle(text)
        title = text
        showTitle()
        W.RetitlePill(text)
    end
    Window.ChangeTitle = Window.SetTitle
    function Window:Toggle(value) Library:Toggle(value) end

    ---------------------------------------------------------------------------------------------------
    -- The sidebar's width, and the slim one. Not on phones, which have a layout of their own.
    ---------------------------------------------------------------------------------------------------
    local wideWas = L.SidebarWidth
    function Window:GetSidebarWidth() return L.SidebarWidth end
    function Window:IsSidebarCompacted() return W.Slim == true end
    function Window:SetCompact(value) Window:SetSidebarWidth(value and 0 or wideWas) end
    function Window:SetSidebarWidth(width)
        if phone then return end
        local slim = width < 104
        if slim then width = 56 else
            width = math.floor(math.clamp(width, 148, math.max(148, Holder.Size.X.Offset - 392)))
            wideWas = width
        end
        L.SidebarWidth = width
        BrandHeader.Size = UDim2.fromOffset(width - L.SidebarInset * 2, L.BrandHeight - 14)
        SidePlate.Size, Content.Position = UDim2.new(0, width - 8, 1, -16), UDim2.fromOffset(width, 0)
        placeFooter()
        W.Slim, W.Flat = slim, slim
        showTitle()
        TitleLabel.Position = UDim2.new(0, slim and 8 or textX, 0.5, hasBrand and not slim and -9 or 0)
        if WindowIcon then WindowIcon.Position = UDim2.new(0, slim and 14 or 12, 0.5, 0) end -- in the middle of the plate
        if BrandLabel then BrandLabel.Visible = not slim end
        if SearchWords then SearchWords.Visible, SearchButton.Size = not slim, UDim2.fromOffset(width - 24, L.SearchHeight) end
        W.SlimTabs()
    end

    -- A picture behind everything, faint enough to read over; "" takes it away.
    function Window:SetBackgroundImage(image)
        if not picture then
            picture = New("ImageLabel", { Name = "Picture", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, ImageTransparency = 0.7, ZIndex = 1 }, Main)
            Corner(picture, Library.CornerRadius)
        end
        picture.Image = resolveIcon(image) or ""
    end
    if (info.BackgroundImage or "") ~= "" then Window:SetBackgroundImage(info.BackgroundImage) end
    -- The menu has its own way of moving, and a place at the edge of the screen: the pill.
    function Window:SetAnimations() end
    function Window:SetSnapping() end

    function Window:SetAlwaysOnTop(value)
        Window.AlwaysOnTop = value
        ScreenGui.DisplayOrder = value and 1000 or 100
    end

    Window._W = W
    Window.Holder = Holder
    Window.Main, Window.MainFrame = Main, Holder

    -- The first-run setup is gone. A script that asks for it goes straight on to what comes after.
    function Window:ShowSetup(callback)
        if callback then callback() else Library:Toggle(true) end
    end

    if info.Profile then Window:SetProfile(info.Profile) end
    if info.Compact or info.SidebarCompacted then Window:SetCompact(true) end
    if info.Font then Library[typeof(info.Font) == "string" and "SetFontFamily" or "SetFont"](Library, info.Font) end
    if info.AutoShow then Library:Toggle(true) end
    return Window
end
