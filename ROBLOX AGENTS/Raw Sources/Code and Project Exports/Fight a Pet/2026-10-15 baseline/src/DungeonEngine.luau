local C=require(game.ReplicatedStorage.Config.StageConfig)
local V=require(script.Parent.CombatValidator)
local M=require(script.Parent.MountManager)
local R=require(script.Parent.RunSessionManager)
local G=require(script.Parent.StageGenerator)
local Catalog=require(script.Parent.AnimalCatalog)
local Animation=require(script.Parent.EnemyAnimation)
local Navigation=require(script.Parent.EnemyNavigation)
local D={Notify=function()end,Finish=function()end,Sync=function()end}
local function ball(parent,name,pos,size,color)
 local p=Instance.new('Part') p.Name=name p.Shape=Enum.PartType.Ball p.Size=size p.Position=pos p.Anchored=true p.CanCollide=false p.Material=Enum.Material.SmoothPlastic p.Color=color p.Parent=parent return p
end
function D.Enter(player,s)
 local world=Instance.new('Folder') world.Name='Run_'..player.UserId world.Parent=workspace.DungeonRuns s.World=world
 local rear=Instance.new('Part') rear.Name='RearBarrier' rear.Anchored=true rear.Size=Vector3.new(96,18,2) rear.Material=Enum.Material.ForceField rear.Color=Color3.fromRGB(255,137,111) rear.Transparency=.3 rear.Parent=world s.Rear=rear
 D.SpawnStage(player,s)
end
function D.SpawnStage(player,s)
 local z=C.StageStart(s.Stage) local cfg=C.GetStage(s.Stage)
 s.State='Loading'
 if s.Enemies then for _,e in s.Enemies do Animation.Stop(e.Animation) end end
 if s.EnemyFolder then s.EnemyFolder:Destroy() s.EnemyFolder=nil end
 if s.Loot then s.Loot:Destroy() s.Loot=nil end
 local room=G.Update(s)
 if not room or R.Sessions[player]~=s then return end
 s.RoomCleared=false s.Enemies={} s.MobCount=cfg.Count s.AttackClock=0 s.BossClock=0 s.Telegraphs={}
 s.Rear.Position=Vector3.new(s.LaneX,9,z) s.Rear.Size=Vector3.new(cfg.Boss and 34 or C.RoomWidth,18,2)
 if not s.Placed then M.Teleport(player,Vector3.new(s.LaneX,0,z+10)) s.Placed=true end
 local folder=Instance.new('Folder',room) folder.Name='Enemies' s.EnemyFolder=folder
 local rng=Random.new()
 for n=1,cfg.Count do
  local isBoss=cfg.Boss and n==5
  local entry=Catalog.Pick(s.Stage,isBoss,rng)
  local model=entry.Template:Clone() model.Name=entry.Name
  -- Strip imported scripts before parenting a template into the live world.
  for _,p in model:GetDescendants() do
   if p:IsA('LuaSourceContainer') then p:Destroy()
   elseif p:IsA('BasePart') then p.Anchored=true p.CanCollide=false p.CanQuery=false p.CanTouch=false end
  end
  local _,rawSize=model:GetBoundingBox()
  local fit=math.min(1,(isBoss and 18 or 10)/math.max(rawSize.X,rawSize.Y,rawSize.Z))
  model:ScaleTo(model:GetScale()*fit*(isBoss and 2 or 1))
  local box,size=model:GetBoundingBox() local h=size.Y/2+.2
  local xs=cfg.Boss and {-32,-17,17,32,0} or {-28,-14,0,14,28}
  local pos=Vector3.new(s.LaneX+xs[n],h,z+(isBoss and 112 or (cfg.Boss and 90 or 100)))
  -- Imported pivots vary; align the bounding-box bottom with the room floor.
  local offset=model:GetPivot():ToObjectSpace(box)
  model:PivotTo(CFrame.new(pos)*offset:Inverse())
  local hit=ball(model,'EnemyHitbox',pos,Vector3.new(4,5,4),Color3.new(1,1,1)) hit.Transparency=1 hit.CanQuery=true
  local gui=Instance.new('BillboardGui',hit) gui.Name=isBoss and 'BossTag' or 'EnemyTag' gui.Size=UDim2.fromOffset(isBoss and 220 or 160,isBoss and 54 or 40) gui.StudsOffset=Vector3.new(0,h+1,0) gui.AlwaysOnTop=true
  local t=Instance.new('TextLabel',gui) t.Size=UDim2.fromScale(1,1) t.BackgroundColor3=Color3.fromRGB(37,40,55) t.BackgroundTransparency=0.15 t.TextColor3=Color3.fromRGB(255,225,143) t.Font=Enum.Font.FredokaOne t.TextScaled=true
  Instance.new('UICorner',t).CornerRadius=UDim.new(0,9)
  local stats=C.EnemyStats(s.Stage,entry.Tier,isBoss)
  model:SetAttribute('Species',entry.Name) model:SetAttribute('Variant','Normal') model:SetAttribute('EnemyTier',entry.Tier) model:SetAttribute('IsBoss',isBoss)
  model:SetAttribute('SourcePath',entry.Template:GetFullName()) model:SetAttribute('Stage',s.Stage) model:SetAttribute('BossScale',isBoss and 2 or 1)
  model:SetAttribute('HP',stats.HP) model:SetAttribute('MaxHP',stats.HP) model:SetAttribute('Damage',stats.Damage) model:SetAttribute('EnemySlot',n)
  local prefix=isBoss and 'BOSS • ' or ''
  local e={Model=model,Hit=hit,HP=stats.HP,MaxHP=stats.HP,Damage=stats.Damage,Speed=stats.Speed,IsBoss=isBoss,Tier=entry.Tier,LastHit=0,Height=h,Label=t,Position=pos,PivotOffset=offset:Inverse(),WakeAt=os.clock()+.8,Prefix=prefix}
  t.Text=prefix..model.Name..'  '..e.HP model.Parent=folder
  e.Animation=Animation.Start(model) table.insert(s.Enemies,e)
 end
 s.State='Fighting'
 D.Sync(player)
