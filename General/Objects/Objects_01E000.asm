; ROM $01E000-$020000 (end exclusive)
 if * <> $1E000
  fatal "Section start moved: General/Objects/Objects_01E000.asm"
 endif

loc_01E000:
	tst.b	$33(a0)	; $01E000
	beq.s	loc_01E00C	; $01E004
	andi.b	#$FE,($FFFFB078).w	; $01E006
loc_01E00C:
	clr.b	($FFFFF7C7).w	; $01E00C
	clr.w	$32(a0)	; $01E010
	move.l	#loc_01DE98,(a0)	; $01E014
	move.b	#$7,$22(a0)	; $01E01A
	move.w	#$0,$18(a0)	; $01E020
	move.w	#$FC00,$1A(a0)	; $01E026
	lea	(word_01E0A2).l,a4	; $01E02C
	lea	(byte_01E04A).l,a2	; $01E032
	moveq	#$0,d1	; $01E038
	move.b	$7(a0),d1	; $01E03A
	lsr.w	#2,d1	; $01E03E
	subq.w	#1,d1	; $01E040
	bsr.w	sub_01E0E2	; $01E042
	bra.w	loc_01DE98	; $01E046
byte_01E04A:
	dc.b $07,$05,$02,$00,$01,$03,$04,$06,$07,$05,$02,$00,$01,$03,$04,$06	; $01E04A data
	dc.b $08,$09,$0A,$0B,$0C,$0D,$0E,$0F	; $01E05A data
word_01E062:
	dc.b $00,$00,$FF,$E4,$00,$00,$FF,$EC,$00,$00,$FF,$F4,$00,$00,$FF,$FC	; $01E062 data
	dc.b $00,$00,$00,$04,$00,$00,$00,$0C,$00,$00,$00,$14,$00,$00,$00,$1C	; $01E072 data
	dc.b $00,$00,$00,$24,$00,$00,$FF,$DC,$00,$00,$00,$2C,$00,$00,$FF,$D4	; $01E082 data
	dc.b $00,$00,$00,$34,$00,$00,$FF,$CC,$00,$00,$00,$3C,$00,$00,$FF,$C4	; $01E092 data
word_01E0A2:
	dc.b $FF,$E4,$00,$00,$FF,$EC,$00,$00,$FF,$F4,$00,$00,$FF,$FC,$00,$00	; $01E0A2 data
	dc.b $00,$04,$00,$00,$00,$0C,$00,$00,$00,$14,$00,$00,$00,$1C,$00,$00	; $01E0B2 data
	dc.b $00,$24,$00,$00,$FF,$DC,$00,$00,$00,$2C,$00,$00,$FF,$D4,$00,$00	; $01E0C2 data
	dc.b $00,$34,$00,$00,$FF,$CC,$00,$00,$00,$3C,$00,$00,$FF,$C4,$00,$00	; $01E0D2 data
sub_01E0E2:
	move.w	$10(a0),d2	; $01E0E2
	move.w	$14(a0),d3	; $01E0E6
	move.w	$8(a0),d4	; $01E0EA
	movea.l	a0,a1	; $01E0EE
	bra.s	loc_01E0FA	; $01E0F0
loc_01E0F2:
	jsr	(Create_New_Sprite3_01B458).l	; $01E0F2
	bne.s	loc_01E154	; $01E0F8
loc_01E0FA:
	move.l	(a0),(a1)	; $01E0FA
	move.l	$C(a0),$C(a1)	; $01E0FC
	move.w	$A(a0),$A(a1)	; $01E102
	move.b	#$84,$4(a1)	; $01E108
	move.w	$10(a0),$10(a1)	; $01E10E
	move.w	$14(a0),$14(a1)	; $01E114
	move.w	(a4)+,d0	; $01E11A
	add.w	d2,d0	; $01E11C
	move.w	d0,$10(a1)	; $01E11E
	move.w	(a4)+,d0	; $01E122
	add.w	d3,d0	; $01E124
	move.w	d0,$14(a1)	; $01E126
	move.w	d4,$8(a1)	; $01E12A
	move.b	#$4,$7(a1)	; $01E12E
	move.b	#$4,$6(a1)	; $01E134
	move.b	$22(a0),$22(a1)	; $01E13A
	move.w	$18(a0),$18(a1)	; $01E140
	move.w	$1A(a0),$1A(a1)	; $01E146
	move.b	(a2)+,$3F(a1)	; $01E14C
	dbf	d1,loc_01E0F2	; $01E150
loc_01E154:
	moveq	#$59,d0	; $01E154
	jmp	(loc_00160A).l	; $01E156
Map_HCZBreakableBar:
	dc.b $00,$10,$00,$1E,$00,$32,$00,$4C,$00,$54,$00,$62,$00,$76,$00,$90	; $01E15C data
Frame_21CDDA:
	dc.b $00,$02,$E0,$03,$00,$00,$FF,$FA,$00,$03,$10,$00,$FF,$FA	; $01E16C data
Frame_21CDE8:
	dc.b $00,$03,$D0,$03,$00,$00,$FF,$FA,$F0,$03,$00,$01,$FF,$FA,$10,$03	; $01E17A data
	dc.b $10,$00,$FF,$FA	; $01E18A data
Frame_21CDFC:
	dc.b $00,$04,$C0,$03,$00,$00,$FF,$FA,$E0,$03,$00,$01,$FF,$FA,$00,$03	; $01E18E data
	dc.b $00,$01,$FF,$FA,$20,$03,$10,$00,$FF,$FA	; $01E19E data
Frame_21CE16:
	dc.b $00,$01,$FC,$00,$00,$01,$FF,$FC	; $01E1A8 data
Frame_21CE1E:
	dc.b $00,$02,$FA,$0C,$00,$05,$FF,$E0,$FA,$0C,$08,$05,$00,$00	; $01E1B0 data
Frame_21CE2C:
	dc.b $00,$03,$FA,$0C,$00,$05,$FF,$D0,$FA,$0C,$00,$06,$FF,$F0,$FA,$0C	; $01E1BE data
	dc.b $08,$05,$00,$10	; $01E1CE data
Frame_21CE40:
	dc.b $00,$04,$FA,$0C,$00,$05,$FF,$C0,$FA,$0C,$00,$06,$FF,$E0,$FA,$0C	; $01E1D2 data
	dc.b $00,$06,$00,$00,$FA,$0C,$08,$05,$00,$20	; $01E1E2 data
Frame_21CE5A:
	dc.b $00,$01,$FC,$00,$00,$06,$FF,$FC	; $01E1EC data
Obj_HCZWaveSplash:
	move.l	#$1E2C0,$C(a0)	; $01E1F4
	move.w	#$842E,$A(a0)	; $01E1FC
	move.b	#$4,$4(a0)	; $01E202
	move.b	#$80,$7(a0)	; $01E208
	move.b	#$8,$6(a0)	; $01E20E
	bset	#$6,$4(a0)	; $01E214
	move.w	#$1,$16(a0)	; $01E21A
	lea	$18(a0),a2	; $01E220
	move.w	$10(a0),(a2)	; $01E224
	addi.w	#$C0,(a2)+	; $01E228
	move.w	$14(a0),(a2)+	; $01E22C
	move.l	#loc_01E236,(a0)	; $01E230
loc_01E236:
	move.w	(CAMERA_X_POS).w,d1	; $01E236
	andi.w	#$FFE0,d1	; $01E23A
	addi.w	#$60,d1	; $01E23E
	btst	#$0,($FFFFFE05).w	; $01E242
	beq.s	loc_01E24E	; $01E248
	addi.w	#$20,d1	; $01E24A
loc_01E24E:
	move.w	d1,$10(a0)	; $01E24E
	move.w	(WATER_LEVEL).w,d1	; $01E252
	move.w	d1,$14(a0)	; $01E256
	lea	$18(a0),a2	; $01E25A
	move.w	$10(a0),(a2)	; $01E25E
	addi.w	#$C0,(a2)+	; $01E262
	move.w	$14(a0),(a2)+	; $01E266
	tst.b	$32(a0)	; $01E26A
	bne.s	loc_01E288	; $01E26E
	tst.b	(CTRL_1_PRESSED_LOGICAL).w	; $01E270
	bmi.s	loc_01E27C	; $01E274
	tst.b	(CTRL_2_PRESSED_LOGICAL).w	; $01E276
	bpl.s	loc_01E298	; $01E27A
loc_01E27C:
	addq.b	#3,$22(a0)	; $01E27C
	move.b	#$1,$32(a0)	; $01E280
	bra.s	loc_01E2B6	; $01E286
loc_01E288:
	tst.w	(GAME_PAUSED).w	; $01E288
	bne.s	loc_01E2B6	; $01E28C
	move.b	#$0,$32(a0)	; $01E28E
	subq.b	#3,$22(a0)	; $01E294
loc_01E298:
	subq.b	#1,$24(a0)	; $01E298
	bpl.s	loc_01E2B6	; $01E29C
	move.b	#$9,$24(a0)	; $01E29E
	addq.b	#1,$22(a0)	; $01E2A4
	cmpi.b	#$4,$22(a0)	; $01E2A8
	bcs.s	loc_01E2B6	; $01E2AE
	move.b	#$1,$22(a0)	; $01E2B0
loc_01E2B6:
	move.b	$22(a0),$1(a2)	; $01E2B6
	bra.w	Draw_Sprite_01A5CE	; $01E2BC
Map_HCZWaveSplash:
	dc.b $00,$0E,$00,$0E,$00,$22,$00,$36,$00,$4A,$00,$70,$00,$96	; $01E2C0 data
word_01E2CE:
	dc.b $00,$03,$FD,$0D,$00,$00,$FF,$A0,$FD,$0D,$00,$00,$FF,$E0,$FD,$0D	; $01E2CE data
	dc.b $00,$00,$00,$20	; $01E2DE data
word_01E2E2:
	dc.b $00,$03,$FD,$0D,$00,$08,$FF,$A0,$FD,$0D,$00,$08,$FF,$E0,$FD,$0D	; $01E2E2 data
	dc.b $00,$08,$00,$20	; $01E2F2 data
word_01E2F6:
	dc.b $00,$03,$FD,$0D,$08,$00,$FF,$A0,$FD,$0D,$08,$00,$FF,$E0,$FD,$0D	; $01E2F6 data
	dc.b $08,$00,$00,$20	; $01E306 data
word_01E30A:
	dc.b $00,$06,$FD,$0D,$00,$00,$FF,$A0,$FD,$0D,$00,$00,$FF,$C0,$FD,$0D	; $01E30A data
	dc.b $00,$00,$FF,$E0,$FD,$0D,$00,$00,$00,$00,$FD,$0D,$00,$00,$00,$20	; $01E31A data
	dc.b $FD,$0D,$00,$00,$00,$40	; $01E32A data
word_01E330:
	dc.b $00,$06,$FD,$0D,$00,$08,$FF,$A0,$FD,$0D,$00,$08,$FF,$C0,$FD,$0D	; $01E330 data
	dc.b $00,$08,$FF,$E0,$FD,$0D,$00,$08,$00,$00,$FD,$0D,$00,$08,$00,$20	; $01E340 data
	dc.b $FD,$0D,$00,$08,$00,$40	; $01E350 data
word_01E356:
	dc.b $00,$06,$FD,$0D,$08,$00,$FF,$A0,$FD,$0D,$08,$00,$FF,$C0,$FD,$0D	; $01E356 data
	dc.b $08,$00,$FF,$E0,$FD,$0D,$08,$00,$00,$00,$FD,$0D,$08,$00,$00,$20	; $01E366 data
	dc.b $FD,$0D,$08,$00,$00,$40	; $01E376 data
byte_01E37C:
	dc.b $10,$10,$20,$10,$30,$10,$40,$10	; $01E37C data
Obj_HCZBlock:
	moveq	#$0,d0	; $01E384
	move.b	$2C(a0),d0	; $01E386
	move.b	d0,$22(a0)	; $01E38A
	add.w	d0,d0	; $01E38E
	lea	byte_01E37C(pc,d0.w),a1	; $01E390
	move.b	(a1)+,$7(a0)	; $01E394
	move.b	(a1)+,$6(a0)	; $01E398
	move.l	#$1E3DC,$C(a0)	; $01E39C
	move.w	#$43D4,$A(a0)	; $01E3A4
	ori.b	#$4,$4(a0)	; $01E3AA
	move.w	#$280,$8(a0)	; $01E3B0
	move.l	#loc_01E3BC,(a0)	; $01E3B6
loc_01E3BC:
	moveq	#$0,d1	; $01E3BC
	move.b	$7(a0),d1	; $01E3BE
	addi.w	#$B,d1	; $01E3C2
	moveq	#$0,d2	; $01E3C6
	move.b	$6(a0),d2	; $01E3C8
	move.w	d2,d3	; $01E3CC
	addq.w	#1,d3	; $01E3CE
	move.w	$10(a0),d4	; $01E3D0
	bsr.w	SolidObjectFull2	; $01E3D4
	bra.w	Sprite_OnScreen_Test_01AF78	; $01E3D8
Map_HCZBlock:
	dc.b $00,$08,$00,$10,$00,$1E,$00,$32	; $01E3DC data
Frame_21D052:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $01E3E4 data
Frame_21D05A:
	dc.b $00,$02,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F,$00,$00,$00,$00	; $01E3EC data
Frame_21D068:
	dc.b $00,$03,$F0,$0F,$00,$00,$FF,$D0,$F0,$0F,$00,$00,$FF,$F0,$F0,$0F	; $01E3FA data
	dc.b $00,$00,$00,$10	; $01E40A data
Frame_21D07C:
	dc.b $00,$04,$F0,$0F,$00,$00,$FF,$C0,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F	; $01E40E data
	dc.b $00,$00,$00,$00,$F0,$0F,$00,$00,$00,$20	; $01E41E data
