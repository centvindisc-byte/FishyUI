-------------------------------------------------------------------------------------------------------
-- Constants
-------------------------------------------------------------------------------------------------------
-- Everything that fades, appears or goes somewhere by itself does it at one of these six paces. What a hand moves runs
-- on springs instead, see Feel. All of them start at full speed, so one that is cut short by another never stalls.
local Motion
do
local function pace(seconds, style) return TweenInfo.new(seconds, Enum.EasingStyle[style], Enum.EasingDirection.Out) end
Motion = {
    Now = pace(0, "Quad"), -- at once, and whatever was on its way there stops
    Press = pace(0.1, "Quad"), -- answers a finger
    Hover = pace(0.18, "Quart"), -- lights up, changes color
    Leave = pace(0.32, "Quart"), -- and goes out again
    Enter = pace(0.26, "Quint"), -- something small appears
    Exit = pace(0.16, "Quad"), -- and goes
    Move = pace(0.4, "Quint"), -- something goes to another place or size
}
-- Players who turn on Reduce Motion in Roblox's own settings see everything at its place at once: springs arrive on
-- the next frame, tweens that move or grow something end where they start, and only colors still fade.
function Motion.Look() -- asked for whenever the menu opens
    local ok, less = pcall(function() return GuiService.ReducedMotionEnabled end)
    Motion.Less = ok and less == true
end
Motion.Look()
end

-- Makes the parts of a window: Tabs, Pill, Search, Dialog, Customize and the KeybindFrame. Each is in its own file.
local Build = {}

local L = {
    ViewportFill = 0.94,
    MinWindow = Vector2.new(600, 400),
    PhoneUnder = 720, -- a touch screen whose short side is less has the phone's layout
    FooterHeight = 28,
    ResizeGrip = 18,
    HeaderButton = 32,
    SliceBaseRadius = 18, -- GlassEdge / GlassGlow textures are authored for an 18px corner
    GlowRingInset = 28, -- GlassGlow's hollow centre starts this far in (at SliceScale 1)

    SidebarWidth = 208,
    SidebarInset = 12,
    SidebarPad = 4, -- how far the list of tabs reaches past them, so it never cuts the outline of the open one
    BrandHeight = 56,
    TabHeight = 32, -- 38 for a finger, see CreateWindow
    TabGap = 2,
    TabRadius = 9,
    IconX = 12,
    IconSize = 16,
    SubHeight = 25, -- 28 for a finger
    DrawerPadTop = 2,
    DrawerPadBottom = 4,
    BeadHeight = 14,
    GroupHeight = 17, -- the heading of a group of tabs
    GroupLine = 9, -- the line in its place where there is no room for words
    SearchHeight = 30, -- the search above the tabs; 36 for a finger

    DragHold = 0.22, -- how long a finger holds a tab to pick it up; a mouse only pulls
    DragSlop = 8, -- how far
    LiftScale = 1.03,

    PageHeaderHeight = 60,
    PagePadding = 14,
    ColumnGap = 12,
    CardPadding = 12,
    CardRadius = 12,
    ElementGap = 8,
    RowHeight = 30, -- of everything that takes one line in a card, so their middles are evenly apart

    Grip = 72, -- how much of a header stays on the screen, to drag the window back by
    TapSlop = 6,
    PingGood = 100,
    PingFair = 200,
}
L.RailX = L.IconX + L.IconSize / 2 -- the middle of a tab's icon
L.LabelX = L.IconX + L.IconSize + 12 -- where names start: a tab's, and those of its cards under it

-- How the controls move. Everything a hand holds is on the pointer; what springs does so at one of four paces. What a
-- hand sets down stops where it is; what comes by itself, like a list or the window, runs a hair past its place and
-- settles, as a drop does.
local Feel = {
    Grip = 1400, -- what is taken hold of comes to the hand
    Quick = 900, -- a press, a soft end
    Move = 520, -- a knob, a tab, a card going to its place
    Glide = 150, -- the window
    Give = 0.9, -- their damping
    Drop = 0.76, -- and that of what comes by itself: 2.5 percent past its place
}

local Springs = {
    TabLens = { Height = L.TabHeight, MaxStretch = 30, StretchPerSpeed = 0.055, Squash = 6, PressX = 4, PressY = 2, FlareRest = 0.62, FlarePeak = 0.24 },
    Bead = { Height = L.BeadHeight, MaxStretch = 9, StretchPerSpeed = 0.035, Squash = 1, PressX = 0, PressY = 0 },
    Slot = { Height = L.TabHeight, MaxStretch = 12, StretchPerSpeed = 0.04, Squash = 3, PressX = 0, PressY = 0 },
    ListLens = { Height = 28, MaxStretch = 10, StretchPerSpeed = 0.03, Squash = 3, PressX = 0, PressY = 0 },
}

