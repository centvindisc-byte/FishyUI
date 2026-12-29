--!nocheck
-- One build, one run, one set of numbers. run.sh writes the small file that calls this; every number is a count
-- of what the library asks the engine to do, so the same build always gives the same numbers on any machine.
local Roblox = require("./roblox")
local Hub = require("./hub")
local Screens = require("./screens")

return function(sources, part, screen)
	math.randomseed(7)
	local out = {} -- { key, value }, in the order they are shown
	local function put(key, value) table.insert(out, { key, value }) end
	local sent = {} -- what the bench would print; only errors matter here
	local options = screen and table.clone(Screens[screen]) or {}
	options.images = "ok"
	local C = Roblox.new(options)
	C.out = function(line) if line:find('"t":"error"', 1, true) then table.insert(sent, line) end end
	local function chunk(source, name) return assert(C.env.loadstring(source, "=" .. name)) end

	-- Runs `act`, then `seconds` of frames, and returns what it cost.
	local function stretch(seconds, act, each)
		C.step() -- leave nothing of the last stretch in this one
		local before = table.clone(C.stat)
		local w = { frames = 0, writes = 0, cpu = 0, cpuWorst = 0, byProp = {}, worst = 0, worstAt = 0, live = 0, reads = 0, redrawn = 0, same = 0, forced = 0 }
		C.window = w
		if act then act() C.flush() end
		local stop, n = C.time + seconds, 0
		while C.time < stop - 1e-6 do n += 1 if each then each(n) C.flush() end C.step() end
		C.window = nil
		w.created = C.stat.created - before.created
		w.connects = C.stat.connects - before.connects
		w.tweens = C.stat.tweens - before.tweens
		return w
	end

	-- Load: the script runs, then the window settles.
	local lib = chunk(sources.library, "Library")
	local Library, Window, fired
	local load = stretch(2, function()
		local ok, err = pcall(function()
			local a, b
			local co = coroutine.create(function()
				Library = lib()
				a, b = sources.theme and chunk(sources.theme, "ThemeManager")(), sources.save and chunk(sources.save, "SaveManager")()
				local hub = setfenv(Hub, C.env)
				Window, fired = hub(Library, a, b)
			end)
			assert(coroutine.resume(co))
			assert(coroutine.status(co) == "dead", "the hub yielded while loading")
		end)
		if not ok then error(err, 0) end
	end)
	local live = C.live()
	-- Frames nobody measures, at 15 a second: enough for everything to come to rest.
	local function settle(seconds) local stop = C.time + seconds while C.time < stop do C.step(1 / 15) end end
	settle(6) -- the backdrop drifts for 5 s after the window opens, a tab changes or a theme is picked

	local tabs = table.clone(Window.Tabs)
	local function click(u) -- the middle of an object, as a real press
		local p, s = u.AbsolutePosition, u.AbsoluteSize
		local x, y = p.X + s.X / 2, p.Y + s.Y / 2 + C.opt.inset
		C.move(x, y) C.step() C.down(x, y) C.step() C.up(x, y)
	end
	local function under(root, name) for _, d in root:GetDescendants() do if d.Name == name then return d end end return nil end
	local function perFrame(n, w) return math.floor(n / w.frames * 10 + 0.5) / 10 end
	local detail = { load = load }

	local parts = {}
	function parts.tabs()
		put("load.objects", live.parented)
		put("load.writes", load.writes)
		put("load.live_writes", load.live)
		put("load.connections", #live.connections)
		put("load.forced_layouts", load.forced)

		local idle = stretch(5)
		put("idle.redrawn", idle.redrawn)
		put("idle.writes", idle.writes)
		put("idle.each_frame", #C.live().steppers)

		local first = stretch(1.5, function() click(tabs[2].Button) end)
		put("tab_first.writes", first.writes)
		put("tab_first.created", first.created)
		local back = stretch(1.5, function() click(tabs[1].Button) end)
		put("tab_again.writes", back.writes)
		put("tab_again.worst_frame", back.worst)
		detail.idle, detail.first, detail.back = idle, first, back
	end

	function parts.change()
		local theme = stretch(1.5, function() Library:SetTheme(Library.Theme == "Glacier" and "Amethyst" or "Glacier") end)
		put("theme.writes", theme.writes)
		put("theme.worst_frame", theme.worst)
		settle(6)
		-- A saved config sets every control at once.
		local config = stretch(2, function()
			for _, name in { "Main", "Farming", "Combat", "Player", "Teleport", "Visuals", "Shop", "Misc" } do for c = 1, 3 do
				local id = name .. c
				Library.Toggles[id .. "Auto"]:SetValue(c ~= 1)
				Library.Options[id .. "Range"]:SetValue(70)
				Library.Options[id .. "Pick"]:SetValue("Item 120")
				Library.Options[id .. "Key"]:SetValue({ "G", "Toggle" })
				if c == 2 then Library.Options[id .. "Name"]:SetValue("abc") end
			end end
		end)
		put("config.writes", config.writes)
		put("config.worst_frame", config.worst)
		put("config.forced_layouts", config.forced)
		put("config.callbacks", #fired)
		settle(3)
		-- Scripts that say the same thing all the time: a toggle set to what it is on every frame.
		local again = stretch(1, nil, function() Library.Toggles.Main1Fast:SetValue(true) Library.Toggles.Main3Auto:SetValue(true) end)
		put("toggle_again.writes_per_frame", perFrame(again.writes, again))
		detail.theme, detail.config = theme, config
	end

	function parts.use()
		local slider = Library.Options.Main1Range
		local drag = stretch(2, nil, function(n) slider:SetValue(n % 100) end)
		put("slider.writes_per_frame", perFrame(drag.writes, drag))
		put("slider.forced_layouts_per_frame", perFrame(drag.forced, drag))
		settle(3)
		-- The same with a pointer on the track, value bubble and all.
		local tube = tabs[1].Page:FindFirstChild("Tube", true)
		local at, extent = tube.AbsolutePosition, tube.AbsoluteSize
		local y = at.Y + extent.Y / 2 + C.opt.inset
		C.move(at.X + 20, y) C.step() C.down(at.X + 20, y) C.step()
		local hand = stretch(1.5, nil, function(n) C.move(at.X + 20 + (extent.X - 40) * n / 90, y) end)
		put("hand_slider.writes_per_frame", perFrame(hand.writes, hand))
		C.up(at.X + extent.X - 20, y) C.leave()
		settle(3)
		local list = stretch(1, function() click(under(under(tabs[1].Page, "Dropdown"), "Field")) end)
		put("list_200.created", list.created)
		C.leave()
		Window._W:ClosePopup()
		settle(2)
		-- Popups come and go all session; what they leave in the theme registry has to be swept out again.
		local function bound() local n = 0 for _ in Library.Registry do n += 1 end return n end
		local had = bound()
		for _ = 1, 60 do
			click(under(under(tabs[1].Page, "Dropdown"), "Field")) settle(0.4)
			C.leave() Window._W:ClosePopup() settle(0.4)
		end
		put("popups_60.left_bound", bound() - had)
		local palette = Window.Main:FindFirstChild("Palette") or Window.Main:FindFirstChild("Customize")
		if palette then
			local opened = stretch(1, function() click(palette) end)
			C.leave()
			settle(6)
			local editor = stretch(5)
			put("accent_editor.created", opened.created)
			put("editor_opens.writes", opened.writes)
			put("accent_editor.idle_writes", editor.writes)
			Window._W:ClosePopup()
			if Library.CloseCustomize then
				put("editor_closes.writes", stretch(1.5, function() Library:CloseCustomize() end).writes)
			end
			settle(6)
			if Library.OpenCustomize then -- the menu minimised with the editor open has to take the editor with it
				Library:OpenCustomize()
				settle(1)
				Library:Toggle(false)
				settle(2)
				put("editor_minimised.left_open", if Window._W.Customizing then 1 else 0)
				Library:Toggle(true)
				settle(6)
			end
			detail.palette = opened
		end
		detail.drag, detail.list = drag, list
	end

	function parts.rest()
		local mini = stretch(1.5, function() Library:Toggle(false) end)
		put("minimise.writes", mini.writes)
		put("tuck.writes", stretch(6).writes) -- left alone for a few seconds, the pill tucks itself away
		local bubble = stretch(5)
		put("minimised.redrawn", bubble.redrawn)
		put("minimised.writes", bubble.writes)
		local back = stretch(1.5, function() Library:Toggle(true) end)
		put("restore.writes", back.writes)
		put("restore.worst_frame", back.worst)
		put("restore.forced_layouts", back.forced)
		-- Every tab opened once: the heaviest the menu gets.
		for _, tab in tabs do if Window.ActiveTab ~= tab then tab:Show() settle(0.6) end end
		settle(6)
		live = C.live()
		put("all_open.objects", live.parented)
		put("all_open.connections", #live.connections)
		put("all_open.idle_writes", stretch(3).writes)
		if not options.touch then -- pulled by the corner; a phone's menu has none
			local at, extent = Window.Main.AbsolutePosition, Window.Main.AbsoluteSize
			local x, y = at.X + extent.X - 14, at.Y + extent.Y - 14 + C.opt.inset
			C.move(x, y) C.step() C.down(x, y) C.step()
			local pull = stretch(1, nil, function(n) C.move(x + n * 2, y + n) end)
			put("resize.writes_per_frame", perFrame(pull.writes, pull))
			put("resize.forced_layouts_per_frame", perFrame(pull.forced, pull))
			C.move(x, y) C.step() C.up(x, y) C.leave() settle(3)
		end
		put("all_open.theme_writes", stretch(1, function() Library:SetTheme("Glacier") end).writes)
		settle(6)
		Library:Toggle(false) settle(3)
		put("all_open.restore_writes", stretch(1.5, function() Library:Toggle(true) end).writes)
		settle(3)
		Library:Unload()
		settle(1)
		local left = C.live()
		put("unload.objects_left", left.parented)
		put("unload.connections_left", #left.connections)
		detail.mini, detail.bubble = mini, bubble
	end
	-- Phones only: turned over with every tab built, scrolled, and turned often enough to see what stays behind.
	function parts.phone()
		for _, tab in tabs do tab:Show() settle(0.6) end
		tabs[1]:Show() settle(6)
		local w, h = options.viewport[1], options.viewport[2]
		local had = C.live()
		local turn = stretch(1.5, function() C.resize(h, w) end)
		put("turn.writes", turn.writes)
		put("turn.created", turn.created)
		put("turn.forced_layouts", turn.forced)
		put("turned.idle_writes", stretch(3).writes)
		C.resize(w, h) settle(1)
		for _ = 1, 10 do C.resize(h, w) settle(0.4) C.resize(w, h) settle(0.4) end
		settle(3)
		local has = C.live()
		put("turned_20.objects_left", has.parented - had.parented)
		put("turned_20.connections_left", #has.connections - #had.connections)
		local scroller = tabs[1].Scroller
		local scroll = stretch(1, nil, function(n) scroller.CanvasPosition = C.env.Vector2.new(0, n * 3) end)
		put("scroll.writes_per_frame", perFrame(scroll.writes, scroll))
		put("scroll.forced_per_frame", perFrame(scroll.forced, scroll))
		detail.turn, detail.scroll = turn, scroll
	end
	parts[part]()

	return { numbers = out, errors = C.errors, lints = C.lints, unknown = C.unknown, classes = live.classes, detail = detail, connections = live.connections }
end