Obj_InvisibleHurtBlockHorizontal:
	move.l	#$1DC20,$C(a0)	; $01E428
	move.w	#$86BC,$A(a0)	; $01E430
	ori.b	#$4,$4(a0)	; $01E436
	move.w	#$200,$8(a0)	; $01E43C
	move.b	$2C(a0),d0	; $01E442
	move.b	d0,d1	; $01E446
	andi.w	#$F0,d0	; $01E448
	addi.w	#$10,d0	; $01E44C
	lsr.w	#1,d0	; $01E450
	move.b	d0,$7(a0)	; $01E452
	andi.w	#$F,d1	; $01E456
	addq.w	#1,d1	; $01E45A
	lsl.w	#3,d1	; $01E45C
	move.b	d1,$6(a0)	; $01E45E
	btst	#$0,$2A(a0)	; $01E462
	beq.s	loc_01E472	; $01E468
	move.l	#loc_01E4EE,(a0)	; $01E46A
	rts	; $01E470
loc_01E472:
	btst	#$1,$2A(a0)	; $01E472
	beq.s	loc_01E482	; $01E478
	move.l	#loc_01E552,(a0)	; $01E47A
	rts	; $01E480
loc_01E482:
	move.l	#loc_01E488,(a0)	; $01E482
loc_01E488:
	moveq	#$0,d1	; $01E488
	move.b	$7(a0),d1	; $01E48A
	addi.w	#$B,d1	; $01E48E
	moveq	#$0,d2	; $01E492
	move.b	$6(a0),d2	; $01E494
	move.w	d2,d3	; $01E498
	addq.w	#1,d3	; $01E49A
	move.w	$10(a0),d4	; $01E49C
	bsr.w	SolidObjectFull2	; $01E4A0
	move.b	$2A(a0),d6	; $01E4A4
	andi.b	#$18,d6	; $01E4A8
	beq.s	loc_01E4CC	; $01E4AC
	move.b	d6,d0	; $01E4AE
	andi.b	#$8,d0	; $01E4B0
	beq.s	loc_01E4BE	; $01E4B4
	lea	(PLAYER_1).w,a1	; $01E4B6
	bsr.w	sub_023C7E	; $01E4BA
loc_01E4BE:
	andi.b	#$10,d6	; $01E4BE
	beq.s	loc_01E4CC	; $01E4C2
	lea	(PLAYER_2).w,a1	; $01E4C4
	bsr.w	sub_023C7E	; $01E4C8
loc_01E4CC:
	move.w	$10(a0),d0	; $01E4CC
	andi.w	#$FF80,d0	; $01E4D0
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E4D4
	cmpi.w	#$280,d0	; $01E4D8
	bhi.w	loc_01DB0A	; $01E4DC
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E4E0
	beq.s	locret_01E4EC	; $01E4E4
	jmp	(Draw_Sprite_01A5CE).l	; $01E4E6
locret_01E4EC:
	rts	; $01E4EC
loc_01E4EE:
	moveq	#$0,d1	; $01E4EE
	move.b	$7(a0),d1	; $01E4F0
	addi.w	#$B,d1	; $01E4F4
	moveq	#$0,d2	; $01E4F8
	move.b	$6(a0),d2	; $01E4FA
	move.w	d2,d3	; $01E4FE
	addq.w	#1,d3	; $01E500
	move.w	$10(a0),d4	; $01E502
	bsr.w	SolidObjectFull2	; $01E506
	swap	d6	; $01E50A
	andi.w	#$3,d6	; $01E50C
	beq.s	loc_01E530	; $01E510
	move.b	d6,d0	; $01E512
	andi.b	#$1,d0	; $01E514
	beq.s	loc_01E522	; $01E518
	lea	(PLAYER_1).w,a1	; $01E51A
	bsr.w	sub_023C7E	; $01E51E
loc_01E522:
	andi.b	#$2,d6	; $01E522
	beq.s	loc_01E530	; $01E526
	lea	(PLAYER_2).w,a1	; $01E528
	bsr.w	sub_023C7E	; $01E52C
loc_01E530:
	move.w	$10(a0),d0	; $01E530
	andi.w	#$FF80,d0	; $01E534
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E538
	cmpi.w	#$280,d0	; $01E53C
	bhi.w	loc_01DB0A	; $01E540
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E544
	beq.s	locret_01E550	; $01E548
	jmp	(Draw_Sprite_01A5CE).l	; $01E54A
locret_01E550:
	rts	; $01E550
loc_01E552:
	moveq	#$0,d1	; $01E552
	move.b	$7(a0),d1	; $01E554
	addi.w	#$B,d1	; $01E558
	moveq	#$0,d2	; $01E55C
	move.b	$6(a0),d2	; $01E55E
	move.w	d2,d3	; $01E562
	addq.w	#1,d3	; $01E564
	move.w	$10(a0),d4	; $01E566
	bsr.w	SolidObjectFull2	; $01E56A
	swap	d6	; $01E56E
	andi.w	#$C,d6	; $01E570
	beq.s	loc_01E594	; $01E574
	move.b	d6,d0	; $01E576
	andi.b	#$4,d0	; $01E578
	beq.s	loc_01E586	; $01E57C
	lea	(PLAYER_1).w,a1	; $01E57E
	bsr.w	sub_023C7E	; $01E582
loc_01E586:
	andi.b	#$8,d6	; $01E586
	beq.s	loc_01E594	; $01E58A
	lea	(PLAYER_2).w,a1	; $01E58C
	bsr.w	sub_023C7E	; $01E590
loc_01E594:
	move.w	$10(a0),d0	; $01E594
	andi.w	#$FF80,d0	; $01E598
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E59C
	cmpi.w	#$280,d0	; $01E5A0
	bhi.w	loc_01DB0A	; $01E5A4
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E5A8
	beq.s	locret_01E5B4	; $01E5AC
	jmp	(Draw_Sprite_01A5CE).l	; $01E5AE
locret_01E5B4:
	rts	; $01E5B4
Obj_InvisibleHurtBlockHorizontal_01E5B6:
	move.l	#$1DC20,$C(a0)	; $01E5B6
	move.w	#$86BC,$A(a0)	; $01E5BE
	ori.b	#$4,$4(a0)	; $01E5C4
	move.w	#$200,$8(a0)	; $01E5CA
	move.b	$2C(a0),d0	; $01E5D0
	move.b	d0,d1	; $01E5D4
	andi.w	#$F0,d0	; $01E5D6
	addi.w	#$10,d0	; $01E5DA
	lsr.w	#1,d0	; $01E5DE
	move.b	d0,$7(a0)	; $01E5E0
	andi.w	#$F,d1	; $01E5E4
	addq.w	#1,d1	; $01E5E8
	lsl.w	#3,d1	; $01E5EA
	move.b	d1,$6(a0)	; $01E5EC
	btst	#$0,$2A(a0)	; $01E5F0
	beq.s	loc_01E600	; $01E5F6
	move.l	#loc_01E67C,(a0)	; $01E5F8
	rts	; $01E5FE
loc_01E600:
	btst	#$1,$2A(a0)	; $01E600
	beq.s	loc_01E610	; $01E606
	move.l	#loc_01E6E0,(a0)	; $01E608
	rts	; $01E60E
loc_01E610:
	move.l	#loc_01E616,(a0)	; $01E610
loc_01E616:
	moveq	#$0,d1	; $01E616
	move.b	$7(a0),d1	; $01E618
	addi.w	#$B,d1	; $01E61C
	moveq	#$0,d2	; $01E620
	move.b	$6(a0),d2	; $01E622
	move.w	d2,d3	; $01E626
	addq.w	#1,d3	; $01E628
	move.w	$10(a0),d4	; $01E62A
	bsr.w	SolidObjectFull2	; $01E62E
	move.b	$2A(a0),d6	; $01E632
	andi.b	#$18,d6	; $01E636
	beq.s	loc_01E65A	; $01E63A
	move.b	d6,d0	; $01E63C
	andi.b	#$8,d0	; $01E63E
	beq.s	loc_01E64C	; $01E642
	lea	(PLAYER_1).w,a1	; $01E644
	bsr.w	sub_01E744	; $01E648
loc_01E64C:
	andi.b	#$10,d6	; $01E64C
	beq.s	loc_01E65A	; $01E650
	lea	(PLAYER_2).w,a1	; $01E652
	bsr.w	sub_01E744	; $01E656
loc_01E65A:
	move.w	$10(a0),d0	; $01E65A
	andi.w	#$FF80,d0	; $01E65E
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E662
	cmpi.w	#$280,d0	; $01E666
	bhi.w	loc_01DB0A	; $01E66A
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E66E
	beq.s	locret_01E67A	; $01E672
	jmp	(Draw_Sprite_01A5CE).l	; $01E674
locret_01E67A:
	rts	; $01E67A
loc_01E67C:
	moveq	#$0,d1	; $01E67C
	move.b	$7(a0),d1	; $01E67E
	addi.w	#$B,d1	; $01E682
	moveq	#$0,d2	; $01E686
	move.b	$6(a0),d2	; $01E688
	move.w	d2,d3	; $01E68C
	addq.w	#1,d3	; $01E68E
	move.w	$10(a0),d4	; $01E690
	bsr.w	SolidObjectFull2	; $01E694
	swap	d6	; $01E698
	andi.w	#$3,d6	; $01E69A
	beq.s	loc_01E6BE	; $01E69E
	move.b	d6,d0	; $01E6A0
	andi.b	#$1,d0	; $01E6A2
	beq.s	loc_01E6B0	; $01E6A6
	lea	(PLAYER_1).w,a1	; $01E6A8
	bsr.w	sub_01E744	; $01E6AC
loc_01E6B0:
	andi.b	#$2,d6	; $01E6B0
	beq.s	loc_01E6BE	; $01E6B4
	lea	(PLAYER_2).w,a1	; $01E6B6
	bsr.w	sub_01E744	; $01E6BA
loc_01E6BE:
	move.w	$10(a0),d0	; $01E6BE
	andi.w	#$FF80,d0	; $01E6C2
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E6C6
	cmpi.w	#$280,d0	; $01E6CA
	bhi.w	loc_01DB0A	; $01E6CE
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E6D2
	beq.s	locret_01E6DE	; $01E6D6
	jmp	(Draw_Sprite_01A5CE).l	; $01E6D8
locret_01E6DE:
	rts	; $01E6DE
loc_01E6E0:
	moveq	#$0,d1	; $01E6E0
	move.b	$7(a0),d1	; $01E6E2
	addi.w	#$B,d1	; $01E6E6
	moveq	#$0,d2	; $01E6EA
	move.b	$6(a0),d2	; $01E6EC
	move.w	d2,d3	; $01E6F0
	addq.w	#1,d3	; $01E6F2
	move.w	$10(a0),d4	; $01E6F4
	bsr.w	SolidObjectFull2	; $01E6F8
	swap	d6	; $01E6FC
	andi.w	#$C,d6	; $01E6FE
	beq.s	loc_01E722	; $01E702
	move.b	d6,d0	; $01E704
	andi.b	#$4,d0	; $01E706
	beq.s	loc_01E714	; $01E70A
	lea	(PLAYER_1).w,a1	; $01E70C
	bsr.w	sub_01E744	; $01E710
loc_01E714:
	andi.b	#$8,d6	; $01E714
	beq.s	loc_01E722	; $01E718
	lea	(PLAYER_2).w,a1	; $01E71A
	bsr.w	sub_01E744	; $01E71E
loc_01E722:
	move.w	$10(a0),d0	; $01E722
	andi.w	#$FF80,d0	; $01E726
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01E72A
	cmpi.w	#$280,d0	; $01E72E
	bhi.w	loc_01DB0A	; $01E732
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01E736
	beq.s	locret_01E742	; $01E73A
	jmp	(Draw_Sprite_01A5CE).l	; $01E73C
locret_01E742:
	rts	; $01E742
sub_01E744:
	move.w	d6,-(a7)	; $01E744
	move.l	a0,-(a7)	; $01E746
	movea.l	a1,a0	; $01E748
	jsr	(Kill_Character).l	; $01E74A
	movea.l	(a7)+,a0	; $01E750
	move.w	(a7)+,d6	; $01E752
	rts	; $01E754
Obj_AIZHollowTree:
	move.b	#$D0,$7(a0)	; $01E756
	move.l	#loc_01E762,(a0)	; $01E75C
loc_01E762:
	bsr.w	sub_01E7C8	; $01E762
	move.b	$2A(a0),d0	; $01E766
	andi.b	#$18,d0	; $01E76A
	bne.s	loc_01E7C2	; $01E76E
	tst.w	$38(a0)	; $01E770
	beq.s	loc_01E7C2	; $01E774
	subq.w	#1,$38(a0)	; $01E776
	bne.s	loc_01E78A	; $01E77A
	move.w	#$1300,(CAMERA_MIN_X_POS).w	; $01E77C
	move.w	#$4000,(CAMERA_MAX_X_POS).w	; $01E782
	bra.s	loc_01E7C2	; $01E788
loc_01E78A:
	cmpi.w	#$1300,(CAMERA_MIN_X_POS).w	; $01E78A
	beq.s	loc_01E7A6	; $01E790
	cmpi.w	#$2D00,($FFFFB010).w	; $01E792
	bcs.s	loc_01E7A2	; $01E798
	move.w	#$1300,(CAMERA_MIN_X_POS).w	; $01E79A
	bra.s	loc_01E7A6	; $01E7A0
loc_01E7A2:
	subq.w	#4,(CAMERA_MIN_X_POS).w	; $01E7A2
