-- ShopMenu in the HUD style: pop-in open / pop-out close with blur, hover grow + icon lean,
-- smooth press, sounds, spinning shines and inner glow. Buy / Gift go through MainHUD
-- (HUDConfig.Products holds the IDs; Price is the number shown on the card).
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local shop = script.Parent
local frame = shop:WaitForChild("Frame")
local pop = frame:WaitForChild("PopScale")
local player = Players.LocalPlayer
local Config = require(ReplicatedStorage:WaitForChild("HUDConfig"))
local ROBUX = utf8.char(0xE002)

local function setting(name, fallback)
	local value = script:GetAttribute(name)
	return if value == nil then fallback else value
end


local function makeSound(name, id, volume)
	local sound = Instance.new("Sound")
	sound.Name = name
	sound.SoundId = id
	sound.Volume = volume
	sound.Parent = shop
	return sound
end
local hoverSound = makeSound("HoverSound", setting("HoverSoundId", "rbxassetid://88442833509532"), 0.5)
local pressSound = makeSound("PressSound", setting("PressSoundId", "rbxassetid://106984966606682"), 0.5)
local openSound = makeSound("OpenSound", setting("OpenSoundId", "rbxassetid://80984744279155"), 0.18)
local closeSound = makeSound("CloseSound", setting("CloseSoundId", "rbxassetid://138409154614452"), 0.45)
openSound.PlaybackSpeed = 1.35
local function play(sound, vary)
	if not setting("SoundsEnabled", true) then return end
	sound.PlaybackSpeed = (if sound == openSound then 1.35 else 1) + (if vary then (math.random() - 0.5) * 0.08 else 0)
	sound.TimePosition = 0
	sound:Play()
end

local function mainHud() return player.PlayerGui:FindFirstChild("MainHUD") end
local function blur()
	local b = Lighting:FindFirstChild("HUDBlur")
	if not b then
		b = Instance.new("BlurEffect")
		b.Name = "HUDBlur"
		b.Size = 0
		b.Parent = Lighting
	end
	return b
end

-- open / close
local isOpen = false
local function close()
	if not isOpen then return end
	isOpen = false
	play(closeSound)
	TweenService:Create(blur(), TweenInfo.new(0.2), {Size = 0}):Play()
	local t = TweenService:Create(pop, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
	t:Play()
	t.Completed:Wait()
	if not isOpen then frame.Visible = false end
end
local function openShop()
	if isOpen then close() return end
	-- close any MainHUD window first
	local hud = mainHud()
	if hud and hud:FindFirstChild("ButtonClicked") then
		local proxy = Instance.new("Folder")
		proxy:SetAttribute("Action", "Close")
		hud.ButtonClicked:Fire("Close", proxy)
	end
	isOpen = true
	play(openSound)
	local scroll = frame:FindFirstChild("ScrollingFrame")
	if scroll then scroll.CanvasPosition = Vector2.zero end
	frame.Visible = true
	pop.Scale = 0.6
	TweenService:Create(pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(blur(), TweenInfo.new(0.25), {Size = setting("BlurSize", 16)}):Play()
end
shop:WaitForChild("Open").Event:Connect(openShop)
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.Escape then close() end
end)

-- prices from HUDConfig, with the Robux symbol
local function refreshPrices()
	for _, card in frame:GetDescendants() do
		local key = card:GetAttribute("ShopItem")
		local product = key and Config.Products[key]
		if product then
			local price = card.Btns.Buy:FindFirstChild("Price")
			if price then
				local owned = product.Kind == "Pass" and player:GetAttribute("Pass_" .. key) == true
				price.Text = if owned then "Owned" else ROBUX .. tostring(product.Price or 0)
			end
		end
	end
end
refreshPrices()
player.AttributeChanged:Connect(function(name)
	if name:sub(1, 5) == "Pass_" then refreshPrices() end
end)

-- hover / press animation
local function animate(button, icon, hoverScale)
	local scale = button:FindFirstChild("ButtonScale") or Instance.new("UIScale")
	scale.Name = "ButtonScale"
	scale.Parent = button
	local baseRotation = icon and icon.Rotation or 0
	local hovered, pressed = false, false
	local scaleTween, leanTween
	local function refresh()
		local target = if pressed then setting("PressScale", 0.92) elseif hovered then hoverScale else 1
		local info = TweenInfo.new(if pressed then 0.08 else setting("TransitionTime", 0.18), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		if scaleTween then scaleTween:Cancel() end
		scaleTween = TweenService:Create(scale, info, {Scale = target})
		scaleTween:Play()
		if icon then
			if leanTween then leanTween:Cancel() end
			leanTween = TweenService:Create(icon, info, {Rotation = baseRotation + (if hovered or pressed then setting("LeanDegrees", -12) else 0)})
			leanTween:Play()
		end
	end
	return function(isHover, isPress)
		if isHover ~= nil then hovered = isHover end
		if isPress ~= nil then pressed = isPress end
		refresh()
	end
end

local function hook(button, icon, hoverScale, onClick)
	local set = animate(button, icon, hoverScale)
	local touchOnly = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
	button.Active = true
	button.MouseEnter:Connect(function()
		if touchOnly then return end
		play(hoverSound, true)
		set(true)
	end)
	button.MouseLeave:Connect(function() set(false, false) end)
	button.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			play(pressSound, true)
			set(nil, true)
		end
	end)
	button.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			set(nil, false)
		end
	end)
	if button:IsA("GuiButton") then
		button.Activated:Connect(onClick)
	end
