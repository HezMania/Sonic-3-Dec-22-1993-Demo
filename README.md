# Sonic 3 Dec 22 1993 Demo
Sonic 3 Dec 22 1993 Demo

This folder contains the December 22, 1993 demo disassembly. The copied retail
Sonic 3k reference project, retail test builds/listings, temporary comparison files,
and reference-dependent reconstruction scripts have been removed.

Run `build.bat` or `python build.py` to assemble the demo. The assembler and
required support files remain in `Build Tools/` and `tools/as_object.py`.
Output: `build/Sonic3_Dec22_1993_Demo.bin`.

`General/`, `Levels/`, and `Sound/` contain source and assets from the demo,
including genuine leftovers that also occur in retail. `research/REPORT.md` and
the remaining research records document the completed comparison; they are not
an additional retail project. The retained inspection/generation tools operate
on the demo. `tools/z80.py` regenerates the Z80 source, so avoid running it over
manual edits. Normal builds do not regenerate source.

The separate `F:\SonLVL\Dissasemblies\Sonic 3k` folder is unchanged.