-------------------------------------------------------------------------------------------------------
-- Library
-------------------------------------------------------------------------------------------------------
local Library = {
    LocalPlayer = Players.LocalPlayer,
    IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    ScreenGui = nil,
    Window = nil,
    KeybindFrame = nil,

    Toggled = false,
    Unloaded = false,

    Options = {},
    Toggles = {},
    Labels = {},
    Buttons = {},
    DependencyBoxes = {},
    Signals = {},
    UnloadSignals = {},

    -- Lucide icon name -> image. Names that aren't mapped fall back to a small ring.
    Icons = {},

    Themes = Themes,
    ThemeOrder = Looks.Order,
    Theme = Looks.DEFAULT_NAME,
    StartTheme = Looks.START,
    Language = "en", -- the interface is in English; scripts may still read this
    FontFamily = "Gotham",
    AccentGradient = nil, -- the ColorSequence a script last gave SetAccentGradient
    Registry = {}, -- instance -> { property = token name | function }

    ActivityLog = {}, -- newest-first { time, title }
    ActivityListeners = {},

    CornerRadius = 14,
    DPIScale = 1,
    NotifySide = "Right",
    -- Custom cursors are gone. These stay so scripts written for them still run; Cursor is in 26_extras.
    ShowCustomCursor = true,
    CursorStyles = { "Default" },
    ForceCheckbox = false,
    ShowToggleFrameInKeybinds = true,
    ToggleKeybind = Enum.KeyCode.RightControl,

    Scheme = { BackgroundImage = "" }, -- the look in Obsidian's names, kept up to date by syncScheme
}

-- What Obsidian's names for colors are here. A script may bind its own instances to them, by AddToRegistry.
Looks.Scheme = {
    BackgroundColor = "PaneMid", MainColor = "PaneTop", AccentColor = "AccentDeep", FontColor = "TextPrimary", RedColor = "Danger", DarkColor = "PaneBottom",
    OutlineColor = function() return Glass.PaneTop:Lerp(Glass.AccentDeep, 0.35) end,
    DestructiveColor = function() return Glass.Danger end,
    WhiteColor = function() return Color3.new(1, 1, 1) end,
    Red = "Danger", Dark = "PaneBottom", -- what they once were called
    Font = function() return Fonts.Bold end,
}
Looks.Synced = {} -- what syncScheme last wrote there

-------------------------------------------------------------------------------------------------------
-- Helpers
-------------------------------------------------------------------------------------------------------
-- What everything starts from: no border, a button without words that is lit by its own plate, and bare words.
local New
do
local Blank = {
    TextButton = { Text = "", AutoButtonColor = false },
    TextLabel = { BackgroundTransparency = 1, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd },
}
for _, class in ipairs({ "Frame", "TextButton", "ImageLabel", "TextLabel", "TextBox", "ScrollingFrame" }) do
    local blank = Instance.new(class)
    blank.BorderSizePixel = 0
    for k, v in pairs(Blank[class] or {}) do blank[k] = v end
    Blank[class] = blank
end
function New(class, props, parent)
    local inst = Blank[class] and Blank[class]:Clone() or Instance.new(class)
    for k, v in pairs(props) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end
end

local MOVES = { Position = true, Size = true, Rotation = true, Scale = true, Offset = true, CanvasPosition = true }
local function Tween(inst, info, goal)
    if Motion.Less then
        for property in pairs(goal) do
            if MOVES[property] then info = Motion.Now end
        end
    end
    local t = TweenService:Create(inst, info, goal)
    t:Play()
    return t
end

