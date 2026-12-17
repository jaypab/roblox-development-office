-- Each entry is a five-stage band: four hallways followed by its boss arena.
local B={}
B.Hub={Name='Ancient Temple',ClockTime=14,Ambient=Color3.fromRGB(130,145,133),OutdoorAmbient=Color3.fromRGB(161,174,157),AtmosphereColor=Color3.fromRGB(198,220,204),Decay=Color3.fromRGB(111,142,128),Density=.26,Haze=1.15,Tint=Color3.fromRGB(246,244,222),Contrast=.06,Saturation=.05,Brightness=2.2,Bloom=.18,SunRays=.06}
B.Cycle={
 {Name='Forest',BossName='Overgrown Ruin',Theme='Forest',BossTheme='Ruin',Floor=Color3.fromRGB(106,163,91),Wall=Color3.fromRGB(91,112,97),Trim=Color3.fromRGB(195,196,155),Material=Enum.Material.Grass,
  Lighting={ClockTime=13.5,Ambient=Color3.fromRGB(130,154,117),OutdoorAmbient=Color3.fromRGB(169,191,148),AtmosphereColor=Color3.fromRGB(210,232,186),Decay=Color3.fromRGB(112,148,103),Density=.24,Haze=.8,Tint=Color3.fromRGB(246,252,220),Contrast=.06,Saturation=.12,Brightness=2.5,Bloom=.18,SunRays=.14},
  BossLighting={ClockTime=17.3,Ambient=Color3.fromRGB(78,100,85),OutdoorAmbient=Color3.fromRGB(112,130,102),AtmosphereColor=Color3.fromRGB(166,191,160),Decay=Color3.fromRGB(75,108,99),Density=.36,Haze=2,Tint=Color3.fromRGB(215,235,211),Contrast=.14,Saturation=-.06,Brightness=1.7,Bloom=.25,SunRays=.05}},
 {Name='Desert',BossName='Oasis',Theme='Desert',BossTheme='Oasis',Floor=Color3.fromRGB(227,190,117),Wall=Color3.fromRGB(182,126,76),Trim=Color3.fromRGB(245,219,157),Material=Enum.Material.Sand,
  Lighting={ClockTime=12,Ambient=Color3.fromRGB(171,145,111),OutdoorAmbient=Color3.fromRGB(225,200,151),AtmosphereColor=Color3.fromRGB(255,225,172),Decay=Color3.fromRGB(197,147,94),Density=.29,Haze=2.4,Tint=Color3.fromRGB(255,238,206),Contrast=.1,Saturation=.08,Brightness=3,Bloom=.25,SunRays=.08},
  BossLighting={ClockTime=15,Ambient=Color3.fromRGB(123,158,146),OutdoorAmbient=Color3.fromRGB(188,210,177),AtmosphereColor=Color3.fromRGB(213,241,219),Decay=Color3.fromRGB(114,167,159),Density=.23,Haze=1.1,Tint=Color3.fromRGB(230,255,238),Contrast=.07,Saturation=.12,Brightness=2.5,Bloom=.22,SunRays=.1}},
}
function B.Get(stage)
 local band=math.floor((stage-1)/5)
 local biome=B.Cycle[band%#B.Cycle+1]
 return biome,stage%5==0,math.floor(band/#B.Cycle)
end
return B
