; ROM $040000-$0A0000 (end exclusive)
 if * <> $40000
  fatal "Section start moved: General/Art_Banks.asm"
 endif

ArtUnc_SStageSonic:
	binclude "General/Sprites/Sonic/Art/SStage Sonic.bin"	; whole_file_exact_match
Data_04017A equ ArtUnc_SStageSonic+$17A
Data_040250 equ ArtUnc_SStageSonic+$250
Data_040272 equ ArtUnc_SStageSonic+$272
Data_040296 equ ArtUnc_SStageSonic+$296
Data_0402C6 equ ArtUnc_SStageSonic+$2C6
Data_0402E0 equ ArtUnc_SStageSonic+$2E0
Map_SStageSonic:
	dc.b $00,$30,$00,$32,$00,$40,$00,$4E,$00,$62,$00,$76,$00,$8A,$00,$9E	; $041380 data
	dc.b $00,$B2,$00,$C6,$00,$CE,$00,$D6	; $041390 data
PLC_SStageSonic:
	dc.b $00,$18,$00,$C6,$00,$CC,$00,$D2,$00,$DA,$00,$E2,$00,$EA,$00,$F2	; $041398 data
	dc.b $00,$FA,$01,$02,$01,$06,$01,$0A	; $0413A8 data
word_0413B0:
	dc.b $00,$00	; $0413B0 data
word_0413B2:
	dc.b $00,$02,$DD,$0F,$00,$00,$FF,$F0,$FD,$08,$00,$10,$FF,$F2	; $0413B2 data
word_0413C0:
	dc.b $00,$02,$D5,$0F,$00,$00,$FF,$F0,$F5,$09,$00,$10,$FF,$F1	; $0413C0 data
word_0413CE:
	dc.b $00,$03,$D5,$0F,$00,$00,$FF,$F0,$F5,$08,$00,$10,$FF,$F2,$FD,$05	; $0413CE data
	dc.b $00,$13,$FF,$F2	; $0413DE data
word_0413E2:
	dc.b $00,$03,$D5,$0F,$00,$00,$FF,$F0,$F5,$08,$00,$10,$FF,$F2,$FD,$05	; $0413E2 data
	dc.b $00,$13,$FF,$F2	; $0413F2 data
word_0413F6:
	dc.b $00,$03,$D5,$0F,$00,$00,$FF,$EE,$F5,$08,$00,$10,$FF,$F6,$FD,$01	; $0413F6 data
	dc.b $00,$13,$FF,$F6	; $041406 data
word_04140A:
	dc.b $00,$03,$D5,$0F,$08,$00,$FF,$EF,$F5,$08,$08,$10,$FF,$F7,$FD,$05	; $04140A data
	dc.b $08,$13,$FF,$FF	; $04141A data
word_04141E:
	dc.b $00,$03,$D5,$0F,$08,$00,$FF,$EF,$F5,$08,$08,$10,$FF,$F7,$FD,$05	; $04141E data
	dc.b $08,$13,$FF,$FF	; $04142E data
word_041432:
	dc.b $00,$03,$D5,$0F,$08,$00,$FF,$F0,$F5,$08,$08,$10,$FF,$F0,$FD,$01	; $041432 data
	dc.b $08,$13,$00,$00	; $041442 data
word_041446:
	dc.b $00,$01,$DA,$0F,$00,$00,$FF,$F0	; $041446 data
word_04144E:
	dc.b $00,$01,$DA,$0F,$00,$00,$FF,$F0	; $04144E data
word_041456:
	dc.b $00,$01,$DA,$0F,$00,$00,$FF,$F0	; $041456 data
word_04145E:
	dc.b $00,$02,$F0,$00,$20,$10	; $04145E data
word_041464:
	dc.b $00,$02,$F0,$13,$50,$23	; $041464 data
word_04146A:
	dc.b $00,$03,$F0,$29,$20,$39,$30,$3C	; $04146A data
word_041472:
	dc.b $00,$03,$F0,$40,$20,$50,$30,$53	; $041472 data
word_04147A:
	dc.b $00,$03,$F0,$57,$20,$67,$10,$6A	; $04147A data
word_041482:
	dc.b $00,$03,$F0,$29,$20,$39,$30,$3C	; $041482 data
word_04148A:
	dc.b $00,$03,$F0,$40,$20,$50,$30,$53	; $04148A data
word_041492:
	dc.b $00,$03,$F0,$57,$20,$67,$10,$6A	; $041492 data
word_04149A:
	dc.b $00,$01,$F0,$6C	; $04149A data
word_04149E:
	dc.b $00,$01,$F0,$7C	; $04149E data
word_0414A2:
	dc.b $00,$01,$F0,$8C	; $0414A2 data
ArtUnc_SStageTails:
	binclude "General/Sprites/Tails/Art/SStage Tails.bin"	; whole_file_exact_match
Map_SStageTails:
	dc.b $00,$30,$00,$4A,$00,$58,$00,$6C,$00,$80,$00,$94,$00,$A8,$00,$BC	; $042406 data
	dc.b $00,$D0,$00,$32,$00,$3A,$00,$42	; $042416 data
PLC_SStageTails:
	dc.b $00,$18,$00,$D8,$00,$DE,$00,$E6,$00,$EE,$00,$F6,$00,$FE,$01,$06	; $04241E data
	dc.b $01,$0E,$00,$CC,$00,$D0,$00,$D4	; $04242E data
word_042436:
	dc.b $00,$00	; $042436 data
word_042438:
	dc.b $00,$01,$DD,$0B,$00,$00,$FF,$F4	; $042438 data
word_042440:
	dc.b $00,$01,$DD,$0B,$00,$00,$FF,$F4	; $042440 data
word_042448:
	dc.b $00,$01,$DD,$0B,$00,$00,$FF,$F4	; $042448 data
word_042450:
	dc.b $00,$02,$E1,$0C,$00,$00,$FF,$F4,$E9,$0B,$00,$04,$FF,$F4	; $042450 data
word_04245E:
	dc.b $00,$03,$DD,$0C,$00,$00,$FF,$F3,$E5,$0B,$00,$04,$FF,$F3,$05,$08	; $04245E data
	dc.b $00,$10,$FF,$F3	; $04246E data
word_042472:
	dc.b $00,$03,$DD,$0C,$00,$00,$FF,$F4,$E5,$0B,$00,$04,$FF,$F4,$05,$04	; $042472 data
	dc.b $00,$10,$FF,$F4	; $042482 data
word_042486:
	dc.b $00,$03,$DD,$0B,$00,$00,$FF,$F5,$FD,$08,$00,$0C,$FF,$F5,$05,$04	; $042486 data
	dc.b $00,$0F,$FF,$F5	; $042496 data
word_04249A:
	dc.b $00,$03,$DD,$0C,$00,$00,$FF,$F4,$E5,$0B,$00,$04,$FF,$F4,$05,$00	; $04249A data
	dc.b $00,$10,$FF,$F4	; $0424AA data
word_0424AE:
	dc.b $00,$03,$DD,$0C,$08,$00,$FF,$EC,$E5,$0B,$08,$04,$FF,$F4,$05,$04	; $0424AE data
	dc.b $08,$10,$FF,$FC	; $0424BE data
