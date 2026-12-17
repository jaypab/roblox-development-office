"""Encode the small, explicitly exported pet property subset as Roblox chunks."""
import struct
from collections import defaultdict

def string(value):
    value=value.encode('utf8') if isinstance(value,str) else value
    return struct.pack('<I',len(value))+value

def interleave(values):
    rows=[struct.pack('>I',v & 0xffffffff) for v in values]
    return bytes(row[i] for i in range(4) for row in rows)

def references(values):
    last=0
    encoded=[]
    for value in values:
        delta=value-last
        encoded.append((delta<<1) ^ (delta>>31))
        last=value
    return interleave(encoded)

def floats(values):
    bits=[struct.unpack('<I',struct.pack('<f',v))[0] for v in values]
    return interleave([((v<<1)&0xffffffff)|(v>>31) for v in bits])

def values(kind,entries):
    if kind==1:return b''.join(string(v) for v in entries)
    if kind==2:return bytes(bool(v) for v in entries)
    if kind==4:return floats(entries)
    if kind==14:return b''.join(floats([v[i] for v in entries]) for i in range(3))
    if kind==16:
        return b''.join(b'\0'+struct.pack('<9f',*v[3:]) for v in entries)+b''.join(floats([v[i] for v in entries]) for i in range(3))
    if kind==18:return interleave(entries)
    if kind==19:return references(entries)
    if kind==26:return bytes(round(max(0,min(1,v[i]))*255) for i in range(3) for v in entries)
    raise ValueError(f'Unsupported exported property type {kind}')

def pet_chunks(data,first_class,first_ref,parent):
    nodes=data['nodes']
    ids={v['id']:first_ref+i for i,v in enumerate(nodes)}
    classes=defaultdict(list)
    for node in nodes:classes[node['class']].append(node)
    chunks=[]
    for cid,(name,group) in enumerate(classes.items(),first_class):
        chunks.append((b'INST',struct.pack('<I',cid)+string(name)+b'\0'+struct.pack('<I',len(group))+references([ids[v['id']] for v in group])))
        properties=group[0]['values']
        assert all(set(v['values'])==set(properties) for v in group)
        for prop,entry in properties.items():
            kind=entry['t']
            entries=[v['values'][prop]['v'] for v in group]
            if kind==19:entries=[ids.get(v,-1) for v in entries]
            chunks.append((b'PROP',struct.pack('<I',cid)+string(prop)+bytes([kind])+values(kind,entries)))
        if name=='Model' and data.get('proceduralIdle'):
            # Roblox AttributesSerialize: count, name, string type, string value.
            attrs=struct.pack('<I',1)+string('ProceduralIdle')+b'\2'+string(data['proceduralIdle'])
            chunks.append((b'PROP',struct.pack('<I',cid)+string('AttributesSerialize')+b'\1'+b''.join(string(attrs) for _ in group)))
    pairs=[(ids[v['id']],parent if v['id']==data['root'] else ids[v['parent']]) for v in nodes]
    return chunks,pairs,len(classes)
