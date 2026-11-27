; ROM $0E0000-$0F8000 (end exclusive)
 if * <> $E0000
  fatal "Section start moved: Sound/DAC_Driver_Banks.asm"
 endif

DacBank1:
	dc.b $88,$80,$8D,$80,$92,$80,$97,$80,$9C,$80,$A1,$80,$A6,$80,$AB,$80	; $0E0000 data
	dc.b $B0,$80,$B5,$80,$BA,$80,$BF,$80,$C4,$80,$C9,$80,$CE,$80,$D3,$80	; $0E0010 data
	dc.b $D8,$80,$DD,$80,$E2,$80,$E7,$80,$EC,$80,$F1,$80,$F6,$80,$FB,$80	; $0E0020 data
	dc.b $00,$81,$05,$81,$0A,$81,$B9,$81,$BE,$81,$C3,$81,$C8,$81,$CD,$81	; $0E0030 data
	dc.b $D2,$81,$0F,$81,$14,$81,$19,$81,$1E,$81,$23,$81,$28,$81,$2D,$81	; $0E0040 data
	dc.b $32,$81,$37,$81,$3C,$81,$41,$81,$46,$81,$4B,$81,$50,$81,$55,$81	; $0E0050 data
	dc.b $5A,$81,$5F,$81,$64,$81,$69,$81,$6E,$81,$73,$81,$78,$81,$7D,$81	; $0E0060 data
	dc.b $7D,$81,$82,$81,$87,$81,$8C,$81,$91,$81,$96,$81,$9B,$81,$A0,$81	; $0E0070 data
	dc.b $A5,$81,$AA,$81,$AF,$81,$B4,$81	; $0E0080 data
DAC_81_Setup:
	dc.b $04,$7E,$07,$A6,$84	; $0E0088 data
DAC_82_Setup:
	dc.b $0E,$6D,$04,$24,$8C	; $0E008D data
DAC_83_Setup:
	dc.b $14,$6D,$04,$24,$8C	; $0E0092 data
DAC_84_Setup:
	dc.b $1A,$6D,$04,$24,$8C	; $0E0097 data
DAC_85_Setup:
	dc.b $20,$6D,$04,$24,$8C	; $0E009C data
DAC_86_Setup:
	dc.b $04,$CF,$02,$D7,$81	; $0E00A1 data
DAC_87_Setup:
	dc.b $04,$1C,$07,$7C,$B8	; $0E00A6 data
DAC_88_Setup:
	dc.b $06,$27,$12,$0E,$A0	; $0E00AB data
DAC_89_Setup:
	dc.b $0A,$FD,$09,$87,$C4	; $0E00B0 data
DAC_8A_Setup:
	dc.b $14,$60,$01,$35,$B2	; $0E00B5 data
DAC_8B_Setup:
	dc.b $1B,$60,$01,$35,$B2	; $0E00BA data
DAC_8C_Setup:
	dc.b $08,$60,$00,$95,$B3	; $0E00BF data
DAC_8D_Setup:
	dc.b $0B,$87,$04,$F5,$B3	; $0E00C4 data
DAC_8E_Setup:
	dc.b $11,$87,$04,$F5,$B3	; $0E00C9 data
DAC_8F_Setup:
	dc.b $08,$EF,$04,$98,$BF	; $0E00CE data
DAC_90_Setup:
	dc.b $03,$22,$06,$EC,$99	; $0E00D3 data
DAC_91_Setup:
	dc.b $07,$22,$06,$EC,$99	; $0E00D8 data
DAC_92_Setup:
	dc.b $0A,$22,$06,$EC,$99	; $0E00DD data
DAC_93_Setup:
	dc.b $0E,$22,$06,$EC,$99	; $0E00E2 data
DAC_94_Setup:
	dc.b $06,$5B,$09,$91,$90	; $0E00E7 data
DAC_95_Setup:
	dc.b $0A,$5B,$09,$91,$90	; $0E00EC data
DAC_96_Setup:
	dc.b $0D,$5B,$09,$91,$90	; $0E00F1 data
DAC_97_Setup:
	dc.b $12,$5B,$09,$91,$90	; $0E00F6 data
DAC_98_Setup:
	dc.b $0B,$68,$0C,$84,$CE	; $0E00FB data
