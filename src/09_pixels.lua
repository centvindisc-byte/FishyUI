-------------------------------------------------------------------------------------------------------
-- Pixels: the living texture inside a slider's fill and a toggle that is on, and the tab icons.
--
-- Both come from one small picture carried in this file (tools/art/sheet.py draws it). It holds the pixel
-- field as six frames that loop, light running evenly through them, and 24 Lucide icons (ISC licence).
-- A field is a single ImageLabel; stepping it is one property write, twelve times a second, and only
-- while its control is in use. As it slows down a second one joins it for a moment. At rest nothing runs.
-------------------------------------------------------------------------------------------------------
local ICON_CELL, carriedPicture, sheet, sheetIcon, togglePixels, sliderPixels, FieldDriver, PixelField, PixelBurst
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SHEET_PNG = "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"
local SHEET_FILE = THEME_FILE_FOLDER .. "/sheet1.png"
local FIELD_WIDTH, FIELD_FRAMES, FIELD_ROW
FIELD_WIDTH, FIELD_FRAMES, FIELD_ROW, ICON_CELL = 1024, 6, 40, 40

local ICON_NAMES = {
    "house", "sprout", "scroll", "hexagon", "globe", "user", "settings", "swords", "eye", "crosshair", "zap", "coins",
    "shopping", "gift", "map", "gauge", "timer", "bug", "sparkles", "activity", "shield", "wrench", "palette", "gamepad",
}
-- What a tab is about, by the words in its name. The first match wins, so the narrower words come first.
local ICON_WORDS = {
    { "house", "home main dashboard welcome" }, { "sprout", "farm field garden plant grow harvest" }, { "scroll", "quest mission task" },
    { "hexagon", "hive honey" }, { "eye", "esp visual render wallhack see" }, { "crosshair", "aim target silent gun weapon" },
    { "swords", "combat fight kill boss mob pvp battle" }, { "shield", "defen protect safe anti" }, { "shopping", "shop store buy market sell" },
    { "gift", "reward gift code redeem event" }, { "coins", "money cash coin token currency gem" }, { "map", "teleport travel location warp" },
    { "globe", "world map server island" }, { "user", "player character local self" }, { "bug", "bee pet debug" },
    { "zap", "boost power speed exploit" }, { "timer", "timer time cooldown" }, { "gauge", "performance fps stat" },
    { "activity", "status live info log" }, { "sparkles", "auto feature egg" }, { "palette", "theme colour color appearance" },
    { "settings", "setting config option interface ui" }, { "gamepad", "game mode mini" }, { "wrench", "misc tool other util extra" },
}

local sheetImage -- the picture's content id, or false where it can't be loaded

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

-- Writes a picture next to the library's other files once and returns its content id, or false where an
-- executor can't do that.
function carriedPicture(file, data)
    local image = false
    if typeof(getcustomasset) == "function" and typeof(writefile) == "function" and typeof(isfile) == "function" then
        pcall(function()
            if not isfile(file) then
                if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder(THEME_FILE_FOLDER) then
                    makefolder(THEME_FILE_FOLDER)
                end
                writefile(file, decodeBase64(data))
            end
            local id = getcustomasset(file)
            if typeof(id) == "string" and id ~= "" then image = id end
        end)
    end
    return image
end

