local Run=game:GetService('RunService')
local Profiles=require(game.ReplicatedStorage.Config.PetAnimationConfig)
local Motion=require(game.ReplicatedStorage.Config.EnemyMotion)
local A={}
-- Offsets are authored around the animal's axes, then converted into each
-- bone's rest orientation. Different imported bone axes cannot flip a knee.
function A.Sample(p,time,walking)
 local offsets={}
 local breath=math.sin(time*math.pi/2)
 local phase=time*(p.Cadence or 2)*math.pi*2
 local idle=1-walking
 local function rotate(name,x,y,z)
  if name then offsets[name]=CFrame.Angles(math.rad(x or 0),math.rad(y or 0),math.rad(z or 0)) end
 end
 local gait=if p.ExternalWalk then 0 else walking
 rotate(p.Body,.7*breath*idle+math.sin(phase*2)*1.2*gait,0,math.sin(phase)*.6*gait)
 rotate(p.Head,1.6*breath*idle-math.sin(phase*2)*1.4*gait,2*math.sin(time*.7)*idle,0)
 if p.ExternalWalk then return offsets end
 if p.Root then
  local bob=if p.Hop then math.max(0,math.sin(phase))*.11 else (1-math.cos(phase*2))*.018
  offsets[p.Root]=CFrame.new(0,bob*walking,0)
 end
 for _,leg in p.Legs do
  local swing=math.sin(phase+leg[3])
  rotate(leg[1],swing*p.Stride*walking,0,0)
  rotate(leg[2],math.max(0,-swing)*p.Knee*walking,0,0)
 end
 for i,name in p.Tail or {} do
  rotate(name,0,math.sin(time*1.2-i*.45)*2.5*idle+math.sin(phase-i*.5)*(p.TailSwing or 4)*walking,0)
 end
 for i,name in p.Wings or {} do
  local side=if i==1 then -1 else 1
  rotate(name,0,0,side*(math.sin(time*1.3)*(p.WingSwing or 3)*idle+math.sin(phase)*2*walking))
 end
 for i,name in p.Arms or {} do rotate(name,math.sin(phase+(i-1)*math.pi)*8*walking,0,0) end
 rotate(p.Jaw,math.max(0,breath)*1.5*idle,0,0)
 return offsets
end
function A.Init()
 local rigs={}
 local mounts=workspace:WaitForChild('Mounts')
 local function watch(model)
  task.spawn(function()
   -- Replication can deliver the Model before its attributes and bones.
   local deadline=os.clock()+3
   while model.Parent==mounts and not model:GetAttribute('MountSize') and os.clock()<deadline do
    task.wait()
   end
   if model.Parent~=mounts then return end
   local bones={} local dirty=true
   local function addBone(bone)
    if bone:IsA('Bone') then bones[bone.Name]={Bone=bone,Axes=model:GetPivot():ToObjectSpace(bone.WorldCFrame).Rotation} end
    if bone:IsA('Bone') or bone:IsA('Animation') then dirty=true end
   end
   model.DescendantAdded:Connect(addBone)
   model.DescendantRemoving:Connect(function(bone) if bone:IsA('Bone') or bone:IsA('Animation') then dirty=true end end)
   for _,bone in model:GetDescendants() do addBone(bone) end
   -- A Model can replicate before its skeleton and borrowed mutation clips.
   -- Rebuild the generic rig after those descendants arrive, just as the
   -- authored-profile bone table already does. Readiness must reflect both.
   rigs[model]={Bones=bones,Refresh=function()
    if not dirty then return end dirty=false
    for name,entry in bones do if not entry.Bone:IsDescendantOf(model) then bones[name]=nil end end
    return Motion.Create(model)
   end,Applied={},Weight=0,Phase=(model:GetAttribute('OwnerUserId') or 0)%37/37}
  end)
 end
 for _,model in mounts:GetChildren() do watch(model) end
 mounts.ChildAdded:Connect(watch)
 mounts.ChildRemoved:Connect(function(model) rigs[model]=nil end)
 Run.PreAnimation:Connect(function()
  for _,rig in rigs do
   for bone,previous in rig.Applied do if bone.Parent then bone.Transform=previous end end
   table.clear(rig.Applied)
  end
 end)
 Run.PreSimulation:Connect(function(dt)
  local time=workspace:GetServerTimeNow()
  for model,rig in rigs do
   rig.Generic=rig.Refresh() or rig.Generic
   rig.Profile=Profiles[model:GetAttribute('AnimationProfile')]
   local target=model:GetAttribute('Walking') and 1 or 0
   rig.Weight+=(target-rig.Weight)*math.min(1,dt*12)
   local custom=rig.Profile and not rig.Profile.ExternalWalk local native=false
   if not custom then
    local animator=model:FindFirstChildWhichIsA('Animator',true)
    if animator then for _,track in animator:GetPlayingAnimationTracks() do if track.IsPlaying and track.Length>0 then native=true break end end end
   end
   model:SetAttribute('ClientAnimationReady',next(rig.Bones)~=nil and rig.Generic~=nil and #rig.Generic.Order>0)
   model:SetAttribute('ClientAnimationState',target==1 and '@Walk' or '@Idle')
   model:SetAttribute('ClientAnimationMode',native and 'Imported' or 'Procedural')
   if native then continue end
   local sample=if custom then A.Sample(rig.Profile,time+rig.Phase,rig.Weight) else Motion.Sample(rig.Generic,time+rig.Phase,rig.Weight)
   for name,offset in sample do
    local entry=rig.Bones[name]
    if entry then
     local bone,axes=entry.Bone,entry.Axes
     local previous=bone.Transform
     rig.Applied[bone]=previous
     local scale=model:GetAttribute('MountVisualScale') or 1
     offset=CFrame.new(offset.Position*scale)*offset.Rotation
     bone.Transform=previous*axes:Inverse()*offset*axes
    end
   end
  end
 end)
end
return A
