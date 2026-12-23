<img src="assets/banner.svg" alt="luau-by-example, by BOX² Studio" width="100%" />

# Luau by example

**Learn Luau, the language of Roblox, by reading short programs that really run.**

[Français](README.fr.md) · by [BOX² Studio](https://github.com/Babouche06610)

17 lessons of about one minute, then 5 Roblox scripts you will actually use. The output under each lesson comes from running the file, and is checked again on every change.

To try a lesson, paste it in a Script in Roblox Studio and press Play, or run `luau lessons/01-variables.luau` with the [Luau command](https://github.com/luau-lang/luau/releases).

## Lessons

1. [Variables](#l1)
2. [Strings](#l2)
3. [Conditions](#l3)
4. [Loops](#l4)
5. [Functions](#l5)
6. [Lists](#l6)
7. [Dictionaries](#l7)
8. [Tables are shared](#l8)
9. [Scope and closures](#l9)
10. [Dealing with nil](#l10)
11. [Errors](#l11)
12. [Metatables](#l12)
13. [Classes](#l13)
14. [Types](#l14)
15. [Sorting and picking](#l15)
16. [Coroutines](#l16)
17. [Project: loot boxes](#l17)

<a id="l1"></a>

### 1. Variables

Always write `local`. Without it the variable is global: slower, and any other line of the script can overwrite it by accident.

```lua
local name = "Builderman"
local coins = 100
local isVip = false
local pet = nil -- nil means "nothing here"

coins += 50 -- same as coins = coins + 50

print(name, coins, isVip, pet)
print(type(name), type(coins), type(isVip), type(pet))
```

<details><summary>Output</summary>

```text
Builderman	150	false	nil
string	number	boolean	nil
```

</details>

<a id="l2"></a>

### 2. Strings

Backticks let you put values straight into text. `#` gives the length.

```lua
local player = "Noob"
local level = 7

print(`{player} is level {level}, next: {level + 1}`)
print("Hello " .. player) -- the old way: joining with ..
print(#player, string.upper(player))
print(string.format("%.2f", 3.14159)) -- 2 decimals
print(string.split("sword,shield,potion", ",")[2])
```

<details><summary>Output</summary>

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

Only `false` and `nil` count as false. **`0` and `""` count as true**, unlike in JavaScript or Python.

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

<details><summary>Output</summary>

```text
hurt
red
0 is true here!
false
```

</details>

<a id="l4"></a>

### 4. Loops

Three loops cover almost everything. `continue` skips to the next turn, `break` stops.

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

<details><summary>Output</summary>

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

### 5. Functions

A function can give back several values at once. Missing arguments are `nil`, so handle defaults yourself.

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

<details><summary>Output</summary>

```text
60	false
100	true
10
```

</details>

<a id="l6"></a>

### 6. Lists

Everything that holds several values is a **table**. Lists start at **1**, not 0.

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

<details><summary>Output</summary>

```text
sword	3
sword, potion
2
1	sword
2	potion
```

</details>

<a id="l7"></a>

### 7. Dictionaries

The same tables, with names instead of numbers. **`#` does not count them** and their order in a loop is not guaranteed.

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

<details><summary>Output</summary>

```text
100	nil	300
0
3
```

</details>

<a id="l8"></a>

### 8. Tables are shared

`=` does not copy a table, it gives it a second name. Probably the bug that costs beginners the most time. Use `table.clone`, which only copies the first level.

```lua
local original = { coins = 10 }
local sameTable = original
local copy = table.clone(original)

sameTable.coins = 999

print(original.coins) -- changed too!
print(copy.coins) -- safe
print({} == {}) -- two different tables are never equal
```

<details><summary>Output</summary>

```text
999
10
false
```

</details>

<a id="l9"></a>

### 9. Scope and closures

A `local` only exists inside its block. A function remembers the variables around it, which makes private data easy.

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

<details><summary>Output</summary>

```text
nil
1	2	1
```

</details>

<a id="l10"></a>

### 10. Dealing with nil

"attempt to index nil" is the most common error in Luau. It means the thing **before** the dot does not exist.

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

<details><summary>Output</summary>

```text
0
true
false
```

</details>

<a id="l11"></a>

### 11. Errors

`pcall` runs a function without letting an error stop your script. Use it around anything that can fail for reasons you do not control, like saving data.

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

<details><summary>Output</summary>

```text
true	saved 100 coins
false	nothing to save
Try again later:	nothing to save
```

</details>

<a id="l12"></a>

### 12. Metatables

A metatable tells Luau what to do when a table meets something it cannot handle. `__index` answers "this key does not exist, where do I look?".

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

<details><summary>Output</summary>

```text
100	50
Vec(3)
```

</details>

<a id="l13"></a>

### 13. Classes

Luau has no `class` keyword: you build one with `__index`. Watch the colon: `dog:bark()` is short for `dog.bark(dog)`.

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

<details><summary>Output</summary>

```text
Rex	15
0
```

</details>

<a id="l14"></a>

### 14. Types

Optional, but they catch typos before you even press Play. Put `--!strict` on the first line. `?` means "or nil".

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

<details><summary>Output</summary>

```text
Sword (rare): 100
```

</details>

<a id="l15"></a>

### 15. Sorting and picking

`table.sort` changes the table itself. The function answers one question: "does `a` go before `b`?". Use `<` or `>`, never `<=`.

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

<details><summary>Output</summary>

```text
1	Bob	95
2	Cid	70
3	Ana	40
Bob Cid
```

</details>

<a id="l16"></a>

### 16. Coroutines

A function that can pause and continue later. On Roblox, `task.wait` and `task.spawn` are built on this idea.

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

<details><summary>Output</summary>

```text
phase 1
(the player drinks a potion)
phase 2
defeated
dead
```

</details>

<a id="l17"></a>

### 17. Project: loot boxes

Everything together: rare items drop less often. The seed makes the result the same every time, handy for testing.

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

<details><summary>Output</summary>

```text
true
79	% common
```

</details>

## Then, on Roblox

These need Roblox Studio, so unlike the lessons above they are **not** run automatically.

### A coin counter on the leaderboard

**Script** in `ServerScriptService`. The folder must be called exactly `leaderstats`.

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

### A coin you can pick up

**Script** inside a Part (anchored!). `Touched` fires many times per second, so `taken` makes sure the coin only counts once.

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

### Saving data

**Script** in `ServerScriptService`, used with the leaderboard above. In Studio, turn on *Enable Studio Access to API Services*. If loading fails we do **not** save, otherwise a Roblox outage would wipe the player's progress.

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

### A shop cheaters cannot abuse

**Script** in `ServerScriptService`, plus a RemoteEvent named `Buy` in `ReplicatedStorage`. Golden rule: the client asks, **the server decides**. Never let the client send the price.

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

### A door that slides open

**Script** inside a Part (anchored) that also contains a ProximityPrompt.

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

## Contributing

Found a mistake, or have a better example? Edit the file in `lessons/` or `roblox/`, not the README, then run `python3 build.py`. Keep lessons under about 30 lines and teach one thing at a time.

To go further: [official Luau docs](https://luau.org) · [Roblox Creator Hub](https://create.roblox.com/docs)

If a lesson helped you, a star helps the next person find it. More guides from [BOX² Studio](https://github.com/Babouche06610): [errors-explained](https://github.com/Babouche06610/errors-explained) · [Discord](https://discord.gg/krqDb83zG6) · [Support us](https://buymeacoffee.com/box2studio)

**The BOX² Studio team:** Babouche (founder, lead developer) · killian.maro (co-lead developer) · slimecarlate (CMO) · SirMacFrog (designer) · lilayo (administrator)

MIT license. Not affiliated with Roblox Corporation.