loc_01E7A6:
	cmpi.w	#$4000,(CAMERA_MAX_X_POS).w	; $01E7A6
	beq.s	loc_01E7C2	; $01E7AC
	cmpi.w	#$2D00,($FFFFB010).w	; $01E7AE
	bcc.s	loc_01E7BE	; $01E7B4
	move.w	#$4000,(CAMERA_MAX_X_POS).w	; $01E7B6
	bra.s	loc_01E7C2	; $01E7BC
loc_01E7BE:
	addq.w	#4,(CAMERA_MAX_X_POS).w	; $01E7BE
loc_01E7C2:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $01E7C2
sub_01E7C8:
	lea	(PLAYER_1).w,a1	; $01E7C8
	lea	$30(a0),a2	; $01E7CC
	moveq	#$3,d6	; $01E7D0
	bsr.s	sub_01E7DE	; $01E7D2
	lea	(PLAYER_2).w,a1	; $01E7D4
	lea	$34(a0),a2	; $01E7D8
	addq.b	#1,d6	; $01E7DC
sub_01E7DE:
	btst	d6,$2A(a0)	; $01E7DE
	bne.w	loc_01E86C	; $01E7E2
	btst	#$1,$2A(a1)	; $01E7E6
	bne.w	locret_01E86A	; $01E7EC
	move.w	$10(a1),d0	; $01E7F0
	addi.w	#$10,d0	; $01E7F4
	sub.w	$10(a0),d0	; $01E7F8
	bcs.s	locret_01E86A	; $01E7FC
	cmpi.w	#$40,d0	; $01E7FE
	bge.s	locret_01E86A	; $01E802
	move.w	$14(a1),d0	; $01E804
	sub.w	$14(a0),d0	; $01E808
	cmpi.w	#$FFA6,d0	; $01E80C
	blt.s	locret_01E86A	; $01E810
	cmpi.w	#$A0,d0	; $01E812
	bgt.s	locret_01E86A	; $01E816
	cmpi.w	#$600,$18(a1)	; $01E818
	blt.s	locret_01E86A	; $01E81E
	tst.b	$2E(a1)	; $01E820
	bne.s	locret_01E86A	; $01E824
	bsr.w	RideObject_SetRide	; $01E826
	move.l	#$0,(a2)	; $01E82A
	bset	#$6,$2E(a1)	; $01E830
	bset	#$1,$2E(a1)	; $01E836
	move.b	#$0,$20(a1)	; $01E83C
	cmpa.w	#$B000,a1	; $01E842
	bne.s	locret_01E86A	; $01E846
	jsr	(Create_New_Sprite3_01B458).l	; $01E848
	bne.w	loc_01E858	; $01E84E
	move.l	#Obj_AIZ1TreeRevealControl,(a1)	; $01E852
loc_01E858:
	move.w	#$2C60,(CAMERA_MIN_X_POS).w	; $01E858
	move.w	#$2C60,(CAMERA_MAX_X_POS).w	; $01E85E
	move.w	#$3C,$38(a0)	; $01E864
locret_01E86A:
	rts	; $01E86A
loc_01E86C:
	move.w	$1C(a1),d0	; $01E86C
	bpl.s	loc_01E874	; $01E870
	neg.w	d0	; $01E872
loc_01E874:
	cmpi.w	#$600,d0	; $01E874
	bcs.w	loc_01E90E	; $01E878
	btst	#$1,$2A(a1)	; $01E87C
	bne.s	loc_01E89C	; $01E882
	move.w	$14(a1),d0	; $01E884
	sub.w	$14(a0),d0	; $01E888
	addi.w	#$90,d0	; $01E88C
	bmi.s	AIZTree_FallOff	; $01E890
	cmpi.w	#$130,d0	; $01E892
	bls.w	AIZTree_SetPlayerPos	; $01E896
	bra.s	AIZTree_FallOff	; $01E89A
loc_01E89C:
	cmpi.w	#$2C99,$10(a1)	; $01E89C
	bcc.s	loc_01E8B0	; $01E8A2
	move.w	#$2C99,$10(a1)	; $01E8A4
	move.w	#$400,$18(a1)	; $01E8AA
loc_01E8B0:
	cmpi.w	#$2D66,$10(a1)	; $01E8B0
	bcs.s	AIZTree_FallOff	; $01E8B6
	move.w	#$2D66,$10(a1)	; $01E8B8
	move.w	#$FC00,$18(a1)	; $01E8BE
AIZTree_FallOff:
	bset	#$1,$2A(a1)	; $01E8C4
	bclr	#$2,$2A(a1)	; $01E8CA
	move.b	#$13,$1E(a1)	; $01E8D0
	move.b	#$9,$1F(a1)	; $01E8D6
	move.w	#$1,$20(a1)	; $01E8DC
	bclr	#$3,$2A(a1)	; $01E8E2
	bclr	d6,$2A(a0)	; $01E8E8
	move.b	#$0,$30(a1)	; $01E8EC
	move.b	#$4,$31(a1)	; $01E8F2
	bclr	#$6,$2E(a1)	; $01E8F8
	bclr	#$1,$2E(a1)	; $01E8FE
	asr.w	$18(a1)	; $01E904
	asr.w	$1A(a1)	; $01E908
	rts	; $01E90C
loc_01E90E:
	cmpi.w	#$400,(a2)	; $01E90E
	bcc.s	AIZTree_FallOff	; $01E912
	move.l	d6,-(a7)	; $01E914
	move.l	a1,-(a7)	; $01E916
	bsr.s	AIZTree_SetPlayerPos	; $01E918
	movea.l	(a7)+,a1	; $01E91A
	move.l	(a7)+,d6	; $01E91C
	bra.s	AIZTree_FallOff	; $01E91E
	bra.w	loc_01E89C	; $01E920
AIZTree_SetPlayerPos:
	btst	#$3,$2A(a1)	; $01E924
	beq.w	locret_01E86A	; $01E92A
	move.w	$1C(a1),d0	; $01E92E
	ext.l	d0	; $01E932
	lsl.l	#8,d0	; $01E934
	add.l	d0,(a2)	; $01E936
	bmi.s	AIZTree_FallOff	; $01E938
	cmpi.w	#$400,(a2)	; $01E93A
	bcs.s	loc_01E94C	; $01E93E
	move.w	#$1300,(CAMERA_MIN_X_POS).w	; $01E940
	move.w	#$4000,(CAMERA_MAX_X_POS).w	; $01E946
loc_01E94C:
	move.w	$10(a1),d2	; $01E94C
	move.w	(a2),d0	; $01E950
	lsr.w	#1,d0	; $01E952
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $01E954
	muls.w	#$7000,d0	; $01E95A
	swap	d0	; $01E95E
	add.w	$10(a0),d0	; $01E960
	move.w	d0,$10(a1)	; $01E964
	sub.w	d2,d0	; $01E968
	asl.w	#8,d0	; $01E96A
	move.w	d0,$18(a1)	; $01E96C
	move.w	$14(a1),d2	; $01E970
	move.w	(a2),d0	; $01E974
	lsr.w	#2,d0	; $01E976
	neg.w	d0	; $01E978
	addi.w	#$90,d0	; $01E97A
	add.w	$14(a0),d0	; $01E97E
	move.w	d0,$14(a1)	; $01E982
	sub.w	d2,d0	; $01E986
	asl.w	#8,d0	; $01E988
	move.w	d0,$1A(a1)	; $01E98A
	moveq	#$0,d0	; $01E98E
	move.w	(a2),d0	; $01E990
	lsr.w	#1,d0	; $01E992
	divu.w	#$B,d0	; $01E994
	move.b	AIZTree_PlayerFrames(pc,d0.w),$22(a1)	; $01E998
	moveq	#$0,d0	; $01E99E
	move.b	$22(a1),d0	; $01E9A0
	jmp	(loc_0137B2).l	; $01E9A4
AIZTree_PlayerFrames:
	dc.b $69,$6A,$6B,$77,$6C,$6C,$6D,$6D,$6E,$6E,$6F,$6F,$70,$70,$71,$71	; $01E9AA data
	dc.b $72,$72,$73,$73,$74,$74,$75,$75,$76,$76,$77,$77,$6C,$6C,$6D,$6D	; $01E9BA data
	dc.b $6E,$6E,$6F,$6F,$70,$70,$71,$71,$72,$72,$73,$73,$74,$74,$75,$75	; $01E9CA data
	dc.b $6B,$6B,$6A,$6A,$69,$69	; $01E9DA data
byte_01E9E0:
	dc.b $18	; $01E9E0 data
Data_01E9E1:
	dc.b $27,$18,$17,$18,$0F,$0E,$0F	; $01E9E1 data
Obj_AIZLRZEMZRock:
	moveq	#$0,d0	; $01E9E8
	move.b	$2C(a0),d0	; $01E9EA
	lsr.w	#4,d0	; $01E9EE
	andi.b	#$7,d0	; $01E9F0
	move.b	d0,$22(a0)	; $01E9F4
	add.w	d0,d0	; $01E9F8
	move.b	byte_01E9E0(pc,d0.w),$7(a0)	; $01E9FA
	move.b	Data_01E9E1(pc,d0.w),d1	; $01EA00
	move.b	d1,$6(a0)	; $01EA04
	move.b	d1,$1E(a0)	; $01EA08
	move.l	#$1F06E,$C(a0)	; $01EA0C
	move.w	#$2333,$A(a0)	; $01EA14
	ori.b	#$4,$4(a0)	; $01EA1A
	move.w	#$200,$8(a0)	; $01EA20
	move.w	$10(a0),$2E(a0)	; $01EA26
	move.w	#$40,$42(a0)	; $01EA2C
	cmpi.w	#$1,(CURRENT_ZONE).w	; $01EA32
	bne.s	loc_01EA48	; $01EA38
	move.l	#$1F0F6,$C(a0)	; $01EA3A
	move.w	#$42E9,$A(a0)	; $01EA42
loc_01EA48:
	cmpi.w	#$1200,(CURRENT_ZONE).w	; $01EA48
	bne.s	loc_01EA64	; $01EA4E
	move.l	#$1F17E,$C(a0)	; $01EA50
	move.w	#$E300,$A(a0)	; $01EA58
	move.b	#$0,$22(a0)	; $01EA5E
loc_01EA64:
	move.l	#loc_01EAA4,(a0)	; $01EA64
	btst	#$2,$2C(a0)	; $01EA6A
	beq.s	loc_01EA7C	; $01EA70
	move.l	#loc_01EC72,(a0)	; $01EA72
	bra.w	loc_01EC72	; $01EA78
loc_01EA7C:
	move.w	$48(a0),d0	; $01EA7C
	beq.s	loc_01EAA4	; $01EA80
	movea.w	d0,a2	; $01EA82
	move.b	(a2),d0	; $01EA84
	andi.w	#$7F,d0	; $01EA86
	beq.s	loc_01EAA4	; $01EA8A
	sub.w	d0,$10(a0)	; $01EA8C
	neg.w	d0	; $01EA90
	addi.w	#$40,d0	; $01EA92
	move.w	d0,$42(a0)	; $01EA96
	jsr	(ObjCheckFloorDist).l	; $01EA9A
	add.w	d1,$14(a0)	; $01EAA0
loc_01EAA4:
	move.w	(CHAIN_BONUS_COUNTER).w,$38(a0)	; $01EAA4
	move.b	($FFFFB020).w,$32(a0)	; $01EAAA
	move.b	($FFFFB06A).w,$33(a0)	; $01EAB0
	move.b	($FFFFB02A).w,$3A(a0)	; $01EAB6
	move.b	($FFFFB074).w,$3B(a0)	; $01EABC
	moveq	#$0,d1	; $01EAC2
	move.b	$7(a0),d1	; $01EAC4
	addi.w	#$B,d1	; $01EAC8
	moveq	#$0,d2	; $01EACC
	move.b	$6(a0),d2	; $01EACE
	move.w	d2,d3	; $01EAD2
	addq.w	#1,d3	; $01EAD4
	move.w	$10(a0),d4	; $01EAD6
	jsr	(SolidObjectFull).l	; $01EADA
	btst	#$1,$2C(a0)	; $01EAE0
	beq.s	loc_01EAEC	; $01EAE6
	bsr.w	sub_01EE64	; $01EAE8
loc_01EAEC:
	btst	#$0,$2C(a0)	; $01EAEC
	beq.s	loc_01EAFE	; $01EAF2
	move.b	$2A(a0),d0	; $01EAF4
	andi.b	#$18,d0	; $01EAF8
	bne.s	loc_01EB14	; $01EAFC
loc_01EAFE:
	tst.w	($FFFFFFD8).w	; $01EAFE
	bne.s	loc_01EB0E	; $01EB02
	move.w	$2E(a0),d0	; $01EB04
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $01EB08
loc_01EB0E:
	jmp	(Draw_Sprite_01A5CE).l	; $01EB0E
loc_01EB14:
	cmpi.b	#$18,d0	; $01EB14
	bne.s	loc_01EB42	; $01EB18
	cmpi.b	#$2,$32(a0)	; $01EB1A
	beq.s	loc_01EB2A	; $01EB20
	cmpi.b	#$2,$33(a0)	; $01EB22
	bne.s	loc_01EAFE	; $01EB28
loc_01EB2A:
	lea	(PLAYER_1).w,a1	; $01EB2A
	move.b	$32(a0),d0	; $01EB2E
	bsr.s	sub_01EB5A	; $01EB32
	lea	(PLAYER_2).w,a1	; $01EB34
	move.b	$33(a0),d0	; $01EB38
	bsr.s	sub_01EB5A	; $01EB3C
	bra.w	loc_01EBAA	; $01EB3E
loc_01EB42:
	move.b	d0,d1	; $01EB42
	andi.b	#$8,d1	; $01EB44
	beq.s	loc_01EB92	; $01EB48
	cmpi.b	#$2,$32(a0)	; $01EB4A
	bne.s	loc_01EAFE	; $01EB50
	lea	(PLAYER_1).w,a1	; $01EB52
	bsr.s	sub_01EB60	; $01EB56
	bra.s	loc_01EBAA	; $01EB58
