-------------------------------------------------------------------------------------------------------
-- KeyPicker: a glass keycap that sits on a label, a toggle or in a button, and lights up when the bind fires. A click opens a
-- card that waits for the new key and has the mode (Toggle/Hold/Always) under it; a right click opens the same
-- card without waiting for one.
-- Active binds are listed in Library.KeybindFrame.
-------------------------------------------------------------------------------------------------------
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

-- Keys that may be held along with another one, by the names scripts and configs know them by.
local MODIFIERS = { LAlt = "LeftAlt", RAlt = "RightAlt", LCtrl = "LeftControl", RCtrl = "RightControl", LShift = "LeftShift", RShift = "RightShift", Tab = "Tab", CapsLock = "CapsLock" }
local function modifierName(key)
    for name, code in pairs(MODIFIERS) do if code == key then return name end end
    return nil
end
local function joined(modifiers, last) return table.concat(modifiers, " + ") .. (#modifiers > 0 and " + " or "") .. last end

-- One row per listed bind, kept between updates and repainted in place. The list used to be torn down and
-- rebuilt on every keypress and every new keypicker, which made each press cost a handful of new
-- instances and building a script with many binds quadratic.
local KEYS = { Width = 238, MaxWidth = 330, Head = 40, Row = 34, Foot = 9, Radius = 16, Join = 14, Pad = 14 }
local keybindRows = {} -- picker -> { Row, Cap, Key, Label, Mode }
local keybindDirty, keybindQueued = false, false
local keybindPanel -- { Paint, Count, Resize }, once the list is built

local function keybindRow(rows, picker)
    local existing = keybindRows[picker]
    if existing and existing.Row.Parent == rows then return existing end
    local row = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -4, 0, KEYS.Row), ZIndex = 3 }, rows)
    local cap = New("Frame", { Name = "Cap", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), ZIndex = 3 }, row)
    Corner(cap, 6)
    local rim = New("UIStroke", {}, cap)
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
        if not picker.NoUI and picker.MenuVisible and picker.Value ~= "None" then
            listed[picker] = joined(picker.Modifiers, keyDisplayName(picker.Value))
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
            paint(entry.Row, "Position", UDim2.fromOffset(2, (order - 1) * KEYS.Row))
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
    local folded = Library.KeybindMenu and Library.KeybindMenu.Collapsed
    keybindPanel.Paint(rows, "Visible", not folded)
    keybindPanel.Resize(math.clamp(math.ceil(KEYS.Pad * 2 + capWidth + nameWidth + 64), KEYS.Width, KEYS.MaxWidth), folded and 0 or order * KEYS.Row)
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
function Build.KeybindFrame(screenGui)
    local put = PropertyCache()
    local scale = 1 -- its own; where it is counts in the screen's pixels, everything inside in its own
    local frame = New("Frame", {
        Name = "Keybinds",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0.4, 0),
        Size = UDim2.fromOffset(KEYS.Width, KEYS.Head),
        Visible = false,
        ZIndex = 150,
    }, screenGui)
    local scaler = New("UIScale", {}, frame)
    local body = New("TextButton", { Name = "Body", BackgroundColor3 = Color3.new(1, 1, 1) }, frame)
    Corner(body, KEYS.Radius)
    Themed(New("UIGradient", { Rotation = 90 }, body), { Color = solidGlass })
    Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, body), { Color = "Rim", Transparency = solidRim })
    GlassEdge(body, KEYS.Radius, 0.8, 2)
    local shadow = GlassShadow(body, 21, "ShadowTransparency", 0)
    shadow.Parent = frame
    local joins = { EdgeJoin(frame, 2), EdgeJoin(frame, 2) }

    local icon = Symbol(frame, "keyboard", nil, 17, 3)
    if icon then
        icon.Position = UDim2.fromOffset(KEYS.Pad + 8, 20)
        Themed(icon, { ImageColor3 = "TextMuted" })
    end
    Themed(Text(frame, { Text = "Keybinds", TextSize = 14, Position = UDim2.fromOffset(icon and 39 or KEYS.Pad, 10), Size = UDim2.new(1, -110, 0, 20), ZIndex = 3 }), { TextColor3 = "TextPrimary" })
    local count = Themed(Text(frame, {
        FontFace = FONT_MEDIUM, TextSize = 12, Text = "", TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -KEYS.Pad, 0, 10), Size = UDim2.fromOffset(60, 20), ZIndex = 3,
    }), { TextColor3 = "TextMuted" })
    -- More binds than the screen has room for scroll. Else a hand on them moves the list.
    local rows = New("ScrollingFrame", {
        Name = "Rows", BackgroundTransparency = 1, Active = false, ScrollingEnabled = false, ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 0,
        CanvasSize = UDim2.new(), Position = UDim2.fromOffset(KEYS.Pad - 2, KEYS.Head), Size = UDim2.new(1, -KEYS.Pad * 2 + 4, 1, -KEYS.Head - KEYS.Foot), ZIndex = 3,
    }, frame)

    -- Where it is: a top left corner on the screen, and the edge it holds on to, if any.
    local screen, size = Vector2.zero, Vector2.new(KEYS.Width, KEYS.Head)
    local at = { x = 0, y = 0, vx = 0, vy = 0, toX = 0, toY = 0, Whole = true, join = KEYS.Join, side = SIDE_LEFT }
    local past = { 0, 0, 0, 0 } -- how far the screen goes on past each side of the part a phone's notch leaves
    local written -- the position this file last gave the frame, to notice one a script gives it

    local function settle() -- the resting place for where it is now
        screen = screenGui.AbsoluteSize
        local side = at.side
        at.toX, at.toY = math.clamp(at.toX, 0, math.max(0, screen.X - size.X)), math.clamp(at.toY, 0, math.max(0, screen.Y - size.Y))
        local low = (KEYS.Join + 4) * scale -- room for the joins
        if side == SIDE_LEFT or side == SIDE_RIGHT then
            at.toX = side == SIDE_LEFT and 0 or screen.X - size.X
            at.toY = math.clamp(at.toY, low, math.max(low, screen.Y - size.Y - low))
        elseif side then
            at.toY = side == SIDE_TOP and 0 or screen.Y - size.Y
            at.toX = math.clamp(at.toX, low, math.max(low, screen.X - size.X - low))
        end
    end
    function at:Step(dt)
        -- On the springs is only what is left of a jump: taking hold of an edge, letting go of it, a throw.
        local moving = math.abs(self.toX - self.x) + math.abs(self.toY - self.y) > 0.3 or math.abs(self.vx) + math.abs(self.vy) > 6
        local stiffness = self.held and Feel.Grip or Feel.Glide
        if moving then
            self.x, self.vx = Animator.Solve(self.x, self.vx, self.toX, stiffness, 1, dt)
            self.y, self.vy = Animator.Solve(self.y, self.vy, self.toY, stiffness, 1, dt)
        else
            self.x, self.y, self.vx, self.vy = self.toX, self.toY, 0, 0
        end
        local want = self.side and KEYS.Join or 0
        if math.abs(want - self.join) > 0.3 then
            self.join += (want - self.join) * (1 - math.exp(-22 * dt))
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
        local beyond = (past[side] or 0) / scale
        x, y = x / scale, y / scale
        local toRight, toBottom = screen.X / scale - x, screen.Y / scale - y
        local wide, tall = size.X / scale, size.Y / scale
        local over = KEYS.Radius + 1 + beyond
        local l = side == SIDE_LEFT and x + over or 0
        local t = side == SIDE_TOP and y + over or 0
        local r = side == SIDE_RIGHT and toRight - wide + over or 0
        local b = side == SIDE_BOTTOM and toBottom - tall + over or 0
        put(body, "Position", UDim2.fromOffset(-l, -t))
        put(body, "Size", UDim2.new(1, l + r, 1, t + b))
        put(shadow, "Position", UDim2.new(0.5, (r - l) / 2, 0.5, (b - t) / 2))
        put(shadow, "Size", UDim2.new(1, l + r + 42, 1, t + b + 42))
        local n = math.floor(self.join + 0.5)
        if side then
            for i, join in ipairs(joins) do
                join.Place(put, side, i == 2, n, side == SIDE_LEFT and -x - beyond or 0, side == SIDE_TOP and -y - beyond or 0,
                    side == SIDE_RIGHT and toRight + beyond or wide, side == SIDE_BOTTOM and toBottom + beyond or tall, tall)
            end
        else
            for _, join in ipairs(joins) do put(join.Clip, "Visible", false) end
        end
    end
    local function rest() -- there at once
        settle()
        local from, whole = screenGui.AbsolutePosition, viewportSize()
        local top = from.Y + GuiService:GetGuiInset().Y
        past = { top, whole.X - from.X - screen.X, whole.Y - top - screen.Y, from.X }
        at.x, at.y, at.vx, at.vy = at.toX, at.toY, 0, 0
        at.join = at.side and KEYS.Join or 0
        at:Render()
    end
    keybindPanel = { Paint = put, Count = count, Resize = function(width, tall)
        scale = Looks.ScaleFor(width + 16, 200)
        scaler.Scale = scale
        local height, most = KEYS.Head + tall + (tall > 0 and KEYS.Foot or 0), screenGui.AbsoluteSize.Y / scale - KEYS.Join * 2 - 8
        local more = height > most
        height = math.min(height, most)
        put(rows, "CanvasSize", UDim2.fromOffset(0, tall))
        put(rows, "ScrollingEnabled", more)
        put(rows, "Active", more)
        local before, now = size, Vector2.new(width, height) * scale
        if now == before then return end
        size = now
        put(frame, "Size", UDim2.fromOffset(width, height))
        -- It grows away from the edge it holds on to.
        if at.side == SIDE_RIGHT then at.toX -= now.X - before.X elseif at.side == SIDE_BOTTOM then at.toY -= now.Y - before.Y end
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
        refreshKeybindFrame()
        rest()
    end)

    body.InputBegan:Connect(function(input)
        if not isPointer(input) then return end
        local start, x, y = input.Position, at.x, at.y
        local pulling = false
        at.toX, at.toY, at.vx, at.vy = x, y, 0, 0 -- caught on its way, it stays there
        follow(input, function(position)
            local delta = position - start
            if not pulling and Vector2.new(delta.X, delta.Y).Magnitude < L.TapSlop then return end
            pulling, at.held = true, true
            local was, wasX, wasY = at.side, at.toX, at.toY
            local side = near(x + delta.X, y + delta.Y, at.side and 44 or 22)
            if side ~= at.side then
                if side == nil or at.side == nil then playSound(side and "Drop" or "Lift") end
                at.side, at.join = side, 0
            end
            at.toX, at.toY = x + delta.X, y + delta.Y
            settle()
            if side == was then at.x, at.y = at.x + at.toX - wasX, at.y + at.toY - wasY end -- under the hand
            Animator.Wake(at)
        end, function(speed)
            at.held = false
            if not pulling then return end
            -- It glides on a little, and takes hold of an edge it comes close to.
            local side = at.side
            at.vx, at.vy = side ~= SIDE_LEFT and side ~= SIDE_RIGHT and speed.X or 0, side ~= SIDE_TOP and side ~= SIDE_BOTTOM and speed.Y or 0
            local glide = 1 / math.sqrt(Feel.Glide)
            at.toX, at.toY = at.toX + at.vx * glide, at.toY + at.vy * glide
            at.side = side or near(at.toX, at.toY, 22)
            if at.side ~= side then at.join = 0 end
            settle()
            Animator.Wake(at)
        end)
    end)

    settle()
    at.toY = screen.Y * 0.4
    rest()

    -- Obsidian's object for the list. There is no settings panel here, so opening it does nothing.
    local menu = { Frame = frame, Container = rows, Collapsed = false, VisibilityControl = false }
    function menu:SetCollapsed(value)
        menu.Collapsed = value == true
        Library:UpdateKeybindFrame()
    end
    function menu:ToggleCollapsed() menu:SetCollapsed(not menu.Collapsed) end
    function menu:SetVisibilityControl(value) menu.VisibilityControl = value == true end
    for _, call in ipairs({ "SetSettingsOpen", "ToggleSettings", "RefreshSettings", "Destroy" }) do menu[call] = function() end end
    Library.KeybindFrame, Library.KeybindContainer, Library.KeybindMenu = frame, rows, menu