end
function D.Loot(player,s)
 local z=C.StageStart(s.Stage) local cfg=C.GetStage(s.Stage)
 local f=Instance.new('Folder',s.World) f.Name='Loot' s.Loot=f
 for i=1,2 do
  local egg=ball(f,'Unhatched Egg',Vector3.new(s.LaneX+(i==1 and -7 or 7),2.5,z+125),Vector3.new(3,4,3),Color3.fromRGB(255,226,143))
  local id=game.HttpService:GenerateGUID(false) egg:SetAttribute('LootId',id)
  local q=Instance.new('ProximityPrompt',egg) q.ActionText='Collect egg' q.ObjectText='Unhatched • extract to keep' q.MaxActivationDistance=12 q.RequiresLineOfSight=false
  q.Triggered:Connect(function(p) if p==player then D.Collect(player,id) end end)
 end
 local shard=ball(f,'Mutation Shards',Vector3.new(s.LaneX,2.5,z+122),Vector3.new(3,3,3),Color3.fromRGB(125,238,249)) shard.Material=Enum.Material.Neon
 local q=Instance.new('ProximityPrompt',shard) q.ActionText='Collect '..cfg.Shards..' shards' q.ObjectText='Kept even if you fall' q.MaxActivationDistance=12 q.RequiresLineOfSight=false
 q.Triggered:Connect(function(p)
  local m=M.Mounts[player]
  if p==player and shard.Parent and s.State=='Cleared' and m and V.Within(m.Root.Position,shard.Position,15) then
   shard:Destroy() R.AddShards(player,cfg.Shards) D.Sync(player)
  end
 end)
end
function D.Collect(player,id)
 local s=R.Sessions[player] local m=M.Mounts[player]
 if not s or not s.Loot or not m or type(id)~='string' then return end
 for _,egg in s.Loot:GetChildren() do
  if egg:GetAttribute('LootId')==id and V.Within(m.Root.Position,egg.Position,15) then
   local ok,msg=R.CollectEgg(player,{Id=id,Stage=s.Stage})
   if ok then egg:Destroy() D.Sync(player) else D.Notify(player,msg) end
   return
  end
 end
end
function D.Clear(player,s)
 if s.RoomCleared or (s.State~='Fighting' and s.State~='Extracting') then return end
 s.RoomCleared=true
 if s.State~='Extracting' then s.State='Cleared' end
 G.Shatter(s.Rooms[s.Stage])
 local m=M.Mounts[player] m.HP=math.min(m.Stats.MaxHP,m.HP+math.ceil(m.Stats.MaxHP*C.HealFraction)) m.Model:SetAttribute('HP',m.HP)
 for _,t in s.Telegraphs do t.Part:Destroy() end table.clear(s.Telegraphs)
 D.Loot(player,s)
 D.Notify(player,if C.GetStage(s.Stage).Boss then 'GUARDIAN DEFEATED! Collect loot, extract or keep exploring.' else 'STAGE CLEAR! +12.5% HP • collect loot or push onward')
 D.Sync(player)
end
function D.Damage(player,amount)
 local s=R.Sessions[player] local m=M.Mounts[player]
 if not s or not m or s.Ending or s.State=='Dead' then return end
 m.HP=math.max(0,m.HP-amount) m.Model:SetAttribute('HP',m.HP)
 game.ReplicatedStorage.Remotes.PetDamaged:FireClient(player,m.HP,m.Stats.MaxHP)
 if m.HP<=0 then s.State='Dead' D.Finish(player,'Died') else D.Sync(player) end
