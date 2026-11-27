"""Emit an editable, fixed-layout Macro AS split disassembly from analysis.json.

Generation is an explicit research operation. Normal builds never regenerate or
overwrite edited source and never copy the input ROM into the output.
"""
from pathlib import Path
import json,re,collections,shutil,csv,hashlib,bisect
ROOT=Path(__file__).resolve().parents[1]
d=json.loads((ROOT/'research/analysis.json').read_text())
rom=next(ROOT.glob('*.bin')).read_bytes()
code={int(a):v for a,v in d['code'].items()}; labels={int(a):v['name'] for a,v in d['labels'].items() if int(a)>=0x200}
labels.update({0:'Vectors',0x100:'Header',0x200:'ErrorTrap',0x206:'EntryPoint'})
owners={p:a for a,v in code.items() for p in range(a,a+v['size'])}
used={x.lower() for x in labels.values()}
def addlabel(a,prefix='loc'):
    if a in labels: return labels[a]
    name='%s_%06X'%(prefix,a)
    if name.lower() in used: name+='_demo'
    labels[a]=name;used.add(name.lower());return name
for a,v in code.items():
    for target,kind in v['refs']:
        if 0<=target<len(rom) and kind!='immediate':
            addlabel(target,'loc' if target in code else 'Data' if target not in owners else 'Unresolved')
    for target in v['targets']:
        if 0<=target<len(rom): addlabel(target,'loc' if target in code else 'Unresolved')
for table in d['jump_tables']:
    if table['kind']=='word_offsets':
        for target in table['targets']:addlabel(target,'loc' if target in code else 'Unresolved')

# Recover RAM/hardware symbol names from the verified reference symbol table.
symbols={}; listing=(ROOT/'reference/s3.lst').read_text(errors='replace')
for name,value in re.findall(r'\b([A-Z_][A-Z0-9_]*)\s*:\s*([0-9A-F]{6,16})\s+C\b',listing):
    n=int(value,16)&0xffffffff
    if 0xffff0000<=n<=0xffffffff or 0xa00000<=n<=0xc00020:
        if name not in ('RAM_START','RAM_END','END_OF_RAM') and not name.startswith(('_','LOC_','WORD_','BYTE_','OFF_')):
            symbols.setdefault(n,name)
used_hardware={}; aliases={}
for a in list(labels):
    if a in owners and owners[a]!=a:
        # Stale code targets are fixed addresses, not legitimate instruction labels.
        aliases[a]=labels.pop(a)
def symbol(a,kind=None):
    if a in aliases: return aliases[a]
    if a in labels: return labels[a]
    if a in symbols:
        used_hardware[a]=symbols[a];return symbols[a]
    return '$%X'%a
def instruction(a,v):
    text=v['text']; mnemonic,args=(text.split('\t',1)+[''])[:2] if '\t' in text else (text,'')
    for target,kind in v['refs']:
        if kind=='branch': args=re.sub(r'(?<![0-9A-F])\$%X(?![0-9A-F])'%target,symbol(target),args)
        elif kind in ('pc','pc_index'): args=args.replace('$%X(pc'%target,symbol(target)+'(pc')
        elif kind in ('abs_l','abs_w'): args=args.replace('($%X)'%target,'('+symbol(target)+')')
        elif kind=='immediate' and target in code and re.search(r',\(a[0-6]\)$',args): args=args.replace('#$%X,'%target,'#'+symbol(target)+',')
    text=mnemonic+('\t'+args if args else '')
    bad=[t for t in v['targets'] if 0<=t<len(rom) and t not in code]
    if bad:text+=' ; unresolved original control target '+','.join('$%06X'%t for t in bad)
    return text

def write(path,text):
    f=ROOT/path;f.parent.mkdir(parents=True,exist_ok=True);f.write_text(text,encoding='utf-8')
