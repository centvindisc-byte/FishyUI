-------------------------------------------------------------------------------------------------------
-- Notifications: glass toasts with an icon that glide in from the notify side, count their time down in
-- pixels, then fold away. At most four show at once and the rest wait their turn.
-- A click or a swipe puts one away, and the pointer resting on one holds it open. A script can change what one says,
-- and one with `Steps` shows how far something is instead of the time. Toasts are short-lived, so they take the current
-- palette at creation instead of joining the theme registry.
-------------------------------------------------------------------------------------------------------
local notifyStack, notifyGui, toastsShown, toastsWaiting
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local NOTIFY_WIDTH = TIMER_CELLS * TIMER_CELL + 26
local NOTIFY_MAX = 4
local NOTIFY_LEAST = 1.2 -- seconds a toast keeps the screen even while others wait
local NOTIFY_KINDS = { -- what `Type` picks: an icon and the color of icon and timer
    success = { "check", "Accent", "Success" },
    warning = { "triangle-alert", "Warning", "Warning" },
    error = { "circle-x", "Danger", "Error" },
    info = { "info", "Accent" },
}

toastsShown, toastsWaiting = {}, {}

local function getNotifyStack()
    if notifyStack and notifyStack.Parent then return notifyStack end
    local gui = Library.ScreenGui
    if not gui then
        -- Kept in a file-local so Unload can destroy it. Notifying before CreateWindow (or after an
        -- unload) used to mint a fresh ScreenGui that nothing held a reference to, leaking one per call.
        if notifyGui and notifyGui.Parent then
            gui = notifyGui
        else
            gui = New("ScreenGui", { Name = "FishyUINotifications", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1001 }, nil)
            mountGui(gui)
            notifyGui = gui
        end
    end
    notifyStack = New("Frame", { Name = "Notifications", BackgroundTransparency = 1, ZIndex = 300 }, gui)
    New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, notifyStack)
    New("UIScale", {}, notifyStack)
    return notifyStack
end

-- Where the stack stands. The bottom corner leaves the window's own buttons free. On a phone that corner
-- holds Roblox's jump button and the sides its other ones, so there it stands at the top, in the middle.
-- Looked at for every toast, as the pill may have come to lie there. Sideways an open menu fills a phone, so
-- there a slimmer toast lies in the menu's header, one at a time, and leaves the cards free.
local function inHeader()
    local W = Library.IsMobile and Library.Window and Library.Window._W
    if not (W and W.Shape == "side" and W.Holder.Visible and not W.Customizing) then return nil end
    -- Dragged away, its header may not be on the screen.
    local right, low = W.Holder.AbsolutePosition.X + W.Holder.AbsoluteSize.X, W.Holder.AbsolutePosition.Y - Library.ScreenGui.AbsolutePosition.Y
    return right > NOTIFY_WIDTH * Looks.ScaleFor(NOTIFY_WIDTH + 32, 200) + 120 and right < Library.ScreenGui.AbsolutePosition.X + screenArea().X + 40 and low < screenArea().Y / 2 and W or nil
end

-- Upright two fit above an open menu, sideways one in its header or two beside the editor.
local function roomFor()
    local W = Library.IsMobile and Library.Window and Library.Window._W
    if not (W and W.Holder.Visible) then return NOTIFY_MAX end
    return W.Shape == "side" and not W.Customizing and 1 or 2
end

