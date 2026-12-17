local R=require(game.ReplicatedStorage.Config.RarityConfig)
local Remotes=game.ReplicatedStorage.Remotes
local I={Selected=nil}
function I.Preview(parent,pet,H)
 local v=H.New('ViewportFrame',parent,{Name='PetPreview',BackgroundTransparency=1,Size=UDim2.new(1,0,1,-50),Position=UDim2.fromOffset(0,4),Ambient=Color3.fromRGB(180,180,180),LightColor=Color3.new(1,1,1)})
 local world=Instance.new('WorldModel',v) local template=game.ReplicatedStorage.Assets.PetModels:FindFirstChild(pet.Species) if not template then return end
 local model=template:Clone() model:PivotTo(CFrame.new()) model.Parent=world
 local cf,sz=model:GetBoundingBox() local d=math.max(sz.X,sz.Y,sz.Z)*1.25
 local camera=Instance.new('Camera',v) camera.CFrame=CFrame.lookAt(cf.Position+Vector3.new(d,d*0.55,-d),cf.Position) camera.FieldOfView=38 v.CurrentCamera=camera
end
function I.Init(H)
 I.H=H
 local panel=H.New('Frame',H.Root,{Name='PetInventory',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0.94,0,0.92,0),Visible=false,ZIndex=5}) H.Style(panel,Color3.fromRGB(244,237,213),22) I.Panel=panel
 H.New('UISizeConstraint',panel,{MaxSize=Vector2.new(780,470)})
 H.Text(panel,'YOUR COMPANIONS',28,UDim2.fromOffset(22,12),UDim2.new(1,-90,0,40))
 H.Button(panel,'Close','×',UDim2.new(1,-72,0,12),UDim2.fromOffset(58,58),Color3.fromRGB(255,145,145)).Activated:Connect(function() panel.Visible=false end)
 I.Info=H.Text(panel,'Pick a pet to ride or send to your garden.',17,UDim2.fromOffset(20,57),UDim2.new(1,-40,0,30))
 local scroll=H.New('ScrollingFrame',panel,{Name='PetGrid',Position=UDim2.fromOffset(20,98),Size=UDim2.new(1,-40,1,-192),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=6,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()}) I.Scroll=scroll
 H.New('UIGridLayout',scroll,{CellSize=UDim2.fromOffset(150,155),CellPadding=UDim2.fromOffset(13,13),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center})
 I.Equip=H.Button(panel,'EquipMount','EQUIP AS MOUNT',UDim2.new(0.03,0,1,-76),UDim2.new(0.46,0,0,58),Color3.fromRGB(115,226,159))
 I.Garden=H.Button(panel,'SendGarden','SEND TO GARDEN',UDim2.new(0.51,0,1,-76),UDim2.new(0.46,0,0,58),Color3.fromRGB(145,208,249))
 I.Equip.Activated:Connect(function() if I.Selected then Remotes.EquipPet:FireServer(I.Selected) end end)
 I.Garden.Activated:Connect(function() if I.Selected then Remotes.SetGarden:FireServer(I.Selected) end end)
 H.Inventory.Activated:Connect(function() panel.Visible=not panel.Visible end)
 Remotes.OpenInventory.OnClientEvent:Connect(function() panel.Visible=true end)
end
function I.Update(state)
 local p=state.Profile if not p then return end
 local stamp={} for _,pet in p.Pets do table.insert(stamp,pet.Id..tostring(pet.Garden)) end local key=table.concat(stamp)..tostring(p.Equipped)
 if I.Key==key then return end I.Key=key
 local selected
 for _,pet in p.Pets do if pet.Id==I.Selected then selected=pet break end end
 if selected then
  I.Info.Text=selected.Species..' • '..selected.Rarity
  I.Garden.Text=if selected.Garden then 'RECALL FROM GARDEN' else 'SEND TO GARDEN'
 else
  I.Selected=nil I.Info.Text='Pick a pet to ride or send to your garden.' I.Garden.Text='SEND TO GARDEN'
 end
 for _,v in I.Scroll:GetChildren() do if v:IsA('GuiObject') then v:Destroy() end end
 for n,pet in p.Pets do
  local b=I.H.Button(I.Scroll,pet.Id,'',UDim2.new(),UDim2.fromOffset(150,155),R.Get(pet.Rarity).Color) b.LayoutOrder=n
  I.Preview(b,pet,I.H)
  I.H.Text(b,pet.Species,18,UDim2.new(0,3,1,-48),UDim2.new(1,-6,0,23))
  I.H.Text(b,if pet.Garden then 'IN GARDEN' elseif p.Equipped==pet.Id then 'EQUIPPED' else string.upper(pet.Rarity),13,UDim2.new(0,3,1,-24),UDim2.new(1,-6,0,20))
  b.Activated:Connect(function()
   I.Selected=pet.Id I.Info.Text=pet.Species..' • '..pet.Rarity I.Garden.Text=if pet.Garden then 'RECALL FROM GARDEN' else 'SEND TO GARDEN'
  end)
 end
end
return I
