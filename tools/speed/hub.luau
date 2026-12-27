--!nocheck
-- The menu every build is measured with: the size and mix of a real hub (9 tabs, 27 cards, a control or so of
-- every kind in each), written only against the public API, as a script on the normal link would be.
return function(Library, ThemeManager, SaveManager, game)
	local fired = {} -- every callback, in order
	local function say(name) return function(v) table.insert(fired, name .. "=" .. (type(v) == "table" and "table" or tostring(v))) end end
	local items = {}
	for i = 1, 200 do items[i] = string.format("Item %03d", i) end

	local Window = Library:CreateWindow({ Title = "Speed Hub", Footer = "speed check", ThemeSelect = false, ToggleKeybind = Enum.KeyCode.RightShift })
	local names = { "Main", "Farming", "Combat", "Player", "Teleport", "Visuals", "Shop", "Misc" }
	for t, name in names do
		local tab = Window:AddTab(name, nil, t % 2 == 1 and `Everything about {name:lower()}` or nil)
		for c = 1, 3 do
			local id = `{name}{c}`
			local box = if c == 2 then tab:AddRightGroupbox(`{name} {c}`) else tab:AddLeftGroupbox(`{name} {c}`)
			box:AddToggle(id .. "Auto", { Text = "Auto " .. name, Default = c == 1, Tooltip = "Runs by itself", Callback = say(id .. "Auto") })
			box:AddToggle(id .. "Fast", { Text = "Fast mode", Callback = say(id .. "Fast") }):AddKeyPicker(id .. "Key", { Default = c == 1 and "None" or ({ "E", "R", "T", "Y", "U", "J", "K", "L" })[t], Text = "Fast mode", SyncToggleState = true })
			box:AddSlider(id .. "Range", { Text = "Range", Default = 40, Min = 0, Max = 100, Suffix = " studs", Callback = say(id .. "Range") })
			box:AddDropdown(id .. "Pick", { Text = "Target", Values = items, Default = 1, Callback = say(id .. "Pick") })
			if c == 1 then
				box:AddDropdown(id .. "Many", { Text = "Areas", Values = { "North", "East", "South", "West" }, Multi = true, Default = { "North", "West" }, Callback = say(id .. "Many") })
				local deps = box:AddDependencyBox()
				deps:AddSlider(id .. "Delay", { Text = "Delay", Default = 3, Min = 1, Max = 8, Compact = true, Callback = say(id .. "Delay") })
				deps:SetupDependencies({ { Library.Toggles[id .. "Auto"], true } })
			elseif c == 2 then
				box:AddInput(id .. "Name", { Text = "Name", Placeholder = "Type here", Callback = say(id .. "Name") })
				box:AddLabel("Color"):AddColorPicker(id .. "Color", { Default = Color3.fromRGB(120, 90, 255), Callback = say(id .. "Color") })
				box:AddCheckbox(id .. "Check", { Text = "Only near me", Default = true, Callback = say(id .. "Check") })
			else
				box:AddButton({ Text = "Run", Func = say(id .. "Run") }):AddButton({ Text = "Reset", DoubleClick = true, Func = say(id .. "Reset") })
				box:AddDivider()
				box:AddLabel("Runs until you stop it or leave the game.", true)
			end
		end
	end
	local settings = Window:AddTab("Settings")
	if ThemeManager then ThemeManager:SetLibrary(Library) ThemeManager:SetFolder("SpeedHub") end
	if SaveManager then SaveManager:SetLibrary(Library) SaveManager:IgnoreThemeSettings() SaveManager:SetFolder("SpeedHub") SaveManager:BuildConfigSection(settings) end
	if ThemeManager then ThemeManager:ApplyToTab(settings) end
	if SaveManager then SaveManager:LoadAutoloadConfig() end
	return Window, fired
end
