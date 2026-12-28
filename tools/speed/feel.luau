--!nocheck
-- How the controls move, measured in the stand-in client with a hand of its own: how far a knob is behind the pointer,
-- how far it runs past its place, how long until it is still, and whether that is the same at every frame rate.
local Roblox = require("./roblox")

return function(sources)
	local out = {}
	local function put(name, value, unit) table.insert(out, { name, value, unit }) end
	local function start(options)
		options = options or {}
		options.images = "ok"
		local C = Roblox.new(options)
		C.out = function() end
		local L = assert(C.env.loadstring(sources.library, "=Library"))()
		local W = L:CreateWindow({ Title = "Feel", Bubble = options.bubble })
		local tab = W:AddTab("Main")
		for i = 2, 5 do W:AddTab("Tab" .. i) end
		local box = tab:AddLeftGroupbox("A")
		box:AddSlider("fine", { Text = "Fine", Min = 0, Max = 1000, Default = 200 })
		box:AddSlider("coarse", { Text = "Coarse", Min = 1, Max = 8, Default = 2 })
		box:AddToggle("switch", { Text = "Switch" })
		box:AddDropdown("list", { Values = { "One", "Two", "Three", "Four", "Five", "Six" }, Default = 1 })
		for _ = 1, 200 do C.step(1 / 60) end
		local t = { C = C, L = L, W = W }
		for _, d in W.ActiveTab.Page:GetDescendants() do
			if d.Name == "Tube" then if t.fine then t.coarse = t.coarse or d else t.fine = d end end
			if d.Name == "Switch" then t.switch = d end
		end
		function t.at(tube) local k = tube:FindFirstChild("Knob") return k.AbsolutePosition.X + k.AbsoluteSize.X / 2 end
		function t.y(o) return o.AbsolutePosition.Y + o.AbsoluteSize.Y / 2 + C.opt.inset end
		return t
	end
	-- Steps at `fps` and gives where `read` was over time, until `seconds` are over. `drop` is a frame that takes 100 ms.
	local function watch(t, fps, seconds, read, drop)
		local list, time, n = {}, 0, 0
		while time < seconds - 1e-6 do
			n += 1
			local dt = if drop and n == 3 then 0.1 else 1 / fps
			t.C.step(dt)
			time += dt
			table.insert(list, { time, read() })
		end
		return list
	end
	local function about(list, from, to)
		local over, still, final = 0, 0, list[#list][2]
		for _, p in list do
			over = math.max(over, (p[2] - to) * math.sign(to - from))
			if math.abs(p[2] - final) > 1 then still = p[1] end
		end
		return over, still
	end
	local function atTime(list, time)
		for i, p in list do if p[1] >= time - 1e-6 then
			local q = list[i - 1] or p
			return if p[1] == q[1] then p[2] else q[2] + (p[2] - q[2]) * (time - q[1]) / (p[1] - q[1])
		end end
		return list[#list][2]
	end

	for _, touch in { false, true } do
		for _, fps in touch and { 60 } or { 30, 60, 144, 240 } do
			local t = start({ touch = touch })
			local C, tube = t.C, t.fine
			local left, width, y = tube.AbsolutePosition.X, tube.AbsoluteSize.X, t.y(tube)
			local x = t.at(tube)
			local hand = touch and "finger" or "mouse"
			C.move(x, y) C.down(x, y)
			for _ = 1, fps // 4 do C.step(1 / fps) end
			local px, worst, last = x, 0, 0
			while px < left + width - 30 do px += 300 / fps C.move(px, y) C.step(1 / fps) last = px - t.at(tube) worst = math.max(worst, last) end
			put(`slider, {hand}, {fps} fps: behind at 300 px/s`, last / 300 * 1000, "ms")
			C.up(px, y)
		end
	end
	-- A click far along the track, at each frame rate and through a dropped frame.
	local paths = {}
	for _, case in { { 30 }, { 60 }, { 144 }, { 240 }, { 60, true } } do
		local t = start()
		local C, tube = t.C, t.fine
		local from, to = t.at(tube), tube.AbsolutePosition.X + tube.AbsoluteSize.X * 0.8
		local y = t.y(tube)
		C.move(to, y) C.down(to, y)
		local path = watch(t, case[1], 0.8, function() return t.at(tube) end, case[2])
		local over, still = about(path, from, to)
		local name = `slider click, {case[1]} fps{case[2] and " with a dropped frame" or ""}`
		put(name .. ": past its place", over, "px") put(name .. ": still after", still * 1000, "ms")
		table.insert(paths, path)
		C.up(to, y)
	end
	local spread = 0
	for n = 1, 15 do -- where all three have a frame
		local a, b, c = atTime(paths[1], n / 30), atTime(paths[2], n / 30), atTime(paths[4], n / 30)
		spread = math.max(spread, math.max(a, b, c) - math.min(a, b, c))
	end
	put("slider click: most the paths differ at 30, 60 and 240 fps", spread, "px")
	do -- caught while it is still on its way: no jump of the knob in one frame
		local t = start()
		local C, tube = t.C, t.fine
		t.L.Options.fine:SetValue(900)
		for _ = 1, 5 do C.step(1 / 60) end
		local at, y = t.at(tube), t.y(tube)
		C.move(at + 3, y) C.down(at + 3, y)
		for _ = 1, 20 do C.step(1 / 60) end
		put("slider caught on its way: knob jumps by", math.abs(t.at(tube) - at), "px")
		C.up(at + 3, y)
		for _ = 1, 60 do C.step(1 / 60) end
		t.L.Options.fine:SetValue(500)
		for _ = 1, 60 do C.step(1 / 60) end
		t.L.Options.fine:SetValue(900)
		for _ = 1, 10 do C.step(1 / 240) end
		local a = t.at(tube) for _ = 1, 4 do C.step(1 / 240) end local b = t.at(tube)
		t.L.Options.fine:SetValue(100)
		for _ = 1, 4 do C.step(1 / 240) end
		put("slider sent back mid-way: of its speed left 17 ms later", (t.at(tube) - b) / (b - a) * 100, "%")
	end
	do -- the ends and the notches
		local t = start()
		local C, tube = t.C, t.coarse
		local left, width, y = tube.AbsolutePosition.X, tube.AbsoluteSize.X, t.y(tube)
		local x, worst = left + 14, 0
		C.move(x, y) C.down(x, y)
		for _ = 1, 40 do C.step(1 / 60) end
		while x < left + width - 14 do x += 1 C.move(x, y) C.step(1 / 60) worst = math.max(worst, math.abs(t.at(tube) - x)) end
		put("slider of 8 steps: farthest from the pointer", worst, "px")
	end
	do -- the switch: how far its knob goes the wrong way
		local t = start()
		local C, s = t.C, t.switch
		local knob = s:FindFirstChild("Knob", true)
		local function read() return knob.AbsolutePosition.X + knob.AbsoluteSize.X / 2 - s.AbsolutePosition.X end
		local x, y = s.AbsolutePosition.X + 20, t.y(s)
		C.move(x, y) C.down(x, y) for _ = 1, 6 do C.step(1 / 60) end C.up(x, y)
		local from, last, back = read(), read(), 0
		local path = watch(t, 60, 0.7, function() local v = read() back = math.max(back, last - v) last = v return v end)
		put("switch: skips back by", (path and back > 2) and back or 0, "px")
		local over, still = about(path, from, path[#path][2])
		put("switch: past its place", over, "px") put("switch: still after", still * 1000, "ms")
	end
	do -- a tab pulled down the list at once, without holding it first
		local t = start()
		local C, tab = t.C, t.W.Tabs[1]
		local b = tab.Button
		local x, y0 = b.AbsolutePosition.X + 60, t.y(b)
		C.move(x, y0) C.step(1 / 60) C.down(x, y0) C.step(1 / 60)
		local lag, y = 0, y0
		for i = 1, 30 do y += 5 C.move(x, y) C.step(1 / 60) if i > 15 then lag = math.max(lag, math.abs((y - y0) - (t.y(tab.Button) - y0))) end end
		C.up(x, y)
		for _ = 1, 90 do C.step(1 / 60) end
		put("tab pulled at once: places moved", (table.find(t.W.Tabs, tab) or 1) - 1, "")
		put("tab in the hand: behind at 300 px/s", table.find(t.W.Tabs, tab) > 1 and lag / 300 * 1000 or -1, "ms")
	end
	do -- the window, thrown
		local t = start()
		local C, holder = t.C, t.W.Holder
		local main = t.W.Main
		local x, y = main.AbsolutePosition.X + 60, main.AbsolutePosition.Y + 26 + C.opt.inset
		C.move(x, y) C.down(x, y)
		for _ = 1, 10 do x += 8 C.move(x, y) C.step(1 / 60) end
		C.up(x, y)
		local from = holder.Position.X.Offset
		local path = watch(t, 60, 1, function() return holder.Position.X.Offset end)
		local over, still = about(path, from, path[#path][2])
		put("window thrown at 480 px/s: glides", path[#path][2] - from, "px") put("window: past its place", over, "px") put("window: still after", still * 1000, "ms")
	end
	do -- the pill, along its edge and thrown
		local t = start({ bubble = true })
		local C = t.C
		t.L:Toggle(false)
		for _ = 1, 90 do C.step(1 / 60) end
		local shape = t.W.Bubble
		local function at() return shape.AbsolutePosition.Y + shape.AbsoluteSize.Y / 2 + C.opt.inset end
		local x, y = 1590, at() + 20
		C.move(x, y) C.step(1 / 60) C.down(x, y) C.step(1 / 60)
		for _ = 1, 40 do y -= 5 C.move(x, y) C.step(1 / 60) end
		put("pill: behind at 300 px/s", (20 - (y - at())) / 300 * 1000, "ms")
		for _ = 1, 10 do y += 10 C.move(x, y) C.step(1 / 60) end
		C.up(x, y)
		local from = at()
		local path = watch(t, 60, 1.5, at)
		local over, still = about(path, from, path[#path][2])
		put("pill thrown at 600 px/s: glides", path[#path][2] - from, "px") put("pill: past its place", over, "px") put("pill: still after", still * 1000, "ms")
		local most, last = 0, from
		for _, p in path do most = math.max(most, math.abs(p[2] - last) * 60) last = p[2] end
		put("pill: fastest after it was let go", most, "px/s")
	end
	do -- a list pouring out of its field, and one closed again half-way
		local function named(root, name) for _, d in root:GetDescendants() do if d.Name == name then return d end end return nil end
		for _, fps in { 30, 60, 240 } do
			local t = start()
			local C = t.C
			local field = named(t.W.ActiveTab.Page, "Field")
			local x, y = field.AbsolutePosition.X + 20, t.y(field)
			C.move(x, y) C.step(1 / 60) C.down(x, y) C.up(x, y)
			local path = watch(t, fps, 1, function() local d = named(t.L.ScreenGui, "DropdownDrawer") return d and d.AbsolutePosition.Y + d.AbsoluteSize.Y - field.AbsolutePosition.Y or 0 end)
			local over, still = about(path, 0, path[#path][2])
			put(`list opens, {fps} fps: past its place`, over, "px") put(`list opens, {fps} fps: still after`, still * 1000, "ms")
		end
	end
	do -- another page, and back again before the first one has arrived
		local t = start()
		local C, W = t.C, t.W
		local page = W.Tabs[1].Page
		W.Tabs[2]:Show()
		for _ = 1, 6 do C.step(1 / 60) end
		local before = page.AbsolutePosition.Y
		W.Tabs[1]:Show()
		C.step(1 / 60)
		local first = math.abs(page.AbsolutePosition.Y - before)
		put("page turned around half-way: jumps", first, "px")
		local path = watch(t, 60, 1, function() return page.AbsolutePosition.Y end)
		local _, still = about(path, before, path[#path][2])
		put("page turned around half-way: still after", still * 1000, "ms")
	end
	do -- the menu into the pill and back
		local t = start({ bubble = true })
		local C, shape = t.C, nil
		t.L:Toggle(false)
		C.step(1 / 60)
		shape = t.W.Bubble
		local path = watch(t, 60, 1.5, function() return shape.AbsoluteSize.Y end)
		local over, still = about(path, path[1][2], path[#path][2])
		put("menu into the pill: past its size", over, "px") put("menu into the pill: still after", still * 1000, "ms")
	end
	return out
end
