; ROM $034002-$036002 (end exclusive)
 if * <> $34002
  fatal "Section start moved: General/Objects/Objects_034002.asm"
 endif

	bclr	#$6,$2E(a1)	; $034002
	bclr	#$1,$2E(a1)	; $034008
	andi.w	#$7FFF,$A(a1)	; $03400E
	move.b	#$10,$1(a2)	; $034014
	rts	; $03401A
loc_03401C:
	move.w	$1A(a0),d1	; $03401C
	bpl.s	loc_034028	; $034020
	cmpi.w	#$10,d0	; $034022
	bls.s	loc_03402C	; $034026
loc_034028:
	add.w	d1,$14(a1)	; $034028
loc_03402C:
	subi.w	#$10,d0	; $03402C
	bcc.s	loc_034036	; $034030
	sub.w	d0,$14(a1)	; $034032
loc_034036:
	moveq	#$0,d0	; $034036
	move.b	(a2),d0	; $034038
	addq.b	#4,(a2)	; $03403A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03403C
	move.w	d1,d3	; $034042
	asr.w	#2,d1	; $034044
	add.w	$10(a0),d1	; $034046
	moveq	#$0,d0	; $03404A
	move.b	$1E(a1),d0	; $03404C
	muls.w	d3,d0	; $034050
	asr.w	#8,d0	; $034052
	add.w	d0,d1	; $034054
	move.w	d1,$10(a1)	; $034056
	moveq	#$0,d0	; $03405A
	move.b	(a2),d0	; $03405C
	andi.w	#$7FFF,$A(a1)	; $03405E
	cmpi.b	#$80,d0	; $034064
	bcs.s	loc_034070	; $034068
	ori.w	#$8000,$A(a1)	; $03406A
loc_034070:
	addi.b	#$40,d0	; $034070
	neg.b	d0	; $034074
	andi.w	#$FF,d0	; $034076
	divu.w	#$B,d0	; $03407A
	move.b	RawAni_32D00(pc,d0.w),$22(a1)	; $03407E
	moveq	#$0,d0	; $034084
	move.b	$22(a1),d0	; $034086
	jmp	(loc_0137B2).l	; $03408A
	rts	; $034090
RawAni_32D00:
	dc.b $76,$76,$77,$77,$6C,$6C,$6D,$6D,$6E,$6E,$6F,$6F,$70,$70,$71,$71	; $034092 data
	dc.b $72,$72,$73,$73,$74,$74,$75,$75	; $0340A2 data
loc_0340AA:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0340AA
	bne.s	loc_03412E	; $0340AE
	andi.w	#$70,d5	; $0340B0
	beq.s	loc_0340EA	; $0340B4
	bset	#$1,$2A(a1)	; $0340B6
	move.b	#$0,$40(a1)	; $0340BC
	move.w	#$F800,$18(a1)	; $0340C2
	move.w	#$FE00,$1A(a1)	; $0340C8
	bset	#$0,$2A(a1)	; $0340CE
	move.w	$10(a1),d0	; $0340D4
	sub.w	$10(a0),d0	; $0340D8
	bcs.s	loc_03412E	; $0340DC
	neg.w	$18(a1)	; $0340DE
	bclr	#$0,$2A(a1)	; $0340E2
	bra.s	loc_03412E	; $0340E8
loc_0340EA:
	btst	#$1,$2A(a1)	; $0340EA
	bne.s	loc_03412E	; $0340F0
	move.w	$14(a1),d0	; $0340F2
	sub.w	$14(a0),d0	; $0340F6
	add.w	$38(a0),d0	; $0340FA
	cmp.w	$3A(a0),d0	; $0340FE
	bcs.s	loc_034176	; $034102
	bne.s	loc_03412E	; $034104
	move.b	(a2),d0	; $034106
	andi.b	#$7F,d0	; $034108
	bne.s	loc_034186	; $03410C
	move.w	#$FF00,$18(a1)	; $03410E
	move.w	#$0,$1A(a1)	; $034114
	tst.b	(a2)	; $03411A
	bmi.s	loc_034122	; $03411C
	neg.w	$18(a1)	; $03411E
loc_034122:
	move.w	$18(a1),$1C(a1)	; $034122
	bset	#$1,$2A(a1)	; $034128
loc_03412E:
	move.b	#$0,$26(a1)	; $03412E
	bclr	#$2,$2A(a1)	; $034134
	move.b	#$13,$1E(a1)	; $03413A
	move.b	#$9,$1F(a1)	; $034140
	move.w	#$1,$20(a1)	; $034146
	bclr	#$3,$2A(a1)	; $03414C
	bclr	d6,$2A(a0)	; $034152
	bclr	#$6,$2E(a1)	; $034156
	bclr	#$1,$2E(a1)	; $03415C
	bclr	#$0,$2E(a1)	; $034162
	andi.w	#$7FFF,$A(a1)	; $034168
	move.b	#$10,$1(a2)	; $03416E
	rts	; $034174
loc_034176:
	move.w	$1A(a0),d1	; $034176
	bpl.s	loc_034182	; $03417A
	cmpi.w	#$10,d0	; $03417C
	bls.s	loc_034186	; $034180
loc_034182:
	add.w	d1,$14(a1)	; $034182
loc_034186:
	moveq	#$0,d0	; $034186
	move.b	(a2),d0	; $034188
	addq.b	#4,(a2)	; $03418A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03418C
	move.w	d1,d3	; $034192
	asr.w	#2,d1	; $034194
	add.w	$10(a0),d1	; $034196
	moveq	#$0,d0	; $03419A
	move.b	$1E(a1),d0	; $03419C
	muls.w	d3,d0	; $0341A0
	asr.w	#8,d0	; $0341A2
	add.w	d0,d1	; $0341A4
	move.w	d1,$10(a1)	; $0341A6
	moveq	#$0,d0	; $0341AA
	move.b	(a2),d0	; $0341AC
	andi.w	#$7FFF,$A(a1)	; $0341AE
	cmpi.b	#$80,d0	; $0341B4
	bcs.s	loc_0341C0	; $0341B8
	ori.w	#$8000,$A(a1)	; $0341BA
loc_0341C0:
	addi.b	#$40,d0	; $0341C0
	neg.b	d0	; $0341C4
	andi.w	#$FF,d0	; $0341C6
	divu.w	#$B,d0	; $0341CA
	move.b	RawAni_32E50(pc,d0.w),$22(a1)	; $0341CE
	moveq	#$0,d0	; $0341D4
	move.b	$22(a1),d0	; $0341D6
	jmp	(loc_0137B2).l	; $0341DA
	rts	; $0341E0
RawAni_32E50:
	dc.b $5E,$5E,$5E,$5F,$5F,$5F,$5F,$60,$60,$60,$60,$60,$61,$61,$61,$61	; $0341E2 data
	dc.b $5C,$5C,$5C,$5C,$5D,$5D,$5D,$5D	; $0341F2 data
sub_0341FA:
	btst	#$3,$2A(a1)	; $0341FA
	beq.s	loc_03420A	; $034200
	movea.w	$42(a1),a3	; $034202
	bclr	d6,$2A(a3)	; $034206
loc_03420A:
	move.w	a0,$42(a1)	; $03420A
	btst	#$1,$2A(a1)	; $03420E
	beq.s	loc_034240	; $034214
	move.w	#$0,$18(a1)	; $034216
	move.l	a0,-(a7)	; $03421C
	movea.l	a1,a0	; $03421E
	move.w	a0,d1	; $034220
	subi.w	#$B000,d1	; $034222
	bne.s	loc_034238	; $034226
	cmpi.w	#$2,(PLAYER_MODE).w	; $034228
	beq.s	loc_034238	; $03422E
	jsr	(Player_TouchFloor).l	; $034230
	bra.s	loc_03423E	; $034236
loc_034238:
	jsr	(Tails_TouchFloor).l	; $034238
loc_03423E:
	movea.l	(a7)+,a0	; $03423E
loc_034240:
	bset	#$3,$2A(a1)	; $034240
	bclr	#$1,$2A(a1)	; $034246
	bset	d6,$2A(a0)	; $03424C
	rts	; $034250
Obj_MGZTwistingLoop:
	moveq	#$0,d0	; $034252
	move.b	$2C(a0),d0	; $034254
	lsl.w	#4,d0	; $034258
	move.w	d0,$3A(a0)	; $03425A
	move.l	#loc_034264,(a0)	; $03425E
loc_034264:
	lea	(PLAYER_1).w,a1	; $034264
	lea	$30(a0),a2	; $034268
	moveq	#$3,d6	; $03426C
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $03426E
	bsr.s	sub_034290	; $034272
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $034274
	lea	(PLAYER_2).w,a1	; $03427A
	lea	$36(a0),a2	; $03427E
	addq.b	#1,d6	; $034282
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $034284
	bsr.s	sub_034290	; $034288
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $03428A
sub_034290:
	btst	d6,$2A(a0)	; $034290
	bne.w	loc_034368	; $034294
	tst.b	$4(a2)	; $034298
	beq.s	loc_0342CA	; $03429C
	subq.b	#1,$4(a2)	; $03429E
	bne.s	loc_0342AA	; $0342A2
	bclr	#$0,$2E(a1)	; $0342A4
loc_0342AA:
	move.w	$18(a1),d0	; $0342AA
	ext.l	d0	; $0342AE
	lsl.l	#8,d0	; $0342B0
	add.l	d0,$10(a1)	; $0342B2
	move.w	$1A(a1),d0	; $0342B6
	addi.w	#$38,$1A(a1)	; $0342BA
	ext.l	d0	; $0342C0
	lsl.l	#8,d0	; $0342C2
	add.l	d0,$14(a1)	; $0342C4
	rts	; $0342C8
loc_0342CA:
	moveq	#$0,d1	; $0342CA
	move.b	$1E(a1),d1	; $0342CC
	addi.w	#$24,d1	; $0342D0
	move.w	$10(a1),d0	; $0342D4
	sub.w	$10(a0),d0	; $0342D8
	add.w	d1,d0	; $0342DC
	add.w	d1,d1	; $0342DE
	cmp.w	d1,d0	; $0342E0
	bcc.w	locret_034366	; $0342E2
	move.w	$14(a1),d0	; $0342E6
	sub.w	$14(a0),d0	; $0342EA
	cmpi.w	#$20,d0	; $0342EE
	bcc.s	locret_034366	; $0342F2
	tst.b	$2E(a1)	; $0342F4
	bne.s	locret_034366	; $0342F8
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0342FA
	bne.s	locret_034366	; $0342FE
	btst	#$1,$2A(a1)	; $034300
	bne.s	locret_034366	; $034306
	move.b	$26(a1),d0	; $034308
	andi.b	#$7F,d0	; $03430C
	cmpi.w	#$40,d0	; $034310
	bne.s	locret_034366	; $034314
	move.l	$14(a1),(a2)	; $034316
	move.w	(a2),d0	; $03431A
	sub.w	$14(a0),d0	; $03431C
	move.w	d0,(a2)	; $034320
	bsr.w	sub_0341FA	; $034322
	move.b	#$C0,$26(a1)	; $034326
	bclr	#$0,$4(a1)	; $03432C
	move.b	#$80,$5(a2)	; $034332
	move.w	$10(a1),d0	; $034338
	sub.w	$10(a0),d0	; $03433C
	bcs.s	loc_034354	; $034340
	move.b	#$40,$26(a1)	; $034342
	bset	#$0,$4(a1)	; $034348
	move.b	#$0,$5(a2)	; $03434E
loc_034354:
	bset	#$1,$4(a1)	; $034354
	bset	#$6,$2E(a1)	; $03435A
	bset	#$1,$2E(a1)	; $034360
locret_034366:
	rts	; $034366
loc_034368:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $034368
	bne.w	loc_034458	; $03436C
	andi.w	#$70,d5	; $034370
	beq.s	loc_0343BA	; $034374
	move.b	#$8,$4(a2)	; $034376
	bset	#$0,$2E(a1)	; $03437C
	bset	#$1,$2A(a1)	; $034382
	move.b	#$0,$40(a1)	; $034388
	move.w	#$F800,$18(a1)	; $03438E
	move.w	#$FE00,$1A(a1)	; $034394
	bset	#$0,$2A(a1)	; $03439A
	move.w	$10(a1),d0	; $0343A0
	sub.w	$10(a0),d0	; $0343A4
	bcs.w	loc_034458	; $0343A8
	neg.w	$18(a1)	; $0343AC
	bclr	#$0,$2A(a1)	; $0343B0
	bra.w	loc_034458	; $0343B6
loc_0343BA:
	move.w	$1C(a1),d0	; $0343BA
	bpl.s	loc_0343D0	; $0343BE
	neg.w	d0	; $0343C0
	cmpi.w	#$400,d0	; $0343C2
	bcc.s	loc_0343DC	; $0343C6
	move.w	#$FC00,$1C(a1)	; $0343C8
	bra.s	loc_0343DC	; $0343CE
loc_0343D0:
	cmpi.w	#$400,d0	; $0343D0
	bcc.s	loc_0343DC	; $0343D4
	move.w	#$400,$1C(a1)	; $0343D6
loc_0343DC:
	move.w	$14(a1),d0	; $0343DC
	sub.w	$14(a0),d0	; $0343E0
	cmp.w	$3A(a0),d0	; $0343E4
	bcs.w	loc_03449C	; $0343E8
	move.w	$1C(a1),d0	; $0343EC
	bpl.s	loc_034408	; $0343F0
	neg.w	d0	; $0343F2
	cmpi.w	#$C00,d0	; $0343F4
	bcs.s	loc_03441A	; $0343F8
	move.w	#$F400,$1C(a1)	; $0343FA
	move.w	#$C00,$1A(a1)	; $034400
	bra.s	loc_03441A	; $034406
