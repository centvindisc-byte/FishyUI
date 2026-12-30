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
local Elements, Host, newHost, FieldRow, Container, newContainer, stackLayout, bindTooltip, AccessoryRow, newGroupbox, newTabbox, relay, changed, drop
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
Elements = {}

function drop(list, item)
    local at = list and table.find(list, item)
    if at then table.remove(list, at) end
end

-- One per tab: the queue of views still to be built, and whether anybody can see the tab.
Host = {}
Host.__index = Host

-- Fields scripts may read an instance from. Reading one early builds the tab it is on.
local VIEW_FIELDS = { Frame = true, Card = true, Container = true, Instance = true, Holder = true, Page = true, Scroller = true, Sides = true, Button = true, Label = true, TextLabel = true, ImageLabel = true, VideoFrame = true, ViewportFrame = true }
local Controls = {} -- the methods every control has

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
    host.Shared = { __index = function(object, key) return Controls[key] or host.Meta.__index(object, key) end }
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
    local scale = self.W.Scale.Scale
    for _, early in ipairs({ true, false }) do
        local changes = {}
        for _, track in ipairs(tracks) do
            if track.Early == early then
                track:Measure(scale)
                table.insert(changes, track.Read(track.Width))
            end
        end
        for _, change in ipairs(changes) do change() end
    end
end

-- A width somebody follows, in the design's own pixels: what the scale of the window does to it is taken out.
local Track = {}
Track.__index = Track
function Track:Measure(scale)
    self.Scale = scale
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
    local scales = {}
    for _, early in ipairs({ true, false }) do
        local changes = {}
        for track in pairs(tracks) do
            if track.Early == early then
                local width, scale = track.Width, track.Scale
                scales[track.W] = scales[track.W] or track.W.Scale.Scale
                track:Measure(scales[track.W])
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
        track:Measure(self.W.Scale.Scale)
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

-- The tab opens: whatever is still missing is built, and what changed meanwhile is brought up to date.
function Host:Open()
    self.Scope.hidden = false
    self:Build()
    freshenScope(self.Scope)
    self:CatchUp()
end

-- Its tab is gone: nothing follows the look for it any more.
function Host:Drop()
    self.Built, self.Scope.hidden = true, true
    drop(ThemeScopes, self.Scope)
    for inst in pairs(table.clone(self.Scope.Members)) do forget(inst) end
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
    return setmetatable({ W = W, Host = host, Order = 0, Visible = true, Elements = {} }, Container)
end

-- `control`: what `build` is the view of. One destroyed before its tab opens is never built, nor what is in it.
function Container:Mount(build, control)
    self.Host:Mount(function() if not self.Destroyed and not (control and control.Destroyed) then build() end end)
end

-- Nobody can see these any more: what they have open closes.
local function shut(items)
    for _, item in ipairs(items) do
        if item.Close then item:Close() end -- the card of a gear
        if item._shut then item._shut() end
        shut(item.Addons or item.Elements)
    end
end
-- `inst`, if it is built, goes out of sight with them. Nothing will say that the pointer has left what is in it.
local function leave(W, inst, items)
    if not inst then return end
    shut(items)
    W:HideTooltip(inst)
    for field in pairs(FieldDriver.live) do
        if field.Label:IsDescendantOf(inst) then field.hovered, field.held = false, false end
    end
end

-- `box` is one of what this one holds, and goes when it goes. One that a script adds later goes at once.
function Container:Hold(box)
    box.List = self.Elements
    table.insert(self.Elements, box)
    if self.Destroyed then box:Destroy() end
end
-- What it looks like is built: the frame that shows and hides, and the one that holds its elements.
function Container:View(card, content)
    self.Card, self.Holder, self.Frame, self.Container = card, card, content, content
    if not self.Visible then card.Visible = false end
end

-- A box shows while the script hasn't hidden it and, where it depends on something (`Allows`), that allows it.
function Container:SetVisible(value)
    self.Off = not value
    self:Update()
end
function Container:Show() self:SetVisible(true) end
function Container:Hide() self:SetVisible(false) end
function Container:Update()
    local on = not self.Off and (not self.Allows or self.Allows())
    if on == self.Visible and not self.Destroyed then return end
    self.Visible = on
    local card = rawget(self, "Card")
    if card then card.Visible = on end
    if not on then leave(self.W, card, self.Elements) end
    if self.Relist then self.Relist() end
    for _, box in ipairs(self.Elements) do if box.Allows then box:Update() end end
end

function Container:Destroy()
    if self.Destroyed then return end
    self.Destroyed, self.Off = true, true
    for _, item in ipairs(table.clone(self.Elements)) do if item.Destroy then item:Destroy() end end
    if self._gone then self._gone() end
    drop(self.List, self)
    drop(Library.DependencyBoxes, self)
    self:Update()
    if self.Own then self.Own:Drop() end
    for _, key in ipairs({ "Card", "Button", "Page", "Entry" }) do
        local inst = rawget(self, key)
        if inst then inst:Destroy() end
    end
