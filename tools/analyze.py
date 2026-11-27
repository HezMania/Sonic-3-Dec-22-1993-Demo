"""Recover code, reference identities, exact assets, and static cross references."""
from pathlib import Path
import json,re,collections,bisect,hashlib,struct
from m68k import Decoder
ROOT=Path(__file__).resolve().parents[1]
demo_path=next(ROOT.glob('*.bin'))
rom=demo_path.read_bytes(); retail=(ROOT/'reference/s3-reference-built.bin').read_bytes()
rows=json.loads((ROOT/'research/retail_listing.json').read_text())
rcode={int(k):v for k,v in json.loads((ROOT/'research/retail_code.json').read_text()).items()}
matches=json.loads((ROOT/'research/exact_matches.json').read_text())
decoder=Decoder(rom); code={}; owner={}; evidence={}; conflicts=[]
# The retained 68000 area ends before the exact title-art block at $40000.
# Calls into stripped retail regions are recorded, not decoded as graphics.
CODE_LIMIT=0x40000
protected=bytearray(len(rom)); retail_data=bytearray(len(retail))
for i,r in enumerate(rows[:-1]):
    s=r['source'].split(';')[0]
    if re.search(r'\bdc\.[bwl]\s',s,re.I):
        start=r['addr'];end=rows[i+1]['addr']
        if 0<=start<end<=len(retail) and end-start<=2048:
            retail_data[start:end]=b'\x01'*(end-start)
for dp,rp,n in matches: protected[dp:dp+n]=retail_data[rp:rp+n]
mapping={}; structural=set(); rlabels=collections.defaultdict(list)
for r in rows:
    z=re.match(r'^([A-Za-z_][A-Za-z0-9_]*):',r['source'])
    if z: rlabels[r['addr']].append(z[1])
rcaddrs=sorted(rcode); mapped_data={}
for dp,rp,n in matches:
    for a in rcaddrs[bisect.bisect_left(rcaddrs,rp):bisect.bisect_left(rcaddrs,rp+n)]:
        d=dp+a-rp; size=rcode[a]['size']
        if a+size<=rp+n: mapping[d]=a
    for a in rlabels:
        if rp<=a<rp+n: mapped_data.setdefault(dp+a-rp,a)

def normalized(data,ins):
    b=bytearray(data[ins.address:ins.address+ins.size])
    for i in ins.reloc: b[i]=0
    return bytes(b)

# Extend exact instruction correspondences across relocation-only changes.
rd=Decoder(retail)
for repeat in range(8):
    added={}
    for da,ra in list(mapping.items()):
        di=decoder.decode(da)
        if not di: continue
        na=da+di.size; nr=ra+di.size
        for k in range(32):
            if na in mapping or nr not in rcode: break
            x=decoder.decode(na); y=rd.decode(nr)
            if not x or not y or x.size!=y.size or rom[na:na+2]!=retail[nr:nr+2]: break
            if normalized(rom,x)!=normalized(retail,y):structural.add(na)
            added[na]=nr; na+=x.size; nr+=y.size
        # The previous instruction address is known from the reference listing.
        idx=bisect.bisect_left(rcaddrs,ra)-1
        for backwards in range(128):
            if idx<0:break
            pr=rcaddrs[idx]; sz=rcode[pr]['size']; pd=da-sz
            if pr+sz==ra and pd not in mapping and pd>=0x200:
                x=decoder.decode(pd);y=rd.decode(pr)
                if x and y and x.size==sz and rom[pd:pd+2]==retail[pr:pr+2]:
                    added[pd]=pr
                    if normalized(rom,x)!=normalized(retail,y):structural.add(pd)
                    da,ra=pd,pr;idx-=1
                else:break
            else:break
    mapping.update(added)

queue=collections.deque((a,'retail_match') for a in sorted(mapping))
queue.extend((struct.unpack_from('>I',rom,p)[0],'vector') for p in range(4,256,4))
queue.extend((a,'manual_code_review') for a in (0x40B6,0x9ADA,0x1C216))
# Patched results branches bypass retained instructions. Decode those reviewed
# unreachable sequences as code too; ordinary reachability would omit them.
p=0x9ADA
while p<0x9B3C:
    reviewed=decoder.decode(p)
    if not reviewed or p+reviewed.size>0x9B3C:raise ValueError('Results code review boundary changed')
    queue.append((p,'manual_unreachable_code_review'));p+=reviewed.size
