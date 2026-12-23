--[[
title: A door that slides open
titre: Une porte qui coulisse

en: **Script** inside a Part (anchored) that also contains a ProximityPrompt.

fr: **Script** dans une Part (ancrée) qui contient aussi un ProximityPrompt.
]]

local TweenService = game:GetService("TweenService")
local door = script.Parent
local prompt = door.ProximityPrompt

local closed = door.Position
local info = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local isOpen = false

prompt.Triggered:Connect(function()
	isOpen = not isOpen
	local goal = if isOpen then closed + Vector3.new(0, door.Size.Y, 0) else closed
	TweenService:Create(door, info, { Position = goal }):Play()
	prompt.ActionText = if isOpen then "Close" else "Open"
end)
