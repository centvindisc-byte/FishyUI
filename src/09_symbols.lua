-------------------------------------------------------------------------------------------------------
-- Symbols: the few icons the library itself uses, and the row of pixels a notification counts down with.
-- One small picture again (tools/art/symbols.py draws it), written next to the pixel sheet.
-------------------------------------------------------------------------------------------------------
local TIMER_CELLS, TIMER_CELL, Symbol, PixelTimer
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local SYMBOL_PNG = "iVBORw0KGgoAAAANSUhEUgAAAhwAAAAwAgMAAAAnYUuLAAAADFBMVEX////////////////1pQ5zAAAABHRSTlMAWqr/q1J2EgAABAdJREFUeNrtmL9v5EQUxz/jdeLdbBEj5aQcnNgt0kCzIFFn5yT+AIrLSVClSIFEs/8AWZOKjqW/Is1Jp70mxdFdtEOkQ6IzQqIhxUqAbpFSuNgQZ+P4UYyd/ZF0NneRyJM8Hn+tsb+e+b437xnu7M4K2b1HeW/ps+vYG7NlkZ7tqUGqFzHc//j1jXHWGYiktlcXGS5iK3Je0gudfr/f7/eDBbh7ac+ePP1CQgv9/dXlAqYGVzOz3FvuFfpwERGR8QIskt2OoWVvilbpAubJRT6yNW7EBWaDpu1UF/Dzj+wMbX8Lv9YsZOTjYB5bnyw9WLEjfPxCWtm1p8P8uq4BKtGqAbAzMNBAJYJVM491Q9TAirc9biVFeBzO0YFWAFAPvSFAJQZoGcAL7TGLpUArLGVdFq1nANaiZA2gOgI4bgJEkMxjTgoc+wAcP3k9KsSjHrx43xleAZsGoBmkLoA7BIj9PFL4FqsYYh9UDMRrAJx2Js1CPNyHn77z0M+B2pld7aPuK4CmcbQKpDrLo2lwfaQK1RMgLSeUHS7r7Zrq5frIVvvSC7sAbauUBFgNwImANjgBJFA3kC1W0SgGE7N/Jp0reXQAnAs4CIA2ycZ6hJkd04Y0AJMHdVMOj/lrKw8Vw9D646S23UFlSzK7naicgiohnjrAmtJWavpKHtUhJE1AkL1dgwF8A+ICAkpfm4YPdu5/WYzHh8u9ZwDOC9g4xrpt5gca9s/sJ/sGJKO73LOYnj6pWDydW5daLg+awXU/0ABLNzyjXZI+fpp0HgGkRzqTB20D8soKYLtm52ET4JupLgUSf/qkiCgpxiMREwHQ6WXyoMvFAUdWjrt7GkC1AX7Uc8N9QNnX//7k9bOS9pf6OIseTpzvNJt440bIS/DGAI0QNu0+8xIqY7KmqLlAH3gMcFbL5KFisI6rcI9HPhrcE4ATP/dTNEiVLKiWwENt5SJMjzJ5VCOwjhvpo85k30nAPd0CHB8ibQAngdQBNqJy4roSEdG7du/OkjCDF1IZQ8OQpx42b4ugYagYKpHNPxgE5fCYyT/qYeaJGi9EJVAfgm09yyOcxWjEeFnyXO95w2L6mNo/2TbT3mPSQRTE6wAbQzh/DMDzWYyR17+XrAPwyc5362XmhTMXX8/lgNONZYqpgcj3Nnlux8Xywrad7+QGHodANwDncqGmmGIrck43KCM/valu6NqaJpmvG9i5f62WwLUxpWh+6vLHcwB+m0UPrAucAiPv6Q9Pf7Hw5+/uwQKWwKhZRjy9yaa+MVtDMkiv1ZoAqoQAom6Gt3LfgPf+5K8HWc74c1ZtzWAA2vAGbPqPQem3+N/hzv7X1hUZ34IGEUluQePckmW543FLeQQQ8/ab22L/AjOGnGRmZ3AhAAAAAElFTkSuQmCC"
local SYMBOL_FILE = THEME_FILE_FOLDER .. "/symbols1.png"
local SYMBOLS = { "keyboard", "check", "triangle-alert", "circle-x", "bell", "info", "search", "grip" }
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
