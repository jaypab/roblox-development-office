local v1 = game:GetService("ReplicatedStorage"):WaitForChild("GameServices")
local v2 = require(v1:WaitForChild("GamepadUI"))

v1 = game:GetService("Players")

local v3 = game:GetService("ContextActionService")
local v4 = game:GetService("ReplicatedStorage")
local v5 = game:GetService("CollectionService")
local v6 = game:GetService("UserInputService")
local LocalPlayer = v1.LocalPlayer
local v8 = LocalPlayer.PlayerGui:WaitForChild("Main"):WaitForChild("ActionsHolder")
local v9 = v8:WaitForChild("Ride")
local v10 = v8:WaitForChild("Dismount")
local v11 = v8:WaitForChild("Feed")
local v12 = v8:WaitForChild("UseRadar")
local v13 = v4:WaitForChild("GameServices")
local v14 = require(v13:WaitForChild("GamepadGlyphs"))
local v15 = v4:WaitForChild("GameServices")

v13 = require(v15:WaitForChild("PetRigService"))
v15 = function(p1)
	if p1:IsA("Tool") and v5:HasTag(p1, "Pet") then
		v13.WarmAnimations(p1:GetAttribute("PetName"))
	end
end
LocalPlayer.CharacterAdded:Connect(function(p2)
	p2.ChildAdded:Connect(v15)

	for v36, v37 in p2:GetChildren() do
		if v37:IsA("Tool") and v5:HasTag(v37, "Pet") then
			v13.WarmAnimations(v37:GetAttribute("PetName"))
		end
	end
end)

if LocalPlayer.Character then
	local Character = LocalPlayer.Character

	Character.ChildAdded:Connect(v15)

	for v17, v18 in Character:GetChildren() do
		if v18:IsA("Tool") and v5:HasTag(v18, "Pet") then
			v13.WarmAnimations(v18:GetAttribute("PetName"))
		end
	end
end

local v19 = game.SoundService:WaitForChild("SFX"):WaitForChild("Click")
local v20 = v4:WaitForChild("Remotes"):WaitForChild("Game")
local v21 = v20:WaitForChild("Mounting")
local v22 = v20:WaitForChild("PetDismount")
local v23 = v20:WaitForChild("FeedPet")
local v24 = v4:WaitForChild("GameData")
local v25 = require(v24:WaitForChild("Foods"))

v24 = function(p3)
	local Character = LocalPlayer.Character

	if not Character then
		return nil
	end

	for v40, v41 in Character:GetChildren() do
		if v41:IsA("Tool") and v5:HasTag(v41, p3) then
			return v41
		end
	end

	return nil
end

local function GetEquippedPet()
	return (v24("Pet"))
end
local function GetEquippedFood()
	local v42 = v24("Food")

	return v42 and v25[v42.Name] and v42 or nil
end
local function GetRiddenPetKey()
	local Character = LocalPlayer.Character
	local v44 = Character and Character:FindFirstChild("HumanoidRootPart")
	local v45 = v44 and v44:FindFirstChild("PetMountJoint")
	local v46 = v45 and v45.Part1 and v45.Part1.Parent

	return v46 and v46:GetAttribute("PetKey") or nil
end
local function UpdateButtons()
	local u47 = LocalPlayer:GetAttribute("IsRiding") == true
	local u48 = LocalPlayer:GetAttribute("IsPassenger") == true
	local v49 = v12.Visible
	local u50 = v24("Pet") ~= nil
	local u51

	if u47 and not u50 then
		u51 = not v49
	else
		u51 = u48

		if u51 then
			u51 = not v49
		end
	end

	v10.Visible = u51
	v9.Visible = u50 and not v49 and not u48

	local u52 = u47

	if u52 then
		local v53 = v24("Food")

		u52 = (v53 and v25[v53.Name] and v53 or nil) ~= nil
	end

	v11.Visible = u52
end

LocalPlayer:GetAttributeChangedSignal("IsRiding"):Connect(UpdateButtons)
LocalPlayer:GetAttributeChangedSignal("IsPassenger"):Connect(UpdateButtons)
v12:GetPropertyChangedSignal("Visible"):Connect(UpdateButtons)

