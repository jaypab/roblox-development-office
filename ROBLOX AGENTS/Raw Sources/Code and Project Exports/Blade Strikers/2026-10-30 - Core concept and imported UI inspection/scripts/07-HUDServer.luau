-- Server side for the HUD windows: saving, group/daily/time rewards, codes, lucky wheel, shop.
-- State the client shows is mirrored on Player attributes.
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage:WaitForChild("HUDConfig"))
local request = ReplicatedStorage:WaitForChild("HUDRequest")
local notify = ReplicatedStorage:WaitForChild("HUDNotify")

-- Codes live on the server only so players can't read them.
local CODES = {
	RELEASE = {Cash = 25000},
	SPIN = {Spins = 3},
	WELCOME = {Cash = 100000},
}

local okStore, store = pcall(function() return DataStoreService:GetDataStore("PlayerData_v1") end)
if not okStore then store = nil end
local data = {}

local function format(n)
	local suffixes = {"", "K", "M", "B", "T"}
	local i = 1
	while n >= 1000 and i < #suffixes do n /= 1000 i += 1 end
	return (if i == 1 then tostring(math.floor(n)) else string.format("%g", math.floor(n * 100) / 100)) .. suffixes[i]
end

local function cashOf(player)
	local stats = player:FindFirstChild("leaderstats")
	return stats and stats:FindFirstChild("Cash")
end

local function sync(player)
	local d = data[player]
	if not d then return end
	player:SetAttribute("Spins", d.Spins)
	player:SetAttribute("NextFreeSpin", d.NextFreeSpin)
	player:SetAttribute("DailyDay", d.DailyDay)
	player:SetAttribute("DailyNext", d.DailyNext)
	player:SetAttribute("GroupClaimed", d.GroupClaimed)
	local claimed = {}
	for i in d.TimeClaimed do table.insert(claimed, tostring(i)) end
	player:SetAttribute("TimeClaimed", table.concat(claimed, ","))
	for key in d.Passes do player:SetAttribute("Pass_" .. key, true) end
end

-- Gives a reward table {Cash = n, Spins = n} and returns a short description.
local function grant(player, reward)
	local d = data[player]
	local parts = {}
	if reward.Cash then
		local cash = cashOf(player)
		if cash then cash.Value += reward.Cash end
		table.insert(parts, "+" .. format(reward.Cash) .. " Cash")
	end
	if reward.Spins and d then
		d.Spins += reward.Spins
		table.insert(parts, "+" .. reward.Spins .. (if reward.Spins == 1 then " Spin" else " Spins"))
	end
	sync(player)
	return table.concat(parts, " & ")
end

local function save(player)
	local d = data[player]
	if not d or not store then return end
	local cash = cashOf(player)
	d.Cash = cash and cash.Value or d.Cash
	local saved = table.clone(d)
	saved.TimeClaimed = nil -- time rewards are per session
	pcall(function() store:SetAsync("u" .. player.UserId, saved) end)
end

Players.PlayerAdded:Connect(function(player)
	local saved
	if store then
		local ok, result = pcall(function() return store:GetAsync("u" .. player.UserId) end)
		if ok then saved = result end
	end
	saved = saved or {}
	local d = {
		Cash = saved.Cash or 0,
		Spins = saved.Spins or 1,
		NextFreeSpin = os.time() + Config.FreeSpinEvery,
		DailyDay = saved.DailyDay or 1,
		DailyNext = saved.DailyNext or 0,
		GroupClaimed = saved.GroupClaimed or false,
		Codes = saved.Codes or {},
		Passes = saved.Passes or {},
		TimeClaimed = {},
		JoinTime = os.time(),
	}
	data[player] = d
	local leaderstats = player:FindFirstChild("leaderstats") or Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	local cash = leaderstats:FindFirstChild("Cash") or Instance.new("NumberValue")
	cash.Name = "Cash"
	cash.Value = d.Cash
	cash.Parent = leaderstats
	leaderstats.Parent = player
	player:SetAttribute("JoinTime", d.JoinTime)
	sync(player)
end)

Players.PlayerRemoving:Connect(function(player)
	save(player)
	data[player] = nil
end)
game:BindToClose(function()
	for _, player in Players:GetPlayers() do save(player) end
end)

-- Free spin every FreeSpinEvery seconds + autosave.
task.spawn(function()
	local tick = 0
	while true do
		task.wait(1)
		tick += 1
		local now = os.time()
		for player, d in data do
			if now >= d.NextFreeSpin then
				d.NextFreeSpin = now + Config.FreeSpinEvery
				d.Spins += 1
				sync(player)
				notify:FireClient(player, "Toast", "You received 1 free spin!")
			end
			if tick % 60 == 0 then save(player) end
		end
	end
end)

local function pickWheel()
	local total = 0
	for _, s in Config.Wheel do total += s.Weight end
	local roll = math.random() * total
	for i, s in Config.Wheel do
		roll -= s.Weight
		if roll <= 0 then return i end
	end
	return #Config.Wheel
end

local spinning = {}
local actions = {}

