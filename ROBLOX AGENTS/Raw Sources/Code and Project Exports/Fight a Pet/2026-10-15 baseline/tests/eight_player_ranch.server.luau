assert(game:GetService('RunService'):IsStudio())
local Ranch=require(game.ServerScriptService.HubServer.RanchManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local heldMount,heldSpeed,priorLock
local results,fakes={},{}
local function check(name,ok,detail)
 table.insert(results,{name=name,passed=ok,detail=detail})
 assert(ok,name..': '..tostring(detail))
end
local function fake(id)
 local attrs={}
 return {UserId=-900000-id,DisplayName='Plot Test '..id,SetAttribute=function(_,k,v) attrs[k]=v end,GetAttribute=function(_,k) return attrs[k] end}
end
local player=game.Players:GetPlayers()[1]
local ok,err=pcall(function()
 local deadline=os.clock()+20
 while (not player or not M.Mounts[player]) and os.clock()<deadline do task.wait(.1) player=game.Players:GetPlayers()[1] end
 assert(player and M.Mounts[player],'Player mount not ready')
 assert(not R.Sessions[player],'Player must be at home before this test')
 priorLock=I.Locks[player] I.Locks[player]=true
 heldMount=M.Mounts[player] heldSpeed=heldMount.Stats.Speed heldMount.Stats.Speed=0 heldMount.Direction=Vector3.zero
 local plots=workspace.FightAPetWorld.PlayerPlots
 check('Eight garden areas',#plots:GetChildren()==8)
 local count,beds=0,0
 for _,v in workspace:GetDescendants() do if v:IsA('SpawnLocation') then count+=1 end end
 for _,plot in plots:GetChildren() do beds+=#plot.PetBeds:GetChildren() end
 check('Exactly eight spawn locations',count==8,count)
 check('Four pet beds per garden',beds==32,beds)
 local mine=Ranch.Assignments[player]
 check('Real player assigned a home',mine~=nil and player.RespawnLocation==plots['Plot'..mine].Spawn)
 check('Assignment is idempotent',Ranch.Assign(player)==mine)
 local used={[mine]=true}
 for i=1,7 do
  local p=fake(i) table.insert(fakes,p)
  local slot=Ranch.Assign(p)
  check('Unique plot allocation '..i,slot~=nil and not used[slot]) used[slot]=true
  local plot=Ranch.GetPlot(p)
  check('Spawn belongs to owner '..i,p.RespawnLocation==plot.Spawn and plot:GetAttribute('OwnerUserId')==p.UserId)
  local pets={}
  for n=1,4 do table.insert(pets,{Id='preview-'..n,Species='Cat',Rarity='Common',Garden=true}) end
  Ranch.RenderGarden(p,{Pets=pets})
  local folder=workspace.GardenPets[tostring(p.UserId)]
  check('Garden renders four owned pets '..i,#folder:GetChildren()==4 and folder:GetAttribute('PlotIndex')==slot)
  for _,model in folder:GetChildren() do
   local pos=model:GetPivot().Position local center=plot.Garden.Position
   check('Pet remains inside assigned garden '..i..' '..model:GetAttribute('OwnerUserId'),math.abs(pos.X-center.X)<plot.Garden.Size.X/2 and math.abs(pos.Z-center.Z)<plot.Garden.Size.Z/2 and model:GetAttribute('OwnerUserId')==p.UserId)
  end
  task.wait()
 end
 local extra=fake(99) table.insert(fakes,extra)
 check('Ninth allocation rejected',Ranch.Assign(extra)==nil)
 local released=Ranch.Assignments[fakes[1]] Ranch.Release(fakes[1])
 check('Leaving clears garden and ownership',not workspace.GardenPets:FindFirstChild(tostring(fakes[1].UserId)) and plots['Plot'..released]:GetAttribute('OwnerUserId')==0)
 check('Freed plot reused',Ranch.Assign(extra)==released)
 for _,p in fakes do Ranch.Release(p) end
 local mount=M.Mounts[player]
 M.Teleport(player,Vector3.new(-30,0,-18)) task.wait(.3)
 check('Courtyard vendor reachable on mount',math.abs(mount.Root.Position.X+30)<1 and math.abs(mount.Root.Position.Z+18)<1)
 M.Teleport(player,Vector3.new(96,0,25)) task.wait(.3)
 check('Temple garden wing reachable on mount',math.abs(mount.Root.Position.X-96)<1 and math.abs(mount.Root.Position.Z-25)<1)
 I.Locks[player]=priorLock
 local started,s=R.Start(player) check('Run starts from expanded hub',started) D.Enter(player,s)
 D.Extract(player)
 deadline=os.clock()+15
 while R.Sessions[player] and os.clock()<deadline do task.wait(.1) end
 task.wait(.2)
 local home=Ranch.SpawnPosition(player)
 local delta=mount.Root.Position-home
 check('Extraction returns to assigned spawn',not R.Sessions[player] and Vector2.new(delta.X,delta.Z).Magnitude<1,{distance=Vector2.new(delta.X,delta.Z).Magnitude,inRun=R.Sessions[player]~=nil})
 started,s=R.Start(player) assert(started) D.Enter(player,s)
 D.Damage(player,mount.Stats.MaxHP)
 deadline=os.clock()+12
 local oldChar=player.Character
 while os.clock()<deadline and (player.Character==oldChar or not M.Mounts[player]) do task.wait(.1) end
 local newMount=M.Mounts[player]
 delta=newMount and newMount.Root.Position-home
 check('Death respawns at assigned spawn',newMount~=nil and delta~=nil and Vector2.new(delta.X,delta.Z).Magnitude<1)
end)
for _,p in fakes do Ranch.Release(p) end
if heldMount then heldMount.Stats.Speed=heldSpeed end
if player and heldMount then I.Locks[player]=priorLock end
if player and M.Mounts[player] and not R.Sessions[player] then M.Teleport(player,Ranch.SpawnPosition(player)) end
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=results}))