loc_034408:
	cmpi.w	#$C00,d0	; $034408
	bcs.s	loc_03441A	; $03440C
	move.w	#$C00,$1C(a1)	; $03440E
	move.w	#$C00,$1A(a1)	; $034414
loc_03441A:
	move.w	$1A(a1),d0	; $03441A
	ext.l	d0	; $03441E
	lsl.l	#6,d0	; $034420
	move.l	d0,d1	; $034422
	add.l	d0,d0	; $034424
	add.l	d1,d0	; $034426
	add.l	(a2),d0	; $034428
	swap	d0	; $03442A
	moveq	#$0,d2	; $03442C
	mulu.w	#$155,d0	; $03442E
	lsr.l	#8,d0	; $034432
	move.w	d0,d2	; $034434
	add.b	$5(a2),d0	; $034436
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03443A
	move.w	d1,d3	; $034440
	asr.w	#3,d1	; $034442
	add.w	$10(a0),d1	; $034444
	moveq	#$0,d0	; $034448
	move.b	$1E(a1),d0	; $03444A
	muls.w	d3,d0	; $03444E
	asr.w	#8,d0	; $034450
	add.w	d0,d1	; $034452
	move.w	d1,$10(a1)	; $034454
loc_034458:
	btst	#$0,$2A(a0)	; $034458
	beq.s	loc_034466	; $03445E
	addi.b	#$80,$26(a1)	; $034460
loc_034466:
	bclr	#$2,$2A(a1)	; $034466
	move.b	#$13,$1E(a1)	; $03446C
	move.b	#$9,$1F(a1)	; $034472
	move.w	#$1,$20(a1)	; $034478
	bclr	#$3,$2A(a1)	; $03447E
	bclr	d6,$2A(a0)	; $034484
	bclr	#$6,$2E(a1)	; $034488
	bclr	#$1,$2E(a1)	; $03448E
	andi.w	#$7FFF,$A(a1)	; $034494
	rts	; $03449A
loc_03449C:
	move.w	$1C(a1),d0	; $03449C
	bpl.s	loc_0344B8	; $0344A0
	neg.w	d0	; $0344A2
	cmpi.w	#$C00,d0	; $0344A4
	bcs.s	loc_0344CA	; $0344A8
	move.w	#$F400,$1C(a1)	; $0344AA
	move.w	#$C00,$1A(a1)	; $0344B0
	bra.s	loc_0344CA	; $0344B6
loc_0344B8:
	cmpi.w	#$C00,d0	; $0344B8
	bcs.s	loc_0344CA	; $0344BC
	move.w	#$C00,$1C(a1)	; $0344BE
	move.w	#$C00,$1A(a1)	; $0344C4
loc_0344CA:
	move.w	$1A(a1),d0	; $0344CA
	ext.l	d0	; $0344CE
	lsl.l	#6,d0	; $0344D0
	move.l	d0,d1	; $0344D2
	add.l	d0,d0	; $0344D4
	add.l	d1,d0	; $0344D6
	add.l	d0,(a2)	; $0344D8
	moveq	#$0,d0	; $0344DA
	moveq	#$0,d2	; $0344DC
	move.w	(a2),d0	; $0344DE
	mulu.w	#$155,d0	; $0344E0
	lsr.l	#8,d0	; $0344E4
	move.w	d0,d2	; $0344E6
	add.b	$5(a2),d0	; $0344E8
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0344EC
	move.w	d1,d3	; $0344F2
	asr.w	#3,d1	; $0344F4
	add.w	$10(a0),d1	; $0344F6
	moveq	#$0,d0	; $0344FA
	move.b	$1E(a1),d0	; $0344FC
	muls.w	d3,d0	; $034500
	asr.w	#8,d0	; $034502
	add.w	d0,d1	; $034504
	move.w	d1,$10(a1)	; $034506
	move.w	(a2),d0	; $03450A
	add.w	$14(a0),d0	; $03450C
	move.w	d0,$14(a1)	; $034510
	moveq	#$0,d0	; $034514
	andi.w	#$7FFF,$A(a1)	; $034516
	cmpi.b	#$80,d2	; $03451C
	bcc.s	loc_034528	; $034520
	ori.w	#$8000,$A(a1)	; $034522
loc_034528:
	subi.b	#$40,d2	; $034528
	neg.b	d2	; $03452C
	andi.w	#$FF,d2	; $03452E
	divu.w	#$B,d2	; $034532
	move.b	Data_03454A(pc,d2.w),$22(a1)	; $034536
	moveq	#$0,d0	; $03453C
	move.b	$22(a1),d0	; $03453E
	jmp	(loc_0137B2).l	; $034542
	rts	; $034548
Data_03454A:
	dc.b $76,$76,$77,$77,$6C,$6C,$6D,$6D,$6E,$6E,$6F,$6F,$70,$70,$71,$71	; $03454A data
	dc.b $72,$72,$73,$73,$74,$74,$75,$75	; $03455A data
Obj_MGZSwingingPlatform:
	move.l	#$346AA,$C(a0)	; $034562
	move.w	#$435F,$A(a0)	; $03456A
	move.b	#$4,$4(a0)	; $034570
	move.b	#$18,$7(a0)	; $034576
	move.b	#$C,$6(a0)	; $03457C
	move.w	#$200,$8(a0)	; $034582
	move.w	$10(a0),$30(a0)	; $034588
	move.w	$14(a0),$32(a0)	; $03458E
	move.b	#$2,$22(a0)	; $034594
	jsr	(Create_New_Sprite3_01B458).l	; $03459A
	bne.w	loc_0345FA	; $0345A0
	move.l	#loc_03464C,(a1)	; $0345A4
	move.l	#$346AA,$C(a1)	; $0345AA
	move.w	#$435F,$A(a1)	; $0345B2
	move.b	#$4,$4(a1)	; $0345B8
	move.b	#$50,$7(a1)	; $0345BE
	move.b	#$50,$6(a1)	; $0345C4
	move.w	#$280,$8(a1)	; $0345CA
	move.w	$10(a0),$10(a1)	; $0345D0
	move.w	$14(a0),$14(a1)	; $0345D6
	btst	#$1,$2A(a0)	; $0345DC
	bne.s	loc_0345EA	; $0345E2
	move.b	#$1,$22(a1)	; $0345E4
loc_0345EA:
	bset	#$6,$4(a1)	; $0345EA
	move.w	#$4,$16(a1)	; $0345F0
	move.w	a1,$3C(a0)	; $0345F6
loc_0345FA:
	moveq	#$1,d0	; $0345FA
	btst	#$0,$2A(a0)	; $0345FC
	beq.s	loc_034606	; $034602
	neg.w	d0	; $034604
loc_034606:
	move.b	d0,$36(a0)	; $034606
	move.b	$2C(a0),d0	; $03460A
	move.b	d0,$34(a0)	; $03460E
	move.l	#loc_034618,(a0)	; $034612
loc_034618:
	move.w	$10(a0),-(a7)	; $034618
	movea.w	$3C(a0),a1	; $03461C
	bsr.w	sub_034652	; $034620
	move.b	$36(a0),d0	; $034624
	add.b	d0,$34(a0)	; $034628
	moveq	#$0,d1	; $03462C
	move.b	$7(a0),d1	; $03462E
	moveq	#$0,d3	; $034632
	move.b	$6(a0),d3	; $034634
	addq.w	#1,d3	; $034638
	move.w	(a7)+,d4	; $03463A
	jsr	(SolidObjectTop).l	; $03463C
	move.w	$30(a0),d0	; $034642
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $034646
loc_03464C:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $03464C
sub_034652:
	move.b	$34(a0),d0	; $034652
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $034656
	move.w	$32(a0),d2	; $03465C
	move.w	$30(a0),d3	; $034660
	swap	d0	; $034664
	swap	d1	; $034666
	asr.l	#4,d0	; $034668
	asr.l	#4,d1	; $03466A
	move.l	d0,d4	; $03466C
	move.l	d1,d5	; $03466E
	lea	$18(a1),a2	; $034670
	move.w	$16(a1),d6	; $034674
	subq.w	#1,d6	; $034678
loc_03467A:
	movem.l	d4/d5,-(a7)	; $03467A
	swap	d4	; $03467E
	swap	d5	; $034680
	add.w	d2,d4	; $034682
	add.w	d3,d5	; $034684
	move.w	d5,(a2)+	; $034686
	move.w	d4,(a2)+	; $034688
	movem.l	(a7)+,d4/d5	; $03468A
	add.l	d0,d4	; $03468E
	add.l	d1,d5	; $034690
	addq.w	#2,a2	; $034692
	dbf	d6,loc_03467A	; $034694
	swap	d4	; $034698
	swap	d5	; $03469A
	add.w	d2,d4	; $03469C
	add.w	d3,d5	; $03469E
	move.w	d5,$10(a0)	; $0346A0
	move.w	d4,$14(a0)	; $0346A4
	rts	; $0346A8
Map_MGZSwingingPlatform:
	dc.b $00,$06,$00,$0E,$00,$16	; $0346AA data
Frame_23331E:
	dc.b $00,$01,$F8,$05,$00,$98,$FF,$F8	; $0346B0 data
Frame_233326:
	dc.b $00,$01,$F8,$05,$00,$9C,$FF,$F8	; $0346B8 data
Frame_23332E:
	dc.b $00,$02,$F4,$0A,$00,$8F,$FF,$E8,$F4,$0A,$08,$8F,$00,$00	; $0346C0 data
Obj_MGZSwingingSpikeBall:
	move.l	#$34904,$C(a0)	; $0346CE
	move.w	#$235F,$A(a0)	; $0346D6
	ori.b	#$4,$4(a0)	; $0346DC
	move.b	#$20,$7(a0)	; $0346E2
	move.b	#$20,$6(a0)	; $0346E8
	move.w	#$200,$8(a0)	; $0346EE
	move.w	$10(a0),$30(a0)	; $0346F4
	move.w	$14(a0),$32(a0)	; $0346FA
	move.b	#$3,$22(a0)	; $034700
	move.b	#$8F,$28(a0)	; $034706
	jsr	(Create_New_Sprite3_01B458).l	; $03470C
	bne.w	loc_034782	; $034712
	move.l	#loc_034846,(a1)	; $034716
	move.l	#$34904,$C(a1)	; $03471C
	move.w	#$235F,$A(a1)	; $034724
	move.b	$4(a0),$4(a1)	; $03472A
	move.b	#$50,$7(a1)	; $034730
	move.b	#$50,$6(a1)	; $034736
	move.w	#$280,$8(a1)	; $03473C
	move.w	$10(a0),$10(a1)	; $034742
	move.w	$14(a0),$14(a1)	; $034748
	bset	#$6,$4(a1)	; $03474E
	move.w	#$4,$16(a1)	; $034754
	lea	$18(a1),a2	; $03475A
	move.w	$16(a1),d0	; $03475E
loc_034762:
	move.w	$10(a0),(a2)+	; $034762
	move.w	$14(a0),(a2)+	; $034766
	move.w	#$0,(a2)+	; $03476A
	dbf	d0,loc_034762	; $03476E
	move.w	#$1,-$2(a2)	; $034772
	move.b	#$1,$22(a1)	; $034778
	move.w	a1,$3C(a0)	; $03477E
loc_034782:
	move.b	$2C(a0),d0	; $034782
	beq.s	loc_0347A8	; $034786
	move.w	#$2,-$2(a2)	; $034788
	move.b	#$2,$22(a1)	; $03478E
	move.w	#$8000,$34(a0)	; $034794
	move.w	#$100,$36(a0)	; $03479A
	move.l	#loc_0347FC,(a0)	; $0347A0
	bra.s	loc_0347FC	; $0347A6
loc_0347A8:
	moveq	#$2,d0	; $0347A8
	btst	#$1,$2A(a0)	; $0347AA
	beq.s	loc_0347B4	; $0347B0
	neg.w	d0	; $0347B2
loc_0347B4:
	move.b	d0,$36(a0)	; $0347B4
	move.l	#loc_0347BE,(a0)	; $0347B8
loc_0347BE:
	movea.w	$3C(a0),a1	; $0347BE
	bsr.w	sub_03484C	; $0347C2
	move.b	$34(a0),d2	; $0347C6
	move.b	$36(a0),d0	; $0347CA
	add.b	d0,$34(a0)	; $0347CE
	tst.b	$4(a0)	; $0347D2
	bpl.s	loc_0347F2	; $0347D6
	move.b	$34(a0),d0	; $0347D8
	eor.b	d0,d2	; $0347DC
	andi.b	#$40,d2	; $0347DE
	beq.s	loc_0347F2	; $0347E2
	andi.b	#$40,d0	; $0347E4
	beq.s	loc_0347F2	; $0347E8
	moveq	#-$37,d0	; $0347EA
	jsr	(loc_00160A).l	; $0347EC
loc_0347F2:
	move.w	$30(a0),d0	; $0347F2
	jmp	(loc_01B056).l	; $0347F6
loc_0347FC:
	movea.w	$3C(a0),a1	; $0347FC
	bsr.w	sub_0348A8	; $034800
	move.b	$34(a0),d2	; $034804
	bpl.s	loc_034812	; $034808
	addi.w	#$10,$36(a0)	; $03480A
	bra.s	loc_034818	; $034810
loc_034812:
	subi.w	#$10,$36(a0)	; $034812
