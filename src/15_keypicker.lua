-------------------------------------------------------------------------------------------------------
-- KeyPicker: a glass keycap that sits on a label or toggle. It dips when the bind fires, breathes
-- accent light while it's listening for a new key, and right-click opens its mode (Toggle/Hold/Always).
-- Active binds are listed in Library.KeybindFrame.
-------------------------------------------------------------------------------------------------------
local BuildKeybindFrame
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local KeybindEntries = {}
local keybindInput = false -- whether the shared listeners are connected
local MOUSE_BIND_NAMES = {
    [Enum.UserInputType.MouseButton1] = "MB1",
    [Enum.UserInputType.MouseButton2] = "MB2",
    [Enum.UserInputType.MouseButton3] = "MB3",
}

local function inputBindName(input)
    if input.UserInputType == Enum.UserInputType.Keyboard then return input.KeyCode.Name end
    return MOUSE_BIND_NAMES[input.UserInputType]
end


-- One row per listed bind, kept between updates and repainted in place. The list used to be torn down and
-- rebuilt on every keypress and every new keypicker, which made each press cost a handful of new
-- instances and building a script with many binds quadratic.
local KEYS = { Width = 238, MaxWidth = 330, Head = 40, Row = 34, Foot = 10, Radius = 16, Join = 14, Pad = 14 }
local keybindRows = {} -- picker -> { Row, Cap, Key, Label, Mode }
local keybindDirty, keybindQueued = false, false
local keybindPanel -- { Paint, Count, Resize }, once the list is built

local function keybindRow(rows, picker)
    local existing = keybindRows[picker]
    if existing and existing.Row.Parent == rows then return existing end
    local row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, KEYS.Row), ZIndex = 3 }, rows)
    local cap = New("Frame", { Name = "Cap", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), BorderSizePixel = 0, ZIndex = 3 }, row)
    Corner(cap, 6)
    local rim = New("UIStroke", { Thickness = 1 }, cap)
    local key = Text(cap, { TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, Size = UDim2.fromScale(1, 1), ZIndex = 4 })
    local label = Text(row, { FontFace = FONT_MEDIUM, TextSize = 13, ZIndex = 3 })
    local mode = Text(row, {
        FontFace = FONT_MEDIUM, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.None,
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 50, 1, 0), ZIndex = 3,
    })
    local entry = { Row = row, Cap = cap, Rim = rim, Key = key, Label = label, Mode = mode, Paint = PropertyCache() }
    -- What tells whether the bind is on changes softly, but is there at once in a new row.
    local shown = {}
    function entry.Glide(inst, property, value)
        local seen = shown[inst] or {}
        if seen[property] == value then return end
        if seen[property] == nil then inst[property] = value else Tween(inst, Motion.Hover, { [property] = value }) end
        seen[property], shown[inst] = value, seen
    end
    keybindRows[picker] = entry
    return entry
end

