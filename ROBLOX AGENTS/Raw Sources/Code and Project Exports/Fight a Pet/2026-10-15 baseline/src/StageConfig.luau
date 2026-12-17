local Biomes=require(script.Parent.BiomeConfig)
local C={RoomLength=160,RoomWidth=96,BossRadius=64,FirstZ=105,LaneSpacing=400,
 HealFraction=.125,AttackInterval=.6,BackpackLimit=3,ExtractSeconds=3,HatchCost=25,GardenInterval=10,GardenSlots=4,ServerSize=8}
C.Hub={MinX=-143,MaxX=143,MinZ=-299,MaxZ=98,PlotZ={-185,-115,-45,25},GardenX=96,SpawnX=52}
function C.StageStart(stage) return C.FirstZ+(stage-1)*C.RoomLength end
function C.EnemyStats(stage,tier,boss)
 local hp=({20,34,58,90})[tier] local damage=({3,5,8,12})[tier]
 -- Polynomial growth remains finite at deep stages where exponential growth overflows.
 local growth=(1+.12*(stage-1))^1.4
 return {HP=math.floor(hp*growth*(boss and 5 or 1)),Damage=math.max(1,math.floor(damage*(1+.08*(stage-1))^1.15*(boss and 2.2 or 1))),Speed=boss and 7 or 9}
end
function C.GetStage(stage)
 assert(type(stage)=='number' and stage>=1 and stage%1==0 and stage<math.huge,'Invalid stage number')
 local biome,boss,cycle=Biomes.Get(stage)
 return {Index=stage,Name=boss and biome.BossName or biome.Name,Biome=biome.Name,Theme=boss and biome.BossTheme or biome.Theme,
  Boss=boss,Shape=boss and 'Circular' or 'Rectangular',Count=5,StandardCount=boss and 4 or 5,BossCount=boss and 1 or 0,Tier=math.min(4,math.floor((stage-1)/10)+1),
  HP=C.EnemyStats(stage,math.min(4,math.floor((stage-1)/10)+1),false).HP,Damage=C.EnemyStats(stage,math.min(4,math.floor((stage-1)/10)+1),false).Damage,
  Shards=math.floor((8+stage*5)*(boss and 3 or 1)),Color=biome.Floor,Palette=biome,Cycle=cycle,
  Lighting=boss and biome.BossLighting or biome.Lighting}
end
return C
