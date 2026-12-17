local A={}
function A.Part(parent,name,size,pos,color,material)
 local p=Instance.new('Part') p.Name=name p.Size=size p.Position=pos p.Anchored=true p.Color=color
 p.Material=material or Enum.Material.SmoothPlastic p.TopSurface=Enum.SurfaceType.Smooth p.BottomSurface=Enum.SurfaceType.Smooth p.Parent=parent return p
end
function A.Sign(parent,name,text,cf,width,color)
 local p=A.Part(parent,name,Vector3.new(width,5,.6),cf.Position,color) p.CFrame=cf
 for _,face in {Enum.NormalId.Front,Enum.NormalId.Back} do
  local gui=Instance.new('SurfaceGui',p) gui.Face=face gui.CanvasSize=Vector2.new(900,180)
  local t=Instance.new('TextLabel',gui) t.Size=UDim2.fromScale(1,1) t.BackgroundTransparency=1 t.Text=text t.Font=Enum.Font.FredokaOne t.TextScaled=true t.TextColor3=Color3.fromRGB(253,239,193)
 end return p
end
function A.Crystal(parent,pos,size,color)
 local p=A.Part(parent,'Crystal',Vector3.new(size*.6,size,size*.6),pos,color,Enum.Material.Neon)
 p.CFrame=CFrame.new(pos)*CFrame.Angles(.12,.3,.35) p.CanCollide=false return p
end
function A.Tree(parent,pos,scale,palm)
 local trunk=A.Part(parent,palm and 'PalmTrunk' or 'TreeTrunk',Vector3.new(2,14,2)*scale,pos+Vector3.new(0,7*scale,0),Color3.fromRGB(116,89,61),Enum.Material.Wood)
 if palm then
  trunk.CFrame*=CFrame.Angles(0,0,.08)
  for i=1,6 do
   local angle=i*math.pi/3
   local leaf=A.Part(parent,'PalmFrond',Vector3.new(4,1.2,14)*scale,pos+Vector3.new(math.sin(angle)*5*scale,14*scale,math.cos(angle)*5*scale),Color3.fromRGB(66,135,81),Enum.Material.Grass)
   leaf.CFrame=CFrame.new(leaf.Position)*CFrame.Angles(0,angle,-.18) leaf.CanCollide=false
  end
 else
  for i=1,3 do
   local crown=A.Part(parent,'TreeCanopy',Vector3.new(16-i,11,16-i)*scale,pos+Vector3.new((i-2)*3*scale,(14+i*2)*scale,0),Color3.fromRGB(58+i*10,124+i*12,68+i*4),Enum.Material.Grass)
   crown.Shape=Enum.PartType.Ball crown.CanCollide=false
  end
 end
end
function A.Cactus(parent,pos,scale)
 local green=Color3.fromRGB(88,133,88)
 A.Part(parent,'CactusStem',Vector3.new(3,11,3)*scale,pos+Vector3.new(0,5.5*scale,0),green,Enum.Material.Grass)
 for _,side in {-1,1} do
  A.Part(parent,'CactusArm',Vector3.new(4,2,2)*scale,pos+Vector3.new(side*3*scale,5*scale,0),green,Enum.Material.Grass)
  A.Part(parent,'CactusTip',Vector3.new(2,4,2)*scale,pos+Vector3.new(side*5*scale,6*scale,0),green,Enum.Material.Grass)
 end
end
function A.Vines(parent,pos,height)
 for i=1,3 do local vine=A.Part(parent,'HangingVine',Vector3.new(.55,height*(.5+i*.1),.6),pos+Vector3.new((i-2)*1.4,-height*.25,i%2),Color3.fromRGB(60,116+i*9,68),Enum.Material.Grass) vine.CanCollide=false end
end
function A.Pillar(parent,pos,height,color,overgrown)
 A.Part(parent,'PillarBase',Vector3.new(7,1.5,7),pos+Vector3.new(0,.75,0),color,Enum.Material.Slate)
 local shaft=A.Part(parent,'AncientPillar',Vector3.new(4,height,4),pos+Vector3.new(0,height/2+1,0),color,Enum.Material.Limestone)
 A.Part(parent,'PillarCapital',Vector3.new(7,2,7),pos+Vector3.new(0,height+2,0),color:Lerp(Color3.new(1,1,1),.15),Enum.Material.Limestone)
 if overgrown then A.Vines(parent,shaft.Position+Vector3.new(0,height/2,0),height) end
end
function A.Arch(parent,z,width,height,color)
 for _,side in {-1,1} do A.Pillar(parent,Vector3.new(side*(width/2+3),0,z),height-4,color,false) end
 A.Part(parent,'ArchLintel',Vector3.new(width+14,5,9),Vector3.new(0,height,z),color,Enum.Material.Limestone)
end
function A.Pond(parent,pos,size)
 local rim=A.Part(parent,'OasisPondRim',size+Vector3.new(3,.1,3),pos-Vector3.new(0,.12,0),Color3.fromRGB(196,184,129),Enum.Material.Sandstone) rim.CanCollide=false
 local water=A.Part(parent,'OasisWater',size,pos,Color3.fromRGB(72,196,193),Enum.Material.Glass) water.Transparency=.3 water.CanCollide=false water.Reflectance=.14
end
return A
