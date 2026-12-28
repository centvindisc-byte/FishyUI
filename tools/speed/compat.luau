--!nocheck
-- Does a script written for an older version still run on this one? `was` and `now` are the files of both. Three things
-- are looked at: what a script can call or read, the older version's own demo on this library, and an addon next to
-- the other version's library, with configs passed between them. Says what broke, one line each.
local Roblox = require("./roblox")

return function(was, now)
	local broken = {}
	local function say(line) table.insert(broken, line) end
	local function client(files)
		local C = Roblox.new({ images = "ok", files = files })
		C.out = function() end
		return C, function(source, name) return assert(C.env.loadstring(source, "=" .. name))() end, function(seconds) for _ = 1, seconds * 30 do C.step(1 / 30) end end
	end
	local function errors(C, where)
		for _, e in C.errors do say(`{where}: {e.error}`) end
		for _, l in C.logs do if l.level ~= "print" then say(`{where}: {l.text or l.msg or "warning"}`) end end
	end

	-- What there is to call and to read: a function has to stay one, and a plain value has to keep its type.
	local function surface(version)
		local C, run, settle = client()
		local L = run(version.library, "Library")
		local W = L:CreateWindow({ Title = "T", Footer = "f" })
		local tab = W:AddTab("Main", "house", "d")
		local box, tabbox = tab:AddLeftGroupbox("G"), tab:AddRightTabbox()
		local of = { Library = L, Window = W, Tab = tab, Groupbox = box, Tabbox = tabbox, ["Tabbox tab"] = tabbox:AddTab("a"), ["Dependency box"] = box:AddDependencyBox() }
		of.Toggle, of.Checkbox = box:AddToggle("a", {}), box:AddCheckbox("b", {})
		of.Slider, of.Input = box:AddSlider("s", {}), box:AddInput("i", {})
		of.Dropdown, of["Dropdown of several"] = box:AddDropdown("d", { Values = { "x" }, Default = 1 }), box:AddDropdown("m", { Values = { "x" }, Multi = true })
		of.Button, of.Label = box:AddButton({ Text = "a" }), box:AddLabel("a")
		of.Toggle:AddKeyPicker("k", { Default = "F" }) of.Label:AddColorPicker("c", {})
		of["Key picker"], of["Color picker"], of.Palette, of.Notification = L.Options.k, L.Options.c, box:AddPalette("p", {}), L:Notify("a")
		of.Stats = box.AddStats and box:AddStats({})
		settle(1)
		for name, source in { ThemeManager = version.theme, SaveManager = version.save } do of[name] = run(source, name) end
		return of, C.env.typeof
	end
	local old, typeof = surface(was)
	local new, typeofNew = surface(now)
	local function names(object)
		local found, at = {}, object
		while type(at) == "table" do
			for key in at do if type(key) == "string" and key:match("^%u") then found[key] = true end end
			local meta = getmetatable(at)
			at = type(meta) == "table" and meta.__index
		end
		return found
	end
	for name, object in old do
		if type(object) ~= "table" then continue end
		for key in names(object) do
			local kind, have = typeof(object[key]), typeofNew(new[name][key])
			if kind == have or key == "Cursor" then continue end -- Obsidian's object; cursors were gone before it
			-- A tab's tables, pictures and numbers are how it is drawn.
			if kind == "function" or name ~= "Tab" and (kind == "string" or kind == "number" or kind == "boolean") then say(`{name}.{key} was a {kind}, now {have}`) end
		end
	end

	do -- the older demo, as it was
		local C, run, settle = client()
		C.env.getgenv().Library = run(now.library, "Library")
		run(was.demo, "Demo")
		settle(3)
		errors(C, "the older demo")
	end

	-- What a script calls comes back after its callbacks, however long they wait, and they run in the same order.
	local function order(version)
		local C, run, settle = client()
		local E, L, log = C.env, run(version.library, "Library"), {}
		local function note(what) table.insert(log, `{math.floor(C.time * 10 + 0.5)} {what}`) end
		local function slow(what) return function(value) note(`{what} {if type(value) == "table" then "a list" else tostring(value)}`) E.task.wait(0.5) note(`{what} done`) end end
		local box = L:CreateWindow({ Title = "T" }):AddTab("Main"):AddLeftGroupbox("G")
		local function info(what, more) more.Callback, more.Changed = slow(what), slow(`{what} changed`) return more end
		local list = {
			{ box:AddToggle("a", info("toggle", {})), true }, { box:AddCheckbox("b", info("checkbox", {})), true },
			{ box:AddSlider("s", info("slider", {})), 5 }, { box:AddInput("i", info("input", {})), "x" },
			{ box:AddDropdown("d", info("dropdown", { Values = { "x", "y" } })), "y" }, { box:AddDropdown("m", info("list", { Values = { "x", "y" }, Multi = true })), { y = true } },
		}
		box:AddLabel("c"):AddColorPicker("c", info("color", {})) box:AddLabel("k"):AddKeyPicker("k", { ChangedCallback = slow("key") })
		L.Options.k:OnChanged(slow("key changed")) L.Options.k:OnClick(slow("key clicked")) L.Options.k.Callback = slow("key pressed")
		for i = 1, 6 do list[i][1]:OnChanged(slow("changed " .. i)) end
		L.Options.c:OnChanged(slow("color changed"))
		box:AddToggle("t", { Text = "Fly", Callback = slow("fly") }):AddKeyPicker("tk", { Default = "J", SyncToggleState = true, Callback = slow("fly key") })
		settle(1)
		local script = coroutine.create(setfenv(function()
			for i, pair in list do pair[1]:SetValue(pair[2]) note(`{i} came back`) end
			L.Options.c:SetValueRGB(E.Color3.fromRGB(1, 2, 3)) note("color came back")
			L.Options.k:SetValue({ "G", "Toggle" }) note("key came back")
			L.Options.s:SetMax(3) note("a slider's end came back")
			L:SafeCallback(slow("own"), 1) note("own came back")
			L.Toggles.a.Callback = function() error("on purpose") end
			L.Toggles.a:SetValue(false) note("an error came back")
		end, E))
		assert(coroutine.resume(script))
		settle(14)
		note(coroutine.status(script))
		C.key("G") settle(2) C.key("J") settle(3)
		return log
	end
	local before, after = order(was), order(now)
	for i = 1, math.max(#before, #after) do
		if before[i] ~= after[i] then say(`callbacks, step {i}: was "{before[i]}", now "{after[i]}"`) break end
	end
	if #before < 40 then say(`callbacks: only {#before} steps`) end

	-- Every pairing of library and addon writes a config that every other one reads.
	local function start(library, addon, files)
		local C, run, settle = client(files)
		local t = { C = C, L = run(library.library, "Library"), settle = settle }
		local W = t.L:CreateWindow({ Title = "Hub" })
		local box, settings = W:AddTab("Main"):AddLeftGroupbox("Card"), W:AddTab("Settings")
		box:AddToggle("a", {}) box:AddSlider("s", { Max = 10, Rounding = 2 }) box:AddInput("i", {})
		box:AddDropdown("d", { Values = { "x", "y" } }) box:AddDropdown("m", { Values = { "x", "y", "z" }, Multi = true }) box:AddDropdown("n", { Values = { 4, 5 } })
		box:AddLabel("c"):AddColorPicker("c", { Transparency = 0 }) box:AddLabel("k"):AddKeyPicker("k", {})
		local theme, save = run(addon.theme, "ThemeManager"), run(addon.save, "SaveManager")
		theme:SetLibrary(t.L) theme:SetFolder("Hub") save:SetLibrary(t.L) save:IgnoreThemeSettings() save:SetFolder("Hub")
		save:BuildConfigSection(settings) theme:ApplyToTab(settings) save:LoadAutoloadConfig()
		settle(0.5)
		t.save, t.settings = save, settings
		return t
	end
	local function values(t)
		local o, picked = t.L.Options, {}
		for value in o.m.Value do table.insert(picked, value) end
		table.sort(picked)
		local all = { t.L.Toggles.a.Value, o.s.Value, o.i.Value, o.d.Value, table.concat(picked, "+"), o.n.Value, o.c.Value, o.c.Transparency, o.k.Value, o.k.Mode }
		for i, value in all do all[i] = tostring(value) end
		return table.concat(all, " ")
	end
	local sets = { { "both older", was, was }, { "older library, new addons", was, now }, { "new library, older addons", now, was }, { "both new", now, now } }
	for _, writer in sets do
		local t = start(writer[2], writer[3])
		local o = t.L.Options
		t.L.Toggles.a:SetValue(true) o.s:SetValue(3.25) o.i:SetValue('h "y') o.d:SetValue("y") o.m:SetValue({ "x", "z" }) o.n:SetValue(5)
		o.c:SetValueRGB(t.C.env.Color3.fromRGB(1, 2, 3), 0.5) o.k:SetValue({ "G", "Hold" })
		local wrote = values(t)
		if t.save:Save("one") ~= true then say(`{writer[1]}: could not save`) end
		t.save:SetAutoloadConfig("one")
		t.settle(0.2)
		errors(t.C, writer[1])
		for _, reader in sets do
			local u = start(reader[2], reader[3], table.clone(t.C.files))
			if values(u) ~= wrote then say(`{writer[1]} wrote {wrote}, {reader[1]} read {values(u)}`) end
			errors(u.C, `{reader[1]}, reading what {writer[1]} wrote`)
		end
	end
	return broken
end
