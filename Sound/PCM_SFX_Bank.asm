; ROM $0F8000-$100000 (end exclusive)
 if * <> $F8000
  fatal "Section start moved: Sound/PCM_SFX_Bank.asm"
 endif

SEGA_PCM:
	binclude "Sound/Sega PCM.bin"	; whole_file_exact_match
	dc.b $FF	; $0FDE2F data
Sound_33:
	binclude "Sound/SFX/33.bin"	; whole_file_exact_match
Sound_34:
	dc.b $45,$DE,$01,$01,$80,$05,$68,$DE,$00,$05,$EF,$00,$E0,$80,$F6,$3E	; $0FDE5E data
	dc.b $DE	; $0FDE6E data
Sound_35:
	binclude "Sound/SFX/35.bin"	; whole_file_exact_match
Sound_36:
	binclude "Sound/SFX/36.bin"	; whole_file_exact_match
Sound_37:
	binclude "Sound/SFX/37.bin"	; whole_file_exact_match
Sound_38:
	binclude "Sound/SFX/38.bin"	; whole_file_exact_match
Sound_39:
	binclude "Sound/SFX/39.bin"	; whole_file_exact_match
Sound_3A:
	binclude "Sound/SFX/3A.bin"	; whole_file_exact_match
Sound_3B:
	binclude "Sound/SFX/3B.bin"	; whole_file_exact_match
Sound_3C:
	binclude "Sound/SFX/3C.bin"	; whole_file_exact_match
Sound_3D:
	binclude "Sound/SFX/3D.bin"	; whole_file_exact_match
Sound_3E:
	binclude "Sound/SFX/3E.bin"	; whole_file_exact_match
Sound_3F:
	binclude "Sound/SFX/3F.bin"	; whole_file_exact_match
Sound_40:
	binclude "Sound/SFX/40.bin"	; whole_file_exact_match
Sound_41:
	binclude "Sound/SFX/41.bin"	; whole_file_exact_match
Sound_42:
	binclude "Sound/SFX/42.bin"	; whole_file_exact_match
Sound_43:
	binclude "Sound/SFX/43.bin"	; whole_file_exact_match
Sound_44:
	binclude "Sound/SFX/44.bin"	; whole_file_exact_match
Sound_45:
	binclude "Sound/SFX/45.bin"	; whole_file_exact_match
Sound_46:
	binclude "Sound/SFX/46.bin"	; whole_file_exact_match
Sound_47:
	binclude "Sound/SFX/47.bin"	; whole_file_exact_match
Sound_48:
	binclude "Sound/SFX/48.bin"	; whole_file_exact_match
Sound_49:
	binclude "Sound/SFX/49.bin"	; whole_file_exact_match
Sound_4A:
	binclude "Sound/SFX/4A.bin"	; whole_file_exact_match
Sound_4B:
	binclude "Sound/SFX/4B.bin"	; whole_file_exact_match
Sound_4C:
	binclude "Sound/SFX/4C.bin"	; whole_file_exact_match
Sound_4D:
	binclude "Sound/SFX/4D.bin"	; whole_file_exact_match
Sound_4E:
	binclude "Sound/SFX/4E.bin"	; whole_file_exact_match
Sound_4F:
	dc.b $22,$E3,$01,$01,$80,$C0,$1D,$E3,$00,$03,$F3,$E7,$AC,$10,$F2	; $0FE313 data
Sound_50:
	binclude "Sound/SFX/50.bin"	; whole_file_exact_match
Sound_51:
	binclude "Sound/SFX/51.bin"	; whole_file_exact_match
Sound_52:
	binclude "Sound/SFX/52.bin"	; whole_file_exact_match
Sound_53:
	binclude "Sound/SFX/53.bin"	; whole_file_exact_match
Sound_54:
	binclude "Sound/SFX/54.bin"	; whole_file_exact_match
Sound_55:
	binclude "Sound/SFX/55.bin"	; whole_file_exact_match
Sound_56:
	dc.b $89,$E2,$01,$01,$80,$05,$5D,$E4,$EE,$00,$EF,$00,$A4,$06,$A8,$F2	; $0FE453 data
Sound_57:
	binclude "Sound/SFX/57.bin"	; whole_file_exact_match
Sound_58:
	binclude "Sound/SFX/58.bin"	; whole_file_exact_match
Sound_59:
	binclude "Sound/SFX/59.bin"	; whole_file_exact_match
Sound_5A:
	binclude "Sound/SFX/5A.bin"	; whole_file_exact_match
Sound_5B:
	dc.b $30,$E5,$01,$01,$80,$A0,$2D,$E5,$00,$00,$C6,$02,$F2	; $0FE523 data
