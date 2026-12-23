--[[
title: Dictionaries
titre: Dictionnaires

en: The same tables, with names instead of numbers. **`#` does not count them** and their order in a loop is not guaranteed.

fr: Les mêmes tables, avec des noms à la place des numéros. **`#` ne les compte pas** et leur ordre dans une boucle n'est pas garanti.
]]

local prices = { sword = 100, shield = 80 }

prices.potion = 25 -- add
prices.shield = nil -- remove
prices["big sword"] = 300 -- needed when the name has a space

print(prices.sword, prices.shield, prices["big sword"])
print(#prices) -- 0, surprise!

local count = 0
for name, price in prices do
	count += 1
end
print(count)
