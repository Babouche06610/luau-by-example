--[[
title: Variables
titre: Variables

en: Always write `local`. Without it the variable is global: slower, and any other line of the script can overwrite it by accident.

fr: Écris toujours `local`. Sans lui, la variable est globale : plus lente, et n'importe quelle autre ligne du script peut l'écraser par accident.
]]

local name = "Builderman"
local coins = 100
local isVip = false
local pet = nil -- nil means "nothing here"

coins += 50 -- same as coins = coins + 50

print(name, coins, isVip, pet)
print(type(name), type(coins), type(isVip), type(pet))