word_0424C2:
	dc.b $00,$03,$DD,$0B,$08,$00,$FF,$F3,$FD,$08,$08,$0C,$FF,$F3,$05,$04	; $0424C2 data
	dc.b $08,$0F,$FF,$FB	; $0424D2 data
word_0424D6:
	dc.b $00,$03,$DD,$0C,$08,$00,$FF,$EC,$E5,$0B,$08,$04,$FF,$F4,$05,$00	; $0424D6 data
	dc.b $08,$10,$00,$04	; $0424E6 data
word_0424EA:
	dc.b $00,$01,$B0,$00	; $0424EA data
word_0424EE:
	dc.b $00,$01,$B0,$0C	; $0424EE data
word_0424F2:
	dc.b $00,$01,$B0,$18	; $0424F2 data
word_0424F6:
	dc.b $00,$02,$30,$24,$B0,$28	; $0424F6 data
word_0424FC:
	dc.b $00,$03,$30,$34,$B0,$38,$20,$44	; $0424FC data
word_042504:
	dc.b $00,$03,$30,$47,$B0,$4B,$10,$57	; $042504 data
word_04250C:
	dc.b $00,$03,$B0,$59,$20,$65,$10,$68	; $04250C data
word_042514:
	dc.b $00,$03,$30,$6A,$B0,$6E,$00,$7A	; $042514 data
word_04251C:
	dc.b $00,$03,$30,$47,$B0,$4B,$10,$57	; $04251C data
word_042524:
	dc.b $00,$03,$B0,$59,$20,$65,$10,$68	; $042524 data
word_04252C:
	dc.b $00,$03,$30,$6A,$B0,$6E,$00,$7A	; $04252C data
ArtUnc_SStageTailstails:
	binclude "General/Sprites/Tails/Art/SStage Tails tails.bin"	; whole_file_exact_match
Map_SStageTailstails:
	dc.b $00,$3C,$00,$3E,$00,$46,$00,$4E,$00,$56,$00,$5E,$00,$66,$00,$6E	; $042C34 data
	dc.b $00,$76,$00,$7E,$00,$86,$00,$8E,$00,$96,$00,$9E,$00,$A6	; $042C44 data
PLC_SStageTailstails:
	dc.b $00,$1E,$00,$90,$00,$94,$00,$98,$00,$9C,$00,$A0,$00,$A4,$00,$A8	; $042C52 data
	dc.b $00,$AC,$00,$B0,$00,$B4,$00,$B8,$00,$BC,$00,$C0,$00,$C4	; $042C62 data
word_042C70:
	dc.b $00,$00	; $042C70 data
word_042C72:
	dc.b $00,$01,$EA,$06,$00,$00,$FF,$F8	; $042C72 data
word_042C7A:
	dc.b $00,$01,$F2,$0A,$00,$00,$FF,$F8	; $042C7A data
word_042C82:
	dc.b $00,$01,$FA,$09,$00,$00,$FF,$F8	; $042C82 data
word_042C8A:
	dc.b $00,$01,$F2,$06,$00,$00,$FF,$F8	; $042C8A data
word_042C92:
	dc.b $00,$01,$EA,$07,$00,$00,$FF,$F8	; $042C92 data
word_042C9A:
	dc.b $00,$01,$EA,$0A,$00,$00,$FF,$F0	; $042C9A data
word_042CA2:
	dc.b $00,$01,$EA,$06,$00,$00,$FF,$F8	; $042CA2 data
word_042CAA:
	dc.b $00,$01,$EA,$06,$08,$00,$FF,$F8	; $042CAA data
word_042CB2:
	dc.b $00,$01,$F2,$0A,$08,$00,$FF,$F0	; $042CB2 data
word_042CBA:
	dc.b $00,$01,$FA,$09,$00,$00,$FF,$F0	; $042CBA data
word_042CC2:
	dc.b $00,$01,$F2,$06,$08,$00,$FF,$F8	; $042CC2 data
word_042CCA:
	dc.b $00,$01,$EA,$07,$08,$00,$FF,$F8	; $042CCA data
word_042CD2:
	dc.b $00,$01,$EA,$0A,$08,$00,$FF,$F8	; $042CD2 data
word_042CDA:
	dc.b $00,$01,$EA,$06,$08,$00,$FF,$F8	; $042CDA data
word_042CE2:
	dc.b $00,$01,$50,$00	; $042CE2 data
word_042CE6:
	dc.b $00,$01,$80,$06	; $042CE6 data
word_042CEA:
	dc.b $00,$01,$50,$0F	; $042CEA data
word_042CEE:
	dc.b $00,$01,$50,$15	; $042CEE data
word_042CF2:
	dc.b $00,$01,$70,$1B	; $042CF2 data
word_042CF6:
	dc.b $00,$01,$80,$23	; $042CF6 data
word_042CFA:
	dc.b $00,$01,$50,$2C	; $042CFA data
word_042CFE:
	dc.b $00,$01,$50,$00	; $042CFE data
word_042D02:
	dc.b $00,$01,$80,$06	; $042D02 data
word_042D06:
	dc.b $00,$01,$50,$32	; $042D06 data
word_042D0A:
	dc.b $00,$01,$50,$15	; $042D0A data
word_042D0E:
	dc.b $00,$01,$70,$1B	; $042D0E data
word_042D12:
	dc.b $00,$01,$80,$23	; $042D12 data
word_042D16:
	dc.b $00,$01,$50,$2C	; $042D16 data
ArtNem_SphereTest:
	binclude "General/Special Stage/Nemesis Art/Shadow.bin"	; whole_file_exact_match
ArtNem_GetBlueSpheres:
	binclude "General/Special Stage/Nemesis Art/Get Blue Spheres.bin"	; whole_file_exact_match
ArtNem_GBSArrow:
	binclude "General/Special Stage/Nemesis Art/Get Blue Spheres Arrow.bin"	; whole_file_exact_match
ArtNem_SStageDigits:
	binclude "General/Special Stage/Nemesis Art/Digits.bin"	; whole_file_exact_match
ArtNem_SStageIcons:
	binclude "General/Special Stage/Nemesis Art/Icons.bin"	; whole_file_exact_match
ArtNem_SStageSphere:
	binclude "General/Special Stage/Nemesis Art/Sphere.bin"	; whole_file_exact_match
ArtNem_SStageRing:
	binclude "General/Special Stage/Nemesis Art/Ring.bin"	; whole_file_exact_match
ArtKosM_SStageChaosEmerald:
	binclude "General/Special Stage/KosinskiM Art/Special Stage Chaos Emerald.bin"	; whole_file_exact_match
MapEni_SStageBG:
	binclude "General/Special Stage/Enigma Map/BG.bin"	; whole_file_exact_match
ArtNem_SStageBG:
	binclude "General/Special Stage/Nemesis Art/BG.bin"	; whole_file_exact_match
MapUnc_SStageLayout:
	binclude "General/Special Stage/Uncompressed Map/Layout S3.bin"	; whole_file_exact_match
ArtNem_SStageLayout:
	binclude "General/Special Stage/Nemesis Art/Layout.bin"	; whole_file_exact_match
