local v1 = game:GetService("ReplicatedStorage")
local v2 = game:GetService("RunService")
local v3 = game:GetService("Players")
local v4 = v1:WaitForChild("GameServices")
local v5 = require(v4:WaitForChild("General"))
local v6 = v1:WaitForChild("GameServices")

v4 = require(v6:WaitForChild("PetAging"))
v6 = require(script.Parent:WaitForChild("PetRenderer"))

local function SeedFor(p1)
	local n1 = 0

	for i = 1, #p1 do
		local v22 = string.byte(p1, i)

		n1 = (n1 * 31 + v22) % 2147483647
	end

	return n1
end
local function PointOnPlot(p2, p3)
	local v25 = math.max(p2.Size.X / 2 - 3, 0.5)
	local n1 = p2.Size.Z / 2
	local n2 = -n1 + 19.5
	local n3 = n1 - 3

	if n2 > n3 - 1 then
		n2 = n3 - 1
	end

	local v29 = CFrame.new
	local v30 = p3:NextNumber()
	local n4 = p2.Size.Y / 2
	local v32 = p3:NextNumber()
	local v33 = v29((v30 - 0.5) * (v25 * 2), n4, n2 + v32 * (n3 - n2))

	return (p2.CFrame * v33).Position
end
local function EraOpening(p4, p5, p6)
	local v37 = Random.new(p5 + p6 * 104729)

	return PointOnPlot(p4, v37), v37:NextInteger(5, 15)
end
local function SolvePet(p7, p8, p9, p10)
	local v42 = math.floor(p10 / 60)
	local n1 = (v42 + 1) * 60
	local n2 = v42 * 60
	local v45 = Random.new(p8 + v42 * 104729)
	local v46 = PointOnPlot(p7, v45)
	local v47 = v45:NextInteger(5, 15)
	local v48 = Random.new(p8 + (v42 + 1) * 104729)
	local v49 = PointOnPlot(p7, v48)
	local v50 = v48:NextInteger(5, 15)
	local v51 = Random.new(p8 + v42 * 7919)

	v48 = 0

	while true do
		local v52 = v51:NextInteger(1, 3)

		if n1 - n2 <= v52 + 0.4 then
			break
		end

		if p10 < n2 + v52 then
			return {
				Moving = false,
				Leg = v48,
				Position = v46,
				Height = v47,
				ValidUntil = n2 + v52
			}
		end

		local n3 = n2 + v52

		v48 += 1

		local v54 = PointOnPlot(p7, v51)
		local v55 = v51:NextInteger(5, 15)
		local v56 = (v54 - v46).Magnitude
		local v57 = math.max(p9, 0.1)
		local v58 = math.clamp(v56 / v57, 0.4, 2.6)

		if p10 < n3 + v58 then
			return {
				Moving = true,
				Leg = v48,
				From = v46,
				Target = v54,
				Height = v55,
				StartTime = n3,
				Duration = v58,
				ValidUntil = n3 + v58
			}
		end

		n2 = n3 + v58
		v46 = v54
		v47 = v55
	end

	local v59 = math.max(n1 - n2, 0.1)

	return {
		Moving = true,
		Leg = v48 + 1,
		From = v46,
		Target = v49,
		Height = v50,
		StartTime = n2,
		Duration = v59,
		ValidUntil = n1
	}
end
local function EraSpeed(p11, p12, p13)
	if not p11.SpeedReference or not p11.BirthTime then
		return p11.MoveSpeed or 6
	end

	local v63 = os.time()

	v63 = v4.StateFrom(p11.BirthTime, v63 - (p12 - p13 * 60) / 0.5, p11)

	if not p11.BaseWeight or not v4.WeightFor(p11.BaseWeight, v63) then
		local v64 = v4.WeightStandardKG
	end

	return p11.SpeedReference
end

local t1 = {}

v3.PlayerRemoving:Connect(function(p14)
	t1[p14.UserId] = nil
end)

