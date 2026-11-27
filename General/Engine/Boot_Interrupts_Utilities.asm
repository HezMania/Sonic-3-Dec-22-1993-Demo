; ROM $000200-$0034FE (end exclusive)
 if * <> $200
  fatal "Section start moved: General/Engine/Boot_Interrupts_Utilities.asm"
 endif

ErrorTrap:
	nop	; $000200
	nop	; $000202
	bra.s	ErrorTrap	; $000204
EntryPoint:
	lea	($FFFFFE00).w,a7	; $000206
	tst.l	($A10008).l	; $00020A
	bne.s	loc_000218	; $000210
	tst.w	($A1000C).l	; $000212
loc_000218:
	bne.s	Init_SkipPowerOn	; $000218
	lea	SetupValues(pc),a5	; $00021A
	movem.w	(a5)+,d5/d6/d7	; $00021E
	movem.l	(a5)+,a0/a1/a2/a3/a4	; $000222
	move.b	-$10FF(a1),d0	; $000226
	andi.b	#$F,d0	; $00022A
	beq.s	SkipSecurity	; $00022E
	move.l	#$53454741,$2F00(a1)	; $000230
SkipSecurity:
	move.w	(a4),d0	; $000238
	moveq	#$0,d0	; $00023A
	movea.l	d0,a6	; $00023C
	move	a6,usp	; $00023E
	moveq	#$17,d1	; $000240
Init_VDPRegs:
	move.b	(a5)+,d5	; $000242
	move.w	d5,(a4)	; $000244
	add.w	d7,d5	; $000246
	dbf	d1,Init_VDPRegs	; $000248
	move.l	(a5)+,(a4)	; $00024C
	move.w	d0,(a3)	; $00024E
	move.w	d7,(a1)	; $000250
	move.w	d7,(a2)	; $000252
WaitForZ80:
	btst	d0,(a1)	; $000254
	bne.s	WaitForZ80	; $000256
	moveq	#$25,d2	; $000258
Init_SoundRAM:
	move.b	(a5)+,(a0)+	; $00025A
	dbf	d2,Init_SoundRAM	; $00025C
	move.w	d0,(a2)	; $000260
	move.w	d0,(a1)	; $000262
	move.w	d7,(a2)	; $000264
Init_ClearRAM:
	move.l	d0,-(a6)	; $000266
	dbf	d6,Init_ClearRAM	; $000268
	move.l	(a5)+,(a4)	; $00026C
	move.l	(a5)+,(a4)	; $00026E
	moveq	#$1F,d3	; $000270
Init_ClearCRAM:
	move.l	d0,(a3)	; $000272
	dbf	d3,Init_ClearCRAM	; $000274
	move.l	(a5)+,(a4)	; $000278
	moveq	#$13,d4	; $00027A
Init_ClearVSRAM:
	move.l	d0,(a3)	; $00027C
	dbf	d4,Init_ClearVSRAM	; $00027E
	moveq	#$3,d5	; $000282
Init_InputPSG:
	move.b	(a5)+,$11(a3)	; $000284
	dbf	d5,Init_InputPSG	; $000288
	move.w	d0,(a2)	; $00028C
	movem.l	(a6),d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $00028E
	move.w	#$2700,sr	; $000292
Init_SkipPowerOn:
	bra.s	Test_CountryCode	; $000296
SetupValues:
	dc.b $80,$00,$3F,$FF,$01,$00,$00,$A0,$00,$00,$00,$A1,$11,$00,$00,$A1	; $000298 data
	dc.b $12,$00,$00,$C0,$00,$00,$00,$C0,$00,$04	; $0002A8 data
VDPInitValues:
	dc.b $04,$14,$30,$3C,$07,$6C,$00,$00,$00,$00,$FF,$00,$81,$37,$00,$01	; $0002B2 data
	dc.b $01,$00,$00,$FF,$FF,$00,$00,$80	; $0002C2 data
VDPInitValues_End:
	dc.b $40,$00,$00,$80	; $0002CA data
Z80StartupCodeBegin:
	dc.b $AF,$01,$D9,$1F,$11,$27,$00,$21,$26,$00,$F9,$77,$ED,$B0,$DD,$E1	; $0002CE data
	dc.b $FD,$E1,$ED,$47,$ED,$4F,$D1,$E1,$F1,$08,$D9,$C1,$D1,$E1,$F1,$F9	; $0002DE data
	dc.b $F3,$ED,$56,$36,$E9,$E9,$81,$04,$8F,$02,$C0,$00,$00,$00,$40,$00	; $0002EE data
	dc.b $00,$10	; $0002FE data
PSGInitValues:
	dc.b $9F,$BF,$DF,$FF	; $000300 data
Test_CountryCode:
	tst.w	($C00004).l	; $000304
	clr.l	d0	; $00030A
	move.b	($A10001).l,d0	; $00030C
	lsr.b	#6,d0	; $000312
	andi.b	#$3,d0	; $000314
	lea	asc_440(pc),a0	; $000318
	move.b	$0(a0,d0.w),d0	; $00031C
	tst.b	d0	; $000320
	beq.w	loc_000408	; $000322
	lea	(Data_0001F0).l,a0	; $000326
	move.w	#$F,d1	; $00032C
loc_000330:
	cmp.b	(a0),d0	; $000330
	beq.w	Test_Checksum	; $000332
	addq.l	#1,a0	; $000336
	dbf	d1,loc_000330	; $000338
	lea	($C00000).l,a4	; $00033C
	lea	($C00004).l,a5	; $000342
	move.w	#$8164,(a5)	; $000348
	move.w	#$8230,(a5)	; $00034C
	move.w	#$8C81,(a5)	; $000350
	move.w	#$8F02,(a5)	; $000354
	move.w	#$9001,(a5)	; $000358
	move.l	#$C0020000,(a5)	; $00035C
	move.w	#$EEE,(a4)	; $000362
	move.l	#$40000000,(a5)	; $000366
	lea	byte_0004C2(pc),a0	; $00036C
	move.w	#$3A,d0	; $000370
	move.l	#$10000000,d2	; $000374
loc_00037A:
	move.w	#$7,d6	; $00037A
loc_00037E:
	move.b	(a0)+,d1	; $00037E
	move.l	#$0,d4	; $000380
	move.w	#$7,d5	; $000386
loc_00038A:
	rol.l	#4,d2	; $00038A
	ror.b	#1,d1	; $00038C
	bcc.s	loc_000392	; $00038E
	or.l	d2,d4	; $000390
loc_000392:
	dbf	d5,loc_00038A	; $000392
	move.l	d4,(a4)	; $000396
	dbf	d6,loc_00037E	; $000398
	dbf	d0,loc_00037A	; $00039C
	move.b	#$8,d1	; $0003A0
	lea	byte_000458(pc),a0	; $0003A4
	move.b	(a0)+,d0	; $0003A8
	bsr.w	sub_00040A	; $0003AA
	lea	(Data_0001F0).l,a1	; $0003AE
loc_0003B4:
	cmpi.b	#$20,(a1)	; $0003B4
	beq.s	loc_0003FC	; $0003B8
	lea	word_000444(pc),a2	; $0003BA
loc_0003BE:
	move.w	(a2)+,d4	; $0003BE
	tst.b	d4	; $0003C0
	beq.s	loc_0003F8	; $0003C2
	cmp.b	(a1),d4	; $0003C4
	bne.s	loc_0003F4	; $0003C6
	cmpi.b	#$20,$1(a1)	; $0003C8
	bne.s	loc_0003E4	; $0003CE
	cmpa.l	#$1F0,a1	; $0003D0
	beq.s	loc_0003E4	; $0003D6
	lea	byte_000475(pc),a0	; $0003D8
	move.b	(a0)+,d0	; $0003DC
	addq.w	#1,d1	; $0003DE
	bsr.w	sub_00040A	; $0003E0
loc_0003E4:
	lea	asc_440(pc),a0	; $0003E4
	adda.l	(a2)+,a0	; $0003E8
	move.b	(a0)+,d0	; $0003EA
	addq.w	#1,d1	; $0003EC
	bsr.w	sub_00040A	; $0003EE
	bra.s	loc_0003F8	; $0003F2
loc_0003F4:
	addq.l	#4,a2	; $0003F4
	bra.s	loc_0003BE	; $0003F6
loc_0003F8:
	addq.l	#1,a1	; $0003F8
	bra.s	loc_0003B4	; $0003FA
loc_0003FC:
	lea	byte_000478(pc),a0	; $0003FC
	move.b	(a0)+,d0	; $000400
	addq.w	#1,d1	; $000402
	bsr.w	sub_00040A	; $000404
loc_000408:
	bra.s	loc_000408	; $000408
sub_00040A:
	move.b	d1,d2	; $00040A
	andi.l	#$FF,d2	; $00040C
	swap	d2	; $000412
	lsl.l	#7,d2	; $000414
	move.b	d0,d3	; $000416
	andi.l	#$FF,d3	; $000418
	swap	d3	; $00041E
	asl.l	#1,d3	; $000420
	add.l	d3,d2	; $000422
	addi.l	#$40000003,d2	; $000424
	move.l	d2,(a5)	; $00042A
loc_00042C:
	tst.b	(a0)	; $00042C
	beq.s	locret_00043E	; $00042E
	move.b	(a0)+,d2	; $000430
	subi.b	#$20,d2	; $000432
	andi.w	#$FF,d2	; $000436
	move.w	d2,(a4)	; $00043A
	bra.s	loc_00042C	; $00043C
locret_00043E:
	rts	; $00043E
asc_440:
	dc.b $4A,$00,$55,$45	; $000440 data
word_000444:
	dc.b $00,$4A,$00,$00,$00,$42,$00,$55,$00,$00,$00,$53,$00,$45,$00,$00	; $000444 data
	dc.b $00,$61,$00,$00	; $000454 data
byte_000458:
	dc.b $06,$44,$45,$56,$45,$4C,$4F,$50,$45,$44,$20,$46,$4F,$52,$20,$55	; $000458 data
	dc.b $53,$45,$20,$4F,$4E,$4C,$59,$20,$57,$49,$54,$48,$00	; $000468 data
byte_000475:
	dc.b $12,$26,$00	; $000475 data
byte_000478:
	dc.b $0F,$53,$59,$53,$54,$45,$4D,$53,$2E,$00,$0C,$4E,$54,$53,$43,$20	; $000478 data
	dc.b $4D,$45,$47,$41,$20,$44,$52,$49,$56,$45,$00,$0D,$4E,$54,$53,$43	; $000488 data
	dc.b $20,$47,$45,$4E,$45,$53,$49,$53,$00,$04,$50,$41,$4C,$20,$41,$4E	; $000498 data
	dc.b $44,$20,$46,$52,$45,$4E,$43,$48,$20,$53,$45,$43,$41,$4D,$20,$4D	; $0004A8 data
	dc.b $45,$47,$41,$20,$44,$52,$49,$56,$45,$00	; $0004B8 data
byte_0004C2:
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$18,$18,$18,$18,$00,$18,$18,$00	; $0004C2 data
	dc.b $36,$36,$48,$00,$00,$00,$00,$00,$12,$12,$7F,$12,$7F,$24,$24,$00	; $0004D2 data
	dc.b $08,$3F,$48,$3E,$09,$7E,$08,$00,$71,$52,$74,$08,$17,$25,$47,$00	; $0004E2 data
	dc.b $18,$24,$18,$29,$45,$46,$39,$00,$30,$30,$40,$00,$00,$00,$00,$00	; $0004F2 data
	dc.b $0C,$10,$20,$20,$20,$10,$0C,$00,$30,$08,$04,$04,$04,$08,$30,$00	; $000502 data
	dc.b $00,$08,$2A,$1C,$2A,$08,$00,$00,$08,$08,$08,$7F,$08,$08,$08,$00	; $000512 data
	dc.b $00,$00,$00,$00,$00,$30,$30,$40,$00,$00,$00,$7F,$00,$00,$00,$00	; $000522 data
	dc.b $00,$00,$00,$00,$00,$30,$30,$00,$01,$02,$04,$08,$10,$20,$40,$00	; $000532 data
	dc.b $1E,$33,$33,$33,$33,$33,$1E,$00,$18,$38,$18,$18,$18,$18,$3C,$00	; $000542 data
	dc.b $3E,$63,$63,$0E,$38,$60,$7F,$00,$3E,$63,$03,$1E,$03,$63,$3E,$00	; $000552 data
	dc.b $06,$0E,$1E,$36,$66,$7F,$06,$00,$7E,$60,$7E,$63,$03,$63,$3E,$00	; $000562 data
	dc.b $3E,$63,$60,$7E,$63,$63,$3E,$00,$3F,$63,$06,$06,$0C,$0C,$18,$00	; $000572 data
	dc.b $3E,$63,$63,$3E,$63,$63,$3E,$00,$3E,$63,$63,$3F,$03,$63,$3E,$00	; $000582 data
	dc.b $00,$18,$18,$00,$00,$18,$18,$00,$00,$18,$18,$00,$00,$18,$18,$20	; $000592 data
	dc.b $03,$0C,$30,$40,$30,$0C,$03,$00,$00,$00,$7F,$00,$7F,$00,$00,$00	; $0005A2 data
	dc.b $60,$18,$06,$01,$06,$18,$60,$00,$3E,$63,$03,$1E,$18,$00,$18,$00	; $0005B2 data
	dc.b $3C,$42,$39,$49,$49,$49,$36,$00,$1C,$1C,$36,$36,$7F,$63,$63,$00	; $0005C2 data
	dc.b $7E,$63,$63,$7E,$63,$63,$7E,$00,$3E,$73,$60,$60,$60,$73,$3E,$00	; $0005D2 data
	dc.b $7E,$63,$63,$63,$63,$63,$7E,$00,$3F,$30,$30,$3E,$30,$30,$3F,$00	; $0005E2 data
	dc.b $3F,$30,$30,$3E,$30,$30,$30,$00,$3E,$73,$60,$67,$63,$73,$3E,$00	; $0005F2 data
	dc.b $66,$66,$66,$7E,$66,$66,$66,$00,$18,$18,$18,$18,$18,$18,$18,$00	; $000602 data
	dc.b $0C,$0C,$0C,$0C,$CC,$CC,$78,$00,$63,$66,$6C,$78,$6C,$66,$63,$00	; $000612 data
	dc.b $60,$60,$60,$60,$60,$60,$7F,$00,$63,$77,$7F,$6B,$6B,$63,$63,$00	; $000622 data
	dc.b $63,$73,$7B,$7F,$6F,$67,$63,$00,$3E,$63,$63,$63,$63,$63,$3E,$00	; $000632 data
	dc.b $7E,$63,$63,$7E,$60,$60,$60,$00,$3E,$63,$63,$63,$6F,$63,$3F,$00	; $000642 data
	dc.b $7E,$63,$63,$7E,$68,$66,$67,$00,$3E,$63,$70,$3E,$07,$63,$3E,$00	; $000652 data
	dc.b $7E,$18,$18,$18,$18,$18,$18,$00,$66,$66,$66,$66,$66,$66,$3C,$00	; $000662 data
	dc.b $63,$63,$63,$36,$36,$1C,$1C,$00,$6B,$6B,$6B,$6B,$6B,$7F,$36,$00	; $000672 data
	dc.b $63,$63,$36,$1C,$36,$63,$63,$00,$66,$66,$66,$3C,$18,$18,$18,$00	; $000682 data
	dc.b $7F,$07,$0E,$1C,$38,$70,$7F,$00	; $000692 data
Test_Checksum:
	move.w	($C00004).l,d1	; $00069A
	btst	#$1,d1	; $0006A0
	bne.s	Test_Checksum	; $0006A4
	btst	#$6,($A1000D).l	; $0006A6
	beq.s	loc_0006BC	; $0006AE
	cmpi.l	#$696E6974,($FFFFFFFC).w	; $0006B0
	beq.w	loc_00070C	; $0006B8
loc_0006BC:
	movea.l	#$200,a0	; $0006BC
	movea.l	#$1A4,a1	; $0006C2
	move.l	(a1),d0	; $0006C8
	moveq	#$0,d1	; $0006CA
	add.w	(a0)+,d1	; $0006CC
	cmp.l	a0,d0	; $0006CE
	nop	; $0006D0
	nop	; $0006D2
	movea.l	#$18E,a1	; $0006D4
	cmp.w	(a1),d1	; $0006DA
	nop	; $0006DC
	nop	; $0006DE
	lea	($FFFFFE00).w,a6	; $0006E0
	moveq	#$0,d7	; $0006E4
	move.w	#$7F,d6	; $0006E6
loc_0006EA:
	move.l	d7,(a6)+	; $0006EA
	dbf	d6,loc_0006EA	; $0006EC
	move.b	($A10001).l,d0	; $0006F0
	andi.b	#$C0,d0	; $0006F6
	move.b	d0,($FFFFFFF8).w	; $0006FA
	move.b	#$3,(CURRENT_SPECIAL_STAGE).w	; $0006FE
	move.l	#$696E6974,($FFFFFFFC).w	; $000704
loc_00070C:
	bsr.w	DetectPAL	; $00070C
	lea	($FF0000).l,a6	; $000710
	moveq	#$0,d7	; $000716
	move.w	#$3F7F,d6	; $000718
loc_00071C:
	move.l	d7,(a6)+	; $00071C
	dbf	d6,loc_00071C	; $00071E
	bsr.w	Init_VDP	; $000722
	bsr.w	SndDrvInit	; $000726
	bsr.w	Init_Controllers	; $00072A
	move.b	#$0,(GAME_MODE).w	; $00072E
Demo_MainLoop:
	move.b	(GAME_MODE).w,d0	; $000734
	andi.w	#$7C,d0	; $000738
	movea.l	Demo_GameModeTable(pc,d0.w),a0	; $00073C
	jsr	(a0)	; $000740
	bra.s	Demo_MainLoop	; $000742
Demo_GameModeTable:
	dc.l Title_Screen	; $000744
	dc.l SpecialStage	; $000748
	dc.l SpecialStage_Results	; $00074C
ChecksumError2:
	move.l	d1,-(a7)	; $000750
	bsr.w	Init_VDP	; $000752
	move.l	(a7)+,d1	; $000756
ChecksumError2_Loop:
	move.l	#$C0000000,($C00004).l	; $000758
	move.w	d7,($C00000).l	; $000762
	addq.w	#1,d7	; $000768
	bra.s	ChecksumError2_Loop	; $00076A
ChecksumError:
	move.l	#$C0000000,($C00004).l	; $00076C
	moveq	#$3F,d7	; $000776
loc_000778:
	move.w	#$E,($C00000).l	; $000778
	dbf	d7,loc_000778	; $000780
ChecksumError_Loop:
	bra.s	ChecksumError_Loop	; $000784
DetectPAL:
	lea	($C00004).l,a5	; $000786
	move.w	#$8174,(a5)	; $00078C
	moveq	#$0,d0	; $000790
loc_000792:
	move.w	(a5),d1	; $000792
	andi.w	#$8,d1	; $000794
	beq.s	loc_000792	; $000798
loc_00079A:
	move.w	(a5),d1	; $00079A
	andi.w	#$8,d1	; $00079C
	bne.s	loc_00079A	; $0007A0
loc_0007A2:
	addq.w	#1,d0	; $0007A2
	move.w	(a5),d1	; $0007A4
	andi.w	#$8,d1	; $0007A6
	beq.s	loc_0007A2	; $0007AA
	move.w	d0,($FFFFFFF6).w	; $0007AC
	rts	; $0007B0
VInt:
	nop	; $0007B2
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $0007B4
	tst.b	(V_INT_ROUTINE).w	; $0007B8
	beq.w	VInt_0_Main	; $0007BC
loc_0007C0:
	move.w	($C00004).l,d0	; $0007C0
	andi.w	#$8,d0	; $0007C6
	beq.s	loc_0007C0	; $0007CA
	move.l	#$40000010,($C00004).l	; $0007CC
	move.l	(V_SCROLL_VALUE_FG).w,($C00000).l	; $0007D6
	btst	#$6,($FFFFFFF8).w	; $0007DE
	beq.s	loc_0007EE	; $0007E4
	move.w	#$700,d0	; $0007E6
loc_0007EA:
	dbf	d0,loc_0007EA	; $0007EA
loc_0007EE:
	move.b	(V_INT_ROUTINE).w,d0	; $0007EE
	move.b	#$0,(V_INT_ROUTINE).w	; $0007F2
	move.w	#$1,(H_INT_FLAG).w	; $0007F8
	andi.w	#$3E,d0	; $0007FE
	move.w	VInt_Table(pc,d0.w),d0	; $000802
	jsr	VInt_Table(pc,d0.w)	; $000806
VInt_Done:
	addq.l	#1,(V_INT_RUN_COUNT).w	; $00080A
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $00080E
	rte	; $000812
VInt_Table:
	dc.w VInt_0-VInt_Table	; $000814
	dc.w VInt_2-VInt_Table	; $000816
	dc.w VInt_4-VInt_Table	; $000818
	dc.w VInt_6-VInt_Table	; $00081A
	dc.w VInt_8-VInt_Table	; $00081C
	dc.w VInt_A_C-VInt_Table	; $00081E
	dc.w VInt_A_C-VInt_Table	; $000820
	dc.w VInt_E-VInt_Table	; $000822
	dc.w VInt_10-VInt_Table	; $000824
	dc.w VInt_12-VInt_Table	; $000826
	dc.w VInt_14-VInt_Table	; $000828
	dc.w VInt_16-VInt_Table	; $00082A
	dc.w VInt_18-VInt_Table	; $00082C
	dc.w VInt_1A-VInt_Table	; $00082E
	dc.w VInt_1C-VInt_Table	; $000830
	dc.w VInt_1E-VInt_Table	; $000832
VInt_0:
	addq.w	#4,a7	; $000834
VInt_0_Main:
	addq.w	#1,(LAG_FRAME_COUNT).w	; $000836
	cmpi.b	#$80,(GAME_MODE).w	; $00083A
	beq.s	VInt_0_Level	; $000840
	cmpi.b	#$80,(GAME_MODE).w	; $000842
	beq.s	VInt_0_Level	; $000848
	cmpi.b	#$0,(GAME_MODE).w	; $00084A
	beq.s	VInt_0_Level	; $000850
	cmpi.b	#$0,(GAME_MODE).w	; $000852
	beq.s	VInt_0_Level	; $000858
	move.w	#$100,($A11100).l	; $00085A
loc_000862:
	btst	#$0,($A11100).l	; $000862
	bne.s	loc_000862	; $00086A
	bsr.w	sndDriverInput	; $00086C
	move.w	#$0,($A11100).l	; $000870
	bra.s	VInt_Done	; $000878
VInt_0_Level:
	tst.b	(WATER_FLAG).w	; $00087A
	beq.w	VInt_0_NoWater	; $00087E
	move.w	($C00004).l,d0	; $000882
	btst	#$6,($FFFFFFF8).w	; $000888
	beq.s	loc_000898	; $00088E
	move.w	#$700,d0	; $000890
loc_000894:
	dbf	d0,loc_000894	; $000894
loc_000898:
	move.w	#$1,(H_INT_FLAG).w	; $000898
	move.w	#$100,($A11100).l	; $00089E
