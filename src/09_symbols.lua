-------------------------------------------------------------------------------------------------------
-- Symbols: the few icons the library itself uses, and the row of pixels a notification counts down with.
-- One small picture again (tools/art/symbols.py draws it), written next to the pixel sheet.
-------------------------------------------------------------------------------------------------------
local TIMER_CELLS, TIMER_CELL, Symbol, FoldMark, CheckMark, PixelTimer
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SYMBOL_PNG = "iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABHBJREFUeNrtmLFv20YUxn9HMaJkDWYBB1DaoNKgpV3UApmtC9A/oEMSoJ08ZCjQRf+AIyZTt6p7Bi0BAmXJkG4xdDCQAt1YFOhSDQLaIiqQgYNS0Qql63BHi6I9KJabGKgfIPL4ESS/e+97794JLu3SNrKrt9LRlS9PYu/Milp3zUgMFjKP4f7Hn69N7GCg9cKMKlqP8tiWPjqnDzr9fr/f7wc5uDM3Z08/+lqHBvr723kOE4NjzxS7xe5GE9daa60nOVhrezuGprmppVjkME+/SZ9sTmrxBt6gbgalHH70mfHQ3nfwa9lASn8erGLV2ZXrW+YJH38jrdwzp4P0uiIBCtG2AjAeGEigEMG2WsU6IWJgxNuaNJNNeBys0IFmAFAJvRFAIQZoKsALzS+LLYBmeC5xyVtXAexEyQ5AaQwwrANEkKxizgIY+gAMH74cb8SjEjz72BkdA7sKoB4sXAB3BBD7aaXwDVZQxD6IGIh3AHjdntU34uHe/OKDm34KlKcm2oedFwB15UgR6FKWR13h+ugSlF4Bi5w8ixKETWFHrq+Potwri26qDxvtuRd2AFpGKQmwHYATAS1wAkigosAGa2nbIXiRFf1ofX/MVG+q28fyaAM4b+BpALRIGtUIlX2mBYsAVFrU1eorkwZULY9G9Yw6tfIQMYyMT2flvTbChiS7nIiUglitp9My7PXsrIpvwWNHSCM1eSyP0giSOqDRD+4pFOAr0C6gQcgTbvjk7rVvAFgcStEJ7KzuB+vz+LTYfQzgPIPGEJO2Ng8k9KZmyr4CbekWuwbLyHBZT9vd4iwVfW/vDHEpp/KgHpzMAwlw5ZR3tHLXw0bVVpLGcFxdn8dPs/Yt61ArD1oK9AsjgL2y8cMuwP2lLjUk/vJNEZFNnGn5WB7tWfEMdb0ZVuziOccJ6AD7iHlHsg8iAWhJ2Df1fd+mpTDlfKtb7KUti21OnDl0grfnUZnY6uHE6UqzizephTwHbwJQC2HX8HgOhQn2sGJNu9BUJlBbr4K4QB+4Yxxq5WGmOJIgcIdjHwnuK4BXfpqnSNAlbFFdFYiVhzuEsb8uD3E7FeHi0MqjFIFJ3Egetmc9JwH39W3A8SGSCnASWDhAI8q/dGoDNG3DrLduXITWWst7Zu22TZjCCylMoKZIWw/Tt0VQUxQUhcj0HwwCzsOy/UcltJko8UJEki4QlRF4hkeYxajFeLZ5rnS90dlZrNaIf+wy03rArI0WEFcBGiM4ugPAkyzG2OtfTUyJuHH3++om/sj3hZmL/ZUecLmwLDEx0PoHk6WteLO+sGX8nZzC4wCT/848t6dYYlv6yJaITfvT0/YNHbOnSVb3Ddy9dmIvgWtqyqb9qcsfTwD4LYs+NSnwGhh7j3589IuBv/rwAeSwBMZ1gN8fvnx83pvKZW5k95DH9TqLASLa/IvidPh2mhvw0Z/8dd3W65/tbiuDAUj1bv93EPI9/u9waf9r62g9uQAHtNbJBTg4FyQslzwuKI8AYt7/4aLYv/Gcw74ZhNS5AAAAAElFTkSuQmCC"
local SYMBOL_FILE = THEME_FILE_FOLDER .. "/symbols2.png"
local SYMBOLS = { "keyboard", "check", "triangle-alert", "circle-x", "bell", "info", "search", "grip", "chevron-down", "chevron-up" }
TIMER_CELLS, TIMER_CELL = 27, 10

