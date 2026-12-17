local root=workspace:WaitForChild('DungeonRuns')
local folder=Instance.new('Folder',root) folder.Name='ClientEnemyAnimationFixtures'
local models={} local checks={}
local function check(name,value,detail) table.insert(checks,{name=name,passed=value,detail=detail}) assert(value,name) end
local ok,err=pcall(function()
 local pack=game.ReplicatedStorage['animal pack'].Normal
 for _,template in pack:GetDescendants() do
  if template:IsA('Model') and template:FindFirstChildWhichIsA('BasePart',true) then
   local m=template:Clone()
   for _,p in m:GetDescendants() do if p:IsA('BasePart') then p.Anchored=true p.CanCollide=false p.Transparency=1 end end
   m:PivotTo(CFrame.new(0,2000,0)) m:SetAttribute('EnemyTier',1) m:SetAttribute('EnemySlot',#models+1) m:SetAttribute('Walking',false)
   m.Parent=folder table.insert(models,m)
   if #models%8==0 then task.wait() end
  end
 end
 task.wait(.4)
 local function sample(m) local a={} for _,b in m:GetDescendants() do if b:IsA('Bone') then a[b]=b.Transform end end return a end
 local function differs(a) for b,cf in a do if b.Transform~=cf then return true end end return false end
 local samples={} for _,m in models do samples[m]=sample(m) end
 task.wait(.18)
 for _,m in models do check(m.Name..' Idle moves bones',m:GetAttribute('ClientAnimationReady') and m:GetAttribute('ClientAnimationState')=='@Idle' and differs(samples[m])) m:SetAttribute('Walking',true) end
 task.wait(.4)
 for _,m in models do samples[m]=sample(m) end task.wait(.18)
 for _,m in models do check(m.Name..' Walk moves bones',m:GetAttribute('ClientAnimationState')=='@Walk' and differs(samples[m])) m:SetAttribute('Walking',false) end
 task.wait(.4)
 for _,m in models do samples[m]=sample(m) end task.wait(.18)
 for _,m in models do check(m.Name..' returns to Idle',m:GetAttribute('ClientAnimationState')=='@Idle' and differs(samples[m])) end
end)
folder:Destroy()
script:SetAttribute('Result',game.HttpService:JSONEncode({passed=ok,error=if ok then nil else tostring(err),models=#models,checks=checks}))
