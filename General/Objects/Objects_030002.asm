; ROM $030002-$032002 (end exclusive)
 if * <> $30002
  fatal "Section start moved: General/Objects/Objects_030002.asm"
 endif

	move.b	d1,$22(a1)	; $030002
	dbf	d1,loc_02FFB2	; $030006
locret_03000A:
	rts	; $03000A
byte_03000C:
	dc.b $E8,$00,$FE,$00,$F5,$00,$F8,$00,$FF,$00,$F4,$00,$E8,$00,$FC,$00	; $03000C data
	dc.b $F8,$00,$F8,$00,$FD,$00,$F6,$00,$08,$00,$03,$00,$F4,$00,$18,$00	; $03001C data
	dc.b $04,$00,$F5,$00,$08,$00,$01,$00,$F6,$00,$18,$00,$02,$00,$F8,$00	; $03002C data
loc_03003C:
	tst.w	$30(a0)	; $03003C
	beq.s	loc_030092	; $030040
	move.w	#$F600,$1A(a0)	; $030042
	subq.w	#1,$30(a0)	; $030048
	bne.s	loc_030092	; $03004C
	move.l	#loc_03014C,(a0)	; $03004E
	lea	(PLAYER_1).w,a1	; $030054
	move.b	#$0,$2E(a1)	; $030058
	move.w	#$0,$18(a1)	; $03005E
	move.w	#$F400,$1A(a1)	; $030064
	move.b	#$0,$40(a1)	; $03006A
	lea	(PLAYER_2).w,a1	; $030070
	move.b	#$0,$2E(a1)	; $030074
	move.w	#$0,$18(a1)	; $03007A
	move.w	#$F400,$1A(a1)	; $030080
	move.b	#$0,$40(a1)	; $030086
	move.w	#$F800,$1A(a0)	; $03008C
loc_030092:
	subi.w	#$A,($FFFFB014).w	; $030092
	subi.w	#$A,($FFFFB05E).w	; $030098
	jsr	(MoveSprite2_01A5A4).l	; $03009E
	addi.w	#$48,$1A(a0)	; $0300A4
	jsr	(Create_New_Sprite3_01B458).l	; $0300AA
	bne.w	loc_0300F6	; $0300B0
	jsr	(loc_001FAE).l	; $0300B4
	move.w	d0,d1	; $0300BA
	move.w	d0,d2	; $0300BC
	bsr.s	sub_0300FC	; $0300BE
	addi.w	#$10,$10(a1)	; $0300C0
	andi.w	#$F,d1	; $0300C6
	lsl.w	#6,d1	; $0300CA
	move.w	d1,$18(a1)	; $0300CC
	move.w	#$F900,$1A(a1)	; $0300D0
	move.w	d0,d2	; $0300D6
	jsr	(Create_New_Sprite3_01B458).l	; $0300D8
	bne.w	loc_0300F6	; $0300DE
	bsr.s	sub_0300FC	; $0300E2
	subi.w	#$10,$10(a1)	; $0300E4
	neg.w	d1	; $0300EA
	move.w	d1,$18(a1)	; $0300EC
	move.w	#$F900,$1A(a1)	; $0300F0
loc_0300F6:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0300F6
sub_0300FC:
	move.l	#loc_02FE00,(a1)	; $0300FC
	move.l	$C(a0),$C(a1)	; $030102
	move.b	#$84,$4(a1)	; $030108
	move.w	$10(a0),$10(a1)	; $03010E
	move.w	$14(a0),$14(a1)	; $030114
	subi.w	#$50,$14(a1)	; $03011A
	move.w	#$380,$8(a1)	; $030120
	move.b	#$18,$7(a1)	; $030126
	move.b	#$18,$6(a1)	; $03012C
	move.w	#$4530,$A(a1)	; $030132
	lsr.w	#4,d2	; $030138
	andi.w	#$3,d2	; $03013A
	bne.s	loc_030146	; $03013E
	move.w	#$45C,$A(a1)	; $030140
loc_030146:
	move.b	d2,$20(a1)	; $030146
	rts	; $03014A
loc_03014C:
	tst.b	$4(a0)	; $03014C
	bmi.s	loc_030190	; $030150
	move.w	#$FFE4,d0	; $030152
	jsr	(loc_00160A).l	; $030156
	move.w	#$FFE3,d0	; $03015C
	jsr	(loc_00160A).l	; $030160
	move.w	#$FFE4,d0	; $030166
	jsr	(loc_00160A).l	; $03016A
	move.b	#$0,(PALETTE_CYCLE_COUNTERS).w	; $030170
	move.w	$48(a0),d0	; $030176
	beq.s	loc_030182	; $03017A
	movea.w	d0,a2	; $03017C
	bclr	#$7,(a2)	; $03017E
loc_030182:
	move.w	#$1E,$30(a0)	; $030182
	move.l	#loc_02FD28,(a0)	; $030188
	rts	; $03018E
loc_030190:
	jsr	(MoveSprite2_01A5A4).l	; $030190
	addi.w	#$48,$1A(a0)	; $030196
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $03019C
Map_HCZWaterWall:
	dc.b $00,$16,$00,$6C,$00,$B6,$00,$BE,$00,$C6,$00,$CE,$00,$D6,$00,$DE	; $0301A2 data
	dc.b $00,$E6,$00,$EE,$00,$F6	; $0301B2 data
Frame_22EE26:
	dc.b $00,$0E,$E0,$0F,$00,$00,$FF,$80,$E0,$0F,$00,$00,$FF,$A0,$E0,$0F	; $0301B8 data
	dc.b $00,$00,$FF,$C0,$E0,$0F,$00,$00,$FF,$E0,$E0,$0F,$00,$00,$00,$00	; $0301C8 data
	dc.b $E0,$0F,$00,$10,$00,$20,$E0,$0F,$00,$20,$00,$40,$00,$0F,$10,$00	; $0301D8 data
	dc.b $FF,$80,$00,$0F,$10,$00,$FF,$A0,$00,$0F,$10,$00,$FF,$C0,$00,$0F	; $0301E8 data
	dc.b $10,$00,$FF,$E0,$00,$0F,$10,$00,$00,$00,$00,$0F,$10,$10,$00,$20	; $0301F8 data
	dc.b $00,$0F,$10,$20,$00,$40	; $030208 data
Frame_22EE7C:
	dc.b $00,$0C,$A0,$0F,$00,$00,$FF,$E0,$A0,$0F,$08,$00,$00,$00,$C0,$0F	; $03020E data
	dc.b $00,$10,$FF,$E0,$C0,$0F,$08,$10,$00,$00,$E0,$0F,$00,$20,$FF,$E0	; $03021E data
	dc.b $E0,$0F,$08,$20,$00,$00,$00,$0F,$00,$20,$FF,$E0,$00,$0F,$08,$20	; $03022E data
	dc.b $00,$00,$20,$0F,$00,$20,$FF,$E0,$20,$0F,$08,$20,$00,$00,$40,$0F	; $03023E data
	dc.b $00,$20,$FF,$E0,$40,$0F,$08,$20,$00,$00	; $03024E data
Frame_22EEC6:
	dc.b $00,$01,$FC,$00,$00,$00,$FF,$FC	; $030258 data
Frame_22EECE:
	dc.b $00,$01,$F8,$05,$00,$1A,$FF,$F8	; $030260 data
Frame_22EED6:
	dc.b $00,$01,$F8,$05,$00,$1E,$FF,$F8	; $030268 data
Frame_22EEDE:
	dc.b $00,$01,$F8,$05,$00,$22,$FF,$F8	; $030270 data
Frame_22EEE6:
	dc.b $00,$01,$FC,$00,$00,$26,$FF,$FC	; $030278 data
Frame_22EEEE:
	dc.b $00,$01,$FC,$00,$00,$27,$FF,$FC	; $030280 data
Frame_22EEF6:
	dc.b $00,$01,$FA,$04,$00,$00,$FF,$F8	; $030288 data
Frame_22EEFE:
	dc.b $00,$01,$EA,$0E,$00,$02,$FF,$F0	; $030290 data
Frame_22EF06:
	dc.b $00,$01,$EA,$0E,$00,$0E,$FF,$F0	; $030298 data
Map_HCZWaterWallDebris:
	dc.b $00,$10,$00,$18,$00,$20,$00,$28,$00,$30,$00,$38,$00,$40,$00,$48	; $0302A0 data
Frame_22EF1E:
	dc.b $00,$01,$F8,$0E,$00,$00,$FF,$F0	; $0302B0 data
Frame_22EF26:
	dc.b $00,$01,$F0,$0F,$00,$0C,$FF,$F0	; $0302B8 data
Frame_22EF2E:
	dc.b $00,$01,$F0,$0B,$00,$1C,$FF,$F0	; $0302C0 data
Frame_22EF36:
	dc.b $00,$01,$F0,$0F,$08,$0C,$FF,$F0	; $0302C8 data
Frame_22EF3E:
	dc.b $00,$01,$F0,$0E,$10,$00,$FF,$F0	; $0302D0 data
Frame_22EF46:
	dc.b $00,$01,$F0,$0F,$18,$0C,$FF,$F0	; $0302D8 data
Frame_22EF4E:
	dc.b $00,$01,$F0,$0B,$08,$1C,$FF,$F8	; $0302E0 data
Frame_22EF56:
	dc.b $00,$01,$F0,$0F,$10,$0C,$FF,$F0	; $0302E8 data
Obj_HCZCGZFan:
	tst.w	($FFFFFFD8).w	; $0302F0
	bne.w	loc_0308AE	; $0302F4
	movea.l	a0,a1	; $0302F8
	tst.b	$2C(a0)	; $0302FA
	bpl.s	loc_030372	; $0302FE
	jsr	(Create_New_Sprite3_01B458).l	; $030300
	bne.w	locret_0303BC	; $030306
	move.l	#loc_0305C0,(a0)	; $03030A
	move.w	$10(a0),$10(a1)	; $030310
	move.w	$10(a0),$40(a0)	; $030316
	move.w	$14(a0),$14(a1)	; $03031C
	addi.w	#$1C,$14(a0)	; $030322
	move.l	#$2FAFE,$C(a0)	; $030328
	move.w	#$43D4,$A(a0)	; $030330
	move.b	#$10,$7(a0)	; $030336
	move.b	#$10,$6(a0)	; $03033C
	move.b	#$4,$4(a0)	; $030342
	move.w	#$280,$8(a0)	; $030348
	move.w	a1,$3C(a0)	; $03034E
	move.b	$2C(a0),d0	; $030352
	andi.w	#$30,d0	; $030356
	add.w	d0,d0	; $03035A
	move.w	d0,$3A(a0)	; $03035C
	move.b	$2C(a0),$2C(a1)	; $030360
	bclr	#$5,$2C(a1)	; $030366
	bset	#$4,$2C(a1)	; $03036C
loc_030372:
	move.l	#$3073C,$C(a1)	; $030372
	move.w	#$240B,$A(a1)	; $03037A
	ori.b	#$4,$4(a1)	; $030380
	move.w	#$200,$8(a1)	; $030386
	move.b	#$10,$7(a1)	; $03038C
	move.b	#$C,$6(a1)	; $030392
	move.w	$10(a1),$40(a1)	; $030398
	move.b	$2C(a1),d0	; $03039E
	andi.w	#$F,d0	; $0303A2
	addq.w	#8,d0	; $0303A6
	lsl.w	#4,d0	; $0303A8
	move.w	d0,$36(a1)	; $0303AA
	addi.w	#$30,d0	; $0303AE
	move.w	d0,$38(a1)	; $0303B2
	move.l	#loc_0303BE,(a1)	; $0303B6
locret_0303BC:
	rts	; $0303BC
loc_0303BE:
	move.b	$2C(a0),d0	; $0303BE
	btst	#$5,d0	; $0303C2
	beq.s	loc_0303DC	; $0303C6
	tst.b	(LEVEL_TRIGGER_ARRAY).w	; $0303C8
	beq.w	loc_0304E4	; $0303CC
	bclr	#$5,$2C(a0)	; $0303D0
	bset	#$4,$2C(a0)	; $0303D6
loc_0303DC:
	tst.b	$42(a0)	; $0303DC
	bne.s	loc_030412	; $0303E0
	btst	#$4,$2C(a0)	; $0303E2
	bne.s	loc_030432	; $0303E8
	subq.w	#1,$30(a0)	; $0303EA
	bpl.s	loc_03040A	; $0303EE
	move.w	#$0,$34(a0)	; $0303F0
	move.w	#$78,$30(a0)	; $0303F6
	bchg	#$0,$32(a0)	; $0303FC
	beq.s	loc_03040A	; $030402
	move.w	#$B4,$30(a0)	; $030404
loc_03040A:
	tst.b	$32(a0)	; $03040A
	beq.w	loc_030432	; $03040E
loc_030412:
	subq.b	#1,$24(a0)	; $030412
	bpl.w	loc_0304E4	; $030416
	cmpi.w	#$400,$34(a0)	; $03041A
	bcc.w	loc_0304E4	; $030420
	addi.w	#$2A,$34(a0)	; $030424
	move.b	$34(a0),$24(a0)	; $03042A
	bra.s	loc_030450	; $030430
