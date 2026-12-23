--[[
title: Sorting and picking
titre: Trier et filtrer

en: `table.sort` changes the table itself. The function answers one question: "does `a` go before `b`?". Use `<` or `>`, never `<=`.

fr: `table.sort` modifie la table elle-même. La fonction répond à une question : « `a` passe-t-il avant `b` ? ». Utilise `<` ou `>`, jamais `<=`.
]]

local players = {
	{ name = "Ana", score = 40 },
	{ name = "Bob", score = 95 },
	{ name = "Cid", score = 70 },
}

table.sort(players, function(a, b)
	return a.score > b.score -- best first
end)

for rank, p in players do
	print(rank, p.name, p.score)
end

local good = {}
for _, p in players do
	if p.score >= 50 then
		table.insert(good, p.name)
	end
end
print(table.concat(good, " "))
