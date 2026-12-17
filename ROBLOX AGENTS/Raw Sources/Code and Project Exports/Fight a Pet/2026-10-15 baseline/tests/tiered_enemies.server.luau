assert(game:GetService('RunService'):IsStudio())
local root=game.ServerScriptService.CombatServer
local Catalog=require(root.AnimalCatalog)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local Motion=require(game.ReplicatedStorage.Config.EnemyMotion)
local R=require(root.RunSessionManager) local D=require(root.DungeonEngine) local M=require(root.MountManager)
local Ranch=require(game.ServerScriptService.HubServer.RanchManager)
local checks={} local player local session
local function check(name,value,detail)
 table.insert(checks,{name=name,passed=value,detail=detail})
 assert(value,name..': '..tostring(detail))
 script:SetAttribute('Result',game.HttpService:JSONEncode({running=true,checks=checks}))
end
local ok,err=pcall(function()
 Catalog.Scan(game.ReplicatedStorage['animal pack'])
 local total=0 local rng=Random.new(410)
 for _,group in {'StandardMobs','BossMobs'} do for tier,pool in Catalog[group] do
  check(group..' tier '..tier..' populated',#pool>0)
  for _,e in pool do
   check('Normal catalog '..e.Name,Catalog.IsBase(e.Template,Catalog.Root)) total+=1
   local classified,t=Catalog.Classify(e.Name) check('Classified '..e.Name,classified==group and t==tier)
   local rig=Motion.Create(e.Template)
   local idle,walk=Motion.Sample(rig,.37,0),Motion.Sample(rig,.37,1)
   local changed=false local moving=false
   for name,offset in idle do
    if offset~=CFrame.identity then moving=true end
    if walk[name] and walk[name]~=offset then changed=true end
   end
   check('Authored idle and distinct walk '..e.Name,next(rig.Bones)~=nil and moving and changed)
  end
 end end
 check('Scanned full normal pack',total>=150,total)
 check('Mutation variants rejected',#Catalog.Rejected>=total*2,#Catalog.Rejected)
 for _,name in {'KRAKEN','CERBERUS','LEVIATHAN','MINOTAUR','CLASSICDRAGON','WYVERN'} do check(name..' boss-only',Catalog.Classify(name)=='BossMobs') end
 local synthetic=Instance.new('Folder') synthetic.Name='CatalogFilterTest'
 for _,name in {'Gold','Diamond','Gold Snail','DiamondDragon','Snail_Gold','Snail (Golden)'} do
  local p=Instance.new('Folder',synthetic) p.Name=name local m=Instance.new('Model',p) m.Name='Snail'
  check('Reject variant ancestry '..name,not Catalog.IsBase(m,synthetic))
 end
 synthetic:Destroy()
 local lastHP,lastDamage=0,0
 for _,stage in {1,2,10,11,20,21,30,31,100,1000,10001} do
  local stats=C.EnemyStats(stage,Catalog.Tier(stage),false)
  check('Unbounded finite scaling '..stage,stats.HP>lastHP and stats.Damage>=lastDamage and stats.HP<math.huge and stats.Damage<math.huge)
  lastHP=stats.HP lastDamage=stats.Damage
 end
 for stage=1,100 do
  for _,boss in {false,true} do local e=Catalog.Pick(stage,boss,rng) assert(e.Tier==Catalog.Tier(stage) and e.IsBoss==boss and Catalog.IsBase(e.Template,Catalog.Root),'Selection escaped tier/variant') end
 end
 check('Seeded selections remain in active tiers',true)
 local deadline=os.clock()+20
 repeat player=game.Players:GetPlayers()[1] if player and M.Mounts[player] then break end task.wait(.1) until os.clock()>deadline
 assert(player and M.Mounts[player],'Player mount not ready') assert(not R.Sessions[player],'Player already running')
 local started,s=R.Start(player) assert(started) session=s D.Enter(player,s)
 for _,stage in {1,2,3,4,5,10,11,15,20,21,25,30,31,35,10001} do
  if stage~=1 then s.Stage=stage D.SpawnStage(player,s) end
  s.State='Loading'
  check('Exactly five enemies stage '..stage,#s.Enemies==5 and s.MobCount==5 and #s.EnemyFolder:GetChildren()==5)
  local standards,bosses=0,0 local locations={}
  for _,e in s.Enemies do
   if e.IsBoss then bosses+=1 else standards+=1 end
   check('Correct source and tier '..stage..' '..e.Model.Name,e.Tier==Catalog.Tier(stage) and e.Model:GetAttribute('Variant')=='Normal' and e.Model:GetAttribute('SourcePath'):find('ReplicatedStorage.animal pack.Normal.',1,true)~=nil)
   local expected=C.EnemyStats(stage,e.Tier,e.IsBoss)
   check('Per-enemy stats '..stage..' '..e.Model.Name,e.HP==expected.HP and e.Damage==expected.Damage and e.Model:GetAttribute('HP')==e.HP)
   local x=e.Position.X-s.LaneX locations[x]=true
   check('Floor and center-back placement '..stage..' '..e.Model.Name,e.Position.Z>=C.StageStart(stage)+90 and e.Position.Z<=C.StageStart(stage)+112)
   check('Animator and procedural idle '..stage..' '..e.Model.Name,e.Model:FindFirstChildWhichIsA('Animator',true)~=nil and e.Model:GetAttribute('AnimationReady') and e.Model:GetAttribute('AnimationState')=='@Idle')
   if e.IsBoss then check('Boss scale tag and center '..stage,e.Model:GetAttribute('BossScale')==2 and e.Hit:FindFirstChild('BossTag')~=nil and x==0 and e.Position.Z==C.StageStart(stage)+112) end
  end
  check('Spread formation '..stage,locations[-28]~=nil or (locations[-32]~=nil and locations[32]~=nil))
  check('Wave composition '..stage,standards==(stage%5==0 and 4 or 5) and bosses==(stage%5==0 and 1 or 0))
  task.wait()
 end
 s.Stage=5 D.SpawnStage(player,s) s.State='Loading'
 local m=M.Mounts[player] M.Teleport(player,Vector3.new(s.LaneX,0,C.StageStart(5)+20))
 -- Let the normal heartbeat drive navigation and both animation transitions.
 s.State='Fighting' task.wait(1.3)
 check('Navigation enters Walk',s.Enemies[1].Model:GetAttribute('AnimationState')=='@Walk' and s.Enemies[1].Position.Z<C.StageStart(5)+90)
 s.State='Loading' local boss=s.Enemies[5]
 for _,e in s.Enemies do e.HP=e==boss and 1e9 or 0 end
 s.MobCount=1 s.State='Fighting' D.Step(player,.01)
 check('Boss alive keeps barrier closed',not s.RoomCleared and s.Rooms[5].ForwardBarrier.CanCollide)
 s.State='Loading' boss.HP=1 M.Teleport(player,boss.Position) s.AttackClock=C.AttackInterval s.State='Fighting' D.Step(player,.01)
 check('Last boss death clears stage',s.RoomCleared and s.MobCount==0 and not s.Rooms[5].ForwardBarrier.CanCollide)
end)
if player and R.Sessions[player]==session then R.End(player,'Disconnected') end
if player and M.Mounts[player] then M.Teleport(player,Ranch.SpawnPosition(player)) end
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=checks}))
