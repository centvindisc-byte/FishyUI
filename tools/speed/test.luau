--!nocheck
-- Does it do what it says? Each check runs a small script against one build in a fresh stand-in client and says
-- what was wrong, if anything. A bug that gets fixed gets a check here first, so it can't come back unseen.
local Roblox = require("./roblox")
local Screens = require("./screens")

local checks = {}
local function check(name, run, options) table.insert(checks, { name = name, run = run, options = options }) end

-- What a check gets: the build in a running client, and hands to use it with.
local function start(sources, options)
	options = options and table.clone(options) or {}
	options.images = options.images or "ok"
	local C = Roblox.new(options)
	C.out = function() end
	local t = { C = C, env = C.env, sources = sources }
	function t.chunk(source, name) return assert(C.env.loadstring(source, "=" .. name)) end
	-- Runs `fn` the way a script runs, so what it calls may wait. False when it hasn't come to its end by itself.
	function t.script(fn)
		local co = coroutine.create(setfenv(fn, C.env))
		local ok, err = coroutine.resume(co)
		if not ok then error(debug.traceback(co, err), 0) end
		C.flush()
		return coroutine.status(co) == "dead"
	end
	function t.settle(seconds) local stop = C.time + seconds while C.time < stop do C.step(1 / 30) end end
	function t.middle(u) local p, s = u.AbsolutePosition, u.AbsoluteSize return p.X + s.X / 2, p.Y + s.Y / 2 + C.opt.inset end
	function t.click(u) local x, y = t.middle(u) C.move(x, y) C.step() C.down(x, y) C.step() C.up(x, y) C.step() end
	function t.find(want, root) -- something on screen by its words
		for _, d in (root or t.Library.ScreenGui):GetDescendants() do
			if (d.ClassName == "TextLabel" or d.ClassName == "TextBox" or d.ClassName == "TextButton") and d.Text == want then
				local q, seen = d, true
				while q and q.ClassName ~= "ScreenGui" do if q.ClassName ~= "Folder" and q.Visible == false then seen = false break end q = q.Parent end
				if seen then return d end
			end
		end
		return nil
	end
	t.Library = t.chunk(sources.library, "Library")()
	function t.window(info) -- a window with one tab and one card in it
		t.Window = t.Library:CreateWindow(info or { Title = "Test" })
		t.Tab = t.Window:AddTab("Main")
		t.Box = t.Tab:AddLeftGroupbox("Card")
		return t.Box
	end
	function t.addons(folder)
		t.Theme, t.Save = t.chunk(sources.theme, "ThemeManager")(), t.chunk(sources.save, "SaveManager")()
		t.Theme:SetLibrary(t.Library) t.Theme:SetFolder(folder or "Test")
		t.Save:SetLibrary(t.Library) t.Save:SetFolder(folder or "Test")
	end
	return t
end
local function same(got, want, what) if got ~= want then error(`{what}: expected {tostring(want)}, got {tostring(got)}`, 0) end end
local function keys(set) local list = {} for k in set do table.insert(list, tostring(k)) end table.sort(list) return table.concat(list, " ") end

