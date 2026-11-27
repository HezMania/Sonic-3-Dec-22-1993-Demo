from pathlib import Path
import hashlib, struct, json, re, collections
ROOT = Path(__file__).resolve().parents[1]
demo = next(ROOT.glob('*.bin')).read_bytes()
retail = (ROOT/'reference/s3-reference-built.bin').read_bytes()
def spans(a,b,anchor=32):
    index = collections.defaultdict(list)
    for p in range(0,len(b)-anchor+1,2): index[b[p:p+anchor]].append(p)
    matches=[]; p=0
    while p<=len(a)-anchor:
        candidates=index.get(a[p:p+anchor],[])
        if not candidates or len(candidates)>16: p+=2; continue
        best=None
        for q in candidates:
            n=anchor
            while p+n<len(a) and q+n<len(b) and a[p+n]==b[q+n]: n+=1
            if best is None or n>best[2]: best=(p,q,n)
        matches.append(best); p=(p+best[2]+1)&~1
    return matches
m=spans(demo,retail)
(ROOT/'research/exact_matches.json').write_text(json.dumps(m))
print('Matched spans',len(m),'bytes',sum(x[2] for x in m))
print('Largest',[(hex(p),hex(q),hex(n)) for p,q,n in sorted(m,key=lambda x:-x[2])[:40]])
print('By 64K',[(hex(i),sum(max(0,min(p+n,i+65536)-max(p,i)) for p,q,n in m)) for i in range(0,len(demo),65536)])
lines=(ROOT/'reference/s3.lst').read_text(errors='replace').splitlines()
pat=re.compile(r'^(?:\(\d+\))?\s*(\d+)/\s*([0-9A-F]+) : (.{20})(.*)$')
records=[]
for line in lines:
    z=pat.match(line)
    if z:
        lineno,addr,raw,src=z.groups()
        records.append({'line':int(lineno),'addr':int(addr,16),'raw':raw.strip(),'source':src})
(ROOT/'research/retail_listing.json').write_text(json.dumps(records))
print('Listing records',len(records)); print(records[2000:2005])
