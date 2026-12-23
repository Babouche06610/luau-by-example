--[[
title: Saving data
titre: Sauvegarder les données

en: **Script** in `ServerScriptService`, used with the leaderboard above. In Studio, turn on *Enable Studio Access to API Services*. If loading fails we do **not** save, otherwise a Roblox outage would wipe the player's progress.

fr: **Script** dans `ServerScriptService`, à utiliser avec le classement ci-dessus. Dans Studio, active *Enable Studio Access to API Services*. Si le chargement échoue, on ne sauvegarde **pas** : sinon une panne de Roblox effacerait la progression du joueur.
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local store = DataStoreService:GetDataStore("Coins_v1")
local loaded = {}

local function load(player)
	local coins = player:WaitForChild("leaderstats"):WaitForChild("Coins")
	local ok, saved = pcall(store.GetAsync, store, `player_{player.UserId}`)
	if ok then
		coins.Value += saved or 0
		loaded[player] = true
	else
		warn("Could not load", player.Name, saved)
	end
end

local function save(player)
	if not loaded[player] then
		return
	end
	loaded[player] = nil
	local coins = player.leaderstats.Coins.Value
	local ok, message = pcall(store.SetAsync, store, `player_{player.UserId}`, coins)
	if not ok then
		warn("Could not save", player.Name, message)
	end
end

Players.PlayerAdded:Connect(load)
for _, player in Players:GetPlayers() do
	task.spawn(load, player)
end
Players.PlayerRemoving:Connect(save)
game:BindToClose(function() -- the server is shutting down
	for _, player in Players:GetPlayers() do
		save(player)
	end
end)