loc_034818:
	move.w	$36(a0),d0	; $034818
	add.w	d0,$34(a0)	; $03481C
	tst.b	$4(a0)	; $034820
	bpl.s	loc_034840	; $034824
	move.b	$34(a0),d0	; $034826
	eor.b	d0,d2	; $03482A
	andi.b	#$40,d2	; $03482C
	beq.s	loc_034840	; $034830
	andi.b	#$40,d0	; $034832
	beq.s	loc_034840	; $034836
	moveq	#-$37,d0	; $034838
	jsr	(loc_00160A).l	; $03483A
loc_034840:
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $034840
loc_034846:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $034846
sub_03484C:
	move.w	#$200,$8(a0)	; $03484C
	move.b	#$0,$22(a1)	; $034852
	move.w	#$5,$16(a1)	; $034858
	move.b	$34(a0),d0	; $03485E
	bpl.s	loc_034876	; $034862
	move.w	#$300,$8(a0)	; $034864
	move.b	#$1,$22(a1)	; $03486A
	move.w	#$4,$16(a1)	; $034870
loc_034876:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $034876
	move.w	$30(a0),d3	; $03487C
	swap	d1	; $034880
	asr.l	#4,d1	; $034882
	move.l	d1,d5	; $034884
	lea	$18(a1),a2	; $034886
	moveq	#$3,d6	; $03488A
loc_03488C:
	move.l	d5,d4	; $03488C
	swap	d4	; $03488E
	add.w	d3,d4	; $034890
	move.w	d4,(a2)+	; $034892
	add.l	d1,d5	; $034894
	addq.w	#4,a2	; $034896
	dbf	d6,loc_03488C	; $034898
	add.l	d1,d5	; $03489C
	swap	d5	; $03489E
	add.w	d3,d5	; $0348A0
	move.w	d5,$10(a0)	; $0348A2
	rts	; $0348A6
sub_0348A8:
	move.w	#$200,$8(a0)	; $0348A8
	move.b	#$0,$22(a1)	; $0348AE
	move.w	#$5,$16(a1)	; $0348B4
	move.b	$34(a0),d0	; $0348BA
	bpl.s	loc_0348D2	; $0348BE
	move.w	#$300,$8(a0)	; $0348C0
	move.b	#$2,$22(a1)	; $0348C6
	move.w	#$4,$16(a1)	; $0348CC
loc_0348D2:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0348D2
	move.w	$32(a0),d3	; $0348D8
	swap	d1	; $0348DC
	asr.l	#4,d1	; $0348DE
	move.l	d1,d5	; $0348E0
	lea	$1A(a1),a2	; $0348E2
	moveq	#$3,d6	; $0348E6
loc_0348E8:
	move.l	d5,d4	; $0348E8
	swap	d4	; $0348EA
	add.w	d3,d4	; $0348EC
	move.w	d4,(a2)+	; $0348EE
	add.l	d1,d5	; $0348F0
	addq.w	#4,a2	; $0348F2
	dbf	d6,loc_0348E8	; $0348F4
	add.l	d1,d5	; $0348F8
	swap	d5	; $0348FA
	add.w	d3,d5	; $0348FC
	move.w	d5,$14(a0)	; $0348FE
	rts	; $034902
Map_MGZSwingingSpikeBall:
	dc.b $00,$08,$00,$10,$00,$18,$00,$20	; $034904 data
Frame_23357A:
	dc.b $00,$01,$F8,$05,$00,$7B,$FF,$F8	; $03490C data
Frame_233582:
	dc.b $00,$01,$F8,$07,$00,$7F,$FF,$F8	; $034914 data
Frame_23358A:
	dc.b $00,$01,$F8,$0D,$00,$87,$FF,$E8	; $03491C data
Frame_233592:
	dc.b $00,$04,$E0,$0F,$00,$5B,$FF,$E0,$E0,$0F,$08,$5B,$00,$00,$00,$0F	; $034924 data
	dc.b $00,$6B,$FF,$E0,$00,$0F,$08,$6B,$00,$00	; $034934 data
Obj_MGZHeadTrigger:
	move.l	#$34BA4,$C(a0)	; $03493E
	move.w	#$A3FF,$A(a0)	; $034946
	ori.b	#$4,$4(a0)	; $03494C
	move.w	#$280,$8(a0)	; $034952
	move.b	#$10,$7(a0)	; $034958
	move.b	#$38,$6(a0)	; $03495E
	move.b	#$2,$22(a0)	; $034964
	move.b	#$17,$28(a0)	; $03496A
	move.b	#$3,$29(a0)	; $034970
	bset	#$6,$4(a0)	; $034976
	move.w	#$1,$16(a0)	; $03497C
	lea	$18(a0),a2	; $034982
	move.w	$10(a0),(a2)+	; $034986
	move.w	$14(a0),(a2)+	; $03498A
	move.w	#$6,(a2)+	; $03498E
	btst	#$0,$2A(a0)	; $034992
	bne.s	loc_0349A0	; $034998
	move.w	#$C0,$30(a0)	; $03499A
loc_0349A0:
	move.b	$2C(a0),d0	; $0349A0
	andi.w	#$F,d0	; $0349A4
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $0349A8
	tst.b	$0(a3,d0.w)	; $0349AC
	beq.s	loc_0349C4	; $0349B0
	move.b	#$1,$34(a0)	; $0349B2
	move.b	#$0,$22(a0)	; $0349B8
	move.b	#$0,$28(a0)	; $0349BE
loc_0349C4:
	move.l	#loc_0349CA,(a0)	; $0349C4
loc_0349CA:
	tst.b	$34(a0)	; $0349CA
	bne.w	loc_034B4E	; $0349CE
	move.w	($FFFFB010).w,d0	; $0349D2
	sub.w	$10(a0),d0	; $0349D6
	add.w	$30(a0),d0	; $0349DA
	cmpi.w	#$C0,d0	; $0349DE
	bcc.s	loc_034A02	; $0349E2
	move.w	($FFFFB014).w,d0	; $0349E4
	sub.w	$14(a0),d0	; $0349E8
	addi.w	#$80,d0	; $0349EC
	cmpi.w	#$C0,d0	; $0349F0
	bcc.s	loc_034A02	; $0349F4
	tst.b	$20(a0)	; $0349F6
	bne.s	loc_034A02	; $0349FA
	move.w	#$100,$20(a0)	; $0349FC
loc_034A02:
	tst.b	$28(a0)	; $034A02
	bne.w	loc_034AB8	; $034A06
	tst.w	$32(a0)	; $034A0A
	beq.s	loc_034A22	; $034A0E
	subq.w	#1,$32(a0)	; $034A10
	bne.w	loc_034AB8	; $034A14
	move.b	#$17,$28(a0)	; $034A18
	bra.w	loc_034AB8	; $034A1E
loc_034A22:
	move.w	#$3C,$32(a0)	; $034A22
	jsr	(Create_New_Sprite3_01B458).l	; $034A28
	bne.w	loc_034AB0	; $034A2E
	move.l	#loc_034B72,(a1)	; $034A32
	tst.b	$29(a0)	; $034A38
	bne.s	loc_034A6E	; $034A3C
	move.l	#Obj_Explosion,(a1)	; $034A3E
	move.w	#$8000,$A(a1)	; $034A44
	move.b	#$2,$5(a1)	; $034A4A
	move.b	#$1,$34(a0)	; $034A50
	move.b	#$0,$22(a0)	; $034A56
	move.b	$2C(a0),d0	; $034A5C
	andi.w	#$F,d0	; $034A60
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $034A64
	move.b	#$1,$0(a3,d0.w)	; $034A68
loc_034A6E:
	move.w	$10(a0),$10(a1)	; $034A6E
	move.w	$14(a0),$14(a1)	; $034A74
	move.b	$4(a0),$4(a1)	; $034A7A
	andi.b	#$BF,$4(a1)	; $034A80
	move.b	$2A(a0),$2A(a1)	; $034A86
	move.l	$C(a0),$C(a1)	; $034A8C
	move.w	$A(a0),$A(a1)	; $034A92
	move.w	#$200,$8(a1)	; $034A98
	move.b	#$8,$7(a1)	; $034A9E
	move.b	#$8,$6(a1)	; $034AA4
	move.b	#$2,$20(a1)	; $034AAA
loc_034AB0:
	moveq	#$6E,d0	; $034AB0
	jsr	(loc_00160A).l	; $034AB2
loc_034AB8:
	lea	(Ani_MGZHeadTrigger).l,a1	; $034AB8
	jsr	(Animate_Sprite_01A5E4).l	; $034ABE
	tst.b	$5(a0)	; $034AC4
	beq.w	loc_034B4E	; $034AC8
	clr.b	$5(a0)	; $034ACC
	jsr	(Create_New_Sprite3_01B458).l	; $034AD0
	bne.w	loc_034B4E	; $034AD6
	move.l	#loc_034B54,(a1)	; $034ADA
	move.w	$10(a0),$10(a1)	; $034AE0
	move.w	$14(a0),$14(a1)	; $034AE6
	addi.w	#$10,$10(a1)	; $034AEC
	addi.w	#$20,$14(a1)	; $034AF2
	move.b	$4(a0),$4(a1)	; $034AF8
	andi.b	#$BF,$4(a1)	; $034AFE
	move.l	$C(a0),$C(a1)	; $034B04
	move.w	$A(a0),$A(a1)	; $034B0A
	andi.w	#$7FFF,$A(a1)	; $034B10
	move.w	#$300,$8(a1)	; $034B16
	move.b	#$10,$7(a1)	; $034B1C
	move.b	#$4,$6(a1)	; $034B22
	move.b	#$9B,$28(a1)	; $034B28
	move.w	#$FC00,$18(a1)	; $034B2E
	btst	#$0,$2A(a0)	; $034B34
	beq.s	loc_034B46	; $034B3A
	neg.w	$18(a1)	; $034B3C
	subi.w	#$20,$10(a1)	; $034B40
loc_034B46:
	moveq	#$67,d0	; $034B46
	jsr	(loc_00160A).l	; $034B48
loc_034B4E:
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $034B4E
loc_034B54:
	tst.b	$4(a0)	; $034B54
	bpl.s	loc_034B6C	; $034B58
	jsr	(MoveSprite2_01A5A4).l	; $034B5A
	jsr	(Add_SpriteToCollisionResponseList).l	; $034B60
	jmp	(Draw_Sprite_01A5CE).l	; $034B66
loc_034B6C:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $034B6C
loc_034B72:
	lea	(Ani_MGZHeadTrigger).l,a1	; $034B72
	jsr	(Animate_Sprite_01A5E4).l	; $034B78
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $034B7E
Ani_MGZHeadTrigger:
	dc.b $00,$06,$00,$09,$00,$17	; $034B84 data
byte_034B8A:
	dc.b $7F,$02,$FF	; $034B8A data
byte_034B8D:
	dc.b $07,$03,$04,$03,$02,$02,$02,$01,$FC,$01,$01,$01,$FD,$00	; $034B8D data
byte_034B9B:
	dc.b $01,$05,$07,$05,$07,$05,$07,$FB,$00	; $034B9B data
Map_MGZHeadTrigger:
	dc.b $00,$10,$00,$18,$00,$20,$00,$28,$00,$30,$00,$38,$00,$40,$00,$54	; $034BA4 data
Frame_233822:
	dc.b $00,$01,$FC,$0C,$E0,$4E,$FF,$F0	; $034BB4 data
Frame_23382A:
	dc.b $00,$01,$F8,$01,$00,$44,$FF,$F8	; $034BBC data
Frame_233832:
	dc.b $00,$01,$F8,$01,$00,$46,$FF,$F8	; $034BC4 data
Frame_23383A:
	dc.b $00,$01,$F8,$01,$00,$48,$FF,$F8	; $034BCC data
Frame_233842:
	dc.b $00,$01,$F8,$01,$00,$4A,$FF,$F8	; $034BD4 data
Frame_23384A:
	dc.b $00,$01,$F8,$01,$00,$4C,$FF,$F8	; $034BDC data
Frame_233852:
	dc.b $00,$03,$E8,$09,$20,$26,$FF,$F8,$F8,$0B,$00,$2C,$FF,$F8,$18,$0B	; $034BE4 data
	dc.b $00,$38,$FF,$F8	; $034BF4 data
Frame_233866:
	dc.b $00,$00	; $034BF8 data
byte_034BFA:
	dc.b $40,$1E,$00,$40,$20,$40,$01,$40,$20,$40,$01,$40	; $034BFA data
Obj_MGZTriggerPlatform:
	move.b	$2C(a0),d1	; $034C06
	andi.w	#$F0,d1	; $034C0A
	lsr.w	#2,d1	; $034C0E
	lea	byte_034BFA(pc,d1.w),a1	; $034C10
	move.b	(a1)+,$7(a0)	; $034C14
	move.b	(a1)+,$6(a0)	; $034C18
	move.b	(a1)+,$22(a0)	; $034C1C
	moveq	#$0,d0	; $034C20
	move.b	(a1)+,d0	; $034C22
	move.w	d0,$30(a0)	; $034C24
	lsr.w	#2,d1	; $034C28
	move.w	d1,$34(a0)	; $034C2A
	move.l	#$34D44,$C(a0)	; $034C2E
	move.w	#$4001,$A(a0)	; $034C36
	ori.b	#$4,$4(a0)	; $034C3C
	move.w	#$280,$8(a0)	; $034C42
	move.w	$10(a0),$36(a0)	; $034C48
	tst.w	d1	; $034C4E
	beq.s	loc_034C5C	; $034C50
	move.l	#loc_034CD0,(a0)	; $034C52
	bra.w	loc_034CD0	; $034C58
