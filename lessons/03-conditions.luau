--[[
title: Conditions
titre: Conditions

en: Only `false` and `nil` count as false. **`0` and `""` count as true**, unlike in JavaScript or Python.

fr: Seuls `false` et `nil` comptent comme faux. **`0` et `""` comptent comme vrais**, contrairement à JavaScript ou Python.
]]

local health = 35

if health <= 0 then
	print("dead")
elseif health < 50 then
	print("hurt")
else
	print("fine")
end

-- if/else that gives back a value
local color = if health < 50 then "red" else "green"
print(color)

if 0 then print("0 is true here!") end
print(health ~= 35) -- "not equal" is ~= and not !=
