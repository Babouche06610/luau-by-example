--[[
title: Dealing with nil
titre: Gérer nil

en: "attempt to index nil" is the most common error in Luau. It means the thing **before** the dot does not exist.

fr: « attempt to index nil » est l'erreur la plus courante en Luau. Elle veut dire que la chose **avant** le point n'existe pas.
]]

local player = { name = "Noob" } -- no "stats" in there

-- print(player.stats.coins)  --> error: attempt to index nil

local coins = player.stats and player.stats.coins or 0
print(coins)

-- Beware: "or" also replaces false
local settings = { music = false }
print(settings.music or true) -- true, wrong!
print(if settings.music == nil then true else settings.music)