loc_034C5C:
	move.l	#loc_034C62,(a0)	; $034C5C
loc_034C62:
	move.b	$2C(a0),d0	; $034C62
	andi.w	#$F,d0	; $034C66
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $034C6A
	tst.b	$0(a3,d0.w)	; $034C6E
	beq.s	loc_034CA8	; $034C72
	moveq	#$2,d0	; $034C74
	btst	#$0,$2A(a0)	; $034C76
	beq.s	loc_034C80	; $034C7C
	neg.w	d0	; $034C7E
loc_034C80:
	add.w	d0,$10(a0)	; $034C80
	move.w	#$FFFF,(SCREEN_SHAKE_FLAG).w	; $034C84
	subq.w	#1,$30(a0)	; $034C8A
	bne.s	loc_034CA8	; $034C8E
	move.w	#$7F00,$10(a0)	; $034C90
	move.w	#$7F00,$36(a0)	; $034C96
	move.w	#$0,$48(a0)	; $034C9C
	move.w	#$0,(SCREEN_SHAKE_FLAG).w	; $034CA2
loc_034CA8:
	moveq	#$0,d1	; $034CA8
	move.b	$7(a0),d1	; $034CAA
	addi.w	#$B,d1	; $034CAE
	moveq	#$0,d2	; $034CB2
	move.b	$6(a0),d2	; $034CB4
	move.w	d2,d3	; $034CB8
	addq.w	#1,d3	; $034CBA
	move.w	$10(a0),d4	; $034CBC
	jsr	(SolidObjectFull).l	; $034CC0
	move.w	$36(a0),d0	; $034CC6
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $034CCA
loc_034CD0:
	move.b	$2C(a0),d0	; $034CD0
	andi.w	#$F,d0	; $034CD4
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $034CD8
	tst.b	$0(a3,d0.w)	; $034CDC
	beq.s	loc_034CEE	; $034CE0
	tst.b	$32(a0)	; $034CE2
	bmi.s	loc_034D20	; $034CE6
	move.b	#$1,$32(a0)	; $034CE8
loc_034CEE:
	tst.b	$32(a0)	; $034CEE
	beq.s	loc_034D20	; $034CF2
	bmi.s	loc_034D20	; $034CF4
	move.w	$34(a0),d0	; $034CF6
	btst	#$0,$2A(a0)	; $034CFA
	beq.s	loc_034D04	; $034D00
	neg.w	d0	; $034D02
loc_034D04:
	add.w	d0,$14(a0)	; $034D04
	move.w	#$FFFF,(SCREEN_SHAKE_FLAG).w	; $034D08
	subq.w	#1,$30(a0)	; $034D0E
	bne.s	loc_034D20	; $034D12
	move.b	#$FF,$32(a0)	; $034D14
	move.w	#$0,(SCREEN_SHAKE_FLAG).w	; $034D1A
loc_034D20:
	moveq	#$0,d1	; $034D20
	move.b	$7(a0),d1	; $034D22
	addi.w	#$B,d1	; $034D26
	moveq	#$0,d2	; $034D2A
	move.b	$6(a0),d2	; $034D2C
	move.w	d2,d3	; $034D30
	addq.w	#1,d3	; $034D32
	move.w	$10(a0),d4	; $034D34
	jsr	(SolidObjectFull).l	; $034D38
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $034D3E
Map_MGZTriggerPlatform:
	dc.b $00,$04,$00,$66	; $034D44 data
Frame_2339B6:
	dc.b $00,$10,$DC,$0D,$00,$18,$FF,$C0,$DC,$0D,$00,$18,$FF,$E0,$DC,$0D	; $034D48 data
	dc.b $00,$18,$00,$00,$DC,$0D,$00,$18,$00,$20,$EC,$0D,$00,$20,$FF,$C0	; $034D58 data
	dc.b $EC,$0D,$00,$20,$FF,$E0,$EC,$0D,$00,$20,$00,$00,$EC,$0D,$00,$20	; $034D68 data
	dc.b $00,$20,$FC,$0D,$00,$28,$FF,$C0,$FC,$0D,$00,$30,$FF,$E0,$FC,$0D	; $034D78 data
	dc.b $00,$30,$00,$00,$FC,$0D,$00,$28,$00,$20,$0C,$0D,$00,$10,$FF,$C0	; $034D88 data
	dc.b $0C,$0D,$00,$28,$FF,$E0,$0C,$0D,$00,$28,$00,$00,$0C,$0D,$08,$10	; $034D98 data
	dc.b $00,$20	; $034DA8 data
Frame_233A18:
	dc.b $00,$10,$BC,$0D,$00,$18,$FF,$E0,$BC,$0D,$00,$18,$00,$00,$CC,$0D	; $034DAA data
	dc.b $00,$20,$FF,$E0,$CC,$0D,$00,$20,$00,$00,$DC,$0D,$00,$30,$FF,$E0	; $034DBA data
	dc.b $DC,$0D,$00,$30,$00,$00,$EC,$0D,$00,$7C,$FF,$E0,$EC,$0D,$08,$7C	; $034DCA data
	dc.b $00,$00,$FC,$0D,$00,$84,$FF,$E0,$FC,$0D,$08,$84,$00,$00,$0C,$0D	; $034DDA data
	dc.b $00,$84,$FF,$E0,$0C,$0D,$08,$84,$00,$00,$1C,$0D,$00,$84,$FF,$E0	; $034DEA data
	dc.b $1C,$0D,$08,$84,$00,$00,$2C,$0D,$00,$8C,$FF,$E0,$2C,$0D,$08,$8C	; $034DFA data
	dc.b $00,$00	; $034E0A data
Obj_MGZMovingSpikePlatform:
	move.l	#$34F2A,$C(a0)	; $034E0C
	move.w	#$4001,$A(a0)	; $034E14
	ori.b	#$4,$4(a0)	; $034E1A
	move.w	#$200,$8(a0)	; $034E20
	move.b	#$18,$7(a0)	; $034E26
	move.b	#$30,$6(a0)	; $034E2C
	move.w	$10(a0),$30(a0)	; $034E32
	move.w	$14(a0),$32(a0)	; $034E38
	btst	#$0,$2A(a0)	; $034E3E
	beq.s	loc_034E4C	; $034E44
	move.b	#$1,$34(a0)	; $034E46
loc_034E4C:
	move.l	#loc_034E52,(a0)	; $034E4C
loc_034E52:
	move.w	$10(a0),-(a7)	; $034E52
	tst.b	$34(a0)	; $034E56
	bne.s	loc_034E76	; $034E5A
	addq.w	#1,$10(a0)	; $034E5C
	move.w	$30(a0),d0	; $034E60
	addi.w	#$50,d0	; $034E64
	cmp.w	$10(a0),d0	; $034E68
	bne.s	loc_034E8E	; $034E6C
	move.b	#$1,$34(a0)	; $034E6E
	bra.s	loc_034E8E	; $034E74
loc_034E76:
	subq.w	#1,$10(a0)	; $034E76
	move.w	$30(a0),d0	; $034E7A
	subi.w	#$50,d0	; $034E7E
	cmp.w	$10(a0),d0	; $034E82
	bne.s	loc_034E8E	; $034E86
	move.b	#$0,$34(a0)	; $034E88
loc_034E8E:
	moveq	#$0,d0	; $034E8E
	move.b	($FFFFFE80).w,d0	; $034E90
	add.w	$32(a0),d0	; $034E94
	move.w	d0,$14(a0)	; $034E98
	moveq	#$0,d1	; $034E9C
	move.b	$7(a0),d1	; $034E9E
	addi.w	#$B,d1	; $034EA2
	moveq	#$0,d2	; $034EA6
	move.b	$6(a0),d2	; $034EA8
	move.w	d2,d3	; $034EAC
	addq.w	#1,d3	; $034EAE
	move.w	(a7)+,d4	; $034EB0
	jsr	(SolidObjectFull).l	; $034EB2
	swap	d6	; $034EB8
	andi.w	#$3,d6	; $034EBA
	beq.s	loc_034F0A	; $034EBE
	move.b	d6,d0	; $034EC0
	andi.b	#$1,d0	; $034EC2
	beq.s	loc_034EE6	; $034EC6
	bclr	#$5,$2A(a0)	; $034EC8
	lea	(PLAYER_1).w,a1	; $034ECE
	move.w	$14(a1),d0	; $034ED2
	sub.w	$14(a0),d0	; $034ED6
	addi.w	#$28,d0	; $034EDA
	bmi.s	loc_034EE6	; $034EDE
	jsr	(sub_023C7E).l	; $034EE0
loc_034EE6:
	andi.b	#$2,d6	; $034EE6
	beq.s	loc_034F0A	; $034EEA
	bclr	#$6,$2A(a0)	; $034EEC
	lea	(PLAYER_2).w,a1	; $034EF2
	move.w	$14(a1),d0	; $034EF6
	sub.w	$14(a0),d0	; $034EFA
	addi.w	#$28,d0	; $034EFE
	bmi.s	loc_034F0A	; $034F02
	jsr	(sub_023C7E).l	; $034F04
loc_034F0A:
	subq.b	#1,$24(a0)	; $034F0A
	bpl.s	loc_034F20	; $034F0E
	move.b	#$7,$24(a0)	; $034F10
	addq.b	#1,$22(a0)	; $034F16
	andi.b	#$3,$22(a0)	; $034F1A
loc_034F20:
	move.w	$30(a0),d0	; $034F20
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $034F24
Map_MGZMovingSpikePlatform:
	dc.b $00,$08,$00,$52,$00,$9C,$00,$E6	; $034F2A data
Frame_233BA0:
	dc.b $00,$0C,$CC,$09,$00,$76,$FF,$E8,$CC,$09,$08,$76,$00,$00,$DC,$0D	; $034F32 data
	dc.b $04,$04,$FF,$E0,$DC,$0D,$0C,$04,$00,$00,$EC,$0D,$04,$0C,$FF,$E0	; $034F42 data
	dc.b $EC,$0D,$04,$14,$00,$00,$FC,$0D,$04,$1C,$FF,$E0,$FC,$0D,$0C,$1C	; $034F52 data
	dc.b $00,$00,$0C,$0D,$0C,$14,$FF,$E0,$0C,$0D,$0C,$0C,$00,$00,$1C,$0D	; $034F62 data
	dc.b $04,$04,$FF,$E0,$1C,$0D,$0C,$04,$00,$00	; $034F72 data
Frame_233BEA:
	dc.b $00,$0C,$CC,$09,$00,$76,$FF,$E8,$CC,$09,$08,$76,$00,$00,$DC,$0D	; $034F7C data
	dc.b $04,$0C,$FF,$E0,$DC,$0D,$04,$14,$00,$00,$EC,$0D,$04,$1C,$FF,$E0	; $034F8C data
	dc.b $EC,$0D,$0C,$1C,$00,$00,$FC,$0D,$0C,$14,$FF,$E0,$FC,$0D,$0C,$0C	; $034F9C data
	dc.b $00,$00,$0C,$0D,$04,$04,$FF,$E0,$0C,$0D,$0C,$04,$00,$00,$1C,$0D	; $034FAC data
	dc.b $04,$0C,$FF,$E0,$1C,$0D,$04,$14,$00,$00	; $034FBC data
Frame_233C34:
	dc.b $00,$0C,$CC,$09,$00,$76,$FF,$E8,$CC,$09,$08,$76,$00,$00,$DC,$0D	; $034FC6 data
	dc.b $04,$1C,$FF,$E0,$DC,$0D,$0C,$1C,$00,$00,$EC,$0D,$0C,$14,$FF,$E0	; $034FD6 data
	dc.b $EC,$0D,$0C,$0C,$00,$00,$FC,$0D,$04,$04,$FF,$E0,$FC,$0D,$0C,$04	; $034FE6 data
	dc.b $00,$00,$0C,$0D,$04,$0C,$FF,$E0,$0C,$0D,$04,$14,$00,$00,$1C,$0D	; $034FF6 data
	dc.b $04,$1C,$FF,$E0,$1C,$0D,$0C,$1C,$00,$00	; $035006 data
Frame_233C7E:
	dc.b $00,$0C,$CC,$09,$00,$76,$FF,$E8,$CC,$09,$08,$76,$00,$00,$DC,$0D	; $035010 data
	dc.b $0C,$14,$FF,$E0,$DC,$0D,$0C,$0C,$00,$00,$EC,$0D,$04,$04,$FF,$E0	; $035020 data
	dc.b $EC,$0D,$0C,$04,$00,$00,$FC,$0D,$04,$0C,$FF,$E0,$FC,$0D,$04,$14	; $035030 data
	dc.b $00,$00,$0C,$0D,$04,$1C,$FF,$E0,$0C,$0D,$0C,$1C,$00,$00,$1C,$0D	; $035040 data
	dc.b $0C,$14,$FF,$E0,$1C,$0D,$0C,$0C,$00,$00	; $035050 data
