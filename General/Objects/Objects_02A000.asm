; ROM $02A000-$02C000 (end exclusive)
 if * <> $2A000
  fatal "Section start moved: General/Objects/Objects_02A000.asm"
 endif

	move.w	$10(a0),$10(a1)	; $02A000
	move.w	$14(a0),$14(a1)	; $02A006
	move.l	#$2A536,$C(a1)	; $02A00C
	move.w	#$2455,$A(a1)	; $02A014
	move.b	#$18,$7(a1)	; $02A01A
	move.b	#$18,$6(a1)	; $02A020
	ori.b	#$4,$4(a1)	; $02A026
	move.w	#$280,$8(a1)	; $02A02C
	move.b	#$6,$22(a1)	; $02A032
	move.w	a0,$42(a1)	; $02A038
loc_02A03C:
	move.b	#$2,$22(a0)	; $02A03C
	move.b	#$2,$26(a0)	; $02A042
	move.l	#Obj_LBZTubeElevatorActive,(a0)	; $02A048
Obj_LBZTubeElevatorActive:
	bsr.w	LBZTubeElevator_Action	; $02A04E
	lea	(PLAYER_1).w,a1	; $02A052
	lea	$38(a0),a2	; $02A056
	bsr.w	LBZTubeElevator_CheckPlayer	; $02A05A
	lea	(PLAYER_2).w,a1	; $02A05E
	addq.w	#1,a2	; $02A062
	bsr.w	LBZTubeElevator_CheckPlayer	; $02A064
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02A068
Obj_LBZTubeElevatorClosed:
	lea	(PLAYER_1).w,a1	; $02A06E
	btst	#$3,$2A(a1)	; $02A072
	beq.s	loc_02A092	; $02A078
	tst.b	$2E(a1)	; $02A07A
	beq.s	loc_02A092	; $02A07E
	movea.w	$42(a1),a2	; $02A080
	cmpi.l	#Obj_LBZTubeElevatorActive,(a2)	; $02A084
	bne.s	loc_02A092	; $02A08A
	move.w	#$7FF0,$10(a0)	; $02A08C
loc_02A092:
	lea	$2E(a0),a4	; $02A092
	addq.b	#2,$1(a4)	; $02A096
	move.b	$1(a4),d0	; $02A09A
	cmpi.b	#$B0,d0	; $02A09E
	bcs.s	loc_02A0AE	; $02A0A2
	cmpi.b	#$D0,d0	; $02A0A4
	bcc.s	loc_02A0AE	; $02A0A8
	addi.b	#$20,d0	; $02A0AA
loc_02A0AE:
	move.b	d0,$1(a4)	; $02A0AE
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02A0B2
	cmpi.w	#$100,d0	; $02A0B8
	bne.s	loc_02A0C0	; $02A0BC
	subq.w	#1,d0	; $02A0BE
loc_02A0C0:
	asr.w	#6,d0	; $02A0C0
	move.w	$46(a0),d2	; $02A0C2
	sub.w	d0,d2	; $02A0C6
	move.w	d2,$14(a0)	; $02A0C8
	moveq	#$0,d1	; $02A0CC
	move.b	$7(a0),d1	; $02A0CE
	addi.w	#$B,d1	; $02A0D2
	moveq	#$0,d2	; $02A0D6
	move.b	$6(a0),d2	; $02A0D8
	move.w	d2,d3	; $02A0DC
	addq.w	#1,d3	; $02A0DE
	move.w	$10(a0),d4	; $02A0E0
	jsr	(SolidObjectFull).l	; $02A0E4
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02A0EA
loc_02A0F0:
	movea.w	$42(a0),a1	; $02A0F0
	move.w	$10(a1),$10(a0)	; $02A0F4
	move.w	$14(a1),$14(a0)	; $02A0FA
	tst.b	$4(a1)	; $02A100
	bpl.s	loc_02A11A	; $02A104
	moveq	#$0,d0	; $02A106
	move.b	$22(a1),d0	; $02A108
	move.b	byte_02A120(pc,d0.w),d0	; $02A10C
	ext.w	d0	; $02A110
	add.w	$10(a1),d0	; $02A112
	move.w	d0,$10(a0)	; $02A116
loc_02A11A:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02A11A
byte_02A120:
	dc.b $00,$F8,$F8,$00,$08,$08	; $02A120 data
LBZTubeElevator_Action:
	lea	$2E(a0),a4	; $02A126
	movea.l	a0,a1	; $02A12A
	moveq	#$0,d0	; $02A12C
	move.b	(a4),d0	; $02A12E
	move.w	LBZTubeElevator_Index(pc,d0.w),d0	; $02A130
	jmp	LBZTubeElevator_Index(pc,d0.w)	; $02A134
LBZTubeElevator_Index:
	dc.w LBZTubeElevator_WaitPlayer-LBZTubeElevator_Index	; $02A138
	dc.w LBZTubeElevator_StartSpin-LBZTubeElevator_Index	; $02A13A
	dc.w LBZTubeElevator_MovePath-LBZTubeElevator_Index	; $02A13C
	dc.w LBZTubeElevator_SlowSpin-LBZTubeElevator_Index	; $02A13E
	dc.w LBZTubeElevator_WaitExit-LBZTubeElevator_Index	; $02A140
	dc.w LBZTubeElevator_EndSpin-LBZTubeElevator_Index	; $02A142
	dc.w LBZTubeElevator_Closed-LBZTubeElevator_Index	; $02A144
LBZTubeElevator_WaitPlayer:
	cmpi.w	#$200,$38(a0)	; $02A146
	beq.s	loc_02A156	; $02A14C
	cmpi.w	#$202,$38(a0)	; $02A14E
	bne.s	loc_02A162	; $02A154
loc_02A156:
	addq.b	#2,(a4)	; $02A156
	moveq	#$3C,d0	; $02A158
	jsr	(loc_00160A).l	; $02A15A
	bra.s	LBZTubeElevator_StartSpin	; $02A160
loc_02A162:
	addq.b	#2,$1(a4)	; $02A162
	move.b	$1(a4),d0	; $02A166
	cmpi.b	#$B0,d0	; $02A16A
	bcs.s	loc_02A17A	; $02A16E
	cmpi.b	#$D0,d0	; $02A170
	bcc.s	loc_02A17A	; $02A174
	addi.b	#$20,d0	; $02A176
loc_02A17A:
	move.b	d0,$1(a4)	; $02A17A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02A17E
	cmpi.w	#$100,d0	; $02A184
	bne.s	loc_02A18C	; $02A188
	subq.w	#1,d0	; $02A18A
loc_02A18C:
	asr.w	#6,d0	; $02A18C
	move.w	$46(a0),d2	; $02A18E
	sub.w	d0,d2	; $02A192
	move.w	d2,$14(a0)	; $02A194
	moveq	#$0,d1	; $02A198
	move.b	$7(a0),d1	; $02A19A
	addi.w	#$B,d1	; $02A19E
	move.w	#$8,d2	; $02A1A2
	move.w	#$20,d3	; $02A1A6
	move.w	$10(a0),d4	; $02A1AA
	jsr	(SolidObjectFull_Offset).l	; $02A1AE
	rts	; $02A1B4
LBZTubeElevator_StartSpin:
	move.w	$22(a0),d0	; $02A1B6
	sub.w	$3C(a0),d0	; $02A1BA
	bcc.s	loc_02A1C4	; $02A1BE
	addi.w	#$600,d0	; $02A1C0
loc_02A1C4:
	move.w	d0,$22(a0)	; $02A1C4
	move.w	$26(a0),d0	; $02A1C8
	sub.w	$3C(a0),d0	; $02A1CC
	bcc.s	loc_02A1D6	; $02A1D0
	addi.w	#$C00,d0	; $02A1D2
loc_02A1D6:
	move.w	d0,$26(a0)	; $02A1D6
	cmpi.w	#$180,$3C(a0)	; $02A1DA
	bcc.s	loc_02A220	; $02A1E0
	addq.w	#2,$3C(a0)	; $02A1E2
loc_02A1E6:
	move.b	$1(a4),d0	; $02A1E6
	addq.b	#2,$1(a4)	; $02A1EA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02A1EE
	asr.w	#6,d0	; $02A1F4
	move.w	$46(a0),d2	; $02A1F6
	sub.w	d0,d2	; $02A1FA
	move.w	d2,$14(a0)	; $02A1FC
	moveq	#$0,d1	; $02A200
	move.b	$7(a0),d1	; $02A202
	addi.w	#$B,d1	; $02A206
	moveq	#$0,d2	; $02A20A
	move.b	$6(a0),d2	; $02A20C
	move.w	d2,d3	; $02A210
	addq.w	#1,d3	; $02A212
	move.w	$10(a0),d4	; $02A214
	jsr	(SolidObjectFull).l	; $02A218
	rts	; $02A21E
loc_02A220:
	addq.b	#2,(a4)	; $02A220
	move.w	#$180,$3C(a0)	; $02A222
	clr.b	$1(a4)	; $02A228
	bsr.w	AutoTunnel_GetPath	; $02A22C
	move.b	#$1,(FAST_V_SCROLL_FLAG).w	; $02A230
	bra.s	loc_02A1E6	; $02A236
LBZTubeElevator_MovePath:
	move.w	$22(a0),d0	; $02A238
	sub.w	$3C(a0),d0	; $02A23C
	bcc.s	loc_02A246	; $02A240
	addi.w	#$600,d0	; $02A242
loc_02A246:
	move.w	d0,$22(a0)	; $02A246
	move.w	$26(a0),d0	; $02A24A
	sub.w	$3C(a0),d0	; $02A24E
	bcc.s	loc_02A258	; $02A252
	addi.w	#$C00,d0	; $02A254
loc_02A258:
	move.w	d0,$26(a0)	; $02A258
	subq.b	#1,$2(a4)	; $02A25C
	bhi.w	loc_02A2AA	; $02A260
	movea.l	$6(a4),a2	; $02A264
	move.w	(a2)+,d4	; $02A268
	move.w	d4,$10(a1)	; $02A26A
	move.w	(a2)+,d5	; $02A26E
	move.w	d5,$14(a1)	; $02A270
	move.l	a2,$6(a4)	; $02A274
	subq.w	#4,$4(a4)	; $02A278
	beq.s	loc_02A28A	; $02A27C
	move.w	(a2)+,d4	; $02A27E
	move.w	(a2)+,d5	; $02A280
	move.w	#$1000,d2	; $02A282
	bra.w	AutoTunnel_CalcSpeed	; $02A286
loc_02A28A:
	addq.b	#2,(a4)	; $02A28A
	move.w	#$0,$18(a1)	; $02A28C
	move.w	#$0,$1A(a1)	; $02A292
	move.w	$14(a0),$46(a0)	; $02A298
	clr.b	$1(a4)	; $02A29E
	move.b	#$0,(FAST_V_SCROLL_FLAG).w	; $02A2A2
	rts	; $02A2A8
loc_02A2AA:
	move.l	$10(a1),d2	; $02A2AA
	move.l	$14(a1),d3	; $02A2AE
	move.w	$18(a1),d0	; $02A2B2
	ext.l	d0	; $02A2B6
	asl.l	#8,d0	; $02A2B8
	add.l	d0,d2	; $02A2BA
	move.w	$1A(a1),d0	; $02A2BC
	ext.l	d0	; $02A2C0
	asl.l	#8,d0	; $02A2C2
	add.l	d0,d3	; $02A2C4
	move.l	d2,$10(a1)	; $02A2C6
	move.l	d3,$14(a1)	; $02A2CA
	rts	; $02A2CE
LBZTubeElevator_SlowSpin:
	move.w	$22(a0),d0	; $02A2D0
	sub.w	$3C(a0),d0	; $02A2D4
	bcc.s	loc_02A2DE	; $02A2D8
	addi.w	#$600,d0	; $02A2DA
loc_02A2DE:
	move.w	d0,$22(a0)	; $02A2DE
	move.w	$26(a0),d0	; $02A2E2
	sub.w	$3C(a0),d0	; $02A2E6
	bcc.s	loc_02A2F0	; $02A2EA
	addi.w	#$C00,d0	; $02A2EC
loc_02A2F0:
	move.w	d0,$26(a0)	; $02A2F0
	cmpi.w	#$8,$3C(a0)	; $02A2F4
	bne.s	loc_02A318	; $02A2FA
	cmpi.b	#$2,$22(a0)	; $02A2FC
	bne.s	LBZTubeElevator_WaitExit	; $02A302
	addq.b	#2,(a4)	; $02A304
	move.w	$48(a0),d0	; $02A306
	beq.s	loc_02A316	; $02A30A
	movea.w	d0,a2	; $02A30C
	bclr	#$7,(a2)	; $02A30E
	clr.w	$48(a0)	; $02A312
loc_02A316:
	bra.s	LBZTubeElevator_WaitExit	; $02A316
loc_02A318:
	subq.w	#4,$3C(a0)	; $02A318
LBZTubeElevator_WaitExit:
	addq.b	#2,$1(a4)	; $02A31C
	move.b	$1(a4),d0	; $02A320
	cmpi.b	#$B0,d0	; $02A324
	bcs.s	loc_02A334	; $02A328
	cmpi.b	#$D0,d0	; $02A32A
	bcc.s	loc_02A334	; $02A32E
	addi.b	#$20,d0	; $02A330