assets={};asset_manifest=[];used_paths=set()
for v in d['assets']:
    p=v['path'];start,end=v['start'],v['end']
    if p.lower() in used_paths:
        q=Path(p);p=q.with_name(q.stem+'_%06X'%start+q.suffix).as_posix()
    used_paths.add(p.lower()); f=ROOT/p;f.parent.mkdir(parents=True,exist_ok=True);f.write_bytes(rom[start:end])
    addlabel(start,'Asset');assets[start]={**v,'path':p};asset_manifest.append({**v,'path':p})

# Named code sections; later objects are divided at instruction-safe boundaries.
sections=[(0,'General/Header.asm'),(0x200,'General/Engine/Boot_Interrupts_Utilities.asm'),(0x34fe,'General/Title/Code.asm'),(0x4810,'General/Special Stage/Code_Layouts.asm'),(0x95ea,'General/Special Stage/Results.asm'),(0xa000,'General/Engine/Level_Utilities.asm'),(0x1140a,'General/Sprites/Sonic/Code_2P.asm'),(0x118e6,'General/Sprites/Sonic/Code.asm'),(0x13b92,'General/Sprites/Tails/Code_2P.asm'),(0x140ec,'General/Sprites/Tails/Code.asm'),(0x16aca,'Levels/MGZ/Code/Boss_Transition.asm'),(0x16c36,'General/Sprites/Knuckles/Code_Demo.asm'),(0x18286,'General/Sprites/Common/Objects_018286.asm')]
for a in range(0x1a000,0x40000,0x2000):
    while a in owners and owners[a]!=a: a+=2
    sections.append((a,'General/Objects/Objects_%06X.asm'%a))
sections.extend([(0x40000,'General/Art_Banks.asm'),(0xA0000,'Levels/Object_Ring_Layout_Tables.asm'),(0xACB94,'General/Padding_ACB94.asm'),(0xC71A0,'Sound/Music_Banks.asm'),(0xE0000,'Sound/DAC_Driver_Banks.asm'),(0xF8000,'Sound/PCM_SFX_Bank.asm')])
sections.sort(); sections.append((len(rom),None))
# Avoid cutting an included asset. Section names remain descriptive of the range.
for i,(a,p) in enumerate(sections[:-1]):
    for s,v in assets.items():
        if s<a<v['end']: sections[i]=(v['end'],p);break
sections.sort()

jtables={x['base']:x for x in d['jump_tables'] if x['kind']=='word_offsets'}
data_ptr={}
for a in (0x744,0x748,0x74C):data_ptr[a]=int.from_bytes(rom[a:a+4],'big')
rows=json.loads((ROOT/'research/retail_listing.json').read_text());matches=json.loads((ROOT/'research/exact_matches.json').read_text())
rp_rows=[r for r in rows if re.search(r'\bdc\.l\s',r['source'])]
for ds,rs,n in matches:
    for r in rp_rows:
        a=r['addr'];da=ds+a-rs
        if rs<=a<rs+n-3 and da not in owners:
            target=int.from_bytes(rom[da:da+4],'big')
            if target in labels or target in aliases:data_ptr[da]=target