function actions.JoinGroup(player, d)
	if d.GroupClaimed then return {ok = false, msg = "Already claimed!"} end
	if Config.GroupId ~= 0 then
		local ok, inGroup = pcall(player.IsInGroup, player, Config.GroupId)
		if not (ok and inGroup) then return {ok = false, needJoin = true, msg = "Join the group first!"} end
	end
	d.GroupClaimed = true
	return {ok = true, msg = grant(player, Config.GroupReward)}
end

function actions.Claim(player, d, arg)
	local kind, index = arg.Kind, tonumber(arg.Index)
	local now = os.time()
	if kind == "Daily" then
		if index ~= d.DailyDay then return {ok = false, msg = "Come back on Day " .. index .. "!"} end
		if now < d.DailyNext then return {ok = false, msg = "Come back tomorrow!"} end
		local msg = grant(player, Config.Daily[index])
		d.DailyDay = index % #Config.Daily + 1
		d.DailyNext = now + 86400
		sync(player)
		return {ok = true, msg = msg}
	elseif kind == "Time" then
		local reward = Config.Time[index]
		if not reward or d.TimeClaimed[index] then return {ok = false, msg = "Already claimed!"} end
		if now - d.JoinTime < reward.At then return {ok = false, msg = "Keep playing to unlock!"} end
		d.TimeClaimed[index] = true
		return {ok = true, msg = grant(player, reward)}
	end
	return {ok = false}
end

function actions.RedeemCode(player, d, arg)
	local code = string.upper((tostring(arg or "")):gsub("%s", ""))
	local reward = CODES[code]
	if not reward then return {ok = false, msg = "Invalid code!"} end
	if d.Codes[code] then return {ok = false, msg = "Code already used!"} end
	d.Codes[code] = true
	return {ok = true, msg = "Code redeemed! " .. grant(player, reward)}
end

function actions.Spin(player, d)
	if spinning[player] then return {ok = false} end
	if d.Spins <= 0 then return {ok = false, msg = "No spins left!"} end
	d.Spins -= 1
	sync(player)
	local index = pickWheel()
	spinning[player] = true
	task.delay(4.6, function()
		spinning[player] = nil
		if data[player] then
			notify:FireClient(player, "Toast", "You won " .. Config.Wheel[index].Label .. "!")
			grant(player, Config.Wheel[index])
		end
	end)
	return {ok = true, index = index}
end

-- Gifting: remember who the buyer is gifting to, then the gift product purchase delivers it.
local pendingGift = {}
function actions.Gift(player, d, arg)
	local key = arg and arg.Key
	local product = Config.Products[key]
	if not product then return {ok = false} end
	local target
	for _, other in Players:GetPlayers() do
		if other.UserId == arg.UserId or (arg.Name and (string.lower(other.Name) == string.lower(arg.Name) or string.lower(other.DisplayName) == string.lower(arg.Name))) then
			target = other
		end
	end
	if not target then return {ok = false, msg = "Player not found in this server!"} end
	if target == player then return {ok = false, msg = "You can't gift yourself!"} end
	if product.Kind == "Pass" and data[target] and data[target].Passes[key] then
		return {ok = false, msg = target.DisplayName .. " already owns it!"}
	end
	if (product.GiftId or 0) == 0 then return {ok = false, msg = "Add the " .. key .. " GiftId in HUDConfig"} end
	pendingGift[player] = {Target = target.UserId, Key = key}
	return {ok = true, productId = product.GiftId}
end

request.OnServerInvoke = function(player, action, arg)
	local d = data[player]
	local handler = actions[action]
	if not d or not handler then return {ok = false} end
	local ok, result = pcall(handler, player, d, arg)
	return if ok then result else {ok = false, msg = "Something went wrong"}
end

-- Purchases
local byProductId = {}
for key, p in Config.Products do
	if p.Kind == "Product" and p.Id ~= 0 then byProductId[p.Id] = key end
end
local byGiftId = {}
for key, p in Config.Products do
	if (p.GiftId or 0) ~= 0 then byGiftId[p.GiftId] = key end
end
MarketplaceService.ProcessReceipt = function(receipt)
	local player = Players:GetPlayerByUserId(receipt.PlayerId)
	local giftKey = byGiftId[receipt.ProductId]
	if giftKey then
		local pending = player and pendingGift[player]
		local target = pending and Players:GetPlayerByUserId(pending.Target)
		if not player or not target or not data[target] then return Enum.ProductPurchaseDecision.NotProcessedYet end
		pendingGift[player] = nil
		local product = Config.Products[giftKey]
		if product.Kind == "Pass" then
			data[target].Passes[giftKey] = true
			sync(target)
		else
			grant(target, product)
		end
		save(target)
		notify:FireClient(target, "Toast", player.DisplayName .. " gifted you " .. giftKey .. "!")
		notify:FireClient(player, "Toast", "Gift sent to " .. target.DisplayName .. "!")
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	local key = byProductId[receipt.ProductId]
	if not player or not key or not data[player] then return Enum.ProductPurchaseDecision.NotProcessedYet end
	local msg = grant(player, Config.Products[key])
	notify:FireClient(player, "Toast", "Purchased! " .. msg)
	save(player)
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, bought)
	if not bought or not data[player] then return end
	for key, p in Config.Products do
		if p.Kind == "Pass" and p.Id == passId then
			data[player].Passes[key] = true
			sync(player)
			notify:FireClient(player, "Toast", key .. " unlocked!")
		end
	end
end)

