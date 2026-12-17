local scripts=DATA_PLACEHOLDER
local function path(p)
 local obj=game
 for n in p:gmatch('[^.]+') do
  local child=obj:FindFirstChild(n)
  if not child then child=Instance.new('Folder') child.Name=n child.Parent=obj end obj=child
 end
 return obj
end
local count=0
for _,d in scripts do
 local parent=path(d.parent) local obj=parent:FindFirstChild(d.name)
 if not obj then obj=Instance.new(d.class) obj.Name=d.name obj.Parent=parent end
 obj.Source=d.source count+=1
end
local remotes=path('ReplicatedStorage.Remotes')
for _,n in {'RequestExtract','CollectEgg','PetDamaged','RunEnded','HatchEgg','EquipPet','MountInput','RequestState','StateChanged','Notice','HatchResult','CombatPulse','EnterDungeon','NextStage','Dismount','SetGarden','OpenInventory'} do
 if not remotes:FindFirstChild(n) then local r=Instance.new('RemoteEvent') r.Name=n r.Parent=remotes end
end
path('ReplicatedStorage.Assets.VFX')
local eggs=path('ReplicatedStorage.Assets.EggModels')
if not eggs:FindFirstChild('UnhatchedEgg') then
 local p=Instance.new('Part') p.Name='UnhatchedEgg' p.Shape=Enum.PartType.Ball p.Size=Vector3.new(3,4,3) p.Anchored=true p.Color=Color3.fromRGB(255,226,143) p.Parent=eggs
end
return {installed=count}
