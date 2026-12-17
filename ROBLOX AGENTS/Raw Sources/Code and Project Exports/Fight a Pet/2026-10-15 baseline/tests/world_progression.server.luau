assert(game:GetService('RunService'):IsStudio())
local C=require(game.ReplicatedStorage.Config.StageConfig)
local G=require(game.ServerScriptService.CombatServer.StageGenerator)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local Ranch=require(game.ServerScriptService.HubServer.RanchManager)
local results={} local fixtures={} local scratch
local clampPlayer,clampRoot
local player=game.Players:GetPlayers()[1]
local function check(name,ok,detail)
 table.insert(results,{name=name,passed=ok,detail=detail}) assert(ok,name..': '..tostring(detail))
 script:SetAttribute('Result',game.HttpService:JSONEncode({running=true,checks=results}))
end
local function count(t) local n=0 for _ in t do n+=1 end return n end
local ok,err=pcall(function()
 check('Streaming enabled',workspace.StreamingEnabled)
 local world=workspace.FightAPetWorld
 check('Temple layout version',world:GetAttribute('LayoutVersion')==3)
 check('Eight gardens retained',#world.PlayerPlots:GetChildren()==8)
 local spawns=0 for _,v in world:GetDescendants() do if v:IsA('SpawnLocation') then spawns+=1 end end
 check('Eight spawns retained',spawns==8)
 check('All functional zones present',world:FindFirstChild('Egg Incubator')~=nil and world:FindFirstChild('ShopCounter')~=nil and world:FindFirstChild('MutationStation')~=nil and world:FindFirstChild('DungeonGate')~=nil)
 for _,name in {'FightAPetAtmosphere','FightAPetBloom','FightAPetDepth','FightAPetColor'} do check(name..' installed',game.Lighting:FindFirstChild(name)~=nil) end
 check('Only two base templates',#game.ServerStorage.StageTemplates:GetChildren()==2)
 check('Rectangular base floor',game.ServerStorage.StageTemplates.Rectangular.Floor.Shape==Enum.PartType.Block)
 check('Circular base floor',game.ServerStorage.StageTemplates.Circular.Floor.Shape==Enum.PartType.Cylinder)
 local shoulders=0 for _,v in game.ServerStorage.StageTemplates.Rectangular:GetChildren() do if v.Name=='DoorShoulder' then shoulders+=1 end end
 check('Hallways have solid doorway shoulders',shoulders==4)
 for stage=1,12 do
  local cfg=C.GetStage(stage)
  local expected=stage<=5 and 'Forest' or stage<=10 and 'Desert' or 'Forest'
  check('Biome selector '..stage,cfg.Biome==expected)
  check('Every fifth room is circular '..stage,cfg.Boss==(stage%5==0) and cfg.Shape==(stage%5==0 and 'Circular' or 'Rectangular'))
 end
 check('Named boss themes',C.GetStage(5).Theme=='Ruin' and C.GetStage(10).Theme=='Oasis')
 scratch=Instance.new('Folder',workspace.DungeonRuns) scratch.Name='GeneratorVerification'
 local run={World=scratch,Stage=1,LaneX=-3600,Rooms={}}
 for stage=1,12 do
  run.Stage=stage run.State='Fighting'
  local current=G.Update(run)
  check('Three-room memory window '..stage,count(run.Rooms)==(stage==1 and 2 or 3) and #scratch:GetChildren()==(stage==1 and 2 or 3))
  for index in run.Rooms do assert(math.abs(index-stage)<=1,'Out-of-window room') end
  check('Room aligns on Z '..stage,math.abs(current.PrimaryPart.Position.X-run.LaneX)<.01 and math.abs(current.PrimaryPart.Position.Z-C.StageStart(stage))<.01)
  local nextRoom=run.Rooms[stage+1]
  check('Doorways physically connect '..stage,math.abs(current.ForwardBarrier.Position.Z-nextRoom.PrimaryPart.Position.Z)<.01)
  if stage==1 then check('Forest trees and grass',current.Floor.Material==Enum.Material.Grass and current:FindFirstChild('TreeCanopy',true)~=nil) end
  if stage==5 then check('Ruin vines and circular arena',current.Floor.Shape==Enum.PartType.Cylinder and current:FindFirstChild('HangingVine',true)~=nil) end
  if stage==6 then check('Desert material cacti and haze',current.Floor.Material==Enum.Material.Sand and current:FindFirstChild('CactusStem',true)~=nil and current.Floor:FindFirstChild('HeatHaze')~=nil) end
  if stage==10 then check('Oasis water and palms',current:FindFirstChild('OasisWater',true)~=nil and current:FindFirstChild('PalmFrond',true)~=nil) end
 end
 run.Stage=10001 G.Update(run)
 check('High-stage generation remains bounded',count(run.Rooms)==3 and #scratch:GetChildren()==3 and C.GetStage(10001).Theme=='Forest')
 local gate=run.Rooms[10001].ForwardBarrier
 check('Barrier initially blocks',gate.CanCollide and gate.Transparency<1)
 G.Shatter(run.Rooms[10001]) G.Shatter(run.Rooms[10001])
 local sounds=0 for _,v in gate:GetChildren() do if v:IsA('Sound') then sounds+=1 end end
 check('Shatter opens barrier immediately',not gate.CanCollide and gate.Transparency==1 and gate:GetAttribute('Shattered'))
 check('Barrier particle and sound effects created once',gate:FindFirstChild('BarrierShards')~=nil and sounds==1)
 scratch:Destroy() scratch=nil
 local deadline=os.clock()+20
 while (not player or not I.Profiles[player] or not M.Mounts[player]) and os.clock()<deadline do task.wait(.1) player=game.Players:GetPlayers()[1] end
 assert(player and M.Mounts[player],'Player mount not ready') assert(not R.Sessions[player],'Player is already in a run')
 -- Lightweight server-only fixtures exercise eight lane allocations, without DataStore writes.
 local lanes={}
 for index=1,8 do
  local attrs={PersistenceMode='Studio session only'}
  local p={UserId=-800000-index,GetAttribute=function(_,k) return attrs[k] end,SetAttribute=function(_,k,v) attrs[k]=v end}
  table.insert(fixtures,p)
  I.Profiles[p]={Pets={},Power=0,Shards=0,Eggs={},Transactions={}}
  local root=Instance.new('Part')
  M.Mounts[p]={Root=root,Model=root,Tracks={},Stats={MaxHP=150},HP=150}
  local started,s=R.Start(p)
  check('Separate reusable lane '..index,started and not lanes[s.LaneX]) lanes[s.LaneX]=true
 end
 local denied=R.Start(player) check('Ninth active run denied',not denied)
 for _,p in fixtures do R.End(p,'Disconnected') M.Remove(p) I.Profiles[p]=nil end table.clear(fixtures)
 check('Freed lanes released',next(R.UsedSlots)==nil)
 local mounted,msg=M.Equip(player,{Id='environment-test',Species='Chupacabra',Rarity='Epic'},0) assert(mounted,msg)
 local started,s=R.Start(player) assert(started) D.Enter(player,s)
 local mount=M.Mounts[player]
 M.Teleport(player,Vector3.new(s.LaneX,0,C.StageStart(1)+80))
 deadline=os.clock()+8
 while s.State~='Cleared' and R.Sessions[player]==s and os.clock()<deadline do task.wait(.1) end
 check('Natural mob defeat opens stage one gate',s.State=='Cleared' and not s.Rooms[1].ForwardBarrier.CanCollide)
 local first=s.Stage D.Next(player) check('Cannot advance far from exit',s.Stage==first)
 M.Teleport(player,Vector3.new(s.LaneX,0,C.StageStart(2)+.2))
 deadline=os.clock()+5 while s.Stage==1 and os.clock()<deadline do task.wait(.1) end
 check('Physical Z crossing advances stage',s.Stage==2)
 check('Transition does not teleport to room center',mount.Root.Position.Z<C.StageStart(2)+12)
 -- Controlled stage jumps isolate architecture and client lighting; no rewards are banked.
 for _,stage in {5,6,10} do
  for _,e in s.Enemies do if e.Model.Parent then e.Model:Destroy() end end
  s.Stage=stage M.Teleport(player,Vector3.new(s.LaneX,0,C.StageStart(stage)+10)) D.SpawnStage(player,s)
  for _,e in s.Enemies do e.HP=0 if e.Model.Parent then e.Model:Destroy() end end s.MobCount=0 D.Clear(player,s)
  check('Live biome room '..stage,s.Rooms[stage]:GetAttribute('Shape')==C.GetStage(stage).Shape and count(s.Rooms)==3)
  if stage==5 then check('Boss movement uses circular bounds',R.Bounds(player).Circle~=nil) end
  task.wait(1.5)
 end
 clampRoot=Instance.new('Part',workspace) clampRoot.Anchored=true clampRoot.Transparency=1 clampRoot.CanCollide=false
 clampPlayer={SetAttribute=function()end}
 local fixture={Root=clampRoot,Model=clampRoot,Move={},Turn={},Stats={Speed=28},Tracks={},Height=3,Walking=false}
 M.Mounts[clampPlayer]=fixture
 local function steer(position,direction,bounds)
  clampRoot.Position=position fixture.Target=position fixture.Direction=direction fixture.LastInput=os.clock()
  M.Step(clampPlayer,.1,bounds,false) return fixture.Target
 end
 local doorway={MinX=-44,MaxX=44,MinZ=0,MaxZ=166,ExitDoor={X=0,HalfWidth=13,StopZ=154}}
 local point=steer(Vector3.new(14,3,153.9),Vector3.new(0,0,1),doorway)
 check('Mount cannot cross beside doorway',point.Z<=154.001)
 point=steer(Vector3.new(0,3,159),Vector3.new(0,0,1),doorway)
 check('Mount can cross through doorway',point.Z>160)
 local arena={MinX=-100,MaxX=100,MinZ=-100,MaxZ=100,Circle={X=0,Z=0,Radius=61,DoorHalfWidth=13}}
 point=steer(Vector3.new(12.5,3,-70),Vector3.new(1,0,0),arena)
 check('Circular entrance keeps forward position',point.X<=13.001 and math.abs(point.Z+70)<.001)
 point=steer(Vector3.new(43,3,43),Vector3.new(1,0,1).Unit,arena)
 check('Circular boundary excludes square corners',Vector2.new(point.X,point.Z).Magnitude<=61.001)
 M.Mounts[clampPlayer]=nil clampRoot:Destroy() clampRoot=nil clampPlayer=nil
 script:SetAttribute('ReadyForVisualReview',true)
 task.wait(3)
end)
if scratch then scratch:Destroy() end
if clampPlayer then M.Mounts[clampPlayer]=nil end if clampRoot then clampRoot:Destroy() end
for _,p in fixtures do if R.Sessions[p] then R.End(p,'Disconnected') end M.Remove(p) I.Profiles[p]=nil end
if player and R.Sessions[player] then R.End(player,'Disconnected') end
if player and I.Profiles[player] then
 local pet=I.Find(player,I.Profiles[player].Equipped)
 if pet and not pet.Garden then M.Equip(player,pet,I.Profiles[player].Power,Ranch.SpawnPosition(player)) end D.Sync(player)
end
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=results}))