loc_02A334:
	move.b	d0,$1(a4)	; $02A334
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02A338
	cmpi.w	#$100,d0	; $02A33E
	bne.s	loc_02A346	; $02A342
	subq.w	#1,d0	; $02A344
loc_02A346:
	asr.w	#6,d0	; $02A346
	move.w	$46(a0),d2	; $02A348
	sub.w	d0,d2	; $02A34C
	move.w	d2,$14(a0)	; $02A34E
	moveq	#$0,d1	; $02A352
	move.b	$7(a0),d1	; $02A354
	addi.w	#$B,d1	; $02A358
	move.w	#$8,d2	; $02A35C
	move.w	#$20,d3	; $02A360
	move.w	$10(a0),d4	; $02A364
	jsr	(SolidObjectFull_Offset).l	; $02A368
	move.b	$2A(a0),d0	; $02A36E
	andi.b	#$18,d0	; $02A372
	bne.s	locret_02A380	; $02A376
	addq.b	#2,(a4)	; $02A378
	move.b	#$0,$24(a0)	; $02A37A
locret_02A380:
	rts	; $02A380
LBZTubeElevator_EndSpin:
	subq.b	#1,$24(a0)	; $02A382
	bpl.s	LBZTubeElevator_Closed	; $02A386
	move.b	#$F,$24(a0)	; $02A388
	addq.b	#1,$22(a0)	; $02A38E
	cmpi.b	#$6,$22(a0)	; $02A392
	bcs.s	loc_02A3A2	; $02A398
	move.b	#$0,$22(a0)	; $02A39A
	addq.b	#2,(a4)	; $02A3A0
loc_02A3A2:
	addq.b	#1,$26(a0)	; $02A3A2
	cmpi.b	#$6,$26(a0)	; $02A3A6
	bcs.s	LBZTubeElevator_Closed	; $02A3AC
	move.b	#$0,$26(a0)	; $02A3AE
LBZTubeElevator_Closed:
	addq.b	#2,$1(a4)	; $02A3B4
	move.b	$1(a4),d0	; $02A3B8
	cmpi.b	#$B0,d0	; $02A3BC
	bcs.s	loc_02A3CC	; $02A3C0
	cmpi.b	#$D0,d0	; $02A3C2
	bcc.s	loc_02A3CC	; $02A3C6
	addi.b	#$20,d0	; $02A3C8
loc_02A3CC:
	move.b	d0,$1(a4)	; $02A3CC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02A3D0
	cmpi.w	#$100,d0	; $02A3D6
	bne.s	loc_02A3DE	; $02A3DA
	subq.w	#1,d0	; $02A3DC
loc_02A3DE:
	asr.w	#6,d0	; $02A3DE
	move.w	$46(a0),d2	; $02A3E0
	sub.w	d0,d2	; $02A3E4
	move.w	d2,$14(a0)	; $02A3E6
	moveq	#$0,d1	; $02A3EA
	move.b	$7(a0),d1	; $02A3EC
	addi.w	#$B,d1	; $02A3F0
	moveq	#$0,d2	; $02A3F4
	move.b	$6(a0),d2	; $02A3F6
	move.w	d2,d3	; $02A3FA
	addq.w	#1,d3	; $02A3FC
	move.w	$10(a0),d4	; $02A3FE
	jsr	(SolidObjectFull).l	; $02A402
	rts	; $02A408
LBZTubeElevator_CheckPlayer:
	move.b	(a2),d0	; $02A40A
	bne.w	loc_02A4BA	; $02A40C
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $02A410
	bne.w	locret_02A4B8	; $02A414
	cmpa.w	#$B04A,a1	; $02A418
	bne.s	loc_02A42C	; $02A41C
	btst	#$4,$2A(a0)	; $02A41E
	beq.s	loc_02A42C	; $02A424
	tst.b	-$1(a2)	; $02A426
	bne.s	loc_02A468	; $02A42A
loc_02A42C:
	move.w	$10(a1),d0	; $02A42C
	sub.w	$10(a0),d0	; $02A430
	addq.w	#3,d0	; $02A434
	btst	#$0,$2A(a0)	; $02A436
	beq.s	loc_02A442	; $02A43C
	addi.w	#$A,d0	; $02A43E
loc_02A442:
	cmpi.w	#$10,d0	; $02A442
	bcc.s	locret_02A4B8	; $02A446
	move.w	$14(a1),d1	; $02A448
	sub.w	$14(a0),d1	; $02A44C
	addi.w	#$20,d1	; $02A450
	cmpi.w	#$40,d1	; $02A454
	bcc.s	locret_02A4B8	; $02A458
	tst.b	$2E(a1)	; $02A45A
	bne.s	locret_02A4B8	; $02A45E
	btst	#$1,$2A(a1)	; $02A460
	bne.s	locret_02A4B8	; $02A466
loc_02A468:
	addq.b	#2,(a2)	; $02A468
	move.b	#$83,$2E(a1)	; $02A46A
	move.b	#$0,$20(a1)	; $02A470
	clr.b	$40(a1)	; $02A476
	move.w	#$0,$1C(a1)	; $02A47A
	move.w	#$0,$18(a1)	; $02A480
	move.w	#$0,$1A(a1)	; $02A486
	bclr	#$5,$2A(a0)	; $02A48C
	bclr	#$5,$2A(a1)	; $02A492
	bclr	#$1,$2A(a1)	; $02A498
	move.w	$10(a0),$10(a1)	; $02A49E
	move.w	$14(a0),d0	; $02A4A4
	addi.w	#$18,d0	; $02A4A8
	moveq	#$0,d1	; $02A4AC
	move.b	$1E(a1),d1	; $02A4AE
	sub.w	d1,d0	; $02A4B2
	move.w	d0,$14(a1)	; $02A4B4
locret_02A4B8:
	rts	; $02A4B8
loc_02A4BA:
	subq.b	#2,d0	; $02A4BA
	bne.w	locret_02A534	; $02A4BC
	move.w	$10(a0),$10(a1)	; $02A4C0
	move.w	$14(a0),d0	; $02A4C6
	addi.w	#$18,d0	; $02A4CA
	moveq	#$0,d1	; $02A4CE
	move.b	$1E(a1),d1	; $02A4D0
	sub.w	d1,d0	; $02A4D4
	move.w	d0,$14(a1)	; $02A4D6
	cmpi.b	#$8,$2E(a0)	; $02A4DA
	bne.s	loc_02A4F0	; $02A4E0
	bset	#$0,$2A(a1)	; $02A4E2
	move.b	#$0,$2E(a1)	; $02A4E8
	addq.b	#2,(a2)	; $02A4EE
loc_02A4F0:
	moveq	#$0,d0	; $02A4F0
	move.b	$26(a0),d0	; $02A4F2
	move.b	LBZTubeElevator_PlayerFrame(pc,d0.w),$22(a1)	; $02A4F6
	andi.b	#$FC,$4(a1)	; $02A4FC
	move.b	LBZTubeElevator_PlayerFlip(pc,d0.w),d0	; $02A502
	or.b	d0,$4(a1)	; $02A506
	moveq	#$0,d0	; $02A50A
	move.b	$22(a1),d0	; $02A50C
	move.l	a2,-(a7)	; $02A510
	jsr	(loc_0137B2).l	; $02A512
	movea.l	(a7)+,a2	; $02A518
	rts	; $02A51A
LBZTubeElevator_PlayerFrame:
	dc.b $55,$59,$5A,$5B,$5A,$59,$55,$56,$57,$58,$57,$56	; $02A51C data
LBZTubeElevator_PlayerFlip:
	dc.b $00,$01,$01,$00,$00,$00,$01,$01,$01,$00,$00,$00	; $02A528 data
locret_02A534:
	rts	; $02A534
Map_LBZTubeElevator:
	dc.b $00,$0E,$00,$4C,$00,$8A,$00,$B6,$00,$F4,$01,$20,$01,$5E	; $02A536 data
Frame_2291B2:
	dc.b $00,$0A,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$09	; $02A544 data
	dc.b $00,$09,$FF,$E8,$E8,$09,$08,$09,$00,$00,$F8,$09,$00,$0F,$FF,$E8	; $02A554 data
	dc.b $F8,$09,$08,$0F,$00,$00,$08,$09,$10,$09,$FF,$E8,$08,$09,$18,$09	; $02A564 data
	dc.b $00,$00,$18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A574 data
Frame_2291F0:
	dc.b $00,$0A,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$01	; $02A582 data
	dc.b $00,$15,$FF,$F8,$E8,$09,$08,$09,$00,$00,$F8,$01,$00,$17,$FF,$F8	; $02A592 data
	dc.b $F8,$09,$00,$19,$00,$00,$08,$01,$10,$15,$FF,$F8,$08,$09,$18,$09	; $02A5A2 data
	dc.b $00,$00,$18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A5B2 data
Frame_22922E:
	dc.b $00,$07,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$05	; $02A5C0 data
	dc.b $00,$1F,$00,$08,$F8,$05,$00,$23,$00,$08,$08,$05,$00,$27,$00,$08	; $02A5D0 data
	dc.b $18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A5E0 data
Frame_22925A:
	dc.b $00,$0A,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$01	; $02A5EC data
	dc.b $00,$2B,$FF,$E8,$E8,$01,$08,$2B,$00,$10,$F8,$01,$00,$2D,$FF,$E8	; $02A5FC data
	dc.b $F8,$01,$08,$2C,$00,$10,$08,$01,$00,$2C,$FF,$E8,$08,$01,$08,$2C	; $02A60C data
	dc.b $00,$10,$18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A61C data
Frame_229298:
	dc.b $00,$07,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$05	; $02A62A data
	dc.b $08,$1F,$FF,$E8,$F8,$05,$08,$23,$FF,$E8,$08,$05,$08,$27,$FF,$E8	; $02A63A data
	dc.b $18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A64A data
Frame_2292C4:
	dc.b $00,$0A,$D0,$0A,$00,$00,$FF,$E8,$D0,$0A,$08,$00,$00,$00,$E8,$09	; $02A656 data
	dc.b $00,$09,$FF,$E8,$E8,$01,$08,$15,$00,$00,$F8,$09,$08,$19,$FF,$E8	; $02A666 data
	dc.b $F8,$01,$08,$17,$00,$00,$08,$09,$10,$09,$FF,$E8,$08,$01,$18,$15	; $02A676 data
	dc.b $00,$00,$18,$0A,$10,$00,$FF,$E8,$18,$0A,$18,$00,$00,$00	; $02A686 data
Frame_229302:
	dc.b $00,$03,$E8,$0D,$00,$37,$FF,$F0,$F8,$0D,$00,$37,$FF,$F0,$08,$0D	; $02A694 data
	dc.b $00,$37,$FF,$F0	; $02A6A4 data
word_02A6A8:
	dc.b $00,$01,$00,$03,$00,$07,$00,$0F,$00,$1F,$00,$3F,$00,$7F,$00,$FF	; $02A6A8 data
	dc.b $01,$FF,$03,$FF,$07,$FF,$0F,$FF,$1F,$FF,$3F,$FF,$7F,$FF,$FF,$FF	; $02A6B8 data
Obj_AIZDisappearingFloor:
	move.b	$2C(a0),d0	; $02A6C8
	move.b	d0,d1	; $02A6CC
	andi.w	#$F,d0	; $02A6CE
	move.w	d0,d2	; $02A6D2
	add.w	d0,d0	; $02A6D4
	move.w	word_02A6A8(pc,d0.w),$32(a0)	; $02A6D6
	subq.w	#3,d2	; $02A6DC
	bcc.s	loc_02A6E2	; $02A6DE
	moveq	#$0,d2	; $02A6E0
loc_02A6E2:
	lsr.w	#4,d1	; $02A6E2
	andi.w	#$F,d1	; $02A6E4
	lsl.w	d2,d1	; $02A6E8
	move.w	d1,$34(a0)	; $02A6EA
	move.l	#$2A846,$C(a0)	; $02A6EE
	move.w	#$42E9,$A(a0)	; $02A6F6
	move.w	#$4001,$A(a0)	; $02A6FC
	move.b	#$20,$7(a0)	; $02A702
	move.b	#$18,$6(a0)	; $02A708
	move.b	#$4,$4(a0)	; $02A70E
	move.w	#$280,$8(a0)	; $02A714
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02A71A
	add.w	$34(a0),d0	; $02A71E
	and.w	$32(a0),d0	; $02A722
	beq.s	loc_02A746	; $02A726
	subi.w	#$C8,d0	; $02A728
	bcc.s	loc_02A746	; $02A72C
	neg.w	d0	; $02A72E
	move.b	d0,$24(a0)	; $02A730
	move.b	#$0,$23(a0)	; $02A734
	move.w	#$202,$20(a0)	; $02A73A
	move.b	#$5,$22(a0)	; $02A740
loc_02A746:
	move.l	#loc_02A74C,(a0)	; $02A746
loc_02A74C:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02A74C
	add.w	$34(a0),d0	; $02A750
	and.w	$32(a0),d0	; $02A754
	bne.w	loc_02A776	; $02A758
	move.w	#$100,$20(a0)	; $02A75C
	move.b	#$0,$36(a0)	; $02A762
	tst.b	$4(a0)	; $02A768
	bpl.s	loc_02A776	; $02A76C
	moveq	#$4B,d0	; $02A76E
	jsr	(loc_00160A).l	; $02A770
