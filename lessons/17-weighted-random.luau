--[[
title: Project: loot boxes
titre: Projet : coffres à butin

en: Everything together: rare items drop less often. The seed makes the result the same every time, handy for testing.

fr: Tout ensemble : les objets rares tombent moins souvent. La graine rend le résultat identique à chaque fois, pratique pour tester.
]]

local loot = {
	{ name = "Common", weight = 79 },
	{ name = "Rare", weight = 20 },
	{ name = "Legendary", weight = 1 },
}

local function open()
	local total = 0
	for _, item in loot do
		total += item.weight
	end
	local roll = math.random() * total
	for _, item in loot do
		roll -= item.weight
		if roll < 0 then
			return item.name
		end
	end
	return loot[1].name
end

math.randomseed(42)
local counts = { Common = 0, Rare = 0, Legendary = 0 }
for _ = 1, 10000 do
	counts[open()] += 1
end
print(counts.Common > counts.Rare and counts.Rare > counts.Legendary)
print(math.round(counts.Common / 100), "% common")
