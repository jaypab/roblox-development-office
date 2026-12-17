-- One controller for the whole HUD:
--  * buttons (HUDButton attr): smooth hover grow / press shrink, icon lean, sounds, spinning inner stroke
--  * offers (HUDOffer attr): spinning shine, icon bob, hover grow
--  * cash counter: counts up/down to leaderstats.Cash, with a +/- popup
-- Clicks fire the ButtonClicked BindableEvent with the button/offer name.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local gui = script.Parent
local player = Players.LocalPlayer
local hudScale = gui:WaitForChild("HUDScale")
local clicked = gui:WaitForChild("ButtonClicked")

local function setting(name, fallback)
	local value = script:GetAttribute(name)
	return if value == nil then fallback else value
end

-- Scale the whole HUD to the screen height so it fits PC and phone.
local function fit()
	local camera = workspace.CurrentCamera
	if camera then
		hudScale.Scale = math.clamp(camera.ViewportSize.Y / setting("DesignHeight", 760), setting("MinScale", 0.55), setting("MaxScale", 1.25))
	end
end
fit()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(fit)
if workspace.CurrentCamera then
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
end

local function makeSound(name, id, volume)
	local sound = Instance.new("Sound")
	sound.Name = name
	sound.SoundId = id
	sound.Volume = volume
	sound.Parent = gui
	return sound
end
local hoverSound = makeSound("HoverSound", setting("HoverSoundId", "rbxassetid://106623224876186"), setting("HoverVolume", 0.25))
local pressSound = makeSound("PressSound", setting("PressSoundId", "rbxassetid://106984966606682"), setting("PressVolume", 0.5))
local function play(sound)
	if setting("SoundsEnabled", true) then
		sound.PlaybackSpeed = 1 + (math.random() - 0.5) * 0.08
		sound.TimePosition = 0
		sound:Play()
	end
end

local rings, offers = {}, {}
local touchOnly = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