Obj_MGZPulley:
	move.l	#$35452,$C(a0)	; $03505A
	move.w	#$235F,$A(a0)	; $035062
	ori.b	#$4,$4(a0)	; $035068
	move.b	#$20,$7(a0)	; $03506E
	move.b	#$20,$6(a0)	; $035074
	move.w	#$280,$8(a0)	; $03507A
	bset	#$6,$4(a0)	; $035080
	move.w	#$1,$16(a0)	; $035086
	lea	$18(a0),a2	; $03508C
	move.w	$10(a0),(a2)+	; $035090
	move.w	$14(a0),(a2)+	; $035094
	move.w	#$0,(a2)+	; $035098
	moveq	#$0,d0	; $03509C
	move.b	$2C(a0),d0	; $03509E
	lsl.w	#3,d0	; $0350A2
	move.w	d0,$40(a0)	; $0350A4
	move.w	d0,$3C(a0)	; $0350A8
	jsr	(Create_New_Sprite3_01B458).l	; $0350AC
	bne.w	loc_035154	; $0350B2
	move.l	#loc_035448,(a1)	; $0350B6
	move.l	$C(a0),$C(a1)	; $0350BC
	move.w	$A(a0),$A(a1)	; $0350C2
	move.b	$4(a0),$4(a1)	; $0350C8
	move.b	#$60,$7(a1)	; $0350CE
	move.b	#$C0,$6(a1)	; $0350D4
	move.w	#$300,$8(a1)	; $0350DA
	move.w	$10(a0),$12(a1)	; $0350E0
	move.w	$10(a0),$10(a1)	; $0350E6
	move.w	$14(a0),$14(a1)	; $0350EC
	subi.w	#$78,$10(a1)	; $0350F2
	btst	#$0,$2A(a0)	; $0350F8
	beq.s	loc_035106	; $0350FE
	addi.w	#$F0,$10(a1)	; $035100
loc_035106:
	addi.w	#$D0,$14(a1)	; $035106
	bset	#$6,$4(a1)	; $03510C
	move.w	#$8,$16(a1)	; $035112
	lea	$18(a1),a2	; $035118
	moveq	#$7,d0	; $03511C
	move.w	$10(a0),d2	; $03511E
	move.w	$14(a0),d3	; $035122
	subi.w	#$C,d2	; $035126
	subi.w	#$8,d3	; $03512A
	subi.w	#$18,d2	; $03512E
	addi.w	#$30,d3	; $035132
loc_035136:
	move.w	d2,(a2)+	; $035136
	move.w	d3,(a2)+	; $035138
	move.w	#$5,(a2)+	; $03513A
	subi.w	#$18,d2	; $03513E
	addi.w	#$30,d3	; $035142
	dbf	d0,loc_035136	; $035146
	move.w	#$6,-$2(a2)	; $03514A
	move.w	a1,$3E(a0)	; $035150
loc_035154:
	move.l	#loc_03515A,(a0)	; $035154
loc_03515A:
	moveq	#$0,d4	; $03515A
	tst.b	$38(a0)	; $03515C
	bne.s	loc_035182	; $035160
	move.w	$3C(a0),d0	; $035162
	cmp.w	$40(a0),d0	; $035166
	beq.s	loc_0351E8	; $03516A
	bcc.s	loc_035178	; $03516C
	addq.w	#2,$3C(a0)	; $03516E
	move.b	#$FF,d4	; $035172
	bra.s	loc_0351C0	; $035176
loc_035178:
	move.b	#$1,d4	; $035178
	subq.w	#2,$3C(a0)	; $03517C
	bra.s	loc_0351C0	; $035180
loc_035182:
	tst.w	$34(a0)	; $035182
	bne.s	loc_0351A0	; $035186
	tst.w	$3C(a0)	; $035188
	beq.s	loc_0351E8	; $03518C
	move.b	#$1,d4	; $03518E
	subq.w	#4,$3C(a0)	; $035192
	bcc.s	loc_0351C0	; $035196
	move.w	#$0,$3C(a0)	; $035198
	bra.s	loc_0351C0	; $03519E
loc_0351A0:
	subq.w	#1,$34(a0)	; $0351A0
	cmpi.w	#$C,$34(a0)	; $0351A4
	bcs.s	loc_0351E8	; $0351AA
	move.w	$40(a0),d0	; $0351AC
	addq.w	#8,d0	; $0351B0
	cmp.w	$3C(a0),d0	; $0351B2
	beq.s	loc_0351E8	; $0351B6
	addq.w	#2,$3C(a0)	; $0351B8
	move.b	#$FF,d4	; $0351BC
loc_0351C0:
	subq.b	#1,$24(a0)	; $0351C0
	bpl.s	loc_0351D6	; $0351C4
	move.b	#$1,$24(a0)	; $0351C6
	add.b	d4,$1D(a0)	; $0351CC
	andi.b	#$3,$1D(a0)	; $0351D0
loc_0351D6:
	tst.b	$22(a0)	; $0351D6
	bne.s	loc_0351E8	; $0351DA
	tst.w	d4	; $0351DC
	beq.s	loc_0351EE	; $0351DE
	move.b	#$4,$22(a0)	; $0351E0
	bra.s	loc_0351EE	; $0351E6
loc_0351E8:
	move.b	#$0,$22(a0)	; $0351E8
loc_0351EE:
	bsr.w	sub_03537C	; $0351EE
	bsr.w	sub_0351FC	; $0351F2
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0351F6
sub_0351FC:
	lea	$38(a0),a2	; $0351FC
	lea	(PLAYER_1).w,a1	; $035200
	move.w	(CTRL_1_HELD).w,d0	; $035204
	bsr.s	sub_035214	; $035208
	addq.w	#1,a2	; $03520A
	lea	(PLAYER_2).w,a1	; $03520C
	move.w	(CTRL_2_HELD).w,d0	; $035210
sub_035214:
	tst.b	(a2)	; $035214
	beq.w	loc_0352B4	; $035216
	tst.b	$4(a1)	; $03521A
	bpl.s	loc_035274	; $03521E
	cmpi.b	#$4,$5(a1)	; $035220
	bcc.s	loc_035274	; $035226
	andi.b	#$70,d0	; $035228
	beq.w	loc_035282	; $03522C
	clr.b	$2E(a1)	; $035230
	clr.b	(a2)	; $035234
	move.b	#$3C,$2(a2)	; $035236
	move.w	#$FC00,$18(a1)	; $03523C
	btst	#$0,$2A(a0)	; $035242
	beq.s	loc_03524E	; $035248
	neg.w	$18(a1)	; $03524A
loc_03524E:
	move.w	#$FA00,$1A(a1)	; $03524E
	bset	#$1,$2A(a1)	; $035254
	move.b	#$E,$1E(a1)	; $03525A
	move.b	#$7,$1F(a1)	; $035260
	move.b	#$2,$20(a1)	; $035266
	bset	#$2,$2A(a1)	; $03526C
	rts	; $035272
loc_035274:
	clr.b	$2E(a1)	; $035274
	clr.b	(a2)	; $035278
	move.b	#$3C,$2(a2)	; $03527A
	rts	; $035280
loc_035282:
	move.w	$10(a0),d2	; $035282
	move.w	$14(a0),d3	; $035286
	subi.w	#$26,d2	; $03528A
	addi.w	#$2E,d3	; $03528E
	move.w	$3C(a0),d0	; $035292
	add.w	d0,d3	; $035296
	lsr.w	#1,d0	; $035298
	btst	#$0,$2A(a0)	; $03529A
	beq.s	loc_0352A8	; $0352A0
	addi.w	#$4C,d2	; $0352A2
	neg.w	d0	; $0352A6
loc_0352A8:
	sub.w	d0,d2	; $0352A8
	move.w	d2,$10(a1)	; $0352AA
	move.w	d3,$14(a1)	; $0352AE
	rts	; $0352B2
loc_0352B4:
	tst.b	$2(a2)	; $0352B4
	beq.s	loc_0352C2	; $0352B8
	subq.b	#1,$2(a2)	; $0352BA
	bne.w	locret_03537A	; $0352BE
loc_0352C2:
	move.w	$10(a0),d2	; $0352C2
	move.w	$14(a0),d3	; $0352C6
	subi.w	#$26,d2	; $0352CA
	addi.w	#$2E,d3	; $0352CE
	move.w	$3C(a0),d0	; $0352D2
	add.w	d0,d3	; $0352D6
	lsr.w	#1,d0	; $0352D8
	btst	#$0,$2A(a0)	; $0352DA
	beq.s	loc_0352E8	; $0352E0
	addi.w	#$4C,d2	; $0352E2
	neg.w	d0	; $0352E6
loc_0352E8:
	sub.w	d0,d2	; $0352E8
	move.w	$10(a1),d0	; $0352EA
	sub.w	d2,d0	; $0352EE
	addi.w	#$C,d0	; $0352F0
	cmpi.w	#$18,d0	; $0352F4
	bcc.w	locret_03537A	; $0352F8
	move.w	$14(a1),d1	; $0352FC
	sub.w	d3,d1	; $035300
	addi.w	#$C,d1	; $035302
	cmpi.w	#$18,d1	; $035306
	bcc.w	locret_03537A	; $03530A
	tst.b	$2E(a1)	; $03530E
	bne.s	locret_03537A	; $035312
	cmpi.b	#$4,$5(a1)	; $035314
	bcc.s	locret_03537A	; $03531A
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $03531C
	bne.s	locret_03537A	; $035320
	move.w	$18(a1),d0	; $035322
	btst	#$0,$2A(a0)	; $035326
	beq.s	loc_035330	; $03532C
	neg.w	d0	; $03532E
loc_035330:
	tst.w	d0	; $035330
	bpl.s	locret_03537A	; $035332
	clr.w	$18(a1)	; $035334
	clr.w	$1A(a1)	; $035338
	clr.w	$1C(a1)	; $03533C
	move.w	d2,$10(a1)	; $035340
	move.w	d3,$14(a1)	; $035344
	move.b	#$B,$20(a1)	; $035348
	move.b	#$1,$2E(a1)	; $03534E
	bclr	#$0,$2A(a1)	; $035354
	btst	#$0,$2A(a0)	; $03535A
	beq.s	loc_035368	; $035360
	bset	#$0,$2A(a1)	; $035362
loc_035368:
	move.w	#$10,$34(a0)	; $035368
	move.b	#$1,(a2)	; $03536E
	moveq	#$64,d0	; $035372
	jsr	(loc_00160A).l	; $035374
locret_03537A:
	rts	; $03537A
sub_03537C:
	btst	#$0,$2A(a0)	; $03537C
	bne.s	loc_0353E6	; $035382
	movea.w	$3E(a0),a1	; $035384
	moveq	#$0,d0	; $035388
	move.w	$3C(a0),d0	; $03538A
	addi.w	#$18,d0	; $03538E
	divu.w	#$30,d0	; $035392
	move.w	d0,$16(a1)	; $035396
	move.w	d0,d1	; $03539A
	lea	$18(a1),a2	; $03539C
	move.w	$10(a0),d2	; $0353A0
	move.w	$14(a0),d3	; $0353A4
	subi.w	#$C,d2	; $0353A8
	subi.w	#$8,d3	; $0353AC
	swap	d0	; $0353B0
	cmpi.w	#$8,d1	; $0353B2
	bne.s	loc_0353C0	; $0353B6
	move.w	#$30,d0	; $0353B8
	moveq	#$7,d1	; $0353BC
	bra.s	loc_0353C4	; $0353BE
loc_0353C0:
	addq.w	#1,$16(a1)	; $0353C0
loc_0353C4:
	add.w	d0,d3	; $0353C4
	lsr.w	#1,d0	; $0353C6
	sub.w	d0,d2	; $0353C8
loc_0353CA:
	move.w	d2,(a2)+	; $0353CA
	move.w	d3,(a2)+	; $0353CC
	move.w	#$5,(a2)+	; $0353CE
	subi.w	#$18,d2	; $0353D2
	addi.w	#$30,d3	; $0353D6
	dbf	d1,loc_0353CA	; $0353DA
	move.w	#$6,-$2(a2)	; $0353DE
	rts	; $0353E4
loc_0353E6:
	movea.w	$3E(a0),a1	; $0353E6
	moveq	#$0,d0	; $0353EA
	move.w	$3C(a0),d0	; $0353EC
	addi.w	#$18,d0	; $0353F0
	divu.w	#$30,d0	; $0353F4
	move.w	d0,$16(a1)	; $0353F8
	move.w	d0,d1	; $0353FC
	lea	$18(a1),a2	; $0353FE
	move.w	$10(a0),d2	; $035402
	move.w	$14(a0),d3	; $035406
	addi.w	#$C,d2	; $03540A
	subi.w	#$8,d3	; $03540E
	swap	d0	; $035412
	cmpi.w	#$8,d1	; $035414
	bne.s	loc_035422	; $035418
	move.w	#$30,d0	; $03541A
	moveq	#$7,d1	; $03541E
	bra.s	loc_035426	; $035420
loc_035422:
	addq.w	#1,$16(a1)	; $035422
loc_035426:
	add.w	d0,d3	; $035426
	lsr.w	#1,d0	; $035428
	add.w	d0,d2	; $03542A
loc_03542C:
	move.w	d2,(a2)+	; $03542C
	move.w	d3,(a2)+	; $03542E
	move.w	#$5,(a2)+	; $035430
	addi.w	#$18,d2	; $035434
	addi.w	#$30,d3	; $035438
	dbf	d1,loc_03542C	; $03543C
	move.w	#$6,-$2(a2)	; $035440
	rts	; $035446
loc_035448:
	move.w	$12(a0),d0	; $035448
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $03544C
Map_MGZPulley:
	dc.b $00,$0E,$00,$34,$00,$54,$00,$7A,$00,$9A,$00,$A8,$00,$BC	; $035452 data
Frame_2340CE:
	dc.b $00,$06,$F8,$05,$00,$3D,$FF,$F0,$F8,$05,$08,$3D,$00,$00,$E0,$0F	; $035460 data
	dc.b $00,$24,$FF,$E0,$E0,$0F,$08,$24,$00,$00,$00,$0F,$10,$24,$FF,$E0	; $035470 data
	dc.b $00,$0F,$18,$24,$00,$00	; $035480 data
