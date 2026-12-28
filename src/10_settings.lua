-------------------------------------------------------------------------------------------------------
-- Settings: a gear on a control that opens a small card of its own, with any controls in it. They are built when it
-- first opens, on a host of their own, and kept between openings. A list or a picker in it opens on top of it.
-------------------------------------------------------------------------------------------------------
Elements.Settings = function(container, parent, info)
    local outer = container.W
    local level = (outer.Level or 1) + 1
    -- The window's context, but for its popups.
    local W = setmetatable({
        Level = level,
        OpenPopup = function(_, frame, onClose, stays, at) outer:OpenPopup(frame, onClose, stays, at or level) end,
        ClosePopup = function(_, at) outer:ClosePopup(at or level) end,
    }, { __index = outer, __newindex = outer })
    local host = newHost(W)
    local Settings = newContainer(W, host)
    Settings.Type, Settings.Parent, Settings.Within, Settings.Width = "Settings", parent, container, info.Width
    local gear, icon, content, layout, pour -- pour: while it is open

    -- Out of sight, but at its width: so what is in it knows its room, and how tall it all is.
    local function lay(shown)
        content.Parent, content.Visible, content.Position, content.Size = W.Overlay, shown, UDim2.fromOffset(-4000, 0), UDim2.fromOffset(math.min(Settings.Width or 250, W.Holder.Size.X.Offset - 16), 40)
    end
    function host.Attach() lay(not host.Scope.hidden) end
    local function height() return math.ceil(layout.AbsoluteContentSize.Y / W.Scale.Scale) + 24 end

    container:Mount(function()
        gear = Themed(New("TextButton", {
            Name = "Gear", Text = "", AutoButtonColor = false, BackgroundTransparency = 0.84, BorderSizePixel = 0, TextSize = 12,
            Size = UDim2.fromOffset(24, 24), LayoutOrder = 700, ZIndex = 5,
        }, parent:_strip()), { BackgroundColor3 = "LensTint", TextColor3 = "TextSecondary", FontFace = FONT_BOUND.Bold.FontFace })
        Corner(gear, 7)
        Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.55 }, gear), { Color = "Rim" })
        icon = Symbol(gear, "settings", nil, 15, 5)
        if icon then
            icon.Position = UDim2.fromScale(0.5, 0.5)
            Themed(icon, { ImageColor3 = "TextSecondary" })
        else
            gear.Text = "..."
        end
        gear.MouseEnter:Connect(function() if not parent.Disabled then Tween(gear, Motion.Hover, { BackgroundTransparency = 0.7 }) end end)
        gear.MouseLeave:Connect(function() Tween(gear, Motion.Leave, { BackgroundTransparency = 0.84 }) end)
        gear.MouseButton1Click:Connect(function() Settings:Toggle() end)
        Settings.Gear = gear
        Settings:Update()
    end, Settings)

    host:Mount(function()
        content = New("ScrollingFrame", {
            Name = "Content", BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 2,
        }, W.Overlay)
        Themed(content, { ScrollBarImageColor3 = "Accent" })
        New("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, content)
        layout = stackLayout(content, L.ElementGap)
        Settings.Frame, Settings.Holder, Settings.Container = content, content, content
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if not pour then return end
            content.CanvasSize = UDim2.fromOffset(0, height())
            pour.Resize(height())
        end)
    end)

    function Settings:Open()
        container.Host:Build()
        if pour or not gear or parent.Disabled then return end
        host.Scope.hidden = false
        host:Build()
        lay(true)
        freshenScope(host.Scope)
        host:CatchUp()
        local width, tall = content.Size.X.Offset, math.min(height(), W.Holder.Size.Y.Offset - 40)
        content.CanvasSize = UDim2.fromOffset(0, height())
        local panel = New("Frame", { Name = "SettingsCard", Size = UDim2.fromOffset(width, 0), ClipsDescendants = true })
        PopupMaterial(panel, 12, 30)
        W:PlacePopup(panel, gear, 8, tall)
        content.Parent, content.Position, content.Size = panel, UDim2.new(), UDim2.fromScale(1, 1)
        local mine = Motion.Pour(W, panel, gear, width, tall, true)
        panel.Catcher.MouseButton1Click:Connect(function() outer:ClosePopup(level) end)
        function mine.Gone() if not pour and content.Parent then lay(false) end end
        playSound("Open")
        outer:OpenPopup(mine.Shell, function()
            pour, host.Scope.hidden = nil, true
            mine.Close()
        end)
        pour = mine
    end
    function Settings:Close() if pour then outer:ClosePopup(level - 1) end end
    function Settings:Toggle() if pour then Settings:Close() else Settings:Open() end end
    function Settings:SetWidth(width) Settings.Width = width end -- from the next time it opens
    function Settings:Resize() end -- it follows what is in it by itself
    function Settings:Update()
        if parent.Disabled then Settings:Close() end
        if icon then icon.ImageTransparency = parent.Disabled and 0.6 or 0 end
    end
    function Settings:Destroy()
        if Settings.Destroyed then return end
        Settings.Destroyed, parent.Settings = true, nil
        Settings:Close()
        for _, list in ipairs({ Library.Toggles, Library.Options, Library.Labels, Library.Buttons }) do
            for _, control in pairs(table.clone(list)) do if control._box and control._box.Host == host then control:Destroy() end end
        end
        for _, box in ipairs(table.clone(Library.DependencyBoxes)) do if box.Host == host then drop(Library.DependencyBoxes, box) end end
        drop(parent.Addons, Settings)
        drop(ThemeScopes, host.Scope)
        if gear then gear:Destroy() end
        if content then content:Destroy() end
    end

    table.insert(parent.Addons, Settings)
    parent.Settings = Settings
    return Settings
end