loc_02A776:
	lea	(Ani_AIZDisappearingFloor).l,a1	; $02A776
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $02A77C
	cmpi.b	#$5,$22(a0)	; $02A782
	bne.s	loc_02A7DC	; $02A788
	tst.b	$36(a0)	; $02A78A
	bne.s	loc_02A7DC	; $02A78E
	move.b	#$1,$36(a0)	; $02A790
	jsr	(Create_New_Sprite3_01B458).l	; $02A796
	bne.w	loc_02A7DC	; $02A79C
	move.l	#loc_02A7E2,(a1)	; $02A7A0
	move.w	$10(a0),$10(a1)	; $02A7A6
	move.w	$14(a0),$14(a1)	; $02A7AC
	move.l	#$2A852,$C(a1)	; $02A7B2
	move.w	#$62E9,$A(a1)	; $02A7BA
	move.b	#$28,$7(a1)	; $02A7C0
	move.b	#$20,$6(a1)	; $02A7C6
	move.b	#$4,$4(a1)	; $02A7CC
	move.w	#$200,$8(a1)	; $02A7D2
	move.w	a0,$3C(a1)	; $02A7D8
loc_02A7DC:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02A7DC
loc_02A7E2:
	movea.w	$3C(a0),a1	; $02A7E2
	cmpi.b	#$3,$22(a1)	; $02A7E6
	bne.s	loc_02A7F4	; $02A7EC
	move.w	#$7FF0,$10(a0)	; $02A7EE
loc_02A7F4:
	subq.b	#1,$24(a0)	; $02A7F4
	bpl.s	loc_02A80A	; $02A7F8
	move.b	#$3,$24(a0)	; $02A7FA
	addq.b	#1,$22(a0)	; $02A800
	andi.b	#$3,$22(a0)	; $02A804
loc_02A80A:
	move.w	#$2B,d1	; $02A80A
	move.w	#$18,d2	; $02A80E
	move.w	#$19,d3	; $02A812
	move.w	$10(a0),d4	; $02A816
	jsr	(SolidObjectFull).l	; $02A81A
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02A820
Ani_AIZDisappearingFloor:
	dc.b $00,$06,$00,$09,$00,$15	; $02A826 data
byte_02A82C:
	dc.b $00,$1F,$FF	; $02A82C data
byte_02A82F:
	dc.b $01,$01,$02,$01,$03,$01,$04,$01,$05,$7F,$05,$3F	; $02A82F data
byte_02A83B:
	dc.b $04,$03,$03,$02,$02,$01,$01,$01,$FD,$00,$00	; $02A83B data
Map_AIZDisappearingFloor:
	dc.b $00,$14,$00,$18,$00,$26,$00,$46,$00,$60,$00,$8C	; $02A846 data
Map_AIZDisappearingFloor2:
	dc.b $00,$A6,$00,$E4,$01,$16,$01,$48	; $02A852 data
Frame_2294C8:
	dc.b $00,$00,$00,$00	; $02A85A data
Frame_2294CC:
	dc.b $00,$02,$E8,$05,$03,$1D,$FF,$F0,$E8,$05,$0B,$1D,$00,$00	; $02A85E data
Frame_2294DA:
	dc.b $00,$05,$E8,$05,$0B,$1D,$FF,$E8,$E8,$05,$03,$1D,$FF,$F8,$E8,$05	; $02A86C data
	dc.b $03,$1D,$00,$08,$F8,$05,$13,$1D,$FF,$F0,$F8,$05,$13,$1D,$00,$00	; $02A87C data
Frame_2294FA:
	dc.b $00,$04,$E8,$07,$03,$21,$FF,$E0,$E8,$07,$0B,$21,$FF,$F0,$E8,$07	; $02A88C data
	dc.b $03,$21,$00,$00,$E8,$07,$0B,$21,$00,$10	; $02A89C data
Frame_229514:
	dc.b $00,$07,$E8,$0D,$00,$2A,$FF,$E0,$E8,$0D,$00,$2A,$00,$00,$F8,$0D	; $02A8A6 data
	dc.b $03,$29,$FF,$E0,$F8,$0D,$0B,$29,$00,$00,$08,$05,$1B,$1D,$FF,$E8	; $02A8B6 data
	dc.b $08,$05,$0B,$1D,$FF,$F8,$08,$05,$13,$1D,$00,$08	; $02A8C6 data
Frame_229540:
	dc.b $00,$06,$E8,$0D,$00,$2A,$FF,$E0,$F8,$0D,$10,$16,$FF,$E0,$08,$0D	; $02A8D2 data
	dc.b $00,$32,$FF,$E0,$E8,$0D,$00,$2A,$00,$00,$F8,$0D,$10,$16,$00,$00	; $02A8E2 data
	dc.b $08,$0D,$08,$32,$00,$00	; $02A8F2 data
Frame_229566:
	dc.b $00,$0A,$D8,$0A,$00,$49,$FF,$D0,$E0,$09,$00,$52,$FF,$E8,$E0,$09	; $02A8F8 data
	dc.b $08,$52,$00,$00,$D8,$0A,$08,$49,$00,$18,$F0,$05,$00,$58,$FF,$D0	; $02A908 data
	dc.b $F0,$05,$08,$58,$00,$20,$00,$07,$00,$5C,$FF,$D8,$00,$07,$08,$5C	; $02A918 data
	dc.b $00,$18,$10,$09,$00,$64,$FF,$E8,$10,$09,$08,$64,$00,$00	; $02A928 data
Frame_2295A4:
	dc.b $00,$08,$E0,$07,$10,$5C,$FF,$D8,$E0,$09,$08,$64,$FF,$E8,$E0,$09	; $02A936 data
	dc.b $00,$64,$00,$00,$E0,$07,$18,$5C,$00,$18,$00,$07,$00,$6A,$FF,$D8	; $02A946 data
	dc.b $00,$07,$08,$6A,$00,$18	; $02A956 data
Frame_2295CA:
	dc.b $10,$09,$10,$64,$FF,$E8,$10,$09,$18,$64,$00,$00	; $02A95C data
Frame_2295D6:
	dc.b $00,$08,$E0,$07,$10,$6A,$FF,$D8,$E0,$09,$00,$64,$FF,$E8,$E0,$09	; $02A968 data
	dc.b $08,$64,$00,$00,$E0,$07,$18,$6A,$00,$18,$00,$07,$00,$5C,$FF,$D8	; $02A978 data
	dc.b $00,$07,$08,$5C,$00,$18,$10,$09,$00,$52,$FF,$E8,$10,$09,$08,$52	; $02A988 data
	dc.b $00,$00	; $02A998 data
Frame_229608:
	dc.b $00,$08,$E0,$07,$10,$5C,$FF,$D8,$E0,$09,$18,$52,$FF,$E8,$E0,$09	; $02A99A data
	dc.b $10,$52,$00,$00,$E0,$07,$18,$5C,$00,$18,$00,$07,$00,$6A,$FF,$D8	; $02A9AA data
	dc.b $00,$07,$08,$6A,$00,$18,$10,$09,$08,$52,$FF,$E8,$10,$09,$00,$52	; $02A9BA data
	dc.b $00,$00	; $02A9CA data
Obj_CorkFloor:
	move.b	#$4,$4(a0)	; $02A9CC
	move.w	#$280,$8(a0)	; $02A9D2
	move.l	#$2AEF2,$C(a0)	; $02A9D8
	move.w	#$4001,$A(a0)	; $02A9E0
	move.b	#$10,$7(a0)	; $02A9E6
	move.b	#$28,$6(a0)	; $02A9EC
	move.l	#$2AE82,$3C(a0)	; $02A9F2
	cmpi.w	#$1,(CURRENT_ZONE).w	; $02A9FA
	bne.s	loc_02AA16	; $02AA00
	move.l	#$2AF66,$C(a0)	; $02AA02
	move.w	#$4001,$A(a0)	; $02AA0A
	move.b	#$2C,$6(a0)	; $02AA10
loc_02AA16:
	cmpi.b	#$3,(CURRENT_ZONE).w	; $02AA16
	bne.s	loc_02AA40	; $02AA1C
	move.l	#$2AFDA,$C(a0)	; $02AA1E
	move.w	#$4430,$A(a0)	; $02AA26
	move.b	#$20,$7(a0)	; $02AA2C
	move.b	#$20,$6(a0)	; $02AA32
	move.l	#$2AEB2,$3C(a0)	; $02AA38
loc_02AA40:
	cmpi.b	#$5,(CURRENT_ZONE).w	; $02AA40
	bne.s	loc_02AA94	; $02AA46
	move.l	#$2B072,$C(a0)	; $02AA48
	move.w	#$4001,$A(a0)	; $02AA50
	move.b	#$10,$7(a0)	; $02AA56
	move.b	#$24,$6(a0)	; $02AA5C
	move.b	$2C(a0),d0	; $02AA62
	move.b	d0,d1	; $02AA66
	andi.b	#$F,d0	; $02AA68
	move.b	d0,$22(a0)	; $02AA6C
	andi.b	#$10,d1	; $02AA70
	bne.s	loc_02AA80	; $02AA74
	move.l	#loc_02ACA6,(a0)	; $02AA76
	bra.w	loc_02ACA6	; $02AA7C
loc_02AA80:
	move.l	#$2AE56,$3C(a0)	; $02AA80
	move.w	#$43B6,$A(a0)	; $02AA88
	move.b	#$10,$6(a0)	; $02AA8E
loc_02AA94:
	cmpi.b	#$6,(CURRENT_ZONE).w	; $02AA94
	bne.s	loc_02AABE	; $02AA9A
	move.l	#$2B27A,$C(a0)	; $02AA9C
	move.w	#$4001,$A(a0)	; $02AAA4
	move.b	#$20,$7(a0)	; $02AAAA
	move.b	#$20,$6(a0)	; $02AAB0
	move.l	#$2AEB2,$3C(a0)	; $02AAB6
loc_02AABE:
	tst.b	$2C(a0)	; $02AABE
	bne.s	loc_02AACE	; $02AAC2
	move.l	#loc_02ABEA,(a0)	; $02AAC4
	bra.w	loc_02ABEA	; $02AACA
loc_02AACE:
	move.l	#loc_02AAD4,(a0)	; $02AACE
loc_02AAD4:
	move.w	(CHAIN_BONUS_COUNTER).w,$38(a0)	; $02AAD4
	move.b	($FFFFB020).w,$34(a0)	; $02AADA
	move.b	($FFFFB06A).w,$36(a0)	; $02AAE0
	moveq	#$0,d1	; $02AAE6
	move.b	$7(a0),d1	; $02AAE8
	addi.w	#$B,d1	; $02AAEC
	moveq	#$0,d2	; $02AAF0
	move.b	$6(a0),d2	; $02AAF2
	move.w	d2,d3	; $02AAF6
	addq.w	#1,d3	; $02AAF8
	move.w	$10(a0),d4	; $02AAFA
	jsr	(SolidObjectFull).l	; $02AAFE
	move.b	$2A(a0),d0	; $02AB04
	andi.w	#$18,d0	; $02AB08
	bne.s	loc_02AB14	; $02AB0C
loc_02AB0E:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02AB0E
loc_02AB14:
	cmpi.b	#$18,d0	; $02AB14
	bne.s	loc_02AB42	; $02AB18
	cmpi.b	#$2,$34(a0)	; $02AB1A
	beq.s	loc_02AB2A	; $02AB20
	cmpi.b	#$2,$36(a0)	; $02AB22
	bne.s	loc_02AB0E	; $02AB28
loc_02AB2A:
	lea	(PLAYER_1).w,a1	; $02AB2A
	move.b	$34(a0),d0	; $02AB2E
	bsr.s	sub_02AB5A	; $02AB32
	lea	(PLAYER_2).w,a1	; $02AB34
	move.b	$36(a0),d0	; $02AB38
	bsr.s	sub_02AB5A	; $02AB3C
	bra.w	loc_02ABAA	; $02AB3E
loc_02AB42:
	move.b	d0,d1	; $02AB42
	andi.b	#$8,d1	; $02AB44
	beq.s	loc_02AB92	; $02AB48
	cmpi.b	#$2,$34(a0)	; $02AB4A
	bne.s	loc_02AB0E	; $02AB50
	lea	(PLAYER_1).w,a1	; $02AB52
	bsr.s	sub_02AB60	; $02AB56
	bra.s	loc_02ABAA	; $02AB58
sub_02AB5A:
	cmpi.b	#$2,d0	; $02AB5A
	bne.s	loc_02AB7E	; $02AB5E
sub_02AB60:
	bset	#$2,$2A(a1)	; $02AB60
	move.b	#$E,$1E(a1)	; $02AB66
	move.b	#$7,$1F(a1)	; $02AB6C
	move.b	#$2,$20(a1)	; $02AB72
	move.w	#$FD00,$1A(a1)	; $02AB78
loc_02AB7E:
	bset	#$1,$2A(a1)	; $02AB7E
	bclr	#$3,$2A(a1)	; $02AB84
	move.b	#$2,$5(a1)	; $02AB8A
	rts	; $02AB90
loc_02AB92:
	andi.b	#$10,d0	; $02AB92
	beq.w	loc_02AB0E	; $02AB96
	cmpi.b	#$2,$36(a0)	; $02AB9A
	bne.w	loc_02AB0E	; $02ABA0
	lea	(PLAYER_2).w,a1	; $02ABA4
	bsr.s	sub_02AB60	; $02ABA8