end

local function sendToHud(button)
	local hud = mainHud()
	if hud and hud:FindFirstChild("ButtonClicked") then hud.ButtonClicked:Fire(button.Name, button) end
end

hook(frame:WaitForChild("Close"), nil, 1.08, close)
local cards = {}
for _, card in frame:GetDescendants() do
	if card:GetAttribute("ShopItem") then
		table.insert(cards, card)
		-- the card itself grows a little and its icon leans on hover
		hook(card, card:FindFirstChild("Icon"), setting("CardHoverScale", 1.03), function() end)
		local btns = card:WaitForChild("Btns")
		local buy = btns:FindFirstChild("Buy")
		if buy then hook(buy, nil, 1.08, function() sendToHud(buy) end) end
		local gift = btns:FindFirstChild("Gift")
		if gift and gift.Visible then
			hook(gift, gift:FindFirstChild("ImageLabel"), 1.1, function()
				close()
				task.delay(0.15, function() sendToHud(gift) end)
			end)
		end
	end
end

-- Limited offer (top of the shop): 4 buy + 4 gift buttons, prize slots, daily countdown
local limited = frame:FindFirstChild("LimitedEgg", true)
local spacer = limited and limited:FindFirstChild("Spacer")
local timerLabel = spacer and spacer:FindFirstChild("Title")
local limitedGlow = spacer and spacer:FindFirstChild("bg") and spacer.bg:FindFirstChild("Glow")
local limitedIcon = spacer and spacer:FindFirstChild("bg") and spacer.bg:FindFirstChild("Icon")
local rainbows = {}
if spacer then
	for _, item in spacer:GetDescendants() do
		if item:IsA("GuiButton") and item:GetAttribute("Action") then
			local action = item:GetAttribute("Action")
			local key = action:match(":(.+)$")
			local product = Config.Products[key]
			local price = item:FindFirstChild("Price")
			if price and product then price.Text = ROBUX .. tostring(product.Price or 0) end
			if action:sub(1, 4) == "Gift" then
				hook(item, item:FindFirstChild("ImageLabel"), 1.1, function()
					close()
					task.delay(0.15, function() sendToHud(item) end)
				end)
			else
				hook(item, nil, 1.08, function() sendToHud(item) end)
			end
		end
	end
	for _, item in spacer:GetDescendants() do
		if item:GetAttribute("RainbowFlow") then table.insert(rainbows, item:FindFirstChild("BackgroundGradient")) end
	end
	if spacer:GetAttribute("RainbowFlow") then table.insert(rainbows, spacer:FindFirstChild("BackgroundGradient")) end
end
local function rainbow(phase)
	local keys = {}
	for i = 0, 6 do
		local t = i / 6
		keys[i + 1] = ColorSequenceKeypoint.new(t, Color3.fromHSV((t * 0.85 + phase) % 1, 0.82, 1))
	end
	return ColorSequence.new(keys)