Frame_2340F4:
	dc.b $00,$05,$F4,$0A,$00,$41,$FF,$F4,$E0,$0F,$00,$24,$FF,$E0,$E0,$0F	; $035486 data
	dc.b $08,$24,$00,$00,$00,$0F,$10,$24,$FF,$E0,$00,$0F,$18,$24,$00,$00	; $035496 data
Frame_234114:
	dc.b $00,$06,$F0,$05,$00,$4A,$FF,$F8,$00,$05,$10,$4A,$FF,$F8,$E0,$0F	; $0354A6 data
	dc.b $00,$24,$FF,$E0,$E0,$0F,$08,$24,$00,$00,$00,$0F,$10,$24,$FF,$E0	; $0354B6 data
	dc.b $00,$0F,$18,$24,$00,$00	; $0354C6 data
Frame_23413A:
	dc.b $00,$05,$F4,$0A,$08,$41,$FF,$F4,$E0,$0F,$00,$24,$FF,$E0,$E0,$0F	; $0354CC data
	dc.b $08,$24,$00,$00,$00,$0F,$10,$24,$FF,$E0,$00,$0F,$18,$24,$00,$00	; $0354DC data
Frame_23415A:
	dc.b $00,$02,$E4,$08,$00,$34,$FF,$E8,$EC,$09,$00,$37,$FF,$E0	; $0354EC data
Frame_234168:
	dc.b $00,$03,$E8,$05,$00,$4E,$00,$00,$F8,$05,$00,$4E,$FF,$F8,$08,$05	; $0354FA data
	dc.b $00,$4E,$FF,$F0	; $03550A data
Frame_23417C:
	dc.b $00,$03,$04,$0A,$00,$52,$FF,$EE,$E8,$05,$00,$4E,$00,$00,$F8,$05	; $03550E data
	dc.b $00,$4E,$FF,$F8	; $03551E data
Obj_MGZTopPlatform:
	move.l	#$36288,$C(a0)	; $035522
	move.w	#$235F,$A(a0)	; $03552A
	ori.b	#$4,$4(a0)	; $035530
	move.w	#$280,$8(a0)	; $035536
	move.b	#$18,$7(a0)	; $03553C
	move.b	#$C,$6(a0)	; $035542
	move.b	#$1F,$1E(a0)	; $035548
	move.b	#$18,$1F(a0)	; $03554E
	move.b	#$1F,$44(a0)	; $035554
	move.b	#$18,$45(a0)	; $03555A
	move.w	$10(a0),$30(a0)	; $035560
	move.w	$14(a0),$32(a0)	; $035566
	move.b	#$C,$46(a0)	; $03556C
	move.b	#$D,$47(a0)	; $035572
	move.l	#loc_03557E,(a0)	; $035578
loc_03557E:
	lea	(PLAYER_1).w,a1	; $03557E
	lea	$40(a0),a4	; $035582
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $035586
	moveq	#$3,d6	; $03558A
	bsr.w	sub_035816	; $03558C
	lea	(PLAYER_2).w,a1	; $035590
	lea	$42(a0),a4	; $035594
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $035598
	moveq	#$4,d6	; $03559C
	bsr.w	sub_035816	; $03559E
	tst.b	$2C(a0)	; $0355A2
	bne.w	loc_03568C	; $0355A6
	btst	#$1,$2A(a0)	; $0355AA
	beq.w	loc_035638	; $0355B0
	cmpi.w	#$200,$1A(a0)	; $0355B4
	bge.s	loc_0355C2	; $0355BA
	addi.w	#$8,$1A(a0)	; $0355BC
loc_0355C2:
	jsr	(MoveSprite2_01A5A4).l	; $0355C2
	subi.w	#$13,$14(a0)	; $0355C8
	move.l	a1,-(a7)	; $0355CE
	jsr	(sub_035B8E).l	; $0355D0
	movea.l	(a7)+,a1	; $0355D6
	addi.w	#$13,$14(a0)	; $0355D8
	tst.b	$2D(a0)	; $0355DE
	beq.s	loc_0355FA	; $0355E2
	move.w	#$0,$1A(a0)	; $0355E4
	move.w	#$0,$18(a0)	; $0355EA
	bclr	#$1,$2A(a0)	; $0355F0
	bra.w	loc_03568C	; $0355F6
loc_0355FA:
	btst	#$1,$2A(a0)	; $0355FA
	bne.w	loc_03568C	; $035600
	move.w	$18(a0),d0	; $035604
	bpl.s	loc_03560C	; $035608
	neg.w	d0	; $03560A
loc_03560C:
	cmpi.w	#$40,d0	; $03560C
	bcs.s	loc_03568C	; $035610
	move.w	#$800,d1	; $035612
	cmpi.w	#$100,d0	; $035616
	bcs.s	loc_035620	; $03561A
	move.w	#$C00,d1	; $03561C
loc_035620:
	tst.w	$18(a0)	; $035620
	bpl.s	loc_035628	; $035624
	neg.w	d1	; $035626
loc_035628:
	move.w	d1,$18(a0)	; $035628
	move.w	d1,$1C(a0)	; $03562C
	move.b	#$1,$34(a0)	; $035630
	bra.s	loc_03568C	; $035636
loc_035638:
	tst.b	$35(a0)	; $035638
	beq.s	loc_035648	; $03563C
	bsr.w	sub_03618C	; $03563E
	addq.w	#4,$24(a0)	; $035642
	bra.s	loc_03568C	; $035646
loc_035648:
	move.b	$26(a0),d0	; $035648
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03564C
	muls.w	$1C(a0),d1	; $035652
	asr.l	#8,d1	; $035656
	move.w	d1,$18(a0)	; $035658
	muls.w	$1C(a0),d0	; $03565C
	asr.l	#8,d0	; $035660
	move.w	d0,$1A(a0)	; $035662
	bsr.s	sub_0356E6	; $035666
	jsr	(MoveSprite2_01A5A4).l	; $035668
	tst.b	$2D(a0)	; $03566E
	bne.s	loc_035678	; $035672
	bsr.w	sub_035798	; $035674
loc_035678:
	addq.w	#4,$24(a0)	; $035678
	tst.w	$1C(a0)	; $03567C
	bne.s	loc_035688	; $035680
	move.b	#$0,$34(a0)	; $035682
loc_035688:
	bsr.w	sub_035F8A	; $035688
loc_03568C:
	lea	(PLAYER_1).w,a1	; $03568C
	lea	$40(a0),a4	; $035690
	moveq	#$3,d6	; $035694
	bsr.w	sub_035B26	; $035696
	lea	(PLAYER_2).w,a1	; $03569A
	lea	$42(a0),a4	; $03569E
	moveq	#$4,d6	; $0356A2
	bsr.w	sub_035B26	; $0356A4
	move.w	$24(a0),d0	; $0356A8
	asr.w	#3,d0	; $0356AC
	andi.w	#$1,d0	; $0356AE
	move.b	d0,$22(a0)	; $0356B2
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0356B6
loc_0356BC:
	jsr	(MoveSprite_01A584).l	; $0356BC
	addq.w	#4,$24(a0)	; $0356C2
	move.w	$24(a0),d0	; $0356C6
	asr.w	#3,d0	; $0356CA
	andi.w	#$1,d0	; $0356CC
	move.b	d0,$22(a0)	; $0356D0
	tst.b	$4(a0)	; $0356D4
	bmi.s	loc_0356E0	; $0356D8
	move.w	#$7F00,$10(a0)	; $0356DA
loc_0356E0:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0356E0
sub_0356E6:
	move.b	#$40,d1	; $0356E6
	tst.w	$1C(a0)	; $0356EA
	beq.s	locret_035760	; $0356EE
	bmi.s	loc_0356F4	; $0356F0
	neg.w	d1	; $0356F2
loc_0356F4:
	move.b	$26(a0),d0	; $0356F4
	add.b	d1,d0	; $0356F8
	move.w	d0,-(a7)	; $0356FA
	move.b	#$13,$1E(a0)	; $0356FC
	move.b	#$18,$1F(a0)	; $035702
	subi.w	#$C,$14(a0)	; $035708
	jsr	(sub_01073E).l	; $03570E
	addi.w	#$C,$14(a0)	; $035714
	move.w	(a7)+,d0	; $03571A
	tst.w	d1	; $03571C
	bpl.s	locret_035760	; $03571E
	asl.w	#8,d1	; $035720
	addi.b	#$20,d0	; $035722
	andi.b	#$C0,d0	; $035726
	beq.s	loc_035792	; $03572A
	cmpi.b	#$40,d0	; $03572C
	beq.s	loc_035768	; $035730
	cmpi.b	#$80,d0	; $035732
	beq.s	loc_035762	; $035736
	addi.b	#$30,d3	; $035738
	cmpi.b	#$60,d3	; $03573C
	bcs.s	locret_035760	; $035740
	add.w	d1,$18(a0)	; $035742
	move.w	#$0,$1A(a0)	; $035746
	move.w	#$0,$1C(a0)	; $03574C
	btst	#$0,$2A(a0)	; $035752
	bne.s	locret_035760	; $035758
	bset	#$5,$2A(a0)	; $03575A
locret_035760:
	rts	; $035760
loc_035762:
	sub.w	d1,$1A(a0)	; $035762
	rts	; $035766
loc_035768:
	addi.b	#$30,d3	; $035768
	cmpi.b	#$60,d3	; $03576C
	bcs.s	locret_035760	; $035770
	sub.w	d1,$18(a0)	; $035772
	move.w	#$0,$1A(a0)	; $035776
	move.w	#$0,$1C(a0)	; $03577C
	btst	#$0,$2A(a0)	; $035782
	beq.s	locret_035760	; $035788
	bset	#$5,$2A(a0)	; $03578A
	rts	; $035790
loc_035792:
	add.w	d1,$1A(a0)	; $035792
	rts	; $035796
sub_035798:
	move.b	#$C,$1E(a0)	; $035798
	move.b	#$A,$1F(a0)	; $03579E
	moveq	#$3,d0	; $0357A4
	move.b	d0,(PRIMARY_ANGLE).w	; $0357A6
	move.b	d0,(SECONDARY_ANGLE).w	; $0357AA
	jsr	(Sonic_CheckFloor).l	; $0357AE
	tst.b	d3	; $0357B4
	bpl.s	loc_0357C4	; $0357B6
	cmpi.b	#$E2,d3	; $0357B8
	bcc.s	loc_0357CE	; $0357BC
	move.b	#$E2,d3	; $0357BE
	bra.s	loc_0357CE	; $0357C2
loc_0357C4:
	cmpi.b	#$1E,d3	; $0357C4
	bls.s	loc_0357CE	; $0357C8
	move.b	#$1E,d3	; $0357CA
loc_0357CE:
	move.b	d3,$26(a0)	; $0357CE
	tst.w	d1	; $0357D2
	beq.s	locret_0357E2	; $0357D4
	bpl.s	loc_0357E4	; $0357D6
	cmpi.w	#$FFF2,d1	; $0357D8
	blt.s	locret_0357E2	; $0357DC
	add.w	d1,$14(a0)	; $0357DE
locret_0357E2:
	rts	; $0357E2
loc_0357E4:
	move.b	$18(a0),d0	; $0357E4
	bpl.s	loc_0357EC	; $0357E8
	neg.b	d0	; $0357EA
loc_0357EC:
	addq.b	#4,d0	; $0357EC
	cmpi.b	#$E,d0	; $0357EE
	bcs.s	loc_0357F8	; $0357F2
	move.b	#$E,d0	; $0357F4
loc_0357F8:
	cmp.b	d0,d1	; $0357F8
	bgt.s	loc_035802	; $0357FA
	add.w	d1,$14(a0)	; $0357FC
	rts	; $035800
loc_035802:
	bset	#$1,$2A(a0)	; $035802
	bclr	#$5,$2A(a0)	; $035808
	move.b	#$0,$34(a0)	; $03580E
	rts	; $035814
sub_035816:
	moveq	#$0,d0	; $035816
	move.b	(a4),d0	; $035818
	move.w	off_035822(pc,d0.w),d0	; $03581A
	jmp	off_035822(pc,d0.w)	; $03581E
off_035822:
	dc.w loc_03582E-off_035822	; $035822
	dc.w loc_035876-off_035822	; $035824
	dc.w loc_0358E6-off_035822	; $035826
	dc.w loc_03582A-off_035822	; $035828
loc_03582A:
	clr.w	(a4)	; $03582A
	rts	; $03582C
loc_03582E:
	moveq	#$0,d1	; $03582E
	move.b	$7(a0),d1	; $035830
	addi.w	#$B,d1	; $035834
	moveq	#$0,d2	; $035838
	move.b	$6(a0),d2	; $03583A
	move.w	d2,d3	; $03583E
	addq.w	#1,d3	; $035840
	move.w	$10(a0),d4	; $035842
	jsr	(sub_01CDBC).l	; $035846
	btst	d6,$2A(a0)	; $03584C
	bne.s	loc_035854	; $035850
	rts	; $035852
loc_035854:
	tst.b	$37(a1)	; $035854
	bmi.s	locret_035874	; $035858
	addq.b	#2,(a4)	; $03585A
	move.b	#$0,$1(a4)	; $03585C
	move.w	$10(a0),d0	; $035862
	sub.w	$10(a1),d0	; $035866
	bcc.s	loc_035872	; $03586A
	move.b	#$1,$1(a4)	; $03586C
loc_035872:
	bra.s	loc_035894	; $035872
locret_035874:
	rts	; $035874
