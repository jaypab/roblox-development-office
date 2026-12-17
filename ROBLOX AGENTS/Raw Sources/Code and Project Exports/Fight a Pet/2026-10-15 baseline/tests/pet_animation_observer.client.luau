local Profiles=require(game.ReplicatedStorage.Config.PetAnimationConfig)
local results={}
local current,phase
local ok,err=pcall(function()
 local untilTime=os.clock()+90
 while os.clock()<untilTime and not workspace:GetAttribute('PetAnimationTestDone') do
  local model=workspace.Mounts:GetChildren()[1]
  local nextPhase=model and model:GetAttribute('AnimationTestPhase')
  if model and nextPhase and (model~=current or phase~=nextPhase) then
   current=model phase=nextPhase
   local species=model:GetAttribute('AnimationProfile')
   local p=Profiles[species]
   local missing={}
   local names={p.Body,p.Head}
   for _,leg in p.Legs or {} do table.insert(names,leg[1]) table.insert(names,leg[2]) end
   for _,name in p.Tail or {} do table.insert(names,name) end
   for _,name in p.Wings or {} do table.insert(names,name) end
   for _,name in names do if not model:FindFirstChild(name,true) then table.insert(missing,name) end end
   task.wait(.45)
   local name=if phase=='Walk' and p.Legs then p.Legs[1][1] else p.Head
   local bone=model:FindFirstChild(name,true)
   local first=bone.Transform
   local angle=0
   for _=1,4 do
    task.wait(.1)
    local _,sample=(first:Inverse()*bone.Transform):ToAxisAngle()
    angle=math.max(angle,sample)
   end
   local externalLength
   if phase=='Walk' and p.ExternalWalk then
    for _,t in model:FindFirstChildWhichIsA('Animator',true):GetPlayingAnimationTracks() do externalLength=t.Length end
   end
   table.insert(results,{species=species,phase=phase,bone=name,changeDegrees=math.deg(angle),missingBones=missing,externalWalkLength=externalLength,passed=#missing==0 and (angle>.0001 or (externalLength or 0)>0)})
   script:SetAttribute('Result',game.HttpService:JSONEncode({checks=results,running=true}))
  end
  task.wait(.05)
 end
end)
local allPassed=ok and #results==27
for _,result in results do allPassed=allPassed and result.passed end
script:SetAttribute('Result',game.HttpService:JSONEncode({checks=results,passed=allPassed,error=if ok then nil else tostring(err)}))
