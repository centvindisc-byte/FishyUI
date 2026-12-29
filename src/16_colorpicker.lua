-------------------------------------------------------------------------------------------------------
-- ColorPicker: a glossy colour orb. It opens a glass panel with a saturation/brightness field, a hue
-- rail, an optional transparency rail, all cut into the same squares as Customize's, and a hex field; the orb
-- previews the colour live.
-------------------------------------------------------------------------------------------------------
local hueSequence
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local PICKER_WIDTH = 232
local PICKER_INNER = PICKER_WIDTH - 24
local PICKER_FIELD_HEIGHT = 143 -- 16 by 11 cells
local RAIL = 16
local CURSOR = 13 -- half of the field's cursor, which stays inside the field

function hueSequence()
    local keypoints = {}
    for i = 0, 6 do
        table.insert(keypoints, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)))
    end
    return ColorSequence.new(keypoints)
end

local function railThumb(parent)
    local thumb = GlassKnob(parent, 14, 4, 6)
    thumb.Size, thumb.Position = UDim2.fromOffset(8, 14), UDim2.fromScale(0, 0.5)
    return thumb
end

-- What is held grows a little under the finger.
local function handle(region, thumb, where, onMove, edge)
    local scale = New("UIScale", { Scale = 1 }, thumb)
    gesture(region, function(x, y)
        Tween(scale, Motion.Enter, { Scale = 1.2 })
        return where()
    end, onMove, function() Tween(scale, Motion.Leave, { Scale = 1 }) end, edge)
end

