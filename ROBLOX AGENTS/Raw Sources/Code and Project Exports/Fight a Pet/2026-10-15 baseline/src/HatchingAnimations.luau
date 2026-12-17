local A={Busy=false}
function A.Play(pet,H,Inventory)
 if A.Busy then return end A.Busy=true
 local shade=H.New('Frame',H.Root,{Name='HatchReveal',BackgroundColor3=Color3.fromRGB(21,30,48),BackgroundTransparency=0.13,Size=UDim2.fromScale(1,1),ZIndex=30})
 local card=H.New('Frame',shade,{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(390,390)}) H.Style(card,Color3.fromRGB(255,224,146),28)
 local label=H.Text(card,'HATCHING...',28,UDim2.fromOffset(10,10),UDim2.new(1,-20,0,50))
 local egg=H.New('Frame',card,{Name='ShakingEgg',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(135,180)}) H.Style(egg,Color3.fromRGB(255,249,210),80)
 H.Text(egg,'?',70,UDim2.fromScale(0,0),UDim2.fromScale(1,1))
 local start=os.clock()
 repeat egg.Rotation=math.sin((os.clock()-start)*22)*(8+(os.clock()-start)*4) task.wait() until os.clock()-start>=3
 egg:Destroy() label.Text='YOU HATCHED!'
 local view=H.New('Frame',card,{BackgroundTransparency=1,Position=UDim2.fromOffset(35,60),Size=UDim2.fromOffset(320,270)}) Inventory.Preview(view,pet,H)
 H.Text(card,pet.Species..' • '..pet.Rarity,24,UDim2.fromOffset(10,268),UDim2.new(1,-20,0,40))
 local b=H.Button(card,'Continue','AWESOME!',UDim2.new(0.5,-110,1,-71),UDim2.fromOffset(220,58),Color3.fromRGB(115,227,154))
 b.Activated:Connect(function() shade:Destroy() A.Busy=false end)
end
return A