local symbolImage
local function symbols()
    if symbolImage == nil then symbolImage = carriedPicture(SYMBOL_FILE, SYMBOL_PNG) end
    return symbolImage
end

-- An icon by its Lucide name, from this picture or the tabs' one. `title` finds one by its words instead.
-- nil where neither has it or pictures can't be loaded.
function Symbol(parent, name, title, size, zIndex)
    local image, spot
    local place = table.find(SYMBOLS, name)
    if place then
        image, spot = symbols(), Vector2.new((place - 1) * ICON_CELL, 0)
    else
        spot = sheetIcon(name, title or "")
        image = spot and sheet()
    end
    if not image then return nil end
    return New("ImageLabel", {
        Name = "Icon", BackgroundTransparency = 1, Image = image, ImageRectOffset = spot, ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL),
        ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = zIndex,
    }, parent)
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
        return function(open) Tween(holder, Motion.Settle, { Rotation = open and -90 or 90 }) end, holder, lines, "BackgroundColor3"
    end
    mark.Position = UDim2.new(1, -16, 0.5, 0)
    Themed(mark, { ImageColor3 = color or "TextSecondary" })
    mark.ScaleType = Enum.ScaleType.Stretch
    local FLAT, turned = TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.In), false
    return function(open)
        if open == turned then return end
        turned = open
        local function face() mark.ImageRectOffset = Vector2.new((table.find(SYMBOLS, turned and "chevron-up" or "chevron-down") - 1) * ICON_CELL, 0) end
        if not Library.Toggled then return face() end
        -- It turns over: flat, then up again as its other side.
        Tween(mark, FLAT, { Size = UDim2.fromOffset(15, 1) })
        task.delay(FLAT.Time, function()
            face()
            Tween(mark, Motion.Reveal, { Size = UDim2.fromOffset(15, 15) })
        end)
    end, mark, { mark }, "ImageColor3"
end

-- A check that can be shown and hidden, for the same reason a picture where there can be one.
function CheckMark(parent, zIndex)
    local mark = Symbol(parent, "check", nil, 14, zIndex)
    if not mark then
        local _, reveal = CheckGlyph(parent, zIndex)
        return reveal
    end
    mark.Position, mark.ImageTransparency = UDim2.fromScale(0.5, 0.5), 1
    Themed(mark, { ImageColor3 = onAccent })
    return function(on, instant)
        if instant then mark.ImageTransparency = on and 0 or 1 else Tween(mark, Motion.Hover, { ImageTransparency = on and 0 or 1 }) end
    end
end

-- The row of pixels: returns the holder and a function that lights the first `count` of them.
function PixelTimer(parent, color, zIndex)
    local image = symbols()
    local holder = New("Frame", { Name = "Fuse", BackgroundTransparency = 1, Size = UDim2.fromOffset(TIMER_CELLS * TIMER_CELL, 4), ZIndex = zIndex }, parent)
    local function strip(tint, transparency)
        return New(image and "ImageLabel" or "Frame", {
            BorderSizePixel = 0,
            BackgroundColor3 = tint,
            BackgroundTransparency = image and 1 or transparency,
            Size = UDim2.fromScale(1, 1),
            ZIndex = zIndex,
        }, holder)
    end
    local empty, lit = strip(Glass.TextMuted, 0.78), strip(color, 0)
    if image then
        for _, label in ipairs({ empty, lit }) do
            label.Image, label.ImageRectOffset = image, Vector2.new(0, ICON_CELL)
            label.ImageRectSize = Vector2.new(TIMER_CELLS * TIMER_CELL * 2, 8)
        end
        empty.ImageColor3, empty.ImageTransparency, lit.ImageColor3 = Glass.TextMuted, 0.78, color
    end
    return holder, function(count)
        lit.Size = UDim2.new(0, count * TIMER_CELL, 1, 0)
        if image then lit.ImageRectSize = Vector2.new(count * TIMER_CELL * 2, 8) end
    end
end
end
