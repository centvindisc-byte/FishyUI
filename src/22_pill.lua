-------------------------------------------------------------------------------------------------------
-- Pill: what the window becomes while you play.
--
-- Minimising pours the window into a small pill that clings to the edge of the screen. It rests with the
-- open tab's icon, the signal and the ping, and tucks away to a sliver when left alone. Pointing at it only
-- slides it out. A click or a tap opens the menu; a right click, or holding it, opens the list of tabs, and a
-- held press can slide on to a tab and let go there. Dragged, it stays under the hand along the edge and
-- around the corners, and pulled far enough it comes off and floats.
--
-- Everything is one rounded frame that runs off the screen on the side it clings to, plus two joins: the
-- hollow curves where the glass meets the edge. Its four sides are four springs that carry only its shape:
-- where it is comes from the hand. A side that is pushed out moves faster than one that is pulled in, and
-- that alone gives the stretch. None of them runs past its place, and at rest nothing runs.
-------------------------------------------------------------------------------------------------------
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local PILL = {
    Tuck = { Length = 62, Depth = 9, Radius = 5, Join = 9 },
    Rest = { Length = 104, Depth = 40, Radius = 15, Join = 13 },
    ListWidth = 188, ListHead = 44, ListFoot = 42, ListRow = 34, ListRadius = 18, ListJoin = 16,
    FloatHeight = 42,
    Magnet = 72, -- let go this close to an edge, it clings to it
    Catch = 30, -- carried this close to an edge, it clings to it straight away
    Pull = 74, -- pulled this far from its edge, it comes off
    TuckAfter = 4,
}
local PILL_TOUCH = {
    Tuck = { Length = 66, Depth = 11, Radius = 6, Join = 10 },
    Rest = { Length = 110, Depth = 44, Radius = 16, Join = 14 },
    ListWidth = 196, ListHead = 46, ListFoot = 38, ListRow = 44, ListRadius = 18, ListJoin = 16,
    FloatHeight = 46,
    Magnet = 72, Catch = 34, Pull = 84, TuckAfter = 4,
}
local TOP, RIGHT, BOTTOM, LEFT = SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM, SIDE_LEFT
local PILL_SIDES = { "Top", "Right", "Bottom", "Left" }