loc_02ABAA:
	move.w	$38(a0),(CHAIN_BONUS_COUNTER).w	; $02ABAA
	andi.b	#$E7,$2A(a0)	; $02ABB0
	movea.l	$3C(a0),a4	; $02ABB6
	addq.b	#1,$22(a0)	; $02ABBA
	move.l	#loc_02ABCA,(a0)	; $02ABBE
	jsr	(sub_020D1E).l	; $02ABC4
loc_02ABCA:
	jsr	(MoveSprite2_01A5A4).l	; $02ABCA
	addi.w	#$18,$1A(a0)	; $02ABD0
	tst.b	$4(a0)	; $02ABD6
	bpl.w	loc_02ABE4	; $02ABDA
	jmp	(Draw_Sprite_01A5CE).l	; $02ABDE
loc_02ABE4:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02ABE4
loc_02ABEA:
	move.w	($FFFFB01A).w,$30(a0)	; $02ABEA
	move.w	($FFFFB064).w,$32(a0)	; $02ABF0
	moveq	#$0,d1	; $02ABF6
	move.b	$7(a0),d1	; $02ABF8
	addi.w	#$B,d1	; $02ABFC
	moveq	#$0,d2	; $02AC00
	move.b	$6(a0),d2	; $02AC02
	move.w	d2,d3	; $02AC06
	addq.w	#1,d3	; $02AC08
	move.w	$10(a0),d4	; $02AC0A
	jsr	(SolidObjectFull).l	; $02AC0E
	swap	d6	; $02AC14
	andi.w	#$C,d6	; $02AC16
	bne.s	loc_02AC22	; $02AC1A
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02AC1C
loc_02AC22:
	move.b	d6,d0	; $02AC22
	andi.b	#$4,d0	; $02AC24
	beq.s	loc_02AC46	; $02AC28
	lea	(PLAYER_1).w,a1	; $02AC2A
	move.w	$30(a0),$1A(a1)	; $02AC2E
	andi.b	#$8,d6	; $02AC34
	beq.s	loc_02AC5E	; $02AC38
	lea	(PLAYER_2).w,a1	; $02AC3A
	move.w	$32(a0),$1A(a1)	; $02AC3E
	bra.s	loc_02AC5E	; $02AC44
loc_02AC46:
	andi.b	#$8,d6	; $02AC46
	beq.s	loc_02AC58	; $02AC4A
	lea	(PLAYER_2).w,a1	; $02AC4C
	move.w	$32(a0),$1A(a1)	; $02AC50
	bra.s	loc_02AC5E	; $02AC56
loc_02AC58:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02AC58
loc_02AC5E:
	btst	#$3,$2A(a0)	; $02AC5E
	beq.s	loc_02AC76	; $02AC64
	lea	(PLAYER_1).w,a1	; $02AC66
	bset	#$1,$2A(a1)	; $02AC6A
	bclr	#$3,$2A(a1)	; $02AC70
loc_02AC76:
	btst	#$4,$2A(a0)	; $02AC76
	beq.s	loc_02AC8E	; $02AC7C
	lea	(PLAYER_2).w,a1	; $02AC7E
	bset	#$1,$2A(a1)	; $02AC82
	bclr	#$3,$2A(a1)	; $02AC88
loc_02AC8E:
	movea.l	$3C(a0),a4	; $02AC8E
	addq.b	#1,$22(a0)	; $02AC92
	move.l	#loc_02ABCA,(a0)	; $02AC96
	jsr	(sub_020D1E).l	; $02AC9C
	bra.w	loc_02ABCA	; $02ACA2
loc_02ACA6:
	move.w	(CHAIN_BONUS_COUNTER).w,$38(a0)	; $02ACA6
	move.b	($FFFFB020).w,$34(a0)	; $02ACAC
	move.b	($FFFFB06A).w,$36(a0)	; $02ACB2
	lea	(byte_02AE66).l,a2	; $02ACB8
	moveq	#$0,d1	; $02ACBE
	move.b	$7(a0),d1	; $02ACC0
	addi.w	#$B,d1	; $02ACC4
	moveq	#$0,d2	; $02ACC8
	move.b	$6(a0),d2	; $02ACCA
	move.w	$10(a0),d4	; $02ACCE
	jsr	(sub_01CF0E).l	; $02ACD2
	move.b	$2A(a0),d0	; $02ACD8
	andi.b	#$18,d0	; $02ACDC
	bne.s	loc_02ACE8	; $02ACE0
loc_02ACE2:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02ACE2
loc_02ACE8:
	cmpi.b	#$18,d0	; $02ACE8
	bne.s	loc_02AD4C	; $02ACEC
	cmpi.b	#$2,$34(a0)	; $02ACEE
	bne.s	loc_02AD04	; $02ACF4
	tst.b	$2C(a0)	; $02ACF6
	bmi.s	loc_02AD34	; $02ACFA
	cmpi.b	#$E,($FFFFB046).w	; $02ACFC
	beq.s	loc_02AD34	; $02AD02
loc_02AD04:
	move.b	#$C,($FFFFB046).w	; $02AD04
	move.b	#$D,($FFFFB047).w	; $02AD0A
	cmpi.b	#$2,$36(a0)	; $02AD10
	bne.s	loc_02AD26	; $02AD16
	tst.b	$2C(a0)	; $02AD18
	bmi.s	loc_02AD34	; $02AD1C
	cmpi.b	#$E,($FFFFB090).w	; $02AD1E
	beq.s	loc_02AD34	; $02AD24
loc_02AD26:
	move.b	#$C,($FFFFB090).w	; $02AD26
	move.b	#$D,($FFFFB091).w	; $02AD2C
	bra.s	loc_02ACE2	; $02AD32
loc_02AD34:
	lea	(PLAYER_1).w,a1	; $02AD34
	move.b	$34(a0),d0	; $02AD38
	bsr.s	sub_02AD82	; $02AD3C
	lea	(PLAYER_2).w,a1	; $02AD3E
	move.b	$36(a0),d0	; $02AD42
	bsr.s	sub_02AD82	; $02AD46
	bra.w	loc_02ADE8	; $02AD48
loc_02AD4C:
	move.b	d0,d1	; $02AD4C
	andi.b	#$8,d1	; $02AD4E
	beq.s	loc_02ADB4	; $02AD52
	cmpi.b	#$2,$34(a0)	; $02AD54
	bne.s	loc_02AD6A	; $02AD5A
	tst.b	$2C(a0)	; $02AD5C
	bmi.s	loc_02AD7A	; $02AD60
	cmpi.b	#$E,($FFFFB046).w	; $02AD62
	beq.s	loc_02AD7A	; $02AD68
loc_02AD6A:
	move.b	#$C,($FFFFB046).w	; $02AD6A
	move.b	#$D,($FFFFB047).w	; $02AD70
	bra.w	loc_02ACE2	; $02AD76
loc_02AD7A:
	lea	(PLAYER_1).w,a1	; $02AD7A
	bsr.s	sub_02AD88	; $02AD7E
	bra.s	loc_02ADE8	; $02AD80
sub_02AD82:
	cmpi.b	#$2,d0	; $02AD82
	bne.s	loc_02ADA0	; $02AD86
sub_02AD88:
	bset	#$2,$2A(a1)	; $02AD88
	move.b	#$E,$1E(a1)	; $02AD8E
	move.b	#$7,$1F(a1)	; $02AD94
	move.b	#$2,$20(a1)	; $02AD9A
loc_02ADA0:
	bset	#$1,$2A(a1)	; $02ADA0
	bclr	#$3,$2A(a1)	; $02ADA6
	move.b	#$2,$5(a1)	; $02ADAC
	rts	; $02ADB2
loc_02ADB4:
	andi.b	#$10,d0	; $02ADB4
	beq.w	loc_02ACE2	; $02ADB8
	cmpi.b	#$2,$36(a0)	; $02ADBC
	bne.s	loc_02ADD2	; $02ADC2
	tst.b	$2C(a0)	; $02ADC4
	bmi.s	loc_02ADE2	; $02ADC8
	cmpi.b	#$E,($FFFFB090).w	; $02ADCA
	beq.s	loc_02ADE2	; $02ADD0
loc_02ADD2:
	move.b	#$C,($FFFFB090).w	; $02ADD2
	move.b	#$D,($FFFFB091).w	; $02ADD8
	bra.w	loc_02ACE2	; $02ADDE
loc_02ADE2:
	lea	(PLAYER_2).w,a1	; $02ADE2
	bsr.s	sub_02AD88	; $02ADE6
loc_02ADE8:
	move.w	$38(a0),(CHAIN_BONUS_COUNTER).w	; $02ADE8
	andi.b	#$E7,$2A(a0)	; $02ADEE
	lea	(word_02AE1E).l,a4	; $02ADF4
	moveq	#$0,d0	; $02ADFA
	move.b	$22(a0),d0	; $02ADFC
	addq.b	#1,$22(a0)	; $02AE00
	move.l	d0,d1	; $02AE04
	add.w	d0,d0	; $02AE06
	add.w	d0,d0	; $02AE08
	lea	$0(a4,d0.w),a4	; $02AE0A
	move.l	#loc_02ABCA,(a0)	; $02AE0E
	jsr	(sub_020D1E).l	; $02AE14
	bra.w	loc_02ABCA	; $02AE1A
word_02AE1E:
	dc.b $FE,$C0,$F6,$00,$01,$40,$F6,$00,$FE,$E0,$F7,$00,$01,$20,$F7,$00	; $02AE1E data
	dc.b $FF,$00,$F8,$00,$01,$00,$F8,$00,$FF,$20,$F9,$00,$00,$E0,$F9,$00	; $02AE2E data
	dc.b $FF,$40,$FA,$00,$00,$C0,$FA,$00,$FF,$60,$FA,$80,$00,$A0,$FA,$80	; $02AE3E data
	dc.b $FF,$80,$FB,$00,$00,$80,$FB,$00	; $02AE4E data
word_02AE56:
	dc.b $FE,$00,$FE,$00,$02,$00,$FE,$00,$FF,$00,$FF,$00,$01,$00,$FF,$00	; $02AE56 data
byte_02AE66:
	dc.b $23,$23,$22,$22,$21,$21,$20,$1F,$1F,$1E,$1E,$1D,$1D,$1C,$1B,$1B	; $02AE66 data
	dc.b $1A,$1A,$19,$19,$17,$16,$15,$15,$14,$14,$13,$13	; $02AE76 data
word_02AE82:
	dc.b $FF,$00,$FE,$00,$01,$00,$FE,$00,$FF,$20,$FE,$40,$00,$E0,$FE,$40	; $02AE82 data
	dc.b $FF,$40,$FE,$80,$00,$C0,$FE,$80,$FF,$60,$FE,$C0,$00,$A0,$FE,$C0	; $02AE92 data
	dc.b $FF,$80,$FF,$00,$00,$80,$FF,$00,$FF,$A0,$FF,$40,$00,$60,$FF,$40	; $02AEA2 data
word_02AEB2:
	dc.b $FC,$00,$FC,$00,$FE,$00,$FC,$00,$02,$00,$FC,$00,$04,$00,$FC,$00	; $02AEB2 data
	dc.b $FC,$40,$FC,$40,$FE,$40,$FC,$40,$01,$C0,$FC,$40,$03,$C0,$FC,$40	; $02AEC2 data
	dc.b $FC,$80,$FC,$80,$FE,$80,$FC,$80,$01,$80,$FC,$80,$03,$80,$FC,$80	; $02AED2 data
	dc.b $FC,$C0,$FC,$C0,$FE,$C0,$FC,$C0,$01,$40,$FC,$C0,$03,$40,$FC,$C0	; $02AEE2 data
Map_AIZCorkFloor:
	dc.b $00,$04,$00,$2A	; $02AEF2 data
Frame_229B64:
	dc.b $00,$06,$D0,$0C,$00,$34,$FF,$F0,$D8,$0D,$00,$1C,$FF,$F0,$E8,$0D	; $02AEF6 data
	dc.b $08,$24,$FF,$F0,$F8,$0D,$08,$24,$FF,$F0,$08,$0D,$08,$24,$FF,$F0	; $02AF06 data
	dc.b $18,$0D,$00,$2C,$FF,$F0	; $02AF16 data
Frame_229B8A:
	dc.b $00,$0C,$D0,$04,$00,$34,$FF,$F0,$D0,$04,$00,$36,$00,$00,$D8,$05	; $02AF1C data
	dc.b $00,$1C,$FF,$F0,$D8,$05,$00,$20,$00,$00,$E8,$05,$08,$28,$FF,$F0	; $02AF2C data
	dc.b $E8,$05,$08,$24,$00,$00,$F8,$05,$08,$28,$FF,$F0,$F8,$05,$08,$24	; $02AF3C data
	dc.b $00,$00,$08,$05,$08,$28,$FF,$F0,$08,$05,$08,$24,$00,$00,$18,$05	; $02AF4C data
	dc.b $00,$2C,$FF,$F0,$18,$05,$00,$30,$00,$00	; $02AF5C data
Map_AIZCorkFloor2:
	dc.b $00,$04,$00,$2A	; $02AF66 data
Frame_229BD8:
	dc.b $00,$06,$CC,$0D,$08,$00,$FF,$F0,$DC,$0D,$00,$0E,$FF,$F0,$EC,$0D	; $02AF6A data
	dc.b $00,$16,$FF,$F0,$FC,$0D,$08,$16,$FF,$F0,$0C,$0D,$00,$16,$FF,$F0	; $02AF7A data
	dc.b $1C,$0D,$08,$16,$FF,$F0	; $02AF8A data
