; Sonic 3 Dec 22, 1993 demo — byte-preserving split disassembly
; See README.md and research/REPORT.md for evidence and limitations.
 cpu 68000
 supmode on
 padding off
 page 0
 include "Symbols.asm"
 org 0

 include "General/Header.asm"
 include "General/Engine/Boot_Interrupts_Utilities.asm"
 include "General/Title/Code.asm"
 include "General/Special Stage/Code_Layouts.asm"
 include "General/Special Stage/Results.asm"
 include "General/Engine/Level_Utilities.asm"
 include "General/Sprites/Sonic/Code_2P.asm"
 include "General/Sprites/Sonic/Code.asm"
 include "General/Sprites/Tails/Code_2P.asm"
 include "General/Sprites/Tails/Code.asm"
 include "Levels/MGZ/Code/Boss_Transition.asm"
 include "General/Sprites/Knuckles/Code_Demo.asm"
 include "General/Sprites/Common/Objects_018286.asm"
 include "General/Objects/Objects_01A000.asm"
 include "General/Objects/Objects_01C000.asm"
 include "General/Objects/Objects_01E000.asm"
 include "General/Objects/Objects_020000.asm"
 include "General/Objects/Objects_022000.asm"
 include "General/Objects/Objects_024000.asm"
 include "General/Objects/Objects_026002.asm"
 include "General/Objects/Objects_028000.asm"
 include "General/Objects/Objects_02A000.asm"
 include "General/Objects/Objects_02C000.asm"
 include "General/Objects/Objects_02E002.asm"
 include "General/Objects/Objects_030002.asm"
 include "General/Objects/Objects_032002.asm"
 include "General/Objects/Objects_034002.asm"
 include "General/Objects/Objects_036002.asm"
 include "General/Objects/Objects_038000.asm"
 include "General/Objects/Objects_03A000.asm"
 include "General/Objects/Objects_03C000.asm"
 include "General/Objects/Objects_03E000.asm"
 include "General/Art_Banks.asm"
 include "Levels/Object_Ring_Layout_Tables.asm"
 include "General/Padding_ACB94.asm"
 include "Sound/Music_Banks.asm"
 include "Sound/DAC_Driver_Banks.asm"
 include "Sound/PCM_SFX_Bank.asm"

EndOfROM:
 if * <> $100000
  fatal "ROM size must remain 1 MiB"
 endif
 END
