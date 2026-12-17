local Config=require(game.ReplicatedStorage.Config.MountConfig)
local Profiles=require(game.ReplicatedStorage.Config.PetAnimationConfig)
local Motion=require(game.ReplicatedStorage.Config.EnemyMotion)
local Models=require(game.ReplicatedStorage.Config.PetModelResolver)
local families={}
local G={}
local function sequence(value,factor)
 local keys={} for _,key in value.Keypoints do table.insert(keys,NumberSequenceKeypoint.new(key.Time,key.Value*factor,key.Envelope*factor)) end return NumberSequence.new(keys)
end
local function dimensions(value,factor)
 return UDim2.new(value.X.Scale*factor,value.X.Offset*factor,value.Y.Scale*factor,value.Y.Offset*factor)
end
function G.Scale(model,factor)
 -- Snapshot effects before ScaleTo, then assign from the originals. This avoids
 -- double scaling properties already handled by the engine's model scaling.
 local effects={}
 for _,v in model:GetDescendants() do
  if v:IsA('ParticleEmitter') then
   effects[v]={Size=v.Size,Speed=v.Speed,Acceleration=v.Acceleration}
  elseif v:IsA('Trail') then effects[v]={MinLength=v.MinLength,MaxLength=v.MaxLength,TextureLength=v.TextureLength,WidthScale=v.WidthScale}
  elseif v:IsA('Beam') then effects[v]={Width0=v.Width0,Width1=v.Width1,CurveSize0=v.CurveSize0,CurveSize1=v.CurveSize1,TextureLength=v.TextureLength}
  elseif v:IsA('BillboardGui') then effects[v]={Size=v.Size,StudsOffset=v.StudsOffset,StudsOffsetWorldSpace=v.StudsOffsetWorldSpace,MaxDistance=v.MaxDistance}
  end
 end
 model:ScaleTo(model:GetScale()*factor)
 for v,old in effects do
  if v:IsA('ParticleEmitter') then
   v.Size=sequence(old.Size,factor) v.Speed=NumberRange.new(old.Speed.Min*factor,old.Speed.Max*factor) v.Acceleration=old.Acceleration*factor
  elseif v:IsA('Trail') then
   -- Trail width is the scaled attachment separation times this dimensionless curve.
   v.WidthScale=old.WidthScale v.MinLength=old.MinLength*factor v.MaxLength=old.MaxLength*factor v.TextureLength=old.TextureLength*factor
  elseif v:IsA('Beam') then
   for name,value in old do v[name]=value*factor end
  else
   v.Size=dimensions(old.Size,factor) v.StudsOffset=old.StudsOffset*factor v.StudsOffsetWorldSpace=old.StudsOffsetWorldSpace*factor v.MaxDistance=old.MaxDistance*factor
   for _,gui in v:GetDescendants() do
    if gui:IsA('GuiObject') then
     gui.Size=UDim2.new(gui.Size.X.Scale,gui.Size.X.Offset*factor,gui.Size.Y.Scale,gui.Size.Y.Offset*factor)
     gui.Position=UDim2.new(gui.Position.X.Scale,gui.Position.X.Offset*factor,gui.Position.Y.Scale,gui.Position.Y.Offset*factor)
     if gui:IsA('TextLabel') or gui:IsA('TextButton') or gui:IsA('TextBox') then gui.TextSize*=factor end
    elseif gui:IsA('UIStroke') then gui.Thickness*=factor
    elseif gui:IsA('UITextSizeConstraint') then gui.MaxTextSize=math.max(1,math.round(gui.MaxTextSize*factor)) gui.MinTextSize=math.max(1,math.round(gui.MinTextSize*factor)) end
   end
  end
 end
end
function G.CharacterHeight(character)
 local function size(name) local p=character:FindFirstChild(name) return p and p.Size.Y or 0 end
 local height=if character:FindFirstChild('Torso') then size('Head')+size('Torso')+size('Left Leg') else size('Head')+size('UpperTorso')+size('LowerTorso')+size('LeftUpperLeg')+size('LeftLowerLeg')+size('LeftFoot')
 return if height>0 then height else 5
end
function G.Fit(model,character)
 local _,size=model:GetBoundingBox() local height=G.CharacterHeight(character)
 local factor=height*Config.MountScaleMultiplier/math.max(size.X,size.Y,size.Z)
 G.Scale(model,factor)
 model:SetAttribute('MountScaleMultiplier',Config.MountScaleMultiplier) model:SetAttribute('RiderBodyHeight',height)
 model:SetAttribute('MountVisualScale',factor)
 return model:GetBoundingBox()
end
function G.Point(model,body,size,species,authored)
 local point=Instance.new('Attachment') point.Name='MountPoint'
 if authored then
  point.CFrame=body.CFrame:ToObjectSpace(authored.WorldCFrame) point:SetAttribute('Authored',true)
 elseif Config.SeatOverrides and Config.SeatOverrides[species] then
  local seat=Config.SeatOverrides[species]
  point.Position=Vector3.new(seat.X*size.X,seat.Y*size.Y,seat.Z*size.Z)
  point:SetAttribute('Authored',false) point:SetAttribute('SeatSource','SpeciesOverride')
 else
  local profile=Profiles[species] local bodyName=profile and profile.Body local family
  if not bodyName then
   -- Gold/Diamond assets often omit animation metadata; infer their anatomy
   -- from the matching Normal template before any borrowed clips are installed.
   if not families[species] then
    local normal=Models.Template({Species=species,Mutation='Normal'})
    families[species]=Motion.Create(normal or model).Family
   end
   family=families[species]
   bodyName=if family=='Fish' then 'joint3' elseif family=='Biped' then 'Spine' elseif family=='Dinosaur' and model:FindFirstChild('Spine_1',true) then 'Spine_1' elseif (family=='Winged' or family=='Fantasy') and model:FindFirstChild('joint12',true) then 'joint12' else 'joint7'
  end
  local bone=model:FindFirstChild(bodyName,true)
  if bone and not bone:IsA('Bone') then bone=nil end
  local center=bone and bone:IsA('Bone') and bone.WorldPosition or body.Position
  if family=='Fish' then
   -- joint7 is the tail on these rigs, sometimes outside the mesh bounds.
   -- joint3 is the central body chain. Its authored Y can also be outside
   -- the rendered mesh (flat rays/sharks), so derive back height from bounds.
   local localCenter=body.CFrame:PointToObjectSpace(center)
   point.Position=Vector3.new(math.clamp(localCenter.X,-size.X*.25,size.X*.25),size.Y*.35,math.clamp(localCenter.Z,-size.Z*.25,size.Z*.25))
   point:SetAttribute('Authored',false) point:SetAttribute('SeatSource','FishBody') point.Parent=body return point
  end
  local params=RaycastParams.new() params.FilterType=Enum.RaycastFilterType.Include params.FilterDescendantsInstances={model}
  local hit=workspace:Raycast(Vector3.new(center.X,body.Position.Y+size.Y/2+1,center.Z),Vector3.new(0,-size.Y-2,0),params)
  -- A skinned mesh's collision hull can span ears/wings above the back.
  -- Cap the automatic surface near the torso bone instead of seating on that hull.
  local back=bone and center.Y+size.Y*.12 or body.Position.Y+size.Y/2
  local y=hit and math.min(hit.Position.Y,back) or back
  point.Position=body.CFrame:PointToObjectSpace(Vector3.new(center.X,y,center.Z))
  point:SetAttribute('Authored',false)
 end
 point.Parent=body return point
end
return G