SStage_PerspectiveMapPtrs:
	dc.b $00,$04,$B9,$C6,$00,$04,$BF,$66,$00,$04,$C5,$06,$00,$04,$CA,$A6	; $04B96A data
	dc.b $00,$04,$D0,$46,$00,$04,$D5,$E6,$00,$04,$DB,$86,$00,$04,$E1,$26	; $04B97A data
	dc.b $00,$04,$B9,$C6,$00,$04,$BF,$66,$00,$04,$C5,$06,$00,$04,$CA,$A6	; $04B98A data
	dc.b $00,$04,$D0,$46,$00,$04,$D5,$E6,$00,$04,$DB,$86,$00,$04,$E1,$26	; $04B99A data
	dc.b $00,$04,$E6,$C6,$00,$04,$EC,$66,$00,$04,$F2,$06,$00,$04,$F7,$A6	; $04B9AA data
	dc.b $00,$04,$FD,$46,$00,$05,$02,$E6,$00,$05,$08,$86	; $04B9BA data
SStage_PerspectiveMaps:
	binclude "General/Special Stage/Layout/S3 Perspective Maps.bin"	; whole_file_exact_match
Data_04D43E equ SStage_PerspectiveMaps+$1A78
MapEni_S3TitleSonic1:
	binclude "General/Title/Enigma Map/S3 Sonic 1.bin"	; whole_file_exact_match
MapEni_S3TitleSonic2:
	binclude "General/Title/Enigma Map/S3 Sonic 2.bin"	; whole_file_exact_match
MapEni_S3TitleSonic3:
	binclude "General/Title/Enigma Map/S3 Sonic 3.bin"	; whole_file_exact_match
MapEni_S3TitleSonic4:
	binclude "General/Title/Enigma Map/S3 Sonic 4.bin"	; whole_file_exact_match
MapEni_S3TitleSonic5:
	binclude "General/Title/Enigma Map/S3 Sonic 5.bin"	; whole_file_exact_match
MapEni_S3TitleSonic6:
	binclude "General/Title/Enigma Map/S3 Sonic 6.bin"	; whole_file_exact_match
MapEni_S3TitleSonic7:
	binclude "General/Title/Enigma Map/S3 Sonic 7.bin"	; whole_file_exact_match
MapEni_S3TitleSonic8:
	binclude "General/Title/Enigma Map/S3 Sonic 8.bin"	; whole_file_exact_match
MapEni_S3TitleSonic9:
	binclude "General/Title/Enigma Map/S3 Sonic 9.bin"	; whole_file_exact_match
MapEni_S3TitleSonicA:
	binclude "General/Title/Enigma Map/S3 Sonic A.bin"	; whole_file_exact_match
MapEni_S3TitleSonicB:
	binclude "General/Title/Enigma Map/S3 Sonic B.bin"	; whole_file_exact_match
MapEni_S3TitleSonicC:
	binclude "General/Title/Enigma Map/S3 Sonic C.bin"	; whole_file_exact_match
MapEni_S3TitleSonicD:
	binclude "General/Title/Enigma Map/S3 Sonic D.bin"	; whole_file_exact_match
MapEni_S3TitleBg:
	binclude "General/Title/Enigma Map/S3 BG.bin"	; whole_file_exact_match
Map_S3TitleBanner:
	dc.b $00,$04,$00,$84	; $051966 data
Frame_3501E4:
	dc.b $00,$15,$10,$0F,$00,$00,$FF,$98,$10,$0F,$00,$10,$FF,$B8,$10,$0F	; $05196A data
	dc.b $00,$20,$FF,$D8,$10,$0F,$00,$30,$FF,$F8,$10,$0F,$00,$40,$00,$18	; $05197A data
	dc.b $10,$0F,$00,$50,$00,$38,$10,$07,$08,$00,$00,$58,$30,$0F,$00,$60	; $05198A data
	dc.b $FF,$80,$30,$07,$00,$70,$FF,$A0,$30,$09,$00,$78,$FF,$B0,$30,$0F	; $05199A data
	dc.b $00,$7E,$FF,$C8,$30,$0F,$00,$8E,$FF,$E8,$30,$0F,$00,$9E,$00,$08	; $0519AA data
	dc.b $30,$07,$00,$AE,$00,$28,$30,$09,$00,$B6,$00,$38,$30,$0F,$00,$BC	; $0519BA data
	dc.b $00,$50,$30,$07,$08,$60,$00,$70,$50,$05,$00,$CC,$FF,$80,$50,$08	; $0519CA data
	dc.b $00,$D0,$FF,$90,$50,$08,$08,$D0,$00,$58,$50,$05,$08,$CC,$00,$70	; $0519DA data
Frame_350264:
	dc.b $00,$01,$FC,$08,$00,$D3,$FF,$F4	; $0519EA data
ArtNem_Title_S3Banner:
	binclude "General/Title/Nemesis Art/S3 Banner.bin"	; whole_file_exact_match
ArtKos_S3TitleSonic1:
	binclude "General/Title/Kosinski Art/S3 Sonic 1.bin"	; whole_file_exact_match
ArtKos_S3TitleSonic8:
	binclude "General/Title/Kosinski Art/S3 Sonic 8.bin"	; whole_file_exact_match
Data_0539E0 equ ArtKos_S3TitleSonic8+$5D4
Data_05536E equ ArtKos_S3TitleSonic8+$1F62
Data_055554 equ ArtKos_S3TitleSonic8+$2148
Data_0558C2 equ ArtKos_S3TitleSonic8+$24B6
ArtKos_S3TitleSonic9:
	binclude "General/Title/Kosinski Art/S3 Sonic 9.bin"	; whole_file_exact_match
ArtKos_S3TitleSonicA:
	binclude "General/Title/Kosinski Art/S3 Sonic A.bin"	; whole_file_exact_match
ArtKos_S3TitleSonicB:
	binclude "General/Title/Kosinski Art/S3 Sonic B.bin"	; whole_file_exact_match
ArtKos_S3TitleSonicC:
	binclude "General/Title/Kosinski Art/S3 Sonic C.bin"	; whole_file_exact_match
ArtKos_S3TitleSonicD:
	binclude "General/Title/Kosinski Art/S3 Sonic D.bin"	; whole_file_exact_match
Data_05C03A equ ArtKos_S3TitleSonicD+$8EE
Data_05CA74 equ ArtKos_S3TitleSonicD+$1328
ArtNem_Title_SonicSprites:
	binclude "General/Title/Nemesis Art/S3 Sonic Sprites.bin"	; whole_file_exact_match