Frame_229BFE:
	dc.b $00,$0C,$CC,$05,$08,$04,$FF,$F0,$CC,$05,$08,$00,$00,$00,$DC,$05	; $02AF90 data
	dc.b $00,$0E,$FF,$F0,$DC,$05,$00,$12,$00,$00,$EC,$05,$00,$16,$FF,$F0	; $02AFA0 data
	dc.b $EC,$05,$00,$1A,$00,$00,$FC,$05,$08,$1A,$FF,$F0,$FC,$05,$08,$16	; $02AFB0 data
	dc.b $00,$00,$0C,$05,$00,$16,$FF,$F0,$0C,$05,$00,$1A,$00,$00,$1C,$05	; $02AFC0 data
	dc.b $08,$1A,$FF,$F0,$1C,$05,$08,$16,$00,$00	; $02AFD0 data
Map_CNZCorkFloor:
	dc.b $00,$04,$00,$36	; $02AFDA data
Frame_229C4C:
	dc.b $00,$08,$E0,$0D,$00,$00,$FF,$E0,$E0,$0D,$08,$00,$00,$00,$F0,$0D	; $02AFDE data
	dc.b $00,$08,$FF,$E0,$F0,$0D,$08,$08,$00,$00,$00,$0D,$00,$08,$FF,$E0	; $02AFEE data
	dc.b $00,$0D,$08,$08,$00,$00,$10,$0D,$00,$10,$FF,$E0,$10,$0D,$08,$10	; $02AFFE data
	dc.b $00,$00	; $02B00E data
Frame_229C7E:
	dc.b $00,$10,$E0,$05,$00,$00,$FF,$E0,$E0,$05,$00,$04,$FF,$F0,$E0,$05	; $02B010 data
	dc.b $08,$04,$00,$00,$E0,$05,$08,$00,$00,$10,$F0,$05,$00,$08,$FF,$E0	; $02B020 data
	dc.b $F0,$05,$00,$0C,$FF,$F0,$F0,$05,$08,$0C,$00,$00,$F0,$05,$08,$08	; $02B030 data
	dc.b $00,$10,$00,$05,$00,$08,$FF,$E0,$00,$05,$00,$0C,$FF,$F0,$00,$05	; $02B040 data
	dc.b $08,$0C,$00,$00,$00,$05,$08,$08,$00,$10,$10,$05,$00,$10,$FF,$E0	; $02B050 data
	dc.b $10,$05,$00,$14,$FF,$F0,$10,$05,$08,$14,$00,$00,$10,$05,$08,$10	; $02B060 data
	dc.b $00,$10	; $02B070 data
Map_ICZCorkFloor:
	dc.b $00,$18,$00,$44,$00,$9A,$00,$C0,$01,$0A,$01,$2A,$01,$68,$01,$82	; $02B072 data
	dc.b $01,$B4,$01,$C8,$01,$EE,$01,$EE	; $02B082 data
Frame_229CF8:
	dc.b $00,$07,$D8,$0D,$00,$AC,$FF,$F0,$E8,$0D,$00,$18,$FF,$F0,$F8,$0D	; $02B08A data
	dc.b $00,$28,$FF,$F0,$08,$0D,$00,$28,$FF,$F0,$18,$0D,$00,$28,$FF,$F0	; $02B09A data
	dc.b $28,$0D,$00,$38,$FF,$F0,$38,$0C,$00,$48,$FF,$F0	; $02B0AA data
Frame_229D24:
	dc.b $00,$0E,$D8,$05,$00,$AC,$FF,$F0,$D8,$05,$00,$B0,$00,$00,$E8,$05	; $02B0B6 data
	dc.b $00,$18,$FF,$F0,$E8,$05,$00,$1C,$00,$00,$F8,$05,$00,$28,$FF,$F0	; $02B0C6 data
	dc.b $F8,$05,$00,$2C,$00,$00,$08,$05,$00,$28,$FF,$F0,$08,$05,$00,$2C	; $02B0D6 data
	dc.b $00,$00,$18,$05,$00,$28,$FF,$F0,$18,$05,$00,$2C,$00,$00,$28,$05	; $02B0E6 data
	dc.b $00,$38,$FF,$F0,$28,$05,$00,$3C,$00,$00,$38,$04,$00,$48,$FF,$F0	; $02B0F6 data
	dc.b $38,$04,$00,$4A,$00,$00	; $02B106 data
Frame_229D7A:
	dc.b $00,$06,$E0,$0D,$00,$18,$FF,$F0,$F0,$0D,$00,$28,$FF,$F0,$00,$0D	; $02B10C data
	dc.b $00,$28,$FF,$F0,$10,$0D,$00,$28,$FF,$F0,$20,$0D,$00,$38,$FF,$F0	; $02B11C data
	dc.b $30,$0C,$00,$48,$FF,$F0	; $02B12C data
Frame_229DA0:
	dc.b $00,$0C,$E0,$05,$00,$18,$FF,$F0,$E0,$05,$00,$1C,$00,$00,$F0,$05	; $02B132 data
	dc.b $00,$28,$FF,$F0,$F0,$05,$00,$2C,$00,$00,$00,$05,$00,$28,$FF,$F0	; $02B142 data
	dc.b $00,$05,$00,$2C,$00,$00,$10,$05,$00,$28,$FF,$F0,$10,$05,$00,$2C	; $02B152 data
	dc.b $00,$00,$20,$05,$00,$38,$FF,$F0,$20,$05,$00,$3C,$00,$00,$30,$04	; $02B162 data
	dc.b $00,$48,$FF,$F0,$30,$04,$00,$4A,$00,$00	; $02B172 data
Frame_229DEA:
	dc.b $00,$05,$E8,$0D,$00,$28,$FF,$F0,$F8,$0D,$00,$28,$FF,$F0,$08,$0D	; $02B17C data
	dc.b $00,$28,$FF,$F0,$18,$0D,$00,$38,$FF,$F0,$28,$0C,$00,$48,$FF,$F0	; $02B18C data
Frame_229E0A:
	dc.b $00,$0A,$E8,$05,$00,$28,$FF,$F0,$E8,$05,$00,$2C,$00,$00,$F8,$05	; $02B19C data
	dc.b $00,$28,$FF,$F0,$F8,$05,$00,$2C,$00,$00,$08,$05,$00,$28,$FF,$F0	; $02B1AC data
	dc.b $08,$05,$00,$2C,$00,$00,$18,$05,$00,$38,$FF,$F0,$18,$05,$00,$3C	; $02B1BC data
	dc.b $00,$00,$28,$04,$00,$48,$FF,$F0,$28,$04,$00,$4A,$00,$00	; $02B1CC data
Frame_229E48:
	dc.b $00,$04,$F0,$0D,$00,$28,$FF,$F0,$00,$0D,$00,$28,$FF,$F0,$10,$0D	; $02B1DA data
	dc.b $00,$38,$FF,$F0,$20,$0C,$00,$48,$FF,$F0	; $02B1EA data
Frame_229E62:
	dc.b $00,$08,$F0,$05,$00,$28,$FF,$F0,$F0,$05,$00,$2C,$00,$00,$00,$05	; $02B1F4 data
	dc.b $00,$28,$FF,$F0,$00,$05,$00,$2C,$00,$00,$10,$05,$00,$38,$FF,$F0	; $02B204 data
	dc.b $10,$05,$00,$3C,$00,$00,$20,$04,$00,$48,$FF,$F0,$20,$04,$00,$4A	; $02B214 data
	dc.b $00,$00	; $02B224 data
Frame_229E94:
	dc.b $00,$03,$F8,$0D,$00,$28,$FF,$F0,$08,$0D,$00,$38,$FF,$F0,$18,$0C	; $02B226 data
	dc.b $00,$48,$FF,$F0	; $02B236 data
Frame_229EA8:
	dc.b $00,$06,$F8,$05,$00,$28,$FF,$F0,$F8,$05,$00,$2C,$00,$00,$08,$05	; $02B23A data
	dc.b $00,$38,$FF,$F0,$08,$05,$00,$3C,$00,$00,$18,$04,$00,$48,$FF,$F0	; $02B24A data
	dc.b $18,$04,$00,$4A,$00,$00	; $02B25A data
Frame_229ECE:
	dc.b $00,$04,$F0,$05,$00,$13,$FF,$F0,$F0,$05,$00,$13,$00,$00,$00,$05	; $02B260 data
	dc.b $00,$13,$FF,$F0,$00,$05,$00,$13,$00,$00	; $02B270 data
Map_LBZCorkFloor:
	dc.b $00,$04,$00,$36	; $02B27A data
Frame_229EEC:
	dc.b $00,$08,$E0,$0D,$00,$00,$FF,$E0,$E0,$0D,$00,$00,$00,$00,$F0,$0D	; $02B27E data
	dc.b $00,$18,$FF,$E0,$F0,$0D,$00,$20,$00,$00,$00,$0D,$00,$38,$FF,$E0	; $02B28E data
	dc.b $00,$0D,$00,$40,$00,$00,$10,$0D,$00,$40,$FF,$E0,$10,$0D,$00,$38	; $02B29E data
	dc.b $00,$00	; $02B2AE data
Frame_229F1E:
	dc.b $00,$10,$E0,$05,$00,$00,$FF,$E0,$E0,$05,$00,$04,$FF,$F0,$E0,$05	; $02B2B0 data
	dc.b $00,$00,$00,$00,$E0,$05,$00,$04,$00,$10,$F0,$05,$00,$18,$FF,$E0	; $02B2C0 data
	dc.b $F0,$05,$00,$1C,$FF,$F0,$F0,$05,$00,$20,$00,$00,$F0,$05,$00,$24	; $02B2D0 data
	dc.b $00,$10,$00,$05,$00,$38,$FF,$E0,$00,$05,$00,$3C,$FF,$F0,$00,$05	; $02B2E0 data
	dc.b $00,$40,$00,$00,$00,$05,$00,$44,$00,$10,$10,$05,$00,$40,$FF,$E0	; $02B2F0 data
	dc.b $10,$05,$00,$44,$FF,$F0,$10,$05,$00,$38,$00,$00,$10,$05,$00,$3C	; $02B300 data
	dc.b $00,$10	; $02B310 data
Obj_AIZFlippingBridge:
	move.l	#$2B6A2,$C(a0)	; $02B312
	move.w	#$42E9,$A(a0)	; $02B31A
	move.b	#$80,$7(a0)	; $02B320
	move.b	#$4,$6(a0)	; $02B326
	move.b	#$4,$4(a0)	; $02B32C
	move.w	#$200,$8(a0)	; $02B332
	move.w	$14(a0),$30(a0)	; $02B338
	move.l	#$2B4B8,$32(a0)	; $02B33E
	move.b	$2C(a0),d0	; $02B346
	bpl.s	loc_02B354	; $02B34A
	move.l	#$2B538,$32(a0)	; $02B34C
loc_02B354:
	move.b	d0,d1	; $02B354
	andi.w	#$F,d0	; $02B356
	addi.w	#$10,d0	; $02B35A
	move.b	d0,$37(a0)	; $02B35E
	lsr.b	#4,d1	; $02B362
	andi.w	#$7,d1	; $02B364
	move.b	d1,$25(a0)	; $02B368
	moveq	#$1,d1	; $02B36C
	btst	#$0,$2A(a0)	; $02B36E
	beq.s	loc_02B37C	; $02B374
	moveq	#-$1,d1	; $02B376
	subq.b	#1,$37(a0)	; $02B378
loc_02B37C:
	move.b	d1,$36(a0)	; $02B37C
	jsr	(Create_New_Sprite3_01B458).l	; $02B380
	bne.w	loc_02B416	; $02B386
	move.l	#loc_02B43E,(a1)	; $02B38A
	move.l	#$2B6A2,$C(a1)	; $02B390
	move.w	#$42E9,$A(a1)	; $02B398
	move.b	#$4,$4(a1)	; $02B39E
	move.b	#$80,$7(a1)	; $02B3A4
	move.b	#$40,$6(a1)	; $02B3AA
	move.w	#$200,$8(a1)	; $02B3B0
	move.w	$10(a0),$10(a1)	; $02B3B6
	move.w	$14(a0),$14(a1)	; $02B3BC
	bset	#$6,$4(a1)	; $02B3C2
	move.w	#$8,$16(a1)	; $02B3C8
	move.w	$14(a0),d2	; $02B3CE
	move.w	$10(a0),d3	; $02B3D2
	subi.w	#$70,d3	; $02B3D6
	addi.w	#$20,d2	; $02B3DA
	move.w	#$8,d4	; $02B3DE
	tst.b	$2C(a0)	; $02B3E2
	bpl.s	loc_02B3F0	; $02B3E6
	subi.w	#$10,d2	; $02B3E8
	move.w	#$4,d4	; $02B3EC
loc_02B3F0:
	moveq	#$0,d1	; $02B3F0
	lea	$18(a1),a2	; $02B3F2
	move.w	$16(a1),d6	; $02B3F6
	subq.w	#1,d6	; $02B3FA
loc_02B3FC:
	move.w	d3,(a2)+	; $02B3FC
	move.w	d2,(a2)+	; $02B3FE
	move.w	d1,(a2)+	; $02B400
	addq.w	#2,d1	; $02B402
	andi.w	#$F,d1	; $02B404
	addi.w	#$20,d3	; $02B408
	sub.w	d4,d2	; $02B40C
	dbf	d6,loc_02B3FC	; $02B40E
	move.w	a1,$3C(a0)	; $02B412
