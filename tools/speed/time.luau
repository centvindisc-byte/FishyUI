--!nocheck
-- How long things take on this computer, in milliseconds: the middle of several goes. Unlike the counts of speed.luau
-- these differ from run to run and between computers, and the stand-in's own time is in all but the first two, so only
-- two versions timed in turn on a quiet computer say something.
local Roblox = require("./roblox")
local Hub = require("./hub")

return function(sources)
	local out = {}
	local function time(name, times, act, after)
		local took = {}
		for i = 1, times do
			local from = os.clock()
			act(i)
			took[i] = (os.clock() - from) * 1000
			if after then after() end
		end
		table.sort(took)
		table.insert(out, { name, took[(times + 1) // 2] })
	end

	time("reading Library.lua in (compiling it)", 15, function() assert(loadstring(sources.library, "=Library")) end)
	time("reading both addons in", 15, function() assert(loadstring(sources.theme)) assert(loadstring(sources.save)) end)

	local C = Roblox.new({ images = "ok" })
	C.out = function() end
	local function run(source, name) return assert(C.env.loadstring(source, "=" .. name))() end
	local function settle(seconds) for _ = 1, seconds * 15 do C.step(1 / 15) end end
	local L = run(sources.library, "Library")
	local W = setfenv(Hub, C.env)(L, run(sources.theme, "ThemeManager"), run(sources.save, "SaveManager"))
	settle(8)
	for _, tab in W.Tabs do tab:Show() settle(0.5) end
	W.Tabs[1]:Show()
	settle(8)

	local names = {}
	for i = 1, 200 do names[i] = "Item number " .. i end
	local list, toggle, slider = L.Options.Main1Pick, L.Toggles.Main1Auto, L.Options.Main1Range
	time("a list of 200 gets new names", 25, function() list:SetValues(names) end, C.step)
	time("100 x a toggle set to what it is", 25, function() for _ = 1, 100 do toggle:SetValue(true) end end, C.step)
	time("100 steps of a slider", 25, function(i) for k = 1, 100 do slider:SetValue((k + i) % 100) end end, C.step)
	local themes = { "Glacier", "Amethyst" }
	time("a change of theme, all its frames", 9, function(i)
		L:SetTheme(themes[i % 2 + 1])
		for _ = 1, 30 do C.step() end
	end, function() settle(3) end)
	local tube = W.Tabs[1].Page:FindFirstChild("Tube", true)
	local at, extent = tube.AbsolutePosition, tube.AbsoluteSize
	local y = at.Y + extent.Y / 2 + C.opt.inset
	C.move(at.X + 20, y) C.step() C.down(at.X + 20, y) C.step()
	time("60 frames of a slider in the hand", 9, function() for i = 1, 60 do C.move(at.X + 20 + (extent.X - 40) * i / 60, y) C.step() end end)
	C.up(at.X + 20, y)
	return out
end