loc_0008A6:
	btst	#$0,($A11100).l	; $0008A6
	bne.s	loc_0008A6	; $0008AE
	tst.b	(WATER_FULL_SCREEN_FLAG).w	; $0008B0
	bne.s	VInt_0_FullyUnderwater	; $0008B4
	lea	($C00004).l,a5	; $0008B6
	move.l	#$94009340,(a5)	; $0008BC
	move.l	#$96FE9500,(a5)	; $0008C2
	move.w	#$977F,(a5)	; $0008C8
	move.w	#$C000,(a5)	; $0008CC
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $0008D0
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $0008D6
	bra.s	VInt_0_Water_Cont	; $0008DA
VInt_0_FullyUnderwater:
	lea	($C00004).l,a5	; $0008DC
	move.l	#$94009340,(a5)	; $0008E2
	move.l	#$96F89540,(a5)	; $0008E8
	move.w	#$977F,(a5)	; $0008EE
	move.w	#$C000,(a5)	; $0008F2
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $0008F6
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $0008FC
VInt_0_Water_Cont:
	move.w	(H_INT_COUNTER_COMMAND).w,(a5)	; $000900
	bsr.w	sndDriverInput	; $000904
	move.w	#$0,($A11100).l	; $000908
	bra.w	VInt_Done	; $000910
VInt_0_NoWater:
	move.w	($C00004).l,d0	; $000914
	btst	#$6,($FFFFFFF8).w	; $00091A
	beq.s	loc_00092A	; $000920
	move.w	#$700,d0	; $000922
loc_000926:
	dbf	d0,loc_000926	; $000926
loc_00092A:
	move.w	#$1,(H_INT_FLAG).w	; $00092A
	move.w	(H_INT_COUNTER_COMMAND).w,($C00004).l	; $000930
	move.w	#$100,($A11100).l	; $000938
loc_000940:
	btst	#$0,($A11100).l	; $000940
	bne.s	loc_000940	; $000948
	tst.w	($FFFFFFD8).w	; $00094A
	beq.s	VInt_0_Done	; $00094E
	move.l	#$40000010,($C00004).l	; $000950
	move.l	(V_SCROLL_VALUE_FG).w,($C00000).l	; $00095A
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $000962
	beq.s	loc_00098E	; $000966
	lea	($C00004).l,a5	; $000968
	move.l	#$94019340,(a5)	; $00096E
	move.l	#$96FC9500,(a5)	; $000974
	move.w	#$977F,(a5)	; $00097A
	move.w	#$7800,(a5)	; $00097E
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000982
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000988
	bra.s	VInt_0_Done	; $00098C
loc_00098E:
	lea	($C00004).l,a5	; $00098E
	move.l	#$94019340,(a5)	; $000994
	move.l	#$96BC9540,(a5)	; $00099A
	move.w	#$977F,(a5)	; $0009A0
	move.w	#$7800,(a5)	; $0009A4
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $0009A8
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $0009AE
VInt_0_Done:
	bsr.w	sndDriverInput	; $0009B2
	move.w	#$0,($A11100).l	; $0009B6
	bra.w	VInt_Done	; $0009BE
VInt_2:
	bsr.w	Do_ControllerPal	; $0009C2
	lea	($C00004).l,a5	; $0009C6
	move.l	#$940193C0,(a5)	; $0009CC
	move.l	#$96F09500,(a5)	; $0009D2
	move.w	#$977F,(a5)	; $0009D8
	move.w	#$7000,(a5)	; $0009DC
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $0009E0
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $0009E6
	tst.w	(DEMO_TIMER).w	; $0009EA
	beq.w	locret_0009F6	; $0009EE
	subq.w	#1,(DEMO_TIMER).w	; $0009F2
locret_0009F6:
	rts	; $0009F6
VInt_14:
	move.b	($FFFFFE0F).w,d0	; $0009F8
	andi.w	#$F,d0	; $0009FC
	bne.s	loc_000A20	; $000A00
	move.w	#$100,($A11100).l	; $000A02
loc_000A0A:
	btst	#$0,($A11100).l	; $000A0A
	bne.s	loc_000A0A	; $000A12
	bsr.w	Poll_Controllers	; $000A14
	move.w	#$0,($A11100).l	; $000A18
loc_000A20:
	tst.w	(DEMO_TIMER).w	; $000A20
	beq.w	locret_000A2C	; $000A24
	subq.w	#1,(DEMO_TIMER).w	; $000A28
locret_000A2C:
	rts	; $000A2C
VInt_4:
	bsr.w	TitleAnim_FlipBuffer	; $000A2E
	bsr.w	Do_ControllerPal	; $000A32
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_TITLE).w	; $000A36
	bsr.w	Process_Nem_Queue	; $000A3C
	tst.w	(DEMO_TIMER).w	; $000A40
	beq.w	locret_000A4C	; $000A44
	subq.w	#1,(DEMO_TIMER).w	; $000A48
locret_000A4C:
	rts	; $000A4C
VInt_6:
	bsr.w	Do_ControllerPal	; $000A4E
	rts	; $000A52
VInt_10:
	cmpi.b	#$4,(GAME_MODE).w	; $000A54
	beq.w	VInt_1C	; $000A5A
VInt_8:
	move.w	#$100,($A11100).l	; $000A5E
loc_000A66:
	btst	#$0,($A11100).l	; $000A66
	bne.s	loc_000A66	; $000A6E
	bsr.w	Poll_Controllers	; $000A70
	tst.b	(WATER_FULL_SCREEN_FLAG).w	; $000A74
	bne.s	loc_000AA0	; $000A78
	lea	($C00004).l,a5	; $000A7A
	move.l	#$94009340,(a5)	; $000A80
	move.l	#$96FE9500,(a5)	; $000A86
	move.w	#$977F,(a5)	; $000A8C
	move.w	#$C000,(a5)	; $000A90
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000A94
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000A9A
	bra.s	loc_000AC4	; $000A9E
loc_000AA0:
	lea	($C00004).l,a5	; $000AA0
	move.l	#$94009340,(a5)	; $000AA6
	move.l	#$96F89540,(a5)	; $000AAC
	move.w	#$977F,(a5)	; $000AB2
	move.w	#$C000,(a5)	; $000AB6
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000ABA
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000AC0
loc_000AC4:
	move.w	(H_INT_COUNTER_COMMAND).w,(a5)	; $000AC4
	lea	($C00004).l,a5	; $000AC8
	move.l	#$940193C0,(a5)	; $000ACE
	move.l	#$96F09500,(a5)	; $000AD4
	move.w	#$977F,(a5)	; $000ADA
	move.w	#$7000,(a5)	; $000ADE
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000AE2
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000AE8
	tst.w	($FFFFFFD8).w	; $000AEC
	beq.s	loc_000B2E	; $000AF0
	tst.w	(SWITCH_SPRITE_TABLE).w	; $000AF2
	beq.s	loc_000B02	; $000AF6
	clr.w	(SWITCH_SPRITE_TABLE).w	; $000AF8
	eori.w	#$FFFF,(USE_NORMAL_SPRITE_TABLE).w	; $000AFC
loc_000B02:
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $000B02
	bne.s	loc_000B2E	; $000B06
	lea	($C00004).l,a5	; $000B08
	move.l	#$94019340,(a5)	; $000B0E
	move.l	#$96BC9540,(a5)	; $000B14
	move.w	#$977F,(a5)	; $000B1A
	move.w	#$7800,(a5)	; $000B1E
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000B22
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000B28
	bra.s	loc_000B52	; $000B2C
loc_000B2E:
	lea	($C00004).l,a5	; $000B2E
	move.l	#$94019340,(a5)	; $000B34
	move.l	#$96FC9500,(a5)	; $000B3A
	move.w	#$977F,(a5)	; $000B40
	move.w	#$7800,(a5)	; $000B44
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000B48
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000B4E
loc_000B52:
	bsr.w	Process_DMA_Queue	; $000B52
	move.l	(V_SCROLL_VALUE_FG_P2).w,(V_SCROLL_VALUE_P2_COPY).w	; $000B56
	bsr.w	sndDriverInput	; $000B5C
	move.w	#$0,($A11100).l	; $000B60
	move.w	#$2300,sr	; $000B68
	tst.b	(WATER_FLAG).w	; $000B6C
	beq.s	loc_000B86	; $000B70
	cmpi.b	#$5C,($FFFFF625).w	; $000B72
	bcc.s	loc_000B86	; $000B78
	move.b	#$1,(DO_UPDATES_IN_H_INT).w	; $000B7A
	jmp	(Set_Kos_Bookmark).l	; $000B80
loc_000B86:
	bsr.s	Do_Updates	; $000B86
	jmp	(Set_Kos_Bookmark).l	; $000B88
Do_Updates:
	jsr	(UpdateHUD).l	; $000B8E
	move.w	#$0,(LAG_FRAME_COUNT).w	; $000B94
	bsr.w	Process_Nem_Queue_2	; $000B9A
	tst.w	(DEMO_TIMER).w	; $000B9E
	beq.w	locret_000BAA	; $000BA2
	subq.w	#1,(DEMO_TIMER).w	; $000BA6
locret_000BAA:
	rts	; $000BAA
VInt_A_C:
	move.w	#$100,($A11100).l	; $000BAC
loc_000BB4:
	btst	#$0,($A11100).l	; $000BB4
	bne.s	loc_000BB4	; $000BBC
	bsr.w	Poll_Controllers	; $000BBE
	tst.b	(WATER_FULL_SCREEN_FLAG).w	; $000BC2
	bne.s	loc_000BEE	; $000BC6
	lea	($C00004).l,a5	; $000BC8
	move.l	#$94009340,(a5)	; $000BCE
	move.l	#$96FE9500,(a5)	; $000BD4
	move.w	#$977F,(a5)	; $000BDA
	move.w	#$C000,(a5)	; $000BDE
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000BE2
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000BE8
	bra.s	loc_000C12	; $000BEC
loc_000BEE:
	lea	($C00004).l,a5	; $000BEE
	move.l	#$94009340,(a5)	; $000BF4
	move.l	#$96F89540,(a5)	; $000BFA
	move.w	#$977F,(a5)	; $000C00
	move.w	#$C000,(a5)	; $000C04
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000C08
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000C0E
loc_000C12:
	move.w	(H_INT_COUNTER_COMMAND).w,(a5)	; $000C12
	lea	($C00004).l,a5	; $000C16
	move.l	#$940193C0,(a5)	; $000C1C
	move.l	#$96F09500,(a5)	; $000C22
	move.w	#$977F,(a5)	; $000C28
	move.w	#$7000,(a5)	; $000C2C
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000C30
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000C36
	tst.w	($FFFFFFD8).w	; $000C3A
	beq.s	loc_000C7C	; $000C3E
	tst.w	(SWITCH_SPRITE_TABLE).w	; $000C40
	beq.s	loc_000C50	; $000C44
	clr.w	(SWITCH_SPRITE_TABLE).w	; $000C46
	eori.w	#$FFFF,(USE_NORMAL_SPRITE_TABLE).w	; $000C4A
loc_000C50:
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $000C50
	bne.s	loc_000C7C	; $000C54
	lea	($C00004).l,a5	; $000C56
	move.l	#$94019340,(a5)	; $000C5C
	move.l	#$96BC9540,(a5)	; $000C62
	move.w	#$977F,(a5)	; $000C68
	move.w	#$7800,(a5)	; $000C6C
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000C70
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000C76
	bra.s	loc_000CA0	; $000C7A
loc_000C7C:
	lea	($C00004).l,a5	; $000C7C
	move.l	#$94019340,(a5)	; $000C82
	move.l	#$96FC9500,(a5)	; $000C88
	move.w	#$977F,(a5)	; $000C8E
	move.w	#$7800,(a5)	; $000C92
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000C96
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000C9C
loc_000CA0:
	bsr.w	Process_DMA_Queue	; $000CA0
	move.l	(V_SCROLL_VALUE_FG_P2).w,(V_SCROLL_VALUE_P2_COPY).w	; $000CA4
	jsr	(sndDriverInput).l	; $000CAA
	move.w	#$0,($A11100).l	; $000CB0
	bsr.w	Process_Nem_Queue	; $000CB8
	jmp	(Set_Kos_Bookmark).l	; $000CBC
VInt_E:
	bsr.w	Do_ControllerPal	; $000CC2
	move.b	#$E,(V_INT_ROUTINE).w	; $000CC6
	rts	; $000CCC
VInt_12:
	bsr.w	Do_ControllerPal	; $000CCE
	move.w	(H_INT_COUNTER_COMMAND).w,(a5)	; $000CD2
	bra.w	Process_Nem_Queue	; $000CD6
VInt_18:
	move.w	#$100,($A11100).l	; $000CDA
loc_000CE2:
	btst	#$0,($A11100).l	; $000CE2
	bne.s	loc_000CE2	; $000CEA
	bsr.w	Poll_Controllers	; $000CEC
	lea	($C00004).l,a5	; $000CF0
	move.l	#$94009340,(a5)	; $000CF6
	move.l	#$96FE9500,(a5)	; $000CFC
	move.w	#$977F,(a5)	; $000D02
	move.w	#$C000,(a5)	; $000D06
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000D0A
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000D10
	lea	($C00004).l,a5	; $000D14
	move.l	#$94019340,(a5)	; $000D1A
	move.l	#$96FC9500,(a5)	; $000D20
	move.w	#$977F,(a5)	; $000D26
	move.w	#$7800,(a5)	; $000D2A
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000D2E
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000D34
	lea	($C00004).l,a5	; $000D38
	move.l	#$940193C0,(a5)	; $000D3E
	move.l	#$96F09500,(a5)	; $000D44
	move.w	#$977F,(a5)	; $000D4A
	move.w	#$7000,(a5)	; $000D4E
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000D52
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000D58
	bclr	#$0,($FFFFFA88).w	; $000D5C
	beq.s	loc_000D88	; $000D62
	lea	($C00004).l,a5	; $000D64
	move.l	#$94109300,(a5)	; $000D6A
	move.l	#$96909500,(a5)	; $000D70
	move.w	#$977F,(a5)	; $000D76
	move.w	#$4000,(a5)	; $000D7A
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000D7E
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000D84
loc_000D88:
	bsr.w	Process_DMA_Queue	; $000D88
	bsr.w	sndDriverInput	; $000D8C
	move.w	#$0,($A11100).l	; $000D90
	rts	; $000D98
VInt_16:
	move.w	#$100,($A11100).l	; $000D9A
loc_000DA2:
	btst	#$0,($A11100).l	; $000DA2
	bne.s	loc_000DA2	; $000DAA
	bsr.w	Poll_Controllers	; $000DAC
	lea	($C00004).l,a5	; $000DB0
	move.l	#$94009340,(a5)	; $000DB6
	move.l	#$96FE9500,(a5)	; $000DBC
	move.w	#$977F,(a5)	; $000DC2
	move.w	#$C000,(a5)	; $000DC6
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000DCA
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000DD0
	lea	($C00004).l,a5	; $000DD4
	move.l	#$94019340,(a5)	; $000DDA
	move.l	#$96FC9500,(a5)	; $000DE0
	move.w	#$977F,(a5)	; $000DE6
	move.w	#$7800,(a5)	; $000DEA
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000DEE
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000DF4
	lea	($C00004).l,a5	; $000DF8
	move.l	#$940193C0,(a5)	; $000DFE
	move.l	#$96F09500,(a5)	; $000E04
	move.w	#$977F,(a5)	; $000E0A
	move.w	#$7000,(a5)	; $000E0E
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000E12
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000E18
	bsr.w	Process_DMA_Queue	; $000E1C
	bsr.w	sndDriverInput	; $000E20
	move.w	#$0,($A11100).l	; $000E24
	bsr.w	Process_Nem_Queue	; $000E2C
	tst.w	(DEMO_TIMER).w	; $000E30
	beq.w	locret_000E3C	; $000E34
	subq.w	#1,(DEMO_TIMER).w	; $000E38
locret_000E3C:
	rts	; $000E3C
VInt_1A:
	bsr.w	Do_ControllerPal	; $000E3E
	bsr.w	Process_Nem_Queue	; $000E42
	jmp	(Set_Kos_Bookmark).l	; $000E46
VInt_1C:
	bsr.w	Rotate_SSPal	; $000E4C
	bsr.w	Do_ControllerPal	; $000E50
	bsr.w	Update_SSMap	; $000E54
	tst.w	(DEMO_TIMER).w	; $000E58
	beq.w	loc_000E64	; $000E5C
	subq.w	#1,(DEMO_TIMER).w	; $000E60
loc_000E64:
	jmp	(Set_Kos_Bookmark).l	; $000E64
VInt_1E:
	bsr.s	Do_ControllerPal	; $000E6A
	movea.l	($FFFFEF44).w,a0	; $000E6C
	jsr	(a0)	; $000E70
	bsr.w	Process_Nem_Queue_2	; $000E72
	jmp	(Set_Kos_Bookmark).l	; $000E76
Do_ControllerPal:
	move.w	#$100,($A11100).l	; $000E7C
loc_000E84:
	btst	#$0,($A11100).l	; $000E84
	bne.s	loc_000E84	; $000E8C
	bsr.w	Poll_Controllers	; $000E8E
	tst.b	(WATER_FULL_SCREEN_FLAG).w	; $000E92
	bne.s	loc_000EBE	; $000E96
	lea	($C00004).l,a5	; $000E98
	move.l	#$94009340,(a5)	; $000E9E
	move.l	#$96FE9500,(a5)	; $000EA4
	move.w	#$977F,(a5)	; $000EAA
	move.w	#$C000,(a5)	; $000EAE
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000EB2
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000EB8
	bra.s	loc_000EE2	; $000EBC
loc_000EBE:
	lea	($C00004).l,a5	; $000EBE
	move.l	#$94009340,(a5)	; $000EC4
	move.l	#$96F89540,(a5)	; $000ECA
	move.w	#$977F,(a5)	; $000ED0
	move.w	#$C000,(a5)	; $000ED4
	move.w	#$80,(DMA_TRIGGER_WORD).w	; $000ED8
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000EDE
loc_000EE2:
	lea	($C00004).l,a5	; $000EE2
	move.l	#$94019340,(a5)	; $000EE8
	move.l	#$96FC9500,(a5)	; $000EEE
	move.w	#$977F,(a5)	; $000EF4
	move.w	#$7800,(a5)	; $000EF8
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000EFC
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000F02
	lea	($C00004).l,a5	; $000F06
	move.l	#$940193C0,(a5)	; $000F0C
	move.l	#$96F09500,(a5)	; $000F12
	move.w	#$977F,(a5)	; $000F18
	move.w	#$7000,(a5)	; $000F1C
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000F20
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000F26
	bsr.w	Process_DMA_Queue	; $000F2A
	bsr.w	sndDriverInput	; $000F2E
	move.w	#$0,($A11100).l	; $000F32
	rts	; $000F3A
JmpTo_HInt:
	jmp	($FFFFF608).w	; $000F3C
HInt:
	tst.w	(H_INT_FLAG).w	; $000F40
	beq.w	HInt_Done	; $000F44
	move.w	#$0,(H_INT_FLAG).w	; $000F48
	move.l	a5,-(a7)	; $000F4E
	move.l	d0,-(a7)	; $000F50
loc_000F52:
	move.w	($C00004).l,d0	; $000F52
	andi.w	#$4,d0	; $000F58
	beq.s	loc_000F52	; $000F5C
	move.w	(VDP_REG_1_COMMAND).w,d0	; $000F5E
	andi.b	#$BF,d0	; $000F62
	move.w	d0,($C00004).l	; $000F66
	move.l	#$40000010,($C00004).l	; $000F6C
	move.l	(V_SCROLL_VALUE_P2_COPY).w,($C00000).l	; $000F76
	move.w	#$100,($A11100).l	; $000F7E
loc_000F86:
	btst	#$0,($A11100).l	; $000F86
	bne.s	loc_000F86	; $000F8E
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $000F90
	beq.s	loc_000FBC	; $000F94
	lea	($C00004).l,a5	; $000F96
	move.l	#$94019340,(a5)	; $000F9C
	move.l	#$96BD9580,(a5)	; $000FA2
loc_000FA8:
	move.w	#$977F,(a5)	; $000FA8
	move.w	#$7800,(a5)	; $000FAC
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000FB0
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000FB6
	bra.s	loc_000FE0	; $000FBA
loc_000FBC:
	lea	($C00004).l,a5	; $000FBC
	move.l	#$94019340,(a5)	; $000FC2
	move.l	#$96BE95C0,(a5)	; $000FC8
	move.w	#$977F,(a5)	; $000FCE
	move.w	#$7800,(a5)	; $000FD2
	move.w	#$83,(DMA_TRIGGER_WORD).w	; $000FD6
	move.w	(DMA_TRIGGER_WORD).w,(a5)	; $000FDC
loc_000FE0:
	move.w	#$0,($A11100).l	; $000FE0
loc_000FE8:
	move.w	($C00004).l,d0	; $000FE8
	andi.w	#$4,d0	; $000FEE
	beq.s	loc_000FE8	; $000FF2
	move.w	(VDP_REG_1_COMMAND).w,d0	; $000FF4
	ori.b	#$40,d0	; $000FF8
	move.w	d0,($C00004).l	; $000FFC
	move.l	(a7)+,d0	; $001002
	movea.l	(a7)+,a5	; $001004
HInt_Done:
	rte	; $001006
HInt3:
	tst.w	(H_INT_FLAG).w	; $001008
	beq.s	HInt3_Done	; $00100C
	move.w	#$0,(H_INT_FLAG).w	; $00100E
	movem.l	d0/d1/a0/a1/a2,-(a7)	; $001014
	lea	($C00000).l,a1	; $001018
	move.w	#$8AFF,$4(a1)	; $00101E
	move.w	#$100,($A11100).l	; $001024
loc_00102C:
	btst	#$0,($A11100).l	; $00102C
	bne.s	loc_00102C	; $001034
	movea.l	(WATER_PALETTE_DATA_ADDR).w,a2	; $001036
	moveq	#$C,d0	; $00103A
loc_00103C:
	dbf	d0,loc_00103C	; $00103C
	move.w	(a2)+,d1	; $001040
	move.b	($FFFFF625).w,d0	; $001042
	subi.b	#$C8,d0	; $001046
	bcs.s	loc_001050	; $00104A
	sub.b	d0,d1	; $00104C
	bcs.s	loc_001074	; $00104E
loc_001050:
	move.w	(a2)+,d0	; $001050
	lea	(WATER_PALETTE).w,a0	; $001052
	adda.w	d0,a0	; $001056
	addi.w	#$C000,d0	; $001058
	swap	d0	; $00105C
	move.l	d0,$4(a1)	; $00105E
	move.l	(a0)+,(a1)	; $001062
	move.w	(a0)+,(a1)	; $001064
	nop	; $001066
	nop	; $001068
	moveq	#$24,d0	; $00106A
loc_00106C:
	dbf	d0,loc_00106C	; $00106C
	dbf	d1,loc_001050	; $001070
loc_001074:
	move.w	#$0,($A11100).l	; $001074
	movem.l	(a7)+,d0/d1/a0/a1/a2	; $00107C
	tst.b	(DO_UPDATES_IN_H_INT).w	; $001080
	bne.s	HInt3_Do_Updates	; $001084
HInt3_Done:
	rte	; $001086
HInt3_Do_Updates:
	clr.b	(DO_UPDATES_IN_H_INT).w	; $001088
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $00108C
	jsr	(Do_Updates).l	; $001090
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $001096
	rte	; $00109A
