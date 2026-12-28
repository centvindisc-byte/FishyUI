-------------------------------------------------------------------------------------------------------
-- Loading screen: a small window of the same glass that shows how far a script has come, before or over the menu.
-- It has a page for errors, and one beside it that takes the library's own controls. The menu opens when it is done.
-------------------------------------------------------------------------------------------------------
do
local TOP, PAD, BELOW = 48, 16, 220
local WORDS = { FontFace = FONT_MEDIUM, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.fromScale(1, 0) }

local LoadingDefaults = {
    Title = "FishyUI",
    IconSize = UDim2.fromOffset(30, 30),
    LoadingIconTweenTime = 1, -- seconds a turn of the icon takes; 0 stops it
    CurrentStep = 0,
    TotalSteps = 10,
    ShowSidebar = false,
    AutoResizeHeight = false,
    AlwaysOnTop = true,
    WindowWidth = 450,
    WindowHeight = 275,
    ContentWidth = 450, -- with the page beside it
    SidebarWidth = 250,

    IsError = false,
    Destroyed = false,
}

function Library:CreateLoading(info)
    if self.ActiveLoading then
        warn("[FishyUI] there is a loading screen already")
        return self.ActiveLoading
    end
    startLook(self)
    local Loading = merge(LoadingDefaults, info)
    Loading.BaseWindowHeight, Loading.WindowErrorHeight = Loading.WindowHeight, Loading.WindowHeight

    local W = { Info = Loading, Window = {}, Found = {} }
    local gui, Holder, Scale, Main = newShell(W, "Loading", Looks.Current.set.WindowCorner or self.CornerRadius, Loading.AlwaysOnTop)
    Loading.ScreenGui = gui
    Holder.Position, Holder.Visible, Main.Active, Scale.Scale = UDim2.fromScale(0.5, 0.5), true, true, 0.9
    Build.Dialog(W)

    local function blank(name, parent, order)
        return New("Frame", { Name = name, BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 3 }, parent)
    end
    -- A picture as it is, or one of the library's icons in the accent.
    local function picture(parent, icon, size, color)
        local found = findIcon(icon)
        return found and Library:CreateIcon(found, {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = size,
            ImageColor3 = function() return color or found.IconName and Glass.Accent or Color3.new(1, 1, 1) end,
        }, false, parent)
    end

    -- The title, which is what it is dragged by.
    local bar, left = blank("TopBar", Main), PAD
    bar.Active = true
    bar.InputBegan:Connect(function(input)
        if not isPointer(input) then return end
        local start, from = input.Position, Holder.Position
        follow(input, function(position) Holder.Position = from + UDim2.fromOffset(position.X - start.X, position.Y - start.Y) end)
    end)
    local mark = picture(bar, Loading.Icon, Loading.IconSize)
    if mark then
        local wide = Loading.IconSize.X.Offset
        mark.Position, left = UDim2.new(0, PAD + wide / 2, 0.5, 0), PAD + wide + 10
    end
    Themed(Text(bar, { Text = Loading.Title, TextSize = 16, Position = UDim2.fromOffset(left, 0), Size = UDim2.new(1, -left - PAD, 1, 0) }), { TextColor3 = "TextPrimary" })
    Themed(New("Frame", { Position = UDim2.new(0, PAD, 1, 0), Size = UDim2.new(1, -PAD * 2, 0, 1), BackgroundTransparency = 0.82 }, bar), { BackgroundColor3 = "Rim" })

    -- Its pages have the size they will have at once, and the window grows or shrinks around them.
    local function page(top, gap, align)
        local frame = blank("Page", Main)
        frame.Position = UDim2.fromOffset(PAD, top)
        return frame, stackLayout(frame, gap), function(order, size, color, font)
            return Themed(Text(frame, merge(WORDS, { LayoutOrder = order, TextSize = size, TextXAlignment = align, FontFace = font or FONT_MEDIUM })), { TextColor3 = color })
        end
    end
    local waiting, waitingList, say = page(TOP, 12, Enum.TextXAlignment.Center)
    waitingList.VerticalAlignment = Enum.VerticalAlignment.Center
    local place = blank("IconHolder", waiting, 1)
    place.Size = UDim2.fromOffset(64, 64)
    local message, description = say(2, 16, "TextPrimary", FONT_BOLD), say(3, 13, "TextSecondary")
    message.Visible, description.Visible = false, false
    local steps, put = blank("Steps", waiting, 4), PropertyCache()
    local empty, lit = Looks.Bar(steps, 1, "TextMuted", put), Looks.Bar(steps, 2, "Accent", put)
    local count = say(5, 12, "TextMuted")

    local failed, failedList, tell = page(TOP + PAD, 8, Enum.TextXAlignment.Left)
    failed.Visible = false
    tell(1, 16, "Danger", FONT_BOLD).Text = "Error"
    local problem, answers = tell(2, 13, "TextSecondary"), blank("Buttons", failed, 3)
    answers.Size, answers.AutomaticSize = UDim2.fromScale(1, 0), Enum.AutomaticSize.Y

    -- What turns while it waits: a ring of light, or the picture a script gives.
    local turn
    local function spin()
        if Loading.Destroyed then return end
        if turn then turn:Cancel() end
        place:ClearAllChildren()
        local color = Loading.LoadingIconColor
        local turning = picture(place, Loading.LoadingIcon, UDim2.fromScale(1, 1), color)
        if not turning then
            local ring = New("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(44, 44) }, place)
            New("UICorner", { CornerRadius = UDim.new(0.5, 0) }, ring)
            turning = New("UIGradient", { Transparency = Ramp(0, 0, 0.35, 0.1, 0.8, 0.85, 1, 0.9) }, Themed(New("UIStroke", { Thickness = 4 }, ring), { Color = function() return color or Glass.Accent end }))
        end
        local seconds = Loading.LoadingIconTweenTime
        turn = seconds > 0 and Tween(turning, TweenInfo.new(seconds, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
    end
    Looks.Setters(Loading, { "LoadingIcon", "LoadingIconColor", "LoadingIconTweenTime" }, spin)
    spin()

    -- The page beside it is a card like any other: what is on it is built when it is first shown.
    local side = blank("SideBar", Main)
    side.Visible = false
    local card = New("Frame", { Position = UDim2.fromOffset(0, 8), Size = UDim2.new(1, -8, 1, -16) }, side)
    CardMaterial(card, 10)
    local scroller = Themed(New("ScrollingFrame", {
        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2,
    }, card), { ScrollBarImageColor3 = "Rim" })
    local room = UDim.new(0, 12)
    New("UIPadding", { PaddingTop = room, PaddingBottom = room, PaddingLeft = room, PaddingRight = room }, scroller)
    stackLayout(scroller, L.ElementGap)
    local host = newHost(W)
    local scope, Sidebar = host.Scope, newContainer(W, host)
    function host.Attach() end
    Sidebar.Frame, Sidebar.Container, Sidebar.BoxHolder, Sidebar.Tab, Loading.Sidebar = scroller, scroller, scroller, Sidebar, Sidebar
    Sidebar.Elements, Sidebar.DependencyBoxes, Sidebar.DependencyGroupboxes, Sidebar.Tabboxes = {}, {}, {}, {}
    function Sidebar:Resize() end -- it always fits what is on it

    local function progress()
        Loading.CurrentStep = math.clamp(Loading.CurrentStep, 0, Loading.TotalSteps)
        local cells = steps.Size.X.Offset // TIMER_CELL
        empty(0, cells, cells, cells * TIMER_CELL, 0.78)
        lit(0, math.floor(cells * Loading.CurrentStep / math.max(1, Loading.TotalSteps) + 0.5), cells, cells * TIMER_CELL, 0)
        count.Text = string.format("%d/%d", Loading.CurrentStep, Loading.TotalSteps)
    end
    Looks.Setters(Loading, { "CurrentStep", "TotalSteps" }, progress)

    local function measured(list) return list.AbsoluteContentSize.Y / Scale.Scale end
    function Loading:UpdateLayout()
        if Loading.Destroyed then return end
        local shown, screen = Loading.ShowSidebar, viewportSize()
        local upright = Library.IsMobile and screen.X < screen.Y
        local wide = shown and Loading.ContentWidth or Loading.WindowWidth
        if upright then wide = math.min(wide, screen.X - 24) end
        local words = wide - PAD * 2
        bar.Size, failed.Size = UDim2.fromOffset(wide, TOP), UDim2.fromOffset(words, 0)
        if Loading.IsError then Loading:RecalculateErrorHeight() end
        local high = Loading.IsError and Loading.WindowErrorHeight or Loading.WindowHeight
        waiting.Size = UDim2.fromOffset(words, high - TOP)
        steps.Size = UDim2.fromOffset(math.clamp(words * 0.7 // TIMER_CELL, 1, TIMER_CELLS) * TIMER_CELL, 4)
        progress()

        -- A phone held upright has no room beside it, so there the other page goes below.
        local size = Vector2.new(wide, high)
        if upright then
            side.Position, side.Size = UDim2.fromOffset(8, high), UDim2.fromOffset(wide - 8, BELOW)
            if shown then size += Vector2.new(0, BELOW) end
        else
            side.Position, side.Size = UDim2.fromOffset(wide, 0), UDim2.fromOffset(Loading.SidebarWidth, high)
            if shown then size += Vector2.new(Loading.SidebarWidth, 0) end
        end
        Tween(Scale, Motion.Move, { Scale = math.min(1, (upright and 1 or L.ViewportFill) * screen.X / size.X, screen.Y * L.ViewportFill / size.Y) * Looks.ScaleFor(size.X, size.Y) })
        Tween(Holder, Holder.Size.X.Offset > 0 and Motion.Move or Motion.Now, { Size = UDim2.fromOffset(size.X, size.Y) })
        if shown == not scope.hidden then return end
        scope.hidden = not shown
        if shown then
            side.Visible = true
            host:Schedule()
            freshenScope(scope)
            host:CatchUp()
        else
            task.delay(Motion.Move.Time, function() side.Visible = not scope.hidden end)
        end
    end
    Looks.Setters(Loading, { "WindowHeight", "WindowWidth", "ContentWidth", "SidebarWidth" }, Loading.UpdateLayout)

    -- With AutoResizeHeight the window is as tall as its words need, and never less than it was made.
    function Loading:RecalculateLoadingHeight()
        if Loading.AutoResizeHeight then Loading.WindowHeight = math.max(Loading.BaseWindowHeight, TOP + PAD * 3 + measured(waitingList)) end
    end
    function Loading:RecalculateErrorHeight() Loading.WindowErrorHeight = TOP + PAD * 2 + measured(failedList) end
    local function write(label, text)
        label.Text, label.Visible = text, text ~= ""
        Loading:RecalculateLoadingHeight()
        Loading:UpdateLayout()
    end
    function Loading:SetMessage(text) write(message, text) end
    function Loading:SetDescription(text) write(description, text) end
    function Loading:ShowSidebarPage(shown)
        Loading.ShowSidebar = shown
        Loading:UpdateLayout()
    end

    function Loading:SetErrorMessage(text) write(problem, text) end
    function Loading:ShowErrorPage(shown)
        Loading.IsError, waiting.Visible, failed.Visible = shown, not shown, shown
        Loading:ShowSidebarPage(Loading.ShowSidebar and not shown)
    end
    function Loading:SetErrorButtons(buttons)
        answers:ClearAllChildren()
        New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 8), Wraps = true }, answers)
        local keys = {}
        for key in pairs(buttons) do table.insert(keys, key) end
        table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
        for _, key in ipairs(keys) do
            local button = buttons[key]
            local text = tostring(button.Title or key)
            local answer = Looks.Answer(answers, text, Looks.Variant(button.Variant))
            answer.Size = UDim2.fromOffset(textWidth(text, 13, Enum.Font.GothamBold) + 30, 30)
            answer.MouseButton1Click:Connect(function()
                playSound("Press")
                Library:SafeCallback(button.Callback, Loading)
            end)
        end
        Loading:UpdateLayout()
    end

    -- Gone at once, and the menu opens if there is one.
    function Loading:Destroy()
        if Loading.Destroyed then return end
        Loading.Destroyed, Library.ActiveLoading = true, nil
        W:ClosePopup()
        if turn then turn:Cancel() end
        gui:Destroy()
        host:Drop()
        task.defer(pruneRegistry)
        if not Library.Toggled then Library:Toggle(true) end
    end
    function Loading:Continue() Loading:Destroy() end

    if self.Toggled then self:Toggle(false) end
    self.ActiveLoading = Loading
    mountGui(gui)
    Loading:UpdateLayout()
    gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- a phone was turned: where it lay may be off the screen now
        Holder.Position = UDim2.fromScale(0.5, 0.5)
        Loading:UpdateLayout()
    end)
    return Loading
end
end
