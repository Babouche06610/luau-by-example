--[[
title: Coroutines
titre: Coroutines

en: A function that can pause and continue later. On Roblox, `task.wait` and `task.spawn` are built on this idea.

fr: Une fonction qui peut faire une pause et reprendre plus tard. Sur Roblox, `task.wait` et `task.spawn` reposent sur cette idée.
]]

local boss = coroutine.create(function()
	print("phase 1")
	coroutine.yield() -- pause here
	print("phase 2")
	coroutine.yield()
	print("defeated")
end)

coroutine.resume(boss)
print("(the player drinks a potion)")
coroutine.resume(boss)
coroutine.resume(boss)
print(coroutine.status(boss))
