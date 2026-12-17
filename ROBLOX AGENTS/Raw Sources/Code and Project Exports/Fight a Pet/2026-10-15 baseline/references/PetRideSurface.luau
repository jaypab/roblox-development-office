return {
	Headroom = function(p1, p2, p3)
		local v4 = math.min(p2.Size.X, p2.Size.Z)
		local v5 = math.max(0.5, v4 * 0.45)

		return p1:Spherecast(p2.Position, v5, Vector3.new(0, 12, 0), p3) == nil
	end,
	Ground = function(p4, p5, p6, p7, p8, p9)
		local v12 = math.min(p8, 0.15)
		local n1 = p7 * Vector3.new(1, 0, 1) * v12

		if n1.Magnitude > 8 then
			n1 = n1.Unit * 8
		end

		local v14 = math.min(p5.Size.X, p5.Size.Z)
		local v15 = math.clamp(v14 * 0.4, 0.4, 1.2)

		v14 = p5.CFrame.RightVector * Vector3.new(1, 0, 1)
		v14 = v14.Magnitude > 0.01 and v14.Unit or Vector3.new(1, 0, 0)

		local t1 = {}

		for v17, v18 in { Vector3.new(0, 0, 0), v14 * v15, -v14 * v15 }, nil, nil do
			local v19 = p4:Raycast(p5.Position + n1 + v18 + Vector3.new(0, 2, 0), Vector3.new(-0, -1, -0) * (p6 + 16), p9)

			if not v19 or v19.Normal.Y < 0.5 then
				return nil
			end

			table.insert(t1, v19)
		end

		local v20 = t1[1].Position.Y

		if v15 < n1.Magnitude and (not p4:Raycast(p5.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -1, -0) * (p6 + 16), p9) or p4:Raycast(p5.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -1, -0) * (p6 + 16), p9).Normal.Y < 0.5 or math.abs(p4:Raycast(p5.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -1, -0) * (p6 + 16), p9).Position.Y - v20) > 2) then
			return nil
		end

		for v21, v22 in t1, nil, nil do
			if math.abs(v22.Position.Y - v20) > 2 then
				return nil
			end
		end

		return t1[1], p5.Position.Y - v20 - p6
	end,
	Slide = function(p10, p11, p12, p13, p14)
		if p12.Magnitude < 0.01 then
			return p12
		end

		local v28 = math.min(p11.Size.X, p11.Size.Z)
		local v29 = math.max(0.5, v28 * 0.45)
		local v30 = math.min(p13, 0.25)

		v30 = p10:Spherecast(p11.Position, v29, p12 * v30, p14)

		if not v30 then
			return p12
		end

		v28 = p12:Dot(v30.Normal)

		if v28 >= 0 then
			return p12
		end

		local v31 = math.max(v30.Distance - 0.15, 0)
		local v32 = math.max(p13, 0.004166666666666667)
		local v33 = math.min(-v28, v31 / v32)

		return p12 - v30.Normal * (v28 + v33)
	end,
	InitialRideMode = function(p15, p16, p17, p18, p19)
		if p17:GetState() == Enum.HumanoidStateType.Jumping and p18.AssemblyLinearVelocity.Y > 1 then
			return "Fly"
		end

		if p17.FloorMaterial ~= Enum.Material.Air then
			return "Walk"
		end

		local v39 = RaycastParams.new()

		v39.FilterType = Enum.RaycastFilterType.Exclude

		local t2 = { p16 }

		for v41, v42 in p19 or {}, nil, nil do
			table.insert(t2, v42)
		end

		for v43, v44 in p16:GetDescendants() do
			if v44:IsA("NoCollisionConstraint") and v44.Name == "VolcanoShellBypass" and v44.Part1 then
				table.insert(t2, v44.Part1)
			end
		end

		v39.FilterDescendantsInstances = t2
		v39.RespectCanCollide = true
		v39.IgnoreWater = true
		v39.CollisionGroup = p18.CollisionGroup

		local n1 = p17.HipHeight + p18.Size.Y / 2

		if p17.RigType == Enum.HumanoidRigType.R6 then
			local v46 = p16:FindFirstChild("Left Leg")

			n1 += v46 and v46.Size.Y or 2
		end

		local v47 = p15:Raycast(p18.Position, Vector3.new(-0, -1, -0) * (n1 + 0.5), v39)

		if v47 and v47.Normal.Y >= 0.5 then
			return "Walk"
		end

		return "Fly"
	end
}
