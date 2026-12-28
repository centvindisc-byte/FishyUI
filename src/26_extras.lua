-------------------------------------------------------------------------------------------------------
-- Extras: what a script written for Obsidian also calls on the library itself. Colors and icons for its own
-- instances, pieces that lie on the screen outside the menu and can be dragged, tooltips.
-- Nothing here is on the screen until a script asks for it.
-------------------------------------------------------------------------------------------------------
do -- blocks of its own: Luau allows 200 locals in one scope, and all files share one
local getFloats, hold, drag, glass
do
-- For scripts that fill or read them. Of these only Scales does anything: SetDPIScale sets every UIScale in it.
for key in ("Scales Corners SpecificCorners DraggableElements ContextMenus TabButtons Notifications Animations"):gmatch("%a+") do Library[key] = Library[key] or {} end
Library.MinSize = Vector2.new(480, 360) -- the least MakeResizable goes down to
Library.IsRobloxFocused, Library.SearchText = true, ""

-- The gui that holds what lies outside the menu. It starts below Roblox's own bar like Obsidian's, so a place a
-- script gives means the same.
local floats
function getFloats()
    if not floats then
        floats = New("ScreenGui", { Name = "FishyUIFloats", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 1001 })
        if not Library.Unloaded then mountGui(floats) end
        Library:GiveSignal({ Disconnect = function() floats:Destroy() end })
    end
    return floats
end

-- Fields that are looked up when a script reads them, and calls that have nothing to do here.
local function nothing() return true end
setmetatable(Library, { __index = function(_, key)
    if typeof(key) ~= "string" then return end
    local window = rawget(Library, "Window")
    if key == "Floats" or key == "Overlay" then return getFloats() end
    if key == "ActiveTab" then return window and window.ActiveTab end
    if key == "IsLightTheme" then return paleness() > 0.5 end
    if key:find("%l+Info$") then return Motion.Move end -- TweenInfo, TabTransitionInfo and the rest
    return (key:find("Cursor") or key:find("^Update")) and nothing or nil -- there is no cursor of its own
end })
Library.Cursor = setmetatable({}, { __index = function() return nothing end })
Library.Tabs = {} -- by name

-------------------------------------------------------------------------------------------------------
-- Colors, texts and icons
-------------------------------------------------------------------------------------------------------
function Library:AddToRegistry(inst, properties)
    forget(inst)
    self.Registry[inst] = properties
end
function Library:RemoveFromRegistry(inst) forget(inst) end

-- Paints everything again, after a script changed colors in Library.Scheme with those.
function Library:UpdateColorsUsingRegistry()
    local scheme, changed = self.Scheme, {}
    for key, value in pairs(scheme) do
        if (Looks.Synced[key] or value) ~= value then changed[key] = value end
    end
    if changed.Font then self:SetFont(changed.Font) end
    if not next(changed) then return applyTheme() end
    -- Obsidian has one accent and one background, where this has a pair and a gradient.
    local accent, back = changed.AccentColor, changed.BackgroundColor
    changed.Accent = accent and accent:Lerp(Color3.new(1, 1, 1), 0.2)
    if back then changed.DarkColor = changed.DarkColor or back:Lerp(Color3.new(), 0.2) end
    self:ApplyScheme(changed, true)
    syncScheme()
end

function Library:SetFont(face)
    if typeof(face) == "EnumItem" then face = Font.fromEnum(face) end
    local name = face.Family
    for key, entry in pairs(Looks.Fonts) do if entry.Family == name then name = key break end end
    Looks.Fonts[name] = Looks.Fonts[name] or { Name = name, Family = name, Weights = { 400, 700 }, Room = 1.12 }
    self:SetFontFamily(name)
end

function Library:SetBackgroundImage(image)
    self.Scheme.BackgroundImage = image
    local window = self.Window
    self:SafeCallback(window and window.SetBackgroundImage, window, image)
end

function Library:GetBetterColor(color, add)
    add *= (self.IsLightTheme and -4 or 2) / 255
    return Color3.new(math.clamp(color.R + add, 0, 1), math.clamp(color.G + add, 0, 1), math.clamp(color.B + add, 0, 1))
end
function Library:GetLighterColor(color)
    local h, s, v = color:ToHSV()
    return Color3.fromHSV(h, math.max(0, s - 0.1), math.min(1, v + 0.1))
end
function Library:GetDarkerColor(color) return color:Lerp(Color3.new(), 0.5) end

function Library:GetKeyString(key)
    return key.EnumType == Enum.KeyCode and key.Value > 33 and key.Value < 127 and string.char(key.Value) or key.Name
end