loc_030432:
	lea	(PLAYER_1).w,a1	; $030432
	bsr.w	sub_0304EE	; $030436
	lea	(PLAYER_2).w,a1	; $03043A
	bsr.w	sub_0304EE	; $03043E
	subq.b	#1,$24(a0)	; $030442
	bpl.w	loc_030462	; $030446
	move.b	#$0,$24(a0)	; $03044A
loc_030450:
	addq.b	#1,$22(a0)	; $030450
	cmpi.b	#$5,$22(a0)	; $030454
	bcs.s	loc_030462	; $03045A
	move.b	#$0,$22(a0)	; $03045C
loc_030462:
	tst.b	$4(a0)	; $030462
	bpl.s	loc_03047C	; $030466
	move.b	($FFFFFE05).w,d0	; $030468
	addq.b	#1,d0	; $03046C
	andi.b	#$F,d0	; $03046E
	bne.s	loc_03047C	; $030472
	moveq	#-$3F,d0	; $030474
	jsr	(loc_00160A).l	; $030476
loc_03047C:
	btst	#$6,$2C(a0)	; $03047C
	beq.s	loc_0304E4	; $030482
	move.b	($FFFFFE05).w,d0	; $030484
	andi.b	#$3,d0	; $030488
	bne.s	loc_0304E4	; $03048C
	jsr	(Create_New_Sprite_01B450).l	; $03048E
	bne.s	loc_0304E4	; $030494
	move.l	#loc_0305A4,(a1)	; $030496
	move.l	#$2F75A,$C(a1)	; $03049C
	move.w	#$45C,$A(a1)	; $0304A4
	move.b	#$84,$4(a1)	; $0304AA
	move.b	#$4,$7(a1)	; $0304B0
	move.b	#$4,$7(a1)	; $0304B6
	move.w	#$300,$8(a1)	; $0304BC
	move.w	$10(a0),$10(a1)	; $0304C2
	jsr	(loc_001FAE).l	; $0304C8
	andi.w	#$F,d0	; $0304CE
	subq.w	#8,d0	; $0304D2
	add.w	d0,$10(a1)	; $0304D4
	move.w	$14(a0),$14(a1)	; $0304D8
	move.w	#$F800,$1A(a1)	; $0304DE
loc_0304E4:
	move.w	$40(a0),d0	; $0304E4
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $0304E8
sub_0304EE:
	cmpi.b	#$4,$5(a1)	; $0304EE
	bcc.w	locret_03058C	; $0304F4
	move.w	$10(a1),d0	; $0304F8
	sub.w	$10(a0),d0	; $0304FC
	addi.w	#$18,d0	; $030500
	cmpi.w	#$30,d0	; $030504
	bcc.w	locret_03058C	; $030508
	moveq	#$0,d1	; $03050C
	move.b	($FFFFFE84).w,d1	; $03050E
	add.w	$14(a1),d1	; $030512
	add.w	$36(a0),d1	; $030516
	sub.w	$14(a0),d1	; $03051A
	bcs.s	locret_03058C	; $03051E
	cmp.w	$38(a0),d1	; $030520
	bcc.s	locret_03058C	; $030524
	tst.b	$2E(a1)	; $030526
	bne.s	loc_03058E	; $03052A
	sub.w	$36(a0),d1	; $03052C
	bcs.s	loc_030536	; $030530
	not.w	d1	; $030532
	add.w	d1,d1	; $030534
loc_030536:
	add.w	$36(a0),d1	; $030536
	neg.w	d1	; $03053A
	asr.w	#6,d1	; $03053C
	add.w	d1,$14(a1)	; $03053E
	bset	#$1,$2A(a1)	; $030542
	bclr	#$4,$2A(a1)	; $030548
	move.w	#$0,$1A(a1)	; $03054E
	move.b	#$0,$2F(a1)	; $030554
	move.b	#$0,$40(a1)	; $03055A
	btst	#$6,$2C(a0)	; $030560
	bne.s	loc_030596	; $030566
	move.w	#$1,$1C(a1)	; $030568
	tst.b	$27(a1)	; $03056E
	bne.s	locret_03058C	; $030572
	move.b	#$1,$27(a1)	; $030574
	move.b	#$0,$20(a1)	; $03057A
	move.b	#$7F,$30(a1)	; $030580
	move.b	#$8,$31(a1)	; $030586
locret_03058C:
	rts	; $03058C
loc_03058E:
	move.w	#$1,$1C(a1)	; $03058E
	rts	; $030594
loc_030596:
	move.w	#$1,$1C(a1)	; $030596
	move.b	#$F,$20(a1)	; $03059C
	rts	; $0305A2
loc_0305A4:
	move.w	(WATER_LEVEL).w,d0	; $0305A4
	cmp.w	$14(a0),d0	; $0305A8
	bcc.s	loc_0305BA	; $0305AC
	jsr	(MoveSprite2_01A5A4).l	; $0305AE
	jmp	(Draw_Sprite_01A5CE).l	; $0305B4
loc_0305BA:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0305BA
loc_0305C0:
	movea.w	$3C(a0),a1	; $0305C0
	move.w	($FFFFB014).w,d0	; $0305C4
	sub.w	$14(a0),d0	; $0305C8
	bcs.s	loc_0305FE	; $0305CC
	cmpi.w	#$20,d0	; $0305CE
	blt.s	loc_030628	; $0305D2
	tst.b	$42(a1)	; $0305D4
	bne.s	loc_0305EE	; $0305D8
	move.b	#$1,$42(a1)	; $0305DA
	move.w	#$0,$34(a1)	; $0305E0
	moveq	#$58,d0	; $0305E6
	jsr	(loc_00160A).l	; $0305E8
loc_0305EE:
	move.w	$3A(a0),d1	; $0305EE
	cmp.w	$30(a0),d1	; $0305F2
	beq.s	loc_030628	; $0305F6
	addq.w	#8,$30(a0)	; $0305F8
	bra.s	loc_030628	; $0305FC
loc_0305FE:
	cmpi.w	#$FFD0,d0	; $0305FE
	bge.s	loc_030628	; $030602
	tst.b	$42(a1)	; $030604
	beq.s	loc_03061E	; $030608
	move.b	#$0,$42(a1)	; $03060A
	move.b	#$0,$24(a1)	; $030610
	moveq	#$58,d0	; $030616
	jsr	(loc_00160A).l	; $030618
loc_03061E:
	tst.w	$30(a0)	; $03061E
	beq.s	loc_030628	; $030622
	subq.w	#8,$30(a0)	; $030624
loc_030628:
	move.w	$30(a0),d0	; $030628
	btst	#$0,$2A(a0)	; $03062C
	beq.s	loc_030636	; $030632
	neg.w	d0	; $030634
loc_030636:
	add.w	$40(a0),d0	; $030636
	move.w	d0,$10(a0)	; $03063A
	move.w	d0,$10(a1)	; $03063E
	moveq	#$0,d1	; $030642
	move.b	$7(a0),d1	; $030644
	addi.w	#$B,d1	; $030648
	moveq	#$0,d2	; $03064C
	move.b	$6(a0),d2	; $03064E
	move.w	d2,d3	; $030652
	addq.w	#1,d3	; $030654
	move.w	$10(a0),d4	; $030656
	jsr	(SolidObjectFull).l	; $03065A
	move.w	$40(a0),d0	; $030660
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $030664
Obj_HCZLargeFan:
	move.w	($FFFFB010).w,d0	; $03066A
	subi.w	#$20,d0	; $03066E
	cmp.w	$10(a0),d0	; $030672
	bcs.s	loc_03068A	; $030676
	move.w	($FFFFB014).w,d0	; $030678
	subi.w	#$20,d0	; $03067C
	sub.w	$14(a0),d0	; $030680
	cmpi.w	#$40,d0	; $030684
	bcs.s	loc_030696	; $030688
loc_03068A:
	move.b	#$3,($FFFFF7C7).w	; $03068A
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $030690
loc_030696:
	lea	($390900).l,a1	; $030696
	move.w	#$A000,d2	; $03069C
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $0306A0
	move.l	#loc_0306AC,(a0)	; $0306A6
loc_0306AC:
	tst.b	(KOS_MODULES_LEFT).w	; $0306AC
	beq.s	loc_0306B4	; $0306B0
	rts	; $0306B2
loc_0306B4:
	ori.b	#$4,$4(a0)	; $0306B4
	move.w	#$200,$8(a0)	; $0306BA
	move.l	#$307AA,$C(a0)	; $0306C0
	move.w	#$2500,$A(a0)	; $0306C8
	move.b	#$18,$7(a0)	; $0306CE
	move.b	#$20,$6(a0)	; $0306D4
	move.w	#$8,$30(a0)	; $0306DA
	moveq	#$58,d0	; $0306E0
	jsr	(loc_00160A).l	; $0306E2
	move.l	#loc_0306EE,(a0)	; $0306E8
loc_0306EE:
	tst.w	$30(a0)	; $0306EE
	beq.s	loc_030704	; $0306F2
	addq.w	#8,$14(a0)	; $0306F4
	subq.w	#1,$30(a0)	; $0306F8
	bne.s	loc_030704	; $0306FC
	move.b	#$0,($FFFFF7C7).w	; $0306FE
loc_030704:
	move.b	($FFFFFE05).w,d0	; $030704
	andi.b	#$F,d0	; $030708
	bne.s	loc_030716	; $03070C
	moveq	#-$40,d0	; $03070E
	jsr	(loc_00160A).l	; $030710
loc_030716:
	subq.b	#1,$24(a0)	; $030716
	bpl.w	loc_030736	; $03071A
	move.b	#$0,$24(a0)	; $03071E
	addq.b	#1,$22(a0)	; $030724
	cmpi.b	#$5,$22(a0)	; $030728
	bcs.s	loc_030736	; $03072E
	move.b	#$0,$22(a0)	; $030730
loc_030736:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $030736
Map_HCZFan:
	dc.b $00,$0A,$00,$1E,$00,$32,$00,$46,$00,$5A	; $03073C data
Frame_22F3B4:
	dc.b $00,$03,$F4,$0C,$00,$00,$FF,$F0,$FD,$0C,$08,$00,$FF,$F0,$F4,$06	; $030746 data
	dc.b $00,$0C,$FF,$F8	; $030756 data
Frame_22F3C8:
	dc.b $00,$03,$F4,$0C,$18,$00,$FF,$F0,$FD,$0C,$10,$00,$FF,$F0,$F4,$06	; $03075A data
	dc.b $00,$0C,$FF,$F8	; $03076A data
Frame_22F3DC:
	dc.b $00,$03,$F4,$0C,$00,$04,$FF,$F0,$FD,$0C,$08,$04,$FF,$F0,$F4,$06	; $03076E data
	dc.b $00,$0C,$FF,$F8	; $03077E data
Frame_22F3F0:
	dc.b $00,$03,$F4,$0C,$00,$08,$FF,$F0,$FD,$0C,$08,$08,$FF,$F0,$F4,$06	; $030782 data
	dc.b $00,$0C,$FF,$F8	; $030792 data
Frame_22F404:
	dc.b $00,$03,$F4,$0C,$18,$04,$FF,$F0,$FD,$0C,$10,$04,$FF,$F0,$F4,$06	; $030796 data
	dc.b $00,$0C,$FF,$F8	; $0307A6 data
Map_HCZLargeFan:
	dc.b $00,$0A,$00,$3C,$00,$6E,$00,$A0,$00,$D2	; $0307AA data
Frame_22F422:
	dc.b $00,$08,$E7,$06,$00,$00,$FF,$E8,$00,$07,$00,$06,$FF,$E8,$E7,$06	; $0307B4 data
	dc.b $00,$00,$00,$08,$00,$07,$00,$06,$00,$08,$E0,$02,$00,$22,$FF,$FC	; $0307C4 data
	dc.b $F8,$05,$00,$25,$FF,$F8,$F8,$05,$00,$29,$FF,$E8,$F8,$05,$00,$29	; $0307D4 data
	dc.b $00,$08	; $0307E4 data
Frame_22F454:
	dc.b $00,$08,$E0,$07,$18,$06,$FF,$E8,$01,$06,$18,$00,$FF,$E8,$E0,$07	; $0307E6 data
	dc.b $18,$06,$00,$08,$01,$06,$18,$00,$00,$08,$E0,$02,$00,$22,$FF,$FC	; $0307F6 data
	dc.b $F8,$05,$00,$25,$FF,$F8,$F8,$05,$00,$29,$FF,$E8,$F8,$05,$00,$29	; $030806 data
	dc.b $00,$08	; $030816 data
Frame_22F486:
	dc.b $00,$08,$E0,$07,$00,$0E,$FF,$E8,$00,$06,$00,$16,$FF,$E8,$E0,$07	; $030818 data
	dc.b $00,$0E,$00,$08,$00,$06,$00,$16,$00,$08,$E0,$02,$00,$22,$FF,$FC	; $030828 data
	dc.b $F8,$05,$00,$25,$FF,$F8,$F8,$05,$00,$29,$FF,$E8,$F8,$05,$00,$29	; $030838 data
	dc.b $00,$08	; $030848 data
