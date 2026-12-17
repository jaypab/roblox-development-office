assert(game:GetService('RunService'):IsStudio())
local N=require(game.ServerScriptService.CombatServer.EnemyNavigation)
local checks={} local folder=Instance.new('Folder',workspace) folder.Name='EnemyNavigationTest'
local function check(name,ok) table.insert(checks,{name=name,passed=ok}) assert(ok,name) end
local ok,err=pcall(function()
 local floor=Instance.new('Part',folder) floor.Anchored=true floor.Size=Vector3.new(100,2,100) floor.Position=Vector3.new(6000,-1,0)
 local wall=Instance.new('Part',folder) wall.Anchored=true wall.Size=Vector3.new(4,16,32) wall.Position=Vector3.new(6000,8,0)
 local model=Instance.new('Model',folder)
 local part=Instance.new('Part',model) part.Anchored=true part.CanQuery=false part.CanCollide=false part.Transparency=1
 local e={Model=model,HP=100,Position=Vector3.new(5980,2,0)}
 task.wait(2)
 local direction=N.Direction(e,Vector3.new(6020,2,0),folder,.1)
 check('Blocked enemy waits for navigation path',direction==Vector3.zero and e.PathPending and e.Blocked)
 local deadline=os.clock()+10 while e.PathPending and os.clock()<deadline do task.wait(.1) end
 check('Pathfinding computes route around stone obstacle',e.Waypoints~=nil and #e.Waypoints>2)
 direction=N.Direction(e,Vector3.new(6020,2,0),folder,.1)
 check('Enemy follows an off-axis waypoint',direction.Magnitude>.9 and math.abs(direction.Z)>.1)
 e.Position=Vector3.new(6020,2,0)
 check('Close enemy returns to idle',N.Direction(e,Vector3.new(6022,2,0),folder,.1)==Vector3.zero)
end)
folder:Destroy()
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=checks}))
