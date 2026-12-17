local S=require(game.ReplicatedStorage.Config.PetStatsConfig)
local Animations=require(game.ReplicatedStorage.Config.PetAnimationConfig)
local M={Mounts={}}
function M.Remove(player)
 local m=M.Mounts[player]
 if m then
  for _,track in pairs(m.Tracks) do track:Stop() end
  m.Model:Destroy() M.Mounts[player]=nil
 end
 local char=player.Character
 if char then
  local hum=char:FindFirstChildOfClass('Humanoid') if hum then hum.PlatformStand=false hum.AutoRotate=true hum.Sit=false end
  for _,p in char:GetDescendants() do
   if p:IsA('BasePart') and p:GetAttribute('MountSaved') then
    p.CanCollide=p:GetAttribute('MountCollide') p.Massless=p:GetAttribute('MountMassless') p:SetAttribute('MountSaved',nil)
   end
  end
  local a=char:FindFirstChild('MountAttachment',true) if a then a:Destroy() end
 end
 player:SetAttribute('Mounted',false)
end
function M.Equip(player,pet,power,position)
 local char=player.Character local root=char and char:FindFirstChild('HumanoidRootPart') local hum=char and char:FindFirstChildOfClass('Humanoid')
 if not root or not hum or hum.Health<=0 then return false,'Character is not ready.' end
 M.Remove(player)
 local template=game.ReplicatedStorage.Assets.PetModels:FindFirstChild(pet.Species) if not template then return false,'Pet asset is missing.' end
 local model=template:Clone() model.Name='Mount_'..player.UserId
 local animationProfile=Animations[pet.Species]
 if animationProfile then model:SetAttribute('AnimationProfile',pet.Species) end
 model:SetAttribute('OwnerUserId',player.UserId) model:SetAttribute('PetId',pet.Id)
 local cf,size=model:GetBoundingBox()
 local body=Instance.new('Part') body.Name='MountRoot' body.Size=Vector3.new(3,2,4) body.Transparency=1 body.Anchored=true body.CanCollide=false body.CFrame=cf body.RootPriority=127 body.Parent=model
 for _,p in model:GetDescendants() do
  if p:IsA('BasePart') and p~=body then
   p.Anchored=false p.CanCollide=false p.CanTouch=false p.Massless=true
   local weld=Instance.new('WeldConstraint',body) weld.Part0=body weld.Part1=p
  end
 end
 model.PrimaryPart=body
 local height=size.Y/2+0.65
 local pos=position or Vector3.new(root.Position.X,height,root.Position.Z)
 pos=Vector3.new(pos.X,height,pos.Z)
 model:PivotTo(CFrame.new(pos))
 local attachment=Instance.new('Attachment',body) attachment.Name='GuardianAttachment'
 local turn=Instance.new('AlignOrientation',body) turn.Name='GuardianTurner' turn.Attachment0=attachment turn.Mode=Enum.OrientationAlignmentMode.OneAttachment
 turn.MaxTorque=math.huge turn.MaxAngularVelocity=math.rad(240) turn.Responsiveness=25 turn.RigidityEnabled=false turn.CFrame=CFrame.identity
 local move=Instance.new('AlignPosition',body) move.Name='GuardianMover' move.Attachment0=attachment move.Mode=Enum.PositionAlignmentMode.OneAttachment
 move.MaxForce=math.huge move.MaxVelocity=85 move.Responsiveness=25 move.RigidityEnabled=false move.ApplyAtCenterOfMass=true move.Position=pos
 local saddle=Instance.new('Attachment',body) saddle.Name='Saddle' saddle.Position=Vector3.new(0,size.Y/2+1.3,0)
 local rider=Instance.new('Attachment',root) rider.Name='MountAttachment'
 root.CFrame=body.CFrame*saddle.CFrame
 local rigid=Instance.new('RigidConstraint',body) rigid.Name='RiderConstraint' rigid.Attachment0=saddle rigid.Attachment1=rider
 for _,p in char:GetDescendants() do if p:IsA('BasePart') then
  p:SetAttribute('MountSaved',true) p:SetAttribute('MountCollide',p.CanCollide) p:SetAttribute('MountMassless',p.Massless) p.CanCollide=false p.Massless=true
 end end
 hum.PlatformStand=true hum.AutoRotate=false hum.Sit=false
 model.Parent=workspace.Mounts body.Anchored=false body:SetNetworkOwner(nil)
 local stats=S.Get(pet,power)
 local m={Model=model,Root=body,Move=move,Turn=turn,Height=height,Target=pos,Direction=Vector3.zero,LastInput=0,Stats=stats,HP=stats.MaxHP,Tracks={},Pet=pet}
 model:SetAttribute('Radius',stats.Radius) model:SetAttribute('MaxHP',stats.MaxHP) model:SetAttribute('HP',m.HP) model:SetAttribute('Damage',stats.Damage)
 local animator=model:FindFirstChildWhichIsA('Animator',true)
 if animator then for _,a in model:GetDescendants() do if a:IsA('Animation') and (a.Name=='Idle' or a.Name=='Walk') then
  if animationProfile and (a.Name=='Idle' or not animationProfile.ExternalWalk) then continue end
  local ok,track=pcall(function() return animator:LoadAnimation(a) end)
  if ok then track.Looped=true m.Tracks[a.Name]=track else warn('Pet animation unavailable: '..a.AnimationId) end
 end end end
 if m.Tracks.Idle then m.Tracks.Idle:Play(0.2) end
 M.Mounts[player]=m player:SetAttribute('Mounted',true) return true,m
