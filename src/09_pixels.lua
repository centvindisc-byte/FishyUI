-------------------------------------------------------------------------------------------------------
-- Pixels: the living texture inside a slider's fill and a toggle that is on.
--
-- It comes from one small picture carried in this file (tools/art/sheet.py draws it). It holds the pixel
-- field as six frames that loop, light running evenly through them.
-- A field is a single ImageLabel; stepping it is one property write, twelve times a second, and only
-- while its control is in use. As it slows down a second one joins it for a moment. At rest nothing runs.
-------------------------------------------------------------------------------------------------------
local togglePixels, sliderPixels, FieldDriver, PixelField
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SHEET_PNG = "iVBORw0KGgoAAAANSUhEUgAABAAAAADwBAMAAABs7gu6AAAAElBMVEX///////////////////////+65XQCAAAABnRSTlMAKFB9r+sWdAwjAAAJVElEQVR42u2dS1JbSRBF63009xJYgpfAElgqpvFcSDDXd66f508SjDB2Tyqbq+uSewF1TgQBjXifirgdzluZlZkSVE3TfEm/z1/Txyyl1N+mn5Ob9GuTUmq+pN9H++w5f43zxW3+2/h5d5N+HfI9tvna+Zf0++0uvT/epp/Tr+ljIdc0X9Lvk/ztSu4dn5/zNYfb9PPlLr3f2+dD/nl0l94f5N2H/P3tLr1/y//d53s82DvUvP6W/wfqBgEgAEAAgAAAAKC6fYA2e0z1uOGBh5RSl33w6C69//M1fSyzL91mDxt+spdr4/ftTfr1I3tX96nH/HW6Sb/22QNPs28+ir9tzMPei+/emg/2z9THx/uv5D3VY9e6fmIAgkBAAIAAAAEAAEBd+wDhHyMXvrN8tXrQx9v080k87FHy2J4nD58ceezv+Tlxz8ifb+UZ7sGD8OLJfLa+Y5J7buTaPvvrmS5a3uFH5esnBiAIBAQACAAQAAAA1LUPEP5T9wOexIs2krOemcfd5rrz8Lid1L17zfvMfO1cfPTSfO5g158kZx+e1v3vwWr64x6vsr4HyZMP+T1Wla+fGIAgEBAAIABAAAAAUNc+QJd96FJq3j0nHufbX3Jt+dx85nP2oHvxtOpT+0KuXH22++TW/GwSj30onKEf7Bl6j8ild1/Tx1r8+kyeXfP6iQEIAgEBAAIABAAAAHXtA7hnXNoZ9fgszpevpb79aD51mT9/tBr3V6mr93y2+thn87KpcI9788fBSJ6rdfT+s75fyTPXtn5iAIJAQACAAAABAABAXfsA2i/vh9W3ew25+lw/c96LB9W+95qP1h514bGj7n2Xv67l1LXG3f27Pl89+cLO309kjeqxa14/MQBBICAAQACAAAAAoK59gE7OvR8sX320fnraL38vefOT1dJrDjqujTP0pZp39bGlvnat3bt0nl4/m1svP++71xbetdb1EwMQBAICAAQACAAAAOraB9C69/v02U9uL+fg1Tt6/br60lb66XXmkzcFz9sUPm9l5t7Wnr8Xn+v3HFlP/tLcv8jjrwoz/mpdPzEAQSAgAEAAgAAAAKCufYDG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"
local FIELD_WIDTH, FIELD_FRAMES, FIELD_ROW = 1024, 6, 40

