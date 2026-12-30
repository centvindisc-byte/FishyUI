--!nocheck
-- Does everything fit? Builds a menu with every control, with short words and with long ones, on several screens and
-- sizes, opens what can be opened, and measures what is drawn: words that are cut off, spill out of their box or lie
-- on other words, buttons on top of each other, outlines that lose a side, rows whose name and control don't share a
-- middle, rows of a card that are unevenly apart or don't end at its padding, lists that don't line up with their field,
-- and what leaves the window or the screen. Sizes are in pixels of the menu, before its scale.
local Roblox = require("./roblox")
local Screens = require("./screens")

local LONG = "A name that goes on for a good while longer than anybody would expect"

-- One of everything. `long` gives every name more words than there is room for.
local function menu(L, long, E, extras)
	local function say(text) return long and text .. ", " .. LONG:lower() or text end
	local W = L:CreateWindow({ Title = say("Fit"), Footer = say("Footer"), Profile = extras })
	if extras then -- groups, and a badge of every kind
		local add, count = W.AddTab, 0
		function W:AddTab(name, icon, about)
			local info = typeof(name) == "table" and name or { Name = name, Icon = icon, Description = about }
			count += 1
			info.Group, info.Badge = ({ say("Play"), say("Play"), say("World") })[count], ({ "NEW", 12, true, say("Soon") })[count]
			return add(W, info)
		end
	end
	local A = W:AddTab(say("Controls"), "house", say("What this page is for"))
	local B = W:AddTab(say("Fields"), nil, say("What this page is for"))
	local C = W:AddTab(say("Text"), "zap")
	local box = A:AddLeftGroupbox(say("Switches"), "zap")
	box:AddToggle("On", { Text = say("On"), Default = true })
	box:AddToggle("Off", { Text = say("Off") })
	box:AddToggle("Risky", { Text = say("Risky"), Risky = true })
	box:AddToggle("Locked", { Text = say("Locked"), Disabled = true })
	box:AddCheckbox("Box", { Text = say("Box"), Default = true })
	box:AddCheckbox("Box2", { Text = say("Empty box") })
	box:AddToggle("Keyed", { Text = say("Keyed") }):AddKeyPicker("Key", { Default = "K", Text = say("Keyed") }):AddColorPicker("Tint", {})
	box:AddLabel(say("Named")):AddKeyPicker("Key2", { Default = "LeftControl", Text = say("Other") })
	box:AddLabel(say("Colors")):AddColorPicker("Tint2", { Transparency = 0.5 }):AddColorPicker("Tint3", {})
	local right = A:AddRightGroupbox(say("Sliders"))
	right:AddSlider("Whole", { Text = say("Whole"), Default = 50, Suffix = "%" })
	right:AddSlider("Big", { Text = say("Big"), Default = 123456, Max = 1000000, Suffix = " studs" })
	right:AddSlider("Steps", { Text = say("Steps"), Min = 1, Max = 6, Default = 3 })
	right:AddSlider("Small", { Text = say("Small"), Default = 4, Max = 10, Compact = true })
	right:AddSlider("Fine", { Text = say("Fine"), Default = 1.25, Max = 5, Rounding = 2, Compact = true, Suffix = "x" })
	right:AddSlider("Low", { Text = say("Low"), Default = 0, Max = 10, Disabled = true })
	local keys = A:AddRightGroupbox(say("Buttons"))
	keys:AddButton({ Text = say("One") }):AddButton({ Text = say("Two") })
	keys:AddButton({ Text = say("Sure"), DoubleClick = true, Risky = true })
	keys:AddButton({ Text = say("Locked"), Disabled = true })
	local tabs = A:AddLeftTabbox()
	local one = tabs:AddTab(say("First"))
	one:AddToggle("In1", { Text = say("Inside") })
	one:AddSlider("In2", { Text = say("Amount"), Compact = true })
	tabs:AddTab(say("Second")):AddLabel("More", true)
	tabs:AddTab(say("Third")):AddLabel("More", true)

	local lists = B:AddLeftGroupbox(say("Lists"))
	lists:AddDropdown("Pick", { Text = say("Pick"), Values = { say("Alpha"), "Bravo", "Charlie" }, Default = 1 })
	lists:AddDropdown("Many", { Text = say("Many"), Values = { "Red", "Green", "Blue", "Violet" }, DisabledValues = { "Green" }, Multi = true, Default = { "Red", "Blue", "Violet" } })
	lists:AddDropdown("Find", { Text = say("Find"), Values = { "Ash", "Birch", "Cedar", "Elm", "Fir", "Hazel", "Larch", "Maple", "Oak", "Pine" }, Default = "Maple" })
	lists:AddDropdown("None", { Text = say("None"), Values = {} })
	lists:AddDropdown("Shut", { Text = say("Shut"), Values = { "A" }, Default = 1, Disabled = true })
	local words = B:AddRightGroupbox(say("Words"))
	words:AddInput("Plain", { Text = say("Plain"), Placeholder = say("Type here") })
	words:AddInput("Short", { Text = say("Short"), MaxLength = 16, Default = "Sixteen letters!" })
	words:AddInput("Number", { Text = say("Number"), Numeric = true, Default = "12" })
	words:AddInput("Dead", { Text = say("Dead"), Disabled = true, Default = say("Can't") })
	local more = B:AddRightGroupbox(say("Depends"))
	more:AddToggle("Show", { Text = say("Show"), Default = true })
	local deps = more:AddDependencyBox()
	deps:AddInput("Deep", { Text = say("Deep") })
	deps:AddCheckbox("Deep2", { Text = say("Deep too") })
	deps:SetupDependencies({ { L.Toggles.Show, true } })

	C:UpdateWarningBox({ Title = say("Careful"), Text = say("Something is up") })
	local text = C:AddLeftGroupbox(say("Labels"))
	text:AddLabel(say("One line"))
	text:AddDivider()
	text:AddLabel(LONG .. ". " .. LONG .. ".", true)
	text:AddPalette("Accent", { Text = say("Accent") })
	local stats = C:AddRightGroupbox(say("Stats"))
	local s = stats:AddStats({ Text = say("Measured"), Suffix = "k/s" })
	s:Set(say("First"), 40) s:Set(say("Second"), 31.25) s:Set(say("Third"), "none")
	stats:AddStats({ Max = 100, Suffix = "%" }):Set(say("Full"), 73)
	C:AddRightGroupbox(say("Folded"), nil, true, true):AddLabel("Away")

	-- What scripts do less often.
	local D = W:AddTab(say("Odd"), "star")
	local rows = D:AddLeftGroupbox(say("Rows"))
	rows:AddLabel("<b>Rich</b> <font color='#ff8800'>text</font>")
	rows:AddLabel(say("Three")):AddColorPicker("C1", {}):AddColorPicker("C2", {}):AddColorPicker("C3", {})
	rows:AddCheckbox("Check", { Text = say("Check") }):AddKeyPicker("Key3", { Default = "RightShift", Text = say("Check") })
	rows:AddDropdown("Bare", { Values = { say("No name") }, Default = 1 })
	rows:AddInput("Bare2", { Placeholder = say("No name"), MaxLength = 200 })
	rows:AddInput("Code", { Text = say("Code"), MaxLength = 6, Default = "123456" })
	rows:AddSlider("Under", { Text = say("Under"), Min = -100, Max = 0, Default = -100, Compact = true, Suffix = "%" })
	rows:AddSlider("Huge", { Text = say("Huge"), Max = 1000000, Default = 1000000, Rounding = 2, Suffix = " studs/s" })
	local three = rows:AddButton({ Text = say("One") })
	three:AddButton({ Text = say("Two") })
	three:AddButton({ Text = say("Three") })
	local wide = D:AddRightTabbox()
	for _, title in { "Ores", "Fish", "Trees" } do wide:AddTab(say(title)):AddToggle("On " .. title, { Text = say(title) }) end
	local lengthy = D:AddRightGroupbox(say("Long lists"))
	local items = {}
	for i = 1, 60 do items[i] = `Number {i}` end
	items[30] = LONG
	lengthy:AddDropdown("Far", { Text = say("Far"), Values = items, Default = 1 })
	lengthy:AddDropdown("Far2", { Text = say("Far2"), Values = items, Multi = true, Default = { "Number 1", "Number 2" } })
	lengthy:AddDependencyBox():AddToggle("Within", { Text = say("Within") })
	lengthy:AddStats({ Bars = false }):Set(say("No bars"), "text")
	lengthy:AddToggle("Last", { Text = say("Last") })

	-- Media, gears, cards in cards, and the other kinds of pages.
	local M = W:AddTab({ Name = say("Media"), Icon = "eye", Description = say("Pictures"), Tooltip = say("Media") })
	local media = M:AddGroupbox({ Side = 1, Name = say("Pictures"), Description = say("What is under it") })
	media:AddImage("Image", { Image = 5, Height = 80 })
	media:AddLabel(say("Two")):AddKeyPicker("TwoKey", { Default = "H", DefaultModifiers = { "LCtrl" } })
	media:AddVideo("Video", { Video = 5, Height = 60 })
	media:AddViewport("View", { Object = E.Instance.new("Part"), Height = 90, Interactive = true })
	local own = E.Instance.new("Frame")
	own.Name = "Own"
	media:AddUIPassthrough("Own", { Instance = own, Height = 30 })
	media:AddDivider(say("A line"))
	media:AddLabel({ Text = say("Geared") }):AddSettings():AddToggle("Geared", { Text = say("Geared") })
	local gears = M:AddGroupbox({ Side = 2, Name = say("Gears"), MaxHeight = 260 })
	gears:AddToggle("Gear", { Text = say("Gear") }):AddKeyPicker("GearKey", { Default = "G" }):AddSettings()
	local under = L.Toggles.Gear:AddSettings({ Width = 280 })
	under:AddSlider("GearS", { Text = say("Deep"), Default = 5 }) under:AddDropdown("GearD", { Text = say("Deep"), Values = { "A", "B" }, Default = 1 })
	under:AddInput("GearI", { Text = say("Deep") }) under:AddButton({ Text = say("Deep") })
	gears:AddInput("Gear2", { Text = say("Gear") }):AddSettings():AddLabel("In it")
	gears:AddDropdown("Gear3", { Text = say("Gear"), Values = { "One", L:DropdownDivider("Rest"), "Two" }, ValueImages = { One = "zap" }, Default = 1 }):AddSettings():AddLabel("In it")
	gears:AddButton({ Text = say("Gear"), Icon = "zap" }):AddSettings():AddLabel("In it")
	gears:AddButton({ Text = say("Keyed") }):AddKeyPicker("ButtonKey", { Default = "B" })
	local inner = gears:AddTabbox()
	inner:AddTab(say("In")):AddToggle("Inner", { Text = say("Inner") })
	inner:AddTab(say("Card"), "zap"):AddLabel("More")
	local whole = M:AddRightGroupbox(say("Condition")):AddDependencyGroupbox()
	whole:AddToggle("Whole2", { Text = say("Whole") })
	whole:SetupDependencies({ { L.Toggles.Show, true } })

	local S = W:AddTab({ Name = say("Parts"), SubTabs = true, Description = say("In parts") })
	for i, title in { "Near", "Far", "Rest" } do
		local part = S:AddSubTab(say(title), i == 1 and "zap" or nil, say("About it"))
		part:AddLeftGroupbox(say("Card")):AddToggle("Part" .. i, { Text = say("In a part") })
		part:AddRightGroupbox(say("Other")):AddSlider("PartS" .. i, { Text = say("In a part") })
	end
	local K = W:AddKeyTab(say("Key"), "shield")
	K:AddLabel(say("Enter the key")) K:AddKeyBox(function() end)
	return W
