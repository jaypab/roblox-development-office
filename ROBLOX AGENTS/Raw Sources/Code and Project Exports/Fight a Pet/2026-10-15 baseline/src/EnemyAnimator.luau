local Motion=require(game.ReplicatedStorage.Config.EnemyMotion)
local A={}
function A.Init()
 local root=workspace:WaitForChild('DungeonRuns') local rigs={}
 local tags=Instance.new('ScreenGui') tags.Name='EnemyTags' tags.ResetOnSpawn=false tags.IgnoreGuiInset=true tags.DisplayOrder=2 tags.Parent=game.Players.LocalPlayer:WaitForChild('PlayerGui')
 local function watch(model)
  if not model:IsA('Model') or model:GetAttribute('EnemyTier')==nil or rigs[model] then return end
  local rig=Motion.Create(model) rig.Applied={} rig.Weight=0 rig.Phase=(model:GetAttribute('EnemySlot') or 0)*.37
  rigs[model]=rig
  local label=Instance.new('TextLabel') label.Name=model:GetAttribute('IsBoss') and 'BossTag' or 'EnemyTag'
  label.AnchorPoint=Vector2.new(.5,1) label.Size=UDim2.fromOffset(model:GetAttribute('IsBoss') and 220 or 155,model:GetAttribute('IsBoss') and 48 or 32)
  label.BackgroundColor3=model:GetAttribute('IsBoss') and Color3.fromRGB(108,37,53) or Color3.fromRGB(31,44,47)
  label.BackgroundTransparency=.12 label.TextColor3=Color3.fromRGB(255,238,186) label.Font=Enum.Font.FredokaOne label.TextSize=model:GetAttribute('IsBoss') and 19 or 15 label.TextWrapped=true label.Visible=false label.Parent=tags
  Instance.new('UICorner',label).CornerRadius=UDim.new(0,9)
  local stroke=Instance.new('UIStroke',label) stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border stroke.Thickness=2 stroke.Color=model:GetAttribute('IsBoss') and Color3.fromRGB(255,180,105) or Color3.fromRGB(97,138,135)
  rig.Tag=label
  rig.Added=model.DescendantAdded:Connect(function(b)
   if b:IsA('Bone') or b:IsA('Animation') then
    -- Streaming may deliver bones after the Model. Rebuild without resetting rest transforms.
    local rebuilt=Motion.Create(model) rig.Bones=rebuilt.Bones rig.Order=rebuilt.Order rig.Root=rebuilt.Root rig.Family=rebuilt.Family
   end
  end)
 end
 for _,v in root:GetDescendants() do watch(v) end
 root.DescendantAdded:Connect(watch)
 game:GetService('RunService').PreAnimation:Connect(function()
  for _,rig in rigs do for b,previous in rig.Applied do if b.Parent then b.Transform=previous end end table.clear(rig.Applied) end
 end)
 game:GetService('RunService').PreSimulation:Connect(function(dt)
  for model,rig in rigs do
   if not model:IsDescendantOf(root) then rig.Added:Disconnect() rig.Tag:Destroy() rigs[model]=nil continue end
   local target=model:GetAttribute('Walking') and 1 or 0 rig.Weight+=(target-rig.Weight)*math.min(1,dt*12)
   for name,offset in Motion.Sample(rig,workspace:GetServerTimeNow()+rig.Phase,rig.Weight) do
    local entry=rig.Bones[name]
    if entry and entry.Bone.Parent then local b=entry.Bone local previous=b.Transform rig.Applied[b]=previous b.Transform=previous*entry.Axes:Inverse()*offset*entry.Axes end
   end
   model:SetAttribute('ClientAnimationReady',next(rig.Bones)~=nil)
   model:SetAttribute('ClientAnimationState',target==1 and '@Walk' or '@Idle')
  end
 end)
 game:GetService('RunService').RenderStepped:Connect(function()
  local camera=workspace.CurrentCamera
  for model,rig in rigs do
   local hit=model:FindFirstChild('EnemyHitbox') local serverTag=hit and hit:FindFirstChildWhichIsA('BillboardGui')
   if hit and model:IsDescendantOf(root) then
    local point,visible=camera:WorldToViewportPoint(hit.Position+Vector3.new(0,(serverTag and serverTag.StudsOffset.Y or 4),0))
    rig.Tag.Visible=visible and (camera.CFrame.Position-hit.Position).Magnitude<160
    rig.Tag.Position=UDim2.fromOffset(point.X,point.Y)
    rig.Tag.Text=(model:GetAttribute('IsBoss') and 'BOSS • ' or '')..model.Name..'\n'..tostring(model:GetAttribute('HP') or '')..' HP'
    if serverTag then serverTag.Enabled=false end
   else rig.Tag.Visible=false end
  end
 end)
end
return A
