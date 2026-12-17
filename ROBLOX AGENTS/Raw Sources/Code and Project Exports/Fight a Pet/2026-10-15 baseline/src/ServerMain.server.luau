local Players=game:GetService('Players')
local RunService=game:GetService('RunService')
local RS=game.ReplicatedStorage
local C=require(RS.Config.StageConfig)
local I=require(script.Parent.HubServer.InventoryManager)
local H=require(script.Parent.HubServer.HatchService)
local M=require(script.Parent.CombatServer.MountManager)
local R=require(script.Parent.CombatServer.RunSessionManager)
local D=require(script.Parent.CombatServer.DungeonEngine)
local V=require(script.Parent.CombatServer.CombatValidator)
local W=require(script.Parent.WorldBuilder)
W.Build()
local Ranch=require(script.Parent.HubServer.RanchManager)
Ranch.Init()
local remotes=RS.Remotes
local function notify(p,msg) remotes.Notice:FireClient(p,msg) end
local function sync(p)
 if not p.Parent then return end
 local s=R.Sessions[p] local m=M.Mounts[p]
 remotes.StateChanged:FireClient(p,{Profile=I.Snapshot(p),Mounted=m~=nil,
  Pet=if m then {HP=m.HP,MaxHP=m.Stats.MaxHP,Damage=m.Stats.Damage,Radius=m.Stats.Radius,Species=m.Pet.Species} else nil,
  Run=if s then {Stage=s.Stage,State=s.State,Eggs=#s.Eggs,Shards=s.Shards,MobCount=s.MobCount,ExtractAt=s.ExtractAt} else nil})
end
local function finish(p,reason)
 local ok,summary=R.End(p,reason) if not ok then return false,summary end
 if reason=='Died' then
  M.Remove(p)
  local hum=p.Character and p.Character:FindFirstChildOfClass('Humanoid')
  if hum then hum.Health=0 end
 else M.Teleport(p,Ranch.SpawnPosition(p)) local m=M.Mounts[p] if m then m.HP=m.Stats.MaxHP m.Model:SetAttribute('HP',m.HP) end end
 remotes.RunEnded:FireClient(p,summary) sync(p)
 task.spawn(function() I.Save(p) end)
 return true,summary
end
D.Notify=notify D.Sync=sync D.Finish=finish
local function hatch(p)
 if not V.Allow(p,'hatch',0.25) then return end
 local ok,result=H.Hatch(p)
 if ok then remotes.HatchResult:FireClient(p,result) sync(p) else notify(p,result) end
end
local function enter(p)
 if not V.Allow(p,'enter',1) then return end
 local m=M.Mounts[p]
 if not m or not V.Within(m.Root.Position,workspace.FightAPetWorld.DungeonGate.Position,22) then notify(p,'Ride your pet to the dungeon gate.') return end
 local ok,s=R.Start(p)
 if ok then D.Enter(p,s) sync(p) else notify(p,s) end
end
remotes.RequestState.OnServerEvent:Connect(function(p) if V.Allow(p,'state',0.5) then sync(p) end end)
remotes.HatchEgg.OnServerEvent:Connect(hatch)
remotes.EquipPet.OnServerEvent:Connect(function(p,id)
 if not V.Allow(p,'equip',0.5) or type(id)~='string' then return end
 local data=I.Profiles[p] if not data or I.Locks[p] then return end
 if R.Sessions[p] then notify(p,'Mount changes are locked during a run.') return end
 local pet=I.Find(p,id) if not pet then return end
 if pet.Garden then notify(p,'Recall this pet from the garden first.') return end
 local ok,msg=M.Equip(p,pet,data.Power) if ok then data.Equipped=id sync(p) else notify(p,msg) end
end)
remotes.MountInput.OnServerEvent:Connect(function(p,dir)
 if not V.Allow(p,'move',0.035) then return end
 local d=V.Direction(dir) local m=M.Mounts[p]
 if m and d then m.Direction=d m.LastInput=os.clock() end
end)
remotes.RequestExtract.OnServerEvent:Connect(function(p) if V.Allow(p,'extract',0.5) then D.Extract(p) end end)
remotes.CollectEgg.OnServerEvent:Connect(function(p,id) if V.Allow(p,'collect',0.1) then D.Collect(p,id) end end)
remotes.EnterDungeon.OnServerEvent:Connect(enter)
remotes.NextStage.OnServerEvent:Connect(function(p) if V.Allow(p,'next',0.5) then D.Next(p) end end)
remotes.Dismount.OnServerEvent:Connect(function(p)
 if R.Sessions[p] then notify(p,'Dismounting is locked during a dungeon run.') return end
 if V.Allow(p,'dismount',0.5) then M.Remove(p) sync(p) end
end)
local function renderGarden(p)
 Ranch.RenderGarden(p,I.Profiles[p])
end
remotes.SetGarden.OnServerEvent:Connect(function(p,id)
 local data=I.Profiles[p]
 if not data or I.Locks[p] or R.Sessions[p] or not V.Allow(p,'garden',0.5) then return end
 local pet=I.Find(p,id) if not pet then return end
 local count=0 for _,v in data.Pets do if v.Garden then count+=1 end end
 if not pet.Garden and count>=C.GardenSlots then notify(p,'All four garden plots are full.') return end
 pet.Garden=not pet.Garden
 if pet.Garden and data.Equipped==id then data.Equipped=nil M.Remove(p) end
 renderGarden(p) sync(p)
end)
local function upgrade(p)
 local data=I.Profiles[p]
 if not data or I.Locks[p] or R.Sessions[p] or not V.Allow(p,'upgrade',0.5) then return end
 local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart')
 if not root or not V.Within(root.Position,workspace.FightAPetWorld.ShopCounter.Position,20) then return end
 if data.BackpackLimit>=8 then notify(p,'Backpack is fully upgraded.') return end
 local cost=100*(data.BackpackLimit-2)
 if data.Shards<cost then notify(p,'Backpack upgrade costs '..cost..' shards.') return end
 data.Shards-=cost data.BackpackLimit+=1 notify(p,'Backpack upgraded to '..data.BackpackLimit..' slots!') sync(p)
end
workspace.FightAPetWorld['Egg Incubator'].HatchPrompt.Triggered:Connect(hatch)
workspace.FightAPetWorld.DungeonGate.EnterDungeon.Triggered:Connect(enter)
workspace.FightAPetWorld.ShopCounter.ShopPrompt.Triggered:Connect(upgrade)
for _,plot in workspace.FightAPetWorld.PlayerPlots:GetChildren() do
 plot.Garden.GardenPrompt.Triggered:Connect(function(p)
  if Ranch.GetPlot(p)==plot then remotes.OpenInventory:FireClient(p) else notify(p,'Visit your own numbered garden to manage pets.') end
 end)
end
workspace.FightAPetWorld.MutationStation.ForgePrompt.Triggered:Connect(function(p)
 notify(p,'CRYSTAL FORGE • Mutation and enhancement wing. Collect mutation shards in the wilds.')
end)
local function character(p,char)
 local hum=char:WaitForChild('Humanoid') local root=char:WaitForChild('HumanoidRootPart')
 root.CFrame=CFrame.new(Ranch.SpawnPosition(p)+Vector3.new(0,4,0))
 hum.Died:Connect(function() if R.Sessions[p] then finish(p,'Died') else M.Remove(p) end end)
 task.delay(1,function()
  local data=I.Profiles[p]
  if not data or p.Character~=char or hum.Health<=0 then return end
  local pet=I.Find(p,data.Equipped)
  if pet and not pet.Garden then M.Equip(p,pet,data.Power) end
  sync(p)
 end)
end
local function added(p)
 local slot,reason=Ranch.Assign(p) if not slot then p:Kick(reason) return end
 local ok,err=I.Load(p) if not ok then Ranch.Release(p) p:Kick(err) return end
 if not p.Parent then I.Save(p,true) I.Profiles[p]=nil Ranch.Release(p) return end
 p.CharacterAdded:Connect(function(char) character(p,char) end)
 if p.Character then task.spawn(character,p,p.Character) end
 renderGarden(p) sync(p)
end
Players.PlayerAdded:Connect(added) for _,p in Players:GetPlayers() do task.spawn(added,p) end
Players.PlayerRemoving:Connect(function(p)
 if R.Sessions[p] then R.End(p,'Disconnected') end
 M.Remove(p)
 Ranch.Release(p)
 local untilTime=os.clock()+10 while I.Saving[p] and os.clock()<untilTime do task.wait(0.1) end
 I.Save(p,true) I.Profiles[p]=nil I.Locks[p]=nil V.Times[p]=nil H.Cooldown[p]=nil
end)
local syncClock,gardenClock,saveClock=0,0,0
RunService.Heartbeat:Connect(function(dt)
 dt=math.min(dt,0.1)
 for p in M.Mounts do
  local s=R.Sessions[p]
  M.Step(p,dt,R.Bounds(p),s and (s.State=='Extracting' or s.State=='Dead' or s.State=='Loading'))
  D.Step(p,dt)
 end
 syncClock+=dt gardenClock+=dt saveClock+=dt
 if syncClock>=1 then syncClock=0 for p in I.Profiles do sync(p) end end
 if gardenClock>=C.GardenInterval then
  gardenClock=0 for p,data in I.Profiles do
   if not I.Locks[p] then for _,pet in data.Pets do if pet.Garden then data.Power+=1 end end end
  end
 end
 if saveClock>=45 then saveClock=0 for p in I.Profiles do task.spawn(function() if not I.Locks[p] then local ok=I.Save(p) if not ok then notify(p,'Saving is delayed. Keep playing; we will retry.') end end end) end end
end)
game:BindToClose(function()
 local pending=0
 for p in I.Profiles do pending+=1 task.spawn(function()
  if R.Sessions[p] then R.End(p,'Disconnected') end
  local deadline=os.clock()+15 while I.Saving[p] and os.clock()<deadline do task.wait(0.1) end
  I.Save(p,true) pending-=1
 end) end
 local deadline=os.clock()+25 while pending>0 and os.clock()<deadline do task.wait(0.1) end
end)
print('FightAPet server ready')
