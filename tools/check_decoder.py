from pathlib import Path
import json,re,subprocess,os,collections
from m68k import Decoder
ROOT=Path(__file__).resolve().parents[1]
rom=(ROOT/'reference/s3-reference-built.bin').read_bytes()
rows=json.loads((ROOT/'research/retail_listing.json').read_text())
names=set('move movea moveq movem movep lea pea swap ext exg add adda addx addi addq sub suba subx subi subq cmp cmpa cmpm cmpi and andi or ori eor eori btst bset bclr bchg clr neg negx not tst tas nbcd abcd sbcd mulu muls divu divs asl asr lsl lsr rol ror roxl roxr nop reset stop rte rts rtr trap trapv link unlk chk illegal bra bsr'.split())
names.update('b'+c for c in 'hi ls cc cs ne eq vc vs pl mi ge lt gt le'.split())
names.update('db'+c for c in 't f ra hi ls cc cs ne eq vc vs pl mi ge lt gt le'.split())
names.update('s'+c for c in 't f hi ls cc cs ne eq vc vs pl mi ge lt gt le'.split())
names.update(['jsr','jmp'])
code={}; failed=[]; mismatch=[]
d=Decoder(rom)
for i,r in enumerate(rows[:-1]):
    tok=r['source'].split(';')[0].split()
    if not tok or not r['raw'] or tok[0].split('.')[0].lower() not in names: continue
    a=r['addr']; raw=r['raw'].replace(' ','')
    if not re.fullmatch('[0-9A-F]+',raw) or not rom[a:a+len(raw)//2]==bytes.fromhex(raw): continue
    ins=d.decode(a)
    if ins is None: failed.append((hex(a),r['source'])); continue
    n=rows[i+1]['addr']-a
    if n>0 and n!=ins.size: mismatch.append((hex(a),n,ins.size,r['source'],ins.text())); continue
    code[a]=ins
print('Decoded reference',len(code),'failures',len(failed),'size mismatch',len(mismatch))
print('Failed',failed[:30]);print('Mismatches',mismatch[:30])
out=[' cpu 68000',' supmode on',' padding off',' page 0']
last=0
for a,ins in sorted(code.items()):
    if a<last: continue
    out.extend([' org $%X'%a,' '+ins.text()]);last=a+ins.size
(ROOT/'research/decoder_check.asm').write_text('\n'.join(out)+'\n')
(ROOT/'research/retail_code.json').write_text(json.dumps({str(a):{'size':x.size,'text':x.text(),'reloc':x.reloc} for a,x in code.items()}))
env=dict(os.environ,AS_MSGPATH=str(ROOT/'reference/Sonic 3k/AS/Win32'),USEANSI='n')
asw=ROOT/'reference/Sonic 3k/AS/Win32/asw.exe'
cmd=[str(asw),'-q','-xx','-A','-E','research/decoder_check.log','-o','research/decoder_check.p','research/decoder_check.asm']
r=subprocess.run(cmd,cwd=ROOT,env=env,capture_output=True,text=True)
print('Assembler exit',r.returncode,r.stdout[-1000:],r.stderr[-1000:])
log=ROOT/'research/decoder_check.log'
if log.exists(): print(log.read_text(errors='replace')[:6500])
if r.returncode: raise SystemExit(1)
subprocess.run([str(asw.parent/'s3p2bin.exe'),'research/decoder_check.p','research/decoder_check.bin'],cwd=ROOT,check=True)
b=(ROOT/'research/decoder_check.bin').read_bytes(); diffs=[]
for a,ins in code.items():
    if b[a:a+ins.size]!=ins.raw: diffs.append((hex(a),ins.text(),ins.raw.hex(),b[a:a+ins.size].hex()))
print('Assembly byte mismatches',len(diffs),diffs[:50])
(ROOT/'research/decoder_validation.json').write_text(json.dumps({'tested_instructions':len(code),'decode_failures':failed,'size_mismatches':mismatch,'byte_mismatches':diffs},indent=2))
