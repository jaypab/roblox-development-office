local C=require(game.ReplicatedStorage.Config.StageConfig)
local Biomes=require(game.ReplicatedStorage.Config.BiomeConfig)
local Art=require(script.Parent.EnvironmentArt)
local G=require(script.Parent.CombatServer.StageGenerator)
local W={Version=3}
local stone=Color3.fromRGB(157,164,140)
local dark=Color3.fromRGB(74,99,88)
local function part(parent,name,size,pos,color,material) return Art.Part(parent,name,size,pos,color,material) end
local function prompt(parent,name,text)
 local q=Instance.new('ProximityPrompt',parent) q.Name=name q.ActionText=text q.ObjectText=parent.Name q.MaxActivationDistance=13 q.RequiresLineOfSight=false return q
end
local function folder(name)
 local f=workspace:FindFirstChild(name)
 if not f then f=Instance.new('Folder',workspace) f.Name=name end return f
end
local function lighting()
 local L=game:GetService('Lighting') local p=Biomes.Hub
 L.ClockTime=p.ClockTime L.Brightness=p.Brightness L.Ambient=p.Ambient L.OutdoorAmbient=p.OutdoorAmbient
 local function effect(class,name)
  local e=L:FindFirstChild(name) or (class=='Atmosphere' and L:FindFirstChildOfClass(class)) or Instance.new(class,L)
  e.Name=name return e
 end
 local a=effect('Atmosphere','FightAPetAtmosphere') a.Color=p.AtmosphereColor a.Decay=p.Decay a.Density=p.Density a.Haze=p.Haze
 local b=effect('BloomEffect','FightAPetBloom') b.Intensity=p.Bloom b.Size=24 b.Threshold=1.15
 local d=effect('DepthOfFieldEffect','FightAPetDepth') d.FocusDistance=35 d.InFocusRadius=65 d.FarIntensity=.12 d.NearIntensity=0
 local color=effect('ColorCorrectionEffect','FightAPetColor') color.TintColor=p.Tint color.Contrast=p.Contrast color.Saturation=p.Saturation
 local rays=effect('SunRaysEffect','FightAPetSunRays') rays.Intensity=p.SunRays rays.Spread=.8
end
local function gardens(parent)
 local root=Instance.new('Folder',parent) root.Name='PlayerPlots'
 local colors={Color3.fromRGB(116,210,198),Color3.fromRGB(234,197,112),Color3.fromRGB(173,160,216),Color3.fromRGB(136,205,153)}
 for index=1,C.ServerSize do
  local side=index<=4 and -1 or 1 local z=C.Hub.PlotZ[(index-1)%4+1] local x=side*C.Hub.GardenX
  local plot=Instance.new('Model') plot.Name='Plot'..index plot:SetAttribute('PlotIndex',index) plot:SetAttribute('OwnerUserId',0)
  local color=colors[(index-1)%4+1]
  part(plot,'GardenFoundation',Vector3.new(56,.6,64),Vector3.new(x,.25,z),stone,Enum.Material.Slate)
  local garden=part(plot,'Garden',Vector3.new(50,.4,58),Vector3.new(x,.65,z),Color3.fromRGB(83,139,91),Enum.Material.Grass)
  garden:SetAttribute('PlotIndex',index) prompt(garden,'GardenPrompt','Manage your garden pets')
  local beds=Instance.new('Folder',plot) beds.Name='PetBeds'
  for n=1,C.GardenSlots do
   local pos=Vector3.new(x+(n<=2 and -11 or 11),.95,z+((n-1)%2==0 and -14 or 14))
   part(plot,'PedestalRim',Vector3.new(19,.35,22),pos-Vector3.new(0,.18,0),color:Lerp(stone,.6),Enum.Material.Limestone)
   local bed=part(beds,'Bed'..n,Vector3.new(16,.3,18),pos,Color3.fromRGB(113,155,96),Enum.Material.Grass) bed:SetAttribute('BedIndex',n)
   Art.Crystal(plot,pos+Vector3.new(side*7,1.3,8),1.5,color)
  end
  local board=Art.Sign(plot,'OwnerSign',string.format('GARDEN %02d\nAVAILABLE',index),CFrame.new(x+side*30,9,z)*CFrame.Angles(0,math.pi/2,0),47,dark)
  for _,dz in {-31,31} do
   part(plot,'RuinWall',Vector3.new(54,3,2),Vector3.new(x,1.5,z+dz),stone,Enum.Material.Limestone)
   Art.Pillar(plot,Vector3.new(x+side*26,0,z+dz),7,stone,true)
  end
  part(plot,'BackWall',Vector3.new(2,3,62),Vector3.new(x+side*27,1.5,z),stone,Enum.Material.Slate)
  part(plot,'GardenWalk',Vector3.new(58,.14,12),Vector3.new(side*48,.1,z),Color3.fromRGB(187,183,149),Enum.Material.Cobblestone).CanCollide=false
  local spawn=Instance.new('SpawnLocation') spawn.Name='Spawn' spawn.Size=Vector3.new(11,1,11) spawn.Position=Vector3.new(side*C.Hub.SpawnX,.65,z)
  spawn.Anchored=true spawn.Neutral=true spawn.Duration=0 spawn.Color=color spawn.Material=Enum.Material.Slate spawn.AllowTeamChangeOnTouch=false spawn:SetAttribute('PlotIndex',index) spawn.Parent=plot
  part(plot,'SpawnInlay',Vector3.new(15,.2,15),Vector3.new(spawn.Position.X,.2,z),color,Enum.Material.Neon)
  Art.Tree(plot,Vector3.new(x+side*20,0,z+24),.65,false)
  plot.Parent=root task.wait()
 end
