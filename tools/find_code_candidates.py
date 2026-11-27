from pathlib import Path
import json,sys
from m68k import Decoder
ROOT=Path(__file__).resolve().parents[1]
d=json.loads((ROOT/'research/analysis.json').read_text());rom=next(ROOT.glob('*.bin')).read_bytes();decoder=Decoder(rom)
covered=bytearray(len(rom))
for a,v in d['code'].items():covered[int(a):int(a)+v['size']]=b'\1'*v['size']
for v in d['assets']:covered[v['start']:v['end']]=b'\1'*(v['end']-v['start'])
gaps=[];p=0x200
while p<0x40000:
    if covered[p]:p+=1;continue
    s=p
    while p<0x40000 and not covered[p]:p+=1
    gaps.append((s,p))
candidates=[]
for s,e in gaps:
    if s&1 or e-s<8:continue
    p=s;insns=[]
    while p<e:
        x=decoder.decode(p)
        if not x or p+x.size>e:break
        insns.append(x);p+=x.size
    if p==e and len(insns)>=3:
        candidates.append({'start':s,'end':e,'instructions':[x.text() for x in insns]})
(ROOT/'research/code_candidates.json').write_text(json.dumps(candidates,indent=2))
for c in candidates:print(hex(c['start']),hex(c['end']),len(c['instructions']),c['instructions'][:5])
