--[[
title: Tables are shared
titre: Les tables sont partagées

en: `=` does not copy a table, it gives it a second name. Probably the bug that costs beginners the most time. Use `table.clone`, which only copies the first level.

fr: `=` ne copie pas une table, il lui donne un deuxième nom. Sans doute le bug qui fait perdre le plus de temps aux débutants. Utilise `table.clone`, qui ne copie que le premier niveau.
]]

local original = { coins = 10 }
local sameTable = original
local copy = table.clone(original)

sameTable.coins = 999

print(original.coins) -- changed too!
print(copy.coins) -- safe
print({} == {}) -- two different tables are never equal
