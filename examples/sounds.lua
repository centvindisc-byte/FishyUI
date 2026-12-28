-- Every sound of the menu, the old one next to the new one. Run it after the library:
--   local base = "https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/"
--   getgenv().Library = loadstring(game:HttpGet(base .. "Library.lua"))()
--   loadstring(game:HttpGet(base .. "examples/sounds.lua"))()
local Library = getgenv().Library
local Window = Library:CreateWindow({ Title = "Sounds", Brand = "Old next to new", Footer = "FishyUI" })
local Main = Window:AddTab("Sounds", nil, "Left plays the old one, right the new one")

-- The old ones were all the same built-in click, at these speeds and volumes.
local OLD = { ToggleOn = { 1.65, 0.3 }, ToggleOff = { 1.12, 0.24 }, Tick = { 2.3, 0.07 }, Tab = { 0.72, 0.26 }, Open = { 0.95, 0.32 }, Close = { 0.66, 0.26 }, Hover = { 2.6, 0.045 }, Deploy = { 1.35, 0.24 }, Press = { 1.9, 0.16 } }
local click = Instance.new("Sound")
click.SoundId = "rbxasset://sounds/electronicpingshort.wav"
click.Parent = game:GetService("SoundService")
Library:OnUnload(function() click:Destroy() end)

local Both = Main:AddLeftGroupbox("Old and new")
for _, name in ipairs({ "ToggleOn", "ToggleOff", "Press", "Tick", "Hover", "Tab", "Open", "Close", "Deploy" }) do
    local old = OLD[name]
    Both:AddButton({ Text = name .. ", old", Func = function()
        click.PlaybackSpeed, click.Volume = old[1], old[2] * Library.SoundVolume
        click:Play()
    end }):AddButton({ Text = name .. ", new", Func = function() Library:PlaySound(name) end })
end

local New = Main:AddRightGroupbox("Only in the new set")
for _, name in ipairs({ "Lift", "Drop", "End", "Ask", "Notify", "Success", "Warning", "Error" }) do
    New:AddButton({ Text = name, Func = function() Library:PlaySound(name) end })
end
New:AddSlider("SoundsVolume", { Text = "Volume", Default = Library.SoundVolume * 100, Min = 0, Max = 100, Suffix = "%", Callback = function(value) Library:SetSoundVolume(value / 100) end })
