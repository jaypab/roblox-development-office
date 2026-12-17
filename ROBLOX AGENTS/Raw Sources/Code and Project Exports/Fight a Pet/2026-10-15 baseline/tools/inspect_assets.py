import ctypes, struct, json, pathlib
Z=ctypes.CDLL(r'C:\Program Files\Git\mingw64\bin\libzstd.dll')
Z.ZSTD_decompress.argtypes=[ctypes.c_void_p,ctypes.c_size_t,ctypes.c_void_p,ctypes.c_size_t]
Z.ZSTD_decompress.restype=ctypes.c_size_t
def s(b,o):
 n=struct.unpack_from('<I',b,o)[0]; return b[o+4:o+4+n],o+4+n
def ints(b,n): return [int.from_bytes(bytes(b[j*n+i] for j in range(4)),'big') for i in range(n)]
def refs(b,n):
 out=[];last=0
 for x in ints(b,n): last+=(x>>1)^-(x&1);out.append(last)
 return out
def lz4(b):
 out=bytearray();i=0
 while i<len(b):
  t=b[i];i+=1;n=t>>4
  if n==15:
   while True:
    x=b[i];i+=1;n+=x
    if x!=255:break
  out.extend(b[i:i+n]);i+=n
  if i==len(b):break
  off=int.from_bytes(b[i:i+2],'little');i+=2;n=(t&15)+4
  if (t&15)==15:
   while True:
    x=b[i];i+=1;n+=x
    if x!=255:break
  for _ in range(n):out.append(out[-off])
 return bytes(out)
def read(path):
 b=pathlib.Path(path).read_bytes();o=32;chunks=[];classes={};inst={};parents={}
 while o<len(b):
  tag,c,u,_=struct.unpack_from('<4sIII',b,o);raw=b[o+16:o+16+(c or u)];o+=16+(c or u)
  if c:
   if raw[:4]==b'\x28\xb5\x2f\xfd':
    dest=ctypes.create_string_buffer(u);n=Z.ZSTD_decompress(dest,u,raw,len(raw));assert n==u;raw=dest.raw
   else:raw=lz4(raw);assert len(raw)==u
  chunks.append((tag,raw))
  if tag==b'INST':
   cid=struct.unpack_from('<I',raw)[0];cl,k=s(raw,4);fmt=raw[k];n=struct.unpack_from('<I',raw,k+1)[0];ids=refs(raw[k+5:],n);classes[cid]=(cl.decode(),ids,fmt)
   for rid in ids:inst[rid]={'class':cl.decode(),'props':{}}
 for tag,raw in chunks:
  if tag==b'PROP':
   cid=struct.unpack_from('<I',raw)[0];prop,k=s(raw,4);typ=raw[k];k+=1;prop=prop.decode();ids=classes[cid][1]
   if typ==1:
    for rid in ids:
     val,k=s(raw,k);inst[rid]['props'][prop]=val.decode('utf8',errors='replace')
  if tag==b'PRNT':
   n=struct.unpack_from('<I',raw,1)[0];parents.update(zip(refs(raw[5:5+n*4],n),refs(raw[5+n*4:],n)))
 def path(r):
  names=[]
  while r in inst:names.append(inst[r]['props'].get('Name',inst[r]['class']));r=parents.get(r,-1)
  return '.'.join(reversed(names))
 for r,v in inst.items():v['path']=path(r)
 return chunks,classes,inst,parents
if __name__=='__main__':
 root=pathlib.Path(__file__).resolve().parents[1]
 for name in ['Massive Animal Pack v1.rbxm','Ride A Pet 98% working.rbxl','FULL HUD UI PACK Simulator (1).rbxl']:
  chunks,classes,inst,parents=read(pathlib.Path(r'C:\roblox stuff\assets')/name)
  (root/'references'/(name+'.json')).write_text(json.dumps(inst,indent=2),encoding='utf8')
  types={}
  for tag,raw in chunks:
   if tag==b'PROP':
    p,k=s(raw,4);types.setdefault(raw[k],set()).add(p.decode())
  print(name, len(inst),'instances',json.dumps({k:list(v) for k,v in types.items()}))
