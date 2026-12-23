--[[
title: Strings
titre: Chaînes de texte

en: Backticks let you put values straight into text. `#` gives the length.

fr: Les accents graves permettent de glisser des valeurs directement dans le texte. `#` donne la longueur.
]]

local player = "Noob"
local level = 7

print(`{player} is level {level}, next: {level + 1}`)
print("Hello " .. player) -- the old way: joining with ..
print(#player, string.upper(player))
print(string.format("%.2f", 3.14159)) -- 2 decimals
print(string.split("sword,shield,potion", ",")[2])
