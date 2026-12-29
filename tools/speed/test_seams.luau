--!nocheck
-- Checks for where the parts meet: what is open or held when its control goes out of sight, and what a script does
-- to things that are already gone. See test.luau for what a check gets.
local Screens = require("./screens")
return function(check, same, keys)
	local function named(root, name) return root:FindFirstChild(name, true) end
	local function clean(t)
		same(#t.C.errors, 0, "errors " .. (t.C.errors[1] and tostring(t.C.errors[1].error) or ""))
		t.Library:Unload() t.settle(1)
		same(t.C.live().parented, 0, "instances left")
	end
	local function popup(t, name) return named(t.Window._W.Overlay, name) end

	check("what a control has open closes when the control goes out of sight", function(t)
		local box, L = t.window(), t.Library
		local other = t.Window:AddTab("Other")
		local inner = box:AddDependencyBox()
		local on = box:AddToggle("On", { Default = true })
		inner:SetupDependencies({ { on, true } })
		local list = inner:AddDropdown("D", { Values = { "a", "b" } })
		local color = inner:AddLabel("L"):AddColorPicker("C", {})
		local gear = inner:AddToggle("G", {}):AddSettings()
		gear:AddLabel("Deep")
		t.settle(1)
		local ways = {
			{ "hidden", function() list:SetVisible(false) L.Options.C.Parent:SetVisible(false) L.Toggles.G:SetVisible(false) end, function() list:SetVisible(true) L.Options.C.Parent:SetVisible(true) L.Toggles.G:SetVisible(true) end },
			{ "its condition no longer met", function() on:SetValue(false) end, function() on:SetValue(true) end },
			{ "its card folded", function() box:SetCollapsed(true) end, function() box:SetCollapsed(false) end },
			{ "its card hidden", function() box:SetVisible(false) end, function() box:SetVisible(true) end },
		}
		for _, way in ways do
			for name, open in { DropdownDrawer = function() t.click(named(list.Holder, "Field")) end, ColorPanel = function() L.Options.C:Open() end, SettingsCard = function() gear:Open() end } do
				open() t.settle(0.8) same(popup(t, name) ~= nil, true, `{name} is open`)
				way[2]() t.settle(1) same(popup(t, name), nil, `{name}, {way[1]}`)
				way[3]() t.settle(1)
			end
		end
		clean(t)
	end)
	check("a slider in the hand that is destroyed says nothing more", function(t)
		local box, heard = t.window(), 0
		local s = box:AddSlider("S", { Callback = function() heard += 1 end }) t.settle(1)
		local x, y = t.middle(named(s.Holder, "Hit") or s.Holder)
		t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.move(x + 20, y) t.C.step()
		s:Destroy() local had = heard
		t.C.move(x + 50, y) t.C.step() t.C.up(x + 50, y) t.settle(0.5)
		same(heard, had, "calls after it is gone")
		clean(t)
	end)
	check("two cards of one name are kept apart, and the name is free again", function(t)
		t.window()
		local first, second = t.Tab:AddLeftGroupbox("Twin"), t.Tab:AddLeftGroupbox("Twin")
		same(t.Tab.Groupboxes.Twin, second, "the last one has the name")
		first:Destroy() same(t.Tab.Groupboxes.Twin, second, "it stays when the other goes")
		second:Destroy() same(t.Tab.Groupboxes.Twin, nil, "and goes with its card")
		t.settle(1) clean(t)
	end)
	check("a dependency box can have a height, and then scrolls", function(t)
		local box = t.window()
		local deps = box:AddDependencyBox()
		for i = 1, 8 do deps:AddToggle("T" .. i, { Text = "T" .. i }) end
		t.settle(1) local tall = box.Card.AbsoluteSize.Y
		deps:SetMaxHeight(120) t.settle(1)
		same(box.Card.AbsoluteSize.Y < tall - 100, true, "the card is shorter")
		deps:AddToggle("New", { Text = "New" }) t.settle(1)
		same(named(deps.Card or box.Card, "Content") ~= nil and t.find("T1") ~= nil, true, "its controls are there")
		deps:SetMaxHeight(nil) t.settle(1) same(box.Card.AbsoluteSize.Y > tall, true, "as tall as it comes")
		clean(t)
	end)
	check("a new title of a slim menu shows as its letter", function(t)
		t.window({ Title = "Hub", Compact = true }) t.settle(1)
		t.Window:SetTitle("Zoo") t.settle(0.2)
		same(t.find("Z") ~= nil, true, "the letter") same(t.find("H"), nil, "the old one")
		clean(t)
	end)
	check("the header goes back to what the open part says", function(t)
		t.window()
		local tab = t.Window:AddTab({ Name = "Parts", SubTabs = true, Description = "All" })
		local one = tab:AddSubTab("One", nil, "First part") tab:AddSubTab("Two", nil, "Second part")
		one:AddLeftGroupbox("Card")
		tab:Show() t.settle(1)
		same(t.find("First part") ~= nil, true, "what the part says")
		t.Window:ShowTabInfo("Other", "words") t.settle(0.2) same(t.find("words") ~= nil, true, "a script's")
		t.Window:HideTabInfo() t.settle(0.2) same(t.find("First part") ~= nil, true, "back again")
		clean(t)
	end)
	check("a question that has to be answered stays when the phone is turned", function(t)
		t.window() t.settle(1)
		local ran = 0
		t.Window:AddDialog({ Title = "Agree?", Dismissable = false, Func = function() ran += 1 end }) t.settle(1)
		t.C.resize(393, 852) t.settle(1.5)
		local at, size = t.find("OK").AbsolutePosition, t.find("OK").AbsoluteSize
		local wide, high = t.C.viewport()
		same(at.X >= 0 and at.X + size.X <= wide and at.Y >= 0 and at.Y + size.Y <= high, true, "its answer is on the screen")
		t.click(t.find("OK")) t.settle(1) same(ran, 1, "answered") same(t.find("Agree?"), nil, "gone")
		clean(t)
	end, Screens.side)
	check("a gear on a hidden control is not in the search", function(t)
		local toggle = t.window():AddToggle("T", { Text = "Outer" })
		toggle:AddSettings():AddToggle("Deep", { Text = "Findable" })
		t.settle(1)
		local function found()
			t.Window._W:OpenSearch() t.settle(0.4) t.C.enter("findable") t.settle(0.3)
			local yes = t.find("Findable", named(t.Library.ScreenGui, "SearchPanel")) ~= nil
			t.Window._W:ClosePopup() t.settle(0.6)
			return yes
		end
		same(found(), true, "while it shows") toggle:SetVisible(false) same(found(), false, "while it is hidden")
		clean(t)
	end)
	check("a tooltip of a script's own goes with its frame", function(t)
		t.window() t.settle(1)
		local E = t.env
		local gui = E.Instance.new("ScreenGui", E.game:GetService("CoreGui"))
		local frame = E.Instance.new("TextButton") frame.Position, frame.Size, frame.Parent = E.UDim2.fromOffset(4, 200), E.UDim2.fromOffset(60, 30), gui
		t.Library:AddTooltip("Words", nil, frame)
		local x, y = t.middle(frame) t.C.move(x, y) t.settle(1) same(t.find("Words") ~= nil, true, "it shows")
		frame:Destroy() t.settle(1) same(t.find("Words"), nil, "gone with it")
		gui:Destroy() clean(t)
	end)
	check("pieces nobody moved make room when one grows, and the others stay", function(t)
		local L = t.Library
		local a, b, c = L:AddDraggableLabel("One"), L:AddDraggableLabel("Two"), L:AddDraggableLabel("Three")
		t.settle(0.5)
		local second = b.Label.AbsolutePosition.Y
		c.Label.Position = t.env.UDim2.fromOffset(300, 300) t.settle(0.2)
		a:SetText("One\nwith\nmore\nlines") t.settle(0.5)
		same(b.Label.AbsolutePosition.Y > second + 20, true, "the next one moves down") same(c.Label.Position.X.Offset, 300, "the moved one stays")
		same(#t.C.errors, 0, "errors") L:Unload()
	end)
	check("one accent color from a script is the whole accent", function(t)
		local C3 = t.env.Color3
		t.window() t.settle(1)
		t.Library:ApplyScheme({ AccentColor = C3.new(0.8, 0, 0) }) t.settle(1)
		local now = t.Library:GetScheme()
		same(now.AccentDeep, C3.new(0.8, 0, 0), "the color") same(now.Accent.R > 0.8 and now.Accent.B < 0.3, true, "its lighter end is red too")
		same(t.Library.Scheme.AccentColor, C3.new(0.8, 0, 0), "what a script reads back")
		clean(t)
	end)
	check("calls on what is gone do nothing", function(t)
		local box, L, E = t.window(), t.Library, t.env
		local own = E.Instance.new("Frame") local pass = box:AddUIPassthrough("U", { Instance = own }) t.settle(1)
		own:Destroy() local new = E.Instance.new("Frame") pass:SetInstance(new) same(new.Parent, pass.Holder, "another frame in its place")
		local gear = box:AddToggle("T", {}):AddSettings() t.settle(0.5) gear:Destroy() gear:Open() t.settle(0.5) same(popup(t, "SettingsCard"), nil, "a gear")
		local Loading = L:CreateLoading({ Title = "Hub" }) t.settle(0.5) Loading:Destroy()
		Loading:SetMessage("late") Loading:SetLoadingIconColor(E.Color3.new(1, 0, 0)) Loading:SetCurrentStep(2) Loading:Destroy()
		local image = E.Instance.new("ImageLabel") L:ApplyLucideIcon(image, "settings", 45) same(image.Rotation, 45, "an icon's turn") image:Destroy()
		t.settle(0.5) clean(t)
	end)
	check("a toggle shows what it is, however often and wherever it is set", function(t)
		local box, L = t.window(), t.Library
		local said = 0
		local ways = {
			{ "set again and again", function(x) for _ = 1, 20 do x:SetValue(true) t.settle(1 / 30) end end, true },
			{ "on and off in one go", function(x) x:SetValue(true) x:SetValue(false) end, false },
			{ "off and on in one go", function(x) x:SetValue(true) t.settle(1) x:SetValue(false) x:SetValue(true) end, true },
			{ "on, the same, then off halfway", function(x) x:SetValue(true) t.settle(0.05) x:SetValue(true) t.settle(0.05) x:SetValue(false) x:SetValue(false) end, false },
			{ "set while the menu is closed", function(x) L:Toggle(false) t.settle(2) x:SetValue(true) x:SetValue(true) x:SetValue(false) x:SetValue(true) t.settle(1) L:Toggle(true) end, true },
			{ "flipped just before the menu closes", function(x) x:SetValue(true) L:Toggle(false) t.settle(2) x:SetValue(false) x:SetValue(false) L:Toggle(true) end, false },
			{ "locked and freed", function(x) x:SetValue(true) x:SetDisabled(true) x:SetValue(true) x:SetDisabled(false) end, true },
		}
		local function look(control)
			local out = {}
			for _, inst in control.Holder:GetDescendants() do
				local has = inst.Name .. "." .. inst.ClassName
				if inst:IsA("GuiObject") then has ..= ` {inst.Size} {inst.Position} {inst.BackgroundColor3} {string.format("%.3f", inst.BackgroundTransparency)} {inst.Visible}` end
				if inst:IsA("TextLabel") then has ..= ` {inst.TextColor3} {inst.TextTransparency}` end
				if inst:IsA("UIStroke") then has ..= ` {inst.Color} {inst.Transparency}` end
				table.insert(out, has)
			end
			table.sort(out)
			return table.concat(out, "\n")
		end
		for _, kind in { "AddToggle", "AddCheckbox" } do
			local plain = {}
			for _, on in { true, false } do -- flipped once each time and left alone, as nothing else is to look
				plain[on] = box[kind](box, kind .. tostring(on), { Text = "Same" })
				plain[on]:SetValue(true) t.settle(3)
				if not on then plain[on]:SetValue(false) end
			end
			t.settle(6)
			for i, way in ways do
				local control = box[kind](box, kind .. i, { Text = "Same" })
				t.settle(1) way[2](control) t.settle(6)
				same(control.Value, way[3], way[1]) same(look(control), look(plain[way[3]]), `{kind}, {way[1]}`)
			end
			local told = box[kind](box, kind .. "Told", { Callback = function() said += 1 end })
			t.settle(1) for _ = 1, 5 do told:SetValue(true) end
		end
		same(said, 10, "a script hears of every time it is set")
		clean(t)
	end)
	check("a list keeps its width when it opens again", function(t)
		local box = t.window()
		local list = box:AddDropdown("D", { Text = "Pick", Values = { "short", "one with a much longer name than the field has room for" } })
		t.settle(8)
		local widths = {}
		for i = 1, 3 do
			t.click(named(list.Holder, "Field")) t.settle(1)
			widths[i] = popup(t, "DropdownDrawer").AbsoluteSize.X
			t.click(named(list.Holder, "Field")) t.settle(1)
		end
		same(widths[2], widths[1], "the second time") same(widths[3], widths[1], "the third time")
		clean(t)
	end)
end
