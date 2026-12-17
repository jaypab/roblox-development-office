local Players=game:GetService('Players')
local Tween=game:GetService('TweenService')
local UI=require(game.ReplicatedStorage.Config.UIConfig)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local H={State=nil}
function H.New(class,parent,props)
 local o=Instance.new(class) for k,v in props do o[k]=v end o.Parent=parent return o
end
function H.Style(o,color,radius)
 o.BackgroundColor3=Color3.new(1,1,1) o.BorderSizePixel=0
 H.New('UICorner',o,{CornerRadius=UDim.new(0,radius or 18)})
 H.New('UIStroke',o,{Color=UI.Ink,Thickness=3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
 H.New('UIGradient',o,{Color=ColorSequence.new(color:Lerp(Color3.new(1,1,1),0.25),color),Rotation=90})
end
function H.Text(parent,text,size,pos,dim)
 return H.New('TextLabel',parent,{BackgroundTransparency=1,Text=text,TextColor3=UI.Ink,Font=Enum.Font.FredokaOne,TextSize=size,Position=pos,Size=dim,TextWrapped=true})
end
function H.Button(parent,name,text,pos,size,color)
 -- Preserve a 44px touch target even at the smallest supported UI scale (0.7).
 size=UDim2.new(size.X.Scale,if size.X.Scale==0 then math.max(64,size.X.Offset) else size.X.Offset,size.Y.Scale,math.max(64,size.Y.Offset))
 local b=H.New('TextButton',parent,{Name=name,Text=text,Position=pos,Size=size,Font=Enum.Font.FredokaOne,TextSize=22,TextColor3=UI.Ink,AutoButtonColor=true})
 H.Style(b,color or UI.Green,18) return b
end
function H.Icon(parent,name,id,pos,size)
 return H.New('ImageLabel',parent,{Name=name,BackgroundTransparency=1,Image=id,Position=pos,Size=UDim2.fromOffset(size,size),ScaleType=Enum.ScaleType.Fit})
end
function H.Init()
 local p=Players.LocalPlayer local gui=H.New('ScreenGui',p:WaitForChild('PlayerGui'),{Name='DungeonHUD',ResetOnSpawn=false,IgnoreGuiInset=false,ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=10}) H.Gui=gui
 local root=H.New('Frame',gui,{Name='ResponsiveRoot',BackgroundTransparency=1,Size=UDim2.fromScale(1,1)}) H.Root=root
 local scale=H.New('UIScale',root,{Scale=1})
 local function resize()
  local v=workspace.CurrentCamera.ViewportSize local portrait=v.X<v.Y local s=if portrait then math.clamp(v.X/500,0.7,1) else math.clamp(math.min(v.X/1100,v.Y/700),0.76,1.2)
  scale.Scale=s root.Size=UDim2.new(1/s,0,1/s,0)
  if H.Extract then
   H.Extract.Position=UDim2.new(0.5,-145,0,portrait and 60 or 14)
   H.Stage.Position=UDim2.new(0.5,-230,0,portrait and 128 or 82) H.Stage.Size=UDim2.fromOffset(460,32)
   H.Status.Visible=not portrait
   local top=portrait and 170 or 120
   H.Bag.Parent.Position=UDim2.fromOffset(18,top) H.Shards.Parent.Position=UDim2.fromOffset(18,top+78) H.Power.Position=UDim2.fromOffset(18,top+154)
   H.Inventory.Position=UDim2.new(1,-178,0,top) H.Hatch.Position=UDim2.new(1,-178,0,top+72) H.Dismount.Position=UDim2.new(1,-178,0,top+144)
   H.Next.Position=UDim2.new(1,-208,1,portrait and -205 or -175)
   H.Tip.Position=UDim2.new(0.5,-200,1,-133) H.Tip.Size=UDim2.fromOffset(400,40)
   H.Notice.Size=UDim2.new(0.9,0,0,70) H.Notice.AnchorPoint=Vector2.new(0.5,0) H.Notice.Position=UDim2.new(0.5,0,0.5,-35)
  end
 end
 resize() workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(resize)
 local title=H.Text(root,'FIGHT A PET',28,UDim2.fromOffset(18,12),UDim2.fromOffset(235,38)) title.TextXAlignment=Enum.TextXAlignment.Left
 H.Status=H.Text(root,'TEMPLE • SAFEZONE',18,UDim2.fromOffset(20,53),UDim2.fromOffset(235,28)) H.Status.TextXAlignment=Enum.TextXAlignment.Left
 H.Extract=H.Button(root,'ReturnToRanch','RETURN TO RANCH',UDim2.new(0.5,-145,0,14),UDim2.fromOffset(290,58),Color3.fromRGB(255,210,110))
 H.Stage=H.Text(root,'Hatch a companion. Ride into the wilds.',19,UDim2.new(0.5,-260,0,74),UDim2.fromOffset(520,32))
 local bag=H.New('Frame',root,{Name='BackpackTracker',Position=UDim2.fromOffset(18,120),Size=UDim2.fromOffset(205,65)}) H.Style(bag,UI.Cream)
 H.Icon(bag,'BackpackIcon',UI.Backpack,UDim2.fromOffset(7,8),49)
 H.Bag=H.Text(bag,'EGGS  0 / 3',22,UDim2.fromOffset(58,8),UDim2.fromOffset(140,49))
 local pouch=H.New('Frame',root,{Name='CurrencyPouch',Position=UDim2.fromOffset(18,198),Size=UDim2.fromOffset(205,65)}) H.Style(pouch,Color3.fromRGB(255,227,137))
 H.Icon(pouch,'ShardIcon',UI.Coin,UDim2.fromOffset(7,8),49)
 H.Shards=H.Text(pouch,'0',25,UDim2.fromOffset(58,8),UDim2.fromOffset(140,49))
 H.Power=H.Text(root,'GARDEN POWER  0',17,UDim2.fromOffset(18,274),UDim2.fromOffset(205,28))
 H.Inventory=H.Button(root,'InventoryButton','MY PETS',UDim2.new(1,-178,0,120),UDim2.fromOffset(160,58),UI.Blue)
 H.Hatch=H.Button(root,'HatchButton','HATCH EGG',UDim2.new(1,-178,0,192),UDim2.fromOffset(160,58),Color3.fromRGB(255,215,130))
 H.Dismount=H.Button(root,'DismountButton','DISMOUNT',UDim2.new(1,-178,0,264),UDim2.fromOffset(160,58),UI.Cream)
 H.Next=H.Button(root,'NextStageButton','PUSH ON →',UDim2.new(1,-208,1,-95),UDim2.fromOffset(190,58),UI.Green)
 local hp=H.New('Frame',root,{Name='PetHealth',AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-25),Size=UDim2.fromOffset(400,76)}) H.Style(hp,UI.Cream)
 H.Icon(hp,'HeartIcon',UI.Heart,UDim2.fromOffset(8,11),53)
 local rail=H.New('Frame',hp,{Name='HealthRail',Position=UDim2.fromOffset(70,15),Size=UDim2.fromOffset(310,30),BackgroundColor3=Color3.fromRGB(66,74,88),BorderSizePixel=0}) H.New('UICorner',rail,{CornerRadius=UDim.new(1,0)})
 H.Fill=H.New('Frame',rail,{Name='HealthFill',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(111,226,145),BorderSizePixel=0}) H.New('UICorner',H.Fill,{CornerRadius=UDim.new(1,0)})
 H.HP=H.Text(rail,'150 / 150',20,UDim2.fromScale(0,0),UDim2.fromScale(1,1))
 H.Damage=H.Text(hp,'DAMAGE 18  •  CAT',17,UDim2.fromOffset(68,47),UDim2.fromOffset(315,23))
 H.Tip=H.Text(root,'WASD / stick to ride • pet attacks automatically',17,UDim2.new(0.5,-250,1,-133),UDim2.fromOffset(500,25))
 H.Notice=H.Text(root,'',22,UDim2.new(0.5,-300,0.5,-35),UDim2.fromOffset(600,70)) H.Notice.Visible=false H.Notice.ZIndex=20
 H.Notice.BackgroundTransparency=0.1 H.Style(H.Notice,UI.Cream)
 H.Persistence=H.Text(root,'',13,UDim2.new(0.5,-240,1,-20),UDim2.fromOffset(480,17))
 resize() return H
end
function H.Message(msg)
 H.NoticeToken=(H.NoticeToken or 0)+1 local token=H.NoticeToken H.Notice.Text=msg H.Notice.Visible=true
 task.delay(3,function() if token==H.NoticeToken then H.Notice.Visible=false end end)
end
function H.Update(state)
 H.State=state local p=state.Profile if not p then return end
 local run=state.Run local pet=state.Pet
 H.Extract.Visible=run~=nil H.Next.Visible=run~=nil and run.State=='Cleared'
 H.Hatch.Visible=not run H.Dismount.Visible=state.Mounted and not run
 H.Bag.Text=string.format('EGGS  %d / %d',run and run.Eggs or #p.Eggs,p.BackpackLimit)
 H.Shards.Text=tostring(p.Shards) H.Power.Text='GARDEN POWER  '..p.Power
 H.Status.Text=if run then 'THE WILDS • RUN ACTIVE' else 'TEMPLE • SAFEZONE'
 H.Stage.Text=if run then string.format('%02d / %s  •  %d enemies',run.Stage,C.GetStage(run.Stage).Name,run.MobCount) else 'Ancient Temple • hatch, grow and explore.'
 H.Tip.Text=if run then (if run.State=='Cleared' then 'Collect eggs • shards are always yours to keep' else 'Stay in range • dodge red circles • extract any time') else 'WASD / stick to ride • visit the incubator or dungeon gate'
 if pet then
  Tween:Create(H.Fill,TweenInfo.new(0.22),{Size=UDim2.fromScale(math.clamp(pet.HP/pet.MaxHP,0,1),1)}):Play()
  H.HP.Text=pet.HP..' / '..pet.MaxHP H.Damage.Text=string.format('DAMAGE %s  •  %s',H.Format(pet.Damage),string.upper(pet.Species))
 else H.HP.Text='NO MOUNT' H.Fill.Size=UDim2.fromScale(0,1) H.Damage.Text='EQUIP A PET FROM MY PETS' end
 H.Persistence.Text=if p.PersistenceMode=='Studio session only' then 'STUDIO PREVIEW • progress lasts for this play session' else ''
end
function H.Format(n)
 if n>=1000000 then return string.format('%.1fM',n/1000000) elseif n>=1000 then return string.format('%.1fK',n/1000) end return tostring(n)
end
return H