loc_02B416:
	move.l	#loc_02B41C,(a0)	; $02B416
loc_02B41C:
	movea.w	$3C(a0),a3	; $02B41C
	bsr.w	sub_02B444	; $02B420
	moveq	#$0,d1	; $02B424
	move.b	$7(a0),d1	; $02B426
	movea.l	$32(a0),a2	; $02B42A
	move.w	$10(a0),d4	; $02B42E
	jsr	(sub_02B5B8).l	; $02B432
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02B438
loc_02B43E:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02B43E
sub_02B444:
	subq.b	#1,$24(a0)	; $02B444
	bpl.s	locret_02B48E	; $02B448
	move.b	$25(a0),$24(a0)	; $02B44A
	lea	$1D(a3),a2	; $02B450
	move.w	$16(a3),d6	; $02B454
	subq.w	#1,d6	; $02B458
	move.b	$37(a0),d2	; $02B45A
	move.b	$36(a0),d1	; $02B45E
	bmi.s	loc_02B490	; $02B462
loc_02B464:
	add.b	d1,(a2)	; $02B464
	cmp.b	(a2),d2	; $02B466
	bhi.s	loc_02B46E	; $02B468
	move.b	#$0,(a2)	; $02B46A
loc_02B46E:
	addq.w	#6,a2	; $02B46E
	dbf	d6,loc_02B464	; $02B470
	tst.b	$4(a3)	; $02B474
	bpl.s	locret_02B48E	; $02B478
	move.b	($FFFFFE05).w,d0	; $02B47A
	addq.b	#3,d0	; $02B47E
	andi.b	#$7,d0	; $02B480
	bne.s	locret_02B48E	; $02B484
	moveq	#$4C,d0	; $02B486
	jsr	(loc_00160A).l	; $02B488
locret_02B48E:
	rts	; $02B48E
loc_02B490:
	add.b	d1,(a2)	; $02B490
	bcs.s	loc_02B496	; $02B492
	move.b	d2,(a2)	; $02B494
loc_02B496:
	addq.w	#6,a2	; $02B496
	dbf	d6,loc_02B490	; $02B498
	tst.b	$4(a3)	; $02B49C
	bpl.s	locret_02B4B6	; $02B4A0
	move.b	($FFFFFE05).w,d0	; $02B4A2
	addq.b	#3,d0	; $02B4A6
	andi.b	#$7,d0	; $02B4A8
	bne.s	locret_02B4B6	; $02B4AC
	moveq	#$4C,d0	; $02B4AE
	jsr	(loc_00160A).l	; $02B4B0
locret_02B4B6:
	rts	; $02B4B6
word_02B4B8:
	dc.b $E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4,$E4	; $02B4B8 data
	dc.b $EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC	; $02B4C8 data
	dc.b $F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4	; $02B4D8 data
	dc.b $FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC	; $02B4E8 data
	dc.b $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04	; $02B4F8 data
	dc.b $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C	; $02B508 data
	dc.b $14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14	; $02B518 data
	dc.b $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C	; $02B528 data
word_02B538:
	dc.b $F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4,$F4	; $02B538 data
	dc.b $F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8,$F8	; $02B548 data
	dc.b $FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC	; $02B558 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $02B568 data
	dc.b $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04	; $02B578 data
	dc.b $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08	; $02B588 data
	dc.b $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C	; $02B598 data
	dc.b $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10	; $02B5A8 data
sub_02B5B8:
	lea	(PLAYER_1).w,a1	; $02B5B8
	moveq	#$3,d6	; $02B5BC
	movem.l	d1/d2/d3/d4,-(a7)	; $02B5BE
	bsr.s	sub_02B5CE	; $02B5C2
	movem.l	(a7)+,d1/d2/d3/d4	; $02B5C4
	lea	(PLAYER_2).w,a1	; $02B5C8
	addq.b	#1,d6	; $02B5CC
sub_02B5CE:
	btst	d6,$2A(a0)	; $02B5CE
	beq.s	loc_02B624	; $02B5D2
	move.w	d1,d2	; $02B5D4
	add.w	d2,d2	; $02B5D6
	btst	#$1,$2A(a1)	; $02B5D8
	bne.s	loc_02B5F0	; $02B5DE
	move.w	$10(a1),d0	; $02B5E0
	sub.w	$10(a0),d0	; $02B5E4
	add.w	d1,d0	; $02B5E8
	bmi.s	loc_02B5F0	; $02B5EA
	cmp.w	d2,d0	; $02B5EC
	bcs.s	loc_02B604	; $02B5EE
loc_02B5F0:
	bclr	#$3,$2A(a1)	; $02B5F0
	bset	#$1,$2A(a1)	; $02B5F6
	bclr	d6,$2A(a0)	; $02B5FC
	moveq	#$0,d4	; $02B600
	rts	; $02B602
loc_02B604:
	lsr.w	#5,d0	; $02B604
	add.w	d0,d0	; $02B606
	move.w	d0,d3	; $02B608
	add.w	d0,d0	; $02B60A
	add.w	d3,d0	; $02B60C
	move.b	$1D(a3,d0.w),d0	; $02B60E
	cmpi.b	#$5,d0	; $02B612
	bcs.s	loc_02B5F0	; $02B616
	move.w	d4,d2	; $02B618
	jsr	(SolidObjSloped2).l	; $02B61A
	moveq	#$0,d4	; $02B620
	rts	; $02B622
loc_02B624:
	tst.w	$1A(a1)	; $02B624
	bmi.s	locret_02B6A0	; $02B628
	move.w	$10(a1),d0	; $02B62A
	sub.w	$10(a0),d0	; $02B62E
	add.w	d1,d0	; $02B632
	bmi.s	locret_02B6A0	; $02B634
	add.w	d1,d1	; $02B636
	cmp.w	d1,d0	; $02B638
	bcc.s	locret_02B6A0	; $02B63A
	btst	#$0,$4(a0)	; $02B63C
	beq.s	loc_02B648	; $02B642
	not.w	d0	; $02B644
	add.w	d1,d0	; $02B646
loc_02B648:
	move.w	d0,d4	; $02B648
	lsr.w	#1,d0	; $02B64A
	move.b	$0(a2,d0.w),d3	; $02B64C
	ext.w	d3	; $02B650
	move.w	$14(a0),d0	; $02B652
	sub.w	d3,d0	; $02B656
	move.w	$14(a1),d2	; $02B658
	move.b	$1E(a1),d1	; $02B65C
	ext.w	d1	; $02B660
	add.w	d2,d1	; $02B662
	addq.w	#4,d1	; $02B664
	sub.w	d1,d0	; $02B666
	bhi.s	locret_02B6A0	; $02B668
	cmpi.w	#$FFF0,d0	; $02B66A
	bcs.s	locret_02B6A0	; $02B66E
	tst.b	$2E(a1)	; $02B670
	bne.s	locret_02B6A0	; $02B674
	cmpi.b	#$6,$5(a1)	; $02B676
	bcc.s	locret_02B6A0	; $02B67C
	lsr.w	#5,d4	; $02B67E
	add.w	d4,d4	; $02B680
	move.w	d4,d1	; $02B682
	add.w	d4,d4	; $02B684
	add.w	d1,d4	; $02B686
	move.b	$1D(a3,d4.w),d4	; $02B688
	cmpi.b	#$5,d4	; $02B68C
	bcs.s	locret_02B6A0	; $02B690
	add.w	d0,d2	; $02B692
	addq.w	#3,d2	; $02B694
	move.w	d2,$14(a1)	; $02B696
	jmp	(RideObject_SetRide).l	; $02B69A
locret_02B6A0:
	rts	; $02B6A0
Map_AIZFlippingBridge:
	dc.b $00,$78,$00,$86,$00,$40,$00,$4E,$00,$5C,$00,$6A,$00,$6A,$00,$6A	; $02B6A2 data
	dc.b $00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A	; $02B6B2 data
	dc.b $00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A	; $02B6C2 data
	dc.b $00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A,$00,$6A	; $02B6D2 data
Frame_22A350:
	dc.b $00,$02,$F0,$07,$00,$D6,$FF,$F0,$F0,$07,$08,$D6,$00,$00	; $02B6E2 data
Frame_22A35E:
	dc.b $00,$02,$F4,$06,$00,$DE,$FF,$F0,$F4,$06,$08,$DE,$00,$00	; $02B6F0 data
Frame_22A36C:
	dc.b $00,$02,$F8,$05,$00,$E4,$FF,$F0,$F8,$05,$08,$E4,$00,$00	; $02B6FE data
Frame_22A37A:
	dc.b $00,$02,$FC,$04,$00,$E8,$FF,$F0,$FC,$04,$08,$E8,$00,$00	; $02B70C data
Frame_22A388:
	dc.b $00,$02,$F8,$05,$10,$E4,$FF,$F0,$F8,$05,$18,$E4,$00,$00	; $02B71A data
Frame_22A396:
	dc.b $00,$02,$F4,$06,$10,$DE,$FF,$F0,$F4,$06,$18,$DE,$00,$00	; $02B728 data
Obj_AIZCollapsingLogBridge:
	move.b	$2C(a0),d0	; $02B736
	bmi.w	loc_02B802	; $02B73A
	move.b	d0,$36(a0)	; $02B73E
	addi.b	#$30,d0	; $02B742
	move.b	d0,$35(a0)	; $02B746
	move.b	#$8,$37(a0)	; $02B74A
	move.l	#$2BACA,$C(a0)	; $02B750
	move.w	#$42E9,$A(a0)	; $02B758
	move.b	#$5A,$7(a0)	; $02B75E
	move.b	#$8,$6(a0)	; $02B764
	move.b	#$4,$4(a0)	; $02B76A
	move.w	#$200,$8(a0)	; $02B770
	jsr	(Create_New_Sprite3_01B458).l	; $02B776
	bne.w	loc_02B7F8	; $02B77C
	move.l	#loc_02B90E,(a1)	; $02B780
	move.l	#$2BACA,$C(a1)	; $02B786
	move.w	#$42E9,$A(a1)	; $02B78E
	ori.b	#$4,$4(a1)	; $02B794
	move.b	#$5A,$7(a1)	; $02B79A
	move.b	#$8,$6(a1)	; $02B7A0
	move.w	#$200,$8(a1)	; $02B7A6
	move.w	$10(a0),$10(a1)	; $02B7AC
	move.w	$14(a0),$14(a1)	; $02B7B2
	bset	#$6,$4(a1)	; $02B7B8
	move.w	#$6,$16(a1)	; $02B7BE
	move.w	$14(a0),d2	; $02B7C4
	move.w	$10(a0),d3	; $02B7C8
	subi.w	#$4B,d3	; $02B7CC
	lea	$18(a1),a2	; $02B7D0
	move.w	$16(a1),d6	; $02B7D4
	subq.w	#1,d6	; $02B7D8
	move.w	#$1,$4(a2)	; $02B7DA
loc_02B7E0:
	move.w	d3,(a2)+	; $02B7E0
	move.w	d2,(a2)+	; $02B7E2
	addq.w	#2,a2	; $02B7E4
	addi.w	#$1E,d3	; $02B7E6
	dbf	d6,loc_02B7E0	; $02B7EA
	move.w	#$2,-$2(a2)	; $02B7EE
	move.w	a1,$3C(a0)	; $02B7F4
loc_02B7F8:
	move.l	#loc_02B8CA,(a0)	; $02B7F8
	bra.w	loc_02B8CA	; $02B7FE
loc_02B802:
	andi.b	#$7F,d0	; $02B802
	move.b	d0,$36(a0)	; $02B806
	addi.b	#$30,d0	; $02B80A
	move.b	d0,$35(a0)	; $02B80E
	move.b	#$8,$37(a0)	; $02B812
	move.l	#$2BAEC,$C(a0)	; $02B818
	move.w	#$C2E9,$A(a0)	; $02B820
	move.b	#$60,$7(a0)	; $02B826
	move.b	#$8,$6(a0)	; $02B82C
	move.b	#$4,$4(a0)	; $02B832
	move.w	#$200,$8(a0)	; $02B838
	jsr	(Create_New_Sprite3_01B458).l	; $02B83E
	bne.w	loc_02B8C0	; $02B844
	move.l	#loc_02B90E,(a1)	; $02B848
	move.l	#$2BAEC,$C(a1)	; $02B84E
	move.w	#$C2E9,$A(a1)	; $02B856
	ori.b	#$4,$4(a1)	; $02B85C
	move.b	#$60,$7(a1)	; $02B862
	move.b	#$8,$6(a1)	; $02B868
	move.w	#$200,$8(a1)	; $02B86E
	move.w	$10(a0),$10(a1)	; $02B874
	move.w	$14(a0),$14(a1)	; $02B87A
	bset	#$6,$4(a1)	; $02B880
	move.w	#$6,$16(a1)	; $02B886
	move.w	$14(a0),d2	; $02B88C
	move.w	$10(a0),d3	; $02B890
	subi.w	#$50,d3	; $02B894
	lea	$18(a1),a2	; $02B898
	move.w	$16(a1),d6	; $02B89C
	subq.w	#1,d6	; $02B8A0
	move.w	#$1,$4(a2)	; $02B8A2
loc_02B8A8:
	move.w	d3,(a2)+	; $02B8A8
	move.w	d2,(a2)+	; $02B8AA
	addq.w	#2,a2	; $02B8AC
	addi.w	#$20,d3	; $02B8AE
	dbf	d6,loc_02B8A8	; $02B8B2
	move.w	#$2,-$2(a2)	; $02B8B6
	move.w	a1,$3C(a0)	; $02B8BC