HInt5:
	tst.w	(H_INT_FLAG).w	; $00109C
	beq.s	HInt5_Done	; $0010A0
	move.w	#$0,(H_INT_FLAG).w	; $0010A2
	movem.l	d0/d1/a0/a1/a2,-(a7)	; $0010A8
	lea	($C00000).l,a1	; $0010AC
	move.w	#$8AFF,$4(a1)	; $0010B2
	move.w	#$100,($A11100).l	; $0010B8
loc_0010C0:
	btst	#$0,($A11100).l	; $0010C0
	bne.s	loc_0010C0	; $0010C8
	movea.l	(WATER_PALETTE_DATA_ADDR).w,a2	; $0010CA
	moveq	#$C,d0	; $0010CE
loc_0010D0:
	dbf	d0,loc_0010D0	; $0010D0
	move.w	(a2)+,d1	; $0010D4
	move.b	($FFFFF625).w,d0	; $0010D6
	subi.b	#$C8,d0	; $0010DA
	bcs.s	loc_0010E4	; $0010DE
	sub.b	d0,d1	; $0010E0
	bcs.s	loc_001108	; $0010E2
loc_0010E4:
	move.w	(a2)+,d0	; $0010E4
	lea	(NORMAL_PALETTE).w,a0	; $0010E6
	adda.w	d0,a0	; $0010EA
	addi.w	#$C000,d0	; $0010EC
	swap	d0	; $0010F0
	move.l	d0,$4(a1)	; $0010F2
	move.l	(a0)+,(a1)	; $0010F6
	move.w	(a0)+,(a1)	; $0010F8
	nop	; $0010FA
	nop	; $0010FC
	moveq	#$24,d0	; $0010FE
loc_001100:
	dbf	d0,loc_001100	; $001100
	dbf	d1,loc_0010E4	; $001104
loc_001108:
	move.w	#$0,($A11100).l	; $001108
	movem.l	(a7)+,d0/d1/a0/a1/a2	; $001110
	tst.b	(DO_UPDATES_IN_H_INT).w	; $001114
	bne.s	HInt5_Do_Updates	; $001118
HInt5_Done:
	rte	; $00111A
HInt5_Do_Updates:
	clr.b	(DO_UPDATES_IN_H_INT).w	; $00111C
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $001120
	jsr	(Do_Updates).l	; $001124
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $00112A
	rte	; $00112E
HInt4:
	tst.w	(H_INT_FLAG).w	; $001130
	beq.s	Hint4_Done	; $001134
	move.w	#$0,(H_INT_FLAG).w	; $001136
	movem.l	d0/d1/a0/a1/a2,-(a7)	; $00113C
	lea	($C00000).l,a1	; $001140
	move.w	#$8AFF,$4(a1)	; $001146
	move.w	#$100,($A11100).l	; $00114C
loc_001154:
	btst	#$0,($A11100).l	; $001154
	bne.s	loc_001154	; $00115C
	movea.l	(WATER_PALETTE_DATA_ADDR).w,a2	; $00115E
	moveq	#$1B,d0	; $001162
loc_001164:
	dbf	d0,loc_001164	; $001164
	move.w	(a2)+,d1	; $001168
	move.b	($FFFFF625).w,d0	; $00116A
	subi.b	#$C8,d0	; $00116E
	bcs.s	loc_001178	; $001172
	sub.b	d0,d1	; $001174
	bcs.s	loc_00119A	; $001176
loc_001178:
	move.w	(a2)+,d0	; $001178
	lea	(WATER_PALETTE).w,a0	; $00117A
	adda.w	d0,a0	; $00117E
	addi.w	#$C000,d0	; $001180
	swap	d0	; $001184
	move.l	d0,$4(a1)	; $001186
	move.l	(a0)+,(a1)	; $00118A
	move.w	(a0)+,(a1)	; $00118C
	nop	; $00118E
	moveq	#$33,d0	; $001190
loc_001192:
	dbf	d0,loc_001192	; $001192
	dbf	d1,loc_001178	; $001196
loc_00119A:
	move.w	#$0,($A11100).l	; $00119A
	movem.l	(a7)+,d0/d1/a0/a1/a2	; $0011A2
	tst.b	(DO_UPDATES_IN_H_INT).w	; $0011A6
	bne.s	HInt4_Do_Updates	; $0011AA
Hint4_Done:
	rte	; $0011AC
HInt4_Do_Updates:
	clr.b	(DO_UPDATES_IN_H_INT).w	; $0011AE
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $0011B2
	jsr	(Do_Updates).l	; $0011B6
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $0011BC
	rte	; $0011C0
HInt_6:
	tst.w	(H_INT_FLAG).w	; $0011C2
	beq.s	HInt6_Done	; $0011C6
	move.w	#$0,(H_INT_FLAG).w	; $0011C8
	movem.l	d0/d1/a0/a1/a2,-(a7)	; $0011CE
	lea	($C00000).l,a1	; $0011D2
	move.w	#$8AFF,$4(a1)	; $0011D8
	move.w	#$100,($A11100).l	; $0011DE
loc_0011E6:
	btst	#$0,($A11100).l	; $0011E6
	bne.s	loc_0011E6	; $0011EE
	movea.l	(WATER_PALETTE_DATA_ADDR).w,a2	; $0011F0
	moveq	#$1B,d0	; $0011F4
loc_0011F6:
	dbf	d0,loc_0011F6	; $0011F6
	move.w	(a2)+,d1	; $0011FA
	move.b	($FFFFF625).w,d0	; $0011FC
	subi.b	#$C8,d0	; $001200
	bcs.s	loc_00120A	; $001204
	sub.b	d0,d1	; $001206
	bcs.s	loc_00122C	; $001208
loc_00120A:
	move.w	(a2)+,d0	; $00120A
	lea	(NORMAL_PALETTE).w,a0	; $00120C
	adda.w	d0,a0	; $001210
	addi.w	#$C000,d0	; $001212
	swap	d0	; $001216
	move.l	d0,$4(a1)	; $001218
	move.l	(a0)+,(a1)	; $00121C
	move.w	(a0)+,(a1)	; $00121E
	nop	; $001220
	moveq	#$33,d0	; $001222
loc_001224:
	dbf	d0,loc_001224	; $001224
	dbf	d1,loc_00120A	; $001228
loc_00122C:
	move.w	#$0,($A11100).l	; $00122C
	movem.l	(a7)+,d0/d1/a0/a1/a2	; $001234
	tst.b	(DO_UPDATES_IN_H_INT).w	; $001238
	bne.s	HInt6_Do_Updates	; $00123C
HInt6_Done:
	rte	; $00123E
HInt6_Do_Updates:
	clr.b	(DO_UPDATES_IN_H_INT).w	; $001240
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $001244
	jsr	(Do_Updates).l	; $001248
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $00124E
	rte	; $001252
HInt2:
	move.w	#$2700,sr	; $001254
	tst.w	(H_INT_FLAG).w	; $001258
	beq.s	HInt2_Done	; $00125C
	move.w	#$0,(H_INT_FLAG).w	; $00125E
	movem.l	a0/a1,-(a7)	; $001264
	lea	($C00000).l,a1	; $001268
	move.w	#$8ADF,$4(a1)	; $00126E
	lea	(WATER_PALETTE).w,a0	; $001274
	move.l	#$C0000000,$4(a1)	; $001278
	move.l	(a0)+,(a1)	; $001280
	move.l	(a0)+,(a1)	; $001282
	move.l	(a0)+,(a1)	; $001284
	move.l	(a0)+,(a1)	; $001286
	move.l	(a0)+,(a1)	; $001288
	move.l	(a0)+,(a1)	; $00128A
	move.l	(a0)+,(a1)	; $00128C
	move.l	(a0)+,(a1)	; $00128E
	move.l	(a0)+,(a1)	; $001290
	move.l	(a0)+,(a1)	; $001292
	move.l	(a0)+,(a1)	; $001294
	move.l	(a0)+,(a1)	; $001296
	move.l	(a0)+,(a1)	; $001298
	move.l	(a0)+,(a1)	; $00129A
	move.l	(a0)+,(a1)	; $00129C
	move.l	(a0)+,(a1)	; $00129E
	move.l	(a0)+,(a1)	; $0012A0
	move.l	(a0)+,(a1)	; $0012A2
	move.l	(a0)+,(a1)	; $0012A4
	move.l	(a0)+,(a1)	; $0012A6
	move.l	(a0)+,(a1)	; $0012A8
	move.l	(a0)+,(a1)	; $0012AA
	move.l	(a0)+,(a1)	; $0012AC
	move.l	(a0)+,(a1)	; $0012AE
	move.l	(a0)+,(a1)	; $0012B0
	move.l	(a0)+,(a1)	; $0012B2
	move.l	(a0)+,(a1)	; $0012B4
	move.l	(a0)+,(a1)	; $0012B6
	move.l	(a0)+,(a1)	; $0012B8
	move.l	(a0)+,(a1)	; $0012BA
	move.l	(a0)+,(a1)	; $0012BC
	move.l	(a0)+,(a1)	; $0012BE
	movem.l	(a7)+,a0/a1	; $0012C0
	tst.b	(DO_UPDATES_IN_H_INT).w	; $0012C4
	bne.s	HInt2_Do_Updates	; $0012C8
HInt2_Done:
	rte	; $0012CA
HInt2_Do_Updates:
	clr.b	(DO_UPDATES_IN_H_INT).w	; $0012CC
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $0012D0
	bsr.w	Do_Updates	; $0012D4
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $0012D8
	rte	; $0012DC
sndDriverInput:
	rts	; $0012DE
Init_Controllers:
	move.w	#$100,($A11100).l	; $0012E0
loc_0012E8:
	btst	#$0,($A11100).l	; $0012E8
	bne.s	loc_0012E8	; $0012F0
	moveq	#$40,d0	; $0012F2
	move.b	d0,($A10009).l	; $0012F4
	move.b	d0,($A1000B).l	; $0012FA
	move.b	d0,($A1000D).l	; $001300
	move.w	#$0,($A11100).l	; $001306
	rts	; $00130E
Poll_Controllers:
	lea	(CTRL_1_HELD).w,a0	; $001310
	lea	($A10003).l,a1	; $001314
	bsr.s	Poll_Controller	; $00131A
	addq.w	#2,a1	; $00131C
Poll_Controller:
	move.b	#$0,(a1)	; $00131E
	nop	; $001322
	nop	; $001324
	move.b	(a1),d0	; $001326
	lsl.b	#2,d0	; $001328
	andi.b	#$C0,d0	; $00132A
	move.b	#$40,(a1)	; $00132E
	nop	; $001332
	nop	; $001334
	move.b	(a1),d1	; $001336
	andi.b	#$3F,d1	; $001338
	or.b	d1,d0	; $00133C
	not.b	d0	; $00133E
	move.b	(a0),d1	; $001340
	eor.b	d0,d1	; $001342
	move.b	d0,(a0)+	; $001344
	and.b	d0,d1	; $001346
	move.b	d1,(a0)+	; $001348
	rts	; $00134A
Init_VDP:
	lea	($C00004).l,a0	; $00134C
	lea	($C00000).l,a1	; $001352
	lea	(VDP_register_values).l,a2	; $001358
	moveq	#$12,d7	; $00135E
loc_001360:
	move.w	(a2)+,(a0)	; $001360
	dbf	d7,loc_001360	; $001362
	move.w	(Data_0013D8).l,d0	; $001366
	move.w	d0,(VDP_REG_1_COMMAND).w	; $00136C
	move.w	#$8ADF,(H_INT_COUNTER_COMMAND).w	; $001370
	moveq	#$0,d0	; $001376
	move.l	#$40000010,($C00004).l	; $001378
	move.w	d0,(a1)	; $001382
	move.w	d0,(a1)	; $001384
	move.l	#$C0000000,($C00004).l	; $001386
	move.w	#$3F,d7	; $001390
loc_001394:
	move.w	d0,(a1)	; $001394
	dbf	d7,loc_001394	; $001396
	clr.l	(V_SCROLL_VALUE_FG).w	; $00139A
	clr.l	($FFFFF61A).w	; $00139E
	move.l	d1,-(a7)	; $0013A2
	lea	($C00004).l,a5	; $0013A4
	move.w	#$8F01,(a5)	; $0013AA
	move.l	#$94FF93FF,(a5)	; $0013AE
	move.w	#$9780,(a5)	; $0013B4
	move.l	#$40000080,(a5)	; $0013B8
	move.w	#$0,($C00000).l	; $0013BE
loc_0013C6:
	move.w	(a5),d1	; $0013C6
	btst	#$1,d1	; $0013C8
	bne.s	loc_0013C6	; $0013CC
	move.w	#$8F02,(a5)	; $0013CE
	move.l	(a7)+,d1	; $0013D2
	rts	; $0013D4
VDP_register_values:
	dc.b $80,$04	; $0013D6 data
Data_0013D8:
	dc.b $81,$34,$82,$30,$83,$20,$84,$07,$85,$7C,$86,$00,$87,$00,$88,$00	; $0013D8 data
	dc.b $89,$00,$8A,$00,$8B,$00,$8C,$81,$8D,$3C,$8E,$00,$8F,$02,$90,$01	; $0013E8 data
	dc.b $91,$00,$92,$00	; $0013F8 data
Clear_DisplayData:
	move.w	#$100,($A11100).l	; $0013FC
loc_001404:
	btst	#$0,($A11100).l	; $001404
	bne.s	loc_001404	; $00140C
	lea	($C00004).l,a5	; $00140E
	move.w	#$8F01,(a5)	; $001414
	move.l	#$9400933F,(a5)	; $001418
	move.w	#$9780,(a5)	; $00141E
	move.l	#$40000080,(a5)	; $001422
	move.w	#$0,($C00000).l	; $001428
loc_001430:
	move.w	(a5),d1	; $001430
	btst	#$1,d1	; $001432
	bne.s	loc_001430	; $001436
	move.w	#$8F02,(a5)	; $001438
	tst.w	($FFFFFFD8).w	; $00143C
	beq.s	Clear_DisplayData_No2P	; $001440
	lea	($C00004).l,a5	; $001442
	move.w	#$8F01,(a5)	; $001448
	move.l	#$943F93FF,(a5)	; $00144C
	move.w	#$9780,(a5)	; $001452
	move.l	#$40000082,(a5)	; $001456
	move.w	#$0,($C00000).l	; $00145C
loc_001464:
	move.w	(a5),d1	; $001464
	btst	#$1,d1	; $001466
	bne.s	loc_001464	; $00146A
	move.w	#$8F02,(a5)	; $00146C
	bra.s	Clear_DisplayData_Cont	; $001470
Clear_DisplayData_No2P:
	lea	($C00004).l,a5	; $001472
	move.w	#$8F01,(a5)	; $001478
	move.l	#$940F93FF,(a5)	; $00147C
	move.w	#$9780,(a5)	; $001482
	move.l	#$40000083,(a5)	; $001486
	move.w	#$0,($C00000).l	; $00148C
loc_001494:
	move.w	(a5),d1	; $001494
	btst	#$1,d1	; $001496
	bne.s	loc_001494	; $00149A
	move.w	#$8F02,(a5)	; $00149C
	lea	($C00004).l,a5	; $0014A0
	move.w	#$8F01,(a5)	; $0014A6
	move.l	#$940F93FF,(a5)	; $0014AA
	move.w	#$9780,(a5)	; $0014B0
	move.l	#$60000083,(a5)	; $0014B4
	move.w	#$0,($C00000).l	; $0014BA
loc_0014C2:
	move.w	(a5),d1	; $0014C2
	btst	#$1,d1	; $0014C4
	bne.s	loc_0014C2	; $0014C8
	move.w	#$8F02,(a5)	; $0014CA
Clear_DisplayData_Cont:
	clr.l	(V_SCROLL_VALUE_FG).w	; $0014CE
	clr.l	($FFFFF61A).w	; $0014D2
	lea	(SPRITE_TABLE_BUFFER).w,a1	; $0014D6
	moveq	#$0,d0	; $0014DA
	move.w	#$A0,d1	; $0014DC
loc_0014E0:
	move.l	d0,(a1)+	; $0014E0
	dbf	d1,loc_0014E0	; $0014E2
	lea	(H_SCROLL_BUFFER).w,a1	; $0014E6
	moveq	#$0,d0	; $0014EA
	move.w	#$100,d1	; $0014EC
loc_0014F0:
	move.l	d0,(a1)+	; $0014F0
	dbf	d1,loc_0014F0	; $0014F2
	move.w	#$0,($A11100).l	; $0014F6
	rts	; $0014FE
SndDrvInit:
	nop	; $001500
	move.w	#$100,($A11100).l	; $001502
	move.w	#$100,($A11200).l	; $00150A
	lea	(Z80_SoundDriver).l,a0	; $001512
	lea	($A00000).l,a1	; $001518
	move.w	#$1BFE,d0	; $00151E
loc_001522:
	move.b	(a0)+,(a1)+	; $001522
	dbf	d0,loc_001522	; $001524
	lea	(Z80_DefaultVariables).l,a0	; $001528
	lea	($A01C00).l,a1	; $00152E
	move.w	#$F,d0	; $001534
loc_001538:
	move.b	(a0)+,(a1)+	; $001538
	dbf	d0,loc_001538	; $00153A
	btst	#$6,($FFFFFFF8).w	; $00153E
	beq.s	loc_00154E	; $001544
	move.b	#$1,($A01C02).l	; $001546
loc_00154E:
	move.w	#$0,($A11200).l	; $00154E
	nop	; $001556
	nop	; $001558
	nop	; $00155A
	nop	; $00155C
	move.w	#$100,($A11200).l	; $00155E
	move.w	#$0,($A11100).l	; $001566
	rts	; $00156E
Z80_DefaultVariables:
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $001570 data
Play_Music:
	move.w	#$100,($A11100).l	; $001580
loc_001588:
	btst	#$0,($A11100).l	; $001588
	bne.s	loc_001588	; $001590
	move.b	d0,($A01C0A).l	; $001592
	move.w	#$0,($A11100).l	; $001598
	rts	; $0015A0
Play_SFX_Local:
	tst.b	$4(a0)	; $0015A2
	bpl.s	locret_0015E8	; $0015A6
Play_SFX:
	move.w	#$100,($A11100).l	; $0015A8
loc_0015B0:
	btst	#$0,($A11100).l	; $0015B0
	bne.s	loc_0015B0	; $0015B8
	cmp.b	($A01C0B).l,d0	; $0015BA
	beq.s	loc_0015E0	; $0015C0
	tst.b	($A01C0B).l	; $0015C2
	bne.s	loc_0015DA	; $0015C8
	move.b	d0,($A01C0B).l	; $0015CA
	move.w	#$0,($A11100).l	; $0015D0
	rts	; $0015D8
loc_0015DA:
	move.b	d0,($A01C0C).l	; $0015DA
loc_0015E0:
	move.w	#$0,($A11100).l	; $0015E0
locret_0015E8:
	rts	; $0015E8
Change_Music_Tempo:
	move.w	#$100,($A11100).l	; $0015EA
loc_0015F2:
	btst	#$0,($A11100).l	; $0015F2
	bne.s	loc_0015F2	; $0015FA
	move.b	d0,($A01C08).l	; $0015FC
	move.w	#$0,($A11100).l	; $001602
loc_00160A:
	rts	; $00160A
Pause_Game:
	nop	; $00160C
	tst.b	(LIFE_COUNT).w	; $00160E
	beq.w	Pause_Unpause	; $001612
	tst.w	(GAME_PAUSED).w	; $001616
	bne.s	loc_00162C	; $00161A
	move.b	(CTRL_1_PRESSED).w,d0	; $00161C
	or.b	(CTRL_2_PRESSED).w,d0	; $001620
	andi.b	#$80,d0	; $001624
	beq.w	Pause_NoPause	; $001628
loc_00162C:
	move.w	#$1,(GAME_PAUSED).w	; $00162C
	move.w	#$100,($A11100).l	; $001632
loc_00163A:
	btst	#$0,($A11100).l	; $00163A
	bne.s	loc_00163A	; $001642
	move.b	#$1,($A01C10).l	; $001644
loc_00164C:
	move.w	#$0,($A11100).l	; $00164C
Pause_Loop:
	move.b	#$10,(V_INT_ROUTINE).w	; $001654
	bsr.w	Wait_VSync	; $00165A
	tst.b	($FFFFFFD1).w	; $00165E
	beq.s	Pause_NoSlowMo	; $001662
	btst	#$6,(CTRL_1_PRESSED).w	; $001664
	beq.s	Pause_ChkFrameAdvance	; $00166A
	move.b	#$0,(GAME_MODE).w	; $00166C
	nop	; $001672
	bra.s	Pause_ResumeMusic	; $001674
Pause_ChkFrameAdvance:
	btst	#$4,(CTRL_1_HELD).w	; $001676
	bne.s	Pause_FrameAdvance	; $00167C
	btst	#$5,(CTRL_1_PRESSED).w	; $00167E
	bne.s	Pause_FrameAdvance	; $001684
Pause_NoSlowMo:
	cmpi.b	#$E,(CURRENT_ZONE).w	; $001686
	bcs.s	Pause_ChkStart	; $00168C
	cmpi.b	#$12,(CURRENT_ZONE).w	; $00168E
	bhi.s	Pause_ChkStart	; $001694
	tst.b	(COMPETITION_TYPE).w	; $001696
	bpl.s	Pause_ChkStart	; $00169A
	btst	#$4,(CTRL_1_PRESSED).w	; $00169C
	beq.s	Pause_ChkStart	; $0016A2
	move.b	#$80,(GAME_MODE).w	; $0016A4
	bra.s	Pause_ResumeMusic	; $0016AA
Pause_ChkStart:
	move.b	(CTRL_1_PRESSED).w,d0	; $0016AC
	or.b	(CTRL_2_PRESSED).w,d0	; $0016B0
	andi.b	#$80,d0	; $0016B4
	beq.s	Pause_Loop	; $0016B8
Pause_ResumeMusic:
	move.w	#$100,($A11100).l	; $0016BA
loc_0016C2:
	btst	#$0,($A11100).l	; $0016C2
	bne.s	loc_0016C2	; $0016CA
	move.b	#$80,($A01C10).l	; $0016CC
	move.w	#$0,($A11100).l	; $0016D4
Pause_Unpause:
	move.w	#$0,(GAME_PAUSED).w	; $0016DC
Pause_NoPause:
	rts	; $0016E2
Pause_FrameAdvance:
	move.w	#$1,(GAME_PAUSED).w	; $0016E4
	move.w	#$100,($A11100).l	; $0016EA
loc_0016F2:
	btst	#$0,($A11100).l	; $0016F2
	bne.s	loc_0016F2	; $0016FA
	move.b	#$80,($A01C10).l	; $0016FC
	move.w	#$0,($A11100).l	; $001704
	rts	; $00170C
Plane_Map_To_VRAM:
	lea	($C00000).l,a6	; $00170E
	move.l	#$800000,d4	; $001714
loc_00171A:
	move.l	d0,$4(a6)	; $00171A
	move.w	d1,d3	; $00171E
loc_001720:
	move.w	(a1)+,(a6)	; $001720
	dbf	d3,loc_001720	; $001722
	add.l	d4,d0	; $001726
	dbf	d2,loc_00171A	; $001728
	rts	; $00172C
Plane_Map_To_VRAM_2:
	lea	($C00000).l,a6	; $00172E
	move.l	#$1000000,d4	; $001734
loc_00173A:
	move.l	d0,$4(a6)	; $00173A
	move.w	d1,d3	; $00173E
