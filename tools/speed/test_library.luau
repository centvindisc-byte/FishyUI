--!nocheck
-- Checks for the library's own calls. See test.luau for what a check gets.
return function(check, same, keys)
	local function drag(t, inst, dx, dy)
		local x, y = t.middle(inst)
		t.C.move(x, y) t.C.step() t.C.down(x, y) t.C.step()
		for i = 1, 5 do t.C.move(x + dx * i / 5, y + dy * i / 5) t.C.step() end
		t.C.up(x + dx, y + dy) t.C.step()
	end
	local function frame(t, props, parent) -- a script's own, on a gui of its own
		local E = t.env
		local gui = parent or E.Instance.new("ScreenGui", E.game:GetService("CoreGui"))
		local f = E.Instance.new(props.Class or "Frame")
		f.Position, f.Size = E.UDim2.fromOffset(props[1], props[2]), E.UDim2.fromOffset(props[3], props[4])
		f.Parent = gui
		return f, gui
	end
	local function at(inst) return inst.AbsolutePosition.X, inst.AbsolutePosition.Y end
	local function near(got, want, what) if math.abs(got - want) > 1.5 then error(`{what}: expected about {want}, got {got}`, 0) end end
	-- What the set of icons a script brings looks like.
	local function icons(t) return { Icons = { "rocket" }, GetAsset = function(name)
		if name ~= "rocket" and name ~= "settings" then error("no such icon") end
		return { Url = "rbxassetid://777", IconName = name, ImageRectOffset = t.env.Vector2.new(5, 6), ImageRectSize = t.env.Vector2.new(48, 48) }
	end } end
	local function clean(t)
		same(#t.C.errors, 0, "errors " .. (t.C.errors[1] and tostring(t.C.errors[1].error or t.C.errors[1]) or ""))
	end
	local function gone(t)
		t.Library:Unload() t.settle(1)
		same(t.C.live().parented, 0, "instances left")
		same(#t.C.live().connections, 0, "connections left")
		clean(t)
	end

	--------------------------------------------------------------------------------------------- pieces on the screen
	check("library: a label outside the menu, before there is a window", function(t)
		local L = t.Library
		local label = L:AddDraggableLabel("Hello there")
		same(label.Label.BackgroundTransparency, 0, "its words lie on glass, not on the game")
		t.settle(0.5)
		local ui = label.Label
		same(ui.ClassName, "TextLabel", "Label")
		same(ui.Text, "Hello there", "its words")
		near(ui.AbsolutePosition.X, 6, "x") near(ui.AbsolutePosition.Y, 6, "y")
		local wide = ui.AbsoluteSize.X
		same(wide > ui.TextBounds.X + 20, true, "room round the words")
		label:SetText("Hello there, you who read this")
		t.settle(0.2)
		same(ui.AbsoluteSize.X > wide, true, "wider for more words")
		ui.Text = "Hi" t.settle(0.2)
		same(ui.AbsoluteSize.X < wide, true, "and for words set on the instance")
		label:SetText(12) same(ui.Text, "12", "a number")
		drag(t, ui, 300, 200)
		near(ui.AbsolutePosition.X, 306, "dragged x") near(ui.AbsolutePosition.Y, 206, "dragged y")
		label:SetVisible(false) same(ui.Visible, false, "Visible") label:SetVisible(true)
		label:Destroy() label:Destroy()
		same(label.Destroyed, true, "Destroyed") same(ui.Parent, nil, "gone") same(#L.DraggableElements, 0, "DraggableElements")
		L:AddDraggableLabel("Another")
		t.window() t.settle(1)
		gone(t)
	end)
	check("library: a piece stays on the screen", function(t)
		local L = t.Library
		local label = L:AddDraggableLabel("Hello")
		t.settle(0.2)
		drag(t, label.Label, -400, -400)
		same(at(label.Label) >= 0, true, "left") same(label.Label.AbsolutePosition.Y >= 0, true, "top")
		drag(t, label.Label, 4000, 4000)
		local p, s = label.Label.AbsolutePosition, label.Label.AbsoluteSize
		same(p.X + s.X <= 1600.5, true, "right") same(p.Y + s.Y <= 900 - 58 + 0.5, true, "bottom")
		label:SetText("Hello, and a good deal more than that") t.settle(0.2)
		p, s = label.Label.AbsolutePosition, label.Label.AbsoluteSize
		same(p.X + s.X <= 1600.5, true, "and with more words")
		label:SetText(string.rep("long ", 200)) t.settle(0.2)
		same(label.Label.AbsoluteSize.X <= 1600, true, "never wider than the screen")
		clean(t)
	end)
	check("library: pieces lie one below the other", function(t)
		local L = t.Library
		local a, b = L:AddDraggableLabel("One"), L:AddDraggableButton("Two", function() end)
		local c = L:AddDraggableImageButton("settings", 30)
		t.settle(0.2)
		same(b.Button.AbsolutePosition.Y >= a.Label.AbsolutePosition.Y + a.Label.AbsoluteSize.Y, true, "the second")
		same(c.Button.AbsolutePosition.Y >= b.Button.AbsolutePosition.Y + b.Button.AbsoluteSize.Y, true, "the third")
		same(keys({ [c.Button.AbsoluteSize.X] = 1, [c.Button.AbsoluteSize.Y] = 1 }), "42", "IconSize and a margin")
		same(#L.DraggableElements, 3, "DraggableElements")
		clean(t)
	end)
	check("library: a label's icon and its side", function(t)
		local L = t.Library
		local label = L:AddDraggableLabel({ Text = "Words", Icon = "settings" })
		t.settle(0.2)
		local ui = label.Label
		local function sides() -- the icon's place in the label
			local i = label.IconImage
			return i.AbsolutePosition.X - ui.AbsolutePosition.X, ui.AbsolutePosition.X + ui.AbsoluteSize.X - i.AbsolutePosition.X - i.AbsoluteSize.X
		end
		local left, right = sides()
		near(left, 14, "left of it") same(right > 30, true, "words right of it")
		label:SetIconPosition("Right") t.settle(0.2)
		left, right = sides()
		near(right, 14, "right of it") same(left > 30, true, "words left of it")
		local wide = ui.AbsoluteSize.X
		label:SetIcon(nil) t.settle(0.2)
		same(ui.AbsoluteSize.X < wide, true, "narrower without")
		label:SetIcon("no-such-icon") label:SetIcon("rbxassetid://5") same(label.IconImage.Image, "rbxassetid://5", "an asset")
		local edge = ui:FindFirstChild("GlassEdge")
		near(edge.AbsolutePosition.X, ui.AbsolutePosition.X, "the light goes round") near(edge.AbsoluteSize.X, ui.AbsoluteSize.X, "all of it")
		same(L:AddDraggableLabel("Words", "settings", "right").IconImage ~= nil, true, "as three arguments")
		clean(t)
	end)
	check("library: a button outside the menu is clicked or dragged, not both", function(t)
		local L, heard = t.Library, {}
		local button = L:AddDraggableButton("Press me", function(self) table.insert(heard, self) end)
		t.settle(0.2)
		t.click(button.Button) t.settle(0.2)
		same(heard[1], button, "it is given itself")
		drag(t, button.Button, 200, 100) t.settle(0.2)
		same(#heard, 1, "a drag is no click")
		near(button.Button.AbsolutePosition.X, 206, "dragged")
		t.click(button.Button) t.settle(0.2)
		same(#heard, 2, "and a click after it is")
		local fixed = L:AddDraggableButton({ Text = "Stay", Callback = function() table.insert(heard, 1) end, ExcludeDragging = true, ExcludeScaling = true })
		t.settle(0.2)
		local x = at(fixed.Button)
		drag(t, fixed.Button, 300, 0) t.settle(0.2)
		near(at(fixed.Button), x, "ExcludeDragging")
		t.click(fixed.Button) same(#heard, 3, "Callback")
		L:SetDPIScale(150) t.settle(0.2)
		same(button.Button:FindFirstChildOfClass("UIScale").Scale, 1.5, "SetDPIScale") same(fixed.Button:FindFirstChildOfClass("UIScale"), nil, "ExcludeScaling")
		local image = L:AddDraggableImageButton({ Icon = "house", IconSize = 20, Func = function() table.insert(heard, 2) end })
		t.settle(0.2) t.click(image.Button) same(#heard, 4, "Func")
		image:SetIconSize(40) image:SetIcon("bell") t.settle(0.2) near(image.IconImage.AbsoluteSize.X, 60, "SetIconSize, scaled")
		clean(t)
	end)
	check("library: a card outside the menu holds a script's own", function(t)
		local L = t.Library
		local holder, container, label, line, padding = L:AddDraggableMenu("Players")
		same(line.ClassName .. padding.ClassName, "FrameUIPadding", "all five")
		for _ = 1, 3 do frame(t, { 0, 0, 200, 20 }, container) end
		t.settle(0.3)
		same(holder.AbsoluteSize.X >= 214, true, `as wide as what is in it: {holder.AbsoluteSize.X}`)
		same(holder.AbsoluteSize.Y >= 35 + 3 * 20 + 14 + 14, true, `as high: {holder.AbsoluteSize.Y}`)
		same(label.Text, "Players", "title")
		drag(t, label, 100, 50) near(holder.AbsolutePosition.X, 106, "dragged by its title")
		drag(t, container, 100, 50) near(holder.AbsolutePosition.X, 106, "not by what is in it")
		gone(t)
	end)
	check("library: the watermark", function(t)
		local L = t.Library
		L:SetWatermark("Hub | 60 fps") t.settle(0.2)
		same(t.find("Hub | 60 fps", t.env.game:GetService("CoreGui")), nil, "hidden at first")
		L:SetWatermarkVisibility(true) t.settle(0.2)
		same(t.find("Hub | 60 fps", t.env.game:GetService("CoreGui")) ~= nil, true, "shown")
		local had = t.C.live().parented
		for i = 1, 20 do L:SetWatermark("Hub | " .. i .. " fps") end t.settle(0.2)
		same(t.C.live().parented, had, "one label")
		L:SetWatermarkVisibility(false) same(t.find("Hub | 20 fps", t.env.game:GetService("CoreGui")), nil, "hidden")
		gone(t)
	end)
	check("library: pieces on a phone, and nothing left running", function(t)
		local L = t.Library
		local label = L:AddDraggableLabel("Hello", "house")
		t.window() t.settle(1)
		drag(t, label.Label, 100, 100) t.settle(1)
		near(at(label.Label), 106, "dragged by a finger")
		t.C.resize(844, 390) t.settle(0.5)
		same(table.concat(t.C.live().steppers, ", "), "", "running at rest")
		gone(t)
	end, { touch = true, viewport = { 390, 844 } })

	--------------------------------------------------------------------------------------------- a script's own frames
	check("library: frames of a script's own are dragged and resized", function(t)
		local L = t.Library
		local ui = frame(t, { 100, 100, 200, 120 })
		local handle = frame(t, { 0, 0, 200, 20 }, ui)
		L:MakeDraggable(ui, handle)
		drag(t, handle, 50, 60) near(at(ui), 100, "not while the menu is closed")
		t.window() t.settle(1)
		same(L.Toggled, true, "open")
		drag(t, handle, 50, 60) near(at(ui), 150, "x") near(ui.AbsolutePosition.Y, 160, "y")
		local other = frame(t, { 700, 100, 200, 120 })
		L:MakeDraggable(other, other, true, true)
		L.CantDragForced = true drag(t, other, 50, 0) near(at(other), 700, "CantDragForced") L.CantDragForced = false
		L:Toggle(false) t.settle(1)
		drag(t, other, 50, 0) near(at(other), 750, "also while it is closed")
		local calls, corner = 0, frame(t, { 180, 100, 20, 20 }, ui)
		L.MinSize = t.env.Vector2.new(150, 90)
		L:MakeResizable(ui, corner, function() calls += 1 end)
		drag(t, corner, 40, 30) near(ui.AbsoluteSize.X, 240, "wider") near(ui.AbsoluteSize.Y, 150, "higher") same(calls > 0, true, "its callback")
		drag(t, corner, -400, -400) near(ui.AbsoluteSize.X, 150, "MinSize x") near(ui.AbsoluteSize.Y, 90, "MinSize y")
		L:Unload() t.settle(1)
		same(#t.C.live().connections, 0, "connections left")
		clean(t)
	end)
	check("library: a tooltip on a script's own frame", function(t)
		local L = t.Library
		local ui = frame(t, { 1300, 700, 100, 30 }) -- beside the window
		local tip = L:AddTooltip("What it does", "Not now", ui)
		t.C.move(t.middle(ui)) t.settle(1) t.C.move(5, 5) t.settle(0.5)
		t.window() t.settle(1)
		t.C.move(t.middle(ui)) t.settle(1)
		local words = t.find("What it does")
		same(words ~= nil, true, "it shows")
		local x, y = at(words)
		same(math.abs(x - 1300) < 60 and math.abs(y - 700) < 80, true, `beside the frame: {x}, {y}`)
		t.C.move(5, 5) t.settle(1) same(t.find("What it does"), nil, "and goes")
		tip.Disabled = true t.C.move(t.middle(ui)) t.settle(1) same(t.find("Not now") ~= nil, true, "while Disabled")
		tip:Destroy() t.settle(1) same(t.find("Not now"), nil, "Destroy")
		t.C.move(5, 5) t.settle(1) t.C.move(t.middle(ui)) t.settle(1) same(t.find("Not now"), nil, "for good")
		L:AddTooltip("Again", nil, ui)
		L:Unload() t.settle(1)
		same(#t.C.live().connections, 0, "connections left") clean(t)
	end)
	check("library: lines and outlines follow the look", function(t)
		local L = t.Library
		local ui = frame(t, { 100, 100, 200, 120 })
		local a, b = L:AddOutline(ui)
		same(a.ClassName .. b.ClassName, "UIStrokeUIStroke", "AddOutline")
		local holder, outline = L:MakeOutline(ui, 6, 3)
		same(holder.ClassName .. outline.ClassName, "FrameFrame", "MakeOutline")
		local line = L:MakeLine(ui, { Position = t.env.UDim2.fromOffset(0, 30), Size = t.env.UDim2.new(1, 0, 0, 1) })
		near(line.AbsolutePosition.Y, 130, "MakeLine")
		local color = line.BackgroundColor3
		L:SetTheme("Ember") t.settle(2)
		same(line.BackgroundColor3 ~= color, true, "the line") same(a.Color, line.BackgroundColor3, "the outline")
		same(L:MouseIsOverFrame(ui, t.env.Vector2.new(150, 150)), true, "over it") same(L:MouseIsOverFrame(ui, t.env.Vector2.new(50, 150)), false, "beside it")
		clean(t)
	end)

	--------------------------------------------------------------------------------------------- colors
	check("library: a script's own instances follow the look by Obsidian's names", function(t)
		local L = t.Library
		t.window() t.settle(1)
		local ui = frame(t, { 1300, 100, 100, 100 })
		local calls = 0
		L:AddToRegistry(ui, { BackgroundColor3 = "MainColor", BorderColor3 = function() calls += 1 return L.Scheme.AccentColor end })
		L:SetTheme("Ember") t.settle(2)
		same(ui.BackgroundColor3, L.Scheme.MainColor, "MainColor") same(calls > 0, true, "a function")
		L.Registry[ui].BackgroundColor3 = "FontColor"
		L:UpdateColorsUsingRegistry() same(ui.BackgroundColor3, L.Scheme.FontColor, "changed by hand")
		for _, name in { "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor", "RedColor", "DestructiveColor", "DarkColor", "WhiteColor", "Red", "Dark" } do
			L.Registry[ui].BackgroundColor3 = name L:UpdateColorsUsingRegistry()
			same(ui.BackgroundColor3, L.Scheme[name], name)
		end
		L:AddToRegistry(ui, { BackgroundColor3 = "NoSuchColor", BorderColor3 = "AccentColor" }) -- replaces what was there
		L:SetTheme("Frost") t.settle(2)
		same(L.Scheme.AccentColor, ui.BorderColor3, "beside a name nobody knows") same(L.IsLightTheme, true, "IsLightTheme")
		local was = ui.BorderColor3
		L:RemoveFromRegistry(ui) L:SetTheme("Ember") t.settle(2)
		same(ui.BorderColor3, was, "RemoveFromRegistry") same(L.IsLightTheme, false, "dark again")
		clean(t)
	end)
	check("library: colors changed in Scheme are the look after UpdateColorsUsingRegistry", function(t)
		local L, E = t.Library, t.env
		t.window():AddToggle("A", { Default = true }) t.settle(1)
		local red, before = E.Color3.fromRGB(255, 40, 40), L.Scheme.MainColor
		L.Scheme.AccentColor = red
		L:UpdateColorsUsingRegistry()
		same(L.Scheme.AccentColor, red, "kept") same(L.Scheme.MainColor, before, "the rest stays")
		same(L:GetScheme().AccentDeep, red, "the look has it")
		same(L:GetScheme().Accent.R > 0.9 and L:GetScheme().Accent.B < 0.5, true, "and its lighter half")
		local copy = {} for k, v in L.Scheme do copy[k] = v end -- as Obsidian's ThemeManager does it
		copy.BackgroundColor, copy.MainColor, copy.FontColor = E.Color3.fromRGB(10, 40, 20), E.Color3.fromRGB(20, 60, 30), E.Color3.new(1, 1, 1)
		L.Scheme = copy L:UpdateColorsUsingRegistry()
		same(L:GetScheme().PaneMid, E.Color3.fromRGB(10, 40, 20), "a table of its own")
		L:SetTheme("Ember") t.settle(2)
		same(L.Scheme.AccentColor == red, false, "a theme takes over")
		clean(t)
	end)
	check("library: SetFont and SetBackgroundImage", function(t)
		local L, E = t.Library, t.env
		t.window():AddLabel("Words") t.settle(1)
		local label = t.find("Words")
		L:SetFont(E.Enum.Font.Nunito) same(L.FontFamily, "Nunito", "one of its own")
		same(label.FontFace.Family, E.Font.fromEnum(E.Enum.Font.Nunito).Family, "shown")
		L:SetFont(E.Font.fromEnum(E.Enum.Font.Arial)) same(label.FontFace.Family, E.Font.fromEnum(E.Enum.Font.Arial).Family, "any other")
		same(L.Scheme.Font.Family, E.Font.fromEnum(E.Enum.Font.Arial).Family, "Scheme.Font")
		L.Scheme.Font = E.Font.fromEnum(E.Enum.Font.Ubuntu) L:UpdateColorsUsingRegistry() same(L.FontFamily, "Ubuntu", "by Scheme.Font")
		local given
		L.Window.SetBackgroundImage = function(_, image) given = image end
		L:SetBackgroundImage("rbxassetid://9") same(given, "rbxassetid://9", "the window's own call") same(L.Scheme.BackgroundImage, "rbxassetid://9", "Scheme.BackgroundImage")
		clean(t)
	end)

	--------------------------------------------------------------------------------------------- icons
	check("library: an icon module is asked everywhere", function(t)
		local L = t.Library
		same(L:GetIcon("rocket"), nil, "not one of its own") same(L:GetIcon("settings").ImageRectSize.X, 40, "one of its own") same(L:GetIcon("bell").Url ~= "", true, "from its other picture")
		L:SetIconModule(icons(t))
		same(L:GetIcon("rocket").Url, "rbxassetid://777", "GetIcon") same(L:GetIcon("house").ImageRectSize.X, 40, "its own where the module has none")
		same(L:GetCustomIcon(123).Url, "rbxassetid://123", "a number") same(L:GetCustomIcon("rbxassetid://4").Url, "rbxassetid://4", "an id") same(L:GetCustomIcon("rocket").Url, "rbxassetid://777", "a name")
		same(L:GetCustomIcon(nil), nil, "nothing")
		t.Window = L:CreateWindow({ Title = "Test" })
		t.Tab = t.Window:AddTab("Main", "rocket")
		t.Tab:AddLeftGroupbox("Card", "rocket")
		L:Notify({ Title = "Hello", Icon = "rocket" })
		local piece = L:AddDraggableImageButton("rocket")
		t.settle(1)
		local n = 0
		for _, d in L.ScreenGui:GetDescendants() do if d.ClassName == "ImageLabel" and d.Image == "rbxassetid://777" then n += 1 same(d.ImageRectOffset.X, 5, "its place") end end
		same(n, 3, "tab, card and notification") same(piece.IconImage.Image, "rbxassetid://777", "a piece")
		clean(t)
	end)
	check("library: icons as images of a script's own", function(t)
		local L, E = t.Library, t.env
		local ui = frame(t, { 0, 100, 100, 100 })
		local icon = L:CreateIcon(L:GetIcon("house"), { Size = E.UDim2.fromOffset(20, 20), ImageColor3 = "AccentColor", Name = "Shadow", Parent = ui })
		same(icon.ClassName, "ImageLabel", "a label") same(icon.Parent, ui, "Parent") same(icon.ImageColor3, L.Scheme.AccentColor, "a color by name") same(icon.Name, "Shadow", "Name")
		L:SetTheme("Ember") t.settle(2) same(icon.ImageColor3, L.Scheme.AccentColor, "it follows")
		same(L:CreateIcon(nil, nil, true).ClassName, "ImageButton", "a button")
		same(L:ApplyIcon(icon, L:GetCustomIcon(55)), icon, "ApplyIcon returns it") same(icon.Image, "rbxassetid://55", "ApplyIcon")
		L:ApplyIcon(icon, nil) same(icon.Image, "", "no icon")
		clean(t)
	end)

	--------------------------------------------------------------------------------------------- small helpers
	check("library: small helpers", function(t)
		local L, E = t.Library, t.env
		local c = E.Color3.fromRGB(100, 150, 200)
		local h, s, v = c:ToHSV()
		local dh, ds, dv = L:GetDarkerColor(c):ToHSV()
		near(dh * 100, h * 100, "darker hue") near(ds * 100, s * 100, "darker saturation") near(dv * 100, v * 50, "darker")
		local _, ls, lv = L:GetLighterColor(c):ToHSV()
		near(ls * 100, s * 100 - 10, "lighter saturation") near(lv * 100, v * 100 + 10, "lighter")
		near(L:GetBetterColor(c, 5).R * 255, 110, "better")
		same(L:GetKeyString(E.Enum.KeyCode.F), "f", "a letter") same(L:GetKeyString(E.Enum.KeyCode.F1), "F1", "a key with a name") same(L:GetKeyString(E.Enum.UserInputType.MouseButton1), "MouseButton1", "a button")
		local x, y
		t.script(function() x, y = L:GetTextBounds("Some words", L.Scheme.Font, 14) end) t.settle(0.5)
		same(x > 40 and y >= 14, true, `GetTextBounds: {x}, {y}`)
		local given = L:Validate({ A = 1, In = { X = 1 } }, { A = 2, B = 3, In = { X = 2, Y = 4 }, More = { Z = 5 }, "a list" })
		same(`{given.A} {given.B} {given.In.X} {given.In.Y} {given.More.Z} {given[1]}`, "1 3 1 4 5 nil", "Validate")
		same(L:Validate(nil, given), given, "Validate without anything")
		same(L:SafeCallback(function(a, b) return a + b, nil, 7 end, 1, 2), 3, "what a callback returns")
		same(select("#", L:SafeCallback(function() return 1, nil, nil end)), 3, "all of it")
		local got t.script(function() got = L:SafeCallback(function() E.task.wait(1) return 5 end) end) same(got, nil, "while it waits") t.settle(1.5) same(got, 5, "after it") same(L:SafeCallback(nil), nil, "no callback")
		L:SetDPIScale("75%") same(L.DPIScale, 0.75, "a percentage as text") L:SetDPIScale(100) same(L.DPIScale, 1, "a number")
		t.settle(2) clean(t)
	end)
	check("library: NotifyOnError tells the player", function(t)
		t.window() t.settle(1)
		t.Library:SafeCallback(function() error("quiet") end) t.settle(1) same(#t.Library.ActivityLog, 0, "not by itself")
		t.Library.NotifyOnError = true
		t.Library:SafeCallback(function() error("loud") end) t.settle(1) same(t.find("Error") ~= nil, true, "a notification")
	end)
	check("library: fields a script reads, and calls that do nothing here", function(t)
		local L = t.Library
		same(L.ActiveTab, nil, "no tab yet") same(keys(L.Tabs), "", "none")
		t.window() t.Window:AddTab("Second") t.settle(1)
		same(L.ActiveTab, t.Tab, "ActiveTab") same(keys(L.Tabs), "Main Second", "Tabs") same(L.Tabs.Main, t.Tab, "by name")
		same(t.env.typeof(L.TweenInfo), "TweenInfo", "TweenInfo") same(t.env.typeof(L.NotifyTweenInfo), "TweenInfo", "NotifyTweenInfo") same(t.env.typeof(L.WindowAnimationInfo), "TweenInfo", "WindowAnimationInfo")
		L.TweenInfo = 5 same(L.TweenInfo, 5, "set by a script")
		L.Cursor:ChangeIcon("x") L.Cursor:ResetCursor() L:ChangeCursorIconColor(1) L:SetCursor("x") L:UpdateSearch("x") L:UpdateNotificationPositions(true)
		L.Animations.Dropdown = true
		same(L.NoSuchField, nil, "what isn't there") same(L.KeybindFrame ~= nil, true, "KeybindFrame still is")
		local mine = t.env.Instance.new("UIScale") table.insert(L.Scales, mine) L:SetDPIScale(80) same(mine.Scale, 0.8, "a scale of a script's own")
		frame(t, { 0, 0, 10, 10 }, L.Floats)
		L:GiveSignal(t.env.game:GetService("RunService").Heartbeat) -- a signal, not a connection
		gone(t)
		same(L.ActiveTab ~= false, true, "readable after Unload") L:AddDraggableLabel("Late") t.settle(0.2) same(t.C.live().parented, 0, "nothing after Unload")
	end)
end
