-------------------------------------------------------------------------------------------------------
-- Library API
-------------------------------------------------------------------------------------------------------
do -- a block of its own: Luau allows 200 locals in one scope, and all files share one
local MORPH_TIME = 0.45
local STEP = 2 / 255 -- less of a change than this isn't seen while everything moves; the last frame sets what it all ends at

function Library:Toggle(value)
    if self.Unloaded or not self.Window then return end
    if value == nil then value = not self.Toggled end
    if value and self.ActiveLoading then return end -- the menu opens when the loading screen is done
    local W = self.Window._W
    if W and W.Customizing and not value then W.Customizing.Close(true) end
    self.Toggled = value
    if not value then FieldDriver.Release() end
    self.Window:_setVisible(value)
    W.AskAgain()
end

-- Puts the palette on what the look says, at once.
function Looks.Wear()
    if Library.ThemeMorph then -- on its way to the look as it was before
        Library.ThemeMorph:Disconnect()
        Library.ThemeMorph = nil
    end
    local tokens, painted = Looks.Resolve(Looks.Current)
    Looks.Painted = painted
    for key, value in pairs(tokens) do Glass[key] = value end
end

-- Shows a look: morphs the palette to it over `seconds`, or at once (`light`: one that a script may change every
-- frame, so only what is new is written). In-between frames only repaint what moved; the last one repaints
-- everything, so the end state is exactly what a full apply produces. Closed tabs are painted when they open, and
-- nothing on a tab needs an in-between frame while the window is hidden.
function Library:_showLook(look, seconds, light)
    if self.Unloaded then return end
    local reshaped = false
    for key in pairs(Looks.Settings) do reshaped = reshaped or look.set[key] ~= Looks.Current.set[key] end
    Looks.Current = look
    self.Theme = look.name or Looks.DEFAULT_NAME

    local function finish()
        Looks.Wear()
        applyTheme(light)
        syncScheme()
        self:UpdateKeybindFrame()
        local W = self.Window and self.Window._W
        if W and W.Customizing then W.Customizing.Refresh() end
    end
    if applyFonts() then reshaped = true end
    local window = self.Window
    local W = window and window._W
    if reshaped then Shape.Apply() end
    if W and reshaped then window:SetCornerRadius(look.set.WindowCorner or W.Info.OwnCornerRadius) end

    if seconds and seconds > 0 then
        if self.ThemeMorph then self.ThemeMorph:Disconnect() end
        local tokens, painted = Looks.Resolve(look)
        local from, elapsed, drawn = {}, 0, 0
        for key, target in pairs(tokens) do
            if Glass[key] ~= target then from[key] = Glass[key] end
        end
        -- Painted gradients cross over as five samples of the old one moving to the new one.
        local mixes = {}
        for key, paint in pairs(painted) do
            if Looks.Painted[key] then mixes[key] = { a = Looks.Painted[key], b = paint } end
        end
        Looks.Painted = table.clone(painted)
        local skip = W and W.Holder.Visible and Looks.OutOfSight(window)
        self.ThemeMorph = RunService.Heartbeat:Connect(function(dt)
            elapsed += dt
            if elapsed >= seconds then return finish() end
            if elapsed - drawn < 1 / 61 then return end -- a screen of 120 or 240 Hz gets 60 steps a second too
            drawn = elapsed
            local alpha = TweenService:GetValue(elapsed / seconds, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            -- A color stays the one it was until the difference can be seen, and whatever has it is left alone. Toward
            -- the end of a change that is most of them.
            for key, start in pairs(from) do
                local target, now = tokens[key], Glass[key]
                if typeof(start) == "number" then
                    local value = start + (target - start) * alpha
                    if math.abs(value - now) >= STEP then Glass[key] = value end
                else
                    local color = start:Lerp(target, alpha)
                    if math.max(math.abs(color.R - now.R), math.abs(color.G - now.G), math.abs(color.B - now.B)) >= STEP then Glass[key] = color end
                end
            end
            for key, mix in pairs(mixes) do
                local points = {}
                for i = 0, 4 do
                    local t = i / 4
                    points[i + 1] = ColorSequenceKeypoint.new(t, Looks.Sample(mix.a.Stops, t):Lerp(Looks.Sample(mix.b.Stops, t), alpha))
                end
                Looks.Painted[key] = {
                    Sequence = ColorSequence.new(points), Color = mix.b.Color, Stops = mix.b.Stops,
                    Angle = mix.a.Angle + (mix.b.Angle - mix.a.Angle) * alpha,
                }
            end
            applyTheme(true, not (W and W.Holder.Visible), skip and skip())
        end)
    else
        finish()
    end
    if W then
        W:OnThemeChanged()
        if window.OnThemeChanged then task.spawn(window.OnThemeChanged, self.Theme) end
    end
end

-- A script may set the look until the player has made one. After that it only may in answer to a click or
-- a tap in the window, such as the player picking from a theme list of the script's own.
function Library:_mayRestyle()
    return not Looks.Current.mine or self.PlayerActed == true
end

-- `name` is a look the player saved, or one of the library's own themes, which no menu lists any more but
-- scripts can still ask for.
function Library:SetTheme(name)
    if self.Unloaded then return false end
    local saved = Looks.Find(name)
    if not saved and not rawget(Themes, name) then return name == Looks.DEFAULT_NAME end
    if not self:_mayRestyle() then return true end
    local look = saved and Looks.Copy(saved.look) or { base = name, paint = {}, set = {} }
    look.name, look.mine = name, saved ~= nil
    self.AccentGradient = nil
    self:_showLook(look, MORPH_TIME)
    Looks.Save(self.PlayerActed)
    return true
end

-- The accent's gradient, as a ColorSequence; nil goes back to the look's own accent.
function Library:SetAccentGradient(sequence)
    self.AccentGradient = sequence
    if not self:_mayRestyle() then return end
    local stops
    if sequence then
        stops = {}
        for _, point in ipairs(sequence.Keypoints) do
            table.insert(stops, { color = point.Value, position = point.Time })
        end
    end
    Looks.Current.paint.Accent = stops and { stops = stops, angle = 0 } or nil
    local tokens, painted = Looks.Resolve(Looks.Current)
    Looks.Painted = painted
    Glass.Accent, Glass.AccentDeep = tokens.Accent, tokens.AccentDeep
    applyTheme(true)
    syncScheme()
    local W = self.Window and self.Window._W
    if W and W.Customizing then W.Customizing.Refresh() end
end

-- Back to the font, the sounds and the look a new player starts with.
-- Looks the player saved by name are theirs, and stay.
function Library:FactoryReset()
    Looks.ClearPrefs()
    applySoundPrefs()
    self.AccentGradient = nil
    self:_showLook({ base = Looks.START, paint = {}, set = {} }, MORPH_TIME)
    Looks.Save(true)
    return true
end

-- Obsidian's five scheme keys map onto the closest FishyUI tokens; any token can also be named directly,
-- which is how a custom theme carries material values (PaneTransparency, EdgeTransparency, ...) that the
-- five-colour scheme has no room for. ThemeManager uses this for themes that aren't one of the built-ins.
function Library:ApplyScheme(scheme, light)
    if typeof(scheme) ~= "table" then return false end
    if not self:_mayRestyle() then return true end
    local look = Looks.Copy(Looks.Current)
    look.tokens, scheme = look.tokens or {}, table.clone(scheme)
    for key, value in pairs(scheme) do
        local token = key == "OutlineColor" and "Rim" or Looks.Scheme[key] or key
        local current = Glass[token]
        if current ~= nil and typeof(value) == typeof(current) then
            look.tokens[token] = value
        else
            scheme[key] = nil -- a damaged file
        end
    end
    -- What the script gives is what shows, so paint that would cover it goes.
    if scheme.PaneMid or scheme.MainColor or scheme.BackgroundColor then
        look.paint = {}
        for _, key in ipairs({ "Clear", "Cards", "Edge", "Shine", "Shadow", "Popups" }) do look.set[key] = nil end
    elseif scheme.Accent or scheme.AccentColor then
        look.paint.Accent, look.paint.Toggles, look.paint.Sliders = nil, nil, nil
    end
    -- Files saved by an earlier version have no word for these; they follow from what they do have.
    local given = look.tokens
    -- Obsidian's accent is one color; here it is the deeper end of the accent, and the lighter one follows it.
    if scheme.AccentColor and not scheme.Accent then given.Accent = scheme.AccentColor:Lerp(Color3.new(1, 1, 1), 0.22) end
    if given.PaneMid and not scheme.Deep then
        local dark = given.PaneMid.G < 0.5
        given.Deep = dark and given.PaneMid:Lerp(Color3.new(), 0.62) or Color3.new(1, 1, 1)
        given.CardFill = scheme.CardFill or (dark and 0.5 or 0.64)
        given.Ink = (given.PaneBottom or Glass.PaneBottom):Lerp(Color3.new(), dark and 0.3 or 0.8)
    end
    if scheme.PaneTransparency and not scheme.WindowClear then
        given.WindowClear, given.PopupClear = math.min(scheme.PaneTransparency * 0.5, 0.16), 0
    end
    self:_showLook(look, nil, light)
    if self.PlayerActed and not light then Looks.Save(true) end
    return true
end

-- A flat copy of the live palette, suitable for writing to disk and handing back to ApplyScheme.
function Library:GetScheme() return table.clone(Glass) end

function Library:SetDPIScale(percent)
    self.DPIScale = (tonumber(tostring(percent):match("[%d.]+")) or 100) / 100
    Looks.ScaleSet = true
    if self.Window then
        self.Window:_rescale()
        self.Window._W.OnViewportChanged()
    end
    self:_rescaleRest()
end

-- All that has the menu's scale and lies outside it.
function Library:_rescaleRest()
    for _, scale in pairs(self.Scales) do scale.Scale = Looks.ScaleFor(200, 40) end
    if self.ActiveLoading then self.ActiveLoading:UpdateLayout() end
    self:SetNotifySide(self.NotifySide)
    self:UpdateKeybindFrame()
end

function Library:OnUnload(callback)
    table.insert(self.UnloadSignals, callback)
end

function Library:Unload()
    if self.Unloaded then return end
    if self.Window and self.Window._W.Customizing then self.Window._W.Customizing.Close(true) end
    self.Unloaded = true
    if self.ThemeMorph then self.ThemeMorph:Disconnect() end
    Animator.Stop()
    Telemetry.Stop()
    FieldDriver.Stop()
    for stop in pairs(table.clone(Following)) do stop() end
    for _, connection in ipairs(self.Signals) do
        pcall(function() connection:Disconnect() end)
    end
    for _, callback in ipairs(self.UnloadSignals) do
        task.spawn(callback)
    end
    if self.ActiveLoading then self.ActiveLoading:Destroy() end
    if self.ScreenGui then pcall(function() self.ScreenGui:Destroy() end) end
    table.clear(toastsShown)
    table.clear(toastsWaiting)
    if notifyStack then pcall(function() notifyStack:Destroy() end) end
    if notifyGui then pcall(function() notifyGui:Destroy() end) end
    -- The UI voices live in SoundService, outside the ScreenGui, so nothing above takes them with it;
    -- every re-execution used to leave another set behind.
    for _, sound in pairs(Looks.Voices) do
        pcall(function() sound:Destroy() end)
    end
    table.clear(Looks.Voices)
    Looks.Forget()
    table.clear(Turned.New)
    table.clear(Turned.Lists)
end

local ok, env = pcall(getgenv)
env = ok and env or _G
env.Library = Library
return Library
end