local function Corner(parent, radius)
    return New("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

-- The room `parent` keeps free inside itself, in pixels.
local function Pad(parent, left, top, right, bottom)
    return New("UIPadding", {
        PaddingLeft = UDim.new(0, left), PaddingTop = UDim.new(0, top or 0), PaddingRight = UDim.new(0, right or 0), PaddingBottom = UDim.new(0, bottom or 0),
    }, parent)
end

-- Shape: the corners, line widths and slider height a player can change in the Customize editor. Each
-- bound instance has one function that reads the setting; they only run when a shape setting moves.
local Shape = { Bound = {}, Corners = {} }

function Shape.Get(key, default) return Looks.Current.set[key] or default end

function Shape.Bind(inst, apply)
    Shape.Bound[inst] = apply
    apply(inst)
    return inst
end

-- A corner of `radius` at the setting's default, growing and shrinking with it.
function Shape.Corner(parent, radius, key, default)
    local id = key .. radius
    local apply = Shape.Corners[id]
    if not apply then
        apply = function(corner) corner.CornerRadius = UDim.new(0, math.floor(radius * Shape.Get(key, default) / default + 0.5)) end
        Shape.Corners[id] = apply
    end
    return Shape.Bind(New("UICorner", {}, parent), apply)
end

do
local function borderWidth(stroke) stroke.Thickness = Shape.Get("Border", 1) end
function Shape.Border(parent, transparency)
    local stroke = New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = transparency }, parent)
    Shape.Bound[stroke] = borderWidth
    if Shape.Get("Border", 1) ~= 1 then borderWidth(stroke) end -- a new one is 1 already
    return stroke
end
end

-- Text grows and shrinks with the look too. `Sized` holds the size each label was designed at.
local Sized = {}
local function textScale() return Shape.Get("TextSize", 100) / 100 end
local function sized(inst)
    local size = inst.TextSize
    Sized[inst] = size
    if textScale() ~= 1 then inst.TextSize = size * textScale() end
    return inst
end

function Shape.Apply()
    local scale = textScale()
    for inst, size in pairs(Sized) do
        if inst.Parent == nil then Sized[inst] = nil else inst.TextSize = size * scale end
    end
    for inst, apply in pairs(Shape.Bound) do
        if inst.Parent == nil then Shape.Bound[inst] = nil else apply(inst) end
    end
end

-- Declared here, defined in 09_sound.lua. The files are concatenated in name order, so materials and
-- elements built before that point would otherwise compile their calls as a nil global.
local playSound

local function resolveToken(source)
    if typeof(source) == "function" then return source() end
    local value = Glass[source]
    if value == nil and Looks.Scheme[source] then return resolveToken(Looks.Scheme[source]) end
    return value
end

-- For something made of several pieces that has to fade as one: `items` holds { instance, transparency property,
-- the token or number it has at full strength, else what it is bound to or is now }. Returns fade(strength, tweenInfo).
local function Fader(items)
    for _, item in ipairs(items) do
        local bound = Library.Registry[item[1]]
        item[3] = item[3] or bound and bound[item[2]] or item[1][item[2]]
    end
    return function(strength, info)
        for _, item in ipairs(items) do
            local full = item[3]
            if typeof(full) ~= "number" then full = resolveToken(full) end
            local value = 1 - (1 - full) * strength
            if item[4] then item[4]:Cancel() end
            item[4] = info and Tween(item[1], info, { [item[2]] = value })
            if not info then item[1][item[2]] = value end
        end
    end
end

-- What belongs to one tab. While the tab is closed a repaint only marks it stale, and it catches up in one go
-- when it opens. Whatever is bound while `themeScope` is set belongs to that scope.
local themeScope = nil -- { hidden = bool, stale = bool, Members = { instance -> bound } }
local Loose = { Members = {} } -- whatever belongs to no tab
local ThemeScopes = { Loose }
local function newThemeScope(hidden)
    local scope = { hidden = hidden, stale = false, Members = {} }
    table.insert(ThemeScopes, scope)
    return scope
end
-- A script that puts an instance in the registry by hand is followed like the library's own.
setmetatable(Library.Registry, { __newindex = function(registry, inst, bound)
    rawset(registry, inst, bound)
    Loose.Members[inst] = bound
end })

local Themed, forget, pruneRegistry, applyTheme, freshenScope
do
-- The value the registry last wrote to each bound property. Every property write crosses into the engine
-- and costs the same whether or not the value is new, and most of what a palette edit or a theme morph
-- frame would write is unchanged (fonts, the tokens two themes share), so repaints check here first.
local ThemeWritten = setmetatable({}, { __index = function(all, inst)
    local written = {}
    all[inst] = written
    return written
end })

local ThemeScopeOf = {} -- instance -> scope
function forget(inst)
    local scope = ThemeScopeOf[inst] or Loose
    scope.Members[inst], ThemeScopeOf[inst], ThemeWritten[inst], Library.Registry[inst] = nil, nil, nil, nil
end

-- Destroyed instances are only pruned when the registry is walked, and some UI is rebuilt constantly
-- (notifications, dropdown rows, popups), so without a periodic sweep the registry grows for the whole
-- session holding every destroyed instance alive. The sweep is deferred so it never runs while a popup
-- that is still being built (and so not yet parented) is half-registered.
local registryAdds = 0 -- since the last sweep; below 0 while one is due

