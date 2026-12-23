--[[
title: Scope and closures
titre: Portée et fermetures

en: A `local` only exists inside its block. A function remembers the variables around it, which makes private data easy.

fr: Une variable `local` n'existe que dans son bloc. Une fonction se souvient des variables autour d'elle : pratique pour des données privées.
]]

do
	local secret = "only in here"
end
print(secret) -- nil

local function newCounter()
	local count = 0 -- nobody outside can touch it
	return function()
		count += 1
		return count
	end
end

local a, b = newCounter(), newCounter()
print(a(), a(), b())