DAC_99_Setup:
	dc.b $13,$68,$0C,$84,$CE	; $0E0100 data
DAC_9A_Setup:
	dc.b $16,$68,$0C,$84,$CE	; $0E0105 data
DAC_9B_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E010A data
DAC_A2_Setup:
	dc.b $0A,$00,$00,$00,$00	; $0E010F data
DAC_A3_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0114 data
DAC_A4_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0119 data
DAC_A5_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E011E data
DAC_A6_Setup:
	dc.b $09,$00,$00,$00,$00	; $0E0123 data
DAC_A7_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0128 data
DAC_A8_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E012D data
DAC_A9_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E0132 data
DAC_AA_Setup:
	dc.b $0A,$00,$00,$00,$00	; $0E0137 data
DAC_AB_Setup:
	dc.b $0D,$00,$00,$00,$00	; $0E013C data
DAC_AC_Setup:
	dc.b $06,$00,$00,$00,$00	; $0E0141 data
DAC_AD_Setup:
	dc.b $10,$00,$00,$00,$00	; $0E0146 data
DAC_AE_Setup:
	dc.b $18,$00,$00,$49,$81	; $0E014B data
DAC_AF_Setup:
	dc.b $09,$00,$00,$00,$00	; $0E0150 data
DAC_B0_Setup:
	dc.b $12,$00,$00,$53,$81	; $0E0155 data
DAC_B1_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E015A data
DAC_B2_Setup:
	dc.b $16,$00,$00,$00,$00	; $0E015F data
DAC_B3_Setup:
	dc.b $20,$00,$00,$62,$81	; $0E0164 data
DAC_B4_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E0169 data
DAC_B5_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E016E data
DAC_B6_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E0173 data
DAC_B7_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0178 data
DAC_B8_B9_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E017D data
DAC_BA_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0182 data
DAC_BB_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E0187 data
DAC_BC_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E018C data
DAC_BD_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E0191 data
DAC_BE_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E0196 data
DAC_BF_Setup:
	dc.b $1C,$00,$00,$00,$00	; $0E019B data
DAC_C0_Setup:
	dc.b $0B,$00,$00,$00,$00	; $0E01A0 data
DAC_C1_Setup:
	dc.b $0F,$00,$00,$6C,$81	; $0E01A5 data
DAC_C2_Setup:
	dc.b $11,$00,$00,$A8,$81	; $0E01AA data
DAC_C3_Setup:
	dc.b $12,$00,$00,$AD,$81	; $0E01AF data
DAC_C4_Setup:
	dc.b $0B,$00,$00,$B2,$81	; $0E01B4 data
DAC_9C_Setup:
	dc.b $0A,$00,$00,$00,$00	; $0E01B9 data
DAC_9D_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E01BE data
DAC_9E_Setup:
	dc.b $18,$00,$00,$00,$00	; $0E01C3 data
DAC_9F_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E01C8 data
DAC_A0_Setup:
	dc.b $0C,$00,$00,$00,$00	; $0E01CD data
DAC_A1_Setup:
	dc.b $0A,$00,$00,$00,$00	; $0E01D2 data
DAC_86_Data:
	binclude "Sound/DAC/86.bin"	; whole_file_exact_match
DAC_81_Data:
	binclude "Sound/DAC/81.bin"	; whole_file_exact_match
DAC_82_83_84_85_Data:
	binclude "Sound/DAC/82-85.bin"	; whole_file_exact_match
DAC_94_95_96_97_Data:
	binclude "Sound/DAC/94-97.bin"	; whole_file_exact_match
DAC_90_91_92_93_Data:
	binclude "Sound/DAC/90-93.bin"	; whole_file_exact_match
DAC_88_Data:
	binclude "Sound/DAC/88.bin"	; whole_file_exact_match
DAC_8A_8B_Data:
	binclude "Sound/DAC/8A-8B.bin"	; whole_file_exact_match
DAC_8C_Data:
	binclude "Sound/DAC/8C.bin"	; whole_file_exact_match
DAC_8D_8E_Data:
	binclude "Sound/DAC/8D-8E.bin"	; whole_file_exact_match
DAC_87_Data:
	binclude "Sound/DAC/87.bin"	; whole_file_exact_match
DAC_8F_Data:
	binclude "Sound/DAC/8F.bin"	; whole_file_exact_match