local function placeStack(stack)
    local scale = Looks.ScaleFor(NOTIFY_WIDTH + 32, 200)
    stack.UIScale.Scale = scale
    local menu = inHeader()
    if menu then
        local corner = menu.Holder.AbsolutePosition - Library.ScreenGui.AbsolutePosition
        stack.AnchorPoint, stack.Size = Vector2.new(1, 0), UDim2.new(0, NOTIFY_WIDTH, 1 / scale, -8)
        stack.Position = UDim2.fromOffset(corner.X + menu.Holder.AbsoluteSize.X - L.HeaderReserve * menu.Scale.Scale - 4, corner.Y + 5 * scale)
        stack.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
        return 0.5, true
    end
    local corner = tostring(Library.NotifySide):lower()
    local side = if Library.IsMobile then 0.5 elseif corner:find("left") then 0 else 1
    local low = not Library.IsMobile and not corner:find("top")
    local W = Library.Window and Library.Window._W
    local margin = scale * if low and W and W.PillBeside(side == 0 and SIDE_LEFT or SIDE_RIGHT, 330) then 60 else 16
    stack.AnchorPoint = Vector2.new(side, low and 1 or 0)
    stack.Size = UDim2.new(0, NOTIFY_WIDTH, 1 / scale, low and -32 or -(GuiService:GetGuiInset().Y / scale + 20))
    stack.Position = UDim2.new(side, margin * (1 - 2 * side), low and 1 or 0, low and -16 * scale or GuiService:GetGuiInset().Y + 4 * scale)
    stack.UIListLayout.VerticalAlignment = low and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
    return side
end

-- Hurries the oldest toast along. One given more than a minute is meant to stay, so it goes last.
local function makeRoom()
    local pick
    for _, toast in ipairs(toastsShown) do
        if not toast._steps then
            pick = pick or toast
            if toast._lifetime <= 60 then pick = toast break end
        end
    end
    if pick and pick._hurry then pick._hurry() end
end

-- Shows what waits, as far as there is room. Those that count steps may stay for long, so they never keep all of it.
local function fill()
    while toastsWaiting[1] do
        local taken = 0
        for _, toast in ipairs(toastsShown) do if not toast._steps then taken += 1 end end
        if taken > 0 and #toastsShown >= roomFor() then return makeRoom() end
        table.remove(toastsWaiting, 1)()
    end
end

