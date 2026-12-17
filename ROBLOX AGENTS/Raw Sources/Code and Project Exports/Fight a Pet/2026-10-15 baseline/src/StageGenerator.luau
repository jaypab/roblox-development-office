local C=require(game.ReplicatedStorage.Config.StageConfig)
local Art=require(game.ServerScriptService.EnvironmentArt)
local G={TemplateVersion=2}
local function surface(parent,name,size,pos,role)
 local p=Art.Part(parent,name,size,pos,Color3.fromRGB(160,165,145),Enum.Material.Slate) p:SetAttribute('SurfaceRole',role) return p
end
local function template(shape)
 local m=Instance.new('Model') m.Name=shape m:SetAttribute('TemplateVersion',G.TemplateVersion)
 local origin=Art.Part(m,'Origin',Vector3.new(.1,.1,.1),Vector3.zero,Color3.new()) origin.Transparency=1 origin.CanCollide=false origin.CanQuery=false m.PrimaryPart=origin
 if shape=='Rectangular' then
  surface(m,'Floor',Vector3.new(C.RoomWidth,2,C.RoomLength),Vector3.new(0,-1,C.RoomLength/2),'Floor')
  for _,side in {-1,1} do
   surface(m,'Wall',Vector3.new(3,12,C.RoomLength),Vector3.new(side*(C.RoomWidth/2+1.5),6,C.RoomLength/2),'Wall')
   for i=0,3 do Art.Pillar(m,Vector3.new(side*45,0,12+i*44),12,Color3.fromRGB(184,184,150),false) end
  end
  for _,z in {0,C.RoomLength} do for _,side in {-1,1} do
   surface(m,'DoorShoulder',Vector3.new(31,16,4),Vector3.new(side*32.5,8,z),'Wall')
  end end
 else
  local floor=surface(m,'Floor',Vector3.new(2,C.BossRadius*2,C.BossRadius*2),Vector3.new(0,-1,C.RoomLength/2),'Floor')
  floor.Shape=Enum.PartType.Cylinder floor.CFrame=CFrame.new(floor.Position)*CFrame.Angles(0,0,math.pi/2)
  for _,z in {8,C.RoomLength-8} do surface(m,'ConnectorFloor',Vector3.new(34,2,18),Vector3.new(0,-1,z),'Floor') end
  for i=0,31 do
   local angle=i*math.pi/16
   local x,z=math.sin(angle)*65,C.RoomLength/2+math.cos(angle)*65
   if math.abs(x)>21 then
    local wall=surface(m,'ColosseumWall',Vector3.new(13,11,4),Vector3.new(x,5.5,z),'Wall')
    wall.CFrame=CFrame.new(wall.Position)*CFrame.Angles(0,angle,0)
    if i%2==0 then Art.Pillar(m,Vector3.new(x,0,z),17,Color3.fromRGB(181,180,147),false) end
   end
  end
 end
 Art.Arch(m,0,34,20,Color3.fromRGB(191,183,148))
 Art.Arch(m,C.RoomLength,34,20,Color3.fromRGB(191,183,148))
 local width=shape=='Circular' and 34 or C.RoomWidth
 local gate=Art.Part(m,'ForwardBarrier',Vector3.new(width,18,1.5),Vector3.new(0,9,C.RoomLength),Color3.fromRGB(106,230,222),Enum.Material.ForceField) gate.Transparency=.35
 Art.Sign(m,'StageSign','STAGE',CFrame.new(0,24,2),32,Color3.fromRGB(40,61,58))
 pcall(function() m.ModelStreamingMode=Enum.ModelStreamingMode.Atomic end)
 return m
end
function G.EnsureTemplates()
 local storage=game:GetService('ServerStorage')
 local folder=storage:FindFirstChild('StageTemplates')
 if not folder then folder=Instance.new('Folder',storage) folder.Name='StageTemplates' end
 for _,shape in {'Rectangular','Circular'} do
  local old=folder:FindFirstChild(shape)
  if not old or old:GetAttribute('TemplateVersion')~=G.TemplateVersion then
   if old then old:Destroy() end
   local m=template(shape) m.Parent=folder task.wait()
  end
 end
 return folder