DAC_89_Data:
	binclude "Sound/DAC/89.bin"	; whole_file_exact_match
DAC_98_99_9A_Data:
	binclude "Sound/DAC/98-9A.bin"	; whole_file_exact_match
	dc.b [1024]$FF	; $0E5AEC fill
	dc.b [276]$FF	; $0E5EEC fill
Z80_SoundDriver:
	binclude "build/z80_driver.bin"	; whole_file_exact_match
	dc.b [1024]$FF	; $0E7B43 fill
	dc.b [189]$FF	; $0E7F43 fill
DacBank2:
	dc.b $88,$80,$8D,$80,$92,$80,$97,$80,$9C,$80,$A1,$80,$A6,$80,$AB,$80	; $0E8000 data
	dc.b $B0,$80,$B5,$80,$BA,$80,$BF,$80,$C4,$80,$C9,$80,$CE,$80,$D3,$80	; $0E8010 data
	dc.b $D8,$80,$DD,$80,$E2,$80,$E7,$80,$EC,$80,$F1,$80,$F6,$80,$FB,$80	; $0E8020 data
	dc.b $00,$81,$05,$81,$0A,$81,$B9,$81,$BE,$81,$C3,$81,$C8,$81,$CD,$81	; $0E8030 data
	dc.b $D2,$81,$0F,$81,$14,$81,$19,$81,$1E,$81,$23,$81,$28,$81,$2D,$81	; $0E8040 data
	dc.b $32,$81,$37,$81,$3C,$81,$41,$81,$46,$81,$4B,$81,$50,$81,$55,$81	; $0E8050 data
	dc.b $5A,$81,$5F,$81,$64,$81,$69,$81,$6E,$81,$73,$81,$78,$81,$7D,$81	; $0E8060 data
	dc.b $7D,$81,$82,$81,$87,$81,$8C,$81,$91,$81,$96,$81,$9B,$81,$A0,$81	; $0E8070 data
	dc.b $A5,$81,$AA,$81,$AF,$81,$B4,$81	; $0E8080 data
DAC_81_Setup2:
	dc.b $04,$00,$00,$00,$00	; $0E8088 data
DAC_82_Setup2:
	dc.b $0E,$00,$00,$00,$00	; $0E808D data
DAC_83_Setup2:
	dc.b $14,$00,$00,$90,$80	; $0E8092 data
DAC_84_Setup2:
	dc.b $1A,$00,$00,$95,$80	; $0E8097 data
DAC_85_Setup2:
	dc.b $20,$00,$00,$9A,$80	; $0E809C data
DAC_86_Setup2:
	dc.b $04,$00,$00,$00,$00	; $0E80A1 data
DAC_87_Setup2:
	dc.b $04,$00,$00,$00,$00	; $0E80A6 data
DAC_88_Setup2:
	dc.b $06,$00,$00,$00,$00	; $0E80AB data
DAC_89_Setup2:
	dc.b $0A,$00,$00,$00,$00	; $0E80B0 data
DAC_8A_Setup2:
	dc.b $14,$00,$00,$00,$00	; $0E80B5 data
DAC_8B_Setup2:
	dc.b $1B,$00,$00,$B8,$80	; $0E80BA data
DAC_8C_Setup2:
	dc.b $08,$00,$00,$00,$00	; $0E80BF data
DAC_8D_Setup2:
	dc.b $0B,$00,$00,$00,$00	; $0E80C4 data
DAC_8E_Setup2:
	dc.b $11,$00,$00,$C7,$80	; $0E80C9 data
DAC_8F_Setup2:
	dc.b $08,$00,$00,$00,$00	; $0E80CE data
DAC_90_Setup2:
	dc.b $03,$00,$00,$00,$00	; $0E80D3 data
DAC_91_Setup2:
	dc.b $07,$00,$00,$D6,$80	; $0E80D8 data
DAC_92_Setup2:
	dc.b $0A,$00,$00,$DB,$80	; $0E80DD data
DAC_93_Setup2:
	dc.b $0E,$00,$00,$E0,$80	; $0E80E2 data
DAC_94_Setup2:
	dc.b $06,$00,$00,$00,$00	; $0E80E7 data
DAC_95_Setup2:
	dc.b $0A,$00,$00,$EA,$80	; $0E80EC data
