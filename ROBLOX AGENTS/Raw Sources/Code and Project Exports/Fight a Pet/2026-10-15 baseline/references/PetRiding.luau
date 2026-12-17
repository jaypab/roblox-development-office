local v1 = game:GetService("ReplicatedStorage"):WaitForChild("GameServices")
local v2 = require(v1:WaitForChild("GamepadUI"))

v1 = game:GetService("Players")

local v3 = game:GetService("ReplicatedStorage")
local v4 = game:GetService("ContextActionService")
local v5 = game:GetService("TweenService")
local v6 = game:GetService("RunService")
local v7 = game:GetService("UserInputService")
local v8 = game:GetService("SoundService")
local v9 = v3:WaitForChild("Services")
local v10 = require(v9:WaitForChild("CameraShaker"))

v9 = require(v3.GameServices:WaitForChild("PetRideModes"))

local v11 = require(v3.GameServices:WaitForChild("PetRideSurface"))
local v12 = v3.Remotes.Game:WaitForChild("PetRideMode")
local LocalPlayer = v1.LocalPlayer
local v14 = v3:WaitForChild("Remotes"):WaitForChild("Game"):WaitForChild("PetDismount")
local v15 = v8:WaitForChild("Animals")

local function GetAnimalSounds(p1, p2)
	local v46 = v15:FindFirstChild(p1)
	local v47 = v46 and v46:IsA("Folder") and v46:FindFirstChild(p2)

	if v47 then
		local t6 = {}

		for v49, v50 in v47:GetChildren() do
			if v50:IsA("Sound") then
				table.insert(t6, v50)
			end
		end

		if #t6 > 0 then
			return t6
		end

		return nil
	end

	return nil
end
local function GetFootstepSounds(p3)
	return (GetAnimalSounds(p3, "Footsteps"))
end
local function EnsureRideSounds(p4, p5, p6, p7)
	local v56 = math.max(p7 or 1, 1)
	local t7 = {}

	for v58, v59 in p5, nil, nil do
		for i = 1, v56 do
			local v61 = if v56 > 1 then string.format("%s%d_%d_%s", p6, v58, i, v59.Name) else string.format("%s%d_%s", p6, v58, v59.Name)
			local v62 = p4:FindFirstChild(v61)

			if not v62 then
				v62 = v59:Clone()
				v62.Name = v61
				v62.Parent = p4
			end

			table.insert(t7, v62)
		end
	end

	return t7