loc_02B8C0:
	move.l	#loc_02B93C,(a0)	; $02B8C0
	bra.w	loc_02B93C	; $02B8C6
loc_02B8CA:
	move.b	$2A(a0),d0	; $02B8CA
	andi.b	#$18,d0	; $02B8CE
	beq.s	loc_02B8F2	; $02B8D2
	move.b	$35(a0),$34(a0)	; $02B8D4
	move.b	$36(a0),d2	; $02B8DA
	move.b	$37(a0),d3	; $02B8DE
	move.l	#loc_02B9CA,(a0)	; $02B8E2
	move.l	#$2B914,d4	; $02B8E8
	bsr.w	sub_02BA58	; $02B8EE
loc_02B8F2:
	moveq	#$0,d1	; $02B8F2
	move.b	$7(a0),d1	; $02B8F4
	moveq	#$0,d3	; $02B8F8
	move.b	$6(a0),d3	; $02B8FA
	move.w	$10(a0),d4	; $02B8FE
	jsr	(SolidObjectTop).l	; $02B902
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02B908
loc_02B90E:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02B90E
loc_02B914:
	tst.b	$34(a0)	; $02B914
	beq.s	loc_02B924	; $02B918
	subq.b	#1,$34(a0)	; $02B91A
	jmp	(Draw_Sprite_01A5CE).l	; $02B91E
loc_02B924:
	jsr	(MoveSprite_01A584).l	; $02B924
	tst.b	$4(a0)	; $02B92A
	bpl.s	loc_02B936	; $02B92E
	jmp	(Draw_Sprite_01A5CE).l	; $02B930
loc_02B936:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02B936
loc_02B93C:
	tst.b	($FFFFFAA2).w	; $02B93C
	beq.s	loc_02B960	; $02B940
	move.b	$35(a0),$34(a0)	; $02B942
	move.b	$36(a0),d2	; $02B948
	move.b	$37(a0),d3	; $02B94C
	move.l	#loc_02B9CA,(a0)	; $02B950
	move.l	#$2B97C,d4	; $02B956
	bsr.w	sub_02BA58	; $02B95C
loc_02B960:
	moveq	#$0,d1	; $02B960
	move.b	$7(a0),d1	; $02B962
	moveq	#$0,d3	; $02B966
	move.b	$6(a0),d3	; $02B968
	move.w	$10(a0),d4	; $02B96C
	jsr	(SolidObjectTop).l	; $02B970
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02B976
loc_02B97C:
	tst.b	$34(a0)	; $02B97C
	beq.s	loc_02B994	; $02B980
	subq.b	#1,$34(a0)	; $02B982
	bne.s	loc_02B98E	; $02B986
	move.b	#$3,$22(a0)	; $02B988
loc_02B98E:
	jmp	(Draw_Sprite_01A5CE).l	; $02B98E
loc_02B994:
	subq.b	#1,$24(a0)	; $02B994
	bpl.s	loc_02B9B2	; $02B998
	move.b	#$3,$24(a0)	; $02B99A
	addq.b	#1,$22(a0)	; $02B9A0
	cmpi.b	#$8,$22(a0)	; $02B9A4
	bcs.s	loc_02B9B2	; $02B9AA
	move.b	#$3,$22(a0)	; $02B9AC
loc_02B9B2:
	jsr	(MoveSprite_01A584).l	; $02B9B2
	tst.b	$4(a0)	; $02B9B8
	bpl.s	loc_02B9C4	; $02B9BC
	jmp	(Draw_Sprite_01A5CE).l	; $02B9BE
loc_02B9C4:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02B9C4
loc_02B9CA:
	subq.b	#1,$34(a0)	; $02B9CA
	bne.s	loc_02B9D6	; $02B9CE
	move.l	#loc_02BEAC,(a0)	; $02B9D0
loc_02B9D6:
	move.b	$34(a0),d3	; $02B9D6
	moveq	#$0,d1	; $02B9DA
	move.b	$7(a0),d1	; $02B9DC
	lea	(PLAYER_1).w,a1	; $02B9E0
	moveq	#$3,d6	; $02B9E4
	bsr.s	sub_02B9F6	; $02B9E6
	lea	(PLAYER_2).w,a1	; $02B9E8
	moveq	#$4,d6	; $02B9EC
	bsr.s	sub_02B9F6	; $02B9EE
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02B9F0
sub_02B9F6:
	btst	d6,$2A(a0)	; $02B9F6
	beq.s	locret_02BA56	; $02B9FA
	move.w	d1,d2	; $02B9FC
	add.w	d2,d2	; $02B9FE
	btst	#$1,$2A(a1)	; $02BA00
	bne.s	loc_02BA3A	; $02BA06
	move.w	$10(a1),d0	; $02BA08
	sub.w	$10(a0),d0	; $02BA0C
	add.w	d1,d0	; $02BA10
	bmi.s	loc_02BA3A	; $02BA12
	cmp.w	d2,d0	; $02BA14
	bcc.s	loc_02BA3A	; $02BA16
	btst	#$0,$2A(a0)	; $02BA18
	beq.s	loc_02BA24	; $02BA1E
	neg.w	d0	; $02BA20
	add.w	d2,d0	; $02BA22
loc_02BA24:
	lsr.w	#5,d0	; $02BA24
	add.w	d0,d0	; $02BA26
	add.w	d0,d0	; $02BA28
	add.w	d0,d0	; $02BA2A
	add.b	$36(a0),d0	; $02BA2C
	move.b	$35(a0),d2	; $02BA30
	sub.b	d0,d2	; $02BA34
	cmp.b	d2,d3	; $02BA36
	bhi.s	locret_02BA56	; $02BA38
loc_02BA3A:
	bclr	d6,$2A(a0)	; $02BA3A
	bclr	#$3,$2A(a1)	; $02BA3E
	bclr	#$5,$2A(a1)	; $02BA44
	bset	#$1,$2A(a1)	; $02BA4A
	move.b	#$1,$21(a1)	; $02BA50
locret_02BA56:
	rts	; $02BA56
sub_02BA58:
	movea.w	$3C(a0),a3	; $02BA58
	lea	$18(a3),a2	; $02BA5C
	move.w	$16(a3),d6	; $02BA60
	subq.w	#1,d6	; $02BA64
	bclr	#$6,$4(a3)	; $02BA66
	movea.l	a3,a1	; $02BA6C
	bra.s	loc_02BA78	; $02BA6E
loc_02BA70:
	jsr	(Create_New_Sprite3_01B458).l	; $02BA70
	bne.s	loc_02BAB6	; $02BA76
loc_02BA78:
	move.l	d4,(a1)	; $02BA78
	move.l	$C(a3),$C(a1)	; $02BA7A
	move.b	$4(a3),$4(a1)	; $02BA80
	move.w	$A(a3),$A(a1)	; $02BA86
	move.w	$8(a3),$8(a1)	; $02BA8C
	move.b	$7(a3),$7(a1)	; $02BA92
	move.b	$6(a3),$6(a1)	; $02BA98
	move.w	(a2)+,$10(a1)	; $02BA9E
	move.w	(a2)+,$14(a1)	; $02BAA2
	move.w	(a2)+,d0	; $02BAA6
	move.b	d0,$22(a1)	; $02BAA8
	move.b	d2,$34(a1)	; $02BAAC
	add.b	d3,d2	; $02BAB0
	dbf	d6,loc_02BA70	; $02BAB2
loc_02BAB6:
	move.w	#$0,$18(a3)	; $02BAB6
	move.w	#$0,$1A(a3)	; $02BABC
	moveq	#$59,d0	; $02BAC2
	jmp	(loc_00160A).l	; $02BAC4
Map_AIZCollapsingLogBridge:
	dc.b $00,$06,$00,$06,$00,$0E	; $02BACA data
word_02BAD0:
	dc.b $00,$01,$F8,$0D,$00,$2D,$FF,$F0	; $02BAD0 data
word_02BAD8:
	dc.b $00,$03,$F8,$0D,$00,$2D,$FF,$F0,$08,$08,$01,$2D,$FF,$F8,$10,$04	; $02BAD8 data
	dc.b $01,$30,$00,$00	; $02BAE8 data
Map_AIZDrawBridgeFire:
	dc.b $00,$10,$00,$1E,$00,$38,$00,$52,$00,$60,$00,$6E,$00,$7C,$00,$8A	; $02BAEC data
word_02BAFC:
	dc.b $00,$02,$F8,$05,$01,$22,$FF,$F0,$F8,$05,$01,$22,$00,$00	; $02BAFC data
word_02BB0A:
	dc.b $00,$04,$F8,$05,$01,$22,$FF,$F0,$F8,$05,$01,$22,$00,$00,$08,$08	; $02BB0A data
	dc.b $09,$2D,$FF,$F0,$10,$04,$09,$30,$FF,$F0	; $02BB1A data
word_02BB24:
	dc.b $00,$04,$F8,$05,$01,$22,$FF,$F0,$F8,$05,$01,$22,$00,$00,$08,$08	; $02BB24 data
	dc.b $01,$2D,$FF,$F8,$10,$04,$01,$30,$00,$00	; $02BB34 data
word_02BB3E:
	dc.b $00,$02,$F0,$06,$20,$EA,$FF,$F0,$F0,$06,$20,$EA,$00,$00	; $02BB3E data
word_02BB4C:
	dc.b $00,$02,$F0,$06,$20,$F0,$FF,$F0,$F0,$06,$20,$F0,$00,$00	; $02BB4C data
word_02BB5A:
	dc.b $00,$02,$F0,$06,$20,$F6,$FF,$F0,$F0,$06,$20,$F6,$00,$00	; $02BB5A data
word_02BB68:
	dc.b $00,$02,$F0,$06,$20,$FC,$FF,$F0,$F0,$06,$20,$FC,$00,$00	; $02BB68 data
word_02BB76:
	dc.b $00,$02,$F0,$06,$28,$F0,$FF,$F0,$F0,$06,$28,$F0,$00,$00	; $02BB76 data
Obj_AIZDrawBridge:
	move.l	#$2BFB2,$C(a0)	; $02BB84
	move.w	#$C2E9,$A(a0)	; $02BB8C
	move.b	#$4,$4(a0)	; $02BB92
	move.w	#$280,$8(a0)	; $02BB98
	move.b	#$8,$7(a0)	; $02BB9E
	move.b	#$60,$6(a0)	; $02BBA4
	ori.b	#$80,$2A(a0)	; $02BBAA
	move.w	$10(a0),$30(a0)	; $02BBB0
	move.w	$14(a0),$32(a0)	; $02BBB6
	subi.w	#$68,$14(a0)	; $02BBBC
	move.b	#$C0,$38(a0)	; $02BBC2
	moveq	#-$10,d4	; $02BBC8
	btst	#$1,$2A(a0)	; $02BBCA
	beq.s	loc_02BBE0	; $02BBD0
	addi.w	#$D0,$14(a0)	; $02BBD2
	move.b	#$40,$38(a0)	; $02BBD8
	neg.w	d4	; $02BBDE
loc_02BBE0:
	move.w	#$200,d1	; $02BBE0
	btst	#$0,$2A(a0)	; $02BBE4
	beq.s	loc_02BBEE	; $02BBEA
	neg.w	d1	; $02BBEC
loc_02BBEE:
	move.w	d1,$34(a0)	; $02BBEE
	jsr	(Create_New_Sprite3_01B458).l	; $02BBF2
	bne.w	loc_02BCC0	; $02BBF8
	move.l	#loc_02BDDA,(a1)	; $02BBFC
	move.l	$C(a0),$C(a1)	; $02BC02
	move.w	$A(a0),$A(a1)	; $02BC08
	move.w	$8(a0),$8(a1)	; $02BC0E
	move.b	#$4,$4(a1)	; $02BC14
	bset	#$6,$4(a1)	; $02BC1A
	move.b	#$40,$7(a1)	; $02BC20
	move.b	#$40,$6(a1)	; $02BC26
	move.w	$30(a0),d2	; $02BC2C
	move.w	$32(a0),d3	; $02BC30
	moveq	#$8,d1	; $02BC34
	move.w	d1,$16(a1)	; $02BC36
	subq.w	#1,d1	; $02BC3A
	lea	$18(a1),a2	; $02BC3C
loc_02BC40:
	add.w	d4,d3	; $02BC40
	move.w	d2,(a2)+	; $02BC42
	move.w	d3,(a2)+	; $02BC44
	move.w	#$1,(a2)+	; $02BC46
	dbf	d1,loc_02BC40	; $02BC4A
	move.w	$30(a1),$10(a1)	; $02BC4E
	move.w	$32(a1),$14(a1)	; $02BC54
	move.w	a1,$3C(a0)	; $02BC5A
	jsr	(Create_New_Sprite3_01B458).l	; $02BC5E
	bne.s	loc_02BCC0	; $02BC64
	move.l	#loc_02BDDA,(a1)	; $02BC66
	move.l	$C(a0),$C(a1)	; $02BC6C
	move.w	$A(a0),$A(a1)	; $02BC72
	move.w	$8(a0),$8(a1)	; $02BC78
	move.b	#$4,$4(a1)	; $02BC7E
	bset	#$6,$4(a1)	; $02BC84
	move.b	#$40,$7(a1)	; $02BC8A
	move.b	#$40,$6(a1)	; $02BC90
	moveq	#$4,d1	; $02BC96
	move.w	d1,$16(a1)	; $02BC98
	subq.w	#1,d1	; $02BC9C
	lea	$18(a1),a2	; $02BC9E
