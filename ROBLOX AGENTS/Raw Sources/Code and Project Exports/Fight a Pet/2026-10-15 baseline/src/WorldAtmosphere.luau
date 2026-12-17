local Lighting=game:GetService('Lighting')
local Tween=game:GetService('TweenService')
local Biomes=require(game.ReplicatedStorage.Config.BiomeConfig)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local A={}
local function effect(class,name)
 local object=Lighting:FindFirstChild(name) or Instance.new(class,Lighting) object.Name=name return object
end
function A.Apply(preset)
 local info=TweenInfo.new(1.1,Enum.EasingStyle.Sine)
 Tween:Create(Lighting,info,{ClockTime=preset.ClockTime,Ambient=preset.Ambient,OutdoorAmbient=preset.OutdoorAmbient,Brightness=preset.Brightness}):Play()
 Tween:Create(effect('Atmosphere','FightAPetAtmosphere'),info,{Color=preset.AtmosphereColor,Decay=preset.Decay,Density=preset.Density,Haze=preset.Haze}):Play()
 Tween:Create(effect('ColorCorrectionEffect','FightAPetColor'),info,{TintColor=preset.Tint,Contrast=preset.Contrast,Saturation=preset.Saturation}):Play()
 Tween:Create(effect('BloomEffect','FightAPetBloom'),info,{Intensity=preset.Bloom,Size=24,Threshold=1.15}):Play()
 Tween:Create(effect('DepthOfFieldEffect','FightAPetDepth'),info,{FarIntensity=.12,NearIntensity=0,FocusDistance=35,InFocusRadius=65}):Play()
 Tween:Create(effect('SunRaysEffect','FightAPetSunRays'),info,{Intensity=preset.SunRays,Spread=.8}):Play()
end
function A.Init()
 A.Apply(Biomes.Hub)
 local last='Hub'
 game.ReplicatedStorage.Remotes.StateChanged.OnClientEvent:Connect(function(state)
  local cfg=state.Run and C.GetStage(state.Run.Stage)
  local key=cfg and cfg.Theme or 'Hub'
  if key==last then return end last=key A.Apply(cfg and cfg.Lighting or Biomes.Hub)
 end)
end
return A