boundaries=sorted(set(labels)|set(code)|set(assets)|set(jtables)|set(data_ptr)|{a for a,p in sections})
master=['; Sonic 3 Dec 22, 1993 demo — byte-preserving split disassembly','; See README.md and research/REPORT.md for evidence and limitations.',' cpu 68000',' supmode on',' padding off',' page 0',' include "Symbols.asm"',' org 0','']
segment_manifest=[]
for idx,(start,path) in enumerate(sections[:-1]):
    end=sections[idx+1][0]
    out=['; ROM $%06X-$%06X (end exclusive)'%(start,end),' if * <> $%X'%start,'  fatal "Section start moved: '+path+'"',' endif','']
    if 'Knuckles/Code_Demo' in path:
        out+=['; Additional player object absent from standalone retail Sonic 3.','; Most shared-routine names are ancestry hints, not original Sega symbols.','; Flight input: $1794C; vertical update: $17060; horizontal: $170D8.','; Original mapping/DPLC/art pointers include addresses outside this 1 MiB ROM.','; This preservation build retains those references unchanged.','']
    p=start; counts=collections.Counter()
    while p<end:
        if p in labels:out.append(labels[p]+':')
        if p in code:
            v=code[p];out.append('\t'+instruction(p,v)+'\t; $%06X'%p);counts['code']+=v['size'];p+=v['size'];continue
        if p in assets:
            v=assets[p]
            include_path='build/z80_driver.bin' if v['path']=='Sound/Sonic 3 Z80 Sound Driver.bin' else v['path']
            out.append('\tbinclude "'+include_path+'"\t; '+v['evidence'])
            for a in sorted(labels):
                if p<a<v['end']:out.append(labels[a]+' equ '+labels[p]+'+$%X'%(a-p))
            counts['asset']+=v['end']-p;p=v['end'];continue
        if p in jtables:
            v=jtables[p];base=p
            while p<v['end']:
                if p!=base and p in labels:out.append(labels[p]+':')
                target=base+int.from_bytes(rom[p:p+2],'big',signed=True)
                out.append('\tdc.w '+symbol(target)+'-'+symbol(base)+'\t; $%06X'%p)
                counts['table']+=2;p+=2
            continue
        if p in data_ptr and not any(q in labels or q in code for q in range(p+1,p+4)):
            out.append('\tdc.l '+symbol(data_ptr[p])+'\t; $%06X'%p);counts['table']+=4;p+=4;continue
        # Keep homogeneous erased areas concise, without changing fill bytes.
        stop=min(end,boundaries[bisect.bisect_right(boundaries,p)] if bisect.bisect_right(boundaries,p)<len(boundaries) else end)
        run=p+1
        while run<stop and rom[run]==rom[p]:run+=1
        if run-p>=32:
            n=min(run-p,1024);out.append('\tdc.b [%d]$%02X\t; $%06X fill'%(n,rom[p],p));counts['fill']+=n;p+=n;continue
        n=min(16,stop-p)
        out.append('\tdc.b '+','.join('$%02X'%x for x in rom[p:p+n])+'\t; $%06X data'%p)
        counts['data']+=n;p+=n
    out.extend(['',' if * <> $%X'%end,'  fatal "Section size changed: '+path+'"',' endif',''])
    write(path,'\n'.join(out));master.append(' include "'+path+'"')
    segment_manifest.append({'start':start,'end':end,'file':path,'counts':dict(counts)})
master.extend(['','EndOfROM:',' if * <> $100000','  fatal "ROM size must remain 1 MiB"',' endif',' END',''])
write('s3demo.asm','\n'.join(master))
sym=['; RAM/hardware names are carried over from the verified Sonic 3 reference.','; Fixed unresolved targets preserve dangling pointers found in this demo.']
for a,name in sorted(used_hardware.items()):sym.append(name+' equ $%X'%a)
for a,name in sorted(aliases.items()):sym.append(name+' equ $%X ; target inside another decoded instruction; investigate before using'%a)
write('Symbols.asm','\n'.join(sym)+'\n')
write('research/source_manifest.json',json.dumps({'segments':segment_manifest,'assets':asset_manifest,'symbols':labels,'interior_targets':aliases},indent=2))
for name,rows2,fields in [('symbols.csv',[{'address':'%06X'%a,'name':v} for a,v in sorted(labels.items())],['address','name']),('assets.csv',[{'start':'%06X'%v['start'],'end':'%06X'%v['end'],'path':v['path'],'sha256':v['sha256']} for v in asset_manifest],['start','end','path','sha256'])]:
    with (ROOT/'research'/name).open('w',newline='',encoding='utf-8') as f:w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows2)
buildtools=ROOT/'Build Tools';buildtools.mkdir(exist_ok=True)
for f in (ROOT/'reference/Sonic 3k/AS/Win32').iterdir():
    if f.is_file():shutil.copy2(f,buildtools/f.name)
shutil.copy2(ROOT/'reference/Sonic 3k/AS/AS.txt',buildtools/'AS-License.txt')
print('Generated',len(segment_manifest),'source sections;',len(asset_manifest),'asset files;',len(labels),'labels')
print('Coverage',dict(sum((collections.Counter(x['counts']) for x in segment_manifest),collections.Counter())))