end
function M.Teleport(player,pos)
 local m=M.Mounts[player] if not m then return end
 pos=Vector3.new(pos.X,m.Height,pos.Z) m.Target=pos m.Move.Position=pos m.Root.AssemblyLinearVelocity=Vector3.zero m.Root.AssemblyAngularVelocity=Vector3.zero m.Model:PivotTo(CFrame.new(pos))
end
function M.Step(player,dt,bounds,frozen)
 local m=M.Mounts[player] if not m or not m.Root.Parent then return end
 local dir=if frozen or os.clock()-m.LastInput>0.4 then Vector3.zero else m.Direction
 local nextPos=m.Target+dir*m.Stats.Speed*dt
 nextPos=Vector3.new(math.clamp(nextPos.X,bounds.MinX,bounds.MaxX),m.Height,math.clamp(nextPos.Z,bounds.MinZ,bounds.MaxZ))
 if bounds.ExitDoor and math.abs(nextPos.X-bounds.ExitDoor.X)>bounds.ExitDoor.HalfWidth then
  nextPos=Vector3.new(nextPos.X,m.Height,math.min(nextPos.Z,bounds.ExitDoor.StopZ))
 end
 if bounds.Circle then
  local c=bounds.Circle local delta=Vector2.new(nextPos.X-c.X,nextPos.Z-c.Z)
  if delta.Magnitude>c.Radius and math.abs(delta.X)>c.DoorHalfWidth then
   if math.abs(delta.Y)>c.Radius then
    nextPos=Vector3.new(c.X+math.clamp(delta.X,-c.DoorHalfWidth,c.DoorHalfWidth),m.Height,nextPos.Z)
   else
    delta=delta.Unit*c.Radius nextPos=Vector3.new(c.X+delta.X,m.Height,c.Z+delta.Y)
   end
  end
 end
 -- Bound the physics goal to avoid accumulating a runaway target after a collision.
 local delta=nextPos-m.Root.Position if delta.Magnitude>6 then nextPos=m.Root.Position+delta.Unit*6 end
 m.Target=Vector3.new(nextPos.X,m.Height,nextPos.Z) m.Move.Position=m.Target
 if dir.Magnitude>0.1 then m.Turn.CFrame=CFrame.lookAt(Vector3.zero,dir) end
 local walking=dir.Magnitude>0.1
 if walking~=m.Walking then
  m.Walking=walking
  m.Model:SetAttribute('Walking',walking)
  local on=m.Tracks[if walking then 'Walk' else 'Idle'] local off=m.Tracks[if walking then 'Idle' else 'Walk']
  if off then off:Stop(0.2) end if on then on:Play(0.2) end
 end
end
return M