DAC_96_Setup2:
	dc.b $0D,$00,$00,$EF,$80	; $0E80F1 data
DAC_97_Setup2:
	dc.b $12,$00,$00,$F4,$80	; $0E80F6 data
DAC_98_Setup2:
	dc.b $0B,$00,$00,$00,$00	; $0E80FB data
DAC_99_Setup2:
	dc.b $13,$00,$00,$FE,$80	; $0E8100 data
DAC_9A_Setup2:
	dc.b $16,$00,$00,$03,$81	; $0E8105 data
DAC_9B_Setup2:
	dc.b $0C,$20,$06,$D7,$81	; $0E810A data
DAC_A2_Setup2:
	dc.b $0A,$58,$0D,$F9,$BB	; $0E810F data
DAC_A3_Setup2:
	dc.b $18,$9E,$02,$51,$C9	; $0E8114 data
DAC_A4_Setup2:
	dc.b $18,$8A,$02,$EF,$CB	; $0E8119 data
DAC_A5_Setup2:
	dc.b $0C,$60,$0C,$79,$CE	; $0E811E data
DAC_A6_Setup2:
	dc.b $09,$D6,$06,$D9,$DA	; $0E8123 data
DAC_A7_Setup2:
	dc.b $18,$F2,$06,$AF,$E1	; $0E8128 data
DAC_A8_Setup2:
	dc.b $18,$7A,$03,$A1,$E8	; $0E812D data
DAC_A9_Setup2:
	dc.b $0C,$4F,$0A,$1B,$EC	; $0E8132 data
DAC_AA_Setup2:
	dc.b $0A,$8E,$06,$6A,$F6	; $0E8137 data
DAC_AB_Setup2:
	dc.b $0D,$00,$00,$00,$00	; $0E813C data
DAC_AC_Setup2:
	dc.b $06,$00,$00,$00,$00	; $0E8141 data
DAC_AD_Setup2:
	dc.b $10,$00,$00,$00,$00	; $0E8146 data
DAC_AE_Setup2:
	dc.b $18,$00,$00,$49,$81	; $0E814B data
DAC_AF_Setup2:
	dc.b $09,$00,$00,$00,$00	; $0E8150 data
DAC_B0_Setup2:
	dc.b $12,$00,$00,$53,$81	; $0E8155 data
DAC_B1_Setup2:
	dc.b $18,$00,$00,$00,$00	; $0E815A data
DAC_B2_Setup2:
	dc.b $16,$00,$00,$00,$00	; $0E815F data
DAC_B3_Setup2:
	dc.b $20,$00,$00,$62,$81	; $0E8164 data
DAC_B4_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E8169 data
DAC_B5_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E816E data
DAC_B6_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E8173 data
DAC_B7_Setup2:
	dc.b $18,$00,$00,$00,$00	; $0E8178 data
DAC_B8_B9_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E817D data
DAC_BA_Setup2:
	dc.b $18,$00,$00,$00,$00	; $0E8182 data
DAC_BB_Setup2:
	dc.b $18,$00,$00,$00,$00	; $0E8187 data
DAC_BC_Setup2:
	dc.b $18,$00,$00,$00,$00	; $0E818C data
DAC_BD_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E8191 data
DAC_BE_Setup2:
	dc.b $0C,$00,$00,$00,$00	; $0E8196 data
DAC_BF_Setup2:
	dc.b $1C,$00,$00,$00,$00	; $0E819B data
DAC_C0_Setup2:
	dc.b $0B,$00,$00,$00,$00	; $0E81A0 data
DAC_C1_Setup2:
	dc.b $0F,$00,$00,$6C,$81	; $0E81A5 data
DAC_C2_Setup2:
	dc.b $11,$00,$00,$A8,$81	; $0E81AA data
DAC_C3_Setup2:
	dc.b $12,$00,$00,$AD,$81	; $0E81AF data
DAC_C4_Setup2:
	dc.b $0B,$00,$00,$B2,$81	; $0E81B4 data
DAC_9C_Setup2:
	dc.b $0A,$32,$03,$F7,$87	; $0E81B9 data
DAC_9D_Setup2:
	dc.b $18,$49,$02,$29,$8B	; $0E81BE data
DAC_9E_Setup2:
	dc.b $18,$80,$02,$72,$8D	; $0E81C3 data
