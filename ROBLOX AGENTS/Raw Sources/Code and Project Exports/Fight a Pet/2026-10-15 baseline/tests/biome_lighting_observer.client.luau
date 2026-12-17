local C=require(game.ReplicatedStorage.Config.StageConfig)
local Lighting=game:GetService('Lighting')
local results,seen={},{}
game.ReplicatedStorage.Remotes.StateChanged.OnClientEvent:Connect(function(state)
 local stage=state.Run and state.Run.Stage
 if not stage or (stage~=5 and stage~=6 and stage~=10) or seen[stage] then return end
 seen[stage]=true
 task.delay(1.3,function()
  local p=C.GetStage(stage).Lighting
  local tint=Lighting.FightAPetColor.TintColor
  local matches=math.abs(Lighting.ClockTime-p.ClockTime)<.05 and math.abs(Lighting.FightAPetAtmosphere.Haze-p.Haze)<.05 and (Vector3.new(tint.R,tint.G,tint.B)-Vector3.new(p.Tint.R,p.Tint.G,p.Tint.B)).Magnitude<.01
  table.insert(results,{stage=stage,clock=Lighting.ClockTime,haze=Lighting.FightAPetAtmosphere.Haze,passed=matches})
  local all=#results==3 for _,v in results do all=all and v.passed end
  script:SetAttribute('Result',game.HttpService:JSONEncode({passed=all,checks=results}))
 end)
end)