sub_01EB5A:
	cmpi.b	#$2,d0	; $01EB5A
	bne.s	loc_01EB7E	; $01EB5E
sub_01EB60:
	bset	#$2,$2A(a1)	; $01EB60
	move.b	#$E,$1E(a1)	; $01EB66
	move.b	#$7,$1F(a1)	; $01EB6C
	move.b	#$2,$20(a1)	; $01EB72
	move.w	#$FD00,$1A(a1)	; $01EB78
loc_01EB7E:
	bset	#$1,$2A(a1)	; $01EB7E
	bclr	#$3,$2A(a1)	; $01EB84
	move.b	#$2,$5(a1)	; $01EB8A
	rts	; $01EB90
loc_01EB92:
	andi.b	#$10,d0	; $01EB92
	beq.w	loc_01EAFE	; $01EB96
	cmpi.b	#$2,$33(a0)	; $01EB9A
	bne.w	loc_01EAFE	; $01EBA0
	lea	(PLAYER_2).w,a1	; $01EBA4
	bsr.s	sub_01EB60	; $01EBA8
loc_01EBAA:
	move.w	$38(a0),(CHAIN_BONUS_COUNTER).w	; $01EBAA
	andi.b	#$E7,$2A(a0)	; $01EBB0
	tst.w	($FFFFFFD8).w	; $01EBB6
	bne.w	loc_01EC06	; $01EBBA
	move.l	#loc_01EBC8,(a0)	; $01EBBE
	bsr.w	sub_01EEE0	; $01EBC4
loc_01EBC8:
	subq.b	#1,$24(a0)	; $01EBC8
	bpl.s	loc_01EBE6	; $01EBCC
	move.b	#$2,$24(a0)	; $01EBCE
	move.b	$22(a0),d0	; $01EBD4
	addq.b	#1,d0	; $01EBD8
	cmpi.b	#$7,d0	; $01EBDA
	bcs.s	loc_01EBE2	; $01EBDE
	moveq	#$3,d0	; $01EBE0
loc_01EBE2:
	move.b	d0,$22(a0)	; $01EBE2
loc_01EBE6:
	jsr	(MoveSprite2_01A5A4).l	; $01EBE6
	addi.w	#$18,$1A(a0)	; $01EBEC
	tst.b	$4(a0)	; $01EBF2
	bpl.w	loc_01EC00	; $01EBF6
	jmp	(Draw_Sprite_01A5CE).l	; $01EBFA
loc_01EC00:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01EC00
loc_01EC06:
	bsr.s	sub_01EC32	; $01EC06
	move.b	#$3,$22(a0)	; $01EC08
	move.l	#loc_01EC18,(a0)	; $01EC0E
	bsr.w	sub_01EEE0	; $01EC14
loc_01EC18:
	jsr	(MoveSprite2_01A5A4).l	; $01EC18
	addi.w	#$18,$1A(a0)	; $01EC1E
	tst.b	$4(a0)	; $01EC24
	bpl.w	loc_01EC00	; $01EC28
	jmp	(Draw_Sprite_01A5CE).l	; $01EC2C
sub_01EC32:
	jsr	(Create_New_Sprite3_01B458).l	; $01EC32
	bne.w	locret_01EC5A	; $01EC38
	moveq	#$48,d0	; $01EC3C
loc_01EC3E:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $01EC3E
	subq.w	#2,d0	; $01EC44
	bcc.s	loc_01EC3E	; $01EC46
	move.l	(a0),$44(a1)	; $01EC48
	move.l	#loc_01EC5C,(a1)	; $01EC4C
	move.b	#$7,$22(a1)	; $01EC52
	moveq	#$0,d0	; $01EC58
locret_01EC5A:
	rts	; $01EC5A
loc_01EC5C:
	tst.b	$4(a0)	; $01EC5C
	bmi.s	loc_01EC6C	; $01EC60
	move.l	$44(a0),(a0)	; $01EC62
	move.b	#$0,$22(a0)	; $01EC66
loc_01EC6C:
	jmp	(Draw_Sprite_01A5CE).l	; $01EC6C
loc_01EC72:
	move.w	($FFFFB018).w,$30(a0)	; $01EC72
	move.w	($FFFFB062).w,$36(a0)	; $01EC78
	moveq	#$0,d1	; $01EC7E
	move.b	$7(a0),d1	; $01EC80
	addi.w	#$B,d1	; $01EC84
	moveq	#$0,d2	; $01EC88
	move.b	$6(a0),d2	; $01EC8A
	move.w	d2,d3	; $01EC8E
	addq.w	#1,d3	; $01EC90
	move.w	$10(a0),d4	; $01EC92
	bsr.w	SolidObjectFull	; $01EC96
	swap	d6	; $01EC9A
	andi.w	#$3,d6	; $01EC9C
	bne.s	loc_01ECB8	; $01ECA0
loc_01ECA2:
	tst.w	($FFFFFFD8).w	; $01ECA2
	bne.s	loc_01ECB2	; $01ECA6
	move.w	$2E(a0),d0	; $01ECA8
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $01ECAC
loc_01ECB2:
	jmp	(Draw_Sprite_01A5CE).l	; $01ECB2
loc_01ECB8:
	lea	(PLAYER_1).w,a1	; $01ECB8
	move.w	$30(a0),d1	; $01ECBC
	move.w	d6,d0	; $01ECC0
	andi.w	#$1,d0	; $01ECC2
	beq.w	loc_01ED50	; $01ECC6
	tst.b	$2C(a0)	; $01ECCA
	bpl.s	loc_01ECDA	; $01ECCE
	cmpi.b	#$2,$38(a1)	; $01ECD0
	beq.s	loc_01ED0C	; $01ECD6
	bra.s	loc_01ED50	; $01ECD8
loc_01ECDA:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01ECDA
	bne.s	loc_01ED0C	; $01ECDE
	btst	#$4,$2B(a1)	; $01ECE0
	bne.s	loc_01ECF8	; $01ECE6
	cmpi.b	#$2,$38(a1)	; $01ECE8
	beq.s	loc_01ED0C	; $01ECEE
	btst	#$5,$2A(a0)	; $01ECF0
	beq.s	loc_01ED50	; $01ECF6
loc_01ECF8:
	cmpi.b	#$2,$20(a1)	; $01ECF8
	bne.s	loc_01ED50	; $01ECFE
	move.w	d1,d0	; $01ED00
	bpl.s	loc_01ED06	; $01ED02
	neg.w	d0	; $01ED04
loc_01ED06:
	cmpi.w	#$480,d0	; $01ED06
	bcs.s	loc_01ED50	; $01ED0A
loc_01ED0C:
	bclr	#$5,$2A(a0)	; $01ED0C
	bsr.w	sub_01ED9A	; $01ED12
	btst	#$6,$2A(a0)	; $01ED16
	beq.s	loc_01ECA2	; $01ED1C
	lea	(PLAYER_2).w,a1	; $01ED1E
	cmpi.b	#$2,$38(a1)	; $01ED22
	beq.s	loc_01ED34	; $01ED28
	cmpi.b	#$2,$20(a1)	; $01ED2A
	bne.w	loc_01ECA2	; $01ED30
loc_01ED34:
	move.w	$36(a0),$18(a1)	; $01ED34
	move.w	$18(a1),$1C(a1)	; $01ED3A
	bclr	#$6,$2A(a0)	; $01ED40
	bclr	#$5,$2A(a1)	; $01ED46
	bra.w	loc_01ECA2	; $01ED4C
loc_01ED50:
	lea	(PLAYER_2).w,a1	; $01ED50
	move.w	$36(a0),d1	; $01ED54
	btst	#$6,$2A(a0)	; $01ED58
	beq.w	loc_01ECA2	; $01ED5E
	tst.b	$2C(a0)	; $01ED62
	bpl.s	loc_01ED74	; $01ED66
	cmpi.b	#$2,$38(a1)	; $01ED68
	beq.s	loc_01ED94	; $01ED6E
	bra.w	loc_01ECA2	; $01ED70
loc_01ED74:
	cmpi.b	#$2,$38(a1)	; $01ED74
	beq.s	loc_01ED94	; $01ED7A
	cmpi.b	#$2,$20(a1)	; $01ED7C
	bne.w	loc_01ECA2	; $01ED82
	move.w	d1,d0	; $01ED86
	bpl.s	loc_01ED8C	; $01ED88
	neg.w	d0	; $01ED8A
loc_01ED8C:
	cmpi.w	#$480,d0	; $01ED8C
	bcs.w	loc_01ECA2	; $01ED90
loc_01ED94:
	bclr	#$6,$2A(a0)	; $01ED94
sub_01ED9A:
	bsr.w	sub_01EE3A	; $01ED9A
	tst.w	($FFFFFFD8).w	; $01ED9E
	bne.s	loc_01EDEA	; $01EDA2
	move.w	d1,$18(a1)	; $01EDA4
	addq.w	#4,$10(a1)	; $01EDA8
	lea	(word_01EFC2).l,a4	; $01EDAC
	move.w	$10(a0),d0	; $01EDB2
	cmp.w	$10(a1),d0	; $01EDB6
	bcs.s	loc_01EDC8	; $01EDBA
	subi.w	#$8,$10(a1)	; $01EDBC
	lea	(word_01EFE2).l,a4	; $01EDC2
loc_01EDC8:
	move.w	$18(a1),$1C(a1)	; $01EDC8
	bclr	#$5,$2A(a1)	; $01EDCE
	move.l	#loc_01EBC8,(a0)	; $01EDD4
	moveq	#$0,d0	; $01EDDA
	move.b	$22(a0),d0	; $01EDDC
	add.w	d0,d0	; $01EDE0
	bsr.w	sub_01EEF2	; $01EDE2
	bra.w	loc_01EBC8	; $01EDE6
loc_01EDEA:
	move.w	d1,$18(a1)	; $01EDEA
	addq.w	#4,$10(a1)	; $01EDEE
	lea	(word_01F03E).l,a4	; $01EDF2
	move.w	$10(a0),d0	; $01EDF8
	cmp.w	$10(a1),d0	; $01EDFC
	bcs.s	loc_01EE0E	; $01EE00
	subi.w	#$8,$10(a1)	; $01EE02
	lea	(word_01F056).l,a4	; $01EE08
loc_01EE0E:
	move.w	$18(a1),$1C(a1)	; $01EE0E
	bclr	#$5,$2A(a1)	; $01EE14
	bsr.w	sub_01EC32	; $01EE1A
	move.l	#loc_01EC18,(a0)	; $01EE1E
	move.b	#$3,$22(a0)	; $01EE24
	moveq	#$0,d0	; $01EE2A
	move.b	$22(a0),d0	; $01EE2C
	add.w	d0,d0	; $01EE30
	bsr.w	sub_01EEF2	; $01EE32
	bra.w	loc_01EC18	; $01EE36
sub_01EE3A:
	bclr	#$3,$2A(a0)	; $01EE3A
	beq.s	loc_01EE4E	; $01EE40
	bset	#$1,($FFFFB02A).w	; $01EE42
	bclr	#$3,($FFFFB02A).w	; $01EE48
loc_01EE4E:
	bclr	#$4,$2A(a0)	; $01EE4E
	beq.s	locret_01EE62	; $01EE54
	bset	#$1,($FFFFB074).w	; $01EE56
	bclr	#$3,($FFFFB074).w	; $01EE5C
locret_01EE62:
	rts	; $01EE62
sub_01EE64:
	move.b	$2A(a0),d3	; $01EE64
	andi.b	#$60,d3	; $01EE68
	beq.w	locret_01EE8C	; $01EE6C
	move.w	$10(a0),d2	; $01EE70
	lea	(PLAYER_1).w,a1	; $01EE74
	move.b	$3A(a0),d0	; $01EE78
	moveq	#$5,d6	; $01EE7C
	bsr.s	sub_01EE8E	; $01EE7E
	lea	(PLAYER_2).w,a1	; $01EE80
	move.b	$3B(a0),d0	; $01EE84
	moveq	#$6,d6	; $01EE88
	bsr.s	sub_01EE8E	; $01EE8A
locret_01EE8C:
	rts	; $01EE8C
sub_01EE8E:
	btst	d6,d3	; $01EE8E
	beq.s	locret_01EEDE	; $01EE90
	cmp.w	$10(a1),d2	; $01EE92
	bcc.s	locret_01EEDE	; $01EE96
	btst	#$5,d0	; $01EE98
	beq.s	locret_01EEDE	; $01EE9C
	subq.w	#1,$40(a0)	; $01EE9E
	bpl.s	locret_01EEDE	; $01EEA2
	move.w	#$10,$40(a0)	; $01EEA4
	tst.w	$42(a0)	; $01EEAA
	beq.s	locret_01EEDE	; $01EEAE
	subq.w	#1,$42(a0)	; $01EEB0
	subq.w	#1,$10(a0)	; $01EEB4
	subq.w	#1,$10(a1)	; $01EEB8
	jsr	(ObjCheckFloorDist).l	; $01EEBC
	add.w	d1,$14(a0)	; $01EEC2
	move.w	$48(a0),d0	; $01EEC6
	beq.s	locret_01EEDE	; $01EECA
	movea.w	d0,a2	; $01EECC
	move.b	$43(a0),d0	; $01EECE
	subi.b	#$40,d0	; $01EED2
	neg.b	d0	; $01EED6
	move.b	d0,(a2)	; $01EED8
	bset	#$7,(a2)	; $01EEDA
locret_01EEDE:
	rts	; $01EEDE
sub_01EEE0:
	moveq	#$0,d0	; $01EEE0
	move.b	$22(a0),d0	; $01EEE2
	add.w	d0,d0	; $01EEE6
	lea	(off_01EFBA).l,a4	; $01EEE8
	adda.w	$0(a4,d0.w),a4	; $01EEEE