Elements.ColorPicker = function(container, parent, idx, info)
    info = info or {}
    local W = container.W
    local ColorPicker = container:Control({
        Type = "ColorPicker",
        Value = info.Default or Color3.new(1, 1, 1),
        Transparency = info.Transparency or 0,
        Title = info.Title or parent.Text or tostring(idx),
    }, idx, info, Library.Options, parent)
    local hasAlpha = info.Transparency ~= nil
    function ColorPicker:SetHSVFromRGB(color) self.Hue, self.Sat, self.Vib = color:ToHSV() end
    ColorPicker:SetHSVFromRGB(ColorPicker.Value)

    local orbButton, orb, openPanel -- the orb is built with its tab
    container:Mount(function()
        orbButton = New("TextButton", {
            Name = "ColorOrb",
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(22, Library.IsMobile and 28 or 22),
            LayoutOrder = 600,
            ZIndex = 4,
        }, parent:_strip())
        orb = New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(20, 20), -- as big as a check box, and as far to the right
            BackgroundColor3 = ColorPicker.Value,
            ZIndex = 4,
        }, orbButton)
        Corner(orb, 6)
        Themed(New("UIStroke", { Thickness = 1.5, Transparency = 0.35 }, orb), { Color = "Rim" })
        New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(214, 214, 222)) }, orb)
        local orbScale = New("UIScale", { Scale = 1 }, orb)
        orbButton.MouseEnter:Connect(function() Tween(orbScale, Motion.Enter, { Scale = 1.12 }) end)
        orbButton.MouseLeave:Connect(function() Tween(orbScale, Motion.Leave, { Scale = 1 }) end)
        orb.BackgroundTransparency = ColorPicker.Transparency
        orbButton.MouseButton1Click:Connect(function() openPanel() end)
        ColorPicker.Holder = orbButton
    end, ColorPicker)

    local panelRefs -- live widgets while the panel is open

    local function render()
        if not orb then return end
        local hue, clear = ColorPicker.Hue, ColorPicker.Transparency
        orb.BackgroundColor3 = ColorPicker.Value
        orb.BackgroundTransparency = clear
        if not panelRefs then return end
        panelRefs.Field.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
        panelRefs.Cursor.Color.BackgroundColor3 = ColorPicker.Value
        panelRefs.Cursor.Position = UDim2.new(ColorPicker.Sat, CURSOR - CURSOR * 2 * ColorPicker.Sat, 1 - ColorPicker.Vib, CURSOR * 2 * ColorPicker.Vib - CURSOR)
        panelRefs.HueThumb.Position = UDim2.new(hue, 7 - 14 * hue, 0.5, 0)
        panelRefs.Preview.BackgroundColor3 = ColorPicker.Value
        if panelRefs.AlphaThumb then
            panelRefs.AlphaThumb.Position = UDim2.new(clear, 7 - 14 * clear, 0.5, 0)
            panelRefs.AlphaGradient.Color = ColorSequence.new(ColorPicker.Value)
        end
        if not panelRefs.Hex:IsFocused() then
            panelRefs.Hex.Text = "#" .. ColorPicker.Value:ToHex():upper()
        end
    end

    function ColorPicker:Display() -- after a script has set Hue, Sat or Vib itself
        ColorPicker.Value = Color3.fromHSV(ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib)
        render()
    end
    function ColorPicker:Update()
        ColorPicker:Display()
        changed(ColorPicker)
    end

    function openPanel()
        container.Host:Build()
        if not (orbButton and orbButton.Parent) then return end -- gone, with the card it was in
        W:ClosePopup() -- its own too, when it is opened twice
        local height = 12 + 18 + 8 + PICKER_FIELD_HEIGHT + 12 + RAIL + (hasAlpha and RAIL + 8 or 0) + 12 + 30 + 12
        local panel = New("Frame", { Name = "ColorPanel", Size = UDim2.fromOffset(PICKER_WIDTH, 0), ClipsDescendants = true }, nil)
        PopupMaterial(panel, 12, 30)
        W:PlacePopup(panel, orbButton, 8, height)

        Themed(Text(panel, {
            Text = ColorPicker.Title,
            TextSize = 13,
            Position = UDim2.fromOffset(12, 10),
            Size = UDim2.new(1, -42, 0, 18),
            ZIndex = 2,
        }), { TextColor3 = "TextPrimary" })
        PopupClose(panel, W)

        local y = 38
        local field = New("Frame", {
            Position = UDim2.fromOffset(12, y),
            Size = UDim2.fromOffset(PICKER_INNER, PICKER_FIELD_HEIGHT),
            ZIndex = 2,
        }, panel)
        Corner(field, 8)
        local whiteWash = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3 }, field)
        Corner(whiteWash, 8)
        New("UIGradient", { Transparency = NumberSequence.new(0, 1) }, whiteWash)
        local blackWash = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 4 }, field)
        Corner(blackWash, 8)
        New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, blackWash)
        Looks.Cells(field, 16, 11, 5, 8)
        local cursor = GlassKnob(field, CURSOR * 2, 9, 6)
        Corner(New("Frame", { Name = "Color", Position = UDim2.fromOffset(3, 3), Size = UDim2.new(1, -6, 1, -6), ZIndex = 6 }, cursor), 6)
        y += PICKER_FIELD_HEIGHT + 12

        local hueRail = New("Frame", {
            Position = UDim2.fromOffset(12, y),
            Size = UDim2.fromOffset(PICKER_INNER, RAIL),
            BackgroundColor3 = Color3.new(1, 1, 1),
            ZIndex = 2,
        }, panel)
        Corner(hueRail, 7)
        New("UIGradient", { Color = hueSequence() }, hueRail)
        Looks.Cells(hueRail, 26, 2, 3, 7)
        local hueThumb = railThumb(hueRail)
        y += RAIL + 8

        local alphaThumb, alphaGradient
        if hasAlpha then
            local alphaRail = New("Frame", {
                Position = UDim2.fromOffset(12, y),
                Size = UDim2.fromOffset(PICKER_INNER, RAIL),
                ZIndex = 2,
            }, panel)
            FieldMaterial(alphaRail, 7)
            local alphaFill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3 }, alphaRail)
            Corner(alphaFill, 7)
            alphaGradient = New("UIGradient", { Color = ColorSequence.new(ColorPicker.Value), Transparency = NumberSequence.new(0, 1) }, alphaFill)
            Looks.Cells(alphaFill, 26, 2, 4, 7)
            alphaThumb = railThumb(alphaRail)
            handle(alphaRail, alphaThumb, function() return ColorPicker.Transparency end, function(x)
                ColorPicker.Transparency = x
                task.spawn(ColorPicker.Update, ColorPicker)
            end, 7)
            y += RAIL + 8
        end
        y += 4

        local preview = New("Frame", {
            Position = UDim2.fromOffset(12, y),
            Size = UDim2.fromOffset(30, 30),
            BackgroundColor3 = ColorPicker.Value,
            ZIndex = 2,
        }, panel)
        Corner(preview, 8)
        Themed(New("UIStroke", { Transparency = 0.4 }, preview), { Color = "Rim" })
        local hexWell = New("Frame", {
            Position = UDim2.fromOffset(50, y),
            Size = UDim2.fromOffset(PICKER_INNER - 38, 30),
            ZIndex = 2,
        }, panel)
        FieldMaterial(hexWell, 8)
        local hex = Themed(New("TextBox", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(10, 0),
            Size = UDim2.new(1, -20, 1, 0),
            FontFace = FONT_MONO,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false,
            ZIndex = 3,
        }, hexWell), { TextColor3 = "TextPrimary" })
        hex.FocusLost:Connect(function()
            local ok, color = pcall(Color3.fromHex, (hex.Text:gsub("#", "")))
            if ok and color then
                task.spawn(ColorPicker.SetValueRGB, ColorPicker, color)
            else
                render()
            end
        end)

        panelRefs = {
            Field = field, Cursor = cursor, HueThumb = hueThumb, Preview = preview,
            AlphaThumb = alphaThumb, AlphaGradient = alphaGradient, Hex = hex,
        }
        handle(field, cursor, function() return ColorPicker.Sat, 1 - ColorPicker.Vib end, function(x, fraction)
            ColorPicker.Sat, ColorPicker.Vib = x, 1 - fraction
            task.spawn(ColorPicker.Update, ColorPicker)
        end, CURSOR)
        handle(hueRail, hueThumb, function() return ColorPicker.Hue end, function(x)
            ColorPicker.Hue = x
            task.spawn(ColorPicker.Update, ColorPicker)
        end, 7)
        render()

        local pour = Motion.Pour(W, panel, orbButton, PICKER_WIDTH, height, true)
        W:OpenPopup(pour.Shell, function()
            panelRefs = nil
            pour.Close()
        end)
    end
    ColorPicker.Open = openPanel

    local function settle(transparency)
        if transparency then
            ColorPicker.Transparency = transparency
            hasAlpha = hasAlpha or transparency > 0
        end
        ColorPicker:Update()
    end
    function ColorPicker:SetValueRGB(color, transparency)
        ColorPicker:SetHSVFromRGB(color)
        settle(transparency)
    end
    -- { hue, saturation, brightness }, or a Color3
    function ColorPicker:SetValue(hsv, transparency)
        if typeof(hsv) == "Color3" then return ColorPicker:SetValueRGB(hsv, transparency) end
        ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = hsv[1], hsv[2], hsv[3]
        settle(transparency)
    end

    function ColorPicker._shut() if panelRefs then W:ClosePopup() end end

    return ColorPicker
end
end