end
local function stations(parent)
 local hatch=part(parent,'Egg Incubator',Vector3.new(13,3,13),Vector3.new(0,1.5,28),stone,Enum.Material.Limestone)
 prompt(hatch,'HatchPrompt','Hatch • 25 shards / banked egg')
 local bowl=part(parent,'IncubatorBasin',Vector3.new(10,2,10),Vector3.new(0,4,28),dark,Enum.Material.Slate)
 local dome=part(parent,'IncubatorGlass',Vector3.new(8,9,8),Vector3.new(0,8,28),Color3.fromRGB(138,224,209),Enum.Material.Glass) dome.Shape=Enum.PartType.Ball dome.Transparency=.5 dome.CanCollide=false
 local egg=part(parent,'DisplayEgg',Vector3.new(3.5,5,3.5),Vector3.new(0,7,28),Color3.fromRGB(238,215,135),Enum.Material.SmoothPlastic) egg.Shape=Enum.PartType.Ball egg.CanCollide=false
 Art.Sign(parent,'HatchingSign','HATCHING SANCTUM',CFrame.new(0,16,40),37,dark)
 local shop=part(parent,'ShopCounter',Vector3.new(14,4,10),Vector3.new(-30,2,-18),stone,Enum.Material.Limestone)
 prompt(shop,'ShopPrompt','Upgrade backpack • 100 shards')
 Art.Sign(parent,'VendorSign','BACKPACK VENDOR',CFrame.new(-30,10,-12),27,dark)
 local wing=part(parent,'EnhancementWing',Vector3.new(90,3,80),Vector3.new(0,-1.5,-265),stone,Enum.Material.Slate)
 Art.Arch(parent,-224,42,23,stone)
 local forge=part(parent,'MutationStation',Vector3.new(16,5,16),Vector3.new(0,2.5,-264),Color3.fromRGB(60,72,81),Enum.Material.Metal)
 forge:SetAttribute('StationType','Mutation')
 local ring=part(parent,'ForgeRing',Vector3.new(1.5,17,17),Vector3.new(0,5,-264),Color3.fromRGB(116,239,213),Enum.Material.Neon) ring.Shape=Enum.PartType.Cylinder ring.CFrame=CFrame.new(ring.Position)*CFrame.Angles(0,0,math.pi/2)
 local core=Art.Crystal(parent,Vector3.new(0,12,-264),11,Color3.fromRGB(155,130,255))
 local light=Instance.new('PointLight',core) light.Color=core.Color light.Brightness=1.4 light.Range=28
 for _,side in {-1,1} do for _,z in {-292,-239} do Art.Pillar(parent,Vector3.new(side*34,0,z),19,stone,true) end end
 Art.Sign(parent,'MutationSign','MUTATION FORGE',CFrame.new(0,23,-286),49,dark)
 local info=prompt(forge,'ForgePrompt','Inspect crystal forge') info.ObjectText='Mutation / Enhancement Wing'