loc_001740:
	move.w	(a1)+,(a6)	; $001740
	dbf	d3,loc_001740	; $001742
	add.l	d4,d0	; $001746
	dbf	d2,loc_00173A	; $001748
	rts	; $00174C
Add_To_DMA_Queue:
	movea.l	(DMA_QUEUE_SLOT).w,a1	; $00174E
	cmpa.w	#$FBFC,a1	; $001752
	beq.s	locret_0017AE	; $001756
	move.w	#$9300,d0	; $001758
	move.b	d3,d0	; $00175C
	move.w	d0,(a1)+	; $00175E
	move.w	#$9400,d0	; $001760
	lsr.w	#8,d3	; $001764
	move.b	d3,d0	; $001766
	move.w	d0,(a1)+	; $001768
	move.w	#$9500,d0	; $00176A
	lsr.l	#1,d1	; $00176E
loc_001770:
	move.b	d1,d0	; $001770
	move.w	d0,(a1)+	; $001772
	move.w	#$9600,d0	; $001774
	lsr.l	#8,d1	; $001778
	move.b	d1,d0	; $00177A
	move.w	d0,(a1)+	; $00177C
	move.w	#$9700,d0	; $00177E
	lsr.l	#8,d1	; $001782
	andi.b	#$7F,d1	; $001784
	move.b	d1,d0	; $001788
	move.w	d0,(a1)+	; $00178A
	andi.l	#$FFFF,d2	; $00178C
	lsl.l	#2,d2	; $001792
	lsr.w	#2,d2	; $001794
	swap	d2	; $001796
	ori.l	#$40000080,d2	; $001798
	move.l	d2,(a1)+	; $00179E
	move.l	a1,(DMA_QUEUE_SLOT).w	; $0017A0
	cmpa.w	#$FBFC,a1	; $0017A4
	beq.s	locret_0017AE	; $0017A8
	move.w	#$0,(a1)	; $0017AA
locret_0017AE:
	rts	; $0017AE
Process_DMA_Queue:
	lea	($C00004).l,a5	; $0017B0
	lea	(DMA_QUEUE).w,a1	; $0017B6
loc_0017BA:
	move.w	(a1)+,d0	; $0017BA
	beq.s	loc_0017D2	; $0017BC
	move.w	d0,(a5)	; $0017BE
	move.w	(a1)+,(a5)	; $0017C0
	move.w	(a1)+,(a5)	; $0017C2
	move.w	(a1)+,(a5)	; $0017C4
	move.w	(a1)+,(a5)	; $0017C6
	move.w	(a1)+,(a5)	; $0017C8
	move.w	(a1)+,(a5)	; $0017CA
	cmpa.w	#$FBFC,a1	; $0017CC
	bne.s	loc_0017BA	; $0017D0
loc_0017D2:
	move.w	#$0,(DMA_QUEUE).w	; $0017D2
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $0017D8
	rts	; $0017E0
Nem_Decomp:
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a3/a4/a5,-(a7)	; $0017E2
	lea	(Nem_PCD_WriteRowToVDP).l,a3	; $0017E6
	lea	($C00000).l,a4	; $0017EC
	bra.s	Nem_Decomp_Main	; $0017F2
Nem_Decomp_To_RAM:
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a3/a4/a5,-(a7)	; $0017F4
	lea	(Nem_PCD_WriteRowToRAM).l,a3	; $0017F8
Nem_Decomp_Main:
	lea	(NEM_CODE_TABLE).w,a1	; $0017FE
	move.w	(a0)+,d2	; $001802
	lsl.w	#1,d2	; $001804
	bcc.s	loc_00180C	; $001806
	adda.w	#$A,a3	; $001808
loc_00180C:
	lsl.w	#2,d2	; $00180C
	movea.w	d2,a5	; $00180E
	moveq	#$8,d3	; $001810
	moveq	#$0,d2	; $001812
	moveq	#$0,d4	; $001814
	bsr.w	Nem_Build_Code_Table	; $001816
	move.b	(a0)+,d5	; $00181A
	asl.w	#8,d5	; $00181C
	move.b	(a0)+,d5	; $00181E
	move.w	#$10,d6	; $001820
	bsr.s	Nem_Process_Compressed_Data	; $001824
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a3/a4/a5	; $001826
	rts	; $00182A
Nem_Process_Compressed_Data:
	move.w	d6,d7	; $00182C
	subq.w	#8,d7	; $00182E
	move.w	d5,d1	; $001830
	lsr.w	d7,d1	; $001832
	cmpi.b	#$FC,d1	; $001834
	bcc.s	Nem_PCD_InlineData	; $001838
	andi.w	#$FF,d1	; $00183A
	add.w	d1,d1	; $00183E
	move.b	$0(a1,d1.w),d0	; $001840
loc_001844:
	ext.w	d0	; $001844
	sub.w	d0,d6	; $001846
	cmpi.w	#$9,d6	; $001848
	bcc.s	loc_001854	; $00184C
	addq.w	#8,d6	; $00184E
	asl.w	#8,d5	; $001850
	move.b	(a0)+,d5	; $001852
loc_001854:
	move.b	$1(a1,d1.w),d1	; $001854
	move.w	d1,d0	; $001858
	andi.w	#$F,d1	; $00185A
	andi.w	#$F0,d0	; $00185E
Nem_PCD_GetRepeatCount:
	lsr.w	#4,d0	; $001862
Nem_PCD_WritePixel:
	lsl.l	#4,d4	; $001864
	or.b	d1,d4	; $001866
	subq.w	#1,d3	; $001868
	bne.s	Nem_PCD_WritePixel_Loop	; $00186A
	jmp	(a3)	; $00186C
Nem_PCD_NewRow:
	moveq	#$0,d4	; $00186E
	moveq	#$8,d3	; $001870
Nem_PCD_WritePixel_Loop:
	dbf	d0,Nem_PCD_WritePixel	; $001872
	bra.s	Nem_Process_Compressed_Data	; $001876
Nem_PCD_InlineData:
	subq.w	#6,d6	; $001878
	cmpi.w	#$9,d6	; $00187A
	bcc.s	loc_001886	; $00187E
	addq.w	#8,d6	; $001880
	asl.w	#8,d5	; $001882
	move.b	(a0)+,d5	; $001884
loc_001886:
	subq.w	#7,d6	; $001886
	move.w	d5,d1	; $001888
	lsr.w	d6,d1	; $00188A
	move.w	d1,d0	; $00188C
	andi.w	#$F,d1	; $00188E
	andi.w	#$70,d0	; $001892
	cmpi.w	#$9,d6	; $001896
	bcc.s	Nem_PCD_GetRepeatCount	; $00189A
	addq.w	#8,d6	; $00189C
	asl.w	#8,d5	; $00189E
	move.b	(a0)+,d5	; $0018A0
	bra.s	Nem_PCD_GetRepeatCount	; $0018A2
Nem_PCD_WriteRowToVDP:
	move.l	d4,(a4)	; $0018A4
	subq.w	#1,a5	; $0018A6
	move.w	a5,d4	; $0018A8
	bne.s	Nem_PCD_NewRow	; $0018AA
	rts	; $0018AC
Nem_PCD_WriteRowToVDP_XOR:
	eor.l	d4,d2	; $0018AE
	move.l	d2,(a4)	; $0018B0
	subq.w	#1,a5	; $0018B2
	move.w	a5,d4	; $0018B4
	bne.s	Nem_PCD_NewRow	; $0018B6
	rts	; $0018B8
Nem_PCD_WriteRowToRAM:
	move.l	d4,(a4)+	; $0018BA
	subq.w	#1,a5	; $0018BC
	move.w	a5,d4	; $0018BE
	bne.s	Nem_PCD_NewRow	; $0018C0
	rts	; $0018C2
Nem_PCD_WriteRowToRAM_XOR:
	eor.l	d4,d2	; $0018C4
	move.l	d2,(a4)+	; $0018C6
	subq.w	#1,a5	; $0018C8
	move.w	a5,d4	; $0018CA
	bne.s	Nem_PCD_NewRow	; $0018CC
	rts	; $0018CE
Nem_Build_Code_Table:
	move.b	(a0)+,d0	; $0018D0
Nem_BCT_ChkEnd:
	cmpi.b	#$FF,d0	; $0018D2
	bne.s	Nem_BCT_NewPalIndex	; $0018D6
	rts	; $0018D8
Nem_BCT_NewPalIndex:
	move.w	d0,d7	; $0018DA
Nem_BCT_Loop:
	move.b	(a0)+,d0	; $0018DC
	cmpi.b	#$80,d0	; $0018DE
	bcc.s	Nem_BCT_ChkEnd	; $0018E2
	move.b	d0,d1	; $0018E4
	andi.w	#$F,d7	; $0018E6
	andi.w	#$70,d1	; $0018EA
	or.w	d1,d7	; $0018EE
	andi.w	#$F,d0	; $0018F0
	move.b	d0,d1	; $0018F4
	lsl.w	#8,d1	; $0018F6
	or.w	d1,d7	; $0018F8
	moveq	#$8,d1	; $0018FA
	sub.w	d0,d1	; $0018FC
	bne.s	Nem_BCT_ShortCode	; $0018FE
	move.b	(a0)+,d0	; $001900
	add.w	d0,d0	; $001902
	move.w	d7,$0(a1,d0.w)	; $001904
	bra.s	Nem_BCT_Loop	; $001908
Nem_BCT_ShortCode:
	move.b	(a0)+,d0	; $00190A
	lsl.w	d1,d0	; $00190C
	add.w	d0,d0	; $00190E
	moveq	#$1,d5	; $001910
	lsl.w	d1,d5	; $001912
	subq.w	#1,d5	; $001914
Nem_BCT_ShortCode_Loop:
	move.w	d7,$0(a1,d0.w)	; $001916
	addq.w	#2,d0	; $00191A
	dbf	d5,Nem_BCT_ShortCode_Loop	; $00191C
	bra.s	Nem_BCT_Loop	; $001920
Load_PLC:
	movem.l	a1/a2,-(a7)	; $001922
	lea	(Init_Controllers).l,a1	; $001926
	add.w	d0,d0	; $00192C
	move.w	$0(a1,d0.w),d0	; $00192E
	lea	$0(a1,d0.w),a1	; $001932
	lea	(NEM_DECOMP_QUEUE).w,a2	; $001936
loc_00193A:
	tst.l	(a2)	; $00193A
	beq.s	loc_001942	; $00193C
	addq.w	#6,a2	; $00193E
	bra.s	loc_00193A	; $001940
loc_001942:
	move.w	(a1)+,d0	; $001942
	bmi.s	loc_00194E	; $001944
loc_001946:
	move.l	(a1)+,(a2)+	; $001946
	move.w	(a1)+,(a2)+	; $001948
	dbf	d0,loc_001946	; $00194A
loc_00194E:
	movem.l	(a7)+,a1/a2	; $00194E
	rts	; $001952
Load_PLC_Raw:
	lea	(NEM_DECOMP_QUEUE).w,a2	; $001954
loc_001958:
	tst.l	(a2)	; $001958
	beq.s	loc_001960	; $00195A
	addq.w	#6,a2	; $00195C
	bra.s	loc_001958	; $00195E
loc_001960:
	move.w	(a1)+,d0	; $001960
	bmi.s	locret_00196C	; $001962
loc_001964:
	move.l	(a1)+,(a2)+	; $001964
	move.w	(a1)+,(a2)+	; $001966
	dbf	d0,loc_001964	; $001968
locret_00196C:
	rts	; $00196C
Load_PLC_2:
	movem.l	a1/a2,-(a7)	; $00196E
	lea	(Init_Controllers).l,a1	; $001972
	add.w	d0,d0	; $001978
	move.w	$0(a1,d0.w),d0	; $00197A
	lea	$0(a1,d0.w),a1	; $00197E
	bsr.s	Clear_Nem_Queue	; $001982
loc_001984:
	lea	(NEM_DECOMP_QUEUE).w,a2	; $001984
	move.w	(a1)+,d0	; $001988
	bmi.s	loc_001994	; $00198A
loc_00198C:
	move.l	(a1)+,(a2)+	; $00198C
	move.w	(a1)+,(a2)+	; $00198E
	dbf	d0,loc_00198C	; $001990
loc_001994:
	movem.l	(a7)+,a1/a2	; $001994
	rts	; $001998
Clear_Nem_Queue:
	lea	(NEM_DECOMP_QUEUE).w,a2	; $00199A
	moveq	#$1F,d0	; $00199E
loc_0019A0:
	clr.l	(a2)+	; $0019A0
	dbf	d0,loc_0019A0	; $0019A2
	rts	; $0019A6
Process_Nem_Queue_Init:
	tst.l	(NEM_DECOMP_QUEUE).w	; $0019A8
	beq.s	locret_0019FE	; $0019AC
	tst.w	(NEM_PATTERNS_LEFT).w	; $0019AE
	bne.s	locret_0019FE	; $0019B2
	movea.l	(NEM_DECOMP_QUEUE).w,a0	; $0019B4
	lea	(Nem_PCD_WriteRowToVDP).l,a3	; $0019B8
	nop	; $0019BE
	lea	(NEM_CODE_TABLE).w,a1	; $0019C0
	move.w	(a0)+,d2	; $0019C4
	bpl.s	loc_0019CC	; $0019C6
	adda.w	#$A,a3	; $0019C8
loc_0019CC:
	andi.w	#$7FFF,d2	; $0019CC
loc_0019D0:
	bsr.w	Nem_Build_Code_Table	; $0019D0
	move.b	(a0)+,d5	; $0019D4
	asl.w	#8,d5	; $0019D6
	move.b	(a0)+,d5	; $0019D8
	moveq	#$10,d6	; $0019DA
	moveq	#$0,d0	; $0019DC
	move.l	a0,(NEM_DECOMP_QUEUE).w	; $0019DE
	move.l	a3,(NEM_WRITE_ROUTINE).w	; $0019E2
	move.l	d0,(NEM_REPEAT_COUNT).w	; $0019E6
	move.l	d0,(NEM_PALETTE_INDEX).w	; $0019EA
	move.l	d0,(NEM_PREVIOUS_ROW).w	; $0019EE
	move.l	d5,(NEM_DATA_WORD).w	; $0019F2
	move.l	d6,(NEM_SHIFT_VALUE).w	; $0019F6
	move.w	d2,(NEM_PATTERNS_LEFT).w	; $0019FA
locret_0019FE:
	rts	; $0019FE
Process_Nem_Queue:
	tst.w	(NEM_PATTERNS_LEFT).w	; $001A00
	beq.w	Process_Nem_Queue_Done	; $001A04
	move.w	#$6,(NEM_FRAME_PATTERNS_LEFT).w	; $001A08
	moveq	#$0,d0	; $001A0E
	move.w	($FFFFF684).w,d0	; $001A10
	addi.w	#$C0,($FFFFF684).w	; $001A14
	bra.s	Process_Nem_Queue_Main	; $001A1A
Process_Nem_Queue_2:
	tst.w	(NEM_PATTERNS_LEFT).w	; $001A1C
	beq.s	Process_Nem_Queue_Done	; $001A20
	move.w	#$3,(NEM_FRAME_PATTERNS_LEFT).w	; $001A22
	moveq	#$0,d0	; $001A28
	move.w	($FFFFF684).w,d0	; $001A2A
	addi.w	#$60,($FFFFF684).w	; $001A2E
Process_Nem_Queue_Main:
	lea	($C00004).l,a4	; $001A34
	lsl.l	#2,d0	; $001A3A
	lsr.w	#2,d0	; $001A3C
	ori.w	#$4000,d0	; $001A3E
	swap	d0	; $001A42
	move.l	d0,(a4)	; $001A44
	subq.w	#4,a4	; $001A46
	movea.l	(NEM_DECOMP_QUEUE).w,a0	; $001A48
	movea.l	(NEM_WRITE_ROUTINE).w,a3	; $001A4C
	move.l	(NEM_REPEAT_COUNT).w,d0	; $001A50
	move.l	(NEM_PALETTE_INDEX).w,d1	; $001A54
	move.l	(NEM_PREVIOUS_ROW).w,d2	; $001A58
	move.l	(NEM_DATA_WORD).w,d5	; $001A5C
	move.l	(NEM_SHIFT_VALUE).w,d6	; $001A60
	lea	(NEM_CODE_TABLE).w,a1	; $001A64
Process_Nem_Queue_Loop:
	movea.w	#$8,a5	; $001A68
	bsr.w	Nem_PCD_NewRow	; $001A6C
	subq.w	#1,(NEM_PATTERNS_LEFT).w	; $001A70
	beq.s	Process_Nem_Queue_ShiftUp	; $001A74
	subq.w	#1,(NEM_FRAME_PATTERNS_LEFT).w	; $001A76
	bne.s	Process_Nem_Queue_Loop	; $001A7A
	move.l	a0,(NEM_DECOMP_QUEUE).w	; $001A7C
	move.l	a3,(NEM_WRITE_ROUTINE).w	; $001A80
	move.l	d0,(NEM_REPEAT_COUNT).w	; $001A84
	move.l	d1,(NEM_PALETTE_INDEX).w	; $001A88
	move.l	d2,(NEM_PREVIOUS_ROW).w	; $001A8C
	move.l	d5,(NEM_DATA_WORD).w	; $001A90
	move.l	d6,(NEM_SHIFT_VALUE).w	; $001A94
Process_Nem_Queue_Done:
	rts	; $001A98
Process_Nem_Queue_ShiftUp:
	lea	(NEM_DECOMP_QUEUE).w,a0	; $001A9A
	moveq	#$15,d0	; $001A9E
loc_001AA0:
	move.l	$6(a0),(a0)+	; $001AA0
	dbf	d0,loc_001AA0	; $001AA4
	rts	; $001AA8
	lea	(Init_Controllers).l,a1	; $001AAA
	add.w	d0,d0	; $001AB0
	move.w	$0(a1,d0.w),d0	; $001AB2
	lea	$0(a1,d0.w),a1	; $001AB6
	move.w	(a1)+,d1	; $001ABA
Load_PLC_Immediate:
	movea.l	(a1)+,a0	; $001ABC
	moveq	#$0,d0	; $001ABE
	move.w	(a1)+,d0	; $001AC0
	lsl.l	#2,d0	; $001AC2
	lsr.w	#2,d0	; $001AC4
	ori.w	#$4000,d0	; $001AC6
	swap	d0	; $001ACA
	move.l	d0,($C00004).l	; $001ACC
	bsr.w	Nem_Decomp	; $001AD2
	dbf	d1,Load_PLC_Immediate	; $001AD6
	rts	; $001ADA
Eni_Decomp:
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a1/a2/a3/a4/a5,-(a7)	; $001ADC
	movea.w	d0,a3	; $001AE0
	move.b	(a0)+,d0	; $001AE2
	ext.w	d0	; $001AE4
	movea.w	d0,a5	; $001AE6
	move.b	(a0)+,d4	; $001AE8
	lsl.b	#3,d4	; $001AEA
	movea.w	(a0)+,a2	; $001AEC
	adda.w	a3,a2	; $001AEE
	movea.w	(a0)+,a4	; $001AF0
	adda.w	a3,a4	; $001AF2
	move.b	(a0)+,d5	; $001AF4
	asl.w	#8,d5	; $001AF6
	move.b	(a0)+,d5	; $001AF8
	moveq	#$10,d6	; $001AFA
Eni_Decomp_Loop:
	moveq	#$7,d0	; $001AFC
	move.w	d6,d7	; $001AFE
	sub.w	d0,d7	; $001B00
	move.w	d5,d1	; $001B02
	lsr.w	d7,d1	; $001B04
	andi.w	#$7F,d1	; $001B06
	move.w	d1,d2	; $001B0A
	cmpi.w	#$40,d1	; $001B0C
	bcc.s	loc_001B16	; $001B10
	moveq	#$6,d0	; $001B12
	lsr.w	#1,d2	; $001B14
loc_001B16:
	bsr.w	Eni_Decomp_FetchByte	; $001B16
	andi.w	#$F,d2	; $001B1A
	lsr.w	#4,d1	; $001B1E
	add.w	d1,d1	; $001B20
	jmp	Eni_Decomp_Index(pc,d1.w)	; $001B22
Eni_Decomp_00:
	move.w	a2,(a1)+	; $001B26
	addq.w	#1,a2	; $001B28
	dbf	d2,Eni_Decomp_00	; $001B2A
	bra.s	Eni_Decomp_Loop	; $001B2E
Eni_Decomp_01:
	move.w	a4,(a1)+	; $001B30
	dbf	d2,Eni_Decomp_01	; $001B32
	bra.s	Eni_Decomp_Loop	; $001B36
Eni_Decomp_100:
	bsr.w	Eni_Decomp_FetchInlineValue	; $001B38
loc_001B3C:
	move.w	d1,(a1)+	; $001B3C
loc_001B3E:
	dbf	d2,loc_001B3C	; $001B3E
	bra.s	Eni_Decomp_Loop	; $001B42
Eni_Decomp_101:
	bsr.w	Eni_Decomp_FetchInlineValue	; $001B44
loc_001B48:
	move.w	d1,(a1)+	; $001B48
	addq.w	#1,d1	; $001B4A
	dbf	d2,loc_001B48	; $001B4C
	bra.s	Eni_Decomp_Loop	; $001B50
Eni_Decomp_110:
	bsr.w	Eni_Decomp_FetchInlineValue	; $001B52
loc_001B56:
	move.w	d1,(a1)+	; $001B56
	subq.w	#1,d1	; $001B58
	dbf	d2,loc_001B56	; $001B5A
	bra.s	Eni_Decomp_Loop	; $001B5E
Eni_Decomp_111:
	cmpi.w	#$F,d2	; $001B60
	beq.s	Eni_Decomp_Done	; $001B64
loc_001B66:
	bsr.w	Eni_Decomp_FetchInlineValue	; $001B66
	move.w	d1,(a1)+	; $001B6A
	dbf	d2,loc_001B66	; $001B6C
	bra.s	Eni_Decomp_Loop	; $001B70
Eni_Decomp_Index:
	bra.s	Eni_Decomp_00	; $001B72
	bra.s	Eni_Decomp_00	; $001B74
	bra.s	Eni_Decomp_01	; $001B76
	bra.s	Eni_Decomp_01	; $001B78
	bra.s	Eni_Decomp_100	; $001B7A
	bra.s	Eni_Decomp_101	; $001B7C
	bra.s	Eni_Decomp_110	; $001B7E
	bra.s	Eni_Decomp_111	; $001B80
Eni_Decomp_Done:
	subq.w	#1,a0	; $001B82
	cmpi.w	#$10,d6	; $001B84
	bne.s	loc_001B8C	; $001B88
	subq.w	#1,a0	; $001B8A
loc_001B8C:
	move.w	a0,d0	; $001B8C
	lsr.w	#1,d0	; $001B8E
	bcc.s	loc_001B94	; $001B90
	addq.w	#1,a0	; $001B92
loc_001B94:
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a1/a2/a3/a4/a5	; $001B94
	rts	; $001B98
Eni_Decomp_FetchInlineValue:
	move.w	a3,d3	; $001B9A
	move.b	d4,d1	; $001B9C
	add.b	d1,d1	; $001B9E
	bcc.s	loc_001BAC	; $001BA0
	subq.w	#1,d6	; $001BA2
	btst	d6,d5	; $001BA4
	beq.s	loc_001BAC	; $001BA6
	ori.w	#$8000,d3	; $001BA8
