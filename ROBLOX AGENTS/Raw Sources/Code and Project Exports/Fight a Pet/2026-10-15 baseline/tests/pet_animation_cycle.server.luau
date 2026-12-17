assert(game:GetService('RunService'):IsStudio())
local M=require(game.ServerScriptService.CombatServer.MountManager)
local p=game.Players:GetPlayers()[1]
while not p or not p.Character or not p.Character:FindFirstChild('HumanoidRootPart') do task.wait(.1) p=game.Players:GetPlayers()[1] end
workspace:SetAttribute('PetAnimationTestDone',false)
for _,species in {'Cat','Bunny','Wolf','Lion','Bear','GRIFFIN','T-Rex','CLASSICDRAGON','Chupacabra'} do
 local ok,m=M.Equip(p,{Id='animation-test',Species=species,Rarity='Common'},0)
 assert(ok,m)
 for _,phase in {'Idle','Walk','ReturnedIdle'} do
  m.Model:SetAttribute('AnimationTestPhase',phase)
  m.Model:SetAttribute('Walking',phase=='Walk')
  if m.Tracks.Walk then if phase=='Walk' then m.Tracks.Walk:Play(.2) else m.Tracks.Walk:Stop(.2) end end
  task.wait(2)
 end
end
workspace:SetAttribute('PetAnimationTestDone',true)