Sound_5C:
	binclude "Sound/SFX/5C.bin"	; whole_file_exact_match
Sound_5D:
	binclude "Sound/SFX/5D.bin"	; whole_file_exact_match
Sound_5E:
	binclude "Sound/SFX/5E.bin"	; whole_file_exact_match
Sound_5F:
	binclude "Sound/SFX/5F.bin"	; whole_file_exact_match
Sound_60:
	binclude "Sound/SFX/60.bin"	; whole_file_exact_match
Sound_61:
	binclude "Sound/SFX/61.bin"	; whole_file_exact_match
Sound_62:
	dc.b $62,$E6,$01,$01,$80,$80,$56,$E6,$00,$00,$F5,$0D,$9E,$05,$F0,$02	; $0FE64C data
	dc.b $01,$F8,$65,$A3,$15,$F2	; $0FE65C data
Sound_63:
	binclude "Sound/SFX/63.bin"	; whole_file_exact_match
Sound_64:
	binclude "Sound/SFX/64.bin"	; whole_file_exact_match
Sound_65:
	binclude "Sound/SFX/65.bin"	; whole_file_exact_match
Sound_66:
	binclude "Sound/SFX/66.bin"	; whole_file_exact_match
Sound_67:
	binclude "Sound/SFX/67.bin"	; whole_file_exact_match
Sound_68:
	binclude "Sound/SFX/68.bin"	; whole_file_exact_match
Sound_69:
	binclude "Sound/SFX/69.bin"	; whole_file_exact_match
Sound_6A:
	binclude "Sound/SFX/6A.bin"	; whole_file_exact_match
Sound_6B:
	dc.b $23,$E8,$01,$01,$80,$A0,$1B,$E8,$0C,$00,$F0,$01,$01,$E6,$35,$8E	; $0FE811 data
	dc.b $06,$F2	; $0FE821 data
Sound_6C:
	dc.b $52,$DF,$01,$02,$80,$C0,$3A,$DF,$0C,$03,$80,$05,$4D,$DF,$00,$06	; $0FE823 data
Sound_6D:
	binclude "Sound/SFX/6D.bin"	; whole_file_exact_match
Sound_6E:
	binclude "Sound/SFX/6E.bin"	; whole_file_exact_match
Sound_6F:
	dc.b $BE,$FA,$01,$02,$80,$02,$AC,$FA,$00,$06,$80,$04,$B0,$FA,$00,$06	; $0FE886 data
Sound_70:
	binclude "Sound/SFX/70.bin"	; whole_file_exact_match
Sound_71:
	dc.b $7D,$DF,$01,$01,$80,$05,$75,$DF,$0C,$00	; $0FE8E0 data
Sound_72:
	binclude "Sound/SFX/72.bin"	; whole_file_exact_match
Sound_73:
	binclude "Sound/SFX/73.bin"	; whole_file_exact_match
Sound_74:
	binclude "Sound/SFX/74.bin"	; whole_file_exact_match
Sound_75:
	binclude "Sound/SFX/75.bin"	; whole_file_exact_match
Sound_76:
	binclude "Sound/SFX/76.bin"	; whole_file_exact_match
Sound_77:
	binclude "Sound/SFX/77.bin"	; whole_file_exact_match
Sound_78:
	binclude "Sound/SFX/78.bin"	; whole_file_exact_match
Sound_79:
	binclude "Sound/SFX/79.bin"	; whole_file_exact_match
Sound_7A:
	binclude "Sound/SFX/7A.bin"	; whole_file_exact_match
Sound_7B:
	binclude "Sound/SFX/7B.bin"	; whole_file_exact_match
Sound_7C:
	binclude "Sound/SFX/7C.bin"	; whole_file_exact_match
Sound_7D:
	binclude "Sound/SFX/7D.bin"	; whole_file_exact_match
Sound_7E:
	binclude "Sound/SFX/7E.bin"	; whole_file_exact_match
Sound_7F:
	binclude "Sound/SFX/7F.bin"	; whole_file_exact_match
Sound_80:
	binclude "Sound/SFX/80.bin"	; whole_file_exact_match
Sound_81:
	binclude "Sound/SFX/81.bin"	; whole_file_exact_match
Sound_82:
	binclude "Sound/SFX/82.bin"	; whole_file_exact_match
Sound_83:
	binclude "Sound/SFX/83.bin"	; whole_file_exact_match
Sound_84:
	binclude "Sound/SFX/84.bin"	; whole_file_exact_match
Sound_85:
	binclude "Sound/SFX/85.bin"	; whole_file_exact_match
Sound_86:
	binclude "Sound/SFX/86.bin"	; whole_file_exact_match
