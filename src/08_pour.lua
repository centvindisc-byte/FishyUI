-------------------------------------------------------------------------------------------------------
-- Pour: how a list or a popup comes and goes. It runs out of what was tapped like a drop, widens as it
-- fills, lets go of the thing it hung from, and runs back into it when it closes.
--
-- One solid body on four springs, the way the pill moves, and two joins that hold it while it is narrower
-- than what it hangs from. Nothing runs once it is still, and all of it is gone when it has closed.
-------------------------------------------------------------------------------------------------------
do
local NECK_MIN, NECK_MAX, JOIN = 12, 124, 15

-- `panel` has its material, its content and, from W:PlacePopup, its place. What it holds follows its width,
-- unless `stiff` says that it can't. Returns what to open with W:OpenPopup and what to call when it closes.
function Motion.Pour(W, panel, anchor, width, height, stiff)
    local corner = panel:FindFirstChildOfClass("UICorner")
    local radius = corner.CornerRadius.Offset
    local up = panel.AnchorPoint.Y == 1
    local x, y = panel.Position.X.Offset, panel.Position.Y.Offset - (up and height or 0)
    local rest = { x, y, x + width, y + height }

    -- The line it hangs from. Where there was no room above or below, it grows out of the thing's middle.
    local a0 = W:ToLocal(anchor.AbsolutePosition)
    local a1 = a0 + anchor.AbsoluteSize / W.Scale.Scale
    local hangs = if up then rest[4] <= a0.Y + 1 else rest[2] >= a1.Y - 1
    local from = if not hangs then (a0.Y + a1.Y) / 2 elseif up then a0.Y else a1.Y
    local way = up and -1 or 1

    -- It starts where the finger was, clear of the thing's round ends.
    local wide = a1.X - a0.X
    local small = wide < 60 -- out of a small thing it swells to all sides at once
    local neck = math.clamp(wide / 2, math.min(wide, NECK_MIN), NECK_MAX)
    local middle = W:ToLocal(UserInputService:GetMouseLocation()).X
    if middle < a0.X or middle > a1.X then middle = (a0.X + a1.X) / 2 end
    local margin = neck / 2 + math.min(JOIN * 0.8, (wide - neck) / 2)
    middle = math.clamp(middle, a0.X + margin, math.max(a0.X + margin, a1.X - margin))

    local shell = New("Frame", { Name = "Pour", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
    -- Nothing of it shows past the line it hangs from.
    local cut = New("Frame", {
        Name = "Cut", BackgroundTransparency = 1, ClipsDescendants = hangs, ZIndex = 2,
        Position = hangs and UDim2.fromOffset(-4000, up and from - 4000 or from) or nil, Size = UDim2.fromOffset(9000, 4000),
    }, shell)
    local ox, oy = hangs and 4000 or 0, if not hangs then 0 elseif up then 4000 - from else -from
    local inner = New("Frame", { Name = "Inner", BackgroundTransparency = 1, Size = UDim2.fromOffset(width, height), ZIndex = 2 })
    for _, child in ipairs(panel:GetChildren()) do
        if child:IsA("GuiObject") and child.Name ~= "GlassEdge" then child.Parent = inner end
    end
    inner.Parent = panel
    -- W:OpenPopup keeps clicks inside a popup by itself, but the shell is as big as the window, and a click beside
    -- the panel has to close it.
    New("TextButton", { Name = "Catcher", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 0 }, panel)
    New("Folder", { Name = "PopupCatcher" }, shell)
    panel.AnchorPoint, panel.ZIndex, panel.ClipsDescendants = Vector2.zero, 2, true
    panel.Parent = cut
    local shadow = GlassShadow(cut, 20, "ShadowTransparency", 0)
    shadow.AnchorPoint = Vector2.zero
    local joins = hangs and { EdgeJoin(cut, 3), EdgeJoin(cut, 3) } or {}

    local put = PropertyCache()
    local lead, tail = up and 2 or 4, up and 4 or 2 -- the end that runs ahead, and the one that lets go last
    local far, tall = math.max(1, math.abs(rest[lead] - from)), height -- how far the first runs until it is open, and the height it has now
    local at = { middle - neck / 2, from, middle + neck / 2, from }
    local speed, goal = { 0, 0, 0, 0 }, { at[1], from, at[3], from }
    local open, gone = true, false
    local pour = { Shell = shell }

    function pour:Step(dt)
        local run = math.abs(at[lead] - from) / far
        goal[lead], goal[tail] = open and rest[lead] or from, open and run > 0.86 and rest[tail] or from
        -- It widens as it fills, and narrows as it empties.
        local fill = math.clamp(if not open then run * 1.1 - 0.25 elseif small then run * 1.1 else run * 1.25 - 0.12, 0, 1)
        if open then fill = small and fill ^ 0.6 or fill * fill * (3 - 2 * fill) end
        goal[1] = middle - neck / 2 + (rest[1] - middle + neck / 2) * fill
        goal[3] = middle + neck / 2 + (rest[3] - middle - neck / 2) * fill
        local moving = false
        for i = 1, 4 do
            local off = goal[i] - at[i]
            if math.abs(off) > 0.12 or math.abs(speed[i]) > 3 then
                at[i], speed[i] = Animator.Solve(at[i], speed[i], goal[i], open and i % 2 == 0 and Feel.Move or Feel.Quick, open and Feel.Drop or 1, dt)
                moving = true
            else
                at[i], speed[i] = goal[i], 0
            end
        end
        return moving and (open or math.abs(at[lead] - from) > 3)
    end

    function pour:Render()
        local x0, y0 = math.floor(at[1] + 0.5), math.floor(at[2] + 0.5)
        local x1, y1 = math.max(x0 + 2, math.floor(at[3] + 0.5)), math.max(y0 + 1, math.floor(at[4] + 0.5))
        local w, h = x1 - x0, y1 - y0
        local gap = math.abs((up and y1 or y0) - from)
        local bulb = open and math.min(28, w * 0.34) * math.clamp(1.3 - 2 * h / height, 0, 1) or 0
        local r = math.floor(math.min(math.max(radius, bulb), w / 2, math.max(h, 4)) + 0.5)
        -- Still held, it runs on past the line by as much as its corners need; letting go, they come out from under it.
        local over = hangs and math.floor(r * math.clamp(1 - gap / 6, 0, 1) + 0.5) or 0
        local top = up and y0 or y0 - over
        put(panel, "Position", UDim2.fromOffset(x0 + ox, top + oy))
        put(panel, "Size", UDim2.fromOffset(w, h + over))
        put(corner, "CornerRadius", UDim.new(0, r))
        local late = math.floor(math.clamp(1 - math.abs(at[lead] - from) / far, 0, 1) * 18 + 0.5)
        put(inner, "Position", UDim2.fromOffset(0, rest[2] - top - way * late))
        put(inner, "Size", UDim2.fromOffset(stiff and width or w, tall))
        put(inner, "Visible", h > 26)
        put(shadow, "Position", UDim2.fromOffset(x0 - 20 + ox, top - 20 + oy))
        put(shadow, "Size", UDim2.fromOffset(w + 40, h + over + 40))
        for i, join in ipairs(joins) do
            local room = if i == 2 then a1.X - x1 else x0 - a0.X
            local n = math.floor(math.clamp(math.min(room, h * 0.5, JOIN * (1 - gap / 4)), 0, JOIN) + 0.5)
            join.Place(put, up and SIDE_BOTTOM or SIDE_TOP, (i == 2) ~= up, n, x0 + ox, y0 + oy, x1 + ox, y1 + oy, up and 4000 or h + over)
        end
        if not open and not gone and math.abs(at[lead] - from) <= 3 then
            gone = true
            task.defer(function()
                if pour.Gone then pour.Gone() end
                shell:Destroy()
                -- What took it back gives a little.
                if Library.Unloaded or not anchor.Parent or anchor:FindFirstChildOfClass("UIScale") then return end
                local bump = New("UIScale", { Scale = 1.025 }, anchor)
                Tween(bump, Motion.Move, { Scale = 1 })
                task.delay(Motion.Move.Time, function() bump:Destroy() end)
            end)
        end
    end

    -- Another height while it is open, and another place with `top`. Without one it grows from where it hangs, and keeps to the window.
    function pour.Fit(value, top)
        if not top then value = math.min(value, up and rest[4] - 8 or W.Holder.Size.Y.Offset - rest[2] - 8) end
        if value == tall and (not top or top == rest[2]) then return end
        tall = value
        if up and not top then rest[2] = rest[4] - tall else rest[4] = (top or rest[2]) + tall end
        if top then rest[2] = top end
        far = math.clamp(math.abs(rest[lead] - from), 1, far) -- shorter or longer, it stays open
        Animator.Wake(pour)
    end
    function pour.Close()
        open, panel.Interactable = false, false
        Animator.Wake(pour)
    end
    pour:Render()
    Animator.Wake(pour)
    Looks.Swing(panel.GlassEdge)(110)
    return pour
end
end
