"""Produce evidence tables and a readable report from the final source build."""
from pathlib import Path
import json,csv,hashlib,collections,struct,re
from m68k import Decoder
ROOT=Path(__file__).resolve().parents[1]
d=json.loads((ROOT/'research/analysis.json').read_text())
s=json.loads((ROOT/'research/source_manifest.json').read_text())
z=json.loads((ROOT/'research/z80_analysis.json').read_text())
verification=json.loads((ROOT/'build/verification.json').read_text())
rom=(ROOT/d['rom']['file_name']).read_bytes();retail=(ROOT/'reference/s3-reference-built.bin').read_bytes()
code={int(a):v for a,v in d['code'].items()};owners={q:a for a,v in code.items() for q in range(a,a+v['size'])}
def save_csv(name,fields,rows):
    with (ROOT/'research'/name).open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(rows)
xrefs=[];unresolved=[]
def target_kind(t):
    if t in code:return 'decoded_code'
    if t in owners:return 'inside_instruction'
    if t>=0xff0000:return 'RAM_or_hardware'
    if not 0<=t<len(rom):return 'outside_supplied_ROM'
    for a in d['assets']:
        if a['start']<=t<a['end']:return 'asset_data: '+a['path']
    return 'retained_data_or_unclassified'
for a,v in code.items():
    for t,k in v['refs']:
        xrefs.append({'source':'%06X'%a,'target':'%08X'%t,'kind':k,'target_class':target_kind(t),'instruction':v['text']})
    for t in v['targets']:
        kind=target_kind(t)
        if kind not in ('decoded_code','RAM_or_hardware'):
            unresolved.append({'source':'%06X'%a,'target':'%08X'%t,'target_class':kind,'instruction':v['text']})
save_csv('cross_references.csv',['source','target','kind','target_class','instruction'],xrefs)
save_csv('unresolved_control_targets.csv',['source','target','target_class','instruction'],unresolved)
changes=[];dd=Decoder(rom);rd=Decoder(retail)
for a,v in code.items():
    ra=v['retail_address']
    if ra is None:continue
    x=dd.decode(a);y=rd.decode(ra)
    if x is None or y is None or x.size!=y.size:continue
    xb=bytearray(x.raw);yb=bytearray(y.raw)
    for p in x.reloc:xb[p]=0
    for p in y.reloc:yb[p]=0
    if xb!=yb:changes.append({'demo_address':'%06X'%a,'retail_address':'%06X'%ra,'demo':x.text(),'retail':y.text(),'evidence':'opcode/neighbor correspondence; inspect context before treating as same routine'})
save_csv('instruction_differences.csv',['demo_address','retail_address','demo','retail','evidence'],changes)
layouts=[]
for i in range(8):
    active=0x6896+i*0x408;copy=0xaab54+i*0x408;ra=0x6a0e0+i*0x408
    layouts.append({'stage':i+1,'active_address':'%06X'%active,'retained_copy_address':'%06X'%copy,'retail_address':'%06X'%ra,'content_bytes':0x406,'active_matches_retail':rom[active:active+0x406]==retail[ra:ra+0x406],'retained_copy_matches_retail':rom[copy:copy+0x406]==retail[ra:ra+0x406]})
save_csv('special_stage_layout_comparison.csv',list(layouts[0]),layouts)
counts=sum((collections.Counter(x['counts']) for x in s['segments']),collections.Counter())
assert sum(counts.values())==len(rom)
assert all(x['end']==y['start'] for x,y in zip(s['segments'],s['segments'][1:]))
assert s['segments'][0]['start']==0 and s['segments'][-1]['end']==len(rom)
for a in s['assets']:
    b=(ROOT/a['path']).read_bytes()
    assert b==rom[a['start']:a['end']]
