--[[
title: Functions
titre: Fonctions

en: A function can give back several values at once. Missing arguments are `nil`, so handle defaults yourself.

fr: Une fonction peut renvoyer plusieurs valeurs d'un coup. Un argument oublié vaut `nil` : à toi de prévoir une valeur par défaut.
]]

local function heal(health, amount)
	amount = amount or 10 -- default value
	local new = math.min(health + amount, 100)
	return new, new == 100
end

print(heal(50))
local health, isFull = heal(95, 20)
print(health, isFull)

local function sum(...) -- any number of arguments
	local total = 0
	for _, value in { ... } do
		total += value
	end
	return total
end
print(sum(1, 2, 3, 4))
