--[[
title: A coin counter on the leaderboard
titre: Un compteur de pièces au classement

en: **Script** in `ServerScriptService`. The folder must be called exactly `leaderstats`.

fr: **Script** dans `ServerScriptService`. Le dossier doit s'appeler exactement `leaderstats`.
]]

local Players = game:GetService("Players")

local function onPlayerAdded(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Parent = stats

	stats.Parent = player
end

Players.PlayerAdded:Connect(onPlayerAdded)
-- Players who joined before this script started
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end
