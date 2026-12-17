local rows={
 {Name='Common',Weight=6000,Multiplier=1,Color=Color3.fromRGB(168,207,181),Pets={'Cat','Bunny'}},
 {Name='Uncommon',Weight=2500,Multiplier=1.35,Color=Color3.fromRGB(109,231,131),Pets={'Wolf'}},
 {Name='Rare',Weight=1000,Multiplier=1.9,Color=Color3.fromRGB(87,187,255),Pets={'Lion','Bear'}},
 {Name='Epic',Weight=400,Multiplier=2.7,Color=Color3.fromRGB(192,119,255),Pets={'GRIFFIN','Chupacabra'}},
 {Name='Legendary',Weight=99,Multiplier=4,Color=Color3.fromRGB(255,205,77),Pets={'T-Rex'}},
 {Name='Ancient',Weight=1,Multiplier=6,Color=Color3.fromRGB(255,108,146),Pets={'CLASSICDRAGON'}},
}
local R={Rows=rows}
function R.Get(name) for _,r in rows do if r.Name==name then return r end end return rows[1] end
function R.Roll(rng)
 local roll=rng:NextInteger(1,10000)
 for _,r in rows do roll-=r.Weight if roll<=0 then return r end end
 return rows[#rows]
end
return R