loc_035876:
	moveq	#$0,d1	; $035876
	move.b	$7(a0),d1	; $035878
	addi.w	#$B,d1	; $03587C
	moveq	#$0,d2	; $035880
	move.b	$6(a0),d2	; $035882
	move.w	d2,d3	; $035886
	addq.w	#1,d3	; $035888
	move.w	$10(a0),d4	; $03588A
	jsr	(sub_01CDBC).l	; $03588E
loc_035894:
	btst	d6,$2A(a0)	; $035894
	bne.s	loc_03589C	; $035898
	clr.b	(a4)	; $03589A
loc_03589C:
	move.w	$10(a1),d0	; $03589C
	sub.w	$10(a0),d0	; $0358A0
	tst.b	$1(a4)	; $0358A4
	beq.s	loc_0358AE	; $0358A8
	addi.w	#$F,d0	; $0358AA
loc_0358AE:
	cmpi.w	#$10,d0	; $0358AE
	bcc.s	locret_0358E4	; $0358B2
	move.w	$10(a0),$10(a1)	; $0358B4
	move.b	$44(a1),d0	; $0358BA
	addi.b	#$18,d0	; $0358BE
	move.b	d0,$1E(a1)	; $0358C2
	bset	#$0,$2E(a1)	; $0358C6
	move.b	#$80,$37(a1)	; $0358CC
	bclr	d6,$2A(a0)	; $0358D2
	bclr	#$3,$2A(a1)	; $0358D6
	bset	#$1,$2A(a1)	; $0358DC
	addq.b	#2,(a4)	; $0358E2
locret_0358E4:
	rts	; $0358E4
loc_0358E6:
	cmpi.b	#$4,$5(a1)	; $0358E6
	bcc.w	sub_035ABE	; $0358EC
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0358F0
	bne.s	loc_03592E	; $0358F4
	move.w	d5,d0	; $0358F6
	andi.w	#$70,d0	; $0358F8
	beq.w	loc_03594C	; $0358FC
	move.w	#$F980,$1A(a1)	; $035900
	move.b	#$1,$40(a1)	; $035906
	move.b	#$E,$1E(a1)	; $03590C
	move.b	#$7,$1F(a1)	; $035912
	move.b	#$2,$20(a1)	; $035918
	bset	#$2,$2A(a1)	; $03591E
	move.w	#$62,d0	; $035924
	jsr	(loc_00160A).l	; $035928
loc_03592E:
	bclr	#$0,$2E(a1)	; $03592E
	move.b	#$0,$37(a1)	; $035934
	bset	#$1,$2A(a1)	; $03593A
	clr.b	(a4)	; $035940
	cmpa.w	#$B000,a1	; $035942
	beq.w	sub_035ABE	; $035946
locret_03594A:
	rts	; $03594A
loc_03594C:
	move.w	d5,d0	; $03594C
	andi.w	#$C00,d0	; $03594E
	bne.s	loc_03596C	; $035952
	tst.w	$18(a0)	; $035954
	beq.s	loc_03596C	; $035958
	bclr	#$0,$2A(a1)	; $03595A
	tst.w	$18(a0)	; $035960
	bpl.s	loc_03596C	; $035964
	bset	#$0,$2A(a1)	; $035966
loc_03596C:
	move.b	$44(a1),d0	; $03596C
	addi.b	#$18,d0	; $035970
	move.b	d0,$1E(a1)	; $035974
	cmpa.w	#$B04A,a1	; $035978
	bne.s	loc_035980	; $03597C
	rts	; $03597E
loc_035980:
	move.l	a0,-(a7)	; $035980
	movea.l	a1,a0	; $035982
	move.w	d5,d3	; $035984
	cmpi.b	#$10,$20(a0)	; $035986
	beq.s	loc_035994	; $03598C
	jsr	(sub_035E28).l	; $03598E
loc_035994:
	jsr	(Player_LevelBound).l	; $035994
	jsr	(MoveSprite2_01A5A4).l	; $03599A
	movea.l	(a7)+,a0	; $0359A0
	cmpi.b	#$10,$20(a1)	; $0359A2
	bne.s	loc_0359CA	; $0359A8
	move.w	$18(a1),$18(a0)	; $0359AA
	move.w	$1A(a1),$1A(a0)	; $0359B0
	addi.w	#$38,$1A(a1)	; $0359B6
	bset	#$1,$2A(a0)	; $0359BC
	move.b	#$0,$34(a0)	; $0359C2
	rts	; $0359C8
loc_0359CA:
	bclr	#$6,$37(a1)	; $0359CA
	beq.s	loc_0359DE	; $0359D0
	move.w	#$0,$1C(a0)	; $0359D2
	move.w	#$0,$18(a0)	; $0359D8
loc_0359DE:
	bclr	#$5,$37(a1)	; $0359DE
	beq.s	loc_0359EC	; $0359E4
	move.w	#$0,$1A(a0)	; $0359E6
loc_0359EC:
	move.w	$18(a0),$18(a1)	; $0359EC
	move.w	$1A(a0),$1A(a1)	; $0359F2
	move.w	$46(a1),$46(a0)	; $0359F8
	tst.b	$34(a0)	; $0359FE
	bne.w	locret_03594A	; $035A02
	move.w	$10(a1),d0	; $035A06
	sub.w	$10(a0),d0	; $035A0A
	beq.w	loc_035A94	; $035A0E
	bcc.w	loc_035A54	; $035A12
	cmpi.w	#$FE00,$18(a0)	; $035A16
	ble.s	loc_035A2E	; $035A1C
	add.w	d0,$18(a0)	; $035A1E
	add.w	d0,$18(a0)	; $035A22
	add.w	d0,$18(a0)	; $035A26
	add.w	d0,$18(a0)	; $035A2A
loc_035A2E:
	add.w	d0,$24(a0)	; $035A2E
	move.w	$18(a0),d0	; $035A32
	bpl.s	loc_035A4C	; $035A36
	asr.w	#4,d0	; $035A38
	subi.w	#$8,$1A(a0)	; $035A3A
	cmpi.w	#$FF00,$1A(a0)	; $035A40
	ble.s	loc_035A4C	; $035A46
	add.w	d0,$1A(a0)	; $035A48
loc_035A4C:
	bset	#$1,$2A(a0)	; $035A4C
	rts	; $035A52
loc_035A54:
	cmpi.w	#$200,$18(a0)	; $035A54
	bge.s	loc_035A6C	; $035A5A
	add.w	d0,$18(a0)	; $035A5C
	add.w	d0,$18(a0)	; $035A60
	add.w	d0,$18(a0)	; $035A64
	add.w	d0,$18(a0)	; $035A68
loc_035A6C:
	add.w	d0,$24(a0)	; $035A6C
	move.w	$18(a0),d0	; $035A70
	bmi.s	loc_035A8C	; $035A74
	neg.w	d0	; $035A76
	asr.w	#4,d0	; $035A78
	subi.w	#$8,$1A(a0)	; $035A7A
	cmpi.w	#$FF00,$1A(a0)	; $035A80
	ble.s	loc_035A8C	; $035A86
	add.w	d0,$1A(a0)	; $035A88
loc_035A8C:
	bset	#$1,$2A(a0)	; $035A8C
	rts	; $035A92
loc_035A94:
	moveq	#$1,d0	; $035A94
	tst.w	$18(a0)	; $035A96
	beq.s	loc_035AA4	; $035A9A
	bmi.s	loc_035AA0	; $035A9C
	neg.w	d0	; $035A9E
loc_035AA0:
	add.w	d0,$18(a0)	; $035AA0
loc_035AA4:
	add.w	d0,$24(a0)	; $035AA4
	tst.w	$1A(a0)	; $035AA8
	bpl.s	locret_035AB2	; $035AAC
	clr.w	$1A(a0)	; $035AAE
locret_035AB2:
	rts	; $035AB2
	clr.w	$18(a0)	; $035AB4
	clr.w	$1A(a0)	; $035AB8
	rts	; $035ABC
sub_035ABE:
	move.l	#loc_0356BC,(a0)	; $035ABE
	lea	(PLAYER_1).w,a2	; $035AC4
	cmpi.b	#$4,$40(a0)	; $035AC8
	bne.s	loc_035AE2	; $035ACE
	bclr	#$0,$2E(a2)	; $035AD0
	move.b	#$0,$37(a2)	; $035AD6
	bset	#$1,$2A(a2)	; $035ADC
loc_035AE2:
	tst.b	$40(a0)	; $035AE2
	beq.s	loc_035AEE	; $035AE6
	bclr	#$3,$2A(a2)	; $035AE8
loc_035AEE:
	lea	(PLAYER_2).w,a2	; $035AEE
	cmpi.b	#$4,$42(a0)	; $035AF2
	bne.s	loc_035B0C	; $035AF8
	bclr	#$0,$2E(a2)	; $035AFA
	move.b	#$0,$37(a2)	; $035B00
	bset	#$1,$2A(a2)	; $035B06
loc_035B0C:
	tst.b	$42(a0)	; $035B0C
	beq.s	loc_035B18	; $035B10
	bclr	#$3,$2A(a2)	; $035B12
loc_035B18:
	move.b	#$6,$40(a0)	; $035B18
	move.b	#$6,$42(a0)	; $035B1E
	rts	; $035B24
sub_035B26:
	btst	#$3,$2A(a1)	; $035B26
	bne.s	loc_035B56	; $035B2C
	cmpi.b	#$4,(a4)	; $035B2E
	bcs.s	locret_035B54	; $035B32
	move.w	$14(a0),d0	; $035B34
	subi.w	#$C,d0	; $035B38
	moveq	#$0,d1	; $035B3C
	move.b	$44(a1),d1	; $035B3E
	sub.w	d1,d0	; $035B42
	move.w	d0,$14(a1)	; $035B44
	move.w	$10(a0),$10(a1)	; $035B48
	move.b	#$0,$2D(a0)	; $035B4E
locret_035B54:
	rts	; $035B54
loc_035B56:
	cmpi.b	#$4,(a4)	; $035B56
	bcs.s	locret_035B8C	; $035B5A
	movea.w	$42(a1),a2	; $035B5C
	cmpi.l	#loc_0330D0,(a2)	; $035B60
	bne.s	loc_035B6C	; $035B66
	bsr.w	sub_035ABE	; $035B68
loc_035B6C:
	move.w	$10(a0),$10(a1)	; $035B6C
	move.w	$14(a1),d0	; $035B72
	moveq	#$0,d1	; $035B76
	move.b	$44(a1),d1	; $035B78
	add.w	d1,d0	; $035B7C
	addi.w	#$D,d0	; $035B7E
	move.w	d0,$14(a0)	; $035B82
	move.b	#$1,$2D(a0)	; $035B86
locret_035B8C:
	rts	; $035B8C
sub_035B8E:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $035B8E
	cmpi.b	#$C,$46(a0)	; $035B94
	beq.s	loc_035BA2	; $035B9A
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $035B9C
loc_035BA2:
	move.b	$47(a0),d5	; $035BA2
	move.w	$18(a0),d1	; $035BA6
	move.w	$1A(a0),d2	; $035BAA
	jsr	(loc_00226C).l	; $035BAE
	subi.b	#$20,d0	; $035BB4
	andi.b	#$C0,d0	; $035BB8
	cmpi.b	#$40,d0	; $035BBC
	beq.w	loc_035C92	; $035BC0
	cmpi.b	#$80,d0	; $035BC4
	beq.w	loc_035D1C	; $035BC8
	cmpi.b	#$C0,d0	; $035BCC
	beq.w	loc_035D9E	; $035BD0
	move.b	#$C,$1E(a0)	; $035BD4
	move.b	#$18,$1F(a0)	; $035BDA
	jsr	(sub_010D3C).l	; $035BE0
	tst.w	d1	; $035BE6
	bpl.s	loc_035BF4	; $035BE8
	sub.w	d1,$10(a0)	; $035BEA
	move.w	#$0,$18(a0)	; $035BEE
loc_035BF4:
	jsr	(sub_010AA4).l	; $035BF4
	tst.w	d1	; $035BFA
	bpl.s	loc_035C08	; $035BFC
	add.w	d1,$10(a0)	; $035BFE
	move.w	#$0,$18(a0)	; $035C02
loc_035C08:
	move.b	#$1F,$1E(a0)	; $035C08
	move.b	#$A,$1F(a0)	; $035C0E
	jsr	(Sonic_CheckFloor).l	; $035C14
	tst.w	d1	; $035C1A
	bpl.s	locret_035C90	; $035C1C
	move.b	$1A(a0),d2	; $035C1E
	addq.b	#8,d2	; $035C22
	neg.b	d2	; $035C24
	cmp.b	d2,d1	; $035C26
	bge.s	loc_035C2E	; $035C28
	cmp.b	d2,d0	; $035C2A
	blt.s	locret_035C90	; $035C2C
loc_035C2E:
	add.w	d1,$14(a0)	; $035C2E
	move.b	d3,$26(a0)	; $035C32
	bclr	#$1,$2A(a0)	; $035C36
	move.b	#$0,$2D(a0)	; $035C3C
	move.b	d3,d0	; $035C42
	addi.b	#$20,d0	; $035C44
	andi.b	#$40,d0	; $035C48
	bne.s	loc_035C6E	; $035C4C
	move.b	d3,d0	; $035C4E
	addi.b	#$10,d0	; $035C50
	andi.b	#$20,d0	; $035C54
	beq.s	loc_035C60	; $035C58
	asr.w	$1A(a0)	; $035C5A
	bra.s	loc_035C82	; $035C5E
