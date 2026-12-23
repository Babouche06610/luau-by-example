<img src="assets/banner.svg" alt="luau-by-example, by BOX² Studio" width="100%" />

# Luau par l'exemple

**Apprends Luau, le langage de Roblox, avec de petits programmes qui tournent vraiment.**

[English](README.md) · par [BOX² Studio](https://github.com/Babouche06610)

17 leçons d'environ une minute, puis 5 scripts Roblox qui te serviront pour de vrai. Le résultat affiché sous chaque leçon vient de l'exécution du fichier, et il est revérifié à chaque modification.

Pour essayer une leçon, colle-la dans un Script de Roblox Studio et appuie sur Play, ou lance `luau lessons/01-variables.luau` avec la [commande Luau](https://github.com/luau-lang/luau/releases).

## Leçons

1. [Variables](#l1)
2. [Chaînes de texte](#l2)
3. [Conditions](#l3)
4. [Boucles](#l4)
5. [Fonctions](#l5)
6. [Listes](#l6)
7. [Dictionnaires](#l7)
8. [Les tables sont partagées](#l8)
9. [Portée et fermetures](#l9)
10. [Gérer nil](#l10)
11. [Erreurs](#l11)
12. [Métatables](#l12)
13. [Classes](#l13)
14. [Types](#l14)
15. [Trier et filtrer](#l15)
16. [Coroutines](#l16)
17. [Projet : coffres à butin](#l17)

<a id="l1"></a>

### 1. Variables

Écris toujours `local`. Sans lui, la variable est globale : plus lente, et n'importe quelle autre ligne du script peut l'écraser par accident.

```lua
local name = "Builderman"
local coins = 100
local isVip = false
local pet = nil -- nil means "nothing here"

coins += 50 -- same as coins = coins + 50

print(name, coins, isVip, pet)
print(type(name), type(coins), type(isVip), type(pet))
```

<details><summary>Résultat</summary>

```text
Builderman	150	false	nil
string	number	boolean	nil
```

</details>

<a id="l2"></a>

### 2. Chaînes de texte

Les accents graves permettent de glisser des valeurs directement dans le texte. `#` donne la longueur.

```lua
local player = "Noob"
local level = 7

print(`{player} is level {level}, next: {level + 1}`)
print("Hello " .. player) -- the old way: joining with ..
print(#player, string.upper(player))
print(string.format("%.2f", 3.14159)) -- 2 decimals
print(string.split("sword,shield,potion", ",")[2])
```

<details><summary>Résultat</summary>

```text
Noob is level 7, next: 8
Hello Noob
4	NOOB
3.14
shield
```

</details>

<a id="l3"></a>

### 3. Conditions

Seuls `false` et `nil` comptent comme faux. **`0` et `""` comptent comme vrais**, contrairement à JavaScript ou Python.

```lua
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
```

<details><summary>Résultat</summary>

```text
hurt
red
0 is true here!
false
```

</details>

<a id="l4"></a>

### 4. Boucles

Trois boucles couvrent presque tout. `continue` passe au tour suivant, `break` arrête.

```lua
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
```

<details><summary>Résultat</summary>

```text
turn	1
turn	2
turn	3
countdown	10
countdown	5
countdown	0
while	1
while	3
while	4
```

</details>

<a id="l5"></a>

### 5. Fonctions

Une fonction peut renvoyer plusieurs valeurs d'un coup. Un argument oublié vaut `nil` : à toi de prévoir une valeur par défaut.

```lua
local function heal(health, amount)
	amount = amount or 10 -- default value
	local new = math.min(health + amount, 100)
	return new, new == 100
end

print(heal(50))
local health, isFull = heal(95, 20)
print(health, isFull)

local function sum(...) -- any number of arguments
	local total = 0
	for _, value in { ... } do
		total += value
	end
	return total
end
print(sum(1, 2, 3, 4))
```

<details><summary>Résultat</summary>

```text
60	false
100	true
10
```

</details>

<a id="l6"></a>

### 6. Listes

Tout ce qui contient plusieurs valeurs est une **table**. Les listes commencent à **1**, pas à 0.

```lua
local inventory = { "sword", "shield" }

table.insert(inventory, "potion")
print(inventory[1], #inventory)

table.remove(inventory, 2) -- removes the shield, the rest moves up
print(table.concat(inventory, ", "))
print(table.find(inventory, "potion")) -- its position, or nil

for index, item in inventory do
	print(index, item)
end
```

<details><summary>Résultat</summary>

```text
sword	3
sword, potion
2
1	sword
2	potion
```

</details>

<a id="l7"></a>

### 7. Dictionnaires

Les mêmes tables, avec des noms à la place des numéros. **`#` ne les compte pas** et leur ordre dans une boucle n'est pas garanti.

```lua
local prices = { sword = 100, shield = 80 }

prices.potion = 25 -- add
prices.shield = nil -- remove
prices["big sword"] = 300 -- needed when the name has a space

print(prices.sword, prices.shield, prices["big sword"])
print(#prices) -- 0, surprise!

local count = 0
for name, price in prices do
	count += 1
end
print(count)
```

<details><summary>Résultat</summary>

```text
100	nil	300
0
3
```

</details>

<a id="l8"></a>

### 8. Les tables sont partagées

`=` ne copie pas une table, il lui donne un deuxième nom. Sans doute le bug qui fait perdre le plus de temps aux débutants. Utilise `table.clone`, qui ne copie que le premier niveau.

```lua
local original = { coins = 10 }
local sameTable = original
local copy = table.clone(original)

sameTable.coins = 999

print(original.coins) -- changed too!
print(copy.coins) -- safe
print({} == {}) -- two different tables are never equal
```

<details><summary>Résultat</summary>

```text
999
10
false
```

</details>

<a id="l9"></a>

### 9. Portée et fermetures

Une variable `local` n'existe que dans son bloc. Une fonction se souvient des variables autour d'elle : pratique pour des données privées.

```lua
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
```

<details><summary>Résultat</summary>

```text
nil
1	2	1
```

</details>

<a id="l10"></a>

### 10. Gérer nil

« attempt to index nil » est l'erreur la plus courante en Luau. Elle veut dire que la chose **avant** le point n'existe pas.

```lua
local player = { name = "Noob" } -- no "stats" in there

-- print(player.stats.coins)  --> error: attempt to index nil

local coins = player.stats and player.stats.coins or 0
print(coins)

-- Beware: "or" also replaces false
local settings = { music = false }
print(settings.music or true) -- true, wrong!
print(if settings.music == nil then true else settings.music)
```

<details><summary>Résultat</summary>

```text
0
true
false
```

</details>

<a id="l11"></a>

### 11. Erreurs

`pcall` lance une fonction sans qu'une erreur arrête ton script. Utilise-le autour de tout ce qui peut rater sans que tu y puisses rien, comme une sauvegarde.

```lua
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
```

<details><summary>Résultat</summary>

```text
true	saved 100 coins
false	nothing to save
Try again later:	nothing to save
```

</details>

<a id="l12"></a>

### 12. Métatables

Une métatable dit à Luau quoi faire quand une table tombe sur quelque chose qu'elle ne sait pas gérer. `__index` répond à « cette clé n'existe pas, où je cherche ? ».

```lua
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
```

<details><summary>Résultat</summary>

```text
100	50
Vec(3)
```

</details>

<a id="l13"></a>

### 13. Classes

Luau n'a pas de mot-clé `class` : on en fabrique une avec `__index`. Attention aux deux-points : `dog:bark()` est un raccourci pour `dog.bark(dog)`.

```lua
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
```

<details><summary>Résultat</summary>

```text
Rex	15
0
```

</details>

<a id="l14"></a>

### 14. Types

Facultatifs, mais ils attrapent les fautes de frappe avant même d'appuyer sur Play. Mets `--!strict` en première ligne. `?` veut dire « ou nil ».

```lua
--!strict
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
```

<details><summary>Résultat</summary>

```text
Sword (rare): 100
```

</details>

<a id="l15"></a>

### 15. Trier et filtrer

`table.sort` modifie la table elle-même. La fonction répond à une question : « `a` passe-t-il avant `b` ? ». Utilise `<` ou `>`, jamais `<=`.

```lua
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
```

<details><summary>Résultat</summary>

```text
1	Bob	95
2	Cid	70
3	Ana	40
Bob Cid
```

</details>

<a id="l16"></a>

### 16. Coroutines

Une fonction qui peut faire une pause et reprendre plus tard. Sur Roblox, `task.wait` et `task.spawn` reposent sur cette idée.

```lua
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
```

<details><summary>Résultat</summary>

```text
phase 1
(the player drinks a potion)
phase 2
defeated
dead
```

</details>

<a id="l17"></a>

### 17. Projet : coffres à butin

Tout ensemble : les objets rares tombent moins souvent. La graine rend le résultat identique à chaque fois, pratique pour tester.

```lua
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
```

<details><summary>Résultat</summary>

```text
true
79	% common
```

</details>

## Ensuite, sur Roblox

Ces scripts ont besoin de Roblox Studio : contrairement aux leçons, ils ne sont **pas** exécutés automatiquement.

### Un compteur de pièces au classement

**Script** dans `ServerScriptService`. Le dossier doit s'appeler exactement `leaderstats`.

```lua
local Players = game:GetService("Players")

local function onPlayerAdded(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Parent = stats

	stats.Parent = player
end

Players.PlayerAdded:Connect(onPlayerAdded)
-- Players who joined before this script started
for _, player in Players:GetPlayers() do
	onPlayerAdded(player)
end
```

### Une pièce à ramasser

**Script** dans une Part (ancrée !). `Touched` se déclenche plusieurs fois par seconde : `taken` garantit que la pièce ne compte qu'une fois.

```lua
local Players = game:GetService("Players")
local coin = script.Parent
local taken = false

coin.Touched:Connect(function(hit)
	local player = Players:GetPlayerFromCharacter(hit.Parent)
	local stats = player and player:FindFirstChild("leaderstats")
	if taken or not stats then
		return
	end
	taken = true
	stats.Coins.Value += 1

	coin.Transparency = 1
	task.wait(5)
	coin.Transparency = 0
	taken = false
end)
```

### Sauvegarder les données

**Script** dans `ServerScriptService`, à utiliser avec le classement ci-dessus. Dans Studio, active *Enable Studio Access to API Services*. Si le chargement échoue, on ne sauvegarde **pas** : sinon une panne de Roblox effacerait la progression du joueur.

```lua
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local store = DataStoreService:GetDataStore("Coins_v1")
local loaded = {}

local function load(player)
	local coins = player:WaitForChild("leaderstats"):WaitForChild("Coins")
	local ok, saved = pcall(store.GetAsync, store, `player_{player.UserId}`)
	if ok then
		coins.Value += saved or 0
		loaded[player] = true
	else
		warn("Could not load", player.Name, saved)
	end
end

local function save(player)
	if not loaded[player] then
		return
	end
	loaded[player] = nil
	local coins = player.leaderstats.Coins.Value
	local ok, message = pcall(store.SetAsync, store, `player_{player.UserId}`, coins)
	if not ok then
		warn("Could not save", player.Name, message)
	end
end

Players.PlayerAdded:Connect(load)
for _, player in Players:GetPlayers() do
	task.spawn(load, player)
end
Players.PlayerRemoving:Connect(save)
game:BindToClose(function() -- the server is shutting down
	for _, player in Players:GetPlayers() do
		save(player)
	end
end)
```

### Une boutique que les tricheurs ne peuvent pas abuser

**Script** dans `ServerScriptService`, plus un RemoteEvent nommé `Buy` dans `ReplicatedStorage`. Règle d'or : le client demande, **le serveur décide**. Ne laisse jamais le client envoyer le prix.

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PRICES = { Sword = 100, Shield = 80 } -- lives on the server only

ReplicatedStorage.Buy.OnServerEvent:Connect(function(player, itemName)
	-- A cheater can send anything: a number, a table, nothing at all...
	local price = typeof(itemName) == "string" and PRICES[itemName]
	local stats = player:FindFirstChild("leaderstats")
	if not price or not stats or stats.Coins.Value < price then
		return
	end
	stats.Coins.Value -= price
	print(player.Name, "bought", itemName)
end)

-- In a LocalScript, inside a button:
-- button.Activated:Connect(function()
--     game.ReplicatedStorage.Buy:FireServer("Sword")
-- end)
```

### Une porte qui coulisse

**Script** dans une Part (ancrée) qui contient aussi un ProximityPrompt.

```lua
local TweenService = game:GetService("TweenService")
local door = script.Parent
local prompt = door.ProximityPrompt

local closed = door.Position
local info = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local isOpen = false

prompt.Triggered:Connect(function()
	isOpen = not isOpen
	local goal = if isOpen then closed + Vector3.new(0, door.Size.Y, 0) else closed
	TweenService:Create(door, info, { Position = goal }):Play()
	prompt.ActionText = if isOpen then "Close" else "Open"
end)
```

## Contribuer

Une erreur, ou un meilleur exemple ? Modifie le fichier dans `lessons/` ou `roblox/`, pas le README, puis lance `python3 build.py`. Garde des leçons de moins de 30 lignes environ, avec une seule idée à la fois.

Pour aller plus loin : [doc officielle de Luau](https://luau.org) · [Roblox Creator Hub](https://create.roblox.com/docs)

Si une leçon t'a aidé, une étoile aide la personne suivante à trouver ce guide. Les autres guides de [BOX² Studio](https://github.com/Babouche06610) : [errors-explained](https://github.com/Babouche06610/errors-explained/blob/main/README.fr.md) · [Discord](https://discord.gg/krqDb83zG6) · [Nous soutenir](https://buymeacoffee.com/box2studio)

**L'équipe BOX² Studio :** Babouche (fondateur, lead dev) · killian.maro (co-lead dev) · slimecarlate (CMO) · SirMacFrog (designer) · lilayo (administrateur)

Licence MIT. Projet non affilié à Roblox Corporation.