assert verification['matches_original'] and verification['z80_driver_matches_original']
assert (ROOT/'build/Sonic3_Dec22_1993_Demo.bin').read_bytes()==rom
audit={'coverage_bytes':dict(counts),'all_rom_bytes_covered_once':True,'asset_slices_verified':len(s['assets']),'m68k_instruction_count':len(code),'z80_instruction_count':z['instructions'],'byte_identical_full_build':True,'byte_identical_z80_build':True,'unresolved_control_reference_count':len(unresolved),'unique_unresolved_control_targets':len({x['target'] for x in unresolved}),'sound_tail_c7182_matches_retail':rom[0xc7182:]==retail[0xc7182:0x100000],'runtime_tested':False}
(ROOT/'research/audit.json').write_text(json.dumps(audit,indent=2)+'\n')
report=f'''# Sonic 3 — December 22, 1993 demo: disassembly and discovery report

## Result and scope

This folder contains a fixed-layout, rebuildable split disassembly of the supplied
1,048,576-byte demo ROM. The 68000 code, separate Z80 driver source, extracted
assets, explicit data tables, and fill directives rebuild **byte for byte** to the
input ROM. The build does not wrap or copy the original ROM as an incbin.

The comparison baseline is **standalone retail Sonic 3**, assembled from `s3.asm`
in your `Sonic 3k` folder. That reference rebuilt exactly to its included `s3.bin`.
This is not a comparison against every regional revision or the separate Sonic &
Knuckles retail ROM. Names inherited from matching retail code are provisional
research labels; shared code can have a different role in the demo.

Complete byte coverage is not complete semantic understanding. Unclassified data
is retained explicitly, and indirect execution paths still require emulator
tracing before making exhaustive claims that something is unused.

## Verified build

| Property | Result |
|---|---|
| ROM size | 1,048,576 bytes |
| SHA-256 | `{d['rom']['sha256']}` |
| Decoded 68000 instructions | {len(code):,} |
| Decoded Z80 instructions | {z['instructions']:,} |
| Split 68000/data source sections | {len(s['segments'])} |
| Extracted asset files | {len(s['assets'])} |
| 68000 decoder reference check | 68,753 retail instructions, zero byte mismatches |
| Separate Z80 build | All 6,979 bytes match |
| Full ROM build | Exact byte comparison passes |
| Emulator/runtime test | Not performed |

The header still says `1993.NOV`; the December 22 date comes from the supplied
ROM identification, not a newly discovered internal date string.

## Findings confirmed from the bytes

### Additional player object with flight behavior

`$016C36–$018285` is an additional 5,712-byte player code/data block between the
MGZ boss-transition code and the air-countdown object. It is absent at that
position in standalone retail Sonic 3. Much of it derives from Sonic movement
code. Its placement, extra character paths, and flight behavior are consistent
with the early Knuckles object described in the release announcement.

Source: `General/Sprites/Knuckles/Code_Demo.asm`.

| Address | Static behavior |
|---|---|
| `$016C36` | Player entry and debug/normal dispatcher |
| `$016C8E` | Seven-entry state dispatch table |
| `$016E16` | Four movement-mode offsets |
| `$017014` | Air mode chooses ordinary motion or flight using object byte `$2F` |
| `$017060` | Flight vertical update; button presses, vertical acceleration, upper boundary |
| `$0170D8` | Flight horizontal control |
| `$01794C` | A/B/C press test and transition into the flight state |
| `$017994` | Initial horizontal flight speed, minimum magnitude `$400` |
| `$018224` | Art/DPLC loader |

This is a retained object, **not a restored playable Knuckles mode**. The mapping
pointer at `$016CB8` is `$11FD40`; the loader refers to `$1211B8` and `$342A60`, and
uses art base `$100000`. Those addresses lie outside this 1 MiB ROM. The source
preserves them rather than silently substituting final-release assets. Flight
semantics were read statically; no in-game execution of the object was tested.

### Demo front end and stage selection

The main loop at `$000734` dispatches through three longwords at `$000744`:

| Mode | Entry | Purpose |
|---|---|---|
| `$00` | `$0034FE` | Title screen |
| `$04` | `$004810` | Blue Spheres special stage |
| `$08` | `$0095EA` | Results screen |

The title selector around `$0040B6–$00411F` writes the selection to `$FFFE16` and
bounds it to eight choices; the corresponding retail selector bounds its choice
to three and stores it at `$FFFF86`. These are real operand changes, not merely
relocated addresses.

The Nemesis stream at `$0046C6–$00480E` expands to 704 bytes (22 tiles) containing
`PRESS START` and digits `0–9`. It is split as
`General/Title/Nemesis Art/Demo Stage Selector.bin`. The grayscale tile-order
preview is `research/Demo_Stage_Select_Tiles.png`; it is not a reconstructed
screen palette or mapping.

### Special-stage layouts and retained copies

The active pointer table at `$006876` selects eight layouts beginning at `$006896`.
Each layout's 1,030 content bytes matches its standalone retail counterpart.
The first seven entries include two following alignment bytes. The eighth ends
at `$0088D4`, where code follows immediately; the retail split file instead has
two `$FF` alignment bytes. That is an alignment difference, not altered sphere
placement.

Another complete copy of the eight layouts remains at `$0AAB54–$0ACB93`.
`special_stage_layout_comparison.csv` records both copies and exact comparisons.
The active code uses the earlier pointer table; the presence of the second copy
alone is not proof it can never be reached through another path.

### Level and sound leftovers

Numerous standard object routines and exact object-placement files survive,
including AIZ, HCZ, MGZ, CNZ, ICZ, LBZ and additional retained zone/competition
data. These are split under `Levels/` and indexed by `assets.csv`. No complete
retail zone tile/block/chunk file was recovered by the exact-file scan; retained
object placements do not imply that their normal stages remain playable.

The entire region `$0C7182–$0FFFFF` matches the retail reference at the same
addresses. This includes the identified music, DAC samples, uncompressed Z80
driver, Sega PCM and sound effects. These bytes are retained retail material,
not newly different music or sound effects.

### Disabled checksum check and stale references

The stored checksum is `${d['rom']['stored_checksum']:04X}`; the computed Genesis
word sum over `$200–$FFFFF` is `${d['rom']['computed_checksum']:04X}`. At `$0006D0`
and `$0006DC`, NOP pairs replace the checksum-loop/failure branches. The original
checksum value and patched instructions are intentionally preserved.

Some retained code refers to removed routines or former addresses. For example,
the debug path at `$016C7A` jumps to `$05CA74`, now inside retained art, and the
sound call at `$016E62` targets `$0015E2`, inside an existing instruction.
There are {len(unresolved)} recorded direct references to
{len({x['target'] for x in unresolved})} distinct non-code/interior/out-of-ROM
targets in the current classification. They are listed in
`unresolved_control_targets.csv`; they are not automatically repaired. Some
unclassified targets may require further analysis, so the CSV is an investigation
list rather than a blanket claim that every listed call is broken.

## Coverage and evidence

| Source representation | Bytes |
|---|---:|
| 68000 instructions | {counts['code']:,} |
| Extracted assets (includes the separately rebuilt Z80 driver) | {counts['asset']:,} |
| Symbolic data/pointer tables | {counts['table']:,} |
| Explicit remaining data bytes | {counts['data']:,} |
| Repeated fill bytes | {counts['fill']:,} |
| Total | {sum(counts.values()):,} |

`audit.json` verifies contiguous coverage and every extracted asset slice.
`cross_references.csv` separates branch, PC-relative, absolute and candidate
immediate references. Immediate values are not automatically proof of pointers.
`instruction_differences.csv` records operand changes in structurally matched
instructions; shared-code ancestry and ambiguous duplicate matches must be
considered before interpreting an entry as a behavioral change.

Remaining raw data directives include identified-but-unformatted tables and
unclassified bytes. Music/SFX sequences and compressed graphics remain binary
assets, as in the supplied standalone S3 reference. The Z80 source separates
reviewed instruction paths and dispatch tables from retained driver data.

The release announcement mentions faster special stages. This pass does **not**
claim a confirmed timing explanation: the matched initial rate `$1000`, rate
timer `$708`, and rate increment `$400` remain the same as retail. Establishing
the effective timing requires runtime tracing of the demo's scheduling.

## Build and edit

Run `build.bat` or `python build.py` in the project folder. Output:
`build/Sonic3_Dec22_1993_Demo.bin`. The build assembles the Z80 source first,
then the 68000 project, and records verification in `build/verification.json`.

For intentional modifications use `python build.py --allow-modified`; this
allows a different final hash but retains section-size checks. This is a
preservation-oriented fixed-layout project: expanding sections requires deliberate
pointer/layout work. Fixed section assertions detect unintended address shifts.
Do not run the research generators after hand-editing source: regeneration
overwrites generated source files. Ordinary builds never regenerate source.

## Attribution and external context

Routine names and reference organization derive from the supplied Sonic Retro
Sonic 3 / Sonic & Knuckles disassembly (Stealth, jman2050, and contributors).
The reference copy retains its original credits and licenses. Macro AS and
s3p2bin are bundled from that reference. The supplied ROM is the authoritative
input; generated source and research tooling were produced for this analysis.
KensSharp Nemesis was used locally to verify the demo selector-art stream.

External release context, kept separate from byte-level findings:
https://hiddenpalace.org/News/A_Blue_Sphere_Thanksgiving
'''
(ROOT/'research/REPORT.md').write_text(report,encoding='utf-8')
readme=f'''# Sonic 3 — December 22, 1993 demo

Rebuildable split disassembly of the supplied 1 MiB demo. The current build
matches the original ROM **byte for byte**.

## Build

Double-click **build.bat**, or run:

```powershell
python build.py
```

Python 3.8+ and Windows are required; the assembler is included.
Output: `build/Sonic3_Dec22_1993_Demo.bin`.

## Main files

| File/folder | Contents |
|---|---|
| `s3demo.asm` | Main assembly entry point |
| `Symbols.asm` | RAM/hardware names and preserved unresolved addresses |
| `General/` | Engine, title, special-stage, player and object source/assets |
| `General/Sprites/Knuckles/Code_Demo.asm` | Extra player object with early flight code |
| `Levels/` | Retained level-specific code and exact object/data assets |
| `Sound/Z80_Driver.asm` | Independently assembled Z80 driver |
| `Sound/` | Music, SFX, DAC and PCM assets |
| `research/REPORT.md` | Findings, ROM offsets, evidence and limitations |
| `research/assets.csv` | Extracted asset addresses and hashes |
| `research/symbols.csv` | ROM symbol index |
| `research/unresolved_control_targets.csv` | Stale or unresolved call/jump targets |
| `build/verification.json` | Final build verification |
| `reference/` | Isolated copy of your original S3k reference and verified S3 build |
| `tools/` | Reproducible research/generation scripts |

The original `F:\\SonLVL\\Dissasemblies\\Sonic 3k` project was not edited.

## Status

* {len(code):,} decoded 68000 instructions; {z['instructions']:,} decoded Z80 instructions.
* {len(s['assets'])} extracted assets; every ROM byte preserved by source, assets or explicit fill.
* Both the Z80 driver and complete ROM rebuild exactly.
* Some data and indirect references remain unclassified. No emulator testing was performed.
* This is a disassembly, not recovered original Sega source or a restored full game.

## Editing

Sources are editable, with fixed section boundaries to protect the original layout.
For intentional changes: `python build.py --allow-modified`.
Larger changes require deliberate relocation work. The original stale pointers,
missing art references, checksum mismatch and disabled checksum check are retained.

**Do not rerun `tools/analyze.py` or `tools/generate.py` after hand-editing source
unless you intend to regenerate it.** Normal builds use your existing source.

SHA-256: `{d['rom']['sha256']}`

See `research/REPORT.md` for the detailed comparison and the reference credits.
'''
(ROOT/'README.md').write_text(readme,encoding='utf-8')
print(json.dumps(audit,indent=2))
