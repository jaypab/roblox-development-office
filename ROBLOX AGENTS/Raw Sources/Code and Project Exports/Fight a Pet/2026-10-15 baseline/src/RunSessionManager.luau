local Http=game:GetService('HttpService')
local C=require(game.ReplicatedStorage.Config.StageConfig)
local I=require(script.Parent.Parent.HubServer.InventoryManager)
local M=require(script.Parent.MountManager)
local G=require(script.Parent.StageGenerator)
local R={Sessions={},UsedSlots={}}
function R.Start(player)
 local m=M.Mounts[player] local p=I.Profiles[player]
 if not m or not p or R.Sessions[player] or I.Locks[player] then return false,'Equip a pet first.' end
 local slot
 for i=1,C.ServerSize do if not R.UsedSlots[i] then slot=i break end end
 if not slot then return false,'All dungeon lanes are occupied.' end
 R.UsedSlots[slot]=true
 local s={Id=Http:GenerateGUID(false),Stage=1,State='Loading',Eggs={},Shards=0,Slot=slot,LaneX=-slot*C.LaneSpacing,Rooms={},Started=os.clock(),ExtractToken=0,MobCount=0}
 R.Sessions[player]=s player:SetAttribute('InRun',true) m.HP=m.Stats.MaxHP m.Model:SetAttribute('HP',m.HP)
 return true,s
end
function R.CollectEgg(player,egg)
 local s=R.Sessions[player] local p=I.Profiles[player]
 if not s or s.State~='Cleared' or #s.Eggs>=p.BackpackLimit then return false,'BACKPACK FULL!' end
 table.insert(s.Eggs,egg) return true
end
function R.AddShards(player,amount)
 local s=R.Sessions[player] local p=I.Profiles[player]
 if not s or not p or amount<=0 then return false end
 p.Shards+=amount s.Shards+=amount return true
end
function R.End(player,reason)
 local s=R.Sessions[player] if not s or s.Ending then return false end
 s.Ending=true s.ExtractToken+=1
 local eggs=#s.Eggs
 if reason=='Extracted' then
  if not I.CommitEggs(player,s.Id,s.Eggs) then s.Ending=false s.State='Cleared' return false,'Save failed; your eggs are still in this run. Try again.' end
 else table.clear(s.Eggs) end
 if s.World then s.World:Destroy() end
 R.UsedSlots[s.Slot]=nil R.Sessions[player]=nil player:SetAttribute('InRun',false)
 local summary={Reason=reason,Eggs=if reason=='Extracted' then eggs else 0,LostEggs=if reason=='Extracted' then 0 else eggs,Shards=s.Shards}
 return true,summary
end
function R.Bounds(player)
 local s=R.Sessions[player]
 if not s then return {MinX=C.Hub.MinX,MaxX=C.Hub.MaxX,MinZ=C.Hub.MinZ,MaxZ=C.Hub.MaxZ} end
 return G.Bounds(s)
end
return R