function Library:GetTextBounds(text, font, size, width)
    local scale = self.DPIScale
    local bounds = TextService:GetTextBoundsAsync(New("GetTextBoundsParams", { Text = text, RichText = true, Font = font, Size = size * scale, Width = width and width * scale or viewportSize().X - 32 }))
    return math.ceil(bounds.X / scale), math.ceil(bounds.Y / scale)
end

function Library:MouseIsOverFrame(frame, mouse)
    local at, size = frame.AbsolutePosition, frame.AbsoluteSize
    return mouse.X >= at.X and mouse.X <= at.X + size.X and mouse.Y >= at.Y and mouse.Y <= at.Y + size.Y
end

function Library:Validate(given, template)
    if typeof(given) ~= "table" then return template end
    for key, value in pairs(template) do
        if typeof(key) ~= "number" and (given[key] == nil or typeof(value) == "table") then given[key] = self:Validate(given[key], value) end
    end
    return given
end

function Library:GetIcon(name) return findIcon(name) end
Library.GetCustomIcon = Library.GetIcon

function Library:ApplyLucideIcon(image, icon, rotation)
    image.Rotation = rotation or image.Rotation
    return self:ApplyIcon(image, icon)
end

-------------------------------------------------------------------------------------------------------
-- Frames of a script's own
-------------------------------------------------------------------------------------------------------
function Library:MakeLine(frame, info)
    return Themed(New("Frame", merge({ BackgroundTransparency = 0.8, ZIndex = frame.ZIndex }, info), frame), { BackgroundColor3 = "Rim" })
end
function Library:AddOutline(frame)
    local border = Themed(Shape.Border(frame), { Color = "Rim", Transparency = solidRim })
    return border, border
end
function Library:MakeOutline(frame, corner, zIndex)
    local holder = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = zIndex or 1 }, frame)
    Corner(holder, corner or 0)
    self:AddOutline(holder)
    return holder, holder
end

-- Takes hold of `ui`: returns a function that puts it so far from where it is now, but never off the screen.
function hold(ui)
    local gui, from = ui:FindFirstAncestorWhichIsA("LayerCollector"), ui.Position
    local least = gui.AbsolutePosition - ui.AbsolutePosition
    local most = least + (gui.AbsoluteSize.X > 0 and gui.AbsoluteSize or viewportSize()) - ui.AbsoluteSize -- a new gui has no size yet
    return function(by)
        ui.Position = from + UDim2.fromOffset(math.max(least.X, math.min(by.X, most.X)), math.max(least.Y, math.min(by.Y, most.Y)))
    end
end

-- Calls `start()` for a press on `handle`, and what that returns with how far the pointer has come. Returns the connection.
function drag(handle, start)
    return handle.InputBegan:Connect(function(input)
        local move = isPointer(input) and start()
        if not move then return end
        local origin, moved = input.Position, false
        follow(input, function(position)
            local by = position - origin
            moved = moved or by.Magnitude > L.TapSlop
            if moved then move(by) end
        end)
    end)
end

-- `ignoreToggled`: also while the menu is closed.
function Library:MakeDraggable(ui, handle, ignoreToggled, isWindow)
    self:GiveSignal(drag(handle, function() return (ignoreToggled or self.Toggled) and not (isWindow and self.CantDragForced) and hold(ui) end))
end

function Library:MakeResizable(ui, handle, callback)
    self:GiveSignal(drag(handle, function()
        local size = ui.Size
        return function(by)
            ui.Size = UDim2.new(size.X.Scale, math.max(self.MinSize.X, size.X.Offset + by.X), size.Y.Scale, math.max(self.MinSize.Y, size.Y.Offset + by.Y))
            self:SafeCallback(callback)
        end
    end))
end

-- Shows like the menu's own tooltips and, as Obsidian's, only while the menu is open.
function Library:AddTooltip(text, disabledText, target)
    local tip = { Disabled = false }
    local enter, leave = bindTooltip(target, function() return tip.Disabled and disabledText or not tip.Disabled and text end)
    local gone = target.Destroying:Connect(function() tip:Destroy() end)
    tip.Signals = { self:GiveSignal(enter), self:GiveSignal(leave), self:GiveSignal(gone) }
    function tip:Destroy()
        for _, signal in ipairs(tip.Signals) do
            signal:Disconnect()
            drop(Library.Signals, signal)
        end
        if Library.Window then Library.Window._W:HideTooltip(target) end
    end
    return tip
end

-- Words lie right on it, so it is one color: a gradient would run through them too.
function glass(ui)
    Corner(ui, 10)
    return Library:AddOutline(Themed(ui, { BackgroundColor3 = function() return glassAt(0.5) end })), GlassEdge(ui, 10, 0.8, 1)
