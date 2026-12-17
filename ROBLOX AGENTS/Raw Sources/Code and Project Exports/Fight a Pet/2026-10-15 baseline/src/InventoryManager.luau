local DSS=game:GetService('DataStoreService')
local RS=game:GetService('RunService')
local Http=game:GetService('HttpService')
local I={Profiles={},Locks={},Saving={},Session=game.JobId~='' and game.JobId or Http:GenerateGUID(false)}
local store
local storeOK,storeResult=pcall(function() return DSS:GetDataStore('FightAPet_Profiles_v1') end)
if storeOK then store=storeResult end
local function clone(t) return Http:JSONDecode(Http:JSONEncode(t)) end
function I.New()
 local id=Http:GenerateGUID(false)
 return {Version=1,Shards=100,Power=0,BackpackLimit=3,Pets={{Id=id,Species='Cat',Rarity='Common',Garden=false}},Equipped=id,Eggs={},Transactions={}}
end
function I.Load(player)
 local profile
 local ok,err=pcall(function()
  if not store then error(tostring(storeResult)) end
  profile=store:UpdateAsync('p_'..player.UserId,function(old)
   if old and old.Lease and old.Lease.Session~=I.Session and old.Lease.Expires>os.time() then return nil end
   local data=old or I.New() data.Lease={Session=I.Session,Expires=os.time()+180} return data
  end)
 end)
 if ok and not profile then return false,'Profile is open in another server. Please rejoin shortly.' end
 if not ok then
  if not RS:IsStudio() then return false,'Data could not be loaded. Please rejoin.' end
  profile=I.New() player:SetAttribute('PersistenceMode','Studio session only')
  warn('FightAPet: Studio session storage; publish and enable DataStore access for persistence. '..tostring(err))
 else player:SetAttribute('PersistenceMode','Persistent') end
 I.Profiles[player]=profile return true
end
function I.Save(player,release)
 if I.Saving[player] then return false,'Save busy' end
 local p=I.Profiles[player] if not p then return false,'No profile' end
 if player:GetAttribute('PersistenceMode')=='Studio session only' then return true end
 I.Saving[player]=true
 local snapshot=clone(p)
 local ok,result=pcall(function()
  return store:UpdateAsync('p_'..player.UserId,function(old)
   if not old or not old.Lease or old.Lease.Session~=I.Session then return nil end
   snapshot.Lease=if release then nil else {Session=I.Session,Expires=os.time()+180}
   return snapshot
  end)
 end)
 I.Saving[player]=nil
 return ok and result~=nil, tostring(result)
end
function I.Find(player,id)
 local p=I.Profiles[player] if not p then return end
 for _,pet in p.Pets do if pet.Id==id then return pet end end
end
function I.CommitEggs(player,runId,eggs)
 if I.Locks[player] then return false end
 local p=I.Profiles[player] if not p then return false end
 if table.find(p.Transactions,runId) then return true end
 I.Locks[player]=true
 local old=clone(p.Eggs)
 for _,egg in eggs do table.insert(p.Eggs,clone(egg)) end
 table.insert(p.Transactions,runId)
 local ok=I.Save(player)
 if not ok then p.Eggs=old table.remove(p.Transactions) end
 if #p.Transactions>30 then table.remove(p.Transactions,1) end
 I.Locks[player]=nil return ok
end
function I.Snapshot(player)
 local p=I.Profiles[player] if not p then return end
 local r=clone(p) r.Lease=nil r.Transactions=nil r.PersistenceMode=player:GetAttribute('PersistenceMode') return r
end
return I
