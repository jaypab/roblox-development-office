local P=game.Players.LocalPlayer
local F={}
function F.Init()
 local ring=Instance.new('Folder',workspace) ring.Name='LocalAttackRadius' local parts={}
 for i=1,48 do
  local p=Instance.new('Part') p.Name='RingSegment' p.Anchored=true p.CanCollide=false p.CanQuery=false p.CanTouch=false p.Material=Enum.Material.Neon p.Color=Color3.fromRGB(139,255,197) p.Transparency=1 p.Parent=ring parts[i]=p
 end
 game:GetService('RunService').RenderStepped:Connect(function()
  local mounts=workspace:FindFirstChild('Mounts') local m=mounts and mounts:FindFirstChild('Mount_'..P.UserId)
  local root=m and m:FindFirstChild('MountRoot') local radius=m and m:GetAttribute('Radius') or 13
  for i,p in parts do
   if root then
    local a=(i-1)/#parts*math.pi*2 local pos=Vector3.new(root.Position.X+math.cos(a)*radius,0.16,root.Position.Z+math.sin(a)*radius)
    p.Size=Vector3.new(0.2,0.12,2*math.pi*radius/#parts+0.05)
    p.CFrame=CFrame.new(pos)*CFrame.Angles(0,-a,0) p.Transparency=if P:GetAttribute('InRun') then 0.2 else 0.65
   else p.Transparency=1 end
  end
 end)
 game.ReplicatedStorage.Remotes.CombatPulse.OnClientEvent:Connect(function()
  for _,p in parts do p.Color=Color3.new(1,1,1) end
  task.delay(0.15,function() for _,p in parts do p.Color=Color3.fromRGB(139,255,197) end end)
 end)
end
return F