Data_05E1EA equ ArtNem_Title_SonicSprites+$25E
DemoDat_AIZ:
	dc.b $00,$05,$ED,$C4,$FC,$00,$00,$1F,$00,$05,$EE,$44,$FC,$20,$00,$07	; $05EBE4 data
	dc.b $00,$05,$EE,$64,$FC,$00,$00,$1F,$00,$05,$EE,$C4,$FC,$00,$00,$07	; $05EBF4 data
	dc.b $00,$05,$EF,$04,$FC,$00,$00,$1F,$00,$05,$EF,$84,$FC,$00,$00,$07	; $05EC04 data
	dc.b $00,$05,$ED,$C4,$FC,$00,$00,$1F,$00,$05,$ED,$C4,$FC,$00,$00,$1F	; $05EC14 data
	dc.b $00,$05,$ED,$C4,$FC,$00,$00,$1F,$00,$05,$ED,$C4,$FC,$00,$00,$1F	; $05EC24 data
	dc.b $00,$05,$EF,$A4,$FC,$20,$00,$17,$00,$05,$F0,$64,$FC,$20,$00,$17	; $05EC34 data
	dc.b $00,$05,$F2,$24,$FC,$20,$00,$17,$00,$05,$F2,$84,$FC,$20,$00,$17	; $05EC44 data
	dc.b $00,$05,$F3,$E4,$FC,$20,$00,$17,$00,$05,$F3,$E4,$FC,$20,$00,$17	; $05EC54 data
	dc.b $00,$05,$F4,$44,$FC,$20,$00,$17,$00,$05,$F4,$44,$FC,$20,$00,$17	; $05EC64 data
	dc.b $00,$05,$F5,$24,$FC,$20,$00,$17,$00,$05,$F5,$84,$FC,$20,$00,$17	; $05EC74 data
	dc.b $00,$05,$F5,$E4,$FC,$20,$00,$17,$00,$05,$F6,$44,$FC,$20,$00,$17	; $05EC84 data
	dc.b $00,$05,$F7,$24,$FC,$20,$00,$17,$00,$05,$F7,$84,$FC,$20,$00,$17	; $05EC94 data
	dc.b $00,$05,$F8,$C4,$FC,$20,$00,$17,$00,$05,$F9,$24,$FC,$20,$00,$17	; $05ECA4 data
	dc.b $00,$05,$F9,$84,$FC,$20,$00,$17,$00,$05,$F9,$E4,$FC,$20,$00,$17	; $05ECB4 data
	dc.b $00,$05,$FA,$44,$FC,$20,$00,$17,$00,$05,$FA,$A4,$FC,$20,$00,$17	; $05ECC4 data
	dc.b $00,$05,$FB,$04,$FC,$20,$00,$17,$00,$05,$FB,$64,$FC,$20,$00,$17	; $05ECD4 data
	dc.b $00,$05,$FB,$C4,$FC,$20,$00,$17,$00,$05,$FC,$24,$FC,$20,$00,$17	; $05ECE4 data
	dc.b $00,$05,$FC,$84,$FC,$20,$00,$17,$00,$05,$FC,$84,$FC,$20,$00,$17	; $05ECF4 data
	dc.b $00,$05,$FC,$E4,$FC,$20,$00,$17,$00,$05,$FC,$E4,$FC,$20,$00,$17	; $05ED04 data
	dc.b $00,$05,$FC,$E4,$FC,$20,$00,$17,$00,$05,$FC,$E4,$FC,$20,$00,$17	; $05ED14 data
	dc.b $00,$05,$FD,$44,$FC,$20,$00,$17,$00,$05,$FD,$44,$FC,$20,$00,$17	; $05ED24 data
	dc.b $00,$05,$F0,$04,$FC,$20,$00,$17,$00,$05,$F1,$24,$FC,$00,$00,$1F	; $05ED34 data
	dc.b $00,$05,$F1,$A4,$FC,$00,$00,$1F,$00,$05,$F7,$E4,$FC,$00,$00,$1F	; $05ED44 data
	dc.b $00,$05,$F7,$E4,$FC,$00,$00,$1F,$00,$05,$F8,$64,$FC,$20,$00,$17	; $05ED54 data
	dc.b $00,$05,$F0,$C4,$FC,$20,$00,$17,$00,$05,$F2,$E4,$FC,$00,$00,$1F	; $05ED64 data
	dc.b $00,$05,$F3,$64,$FC,$00,$00,$1F,$00,$05,$FE,$C4,$FC,$20,$00,$17	; $05ED74 data
	dc.b $00,$05,$FD,$A4,$FC,$20,$00,$17,$00,$05,$FE,$04,$FC,$20,$00,$17	; $05ED84 data
	dc.b $00,$05,$FE,$64,$FC,$20,$00,$17,$00,$05,$FF,$24,$FC,$20,$00,$17	; $05ED94 data
	dc.b $00,$05,$FF,$84,$FC,$20,$00,$17,$00,$05,$F6,$A4,$FC,$00,$00,$1F	; $05EDA4 data
	dc.b $00,$05,$F4,$A4,$FC,$00,$00,$1F,$00,$05,$F0,$04,$FC,$20,$00,$17	; $05EDB4 data
Pal_S2Sega:
	binclude "General/Sprites/S2Menu/Palettes/Sega Screen.bin"	; whole_file_exact_match
Pal_S2Title:
	binclude "General/Sprites/S2Menu/Palettes/Title Screen.bin"	; whole_file_exact_match
Pal_S2LevSel:
	binclude "General/Sprites/S2Menu/Palettes/Proto Level Select.bin"	; whole_file_exact_match
Pal_SonicTails:
	binclude "General/Sprites/Sonic/Palettes/SonicAndTails.bin"	; whole_file_exact_match
Pal_S2Menu:
	binclude "General/Sprites/S2Menu/Palettes/Main.bin"	; whole_file_exact_match
Pal_Knuckles:
	binclude "General/Ending/Palettes/Knuckles Eyecatch.bin"	; whole_file_exact_match
Pal_AIZIntro:
	binclude "Levels/AIZ/Palettes/Intro.bin"	; whole_file_exact_match
Pal_AIZ:
	binclude "Levels/AIZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_AIZFire:
	binclude "Levels/AIZ/Palettes/Fire.bin"	; whole_file_exact_match
Pal_AIZBoss:
	binclude "Levels/AIZ/Palettes/Boss.bin"	; whole_file_exact_match
Pal_AIZ_Water:
	binclude "Levels/AIZ/Palettes/Water.bin"	; whole_file_exact_match
Pal_AIZ2_Water:
	binclude "Levels/AIZ/Palettes/Act 2 Water.bin"	; whole_file_exact_match
Pal_HCZ1:
	binclude "Levels/HCZ/Palettes/1.bin"	; whole_file_exact_match
Pal_HCZ2:
	binclude "Levels/HCZ/Palettes/2.bin"	; whole_file_exact_match
Pal_HCZ1_Water:
	binclude "Levels/HCZ/Palettes/Act 1 Water.bin"	; whole_file_exact_match
Pal_HCZ2_Water:
	binclude "Levels/HCZ/Palettes/Act 2 Water.bin"	; whole_file_exact_match
