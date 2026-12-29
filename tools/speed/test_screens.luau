--!nocheck
-- Checks for the screen the menu is on: its size and scale there, and what a script or the player decided. See
-- test.luau for what a check gets; fit.luau looks at whether everything has room.
local Screens = require("./screens")
return function(check, same, keys)
	local function desk(w, h) return { viewport = { w, h }, inset = 58 } end
	local function shape(t) -- the size it is laid out at, and its scale
		local s = t.Window.Holder.Size
		return `{s.X.Offset} x {s.Y.Offset} at {string.format("%.2f", t.Window._W.Scale.Scale)}`
	end
	local function resize(t, w, h) t.C.resize(w, h) t.settle(1) end
	local function corner(t) local g = t.Library.ScreenGui.AbsolutePosition return t.Window.Holder.AbsolutePosition.X - g.X, t.Window.Holder.AbsolutePosition.Y - g.Y end

	for _, case in { { "hd", "760 x 600 at 1.00" }, { "qhd", "760 x 600 at 1.00" }, { "ultra", "760 x 600 at 1.00" }, { "laptop", "760 x 600 at 1.00" }, { "uhd", "760 x 600 at 1.50" }, { "vga", "707 x 530 at 0.85" }, { "pad-side", "760 x 600 at 1.15" } } do
		local name, want = case[1], case[2]
		check("the window's size and scale on " .. name, function(t)
			t.window() t.settle(1)
			same(shape(t), want, "size and scale")
			same(t.Library.DPIScale, 1, "DPIScale")
		end, Screens[name])
	end
	check("a small screen takes some of the window, and gives it back", function(t)
		t.window() t.settle(1)
		resize(t, 700, 480) same(shape(t), "760 x 530 at 0.85", "small")
		resize(t, 1920, 1080) same(shape(t), "760 x 600 at 1.00", "large again")
		t.Window.Holder.Size = t.env.UDim2.fromOffset(900, 700)
		resize(t, 800, 600) same(shape(t), "884 x 663 at 0.85", "a size the script set later")
		resize(t, 1920, 1080) same(shape(t), "900 x 700 at 1.00", "that size again")
	end, desk(1280, 800))
	check("SetDPIScale has the last word, and the words keep the size it asks for", function(t)
		t.window() t.settle(1)
		same(shape(t), "760 x 600 at 1.50", "4K")
		t.Library:SetDPIScale(100) t.settle(1) same(shape(t), "760 x 600 at 1.00", "100")
		resize(t, 1366, 705)
		t.Library:SetDPIScale(150) t.settle(1) same(shape(t), "760 x 441 at 1.50", "150 on a laptop")
		t.Library:SetDPIScale(100) t.settle(1) same(shape(t), "760 x 600 at 1.00", "100 again")
	end, Screens.uhd)
	check("a size that the script gave is not drawn larger", function(t)
		t.window({ Size = t.env.UDim2.fromOffset(700, 500) }) t.settle(1)
		same(shape(t), "700 x 500 at 1.00", "4K")
	end, Screens.uhd)
	for _, name in { "hd", "uhd", "vga" } do
		check("a place that the script gave is its top left corner, " .. name, function(t)
			t.window({ Center = false, Position = t.env.UDim2.fromOffset(12, 70) }) t.settle(1)
			local x = corner(t)
			same(math.abs(x - 12) <= 1, true, `left edge, {x}`)
		end, Screens[name])
	end
	check("a small tablet and a folding phone have the phone's sheet, no wider than it needs", function(t)
		t.window() t.settle(1)
		same(t.Window._W.Shape, "up", "shape")
		same(t.Window.Holder.AbsoluteSize.X <= 541, true, "width")
		resize(t, 960, 600) same(t.Window._W.Shape, "side", "turned")
	end, Screens["seven-up"])
	check("a notification and the keybind list come along to a 4K screen and back", function(t)
		t.window() t.settle(1)
		t.Library.KeybindFrame.Visible = true t.Library:Notify({ Title = "Hello", Time = 60 }) t.settle(1)
		local function wide() local u = t.find("Hello") return u.AbsoluteSize.Y end
		local before = wide()
		resize(t, 3840, 2160) same(math.abs(wide() / before - 1.5) < 0.05, true, "larger")
		resize(t, 1280, 800) same(math.abs(wide() - before) < 0.6, true, "as before")
	end, desk(1280, 800))
	check("the pill's list starts at its first tab when all of them fit", function(t)
		t.window()
		for i = 1, 5 do t.Window:AddTab("Tab " .. i) end
		t.Window.Tabs[6]:Show() t.settle(1)
		t.Library:Toggle(false) t.settle(1.5)
		local x, y = t.middle(t.Window.Bubble)
		t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8) t.C.up(x, y) t.settle(0.5)
		same(t.Window.Bubble:FindFirstChild("Rows", true).CanvasPosition.Y, 0, "scrolled")
	end)
	check("cards take the paint of a look put on later", function(t)
		t.window() t.settle(1)
		local card = t.Box.Card
		same(card:FindFirstChildOfClass("UIGradient"), nil, "a gradient nobody asked for")
		t.Library:OpenCustomize("Paint", "Cards") t.settle(1.5)
		local pane = t.Library.ScreenGui:FindFirstChild("Customize", true)
		t.click(t.find("Gradient")) t.settle(1)
		local wash = card:FindFirstChildOfClass("UIGradient")
		same(wash ~= nil, true, "gradient")
		same(card.BackgroundColor3:ToHex(), "ffffff", "white under it")
		same(#t.C.errors, 0, "errors " .. tostring(t.C.errors[1] and t.C.errors[1].error))
	end)
	check("a button's icon stands beside its words", function(t)
		t.window()
		local button = t.Box:AddButton({ Text = "Go", Icon = "zap" })
		t.settle(1)
		local function gap()
			local icon, words = button.Holder.Icon, nil
			for _, d in button.Holder:GetChildren() do if d.ClassName == "TextLabel" then words = d end end
			local from = words.AbsolutePosition.X + (words.AbsoluteSize.X - words.TextBounds.X) / 2
			local left, right = icon.AbsolutePosition.X - button.Holder.AbsolutePosition.X, button.Holder.AbsolutePosition.X + button.Holder.AbsoluteSize.X - from - words.TextBounds.X
			return from - icon.AbsolutePosition.X - icon.AbsoluteSize.X, math.abs(left - right)
		end
		local between, off = gap()
		same(between > 3 and between < 12, true, `apart by {between}`) same(off < 4, true, `off the middle by {off}`)
		button:SetText("Some more words") t.settle(0.5)
		between, off = gap()
		same(between > 3 and between < 12, true, `then apart by {between}`) same(off < 4, true, `then off the middle by {off}`)
	end)
	check("a locked field dims its name too", function(t)
		t.window()
		local list = t.Box:AddDropdown("D", { Text = "Choice", Values = { "A" }, Default = 1 })
		t.settle(1)
		same(t.find("Choice").TextTransparency, 0, "open")
		list:SetDisabled(true) t.settle(0.5) same(t.find("Choice").TextTransparency, 0.5, "locked")
		list:SetDisabled(false) t.settle(0.5) same(t.find("Choice").TextTransparency, 0, "open again")
	end)
end
