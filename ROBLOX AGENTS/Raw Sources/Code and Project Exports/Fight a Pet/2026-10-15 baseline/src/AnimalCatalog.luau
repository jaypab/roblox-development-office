-- Models are discovered recursively; species names classify themes, never asset paths.
local Catalog={StandardMobs={{},{},{},{}},BossMobs={{},{},{},{}},Rejected={}}
local function names(text)
 local result={} for name in text:gmatch('[^|]+') do result[name:lower():gsub('[^%w]','')]=true end return result
end
local standards={
 names('Snail|Chicken|Pig|Cow|Bunny|Hamster|GuiennaPig|Pigeon|Muscovy Duck|Quokka|Pony|Goat|Frog|Capybara'),
 names('Dog|Cat|Fox|Turtle|Akita|Australian Cattle Dog|BichonFrise|Boston Terrier|Cavalier King Charles Spaniel|ChowChow|Dingo|English Bulldog|GoldenRetriver|Great Dane|Maltese|Papillon|Aardvark|Anteater|Badger|Bat|Binturong|Caracal|Fossa|HoneyBadger|Jackal|Koala|Lizard|Llama|Owl|Parrot|Kookaburra|Tanuki'),
 names('Bear|Polar Bear|Tiger|Lion|Gorilla|Rhino|Elephant|Bull|Horse|Wolf|Hyena|Yak|Zebra|Giraffee|Crocodile|Kangaroo|Ostrich|Emu|Cassowary|SecretaryBird|Shoebill|Albatross|Seal|Whale|Shark|Swordfish|Cobra|TripleCobra|Snake|Serval'),
 names('ARCHAEOPTERYX|ARGENTAVIS|AZHDARCHID|Ankylosaurus|Brachiosaurus|DIMETRODON|Gallimimus|Mamoth|MICRORAPTOR|Mosasaurus|PLESIOSAUR|PREHISTORIC_DRAGONFLY|PREHISTORIC_MOTH|PTERANODON|PTERODACTYL|QUETZALCOATLUS|SABER_TOOTHED_TIGER|STEGOSAURUS|Spinosaurus|Triceratops|Velicoraptor|YI_QI|QILIN|Unicorn|PEGASUS|Jackalope|Kappa|Raiju|Kitsune|CALADRIUS|SIMURGH|THUNDERBIRD|STYMPHALIANBIRD|GARUDA|HARPY|ROC|WINGED_IMP|GARGOYLE_BAT|MOTHMAN'),
}
local bosses={
 names('MINOTAUR|CERBERUS|Chupacabra'),
 names('MANTICORE|CHIREMA|CHIMERA|GRIFFIN|SPHINX|COCKATRICE|Fenrir|Bunyip|Dullahan'),
 names('KRAKEN|HYDRA|WYVERN|MEGALODON|Lindworm|Amphiptere'),
 names('CLASSICDRAGON|Dragon|LEVIATHAN|T-Rex'),
}
local function key(name) return name:lower():gsub('[^%w]','') end
-- Match variant labels/tokens, while retaining real species such as Goldfish.
local function variant(node)
 local k=key(node.Name)
 if k:find('diamond',1,true) then return true end
 if (k:sub(1,4)=='gold' or k:sub(-4)=='gold') and k~='goldfish' and k~='goldenretriver' and k~='goldenretriever' then return true end
 if k=='gold' or k=='golden' or k=='diamond' then return true end
 for token in node.Name:lower():gmatch('%a+') do if token=='gold' or token=='golden' or token=='diamond' then return true end end
 for _,attr in {'Variant','Mutation','Rarity'} do
  local v=node:GetAttribute(attr)
  if type(v)=='string' and (key(v)=='gold' or key(v)=='golden' or key(v)=='diamond') then return true end
 end
 return false
end
function Catalog.IsBase(model,root)
 local p=model
 while p and p~=root do if variant(p) then return false end p=p.Parent end
 return p==root and not variant(root)
end
function Catalog.Classify(name)
 local k=key(name)
 for tier,pool in bosses do if pool[k] then return 'BossMobs',tier end end
 -- New threatening fantasy names stay boss-only even before being explicitly listed.
 for _,word in {'dragon','wyvern','kraken','cerberus','leviathan','minotaur','hydra','demon'} do
  if k:find(word,1,true) and k~='leafyseadragon' and k~='prehistoricdragonfly' then return 'BossMobs',4 end
 end
 for tier,pool in standards do if pool[k] then return 'StandardMobs',tier end end
 -- Remaining imported fish/invertebrates are mid-tier wildlife.
 return 'StandardMobs',2
end
function Catalog.Scan(root)
 assert(root,'ReplicatedStorage["animal pack"] is missing')
 Catalog.Root=root Catalog.StandardMobs={{},{},{},{}} Catalog.BossMobs={{},{},{},{}} Catalog.Rejected={}
 local function walk(parent,blocked)
  for _,node in parent:GetChildren() do
   local excluded=blocked or variant(node)
   if node:IsA('Model') and node:FindFirstChildWhichIsA('BasePart',true) then
    if excluded then table.insert(Catalog.Rejected,node) else
     local group,tier=Catalog.Classify(node.Name)
     table.insert(Catalog[group][tier],{Template=node,Name=node.Name,Tier=tier,IsBoss=group=='BossMobs'})
    end
   else walk(node,excluded) end
  end
 end
 walk(root,variant(root))
 for _,group in {'StandardMobs','BossMobs'} do for tier,pool in Catalog[group] do
  table.sort(pool,function(a,b) return a.Template:GetFullName()<b.Template:GetFullName() end)
  assert(#pool>0,group..' has no normal animals in tier '..tier)
 end end
 return Catalog
end
function Catalog.Tier(stage) return math.min(4,math.floor((stage-1)/10)+1) end
function Catalog.Pick(stage,isBoss,rng)
 if not Catalog.Root then Catalog.Scan(game.ReplicatedStorage:FindFirstChild('animal pack')) end
 local tier=Catalog.Tier(stage) local pool=Catalog[isBoss and 'BossMobs' or 'StandardMobs'][tier]
 -- Recheck ancestry at selection time, so moving a template into a mutation group cannot leak it.
 local eligible={} for _,entry in pool do if entry.Template.Parent and Catalog.IsBase(entry.Template,Catalog.Root) then table.insert(eligible,entry) end end
 assert(#eligible>0,'No eligible normal animals in tier '..tier)
 return eligible[(rng or Random.new()):NextInteger(1,#eligible)]
end
return Catalog