end

local MARGIN = 0.6
local LEAST_TEXT, LEAST_TOUCH = 9, 18 -- on the screen, whatever the menu's own scale. A number that can be typed over its slider is no target of its own
local ROW, GAP = 30, 8 -- a card's one-line rows, and what lies between any two

-- Everything drawn, back to front: { u, x0, y0, x1, y1 (the box), c0..c3 (what clips it), fill, text = { x0, y0, x1, y1 } }
local function drawn(C, root)
	local list = {}
	local function fillOf(u)
		if u.BackgroundTransparency >= 1 then return 0 end
		local g = u:FindFirstChildOfClass("UIGradient")
		local least = 0
		if g and g.Enabled then for _, k in g.Transparency.Keypoints do least = math.max(least, k.Value) end end
		return (1 - u.BackgroundTransparency) * (1 - least)
	end
	local function walk(u, c, path)
		local p, s = u.AbsolutePosition, u.AbsoluteSize
		local x0, y0, x1, y1 = p.X, p.Y, p.X + s.X, p.Y + s.Y
		if u:IsA("GuiObject") then
			local item = { u = u, box = { x0, y0, x1, y1 }, clip = c, fill = fillOf(u), path = path }
			for _, k in u:GetChildren() do
				if k.ClassName == "UIStroke" and k.Enabled and k.Transparency < 0.97 and k.Thickness > 0 then item.stroke = k end
			end
			if (u.ClassName == "TextLabel" or u.ClassName == "TextButton" or u.ClassName == "TextBox") and u.TextTransparency < 1 then
				local text = u.Text ~= "" and u.Text or u.ClassName == "TextBox" and u.PlaceholderText or ""
				if text ~= "" then
					local b = u.TextBounds
					local w, h = math.min(b.X, s.X), b.Y
					local ax, ay = u.TextXAlignment.Name, u.TextYAlignment.Name
					local tx = ax == "Left" and x0 or ax == "Right" and x1 - w or (x0 + x1 - w) / 2
					local ty = ay == "Top" and y0 or ay == "Bottom" and y1 - h or (y0 + y1 - h) / 2
					item.text, item.words, item.wide = { tx, ty, tx + w, ty + h }, text, b.X
				end
			end
			table.insert(list, item)
			if u.ClipsDescendants then
				c = { math.max(c[1], x0), math.max(c[2], y0), math.min(c[3], x1), math.min(c[4], y1), u }
			end
		end
		local kids = {}
		for i, k in u:GetChildren() do if k:IsA("GuiObject") and k.Visible and k.AbsoluteSize.X > 0.5 and k.AbsoluteSize.Y > 0.5 then table.insert(kids, { k, i }) end end
		table.sort(kids, function(a, b) if a[1].ZIndex ~= b[1].ZIndex then return a[1].ZIndex < b[1].ZIndex end return a[2] < b[2] end)
		for _, k in kids do walk(k[1], c, table.clone(path)) end
	end
	walk(root, { -1e5, -1e5, 1e5, 1e5 }, {})
	return list
