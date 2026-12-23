--[[
title: Errors
titre: Erreurs

en: `pcall` runs a function without letting an error stop your script. Use it around anything that can fail for reasons you do not control, like saving data.

fr: `pcall` lance une fonction sans qu'une erreur arrête ton script. Utilise-le autour de tout ce qui peut rater sans que tu y puisses rien, comme une sauvegarde.
]]

local function save(data)
	if data == nil then
		error("nothing to save", 0)
	end
	return "saved " .. data
end

print(pcall(save, "100 coins"))
print(pcall(save, nil))

local ok, result = pcall(save, nil)
if not ok then
	print("Try again later:", result)
end
