"""Verify the distributable contains every variant, rig and clip from the source pack."""
import sys,pathlib,struct
from collections import Counter
ROOT=pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from inspect_assets import read,s,refs,ints
source,source_classes,source_nodes,_=read(r'C:\roblox stuff\assets\Massive Animal Pack v1.rbxm')
chunks,classes,nodes,_=read(ROOT/'build'/'fightApet-current.rbxl')
pack=[v for v in nodes.values() if v['path'].startswith('ReplicatedStorage.animal pack')]
assert len(pack)==len(source_nodes)
def identity(node):
    path=node['path'].replace('AnimalPack','ReplicatedStorage.animal pack',1)
    return (path,node['class'],*(node['props'].get(p) for p in ('MeshId','TextureID','AnimationId')))
assert Counter(map(identity,source_nodes.values()))==Counter(map(identity,pack))
shared=next(raw for tag,raw in chunks if tag==b'SSTR')
shared_count=struct.unpack_from('<I',shared,4)[0]
for tag,raw in chunks:
    if tag!=b'PROP':continue
    cid=struct.unpack_from('<I',raw)[0];prop,k=s(raw,4);kind=raw[k];n=len(classes[cid][1]);data=raw[k+1:]
    if kind==19: assert all(r==-1 or r in nodes for r in refs(data,n)),prop
    if kind==28: assert all(r<shared_count for r in ints(data,n)),prop
    if kind==34:
        offset=n*4;count=struct.unpack_from('<I',data,offset)[0];offset+=4
        for _ in range(count): _,offset=s(data,offset)
        count=struct.unpack_from('<I',data,offset)[0];offset+=4
        assert all(r==-1 or r in nodes for r in refs(data[offset:offset+count*4],count)),prop
counts=Counter(v['class'] for v in pack)
normal=sum(v['class']=='Model' and '.Normal.' in v['path'] for v in pack)
print(f'Pack verified: {len(pack)} instances, {normal} normal models, {counts["Bone"]} bones, {counts["Animation"]} original clips; all references resolve')