loc_035C60:
	move.w	#$0,$1A(a0)	; $035C60
	move.w	$18(a0),$1C(a0)	; $035C66
	rts	; $035C6C
loc_035C6E:
	move.w	#$0,$18(a0)	; $035C6E
	cmpi.w	#$FC0,$1A(a0)	; $035C74
	ble.s	loc_035C82	; $035C7A
	move.w	#$FC0,$1A(a0)	; $035C7C
loc_035C82:
	move.w	$1A(a0),$1C(a0)	; $035C82
	tst.b	d3	; $035C88
	bpl.s	locret_035C90	; $035C8A
	neg.w	$1C(a0)	; $035C8C
locret_035C90:
	rts	; $035C90
loc_035C92:
	move.b	#$C,$1E(a0)	; $035C92
	move.b	#$18,$1F(a0)	; $035C98
	jsr	(sub_010D3C).l	; $035C9E
	tst.w	d1	; $035CA4
	bpl.s	loc_035CC2	; $035CA6
	sub.w	d1,$10(a0)	; $035CA8
	addi.b	#$30,d3	; $035CAC
	cmpi.b	#$60,d3	; $035CB0
	bcs.s	loc_035CC2	; $035CB4
	move.w	#$0,$18(a0)	; $035CB6
	move.w	$1A(a0),$1C(a0)	; $035CBC
loc_035CC2:
	move.b	#$1F,$1E(a0)	; $035CC2
	move.b	#$A,$1F(a0)	; $035CC8
	jsr	(sub_010BE4).l	; $035CCE
	tst.w	d1	; $035CD4
	bpl.s	loc_035CEA	; $035CD6
	sub.w	d1,$14(a0)	; $035CD8
	tst.w	$1A(a0)	; $035CDC
	bpl.s	locret_035CE8	; $035CE0
	move.w	#$0,$1A(a0)	; $035CE2
locret_035CE8:
	rts	; $035CE8
loc_035CEA:
	tst.w	$1A(a0)	; $035CEA
	bmi.s	locret_035D1A	; $035CEE
	jsr	(Sonic_CheckFloor).l	; $035CF0
	tst.w	d1	; $035CF6
	bpl.s	locret_035D1A	; $035CF8
	add.w	d1,$14(a0)	; $035CFA
	move.b	d3,$26(a0)	; $035CFE
	bclr	#$1,$2A(a0)	; $035D02
	move.b	#$0,$2D(a0)	; $035D08
	move.w	#$0,$1A(a0)	; $035D0E
	move.w	$18(a0),$1C(a0)	; $035D14
locret_035D1A:
	rts	; $035D1A
loc_035D1C:
	move.b	#$C,$1E(a0)	; $035D1C
	move.b	#$18,$1F(a0)	; $035D22
	jsr	(sub_010D3C).l	; $035D28
	tst.w	d1	; $035D2E
	bpl.s	loc_035D3C	; $035D30
	sub.w	d1,$10(a0)	; $035D32
	move.w	#$0,$18(a0)	; $035D36
loc_035D3C:
	jsr	(sub_010AA4).l	; $035D3C
	tst.w	d1	; $035D42
	bpl.s	loc_035D50	; $035D44
	add.w	d1,$10(a0)	; $035D46
	move.w	#$0,$18(a0)	; $035D4A
loc_035D50:
	move.b	#$1F,$1E(a0)	; $035D50
	move.b	#$A,$1F(a0)	; $035D56
	jsr	(sub_010BE4).l	; $035D5C
	tst.w	d1	; $035D62
	bpl.s	locret_035D9C	; $035D64
	sub.w	d1,$14(a0)	; $035D66
	move.b	d3,d0	; $035D6A
	addi.b	#$20,d0	; $035D6C
	andi.b	#$40,d0	; $035D70
	bne.s	loc_035D7E	; $035D74
	move.w	#$0,$1A(a0)	; $035D76
	rts	; $035D7C
loc_035D7E:
	move.b	d3,$26(a0)	; $035D7E
	bclr	#$1,$2A(a0)	; $035D82
	move.b	#$0,$2D(a0)	; $035D88
	move.w	$1A(a0),$1C(a0)	; $035D8E
	tst.b	d3	; $035D94
	bpl.s	locret_035D9C	; $035D96
	neg.w	$1C(a0)	; $035D98
locret_035D9C:
	rts	; $035D9C
loc_035D9E:
	move.b	#$C,$1E(a0)	; $035D9E
	move.b	#$18,$1F(a0)	; $035DA4
	jsr	(sub_010AA4).l	; $035DAA
	tst.w	d1	; $035DB0
	bpl.s	loc_035DCE	; $035DB2
	add.w	d1,$10(a0)	; $035DB4
	addi.b	#$30,d3	; $035DB8
	cmpi.b	#$60,d3	; $035DBC
	bcs.s	loc_035DCE	; $035DC0
	move.w	#$0,$18(a0)	; $035DC2
	move.w	$1A(a0),$1C(a0)	; $035DC8
loc_035DCE:
	move.b	#$1F,$1E(a0)	; $035DCE
	move.b	#$A,$1F(a0)	; $035DD4
	jsr	(sub_010BE4).l	; $035DDA
	tst.w	d1	; $035DE0
	bpl.s	loc_035DF6	; $035DE2
	sub.w	d1,$14(a0)	; $035DE4
	tst.w	$1A(a0)	; $035DE8
	bpl.s	locret_035DF4	; $035DEC
	move.w	#$0,$1A(a0)	; $035DEE
locret_035DF4:
	rts	; $035DF4
loc_035DF6:
	tst.w	$1A(a0)	; $035DF6
	bmi.s	locret_035E26	; $035DFA
	jsr	(Sonic_CheckFloor).l	; $035DFC
	tst.w	d1	; $035E02
	bpl.s	locret_035E26	; $035E04
	add.w	d1,$14(a0)	; $035E06
	move.b	d3,$26(a0)	; $035E0A
	bclr	#$1,$2A(a0)	; $035E0E
	move.b	#$0,$2D(a0)	; $035E14
	move.w	#$0,$1A(a0)	; $035E1A
	move.w	$18(a0),$1C(a0)	; $035E20
locret_035E26:
	rts	; $035E26
sub_035E28:
	move.w	#$600,d6	; $035E28
	move.w	#$C,d5	; $035E2C
	move.w	#$80,d4	; $035E30
	btst	#$A,d3	; $035E34
	beq.s	loc_035E3E	; $035E38
	bsr.w	sub_035E80	; $035E3A
loc_035E3E:
	btst	#$B,d3	; $035E3E
	beq.s	loc_035E48	; $035E42
	bsr.w	sub_035F08	; $035E44
loc_035E48:
	move.w	d3,d0	; $035E48
	andi.w	#$C00,d0	; $035E4A
	bne.s	loc_035E72	; $035E4E
	move.w	$1C(a0),d0	; $035E50
	beq.s	loc_035E72	; $035E54
	bmi.s	loc_035E66	; $035E56
	sub.w	d5,d0	; $035E58
	bcc.s	loc_035E60	; $035E5A
	move.w	#$0,d0	; $035E5C
loc_035E60:
	move.w	d0,$1C(a0)	; $035E60
	bra.s	loc_035E72	; $035E64
loc_035E66:
	add.w	d5,d0	; $035E66
	bcc.s	loc_035E6E	; $035E68
	move.w	#$0,d0	; $035E6A
loc_035E6E:
	move.w	d0,$1C(a0)	; $035E6E
loc_035E72:
	move.w	$1C(a0),$18(a0)	; $035E72
	move.w	#$0,$1A(a0)	; $035E78
	rts	; $035E7E
sub_035E80:
	move.w	$1C(a0),d0	; $035E80
	beq.s	loc_035E88	; $035E84
	bpl.s	loc_035EBA	; $035E86
loc_035E88:
	bset	#$0,$2A(a0)	; $035E88
	bne.s	loc_035E9C	; $035E8E
	bclr	#$5,$2A(a0)	; $035E90
	move.b	#$1,$21(a0)	; $035E96
loc_035E9C:
	sub.w	d5,d0	; $035E9C
	move.w	d6,d1	; $035E9E
	neg.w	d1	; $035EA0
	cmp.w	d1,d0	; $035EA2
	bgt.s	loc_035EAE	; $035EA4
	add.w	d5,d0	; $035EA6
	cmp.w	d1,d0	; $035EA8
	ble.s	loc_035EAE	; $035EAA
	move.w	d1,d0	; $035EAC
loc_035EAE:
	move.w	d0,$1C(a0)	; $035EAE
	move.b	#$0,$20(a0)	; $035EB2
	rts	; $035EB8
loc_035EBA:
	sub.w	d4,d0	; $035EBA
	bcc.s	loc_035EC2	; $035EBC
	move.w	#$FF80,d0	; $035EBE
loc_035EC2:
	move.w	d0,$1C(a0)	; $035EC2
	move.b	$26(a0),d0	; $035EC6
	addi.b	#$20,d0	; $035ECA
	andi.b	#$C0,d0	; $035ECE
	bne.s	locret_035F06	; $035ED2
	cmpi.w	#$400,d0	; $035ED4
	blt.s	locret_035F06	; $035ED8
	move.b	#$D,$20(a0)	; $035EDA
	bclr	#$0,$2A(a0)	; $035EE0
	move.w	#$36,d0	; $035EE6
	jsr	(loc_00160A).l	; $035EEA
	movea.l	a0,a2	; $035EF0
	suba.w	#$B000,a2	; $035EF2
	adda.w	#$CC54,a2	; $035EF6
	move.b	#$6,$5(a2)	; $035EFA
	move.b	#$15,$22(a2)	; $035F00
locret_035F06:
	rts	; $035F06
sub_035F08:
	move.w	$1C(a0),d0	; $035F08
	bmi.s	loc_035F3C	; $035F0C
	bclr	#$0,$2A(a0)	; $035F0E
	beq.s	loc_035F22	; $035F14
	bclr	#$5,$2A(a0)	; $035F16
	move.b	#$1,$21(a0)	; $035F1C
loc_035F22:
	add.w	d5,d0	; $035F22
	cmp.w	d6,d0	; $035F24
	blt.s	loc_035F30	; $035F26
	sub.w	d5,d0	; $035F28
	cmp.w	d6,d0	; $035F2A
	bge.s	loc_035F30	; $035F2C
	move.w	d6,d0	; $035F2E
loc_035F30:
	move.w	d0,$1C(a0)	; $035F30
	move.b	#$0,$20(a0)	; $035F34
	rts	; $035F3A
loc_035F3C:
	add.w	d4,d0	; $035F3C
	bcc.s	loc_035F44	; $035F3E
	move.w	#$80,d0	; $035F40
loc_035F44:
	move.w	d0,$1C(a0)	; $035F44
	move.b	$26(a0),d0	; $035F48
	addi.b	#$20,d0	; $035F4C
	andi.b	#$C0,d0	; $035F50
	bne.s	locret_035F88	; $035F54
	cmpi.w	#$FC00,d0	; $035F56
	bgt.s	locret_035F88	; $035F5A
	move.b	#$D,$20(a0)	; $035F5C
	bset	#$0,$2A(a0)	; $035F62
	move.w	#$36,d0	; $035F68
	jsr	(loc_00160A).l	; $035F6C
	movea.l	a0,a2	; $035F72
	suba.w	#$B000,a2	; $035F74
	adda.w	#$CC54,a2	; $035F78
	move.b	#$6,$5(a2)	; $035F7C
	move.b	#$15,$22(a2)	; $035F82
locret_035F88:
	rts	; $035F88
sub_035F8A:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $035F8A
	bne.s	locret_035FEC	; $035F8E
	tst.b	$34(a0)	; $035F90
	beq.s	locret_035FEC	; $035F94
	lea	(word_0360A8).l,a1	; $035F96
	tst.b	(CURRENT_ACT).w	; $035F9C
	beq.s	loc_035FA8	; $035FA0
	lea	(word_03611A).l,a1	; $035FA2
loc_035FA8:
	move.w	(a1)+,d6	; $035FA8
	move.w	$10(a0),d2	; $035FAA
	move.w	$14(a0),d3	; $035FAE
loc_035FB2:
	move.w	(a1),d0	; $035FB2
	sub.w	d2,d0	; $035FB4
	addi.w	#$10,d0	; $035FB6
	cmpi.w	#$20,d0	; $035FBA
	bcc.s	loc_035FE4	; $035FBE
	move.w	$2(a1),d1	; $035FC0
	sub.w	d3,d1	; $035FC4
	addi.w	#$10,d1	; $035FC6
	cmpi.w	#$20,d1	; $035FCA
	bcc.s	loc_035FE4	; $035FCE
	move.w	$1C(a0),d0	; $035FD0
	move.b	$4(a1),d2	; $035FD4
	andi.b	#$7F,d2	; $035FD8
	beq.s	loc_035FE0	; $035FDC
	neg.w	d0	; $035FDE
loc_035FE0:
	tst.w	d0	; $035FE0
	bpl.s	loc_035FEE	; $035FE2
loc_035FE4:
	adda.w	#$10,a1	; $035FE4
	dbf	d6,loc_035FB2	; $035FE8
locret_035FEC:
	rts	; $035FEC
loc_035FEE:
	move.b	#$1,$35(a0)	; $035FEE
	move.w	$4(a1),$3E(a0)	; $035FF4
	addq.w	#6,a1	; $035FFA
	move.w	(a1)+,d4	; $035FFC
	move.w	d4,$30(a0)	; $035FFE

 if * <> $36002
  fatal "Section size changed: General/Objects/Objects_034002.asm"
 endif
