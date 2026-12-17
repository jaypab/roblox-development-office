local v1 = game:GetService("RunService")

local t1 = {
	RemoveIntoSurface = function(p1, p2)
		local v5 = p2
		local v6

		if math.abs(v5.Y) < 0.7 then
			local vector3 = Vector3.new(v5.X, 0, v5.Z)

			if vector3.Magnitude < 0.001 then
				return p1
			end

			v5 = vector3.Unit
			v6 = p1:Dot(v5)

			return v6 < 0 and p1 - v5 * v6 or p1
		end

		v6 = p1:Dot(v5)

		return v6 < 0 and p1 - v5 * v6 or p1
	end
}

function t1.Attach(p3, p4, p5, p6, p7)
	local v13 = RaycastParams.new()

	v13.FilterType = Enum.RaycastFilterType.Exclude
	v13.FilterDescendantsInstances = { p3, p4 }
	v13.RespectCanCollide = true
	v13.IgnoreWater = true

	local u14 = p5.Position
	local u15 = p5.AssemblyLinearVelocity
	local u16 = true

	local function FlightActive()
		return p7 and p7.Parent and p7.Enabled
	end
	local function Active()
		return u16 and p5.Parent and p3.Parent and p6.Health > 0
	end
	local function Sweep(p8, p9)
		local v24 = p9.Magnitude

		if v24 < 0.001 then
			return nil
		end

		v13.CollisionGroup = p5.CollisionGroup

		local v25 = math.max(p5.Size.X, p5.Size.Z)
		local v26 = math.max(v25 - 0.1, 0.5)
		local v27 = math.max(p5.Size.Y - 0.1, 0.5)
		local v28 = math.max(v25 - 0.1, 0.5)
		local vector3 = Vector3.new(v26, v27, v28)

		v26 = p9 / v24
		v27 = 0

		while v24 > v27 do
			local v30 = math.min(v24 - v27, 512)
			local cFrame = CFrame.new(p8 + v26 * v27)
			local v32 = workspace:Blockcast(cFrame, vector3, v26 * v30, v13)

			if v32 then
				if v32.Normal.Y > 0.55 then
					return nil
				end

				return v32, v27 + v32.Distance
			end

			v27 += v30
		end

		return nil
	end

	local connection = v1.PreSimulation:Connect(function(p10)
		if not u16 or not p5.Parent or not p3.Parent or not (p6.Health > 0) then
			return
		end

		u14 = p5.Position
		u15 = p5.AssemblyLinearVelocity

		local v34 = p7 and p7.Parent and p7.Enabled and p7.VectorVelocity or u15
		local v35 = math.min(p10, 0.1)
		local n1 = v34 * v35
		local v37, v38 = Sweep(u14, n1)

		if v37 then
			local v39 = math.max(0, v38 - 0.15)
			local v40 = math.max(n1.Magnitude, 0.001)
			local v41 = math.min(1, v39 / v40)
			local v42 = t1.RemoveIntoSurface(v34, v37.Normal)

			p5.AssemblyLinearVelocity = t1.RemoveIntoSurface(u15, v37.Normal)

			if p7 and p7.Parent and p7.Enabled then
				p7.VectorVelocity = v42 + (v34 - v42) * v41
			end
		end
	end)

	local connection2 = v1.PostSimulation:Connect(function(p11)
		if not u16 or not p5.Parent or not p3.Parent or not (p6.Health > 0) then
			return
		end

		local n1 = p5.Position - u14
		local v45 = u15.Magnitude
		local v46 = math.max(p11, 0.016)
		local v47 = nil
		local v48 = nil

		if math.max(128, v45 * v46 * 4 + 32) >= n1.Magnitude then
			local v49, v50 = Sweep(u14, n1)

			v47 = v49
			v48 = v50
		end

		local v51 = p5.AssemblyLinearVelocity

		if v47 then
			local v52 = u14
			local v53 = n1.Unit
			local v54 = math.max(0, v48 - 0.15)

			p5.CFrame = CFrame.new(v52 + v53 * v54) * p5.CFrame.Rotation

			local v55 = t1.RemoveIntoSurface(v51, v47.Normal)

			v52 = math.max(u15.Y, 0)

			if p6:GetState() == Enum.HumanoidStateType.Jumping then
				local v56 = p6.UseJumpPower and p6.JumpPower or math.sqrt(2 * workspace.Gravity * p6.JumpHeight)

				v52 = math.max(v52, v56)
			end

			if p7 and p7.Parent and p7.Enabled then
				v52 = math.max(v52, p7.VectorVelocity.Y)
				p7.VectorVelocity = t1.RemoveIntoSurface(p7.VectorVelocity, v47.Normal)
			end

			v53 = v55.X
			v54 = math.min(v55.Y, v52)
			v51 = Vector3.new(v53, v54, v55.Z)
			p5.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end

		local v57 = p6.UseJumpPower and p6.JumpPower or math.sqrt(2 * workspace.Gravity * p6.JumpHeight)

		v45 = p7 and p7.Parent and p7.Enabled and math.max(30, p7.VectorVelocity.Y) + 10 or v57 + 10

		if v45 < v51.Y then
			v51 = Vector3.new(v51.X, v45, v51.Z)
		end

		if v51 ~= p5.AssemblyLinearVelocity then
			p5.AssemblyLinearVelocity = v51
		end

		u14 = p5.Position
	end)

	return {
		Disconnect = function()
			u16 = false
			connection:Disconnect()
			connection2:Disconnect()
		end
	}
end

return t1
