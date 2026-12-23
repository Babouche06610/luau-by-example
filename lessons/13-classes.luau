--[[
title: Classes
titre: Classes

en: Luau has no `class` keyword: you build one with `__index`. Watch the colon: `dog:bark()` is short for `dog.bark(dog)`.

fr: Luau n'a pas de mot-clé `class` : on en fabrique une avec `__index`. Attention aux deux-points : `dog:bark()` est un raccourci pour `dog.bark(dog)`.
]]

local Pet = {}
Pet.__index = Pet

function Pet.new(name)
	return setmetatable({ name = name, xp = 0 }, Pet)
end

function Pet:feed(amount) -- the colon adds a hidden "self"
	self.xp += amount
	return self -- lets you chain calls
end

local dog = Pet.new("Rex")
dog:feed(10):feed(5)
print(dog.name, dog.xp)
print(Pet.new("Mia").xp) -- each pet has its own data