loc_001BAC:
	add.b	d1,d1	; $001BAC
	bcc.s	loc_001BBA	; $001BAE
	subq.w	#1,d6	; $001BB0
	btst	d6,d5	; $001BB2
	beq.s	loc_001BBA	; $001BB4
	addi.w	#$4000,d3	; $001BB6
loc_001BBA:
	add.b	d1,d1	; $001BBA
	bcc.s	loc_001BC8	; $001BBC
	subq.w	#1,d6	; $001BBE
	btst	d6,d5	; $001BC0
	beq.s	loc_001BC8	; $001BC2
	addi.w	#$2000,d3	; $001BC4
loc_001BC8:
	add.b	d1,d1	; $001BC8
	bcc.s	loc_001BD6	; $001BCA
	subq.w	#1,d6	; $001BCC
	btst	d6,d5	; $001BCE
	beq.s	loc_001BD6	; $001BD0
	ori.w	#$1000,d3	; $001BD2
loc_001BD6:
	add.b	d1,d1	; $001BD6
	bcc.s	loc_001BE4	; $001BD8
	subq.w	#1,d6	; $001BDA
	btst	d6,d5	; $001BDC
	beq.s	loc_001BE4	; $001BDE
	ori.w	#$800,d3	; $001BE0
loc_001BE4:
	move.w	d5,d1	; $001BE4
	move.w	d6,d7	; $001BE6
	sub.w	a5,d7	; $001BE8
	bcc.s	loc_001C14	; $001BEA
	move.w	d7,d6	; $001BEC
	addi.w	#$10,d6	; $001BEE
	neg.w	d7	; $001BF2
	lsl.w	d7,d1	; $001BF4
	move.b	(a0),d5	; $001BF6
	rol.b	d7,d5	; $001BF8
	add.w	d7,d7	; $001BFA
	and.w	loc_001C28(pc,d7.w),d5	; $001BFC
	add.w	d5,d1	; $001C00
loc_001C02:
	move.w	a5,d0	; $001C02
	add.w	d0,d0	; $001C04
	and.w	loc_001C28(pc,d0.w),d1	; $001C06
	add.w	d3,d1	; $001C0A
	move.b	(a0)+,d5	; $001C0C
	lsl.w	#8,d5	; $001C0E
	move.b	(a0)+,d5	; $001C10
	rts	; $001C12
loc_001C14:
	beq.s	loc_001C26	; $001C14
	lsr.w	d7,d1	; $001C16
	move.w	a5,d0	; $001C18
	add.w	d0,d0	; $001C1A
	and.w	loc_001C28(pc,d0.w),d1	; $001C1C
	add.w	d3,d1	; $001C20
	move.w	a5,d0	; $001C22
	bra.s	Eni_Decomp_FetchByte	; $001C24
loc_001C26:
	moveq	#$10,d6	; $001C26
loc_001C28:
	bra.s	loc_001C02	; $001C28
Eni_Decomp_Masks:
	dc.b $00,$01,$00,$03,$00,$07,$00,$0F,$00,$1F,$00,$3F,$00,$7F,$00,$FF	; $001C2A data
	dc.b $01,$FF,$03,$FF,$07,$FF,$0F,$FF,$1F,$FF,$3F,$FF,$7F,$FF,$FF,$FF	; $001C3A data
Eni_Decomp_FetchByte:
	sub.w	d0,d6	; $001C4A
	cmpi.w	#$9,d6	; $001C4C
	bcc.s	locret_001C58	; $001C50
	addq.w	#8,d6	; $001C52
	asl.w	#8,d5	; $001C54
	move.b	(a0)+,d5	; $001C56
locret_001C58:
	rts	; $001C58
Kos_Decomp:
	subq.l	#2,a7	; $001C5A
	move.b	(a0)+,$1(a7)	; $001C5C
	move.b	(a0)+,(a7)	; $001C60
	move.w	(a7),d5	; $001C62
	moveq	#$F,d4	; $001C64
Kos_Decomp_Loop:
	lsr.w	#1,d5	; $001C66
	move.w	sr,d6	; $001C68
	dbf	d4,Kos_Decomp_ChkBit	; $001C6A
	move.b	(a0)+,$1(a7)	; $001C6E
	move.b	(a0)+,(a7)	; $001C72
	move.w	(a7),d5	; $001C74
	moveq	#$F,d4	; $001C76
Kos_Decomp_ChkBit:
	move.w	d6,ccr	; $001C78
	bcc.s	Kos_Decomp_Match	; $001C7A
	move.b	(a0)+,(a1)+	; $001C7C
	bra.s	Kos_Decomp_Loop	; $001C7E
Kos_Decomp_Match:
	moveq	#$0,d3	; $001C80
	lsr.w	#1,d5	; $001C82
	move.w	sr,d6	; $001C84
	dbf	d4,Kos_Decomp_ChkBit2	; $001C86
	move.b	(a0)+,$1(a7)	; $001C8A
	move.b	(a0)+,(a7)	; $001C8E
	move.w	(a7),d5	; $001C90
	moveq	#$F,d4	; $001C92
Kos_Decomp_ChkBit2:
	move.w	d6,ccr	; $001C94
	bcs.s	Kos_Decomp_FullMatch	; $001C96
	lsr.w	#1,d5	; $001C98
	dbf	d4,loc_001CA8	; $001C9A
	move.b	(a0)+,$1(a7)	; $001C9E
	move.b	(a0)+,(a7)	; $001CA2
	move.w	(a7),d5	; $001CA4
	moveq	#$F,d4	; $001CA6
loc_001CA8:
	roxl.w	#1,d3	; $001CA8
	lsr.w	#1,d5	; $001CAA
	dbf	d4,loc_001CBA	; $001CAC
	move.b	(a0)+,$1(a7)	; $001CB0
	move.b	(a0)+,(a7)	; $001CB4
	move.w	(a7),d5	; $001CB6
	moveq	#$F,d4	; $001CB8
loc_001CBA:
	roxl.w	#1,d3	; $001CBA
loc_001CBC:
	addq.w	#1,d3	; $001CBC
	moveq	#-$1,d2	; $001CBE
	move.b	(a0)+,d2	; $001CC0
	bra.s	Kos_Decomp_MatchLoop	; $001CC2
Kos_Decomp_FullMatch:
	move.b	(a0)+,d0	; $001CC4
	move.b	(a0)+,d1	; $001CC6
	moveq	#-$1,d2	; $001CC8
	move.b	d1,d2	; $001CCA
	lsl.w	#5,d2	; $001CCC
	move.b	d0,d2	; $001CCE
	andi.w	#$7,d1	; $001CD0
	beq.s	Kos_Decomp_FullMatch2	; $001CD4
	move.b	d1,d3	; $001CD6
	addq.w	#1,d3	; $001CD8
Kos_Decomp_MatchLoop:
	move.b	$0(a1,d2.w),d0	; $001CDA
	move.b	d0,(a1)+	; $001CDE
	dbf	d3,Kos_Decomp_MatchLoop	; $001CE0
	bra.s	Kos_Decomp_Loop	; $001CE4
Kos_Decomp_FullMatch2:
	move.b	(a0)+,d1	; $001CE6
	beq.s	Kos_Decomp_Done	; $001CE8
	cmpi.b	#$1,d1	; $001CEA
	beq.w	Kos_Decomp_Loop	; $001CEE
	move.b	d1,d3	; $001CF2
	bra.s	Kos_Decomp_MatchLoop	; $001CF4
Kos_Decomp_Done:
	addq.l	#2,a7	; $001CF6
	rts	; $001CF8
Queue_Kos_Module:
	lea	(KOS_MODULE_QUEUE).w,a2	; $001CFA
	tst.l	(a2)	; $001CFE
	beq.s	Process_Kos_Module_Queue_Init	; $001D00
	addq.w	#6,a2	; $001D02
loc_001D04:
	tst.l	(a2)	; $001D04
	beq.s	loc_001D0C	; $001D06
	addq.w	#6,a2	; $001D08
	bra.s	loc_001D04	; $001D0A
loc_001D0C:
	move.l	a1,(a2)+	; $001D0C
	move.w	d2,(a2)+	; $001D0E
	rts	; $001D10
Process_Kos_Module_Queue_Init:
	move.w	(a1)+,d3	; $001D12
	cmpi.w	#$A000,d3	; $001D14
	bne.s	loc_001D1E	; $001D18
	move.w	#$8000,d3	; $001D1A
loc_001D1E:
	lsr.w	#1,d3	; $001D1E
	move.w	d3,d0	; $001D20
	rol.w	#5,d0	; $001D22
	andi.w	#$1F,d0	; $001D24
	move.b	d0,(KOS_MODULES_LEFT).w	; $001D28
	andi.l	#$7FF,d3	; $001D2C
	bne.s	loc_001D3E	; $001D32
	subq.b	#1,(KOS_MODULES_LEFT).w	; $001D34
	move.l	#$800,d3	; $001D38
loc_001D3E:
	move.w	d3,(KOS_LAST_MODULE_SIZE).w	; $001D3E
	move.w	d2,($FFFFFF68).w	; $001D42
	move.l	a1,(KOS_MODULE_QUEUE).w	; $001D46
	addq.b	#1,(KOS_MODULES_LEFT).w	; $001D4A
	rts	; $001D4E
Process_Kos_Module_Queue:
	tst.b	(KOS_MODULES_LEFT).w	; $001D50
	bne.s	loc_001D58	; $001D54
locret_001D56:
	rts	; $001D56
loc_001D58:
	bmi.s	loc_001D76	; $001D58
	cmpi.w	#$4,(KOS_DECOMP_QUEUE_COUNT).w	; $001D5A
	bcc.s	locret_001D56	; $001D60
	movea.l	(KOS_MODULE_QUEUE).w,a1	; $001D62
	lea	(KOS_DECOMP_BUFFER).w,a2	; $001D66
	bsr.w	Queue_Kos	; $001D6A
	ori.b	#$80,(KOS_MODULES_LEFT).w	; $001D6E
	rts	; $001D74
loc_001D76:
	tst.w	(KOS_DECOMP_QUEUE_COUNT).w	; $001D76
	bne.s	locret_001D56	; $001D7A
	andi.b	#$7F,(KOS_MODULES_LEFT).w	; $001D7C
	move.l	#$800,d3	; $001D82
	subq.b	#1,(KOS_MODULES_LEFT).w	; $001D88
	bne.s	loc_001D92	; $001D8C
	move.w	(KOS_LAST_MODULE_SIZE).w,d3	; $001D8E
loc_001D92:
	move.w	($FFFFFF68).w,d2	; $001D92
	move.w	d2,d0	; $001D96
	add.w	d3,d0	; $001D98
	add.w	d3,d0	; $001D9A
	move.w	d0,($FFFFFF68).w	; $001D9C
	move.l	(KOS_MODULE_QUEUE).w,d0	; $001DA0
	move.l	(KOS_DECOMP_QUEUE).w,d1	; $001DA4
	sub.l	d1,d0	; $001DA8
	andi.l	#$F,d0	; $001DAA
	add.l	d0,d1	; $001DB0
loc_001DB2:
	move.l	d1,(KOS_MODULE_QUEUE).w	; $001DB2
	move.l	#$FFFFD000,d1	; $001DB6
	andi.l	#$FFFFFF,d1	; $001DBC
	jsr	(Add_To_DMA_Queue).l	; $001DC2
	tst.b	(KOS_MODULES_LEFT).w	; $001DC8
	bne.s	locret_001DFE	; $001DCC
	lea	(KOS_MODULE_QUEUE).w,a0	; $001DCE
	lea	($FFFFFF6A).w,a1	; $001DD2
	move.l	(a1)+,(a0)+	; $001DD6
	move.w	(a1)+,(a0)+	; $001DD8
	move.l	(a1)+,(a0)+	; $001DDA
	move.w	(a1)+,(a0)+	; $001DDC
	move.l	(a1)+,(a0)+	; $001DDE
	move.w	(a1)+,(a0)+	; $001DE0
	move.l	#$0,(a0)+	; $001DE2
	move.w	#$0,(a0)+	; $001DE8
	move.l	(KOS_MODULE_QUEUE).w,d0	; $001DEC
	beq.s	locret_001DFE	; $001DF0
	movea.l	d0,a1	; $001DF2
	move.w	($FFFFFF68).w,d2	; $001DF4
	jmp	(Process_Kos_Module_Queue_Init).l	; $001DF8
locret_001DFE:
	rts	; $001DFE
Queue_Kos:
	move.w	(KOS_DECOMP_QUEUE_COUNT).w,d0	; $001E00
	lsl.w	#3,d0	; $001E04
	lea	(KOS_DECOMP_QUEUE).w,a3	; $001E06
	move.l	a1,$0(a3,d0.w)	; $001E0A
	move.l	a2,$4(a3,d0.w)	; $001E0E
	addq.w	#1,(KOS_DECOMP_QUEUE_COUNT).w	; $001E12
	rts	; $001E16
Set_Kos_Bookmark:
	tst.w	(KOS_DECOMP_QUEUE_COUNT).w	; $001E18
	bpl.s	locret_001E40	; $001E1C
	move.l	$42(a7),d0	; $001E1E
	cmpi.l	#$1E4E,d0	; $001E22
	bcs.s	locret_001E40	; $001E28
	cmpi.l	#$1F22,d0	; $001E2A
	bcc.s	locret_001E40	; $001E30
	move.l	$42(a7),(KOS_DECOMP_BOOKMARK).w	; $001E32
	move.l	#$1F34,$42(a7)	; $001E38
locret_001E40:
	rts	; $001E40
Process_Kos_Queue:
	tst.w	(KOS_DECOMP_QUEUE_COUNT).w	; $001E42
	beq.w	Process_Kos_Queue_Done	; $001E46
	bmi.w	Restore_Kos_Bookmark	; $001E4A
Process_Kos_Queue_Main:
	ori.w	#$8000,(KOS_DECOMP_QUEUE_COUNT).w	; $001E4E
	movea.l	(KOS_DECOMP_QUEUE).w,a0	; $001E54
	movea.l	($FFFFFF44).w,a1	; $001E58
	lea	(KOS_DESCRIPTION_FIELD).w,a2	; $001E5C
	move.b	(a0)+,$1(a2)	; $001E60
	move.b	(a0)+,(a2)	; $001E64
	move.w	(a2),d5	; $001E66
	moveq	#$F,d4	; $001E68
Process_Kos_Queue_Loop:
	lsr.w	#1,d5	; $001E6A
	move.w	sr,d6	; $001E6C
	dbf	d4,Process_Kos_Queue_ChkBit	; $001E6E
	move.b	(a0)+,$1(a2)	; $001E72
	move.b	(a0)+,(a2)	; $001E76
	move.w	(a2),d5	; $001E78
	moveq	#$F,d4	; $001E7A
Process_Kos_Queue_ChkBit:
	move.w	d6,ccr	; $001E7C
	bcc.s	Process_Kos_Queue_RLE	; $001E7E
	move.b	(a0)+,(a1)+	; $001E80
	bra.s	Process_Kos_Queue_Loop	; $001E82
Process_Kos_Queue_RLE:
	moveq	#$0,d3	; $001E84
	lsr.w	#1,d5	; $001E86
	move.w	sr,d6	; $001E88
	dbf	d4,Process_Kos_Queue_ChkBit2	; $001E8A
	move.b	(a0)+,$1(a2)	; $001E8E
	move.b	(a0)+,(a2)	; $001E92
	move.w	(a2),d5	; $001E94
	moveq	#$F,d4	; $001E96
Process_Kos_Queue_ChkBit2:
	move.w	d6,ccr	; $001E98
	bcs.s	Process_Kos_Queue_SeparateRLE	; $001E9A
	lsr.w	#1,d5	; $001E9C
	dbf	d4,loc_001EAC	; $001E9E
	move.b	(a0)+,$1(a2)	; $001EA2
	move.b	(a0)+,(a2)	; $001EA6
	move.w	(a2),d5	; $001EA8
	moveq	#$F,d4	; $001EAA
loc_001EAC:
	roxl.w	#1,d3	; $001EAC
	lsr.w	#1,d5	; $001EAE
	dbf	d4,loc_001EBE	; $001EB0
	move.b	(a0)+,$1(a2)	; $001EB4
	move.b	(a0)+,(a2)	; $001EB8
	move.w	(a2),d5	; $001EBA
	moveq	#$F,d4	; $001EBC
loc_001EBE:
	roxl.w	#1,d3	; $001EBE
	addq.w	#1,d3	; $001EC0
	moveq	#-$1,d2	; $001EC2
	move.b	(a0)+,d2	; $001EC4
	bra.s	Process_Kos_Queue_RLELoop	; $001EC6
Process_Kos_Queue_SeparateRLE:
	move.b	(a0)+,d0	; $001EC8
	move.b	(a0)+,d1	; $001ECA
	moveq	#-$1,d2	; $001ECC
	move.b	d1,d2	; $001ECE
	lsl.w	#5,d2	; $001ED0
	move.b	d0,d2	; $001ED2
	andi.w	#$7,d1	; $001ED4
	beq.s	Process_Kos_Queue_SeparateRLE2	; $001ED8
	move.b	d1,d3	; $001EDA
	addq.w	#1,d3	; $001EDC
Process_Kos_Queue_RLELoop:
	move.b	$0(a1,d2.w),d0	; $001EDE
	move.b	d0,(a1)+	; $001EE2
	dbf	d3,Process_Kos_Queue_RLELoop	; $001EE4
	bra.s	Process_Kos_Queue_Loop	; $001EE8
Process_Kos_Queue_SeparateRLE2:
	move.b	(a0)+,d1	; $001EEA
	beq.s	Process_Kos_Queue_EndReached	; $001EEC
	cmpi.b	#$1,d1	; $001EEE
	beq.w	Process_Kos_Queue_Loop	; $001EF2
	move.b	d1,d3	; $001EF6
	bra.s	Process_Kos_Queue_RLELoop	; $001EF8
Process_Kos_Queue_EndReached:
	move.l	a0,(KOS_DECOMP_QUEUE).w	; $001EFA
	move.l	a1,($FFFFFF44).w	; $001EFE
	andi.w	#$7FFF,(KOS_DECOMP_QUEUE_COUNT).w	; $001F02
	subq.w	#1,(KOS_DECOMP_QUEUE_COUNT).w	; $001F08
	beq.s	Process_Kos_Queue_Done	; $001F0C
	lea	(KOS_DECOMP_QUEUE).w,a0	; $001F0E
	lea	($FFFFFF48).w,a1	; $001F12
	move.l	(a1)+,(a0)+	; $001F16
	move.l	(a1)+,(a0)+	; $001F18
	move.l	(a1)+,(a0)+	; $001F1A
	move.l	(a1)+,(a0)+	; $001F1C
	move.l	(a1)+,(a0)+	; $001F1E
	move.l	(a1)+,(a0)+	; $001F20
Process_Kos_Queue_Done:
	rts	; $001F22
Restore_Kos_Bookmark:
	movem.l	(KOS_DECOMP_STORED_REGISTERS).w,d0/d1/d2/d3/d4/d5/d6/a0/a1/a2	; $001F24
	move.l	(KOS_DECOMP_BOOKMARK).w,-(a7)	; $001F2A
	move.w	(KOS_DECOMP_STORED_SR).w,-(a7)	; $001F2E
	rte	; $001F32
Backup_Kos_Registers:
	move.w	sr,(KOS_DECOMP_STORED_SR).w	; $001F34
	movem.l	d0/d1/d2/d3/d4/d5/d6/a0/a1/a2,(KOS_DECOMP_STORED_REGISTERS).w	; $001F38
	rts	; $001F3E
Wait_VSync:
	move.w	#$2300,sr	; $001F40
loc_001F44:
	tst.b	(V_INT_ROUTINE).w	; $001F44
	bne.s	loc_001F44	; $001F48
	rts	; $001F4A
Random_Number:
	move.l	(RNG_SEED).w,d1	; $001F4C
	bne.s	loc_001F58	; $001F50
	move.l	#$2A6D365A,d1	; $001F52
loc_001F58:
	move.l	d1,d0	; $001F58
	asl.l	#2,d1	; $001F5A
	add.l	d0,d1	; $001F5C
	asl.l	#3,d1	; $001F5E
	add.l	d0,d1	; $001F60
	move.w	d1,d0	; $001F62
	swap	d1	; $001F64
	add.w	d1,d0	; $001F66
	move.w	d0,d1	; $001F68
	swap	d1	; $001F6A
	move.l	d1,(RNG_SEED).w	; $001F6C
	rts	; $001F70
GetSineCosine:
	andi.w	#$FF,d0	; $001F72
	add.w	d0,d0	; $001F76
	addi.w	#$80,d0	; $001F78
	move.w	SineTable(pc,d0.w),d1	; $001F7C
	subi.w	#$80,d0	; $001F80
	move.w	SineTable(pc,d0.w),d0	; $001F84
	rts	; $001F88
SineTable:
	dc.b $00,$00,$00,$06,$00,$0C,$00,$12,$00,$19,$00,$1F,$00,$25,$00,$2B	; $001F8A data
	dc.b $00,$31,$00,$38,$00,$3E,$00,$44	; $001F9A data
Data_001FA2:
	dc.b $00,$4A,$00,$50,$00,$56,$00,$5C,$00,$61,$00,$67	; $001FA2 data
loc_001FAE:
	ori.w	#$73,$78(a5)	; $001FAE
	dc.b $00,$7E,$00,$83,$00,$88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2	; $001FB4 data
	dc.b $00,$A7,$00,$AB,$00,$B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5	; $001FC4 data
