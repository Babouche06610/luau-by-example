--[[
title: Metatables
titre: Métatables

en: A metatable tells Luau what to do when a table meets something it cannot handle. `__index` answers "this key does not exist, where do I look?".

fr: Une métatable dit à Luau quoi faire quand une table tombe sur quelque chose qu'elle ne sait pas gérer. `__index` répond à « cette clé n'existe pas, où je cherche ? ».
]]

local defaults = { speed = 16, jump = 50 }
local fast = setmetatable({ speed = 100 }, { __index = defaults })
print(fast.speed, fast.jump) -- jump comes from defaults

local Vec = {}
Vec.__add = function(a, b)
	return setmetatable({ x = a.x + b.x }, Vec)
end
Vec.__tostring = function(v)
	return `Vec({v.x})`
end
print(setmetatable({ x = 1 }, Vec) + setmetatable({ x = 2 }, Vec))
