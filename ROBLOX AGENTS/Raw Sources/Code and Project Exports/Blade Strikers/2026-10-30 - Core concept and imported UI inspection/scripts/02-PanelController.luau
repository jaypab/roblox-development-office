-- Opens/closes the HUD windows and drives their contents (daily, time, codes, wheel, shop, settings, toasts).
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local GroupService = game:GetService("GroupService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local gui = script.Parent
local player = Players.LocalPlayer
local Config = require(ReplicatedStorage:WaitForChild("HUDConfig"))
local request = ReplicatedStorage:WaitForChild("HUDRequest")
local notify = ReplicatedStorage:WaitForChild("HUDNotify")
local windows = gui:WaitForChild("Windows")
local toast = gui:WaitForChild("Toast")

local function setting(name, fallback)
	local value = script:GetAttribute(name)
	return if value == nil then fallback else value
end

local rgb = Color3.fromRGB
local function cs(a, b) return ColorSequence.new(a, b) end
local themes = {
	Green = {Base = rgb(20, 120, 30), Fill = cs(rgb(150, 255, 90), rgb(50, 205, 40)), Ring = cs(rgb(90, 255, 100), Color3.new(1, 1, 1))},
	Gray = {Base = rgb(40, 40, 45), Fill = cs(rgb(150, 150, 155), rgb(90, 90, 95)), Ring = cs(rgb(130, 130, 135), rgb(200, 200, 200))},
	Silver = {Base = rgb(70, 75, 85), Fill = cs(rgb(120, 230, 140), rgb(60, 170, 90)), Ring = cs(rgb(200, 255, 210), Color3.new(1, 1, 1))},
}
local function setButton(button, text, themeName)
	local theme = themes[themeName]
	button.Label.Text = text
	if button:GetAttribute("Theme") == themeName then return end
	button:SetAttribute("Theme", themeName)
	button.BackgroundColor3 = theme.Base
	button.ButtonBackground.BackgroundGradient.Color = theme.Fill
	button.ButtonBackground.InnerStroke.InnerStrokeGradient.Color = theme.Ring
end

local function clock(seconds)
	seconds = math.max(0, math.floor(seconds))
	local h, m, s = seconds // 3600, seconds % 3600 // 60, seconds % 60
	return if h > 0 then string.format("%02d:%02d:%02d", h, m, s) else string.format("%02d:%02d", m, s)
end

-- Toast banner
-- Toast: tile banner pops in at the top, waits, pops out and always hides (re-showing restarts it).
local toastScale = toast:WaitForChild("ToastScale")
local toastIcon = toast:FindFirstChild("Icon")
local toastFill = toast:WaitForChild("ButtonBackground"):WaitForChild("BackgroundGradient")
local toastRing = toast.ButtonBackground:WaitForChild("InnerStroke"):WaitForChild("InnerStrokeGradient")
local GOOD = {Base = rgb(20, 120, 30), Fill = ColorSequence.new(rgb(150, 255, 90), rgb(50, 205, 40)), Ring = ColorSequence.new(rgb(90, 255, 100), Color3.new(1, 1, 1))}
local BAD = {Base = rgb(150, 10, 40), Fill = ColorSequence.new(rgb(255, 90, 120), rgb(225, 25, 60)), Ring = ColorSequence.new(rgb(255, 60, 90), Color3.new(1, 1, 1))}
local INFO = {Base = rgb(15, 55, 160), Fill = ColorSequence.new(rgb(100, 190, 255), rgb(25, 100, 235)), Ring = ColorSequence.new(rgb(70, 160, 255), Color3.new(1, 1, 1))}
local toastStamp = 0
local function showToast(text, color)
	toastStamp += 1
	local stamp = toastStamp
	local theme = if color == nil then GOOD elseif color.R > color.B then BAD else INFO
	toast.BackgroundColor3 = theme.Base
	toastFill.Color = theme.Fill
	toastRing.Color = theme.Ring
	toast.Message.Text = text
	if toastIcon then
		local lower = string.lower(text)
		toastIcon.Image = if lower:find("spin") then "rbxassetid://111942065718252"
			elseif lower:find("cash") then "rbxassetid://121787272382680"
			elseif lower:find("gift") then "rbxassetid://134147866725145"
			else "rbxassetid://72746667823453"
	end
	toast.Visible = true
	toastScale.Scale = 0.4
	TweenService:Create(toastScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	task.delay(setting("ToastTime", 2.6), function()
		if stamp ~= toastStamp then return end
		local hide = TweenService:Create(toastScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
		hide:Play()
		hide.Completed:Wait()
		if stamp == toastStamp then toast.Visible = false end
	end)
end
notify.OnClientEvent:Connect(function(kind, text)
	if kind == "Toast" then showToast(text) end
end)
local function result(res)
	if res and res.msg then showToast(res.msg, if res.ok then nil else rgb(220, 50, 60)) end
end

-- Windows: one open at a time, pop in/out, background blur, whoosh on open / soft click on close
local function makeSound(name, id, volume, speed)
	local sound = Instance.new("Sound")
	sound.Name = name
	sound.SoundId = id
	sound.Volume = volume
	sound.PlaybackSpeed = speed
	sound.Parent = gui
	return sound
end
local openSound = makeSound("OpenSound", setting("OpenSoundId", "rbxassetid://80984744279155"), 0.18, 1.35)
local closeSound = makeSound("CloseSound", setting("CloseSoundId", "rbxassetid://138409154614452"), 0.45, 0.9)
local blur = Instance.new("BlurEffect")
blur.Name = "HUDBlur"
blur.Size = 0
blur.Parent = Lighting
local current
local function close()
	local win = current
	if not win then return end
	current = nil
	closeSound:Play()
	TweenService:Create(blur, TweenInfo.new(0.2), {Size = 0}):Play()
	local pop = TweenService:Create(win.PopScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
	pop:Play()
	pop.Completed:Wait()
	if current ~= win then win.Visible = false end
end
local function open(name)
	local other = gui:FindFirstChild(name) or player.PlayerGui:FindFirstChild(name)
	if other and not other:GetAttribute("Window") and other:FindFirstChild("Open") then
		close()
		other.Open:Fire()
		return
	end
	local win = windows:FindFirstChild(name)
	if not win then return end
	if current == win then close() return end
	if current then current.Visible = false end
	current = win
	openSound.TimePosition = 0
	openSound:Play()
	win.Visible = true
	win.PopScale.Scale = 0.6
	TweenService:Create(win.PopScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(blur, TweenInfo.new(0.25), {Size = setting("BlurSize", 16)}):Play()
end
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.Escape then close() end
end)

-- Lucky wheel
local wheelWin = windows:WaitForChild("WheelWindow")
local spinner = wheelWin:WaitForChild("Spinner")
local spinning = false
local pointer = wheelWin:WaitForChild("Pointer")
local pointerRest = pointer.Rotation
local tickSound = Instance.new("Sound")
tickSound.Name = "WheelTick"
tickSound.SoundId = setting("WheelTickSoundId", "rbxassetid://122966251252708")
tickSound.Volume = 0.6
tickSound.Parent = gui
local spinSound = Instance.new("Sound")
spinSound.Name = "WheelSpinSound"
spinSound.SoundId = setting("WheelSpinSoundId", "rbxassetid://9120657954")
spinSound.Volume = setting("WheelSpinVolume", 0.35)
spinSound.Parent = gui
-- Each black divider passing the arrow: the arrow kicks back and a tick plays.
local function watchDividers()
	local step = 360 / #Config.Wheel
	local lastSlot = math.floor((spinner.Rotation + step / 2) / step)
	local kick
	return game:GetService("RunService").RenderStepped:Connect(function()
		local slot = math.floor((spinner.Rotation + step / 2) / step)
		if slot ~= lastSlot then
			local dir = if slot < lastSlot then 1 else -1
			lastSlot = slot
			tickSound.PlaybackSpeed = 0.85 + (math.random() - 0.5) * 0.1
			tickSound.TimePosition = 0
			tickSound:Play()
			if kick then kick:Cancel() end
			pointer.Rotation = pointerRest + dir * setting("PointerKick", 16)
			kick = TweenService:Create(pointer, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Rotation = pointerRest})
			kick:Play()
		end
	end)
end
local function spin()
	if spinning then return end
	spinning = true
	local res = request:InvokeServer("Spin")
	if not (res and res.ok) then
		spinning = false
		result(res)
		return
	end
	local step = 360 / #Config.Wheel
	local target = -(res.index - 1) * step + (math.random() - 0.5) * step * 0.6
	local start = spinner.Rotation % 360
	spinner.Rotation = start
	local goal = target - 360 * setting("WheelTurns", 6)
	while goal > start - 360 * 5 do goal -= 360 end
	local tween = TweenService:Create(spinner, TweenInfo.new(4.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Rotation = goal})
	local watcher = watchDividers()
	spinSound.Volume = setting("WheelSpinVolume", 0.35)
	spinSound.PlaybackSpeed = 5.2 / 4.5
	spinSound.TimePosition = 0
	spinSound:Play()
	tween:Play()
	tween.Completed:Wait()
	watcher:Disconnect()
	TweenService:Create(spinSound, TweenInfo.new(0.3), {Volume = 0}):Play()
	task.delay(0.3, function() spinSound:Stop() end)
	TweenService:Create(pointer, TweenInfo.new(0.2), {Rotation = pointerRest}):Play()
	spinning = false
end

-- Purchases
local function buy(key)
	local product = Config.Products[key]
	if not product then return end
	if product.Id == 0 then
		showToast("Add the " .. key .. " ID in HUDConfig", rgb(220, 50, 60))
	elseif product.Kind == "Pass" then
		MarketplaceService:PromptGamePassPurchase(player, product.Id)
	else
		MarketplaceService:PromptProductPurchase(player, product.Id)
	end
end

-- Gifting: pick a player in this server (or type a username), then buy the item's gift product.
local giftWindow = windows:WaitForChild("GiftWindow")
local giftList = giftWindow:FindFirstChild("PlayerList", true)
local giftTemplate = ReplicatedStorage:WaitForChild("GiftRowTemplate")
local giftKey
local giftNames = {Teleporter = "Teleporter", x2Speed = "x2 Speed"}
local function openGift(key)
	giftKey = key
	local product = Config.Products[key]
	local nice = (product and product.Label) or giftNames[key] or key:gsub("^Cash(%w+)", "%1 Cash")
	giftWindow:FindFirstChild("Section", true).Text = '- Gift "' .. nice .. '" To -'
	for _, row in giftList:GetChildren() do
		if row:IsA("Frame") then row:Destroy() end
	end
	local count = 0
	for _, other in Players:GetPlayers() do
		if other ~= player then
			count += 1
			local row = giftTemplate:Clone()
			row.Name = "Row_" .. other.UserId
			row.LayoutOrder = count
			row.DisplayName.Text = other.DisplayName
			row.UserName.Text = other.Name
			row.GiftButton:SetAttribute("Action", "GiftTo:" .. other.UserId)
			task.spawn(function()
				local ok, image = pcall(Players.GetUserThumbnailAsync, Players, other.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
				if ok then row.Avatar.Image = image end
			end)
			row.Parent = giftList
		end
	end
	giftWindow:FindFirstChild("Empty", true).Visible = count == 0
	open("GiftWindow")
end
local function sendGift(target)
	if not giftKey then return end
	target.Key = giftKey
	local res = request:InvokeServer("Gift", target)
	if res and res.ok and res.productId then
		MarketplaceService:PromptProductPurchase(player, res.productId)
	else
		result(res)
	end
end

local function kindOf(button)
	if button:IsDescendantOf(windows.DailyWindow) then return "Daily" end
	if button:IsDescendantOf(windows.TimeWindow) then return "Time" end
end

gui:WaitForChild("ButtonClicked").Event:Connect(function(_, root)
	local action = root and root:GetAttribute("Action")
	if not action then return end
	local verb, arg = action:match("^(%w+):?(.*)$")
	if verb == "Open" then
		open(arg)
	elseif verb == "Close" then
		close()
	elseif verb == "Buy" then
		buy(arg)
	elseif verb == "Gift" then
		openGift(arg)
	elseif verb == "GiftTo" then
		sendGift({UserId = tonumber(arg)})
	elseif verb == "GiftToName" then
		local box = windows.GiftWindow:FindFirstChild("UserBox", true)
		sendGift({Name = box.Text})
	elseif verb == "Spin" then
		task.spawn(spin)
	elseif verb == "Claim" then
		result(request:InvokeServer("Claim", {Kind = kindOf(root), Index = tonumber(arg)}))
	elseif verb == "RedeemCode" then
		local box = windows.CodesWindow:FindFirstChild("CodeBox", true)
		result(request:InvokeServer("RedeemCode", box.Text))
		box.Text = ""
	elseif verb == "JoinGroup" then
		local res = request:InvokeServer("JoinGroup")
		if res and res.needJoin and Config.GroupId ~= 0 then
			pcall(GroupService.PromptJoinAsync, GroupService, Config.GroupId)
			res = request:InvokeServer("JoinGroup")
		end
		result(res)
	end
end)

-- HUD sounds follow the Settings SFX slider (SoundService.SFX group)
local sfx = SoundService:FindFirstChild("SFX")
if not sfx then
	sfx = Instance.new("SoundGroup")
	sfx.Name = "SFX"
	sfx.Parent = SoundService
end
for _, sound in gui:GetDescendants() do
	if sound:IsA("Sound") then sound.SoundGroup = sfx end
end
gui.DescendantAdded:Connect(function(sound)
	if sound:IsA("Sound") then sound.SoundGroup = sfx end
end)

-- Right offers: stay for a while, slide out to the right, come back from the right with the next set.
task.spawn(function()
	local right = gui:WaitForChild("RightOffers")
	local slots = {right:WaitForChild("SpinsOffer"), right:WaitForChild("SecretPackOffer"), right:WaitForChild("CashOffer")}
	local sets = {
		{{"x5 Spins", 111942065718252, "Buy:Spin5", rgb(150, 210, 255)}, {"Secret Pack", 87739394345383, "Buy:SecretPack", rgb(200, 150, 255)}, {"100K Cash", 121787272382680, "Buy:Cash100K", rgb(150, 255, 150)}},
		{{"x2 Speed", 95881652263232, "Buy:x2Speed", rgb(130, 200, 255)}, {"Teleporter", 136019315299605, "Buy:Teleporter", rgb(255, 210, 120)}, {"VIP", 136639653737809, "Buy:VIP", rgb(255, 225, 120)}},
		{{"100K Cash", 121787272382680, "Buy:Cash100K", rgb(150, 255, 150)}, {"Secret Pack", 87739394345383, "Buy:SecretPack", rgb(200, 150, 255)}, {"Starter Pack", 117811304726475, "Buy:StarterPack", rgb(255, 150, 160)}},
	}
	local home = {}
	for i, slot in slots do home[i] = slot.Position end
	local index = 1
	while true do
		task.wait(setting("OfferStayTime", 10))
		index = index % #sets + 1
		for i, slot in slots do
			task.delay((i - 1) * 0.08, function()
				local out = TweenService:Create(slot, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Position = home[i] + UDim2.fromOffset(240, 0)})
				out:Play()
				out.Completed:Wait()
				local data = sets[index][i]
				slot.Label.Text = data[1]
				slot.Icon.Image = "rbxassetid://" .. data[2]
				slot:SetAttribute("Action", data[3])
				slot.Shine.ImageColor3 = data[4]
				task.wait(setting("OfferHiddenTime", 0.25))
				TweenService:Create(slot, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = home[i]}):Play()
			end)
		end
	end
end)

-- Live window contents
local daily = windows:WaitForChild("DailyWindow").Body
local timeBody = windows:WaitForChild("TimeWindow").Body
local joinButton = windows.RewardsWindow:FindFirstChild("JoinGroupButton", true)
while true do
	local now = os.time()
	-- wheel
	local spins = player:GetAttribute("Spins") or 0
	wheelWin.SpinButton.Label.Text = "SPIN (x" .. spins .. ")"
	wheelWin.Timer.Text = "Next FREE spin in " .. clock((player:GetAttribute("NextFreeSpin") or now) - now)
	-- daily
	local day, nextAt = player:GetAttribute("DailyDay") or 1, player:GetAttribute("DailyNext") or 0
	for i = 1, 7 do
		local slot = daily:FindFirstChild("Slot" .. i)
		if slot then
			local status = slot.StatusButton
			if i == day and now >= nextAt then
				slot.Title.Text = "Day " .. i
				setButton(status, "CLAIM", "Green")
			elseif i == day then
				slot.Title.Text = clock(nextAt - now)
				setButton(status, "LOCKED!", "Gray")
			elseif i < day then
				slot.Title.Text = "Day " .. i
				setButton(status, "CLAIMED", "Silver")
			else
				slot.Title.Text = "Day " .. i
				setButton(status, "LOCKED!", "Gray")
			end
		end
	end
	-- time
	local played = now - (player:GetAttribute("JoinTime") or now)
	local claimed = {}
	for n in string.gmatch(player:GetAttribute("TimeClaimed") or "", "%d+") do claimed[tonumber(n)] = true end
	for i, reward in Config.Time do
		local slot = timeBody:FindFirstChild("Slot" .. i)
		if slot then
			if claimed[i] then
				slot.Title.Text = "DONE!"
				setButton(slot.StatusButton, "CLAIMED", "Silver")
			elseif played >= reward.At then
				slot.Title.Text = "READY!"
				setButton(slot.StatusButton, "CLAIM", "Green")
			else
				slot.Title.Text = clock(reward.At - played)
				setButton(slot.StatusButton, "LOCKED!", "Gray")
			end
		end
	end
	-- group reward
	if player:GetAttribute("GroupClaimed") then
		joinButton.Label.Text = "CLAIMED!"
	end
	task.wait(0.25)
end

