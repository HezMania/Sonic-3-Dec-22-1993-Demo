# Sonic 3 — December 22, 1993 demo: disassembly and discovery report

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
| SHA-256 | `5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731` |
| Decoded 68000 instructions | 48,221 |
| Decoded Z80 instructions | 1,966 |
| Split 68000/data source sections | 38 |
| Extracted asset files | 439 |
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

The stored checksum is `$1221`; the computed Genesis
word sum over `$200–$FFFFF` is `$BD89`. At `$0006D0`
and `$0006DC`, NOP pairs replace the checksum-loop/failure branches. The original
checksum value and patched instructions are intentionally preserved.

Some retained code refers to removed routines or former addresses. For example,
the debug path at `$016C7A` jumps to `$05CA74`, now inside retained art, and the
sound call at `$016E62` targets `$0015E2`, inside an existing instruction.
There are 197 recorded direct references to
19 distinct non-code/interior/out-of-ROM
targets in the current classification. They are listed in
`unresolved_control_targets.csv`; they are not automatically repaired. Some
unclassified targets may require further analysis, so the CSV is an investigation
list rather than a blanket claim that every listed call is broken.

## Coverage and evidence

| Source representation | Bytes |
|---|---:|
| 68000 instructions | 179,496 |
| Extracted assets (includes the separately rebuilt Z80 driver) | 429,919 |
| Symbolic data/pointer tables | 876 |
| Explicit remaining data bytes | 74,334 |
| Repeated fill bytes | 363,951 |
| Total | 1,048,576 |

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

## Reference-material cleanup

The copied retail project and generated retail builds/listings have been removed
from this demo folder, together with their temporary comparison files and the
one-time scripts that required them. The report and comparison CSV/JSON results
are historical evidence of the completed analysis. Demo source, genuine assets
extracted from this demo, and required build dependencies remain. The original
sibling Sonic 3k project was not changed.