end
function D.Extract(player)
 local s=R.Sessions[player] local m=M.Mounts[player]
 if not s or not m or s.Ending or (s.State~='Fighting' and s.State~='Cleared') then return end
 local prior=s.State s.State='Extracting' s.ExtractToken+=1 local token=s.ExtractToken
 s.ExtractAt=workspace:GetServerTimeNow()+C.ExtractSeconds D.Sync(player)
 task.delay(C.ExtractSeconds,function()
  if R.Sessions[player]~=s or s.ExtractToken~=token or s.State~='Extracting' or m.HP<=0 then return end
  local ok,msg=D.Finish(player,'Extracted')
  if not ok and R.Sessions[player]==s then s.State=if s.RoomCleared then 'Cleared' else prior D.Notify(player,msg or 'Extraction failed. Try again.') D.Sync(player) end
 end)
end
function D.Next(player)
 local s=R.Sessions[player] local m=M.Mounts[player]
 if not s or s.State~='Cleared' or not m then return end
 local exitZ=C.StageStart(s.Stage+1)
 if m.Root.Position.Z<exitZ-2 or math.abs(m.Root.Position.X-s.LaneX)>13 then D.Notify(player,'Ride through the open archway to continue.') return end
 s.Stage+=1 D.SpawnStage(player,s)
end
function D.Step(player,dt)
 local s=R.Sessions[player] local m=M.Mounts[player]
 if s and m and not s.Ending and s.State=='Cleared' then
  local exitZ=C.StageStart(s.Stage+1)
  if m.Root.Position.Z>=exitZ then D.Next(player) end
  return
 end
 if not s or not m or s.Ending or s.RoomCleared or (s.State~='Fighting' and s.State~='Extracting') then return end
 local cfg=C.GetStage(s.Stage)
 local alive={} local now=os.clock()
 for _,e in s.Enemies do
  if e.HP>0 then
   table.insert(alive,e.Hit)
   local delta=m.Root.Position-e.Position local flat=Vector3.new(delta.X,0,delta.Z)
   local direction=if now>=e.WakeAt then Navigation.Direction(e,m.Root.Position,s.Rooms[s.Stage],dt) else Vector3.zero
   local walking=direction.Magnitude>.1
   Animation.SetWalking(e.Animation,walking)
   if walking then
    e.Position+=direction*math.min(math.max(0,flat.Magnitude-5),e.Speed*dt)
    e.Model:PivotTo(CFrame.lookAt(e.Position,e.Position+direction)*e.PivotOffset) e.Hit.Position=e.Position
   end
   if flat.Magnitude<7 and now-e.LastHit>1.1 then e.LastHit=now D.Damage(player,e.Damage) end
   if R.Sessions[player]~=s or s.State=='Dead' then return end
  end
 end
 s.AttackClock+=dt
 if s.AttackClock>=C.AttackInterval then
  s.AttackClock%=C.AttackInterval
  local params=OverlapParams.new() params.FilterType=Enum.RaycastFilterType.Include params.FilterDescendantsInstances=alive
  local hits=workspace:GetPartBoundsInRadius(m.Root.Position,m.Stats.Radius,params) local hitSet={}
  for _,p in hits do hitSet[p]=true end
  for _,e in s.Enemies do
   if e.HP>0 and hitSet[e.Hit] and V.Within(e.Hit.Position,m.Root.Position,m.Stats.Radius) then
    e.HP=math.max(0,e.HP-m.Stats.Damage) e.Model:SetAttribute('HP',e.HP) e.Label.Text=e.Prefix..e.Model.Name..'  '..e.HP
    if e.HP==0 then Animation.Stop(e.Animation) e.Model:Destroy() s.MobCount-=1 end
   end
  end
  game.ReplicatedStorage.Remotes.CombatPulse:FireClient(player,m.Root.Position,m.Stats.Radius)
  if s.MobCount==0 then D.Clear(player,s) return end
  D.Sync(player)
 end
 local boss for _,e in s.Enemies do if e.IsBoss and e.HP>0 then boss=e break end end
 if boss then
  s.BossClock+=dt
  if s.BossClock>=3.2 then
   s.BossClock=0
   local pos=Vector3.new(m.Root.Position.X,0.18,m.Root.Position.Z)
   local p=Instance.new('Part') p.Name='BossTelegraph' p.Shape=Enum.PartType.Cylinder p.Size=Vector3.new(0.2,20,20) p.CFrame=CFrame.new(pos)*CFrame.Angles(0,0,math.pi/2) p.Anchored=true p.CanCollide=false p.CanQuery=false p.Material=Enum.Material.Neon p.Color=Color3.fromRGB(255,64,79) p.Transparency=0.5 p.Parent=s.World
   table.insert(s.Telegraphs,{Part=p,Position=pos,At=now+1.4,Damage=boss.Damage*2})
  end
  for i=#s.Telegraphs,1,-1 do local t=s.Telegraphs[i]
   if now>=t.At then
    if Vector2.new(m.Root.Position.X-t.Position.X,m.Root.Position.Z-t.Position.Z).Magnitude<=10 then D.Damage(player,t.Damage) end
    t.Part:Destroy() table.remove(s.Telegraphs,i)
    if R.Sessions[player]~=s then return end
   end
  end
 end
end
return D