end
function W.Build()
 local old=workspace:FindFirstChild('FightAPetWorld')
 G.EnsureTemplates()
 folder('DungeonRuns') folder('Mounts') folder('GardenPets')
 lighting()
 if game:GetService('RunService'):IsRunning() then
  for _,name in {'FightAPetWorld_BeforeEightPlots','FightAPetWorld_PreTemple'} do local b=game.ServerStorage:FindFirstChild(name) if b then b:Destroy() end end
 end
 if old and (old:GetAttribute('LayoutVersion') or 0)>=W.Version then
  local preview=old:FindFirstChild('PreviewDungeon')
  if not preview or not preview:FindFirstChild('Stage1') or preview.Stage1:GetAttribute('TemplateVersion')~=G.TemplateVersion then
   if preview then preview:Destroy() end
   preview=Instance.new('Folder',old) preview.Name='PreviewDungeon' G.Spawn(preview,1,0) G.Spawn(preview,2,0)
  end
  return old
 end
 if old then old:Destroy() end
 local world=Instance.new('Model') world.Name='FightAPetWorld' world:SetAttribute('LayoutVersion',W.Version) world:SetAttribute('PlayerCapacity',C.ServerSize)
 part(world,'TempleFoundation',Vector3.new(300,3,330),Vector3.new(0,-1.5,-60),stone,Enum.Material.Slate)
 part(world,'CentralCourtyard',Vector3.new(62,.18,330),Vector3.new(0,.05,-60),Color3.fromRGB(186,183,149),Enum.Material.Cobblestone)
 part(world,'EnhancementPath',Vector3.new(28,.18,100),Vector3.new(0,.05,-252),Color3.fromRGB(186,183,149),Enum.Material.Cobblestone)
 for _,side in {-1,1} do
  part(world,'OuterTempleWall',Vector3.new(3,5,330),Vector3.new(side*150,2.5,-60),stone,Enum.Material.Limestone)
  for i=0,6 do Art.Pillar(world,Vector3.new(side*145,0,-210+i*46),13,stone,true) end
  for _,z in {-190,-120,-50} do Art.Pillar(world,Vector3.new(side*28,0,z),17,stone,true) end
 end
 gardens(world) stations(world)
 Art.Arch(world,104,44,31,stone)
 local gate=part(world,'DungeonGate',Vector3.new(44,24,2),Vector3.new(0,12,104),Color3.fromRGB(98,223,206),Enum.Material.ForceField) gate.Transparency=.35
 prompt(gate,'EnterDungeon','Enter the wilds • mount required')
 Art.Sign(world,'ExitSign','THE WILDS  /  STAGE 1',CFrame.new(0,34,99),52,dark)
 Art.Sign(world,'TempleTitle','FIGHT A PET  /  ANCIENT TEMPLE',CFrame.new(0,26,-210),62,dark)
 for _,side in {-1,1} do for i=0,5 do Art.Tree(world,Vector3.new(side*135,0,-200+i*52),.8,false) end end
 local preview=Instance.new('Folder',world) preview.Name='PreviewDungeon'
 G.Spawn(preview,1,0) G.Spawn(preview,2,0)
 world.Parent=workspace
 for _,v in workspace:GetChildren() do if v:IsA('SpawnLocation') then v:Destroy() end end
 local base=workspace:FindFirstChild('Baseplate') if base then base.Transparency=1 base.CanCollide=false end
 return world
end
return W