function pruneRegistry()
    for inst in pairs(Library.Registry) do
        if inst.Parent == nil then forget(inst) end
    end
    for inst in pairs(Shape.Bound) do
        if inst.Parent == nil then Shape.Bound[inst] = nil end
    end
    for inst in pairs(Sized) do
        if inst.Parent == nil then Sized[inst] = nil end
    end
end

-- Binds instance properties to the live palette. Each property maps to a token name, or to a function
-- for values that also depend on state (the active tab's label, a toggle that is on, ...).
-- The registry keeps strong references: Roblox can collect the Lua proxy of an instance that is still on
-- screen, which would silently drop it from a weak table. Destroyed instances are pruned instead.
function Themed(inst, props)
    local bound, written = Library.Registry[inst], ThemeWritten[inst]
    if not bound then
        bound = {}
        rawset(Library.Registry, inst, bound)
        ThemeScopeOf[inst] = themeScope
        local scope = themeScope or Loose
        scope.Members[inst] = bound
        registryAdds += 1
        if registryAdds >= 1000 then
            registryAdds = -math.huge
            task.defer(function()
                registryAdds = 0
                if not Library.Unloaded then pruneRegistry() end
            end)
        end
    end
    for property, source in pairs(props) do
        local value = resolveToken(source)
        bound[property] = source
        written[property] = value
        inst[property] = value
    end
    return inst
end

-- `changedOnly` is for repaints that run often: a palette drag or each frame of a theme morph. It skips
-- properties whose bound value is what was last written, and skips the destroyed-instance check (a write
-- to a destroyed instance is harmless; the sweep and full repaints prune them). A full repaint writes
-- every bound property of everything but closed tabs, which do the same when they open. `noTabs` leaves the
-- open tab out as well, for the in-between frames of a morph while the window is hidden.
--
-- `worked` holds what this repaint has found out so far of the values that many instances share: the same gradient is
-- on every slider, and the same font on every word. Only functions that said so by Looks.Shared are in there, which
-- look at nothing but the look itself; one that asks a control, or a script's own, is asked for each instance.
local Shared = {}
function Looks.Shared(source)
    Shared[source] = true
    return source
end

local function repaint(inst, bound, changedOnly, worked)
    if not changedOnly and inst.Parent == nil then
        return forget(inst) -- closed popups and destroyed rows
    end
    local written = ThemeWritten[inst]
    for property, source in pairs(bound) do
        local value
        if Shared[source] then
            value = worked[source]
            if value == nil then
                value = source()
                worked[source] = value
            end
        else
            value = resolveToken(source)
        end
        -- A gradient's angle belongs to the look alone, so it is never written twice.
        -- A script may have bound one to something the look doesn't have.
        if value ~= nil and (written[property] ~= value or not (changedOnly or property == "Rotation")) then
            written[property] = value
            inst[property] = value
        end
    end
end

-- `skip` is a set of instances nobody can see right now; whoever passes it paints them later.
function applyTheme(changedOnly, noTabs, skip)
    local worked = {}
    for _, scope in ipairs(ThemeScopes) do
        if scope.hidden or (noTabs and scope ~= Loose) then
            scope.stale = true
        else
            for inst, bound in pairs(scope.Members) do
                if not (skip and skip[inst]) then repaint(inst, bound, changedOnly, worked) end
            end
        end
    end
end

-- A tab opened: anything that changed while it was closed is painted before it is seen.
function freshenScope(scope)
    if not scope.stale then return end
    scope.stale = false
    local worked = {}
    for inst, bound in pairs(scope.Members) do repaint(inst, bound, false, worked) end
end

function Looks.Forget() -- on unload
    for _, all in ipairs({ Library.Registry, ThemeWritten, ThemeScopeOf, ThemeScopes, Loose.Members, Shape.Bound, Sized }) do table.clear(all) end
end
end

-- What nobody can see of a window: the part of the open page well above or below what shows, and the lists of the
-- closed tabs. `applyTheme` skips it on the in-between frames of a change, so a long page costs no more than a
-- short one then. Returns a function that gives the set, or nil once another tab opens or the page is scrolled on.
function Looks.OutOfSight(window)
    local tab = window.ActiveTab
    local scroller = tab and rawget(tab, "Scroller")
    if not scroller then return function() return nil end end
    local skip = {}
    local at, room = scroller.CanvasPosition.Y, scroller.AbsoluteSize.Y
    local top = scroller.AbsolutePosition.Y - room / 2
    for inst in pairs(tab.Host.Scope.Members) do
        local seen = inst
        while seen and not seen:IsA("GuiObject") do seen = seen.Parent end
        if seen then
            local y = seen.AbsolutePosition.Y
            if y > top + room * 2 or y + seen.AbsoluteSize.Y < top then skip[inst] = true end
        end
    end
    for _, other in ipairs(window.Tabs) do
        if other ~= tab and not other.Open and other.Drawer.Size.Y.Offset == 0 then
            for _, inst in ipairs(other.Drawer:GetDescendants()) do skip[inst] = true end
        end
    end
    return function()
        if skip and (window.ActiveTab ~= tab or math.abs(scroller.CanvasPosition.Y - at) > room / 4) then skip = nil end
        return skip
    end
end

-- A write-through cache for properties that a single renderer owns. Per-frame renderers push the same
-- value most frames (a settled fade, a resting bar); this drops the writes that would change
-- nothing. Only use it where nothing else ever sets that property, or the cache would go stale.
local function PropertyCache()
    local last = {}
    return function(inst, property, value)
        local seen = last[inst]
        if not seen then
            seen = {}
            last[inst] = seen
        elseif seen[property] == value then
            return
        end
        seen[property] = value
        inst[property] = value
    end
end

-- The gradient of the accent fills: the part's own paint, else the accent's, else the theme's two colours.
local accentSequence
do
local deep, accent, sequence -- the last one, which every lit switch and slider asks for again
accentSequence = Looks.Shared(function()
    local paint = Looks.Painted.Accent
    if paint then return paint.Sequence end
    if deep ~= Glass.AccentDeep or accent ~= Glass.Accent then
        deep, accent = Glass.AccentDeep, Glass.Accent
        sequence = ColorSequence.new(deep, accent)
    end
    return sequence
end)
end
local function toggleSequence()
    local paint = Looks.Painted.Toggles
    return paint and paint.Sequence or accentSequence()
end
local function sliderSequence()
    local paint = Looks.Painted.Sliders
    return paint and paint.Sequence or accentSequence()
end

-- A painted surface's gradient and its direction, or what the surface has when nobody painted it.
Looks.PLAIN = ColorSequence.new(Color3.new(1, 1, 1))
local paintBindings = {}
local function paintBinding(part, rotation, color)
    local id = part .. rotation .. (color and "+" or "") -- a part has one color of its own
    local binding = paintBindings[id]
    if binding then return binding end
    binding = {
        Color = Looks.Shared(function()
            local paint = Looks.Painted[part]
            if paint then return paint.Sequence end
            return color and color() or Looks.PLAIN
        end),
        Rotation = Looks.Shared(function()
            local paint = Looks.Painted[part]
            return paint and paint.Angle or rotation
        end),
    }
    paintBindings[id] = binding
    return binding
end

-- A short line for the activity log, which scripts can read or listen to. Notifications feed it too.
function Library:Log(title)
    table.insert(self.ActivityLog, 1, { time = os.date("%H:%M:%S"), title = tostring(title) })
    while #self.ActivityLog > 20 do table.remove(self.ActivityLog) end
    for _, listener in ipairs(self.ActivityListeners) do
        self:SafeCallback(listener)
    end
end

local function syncScheme()
    for name, source in pairs(Looks.Scheme) do
        local value = resolveToken(source)
        Library.Scheme[name], Looks.Synced[name] = value, value
    end
end
syncScheme()

-- A label is bound to the font role it was built with, so a later font change reaches it.
local FONT_BOUND = {
    Bold = { FontFace = Looks.Shared(function() return Fonts.Bold end) },
    Medium = { FontFace = Looks.Shared(function() return Fonts.Medium end) },
    Mono = { FontFace = Looks.Shared(function() return Fonts.Mono end) },
}

-- `fixed` keeps a label at its own size whatever the look says, for places with no room to give.
local function Text(parent, props, fixed)
    local label = New("TextLabel", {})
    for k, v in pairs(props) do
        if k ~= "FontFace" then label[k] = v end
    end
    local font = props.FontFace
    Themed(label, FONT_BOUND[if font == FONT_MONO then "Mono" elseif font == FONT_MEDIUM then "Medium" else "Bold"])
    if not fixed then sized(label) end
    label.Parent = parent
    return label
end

-- How wide a text comes out at a design size. The engine only measures its older fonts at once, so this
-- measures Gotham and leaves the room the look's own font, weight and size may need on top.
-- What it measured it keeps: a card that is resized asks for the same names on every frame, and so does a list each
-- time it opens. Not in the first seconds, when the engine may still be loading the font.
local textWidth
do
local known, count, from = {}, 0, os.clock() + 5
function textWidth(text, size, font)
    local id = text .. "\0" .. size .. font.Name
    local width = known[id]
    if not width then
        width = TextService:GetTextSize(text, size, font, Vector2.new(4000, 200)).X
        if os.clock() > from then
            if count >= 2000 then known, count = {}, 0 end
            known[id] = width
            count += 1
        end
    end
    return math.ceil(width * textScale() * Fonts.Room)
end
end
-- And how high, wrapped to `width`.
local function textHeight(text, size, width)
    return math.ceil(TextService:GetTextSize(text, size * textScale(), Enum.Font.GothamMedium, Vector2.new(width / Fonts.Room, 4000)).Y)
end

local function merge(defaults, overrides)
    local out = table.clone(defaults)
    for k, v in pairs(overrides or {}) do out[k] = v end
    return out
end

local function viewportSize()
    local cam = Workspace.CurrentCamera
    return cam and cam.ViewportSize or Vector2.new(1280, 720)
end

-- The part of the screen the menu may use: all of it, less a phone's notch and home bar. Kept until the screen
-- changes: read back after a write, it makes the engine lay the whole window out again on the spot.
local screenKnown, topKnown
local function screenArea()
    if screenKnown then return screenKnown end
    local gui = Library.ScreenGui
    local size = gui and gui.Parent and gui.AbsoluteSize
    if size and size.X > 0 then
        screenKnown = size
        return size
    end
    return viewportSize()
end

-- How large the menu is drawn. SetDPIScale decides. Until it is called that is 1, but more on a screen so fine that 1
-- would be tiny (4K without the scaling of Windows, which Roblox follows by itself), and a little more on a tablet, for
-- the finger. A window whose size the script gave stays at that size.
function Looks.Scale()
    if Looks.ScaleSet or Looks.SizeSet or Library.DPIScale ~= 1 then return Library.DPIScale end
    local screen = viewportSize()
    if Library.IsMobile then return math.min(screen.X, screen.Y) < L.PhoneUnder and 1 or 1.15 end
    return math.clamp(math.floor(math.min(screen.X / 2560, screen.Y / 1440) * 4 + 0.5) / 4, 1, 2)
end

-- What stands beside the menu (pill, notifications, keybind list) follows its scale, as far as the screen has room for
-- something this big. A phone's menu fills the screen already, so there nothing grows past 100 percent.
function Looks.ScaleFor(width, height)
    local screen = screenArea()
    return math.min(Looks.Scale(), Library.IsMobile and 1 or math.max(1, math.min(screen.X / width, screen.Y / height)))
end

-- Where that part starts below Roblox's own top bar, measured inside the gui.
local function screenTop()
    local gui = Library.ScreenGui
    if not (gui and gui.Parent) then return GuiService:GetGuiInset().Y end
    topKnown = topKnown or math.max(0, -gui.AbsolutePosition.Y)
    return topKnown
end

local function resolveIcon(icon)
    if typeof(icon) == "number" then return "rbxassetid://" .. icon end
    if typeof(icon) == "string" then
        if icon:match("^%w+://") then return icon end
        if tonumber(icon) then return "rbxassetid://" .. icon end
        return Library.Icons[icon]
    end
    return nil
end

local function resolveKeyCode(bind)
    if typeof(bind) == "EnumItem" then return bind end
    local name = bind
    if typeof(bind) == "table" then name = (not bind._held or bind._held()) and bind.Value end
    if typeof(name) == "string" then
        local ok, key = pcall(function() return Enum.KeyCode[name] end)
        if ok then return key end
    end
    return nil
end

local keyDisplayName
do
local KEY_SHORT_NAMES = {
    LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl",
    LeftAlt = "LAlt", RightAlt = "RAlt", LeftSuper = "LCmd", RightSuper = "RCmd", Return = "Enter",
    Backspace = "Back", CapsLock = "Caps", Escape = "Esc", PageUp = "PgUp", PageDown = "PgDn",
    MB1 = "MB1", MB2 = "MB2", MB3 = "MB3",
    Zero = "0", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
}
function keyDisplayName(name)
    if not name or name == "" or name == "None" then return "None" end
    return KEY_SHORT_NAMES[name] or name
end
end

local function isPointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

-- Follows the finger or the mouse button that `input` is until it is let go or taken away: onMove(position), then
-- onEnd(speed, cancelled). `speed` is what it was let go at, in screen pixels a second: how far it came in its last
-- tenth of a second, or nothing where it had stopped first. Another finger, on the stick or the camera, moves nothing.
local Following = {}
local function follow(input, onMove, onEnd)
    local touch = input.UserInputType == Enum.UserInputType.Touch
    local times, places = { os.clock() }, { input.Position }
    local moved, ended
    local function stop()
        moved:Disconnect()
        ended:Disconnect()
        Following[stop] = nil
    end
    Following[stop] = true
    moved = UserInputService.InputChanged:Connect(function(change)
        local kind = change.UserInputType
        if kind ~= Enum.UserInputType.MouseMovement and kind ~= Enum.UserInputType.Touch or touch and change ~= input then return end
        local count = #times
        if count >= 64 then -- a long drag keeps only its end
            times, places, count = table.move(times, 33, count, 1, {}), table.move(places, 33, count, 1, {}), count - 32
        end
        times[count + 1], places[count + 1] = os.clock(), change.Position
        onMove(change.Position)
    end)
    ended = input.Changed:Connect(function()
        local state = input.UserInputState
        if state ~= Enum.UserInputState.End and state ~= Enum.UserInputState.Cancel then return end
        stop()
        if not onEnd then return end
        local now, first, last, speed = os.clock(), 1, #times, Vector2.zero
        while first < last and now - times[first] > 0.1 do first += 1 end
        local span = times[last] - times[first]
        if state == Enum.UserInputState.End and now - times[last] < 0.05 and span > 0.005 then
            local way = places[last] - places[first]
            speed = Vector2.new(way.X, way.Y) / span
        end
        onEnd(speed, state == Enum.UserInputState.Cancel)
    end)
end

-- Drags on a region, told as fractions of its size. `onStart` can turn a press down with false, or say where the
-- thing is that is being taken hold of: touched close enough, it keeps its distance to the pointer instead of jumping.
-- `edge`: how many pixels at each end of the region its handle never gets into.
local function gesture(region, onStart, onMove, onEnd, edge)
    edge = edge or 0
    region.InputBegan:Connect(function(input)
        if not isPointer(input) then return end
        local grabX, grabY = 0, 0
        local function at(position)
            local topLeft, size = region.AbsolutePosition, region.AbsoluteSize
            local inset = edge * size.Y / math.max(1, region.Size.Y.Offset) -- the menu's own scale
            return math.clamp((position.X - grabX - topLeft.X - inset) / math.max(1, size.X - inset * 2), 0, 1),
                math.clamp((position.Y - grabY - topLeft.Y - inset) / math.max(1, size.Y - inset * 2), 0, 1)
        end
        local x, y = at(input.Position)
        local heldX, heldY = onStart(x, y)
        if heldX == false then return end
        if heldX then
            local size = region.AbsoluteSize
            local offX, offY = (x - heldX) * size.X, heldY and (y - heldY) * size.Y or 0
            if math.abs(offX) < 14 and math.abs(offY) < 14 then grabX, grabY = offX, offY else onMove(x, y) end
        end
        follow(input, function(position) onMove(at(position)) end, onEnd)
    end)
end

local function mountGui(gui)
    if Library.Unloaded then return end -- a script started over before it got to its window
    local candidates = {}
    -- Studio edit mode has no executor and no LocalPlayer: under StarterGui it renders in the viewport.
    if RunService:IsStudio() and not RunService:IsRunning() then
        table.insert(candidates, service("StarterGui"))
    else
        if typeof(gethui) == "function" then
            local ok, hui = pcall(gethui)
            if ok and typeof(hui) == "Instance" then table.insert(candidates, hui) end
        end
        table.insert(candidates, service("CoreGui"))
        if Players.LocalPlayer then
            table.insert(candidates, Players.LocalPlayer:WaitForChild("PlayerGui"))
        end
    end
    for _, parent in ipairs(candidates) do
        if pcall(function() gui.Parent = parent end) and gui.Parent == parent then return end
    end
end

function Library:GiveSignal(connection)
    if self.Unloaded then connection:Disconnect() else table.insert(self.Signals, connection) end
    return connection
end

-- Runs a script's function and returns what it returned. Where that waits, this does: scripts count on it that what
-- they call comes back after their callbacks are through. What the library does for the player calls it in a thread of
-- its own, which nothing else depends on.
function Library:SafeCallback(callback, ...)
    if typeof(callback) ~= "function" then return end
    local result = table.pack(pcall(callback, ...))
    if result[1] then return table.unpack(result, 2, result.n) end
    warn("[FishyUI] callback error: " .. tostring(result[2]))
    if Library.NotifyOnError then Library:Notify({ Title = "Error", Description = tostring(result[2]), Type = "Error" }) end
end

-------------------------------------------------------------------------------------------------------
-- Animator
--
-- One RenderStepped drives every spring in the library: it runs after the frame's input and right before the
-- frame is drawn, so what a finger did shows in the same frame. Objects join with Animator.Wake and leave on
-- their own once :Step(dt) reports they have come to rest, so idle UI costs nothing.
--
-- Animator.Solve works out where a spring is after any stretch of time, exactly. An object that moves by it alone
-- is `Whole`: it takes one step a frame, and its motion is the same at 30 frames a second, at 240 and across a
-- frame that was dropped. Any other object gets the frame split into small substeps. Either draws once a frame,
-- in :Render().
-------------------------------------------------------------------------------------------------------
local Animator = { active = {}, pending = {}, stepping = false, connection = nil, frame = 0 }

-- A damped spring `dt` seconds on: its value and its velocity. `give` is the damping ratio; 1 never overshoots.
function Animator.Solve(value, velocity, target, stiffness, give, dt)
    if Motion.Less then return target, 0 end
    local rate, off = math.sqrt(stiffness), value - target
    local fade = math.exp(-rate * give * dt)
    if give >= 1 then
        local lean = velocity + rate * off
        return target + (off + lean * dt) * fade, (velocity - rate * lean * dt) * fade
    end
    local swing, decay = rate * math.sqrt(1 - give * give), rate * give
    local sin, cos = math.sin(swing * dt), math.cos(swing * dt)
    local lean = (velocity + decay * off) / swing
    return target + (off * cos + lean * sin) * fade, (velocity * cos - (decay * lean + swing * off) * sin) * fade
end

function Animator.Wake(object)
    if Library.Unloaded then return end
    if Animator.stepping then
        object.Again = true -- for the next frame, also when it falls asleep in this one
        table.insert(Animator.pending, object)
    elseif not object.Awake then
        object.Awake = true
        table.insert(Animator.active, object)
    end
    if Animator.connection then return end
    Animator.connection = RunService.RenderStepped:Connect(function(whole)
        whole = math.min(whole, 0.25)
        local dt = math.min(whole, 1 / 20)
        local steps = math.max(1, math.ceil(dt * 240))
        local step = dt / steps
        Animator.frame += 1
        Animator.stepping = true
        -- In the order they woke up, and those that follow another one (`Late`) after all the rest: what they follow has
        -- been moved by then, so the two never come a frame apart.
        for pass = 1, 2 do
            for _, object in ipairs(Animator.active) do
                if (object.Late == true) == (pass == 2) then
                    local moving = false
                    if object.Whole then
                        moving = object:Step(whole)
                    else
                        for _ = 1, steps do
                            moving = object:Step(step)
                            if not moving then break end
                        end
                    end
                    if object.Render then object:Render() end
                    object.Awake = moving
                end
            end
        end
        Animator.stepping = false
        local awake = {}
        for _, object in ipairs(Animator.active) do
            if object.Awake then table.insert(awake, object) end
        end
        for _, object in ipairs(Animator.pending) do
            if object.Again and not object.Awake then
                object.Awake = true
                table.insert(awake, object)
            end
            object.Again = nil
        end
        Animator.active = awake
        table.clear(Animator.pending)
        if #awake == 0 then Animator.Stop() end
    end)
end

function Animator.Stop()
    if Animator.connection then Animator.connection:Disconnect() end
    Animator.connection = nil
    table.clear(Animator.active)
    table.clear(Animator.pending)
end

-- A 1D spring rendered through `onStep(value, velocity)`. `epsilon` is the rest tolerance in value units.
local function Spring(stiffness, dampingRatio, value, onStep, epsilon)
    epsilon = epsilon or 0.01
    local spring = { value = value, velocity = 0, target = value, Whole = true }

    function spring:Step(dt)
        self.value, self.velocity = Animator.Solve(self.value, self.velocity, self.target, stiffness, dampingRatio, dt)
        if math.abs(self.target - self.value) < epsilon and math.abs(self.velocity) < epsilon * 10 then
            self.value, self.velocity = self.target, 0
            return false
        end
        return true
    end

    function spring:Render()
        onStep(self.value, self.velocity)
    end

    function spring:Set(target)
        -- Already resting there (a press released over and over, a value sent again): waking
        -- would only redraw what is already on screen.
        if target == self.target and self.value == target and self.velocity == 0 then return end
        self.target = target
        Animator.Wake(self)
    end

    function spring:Snap(target)
        self.value, self.target, self.velocity = target, target, 0
        onStep(target, 0)
    end

    function spring:Stop() -- where it is
        self.Step, self.Render = function() return false end, nil
    end

    onStep(value, 0)
    return spring
end
