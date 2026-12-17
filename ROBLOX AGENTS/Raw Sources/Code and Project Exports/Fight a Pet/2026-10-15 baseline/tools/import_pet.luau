local data = DATA_PLACEHOLDER
local storage = game:GetService('ReplicatedStorage')
local assets = storage:FindFirstChild('Assets') or Instance.new('Folder',storage)
assets.Name='Assets'
local pets = assets:FindFirstChild('PetModels') or Instance.new('Folder',assets)
pets.Name='PetModels'
local objects, errors = {}, {}
local allowed={Name=true,AnimationId=true,CFrame=true,C0=true,C1=true,Part0=true,Part1=true,PrimaryPart=true,
 size=true,Color3uint8=true,Transparency=true,Reflectance=true,Material=true,TextureID=true,ColorMap=true,
 NormalMap=true,RoughnessMap=true,MetalnessMap=true,AlphaMode=true,DoubleSided=true,CastShadow=true}
for i,node in data.nodes do
 local object
 if node.class=='MeshPart' then
  object=game:GetService('AssetService'):CreateMeshPartAsync(Content.fromUri(node.values.MeshId.v),{CollisionFidelity=Enum.CollisionFidelity.Box})
  for _,child in object:GetChildren() do child:Destroy() end
 else object=Instance.new(node.class) end
 objects[node.id]=object
 if i%25==0 then task.wait() end
end
for _,node in data.nodes do
 local object=objects[node.id]
 for prop,entry in node.values do
  if allowed[prop] then
   local ok,err=pcall(function()
    local v=entry.v
    if entry.t==16 then v=CFrame.new(table.unpack(v))
    elseif entry.t==14 then v=Vector3.new(table.unpack(v))
    elseif entry.t==12 or entry.t==26 then v=Color3.new(table.unpack(v))
    elseif entry.t==19 then v=objects[v] end
    object[({size='Size',Color3uint8='Color'})[prop] or prop]=v
   end)
   if not ok then table.insert(errors,node.path..'.'..prop..': '..tostring(err)) end
  end
 end
 if object:IsA('BasePart') then object.Anchored=true object.CanCollide=false object.Massless=true end
end
for _,node in data.nodes do if node.id~=data.root then objects[node.id].Parent=objects[node.parent] end end
local model=objects[data.root]
model.PrimaryPart=model.PrimaryPart or model:FindFirstChildWhichIsA('BasePart',true)
model:PivotTo(CFrame.new())
local _,size=model:GetBoundingBox()
model:ScaleTo(model:GetScale()*6/math.max(size.X,size.Y,size.Z))
model:SetAttribute('ProceduralIdle',data.proceduralIdle)
model:SetAttribute('SourceFile','Massive Animal Pack v1.rbxm')
local old=pets:FindFirstChild(data.name) if old then old:Destroy() end
model.Parent=pets
return {name=model.Name,descendants=#model:GetDescendants(),errors=errors}