Frame_22F4B8:
	dc.b $00,$08,$E8,$06,$00,$1C,$FF,$E8,$00,$06,$18,$1C,$FF,$E8,$E8,$06	; $03084A data
	dc.b $00,$1C,$00,$08,$00,$06,$18,$1C,$00,$08,$E0,$02,$00,$22,$FF,$FC	; $03085A data
	dc.b $F8,$05,$00,$25,$FF,$F8,$F8,$05,$00,$29,$FF,$E8,$F8,$05,$00,$29	; $03086A data
	dc.b $00,$08	; $03087A data
Frame_22F4EA:
	dc.b $00,$08,$E8,$06,$18,$16,$FF,$E8,$00,$07,$18,$0E,$FF,$E8,$E8,$06	; $03087C data
	dc.b $18,$16,$00,$08,$00,$07,$18,$0E,$00,$08,$E0,$02,$00,$22,$FF,$FC	; $03088C data
	dc.b $F8,$05,$00,$25,$FF,$F8,$F8,$05,$00,$29,$FF,$E8,$F8,$05,$00,$29	; $03089C data
	dc.b $00,$08	; $0308AC data
loc_0308AE:
	move.l	#$309B2,$C(a0)	; $0308AE
	move.w	#$6300,$A(a0)	; $0308B6
	ori.b	#$4,$4(a0)	; $0308BC
	move.w	#$200,$8(a0)	; $0308C2
	move.b	#$10,$7(a0)	; $0308C8
	move.b	#$4,$6(a0)	; $0308CE
	move.b	$2C(a0),d0	; $0308D4
	andi.w	#$F,d0	; $0308D8
	addq.w	#8,d0	; $0308DC
	lsl.w	#4,d0	; $0308DE
	move.w	d0,$36(a0)	; $0308E0
	addi.w	#$30,d0	; $0308E4
	move.w	d0,$38(a0)	; $0308E8
	move.l	#loc_0308F2,(a0)	; $0308EC
loc_0308F2:
	lea	(PLAYER_1).w,a1	; $0308F2
	bsr.w	sub_03091A	; $0308F6
	lea	(PLAYER_2).w,a1	; $0308FA
	bsr.w	sub_03091A	; $0308FE
	addq.b	#1,$22(a0)	; $030902
	cmpi.b	#$3,$22(a0)	; $030906
	bcs.s	loc_030914	; $03090C
	move.b	#$0,$22(a0)	; $03090E
loc_030914:
	jmp	(Draw_Sprite_01A5CE).l	; $030914
sub_03091A:
	cmpi.b	#$4,$5(a1)	; $03091A
	bcc.w	locret_0309B0	; $030920
	tst.b	$2E(a1)	; $030924
	bne.w	locret_0309B0	; $030928
	move.w	$10(a1),d0	; $03092C
	sub.w	$10(a0),d0	; $030930
	addi.w	#$14,d0	; $030934
	cmpi.w	#$28,d0	; $030938
	bcc.s	locret_0309B0	; $03093C
	moveq	#$0,d1	; $03093E
	move.b	($FFFFFE84).w,d1	; $030940
	add.w	$14(a1),d1	; $030944
	add.w	$36(a0),d1	; $030948
	sub.w	$14(a0),d1	; $03094C
	bcs.s	locret_0309B0	; $030950
	cmp.w	$38(a0),d1	; $030952
	bcc.s	locret_0309B0	; $030956
	sub.w	$36(a0),d1	; $030958
	bcs.s	loc_030962	; $03095C
	not.w	d1	; $03095E
	add.w	d1,d1	; $030960
loc_030962:
	add.w	$36(a0),d1	; $030962
	neg.w	d1	; $030966
	asr.w	#6,d1	; $030968
	add.w	d1,$14(a1)	; $03096A
	bset	#$1,$2A(a1)	; $03096E
	bclr	#$4,$2A(a1)	; $030974
	move.w	#$0,$1A(a1)	; $03097A
	move.b	#$0,$2F(a1)	; $030980
	move.b	#$0,$40(a1)	; $030986
	move.w	#$1,$1C(a1)	; $03098C
	tst.b	$27(a1)	; $030992
	bne.s	locret_0309B0	; $030996
	move.b	#$1,$27(a1)	; $030998
	move.b	#$0,$20(a1)	; $03099E
	move.b	#$7F,$30(a1)	; $0309A4
	move.b	#$8,$31(a1)	; $0309AA
locret_0309B0:
	rts	; $0309B0
Map_CGZFan:
	dc.b $00,$06,$00,$14,$00,$22	; $0309B2 data
Frame_22F626:
	dc.b $00,$02,$F4,$0C,$00,$00,$FF,$F0,$FC,$0C,$00,$00,$FF,$F0	; $0309B8 data
Frame_22F634:
	dc.b $00,$02,$F4,$0C,$00,$08,$FF,$F0,$FC,$0C,$00,$04,$FF,$F0	; $0309C6 data
Frame_22F642:
	dc.b $00,$02,$F4,$0C,$00,$04,$FF,$F0,$FC,$0C,$00,$08,$FF,$F0	; $0309D4 data
Obj_HCZHandLauncher:
	ori.b	#$4,$4(a0)	; $0309E2
	move.w	#$200,$8(a0)	; $0309E8
	move.l	#$30D2A,$C(a0)	; $0309EE
	move.w	#$23E4,$A(a0)	; $0309F6
	move.b	#$20,$7(a0)	; $0309FC
	move.b	#$40,$6(a0)	; $030A02
	move.w	$14(a0),$32(a0)	; $030A08
	move.b	#$6,$22(a0)	; $030A0E
	move.w	#$50,$30(a0)	; $030A14
	bset	#$7,$2A(a0)	; $030A1A
	jsr	(Create_New_Sprite3_01B458).l	; $030A20
	bne.s	loc_030A64	; $030A26
	move.l	#loc_030CFE,(a1)	; $030A28
	move.l	#$30D2A,$C(a1)	; $030A2E
	move.w	#$23E4,$A(a1)	; $030A36
	move.b	$4(a0),$4(a1)	; $030A3C
	move.b	#$20,$7(a1)	; $030A42
	move.b	#$30,$7(a1)	; $030A48
	move.w	#$280,$8(a1)	; $030A4E
	move.w	$10(a0),$10(a1)	; $030A54
	move.w	$14(a0),$14(a1)	; $030A5A
	move.w	a0,$3C(a1)	; $030A60
loc_030A64:
	move.l	#loc_030A6A,(a0)	; $030A64
loc_030A6A:
	move.w	$10(a0),d1	; $030A6A
	subi.w	#$20,d1	; $030A6E
	move.w	($FFFFB010).w,d0	; $030A72
	sub.w	d1,d0	; $030A76
	cmpi.w	#$40,d0	; $030A78
	bcs.s	loc_030A8A	; $030A7C
	move.w	($FFFFB05A).w,d0	; $030A7E
	sub.w	d1,d0	; $030A82
	cmpi.w	#$40,d0	; $030A84
	bcc.s	loc_030AE8	; $030A88
loc_030A8A:
	tst.b	$34(a0)	; $030A8A
	beq.s	loc_030AC2	; $030A8E
	move.b	#$7,$22(a0)	; $030A90
	move.w	#$80,$8(a0)	; $030A96
	tst.w	$36(a0)	; $030A9C
	beq.s	loc_030AA8	; $030AA0
	subq.w	#1,$36(a0)	; $030AA2
	bra.s	loc_030AE2	; $030AA6
loc_030AA8:
	tst.w	$30(a0)	; $030AA8
	beq.s	loc_030AB4	; $030AAC
	subq.w	#8,$30(a0)	; $030AAE
	bra.s	loc_030AE2	; $030AB2
loc_030AB4:
	move.l	#loc_030B18,(a0)	; $030AB4
	move.w	#$3B,$36(a0)	; $030ABA
	bra.s	loc_030AE2	; $030AC0
loc_030AC2:
	move.w	#$13,$36(a0)	; $030AC2
	move.b	#$6,$22(a0)	; $030AC8
	move.w	#$200,$8(a0)	; $030ACE
	cmpi.w	#$18,$30(a0)	; $030AD4
	bls.s	loc_030AE2	; $030ADA
	subq.w	#8,$30(a0)	; $030ADC
	bra.s	loc_030AF4	; $030AE0
loc_030AE2:
	bsr.w	sub_030BF2	; $030AE2
	bra.s	loc_030AF4	; $030AE6
loc_030AE8:
	cmpi.w	#$50,$30(a0)	; $030AE8
	beq.s	loc_030AF4	; $030AEE
	addq.w	#8,$30(a0)	; $030AF0
loc_030AF4:
	move.w	$30(a0),d0	; $030AF4
	add.w	$32(a0),d0	; $030AF8
	move.w	d0,$14(a0)	; $030AFC
	move.w	#$20,d1	; $030B00
	move.w	#$11,d3	; $030B04
	move.w	$10(a0),d4	; $030B08
	jsr	(SolidObjectTop).l	; $030B0C
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $030B12
loc_030B18:
	tst.w	$36(a0)	; $030B18
	beq.s	loc_030B28	; $030B1C
	subq.w	#1,$36(a0)	; $030B1E
	bsr.w	sub_030BF2	; $030B22
	bra.s	loc_030B62	; $030B26
loc_030B28:
	cmpi.w	#$50,$30(a0)	; $030B28
	bne.s	loc_030B46	; $030B2E
	move.b	#$0,$34(a0)	; $030B30
	move.l	#loc_030A6A,(a0)	; $030B36
	moveq	#-$4A,d0	; $030B3C
	jsr	(loc_00160A).l	; $030B3E
	bra.s	loc_030B62	; $030B44
loc_030B46:
	cmpi.w	#$18,$30(a0)	; $030B46
	bne.s	loc_030B5E	; $030B4C
	bsr.w	sub_030B8E	; $030B4E
	move.b	#$6,$22(a0)	; $030B52
	move.w	#$200,$8(a0)	; $030B58
loc_030B5E:
	addq.w	#8,$30(a0)	; $030B5E
loc_030B62:
	move.w	$30(a0),d0	; $030B62
	add.w	$32(a0),d0	; $030B66
	move.w	d0,$14(a0)	; $030B6A
	cmpi.w	#$18,$30(a0)	; $030B6E
	bhi.s	loc_030B88	; $030B74
	move.w	#$20,d1	; $030B76
	move.w	#$11,d3	; $030B7A
	move.w	$10(a0),d4	; $030B7E
	jsr	(SolidObjectTop).l	; $030B82
loc_030B88:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $030B88
sub_030B8E:
	lea	(PLAYER_1).w,a1	; $030B8E
	moveq	#$3,d6	; $030B92
	bsr.w	sub_030B9E	; $030B94
	lea	(PLAYER_2).w,a1	; $030B98
	moveq	#$4,d6	; $030B9C
sub_030B9E:
	bclr	d6,$35(a0)	; $030B9E
	beq.s	loc_030BDE	; $030BA2
	move.w	#$1000,$1C(a1)	; $030BA4
	move.w	#$1000,$18(a1)	; $030BAA
	move.w	#$0,$1A(a1)	; $030BB0
	btst	#$0,$2A(a0)	; $030BB6
	beq.s	loc_030BC6	; $030BBC
	neg.w	$1C(a1)	; $030BBE
	neg.w	$18(a1)	; $030BC2
loc_030BC6:
	move.b	#$0,$20(a1)	; $030BC6
	move.b	#$0,$2E(a1)	; $030BCC
	bclr	#$3,$2A(a1)	; $030BD2
	bclr	d6,$2A(a0)	; $030BD8
	rts	; $030BDC
loc_030BDE:
	bclr	d6,$2A(a0)	; $030BDE
	beq.s	locret_030BF0	; $030BE2
	bclr	#$3,$2A(a1)	; $030BE4
	bset	#$1,$2A(a1)	; $030BEA
locret_030BF0:
	rts	; $030BF0
sub_030BF2:
	lea	(PLAYER_1).w,a1	; $030BF2
	moveq	#$3,d6	; $030BF6
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $030BF8
	bsr.w	sub_030C0A	; $030BFC
	lea	(PLAYER_2).w,a1	; $030C00
	moveq	#$4,d6	; $030C04
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $030C06
sub_030C0A:
	btst	d6,$35(a0)	; $030C0A
	beq.s	loc_030C60	; $030C0E
	andi.b	#$70,d0	; $030C10
	beq.s	locret_030C5E	; $030C14
	bclr	d6,$35(a0)	; $030C16
	bclr	d6,$2A(a0)	; $030C1A
	move.w	#$800,$1C(a1)	; $030C1E
	move.w	#$800,$18(a1)	; $030C24
	move.w	#$FC00,$1A(a1)	; $030C2A
	btst	#$0,$2A(a0)	; $030C30
	beq.s	loc_030C40	; $030C36
	neg.w	$1C(a1)	; $030C38
	neg.w	$18(a1)	; $030C3C