Pal_MGZ:
	binclude "Levels/MGZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_CNZ:
	binclude "Levels/CNZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_CNZ_Water:
	binclude "Levels/CNZ/Palettes/Water.bin"	; whole_file_exact_match
	dc.b $04,$62,$0E,$EE,$0E,$C0,$0E,$60,$0C,$22,$00,$EE,$00,$88,$00,$8E	; $05F524 data
	dc.b $00,$2A,$00,$06,$04,$6A,$00,$20,$0C,$AA,$08,$66,$06,$44,$02,$22	; $05F534 data
	dc.b $04,$62,$0E,$EE,$0E,$CE,$0C,$AC,$0A,$8A,$08,$68,$06,$46,$04,$24	; $05F544 data
	dc.b $00,$8E,$00,$6C,$00,$4A,$00,$28,$06,$AE,$02,$6A,$02,$48,$02,$22	; $05F554 data
	dc.b $00,$00,$0E,$EE,$0C,$E8,$0A,$C6,$08,$A4,$08,$64,$06,$42,$04,$22	; $05F564 data
	dc.b $06,$64,$04,$42,$02,$20,$02,$00,$06,$60,$02,$26,$00,$E0,$00,$00	; $05F574 data
	dc.b $04,$62,$0E,$EE,$0E,$C0,$0E,$60,$0C,$22,$00,$EE,$00,$88,$00,$8E	; $05F584 data
	dc.b $00,$2A,$00,$06,$04,$6A,$00,$20,$0C,$AA,$08,$66,$06,$44,$02,$22	; $05F594 data
	dc.b $04,$62,$0E,$EE,$0E,$CE,$0C,$AC,$0A,$8A,$08,$68,$06,$46,$04,$24	; $05F5A4 data
	dc.b $00,$8E,$00,$6C,$00,$4A,$00,$28,$06,$AE,$02,$6A,$02,$48,$02,$22	; $05F5B4 data
	dc.b $00,$00,$0E,$EE,$0C,$E8,$0A,$C6,$08,$A4,$08,$64,$06,$42,$04,$22	; $05F5C4 data
	dc.b $06,$64,$04,$42,$02,$20,$02,$00,$06,$60,$02,$26,$00,$E0,$00,$00	; $05F5D4 data
Pal_FBZ:
	binclude "Levels/ICZ/Palettes/1.bin"	; whole_file_exact_match
Pal_ICZ2:
	binclude "Levels/ICZ/Palettes/2.bin"	; whole_file_exact_match
Pal_ICZ2_Water:
	binclude "Levels/ICZ/Palettes/Act 2 Water.bin"	; whole_file_exact_match
Pal_LBZ1:
	binclude "Levels/LBZ/Palettes/1.bin"	; whole_file_exact_match
Pal_LBZ2:
	binclude "Levels/LBZ/Palettes/2.bin"	; whole_file_exact_match
Pal_LBZ_Water:
	binclude "Levels/LBZ/Palettes/Act 2 Water.bin"	; whole_file_exact_match
Pal_LBZ_Water2:
	binclude "Levels/LBZ/Palettes/Act 2 Water 2.bin"	; whole_file_exact_match
	dc.b $04,$20,$00,$AE,$0E,$6E,$0E,$28,$0C,$22,$00,$EE,$00,$88,$0E,$C0	; $05F8C4 data
	dc.b $0C,$E6,$00,$0A,$00,$00,$00,$20,$0C,$AA,$08,$66,$06,$44,$02,$22	; $05F8D4 data
	dc.b $04,$20,$0E,$EE,$04,$62,$06,$86,$08,$A6,$06,$CA,$08,$EC,$00,$E0	; $05F8E4 data
	dc.b $00,$80,$00,$40,$00,$EE,$00,$AC,$00,$6A,$00,$46,$00,$24,$00,$20	; $05F8F4 data
	dc.b $04,$20,$04,$AE,$00,$8E,$00,$6C,$00,$48,$00,$26,$00,$24,$00,$22	; $05F904 data
	dc.b $0E,$C4,$0E,$A0,$06,$E6,$02,$C0,$02,$80,$02,$40,$02,$20,$0E,$00	; $05F914 data
	dc.b $04,$20,$00,$AE,$0E,$6E,$0E,$28,$0C,$22,$00,$EE,$00,$88,$0E,$C0	; $05F924 data
	dc.b $0C,$E6,$00,$0A,$00,$00,$00,$20,$0C,$AA,$08,$66,$06,$44,$02,$22	; $05F934 data
	dc.b $04,$20,$0E,$EE,$04,$62,$06,$86,$08,$A6,$06,$CA,$08,$EC,$00,$E0	; $05F944 data
	dc.b $00,$80,$00,$40,$00,$EE,$00,$AC,$00,$6A,$00,$46,$00,$24,$00,$20	; $05F954 data
	dc.b $04,$20,$04,$AE,$00,$8E,$00,$6C,$00,$48,$00,$26,$00,$24,$00,$22	; $05F964 data
	dc.b $0E,$C4,$0E,$A0,$06,$E6,$02,$C0,$02,$80,$02,$40,$02,$20,$0E,$00	; $05F974 data
	dc.b $00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05F984 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05F994 data
	dc.b $02,$22,$00,$0E,$00,$EE,$00,$AE,$00,$6E,$00,$0A,$04,$24,$08,$26	; $05F9A4 data
	dc.b $0E,$2A,$02,$22,$04,$22,$06,$42,$08,$64,$08,$88,$08,$CC,$0C,$EE	; $05F9B4 data
	dc.b $02,$22,$02,$24,$04,$26,$06,$EE,$02,$AE,$00,$6A,$00,$24,$06,$84	; $05F9C4 data
	dc.b $08,$C6,$02,$22,$02,$20,$04,$22,$04,$42,$06,$62,$0A,$82,$0C,$C0	; $05F9D4 data
	dc.b $00,$00,$00,$AE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05F9E4 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05F9F4 data
	dc.b $02,$22,$0E,$EC,$0E,$E6,$0E,$A2,$0A,$60,$04,$20,$0E,$AE,$00,$08	; $05FA04 data
	dc.b $0E,$2A,$0C,$44,$0A,$24,$08,$04,$0C,$E8,$08,$A4,$02,$64,$02,$22	; $05FA14 data
	dc.b $02,$22,$08,$C6,$06,$84,$06,$62,$04,$42,$04,$22,$02,$22,$04,$24	; $05FA24 data
	dc.b $00,$0E,$06,$24,$04,$22,$0A,$AC,$02,$24,$06,$68,$00,$EE,$02,$22	; $05FA34 data
	dc.b $00,$00,$0E,$EE,$0E,$AE,$0A,$0E,$06,$0A,$00,$EE,$00,$88,$00,$20	; $05FA44 data
	dc.b $00,$8E,$00,$0E,$00,$0A,$00,$20,$0C,$AA,$08,$66,$06,$44,$00,$44	; $05FA54 data
	dc.b $02,$22,$00,$EE,$00,$AE,$00,$6E,$00,$0E,$00,$0A,$04,$24,$08,$26	; $05FA64 data
	dc.b $0E,$2A,$02,$22,$04,$22,$06,$24,$06,$42,$0A,$62,$0C,$84,$0E,$A6	; $05FA74 data
	dc.b $02,$22,$02,$24,$02,$26,$06,$EE,$02,$8C,$00,$48,$00,$24,$0A,$A4	; $05FA84 data
	dc.b $08,$C6,$02,$22,$02,$2E,$04,$22,$06,$42,$08,$62,$0C,$82,$0E,$C0	; $05FA94 data
	dc.b $00,$00,$0E,$EE,$0E,$AE,$0A,$0E,$06,$0A,$00,$EE,$00,$88,$02,$22	; $05FAA4 data
	dc.b $00,$8E,$00,$0E,$00,$0A,$00,$20,$0C,$AA,$08,$66,$06,$44,$00,$44	; $05FAB4 data
	dc.b $02,$22,$00,$EE,$00,$AE,$00,$6E,$00,$0E,$00,$0A,$0C,$E8,$08,$A4	; $05FAC4 data
	dc.b $04,$62,$02,$22,$04,$22,$06,$24,$06,$42,$0A,$62,$0C,$84,$0E,$A6	; $05FAD4 data
	dc.b $02,$22,$04,$24,$02,$24,$0E,$66,$0C,$44,$0A,$24,$06,$24,$0E,$CA	; $05FAE4 data
	dc.b $0E,$88,$02,$22,$04,$22,$08,$24,$0C,$44,$0E,$2A,$0E,$AE,$0E,$EC	; $05FAF4 data
	dc.b $00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FB04 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FB14 data
	dc.b $02,$22,$00,$0E,$00,$EE,$00,$AE,$00,$6E,$00,$0A,$04,$24,$08,$26	; $05FB24 data
	dc.b $0E,$2A,$02,$22,$04,$22,$06,$42,$08,$64,$08,$88,$08,$CC,$0C,$EE	; $05FB34 data
	dc.b $02,$22,$02,$24,$04,$26,$06,$EE,$02,$AE,$00,$6A,$00,$24,$06,$84	; $05FB44 data
	dc.b $08,$C6,$02,$22,$02,$20,$04,$22,$04,$42,$06,$62,$0A,$82,$0C,$C0	; $05FB54 data
	dc.b $00,$00,$00,$AE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FB64 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FB74 data
	dc.b $02,$22,$0E,$EC,$0E,$E6,$0E,$A2,$0A,$60,$04,$20,$0E,$AE,$00,$08	; $05FB84 data
	dc.b $0E,$2A,$0C,$44,$0A,$24,$08,$04,$0C,$E8,$08,$A4,$02,$64,$02,$22	; $05FB94 data
	dc.b $02,$22,$08,$C6,$06,$84,$06,$62,$04,$42,$04,$22,$02,$22,$04,$24	; $05FBA4 data
	dc.b $00,$0E,$06,$24,$04,$22,$0A,$AC,$02,$24,$06,$68,$00,$EE,$02,$22	; $05FBB4 data
	dc.b $00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FBC4 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FBD4 data
	dc.b $02,$22,$00,$0E,$00,$EE,$00,$AE,$00,$6E,$00,$0A,$04,$24,$08,$26	; $05FBE4 data
	dc.b $0E,$2A,$02,$22,$04,$22,$06,$42,$08,$64,$08,$88,$08,$CC,$0C,$EE	; $05FBF4 data
	dc.b $02,$22,$02,$24,$04,$26,$06,$EE,$02,$AE,$00,$6A,$00,$24,$06,$84	; $05FC04 data
	dc.b $08,$C6,$02,$22,$02,$20,$04,$22,$04,$42,$06,$62,$0A,$82,$0C,$C0	; $05FC14 data
	dc.b $00,$00,$00,$AE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FC24 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FC34 data
	dc.b $02,$22,$0E,$EC,$0E,$E6,$0E,$A2,$0A,$60,$04,$20,$0E,$AE,$00,$08	; $05FC44 data
	dc.b $0E,$2A,$0C,$44,$0A,$24,$08,$04,$0C,$E8,$08,$A4,$02,$64,$02,$22	; $05FC54 data
	dc.b $02,$22,$08,$C6,$06,$84,$06,$62,$04,$42,$04,$22,$02,$22,$04,$24	; $05FC64 data
	dc.b $00,$0E,$06,$24,$04,$22,$0A,$AC,$02,$24,$06,$68,$00,$EE,$02,$22	; $05FC74 data
	dc.b $00,$00,$00,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FC84 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $05FC94 data
	dc.b $02,$22,$00,$0E,$00,$EE,$00,$AE,$00,$6E,$00,$0A,$04,$24,$08,$26	; $05FCA4 data
	dc.b $0E,$2A,$02,$22,$04,$22,$06,$42,$08,$64,$08,$88,$08,$CC,$0C,$EE	; $05FCB4 data
	dc.b $02,$22,$02,$24,$04,$26,$06,$EE,$02,$AE,$00,$6A,$00,$24,$06,$84	; $05FCC4 data
	dc.b $08,$C6,$02,$22,$02,$20,$04,$22,$04,$42,$06,$62,$0A,$82,$0C,$C0	; $05FCD4 data