end
-- Obsidian's calls for what a layout does here by itself, and for cards pulled out of the window, which there are none of.
for name in ("Resize RefreshSides Hover UpdateTabInfo UpdateCorners SetPoppedOut TogglePoppedOut SetMaxPopOutHeight SetPopOutWidth"):gmatch("%a+") do
    Container[name] = function() end
end

-- Keeps the whole card to `height`, or lets it be as tall as it comes with nil: past that its content scrolls. A page
-- and the card of a gear scroll by themselves.
function Container:SetMaxHeight(height)
    self.MaxHeight = height
    self:Mount(function()
        if self.Fit then return self.Fit() end
        local card, frame = rawget(self, "Card"), self.Frame
        if not card then return end
        local less = if self.Tabbox then 65 else 55 -- the card's padding and its header
        if card == frame and not self.Tabbox then -- a dependency box holds its elements itself: they move into a frame that can scroll
            less = card:FindFirstChildOfClass("UIPadding") and 26 or 2
            frame = New("Frame", { Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y })
            for _, child in ipairs(card:GetChildren()) do if child:IsA("GuiObject") then child.Parent = frame end end
            stackLayout(frame, L.ElementGap)
            frame.Parent, self.Frame, self.Container = card, frame, frame
        end
        local scroll = Themed(New("ScrollingFrame", {
            BackgroundTransparency = 1, LayoutOrder = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3, ScrollBarImageTransparency = 0.6, ScrollingDirection = Enum.ScrollingDirection.Y,
        }, frame.Parent), { ScrollBarImageColor3 = "Glyph" })
        -- It cuts off what is outside it: the outlines get room, and its bar stands in the card's own padding.
        Pad(scroll, 8, 1, 8)
        frame.Parent = scroll
        function self.Fit()
            scroll.Visible = frame.Visible
            scroll.Size = UDim2.new(1, 16, 0, math.ceil(math.min(frame.AbsoluteSize.Y / self.W.Scale.Scale + 2, math.max(40, (self.MaxHeight or 9999) - less))))
        end
        for _, property in ipairs({ "AbsoluteSize", "Visible" }) do frame:GetPropertyChangedSignal(property):Connect(self.Fit) end
        self.Fit()
    end)
end

-------------------------------------------------------------------------------------------------------
-- What every control can do. Its own file sets `Holder` (its row, once built), `_paint` (draws it from its state),
-- `_gone` (what else goes with it), `_shut` (closes what it has open) and `_strip`, or `_field`, `_words`, `_inset` and `_taken`, where pickers and a gear go.
-------------------------------------------------------------------------------------------------------
-- Runs a script's callbacks one after the other and waits for each, then shows what depends on the value with `show`.
-- Where one of them waits or loops, that doesn't: it shows as soon as it does.
function relay(show, first, second, ...)
    local through = false
    task.defer(function() if not through then show() end end)
    Library:SafeCallback(first, ...)
    Library:SafeCallback(second, ...)
    through = true
    show()
end
-- `said`: what both are told; without it the second hears the value as it is by then.
function changed(control, said)
    relay(function()
        Library:UpdateDependencyBoxes()
        if control._synced then Library:UpdateKeybindFrame() end
    end, control.Callback, function(value) return Library:SafeCallback(control.Changed, if said == nil then control.Value else value) end, if said == nil then control.Value else said)
end

-- The object a script gets back for a control. `list` is where it is found by `idx`, `owner` the control it sits on.
function Container:Control(state, idx, info, list, owner)
    info = info or {}
    if idx == nil then idx = info.Idx end
    state.Idx, state.Parent, state.Addons, state.Disabled, state.Visible = idx, owner or self, {}, info.Disabled == true, info.Visible ~= false
    state.Callback, state.Changed, state.Tooltip, state.DisabledTooltip = info.Callback, info.Changed, info.Tooltip, info.DisabledTooltip
    state._box, state._list = self, list
    table.insert(owner and owner.Addons or self.Elements, state)
    if idx ~= nil and list then list[idx] = state elseif list == Library.Labels or list == Library.Buttons then table.insert(list, state) end
    if self.W.Found and state.Type ~= "Label" and state.Type ~= "Stats" and state.Type ~= "Divider" then table.insert(self.W.Found, { state, self }) end
    return setmetatable(state, self.Host.Shared)
end

function Controls:OnChanged(callback) self.Changed = callback end
function Controls:RunChanged() if not self.Disabled then changed(self) end end

function Controls:Display()
    if self._paint then self._paint() end
    if self.SetText and self.Text then self:SetText(self.Text) end
end
for name in ("UpdateColors Update RefreshPool BuildDropdownList RecalculateListSize"):gmatch("%a+") do Controls[name] = Controls.Display end

function Controls:SetDisabled(disabled)
    self.Disabled = disabled
    if self._paint then self._paint() end
    if disabled and self._shut then self._shut() end
    if self.Settings then self.Settings:Update() end
end