sub_01EEF2:
	lea	(off_01EF7C).l,a3	; $01EEF2
	adda.w	$0(a3,d0.w),a3	; $01EEF8
	move.w	(a3)+,d1	; $01EEFC
	move.l	(a0),d4	; $01EEFE
	move.b	$4(a0),d5	; $01EF00
	move.w	$10(a0),d2	; $01EF04
	move.w	$14(a0),d3	; $01EF08
	move.w	#$3,d6	; $01EF0C
	movea.l	a0,a1	; $01EF10
	bra.s	loc_01EF1A	; $01EF12
loc_01EF14:
	bsr.w	Create_New_Sprite3_01B458	; $01EF14
	bne.s	loc_01EF74	; $01EF18
loc_01EF1A:
	move.l	d4,(a1)	; $01EF1A
	move.l	$C(a0),$C(a1)	; $01EF1C
	move.b	d5,$4(a1)	; $01EF22
	move.b	(a3)+,d0	; $01EF26
	ext.w	d0	; $01EF28
	add.w	d2,d0	; $01EF2A
	move.w	d0,$10(a1)	; $01EF2C
	move.b	(a3)+,d0	; $01EF30
	ext.w	d0	; $01EF32
	add.w	d3,d0	; $01EF34
	move.w	d0,$14(a1)	; $01EF36
	move.w	$A(a0),$A(a1)	; $01EF3A
	ori.w	#$8000,$A(a1)	; $01EF40
	move.w	#$80,$8(a1)	; $01EF46
	move.b	#$18,$7(a1)	; $01EF4C
	move.b	#$18,$7(a1)	; $01EF52
	move.w	(a4)+,$18(a1)	; $01EF58
	move.w	(a4)+,$1A(a1)	; $01EF5C
	move.b	d6,$22(a1)	; $01EF60
	addq.b	#1,d6	; $01EF64
	cmpi.b	#$7,d6	; $01EF66
	bcs.s	loc_01EF70	; $01EF6A
	move.w	#$3,d6	; $01EF6C
loc_01EF70:
	dbf	d1,loc_01EF14	; $01EF70
loc_01EF74:
	moveq	#$59,d0	; $01EF74
	jmp	(loc_00160A).l	; $01EF76
off_01EF7C:
	dc.b $00,$08,$00,$1A,$00,$26,$00,$30	; $01EF7C data
word_01EF84:
	dc.b $00,$07,$F8,$E8,$0B,$E4,$FC,$F4,$0C,$FC,$F4,$04,$04,$0C,$F4,$1C	; $01EF84 data
	dc.b $0C,$1C	; $01EF94 data
word_01EF96:
	dc.b $00,$04,$FC,$F4,$0B,$F4,$FC,$FC,$F4,$0C,$0C,$0C	; $01EF96 data
word_01EFA2:
	dc.b $00,$03,$FC,$FC,$0C,$FC,$F4,$04,$0C,$04	; $01EFA2 data
word_01EFAC:
	dc.b $00,$05,$F8,$F8,$08,$F8,$F8,$00,$08,$00,$F8,$08,$08,$08	; $01EFAC data
off_01EFBA:
	dc.b $00,$08,$00,$48,$00,$5C,$00,$6C	; $01EFBA data
word_01EFC2:
	dc.b $FD,$00,$FD,$00,$FD,$40,$FD,$80,$FD,$40,$FD,$80,$FD,$80,$FE,$00	; $01EFC2 data
	dc.b $FD,$80,$FE,$80,$FD,$C0,$FE,$80,$FD,$C0,$FF,$00,$FE,$00,$FF,$00	; $01EFD2 data
word_01EFE2:
	dc.b $03,$00,$FD,$00,$02,$C0,$FD,$80,$02,$C0,$FD,$80,$02,$80,$FE,$00	; $01EFE2 data
	dc.b $02,$80,$FE,$80,$02,$40,$FE,$80,$02,$40,$FF,$00,$02,$00,$FF,$00	; $01EFF2 data
word_01F002:
	dc.b $FE,$00,$FE,$00,$02,$00,$FE,$00,$FF,$00,$FE,$20,$FE,$50,$FE,$40	; $01F002 data
	dc.b $01,$C0,$FE,$40	; $01F012 data
word_01F016:
	dc.b $FF,$00,$FE,$00,$01,$00,$FE,$20,$FE,$50,$FE,$40,$01,$C0,$FE,$40	; $01F016 data
word_01F026:
	dc.b $FF,$50,$FE,$20,$00,$B0,$FE,$30,$FF,$80,$FE,$00,$00,$80,$FE,$20	; $01F026 data
	dc.b $FF,$28,$FE,$40,$00,$E0,$FE,$40	; $01F036 data
word_01F03E:
	dc.b $FD,$40,$FD,$80,$FD,$80,$FE,$00,$FD,$80,$FE,$80,$FD,$C0,$FE,$80	; $01F03E data
	dc.b $FD,$C0,$FF,$00,$FE,$00,$FF,$00	; $01F04E data
word_01F056:
	dc.b $02,$C0,$FD,$80,$02,$80,$FE,$00,$02,$80,$FE,$80,$02,$40,$FE,$80	; $01F056 data
	dc.b $02,$40,$FF,$00,$02,$00,$FF,$00	; $01F066 data
Map_AIZRock:
	dc.b $00,$0E,$00,$34,$00,$4E,$00,$68,$00,$70,$00,$78,$00,$80	; $01F06E data
Frame_21DCEA:
	dc.b $00,$06,$D8,$0B,$00,$00,$FF,$E8,$D8,$0B,$00,$0C,$00,$00,$F8,$0B	; $01F07C data
	dc.b $00,$18,$FF,$E8,$F8,$0B,$00,$24,$00,$00,$18,$09,$00,$30,$FF,$E8	; $01F08C data
	dc.b $18,$09,$00,$36,$00,$00	; $01F09C data
Frame_21DD10:
	dc.b $00,$04,$E8,$0B,$00,$00,$FF,$E8,$E8,$0B,$00,$0C,$00,$00,$08,$09	; $01F0A2 data
	dc.b $00,$3C,$FF,$E8,$08,$09,$00,$42,$00,$00	; $01F0B2 data
Frame_21DD2A:
	dc.b $00,$04,$F0,$09,$00,$48,$FF,$F0,$F0,$05,$00,$4E,$00,$08,$00,$09	; $01F0BC data
	dc.b $00,$3C,$FF,$E8,$00,$09,$00,$42,$00,$00	; $01F0CC data
Frame_21DD44:
	dc.b $00,$01,$F4,$0A,$00,$52,$FF,$F4	; $01F0D6 data
Frame_21DD4C:
	dc.b $00,$01,$F4,$0A,$00,$5B,$FF,$F4	; $01F0DE data
Frame_21DD54:
	dc.b $00,$01,$F2,$0A,$08,$52,$FF,$F4	; $01F0E6 data
Frame_21DD5C:
	dc.b $00,$01,$F4,$0A,$08,$5B,$FF,$F4	; $01F0EE data
Map_AIZRock2:
	dc.b $00,$0E,$00,$34,$00,$4E,$00,$68,$00,$70,$00,$78,$00,$80	; $01F0F6 data
Frame_21DD72:
	dc.b $00,$06,$D8,$0B,$00,$72,$FF,$E8,$D8,$0B,$00,$7E,$00,$00,$F8,$0B	; $01F104 data
	dc.b $00,$8A,$FF,$E8,$F8,$0B,$00,$96,$00,$00,$18,$09,$00,$A2,$FF,$E8	; $01F114 data
	dc.b $18,$09,$00,$A8,$00,$00	; $01F124 data
Frame_21DD98:
	dc.b $00,$04,$E8,$0B,$00,$72,$FF,$E8,$E8,$0B,$00,$7E,$00,$00,$08,$09	; $01F12A data
	dc.b $00,$AE,$FF,$E8,$08,$09,$00,$B4,$00,$00	; $01F13A data
Frame_21DDB2:
	dc.b $00,$04,$F0,$09,$00,$BA,$FF,$F0,$F0,$05,$00,$C0,$00,$08,$00,$09	; $01F144 data
	dc.b $00,$AE,$FF,$E8,$00,$09,$00,$B4,$00,$00	; $01F154 data
Frame_21DDCC:
	dc.b $00,$01,$F4,$0A,$00,$C4,$FF,$F4	; $01F15E data
Frame_21DDD4:
	dc.b $00,$01,$F4,$0A,$00,$CD,$FF,$F4	; $01F166 data
Frame_21DDDC:
	dc.b $00,$01,$F2,$0A,$08,$C4,$FF,$F4	; $01F16E data
Frame_21DDE4:
	dc.b $00,$01,$F4,$0A,$08,$CD,$FF,$F4	; $01F176 data
Map_EMZRock:
	dc.b $00,$10,$00,$18,$00,$20,$00,$18,$00,$20,$00,$18,$00,$20,$00,$28	; $01F17E data
Frame_21DDFC:
	dc.b $00,$01,$F0,$0F,$00,$0E,$FF,$F0	; $01F18E data
Frame_21DE04:
	dc.b $00,$01,$F8,$05,$00,$1E,$FF,$F8	; $01F196 data
Frame_21DE0C:
	dc.b $00,$01,$F8,$05,$00,$22,$FF,$F8	; $01F19E data
Frame_21DE14:
	dc.b $00,$01,$FC,$00,$FD,$00,$FF,$FC	; $01F1A6 data
Obj_CollapsingPlatform:
	move.l	#$1FA5A,$C(a0)	; $01F1AE
	move.w	#$4001,$A(a0)	; $01F1B6
	cmpi.w	#$1,(CURRENT_ZONE).w	; $01F1BC
	bne.s	loc_01F1D2	; $01F1C2
	move.l	#$1FB3E,$C(a0)	; $01F1C4
	move.w	#$4001,$A(a0)	; $01F1CC
loc_01F1D2:
	move.l	#$1F82E,$30(a0)	; $01F1D2
	move.l	#$1F9EA,$3C(a0)	; $01F1DA
	move.b	#$3C,$7(a0)	; $01F1E2
	move.b	#$20,$6(a0)	; $01F1E8
	cmpi.b	#$5,(CURRENT_ZONE).w	; $01F1EE
	bne.s	loc_01F220	; $01F1F4
	move.l	#$20684,$C(a0)	; $01F1F6
	move.w	#$4001,$A(a0)	; $01F1FE
	move.l	#$1F84C,$30(a0)	; $01F204
	move.l	#$1FA2A,$3C(a0)	; $01F20C
	move.b	#$30,$7(a0)	; $01F214
	move.b	#$30,$6(a0)	; $01F21A
loc_01F220:
	ori.b	#$4,$4(a0)	; $01F220
	move.w	#$280,$8(a0)	; $01F226
	move.b	#$7,$38(a0)	; $01F22C
	move.b	$2C(a0),$22(a0)	; $01F232
	ori.b	#$80,$2A(a0)	; $01F238
	move.l	#loc_01F244,(a0)	; $01F23E
loc_01F244:
	tst.b	$3A(a0)	; $01F244
	beq.s	loc_01F256	; $01F248
	tst.b	$38(a0)	; $01F24A
	beq.w	loc_01F7A0	; $01F24E
	subq.b	#1,$38(a0)	; $01F252
loc_01F256:
	move.b	$2A(a0),d0	; $01F256
	andi.b	#$18,d0	; $01F25A
	beq.s	sub_01F266	; $01F25E
	move.b	#$1,$3A(a0)	; $01F260
sub_01F266:
	moveq	#$0,d1	; $01F266
	move.b	$7(a0),d1	; $01F268
	movea.l	$3C(a0),a2	; $01F26C
	move.w	$10(a0),d4	; $01F270
	jsr	(SolidObjectTopSloped2).l	; $01F274
	bra.w	Sprite_OnScreen_Test_01AF78	; $01F27A
loc_01F27E:
	tst.b	$38(a0)	; $01F27E
	beq.s	loc_01F2CE	; $01F282
	tst.b	$3A(a0)	; $01F284
	bne.s	loc_01F292	; $01F288
	subq.b	#1,$38(a0)	; $01F28A
	bra.w	Draw_Sprite_01A5CE	; $01F28E
loc_01F292:
	bsr.w	sub_01F266	; $01F292
	subq.b	#1,$38(a0)	; $01F296
	bne.s	locret_01F2CC	; $01F29A
	lea	(PLAYER_1).w,a1	; $01F29C
	moveq	#$3,d6	; $01F2A0
	bsr.s	sub_01F2AA	; $01F2A2
	lea	(PLAYER_2).w,a1	; $01F2A4
	moveq	#$4,d6	; $01F2A8
sub_01F2AA:
	btst	d6,$2A(a0)	; $01F2AA
	beq.s	locret_01F2CC	; $01F2AE
	bclr	d6,$2A(a0)	; $01F2B0
	bclr	#$3,$2A(a1)	; $01F2B4
	bclr	#$5,$2A(a1)	; $01F2BA
	bset	#$1,$2A(a1)	; $01F2C0
	move.b	#$1,$21(a1)	; $01F2C6
locret_01F2CC:
	rts	; $01F2CC
loc_01F2CE:
	bsr.w	MoveSprite_01A584	; $01F2CE
	tst.b	$4(a0)	; $01F2D2
	bpl.w	Delete_Current_Sprite_01A5BE	; $01F2D6
	bra.w	Draw_Sprite_01A5CE	; $01F2DA
