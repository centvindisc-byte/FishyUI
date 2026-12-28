--!nocheck
-- Checks for what elements, pickers and notifications can do. See test.luau for what a check gets.
local Screens = require("./screens")
local function named(root, name) for _, d in root:GetDescendants() do if d.Name == name then return d end end return nil end
local function count(set) local n = 0 for _ in set do n += 1 end return n end

return function(check, same, keys)
local function quiet(t) same(table.concat(t.C.errors, " | "), "", "errors") same(table.concat(t.C.logs, " | "), "", "warnings") end
local function gone(t) -- unloads, and nothing may be left
	quiet(t)
	t.settle(2) t.Library:Unload() t.settle(1) -- a sound may still be in the making
	local left = t.C.live()
	same(left.parented, 0, "instances left: " .. table.concat(left.roots, " ")) same(table.concat(left.connections, ", "), "", "connections left")
end

------------------------------------------------------------------------------------------------------- Destroy
local function everything(t, box)
	local e = {}
	e.Toggle = box:AddToggle("T", { Text = "Alpha" }) e.Slider = box:AddSlider("S", { Text = "Beta" })
	e.Dropdown = box:AddDropdown("D", { Text = "Gamma", Values = { "a" } }) e.Input = box:AddInput("I", { Text = "Delta" })
	e.Label = box:AddLabel("L", { Text = "Epsilon" }) e.Button = box:AddButton("B", { Text = "Zeta" }) e.Divider = box:AddDivider("Eta")
	e.Stats = box:AddStats("St", { Text = "Theta" }) e.Palette = box:AddPalette("P", { Text = "Iota" })
	e.Toggle:AddKeyPicker("K", { Default = "J" }):AddColorPicker("C", {})
	e.Key, e.Color = t.Library.Options.K, t.Library.Options.C
	return e