function Controls:SetVisible(visible)
    self.Visible = visible
    local holder = rawget(self, "Holder")
    if holder then holder.Visible = visible end
    if not visible then leave(self._box.W, holder, { self }) end
    if self.Settings then self.Settings:Update() end
end

function Controls:Destroy()
    if self.Destroyed then return end
    self.Destroyed, self.Disabled = true, true -- a hand that still holds it moves nothing
    local list, idx, W, holder = self._list, self.Idx, self._box.W, rawget(self, "Holder")
    leave(W, holder, { self })
    if self._gone then self._gone() end
    for _, addon in ipairs(table.clone(self.Addons)) do addon:Destroy() end
    if holder then holder:Destroy() end
    drop(self.Parent.Addons or self.Parent.Elements, self)
    if list and idx == nil then drop(list, self) elseif list and list[idx] == self then list[idx] = nil end
    for i, entry in ipairs(W.Found or {}) do if entry[1] == self then table.remove(W.Found, i) break end end
    -- What depended on it goes by the rest of its conditions.
    for _, box in ipairs(Library.DependencyBoxes) do
        for i = #box.Dependencies, 1, -1 do
            if box.Dependencies[i][1] == self then
                table.remove(box.Dependencies, i)
                box:Update()
            end
        end
    end
end

function Controls:_says() return self.Disabled and self.DisabledTooltip or self.Tooltip end
function Controls:_tip(target)
    local text = self:_says()
    if text and text ~= "" then self._box.W:ShowTooltip(target, text) end
end

function Controls:AddKeyPicker(idx, info)
    Elements.KeyPicker(self._box, self, idx, info)
    return self
end
function Controls:AddColorPicker(idx, info)
    Elements.ColorPicker(self._box, self, idx, info)
    return self
end
function Controls:AddSettings(info) return self.Settings or Elements.Settings(self._box, self, info or {}) end