Obj_CollapsingBridge:
	move.l	#loc_01F4E2,(a0)	; $01F2DE
	ori.b	#$4,$4(a0)	; $01F2E4
	move.w	#$280,$8(a0)	; $01F2EA
	cmpi.b	#$6,(CURRENT_ZONE).w	; $01F2F0
	bne.s	loc_01F366	; $01F2F6
	move.b	$2C(a0),d0	; $01F2F8
	andi.w	#$3F,d0	; $01F2FC
	add.w	d0,d0	; $01F300
	add.w	d0,d0	; $01F302
	addq.w	#8,d0	; $01F304
	bcc.s	loc_01F30C	; $01F306
	move.b	#$FF,d0	; $01F308
loc_01F30C:
	move.b	d0,$38(a0)	; $01F30C
	btst	#$6,$2C(a0)	; $01F310
	bne.s	loc_01F344	; $01F316
	move.l	#$1FC28,$C(a0)	; $01F318
	move.w	#$4001,$A(a0)	; $01F320
	move.b	#$40,$7(a0)	; $01F326
	move.b	#$10,$6(a0)	; $01F32C
	move.l	#$1F86C,$30(a0)	; $01F332
	move.l	#$1F87C,$34(a0)	; $01F33A
	bra.s	loc_01F366	; $01F342
loc_01F344:
	move.l	#$1FD24,$C(a0)	; $01F344
	move.w	#$4001,$A(a0)	; $01F34C
	move.b	#$20,$7(a0)	; $01F352
	move.b	#$30,$6(a0)	; $01F358
	move.l	#$1F88C,$30(a0)	; $01F35E
loc_01F366:
	cmpi.b	#$1,(CURRENT_ZONE).w	; $01F366
	bne.w	loc_01F400	; $01F36C
	move.l	#$1FDAC,$C(a0)	; $01F370
	move.w	#$C001,$A(a0)	; $01F378
	move.b	$2C(a0),d0	; $01F37E
	bpl.s	loc_01F398	; $01F382
	move.b	d0,d1	; $01F384
	andi.b	#$F,d1	; $01F386
	move.b	d1,$40(a0)	; $01F38A
	move.l	#loc_01F67A,(a0)	; $01F38E
	andi.b	#$70,d0	; $01F394
loc_01F398:
	move.b	d0,d1	; $01F398
	andi.w	#$F,d0	; $01F39A
	lsl.w	#4,d0	; $01F39E
	addq.w	#8,d0	; $01F3A0
	move.b	d0,$38(a0)	; $01F3A2
	andi.w	#$F0,d1	; $01F3A6
	lsr.w	#2,d1	; $01F3AA
	lea	byte_01F3D0(pc,d1.w),a1	; $01F3AC
	move.b	(a1)+,$7(a0)	; $01F3B0
	move.b	(a1)+,$6(a0)	; $01F3B4
	move.b	(a1)+,$22(a0)	; $01F3B8
	move.b	(a1)+,$2C(a0)	; $01F3BC
	add.w	d1,d1	; $01F3C0
	lea	off_01F3E0(pc,d1.w),a1	; $01F3C2
	move.l	(a1)+,$30(a0)	; $01F3C6
	move.l	(a1)+,$34(a0)	; $01F3CA
	bra.s	loc_01F400	; $01F3CE
byte_01F3D0:
	dc.b $40,$10,$00,$80,$50,$10,$03,$80,$40,$10,$06,$00,$50,$20,$09,$80	; $01F3D0 data
off_01F3E0:
	dc.b $00,$01,$F8,$9A,$00,$01,$F8,$AA,$00,$01,$F8,$BA,$00,$01,$F8,$CE	; $01F3E0 data
	dc.b $00,$01,$F8,$E2,$00,$01,$F8,$E2,$00,$01,$F8,$F1,$00,$01,$F9,$09	; $01F3F0 data
loc_01F400:
	cmpi.b	#$2,(CURRENT_ZONE).w	; $01F400
	bne.s	loc_01F482	; $01F406
	move.l	#$201FA,$C(a0)	; $01F408
	move.w	#$4001,$A(a0)	; $01F410
	move.b	$2C(a0),d0	; $01F416
	move.b	d0,d1	; $01F41A
	andi.w	#$F,d0	; $01F41C
	lsl.w	#4,d0	; $01F420
	addq.w	#8,d0	; $01F422
	move.b	d0,$38(a0)	; $01F424
	andi.w	#$F0,d1	; $01F428
	lsr.w	#2,d1	; $01F42C
	lea	Data_01F45E(pc,d1.w),a1	; $01F42E
	move.b	(a1)+,$7(a0)	; $01F432
	move.b	(a1)+,$6(a0)	; $01F436
	move.b	(a1)+,$22(a0)	; $01F43A
	move.b	(a1)+,$2C(a0)	; $01F43E
	add.w	d1,d1	; $01F442
	lea	Data_01F46A(pc,d1.w),a1	; $01F444
	move.l	(a1)+,$30(a0)	; $01F448
	move.l	(a1)+,$34(a0)	; $01F44C
	cmpi.w	#$10,d1	; $01F450
	bne.s	loc_01F482	; $01F454
	move.l	#loc_01F554,(a0)	; $01F456
	rts	; $01F45C
Data_01F45E:
	dc.b $40,$20,$00,$80,$30,$20,$03,$80,$40,$20,$06,$80	; $01F45E data
Data_01F46A:
	dc.b $00,$01,$F9,$21,$00,$01,$F9,$41,$00,$01,$F9,$61,$00,$01,$F9,$79	; $01F46A data
	dc.b $00,$01,$F9,$21,$00,$01,$F9,$41	; $01F47A data
loc_01F482:
	cmpi.b	#$5,(CURRENT_ZONE).w	; $01F482
	bne.s	loc_01F4E2	; $01F488
	move.b	$2C(a0),d0	; $01F48A
	bpl.s	loc_01F4A4	; $01F48E
	move.b	d0,d1	; $01F490
	andi.b	#$F,d1	; $01F492
	move.b	d1,$40(a0)	; $01F496
	move.l	#loc_01F67A,(a0)	; $01F49A
	andi.b	#$70,d0	; $01F4A0
loc_01F4A4:
	move.b	d0,d1	; $01F4A4
	andi.w	#$F,d0	; $01F4A6
	lsl.w	#4,d0	; $01F4AA
	addq.w	#8,d0	; $01F4AC
	move.b	d0,$38(a0)	; $01F4AE
	move.l	#$20684,$C(a0)	; $01F4B2
	move.w	#$4001,$A(a0)	; $01F4BA
	move.b	#$50,$7(a0)	; $01F4C0
	move.b	#$38,$6(a0)	; $01F4C6
	move.l	#$1F991,$30(a0)	; $01F4CC
	move.l	#$1F9BD,$34(a0)	; $01F4D4
	move.b	#$3,$22(a0)	; $01F4DC
loc_01F4E2:
	tst.b	$3A(a0)	; $01F4E2
	beq.s	loc_01F52C	; $01F4E6
	tst.b	$38(a0)	; $01F4E8
	bne.s	loc_01F528	; $01F4EC
	movea.l	$30(a0),a4	; $01F4EE
	tst.b	$2C(a0)	; $01F4F2
	bpl.s	loc_01F524	; $01F4F6
	move.b	$2A(a0),d0	; $01F4F8
	andi.b	#$18,d0	; $01F4FC
	beq.s	loc_01F524	; $01F500
	move.w	($FFFFB010).w,d1	; $01F502
	andi.b	#$8,d0	; $01F506
	bne.s	loc_01F510	; $01F50A
	move.w	($FFFFB05A).w,d1	; $01F50C
loc_01F510:
	cmp.w	$10(a0),d1	; $01F510
	bcc.s	loc_01F524	; $01F514
	movea.l	$34(a0),a4	; $01F516
	bchg	#$0,$2A(a0)	; $01F51A
	addq.b	#1,$22(a0)	; $01F520
loc_01F524:
	bra.w	loc_01F794	; $01F524
loc_01F528:
	subq.b	#1,$38(a0)	; $01F528
loc_01F52C:
	move.b	$2A(a0),d0	; $01F52C
	andi.b	#$18,d0	; $01F530
	beq.s	loc_01F53C	; $01F534
	move.b	#$1,$3A(a0)	; $01F536
loc_01F53C:
	moveq	#$0,d1	; $01F53C
	move.b	$7(a0),d1	; $01F53E
	move.w	#$10,d3	; $01F542
	move.w	$10(a0),d4	; $01F546
	jsr	(SolidObjectTop).l	; $01F54A
	bra.w	Sprite_OnScreen_Test_01AF78	; $01F550
loc_01F554:
	moveq	#$0,d1	; $01F554
	move.b	$7(a0),d1	; $01F556
	move.w	#$10,d3	; $01F55A
	move.w	$10(a0),d4	; $01F55E
	jsr	(SolidObjectTop).l	; $01F562
	move.b	$2A(a0),d0	; $01F568
	andi.b	#$18,d0	; $01F56C
	beq.s	loc_01F5D6	; $01F570
	move.b	($FFFFB037).w,d1	; $01F572
	andi.b	#$8,d0	; $01F576
	bne.s	loc_01F580	; $01F57A
	move.b	($FFFFB081).w,d1	; $01F57C
loc_01F580:
	tst.b	d1	; $01F580
	bpl.s	loc_01F5D6	; $01F582
	bclr	#$3,$2A(a0)	; $01F584
	beq.s	loc_01F596	; $01F58A
	lea	(PLAYER_1).w,a1	; $01F58C
	bclr	#$3,$2A(a1)	; $01F590
loc_01F596:
	bclr	#$4,$2A(a0)	; $01F596
	beq.s	loc_01F5A8	; $01F59C
	lea	(PLAYER_2).w,a1	; $01F59E
	bclr	#$3,$2A(a1)	; $01F5A2
loc_01F5A8:
	lea	(word_01F5FA).l,a4	; $01F5A8
	addq.b	#1,$22(a0)	; $01F5AE
	move.w	#$80,$8(a0)	; $01F5B2
	move.l	#loc_01F5DA,(a0)	; $01F5B8
	jsr	(sub_020D1E).l	; $01F5BE
	move.w	$48(a0),d0	; $01F5C4
	beq.s	loc_01F5D4	; $01F5C8
	movea.w	d0,a1	; $01F5CA
	bclr	#$7,(a1)	; $01F5CC
	clr.w	$48(a0)	; $01F5D0
loc_01F5D4:
	bra.s	loc_01F5DA	; $01F5D4
loc_01F5D6:
	bra.w	Sprite_OnScreen_Test_01AF78	; $01F5D6
loc_01F5DA:
	jsr	(MoveSprite2_01A5A4).l	; $01F5DA
	addi.w	#$18,$1A(a0)	; $01F5E0
	tst.b	$4(a0)	; $01F5E6
	bpl.w	loc_01F5F4	; $01F5EA
	jmp	(Draw_Sprite_01A5CE).l	; $01F5EE
loc_01F5F4:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01F5F4
word_01F5FA:
	dc.b $FC,$00,$F6,$00,$FD,$00,$F6,$00,$FE,$00,$F6,$00,$FF,$00,$F6,$00	; $01F5FA data
	dc.b $01,$00,$F6,$00,$02,$00,$F6,$00,$03,$00,$F6,$00,$04,$00,$F6,$00	; $01F60A data
	dc.b $FC,$40,$F7,$00,$FD,$40,$F7,$00,$FE,$40,$F7,$00,$FF,$40,$F7,$00	; $01F61A data
	dc.b $00,$C0,$F7,$00,$01,$C0,$F7,$00,$02,$C0,$F7,$00,$03,$C0,$F7,$00	; $01F62A data
	dc.b $FC,$80,$F8,$00,$FD,$80,$F8,$00,$FE,$80,$F8,$00,$FF,$80,$F8,$00	; $01F63A data
	dc.b $00,$80,$F8,$00,$01,$80,$F8,$00,$02,$80,$F8,$00,$03,$80,$F8,$00	; $01F64A data
	dc.b $FC,$C0,$F9,$00,$FD,$C0,$F9,$00,$FE,$C0,$F9,$00,$FF,$C0,$F9,$00	; $01F65A data
	dc.b $00,$40,$F9,$00,$01,$40,$F9,$00,$02,$40,$F9,$00,$03,$40,$F9,$00	; $01F66A data
loc_01F67A:
	tst.b	$3A(a0)	; $01F67A
	beq.s	loc_01F6C4	; $01F67E
	tst.b	$38(a0)	; $01F680
	bne.s	loc_01F6C0	; $01F684
	movea.l	$30(a0),a4	; $01F686
	tst.b	$2C(a0)	; $01F68A
	bpl.s	loc_01F6BC	; $01F68E
	move.b	$2A(a0),d0	; $01F690
	andi.b	#$18,d0	; $01F694
	beq.s	loc_01F6BC	; $01F698
	move.w	($FFFFB010).w,d1	; $01F69A
	andi.b	#$8,d0	; $01F69E
	bne.s	loc_01F6A8	; $01F6A2
	move.w	($FFFFB05A).w,d1	; $01F6A4
loc_01F6A8:
	cmp.w	$10(a0),d1	; $01F6A8
	bcc.s	loc_01F6BC	; $01F6AC
	movea.l	$34(a0),a4	; $01F6AE
	bchg	#$0,$2A(a0)	; $01F6B2
	addq.b	#1,$22(a0)	; $01F6B8
loc_01F6BC:
	bra.w	loc_01F794	; $01F6BC
loc_01F6C0:
	subq.b	#1,$38(a0)	; $01F6C0
loc_01F6C4:
	move.b	$40(a0),d0	; $01F6C4
	andi.w	#$F,d0	; $01F6C8
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $01F6CC
	lea	$0(a3,d0.w),a3	; $01F6D0
	tst.b	(a3)	; $01F6D4
	beq.s	loc_01F6E2	; $01F6D6
	move.b	#$1,$3A(a0)	; $01F6D8
	clr.w	$48(a0)	; $01F6DE
