-------------------------------------------------------------------------------------------------------
-- Symbols: the few icons the library itself uses, and the row of pixels a notification counts down with.
-- One small picture again (tools/art/symbols.py draws it), written next to the pixel sheet.
-------------------------------------------------------------------------------------------------------
local TIMER_CELLS, TIMER_CELL, findIcon, Symbol, FoldMark, CheckMark, PixelTimer
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SYMBOL_PNG = "iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local SYMBOLS = { "keyboard", "check", "triangle-alert", "circle-x", "bell", "info", "search", "grip", "chevron-down", "chevron-up" }
TIMER_CELLS, TIMER_CELL = 27, 10

local function symbols() return Looks.Picture("symbols2.png", SYMBOL_PNG) end
local function symbolSpot(name)
    local place = table.find(SYMBOLS, name)
    return place and Vector2.new((place - 1) * Looks.ICON_CELL, 0)
end

-- An icon the way Obsidian describes one: { Url, ImageRectOffset, ImageRectSize }. By an asset id, else by its Lucide
-- name from the module a script gave, this picture or the tabs' one. `title` finds one by its words instead. nil
-- where nothing has it or pictures can't be loaded.
local module
function findIcon(name, title)
    local url = resolveIcon(name)
    if url then return { Url = url, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero } end
    if module and name then
        local ok, icon = pcall(module.GetAsset, name)
        if ok and icon and icon.Url then return icon end
    end
    local spot = symbolSpot(name)
    if spot then url = symbols() else url, spot = Looks.SheetIcon(name, title or "") end
    return url and { Url = url, IconName = name, ImageRectOffset = spot, ImageRectSize = Vector2.new(Looks.ICON_CELL, Looks.ICON_CELL) } or nil
end

-- `icons`: { GetAsset = function(name) }, such as Lucide's whole set. Every icon name goes to it first.
function Library:SetIconModule(icons) module = icons end

-- `icon`: what GetIcon gives, or a name.
function Library:ApplyIcon(image, icon)
    if typeof(icon) == "string" then icon = findIcon(icon) end
    icon = icon or { Url = "", ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero }
    image.Image, image.ImageRectOffset, image.ImageRectSize = icon.Url, icon.ImageRectOffset, icon.ImageRectSize
    return image
end

-- A property may be the name of a color of the look, which it then follows.
function Library:CreateIcon(icon, properties, isButton, parent)
    local image = self:ApplyIcon(New(isButton and "ImageButton" or "ImageLabel", { BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit }), icon)
    for key, value in pairs(properties or {}) do
        if typeof(value) == "function" or typeof(value) == "string" and key ~= "Name" and resolveToken(value) then Themed(image, { [key] = value }) else image[key] = value end
    end
    image.Parent = parent or image.Parent
    return image
end

function Symbol(parent, name, title, size, zIndex)
    local icon = findIcon(name, title)
    return icon and Library:CreateIcon(icon, { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = zIndex }, false, parent)
end

-- The mark of a field that opens: points down, or up while it is open. Drawn as a picture, because Roblox
-- doesn't clip anything rotated, and a mark made of two slanted lines stayed in sight below the page when its
-- card had scrolled away. Returns the function that turns it, the mark, and its parts with the property that
-- colors them.
function FoldMark(parent, zIndex, color)
    local mark = Symbol(parent, "chevron-down", nil, 15, zIndex)
    if not mark then
        local holder, lines = Chevron(parent, zIndex)
        holder.Position, holder.Rotation = UDim2.new(1, -16, 0.5, 0), 90
        for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = color or "TextSecondary" }) end
        return function(open, instant) Tween(holder, instant and Motion.Now or Motion.Move, { Rotation = open and -90 or 90 }) end, holder, lines, "BackgroundColor3"
    end
    mark.Position = UDim2.new(1, -16, 0.5, 0)
    Themed(mark, { ImageColor3 = color or "TextSecondary" })
    mark.ScaleType = Enum.ScaleType.Stretch
    local turned, turns = false, 0
    return function(open, instant)
        if open == turned then return end
        turned = open
        turns += 1
        local turn = turns
        local function face() mark.ImageRectOffset = symbolSpot(turned and "chevron-up" or "chevron-down") end
        if instant or not Library.Toggled then
            Tween(mark, Motion.Now, { Size = UDim2.fromOffset(15, 15) }) -- it may be flat, half-way over
            return face()
        end
        -- It turns over: flat, then up again as its other side.
        Tween(mark, Motion.Press, { Size = UDim2.fromOffset(15, 1) })
        task.delay(Motion.Press.Time, function()
            face()
            if turn ~= turns then return end
            Tween(mark, Motion.Move, { Size = UDim2.fromOffset(15, 15) })
        end)
    end, mark, { mark }, "ImageColor3"