local function refreshKeybindFrame()
    keybindQueued = false
    local frame = rawget(Library, "KeybindFrame")
    if not frame then keybindDirty = true end
    if Library.Unloaded or not frame or not frame:FindFirstChild("Rows") then return end
    -- Hidden: nothing to show. The list is brought up to date the moment it is made visible.
    if not frame.Visible then
        keybindDirty = true
        return
    end
    keybindDirty = false
    local rows = frame.Rows
    local listed, order, lit, capWidth, nameWidth = {}, 0, 0, 27, 0
    for _, picker in ipairs(KeybindEntries) do
        if not picker.NoUI and picker.Value ~= "None" then
            listed[picker] = keyDisplayName(picker.Value)
            capWidth = math.max(capWidth, textWidth(listed[picker], 12, Enum.Font.GothamBold) + 14)
            nameWidth = math.max(nameWidth, textWidth(picker.Text, 13, Enum.Font.GothamMedium) * 1.06)
        end
    end
    for _, picker in ipairs(KeybindEntries) do
        if listed[picker] then
            order += 1
            local active = picker:GetState()
            if active then lit += 1 end
            local entry = keybindRow(rows, picker)
            local paint, glide = entry.Paint, entry.Glide
            paint(entry.Row, "Position", UDim2.fromOffset(0, (order - 1) * KEYS.Row))
            paint(entry.Cap, "Size", UDim2.fromOffset(capWidth, 24))
            glide(entry.Cap, "BackgroundColor3", active and Glass.Accent or Glass.LensTint)
            glide(entry.Cap, "BackgroundTransparency", active and 0 or 0.88)
            paint(entry.Rim, "Color", Glass.Rim)
            glide(entry.Rim, "Transparency", active and 0.4 or 0.7)
            paint(entry.Key, "Text", listed[picker])
            glide(entry.Key, "TextColor3", active and onAccent() or Glass.TextSecondary)
            paint(entry.Label, "Position", UDim2.fromOffset(capWidth + 10, 0))
            paint(entry.Label, "Size", UDim2.new(1, -capWidth - 62, 1, 0))
            paint(entry.Label, "Text", picker.Text)
            glide(entry.Label, "TextColor3", active and Glass.TextPrimary or Glass.TextSecondary)
            paint(entry.Mode, "Text", if active then "On" elseif picker.Mode == "Toggle" then "Off" else picker.Mode)
            glide(entry.Mode, "TextColor3", active and solidAccent() or Glass.TextMuted)
        end
    end
    for picker, entry in pairs(keybindRows) do
        if not listed[picker] then
            entry.Row:Destroy()
            keybindRows[picker] = nil
        end
    end
    keybindPanel.Paint(keybindPanel.Count, "Text", lit > 0 and lit .. " on" or "")
    keybindPanel.Resize(math.clamp(math.ceil(KEYS.Pad * 2 + capWidth + nameWidth + 64), KEYS.Width, KEYS.MaxWidth), KEYS.Head + order * KEYS.Row + (order > 0 and KEYS.Foot or 0))
end

-- Several things can ask for an update in one go (a bind firing also flips its toggle, which fires
-- again); they are folded into a single repaint before the frame is drawn.
function Library:UpdateKeybindFrame()
    if keybindQueued then return end
    keybindQueued = true
    task.defer(refreshKeybindFrame)
end