def valid(a): return 0x200<=a<CODE_LIMIT and not a&1
def walk_queue():
    while queue:
        a,why=queue.popleft()
        while valid(a):
            if a in code or protected[a]: break
            if a in owner: conflicts.append([a,owner[a],why]);break
            ins=decoder.decode(a)
            if not ins or any(p in owner or protected[p] for p in range(a,a+ins.size)): break
            code[a]=ins; evidence[a]=why
            for p in range(a,a+ins.size): owner[p]=a
            for target in ins.targets:
                if valid(target): queue.append((target,'direct_control_flow'))
            if ins.stop: break
            a+=ins.size; why='fallthrough'
walk_queue()

# Recover computed-jump tables whose entries are branch instructions or offsets.
jump_tables=[]
for round_ in range(4):
    old=len(code)
    for a,ins in list(code.items()):
        if not ins.indirect: continue
        for base,kind in ins.refs:
            if kind!='pc_index' or not valid(base): continue
            if base in code:
                p=base; count=0
                while count<256:
                    x=decoder.decode(p)
                    if not x or x.mnemonic not in ('bra.w','bra.s','jmp'): break
                    queue.append((p,'branch_table'));p+=x.size;count+=1
                if count>1: jump_tables.append({'dispatch':a,'base':base,'end':p,'kind':'branch_table'})
            # move.w table(pc,dN.w),dN followed by jmp table(pc,dN.w).
            # Offset-table bases normally equal the indexed JMP's PC base.
            p=base; targets=[]
            while p+2<CODE_LIMIT and p not in owner and len(targets)<256:
                off=struct.unpack_from('>h',rom,p)[0]; t=base+off
                if not valid(t) or protected[t] or t<=p or t>base+0x10000 or decoder.decode(t) is None: break
                targets.append(t);p+=2
                if p>=min(targets): break
            preceding=[code[aa] for aa in range(a-12,a,2) if aa in code and code[aa].mnemonic=='move.w' and (base,'pc_index') in code[aa].refs]
            if len(targets)>=2 and (p==min(targets) or preceding and p in code):
                for t in targets: queue.append((t,'relative_jump_table'))
                jump_tables.append({'dispatch':a,'base':base,'end':p,'kind':'word_offsets','targets':targets})
    walk_queue()
    if len(code)==old: break

# Follow pointers only when a relocated retail dc.l code pointer is proven.
pointer_rows=[r for r in rows if 'dc.l' in r['source']]
for dp,rp,n in matches:
    for r in pointer_rows:
        ra=r['addr']
        if not (rp<=ra<rp+n-3) or 'dc.l' not in r['source']: continue
        da=dp+ra-rp
        try: rt=struct.unpack_from('>I',retail,ra)[0]; dt=struct.unpack_from('>I',rom,da)[0]
        except struct.error: continue
        if rt in rcode and valid(dt): queue.append((dt,'retail_code_pointer'))
walk_queue()

# Object state routines store their next handler in the first object longword.
for _ in range(4):
    old=len(code)
    for a,ins in list(code.items()):
        if ins.mnemonic=='move.l' and re.fullmatch(r'#\$[0-9A-F]+,\(a[0-6]\)',ins.operands):
            target=int(ins.operands.split(',')[0][2:],16)
            if valid(target) and not protected[target]: queue.append((target,'object_handler_pointer'))
    walk_queue()
    if len(code)==old: break

labels={}; used=set()
for da,ra in sorted({**mapped_data,**mapping}.items()):
    choices=rlabels.get(ra,[])
    choices=[x for x in choices if not re.match(r'^(loc_|sub_|byte_|word_|dword_|off_|unk_|locret_|j_)',x)] or choices
    if not choices: continue
    label=choices[0]
    if re.match(r'^(loc_|sub_|byte_|word_|dword_|off_|unk_|locret_)',label): label=re.sub(r'_[0-9A-F]+$', '_%06X'%da,label)
    if label in used: label+='_%06X'%da
    used.add(label);labels[da]={'name':label,'retail_address':ra,'evidence':'opcode_structure_with_neighbor_anchors' if da in structural else 'exact_bytes_or_relocation_mask'}

# This extra player object is absent from the corresponding retail sequence.
# Shared Sonic code is ancestry, not proof that it is the Sonic player object.
for a,v in labels.items():
    if 0x16C36<=a<0x18286 and not v['name'].startswith(('loc_','sub_','byte_','word_','off_','locret_')):
        v['name']='DemoKnuckles_'+v['name'];v['evidence']='shared_code_ancestry_in_extra_player_object'