loc_01F6E2:
	bra.w	loc_01F53C	; $01F6E2
Obj_PlatformCollapseWait:
	tst.b	$38(a0)	; $01F6E6
	beq.w	Obj_PlatformCollapseFall	; $01F6EA
	tst.b	$3A(a0)	; $01F6EE
	bne.s	Obj_PlatformCollapseWaitHandlePlayer	; $01F6F2
	subq.b	#1,$38(a0)	; $01F6F4
	jmp	(Draw_Sprite_01A5CE).l	; $01F6F8
Obj_PlatformCollapseFall:
	jsr	(MoveSprite_01A584).l	; $01F6FE
	tst.b	$4(a0)	; $01F704
	bpl.s	loc_01F710	; $01F708
	jmp	(Draw_Sprite_01A5CE).l	; $01F70A
loc_01F710:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01F710
Obj_PlatformCollapseWaitHandlePlayer:
	subq.b	#1,$38(a0)	; $01F716
	move.b	$38(a0),d3	; $01F71A
	movea.l	$30(a0),a2	; $01F71E
	moveq	#$0,d1	; $01F722
	move.b	$7(a0),d1	; $01F724
	lea	(PLAYER_1).w,a1	; $01F728
	moveq	#$3,d6	; $01F72C
	bsr.s	Check_CollapsePlayerRelease	; $01F72E
	lea	(PLAYER_2).w,a1	; $01F730
	moveq	#$4,d6	; $01F734
	bsr.s	Check_CollapsePlayerRelease	; $01F736
	bra.w	Sprite_OnScreen_Test_01AF78	; $01F738
Check_CollapsePlayerRelease:
	btst	d6,$2A(a0)	; $01F73C
	beq.s	locret_01F792	; $01F740
	move.w	d1,d2	; $01F742
	add.w	d2,d2	; $01F744
	btst	#$1,$2A(a1)	; $01F746
	bne.s	loc_01F776	; $01F74C
	move.w	$10(a1),d0	; $01F74E
	sub.w	$10(a0),d0	; $01F752
	add.w	d1,d0	; $01F756
	bmi.s	loc_01F776	; $01F758
	cmp.w	d2,d0	; $01F75A
	bcc.s	loc_01F776	; $01F75C
	btst	#$0,$2A(a0)	; $01F75E
	beq.s	loc_01F76A	; $01F764
	neg.w	d0	; $01F766
	add.w	d2,d0	; $01F768
loc_01F76A:
	lsr.w	#4,d0	; $01F76A
	move.b	(a2),d2	; $01F76C
	sub.b	$0(a2,d0.w),d2	; $01F76E
	cmp.b	d2,d3	; $01F772
	bhi.s	locret_01F792	; $01F774
loc_01F776:
	bclr	d6,$2A(a0)	; $01F776
	bclr	#$3,$2A(a1)	; $01F77A
	bclr	#$5,$2A(a1)	; $01F780
	bset	#$1,$2A(a1)	; $01F786
	move.b	#$1,$21(a1)	; $01F78C
locret_01F792:
	rts	; $01F792
loc_01F794:
	move.l	#Obj_PlatformCollapseWait,(a0)	; $01F794
	addq.b	#1,$22(a0)	; $01F79A
	bra.s	loc_01F7AE	; $01F79E
loc_01F7A0:
	move.l	#loc_01F27E,(a0)	; $01F7A0
	addq.b	#2,$22(a0)	; $01F7A6
	movea.l	$30(a0),a4	; $01F7AA
loc_01F7AE:
	moveq	#$0,d0	; $01F7AE
	move.b	$22(a0),d0	; $01F7B0
	add.w	d0,d0	; $01F7B4
	movea.l	$C(a0),a3	; $01F7B6
	adda.w	$0(a3,d0.w),a3	; $01F7BA
	move.w	(a3)+,d1	; $01F7BE
	subq.w	#1,d1	; $01F7C0
	bset	#$5,$4(a0)	; $01F7C2
	move.l	(a0),d4	; $01F7C8
	move.b	$4(a0),d5	; $01F7CA
	movea.l	a0,a1	; $01F7CE
	bra.s	loc_01F7DA	; $01F7D0
loc_01F7D2:
	bsr.w	Create_New_Sprite3_01B458	; $01F7D2
	bne.s	loc_01F810	; $01F7D6
	addq.w	#6,a3	; $01F7D8
loc_01F7DA:
	move.l	d4,(a1)	; $01F7DA
	move.l	a3,$C(a1)	; $01F7DC
	move.b	d5,$4(a1)	; $01F7E0
	move.w	$10(a0),$10(a1)	; $01F7E4
	move.w	$14(a0),$14(a1)	; $01F7EA
	move.w	$A(a0),$A(a1)	; $01F7F0
	move.w	$8(a0),$8(a1)	; $01F7F6
	move.b	$7(a0),$7(a1)	; $01F7FC
	move.b	$6(a0),$6(a1)	; $01F802
	move.b	(a4)+,$38(a1)	; $01F808
	dbf	d1,loc_01F7D2	; $01F80C
loc_01F810:
	jsr	(Draw_Sprite_01A5CE).l	; $01F810
	move.w	$48(a0),d0	; $01F816
	beq.s	loc_01F826	; $01F81A
	movea.w	d0,a1	; $01F81C
	bclr	#$7,(a1)	; $01F81E
	clr.w	$48(a0)	; $01F822
loc_01F826:
	moveq	#$59,d0	; $01F826
	jmp	(loc_00160A).l	; $01F828
byte_01F82E:
	dc.b $30,$2C,$28,$24,$20,$1C,$2E,$2A,$26,$22,$1E,$1A,$2C,$28,$24,$20	; $01F82E data
	dc.b $1C,$18,$2A,$26,$22,$1E,$1A,$16,$28,$24,$20,$1C,$18,$14	; $01F83E data
byte_01F84C:
	dc.b $30,$2C,$28,$24,$20,$1C,$2E,$2A,$26,$22,$1E,$1A,$2C,$28,$24,$20	; $01F84C data
	dc.b $1C,$18,$2A,$26,$22,$1E,$1A,$16,$28,$24,$20,$1C,$18,$14,$12,$10	; $01F85C data
LBZBridgeCollapse_TimerArray:
	dc.b $20,$1C,$18,$14,$10,$0C,$08,$04,$1E,$1A,$16,$12,$0E,$0A,$06,$02	; $01F86C data
LBZBridgeCollapse_TimerFlipArray:
	dc.b $20,$04,$08,$0C,$10,$14,$18,$1C,$02,$06,$0A,$0E,$12,$16,$1A,$1E	; $01F87C data
LBZLedgeCollapse_TimerArray:
	dc.b $20,$18,$10,$08,$1E,$16,$0E,$06,$1C,$14,$0C,$04,$1A,$12	; $01F88C data
byte_01F89A:
	dc.b $20,$1C,$18,$14,$10,$0C,$08,$04,$1E,$1A,$16,$12,$0E,$0A,$06,$02	; $01F89A data
byte_01F8AA:
	dc.b $20,$04,$08,$0C,$10,$14,$18,$1C,$02,$06,$0A,$0E,$12,$16,$1A,$1E	; $01F8AA data
byte_01F8BA:
	dc.b $28,$24,$20,$1C,$18,$14,$10,$0C,$08,$04,$26,$22,$1E,$1A,$16,$12	; $01F8BA data
	dc.b $0E,$0A,$06,$02	; $01F8CA data
byte_01F8CE:
	dc.b $28,$04,$08,$0C,$10,$14,$18,$1C,$20,$24,$02,$06,$0A,$0E,$12,$16	; $01F8CE data
	dc.b $1A,$1E,$22,$26	; $01F8DE data
byte_01F8E2:
	dc.b $1C,$04,$08,$0C,$10,$14,$18,$02,$06,$0A,$0E,$12,$16,$1A,$1E	; $01F8E2 data
byte_01F8F1:
	dc.b $30,$2A,$24,$1E,$18,$12,$0C,$06,$2E,$28,$22,$1C,$16,$10,$0A,$04	; $01F8F1 data
	dc.b $2C,$26,$20,$1A,$14,$0E,$08,$02	; $01F901 data
byte_01F909:
	dc.b $30,$06,$0C,$12,$18,$1E,$24,$2A,$04,$0A,$10,$16,$1C,$22,$28,$2E	; $01F909 data
	dc.b $02,$08,$0E,$14,$1A,$20,$26,$2C	; $01F919 data
byte_01F921:
	dc.b $40,$38,$30,$28,$20,$18,$10,$08,$3E,$36,$2E,$26,$1E,$16,$0E,$06	; $01F921 data
	dc.b $3C,$34,$2C,$24,$1C,$14,$0C,$04,$3A,$32,$2A,$22,$1A,$12,$0A,$02	; $01F931 data
byte_01F941:
	dc.b $40,$08,$10,$18,$20,$28,$30,$38,$06,$0E,$16,$1E,$26,$2E,$36,$3E	; $01F941 data
	dc.b $04,$0C,$14,$1C,$24,$2C,$34,$3C,$02,$0A,$12,$1A,$22,$2A,$32,$3A	; $01F951 data
byte_01F961:
	dc.b $30,$28,$20,$18,$10,$08,$2E,$26,$1E,$16,$0E,$06,$2C,$24,$1C,$14	; $01F961 data
	dc.b $0C,$04,$2A,$22,$1A,$12,$0A,$02	; $01F971 data
byte_01F979:
	dc.b $30,$08,$10,$18,$20,$28,$06,$0E,$16,$1E,$26,$2E,$04,$0C,$14,$1C	; $01F979 data
	dc.b $24,$2C,$02,$0A,$12,$1A,$22,$2A	; $01F989 data
byte_01F991:
	dc.b $28,$24,$20,$1C,$18,$14,$10,$0C,$08,$04,$27,$23,$1F,$1B,$17,$13	; $01F991 data
	dc.b $0F,$0B,$07,$03,$26,$22,$1E,$1A,$16,$12,$0E,$0A,$06,$02,$25,$21	; $01F9A1 data
	dc.b $1D,$19,$15,$11,$0D,$09,$05,$01,$04,$03,$02,$01	; $01F9B1 data
byte_01F9BD:
	dc.b $28,$04,$08,$0C,$10,$14,$18,$1C,$20,$24,$03,$07,$0B,$0F,$13,$17	; $01F9BD data
	dc.b $1B,$1F,$23,$27,$02,$06,$0A,$0E,$12,$16,$1A,$1E,$22,$26,$01,$05	; $01F9CD data
	dc.b $09,$0D,$11,$15,$19,$1D,$21,$25,$01,$02,$03,$04,$00	; $01F9DD data
byte_01F9EA:
	dc.b $1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F	; $01F9EA data
	dc.b $1F,$1F,$1F,$1F,$1F,$1F,$1E,$1E,$1D,$1D,$1C,$1C,$1B,$1B,$1A,$1A	; $01F9FA data
	dc.b $19,$19,$18,$18,$17,$17,$16,$16,$15,$15,$14,$14,$13,$13,$12,$12	; $01FA0A data
	dc.b $11,$11,$10,$10,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E	; $01FA1A data
byte_01FA2A:
	dc.b $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$2F,$2F,$2F,$2F	; $01FA2A data
	dc.b $2F,$2F,$2F,$2F,$2F,$2F,$2F,$2F,$2E,$2E,$2E,$2E,$2E,$2E,$2E,$2E	; $01FA3A data
	dc.b $2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2D,$2C,$2B,$2A	; $01FA4A data
Map_AIZCollapsingPlatform:
	dc.b $00,$08,$00,$08,$00,$52,$00,$52	; $01FA5A data
Frame_21E6D0:
	dc.b $00,$0C,$E0,$0D,$00,$00,$FF,$D0,$E0,$0D,$00,$08,$FF,$F0,$E8,$0C	; $01FA62 data
	dc.b $00,$10,$00,$10,$F0,$0D,$00,$14,$FF,$D0,$F0,$0D,$08,$14,$FF,$F0	; $01FA72 data
	dc.b $F0,$0D,$00,$1C,$00,$10,$00,$0D,$00,$24,$FF,$D0,$00,$0D,$08,$24	; $01FA82 data
	dc.b $FF,$F0,$00,$0D,$08,$24,$00,$10,$10,$0D,$00,$2C,$FF,$D0,$10,$0D	; $01FA92 data
	dc.b $08,$2C,$FF,$F0,$10,$0D,$00,$2C,$00,$10	; $01FAA2 data
Frame_21E71A:
	dc.b $00,$18,$E0,$05,$00,$00,$FF,$D0,$E0,$05,$00,$04,$FF,$E0,$E0,$05	; $01FAAC data
	dc.b $00,$08,$FF,$F0,$E0,$05,$00,$0C,$00,$00,$E8,$04,$00,$10,$00,$10	; $01FABC data
	dc.b $E8,$04,$00,$12,$00,$20,$F0,$05,$00,$14,$FF,$D0,$F0,$05,$00,$18	; $01FACC data
	dc.b $FF,$E0,$F0,$05,$08,$18,$FF,$F0,$F0,$05,$08,$14,$00,$00,$F0,$05	; $01FADC data
	dc.b $00,$1C,$00,$10,$F0,$05,$00,$20,$00,$20,$00,$05,$00,$24,$FF,$D0	; $01FAEC data
	dc.b $00,$05,$00,$28,$FF,$E0,$00,$05,$08,$28,$FF,$F0,$00,$05,$08,$24	; $01FAFC data
	dc.b $00,$00,$00,$05,$08,$28,$00,$10,$00,$05,$08,$24,$00,$20,$10,$05	; $01FB0C data
	dc.b $00,$2C,$FF,$D0,$10,$05,$00,$30,$FF,$E0,$10,$05,$08,$30,$FF,$F0	; $01FB1C data
	dc.b $10,$05,$08,$2C,$00,$00,$10,$05,$00,$2C,$00,$10,$10,$05,$00,$30	; $01FB2C data
	dc.b $00,$20	; $01FB3C data
