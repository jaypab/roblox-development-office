-- Settings menu (opened by the gear button).
--  Music / SFX : drag or click the bar -> SoundService.Music / SFX volume
--  EventMusic  : mutes SoundService.Music.EventSounds (event music) on this screen
--  HideOtherPets / HideSelfPets : hide other players' / your own placed pets on this screen only
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local LP = game:GetService("Players").LocalPlayer

local panel = script.Parent
local frame = panel:WaitForChild("Frame")
local rows = frame:WaitForChild("ScrollingFrame")
local function group(name, parent)
	local g = parent:FindFirstChild(name)
	if not g then
		g = Instance.new("SoundGroup")
		g.Name = name
		g.Parent = parent
	end
	return g
end
local music = group("Music", SoundService)
local sfx = group("SFX", SoundService)
group("EventSounds", music)
local clickSound = SoundService:FindFirstChild("ui-simple-button-click")
if not clickSound then
	clickSound = Instance.new("Sound")
	clickSound.Name = "ui-simple-button-click"
	clickSound.SoundId = "rbxassetid://88442833509532"
	clickSound.Volume = 0.5
	clickSound.SoundGroup = sfx
	clickSound.Parent = SoundService
end
local function playClick()
	if clickSound then local c = clickSound:Clone(); c.Parent = SoundService; c:Play(); Debris:AddItem(c, 2) end
end

-- ===== sliders =====
local function slider(row, group)
	local bar = row:WaitForChild("ControlBar")
	local fill, stick = bar:WaitForChild("Fill"), bar:WaitForChild("Stick")
	bar.Active = true; stick.Active = true
	local function set(f)
		f = math.clamp(f, 0, 1)
		fill.Size = UDim2.new(f, 0, fill.Size.Y.Scale, fill.Size.Y.Offset)
		fill.Position = UDim2.new(f / 2, 0, fill.Position.Y.Scale, fill.Position.Y.Offset)
		stick.Position = UDim2.new(f, 0, stick.Position.Y.Scale, stick.Position.Y.Offset)
		group.Volume = f
	end
	set(group.Volume)
	local dragging = false
	local function fromPointer(input)
  local x = input and input.Position.X or UserInputService:GetMouseLocation().X
		set((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1))
	end
	local function begin(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; fromPointer(input)
		end
	end
	bar.InputBegan:Connect(begin); stick.InputBegan:Connect(begin)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then fromPointer(input) end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
end
slider(rows:WaitForChild("Music"), music)
slider(rows:WaitForChild("SFX"), sfx)

-- ===== ON / OFF switches (green knob right = ON, red knob left = OFF) =====
local ON_GRAD = ColorSequence.new(Color3.fromRGB(212, 255, 0), Color3.fromRGB(0, 255, 8))
local OFF_GRAD = ColorSequence.new(Color3.fromRGB(255, 120, 60), Color3.fromRGB(230, 30, 30))
local function switch(row, onChange)
	local bar = row:WaitForChild("ControlBar")
	local btn = bar:WaitForChild("Btn")
	local label = row:FindFirstChild("Description")
	local grad = btn:FindFirstChildOfClass("UIGradient")
	local onX = btn.Position.X.Scale
	local offX = 1 - onX - btn.Size.X.Scale
	local enabled = true
	local function apply(animate)
		local pos = UDim2.new(enabled and onX or offX, 0, btn.Position.Y.Scale, btn.Position.Y.Offset)
		if animate then TweenService:Create(btn, TweenInfo.new(0.15, Enum.EasingStyle.Quad), { Position = pos }):Play() else btn.Position = pos end
		if grad then grad.Color = enabled and ON_GRAD or OFF_GRAD end
		if label then label.Text = enabled and "ON" or "OFF" end
		onChange(enabled)
	end
	apply(false)
	local function toggle() enabled = not enabled; playClick(); apply(true) end
	btn.Activated:Connect(toggle)
	bar.Active = true
	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if input.Position and btn.AbsolutePosition then
				local x = input.Position.X
				if x >= btn.AbsolutePosition.X and x <= btn.AbsolutePosition.X + btn.AbsoluteSize.X then return end   -- the Btn handles it
			end
			toggle()
		end
	end)
end

-- event music
local eventGroup = music:FindFirstChild("EventSounds")
switch(rows:WaitForChild("EventMusic"), function(on) if eventGroup then eventGroup.Volume = on and 1 or 0 end end)

-- pets on this screen only: models in Workspace.<PetsFolder attribute, default "Pets"> with a PetUid attribute; OwnerUserId = whose
local showOthers, showMine = true, true
local function setShown(model, shown)
	if (model:GetAttribute("LocalHidden") == true) == not shown then return end
	model:SetAttribute("LocalHidden", not shown)
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then
			d.LocalTransparencyModifier = shown and 0 or 1
		elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ParticleEmitter") or d:IsA("Beam")
			or d:IsA("Trail") or d:IsA("ProximityPrompt") or d:IsA("Highlight") then
			if shown then
				local was = d:GetAttribute("WasEnabled")
				if was ~= nil then d.Enabled = was; d:SetAttribute("WasEnabled", nil) end
			else
				if d:GetAttribute("WasEnabled") == nil then d:SetAttribute("WasEnabled", d.Enabled) end
				d.Enabled = false
			end
		end
	end
end
local function refreshPets()
	local petsFolder = workspace:FindFirstChild(script:GetAttribute("PetsFolder") or "Pets")
	if not petsFolder then return end
	for _, m in ipairs(petsFolder:GetChildren()) do
		if m:IsA("Model") and m:GetAttribute("PetUid") then
			local mine = m:GetAttribute("OwnerUserId") == LP.UserId
			local want = (mine and showMine) or (not mine and showOthers)
			if not want then m:SetAttribute("LocalHidden", nil) end
			setShown(m, want)
		end
	end
end
switch(rows:WaitForChild("HideOtherPets"), function(on) showOthers = on; refreshPets() end)
switch(rows:WaitForChild("HideSelfPets"), function(on) showMine = on; refreshPets() end)
task.spawn(function()
	while script.Parent do
		task.wait(0.5)
		if not (showOthers and showMine) then refreshPets() end
	end
end)

-- ===== open / close (pop in with blur, X or Esc closes) =====
local Lighting = game:GetService("Lighting")
local pop = frame:WaitForChild("PopScale")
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
local isOpen = false
local function close()
	if not isOpen then return end
	isOpen = false
	playClick()
	TweenService:Create(blur(), TweenInfo.new(0.2), {Size = 0}):Play()
	local t = TweenService:Create(pop, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
	t:Play()
	t.Completed:Wait()
	if not isOpen then frame.Visible = false end
end
local function open()
	if isOpen then close() return end
	isOpen = true
	playClick()
	frame.Visible = true
	pop.Scale = 0.6
	TweenService:Create(pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(blur(), TweenInfo.new(0.25), {Size = 16}):Play()
end
panel:WaitForChild("Open").Event:Connect(open)
local closeButton = frame:WaitForChild("Close")
local closeScale = Instance.new("UIScale")
closeScale.Parent = closeButton
closeButton.MouseEnter:Connect(function()
	TweenService:Create(closeScale, TweenInfo.new(0.13, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.08}):Play()
	playClick()
end)
closeButton.MouseLeave:Connect(function()
	TweenService:Create(closeScale, TweenInfo.new(0.13), {Scale = 1}):Play()
end)
closeButton.Activated:Connect(close)
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.Escape then close() end
end)

