-------------------------------------------------------------------------------------------------------
-- Symbols: every icon, and the row of pixels a notification counts down with.
-- One picture (tools/art/icons.py builds it) of 188 Lucide icons, whose licences are in LICENSE-LUCIDE. It is written
-- next to the pixel sheet, and each icon is a part of it.
-------------------------------------------------------------------------------------------------------
local TIMER_CELLS, TIMER_CELL, findIcon, Symbol, FoldMark, CheckMark, PixelTimer
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local ICONS_PNG = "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"
Looks.ICON_CELL = 40 -- an icon's side in the picture
local ICONS_A_ROW, ICONS_HIGH = 16, 480
TIMER_CELLS, TIMER_CELL = 27, 10

-- In the order of the picture.
local ICON_NAMES = "house sprout scroll hexagon globe user settings swords eye crosshair zap coins shopping-bag gift map-pin gauge "
    .. "timer bug sparkles activity shield wrench palette gamepad-2 keyboard check triangle-alert circle-x bell info search grip "
    .. "chevron-down chevron-up fish leaf trees carrot apple flower-2 egg paw-print bone cat dog bird rabbit turtle "
    .. "feather worm cloud sun moon snowflake flame droplet wind mountain waves tent-tree anchor ship plane rocket "
    .. "car train-front gem crown trophy medal star heart skull ghost sword axe pickaxe hammer bomb target "
    .. "radar scan key lock lock-open eye-off users user-plus bot brain cpu server database wifi battery plug "
    .. "power terminal code folder save download upload copy clipboard-list trash-2 pencil link image camera video music "
    .. "volume-2 mic message-circle mail phone send calendar clock hourglass history refresh-cw repeat play pause square skip-forward "
    .. "plus minus x circle-check circle-help list layers layout-dashboard layout-grid package backpack briefcase wallet banknote piggy-bank shopping-cart "
    .. "store tag percent chart-line trending-up sliders-horizontal toggle-right mouse-pointer-click move maximize footprints person-standing dumbbell hand magnet flask-conical "
    .. "wand-sparkles dices puzzle book-open ticket party-popper utensils candy flag compass route castle door-open bed lightbulb infinity "
    .. "hash type monitor smartphone shirt heart-pulse pill shield-check ban log-out text-cursor-input square-stack "