Map_AIZCollapsingPlatform2:
	dc.b $00,$08,$00,$08,$00,$58,$00,$58	; $01FB3E data
Frame_21E7B4:
	dc.b $00,$0D,$E0,$0D,$00,$00,$FF,$D0,$E0,$0D,$08,$00,$FF,$F0,$E0,$05	; $01FB46 data
	dc.b $00,$08,$00,$10,$E8,$04,$00,$0C,$00,$20,$F0,$0D,$00,$0E,$FF,$D0	; $01FB56 data
	dc.b $F0,$0D,$00,$0E,$FF,$F0,$F0,$0D,$08,$0E,$00,$10,$00,$0D,$00,$16	; $01FB66 data
	dc.b $FF,$D0,$00,$0D,$08,$16,$FF,$F0,$00,$0D,$00,$16,$00,$10,$10,$0D	; $01FB76 data
	dc.b $00,$1E,$FF,$D0,$10,$0D,$08,$1E,$FF,$F0,$10,$0D,$00,$1E,$00,$10	; $01FB86 data
Frame_21E804:
	dc.b $00,$18,$E0,$05,$00,$00,$FF,$D0,$E0,$05,$00,$04,$FF,$E0,$E0,$05	; $01FB96 data
	dc.b $08,$04,$FF,$F0,$E0,$05,$08,$00,$00,$00,$E0,$05,$00,$08,$00,$10	; $01FBA6 data
	dc.b $E8,$04,$00,$0C,$00,$20,$F0,$05,$00,$0E,$FF,$D0,$F0,$05,$00,$12	; $01FBB6 data
	dc.b $FF,$E0,$F0,$05,$00,$0E,$FF,$F0,$F0,$05,$00,$12,$00,$00,$F0,$05	; $01FBC6 data
	dc.b $08,$12,$00,$10,$F0,$05,$08,$0E,$00,$20,$00,$05,$00,$16,$FF,$D0	; $01FBD6 data
	dc.b $00,$05,$00,$1A,$FF,$E0,$00,$05,$08,$1A,$FF,$F0,$00,$05,$08,$16	; $01FBE6 data
	dc.b $00,$00,$00,$05,$00,$16,$00,$10,$00,$05,$00,$1A,$00,$20,$10,$05	; $01FBF6 data
	dc.b $00,$1E,$FF,$D0,$10,$05,$00,$22,$FF,$E0,$10,$05,$08,$22,$FF,$F0	; $01FC06 data
	dc.b $10,$05,$08,$1E,$00,$00,$10,$05,$00,$1E,$00,$10,$10,$05,$00,$22	; $01FC16 data
	dc.b $00,$20	; $01FC26 data
Map_LBZCollapsingBridge:
	dc.b $00,$06,$00,$38,$00,$9A	; $01FC28 data
Frame_21E89C:
	dc.b $00,$08,$F0,$0D,$00,$00,$FF,$C0,$F0,$0D,$00,$00,$FF,$E0,$F0,$0D	; $01FC2E data
	dc.b $00,$00,$00,$00,$F0,$0D,$00,$00,$00,$20,$00,$0D,$00,$08,$FF,$C0	; $01FC3E data
	dc.b $00,$0D,$00,$08,$FF,$E0,$00,$0D,$00,$08,$00,$00,$00,$0D,$00,$08	; $01FC4E data
	dc.b $00,$20	; $01FC5E data
Frame_21E8CE:
	dc.b $00,$10,$F0,$05,$00,$00,$FF,$C0,$F0,$05,$00,$00,$FF,$D0,$F0,$05	; $01FC60 data
	dc.b $00,$00,$FF,$E0,$F0,$05,$00,$00,$FF,$F0,$F0,$05,$00,$00,$00,$00	; $01FC70 data
	dc.b $F0,$05,$00,$00,$00,$10,$F0,$05,$00,$00,$00,$20,$F0,$05,$00,$00	; $01FC80 data
	dc.b $00,$30,$00,$05,$00,$08,$FF,$C0,$00,$05,$08,$08,$FF,$D0,$00,$05	; $01FC90 data
	dc.b $00,$08,$FF,$E0,$00,$05,$08,$08,$FF,$F0,$00,$05,$00,$08,$00,$00	; $01FCA0 data
	dc.b $00,$05,$08,$08,$00,$10,$00,$05,$00,$08,$00,$20,$00,$05,$08,$08	; $01FCB0 data
	dc.b $00,$30	; $01FCC0 data
Frame_21E930:
	dc.b $00,$10,$F0,$05,$00,$00,$00,$30,$F0,$05,$00,$00,$FF,$C0,$F0,$05	; $01FCC2 data
	dc.b $00,$00,$FF,$D0,$F0,$05,$00,$00,$FF,$E0,$F0,$05,$00,$00,$FF,$F0	; $01FCD2 data
	dc.b $F0,$05,$00,$00,$00,$00,$F0,$05,$00,$00,$00,$10,$F0,$05,$00,$00	; $01FCE2 data
	dc.b $00,$20,$00,$05,$00,$08,$FF,$C0,$00,$05,$08,$08,$FF,$D0,$00,$05	; $01FCF2 data
	dc.b $00,$08,$FF,$E0,$00,$05,$08,$08,$FF,$F0,$00,$05,$00,$08,$00,$00	; $01FD02 data
	dc.b $00,$05,$08,$08,$00,$10,$00,$05,$00,$08,$00,$20,$00,$05,$08,$08	; $01FD12 data
	dc.b $00,$30	; $01FD22 data
Map_LBZCollapsingLedge:
	dc.b $00,$06,$00,$32,$00,$32	; $01FD24 data
Frame_21E998:
	dc.b $00,$07,$F0,$0D,$00,$00,$FF,$E0,$F0,$0D,$00,$10,$00,$00,$00,$0D	; $01FD2A data
	dc.b $00,$18,$FF,$E0,$00,$0D,$00,$20,$00,$00,$10,$0D,$00,$28,$FF,$E0	; $01FD3A data
	dc.b $10,$0D,$00,$30,$00,$00,$20,$0D,$00,$30,$FF,$E0	; $01FD4A data
Frame_21E9C4:
	dc.b $00,$0E,$F0,$05,$00,$00,$FF,$E0,$F0,$05,$00,$00,$FF,$F0,$F0,$05	; $01FD56 data
	dc.b $00,$00,$00,$00,$F0,$05,$00,$14,$00,$10,$00,$05,$00,$18,$FF,$E0	; $01FD66 data
	dc.b $00,$05,$00,$1C,$FF,$F0,$00,$05,$00,$20,$00,$00,$00,$05,$00,$24	; $01FD76 data
	dc.b $00,$10,$10,$05,$00,$28,$FF,$E0,$10,$05,$00,$2C,$FF,$F0,$10,$05	; $01FD86 data
	dc.b $00,$30,$00,$00,$10,$05,$00,$34,$00,$10,$20,$05,$00,$30,$FF,$E0	; $01FD96 data
	dc.b $20,$05,$00,$34,$FF,$F0	; $01FDA6 data
Map_HCZCollapsingBridge:
	dc.b $00,$18,$00,$50,$00,$B2,$01,$14,$01,$58,$01,$D2,$02,$4C,$02,$84	; $01FDAC data
	dc.b $02,$84,$02,$E0,$03,$2A,$03,$BC	; $01FDBC data
Frame_21EA32:
	dc.b $00,$09,$F0,$0D,$00,$00,$FF,$C0,$F0,$0D,$00,$00,$FF,$E0,$F0,$0D	; $01FDC4 data
	dc.b $00,$00,$00,$00,$F0,$0D,$00,$00,$00,$20,$00,$05,$00,$08,$FF,$C0	; $01FDD4 data
	dc.b $00,$0D,$00,$0C,$FF,$D0,$00,$0D,$00,$0C,$FF,$F0,$00,$0D,$00,$0C	; $01FDE4 data
	dc.b $00,$10,$00,$05,$00,$0C,$00,$30	; $01FDF4 data
Frame_21EA6A:
	dc.b $00,$10,$F0,$05,$00,$00,$FF,$C0,$F0,$05,$00,$04,$FF,$D0,$F0,$05	; $01FDFC data
	dc.b $00,$00,$FF,$E0,$F0,$05,$00,$04,$FF,$F0,$F0,$05,$00,$00,$00,$00	; $01FE0C data
	dc.b $F0,$05,$00,$04,$00,$10,$F0,$05,$00,$00,$00,$20,$F0,$05,$00,$04	; $01FE1C data
	dc.b $00,$30,$00,$05,$00,$08,$FF,$C0,$00,$05,$00,$0C,$FF,$D0,$00,$05	; $01FE2C data
	dc.b $00,$10,$FF,$E0,$00,$05,$00,$0C,$FF,$F0,$00,$05,$00,$10,$00,$00	; $01FE3C data
	dc.b $00,$05,$00,$0C,$00,$10,$00,$05,$00,$10,$00,$20,$00,$05,$00,$0C	; $01FE4C data
	dc.b $00,$30	; $01FE5C data
Frame_21EACC:
	dc.b $00,$10,$F0,$05,$00,$04,$00,$30,$F0,$05,$00,$00,$FF,$C0,$F0,$05	; $01FE5E data
	dc.b $00,$04,$FF,$D0,$F0,$05,$00,$00,$FF,$E0,$F0,$05,$00,$04,$FF,$F0	; $01FE6E data
	dc.b $F0,$05,$00,$00,$00,$00,$F0,$05,$00,$04,$00,$10,$F0,$05,$00,$00	; $01FE7E data
	dc.b $00,$20,$00,$05,$00,$08,$FF,$C0,$00,$05,$00,$0C,$FF,$D0,$00,$05	; $01FE8E data
	dc.b $00,$10,$FF,$E0,$00,$05,$00,$0C,$FF,$F0,$00,$05,$00,$10,$00,$00	; $01FE9E data
	dc.b $00,$05,$00,$0C,$00,$10,$00,$05,$00,$10,$00,$20,$00,$05,$00,$0C	; $01FEAE data
	dc.b $00,$30	; $01FEBE data
Frame_21EB2E:
	dc.b $00,$0B,$F0,$0D,$00,$00,$FF,$B0,$F0,$0D,$00,$00,$FF,$D0,$F0,$0D	; $01FEC0 data
	dc.b $00,$00,$FF,$F0,$F0,$0D,$00,$00,$00,$10,$F0,$0D,$00,$00,$00,$30	; $01FED0 data
	dc.b $00,$05,$00,$08,$FF,$B0,$00,$0D,$00,$0C,$FF,$C0,$00,$0D,$00,$0C	; $01FEE0 data
	dc.b $FF,$E0,$00,$0D,$00,$0C,$00,$00,$00,$0D,$00,$0C,$00,$20,$00,$05	; $01FEF0 data
	dc.b $00,$0C,$00,$40	; $01FF00 data
Frame_21EB72:
	dc.b $00,$14,$F0,$05,$00,$00,$FF,$B0,$F0,$05,$00,$04,$FF,$C0,$F0,$05	; $01FF04 data
	dc.b $00,$00,$FF,$D0,$F0,$05,$00,$04,$FF,$E0,$F0,$05,$00,$00,$FF,$F0	; $01FF14 data
	dc.b $F0,$05,$00,$04,$00,$00,$F0,$05,$00,$00,$00,$10,$F0,$05,$00,$04	; $01FF24 data
	dc.b $00,$20,$F0,$05,$00,$00,$00,$30,$F0,$05,$00,$04,$00,$40,$00,$05	; $01FF34 data
	dc.b $00,$08,$FF,$B0,$00,$05,$00,$0C,$FF,$C0,$00,$05,$00,$10,$FF,$D0	; $01FF44 data
	dc.b $00,$05,$00,$0C,$FF,$E0,$00,$05,$00,$10,$FF,$F0,$00,$05,$00,$0C	; $01FF54 data
	dc.b $00,$00,$00,$05,$00,$10,$00,$10,$00,$05,$00,$0C,$00,$20,$00,$05	; $01FF64 data
	dc.b $00,$10,$00,$30,$00,$05,$00,$0C,$00,$40	; $01FF74 data
Frame_21EBEC:
	dc.b $00,$14,$F0,$05,$00,$04,$00,$40,$F0,$05,$00,$00,$FF,$B0,$F0,$05	; $01FF7E data
	dc.b $00,$04,$FF,$C0,$F0,$05,$00,$00,$FF,$D0,$F0,$05,$00,$04,$FF,$E0	; $01FF8E data
	dc.b $F0,$05,$00,$00,$FF,$F0,$F0,$05,$00,$04,$00,$00,$F0,$05,$00,$00	; $01FF9E data
	dc.b $00,$10,$F0,$05,$00,$04,$00,$20,$F0,$05,$00,$00,$00,$30,$00,$05	; $01FFAE data
	dc.b $00,$08,$FF,$B0,$00,$05,$00,$0C,$FF,$C0,$00,$05,$00,$10,$FF,$D0	; $01FFBE data
	dc.b $00,$05,$00,$0C,$FF,$E0,$00,$05,$00,$10,$FF,$F0,$00,$05,$00,$0C	; $01FFCE data
	dc.b $00,$00,$00,$05,$00,$10,$00,$10,$00,$05,$00,$0C,$00,$20,$00,$05	; $01FFDE data
	dc.b $00,$10,$00,$30,$00,$05,$00,$0C,$00,$40	; $01FFEE data
Frame_21EC66:
	dc.b $00,$09,$F0,$05,$00,$14,$FF,$C0	; $01FFF8 data

 if * <> $20000
  fatal "Section size changed: General/Objects/Objects_01E000.asm"
 endif