local function decodeBase64(text)
    local values = {}
    for i = 1, 64 do
        values[("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"):byte(i)] = i - 1
    end
    local out = {}
    for i = 1, #text, 4 do
        local a, b, c, d = text:byte(i, i + 3)
        local bits = values[a] * 262144 + values[b] * 4096 + (values[c] or 0) * 64 + (values[d] or 0)
        local bytes = string.char(bits // 65536, bits // 256 % 256, bits % 256)
        out[#out + 1] = values[d] and bytes or bytes:sub(1, values[c] and 2 or 1)
    end
    return table.concat(out)
end

-- Writes a picture (as base64) or what a function makes next to the library's other files, once, and returns its
-- content id, or false where an executor can't do that.
local pictures = {}
function Looks.Picture(file, data)
    if pictures[file] == nil then
        pictures[file] = false
        pcall(function()
            local path = "FishyUI/" .. file
            if not isfile(path) then Looks.Write(file, typeof(data) == "function" and data() or decodeBase64(data)) end
            local id = isfile(path) and getcustomasset(path)
            if typeof(id) == "string" and id ~= "" then pictures[file] = id end
        end)
    end
    return pictures[file]
end
local function sheet() return Looks.Picture("sheet2.png", SHEET_PNG) end

-- Cuts what lies behind it into glowing squares.
local CELL_PNG = "iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
function Looks.Cells(parent, columns, rows, zIndex, radius)
    local image = Looks.Picture("cell1.png", CELL_PNG)
    if not image then return end
    local cells = Themed(New("ImageLabel", {
        Name = "Cells",
        BackgroundTransparency = 1,
        Image = image,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromScale(1 / columns, 1 / rows),
        Size = UDim2.fromScale(1, 1),
        ZIndex = zIndex,
    }, parent), { ImageColor3 = function() return Glass.PaneMid:Lerp(Glass.Deep, 0.72) end })
    if radius then Corner(cells, radius) end
end

-- The first letter of a tab's name, for a tab without an icon.
function Looks.Initial(name) return (name:match("^%s*([%z\1-\127\194-\244][\128-\191]*)") or "?"):upper() end
-- Puts a tab's icon into `icon`, or shows its first letter in `letter` where it has none.
function Looks.ShowTab(put, icon, letter, tab, name)
    local image = tab and tab.IconImage
    put(icon, "Visible", image ~= nil)
    put(letter, "Visible", image == nil)
    if not image then return put(letter, "Text", Looks.Initial(tab and tab.Name or name)) end
    for _, key in ipairs({ "Image", "ImageRectOffset", "ImageRectSize" }) do put(icon, key, image[key]) end
end

-- White cells on a dark or strong accent, deep ones on a pale accent such as Smoke's.
local function pixelColor(part)
    local paint = Looks.Painted[part] or Looks.Painted.Accent
    local accent = paint and paint.Stops[#paint.Stops].color or Glass.Accent
    if 0.2126 * accent.R + 0.7152 * accent.G + 0.0722 * accent.B > 0.85 then
        return Glass.Ink:Lerp(Glass.AccentDeep, 0.25)
    end
    return Color3.new(1, 1, 1):Lerp(accent, Glass.Calm)
end

function togglePixels() return pixelColor("Toggles") end
function sliderPixels() return pixelColor("Sliders") end

-- Every field runs at a pace of its own. Pointed at, it comes up to speed; let go of, it runs out like a wheel,
-- slower and slower, and stops exactly on a picture. While it is slow each picture melts into the next.
FieldDriver = { live = {}, connection = nil }
local FIELD_SPEED = 12 -- pictures a second
local FIELD_COAST = 0.42 -- seconds it keeps rolling, more or less

function FieldDriver.Stop()
    if FieldDriver.connection then FieldDriver.connection:Disconnect() end
    FieldDriver.connection = nil
    table.clear(FieldDriver.live)
end

-- What was pointed at is gone from the screen, so nothing will say that the pointer has left it.
function FieldDriver.Release()
    for field in pairs(FieldDriver.live) do field.hovered, field.held = false, false end
end

-- A patch of the same pixels that never moves, for a surface to fade into. `fade` is its transparency from left
-- to right. nil where pictures can't be loaded: the surface does without.
function Looks.Grain(parent, zIndex, width, height, from, fade, props)
    local image = sheet()
    if not image then return nil end
    local label = Themed(New("ImageLabel", {
        Name = "Pixels",
        BackgroundTransparency = 1,
        Image = image,
        ImageRectOffset = Vector2.new(from, 0),
        ImageRectSize = Vector2.new(width * FIELD_ROW / height, FIELD_ROW),
        Size = UDim2.fromOffset(width, height),
        ZIndex = zIndex,
    }, parent), props)
    New("UIGradient", { Transparency = fade }, label)
    return label
end
-- Pixels at both ends, clear in the middle where the words are.
Looks.ENDS = Ramp(0, 0, 0.28, 1, 0.72, 1, 1, 0)
-- How faint it is: fainter still on a look that asks for calm.
function Looks.Faint(amount) return amount + (1 - amount) * 0.4 * Glass.Calm end

-- The color of a control that is on: gray while it is locked, red where it is risky, else `color`.
function Looks.Lit(control, color)
    return function()
        if control.Disabled then return ColorSequence.new(Glass.Glyph:Lerp(Glass.Deep, 0.35)) end
        if control.Risky then return ColorSequence.new(Glass.Danger:Lerp(Color3.new(), 0.28), Glass.Danger) end
        return color()
    end
end
-- Red as words, a little toward the text's own color so it can be read on the red of a button.
function Looks.RiskyText() return Glass.Danger:Lerp(Glass.TextPrimary, 0.3) end

-- The pixels gather where the knob is: few at the start of a fill, all of them at its end.
local GATHER = Ramp(0, 0.75, 0.5, 0.3, 1, 0)

-- The field across the whole width of `parent`. :Fit(width) keeps the cells square when that width
-- changes, :Wake(seconds) lets it run for a moment, :Hover(true) and :Hold(true) keep it running until let
-- go, :Show(on) fades it in or out.
function PixelField(parent, zIndex, color, rest)
    local image = sheet()
    local label = Themed(New(image and "ImageLabel" or "Frame", {
        Name = "Pixels",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0), -- clear of the squircle's corners
        Size = UDim2.new(1, -6, 0, FIELD_ROW / 2),
        BackgroundTransparency = image and 1 or 0,
        ZIndex = zIndex,
    }, parent), { [image and "ImageColor3" or "BackgroundColor3"] = color })
    local gradient, following -- `following`: the next picture, there only while the two melt together
    if image then
        label.Image = image
        label.ImageTransparency = rest
        New("UIGradient", { Transparency = GATHER }, label)
    else
        -- No picture: soft bands of light drift along instead, cut from one gradient.
        local points = {}
        for i = 0, 8 do points[i + 1] = NumberSequenceKeypoint.new(i / 8, i % 2 == 0 and 1 or 0.55 + rest * 0.45) end
        gradient = New("UIGradient", { Transparency = NumberSequence.new(points) }, label)
    end

    local field = {
        Label = label, width = 0, height = FIELD_ROW / 2, from = 0, restAt = 0, held = false, hovered = false, soft = false,
        phase = 0, pace = 0, glow = 0, shown = 1, showing = true,
    }
    local put = PropertyCache()

    function field:Draw()
        if not image then
            put(gradient, "Offset", Vector2.new(self.phase % FIELD_FRAMES / FIELD_FRAMES * 0.25, 0))
            return
        end
        local picture = math.floor(self.phase)
        local light = (1 - rest + 0.2 * self.glow) * self.shown
        local function show(target, index, share)
            put(target, "ImageRectOffset", Vector2.new(self.from, index % FIELD_FRAMES * FIELD_ROW))
            put(target, "ImageTransparency", 1 - math.floor(math.min(1, light) * share * 40 + 0.5) / 40)
        end
        local blend = 0
        if self.soft and self.stop and self.pace < FIELD_SPEED * 0.7 then
            blend = math.clamp((self.phase - picture - 0.5) * (1 + self.pace / 3) + 0.5, 0, 1)
            if not following then
                following = label:Clone()
                following.Parent = parent
            end
            show(following, picture + 1, math.sin(blend * math.pi / 2))
        elseif following then
            following:Destroy()
            following = nil
        end
        show(label, picture, math.cos(blend * math.pi / 2))
    end

    function field:Fit(width, height)
        width = math.max(0, math.floor(width - 5.5))
        height = height or FIELD_ROW / 2
        if width == self.width and height == self.height then return end
        if height ~= self.height then label.Size = UDim2.new(1, -6, 0, height) end
        self.width, self.height = width, height
        -- The cells grow with the track. Past the end of the picture they stretch a little instead.
        if image then label.ImageRectSize = Vector2.new(math.min(width * FIELD_ROW / height, FIELD_WIDTH), FIELD_ROW) end
        if following then following.Size, following.ImageRectSize = label.Size, label.ImageRectSize end
    end

    function field:Step(dt, now)
        if self.held or self.hovered or now < self.restAt then
            self.stop = nil
            self.pace += ((self.drive or FIELD_SPEED) - self.pace) * (1 - math.exp(-dt / 0.16))
            self.phase += self.pace * dt
        else
            if not self.stop then
                -- The first whole picture that lies far enough ahead, and the brake that ends right on it.
                self.stop = math.ceil(self.phase + self.pace * FIELD_COAST)
                self.brake = (self.stop - self.phase) / math.max(self.pace, 1.5)
            end
            local left = (self.stop - self.phase) * math.exp(-dt / self.brake)
            self.phase, self.pace = self.stop - left, left / self.brake
            if left < 0.03 then self.phase, self.pace = self.stop, 0 end
        end
        self.glow += (self.pace / FIELD_SPEED - self.glow) * (1 - math.exp(-dt / 0.14))
        local want = self.showing and 1 or 0
        self.shown += (want - self.shown) * (1 - math.exp(-dt / 0.09))
        if math.abs(want - self.shown) < 0.02 then self.shown = want end
        if not self.showing and self.shown == 0 or self.pace == 0 and self.stop and self.glow < 0.02 and self.shown == want then
            self.glow, self.pace, self.soft = 0, 0, false
            self.phase = (self.stop or math.ceil(self.phase)) % FIELD_FRAMES
            self.stop = nil
            label.Visible = self.showing
            return false
        end
        return true
    end

    local function start()
        if FieldDriver.live[field] then return end
        FieldDriver.live[field] = true
        if FieldDriver.connection then return end
        FieldDriver.connection = RunService.Heartbeat:Connect(function(dt)
            dt = math.min(dt, 0.1)
            local now = os.clock()
            for live in pairs(FieldDriver.live) do
                -- One that is destroyed under the pointer never hears that it left.
                if not live.Label.Parent or not live:Step(dt, now) then FieldDriver.live[live] = nil end
                live:Draw()
            end
            if next(FieldDriver.live) == nil then FieldDriver.Stop() end
        end)
    end

    function field:Wake(seconds)
        if Library.Unloaded or Looks.Current.still or Motion.Less or not self.showing then return end
        self.restAt = math.max(self.restAt, os.clock() + seconds)
        start()
    end

    function field:Hold(held)
        self.held = held and not (Looks.Current.still or Motion.Less)
        self.soft = true
        if held then self:Wake(0) end
    end

    -- A finger has no hover to end, so after a tap it runs for a moment.
    function field:Hover(hovered)
        if hovered and UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            self.soft = true
            return self:Wake(0.9)
        end
        self.hovered = hovered and not (Looks.Current.still or Motion.Less)
        if hovered then
            self.soft = true
            self:Wake(0)
        end
    end

    function field:Show(on, instant)
        if on == self.showing and not instant then return end
        self.showing = on
        if on then label.Visible = true end
        if instant then
            self.shown = on and 1 or 0
            label.Visible = on
            self:Draw()
        else
            start()
        end
    end

    field:Draw()
    return field
end
end