local function hook(root, isOffer)
	local scale = root:WaitForChild("ButtonScale")
	local hit = root:WaitForChild("HitTarget")
	local icon = root:FindFirstChild("Icon")
	local baseRotation = icon and icon.Rotation or 0
	local hovered, pressed = false, false
	local scaleTween, leanTween
	local function refresh()
		local engaged = hovered or pressed
		local target = if pressed then setting("PressScale", 0.92) elseif hovered then setting("HoverScale", 1.08) else 1
		local info = TweenInfo.new(if pressed then 0.08 else setting("TransitionTime", 0.18), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		if scaleTween then scaleTween:Cancel() end
		scaleTween = TweenService:Create(scale, info, {Scale = target})
		scaleTween:Play()
		if icon then
			if leanTween then leanTween:Cancel() end
			leanTween = TweenService:Create(icon, info, {Rotation = baseRotation + (if engaged then setting("LeanDegrees", -12) else 0)})
			leanTween:Play()
		end
	end
	hit.MouseEnter:Connect(function()
		if touchOnly then return end
		hovered = true
		play(hoverSound)
		refresh()
	end)
	hit.MouseLeave:Connect(function()
		hovered = false
		pressed = false
		refresh()
	end)
	hit.MouseButton1Down:Connect(function()
		pressed = true
		play(pressSound)
		refresh()
	end)
	hit.MouseButton1Up:Connect(function()
		pressed = false
		refresh()
	end)
	hit.Activated:Connect(function()
		pressed = false
		refresh()
		clicked:Fire(root.Name, root)
	end)
	local face = root:FindFirstChild("ButtonBackground")
	local ring = face and face:FindFirstChild("InnerStroke") and face.InnerStroke:FindFirstChildOfClass("UIGradient")
	if ring then
		table.insert(rings, ring)
	end
	if isOffer then
		table.insert(offers, {shine = root:FindFirstChild("Shine"), icon = icon, base = icon and icon.Position, phase = math.random() * math.pi * 2})
	end
end

for _, item in gui:GetDescendants() do
	if item:GetAttribute("HUDButton") then
		hook(item, false)
	elseif item:GetAttribute("HUDOffer") then
		hook(item, true)
	end
end

-- Buttons created while playing (gift rows etc.) get the same effects.
gui.DescendantAdded:Connect(function(item)
	if item:GetAttribute("HUDButton") then
		task.defer(hook, item, false)
	end
end)

-- Every other Shine slowly spins; rainbow faces flow upward.
local shines, rainbows = {}, {}
for _, item in gui:GetDescendants() do
	if item:IsA("ImageLabel") and item.Name == "Shine" and not item.Parent:GetAttribute("HUDOffer") then
		table.insert(shines, {image = item, phase = math.random() * 360})
	elseif item:GetAttribute("RainbowFlow") then
		table.insert(rainbows, item:FindFirstChild("BackgroundGradient"))
	end
end
local function rainbow(phase)
	local keys = {}
	for i = 0, 6 do
		local t = i / 6
		keys[i + 1] = ColorSequenceKeypoint.new(t, Color3.fromHSV((t * 0.85 + phase) % 1, 0.82, 1))
	end
	return ColorSequence.new(keys)
end

local clock = 0
RunService.RenderStepped:Connect(function(dt)
	clock += dt
	for _, shine in shines do
		if shine.image.Visible then
			shine.image.Rotation = (shine.phase + clock * setting("WindowShineSpeed", 25)) % 360
		end
	end
	local flow = rainbow(clock * setting("RainbowSpeed", 0.25))
	for _, gradient in rainbows do
		gradient.Color = flow
	end
	local ringAngle = (clock * setting("InnerGlowSpeed", 70)) % 360
	for _, ring in rings do
		ring.Rotation = ringAngle
	end
	for _, offer in offers do
		if offer.shine then
			offer.shine.Rotation = (clock * setting("ShineSpeed", 35)) % 360
			offer.shine.ImageTransparency = 0.15 + 0.12 * math.sin(clock * 2 + offer.phase)
		end
		if offer.icon and offer.base then
			offer.icon.Position = offer.base + UDim2.fromOffset(0, math.sin(clock * 2.2 + offer.phase) * setting("BobPixels", 4))
		end
	end
end)

-- Cash counter: the amount and the +/- popup both count smoothly; gains and losses
-- never mix (switching plates starts a fresh popup), each has its own sound.
local counter = gui:WaitForChild("CashCounter")
local amountLabel = counter:WaitForChild("Amount")
local popup = counter:WaitForChild("GainPopup")
local popupBase = popup.Position

local plusSound = makeSound("PlusSound", setting("PlusSoundId", "rbxassetid://1169806635"), 0.35)
local minusSound = makeSound("MinusSound", setting("MinusSoundId", "rbxassetid://91501650514390"), 0.3)
local tickSound = makeSound("CountTickSound", setting("CountTickSoundId", "rbxassetid://122966251252708"), 0.12)

local suffixes = {"", "K", "M", "B", "T", "Qd", "Qn"}
local function format(n)
	n = math.floor(n + 0.5)
	if math.abs(n) < 1000 then
		return tostring(n)
	end
	local i = 1
	local v = n
	while math.abs(v) >= 1000 and i < #suffixes do
		v /= 1000
		i += 1
	end
	return string.format("%.2f", math.floor(v * 100) / 100) .. suffixes[i]
end

local lastTick = 0
local shown = Instance.new("NumberValue")
shown.Changed:Connect(function(v)
	amountLabel.Text = format(v)
	if os.clock() - lastTick > setting("CountTickGap", 0.07) and setting("SoundsEnabled", true) then
		lastTick = os.clock()
		tickSound.PlaybackSpeed = 1.4 + math.random() * 0.2
		tickSound:Play()
	end
end)

local popupShown = Instance.new("NumberValue")
local popupSign = 1
popupShown.Changed:Connect(function(v)
	popup.Text = (if popupSign > 0 then "+" else "-") .. format(v)
end)

local pending, lastChange = 0, 0
local popupMove, popupCount
local function showPopup(delta)
	local sign = if delta > 0 then 1 else -1
	if sign ~= popupSign or pending == 0 then
		-- new direction (or fresh start): restart the popup from zero
		pending = 0
		popupShown.Value = 0
		popupSign = sign
	end
	pending += math.abs(delta)
	lastChange = os.clock()
	if setting("SoundsEnabled", true) then
		local sound = if sign > 0 then plusSound else minusSound
		sound.PlaybackSpeed = if sign > 0 then 1 + math.min(pending / 200000, 0.25) else 1
		sound.TimePosition = 0
		sound:Play()
	end
	popup.TextColor3 = if sign > 0 then Color3.fromRGB(150, 255, 110) else Color3.fromRGB(255, 70, 70)
	popup.Visible = true
	popup.TextTransparency = 0
	popup.TextOutline.Transparency = 0
	popup.Position = popupBase + UDim2.fromOffset(0, 6)
	popup.Rotation = if sign > 0 then -3 else 3
	if popupMove then popupMove:Cancel() end
	popupMove = TweenService:Create(popup, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = popupBase, Rotation = 0})
	popupMove:Play()
	if popupCount then popupCount:Cancel() end
	popupCount = TweenService:Create(popupShown, TweenInfo.new(setting("CountTime", 0.5), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Value = pending})
	popupCount:Play()
	local stamp = lastChange
	task.delay(setting("PopupHoldTime", 1.2), function()
		if stamp ~= lastChange then return end
		pending = 0
		local info = TweenInfo.new(0.35)
		TweenService:Create(popup, info, {TextTransparency = 1, Position = popupBase + UDim2.fromOffset(0, -12)}):Play()
		TweenService:Create(popup.TextOutline, info, {Transparency = 1}):Play()
	end)
end

local function bindCash(cash)
	shown.Value = cash.Value
	amountLabel.Text = format(cash.Value)
	local last = cash.Value
	local countTween
	cash.Changed:Connect(function(value)
		local delta = value - last
		last = value
		if delta ~= 0 then
			showPopup(delta)
		end
		if countTween then countTween:Cancel() end
		countTween = TweenService:Create(shown, TweenInfo.new(setting("CountTime", 0.5), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Value = value})
		countTween:Play()
	end)
end

task.spawn(function()
	local stats = player:WaitForChild("leaderstats", 30)
	local cash = stats and stats:WaitForChild("Cash", 30)
	if cash then
		bindCash(cash)
	end
end)

