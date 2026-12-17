local Pathfinding=game:GetService('PathfindingService')
local N={}
function N.Direction(enemy,target,room,dt)
 local flat=Vector3.new(target.X-enemy.Position.X,0,target.Z-enemy.Position.Z)
 if flat.Magnitude<=5 then return Vector3.zero end
 enemy.NavClock=(enemy.NavClock or 0)-dt
 if enemy.NavClock<=0 and not enemy.PathPending then
  enemy.NavClock=1.2
  local ray=RaycastParams.new() ray.FilterType=Enum.RaycastFilterType.Include ray.FilterDescendantsInstances={room} ray.RespectCanCollide=true
  local origin=Vector3.new(enemy.Position.X,2,enemy.Position.Z)
  local hit=workspace:Raycast(origin,flat,ray)
  enemy.Blocked=hit~=nil
  if hit then
   enemy.PathPending=true
   task.spawn(function()
    local path=Pathfinding:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,WaypointSpacing=5})
    local ok=pcall(function() path:ComputeAsync(origin,Vector3.new(target.X,2,target.Z)) end)
    if enemy.Model.Parent and enemy.HP>0 then
     enemy.Waypoints=if ok and path.Status==Enum.PathStatus.Success then path:GetWaypoints() else nil
     enemy.Waypoint=2
    end
    path:Destroy() enemy.PathPending=false
   end)
  else enemy.Waypoints=nil end
 end
 local way=enemy.Waypoints and enemy.Waypoints[enemy.Waypoint]
 if enemy.Blocked and not way then return Vector3.zero end
 if way then
  flat=Vector3.new(way.Position.X-enemy.Position.X,0,way.Position.Z-enemy.Position.Z)
  if flat.Magnitude<3 then enemy.Waypoint+=1 end
 end
 return if flat.Magnitude>.1 then flat.Unit else Vector3.zero
end
return N
