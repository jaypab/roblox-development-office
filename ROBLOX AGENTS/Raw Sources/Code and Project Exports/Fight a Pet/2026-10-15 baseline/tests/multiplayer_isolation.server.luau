if not game:GetService('RunService'):IsStudio() then return end
local STS=game:GetService('StudioTestService')
local args=STS:GetTestArgs()
local automated=type(args)=='table' and args.Test=='FightAPetIsolation'
local manual=workspace:GetAttribute('FightAPetIsolationTest')==true
if not automated and not manual then return end
local Players=game:GetService('Players')
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local Http=game:GetService('HttpService')
local results,backups,modes={},{},{}
local presence={}
Players.PlayerAdded:Connect(function(p) table.insert(presence,{event='joined',name=p.Name,id=p.UserId}) end)
Players.PlayerRemoving:Connect(function(p) table.insert(presence,{event='left',name=p.Name,id=p.UserId}) end)
local function check(name,ok,detail)
 table.insert(results,{name=name,passed=ok,detail=detail})
 assert(ok,name..': '..tostring(detail))
end
local ok,err=pcall(function()
 local deadline=os.clock()+40
 task.wait(5)
 if #Players:GetPlayers()<2 then
  local added,message=pcall(function() STS:AddPlayers(2-#Players:GetPlayers()) end)
  table.insert(presence,{event='AddPlayers',ok=added,message=tostring(message)})
 end
 while #Players:GetPlayers()<2 and os.clock()<deadline do task.wait(.1) end
 local players=Players:GetPlayers()
 assert(#players==2,'Two simulated players required; connected='..#players)
 for _,p in players do
  assert(p.UserId<0,'Only simulated Studio identities may use this test')
  while (not I.Profiles[p] or not p.Character or not p.Character:FindFirstChild('HumanoidRootPart')) and os.clock()<deadline do task.wait(.1) end
  assert(I.Profiles[p],'Profile not loaded')
  backups[p]=I.Profiles[p] modes[p]=p:GetAttribute('PersistenceMode')
  I.Profiles[p]=Http:JSONDecode(Http:JSONEncode(backups[p]))
  -- Isolation test uses session storage; persistent round-trips are tested separately.
  p:SetAttribute('PersistenceMode','Studio session only')
 end
 task.wait(1.2)
 local a,b=players[1],players[2]
 for i,p in players do
  check('Equip simulated player '..i,M.Equip(p,{Id='isolation-test-'..i,Species=if i==1 then 'Chupacabra' else 'Wolf',Rarity='Epic'},0))
  M.Teleport(p,Vector3.new(95,0,0))
  local started,s=R.Start(p) check('Start player '..i,started) D.Enter(p,s)
 end
 local sa,sb=R.Sessions[a],R.Sessions[b]
 check('Separate run worlds',sa.World~=sb.World and math.abs(sa.Z-sb.Z)>=350)
 check('Separate mount ownership',M.Mounts[a].Model:GetAttribute('OwnerUserId')==a.UserId and M.Mounts[b].Model:GetAttribute('OwnerUserId')==b.UserId)
 local ea,eb=sa.Enemies[1],sb.Enemies[1]
 sb.State='Cleared'
 ea.Position=M.Mounts[a].Root.Position+Vector3.new(5,0,0) ea.Model:PivotTo(CFrame.new(ea.Position)) ea.Hit.Position=ea.Position
 local beforeA,beforeB=ea.HP,eb.HP
 sa.AttackClock=.6 D.Step(a,0)
 check('Attack damages own enemy',ea.HP<beforeA)
 check('Attack leaves other run enemy unchanged',eb.HP==beforeB)
 for _,s in {sa,sb} do
  for _,e in s.Enemies do if e.Model.Parent then e.Model:Destroy() end end
  s.MobCount=0 s.State='Fighting'
 end
 D.Clear(a,sa) D.Clear(b,sb)
 local function egg(s)
  for _,v in s.Loot:GetChildren() do if v:GetAttribute('LootId') then return v end end
 end
 local eggA,eggB=egg(sa),egg(sb)
 M.Teleport(a,eggA.Position) M.Teleport(b,eggB.Position)
 task.wait(.15)
 D.Collect(a,eggB:GetAttribute('LootId'))
 check('Cross-player loot ID rejected',#sa.Eggs==0 and eggB.Parent~=nil)
 D.Collect(a,eggA:GetAttribute('LootId')) D.Collect(b,eggB:GetAttribute('LootId'))
 check('Each player collects own egg',#sa.Eggs==1 and #sb.Eggs==1)
 local bankA=#I.Profiles[a].Eggs local bankB=#I.Profiles[b].Eggs
 local shardsB=I.Profiles[b].Shards
 R.AddShards(b,17)
 D.Extract(a)
 task.wait(3.4)
 check('Player A extraction banks own egg',not R.Sessions[a] and #I.Profiles[a].Eggs==bankA+1)
 check('Player A extraction leaves player B run active',R.Sessions[b]==sb and #sb.Eggs==1 and #I.Profiles[b].Eggs==bankB)
 D.Damage(b,M.Mounts[b].Stats.MaxHP)
 check('Player B death wipes only run eggs',not R.Sessions[b] and #sb.Eggs==0 and #I.Profiles[b].Eggs==bankB)
 check('Player B death retains shards',I.Profiles[b].Shards==shardsB+17)
 check('Player B death preserves player A bank',#I.Profiles[a].Eggs==bankA+1)
end)
for p,backup in backups do
 if R.Sessions[p] then R.End(p,'Disconnected') end
 M.Remove(p)
 local deadline=os.clock()+10
 while I.Saving[p] and os.clock()<deadline do task.wait(.1) end
 I.Profiles[p]=backup p:SetAttribute('PersistenceMode',modes[p])
end
local result={passed=ok,error=if ok then nil else tostring(err),checks=results,presence=presence}
workspace:SetAttribute('FightAPetIsolationResult',Http:JSONEncode(result))
print('FightAPet isolation result: '..Http:JSONEncode(result))
if automated then STS:EndTest(result) end