Sound_87:
	binclude "Sound/SFX/87.bin"	; whole_file_exact_match
Sound_88:
	binclude "Sound/SFX/88.bin"	; whole_file_exact_match
Sound_89:
	dc.b $75,$ED,$01,$01,$80,$A0,$72,$ED,$FB,$02,$B3,$05,$F2	; $0FED68 data
Sound_8A:
	binclude "Sound/SFX/8A.bin"	; whole_file_exact_match
Sound_8B:
	binclude "Sound/SFX/8B.bin"	; whole_file_exact_match
Sound_8C:
	binclude "Sound/SFX/8C.bin"	; whole_file_exact_match
Sound_8D:
	binclude "Sound/SFX/8D.bin"	; whole_file_exact_match
Sound_8E:
	binclude "Sound/SFX/8E.bin"	; whole_file_exact_match
Sound_8F:
	binclude "Sound/SFX/8F.bin"	; whole_file_exact_match
Sound_90:
	binclude "Sound/SFX/90.bin"	; whole_file_exact_match
Sound_91:
	binclude "Sound/SFX/91.bin"	; whole_file_exact_match
Sound_92:
	binclude "Sound/SFX/92.bin"	; whole_file_exact_match
Sound_93:
	binclude "Sound/SFX/93.bin"	; whole_file_exact_match
Sound_94:
	binclude "Sound/SFX/94.bin"	; whole_file_exact_match
Sound_95:
	binclude "Sound/SFX/95.bin"	; whole_file_exact_match
Sound_96:
	binclude "Sound/SFX/96.bin"	; whole_file_exact_match
Sound_97:
	dc.b $1C,$F0,$01,$01,$80,$C0,$13,$F0,$14,$02,$F3,$E7,$F5,$11,$CA,$04	; $0FF009 data
	dc.b $C0,$7F,$F2	; $0FF019 data
Sound_98:
	binclude "Sound/SFX/98.bin"	; whole_file_exact_match
Sound_99:
	binclude "Sound/SFX/99.bin"	; whole_file_exact_match
Sound_9A:
	binclude "Sound/SFX/9A.bin"	; whole_file_exact_match
Sound_9B:
	binclude "Sound/SFX/Sonic 3 9B.bin"	; whole_file_exact_match
Sound_9C:
	binclude "Sound/SFX/9C.bin"	; whole_file_exact_match
Sound_9D:
	binclude "Sound/SFX/9D.bin"	; whole_file_exact_match
Sound_9E:
	binclude "Sound/SFX/9E.bin"	; whole_file_exact_match
Sound_9F:
	binclude "Sound/SFX/9F.bin"	; whole_file_exact_match
Sound_A0:
	binclude "Sound/SFX/A0.bin"	; whole_file_exact_match
Sound_A1:
	binclude "Sound/SFX/A1.bin"	; whole_file_exact_match
Sound_A2:
	binclude "Sound/SFX/A2.bin"	; whole_file_exact_match
Sound_A3:
	binclude "Sound/SFX/A3.bin"	; whole_file_exact_match
Sound_A4:
	binclude "Sound/SFX/A4.bin"	; whole_file_exact_match
Sound_A5:
	binclude "Sound/SFX/A5.bin"	; whole_file_exact_match
Sound_A6:
	binclude "Sound/SFX/A6.bin"	; whole_file_exact_match
Sound_A7:
	binclude "Sound/SFX/A7.bin"	; whole_file_exact_match
Sound_A8:
	binclude "Sound/SFX/A8.bin"	; whole_file_exact_match
Sound_A9:
	binclude "Sound/SFX/A9.bin"	; whole_file_exact_match
Sound_AA:
	binclude "Sound/SFX/AA.bin"	; whole_file_exact_match
Sound_AB:
	binclude "Sound/SFX/AB.bin"	; whole_file_exact_match
Sound_AC:
	binclude "Sound/SFX/AC.bin"	; whole_file_exact_match
Sound_AD:
	dc.b $22,$F3,$01,$01,$80,$02,$A6,$F4,$17,$0C,$EF,$00,$BC,$48,$F2	; $0FF49C data
Sound_AE:
	binclude "Sound/SFX/AE.bin"	; whole_file_exact_match
Sound_AF:
	binclude "Sound/SFX/AF.bin"	; whole_file_exact_match
Sound_B0:
	binclude "Sound/SFX/B0.bin"	; whole_file_exact_match
Sound_B1:
	binclude "Sound/SFX/B1.bin"	; whole_file_exact_match
Sound_B2:
	binclude "Sound/SFX/B2.bin"	; whole_file_exact_match
Sound_B3:
	binclude "Sound/SFX/B3.bin"	; whole_file_exact_match
