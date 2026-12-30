--[[
    FishyUI — liquid glass UI library by Fishy Studios
    Drop-in API replacement for deividcomsono/Obsidian

    Target : Roblox client, Luau, any executor. Also previews in Studio edit mode.
    Load   : loadstring(game:HttpGet("https://raw.githubusercontent.com/centvindisc-byte/FishyUI/main/Library.lua"))()
    Icons  : Lucide (lucide.dev), ISC License, Copyright (c) Lucide Icons and Contributors; some from Feather, MIT License,
             Copyright (c) 2013-present Cole Bemis. Both in full: LICENSE-LUCIDE in the repository.
]]

local function service(name)
    local found = game:GetService(name)
    return typeof(cloneref) == "function" and cloneref(found) or found
end

local GuiService = service("GuiService")
local HttpService = service("HttpService")
local Players = service("Players")
local RunService = service("RunService")
local TextService = service("TextService")
local TweenService = service("TweenService")
local UserInputService = service("UserInputService")
local Workspace = service("Workspace")

-- A NumberSequence from its points: Ramp(0, a, 1, b) runs from a to b.
local function Ramp(...)
    local points, numbers = {}, { ... }
    for i = 1, #numbers, 2 do table.insert(points, NumberSequenceKeypoint.new(numbers[i], numbers[i + 1])) end
    return NumberSequence.new(points)
end

local FONT_BOLD = Font.fromEnum(Enum.Font.GothamBold)
local FONT_MEDIUM = Font.new(FONT_BOLD.Family, Enum.FontWeight.Medium)
local FONT_MONO = Font.fromEnum(Enum.Font.RobotoMono)

-- The live font roles. Every label built through Text() binds to its role, so picking a font in setup
-- re-applies across the whole interface, including UI that already exists.
local Fonts = { Bold = FONT_BOLD, Medium = FONT_MEDIUM, Mono = FONT_MONO, Room = 1 }