Data_001FD4:
	dc.b $00,$C9,$00,$CD,$00,$D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1	; $001FD4 data
	dc.b $00,$E4,$00,$E7,$00,$EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4	; $001FE4 data
	dc.b $00,$F6,$00,$F8,$00,$F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE	; $001FF4 data
	dc.b $00,$FF,$00,$FF,$00,$FF,$01,$00,$00,$FF,$00,$FF,$00,$FF,$00,$FE	; $002004 data
	dc.b $00,$FE,$00,$FD,$00,$FC,$00,$FB,$00,$F9,$00,$F8,$00,$F6,$00,$F4	; $002014 data
	dc.b $00,$F3,$00,$F1,$00,$EE,$00,$EC,$00,$EA,$00,$E7,$00,$E4,$00,$E1	; $002024 data
	dc.b $00,$DE,$00,$DB,$00,$D8,$00,$D4,$00,$D1,$00,$CD,$00,$C9,$00,$C5	; $002034 data
	dc.b $00,$C1,$00,$BD,$00,$B9,$00,$B5,$00,$B0,$00,$AB,$00,$A7,$00,$A2	; $002044 data
	dc.b $00,$9D,$00,$98,$00,$93,$00,$8E,$00,$88,$00,$83,$00,$7E,$00,$78	; $002054 data
	dc.b $00,$73,$00,$6D,$00,$67,$00,$61,$00,$5C,$00,$56,$00,$50,$00,$4A	; $002064 data
	dc.b $00,$44,$00,$3E,$00,$38,$00,$31,$00,$2B,$00,$25,$00,$1F,$00,$19	; $002074 data
	dc.b $00,$12,$00,$0C,$00,$06,$00,$00,$FF,$FA,$FF,$F4,$FF,$EE,$FF,$E7	; $002084 data
	dc.b $FF,$E1,$FF,$DB,$FF,$D5,$FF,$CF,$FF,$C8,$FF,$C2,$FF,$BC,$FF,$B6	; $002094 data
	dc.b $FF,$B0,$FF,$AA,$FF,$A4,$FF,$9F,$FF,$99,$FF,$93,$FF,$8B,$FF,$88	; $0020A4 data
	dc.b $FF,$82,$FF,$7D,$FF,$78,$FF,$72,$FF,$6D,$FF,$68,$FF,$63,$FF,$5E	; $0020B4 data
	dc.b $FF,$59,$FF,$55,$FF,$50,$FF,$4B,$FF,$47,$FF,$43,$FF,$3F,$FF,$3B	; $0020C4 data
	dc.b $FF,$37,$FF,$33,$FF,$2F,$FF,$2C,$FF,$28,$FF,$25,$FF,$22,$FF,$1F	; $0020D4 data
	dc.b $FF,$1C,$FF,$19,$FF,$16,$FF,$14,$FF,$12,$FF,$0F,$FF,$0D,$FF,$0C	; $0020E4 data
	dc.b $FF,$0A,$FF,$08,$FF,$07,$FF,$05,$FF,$04,$FF,$03,$FF,$02,$FF,$02	; $0020F4 data
	dc.b $FF,$01,$FF,$01,$FF,$01,$FF,$00,$FF,$01,$FF,$01,$FF,$01,$FF,$02	; $002104 data
	dc.b $FF,$02,$FF,$03,$FF,$04,$FF,$05,$FF,$07,$FF,$08,$FF,$0A,$FF,$0C	; $002114 data
	dc.b $FF,$0D,$FF,$0F,$FF,$12,$FF,$14,$FF,$16,$FF,$19,$FF,$1C,$FF,$1F	; $002124 data
	dc.b $FF,$22,$FF,$25,$FF,$28,$FF,$2C,$FF,$2F,$FF,$33,$FF,$37,$FF,$3B	; $002134 data
	dc.b $FF,$3F,$FF,$43,$FF,$47,$FF,$4B,$FF,$50,$FF,$55,$FF,$59,$FF,$5E	; $002144 data
	dc.b $FF,$63,$FF,$68,$FF,$6D,$FF,$72,$FF,$78,$FF,$7D,$FF,$82,$FF,$88	; $002154 data
	dc.b $FF,$8B,$FF,$93,$FF,$99,$FF,$9F,$FF,$A4,$FF,$AA,$FF,$B0,$FF,$B6	; $002164 data
	dc.b $FF,$BC,$FF,$C2,$FF,$C8,$FF,$CF,$FF,$D5,$FF,$DB,$FF,$E1,$FF,$E7	; $002174 data
	dc.b $FF,$EE,$FF,$F4,$FF,$FA,$00,$00,$00,$06,$00,$0C,$00,$12,$00,$19	; $002184 data
	dc.b $00,$1F,$00,$25,$00,$2B,$00,$31,$00,$38,$00,$3E,$00,$44,$00,$4A	; $002194 data
	dc.b $00,$50,$00,$56,$00,$5C,$00,$61,$00,$67,$00,$6D,$00,$73,$00,$78	; $0021A4 data
	dc.b $00,$7E,$00,$83,$00,$88,$00,$8E,$00,$93,$00,$98,$00,$9D,$00,$A2	; $0021B4 data
	dc.b $00,$A7,$00,$AB,$00,$B0,$00,$B5,$00,$B9,$00,$BD,$00,$C1,$00,$C5	; $0021C4 data
	dc.b $00,$C9,$00,$CD,$00,$D1,$00,$D4,$00,$D8,$00,$DB,$00,$DE,$00,$E1	; $0021D4 data
	dc.b $00,$E4,$00,$E7,$00,$EA,$00,$EC,$00,$EE,$00,$F1,$00,$F3,$00,$F4	; $0021E4 data
	dc.b $00,$F6,$00,$F8,$00,$F9,$00,$FB,$00,$FC,$00,$FD,$00,$FE,$00,$FE	; $0021F4 data
	dc.b $00,$FF,$00,$FF,$00,$FF	; $002204 data
GetArcTan:
	movem.l	d3/d4,-(a7)	; $00220A
	moveq	#$0,d3	; $00220E
	moveq	#$0,d4	; $002210
	move.w	d1,d3	; $002212
	move.w	d2,d4	; $002214
	or.w	d3,d4	; $002216
	beq.s	GetArcTan_Zero	; $002218
	move.w	d2,d4	; $00221A
	tst.w	d3	; $00221C
	bpl.s	loc_002222	; $00221E
	neg.w	d3	; $002220
loc_002222:
	tst.w	d4	; $002222
	bpl.s	loc_002228	; $002224
	neg.w	d4	; $002226
loc_002228:
	cmp.w	d3,d4	; $002228
	bcc.s	loc_002238	; $00222A
	lsl.l	#8,d4	; $00222C
	divu.w	d3,d4	; $00222E
	moveq	#$0,d0	; $002230
	move.b	ArcTanTable(pc,d4.w),d0	; $002232
	bra.s	loc_002242	; $002236
loc_002238:
	lsl.l	#8,d3	; $002238
	divu.w	d4,d3	; $00223A
	moveq	#$40,d0	; $00223C
	sub.b	ArcTanTable(pc,d3.w),d0	; $00223E
loc_002242:
	tst.w	d1	; $002242
	bpl.s	loc_00224C	; $002244
	neg.w	d0	; $002246
	addi.w	#$80,d0	; $002248
loc_00224C:
	tst.w	d2	; $00224C
	bpl.s	loc_002256	; $00224E
	neg.w	d0	; $002250
	addi.w	#$100,d0	; $002252
loc_002256:
	movem.l	(a7)+,d3/d4	; $002256
	rts	; $00225A
GetArcTan_Zero:
	move.w	#$40,d0	; $00225C
	movem.l	(a7)+,d3/d4	; $002260
	rts	; $002264
ArcTanTable:
	dc.b $00,$00,$00,$00,$01,$01	; $002266 data
loc_00226C:
	btst	d0,d1	; $00226C
	btst	d0,d1	; $00226E
	dc.b $02,$02,$02,$02,$02,$02,$03,$03,$03,$03,$03,$03,$03,$04,$04,$04	; $002270 data
	dc.b $04,$04,$04,$05,$05,$05,$05,$05,$05,$06,$06,$06,$06,$06,$06,$06	; $002280 data
	dc.b $07,$07,$07,$07,$07,$07,$08,$08,$08,$08,$08,$08,$08,$09,$09,$09	; $002290 data
	dc.b $09,$09,$09,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B	; $0022A0 data
	dc.b $0B,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0E	; $0022B0 data
	dc.b $0E,$0E,$0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$10	; $0022C0 data
	dc.b $10,$10,$10,$10,$11,$11,$11,$11,$11,$11,$11,$11,$12,$12,$12,$12	; $0022D0 data
	dc.b $12,$12,$12,$13,$13,$13,$13,$13,$13,$13,$13,$14,$14,$14,$14,$14	; $0022E0 data
	dc.b $14,$14,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$16	; $0022F0 data
	dc.b $16,$16,$16,$16,$17,$17,$17,$17,$17,$17,$17,$17,$17,$18,$18,$18	; $002300 data
	dc.b $18,$18,$18,$18,$18,$18,$19,$19,$19,$19,$19,$19,$19,$19,$19,$19	; $002310 data
	dc.b $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B	; $002320 data
	dc.b $1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D	; $002330 data
	dc.b $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1E,$1E,$1E,$1E	; $002340 data
	dc.b $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F	; $002350 data
	dc.b $20,$20,$20,$20,$20,$20,$20,$00	; $002360 data
AnPal_Load:
	bsr.w	SuperSonic_PalCycle	; $002368
	moveq	#$0,d2	; $00236C
	moveq	#$0,d0	; $00236E
	move.w	(CURRENT_ZONE).w,d0	; $002370
	ror.b	#1,d0	; $002374
	lsr.w	#6,d0	; $002376
	move.w	OffsAnPal(pc,d0.w),d0	; $002378
	jmp	OffsAnPal(pc,d0.w)	; $00237C
	rts	; $002380
OffsAnPal:
	dc.w AnPal_AIZ1-OffsAnPal	; $002382
	dc.w AnPal_AIZ2-OffsAnPal	; $002384
	dc.w AnPal_HCZ1-OffsAnPal	; $002386
	dc.w AnPal_HCZ2-OffsAnPal	; $002388
	dc.w AnPal_None-OffsAnPal	; $00238A
	dc.w AnPal_None-OffsAnPal	; $00238C
	dc.w AnPal_CNZ-OffsAnPal	; $00238E
	dc.w AnPal_CNZ-OffsAnPal	; $002390
	dc.w AnPal_FBZ-OffsAnPal	; $002392
	dc.w AnPal_FBZ-OffsAnPal	; $002394
	dc.w AnPal_ICZ-OffsAnPal	; $002396
	dc.w AnPal_ICZ-OffsAnPal	; $002398
	dc.w AnPal_LBZ1-OffsAnPal	; $00239A
	dc.w AnPal_LBZ2-OffsAnPal	; $00239C
	dc.w AnPal_None-OffsAnPal	; $00239E
	dc.w AnPal_None-OffsAnPal	; $0023A0
	dc.w AnPal_None-OffsAnPal	; $0023A2
	dc.w AnPal_None-OffsAnPal	; $0023A4
	dc.w AnPal_LRZ1-OffsAnPal	; $0023A6
	dc.w AnPal_LRZ2-OffsAnPal	; $0023A8
	dc.w AnPal_None-OffsAnPal	; $0023AA
	dc.w AnPal_None-OffsAnPal	; $0023AC
	dc.w AnPal_None-OffsAnPal	; $0023AE
	dc.w AnPal_None-OffsAnPal	; $0023B0
	dc.w AnPal_None-OffsAnPal	; $0023B2
	dc.w AnPal_None-OffsAnPal	; $0023B4
	dc.w AnPal_None-OffsAnPal	; $0023B6
	dc.w AnPal_None-OffsAnPal	; $0023B8
	dc.w AnPal_None-OffsAnPal	; $0023BA
	dc.w AnPal_None-OffsAnPal	; $0023BC
	dc.w AnPal_BPZ-OffsAnPal	; $0023BE
	dc.w AnPal_BPZ-OffsAnPal	; $0023C0
	dc.w AnPal_None-OffsAnPal	; $0023C2
	dc.w AnPal_None-OffsAnPal	; $0023C4
	dc.w AnPal_CGZ-OffsAnPal	; $0023C6
	dc.w AnPal_CGZ-OffsAnPal	; $0023C8
	dc.w AnPal_EMZ-OffsAnPal	; $0023CA
	dc.w AnPal_EMZ-OffsAnPal	; $0023CC
	dc.w AnPal_None-OffsAnPal	; $0023CE
	dc.w AnPal_None-OffsAnPal	; $0023D0
	dc.w AnPal_None-OffsAnPal	; $0023D2
	dc.w AnPal_None-OffsAnPal	; $0023D4
	dc.w AnPal_None-OffsAnPal	; $0023D6
	dc.w AnPal_None-OffsAnPal	; $0023D8
	dc.w AnPal_None-OffsAnPal	; $0023DA
	dc.w AnPal_None-OffsAnPal	; $0023DC
	dc.w AnPal_None-OffsAnPal	; $0023DE
	dc.w AnPal_None-OffsAnPal	; $0023E0
AnPal_None:
	rts	; $0023E2
AnPal_AIZ1:
	move.b	(AIZ1_PALETTE_CYCLE_FLAG).w,d0	; $0023E4
	bne.s	loc_002444	; $0023E8
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $0023EA
	bpl.s	locret_002442	; $0023EE
	move.w	#$7,(PALETTE_CYCLE_COUNTER1).w	; $0023F0
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $0023F6
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $0023FA
	andi.w	#$18,d0	; $0023FE
	lea	(AnPal_PalAIZ1_1).l,a0	; $002402
	move.l	$0(a0,d0.w),($FFFFFC56).w	; $002408
	move.l	$4(a0,d0.w),($FFFFFC5A).w	; $00240E
	tst.b	(PALETTE_CYCLE_COUNTERS).w	; $002414
	bne.s	locret_002442	; $002418
	move.w	($FFFFF652).w,d0	; $00241A
	addq.w	#6,($FFFFF652).w	; $00241E
	cmpi.w	#$30,($FFFFF652).w	; $002422
	bcs.s	loc_002430	; $002428
	move.w	#$0,($FFFFF652).w	; $00242A
loc_002430:
	lea	(AnPal_PalAIZ1_2).l,a0	; $002430
	move.l	$0(a0,d0.w),($FFFFFC78).w	; $002436
	move.w	$4(a0,d0.w),($FFFFFC7C).w	; $00243C
locret_002442:
	rts	; $002442
loc_002444:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $002444
	bpl.s	locret_0024A0	; $002448
	move.w	#$9,(PALETTE_CYCLE_COUNTER1).w	; $00244A
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $002450
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $002454
	cmpi.w	#$50,(PALETTE_CYCLE_COUNTER0).w	; $002458
	bcs.s	loc_002466	; $00245E
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $002460
loc_002466:
	lea	(AnPal_PalAIZ1_3).l,a0	; $002466
	move.l	$0(a0,d0.w),($FFFFFC64).w	; $00246C
	move.l	$4(a0,d0.w),($FFFFFC68).w	; $002472
	move.w	($FFFFF652).w,d0	; $002478
	addq.w	#6,($FFFFF652).w	; $00247C
	cmpi.w	#$3C,($FFFFF652).w	; $002480
	bcs.s	loc_00248E	; $002486
	move.w	#$0,($FFFFF652).w	; $002488
loc_00248E:
	lea	(AnPal_PalAIZ1_4).l,a0	; $00248E
	move.l	$0(a0,d0.w),($FFFFFC7A).w	; $002494
	move.w	$4(a0,d0.w),($FFFFFC7E).w	; $00249A
locret_0024A0:
	rts	; $0024A0
AnPal_AIZ2:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $0024A2
	bpl.s	loc_00251C	; $0024A6
	move.w	#$5,(PALETTE_CYCLE_COUNTER1).w	; $0024A8
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $0024AE
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $0024B2
	andi.w	#$18,d0	; $0024B6
loc_0024BA:
	lea	(AnPal_PalAIZ2_1).l,a0	; $0024BA
	move.l	$0(a0,d0.w),($FFFFFC78).w	; $0024C0
	move.l	$4(a0,d0.w),($FFFFFC7C).w	; $0024C6
	move.w	($FFFFF652).w,d0	; $0024CC
	addq.w	#6,($FFFFF652).w	; $0024D0
	cmpi.w	#$30,($FFFFF652).w	; $0024D4
	bcs.s	loc_0024E2	; $0024DA
	move.w	#$0,($FFFFF652).w	; $0024DC
loc_0024E2:
	lea	(AnPal_PalAIZ2_2).l,a0	; $0024E2
	cmpi.w	#$3800,(CAMERA_X_POS).w	; $0024E8
	bcs.s	loc_0024F6	; $0024EE
	lea	(AnPal_PalAIZ2_3).l,a0	; $0024F0
loc_0024F6:
	move.w	$0(a0,d0.w),($FFFFFC48).w	; $0024F6
	move.w	$2(a0,d0.w),($FFFFFC50).w	; $0024FC
	move.w	$4(a0,d0.w),($FFFFFC76).w	; $002502
	move.w	#$A0E,($FFFFFC5C).w	; $002508
	cmpi.w	#$1C0,(CAMERA_X_POS).w	; $00250E
	bcc.s	loc_00251C	; $002514
	move.w	$4(a0,d0.w),($FFFFFC5C).w	; $002516
loc_00251C:
	subq.w	#1,($FFFFF658).w	; $00251C
	bpl.s	locret_002558	; $002520
	move.w	#$1,($FFFFF658).w	; $002522
	move.w	($FFFFF654).w,d0	; $002528
	addq.w	#2,($FFFFF654).w	; $00252C
	cmpi.w	#$34,($FFFFF654).w	; $002530
	bcs.s	loc_00253E	; $002536
	move.w	#$0,($FFFFF654).w	; $002538
loc_00253E:
	lea	(AnPal_PalAIZ2_4).l,a0	; $00253E
	cmpi.w	#$3800,(CAMERA_X_POS).w	; $002544
	bcs.s	loc_002552	; $00254A
	lea	(AnPal_PalAIZ2_5).l,a0	; $00254C
loc_002552:
	move.w	$0(a0,d0.w),($FFFFFC62).w	; $002552
locret_002558:
	rts	; $002558
AnPal_HCZ1:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $00255A
	bpl.s	locret_0025A6	; $00255E
	move.w	#$7,(PALETTE_CYCLE_COUNTER1).w	; $002560
	tst.b	(PALETTE_CYCLE_COUNTERS).w	; $002566
	beq.s	loc_002572	; $00256A
	move.w	#$0,(PALETTE_CYCLE_COUNTER1).w	; $00256C
loc_002572:
	lea	(AnPal_PalHCZ1).l,a0	; $002572
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $002578
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $00257C
	cmpi.w	#$20,(PALETTE_CYCLE_COUNTER0).w	; $002580
	bcs.s	loc_00258E	; $002586
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $002588
loc_00258E:
	move.l	$0(a0,d0.w),($FFFFFC46).w	; $00258E
	move.l	$4(a0,d0.w),($FFFFFC4A).w	; $002594
	move.l	$0(a0,d0.w),($FFFFF0C6).w	; $00259A
	move.l	$4(a0,d0.w),($FFFFF0CA).w	; $0025A0
locret_0025A6:
	rts	; $0025A6
AnPal_HCZ2:
	rts	; $0025A8
AnPal_CNZ:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $0025AA
	bpl.s	loc_0025F0	; $0025AE
	move.w	#$3,(PALETTE_CYCLE_COUNTER1).w	; $0025B0
	lea	(AnPal_PalCNZ_1).l,a0	; $0025B6
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $0025BC
	addq.w	#6,(PALETTE_CYCLE_COUNTER0).w	; $0025C0
	cmpi.w	#$60,(PALETTE_CYCLE_COUNTER0).w	; $0025C4
	bcs.s	loc_0025D2	; $0025CA
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $0025CC
loc_0025D2:
	move.l	$0(a0,d0.w),($FFFFFC72).w	; $0025D2
	move.w	$4(a0,d0.w),($FFFFFC76).w	; $0025D8
	lea	(AnPal_PalCNZ_2).l,a0	; $0025DE
	move.l	$0(a0,d0.w),($FFFFF0F2).w	; $0025E4
	move.w	$4(a0,d0.w),($FFFFF0F6).w	; $0025EA
loc_0025F0:
	lea	(AnPal_PalCNZ_3).l,a0	; $0025F0
	move.w	($FFFFF652).w,d0	; $0025F6
	addq.w	#6,($FFFFF652).w	; $0025FA
	cmpi.w	#$B4,($FFFFF652).w	; $0025FE
	bcs.s	loc_00260C	; $002604
	move.w	#$0,($FFFFF652).w	; $002606
loc_00260C:
	move.l	$0(a0,d0.w),($FFFFFC52).w	; $00260C
	move.w	$4(a0,d0.w),($FFFFFC56).w	; $002612
	lea	(AnPal_PalCNZ_4).l,a0	; $002618
	move.l	$0(a0,d0.w),($FFFFF0D2).w	; $00261E
	move.w	$4(a0,d0.w),($FFFFF0D6).w	; $002624
	subq.w	#1,($FFFFF658).w	; $00262A
	bpl.s	locret_002664	; $00262E
	move.w	#$2,($FFFFF658).w	; $002630
	lea	(AnPal_PalCNZ_5).l,a0	; $002636
	move.w	($FFFFF654).w,d0	; $00263C
	addq.w	#4,($FFFFF654).w	; $002640
	cmpi.w	#$40,($FFFFF654).w	; $002644
	bcs.s	loc_002652	; $00264A
	move.w	#$0,($FFFFF654).w	; $00264C
loc_002652:
	move.l	$0(a0,d0.w),($FFFFFC4E).w	; $002652
	lea	(AnPal_PalCNZ_5).l,a0	; $002658
	move.l	$0(a0,d0.w),($FFFFF0CE).w	; $00265E
locret_002664:
	rts	; $002664
AnPal_FBZ:
	rts	; $002666
AnPal_ICZ:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $002668
	bpl.s	loc_002696	; $00266C
	move.w	#$5,(PALETTE_CYCLE_COUNTER1).w	; $00266E
	lea	(AnPal_PalICZ_1).l,a0	; $002674
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $00267A
	addq.w	#4,(PALETTE_CYCLE_COUNTER0).w	; $00267E
	cmpi.w	#$40,(PALETTE_CYCLE_COUNTER0).w	; $002682
	bcs.s	loc_002690	; $002688
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $00268A
loc_002690:
	move.l	$0(a0,d0.w),($FFFFFC5C).w	; $002690
loc_002696:
	subq.w	#1,($FFFFF658).w	; $002696
	bpl.s	loc_0026CA	; $00269A
	move.w	#$9,($FFFFF658).w	; $00269C
	lea	(AnPal_PalICZ_2).l,a0	; $0026A2
	move.w	($FFFFF652).w,d0	; $0026A8
	addq.w	#4,($FFFFF652).w	; $0026AC
	cmpi.w	#$48,($FFFFF652).w	; $0026B0
	bcs.s	loc_0026BE	; $0026B6
	move.w	#$0,($FFFFF652).w	; $0026B8
loc_0026BE:
	tst.w	($FFFFEEE8).w	; $0026BE
	beq.s	loc_0026CA	; $0026C2
	move.l	$0(a0,d0.w),($FFFFFC7C).w	; $0026C4
loc_0026CA:
	subq.w	#1,($FFFFF65A).w	; $0026CA
	bpl.s	locret_002720	; $0026CE
	move.w	#$7,($FFFFF65A).w	; $0026D0
	lea	(AnPal_PalICZ_3).l,a0	; $0026D6
	move.w	($FFFFF654).w,d0	; $0026DC
	addq.w	#4,($FFFFF654).w	; $0026E0
	cmpi.w	#$18,($FFFFF654).w	; $0026E4
	bcs.s	loc_0026F2	; $0026EA
	move.w	#$0,($FFFFF654).w	; $0026EC
loc_0026F2:
	tst.w	($FFFFEEE8).w	; $0026F2
	beq.s	loc_0026FE	; $0026F6
	move.l	$0(a0,d0.w),($FFFFFC78).w	; $0026F8
loc_0026FE:
	lea	(AnPal_PalICZ_4).l,a0	; $0026FE
	move.w	($FFFFF656).w,d0	; $002704
	addq.w	#4,($FFFFF656).w	; $002708
	cmpi.w	#$40,($FFFFF656).w	; $00270C
	bcs.s	loc_00271A	; $002712
	move.w	#$0,($FFFFF656).w	; $002714
loc_00271A:
	move.l	$0(a0,d0.w),($FFFFFC58).w	; $00271A
locret_002720:
	rts	; $002720
AnPal_LBZ1:
	lea	(AnPal_PalLBZ1).l,a0	; $002722
	bra.s	loc_002730	; $002728
AnPal_LBZ2:
	lea	(AnPal_PalLBZ2).l,a0	; $00272A
loc_002730:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $002730
	bpl.s	locret_00275E	; $002734
	move.w	#$3,(PALETTE_CYCLE_COUNTER1).w	; $002736
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $00273C
	addq.w	#6,(PALETTE_CYCLE_COUNTER0).w	; $002740
	cmpi.w	#$12,(PALETTE_CYCLE_COUNTER0).w	; $002744
	bcs.s	loc_002752	; $00274A
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $00274C
loc_002752:
	move.l	$0(a0,d0.w),($FFFFFC50).w	; $002752
	move.w	$4(a0,d0.w),($FFFFFC54).w	; $002758