-- What something is about, by the words in its name: an icon, then how those words begin; one with a dot is a whole word.
-- The first that fits wins, so the narrower ones come first.
local ICON_WORDS = "fish fish angl bait,egg egg hatch incubat easter,type text font label typograph,eye-off hide stealth invisib,"
    .. "eye esp visual render wallhack see. cham xray,target hitbox trigger,"
    .. "crosshair aim target silent gun weapon shoot,sprout farm garden plant grow harvest seed crop autofarm planter,"
    .. "swords combat fight kill boss mob pvp battle raid enem attack,sword sword melee blade katana slash,"
    .. "skull skull death dead die.,ghost ghost spirit halloween haunt noclip,bomb bomb grenade nuke tnt,"
    .. "hexagon hive honey,bug bee insect debug,paw-print pet animal creature mount,cat cat. cats kitten,"
    .. "dog dog. dogs puppy,bird bird chicken duck,rabbit rabbit bunny,turtle turtle,worm worm,bone bone fossil,"
    .. "feather wing feather,flower-2 flower bloom rose. petal,carrot carrot vegetable,apple apple fruit berry,"
    .. "trees tree wood forest chop lumber,leaf leaf nature herb,"
    .. "pickaxe mine. mining miner ore. ores dig quarry rock stone pickaxe,axe axe,"
    .. "scroll quest. quests questl mission task,clipboard-list checklist todo bounty,"
    .. "shield-check admin whitelist verif godmode god.,shield defen protect safe anti shield armor,"
    .. "ban ban. kick blacklist,shopping-cart cart autobuy purchas,store merchant vendor market,"
    .. "shopping-bag shop store buy sell trad,ticket ticket pass. gamepass raffle,"
    .. "gift reward gift code. codes redeem event claim,wallet wallet balance,banknote bank salary pay,"
    .. "piggy-bank saving,gem gem gems diamond crystal jewel,coins money cash coin token currency gold earn,"
    .. "crown crown king royal vip premium,medal badge achiev medal,trophy trophy rank leaderboard champion win. wins,"
    .. "star star. stars favorit favourit prestige xp. level mastery,map-pin teleport travel location warp tp. waypoint,"
    .. "map world. map island zone area,server server lobby,globe world global region language,"
    .. "users players team. group friend guild clan crew member,user-plus invite follow,"
    .. "user player character local self profile,person-standing avatar emote pose dance body humanoid animat,"
    .. "shirt cloth outfit cosmetic wardrobe skin,footprints walk,plane fly flight plane,"
    .. "rocket rocket space. launch jetpack,car car. cars vehicle driv drive,ship boat ship sail pirate,"
    .. "anchor anchor dock harbor,zap boost power speed exploit fast instant turbo,trending-up upgrade increas multipl,"
    .. "timer timer time cooldown playtime,clock clock hour,calendar calendar daily week season,"
    .. "hourglass wait delay afk idle,gauge performance fps stat ping,activity status live log. logs,"
    .. "terminal terminal console command execut,code script source lua developer dev.,cpu cpu. memory hardware,"
    .. "database database data.,brain brain ai. smart,bot bot. bots npc robot automat,"
    .. "dices luck chance random gambl casino dice roll spin,percent percent odds,"
    .. "wand-sparkles magic spell wand enchant skill abilit,flask-conical potion brew alchem chem lab.,"
    .. "flame fire burn lava flame heat,snowflake snow ice. freez winter christmas,droplet water. liquid blood,"
    .. "waves sea. ocean swim beach wave waves,mountain mountain hill climb terrain,sun sun. sunny day.,moon moon night,"
    .. "cloud cloud weather rain sky,wind wind.,tent-tree camp surviv,castle castle tower dungeon tycoon base.,"
    .. "door-open door room,bed bed. sleep,utensils food cook eat hunger kitchen,candy candy sweet,"
    .. "heart heart love heal life lives,heart-pulse health medic revive,pill pill drug,"
    .. "dumbbell train gym strength workout muscle,magnet magnet collect attract vacuum pickup loot,"
    .. "backpack inventor backpack bag,package item crate chest box package drop. drops,"
    .. "briefcase job. jobs work. business,hammer build craft hammer forge smith,sparkles auto feature,"
    .. "palette theme colour color appearance paint style look customi,keyboard keybind hotkey shortcut keyboard bind,"
    .. "bell notif alert remind announc,volume-2 sound volume mute,music music song audio radio,"
    .. "mic voice mic. microphone,image image picture photo texture media,camera camera fov zoom freecam screenshot,"
    .. "video video record,monitor screen display window,smartphone mobile,message-circle chat message discord talk,"
    .. "send send webhook,mail mail inbox,phone phone,save save config. configs preset,folder folder file,"
    .. "download download import,upload upload export,copy copy clone duplicat,trash-2 delete remove clear clean trash,"
    .. "pencil edit rename write,link link url website,history changelog history update news,"
    .. "refresh-cw refresh reset reload restart respawn rejoin,repeat repeat loop rebirth macro,play play. start.,"
    .. "pause pause,square stop,skip-forward skip next,log-out unload exit leave quit logout,key key. keys unlock,"
    .. "lock lock security password login,circle-help ask. question help faq support tutorial,info about info credit,"
    .. "book-open book guide read document lore,search search find,scan scan,radar radar track detect,"
    .. "compass explore navigat,route path route,flag flag checkpoint race finish,hand hand. hands grab touch steal,"
    .. "move drag position movement move,toggle-right toggle switch,sliders-horizontal slider adjust tuning filter,"
    .. "mouse-pointer-click button click,text-cursor-input input textbox field,list dropdown list,"
    .. "layers layer section stack,square-stack depend nested,layout-dashboard dashboard overview,"
    .. "layout-grid universal general hub. hubs element widget gallery,wifi network internet connect,"
    .. "battery battery energy stamina,plug plugin addon extension,lightbulb idea tip. tips hint light,"
    .. "puzzle puzzle minigame,infinity infinit unlimit,hash number count id.,chart-line chart graph analytic,"
    .. "tag price tag,circle-check done complete accept confirm apply,circle-x cancel close,plus add. create new.,"
    .. "party-popper fun. troll celebrat,house home main welcome spawn,gamepad-2 game mode mini,"
    .. "settings setting config option interface ui preference gear,wrench misc tool other util extra,"
    .. "train-front station railway,"
-- Lucide's other names for some of them, and old ones.
local ICON_ALIAS = { home = "house", unlock = "lock-open", edit = "pencil", sliders = "sliders-horizontal", wand = "wand-sparkles", dice = "dices", paw = "paw-print",
    ["alert-triangle"] = "triangle-alert", ["x-circle"] = "circle-x", ["check-circle"] = "circle-check", ["help-circle"] = "circle-help", ["circle-question-mark"] = "circle-help" }
local iconAt, wordRank = {}, {} -- name -> its place; the start of a word, or with a dot a whole one -> { rank, place }
do
    local at, rank = 0, 0
    for name in ICON_NAMES:gmatch("%S+") do
        iconAt[name] = at
        at += 1
    end
    for entry in ICON_WORDS:gmatch("[^,]+") do
        rank += 1
        local name, words = entry:match("^(%S+) (.*)$")
        for word in words:gmatch("%S+") do wordRank[word] = { rank, iconAt[name] } end
    end