end
for _, built in { true, false } do
	check(`Destroy takes every kind of element away, {built and "shown" or "before its tab opened"}`, function(t)
		t.window() t.settle(1)
		local tab = t.Window:AddTab("Other")
		local box, L = tab:AddLeftGroupbox("Card"), t.Library
		local function live() local n = 0 for _, d in (rawget(box, "Frame") or t.Window.Main):GetDescendants() do n += 1 end return n end
		if built then tab:Show() t.settle(1) end
		local before = built and live()
		local e = everything(t, box)
		local label, unnamed = box:AddLabel("no idx"), box:AddButton("no idx either", function() end)
		same(L.Buttons.B, e.Button, "Buttons") same(L.Labels[1], label, "a label without an idx") same(table.find(L.Buttons, unnamed) ~= nil, true, "a button without one")
		same(#box.Elements, 11, "Elements")
		L.KeybindFrame.Visible = true t.settle(0.5)
		same(t.find("Alpha", L.KeybindFrame) ~= nil, true, "its keybind row")
		local found = #t.Window._W.Found
		for _, x in e do x:Destroy() x:Destroy() same(x.Destroyed, true, "Destroyed") end
		label:Destroy() unnamed:Destroy()
		same(count(L.Toggles) + count(L.Options) + count(L.Labels) + count(L.Buttons), 0, "left in the tables")
		same(#t.Window._W.Found, 0, `left in the search, of {found}`) same(#box.Elements, 0, "left in Elements")
		t.settle(0.5)
		same(t.find("Alpha", L.KeybindFrame), nil, "its keybind row after that")
		if built then same(live(), before, "instances in the card") else
			tab:Show() t.settle(1)
			for _, word in { "Alpha", "Beta", "Gamma", "Delta", "Epsilon", "Zeta", "Eta", "Iota" } do same(t.find(word, box.Frame), nil, word) end
		end
		t.C.key("J") t.settle(0.2)
		gone(t)
	end)
end
check("an element that took the idx of another one stays when that goes", function(t)
	local box = t.window()
	local old, new = box:AddToggle("T", {}), box:AddToggle("T", {})
	old:Destroy()
	same(t.Library.Toggles.T, new, "Toggles.T")
	quiet(t)
end)
check("a dependent part goes by its other conditions once one is destroyed", function(t)
	local box = t.window()
	local a, b = box:AddToggle("A", {}), box:AddToggle("B", { Default = true })
	local deps = box:AddDependencyBox() deps:SetupDependencies({ { a, true }, { b, true } }) t.settle(0.5)
	same(deps.Frame.Visible, false, "both")
	a:Destroy()
	same(deps.Frame.Visible, true, "one of them")
end)
check("Destroy closes what the element has open, and lets go of the players", function(t)
	local box = t.window()
	local d = box:AddDropdown("D", { SpecialType = "Player" }) local tog = box:AddToggle("T", {}):AddKeyPicker("K", {}):AddColorPicker("C", {})
	t.settle(1)
	local signals, before = #t.Library.Signals, #t.C.live().connections
	t.click(named(box.Frame, "Field")) t.settle(0.6)
	same(named(t.Window.Holder, "DropdownDrawer") ~= nil, true, "the list")
	d:Destroy() t.settle(1)
	same(named(t.Window.Holder, "DropdownDrawer"), nil, "the list after that") same(#t.Library.Signals, signals - 2, "signals")
	for _, thing in { { "Keycap", "KeyCard", "K" }, { "ColorOrb", "ColorPanel", "C" } } do
		t.click(named(box.Frame, thing[1])) t.settle(0.6)
		same(named(t.Window.Holder, thing[2]) ~= nil, true, thing[2])
		t.Library.Options[thing[3]]:Destroy() t.settle(1)
		same(named(t.Window.Holder, thing[2]), nil, thing[2] .. " after that")
	end
	same(#t.C.live().connections < before, true, "connections")
	t.C.setPlayers(4) t.settle(0.2)
	gone(t)
end)
check("a second button goes alone, and the first takes the row along", function(t)
	local box = t.window()
	local one = box:AddButton("One", function() end) local two = one:AddButton("Two", function() end) t.settle(1)
	same(one.SubButton, two, "SubButton") same(two.Type, "SubButton", "Type")
	local wide = one.Holder.AbsoluteSize.X
	two:Destroy() t.settle(0.2)
	same(one.Holder.AbsoluteSize.X > wide * 1.8, true, "the first fills the row")
	one:AddButton("Three", function() end) one:Destroy()
	same(count(t.Library.Buttons), 0, "Buttons") same(named(box.Frame, "Buttons"), nil, "the row")
	quiet(t)
end)

------------------------------------------------------------------------------------------------------- options they share
check("Changed is what OnChanged sets, and Visible and Disabled count from the start", function(t)
	local box, heard = t.window(), {}
	local function on(name) return function(v) heard[name] = v end end
	local made = {
		T = box:AddToggle("T", { Changed = on("T"), Visible = false }), S = box:AddSlider("S", { Changed = on("S"), Visible = false }),
		D = box:AddDropdown("D", { Values = { "a" }, Changed = on("D"), Visible = false }), I = box:AddInput("I", { Changed = on("I"), Visible = false }),
	}
	local label, button, line = box:AddLabel({ Text = "x", Visible = false, Idx = "L" }), box:AddButton({ Text = "b", Visible = false, Idx = "B" }), box:AddDivider({ Visible = false })
	same(t.Library.Labels.L, label, "Idx of a label") same(t.Library.Buttons.B, button, "Idx of a button")
	t.settle(1)
	for name, x in made do same(x.Holder.Visible, false, name) end
	same(label.Holder.Visible, false, "label") same(button.Holder.Parent.Visible, false, "button") same(line.Holder.Visible, false, "divider")
	for name, x in made do x:SetVisible(true) same(x.Holder.Visible, true, name) end
	made.T:SetValue(true) made.S:SetValue(3) made.D:SetValue("a") made.I:SetValue("i")
	same(heard.T, true, "toggle") same(heard.S, 3, "slider") same(heard.D, "a", "list") same(heard.I, "i", "input")
	heard = {}
	for _, x in made do x:RunChanged() end
	same(keys(heard), "D I S T", "RunChanged")
	made.T:OnChanged(on("other")) made.T:RunChanged() same(heard.other, true, "OnChanged")
	quiet(t)
end)
check("a value set by hand shows after Display", function(t)
	local box = t.window()
	local slider, toggle, list = box:AddSlider("S", {}), box:AddToggle("T", {}), box:AddDropdown("D", { Values = { "a", "b" } }) t.settle(1)
	slider.Value = 7 slider:Display() toggle.Value = true toggle:Display() toggle:UpdateColors() list.Value = "b" list:Display() list:RefreshPool() list:BuildDropdownList()
	same(t.find("7") ~= nil, true, "slider") same(t.find("b") ~= nil, true, "list")
	box:AddLabel("x"):Display()
	quiet(t)
end)
check("the forms of a label, a button and a divider", function(t)
	local box, L = t.window(), t.Library
	same(L.Labels.a, nil, "none yet")
	local a = box:AddLabel("Words", false, "a") same(L.Labels.a, a, "(text, wrap, idx)")
	local big = box:AddLabel({ Text = "Big", Size = 20 })
	local ran = 0
	local b = box:AddButton("Go", function() ran += 1 end, "go") same(L.Buttons.go, b, "(text, fn, idx)")
	local sub = b:AddButton("sub", { Text = "Sub", Callback = function() ran += 10 end }) same(L.Buttons.sub, sub, "(idx, o)")
	local plain, words, far = box:AddDivider(), box:AddDivider("Part two"), box:AddDivider({ Text = "Far", MarginTop = 20, Margin = 4 })
	t.settle(1)
	same(big.TextLabel.TextSize, 20, "Size") same(big.Holder.AbsoluteSize.Y >= 20, true, "its row")
	t.click(t.find("Go")) t.click(t.find("Sub")) same(ran, 11, "clicks")
	same(plain.Holder.AbsoluteSize.Y, 10, "a plain one") same(far.Holder.AbsoluteSize.Y, 40, "margins") same(t.find("Part two") ~= nil, true, "its words")
	same(t.find("Far").AbsolutePosition.Y, far.Holder.AbsolutePosition.Y + 20, "margin above")
	words:SetVisible(false) same(t.find("Part two"), nil, "hidden") words:SetVisible(true) words:Destroy() same(t.find("Part two"), nil, "destroyed")
	gone(t)
end)
check("a button's icon can be set, changed and taken off", function(t)
	local box = t.window()
	local b = box:AddButton({ Text = "Go", Icon = "zap", Func = function() end }) t.settle(1)
	same(named(b.Holder, "Icon") ~= nil, true, "Icon")
	b:SetIcon("rbxassetid://123") same(named(b.Holder, "Icon").Image, "rbxassetid://123", "an asset")
	b:SetDisabled(true) b:SetDisabled(false) t.click(b.Holder)
	b:SetIcon(nil) same(named(b.Holder, "Icon"), nil, "none") same(t.find("Go").Size.X.Offset, -12, "the words have the room again")
	gone(t)
end)

------------------------------------------------------------------------------------------------------- inputs and sliders
local function typed(t, words, enter)
	t.click(t.Tab.Page:FindFirstChildWhichIsA("TextBox", true)) t.C.erase(40) t.C.enter(words)
	if enter then t.C.key("Return") else t.C.move(5, 5) t.C.down(5, 5) t.C.up(5, 5) end
	t.settle(0.3)
end
check("an input judges what is typed", function(t)
	local heard = {}
	local i = t.window():AddInput("I", { Default = "10", EmptyReset = "0", VerifyValue = function(s) return tonumber(s) ~= nil end, ClearTextOnBlur = true, Callback = function(v) table.insert(heard, v) end })
	t.settle(1)
	same(i.Finished, true, "Finished")
	local box = t.Tab.Page:FindFirstChildWhichIsA("TextBox", true)
	typed(t, "25", true) same(i.Value, "25", "good") typed(t, "x", true) same(i.Value, "0", "refused") same(box.Text, "0", "shown")
	typed(t, "77", false) same(i.Value, "0", "left without Enter") same(box.Text, "0", "and put back")
	i:SetValue("no") same(i.Value, "0", "SetValue") same(table.concat(heard, " "), "25 0 0", "callbacks")
	quiet(t)
end)
check("an input that may not be empty, and defaults that are refused", function(t)
	local box = t.window()
	local i = box:AddInput("I", { Default = "a", AllowEmpty = false }) t.settle(1)
	typed(t, "", true) same(i.Value, "---", "emptied") i:SetValue("  ") same(i.Value, "---", "spaces")
	same(box:AddInput("J", { Default = "bad", EmptyReset = "ok", VerifyValue = function() return false end }).Value, "ok", "default")
	same(box:AddInput("K", {}).Value, "", "an ordinary one")
	quiet(t)
end)
check("a slider shows its value in a script's own words", function(t)
	local box = t.window()
	local s = box:AddSlider("S", { Max = 10, FormatDisplayValue = function(self, v) return if v == 10 then "Max" elseif v > 5 then nil else `{v} of {self.Max}` end })
	local m = box:AddSlider("M", { Max = 10, HideMax = false, Prefix = "$" }) t.settle(1)
	same(t.find("0 of 10") ~= nil, true, "its words") s:SetValue("10") same(t.find("Max") ~= nil, true, "a text as the value") s:SetValue(6) same(t.find("6") ~= nil, true, "nil: the usual")
	same(t.find("$0/$10") ~= nil, true, "HideMax = false")
	quiet(t)
end)

------------------------------------------------------------------------------------------------------- dropdowns
local function openList(t, d) t.click(named(d.Holder, "Field")) t.settle(0.6) return named(t.Window.Holder, "DropdownDrawer") end
check("a list has lines, words of its own and pictures", function(t)
	local box, L = t.window(), t.Library
	local d = box:AddDropdown("D", { Values = { L:DropdownDivider("Fruit"), "apple", "pear", L:DropdownDivider(), "car" }, Default = "apple", ValueImages = { apple = "zap", car = 5 },
		FormatListValue = function(v) return `<b>{v:upper()}</b>` end, FormatDisplayValue = function(v) return "my " .. v end, Searchable = true, MaxVisibleDropdownItems = 3 })
	t.settle(1)
	same(t.find("my apple") ~= nil, true, "the field") same(named(d.Holder, "Icon") ~= nil, true, "its picture")
	local panel = openList(t, d)
	same(t.find("Fruit", panel) ~= nil, true, "a line's title") same(t.find("<b>PEAR</b>", panel).RichText, true, "words in the list")
	same(panel.AbsoluteSize.Y, 12 + 38 + 3 * 32, "three rows and a search line")
	t.C.move(t.middle(panel:FindFirstChildWhichIsA("TextBox", true))) t.click(panel:FindFirstChildWhichIsA("TextBox", true)) t.C.enter("pea") t.settle(0.2)
	same(t.find("Fruit", panel) ~= nil, true, "the title of what was found") same(t.find("<b>CAR</b>", panel), nil, "the rest")
	t.click(t.find("<b>PEAR</b>", panel)) t.settle(1)
	same(d.Value, "pear", "value") same(t.find("my pear") ~= nil, true, "the field after that") same(t.find("my pear").Position.X.Offset, 12, "no picture, no room for one")
	d:AddValueImages({ pear = "map" }) same(t.find("my pear").Position.X.Offset, 36, "AddValueImages") d:SetValueImages({}) same(t.find("my pear").Position.X.Offset, 12, "SetValueImages")
	gone(t)
end)
check("a list's lines are never picked, and values keep to their kind", function(t)
	local box, L = t.window(), t.Library
	local d = box:AddDropdown("D", { Values = { "a", L:DropdownDivider("x"), "b" }, Multi = true, DisabledValues = { "a" } }) t.settle(1)
	openList(t, d) t.click(t.find("Pick all")) same(keys(d.Value), "b", "Pick all")
	d:AddDisabledValues("b") same(keys(d.DisabledValues), "a b", "disabled") t.settle(0.5)
	d:SetValue("a") same(keys(d.Value), "a", "one value") d:SetValue("") same(keys(d.Value), "", "none") d:SetValue({ "a", "b" }) same(d:GetActiveValues(true), 2, "how many") same(#d:GetActiveValues(), 2, "which")
	local map = box:AddDropdown("M", { Values = { x = "X" } }) map:AddValues("y") map:SetValue("y") same(map.Values.y, "y", "added to a map") same(map.Values.x, "X", "still there")
	quiet(t)
end)
check("players come with their faces", function(t)
	local box, seen = t.window(), nil
	local d = box:AddDropdown("D", { Text = "Who", SpecialType = "Player", EnablePlayerImages = true, FormatValue = function(p) seen = p return typeof(p) == "string" and p or p.Name end }) t.settle(1)
	local panel = openList(t, d) local face = named(panel:FindFirstChildWhichIsA("ScrollingFrame", true), "Icon")
	same(face.Image, "rbxthumb://type=AvatarHeadShot&id=2&w=48&h=48", "picture") same(t.env.typeof(seen), "Instance", "what a script's own words are made of")
	t.click(face.Parent) t.settle(0.6) same(d.Value, "Player2", "value") same(named(d.Holder, "Icon") ~= nil, true, "in the field")
	gone(t)
end)
check("a list of the teams follows them", function(t)
	local teams = t.env.game:GetService("Teams")
	local function add(name) local team = t.env.Instance.new("Team") team.Name = name team.Parent = teams return team end
	local red = add("Red")
	local d = t.window():AddDropdown("D", { SpecialType = "Team", Default = "Red" }) t.settle(1)
	same(d.Value, "Red", "value")
	local blue = add("Blue") t.settle(0.5)
	local panel = openList(t, d) t.click(t.find("Blue", panel)) t.settle(0.6) same(d.Value, "Blue", "one that came later")
	red:Destroy() t.settle(0.5) panel = openList(t, d) same(t.find("Red", panel), nil, "one that is gone")
	blue:Destroy()
	gone(t)
end)
check("rows of a list are picked by pulling over them", function(t)
	local box, calls = t.window(), 0
	local d = box:AddDropdown("D", { Values = { "a", "b", "c", "d" }, Multi = true, Default = { "c" }, DragSelect = true, DisabledValues = { "b" }, Callback = function() calls += 1 end }) t.settle(1)
	local panel = openList(t, d)
	local x, y = t.middle(t.find("a", panel)) local _, to = t.middle(t.find("d", panel)) local _, back = t.middle(t.find("c", panel))
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
	same(keys(d.Value), "a c", "the first") t.C.move(x, to) t.C.step() same(keys(d.Value), "a d", "over all four") t.C.move(x, back) t.C.step() same(keys(d.Value), "a", "and one back")
	same(calls, 0, "callbacks while it lasts") t.C.up(x, back) t.C.step() same(calls, 1, "callbacks after it")
	d:SetDragSelect(false) t.settle(1) panel = openList(t, d) t.click(t.find("d", panel)) same(keys(d.Value), "a d", "a click")
	gone(t)
end)

------------------------------------------------------------------------------------------------------- key pickers
check("a key with modifiers runs only while they are held", function(t)
	local box, L = t.window(), t.Library
	local state, args
	box:AddLabel("Key"):AddKeyPicker("K", { Default = "E", DefaultModifiers = { "LCtrl", "Nonsense" }, Callback = function(on) state = on end, ChangedCallback = function(...) args = { ... } end })
	t.settle(1)
	local k = L.Options.K
	same(table.concat(k.Modifiers, " "), "LCtrl", "Modifiers") same(k.DisplayValue, "LCtrl + E", "DisplayValue") same(named(box.Frame, "Keycap").Text, "LCtrl + E", "the cap")
	t.C.key("E") t.settle(0.1) same(state, nil, "E alone")
	t.C.key("LeftControl", "down") t.C.key("E") t.settle(0.1) same(state, true, "with Ctrl") t.C.key("LeftControl", "up")
	k:SetValue({ "G", "Hold", { "LShift", "LAlt" } }) same(args[1], "G", "the key's name") same(args[2][2], t.env.Enum.KeyCode.LeftAlt, "its modifiers")
	k:SetValue({ "H" }) same(k.DisplayValue, "LShift + LAlt + H", "modifiers stay unless given") k:SetValue({ "H", "Hold", {} }) same(k.DisplayValue, "H", "taken off")
	k:SetValue({ "H", "Hold", { "LShift" } }) t.C.key("LeftShift", "down") t.C.key("H", "down") t.settle(0.1) same(state, true, "held") t.C.key("LeftShift", "up") t.settle(0.1) same(state, false, "one of them let go") t.C.key("H", "up")
	t.addons() t.Save:Save("m") k:SetValue({ "J", "Toggle", {} }) t.Save:Load("m") same(k.DisplayValue, "LShift + H", "after a config")
	t.env.writefile("Test/settings/old.json", '{"objects":[{"type":"KeyPicker","idx":"K","key":"M","mode":"Toggle"}]}') t.Save:Load("old") same(k.Value .. k.Mode, "MToggle", "a config from before")
	L.ToggleKeybind = k k:SetValue({ "M", "Toggle", { "LCtrl" } }) t.C.key("M") t.settle(0.5) same(L.Toggled, true, "the menu's key without its modifier")
	t.C.key("LeftControl", "down") t.C.key("M") t.C.key("LeftControl", "up") t.settle(0.5) same(L.Toggled, false, "and with it")
	quiet(t)
end)
check("the player binds a key, a pair, or a modifier by itself", function(t)
	local box, L = t.window(), t.Library
	box:AddLabel("Key"):AddKeyPicker("K", { Blacklisted = { "P" }, WhitelistedModifiers = { "LShift", "LCtrl" } }) t.settle(1)
	local k, cap = L.Options.K, named(box.Frame, "Keycap")
	local function wait() t.click(cap) t.settle(0.5) end
	wait() t.C.key("P") t.settle(0.1) same(k.Value, "None", "one that is not allowed") t.C.key("LeftAlt") t.settle(0.1) same(k.Value, "None", "a modifier that is not") t.C.key("Q") t.settle(0.1) same(k.DisplayValue, "Q", "a key")
	t.C.key("Escape") t.Window._W:ClosePopup() t.settle(1)
	wait() t.C.key("LeftShift", "down") t.settle(0.1) same(cap.Text, "LShift + ...", "while the first is held") t.C.key("X") t.C.key("LeftShift", "up") t.settle(0.1) same(k.DisplayValue, "LShift + X", "a pair")
	t.Window._W:ClosePopup() t.settle(1)
	wait() t.C.key("LeftControl") t.settle(0.1) same(k.DisplayValue, "LeftControl", "a modifier alone") t.Window._W:ClosePopup() t.settle(1)
	wait() t.C.key("LeftShift", "down") t.C.key("Backspace") t.C.key("LeftShift", "up") t.settle(0.1) same(k.DisplayValue, "None", "cleared")
	gone(t)
end)
check("a key presses a button", function(t)
	local box, ran = t.window(), {}
	local b = box:AddButton({ Text = "Go", Func = function(byKey) table.insert(ran, tostring(byKey)) end })
	same(b:AddKeyPicker("K", { Default = "F", Mode = "Press", Clicked = function() table.insert(ran, "clicked") end }), b, "returns the button") t.settle(1)
	local k, cap = t.Library.Options.K, named(b.Holder, "Keycap")
	same(k.Mode, "Press", "Mode") same(cap.Text, "F", "the cap") same(cap.AbsolutePosition.X >= t.find("Go").AbsolutePosition.X + t.find("Go").AbsoluteSize.X, true, "beside the words")
	t.click(t.find("Go")) t.C.key("F") t.settle(0.1) same(table.concat(ran, " "), "nil clicked true", "a click and a key") same(k:GetState(), false, "state after it")
	b:SetDisabled(true) t.C.key("F") k:DoClick() same(#ran, 3, "disabled") b:SetDisabled(false) k:DoClick() same(#ran, 5, "DoClick")
	b:Destroy() same(t.Library.Options.K, nil, "it goes with the button") t.C.key("F") same(#ran, 5, "after that")
	gone(t)
end)
check("a press waits for the one before it when asked to", function(t)
	local n = 0
	t.window():AddLabel("L"):AddKeyPicker("K", { Default = "F", Mode = "Press", WaitForCallback = true, Callback = function() n += 1 t.env.task.wait(1) end }) t.settle(0.5)
	t.C.key("F") t.C.key("F") t.settle(0.2) same(n, 1, "while it runs") same(t.Library.Options.K:GetState(), true, "state") t.settle(1.5) t.C.key("F") t.settle(0.1) same(n, 2, "after it") t.settle(2) same(t.Library.Options.K.Toggled, false, "Toggled")
	quiet(t)
end)
check("a key picker's other calls", function(t)
	local box, L = t.window(), t.Library
	local tog = box:AddToggle("T", { Text = "Fly" }):AddKeyPicker("K", { Default = "F", SyncToggleState = true, Changed = function() end })
	local k = L.Options.K L.KeybindFrame.Visible = true t.settle(1)
	tog:SetValue(true) same(k.Toggled, true, "Toggled follows its toggle") k.Toggled = false k:Update() same(tog.Value, false, "and the other way with Update")
	k:SetText("Soar") t.settle(0.2) same(t.find("Soar", L.KeybindFrame) ~= nil, true, "SetText") k:SetMenuVisibility(false) t.settle(0.2) same(t.find("Soar", L.KeybindFrame), nil, "SetMenuVisibility")
	k:Display("hi") same(named(box.Frame, "Keycap").Text, "hi", "Display") k:Display() same(named(box.Frame, "Keycap").Text, "F", "back") k:RunChanged()
	gone(t)
end)

------------------------------------------------------------------------------------------------------- color pickers
check("a color picker's fields and calls", function(t)
	local box, L, heard = t.window(), t.Library, 0
	box:AddLabel("C"):AddColorPicker("C", { Default = t.env.Color3.new(1, 0, 0), Changed = function() heard += 1 end }) t.settle(1)
	local c = L.Options.C
	same(c.Transparency, 0, "Transparency") same(c.Hue .. " " .. c.Sat .. " " .. c.Vib, "0 1 1", "fields")
	c:SetHSVFromRGB(t.env.Color3.new(0, 0, 1)) same(c.Value:ToHex(), "ff0000", "not yet") c:Display() same(c.Value:ToHex(), "0000ff", "Display") same(heard, 0, "silent") c:Update() same(heard, 1, "Update")
	c:SetValue(t.env.Color3.new(0, 1, 0)) same(c.Value:ToHex(), "00ff00", "a Color3") c:SetValue({ 0.5, 0, 1 }) same(c.Hue, 0.5, "white keeps its hue")
	t.click(named(box.Frame, "ColorOrb")) t.settle(0.6)
	local low = named(t.Window.Holder, "ColorPanel").AbsoluteSize.Y t.Window._W:ClosePopup() t.settle(1)
	c:SetValueRGB(c.Value, 0.5) t.click(named(box.Frame, "ColorOrb")) t.settle(0.6) same(named(t.Window.Holder, "ColorPanel").AbsoluteSize.Y > low, true, "a rail for the transparency once there is some")
	t.addons() t.Save:Save("c") c:SetValueRGB(c.Value, 0) t.Save:Load("c") same(c.Transparency, 0.5, "after a config")
	gone(t)
end)

------------------------------------------------------------------------------------------------------- the gear
local function gearOf(x) return x.Settings.Gear end
for _, shape in { "desk", "up", "side" } do
	check("a gear opens a card with controls of its own, " .. shape, function(t)
		local box, L = t.window(), t.Library
		local made = { box:AddToggle("T", { Text = "Aim" }), box:AddLabel("Words"), box:AddInput("I", { Text = "Name" }), box:AddDropdown("D", { Text = "Mode", Values = { "x" }, Default = "x" }), box:AddButton("Go", function() end) }
		for i, x in made do
			local s = x:AddSettings() same(x:AddSettings(), s, "the same one again") same(x.Settings, s, "Settings") same(s.Parent, x, "Parent")
			s:AddToggle("In" .. i, { Text = "Inside " .. i }) s:AddDropdown("Pick" .. i, { Text = "Pick", Values = { "one", "two" } })
			s:AddLabel("Tint"):AddColorPicker("Tint" .. i, {})
		end
		t.settle(1)
		same(rawget(L.Toggles.In1, "Holder"), nil, "nothing is built before it opens")
		for i, x in made do
			t.Tab:_reveal(x.Holder) t.settle(0.6)
			t.click(gearOf(x)) t.settle(0.8)
			local card = named(t.Window.Holder, "SettingsCard")
			same(card ~= nil, true, "the card of " .. x.Type)
			same(card.AbsoluteSize.Y > 60, true, "its height " .. card.AbsoluteSize.Y)
			t.click(L.Toggles["In" .. i].Holder) t.settle(0.2) same(L.Toggles["In" .. i].Value, true, "a toggle in it")
			t.click(named(L.Options["Pick" .. i].Holder, "Field")) t.settle(0.6)
			same(named(t.Window.Holder, "DropdownDrawer") ~= nil, true, "a list on top") same(named(t.Window.Holder, "SettingsCard"), card, "with the card still there")
			t.click(t.find("two")) t.settle(0.8)
			same(L.Options["Pick" .. i].Value, "two", "picked") same(named(t.Window.Holder, "DropdownDrawer"), nil, "the list went") same(named(t.Window.Holder, "SettingsCard"), card, "the card stays")
			x.Settings:Close() t.settle(1) same(named(t.Window.Holder, "SettingsCard"), nil, "closed")
			x.Settings:Toggle() t.settle(0.8) same(L.Toggles["In" .. i].Holder:IsDescendantOf(named(t.Window.Holder, "SettingsCard")), true, "open again") x.Settings:Toggle() t.settle(1)
		end
		same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
		made[1]:Destroy() same(L.Toggles.In1, nil, "what was in it goes too") same(L.Options.Tint1, nil, "a picker too") made[2].Settings:Destroy() same(made[2].Settings, nil, "Settings")
		gone(t)
	end, Screens[shape])
end
check("the card follows what is in it, closes with a click beside it and with its control", function(t)
	local box = t.window()
	local a = box:AddToggle("A", {}) local s = a:AddSettings({ Width = 200 }) local more = s:AddToggle("More", {})
	local deps = s:AddDependencyBox() for i = 1, 3 do deps:AddToggle("X" .. i, {}) end deps:SetupDependencies({ { more, true } })
	t.settle(1) t.click(s.Gear) t.settle(1)
	local card = named(t.Window.Holder, "SettingsCard") local low = card.AbsoluteSize.Y
	same(card.AbsoluteSize.X, 200, "Width") t.click(more.Holder) t.settle(1) same(card.AbsoluteSize.Y > low + 80, true, "it grew") t.click(more.Holder) t.settle(1) same(card.AbsoluteSize.Y, low, "and shrank")
	t.C.move(500, 300) t.C.down(500, 300) t.C.up(500, 300) t.settle(1) same(named(t.Window.Holder, "SettingsCard"), nil, "a click beside it")
	s:Open() t.settle(1) a:SetDisabled(true) t.settle(1) same(named(t.Window.Holder, "SettingsCard"), nil, "its control was disabled") t.click(s.Gear) t.settle(0.5) same(named(t.Window.Holder, "SettingsCard"), nil, "it stays shut")
	a:SetDisabled(false) s:SetWidth(260) s:Open() t.settle(1) same(named(t.Window.Holder, "SettingsCard").AbsoluteSize.X, 260, "SetWidth")
	t.Library:SetTheme("Frost") t.settle(1) t.Window:AddTab("B"):Show() t.settle(1) same(named(t.Window.Holder, "SettingsCard"), nil, "another tab")
	gone(t)
end)
check("a card in a card, a question in a card, and a key asked for in a card", function(t)
	local box, L, ran = t.window(), t.Library, 0
	local s = box:AddToggle("A", {}):AddSettings() local inner = s:AddToggle("B", {}):AddSettings({ Width = 180 }) inner:AddToggle("C", {}) s:AddButton({ Text = "Sure", Confirm = "Well?", Func = function() ran += 1 end }) s:AddLabel("Key"):AddKeyPicker("K", {})
	t.settle(1) t.click(s.Gear) t.settle(0.8) t.click(inner.Gear) t.settle(0.8) t.click(L.Toggles.C.Holder) same(L.Toggles.C.Value, true, "two deep") inner:Close() t.settle(1) same(s.Gear ~= nil and L.Toggles.B.Holder:IsDescendantOf(named(t.Window.Holder, "SettingsCard")), true, "the outer one stays")
	t.click(t.find("Sure")) t.settle(0.8) local answers = {} for _, d in named(t.Window.Holder, "Dialog"):GetDescendants() do if d.Name == "Answer" then table.insert(answers, d) end end t.click(answers[2]) t.settle(0.8) same(ran, 1, "answered") same(named(t.Window.Holder, "SettingsCard") ~= nil, true, "the card is still there")
	t.click(L.Options.K.Holder) t.settle(0.8) t.C.key("RightControl") t.settle(0.5) same(L.Toggled, true, "the menu's own key is a key like any other while it waits") same(L.Options.K.Value, "RightControl", "bound")
	gone(t)
end)
check("the search finds what is under a gear, by its control", function(t)
	local box = t.window() local aim = box:AddToggle("A", { Text = "Aim" }) aim:AddSettings():AddSlider("F", { Text = "Smoothing" }) t.settle(1)
	t.click(named(t.Window.Main, "Search")) t.settle(0.6) t.C.enter("smooth") t.C.key("Return") t.settle(0.5)
	same(named(aim.Holder, "Mark") ~= nil, true, "marked") quiet(t)
end)

------------------------------------------------------------------------------------------------------- notifications
check("a notification stays until a script or its instance goes, and says why it went", function(t)
	local L, why = t.Library, {} t.window() t.settle(1)
	local function on(reason) table.insert(why, reason) end
	local n = L:Notify({ Title = "Stay", Persist = true, Callback = on }) for i = 1, 4 do L:Notify({ Title = "P" .. i, Persist = true }) end
	L:Notify({ Title = "Short", Time = 1, Callback = on }) t.settle(0.5) same(t.find("Short") ~= nil, true, "those that stay hold nothing up") t.settle(20)
	same(t.find("Stay") ~= nil, true, "still there") same(t.find("Short"), nil, "this one is gone") n:ChangeTitle("Now") n:Resize() t.settle(0.2) same(t.find("Now") ~= nil, true, "changed") same(n.Title, "Now", "Title") n:Destroy() n:Destroy() t.settle(1) same(t.find("Now"), nil, "destroyed") same(n.Destroyed, true, "Destroyed")
	local part = t.env.Instance.new("Folder") local before = #L.Signals L:Notify({ Description = "While it lives", Time = part, Callback = on }) t.settle(20) same(t.find("While it lives") ~= nil, true, "its instance is there") part:Destroy() t.settle(1) same(t.find("While it lives"), nil, "and now not") same(#L.Signals, before, "signals")
	L:Notify({ Title = "Click", Time = 50, Callback = on }) t.settle(1) t.click(t.find("Click")) t.settle(1)
	same(table.concat(why, " "), "timer script timer user", "reasons") same(t.C.live().tweens, 0, "at rest") L:Notify({ Description = "x", Time = t.env.Instance.new("Folder") })
	gone(t)
end)
check("a notification's icon, colors, sound and corner", function(t)
	local L = t.Library t.window() t.settle(1)
	local red = t.env.Color3.new(1, 0, 0)
	L:Notify({ Title = "One", Description = "Two", Icon = 123, IconColor = red, TitleColor = red, DescriptionColor = red, SoundId = 456, Volume = 1 }) L:Notify("Plain", 5, 789) L:Notify({ Title = "Big", BigIcon = "rbxassetid://9", Icon = "bell", IconColor = "AccentColor" }) t.settle(1)
	local toast = t.find("One").Parent.Parent
	same(named(toast, "Icon").Image, "rbxassetid://123", "Icon") same(named(toast, "Icon").ImageColor3, red, "IconColor") same(t.find("One").TextColor3, red, "TitleColor") same(t.find("Two").TextColor3, red, "DescriptionColor") same(named(t.find("Big").Parent.Parent, "Icon").Image, "rbxassetid://9", "BigIcon")
	for corner, want in { TopLeft = { 0, 0 }, TopRight = { 1, 0 }, BottomLeft = { 0, 1 }, BottomRight = { 1, 1 }, Left = { 0, 1 }, Right = { 1, 1 } } do
		L:SetNotifySide(corner) local stack = named(L.ScreenGui, "Notifications") same(stack.AnchorPoint.X, want[1], corner .. " across") same(stack.AnchorPoint.Y, want[2], corner .. " down")
	end
	t.settle(10) gone(t)
end)
end
