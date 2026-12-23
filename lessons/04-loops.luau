--[[
title: Loops
titre: Boucles

en: Three loops cover almost everything. `continue` skips to the next turn, `break` stops.

fr: Trois boucles couvrent presque tout. `continue` passe au tour suivant, `break` arrête.
]]

for i = 1, 3 do
	print("turn", i)
end

for i = 10, 0, -5 do -- start, end, step
	print("countdown", i)
end

local n = 0
while true do
	n += 1
	if n == 2 then continue end
	if n > 4 then break end
	print("while", n)
end
