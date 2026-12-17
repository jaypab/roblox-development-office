-- Isolated production DataStore round-trip. Never changes a real player profile.
assert(game:GetService('RunService'):IsStudio())
local I=require(game.ServerScriptService.HubServer.InventoryManager)
local Http=game:GetService('HttpService')
local store=game:GetService('DataStoreService'):GetDataStore('FightAPet_Profiles_v1')
local id=-os.time()
local function player()
 local attrs={}
 return {UserId=id,SetAttribute=function(_,k,v) attrs[k]=v end,GetAttribute=function(_,k) return attrs[k] end}
end
local results={}
local function check(name,ok,detail)
 table.insert(results,{name=name,passed=ok,detail=detail})
 assert(ok,name..': '..tostring(detail))
end
local a,b=player(),player()
local originalSession=I.Session
local ok,err=pcall(function()
 local loaded,msg=I.Load(a)
 check('Load actual persistent test profile',loaded and a:GetAttribute('PersistenceMode')=='Persistent',msg)
 I.Session=Http:GenerateGUID(false)
 local conflict=I.Load(b)
 I.Session=originalSession
 check('Competing session lease rejected',not conflict)
 local profile=I.Profiles[a]
 profile.Shards=137 profile.Power=9
 local eggId=Http:GenerateGUID(false)
 local runId=Http:GenerateGUID(false)
 check('Extraction commit saved to DataStore',I.CommitEggs(a,runId,{{Id=eggId,Stage=7}}))
 check('Repeated extraction commit is idempotent',I.CommitEggs(a,runId,{{Id=eggId,Stage=7}}) and #profile.Eggs==1)
 check('Save and release lease',I.Save(a,true))
 I.Profiles[a]=nil
 check('Reload released profile',I.Load(b))
 local recovered=I.Profiles[b]
 check('Egg recovered after reload',#recovered.Eggs==1 and recovered.Eggs[1].Id==eggId)
 check('Shards and garden power recovered',recovered.Shards==137 and recovered.Power==9)
 check('Transaction history recovered',table.find(recovered.Transactions,runId)~=nil)
 check('Release recovered profile',I.Save(b,true))
end)
I.Session=originalSession
I.Profiles[a]=nil I.Profiles[b]=nil
local clean,cleanupError=pcall(function() store:RemoveAsync('p_'..id) end)
script:SetAttribute('Result',Http:JSONEncode({passed=ok,error=if ok then nil else tostring(err),checks=results,cleaned=clean,cleanupError=if clean then nil else tostring(cleanupError)}))