local notifyOrder = 0
local function showToast(info, lifetime) -- `info` is the object the script has, too
    local notification = info
    local stack = getNotifyStack()
    local side, slim = placeStack(stack)
    -- Off to its side, or up and out of the top where it stands in the middle.
    local away = side == 0.5 and UDim2.fromOffset(0, -160) or UDim2.fromOffset((side * 2 - 1) * (NOTIFY_WIDTH + 40), 0)
    local kind = NOTIFY_KINDS[tostring(info.Type):lower()]
    local color = if kind and kind[2] ~= "Accent" then Glass[kind[2]] else solidAccent()
    if info.IconColor then color = Library.Scheme[info.IconColor] or info.IconColor end
    notifyOrder += 1

    local slot = New("Frame", {
        Name = "Toast",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = notifyOrder,
    }, stack)
    local toast = New("TextButton", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = away,
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = 2,
    }, slot)
    Corner(toast, 14)
    New("UIGradient", { Rotation = 90, Color = solidGlass() }, toast)
    Looks.LitLine(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Glass.Rim, Transparency = solidRim() }, toast))
    GlassEdge(toast, 14, 3)

    -- The icon: the one asked for, else the one for its type, else one that fits its words.
    local icon = Symbol(toast, info.BigIcon or info.Icon, nil, 19, 5) or Symbol(toast, kind and kind[1], not kind and tostring((info.Title or "") ~= "" and info.Title or info.Description) or nil, 19, 5)
        or Symbol(toast, "bell", nil, 19, 5)
    if icon then
        local plate = New("Frame", {
            Name = "Plate", Position = UDim2.fromOffset(13, slim and 6 or 13), Size = UDim2.fromOffset(slim and 28 or 36, slim and 28 or 36), BackgroundColor3 = color, BackgroundTransparency = 0.82,
            ZIndex = 4,
        }, toast)
        Corner(plate, slim and 8 or 10)
        icon.Position, icon.ImageColor3, icon.Parent = UDim2.fromScale(0.5, 0.5), color, plate
    end

    local body = New("Frame", {
        Name = "Body",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, slim and 44 or 67), -- at least; a few words stand level with the icon
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = 3,
    }, toast)
    Pad(body, if not icon then 13 elseif slim then 50 else 59, slim and 6 or 15, 13, slim and 10 or 20)
    New("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, body)

    local title, text
    local function say()
        local hasTitle, hasText = (info.Title or "") ~= "", (info.Description or "") ~= ""
        if hasTitle then
            title = title or Text(body, { TextSize = slim and 13 or 14, Size = UDim2.new(1, 0, 0, slim and 15 or 18), TextColor3 = info.TitleColor or Glass.TextPrimary, LayoutOrder = 1, ZIndex = 3 })
            title.Text = tostring(info.Title)
        end
        if hasText then
            text = text or Text(body, {
                FontFace = FONT_MEDIUM,
                TextSize = slim and 12 or 13,
                RichText = true,
                TextColor3 = info.DescriptionColor or Glass.TextSecondary,
                TextWrapped = true,
                TextTruncate = Enum.TextTruncate.None,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 2,
                ZIndex = 3,
            })
            text.Text = tostring(info.Description)
        end
        if title then title.Visible = hasTitle end
        if text then text.Visible = hasText end
    end
    say()
    local fuse, light = PixelTimer(toast, color, 4)
    fuse.AnchorPoint, fuse.Position = Vector2.new(0, 1), UDim2.new(0, 13, 1, slim and -4 or -9)

    local closed = false
    local born, held = os.clock(), false
    local left, pace, tick = TIMER_CELLS, math.clamp(lifetime / TIMER_CELLS, 0, 86400), nil -- pixels still lit, seconds each lasts
    local steps, glide = tonumber(info.Steps), nil
    local stays = steps or lifetime == math.huge
    -- One that stays for good takes no other's place.
    if lifetime < math.huge then table.insert(toastsShown, notification) elseif not steps then fuse.Visible = false end
    notification._lifetime, notification._steps = lifetime, steps
    local function open()
        if not closed and stack.Parent then Tween(slot, Motion.Move, { Size = UDim2.new(1, 0, 0, toast.AbsoluteSize.Y / stack.UIScale.Scale) }) end
    end
    notification._changed = function()
        if closed then return end
        say()
        task.defer(open)
        if steps then
            local part = if steps > 0 then math.clamp((tonumber(info.Step) or 0) / steps, 0, 1) else 1
            light(math.floor(TIMER_CELLS * part + 0.5))
            if part == 1 and lifetime < math.huge and not notification._done then
                notification._done = true
                tick = task.delay(math.min(lifetime, 4), function() notification:Destroy("timer") end)
            end
        end
    end
    function notification._close()
        closed = true
        local place = table.find(toastsShown, notification)
        if place then table.remove(toastsShown, place) end
        if tick then pcall(task.cancel, tick) end
        if glide then glide = glide:Stop() end
        Tween(toast, Motion.Leave, { Position = away })
        task.delay(Motion.Exit.Time, function()
            Tween(slot, Motion.Move, { Size = UDim2.new(1, 0, 0, 0) })
            task.delay(Motion.Move.Time, function() slot:Destroy() end)
            fill()
        end)
    end

    task.defer(function()
        if closed or not toast.Parent then return end
        playSound(kind and kind[3] or "Notify")
        open()
        -- It comes in small and fast, grows on the way and settles, like a drop that lands.
        local grown = New("UIScale", { Scale = 0.8 }, toast)
        glide = Spring(Feel.Move * 0.6, Feel.Drop, 1, function(off)
            toast.Position = UDim2.fromOffset(math.floor(away.X.Offset * off + 0.5), math.floor(away.Y.Offset * off + 0.5))
            grown.Scale = 1 - 0.2 * off
        end, 0.002)
        glide:Set(0)
        Looks.Swing(toast.GlassEdge)(120)
        -- The pixels are the clock: one goes out at a time, and none while the pointer rests on the toast.
        local function burn()
            if stays or Library.Unloaded then return end -- until the last step, or until a script or the player takes it away
            tick = task.delay(pace, function()
                left -= 1
                light(math.max(0, left))
                if left <= 0 then
                    tick = nil
                    notification:Destroy("timer")
                else
                    burn()
                end
            end)
        end
        if steps then notification._changed() elseif not held then burn() end
        toast.MouseEnter:Connect(function()
            held = true
            if tick and not steps then pcall(task.cancel, tick) end
        end)
        toast.MouseLeave:Connect(function()
            if held and not closed then burn() end
            held = false
        end)
        -- Asked to make room: let the rest of its time run quickly, unless it's being read.
        notification._hurry = function()
            if closed or held or stays then return end
            if tick then pcall(task.cancel, tick) end
            pace = math.min(pace, math.max(0.05, NOTIFY_LEAST - (os.clock() - born)) / left)
            burn()
        end
        if #toastsWaiting > 0 then makeRoom() end
    end)
    -- Under a finger it follows the way it came from, and leans only a little the other way.
    toast.InputBegan:Connect(function(input)
        if not isPointer(input) or closed then return end
        local start, way = input.Position, Vector2.new(math.sign(away.X.Offset), math.sign(away.Y.Offset))
        local far, moved = 0, false
        follow(input, function(position)
            if closed then return end
            local delta = (position - start) / stack.UIScale.Scale
            moved = moved or Vector2.new(delta.X, delta.Y).Magnitude > L.TapSlop
            if not moved then return end
            far = delta.X * way.X + delta.Y * way.Y
            if far < 0 then far = far / (1 - far / 24) end
            if glide then
                glide = glide:Stop()
                toast.UIScale.Scale = 1
            end
            toast.Position = UDim2.fromOffset(math.floor(far * way.X + 0.5), math.floor(far * way.Y + 0.5))
        end, function(speed, cancelled)
            if closed or cancelled and not moved then return end
            if not moved or not cancelled and (far > 90 or far > 8 and speed:Dot(way) > 500) then return notification:Destroy("user") end
            Tween(toast, Motion.Move, { Position = UDim2.new() })
        end)
    end)
end

-- (info), or (text, seconds, sound id, volume)
function Library:Notify(info, duration, sound, volume)
    if typeof(info) ~= "table" then
        info = { Title = "", Description = tostring(info), Time = duration, SoundId = sound, Volume = volume }
    end
    local notification = table.clone(info)
    info = notification
    -- An instance as the time: until it is destroyed.
    local marker, gone = typeof(info.Time) == "Instance" and info.Time, nil
    local lifetime = if marker or info.Persist then math.huge else tonumber(info.Time or duration) or 4
    self:Log(info.Title ~= nil and info.Title ~= "" and info.Title or info.Description)
    notification.Destroyed = false
    local function change(key, value)
        if key then info[key] = value end
        if notification._changed then notification._changed() end
    end
    function notification:ChangeTitle(text) change("Title", text) end
    function notification:ChangeDescription(text) change("Description", text) end
    function notification:ChangeStep(step) change("Step", step) end
    function notification:Resize() change() end
    local function show() showToast(info, lifetime) end
    -- `reason`: "user", "timer" or a script's own
    function notification:Destroy(reason)
        if notification.Destroyed then return end
        notification.Destroyed = true
        if gone then
            gone:Disconnect()
            drop(Library.Signals, gone)
        end
        if notification._close then notification._close() else drop(toastsWaiting, show) end
        task.spawn(Library.SafeCallback, Library, info.Callback, reason or "script", notification)
    end
    if marker then gone = self:GiveSignal(marker.Destroying:Connect(function() notification:Destroy("timer") end)) end
    if info.SoundId and self.SoundEnabled then -- it plays as it goes, so nothing of it stays
        New("Sound", { SoundId = resolveIcon(info.SoundId), Volume = tonumber(info.Volume) or 3, PlayOnRemove = true }, SoundService):Destroy()
    end
    table.insert(toastsWaiting, show)
    fill()
    return notification
end

function Library:SetNotifySide(side)
    self.NotifySide = side
    if notifyStack and notifyStack.Parent then placeStack(notifyStack) end
end
end