loc_030C40:
	move.b	#$0,$2E(a1)	; $030C40
	bclr	#$3,$2A(a1)	; $030C46
	bset	#$1,$2A(a1)	; $030C4C
	tst.b	$35(a0)	; $030C52
	bne.s	locret_030C5E	; $030C56
	move.b	#$0,$34(a0)	; $030C58
locret_030C5E:
	rts	; $030C5E
loc_030C60:
	btst	d6,$2A(a0)	; $030C60
	beq.w	locret_030CFC	; $030C64
	tst.b	$34(a0)	; $030C68
	bne.s	loc_030C80	; $030C6C
	move.w	$10(a1),d0	; $030C6E
	addi.w	#$8,d0	; $030C72
	sub.w	$10(a0),d0	; $030C76
	cmpi.w	#$10,d0	; $030C7A
	bcc.s	locret_030CFC	; $030C7E
loc_030C80:
	tst.b	$2E(a1)	; $030C80
	bne.s	locret_030CFC	; $030C84
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $030C86
	bne.s	locret_030CFC	; $030C8A
	bset	d6,$35(a0)	; $030C8C
	moveq	#$3C,d0	; $030C90
	jsr	(loc_00160A).l	; $030C92
	move.b	#$0,$20(a1)	; $030C98
	move.b	#$13,$1E(a1)	; $030C9E
	move.b	#$9,$1F(a1)	; $030CA4
	bclr	#$2,$2A(a1)	; $030CAA
	cmpi.l	#Obj_Sonic,(a1)	; $030CB0
	beq.s	loc_030CBE	; $030CB6
	move.b	#$F,$1E(a1)	; $030CB8
loc_030CBE:
	move.b	#$1,$2E(a1)	; $030CBE
	bclr	#$5,$2A(a1)	; $030CC4
	move.w	$10(a0),$10(a1)	; $030CCA
	subq.w	#2,$10(a1)	; $030CD0
	move.w	#$1000,$1C(a1)	; $030CD4
	bclr	#$0,$2A(a1)	; $030CDA
	btst	#$0,$2A(a0)	; $030CE0
	beq.s	loc_030CF6	; $030CE6
	addq.w	#4,$10(a1)	; $030CE8
	neg.w	$1C(a1)	; $030CEC
	bset	#$0,$2A(a1)	; $030CF0
loc_030CF6:
	move.b	#$1,$34(a0)	; $030CF6
locret_030CFC:
	rts	; $030CFC
loc_030CFE:
	movea.w	$3C(a0),a1	; $030CFE
	move.w	$14(a1),$14(a0)	; $030D02
	cmpi.w	#$18,$30(a1)	; $030D08
	bls.s	loc_030D12	; $030D0E
	rts	; $030D10
loc_030D12:
	addq.b	#1,$22(a0)	; $030D12
	cmpi.b	#$6,$22(a0)	; $030D16
	bcs.s	loc_030D24	; $030D1C
	move.b	#$0,$22(a0)	; $030D1E
loc_030D24:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $030D24
Map_HCZHandLauncher:
	dc.b $00,$10,$00,$36,$00,$5C,$00,$82,$00,$A8,$00,$CE,$00,$F4,$01,$08	; $030D2A data
Frame_22F9A8:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030D3A data
	dc.b $00,$00,$FF,$E0,$F0,$0C,$00,$04,$00,$00,$F8,$0C,$00,$10,$FF,$F0	; $030D4A data
	dc.b $00,$04,$00,$14,$FF,$F8	; $030D5A data
Frame_22F9CE:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030D60 data
	dc.b $00,$08,$FF,$E0,$F0,$0C,$00,$0C,$00,$00,$F8,$0C,$00,$10,$FF,$F0	; $030D70 data
	dc.b $00,$04,$00,$14,$FF,$F8	; $030D80 data
Frame_22F9F4:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030D86 data
	dc.b $08,$04,$FF,$E0,$F0,$0C,$08,$00,$00,$00,$F8,$0C,$00,$10,$FF,$F0	; $030D96 data
	dc.b $00,$04,$00,$14,$FF,$F8	; $030DA6 data
Frame_22FA1A:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030DAC data
	dc.b $00,$00,$FF,$E0,$F0,$0C,$00,$04,$00,$00,$F8,$0C,$08,$10,$FF,$F0	; $030DBC data
	dc.b $00,$04,$08,$14,$FF,$F8	; $030DCC data
Frame_22FA40:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030DD2 data
	dc.b $00,$08,$FF,$E0,$F0,$0C,$00,$0C,$00,$00,$F8,$0C,$08,$10,$FF,$F0	; $030DE2 data
	dc.b $00,$04,$08,$14,$FF,$F8	; $030DF2 data
Frame_22FA66:
	dc.b $00,$06,$D0,$01,$00,$16,$FF,$FC,$E0,$01,$00,$16,$FF,$FC,$F0,$0C	; $030DF8 data
	dc.b $08,$04,$FF,$E0,$F0,$0C,$08,$00,$00,$00,$F8,$0C,$08,$10,$FF,$F0	; $030E08 data
	dc.b $00,$04,$08,$14,$FF,$F8	; $030E18 data
Frame_22FA8C:
	dc.b $00,$03,$BA,$0A,$00,$18,$FF,$F4,$D0,$01,$00,$16,$FF,$FC,$E0,$01	; $030E1E data
	dc.b $00,$16,$FF,$FC	; $030E2E data
Frame_22FAA0:
	dc.b $00,$01,$C3,$09,$00,$21,$FF,$F4	; $030E32 data
byte_030E3A:
	dc.b $10,$20,$43,$D4,$08,$20,$44,$16	; $030E3A data
Obj_Door:
	moveq	#$0,d0	; $030E42
	move.b	$2C(a0),d0	; $030E44
	bmi.w	loc_030FBE	; $030E48
	move.b	d0,$22(a0)	; $030E4C
	add.w	d0,d0	; $030E50
	add.w	d0,d0	; $030E52
	lea	byte_030E3A(pc,d0.w),a1	; $030E54
	move.b	(a1)+,$7(a0)	; $030E58
	move.b	(a1)+,$6(a0)	; $030E5C
	move.w	(a1)+,$A(a0)	; $030E60
	move.l	#$30F8E,$C(a0)	; $030E64
	ori.b	#$4,$4(a0)	; $030E6C
	move.w	#$300,$8(a0)	; $030E72
	move.w	$14(a0),$32(a0)	; $030E78
	move.w	$10(a0),d2	; $030E7E
	move.w	d2,d3	; $030E82
	subi.w	#$200,d2	; $030E84
	addi.w	#$18,d3	; $030E88
	btst	#$0,$2A(a0)	; $030E8C
	beq.s	loc_030E9C	; $030E92
	subi.w	#$FE18,d2	; $030E94
	addi.w	#$1E8,d3	; $030E98
loc_030E9C:
	move.w	d2,$34(a0)	; $030E9C
	move.w	d3,$36(a0)	; $030EA0
	move.l	#loc_030EAA,(a0)	; $030EA4
loc_030EAA:
	btst	#$0,$2A(a0)	; $030EAA
	bne.s	loc_030EC6	; $030EB0
	move.w	$34(a0),d2	; $030EB2
	move.w	$10(a0),d3	; $030EB6
	tst.b	$38(a0)	; $030EBA
	beq.s	loc_030ED8	; $030EBE
	move.w	$36(a0),d3	; $030EC0
	bra.s	loc_030ED8	; $030EC4
loc_030EC6:
	move.w	$10(a0),d2	; $030EC6
	move.w	$36(a0),d3	; $030ECA
	tst.b	$38(a0)	; $030ECE
	beq.s	loc_030ED8	; $030ED2
	move.w	$34(a0),d2	; $030ED4
loc_030ED8:
	move.w	$32(a0),d4	; $030ED8
	move.w	d4,d5	; $030EDC
	subi.w	#$20,d4	; $030EDE
	addi.w	#$20,d5	; $030EE2
	move.b	#$0,$38(a0)	; $030EE6
	lea	(PLAYER_1).w,a1	; $030EEC
	bsr.s	sub_030F60	; $030EF0
	lea	(PLAYER_2).w,a1	; $030EF2
	bsr.s	sub_030F60	; $030EF6
	tst.b	$38(a0)	; $030EF8
	beq.s	loc_030F1C	; $030EFC
	cmpi.w	#$40,$30(a0)	; $030EFE
	beq.s	loc_030F3C	; $030F04
	addq.w	#8,$30(a0)	; $030F06
	cmpi.w	#$40,$30(a0)	; $030F0A
	bne.s	loc_030F30	; $030F10
	moveq	#$58,d0	; $030F12
	jsr	(loc_00160A).l	; $030F14
	bra.s	loc_030F30	; $030F1A
loc_030F1C:
	tst.w	$30(a0)	; $030F1C
	beq.s	loc_030F3C	; $030F20
	subq.w	#8,$30(a0)	; $030F22
	bne.s	loc_030F30	; $030F26
	moveq	#$58,d0	; $030F28
	jsr	(loc_00160A).l	; $030F2A
loc_030F30:
	move.w	$32(a0),d0	; $030F30
	sub.w	$30(a0),d0	; $030F34
	move.w	d0,$14(a0)	; $030F38
loc_030F3C:
	moveq	#$0,d1	; $030F3C
	move.b	$7(a0),d1	; $030F3E
	addi.w	#$B,d1	; $030F42
	moveq	#$0,d2	; $030F46
	move.b	$6(a0),d2	; $030F48
	move.w	d2,d3	; $030F4C
	addq.w	#1,d3	; $030F4E
	move.w	$10(a0),d4	; $030F50
	jsr	(SolidObjectFull).l	; $030F54
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $030F5A
sub_030F60:
	move.w	$10(a1),d0	; $030F60
	cmp.w	d2,d0	; $030F64
	blt.w	locret_030F8C	; $030F66
	cmp.w	d3,d0	; $030F6A
	bcc.w	locret_030F8C	; $030F6C
	move.w	$14(a1),d0	; $030F70
	cmp.w	d4,d0	; $030F74
	bcs.w	locret_030F8C	; $030F76
	cmp.w	d5,d0	; $030F7A
	bcc.w	locret_030F8C	; $030F7C
	tst.b	$2E(a1)	; $030F80
	bmi.s	locret_030F8C	; $030F84
	move.b	#$1,$38(a0)	; $030F86
locret_030F8C:
	rts	; $030F8C
Map_HCZCNZDoor:
	dc.b $00,$04,$00,$12	; $030F8E data
word_030F92:
	dc.b $00,$02,$E0,$0F,$00,$00,$FF,$F0,$00,$0F,$00,$00,$FF,$F0	; $030F92 data
word_030FA0:
	dc.b $00,$04,$E0,$05,$00,$00,$FF,$F8,$F0,$05,$00,$00,$FF,$F8,$00,$05	; $030FA0 data
	dc.b $00,$00,$FF,$F8,$10,$05,$00,$00,$FF,$F8	; $030FB0 data
byte_030FBA:
	dc.b $20,$08,$44,$16	; $030FBA data
loc_030FBE:
	andi.w	#$7F,d0	; $030FBE
	move.b	d0,$22(a0)	; $030FC2
	add.w	d0,d0	; $030FC6
	add.w	d0,d0	; $030FC8
	lea	byte_030FBA(pc,d0.w),a1	; $030FCA
	move.b	(a1)+,$7(a0)	; $030FCE
	move.b	(a1)+,$6(a0)	; $030FD2
	move.w	(a1)+,$A(a0)	; $030FD6
	move.l	#$310F4,$C(a0)	; $030FDA
	ori.b	#$4,$4(a0)	; $030FE2
	move.w	#$200,$8(a0)	; $030FE8
	move.w	$10(a0),$32(a0)	; $030FEE
	move.w	$14(a0),d2	; $030FF4
	move.w	d2,d3	; $030FF8
	subi.w	#$100,d2	; $030FFA
	addi.w	#$18,d3	; $030FFE
	btst	#$1,$2A(a0)	; $031002
	beq.s	loc_031012	; $031008
	subi.w	#$FF18,d2	; $03100A
	addi.w	#$E8,d3	; $03100E
loc_031012:
	move.w	d2,$34(a0)	; $031012
	move.w	d3,$36(a0)	; $031016
	move.l	#loc_031020,(a0)	; $03101A
loc_031020:
	btst	#$1,$2A(a0)	; $031020
	bne.s	loc_03103C	; $031026
	move.w	$34(a0),d2	; $031028
	move.w	$14(a0),d3	; $03102C
	tst.b	$38(a0)	; $031030
	beq.s	loc_03104E	; $031034
	move.w	$36(a0),d3	; $031036
	bra.s	loc_03104E	; $03103A
loc_03103C:
	move.w	$14(a0),d2	; $03103C
	move.w	$36(a0),d3	; $031040
	tst.b	$38(a0)	; $031044
	beq.s	loc_03104E	; $031048
	move.w	$34(a0),d2	; $03104A
