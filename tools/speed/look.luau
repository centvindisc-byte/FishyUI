--!nocheck
-- Do two builds look and act the same? Both are taken through the same clicks, and at every moment the list of
-- what is on screen is compared. For work that must not change the look; a design update is meant to differ.
local Roblox = require("./roblox")
local Hub = require("./hub")
local Screens = require("./screens")
local Color3, ColorSequence = Roblox.Types.Color3, nil

local function Instance_(C, class) return C.env.Instance.new(class) end

local function play(sources, part, screen)
	math.randomseed(7)
	-- older versions put a setup in front of the demo; this file says that it was already done
	local options = screen and table.clone(Screens[screen]) or {}
	options.images, options.files = "ok", part == "demo" and { ["FishyUI/setup.json"] = '{"SkipLanguage":true,"SkipTheme":true,"SkipFont":true}' } or {}
	local C = Roblox.new(options)
	C.out = function() end
	local moments = {}
	local function shot(name) table.insert(moments, { name = name, list = C.paint() }) end
	local function after(name, ...) -- pictures at so many seconds after now
		local t0 = C.time
		for _, at in { ... } do while C.time < t0 + at - 1e-6 do C.step() end shot(`{name} +{at}s`) end
	end
	local function settle(seconds) local stop = C.time + seconds while C.time < stop do C.step(1 / 15) end end
	ColorSequence = C.env.ColorSequence
	local chunk = function(source, name) return assert(C.env.loadstring(source, "=" .. name)) end
	local Library, Window, fired
	local co = coroutine.create(function()
		Library = chunk(sources.library, "Library")()
		if part == "demo" then
			C.genv.Library = Library
			chunk(sources.demo, "demo")()
			Window, fired = Library.Window, {}
			return
		elseif part == "rare" then
			fired = {}
			Window = Library:CreateWindow({ Title = "Rare", ThemeSelect = false })
			return
		end
		Window, fired = setfenv(Hub, C.env)(Library, chunk(sources.theme, "ThemeManager")(), chunk(sources.save, "SaveManager")())
	end)
	local ok, err = coroutine.resume(co)
	if not ok then error(debug.traceback(co, err), 0) end
	C.flush()
	if part == "load" then after("load", 0, 0.05, 0.3, 1) end
	settle(7)
	shot("at rest")

	local tabs = table.clone(Window.Tabs)
	local Toggles, Options = Library.Toggles, Library.Options
	local function middle(u) local p, s = u.AbsolutePosition, u.AbsoluteSize return p.X + s.X / 2, p.Y + s.Y / 2 + C.opt.inset end
	local function click(u) local x, y = middle(u) C.move(x, y) C.step() C.down(x, y) C.step() C.up(x, y) end
	local function text(want, root) -- something on screen by its words
		for _, d in (root or Library.ScreenGui):GetDescendants() do
			if (d.ClassName == "TextLabel" or d.ClassName == "TextBox" or d.ClassName == "TextButton") and d.Text == want then
				local q, seen = d, true
				while q and q.ClassName ~= "ScreenGui" do if q.ClassName ~= "Folder" and q.Visible == false then seen = false break end q = q.Parent end
				if seen then return d end
			end
		end
		error(`nothing on screen says "{want}"`)
	end
	local function drag(u, dx, dy, n, hold) local x, y = middle(u) C.move(x, y) C.step() C.down(x, y) C.step() if hold then settle(hold) end for i = 1, n do C.move(x + dx * i / n, y + dy * i / n) C.step() end end

	if part == "load" then
		click(text("Combat")) after("open Combat", 0, 0.05, 0.1, 0.2, 0.4, 1, 2)
		C.leave()
		settle(6) shot("Combat at rest")
		click(text("Main", Window.Main.Sidebar)) after("back to Main", 0, 0.05, 0.1, 0.2, 0.4, 1, 2)
		click(text("Main", Window.Main.Sidebar)) after("Main closes its list", 0.05, 0.2, 1)
		click(text("Main", Window.Main.Sidebar)) after("Main opens its list", 0.05, 0.2, 1)
		for _, tab in tabs do tab:Show() settle(7) shot(tab.Name .. " at rest") end
		tabs[2]:Show() C.step() tabs[3]:Show() C.step() tabs[4]:Show() after("three tabs at once", 0.05, 0.3, 2)
		tabs[4]:SelectSection("Player 3") after("a section by name", 0.1, 1)
	elseif part == "controls" then
		click(text("Auto Main")) after("toggle off", 0.03, 0.1, 0.5, 2.5)
		click(text("Auto Main")) after("toggle on", 0.03, 0.1, 0.5, 2.5)
		click(text("Fast mode")) after("toggle with a key", 0.03, 0.1, 0.5, 2.5)
		C.leave() settle(1)
		local tube = tabs[1].Page:FindFirstChild("Tube", true)
		drag(tube, 60, 0, 12) after("slider held", 0, 0.2) C.up() after("slider let go", 0.05, 0.3, 2)
		drag(tube, 300, 0, 6) after("slider to the end", 0, 0.1) C.up() after("slider let go at the end", 0.3, 2)
		C.leave() settle(1)
		click(text("Item 001")) after("list opens", 0.05, 0.2, 0.6)
		click(text("Item 003")) after("list picks", 0.05, 0.4)
		C.leave() settle(2) shot("picked")
		local x, y = middle(text("Auto Main")) C.move(x, y) after("tooltip", 0.2, 0.5, 1) C.leave() after("tooltip gone", 0.1, 0.5)
		tabs[1]:SelectSection("Main 2") settle(8) shot("second card")
		local box = tabs[1].Page:FindFirstChildWhichIsA("TextBox", true)
		click(box) after("field focused", 0.1, 0.8) C.enter("hello") after("typed", 0.1) C.key("Return") after("entered", 0.1, 0.8)
		click(text("Only near me")) after("checkbox", 0.05, 0.12, 0.6)
		tabs[1]:SelectSection("Main 3") settle(2)
		click(text("Run")) after("button", 0.05, 0.3, 1)
		click(text("Reset")) after("button asks again", 0.05, 0.3) click(text("Click again to confirm")) after("button confirmed", 0.05, 0.6)
		C.leave() settle(1)
		click(text("None")) after("listening", 0.2) C.key("G") after("bound", 0.1, 0.5)
		C.key("G") after("key pressed", 0.05, 0.3, 2.5)
		Library.KeybindFrame.Visible = true after("key list", 0.05, 0.5)
		C.key("E") after("key pressed elsewhere", 0.05, 0.5, 2.5)
		Options.Main2Color:SetValueRGB(Color3.new(1, 0, 0)) after("color set", 0.05)
		Library:Notify({ Title = "Hi", Description = "There", Time = 2 }) after("notification", 0.05, 0.3, 1, 3, 4)
	elseif part == "values" then -- values set by a script on tabs that are open, closed and never seen
		tabs[2]:Show() settle(1) tabs[1]:Show() settle(7)
		for _, id in { "Main1", "Farming1", "Combat1", "Shop1" } do
			Toggles[id .. "Auto"]:SetValue(false) Toggles[id .. "Fast"]:SetValue(true)
			Options[id .. "Range"]:SetValue(88) Options[id .. "Delay"]:SetValue(7) Options[id .. "Pick"]:SetValue("Item 150")
			Options[id .. "Many"]:SetValue({ "East", "South", "West", "North" }) Options[id .. "Key"]:SetValue({ "H", "Hold" })
		end
		for _, id in { "Main2", "Farming2", "Combat2", "Shop2" } do
			Options[id .. "Name"]:SetValue("typed by a script") Toggles[id .. "Check"]:SetValue(false) Options[id .. "Color"]:SetValueRGB(Color3.new(0, 1, 0))
			Toggles[id .. "Fast"]:SetDisabled(true) Options[id .. "Range"]:SetDisabled(true) Options[id .. "Name"]:SetDisabled(true) Options[id .. "Pick"]:SetDisabled(true)
			Toggles[id .. "Auto"]:SetText("Renamed") Options[id .. "Range"]:SetText("Renamed range") Options[id .. "Range"]:SetMax(200) Options[id .. "Pick"]:SetValues({ "Only" }) Options[id .. "Pick"]:SetText("Renamed pick")
		end
		for _, id in { "Main3", "Farming3", "Combat3", "Shop3" } do Toggles[id .. "Auto"]:SetVisible(false) Options[id .. "Range"]:SetVisible(false) Options[id .. "Pick"]:SetVisible(false) end
		tabs[3]:UpdateWarningBox({ Title = "Careful", Text = "This one is new." }) tabs[1]:UpdateWarningBox({ Title = "Careful", Text = "This one too.", IsNormal = true })
		settle(7) shot("values on the open tab")
		for _, i in { 2, 3, 7 } do tabs[i]:Show() settle(7) shot(`values on {tabs[i].Name}`) end
		Window:SetTabOrder({ "Shop", "Main" }) after("tabs reordered", 0.1, 1)
	elseif part == "theme" then
		tabs[2]:Show() settle(1) tabs[1]:Show() settle(7)
		for _, name in { "Glacier", "Frost", "Onyx" } do
			Library:SetTheme(name) after(name, 0.05, 0.2, 0.44) settle(7) shot(name .. " at rest")
			for _, i in { 2, 3, 9 } do tabs[i]:Show() after(`{name} {tabs[i].Name}`, 0.02) settle(7) shot(`{name} {tabs[i].Name} at rest`) end
			tabs[1]:Show() settle(7)
		end
		Library:SetFontFamily("Roboto") settle(1) shot("font") tabs[4]:Show() settle(7) shot("font on another tab")
		Library:SetAccentGradient(ColorSequence.new(Color3.new(1, 0, 0), Color3.new(0, 0, 1))) settle(1) shot("accent") tabs[5]:Show() settle(7) shot("accent on another tab")
		Library:ApplyScheme({ AccentColor = Color3.new(0, 1, 0), Accent = Color3.new(0, 1, 0) }) settle(1) shot("scheme") tabs[4]:Show() settle(7) shot("scheme on another tab")
	elseif part == "window" then
		Library:Toggle(false) after("minimise", 0.02, 0.1, 0.3, 0.6, 2, 5)
		Toggles.Main1Auto:SetValue(false) Options.Main1Range:SetValue(90)
		local x, y = middle(Library.Window.Bubble) C.move(x, y) after("bubble hovered", 0.1, 0.6) C.leave() after("bubble left", 0.1, 0.6)
		click(Library.Window.Bubble) after("restore", 0.1, 0.4, 0.6, 2) settle(6) shot("restored")
		drag(text("Combat"), 60, -80, 20, 0.3) after("tab carried", 0, 0.3) C.up() after("tab dropped", 0.1, 0.4, 2)
		C.leave() settle(6)
		drag(text("Speed Hub"), -900, 0, 10) C.up() after("rail", 0.1, 0.4, 2)
		local rail = Library.ScreenGui:FindFirstChild("EdgeRail") or Library.Window.Bubble
		if rail then local _, ry = middle(rail) C.move(20, ry) after("rail hovered", 0.5) C.leave() after("rail left", 0.5) end
		Library:Toggle() after("back from the rail", 0.1, 0.6, 2) settle(6) shot("back")
		C.resize(900, 420) settle(1) shot("small screen") C.resize(1600, 900) settle(1)
		Window:SetCornerRadius(6) Window:SetTitle("New title") Window:SetFooter("new footer") settle(1) shot("retitled")
		if tabs[1].Page.Parent.Parent:FindFirstChild("Attachments") then Window._W.PinControl({ Kind = "Slider", Key = "x", Title = "Range", Object = Options.Farming1Range }) after("pinned", 0.1, 1) Options.Farming1Range:SetValue(12) after("pinned value", 0.5) end
		Library:Unload() settle(1) shot("unloaded")
	end
	if part == "phone" then -- the same both ways up, and turned over in between
		local w, h = options.viewport[1], options.viewport[2]
		for turn = 1, 3 do
			for _, i in { 1, 2, 9 } do tabs[i]:Show() after(`{turn} {tabs[i].Name}`, 0.05, 0.3) settle(6) shot(`{turn} {tabs[i].Name} at rest`) end
			tabs[1]:Show() settle(6)
			drag(tabs[1].Page:FindFirstChild("Tube", true), 60, 0, 12) after("slider held", 0, 0.2) C.up() after("slider let go", 0.3, 2)
			for _, y in { 40, 200, 400 } do tabs[1].Scroller.CanvasPosition = C.env.Vector2.new(0, y) after(`scrolled {y}`, 0, 0.3) end
			Library:Toggle(false) after("minimise", 0.1, 0.4, 2, 6) Library:Toggle(true) after("restore", 0.1, 0.4, 2) settle(6)
			if turn % 2 == 1 then C.resize(h, w) else C.resize(w, h) end after("turned", 0, 0.05, 0.3, 2)
		end
		local tab = Window:AddTab("Late") tab:AddLeftGroupbox("Late box") after("a tab added while open", 0, 0.3) tab:Show() after("and shown", 0.1, 1)
		Window:SetTabOrder({ "Shop", "Main" }) after("tabs reordered", 0.1, 1)
	elseif part == "resize" then
		for _, i in { 2, 3, 1 } do tabs[i]:Show() settle(7) end
		local grip = Library.ScreenGui:FindFirstChild("ResizeGrip", true)
		drag(grip, 260, 120, 20) after("pulled wider", 0, 0.1) tabs[2]:Show() after("another tab while held", 0, 0.05, 0.3) C.up() C.leave()
		for _, i in { 3, 4, 1 } do tabs[i]:Show() after(`wide {tabs[i].Name}`, 0, 0.05, 0.3) settle(6) shot(`wide {tabs[i].Name} at rest`) end
		Library:Toggle(false) settle(1) tabs[2]:Show() Library:Toggle(true) after("back on another tab", 0.1, 0.3) settle(6) shot("back at rest")
		drag(grip, -420, -200, 20) after("pulled narrower", 0, 0.1) C.up() C.leave()
		Options.Farming1Pick:SetValue("Item 150") Options.Main1Pick:SetValue("Item 002") Options.Farming1Range:SetValue(12)
		for _, i in { 3, 4, 9, 1 } do tabs[i]:Show() after(`narrow {tabs[i].Name}`, 0, 0.05, 0.3) settle(6) shot(`narrow {tabs[i].Name} at rest`) end
	elseif part == "editor" then
		Library:OpenCustomize() after("editor opens", 0.05, 0.15, 0.4, 1) settle(5) shot("editor at rest")
		local field = Library.ScreenGui:FindFirstChild("ColorField", true)
		drag(field, 60, 20, 12) after("color held", 0, 0.2) C.up() after("color let go", 0.1, 0.6) settle(3) shot("painted")
		tabs[2]:Show() after("another tab", 0.1, 0.5) settle(6) shot("another tab at rest")
		tabs[1].Scroller.CanvasPosition = C.env.Vector2.new(0, 300) tabs[1]:Show() settle(6) shot("scrolled down")
		Library:CloseCustomize() after("editor closes", 0.05, 0.15, 0.4, 1) settle(5) shot("closed")
		Library:SetTheme("Frost") after("Frost", 0.05, 0.2) tabs[1].Scroller.CanvasPosition = C.env.Vector2.new(0, 0) after("scrolled up again", 0.1, 0.3) settle(5) shot("Frost at rest")
		Library:Toggle(false) after("minimise", 0.1, 0.4) Library:Toggle(true) after("back halfway", 0.05, 0.1, 0.3, 1) settle(5) shot("back")
		if Library.SetDPIScale then Library:SetDPIScale(80) after("smaller", 0.05, 0.3) settle(3) shot("smaller at rest") end
	elseif part == "demo" then
		for _, tab in tabs do tab:Show() settle(7) shot(tab.Name) end
		for name, option in Options do if option.Type == "Slider" then option:SetValue(option.Max) elseif option.Type == "Input" then option:SetValue("12") end end
		for _, toggle in Toggles do toggle:SetValue(not toggle.Value) end
		settle(12)
		for _, tab in tabs do tab:Show() settle(12) shot(tab.Name .. " changed") end
	elseif part == "rare" then -- what few scripts use, on a tab that is open and on one that is not
		local function note(name) return function(v) table.insert(fired, `{name}={tostring(v)}`) end end
		local function fill(tab, id)
			local box = tab:AddLeftTabbox()
			local one, two = box:AddTab("One"), box:AddTab("Two")
			one:AddToggle(id .. "a", { Text = "In one", Callback = note(id .. "a") }):AddColorPicker(id .. "c", { Default = Color3.new(1, 0, 0), Transparency = 0.5 }):AddKeyPicker(id .. "k", { Default = "V", Mode = "Hold" })
			two:AddSlider(id .. "s", { Text = "In two", Min = 1, Max = 5, Default = 2, Tooltip = "tip", Callback = note(id .. "s") })
			local named = tab:AddRightTabbox("Named")
			named:AddTab("Only"):AddLabel("A label")
			local group = tab:AddRightGroupbox("Group", "zap")
			local label = group:AddLabel(id .. "l", { Text = "Wrapped <b>text</b> that goes on for more than a line in a card", DoesWrap = true })
			local plain = group:AddLabel("Plain")
			group:AddDropdown(id .. "p", { Values = { a = "Alpha", b = "Beta" }, Default = "b", Placeholder = "none", Callback = note(id .. "p") })
			group:AddDropdown(id .. "q", { Text = "Players", SpecialType = "Player", AllowNull = true })
			group:AddDropdown(id .. "n", { Text = "Nothing", Values = {}, Disabled = true })
			group:AddInput(id .. "i", { Text = "Number", Numeric = true, Default = "5", MaxLength = 4, Finished = true, Callback = note(id .. "i") })
			group:AddSlider(id .. "z", { Text = "Hidden", Visible = false, Rounding = 2, Prefix = "x", Default = 3.14159 })
			group:AddCheckbox(id .. "b", { Text = "Risky", Risky = true, Disabled = true, DisabledTooltip = "no" })
			local b1 = group:AddButton("One", note(id .. "one"))
			local b2 = b1:AddButton({ Text = "Two", Risky = true, Func = note(id .. "two") })
			local b3 = b2:AddButton({ Text = "Three", Disabled = true })
			group:AddPalette(id .. "g", { Text = "Ramp" })
			local outer = group:AddDependencyBox()
			outer:AddToggle(id .. "d", { Text = "Outer" })
			local inner = outer:AddDependencyBox()
			inner:AddLabel("Inner")
			inner:SetupDependencies({ { Library.Toggles[id .. "d"], true } })
			outer:SetupDependencies({ { Library.Toggles[id .. "a"], true } })
			return { box = box, one = one, two = two, label = label, plain = plain, b1 = b1, b2 = b2, b3 = b3, group = group }
		end
		local first, second = Window:AddTab({ Name = "First", Description = "table form" }), Window:AddTab("Second", "zap")
		local third = Window:AddTab("Third")
		local views = { fill(first, "f"), fill(second, "s"), fill(third, "t") }
		tabs = table.clone(Window.Tabs)
		settle(7) shot("first")
		for i, id in { "f", "s", "t" } do
			local v = views[i]
			v.label:SetText("Shorter") v.plain:SetText("Plainer") v.plain:SetVisible(i ~= 2)
			v.b1:SetText("Uno") v.b2:SetVisible(false) v.b3:SetDisabled(false)
			Toggles[id .. "a"]:SetValue(true) Toggles[id .. "d"]:SetValue(true) Toggles[id .. "b"]:SetValue(true)
			Options[id .. "s"]:SetValue(4) Options[id .. "p"]:SetValue("a") Options[id .. "q"]:SetValue("Joined") Options[id .. "i"]:SetValue("77") Options[id .. "z"]:SetVisible(true) Options[id .. "z"]:SetValue(50.555)
			Options[id .. "c"]:SetValue({ 0.5, 1, 1 }, 0.2) Options[id .. "k"]:SetValue({ "B", "Toggle" })
			if i ~= 1 then v.two:Show() end
		end
		C.key("B") C.setPlayers(3)
		settle(3) shot("first changed")
		for _, tab in tabs do tab:Show() settle(8) shot(tab.Name .. " opened") end
		for i, v in views do v.one:Show() end settle(2) shot("other tab of the box")
		for i, v in views do -- fields scripts reach for
			for _, x in { v.group.Frame, v.group.Card, v.label.Instance, v.b1.Holder, v.one.Frame, v.box.Card, tabs[i].Page, tabs[i].Scroller, Toggles.sa.Container } do table.insert(fired, x.ClassName) end
		end
		local late = Window:AddTab("Late")
		table.insert(fired, tostring(late.Page.ClassName)) table.insert(fired, late:AddLeftGroupbox("G").Frame.ClassName)
		local kid = Instance_(C, "Frame") kid.Size = C.env.UDim2.fromOffset(50, 50) kid.Parent = late:AddRightGroupbox("H").Frame
		late:Show() settle(8) shot("late tab with a script's own frame in it")
	end
	table.insert(moments, { name = "callbacks", list = fired })
	local err_ = {}
	for _, e in C.errors do table.insert(err_, e.error) end
	for _, l in C.logs do if l.level == "warn" then table.insert(err_, l.text) end end
	table.insert(moments, { name = "errors", list = err_ })
	return moments