end
local function resetIn()
	local left = 86400 - (os.time() % 86400)
	return string.format("%02d:%02d:%02d", left // 3600, left % 3600 // 60, left % 60)
end
local limitedIconY = limitedIcon and limitedIcon.Position

-- Light sweep across text (same as the old Shop/Index buttons): a copy of the label sits on top,
-- and a narrow band of it is visible, sliding left to right. "Rainbow" = colourful band, "White" = plain.
local function addSweep(label, style)
	local shine = label:Clone()
	shine.Name = label.Name .. "Shine"
	for _, child in shine:GetChildren() do child:Destroy() end
	shine:SetAttribute("TextSweep", nil)
	shine.BackgroundTransparency = 1
	shine.TextColor3 = Color3.new(1, 1, 1)
	shine.ZIndex = label.ZIndex + 1
	local outline = label:FindFirstChildOfClass("UIStroke")
	local glow
	if outline then
		glow = outline:Clone()
		for _, child in glow:GetChildren() do child:Destroy() end
		glow.Color = Color3.new(1, 1, 1)
		glow.Parent = shine
	end
	local band = Instance.new("UIGradient")
	band.Name = "SweepBand"
	band.Rotation = 12
	if style == "Rainbow" then
		band.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 70, 70)),
			ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 220, 60)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(90, 255, 120)),
			ColorSequenceKeypoint.new(0.6, Color3.fromRGB(70, 180, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 90, 255)),
		})
	end
	band.Parent = shine
	local outlineBand = if glow then band:Clone() else nil
	if outlineBand then outlineBand.Parent = glow end
	shine.Parent = label.Parent
	label:GetPropertyChangedSignal("Text"):Connect(function() shine.Text = label.Text end)
	task.spawn(function()
		while shine.Parent do
			local width = setting("SweepWidth", 0.3)
			local mask = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5 - width / 2, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.5 + width / 2, 1),
				NumberSequenceKeypoint.new(1, 1),
			})
			band.Transparency = mask
			band.Offset = Vector2.new(-1, 0)
			if outlineBand then outlineBand.Transparency = mask outlineBand.Offset = band.Offset end
			local info = TweenInfo.new(setting("SweepTime", 1.1), Enum.EasingStyle.Linear)
			local pass = TweenService:Create(band, info, {Offset = Vector2.new(1, 0)})
			if outlineBand then TweenService:Create(outlineBand, info, {Offset = Vector2.new(1, 0)}):Play() end
			pass:Play()
			pass.Completed:Wait()
			task.wait(setting("SweepPause", 1.6))
		end
	end)
end
for _, label in frame:GetDescendants() do
	if label:IsA("TextLabel") and label:GetAttribute("TextSweep") then
		addSweep(label, label:GetAttribute("TextSweep"))
	end
end

-- spinning shines + inner glow, only while open
local clock = 0
RunService.RenderStepped:Connect(function(dt)
	if not frame.Visible then return end
	clock += dt
	local ring = (clock * setting("InnerGlowSpeed", 70)) % 360
	for i, card in cards do
		local glow = card:FindFirstChild("Glow", true)
		if glow then glow.Rotation = (i * 37 + clock * setting("ShineSpeed", 25)) % 360 end
		local inner = card:FindFirstChild("InnerStroke")
		local g = inner and inner:FindFirstChild("InnerStrokeGradient")
		if g then g.Rotation = ring end
	end
	if limitedGlow then limitedGlow.Rotation = (clock * setting("ShineSpeed", 25)) % 360 end
	if limitedIcon and limitedIconY then
		limitedIcon.Position = limitedIconY + UDim2.fromScale(0, math.sin(clock * 2) * 0.03)
	end
	if timerLabel then timerLabel.Text = resetIn() end
	if spacer then
		local inner = spacer:FindFirstChild("InnerStroke")
		local g = inner and inner:FindFirstChild("InnerStrokeGradient")
		if g then g.Rotation = ring end
	end
	local flow = rainbow(clock * setting("RainbowSpeed", 0.25))
	for _, gradient in rainbows do
		if gradient then gradient.Color = flow end
	end
	local header = frame:FindFirstChild("Header")
	local hi = header and header:FindFirstChild("InnerStroke")
	local hg = hi and hi:FindFirstChild("InnerStrokeGradient")
	if hg then hg.Rotation = ring end
end)