loc_03104E:
	move.w	$32(a0),d4	; $03104E
	move.w	d4,d5	; $031052
	subi.w	#$20,d4	; $031054
	addi.w	#$20,d5	; $031058
	move.b	#$0,$38(a0)	; $03105C
	lea	(PLAYER_1).w,a1	; $031062
	bsr.s	sub_0310C6	; $031066
	lea	(PLAYER_2).w,a1	; $031068
	bsr.s	sub_0310C6	; $03106C
	tst.b	$38(a0)	; $03106E
	beq.s	loc_031082	; $031072
	cmpi.w	#$40,$30(a0)	; $031074
	beq.s	loc_0310A2	; $03107A
	addq.w	#8,$30(a0)	; $03107C
	bra.s	loc_03108C	; $031080
loc_031082:
	tst.w	$30(a0)	; $031082
	beq.s	loc_0310A2	; $031086
	subq.w	#8,$30(a0)	; $031088
loc_03108C:
	move.w	$30(a0),d0	; $03108C
	btst	#$0,$2A(a0)	; $031090
	beq.s	loc_03109A	; $031096
	neg.w	d0	; $031098
loc_03109A:
	add.w	$32(a0),d0	; $03109A
	move.w	d0,$10(a0)	; $03109E
loc_0310A2:
	moveq	#$0,d1	; $0310A2
	move.b	$7(a0),d1	; $0310A4
	addi.w	#$B,d1	; $0310A8
	moveq	#$0,d2	; $0310AC
	move.b	$6(a0),d2	; $0310AE
	move.w	d2,d3	; $0310B2
	addq.w	#1,d3	; $0310B4
	move.w	$10(a0),d4	; $0310B6
	jsr	(SolidObjectFull).l	; $0310BA
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0310C0
sub_0310C6:
	move.w	$14(a1),d0	; $0310C6
	cmp.w	d2,d0	; $0310CA
	blt.w	locret_0310F2	; $0310CC
	cmp.w	d3,d0	; $0310D0
	bcc.w	locret_0310F2	; $0310D2
	move.w	$10(a1),d0	; $0310D6
	cmp.w	d4,d0	; $0310DA
	bcs.w	locret_0310F2	; $0310DC
	cmp.w	d5,d0	; $0310E0
	bcc.w	locret_0310F2	; $0310E2
	tst.b	$2E(a1)	; $0310E6
	bmi.s	locret_0310F2	; $0310EA
	move.b	#$1,$38(a0)	; $0310EC
locret_0310F2:
	rts	; $0310F2
Map_CNZDoorHorizontal:
	dc.b $00,$02	; $0310F4 data
word_0310F6:
	dc.b $00,$04,$F8,$05,$00,$00,$FF,$E0,$F8,$05,$00,$00,$FF,$F0,$F8,$05	; $0310F6 data
	dc.b $00,$00,$00,$00,$F8,$05,$00,$00,$00,$10	; $031106 data
word_031110:
	dc.b $0B,$28,$0C,$D8,$0B,$A8,$0C,$D8,$0B,$A8,$0C,$D8,$0E,$A8,$10,$58	; $031110 data
	dc.b $11,$A8,$12,$D8,$19,$28,$19,$D8,$21,$A8,$23,$58,$21,$A8,$23,$58	; $031120 data
	dc.b $22,$A8,$24,$58,$23,$A8,$25,$58,$25,$28,$26,$D8,$26,$A8,$27,$D8	; $031130 data
	dc.b $26,$A8,$29,$58,$27,$28,$28,$D8,$33,$28,$34,$58,$33,$28,$33,$D8	; $031140 data
Obj_HCZConveyorBelt:
	lea	(CONVEYOR_BELT_LOAD_ARRAY).w,a1	; $031150
	moveq	#$0,d0	; $031154
	move.b	$2C(a0),d0	; $031156
	tst.b	$0(a1,d0.w)	; $03115A
	beq.s	loc_031172	; $03115E
	move.w	$48(a0),d0	; $031160
	beq.s	loc_03116C	; $031164
	movea.w	d0,a2	; $031166
	bclr	#$7,(a2)	; $031168
loc_03116C:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03116C
loc_031172:
	move.b	#$1,$0(a1,d0.w)	; $031172
	andi.w	#$F,d0	; $031178
	lsl.w	#2,d0	; $03117C
	lea	word_031110(pc,d0.w),a1	; $03117E
	move.w	(a1)+,d0	; $031182
	move.w	d0,$3C(a0)	; $031184
	btst	#$0,$2A(a0)	; $031188
	bne.s	loc_031192	; $03118E
	subq.w	#8,d0	; $031190
loc_031192:
	move.w	d0,$40(a0)	; $031192
	move.w	(a1)+,d0	; $031196
	move.w	d0,$3E(a0)	; $031198
	btst	#$0,$2A(a0)	; $03119C
	beq.s	loc_0311A6	; $0311A2
	addq.w	#8,d0	; $0311A4
loc_0311A6:
	move.w	d0,$42(a0)	; $0311A6
	move.l	#loc_0311B0,(a0)	; $0311AA
loc_0311B0:
	lea	$32(a0),a2	; $0311B0
	lea	(PLAYER_1).w,a1	; $0311B4
	move.w	(CTRL_1_HELD_LOGICAL).w,d1	; $0311B8
	moveq	#$0,d2	; $0311BC
	bsr.s	sub_031212	; $0311BE
	addq.w	#1,a2	; $0311C0
	lea	(PLAYER_2).w,a1	; $0311C2
	move.w	(CTRL_2_HELD_LOGICAL).w,d1	; $0311C6
	moveq	#$1,d2	; $0311CA
	bsr.s	sub_031212	; $0311CC
	move.w	(CAMERA_X_POS_COARSE_BACK).w,d1	; $0311CE
	move.w	$3C(a0),d0	; $0311D2
	andi.w	#$FF80,d0	; $0311D6
	subi.w	#$280,d0	; $0311DA
	cmp.w	d0,d1	; $0311DE
	bcs.s	loc_0311F0	; $0311E0
	move.w	$3E(a0),d0	; $0311E2
	andi.w	#$FF80,d0	; $0311E6
	cmp.w	d0,d1	; $0311EA
	bhi.s	loc_0311F0	; $0311EC
	rts	; $0311EE
loc_0311F0:
	lea	(CONVEYOR_BELT_LOAD_ARRAY).w,a1	; $0311F0
	moveq	#$0,d0	; $0311F4
	move.b	$2C(a0),d0	; $0311F6
	move.b	#$0,$0(a1,d0.w)	; $0311FA
	move.w	$48(a0),d0	; $031200
	beq.s	loc_03120C	; $031204
	movea.w	d0,a2	; $031206
	bclr	#$7,(a2)	; $031208
loc_03120C:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03120C
sub_031212:
	tst.b	(a2)	; $031212
	beq.w	loc_03130E	; $031214
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $031218
	bne.w	loc_0312C0	; $03121C
	cmpi.b	#$4,$5(a1)	; $031220
	bcc.w	loc_0312C0	; $031226
	btst	#$A,d1	; $03122A
	beq.s	loc_03124C	; $03122E
	subq.w	#1,$10(a1)	; $031230
	subq.b	#1,$6(a2)	; $031234
	bpl.s	loc_03124C	; $031238
	move.b	#$7,$6(a2)	; $03123A
	addi.b	#$10,$8(a2)	; $031240
	andi.b	#$10,$8(a2)	; $031246
loc_03124C:
	btst	#$B,d1	; $03124C
	beq.s	loc_03126E	; $031250
	addq.w	#1,$10(a1)	; $031252
	subq.b	#1,$6(a2)	; $031256
	bpl.s	loc_03126E	; $03125A
	move.b	#$7,$6(a2)	; $03125C
	addi.b	#$10,$8(a2)	; $031262
	andi.b	#$10,$8(a2)	; $031268
loc_03126E:
	andi.w	#$70,d1	; $03126E
	bne.w	loc_0312AC	; $031272
	moveq	#$2,d0	; $031276
	btst	#$0,$2A(a0)	; $031278
	beq.s	loc_031282	; $03127E
	neg.w	d0	; $031280
loc_031282:
	add.w	d0,$10(a1)	; $031282
	move.w	$10(a1),d0	; $031286
	cmp.w	$40(a0),d0	; $03128A
	bcs.s	loc_0312C0	; $03128E
	cmp.w	$42(a0),d0	; $031290
	bcc.s	loc_0312C0	; $031294
	bsr.w	sub_031446	; $031296
	moveq	#$0,d0	; $03129A
	move.b	$22(a1),d0	; $03129C
	move.l	a2,-(a7)	; $0312A0
	jsr	(loc_0137B2).l	; $0312A2
	movea.l	(a7)+,a2	; $0312A8
	rts	; $0312AA
loc_0312AC:
	move.w	#$FB00,$1A(a1)	; $0312AC
	btst	#$6,$2A(a1)	; $0312B2
	beq.s	loc_0312C0	; $0312B8
	move.w	#$FE00,$1A(a1)	; $0312BA
loc_0312C0:
	clr.b	(a2)	; $0312C0
	move.b	#$3C,$2(a2)	; $0312C2
	btst	#$6,$2A(a1)	; $0312C8
	beq.s	loc_0312D6	; $0312CE
	move.b	#$5A,$2(a2)	; $0312D0
loc_0312D6:
	andi.b	#$FC,$2E(a1)	; $0312D6
	bset	#$1,$2A(a1)	; $0312DC
	move.b	#$1,$40(a1)	; $0312E2
	move.b	#$E,$1E(a1)	; $0312E8
	move.b	#$7,$1F(a1)	; $0312EE
	move.b	#$2,$20(a1)	; $0312F4
	bset	#$2,$2A(a1)	; $0312FA
	bclr	#$4,$2A(a1)	; $031300
	move.b	#$0,$27(a1)	; $031306
	rts	; $03130C
loc_03130E:
	tst.b	$2(a2)	; $03130E
	beq.s	loc_03131A	; $031312
	subq.b	#1,$2(a2)	; $031314
	rts	; $031318
loc_03131A:
	move.w	$10(a1),d0	; $03131A
	cmp.w	$40(a0),d0	; $03131E
	bcs.w	locret_0313C0	; $031322
	cmp.w	$42(a0),d0	; $031326
	bcc.w	locret_0313C0	; $03132A
	cmpi.w	#$1,$1C(a1)	; $03132E
	beq.w	loc_0313C2	; $031334
	move.w	$14(a0),d0	; $031338
	addi.w	#$14,d0	; $03133C
	cmp.w	$14(a1),d0	; $031340
	bcc.s	locret_0313C0	; $031344
	addi.w	#$10,d0	; $031346
	cmp.w	$14(a1),d0	; $03134A
	bcs.s	locret_0313C0	; $03134E
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $031350
	bne.s	locret_0313C0	; $031354
	cmpi.b	#$4,$5(a1)	; $031356
	bcc.s	locret_0313C0	; $03135C
	tst.b	$2E(a1)	; $03135E
	bne.s	locret_0313C0	; $031362
	tst.w	$1A(a1)	; $031364
	bmi.s	locret_0313C0	; $031368
	clr.w	$18(a1)	; $03136A
	clr.w	$1A(a1)	; $03136E
	clr.w	$1C(a1)	; $031372
	andi.b	#$FC,$4(a1)	; $031376
	move.w	$14(a0),d0	; $03137C
	addi.w	#$14,d0	; $031380
	move.w	d0,$14(a1)	; $031384
	move.b	#$0,$20(a1)	; $031388
	move.b	#$3,$2E(a1)	; $03138E
	move.b	#$63,$22(a1)	; $031394
	move.b	#$0,$4(a2)	; $03139A
	move.b	#$0,$6(a2)	; $0313A0
	move.b	#$0,$8(a2)	; $0313A6
	move.b	#$1,(a2)	; $0313AC
	moveq	#$0,d0	; $0313B0
	move.b	$22(a1),d0	; $0313B2
	move.l	a2,-(a7)	; $0313B6
	jsr	(loc_0137B2).l	; $0313B8
	movea.l	(a7)+,a2	; $0313BE
locret_0313C0:
	rts	; $0313C0
loc_0313C2:
	move.w	$14(a0),d0	; $0313C2
	subi.w	#$14,d0	; $0313C6
	cmp.w	$14(a1),d0	; $0313CA
	bcc.s	locret_0313C0	; $0313CE
	addi.w	#$10,d0	; $0313D0
	cmp.w	$14(a1),d0	; $0313D4
	bcs.s	locret_0313C0	; $0313D8
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0313DA
	bne.s	locret_0313C0	; $0313DE
	cmpi.b	#$4,$5(a1)	; $0313E0
	bcc.s	locret_0313C0	; $0313E6
	tst.b	$2E(a1)	; $0313E8
	bne.s	locret_0313C0	; $0313EC
	clr.w	$18(a1)	; $0313EE
	clr.w	$1A(a1)	; $0313F2
	clr.w	$1C(a1)	; $0313F6
	andi.b	#$FC,$4(a1)	; $0313FA
	move.w	$14(a0),d0	; $031400
	subi.w	#$14,d0	; $031404
	move.w	d0,$14(a1)	; $031408
	move.b	#$0,$20(a1)	; $03140C
	move.b	#$3,$2E(a1)	; $031412
	move.b	#$65,$22(a1)	; $031418
	move.b	#$80,$4(a2)	; $03141E
	move.b	#$0,$6(a2)	; $031424
	move.b	#$0,$8(a2)	; $03142A
	move.b	#$1,(a2)	; $031430
	moveq	#$0,d0	; $031434
	move.b	$22(a1),d0	; $031436
	move.l	a2,-(a7)	; $03143A
	jsr	(loc_0137B2).l	; $03143C
	movea.l	(a7)+,a2	; $031442
	rts	; $031444