-- Cuts what lies behind it into glowing squares.
local CELL_FILE = THEME_FILE_FOLDER .. "/cell1.png"
local CELL_PNG = "iVBORw0KGgoAAAANSUhEUgAAACAAAAAgBAMAAACBVGfHAAAAMFBMVEX///////////////////////////////////////////////////////////////9Or7hAAAAAEHRSTlMAESIzRFVmd4iZqrvM3e7/dpUBFQAAAGlJREFUeNrdkbENgDAQA50oJUNkFAZCsBKjUDEKLR0FBUeDlE8eiR6XZ+nltwOqFdUKWPNjDoBgK+4I4uoLSDvisAcmxGJBR9RswSmRqxSoCYYL9i9Qv6+o3oIkV+FLyW4GN1QzZfhc/wZ2pjY3TCUjrwAAAABJRU5ErkJggg=="
local cellImage
function Looks.Cells(parent, columns, rows, zIndex, radius)
    if cellImage == nil then cellImage = carriedPicture(CELL_FILE, CELL_PNG) end
    if not cellImage then return end
    local cells = Themed(New("ImageLabel", {
        Name = "Cells",
        BackgroundTransparency = 1,
        Image = cellImage,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromScale(1 / columns, 1 / rows),
        Size = UDim2.fromScale(1, 1),
        ZIndex = zIndex,
    }, parent), { ImageColor3 = function() return Glass.PaneMid:Lerp(Glass.Deep, 0.72) end })
    if radius then Corner(cells, radius) end
end

function sheet()
    if sheetImage == nil then sheetImage = carriedPicture(SHEET_FILE, SHEET_PNG) end
    return sheetImage
end

-- Where on the sheet the icon for a tab is: by the icon name a script gave (a Lucide name), else by the
-- words in the tab's own name. nil when neither says anything.
function sheetIcon(given, title)
    if not sheet() then return nil end
    local index
    if typeof(given) == "string" and given ~= "" then
        local name = given:lower()
        for i, icon in ipairs(ICON_NAMES) do
            if name == "home" or name:sub(1, #icon) == icon then
                index = name == "home" and 1 or i
                break
            end
        end
    end
    if not index then
        local words = " " .. title:lower():gsub("[^%w]+", " ")
        for _, entry in ipairs(ICON_WORDS) do
            for word in entry[2]:gmatch("%S+") do
                if words:find(" " .. word, 1, true) then
                    index = table.find(ICON_NAMES, entry[1])
                    break
                end
            end
            if index then break end
        end
    end
    if not index then return nil end
    return Vector2.new((index - 1) * ICON_CELL, FIELD_FRAMES * FIELD_ROW)
end

-- The first letter of a tab's name, for a tab without an icon.
function Looks.Initial(name) return (name:match("^%s*([%z\1-\127\194-\244][\128-\191]*)") or "?"):upper() end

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
function Looks.Faint(amount) return amount + (1 - amount) * 0.4 * (Glass.Calm or 0) end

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
        BorderSizePixel = 0,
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
            self.pace += (FIELD_SPEED - self.pace) * (1 - math.exp(-dt / 0.16))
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
                if not live:Step(dt, now) then FieldDriver.live[live] = nil end
                live:Draw()
            end
            if next(FieldDriver.live) == nil then FieldDriver.Stop() end
        end)
    end

    function field:Wake(seconds)
        if Library.Unloaded or Looks.Current.still or not self.showing then return end
        self.restAt = math.max(self.restAt, os.clock() + seconds)
        start()
    end

    function field:Hold(held)
        self.held = held and not Looks.Current.still
        self.soft = true
        if held then self:Wake(0) end
    end

    -- A finger has no hover to end, so after a tap it runs for a moment.
    function field:Hover(hovered)
        if hovered and UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            self.soft = true
            return self:Wake(0.9)
        end
        self.hovered = hovered and not Looks.Current.still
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

-- A few pixels thrown off the knob when a slider reaches its top end.
function PixelBurst(knob, zIndex)
    for i = 0, 7 do
        local angle = i / 8 * math.pi * 2 + 0.3
        local bit = New("Frame", {
            Name = "Bit",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(4, 4),
            BackgroundColor3 = Glass.Accent,
            BorderSizePixel = 0,
            ZIndex = zIndex,
        }, knob)
        Tween(bit, Motion.Intro, {
            Position = UDim2.new(0.5, math.cos(angle) * (15 + i % 3 * 7), 0.5, math.sin(angle) * (12 + i % 2 * 7)),
            BackgroundTransparency = 1,
        })
        task.delay(Motion.Intro.Time, function() bit:Destroy() end)
    end
end
end
