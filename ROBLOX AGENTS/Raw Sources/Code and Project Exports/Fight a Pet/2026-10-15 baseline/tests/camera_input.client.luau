assert(game:GetService('RunService'):IsStudio())
local U=game.UserInputService local input=U:CreateVirtualInput()
local checks={} local anchor=Vector2.new(500,230)
local camera=workspace.CurrentCamera
local function look() return camera.CFrame.LookVector end
local function check(name,value,detail) table.insert(checks,{name=name,passed=value,detail=detail}) assert(value,name) end
local function delta(x,y) input:SendMouseDelta(Vector2.new(x,y)) task.wait(.12) end
local initial=look() local initialPitch=math.asin(-initial.Y) local initialYaw=math.atan2(-initial.X,-initial.Z)
local ok,err=pcall(function()
 check('Fallback camera active',camera.CameraType==Enum.CameraType.Scriptable)
 input:SendMousePosition(anchor)
 input:SendMouseButton(anchor,Enum.UserInputType.MouseButton2,true) task.wait(.15)
 check('Right drag locks pointer',U.MouseBehavior==Enum.MouseBehavior.LockCurrentPosition)
 local before=look() delta(120,0) local after=look()
 check('Mouse horizontally rotates view',(after-before).Magnitude>.25)
 check('Horizontal orbit preserves pitch',math.abs(after.Y-before.Y)<.002)
 before=look() delta(0,60) after=look()
 check('Mouse vertically rotates view',math.abs(after.Y-before.Y)>.1)
 -- Eight relative moves make a complete revolution without hitting a yaw limit.
 before=look() local opposite
 for i=1,8 do delta((math.pi*2/.006)/8,0) if i==4 then opposite=look() end end
 local flatBefore=Vector3.new(before.X,0,before.Z).Unit
 local flatOpposite=Vector3.new(opposite.X,0,opposite.Z).Unit
 check('Camera can look behind the player',flatBefore:Dot(flatOpposite)<-.99)
 check('Full 360-degree orbit returns to heading',before:Dot(look())>.999)
 delta(0,-2000) check('Camera can look above horizon',look().Y>.8)
 delta(0,4000) check('Camera pitches down without flipping',look().Y<-.9 and look().Y>-.9999)
 local current=look() local currentYaw=math.atan2(-current.X,-current.Z)
 delta(math.atan2(math.sin(currentYaw-initialYaw),math.cos(currentYaw-initialYaw))/.006,(initialPitch-math.asin(-current.Y))/.005)
 check('Heading restored',initial:Dot(look())>.999)
 input:SendMouseButton(anchor,Enum.UserInputType.MouseButton2,false) task.wait(.15)
 check('Release restores cursor',U.MouseBehavior==Enum.MouseBehavior.Default)
 before=look() input:SendMousePosition(anchor+Vector2.new(100,25)) task.wait(.15)
 check('Released pointer does not rotate camera',before:Dot(look())>.9999)
 local player=game.Players.LocalPlayer local root=player.Character.HumanoidRootPart
 local focus=root.Position+Vector3.new(0,1,0)
 local distance=(camera.CFrame.Position-focus).Magnitude
 input:SendPointerAction(anchor,{Wheel=2}) task.wait(.2)
 local zoomed=(camera.CFrame.Position-(root.Position+Vector3.new(0,1,0))).Magnitude
 check('Scroll wheel zooms in',zoomed<distance-1)
 input:SendPointerAction(anchor,{Wheel=-2}) task.wait(.2)
 check('Scroll wheel zooms back out',math.abs((camera.CFrame.Position-(root.Position+Vector3.new(0,1,0))).Magnitude-distance)<.1)
end)
pcall(function() input:SendMouseButton(anchor,Enum.UserInputType.MouseButton2,false) end)
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=checks}))