sub_031446:
	tst.w	$1C(a1)	; $031446
	bne.s	loc_03146C	; $03144A
	move.b	$4(a2),d0	; $03144C
	beq.s	loc_03146A	; $031450
	bpl.s	loc_03145E	; $031452
	addi.b	#$6,d0	; $031454
	bcc.s	loc_03145C	; $031458
	moveq	#$0,d0	; $03145A
loc_03145C:
	bra.s	loc_031466	; $03145C
loc_03145E:
	subi.b	#$6,d0	; $03145E
	bcc.s	loc_031466	; $031462
	moveq	#$0,d0	; $031464
loc_031466:
	move.b	d0,$4(a2)	; $031466
loc_03146A:
	bra.s	loc_031496	; $03146A
loc_03146C:
	clr.w	$1C(a1)	; $03146C
	move.b	$4(a2),d0	; $031470
	subi.b	#$80,d0	; $031474
	beq.s	loc_031496	; $031478
	bpl.s	loc_031486	; $03147A
	addi.b	#$6,d0	; $03147C
	bcc.s	loc_031484	; $031480
	moveq	#$0,d0	; $031482
loc_031484:
	bra.s	loc_03148E	; $031484
loc_031486:
	subi.b	#$6,d0	; $031486
	bcc.s	loc_03148E	; $03148A
	moveq	#$0,d0	; $03148C
loc_03148E:
	addi.b	#$80,d0	; $03148E
	move.b	d0,$4(a2)	; $031492
loc_031496:
	moveq	#$0,d0	; $031496
	move.b	$4(a2),d0	; $031498
	lsr.b	#4,d0	; $03149C
	add.b	$8(a2),d0	; $03149E
	move.b	byte_0314BE(pc,d0.w),d1	; $0314A2
	move.b	d1,$22(a1)	; $0314A6
	andi.w	#$F,d0	; $0314AA
	move.b	byte_0314DE(pc,d0.w),d1	; $0314AE
	ext.w	d1	; $0314B2
	add.w	$14(a0),d1	; $0314B4
	move.w	d1,$14(a1)	; $0314B8
	rts	; $0314BC
byte_0314BE:
	dc.b $94,$63,$64,$64,$65,$65,$65,$66,$66,$66,$66,$67,$67,$67,$68,$68	; $0314BE data
	dc.b $95,$63,$64,$64,$65,$65,$65,$66,$66,$66,$66,$67,$67,$67,$68,$68	; $0314CE data
byte_0314DE:
	dc.b $14,$14,$0B,$0B,$F1,$F1,$F1,$EC,$EC,$EC,$EC,$F4,$F4,$F4,$FE,$FE	; $0314DE data
Obj_HCZConveryorSpike:
	moveq	#$0,d0	; $0314EE
	move.b	$2C(a0),d0	; $0314F0
	andi.w	#$F,d0	; $0314F4
	lsl.w	#2,d0	; $0314F8
	lea	word_031110(pc),a1	; $0314FA
	lea	$0(a1,d0.w),a1	; $0314FE
	move.w	(a1)+,$3C(a0)	; $031502
	move.w	(a1)+,$3E(a0)	; $031506
	move.l	#$316F0,$C(a0)	; $03150A
	move.w	#$243E,$A(a0)	; $031512
	ori.b	#$4,$4(a0)	; $031518
	move.w	#$280,$8(a0)	; $03151E
	move.b	#$C,$7(a0)	; $031524
	move.b	#$C,$6(a0)	; $03152A
	move.b	#$8B,$28(a0)	; $031530
	move.w	$10(a0),$30(a0)	; $031536
	move.w	$14(a0),$32(a0)	; $03153C
	btst	#$0,$2A(a0)	; $031542
	beq.s	loc_03155A	; $031548
	addi.w	#$18,$14(a0)	; $03154A
	move.l	#loc_0315BE,(a0)	; $031550
	bra.w	loc_0315BE	; $031556
loc_03155A:
	subi.w	#$18,$14(a0)	; $03155A
	move.w	#$40,$26(a0)	; $031560
	move.l	#loc_03156C,(a0)	; $031566
loc_03156C:
	addq.w	#2,$10(a0)	; $03156C
	move.w	$10(a0),d0	; $031570
	cmp.w	$3E(a0),d0	; $031574
	bne.s	loc_031586	; $031578
	move.l	#loc_03158A,(a0)	; $03157A
	move.w	$10(a0),$30(a0)	; $031580
loc_031586:
	bra.w	loc_031612	; $031586
loc_03158A:
	subq.w	#2,$26(a0)	; $03158A
	andi.w	#$7E,$26(a0)	; $03158E
	move.w	$26(a0),d0	; $031594
	bne.s	loc_0315A0	; $031598
	move.l	#loc_0315BE,(a0)	; $03159A
loc_0315A0:
	lea	word_031650(pc),a1	; $0315A0
	move.w	$0(a1,d0.w),d1	; $0315A4
	move.w	$20(a1,d0.w),d2	; $0315A8
	add.w	$30(a0),d1	; $0315AC
	add.w	$32(a0),d2	; $0315B0
	move.w	d1,$10(a0)	; $0315B4
	move.w	d2,$14(a0)	; $0315B8
	bra.s	loc_031612	; $0315BC
loc_0315BE:
	subq.w	#2,$10(a0)	; $0315BE
	move.w	$10(a0),d0	; $0315C2
	cmp.w	$3C(a0),d0	; $0315C6
	bne.s	loc_0315D8	; $0315CA
	move.l	#loc_0315DA,(a0)	; $0315CC
	move.w	$10(a0),$30(a0)	; $0315D2
loc_0315D8:
	bra.s	loc_031612	; $0315D8
loc_0315DA:
	subq.w	#2,$26(a0)	; $0315DA
	andi.w	#$7E,$26(a0)	; $0315DE
	move.w	$26(a0),d0	; $0315E4
	cmpi.w	#$40,$26(a0)	; $0315E8
	bne.s	loc_0315F6	; $0315EE
	move.l	#loc_03156C,(a0)	; $0315F0
loc_0315F6:
	lea	word_031650(pc),a1	; $0315F6
	move.w	$0(a1,d0.w),d1	; $0315FA
	move.w	$20(a1,d0.w),d2	; $0315FE
	add.w	$30(a0),d1	; $031602
	add.w	$32(a0),d2	; $031606
	move.w	d1,$10(a0)	; $03160A
	move.w	d2,$14(a0)	; $03160E
loc_031612:
	move.w	(CAMERA_X_POS_COARSE_BACK).w,d1	; $031612
	move.w	$3C(a0),d0	; $031616
	andi.w	#$FF80,d0	; $03161A
	subi.w	#$280,d0	; $03161E
	cmp.w	d0,d1	; $031622
	bcs.s	loc_03163E	; $031624
	move.w	$3E(a0),d0	; $031626
	andi.w	#$FF80,d0	; $03162A
	cmp.w	d0,d1	; $03162E
	bhi.s	loc_03163E	; $031630
	jsr	(Add_SpriteToCollisionResponseList).l	; $031632
	jmp	(Draw_Sprite_01A5CE).l	; $031638
loc_03163E:
	move.w	$48(a0),d0	; $03163E
	beq.s	loc_03164A	; $031642
	movea.w	d0,a2	; $031644
	bclr	#$7,(a2)	; $031646
loc_03164A:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03164A
word_031650:
	dc.b $00,$00,$00,$02,$00,$04,$00,$06,$00,$09,$00,$0B,$00,$0D,$00,$0F	; $031650 data
	dc.b $00,$10,$00,$12,$00,$13,$00,$15,$00,$16,$00,$16,$00,$17,$00,$17	; $031660 data
	dc.b $00,$18,$00,$17,$00,$17,$00,$16,$00,$16,$00,$15,$00,$13,$00,$12	; $031670 data
	dc.b $00,$10,$00,$0F,$00,$0D,$00,$0B,$00,$09,$00,$06,$00,$04,$00,$02	; $031680 data
	dc.b $00,$00,$FF,$FD,$FF,$FB,$FF,$F9,$FF,$F6,$FF,$F4,$FF,$F2,$FF,$F0	; $031690 data
	dc.b $FF,$EF,$FF,$ED,$FF,$EC,$FF,$EA,$FF,$E9,$FF,$E9,$FF,$E8,$FF,$E8	; $0316A0 data
	dc.b $FF,$E8,$FF,$E8,$FF,$E8,$FF,$E9,$FF,$E9,$FF,$EA,$FF,$EC,$FF,$ED	; $0316B0 data
	dc.b $FF,$EF,$FF,$F0,$FF,$F2,$FF,$F4,$FF,$F6,$FF,$F9,$FF,$FB,$FF,$FD	; $0316C0 data
	dc.b $00,$00,$00,$02,$00,$04,$00,$06,$00,$09,$00,$0B,$00,$0D,$00,$0F	; $0316D0 data
	dc.b $00,$10,$00,$12,$00,$13,$00,$15,$00,$16,$00,$16,$00,$17,$00,$17	; $0316E0 data
Map_HCZConveyorSpike:
	dc.b $00,$02	; $0316F0 data
Frame_230360:
	dc.b $00,$01,$F4,$0A,$00,$00,$FF,$F4	; $0316F2 data
Obj_CNZBalloon:
	move.l	#$31894,$C(a0)	; $0316FA
	move.w	#$351,$A(a0)	; $031702
	ori.b	#$4,$4(a0)	; $031708
	move.w	#$280,$8(a0)	; $03170E
	move.b	#$10,$7(a0)	; $031714
	move.b	#$20,$6(a0)	; $03171A
	move.b	#$D7,$28(a0)	; $031720
	move.w	$14(a0),$32(a0)	; $031726
	move.b	$2C(a0),d0	; $03172C
	add.b	d0,d0	; $031730
	andi.b	#$E,d0	; $031732
	move.b	d0,$20(a0)	; $031736
	jsr	(loc_001FAE).l	; $03173A
	move.b	d0,$26(a0)	; $031740
	move.l	#loc_03174A,(a0)	; $031744
loc_03174A:
	tst.b	$29(a0)	; $03174A
	beq.s	loc_03176C	; $03174E
	lea	(PLAYER_1).w,a1	; $031750
	bclr	#$0,$29(a0)	; $031754
	beq.s	loc_03175E	; $03175A
	bsr.s	sub_0317A4	; $03175C
loc_03175E:
	lea	(PLAYER_2).w,a1	; $03175E
	bclr	#$1,$29(a0)	; $031762
	beq.s	loc_03176C	; $031768
	bsr.s	sub_0317A4	; $03176A
loc_03176C:
	lea	(Ani_CNZBalloon).l,a1	; $03176C
	jsr	(Animate_Sprite_01A5E4).l	; $031772
	tst.b	(Data_000005).w	; $031778
	beq.s	loc_031784	; $03177C
	move.w	#$7F00,$10(a0)	; $03177E
loc_031784:
	moveq	#$0,d0	; $031784
	move.b	$26(a0),d0	; $031786
	addq.b	#1,$26(a0)	; $03178A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03178E
	asr.w	#5,d0	; $031794
	add.w	$32(a0),d0	; $031796
	move.w	d0,$14(a0)	; $03179A
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $03179E
sub_0317A4:
	move.w	#$F900,$1A(a1)	; $0317A4
	bset	#$1,$2A(a1)	; $0317AA
	bclr	#$4,$2A(a1)	; $0317B0
	bclr	#$5,$2A(a1)	; $0317B6
	clr.b	$40(a1)	; $0317BC
	move.b	#$0,$2E(a1)	; $0317C0
	bset	#$0,$20(a0)	; $0317C6
	tst.b	$2C(a0)	; $0317CC
	bpl.s	loc_0317F8	; $0317D0
	move.w	#$FC80,$1A(a1)	; $0317D2
	tst.b	$34(a0)	; $0317D8
	bne.s	loc_0317F8	; $0317DC
	lea	(word_03184A).l,a2	; $0317DE
	bsr.s	sub_03180E	; $0317E4
	bsr.s	sub_03180E	; $0317E6
	bsr.s	sub_03180E	; $0317E8
	bsr.s	sub_03180E	; $0317EA
	move.w	$10(a0),$10(a1)	; $0317EC
	move.w	$14(a0),$14(a1)	; $0317F2
loc_0317F8:
	tst.b	$34(a0)	; $0317F8
	bne.s	locret_03180C	; $0317FC
	moveq	#$77,d0	; $0317FE
	jsr	(loc_00160A).l	; $031800
	move.b	#$1,$34(a0)	; $031806
locret_03180C:
	rts	; $03180C
