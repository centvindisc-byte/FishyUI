-- Compare the default looks. Run it after the library:
--   local base = "https://raw.githubusercontent.com/centvindisc-byte/FishyUI/claude/default-look/"
--   getgenv().Library = loadstring(game:HttpGet(base .. "Library.lua"))()
--   loadstring(game:HttpGet(base .. "examples/default_look.lua"))()
-- Trying a look here is saved like picking one, so "Dusk" at the end leaves the new default in place.
local Library = getgenv().Library
local Window = Library:CreateWindow({ Title = "Default look", Brand = "Pick one", Footer = "FishyUI", Size = UDim2.fromOffset(760, 560) })
local Main = Window:AddTab("Looks", "palette", "Tap a name to try it")
Window:AddTab("Quests") Window:AddTab("World") Window:AddTab("Player") Window:AddTab("Settings")

local Pick = Main:AddLeftGroupbox("Try each one")
for _, look in ipairs({ { "1. Dusk", "Dusk" }, { "2. Slate", "Slate" }, { "3. Sand", "Sand" }, { "The old violet", "Amethyst" } }) do
    Pick:AddButton({ Text = look[1], Func = function() Library:SetTheme(look[2]) end })
end

local Parts = Main:AddRightGroupbox("Parts")
Parts:AddToggle("LookToggle", { Text = "A switch", Default = true }):AddKeyPicker("LookKey", { Default = "G", Mode = "Toggle", Text = "A switch", SyncToggleState = true })
Parts:AddToggle("LookOff", { Text = "Switched off" })
Parts:AddCheckbox("LookCheck", { Text = "A check box", Default = true })
Parts:AddSlider("LookSlider", { Text = "A slider", Default = 60, Min = 0, Max = 100, Suffix = "%" })
Parts:AddDropdown("LookList", { Text = "A list", Values = { "One", "Two", "Three", "Four" }, Default = 1 })
Parts:AddInput("LookInput", { Text = "A text box", Placeholder = "Type here" })

local Floating = Main:AddLeftGroupbox("What floats over the game")
Floating:AddToggle("LookBinds", { Text = "Keybind list", Callback = function(on) Library.KeybindFrame.Visible = on end })
Floating:AddButton({ Text = "Show a notification", Func = function()
    Library:Notify({ Title = "Notification", Description = "This is how one looks.", Time = 6 })
end })
Floating:AddLabel("Minimize the menu to see the pill.", true)