------------------------------------------------------------------------------------------------------- callbacks
check("a toggle's callback may run a loop", function(t)
	local box, L = t.window(), t.Library
	local toggle = box:AddToggle("Loop", { Callback = function(on) while on and L.Toggles.Loop.Value do t.env.task.wait(0.1) end end })
	local heard
	toggle:OnChanged(function(v) heard = v end)
	local deps = box:AddDependencyBox()
	deps:AddLabel("Inside")
	deps:SetupDependencies({ { toggle, true } })
	t.settle(1)
	local back = false
	same(t.script(function() toggle:SetValue(true) back = true end), false, "SetValue came back before the loop was through")
	same(deps.Frame.Visible, true, "the dependent part shows")
	same(heard, nil, "OnChanged comes after Callback")
	t.click(toggle.Container) t.settle(1)
	same(toggle.Value, false, "a click still works") same(back, true, "SetValue comes back once it is")
	same(heard, false, "OnChanged ran")
	t.click(toggle.Container) t.settle(1) t.click(toggle.Container) t.settle(1)
	same(toggle.Value, false, "a click never waits")
	same(#t.C.errors, 0, "errors")
end)
check("a config loads past a callback that never ends", function(t)
	local box, L = t.window(), t.Library
	for i = 1, 6 do
		box:AddToggle("T" .. i, { Callback = function(on) while on and L.Toggles["T" .. i].Value do t.env.task.wait(0.1) end end })
	end
	t.addons()
	for i = 1, 6 do t.script(function() L.Toggles["T" .. i]:SetValue(true) end) end
	same(t.Save:Save("a"), true, "saved")
	for i = 1, 6 do L.Toggles["T" .. i]:SetValue(false) end
	t.settle(1)
	same(t.script(function() t.Save:Load("a") end), true, "Load came back")
	for i = 1, 6 do same(L.Toggles["T" .. i].Value, true, "toggle " .. i) end
end)
check("a callback that fails leaves the rest running", function(t)
	local box, heard = t.window(), nil
	local s = box:AddSlider("S", { Callback = function() error("mine") end })
	s:OnChanged(function(v) heard = v end)
	s:SetValue(5)
	same(heard, 5, "OnChanged ran")
	same(#t.C.logs, 1, "warnings")
end)

------------------------------------------------------------------------------------------------------- sliders
check("a slider never leaves its range by rounding", function(t)
	local s = t.window():AddSlider("S", { Min = 0, Max = 2.5, Default = 2.5 })
	same(s.Value <= 2.5, true, `{s.Value} is at most 2.5`)
	s:SetValue(2.4)
	same(s.Value, 2, "2.4 in whole steps")
end)
check("a slider's range can be moved up in either order", function(t)
	local s = t.window():AddSlider("S", { Min = 0, Max = 10, Default = 5 })
	t.settle(1)
	s:SetMin(50) s:SetMax(100)
	same(s.Value, 50, "value") same(s.Min, 50, "Min") same(s.Max, 100, "Max")
	s:SetMax(20) s:SetMin(0)
	same(s.Value, 20, "value going down")
end)
check("a slider ignores what is not a number", function(t)
	local s = t.window():AddSlider("S", { Default = 5 })
	s:SetValue(nil) s:SetValue("x") s:SetValue(0 / 0)
	same(s.Value, 5, "value")
	s:SetValue("7")
	same(s.Value, 7, "a number written as text")
end)
check("tick marks follow the slider's range", function(t)
	local s = t.window():AddSlider("S", { Min = 0, Max = 4, Default = 0 })
	t.settle(1)
	local function ticks() local n = 0 for _, d in t.Tab.Page:FindFirstChild("Tube", true):GetChildren() do if d.ClassName == "Frame" and d.Size.X.Offset == 2 and d.Visible then n += 1 end end return n end
	same(ticks(), 3, "ticks for 0 to 4")
	s:SetMax(8) t.settle(1)
	same(ticks(), 7, "ticks for 0 to 8")
	s:SetMax(100) t.settle(1)
	same(ticks(), 0, "ticks for 0 to 100")
end)
check("a compact slider makes room for a longer number", function(t)
	local s = t.window():AddSlider("S", { Text = "Speed", Min = 0, Max = 9, Compact = true })
	t.settle(1)
	s:SetMax(1000000) s:SetValue(1000000) t.settle(2)
	local tube, value = t.Tab.Page:FindFirstChild("Tube", true), t.Tab.Page:FindFirstChild("Value", true)
	same(tube.AbsolutePosition.X + tube.AbsoluteSize.X <= value.AbsolutePosition.X + 0.5, true, "the track ends before the number")
end)
local function heldSlider(t)
	local s = t.window():AddSlider("S", { Default = 50 })
	t.settle(3)
	local tube = t.Tab.Page:FindFirstChild("Tube", true)
	local x, y = t.middle(tube)
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
	return s, x, y
end
check("a compact slider makes room for a longer suffix", function(t)
	local s = t.window():AddSlider("S", { Text = "Speed", Max = 100, Default = 100, Compact = true })
	t.settle(1)
	s:SetSuffix(" studs a second")
	t.settle(0.5)
	local tube, value = s.Holder.Tube, s.Holder.Value
	same(tube.AbsolutePosition.X + tube.AbsoluteSize.X <= value.AbsolutePosition.X, true, "the number is clear of the track")
end)
check("another finger does not move a slider", function(t)
	local s, x, y = heldSlider(t)
	local had = s.Value
	t.C.otherFinger(x + 2000, y) t.C.step()
	same(s.Value, had, "value")
	t.C.move(x + 40, y) t.C.step()
	same(s.Value > had, true, "its own finger still moves it")
end, Screens.side)
check("a cancelled touch lets go of a slider", function(t)
	local s, x, y = heldSlider(t)
	local had = #t.C.live().connections
	t.C.cancel() t.C.step()
	same(#t.C.live().connections < had, true, "it stopped listening")
end, Screens.side)
check("unloading lets go of a slider that is held", function(t)
	local s, x, y = heldSlider(t)
	t.Library:Unload() t.C.step()
	local had = s.Value
	t.C.move(x + 60, y) t.C.step() t.C.up(x + 60, y) t.settle(1)
	same(s.Value, had, "value")
	same(#t.C.live().connections, 0, "connections left")
end)
check("a cancelled touch lets go of a color field", function(t)
	t.window():AddLabel("Color"):AddColorPicker("P", { Default = Color3 and Color3.new(1, 0, 0) or t.env.Color3.new(1, 0, 0) })
	t.settle(3)
	t.click(t.Tab.Page:FindFirstChild("ColorOrb", true)) t.settle(1)
	local panel = t.Library.ScreenGui:FindFirstChild("ColorPanel", true)
	local rail = panel:FindFirstChildWhichIsA("TextBox", true).Parent
	local had = #t.C.live().connections
	local p = panel.AbsolutePosition
	t.C.down(p.X + 80, p.Y + 90 + t.C.opt.inset) t.C.step()
	same(#t.C.live().connections > had, true, "it follows the finger")
	t.C.cancel() t.C.step()
	same(#t.C.live().connections, had, "connections")
end, Screens.side)

------------------------------------------------------------------------------------------------------- lists
check("a list of several takes one value as its default", function(t)
	local d = t.window():AddDropdown("D", { Values = { "A", "B" }, Multi = true, Default = "B" })
	same(keys(d.Value), "B", "picked")
end)
check("a list of several keeps numbers", function(t)
	local d = t.window():AddDropdown("D", { Values = { 5, 10, 15 }, Multi = true, Default = { 5 } })
	same(keys(d.Value), "5", "picked by default")
	d:SetValue({ [10] = true, [15] = true, [5] = false })
	same(keys(d.Value), "10 15", "picked as a set")
	d:SetValue({ 5, 15 })
	same(keys(d.Value), "15 5", "picked as a list")
	t.addons()
	t.Save:Save("n") d:SetValue({}) t.Save:Load("n")
	same(keys(d.Value), "15 5", "after a config")
end)
check("configs written before still load", function(t)
	local box = t.window()
	local d = box:AddDropdown("D", { Values = { "A", "B", "C" }, Multi = true })
	t.addons()
	t.env.writefile("Test/settings/old.json", '{"objects":[{"type":"Dropdown","idx":"D","value":{"A":true,"C":true},"multi":true}]}')
	same(t.Save:Load("old"), true, "loaded")
	same(keys(d.Value), "A C", "picked")
end)
check("a part can depend on one pick of several", function(t)
	local box = t.window()
	local d = box:AddDropdown("D", { Values = { "A", "B" }, Multi = true })
	local deps = box:AddDependencyBox()
	deps:SetupDependencies({ { d, "B" } })
	t.settle(1)
	same(deps.Frame.Visible, false, "shown before")
	d:SetValue({ "A", "B" })
	same(deps.Frame.Visible, true, "shown after")
end)
check("new values drop picks that are gone", function(t)
	local box = t.window()
	local one, many = box:AddDropdown("D", { Values = { "A", "B" }, Default = "B" }), box:AddDropdown("M", { Values = { "A", "B" }, Multi = true, Default = { "A", "B" } })
	one:SetValues({ "A" }) many:SetValues({ "A" })
	same(one.Value, nil, "single") same(keys(many.Value), "A", "several")
end)

------------------------------------------------------------------------------------------------------- the rest of the controls
check("one table can describe a check box and a switch", function(t)
	local box, info = t.window(), { Text = "Both" }
	box:AddCheckbox("A", info) box:AddToggle("B", info)
	t.settle(1)
	same(t.Library.Toggles.B.Container:FindFirstChild("Switch", true) ~= nil, true, "the second is a switch")
end)
check("a length limit counts letters, not bytes", function(t)
	local i = t.window():AddInput("I", { MaxLength = 4 })
	t.settle(1)
	local field = t.Tab.Page:FindFirstChildWhichIsA("TextBox", true)
	t.click(field) t.C.enter("Привет") t.settle(0.5)
	same(i.Value, "Прив", "value")
	same(t.find("4/4") ~= nil, true, "the counter says 4/4")
end)
check("the list of keys follows a click on the toggle", function(t)
	local toggle = t.window():AddToggle("T", { Text = "Bound" })
	toggle:AddKeyPicker("K", { Default = "J", SyncToggleState = true, Text = "Bound" })
	t.Library.KeybindFrame.Visible = true
	t.settle(1)
	toggle:SetValue(true) t.settle(1)
	same(t.find("1 on") ~= nil, true, "the list says that it is on")
end)
check("a held key lets go only of what it started", function(t)
	local box, heard = t.window(), {}
	box:AddInput("I", {})
	box:AddLabel("Hold"):AddKeyPicker("K", { Default = "E", Mode = "Hold", Callback = function(on) table.insert(heard, tostring(on)) end })
	t.settle(1)
	t.click(t.Tab.Page:FindFirstChildWhichIsA("TextBox", true))
	t.C.key("E") t.C.step()
	same(table.concat(heard, " "), "", "while typing")
	t.C.key("Return") t.C.step() t.C.key("E", "down") t.C.step() t.C.key("E", "up") t.C.step()
	same(table.concat(heard, " "), "true false", "pressed and let go")
end)
check("a warning keeps what an update leaves out", function(t)
	t.window()
	t.Tab:UpdateWarningBox({ Title = "Careful", Text = "One" }) t.settle(1)
	t.Tab:UpdateWarningBox({ Text = "Two" }) t.settle(1)
	same(t.find("Careful") ~= nil and t.find("Two") ~= nil, true, "title kept, text changed")
	t.Tab:UpdateWarningBox({ Visible = false }) t.settle(1) same(t.find("Careful"), nil, "hidden")
	t.Tab:UpdateWarningBox({ Visible = true }) t.settle(1) same(t.find("Careful") ~= nil, true, "back with its words")
end)
check("notifications survive a change of side", function(t)
	t.window() t.settle(1)
	for i = 1, 6 do t.Library:Notify({ Title = "N" .. i, Time = 3 }) end
	t.settle(0.5)
	t.Library:SetNotifySide("Left")
	local seen = {}
	for _ = 1, 400 do t.C.step(1 / 30) for i = 1, 6 do if t.find("N" .. i) then seen["N" .. i] = true end end end
	same(keys(seen), "N1 N2 N3 N4 N5 N6", "shown")
	same(#t.C.errors, 0, "errors")
end)
check("nothing stays behind after a notification that follows an unload", function(t)
	t.window() t.settle(1)
	t.Library:Unload() t.settle(1)
	t.Library:Notify("Bye", 1) t.settle(6)
	same(t.C.live().parented, 0, "instances left")
end)
for name, looks in {
	["a new player"] = false, -- on Dusk already, so all there is to see is the word that it was done
	["a violet from before Dusk"] = '{"current":"FISHY1.bAmethyst","mine":true,"saved":[]}',
	["a look painted by hand"] = '{"version":2,"current":"FISHY1.bDusk.p1_90_2244AA00","mine":true,"saved":[]}',
	["a saved look called Dusk"] = '{"current":"FISHY1.bAmethyst.p1_90_2244AA00","mine":true,"saved":[{"name":"Dusk","code":"FISHY1.bAmethyst.p1_90_2244AA00"}]}',
} do
	check("Reset look, from " .. name, function(t)
		t.window() t.addons()
		t.Theme:ApplyToTab(t.Tab)
		t.settle(1)
		t.Tab.Scroller.CanvasPosition = t.env.Vector2.new(0, 200) t.settle(0.5)
		t.click(t.find("Reset look")) t.settle(1)
		same(t.Library.Scheme.BackgroundColor:ToHex(), "292a2e", "window color")
		same(t.Library.Scheme.AccentColor:ToHex(), "7b93c8", "accent")
		same(t.find("The look is back to Dusk") ~= nil, true, "it says so")
		if name:find("called") then same(t.Library.ThemeOrder[2], "Dusk 2", "the saved look is still there") end
	end, { files = looks and { ["FishyUI/looks.json"] = looks } or {} })
end
check("a factory reset brings the sounds back", function(t)
	t.window()
	t.Library:SetSoundEnabled(false) t.Library:SetSoundVolume(0.1)
	t.Library:FactoryReset() t.settle(1)
	same(t.Library.SoundEnabled, true, "sound") same(t.Library.SoundVolume, 0.6, "volume")
end)
check("a theme name can't leave its folder", function(t)
	t.window() t.addons()
	t.Theme:ApplyToTab(t.Tab)
	t.settle(1)
	t.Library.Options.ThemeManager_CustomName:SetValue("blue/green")
	t.click(t.find("Save")) t.settle(1)
	same(t.Theme:GetCustomThemeList()[1], "blue green", "saved as")
end)
check("a deep folder is made one step at a time", function(t)
	-- some executors make one folder at a time, and fail where the one above it is missing
	local made = {}
	t.env.makefolder = function(p) local up = p:match("^(.*)/[^/]*$") if up and not made[up] then error("no such folder") end made[p] = true end
	t.env.isfolder = function(p) return made[p] == true end
	t.window() t.addons("Hub/Game")
	same(made["Hub/Game/settings"] == true and made["Hub/Game/themes"] == true, true, "made")
end)

------------------------------------------------------------------------------------------------ what API.md says
check("API.md's template runs as it stands, twice", function(t)
	local script = t.sources.api:match("```lua\n(.-)```")
	local repo = script:match('local repo = "(.-)"')
	for file, source in { ["Library.lua"] = t.sources.library, ["addons/ThemeManager.lua"] = t.sources.theme, ["addons/SaveManager.lua"] = t.sources.save } do t.C.opt.http[repo .. file] = source end
	t.Library:Unload()
	for _ = 1, 2 do
		t.script(t.chunk(script, "template")) t.settle(2)
		local L = t.env.getgenv().Library
		same(L.Toggled, true, "the menu is open") same(#t.C.errors, 0, "errors")
		L.Options.AutoFarmKey:SetValue("G")
		t.C.key("G") t.settle(0.2)
		same(L.Toggles.AutoFarm.Value, true, "its key turns it on") same(L.Options.Radius.Value, 45, "radius")
		L.Toggles.AutoFarm:SetValue(false) t.settle(1)
		same(L.Options.SaveManager_ConfigName ~= nil, true, "the config section is there")
	end
	local menus, gui = 0, t.env.getgenv().Library.ScreenGui
	for _, other in gui.Parent:GetChildren() do if other.Name == gui.Name then menus += 1 end end
	same(menus, 1, "menus")
end)
check("the defaults, values and returns in API.md", function(t)
	local L, e, heard = t.Library, t.env, {}
	local function hear(name) return function(v) heard[name] = v end end
	local box = t.window({})
	local W = L.Window._W.Info
	for name, want in { Title = "", Footer = "", Brand = "Fishy Studios", AutoShow = true, Center = true, CornerRadius = 14, NotifySide = "Right", AlwaysOnTop = false, Bubble = true } do same(W[name], want, name) end
	same(W.Size.X.Offset, 760, "width") same(W.Size.Y.Offset, 600, "height") same(L.ToggleKeybind.Name, "RightControl", "key")
	local toggle = box:AddToggle("T", { Callback = hear("t"), Default = true })
	same(L.Toggles.T, toggle, "Toggles") same(heard.t, nil, "a default is silent")
	toggle:SetValue(true) same(heard.t, true, "SetValue runs the callback without a change")
	same(box:AddCheckbox("C", {}).Value, false, "check box") same(L.Toggles.C.Text, "C", "text")
	local slider = box:AddSlider("S", { Min = 5, Callback = hear("s") })
	same(slider.Value, 5, "slider default") same(slider.Max, 100, "max") same(slider.Rounding, 0, "rounding")
	slider:SetValue(5) same(heard.s, nil, "a slider that didn't change is silent")
	slider:SetValue(7.6) same(heard.s, 8, "rounded") slider:SetMax(6) same(slider.Value, 6, "SetMax") slider:SetMin(6) same(slider.Min, 6, "SetMin")
	local one = box:AddDropdown("D", { Values = { "a", "b" }, Default = 2, Callback = hear("d") })
	same(one.Value, "b", "position") one:SetValue("a") same(heard.d, "a", "value") one:SetValues({ "b", "c" }) same(one.Value, nil, "gone from the list")
	local many = box:AddDropdown("M", { Values = { "a", "b", "c" }, Multi = true, Default = { "a", "c" } })
	same(many.Value.a and many.Value.c and not many.Value.b, true, "set") same(#many:GetActiveValues(), 2, "active") same(type(many:GetActiveValues()[1]), "string", "a list")
	same(box:AddDropdown("Map", { Values = { x = "Shown" }, Default = "x" }).Value, "x", "map")
	local input = box:AddInput("I", { Numeric = true, Default = 5 })
	same(input.Value, "5", "always a string")
	local clicked = 0
	local button = box:AddButton({ Text = "Go", Func = function() clicked += 1 end })
	same(button:AddButton("Two", function() end).Text, "Two", "second button")
	t.settle(1) t.click(t.find("Go")) same(clicked, 1, "click")
	local label = box:AddLabel("Words") same(label.Text, "Words", "label")
	same(box:AddLabel("L", { Text = "x" }), L.Labels.L, "Labels") same(rawget(box:AddLabel("long", true), "AddKeyPicker"), nil, "wrapped")
	same(box:AddDivider().Type, "Divider", "divider")
	same(label:AddColorPicker("Col", { Callback = hear("c") }), label, "returns the parent")
	local color = L.Options.Col
	same(color.Value:ToHex(), "ffffff", "white") color:SetValue({ 0, 1, 1 }, 0.5) same(heard.c:ToHex(), "ff0000", "hsv") same(color.Transparency, 0.5, "alpha")
	color:SetValueRGB(e.Color3.new(0, 0, 1)) same(color.Value:ToHex(), "0000ff", "rgb")
	same(toggle:AddKeyPicker("K", { Callback = hear("k"), ChangedCallback = hear("changed"), SyncToggleState = true }), toggle, "returns the parent")
	local key = L.Options.K
	same(key.Value, "None", "no key") same(key.Mode, "Toggle", "mode") key:SetValue({ "F", "Hold" }) same(heard.changed, "F", "changed") same(key.Mode, "Hold", "mode set")
	key:SetValue({ "F", "Toggle" }) toggle:SetValue(false) t.C.key("F") t.settle(0.1) same(toggle.Value, true, "synced") same(heard.k, true, "active") same(key:GetState(), true, "state")
	local stats = box:AddStats({ Suffix = "k" }) stats:Set("Honey", 12) t.settle(0.5) same(t.find('12<font transparency="0.35">k</font>') ~= nil or t.find("12k") ~= nil, true, "stats") stats:Remove("Honey") stats:Clear()
	box:AddPalette("P", {}):SetVisible(false)
	local deps = box:AddDependencyBox() deps:AddLabel("In") deps:SetupDependencies({ { toggle, true }, { one, "c" } })
	same(deps.Frame.Visible, false, "one doesn't match") one:SetValue("c") same(deps.Frame.Visible, true, "all match")
	local tabs = t.Tab:AddRightTabbox() tabs:AddTab("A"):AddToggle("InTab", {}) tabs:AddTab("B")
	t.Tab:UpdateWarningBox({ Text = "Careful" }) t.settle(0.2) same(t.find("Notice") ~= nil and t.find("Careful") ~= nil, true, "banner")
	local other = t.Window:AddTab("Other", "map", "Words") other:Show() same(t.Window.ActiveTab, other, "Show")
	same(table.concat(t.Window:GetTabOrder(), " "), "Main Other", "order") t.Window:SetTabOrder({ "Other" }) same(t.Window:GetTabOrder()[1], "Other", "reordered")
	for _, theme in ("Dusk Slate Sand Amethyst Glacier Sakura Aurora Onyx Frost Neon Ember Midnight Smoke"):split(" ") do
		same(t.sources.api:find(theme, 1, true) ~= nil and L:SetTheme(theme), true, theme) same(L.Theme, theme, "theme")
	end
	for _, font in ("Gotham Builder Roboto Nunito Ubuntu Source Titillium Josefin Oswald Merriweather Fredoka Mono"):split(" ") do
		L:SetFontFamily(font) same(L.FontFamily, font, "font")
	end
	L:Notify({ Title = "Hi", Type = "Error" }):Destroy()
	L.KeybindFrame.Visible = true
	L:SetDPIScale(125) L:SetNotifySide("Left") L:OpenCustomize("Glass") t.settle(0.5) L:CloseCustomize() t.settle(1)
	local left L:OnUnload(function() left = true end) L:Unload() t.settle(0.5) same(left, true, "OnUnload") same(L.Unloaded, true, "Unloaded")
	same(#t.C.errors, 0, "errors")
end)

------------------------------------------------------------------------------------------------------- under a hand
local function drag(t, u, dx, dy, steps, options)
	options = options or {}
	local x, y = t.middle(u)
	x += options.from or 0
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
	if options.hold then t.settle(options.hold) end
	for i = 1, steps do t.C.move(x + dx * i / steps, y + dy * i / steps) t.C.step() end
	if options.wait then t.settle(options.wait) end
	t.C.up(x + dx, y + dy)
	t.settle(1)
end
local function named(root, name) for _, d in root:GetDescendants() do if d.Name == name then return d end end return nil end

check("a slider taken by its knob keeps its value until it moves", function(t)
	local slider = t.window():AddSlider("S", { Min = 0, Max = 100, Default = 40 })
	t.settle(1)
	local knob = named(t.Window.Main, "Tube"):FindFirstChild("Knob")
	local x, y = t.middle(knob)
	t.C.move(x + 4, y) t.C.step() t.C.down(x + 4, y) t.C.step()
	same(slider.Value, 40, "value while it is only held")
	t.C.move(x + 44, y) t.C.step()
	same(slider.Value > 50, true, "it moved with the pointer")
	local value = slider.Value
	t.C.up(x + 44, y) t.settle(1)
	same(slider.Value, value, "value after it was let go")
end)
check("a finger that scrolls the page over a slider leaves it alone", function(t)
	local slider = t.window():AddSlider("S", { Min = 0, Max = 100, Default = 40 })
	t.settle(1)
	local tube = named(t.Window.Main, "Tube")
	drag(t, tube, 4, 60, 8, { from = 40 })
	same(slider.Value, 40, "value")
	drag(t, tube, 60, 4, 8, { from = 40 })
	same(slider.Value ~= 40, true, "sideways it slides")
	same(tube:FindFirstAncestorWhichIsA("ScrollingFrame").ScrollingEnabled, true, "the page scrolls again")
end, { touch = true })
check("a number can be typed into a slider", function(t)
	local heard
	local slider = t.window():AddSlider("S", { Min = 0, Max = 100, Default = 40, Suffix = " studs", Callback = function(v) heard = v end })
	t.settle(1)
	t.click(named(t.Window.Main, "Type"))
	t.C.erase(10) t.C.enter("73") t.C.key("Return") t.settle(0.5)
	same(slider.Value, 73, "value") same(heard, 73, "callback")
	t.click(named(t.Window.Main, "Type"))
	t.C.erase(10) t.C.enter("900") t.C.key("Return") t.settle(0.5)
	same(slider.Value, 100, "kept inside the range")
end)
check("a switch can be slid, and that is not a click too", function(t)
	local calls = 0
	local toggle = t.window():AddToggle("T", { Callback = function() calls += 1 end })
	t.settle(1)
	local switch = named(t.Window.Main, "Switch")
	drag(t, switch, 24, 0, 6, { from = -10 })
	same(toggle.Value, true, "slid on") same(calls, 1, "callbacks")
	drag(t, switch, 6, 0, 3, { from = 8 })
	same(toggle.Value, true, "slid a little and back") same(calls, 1, "callbacks after that")
	t.click(switch)
	same(toggle.Value, false, "a click still flips it")
end)
check("a tab is picked up at once, and its new place is kept for next time", function(t)
	t.window()
	for _, name in { "Two", "Three", "Four" } do t.Window:AddTab(name) end
	t.settle(1)
	local step = t.Window.Tabs[3].Button.AbsolutePosition.Y - t.Window.Tabs[2].Button.AbsolutePosition.Y
	drag(t, t.Window.Tabs[1].Button, 0, step * 2.4, 10)
	same(table.concat(t.Window:GetTabOrder(), " "), "Two Three Main Four", "order")
	same(t.Window.ActiveTab.Name, "Main", "open tab")
	t.Library:Unload()
	t.Library = t.chunk(t.sources.library, "Library")()
	t.window()
	for _, name in { "Two", "Three", "Four" } do t.Window:AddTab(name) end
	t.settle(1)
	same(table.concat(t.Window:GetTabOrder(), " "), "Two Three Main Four", "order next time")
end)
check("a tab pulled away from the list goes back, and a slip is a click", function(t)
	t.window()
	for _, name in { "Two", "Three" } do t.Window:AddTab(name) end
	t.settle(1)
	drag(t, t.Window.Tabs[1].Button, 240, 90, 10, { wait = 0.3 })
	same(table.concat(t.Window:GetTabOrder(), " "), "Main Two Three", "order")
	drag(t, t.Window.Tabs[2].Button, 9, 3, 2)
	same(t.Window.ActiveTab.Name, "Two", "open tab")
end)
check("a long list of tabs scrolls while one is carried", function(t)
	t.window()
	for i = 2, 24 do t.Window:AddTab("T" .. i) end
	t.settle(1)
	local tab = t.Window.Tabs[1]
	drag(t, tab.Button, 0, 510, 12, { wait = 3 })
	same(table.find(t.Window.Tabs, tab), 24, "place")
end)
for _, shape in { "up", "side" } do
	check("a finger rearranges tabs on a phone, " .. shape, function(t)
		t.window()
		for _, name in { "Two", "Three", "Four" } do t.Window:AddTab(name) end
		t.settle(1)
		local tab, up = t.Window.Tabs[1], shape == "up"
		drag(t, tab.Button, up and 150 or 0, up and 0 or 80, 10)
		same(table.find(t.Window.Tabs, tab), 1, "place when it was swiped")
		drag(t, tab.Button, up and 150 or 0, up and 0 or 80, 10, { hold = 0.4 })
		same(table.find(t.Window.Tabs, tab) > 1, true, "moved when it was held first")
		same(#t.C.errors, 0, "errors")
	end, Screens[shape])
end
check("the window can be thrown, caught and still be in reach", function(t)
	t.window() t.settle(6)
	local main = t.Window.Main
	local x, y = main.AbsolutePosition.X + 60, main.AbsolutePosition.Y + 26 + t.C.opt.inset
	t.C.move(x, y) t.C.down(x, y)
	for i = 1, 8 do t.C.move(x + i * 12, y - i * 60) t.C.step() end
	t.C.up(x + 96, y - 480)
	t.settle(1)
	local top = main.AbsolutePosition.Y + t.C.opt.inset
	same(top >= -1, true, "top edge on the screen: " .. top)
	t.settle(5)
	same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
end)
------------------------------------------------------------------------------------------------------- the pill
local function pill(t, percent)
	t.window({ Title = "Test", Bubble = true })
	for _, name in { "Two", "Three" } do t.Window:AddTab(name) end
	t.settle(1)
	t.Library:Toggle(false)
	t.settle(1.5)
	if percent then t.Library:SetDPIScale(percent) t.settle(1.5) end
	return t.Window.Bubble
end
local function showing(t, u) while u and u.ClassName ~= "ScreenGui" do if u.Visible == false then return false end u = u.Parent end return true end
for shape, setup in { desk = { "desk" }, up = { "up" }, side = { "side" }, ["desk at 150 %"] = { "desk", 150 }, ["up at 75 %"] = { "up", 75 } } do
	local screen, percent = Screens[setup[1]], setup[2]
	check("a click on the pill opens the menu, " .. shape, function(t)
		local shape = pill(t, percent)
		t.settle(6) -- tucked away
		t.click(shape) t.settle(1.5)
		same(t.Library.Toggled, true, "open")
		same(t.Window.Holder.Visible, true, "the window shows")
		same(shape.Visible, false, "the pill shows")
		same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
		same(#t.C.errors, 0, "errors")
	end, screen)
	check("holding the pill opens the tabs, " .. shape, function(t)
		local shape = pill(t, percent)
		local x, y = t.middle(shape)
		t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8) t.C.up(x, y) t.settle(0.5)
		same(t.Library.Toggled, false, "open")
		local row = named(shape, "Tab_Two")
		same(row ~= nil and showing(t, row), true, "the tabs show")
		t.click(row) t.settle(1.5)
		same(t.Library.Toggled, true, "open after a tab was picked")
		same(t.Window.ActiveTab.Name, "Two", "tab")
		same(#t.C.errors, 0, "errors")
	end, screen)
	check("a held press slides on to a tab, " .. shape, function(t)
		local shape = pill(t, percent)
		local x, y = t.middle(shape)
		t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8)
		local tx, ty = t.middle(named(shape, "Tab_Three"))
		t.C.move((x + tx) / 2, (y + ty) / 2) t.C.step() t.C.move(tx, ty) t.C.step() t.C.up(tx, ty) t.settle(1.5)
		same(t.Library.Toggled, true, "open")
		same(t.Window.ActiveTab.Name, "Three", "tab")
	end, screen)
end
check("the pill, notifications and list of keys follow the menu's scale", function(t)
	t.window():AddLabel("Bound"):AddKeyPicker("K", { Default = "J", Text = "Bound" })
	local list = t.Library.KeybindFrame
	list.Visible = true
	list.Position = t.C.env.UDim2.fromOffset(300, 200)
	t.Library:Notify({ Title = "Hello", Description = "What it says", Time = 60 })
	t.Library:Toggle(false) t.settle(8)
	local parts = { pill = t.Window.Bubble, notification = t.find("Hello").Parent.Parent, slot = t.find("Hello").Parent.Parent.Parent, keys = list }
	local before = {}
	for name, part in parts do before[name] = part.AbsoluteSize end
	for _, percent in { 150, 75, 100 } do
		t.Library:SetDPIScale(percent) t.settle(1.5)
		for name, part in parts do
			if name ~= "pill" then same(math.abs(part.AbsoluteSize.X - before[name].X * percent / 100) < 1, true, `{name}, width at {percent}`) end
			same(math.abs(part.AbsoluteSize.Y - before[name].Y * percent / 100) < 1.6, true, `{name}, height at {percent}`)
		end
		same(t.Window.Bubble.AbsolutePosition.X + t.Window.Bubble.AbsoluteSize.X >= t.C.opt.viewport[1], true, `the pill reaches the edge at {percent}`)
		same(list.AbsolutePosition.X, 300, `the list stays where a script put it at {percent}`)
		drag(t, list, 60, 0, 6, { wait = 0.2 })
		same(math.abs(list.AbsolutePosition.X - 360) < 12, true, `the list follows the hand at {percent}: {list.AbsolutePosition.X}`)
		list.Position = t.C.env.UDim2.fromOffset(300, 200) t.settle(0.5)
	end
	drag(t, parts.notification, 160, 0, 6) t.settle(1)
	same(t.find("Hello"), nil, "after a swipe")
	same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
	same(#t.C.errors, 0, "errors")
end)
check("pointing at the pill opens nothing, and a right click opens its tabs", function(t)
	local shape = pill(t)
	t.settle(6)
	local tucked = shape.AbsoluteSize.X
	local x, y = t.middle(shape)
	t.C.move(1590, y) t.settle(5)
	same(shape.AbsoluteSize.X > tucked, true, "it came out and stays")
	same(t.Library.Toggled, false, "open")
	same(named(shape, "Tab_Two"), nil, "tabs")
	t.C.down(1590, y, true) t.C.step() t.C.up(1590, y) t.settle(0.5)
	same(named(shape, "Tab_Two") ~= nil, true, "tabs after a right click")
	t.C.move(300, 300) t.settle(2)
	same(showing(t, named(shape, "Tab_Two")), true, "they stay when the pointer leaves")
	t.C.down(300, 300) t.C.step() t.C.up(300, 300) t.settle(0.5)
	same(showing(t, named(shape, "Tab_Two")), false, "they close with a press beside them")
	t.settle(6)
	same(shape.AbsoluteSize.X, tucked, "tucked away again")
	same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
end)
check("the pill goes around a corner, comes off, floats and docks again", function(t)
	local shape = pill(t)
	local x, y = t.middle(shape)
	x = 1590
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
	for i = 1, 20 do t.C.move(x, y - (y - 40) * i / 20) t.C.step() end
	for i = 1, 20 do t.C.move(x - 500 * i / 20, 40) t.C.step() end
	t.C.up(x - 500, 40) t.settle(1)
	same(shape.AbsolutePosition.Y + t.C.opt.inset < 1, true, "it is on the top edge")
	x, y = t.middle(shape)
	y = 20
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
	for i = 1, 20 do t.C.move(x, y + 400 * i / 20) t.C.step() end
	for _ = 1, 6 do t.C.step() end
	t.C.up(x, y + 400) t.settle(1)
	local _, my = t.middle(shape)
	same(math.abs(my - y - 400) < 30, true, `it floats where it was left ({my})`)
	t.click(shape) t.settle(1.5)
	same(t.Library.Toggled, true, "a click opens it there too")
	same(#t.C.errors, 0, "errors")
end)

------------------------------------------------------------------------------------------------------- cards, search, dialogs, notifications
check("a card folds with a click on its title, and stays folded next time", function(t)
	local box = t.window()
	for i = 1, 6 do box:AddToggle("T" .. i, { Text = "T" .. i }) end
	t.settle(1)
	local tall = box.Card.AbsoluteSize.Y
	t.click(named(box.Card, "Fold")) t.settle(1.5)
	local small = box.Card.AbsoluteSize.Y
	same(small < 60, true, "folded: " .. small)
	same(box.Collapsed, true, "Collapsed")
	same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
	t.Library:Unload()
	t.Library = t.chunk(t.sources.library, "Library")()
	box = t.window()
	for i = 1, 6 do box:AddToggle("T" .. i, { Text = "T" .. i }) end
	t.settle(1)
	same(box.Card.AbsoluteSize.Y, small, "folded the next time")
	box:SetCollapsed(false) t.settle(1.5)
	same(box.Card.AbsoluteSize.Y, tall, "open again")
	same(#t.C.errors, 0, "errors")
end)
check("a fold turned around half-way comes back without a jump", function(t)
	local box = t.window()
	for i = 1, 6 do box:AddToggle("T" .. i, { Text = "T" .. i }) end
	t.settle(1)
	local tall = box.Card.AbsoluteSize.Y
	box:SetCollapsed(true)
	for _ = 1, 4 do t.C.step(1 / 60) end
	box:SetCollapsed(false)
	local last, most = box.Card.AbsoluteSize.Y, 0
	for _ = 1, 60 do t.C.step(1 / 60) most = math.max(most, math.abs(box.Card.AbsoluteSize.Y - last)) last = box.Card.AbsoluteSize.Y end
	same(last, tall, "height")
	same(most < tall / 3, true, "largest step " .. most)
end)
for _, shape in { "desk", "up", "side" } do
	check("the search finds a control in a closed tab and goes there, " .. shape, function(t)
		t.window()
		local other = t.Window:AddTab("Combat")
		local card = other:AddRightGroupbox("Aim", nil, true)
		for i = 1, 14 do card:AddToggle("A" .. i, { Text = "Filler " .. i }) end
		card:AddSlider("Fov", { Text = "Field of view", Min = 1, Max = 10 })
		card:AddToggle("Gone", { Text = "Field hidden", Visible = false })
		t.settle(1)
		t.click(named(t.Window.Main, "Search")) t.settle(0.6)
		local panel = named(t.Library.ScreenGui, "SearchPanel")
		same(panel ~= nil, true, "the panel")
		t.C.enter("view field") t.settle(0.2)
		local results = {}
		for _, d in panel:GetDescendants() do if d.Name == "Result" and d.Visible then table.insert(results, d) end end
		same(#results, 1, "results")
		t.click(results[1]) t.settle(1)
		same(t.Window.ActiveTab.Name, "Combat", "tab")
		same(card.Collapsed, false, "Collapsed")
		local holder, view = t.Library.Options.Fov.Holder, other.Scroller
		local at = holder.AbsolutePosition.Y - view.AbsolutePosition.Y
		same(at >= 0 and at + holder.AbsoluteSize.Y <= view.AbsoluteSize.Y + 1, true, `in view, at {at} of {view.AbsoluteSize.Y}`)
		t.settle(3)
		same(named(holder, "Mark"), nil, "the ring")
		same(#t.C.errors, 0, "errors")
	end, Screens[shape])
end
check("a dialog runs the answer that was picked", function(t)
	t.window() t.settle(1)
	local ran = 0
	t.Window:AddDialog({ Title = "Delete it?", Description = "This can't be undone.", Buttons = { { Text = "Keep" }, { Text = "Delete", Risky = true, Func = function() ran += 1 end } } })
	t.settle(0.6)
	same(t.find("Delete it?") ~= nil, true, "it shows")
	same(t.find("Keep") ~= nil, true, "Keep shows")
	t.click(t.find("Keep")) t.settle(0.6)
	same(ran, 0, "after Keep")
	same(t.find("Delete it?"), nil, "it closed")
	local dialog = t.Window:AddDialog({ Title = "Again?", Dismissable = false, Func = function() ran += 1 end })
	t.settle(0.6)
	same(t.find("OK") ~= nil, true, "OK shows at first")
	t.C.move(30, 30) t.C.down(400, 300) t.C.up(400, 300) t.settle(0.3)
	same(t.find("OK") ~= nil, true, "OK shows")
	t.click(t.find("OK")) t.settle(0.6)
	same(ran, 1, "after OK")
	dialog:Dismiss()
	t.Window:AddDialog({ Title = "Beside" }) t.settle(0.6)
	local x, y = t.middle(t.Window.Main)
	t.C.move(x, y - 200) t.C.down(x, y - 200) t.C.up(x, y - 200) t.settle(0.6)
	same(t.find("Beside"), nil, "a click beside it closes it")
	t.settle(1)
	same(table.concat(t.C.live().steppers, ", "), "", "still running at rest")
	same(#t.C.errors, 0, "errors")
end)
check("a button with Confirm asks first", function(t)
	local box = t.window()
	local ran = 0
	box:AddButton({ Text = "Reset all", Risky = true, Confirm = "Everything goes back.", Func = function() ran += 1 end })
	t.settle(1)
	t.click(t.find("Reset all")) t.settle(0.6)
	same(ran, 0, "before the answer")
	t.click(t.find("Cancel")) t.settle(0.6)
	same(ran, 0, "after Cancel")
	t.click(t.find("Reset all")) t.settle(0.6)
	local panel = named(t.Library.ScreenGui, "Dialog")
	local answers = {}
	for _, d in panel:GetDescendants() do if d.Name == "Answer" then table.insert(answers, d) end end
	t.click(answers[2]) t.settle(0.6)
	same(ran, 1, "after the yes")
end)
check("a notification changes, counts its steps and goes after the last one", function(t)
	t.window() t.settle(1)
	local n = t.Library:Notify({ Title = "Loading", Description = "0 of 3", Steps = 3, Time = 1 })
	t.settle(8)
	same(t.find("Loading") ~= nil, true, "it stays until it is done")
	n:ChangeStep(2) n:ChangeDescription("2 of 3")
	t.settle(0.5)
	same(t.find("2 of 3") ~= nil, true, "the new text")
	n:ChangeTitle("Loaded") n:ChangeStep(3)
	t.settle(3)
	same(t.find("Loaded"), nil, "gone")
	same(#t.C.errors, 0, "errors")
end)
check("a notification can be swiped away, and stays when it was only nudged", function(t)
	t.window() t.settle(1)
	t.Library:Notify({ Title = "Hello", Time = 60 })
	t.settle(1)
	local toast = t.find("Hello").Parent.Parent
	drag(t, toast, 30, 0, 6, { wait = 0.2 })
	same(t.find("Hello") ~= nil, true, "after a nudge")
	drag(t, toast, 160, 0, 6)
	t.settle(1)
	same(t.find("Hello"), nil, "after a swipe")
	same(#t.C.errors, 0, "errors")
end)
check("a dropdown's disabled value can't be picked, and values can be added", function(t)
	local box = t.window()
	local drop = box:AddDropdown("D", { Values = { "One", "Two" }, DisabledValues = { "Two" } })
	drop:AddValues({ "Three" })
	t.settle(1)
	t.click(named(t.Window.Main, "Field")) t.settle(0.6)
	t.click(t.find("Two")) t.settle(0.2)
	same(drop.Value, nil, "value after the disabled one")
	t.click(t.find("Three")) t.settle(0.6)
	same(drop.Value, "Three", "value")
end)

-- The calls taken over from Obsidian, by part.
for _, more in { require("./test_media"), require("./test_elements"), require("./test_window"), require("./test_library"), require("./test_seams"), require("./test_screens"), require("./test_glass"), require("./test_sidebar") } do more(check, same, keys) end
check("every sound is written once, is a whole WAV file and never too loud", function(t)
	t.window() t.settle(1)
	local names = ("Hover Tick End Press ToggleOn ToggleOff Tab Open Close Lift Drop Deploy Ask Notify Success Warning Error"):split(" ")
	for _, name in names do t.Library:PlaySound(name) t.settle(0.4) end
	local count = 0
	for path, data in t.C.files do
		if path:find("%.wav$") then
			count += 1
			local file = buffer.fromstring(data)
			same(data:sub(1, 4) .. data:sub(9, 16) .. data:sub(37, 40), "RIFFWAVEfmt data", path)
			same(buffer.readu32(file, 40), #data - 44, path .. ", its length")
			local most = 0
			for at = 44, #data - 2, 2 do most = math.max(most, math.abs(buffer.readi16(file, at))) end
			same(most <= 23000 and most > 22000, true, `{path}, its peak {most}`)
			same(math.abs(buffer.readi16(file, #data - 2)) < 40, true, path .. " ends quietly")
		end
	end
	same(count, #names, "files")
	same(#t.C.errors, 0, "errors")
end)

------------------------------------------------------------------------------------------------------- Obsidian's ways
check("a card takes Obsidian's arguments: name, icon, visible, collapsed, fixed", function(t)
	t.window()
	local open, hidden = t.Tab:AddLeftGroupbox("Open", nil, true), t.Tab:AddRightGroupbox("Hidden", nil, false)
	local folded, fixed = t.Tab:AddLeftGroupbox("Folded", nil, true, true), t.Tab:AddRightGroupbox("Fixed", nil, true, false, true)
	for _, box in { open, hidden, folded, fixed } do box:AddLabel(box.Name .. " label") end
	t.settle(1)
	same(t.find("Open label") ~= nil, true, "the open one shows")
	same(t.find("Hidden label"), nil, "the hidden one")
	same(t.find("Folded label"), nil, "the folded one")
	hidden:SetVisible(true) folded:SetCollapsed(false) t.settle(1)
	same(t.find("Hidden label") ~= nil and t.find("Folded label") ~= nil, true, "both show")
	same(named(fixed.Card, "Fold"), nil, "a fixed one has nothing to fold it by")
	fixed:SetCollapsed(true) t.settle(1)
	same(t.find("Fixed label"), nil, "a script can still fold it")
	same(#t.C.errors, 0, "errors")
end)
check("configs and themes saved by Obsidian load, as files and as text", function(t)
	local box, L = t.window(), t.Library
	t.addons("Hub")
	local order = {}
	box:AddToggle("a", { Callback = function() table.insert(order, "a") end }) box:AddSlider("s", { Rounding = 1 }) box:AddInput("i", {})
	box:AddDropdown("d", { Values = { "x", "y" }, Callback = function() table.insert(order, "d") end }) box:AddDropdown("m", { Values = { "x", "y" }, Multi = true })
	box:AddLabel("c"):AddColorPicker("c", { Transparency = 0 }) box:AddLabel("k"):AddKeyPicker("k", {})
	local config = [[{"timestamp":"01.12.2026 10:00:00","name":"old","objects":[{"type":"Toggle","idx":"a","value":true},{"type":"Slider","idx":"s","value":"3.5"},
		{"type":"Input","idx":"i","text":"hi"},{"type":"Dropdown","idx":"d","value":"y","multi":false},{"type":"Dropdown","idx":"m","value":{"x":true},"multi":true},
		{"type":"ColorPicker","idx":"c","value":"ff0000","transparency":0.5},{"type":"KeyPicker","idx":"k","key":"G","mode":"Hold","modifiers":[],"toggled":false},
		{"type":"Groupbox","idx":"Card","tabIdx":"Main","collapsed":true}],"keybindMenu":{"visible":true}}]]
	t.env.writefile("Hub/settings/old.json", config)
	local function read() local o = L.Options return `{L.Toggles.a.Value} {o.s.Value} {o.i.Value} {o.d.Value} {keys(o.m.Value)} {o.c.Value:ToHex()} {o.c.Transparency} {o.k.Value} {o.k.Mode}` end
	local want = "true 3.5 hi y x ff0000 0.5 G Hold"
	same(t.Save:Load("old"), true, "Load") same(read(), want, "from the file")
	local text = t.Save:SaveJSON()
	L.Toggles.a:SetValue(false) L.Options.s:SetValue(0) L.Options.m:SetValue({}) L.Options.d:SetValue("x")
	table.clear(order)
	t.Save:SetLoadingOrder(true, { "Dropdown", "Toggle" })
	same(t.Save:LoadJSON(text), true, "LoadJSON") same(read(), want, "from the text") same(table.concat(order, " "), "d a", "the order")
	same(t.Save:LoadJSON("{"), false, "a text that isn't a config")
	same(t.Save:SaveAutoloadConfig("none"), false, "autoload of a config that isn't there")
	same(t.Save:SaveAutoloadConfig("old"), true, "autoload") same(t.Save:GetAutoloadConfig(), "old", "its name")
	same(t.Save:DeleteAutoLoadConfig(), true, "no autoload") same(t.Save:GetAutoloadConfig(), nil, "its name after")

	t.env.writefile("Hub/themes/mine.json", [[{"FontColor":"fefefe","MainColor":"1e1842","AccentColor":"c50754","BackgroundColor":"191335","OutlineColor":"3c355d","FontFace":"Code","BackgroundImage":""}]])
	same(t.Theme:GetDefaultTheme(), "none", "no default yet")
	t.Theme:SaveDefault("mine") same(t.Theme:GetDefaultTheme(), "mine", "default")
	same(t.Theme:LoadDefault(), true, "LoadDefault") t.settle(1)
	same(L.Scheme.AccentColor:ToHex(), "c50754", "accent") same(L.Scheme.BackgroundColor:ToHex(), "191335", "background")
	local look = t.Theme:SaveJSON()
	t.Theme:SetDefaultTheme({ AccentColor = t.env.Color3.new(0, 1, 0) }) t.settle(1) same(L.Scheme.AccentColor:ToHex(), "00ff00", "SetDefaultTheme")
	same(t.Theme:LoadJSON(look), true, "LoadJSON") t.settle(1) same(L.Scheme.AccentColor:ToHex(), "c50754", "accent from the text")
	same(t.Theme:DeleteDefaultTheme(), true, "DeleteDefaultTheme") same(t.Theme:LoadDefault(), false, "nothing to load")
	same(#t.C.errors, 0, "errors") same(#t.C.logs, 0, "warnings")
end)
check("a dialog takes Obsidian's index and footer buttons", function(t)
	t.window() t.settle(1)
	local heard = {}
	local function footer(auto)
		return { Title = "Sure?", Description = "Really.", AutoDismiss = auto, FooterButtons = {
			Yes = { Title = "Remove", Variant = "Destructive", Order = 2, Callback = function(dialog) table.insert(heard, "yes") dialog:Dismiss() end },
			No = { Title = "Leave", Variant = "Ghost", Order = 1, Callback = function() table.insert(heard, "no") end },
		} }
	end
	t.Window:AddDialog("Ask", footer(false)) t.settle(0.6)
	same(t.middle(t.find("Leave")) < t.middle(t.find("Remove")), true, "in their order")
	t.click(t.find("Leave")) t.settle(0.6)
	same(t.find("Sure?") ~= nil, true, "it stays until the script closes it")
	t.click(t.find("Remove")) t.settle(0.6)
	same(t.find("Sure?"), nil, "the script closed it")
	t.Window:AddDialog("Ask", footer()) t.settle(0.6)
	t.click(t.find("Leave")) t.settle(0.6)
	same(t.find("Sure?"), nil, "an answer closes it")
	same(table.concat(heard, " "), "no yes no", "answers")
	same(#t.C.errors, 0, "errors")
end)
------------------------------------------------------------------------------------------------------- bug hunt: files, saving, notifications, dialogs, search
local function hub(t, again) -- a script with a few controls and the config card; `again` runs it a second time
	if again then t.Library:Unload() t.Library = t.chunk(t.sources.library, "Library")() end
	local box = t.window()
	box:AddToggle("A", { Text = "A" })
	box:AddSlider("B", { Text = "B", Min = 0, Max = 100, Default = 5 })
	t.addons()
	t.Save:BuildConfigSection(t.Tab)
	t.Save:LoadAutoloadConfig()
	t.settle(1)
	return t.Library.Toggles, t.Library.Options
end
check("a damaged entry in a config is passed over", function(t)
	local toggles, options = hub(t)
	t.env.writefile("Test/settings/odd.json", [[{"objects":[1,true,"x",{},{"type":"Slider","idx":"B","value":"42"}]}]])
	same(t.Save:Load("odd"), true, "loaded")
	same(options.B.Value, 42, "B")
	toggles.SaveManager_Autosave:SetValue(true)
	toggles.A:SetValue(true) t.settle(2)
	hub(t, true) t.Save:Load("odd")
	same(t.Library.Toggles.A.Value, true, "A, saved after it")
end)
check("a change on its way to one config isn't lost to another save or load", function(t)
	local toggles, options = hub(t)
	t.Save:Save("a")
	toggles.SaveManager_Autosave:SetValue(true)
	options.B:SetValue(42)
	local ok, err = t.Save:Save("b")
	same(ok, true, "saved") same(err, nil, "and nothing wrong")
	options.B:SetValue(7)
	t.Save:Load("a")
	same(options.B.Value, 42, "B in a")
	options.B:SetValue(8)
	t.Save:Load("a") t.settle(2)
	local shown = options.B.Value
	t.Save:Load("b")
	same(options.B.Value, 7, "B in b")
	t.Save:Load("a")
	same(options.B.Value, shown, "B in a, as it was last shown")
end)
check("a config may have any name a file can have", function(t)
	hub(t)
	local names = { ".hidden", "a b", "a.json", "autoload", "ключ" }
	for _, name in names do t.Library.Options.SaveManager_ConfigName:SetValue(name) t.click(t.find("Create")) t.settle(0.2) same(t.Library.Options.SaveManager_ConfigList.Value, name, "picked") end
	same(table.concat(t.Save:RefreshConfigList(), "|"), table.concat(names, "|"), "listed")
	t.Library.Options.SaveManager_ConfigName:SetValue("x/..\\y") t.click(t.find("Create")) t.settle(0.2)
	same(t.Save.Current, "x .. y", "slashes")
end)
local FILES = { "writefile", "readfile", "isfile", "isfolder", "makefolder", "listfiles", "delfile" }
for _, name in FILES do
	for _, how in { false, "error" } do
		check(`a script and its config card run where {name} {how and "fails" or "is missing"}`, function(t)
			local toggles, options = hub(t)
			t.Theme:LoadDefault() t.Theme:ApplyToTab(t.Tab)
			local said = {}
			local notify = t.Library.Notify
			function t.Library:Notify(info, ...) table.insert(said, info.Description) return notify(self, info, ...) end
			toggles.SaveManager_Autosave:SetValue(true) toggles.A:SetValue(true)
			t.Save:Save("one") t.Save:Load("one") t.Theme:SaveCustomTheme("mine") t.Theme:ApplyTheme("mine") t.Theme:SaveDefault("mine") t.Theme:LoadDefault()
			t.Save:Delete("one") t.Theme:Delete("mine")
			t.settle(2)
			if name == "writefile" then same(said[1], "This executor can't save files.", "what it says") same(toggles.SaveManager_Autosave.Value, false, "the switch") end
			t.Library:Unload() t.settle(1)
			same(#t.C.errors, 0, "errors")
		end, { executor = { [name] = how } })
	end
end
check("what a script turns off as it unloads stays on in the config", function(t)
	local toggles, options = hub(t)
	t.Library:OnUnload(function() toggles.A:SetValue(false) options.B:SetValue(0) end)
	toggles.SaveManager_Autosave:SetValue(true)
	toggles.A:SetValue(true) options.B:SetValue(42) -- not yet saved
	t.Library:Unload() t.settle(2)
	toggles, options = hub(t, true)
	same(toggles.A.Value, true, "A") same(options.B.Value, 42, "B")
end)
check("what autosave kept is still there the next time", function(t)
	local toggles, options = hub(t)
	toggles.SaveManager_Autosave:SetValue(true)
	toggles.A:SetValue(true) options.B:SetValue(42)
	t.settle(2)
	for _ = 1, 2 do
		toggles, options = hub(t, true)
		same(toggles.A.Value, true, "A") same(options.B.Value, 42, "B")
		same(toggles.SaveManager_Autosave.Value, true, "the switch")
	end
	same(table.concat(t.Save:RefreshConfigList(), ", "), "default", "configs")
	-- Not loaded on start, it isn't written over either.
	toggles.SaveManager_Autoload:SetValue(false)
	toggles, options = hub(t, true)
	same(toggles.SaveManager_Autosave.Value, false, "the switch, with nothing to save to")
	options.B:SetValue(7) toggles.SaveManager_Autosave:SetValue(true)
	same(t.Save.Current, "default 2", "the new one")
	t.Save:Load("default")
	same(options.B.Value, 42, "B in the first one")
end)
check("a script started again before it had its window leaves no second one", function(t)
	t.Library:Unload() -- what the second run does while the first still waits for its addons
	local ticks = 0
	t.window() t.Box:AddToggle("A", { Text = "A" })
	t.Library:GiveSignal(t.env.game:GetService("RunService").Heartbeat:Connect(function() ticks += 1 end))
	t.Library:Notify("Loaded") t.Library:Toggle()
	t.settle(3)
	same(#t.C.live().roots, 0, "on the screen") same(ticks, 0, "its loop ran")
	same(#t.C.errors, 0, "errors")
end)
check("Unload stops the clock of a notification", function(t)
	t.window() t.settle(1)
	t.Library:Notify("Stay", 600) t.settle(1)
	t.Library:Unload() t.settle(30)
	same(#t.C.live().threads, 0, "threads")
end)
check("a notification with no steps to take goes by itself", function(t)
	t.window() t.settle(1)
	t.Library:Notify({ Title = "Loading", Steps = 0, Time = 1 })
	t.settle(4)
	same(t.find("Loading"), nil, "gone")
end)

for _, shape in { "desk", "side" } do
	check("notifications come past the ones that count steps, " .. shape, function(t)
		t.window() t.settle(1)
		for i = 1, 4 do t.Library:Notify({ Title = "Getting " .. i, Steps = 5 }) end
		t.settle(1)
		for i = 1, 6 do t.Library:Notify({ Title = "Note " .. i, Time = 2 }) end
		local seen = {}
		for _ = 1, 100 do
			t.settle(0.2)
			for i = 1, 6 do if t.find("Note " .. i) then seen[i] = true end end
		end
		same(keys(seen), "1 2 3 4 5 6", "seen") same(t.find("Note 6"), nil, "the last one")
		same(t.find("Getting 1") ~= nil, true, "the first is still there")
	end, Screens[shape])
end

check("Ctrl+F doesn't put away a question that has to be answered", function(t)
	t.window() t.settle(1)
	local ran = 0
	t.Window:AddDialog({ Title = "Agree?", Dismissable = false, Func = function() ran += 1 end }) t.settle(0.6)
	local function find() t.C.key("LeftControl", "down") t.C.key("F") t.C.key("LeftControl", "up") t.settle(0.6) end
	find()
	same(t.find("Agree?") ~= nil, true, "it still shows")
	t.click(t.find("OK")) t.settle(1)
	same(ran, 1, "answered")
	find()
	same(named(t.Library.ScreenGui, "SearchPanel") ~= nil, true, "the search opens after it")
end)
check("the search takes no notice of capitals, and finds a name with signs in it", function(t)
	local box = t.window()
	for i, name in { "Скорость Ходьбы", "Über Élan", "HP < 50 and > 20", "<b>Bold</b> 100% (new) [x]" } do box:AddToggle("T" .. i, { Text = name }) end
	t.settle(1)
	t.Window._W:OpenSearch() t.settle(0.5)
	local panel = named(t.Library.ScreenGui, "SearchPanel")
	for typed, name in { ["скорость ходьбы"] = "Скорость Ходьбы", ["СКОРОСТЬ"] = "Скорость Ходьбы", ["über élan"] = "Über Élan", ["50 and"] = "HP < 50 and > 20", ["bold 100% ("] = "Bold 100% (new) [x]", ["[x"] = "Bold 100% (new) [x]" } do
		named(panel, "Search").Text = typed t.settle(0.1)
		same(t.find(name, panel) ~= nil, true, typed)
	end
	same(#t.C.errors, 0, "errors")
end)
check("a saved theme with a wrong value in it still loads", function(t)
	t.window() t.addons() t.settle(1)
	t.env.writefile("Test/themes/odd.json", [[{"PaneMid":"#112233","CardFill":"x","PaneTransparency":"abc"}]])
	t.Theme:SaveDefault("odd")
	same(t.Theme:LoadDefault(), true, "loaded") t.settle(1)
	same(t.Library:GetScheme().PaneMid:ToHex(), "112233", "its color")
	same(#t.C.errors, 0, "errors")
end)

for _, shape in { "desk", "side" } do
	check("a dialog with a long text keeps its answers on the screen, " .. shape, function(t)
		t.window() t.settle(1)
		t.Window:AddDialog({ Title = "News", Description = string.rep("a long story ", 200), Dismissable = false }) t.settle(1)
		local panel, view = named(t.Library.ScreenGui, "Dialog"), t.Window.Main
		same(panel.AbsolutePosition.Y >= view.AbsolutePosition.Y and panel.AbsolutePosition.Y + panel.AbsoluteSize.Y <= view.AbsolutePosition.Y + view.AbsoluteSize.Y, true, "inside the window")
		t.click(t.find("OK")) t.settle(1)
		same(t.find("News"), nil, "answered")
	end, Screens[shape])
end

check("a wrong value in a config leaves the control in one piece", function(t)
	t.window():AddToggle("T", { Text = "T" }):AddKeyPicker("K", { Text = "K", Default = "E" }):AddColorPicker("C", { Transparency = 0.5 })
	t.addons()
	t.env.writefile("Test/settings/odd.json", [[{"objects":[{"type":"KeyPicker","idx":"K","key":{"a":1}},{"type":"ColorPicker","idx":"C","value":"ff0000","transparency":"x"}]}]])
	same(t.Save:Load("odd"), true, "loaded") t.settle(1)
	same(typeof(t.Library.Options.K.Value), "string", "the key") same(t.Library.Options.C.Transparency, 0.5, "transparency")
	same(t.Library.Options.C.Value:ToHex(), "ff0000", "color")
	same(#t.C.logs + #t.C.errors, 0, "warnings")
end)
check("another folder's configs are left alone after a change of folder", function(t)
	local toggles, options = hub(t)
	t.Save:SetSubFolder("two") t.Save:Save("default")
	t.Save:SetSubFolder("one") t.Save:SetAutosave(true)
	options.B:SetValue(42)
	t.Save:SetSubFolder("two") same(toggles.SaveManager_Autosave.Value, false, "the switch") options.B:SetValue(43) t.settle(2)
	t.Save:Load("default") same(options.B.Value, 5, "B in two")
	t.Save:SetSubFolder("one") t.Save:Load("default") same(options.B.Value, 42, "B in one")
end)
check("a question that has to be answered comes back with the menu", function(t)
	t.window() t.settle(1)
	local ran = 0
	local dialog = t.Window:AddDialog({ Title = "Agree?", Dismissable = false, Func = function() ran += 1 end }) t.settle(0.6)
	for _ = 1, 2 do
		t.Library:Toggle(false) t.settle(1.5)
		t.Library:Toggle(true) t.settle(1.5)
		same(t.find("Agree?") ~= nil, true, "it is back")
	end
	t.click(t.find("OK")) t.settle(1)
	same(ran, 1, "answered")
	t.Library:Toggle(false) t.settle(1.5) t.Library:Toggle(true) t.settle(1.5)
	same(t.find("Agree?"), nil, "answered, it stays away")
	dialog = t.Window:AddDialog({ Title = "Agree?", Dismissable = false }) t.settle(0.6)
	t.Library:Toggle(false) t.settle(1.5) dialog:Dismiss() t.Library:Toggle(true) t.settle(1.5)
	same(t.find("Agree?"), nil, "taken back while the menu was away")
	same(#t.C.errors, 0, "errors")
end)
check("autosave keeps up with a script that never stops changing a control", function(t)
	local toggles, options = hub(t)
	toggles.SaveManager_Autosave:SetValue(true)
	options.B:SetValue(42)
	for i = 1, 60 do toggles.A:SetValue(i % 2 == 0) t.settle(0.5) end
	same(t.env.readfile("Test/settings/default.json"):find('"42"') ~= nil, true, "saved")
end)

for _, name in { "getgenv", "gethui", "getcustomasset" } do
	for _, how in { false, "error" } do
		check(`the menu opens where {name} {how and "fails" or "is missing"}`, function(t)
			t.window():AddToggle("A", { Text = "A" }) t.settle(1)
			same(t.find("A") ~= nil, true, "it shows")
			t.Library:Unload() t.settle(1)
			same(#t.C.errors, 0, "errors")
		end, { executor = { [name] = how } })
	end
end
check("a sound that was still being made when the menu was unloaded isn't left behind", function(t)
	t.window() t.settle(1)
	local sounds = t.env.game:GetService("SoundService")
	local had = #sounds:GetChildren()
	t.Library:PlaySound("Success") t.Library:Unload() t.settle(3)
	same(#sounds:GetChildren() <= had, true, "sounds")
end)
check("a config put in as text goes into the one that is saved by itself", function(t)
	local toggle = t.window():AddToggle("T", {})
	t.addons()
	t.Save:Save("a") t.Save:SetAutosave(true)
	toggle:SetValue(true) local text = t.Save:SaveJSON("x") toggle:SetValue(false) t.settle(2)
	same(t.Save:LoadJSON(text), true, "loaded") t.settle(2)
	toggle:SetValue(false) t.Library._changed = nil
	t.Save.Dirty = false t.Save:Load("a")
	same(toggle.Value, true, "what was saved")
end)
check("a card made again under its name is as the player left it", function(t)
	t.window() local box
	local function make() box = t.Tab:AddRightGroupbox("Again") box:AddToggle("A", {}) t.settle(1) end
	make() t.click(box.Card:FindFirstChild("Fold", true)) t.settle(1)
	same(box.Collapsed, true, "folded")
	box:Destroy() make()
	same(box.Collapsed, true, "folded still")
end)
check("a label dragged to the edge comes along when the screen gets smaller", function(t)
	t.window() local C = t.C
	local label = t.Library:AddDraggableLabel("Hello").Label t.settle(1)
	local x, y = t.middle(label)
	C.move(x, y) C.step() C.down(x, y) C.step() C.move(1500, 800) C.step() C.up(1500, 800) t.settle(0.5)
	C.resize(700, 400) t.settle(1)
	local at = label.AbsolutePosition + label.AbsoluteSize
	same(at.X <= 700 and at.Y <= 400, true, `{at} is on the screen`)
end)
check("a draggable menu that is gone keeps no room for itself", function(t)
	t.window() local L = t.Library
	local first = L:AddDraggableMenu("One") t.settle(0.5)
	local at = first.Position
	first:Destroy() L:AddDraggableButton("Two"):Destroy()
	same(L:AddDraggableLabel("Three").Label.Position, at, "the next one's place")
	same(#L.DraggableElements, 1, "pieces") same(#keys(L.Scales):split(" "), 1, "scales")
end)
check("a script's own frame keeps following the colors until its tab opens", function(t)
	t.window() local L, frame = t.Library, t.env.Instance.new("Frame")
	L:AddToRegistry(frame, { BackgroundColor3 = "AccentColor" })
	local tab = t.Window:AddTab("Other")
	local pass = tab:AddLeftGroupbox("Far"):AddUIPassthrough("U", { Instance = frame })
	t.settle(1) L:SetTheme("Frost") t.settle(2) tab:Show() t.settle(1) L:SetTheme("Onyx") t.settle(2)
	same(frame.BackgroundColor3, L.Scheme.AccentColor, "color")
	frame:Destroy()
	local new = t.env.Instance.new("Frame") pass:SetInstance(new)
	same(new.Parent, pass.Holder, "another in place of one that is gone")
end)
check("a tooltip goes with what it is about", function(t)
	t.window() t.settle(1) local L, U2 = t.Library, t.env.UDim2
	local frame, before = t.env.Instance.new("Frame"), #L.Signals
	frame.Size, frame.Position, frame.Parent = U2.fromOffset(90, 30), U2.fromOffset(20, 20), L.Floats
	before = #L.Signals
	L:AddTooltip("What it is", nil, frame) t.settle(0.5)
	t.C.move(t.middle(frame)) t.settle(1)
	same(t.find("What it is") ~= nil, true, "shown")
	frame:Destroy() t.settle(1)
	same(t.find("What it is"), nil, "still there") same(#L.Signals, before, "signals")
end)
check("a settings card goes with its control, hidden or destroyed", function(t)
	local box = t.window()
	for i, control in { box:AddToggle("A", {}), box:AddDropdown("D", { Values = { "a" } }), box:AddButton("B") } do
		local settings = control:AddSettings() settings:AddToggle("In" .. i, {}) t.settle(1)
		local function shown() t.settle(1) return t.Window.Holder:FindFirstChild("SettingsCard", true) ~= nil end
		settings:Open() same(shown(), true, "open")
		control:SetVisible(false) same(shown(), false, "open for one that is hidden")
		settings:Open() same(shown(), false, "opened for one that is hidden")
		control:SetVisible(true) settings:Open() same(shown(), true, "open again")
		control:Destroy() settings:Open() same(shown(), false, "open for one that is gone")
	end
end)
check("a notification may say that the menu is unloaded, right before it is", function(t)
	local settings = t.window():AddToggle("A", {}):AddSettings() t.settle(1)
	local toast = t.Library:Notify("Bye")
	t.Library:Unload()
	toast:ChangeTitle("Gone") settings:Open() t.settle(2)
	same(#t.C.errors, 0, "errors")
end)
check("a loading screen that is closed at once leaves nothing built behind it", function(t)
	local L, before = t.Library, nil
	t.window() t.settle(1)
	for i = 1, 3 do
		local loading, bound = L:CreateLoading({ ShowSidebar = true }), 0
		loading.Sidebar:AddDropdown("D", { Values = { "a" } }) loading:Continue() t.settle(1)
		for _ in L.Registry do bound += 1 end
		before = before or bound
		same(bound, before, "instances that follow the look")
	end
end)

------------------------------------------------------------------------------------------------------- bug hunt: controls and cards
check("a slider reads 1e2 as a hundred, and takes nothing once it is locked", function(t)
	local s = t.window():AddSlider("S", { Max = 500, Default = 10, Suffix = " m" })
	t.settle(1)
	local function typed(text, before)
		t.click(named(s.Holder, "Type"))
		t.C.erase(10) t.C.enter(text)
		if before then before() end
		t.C.key("Return") t.settle(0.2)
		return s.Value
	end
	same(typed("1e2"), 100, "1e2") same(typed("1,2 m"), 1, "a decimal comma, as 1.2 would be") same(typed("12 m"), 12, "with other marks") same(typed("-"), 12, "a bare minus")
	same(typed("55", function() s:SetDisabled(true) end), 12, "locked while typing")
end)
check("a compact slider makes room for a longer suffix", function(t)
	local s = t.window():AddSlider("S", { Text = "Speed", Default = 10, Compact = true })
	t.settle(1)
	s:SetSuffix(" studs/second") t.settle(1)
	local tube, value = named(s.Holder, "Tube"), named(s.Holder, "Value")
	same(tube.AbsolutePosition.X + tube.AbsoluteSize.X <= value.AbsolutePosition.X, true, "the track ends before the number")
end)
check("a switch locked while it is slid stays as it is", function(t)
	local toggle = t.window():AddToggle("T", {})
	t.settle(1)
	local x, y = t.middle(named(toggle.Holder, "Switch"))
	t.C.move(x - 10, y) t.C.down(x - 10, y) t.C.step() t.C.move(x + 14, y) t.C.step()
	toggle:SetDisabled(true)
	t.C.up(x + 14, y) t.settle(1)
	same(toggle.Value, false, "value")
end)
check("a toggle locked as it is flipped looks locked", function(t)
	local box = t.window()
	for _, kind in { "Switch", "Checkbox" } do
		local toggle
		toggle = box:AddToggle(kind, { Checkbox = kind == "Checkbox", Callback = function() toggle:SetDisabled(true) end })
		local locked = box:AddToggle(kind .. "2", { Checkbox = kind == "Checkbox", Default = true, Disabled = true })
		t.settle(1)
		t.click(toggle.Holder) t.C.move(5, 5) t.settle(1)
		same(toggle.Value, true, "value")
		same(named(toggle.Holder, "Fill").BackgroundTransparency, named(locked.Holder, "Fill").BackgroundTransparency, kind .. ": how clear the light is")
		if kind == "Switch" then
			toggle:SetValue(false) t.settle(1)
			same(named(toggle.Holder, "Knob").BackgroundTransparency, 0.5, "how clear the knob is, off")
		end
	end
end)
check("the key of a locked toggle does nothing", function(t)
	local toggle = t.window():AddToggle("T", { Disabled = true }):AddKeyPicker("K", { Default = "F", SyncToggleState = true })
	t.settle(1)
	t.C.key("F") t.settle(0.2)
	same(toggle.Value, false, "value while locked")
	toggle:SetDisabled(false) t.C.key("F") t.settle(0.2)
	same(toggle.Value, true, "value after that")
end)
check("picking a key sets no other keybind off", function(t)
	local box, ran = t.window(), 0
	box:AddLabel("A"):AddKeyPicker("A", { Default = "G" })
	box:AddLabel("B"):AddKeyPicker("B", { Default = "F", Callback = function() ran += 1 end })
	t.settle(1)
	t.click(named(box.Card, "Keycap")) t.settle(0.5)
	t.C.key("F") t.settle(0.2)
	same(t.Library.Options.A.Value, "F", "the key picked") same(ran, 0, "the other one ran")
	t.C.key("F") t.settle(0.2)
	same(ran, 1, "and after that")
end)
check("a keybind switched to Hold lets go, and its mode is saved", function(t)
	local box, heard, changes = t.window(), {}, 0
	box:AddLabel("A"):AddKeyPicker("A", { Default = "G", Callback = function(on) table.insert(heard, tostring(on)) end })
	t.settle(1)
	local key = t.Library.Options.A
	t.Library._changed = function() changes += 1 end
	t.C.key("G") t.settle(0.2)
	t.click(named(box.Card, "Keycap")) t.settle(0.8)
	t.click(t.find("Hold")) t.settle(0.3)
	same(key.Mode, "Hold", "mode") same(key:GetState(), false, "state")
	same(table.concat(heard, " "), "true false", "what the callback heard") same(changes, 1, "changes to save")
	key:SetValue({ "G", "Toggle" })
	t.C.move(30, 30) t.C.down(400, 300) t.C.up(400, 300) t.settle(0.5)
	t.C.key("G") t.settle(0.2)
	key:SetValue({ "G", "Hold" })
	same(key:GetState(), false, "state after SetValue")
	key:SetValue(5)
	same(key.Value, "5", "a number") same(#t.C.errors, 0, "errors")
end)
check("a held key lets go when the player goes to another program", function(t)
	t.window():AddLabel("A"):AddKeyPicker("A", { Default = "G", Mode = "Hold" })
	t.settle(1)
	t.C.key("G", "down") t.settle(0.2)
	same(t.Library.Options.A:GetState(), true, "held")
	t.C.windowFocus(false) t.settle(0.2)
	same(t.Library.Options.A:GetState(), false, "after leaving")
end)
check("a dropdown's callback can open a dialog", function(t)
	local drop = t.window():AddDropdown("D", { Values = { "One", "Two" }, Callback = function() t.Window:AddDialog({ Title = "Sure?" }) end })
	t.settle(1)
	t.click(named(drop.Holder, "Field")) t.settle(0.6)
	t.click(t.find("Two")) t.settle(0.6)
	same(t.find("Sure?") ~= nil, true, "the dialog shows")
	same(named(t.Library.ScreenGui, "DropdownDrawer"), nil, "the list")
end)
check("a list closes when its dropdown is locked or hidden", function(t)
	local drop = t.window():AddDropdown("D", { Values = { "One", "Two" } })
	t.settle(1)
	for _, call in { "SetDisabled", "SetVisible" } do
		t.click(named(drop.Holder, "Field")) t.settle(0.6)
		same(t.find("Two") ~= nil, true, "open before " .. call)
		drop[call](drop, call == "SetDisabled") t.settle(0.6)
		same(t.find("Two"), nil, "open after " .. call)
		drop:SetDisabled(false) t.settle(1)
	end
end)
check("a player who left is no longer named", function(t)
	t.C.setPlayers(1) t.C.setPlayers(2)
	t.window():AddDropdown("D", { SpecialType = "Player" }):SetValue("Joined")
	t.settle(1)
	same(t.find("Joined") ~= nil, true, "named while there")
	t.C.setPlayers(1) t.settle(1)
	same(t.find("Joined"), nil, "named after leaving")
end, { signals = "immediate" })
check("a dropdown's Default past the end of the list picks nothing", function(t)
	local box = t.window()
	same(box:AddDropdown("A", { Values = { "a", "b" }, Default = 7 }).Value, nil, "past the end")
	same(box:AddDropdown("B", { Values = { 10, 20 }, Default = 20 }).Value, 20, "one of the values")
	same(box:AddDropdown("C", { Values = { "a", "b" }, Default = 2 }).Value, "b", "a place")
end)
check("a dependency box follows a pick that new values drop", function(t)
	local box = t.window()
	local drop, part = box:AddDropdown("D", { Values = { "One", "Two" }, Default = "Two" }), box:AddDependencyBox()
	part:SetupDependencies({ { drop, "Two" } })
	t.settle(1)
	same(part.Frame.Visible, true, "with the pick")
	drop:SetValues({ "One" })
	same(part.Frame.Visible, false, "without it")
end)
check("a length limit holds for Default and SetValue too", function(t)
	local input = t.window():AddInput("I", { Text = "Name", MaxLength = 4, Default = "abcdef" })
	same(input.Value, "abcd", "default")
	t.settle(1)
	input:SetValue("\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}") t.settle(0.2)
	same(utf8.len(input.Value), 4, "letters") same(t.find("4/4") ~= nil, true, "the count")
	input:SetValue(nil)
	same(input.Value, "", "nothing")
end)
check("a color panel opened twice still works", function(t)
	t.window():AddLabel("C"):AddColorPicker("C", {})
	t.settle(1)
	local picker = t.Library.Options.C
	picker:Open() t.settle(0.6) picker:Open() t.settle(0.8)
	picker:SetValueRGB(t.env.Color3.new(0, 0, 1)) t.settle(0.2)
	same(t.find("#0000FF") ~= nil, true, "the new color in the field")
end)
check("a button locked by its own click looks locked", function(t)
	local box, button = t.window(), nil
	button = box:AddButton({ Text = "Once", Func = function() button:SetDisabled(true) end })
	local locked = box:AddButton({ Text = "Locked", Disabled = true })
	t.settle(1)
	t.click(button.Holder) t.settle(1)
	same(button.Holder.BackgroundTransparency, locked.Holder.BackgroundTransparency, "how clear it is")
end)
check("a button goes back to its own color when the pointer leaves it held", function(t)
	local button = t.window():AddButton("Go", function() end)
	t.settle(1)
	local color, x, y = button.Holder.BackgroundColor3, t.middle(button.Holder)
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.3)
	t.C.move(x, y + 200) t.C.step() t.C.up(x, y + 200) t.settle(1)
	same(button.Holder.BackgroundColor3, color, "color")
end)
check("two cards with one name are folded each for itself", function(t)
	local function two() t.window() return t.Box, t.Tab:AddRightGroupbox("Card") end
	local left, right = two()
	t.settle(1)
	t.click(named(right.Card, "Fold")) t.settle(1.5)
	t.Library:Unload()
	t.Library = t.chunk(t.sources.library, "Library")()
	left, right = two()
	same(left.Collapsed, false, "the left one") same(right.Collapsed, true, "the right one")
end)
check("a click on a slider's track comes to rest", function(t)
	local slider = t.window():AddSlider("S", { Min = 0, Max = 100, Default = 10 })
	t.settle(6)
	t.click(named(t.Window.Main, "Tube")) t.C.move(5, 5) t.settle(6)
	same(slider.Value, 50, "value") same(#t.C.live().steppers, 0, "still running each frame")
end)
check("a list's arrow is whole again after the menu went away under it", function(t)
	local d = t.window():AddDropdown("D", { Values = { "A", "B" } })
	t.settle(1)
	t.click(named(d.Holder, "Field")) t.settle(0.5)
	t.Window._W:ClosePopup() t.C.step(1 / 60) t.Library:Toggle(false) t.click(named(d.Holder, "Field")) t.settle(1) t.Library:Toggle(true) t.settle(2)
	for _, image in d.Holder:GetDescendants() do if image.ClassName == "ImageLabel" and image.Size.X.Offset == 15 then same(image.Size.Y.Offset, 15, "its height") end end
end)
check("a field locked under the pointer looks locked", function(t)
	local d = t.window():AddDropdown("D", { Values = { "A" } })
	t.settle(1)
	local field = named(d.Holder, "Field")
	local x, y = t.middle(field)
	t.C.move(x, y) t.C.step() t.C.step()
	d:SetDisabled(true) t.settle(1)
	same(math.floor(field:FindFirstChildWhichIsA("UIStroke").Transparency * 100 + 0.5), 90, "its rim")
end)
check("a slider destroyed under the pointer leaves nothing running", function(t)
	local slider = t.window():AddSlider("S", {})
	t.settle(3)
	local x, y = t.middle(named(slider.Holder, "Tube"))
	t.C.move(x, y) t.settle(0.5)
	slider:Destroy() t.settle(3)
	same(table.concat(t.C.live().steppers, ", "), "", "still running")
end)

------------------------------------------------------------------------------------------------------- bug hunt: window, tabs, pill
check("a phone turned while the menu opens still gets the menu", function(t)
	pill(t)
	t.Library:Toggle(true)
	t.C.step() t.C.step()
	t.C.resize(393, 852) t.settle(1.5)
	same(t.Window.Holder.Visible, true, "the menu shows")
	same(t.Window.Bubble.Visible, false, "the pill shows")
end, Screens.side)
check("a window placed for a larger screen opens within reach", function(t)
	t.window({ Title = "Test", Center = false, Position = t.env.UDim2.fromOffset(2400, 1300) })
	t.settle(1)
	local x, y = t.middle(named(t.Window.Main, "BrandHeader"))
	local wide, tall = t.C.viewport()
	same(x - 100 < wide and y < tall, true, `the title is on the screen, at {x}, {y}`)
end)
check("the menu's size and place hold when they change while it is still moving", function(t)
	pill(t)
	t.Library:Toggle(true)
	while not t.Window.Holder.Visible do t.C.step() end
	t.Library:SetDPIScale(125) t.settle(1)
	same(t.Window._W.Scale.Scale, 1.25, "scale after it opened")
	t.Library:SetDPIScale(100)
	t.Library:OpenCustomize() t.settle(1) t.Library:CloseCustomize() t.C.step()
	t.C.resize(700, 420) t.settle(1)
	local W, place = t.Window._W, t.Window.Holder.Position
	same(W.Scale.Scale, W:FitScale(), "scale on the smaller screen")
	same(place, W.KeepInReach(place, W.Scale.Scale), "in reach there")
end)
check("a tip goes when the list of its field opens", function(t)
	t.window():AddDropdown("D", { Values = { "A", "B" }, Tooltip = "Pick one" })
	t.settle(1)
	local field = named(t.Window.Main, "Field")
	t.C.move(t.middle(field)) t.settle(1)
	same(t.find("Pick one") ~= nil, true, "the tip shows")
	t.click(field) t.settle(1)
	same(t.find("Pick one"), nil, "the tip")
	t.click(t.find("A")) t.settle(1)
	same(t.find("Pick one"), nil, "the tip after a pick")
end)
check("a phone turned while a finger has the menu lets go of it", function(t)
	t.window() t.settle(1)
	local W, x, y = t.Window._W, t.middle(named(t.Tab.Page, "Header"))
	t.C.move(x - 60, y) t.C.down(x - 60, y) t.C.move(x - 60, y + 30) t.C.step()
	t.C.resize(852, 393) t.C.step()
	local place = t.Window.Holder.Position
	t.C.move(x - 40, y + 60) t.C.step() t.C.up(x - 40, y + 60) t.settle(1)
	same(t.Window.Holder.Position, place, "place, sideways")
end, Screens.up)
check("the menu shoved away and called back at once is where it was", function(t)
	pill(t) t.Library:Toggle(true) t.settle(1)
	local W, home = t.Window._W, t.Window.Holder.Position
	local x, y = t.middle(named(t.Window.Main, "BrandHeader"))
	x -= 80
	t.C.move(x, y) t.C.down(x, y) t.C.move(1595, y) t.C.step() t.C.up(1595, y) t.C.step()
	same(t.Library.Toggled, false, "it goes")
	t.C.key("RightControl") t.settle(1)
	same(t.Window.Holder.Position, home, "place")
end)
check("the pill shows after the menu was closed again while it opened", function(t)
	local bubble = pill(t)
	for frames = 0, 12 do
		t.Library:Toggle(true)
		for _ = 1, frames do t.C.step() end
		t.Library:Toggle(false) t.settle(1.5)
		same(bubble.Visible and bubble:FindFirstChild("Body").BackgroundTransparency, 0, `the glass, closed after {frames} frames`)
	end
end)
for name, screen in { up = Screens.up, side = Screens.side, desk = { viewport = { 1366, 768 } } } do
	check("a menu scale of its own keeps all of the menu on the screen, " .. name, function(t)
		t.window() t.settle(1)
		local W, inset = t.Window._W, t.C.opt.inset
		for _, percent in { 200, 125, 50 } do
			t.Library:SetDPIScale(percent) t.settle(1)
			local _, high = t.C.viewport()
			local top = W.Holder.AbsolutePosition.Y + inset
			local bottom = top + W.Holder.AbsoluteSize.Y
			same(top >= 0 and bottom <= high, true, `at {percent}% from {top} to {bottom} of {high}`)
		end
	end, screen)
end
check("a tab added, or tabs put in order, while the player carries one", function(t)
	t.window()
	for _, name in { "Two", "Three", "Four" } do t.Window:AddTab(name) end
	t.settle(1)
	local function carried(act)
		local x, y = t.middle(t.Window.Tabs[1].Button)
		t.C.move(x, y) t.C.down(x, y) t.C.step() t.C.move(x, y + 60) t.C.step() t.C.move(x, y + 100) t.settle(0.3)
		act()
		t.C.up(x, y + 100) t.settle(1)
	end
	carried(function() t.Window:AddTab("Late") end)
	same(#t.Window.Tabs, 5, "tabs")
	carried(function() t.Window:SetTabOrder({ "Late", "Four" }) end)
	same(table.concat(t.Window:GetTabOrder(), " "):sub(1, 9), "Late Four", "order")
	for _, tab in t.Window.Tabs do same(tab.Entry.Position.Y.Offset, tab.SlotY, tab.Name .. " in its place") end
end)
check("the pill tucks away after the menu came and went under a held press", function(t)
	local shape = pill(t)
	local x, y = t.middle(shape)
	t.C.move(x, y) t.C.down(x, y) t.settle(0.8)
	t.C.key("RightControl") t.settle(0.8) t.C.key("RightControl") t.settle(1)
	t.C.up(x, y) t.C.move(5, 5) t.settle(7)
	same(shape.Visible and shape.AbsoluteSize.X < 30, true, "tucked away")
end)
check("an open list closes when the phone is turned", function(t)
	t.window():AddDropdown("D", { Values = { "Aa", "Bb" } })
	t.settle(1)
	t.click(named(t.Window.Main, "Field")) t.settle(1)
	same(t.find("Bb") ~= nil, true, "the list shows")
	t.C.resize(393, 852) t.settle(1)
	same(t.find("Bb"), nil, "the list")
	t.click(named(t.Window.Main, "Field")) t.settle(1)
	same(t.find("Bb") ~= nil, true, "it opens again")
end, Screens.side)
check("a menu made smaller on a small screen opens at that size again", function(t)
	t.window() t.settle(1)
	drag(t, named(t.Window.Main, "ResizeGrip"), -400, -400, 6)
	local holder = t.Window.Holder
	local size, place = holder.AbsoluteSize, holder.AbsolutePosition
	t.Library:Toggle(false) t.settle(1.5) t.Library:Toggle(true) t.settle(1)
	same(holder.AbsoluteSize, size, "size") same(holder.AbsolutePosition, place, "place")
	t.C.resize(1600, 900) t.settle(1)
	same(t.Window._W.Scale.Scale, 1, "scale on a large screen")
end, { viewport = { 640, 400 } })
check("a tip stays on the screen", function(t)
	t.window():AddToggle("T", { Tooltip = "What it does" })
	t.settle(1)
	local row, C = t.Library.Toggles.T.Holder, t.C
	drag(t, named(t.Window.Main, "BrandHeader"), 0, 430, 10, { wait = 0.2 })
	local _, high = C.viewport()
	local x, y = t.middle(row)
	drag(t, named(t.Window.Main, "BrandHeader"), 0, high - 24 - y, 10, { wait = 0.2 })
	x, y = t.middle(row)
	C.move(x, y) t.settle(1)
	local tip = t.find("What it does")
	same(tip ~= nil, true, "it shows")
	local bottom = tip.AbsolutePosition.Y + tip.AbsoluteSize.Y + C.opt.inset
	same(bottom <= high, true, `it ends at {bottom} of {high}`)
end)
check("tabs that share a name keep their order", function(t)
	t.window()
	for _, name in { "Misc", "Other", "Misc" } do t.Window:AddTab(name) end
	t.settle(1)
	local before = table.clone(t.Window.Tabs)
	t.Window:SetTabOrder(t.Window:GetTabOrder()) t.settle(1)
	for i, tab in before do same(t.Window.Tabs[i] == tab, true, `tab {i} where it was`) end
end)
check("the pill keeps clear of a notch that is told of after the phone was turned", function(t)
	local shape, C = pill(t), t.C
	C.resize(393, 852) t.settle(1)
	local thin = shape.AbsoluteSize.X
	C.opt.notch = { 0, 59, 0, 34 } t.Window.Holder.Size += t.env.UDim2.fromOffset(0, 1) t.settle(1)
	same(thin - shape.AbsoluteSize.X, 49, "how much less it covers without the notch beside it")
end, Screens.side)
check("a tab opened again right after the phone was turned shows its page", function(t)
	t.window()
	local other = t.Window:AddTab("Other")
	t.settle(1)
	other:Show() t.C.step() t.C.resize(852, 393) t.Tab:Show() t.settle(1)
	same(t.Tab.Page.Visible, true, "the open page") same(other.Page.Visible, false, "the other one")
end, Screens.up)
for shape, screen in { desk = {}, up = Screens.up } do
	check("a menu scale set as Customize closes leaves the window in its place, " .. shape, function(t)
		t.window() t.settle(2)
		local holder = t.Window._W.Holder
		local home = holder.Position
		t.Library:OpenCustomize() t.C.step() t.C.step()
		t.Library:CloseCustomize() t.Library:SetDPIScale(100) t.settle(2)
		same(holder.Position, home, "place")
	end, screen)
end
local function turn(t)
	local v = t.env.workspace.CurrentCamera.ViewportSize
	t.C.option("notch", v.X < v.Y and { 59, 0, 59, 21 } or { 0, 59, 0, 34 })
	t.C.resize(v.Y, v.X)
end
-- Three tabs with a card each, and one with sub-tabs in it.
local function tabs(t, info)
	t.window(info) t.Two, t.Three = t.Window:AddTab("Two"), t.Window:AddTab("Three")
	for _, tab in { t.Two, t.Three } do tab:AddLeftGroupbox("C" .. tab.Name):AddLabel("in " .. tab.Name) end
	t.settle(1)
end
local function subs(t)
	local v = t.Window:AddTab({ Name = "Vis", SubTabs = true, Description = "whole" })
	local a, b = v:AddSubTab({ Name = "Aa", Description = "da" }), v:AddSubTab({ Name = "Bb", Description = "db" })
	local c = v:AddSubTab("Cc")
	for _, s in { a, b, c } do for i = 1, 3 do local g = s:AddLeftGroupbox("G" .. i) for j = 1, 9 do g:AddLabel(s.Name .. i .. j) end end end
	return v, a, b, c
end
local function clean(t)
	same(#t.C.errors, 0, "errors " .. tostring(t.C.errors[1] and t.C.errors[1].error)) same(#t.C.logs, 0, "warnings " .. tostring(t.C.logs[1]))
end
check("a tab hidden under the finger isn't picked up", function(t)
	tabs(t)
	local x, y = t.middle(t.Two.Button)
	t.C.move(x, y) t.C.down(x, y) t.C.step()
	t.Two:SetVisible(false) t.C.step()
	t.C.move(x, y + 30) t.C.step() t.C.move(x, y + 50) t.settle(0.4) t.C.up(x, y+50) t.settle(1)
	same(#t.Window.Tabs, 2, "tabs") same(#t.Window:GetTabOrder(), 3, "order") clean(t)
end)
check("a tab removed under the finger isn't picked up", function(t)
	tabs(t)
	local x, y = t.middle(t.Two.Button)
	t.C.move(x, y) t.C.down(x, y) t.C.step()
	t.Two:Destroy() t.C.step()
	t.C.move(x, y + 30) t.C.step() t.C.move(x, y + 50) t.settle(0.4) t.C.up(x, y+50) t.settle(1)
	same(#t.Window.Tabs, 2, "tabs") same(#t.Window:GetTabOrder(), 2, "order") clean(t)
end)
check("a tab removed while a finger waits to pick it up is gone", function(t)
	tabs(t)
	local x, y = t.middle(t.Two.Button)
	t.C.down(x, y) t.C.step()
	t.Two:Destroy() t.settle(1)
	t.C.up(x, y) t.settle(1)
	same(#t.Window.Tabs, 2, "tabs") same(#t.Window:GetTabOrder(), 2, "order") clean(t)
end, Screens.up)
check("the pill's open list loses a tab that is removed", function(t)
	tabs(t)
	t.Library:Toggle(false) t.settle(1.5)
	t.Window.Bubble = nil
	local shape = t.Window._W and t.Window.Bubble
	local x, y = t.middle(shape)
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8) t.C.up(x, y) t.settle(0.5)
	local row = named(shape, "Tab_Two")
	same(row ~= nil, true, "row")
	t.Two:Destroy() t.settle(0.2)
	row = named(shape, "Tab_Two")
	if row then t.click(row) end t.settle(1.5)
	same(t.Window.ActiveTab ~= t.Two, true, "open tab is not the destroyed one") clean(t)
end)
check("the pill's open list closes up when a tab is hidden", function(t)
	tabs(t)
	t.Library:Toggle(false) t.settle(1.5)
	local shape = t.Window.Bubble
	local x, y = t.middle(shape)
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8)
	t.Two:SetVisible(false) t.settle(0.2)
	local row = named(shape, "Tab_Three")
	local a, b = t.middle(row) t.C.move(a, b) t.C.step() t.C.move(a, b) t.C.step() t.C.up(a, b) t.settle(1.5)
	same(t.Window.ActiveTab.Name, "Three", "open tab") clean(t)
end)
check("picking the open tab from the pill leaves its cards listed", function(t)
	tabs(t)
	t.Two:Show() t.settle(1) same(t.Two.Open, true, "before")
	t.Library:Toggle(false) t.settle(1.5)
	local shape = t.Window.Bubble
	local x, y = t.middle(shape)
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.settle(0.8) t.C.up(x, y) t.settle(0.5)
	t.click(named(shape, "Tab_Two")) t.settle(1.5)
	same(t.Window.ActiveTab.Name, "Two", "open tab") same(t.Two.Open, true, "cards listed") clean(t)
end)
check("a removed tab can be asked to show", function(t) tabs(t) t.Two:Destroy() t.settle(1) t.Two:Show() t.settle(1) same(t.Window.ActiveTab, t.Tab, "x") clean(t) end)
check("a question that comes back has the words and answers it was given since", function(t)
	tabs(t)
	local ran
	local d = t.Window:AddDialog("q", { Title = "Old", Description = "od", OutsideClickDismiss = false })
	d:AddFooterButton("yes", { Title = "Yes", Callback = function() ran = true end })
	d:SetTitle("New") d:SetDescription("nd")
	t.settle(1)
	t.Library:Toggle(false) t.settle(1.5) t.Library:Toggle(true) t.settle(1.5)
	same(t.find("Yes") ~= nil, true, "its answer") same(t.find("New") ~= nil, true, "its title") same(t.find("nd") ~= nil, true, "desc")
	t.click(t.find("Yes")) t.settle(1) same(ran, true, "ran") same(t.find("Yes"), nil, "gone") clean(t)
end)
check("a key that isn't allowed can't be picked by itself either", function(t)
	local box = t.window() box:AddLabel("K"):AddKeyPicker("K", { Text = "K", Default = "F", Blacklisted = { "LeftShift" } })
	t.settle(1)
	local k = t.Library.Options.K
	t.click(k.Holder) t.settle(0.5)
	t.C.key("LeftShift") t.settle(0.3)
	same(k.Value, "F", "value")
end)
check("a question asked again under its name replaces the first", function(t)
	tabs(t)
	for i = 1, 3 do t.Window:AddDialog("q", { Title = "Q" .. i, OutsideClickDismiss = false, FooterButtons = { a = { Title = "Y" .. i } } }) t.settle(0.4) end
	t.Library:Toggle(false) t.settle(1.5)
	t.Window:AddDialog("q", { Title = "Q4", OutsideClickDismiss = false, FooterButtons = { a = { Title = "Y4" } } }) t.settle(1.5)
	t.click(t.find("Y4")) t.settle(1)
	for i = 1, 4 do same(t.find("Y" .. i), nil, "Y" .. i) end
	same(t.Library.Dialogues.q, nil, "Dialogues")
	t.Library:Toggle(false) t.settle(1.5) t.Library:Toggle(true) t.settle(1.5) for i = 1, 4 do same(t.find("Y" .. i), nil, "again Y" .. i) end clean(t)
end)
check("a question can be changed while the menu is away", function(t)
	tabs(t)
	local d = t.Window:AddDialog("q", { Title = "Q", OutsideClickDismiss = false, FooterButtons = { a = { Title = "Y1" }, b = { Title = "Y2" }, c = { Title = "Y3", WaitTime = 1 } } })
	t.settle(0.5) t.Library:Toggle(false) t.settle(1.5)
	d:SetTitle("New") d:SetDescription("desc") d:AddFooterButton("n", { Title = "Y9", Order = -1 }) d:RemoveFooterButton("a") d:SetButtonDisabled("b", true) d:SetButtonOrder("c", -5) t.settle(0.5)
	t.Library:Toggle(true) t.settle(1.5)
	same(t.find("New") ~= nil and t.find("desc") ~= nil and t.find("Y9") ~= nil and t.find("Y1") == nil, true, "words")
	same(t.find("Y3").AbsolutePosition.X < t.find("Y9").AbsolutePosition.X, true, "order")
	t.click(t.find("Y2")) t.settle(1) same(t.find("Y2") ~= nil, true, "disabled") t.click(t.find("Y3")) t.settle(1) same(t.find("Y2"), nil, "answered") clean(t)
end)
check("a modifier let go in another program isn't part of the new key", function(t)
	t.window():AddLabel("K"):AddKeyPicker("K", { Text = "K", Default = "F" })
	t.settle(1) local k = t.Library.Options.K
	t.click(k.Holder) t.settle(0.5) t.C.key("LeftAlt", "down") t.C.step() t.C.windowFocus(false) t.C.step() t.C.windowFocus(true)
	t.C.key("G") t.settle(0.3) same(k.DisplayValue, "G", "bound") clean(t)
end)
check("a sub-tab shown from another tab starts at the top, with its own description", function(t)
	tabs(t) local v, a, b, c = subs(t) t.settle(1)
	v:Show() t.settle(1) same(t.find("da") ~= nil, true, "da")
	v.Scroller.CanvasPosition = t.env.Vector2.new(0, 300) t.settle(0.5)
	t.Tab:Show() t.settle(1)
	b:Show() t.settle(1)
	same(t.find("db") ~= nil, true, "db") same(v.Scroller.CanvasPosition.Y, 0, "scroll") clean(t)
end)
check("a sub-tab picked before its tab opens shows its description", function(t)
	tabs(t) local v = t.Window:AddTab({ Name = "V", SubTabs = true }) local a, b = v:AddSubTab("A1"), v:AddSubTab({ Name = "B1", Description = "db" })
	b:Show() t.settle(1) same(t.find("db") ~= nil, true, "db") clean(t)
end)
check("HideTabInfo goes back to the open sub-tab's description", function(t)
	tabs(t) local v, a, b, c = subs(t) v:Show() t.settle(1) t.Window:ShowTabInfo("X", "y") t.settle(0.2) t.Window:HideTabInfo() t.settle(0.2) same(t.find("da") ~= nil, true, "da") clean(t)
end)
check("a tab whose sub-tabs are all hidden opens, and shows the first that comes back", function(t)
	tabs(t) local v, a, b, c = subs(t) for _, s in { a, b, c } do s:SetVisible(false) end v:Show() t.settle(1) a:SetVisible(true) t.settle(0.5) same(t.find("Aa11") ~= nil, true, "a") clean(t)
end)
check("a tab with sub-tabs builds nothing as it is removed", function(t) tabs(t) local v, a, b, c = subs(t) v:Show() t.settle(1) v:Destroy() t.settle(1) same(rawget(b, "Columns"), nil, "b was built") clean(t) end)
check("the plate of the open tab comes with a tab made visible", function(t)
	tabs(t) t.Two:SetVisible(false) t.settle(0.5) t.Two:Show() t.settle(1)
	local ind = named(t.Window.Main, "Indicator") same(ind.Visible, false, "hidden")
	t.Two:SetVisible(true) t.settle(1) same(ind.Visible, true, "lens") clean(t)
end)
check("a turned phone lights no tab when the open one is hidden", function(t)
	tabs(t) t.Two:SetVisible(false) t.settle(0.5) t.Two:Show() t.settle(1) turn(t) t.settle(1)
	same(named(t.Window.Main, "Indicator").Visible, false, "lens") clean(t)
end, Screens.up)
check("of two tabs with one name the other is still found", function(t) tabs(t) local x = t.Window:AddTab("Two") t.Two:Destroy() same(t.Library.Tabs.Two, x, "Tabs") clean(t) end)
check("a new title shows its letter in the slim sidebar", function(t) tabs(t, { Title = "Hub", Compact = true }) t.Window:SetTitle("Zed") t.settle(0.3) same(t.find("Z") ~= nil, true, "letter") clean(t) end)
check("a list closed under a dragging finger picks no more", function(t)
	t.window():AddDropdown("D", { Multi = true, DragSelect = true, Values = { "a1", "a2", "a3", "a4", "a5" } }) t.settle(1)
	t.click(named(t.Window.Main, "Field")) t.settle(1)
	local x, y = t.middle(t.find("a1")) t.C.move(x, y) t.C.down(x, y) t.C.step() t.C.move(x, y + 5) t.C.step()
	t.C.key("RightControl") t.settle(1) t.C.move(x, y + 300) t.C.step() t.C.up(x, y + 300) t.settle(0.5)
	same(keys(t.Library.Options.D.Value), "a1", "picks") clean(t)
end)
check("a sub-tab can be shown right after it was made", function(t)
	t.Window = t.Library:CreateWindow({ Title = "x" }) local v, a, b, c = subs(t) b:Show() t.settle(1) same(t.find("Bb11") ~= nil, true, "b") same(t.find("Aa11"), nil, "a") same(t.find("db") ~= nil, true, "db") clean(t)
end)
for _, shape in { "up", "side" } do
	check("a question that has to be answered is in the middle of a phone turned from " .. shape, function(t)
		tabs(t) local ran
		t.Window:AddDialog("q", { Title = "Old", Description = "Some words", OutsideClickDismiss = false, FooterButtons = { a = { Title = "Yes", Callback = function() ran = true end } } })
		t.settle(1) turn(t) t.settle(1.5)
		local x, y = t.middle(t.find("Yes")) local w, h = t.C.viewport() local middle = t.middle(t.Window.Holder)
		same(y > 0 and y < h and math.abs(x - middle) < 2, true, `it is at {x}, {y} of {w}, {h}`)
		t.click(t.find("Yes")) t.settle(1) same(ran, true, "answered") clean(t)
	end, Screens[shape])
end
check("two questions that have to be answered are both asked", function(t)
	tabs(t)
	for _, name in { "a", "b" } do t.Window:AddDialog(name, { Title = "Q" .. name, OutsideClickDismiss = false, FooterButtons = { [name] = { Title = "Y" .. name } } }) t.settle(1) end
	t.click(t.find("Yb")) t.settle(1) same(t.find("Ya") ~= nil, true, "the first after the second")
	t.click(t.find("Ya")) t.settle(1) same(t.find("Qa"), nil, "both answered") clean(t)
end)
check("a window can name its font", function(t)
	t.window({ Font = "Nunito" }) t.settle(1) same(t.Library.FontFamily, "Nunito", "font") clean(t)
end)

------------------------------------------------------------------------------------------------------- bug hunt: looks, fonts, scale, long sessions
local function editor(t, page, part) t.Library:OpenCustomize(page, part) t.settle(1) return t.Library.ScreenGui.Customize end
local function savedLook(t) t.settle(1) return t.env.isfile("FishyUI/looks.json") and t.env.readfile("FishyUI/looks.json"):match('"current":"(.-)"') or "" end
local function seen(root, name) -- the one of that name that is on show
	for _, d in root:GetDescendants() do
		local q = d.Name == name and d
		while q and q ~= root and q.Visible ~= false do q = q.Parent end
		if q == root then return d end
	end
	return nil
end
check("the look editor keeps nothing of the pages it has shown", function(t)
	t.window():AddToggle("T", {}) t.settle(1)
	local had = #t.Window._W.Found
	for _ = 1, 3 do for _, page in { "Glass", "Shape", "Fonts" } do editor(t, page) end end
	t.Library:CloseCustomize() t.settle(1)
	same(#t.Window._W.Found, had, "controls the search looks through")
end)
check("the window is back in its place however fast the look editor opens and closes", function(t)
	t.window() t.settle(1)
	local home = tostring(t.Window.Holder.Position)
	for i = 1, 9 do
		if i % 2 == 1 then t.Library:OpenCustomize() else t.Library:CloseCustomize() end
		t.settle(0.15)
	end
	t.Library:CloseCustomize() t.settle(1)
	same(tostring(t.Window.Holder.Position), home, "position")
end)
check("a phone can be turned while the look editor comes or goes", function(t)
	t.window() t.settle(1)
	local holder = t.Window.Holder
	local function place() local p, s = holder.AbsolutePosition, holder.AbsoluteSize return string.format("%.0f %.0f %.0f %.0f", p.X, p.Y, s.X, s.Y) end
	turn(t) t.settle(1)
	local alone = place()
	editor(t, "Glass")
	local beside = place()
	t.Library:CloseCustomize() t.settle(1) turn(t) t.settle(1)
	t.Library:OpenCustomize("Glass") t.settle(0.1) turn(t) t.settle(1)
	same(place(), beside, "turned while it opened")
	turn(t) t.settle(1)
	t.Library:CloseCustomize() t.settle(0.1) turn(t) t.settle(1)
	same(place(), alone, "turned while it closed")
end, Screens.up)
check("the look editor fits on the screen at any interface scale", function(t)
	t.window() t.settle(1)
	for _, percent in { 50, 75, 100, 125, 150, 200 } do
		t.Library:SetDPIScale(percent)
		local pane, holder = editor(t, "Glass"), t.Window.Holder
		local p, s, top = pane.AbsolutePosition, pane.AbsoluteSize, t.C.opt.inset
		same(p.X >= 0 and p.Y + top >= 0 and p.X + s.X <= 1366 and p.Y + top + s.Y <= 768, true, `on the screen at {percent}%`)
		same(holder.AbsoluteSize.X <= 760 * math.max(1, percent / 100), true, `the window isn't blown up at {percent}%`)
		t.Library:CloseCustomize() t.settle(1)
	end
end, { viewport = { 1366, 768 } })
check("a look at the hex field changes nothing", function(t)
	t.window() t.settle(1)
	local pane = editor(t, "Paint", "Cards")
	t.click(seen(pane, "Hex")) t.click(seen(pane, "Mark"))
	same(savedLook(t), "", "look")
	t.click(seen(pane, "Hex")) t.C.erase(9) t.C.enter("#f0f") t.C.key("Return")
	same(savedLook(t), "FISHY1.bDusk.p3_90_FF00FF00", "look with a color typed in")
end)
check("Undo after Add gives a part its own color back", function(t)
	t.window() t.settle(1)
	local pane = editor(t, "Paint", "Cards")
	t.click(t.find("Add", pane))
	same(savedLook(t):find("p3_90", 1, true) ~= nil, true, "painted")
	t.click(t.find("Undo", pane))
	same(savedLook(t), "FISHY1.bDusk", "look")
end)
check("an edit right after another look is what shows", function(t)
	t.window() t.settle(1)
	local pane = editor(t, "Paint", "Window")
	t.click(t.find("Surprise me", pane)) t.settle(0.03)
	t.click(seen(pane, "Hex")) t.C.erase(9) t.C.enter("102030") t.C.key("Return") t.settle(1)
	same(t.Library.Themes["My look"].PaneTop:ToHex(), "102030", "top of the window")
end)
check("a script may set a theme while a color is being dragged", function(t)
	t.window() t.settle(1)
	local e, stops = t.env, {}
	for i = 0, 4 do stops[i + 1] = e.ColorSequenceKeypoint.new(i / 4, e.Color3.fromHSV(i / 5, 1, 1)) end
	t.Library:SetAccentGradient(e.ColorSequence.new(stops))
	local ramp = seen(editor(t, "Paint", "Accent"), "Ramp")
	local p, s = ramp.AbsolutePosition, ramp.AbsoluteSize
	local x, y = p.X + s.X * 0.75, p.Y + s.Y / 2 + t.C.opt.inset
	t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step() t.C.move(x + 10, y) t.C.step()
	t.Library:SetTheme("Onyx")
	t.C.move(x + 20, y) t.C.step() t.C.up(x + 20, y) t.settle(1)
	same(#t.C.errors, 0, "errors")
end)
check("a press on the look editor while it slides away does no harm", function(t)
	t.window() t.settle(1)
	local pane = editor(t, "Paint", "Accent")
	local x, y = t.middle(seen(pane, "Done"))
	for _ = 1, 2 do t.C.move(x, y) t.C.down(x, y) t.C.up(x, y) end -- in one slow frame
	x, y = t.middle(seen(pane, "Ramp"))
	t.C.move(x, y) t.C.down(x, y) t.C.up(x, y) t.settle(1)
	same(#t.C.errors, 0, "errors")
end)
for who, mine in { ["a player's own look"] = true, ["no look of the player's"] = false } do
	check("a theme set before the window keeps what was saved, with " .. who, function(t)
		t.Library:SetSoundVolume(0.3)
		t.Library:SetTheme("Onyx")
		t.window() t.settle(1)
		same(t.Library.ThemeOrder[2], "Blue", "a saved look")
		same(t.Library.Scheme.BackgroundColor:ToHex() == "131211", not mine, "the script's theme shows")
		same(t.Library.FontFamily, "Roboto", "font")
		same(table.concat(t.Library.Window:GetTabOrder(), " "), "Main", "tabs")
		same(t.env.readfile("FishyUI/setup.json"):find('"Left:0.4"', 1, true) ~= nil, true, "where the pill was")
		same(t.Library.SoundVolume, 0.3, "volume")
	end, { files = {
		["FishyUI/looks.json"] = '{"version":2,"current":"FISHY1.bDusk.p1_90_2244AA00","mine":' .. tostring(mine) .. ',"saved":[{"name":"Blue","code":"FISHY1.bDusk.p1_90_2244AA00"}]}',
		["FishyUI/setup.json"] = '{"FontFamily":"Roboto","Pill":"Left:0.4"}',
	} })
end
check("the look in use has its colors when it was deleted too", function(t)
	t.window() t.settle(1)
	t.Library:SetTheme("Blue") t.settle(1)
	local pane = editor(t, "Looks")
	t.click(t.find("Delete", pane)) t.settle(0.5)
	same(#t.Library.ThemeOrder, 1, "looks") same(t.Library.Themes[t.Library.Theme] ~= nil, true, "colors")
end, { files = { ["FishyUI/looks.json"] = '{"version":2,"current":"FISHY1.bDusk","mine":false,"saved":[{"name":"Blue","code":"FISHY1.bDusk.p1_90_2244AA00"}]}' } })
for name, viewport in { ["393 wide"] = { 393, 852 }, ["360 wide"] = { 360, 640 }, ["667 wide"] = { 667, 375 } } do
	check("no word lies over another on the Paint and Fonts pages, on a phone " .. name, function(t)
		t.window() t.settle(1)
		local e, stops = t.env, {}
		for i = 0, 3 do stops[i + 1] = e.ColorSequenceKeypoint.new(i / 3, e.Color3.fromHSV(i / 5, 1, 1)) end
		t.Library:SetAccentGradient(e.ColorSequence.new(stops))
		for page, words in { Paint = { "Add", "Flip", "Remove", "Reset", "Right" }, Fonts = { "Text color", "All", "Titles", "Text", "Small" } } do
			local pane, last, before = editor(t, page, "Accent"), -math.huge, ""
			local spots = {}
			for _, word in words do
				local u = t.find(word, seen(pane, "Page"))
				if u then
					local x, room, wide, side = u.AbsolutePosition.X, u.AbsoluteSize.X, u.TextBounds.X, u.TextXAlignment.Name
					x += if side == "Right" then room - wide elseif side == "Center" then (room - wide) / 2 else 0
					table.insert(spots, { word, x, x + wide })
				end
			end
			same(#spots >= 4, true, "words found")
			for _, spot in spots do
				same(spot[2] > last + 3, true, `{spot[1]} starts after {before}`)
				before, last = spot[1], spot[3]
			end
		end
	end, { viewport = viewport, touch = true, inset = 58 })
end
check("an accent set right after a theme stays", function(t)
	t.window() t.settle(1)
	t.Library:SetTheme("Onyx")
	t.Library:SetAccentGradient(t.env.ColorSequence.new(t.env.Color3.new(1, 0, 0), t.env.Color3.new(0, 1, 0))) t.settle(1)
	same(t.Library:GetScheme().Accent:ToHex(), "00ff00", "accent")
	same(t.Library.Scheme.AccentColor:ToHex(), "ff0000", "Scheme.AccentColor")
end)

return function(sources, only, part, parts) -- `part` of `parts`: every so many checks, for running them side by side
	local out = {}
	for i, c in checks do
		if (not only or c.name:find(only, 1, true)) and (not part or i % parts == part - 1) then
			math.randomseed(7)
			local ok, err = pcall(function() c.run(start(sources, c.options)) end)
			table.insert(out, { name = c.name, error = not ok and tostring(err) or nil })
		end
	end
	return out
end