-- The list of active binds. It sticks to an edge of the screen the way the pill does: dragged near one it
-- takes hold, dragged away it lets go.
function BuildKeybindFrame(screenGui)
    local put = PropertyCache()
    local frame = New("Frame", {
        Name = "Keybinds",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0.4, 0),
        Size = UDim2.fromOffset(KEYS.Width, KEYS.Head),
        Visible = false,
        ZIndex = 150,
    }, screenGui)
    local body = New("TextButton", { Name = "Body", Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, frame)
    Corner(body, KEYS.Radius)
    Themed(New("UIGradient", { Rotation = 90 }, body), { Color = solidGlass })
    Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, body), { Color = "Rim", Transparency = solidRim })
    GlassEdge(body, KEYS.Radius, 0.8, 2)
    local shadow = GlassShadow(body, 21, "ShadowTransparency", 0)
    shadow.Parent = frame
    local joins = { EdgeJoin(frame, 2), EdgeJoin(frame, 2) }

    local icon = Symbol(frame, "keyboard", nil, 17, 3)
    if icon then
        icon.Position = UDim2.fromOffset(25, 22)
        Themed(icon, { ImageColor3 = "TextMuted" })
    end
    Themed(Text(frame, { Text = "Keybinds", TextSize = 14, Position = UDim2.fromOffset(icon and 42 or KEYS.Pad, 12), Size = UDim2.new(1, -110, 0, 20), ZIndex = 3 }), { TextColor3 = "TextPrimary" })
    local count = Themed(Text(frame, {
        FontFace = FONT_MEDIUM, TextSize = 12, Text = "", TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -KEYS.Pad, 0, 12), Size = UDim2.fromOffset(60, 20), ZIndex = 3,
    }), { TextColor3 = "TextMuted" })
    New("Frame", {
        Name = "Rows", BackgroundTransparency = 1, Position = UDim2.fromOffset(KEYS.Pad, KEYS.Head), Size = UDim2.new(1, -KEYS.Pad * 2, 1, -KEYS.Head), ZIndex = 3,
    }, frame)

    -- Where it is: a top left corner on the screen, and the edge it holds on to, if any.
    local screen, size = Vector2.zero, Vector2.new(KEYS.Width, KEYS.Head)
    local at = { x = 0, y = 0, vx = 0, vy = 0, toX = 0, toY = 0, join = KEYS.Join, side = SIDE_LEFT }
    local written -- the position this file last gave the frame, to notice one a script gives it

    local function settle() -- the resting place for where it is now
        screen = screenGui.AbsoluteSize
        local side = at.side
        at.toX, at.toY = math.clamp(at.toX, 0, math.max(0, screen.X - size.X)), math.clamp(at.toY, 0, math.max(0, screen.Y - size.Y))
        local low = KEYS.Join + 4 -- room for the joins
        if side == SIDE_LEFT or side == SIDE_RIGHT then
            at.toX = side == SIDE_LEFT and 0 or screen.X - size.X
            at.toY = math.clamp(at.toY, low, math.max(low, screen.Y - size.Y - low))
        elseif side then
            at.toY = side == SIDE_TOP and 0 or screen.Y - size.Y
            at.toX = math.clamp(at.toX, low, math.max(low, screen.X - size.X - low))
        end
    end
    function at:Step(dt)
        local moving = false
        for axis, to in pairs({ x = self.toX, y = self.toY }) do
            local speed = "v" .. axis
            local off = to - self[axis]
            if math.abs(off) > 0.2 or math.abs(self[speed]) > 4 then
                self[speed] += (900 * off - 52 * self[speed]) * dt
                self[axis] += self[speed] * dt
                moving = true
            else
                self[axis], self[speed] = to, 0
            end
        end
        local want = self.side and KEYS.Join or 0
        if math.abs(want - self.join) > 0.3 then
            self.join += (want - self.join) * math.min(1, dt * 22)
            moving = true
        else
            self.join = want
        end
        return moving
    end
    function at:Render()
        local x, y, side = math.floor(self.x + 0.5), math.floor(self.y + 0.5), self.side
        written = UDim2.fromOffset(x, y)
        put(frame, "Position", written)
        -- Stuck, the body runs on past the edge, so its round corners there don't show.
        local over = KEYS.Radius + 1
        local l = side == SIDE_LEFT and x + over or 0
        local t = side == SIDE_TOP and y + over or 0
        local r = side == SIDE_RIGHT and screen.X - x - size.X + over or 0
        local b = side == SIDE_BOTTOM and screen.Y - y - size.Y + over or 0
        put(body, "Position", UDim2.fromOffset(-l, -t))
        put(body, "Size", UDim2.new(1, l + r, 1, t + b))
        put(shadow, "Position", UDim2.new(0.5, (r - l) / 2, 0.5, (b - t) / 2))
        put(shadow, "Size", UDim2.new(1, l + r + 42, 1, t + b + 42))
        local n = math.floor(self.join + 0.5)
        if side then
            for i, join in ipairs(joins) do
                join.Place(put, side, i == 2, n, side == SIDE_LEFT and -x or 0, side == SIDE_TOP and -y or 0,
                    side == SIDE_RIGHT and screen.X - x or size.X, side == SIDE_BOTTOM and screen.Y - y or size.Y, size.Y)
            end
        else
            for _, join in ipairs(joins) do put(join.Clip, "Visible", false) end
        end
    end
    local function rest() -- there at once
        settle()
        at.x, at.y, at.vx, at.vy = at.toX, at.toY, 0, 0
        at.join = at.side and KEYS.Join or 0
        at:Render()
    end
    keybindPanel = { Paint = put, Count = count, Resize = function(width, height)
        if width == size.X and height == size.Y then return end
        local before = size
        size = Vector2.new(width, height)
        put(frame, "Size", UDim2.fromOffset(width, height))
        -- It grows away from the edge it holds on to.
        if at.side == SIDE_RIGHT then at.toX -= width - before.X elseif at.side == SIDE_BOTTOM then at.toY -= height - before.Y end
        rest()
    end }

    local function near(x, y, reach)
        local gaps = { y, screen.X - x - size.X, screen.Y - y - size.Y, x }
        local side = SIDE_LEFT
        for i, gap in ipairs(gaps) do if gap < gaps[side] then side = i end end
        return gaps[side] < reach and side or nil
    end

    frame:GetPropertyChangedSignal("Visible"):Connect(function()
        if not frame.Visible then return end
        rest()
        if keybindDirty then refreshKeybindFrame() end
    end)
    -- A script may put the list somewhere itself. It sticks to the edge there, if there is one.
    frame:GetPropertyChangedSignal("Position"):Connect(function()
        if frame.Position == written then return end
        local p = frame.AbsolutePosition - screenGui.AbsolutePosition
        screen = screenGui.AbsoluteSize
        at.toX, at.toY, at.side = p.X, p.Y, near(p.X, p.Y, 6)
        put = PropertyCache() -- its position is not what was last written
        rest()
    end)
    screenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if not frame.Visible then return end
        local was = screen
        if at.side == SIDE_LEFT or at.side == SIDE_RIGHT then at.toY *= screenGui.AbsoluteSize.Y / math.max(1, was.Y) end
        rest()
    end)

    body.InputBegan:Connect(function(input)
        if not isPointer(input) then return end
        local start, x, y = input.Position, at.toX, at.toY
        local pulling = false
        local moveConnection, endConnection
        moveConnection = UserInputService.InputChanged:Connect(function(changed)
            if not isMove(changed) then return end
            local delta = changed.Position - start
            if not pulling and Vector2.new(delta.X, delta.Y).Magnitude < L.TapSlop then return end
            pulling = true
            local side = near(x + delta.X, y + delta.Y, at.side and 44 or 22)
            if side ~= at.side then
                if side == nil or at.side == nil then playSound("Tick") end
                at.side, at.join = side, 0
            end
            at.toX, at.toY = x + delta.X, y + delta.Y
            settle()
            Animator.Wake(at)
        end)
        endConnection = input.Changed:Connect(function()
            if input.UserInputState ~= Enum.UserInputState.End and input.UserInputState ~= Enum.UserInputState.Cancel then return end
            moveConnection:Disconnect()
            endConnection:Disconnect()
        end)
    end)

    settle()
    at.toY = screen.Y * 0.4
    rest()
    return frame
