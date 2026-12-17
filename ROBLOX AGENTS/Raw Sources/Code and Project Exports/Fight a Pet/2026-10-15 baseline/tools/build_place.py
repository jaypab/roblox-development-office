"""Preserve the saved Studio place and replace only known script Source properties.

Writes a separate build; never overwrites the user's open fightApet.rbxl.
"""
import json, pathlib, struct
from inspect_assets import read, s, refs
from pack_pet import pet_chunks, references
from merge_animal_pack import append_pack
ROOT=pathlib.Path(__file__).resolve().parents[1]
source=ROOT/'fightApet.rbxl'
target=ROOT/'build'/'fightApet-current.rbxl'
chunks,classes,instances,parents=read(source)
scripts=json.loads((ROOT/'build'/'scripts.json').read_text(encoding='utf8'))
updates={x['parent']+'.'+x['name']:x['source'] for x in scripts}
seen=set()
def string(value):
 b=value.encode('utf8') if isinstance(value,str) else value
 return struct.pack('<I',len(b))+b
output=bytearray(source.read_bytes()[:32])
extra=[];extra_parents=[];extra_class_count=0
pet_path='ReplicatedStorage.Assets.PetModels.Chupacabra'
if not any(v['path']==pet_path for v in instances.values()):
 parent=next(r for r,v in instances.items() if v['path']=='ReplicatedStorage.Assets.PetModels')
 pet=json.loads((ROOT/'references'/'Chupacabra-studio.json').read_text())
 extra,extra_parents,extra_class_count=pet_chunks(pet,max(classes)+1,max(instances)+1,parent)
for path,value in updates.items():
 if any(v['path']==path for v in instances.values()):continue
 parent_path,name=path.rsplit('.',1)
 parent=next(r for r,v in instances.items() if v['path']==parent_path)
 node={'id':1,'parent':-1,'class':'ModuleScript','values':{'Name':{'t':1,'v':name},'Source':{'t':1,'v':value}}}
 added,pairs,count=pet_chunks({'root':1,'nodes':[node]},max(classes)+1+extra_class_count,max(instances)+1+len(extra_parents),parent)
 extra.extend(added);extra_parents.extend(pairs);extra_class_count+=count;seen.add(path)
if not any(v['path']=='ReplicatedStorage.animal pack' for v in instances.values()):
 parent=next(r for r,v in instances.items() if v['path']=='ReplicatedStorage')
 shared=next(raw for tag,raw in chunks if tag==b'SSTR')
 added,pairs,count,merged=append_pack(r'C:\roblox stuff\assets\Massive Animal Pack v1.rbxm',max(classes)+1+extra_class_count,max(instances)+1+len(extra_parents),parent,shared)
 extra.extend(added);extra_parents.extend(pairs);extra_class_count+=count
 chunks=[(tag,merged if tag==b'SSTR' else raw) for tag,raw in chunks]
struct.pack_into('<I',output,16,len(classes)+extra_class_count)
struct.pack_into('<I',output,20,len(instances)+len(extra_parents))
streaming_found=False
for tag,raw in chunks:
 if tag==b'PROP':
  cid=struct.unpack_from('<I',raw)[0];prop,k=s(raw,4)
  if classes[cid][0]=='Workspace' and prop==b'StreamingEnabled':streaming_found=True
if not streaming_found:
 cid=next(k for k,v in classes.items() if v[0]=='Workspace')
 extra.append((b'PROP',struct.pack('<I',cid)+string('StreamingEnabled')+b'\2'+bytes([1]*len(classes[cid][1]))))
for tag,raw in chunks:
 if tag==b'PRNT' and extra:
  for added_tag,added_raw in extra:
   output.extend(struct.pack('<4sIII',added_tag,0,len(added_raw),0));output.extend(added_raw)
  n=struct.unpack_from('<I',raw,1)[0]
  pairs=list(zip(refs(raw[5:5+n*4],n),refs(raw[5+n*4:],n)))+extra_parents
  raw=b'\0'+struct.pack('<I',len(pairs))+references([a for a,b in pairs])+references([b for a,b in pairs])
 if tag==b'PROP':
  cid=struct.unpack_from('<I',raw)[0]
  prop,k=s(raw,4)
  if classes[cid][0]=='Workspace' and prop==b'StreamingEnabled':
   assert raw[k]==2
   raw=raw[:k+1]+bytes([1]*len(classes[cid][1]))
  if prop==b'Source' and raw[k]==1:
   prefix=raw[:k+1]; k+=1; values=[]
   for rid in classes[cid][1]:
    value,k=s(raw,k); path=instances[rid]['path']
    if path in updates: value=updates[path]; seen.add(path)
    values.append(string(value))
   raw=prefix+b''.join(values)
 output.extend(struct.pack('<4sIII',tag,0,len(raw),0));output.extend(raw)
assert seen==set(updates),f'Missing script targets: {set(updates)-seen}'
target.write_bytes(output)
_,_,verified,_=read(target)
for path,expected in updates.items():
 actual=next(v['props']['Source'] for v in verified.values() if v['path']==path)
 assert actual==expected,path
assert len(verified)==len(instances)+len(extra_parents)
assert any(v['path']==pet_path for v in verified.values())
assert any(v['path']==pet_path+'.Animations.Walk' and v['props']['AnimationId']=='rbxassetid://101839855521067' for v in verified.values())
assert any(v['path']=='ReplicatedStorage.animal pack.Normal' for v in verified.values())
print(f'Built {target}: {len(verified)} instances, {len(seen)} verified script sources')
