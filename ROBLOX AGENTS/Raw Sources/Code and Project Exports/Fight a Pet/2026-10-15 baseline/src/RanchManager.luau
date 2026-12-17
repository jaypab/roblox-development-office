local C=require(game.ReplicatedStorage.Config.StageConfig)
local R={Assignments={},Owners={}}
local function plots() return workspace.FightAPetWorld.PlayerPlots end
local function refresh(index,player)
 local plot=plots()['Plot'..index]
 plot:SetAttribute('OwnerUserId',player and player.UserId or 0)
 plot:SetAttribute('OwnerName',player and player.DisplayName or '')
 plot.Spawn:SetAttribute('OwnerUserId',player and player.UserId or 0)
 for _,text in plot.OwnerSign:GetDescendants() do if text:IsA('TextLabel') then
  text.Text=string.format('GARDEN %02d\n%s',index,player and player.DisplayName or 'AVAILABLE')
 end end
end
function R.Init()
 for i=1,C.ServerSize do refresh(i,nil) end
end
function R.Assign(player)
 if R.Assignments[player] then return R.Assignments[player] end
 for i=1,C.ServerSize do if not R.Owners[i] then
  R.Owners[i]=player R.Assignments[player]=i
  player:SetAttribute('RanchPlotIndex',i)
  player.RespawnLocation=plots()['Plot'..i].Spawn
  refresh(i,player)
  return i
 end end
 return nil,'This ranch is full (8 players). Please join another server.'
end
function R.GetPlot(player)
 local index=R.Assignments[player]
 return index and plots()['Plot'..index]
end
function R.SpawnPosition(player)
 local plot=R.GetPlot(player)
 return plot and plot.Spawn.Position or Vector3.new(0,1,0)
end
function R.RenderGarden(player,profile)
 local root=workspace:FindFirstChild('GardenPets')
 if not root then root=Instance.new('Folder',workspace) root.Name='GardenPets' end
 local old=root:FindFirstChild(tostring(player.UserId)) if old then old:Destroy() end
 local plot=R.GetPlot(player) if not plot then return end
 local folder=Instance.new('Folder') folder.Name=tostring(player.UserId) folder:SetAttribute('PlotIndex',R.Assignments[player])
 local n=0
 for _,pet in profile.Pets do if pet.Garden then
  n+=1 if n>C.GardenSlots then break end
  local template=game.ReplicatedStorage.Assets.PetModels:FindFirstChild(pet.Species)
  if template then
   local model=template:Clone() model.Name=pet.Species model:ScaleTo(model:GetScale()*.65)
   model:SetAttribute('OwnerUserId',player.UserId)
   local _,size=model:GetBoundingBox()
   local bed=plot.PetBeds['Bed'..n]
   model:PivotTo(CFrame.new(bed.Position.X,bed.Position.Y+bed.Size.Y/2+size.Y/2,bed.Position.Z))
   model.Parent=folder
  end
 end end
 folder.Parent=root
end
function R.Release(player)
 local index=R.Assignments[player]
 if not index then return end
 local root=workspace:FindFirstChild('GardenPets')
 local folder=root and root:FindFirstChild(tostring(player.UserId)) if folder then folder:Destroy() end
 R.Assignments[player]=nil R.Owners[index]=nil
 player.RespawnLocation=nil player:SetAttribute('RanchPlotIndex',nil)
 refresh(index,nil)
end
return R