end

Elements.KeyPicker = function(container, accessories, parent, idx, info)
    info = info or {}
    local W, host = container.W, container.Host
    local default = info.Default
    if typeof(default) == "EnumItem" then default = default.Name end
    local KeyPicker = container:Control({
        Type = "KeyPicker",
        Value = default or "None",
        Mode = info.Mode or "Toggle",
        Modes = info.Modes or { "Always", "Toggle", "Hold" },
        Text = info.Text or (parent and parent.Text) or tostring(idx),
        NoUI = info.NoUI == true,
        SyncToggleState = info.SyncToggleState == true,
        Callback = info.Callback,
        ChangedCallback = info.ChangedCallback,
        Toggled = false,
        Changed = nil,
        Clicked = nil,
    })

    local cap, face, faceStroke, capLabel -- the view, once it is built
    local listening, listenStart = false, 0
    local breathe, shownKey
    local function showKey(text)
        if not cap or text == shownKey then return end
        shownKey = text
        capLabel.Text = text
        cap.Size = UDim2.fromOffset(math.max(34, textWidth(text, 11, Enum.Font.GothamBold) + 16), 22)
    end

    local function tap()
        if not cap or not host:Seen() then return end
        Tween(face, Motion.Press, { Position = UDim2.fromOffset(0, 2) })
        task.delay(0.1, function() Tween(face, Motion.Pop, { Position = UDim2.fromOffset(0, 0) }) end)
    end

    local function stopListening()
        listening = false
        if breathe then breathe:Cancel() end
        faceStroke.Transparency = 0.55
        faceStroke.Color = Glass.Rim
        showKey(keyDisplayName(KeyPicker.Value))
    end

    -- A glass keycap, and the menu a right click opens on it.
    local function build(accessories)
    cap = New("TextButton", {
        Name = "Keycap",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(34, 22),
        Visible = not (Library.IsMobile and parent and parent.Type == "Toggle"), -- no keys there, and the name needs the room
        LayoutOrder = 500,
        ZIndex = 4,
    }, accessories)
    local base = Themed(New("Frame", {
        Name = "Depth",
        Size = UDim2.fromScale(1, 1),
        BorderSizePixel = 0,
        ZIndex = 4,
    }, cap), { BackgroundColor3 = "Ink", BackgroundTransparency = function() return 0.45 + 0.4 * paleness() end })
    Corner(base, 6)
    face = Themed(New("Frame", {
        Name = "Face",
        Size = UDim2.new(1, 0, 1, -3),
        BackgroundTransparency = 0.84,
        BorderSizePixel = 0,
        ZIndex = 5,
    }, cap), { BackgroundColor3 = "LensTint" })
    Corner(face, 6)
    New("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 0.5),
        }),
    }, face)
    faceStroke = Themed(New("UIStroke", { Thickness = 1, Transparency = 0.55 }, face), { Color = "Rim" })
    capLabel = Themed(Text(face, {
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.None,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 6,
    }), { TextColor3 = "TextPrimary" })
    Shape.Bind(capLabel, function()
        local text = shownKey
        shownKey = nil
        if text then showKey(text) end
    end)

    -- Listening: the rim breathes until a key or mouse button arrives. Escape cancels, Backspace clears.
    cap.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        listenStart = os.clock()
        showKey("...")
        faceStroke.Color = Glass.Accent
        breathe = TweenService:Create(faceStroke, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.05 })
        breathe:Play()
    end)

    -- Mode menu
    cap.MouseButton2Click:Connect(function()
        local width, rowHeight = 110, 26
        local height = 8 + #KeyPicker.Modes * rowHeight
        local panel = New("Frame", { Name = "ModeMenu", Size = UDim2.fromOffset(width, 0), ClipsDescendants = true }, nil)
        PopupMaterial(panel, 9, 30)
        W:PlacePopup(panel, cap, 6, height)
        for i, mode in ipairs(KeyPicker.Modes) do
            local item = New("TextButton", {
                Text = "",
                AutoButtonColor = false,
                BackgroundColor3 = Glass.LensTint,
                BackgroundTransparency = mode == KeyPicker.Mode and 0.86 or 1,
                Position = UDim2.fromOffset(4, 4 + (i - 1) * rowHeight),
                Size = UDim2.new(1, -8, 0, rowHeight),
                ZIndex = 2,
            }, panel)
            Corner(item, 6)
            Text(item, {
                Text = mode,
                FontFace = FONT_MEDIUM,
                TextSize = 12,
                TextColor3 = mode == KeyPicker.Mode and Glass.TextPrimary or Glass.TextSecondary,
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(1, -20, 1, 0),
                ZIndex = 3,
            })
            item.MouseButton1Click:Connect(function()
                KeyPicker.Mode = mode
                KeyPicker.Toggled = false
                Library:UpdateKeybindFrame()
                W:ClosePopup()
            end)
        end
        local pour = Motion.Pour(W, panel, cap, width, height)
        W:OpenPopup(pour.Shell, pour.Close)
    end)

    showKey(keyDisplayName(KeyPicker.Value))
    end

    function KeyPicker:GetState()
        if KeyPicker.Mode == "Always" then return true end
        if KeyPicker.SyncToggleState and parent and parent.Type == "Toggle" then return parent.Value end
        return KeyPicker.Toggled
    end

    local function fire(state)
        KeyPicker.Toggled = state
        if KeyPicker.SyncToggleState and parent and parent.Type == "Toggle" and parent.Value ~= state then
            parent:SetValue(state)
        end
        tap()
        Library:SafeCallback(KeyPicker.Callback, state)
        Library:SafeCallback(KeyPicker.Clicked, state)
        Library:UpdateKeybindFrame()
    end

    function KeyPicker:SetValue(data)
        local key, mode = data, nil
        if typeof(data) == "table" then key, mode = data[1], data[2] end
        if typeof(key) == "EnumItem" then key = key.Name end
        KeyPicker.Value = key or "None"
        if mode and table.find(KeyPicker.Modes, mode) then KeyPicker.Mode = mode end
        showKey(keyDisplayName(KeyPicker.Value))
        Library:SafeCallback(KeyPicker.ChangedCallback, KeyPicker.Value)
        Library:SafeCallback(KeyPicker.Changed, KeyPicker.Value)
        Library:UpdateKeybindFrame()
    end

    function KeyPicker:OnClick(callback) KeyPicker.Clicked = callback end
    function KeyPicker:OnChanged(callback) KeyPicker.Changed = callback end

    -- What a key or mouse button does here. Called by the shared listener for the pickers it concerns.
    function KeyPicker._began(name)
        if listening then
            -- Left click is how the keycap was opened, so the opening click itself must be ignored, or
            -- every click in the UI would fire this keybind. A later left click means the user clicked
            -- away, which cancels instead of leaving the cap stuck on "..." forever. MB2/MB3 still bind.
            if name == "MB1" then
                if os.clock() - listenStart > 0.25 then stopListening() end
                return
            end
            if name == "Escape" then
                stopListening()
            elseif name == "Backspace" then
                stopListening()
                KeyPicker:SetValue({ "None", KeyPicker.Mode })
            else
                stopListening()
                KeyPicker:SetValue({ name, KeyPicker.Mode })
            end
            return
        end
        if UserInputService:GetFocusedTextBox() then return end
        if KeyPicker.Mode == "Toggle" then
            fire(not KeyPicker:GetState())
        elseif KeyPicker.Mode == "Hold" then
            fire(true)
        end
    end
    function KeyPicker._ended()
        if not listening and KeyPicker.Mode == "Hold" then fire(false) end
    end
    function KeyPicker._listening() return listening end

    -- One pair of listeners serves every keybind, however many a menu has.
    if not keybindInput then
        keybindInput = true
        Library:GiveSignal(UserInputService.InputBegan:Connect(function(input)
            local name = inputBindName(input)
            if not name then return end
            for _, picker in ipairs(table.clone(KeybindEntries)) do
                if picker.Value == name or picker._listening() then task.spawn(picker._began, name) end
            end
        end))
        Library:GiveSignal(UserInputService.InputEnded:Connect(function(input)
            local name = inputBindName(input)
            if not name then return end
            for _, picker in ipairs(table.clone(KeybindEntries)) do
                if picker.Value == name then task.spawn(picker._ended) end
            end
        end))
    end

    host:Mount(function() build(accessories()) end)
    table.insert(KeybindEntries, KeyPicker)
    Library:UpdateKeybindFrame()
    if idx then Library.Options[idx] = KeyPicker end
    return KeyPicker
end
end
