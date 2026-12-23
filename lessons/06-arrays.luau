--[[
title: Lists
titre: Listes

en: Everything that holds several values is a **table**. Lists start at **1**, not 0.

fr: Tout ce qui contient plusieurs valeurs est une **table**. Les listes commencent à **1**, pas à 0.
]]

local inventory = { "sword", "shield" }

table.insert(inventory, "potion")
print(inventory[1], #inventory)

table.remove(inventory, 2) -- removes the shield, the rest moves up
print(table.concat(inventory, ", "))
print(table.find(inventory, "potion")) -- its position, or nil

for index, item in inventory do
	print(index, item)
end
