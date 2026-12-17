local R=require(script.Parent.RarityConfig)
local P={Speed=28,Radius=13,BaseHP=150,BaseDamage=18}
function P.Get(pet,power)
 local m=R.Get(pet.Rarity).Multiplier
 local boost=1+math.min(power or 0,5000)*0.002
 return {MaxHP=math.floor(P.BaseHP*m*boost),Damage=math.floor(P.BaseDamage*m*boost),Speed=P.Speed,Radius=P.Radius}
end
return P
