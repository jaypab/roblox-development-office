assert(game:GetService('RunService'):IsStudio(),'Studio only')
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local M=require(game.ServerScriptService.CombatServer.MountManager)
local R=require(game.ServerScriptService.CombatServer.RunSessionManager)
local D=require(game.ServerScriptService.CombatServer.DungeonEngine)
local p=game.Players:GetPlayers()[1]
assert(p and I.Profiles[p] and not R.Sessions[p],'Player must be at ranch')
assert(p:GetAttribute('PersistenceMode')=='Studio session only','Do not run this test against persistent data')
local json=game.HttpService
local backup=json:JSONDecode(json:JSONEncode(I.Profiles[p]))
local originalSave=I.Save
local checks={}
local function check(name,value)
 table.insert(checks,{name=name,passed=value}) assert(value,name)
end
local ok,err=pcall(function()
 local profile=I.Profiles[p]
 local pet=profile.Pets[1] pet.Garden=false
 M.Equip(p,pet,0,Vector3.new(95,0,0))
 local _,s=R.Start(p) D.Enter(p,s)
 -- Keep enemies far away to isolate the failed-save behavior.
 for _,e in s.Enemies do e.Position=Vector3.new(180,e.Height,s.Z+30) e.Model:PivotTo(CFrame.new(e.Position)) e.Hit.Position=e.Position end
 local eggsBefore=#profile.Eggs
 s.Eggs={{Id='save-failure-egg',Stage=1}}
 I.Save=function() return false,'Injected failure' end
 D.Extract(p) task.wait(3.3)
 check('Failed extraction preserves active run',R.Sessions[p]==s and s.State=='Fighting' and not s.Ending)
 check('Failed extraction rolls back banked eggs',#profile.Eggs==eggsBefore and #s.Eggs==1 and not table.find(profile.Transactions,s.Id))
 I.Save=originalSave
 D.Extract(p) task.wait(0.5)
 R.AddShards(p,17) local shards=profile.Shards
 D.Damage(p,999999)
 task.wait(3.1)
 check('Death cancels pending extraction',R.Sessions[p]==nil and #profile.Eggs==eggsBefore and #s.Eggs==0)
 check('Death during extraction retains shards',profile.Shards==shards)
 task.wait(3)
end)
I.Save=originalSave
if R.Sessions[p] then R.End(p,'TestCleanup') end
I.Profiles[p]=backup
local pet=I.Find(p,backup.Equipped)
if pet and p.Character and p.Character:FindFirstChildOfClass('Humanoid').Health>0 then M.Equip(p,pet,backup.Power,Vector3.new(20,0,0)) end
D.Sync(p)
script:SetAttribute('Result',json:JSONEncode({passed=ok,error=not ok and tostring(err) or nil,checks=checks}))
