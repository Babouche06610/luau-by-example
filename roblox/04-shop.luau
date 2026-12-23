--[[
title: A shop cheaters cannot abuse
titre: Une boutique que les tricheurs ne peuvent pas abuser

en: **Script** in `ServerScriptService`, plus a RemoteEvent named `Buy` in `ReplicatedStorage`. Golden rule: the client asks, **the server decides**. Never let the client send the price.

fr: **Script** dans `ServerScriptService`, plus un RemoteEvent nommé `Buy` dans `ReplicatedStorage`. Règle d'or : le client demande, **le serveur décide**. Ne laisse jamais le client envoyer le prix.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PRICES = { Sword = 100, Shield = 80 } -- lives on the server only

ReplicatedStorage.Buy.OnServerEvent:Connect(function(player, itemName)
	-- A cheater can send anything: a number, a table, nothing at all...
	local price = typeof(itemName) == "string" and PRICES[itemName]
	local stats = player:FindFirstChild("leaderstats")
	if not price or not stats or stats.Coins.Value < price then
		return
	end
	stats.Coins.Value -= price
	print(player.Name, "bought", itemName)
end)

-- In a LocalScript, inside a button:
-- button.Activated:Connect(function()
--     game.ReplicatedStorage.Buy:FireServer("Sword")
-- end)
