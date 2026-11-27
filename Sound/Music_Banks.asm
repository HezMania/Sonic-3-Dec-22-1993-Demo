; ROM $0C71A0-$0E0000 (end exclusive)
 if * <> $C71A0
  fatal "Section start moved: Sound/Music_Banks.asm"
 endif

Snd_Minib:
	binclude "Sound/Music/Sonic 3/Sonic 3 Miniboss.bin"	; whole_file_exact_match
Snd_FinalBoss:
	binclude "Sound/Music/Sonic 3/Final Boss.bin"	; whole_file_exact_match
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $0C7FF3 data
Snd_AIZ1:
	binclude "Sound/Music/AIZ1.bin"	; whole_file_exact_match
Snd_AIZ2:
	binclude "Sound/Music/AIZ2.bin"	; whole_file_exact_match
Snd_HCZ1:
	binclude "Sound/Music/HCZ1.bin"	; whole_file_exact_match
Snd_HCZ2:
	binclude "Sound/Music/HCZ2.bin"	; whole_file_exact_match
Snd_MGZ1:
	binclude "Sound/Music/MGZ1.bin"	; whole_file_exact_match
Snd_MGZ2:
	binclude "Sound/Music/MGZ2.bin"	; whole_file_exact_match
Snd_CNZ2:
	binclude "Sound/Music/CNZ2.bin"	; whole_file_exact_match
Snd_CNZ1:
	binclude "Sound/Music/CNZ1.bin"	; whole_file_exact_match
Snd_FBZ1:
	binclude "Sound/Music/Sonic 3/FBZ1.bin"	; whole_file_exact_match
Snd_FBZ2:
	binclude "Sound/Music/Sonic 3/FBZ2.bin"	; whole_file_exact_match
Snd_DDZ:
	binclude "Sound/Music/Sonic 3/DDZ.bin"	; whole_file_exact_match
	dc.b [45]$FF	; $0CFFD3 fill
Snd_ICZ2:
	binclude "Sound/Music/ICZ2.bin"	; whole_file_exact_match
Snd_ICZ1:
	binclude "Sound/Music/ICZ1.bin"	; whole_file_exact_match
Snd_LBZ2:
	binclude "Sound/Music/LBZ2.bin"	; whole_file_exact_match
Snd_LBZ1:
	binclude "Sound/Music/LBZ1.bin"	; whole_file_exact_match
Snd_MHZ1:
	binclude "Sound/Music/Sonic 3/MHZ1.bin"	; whole_file_exact_match
Snd_MHZ2:
	binclude "Sound/Music/Sonic 3/MHZ2.bin"	; whole_file_exact_match
Snd_SOZ1:
	binclude "Sound/Music/Sonic 3/SOZ1.bin"	; whole_file_exact_match
Snd_SOZ2:
	binclude "Sound/Music/Sonic 3/SOZ2.bin"	; whole_file_exact_match
Snd_LRZ1:
	binclude "Sound/Music/Sonic 3/LRZ1.bin"	; whole_file_exact_match
Snd_LRZ2:
	binclude "Sound/Music/Sonic 3/LRZ2.bin"	; whole_file_exact_match
Snd_SSZ:
	binclude "Sound/Music/Sonic 3/SSZ.bin"	; whole_file_exact_match
Snd_DEZ1:
	binclude "Sound/Music/Sonic 3/DEZ1.bin"	; whole_file_exact_match
Snd_DEZ2:
	binclude "Sound/Music/Sonic 3/DEZ2.bin"	; whole_file_exact_match
Snd_Minib_SK:
	binclude "Sound/Music/Sonic 3/Miniboss.bin"	; whole_file_exact_match
Snd_Boss:
	binclude "Sound/Music/Sonic 3/Zone Boss.bin"	; whole_file_exact_match
Snd_PachBonus:
	binclude "Sound/Music/Sonic 3/Pachinko.bin"	; whole_file_exact_match
Snd_SpecialS:
	binclude "Sound/Music/Sonic 3/Special Stage.bin"	; whole_file_exact_match
Snd_Results:
	binclude "Sound/Music/Sonic 3/Level Outro.bin"	; whole_file_exact_match
Snd_Menu:
	binclude "Sound/Music/Sonic 3/Menu.bin"	; whole_file_exact_match
	dc.b [60]$FF	; $0D7FC4 fill
Snd_SlotBonus:
	binclude "Sound/Music/Sonic 3/Slots.bin"	; whole_file_exact_match
Snd_GumBonus:
	binclude "Sound/Music/Gum Ball Machine.bin"	; whole_file_exact_match
Snd_Knux:
	binclude "Sound/Music/Sonic 3/Sonic 3 Knuckles.bin"	; whole_file_exact_match
Snd_ALZ:
	binclude "Sound/Music/Azure Lake.bin"	; whole_file_exact_match
Snd_BPZ:
	binclude "Sound/Music/Balloon Park.bin"	; whole_file_exact_match
Snd_DPZ:
	binclude "Sound/Music/Desert Palace.bin"	; whole_file_exact_match
Snd_CGZ:
	binclude "Sound/Music/Chrome Gadget.bin"	; whole_file_exact_match
Snd_EMZ:
	binclude "Sound/Music/Endless Mine.bin"	; whole_file_exact_match
Snd_Title:
	binclude "Sound/Music/Sonic 3/Sonic 3 Title.bin"	; whole_file_exact_match
Snd_S3Credits:
	binclude "Sound/Music/Sonic 3 Credits.bin"	; whole_file_exact_match
Snd_GameOver:
	binclude "Sound/Music/Sonic 3/Game Over.bin"	; whole_file_exact_match
Snd_Continue:
	binclude "Sound/Music/Sonic 3/Sonic 3 Continue.bin"	; whole_file_exact_match
Snd_1UP:
	binclude "Sound/Music/Sonic 3/Sonic 3 1UP.bin"	; whole_file_exact_match
Snd_Emerald:
	binclude "Sound/Music/Sonic 3/Chaos Emerald.bin"	; whole_file_exact_match
Snd_Invic:
	binclude "Sound/Music/Sonic 3/Sonic 3 Invincible.bin"	; whole_file_exact_match
Snd_2PMenu:
	binclude "Sound/Music/Competition Menu.bin"	; whole_file_exact_match
Snd_Drown:
	binclude "Sound/Music/Countdown.bin"	; whole_file_exact_match
Snd_PresSega:
	binclude "Sound/Music/Sonic 3/Sonic 3 Game Complete.bin"	; whole_file_exact_match
	dc.b [340]$FF	; $0DFEAC fill

 if * <> $E0000
  fatal "Section size changed: Sound/Music_Banks.asm"
 endif