end
end

-------------------------------------------------------------------------------------------------------
-- Pieces on the screen
-------------------------------------------------------------------------------------------------------
do
local SIDE = 14
local pieces = Library.DraggableElements
local place, widest
do
local spots, due = {}, false -- where each was put: one that is somewhere else was moved by the player or the script

local function extent(ui) -- a new one has only the size it was given
    local size, first, scale = ui.AbsoluteSize, ui.Size, Library.Scales[ui]
    scale = scale and scale.Scale or 1
    return math.max(size.X, first.X.Offset * scale), math.max(size.Y, first.Y.Offset * scale)
end

-- How wide one may be, before its scale.
function widest(ui)
    local screen, scale = getFloats().AbsoluteSize.X, Library.Scales[ui]
    return ((screen > 0 and screen or viewportSize().X) - 12) / (scale and scale.Scale or 1) -- a new gui has no size yet
end

-- Puts it at the left, below those of `others` that are in its way.
local function stack(ui, others)
    local wide, tall = extent(ui)
    local y, hit = 6, nil
    repeat
        hit = false
        for _, other in ipairs(others) do
            local at, _, high = other.Position, extent(other)
            local low = at.Y.Offset + high
            if at.X.Offset < 6 + wide and at.Y.Offset < y + tall and low > y then y, hit = low + 6, true end
        end
    until not hit
    ui.Position = UDim2.fromOffset(6, y)
    hold(ui)(Vector2.zero)
    spots[ui] = ui.Position
end

-- The screen changed, or how tall one is: those nobody moved close up again, and all of them stay on the screen.
local function arrange()
    if due then return end
    due = true
    task.defer(function()
        due = false
        local column, placed = {}, {}
        for _, ui in ipairs(pieces) do
            if Shape.Bound[ui] then Shape.Bound[ui]() end -- how wide it may be has changed too
            if ui.Position ~= spots[ui] then hold(ui)(Vector2.zero) end
            table.insert(ui.Position == spots[ui] and column or placed, ui)
        end
        table.sort(column, function(a, b) return a.Position.Y.Offset < b.Position.Y.Offset end)
        for _, ui in ipairs(column) do
            stack(ui, placed)
            table.insert(placed, ui)
        end
    end)
end

local function forgetPiece(ui)
    Library.Scales[ui], spots[ui] = nil, nil
    drop(pieces, ui)
end

function place(ui, fixed)
    for _, other in ipairs(table.clone(pieces)) do if not other.Parent then forgetPiece(other) end end -- its signal may come later
    ui.Active = true -- or a finger on it turns the camera as well
    ui.Parent = getFloats()
    if not fixed then Library.Scales[ui] = New("UIScale", { Scale = Looks.ScaleFor(200, 40) }, ui) end
    stack(ui, pieces)
    table.insert(pieces, ui)
    local screen, tall = ui.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange), ui.AbsoluteSize.Y
    ui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        local now = ui.AbsoluteSize.Y
        if now ~= tall then arrange() end
        tall = now
    end)
    ui.Destroying:Connect(function() -- by the script too, which gets the bare instance
        screen:Disconnect()
        forgetPiece(ui)
    end)
end
end

local Piece = {}
Piece.__index = Piece

-- As wide as its words, whoever changes them, with room for an icon on one side. Without words, an icon in the middle.
function Piece:_fit()
    local ui, icon, big = self._ui, self.IconImage, self._size
    local plain, lines = ui.Text:gsub("<.->", ""):gsub("\n", "\n")
    local alone = plain == "" and icon
    local room, side = icon and not alone and big + 6 or 0, if alone then 0.5 elseif tostring(self._side):lower() == "right" then 1 else 0
    local size = alone and UDim2.fromOffset(big + 12, big + 12)
        or UDim2.fromOffset(math.min(textWidth(plain, 14, Enum.Font.GothamBold) + SIDE * 2 + room, widest(ui)), math.ceil(18 + (14 + lines * 17) * textScale()))
    ui.TextXAlignment = Enum.TextXAlignment[room == 0 and "Center" or side == 0 and "Right" or "Left"]
    if icon then icon.Size, icon.Position = UDim2.fromOffset(big, big), UDim2.new(side, (0.5 - side) * big, 0.5, 0) end
    if size == ui.Size then return end
    ui.Size = size
    if ui.Parent then hold(ui)(Vector2.zero) end
end
function Piece:SetText(text) self._ui.Text = tostring(text) end
function Piece:SetVisible(on) self._ui.Visible = on end
function Piece:SetIcon(icon)
    if self.IconImage then self.IconImage:Destroy() end
    self.IconImage = Symbol(self._ui, icon, nil, 16, 2)
    if self.IconImage then Themed(self.IconImage, { ImageColor3 = "TextPrimary" }) end
    self:_fit()