end

return function(a, b, part, screen)
	local A, B = play(a, part, screen), play(b, part, screen)
	if screen then part = `{screen} {part}` end
	local bad = 0
	for i = 1, math.max(#A, #B) do
		local p, q = A[i], B[i]
		if not p or not q then print(`{part}: one build has more moments`) bad += 1 break end
		-- what one shows and the other doesn't, whatever its place in the list; then the order
		local count, gone, new, moved = {}, {}, {}, false
		for _, line in q.list do count[line] = (count[line] or 0) + 1 end
		for _, line in p.list do if (count[line] or 0) > 0 then count[line] -= 1 else table.insert(gone, line) end end
		for _, line in q.list do if count[line] > 0 then count[line] -= 1 table.insert(new, line) end end
		-- the backdrop's specks may be a step of opacity apart that no eye can see (1/128)
		for j = #gone, 1, -1 do
			local head, alpha, tail = gone[j]:match('^(.-"bg":%[[^,]+,[^,]+,[^,]+,)([%d%.]+)(%].*)$')
			for k = #new, 1, -1 do
				local h, a, t = new[k]:match('^(.-"bg":%[[^,]+,[^,]+,[^,]+,)([%d%.]+)(%].*)$')
				if head and h == head and t == tail and math.abs(a - alpha) < 0.0085 then table.remove(gone, j) table.remove(new, k) break end
			end
		end
		if #gone + #new == 0 and #count == 0 then for j, line in p.list do if q.list[j] ~= line and not line:find('"bg":', 1, true) then moved = true end end end
		if #gone + #new > 0 or moved then
			bad += 1
			print(`{part}: {p.name}: {moved and "same things, another order" or `{#gone} gone, {#new} new, of {#p.list}`}`)
			for j = 1, math.min(3, math.max(#gone, #new)) do print(`    was {tostring(gone[j]):sub(1, 400)}`) print(`    now {tostring(new[j]):sub(1, 400)}`) end
		end
	end
	-- an error or a warning in either build is worth reading even when both give it
	for name, moments in { was = A, now = B } do for _, m in moments do if m.name == "errors" then for _, e in m.list do print(`{part}: error ({name}): {e}`) end end end end
	print(`{part}: {#A} moments, {#(A[#A - 1].list)} callbacks, {bad} differ`)
	return bad
end
