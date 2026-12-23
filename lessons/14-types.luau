--!strict
--[[
title: Types
titre: Types

en: Optional, but they catch typos before you even press Play. Put `--!strict` on the first line. `?` means "or nil".

fr: Facultatifs, mais ils attrapent les fautes de frappe avant même d'appuyer sur Play. Mets `--!strict` en première ligne. `?` veut dire « ou nil ».
]]

type Item = {
	name: string,
	price: number,
	rarity: "common" | "rare", -- only these two
	owner: string?, -- can be nil
}

local function describe(item: Item): string
	return `{item.name} ({item.rarity}): {item.price}`
end

local sword: Item = { name = "Sword", price = 100, rarity = "rare" }
print(describe(sword))
-- describe({ nam = "Sword" })  --> underlined in red in your editor
