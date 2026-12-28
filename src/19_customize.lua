-------------------------------------------------------------------------------------------------------
-- Customize: the look editor.
--
-- A pane of the same glass as the window, opened next to it: the window glides over to make room and goes
-- back when the editor closes. A screen too narrow for both gets the editor on its right side, or, held
-- upright, along the bottom, with the window shrunk into what is left.
--
-- Everything here is built when the editor opens and destroyed when it closes, and only the open page
-- exists. Opening it changes nothing; every edit repaints the live interface once per frame at most.
-------------------------------------------------------------------------------------------------------
local CUSTOMIZE_WIDTH, CUSTOMIZE_GAP, CUSTOMIZE_PAD = 420, 16, 14
local FIELD_COLUMNS = 24
local CELL_FILE = THEME_FILE_FOLDER .. "/cell1.png"
local CELL_PNG = "iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="

local BuildCustomize, ColorField
do
    local cellImage
    local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new()

    -- Drags on a region, reported as fractions of its size, with the start and the end of the gesture.
    local function gesture(region, onStart, onMove, onEnd)
        region.InputBegan:Connect(function(input)
            if not isPointer(input) then return end
            local function at(position)
                local topLeft, size = region.AbsolutePosition, region.AbsoluteSize
                return math.clamp((position.X - topLeft.X) / math.max(1, size.X), 0, 1),
                    math.clamp((position.Y - topLeft.Y) / math.max(1, size.Y), 0, 1)
            end
            if onStart(at(input.Position)) == false then return end
            local moveConnection, endConnection
            moveConnection = UserInputService.InputChanged:Connect(function(changed)
                if isMove(changed) then onMove(at(changed.Position)) end
            end)
            endConnection = input.Changed:Connect(function()
                if input.UserInputState ~= Enum.UserInputState.End then return end
                moveConnection:Disconnect()
                endConnection:Disconnect()
                onEnd()
            end)
        end)
    end

    -- The field's colours: hue across, pale at the top through full in the middle to dark at the bottom,
    -- and greys in the last column.
    local TINT, SHADE, GREY_FROM = 0.88, 0.85, (FIELD_COLUMNS - 1) / FIELD_COLUMNS
    local function fieldColor(x, y)
        if x >= GREY_FROM then return Color3.new(1 - y, 1 - y, 1 - y) end
        local hue = math.clamp(x / GREY_FROM, 0, 0.9999)
        if y < 0.5 then return Color3.fromHSV(hue, 1 - TINT * (1 - 2 * y), 1) end
        return Color3.fromHSV(hue, 1, 1 - SHADE * (2 * y - 1))
    end
    local function fieldPlace(color)
        local hue, sat, value = color:ToHSV()
        if sat < 0.06 then return GREY_FROM + 0.5 / FIELD_COLUMNS, 1 - value end
        local y = if value > 0.97 then (1 - (1 - sat) / TINT) / 2 else 0.5 + (1 - value) / SHADE / 2
        return hue * GREY_FROM, math.clamp(y, 0, 1)
    end

    -- A field of glowing squares. Three gradients make the colours, and one tiled picture cuts them up.
    function ColorField(parent, x, y, width, rows, zIndex, onStart, onMove, onEnd)
        local cell = width / FIELD_COLUMNS
        local field = New("Frame", {
            Name = "ColorField",
            Position = UDim2.fromOffset(x, y),
            Size = UDim2.fromOffset(width, math.floor(cell * rows + 0.5)),
            BackgroundColor3 = WHITE,
            BorderSizePixel = 0,
            ZIndex = zIndex,
        }, parent)
        New("UIGradient", { Color = hueSequence() }, field)
        local function layer(name, color, position, size, z, transparency, rotation)
            local frame = New("Frame", {
                Name = name, BackgroundColor3 = color, Position = position, Size = size, BorderSizePixel = 0, ZIndex = z,
            }, field)
            New("UIGradient", { Rotation = 90, Transparency = transparency, Color = rotation }, frame)
            return frame
        end
        -- The hues stop one column short of the edge; the greys cover that column.
        layer("Tint", WHITE, UDim2.new(), UDim2.fromScale(1, 0.5), zIndex + 1, NumberSequence.new(1 - TINT, 1), PLAIN)
        layer("Shade", BLACK, UDim2.fromScale(0, 0.5), UDim2.fromScale(1, 0.5), zIndex + 1, NumberSequence.new(1, 1 - SHADE), PLAIN)
        layer("Greys", WHITE, UDim2.fromScale(GREY_FROM, 0), UDim2.fromScale(1 - GREY_FROM, 1), zIndex + 2, NumberSequence.new(0), ColorSequence.new(WHITE, BLACK))
        if cellImage == nil then cellImage = carriedPicture(CELL_FILE, CELL_PNG) end
        if cellImage then
            Themed(New("ImageLabel", {
                Name = "Cells",
                BackgroundTransparency = 1,
                Image = cellImage,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.fromScale(1 / FIELD_COLUMNS, 1 / rows),
                Size = UDim2.fromScale(1, 1),
                ZIndex = zIndex + 3,
            }, field), { ImageColor3 = function() return Glass.PaneMid:Lerp(Glass.Deep, 0.72) end })
        end
        field.Active = true
        gesture(field, function(fx, fy) return onStart(fieldColor(fx, fy), fx, fy) end, function(fx, fy) onMove(fieldColor(fx, fy), fx, fy) end, onEnd)
        return field
    end

    -- Which part of the look an object in the window belongs to.
    local PART_OF = {
        Switch = "Toggles", Checkbox = "Toggles", Tube = "Sliders", Field = "Fields", Segments = "Fields", Keycap = "Fields",
        SidePlate = "Sidebar", Indicator = "Tabs", Lens = "Tabs", LightLeak = "Accent", Bead = "Accent", Icon = "Icons",
        Title = "Titles", Label = "Text", Value = "Titles", Brand = "Small", Footer = "Small", Button = "Buttons",
        Knob = "Knobs",
    }
    local function partOf(inst)
        local name = inst.Name
        if name == "Button" and inst.Parent.Name ~= "Buttons" then return nil end
        if name == "Knob" and inst.Parent.Name ~= "Switch" and inst.Parent.Name ~= "Tube" then return nil end
        if name:sub(1, 9) == "Groupbox_" or name == "Tabbox" then return "Cards" end
        return PART_OF[name]
    end

    -- Calls visit(object, part) for everything on show in the window that belongs to a part.
    local function visitParts(root, visit)
        for _, child in ipairs(root:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible then
                local part = partOf(child)
                if part then visit(child, part) end
                visitParts(child, visit)
            end
        end
    end

    local function holds(inst, point)
        local topLeft, size = inst.AbsolutePosition, inst.AbsoluteSize
        return point.X >= topLeft.X and point.Y >= topLeft.Y and point.X <= topLeft.X + size.X and point.Y <= topLeft.Y + size.Y
    end

    -- The piece of `inst` that isn't cut off by the page it scrolls in: left, top, right, bottom.
    local function shownArea(inst, root)
        local topLeft, size = inst.AbsolutePosition, inst.AbsoluteSize
        local left, top, right, bottom = topLeft.X, topLeft.Y, topLeft.X + size.X, topLeft.Y + size.Y
        local parent = inst.Parent
        while parent do
            if parent.ClipsDescendants then
                local from, extent = parent.AbsolutePosition, parent.AbsoluteSize
                left, top = math.max(left, from.X), math.max(top, from.Y)
                right, bottom = math.min(right, from.X + extent.X), math.min(bottom, from.Y + extent.Y)
            end
            if parent == root then break end
            parent = parent.Parent
        end
        return left, top, right, bottom
    end

    -- What a part shows before anyone has painted it.
    local function restingStops(part)
        local function one(color) return { { color = color, position = 0 } } end
        local function two(a, b) return { { color = a, position = 0 }, { color = b, position = 1 } } end
        if part == "Window" then
            local points = windowGradientColor().Keypoints
            return two(points[1].Value, points[#points].Value)
        elseif part == "Popups" then
            return two(Glass.PaneTop, Glass.PaneBottom)
        elseif part == "Accent" or part == "Toggles" or part == "Sliders" then
            local points = accentSequence().Keypoints
            return two(points[1].Value, points[#points].Value)
        end
        return one(Glass[({
            Sidebar = "Deep", Cards = "Deep", Buttons = "LensTint", Fields = "Field", Tabs = "LensTint", Titles = "TextPrimary",
            Text = "TextSecondary", Small = "TextMuted", Icons = "Glyph", Knobs = "Knob", Borders = "Rim", Edge = "EdgeMid", Shadow = "Shadow",
        })[part]])
    end

    local DIRECTIONS = { [0] = "Right", [45] = "Down right", [90] = "Down", [135] = "Down left", [180] = "Left", [225] = "Up left", [270] = "Up", [315] = "Up right" }
    local PAGES = {
        { Name = "Paint", Icon = "palette" }, { Name = "Glass", Icon = "sparkles" }, { Name = "Shape", Icon = "hexagon" },
        { Name = "Fonts" }, { Name = "Looks", Icon = "user" },
    }

    -- The accent as a word's colour: a little closer to the main text where the accent wouldn't read.
    local function accentText()
        local under, color = Glass.PaneMid:Lerp(Glass.Deep, Glass.CardFill), Glass.Accent
        for _ = 1, 20 do
            if Looks.Contrast(color, under) >= 4 then break end
            color = color:Lerp(Glass.TextPrimary, 0.12)
        end
        return color
    end

    -- A thin line round a sample of color, for a white one on a white card and a black one on black.
    function Looks.Hairline(sample)
        return Themed(New("UIStroke", { Transparency = 0.72, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, sample), { Color = "Glyph" })
    end
    -- What rings a color on the field: white, or dark around the palest ones.
    function Looks.RingColor(color) return Looks.Luminance(color) > 0.8 and Color3.fromRGB(52, 52, 60) or WHITE end

    local function icon(parent, name, size, zIndex, tone)
        local spot = sheetIcon(name, "")
        if not spot then return nil end
        return Themed(New("ImageLabel", {
            Name = "Glyph",
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Image = sheet(),
            ImageRectOffset = spot,
            ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL),
            Size = UDim2.fromOffset(size, size),
            ZIndex = zIndex,
        }, parent), { ImageColor3 = tone })
    end

    function BuildCustomize(W)
        local ScreenGui, Holder, Scale, Window = W.ScreenGui, W.Holder, W.Scale, W.Window
        local lastPage, lastPart = 1, "Window"

        function W.OpenCustomize(page, part)
            if W.Customizing then
                if page then W.Customizing.Show(page, part) end
                return
            end
            if not Holder.Visible or Library.Unloaded then return end
            W:ClosePopup()
            W:HideTooltip()

            -- Where the window goes back to. Reopened while it is still on its way back, it is the same place.
            local home = W.CustomizeHome or Holder.Position
            W.CustomizeHome = home
            local undo = {}
            local pageFrame, pageRender, current, step, saveToken, editing
            local ringTarget
            local closed = false
            local connections = {}
            local place, show -- below

            -------------------------------------------------------------------------------------------
            -- Editing
            -------------------------------------------------------------------------------------------
            local function repaint(skip)
                local tokens, painted = Looks.Resolve(Looks.Current)
                Looks.Painted = painted
                for key, value in pairs(tokens) do Glass[key] = value end
                applyTheme(true, false, skip)
                if pageRender then pageRender() end
            end
            local far -- the controls out of sight, painted when the edit ends
            local function queueRepaint()
                if step then return end
                step = RunService.Heartbeat:Connect(function()
                    step:Disconnect()
                    step = nil
                    if closed then return end
                    far = far or outOfSight(Window)
                    repaint(far())
                end)
            end
            -- Notes the look as it is, for Undo, before an edit. Several steps of one `edit`, like a slider being
            -- dragged, are one thing to undo.
            local function remember(edit)
                if edit and edit == editing and saveToken then return end
                editing = edit
                table.insert(undo, Looks.Copy(Looks.Current))
                if #undo > 40 then table.remove(undo, 1) end
            end
            -- The end of an edit: what scripts can read catches up, and the look is saved. A press that changed
            -- nothing leaves no trace.
            local function settle()
                if step then
                    step:Disconnect()
                    step = nil
                end
                if applyFonts() then Shape.Apply() end
                far = nil
                repaint()
                local before = undo[#undo]
                if before and Looks.Encode(before) == Looks.Encode(Looks.Current) then
                    table.remove(undo)
                    editing = nil
                    return
                end
                Looks.Current.mine, Looks.Current.name = true, nil
                Library.Theme = Looks.DEFAULT_NAME
                syncScheme()
                Library:UpdateKeybindFrame()
                saveToken = {}
                local token = saveToken
                task.delay(0.5, function()
                    if saveToken ~= token then return end
                    saveToken = nil
                    Looks.Save()
                end)
            end
            local function wear(look)
                editing = nil
                Library:_showLook(look, 0.3)
                if pageRender then pageRender(true) end
                Looks.Save()
            end

            -------------------------------------------------------------------------------------------
            -- The pane
            -------------------------------------------------------------------------------------------
            local Pane = New("Frame", {
                Name = "Customize",
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                ZIndex = 1,
            }, ScreenGui)
            local PaneScale = New("UIScale", { Scale = 1 }, Pane)
            GlassShadow(Pane, 22, "ShadowTransparency", 0)
            local Body = New("Frame", { Name = "Body", Size = UDim2.fromScale(1, 1), Active = true, ClipsDescendants = true, ZIndex = 1 }, Pane)
            local material = PaneMaterial(Body, Library.CornerRadius, 50, true)
            local Sheen = New("Frame", {
                Name = "Sheen", Size = UDim2.new(1, 0, 0.55, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2,
            }, Body)
            local sheenCorner = Corner(Sheen, Library.CornerRadius)
            Themed(New("UIGradient", { Rotation = 90 }, Sheen), { Transparency = sheenTransparency })

            -- Controls on the pane are the library's own. They get the window's context with the pane's scale.
            local context = setmetatable({ Scale = PaneScale, Holder = Pane, PinControl = false }, { __index = W })
            function context:ShowTooltip() end
            function context:HideTooltip() end

            local function words(parent, text, size, x, y, width, tone, options)
                options = options or {}
                return Themed(Text(parent, {
                    Text = text, TextSize = size, FontFace = options.Bold and FONT_BOLD or FONT_MEDIUM,
                    TextXAlignment = options.Align or Enum.TextXAlignment.Left,
                    Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, options.Height or 18), ZIndex = options.Z or 8,
                }, true), { TextColor3 = tone })
            end
            -- A word that can be pressed. Nothing sits behind it; it brightens under the pointer.
            local function link(parent, text, size, x, y, width, tone, onClick, options)
                options = options or {}
                local role = options.Medium and "Medium" or "Bold"
                local button = Themed(New("TextButton", {
                    Name = "Link", Text = text, TextSize = size, AutoButtonColor = false, BackgroundTransparency = 1,
                    TextXAlignment = options.Align or Enum.TextXAlignment.Left, TextTransparency = 0.08,
                    Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, options.Height or 28), ZIndex = 9,
                }, parent), { TextColor3 = tone, FontFace = function() return Fonts[role] end })
                button.MouseEnter:Connect(function() Tween(button, Motion.Hover, { TextTransparency = 0 }) end)
                button.MouseLeave:Connect(function() Tween(button, Motion.Leave, { TextTransparency = 0.08 }) end)
                button.MouseButton1Click:Connect(function()
                    playSound("Press")
                    onClick()
                end)
                return button
            end
            local function card(parent, y, height)
                local frame = New("Frame", {
                    Name = "Card", Position = UDim2.fromOffset(CUSTOMIZE_PAD, y), Size = UDim2.new(1, -CUSTOMIZE_PAD * 2, 0, height), ZIndex = 3,
                }, parent)
                CardMaterial(frame, L.CardRadius)
                return frame
            end
            local function cardTitle(frame, text, x, y)
                x, y = x or 14, y or 12
                local bead = Themed(New("Frame", {
                    Name = "Mark", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(x, y + 11), Size = UDim2.fromOffset(4, 13), BorderSizePixel = 0, ZIndex = 8,
                }, frame), { BackgroundColor3 = "Accent" })
                Corner(bead, 2)
                return words(frame, text, 15, x + 12, y, 150, "TextPrimary", { Bold = true, Height = 22 })
            end

            local Head = New("Frame", { Name = "Head", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), ZIndex = 5 }, Body)
            local Foot = New("Frame", { Name = "Foot", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 56), ZIndex = 5 }, Body)
            local box -- what `place` settled on: { kind, width, height, header, tabs }

            -------------------------------------------------------------------------------------------
            -- The part being painted, ringed on the real window
            -------------------------------------------------------------------------------------------
            local Cover = New("TextButton", {
                Name = "PaintCover", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 4,
            }, W.Overlay)
            local Ring = New("Frame", { Name = "PaintRing", BackgroundTransparency = 1, Visible = false, ZIndex = 6 }, W.Overlay)
            local ringCorner = Corner(Ring, 12)
            local ringLine = Themed(New("UIStroke", { Thickness = 2, Transparency = 1 }, Ring), { Color = "TextPrimary" })

            local ringOn, ringToken = false, 0
            local function hideRing()
                ringOn = false
                ringToken += 1
                local token = ringToken
                Tween(ringLine, Motion.FadeOut, { Transparency = 1 })
                task.delay(Motion.FadeOut.Time, function() if token == ringToken then Ring.Visible = false end end)
            end
            local function moveRing(target)
                ringTarget = target
                if not target or current ~= 1 then return hideRing() end
                local whole = target == Holder
                local room, topLeft, size = 4, Vector2.zero, Holder.AbsoluteSize / Scale.Scale
                if not whole then
                    local left, top, right, bottom = shownArea(target, W.Main)
                    if right <= left or bottom <= top then return hideRing() end
                    -- A card nearly fills its column, so its ring sits closer to stay off its neighbours.
                    room = math.min(right - left, bottom - top) > 60 * Scale.Scale and 2 or 5
                    topLeft, size = W:ToLocal(Vector2.new(left, top)), Vector2.new(right - left, bottom - top) / Scale.Scale
                end
                local goal = {
                    Position = UDim2.fromOffset(topLeft.X - room, topLeft.Y - room),
                    Size = UDim2.fromOffset(size.X + room * 2, size.Y + room * 2),
                }
                local own = target:FindFirstChildOfClass("UICorner")
                ringCorner.CornerRadius = UDim.new(0, (whole and Library.CornerRadius or own and own.CornerRadius.Offset or 6) + room)
                if ringOn then return Tween(Ring, Motion.Reflow, goal) end
                ringOn = true
                ringToken += 1
                Ring.Position, Ring.Size, Ring.Visible = goal.Position, goal.Size, true
                Tween(ringLine, Motion.Hover, { Transparency = 0 })
            end
            -- The biggest object of a part that is on show, for a part picked by its swatch.
            local function findTarget(part)
                if part == "Window" or part == "Edge" or part == "Shadow" or part == "Borders" then return Holder end
                local best, bestArea
                visitParts(W.Main, function(inst, of)
                    if of ~= part or math.min(inst.AbsoluteSize.X, inst.AbsoluteSize.Y) < 3 * Scale.Scale then return end
                    local left, top, right, bottom = shownArea(inst, W.Main)
                    local area = math.max(0, right - left) * math.max(0, bottom - top)
                    if area > 0 and (not best or area > bestArea) then best, bestArea = inst, area end
                end)
                return best
            end

            -------------------------------------------------------------------------------------------
            -- Pages
            -------------------------------------------------------------------------------------------
            local build = {}

            -- A gesture on a page that scrolls: the page holds still until it ends.
            local function scrollSafe(region, onStart, onMove, onEnd)
                local page
                gesture(region, function(x, y)
                    page = pageFrame
                    page.ScrollingEnabled = false
                    return onStart(x, y)
                end, onMove, function()
                    page.ScrollingEnabled = true
                    onEnd()
                end)
            end

            build[1] = function(frame, height)
                local width = box.width - CUSTOMIZE_PAD * 2
                local inner = width - 28
                local small = height < 330
                local swatch = small and 34 or 42
                local stripHeight = swatch + (small and 30 or 38)
                local cell = inner / FIELD_COLUMNS
                local fieldY, rampGap, tileSize = small and 38 or 46, small and 8 or 12, small and 28 or 36
                local fixed = fieldY + rampGap + tileSize + (small and 30 or 36)
                local rows = math.clamp(math.floor((height - stripHeight - 8 - fixed) / cell), 4, 14)
                local editor = card(frame, 0, math.floor(fixed + rows * cell + 0.5))
                editor.Active = true
                local title = cardTitle(editor, "")
                local kept = {} -- a part's other colours, while it is switched to solid
                local selected = 1
                local part = Looks.PartNamed[lastPart]
                local put = PropertyCache() -- while a colour is dragged this runs every frame, and little of it moves

                local function stopsOf() -- the stops on show; reading them changes nothing
                    local paint = Looks.Current.paint[part.Key]
                    return paint and paint.stops or restingStops(part.Key), paint
                end
                local function own() -- the stops to edit; a part becomes painted the moment it is edited
                    local stops, paint = stopsOf()
                    if not paint then
                        paint = { stops = stops, angle = part.Key == "Window" and 90 or (part.Key == "Accent" or part.Key == "Toggles" or part.Key == "Sliders") and 0 or 90 }
                        Looks.Current.paint[part.Key] = paint
                    end
                    return paint.stops, paint
                end

                -- Solid or gradient
                local gradientLink, solidLink
                local modeLine = Themed(New("Frame", { Name = "Mode", Size = UDim2.fromOffset(0, 2), BorderSizePixel = 0, ZIndex = 8 }, editor), { BackgroundColor3 = "Accent" })
                local function setGradient(on)
                    local count = #stopsOf()
                    if on == (count > 1) then return end
                    remember()
                    local _, paint = own()
                    if on then
                        local first = paint.stops[1].color
                        local hue, sat, value = first:ToHSV()
                        paint.stops = kept[part.Key] or {
                            { color = first, position = 0 },
                            { color = sat < 0.06 and first:Lerp(value > 0.5 and BLACK or WHITE, 0.4) or Color3.fromHSV((hue + 0.11) % 1, sat, value), position = 1 },
                        }
                        paint.stops[1].color = first
                    else
                        kept[part.Key] = paint.stops
                        paint.stops = { { color = paint.stops[selected].color, position = 0 } }
                    end
                    selected = 1
                    settle()
                end
                gradientLink = link(editor, "Gradient", 13, inner - 60, 8, 74, "TextPrimary", function() setGradient(true) end, { Align = Enum.TextXAlignment.Right })
                solidLink = link(editor, "Solid", 13, inner - 112, 8, 44, "TextMuted", function() setGradient(false) end, { Align = Enum.TextXAlignment.Right })

                -- The colour field, with a knob for every colour of the gradient
                local field
                local knobs, chips = {}, {}
                local dragged -- where the finger is; a colour alone doesn't always say
                local function paintSelected(color, x, y)
                    local stops = own()
                    stops[selected].color = color
                    dragged = { x, y }
                    queueRepaint()
                end
                field = ColorField(editor, 14, fieldY, inner, rows, 4, function(color, x, y)
                    remember()
                    -- A press on another colour's knob picks that one up.
                    local size = field.AbsoluteSize
                    for i, knob in ipairs(knobs) do
                        local dx, dy = (knob.Position.X.Scale - x) * size.X, (knob.Position.Y.Scale - y) * size.Y
                        if i ~= selected and dx * dx + dy * dy < (13 * PaneScale.Scale) ^ 2 then
                            selected = i
                            pageRender()
                            return
                        end
                    end
                    playSound("Press")
                    paintSelected(color, x, y)
                end, paintSelected, function()
                    dragged = nil
                    settle()
                end)

                -- The gradient itself, and the way it runs
                local rampY = fieldY + math.floor(rows * cell + 0.5) + rampGap
                local ramp = New("Frame", {
                    Name = "Ramp", Position = UDim2.fromOffset(14, rampY + (tileSize - 26) / 2), Size = UDim2.fromOffset(inner - tileSize - 14, 26),
                    BackgroundColor3 = WHITE, BorderSizePixel = 0, Active = true, ZIndex = 4,
                }, editor)
                Corner(ramp, 9)
                local rampGradient = New("UIGradient", {}, ramp)
                Looks.Hairline(ramp)
                local tile = New("TextButton", {
                    Name = "Direction", Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(14 + inner - tileSize, rampY),
                    Size = UDim2.fromOffset(tileSize, tileSize), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 4,
                }, editor)
                Corner(tile, 11)
                local tileGradient = New("UIGradient", {}, tile)
                Looks.Hairline(tile)
                local arrow = New("Frame", {
                    Name = "Arrow", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(18, 18), ZIndex = 5,
                }, tile)
                local arrowParts = {}
                for i, spot in ipairs({ { 9, 9, 16, 0 }, { 13.6, 6.2, 8, 45 }, { 13.6, 11.8, 8, -45 } }) do
                    arrowParts[i] = New("Frame", {
                        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(spot[1] / 18, 0, spot[2] / 18, 0), Size = UDim2.fromOffset(spot[3], 2),
                        Rotation = spot[4], BorderSizePixel = 0, ZIndex = 6,
                    }, arrow)
                end
                tile.MouseButton1Click:Connect(function()
                    remember()
                    local _, paint = own()
                    paint.angle = (math.floor(paint.angle / 45 + 0.5) * 45 + 45) % 360
                    playSound("Tick")
                    settle()
                end)

                gesture(ramp, function(x)
                    local stops = stopsOf()
                    if #stops < 2 then return false end
                    local nearest, distance = 1, math.huge
                    for i, stop in ipairs(stops) do
                        if math.abs(stop.position - x) < distance then nearest, distance = i, math.abs(stop.position - x) end
                    end
                    remember()
                    selected = nearest
                    pageRender()
                end, function(x)
                    local stops = own()
                    local mine = stops[selected]
                    if math.abs(mine.position - x) < 0.012 then return end
                    mine.position = math.clamp(x, 0, 1)
                    table.sort(stops, function(a, b) return a.position < b.position end)
                    selected = table.find(stops, mine)
                    queueRepaint()
                end, settle)

                -- Exact colour, more colours, and back to automatic
                local hexBox, addLink, flipLink, removeLink, resetLink, directionLabel
                local y = rampY + tileSize + (small and 1 or 4)
                hexBox = Themed(New("TextBox", {
                    Name = "Hex", BackgroundTransparency = 1, ClearTextOnFocus = false, Text = "", TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.fromOffset(14, y), Size = UDim2.fromOffset(74, 26), ZIndex = 9,
                }, editor), { TextColor3 = "TextPrimary", FontFace = function() return Fonts.Bold end })
                hexBox.FocusLost:Connect(function()
                    if closed or not hexBox.Parent or current ~= 1 then return end
                    local hex = hexBox.Text:gsub("[#%s]", "")
                    if #hex == 3 then hex = hex:gsub("%x", "%0%0") end
                    if #hex == 6 and not hex:find("%X") then
                        remember()
                        own()[selected].color = Color3.fromHex(hex)
                        settle()
                    end
                    pageRender()
                end)
                addLink = link(editor, "Add", 13, 98, y, 34, accentText, function()
                    local count = #stopsOf()
                    if count >= Looks.MAX_STOPS then return end
                    remember()
                    local stops = own()
                    if count == 1 then
                        table.remove(undo)
                        return setGradient(true)
                    end
                    -- Into the widest gap, in the colour the gradient already has there.
                    local at, gap = 0.5, -1
                    for i = 1, #stops - 1 do
                        local size = stops[i + 1].position - stops[i].position
                        if size > gap then at, gap = (stops[i + 1].position + stops[i].position) / 2, size end
                    end
                    local fresh = { color = Looks.Sample(stops, at), position = at }
                    table.insert(stops, fresh)
                    table.sort(stops, function(a, b) return a.position < b.position end)
                    selected = table.find(stops, fresh)
                    settle()
                end, { Height = 26 })
                flipLink = link(editor, "Flip", 13, 140, y, 34, accentText, function()
                    remember()
                    local stops = own()
                    for _, stop in ipairs(stops) do stop.position = 1 - stop.position end
                    table.sort(stops, function(a, b) return a.position < b.position end)
                    selected = #stops - selected + 1
                    settle()
                end, { Height = 26 })
                removeLink = link(editor, "Remove", 13, 180, y, 56, accentText, function()
                    remember()
                    table.remove(own(), selected)
                    selected = 1
                    settle()
                end, { Height = 26 })
                resetLink = link(editor, "Reset", 13, inner - 138, y, 44, "TextMuted", function()
                    remember()
                    Looks.Current.paint[part.Key], kept[part.Key] = nil, nil
                    selected = 1
                    settle()
                end, { Height = 26, Align = Enum.TextXAlignment.Right })
                directionLabel = words(editor, "", 12, inner - 84, y, 98, "TextMuted", { Align = Enum.TextXAlignment.Right, Height = 26 })

                -- Every part of the menu
                local strip = card(frame, editor.Size.Y.Offset + 8, stripHeight)
                local list = New("ScrollingFrame", {
                    Name = "Parts", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
                    CanvasSize = UDim2.fromOffset(#Looks.Parts * 62 + 12, 0), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, ZIndex = 4,
                }, strip)
                local pickRing = Themed(New("UIStroke", { Thickness = 2.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }), { Color = "Accent" })
                local swatches, chipStrokes = {}, {}
                local modeShown, picked -- what was drawn last
                local function pick(key, target)
                    part, lastPart, selected = Looks.PartNamed[key], key, 1
                    moveRing(target or findTarget(key))
                    pageRender()
                    local x = (part.Index - 1) * 62
                    local from, room = list.CanvasPosition.X, width - 80
                    if x < from or x > from + room then Tween(list, Motion.Reflow, { CanvasPosition = Vector2.new(math.max(0, x - room / 2), 0) }) end
                end
                for i, entry in ipairs(Looks.Parts) do
                    local x = 10 + (i - 1) * 62
                    local button = New("TextButton", {
                        Name = entry.Key, Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(x, 0), Size = UDim2.new(0, 62, 1, 0), ZIndex = 5,
                    }, list)
                    local dab = Themed(New("Frame", {
                        Name = "Dab", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, small and 7 or 10), Size = UDim2.fromOffset(swatch, swatch), BorderSizePixel = 0, ZIndex = 6,
                    }, button), { BackgroundColor3 = function()
                        if entry.Fill then return WHITE end
                        local paint = Looks.Painted[entry.Key]
                        return paint and paint.Color or restingStops(entry.Key)[1].color
                    end })
                    if entry.Fill then
                        Themed(New("UIGradient", {}, dab), {
                            Color = function()
                                local paint = Looks.Painted[entry.Key]
                                return paint and paint.Sequence or Looks.Sequence(restingStops(entry.Key))
                            end,
                            Rotation = function()
                                local paint = Looks.Painted[entry.Key]
                                return paint and paint.Angle or 0
                            end,
                        })
                    end
                    Corner(dab, swatch * 0.3)
                    local name = words(button, entry.Name, 11, 0, (small and 9 or 13) + swatch, 62, function() return part == entry and Glass.TextPrimary or Glass.TextMuted end,
                        { Align = Enum.TextXAlignment.Center, Height = 16 })
                    button.MouseButton1Click:Connect(function()
                        playSound("Press")
                        pick(entry.Key)
                    end)
                    swatches[entry] = { Dab = dab, Name = name, Line = Looks.Hairline(dab) }
                end

                pageRender = function()
                    local stops, paint = stopsOf()
                    selected = math.clamp(selected, 1, #stops)
                    local many = #stops > 1
                    local fill = part.Fill == true
                    put(title, "Text", part.Name)
                    put(gradientLink, "Visible", fill)
                    put(solidLink, "Visible", fill)
                    put(modeLine, "Visible", fill)
                    if fill and modeShown ~= many then
                        modeShown = many
                        Themed(gradientLink, { TextColor3 = many and "TextPrimary" or "TextMuted" })
                        Themed(solidLink, { TextColor3 = many and "TextMuted" or "TextPrimary" })
                        local place = { Position = many and UDim2.fromOffset(14 + inner - 56, 33) or UDim2.fromOffset(14 + inner - 104, 33), Size = UDim2.fromOffset(many and 56 or 36, 2) }
                        if modeLine.Size.X.Offset > 0 then Tween(modeLine, Motion.Reflow, place) else modeLine.Position, modeLine.Size = place.Position, place.Size end
                    end

                    local sequence = Looks.Sequence(stops)
                    rampGradient.Color, tileGradient.Color = sequence, sequence
                    local angle = paint and paint.angle or 90
                    if not paint and (part.Key == "Accent" or part.Key == "Toggles" or part.Key == "Sliders") then angle = 0 end
                    put(tileGradient, "Rotation", angle)
                    put(arrow, "Rotation", angle)
                    put(tile, "Visible", many)
                    put(ramp, "Size", UDim2.fromOffset(many and inner - tileSize - 14 or inner, 26))
                    local ink = Looks.Luminance(Looks.Sample(stops, 0.5)) > 0.45 and BLACK or WHITE
                    for _, line in ipairs(arrowParts) do put(line, "BackgroundColor3", ink) end

                    for i = #knobs, #stops + 1, -1 do
                        knobs[i]:Destroy()
                        chips[i]:Destroy()
                        knobs[i], chips[i], chipStrokes[i] = nil, nil, nil
                    end
                    for i, stop in ipairs(stops) do
                        if not knobs[i] then
                            knobs[i] = New("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 9 }, field)
                            Corner(knobs[i], 9)
                            New("UIStroke", { Thickness = 3 }, knobs[i])
                            chips[i] = New("Frame", { Name = "Stop", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(18, 18), BorderSizePixel = 0, ZIndex = 6 }, ramp)
                            Corner(chips[i], 6)
                            chipStrokes[i] = New("UIStroke", {}, chips[i])
                        end
                        local on = i == selected
                        local x, y = fieldPlace(stop.color)
                        if on and dragged then x, y = dragged[1], dragged[2] end
                        local knob, chip = knobs[i], chips[i]
                        put(knob, "BackgroundColor3", stop.color)
                        put(chip, "BackgroundColor3", stop.color)
                        put(chipStrokes[i], "Color", Looks.RingColor(stop.color))
                        put(knob:FindFirstChildOfClass("UIStroke"), "Color", Looks.RingColor(stop.color))
                        put(knob, "Position", UDim2.fromScale(x, y))
                        put(knob, "Size", on and UDim2.fromOffset(30, 30) or UDim2.fromOffset(22, 22))
                        put(knob, "ZIndex", on and 10 or 9)
                        put(chip, "Position", UDim2.new(stop.position, 13 * (1 - 2 * stop.position), 0.5, 0))
                        put(chip, "ZIndex", on and 7 or 6)
                        put(chipStrokes[i], "Thickness", on and 3 or 1.5)
                        put(chip, "Visible", many)
                    end

                    if not hexBox:IsFocused() then hexBox.Text = "#" .. stops[selected].color:ToHex():upper() end
                    put(addLink, "Visible", fill and #stops < Looks.MAX_STOPS)
                    put(flipLink, "Visible", many)
                    put(removeLink, "Visible", #stops > 2)
                    put(resetLink, "Visible", paint ~= nil)
                    put(directionLabel, "Text", DIRECTIONS[math.floor(angle + 0.5)] or "")
                    put(directionLabel, "Visible", many)
                    if picked ~= part then
                        picked = part
                        pickRing.Parent = swatches[part].Dab
                        for entry, bits in pairs(swatches) do
                            bits.Line.Enabled = part ~= entry
                            bits.Name.TextColor3 = part == entry and Glass.TextPrimary or Glass.TextMuted
                        end
                    end
                end

                -- A tap on the window picks what is under it. The top bar's own buttons and the tabs still work.
                local function tap(point)
                    if holds(W.MinimizeButton, point) then return Library:Toggle(false) end
                    if holds(W.CustomizeButton, point) then return W.Customizing.Close() end
                    for _, tab in ipairs(Window.Tabs) do
                        if tab ~= Window.ActiveTab and holds(tab.Button, point) and holds(W.Sidebar, point) then
                            tab:Show()
                            -- The ring goes along to the tab that opened.
                            task.delay(Motion.Intro.Time, function()
                                if not closed and current == 1 then moveRing(findTarget(part.Key)) end
                            end)
                            return
                        end
                    end
                    local best, bestPart, bestArea
                    visitParts(W.Main, function(inst, of)
                        if of == "Knobs" then return end -- too small to mean; the swatch picks it
                        local left, top, right, bottom = shownArea(inst, W.Main)
                        if point.X < left or point.Y < top or point.X > right or point.Y > bottom then return end
                        local size = inst.AbsoluteSize
                        local area = size.X * size.Y
                        if not best or area <= bestArea then best, bestPart, bestArea = inst, of, area end
                    end)
                    playSound("Press")
                    pick(bestPart or "Window", best or Holder)
                end
                local tapping = Cover.InputBegan:Connect(function(input)
                    if isPointer(input) then tap(input.Position) end
                end)
                table.insert(connections, tapping)
                Cover.Visible = true
                pageRender()
                task.defer(function()
                    if not closed and current == 1 then moveRing(findTarget(part.Key)) end
                end)
                return function()
                    tapping:Disconnect()
                    Cover.Visible = false
                end
            end

            -- A page of the library's own controls in one card
            local function controls(frame, title, gap)
                local holder = New("Frame", {
                    Name = "Card", Position = UDim2.fromOffset(CUSTOMIZE_PAD, 0), Size = UDim2.new(1, -CUSTOMIZE_PAD * 2, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 3,
                }, frame)
                CardMaterial(holder, L.CardRadius)
                New("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, holder)
                stackLayout(holder, gap)
                -- The controls are collected first and built in one go by host:Build().
                local host = newHost(context)
                host.Scope.hidden, host.Attach, host.Schedule = false, function() end, function() end
                local container = newContainer(context, host)
                container.Frame = holder
                local head = New("Frame", { Name = "Title", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = container:NextOrder() }, holder)
                cardTitle(head, title, 0, 0)
                return container
            end
            -- Sliders for a list of settings, spread over the height the page has.
            local function settings(frame, title, height, rows, extra)
                local gap = math.clamp(math.floor((height - 26 - 22 - #rows * 44 - (extra and 30 or 0)) / (#rows + (extra and 1 or 0))), 10, 16)
                local container = controls(frame, title, gap)
                local sliders, quiet = {}, false
                for _, row in ipairs(rows) do
                    local key, range = row[1], Looks.Settings[row[1]]
                    local first = Looks.Setting(key) or Library.CornerRadius
                    sliders[key] = container:AddSlider(nil, {
                        Text = row[2], Min = range[1], Max = range[2], Default = first, Suffix = row[3],
                        Callback = function(value)
                            if quiet or Looks.Current.set[key] == value then return end
                            remember(key)
                            Looks.Current.set[key] = value
                            if row[4] then
                                if key == "WindowCorner" then Window:SetCornerRadius(value) end
                                Shape.Apply()
                            end
                            settle()
                        end,
                    })
                end
                local refreshExtra = extra and extra(container)
                container.Host:Build()
                pageRender = function(restart)
                    if not restart then return end
                    quiet = true
                    for key, slider in pairs(sliders) do slider:SetValue(Looks.Setting(key) or Library.CornerRadius) end
                    quiet = false
                    if refreshExtra then refreshExtra() end
                end
            end
            -- A switch for one of the look's yes-or-no choices, which are kept as what is turned off.
            local function choice(container, text, key)
                local quiet = false
                local toggle = container:AddToggle(nil, { Text = text, Default = not Looks.Current[key], Callback = function(on)
                    if quiet then return end
                    remember()
                    Looks.Current[key] = not on or nil
                    settle()
                end })
                return function()
                    quiet = true
                    toggle:SetValue(not Looks.Current[key])
                    quiet = false
                end
            end

            build[2] = function(frame, height)
                settings(frame, "Glass", height, {
                    { "Clear", "See-through", "%" }, { "Cards", "Card strength", "%" }, { "Edge", "Edge light", "%" },
                    { "Shine", "Shine", "%" }, { "Shadow", "Shadow", "%" }, { "Popups", "See-through popups", "%" },
                })
            end
            build[3] = function(frame, height)
                settings(frame, "Shape", height, {
                    { "WindowCorner", "Window corners", " px", true }, { "CardCorner", "Card corners", " px", true }, { "ButtonCorner", "Button corners", " px", true },
                    { "SwitchCorner", "Switch corners", " px", true }, { "SliderHeight", "Slider height", " px", true }, { "Border", "Border width", " px", true },
                }, function(container) return choice(container, "Moving pixels", "still") end)
            end

            -- A row of choices in a well, with the lens over the one in use.
            local function segments(parent, x, y, width, height, list, fontOf, onPick)
                local well = New("Frame", { Name = "Segments", Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height), ZIndex = 4 }, parent)
                FieldMaterial(well, 8)
                local each = (width - 6) / #list
                local lens = New("Frame", { Name = "Choice", BackgroundTransparency = 1, Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(each, height - 6), ZIndex = 5 }, well)
                GlassLens(lens, 6, 5)
                local labels, on = {}, 1
                for i, text in ipairs(list) do
                    local button = New("TextButton", {
                        Name = "Segment", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(3 + (i - 1) * each, 0), Size = UDim2.new(0, each, 1, 0), ZIndex = 8,
                    }, well)
                    labels[i] = words(button, text, 12, 0, 0, each, function() return on == i and Glass.TextPrimary or Glass.TextMuted end, { Align = Enum.TextXAlignment.Center, Height = height })
                    if fontOf then Themed(labels[i], { FontFace = function() return fontOf(i) end }) end
                    button.MouseButton1Click:Connect(function()
                        playSound("Tab")
                        onPick(i)
                    end)
                end
                return well, function(index, instant)
                    lens.Visible = index ~= nil
                    on = index
                    for i, label in ipairs(labels) do label.TextColor3 = on == i and Glass.TextPrimary or Glass.TextMuted end
                    if not index then return end
                    local goal = { Position = UDim2.fromOffset(3 + (index - 1) * each, 3) }
                    if instant then lens.Position = goal.Position else Tween(lens, Motion.Reflow, goal) end
                end
            end

            local TEXT_PARTS = { "Titles", "Text", "Small" }
            build[4] = function(frame, height)
                local width = box.width - CUSTOMIZE_PAD * 2
                local inner = width - 28
                local alive = true

                -- Every font, written in itself
                local columns, tileGap = 4, 6
                local tileWidth = math.floor((inner - (columns - 1) * tileGap) / columns)
                local tileHeight = 42
                local rows = math.ceil(#FontFamilies / columns)
                local fonts = card(frame, 0, 40 + rows * (tileHeight + tileGap) + 6)
                cardTitle(fonts, "Font")
                local rings, samples = {}, {}
                for i, entry in ipairs(FontFamilies) do
                    local tile = Themed(New("TextButton", {
                        Name = "Face", Text = "", AutoButtonColor = false, BackgroundTransparency = 0.92, BorderSizePixel = 0,
                        Position = UDim2.fromOffset(14 + (i - 1) % columns * (tileWidth + tileGap), 40 + (i - 1) // columns * (tileHeight + tileGap)),
                        Size = UDim2.fromOffset(tileWidth, tileHeight), ZIndex = 4,
                    }, fonts), { BackgroundColor3 = "LensTint" })
                    Shape.Corner(tile, 9, "ButtonCorner", 9)
                    rings[entry.Name] = Themed(New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile), {
                        Color = function() return Library.FontFamily == entry.Name and Glass.Accent or Glass.Rim end,
                    })
                    samples[i] = words(tile, "Aa", 18, 0, 3, tileWidth, "TextPrimary", { Align = Enum.TextXAlignment.Center, Height = 22 })
                    Themed(samples[i], { FontFace = function() return familyFont(entry, math.min(900, Looks.Setting("Weight") + 200)) end })
                    local name = words(tile, entry.Name, entry.Label or 10, 0, 25, tileWidth, "TextMuted", { Align = Enum.TextXAlignment.Center, Height = 13 })
                    Themed(name, { FontFace = function() return familyFont(entry, 500) end })
                    tile.MouseEnter:Connect(function() Tween(tile, Motion.Hover, { BackgroundTransparency = 0.84 }) end)
                    tile.MouseLeave:Connect(function() Tween(tile, Motion.Leave, { BackgroundTransparency = 0.92 }) end)
                    tile.MouseButton1Click:Connect(function()
                        playSound("Press")
                        remember()
                        Looks.Current.font = entry.Name
                        settle()
                        pageRender(true)
                    end)
                end

                -- How bold, and how big. Only the weights the font really comes in are offered.
                local style = card(frame, fonts.Size.Y.Offset + 8, 82)
                words(style, "Boldness", 13, 14, 12, 74, "TextSecondary", { Height = 28 })
                local weightWell, showWeight, weightsShown
                local function family() return Looks.Fonts[Library.FontFamily] end
                local function drawWeights()
                    local entry = family()
                    if weightsShown ~= entry.Weights then
                        weightsShown = entry.Weights
                        if weightWell then weightWell:Destroy() end
                        local names = {}
                        for i, weight in ipairs(entry.Weights) do names[i] = #entry.Weights <= 4 and WEIGHTS[weight] or "Aa" end
                        weightWell, showWeight = segments(style, 90, 11, inner - 76, 30, names, function(i) return familyFont(entry, entry.Weights[i]) end, function(i)
                            remember()
                            Looks.Current.set.Weight = entry.Weights[i]
                            settle()
                            pageRender(true)
                        end)
                    end
                    local want, nearest = Looks.Setting("Weight"), 1
                    for i, weight in ipairs(entry.Weights) do
                        if math.abs(weight - want) < math.abs(entry.Weights[nearest] - want) then nearest = i end
                    end
                    showWeight(nearest)
                end
                -- Until the engine has answered, the list is the weights this font is sure to have.
                local function askWeights()
                    local entry = family()
                    if entry.Learned then return end
                    task.spawn(function()
                        if learnWeights(entry) and alive and not closed and family() == entry then drawWeights() end
                    end)
                end

                local sizes = {}
                for percent = Looks.Settings.TextSize[1], Looks.Settings.TextSize[2], 5 do table.insert(sizes, percent) end
                words(style, "Size", 13, 14, 44, 74, "TextSecondary", { Height = 28 })
                local sizeText = words(style, "", 12, 14 + inner - 44, 44, 44, "TextPrimary", { Bold = true, Align = Enum.TextXAlignment.Right, Height = 28 })
                local track = Themed(New("Frame", {
                    Name = "Size", Position = UDim2.fromOffset(92, 48), Size = UDim2.fromOffset(inner - 78 - 54, 20), BorderSizePixel = 0, Active = true, ZIndex = 4,
                }, style), { BackgroundColor3 = "Field", BackgroundTransparency = trackTransparency })
                Shape.Bind(New("UICorner", {}, track), function(corner) corner.CornerRadius = UDim.new(0, 7) end)
                Themed(New("UIStroke", { Transparency = 0.78 }, track), { Color = trackRim })
                local fill = AccentFill(track, 5, sliderSequence, "Sliders")
                Corner(fill, 7)
                local knob = GlassKnob(track, 16, 5, 7)
                local function pickSize(x)
                    local percent = sizes[math.clamp(math.floor(x * (#sizes - 1) + 0.5) + 1, 1, #sizes)]
                    if Looks.Setting("TextSize") == percent then return end
                    remember("TextSize")
                    Looks.Current.set.TextSize = percent
                    playSound("Tick")
                    Shape.Apply()
                    settle()
                    pageRender(true)
                end
                scrollSafe(track, pickSize, pickSize, function() end)

                -- Text colours are the same three parts the Paint page has, or all of them at once.
                local cell = inner / FIELD_COLUMNS
                local above = fonts.Size.Y.Offset + 82 + 16
                local fieldRows = math.clamp(math.floor((height - above - 46 - 38) / cell), 3, 8)
                local color = card(frame, above, math.floor(46 + fieldRows * cell + 0.5) + 38)
                cardTitle(color, "Text color")
                local chosen = 1
                local targets = { "All", "Titles", "Text", "Small" }
                local _, showTarget = segments(color, 14 + inner - 206, 9, 206, 28, targets, nil, function(i)
                    chosen = i
                    pageRender(true)
                end)
                local field, dot, dragged
                local function paintText(tone, x, y)
                    dragged = { x, y }
                    for i, key in ipairs(TEXT_PARTS) do
                        if chosen == 1 or chosen == i + 1 then Looks.Current.paint[key] = { stops = { { color = tone, position = 0 } }, angle = 90 } end
                    end
                    queueRepaint()
                end
                field = ColorField(color, 14, 46, inner, fieldRows, 4, function(tone, x, y)
                    frame.ScrollingEnabled = false
                    remember()
                    playSound("Press")
                    paintText(tone, x, y)
                end, paintText, function()
                    frame.ScrollingEnabled = true
                    dragged = nil
                    settle()
                end)
                dot = New("Frame", { Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(24, 24), BorderSizePixel = 0, ZIndex = 9 }, field)
                Corner(dot, 8)
                local dotRing = New("UIStroke", { Thickness = 3 }, dot)
                local foot = 46 + math.floor(fieldRows * cell + 0.5) + 4
                local reset = link(color, "Reset", 13, 14 + inner - 44, foot, 44, "TextMuted", function()
                    remember()
                    for i, key in ipairs(TEXT_PARTS) do
                        if chosen == 1 or chosen == i + 1 then Looks.Current.paint[key] = nil end
                    end
                    settle()
                end, { Height = 30, Align = Enum.TextXAlignment.Right })
                -- (a check mark's turned strokes would not be cut off at the end of a scrolled page)
                -- Keeping text readable, as a small switch beside its words
                local readable = New("TextButton", { Name = "Readable", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Position = UDim2.fromOffset(14, foot), Size = UDim2.fromOffset(206, 30), ZIndex = 9 }, color)
                local mark = New("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(32, 18), ZIndex = 9 }, readable)
                FieldMaterial(mark, 7, true)
                local markFill = AccentFill(mark, 10, toggleSequence, "Toggles")
                markFill.Size = UDim2.fromScale(1, 1)
                Shape.Corner(markFill, 7, "SwitchCorner", 8)
                local markKnob = GlassKnob(mark, 14, 6, 11)
                words(readable, "Keep text readable", 13, 42, 0, 164, "TextSecondary", { Height = 30, Z = 9 })
                readable.MouseButton1Click:Connect(function()
                    remember()
                    Looks.Current.raw = not Looks.Current.raw or nil
                    playSound(Looks.Current.raw and "ToggleOff" or "ToggleOn")
                    settle()
                end)

                local checked
                pageRender = function(restart)
                    if restart then
                        drawWeights()
                        askWeights()
                        for name, ring in pairs(rings) do
                            local on = Library.FontFamily == name
                            ring.Thickness, ring.Transparency = on and 2 or 1, on and 0 or 0.75
                            ring.Color = on and Glass.Accent or Glass.Rim
                        end
                        showTarget(chosen)
                        local percent = Looks.Setting("TextSize")
                        local x = (percent - sizes[1]) / (sizes[#sizes] - sizes[1])
                        sizeText.Text = percent .. "%"
                        fill.Size = UDim2.new(x, math.floor(20 * (1 - x) + 0.5), 1, 0)
                        knob.Position = UDim2.new(x, math.floor(20 * (1 - x) + 0.5) - 10, 0.5, 0)
                    end
                    local key = TEXT_PARTS[chosen == 1 and 2 or chosen - 1]
                    local paint = Looks.Current.paint[key]
                    local tone = paint and paint.stops[1].color or restingStops(key)[1].color
                    local x, y = fieldPlace(tone)
                    if dragged then x, y = dragged[1], dragged[2] end
                    dot.Position, dot.BackgroundColor3 = UDim2.fromScale(x, y), tone
                    dotRing.Color = Looks.RingColor(tone)
                    local painted = false
                    for i, part in ipairs(TEXT_PARTS) do
                        if (chosen == 1 or chosen == i + 1) and Looks.Current.paint[part] then painted = true end
                    end
                    reset.Visible = painted
                    local on = not Looks.Current.raw
                    if checked ~= on then
                        if checked == nil then markFill.BackgroundTransparency = on and 0 or 1 else Tween(markFill, Motion.Hover, { BackgroundTransparency = on and 0 or 1 }) end
                        local place = UDim2.new(0, on and 23 or 9, 0.5, 0)
                        if checked == nil then markKnob.Position = place else Tween(markKnob, Motion.Settle, { Position = place }) end
                        checked = on
                    end
                end
                pageRender(true)
                return function() alive = false end
            end

            build[5] = function(frame)
                local width = box.width - CUSTOMIZE_PAD * 2
                local tileWidth = math.floor((width - 12) / 2)
                local tileHeight = math.floor(tileWidth * 0.52)
                local shown = {}
                local function mini(entry, i, y)
                    local tokens, painted = Looks.Resolve(entry.look)
                    local mine = i == 0
                    local accent = painted.Accent and painted.Accent.Sequence or ColorSequence.new(tokens.AccentDeep, tokens.Accent)
                    local at = UDim2.fromOffset(CUSTOMIZE_PAD + i % 2 * (tileWidth + 12), y + i // 2 * (tileHeight + 34))
                    local tile = New("TextButton", {
                        Name = "Look", Text = "", AutoButtonColor = false, BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = at, Size = UDim2.fromOffset(tileWidth, tileHeight), ZIndex = 4,
                    }, frame)
                    Shape.Corner(tile, 12, "CardCorner", 12)
                    -- The first one is the look in use, so it follows the palette.
                    local wash = New("UIGradient", {
                        Rotation = painted.Window and painted.Window.Angle or 115,
                        Color = painted.Window and painted.Window.Sequence or ColorSequence.new({
                            ColorSequenceKeypoint.new(0, tokens.PaneTop), ColorSequenceKeypoint.new(0.5, tokens.PaneMid), ColorSequenceKeypoint.new(1, tokens.PaneBottom),
                        }),
                    }, tile)
                    if mine then
                        Themed(wash, { Color = windowGradientColor, Rotation = paintBinding("Window", 115).Rotation })
                        Themed(New("UIStroke", { Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile), { Color = "Accent" })
                    else
                        New("UIStroke", { Color = tokens.Rim, Transparency = 0.6, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tile)
                    end
                    local function bit(x, y2, w, h, token, transparency, radius)
                        local f = New("Frame", { Position = UDim2.fromScale(x, y2), Size = UDim2.fromScale(w, h), BackgroundColor3 = tokens[token] or WHITE, BackgroundTransparency = transparency, BorderSizePixel = 0, ZIndex = 5 }, tile)
                        if mine and tokens[token] then Themed(f, { BackgroundColor3 = token }) end
                        if radius then Corner(f, radius) end
                        return f
                    end
                    for j = 0, 2 do bit(0.06, 0.14 + j * 0.17, 0.17, 0.08, j == 0 and "LensTint" or "Glyph", j == 0 and 0.4 or 0.7, 3) end
                    local plate = bit(0.29, 0.1, 0.65, 0.8, "Deep", 0.5, 8)
                    if mine then
                        Themed(plate, { BackgroundColor3 = function() return Looks.Painted.Cards and Looks.Painted.Cards.Color or Glass.Deep end })
                    elseif painted.Cards then
                        plate.BackgroundColor3 = painted.Cards.Color
                    end
                    for _, spot in ipairs({ { 0.34, 0.4 }, { 0.8, 0.1 } }) do
                        local light = New("UIGradient", { Color = accent }, bit(spot[1], 0.24, spot[2], 0.13, nil, 0, 4))
                        if mine then Themed(light, { Color = accentSequence }) end
                    end
                    for j = 0, 1 do bit(0.34, 0.5 + j * 0.16, 0.34 - j * 0.1, 0.06, "TextPrimary", 0.35, 2) end
                    local caption = words(frame, entry.name, 13, at.X.Offset + 2, at.Y.Offset + tileHeight + 6, tileWidth - 62, "TextPrimary", { Bold = true })
                    table.insert(shown, tile)
                    table.insert(shown, caption)
                    if mine then
                        table.insert(shown, words(frame, "In use", 12, at.X.Offset + tileWidth - 62, at.Y.Offset + tileHeight + 6, 60, accentText, { Align = Enum.TextXAlignment.Right }))
                    else
                        tile.MouseButton1Click:Connect(function()
                            remember()
                            playSound("Open")
                            local look = Looks.Copy(entry.look)
                            look.name, look.mine = entry.name, true
                            wear(look)
                        end)
                        table.insert(shown, link(frame, "Delete", 12, at.X.Offset + tileWidth - 62, at.Y.Offset + tileHeight + 2, 60, "TextMuted", function()
                            local _, index = Looks.Find(entry.name)
                            if index then table.remove(Looks.Saved, index) end
                            Looks.Relist()
                            Looks.Save()
                            pageRender(true)
                        end, { Medium = true, Align = Enum.TextXAlignment.Right, Height = 26 }))
                    end
                end

                local tools = card(frame, 0, 136)
                local inner = width - 28
                local function row(y, name, placeholder, action, onClick)
                    local box2 = Themed(New("TextBox", {
                        Name = name, BackgroundTransparency = 1, ClearTextOnFocus = false, Text = "", PlaceholderText = placeholder, TextSize = 13,
                        TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, Position = UDim2.fromOffset(14, y), Size = UDim2.fromOffset(inner - 112, 36), ZIndex = 8,
                    }, tools), { TextColor3 = "TextPrimary", PlaceholderColor3 = "TextMuted", FontFace = function() return Fonts.Medium end })
                    local button
                    button = link(tools, action, 13, 14 + inner - 108, y, 108, accentText, function() onClick(box2, button) end, { Align = Enum.TextXAlignment.Right, Height = 36 })
                    Themed(New("Frame", { Position = UDim2.fromOffset(14, y + 37), Size = UDim2.new(1, -28, 0, 1), BackgroundTransparency = 0.85, BorderSizePixel = 0, Visible = y < 80, ZIndex = 5 }, tools), { BackgroundColor3 = "Rim" })
                    return box2, button
                end
                -- A button says what happened for a moment, then has its own words back.
                local ownWords, answers = {}, {}
                local function answer(button, text)
                    ownWords[button] = ownWords[button] or button.Text
                    local token = {}
                    answers[button], button.Text = token, text
                    task.delay(1.6, function() if answers[button] == token and button.Parent then button.Text = ownWords[button] end end)
                end
                row(10, "NewName", "Name this look", "Save", function(input, button)
                    local paint = Looks.Current.paint.Window
                    local name = Looks.CleanName(input.Text)
                    if name == "" then
                        name = Looks.FreeName(paint and Looks.Describe(paint.stops) or "Look")
                    elseif name == Looks.DEFAULT_NAME or rawget(Themes, name) then
                        name = Looks.FreeName(name)
                    end
                    local entry = Looks.Find(name)
                    if entry then
                        entry.look = Looks.Copy(Looks.Current)
                    elseif #Looks.Saved >= 24 then
                        return answer(button, "Full, delete one")
                    else
                        table.insert(Looks.Saved, 1, { name = name, look = Looks.Copy(Looks.Current) })
                    end
                    input.Text = ""
                    Looks.Relist()
                    Looks.Save()
                    pageRender(true)
                    answer(button, "Saved")
                end)
                row(50, "MyCode", "Share this look with a code", "Copy my code", function(input, button)
                    local code = Looks.Encode(Looks.Current)
                    local copy = typeof(setclipboard) == "function" and setclipboard or typeof(toclipboard) == "function" and toclipboard
                    if copy and pcall(copy, code) then
                        answer(button, "Copied")
                    else
                        input.Text = code -- no clipboard here: the code is there to select
                    end
                end)
                row(90, "Paste", "Paste a friend's code here", "Use it", function(input, button)
                    local look = Looks.Decode(input.Text)
                    if not look then return answer(button, "Not a code") end
                    remember()
                    input.Text = ""
                    look.mine = true
                    wear(look)
                    answer(button, "Done")
                end)

                pageRender = function(restart)
                    if not restart then return end
                    for _, inst in ipairs(shown) do inst:Destroy() end
                    table.clear(shown)
                    mini({ name = "Now", look = Looks.Current }, 0, 146)
                    for i, entry in ipairs(Looks.Saved) do mini(entry, i, 146) end
                    frame.CanvasSize = UDim2.fromOffset(0, 146 + math.ceil((#Looks.Saved + 1) / 2) * (tileHeight + 34) + 6)
                end
                pageRender(true)
            end

            -------------------------------------------------------------------------------------------
            -- Head, foot and the page between them
            -------------------------------------------------------------------------------------------
            local tabLens, tabLabels, leavePage = nil, {}, nil

            local SHUT = TweenInfo.new(0.06)
            -- Roblox clips nothing that is turned, so the arrow on the Paint page must not travel with it.
            local function fadeArrow(page, clear, info)
                local arrow = page:FindFirstChild("Arrow", true)
                for _, line in ipairs(arrow and arrow:GetChildren() or {}) do
                    if info then Tween(line, info, { BackgroundTransparency = clear }) else line.BackgroundTransparency = clear end
                end
            end
            -- Binds a color and runs over to it, instead of jumping.
            local function ease(inst, property, token)
                local from = inst[property]
                Themed(inst, { [property] = token })
                local to = inst[property]
                if from == to then return end
                inst[property] = from
                Tween(inst, Motion.Hover, { [property] = to })
            end

            function show(index, part, instant)
                if typeof(index) == "string" then
                    for i, page in ipairs(PAGES) do
                        if page.Name == index then index = i end
                    end
                end
                if not PAGES[index] then index = 1 end
                if part and Looks.PartNamed[part] then lastPart = part end
                if index == 1 then W:ClosePopup() end
                if leavePage then leavePage() end
                leavePage, pageRender = nil, nil
                -- The pages lie side by side like their tabs: the old one leaves the way the new one comes from.
                local way = current and index < current and -1 or 1
                if pageFrame then
                    local old = pageFrame
                    if instant then
                        old:Destroy()
                    else
                        old.Interactable, old.ScrollingEnabled = false, false
                        fadeArrow(old, 1, SHUT)
                        Tween(old, Motion.Slide, { Position = UDim2.new(-way, 0, 0, old.Position.Y.Offset) })
                        task.delay(Motion.Slide.Time, function() old:Destroy() end)
                    end
                end
                current, lastPage = index, index
                moveRing(nil)
                local top = box.header + box.tabs + 8
                local height = box.height - top - 58
                pageFrame = New("ScrollingFrame", {
                    Name = "Page", BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(0, top), Size = UDim2.new(1, 0, 0, height),
                    CanvasSize = UDim2.new(), AutomaticCanvasSize = index ~= 5 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None, ScrollingDirection = Enum.ScrollingDirection.Y,
                    ScrollingEnabled = index ~= 1, ScrollBarThickness = index ~= 1 and 3 or 0, ScrollBarImageTransparency = 0.5, ZIndex = 5,
                }, Body)
                Themed(pageFrame, { ScrollBarImageColor3 = "Accent" })
                leavePage = build[index](pageFrame, height)
                if not instant then
                    pageFrame.Position = UDim2.new(way, 0, 0, top)
                    local arrived = pageFrame
                    fadeArrow(arrived, 1)
                    task.delay(Motion.Slide.Time * 0.7, function() if arrived.Parent then fadeArrow(arrived, 0, Motion.Hover) end end)
                    Tween(pageFrame, Motion.Slide, { Position = UDim2.fromOffset(0, top) })
                end
                for i, tab in ipairs(tabLabels) do
                    local on = i == index
                    if tab.Icon then ease(tab.Icon, tab.Icon:IsA("TextLabel") and "TextColor3" or "ImageColor3", on and "Accent" or "Glyph") end
                    if tab.Label then ease(tab.Label, "TextColor3", on and "TextPrimary" or "TextMuted") end
                end
                tabLens:SetTarget(CUSTOMIZE_PAD + (index - 1) * tabLens.length)
                if instant then tabLens:Snap() end
            end

            local function buildFrame()
                Head:ClearAllChildren()
                Foot:ClearAllChildren()
                table.clear(tabLabels)
                local side = box.kind == "side"
                local function cross(x, y)
                    local close = New("TextButton", {
                        Name = "Close", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(36, 36), ZIndex = 9,
                    }, Head)
                    for _, turn in ipairs({ 45, -45 }) do
                        local bar = Themed(New("Frame", {
                            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 2), Rotation = turn, BorderSizePixel = 0, ZIndex = 9,
                        }, close), { BackgroundColor3 = "TextPrimary" })
                        Corner(bar, 1)
                    end
                    close.MouseButton1Click:Connect(function() W.Customizing.Close() end)
                end
                if box.header > 0 then
                    words(Head, "Customize", 20, CUSTOMIZE_PAD + 4, 12, 240, "TextPrimary", { Bold = true, Height = 24 })
                    words(Head, "Tap any part of your menu to paint it", 12, CUSTOMIZE_PAD + 4, 36, 320, "TextMuted", { Height = 16 })
                    cross(box.width - CUSTOMIZE_PAD - 14, 28)
                elseif side then
                    cross(box.width - CUSTOMIZE_PAD - 12, 26)
                end
                local room = box.width - CUSTOMIZE_PAD * 2 - (side and 40 or 0)
                local each = room / #PAGES
                local y, high = box.header + (box.header > 0 and 0 or 8), box.tabs - (box.header > 0 and 0 or 8)
                local track = New("Frame", {
                    Name = "Lens", BackgroundTransparency = 1, Position = UDim2.fromOffset(CUSTOMIZE_PAD, y), Size = UDim2.fromOffset(each, high), ZIndex = 5,
                }, Head)
                local lensBody, lensEdge = GlassLens(track, L.TabRadius, 5)
                tabLens = LiquidMover(track, lensBody, {
                    Axis = "X", Width = each, Stiffness = 260, Damping = 0.8, MaxStretch = 26, StretchPerSpeed = 0.04, Squash = 3, PressX = 4, PressY = 2,
                    FlareRest = 0.62, FlarePeak = 0.24,
                }, lensEdge)
                for i, page in ipairs(PAGES) do
                    local button = New("TextButton", {
                        Name = page.Name, Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(CUSTOMIZE_PAD + (i - 1) * each, y), Size = UDim2.fromOffset(each, high), ZIndex = 8,
                    }, Head)
                    -- The Fonts page shows the font itself.
                    local tab = { Icon = page.Icon and icon(button, page.Icon, 19, 9, "Glyph") }
                    if not page.Icon then
                        tab.Icon = words(button, "Aa", 16, 0, 0, 40, "Glyph", { Align = Enum.TextXAlignment.Center, Bold = true, Height = 20, Z = 9 })
                        tab.Icon.AnchorPoint = Vector2.new(0.5, 0.5)
                    end
                    if tab.Icon then tab.Icon.Position = UDim2.new(0.5, 0, side and 0.5 or 0, side and 0 or 17) end
                    if not (side and tab.Icon) then
                        tab.Label = words(button, page.Name, 12, 0, 0, each, "TextMuted", { Align = Enum.TextXAlignment.Center, Bold = true, Z = 9 })
                        tab.Label.Position = tab.Icon and UDim2.fromOffset(0, high - 21) or UDim2.new(0, 0, 0.5, -9)
                    end
                    tabLabels[i] = tab
                    button.MouseButton1Down:Connect(function() tabLens:SetPressed(true) end)
                    button.MouseButton1Up:Connect(function() tabLens:SetPressed(false) end)
                    button.MouseLeave:Connect(function() tabLens:SetPressed(false) end)
                    button.MouseButton1Click:Connect(function()
                        if current == i then return end
                        playSound("Tab")
                        show(i)
                    end)
                end

                link(Foot, "Undo", 13, CUSTOMIZE_PAD + 4, 8, 44, "TextPrimary", function()
                    local before = table.remove(undo)
                    if before then wear(before) end
                end, { Height = 36 })
                link(Foot, "Surprise me", 13, CUSTOMIZE_PAD + 60, 8, 104, "TextPrimary", function()
                    remember()
                    local look = Looks.Copy(Looks.Current)
                    look.name, look.mine = nil, true
                    local hue, turn = math.random(), (math.random() < 0.5 and -1 or 1) * (0.06 + math.random() * 0.14)
                    local bright = math.random() < 0.2
                    local sat, value = bright and 0.12 + math.random() * 0.2 or 0.55 + math.random() * 0.4, bright and 0.97 or 0.4 + math.random() * 0.6
                    local spark = (hue + 0.42 + math.random() * 0.2) % 1
                    look.paint = {
                        Window = { angle = 45 * math.random(0, 7), stops = {
                            { color = Color3.fromHSV(hue, sat, value), position = 0 }, { color = Color3.fromHSV((hue + turn) % 1, sat, value * 0.92), position = 1 },
                        } },
                        Accent = { angle = 0, stops = {
                            { color = Color3.fromHSV(spark, bright and 0.85 or 0.62, bright and 0.8 or 1), position = 0 },
                            { color = Color3.fromHSV((spark + 0.07) % 1, bright and 0.75 or 0.5, bright and 0.92 or 1), position = 1 },
                        } },
                    }
                    wear(look)
                end, { Height = 36 })
                local done = Themed(New("TextButton", {
                    Name = "Done", Text = "Done", TextSize = 14, AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = WHITE,
                    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -CUSTOMIZE_PAD, 0, 6), Size = UDim2.fromOffset(124, 38), ZIndex = 8,
                }, Foot), { FontFace = function() return Fonts.Bold end })
                done.Text = ""
                Shape.Corner(done, 12, "ButtonCorner", 9)
                Looks.Hairline(done)
                Themed(New("UIGradient", {}, done), { Color = accentSequence })
                words(done, "Done", 14, 0, 0, 124, onAccent, { Bold = true, Align = Enum.TextXAlignment.Center, Height = 38, Z = 9 })
                done.MouseButton1Click:Connect(function()
                    playSound("Close")
                    W.Customizing.Close()
                end)
            end

            -------------------------------------------------------------------------------------------
            -- Where the window and the editor go
            -------------------------------------------------------------------------------------------
            function place(instant)
                local screen, top = screenArea(), screenTop()
                local wide, tall = Holder.Size.X.Offset, Holder.Size.Y.Offset
                local paneHeight = math.clamp(tall, 560, 640)
                local fit = math.min(1, screen.X * 0.96 / (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH), screen.Y * L.ViewportFill / math.max(tall, paneHeight)) * Library.DPIScale
                local touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
                local spot, menu, scale
                if fit >= (touch and 0.78 or 0.6) then
                    local left = (screen.X - (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH) * fit) / 2
                    spot = { kind = "wide", width = CUSTOMIZE_WIDTH, height = paneHeight, header = 60, tabs = 50, scale = fit,
                        at = Vector2.new(left + (wide + CUSTOMIZE_GAP + CUSTOMIZE_WIDTH / 2) * fit, screen.Y / 2) }
                    menu, scale = Vector2.new(left + wide * fit / 2, screen.Y / 2), fit
                elseif screen.X > screen.Y then
                    local width, height = math.clamp(math.floor(screen.X * 0.45), 300, 400), math.min(screen.Y - 24, 560)
                    local roomX, roomY = screen.X - width - 36, screen.Y - top - 12
                    spot = { kind = "side", width = width, height = height, header = 0, tabs = 46, scale = 1, at = Vector2.new(screen.X - 12 - width / 2, screen.Y / 2) }
                    scale = math.min(roomX / wide, roomY / tall)
                    menu = Vector2.new(12 + roomX / 2, top + roomY / 2)
                else
                    local width, height = math.min(screen.X - 16, 460), math.clamp(math.floor(screen.Y * 0.56), 380, 520)
                    local roomY = screen.Y - top - height - 24
                    spot = { kind = "tall", width = width, height = height, header = 0, tabs = 58, scale = 1, at = Vector2.new(screen.X / 2, screen.Y - 8 - height / 2) }
                    scale = math.min((screen.X - 20) / wide, roomY / tall)
                    menu = Vector2.new(screen.X / 2, top + 4 + roomY / 2)
                end
                local reshaped = not box or box.kind ~= spot.kind or box.width ~= spot.width or box.height ~= spot.height
                box = spot
                Pane.Size = UDim2.fromOffset(spot.width, spot.height)
                local goal = { Position = UDim2.fromOffset(menu.X, menu.Y) }
                if instant then
                    Holder.Position, Scale.Scale = goal.Position, scale
                    Pane.Position, PaneScale.Scale = UDim2.fromOffset(spot.at.X, spot.at.Y), spot.scale
                else
                    Tween(Holder, Motion.Settle, goal)
                    Tween(Scale, Motion.Settle, { Scale = scale })
                    local from = spot.kind == "tall" and Vector2.new(0, 60) or Vector2.new(60, 0)
                    Pane.Position, PaneScale.Scale = UDim2.fromOffset(spot.at.X + from.X, spot.at.Y + from.Y), spot.scale * 0.94
                    Tween(Pane, Motion.Settle, { Position = UDim2.fromOffset(spot.at.X, spot.at.Y) })
                    Tween(PaneScale, Motion.Settle, { Scale = spot.scale })
                end
                if reshaped then
                    buildFrame()
                    show(current or lastPage, nil, true)
                end
            end

            W.Customizing = {
                Place = function(instant)
                    place(instant)
                    if ringTarget then task.defer(function() if not closed then moveRing(ringTarget) end end) end
                end,
                Show = show,
                Refresh = function() if pageRender then pageRender(true) end end,
                Corner = function(radius)
                    material.Corner.CornerRadius, sheenCorner.CornerRadius = UDim.new(0, radius), UDim.new(0, radius)
                    material.Specular.Size = UDim2.new(1, -radius * 4, 0, 1)
                    material.Edge.SliceScale = math.max(radius, 1) / L.SliceBaseRadius
                end,
                Close = function(instant)
                    if closed then return end
                    closed = true
                    W.Customizing, pageRender = nil, nil
                    if step then -- closed in the middle of a drag
                        step:Disconnect()
                        step = nil
                        repaint()
                    end
                    if leavePage then leavePage() end
                    for _, connection in ipairs(connections) do connection:Disconnect() end
                    if saveToken then
                        saveToken = nil
                        Looks.Save()
                    end
                    Cover:Destroy()
                    Ring:Destroy()
                    local scale = W:FitScale()
                    local back = W.Phone and W.RestAt or W.KeepInReach(home, scale) -- the screen may have changed since
                    if instant then
                        W.CustomizeHome = nil
                        Tween(Holder, TweenInfo.new(0), { Position = back })
                        Tween(Scale, TweenInfo.new(0), { Scale = scale })
                        Holder.Position, Scale.Scale = back, scale
                        Pane:Destroy()
                        return
                    end
                    task.delay(Motion.Settle.Time, function()
                        if not W.Customizing then W.CustomizeHome = nil end
                    end)
                    W.GoingHome = Tween(Holder, Motion.Settle, { Position = back })
                    Tween(Scale, Motion.Settle, { Scale = scale })
                    Tween(PaneScale, Motion.Outro, { Scale = PaneScale.Scale * 0.9 })
                    Tween(Pane, Motion.Outro, { Position = Pane.Position + (box.kind == "tall" and UDim2.fromOffset(0, box.height + 40) or UDim2.fromOffset(box.width + 60, 0)) })
                    task.delay(Motion.Outro.Time, function() Pane:Destroy() end)
                end,
            }
            current = PAGES[page] and page or nil
            if typeof(page) == "string" then
                for i, entry in ipairs(PAGES) do
                    if entry.Name == page then current = i end
                end
            end
            if part and Looks.PartNamed[part] then lastPart = part end
            playSound("Open")
            place(false)
            -- The ring waits until the window has arrived.
            Ring.Visible = false
            task.delay(Motion.Settle.Time, function()
                if not closed and current == 1 then moveRing(findTarget(lastPart)) end
            end)
        end
    end
end

-- The header button's mark: the palette from the icon picture, or three dabs where there is no picture.
local function CustomizeGlyph(parent, zIndex)
    local spot = sheetIcon("palette", "")
    if spot then
        return Themed(New("ImageLabel", {
            Name = "Glyph", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(17, 17),
            BackgroundTransparency = 1, Image = sheet(), ImageRectOffset = spot, ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL), ZIndex = zIndex,
        }, parent), { ImageColor3 = "TextPrimary" })
    end
    for i = -1, 1 do
        Corner(Themed(New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, i * 6, 0.5, i == 0 and -3 or 2), Size = UDim2.fromOffset(5, 5), BorderSizePixel = 0, ZIndex = zIndex,
        }, parent), { BackgroundColor3 = i == 0 and "TextPrimary" or "Accent" }), 3)
    end
    return nil
end

-- Opens the editor on a page ("Paint", "Glass", "Shape", "Extras" or "Looks") and, for Paint, on a part.
function Library:OpenCustomize(page, part)
    local W = self.Window and self.Window._W
    if W and W.OpenCustomize then W.OpenCustomize(page, part) end
end

function Library:CloseCustomize()
    local W = self.Window and self.Window._W
    if W and W.Customizing then W.Customizing.Close() end
end

-------------------------------------------------------------------------------------------------------
-- AddPalette: the accent's gradient as a bar in a card. It opens the Customize editor on the accent, which
-- took over from the gradient editor this call used to open.
-------------------------------------------------------------------------------------------------------
function Container:AddPalette(idx, info)
    info = info or {}
    local W, order, visible, holder = self.W, self:NextOrder(), true, nil
    local Palette = self:Control({ Type = "Palette", Text = info.Text or "Accent Gradient" })

    self:Mount(function()
        holder = New("Frame", {
            Name = "Palette",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 46),
            LayoutOrder = order,
            Visible = visible,
        })
        Themed(Text(holder, {
            Name = "Label",
            Text = Palette.Text,
            FontFace = FONT_MEDIUM,
            TextSize = 13,
            Size = UDim2.new(1, 0, 0, 18),
        }), { TextColor3 = "TextSecondary" })
        local ramp = New("TextButton", {
            Name = "Ramp",
            Text = "",
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 20),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
            ZIndex = 2,
        }, holder)
        Shape.Bind(New("UICorner", {}, ramp), sliderCorner)
        Themed(New("UIGradient", {}, ramp), { Color = accentSequence })
        local rim = Themed(Shape.Border(ramp, 0.6), { Color = "Rim" })
        ramp.MouseEnter:Connect(function()
            Tween(rim, Motion.Hover, { Transparency = 0.25 })
            playSound("Hover")
        end)
        ramp.MouseLeave:Connect(function() Tween(rim, Motion.Leave, { Transparency = 0.6 }) end)
        ramp.MouseButton1Click:Connect(function() Palette:Open() end)
        bindTooltip(W, ramp, function() return info.Tooltip or "Change the accent" end)
        holder.Parent = self.Frame
    end)

    function Palette:Open() Library:OpenCustomize("Paint", "Accent") end
    function Palette:SetVisible(value)
        visible = value
        if holder then holder.Visible = value end
    end
    if idx then Library.Options[idx] = Palette end
    return Palette
end