sub_03180E:
	jsr	(Create_New_Sprite_01B450).l	; $03180E
	bne.s	locret_031848	; $031814
	move.l	#Obj_Bubbler,(a1)	; $031816
	move.w	$10(a0),$10(a1)	; $03181C
	jsr	(loc_001FAE).l	; $031822
	move.w	d0,d1	; $031828
	andi.w	#$F,d0	; $03182A
	subq.w	#8,d0	; $03182E
	add.w	d0,$10(a1)	; $031830
	move.w	$14(a0),$14(a1)	; $031834
	andi.w	#$F,d1	; $03183A
	subq.w	#8,d1	; $03183E
	add.w	d1,$14(a1)	; $031840
	move.b	(a2)+,$2C(a1)	; $031844
locret_031848:
	rts	; $031848
word_03184A:
	dc.b $00,$00,$01,$03	; $03184A data
Ani_CNZBalloon:
	dc.b $00,$14,$00,$1A,$00,$1E,$00,$24,$00,$28,$00,$2E,$00,$32,$00,$38	; $03184E data
	dc.b $00,$3C,$00,$42	; $03185E data
byte_031862:
	dc.b $07,$00,$01,$02,$01,$FF	; $031862 data
byte_031868:
	dc.b $02,$03,$04,$FB	; $031868 data
byte_03186C:
	dc.b $07,$05,$06,$07,$06,$FF	; $03186C data
byte_031872:
	dc.b $02,$08,$09,$FB	; $031872 data
byte_031876:
	dc.b $07,$0A,$0B,$0C,$0B,$FF	; $031876 data
byte_03187C:
	dc.b $02,$0D,$0E,$FB	; $03187C data
byte_031880:
	dc.b $07,$0F,$10,$11,$10,$FF	; $031880 data
byte_031886:
	dc.b $02,$12,$13,$FB	; $031886 data
byte_03188A:
	dc.b $07,$14,$15,$16,$15,$FF	; $03188A data
byte_031890:
	dc.b $02,$17,$18,$FB	; $031890 data
Map_CNZBalloon:
	dc.b $00,$32,$00,$46,$00,$5A,$00,$6E,$00,$88,$00,$A2,$00,$B6,$00,$CA	; $031894 data
	dc.b $00,$DE,$00,$F8,$01,$12,$01,$26,$01,$3A,$01,$4E,$01,$68,$01,$82	; $0318A4 data
	dc.b $01,$96,$01,$AA,$01,$BE,$01,$D8,$01,$F2,$02,$06,$02,$1A,$02,$2E	; $0318B4 data
	dc.b $02,$48	; $0318C4 data
Frame_230534:
	dc.b $00,$03,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$08,$00,$00,$00,$10,$03	; $0318C6 data
	dc.b $40,$0B,$FF,$FC	; $0318D6 data
Frame_230548:
	dc.b $00,$03,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$08,$00,$00,$00,$10,$03	; $0318DA data
	dc.b $40,$0F,$FF,$FC	; $0318EA data
Frame_23055C:
	dc.b $00,$03,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$08,$00,$00,$00,$10,$03	; $0318EE data
	dc.b $48,$0B,$FF,$FC	; $0318FE data
Frame_230570:
	dc.b $00,$04,$F0,$01,$00,$08,$FF,$F1,$F0,$01,$08,$08,$00,$07,$00,$01	; $031902 data
	dc.b $10,$08,$FF,$F1,$00,$01,$18,$08,$00,$07	; $031912 data
Frame_23058A:
	dc.b $00,$04,$EF,$00,$00,$0A,$FF,$F0,$EF,$00,$08,$0A,$00,$08,$09,$00	; $03191C data
	dc.b $10,$0A,$FF,$F0,$09,$00,$18,$0A,$00,$08	; $03192C data
Frame_2305A4:
	dc.b $00,$03,$F0,$07,$20,$00,$FF,$F0,$F0,$07,$28,$00,$00,$00,$10,$03	; $031936 data
	dc.b $40,$0B,$FF,$FC	; $031946 data
Frame_2305B8:
	dc.b $00,$03,$F0,$07,$20,$00,$FF,$F0,$F0,$07,$28,$00,$00,$00,$10,$03	; $03194A data
	dc.b $40,$0F,$FF,$FC	; $03195A data
Frame_2305CC:
	dc.b $00,$03,$F0,$07,$20,$00,$FF,$F0,$F0,$07,$28,$00,$00,$00,$10,$03	; $03195E data
	dc.b $48,$0B,$FF,$FC	; $03196E data
Frame_2305E0:
	dc.b $00,$04,$F0,$01,$20,$08,$FF,$F1,$F0,$01,$28,$08,$00,$07,$00,$01	; $031972 data
	dc.b $30,$08,$FF,$F1,$00,$01,$38,$08,$00,$07	; $031982 data
Frame_2305FA:
	dc.b $00,$04,$EF,$00,$20,$0A,$FF,$F0,$EF,$00,$28,$0A,$00,$08,$09,$00	; $03198C data
	dc.b $30,$0A,$FF,$F0,$09,$00,$38,$0A,$00,$08	; $03199C data
Frame_230614:
	dc.b $00,$03,$F0,$07,$40,$00,$FF,$F0,$F0,$07,$48,$00,$00,$00,$10,$03	; $0319A6 data
	dc.b $40,$0B,$FF,$FC	; $0319B6 data
Frame_230628:
	dc.b $00,$03,$F0,$07,$40,$00,$FF,$F0,$F0,$07,$48,$00,$00,$00,$10,$03	; $0319BA data
	dc.b $40,$0F,$FF,$FC	; $0319CA data
Frame_23063C:
	dc.b $00,$03,$F0,$07,$40,$00,$FF,$F0,$F0,$07,$48,$00,$00,$00,$10,$03	; $0319CE data
	dc.b $48,$0B,$FF,$FC	; $0319DE data
Frame_230650:
	dc.b $00,$04,$F0,$01,$40,$08,$FF,$F1,$F0,$01,$48,$08,$00,$07,$00,$01	; $0319E2 data
	dc.b $50,$08,$FF,$F1,$00,$01,$58,$08,$00,$07	; $0319F2 data
Frame_23066A:
	dc.b $00,$04,$EF,$00,$40,$0A,$FF,$F0,$EF,$00,$48,$0A,$00,$08,$09,$00	; $0319FC data
	dc.b $50,$0A,$FF,$F0,$09,$00,$58,$0A,$00,$08	; $031A0C data
Frame_230684:
	dc.b $00,$03,$F0,$07,$60,$00,$FF,$F0,$F0,$07,$68,$00,$00,$00,$10,$03	; $031A16 data
	dc.b $40,$0B,$FF,$FC	; $031A26 data
Frame_230698:
	dc.b $00,$03,$F0,$07,$60,$00,$FF,$F0,$F0,$07,$68,$00,$00,$00,$10,$03	; $031A2A data
	dc.b $40,$0F,$FF,$FC	; $031A3A data
Frame_2306AC:
	dc.b $00,$03,$F0,$07,$60,$00,$FF,$F0,$F0,$07,$68,$00,$00,$00,$10,$03	; $031A3E data
	dc.b $48,$0B,$FF,$FC	; $031A4E data
Frame_2306C0:
	dc.b $00,$04,$F0,$01,$60,$08,$FF,$F1,$F0,$01,$68,$08,$00,$07,$00,$01	; $031A52 data
	dc.b $70,$08,$FF,$F1,$00,$01,$78,$08,$00,$07	; $031A62 data
Frame_2306DA:
	dc.b $00,$04,$EF,$00,$60,$0A,$FF,$F0,$EF,$00,$68,$0A,$00,$08,$09,$00	; $031A6C data
	dc.b $70,$0A,$FF,$F0,$09,$00,$78,$0A,$00,$08	; $031A7C data
Frame_2306F4:
	dc.b $00,$03,$F0,$07,$42,$23,$FF,$F0,$F0,$07,$4A,$23,$00,$00,$10,$03	; $031A86 data
	dc.b $40,$0B,$FF,$FC	; $031A96 data
Frame_230708:
	dc.b $00,$03,$F0,$07,$42,$23,$FF,$F0,$F0,$07,$4A,$23,$00,$00,$10,$03	; $031A9A data
	dc.b $40,$0F,$FF,$FC	; $031AAA data
Frame_23071C:
	dc.b $00,$03,$F0,$07,$42,$23,$FF,$F0,$F0,$07,$4A,$23,$00,$00,$10,$03	; $031AAE data
	dc.b $48,$0B,$FF,$FC	; $031ABE data
Frame_230730:
	dc.b $00,$04,$F0,$01,$42,$2B,$FF,$F1,$F0,$01,$4A,$2B,$00,$07,$00,$01	; $031AC2 data
	dc.b $52,$2B,$FF,$F1,$00,$01,$5A,$2B,$00,$07	; $031AD2 data
Frame_23074A:
	dc.b $00,$04,$EF,$00,$42,$2D,$FF,$F0,$EF,$00,$4A,$2D,$00,$08,$09,$00	; $031ADC data
	dc.b $52,$2D,$FF,$F0,$09,$00,$5A,$2D,$00,$08	; $031AEC data
Obj_CNZCannon:
	move.l	#$31DC4,$C(a0)	; $031AF6
	move.w	#$4374,$A(a0)	; $031AFE
	move.b	#$4,$4(a0)	; $031B04
	move.w	#$280,$8(a0)	; $031B0A
	move.b	#$30,$7(a0)	; $031B10
	move.b	#$30,$6(a0)	; $031B16
	move.b	#$9,$22(a0)	; $031B1C
	bset	#$6,$4(a0)	; $031B22
	move.w	#$1,$16(a0)	; $031B28
	lea	$18(a0),a2	; $031B2E
	move.w	$10(a0),(a2)+	; $031B32
	move.w	$14(a0),(a2)+	; $031B36
	move.w	#$4,(a2)	; $031B3A
	move.l	#loc_031B44,(a0)	; $031B3E
loc_031B44:
	bsr.s	sub_031B7E	; $031B44
	lea	$30(a0),a2	; $031B46
	lea	(PLAYER_1).w,a1	; $031B4A
	moveq	#$3,d6	; $031B4E
	move.w	(CTRL_1_HELD_LOGICAL).w,d1	; $031B50
	bsr.w	sub_031C46	; $031B54
	addq.w	#1,a2	; $031B58
	lea	(PLAYER_2).w,a1	; $031B5A
	moveq	#$4,d6	; $031B5E
	move.w	(CTRL_2_HELD_LOGICAL).w,d1	; $031B60
	cmpi.w	#$2,(TAILS_CPU_ROUTINE).w	; $031B64
	bne.s	loc_031B70	; $031B6A
	move.b	#$0,(a2)	; $031B6C
loc_031B70:
	bsr.w	sub_031C46	; $031B70
	bsr.w	sub_031D6A	; $031B74
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $031B78
sub_031B7E:
	move.w	$34(a0),d0	; $031B7E
	bne.s	loc_031B96	; $031B82
	move.w	#$10,d1	; $031B84
	move.w	#$29,d3	; $031B88
	move.w	$10(a0),d4	; $031B8C
	jmp	(SolidObjectTop).l	; $031B90
loc_031B96:
	subq.w	#1,d0	; $031B96
	bne.s	loc_031BC6	; $031B98
	move.b	$26(a0),d0	; $031B9A
	addq.b	#2,$26(a0)	; $031B9E
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $031BA2
	addi.w	#$120,d0	; $031BA8
	lsr.w	#6,d0	; $031BAC
	move.b	d0,$1D(a0)	; $031BAE
	move.b	($FFFFFE05).w,d0	; $031BB2
	andi.b	#$1F,d0	; $031BB6
	bne.s	locret_031BC4	; $031BBA
	moveq	#-$39,d0	; $031BBC
	jsr	(loc_00160A).l	; $031BBE
locret_031BC4:
	rts	; $031BC4
loc_031BC6:
	subq.w	#1,d0	; $031BC6
	bne.s	loc_031C20	; $031BC8
	subq.w	#1,$36(a0)	; $031BCA
	bpl.s	loc_031BD6	; $031BCE
	move.w	#$3,$34(a0)	; $031BD0
loc_031BD6:
	move.b	($FFFFFE05).w,d0	; $031BD6
	andi.b	#$3,d0	; $031BDA
	bne.s	locret_031C1E	; $031BDE
	jsr	(Create_New_Sprite3_01B458).l	; $031BE0
	bne.w	locret_031C1E	; $031BE6
	move.l	#Obj_FireShield_Dissipate,(a1)	; $031BEA
	move.w	$10(a0),$10(a1)	; $031BF0
	move.w	$14(a0),$14(a1)	; $031BF6
	subi.w	#$18,$14(a1)	; $031BFC
	move.b	$1D(a0),d0	; $031C02
	lsl.b	#4,d0	; $031C06
	addi.b	#$80,d0	; $031C08
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $031C0C
	asl.w	#3,d1	; $031C12
	asl.w	#3,d0	; $031C14
	move.w	d1,$18(a1)	; $031C16
	move.w	d0,$1A(a1)	; $031C1A