end

local function symbols() return Looks.Picture("icons1.png", ICONS_PNG) end
local function placeOf(name)
    if typeof(name) ~= "string" then return nil end
    name = name:lower():gsub("^lucide%-", "")
    name = ICON_ALIAS[name] or name
    if iconAt[name] then return iconAt[name] end
    -- "shield-half" is a shield, and "trash" is what is here called "trash-2".
    local part = name
    while part:find("-", 1, true) do
        part = part:gsub("%-[^%-]*$", "")
        if iconAt[ICON_ALIAS[part] or part] then return iconAt[ICON_ALIAS[part] or part] end
    end
    local first
    for known, at in pairs(iconAt) do
        if (#name > 1 and known:sub(1, #name + 1) == name .. "-" or #known > 3 and name:sub(1, #known) == known) and (not first or at < first) then first = at end
    end
    return first
end
local function placeFor(title)
    local best
    for word in title:lower():gmatch("%w+") do
        local found = wordRank[word .. "."]
        if found and (not best or found[1] < best[1]) then best = found end
        for i = 2, #word do
            found = wordRank[word:sub(1, i)]
            if found and (not best or found[1] < best[1]) then best = found end
        end
    end
    return best and best[2]
end
local function symbolSpot(at)
    if typeof(at) == "string" then at = placeOf(at) end
    return at and Vector2.new(at % ICONS_A_ROW, at // ICONS_A_ROW) * Looks.ICON_CELL
end

-- An icon the way Obsidian describes one: { Url, ImageRectOffset, ImageRectSize }. By an asset id, else by its Lucide
-- name from the module a script gave or this picture. `title` finds one by its words instead. nil where nothing has it
-- or pictures can't be loaded, and where `name` is false.
local module
function findIcon(name, title)
    if name == false then return nil end
    local url = resolveIcon(name)
    if url then return { Url = url, ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero } end
    if module and name then
        local ok, icon = pcall(module.GetAsset, name)
        if ok and icon and icon.Url then return icon end
    end
    local spot = symbolSpot(placeOf(name) or title and placeFor(title))
    url = spot and symbols()
    return url and { Url = url, IconName = name, ImageRectOffset = spot, ImageRectSize = Vector2.new(Looks.ICON_CELL, Looks.ICON_CELL) } or nil
end

-- `icons`: { GetAsset = function(name) }, such as Lucide's whole set. Every icon name goes to it first.
function Library:SetIconModule(icons) module = icons end

-- `icon`: what GetIcon gives, or a name.
function Library:ApplyIcon(image, icon)
    if typeof(icon) == "string" then icon = findIcon(icon) end
    icon = icon or { Url = "", ImageRectOffset = Vector2.zero, ImageRectSize = Vector2.zero }
    image.Image, image.ImageRectOffset, image.ImageRectSize = icon.Url, icon.ImageRectOffset, icon.ImageRectSize
    return image
end

-- A property may be the name of a color of the look, which it then follows.
function Library:CreateIcon(icon, properties, isButton, parent)
    local image = self:ApplyIcon(New(isButton and "ImageButton" or "ImageLabel", { BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit }), icon)
    for key, value in pairs(properties or {}) do
        if typeof(value) == "function" or typeof(value) == "string" and key ~= "Name" and resolveToken(value) then Themed(image, { [key] = value }) else image[key] = value end
    end
    image.Parent = parent or image.Parent
    return image
end

function Symbol(parent, name, title, size, zIndex)
    local icon = findIcon(name, title)
    return icon and Library:CreateIcon(icon, { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = zIndex }, false, parent)
end

-- The mark of a field that opens: points down, or up while it is open. Drawn as a picture, because Roblox
-- doesn't clip anything rotated, and a mark made of two slanted lines stayed in sight below the page when its
-- card had scrolled away. Returns the function that turns it, the mark, and its parts with the property that
-- colors them.
function FoldMark(parent, zIndex, color)
    local mark = Symbol(parent, "chevron-down", nil, 15, zIndex)
    if not mark then
        local holder, lines = Chevron(parent, zIndex)
        holder.Position, holder.Rotation = UDim2.new(1, -16, 0.5, 0), 90
        for _, line in ipairs(lines) do Themed(line, { BackgroundColor3 = color or "TextSecondary" }) end
        return function(open, instant) Tween(holder, instant and Motion.Now or Motion.Move, { Rotation = open and -90 or 90 }) end, holder, lines, "BackgroundColor3"
    end
    mark.Position = UDim2.new(1, -16, 0.5, 0)
    Themed(mark, { ImageColor3 = color or "TextSecondary" })
    mark.ScaleType = Enum.ScaleType.Stretch
    local turned, turns = false, 0
    return function(open, instant)
        if open == turned then return end
        turned = open
        turns += 1
        local turn = turns
        local function face() mark.ImageRectOffset = symbolSpot(turned and "chevron-up" or "chevron-down") end
        if instant or not Library.Toggled then
            Tween(mark, Motion.Now, { Size = UDim2.fromOffset(15, 15) }) -- it may be flat, half-way over
            return face()
        end
        -- It turns over: flat, then up again as its other side.
        Tween(mark, Motion.Press, { Size = UDim2.fromOffset(15, 1) })
        task.delay(Motion.Press.Time, function()
            face()
            if turn ~= turns then return end
            Tween(mark, Motion.Move, { Size = UDim2.fromOffset(15, 15) })
        end)
    end, mark, { mark }, "ImageColor3"
end

-- A check that can be shown and hidden, for the same reason a picture where there can be one, else a short and a long
-- stroke, which turn about their middles and meet at the bottom.
function CheckMark(parent, zIndex)
    local mark = Symbol(parent, "check", nil, 14, zIndex)
    if mark then
        mark.Position, mark.ImageTransparency = UDim2.fromScale(0.5, 0.5), 1
        Themed(mark, { ImageColor3 = onAccent })
        return function(on, instant)
            if instant then mark.ImageTransparency = on and 0 or 1 else Tween(mark, Motion.Hover, { ImageTransparency = on and 0 or 1 }) end
        end
    end
    local holder = New("Frame", {
        Name = "Check",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(12, 12),
        ZIndex = zIndex,
    }, parent)
    local function stroke(x, y, turn)
        local line = Themed(New("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(0, 2), Rotation = turn, ZIndex = zIndex,
        }, holder), { BackgroundColor3 = onAccent })
        Corner(line, 1)
        Turned.Add(line)
        return line
    end
    local short, long = stroke(2.9, 7.3, 45), stroke(7.3, 5.6, -50)
    local token = 0
    return function(visible, instant)
        token += 1
        local my = token
        if instant then
            short.Size = UDim2.fromOffset(visible and 4.5 or 0, 2)
            long.Size = UDim2.fromOffset(visible and 9 or 0, 2)
        elseif visible then
            Tween(short, Motion.Press, { Size = UDim2.fromOffset(4.5, 2) })
            task.delay(0.08, function()
                if my == token then Tween(long, Motion.Exit, { Size = UDim2.fromOffset(9, 2) }) end
            end)
        else
            Tween(long, Motion.Exit, { Size = UDim2.fromOffset(0, 2) })
            Tween(short, Motion.Exit, { Size = UDim2.fromOffset(0, 2) })
        end
    end
end

-- A row of small pixels as a bar. `put` is the cache its writes go through, so a bar that stays the same
-- costs nothing. Returns the function that sets it: `lit` of `cells` pixels over `width`, and how faint they are.
-- A full one ends with a pixel, not with the gap after it.
Looks.BAR_CELLS = TIMER_CELLS
function Looks.Bar(parent, zIndex, color, put)
    local image = symbols()
    local bar = New(image and "ImageLabel" or "Frame", { Name = "Bar", BackgroundTransparency = 1, ZIndex = zIndex }, parent)
    if image then bar.Image, bar.ImageRectOffset = image, Vector2.new(0, ICONS_HIGH) end
    Themed(bar, { [image and "ImageColor3" or "BackgroundColor3"] = color })
    return function(y, lit, cells, width, faint)
        put(bar, "Visible", lit > 0)
        put(bar, "Position", UDim2.fromOffset(0, y))
        put(bar, "Size", UDim2.fromOffset(lit * (width + 2) / cells - 2, 4))
        if image then put(bar, "ImageRectSize", Vector2.new((lit * TIMER_CELL - 2) * 2, 8)) end
        put(bar, image and "ImageTransparency" or "BackgroundTransparency", faint)
    end
end

-- The same as what a notification counts down with: returns the holder and a function that lights the first
-- `count` of them.
function PixelTimer(parent, color, zIndex)
    local wide, put = TIMER_CELLS * TIMER_CELL, PropertyCache()
    local holder = New("Frame", { Name = "Fuse", BackgroundTransparency = 1, Size = UDim2.fromOffset(wide, 4), ZIndex = zIndex }, parent)
    local empty, lit = Looks.Bar(holder, zIndex, "TextMuted", put), Looks.Bar(holder, zIndex, function() return color end, put)
    empty(0, TIMER_CELLS, TIMER_CELLS, wide - 2, 0.78)
    return holder, function(count) lit(0, count, TIMER_CELLS, wide - 2, 0) end
end
end