end
function Piece:SetIconPosition(side)
    self._side = side
    self:_fit()
end
function Piece:SetIconSize(size)
    self._size = size
    self:_fit()
end
function Piece:Destroy()
    self.Destroyed = true
    for _, connection in pairs(self.Connections) do connection:Disconnect() end
    drop(pieces, self._ui)
    Library.Scales[self._ui] = nil
    self._ui:Destroy()
end

local function newPiece(class, info, size)
    local ui = New(class, { Name = "Float", BackgroundTransparency = 0, TextSize = 14, RichText = true, TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(info.Text or "") })
    local border, edge = glass(sized(Themed(ui, { FontFace = FONT_BOUND.Bold.FontFace, TextColor3 = "TextPrimary" })))
    New("UIPadding", { PaddingLeft = UDim.new(0, SIDE), PaddingRight = UDim.new(0, SIDE) }, ui) -- the light on the glass goes all the way round
    edge.Position, edge.Size = UDim2.fromOffset(-SIDE, 0), UDim2.new(1, SIDE * 2, 1, 0)
    local piece = setmetatable({ Connections = {}, Destroyed = false, _ui = ui, _side = info.IconPosition, _size = info.IconSize or size }, Piece)
    piece[class:sub(5)] = ui
    piece:SetIcon(info.Icon)
    local function fit() piece:_fit() end
    Shape.Bind(ui, fit)
    ui:GetPropertyChangedSignal("Text"):Connect(fit)
    local dragged
    drag(ui, function()
        dragged = false
        local move = hold(ui)
        return not info.ExcludeDragging and function(by)
            dragged = true
            move(by)
        end
    end)
    if class == "TextButton" then
        ui.MouseEnter:Connect(function()
            Tween(border, Motion.Hover, { Transparency = 0 })
            playSound("Hover")
        end)
        ui.MouseLeave:Connect(function() Tween(border, Motion.Leave, { Transparency = solidRim() }) end)
        ui.MouseButton1Click:Connect(function()
            if dragged then return end
            playSound("Press")
            Library:SafeCallback(info.Callback or info.Func, piece)
        end)
    end
    place(ui, info.ExcludeScaling)
    return piece
end

function Library:AddDraggableLabel(text, icon, side)
    return newPiece("TextLabel", typeof(text) == "table" and text or { Text = text, Icon = icon, IconPosition = side }, 16)
end
function Library:AddDraggableButton(text, callback, fixedSize, fixedPlace)
    return newPiece("TextButton", typeof(text) == "table" and text or { Text = text, Func = callback, ExcludeScaling = fixedSize, ExcludeDragging = fixedPlace }, 16)
end
function Library:AddDraggableImageButton(icon, size, callback, fixedSize, fixedPlace)
    return newPiece("TextButton", typeof(icon) == "table" and icon or { Icon = icon, IconSize = size, Func = callback, ExcludeScaling = fixedSize, ExcludeDragging = fixedPlace }, 24)
end

-- A card that grows with what a script puts in its container.
function Library:AddDraggableMenu(name)
    local holder = New("Frame", { Name = "Float", AutomaticSize = Enum.AutomaticSize.XY })
    Shape.Bind(holder, function() holder.Size = UDim2.fromOffset(math.min(textWidth(name, 14, Enum.Font.GothamBold) + SIDE * 2, widest(holder)), 35) end)
    glass(holder)
    local label = Themed(Text(holder, { Text = name, Size = UDim2.new(1, 0, 0, 34), Active = true }), { TextColor3 = "TextPrimary" })
    local container = New("Frame", { Name = "Container", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY, Position = UDim2.fromOffset(0, 35), Size = UDim2.fromScale(1, 0) }, holder)
    stackLayout(container, 7)
    local gap = UDim.new(0, 7)
    New("UIPadding", { PaddingTop = gap, PaddingBottom = gap, PaddingLeft = gap, PaddingRight = gap }, container)
    self:MakeDraggable(holder, label, true)
    place(holder)
    return holder, container, label, self:MakeLine(holder, { Position = UDim2.fromOffset(0, 34), Size = UDim2.new(1, 0, 0, 1) }), New("UIPadding", { PaddingLeft = UDim.new(0, SIDE) }, label)
end

local watermark
function Library:SetWatermarkVisibility(on)
    watermark = watermark or self:AddDraggableLabel("")
    watermark:SetVisible(on)
end
function Library:SetWatermark(text)
    if not watermark then self:SetWatermarkVisibility(false) end
    watermark:SetText(text)
end
end
end