local function BaseplateFor(p15)
	local v67 = v3:GetPlayerByUserId(p15)
	local v68 = t1[p15]

	if v67 and v68 and v68.Plot.Parent == workspace:FindFirstChild("Plots") and v68.Owner.Parent == v68.Data and v68.Data.Parent == v68.Plot and v67 == v68.Owner.Value and v68.Baseplate.Parent == v68.Plot then
		return v68.Baseplate
	end

	t1[p15] = nil

	local v69 = v67 and v5:GetPlot(v67)
	local v70 = v69 and v69:FindFirstChild("Baseplate")
	local v71 = v69 and v69:FindFirstChild("Data")
	local v72 = v71 and v71:FindFirstChild("Owner")

	if v70 and v72 then
		t1[p15] = { Plot = v69, Data = v71, Owner = v72, Baseplate = v70 }
	end

	return v70
end

local v14 = game:GetService("ProximityPromptService")
local t2 = { RidePrompt = true, Ride = true, Feed = true }
local t3 = {}

v14.PromptShown:Connect(function(p16)
	if t2[p16.Name] then
		t3[p16] = true
	end
end)
v14.PromptHidden:Connect(function(p17)
	t3[p17] = nil
end)

local function IsHeld(p18)
	local v76 = p18.Model

	for v77 in t3, nil, nil do
		if not v77.Parent then
			t3[v77] = nil
		elseif v77:IsDescendantOf(v76) then
			return true
		end
	end

	return false
end

local u18 = os.clock()

v2.Heartbeat:Connect(function()
	local v78 = os.clock()
	local n1 = v78 - u18

	u18 = v78

	local v80 = workspace:GetServerTimeNow()
	local t4 = {}

	for _, v in pairs(v6.GetAll()) do
		if v.Model and v.Model.Parent then
			local v84 = v.OwnerUserId

			if IsHeld(v) then
				v6.PauseMove(v84, v.PetKey)
				v.FreezeOffset = (v.FreezeOffset or 0) + n1
			else
				if v.Paused then
					v6.ResumeMove(v84, v.PetKey)
				end

				local n2 = (v80 - (v.FreezeOffset or 0)) * 0.5

				if t4[v84] == nil then
					t4[v84] = BaseplateFor(v84) or false
				end

				local v86 = t4[v84]

				if v86 then
					local v87 = v.WanderSeed

					if not v87 then
						local v88 = v.PetKey

						v87 = 0

						for i = 1, #v88 do
							local v90 = string.byte(v88, i)

							v87 = (v87 * 31 + v90) % 2147483647
						end

						v.WanderSeed = v87
					end

					local v91 = math.floor(n2 / 60)

					if v.WanderEra ~= v91 then
						v.WanderEra = v91
						v.WanderSpeed = EraSpeed(v, n2, v91)
					end

					local t5 = v.WanderSolution
					local v93 = v.WanderSpeed or 6

					if not t5 or n2 < t5.At or n2 >= t5.State.ValidUntil or v91 ~= t5.Era or v87 ~= t5.Seed or v93 ~= t5.Speed or v86 ~= t5.Baseplate or t5.CFrame ~= v86.CFrame or t5.Size ~= v86.Size then
						local v94 = v86.CFrame
						local v95 = v86.Size
						local v96 = SolvePet(v86, v87, v93, n2)
						t5 = {
							At = n2,
							Era = v91,
							Seed = v87,
							Speed = v93,
							Baseplate = v86,
							CFrame = v94,
							Size = v95,
							State = v96
						}
						v.WanderSolution = t5
					end

					local v97 = t5.State

					if v97.Leg ~= v.WanderLeg then
						v.WanderLeg = v97.Leg

						local v98 = v.FlyHeight or v97.Height

						if v97.Moving then
							local v99 = math.clamp(n2 - v97.StartTime, 0, v97.Duration)
							local n3 = v97.Duration > 0 and v99 / v97.Duration or 1

							v.FlyHeight = v98 + (v97.Height - v98) * n3
							v6.SnapTo(v84, v.PetKey, v97.From:Lerp(v97.Target, n3))
							v.FlyHeight = v97.Height
							v6.MoveTo(v84, v.PetKey, v97.Target, (v97.Duration - v99) / 0.5)
						else
							v.FlyHeight = v97.Height
							v6.SnapTo(v84, v.PetKey, v97.Position)
						end
					end
				end
			end
		end
	end
end)
