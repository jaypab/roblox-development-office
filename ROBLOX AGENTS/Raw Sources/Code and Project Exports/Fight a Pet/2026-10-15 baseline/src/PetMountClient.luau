local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local Run=game:GetService('RunService')
local P={}
function P.Init()
 require(script.Parent.PetAnimator).Init()
 local player=Players.LocalPlayer
 local remotes=game.ReplicatedStorage.Remotes local elapsed=0
 local module=player:WaitForChild('PlayerScripts'):FindFirstChild('PlayerModule')
 local controls=module and require(module):GetControls()
 local stick=Vector2.zero local touchStick=Vector2.zero local moveTouch,lookTouch
 local yaw,pitch,distance=math.rad(145),math.rad(32),25
 local dragging=false local lookStick=Vector2.zero
 local lastLookPosition,savedMouseBehavior
 local function rotate(delta)
  yaw=(yaw-delta.X*.006)%(math.pi*2)
  pitch=math.clamp(pitch+delta.Y*.005,math.rad(-70),math.rad(80))
 end
 local function stopDragging()
  if dragging then UIS.MouseBehavior=savedMouseBehavior or Enum.MouseBehavior.Default end
  dragging=false savedMouseBehavior=nil
 end
 local function nativeCamera()
  stopDragging()
  local camera=workspace.CurrentCamera camera.CameraType=Enum.CameraType.Custom
  local hum=player.Character and player.Character:FindFirstChildOfClass('Humanoid')
  if hum then camera.CameraSubject=hum end
 end
 if controls then nativeCamera() end
 local gui=Instance.new('ScreenGui',player.PlayerGui) gui.Name='MountControls' gui.ResetOnSpawn=false gui.DisplayOrder=4
 local pad=Instance.new('Frame',gui) pad.Name='TouchStick' pad.Size=UDim2.fromOffset(120,120) pad.Position=UDim2.new(0,35,1,-155) pad.BackgroundColor3=Color3.fromRGB(30,43,58) pad.BackgroundTransparency=0.55 pad.Visible=UIS.TouchEnabled and not controls
 local defaultSticks={}
 local function watchDefaultStick(object)
  if not object:IsA('GuiObject') or (object.Name~='DynamicThumbstickFrame' and object.Name~='ThumbstickFrame') then return end
  defaultSticks[object]=true
  if not controls then object.Visible=false end
  object:GetPropertyChangedSignal('Visible'):Connect(function()
   if not controls and object.Visible then object.Visible=false end
  end)
  object.Destroying:Once(function() defaultSticks[object]=nil end)
 end
 for _,object in player.PlayerGui:GetDescendants() do watchDefaultStick(object) end
 player.PlayerGui.DescendantAdded:Connect(watchDefaultStick)
 local function adoptControls(child)
  if controls or child.Name~='PlayerModule' or not child:IsA('ModuleScript') then return end
  task.spawn(function()
   local ok,result=pcall(function() return require(child):GetControls() end)
   if not ok or not result then return end
   controls=result pad.Visible=false touchStick=Vector2.zero moveTouch=nil
   for object in defaultSticks do object.Visible=UIS.TouchEnabled end
   nativeCamera()
  end)
 end
 player.PlayerScripts.ChildAdded:Connect(adoptControls)
 local lateModule=player.PlayerScripts:FindFirstChild('PlayerModule')
 if lateModule then adoptControls(lateModule) end
 Instance.new('UICorner',pad).CornerRadius=UDim.new(1,0)
 local knob=Instance.new('Frame',pad) knob.Size=UDim2.fromOffset(45,45) knob.AnchorPoint=Vector2.new(0.5,0.5) knob.Position=UDim2.fromScale(0.5,0.5) knob.BackgroundColor3=Color3.fromRGB(190,244,215) knob.BackgroundTransparency=0.2 Instance.new('UICorner',knob).CornerRadius=UDim.new(1,0)
 local function touchMove(pos)
  local center=pad.AbsolutePosition+pad.AbsoluteSize/2 local delta=Vector2.new(pos.X,pos.Y)-center
  touchStick=if delta.Magnitude>42 then delta.Unit else delta/42
  knob.Position=UDim2.new(0.5,touchStick.X*42,0.5,touchStick.Y*42)
 end
 pad.InputBegan:Connect(function(input) if input.UserInputType==Enum.UserInputType.Touch then moveTouch=input touchMove(input.Position) end end)
 local function layoutPad() pad.Position=UDim2.new(0,25,1,workspace.CurrentCamera.ViewportSize.X<workspace.CurrentCamera.ViewportSize.Y and -245 or -145) end
 layoutPad() workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(layoutPad)
 UIS.InputBegan:Connect(function(input,processed)
  if processed then return end
  if input.UserInputType==Enum.UserInputType.MouseButton2 and not controls then
   dragging=true savedMouseBehavior=UIS.MouseBehavior
   UIS.MouseBehavior=Enum.MouseBehavior.LockCurrentPosition
  elseif input.UserInputType==Enum.UserInputType.Touch and not controls and not lookTouch and input~=moveTouch and input.Position.X>workspace.CurrentCamera.ViewportSize.X/2 then
   lookTouch=input lastLookPosition=Vector2.new(input.Position.X,input.Position.Y)
  elseif input.KeyCode==Enum.KeyCode.Space and not player:GetAttribute('Mounted') then local h=player.Character and player.Character:FindFirstChildOfClass('Humanoid') if h then h.Jump=true end end
 end)
 UIS.InputChanged:Connect(function(input,processed)
  if input==moveTouch then touchMove(input.Position)
  elseif input==lookTouch then
   local position=Vector2.new(input.Position.X,input.Position.Y)
   rotate(position-lastLookPosition) lastLookPosition=position
  elseif input.KeyCode==Enum.KeyCode.Thumbstick1 then stick=Vector2.new(input.Position.X,-input.Position.Y)
  elseif input.KeyCode==Enum.KeyCode.Thumbstick2 then lookStick=Vector2.new(input.Position.X,-input.Position.Y)
  elseif input.UserInputType==Enum.UserInputType.MouseMovement and dragging and not controls then
   local delta=Vector2.new(input.Delta.X,input.Delta.Y)
   rotate(delta)
  elseif input.UserInputType==Enum.UserInputType.MouseWheel and not processed and not controls then distance=math.clamp(distance-input.Position.Z*2,12,50) end
 end)
 UIS.InputEnded:Connect(function(input)
  if input==moveTouch then moveTouch=nil touchStick=Vector2.zero knob.Position=UDim2.fromScale(0.5,0.5) end
  if input==lookTouch then lookTouch=nil lastLookPosition=nil end
  if input.UserInputType==Enum.UserInputType.MouseButton2 then stopDragging() end
  if input.KeyCode==Enum.KeyCode.Thumbstick2 then lookStick=Vector2.zero end
 end)
 UIS.WindowFocusReleased:Connect(function()
  stopDragging() lookTouch=nil lastLookPosition=nil moveTouch=nil touchStick=Vector2.zero stick=Vector2.zero lookStick=Vector2.zero
  knob.Position=UDim2.fromScale(.5,.5)
 end)
 Run.RenderStepped:Connect(function(dt)
  local char=player.Character local root=char and char:FindFirstChild('HumanoidRootPart') local hum=char and char:FindFirstChildOfClass('Humanoid')
  if not root or not hum then return end
  if not controls then
   if dragging and not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then stopDragging() end
   if dragging and UIS.MouseBehavior~=Enum.MouseBehavior.LockCurrentPosition then UIS.MouseBehavior=Enum.MouseBehavior.LockCurrentPosition end
   if lookStick.Magnitude>.15 then rotate(lookStick*dt*400) end
   local focus=root.Position+Vector3.new(0,1,0) local offset=Vector3.new(math.sin(yaw)*math.cos(pitch),math.sin(pitch),math.cos(yaw)*math.cos(pitch))*distance
   workspace.CurrentCamera.CameraType=Enum.CameraType.Scriptable workspace.CurrentCamera.CFrame=CFrame.lookAt(focus+offset,focus)
  end
  local v=Vector3.zero
  if controls then v=controls:GetMoveVector() else
   local x,z=0,0
   if not UIS:GetFocusedTextBox() then
    x=(UIS:IsKeyDown(Enum.KeyCode.D) and 1 or 0)-(UIS:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
    z=(UIS:IsKeyDown(Enum.KeyCode.S) and 1 or 0)-(UIS:IsKeyDown(Enum.KeyCode.W) and 1 or 0)
   end
   v=Vector3.new(x+stick.X+touchStick.X,0,z+stick.Y+touchStick.Y) if v.Magnitude>1 then v=v.Unit end
  end
  local cam=workspace.CurrentCamera.CFrame
  local forward=Vector3.new(cam.LookVector.X,0,cam.LookVector.Z)
  if forward.Magnitude<0.01 then forward=Vector3.new(0,0,-1) else forward=forward.Unit end
  local right=Vector3.new(-forward.Z,0,forward.X)
  local dir=right*v.X-forward*v.Z
  if player:GetAttribute('Mounted') then
   elapsed+=dt if elapsed>=0.06 then elapsed=0 remotes.MountInput:FireServer(dir) end
  elseif not controls then hum:Move(dir,false) end
 end)
end
return P
