-- Studio session-only integration: normal combat/stats and physics movement.
-- Programmatic steering replaces human input; no room teleport or forced kill.
assert(game:GetService('RunService'):IsStudio())
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local p=game.Players:GetPlayers()[1]
assert(p:GetAttribute('PersistenceMode')=='Studio session only')
local pet
for _,v in I.Profiles[p].Pets do if v.Species=='Chupacabra' then pet=v end end
assert(pet,'Hatch Chupacabra first')
assert(M.Equip(p,pet,I.Profiles[p].Power))
-- Place at the entrance before beginning; all subsequent movement uses physics.
M.Teleport(p,Vector3.new(95,0,0))
local ok,s=R.Start(p) assert(ok) D.Enter(p,s)
local m=M.Mounts[p]
local started=os.clock()
local stages={} local lastStage=0
local function report(result)
 script:SetAttribute('Result',game.HttpService:JSONEncode({result=result,stages=stages,seconds=os.clock()-started,hp=m.HP,damage=m.Stats.Damage,maxHP=m.Stats.MaxHP}))
end
while R.Sessions[p]==s and os.clock()-started<240 do
 if lastStage~=s.Stage then
  lastStage=s.Stage
  table.insert(stages,{stage=s.Stage,hp=m.HP,at=os.clock()-started})
  report('running')
 end
 local dir=Vector3.zero
 if s.State=='Cleared' then
  if s.Stage==7 then
   D.Extract(p) report('extracting')
  else
   dir=Vector3.new(1,0,0)
  end
 elseif s.State=='Fighting' then
  local closest,dist
  for _,e in s.Enemies do if e.HP>0 then
   local delta=e.Position-m.Root.Position delta=Vector3.new(delta.X,0,delta.Z)
   if not dist or delta.Magnitude<dist then closest=delta dist=delta.Magnitude end
  end end
  if closest and dist>.01 then
   local toward=closest.Unit
   if dist>11.5 then dir=toward
   elseif dist<9 then dir=-toward
   else dir=Vector3.new(-toward.Z,0,toward.X)*.5 end
  end
  for _,t in s.Telegraphs do
   local away=m.Root.Position-t.Position away=Vector3.new(away.X,0,away.Z)
   if away.Magnitude<12 then dir=if away.Magnitude>.1 then away.Unit else Vector3.new(0,0,1) end
  end
  local x=C.FirstX+(s.Stage-1)*C.RoomLength
  if m.Root.Position.Z>s.Z+28 and dir.Z>0 then dir=Vector3.new(dir.X,0,-.6) end
  if m.Root.Position.Z<s.Z-28 and dir.Z<0 then dir=Vector3.new(dir.X,0,.6) end
  if m.Root.Position.X<x+10 and dir.X<0 then dir=Vector3.new(.6,0,dir.Z) end
  if m.Root.Position.X>x+80 and dir.X>0 then dir=Vector3.new(-.6,0,dir.Z) end
  if dir.Magnitude>1 then dir=dir.Unit end
 end
 m.Direction=dir m.LastInput=os.clock()
 task.wait(.01)
end
report(if not R.Sessions[p] and m.HP>0 and lastStage==7 then 'completed' elseif m.HP<=0 then 'died' else 'timeout')
