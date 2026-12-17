local I=require(game.ServerScriptService.HubServer.InventoryManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local Ranch=require(game.ServerScriptService.HubServer.RanchManager)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local p=game.Players:GetPlayers()[1]
assert(not R.Sessions[p])
assert(M.Equip(p,{Id='lighting-test',Species='Chupacabra',Rarity='Epic'},0))
local ok,s=R.Start(p) assert(ok) D.Enter(p,s)
for _,stage in {5,6,10} do
 for _,e in s.Enemies do if e.Model.Parent then e.Model:Destroy() end end
 s.Stage=stage M.Teleport(p,Vector3.new(s.LaneX,0,C.StageStart(stage)+10)) D.SpawnStage(p,s)
 for _,e in s.Enemies do e.HP=0 e.Model:Destroy() end s.MobCount=0 D.Clear(p,s)
 task.wait(2.1)
end
script:SetAttribute('ServerLightingUnchanged',math.abs(game.Lighting.ClockTime-14)<.05)
R.End(p,'Disconnected')
local pet=I.Find(p,I.Profiles[p].Equipped)
if pet then M.Equip(p,pet,I.Profiles[p].Power,Ranch.SpawnPosition(p)) end D.Sync(p)
