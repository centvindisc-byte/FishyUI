--!nocheck
-- Checks for the glass, the icons that are picked by words, and how things move. See test.luau for what a check gets.
return function(check, same)
	local function icon(root) for _, d in root:GetDescendants() do if d.Name == "Icon" and d.ClassName == "ImageLabel" and d.Visible then return d end end end
	local function spot(image) return image and `{image.ImageRectOffset.X // 40 + image.ImageRectOffset.Y // 40 * 16}` or "none" end
	local function find(t, name) local i = t.Library:GetIcon(name) return i and `{i.ImageRectOffset.X // 40 + i.ImageRectOffset.Y // 40 * 16}` or "none" end

	check("icons: tabs, cards and buttons get the one that fits their words", function(t)
		t.window()
		for _, case in { { "Auto Fish", "fish" }, { "Pets", "paw-print" }, { "Player ESP", "eye" }, { "Players", "users" }, { "Local Player", "user" }, { "Teleports", "map-pin" }, { "Auto Farm", "sprout" },
			{ "Combat", "swords" }, { "UI Settings", "settings" }, { "Codes", "gift" }, { "Question", "circle-help" }, { "Quests", "scroll" }, { "Webhook", "send" }, { "Server Hop", "server" } } do
			local tab = t.Window:AddTab(case[1]) local card = tab:AddLeftGroupbox(case[1])
			tab:Show() t.settle(0.2)
			same(spot(tab.IconImage), find(t, case[2]), case[1] .. ", tab") same(spot(card.Card:FindFirstChild("Header").Icon), find(t, case[2]), case[1] .. ", card")
		end
		same(t.Window:AddTab("Carry").IconImage, nil, "a word that only begins like car") same(#t.C.errors, 0, "errors")
	end)
	check("icons: what a script says wins, and false is none", function(t)
		local box = t.window()
		local tab, bare = t.Window:AddTab("Combat", "fish"), t.Window:AddTab("Combat 2", false)
		same(spot(tab.IconImage), find(t, "fish"), "a tab's") same(bare.IconImage, nil, "none for a tab")
		local own, none, auto = box:AddButton({ Text = "Teleport", Icon = "fish" }), box:AddButton({ Text = "Teleport", Icon = false }), box:AddButton("Teleport", function() end)
		t.settle(1)
		same(spot(icon(own.Holder)), find(t, "fish"), "a button's") same(icon(none.Holder), nil, "none for a button") same(spot(icon(auto.Holder)), find(t, "map-pin"), "by its words")
		same(auto.Icon, nil, "the script's own field stays empty")
		auto:SetText("Delete") t.settle(0.2) same(spot(icon(auto.Holder)), find(t, "trash-2"), "new words, new icon")
		auto:SetIcon("bell") auto:SetText("Teleport") t.settle(0.2) same(spot(icon(auto.Holder)), find(t, "bell"), "once a script chose, it stays")
		auto:SetIcon(nil) t.settle(0.2) same(icon(auto.Holder), nil, "taken away")
	end)
	check("icons: one nobody asked for never cuts a button's words", function(t)
		local box = t.window()
		local a = box:AddButton("Teleport to the island", function() end) local b = a:AddButton("Teleport to the spawn", function() end)
		t.settle(1)
		for _, button in { a, b } do
			local words for _, d in button.Holder:GetChildren() do if d.ClassName == "TextLabel" then words = d end end
			same(icon(button.Holder), nil, "hidden") same(words.Position.X.Offset, 6, "the words have the room") same(words.Size.X.Offset, -12, "all of it")
		end
	end)
	check("icons: Lucide's other names, and names with more to them", function(t)
		for _, case in { { "home", "house" }, { "lucide-fish", "fish" }, { "Settings-2", "settings" }, { "shield-half", "shield" }, { "map", "map-pin" }, { "trash", "trash-2" }, { "alert-triangle", "triangle-alert" }, { "users-round", "users" } } do
			same(find(t, case[1]), find(t, case[2]), case[1])
		end
		for _, name in { "category", "xylophone", "carousel", "" } do same(t.Library:GetIcon(name), nil, name) end
	end)

	local function use(t) -- everything that moves, once
		local box = t.window()
		local toggle, list, slider = box:AddToggle("T", { Text = "T" }), box:AddDropdown("D", { Values = { "A", "B", "C" }, Default = 1 }), box:AddSlider("S", { Text = "S", Min = 0, Max = 100, Default = 10 })
		local button, pressed = box:AddButton("Teleport", function() end), 0
		button.Func = function() pressed += 1 end
		local other = t.Window:AddTab("Other") other:AddLeftGroupbox("Card")
		t.settle(1.5)
		return { toggle = toggle, list = list, slider = slider, button = button, other = other, pressed = function() return pressed end }
	end
	check("Reduce Motion: everything is at its place at once", function(t)
		local u, W = use(t), t.Window._W
		u.other:Show() t.C.step() t.C.step() t.C.step()
		same(u.other.Page.AbsolutePosition.Y, t.Window.Main.Content.AbsolutePosition.Y, "a page") same(t.Tab.Page.Visible, false, "the one before it")
		t.Tab:Show() t.settle(0.2)
		u.toggle:SetValue(true) t.C.step() t.C.step()
		local knob = u.toggle.Holder and u.toggle.Holder:FindFirstChild("Knob", true) or t.Tab.Page:FindFirstChild("Knob", true)
		local x = knob.Position t.settle(1) same(knob.Position == x, true, "a knob")
		t.click(u.button.Holder) same(u.pressed(), 1, "a click") same(u.button.Holder:FindFirstChild("Pulse"), nil, "no light spreading")
		t.click(u.list.Holder:FindFirstChild("Field", true)) t.settle(0.3)
		local panel = t.Window.Holder:FindFirstChild("DropdownDrawer", true)
		same(math.abs(panel.AbsoluteSize.X - u.list.Holder:FindFirstChild("Field", true).AbsoluteSize.X) < 3, true, "a list, as wide as its field") same(panel.AbsoluteSize.Y > 90, true, "and open")
		W:ClosePopup() t.settle(0.3) same(t.Window.Holder:FindFirstChild("DropdownDrawer", true), nil, "gone again")
		t.Library:Notify("Hello") t.C.step() t.C.step() t.C.step()
		local toast = t.find("Hello", t.C.env.game):FindFirstAncestorOfClass("TextButton")
		same(toast.Position.X.Offset, 0, "a notification") same(toast.UIScale.Scale, 1, "and its size")
		t.Library:Toggle(false) t.settle(1) t.Library:Toggle(true) t.settle(0.3)
		same(t.Window.Holder.Visible, true, "back from the pill") same(W.Scale.Scale, 1, "at its size")
		same(#t.C.errors, 0, "errors " .. tostring(t.C.errors[1] and t.C.errors[1].error))
	end, { reducedMotion = true })
	check("the light comes to rest where it was", function(t)
		local u = use(t)
		local light = t.Window.Main.GlassEdge.UIGradient
		same(light.Rotation, 60, "after opening")
		local x, y = t.middle(t.Window.Main.BrandHeader)
		t.C.move(x, y) t.C.down(x, y) for i = 1, 12 do t.C.move(x + i * 14, y) t.C.step() end
		same(light.Rotation ~= 60, true, "it runs while the window is pulled")
		t.C.up(x + 168, y) t.settle(2) same(light.Rotation, 60, "and comes back")
		u.other:Show() t.settle(2) same(light.Rotation, 60, "after a change of tab")
		same(#t.C.errors, 0, "errors")
	end)
	check("a window resized while it opens keeps the size", function(t)
		use(t)
		t.Library:Toggle(false) t.settle(1.5) t.Library:Toggle(true) t.settle(0.25)
		t.Library:SetDPIScale(75) t.settle(1)
		same(string.format("%.2f", t.Window._W.Scale.Scale), "0.75", "scale")
	end)
	for how, executor in { ["it fails to show a file"] = { getcustomasset = "error" }, ["it can't show files"] = { getcustomasset = false } } do
		check("glass and icons without pictures: " .. how, function(t)
			local u = use(t)
			u.other:Show() t.settle(0.5) t.Tab:Show() t.settle(0.5) t.click(u.button.Holder) t.settle(1)
			t.Library:Notify("Hello") t.settle(1) t.Library:Toggle(false) t.settle(1) t.Library:Toggle(true) t.settle(1)
			same(t.Window.Main.GlassEdge.Image, "rbxassetid://108437916503362", "the edge from Roblox") same(u.pressed(), 1, "a click") same(#t.C.errors, 0, "errors " .. tostring(t.C.errors[1] and t.C.errors[1].error))
		end, { executor = executor })
	end
end
