local V={Times={}}
function V.Allow(player,key,interval)
 local t=V.Times[player] or {} V.Times[player]=t
 local now=os.clock() if now-(t[key] or -math.huge)<interval then return false end t[key]=now return true
end
function V.Direction(v)
 if typeof(v)~='Vector3' then return end
 if v.X~=v.X or v.Y~=v.Y or v.Z~=v.Z or math.abs(v.X)>1.1 or math.abs(v.Z)>1.1 then return end
 local flat=Vector3.new(v.X,0,v.Z) return if flat.Magnitude>1 then flat.Unit else flat
end
function V.Within(a,b,r)
 local d=a-b return Vector2.new(d.X,d.Z).Magnitude<=r
end
return V