end
local function decorate(room,cfg)
 for _,p in room:GetDescendants() do if p:IsA('BasePart') then
  local role=p:GetAttribute('SurfaceRole')
  if role=='Floor' then p.Material=cfg.Theme=='Ruin' and Enum.Material.Slate or cfg.Palette.Material p.Color=cfg.Theme=='Ruin' and Color3.fromRGB(115,132,106) or cfg.Palette.Floor
  elseif role=='Wall' then p.Material=cfg.Biome=='Desert' and Enum.Material.Sandstone or Enum.Material.Slate p.Color=cfg.Palette.Wall end
 end end
 local props=Instance.new('Folder',room) props.Name='BiomeProps'
 if cfg.Theme=='Forest' or cfg.Theme=='Desert' then
  for i=1,5 do for _,side in {-1,1} do
   local pos=Vector3.new(side*39,0,15+i*24)
   if cfg.Theme=='Forest' then Art.Tree(props,pos,.8+(i%3)*.1,false) else Art.Cactus(props,pos,.8+(i%2)*.3) end
  end end
 elseif cfg.Theme=='Ruin' then
  for i=0,7 do
   local angle=i*math.pi/4+.2
   local pos=Vector3.new(math.sin(angle)*48,0,80+math.cos(angle)*48)
   Art.Pillar(props,pos,8+(i%3)*3,Color3.fromRGB(114,132,109),true)
   local rubble=Art.Part(props,'CrumblingStone',Vector3.new(5,3,7),pos+Vector3.new(5,1.5,2),Color3.fromRGB(128,137,113),Enum.Material.Slate) rubble.CFrame*=CFrame.Angles(.2,.6,.3)
  end
 else
  for i=0,7 do local angle=i*math.pi/4+.25 Art.Tree(props,Vector3.new(math.sin(angle)*51,0,80+math.cos(angle)*51),.9,true) end
  for _,side in {-1,1} do for _,z in {56,104} do Art.Pond(props,Vector3.new(side*40,.1,z),Vector3.new(18,.2,20)) end end
 end
 if cfg.Theme=='Desert' then
  local haze=Instance.new('ParticleEmitter',room.Floor) haze.Name='HeatHaze' haze.Texture='rbxasset://textures/particles/smoke_main.dds'
  haze.Rate=4 haze.Lifetime=NumberRange.new(3,5) haze.Speed=NumberRange.new(.3,1) haze.SpreadAngle=Vector2.new(30,30)
  haze.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,6),NumberSequenceKeypoint.new(1,14)}) haze.Transparency=NumberSequence.new(.94) haze.LightEmission=.5
 end
 for _,t in room.StageSign:GetDescendants() do if t:IsA('TextLabel') then t.Text=string.format('%02d  /  %s',cfg.Index,string.upper(cfg.Name)) end end
end
function G.Spawn(parent,stage,laneX)
 local cfg=C.GetStage(stage)
 local room=G.EnsureTemplates()[cfg.Shape]:Clone() room.Name='Stage'..stage
 decorate(room,cfg)
 room:SetAttribute('Stage',stage) room:SetAttribute('Biome',cfg.Biome) room:SetAttribute('Theme',cfg.Theme) room:SetAttribute('Shape',cfg.Shape)
 room:SetAttribute('StartZ',C.StageStart(stage)) room:SetAttribute('EndZ',C.StageStart(stage+1))
 room:PivotTo(CFrame.new(laneX,0,C.StageStart(stage))) room.Parent=parent
 return room
end
function G.Update(run)
 run.Rooms=run.Rooms or {}
 for index,room in run.Rooms do if index<run.Stage-1 or index>run.Stage+1 then room:Destroy() run.Rooms[index]=nil end end
 for index=math.max(1,run.Stage-1),run.Stage+1 do
  if run.Ending or not run.World.Parent then return nil end
  if not run.Rooms[index] then run.Rooms[index]=G.Spawn(run.World,index,run.LaneX) task.wait() end
 end
 return run.Rooms[run.Stage]
end
function G.Bounds(run)
 local z=C.StageStart(run.Stage) local cfg=C.GetStage(run.Stage)
 local half=cfg.Boss and C.BossRadius-3 or C.RoomWidth/2-4
 local bounds={MinX=run.LaneX-half,MaxX=run.LaneX+half,MinZ=z+2,MaxZ=z+C.RoomLength+(run.State=='Cleared' and 6 or -5),ExitDoor={X=run.LaneX,HalfWidth=13,StopZ=z+C.RoomLength-6}}
 if cfg.Boss then bounds.Circle={X=run.LaneX,Z=z+C.RoomLength/2,Radius=C.BossRadius-3,DoorHalfWidth=13} end
 return bounds
end
function G.Shatter(room)
 local gate=room.ForwardBarrier if gate:GetAttribute('Shattered') then return end
 gate:SetAttribute('Shattered',true) gate.CanCollide=false gate.Transparency=1
 local emitter=Instance.new('ParticleEmitter',gate) emitter.Name='BarrierShards' emitter.Texture='rbxasset://textures/particles/sparkles_main.dds'
 emitter.Color=ColorSequence.new(Color3.fromRGB(132,255,239)) emitter.Rate=0 emitter.Lifetime=NumberRange.new(.4,.9) emitter.Speed=NumberRange.new(12,26) emitter.SpreadAngle=Vector2.new(180,180)
 emitter.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}) emitter.LightEmission=1 emitter:Emit(35)
 local sound=Instance.new('Sound',gate) sound.Name='BarrierShatterSound' sound.SoundId='rbxasset://sounds/impact_explosion_03.mp3' sound.Volume=.12 sound.PlaybackSpeed=1.8 sound.RollOffMaxDistance=90 sound:Play()
 game:GetService('Debris'):AddItem(emitter,2) game:GetService('Debris'):AddItem(sound,4)
end
return G
