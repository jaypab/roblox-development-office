from inspect_assets import *
import math
ROOT=pathlib.Path(__file__).resolve().parents[1]
def decode(t,b,n):
 def arr(offset=0,kind='f'):
  vals=ints(b[offset:offset+4*n],n)
  if kind=='f':return [struct.unpack('<f',struct.pack('<I',(v>>1)|((v&1)<<31)))[0] for v in vals]
  if kind=='i':return [(v>>1)^-(v&1) for v in vals]
  return vals
 if t==1:
  vals=[];k=0
  for _ in range(n):v,k=s(b,k);vals.append(v.decode('utf8',errors='replace'))
  return vals
 if t==2:return [bool(v) for v in b[:n]]
 if t in (3,4,11,18):return arr(kind={3:'i',4:'f'}.get(t,'u'))
 if t==5:return list(struct.unpack('<'+'d'*n,b))
 if t==19:return refs(b,n)
 if t in (12,13,14):return list(map(list,zip(*(arr(j*4*n) for j in range(2 if t==13 else 3)))))
 if t==26:return [[b[i]/255,b[n+i]/255,b[2*n+i]/255] for i in range(n)]
 if t==16:
  k=0;rot=[];axes=[(1,0,0),(0,1,0),(0,0,1),(-1,0,0),(0,-1,0),(0,0,-1)]
  for _ in range(n):
   v=b[k];k+=1
   if v==0:r=list(struct.unpack_from('<9f',b,k));k+=36
   else:
    x=axes[(v-1)//6];y=axes[(v-1)%6];z=(x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0]);r=[q for row in zip(x,y,z) for q in row]
   rot.append(r)
  pos=list(zip(*(arr(k+j*4*n) for j in range(3))))
  return [list(p)+r for p,r in zip(pos,rot)]
 if t==7:return [[a,c,d,e] for a,d,c,e in zip(arr(),arr(4*n),arr(8*n,'i'),arr(12*n,'i'))]
 if t==6:return list(map(list,zip(arr(),arr(4*n,'i'))))
 if t in (21,22):
  k=0;out=[];width=3 if t==21 else 5
  for _ in range(n):
   count=struct.unpack_from('<I',b,k)[0];k+=4;v=[]
   for _ in range(count):v.append(list(struct.unpack_from('<'+'f'*width,b,k)));k+=4*width
   out.append(v)
  return out
 if t==23:return [list(struct.unpack_from('<2f',b,i*8)) for i in range(n)]
 return None
def decoded(file):
 chunks,classes,inst,parents=read(file)
 for tag,raw in chunks:
  if tag!=b'PROP':continue
  cid=struct.unpack_from('<I',raw)[0];p,k=s(raw,4);t=raw[k];p=p.decode()
  if p in ['AttributesSerialize','SerializedOverrides','PhysicsData','TexturePack','MaterialVariantSerialized']:continue
  vals=decode(t,raw[k+1:],len(classes[cid][1]))
  if vals is not None:
   for rid,v in zip(classes[cid][1],vals):inst[rid].setdefault('values',{})[p]={'t':t,'v':v}
 for rid,v in inst.items():v['id']=rid;v['parent']=parents.get(rid,-1)
 return inst
if __name__=='__main__':
 a=decoded(r'C:\roblox stuff\assets\Massive Animal Pack v1.rbxm')
 selected=['Cat','Bunny','Wolf','Lion','GRIFFIN','T-Rex','CLASSICDRAGON','Bear','Chupacabra']
 manifest=[]
 for name in selected:
  root=next(v for v in a.values() if v['class']=='Model' and v['path'].startswith('AnimalPack.Normal.') and v['values']['Name']['v']==name)
  nodes=[v for v in a.values() if v['path']==root['path'] or v['path'].startswith(root['path']+'.')]
  for v in nodes:v.pop('props',None)
  data={'name':name,'root':root['id'],'nodes':nodes}
  if name=='Chupacabra':
   data['proceduralIdle']='Chupacabra'
   for node in nodes:
    if node['class']=='Animation' and node['values']['Name']['v']=='Walk':
     node['values']['AnimationId']['v']='rbxassetid://101839855521067'
  (ROOT/'build'/(name+'.json')).write_text(json.dumps(data,allow_nan=False),encoding='utf8');manifest.append({'name':name,'nodes':len(nodes),'source':root['path']})
 b=decoded(r'C:\roblox stuff\assets\Ride A Pet 98% working.rbxl')
 constraints=[v for v in b.values() if v['class'] in ['AlignOrientation','AlignPosition','RigidConstraint'] or v['props'].get('Name') in ['GuardianMover','GuardianTurner']]
 (ROOT/'references'/'mount-constraints.json').write_text(json.dumps(constraints,indent=2),encoding='utf8')
 for v in b.values():
  if v['props'].get('Name') in ['PetRiding','PetMovement','MountAndDismount','RideCollisionGuard','PetRideSurface'] and 'Source' in v['props']:
   (ROOT/'references'/(v['props']['Name']+'.luau')).write_text(v['props']['Source'],encoding='utf8')
 c=decoded(r'C:\roblox stuff\assets\FULL HUD UI PACK Simulator (1).rbxl')
 ui=[v for v in c.values() if v['class'] in ['UIGradient','UICorner','UIStroke','ImageLabel','ImageButton','TextLabel']]
 (ROOT/'references'/'ui-style.json').write_text(json.dumps(ui,indent=2),encoding='utf8')
 print(json.dumps(manifest,indent=2))
 print('Mount constraints:',[(v['path'],v['class'],v.get('values')) for v in constraints])