DAC_9F_Setup2:
	dc.b $0C,$A5,$12,$F2,$8F	; $0E81C8 data
DAC_A0_Setup2:
	dc.b $0C,$BA,$0D,$97,$A2	; $0E81CD data
DAC_A1_Setup2:
	dc.b $0A,$A8,$0B,$51,$B0	; $0E81D2 data
DAC_9B_Data:
	binclude "Sound/DAC/9B.bin"	; whole_file_exact_match
DAC_9C_Data:
	binclude "Sound/DAC/9C.bin"	; whole_file_exact_match
DAC_9D_Data:
	binclude "Sound/DAC/9D.bin"	; whole_file_exact_match
DAC_9E_Data:
	binclude "Sound/DAC/9E.bin"	; whole_file_exact_match
DAC_9F_Data:
	binclude "Sound/DAC/9F.bin"	; whole_file_exact_match
DAC_A0_Data:
	binclude "Sound/DAC/A0.bin"	; whole_file_exact_match
DAC_A1_Data:
	binclude "Sound/DAC/A1.bin"	; whole_file_exact_match
DAC_A2_Data:
	binclude "Sound/DAC/A2.bin"	; whole_file_exact_match
DAC_A3_Data:
	binclude "Sound/DAC/A3.bin"	; whole_file_exact_match
DAC_A4_Data:
	binclude "Sound/DAC/A4.bin"	; whole_file_exact_match
DAC_A5_Data:
	binclude "Sound/DAC/A5.bin"	; whole_file_exact_match
DAC_A6_Data:
	binclude "Sound/DAC/A6.bin"	; whole_file_exact_match
DAC_A7_Data:
	binclude "Sound/DAC/A7.bin"	; whole_file_exact_match
DAC_A8_Data:
	binclude "Sound/DAC/A8.bin"	; whole_file_exact_match
DAC_A9_Data:
	binclude "Sound/DAC/A9.bin"	; whole_file_exact_match
DAC_AA_Data:
	binclude "Sound/DAC/AA.bin"	; whole_file_exact_match
	dc.b [776]$FF	; $0EFCF8 fill
DacBank3:
	dc.b $88,$80,$8D,$80,$92,$80,$97,$80,$9C,$80,$A1,$80,$A6,$80,$AB,$80	; $0F0000 data
	dc.b $B0,$80,$B5,$80,$BA,$80,$BF,$80,$C4,$80,$C9,$80,$CE,$80,$D3,$80	; $0F0010 data
	dc.b $D8,$80,$DD,$80,$E2,$80,$E7,$80,$EC,$80,$F1,$80,$F6,$80,$FB,$80	; $0F0020 data
	dc.b $00,$81,$05,$81,$0A,$81,$B9,$81,$BE,$81,$C3,$81,$C8,$81,$CD,$81	; $0F0030 data
	dc.b $D2,$81,$0F,$81,$14,$81,$19,$81,$1E,$81,$23,$81,$28,$81,$2D,$81	; $0F0040 data
	dc.b $32,$81,$37,$81,$3C,$81,$41,$81,$46,$81,$4B,$81,$50,$81,$55,$81	; $0F0050 data
	dc.b $5A,$81,$5F,$81,$64,$81,$69,$81,$6E,$81,$73,$81,$78,$81,$7D,$81	; $0F0060 data
	dc.b $7D,$81,$82,$81,$87,$81,$8C,$81,$91,$81,$96,$81,$9B,$81,$A0,$81	; $0F0070 data
	dc.b $A5,$81,$AA,$81,$AF,$81,$B4,$81	; $0F0080 data
DAC_81_Setup3:
	dc.b $04,$00,$00,$00,$00	; $0F0088 data
DAC_82_Setup3:
	dc.b $0E,$00,$00,$00,$00	; $0F008D data
DAC_83_Setup3:
	dc.b $14,$00,$00,$90,$80	; $0F0092 data
DAC_84_Setup3:
	dc.b $1A,$00,$00,$95,$80	; $0F0097 data
DAC_85_Setup3:
	dc.b $20,$00,$00,$9A,$80	; $0F009C data
DAC_86_Setup3:
	dc.b $04,$00,$00,$00,$00	; $0F00A1 data
