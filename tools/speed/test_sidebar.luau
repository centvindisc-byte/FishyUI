--!nocheck
-- Checks for the sidebar: the search above the tabs, the glass around the open one, groups, badges, the player's card.
-- See test.luau for what a check gets.
local Screens = require("./screens")
return function(check, same)
	local function named(root, name) return root:FindFirstChild(name, true) end
	local function order(t) return table.concat(t.Window:GetTabOrder(), " ") end
	local function top(u) return u.AbsolutePosition.Y end
	local function bottom(u) return u.AbsolutePosition.Y + u.AbsoluteSize.Y end
	local function near(a, b, what) if math.abs(a - b) > 1.5 then same(a, b, what) end end
	local function drag(t, tab, rows, wait)
		local C, x, y = t.C, t.middle(tab.Button)
		local dy = rows * (tab.Button.AbsoluteSize.Y + 2)
		C.move(x, y) C.step() C.down(x, y) C.step() if wait then t.settle(wait) end
		for i = 1, 12 do C.move(x, y + dy * i / 12) C.step() end
		t.settle(0.3) C.up(x, y + dy) t.settle(1.2)
	end
	local function headings(t)
		local list = {}
		for _, d in t.Window._W.Sidebar:GetChildren() do if d.Name == "Heading" and d.Visible and d.Text ~= "" then table.insert(list, d) end end
		table.sort(list, function(a, b) return top(a) < top(b) end)
		return list
	end
	local function words(list) local out = {} for _, d in list do table.insert(out, d.Text) end return table.concat(out, " ") end
	local function clean(t)
		same(#t.C.errors, 0, "errors " .. tostring(t.C.errors[1] and t.C.errors[1].error))
		same(#t.C.logs, 0, "warnings " .. tostring(t.C.logs[1]))
		t.Library:Unload() t.settle(1)
		same(t.C.live().parented, 0, "instances left by Unload") same(table.concat(t.C.lints, "\n"), "", "misuse of the engine")
	end
	local function groups(t, info)
		t.Window = t.Library:CreateWindow(info or { Title = "Test" })
		local tabs = {}
		for _, tab in { { "A", "Play" }, { "B", "World" }, { "C", "Play" }, { "D", "World" }, { "E" } } do
			tabs[tab[1]] = t.Window:AddTab({ Name = tab[1], Group = tab[2] })
		end
		t.settle(1)
		return tabs
	end

	check("sidebar: the search stands above the tabs, in line with them, and opens", function(t)
		t.window() t.settle(1)
		local field, main = named(t.Window.Main, "Search"), t.Window.Main
		same(bottom(field) <= top(t.Tab.Button), true, "above the first tab") same(field.AbsolutePosition.X + field.AbsoluteSize.X <= main.Content.AbsolutePosition.X, true, "in the sidebar")
		near(t.middle(field.Icon), t.middle(t.Tab.Button.Icon), "its glass over the icons")
		t.click(field) t.settle(0.6) same(named(t.Library.ScreenGui, "SearchPanel") ~= nil, true, "opens")
		t.Window._W:ClosePopup() t.settle(0.6)
		t.Window:SetCompact(true) t.settle(0.5) same(t.find("Find a tab or setting"), nil, "slim: no words") near(t.middle(field), t.middle(main.SidePlate), "slim: in the middle")
		t.Window:SetCompact(false) t.settle(0.5) same(t.find("Find a tab or setting") ~= nil, true, "its words are back")
		clean(t)
	end)
	check("sidebar: no search, no room for it", function(t)
		t.window({ Title = "Test", DisableSearch = true }) t.settle(1)
		same(named(t.Window.Main, "Search"), nil, "field") near(top(t.Tab.Button) - top(t.Window.Main), 62, "the first tab starts where the cards do")
		clean(t)
	end)
	check("sidebar: one glass holds the open tab and its cards, and only the open tab has an arrow", function(t)
		t.window() t.Tab:AddLeftGroupbox("Two") t.Tab:AddRightGroupbox("Three")
		local other = t.Window:AddTab("Other") other:AddLeftGroupbox("One")
		t.settle(1)
		local glass = named(t.Window.Main, "Indicator")
		local function holds(tab, what) near(top(glass), top(tab.Entry), what .. ", top") near(bottom(glass), bottom(tab.Entry), what .. ", bottom") end
		same(#t.Tab.Sections, 3, "cards") holds(t.Tab, "at first") same(glass.AbsoluteSize.Y > 90, true, "with its cards")
		t.click(other.Button) t.settle(1.5) holds(other, "another tab")
		t.click(other.Button) t.settle(1.5) holds(other, "its list closed") near(glass.AbsoluteSize.Y, other.Button.AbsoluteSize.Y, "only the tab")
		local bare = t.Window:AddTab("Bare") t.settle(0.5)
		local arrow = nil for _, d in named(glass, "Body"):GetDescendants() do if d.Name == "Icon" then arrow = d end end
		same(arrow.Visible, true, "arrow") bare:Show() t.settle(1) same(arrow.Visible, false, "none where there are no cards")
		for i = 1, 6 do t.Tab:Show() t.settle(0.05) other:Show() t.settle(0.05) end t.settle(1.5) holds(other, "after quick clicks")
		clean(t)
	end)
	check("sidebar: the marker stands at the open card, on the line", function(t)
		t.window() for _, n in { "Two", "Three" } do t.Tab:AddLeftGroupbox(n) end
		t.settle(1)
		t.click(t.find("Three", t.Window._W.Sidebar)) t.settle(1.5)
		local _, y = t.middle(named(t.Tab.Drawer, "Bead")) local _, want = t.middle(t.find("Three", t.Window._W.Sidebar))
		near(y, want, "beside its name") same(bottom(named(t.Tab.Drawer, "Line")) <= bottom(t.Tab.Drawer), true, "the line ends inside")
		clean(t)
	end)
	check("sidebar: a list that goes on fades out, until its end", function(t)
		t.window() t.settle(1)
		local more, list = named(t.Window.Main, "More"), t.Window._W.Sidebar
		same(more.Visible, false, "a short list")
		for i = 2, 24 do t.Window:AddTab("T" .. i) end t.settle(1)
		same(more.Visible, true, "a long one") near(bottom(more), bottom(list), "at its end")
		list.CanvasPosition = t.env.Vector2.new(0, 9999) t.settle(0.5) same(more.Visible, false, "scrolled to the end")
		list.CanvasPosition = t.env.Vector2.zero t.settle(0.5) same(more.Visible, true, "back up")
		t.Window:SetProfile(true) t.settle(0.3) near(bottom(more), bottom(list), "above the player's card")
		clean(t)
	end)
	check("sidebar: no fade over a sidebar the player painted", function(t)
		t.env.makefolder("FishyUI")
		t.env.writefile("FishyUI/looks.json", t.env.game:GetService("HttpService"):JSONEncode({ saved = { { name = "Mine", code = "FISHY1.bDusk.p2_90_2244AA00" } } }))
		t.Library:Unload() t.Library = t.chunk(t.sources.library, "Library")()
		t.window() for i = 2, 24 do t.Window:AddTab("T" .. i) end t.settle(1)
		local more = named(t.Window.Main, "More") same(more.Visible, true, "before")
		t.Library:SetTheme("Mine") t.settle(1.5) same(more.Visible, false, "painted")
		t.Library.PlayerActed = true -- a look of the player's own gives way only to the player
		t.Library:SetTheme("Dusk") t.settle(1.5) same(more.Visible, true, "and back")
		clean(t)
	end)
	check("sidebar: slim, a name stands beside its icon", function(t)
		t.window({ Title = "Test", Compact = true }) local other = t.Window:AddTab("Other", "eye") t.Window:AddTab("Last", "bell") t.settle(1)
		t.C.move(t.middle(other.Button)) t.settle(1)
		local tip = named(t.Library.ScreenGui, "Tooltip") local _, y = t.middle(tip) local _, want = t.middle(other.Button)
		same(tip.Visible, true, "shows") near(y, want, "level with it") same(tip.AbsolutePosition.X >= other.Button.AbsolutePosition.X + other.Button.AbsoluteSize.X, true, "clear of the icons")
		clean(t)
	end)

	check("sidebar: groups stand together under their headings", function(t)
		local tabs = groups(t)
		same(order(t), "A C B D E", "order") same(words(headings(t)), "Play World", "headings")
		local h = headings(t)
		same(bottom(h[1]) <= top(tabs.A.Button) + 0.5 and bottom(tabs.C.Button) <= top(h[2]) and bottom(h[2]) <= top(tabs.B.Button) + 0.5, true, "each above its tabs")
		same(top(tabs.E.Button) - bottom(tabs.D.Button) > 6, true, "a tab of no group stands apart")
		for _, n in { "A", "C" } do tabs[n]:SetVisible(false) end t.settle(1) same(words(headings(t)), "World", "without the tabs of a group")
		tabs.C:SetVisible(true) t.settle(1) same(words(headings(t)), "Play World", "and back") near(bottom(headings(t)[1]), top(tabs.C.Button), "above the one that shows")
		t.Window:SetTabOrder({ "D", "A", "E", "B", "C" }) t.settle(1) same(order(t), "D B A C E", "an order that mixes them") same(words(headings(t)), "World Play", "headings in it")
		t.Window:SetCompact(true) t.settle(1) same(words(headings(t)), "", "slim: no words") same(top(tabs.C.Button) - bottom(tabs.B.Button) > 6, true, "slim: a line between them")
		t.Window:SetCompact(false) t.settle(1) same(words(headings(t)), "World Play", "wide again")
		clean(t)
	end)
	check("sidebar: a heading moves with the tab under it", function(t)
		local tabs = groups(t) for i = 1, 3 do tabs.A:AddLeftGroupbox("Card " .. i) end
		tabs.B:Show() t.settle(1) tabs.A:Show()
		for i = 1, 12 do t.C.step(1 / 30) near(bottom(headings(t)[2]), top(tabs.B.Button), "frame " .. i) end
		clean(t)
	end)
	check("sidebar: a carried tab stays in its group", function(t)
		local tabs = groups(t)
		drag(t, tabs.A, 4) same(order(t), "C A B D E", "pulled into the next group")
		drag(t, tabs.D, -5) same(order(t), "C A D B E", "pulled above its own")
		drag(t, tabs.E, -2) same(order(t) == "C A E D B" or order(t) == "C A D B E", true, "one of no group splits none: " .. order(t))
		same(words(headings(t)), "Play World", "headings")
		clean(t)
	end)
	check("sidebar: no group, nothing changes", function(t)
		t.window() local b = t.Window:AddTab("B") t.settle(1)
		same(words(headings(t)), "", "headings") same(named(t.Window.Main, "Profile"), nil, "card") same(b.Tag, nil, "badge")
		drag(t, t.Tab, 1.2) same(order(t), "B Main", "dragging")
		clean(t)
	end)
	check("sidebar: badges", function(t)
		t.window()
		local new, dot, late = t.Window:AddTab({ Name = "New", Badge = "NEW" }), t.Window:AddTab({ Name = "Dot", Badge = true }), t.Window:AddTab("Late")
		t.settle(1)
		same(t.find("NEW") ~= nil, true, "a word") same(dot.Tag.Text, "", "a dot has none") same(dot.Tag.AbsoluteSize.X, 6, "a dot")
		same(new.Label.AbsolutePosition.X + new.Label.AbsoluteSize.X <= new.Tag.AbsolutePosition.X, true, "clear of the name")
		late:SetBadge(12) t.settle(0.2) same(t.find("12") ~= nil, true, "a number") late:SetBadge(nil) t.settle(0.2) same(t.find("12"), nil, "taken away")
		t.click(new.Button) t.settle(1) same(new.Tag.Visible, false, "none on the open tab") t.click(dot.Button) t.settle(1) same(new.Tag.Visible, true, "back when it is left")
		t.Window:SetCompact(true) t.settle(0.5) same(t.find("NEW"), nil, "slim: no words") same(new.Tag.AbsoluteSize.X, 6, "slim: a dot")
		t.Window:SetCompact(false) t.settle(0.5) same(t.find("NEW") ~= nil, true, "wide again")
		clean(t)
	end)
	check("sidebar: the player's card, with the footer in it", function(t)
		t.window({ Title = "Test", Footer = "v1", Profile = true }) t.settle(1)
		local main = t.Window.Main local card = main.Profile
		same(t.find("v1", card) ~= nil, true, "the footer") same(main.Footer.Visible, false, "not twice") same(bottom(t.Window._W.Sidebar) <= top(card), true, "under the tabs")
		t.Window:SetFooter("v2") t.settle(0.2) same(t.find("v2", card) ~= nil, true, "a new footer")
		t.Window:SetFooter("a footer that is far too long for a card in the sidebar of this menu") t.settle(0.2) same(main.Footer.Visible, true, "a long one has its strip")
		t.Window:SetProfile({ Name = "Ann", Text = "Premium", Image = 123 }) t.settle(0.2)
		same(t.find("Ann") ~= nil and t.find("Premium") ~= nil, true, "a script's own words") same(main.Profile.Face.Picture.Image, "rbxassetid://123", "picture")
		t.Window:SetCompact(true) t.settle(0.5) same(t.find("Ann"), nil, "slim: only the picture") near(t.middle(main.Profile), t.middle(main.SidePlate), "in the middle")
		t.Window:SetCompact(false) t.Window:SetProfile(nil) t.Window:SetFooter("v3") t.settle(0.5) same(main:FindFirstChild("Profile"), nil, "taken away") same(main.Footer.Visible, true, "the footer is back")
		clean(t)
	end)
	for _, shape in { "up", "side", "pad-side" } do
		check("sidebar: a finger's size, with all it can hold, " .. shape, function(t)
			local tabs = groups(t, { Title = "Test", Profile = true }) tabs.B:SetBadge("NEW") tabs.C:SetBadge(true) t.settle(0.5)
			same(tabs.A.Button.AbsoluteSize.Y / t.Window._W.Scale.Scale >= 38, true, "height")
			same(words(headings(t)), shape == "pad-side" and "Play World" or "", "headings") same(named(t.Window.Main, "Profile") ~= nil, shape == "pad-side", "card")
			drag(t, tabs.A, shape == "up" and 0 or 1.2, 0.4) t.click(tabs.D.Button) t.settle(1) same(t.Window.ActiveTab, tabs.D, "a tap")
			if shape ~= "pad-side" then t.C.resize(shape == "up" and 852 or 393, shape == "up" and 393 or 852) t.settle(1) t.click(tabs.B.Button) t.settle(1) same(t.Window.ActiveTab, tabs.B, "a tap once it is turned") end
			clean(t)
		end, Screens[shape])
	end
end