locret_00275E:
	rts	; $00275E
AnPal_LRZ1:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $002760
	bpl.s	locret_0027B6	; $002764
	move.w	#$F,(PALETTE_CYCLE_COUNTER1).w	; $002766
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $00276C
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $002770
	cmpi.w	#$80,(PALETTE_CYCLE_COUNTER0).w	; $002774
	bcs.s	loc_002782	; $00277A
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $00277C
loc_002782:
	lea	(AnPal_PalLRZ1_1).l,a0	; $002782
	move.l	$0(a0,d0.w),($FFFFFC42).w	; $002788
	move.l	$4(a0,d0.w),($FFFFFC46).w	; $00278E
	move.w	($FFFFF652).w,d0	; $002794
	addq.w	#4,($FFFFF652).w	; $002798
	cmpi.w	#$1C,($FFFFF652).w	; $00279C
	bcs.s	loc_0027AA	; $0027A2
	move.w	#$0,($FFFFF652).w	; $0027A4
loc_0027AA:
	lea	(AnPal_PalLRZ1_2).l,a0	; $0027AA
	move.l	$0(a0,d0.w),($FFFFFC62).w	; $0027B0
locret_0027B6:
	rts	; $0027B6
AnPal_LRZ2:
	rts	; $0027B8
AnPal_BPZ:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $0027BA
	bpl.s	loc_0027EE	; $0027BE
	move.w	#$7,(PALETTE_CYCLE_COUNTER1).w	; $0027C0
	lea	(AnPal_PalBPZ_1).l,a0	; $0027C6
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $0027CC
	addq.w	#6,(PALETTE_CYCLE_COUNTER0).w	; $0027D0
	cmpi.w	#$12,(PALETTE_CYCLE_COUNTER0).w	; $0027D4
	bcs.s	loc_0027E2	; $0027DA
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $0027DC
loc_0027E2:
	move.l	$0(a0,d0.w),($FFFFFC5A).w	; $0027E2
	move.w	$4(a0,d0.w),($FFFFFC5E).w	; $0027E8
loc_0027EE:
	subq.w	#1,($FFFFF658).w	; $0027EE
	bpl.s	locret_002822	; $0027F2
	move.w	#$11,($FFFFF658).w	; $0027F4
	lea	(AnPal_PalBPZ_2).l,a0	; $0027FA
	move.w	($FFFFF652).w,d0	; $002800
	addq.w	#6,($FFFFF652).w	; $002804
	cmpi.w	#$7E,($FFFFF652).w	; $002808
	bcs.s	loc_002816	; $00280E
	move.w	#$0,($FFFFF652).w	; $002810
loc_002816:
	move.l	$0(a0,d0.w),($FFFFFC64).w	; $002816
	move.w	$4(a0,d0.w),($FFFFFC68).w	; $00281C
locret_002822:
	rts	; $002822
AnPal_CGZ:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $002824
	bpl.s	locret_002858	; $002828
	move.w	#$9,(PALETTE_CYCLE_COUNTER1).w	; $00282A
	lea	(AnPal_PalCGZ).l,a0	; $002830
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $002836
	addq.w	#8,(PALETTE_CYCLE_COUNTER0).w	; $00283A
	cmpi.w	#$50,(PALETTE_CYCLE_COUNTER0).w	; $00283E
	bcs.s	loc_00284C	; $002844
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $002846
loc_00284C:
	move.l	$0(a0,d0.w),($FFFFFC44).w	; $00284C
	move.l	$4(a0,d0.w),($FFFFFC48).w	; $002852
locret_002858:
	rts	; $002858
AnPal_EMZ:
	subq.w	#1,(PALETTE_CYCLE_COUNTER1).w	; $00285A
	bpl.s	loc_002888	; $00285E
	move.w	#$7,(PALETTE_CYCLE_COUNTER1).w	; $002860
	lea	(AnPal_PalEMZ_1).l,a0	; $002866
	move.w	(PALETTE_CYCLE_COUNTER0).w,d0	; $00286C
	addq.w	#2,(PALETTE_CYCLE_COUNTER0).w	; $002870
	cmpi.w	#$3C,(PALETTE_CYCLE_COUNTER0).w	; $002874
	bcs.s	loc_002882	; $00287A
	move.w	#$0,(PALETTE_CYCLE_COUNTER0).w	; $00287C
loc_002882:
	move.w	$4(a0,d0.w),($FFFFFC5C).w	; $002882
loc_002888:
	subq.w	#1,($FFFFF658).w	; $002888
	bpl.s	locret_0028B6	; $00288C
	move.w	#$1F,($FFFFF658).w	; $00288E
	lea	(AnPal_PalEMZ_2).l,a0	; $002894
	move.w	($FFFFF652).w,d0	; $00289A
	addq.w	#4,($FFFFF652).w	; $00289E
	cmpi.w	#$34,($FFFFF652).w	; $0028A2
	bcs.s	loc_0028B0	; $0028A8
	move.w	#$0,($FFFFF652).w	; $0028AA
loc_0028B0:
	move.l	$0(a0,d0.w),($FFFFFC72).w	; $0028B0
locret_0028B6:
	rts	; $0028B6
AnPal_PalAIZ1_1:
	dc.b $0E,$E8,$0E,$E2,$0E,$A4,$0E,$64,$0E,$E2,$0E,$A4,$0E,$64,$0E,$E8	; $0028B8 data
	dc.b $0E,$A4,$0E,$64,$0E,$E8,$0E,$E2,$0E,$64,$0E,$E8,$0E,$E2,$0E,$A4	; $0028C8 data
AnPal_PalAIZ1_3:
	dc.b $0E,$EC,$0E,$EE,$0E,$E8,$0E,$40,$0E,$EC,$0E,$E8,$0E,$E8,$0E,$EE	; $0028D8 data
	dc.b $0E,$EA,$0E,$86,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$40,$0E,$E8,$0E,$86	; $0028E8 data
	dc.b $0E,$E6,$0E,$EE,$0E,$E8,$0E,$40,$0E,$EA,$0E,$E8,$0E,$E8,$0E,$EE	; $0028F8 data
	dc.b $0E,$E8,$0E,$86,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$40,$0E,$E8,$0E,$86	; $002908 data
	dc.b $0E,$E6,$0E,$EE,$0E,$E8,$0E,$40,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$EE	; $002918 data
	dc.b $0E,$EA,$0E,$86,$0E,$E8,$0E,$E8,$0E,$EC,$0E,$40,$0E,$E8,$0E,$86	; $002928 data
	dc.b $0E,$EC,$0E,$EE,$0E,$E8,$0E,$40,$0E,$EC,$0E,$E8,$0E,$E8,$0E,$EE	; $002938 data
	dc.b $0E,$EC,$0E,$86,$0E,$E8,$0E,$E8,$0E,$EC,$0E,$40,$0E,$E8,$0E,$86	; $002948 data
AnPal_PalAIZ1_4:
	dc.b $0C,$EC,$0C,$EE,$0E,$EE,$0C,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE	; $002958 data
	dc.b $0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE	; $002968 data
	dc.b $0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$EE,$0E,$E8,$0E,$EE,$0E,$EE	; $002978 data
	dc.b $0E,$E8,$0E,$E8,$0E,$EE,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8	; $002988 data
	dc.b $0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8,$0E,$E8	; $002998 data
	dc.b $0E,$E8,$0A,$EC,$0E,$E8,$0A,$EC,$0C,$EC,$0A,$EC,$0C,$EC,$0C,$EC	; $0029A8 data
AnPal_PalAIZ1_2:
	dc.b $0E,$A4,$0E,$60,$0E,$E2,$0E,$A4,$0E,$E8,$0E,$A4,$0E,$60,$0E,$E8	; $0029B8 data
	dc.b $0E,$EE,$0E,$60,$0E,$E2,$0E,$E2,$0E,$E8,$0E,$A4,$0E,$A4,$0E,$E2	; $0029C8 data
	dc.b $0E,$60,$0E,$60,$0E,$E2,$0E,$60,$0E,$EE,$0E,$E2,$0E,$60,$0E,$E8	; $0029D8 data
AnPal_PalAIZ2_1:
	dc.b $0E,$E8,$0E,$E2,$0E,$C4,$0E,$A4,$0E,$E2,$0E,$C4,$0E,$A4,$0E,$E8	; $0029E8 data
	dc.b $0E,$C4,$0E,$A4,$0E,$E8,$0E,$E2,$0E,$A4,$0E,$E8,$0E,$E2,$0E,$C4	; $0029F8 data
AnPal_PalAIZ2_2:
	dc.b $00,$24,$00,$44,$00,$8E,$00,$26,$00,$46,$00,$AE,$00,$24,$00,$48	; $002A08 data
	dc.b $00,$8E,$00,$26,$00,$4A,$00,$AE,$00,$24,$00,$4C,$00,$8E,$00,$26	; $002A18 data
	dc.b $00,$4A,$00,$AE,$00,$24,$00,$48,$00,$8E,$00,$24,$00,$46,$00,$8E	; $002A28 data
AnPal_PalAIZ2_3:
	dc.b $00,$24,$00,$44,$00,$0C,$00,$26,$00,$46,$00,$0E,$00,$24,$00,$48	; $002A38 data
	dc.b $00,$0C,$00,$26,$00,$4A,$00,$0E,$00,$24,$00,$4C,$00,$0C,$00,$26	; $002A48 data
	dc.b $00,$4A,$00,$0E,$00,$24,$00,$48,$00,$0C,$00,$24,$00,$46,$00,$0C	; $002A58 data
AnPal_PalAIZ2_4:
	dc.b $00,$6E,$00,$6E,$00,$6E,$00,$6E,$02,$8E,$04,$AE,$06,$AE,$08,$CE	; $002A68 data
	dc.b $08,$EE,$0A,$EE,$0A,$EE,$0A,$EE,$0A,$EE,$0A,$EE,$08,$EE,$08,$EE	; $002A78 data
	dc.b $08,$EE,$08,$EE,$08,$CE,$08,$CE,$08,$CE,$06,$AE,$06,$AE,$04,$AE	; $002A88 data
	dc.b $04,$AE,$02,$8E	; $002A98 data
AnPal_PalAIZ2_5:
	dc.b $00,$0C,$00,$0C,$00,$0C,$00,$0C,$00,$2C,$00,$0E,$00,$2E,$00,$4E	; $002A9C data
	dc.b $00,$6E,$00,$8E,$00,$8E,$00,$8E,$00,$8E,$00,$8E,$00,$6E,$00,$4E	; $002AAC data
	dc.b $00,$4E,$00,$4E,$00,$2E,$00,$2E,$00,$2E,$00,$0E,$00,$0E,$00,$2C	; $002ABC data
	dc.b $00,$2C,$00,$2C	; $002ACC data
AnPal_PalHCZ1:
	dc.b $0E,$C8,$0E,$C0,$0E,$A0,$0E,$80,$0E,$C0,$0E,$A0,$0E,$80,$0E,$C8	; $002AD0 data
	dc.b $0E,$A0,$0E,$80,$0E,$C8,$0E,$C0,$0E,$80,$0E,$C8,$0E,$C0,$0E,$A0	; $002AE0 data
AnPal_PalCNZ_1:
	dc.b $00,$00,$00,$66,$00,$EE,$00,$22,$00,$44,$00,$CC,$00,$44,$00,$22	; $002AF0 data
	dc.b $00,$AA,$00,$66,$00,$00,$00,$88,$00,$88,$00,$00,$00,$66,$00,$AA	; $002B00 data
	dc.b $00,$22,$00,$44,$00,$CC,$00,$44,$00,$22,$00,$EE,$00,$66,$00,$00	; $002B10 data
	dc.b $00,$EE,$00,$88,$00,$00,$00,$CC,$00,$AA,$00,$22,$00,$AA,$00,$CC	; $002B20 data
	dc.b $00,$44,$00,$88,$00,$EE,$00,$66,$00,$66,$00,$EE,$00,$88,$00,$44	; $002B30 data
	dc.b $00,$CC,$00,$AA,$00,$22,$00,$AA,$00,$CC,$00,$00,$00,$88,$00,$EE	; $002B40 data
AnPal_PalCNZ_3:
	dc.b $0E,$20,$00,$8A,$0C,$0E,$0C,$42,$00,$6C,$0E,$0E,$0A,$64,$00,$4C	; $002B50 data
	dc.b $0E,$0C,$08,$84,$00,$2E,$0E,$0A,$06,$A6,$00,$0E,$0E,$08,$04,$C6	; $002B60 data
	dc.b $02,$0E,$0E,$06,$02,$E8,$04,$0E,$0E,$04,$00,$E8,$06,$0E,$0E,$02	; $002B70 data
	dc.b $00,$C8,$08,$0E,$0E,$00,$00,$AA,$0A,$0E,$0E,$00,$00,$8A,$0C,$0E	; $002B80 data
	dc.b $0E,$20,$00,$6C,$0E,$0E,$0C,$42,$00,$4C,$0E,$0C,$0A,$64,$00,$2E	; $002B90 data
	dc.b $0E,$0A,$08,$84,$00,$0E,$0E,$08,$06,$A6,$02,$0E,$0E,$06,$04,$C6	; $002BA0 data
	dc.b $04,$0E,$0E,$04,$02,$E8,$06,$0E,$0E,$02,$00,$E8,$08,$0E,$0E,$00	; $002BB0 data
	dc.b $00,$C8,$0A,$0E,$0E,$00,$00,$AA,$0C,$0E,$0E,$20,$00,$8A,$0E,$0E	; $002BC0 data
	dc.b $0C,$42,$00,$6C,$0E,$0C,$0A,$64,$00,$4C,$0E,$0A,$08,$84,$00,$2E	; $002BD0 data
	dc.b $0E,$08,$06,$A6,$00,$0E,$0E,$06,$04,$C6,$02,$0E,$0E,$04,$02,$E8	; $002BE0 data
	dc.b $04,$0E,$0E,$02,$00,$E8,$06,$0E,$0E,$00,$00,$C8,$08,$0E,$0E,$00	; $002BF0 data
	dc.b $00,$AA,$0A,$0E	; $002C00 data
AnPal_PalCNZ_5:
	dc.b $02,$E0,$0E,$CE,$04,$E2,$0E,$AC,$06,$E4,$0E,$8A,$08,$E6,$0E,$68	; $002C04 data
	dc.b $0A,$E8,$0E,$46,$0C,$EA,$0E,$24,$0E,$EC,$0E,$02,$0E,$EE,$0E,$00	; $002C14 data
	dc.b $0E,$EC,$0E,$02,$0C,$EA,$0E,$24,$0A,$E8,$0E,$46,$08,$E6,$0E,$68	; $002C24 data
	dc.b $06,$E4,$0E,$8A,$04,$E2,$0E,$AC,$02,$E0,$0E,$CE,$00,$E0,$0E,$EE	; $002C34 data
AnPal_PalCNZ_2:
	dc.b $08,$00,$08,$00,$08,$86,$08,$00,$08,$00,$08,$64,$08,$00,$08,$00	; $002C44 data
	dc.b $08,$42,$08,$00,$08,$00,$08,$20,$08,$20,$08,$00,$08,$00,$08,$42	; $002C54 data
	dc.b $08,$00,$08,$00,$08,$64,$08,$00,$08,$00,$08,$86,$08,$00,$08,$00	; $002C64 data
	dc.b $08,$86,$08,$20,$08,$00,$08,$64,$08,$42,$08,$00,$08,$42,$08,$64	; $002C74 data
	dc.b $08,$00,$08,$20,$08,$86,$08,$00,$08,$00,$08,$86,$08,$20,$08,$00	; $002C84 data
	dc.b $08,$64,$08,$42,$08,$00,$08,$42,$08,$64,$08,$00,$08,$20,$08,$86	; $002C94 data
AnPal_PalCNZ_4:
	dc.b $0E,$20,$0E,$8A,$0E,$0A,$0E,$42,$0E,$6A,$0E,$0A,$0E,$64,$0E,$4A	; $002CA4 data
	dc.b $0E,$0A,$0E,$84,$0E,$2A,$0E,$0A,$0E,$A6,$0E,$0A,$0E,$08,$0E,$C6	; $002CB4 data
	dc.b $0E,$0A,$0E,$06,$0E,$E8,$0E,$0A,$0E,$04,$0E,$E8,$0E,$0A,$0E,$02	; $002CC4 data
	dc.b $0E,$C8,$0E,$0A,$0E,$00,$0E,$AA,$0E,$0A,$0E,$00,$0E,$8A,$0E,$0A	; $002CD4 data
	dc.b $0E,$20,$0E,$6A,$0E,$0A,$0C,$42,$0E,$4A,$0E,$0A,$0E,$64,$0E,$2A	; $002CE4 data
	dc.b $0E,$0A,$0E,$84,$0E,$0A,$0E,$08,$0E,$A6,$0E,$0A,$0E,$06,$0E,$C6	; $002CF4 data
	dc.b $0E,$0A,$0E,$04,$0E,$E8,$0E,$0A,$0E,$02,$0E,$E8,$0E,$0A,$0E,$00	; $002D04 data
	dc.b $0E,$C8,$0E,$0A,$0E,$00,$0E,$AA,$0E,$0A,$0E,$20,$0E,$8A,$0E,$0A	; $002D14 data
	dc.b $0E,$42,$0E,$6A,$0E,$0A,$0E,$64,$0E,$4A,$0E,$0A,$0E,$84,$0E,$2A	; $002D24 data
	dc.b $0E,$08,$0E,$A6,$0E,$0A,$0E,$06,$0E,$C6,$0E,$0A,$0E,$04,$0E,$E8	; $002D34 data
	dc.b $0E,$0A,$0E,$02,$0E,$E8,$0E,$0A,$0E,$00,$0E,$C8,$0E,$0A,$0E,$00	; $002D44 data
	dc.b $0E,$AA,$0E,$0A,$08,$40,$0E,$CA,$08,$62,$0E,$AA,$08,$84,$0E,$88	; $002D54 data
	dc.b $08,$A6,$0E,$66,$0A,$E8,$0E,$44,$0C,$EA,$0E,$22,$0E,$EC,$0E,$00	; $002D64 data
	dc.b $0E,$EC,$0E,$00,$0E,$EC,$0E,$00,$0C,$EA,$0E,$22,$0A,$E8,$0E,$44	; $002D74 data
	dc.b $08,$A6,$0E,$66,$08,$84,$0E,$88,$08,$62,$0E,$AA,$08,$40,$0E,$CA	; $002D84 data
	dc.b $08,$22,$0E,$CA	; $002D94 data
AnPal_PalICZ_1:
	dc.b $0E,$62,$0E,$20,$0E,$44,$0E,$20,$0E,$44,$0E,$00,$0E,$42,$0E,$00	; $002D98 data
	dc.b $0E,$62,$0C,$00,$0E,$82,$0A,$00,$0E,$A2,$0C,$00,$0E,$C0,$0E,$00	; $002DA8 data
	dc.b $0E,$E0,$0E,$20,$0E,$E4,$0E,$00,$0E,$E4,$0C,$00,$0E,$E4,$0A,$00	; $002DB8 data
	dc.b $0E,$E0,$08,$00,$0E,$C2,$0A,$00,$0E,$A2,$0C,$00,$0E,$82,$0E,$20	; $002DC8 data
AnPal_PalICZ_2:
	dc.b $0E,$06,$0E,$08,$0E,$04,$0E,$06,$0C,$04,$0E,$04,$0C,$02,$0C,$04	; $002DD8 data
	dc.b $0A,$02,$0C,$02,$0A,$00,$0A,$02,$08,$00,$0A,$00,$06,$00,$08,$00	; $002DE8 data
	dc.b $06,$00,$08,$00,$06,$00,$08,$00,$06,$00,$08,$00,$08,$00,$0A,$00	; $002DF8 data
	dc.b $0A,$00,$0A,$02,$0A,$02,$0C,$02,$0C,$02,$0C,$04,$0C,$04,$0E,$04	; $002E08 data
	dc.b $0E,$04,$0E,$06,$0E,$06,$0E,$08	; $002E18 data
AnPal_PalICZ_3:
	dc.b $08,$40,$0E,$EA,$08,$60,$0E,$E0,$0A,$80,$0E,$C0,$0E,$C0,$0A,$80	; $002E20 data
	dc.b $0A,$80,$0E,$C0,$08,$60,$0E,$E0	; $002E30 data
AnPal_PalICZ_4:
	dc.b $00,$E8,$0C,$EC,$00,$C8,$0A,$EA,$00,$C8,$0A,$EA,$00,$A6,$06,$E8	; $002E38 data
	dc.b $00,$A6,$06,$E8,$00,$84,$00,$E8,$00,$84,$00,$E8,$00,$82,$00,$C8	; $002E48 data
	dc.b $00,$64,$00,$A6,$00,$64,$00,$A6,$00,$82,$00,$C8,$00,$84,$00,$E8	; $002E58 data
	dc.b $00,$A6,$06,$E8,$00,$C8,$0A,$EA,$00,$E8,$0C,$EC,$00,$E8,$0C,$EC	; $002E68 data
AnPal_PalLBZ1:
	dc.b $08,$E0,$00,$C0,$00,$80,$00,$C0,$00,$80,$08,$E0,$00,$80,$08,$E0	; $002E78 data
	dc.b $00,$C0	; $002E88 data
AnPal_PalLBZ2:
	dc.b $0E,$EA,$0E,$A4,$0C,$62,$0E,$A4,$0C,$62,$0E,$EA,$0C,$62,$0E,$EA	; $002E8A data
	dc.b $0E,$A4	; $002E9A data
AnPal_PalLRZ1_1:
	dc.b $00,$EE,$00,$AE,$00,$6E,$00,$0E,$00,$AE,$00,$6E,$00,$0E,$00,$EE	; $002E9C data
	dc.b $00,$6E,$00,$0E,$00,$EE,$02,$CE,$00,$2E,$08,$EE,$04,$EE,$00,$6E	; $002EAC data
	dc.b $0A,$EE,$06,$EE,$00,$8E,$00,$4E,$04,$EE,$00,$6E,$00,$2E,$08,$EE	; $002EBC data
	dc.b $00,$6E,$00,$0E,$00,$EE,$02,$CE,$00,$0E,$00,$EE,$02,$CE,$00,$6E	; $002ECC data
	dc.b $00,$EE,$00,$AE,$00,$6E,$00,$0E,$00,$8E,$00,$4E,$00,$0C,$00,$CE	; $002EDC data
	dc.b $00,$2E,$00,$0A,$00,$AC,$00,$6E,$00,$08,$00,$8E,$00,$4C,$00,$0C	; $002EEC data
	dc.b $00,$AC,$00,$6E,$00,$2E,$00,$0A,$00,$8E,$00,$4E,$00,$0C,$00,$CE	; $002EFC data
	dc.b $00,$6E,$00,$0E,$00,$EE,$00,$AE,$00,$0E,$00,$EE,$00,$AE,$00,$6E	; $002F0C data
AnPal_PalLRZ1_2:
	dc.b $02,$24,$02,$24,$02,$24,$04,$24,$02,$24,$04,$26,$04,$26,$02,$24	; $002F1C data
	dc.b $04,$24,$02,$24,$02,$24,$02,$24,$02,$24,$02,$24,$02,$24,$04,$22	; $002F2C data
	dc.b $04,$22,$04,$22	; $002F3C data