locret_031C1E:
	rts	; $031C1E
loc_031C20:
	move.b	$26(a0),d0	; $031C20
	addq.b	#2,$26(a0)	; $031C24
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $031C28
	addi.w	#$120,d0	; $031C2E
	lsr.w	#6,d0	; $031C32
	move.b	d0,$1D(a0)	; $031C34
	cmpi.b	#$4,d0	; $031C38
	bne.s	locret_031C44	; $031C3C
	move.w	#$0,$34(a0)	; $031C3E
locret_031C44:
	rts	; $031C44
sub_031C46:
	move.b	(a2),d0	; $031C46
	bne.s	loc_031C9E	; $031C48
	bclr	d6,$2A(a0)	; $031C4A
	beq.s	locret_031C9C	; $031C4E
	bclr	#$3,$2A(a1)	; $031C50
	move.w	$10(a0),$10(a1)	; $031C56
	move.w	#$380,$8(a1)	; $031C5C
	move.w	#$0,$18(a1)	; $031C62
	move.w	#$0,$1A(a1)	; $031C68
	move.w	#$0,$1C(a1)	; $031C6E
	move.b	#$81,$2E(a1)	; $031C74
	bset	#$2,$2A(a1)	; $031C7A
	bset	#$1,$2A(a1)	; $031C80
	move.b	#$E,$1E(a1)	; $031C86
	move.b	#$7,$1F(a1)	; $031C8C
	move.b	#$2,$20(a1)	; $031C92
	move.b	#$1,(a2)	; $031C98
locret_031C9C:
	rts	; $031C9C
loc_031C9E:
	subq.b	#1,d0	; $031C9E
	bne.s	loc_031CCE	; $031CA0
	move.w	$1A(a1),d0	; $031CA2
	addi.w	#$38,$1A(a1)	; $031CA6
	ext.l	d0	; $031CAC
	lsl.l	#8,d0	; $031CAE
	add.l	d0,$14(a1)	; $031CB0
	move.w	$14(a0),d0	; $031CB4
	cmp.w	$14(a1),d0	; $031CB8
	bcc.s	locret_031CCC	; $031CBC
	move.w	d0,$14(a1)	; $031CBE
	move.b	#$1C,$20(a1)	; $031CC2
	move.b	#$2,(a2)	; $031CC8
locret_031CCC:
	rts	; $031CCC
loc_031CCE:
	subq.b	#1,d0	; $031CCE
	bne.w	loc_031D58	; $031CD0
	cmpi.w	#$2,$34(a0)	; $031CD4
	beq.s	loc_031CF8	; $031CDA
	cmpi.w	#$200,$30(a0)	; $031CDC
	beq.s	loc_031CEC	; $031CE2
	cmpi.w	#$202,$30(a0)	; $031CE4
	bne.s	loc_031CF2	; $031CEA
loc_031CEC:
	move.w	#$1,$34(a0)	; $031CEC
loc_031CF2:
	andi.w	#$70,d1	; $031CF2
	beq.s	locret_031D56	; $031CF6
loc_031CF8:
	move.b	$1D(a0),d0	; $031CF8
	lsl.b	#4,d0	; $031CFC
	addi.b	#$80,d0	; $031CFE
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $031D02
	asl.w	#4,d1	; $031D08
	asl.w	#4,d0	; $031D0A
	move.w	d1,$18(a1)	; $031D0C
	move.w	d0,$1A(a1)	; $031D10
	move.w	d1,$1C(a1)	; $031D14
	move.w	$10(a0),$10(a1)	; $031D18
	move.w	$14(a0),$14(a1)	; $031D1E
	subi.w	#$18,$14(a1)	; $031D24
	move.b	#$0,$2E(a1)	; $031D2A
	bset	#$1,$2A(a1)	; $031D30
	clr.b	$40(a1)	; $031D36
	move.b	#$2,$20(a1)	; $031D3A
	move.w	#$2,$34(a0)	; $031D40
	move.w	#$F,$36(a0)	; $031D46
	move.b	#$3,(a2)	; $031D4C
	move.b	#$8,$2(a2)	; $031D50
locret_031D56:
	rts	; $031D56
loc_031D58:
	subq.b	#1,$2(a2)	; $031D58
	bne.s	locret_031D68	; $031D5C
	move.w	#$100,$8(a1)	; $031D5E
	move.b	#$0,(a2)	; $031D64
locret_031D68:
	rts	; $031D68
sub_031D6A:
	tst.b	$4(a0)	; $031D6A
	bpl.s	locret_031DC2	; $031D6E
	moveq	#$0,d0	; $031D70
	move.b	$1D(a0),d0	; $031D72
	cmp.b	$2E(a0),d0	; $031D76
	beq.s	locret_031DC2	; $031D7A
	move.b	d0,$2E(a0)	; $031D7C
	lea	(DPLC_CNZCannon).l,a2	; $031D80
	add.w	d0,d0	; $031D86
	adda.w	$0(a2,d0.w),a2	; $031D88
	move.w	(a2)+,d5	; $031D8C
	subq.w	#1,d5	; $031D8E
	bmi.s	locret_031DC2	; $031D90
	move.w	#$8900,d4	; $031D92
loc_031D96:
	moveq	#$0,d1	; $031D96
	move.w	(a2)+,d1	; $031D98
	move.w	d1,d3	; $031D9A
	lsr.w	#8,d3	; $031D9C
	andi.w	#$F0,d3	; $031D9E
	addi.w	#$10,d3	; $031DA2
	andi.w	#$FFF,d1	; $031DA6
	lsl.l	#5,d1	; $031DAA
	addi.l	#$1B253A,d1	; $031DAC
	move.w	d4,d2	; $031DB2
	add.w	d3,d4	; $031DB4
	add.w	d3,d4	; $031DB6
	jsr	(Process_DMA_Queue).l	; $031DB8
	dbf	d5,loc_031D96	; $031DBE
locret_031DC2:
	rts	; $031DC2
Map_CNZCannon:
	dc.b $00,$CC,$00,$A6,$00,$80,$00,$5A,$00,$3A,$00,$EC,$01,$12,$01,$38	; $031DC4 data
	dc.b $01,$5E,$00,$14	; $031DD4 data
Frame_230A46:
	dc.b $00,$06,$E0,$01,$00,$12,$FF,$F8,$E0,$01,$08,$12,$00,$00,$F0,$03	; $031DD8 data
	dc.b $00,$14,$FF,$F8,$F0,$03,$08,$14,$00,$00,$10,$04,$00,$18,$FF,$F0	; $031DE8 data
	dc.b $10,$04,$08,$18,$00,$00	; $031DF8 data
Frame_230A6C:
	dc.b $00,$05,$D8,$0E,$00,$D4,$FF,$F0,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A	; $031DFE data
	dc.b $08,$00,$00,$00,$00,$0A,$00,$09,$FF,$E8,$00,$0A,$08,$09,$00,$00	; $031E0E data
Frame_230A8C:
	dc.b $00,$06,$D8,$07,$00,$D4,$FF,$EC,$D3,$0A,$00,$DC,$FF,$FC,$E6,$0A	; $031E1E data
	dc.b $00,$00,$FF,$F3,$E6,$0A,$08,$00,$00,$0B,$FE,$0A,$00,$09,$FF,$F3	; $031E2E data
	dc.b $FE,$0A,$08,$09,$00,$0B	; $031E3E data
Frame_230AB2:
	dc.b $00,$06,$D8,$07,$00,$D4,$FF,$EA,$D0,$0B,$00,$DC,$FF,$F9,$E1,$0A	; $031E44 data
	dc.b $00,$00,$FF,$F9,$E1,$0A,$08,$00,$00,$11,$F9,$0A,$00,$09,$FF,$F9	; $031E54 data
	dc.b $F9,$0A,$08,$09,$00,$11	; $031E64 data
Frame_230AD8:
	dc.b $00,$06,$D3,$0D,$00,$D4,$FF,$EF,$E3,$0A,$00,$DC,$FF,$EC,$DB,$0A	; $031E6A data
	dc.b $00,$00,$FF,$FF,$DB,$0A,$08,$00,$00,$17,$F3,$0A,$00,$09,$FF,$FF	; $031E7A data
	dc.b $F3,$0A,$08,$09,$00,$17	; $031E8A data
Frame_230AFE:
	dc.b $00,$05,$D8,$0B,$00,$D4,$FF,$F0,$D0,$0A,$00,$00,$00,$00,$D0,$0A	; $031E90 data
	dc.b $08,$00,$00,$18,$E8,$0A,$00,$09,$00,$00,$E8,$0A,$08,$09,$00,$18	; $031EA0 data
Frame_230B1E:
	dc.b $00,$06,$D8,$07,$08,$D4,$00,$04,$D3,$0A,$08,$DC,$FF,$EC,$E6,$0A	; $031EB0 data
	dc.b $08,$00,$FF,$F5,$E6,$0A,$00,$00,$FF,$DD,$FE,$0A,$08,$09,$FF,$F5	; $031EC0 data
	dc.b $FE,$0A,$00,$09,$FF,$DD	; $031ED0 data
Frame_230B44:
	dc.b $00,$06,$D8,$07,$08,$D4,$00,$07,$D0,$0B,$08,$DC,$FF,$EF,$E1,$0A	; $031ED6 data
	dc.b $08,$00,$FF,$EF,$E1,$0A,$00,$00,$FF,$D7,$F9,$0A,$08,$09,$FF,$EF	; $031EE6 data
	dc.b $F9,$0A,$00,$09,$FF,$D7	; $031EF6 data
Frame_230B6A:
	dc.b $00,$06,$D3,$0D,$08,$D4,$FF,$F1,$E3,$0A,$08,$DC,$FF,$FC,$DB,$0A	; $031EFC data
	dc.b $08,$00,$FF,$E9,$DB,$0A,$00,$00,$FF,$D1,$F3,$0A,$08,$09,$FF,$E9	; $031F0C data
	dc.b $F3,$0A,$00,$09,$FF,$D1	; $031F1C data
Frame_230B90:
	dc.b $00,$05,$D8,$0B,$08,$D4,$FF,$F8,$D0,$0A,$08,$00,$FF,$E8,$D0,$0A	; $031F22 data
	dc.b $00,$00,$FF,$D0,$E8,$0A,$08,$09,$FF,$E8,$E8,$0A,$00,$09,$FF,$D0	; $031F32 data
DPLC_CNZCannon:
	dc.b $00,$28,$00,$22,$00,$1C,$00,$16,$00,$12,$00,$16,$00,$1C,$00,$22	; $031F42 data
	dc.b $00,$28	; $031F52 data
word_031F54:
	dc.b $00,$01,$B0,$00	; $031F54 data
word_031F58:
	dc.b $00,$02,$70,$0C,$80,$14	; $031F58 data
word_031F5E:
	dc.b $00,$02,$70,$1D,$B0,$25	; $031F5E data
word_031F64:
	dc.b $00,$02,$70,$31,$80,$39	; $031F64 data
word_031F6A:
	dc.b $00,$01,$B0,$42	; $031F6A data
Obj_CNZRisingPlatform:
	move.l	#$3206E,$C(a0)	; $031F6E
	move.w	#$43BE,$A(a0)	; $031F76
	ori.b	#$4,$4(a0)	; $031F7C
	move.w	#$280,$8(a0)	; $031F82
	move.b	#$30,$7(a0)	; $031F88
	move.b	#$10,$6(a0)	; $031F8E
	move.b	#$6,$1E(a0)	; $031F94
	move.l	#loc_031FA0,(a0)	; $031F9A
loc_031FA0:
	bsr.s	sub_031FDA	; $031FA0
loc_031FA2:
	move.w	#$30,d1	; $031FA2
	move.w	#$11,d3	; $031FA6
	move.w	$10(a0),d4	; $031FAA
	jsr	(SolidObjectTop).l	; $031FAE
	lea	(Ani_CNZRisingPlatform).l,a1	; $031FB4
	jsr	(Animate_Sprite_01A5E4).l	; $031FBA
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $031FC0
Ani_CNZRisingPlatform:
	dc.b $00,$06,$00,$09,$00,$0E	; $031FC6 data
byte_031FCC:
	dc.b $7F,$00,$FF	; $031FCC data
byte_031FCF:
	dc.b $07,$01,$02,$FE,$01	; $031FCF data
byte_031FD4:
	dc.b $03,$02,$01,$00,$FE,$01	; $031FD4 data
sub_031FDA:
	move.b	$30(a0),d0	; $031FDA
	bne.s	loc_03201C	; $031FDE
	move.b	$2A(a0),d0	; $031FE0
	andi.b	#$18,d0	; $031FE4
	beq.s	loc_031FF6	; $031FE8
	move.b	#$1,$30(a0)	; $031FEA
	move.w	#$100,$20(a0)	; $031FF0
loc_031FF6:
	tst.w	$1A(a0)	; $031FF6
	beq.s	locret_03201A	; $031FFA
	jsr	(MoveSprite2_01A5A4).l	; $031FFC

 if * <> $32002
  fatal "Section size changed: General/Objects/Objects_030002.asm"
 endif