DAC_87_Setup3:
	dc.b $04,$00,$00,$00,$00	; $0F00A6 data
DAC_88_Setup3:
	dc.b $06,$00,$00,$00,$00	; $0F00AB data
DAC_89_Setup3:
	dc.b $0A,$00,$00,$00,$00	; $0F00B0 data
DAC_8A_Setup3:
	dc.b $14,$00,$00,$00,$00	; $0F00B5 data
DAC_8B_Setup3:
	dc.b $1B,$00,$00,$B8,$80	; $0F00BA data
DAC_8C_Setup3:
	dc.b $08,$00,$00,$00,$00	; $0F00BF data
DAC_8D_Setup3:
	dc.b $0B,$00,$00,$00,$00	; $0F00C4 data
DAC_8E_Setup3:
	dc.b $11,$00,$00,$C7,$80	; $0F00C9 data
DAC_8F_Setup3:
	dc.b $08,$00,$00,$00,$00	; $0F00CE data
DAC_90_Setup3:
	dc.b $03,$00,$00,$00,$00	; $0F00D3 data
DAC_91_Setup3:
	dc.b $07,$00,$00,$D6,$80	; $0F00D8 data
DAC_92_Setup3:
	dc.b $0A,$00,$00,$DB,$80	; $0F00DD data
DAC_93_Setup3:
	dc.b $0E,$00,$00,$E0,$80	; $0F00E2 data
DAC_94_Setup3:
	dc.b $06,$00,$00,$00,$00	; $0F00E7 data
DAC_95_Setup3:
	dc.b $0A,$00,$00,$EA,$80	; $0F00EC data
DAC_96_Setup3:
	dc.b $0D,$00,$00,$EF,$80	; $0F00F1 data
DAC_97_Setup3:
	dc.b $12,$00,$00,$F4,$80	; $0F00F6 data
DAC_98_Setup3:
	dc.b $0B,$00,$00,$00,$00	; $0F00FB data
DAC_99_Setup3:
	dc.b $13,$00,$00,$FE,$80	; $0F0100 data
DAC_9A_Setup3:
	dc.b $16,$00,$00,$03,$81	; $0F0105 data
DAC_9B_Setup3:
	dc.b $0C,$00,$00,$00,$00	; $0F010A data
DAC_A2_Setup3:
	dc.b $0A,$00,$00,$00,$00	; $0F010F data
DAC_A3_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F0114 data
DAC_A4_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F0119 data
DAC_A5_Setup3:
	dc.b $0C,$00,$00,$00,$00	; $0F011E data
DAC_A6_Setup3:
	dc.b $09,$00,$00,$00,$00	; $0F0123 data
DAC_A7_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F0128 data
DAC_A8_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F012D data
DAC_A9_Setup3:
	dc.b $0C,$00,$00,$00,$00	; $0F0132 data
DAC_AA_Setup3:
	dc.b $0A,$00,$00,$00,$00	; $0F0137 data
DAC_AB_Setup3:
	dc.b $0D,$04,$09,$D7,$81	; $0F013C data
DAC_AC_Setup3:
	dc.b $06,$81,$05,$DB,$8A	; $0F0141 data
DAC_AD_Setup3:
	dc.b $10,$BC,$01,$5C,$90	; $0F0146 data
DAC_AE_Setup3:
	dc.b $18,$BC,$01,$5C,$90	; $0F014B data
DAC_AF_Setup3:
	dc.b $09,$6C,$03,$18,$92	; $0F0150 data
DAC_B0_Setup3:
	dc.b $12,$6C,$03,$18,$92	; $0F0155 data
DAC_B1_Setup3:
	dc.b $18,$85,$0B,$E0,$A8	; $0F015A data
DAC_B2_Setup3:
	dc.b $16,$48,$08,$65,$B4	; $0F015F data
DAC_B3_Setup3:
	dc.b $20,$48,$08,$65,$B4	; $0F0164 data
DAC_B4_Setup3:
	dc.b $0C,$FD,$05,$AD,$BC	; $0F0169 data
DAC_B5_Setup3:
	dc.b $0C,$40,$06,$AA,$C2	; $0F016E data
DAC_B6_Setup3:
	dc.b $0C,$55,$05,$EA,$C8	; $0F0173 data
DAC_B7_Setup3:
	dc.b $18,$B1,$04,$3F,$CE	; $0F0178 data