end

Elements.KeyPicker = function(container, parent, idx, info)
    info = info or {}
    local W, host = container.W, container.Host
    local onToggle, onButton = parent.Type == "Toggle", parent.Type:find("Button") ~= nil
    local press = onButton or info.Mode == "Press" -- each press runs it, and there is nothing to pick between
    local default = info.Default
    if typeof(default) == "EnumItem" then default = default.Name end
    local KeyPicker = container:Control({
        Type = "KeyPicker",
        Value = default or "None",
        Mode = press and "Press" or info.Mode or "Toggle",
        Modes = press and { "Press" } or info.Modes or { "Always", "Toggle", "Hold" },
        Text = info.Text or parent.Text or tostring(idx),
        NoUI = info.NoUI == true,
        MenuVisible = not info.NoUI,
        SyncToggleState = info.SyncToggleState == true and not press,
        Blacklisted = info.Blacklisted or {},
        BlacklistedModifiers = info.BlacklistedModifiers or {},
        Whitelisted = info.Whitelisted or {},
        WhitelistedModifiers = info.WhitelistedModifiers or {},
        ChangedCallback = info.ChangedCallback,
        Clicked = info.Clicked,
        Toggled = info.SyncToggleState == true and onToggle and parent.Value,
    }, idx, info, Library.Options, parent)

    local cap, rim -- the view, once it is built
    local card, paintCard -- while it is open
    local listening, down = false, false -- down: its key is held and has switched it on
    local pressed = {} -- the modifiers held so far while it listens
    local put = PropertyCache()
    local function bindText() return listening and joined(pressed, "...") or joined(KeyPicker.Modifiers, keyDisplayName(KeyPicker.Value)) end
    local function setModifiers(list)
        KeyPicker.Modifiers = {}
        for _, name in ipairs(list or {}) do if MODIFIERS[name] then table.insert(KeyPicker.Modifiers, name) end end
        KeyPicker.DisplayValue = joined(KeyPicker.Modifiers, KeyPicker.Value)
    end
    setModifiers(info.DefaultModifiers)

    -- The cap: the key, and its mode where that isn't the usual one. `text`: a script's own words, until it changes.
    local function paint(text)
        if not cap then return end
        text = text or bindText()
        local mode = not listening and KeyPicker.Value ~= "None" and KeyPicker.Mode ~= "Toggle" and KeyPicker.Mode ~= "Press" and " " .. tostring(KeyPicker.Mode):lower() or ""
        put(cap, "Text", (text:gsub("[<>&]", { ["<"] = "&lt;", [">"] = "&gt;", ["&"] = "&amp;" })) .. (mode ~= "" and '<font transparency="0.4">' .. mode .. "</font>" or ""))
        put(cap, "Size", UDim2.fromOffset(math.max(32, textWidth(text .. mode, 11, Enum.Font.GothamBold) + 16), 24))
        rim.Color, rim.Transparency = listening and Glass.Accent or Glass.Rim, listening and 0.05 or 0.55
        if card then paintCard() end
    end

    local function tap()
        if not cap or not host:Seen() then return end
        Tween(cap, Motion.Press, { BackgroundTransparency = 0.5 })
        task.delay(0.1, function() Tween(cap, Motion.Enter, { BackgroundTransparency = 0.84 }) end)
    end

    -- While a card waits, the key that opens and closes the menu is a key like any other. Not until the press that
    -- ends it is over: this file and the window hear of it in either order.
    local function listen(on)
        listening, pressed = on, {}
        if on then W.Listening = true elseif W.Listening then task.defer(function() W.Listening = listening end) end
        paint()
    end

    -- What a card can say about the modes it knows. A script may have others, or allow only some.
    local SAYS = { Toggle = "Each press turns it on or off", Hold = "On only while you hold the key", Always = "Always on, no key needed", Press = "Each press runs it" }
    local function openCard(wait)
        W:ClosePopup()
        local modes = {}
        for _, mode in ipairs({ "Toggle", "Hold", "Always" }) do if table.find(KeyPicker.Modes, mode) then table.insert(modes, mode) end end
        for _, mode in ipairs(KeyPicker.Modes) do if not table.find(modes, mode) then table.insert(modes, mode) end end
        local pick = #modes > 1
        local width, height = 236, pick and 196 or 150
        local panel = New("Frame", { Name = "KeyCard", Size = UDim2.fromOffset(width, 0), ClipsDescendants = true })
        PopupMaterial(panel, 12, 30)
        local function line(y, size, color, align)
            return Themed(Text(panel, { FontFace = not align and FONT_MEDIUM or nil, TextSize = size, TextXAlignment = align or Enum.TextXAlignment.Center, Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -24, 0, 16), ZIndex = 3 }), { TextColor3 = color })
        end
        local function well(name, class, y, tall, radius)
            local frame = New(class, { Name = name, Position = UDim2.fromOffset(12, y), Size = UDim2.new(1, -24, 0, tall), ZIndex = 2 }, panel)
            return frame, FieldMaterial(frame, radius)
        end
        line(11, 13, "TextPrimary", Enum.TextXAlignment.Left).Text = KeyPicker.Text

        local field, edge = well("Well", "TextButton", 40, 56, 10)
        field.Text, field.AutoButtonColor = "", false
        local grain = Looks.Grain(field, 3, 198, 45, 328, Looks.ENDS, { ImageColor3 = "Accent" })
        if grain then grain.AnchorPoint, grain.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5) end
        local key = Themed(Text(field, { Name = "Key", TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 4 }), { BackgroundColor3 = "Accent" })
        Corner(key, 9)
        field.MouseButton1Click:Connect(function() if card then listen(not listening) end end) -- not while it closes
        local hint = line(102, 11, "TextMuted")

        local lens, buttons = nil, {}
        if pick then
            local track = well("Modes", "Frame", 130, 32, 9)
            lens = ChosenPlate(track, 7, 3, false, true)
            lens.AnchorPoint, lens.Size = Vector2.zero, UDim2.new(1 / #modes, -6, 1, -6)
            for i, mode in ipairs(modes) do
                local button = Themed(New("TextButton", { Text = tostring(mode), BackgroundTransparency = 1, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromScale((i - 1) / #modes, 0), Size = UDim2.fromScale(1 / #modes, 1), ZIndex = 4 }, track), FONT_BOUND.Bold)
                sized(button)
                buttons[mode] = button
                button.MouseButton1Click:Connect(function()
                    KeyPicker._mode(mode)
                end)
            end
        end
        local says = line(pick and 168 or 122, 11, "TextMuted")

        card = panel
        function paintCard()
            local text = listening and #pressed == 0 and "Press a key" or bindText()
            put(key, "Text", text)
            key.TextColor3 = listening and Glass.TextPrimary or onAccent()
            key.BackgroundTransparency = listening and 1 or 0
            put(key, "Size", UDim2.fromOffset(math.clamp(textWidth(text, 16, Enum.Font.GothamBold) + 22, 38, width - 40), 36))
            edge.Color, edge.Transparency = listening and Glass.Accent or trackRim(), listening and 0.1 or 0.78
            if grain then grain.ImageTransparency = listening and Looks.Faint(0.1) or 0.75 end
            hint.Text = if not listening then (Library.IsMobile and "Tap" or "Click") .. " the key to change it"
                elseif Library.IsMobile then "Needs a keyboard" else "Esc cancels, Backspace clears it"
            local at = table.find(modes, KeyPicker.Mode)
            if lens then
                local place = UDim2.new(((at or 1) - 1) / #modes, 3, 0, 3)
                if lens.Visible and lens.Parent.AbsoluteSize.Y > 0 and at then Tween(lens, Motion.Move, { Position = place }) else lens.Position = place end
                lens.Visible = at ~= nil
            end
            for mode, button in pairs(buttons) do button.TextColor3 = mode == KeyPicker.Mode and Glass.TextPrimary or Glass.TextMuted end
            says.Text = SAYS[KeyPicker.Mode] or lens and "" or tostring(KeyPicker.Mode)
        end
        listen(wait)
        W:PlacePopup(panel, cap, 8, height, true)
        local pour = Motion.Pour(W, panel, cap, width, height)
        W:OpenPopup(pour.Shell, function()
            card = nil
            listen(false)
            pour.Close()
        end)
    end

    local function build()
        cap = Themed(New("TextButton", {
            Name = "Keycap",
            RichText = true,
            BackgroundTransparency = 0.84,
            TextSize = 11,
            Visible = not (Library.IsMobile and (onToggle or onButton)), -- no keys there, and the name needs the room
            LayoutOrder = 500,
            ZIndex = 4,
        }, parent:_strip()), { BackgroundColor3 = "LensTint", TextColor3 = "TextPrimary", FontFace = FONT_BOUND.Bold.FontFace })
        sized(cap)
        Corner(cap, 7)
        rim = Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.55 }, cap), { Color = "Rim" })
        Shape.Bind(cap, function() paint() end)
        cap.MouseButton1Click:Connect(function() openCard(true) end)
        cap.MouseButton2Click:Connect(function() openCard(false) end)
        KeyPicker.Holder = cap
        paint()
    end

    function KeyPicker:GetState()
        if KeyPicker.Mode == "Always" then return true end
        if KeyPicker.SyncToggleState and onToggle then return parent.Value end
        return KeyPicker.Toggled
    end

    local running = 0 -- how many of a script's functions are still at it
    local function call(callback, state)
        if typeof(callback) ~= "function" then return end
        running += 1
        Library:SafeCallback(function()
            local ok, err = pcall(callback, state)
            running -= 1
            if running == 0 and KeyPicker.Mode == "Press" then
                KeyPicker.Toggled = false
                Library:UpdateKeybindFrame()
            end
            if not ok then error(err, 0) end
        end)
    end

    local function fire(state)
        if KeyPicker.Mode == "Press" and (info.WaitForCallback and running > 0 or onButton and parent.Disabled) then return end
        KeyPicker.Toggled = state
        if KeyPicker.SyncToggleState and onToggle and parent.Value ~= state then
            parent:SetValue(state)
        end
        tap()
        call(KeyPicker.Callback, state)
        call(KeyPicker.Clicked, state)
        if onButton then call(parent.Func, state) end
        if running == 0 and KeyPicker.Mode == "Press" then KeyPicker.Toggled = false end
        Library:UpdateKeybindFrame()
    end

    function KeyPicker._mode(mode)
        KeyPicker._ended() -- the release of the old key would go unnoticed
        if mode and table.find(KeyPicker.Modes, mode) then KeyPicker.Mode = mode end
        -- What a press had left on is not held by anybody.
        if KeyPicker.Mode == "Hold" and KeyPicker.Toggled and not KeyPicker.SyncToggleState then fire(false) end
        paint()
        if Library._changed then Library._changed() end
        Library:UpdateKeybindFrame()
    end

    function KeyPicker:SetValue(data)
        local key, mode, modifiers = data, nil, nil
        if typeof(data) == "table" then key, mode, modifiers = data[1], data[2], data[3] end
        if typeof(key) == "EnumItem" then key = key.Name end
        KeyPicker.Value = tostring(key or "None")
        setModifiers(modifiers or KeyPicker.Modifiers)
        KeyPicker._mode(mode)
        KeyPicker:RunChanged()
    end

    function KeyPicker:RunChanged()
        local codes = {}
        for i, name in ipairs(KeyPicker.Modifiers) do codes[i] = Enum.KeyCode[MODIFIERS[name]] end
        Library:SafeCallback(KeyPicker.ChangedCallback, KeyPicker.Value, codes)
        Library:SafeCallback(KeyPicker.Changed, KeyPicker.Value, codes)
    end
    function KeyPicker:OnClick(callback) KeyPicker.Clicked = callback end
    -- What a press does, without one. The state stays, as nobody pressed.
    function KeyPicker:DoClick()
        if not listening and not parent.Disabled then fire(KeyPicker.Mode == "Press" or KeyPicker:GetState()) end
        if Library.ToggleKeybind == KeyPicker then Library:Toggle() end
    end
    function KeyPicker:Display(text) paint(text) end
    function KeyPicker:Update() -- after a script has set a field itself
        if KeyPicker.SyncToggleState and onToggle and KeyPicker.Mode ~= "Always" and parent.Value ~= KeyPicker.Toggled then parent:SetValue(KeyPicker.Toggled) end
        paint()
        Library:UpdateKeybindFrame()
    end
    function KeyPicker:SetText(text)
        KeyPicker.Text = text
        Library:UpdateKeybindFrame()
    end
    function KeyPicker:SetMenuVisibility(visible)
        KeyPicker.MenuVisible = visible
        Library:UpdateKeybindFrame()
    end

    function KeyPicker._held()
        for _, name in ipairs(KeyPicker.Modifiers) do if not UserInputService:IsKeyDown(Enum.KeyCode[MODIFIERS[name]]) then return false end end
        return true
    end
    local function allowed(name, only, never) return (#only == 0 or table.find(only, name) ~= nil) and not table.find(never, name) end
    local function bind(name)
        local modifiers = pressed
        listen(false)
        KeyPicker:SetValue({ name, KeyPicker.Mode, modifiers })
    end

    -- What a key or mouse button does here. Called by the shared listener for the pickers it concerns.
    function KeyPicker._began(name, input)
        if listening then
            -- A left click can't be a key here: on the card it works the card, anywhere else it means the player
            -- went on to something else, which cancels instead of waiting for a key forever. MB2 and MB3 still bind.
            if name == "MB1" then
                local at, topLeft, size = input.Position, card.AbsolutePosition, card.AbsoluteSize
                if at.X < topLeft.X or at.Y < topLeft.Y or at.X > topLeft.X + size.X or at.Y > topLeft.Y + size.Y then W:ClosePopup() end
            elseif name == "Escape" then
                W:ClosePopup()
            elseif name == "Backspace" then
                pressed = {}
                bind("None")
            else
                -- One that can be held with another waits for that one, or to be let go: then it is the key itself.
                local modifier = modifierName(name)
                if modifier and not table.find(pressed, modifier) and allowed(modifier, KeyPicker.WhitelistedModifiers, KeyPicker.BlacklistedModifiers) then
                    table.insert(pressed, modifier)
                    paint()
                elseif not modifier and allowed(name, KeyPicker.Whitelisted, KeyPicker.Blacklisted) then
                    bind(name)
                end
            end
            return
        end
        if W.Listening or UserInputService:GetFocusedTextBox() or not KeyPicker._held() or KeyPicker.SyncToggleState and onToggle and parent.Disabled then return end
        if KeyPicker.Mode == "Toggle" then
            fire(not KeyPicker:GetState())
        elseif KeyPicker.Mode == "Hold" then
            down = true
            fire(true)
        elseif KeyPicker.Mode == "Press" then
            fire(true)
        end
    end
    function KeyPicker._ended(name)
        local modifier = name and modifierName(name)
        if listening and modifier and modifier == pressed[#pressed] then
            table.remove(pressed)
            if allowed(name, KeyPicker.Whitelisted, KeyPicker.Blacklisted) then return bind(name) end
            paint()
        elseif listening and not name then -- let go in another program
            pressed = {}
            paint()
        end
        if not down then return end
        down = false
        fire(false)
    end
    function KeyPicker._listening() return listening end

    -- One pair of listeners serves every keybind, however many a menu has.
    if not keybindInput then
        keybindInput = true
        Library:GiveSignal(UserInputService.InputBegan:Connect(function(input)
            local name = inputBindName(input)
            if not name then return end
            for _, picker in ipairs(table.clone(KeybindEntries)) do
                if picker.Value == name or picker._listening() then task.spawn(picker._began, name, input) end
            end
        end))
        Library:GiveSignal(UserInputService.InputEnded:Connect(function(input)
            local name = inputBindName(input)
            if not name then return end
            for _, picker in ipairs(table.clone(KeybindEntries)) do
                if picker.Value == name or picker._listening() or table.find(picker.Modifiers, modifierName(name) or "") then task.spawn(picker._ended, name) end
            end
        end))
        -- A key let go in another program is never heard of.
        Library:GiveSignal(UserInputService.WindowFocusReleased:Connect(function()
            for _, picker in ipairs(table.clone(KeybindEntries)) do task.spawn(picker._ended) end
        end))
    end

    function KeyPicker._shut() if card then W:ClosePopup() end end
    function KeyPicker._gone()
        KeyPicker._ended()
        drop(KeybindEntries, KeyPicker)
        Library:UpdateKeybindFrame()
    end

    container:Mount(build, KeyPicker)
    if KeyPicker.SyncToggleState then parent._synced = true end
    table.insert(KeybindEntries, KeyPicker)
    Library:UpdateKeybindFrame()
    return KeyPicker
end
end