manual={0x40B6:'DemoTitle_StageSelector',0x46C6:'ArtNem_DemoStageSelector',0x6876:'Demo_SStage_LayoutPointers',0x84CE:'Demo_SStage_Layout8',0x16C36:'Obj_DemoKnuckles',0x16C80:'DemoKnuckles_Normal',0x16C8E:'DemoKnuckles_Index',0x16C9C:'DemoKnuckles_Init',0x16D5E:'DemoKnuckles_Control',0x16E16:'DemoKnuckles_MovementIndex',0x16FC8:'DemoKnuckles_MdNormal',0x17014:'DemoKnuckles_MdAir',0x17060:'DemoKnuckles_FlightVertical',0x170D8:'DemoKnuckles_FlightHorizontal',0x17132:'DemoKnuckles_MdRoll',0x1717C:'DemoKnuckles_MdJump',0x17994:'DemoKnuckles_StartFlight',0x1806A:'DemoKnuckles_AnimationIndex',0x18224:'DemoKnuckles_Load_PLC'}
for a,name in manual.items(): labels[a]={'name':name,'retail_address':mapping.get(a),'evidence':'manual_static_analysis'}
for a,name in {0x734:'Demo_MainLoop',0x744:'Demo_GameModeTable',0x1794C:'DemoKnuckles_FlightInput',0x17994:'DemoKnuckles_InitialFlightSpeed'}.items():
    labels[a]={'name':name,'retail_address':mapping.get(a),'evidence':'manual_static_analysis'}

# Exact whole-file asset recovery; keep original bytes and context paths.
assets=[]; seen=set(); refroot=ROOT/'reference/Sonic 3k'
for f in refroot.rglob('*.bin'):
    rel=f.relative_to(refroot).as_posix()
    if not rel.startswith(('General/','Levels/','Lockon S3/','Sound/')): continue
    b=f.read_bytes()
    if len(b)<24 or len(b)>len(rom) or len(set(b))<5: continue
    p=rom.find(b)
    while p!=-1:
        if not any(q in owner for q in range(p,p+len(b))):
            assets.append({'start':p,'end':p+len(b),'path':rel,'sha256':hashlib.sha256(b).hexdigest(),'evidence':'whole_file_exact_match'})
        p=rom.find(b,p+1)
# Prefer longest identities when identical/overlapping assets exist.
for start,end,path,why in [(0x46C6,0x480F,'General/Title/Nemesis Art/Demo Stage Selector.bin','Nemesis stream consumed through 480F; 704 output bytes'),(0x84CE,0x88D4,'General/Special Stage/Layout/S3 8 Demo.bin','1030 layout bytes identical to retail; excludes retail alignment fill')]:
    assets.append({'start':start,'end':end,'path':path,'sha256':hashlib.sha256(rom[start:end]).hexdigest(),'evidence':why})
assets.sort(key=lambda x:(-(x['end']-x['start']),x['path']))
selected=[]; intervals=[]
for a in assets:
    if any(a['start']<e and a['end']>s for s,e in intervals): continue
    selected.append(a);intervals.append((a['start'],a['end']))
selected.sort(key=lambda x:x['start'])
manifest={'rom':{'file_name':demo_path.name,'size':len(rom),'sha256':hashlib.sha256(rom).hexdigest(),'stored_checksum':struct.unpack_from('>H',rom,0x18e)[0],'computed_checksum':sum(struct.unpack('>%dH'%((len(rom)-512)//2),rom[512:]))&65535},'code':{str(a):{'size':x.size,'text':x.text(),'refs':x.refs,'targets':x.targets,'stop':x.stop,'indirect':x.indirect,'evidence':evidence[a],'retail_address':mapping.get(a)} for a,x in sorted(code.items())},'labels':labels,'assets':selected,'asset_candidates':assets,'jump_tables':jump_tables,'conflicts':conflicts}
(ROOT/'research/analysis.json').write_text(json.dumps(manifest,indent=2))
print('Instructions',len(code),'code bytes',len(owner),'labels',len(labels),'assets',len(selected),'asset bytes',sum(a['end']-a['start'] for a in selected),'conflicts',len(conflicts))
print('Code by 64K',[(hex(i),sum(x.size for a,x in code.items() if i<=a<i+65536)) for i in range(0,len(rom),65536)])
print('Unmatched code regions:')
unknown=[a for a in sorted(code) if a not in mapping]; groups=[]
for a in unknown:
    if groups and groups[-1][-1]+code[groups[-1][-1]].size==a:groups[-1].append(a)
    else:groups.append([a])
for g in sorted(groups,key=lambda g:-sum(code[a].size for a in g))[:30]:print(hex(g[0]),hex(g[-1]+code[g[-1]].size),len(g))
