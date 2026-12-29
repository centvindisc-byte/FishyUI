-- Screens people play on, in the pixels Roblox counts in: `up` and `side` are an iPhone held upright and sideways, where
-- the notch and the home bar take room and a finger does the work. `notch`: left, top, right, bottom.
local function touch(w, h, notch) return { viewport = { w, h }, touch = true, inset = 58, notch = notch or { 0, 0, 0, 0 } } end
local function desk(w, h) return { viewport = { w, h }, inset = 58 } end
return {
	up = touch(393, 852, { 0, 59, 0, 34 }),
	side = touch(852, 393, { 59, 0, 59, 21 }),
	["tiny-up"] = touch(320, 568), ["tiny-side"] = touch(568, 320), -- the smallest there is
	["low-up"] = touch(360, 640, { 0, 24, 0, 0 }), ["low-side"] = touch(640, 360), -- a cheap Android
	["old-up"] = touch(375, 667, { 0, 20, 0, 0 }), ["old-side"] = touch(667, 375), -- an iPhone with a home button
	["max-up"] = touch(440, 956, { 0, 62, 0, 34 }), ["max-side"] = touch(956, 440, { 62, 0, 62, 21 }),
	["long-side"] = touch(915, 412, { 28, 0, 0, 0 }), -- an Android with its camera on one side
	["seven-up"] = touch(600, 960), ["seven-side"] = touch(960, 600), -- a 7 inch tablet
	["fold-up"] = touch(690, 829), ["fold-side"] = touch(829, 690), -- a phone that folds open
	["mini-up"] = touch(744, 1133, { 0, 24, 0, 20 }), ["mini-side"] = touch(1133, 744, { 0, 24, 0, 20 }),
	["pad-up"] = touch(820, 1180, { 0, 24, 0, 20 }), ["pad-side"] = touch(1180, 820, { 0, 24, 0, 20 }),
	["pro-up"] = touch(1032, 1376, { 0, 24, 0, 20 }), ["pro-side"] = touch(1376, 1032, { 0, 24, 0, 20 }),
	vga = desk(640, 480), svga = desk(800, 600), strip = desk(1024, 500), half = desk(683, 700), -- a window made small
	laptop = desk(1366, 705), hd = desk(1920, 1017), qhd = desk(2560, 1377), uhd = desk(3840, 2097),
	ultra = desk(3440, 1377), super = desk(5120, 1377), tall = desk(1080, 1857),
}
