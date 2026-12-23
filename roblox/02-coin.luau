--[[
title: A coin you can pick up
titre: Une pièce à ramasser

en: **Script** inside a Part (anchored!). `Touched` fires many times per second, so `taken` makes sure the coin only counts once.

fr: **Script** dans une Part (ancrée !). `Touched` se déclenche plusieurs fois par seconde : `taken` garantit que la pièce ne compte qu'une fois.
]]

local Players = game:GetService("Players")
local coin = script.Parent
local taken = false

coin.Touched:Connect(function(hit)
	local player = Players:GetPlayerFromCharacter(hit.Parent)
	local stats = player and player:FindFirstChild("leaderstats")
	if taken or not stats then
		return
	end
	taken = true
	stats.Coins.Value += 1

	coin.Transparency = 1
	task.wait(5)
	coin.Transparency = 0
	taken = false
end)
