-- Run only in a Studio play session. Restores the player's profile after testing.
assert(game:GetService('RunService'):IsStudio(),'Studio only')
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local H=require(game.ServerScriptService.HubServer.HatchService)
local V=require(game.ServerScriptService.CombatServer.CombatValidator)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local Rarity=require(game.ReplicatedStorage.Config.RarityConfig)
local p=game.Players:GetPlayers()[1]
assert(p and I.Profiles[p],'Player not ready')
assert(not R.Sessions[p],'Wait until the player is back at the ranch')
local json=game.HttpService
local backup=json:JSONDecode(json:JSONEncode(I.Profiles[p]))
local results={}
local function check(name,condition,detail)
 table.insert(results,{name=name,passed=condition,detail=detail})
 assert(condition,name..': '..tostring(detail))
end
local ok,err=pcall(function()
 local total=0 for _,r in Rarity.Rows do total+=r.Weight end
 check('Rarity weights total 10000',total==10000)
 check('Common 60%, Ancient 0.01%',Rarity.Rows[1].Weight==6000 and Rarity.Rows[6].Weight==1)
 check('Reject invalid movement',V.Direction(Vector3.new(0/0,0,0))==nil and V.Direction(Vector3.new(100,0,0))==nil)
 check('Map sequence',#C.Stages==7 and workspace.FightAPetWorld.PreviewDungeon:FindFirstChild('Stage7')~=nil)
 local profile=I.Profiles[p]
 profile.Shards=100 profile.Eggs={} profile.BackpackLimit=3
 local pet=profile.Pets[1] pet.Garden=false
 local equipped=M.Equip(p,pet,0,Vector3.new(-5,0,-22)) check('Equip imported rig',equipped)
 local m=M.Mounts[p]
 task.wait(0.5)
 check('Rigid rider and reference constraints',m.Root:FindFirstChild('RiderConstraint')~=nil and m.Turn.Responsiveness==25 and m.Move.Responsiveness==25)
 local a=m.Root.Position task.wait(0.5) local drift=(m.Root.Position-a).Magnitude
 check('Stationary mount stability',drift<0.1,drift)
 H.Cooldown[p]=nil
 local before=#profile.Pets local hatched,result=H.Hatch(p)
 check('Currency hatch and inventory',hatched and profile.Shards==75 and #profile.Pets==before+1,result)
 check('Hatch uses imported Animal Pack',hatched and game.ReplicatedStorage.Assets.PetModels:FindFirstChild(result.Species)~=nil)
 local repeatHatch=H.Hatch(p) check('Hatch cooldown rejects repeat',not repeatHatch)
 M.Teleport(p,Vector3.new(95,0,0))
 local started,s=R.Start(p) check('Start run',started)
 D.Enter(p,s)
 -- Isolate attack damage from the heartbeat without changing production tuning.
 s.State='Cleared'
 local first=s.Enemies[1]
 local outside=s.Enemies[2]
 local pos=m.Root.Position
 first.Position=pos+Vector3.new(5,0,0) first.Model:PivotTo(CFrame.new(first.Position)) first.Hit.Position=first.Position
 outside.Position=pos+Vector3.new(35,0,0) outside.Model:PivotTo(CFrame.new(outside.Position)) outside.Hit.Position=outside.Position
 local hp1,hp2=first.HP,outside.HP
 s.State='Fighting' s.AttackClock=0.6 D.Step(p,0) s.State='Cleared'
 check('Radial query hits inside radius',first.HP==hp1-m.Stats.Damage)
 check('Radial query excludes outside radius',outside.HP==hp2)
 for _,e in s.Enemies do if e.Model.Parent then e.Model:Destroy() end end
 s.MobCount=0 m.HP=100 s.State='Fighting' D.Clear(p,s)
 check('Clear opens forward barrier',not s.World.Stage1.ForwardBarrier.CanCollide)
 check('Clear heals 12.5 percent',m.HP==119,m.HP)
 local ids={} for _,egg in s.Loot:GetChildren() do if egg:GetAttribute('LootId') then table.insert(ids,egg:GetAttribute('LootId')) end end
 M.Teleport(p,Vector3.new(C.FirstX+65,0,s.Z)) task.wait(0.1)
 D.Collect(p,ids[1]) D.Collect(p,ids[1])
 check('Egg pickup cannot duplicate',#s.Eggs==1,#s.Eggs)
 R.CollectEgg(p,{Id='test_2',Stage=1}) R.CollectEgg(p,{Id='test_3',Stage=1})
 local extra=R.CollectEgg(p,{Id='test_4',Stage=1}) check('Backpack capacity enforced',not extra and #s.Eggs==3)
 R.AddShards(p,12)
 local expectedShards=profile.Shards local endStart=os.clock()
 D.Extract(p) check('Extraction starts channel',s.State=='Extracting' and R.Sessions[p]==s)
 task.wait(1) check('Extraction does not finish early',R.Sessions[p]==s)
 task.wait(2.4)
 check('Extraction banks eggs after channel',R.Sessions[p]==nil and #profile.Eggs==3,os.clock()-endStart)
 check('Extraction retains shards',profile.Shards==expectedShards)
 M.Teleport(p,Vector3.new(95,0,0)) local _,deathRun=R.Start(p) D.Enter(p,deathRun)
 for stage=1,6 do
  for _,e in deathRun.Enemies do e.HP=0 e.Model:Destroy() end
  deathRun.MobCount=0 D.Clear(p,deathRun)
  local exitX=C.FirstX+stage*C.RoomLength
  check('Cleared stage '..stage..' permits crossing',R.Bounds(p).MaxX>exitX)
  M.Teleport(p,Vector3.new(exitX+1,0,deathRun.Z)) D.Step(p,0)
  check('Physical crossing enters stage '..(stage+1),deathRun.Stage==stage+1 and deathRun.State=='Fighting')
 end
 local boss=deathRun.Enemies[1]
 boss.LastHit=os.clock() m.HP=m.Stats.MaxHP deathRun.BossClock=3.2
 D.Step(p,0)
 check('Boss creates red telegraph',#deathRun.Telegraphs==1 and deathRun.Telegraphs[1].Part.Color.R>0.9)
 local warning=deathRun.Telegraphs[1]
 local hpBefore=m.HP warning.At=os.clock()-1
 D.Step(p,0)
 check('Boss AOE damages inside circle',m.HP==hpBefore-C.Stages[7].Damage*2)
 deathRun.BossClock=3.2 D.Step(p,0) warning=deathRun.Telegraphs[1]
 M.Teleport(p,Vector3.new(m.Root.Position.X+24,0,m.Root.Position.Z))
 hpBefore=m.HP warning.At=os.clock()-1 D.Step(p,0)
 check('Boss AOE can be dodged',m.HP==hpBefore)
 -- A room clear during extraction must not cancel its channel or repeat healing/loot.
 deathRun.State='Extracting' deathRun.MobCount=0 boss.HP=0 boss.Model:Destroy()
 m.HP=100 D.Clear(p,deathRun) local loot=deathRun.Loot
 check('Clear during extraction retains channel',deathRun.State=='Extracting' and deathRun.RoomCleared and m.HP==119)
 D.Clear(p,deathRun)
 check('Room clear rewards happen once',deathRun.Loot==loot and m.HP==119)
 deathRun.State='Cleared'
 R.CollectEgg(p,{Id='lost',Stage=1}) R.AddShards(p,9)
 local keep=profile.Shards local banked=#profile.Eggs
 D.Damage(p,99999)
 check('Death discards run eggs',R.Sessions[p]==nil and #profile.Eggs==banked and #deathRun.Eggs==0)
 check('Death retains shards',profile.Shards==keep)
 task.wait(6)
end)
if R.Sessions[p] then R.End(p,'TestCleanup') end
I.Profiles[p]=backup
if p.Character and p.Character:FindFirstChildOfClass('Humanoid').Health>0 then
 local pet=I.Find(p,backup.Equipped) if pet and not pet.Garden then M.Equip(p,pet,backup.Power,Vector3.new(20,0,0)) end
end
D.Sync(p)
script:SetAttribute('Result',json:JSONEncode({passed=ok,error=not ok and tostring(err) or nil,checks=results}))