local LookText = Text
local HOLD = 0.35 -- held this long without moving, it opens the tabs
local THROW = 0.15 -- how many seconds of its speed it glides on for
function Build.Pill(W)
    -- The pill's text keeps its size whatever the look says; only how wide the font runs matters here.
    local function Text(parent, props) return LookText(parent, props, true) end
    local Window, Holder, Scale, info = W.Window, W.Holder, W.Scale, W.Info
    local titleText = info.BubbleText or ((info.Title ~= "" and info.Title) or "Menu")
    local size = if Library.IsMobile then PILL_TOUCH else PILL

    local shownOnce = false
    local token = 0
    local pill -- built the first time the window is minimised

    local function build()
        local self = { mode = "Hidden", docked = true, s = 0, sGoal = 0, sSpeed = 0 }

        -- A layer of its own that covers the whole screen, notch included, so the pill meets the real edge.
        local Gui = New("ScreenGui", {
            Name = "FishyUIPill",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            ScreenInsets = Enum.ScreenInsets.None,
            ClipToDeviceSafeArea = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            DisplayOrder = W.ScreenGui.DisplayOrder + 1,
        }, nil)

        -- Everything here counts in the pill's own pixels, each `unit` of the screen's.
        local unit = 1
        local Scaler = New("UIScale", {}, New("Frame", { Name = "Scaled", BackgroundTransparency = 1 }, Gui))
        local Shape = New("Frame", { Name = "Bubble", BackgroundTransparency = 1, Visible = false }, Scaler.Parent)
        local Shadow = GlassShadow(Shape, 17, "ShadowTransparency", 1)
        local Body = New("Frame", {
            Name = "Body",
            BackgroundColor3 = Color3.new(1, 1, 1),
            Size = UDim2.fromScale(1, 1),
            ZIndex = 2,
        }, Shape)
        local put = PropertyCache()
        local BodyCorner = Corner(Body, size.Rest.Radius)

        -- Solid, so that body and joins read as one piece.
        Themed(New("UIGradient", { Rotation = 90 }, Body), { Color = solidGlass })
        local BodyEdge = GlassEdge(Body, size.Rest.Radius, 3)
        local BodyRim = Looks.LitLine(Themed(New("UIStroke", { Transparency = solidRim() }, Body), { Color = "Rim" }))

        local joins = {}
        for i = 1, 2 do
            joins[i] = EdgeJoin(Shape, 3)
            joins[i].size = 0
        end

        local Clip = New("Frame", { Name = "Clip", BackgroundTransparency = 1, ClipsDescendants = true, Size = UDim2.fromScale(1, 1), ZIndex = 4 }, Shape)
        -- The part of the body that is on the screen and clear of a notch.
        local Inner = New("Frame", { Name = "Inner", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, Clip)

        -----------------------------------------------------------------------------------------------
        -- What it says
        -----------------------------------------------------------------------------------------------
        -- Signal as pixels: one, two, three small squares.
        local function signal(parent)
            local holder = New("Frame", { Name = "Signal", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(11, 11), ZIndex = 5 }, parent)
            local bits = {}
            for column = 0, 2 do
                for row = 0, column do
                    bits[#bits + 1] = {
                        Column = column,
                        Frame = New("Frame", {
                            Position = UDim2.fromOffset(column * 4, 8 - row * 4),
                            Size = UDim2.fromOffset(3, 3),
                            ZIndex = 5,
                        }, holder),
                    }
                end
            end
            local strength
            local function paint(softly)
                for _, bit in ipairs(bits) do
                    local lit = bit.Column < (strength or 0)
                    local color, clear = if lit then Telemetry.StrengthColor(strength) else Glass.Glyph, lit and 0 or 0.65
                    if softly then
                        Tween(bit.Frame, Motion.Leave, { BackgroundColor3 = color, BackgroundTransparency = clear })
                    else
                        bit.Frame.BackgroundColor3, bit.Frame.BackgroundTransparency = color, clear
                    end
                end
            end
            return holder, function(now, repaint)
                if now == strength and not repaint then return end
                local softly = strength ~= nil and not repaint
                strength = now
                paint(softly)
            end
        end

        local Face = New("Frame", {
            Name = "Face", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 5,
        }, Inner)
        -- The open tab as it looks in the menu: its icon on a lit tile.
        local Tile = LitTile(Face, 5, 28, 28)
        local Icon = Themed(New("ImageLabel", {
            Name = "Icon", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(18, 18), ScaleType = Enum.ScaleType.Fit, ZIndex = 6,
        }, Tile), { ImageColor3 = onAccent })
        -- A tab with no icon shows its first letter.
        local Letter = Themed(Text(Tile, {
            Name = "Letter", TextSize = 14, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 6,
        }), { TextColor3 = onAccent })
        local Stats = New("Frame", { Name = "Stats", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 5 }, Face)
        local Signal, paintSignal = signal(Stats)
        local Ping = Themed(Text(Stats, {
            Name = "Ping", Text = "--", TextSize = 13, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(36, 16),
            TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, ZIndex = 5,
        }), { TextColor3 = "TextPrimary" })
        local Title = Themed(Text(Face, {
            Name = "Label", Text = titleText, TextSize = 14, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 45, 0.5, 0), Size = UDim2.new(1, -116, 0, 20), Visible = false, ZIndex = 5,
        }), { TextColor3 = "TextPrimary" })
        local titleWidth, floatWidth
        local function fitTitle()
            titleWidth = math.min(180, math.ceil(textWidth(titleText, 14, Enum.Font.GothamBold) / textScale() * 1.06) + 4)
            floatWidth = 45 + titleWidth + 14 + 11 + 8 + 34 + 8
        end
        fitTitle()
        local Sliver = New("Frame", { Name = "Sliver", BackgroundTransparency = 1, Position = UDim2.fromScale(0.5, 0.5), Visible = false, ZIndex = 5 }, Inner)
        -- What it says, the three dots and the tabs take turns: one shrinks away, then the next one grows.
        local faces = {}
        local function addFace(name, frame, small)
            faces[name] = { Frame = frame, Scale = New("UIScale", { Scale = small }, frame), Small = small, On = false, Token = 0 }
        end
        addFace("Full", Face, 0)
        addFace("Stats", Stats, 0)
        addFace("Tuck", Sliver, 0)
        local function showFace(name, on, wait, instant)
            local face = faces[name]
            if not face or on == face.On then return end
            face.On = on
            face.Token += 1
            local mine = face.Token
            if instant or not Shape.Visible then
                if face.Tween then face.Tween:Cancel() end
                face.Scale.Scale, face.Frame.Visible = on and 1 or face.Small, on
            elseif not on then
                face.Tween = Tween(face.Scale, Motion.Press, { Scale = face.Small })
                task.delay(Motion.Press.Time, function() if mine == face.Token then face.Frame.Visible = false end end)
            else
                task.delay(wait and Motion.Press.Time or 0, function()
                    if mine ~= face.Token then return end
                    face.Frame.Visible = true
                    face.Tween = Tween(face.Scale, Motion.Enter, { Scale = 1 })
                end)
            end
        end
        local slivers = {}
        for i = 1, 3 do
            slivers[i] = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(3, 3), ZIndex = 5 }, Sliver)
            Corner(slivers[i], 1)
        end

        local Hit = New("TextButton", { Name = "Hitbox", BackgroundTransparency = 1, ZIndex = 6 }, Shape)

        local List -- built the first time it opens
        local function refresh(repaint)
            local strength = Telemetry.Strength(Telemetry.Ping)
            local ping = Telemetry.Ping and tostring(math.floor(Telemetry.Ping + 0.5)) or "--"
            if self.mode == "Tuck" then
                if strength ~= self.sliverShown or repaint then
                    self.sliverShown = strength
                    for i, bit in ipairs(slivers) do
                        bit.BackgroundColor3 = if i <= math.max(1, strength) then Telemetry.StrengthColor(strength) else Glass.Glyph
                        bit.BackgroundTransparency = i <= math.max(1, strength) and 0 or 0.6
                    end
                end
                return
            end
            paintSignal(strength, repaint)
            if Ping.Text ~= ping then Ping.Text = ping end
            if List and self.mode == "List" then List.Refresh(strength, ping, repaint) end
        end
        Themed(Sliver, { BackgroundColor3 = function()
            task.defer(function() if not Library.Unloaded and Shape.Visible then refresh(true) end end)
            return solidAccent()
        end })

        -----------------------------------------------------------------------------------------------
        -- The edge as one line, clockwise from the top left corner
        -----------------------------------------------------------------------------------------------
        local screen, inset = Vector2.new(1, 1), { 0, 0, 0, 0 }
        local function measure()
            unit = Looks.ScaleFor(size.ListWidth + 24, 260)
            Scaler.Scale = unit
            screen = Gui.AbsoluteSize
            local safe, whole = W.ScreenGui.AbsolutePosition, Gui.AbsolutePosition
            local far = whole + screen - (safe + W.ScreenGui.AbsoluteSize)
            -- A phone's safe area keeps a little more distance than its notch needs; the pill uses that itself.
            inset = { safe.Y - whole.Y - 10, far.X - 10, far.Y - 10, safe.X - whole.X - 10 }
            for i, v in ipairs(inset) do inset[i] = math.max(0, v / unit) end
            screen /= unit
        end
        local function sideLength(side) return if side % 2 == 1 then screen.X else screen.Y end
        local function sideStart(side)
            if side == TOP then return 0 end
            if side == RIGHT then return screen.X end
            if side == BOTTOM then return screen.X + screen.Y end
            return screen.X * 2 + screen.Y
        end
        local function around() return (screen.X + screen.Y) * 2 end
        local function sideAt(s)
            s = s % around()
            for side = LEFT, RIGHT, -1 do
                if s >= sideStart(side) then return side, s - sideStart(side) end
            end
            return TOP, s
        end
        -- The nearest point of the edge to a point on the screen, and how far away it is.
        local function nearest(p)
            local x, y = math.clamp(p.X, 0, screen.X), math.clamp(p.Y, 0, screen.Y)
            local gaps = { y, screen.X - x, screen.Y - y, x }
            local side = TOP
            for i = 2, 4 do if gaps[i] < gaps[side] then side = i end end
            local along = ({ x, y, screen.X - x, screen.Y - y })[side]
            return sideStart(side) + along, gaps[side], side
        end
        -- The same place on the line, counted the short way around from where the pill is now.
        local function closest(s, from)
            local lap = around()
            return s + math.floor((from - s) / lap + 0.5) * lap
        end
        -- Where it may come to rest: clear of the corners, and on a phone clear of the stick and Jump.
        local function settleAt(s)
            local side, u = sideAt(s)
            local length = sideLength(side)
            local low = size.Rest.Length / 2 + size.Rest.Join + 12
            local from, to = low, length - low
            if Library.IsMobile then
                if side == RIGHT then to = math.min(to, length * 0.56) end
                if side == LEFT then from = math.max(from, length * 0.44) end
                if side == BOTTOM then from, to = math.max(from, length * 0.36), math.min(to, length * 0.64) end
            end
            if from > to then from, to = length / 2, length / 2 end
            return s + math.clamp(u, from, to) - u
        end

        local function rectOn(side, from, to, depth)
            if side == TOP then return from, 0, to, depth end
            if side == RIGHT then return screen.X - depth, from, screen.X, to end
            if side == BOTTOM then return screen.X - to, screen.Y - depth, screen.X - from, screen.Y end
            return 0, screen.Y - to, depth, screen.Y - from
        end
        -- The body at `s`. Across a corner it lies on both edges: long on the one it leaves, long on the one
        -- it enters, and close to a square halfway, so its area stays about the same.
        local function clingRect(s, length, depth)
            local side, u = sideAt(s)
            local edge = sideLength(side)
            local past = u + length / 2 - edge
            if past <= 0 then
                past = u + length / 2
                if past >= length then
                    return rectOn(side, u - length / 2, u + length / 2, depth + inset[side])
                end
                side = (side - 2) % 4 + 1 -- still leaving the edge before this one
            end
            local t = math.clamp(past / length, 0, 1)
            local here, there = depth + (length - depth) * (1 - t) ^ 1.45, depth + (length - depth) * t ^ 1.45
            local following = side % 4 + 1
            local along, down = here + inset[following], there + inset[side]
            if side == TOP then return screen.X - along, 0, screen.X, down end
            if side == RIGHT then return screen.X - down, screen.Y - along, screen.X, screen.Y end
            if side == BOTTOM then return 0, screen.Y - down, along, screen.Y end
            return 0, 0, down, along
        end

        local function listHeight()
            local rows = math.max(1, #Window.Tabs) * size.ListRow
            return math.min(size.ListHead + rows + size.ListFoot, screen.Y - 2 * size.ListJoin - 16)
        end

        -----------------------------------------------------------------------------------------------
        -- Motion
        -----------------------------------------------------------------------------------------------
        local edge = { 0, 0, 0, 0 } -- left, top, right, bottom
        local speed, goal = { 0, 0, 0, 0 }, { 0, 0, 0, 0 }
        local radius, radiusGoal, joinGoal = 0, 0, 0

        local function aim()
            local mode = self.mode
            if mode == "Window" then
                local scale
                goal[1], goal[2], goal[3], goal[4], scale = W.PillWindowRect(Gui, unit)
                radiusGoal, joinGoal = Library.CornerRadius * scale, 0
                return
            end
            if not self.docked then
                local w, h = floatWidth, size.FloatHeight
                if mode == "List" then w, h = size.ListWidth, listHeight() end
                local x = math.clamp(self.at.X, w / 2 + 6, math.max(w / 2 + 6, screen.X - w / 2 - 6))
                local y = math.clamp(self.at.Y, h / 2 + 6, math.max(h / 2 + 6, screen.Y - h / 2 - 6))
                goal[1], goal[2], goal[3], goal[4] = x - w / 2, y - h / 2, x + w / 2, y + h / 2
                radiusGoal, joinGoal = mode == "List" and size.ListRadius or size.Rest.Radius, 0
                return
            end
            local side, u = sideAt(self.s)
            if mode == "List" then
                local flat = side % 2 == 1
                local along, depth = flat and size.ListWidth or listHeight(), flat and listHeight() or size.ListWidth
                local half = along / 2
                local room = sideLength(side)
                u = math.clamp(u, half + size.ListJoin + 4, math.max(half + size.ListJoin + 4, room - half - size.ListJoin - 4))
                goal[1], goal[2], goal[3], goal[4] = rectOn(side, u - half, u + half, depth + inset[side])
                radiusGoal, joinGoal = size.ListRadius, size.ListJoin
                return
            end
            local shape = mode == "Tuck" and size.Tuck or size.Rest
            local depth, length = shape.Depth, shape.Length
            if mode == "Drag" then
                depth += math.clamp((self.pull or 0) * 0.42, 0, 26) -- pulled at, it bulges toward the finger
            elseif mode == "Rest" then
                depth += (self.near and 4 or 0) - (self.press and 3 or 0) -- pointed at, it comes a little closer; pressed, it gives
            end
            goal[1], goal[2], goal[3], goal[4] = clingRect(self.s, length, depth)
            -- In a corner it rounds up into a drop.
            local near = math.min(u, sideLength(side) - u)
            local drop = mode == "Drag" and math.clamp(1 - near / (length * 0.55), 0, 1) or 0
            self.corner = drop > 0
            radiusGoal, joinGoal = shape.Radius + (depth * 0.8 - shape.Radius) * drop, shape.Join + 9 * drop
        end

        local press -- a finger or the mouse button, held on the pill
        local arrived -- called once everything has come to rest
        -- The hand moves the whole of it; only what is left of a change of shape is on the springs.
        local function carryTo(set)
            aim()
            local a, b, c, d = goal[1], goal[2], goal[3], goal[4]
            set()
            aim()
            edge[1] += goal[1] - a
            edge[2] += goal[2] - b
            edge[3] += goal[3] - c
            edge[4] += goal[4] - d
        end
        local cornered = false
        self.Whole = true
        function self:Step(dt)
            if self.mode == "Hidden" then -- nobody sees where it goes: the next time it starts from the window
                self.s, self.sSpeed = self.sGoal, 0
                return false
            end
            local moving = false
            -- `slack` is how far it still is from the hand after a turn around a corner; let go, it glides to `sGoal`.
            local gap, rate = self.s - self.sGoal, press and Feel.Grip or self.glide or Feel.Glide
            if math.abs(gap) > 0.3 or math.abs(self.sSpeed) > 4 then
                carryTo(function() self.s, self.sSpeed = Animator.Solve(self.s, self.sSpeed, self.sGoal, rate, 1, dt) end)
                moving = true
            else
                self.s, self.sSpeed = self.sGoal, 0
                aim()
            end
            if self.corner ~= cornered then
                cornered = self.corner
                self.Layout()
            end
            local window = self.mode == "Window"
            for i = 1, 4 do
                local off = goal[i] - edge[i]
                if math.abs(off) > 0.15 or math.abs(speed[i]) > 3 then
                    local out = if i <= 2 then off < 0 else off > 0
                    edge[i], speed[i] = Animator.Solve(edge[i], speed[i], goal[i], out and not window and Feel.Quick or Feel.Move, 1, dt)
                    moving = true
                else
                    edge[i], speed[i] = goal[i], 0
                end
            end
            if math.abs(radiusGoal - radius) > 0.1 then
                radius += (radiusGoal - radius) * (1 - math.exp(-18 * dt))
                moving = true
            else
                radius = radiusGoal
            end
            for _, join in ipairs(joins) do
                local want = join.want or 0
                if math.abs(want - join.size) > 0.2 then
                    join.size += (want - join.size) * (1 - math.exp(-26 * dt))
                    moving = true
                else
                    join.size = want
                end
            end
            return moving
        end

        local function placeJoin(join, side, last, x0, y0, x1, y1, r, shapeX, shapeY, shapeH)
            -- `last` picks the end of the body further along the edge, clockwise.
            local key = side * 2 + (last and 1 or 0)
            if join.key ~= key then join.key, join.size = key, 0 end
            local room, trail, deep
            if side == TOP then room, trail, deep = last and screen.X - x1 or x0, last and -speed[3] or speed[1], y1
            elseif side == RIGHT then room, trail, deep = last and screen.Y - y1 or y0, last and -speed[4] or speed[2], screen.X - x0
            elseif side == BOTTOM then room, trail, deep = last and x0 or screen.X - x1, last and speed[1] or -speed[3], screen.Y - y0
            else room, trail, deep = last and y0 or screen.Y - y1, last and speed[2] or -speed[4], x1 end
            -- The end that is left behind drags a longer curve after it.
            join.want = math.clamp(math.min(joinGoal + math.clamp(trail * 0.03, -5, 16), deep - r, room), 0, 40)
            if joinGoal == 0 then join.want = 0 end
            local n = math.floor(math.min(join.size, math.max(0, room)) + 0.5)
            -- `Shape` runs off the screen by as much as `shapeX`, `shapeY` say; the join sits on the screen's own edge.
            join.Place(put, side, last, n, math.max(x0, 0) - shapeX, math.max(y0, 0) - shapeY, math.min(x1, screen.X) - shapeX, math.min(y1, screen.Y) - shapeY, shapeH)
        end

        function self:Render()
            local x0, y0, x1, y1 = math.floor(edge[1] + 0.5), math.floor(edge[2] + 0.5), math.floor(edge[3] + 0.5), math.floor(edge[4] + 0.5)
            x1, y1 = math.max(x1, x0 + 4), math.max(y1, y0 + 4)
            local clings = self.docked and self.mode ~= "Window"
            local on = { clings and y0 <= 1, clings and x1 >= screen.X - 1, clings and y1 >= screen.Y - 1, clings and x0 <= 1 }
            local r = math.floor(math.min(radius, (x1 - x0) / 2, (y1 - y0) / 2) + 0.5)
            -- Past the edge the body carries on for as long as its corners need, so none of them show.
            local over = r + 1
            local bx0, by0 = on[LEFT] and -over or x0, on[TOP] and -over or y0
            local bx1, by1 = on[RIGHT] and screen.X + over or x1, on[BOTTOM] and screen.Y + over or y1
            put(Shape, "Position", UDim2.fromOffset(bx0, by0))
            put(Shape, "Size", UDim2.fromOffset(bx1 - bx0, by1 - by0))
            put(BodyCorner, "CornerRadius", UDim.new(0, r))
            put(BodyEdge, "SliceScale", Looks.EdgeScale(r))
            -- The shadow's hollow has to follow the corners, or a light gap shows beside round ones.
            local spread = math.clamp(r * 1.3, 12, 28)
            put(Shadow, "SliceScale", spread / L.GlowRingInset)
            put(Shadow, "Size", UDim2.new(1, spread * 2, 1, spread * 2))

            local padX0, padY0 = (on[LEFT] and over + inset[LEFT] or 0), (on[TOP] and over + inset[TOP] or 0)
            local padX1, padY1 = (on[RIGHT] and over + inset[RIGHT] or 0), (on[BOTTOM] and over + inset[BOTTOM] or 0)
            put(Inner, "Position", UDim2.fromOffset(padX0, padY0))
            put(Inner, "Size", UDim2.new(1, -padX0 - padX1, 1, -padY0 - padY1))

            local walls = {}
            for side = 1, 4 do if on[side] then walls[#walls + 1] = side end end
            if #walls == 0 or #walls > 2 then
                for _, join in ipairs(joins) do
                    join.want = 0
                    put(join.Clip, "Visible", false)
                    join.key = nil
                end
            else
                local a, b = walls[1], walls[2] or walls[1]
                if a == TOP and b == LEFT then a, b = b, a end -- clockwise, the left edge comes before the top one
                placeJoin(joins[1], a, false, x0, y0, x1, y1, r, bx0, by0, by1 - by0)
                placeJoin(joins[2], b, true, x0, y0, x1, y1, r, bx0, by0, by1 - by0)
            end
            if self.opening then self.opening(x0, y0, x1, y1) end
            -- Close enough counts, or what it says would come back late.
            local rest = arrived and self.mode ~= "Window" and math.abs(self.s - self.sGoal) < 3 and math.abs(self.sSpeed) < 40
            for i = 1, 4 do rest = rest and math.abs(edge[i] - goal[i]) < 2 end
            if rest then
                local call = arrived
                arrived = nil
                task.defer(call)
            end
        end

        local function wake() Animator.Wake(self) end

        -----------------------------------------------------------------------------------------------
        -- What it shows in each state
        -----------------------------------------------------------------------------------------------
        local restTimer, holdTimer
        local function stop(timer)
            if timer then pcall(task.cancel, timer) end
        end
        -- Something that is already showing moves to its new place; anything else is put there.
        local leading = {}
        local function lead(object, place, shown)
            if object.Position == place then return end
            if shown and Shape.Visible then
                leading[object] = Tween(object, Motion.Hover, { Position = place })
            else
                if leading[object] then leading[object]:Cancel() end
                object.Position = place
            end
        end

        local function layout()
            local mode = self.mode
            local list, tuck, float = mode == "List", mode == "Tuck", not self.docked
            local side = sideAt(self.s)
            local flat = float or side % 2 == 1
            local small = mode == "Drag" and not float and self.corner -- around a corner only the icon stays
            local full = not list and not tuck and mode ~= "Window"
            local was, stats = faces.Full.On, faces.Stats.On
            local taken = was or faces.Tuck.On or faces.List ~= nil and faces.List.On
            if tuck then
                for i, bit in ipairs(slivers) do
                    put(bit, "Position", UDim2.new(0.5, flat and (i - 2) * 7 or 0, 0.5, flat and 0 or (i - 2) * 7))
                end
            elseif full then
                put(Title, "Visible", float)
                Looks.ShowTab(put, Icon, Letter, Window.ActiveTab, titleText)
                local icon, bars, ping
                local out = (size.Rest.Depth - size.Rest.Length) / 2 -- the tile keeps the same distance to three sides
                if small then
                    icon = UDim2.fromScale(0.5, 0.5)
                elseif float then
                    icon, bars, ping = UDim2.new(0, size.FloatHeight / 2, 0.5, 0), UDim2.new(1, -56, 0.5, 0), UDim2.new(1, -26, 0.5, 0)
                elseif flat then
                    icon, bars, ping = UDim2.new(0.5, out, 0.5, 0), UDim2.new(0.5, 1, 0.5, 0), UDim2.new(0.5, 29, 0.5, 0)
                else
                    icon, bars, ping = UDim2.new(0.5, 0, 0.5, out), UDim2.new(0.5, 0, 0.5, 5), UDim2.new(0.5, 0, 0.5, 29)
                end
                lead(Tile, icon, was)
                if bars then
                    lead(Signal, bars, was and stats)
                    lead(Ping, ping, was and stats)
                end
                showFace("Stats", not small, false, not was) -- coming in with the rest, it needs no growing of its own
            end
            showFace("Full", full, taken)
            showFace("Tuck", tuck, taken)
            showFace("List", list, taken)
            -- A tucked pill is thin, so the part that answers a pointer reaches further than the glass.
            local reach = tuck and (Library.IsMobile and 34 or 6) or 0
            put(Hit, "Position", UDim2.fromOffset(-reach, -reach))
            put(Hit, "Size", UDim2.new(1, reach * 2, 1, reach * 2))
            put(Hit, "Visible", not list and mode ~= "Window")
            Telemetry.CountFrames("pill", list)
        end
        self.Layout = layout

        local setMode
        local function restSoon()
            stop(restTimer)
            restTimer = task.delay(size.TuckAfter, function()
                if not Library.Unloaded and self.mode == "Rest" and self.docked and not self.press and not self.near then setMode("Tuck") end
            end)
        end
        setMode = function(mode)
            self.mode = mode
            layout()
            refresh(true)
            if mode == "Rest" then restSoon() end
            if List and mode ~= "List" then List.Watch(false) end
            wake()
        end

        -----------------------------------------------------------------------------------------------
        -- The tabs
        -----------------------------------------------------------------------------------------------
        local beginPress
        local function pointer(position)
            return (Vector2.new(position.X, position.Y) - Gui.AbsolutePosition) / unit
        end

        local function buildList()
            local Frame = New("Frame", { Name = "List", BackgroundTransparency = 1, Visible = false, ZIndex = 6 }, Inner)
            local head = New("TextButton", {
                Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, size.ListHead), ZIndex = 6,
            }, Frame)
            local name = Themed(Text(head, { Text = titleText, TextSize = 14, Position = UDim2.fromOffset(18, 2), Size = UDim2.new(1, -52, 1, 0), ZIndex = 7 }), { TextColor3 = "TextPrimary" })
            local arrow, lines = Chevron(head, 7)
            arrow.Position = UDim2.new(1, -22, 0.5, 2)
            for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = "TextMuted" }) end
            local rows = New("ScrollingFrame", {
                Name = "Rows", BackgroundTransparency = 1, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
                Position = UDim2.fromOffset(0, size.ListHead), Size = UDim2.new(1, 0, 1, -size.ListHead - size.ListFoot), CanvasSize = UDim2.new(), ZIndex = 6,
            }, Frame)
            local foot = New("Frame", { Name = "Foot", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -4), Size = UDim2.new(1, 0, 0, 26), ZIndex = 6 }, Frame)
            Themed(New("Frame", { Name = "Line", Position = UDim2.fromOffset(18, -5), Size = UDim2.new(1, -36, 0, 1), BackgroundTransparency = 0.86, ZIndex = 6 }, foot), { BackgroundColor3 = "Rim" })
            local bars, paintBars = signal(foot)
            bars.Position = UDim2.new(0, 23, 0.5, 0)
            local function stat(x, anchor, align, token, font)
                return Themed(Text(foot, {
                    TextSize = 12, FontFace = font, AnchorPoint = Vector2.new(anchor, 0), Position = x, Size = UDim2.new(0, 56, 1, 0),
                    TextXAlignment = align, TextTruncate = Enum.TextTruncate.None, ZIndex = 7,
                }), { TextColor3 = token })
            end
            local ping = stat(UDim2.fromOffset(35, 0), 0, Enum.TextXAlignment.Left, "TextPrimary", FONT_BOLD)
            local fps = stat(UDim2.new(0.5, 14, 0, 0), 0.5, Enum.TextXAlignment.Center, "TextSecondary", FONT_MEDIUM)
            local time = stat(UDim2.new(1, -18, 0, 0), 1, Enum.TextXAlignment.Right, "TextSecondary", FONT_MEDIUM)

            local list = { Frame = Frame, Title = name }
            function list.Refresh(strength, pingText, repaint)
                paintBars(strength, repaint)
                local clock = Telemetry.Clock(os.clock() - Telemetry.SessionStart):gsub("^00:", "")
                for label, text in pairs({ [ping] = pingText .. " ms", [fps] = (Telemetry.Fps > 0 and Telemetry.Fps or "--") .. " fps", [time] = clock }) do
                    if label.Text ~= text then label.Text = text end
                end
            end

            local made = {}
            function list.Fill()
                for i, tab in ipairs(Window.Tabs) do
                    local row = made[tab]
                    if not row then
                        row = {}
                        row.Button = New("TextButton", {
                            Name = "Tab_" .. tab.Name, BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, size.ListRow), ZIndex = 6,
                        }, rows)
                        row.Plate = Themed(New("Frame", {
                            Position = UDim2.fromOffset(9, 1), Size = UDim2.new(1, -18, 1, -2), BackgroundTransparency = 1, ZIndex = 6,
                        }, row.Button), { BackgroundColor3 = "LensTint" })
                        Corner(row.Plate, 9)
                        row.Tile = LitTile(row.Button, 6, 24, 24, 7)
                        row.Tile.Position = UDim2.new(0, 27, 0.5, 0)
                        row.Open = ChosenPlate(row.Plate, 9, 6, true)
                        local tint = function() return Window.ActiveTab == tab and onAccent() or Glass.TextSecondary end
                        if tab.IconImage then
                            row.Glyph = Themed(New("ImageLabel", {
                                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 27, 0.5, 0), Size = UDim2.fromOffset(17, 17), BackgroundTransparency = 1,
                                Image = tab.IconImage.Image, ImageRectOffset = tab.IconImage.ImageRectOffset, ImageRectSize = tab.IconImage.ImageRectSize,
                                ScaleType = Enum.ScaleType.Fit, ZIndex = 7,
                            }, row.Button), { ImageColor3 = tint })
                        else
                            row.Mark = Themed(New("Frame", {
                                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 27, 0.5, 0), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 0.9, ZIndex = 6,
                            }, row.Button), { BackgroundColor3 = "LensTint" })
                            Corner(row.Mark, 7)
                            row.Glyph = Themed(Text(row.Button, {
                                Text = Looks.Initial(tab.Name), TextSize = 12, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 27, 0.5, 0),
                                Size = UDim2.fromOffset(20, 20), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7,
                            }), { TextColor3 = tint })
                        end
                        row.Label = Themed(Text(row.Button, {
                            Text = tab.Name, FontFace = FONT_MEDIUM, TextSize = Library.IsMobile and 15 or 13,
                            Position = UDim2.fromOffset(47, 0), Size = UDim2.new(1, -63, 1, 0), ZIndex = 7,
                        }), { FontFace = function() return Window.ActiveTab == tab and Fonts.Bold or Fonts.Medium end, TextColor3 = function() return Window.ActiveTab == tab and Glass.TextPrimary or Glass.TextSecondary end })
                        function row.Light(on)
                            if on then playSound("Hover") end
                            if Window.ActiveTab == tab then return end
                            Tween(row.Plate, on and Motion.Hover or Motion.Leave, { BackgroundTransparency = on and 0.92 or 1 })
                        end
                        row.Button.MouseEnter:Connect(function() if not press then row.Light(true) end end)
                        row.Button.MouseLeave:Connect(function() if not press then row.Light(false) end end)
                        function row.Pick()
                            if Window.ActiveTab ~= tab then tab:Show() end
                            Library:Toggle(true)
                        end
                        row.Button.MouseButton1Click:Connect(row.Pick)
                        made[tab] = row
                    end
                    local on = Window.ActiveTab == tab
                    row.Button.Position = UDim2.fromOffset(0, (i - 1) * size.ListRow)
                    row.Plate.BackgroundTransparency = 1
                    row.Open.Visible, row.Tile.Visible = on, on
                    if row.Mark then row.Mark.Visible = not on end
                    row.Label.FontFace = on and Fonts.Bold or Fonts.Medium
                    row.Label.TextColor3 = on and Glass.TextPrimary or Glass.TextSecondary
                    row.Glyph[tab.IconImage and "ImageColor3" or "TextColor3"] = on and onAccent() or Glass.TextSecondary
                end
                for tab, row in pairs(made) do -- hidden or gone since
                    if not table.find(Window.Tabs, tab) then
                        row.Button:Destroy()
                        made[tab] = nil
                    end
                end
                rows.CanvasSize = UDim2.fromOffset(0, #Window.Tabs * size.ListRow)
                -- Where they don't all fit, it opens at the open one.
                local last = #Window.Tabs * size.ListRow - (listHeight() - size.ListHead - size.ListFoot)
                rows.CanvasPosition = Vector2.new(0, math.clamp(((table.find(Window.Tabs, Window.ActiveTab) or 1) - 3) * size.ListRow, 0, math.max(0, last)) * unit)
            end
            head.InputBegan:Connect(function(input) beginPress(input) end)
            foot.InputBegan:Connect(function(input) beginPress(input) end)
            head.MouseButton1Click:Connect(function()
                if not self.carried then Library:Toggle(true) end
            end)

            -- A press that is still held slides on to a tab and lets go there.
            local lit
            function list.Point(p)
                local at = p * unit + Gui.AbsolutePosition - rows.AbsolutePosition
                local inside = at.X > 0 and at.Y > 0 and at.X < rows.AbsoluteSize.X and at.Y < rows.AbsoluteSize.Y
                local tab = inside and Window.Tabs[math.floor((at.Y + rows.CanvasPosition.Y) / (size.ListRow * unit)) + 1]
                local row = tab and made[tab] or nil
                if row == lit then return end
                if lit then lit.Light(false) end
                if row then row.Light(true) end
                lit = row
            end
            function list.LetGo()
                local row = lit
                if row then
                    row.Light(false)
                    lit = nil
                    row.Pick()
                end
            end

            -- It stays until something is picked or the next press lands elsewhere. Only an open list listens.
            local watching
            function list.Watch(on)
                if watching then watching:Disconnect() end
                watching = on and UserInputService.InputBegan:Connect(function(input)
                    if not isPointer(input) and input.UserInputType ~= Enum.UserInputType.MouseButton2 or press or self.mode ~= "List" then return end
                    local p = pointer(input.Position)
                    if p.X < goal[1] or p.X > goal[3] or p.Y < goal[2] or p.Y > goal[4] then setMode("Rest") end
                end) or nil
            end
            return list
        end

        function self.Fill()
            List.Fill()
            List.Frame.Size = UDim2.fromOffset(size.ListWidth, listHeight())
            wake()
        end
        function self.OpenList()
            if self.mode == "List" or self.mode == "Window" or self.mode == "Hidden" then return end
            if not List then
                List = buildList()
                addFace("List", List.Frame, 0.94)
            end
            self.Fill()
            -- It hangs from the edge it opens on, so it slides out like a drawer.
            local side = sideAt(self.s)
            local frame = List.Frame
            local flat = not self.docked or side % 2 == 1
            frame.AnchorPoint = Vector2.new(if side == LEFT and self.docked then 1 elseif flat then 0.5 else 0, if side == TOP and self.docked then 1 elseif flat and self.docked then 0 else 0.5)
            frame.Position = UDim2.fromScale(frame.AnchorPoint.X, frame.AnchorPoint.Y)
            stop(restTimer)
            self.near, arrived = false, nil
            playSound("Open")
            setMode("List")
            task.defer(function() if self.mode == "List" then List.Watch(true) end end) -- the press that opened it is not one beside it
        end

        -----------------------------------------------------------------------------------------------
        -- Hands
        -----------------------------------------------------------------------------------------------
        local function middle() return Vector2.new((edge[1] + edge[3]) / 2, (edge[2] + edge[4]) / 2) end

        local function save()
            local side, u = sideAt(self.sGoal)
            Prefs.Pill = if self.docked then string.format("%s:%.4f", PILL_SIDES[side], u / sideLength(side))
                else string.format("Float:%.4f:%.4f", self.at.X / screen.X, self.at.Y / screen.Y)
            savePrefs("Pill")
        end

        local WAYS = { Vector2.new(1, 0), Vector2.new(0, 1), Vector2.new(-1, 0), Vector2.new(0, -1) } -- clockwise along each side
        local function dock(on, s)
            self.docked, self.pull, self.sSpeed = on, 0, 0
            if on then self.s, self.sGoal = s, s end
            playSound(on and "Drop" or "Lift")
            setMode("Drag")
        end
        local function carry(p)
            if self.docked then
                local s, away, side = nearest(p)
                if away - size.Rest.Depth / 2 > size.Pull then
                    self.at = p - press.grab
                    dock(false)
                    return
                end
                -- It stays under the hand; what a corner cuts short is made up for on the way.
                local place = closest(s - press.lead, self.s)
                local turned = press.side ~= side
                press.side = side
                carryTo(function()
                    self.pull = math.max(0, away - size.Rest.Depth / 2)
                    if not turned then self.s += place - self.sGoal end
                    self.sGoal = place
                end)
            else
                if press.side then carryTo(function() self.at = p - press.grab end) else self.at = p - press.grab end
                press.side = press.side or TOP
                local s, away, side = nearest(p)
                if away < size.Catch then
                    press.lead, press.side = 0, side
                    dock(true, s)
                    return
                end
            end
            wake()
        end

        local function letGo(flick)
            flick /= unit
            if self.docked then
                -- It keeps its speed and slows down evenly to where that speed takes it.
                carryTo(function() self.pull = 0 end)
                local along = WAYS[sideAt(self.s)]:Dot(flick)
                local place = settleAt(self.s + math.clamp(along * THROW, -520, 520))
                local far = place - self.s
                self.glide = Feel.Glide
                self.sSpeed, self.sGoal = 0, place
                if far * along > 0 then
                    local pace = math.clamp(math.abs(along / far), 1 / THROW, math.sqrt(Feel.Move))
                    self.glide, self.sSpeed = pace * pace, math.clamp(along, -math.abs(pace * far), math.abs(pace * far))
                end
                playSound("Drop")
            else
                local throw = flick * THROW
                if throw.Magnitude > 260 then throw = throw.Unit * 260 end
                self.at += throw
                aim()
                self.at = Vector2.new((goal[1] + goal[3]) / 2, (goal[2] + goal[4]) / 2)
                for i = 1, 4 do speed[i] = i % 2 == 1 and flick.X or flick.Y end
                local gaps = { goal[2], screen.X - goal[3], screen.Y - goal[4], goal[1] }
                local side = TOP
                for i = 2, 4 do if gaps[i] < gaps[side] then side = i end end
                if gaps[side] < size.Magnet then
                    local along = ({ self.at.X, self.at.Y, screen.X - self.at.X, screen.Y - self.at.Y })[side]
                    dock(true, settleAt(sideStart(side) + math.clamp(along, 1, sideLength(side) - 1)))
                end
            end
            save()
            layout()
            arrived = function()
                if self.mode == "Drag" and not press then setMode("Rest") end
            end
            wake()
        end

        beginPress = function(input)
            if press or self.mode == "Window" or self.mode == "Hidden" then return end
            local wasList = self.mode == "List"
            if input.UserInputType == Enum.UserInputType.MouseButton2 and not wasList then return self.OpenList() end
            if not isPointer(input) then return end
            local touch = input.UserInputType == Enum.UserInputType.Touch
            local from = pointer(input.Position)
            press = { moved = false }
            local mine = press
            self.press, self.carried = press, false
            self.sGoal, self.sSpeed = self.s, 0 -- caught on its way, it stays where it is
            wake()
            stop(holdTimer)
            if not wasList then
                holdTimer = task.delay(HOLD, function()
                    if press ~= mine or mine.moved or Library.Unloaded then return end
                    self.OpenList()
                    mine.list = self.mode == "List"
                end)
            end
            follow(input, function(position)
                if press ~= mine or self.mode == "Window" or self.mode == "Hidden" then return end
                local p = pointer(position)
                if mine.list then
                    mine.moved = mine.moved or (p - from).Magnitude > 10
                    if mine.moved then List.Point(p) end
                    return
                end
                if not mine.moved then
                    if (p - from).Magnitude < (touch and 10 or L.TapSlop) then return end
                    mine.moved, self.carried = true, true
                    -- Picked up where it was touched. The list folds into a pill under the hand.
                    mine.grab, mine.lead = from - middle(), closest((nearest(from)), self.s) - self.s
                    if wasList then mine.grab, mine.lead = Vector2.zero, 0 end
                    setMode("Drag")
                end
                carry(p)
            end, function(flick, cancelled)
                if press ~= mine then return end
                press, self.press = nil, nil
                if Library.Unloaded or self.mode == "Window" or self.mode == "Hidden" then return end -- a key opened the window meanwhile
                wake()
                if mine.list and not cancelled then List.LetGo() end
                if mine.moved and not mine.list then letGo(flick)
                elseif not (cancelled or wasList or mine.list) then Library:Toggle(true)
                elseif self.mode == "Drag" then letGo(Vector2.zero) end -- caught on its way, or the menu came and went meanwhile
            end)
        end

        Hit.InputBegan:Connect(beginPress)
        Hit.MouseEnter:Connect(function()
            if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then return end
            self.near = true
            if self.mode == "Tuck" then setMode("Rest") else wake() end
        end)
        Hit.MouseLeave:Connect(function()
            if not self.near then return end
            self.near = false
            wake()
            if self.mode == "Rest" then restSoon() end
        end)

        Telemetry.OnTick(function()
            if Shape.Visible and self.mode ~= "Window" and self.mode ~= "Drag" then refresh() end
        end)

        -----------------------------------------------------------------------------------------------
        -- Coming and going
        -----------------------------------------------------------------------------------------------
        local fading = {}
        local function fade(alpha, tweenInfo)
            for _, tween in ipairs(fading) do tween:Cancel() end
            table.clear(fading)
            for _, item in ipairs({
                { Body, "BackgroundTransparency", 0 }, { BodyRim, "Transparency", solidRim() }, { BodyEdge, "ImageTransparency", Looks.EdgeClear() }, { Shadow, "ImageTransparency", Glass.ShadowTransparency },
            }) do
                local value = 1 - (1 - item[3]) * alpha
                if tweenInfo then
                    table.insert(fading, Tween(item[1], tweenInfo, { [item[2]] = value }))
                else
                    item[1][item[2]] = value
                end
            end
        end

        local function snap()
            aim()
            for i = 1, 4 do edge[i], speed[i] = goal[i], 0 end
            radius = radiusGoal
            self:Render()
        end

        -- Where it was left last time; the first time, halfway down the right edge (a little higher on a
        -- phone, above Jump).
        local function place()
            measure()
            local kind, a, b = tostring(Prefs.Pill):match("^(%a+):([%d%.]+):?([%d%.]*)$")
            a, b = tonumber(a), tonumber(b)
            if kind == "Float" and a and b then
                self.docked, self.at = false, Vector2.new(math.clamp(a, 0, 1) * screen.X, math.clamp(b, 0, 1) * screen.Y)
                self.s = sideStart(RIGHT) + screen.Y / 2
            else
                local side = table.find(PILL_SIDES, kind) or (Library.IsMobile and info.MobileButtonsSide == "Left" and LEFT or RIGHT)
                local t = table.find(PILL_SIDES, kind) and a or (Library.IsMobile and 0.38 or 0.46)
                self.docked = true
                self.s = settleAt(sideStart(side) + math.clamp(t, 0.01, 0.99) * sideLength(side))
            end
            self.sGoal, self.sSpeed = self.s, 0
        end

        function self:Cling(side, y)
            measure()
            y /= unit
            local along = side == RIGHT and y or screen.Y - y
            self.docked = true
            self.s = settleAt(sideStart(side) + math.clamp(along, 1, screen.Y - 1))
            self.sGoal, self.sSpeed = self.s, 0
            save()
        end

        -- From the window. The glass comes up over it, then pours away to the edge.
        function self:Pour(done)
            measure()
            fitTitle()
            self.opening = nil
            if self.mode == "Hidden" then
                self.mode = "Window"
                layout()
                snap()
                fade(0)
                Shape.Visible = true
            end
            fade(1, Motion.Press)
            task.delay(Motion.Press.Time, done)
        end
        function self:Shrink()
            self.opening = nil
            fade(1)
            setMode("Drag")
            arrived = function()
                if self.mode == "Drag" and not press then setMode("Rest") end
            end
        end

        -- Back into the window. Its content is there again before the glass has finished growing.
        function self:Grow(reveal)
            measure()
            setMode("Window")
            self.opening = function(x0, _, x1)
                if x1 - x0 < (goal[3] - goal[1]) * 0.8 then return end -- read here: a turned phone gives the window another size on the way
                self.opening = nil
                reveal()
                fade(0, Motion.Hover)
                local mine = token
                task.delay(Motion.Hover.Time, function()
                    if mine ~= token or self.mode ~= "Window" then return end
                    self:Hide()
                end)
            end
        end
        function self:Hide()
            stop(restTimer)
            stop(holdTimer)
            if List then List.Watch(false) end
            Telemetry.CountFrames("pill", false)
            Shape.Visible = false
            self.mode, self.opening, arrived, self.near = "Hidden", nil, nil, false
        end

        function self:Beside(side, height)
            return sideAt(self.sGoal) == side and goal[4] > screen.Y - height
        end

        function self:Retitle()
            Title.Text = titleText
            if List then List.Title.Text = titleText end
            fitTitle()
            if self.mode ~= "Hidden" then
                layout()
                wake()
            end
        end

        function self:Refit()
            local side, u = sideAt(self.sGoal)
            local t = u / math.max(1, sideLength(side))
            local fx, fy = self.at and self.at.X / screen.X, self.at and self.at.Y / screen.Y
            measure()
            self.s = settleAt(sideStart(side) + t * sideLength(side))
            self.sGoal, self.sSpeed = self.s, 0
            if self.at then self.at = Vector2.new(fx * screen.X, fy * screen.Y) end
            if self.mode == "List" then setMode("Rest") end
            if self.mode ~= "Hidden" then snap() end
        end

        Library:OnUnload(function()
            stop(restTimer)
            stop(holdTimer)
            if List then List.Watch(false) end
            Gui:Destroy()
        end)

        W.ScreenGui:GetPropertyChangedSignal("DisplayOrder"):Connect(function() Gui.DisplayOrder = W.ScreenGui.DisplayOrder + 1 end)
        mountGui(Gui)
        place()
        self.Shape, self.Gui = Shape, Gui
        return self
    end

    local function thePill()
        if not pill and not Library.Unloaded then pill = build() end
        return pill
    end

    -- Whether it lies on that side of the screen, in the lowest `height` pixels.
    function W.PillBeside(side, height)
        if not pill or not pill.docked or pill.mode == "Hidden" or pill.mode == "Window" then return false end
        return pill:Beside(side, height)
    end
    function W.RefillPill()
        if pill and pill.mode == "List" then pill.Fill() end
    end
    function W.RetitlePill(text)
        if info.BubbleText then return end
        titleText = text ~= "" and text or "Menu"
        if pill then pill:Retitle() end
    end

    -- The window's place on the screen, whether or not it is showing.
    -- Asked for on every frame of a pour, so it is only measured again when the window or the screen changed.
    local measured
    function W.PillWindowRect(gui, unit)
        local at, extent, screen = Holder.Position, Holder.Size, Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize
        if not measured or measured.At ~= at or measured.Extent ~= extent or measured.Screen ~= screen or measured.DPI ~= Looks.Scale() then
            local middle = Holder.AbsolutePosition + Holder.AbsoluteSize / 2 - gui.AbsolutePosition
            local scale = W:FitScale()
            measured = { At = at, Extent = extent, Screen = screen, DPI = Looks.Scale(), Middle = middle, Scale = scale }
        end
        local scale = measured.Scale / unit
        local middle, half = measured.Middle / unit, Vector2.new(extent.X.Offset, extent.Y.Offset) * scale / 2
        return middle.X - half.X, middle.Y - half.Y, middle.X + half.X, middle.Y + half.Y, scale
    end

    -- The window comes up to its size over the last few percent, and the light runs along its edge. Whatever else sizes
    -- it meanwhile takes it over.
    local rise = { Whole = true, at = 1, speed = 0 }
    function rise:Step(dt)
        if Scale.Scale ~= self.seen then return false end
        self.at, self.speed = Animator.Solve(self.at, self.speed, 1, Feel.Move, Feel.Drop, dt)
        local moving = math.abs(1 - self.at) > 0.0005 or math.abs(self.speed) > 0.01
        Scale.Scale = self.fit * (moving and self.at or 1)
        self.seen = Scale.Scale
        return moving
    end
    local function arrive(from)
        rise.fit, rise.at, rise.speed = W:FitScale(), from, 0
        Scale.Scale = rise.fit * from
        rise.seen = Scale.Scale
        if from == 1 then return end
        W.Swing(140)
        Animator.Wake(rise)
    end
    function Window:_setVisible(visible, usePill)
        token += 1
        local mine = token
        if visible then
            Motion.Look()
            if W.AfterPour then W.AfterPour() end -- shoved away and called back before it was gone
            W.BeforePour, W.AfterPour = nil, nil
        else
            W:ClosePopup()
            W:HideTooltip()
        end
        local showing = pill and pill.mode ~= "Hidden"
        if (not (info.Bubble or usePill) and not showing) or not shownOnce then
            -- Not the first time on a phone, where loading is slow enough without it.
            if visible and not Holder.Visible then arrive(W.Phone and not shownOnce and 1 or 0.97) end
            shownOnce = shownOnce or visible
            Holder.Visible = visible
            return
        end
        W.EndTabDrag()
        local p = thePill()
        if visible then
            if not showing then
                arrive(0.97)
                Holder.Visible = true
                return
            end
            playSound("Open")
            p:Grow(function()
                if mine ~= token then return end
                arrive(0.96)
                Holder.Visible = true
            end)
        elseif Holder.Visible or not showing then
            if W.BeforePour then W.BeforePour(p) end
            W.BeforePour = nil
            playSound("Close")
            p:Pour(function()
                if mine ~= token then return end
                Holder.Visible = false
                if W.AfterPour then W.AfterPour() end
                W.AfterPour = nil
                p:Shrink()
            end)
        elseif p.mode == "Window" then
            p:Shrink() -- asked to close again before it had finished opening
        end
    end

    -- Shoved off a side of the screen, the window pours into the pill on that side. `home` is where the
    -- window stood before the shove, and where it comes back to.
    function W.EnterPill(sideName, home)
        local side = sideName == "Left" and LEFT or RIGHT
        W.BeforePour = function(p)
            p:Cling(side, Holder.AbsolutePosition.Y + Holder.AbsoluteSize.Y / 2 - p.Gui.AbsolutePosition.Y)
        end
        W.AfterPour = function() Holder.Position = home end
        Library.Toggled = false
        Window:_setVisible(false, true)
    end

    W.OnViewportChanged = function()
        if pill then pill:Refit() end
    end

    -- Window.Bubble is the pill's glass, for scripts that reach for it.
    setmetatable(Window, { __index = function(_, key)
        if key ~= "Bubble" or not info.Bubble then return nil end
        local p = thePill()
        return p and p.Shape
    end })
end
end