end

-- A check that can be shown and hidden, for the same reason a picture where there can be one, else a short and a long
-- stroke, which turn about their middles and meet at the bottom.
function CheckMark(parent, zIndex)
    local mark = Symbol(parent, "check", nil, 14, zIndex)
    if mark then
        mark.Position, mark.ImageTransparency = UDim2.fromScale(0.5, 0.5), 1
        Themed(mark, { ImageColor3 = onAccent })
        return function(on, instant)
            if instant then mark.ImageTransparency = on and 0 or 1 else Tween(mark, Motion.Hover, { ImageTransparency = on and 0 or 1 }) end
        end
    end
    local holder = New("Frame", {
        Name = "Check",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(12, 12),
        ZIndex = zIndex,
    }, parent)
    local function stroke(x, y, turn)
        local line = Themed(New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(0, 2), Rotation = turn, ZIndex = zIndex,
        }, holder), { BackgroundColor3 = onAccent })
        Corner(line, 1)
        Turned.Add(line)
        return line
    end
    local short, long = stroke(2.9, 7.3, 45), stroke(7.3, 5.6, -50)
    local token = 0
    return function(visible, instant)
        token += 1
        local my = token
        if instant then
            short.Size = UDim2.fromOffset(visible and 4.5 or 0, 2)
            long.Size = UDim2.fromOffset(visible and 9 or 0, 2)
        elseif visible then
            Tween(short, Motion.Press, { Size = UDim2.fromOffset(4.5, 2) })
            task.delay(0.08, function()
                if my == token then Tween(long, Motion.Exit, { Size = UDim2.fromOffset(9, 2) }) end
            end)
        else
            Tween(long, Motion.Exit, { Size = UDim2.fromOffset(0, 2) })
            Tween(short, Motion.Exit, { Size = UDim2.fromOffset(0, 2) })
        end
    end
end

-- A row of small pixels as a bar. `put` is the cache its writes go through, so a bar that stays the same
-- costs nothing. Returns the function that sets it: `lit` of `cells` pixels over `width`, and how faint they are.
-- A full one ends with a pixel, not with the gap after it.
Looks.BAR_CELLS = TIMER_CELLS
function Looks.Bar(parent, zIndex, color, put)
    local image = symbols()
    local bar = New(image and "ImageLabel" or "Frame", { Name = "Bar", BackgroundTransparency = 1, ZIndex = zIndex }, parent)
    if image then bar.Image, bar.ImageRectOffset = image, Vector2.new(0, Looks.ICON_CELL) end
    Themed(bar, { [image and "ImageColor3" or "BackgroundColor3"] = color })
    return function(y, lit, cells, width, faint)
        put(bar, "Visible", lit > 0)
        put(bar, "Position", UDim2.fromOffset(0, y))
        put(bar, "Size", UDim2.fromOffset(lit * (width + 2) / cells - 2, 4))
        if image then put(bar, "ImageRectSize", Vector2.new((lit * TIMER_CELL - 2) * 2, 8)) end
        put(bar, image and "ImageTransparency" or "BackgroundTransparency", faint)
    end
end

-- The same as what a notification counts down with: returns the holder and a function that lights the first
-- `count` of them.
function PixelTimer(parent, color, zIndex)
    local wide, put = TIMER_CELLS * TIMER_CELL, PropertyCache()
    local holder = New("Frame", { Name = "Fuse", BackgroundTransparency = 1, Size = UDim2.fromOffset(wide, 4), ZIndex = zIndex }, parent)
    local empty, lit = Looks.Bar(holder, zIndex, "TextMuted", put), Looks.Bar(holder, zIndex, function() return color end, put)
    empty(0, TIMER_CELLS, TIMER_CELLS, wide - 2, 0.78)
    return holder, function(count) lit(0, count, TIMER_CELLS, wide - 2, 0) end
end
end