AnPal_PalBPZ_1:
	dc.b $00,$EE,$00,$AE,$00,$6C,$00,$AE,$00,$6E,$00,$EE,$00,$6E,$00,$EE	; $002F40 data
	dc.b $00,$AE	; $002F50 data
AnPal_PalBPZ_2:
	dc.b $0E,$E0,$0E,$0E,$00,$EE,$0E,$A0,$0A,$0E,$00,$EA,$0E,$60,$06,$0E	; $002F52 data
	dc.b $00,$E6,$0E,$20,$02,$0E,$00,$E2,$0E,$02,$00,$2E,$02,$E0,$0E,$06	; $002F62 data
	dc.b $00,$6E,$06,$E0,$0E,$0A,$00,$AE,$0A,$E0,$0E,$0E,$00,$EE,$0E,$E0	; $002F72 data
	dc.b $0A,$0E,$00,$EA,$0E,$A0,$06,$0E,$00,$E6,$0E,$60,$02,$0E,$00,$E2	; $002F82 data
	dc.b $0E,$20,$00,$2E,$02,$E0,$0E,$02,$00,$6E,$06,$E0,$0E,$06,$00,$AE	; $002F92 data
	dc.b $0A,$E0,$0E,$0A,$00,$EE,$0E,$E0,$0E,$0E,$00,$EA,$0E,$A0,$0A,$0E	; $002FA2 data
	dc.b $00,$E6,$0E,$60,$06,$0E,$00,$E2,$0E,$20,$02,$0E,$02,$E0,$0E,$02	; $002FB2 data
	dc.b $00,$2E,$06,$E0,$0E,$06,$00,$6E,$0A,$E0,$0E,$0A,$00,$AE	; $002FC2 data
AnPal_PalCGZ:
	dc.b $00,$0E,$00,$08,$00,$04,$0E,$EE,$00,$0C,$00,$06,$00,$02,$0C,$CE	; $002FD0 data
	dc.b $00,$0A,$00,$04,$00,$00,$0A,$AE,$00,$08,$00,$02,$00,$00,$08,$8E	; $002FE0 data
	dc.b $00,$06,$00,$00,$00,$00,$06,$6E,$00,$04,$00,$00,$00,$00,$04,$4E	; $002FF0 data
	dc.b $00,$06,$00,$00,$00,$00,$06,$6E,$00,$08,$00,$02,$00,$00,$08,$8E	; $003000 data
	dc.b $00,$0A,$00,$04,$00,$02,$0A,$AE,$00,$0C,$00,$06,$00,$04,$0C,$CE	; $003010 data
AnPal_PalEMZ_1:
	dc.b $00,$06,$00,$08,$00,$0A,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0E	; $003020 data
	dc.b $00,$0C,$00,$0A,$00,$08,$00,$06,$00,$06,$00,$06,$00,$06,$00,$08	; $003030 data
	dc.b $00,$0A,$00,$0C,$00,$0E,$00,$0E,$00,$0E,$00,$0C,$00,$0A,$00,$08	; $003040 data
	dc.b $00,$06,$00,$08,$00,$0A,$00,$0A,$00,$0A,$00,$08	; $003050 data
AnPal_PalEMZ_2:
	dc.b $00,$00,$00,$0E,$00,$02,$00,$0C,$00,$04,$00,$0A,$00,$06,$00,$08	; $00305C data
	dc.b $00,$08,$00,$06,$00,$0A,$00,$04,$00,$0C,$00,$02,$00,$0E,$00,$00	; $00306C data
	dc.b $00,$0C,$00,$02,$00,$0A,$00,$04,$00,$08,$00,$06,$00,$06,$00,$08	; $00307C data
	dc.b $00,$04,$00,$0A,$00,$02,$00,$0C	; $00308C data
SuperSonic_PalCycle:
	move.b	(SUPER_PALETTE_STATUS).w,d0	; $003094
	beq.s	locret_003108	; $003098
	bmi.w	SuperSonic_PalCycle_Normal	; $00309A
	subq.b	#1,d0	; $00309E
	bne.s	SuperSonic_PalCycle_Revert	; $0030A0
	subq.b	#1,(PALETTE_TIMER).w	; $0030A2
	bpl.s	locret_003108	; $0030A6
	move.b	#$1,(PALETTE_TIMER).w	; $0030A8
	lea	(PalCycle_SuperSonic).l,a0	; $0030AE
	move.w	(PALETTE_FRAME).w,d0	; $0030B4
	addq.w	#6,(PALETTE_FRAME).w	; $0030B8
	cmpi.w	#$24,(PALETTE_FRAME).w	; $0030BC
	bcs.s	SuperSonic_PalCycle_SonicApply	; $0030C2
	move.b	#$FF,(SUPER_PALETTE_STATUS).w	; $0030C4
	move.b	#$0,($FFFFB02E).w	; $0030CA
SuperSonic_PalCycle_SonicApply:
	lea	($FFFFFC04).w,a1	; $0030D0
	move.l	$0(a0,d0.w),(a1)+	; $0030D4
	move.w	$4(a0,d0.w),(a1)	; $0030D8
	tst.b	(WATER_FLAG).w	; $0030DC
	beq.s	locret_003108	; $0030E0
	lea	(PalCycle_SuperSonicUnderwaterAIZICZ).l,a0	; $0030E2
	tst.b	(CURRENT_ZONE).w	; $0030E8
	beq.s	SuperSonic_PalCycle_ApplyUnderwater	; $0030EC
	cmpi.b	#$5,(CURRENT_ZONE).w	; $0030EE
	beq.s	SuperSonic_PalCycle_ApplyUnderwater	; $0030F4
	lea	(PalCycle_SuperSonicUnderwaterHCZCNZLBZ).l,a0	; $0030F6
SuperSonic_PalCycle_ApplyUnderwater:
	lea	($FFFFF084).w,a1	; $0030FC
	move.l	$0(a0,d0.w),(a1)+	; $003100
	move.w	$4(a0,d0.w),(a1)	; $003104
locret_003108:
	rts	; $003108
SuperSonic_PalCycle_Revert:
	subq.b	#1,(PALETTE_TIMER).w	; $00310A
	bpl.s	locret_003108	; $00310E
	move.b	#$3,(PALETTE_TIMER).w	; $003110
	lea	(PalCycle_SuperSonic).l,a0	; $003116
	move.w	(PALETTE_FRAME).w,d0	; $00311C
	subq.w	#6,(PALETTE_FRAME).w	; $003120
	bcc.s	loc_003132	; $003124
	move.b	#$0,(PALETTE_FRAME).w	; $003126
	move.b	#$0,(SUPER_PALETTE_STATUS).w	; $00312C
loc_003132:
	bra.s	SuperSonic_PalCycle_SonicApply	; $003132
SuperSonic_PalCycle_Normal:
	subq.b	#1,(PALETTE_TIMER).w	; $003134
	bpl.s	locret_003108	; $003138
	move.b	#$6,(PALETTE_TIMER).w	; $00313A
	lea	(PalCycle_SuperSonic).l,a0	; $003140
	move.w	(PALETTE_FRAME).w,d0	; $003146
	addq.w	#6,(PALETTE_FRAME).w	; $00314A
	cmpi.w	#$36,(PALETTE_FRAME).w	; $00314E
	bcs.s	loc_00315C	; $003154
	move.w	#$24,(PALETTE_FRAME).w	; $003156
loc_00315C:
	bra.w	SuperSonic_PalCycle_SonicApply	; $00315C
PalCycle_SuperSonic:
	dc.b $0E,$66,$0C,$42,$08,$22,$0E,$88,$0C,$66,$08,$44,$0E,$AA,$0C,$88	; $003160 data
	dc.b $0A,$66,$0E,$CC,$0E,$AA,$0C,$88,$0E,$EE,$0E,$CC,$0E,$AA,$0E,$EE	; $003170 data
	dc.b $0E,$EE,$0E,$EE,$0C,$EE,$0C,$EE,$0A,$EE,$0A,$EE,$08,$EE,$06,$CC	; $003180 data
	dc.b $08,$EE,$00,$EE,$00,$AA,$0A,$EE,$08,$EE,$06,$CC	; $003190 data
PalCycle_SuperSonicUnderwaterAIZICZ:
	dc.b $0A,$82,$08,$60,$06,$40,$0E,$88,$0C,$66,$08,$44,$0E,$AA,$0C,$88	; $00319C data
	dc.b $0A,$66,$0E,$CC,$0E,$AA,$0C,$88,$0E,$EE,$0E,$CC,$0E,$AA,$0E,$EE	; $0031AC data
	dc.b $0E,$EE,$0E,$EE,$0C,$EE,$0C,$EC,$0A,$EC,$0A,$EC,$08,$EC,$06,$CA	; $0031BC data
	dc.b $08,$EC,$04,$EA,$04,$A8,$0C,$EE,$0C,$EC,$0A,$EC	; $0031CC data
PalCycle_SuperSonicUnderwaterHCZCNZLBZ:
	dc.b $0C,$66,$0A,$44,$06,$24,$0E,$88,$0C,$66,$08,$44,$0E,$AA,$0C,$88	; $0031D8 data
	dc.b $0A,$66,$0E,$CC,$0E,$AA,$0C,$88,$0E,$EE,$0E,$CC,$0E,$AA,$0E,$EE	; $0031E8 data
	dc.b $0E,$EE,$0E,$EE,$0C,$EE,$0C,$EC,$0A,$EC,$0A,$EC,$08,$EC,$06,$CA	; $0031F8 data
	dc.b $08,$EC,$04,$EA,$04,$A8,$0C,$EE,$0C,$EC,$0A,$EC	; $003208 data
Pal_FadeFromBlack:
	move.w	#$3F,(PALETTE_FADE_INDEX).w	; $003214
	jsr	Pal_FillBlack(pc)	; $00321A
	move.w	#$15,d4	; $00321E
loc_003222:
	move.b	#$12,(V_INT_ROUTINE).w	; $003222
	bsr.w	Wait_VSync	; $003228
	bsr.s	Pal_FromBlack	; $00322C
	bsr.w	Process_Nem_Queue_Init	; $00322E
	dbf	d4,loc_003222	; $003232
	rts	; $003236
Pal_FromBlack:
	moveq	#$0,d0	; $003238
	lea	(NORMAL_PALETTE).w,a0	; $00323A
	lea	(TARGET_PALETTE).w,a1	; $00323E
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003242
	adda.w	d0,a0	; $003246
	adda.w	d0,a1	; $003248
	move.b	(PALETTE_FADE_COUNT).w,d0	; $00324A
loc_00324E:
	bsr.s	Pal_AddColor	; $00324E
	dbf	d0,loc_00324E	; $003250
	tst.b	(WATER_FLAG).w	; $003254
	beq.s	locret_003276	; $003258
	moveq	#$0,d0	; $00325A
	lea	(WATER_PALETTE).w,a0	; $00325C
	lea	(TARGET_WATER_PALETTE).w,a1	; $003260
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003264
	adda.w	d0,a0	; $003268
	adda.w	d0,a1	; $00326A
	move.b	(PALETTE_FADE_COUNT).w,d0	; $00326C
loc_003270:
	bsr.s	Pal_AddColor	; $003270
	dbf	d0,loc_003270	; $003272
locret_003276:
	rts	; $003276
Pal_AddColor:
	move.w	(a1)+,d2	; $003278
	move.w	(a0),d3	; $00327A
	cmp.w	d2,d3	; $00327C
	beq.s	loc_0032A0	; $00327E
	move.w	d3,d1	; $003280
	addi.w	#$200,d1	; $003282
	cmp.w	d2,d1	; $003286
	bhi.s	loc_00328E	; $003288
	move.w	d1,(a0)+	; $00328A
	rts	; $00328C
loc_00328E:
	move.w	d3,d1	; $00328E
	addi.w	#$20,d1	; $003290
	cmp.w	d2,d1	; $003294
	bhi.s	loc_00329C	; $003296
	move.w	d1,(a0)+	; $003298
	rts	; $00329A
loc_00329C:
	addq.w	#2,(a0)+	; $00329C
	rts	; $00329E
loc_0032A0:
	addq.w	#2,a0	; $0032A0
	rts	; $0032A2
Pal_FillBlack:
	moveq	#$0,d0	; $0032A4
	lea	(NORMAL_PALETTE).w,a0	; $0032A6
	move.b	(PALETTE_FADE_INDEX).w,d0	; $0032AA
	adda.w	d0,a0	; $0032AE
	moveq	#$0,d1	; $0032B0
	move.b	(PALETTE_FADE_COUNT).w,d0	; $0032B2
loc_0032B6:
	move.w	d1,(a0)+	; $0032B6
	tst.b	(WATER_FLAG).w	; $0032B8
	beq.s	loc_0032C2	; $0032BC
	move.w	d1,-$B82(a0)	; $0032BE
loc_0032C2:
	dbf	d0,loc_0032B6	; $0032C2
	rts	; $0032C6
Animate_Palette:
	tst.w	(PALETTE_FADE_TIMER).w	; $0032C8
	beq.s	loc_0032D6	; $0032CC
	subq.w	#1,(PALETTE_FADE_TIMER).w	; $0032CE
	bra.w	Pal_FromBlack	; $0032D2
loc_0032D6:
	jmp	(AnPal_Load).l	; $0032D6
Pal_FadeToBlack:
	move.w	#$3F,(PALETTE_FADE_INDEX).w	; $0032DC
	move.w	#$15,d4	; $0032E2
loc_0032E6:
	move.b	#$12,(V_INT_ROUTINE).w	; $0032E6
	bsr.w	Wait_VSync	; $0032EC
	bsr.s	Pal_ToBlack	; $0032F0
	bsr.w	Process_Nem_Queue_Init	; $0032F2
	dbf	d4,loc_0032E6	; $0032F6
	rts	; $0032FA
Pal_ToBlack:
	moveq	#$0,d0	; $0032FC
	lea	(NORMAL_PALETTE).w,a0	; $0032FE
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003302
	adda.w	d0,a0	; $003306
	move.b	(PALETTE_FADE_COUNT).w,d0	; $003308
loc_00330C:
	bsr.s	Pal_DecColor	; $00330C
	dbf	d0,loc_00330C	; $00330E
	moveq	#$0,d0	; $003312
	lea	(WATER_PALETTE).w,a0	; $003314
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003318
	adda.w	d0,a0	; $00331C
	move.b	(PALETTE_FADE_COUNT).w,d0	; $00331E
loc_003322:
	bsr.s	Pal_DecColor	; $003322
	dbf	d0,loc_003322	; $003324
	rts	; $003328
Pal_DecColor:
	move.w	(a0),d2	; $00332A
	beq.s	loc_003356	; $00332C
	move.w	d2,d1	; $00332E
	andi.w	#$E,d1	; $003330
	beq.s	loc_00333A	; $003334
	subq.w	#2,(a0)+	; $003336
	rts	; $003338
loc_00333A:
	move.w	d2,d1	; $00333A
	andi.w	#$E0,d1	; $00333C
	beq.s	loc_003348	; $003340
	subi.w	#$20,(a0)+	; $003342
	rts	; $003346
loc_003348:
	move.w	d2,d1	; $003348
	andi.w	#$E00,d1	; $00334A
	beq.s	loc_003356	; $00334E
	subi.w	#$200,(a0)+	; $003350
	rts	; $003354
loc_003356:
	addq.w	#2,a0	; $003356
	rts	; $003358
Pal_FadeFromWhite:
	move.w	#$3F,(PALETTE_FADE_INDEX).w	; $00335A
	moveq	#$0,d0	; $003360
	lea	(NORMAL_PALETTE).w,a0	; $003362
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003366
	adda.w	d0,a0	; $00336A
	move.w	#$EEE,d1	; $00336C
	move.b	(PALETTE_FADE_COUNT).w,d0	; $003370
loc_003374:
	move.w	d1,(a0)+	; $003374
	dbf	d0,loc_003374	; $003376
	move.w	#$15,d4	; $00337A
loc_00337E:
	move.b	#$12,(V_INT_ROUTINE).w	; $00337E
	bsr.w	Wait_VSync	; $003384
	bsr.s	Pal_FromWhite	; $003388
	bsr.w	Process_Nem_Queue_Init	; $00338A
	dbf	d4,loc_00337E	; $00338E
	rts	; $003392
Pal_FromWhite:
	moveq	#$0,d0	; $003394
	lea	(NORMAL_PALETTE).w,a0	; $003396
	lea	(TARGET_PALETTE).w,a1	; $00339A
	move.b	(PALETTE_FADE_INDEX).w,d0	; $00339E
	adda.w	d0,a0	; $0033A2
	adda.w	d0,a1	; $0033A4
	move.b	(PALETTE_FADE_COUNT).w,d0	; $0033A6
loc_0033AA:
	bsr.s	Pal_DecColor2	; $0033AA
	dbf	d0,loc_0033AA	; $0033AC
	tst.b	(WATER_FLAG).w	; $0033B0
	beq.s	locret_0033D2	; $0033B4
	moveq	#$0,d0	; $0033B6
	lea	(WATER_PALETTE).w,a0	; $0033B8
	lea	(TARGET_WATER_PALETTE).w,a1	; $0033BC
	move.b	(PALETTE_FADE_INDEX).w,d0	; $0033C0
	adda.w	d0,a0	; $0033C4
	adda.w	d0,a1	; $0033C6
	move.b	(PALETTE_FADE_COUNT).w,d0	; $0033C8
loc_0033CC:
	bsr.s	Pal_DecColor2	; $0033CC
	dbf	d0,loc_0033CC	; $0033CE
locret_0033D2:
	rts	; $0033D2
Pal_DecColor2:
	move.w	(a1)+,d2	; $0033D4
	move.w	(a0),d3	; $0033D6
	cmp.w	d2,d3	; $0033D8
	beq.s	loc_003400	; $0033DA
	move.w	d3,d1	; $0033DC
	subi.w	#$200,d1	; $0033DE
	bcs.s	loc_0033EC	; $0033E2
	cmp.w	d2,d1	; $0033E4
	bcs.s	loc_0033EC	; $0033E6
	move.w	d1,(a0)+	; $0033E8
	rts	; $0033EA
loc_0033EC:
	move.w	d3,d1	; $0033EC
	subi.w	#$20,d1	; $0033EE
	bcs.s	loc_0033FC	; $0033F2
	cmp.w	d2,d1	; $0033F4
	bcs.s	loc_0033FC	; $0033F6
	move.w	d1,(a0)+	; $0033F8
	rts	; $0033FA
loc_0033FC:
	subq.w	#2,(a0)+	; $0033FC
	rts	; $0033FE
loc_003400:
	addq.w	#2,a0	; $003400
	rts	; $003402
Pal_FadeToWhite:
	move.w	#$3F,(PALETTE_FADE_INDEX).w	; $003404
	move.w	#$15,d4	; $00340A
loc_00340E:
	move.b	#$12,(V_INT_ROUTINE).w	; $00340E
	bsr.w	Wait_VSync	; $003414
	bsr.s	Pal_ToWhite	; $003418
	bsr.w	Process_Nem_Queue_Init	; $00341A
	dbf	d4,loc_00340E	; $00341E
	rts	; $003422
Pal_ToWhite:
	moveq	#$0,d0	; $003424
	lea	(NORMAL_PALETTE).w,a0	; $003426
	move.b	(PALETTE_FADE_INDEX).w,d0	; $00342A
	adda.w	d0,a0	; $00342E
	move.b	(PALETTE_FADE_COUNT).w,d0	; $003430
loc_003434:
	bsr.s	Pal_AddColor2	; $003434
	dbf	d0,loc_003434	; $003436
	moveq	#$0,d0	; $00343A
	lea	(WATER_PALETTE).w,a0	; $00343C
	move.b	(PALETTE_FADE_INDEX).w,d0	; $003440
	adda.w	d0,a0	; $003444
	move.b	(PALETTE_FADE_COUNT).w,d0	; $003446
loc_00344A:
	bsr.s	Pal_AddColor2	; $00344A
	dbf	d0,loc_00344A	; $00344C
	rts	; $003450
Pal_AddColor2:
	move.w	(a0),d2	; $003452
	cmpi.w	#$EEE,d2	; $003454
	beq.s	loc_00348E	; $003458
	move.w	d2,d1	; $00345A
	andi.w	#$E,d1	; $00345C
	cmpi.w	#$E,d1	; $003460
	beq.s	loc_00346A	; $003464
	addq.w	#2,(a0)+	; $003466
	rts	; $003468
loc_00346A:
	move.w	d2,d1	; $00346A
	andi.w	#$E0,d1	; $00346C
	cmpi.w	#$E0,d1	; $003470
	beq.s	loc_00347C	; $003474
	addi.w	#$20,(a0)+	; $003476
	rts	; $00347A
loc_00347C:
	move.w	d2,d1	; $00347C
	andi.w	#$E00,d1	; $00347E
	cmpi.w	#$E00,d1	; $003482
	beq.s	loc_00348E	; $003486
	addi.w	#$200,(a0)+	; $003488
	rts	; $00348C
loc_00348E:
	addq.w	#2,a0	; $00348E
	rts	; $003490
LoadPalette:
	lea	(DemoDat_AIZ).l,a1	; $003492
	lsl.w	#3,d0	; $003498
	adda.w	d0,a1	; $00349A
	movea.l	(a1)+,a2	; $00349C
	movea.w	(a1)+,a3	; $00349E
	adda.w	#$80,a3	; $0034A0
	move.w	(a1)+,d7	; $0034A4
loc_0034A6:
	move.l	(a2)+,(a3)+	; $0034A6
	dbf	d7,loc_0034A6	; $0034A8
	rts	; $0034AC
LoadPalette_Immediate:
	lea	(DemoDat_AIZ).l,a1	; $0034AE
	lsl.w	#3,d0	; $0034B4
	adda.w	d0,a1	; $0034B6
	movea.l	(a1)+,a2	; $0034B8
	movea.w	(a1)+,a3	; $0034BA
	move.w	(a1)+,d7	; $0034BC
loc_0034BE:
	move.l	(a2)+,(a3)+	; $0034BE
	dbf	d7,loc_0034BE	; $0034C0
	rts	; $0034C4
LoadPalette2:
	lea	(DemoDat_AIZ).l,a1	; $0034C6
	lsl.w	#3,d0	; $0034CC
	adda.w	d0,a1	; $0034CE
	movea.l	(a1)+,a2	; $0034D0
	movea.w	(a1)+,a3	; $0034D2
	suba.w	#$B80,a3	; $0034D4
	move.w	(a1)+,d7	; $0034D8
loc_0034DA:
	move.l	(a2)+,(a3)+	; $0034DA
	dbf	d7,loc_0034DA	; $0034DC
	rts	; $0034E0
LoadPalette2_Immediate:
	lea	(DemoDat_AIZ).l,a1	; $0034E2
	lsl.w	#3,d0	; $0034E8
	adda.w	d0,a1	; $0034EA
	movea.l	(a1)+,a2	; $0034EC
	movea.w	(a1)+,a3	; $0034EE
	suba.w	#$C00,a3	; $0034F0
loc_0034F4:
	move.w	(a1)+,d7	; $0034F4
loc_0034F6:
	move.l	(a2)+,(a3)+	; $0034F6
	dbf	d7,loc_0034F6	; $0034F8
	rts	; $0034FC

 if * <> $34FE
  fatal "Section size changed: General/Engine/Boot_Interrupts_Utilities.asm"
 endif