Pal_ALZ:
	binclude "Levels/ALZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_BPZ:
	binclude "Levels/BPZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_DPZ:
	binclude "Levels/DPZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_CGZ:
	binclude "Levels/CGZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_EMZ:
	binclude "Levels/EMZ/Palettes/Main.bin"	; whole_file_exact_match
Pal_Gumball_Special:
	binclude "Levels/Gumball/Palettes/Main.bin"	; whole_file_exact_match
Pal_Pachinko_Special:
	binclude "Levels/Pachinko/Palettes/S3.bin"	; whole_file_exact_match
Pal_Slot_Special:
	binclude "Levels/Slots/Palettes/S3.bin"	; whole_file_exact_match
ArtKosM_ResultsSONIC:
	binclude "General/Sprites/Results/Results SONIC S3.bin"	; whole_file_exact_match
ArtKosM_ResultsMILES:
	binclude "General/Sprites/Results/Results MILES.bin"	; whole_file_exact_match
ArtKosM_ResultsTAILS:
	binclude "General/Sprites/Results/Results TAILS.bin"	; whole_file_exact_match
ArtKosM_ResultsKNUCKLES:
	binclude "General/Sprites/Results/Results KNUCKLES.bin"	; whole_file_exact_match
ArtKosM_ResultsGeneral:
	binclude "General/Sprites/Results/Results General.bin"	; whole_file_exact_match
ArtKosM_TitleCardNum1:
	binclude "General/Sprites/Title Card/Title Card Number 1.bin"	; whole_file_exact_match
ArtKosM_TitleCardNum2:
	binclude "General/Sprites/Title Card/Title Card Number 2.bin"	; whole_file_exact_match
ArtKosM_SSResults:
	dc.b $12,$20	; $060C42 data
ArtKos_SSResultsGeneral_060C44:
	binclude "General/Special Stage/Kosinski Art/S3 SSResults General.bin"	; whole_file_exact_match
ArtKos_SSResultsTKIcons:
	binclude "General/Special Stage/Kosinski Art/S3 SSResults Tails Knuckles Icons.bin"	; whole_file_exact_match
ArtKosM_TitleCardRedAct:
	binclude "General/Sprites/Title Card/Title Card Red ACT.bin"	; whole_file_exact_match
ArtKosM_AIZTitleCard:
	binclude "Levels/AIZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_HCZTitleCard:
	binclude "Levels/HCZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_MGZTitleCard:
	binclude "Levels/MGZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_CNZTitleCard:
	binclude "Levels/CNZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_FBZTitleCard:
	binclude "Levels/FBZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_ICZTitleCard:
	binclude "Levels/ICZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_LBZTitleCard:
	binclude "Levels/LBZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_ALZTitleCard:
	binclude "Levels/ALZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_BPZTitleCard:
	binclude "Levels/BPZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_CGZTitleCard:
	binclude "Levels/CGZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_DPZTitleCard:
	binclude "Levels/DPZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_EMZTitleCard:
	binclude "Levels/EMZ/KosinskiM Art/Title Card.bin"	; whole_file_exact_match