Sound_B4:
	binclude "Sound/SFX/B4.bin"	; whole_file_exact_match
Sound_B5:
	binclude "Sound/SFX/B5.bin"	; whole_file_exact_match
Sound_B6:
	binclude "Sound/SFX/B6.bin"	; whole_file_exact_match
Sound_B7:
	binclude "Sound/SFX/B7.bin"	; whole_file_exact_match
Sound_B8:
	binclude "Sound/SFX/B8.bin"	; whole_file_exact_match
Sound_B9:
	binclude "Sound/SFX/B9.bin"	; whole_file_exact_match
Sound_BA:
	binclude "Sound/SFX/BA.bin"	; whole_file_exact_match
Sound_BB:
	dc.b $A5,$F7,$01,$01,$80,$04,$C8,$F7,$FA,$0B,$EF,$00,$9D,$08,$08,$F2	; $0FF7BE data
Sound_BC:
	binclude "Sound/SFX/BC.bin"	; whole_file_exact_match
Sound_BD:
	binclude "Sound/SFX/BD.bin"	; whole_file_exact_match
Sound_BE:
	binclude "Sound/SFX/BE.bin"	; whole_file_exact_match
Sound_BF:
	binclude "Sound/SFX/BF.bin"	; whole_file_exact_match
Sound_C0:
	binclude "Sound/SFX/C0.bin"	; whole_file_exact_match
Sound_C1:
	binclude "Sound/SFX/C1.bin"	; whole_file_exact_match
Sound_C2:
	dc.b $1E,$F9,$01,$01,$80,$C0,$11,$F9,$00,$00,$F3,$E7,$B2,$04,$04,$04	; $0FF907 data
	dc.b $04,$03,$03,$FC,$14,$F9,$F2	; $0FF917 data
Sound_C3:
	binclude "Sound/SFX/C3.bin"	; whole_file_exact_match
Sound_C4:
	binclude "Sound/SFX/C4.bin"	; whole_file_exact_match
Sound_C5:
	binclude "Sound/SFX/C5.bin"	; whole_file_exact_match
Sound_C6:
	binclude "Sound/SFX/C6.bin"	; whole_file_exact_match
Sound_C7:
	binclude "Sound/SFX/C7.bin"	; whole_file_exact_match
Sound_C8:
	dc.b $E0,$F7,$01,$01,$80,$02,$D8,$F7,$0A,$18	; $0FFA21 data
Sound_C9:
	binclude "Sound/SFX/C9.bin"	; whole_file_exact_match
Sound_CA:
	binclude "Sound/SFX/CA.bin"	; whole_file_exact_match
Sound_CB:
	binclude "Sound/SFX/CB.bin"	; whole_file_exact_match
Sound_CC:
	binclude "Sound/SFX/CC.bin"	; whole_file_exact_match
Sound_CD:
	binclude "Sound/SFX/CD.bin"	; whole_file_exact_match
Sound_CE:
	binclude "Sound/SFX/CE.bin"	; whole_file_exact_match
Sound_CF:
	dc.b $6A,$FB,$01,$01,$80,$C0,$4F,$FB,$E1,$00	; $0FFB60 data
Sound_D0:
	binclude "Sound/SFX/D0.bin"	; whole_file_exact_match
Sound_D1:
	binclude "Sound/SFX/D1.bin"	; whole_file_exact_match
Sound_D2:
	binclude "Sound/SFX/D2.bin"	; whole_file_exact_match
Sound_D3:
	binclude "Sound/SFX/D3.bin"	; whole_file_exact_match
Sound_D4:
	binclude "Sound/SFX/D4.bin"	; whole_file_exact_match
Sound_D5:
	binclude "Sound/SFX/D5.bin"	; whole_file_exact_match
Sound_D6:
	binclude "Sound/SFX/D6.bin"	; whole_file_exact_match
Sound_D7:
	binclude "Sound/SFX/D7.bin"	; whole_file_exact_match
Sound_D8:
	binclude "Sound/SFX/D8.bin"	; whole_file_exact_match
Sound_D9:
	binclude "Sound/SFX/D9.bin"	; whole_file_exact_match
Sound_DA:
	binclude "Sound/SFX/DA.bin"	; whole_file_exact_match
Sound_DB:
	dc.b $A9,$FD,$01,$01,$80,$C0,$9E,$FD,$00,$00,$F3,$E7,$D2,$05,$E7,$D4	; $0FFD94 data
	dc.b $16,$FC,$A2,$FD,$F2,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $0FFDA4 data
	dc.b [588]$FF	; $0FFDB4 fill

 if * <> $100000
  fatal "Section size changed: Sound/PCM_SFX_Bank.asm"
 endif