end

local function cut(r, c) return { math.max(r[1], c[1]), math.max(r[2], c[2]), math.min(r[3], c[3]), math.min(r[4], c[4]) } end
local function size(r) return r[3] - r[1], r[4] - r[2] end
local function some(r, by) local w, h = size(r) return w > (by or 0) and h > (by or 0) end
local function inside(u, of) while u do if u == of then return true end u = u.Parent end return false end

-- What it belongs to: the menu, one popup, one notification. What lies in front of another of these may cover it.
local function layer(u)
	while u.Parent and u.Parent.ClassName ~= "ScreenGui" and u.Parent.Name ~= "Overlay" and u.Parent.Name ~= "Notifications" and u.Name ~= "Main" do u = u.Parent end
	return u
end

local function name(u)
	local out, n = {}, 0
	while u and n < 4 and u.ClassName ~= "ScreenGui" do table.insert(out, 1, u.Name) u = u.Parent n += 1 end
	return table.concat(out, ".")
end

local ENDS = { Row = true, Slider = true, Dropdown = true, Input = true, Buttons = true, Stats = true } -- reach the right padding

-- The rows of a card, top to bottom: the same gap between any two, and all that take one line as high as each other.
local function rhythm(content, bad, scale)
	local rows = {}
	for _, row in content:GetChildren() do if row:IsA("GuiObject") and row.Visible and row.AbsoluteSize.Y > 0.5 then table.insert(rows, row) end end
	table.sort(rows, function(a, b) return a.AbsolutePosition.Y < b.AbsolutePosition.Y end)
	for i, row in rows do
		local tall = row.AbsoluteSize.Y / scale
		local words = row.Name == "Row" and #row:GetChildren() == 1 -- a line of text stands closer
		if ENDS[row.Name] and row.Name ~= "Stats" and not words and tall < ROW + 4 and math.abs(tall - ROW) > 0.6 then bad("uneven rows", `{name(row)} is {string.format("%.1f", tall)} high, not {ROW}`) end
		local above = rows[i - 1]
		local gap = above and (row.AbsolutePosition.Y - above.AbsolutePosition.Y - above.AbsoluteSize.Y) / scale or GAP
		if math.abs(gap - GAP) > 0.6 then bad("uneven rows", `{name(row)} is {string.format("%.1f", gap)} under {above.Name}, not {GAP}`) end
		if row.Name == "DependencyBox" then rhythm(row, bad, scale) end
	end