local function WatchCharacter(p4)
	p4.ChildAdded:Connect(function(p5)
		if p5:IsA("Tool") then
			task.defer(UpdateButtons)
		end
	end)
	p4.ChildRemoved:Connect(function(p6)
		if p6:IsA("Tool") then
			task.defer(UpdateButtons)
		end
	end)
	UpdateButtons()
end

LocalPlayer.CharacterAdded:Connect(WatchCharacter)

if LocalPlayer.Character then
	WatchCharacter(LocalPlayer.Character)
end

v9.Activated:Connect(function()
	if LocalPlayer:GetAttribute("IsPassenger") == true then
		return
	end

	if v24("Pet") then
		v19:Play()
		v21:FireServer()
	end
end)
v3:BindAction("PetMount", function(_, p8)
	if v2.GameplayBlocked() then
		return Enum.ContextActionResult.Pass
	end

	if p8 == Enum.UserInputState.Begin and LocalPlayer:GetAttribute("IsPassenger") ~= true and v24("Pet") then
		v19:Play()
		v21:FireServer()
	end

	return Enum.ContextActionResult.Pass
end, false, Enum.KeyCode.ButtonY)
v3:BindAction("PetFeed", function(_, p10)
	if v2.GameplayBlocked() then
		return Enum.ContextActionResult.Pass
	end

	if p10 == Enum.UserInputState.Begin and v11.Visible then
		local v59 = v24("Food")
		local v60 = v59 and v25[v59.Name] and v59 or nil
		local Character = LocalPlayer.Character
		local v62 = Character and Character:FindFirstChild("HumanoidRootPart")
		local v63 = v62 and v62:FindFirstChild("PetMountJoint")
		local v64 = v63 and v63.Part1 and v63.Part1.Parent

		v59 = v64 and v64:GetAttribute("PetKey") or nil

		if v60 and v59 then
			v19:Play()
			v23:FireServer(v59, v60.Name, true)
		end
	end

	return Enum.ContextActionResult.Pass
end, false, Enum.KeyCode.ButtonX)
v10.Activated:Connect(function()
	v19:Play()
	v22:FireServer()
end)

local v31 = v14.CreateBadge
local t1 = {
	{ Name = "PetMount", Button = v9, Key = Enum.KeyCode.ButtonY },
	{ Name = "PetDismountHUD", Button = v10, Key = Enum.KeyCode.ButtonB },
	{ Name = "PetFeed", Button = v11, Key = Enum.KeyCode.ButtonX },
	{ Name = "UseRadarAction", Button = v12, Key = Enum.KeyCode.ButtonY }
}

local function RefreshBadges()
	local v65 = v6.GamepadEnabled

	for v66, v67 in t1, nil, nil do
		local v68 = v67.Button:FindFirstChild("GamepadBadge")

		if v65 and not v68 then
			v31(v67.Button, v67.Key)
		elseif not v65 and v68 then
			v68:Destroy()
		end
	end
end

RefreshBadges()
v6.GamepadConnected:Connect(RefreshBadges)
v6.GamepadDisconnected:Connect(RefreshBadges)
v6.GamepadConnected:Connect(function()
	for v69, v70 in t1, nil, nil do
		local v71 = v70.Button:FindFirstChild("GamepadBadge")

		if v71 then
			v71:Destroy()
		end
	end

	task.defer(RefreshBadges)
end)
v11.Activated:Connect(function()
	local v72 = v24("Food")
	local v73 = v72 and v25[v72.Name] and v72 or nil
	local Character = LocalPlayer.Character
	local v75 = Character and Character:FindFirstChild("HumanoidRootPart")
	local v76 = v75 and v75:FindFirstChild("PetMountJoint")
	local v77 = v76 and v76.Part1 and v76.Part1.Parent

	v72 = v77 and v77:GetAttribute("PetKey") or nil

	if v73 and v72 then
		v19:Play()
		v23:FireServer(v72, v73.Name, true)

		return
	end
end)
