"""Append the full imported pack while preserving raw mesh/bone/animation properties.

Reference and SharedString remapping follows rbx-dom's binary format:
https://dom.rojo.space/binary.html
"""
import struct
from inspect_assets import read, s, refs, ints
from pack_pet import references, interleave, string

def append_pack(path, first_class, first_ref, parent, base_shared):
    chunks, classes, instances, parents = read(path)
    ids = {rid:first_ref+i for i,rid in enumerate(instances)}
    class_ids = {cid:first_class+i for i,cid in enumerate(classes)}
    roots = [rid for rid in instances if parents.get(rid,-1)==-1]
    assert len(roots)==1
    root=roots[0]
    shared=next(raw for tag,raw in chunks if tag==b'SSTR')
    assert struct.unpack_from('<I',shared)[0]==0
    shared_offset=struct.unpack_from('<I',base_shared,4)[0]
    merged_shared=struct.pack('<II',0,shared_offset+struct.unpack_from('<I',shared,4)[0])+base_shared[8:]+shared[8:]
    def reference(value):
        assert value==-1 or value in ids, f'External reference {value}'
        return -1 if value==-1 else ids[value]
    added=[]
    for tag,raw in chunks:
        if tag==b'INST':
            cid=struct.unpack_from('<I',raw)[0]
            _,k=s(raw,4); n=len(classes[cid][1]); end=k+5+n*4
            raw=struct.pack('<I',class_ids[cid])+raw[4:k+5]+references([ids[rid] for rid in classes[cid][1]])+raw[end:]
        elif tag==b'PROP':
            cid=struct.unpack_from('<I',raw)[0]; prop,k=s(raw,4)
            kind=raw[k]; data=raw[k+1:]; n=len(classes[cid][1])
            if kind==19:
                data=references([reference(v) for v in refs(data,n)])
            elif kind==28:
                data=interleave([v+shared_offset for v in ints(data,n)])
            elif kind==34:
                # Content: source types, URI strings, object refs, external refs.
                offset=n*4
                count=struct.unpack_from('<I',data,offset)[0]; offset+=4
                for _ in range(count): _,offset=s(data,offset)
                count=struct.unpack_from('<I',data,offset)[0]; offset+=4
                end=offset+count*4
                data=data[:offset]+references([reference(v) for v in refs(data[offset:end],count)])+data[end:]
                assert struct.unpack_from('<I',data,end)[0]==0, 'External Content references unsupported'
            elif kind==1 and prop==b'Name' and root in classes[cid][1]:
                offset=0; values=[]
                for rid in classes[cid][1]:
                    value,offset=s(data,offset)
                    values.append(string('animal pack' if rid==root else value))
                data=b''.join(values)
            raw=struct.pack('<I',class_ids[cid])+raw[4:k+1]+data
        else:
            continue
        added.append((tag,raw))
    pairs=[(ids[rid], parent if parents.get(rid,-1)==-1 else ids[parents[rid]]) for rid in instances]
    return added,pairs,len(classes),merged_shared