DAC_B8_B9_Setup3:
	dc.b $0C,$3A,$06,$F0,$D2	; $0F017D data
DAC_BA_Setup3:
	dc.b $18,$B3,$04,$2A,$D9	; $0F0182 data
DAC_BB_Setup3:
	dc.b $18,$B6,$01,$DD,$DD	; $0F0187 data
DAC_BC_Setup3:
	dc.b $18,$B7,$08,$93,$DF	; $0F018C data
DAC_BD_Setup3:
	dc.b $0C,$BE,$05,$4A,$E8	; $0F0191 data
DAC_BE_Setup3:
	dc.b $0C,$10,$07,$08,$EE	; $0F0196 data
DAC_BF_Setup3:
	dc.b $1C,$DC,$01,$18,$F5	; $0F019B data
DAC_C0_Setup3:
	dc.b $0B,$36,$08,$F4,$F6	; $0F01A0 data
DAC_C1_Setup3:
	dc.b $0F,$FD,$05,$AD,$BC	; $0F01A5 data
DAC_C2_Setup3:
	dc.b $11,$FD,$05,$AD,$BC	; $0F01AA data
DAC_C3_Setup3:
	dc.b $12,$FD,$05,$AD,$BC	; $0F01AF data
DAC_C4_Setup3:
	dc.b $0B,$FD,$05,$AD,$BC	; $0F01B4 data
DAC_9C_Setup3:
	dc.b $0A,$00,$00,$00,$00	; $0F01B9 data
DAC_9D_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F01BE data
DAC_9E_Setup3:
	dc.b $18,$00,$00,$00,$00	; $0F01C3 data
DAC_9F_Setup3:
	dc.b $0C,$00,$00,$00,$00	; $0F01C8 data
DAC_A0_Setup3:
	dc.b $0C,$00,$00,$00,$00	; $0F01CD data
DAC_A1_Setup3:
	dc.b $0A,$00,$00,$00,$00	; $0F01D2 data
DAC_AB_Data:
	binclude "Sound/DAC/AB.bin"	; whole_file_exact_match
DAC_AC_Data:
	binclude "Sound/DAC/AC.bin"	; whole_file_exact_match
DAC_AD_AE_Data:
	binclude "Sound/DAC/AD-AE.bin"	; whole_file_exact_match
DAC_AF_Data:
	binclude "Sound/DAC/AF.bin"	; whole_file_exact_match
DAC_B0_Data:
	binclude "Sound/DAC/B0.bin"	; whole_file_exact_match
DAC_B1_Data:
	binclude "Sound/DAC/B1.bin"	; whole_file_exact_match
DAC_B2_B3_Data:
	binclude "Sound/DAC/Sonic 3 B2-B3.bin"	; whole_file_exact_match
DAC_B4_C1_C2_C3_C4_Data:
	binclude "Sound/DAC/B4C1-C4.bin"	; whole_file_exact_match
DAC_B5_Data:
	binclude "Sound/DAC/B5.bin"	; whole_file_exact_match
DAC_B6_Data:
	binclude "Sound/DAC/B6.bin"	; whole_file_exact_match
DAC_B7_Data:
	binclude "Sound/DAC/B7.bin"	; whole_file_exact_match
DAC_B8_B9_Data:
	binclude "Sound/DAC/B8-B9.bin"	; whole_file_exact_match
DAC_BA_Data:
	binclude "Sound/DAC/BA.bin"	; whole_file_exact_match
DAC_BB_Data:
	binclude "Sound/DAC/BB.bin"	; whole_file_exact_match
DAC_BC_Data:
	binclude "Sound/DAC/BC.bin"	; whole_file_exact_match
DAC_BD_Data:
	binclude "Sound/DAC/BD.bin"	; whole_file_exact_match
DAC_BE_Data:
	binclude "Sound/DAC/BE.bin"	; whole_file_exact_match
DAC_BF_Data:
	binclude "Sound/DAC/BF.bin"	; whole_file_exact_match
DAC_C0_Data:
	binclude "Sound/DAC/C0.bin"	; whole_file_exact_match
	dc.b [214]$FF	; $0F7F2A fill

 if * <> $F8000
  fatal "Section size changed: Sound/DAC_Driver_Banks.asm"
 endif
