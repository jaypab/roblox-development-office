local R=require(game.ReplicatedStorage.Config.RarityConfig)
local C=require(game.ReplicatedStorage.Config.StageConfig)
local I=require(script.Parent.InventoryManager)
local H={Cooldown={},Random=Random.new()}
function H.Hatch(player)
 local p=I.Profiles[player]
 if not p or I.Locks[player] or player:GetAttribute('InRun') then return false,'Return to the ranch to hatch.' end
 local root=player.Character and player.Character:FindFirstChild('HumanoidRootPart')
 local incubator=workspace.FightAPetWorld['Egg Incubator']
 if not root or (root.Position-incubator.Position).Magnitude>25 then return false,'Visit the egg incubator.' end
 if os.clock()-(H.Cooldown[player] or 0)<3.3 then return false,'Your egg is still hatching.' end
 if #p.Pets>=100 then return false,'Pet inventory is full (100).' end
 local egg=p.Eggs[1]
 if not egg and p.Shards<C.HatchCost then return false,'You need 25 shards or a banked egg.' end
 H.Cooldown[player]=os.clock()
 local rarity=R.Roll(H.Random)
 local species=rarity.Pets[H.Random:NextInteger(1,#rarity.Pets)]
 local pet={Id=game.HttpService:GenerateGUID(false),Species=species,Rarity=rarity.Name,Garden=false}
 if egg then table.remove(p.Eggs,1) else p.Shards-=C.HatchCost end
 table.insert(p.Pets,pet)
 return true,pet
end
return H
