local root=script.Parent
local H=require(root.CombatClient.DungeonHUDController).Init()
local I=require(root.HubClient.InventoryUIController) I.Init(H)
local A=require(root.HubClient.HatchingAnimations)
require(root.CombatClient.PetMountClient).Init()
require(root.CombatClient.RadialFXRenderer).Init()
require(root.CombatClient.WorldAtmosphere).Init()
require(root.CombatClient.EnemyAnimator).Init()
local r=game.ReplicatedStorage:WaitForChild('Remotes')
H.Extract.Activated:Connect(function() r.RequestExtract:FireServer() end)
H.Hatch.Activated:Connect(function() r.HatchEgg:FireServer() end)
H.Next.Activated:Connect(function() r.NextStage:FireServer() end)
H.Dismount.Activated:Connect(function() r.Dismount:FireServer() end)
r.StateChanged.OnClientEvent:Connect(function(s) H.Update(s) I.Update(s) end)
r.Notice.OnClientEvent:Connect(H.Message)
r.HatchResult.OnClientEvent:Connect(function(pet) A.Play(pet,H,I) end)
r.PetDamaged.OnClientEvent:Connect(function(hp,max)
 if H.State and H.State.Pet then H.State.Pet.HP=hp H.State.Pet.MaxHP=max H.Update(H.State) end
end)
r.RunEnded.OnClientEvent:Connect(function(summary)
 if summary.Reason=='Died' then
  local shade=H.New('Frame',H.Root,{Name='DeathOverlay',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(25,23,37),BackgroundTransparency=0.08,ZIndex=50})
  local title=H.Text(shade,'YOU DIED..',60,UDim2.new(0.1,0,0.35,0),UDim2.new(0.8,0,0,90)) title.TextColor3=Color3.fromRGB(255,131,139)
  local sub=H.Text(shade,string.format('%d unhatched eggs lost\n%d shards retained',summary.LostEggs,summary.Shards),26,UDim2.new(0.1,0,0.52,0),UDim2.new(0.8,0,0,100)) sub.TextColor3=Color3.fromRGB(255,242,213)
  task.delay(3.5,function() shade:Destroy() end)
 else H.Message(string.format('SAFE RETURN! %d eggs banked • %d shards kept',summary.Eggs,summary.Shards)) end
end)
game:GetService('RunService').RenderStepped:Connect(function()
 local run=H.State and H.State.Run
 if run and run.State=='Extracting' then H.Extract.Text=string.format('RETURNING... %.1fs',math.max(0,(run.ExtractAt or 0)-workspace:GetServerTimeNow())) else H.Extract.Text='RETURN TO RANCH' end
end)
r.RequestState:FireServer()
print('FightAPet client ready')