-- A line of small things at the right of `parent`. `fit` is told how wide it is.
local function newStrip(container, parent, control, fit, early)
    local strip = New("Frame", {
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
    strip.Parent = parent
    container.Host:Track(strip, function(width) return function() fit(width) end end, early)
    return strip
end

-- In a field or a button that line lies inside, `_inset` from its right end, and the words give up width for it:
-- `_taken` is what they have to leave free there.
function Controls:_strip()
    assert(self._words, "nothing can be added to a " .. self.Type .. " like this one")
    local strip = newStrip(self._box, self._field, nil, function(width)
        self._taken = self._inset + width + 4
        self:_fit()
    end, true)
    strip.Position, strip.ZIndex, self._line = UDim2.new(1, -self._inset, 0.5, 0), 5, strip
    self._strip = function() return strip end
    return strip
end
function Controls:_fit()
    self._words.Size = UDim2.new(1, -self._words.Position.X.Offset - self._taken, 1, 0)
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

-- Returns its connections. Without `W` it looks for the window when the pointer comes.
function bindTooltip(target, getText, W)
    return target.MouseEnter:Connect(function()
        local text = getText()
        W = W or Library.Window and Library.Window._W
        if W and text and text ~= "" then W:ShowTooltip(target, text) end
    end), target.MouseLeave:Connect(function()
        if W then W:HideTooltip(target) end
    end)
end

-- For a tab: on its button, where a slim sidebar otherwise shows its name.
function Container:SetTooltip(text)
    self.Tooltip = text
    if self.Tipped or not (text or self.W.Slim) then return end
    self.Tipped = true
    local function bind() bindTooltip(self.Button, function() return self.Tooltip or self.W.Slim and self.Name end, self.W) end
    if rawget(self, "Button") then bind() else self:Mount(bind) end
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
-- `words`: only text of that size, which stands closer until something joins it.
function AccessoryRow(container, order, words)
    local row = New("Frame", {
        Name = "Row",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, words and math.max(22, words + 9) or L.RowHeight),
        LayoutOrder = order,
    })
    local label = Themed(Text(row, {
        Name = "Label",
        FontFace = FONT_MEDIUM,
        TextSize = words or 13,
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
        strip = newStrip(container, row, control, function(width) label.Size = UDim2.new(1, -width - 6, 1, 0) end)
        return strip
    end
    return view
end

-------------------------------------------------------------------------------------------------------
-- Groupbox: a card with a title and the element stack.
-------------------------------------------------------------------------------------------------------
local function CardHeader(parent, title, icon)
    local header = New("Frame", {
        Name = "Header",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 23),
        LayoutOrder = 1,
    }, parent)
    -- The icon a script gave, else the one that fits the title, else a bead of light.
    local image, textX = Symbol(header, icon, title, 16, 3), 13
    if image then
        image.Position, textX = UDim2.new(0, 8, 0.5, 0), 24
        Themed(image, { ImageColor3 = "Accent" })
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
    local line = Themed(New("Frame", { Name = "Line", Position = UDim2.new(0, 0, 1, 3), Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 0.9, ZIndex = 3 }, header), { BackgroundColor3 = "Rim" })
    return header, label, line
end

-- The card stacks its own content: its material is all corner, gradient and stroke, which no layout moves.
-- `plain`: one inside another card has no material of its own.
local function newCard(column, name, order, plain)
    local card = New("Frame", {
        Name = name,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = order,
    }, column)
    if plain then
        card.BackgroundTransparency = 1
    else
        CardMaterial(card, L.CardRadius)
        Pad(card, L.CardPadding, L.CardPadding, L.CardPadding, L.CardPadding)
    end
    stackLayout(card, 9)
    return card, card
end
Container.NewCard = newCard -- for the files that follow

-- `named`: the cards of its page by their names.
function newGroupbox(W, host, getColumn, order, info, named)
    local groupbox, title, collapsed = newContainer(W, host), info.Name or "Groupbox", info.Collapsed == true
    groupbox.Name, groupbox.Type, groupbox.Place = title, "Groupbox", order
    local key, fold = string.format("%s/%s/%s", W.Info.Title, tostring(host.Name), title), nil
    while host[key] do key ..= "+" end -- another card of that name is kept apart
    host[key], named[title] = true, groupbox
    function groupbox._gone()
        host[key] = nil
        if named[title] == groupbox then named[title] = nil end
    end
    local folds = info.DisableCollapsing ~= true -- by the player; a script always can
    groupbox.Collapsed = collapsed
    if folds and Prefs.Folds[key] ~= nil then groupbox.Collapsed = Prefs.Folds[key] end
    -- Folds the card to its header, or opens it. What the player did with a click is kept for next time.
    function groupbox:SetCollapsed(value, instant)
        if self.Collapsed == (value == true) then return end
        self.Collapsed = value == true
        if self.Collapsed then leave(W, rawget(self, "Frame"), self.Elements) end
        if fold then fold(instant == true or not host:Seen()) end
    end
    function groupbox:ToggleCollapsed() self:SetCollapsed(not self.Collapsed) end
    -- A line or more under the title, folded away with the rest.
    local words
    function groupbox:SetDescription(text)
        self.Description = text
        self:Mount(function()
            words = words or Themed(Text(self.Frame, {
                FontFace = FONT_MEDIUM, TextSize = 12, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
                Size = UDim2.fromScale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 0,
            }), { TextColor3 = "TextMuted" })
            words.Text, words.Visible = self.Description or "", self.Description ~= nil
        end)
    end
    groupbox:Mount(function()
        local card, body = newCard(nil, "Groupbox_" .. title, order)
        local header, label, line = CardHeader(body, tostring(title), info.IconName or info.Icon)
        local turn
        if folds then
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
        groupbox:View(card, content)
        local layout, gap = content:FindFirstChildOfClass("UIListLayout"), body:FindFirstChildOfClass("UIListLayout")
        local full, spring = 0, nil
        function fold(instant)
            local open = groupbox.Collapsed and 0 or 1
            if turn then turn(open == 1, instant) end
            line.Visible = open == 1
            if not spring then
                -- The space above the content folds with it.
                gap.Padding = UDim.new()
                Pad(content, 0, 9)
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
        if groupbox.Collapsed then content.Visible, line.Visible = false, false end
        if turn then
            turn(not groupbox.Collapsed, true)
            -- Out to the card's edges, and down to where the first control's own reach begins.
            local hit = New("TextButton", { Name = "Fold", BackgroundTransparency = 1, Position = UDim2.fromOffset(-L.CardPadding, -L.CardPadding), Size = UDim2.new(1, L.CardPadding * 2, 1, L.CardPadding + 6), ZIndex = 4 }, header)
            hit.MouseButton1Click:Connect(function()
                groupbox:SetCollapsed(not groupbox.Collapsed)
                Prefs.Folds[key] = if groupbox.Collapsed == collapsed then nil else groupbox.Collapsed
                savePrefs("Folds", key)
                playSound(groupbox.Collapsed and "ToggleOff" or "ToggleOn")
            end)
        end
        card.Parent = getColumn()
    end)
    if info.Description then groupbox:SetDescription(info.Description) end
    if info.MaxHeight then groupbox:SetMaxHeight(info.MaxHeight) end
    if info.Visible == false then groupbox:Hide() end
    return groupbox
end

-------------------------------------------------------------------------------------------------------
-- Tabbox: a card whose header is a segmented glass track; a liquid plate slides between the segments.
-------------------------------------------------------------------------------------------------------
function newTabbox(W, host, getColumn, order, info, plain)
    local tabbox = newContainer(W, host)
    tabbox.Name, tabbox.Type = "Tabbox", "Tabbox"
    tabbox.Tabs = tabbox.Elements
    local track, body, lensTrack, lens
    local trackWidth = 0

    local function relayout(instant)
        if not track then return end
        local shown = {}
        for _, tab in ipairs(tabbox.Tabs) do if tab.Visible then table.insert(shown, tab) end end
        local width, active = (trackWidth - 6) / math.max(1, #shown), nil
        for i, tab in ipairs(shown) do
            local button, x = rawget(tab, "Button"), 3 + (i - 1) * width
            if button then
                button.Position = UDim2.fromOffset(x, 0)
                button.Size = UDim2.new(0, width, 1, 0)
                if tab.Sign then -- side by side in the middle, the name cut short where there is no room
                    local name = tab.Label.Text
                    local room = name == "" and -5 or math.min(textWidth(name, 12, Enum.Font.GothamBold) + 2, width - 24)
                    tab.Sign.Position = UDim2.new(0.5, -(room + 5) / 2, 0.5, 0)
                    tab.Label.Position, tab.Label.Size = UDim2.new(0.5, (19 - room) / 2, 0, 0), UDim2.new(0, math.max(0, room), 1, 0)
                end
            end
            if tab == tabbox.ActiveTab then active = x end
        end
        if not active then return end
        lens.length = width
        lens:SetTarget(active)
        if instant then lens:Snap() end
    end
    local function snapLayout() relayout(true) end
    tabbox.Arrange = snapLayout

    tabbox:Mount(function()
        local card
        card, body = newCard(nil, "Tabbox", order, plain)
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
        tabbox:View(card)
        tabbox.Track = track
        card.Parent = getColumn()
        host:Track(track, function(width)
            trackWidth = width
            return snapLayout
        end)
        Shape.Bind(track, snapLayout) -- another text size needs another width
    end)

    local function open(tab) -- or none
        local previous = tabbox.ActiveTab
        if previous then leave(W, rawget(previous, "Frame"), previous.Elements) end
        tabbox.ActiveTab = tab
        if tabbox.Opened then tabbox.Opened(tab, previous) end
        if not track then return end
        for _, other in ipairs(tabbox.Tabs) do
            if rawget(other, "Frame") then
                other.Frame.Visible = other == tab
                local color = other == tab and Glass.TextPrimary or Glass.TextMuted
                Tween(other.Label, Motion.Hover, { TextColor3 = color })
                if other.Sign then Tween(other.Sign, Motion.Hover, { ImageColor3 = color }) end
            end
        end
        if not (tab and previous) then lensTrack.Visible = tab ~= nil end
        relayout(not previous)
    end

    function tabbox:SetMaxHeight(height)
        info.MaxHeight = height
        for _, tab in ipairs(tabbox.Tabs) do tab:SetMaxHeight(height) end
    end

    function tabbox:AddTab(name, icon, height)
        name = tostring(name or "")
        local tab, key = newContainer(W, host), name:match("%S") and name or tostring(#tabbox.Tabs + 1)
        tab.Name, tab.Type, tab.Tabbox, tab.Within = key, "SubTab", tabbox, tabbox.Within
        if key ~= name then name = "" end

        function tab:Show()
            if tabbox.ActiveTab == tab then return end
            playSound("Tab")
            open(tab)
        end
        function tab:Hide() if tabbox.ActiveTab == tab then open() end end
        -- Its segment comes or goes. When it was the open one, the first that is left opens.
        function tab:Update()
            local on = not self.Off
            if on == self.Visible then return end
            self.Visible = on
            if rawget(self, "Button") then self.Button.Visible = on end
            if on and not tabbox.ActiveTab then
                open(self)
            elseif not on and tabbox.ActiveTab == self then
                local first
                for _, other in ipairs(tabbox.Tabs) do if not first and other.Visible then first = other end end
                open(first)
            end
            snapLayout()
            if tabbox.Relist then tabbox.Relist() end
        end

        tabbox:Hold(tab)
        if not tabbox.ActiveTab then tabbox.ActiveTab = tab end
        tab:Mount(function()
            local content = New("Frame", {
                Name = "Tab_" .. key,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 3,
                Visible = tabbox.ActiveTab == tab,
            }, body)
            stackLayout(content, L.ElementGap)
            tab:View(content, content)
            tab.Button = New("TextButton", {
                Name = key,
                BackgroundTransparency = 1,
                ZIndex = 4,
            }, track)
            if not tab.Visible then tab.Button.Visible = false end
            local function color() return tabbox.ActiveTab == tab and Glass.TextPrimary or Glass.TextMuted end
            tab.Label = Themed(Text(tab.Button, {
                Text = name,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Center,
                Position = UDim2.fromOffset(4, 0),
                Size = UDim2.new(1, -8, 1, 0),
                ZIndex = 5,
            }), { TextColor3 = color })
            tab.Sign = icon and Symbol(tab.Button, icon, nil, 14, 5)
            if tab.Sign then Themed(tab.Sign, { ImageColor3 = color }) end
            tab.Button.MouseButton1Click:Connect(function() tab:Show() end)
            if not host.Building then relayout(true) end
        end)
        height = height or info.MaxHeight
        if height then tab:SetMaxHeight(height) end
        return tab, key
    end

    return tabbox
end

-- A tabbox inside a card.
function Container:AddTabbox(info)
    local tabbox = newTabbox(self.W, self.Host, function() return self.Frame end, self:NextOrder(), typeof(info) == "table" and info or {}, true)
    tabbox.Within = self
    self:Hold(tabbox)
    return tabbox
end

-------------------------------------------------------------------------------------------------------
-- Dependency boxes: containers that only show while other elements hold given values.
-------------------------------------------------------------------------------------------------------
-- Every control change re-checks every box (a slider does it on each step of a drag), so the frame is only touched
-- when the answer actually flips.
local function newDependent(parent, build, follows)
    local box = newContainer(parent.W, parent.Host)
    box.Dependencies, box.Within = {}, parent
    function box.Allows()
        if follows and not parent.Visible then return false end
        for _, dependency in pairs(box.Dependencies) do
            local element, expected = dependency[1], dependency[2]
            local value = element and element.Value
            if typeof(value) == "table" then value = value[expected] and expected end -- one pick of several
            if element and value ~= expected then return false end
        end
        return true
    end
    function box:SetupDependencies(dependencies)
        box.Dependencies = dependencies or {}
        box:Update()
    end
    box:Mount(function() box:View(build()) end)
    table.insert(Library.DependencyBoxes, box)
    parent:Hold(box)
    box:Update()
    return box
end

function Container:AddDependencyBox()
    local order = self:NextOrder()
    return newDependent(self, function()
        local frame = New("Frame", {
            Name = "DependencyBox",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = order,
        }, self.Frame)
        stackLayout(frame, L.ElementGap)
        return frame, frame
    end)
end

-- The same as a card of its own under the groupbox's, which hides it along with itself.
function Container:AddDependencyGroupbox()
    if not self.Place then return self:AddDependencyBox() end
    return newDependent(self, function() return newCard(self.Card.Parent, "DependencyGroupbox", self.Place) end, true)
end

function Library:UpdateDependencyBoxes()
    if self._changed then self._changed() end -- SaveManager listens here for its autosave
    for _, box in ipairs(self.DependencyBoxes) do box:Update() end
end

-------------------------------------------------------------------------------------------------------
-- Label
-------------------------------------------------------------------------------------------------------
-- The forms a script may use: (info), (idx, info), or (text, what `key` stands for, idx). Returns info and idx.
local function described(key, first, second, idx)
    if typeof(first) == "table" then return first elseif typeof(second) == "table" then return second, first end
    return { Text = first, [key] = second }, idx
end

function Container:AddLabel(...)
    local info, idx = described("DoesWrap", ...)
    local Label = self:Control({ Type = "Label", Text = info.Text or "", DoesWrap = info.DoesWrap == true }, idx, info, Library.Labels)
    local order, size = self:NextOrder(), info.Size or 13
    local textInst
    self:Mount(function()
        if info.DoesWrap then
            textInst = Themed(Text(nil, {
                Name = "Label",
                Text = Label.Text,
                FontFace = FONT_MEDIUM,
                TextSize = size,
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
            local row = AccessoryRow(self, order, size)
            textInst, Label._strip = row.Label, row.Strip
            textInst.Text = Label.Text
            Label.Instance = row.Row
        end
        if not Label.Visible then Label.Instance.Visible = false end
        Label.Instance.Parent = self.Frame
        Label.Holder, Label.TextLabel = Label.Instance, textInst
    end, Label)

    function Label:SetText(text)
        Label.Text = text
        if textInst then textInst.Text = text end
    end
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
    local host = self.Host
    local Stats = self:Control({ Type = "Stats", Text = info.Text, Values = {} }, idx, nil, idx and Library.Labels)
    local rows, added, lines = {}, 0, {}
    local order, queued, wide = self:NextOrder(), false, 0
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
        put(frame, "Visible", Stats.Visible and y > 0)
    end

    local function redraw()
        if queued or not frame then return end
        queued = true
        host:Shown(draw)
    end

    self:Mount(function()
        frame = New("Frame", { Name = "Stats", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), LayoutOrder = order }, self.Frame)
        Stats.Instance, Stats.Holder = frame, frame
        host:Track(frame, function(width)
            wide = width
            return draw
        end)
        Shape.Bind(frame, redraw) -- another text size needs other widths
    end, Stats)

    -- Sets one row, and adds it the first time. A number gets a bar and the suffix; a text is shown as it is.
    -- `shown` is what to write in place of the number, and no amount takes the row away.
    function Stats:Set(name, amount, shown)
        name = tostring(name)
        local at
        for i, row in ipairs(rows) do if row.Name == name then at = i end end
        Stats.Values[name] = amount
        if amount == nil then
            if at then table.remove(rows, at) end
            return redraw()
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
        redraw()
    end
    function Stats:Remove(name) Stats:Set(name) end
    function Stats:Clear()
        rows = {}
        table.clear(Stats.Values)
        redraw()
    end
    function Stats:SetText(text)
        Stats.Text = text
        redraw()
    end
    function Stats:SetVisible(value)
        Stats.Visible = value
        redraw()
    end

    return Stats
end

-------------------------------------------------------------------------------------------------------
-- Divider: two hairlines drawing in toward a small glass diamond, or toward a few words.
-------------------------------------------------------------------------------------------------------
function Looks.Divider(parent, text, props)
    local row, gap = New("Frame", {
        Name = "Divider",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, text and 16 or 10),
    }), 9
    for property, value in pairs(props) do row[property] = value end
    row.Parent = parent
    if text then
        gap = textWidth(text, 12, Enum.Font.GothamMedium) / 2 + 9
        Themed(Text(row, { Text = text, FontFace = FONT_MEDIUM, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 3 }), { TextColor3 = "TextMuted" })
    end
    for side = 0, 1 do
        local line = Themed(New("Frame", {
            AnchorPoint = Vector2.new(side, 0.5),
            Position = UDim2.new(side, 0, 0.5, 0),
            Size = UDim2.new(0.5, -gap, 0, 1),
            BackgroundTransparency = 0.55,
        }, row), { BackgroundColor3 = "Rim" })
        New("UIGradient", {
            Rotation = side == 0 and 0 or 180,
            Transparency = Ramp(0, 1, 1, 0.3),
        }, line)
    end
    if text then return row end
    local dot = Themed(New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(4, 4),
        BackgroundTransparency = 0.15,
    }, row), { BackgroundColor3 = "Accent" })
    Corner(dot, 1)
    return row
end

function Container:AddDivider(first)
    local info = typeof(first) == "table" and first or { Text = first }
    local top, bottom, order = info.MarginTop or info.Margin or 0, info.MarginBottom or info.Margin or 0, self:NextOrder()
    local Divider = self:Control({ Type = "Divider", Text = info.Text, MarginTop = top, MarginBottom = bottom }, nil, info)
    self:Mount(function()
        local parent = self.Frame
        if top + bottom > 0 then
            parent = New("Frame", { Name = "Margins", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, (info.Text and 16 or 10) + top + bottom), LayoutOrder = order }, parent)
        end
        local row = Looks.Divider(parent, info.Text, { LayoutOrder = order, Position = top > 0 and UDim2.fromOffset(0, top) or nil })
        Divider.Holder = parent == self.Frame and row or parent
        if not Divider.Visible then Divider.Holder.Visible = false end
    end, Divider)
    return Divider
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
function ButtonLook.Rim(button) return button.Disabled and 0.9 or button.Risky and 0.4 or 0.6 end
function ButtonLook.Light(button) return button.Risky and Glass.Danger or Glass.Accent end
function ButtonLook.Text(button) return button.Risky and Looks.RiskyText() or Glass.TextPrimary end

function Container:AddButton(...)
    local W, order = self.W, self:NextOrder()
    local strip
    local buttons = {}
    -- Width is shared between the buttons that are actually showing, so hiding one lets the rest
    -- expand to fill the strip instead of leaving a gap.
    local function relayout()
        local count = 0
        for _, button in ipairs(buttons) do
            if button.Visible then count += 1 end
        end
        for _, button in ipairs(buttons) do
            local holder = button.Visible and rawget(button, "Holder")
            if holder then holder.Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0) end
        end
        strip.Visible = count > 0
    end

    local function makeButton(buttonInfo, idx)
        local Button = self:Control({
            Type = buttons[1] and "SubButton" or "Button",
            Text = buttonInfo.Text or "Button",
            Func = buttonInfo.Func or buttonInfo.Callback,
            Risky = buttonInfo.Risky == true,
            DoubleClick = buttonInfo.DoubleClick == true,
            Icon = if buttonInfo.Icon ~= nil then buttonInfo.Icon else buttonInfo.IconName,
        }, idx, buttonInfo, Library.Buttons)
        local place = #buttons + 1
        local label, rim, armedToken, icon
        local own = Button.Icon ~= nil -- a script said which icon, or false for none; else one that fits the words

        -- The icon and the words stand side by side in the middle of what is free.
        local width, fitted
        function Button:_fit()
            if not (icon and width) then return Controls._fit(Button) end
            local free = width - 6 - Button._taken
            local need = textWidth(label.Text, 13, Enum.Font.GothamBold) + 2
            local whole = need <= free - 22
            local shown = own or whole -- one that nobody asked for never costs the words their room
            if icon.Visible ~= shown then icon.Visible = shown end
            if not shown then
                label.Position, fitted = UDim2.fromOffset(6, 0), nil
                return Controls._fit(Button)
            end
            -- Counted from the middle, so that a button that gets wider has nothing to do while all of it fits.
            local wide = whole and need or math.max(0, free - 22)
            local x = math.floor(-(Button._taken + 16 + wide) / 2 + 0.5)
            if fitted == x * 10000 + wide then return end
            fitted = x * 10000 + wide
            icon.Position = UDim2.new(0.5, x + 8, 0.5, 0)
            label.Position, label.Size = UDim2.new(0.5, x + 22, 0, 0), UDim2.new(0, wide, 1, 0)
        end
        local function paintIcon()
            if icon then icon:Destroy() end
            icon = Symbol(Button.Holder, Button.Icon, not own and Button.Text or nil, 15, 4)
            if icon then
                icon.Position = UDim2.new(0, 18, 0.5, 0)
                if not width then
                    width = false
                    self.Host:Track(Button.Holder, function(now)
                        width = now
                        return Button._fit
                    end)
                    Shape.Bind(label, Button._fit)
                end
                Themed(icon, { ImageColor3 = function() return ButtonLook.Text(Button) end, ImageTransparency = function() return Button.Disabled and 0.55 or 0 end })
            end
            label.Position, fitted = UDim2.fromOffset(icon and 30 or 6, 0), nil
            Button:_fit()
        end

        local function build()
            if not strip then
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
            end
            local holder = Themed(New("TextButton", {
                Name = "Button",
                LayoutOrder = place,
                ClipsDescendants = true,
                Visible = Button.Visible,
            }), {
                BackgroundColor3 = function() return ButtonLook.Color(Button) end,
                BackgroundTransparency = function() return ButtonLook.Clear(Button) end,
            })
            Shape.Corner(holder, 9, "ButtonCorner", 9)
            Themed(New("UIGradient", {
                Transparency = Ramp(0, 0, 1, 0.2),
            }, holder), paintBinding("Buttons", 90))
            rim = Looks.LitLine(Themed(Shape.Border(holder), { Color = Button.Risky and "Danger" or "Rim" }))

            label = Themed(Text(holder, {
                Text = Button.Text,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Center,
                Size = UDim2.new(1, -12, 1, 0),
                Position = UDim2.fromOffset(6, 0),
                ZIndex = 4,
            }), { TextColor3 = function() return ButtonLook.Text(Button) end })
            local function paint()
                label.TextTransparency = Button.Disabled and 0.55 or 0
                if icon then icon.ImageTransparency = label.TextTransparency end
                rim.Transparency = ButtonLook.Rim(Button)
                Tween(holder, Motion.Now, { BackgroundColor3 = ButtonLook.Color(Button), BackgroundTransparency = ButtonLook.Clear(Button) }) -- over what its own press has started
            end
            paint()
            Button._paint = paint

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
                if icon then Tween(icon, Motion.Hover, { ImageColor3 = on and onAccent() or ButtonLook.Text(Button) }) end
                if grain then grain.ImageColor3 = on and onAccent() or ButtonLook.Light(Button) end
            end

            -- Only a pressed button needs a scale, and only a waiting DoubleClick one a fuse: the strip that
            -- burns down until its second press.
            local fuse, give
            local function press(depth)
                if not give then
                    if depth == 0 then return end
                    local scale = New("UIScale", {}, holder)
                    give = Spring(Feel.Quick, 0.6, 0, function(value) scale.Scale = 1 - value * 0.045 end, 0.004)
                end
                give:Set(depth)
                if depth == 1 then give.velocity += 20 end -- the quickest click still shows
            end

            local function disarm()
                armedToken = nil
                label.Text = Button.Text
                Button:_fit()
                Tween(label, Motion.Hover, { TextColor3 = ButtonLook.Text(Button) })
                Tween(fuse, Motion.Exit, { Size = UDim2.new(0, 0, 0, 2) })
            end

            holder.MouseEnter:Connect(function()
                if not Button.Disabled then
                    pointedAt = true
                    Tween(holder, Motion.Hover, { BackgroundTransparency = ButtonLook.Clear(Button) - 0.1 })
                    Tween(rim, Motion.Hover, { Transparency = 0.15, Color = ButtonLook.Light(Button) })
                    light(true)
                    playSound("Hover")
                end
                Button:_tip(holder)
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
                    Button:_fit()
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
            Button.Holder, Button._field, Button._words, Button._inset, Button._taken = holder, holder, label, 4, 6
            if Button.Icon ~= false then paintIcon() end
            holder.Parent = strip
            relayout()
        end

        function Button:SetText(text)
            Button.Text = text
            if label and not armedToken then
                label.Text = text
                if own then Button:_fit() else paintIcon() end
            end
        end
        function Button:SetIcon(name)
            Button.Icon, own = name, true
            if label then paintIcon() end
        end
        function Button:SetVisible(visible)
            -- Buttons share one horizontal strip, so hiding a sub-button must not take its siblings
            -- with it; the strip itself only disappears once every button in it is hidden.
            Controls.SetVisible(Button, visible)
            if label then relayout() end
        end
        function Button:AddButton(...)
            Button.SubButton = makeButton(described("Func", ...))
            return Button.SubButton
        end
        function Button._gone() -- the first one takes the others along
            drop(buttons, Button)
            if Button.Type == "Button" then for _, other in ipairs(table.clone(buttons)) do other:Destroy() end end
            if strip and buttons[1] then relayout() elseif strip then strip:Destroy() end
        end

        table.insert(buttons, Button)
        self:Mount(build, Button)
        return Button
    end

    return makeButton(described("Func", ...))
end
end