loc_02BCA2:
	add.w	d4,d3	; $02BCA2
	move.w	d2,(a2)+	; $02BCA4
	move.w	d3,(a2)+	; $02BCA6
	move.w	#$1,(a2)+	; $02BCA8
	dbf	d1,loc_02BCA2	; $02BCAC
	move.w	$18(a1),$10(a1)	; $02BCB0
	move.w	$1A(a1),$14(a1)	; $02BCB6
	move.w	a1,$3E(a0)	; $02BCBC
loc_02BCC0:
	move.l	#loc_02BCC6,(a0)	; $02BCC0
loc_02BCC6:
	tst.b	($FFFFFAA3).w	; $02BCC6
	beq.s	loc_02BD0A	; $02BCCA
	tst.b	$36(a0)	; $02BCCC
	bne.s	loc_02BD0A	; $02BCD0
	move.b	#$1,$36(a0)	; $02BCD2
	moveq	#$56,d0	; $02BCD8
	jsr	(loc_00160A).l	; $02BCDA
	move.w	#$68,d1	; $02BCE0
	btst	#$0,$2A(a0)	; $02BCE4
	beq.s	loc_02BCEE	; $02BCEA
	neg.w	d1	; $02BCEC
loc_02BCEE:
	move.w	$30(a0),$10(a0)	; $02BCEE
	move.w	$32(a0),$14(a0)	; $02BCF4
	add.w	d1,$10(a0)	; $02BCFA
	move.b	#$60,$7(a0)	; $02BCFE
	move.b	#$8,$6(a0)	; $02BD04
loc_02BD0A:
	tst.b	$36(a0)	; $02BD0A
	beq.s	loc_02BD3C	; $02BD0E
	tst.b	$38(a0)	; $02BD10
	beq.s	loc_02BD1E	; $02BD14
	cmpi.b	#$80,$38(a0)	; $02BD16
	bne.s	loc_02BD34	; $02BD1C
loc_02BD1E:
	move.b	#$0,$36(a0)	; $02BD1E
	moveq	#$56,d0	; $02BD24
	jsr	(loc_00160A).l	; $02BD26
	move.l	#loc_02BD42,(a0)	; $02BD2C
	bra.s	loc_02BD3C	; $02BD32
loc_02BD34:
	move.w	$34(a0),d0	; $02BD34
	add.w	d0,$38(a0)	; $02BD38
loc_02BD3C:
	bsr.w	sub_02BDE0	; $02BD3C
	bra.s	loc_02BD5E	; $02BD40
loc_02BD42:
	tst.b	($FFFFFAA9).w	; $02BD42
	beq.s	loc_02BD5E	; $02BD46
	move.l	#loc_02BEAC,(a0)	; $02BD48
	move.b	#$E,$34(a0)	; $02BD4E
	move.l	#$2BE84,d4	; $02BD54
	bra.w	loc_02BEF2	; $02BD5A
loc_02BD5E:
	move.w	#$13,d1	; $02BD5E
	move.w	#$60,d2	; $02BD62
	move.w	#$61,d3	; $02BD66
	move.b	$38(a0),d0	; $02BD6A
	beq.s	loc_02BD7C	; $02BD6E
	cmpi.b	#$40,d0	; $02BD70
	beq.s	loc_02BD88	; $02BD74
	cmpi.b	#$C0,d0	; $02BD76
	beq.s	loc_02BD88	; $02BD7A
loc_02BD7C:
	move.w	#$6B,d1	; $02BD7C
	move.w	#$8,d2	; $02BD80
	move.w	#$8,d3	; $02BD84
loc_02BD88:
	move.w	$10(a0),d4	; $02BD88
	jsr	(SolidObjectFull2).l	; $02BD8C
	move.w	$30(a0),d0	; $02BD92
	andi.w	#$FF80,d0	; $02BD96
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $02BD9A
	cmpi.w	#$280,d0	; $02BD9E
	bhi.w	loc_02BDAC	; $02BDA2
	jmp	(Draw_Sprite_01A5CE).l	; $02BDA6
loc_02BDAC:
	move.w	$3C(a0),d0	; $02BDAC
	beq.s	loc_02BDBA	; $02BDB0
	movea.w	d0,a1	; $02BDB2
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $02BDB4
loc_02BDBA:
	move.w	$3E(a0),d0	; $02BDBA
	beq.s	loc_02BDC8	; $02BDBE
	movea.w	d0,a1	; $02BDC0
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $02BDC2
loc_02BDC8:
	move.w	$48(a0),d0	; $02BDC8
	beq.s	loc_02BDD4	; $02BDCC
	movea.w	d0,a2	; $02BDCE
	bclr	#$7,(a2)	; $02BDD0
loc_02BDD4:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02BDD4
loc_02BDDA:
	jmp	(Draw_Sprite_01A5CE).l	; $02BDDA
sub_02BDE0:
	tst.b	$36(a0)	; $02BDE0
	beq.w	locret_02BE82	; $02BDE4
	moveq	#$0,d0	; $02BDE8
	moveq	#$0,d1	; $02BDEA
	move.b	$38(a0),d0	; $02BDEC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02BDF0
	move.w	$32(a0),d2	; $02BDF6
	move.w	$30(a0),d3	; $02BDFA
	moveq	#$0,d6	; $02BDFE
	movea.w	$3C(a0),a1	; $02BE00
	move.w	$16(a1),d6	; $02BE04
	subq.w	#1,d6	; $02BE08
	bcs.s	locret_02BE82	; $02BE0A
	swap	d0	; $02BE0C
	swap	d1	; $02BE0E
	asr.l	#4,d0	; $02BE10
	asr.l	#4,d1	; $02BE12
	move.l	d0,d4	; $02BE14
	move.l	d1,d5	; $02BE16
	lea	$18(a1),a2	; $02BE18
loc_02BE1C:
	movem.l	d4/d5,-(a7)	; $02BE1C
	swap	d4	; $02BE20
	swap	d5	; $02BE22
	add.w	d2,d4	; $02BE24
	add.w	d3,d5	; $02BE26
	move.w	d5,(a2)+	; $02BE28
	move.w	d4,(a2)+	; $02BE2A
	movem.l	(a7)+,d4/d5	; $02BE2C
	add.l	d0,d4	; $02BE30
	add.l	d1,d5	; $02BE32
	addq.w	#2,a2	; $02BE34
	dbf	d6,loc_02BE1C	; $02BE36
	move.w	$30(a1),$10(a1)	; $02BE3A
	move.w	$32(a1),$14(a1)	; $02BE40
	moveq	#$0,d6	; $02BE46
	movea.w	$3E(a0),a1	; $02BE48
	move.w	$16(a1),d6	; $02BE4C
	subq.w	#1,d6	; $02BE50
	bcs.s	locret_02BE82	; $02BE52
	lea	$18(a1),a2	; $02BE54
loc_02BE58:
	movem.l	d4/d5,-(a7)	; $02BE58
	swap	d4	; $02BE5C
	swap	d5	; $02BE5E
	add.w	d2,d4	; $02BE60
	add.w	d3,d5	; $02BE62
	move.w	d5,(a2)+	; $02BE64
	move.w	d4,(a2)+	; $02BE66
	movem.l	(a7)+,d4/d5	; $02BE68
	add.l	d0,d4	; $02BE6C
	add.l	d1,d5	; $02BE6E
	addq.w	#2,a2	; $02BE70
	dbf	d6,loc_02BE58	; $02BE72
	move.w	$18(a1),$10(a1)	; $02BE76
	move.w	$1A(a1),$14(a1)	; $02BE7C
locret_02BE82:
	rts	; $02BE82
loc_02BE84:
	tst.b	$34(a0)	; $02BE84
	beq.s	loc_02BE94	; $02BE88
	subq.b	#1,$34(a0)	; $02BE8A
	jmp	(Draw_Sprite_01A5CE).l	; $02BE8E
loc_02BE94:
	jsr	(MoveSprite_01A584).l	; $02BE94
	tst.b	$4(a0)	; $02BE9A
	bpl.s	loc_02BEA6	; $02BE9E
	jmp	(Draw_Sprite_01A5CE).l	; $02BEA0
loc_02BEA6:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02BEA6
loc_02BEAC:
	tst.b	$34(a0)	; $02BEAC
	beq.s	loc_02BEB8	; $02BEB0
	subq.b	#1,$34(a0)	; $02BEB2
	rts	; $02BEB6
loc_02BEB8:
	bclr	#$3,$2A(a0)	; $02BEB8
	beq.s	loc_02BED2	; $02BEBE
	bclr	#$3,($FFFFB02A).w	; $02BEC0
	bset	#$1,($FFFFB02A).w	; $02BEC6
	move.b	#$1B,($FFFFB020).w	; $02BECC
loc_02BED2:
	bclr	#$4,$2A(a0)	; $02BED2
	beq.s	loc_02BEEC	; $02BED8
	bclr	#$3,($FFFFB074).w	; $02BEDA
	bset	#$1,($FFFFB074).w	; $02BEE0
	move.b	#$1B,($FFFFB06A).w	; $02BEE6
loc_02BEEC:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02BEEC
loc_02BEF2:
	move.w	$3C(a0),d0	; $02BEF2
	beq.s	loc_02BEFC	; $02BEF6
	movea.w	d0,a3	; $02BEF8
	bsr.s	sub_02BF08	; $02BEFA
loc_02BEFC:
	move.w	$3E(a0),d0	; $02BEFC
	beq.s	locret_02BF06	; $02BF00
	movea.w	d0,a3	; $02BF02
	bsr.s	sub_02BF08	; $02BF04
locret_02BF06:
	rts	; $02BF06
sub_02BF08:
	lea	(byte_02BFA2).l,a4	; $02BF08
	lea	$18(a3),a2	; $02BF0E
	move.w	$16(a3),d6	; $02BF12
	subq.w	#1,d6	; $02BF16
	bclr	#$6,$4(a3)	; $02BF18
	movea.l	a3,a1	; $02BF1E
	bra.s	loc_02BF2A	; $02BF20
loc_02BF22:
	jsr	(Create_New_Sprite3_01B458).l	; $02BF22
	bne.s	loc_02BF8E	; $02BF28
loc_02BF2A:
	move.l	d4,(a1)	; $02BF2A
	move.l	$C(a3),$C(a1)	; $02BF2C
	move.b	$4(a3),$4(a1)	; $02BF32
	move.w	$A(a3),$A(a1)	; $02BF38
	move.w	$8(a3),$8(a1)	; $02BF3E
	move.b	$7(a3),$7(a1)	; $02BF44
	move.b	$6(a3),$6(a1)	; $02BF4A
	move.w	$8(a3),$8(a1)	; $02BF50
	move.w	(a2)+,$10(a1)	; $02BF56
	move.w	(a2)+,$14(a1)	; $02BF5A
	move.w	(a2)+,d0	; $02BF5E
	move.b	d0,$22(a1)	; $02BF60
	move.b	(a4)+,$34(a1)	; $02BF64
	movea.l	a1,a5	; $02BF68
	jsr	(Create_New_Sprite3_01B458).l	; $02BF6A
	bne.s	loc_02BF8E	; $02BF70
	move.l	#loc_01D6B0,(a1)	; $02BF72
	move.w	$10(a5),$10(a1)	; $02BF78
	move.w	$14(a5),$14(a1)	; $02BF7E
	move.b	-$1(a4),$24(a1)	; $02BF84
	dbf	d6,loc_02BF22	; $02BF8A
loc_02BF8E:
	move.w	#$0,$18(a3)	; $02BF8E
	move.w	#$0,$1A(a3)	; $02BF94
	moveq	#-$7D,d0	; $02BF9A
	jmp	(loc_00160A).l	; $02BF9C
byte_02BFA2:
	dc.b $08,$10,$0C,$0E,$06,$0A,$04,$02,$08,$10,$0C,$0E,$06,$0A,$04,$02	; $02BFA2 data
Map_AIZDrawBridge:
	dc.b $00,$04,$00,$06	; $02BFB2 data
word_02BFB6:
	dc.b $00,$00	; $02BFB6 data
word_02BFB8:
	dc.b $00,$01,$F8,$05,$01,$22,$FF,$F8	; $02BFB8 data
word_02BFC0:
	dc.b $00,$01,$00,$03,$00,$07,$00,$0F,$00,$1F,$00,$3F,$00,$7F,$00,$FF	; $02BFC0 data
	dc.b $01,$FF,$03,$FF,$07,$FF,$0F,$FF,$1F,$FF,$3F,$FF,$7F,$FF,$FF,$FF	; $02BFD0 data
Obj_AIZFallingLog:
	cmpi.w	#$26B0,$10(a0)	; $02BFE0
	beq.s	loc_02BFF0	; $02BFE6
	cmpi.w	#$2700,$10(a0)	; $02BFE8
	bne.s	loc_02BFFC	; $02BFEE
loc_02BFF0:
	tst.b	(LEVEL_TRIGGER_ARRAY).w	; $02BFF0
	beq.s	loc_02BFFC	; $02BFF4
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02BFF6
loc_02BFFC:
	move.b	$2C(a0),d0	; $02BFFC

 if * <> $2C000
  fatal "Section size changed: General/Objects/Objects_02A000.asm"
 endif
