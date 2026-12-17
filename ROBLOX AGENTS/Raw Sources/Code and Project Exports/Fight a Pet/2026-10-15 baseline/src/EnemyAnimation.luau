local Motion=require(game.ReplicatedStorage.Config.EnemyMotion)
local A={}
function A.Start(model)
 local animator=model:FindFirstChildWhichIsA('Animator',true)
 if not animator then
  local controller=model:FindFirstChildWhichIsA('AnimationController',true)
  if not controller then controller=Instance.new('AnimationController',model) end
  animator=Instance.new('Animator',controller)
 end
 local rig={Model=model,Animator=animator,Tracks={},Walking=nil}
 -- Original uploaded tracks cannot load in this experience. User-authorized
 -- replacements are evaluated on the client around each bone's rest axes.
 local motion=Motion.Create(model)
 model:SetAttribute('AnimationMode','Procedural') model:SetAttribute('AnimationFamily',motion.Family)
 model:SetAttribute('AnimationReady',next(motion.Bones)~=nil)
 A.SetWalking(rig,false)
 return rig
end
function A.SetWalking(rig,walking)
 if rig.Walking==walking then return end
 rig.Walking=walking local name=walking and 'walk' or 'idle'
 for key,track in rig.Tracks do if key==name then track:Play(.18) else track:Stop(.18) end end
 rig.Model:SetAttribute('Walking',walking) rig.Model:SetAttribute('AnimationState',walking and '@Walk' or '@Idle')
end
function A.Stop(rig)
 if rig then for _,track in rig.Tracks do track:Stop(0) track:Destroy() end table.clear(rig.Tracks) end
end
return A
