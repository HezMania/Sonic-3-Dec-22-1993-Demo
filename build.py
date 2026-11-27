"""Build editable sources and verify against the archived demo; Python 3.8+."""
from pathlib import Path
import os,subprocess,hashlib,json,sys
from tools.as_object import read_image
ROOT=Path(__file__).resolve().parent
OUT=ROOT/'build';OUT.mkdir(exist_ok=True)
env=dict(os.environ,AS_MSGPATH=str(ROOT/'Build Tools'),USEANSI='n')
assembler=ROOT/'Build Tools/asw.exe';converter=ROOT/'Build Tools/s3p2bin.exe'
zlog=OUT/'z80.log'
if zlog.exists():zlog.unlink()
zr=subprocess.run([str(assembler),'-q','-xx','-A','-L','-olist','build/z80.lst','-o','build/z80.p','-E','build/z80.log','Sound/Z80_Driver.asm'],cwd=ROOT,env=env)
if zr.returncode:
    if zlog.exists():print(zlog.read_text(errors='replace'))
    raise SystemExit('Z80 assembly failed.')
zbytes=read_image(OUT/'z80.p',0x1B43)
(OUT/'z80_driver.bin').write_bytes(zbytes)
zmatch=zbytes==(ROOT/'Sound/Sonic 3 Z80 Sound Driver.bin').read_bytes()
log=OUT/'s3demo.log'
if log.exists():log.unlink()
args=[str(assembler),'-xx','-q','-A','-L','-olist','build/s3demo.lst','-o','build/s3demo.p','-E','build/s3demo.log','-i',str(ROOT),'s3demo.asm']
r=subprocess.run(args,cwd=ROOT,env=env)
if r.returncode:
    if log.exists():print(log.read_text(errors='replace'))
    raise SystemExit('Assembly failed; no new ROM was produced.')
subprocess.run([str(converter),'build/s3demo.p','build/Sonic3_Dec22_1993_Demo.bin'],cwd=ROOT,check=True)
output=OUT/'Sonic3_Dec22_1993_Demo.bin';b=output.read_bytes()
expected='5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731'
sha=hashlib.sha256(b).hexdigest()
result={'size_bytes':len(b),'sha256':sha,'expected_sha256':expected,'matches_original':sha==expected,'z80_driver_matches_original':zmatch,'z80_driver_size':len(zbytes)}
original=ROOT/'Sonic The Hedgehog 3 (Dec 22, 1993 demo).bin'
if original.exists():result['matches_supplied_rom_byte_for_byte']=b==original.read_bytes()
(OUT/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,indent=2))
if '--allow-modified' not in sys.argv and sha!=expected:
    raise SystemExit('Build differs from original. For intentional edits, build.py --allow-modified records the new hash.')
print('Build complete: '+str(output))