ArtKosM_BonusTitleCard:
	binclude "General/Sprites/Title Card/Bonus Title Card.bin"	; whole_file_exact_match
	dc.b [1024]$FF	; $062AC0 fill
	dc.b [1024]$FF	; $062EC0 fill
	dc.b [1024]$FF	; $0632C0 fill
	dc.b [1024]$FF	; $0636C0 fill
	dc.b [1024]$FF	; $063AC0 fill
	dc.b [1024]$FF	; $063EC0 fill
	dc.b [1024]$FF	; $0642C0 fill
	dc.b [1024]$FF	; $0646C0 fill
	dc.b [1024]$FF	; $064AC0 fill
	dc.b [1024]$FF	; $064EC0 fill
	dc.b [1024]$FF	; $0652C0 fill
	dc.b [1024]$FF	; $0656C0 fill
	dc.b [1024]$FF	; $065AC0 fill
	dc.b [1024]$FF	; $065EC0 fill
	dc.b [1024]$FF	; $0662C0 fill
	dc.b [1024]$FF	; $0666C0 fill
	dc.b [1024]$FF	; $066AC0 fill
	dc.b [1024]$FF	; $066EC0 fill
	dc.b [1024]$FF	; $0672C0 fill
	dc.b [1024]$FF	; $0676C0 fill
	dc.b [1024]$FF	; $067AC0 fill
	dc.b [1024]$FF	; $067EC0 fill
	dc.b [1024]$FF	; $0682C0 fill
	dc.b [1024]$FF	; $0686C0 fill
	dc.b [1024]$FF	; $068AC0 fill
	dc.b [1024]$FF	; $068EC0 fill
	dc.b [1024]$FF	; $0692C0 fill
	dc.b [1024]$FF	; $0696C0 fill
	dc.b [1024]$FF	; $069AC0 fill
	dc.b [1024]$FF	; $069EC0 fill
	dc.b [1024]$FF	; $06A2C0 fill
	dc.b [1024]$FF	; $06A6C0 fill
	dc.b [1024]$FF	; $06AAC0 fill
	dc.b [1024]$FF	; $06AEC0 fill
	dc.b [1024]$FF	; $06B2C0 fill
	dc.b [1024]$FF	; $06B6C0 fill
	dc.b [1024]$FF	; $06BAC0 fill
	dc.b [1024]$FF	; $06BEC0 fill
	dc.b [1024]$FF	; $06C2C0 fill
	dc.b [1024]$FF	; $06C6C0 fill
	dc.b [1024]$FF	; $06CAC0 fill
	dc.b [1024]$FF	; $06CEC0 fill
	dc.b [1024]$FF	; $06D2C0 fill
	dc.b [1024]$FF	; $06D6C0 fill
	dc.b [1024]$FF	; $06DAC0 fill
	dc.b [1024]$FF	; $06DEC0 fill
	dc.b [1024]$FF	; $06E2C0 fill
	dc.b [1024]$FF	; $06E6C0 fill
	dc.b [1024]$FF	; $06EAC0 fill
	dc.b [1024]$FF	; $06EEC0 fill
	dc.b [1024]$FF	; $06F2C0 fill
	dc.b [1024]$FF	; $06F6C0 fill
	dc.b [1024]$FF	; $06FAC0 fill
	dc.b [1024]$FF	; $06FEC0 fill
	dc.b [1024]$FF	; $0702C0 fill
	dc.b [1024]$FF	; $0706C0 fill
	dc.b [1024]$FF	; $070AC0 fill
	dc.b [1024]$FF	; $070EC0 fill
	dc.b [1024]$FF	; $0712C0 fill
	dc.b [1024]$FF	; $0716C0 fill
	dc.b [1024]$FF	; $071AC0 fill
	dc.b [1024]$FF	; $071EC0 fill
	dc.b [1024]$FF	; $0722C0 fill
	dc.b [1024]$FF	; $0726C0 fill
	dc.b [1024]$FF	; $072AC0 fill
	dc.b [1024]$FF	; $072EC0 fill
	dc.b [1024]$FF	; $0732C0 fill
	dc.b [1024]$FF	; $0736C0 fill
	dc.b [1024]$FF	; $073AC0 fill
	dc.b [1024]$FF	; $073EC0 fill
	dc.b [1024]$FF	; $0742C0 fill
	dc.b [1024]$FF	; $0746C0 fill
	dc.b [1024]$FF	; $074AC0 fill
	dc.b [1024]$FF	; $074EC0 fill
	dc.b [1024]$FF	; $0752C0 fill
	dc.b [1024]$FF	; $0756C0 fill
	dc.b [1024]$FF	; $075AC0 fill
	dc.b [1024]$FF	; $075EC0 fill
	dc.b [1024]$FF	; $0762C0 fill
	dc.b [1024]$FF	; $0766C0 fill
	dc.b [1024]$FF	; $076AC0 fill
	dc.b [1024]$FF	; $076EC0 fill
	dc.b [1024]$FF	; $0772C0 fill
	dc.b [1024]$FF	; $0776C0 fill
	dc.b [1024]$FF	; $077AC0 fill
	dc.b [1024]$FF	; $077EC0 fill
	dc.b [1024]$FF	; $0782C0 fill
	dc.b [1024]$FF	; $0786C0 fill
	dc.b [1024]$FF	; $078AC0 fill
	dc.b [1024]$FF	; $078EC0 fill
	dc.b [1024]$FF	; $0792C0 fill
	dc.b [1024]$FF	; $0796C0 fill
	dc.b [1024]$FF	; $079AC0 fill
	dc.b [1024]$FF	; $079EC0 fill
	dc.b [1024]$FF	; $07A2C0 fill
	dc.b [1024]$FF	; $07A6C0 fill
	dc.b [1024]$FF	; $07AAC0 fill
	dc.b [1024]$FF	; $07AEC0 fill
	dc.b [1024]$FF	; $07B2C0 fill
	dc.b [1024]$FF	; $07B6C0 fill
	dc.b [1024]$FF	; $07BAC0 fill
	dc.b [1024]$FF	; $07BEC0 fill
	dc.b [1024]$FF	; $07C2C0 fill
	dc.b [1024]$FF	; $07C6C0 fill
	dc.b [1024]$FF	; $07CAC0 fill
	dc.b [1024]$FF	; $07CEC0 fill
	dc.b [1024]$FF	; $07D2C0 fill
	dc.b [1024]$FF	; $07D6C0 fill
	dc.b [1024]$FF	; $07DAC0 fill
	dc.b [1024]$FF	; $07DEC0 fill
	dc.b [1024]$FF	; $07E2C0 fill
	dc.b [1024]$FF	; $07E6C0 fill
	dc.b [1024]$FF	; $07EAC0 fill
	dc.b [1024]$FF	; $07EEC0 fill
	dc.b [1024]$FF	; $07F2C0 fill
	dc.b [1024]$FF	; $07F6C0 fill
	dc.b [1024]$FF	; $07FAC0 fill
	dc.b [1024]$FF	; $07FEC0 fill
	dc.b [1024]$FF	; $0802C0 fill
	dc.b [1024]$FF	; $0806C0 fill
	dc.b [1024]$FF	; $080AC0 fill
	dc.b [1024]$FF	; $080EC0 fill
	dc.b [1024]$FF	; $0812C0 fill
	dc.b [1024]$FF	; $0816C0 fill
	dc.b [1024]$FF	; $081AC0 fill
	dc.b [1024]$FF	; $081EC0 fill
	dc.b [1024]$FF	; $0822C0 fill
	dc.b [1024]$FF	; $0826C0 fill
	dc.b [1024]$FF	; $082AC0 fill
	dc.b [1024]$FF	; $082EC0 fill
	dc.b [1024]$FF	; $0832C0 fill
	dc.b [1024]$FF	; $0836C0 fill
	dc.b [1024]$FF	; $083AC0 fill
	dc.b [1024]$FF	; $083EC0 fill
	dc.b [1024]$FF	; $0842C0 fill
	dc.b [1024]$FF	; $0846C0 fill
	dc.b [1024]$FF	; $084AC0 fill
	dc.b [1024]$FF	; $084EC0 fill
	dc.b [1024]$FF	; $0852C0 fill
	dc.b [1024]$FF	; $0856C0 fill
	dc.b [1024]$FF	; $085AC0 fill
	dc.b [1024]$FF	; $085EC0 fill
	dc.b [1024]$FF	; $0862C0 fill
	dc.b [1024]$FF	; $0866C0 fill
	dc.b [1024]$FF	; $086AC0 fill
	dc.b [1024]$FF	; $086EC0 fill
	dc.b [1024]$FF	; $0872C0 fill
	dc.b [1024]$FF	; $0876C0 fill
	dc.b [1024]$FF	; $087AC0 fill
	dc.b [1024]$FF	; $087EC0 fill
	dc.b [1024]$FF	; $0882C0 fill
	dc.b [1024]$FF	; $0886C0 fill
	dc.b [1024]$FF	; $088AC0 fill
	dc.b [1024]$FF	; $088EC0 fill
	dc.b [1024]$FF	; $0892C0 fill
	dc.b [1024]$FF	; $0896C0 fill
	dc.b [1024]$FF	; $089AC0 fill
	dc.b [1024]$FF	; $089EC0 fill
	dc.b [1024]$FF	; $08A2C0 fill
	dc.b [1024]$FF	; $08A6C0 fill
	dc.b [1024]$FF	; $08AAC0 fill
	dc.b [1024]$FF	; $08AEC0 fill
	dc.b [1024]$FF	; $08B2C0 fill
	dc.b [1024]$FF	; $08B6C0 fill
	dc.b [1024]$FF	; $08BAC0 fill
	dc.b [1024]$FF	; $08BEC0 fill
	dc.b [1024]$FF	; $08C2C0 fill
	dc.b [1024]$FF	; $08C6C0 fill
	dc.b [1024]$FF	; $08CAC0 fill
	dc.b [1024]$FF	; $08CEC0 fill
	dc.b [1024]$FF	; $08D2C0 fill
	dc.b [1024]$FF	; $08D6C0 fill
	dc.b [1024]$FF	; $08DAC0 fill
	dc.b [1024]$FF	; $08DEC0 fill
	dc.b [1024]$FF	; $08E2C0 fill
	dc.b [1024]$FF	; $08E6C0 fill
	dc.b [1024]$FF	; $08EAC0 fill
	dc.b [1024]$FF	; $08EEC0 fill
	dc.b [1024]$FF	; $08F2C0 fill
	dc.b [1024]$FF	; $08F6C0 fill
	dc.b [1024]$FF	; $08FAC0 fill
	dc.b [1024]$FF	; $08FEC0 fill
	dc.b [1024]$FF	; $0902C0 fill
	dc.b [1024]$FF	; $0906C0 fill
	dc.b [1024]$FF	; $090AC0 fill
	dc.b [1024]$FF	; $090EC0 fill
	dc.b [1024]$FF	; $0912C0 fill
	dc.b [1024]$FF	; $0916C0 fill
	dc.b [1024]$FF	; $091AC0 fill
	dc.b [1024]$FF	; $091EC0 fill
	dc.b [1024]$FF	; $0922C0 fill
	dc.b [1024]$FF	; $0926C0 fill
	dc.b [1024]$FF	; $092AC0 fill
	dc.b [1024]$FF	; $092EC0 fill
	dc.b [1024]$FF	; $0932C0 fill
	dc.b [1024]$FF	; $0936C0 fill
	dc.b [1024]$FF	; $093AC0 fill
	dc.b [1024]$FF	; $093EC0 fill
	dc.b [1024]$FF	; $0942C0 fill
	dc.b [1024]$FF	; $0946C0 fill
	dc.b [1024]$FF	; $094AC0 fill
	dc.b [1024]$FF	; $094EC0 fill
	dc.b [1024]$FF	; $0952C0 fill
	dc.b [1024]$FF	; $0956C0 fill
	dc.b [1024]$FF	; $095AC0 fill
	dc.b [1024]$FF	; $095EC0 fill
	dc.b [1024]$FF	; $0962C0 fill
	dc.b [1024]$FF	; $0966C0 fill
	dc.b [1024]$FF	; $096AC0 fill
	dc.b [1024]$FF	; $096EC0 fill
	dc.b [1024]$FF	; $0972C0 fill
	dc.b [1024]$FF	; $0976C0 fill
	dc.b [1024]$FF	; $097AC0 fill
	dc.b [1024]$FF	; $097EC0 fill
	dc.b [1024]$FF	; $0982C0 fill
	dc.b [1024]$FF	; $0986C0 fill
	dc.b [1024]$FF	; $098AC0 fill
	dc.b [1024]$FF	; $098EC0 fill
	dc.b [1024]$FF	; $0992C0 fill
	dc.b [1024]$FF	; $0996C0 fill
	dc.b [1024]$FF	; $099AC0 fill
	dc.b [1024]$FF	; $099EC0 fill
	dc.b [1024]$FF	; $09A2C0 fill
	dc.b [1024]$FF	; $09A6C0 fill
	dc.b [1024]$FF	; $09AAC0 fill
	dc.b [1024]$FF	; $09AEC0 fill
	dc.b [1024]$FF	; $09B2C0 fill
	dc.b [1024]$FF	; $09B6C0 fill
	dc.b [1024]$FF	; $09BAC0 fill
	dc.b [1024]$FF	; $09BEC0 fill
	dc.b [1024]$FF	; $09C2C0 fill
	dc.b [1024]$FF	; $09C6C0 fill
	dc.b [1024]$FF	; $09CAC0 fill
	dc.b [1024]$FF	; $09CEC0 fill
	dc.b [1024]$FF	; $09D2C0 fill
	dc.b [1024]$FF	; $09D6C0 fill
	dc.b [1024]$FF	; $09DAC0 fill
	dc.b [1024]$FF	; $09DEC0 fill
	dc.b [1024]$FF	; $09E2C0 fill
	dc.b [1024]$FF	; $09E6C0 fill
	dc.b [1024]$FF	; $09EAC0 fill
	dc.b [1024]$FF	; $09EEC0 fill
	dc.b [1024]$FF	; $09F2C0 fill
	dc.b [1024]$FF	; $09F6C0 fill
	dc.b [1024]$FF	; $09FAC0 fill
	dc.b [320]$FF	; $09FEC0 fill

 if * <> $A0000
  fatal "Section size changed: General/Art_Banks.asm"
 endif