end
local function PlayRandomClip(p8)
	if p8 and #p8 ~= 0 then
		local v64 = math.random(#p8)
		local v65 = p8[v64]

		if v65.Parent then
			v65.TimePosition = 0
			v65:Play()
		end

		return
	end
end
local function BaseVolumeOf(p9)
	local v67 = p9:GetAttribute("BaseVolume")

	if not v67 then
		v67 = p9.Volume
		p9:SetAttribute("BaseVolume", v67)
	end

	return v67
end
local function PlayFootstepClip(p10, p11)
	local v70 = p10:GetAttribute("FadeToken")

	p10:SetAttribute("FadeToken", (v70 or 0) + 1)
	p10:SetAttribute("Fading", false)

	local v71 = p10:GetAttribute("BaseVolume")

	if not v71 then
		v71 = p10.Volume
		p10:SetAttribute("BaseVolume", v71)
	end

	p10.Volume = v71
	p10.PlaybackSpeed = p11
	p10:Play()
end
local function StopFootstepClips(p12)
	if not p12 then
		return
	end

	for v73, v74 in p12, nil, nil do
		if v74.Playing and not v74:GetAttribute("Fading") then
			local v75 = v74:GetAttribute("BaseVolume")

			if not v75 then
				v75 = v74.Volume
				v74:SetAttribute("BaseVolume", v75)
			end

			local n1 = (v74:GetAttribute("FadeToken") or 0) + 1

			v74:SetAttribute("FadeToken", n1)
			v74:SetAttribute("Fading", true)
			task.spawn(function()
				local n2 = 0

				while n2 < 0.08 do
					local v268 = task.wait()

					n2 += v268

					if v74:GetAttribute("FadeToken") ~= n1 then
						return
					end

					local v269 = math.max(1 - n2 / 0.08, 0)

					v74.Volume = v75 * v269
				end

				v74:Stop()
				v74.Volume = v75
			end)
		end
	end
end
local function LegacyFootstepPitch(p13)
	local v78 = math.max(p13, 1)

	return (math.clamp((v78 / 70) ^ 0.3333333333333333 * 3, 1, 8))
end
local function EnsureLegacyClip(p14, p15, p16, p17)
	local v83 = p14:FindFirstChild(p15)

	if not v83 then
		v83 = Instance.new("Sound")
		v83.Name = p15
		v83.SoundId = p16
		v83.RollOffMode = Enum.RollOffMode.Inverse
		v83.RollOffMinDistance = 5
		v83.RollOffMaxDistance = 150
		v83.Parent = p14
	end

	v83.Volume = p17
	v83:SetAttribute("BaseVolume", p17)

	return { v83 }
end

local v25 = script:WaitForChild("Animations")
local t1 = {}

local function LoadAnimations(p18)
	local v85 = p18:WaitForChild("Humanoid"):WaitForChild("Animator")

	for v86, v87 in v25:GetChildren() do
		t1[v87.Name] = v85:LoadAnimation(v87)
	end
end

if LocalPlayer.Character then
	LoadAnimations(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(LoadAnimations)

local v28 = v10.new(Enum.RenderPriority.Camera.Value + 3, function(p19)
	local CurrentCamera = workspace.CurrentCamera

	if CurrentCamera then
		CurrentCamera.CFrame = CurrentCamera.CFrame * p19
	end
end)

v28._renderName = "CameraShakerRiding"

local t2 = {}

local function StopSync(p20)
	local v91 = t2[p20]

	if not v91 then
		return
	end

	t2[p20] = nil

	for v92, v93 in v91.Connections, nil, nil do
		v93:Disconnect()
	end

	for v94, v95 in v91.Tracks, nil, nil do
		v95:Stop(0.2)
		task.delay(0.2, function()
			v95:Destroy()
		end)
	end

	if v91.OffsetTarget and v91.OffsetTarget.Parent then
		v91.OffsetTarget[v91.OffsetProp] = v91.RootJointC0
	end

	if v91.FootstepSound then
		v91.FootstepSound:Stop()
	end

	StopFootstepClips(v91.GallopClips)
	StopFootstepClips(v91.FlyClips)

	if v91.DefaultRunSound then
		v91.DefaultRunSound.Volume = v91.DefaultRunVolume

		if v91.DefaultRunPlaybackSpeed then
			v91.DefaultRunSound.PlaybackSpeed = v91.DefaultRunPlaybackSpeed
		end
	end

	if v91.MutedCharSounds then
		for v96, v97 in v91.MutedCharSounds, nil, nil do
			if v97.Sound.Parent then
				v97.Sound.Volume = v97.Volume
			end
		end
	end

	if v91.WindSound then
		local v98 = v91.WindSound

		v91.WindSound = nil
		task.spawn(function()
			local v270 = v98.Volume
			local n1 = 0

			while n1 < 0.35 and v98.Parent do
				local v272 = task.wait()

				n1 += v272

				local v273 = math.max(1 - n1 / 0.35, 0)

				v98.Volume = v270 * v273
			end

			v98:Destroy()
		end)
	end

	if v91.Pet and v91.Pet.Parent then
		v91.Pet:SetAttribute("PredictedRideMode", nil)
	end

	if v91.AutoJumpEnabled ~= nil and v91.Humanoid then
		v91.Humanoid.AutoJumpEnabled = v91.AutoJumpEnabled
	end

	if v91.FlyParts then
		for v99, v100 in v91.FlyParts, nil, nil do
			v100:Destroy()
		end

		local v101 = p20:FindFirstChild("HumanoidRootPart")

		if v101 then
			v101.CanCollide = true

			if v91.Pet then
				local n1 = v101.CFrame.LookVector * Vector3.new(1, 0, 1)

				if n1.Magnitude > 0.001 then
					v101.CFrame = CFrame.lookAlong(v101.Position, n1.Unit)
				end

				v101.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			end
		end

		if v91.Humanoid then
			v91.Humanoid.AutoRotate = true
		end
	end

	if v91.CameraShaking then
		v28:Stop()
	end

	if v91.SavedStates and v91.Humanoid then
		for v103, v104 in v91.SavedStates, nil, nil do
			v91.Humanoid:SetStateEnabled(v103, v104)
		end
	end

	if v91.IsLocal and v91.Humanoid then
		v91.Humanoid.CameraOffset = Vector3.new(0, 0, 0)

		local CurrentCamera = workspace.CurrentCamera

		if CurrentCamera then
			local v106 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

			v5:Create(CurrentCamera, v106, { FieldOfView = 70 }):Play()
		end
	end
end

local t3 = {}
local t4 = { Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Ragdoll }

local function StartSync(p21)
	StopSync(p21)

	local n1 = (t3[p21] or 0) + 1

	t3[p21] = n1

	local v109 = p21:FindFirstChildOfClass("Humanoid")
	local v110 = p21:FindFirstChild("HumanoidRootPart")
	local v111 = v110 and v110:FindFirstChild("PetMountJoint")

	if v109 and v110 and v111 then
		local v112 = os.clock()

		repeat
			local u113 = v111.Part1 and v111.Part1.Parent

			if u113 then
				break
			end

			task.wait()
		until v112 + 5 < os.clock()

		if not u113 or n1 ~= t3[p21] or not v111.Parent then
			return
		end

		local v114 = os.clock()
		local v115

		repeat
			local v116 = u113:FindFirstChildOfClass("AnimationController")
			local u117 = v116 and v116:FindFirstChildOfClass("Animator")

			v115 = u113:FindFirstChild("Animations")

			if u117 and v115 then
				break
			end

			task.wait()
		until v114 + 5 < os.clock()

		if n1 ~= t3[p21] then
			return
		end

		if not v111.Parent or not u113.Parent or not p21.Parent then
			return
		end

		if u117 and v115 then
			local u118 = p21 == LocalPlayer.Character
			local v119 = u113:FindFirstChild("RootPart")
			local v120 = v119 and v119:FindFirstChild("Footstep")
			local v121 = u113:GetAttribute("PetName") or u113.Name
			local v122 = GetAnimalSounds(v121, "Footsteps")
			local v123 = v119 or u113:FindFirstChildWhichIsA("BasePart")
			local v124 = v122 and v123 and EnsureRideSounds(v123, v122, "RideFootstep_", 4) or nil
			local v125 = GetAnimalSounds(v121, "Fly")
			local v126 = v125 and v123 and EnsureRideSounds(v123, v125, "RideFly_", 4) or nil
			local n2 = 0
			local v128 = u113:FindFirstChild("Data")
			local v129 = v128 and v128:FindFirstChild("IsFlying")
			local v130, v131 = v9.Speeds(u113)
			local u132 = v130 ~= nil and v131 ~= nil
			local u133

			if u132 then
				u133 = u113:GetAttribute("RideMode") == "Fly"
			else
				u133 = false

				if v129 ~= nil then
					u133 = v129.Value == true
				end
			end

			local u134 = if u133 then v126 or not u132 and v124 else v124
			local u135 = u132 and u133
			local u136 = nil
			local u137 = os.clock()
			local u138 = os.clock()
			local u139 = false
			local n3 = -math.huge
			local u141 = false
			local u142 = tonumber(u113:GetAttribute("RideModeSequence")) or 0
			local u143 = nil
			local n4 = 0
			local u145 = u113:GetAttribute("RideToken")
			local v146 = GetAnimalSounds(v121, "Jumps")
			local v147 = GetAnimalSounds(v121, "Land")
			local u148 = v146 and v123 and EnsureRideSounds(v123, v146, "RideJump_") or nil
			local u149 = v147 and v123 and EnsureRideSounds(v123, v147, "RideLand_") or nil
			local v150 = v110:FindFirstChild("Jumping")
			local v151 = v110:FindFirstChild("Landing")

			local function SoundIdOf(p22, p23)
				if p22 and p22:IsA("Sound") and p22.SoundId ~= "" then
					return p22.SoundId
				end

				return p23
			end

			if not u148 and v123 and not u133 then
				local v153 = if v150 and v150:IsA("Sound") and v150.SoundId ~= "" then v150.SoundId else "rbxasset://sounds/action_jump.mp3"

				u148 = EnsureLegacyClip(v123, "RideJumpLegacy", v153, 4)
			end

			if not u149 and v123 and not u133 then
				local v154 = if v151 and v151:IsA("Sound") and v151.SoundId ~= "" then v151.SoundId else "rbxasset://sounds/action_jump_land.mp3"

				u149 = EnsureLegacyClip(v123, "RideLandLegacy", v154, 4)
			end

			local t8 = {}

			for v156, v157 in { v150, v151 }, nil, nil do
				if v157 and v157:IsA("Sound") then
					table.insert(t8, v157)
				end
			end

			local v158 = v128 and v128:FindFirstChild("NoFreezeJump")
			local u159 = v158 ~= nil and v158.Value == true
			local v160 = v128 and v128:FindFirstChild("FootstepSoundOverlap")

			local function ShouldOverlapSteps()
				return v160 ~= nil and v160.Value == true
			end

			local v162 = v128 and v128:FindFirstChild("SmallShakeOnStep")

			local function ShouldShakeOnStep()
				local v276 = u118

				if v276 then
					v276 = false

					if v162 ~= nil then
						v276 = v162.Value == true
					end
				end

				return v276
			end
			local function GetMovementSoundSpeed()
				local v277 = v128 and v128:FindFirstChild(if u133 then "FlySoundSpeed" else "FootstepSpeed")

				if not v277 and u133 and not u132 then
					v277 = v128 and v128:FindFirstChild("FootstepSpeed")
				end

				local v278 = v277 and v277:IsA("ValueBase") and tonumber(v277.Value)

				if v278 and v278 == v278 and not (v278 <= 0) and v278 ~= math.huge then
					return v278
				end

				return 1
			end

			local t9 = {
				Connections = {},
				Tracks = {},
				Humanoid = v109,
				IsLocal = u118,
				FootstepSound = v120,
				GallopClips = v124,
				FlyClips = v126
			}

			t2[p21] = t9

			local v166 = t9.Tracks

			if u118 then
				t9.SavedStates = {}

				for v167, v168 in t4, nil, nil do
					t9.SavedStates[v168] = v109:GetStateEnabled(v168)
					v109:SetStateEnabled(v168, false)
				end
			end

			if u118 then
				v28:Start()
				t9.CameraShaking = true
			end

			local v169 = v128 and v128:FindFirstChild("LegacyFootstepSpeed")

			local function GetLegacyFootstepPitch()
				local v279 = v169 and tonumber(v169.Value)

				if v279 and v279 > 0 then
					return v279
				end

				local v280 = math.max(v109.WalkSpeed, 1)

				return (math.clamp((v280 / 70) ^ 0.3333333333333333 * 3, 1, 8))
			end

			t9.MutedCharSounds = {}

			for v171, v172 in t8, nil, nil do
				table.insert(t9.MutedCharSounds, { Sound = v172, Volume = v172.Volume })
				v172.Volume = 0
			end

			local u173

			if v124 then
				u173 = true

				if not (#v124 > 0) then
					u173 = v120 ~= nil
				end
			else
				u173 = v120 ~= nil
			end

			local u174 = not u173 and (u132 or not u133)
			local u175 = nil
			local v176 = v110:FindFirstChild("Running")

			if v176 and v176:IsA("Sound") then
				t9.DefaultRunSound = v176
				t9.DefaultRunVolume = v176.Volume
				t9.DefaultRunPlaybackSpeed = v176.PlaybackSpeed

				if u174 then
					u175 = v176

					if u133 then
						v176.Volume = 0
					end
				else
					v176.Volume = 0
				end
			end

			local v177 = v110:FindFirstChild("FreeFalling")

			if u133 and v177 and v177:IsA("Sound") and v177.SoundId ~= "" then
				local Sound = Instance.new("Sound")

				Sound.Name = "RideWind"
				Sound.SoundId = v177.SoundId
				Sound.SoundGroup = v177.SoundGroup
				Sound.RollOffMode = v177.RollOffMode
				Sound.RollOffMinDistance = v177.RollOffMinDistance
				Sound.RollOffMaxDistance = v177.RollOffMaxDistance
				Sound.Looped = true
				Sound.Volume = 0
				Sound.Parent = v110
				Sound:Play()
				t9.WindSound = Sound
				task.spawn(function()
					local n1 = 0

					while n1 < 0.35 and t9.WindSound == Sound do
						local v282 = task.wait()

						n1 += v282
						Sound.Volume = math.min(n1 / 0.35, 1) * 1.6
					end
				end)
			end

			local u179 = nil

			if u118 then
				local u180 = false

				if u132 then
					t9.AutoJumpEnabled = v109.AutoJumpEnabled
					v109.AutoJumpEnabled = false

					local function WatchJumpButton(p24)
						if p24.Name == "JumpButton" and p24:IsA("GuiObject") then
							table.insert(t9.Connections, p24.InputEnded:Connect(function(p25)
								if p25.UserInputType == Enum.UserInputType.Touch then
									u180 = false
								end
							end))
						end
					end

					local v182 = LocalPlayer:FindFirstChildOfClass("PlayerGui")

					if v182 then
						for v183, v184 in v182:GetDescendants() do
							if v184.Name == "JumpButton" and v184:IsA("GuiObject") then
								table.insert(t9.Connections, v184.InputEnded:Connect(function(p26)
									if p26.UserInputType == Enum.UserInputType.Touch then
										u180 = false
									end
								end))
							end
						end

						table.insert(t9.Connections, v182.DescendantAdded:Connect(WatchJumpButton))
					end

					table.insert(t9.Connections, v7.InputEnded:Connect(function(p27)
						if p27.KeyCode == Enum.KeyCode.Space or p27.KeyCode == Enum.KeyCode.ButtonA then
							u180 = false
						end
					end))
					table.insert(t9.Connections, v7.WindowFocusReleased:Connect(function()
						u180 = false
					end))
				end

				table.insert(t9.Connections, v7.JumpRequest:Connect(function()
					if u132 then
						if not v7:GetFocusedTextBox() and not u180 then
							u180 = true

							if u136 and not u133 then
								u136("Fly")
							end

							return
						end
					elseif v109.FloorMaterial ~= Enum.Material.Air and u179 then
						u179()
					end
				end))
			end

			local u185 = nil
			local u186 = nil
			local t10 = {
				Idle = Enum.AnimationPriority.Idle,
				Run = Enum.AnimationPriority.Action2,
				Walk = Enum.AnimationPriority.Action2,
				Fly = Enum.AnimationPriority.Action2,
				Jump = Enum.AnimationPriority.Action3,
				Land = Enum.AnimationPriority.Action
			}

			local function LoadPetTrack(p28)
				if p28:IsA("Animation") and not v166[p28.Name] then
					local ok, result = pcall(u117.LoadAnimation, u117, p28)

					if not ok then
						local v289 = p28.Name
						local v290 = tostring(result)

						warn("PetRiding animation " .. v289 .. ": " .. v290)

						return
					end

					result.Priority = t10[p28.Name] or result.Priority

					if u132 and p28.Name == "Land" then
						result.Priority = Enum.AnimationPriority.Action3
						result.Looped = false
					end

					v166[p28.Name] = result

					if p28.Name == "Idle" then
						u185 = result
						result.Looped = true
						result:Play(0.3)
					end

					local v291 = u133 and v166.Fly or v166.Walk or v166.Run

					if v291 ~= u186 then
						if u186 then
							u186:Stop(0.2)
						end

						u186 = v291

						if u186 then
							u186.Looped = true
						end
					end

					return
				end
			end

			for v189, v190 in v115:GetChildren() do
				LoadPetTrack(v190)
			end

			table.insert(t9.Connections, v115.ChildAdded:Connect(LoadPetTrack))
			u185 = v166.Idle

			if u185 then
				u185.Looped = true
				u185:Play(0.3)
			end

			u186 = u133 and v166.Fly or v166.Walk or v166.Run

			if u186 then
				u186.Looped = true
			end

			local u191 = nil

			for v192, v193 in u113:GetDescendants() do
				if (v193.Name == "MiddleTorso" or v193:HasTag("SeatBone")) and v193:IsA("Bone") then
					u191 = v193

					break
				end
			end

			local v194 = p21:FindFirstChild("LowerTorso")
			local v195 = v194 and v194:FindFirstChild("Root") or v110:FindFirstChild("RootJoint")
			local u196 = nil
			local u197 = nil

			if v195 then
				if v195:IsA("AnimationConstraint") then
					u196 = v195.Attachment0
					u197 = "CFrame"
				elseif v195:IsA("JointInstance") then
					u196 = v195
					u197 = "C0"
				end
			end

			local v198 = u196 and u196[u197]

			if u196 then
				t9.OffsetTarget = u196
				t9.OffsetProp = u197
				t9.RootJointC0 = v198
			end

			if not u191 or not u196 then
				warn("PetRiding: bone-follow disabled - couldn't find the saddle Bone or the character's root joint")
			end

			local v199 = v128 and v128:FindFirstChild("NoFollowSeatOrientation")

			local function FollowsSeatOrientation()
				return v199 == nil or v199.Value ~= true
			end

			local v201 = v128 and (v128:FindFirstChild("OrientationAdjust") or v128:FindFirstChild("OrientaionAdjust"))

			local function GetLeanRot()
				if v201 then
					local v292 = v201.Value

					if v292.Magnitude > 0 then
						local v293 = CFrame.Angles
						local v294 = math.rad(v292.X)
						local v295 = math.rad(v292.Y)
						local v296 = math.rad(v292.Z)

						return v293(v294, v295, v296)
					end

					return CFrame.identity
				end

				return CFrame.identity
			end

			if u196 then
				local v203

				if v201 then
					local v204 = v201.Value

					if v204.Magnitude > 0 then
						local v205 = CFrame.Angles
						local v206 = math.rad(v204.X)
						local v207 = math.rad(v204.Y)
						local v208 = math.rad(v204.Z)

						v203 = v205(v206, v207, v208)
					else
						v203 = CFrame.identity
					end
				else
					v203 = CFrame.identity
				end

				u196[u197] = v203 * v198
			end

			local u209 = nil
			local u210 = nil

			if u191 then
				local v211 = u191.CFrame
				local v212 = u191.Parent

				while v212 and v212:IsA("Bone") do
					v211 = v212.CFrame * v211
					v212 = v212.Parent
				end

				if v212 and v212:IsA("BasePart") then
					u209 = v212
					u210 = v211
				end
			end

			local v213 = v111.Part1 and v111.Part1:FindFirstChildOfClass("Motor6D")
			local u214 = math.max(v109.WalkSpeed, 1)
			local n5 = 0

			local function GetSizeAnimSpeed()
				local v297 = tonumber(u113:GetAttribute("Weight"))

				if v297 and not (v297 <= 0) then
					local n1 = v297 / 10

					if n1 <= 1 then
						return 1
					end

					return n1 ^ 0.25
				end

				return 1
			end
			local function GetMoveAnimSpeed()
				local function Read(p29)
					local v455 = v128 and v128:FindFirstChild(p29)
					local v456 = v455 and v455:IsA("ValueBase") and tonumber(v455.Value)

					return v456 and v456 == v456 and v456 > 0 and v456 < math.huge and v456 or nil
				end

				local v300 = v128 and v128:FindFirstChild(if u133 then "FlyAnimationSpeed" else "RunAnimationSpeed")
				local v301 = v300 and v300:IsA("ValueBase") and tonumber(v300.Value)
				local v302 = v301 and v301 == v301 and v301 > 0 and v301 < math.huge and v301 or nil

				if not v302 then
					local v303 = v128 and v128:FindFirstChild("MovementAnimationSpeed")
					local v304 = v303 and v303:IsA("ValueBase") and tonumber(v303.Value)

					v302 = v304 and v304 == v304 and v304 > 0 and v304 < math.huge and v304 or nil or 1
				end

				v301 = tonumber(u113:GetAttribute("Weight"))

				local n1 = v301 / 10

				return v302 * (if v301 and not (v301 <= 0) then if n1 <= 1 then 1 else n1 ^ 0.25 else 1)
			end

			t9.LandPlayed = false
			t9.LandSoundPlayed = false

			local v218 = RaycastParams.new()

			v218.FilterType = Enum.RaycastFilterType.Exclude
			v218.FilterDescendantsInstances = { p21, u113 }
			v218.RespectCanCollide = true
			v218.IgnoreWater = true
			v218.CollisionGroup = v110.CollisionGroup

			local n6 = v109.HipHeight + v110.Size.Y / 2
			local LinearVelocity = nil
			local AlignOrientation = nil
			local u222 = nil
			local n7 = 0
			local n8 = 0
			local n9 = 0

			if (u133 or u132) and u118 then
				local Attachment = Instance.new("Attachment")

				Attachment.Name = "FlyAttachment"
				Attachment.Parent = v110
				LinearVelocity = Instance.new("LinearVelocity")
				LinearVelocity.Attachment0 = Attachment
				LinearVelocity.MaxForce = 100000
				LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
				LinearVelocity.Parent = v110
				AlignOrientation = Instance.new("AlignOrientation")
				AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
				AlignOrientation.Attachment0 = Attachment
				AlignOrientation.MaxTorque = math.huge
				AlignOrientation.Responsiveness = 40
				AlignOrientation.CFrame = v110.CFrame.Rotation
				AlignOrientation.Parent = v110
				t9.FlyParts = { Attachment, LinearVelocity, AlignOrientation }
				LinearVelocity.Enabled = u133
				AlignOrientation.Enabled = u133
				v109.AutoRotate = not u133
				u222 = RaycastParams.new()
				u222.FilterType = Enum.RaycastFilterType.Exclude
				u222.FilterDescendantsInstances = { p21, u113 }
				u222.RespectCanCollide = true
				u222.IgnoreWater = true
				u222.CollisionGroup = v110.CollisionGroup

				local v227 = nil

				for v228, v229 in u113:GetDescendants() do
					if v229:IsA("Bone") then
						local v230 = v229.TransformedWorldCFrame.Position.Y

						if not v227 or v227 > v230 then
							v227 = v230
						end
					end
				end

				n7 = if u132 then n6 + 10 else v110.Position.Y - (v227 or v110.Position.Y) + 10
			end

			local function ApplyRideMode(p30)
				local u307 = p30 == "Fly"

				if u307 == u133 then
					return
				end

				u133 = u307
				StopFootstepClips(v124)
				StopFootstepClips(v126)

				if v120 then
					v120:Stop()
				end

				u134 = if u307 then v126 else v124
				n2 = 0

				if u175 then
					u175.Volume = if u307 then 0 else 4
				end

				u135 = false

				if u307 then
					u137 = os.clock()
				else
					u138 = os.clock()
					u139 = false
				end

				u141 = false
				n3 = -math.huge

				if u186 then
					u186:Stop(0.18)
				end

				if v166.Jump then
					v166.Jump:Stop(0.1)
				end

				if v166.Land then
					v166.Land:Stop(0.1)
				end

				u186 = u307 and v166.Fly or v166.Walk or v166.Run

				if u186 then
					u186.Looped = true
				end

				if u307 and u186 then
					u186:Play(0.18)
				end

				if not u307 and v166.Land then
					v166.Land:Play(0.12)
				end

				n8 = 0
				n9 = 0

				if u118 then
					if LinearVelocity then
						LinearVelocity.Enabled = u307
					end

					if AlignOrientation then
						AlignOrientation.CFrame = v110.CFrame.Rotation
						AlignOrientation.Enabled = true
						t9.SettlingUntil = os.clock() + 0.18
					end

					v109.AutoRotate = not u307

					local v308 = u113:GetAttribute(if u307 then "RideFlySpeed" else "RideWalkSpeed")

					if type(v308) == "number" then
						v109.WalkSpeed = v308
					end

					if u307 then
						v109.Jump = false
						v109:ChangeState(Enum.HumanoidStateType.Freefall)

						return
					end

					local n1 = v110.CFrame.LookVector * Vector3.new(1, 0, 1)

					if n1.Magnitude > 0.001 and AlignOrientation then
						AlignOrientation.CFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), n1.Unit)
					end

					local v310 = v110.AssemblyLinearVelocity
					local v311 = v310.X
					local v312 = math.max(v310.Y, -12)

					v110.AssemblyLinearVelocity = Vector3.new(v311, v312, v310.Z)
					v110.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					v109:ChangeState(Enum.HumanoidStateType.Running)

					return
				end
			end

			if u132 then
				t9.Pet = u113

				local v232 = t9.Connections
				local v233 = u113:GetAttributeChangedSignal("RideMode")

				table.insert(v232, v233:Connect(function()
					if not u118 or not u143 then
						ApplyRideMode(u113:GetAttribute("RideMode"))
					end
				end))

				if u118 then
					table.insert(t9.Connections, v12.OnClientEvent:Connect(function(p31, p32, p33, p34)
						if p31 == u113 and p32 == u145 and not (p33 < u142) then
							u142 = p33
							u143 = nil
							u113:SetAttribute("PredictedRideMode", nil)
							ApplyRideMode(p34)

							return
						end
					end))
				end

				u136 = function(p35)
					if not u118 or not v111.Parent or v109.Health <= 0 or p35 == "Fly" == u133 then
						return
					end

					if p35 == "Fly" and (os.clock() - u138 < v9.LandingCooldown or not v11.Headroom(workspace, v110, v218)) then
						return
					end

					u142 += 1
					u143 = p35
					u113:SetAttribute("PredictedRideMode", p35)
					ApplyRideMode(p35)
					n4 = 0
				end
			end

			table.insert(t9.Connections, v6.Stepped:Connect(function(_, p37)
				if v213 then
					v213.Transform = CFrame.identity
				end

				if u191 and u196 and u209 then
					local v320 = u191.TransformedWorldCFrame
					local v321 = (u209.CFrame * u210):Inverse()
					local v322 = v110.CFrame
					local n1 = v322:Inverse() * (v320 * v321) * v322

					if v199 ~= nil and v199.Value == true then
						n1 = CFrame.new(0, n1.Y, 0)
					end

					local v324 = u196
					local v325 = u197
					local v326

					if v201 then
						local v327 = v201.Value

						if v327.Magnitude > 0 then
							local v328 = CFrame.Angles
							local v329 = math.rad(v327.X)
							local v330 = math.rad(v327.Y)
							local v331 = math.rad(v327.Z)

							v326 = v328(v329, v330, v331)
						else
							v326 = CFrame.identity
						end
					else
						v326 = CFrame.identity
					end

					v324[v325] = n1 * v326 * v198

					if u118 then
						v109.CameraOffset = Vector3.new(0, n1.Y, 0)
					end
				end

				if u132 then
					n6 = v109.HipHeight + v110.Size.Y / 2
					n7 = n6 + 10
					u214 = math.max(v109.WalkSpeed, 1)

					if u118 and u136 then
						local v332 = u113:GetAttribute("RideToken")

						if v332 and v332 ~= u145 then
							u145 = v332
							u142 = (tonumber(u113:GetAttribute("RideModeSequence")) or 0) + 1
							u143 = if u133 then "Fly" else "Walk"
							n4 = 0
						end

						if u143 and u145 and os.clock() >= n4 then
							n4 = os.clock() + 1
							v12:FireServer(u113, u145, u142, u143)
						end

						if t9.SettlingUntil and os.clock() >= t9.SettlingUntil then
							t9.SettlingUntil = nil

							if not u133 and AlignOrientation then
								AlignOrientation.Enabled = false
							end
						end

						local CurrentCamera = workspace.CurrentCamera
						local v334 = CurrentCamera and CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 0)
						local n17 = v334 * Vector3.new(1, 0, 1)
						local v336 = n17.Magnitude > 0.001 and v109.MoveDirection:Dot(n17.Unit) or 0

						if v334.Y < v9.TakeoffLookY - 0.1 or v336 < 0.05 then
							u139 = true
						end

						if not u133 and u139 and v9.ShouldTakeoff(v334.Y, v336, os.clock(), u138) then
							u136("Fly")
						elseif u133 then
							local v337 = v110.AssemblyLinearVelocity
							local u338 = true

							if not (v337.Y < -0.5) then
								u338 = false

								if v334.Y < -0.1 then
									u338 = v109.MoveDirection.Magnitude > 0.05
								end
							end

							if u338 then
								n3 = os.clock()
							end

							if v334.Y > 0.1 and v109.MoveDirection.Magnitude > 0.05 then
								n3 = -math.huge
							end

							local v339 = nil
							local v340 = nil

							if os.clock() - n3 < 0.8 then
								local v341, v342 = v11.Ground(workspace, v110, n6, v337, p37, v218)

								v339 = v341
								v340 = v342
							end

							u141 = v339 ~= nil and v340 < 12

							if v339 and v9.ShouldLand(true, v340, v339.Normal.Y, os.clock(), u137) then
								u136("Walk")
							end
						end
					end
				end

				local u343 = v109.FloorMaterial ~= Enum.Material.Air
				local v344 = v110.AssemblyLinearVelocity
				local v345 = if u133 then v344.Magnitude else (v344 * Vector3.new(1, 0, 1)).Magnitude
				local v346 = u186

				if v346 then
					local v347 = v166.Jump

					if u133 then
						if v346.IsPlaying then
							local v348 = math.clamp(v345 / u214, 0.5, 2)

							local function Read(p38)
								local v458 = v128 and v128:FindFirstChild(p38)
								local v459 = v458 and v458:IsA("ValueBase") and tonumber(v458.Value)

								return v459 and v459 == v459 and v459 > 0 and v459 < math.huge and v459 or nil
							end

							local v350 = v128 and v128:FindFirstChild(if u133 then "FlyAnimationSpeed" else "RunAnimationSpeed")
							local v351 = v350 and v350:IsA("ValueBase") and tonumber(v350.Value)
							local v352 = v351 and v351 == v351 and v351 > 0 and v351 < math.huge and v351 or nil

							if not v352 then
								local v353 = v128 and v128:FindFirstChild("MovementAnimationSpeed")
								local v354 = v353 and v353:IsA("ValueBase") and tonumber(v353.Value)

								v352 = v354 and v354 == v354 and v354 > 0 and v354 < math.huge and v354 or nil or 1
							end

							local v355 = tonumber(u113:GetAttribute("Weight"))
							local n18 = v355 / 10

							v346:AdjustSpeed(v348 * (v352 * (if v355 and not (v355 <= 0) then if n18 <= 1 then 1 else n18 ^ 0.25 else 1)))

							if v345 < 2 and not u132 then
								n5 += p37

								if n5 > 0.4 then
									v346:Stop(0.4)
								end
							else
								n5 = 0
							end
						elseif v345 > 4 or u132 then
							n5 = 0
							v346:Play(0.25)
						end
					elseif u343 and v345 > 1 and (not v347 or not v347.IsPlaying) then
						if not v346.IsPlaying then
							v346:Play(0.15)
						end

						local n19 = v345 / u214

						local function v358(p38)
							local v458 = v128 and v128:FindFirstChild(p38)
							local v459 = v458 and v458:IsA("ValueBase") and tonumber(v458.Value)

							return v459 and v459 == v459 and v459 > 0 and v459 < math.huge and v459 or nil
						end

						local v359 = v128 and v128:FindFirstChild(if u133 then "FlyAnimationSpeed" else "RunAnimationSpeed")
						local v360 = v359 and v359:IsA("ValueBase") and tonumber(v359.Value)
						local v361 = v360 and v360 == v360 and v360 > 0 and v360 < math.huge and v360 or nil

						if not v361 then
							local v362 = v128 and v128:FindFirstChild("MovementAnimationSpeed")
							local v363 = v362 and v362:IsA("ValueBase") and tonumber(v362.Value)

							v361 = v363 and v363 == v363 and v363 > 0 and v363 < math.huge and v363 or nil or 1
						end

						local v364 = tonumber(u113:GetAttribute("Weight"))
						local n20 = v364 / 10

						v346:AdjustSpeed(n19 * (v361 * (if v364 and not (v364 <= 0) then if n20 <= 1 then 1 else n20 ^ 0.25 else 1)))
					elseif v346.IsPlaying and (v345 <= 1 or not u343) then
						v346:Stop(0.25)
					end
				end

				if u134 and #u134 > 0 then
					if if u133 then (v126 ~= nil or not u132) and (if u186 then u186.IsPlaying else v345 > 1) else u343 and v345 > 1 then
						local v366 = os.clock()

						if v366 >= n2 then
							local v367 = u134
							local v368 = math.random(#u134)
							local v369 = v367[v368]
							local v370 = math.max(v109.WalkSpeed, 1)
							local v371 = math.max(v345, v109.MoveDirection.Magnitude * v370)
							local v372 = math.clamp(v371 / v370, 0.7, 2)

							PlayFootstepClip(v369, v372)

							if not u133 then
								local v373 = u118

								if v373 then
									v373 = false

									if v162 ~= nil then
										v373 = v162.Value == true
									end
								end

								if v373 then
									v28:ShakeOnce(v372 * 2.8, 15, 0, 0.2, Vector3.new(0, 0.35, 0), Vector3.new(1, 0, 0.6))
								end
							end

							local n21

							if v160 ~= nil and v160.Value == true then
								local v376 = GetMovementSoundSpeed()

								n21 = 0.3 / v372 / v376
							else
								local n22 = v369.TimeLength / v372 * 0.85
								local v377 = GetMovementSoundSpeed()

								n21 = n22 / v377
							end

							local v378 = math.clamp(n21, 0.05, 3)

							n2 = v366 + v378
						end
					else
						StopFootstepClips(u134)
						n2 = 0
					end
				elseif v120 then
					local u379 = if u133 then not u132 and v345 > 1 else u343 and v345 > 1

					if u379 and not v120.Playing then
						v120:Play()
					elseif not u379 and v120.Playing then
						v120:Stop()
					end

					if v120.Playing then
						v120.PlaybackSpeed = v345 / u214
					end
				elseif u175 then
					u175.Volume = if u132 and u133 then 0 else 4

					local v380 = u175
					local v381 = v169 and tonumber(v169.Value)
					local v382

					if v381 and v381 > 0 then
						v382 = v381
					else
						local v383 = math.max(v109.WalkSpeed, 1)

						v382 = math.clamp((v383 / 70) ^ 0.3333333333333333 * 3, 1, 8)
					end

					v380.PlaybackSpeed = v382
				end

				if not u133 then
					local v384 = not u159 and v166.Jump

					if v384 and v384.IsPlaying and v384.Speed > 0 and v384.Length > 0 and v384.TimePosition >= v384.Length - math.max(p37 * v384.Speed * 2, 0.03) then
						v384.TimePosition = math.max(v384.Length - 0.001, 0)
						v384:AdjustSpeed(0)
					end

					if u343 then
						t9.LandPlayed = false
						t9.LandSoundPlayed = false
					elseif v344.Y < -1 then
						local v385 = v166.Land

						if (not t9.LandPlayed or not t9.LandSoundPlayed) and workspace:Raycast(v110.Position, Vector3.new(0, -(-v344.Y * 0.2 + n6), 0), v218) then
							if not t9.LandSoundPlayed then
								t9.LandSoundPlayed = true

								local v386 = u149

								if v386 and #v386 ~= 0 then
									local v387 = math.random(#v386)
									local v388 = v386[v387]

									if v388.Parent then
										v388.TimePosition = 0
										v388:Play()
									end
								end
							end

							if v385 and not t9.LandPlayed and not v385.IsPlaying then
								t9.LandPlayed = true

								local v389 = v166.Jump

								if v389 and v389.IsPlaying then
									v389:Stop(0.1)
								end

								v385:Play(0.05)
							end
						end
					end
				end

				if u133 and LinearVelocity and LinearVelocity.Parent then
					local CurrentCamera = workspace.CurrentCamera
					local v391 = CurrentCamera and CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1)
					local vector3 = Vector3.new(v391.X, 0, v391.Z)

					vector3 = if vector3.Magnitude > 0.001 then vector3.Unit else v110.CFrame.LookVector

					local v393 = vector3:Cross(Vector3.new(0, 1, 0))
					local v394 = v109.MoveDirection
					local v395 = v394:Dot(vector3)
					local v396 = v394:Dot(v393)
					local n23 = 0
					local n24 = 0
					local v399 = vector3

					if v394.Magnitude > 0.05 then
						local v400 = math.clamp(v391.Y, -1, 1)
						local v401 = math.asin(v400)
						local v402 = math.atan2(v396, v395)
						local u403 = math.abs(v402) > 1.7453292519943295
						local n10 = if u403 then v402 - math.sign(v402) * 3.141592653589793 else v402
						local v405 = math.clamp(n10, -1.3962634015954636, 1.3962634015954636)
						local n11 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), -v405) * (if u403 then -vector3 else vector3)
						local v407 = math.cos(v401)
						local v408 = math.sin(v401)
						local n12 = (n11 * v407 + Vector3.new(0, 1, 0) * v408) * (v394.Magnitude * v109.WalkSpeed)
						local v410 = n12.Y < 0 and workspace:Raycast(v110.Position, Vector3.new(0, -500, 0), u222)

						if v410 then
							local v411 = math.max(v110.Position.Y - (v410.Position.Y + (n7 - 10)), 0)
							local v412 = math.max(p37, 0.001)
							local n13 = v411 / v412

							if n13 < -n12.Y then
								n12 = Vector3.new(n12.X, -n13, n12.Z)
							end
						end

						if n12.Y > 0 and v109.FloorMaterial ~= Enum.Material.Air then
							v109:ChangeState(Enum.HumanoidStateType.Freefall)
						end

						LinearVelocity.VectorVelocity = n12
						v399 = n11
						n23 = v401
						n24 = -math.clamp(v405 * 0.45, -0.6981317007977318, 0.6981317007977318)
					else
						local v414 = workspace:Raycast(v110.Position, Vector3.new(0, -100, 0), u222)

						if v414 then
							local v415 = LinearVelocity
							local v416 = math.max(v414.Position.Y + n7 - v110.Position.Y, 0)
							local v417 = math.clamp(v416 * 4, 0, 30)

							v415.VectorVelocity = Vector3.new(0, v417, 0)
						else
							LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
						end
					end

					if u132 and not u135 and os.clock() - u137 < v9.TakeoffLiftSeconds then
						local v418 = LinearVelocity.VectorVelocity
						local v419 = LinearVelocity
						local v420 = v418.X
						local v421 = math.max(v418.Y, v9.TakeoffLiftSpeed)

						v419.VectorVelocity = Vector3.new(v420, v421, v418.Z)
						v109:ChangeState(Enum.HumanoidStateType.Freefall)
					end

					if u132 then
						if u141 and v394.Magnitude <= 0.05 then
							LinearVelocity.VectorVelocity = Vector3.new(0, -12, 0)
						end

						LinearVelocity.VectorVelocity = v11.Slide(workspace, v110, LinearVelocity.VectorVelocity, p37, u222)
					end

					local v422 = n8
					local n14 = n23 - n8
					local v424 = math.min(p37 * 6, 1)

					n8 = v422 + n14 * v424

					local v425 = n9
					local n15 = n24 - n9
					local v427 = math.min(p37 * 6, 1)

					n9 = v425 + n15 * v427

					local v428 = AlignOrientation
					local v429 = CFrame.lookAlong(Vector3.new(0, 0, 0), v399)
					local v430 = CFrame.Angles(n8, 0, n9)

					v428.CFrame = v429 * v430
				end

				local v431 = u118 and (LocalPlayer:GetAttribute("FocusFrameDepth") or 0) == 0 and workspace.CurrentCamera

				if v431 then
					local v432 = v431.FieldOfView
					local n16 = math.clamp(v345 / 150, 0, 1) * 30 + 70 - v431.FieldOfView
					local v434 = math.min(p37 * 8, 1)

					v431.FieldOfView = v432 + n16 * v434
				end
			end))

			local v234 = v128 and v128:FindFirstChild("JumpWindup")
			local v235 = v234 and v234.Value or 0.25

			if u118 then
				local v236 = require(game.ReplicatedStorage.GameServices:WaitForChild("RideCollisionGuard"))

				table.insert(t9.Connections, v236.Attach(p21, u113, v110, v109, LinearVelocity))
			end

			local v237 = v128 and v128:FindFirstChild("JumpAnimationSpeed")

			u179 = function()
				if u132 then
					return
				end

				if os.clock() - (t9.JumpCueClock or 0) < 0.35 then
					return
				end

				t9.JumpCueClock = os.clock()

				local v435 = u148

				if v435 and #v435 ~= 0 then
					local v436 = math.random(#v435)
					local v437 = v435[v436]

					if v437.Parent then
						v437.TimePosition = 0
						v437:Play()
					end
				end

				if u186 then
					u186:Stop(0.1)
				end

				v435 = v166.Jump

				if v435 then
					if not v435.IsPlaying then
						v435:Play(0.05)
					end

					v435.TimePosition = v235

					local v438 = tonumber(v237 and v237.Value) or 1

					if v438 <= 0 then
						v438 = 1
					end

					v435:AdjustSpeed(v438)
				end
			end
			table.insert(t9.Connections, v109.StateChanged:Connect(function(_, p40)
				local v441 = v166.Jump
				local v442 = v166.Land

				if u132 and p40 == Enum.HumanoidStateType.Jumping then
				elseif u132 and u133 then
				elseif p40 == Enum.HumanoidStateType.Jumping then
					t9.LandPlayed = false
					t9.LandSoundPlayed = false
					u179()
				elseif p40 == Enum.HumanoidStateType.Landed then
					if v441 then
						v441:Stop(0.1)
					end

					if not t9.LandSoundPlayed then
						t9.LandSoundPlayed = true

						local v443 = u149

						if v443 and #v443 ~= 0 then
							local v444 = math.random(#v443)
							local v445 = v443[v444]

							if v445.Parent then
								v445.TimePosition = 0
								v445:Play()
							end
						end
					end

					if v442 and not v442.IsPlaying then
						v442:Play(0.1)
					end
				end
			end))

			return
		end

		local v238 = string.format
		local v239 = u113:GetAttribute("PetName") or u113.Name

		warn(v238("PetRiding: %s never replicated an Animator and animation clips within %ds", v239, 5))
		task.delay(1, function()
			if t3[p21] == n1 and v111.Parent and p21.Parent then
				StartSync(p21)
			end
		end)

		return
	end
end
local function HandleDismountAction(_, p42)
	if v2.GameplayBlocked() then
		return Enum.ContextActionResult.Pass
	end

	if p42 == Enum.UserInputState.Begin then
		v14:FireServer()
	end

	return Enum.ContextActionResult.Sink
end

local u35 = nil
local u36 = false

local function RefreshRidePose()
	local u242 = true

	if LocalPlayer:GetAttribute("IsRiding") ~= true then
		u242 = LocalPlayer:GetAttribute("IsPassenger") == true
	end

	if u242 == u36 then
		return
	end

	u36 = u242

	local Character = LocalPlayer.Character

	if u242 then
		local v244 = Character and Character:FindFirstChild("Animate")

		if v244 and v244:IsA("BaseScript") then
			v244.Disabled = true
			u35 = v244
		end

		local v245 = t1.Ride
		local v246 = Character and Character:FindFirstChildOfClass("Humanoid")
		local v247 = v246 and v246:FindFirstChildOfClass("Animator")

		if v247 then
			for v248, v249 in v247:GetPlayingAnimationTracks() do
				if v249 ~= v245 then
					v249:Stop(0.2)
				end
			end
		end

		if v245 then
			v245.Priority = Enum.AnimationPriority.Action
			v245:Play(0.2)
		end

		v4:BindAction("PetDismount", HandleDismountAction, false, Enum.KeyCode.X, Enum.KeyCode.ButtonB)

		return
	end

	if u35 and u35.Parent then
		u35.Disabled = false
	end

	u35 = nil

	local v250 = t1.Ride

	if v250 then
		v250:Stop(0.2)
	end

	v4:UnbindAction("PetDismount")
end

LocalPlayer:GetAttributeChangedSignal("IsRiding"):Connect(RefreshRidePose)
LocalPlayer:GetAttributeChangedSignal("IsPassenger"):Connect(RefreshRidePose)

local t5 = {}

local function StartHeldIdle(_)
end
local function StopHeldIdle(p44)
	local v253 = t5[p44]

	t5[p44] = nil

	if typeof(v253) == "Instance" then
		v253:Stop(0.2)
	end
end
local function WatchCharacter(p45)
	local u255 = p45:GetAttribute("VolcanoScaleFactor") or 1
	local u256 = false

	local function QueueGeometryRefresh()
		if u256 then
			return
		end

		u256 = true
		task.defer(function()
			u256 = false

			if not p45.Parent then
				return
			end

			local v460 = p45:GetAttribute("VolcanoScaleFactor") or 1
			local n1 = v460 / u255

			u255 = v460

			local v462 = t2[p45]

			if v462 and v462.RootJointC0 then
				local v463 = v462.RootJointC0

				v462.RootJointC0 = CFrame.new(v463.Position * n1) * v463.Rotation
			end

			local v464 = p45:FindFirstChild("HumanoidRootPart")

			if v464 and v464:FindFirstChild("PetMountJoint") then
				StartSync(p45)
			end
		end)
	end

	local connection = p45:GetAttributeChangedSignal("VolcanoScaleFactor"):Connect(QueueGeometryRefresh)
	local connection2 = p45:GetAttributeChangedSignal("RideGeometryRevision"):Connect(QueueGeometryRefresh)

	local connection3 = p45.ChildAdded:Connect(function(p46)
		if p46:IsA("Tool") then
			p46:HasTag("Pet")
		end
	end)

	local connection4 = p45.ChildRemoved:Connect(function(p47)
		if p47:IsA("Tool") then
			local v448 = t5[p47]

			t5[p47] = nil

			if typeof(v448) == "Instance" then
				v448:Stop(0.2)
			end
		end
	end)

	local v262 = p45:FindFirstChildOfClass("Tool")

	if v262 then
		v262:HasTag("Pet")
	end

	local connection5 = p45.DescendantAdded:Connect(function(p48)
		if p48.Name == "PetMountJoint" and p48:IsA("Motor6D") then
			task.defer(StartSync, p45)
		end
	end)

	local connection6 = p45.DescendantRemoving:Connect(function(p49)
		if p49.Name == "PetMountJoint" then
			StopSync(p45)
		end
	end)

	p45.AncestryChanged:Connect(function()
		if not p45.Parent then
			connection5:Disconnect()
			connection:Disconnect()
			connection2:Disconnect()
			connection6:Disconnect()
			connection3:Disconnect()
			connection4:Disconnect()

			local v451 = p45:FindFirstChildOfClass("Tool")

			if v451 then
				local v452 = t5[v451]

				t5[v451] = nil

				if typeof(v452) == "Instance" then
					v452:Stop(0.2)
				end
			end

			StopSync(p45)
		end
	end)

	local v265 = p45:FindFirstChild("HumanoidRootPart")

	if v265 and v265:FindFirstChild("PetMountJoint") then
		StartSync(p45)
	end
end

v1.PlayerAdded:Connect(function(p50)
	p50.CharacterAdded:Connect(WatchCharacter)

	if p50.Character then
		WatchCharacter(p50.Character)
	end
end)

for v42, v43 in v1:GetPlayers() do
	v43.CharacterAdded:Connect(WatchCharacter)

	if v43.Character then
		WatchCharacter(v43.Character)
	end
end