end

-- What is wrong with what is on screen now: a list of texts.
local function look(C, W, roots, long, tucked, legible)
	local found, scale, popups, window = {}, W._W.Scale.Scale, W._W.Overlay, nil
	do local p, s = W._W.Main.AbsolutePosition, W._W.Main.AbsoluteSize window = { p.X, p.Y, p.X + s.X, p.Y + s.Y } end
	local function bad(kind, text) found[kind .. ": " .. text] = true end
	local vw, vh = C.viewport()
	for _, root in roots do
		local all = drawn(C, root)
		local shell = root:FindFirstChild("Loading")
		scale = (shell or W._W.Holder).UIScale.Scale -- the loading screen has one of its own
		-- How much of `r`, drawn as number i, is still seen: false when something solid was drawn over its middle.
		local function seen(i, r)
			local x, y = (r[1] + r[3]) / 2, (r[2] + r[4]) / 2
			for j = i + 1, #all do
				local o = all[j]
				if o.fill > 0.8 and not inside(all[i].u, o.u) then
					local v = cut(o.box, o.clip)
					if x > v[1] and x < v[3] and y > v[2] and y < v[4] then return false end
				end
			end
			return true
		end
		local texts, buttons = {}, {}
		for i, item in all do
			local u = item.u
			if item.text then
				local v = cut(item.text, item.clip)
				if some(v, 1) and seen(i, v) then
					local w, h = size(item.box)
					local tw, th = item.wide, item.text[4] - item.text[2]
					local label = `"{item.words:sub(1, 28)}" in {name(u)}`
					if legible and u.TextSize * scale < LEAST_TEXT then bad("too small to read", `{label}: {string.format("%.1f", u.TextSize * scale)}`) end
					if not u.TextWrapped and tw > w + MARGIN then
						if u.TextTruncate == C.env.Enum.TextTruncate.None then bad("spills", `{label}: {math.ceil(tw)} wide in {math.floor(w)}`)
						elseif not long then bad("cut off", `{label}: {math.ceil(tw)} wide in {math.floor(w)}`)
						elseif w < 14 * scale then bad("no room", `{label}: {math.floor(w)} wide`) end
					end
					if th > h + 2 * scale then bad("too tall", `{label}: {math.ceil(th)} high in {math.floor(h)}`) end
					table.insert(texts, { item, v, label })
				end
			end
			if u:IsA("GuiButton") and u.Active and u.Interactable or u.ClassName == "TextBox" then
				local v = cut(item.box, item.clip)
				if some(v, 1) and seen(i, v) then
					table.insert(buttons, { item, v })
					local w, h = size(item.box)
					if legible and C.opt.touch and math.min(w, h) < LEAST_TOUCH and math.max(w, h) < 120 and u.Name ~= "Number" and u.Name ~= "Type" then bad("too small to touch", `{name(u)}: {math.floor(w)} x {math.floor(h)}`) end
				end
			end
			-- An outline that loses a side to what clips it. A scrolled page cuts things at its top and bottom.
			local clipper = item.clip[5]
			if item.stroke and clipper then
				local t, b, c = item.stroke.Thickness, item.box, item.clip
				local scrolls = clipper.ClassName == "ScrollingFrame"
				local along = scrolls and clipper.ScrollingDirection.Name or ""
				local whole = some(cut(b, c), 0)
				if whole then
					local x, y = b[1] - t < c[1] - 0.1 or b[3] + t > c[3] + 0.1, b[2] - t < c[2] - 0.1 or b[4] + t > c[4] + 0.1
					local fitsX, fitsY = b[1] >= c[1] - 0.1 and b[3] <= c[3] + 0.1, b[2] >= c[2] - 0.1 and b[4] <= c[4] + 0.1
					if x and fitsX and along ~= "X" or y and fitsY and along ~= "Y" then bad("outline cut", `{name(u)} by {clipper.Name}`) end
				end
			end
			-- Nothing with words on it leaves the screen, and no popup its window.
			if item.text and not tucked then
				local v = cut(item.text, item.clip)
				local inset = C.opt.inset -- the top bar lies above 0
				if some(v, 1) and (v[1] < -1 or v[3] > vw + 1 or v[2] < -1 - inset or v[4] > vh - inset + 1) then bad("off screen", `words in {name(layer(u))}`) end
			end
			if popups and item.fill > 0.3 and inside(u, popups) then
				local v, m = cut(item.box, item.clip), window
				if some(v, 1) and (v[1] < m[1] - 1 or v[3] > m[3] + 1 or v[2] < m[2] - 1 or v[4] > m[4] + 1) then bad("out of the window", name(u)) end
			end
		end
		for i = 1, #texts do
			local a = texts[i]
			for j = i + 1, #texts do
				local b = texts[j]
				local o = cut(a[2], b[2])
				if some(o, 2.5) and layer(a[1].u) == layer(b[1].u) and not inside(a[1].u, b[1].u) and not inside(b[1].u, a[1].u) then bad("words on words", `{a[3]} and {b[3]}`) end
			end
		end
		for i = 1, #buttons do
			local a = buttons[i]
			for j = i + 1, #buttons do
				local b = buttons[j]
				local o = cut(a[2], b[2])
				local w, h = size(o)
				local bw, bh = size(b[2])
				-- A button that lies whole on a bigger one is a part of it, like the key on a switch's row.
				-- The grip in the corner lies over a corner of what is scrolled there.
				if some(o, 1.2 * scale) and b[1].u.Name ~= "ResizeGrip" and w * h < bw * bh * 0.98 and layer(a[1].u) == layer(b[1].u) and not inside(a[1].u, b[1].u) and not inside(b[1].u, a[1].u) then
					bad("buttons overlap", `{name(a[1].u)} and {name(b[1].u)} by {math.floor(w)} x {math.floor(h)}`)
				end
			end
		end
		-- Rows: a name and the control beside it share a middle.
		for _, item in all do
			local u = item.u
			if u.Name == "Row" and u:FindFirstChild("Label") then
				local text = u.Label
				local middle = text.AbsolutePosition.Y + text.AbsoluteSize.Y / 2
				for _, k in u:GetChildren() do
					if k:IsA("GuiObject") and k.Visible and k ~= text and k.AbsoluteSize.Y > 2 then
						local off = (k.AbsolutePosition.Y + k.AbsoluteSize.Y / 2 - middle) / scale
						if math.abs(off) > 0.6 then bad("not level", `{name(k)} is {string.format("%.1f", off)} off "{text.Text:sub(1, 20)}"`) end
					end
				end
			end
		end
		-- Cards: what is drawn first and last in each row of a card ends at the card's padding.
		for _, item in all do
			local u = item.u
			local content = u:FindFirstChild("Content") or u.Name:sub(1, 4) == "Tab_" and u.Parent and u.Parent.Name == "Tabbox" and u
			if u.Name == "SideBar" and u.Parent.Parent.Name == "Loading" then content = u:FindFirstChildWhichIsA("ScrollingFrame", true) end
			if content and (u.Name:sub(1, 9) == "Groupbox_" or u.Name == "SettingsCard" or u.Name == "SideBar" or content == u) then
				local x0, x1 = content.AbsolutePosition.X, content.AbsolutePosition.X + content.AbsoluteSize.X
				local pad = content.ClassName == "ScrollingFrame" and content:FindFirstChildOfClass("UIPadding")
				if pad then x0, x1 = x0 + pad.PaddingLeft.Offset * scale, x1 - pad.PaddingRight.Offset * scale end
				rhythm(content, bad, scale)
				for _, row in content:GetChildren() do
					if row:IsA("GuiObject") and row.Visible and row.AbsoluteSize.Y > 0.5 and row.Name ~= "Divider" then
						local least, most = math.huge, -math.huge
						for _, d in all do
							if inside(d.u, row) then
								local r = (d.fill > 0.02 or d.stroke) and d.box or d.text or d.u:IsA("ImageLabel") and d.u.ImageTransparency < 1 and d.box
								if r and some(r, 0) then least, most = math.min(least, r[1]), math.max(most, r[3]) end
							end
						end
						if least < math.huge then
							if math.abs(least - x0) > 1 * scale + 0.1 then bad("left edge", `{name(row)} starts {string.format("%.1f", (least - x0) / scale)} from its card's edge`) end
							local off = (most - x1) / scale
							if off > 1.1 or off < -1.1 and ENDS[row.Name] and not (row.Name == "Row" and #row:GetChildren() == 1) then bad("right edge", `{name(row)} ends {string.format("%.1f", off)} from its card's edge`) end
						end
					end
				end
			end
		end
	end
	local out = {}
	for text in found do table.insert(out, text) end
	table.sort(out)
	return out
end

-- The pieces outside the menu: one below the other at the left, evenly apart, and whole on the screen.
local function pieces(C, L)
	local out, low = {}, nil
	local vw, vh = C.viewport()
	for i, u in L.DraggableElements do
		local p, s = u.AbsolutePosition, u.AbsoluteSize
		if p.X < -0.1 or p.X + s.X > vw + 0.1 or p.Y < -0.1 or p.Y + s.Y > vh - C.opt.inset + 0.1 then table.insert(out, `off screen: piece {i}`) end
		local last = p.Y + s.Y > vh - C.opt.inset - 1 -- pushed up by the end of a low screen
		if low and not last and math.abs(p.Y - low - 6) > 0.6 then table.insert(out, `uneven pieces: {i} is {string.format("%.1f", p.Y - low)} under the one before, not 6`) end
		low = p.Y + s.Y
		local icon = u:FindFirstChild("Icon")
		if icon and math.abs(icon.AbsolutePosition.Y + icon.AbsoluteSize.Y / 2 - p.Y - s.Y / 2) > 0.6 then table.insert(out, `not level: the icon of piece {i}`) end
	end
	return out
end

-- The loading screen: what stands in its middle does, and what is in its bar shares one.
local function middles(shell)
	local out, scale = {}, shell.UIScale.Scale
	local function off(u, axis, of) return (u.AbsolutePosition[axis] + u.AbsoluteSize[axis] / 2 - of.AbsolutePosition[axis] - of.AbsoluteSize[axis] / 2) / scale end
	local bar = shell:FindFirstChild("TopBar", true)
	for _, u in bar:GetChildren() do
		if (u.ClassName == "TextLabel" or u.Name == "Icon") and math.abs(off(u, "Y", bar)) > 0.6 then table.insert(out, `not level: {u.Name} in the title`) end
	end
	local page = shell:FindFirstChild("IconHolder", true).Parent
	if not page.Visible then return out end
	local first, last = math.huge, -math.huge
	for _, u in page:GetChildren() do
		if u:IsA("GuiObject") and u.Visible then
			if math.abs(off(u, "X", page)) > 0.6 then table.insert(out, `not in the middle: {u.Name} "{u.ClassName == "TextLabel" and u.Text:sub(1, 20) or ""}"`) end
			first, last = math.min(first, u.AbsolutePosition.Y), math.max(last, u.AbsolutePosition.Y + u.AbsoluteSize.Y)
		end
	end
	local above, below = (first - page.AbsolutePosition.Y) / scale, (page.AbsolutePosition.Y + page.AbsoluteSize.Y - last) / scale
	if math.abs(above - below) > 1.1 or below < 4 then table.insert(out, `not in the middle: {string.format("%.1f above it, %.1f below", above, below)}`) end
	return out
end

-- Runs one case: { screen?, viewport?, scale?, theme?, font?, code?, long?, size?, extras? } and says what is wrong and where.
-- `code` is a look's share code, worn once every page is built; `resize` are sizes the screen takes one after the other.
local function run(sources, case)
	math.randomseed(7)
	local options = case.screen and table.clone(Screens[case.screen]) or { viewport = case.viewport or { 1280, 800 } }
	options.images = case.images or "ok"
	local C = Roblox.new(options)
	C.out = function() end
	local E = C.env
	if case.code then
		E.makefolder("FishyUI")
		E.writefile("FishyUI/looks.json", E.game:GetService("HttpService"):JSONEncode({ saved = { { name = "Worn", code = case.code } } }))
	end
	local L = assert(E.loadstring(sources.library, "=Library"))()
	local function settle(s) local stop = C.time + s while C.time < stop do C.step(1 / 30) end end
	local W = menu(L, case.long, E, case.extras)
	local Theme, Save = assert(E.loadstring(sources.theme, "=ThemeManager"))(), assert(E.loadstring(sources.save, "=SaveManager"))()
	local setup = W:AddTab("Setup", "settings")
	Theme:SetLibrary(L) Theme:SetFolder("Fit") Theme:ApplyToTab(setup)
	Save:SetLibrary(L) Save:SetFolder("Fit") Save:BuildConfigSection(setup)
	if case.size then W._W.Holder.Size = E.UDim2.fromOffset(case.size[1], case.size[2]) W:_rescale() end
	if case.scale then L:SetDPIScale(case.scale) end
	if case.theme then L:SetTheme(case.theme) end
	if case.font then L:SetFontFamily(case.font) end
	if case.slim then W:SetCompact(true) end
	settle(1)
	if case.code then
		for _, tab in W.Tabs do tab:Show() settle(0.2) end
		L:SetTheme("Worn") settle(1)
	end
	for _, to in case.resize or {} do C.resize(to[1], to[2]) settle(1) end -- while it is open
	local out = {}
	-- Customize shows the menu small beside it, and a player may want it all small.
	local legible = (case.scale or 100) >= 100 and not case.code
	local function check(where)
		C.leave()
		if case.paint then case.paint(where, C.paint()) end
		local roots = {}
		for _, g in L.ScreenGui.Parent:GetChildren() do if g.ClassName == "ScreenGui" and g.Enabled then table.insert(roots, g) end end
		for _, text in look(C, W, roots, case.long, where == "pill tucked", legible and not where:find("Customize")) do table.insert(out, where .. "  " .. text) end
	end
	local function middle(u) local p, s = u.AbsolutePosition, u.AbsoluteSize return p.X + s.X / 2, p.Y + s.Y / 2 + C.opt.inset end
	local function click(u) local x, y = middle(u) C.move(x, y) C.step() C.down(x, y) C.step() C.up(x, y) C.step() end
	local T = { C = C, L = L, W = W, settle = settle, check = check, click = click, middle = middle, case = case }
	function T.scroll(tab, share) -- a page scrolled some of the way down
		local s = tab.Scroller
		local most = math.max(0, s.AbsoluteCanvasSize.Y - s.AbsoluteSize.Y)
		s.CanvasPosition = E.Vector2.new(0, most * share)
		settle(0.5)
	end
	-- An open list has an edge in line with its field, and lies close to it unless there is no room. Says how high it is.
	local function list(key, how, holder)
		local field, panel = holder:FindFirstChild("Field"), W._W.Overlay:FindFirstChild("DropdownDrawer", true)
		if not panel then table.insert(out, `list {key}{how}  didn't open`) return 0 end
		local scale = W._W.Scale.Scale
		local left, right = panel.AbsolutePosition.X - field.AbsolutePosition.X, panel.AbsolutePosition.X + panel.AbsoluteSize.X - field.AbsolutePosition.X - field.AbsoluteSize.X
		if math.min(math.abs(left), math.abs(right)) > 1.1 * scale then table.insert(out, `list {key}{how}  not in line: "DropdownDrawer" is {string.format("%.1f left, %.1f right", left / scale, right / scale)} of its field`) end
		return panel.AbsoluteSize.Y / scale
	end
	local tabs = table.clone(W.Tabs)
	for i, tab in tabs do
		tab:Show() settle(1.5) check("page " .. i)
		T.scroll(tab, 1) check("page " .. i .. " end")
		T.scroll(tab, 0)
	end
	tabs[2]:Show() settle(1)
	for _, key in { "Pick", "Many", "Find" } do
		for _, u in L.Options[key].Holder:GetDescendants() do if u:IsA("GuiButton") then click(u) break end end
		settle(1) check("list " .. key) list(key, "", L.Options[key].Holder)
		W._W:ClosePopup() settle(0.6)
	end
	tabs[4]:Show() settle(1)
	for _, key in { "Far", "Far2" } do
		local holder = L.Options[key].Holder
		local s = tabs[4].Scroller
		s.CanvasPosition += E.Vector2.new(0, holder.AbsolutePosition.Y - s.AbsolutePosition.Y - 60) settle(0.5)
		for _, u in holder:GetDescendants() do if u:IsA("GuiButton") then click(u) break end end
		settle(1) check("list " .. key)
		local full = list(key, "", holder)
		for _, u in W._W.Overlay:GetDescendants() do if u.ClassName == "TextBox" then u.Text = "zzz" end end
		settle(1) check(`list {key}, nothing found`)
		if full - list(key, ", nothing found", holder) < 60 then table.insert(out, `list {key}, nothing found  too tall: the list keeps its height`) end
		W._W:ClosePopup() settle(0.6)
	end
	tabs[5]:Show() settle(1)
	for _, key in { "Gear", "Gear2", "Gear3" } do
		local box = (L.Toggles[key] or L.Options[key]):AddSettings()
		box:Open() settle(1) check("gear " .. key) box:Close() settle(0.6)
	end
	for i, part in tabs[6].SubTabs do part:Show() settle(1) check("part " .. i) end
	tabs[1]:Show() settle(1)
	for _, key in { "Tint", "Tint2", "Key" } do
		local o = L.Options[key]
		if o.Open then o.Open() settle(1) check("popup " .. key) W._W:ClosePopup() settle(0.6) end
	end
	for _, key in { "Whole", "Small" } do -- a slider's number, being typed
		click(L.Options[key].Holder:FindFirstChild("Type", true)) settle(0.5) check("typing " .. key) C.key("Escape") settle(0.5)
	end
	W._W:OpenSearch() settle(0.5) check("search empty")
	C.enter("s") settle(1) check("search") C.enter("zzzz") settle(0.5) check("search nothing") W._W:ClosePopup() settle(0.6)
	W:AddDialog({ Title = case.long and LONG or "Sure?", Description = case.long and LONG .. ". " .. LONG .. "." or "It can't be undone.",
		Buttons = { { Text = case.long and LONG or "Cancel" }, { Text = case.long and LONG or "Delete", Risky = true } } })
	settle(1) check("dialog") W._W:ClosePopup() settle(0.6)
	L:Notify({ Title = case.long and LONG or "Working", Description = "3 of 10", Steps = 10, Step = 3 })
	local told = L:Notify({ Title = "Short", Time = 60 })
	settle(1) told:ChangeDescription(case.long and LONG .. " " .. LONG or "And then some") settle(1) check("notification changed") told:Destroy()
	for _, kind in { "Success", "Warning", "Error" } do L:Notify({ Title = case.long and LONG or kind, Description = case.long and LONG .. " " .. LONG or "Something happened", Type = kind, Time = 60 }) end
	L:Notify("Only words", 60)
	settle(1.5) check("notifications")
	settle(6) -- where there is room for one, the others push it out in turn; none is to be caught on its way
	L.KeybindFrame.Visible = true settle(1) check("keybind list") L.KeybindFrame.Visible = false
	for _, page in { "Paint", "Glass", "Shape", "Fonts", "Looks" } do
		L:OpenCustomize(page) settle(1.5) check("Customize " .. page)
	end
	L:CloseCustomize() settle(1.5) check("after Customize")
	L:Toggle(false) settle(2) check("pill") settle(6) check("pill tucked")
	local x, y = middle(W.Bubble)
	C.move(x, y) settle(0.5) C.down(x, y) settle(0.8) check("pill list") C.up(x, y) C.move(5, 5) settle(1)
	C.key("Escape") C.down(20, 60) C.up(20, 60) settle(1.5)
	L:Toggle(true) settle(1.5) check("back")
	local function say(text) return case.long and text .. ", " .. LONG or text end
	L:SetWatermark(case.long and LONG or "Watermark") L:SetWatermarkVisibility(true)
	L:AddDraggableLabel(case.long and LONG or "Label", "zap") L:AddDraggableButton(case.long and LONG or "Button", function() end) L:AddDraggableImageButton("zap", 24, function() end)
	local _, players = L:AddDraggableMenu(say("Players"))
	for _ = 1, 2 do local row = E.Instance.new("Frame") row.Size, row.Parent = E.UDim2.fromOffset(150, 24), players end
	local function also(where, list) for _, text in list do table.insert(out, where .. "  " .. text) end end
	settle(1) check("pieces") also("pieces", pieces(C, L))
	for _, percent in { 150, 75 } do L:SetDPIScale(percent) settle(1) also(`pieces at {percent}`, pieces(C, L)) end
	L:SetDPIScale(case.scale or 100) settle(1)
	local Loading = L:CreateLoading({ Title = say("Hub"), Icon = "zap", TotalSteps = 3, AutoResizeHeight = true })
	Loading:SetMessage(say("Loading")) Loading:SetDescription(say("Finding the game")) Loading:SetCurrentStep(1)
	local side = Loading.Sidebar
	side:AddToggle("Skip", { Text = say("Skip") }) side:AddSlider("Wait", { Text = say("Wait") }) side:AddInput("Key5", { Text = say("Key") })
	settle(1.5) check("loading") also("loading", middles(Loading.ScreenGui.Loading))
	Loading:ShowSidebarPage(true) settle(1.5) check("loading, side page") also("loading, side page", middles(Loading.ScreenGui.Loading))
	Loading:SetErrorMessage(say("It didn't load")) Loading:SetErrorButtons({ Retry = { Title = say("Retry") }, Leave = { Title = say("Leave"), Variant = "Destructive" }, Later = { Variant = "Ghost" } })
	Loading:ShowErrorPage(true) settle(1.5) check("loading, error") also("loading, error", middles(Loading.ScreenGui.Loading))
	Loading:Destroy() settle(1.5)
	for _, e in C.errors do table.insert(out, "ERROR " .. tostring(e.error):gsub("%s+", " ")) end
	return out
end

return { run = run, menu = menu, look = look }
