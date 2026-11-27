; ROM $01A000-$01C000 (end exclusive)
 if * <> $1A000
  fatal "Section start moved: General/Objects/Objects_01A000.asm"
 endif

	dc.b $00,$05,$00,$00	; $01A000 data
word_01A004:
	dc.b $00,$03,$F0,$04,$00,$06,$00,$08,$F8,$08,$00,$08,$00,$00,$00,$04	; $01A004 data
	dc.b $00,$0B,$00,$00	; $01A014 data
word_01A018:
	dc.b $00,$02,$00,$09,$00,$0D,$00,$00,$10,$0C,$00,$13,$FF,$F8	; $01A018 data
word_01A026:
	dc.b $00,$03,$F0,$0C,$00,$00,$FF,$E8,$F8,$08,$00,$04,$FF,$E8,$00,$06	; $01A026 data
	dc.b $00,$07,$FF,$E8	; $01A036 data
word_01A03A:
	dc.b $00,$03,$E8,$04,$00,$0D,$FF,$F0,$E8,$0B,$00,$0F,$00,$00,$08,$04	; $01A03A data
	dc.b $00,$1B,$00,$08	; $01A04A data
word_01A04E:
	dc.b $00,$03,$F0,$04,$18,$1B,$FF,$E8,$F8,$0B,$18,$0F,$FF,$E8,$10,$04	; $01A04E data
	dc.b $18,$0D,$00,$00	; $01A05E data
word_01A062:
	dc.b $00,$00	; $01A062 data
DPLC_InstaShield:
	dc.b $00,$10,$00,$10,$00,$10,$00,$16,$00,$16,$00,$16,$00,$16,$00,$16	; $01A064 data
word_01A074:
	dc.b $00,$02,$F0,$00,$60,$10	; $01A074 data
word_01A07A:
	dc.b $00,$02,$F0,$17,$C0,$27	; $01A07A data
Obj_Ring:
	moveq	#$0,d0	; $01A080
	move.b	$5(a0),d0	; $01A082
	move.w	Ring_Index(pc,d0.w),d1	; $01A086
	jmp	Ring_Index(pc,d1.w)	; $01A08A
Ring_Index:
	dc.w Obj_RingInit-Ring_Index	; $01A08E
	dc.w Obj_RingAnimate-Ring_Index	; $01A090
	dc.w Obj_RingCollect-Ring_Index	; $01A092
	dc.w Obj_RingSparkle-Ring_Index	; $01A094
	dc.w Obj_RingDelete-Ring_Index	; $01A096
Obj_RingInit:
	addq.b	#2,$5(a0)	; $01A098
	move.l	#$1A46C,$C(a0)	; $01A09C
	move.w	#$A6BC,$A(a0)	; $01A0A4
	move.b	#$4,$4(a0)	; $01A0AA
	move.w	#$100,$8(a0)	; $01A0B0
	move.b	#$47,$28(a0)	; $01A0B6
	move.b	#$8,$7(a0)	; $01A0BC
	tst.w	($FFFFFFD8).w	; $01A0C2
	beq.s	Obj_RingAnimate	; $01A0C6
	move.w	#$63D2,$A(a0)	; $01A0C8
Obj_RingAnimate:
	move.b	(RINGS_FRAME).w,$22(a0)	; $01A0CE
	bra.w	Sprite_CheckDeleteTouch3_01B052	; $01A0D4
Obj_RingCollect:
	addq.b	#2,$5(a0)	; $01A0D8
	move.b	#$0,$28(a0)	; $01A0DC
	move.w	#$80,$8(a0)	; $01A0E2
	bsr.s	GiveRing	; $01A0E8
Obj_RingSparkle:
	lea	(Ani_RingSparkle).l,a1	; $01A0EA
	bsr.w	Animate_Sprite_01A5E4	; $01A0F0
	bra.w	Draw_Sprite_01A5CE	; $01A0F4
Obj_RingDelete:
	bra.w	Delete_Current_Sprite_01A5BE	; $01A0F8
GiveRing:
	cmpi.w	#$3E7,(TOTAL_RING_COUNT).w	; $01A0FC
	bcc.s	GiveRing_1P	; $01A102
	addq.w	#1,(TOTAL_RING_COUNT).w	; $01A104
GiveRing_1P:
	move.w	#$33,d0	; $01A108
	cmpi.w	#$3E7,(RING_COUNT).w	; $01A10C
	bcc.s	JmpTo_Play_SFX	; $01A112
	addq.w	#1,(RING_COUNT).w	; $01A114
	ori.b	#$1,(UPDATE_HUD_RING_COUNT).w	; $01A118
	cmpi.w	#$64,(RING_COUNT).w	; $01A11E
	bcs.s	JmpTo_Play_SFX	; $01A124
	bset	#$1,(EXTRA_LIFE_FLAGS).w	; $01A126
	beq.s	loc_01A13E	; $01A12C
	cmpi.w	#$C8,(RING_COUNT).w	; $01A12E
	bcs.s	JmpTo_Play_SFX	; $01A134
	bset	#$2,(EXTRA_LIFE_FLAGS).w	; $01A136
	bne.s	JmpTo_Play_SFX	; $01A13C
loc_01A13E:
	addq.b	#1,(LIFE_COUNT).w	; $01A13E
	addq.b	#1,(UPDATE_HUD_LIFE_COUNT).w	; $01A142
	moveq	#$2A,d0	; $01A146
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01A148
JmpTo_Play_SFX:
	jmp	(loc_00160A).l	; $01A14E
	rts	; $01A154
GiveRing_Tails:
	cmpi.w	#$3E7,(TOTAL_RING_COUNT_P2).w	; $01A156
	bcc.s	loc_01A162	; $01A15C
	addq.w	#1,(TOTAL_RING_COUNT_P2).w	; $01A15E
loc_01A162:
	cmpi.w	#$3E7,(RING_COUNT_P2).w	; $01A162
	bcc.s	loc_01A16E	; $01A168
	addq.w	#1,(RING_COUNT_P2).w	; $01A16A
loc_01A16E:
	tst.w	($FFFFFFD8).w	; $01A16E
	beq.s	GiveRing_1P	; $01A172
	ori.b	#$1,($FFFFFEBE).w	; $01A174
	move.w	#$33,d0	; $01A17A
	cmpi.w	#$64,(RING_COUNT_P2).w	; $01A17E
	bcs.s	loc_01A1AA	; $01A184
	bset	#$1,(EXTRA_LIFE_FLAGS_P2).w	; $01A186
	beq.s	loc_01A19E	; $01A18C
	cmpi.w	#$C8,(RING_COUNT_P2).w	; $01A18E
	bcs.s	loc_01A1AA	; $01A194
	bset	#$2,(EXTRA_LIFE_FLAGS_P2).w	; $01A196
	bne.s	loc_01A1AA	; $01A19C
loc_01A19E:
	addq.b	#1,(LIFE_COUNT_P2).w	; $01A19E
	moveq	#$2A,d0	; $01A1A2
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01A1A4
loc_01A1AA:
	jmp	(loc_00160A).l	; $01A1AA
Obj_Bouncing_Ring:
	moveq	#$0,d0	; $01A1B0
	move.b	$5(a0),d0	; $01A1B2
	move.w	off_01A1BE(pc,d0.w),d1	; $01A1B6
	jmp	off_01A1BE(pc,d1.w)	; $01A1BA
off_01A1BE:
	dc.w loc_01A1C8-off_01A1BE	; $01A1BE
	dc.w loc_01A294-off_01A1BE	; $01A1C0
	dc.w loc_01A2FA-off_01A1BE	; $01A1C2
	dc.w loc_01A30E-off_01A1BE	; $01A1C4
	dc.w loc_01A31C-off_01A1BE	; $01A1C6
loc_01A1C8:
	movea.l	a0,a1	; $01A1C8
	moveq	#$0,d5	; $01A1CA
	move.w	(RING_COUNT).w,d5	; $01A1CC
	tst.b	$3F(a0)	; $01A1D0
	beq.s	loc_01A1DA	; $01A1D4
	move.w	(RING_COUNT_P2).w,d5	; $01A1D6
loc_01A1DA:
	moveq	#$20,d0	; $01A1DA
	cmp.w	d0,d5	; $01A1DC
	bcs.s	loc_01A1E2	; $01A1DE
	move.w	d0,d5	; $01A1E0
loc_01A1E2:
	subq.w	#1,d5	; $01A1E2
	move.w	#$288,d4	; $01A1E4
	bra.s	loc_01A1F2	; $01A1E8
loc_01A1EA:
	bsr.w	Create_New_Sprite3_01B458	; $01A1EA
	bne.w	loc_01A278	; $01A1EE
loc_01A1F2:
	move.l	#Obj_Bouncing_Ring,(a1)	; $01A1F2
	addq.b	#2,$5(a1)	; $01A1F8
	move.b	#$8,$1E(a1)	; $01A1FC
	move.b	#$8,$1F(a1)	; $01A202
	move.w	$10(a0),$10(a1)	; $01A208
	move.w	$14(a0),$14(a1)	; $01A20E
	move.l	#$1A46C,$C(a1)	; $01A214
	move.w	#$A6BC,$A(a1)	; $01A21C
	move.b	#$84,$4(a1)	; $01A222
	move.w	#$180,$8(a1)	; $01A228
	move.b	#$47,$28(a1)	; $01A22E
	move.b	#$8,$7(a1)	; $01A234
	move.b	#$FF,(RING_SPILL_ANIM_COUNTER).w	; $01A23A
	tst.w	d4	; $01A240
	bmi.s	loc_01A268	; $01A242
	move.w	d4,d0	; $01A244
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $01A246
	move.w	d4,d2	; $01A24C
	lsr.w	#8,d2	; $01A24E
	asl.w	d2,d0	; $01A250
	asl.w	d2,d1	; $01A252
	move.w	d0,d2	; $01A254
	move.w	d1,d3	; $01A256
	addi.b	#$10,d4	; $01A258
	bcc.s	loc_01A268	; $01A25C
	subi.w	#$80,d4	; $01A25E
	bcc.s	loc_01A268	; $01A262
	move.w	#$288,d4	; $01A264
loc_01A268:
	move.w	d2,$18(a1)	; $01A268
	move.w	d3,$1A(a1)	; $01A26C
	neg.w	d2	; $01A270
	neg.w	d4	; $01A272
	dbf	d5,loc_01A1EA	; $01A274
loc_01A278:
	move.w	#$FFB9,d0	; $01A278
	jsr	(loc_00160A).l	; $01A27C
	move.w	#$0,(RING_COUNT).w	; $01A282
	move.b	#$80,(UPDATE_HUD_RING_COUNT).w	; $01A288
	move.b	#$0,(EXTRA_LIFE_FLAGS).w	; $01A28E
loc_01A294:
	move.b	(RING_SPILL_ANIM_FRAME).w,$22(a0)	; $01A294
	bsr.w	MoveSprite2_01A5A4	; $01A29A
	addi.w	#$18,$1A(a0)	; $01A29E
	bmi.s	loc_01A2D4	; $01A2A4
	move.b	($FFFFFE0F).w,d0	; $01A2A6
	add.b	d7,d0	; $01A2AA
	andi.b	#$7,d0	; $01A2AC
	bne.s	loc_01A2D4	; $01A2B0
	tst.b	$4(a0)	; $01A2B2
	bpl.s	loc_01A2D4	; $01A2B6
	jsr	(RingCheckFloorDist).l	; $01A2B8
	tst.w	d1	; $01A2BE
	bpl.s	loc_01A2D4	; $01A2C0
	add.w	d1,$14(a0)	; $01A2C2
	move.w	$1A(a0),d0	; $01A2C6
	asr.w	#2,d0	; $01A2CA
	sub.w	d0,$1A(a0)	; $01A2CC
	neg.w	$1A(a0)	; $01A2D0
loc_01A2D4:
	tst.b	(RING_SPILL_ANIM_COUNTER).w	; $01A2D4
	beq.s	loc_01A31C	; $01A2D8
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $01A2DA
	addi.w	#$E0,d0	; $01A2DE
	cmp.w	$14(a0),d0	; $01A2E2
	bcs.s	loc_01A31C	; $01A2E6
	jsr	(Add_SpriteToCollisionResponseList).l	; $01A2E8
	move.w	(LEVEL_REPEAT_OFFSET).w,d0	; $01A2EE
	sub.w	d0,$10(a0)	; $01A2F2
	bra.w	Draw_Sprite_01A5CE	; $01A2F6
loc_01A2FA:
	addq.b	#2,$5(a0)	; $01A2FA
	move.b	#$0,$28(a0)	; $01A2FE
	move.w	#$80,$8(a0)	; $01A304
	bsr.w	GiveRing	; $01A30A
loc_01A30E:
	lea	(Ani_RingSparkle).l,a1	; $01A30E
	bsr.w	Animate_Sprite_01A5E4	; $01A314
	bra.w	Draw_Sprite_01A5CE	; $01A318
loc_01A31C:
	bra.w	Delete_Current_Sprite_01A5BE	; $01A31C
Obj_Attracted_Ring:
	move.l	#$1A46C,$C(a0)	; $01A320
	move.w	#$A6BC,$A(a0)	; $01A328
	move.b	#$4,$4(a0)	; $01A32E
	move.w	#$100,$8(a0)	; $01A334
	move.b	#$47,$28(a0)	; $01A33A
	move.b	#$8,$7(a0)	; $01A340
	move.b	#$8,$6(a0)	; $01A346
	move.b	#$8,$1E(a0)	; $01A34C
	move.b	#$8,$1F(a0)	; $01A352
	move.l	#loc_01A35E,(a0)	; $01A358
loc_01A35E:
	tst.b	$5(a0)	; $01A35E
	bne.s	AttractedRing_GiveRing	; $01A362
	bsr.w	AttractedRing_Move	; $01A364
	btst	#$5,($FFFFB02B).w	; $01A368
	bne.s	Obj_Attracted_RingAnimate	; $01A36E
	move.l	#Obj_Bouncing_Ring,(a0)	; $01A370
	move.b	#$2,$5(a0)	; $01A376
	move.b	#$FF,(RING_SPILL_ANIM_COUNTER).w	; $01A37C
Obj_Attracted_RingAnimate:
	subq.b	#1,$24(a0)	; $01A382
	bpl.s	loc_01A398	; $01A386
	move.b	#$3,$24(a0)	; $01A388
	addq.b	#1,$22(a0)	; $01A38E
	andi.b	#$3,$22(a0)	; $01A392
loc_01A398:
	move.w	$10(a0),d0	; $01A398
	andi.w	#$FF80,d0	; $01A39C
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01A3A0
	cmpi.w	#$280,d0	; $01A3A4
	bhi.w	loc_01A3B6	; $01A3A8
	jsr	(Add_SpriteToCollisionResponseList).l	; $01A3AC
	bra.w	Draw_Sprite_01A5CE	; $01A3B2
loc_01A3B6:
	move.w	$48(a0),d0	; $01A3B6
	beq.s	loc_01A3C2	; $01A3BA
	movea.w	d0,a2	; $01A3BC
	bclr	#$7,(a2)	; $01A3BE
loc_01A3C2:
	move.w	(Data_000030).w,d0	; $01A3C2
	beq.s	loc_01A3CE	; $01A3C6
	movea.w	d0,a2	; $01A3C8
	move.w	#$0,(a2)	; $01A3CA
loc_01A3CE:
	bra.w	Delete_Current_Sprite_01A5BE	; $01A3CE
AttractedRing_GiveRing:
	move.b	#$0,$28(a0)	; $01A3D2
	move.w	#$80,$8(a0)	; $01A3D8
	subq.w	#1,(PERFECT_RINGS_LEFT).w	; $01A3DE
	bsr.w	GiveRing	; $01A3E2
	move.l	#loc_01A3F2,(a0)	; $01A3E6
	move.b	#$0,$5(a0)	; $01A3EC
loc_01A3F2:
	tst.b	$5(a0)	; $01A3F2
	bne.s	loc_01A406	; $01A3F6
	lea	(Ani_RingSparkle).l,a1	; $01A3F8
	bsr.w	Animate_Sprite_01A5E4	; $01A3FE
	bra.w	Draw_Sprite_01A5CE	; $01A402
loc_01A406:
	bra.w	Delete_Current_Sprite_01A5BE	; $01A406
AttractedRing_Move:
	move.w	#$30,d1	; $01A40A
	move.w	($FFFFB010).w,d0	; $01A40E
	cmp.w	$10(a0),d0	; $01A412
	bcc.s	AttractedRing_MoveRight	; $01A416
	neg.w	d1	; $01A418
	tst.w	$18(a0)	; $01A41A
	bmi.s	AttractedRing_ApplyMovementX	; $01A41E
	add.w	d1,d1	; $01A420
	add.w	d1,d1	; $01A422
	bra.s	AttractedRing_ApplyMovementX	; $01A424
AttractedRing_MoveRight:
	tst.w	$18(a0)	; $01A426
	bpl.s	AttractedRing_ApplyMovementX	; $01A42A
	add.w	d1,d1	; $01A42C
	add.w	d1,d1	; $01A42E
AttractedRing_ApplyMovementX:
	add.w	d1,$18(a0)	; $01A430
	move.w	#$30,d1	; $01A434
	move.w	($FFFFB014).w,d0	; $01A438
	cmp.w	$14(a0),d0	; $01A43C
	bcc.s	AttractedRing_MoveUp	; $01A440
	neg.w	d1	; $01A442
	tst.w	$1A(a0)	; $01A444
	bmi.s	AttractedRing_ApplyMovementY	; $01A448
	add.w	d1,d1	; $01A44A
	add.w	d1,d1	; $01A44C
	bra.s	AttractedRing_ApplyMovementY	; $01A44E
AttractedRing_MoveUp:
	tst.w	$1A(a0)	; $01A450
	bpl.s	AttractedRing_ApplyMovementY	; $01A454
	add.w	d1,d1	; $01A456
	add.w	d1,d1	; $01A458
AttractedRing_ApplyMovementY:
	add.w	d1,$1A(a0)	; $01A45A
	jmp	(MoveSprite2_01A5A4).l	; $01A45E
Ani_RingSparkle:
	dc.b $00,$02	; $01A464 data
byte_01A466:
	dc.b $05,$04,$05,$06,$07,$FC	; $01A466 data
Map_Ring:
	dc.b $00,$12,$00,$1A,$00,$22,$00,$2A,$00,$32,$00,$3A,$00,$42,$00,$4A	; $01A46C data
	dc.b $00,$52	; $01A47C data
word_01A47E:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $01A47E data
word_01A486:
	dc.b $00,$01,$F8,$05,$00,$04,$FF,$F8	; $01A486 data
word_01A48E:
	dc.b $00,$01,$F8,$01,$00,$08,$FF,$FC	; $01A48E data
word_01A496:
	dc.b $00,$01,$F8,$05,$08,$04,$FF,$F8	; $01A496 data
word_01A49E:
	dc.b $00,$01,$F8,$05,$00,$0A,$FF,$F8	; $01A49E data
word_01A4A6:
	dc.b $00,$01,$F8,$05,$18,$0A,$FF,$F8	; $01A4A6 data
word_01A4AE:
	dc.b $00,$01,$F8,$05,$08,$0A,$FF,$F8	; $01A4AE data
word_01A4B6:
	dc.b $00,$01,$F8,$05,$10,$0A,$FF,$F8	; $01A4B6 data
word_01A4BE:
	dc.b $00,$00	; $01A4BE data
Init_SpriteTable_01A4C0:
	clr.w	(SPRITEMASK_FLAG).w	; $01A4C0
	clr.l	(USE_NORMAL_SPRITE_TABLE).w	; $01A4C4
	tst.w	($FFFFFFD8).w	; $01A4C8
	beq.s	loc_01A4F0	; $01A4CC
	lea	(SPRITE_TABLE_BUFFER).w,a0	; $01A4CE
	bsr.s	Init_SpriteTable2_01A4F4	; $01A4D2
	bsr.s	Init_SpriteTable_2Player_01A50E	; $01A4D4
	lea	($FF7880).l,a0	; $01A4D6
	bsr.s	Init_SpriteTable2_01A4F4	; $01A4DC
	bsr.s	Init_SpriteTable_2Player_01A50E	; $01A4DE
	lea	($FF7B00).l,a0	; $01A4E0
	bsr.s	Init_SpriteTable2_01A4F4	; $01A4E6
	lea	($FF7D80).l,a0	; $01A4E8
	bra.s	Init_SpriteTable2_01A4F4	; $01A4EE
loc_01A4F0:
	lea	(SPRITE_TABLE_BUFFER).w,a0	; $01A4F0
Init_SpriteTable2_01A4F4:
	moveq	#$0,d0	; $01A4F4
	moveq	#$1,d1	; $01A4F6
	moveq	#$4F,d7	; $01A4F8
loc_01A4FA:
	move.w	d0,(a0)	; $01A4FA
	move.b	d1,$3(a0)	; $01A4FC
	addq.w	#1,d1	; $01A500
	addq.w	#8,a0	; $01A502
	dbf	d7,loc_01A4FA	; $01A504
	move.b	d0,-$5(a0)	; $01A508
	rts	; $01A50C
Init_SpriteTable_2Player_01A50E:
	lea	-$280(a0),a0	; $01A50E
	move.l	#$EB0301,(a0)+	; $01A512
	move.l	#$1,(a0)+	; $01A518
	move.l	#$EB0302,(a0)+	; $01A51E
	move.l	#$0,(a0)	; $01A524
	rts	; $01A52A
Process_Sprites_01A52C:
	tst.b	(TELEPORT_ACTIVE_FLAG).w	; $01A52C
	bne.s	locret_01A55E	; $01A530
	lea	(PLAYER_1).w,a0	; $01A532
	tst.w	($FFFFFFD8).w	; $01A536
	bne.s	loc_01A54C	; $01A53A
	cmpi.b	#$C,($FFFFB005).w	; $01A53C
	beq.s	loc_01A54C	; $01A542
	cmpi.b	#$6,($FFFFB005).w	; $01A544
	bcc.s	loc_01A560	; $01A54A
loc_01A54C:
	moveq	#$6D,d7	; $01A54C
sub_01A54E:
	move.l	(a0),d0	; $01A54E
	beq.s	loc_01A556	; $01A550
	movea.l	d0,a1	; $01A552
	jsr	(a1)	; $01A554
loc_01A556:
	lea	$4A(a0),a0	; $01A556
	dbf	d7,sub_01A54E	; $01A55A
locret_01A55E:
	rts	; $01A55E
loc_01A560:
	moveq	#$3,d7	; $01A560
	bsr.s	sub_01A54E	; $01A562
	moveq	#$59,d7	; $01A564
	bsr.s	sub_01A56C	; $01A566
	moveq	#$F,d7	; $01A568
	bra.s	sub_01A54E	; $01A56A
sub_01A56C:
	move.l	(a0),d0	; $01A56C
	beq.s	loc_01A57A	; $01A56E
	tst.b	$4(a0)	; $01A570
	bpl.s	loc_01A57A	; $01A574
	jsr	Draw_Sprite_01A5CE(pc)	; $01A576
loc_01A57A:
	lea	$4A(a0),a0	; $01A57A
	dbf	d7,sub_01A56C	; $01A57E
	rts	; $01A582
MoveSprite_01A584:
	move.w	$18(a0),d0	; $01A584
	ext.l	d0	; $01A588
	lsl.l	#8,d0	; $01A58A
	add.l	d0,$10(a0)	; $01A58C
	move.w	$1A(a0),d0	; $01A590
	addi.w	#$38,$1A(a0)	; $01A594
	ext.l	d0	; $01A59A
	lsl.l	#8,d0	; $01A59C
	add.l	d0,$14(a0)	; $01A59E
	rts	; $01A5A2
MoveSprite2_01A5A4:
	move.w	$18(a0),d0	; $01A5A4
	ext.l	d0	; $01A5A8
	lsl.l	#8,d0	; $01A5AA
	add.l	d0,$10(a0)	; $01A5AC
	move.w	$1A(a0),d0	; $01A5B0
	ext.l	d0	; $01A5B4
	lsl.l	#8,d0	; $01A5B6
	add.l	d0,$14(a0)	; $01A5B8
	rts	; $01A5BC
Delete_Current_Sprite_01A5BE:
	movea.l	a0,a1	; $01A5BE
Delete_Referenced_Sprite_01A5C0:
	moveq	#$11,d0	; $01A5C0
	moveq	#$0,d1	; $01A5C2
loc_01A5C4:
	move.l	d1,(a1)+	; $01A5C4
	dbf	d0,loc_01A5C4	; $01A5C6
	move.w	d1,(a1)+	; $01A5CA
	rts	; $01A5CC
Draw_Sprite_01A5CE:
	lea	(SPRITE_TABLE_INPUT).w,a1	; $01A5CE
	adda.w	$8(a0),a1	; $01A5D2
	cmpi.w	#$7E,(a1)	; $01A5D6
	bcc.s	locret_01A5E2	; $01A5DA
	addq.w	#2,(a1)	; $01A5DC
	adda.w	(a1),a1	; $01A5DE
	move.w	a0,(a1)	; $01A5E0
locret_01A5E2:
	rts	; $01A5E2
Animate_Sprite_01A5E4:
	moveq	#$0,d0	; $01A5E4
	move.b	$20(a0),d0	; $01A5E6
	cmp.b	$21(a0),d0	; $01A5EA
	beq.s	loc_01A5FC	; $01A5EE
	move.b	d0,$21(a0)	; $01A5F0
	clr.b	$23(a0)	; $01A5F4
	clr.b	$24(a0)	; $01A5F8
loc_01A5FC:
	subq.b	#1,$24(a0)	; $01A5FC
	bcc.s	locret_01A632	; $01A600
	add.w	d0,d0	; $01A602
	adda.w	$0(a1,d0.w),a1	; $01A604
	move.b	(a1),$24(a0)	; $01A608
	moveq	#$0,d1	; $01A60C
	move.b	$23(a0),d1	; $01A60E
	move.b	$1(a1,d1.w),d0	; $01A612
	bmi.s	loc_01A634	; $01A616
loc_01A618:
	move.b	d0,$22(a0)	; $01A618
	move.b	$2A(a0),d1	; $01A61C
	andi.b	#$3,d1	; $01A620
	andi.b	#$FC,$4(a0)	; $01A624
	or.b	d1,$4(a0)	; $01A62A
	addq.b	#1,$23(a0)	; $01A62E
locret_01A632:
	rts	; $01A632
loc_01A634:
	addq.b	#1,d0	; $01A634
	bne.s	loc_01A644	; $01A636
	move.b	#$0,$23(a0)	; $01A638
	move.b	$1(a1),d0	; $01A63E
	bra.s	loc_01A618	; $01A642
loc_01A644:
	addq.b	#1,d0	; $01A644
	bne.s	loc_01A658	; $01A646
	move.b	$2(a1,d1.w),d0	; $01A648
	sub.b	d0,$23(a0)	; $01A64C
	sub.b	d0,d1	; $01A650
	move.b	$1(a1,d1.w),d0	; $01A652
	bra.s	loc_01A618	; $01A656
loc_01A658:
	addq.b	#1,d0	; $01A658
	bne.s	loc_01A664	; $01A65A
	move.b	$2(a1,d1.w),$20(a0)	; $01A65C
	rts	; $01A662
loc_01A664:
	addq.b	#1,d0	; $01A664
	bne.s	loc_01A676	; $01A666
	addq.b	#2,$5(a0)	; $01A668
	clr.b	$24(a0)	; $01A66C
	addq.b	#1,$23(a0)	; $01A670
	rts	; $01A674
loc_01A676:
	addq.b	#1,d0	; $01A676
	bne.s	locret_01A682	; $01A678
	move.w	#$7F00,$10(a0)	; $01A67A
	rts	; $01A680
locret_01A682:
	rts	; $01A682
Animate_SpriteIrregularDelay_01A684:
	moveq	#$0,d0	; $01A684
	move.b	$20(a0),d0	; $01A686
	cmp.b	$21(a0),d0	; $01A68A
	beq.s	loc_01A69C	; $01A68E
	move.b	d0,$21(a0)	; $01A690
	clr.b	$23(a0)	; $01A694
	clr.b	$24(a0)	; $01A698
loc_01A69C:
	subq.b	#1,$24(a0)	; $01A69C
	bcc.s	locret_01A6D6	; $01A6A0
	add.w	d0,d0	; $01A6A2
	adda.w	$0(a1,d0.w),a1	; $01A6A4
	moveq	#$0,d1	; $01A6A8
	move.b	$23(a0),d1	; $01A6AA
	add.w	d1,d1	; $01A6AE
	move.b	$0(a1,d1.w),d0	; $01A6B0
	bmi.s	loc_01A6D8	; $01A6B4
loc_01A6B6:
	move.b	$1(a1,d1.w),$24(a0)	; $01A6B6
	move.b	d0,$22(a0)	; $01A6BC
	move.b	$2A(a0),d1	; $01A6C0
	andi.b	#$3,d1	; $01A6C4
	andi.b	#$FC,$4(a0)	; $01A6C8
	or.b	d1,$4(a0)	; $01A6CE
	addq.b	#1,$23(a0)	; $01A6D2
locret_01A6D6:
	rts	; $01A6D6
loc_01A6D8:
	addq.b	#1,d0	; $01A6D8
	bne.s	loc_01A6E6	; $01A6DA
	move.b	#$0,$23(a0)	; $01A6DC
	move.b	(a1),d0	; $01A6E2
	bra.s	loc_01A6B6	; $01A6E4
loc_01A6E6:
	addq.b	#1,d0	; $01A6E6
	bne.s	loc_01A6FC	; $01A6E8
	move.b	$1(a1,d1.w),d0	; $01A6EA
	sub.b	d0,$23(a0)	; $01A6EE
	add.w	d0,d0	; $01A6F2
	sub.b	d0,d1	; $01A6F4
	move.b	$0(a1,d1.w),d0	; $01A6F6
	bra.s	loc_01A6B6	; $01A6FA
loc_01A6FC:
	addq.b	#1,d0	; $01A6FC
	bne.s	loc_01A708	; $01A6FE
	move.b	$1(a1,d1.w),$20(a0)	; $01A700
	rts	; $01A706
loc_01A708:
	addq.b	#1,d0	; $01A708
	bne.s	locret_01A71A	; $01A70A
	addq.b	#2,$5(a0)	; $01A70C
	clr.b	$24(a0)	; $01A710
	addq.b	#1,$23(a0)	; $01A714
	rts	; $01A718
locret_01A71A:
	rts	; $01A71A
Render_Sprites_01A71C:
	tst.w	($FFFFFFD8).w	; $01A71C
	bne.w	Render_Sprites_CompetitionMode_01ABE4	; $01A720
	moveq	#$4F,d7	; $01A724
	moveq	#$0,d6	; $01A726
	lea	(SPRITE_TABLE_INPUT).w,a5	; $01A728
	lea	(CAMERA_X_POS_COPY).w,a3	; $01A72C
	lea	(SPRITE_TABLE_BUFFER).w,a6	; $01A730
	tst.b	(LEVEL_STARTED_FLAG).w	; $01A734
	beq.s	loc_01A746	; $01A738
	jsr	(Render_HUD_00E572).l	; $01A73A
	jsr	(Render_Rings).l	; $01A740
loc_01A746:
	tst.w	(a5)	; $01A746
	beq.w	Render_Sprites_NextLevel_01A7E2	; $01A748
	lea	$2(a5),a4	; $01A74C
loc_01A750:
	movea.w	(a4)+,a0	; $01A750
	andi.b	#$7F,$4(a0)	; $01A752
	move.b	$4(a0),d6	; $01A758
	move.w	$10(a0),d0	; $01A75C
	move.w	$14(a0),d1	; $01A760
	btst	#$6,d6	; $01A764
	bne.w	loc_01A848	; $01A768
	btst	#$2,d6	; $01A76C
	beq.s	loc_01A7AE	; $01A770
	moveq	#$0,d2	; $01A772
	move.b	$7(a0),d2	; $01A774
	sub.w	(a3),d0	; $01A778
	move.w	d0,d3	; $01A77A
	add.w	d2,d3	; $01A77C
	bmi.s	Render_Sprites_NextObj_01A7DC	; $01A77E
	move.w	d0,d3	; $01A780
	sub.w	d2,d3	; $01A782
	cmpi.w	#$140,d3	; $01A784
	bge.s	Render_Sprites_NextObj_01A7DC	; $01A788
	addi.w	#$80,d0	; $01A78A
	sub.w	$4(a3),d1	; $01A78E
	move.b	$6(a0),d2	; $01A792
	add.w	d2,d1	; $01A796
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01A798
	move.w	d2,d3	; $01A79C
	add.w	d2,d2	; $01A79E
	addi.w	#$E0,d2	; $01A7A0
	cmp.w	d2,d1	; $01A7A4
	bcc.s	Render_Sprites_NextObj_01A7DC	; $01A7A6
	addi.w	#$80,d1	; $01A7A8
	sub.w	d3,d1	; $01A7AC
loc_01A7AE:
	ori.b	#$80,$4(a0)	; $01A7AE
	tst.w	d7	; $01A7B4
	bmi.s	Render_Sprites_NextObj_01A7DC	; $01A7B6
	movea.l	$C(a0),a1	; $01A7B8
	moveq	#$0,d4	; $01A7BC
	btst	#$5,d6	; $01A7BE
	bne.s	loc_01A7D4	; $01A7C2
	move.b	$22(a0),d4	; $01A7C4
	add.w	d4,d4	; $01A7C8
	adda.w	$0(a1,d4.w),a1	; $01A7CA
	move.w	(a1)+,d4	; $01A7CE
	subq.w	#1,d4	; $01A7D0
	bmi.s	Render_Sprites_NextObj_01A7DC	; $01A7D2
loc_01A7D4:
	move.w	$A(a0),d5	; $01A7D4
	jsr	sub_01A95C(pc)	; $01A7D8
Render_Sprites_NextObj_01A7DC:
	subq.w	#2,(a5)	; $01A7DC
	bne.w	loc_01A750	; $01A7DE
Render_Sprites_NextLevel_01A7E2:
	cmpa.l	#$FFFFAC00,a5	; $01A7E2
	bne.s	loc_01A7F8	; $01A7E8
	cmpi.w	#$900,(CURRENT_ZONE).w	; $01A7EA
	bne.s	loc_01A7F8	; $01A7F0
	jsr	(sub_01C2A6).l	; $01A7F2
loc_01A7F8:
	lea	$80(a5),a5	; $01A7F8
	cmpa.l	#$FFFFB000,a5	; $01A7FC
	bcs.w	loc_01A746	; $01A802
	move.w	d7,d6	; $01A806
	bmi.s	loc_01A814	; $01A808
	moveq	#$0,d0	; $01A80A
loc_01A80C:
	move.w	d0,(a6)	; $01A80C
	addq.w	#8,a6	; $01A80E
	dbf	d7,loc_01A80C	; $01A810
loc_01A814:
	subi.w	#$4F,d6	; $01A814
	neg.w	d6	; $01A818
	move.b	d6,(SPRITES_DRAWN).w	; $01A81A
	tst.w	(SPRITEMASK_FLAG).w	; $01A81E
	beq.s	locret_01A846	; $01A822
	clr.w	(SPRITEMASK_FLAG).w	; $01A824
	lea	($FFFFF7FC).w,a0	; $01A828
	move.w	#$7C0,d0	; $01A82C
	moveq	#$4F,d1	; $01A830
loc_01A832:
	addq.w	#8,a0	; $01A832
	cmp.w	(a0),d0	; $01A834
	dbeq	d1,loc_01A832	; $01A836
	bne.s	locret_01A846	; $01A83A
	move.w	#$1,$2(a0)	; $01A83C
	clr.w	$A(a0)	; $01A842
locret_01A846:
	rts	; $01A846
loc_01A848:
	btst	#$2,d6	; $01A848
	bne.s	loc_01A892	; $01A84C
	moveq	#$0,d2	; $01A84E
	move.b	$7(a0),d2	; $01A850
	subi.w	#$80,d0	; $01A854
	move.w	d0,d3	; $01A858
	add.w	d2,d3	; $01A85A
	bmi.w	Render_Sprites_NextObj_01A7DC	; $01A85C
	move.w	d0,d3	; $01A860
	sub.w	d2,d3	; $01A862
	cmpi.w	#$140,d3	; $01A864
	bge.w	Render_Sprites_NextObj_01A7DC	; $01A868
	addi.w	#$80,d0	; $01A86C
	move.b	$6(a0),d2	; $01A870
	subi.w	#$80,d1	; $01A874
	move.w	d1,d3	; $01A878
	add.w	d2,d3	; $01A87A
	bmi.w	Render_Sprites_NextObj_01A7DC	; $01A87C
	move.w	d1,d3	; $01A880
	sub.w	d2,d3	; $01A882
	cmpi.w	#$E0,d3	; $01A884
	bge.w	Render_Sprites_NextObj_01A7DC	; $01A888
	addi.w	#$80,d1	; $01A88C
	bra.s	loc_01A8D4	; $01A890
loc_01A892:
	moveq	#$0,d2	; $01A892
	move.b	$7(a0),d2	; $01A894
	sub.w	(a3),d0	; $01A898
	move.w	d0,d3	; $01A89A
	add.w	d2,d3	; $01A89C
	bmi.w	Render_Sprites_NextObj_01A7DC	; $01A89E
	move.w	d0,d3	; $01A8A2
	sub.w	d2,d3	; $01A8A4
	cmpi.w	#$140,d3	; $01A8A6
	bge.w	Render_Sprites_NextObj_01A7DC	; $01A8AA
	addi.w	#$80,d0	; $01A8AE
	sub.w	$4(a3),d1	; $01A8B2
	move.b	$6(a0),d2	; $01A8B6
	add.w	d2,d1	; $01A8BA
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01A8BC
	move.w	d2,d3	; $01A8C0
	add.w	d2,d2	; $01A8C2
	addi.w	#$E0,d2	; $01A8C4
	cmp.w	d2,d1	; $01A8C8
	bcc.w	Render_Sprites_NextObj_01A7DC	; $01A8CA
	addi.w	#$80,d1	; $01A8CE
	sub.w	d3,d1	; $01A8D2
loc_01A8D4:
	ori.b	#$80,$4(a0)	; $01A8D4
	tst.w	d7	; $01A8DA
	bmi.w	Render_Sprites_NextObj_01A7DC	; $01A8DC
	move.w	$A(a0),d5	; $01A8E0
	movea.l	$C(a0),a2	; $01A8E4
	moveq	#$0,d4	; $01A8E8
	move.b	$22(a0),d4	; $01A8EA
	beq.s	loc_01A90C	; $01A8EE
	add.w	d4,d4	; $01A8F0
	lea	(a2),a1	; $01A8F2
	adda.w	$0(a1,d4.w),a1	; $01A8F4
	move.w	(a1)+,d4	; $01A8F8
	subq.w	#1,d4	; $01A8FA
	bmi.s	loc_01A90C	; $01A8FC
	move.w	d6,d3	; $01A8FE
	jsr	sub_01AA60(pc)	; $01A900
	move.w	d3,d6	; $01A904
	tst.w	d7	; $01A906
	bmi.w	Render_Sprites_NextObj_01A7DC	; $01A908
loc_01A90C:
	move.w	$16(a0),d3	; $01A90C
	subq.w	#1,d3	; $01A910
	bcs.w	Render_Sprites_NextObj_01A7DC	; $01A912
	lea	$18(a0),a0	; $01A916
loc_01A91A:
	move.w	(a0)+,d0	; $01A91A
	move.w	(a0)+,d1	; $01A91C
	btst	#$2,d6	; $01A91E
	beq.s	loc_01A936	; $01A922
	sub.w	(a3),d0	; $01A924
	addi.w	#$80,d0	; $01A926
	sub.w	$4(a3),d1	; $01A92A
	addi.w	#$80,d1	; $01A92E
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01A932
loc_01A936:
	addq.w	#1,a0	; $01A936
	moveq	#$0,d4	; $01A938
	move.b	(a0)+,d4	; $01A93A
	add.w	d4,d4	; $01A93C
	lea	(a2),a1	; $01A93E
	adda.w	$0(a1,d4.w),a1	; $01A940
	move.w	(a1)+,d4	; $01A944
	subq.w	#1,d4	; $01A946
	bmi.s	loc_01A952	; $01A948
	move.w	d6,-(a7)	; $01A94A
	jsr	sub_01AA60(pc)	; $01A94C
	move.w	(a7)+,d6	; $01A950
loc_01A952:
	tst.w	d7	; $01A952
	dbmi	d3,loc_01A91A	; $01A954
	bra.w	Render_Sprites_NextObj_01A7DC	; $01A958
sub_01A95C:
	lsr.b	#1,d6	; $01A95C
	bcs.s	loc_01A98E	; $01A95E
	lsr.b	#1,d6	; $01A960
	bcs.w	loc_01AA28	; $01A962
loc_01A966:
	move.b	(a1)+,d2	; $01A966
	ext.w	d2	; $01A968
	add.w	d1,d2	; $01A96A
	move.w	d2,(a6)+	; $01A96C
	move.b	(a1)+,(a6)+	; $01A96E
	addq.w	#1,a6	; $01A970
	move.w	(a1)+,d2	; $01A972
	add.w	d5,d2	; $01A974
	move.w	d2,(a6)+	; $01A976
	move.w	(a1)+,d2	; $01A978
	add.w	d0,d2	; $01A97A
	andi.w	#$1FF,d2	; $01A97C
	bne.s	loc_01A984	; $01A980
	addq.w	#1,d2	; $01A982
loc_01A984:
	move.w	d2,(a6)+	; $01A984
	subq.w	#1,d7	; $01A986
	dbmi	d4,loc_01A966	; $01A988
	rts	; $01A98C
loc_01A98E:
	lsr.b	#1,d6	; $01A98E
	bcs.s	loc_01A9D8	; $01A990
loc_01A992:
	move.b	(a1)+,d2	; $01A992
	ext.w	d2	; $01A994
	add.w	d1,d2	; $01A996
	move.w	d2,(a6)+	; $01A998
	move.b	(a1)+,d6	; $01A99A
	move.b	d6,(a6)+	; $01A99C
	addq.w	#1,a6	; $01A99E
	move.w	(a1)+,d2	; $01A9A0
	add.w	d5,d2	; $01A9A2
	eori.w	#$800,d2	; $01A9A4
	move.w	d2,(a6)+	; $01A9A8
	move.w	(a1)+,d2	; $01A9AA
	neg.w	d2	; $01A9AC
	move.b	byte_01A9C8(pc,d6.w),d6	; $01A9AE
	sub.w	d6,d2	; $01A9B2
	add.w	d0,d2	; $01A9B4
	andi.w	#$1FF,d2	; $01A9B6
	bne.s	loc_01A9BE	; $01A9BA
	addq.w	#1,d2	; $01A9BC
loc_01A9BE:
	move.w	d2,(a6)+	; $01A9BE
	subq.w	#1,d7	; $01A9C0
	dbmi	d4,loc_01A992	; $01A9C2
	rts	; $01A9C6
byte_01A9C8:
	dc.b $08,$08,$08,$08,$10,$10,$10,$10,$18,$18,$18,$18,$20,$20,$20,$20	; $01A9C8 data
loc_01A9D8:
	move.b	(a1)+,d2	; $01A9D8
	ext.w	d2	; $01A9DA
	neg.w	d2	; $01A9DC
	move.b	(a1),d6	; $01A9DE
	move.b	byte_01AA18(pc,d6.w),d6	; $01A9E0
	sub.w	d6,d2	; $01A9E4
	add.w	d1,d2	; $01A9E6
	move.w	d2,(a6)+	; $01A9E8
	move.b	(a1)+,d6	; $01A9EA
	move.b	d6,(a6)+	; $01A9EC
	addq.w	#1,a6	; $01A9EE
	move.w	(a1)+,d2	; $01A9F0
	add.w	d5,d2	; $01A9F2
	eori.w	#$1800,d2	; $01A9F4
	move.w	d2,(a6)+	; $01A9F8
	move.w	(a1)+,d2	; $01A9FA
	neg.w	d2	; $01A9FC
	move.b	byte_01A9C8(pc,d6.w),d6	; $01A9FE
	sub.w	d6,d2	; $01AA02
	add.w	d0,d2	; $01AA04
	andi.w	#$1FF,d2	; $01AA06
	bne.s	loc_01AA0E	; $01AA0A
	addq.w	#1,d2	; $01AA0C
loc_01AA0E:
	move.w	d2,(a6)+	; $01AA0E
	subq.w	#1,d7	; $01AA10
	dbmi	d4,loc_01A9D8	; $01AA12
	rts	; $01AA16
byte_01AA18:
	dc.b $08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20	; $01AA18 data
loc_01AA28:
	move.b	(a1)+,d2	; $01AA28
	ext.w	d2	; $01AA2A
	neg.w	d2	; $01AA2C
	move.b	(a1)+,d6	; $01AA2E
	move.b	d6,$2(a6)	; $01AA30
	move.b	byte_01AA18(pc,d6.w),d6	; $01AA34
	sub.w	d6,d2	; $01AA38
	add.w	d1,d2	; $01AA3A
	move.w	d2,(a6)+	; $01AA3C
	addq.w	#2,a6	; $01AA3E
	move.w	(a1)+,d2	; $01AA40
	add.w	d5,d2	; $01AA42
	eori.w	#$1000,d2	; $01AA44
	move.w	d2,(a6)+	; $01AA48
	move.w	(a1)+,d2	; $01AA4A
	add.w	d0,d2	; $01AA4C
	andi.w	#$1FF,d2	; $01AA4E
	bne.s	loc_01AA56	; $01AA52
	addq.w	#1,d2	; $01AA54
loc_01AA56:
	move.w	d2,(a6)+	; $01AA56
	subq.w	#1,d7	; $01AA58
	dbmi	d4,loc_01AA28	; $01AA5A
	rts	; $01AA5E
sub_01AA60:
	lsr.b	#1,d6	; $01AA60
	bcs.s	loc_01AAB2	; $01AA62
	lsr.b	#1,d6	; $01AA64
	bcs.w	loc_01AB8C	; $01AA66
loc_01AA6A:
	move.b	(a1)+,d2	; $01AA6A
	ext.w	d2	; $01AA6C
	add.w	d1,d2	; $01AA6E
	cmpi.w	#$60,d2	; $01AA70
	bls.s	loc_01AAAA	; $01AA74
	cmpi.w	#$160,d2	; $01AA76
	bcc.s	loc_01AAAA	; $01AA7A
	move.w	d2,(a6)+	; $01AA7C
	move.b	(a1)+,(a6)+	; $01AA7E
	addq.w	#1,a6	; $01AA80
	move.w	(a1)+,d2	; $01AA82
	add.w	d5,d2	; $01AA84
	move.w	d2,(a6)+	; $01AA86
	move.w	(a1)+,d2	; $01AA88
	add.w	d0,d2	; $01AA8A
	cmpi.w	#$60,d2	; $01AA8C
	bls.s	loc_01AAA2	; $01AA90
	cmpi.w	#$1C0,d2	; $01AA92
	bcc.s	loc_01AAA2	; $01AA96
	move.w	d2,(a6)+	; $01AA98
	subq.w	#1,d7	; $01AA9A
	dbmi	d4,loc_01AA6A	; $01AA9C
	rts	; $01AAA0
loc_01AAA2:
	subq.w	#6,a6	; $01AAA2
	dbf	d4,loc_01AA6A	; $01AAA4
	rts	; $01AAA8
loc_01AAAA:
	addq.w	#5,a1	; $01AAAA
	dbf	d4,loc_01AA6A	; $01AAAC
	rts	; $01AAB0
loc_01AAB2:
	lsr.b	#1,d6	; $01AAB2
	bcs.s	loc_01AB1C	; $01AAB4
loc_01AAB6:
	move.b	(a1)+,d2	; $01AAB6
	ext.w	d2	; $01AAB8
	add.w	d1,d2	; $01AABA
	cmpi.w	#$60,d2	; $01AABC
	bls.s	loc_01AB04	; $01AAC0
	cmpi.w	#$160,d2	; $01AAC2
	bcc.s	loc_01AB04	; $01AAC6
	move.w	d2,(a6)+	; $01AAC8
	move.b	(a1)+,d6	; $01AACA
	move.b	d6,(a6)+	; $01AACC
	addq.w	#1,a6	; $01AACE
	move.w	(a1)+,d2	; $01AAD0
	add.w	d5,d2	; $01AAD2
	eori.w	#$800,d2	; $01AAD4
	move.w	d2,(a6)+	; $01AAD8
	move.w	(a1)+,d2	; $01AADA
	neg.w	d2	; $01AADC
	move.b	byte_01AB0C(pc,d6.w),d6	; $01AADE
	sub.w	d6,d2	; $01AAE2
	add.w	d0,d2	; $01AAE4
	cmpi.w	#$60,d2	; $01AAE6
	bls.s	loc_01AAFC	; $01AAEA
	cmpi.w	#$1C0,d2	; $01AAEC
	bcc.s	loc_01AAFC	; $01AAF0
	move.w	d2,(a6)+	; $01AAF2
	subq.w	#1,d7	; $01AAF4
	dbmi	d4,loc_01AAB6	; $01AAF6
	rts	; $01AAFA
loc_01AAFC:
	subq.w	#6,a6	; $01AAFC
	dbf	d4,loc_01AAB6	; $01AAFE
	rts	; $01AB02
loc_01AB04:
	addq.w	#5,a1	; $01AB04
	dbf	d4,loc_01AAB6	; $01AB06
	rts	; $01AB0A
byte_01AB0C:
	dc.b $08,$08,$08,$08,$10,$10,$10,$10,$18,$18,$18,$18,$20,$20,$20,$20	; $01AB0C data
loc_01AB1C:
	move.b	(a1)+,d2	; $01AB1C
	ext.w	d2	; $01AB1E
	neg.w	d2	; $01AB20
	move.b	(a1),d6	; $01AB22
	move.b	byte_01AB7C(pc,d6.w),d6	; $01AB24
	sub.w	d6,d2	; $01AB28
	add.w	d1,d2	; $01AB2A
	cmpi.w	#$60,d2	; $01AB2C
	bls.s	loc_01AB74	; $01AB30
	cmpi.w	#$160,d2	; $01AB32
	bcc.s	loc_01AB74	; $01AB36
	move.w	d2,(a6)+	; $01AB38
	move.b	(a1)+,d6	; $01AB3A
	move.b	d6,(a6)+	; $01AB3C
	addq.w	#1,a6	; $01AB3E
	move.w	(a1)+,d2	; $01AB40
	add.w	d5,d2	; $01AB42
	eori.w	#$1800,d2	; $01AB44
	move.w	d2,(a6)+	; $01AB48
	move.w	(a1)+,d2	; $01AB4A
	neg.w	d2	; $01AB4C
	move.b	byte_01AB0C(pc,d6.w),d6	; $01AB4E
	sub.w	d6,d2	; $01AB52
	add.w	d0,d2	; $01AB54
	cmpi.w	#$60,d2	; $01AB56
	bls.s	loc_01AB6C	; $01AB5A
	cmpi.w	#$1C0,d2	; $01AB5C
	bcc.s	loc_01AB6C	; $01AB60
	move.w	d2,(a6)+	; $01AB62
	subq.w	#1,d7	; $01AB64
	dbmi	d4,loc_01AB1C	; $01AB66
	rts	; $01AB6A
loc_01AB6C:
	subq.w	#6,a6	; $01AB6C
	dbf	d4,loc_01AB1C	; $01AB6E
	rts	; $01AB72
loc_01AB74:
	addq.w	#5,a1	; $01AB74
	dbf	d4,loc_01AB1C	; $01AB76
	rts	; $01AB7A
byte_01AB7C:
	dc.b $08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20	; $01AB7C data
loc_01AB8C:
	move.b	(a1)+,d2	; $01AB8C
	ext.w	d2	; $01AB8E
	neg.w	d2	; $01AB90
	move.b	(a1)+,d6	; $01AB92
	move.b	d6,$2(a6)	; $01AB94
	move.b	byte_01AB7C(pc,d6.w),d6	; $01AB98
	sub.w	d6,d2	; $01AB9C
	add.w	d1,d2	; $01AB9E
	cmpi.w	#$60,d2	; $01ABA0
	bls.s	loc_01ABDC	; $01ABA4
	cmpi.w	#$160,d2	; $01ABA6
	bcc.s	loc_01ABDC	; $01ABAA
	move.w	d2,(a6)+	; $01ABAC
	addq.w	#2,a6	; $01ABAE
	move.w	(a1)+,d2	; $01ABB0
	add.w	d5,d2	; $01ABB2
	eori.w	#$1000,d2	; $01ABB4
	move.w	d2,(a6)+	; $01ABB8
	move.w	(a1)+,d2	; $01ABBA
	add.w	d0,d2	; $01ABBC
	cmpi.w	#$60,d2	; $01ABBE
	bls.s	loc_01ABD4	; $01ABC2
	cmpi.w	#$1C0,d2	; $01ABC4
	bcc.s	loc_01ABD4	; $01ABC8
	move.w	d2,(a6)+	; $01ABCA
	subq.w	#1,d7	; $01ABCC
	dbmi	d4,loc_01AB8C	; $01ABCE
	rts	; $01ABD2
loc_01ABD4:
	subq.w	#6,a6	; $01ABD4
	dbf	d4,loc_01AB8C	; $01ABD6
	rts	; $01ABDA
loc_01ABDC:
	addq.w	#4,a1	; $01ABDC
	dbf	d4,loc_01AB8C	; $01ABDE
	rts	; $01ABE2
Render_Sprites_CompetitionMode_01ABE4:
	moveq	#$4D,d7	; $01ABE4
	moveq	#$0,d6	; $01ABE6
	lea	(SPRITE_TABLE_INPUT).w,a5	; $01ABE8
	lea	(CAMERA_X_POS_COPY).w,a3	; $01ABEC
	lea	($FFFFF810).w,a6	; $01ABF0
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $01ABF4
	beq.s	loc_01AC00	; $01ABF8
	lea	($FF7890).l,a6	; $01ABFA
loc_01AC00:
	tst.b	(LEVEL_STARTED_FLAG).w	; $01AC00
	beq.s	loc_01AC0C	; $01AC04
	jsr	(Render_HUD_P1_00E56A).l	; $01AC06
loc_01AC0C:
	move.b	$1(a5),(a5)	; $01AC0C
	beq.w	loc_01ACB8	; $01AC10
	lea	$2(a5),a4	; $01AC14
loc_01AC18:
	movea.w	(a4)+,a0	; $01AC18
	andi.b	#$7F,$4(a0)	; $01AC1A
	move.b	$4(a0),d6	; $01AC20
	btst	#$4,d6	; $01AC24
	bne.w	loc_01ACB2	; $01AC28
	move.w	$10(a0),d0	; $01AC2C
	move.w	$14(a0),d1	; $01AC30
	btst	#$6,d6	; $01AC34
	bne.w	loc_01ADDC	; $01AC38
	btst	#$2,d6	; $01AC3C
	beq.s	loc_01AC84	; $01AC40
	moveq	#$0,d2	; $01AC42
	sub.w	(a3),d0	; $01AC44
	move.b	$7(a0),d2	; $01AC46
	add.w	d2,d0	; $01AC4A
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01AC4C
	move.w	d2,d3	; $01AC50
	add.w	d2,d2	; $01AC52
	addi.w	#$140,d2	; $01AC54
	cmp.w	d2,d0	; $01AC58
	bcc.s	loc_01ACB2	; $01AC5A
	addi.w	#$80,d0	; $01AC5C
	sub.w	d3,d0	; $01AC60
	moveq	#$0,d2	; $01AC62
	sub.w	$4(a3),d1	; $01AC64
	move.b	$6(a0),d2	; $01AC68
	add.w	d2,d1	; $01AC6C
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AC6E
	move.w	d2,d3	; $01AC72
	add.w	d2,d2	; $01AC74
	addi.w	#$70,d2	; $01AC76
	cmp.w	d2,d1	; $01AC7A
	bcc.s	loc_01ACB2	; $01AC7C
	addi.w	#$80,d1	; $01AC7E
	sub.w	d3,d1	; $01AC82
loc_01AC84:
	ori.b	#$80,$4(a0)	; $01AC84
	tst.w	d7	; $01AC8A
	bmi.s	loc_01ACB2	; $01AC8C
	movea.l	$C(a0),a1	; $01AC8E
	moveq	#$0,d4	; $01AC92
	btst	#$5,d6	; $01AC94
	bne.s	loc_01ACAA	; $01AC98
	move.b	$22(a0),d4	; $01AC9A
	add.w	d4,d4	; $01AC9E
	adda.w	$0(a1,d4.w),a1	; $01ACA0
	move.w	(a1)+,d4	; $01ACA4
	subq.w	#1,d4	; $01ACA6
	bmi.s	loc_01ACB2	; $01ACA8
loc_01ACAA:
	move.w	$A(a0),d5	; $01ACAA
	jsr	sub_01A95C(pc)	; $01ACAE
loc_01ACB2:
	subq.b	#2,(a5)	; $01ACB2
	bne.w	loc_01AC18	; $01ACB4
loc_01ACB8:
	lea	$80(a5),a5	; $01ACB8
	cmpa.l	#$FFFFB000,a5	; $01ACBC
	bcs.w	loc_01AC0C	; $01ACC2
	tst.w	d7	; $01ACC6
	bmi.s	loc_01ACD4	; $01ACC8
	moveq	#$0,d0	; $01ACCA
loc_01ACCC:
	move.w	d0,(a6)	; $01ACCC
	addq.w	#8,a6	; $01ACCE
	dbf	d7,loc_01ACCC	; $01ACD0
loc_01ACD4:
	move.l	($FFFFAD02).w,d0	; $01ACD4
	cmpi.l	#$B000B04A,d0	; $01ACD8
	bne.s	loc_01ACE6	; $01ACDE
	swap	d0	; $01ACE0
	move.l	d0,($FFFFAD02).w	; $01ACE2
loc_01ACE6:
	moveq	#$4F,d7	; $01ACE6
	lea	(SPRITE_TABLE_INPUT).w,a5	; $01ACE8
	lea	(CAMERA_X_POS_P2_COPY).w,a3	; $01ACEC
	lea	($FF7B00).l,a6	; $01ACF0
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $01ACF6
	beq.s	loc_01AD02	; $01ACFA
	lea	($FF7D80).l,a6	; $01ACFC
loc_01AD02:
	tst.b	(LEVEL_STARTED_FLAG).w	; $01AD02
	beq.s	loc_01AD0E	; $01AD06
	jsr	(Render_HUD_P2_00E5DA).l	; $01AD08
loc_01AD0E:
	tst.b	$1(a5)	; $01AD0E
	beq.w	loc_01ADBA	; $01AD12
	lea	$2(a5),a4	; $01AD16
loc_01AD1A:
	movea.w	(a4)+,a0	; $01AD1A
	move.b	$4(a0),d6	; $01AD1C
	btst	#$3,d6	; $01AD20
	bne.w	loc_01ADB2	; $01AD24
	move.w	$10(a0),d0	; $01AD28
	move.w	$14(a0),d1	; $01AD2C
	btst	#$6,d6	; $01AD30
	bne.w	loc_01AEA8	; $01AD34
	btst	#$2,d6	; $01AD38
	beq.s	loc_01AD80	; $01AD3C
	moveq	#$0,d2	; $01AD3E
	sub.w	(a3),d0	; $01AD40
	move.b	$7(a0),d2	; $01AD42
	add.w	d2,d0	; $01AD46
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01AD48
	move.w	d2,d3	; $01AD4C
	add.w	d2,d2	; $01AD4E
	addi.w	#$140,d2	; $01AD50
	cmp.w	d2,d0	; $01AD54
	bcc.s	loc_01ADB2	; $01AD56
	addi.w	#$80,d0	; $01AD58
	sub.w	d3,d0	; $01AD5C
	moveq	#$0,d2	; $01AD5E
	sub.w	$4(a3),d1	; $01AD60
	move.b	$6(a0),d2	; $01AD64
	add.w	d2,d1	; $01AD68
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AD6A
	move.w	d2,d3	; $01AD6E
	add.w	d2,d2	; $01AD70
	addi.w	#$70,d2	; $01AD72
	cmp.w	d2,d1	; $01AD76
	bcc.s	loc_01ADB2	; $01AD78
	addi.w	#$80,d1	; $01AD7A
	sub.w	d3,d1	; $01AD7E
loc_01AD80:
	addi.w	#$70,d1	; $01AD80
	ori.b	#$80,$4(a0)	; $01AD84
	tst.w	d7	; $01AD8A
	bmi.s	loc_01ADB2	; $01AD8C
	movea.l	$C(a0),a1	; $01AD8E
	moveq	#$0,d4	; $01AD92
	btst	#$5,d6	; $01AD94
	bne.s	loc_01ADAA	; $01AD98
	move.b	$22(a0),d4	; $01AD9A
	add.w	d4,d4	; $01AD9E
	adda.w	$0(a1,d4.w),a1	; $01ADA0
	move.w	(a1)+,d4	; $01ADA4
	subq.w	#1,d4	; $01ADA6
	bmi.s	loc_01ADB2	; $01ADA8
loc_01ADAA:
	move.w	$A(a0),d5	; $01ADAA
	jsr	sub_01A95C(pc)	; $01ADAE
loc_01ADB2:
	subq.b	#2,$1(a5)	; $01ADB2
	bne.w	loc_01AD1A	; $01ADB6
loc_01ADBA:
	lea	$80(a5),a5	; $01ADBA
	cmpa.l	#$FFFFB000,a5	; $01ADBE
	bcs.w	loc_01AD0E	; $01ADC4
	tst.w	d7	; $01ADC8
	bmi.s	loc_01ADD6	; $01ADCA
	moveq	#$0,d0	; $01ADCC
loc_01ADCE:
	move.w	d0,(a6)	; $01ADCE
	addq.w	#8,a6	; $01ADD0
	dbf	d7,loc_01ADCE	; $01ADD2
loc_01ADD6:
	st	(SWITCH_SPRITE_TABLE).w	; $01ADD6
	rts	; $01ADDA
loc_01ADDC:
	moveq	#$0,d2	; $01ADDC
	sub.w	(a3),d0	; $01ADDE
	move.b	$7(a0),d2	; $01ADE0
	add.w	d2,d0	; $01ADE4
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01ADE6
	move.w	d2,d3	; $01ADEA
	add.w	d2,d2	; $01ADEC
	addi.w	#$140,d2	; $01ADEE
	cmp.w	d2,d0	; $01ADF2
	bcc.w	loc_01ACB2	; $01ADF4
	addi.w	#$80,d0	; $01ADF8
	sub.w	d3,d0	; $01ADFC
	moveq	#$0,d2	; $01ADFE
	sub.w	$4(a3),d1	; $01AE00
	move.b	$6(a0),d2	; $01AE04
	add.w	d2,d1	; $01AE08
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AE0A
	move.w	d2,d3	; $01AE0E
	add.w	d2,d2	; $01AE10
	addi.w	#$70,d2	; $01AE12
	cmp.w	d2,d1	; $01AE16
	bcc.w	loc_01ACB2	; $01AE18
	addi.w	#$80,d1	; $01AE1C
	sub.w	d3,d1	; $01AE20
	ori.b	#$80,$4(a0)	; $01AE22
	tst.w	d7	; $01AE28
	bmi.w	loc_01ACB2	; $01AE2A
	move.w	$A(a0),d5	; $01AE2E
	movea.l	$C(a0),a2	; $01AE32
	moveq	#$0,d4	; $01AE36
	move.b	$22(a0),d4	; $01AE38
	beq.s	loc_01AE5A	; $01AE3C
	add.w	d4,d4	; $01AE3E
	lea	(a2),a1	; $01AE40
	adda.w	$0(a1,d4.w),a1	; $01AE42
	move.w	(a1)+,d4	; $01AE46
	subq.w	#1,d4	; $01AE48
	bmi.s	loc_01AE5A	; $01AE4A
	move.w	d6,d3	; $01AE4C
	jsr	sub_01AA60(pc)	; $01AE4E
	move.w	d3,d6	; $01AE52
	tst.w	d7	; $01AE54
	bmi.w	loc_01ACB2	; $01AE56
loc_01AE5A:
	move.w	$16(a0),d3	; $01AE5A
	subq.w	#1,d3	; $01AE5E
	bcs.w	loc_01ACB2	; $01AE60
	lea	$18(a0),a0	; $01AE64
loc_01AE68:
	move.w	(a0)+,d0	; $01AE68
	sub.w	(a3),d0	; $01AE6A
	addi.w	#$80,d0	; $01AE6C
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01AE70
	move.w	(a0)+,d1	; $01AE74
	sub.w	$4(a3),d1	; $01AE76
	addi.w	#$80,d1	; $01AE7A
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AE7E
	addq.w	#1,a0	; $01AE82
	moveq	#$0,d4	; $01AE84
	move.b	(a0)+,d4	; $01AE86
	add.w	d4,d4	; $01AE88
	lea	(a2),a1	; $01AE8A
	adda.w	$0(a1,d4.w),a1	; $01AE8C
	move.w	(a1)+,d4	; $01AE90
	subq.w	#1,d4	; $01AE92
	bmi.s	loc_01AE9E	; $01AE94
	move.w	d6,-(a7)	; $01AE96
	jsr	sub_01AA60(pc)	; $01AE98
	move.w	(a7)+,d6	; $01AE9C
loc_01AE9E:
	tst.w	d7	; $01AE9E
	dbmi	d3,loc_01AE68	; $01AEA0
	bra.w	loc_01ACB2	; $01AEA4
loc_01AEA8:
	moveq	#$0,d2	; $01AEA8
	sub.w	(a3),d0	; $01AEAA
	move.b	$7(a0),d2	; $01AEAC
	add.w	d2,d0	; $01AEB0
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01AEB2
	move.w	d2,d3	; $01AEB6
	add.w	d2,d2	; $01AEB8
	addi.w	#$140,d2	; $01AEBA
	cmp.w	d2,d0	; $01AEBE
	bcc.w	loc_01ADB2	; $01AEC0
	addi.w	#$80,d0	; $01AEC4
	sub.w	d3,d0	; $01AEC8
	moveq	#$0,d2	; $01AECA
	sub.w	$4(a3),d1	; $01AECC
	move.b	$6(a0),d2	; $01AED0
	add.w	d2,d1	; $01AED4
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AED6
	move.w	d2,d3	; $01AEDA
	add.w	d2,d2	; $01AEDC
	addi.w	#$70,d2	; $01AEDE
	cmp.w	d2,d1	; $01AEE2
	bcc.w	loc_01ADB2	; $01AEE4
	addi.w	#$F0,d1	; $01AEE8
	sub.w	d3,d1	; $01AEEC
	ori.b	#$80,$4(a0)	; $01AEEE
	tst.w	d7	; $01AEF4
	bmi.w	loc_01ADB2	; $01AEF6
	move.w	$A(a0),d5	; $01AEFA
	movea.l	$C(a0),a2	; $01AEFE
	moveq	#$0,d4	; $01AF02
	move.b	$22(a0),d4	; $01AF04
	beq.s	loc_01AF26	; $01AF08
	add.w	d4,d4	; $01AF0A
	lea	(a2),a1	; $01AF0C
	adda.w	$0(a1,d4.w),a1	; $01AF0E
	move.w	(a1)+,d4	; $01AF12
	subq.w	#1,d4	; $01AF14
	bmi.s	loc_01AF26	; $01AF16
	move.w	d6,d3	; $01AF18
	jsr	sub_01AA60(pc)	; $01AF1A
	move.w	d3,d6	; $01AF1E
	tst.w	d7	; $01AF20
	bmi.w	loc_01ADB2	; $01AF22
loc_01AF26:
	move.w	$16(a0),d3	; $01AF26
	subq.w	#1,d3	; $01AF2A
	bcs.w	loc_01ADB2	; $01AF2C
	lea	$18(a0),a0	; $01AF30
loc_01AF34:
	move.w	(a0)+,d0	; $01AF34
	sub.w	(a3),d0	; $01AF36
	addi.w	#$80,d0	; $01AF38
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $01AF3C
	move.w	(a0)+,d1	; $01AF40
	sub.w	$4(a3),d1	; $01AF42
	addi.w	#$80,d1	; $01AF46
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01AF4A
	addi.w	#$70,d1	; $01AF4E
	addq.w	#1,a0	; $01AF52
	moveq	#$0,d4	; $01AF54
	move.b	(a0)+,d4	; $01AF56
	add.w	d4,d4	; $01AF58
	lea	(a2),a1	; $01AF5A
	adda.w	$0(a1,d4.w),a1	; $01AF5C
	move.w	(a1)+,d4	; $01AF60
	subq.w	#1,d4	; $01AF62
	bmi.s	loc_01AF6E	; $01AF64
	move.w	d6,-(a7)	; $01AF66
	jsr	sub_01AA60(pc)	; $01AF68
	move.w	(a7)+,d6	; $01AF6C
loc_01AF6E:
	tst.w	d7	; $01AF6E
	dbmi	d3,loc_01AF34	; $01AF70
	bra.w	loc_01ADB2	; $01AF74
Sprite_OnScreen_Test_01AF78:
	move.w	$10(a0),d0	; $01AF78
	andi.w	#$FF80,d0	; $01AF7C
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01AF80
	cmpi.w	#$280,d0	; $01AF84
	bhi.w	loc_01AF90	; $01AF88
	bra.w	Draw_Sprite_01A5CE	; $01AF8C
loc_01AF90:
	move.w	$48(a0),d0	; $01AF90
	beq.s	loc_01AF9C	; $01AF94
	movea.w	d0,a2	; $01AF96
	bclr	#$7,(a2)	; $01AF98
loc_01AF9C:
	bra.w	Delete_Current_Sprite_01A5BE	; $01AF9C
Sprite_OnScreen_Test2_01AFA0:
	andi.w	#$FF80,d0	; $01AFA0
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01AFA4
	cmpi.w	#$280,d0	; $01AFA8
	bhi.w	loc_01AFB4	; $01AFAC
	bra.w	Draw_Sprite_01A5CE	; $01AFB0
loc_01AFB4:
	move.w	$48(a0),d0	; $01AFB4
	beq.s	loc_01AFC0	; $01AFB8
	movea.w	d0,a2	; $01AFBA
	bclr	#$7,(a2)	; $01AFBC
loc_01AFC0:
	bra.w	Delete_Current_Sprite_01A5BE	; $01AFC0
Delete_Sprite_If_Not_In_Range_01AFC4:
	move.w	$10(a0),d0	; $01AFC4
	andi.w	#$FF80,d0	; $01AFC8
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01AFCC
	cmpi.w	#$280,d0	; $01AFD0
	bhi.w	loc_01AFDA	; $01AFD4
	rts	; $01AFD8
loc_01AFDA:
	move.w	$48(a0),d0	; $01AFDA
	beq.s	loc_01AFE6	; $01AFDE
	movea.w	d0,a2	; $01AFE0
	bclr	#$7,(a2)	; $01AFE2
loc_01AFE6:
	bra.w	Delete_Current_Sprite_01A5BE	; $01AFE6
	tst.w	($FFFFFFD8).w	; $01AFEA
	bne.s	loc_01B018	; $01AFEE
	move.w	$10(a0),d0	; $01AFF0
	andi.w	#$FF80,d0	; $01AFF4
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01AFF8
	cmpi.w	#$280,d0	; $01AFFC
	bhi.w	loc_01B008	; $01B000
	bra.w	Draw_Sprite_01A5CE	; $01B004
loc_01B008:
	move.w	$48(a0),d0	; $01B008
	beq.s	loc_01B014	; $01B00C
	movea.w	d0,a2	; $01B00E
	bclr	#$7,(a2)	; $01B010
loc_01B014:
	bra.w	Delete_Current_Sprite_01A5BE	; $01B014
loc_01B018:
	move.w	$10(a0),d0	; $01B018
	andi.w	#$FF00,d0	; $01B01C
	move.w	d0,d1	; $01B020
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01B022
	cmpi.w	#$300,d0	; $01B026
	bhi.w	loc_01B032	; $01B02A
	bra.w	Draw_Sprite_01A5CE	; $01B02E
loc_01B032:
	sub.w	($FFFFF7DC).w,d1	; $01B032
	cmpi.w	#$300,d1	; $01B036
	bhi.w	loc_01B042	; $01B03A
	bra.w	Draw_Sprite_01A5CE	; $01B03E
loc_01B042:
	move.w	$48(a0),d0	; $01B042
	beq.s	loc_01B04E	; $01B046
	movea.w	d0,a2	; $01B048
	bclr	#$7,(a2)	; $01B04A
loc_01B04E:
	bra.w	Delete_Current_Sprite_01A5BE	; $01B04E
Sprite_CheckDeleteTouch3_01B052:
	move.w	$10(a0),d0	; $01B052
loc_01B056:
	andi.w	#$FF80,d0	; $01B056
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01B05A
	cmpi.w	#$280,d0	; $01B05E
	bhi.w	loc_01B070	; $01B062
	jsr	(Add_SpriteToCollisionResponseList).l	; $01B066
	bra.w	Draw_Sprite_01A5CE	; $01B06C
loc_01B070:
	move.w	$48(a0),d0	; $01B070
	beq.s	loc_01B07C	; $01B074
	movea.w	d0,a2	; $01B076
	bclr	#$7,(a2)	; $01B078
loc_01B07C:
	bra.w	Delete_Current_Sprite_01A5BE	; $01B07C
Load_Sprites:
	moveq	#$0,d0	; $01B080
	move.b	(OBJECT_LOAD_ROUTINE).w,d0	; $01B082
	jmp	loc_01B08A(pc,d0.w)	; $01B086
loc_01B08A:
	bra.w	loc_01B098	; $01B08A
	bra.w	loc_01B15E	; $01B08E
	bra.w	loc_01B15E	; $01B092
	rts	; $01B096
loc_01B098:
	addq.b	#4,(OBJECT_LOAD_ROUTINE).w	; $01B098
	tst.b	(RESPAWN_TABLE_KEEP).w	; $01B09C
	bne.s	loc_01B0B2	; $01B0A0
	lea	(OBJECT_RESPAWN_TABLE).w,a0	; $01B0A2
	moveq	#$0,d0	; $01B0A6
	move.w	#$BF,d1	; $01B0A8
loc_01B0AC:
	move.l	d0,(a0)+	; $01B0AC
	dbf	d1,loc_01B0AC	; $01B0AE
loc_01B0B2:
	move.w	(CURRENT_ZONE).w,d0	; $01B0B2
	ror.b	#1,d0	; $01B0B6
	lsr.w	#5,d0	; $01B0B8
	lea	(SpriteLocPtrs).l,a0	; $01B0BA
	movea.l	$0(a0,d0.w),a0	; $01B0C0
	cmpi.b	#$13,(CURRENT_ZONE).w	; $01B0C4
	bcc.s	loc_01B0D2	; $01B0CA
	tst.w	($FFFFFFD8).w	; $01B0CC
	beq.s	loc_01B0FA	; $01B0D0
loc_01B0D2:
	addq.b	#8,(OBJECT_LOAD_ROUTINE).w	; $01B0D2
	jsr	Create_New_Sprite_01B450(pc)	; $01B0D6
	bne.s	loc_01B0F4	; $01B0DA
	lea	($FFFFF712).w,a3	; $01B0DC
	lea	(Data_05E1EA).l,a4	; $01B0E0
	move.w	#$800,d6	; $01B0E6
loc_01B0EA:
	cmp.w	(a0),d6	; $01B0EA
	bls.s	loc_01B0F4	; $01B0EC
	jsr	sub_01B36A(pc)	; $01B0EE
	beq.s	loc_01B0EA	; $01B0F2
loc_01B0F4:
	clr.w	(CAMERA_X_POS_COARSE_BACK).w	; $01B0F4
	rts	; $01B0F8
loc_01B0FA:
	move.l	a0,(OBJECT_LOAD_ADDR_FRONT).w	; $01B0FA
	move.l	a0,(OBJECT_LOAD_ADDR_BACK).w	; $01B0FE
	lea	(OBJECT_RESPAWN_TABLE).w,a3	; $01B102
	move.w	(CAMERA_X_POS).w,d6	; $01B106
	subi.w	#$80,d6	; $01B10A
	bcc.s	loc_01B112	; $01B10E
	moveq	#$0,d6	; $01B110
loc_01B112:
	andi.w	#$FF80,d6	; $01B112
	movea.l	(OBJECT_LOAD_ADDR_FRONT).w,a0	; $01B116
loc_01B11A:
	cmp.w	(a0),d6	; $01B11A
	bls.s	loc_01B124	; $01B11C
	addq.w	#6,a0	; $01B11E
	addq.w	#1,a3	; $01B120
	bra.s	loc_01B11A	; $01B122
loc_01B124:
	move.l	a0,(OBJECT_LOAD_ADDR_FRONT).w	; $01B124
	move.w	a3,(OBJECT_RESPAWN_INDEX_FRONT).w	; $01B128
	lea	(OBJECT_RESPAWN_TABLE).w,a3	; $01B12C
	movea.l	(OBJECT_LOAD_ADDR_BACK).w,a0	; $01B130
	subi.w	#$80,d6	; $01B134
	bcs.s	loc_01B144	; $01B138
loc_01B13A:
	cmp.w	(a0),d6	; $01B13A
	bls.s	loc_01B144	; $01B13C
	addq.w	#6,a0	; $01B13E
	addq.w	#1,a3	; $01B140
	bra.s	loc_01B13A	; $01B142
loc_01B144:
	move.l	a0,(OBJECT_LOAD_ADDR_BACK).w	; $01B144
	move.w	a3,(OBJECT_RESPAWN_INDEX_BACK).w	; $01B148
	move.w	#$FFFF,(CAMERA_X_POS_COARSE).w	; $01B14C
	move.w	(CAMERA_Y_POS).w,d0	; $01B152
	andi.w	#$FF80,d0	; $01B156
	move.w	d0,(CAMERA_Y_POS_COARSE).w	; $01B15A
loc_01B15E:
	move.w	(CAMERA_X_POS).w,d1	; $01B15E
	subi.w	#$80,d1	; $01B162
	andi.w	#$FF80,d1	; $01B166
	move.w	d1,(CAMERA_X_POS_COARSE_BACK).w	; $01B16A
	lea	(Data_05E1EA).l,a4	; $01B16E
	tst.w	(CAMERA_MIN_Y_POS).w	; $01B174
	bpl.s	loc_01B1A8	; $01B178
	lea	loc_01B39E(pc),a6	; $01B17A
	move.w	(CAMERA_Y_POS).w,d3	; $01B17E
	andi.w	#$FF80,d3	; $01B182
	move.w	d3,d4	; $01B186
	addi.w	#$200,d4	; $01B188
	subi.w	#$80,d3	; $01B18C
	bpl.s	loc_01B198	; $01B190
	and.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01B192
	bra.s	loc_01B1C2	; $01B196
loc_01B198:
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $01B198
	addq.w	#1,d0	; $01B19C
	cmp.w	d0,d4	; $01B19E
	bls.s	loc_01B1BE	; $01B1A0
	and.w	(SCREEN_Y_WRAP_VALUE).w,d4	; $01B1A2
	bra.s	loc_01B1C2	; $01B1A6
loc_01B1A8:
	move.w	(CAMERA_Y_POS).w,d3	; $01B1A8
	andi.w	#$FF80,d3	; $01B1AC
	move.w	d3,d4	; $01B1B0
	addi.w	#$200,d4	; $01B1B2
	subi.w	#$80,d3	; $01B1B6
	bpl.s	loc_01B1BE	; $01B1BA
	moveq	#$0,d3	; $01B1BC
loc_01B1BE:
	lea	loc_01B3F0(pc),a6	; $01B1BE
loc_01B1C2:
	move.w	#$FFF,d5	; $01B1C2
	move.w	(CAMERA_X_POS).w,d6	; $01B1C6
	andi.w	#$FF80,d6	; $01B1CA
	cmp.w	(CAMERA_X_POS_COARSE).w,d6	; $01B1CE
	beq.w	loc_01B278	; $01B1D2
	bge.s	loc_01B230	; $01B1D6
	move.w	d6,(CAMERA_X_POS_COARSE).w	; $01B1D8
	movea.l	(OBJECT_LOAD_ADDR_BACK).w,a0	; $01B1DC
	movea.w	(OBJECT_RESPAWN_INDEX_BACK).w,a3	; $01B1E0
	subi.w	#$80,d6	; $01B1E4
	bcs.s	loc_01B206	; $01B1E8
	jsr	Create_New_Sprite_01B450(pc)	; $01B1EA
	bne.s	loc_01B206	; $01B1EE
loc_01B1F0:
	cmp.w	-$6(a0),d6	; $01B1F0
	bge.s	loc_01B206	; $01B1F4
	subq.w	#6,a0	; $01B1F6
	subq.w	#1,a3	; $01B1F8
	jsr	(a6)	; $01B1FA
	bne.s	loc_01B202	; $01B1FC
	subq.w	#6,a0	; $01B1FE
	bra.s	loc_01B1F0	; $01B200
loc_01B202:
	addq.w	#6,a0	; $01B202
	addq.w	#1,a3	; $01B204
loc_01B206:
	move.l	a0,(OBJECT_LOAD_ADDR_BACK).w	; $01B206
	move.w	a3,(OBJECT_RESPAWN_INDEX_BACK).w	; $01B20A
	movea.l	(OBJECT_LOAD_ADDR_FRONT).w,a0	; $01B20E
	movea.w	(OBJECT_RESPAWN_INDEX_FRONT).w,a3	; $01B212
	addi.w	#$300,d6	; $01B216
loc_01B21A:
	cmp.w	-$6(a0),d6	; $01B21A
	bgt.s	loc_01B226	; $01B21E
	subq.w	#6,a0	; $01B220
	subq.w	#1,a3	; $01B222
	bra.s	loc_01B21A	; $01B224
loc_01B226:
	move.l	a0,(OBJECT_LOAD_ADDR_FRONT).w	; $01B226
	move.w	a3,(OBJECT_RESPAWN_INDEX_FRONT).w	; $01B22A
	bra.s	loc_01B278	; $01B22E
loc_01B230:
	move.w	d6,(CAMERA_X_POS_COARSE).w	; $01B230
	movea.l	(OBJECT_LOAD_ADDR_FRONT).w,a0	; $01B234
	movea.w	(OBJECT_RESPAWN_INDEX_FRONT).w,a3	; $01B238
	addi.w	#$280,d6	; $01B23C
	jsr	Create_New_Sprite_01B450(pc)	; $01B240
	bne.s	loc_01B250	; $01B244
loc_01B246:
	cmp.w	(a0),d6	; $01B246
	bls.s	loc_01B250	; $01B248
	jsr	(a6)	; $01B24A
	addq.w	#1,a3	; $01B24C
	beq.s	loc_01B246	; $01B24E
loc_01B250:
	move.l	a0,(OBJECT_LOAD_ADDR_FRONT).w	; $01B250
	move.w	a3,(OBJECT_RESPAWN_INDEX_FRONT).w	; $01B254
	movea.l	(OBJECT_LOAD_ADDR_BACK).w,a0	; $01B258
	movea.w	(OBJECT_RESPAWN_INDEX_BACK).w,a3	; $01B25C
	subi.w	#$300,d6	; $01B260
	bcs.s	loc_01B270	; $01B264
loc_01B266:
	cmp.w	(a0),d6	; $01B266
	bls.s	loc_01B270	; $01B268
	addq.w	#6,a0	; $01B26A
	addq.w	#1,a3	; $01B26C
	bra.s	loc_01B266	; $01B26E
loc_01B270:
	move.l	a0,(OBJECT_LOAD_ADDR_BACK).w	; $01B270
	move.w	a3,(OBJECT_RESPAWN_INDEX_BACK).w	; $01B274
loc_01B278:
	move.w	(CAMERA_Y_POS).w,d6	; $01B278
	andi.w	#$FF80,d6	; $01B27C
	move.w	d6,d3	; $01B280
	cmp.w	(CAMERA_Y_POS_COARSE).w,d6	; $01B282
	beq.w	loc_01B358	; $01B286
	bge.s	loc_01B2B4	; $01B28A
	tst.w	(CAMERA_MIN_Y_POS).w	; $01B28C
	bpl.s	loc_01B2AA	; $01B290
	tst.w	d6	; $01B292
	bne.s	loc_01B29E	; $01B294
	cmpi.w	#$80,(CAMERA_Y_POS_COARSE).w	; $01B296
	bne.s	loc_01B2C6	; $01B29C
loc_01B29E:
	subi.w	#$80,d3	; $01B29E
	bpl.s	loc_01B2E0	; $01B2A2
	and.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01B2A4
	bra.s	loc_01B2E0	; $01B2A8
loc_01B2AA:
	subi.w	#$80,d3	; $01B2AA
	bmi.w	loc_01B358	; $01B2AE
	bra.s	loc_01B2E0	; $01B2B2
loc_01B2B4:
	tst.w	(CAMERA_MIN_Y_POS).w	; $01B2B4
	bpl.s	loc_01B2D6	; $01B2B8
	tst.w	(CAMERA_Y_POS_COARSE).w	; $01B2BA
	bne.s	loc_01B2C6	; $01B2BE
	cmpi.w	#$80,d6	; $01B2C0
	bne.s	loc_01B29E	; $01B2C4
loc_01B2C6:
	addi.w	#$180,d3	; $01B2C6
	cmp.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01B2CA
	bcs.s	loc_01B2E0	; $01B2CE
	and.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01B2D0
	bra.s	loc_01B2E0	; $01B2D4
loc_01B2D6:
	addi.w	#$180,d3	; $01B2D6
	cmp.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01B2DA
	bhi.s	loc_01B358	; $01B2DE
loc_01B2E0:
	jsr	Create_New_Sprite_01B450(pc)	; $01B2E0
	bne.s	loc_01B358	; $01B2E4
	move.w	d3,d4	; $01B2E6
	addi.w	#$80,d4	; $01B2E8
	move.w	#$FFF,d5	; $01B2EC
	movea.l	(OBJECT_LOAD_ADDR_BACK).w,a0	; $01B2F0
	movea.w	(OBJECT_RESPAWN_INDEX_BACK).w,a3	; $01B2F4
	move.l	(OBJECT_LOAD_ADDR_FRONT).w,d7	; $01B2F8
	sub.l	a0,d7	; $01B2FC
	beq.s	loc_01B358	; $01B2FE
	addq.w	#2,a0	; $01B300
loc_01B302:
	tst.b	(a3)	; $01B302
	bmi.s	loc_01B350	; $01B304
	move.w	(a0),d1	; $01B306
	and.w	d5,d1	; $01B308
	cmp.w	d3,d1	; $01B30A
	bcs.s	loc_01B350	; $01B30C
	cmp.w	d4,d1	; $01B30E
	bhi.s	loc_01B350	; $01B310
	bset	#$7,(a3)	; $01B312
	move.w	-$2(a0),$10(a1)	; $01B316
	move.w	(a0),d1	; $01B31C
	move.w	d1,d2	; $01B31E
	and.w	d5,d1	; $01B320
	move.w	d1,$14(a1)	; $01B322
	rol.w	#3,d2	; $01B326
	andi.w	#$3,d2	; $01B328
	move.b	d2,$4(a1)	; $01B32C
	move.b	d2,$2A(a1)	; $01B330
	move.b	$2(a0),d2	; $01B334
	add.w	d2,d2	; $01B338
	add.w	d2,d2	; $01B33A
	move.l	$0(a4,d2.w),(a1)	; $01B33C
	move.b	$3(a0),$2C(a1)	; $01B340
	move.w	a3,$48(a1)	; $01B346
	jsr	CreateNewSprite4(pc)	; $01B34A
	bne.s	loc_01B358	; $01B34E
loc_01B350:
	addq.w	#6,a0	; $01B350
	addq.w	#1,a3	; $01B352
	subq.w	#6,d7	; $01B354
	bne.s	loc_01B302	; $01B356
loc_01B358:
	move.w	d6,(CAMERA_Y_POS_COARSE).w	; $01B358
	rts	; $01B35C
	bset	#$7,(a3)	; $01B35E
	beq.s	sub_01B36A	; $01B362
	addq.w	#6,a0	; $01B364
	moveq	#$0,d1	; $01B366
	rts	; $01B368
sub_01B36A:
	move.w	(a0)+,$10(a1)	; $01B36A
	move.w	(a0)+,d1	; $01B36E
	move.w	d1,d2	; $01B370
	andi.w	#$FFF,d1	; $01B372
	move.w	d1,$14(a1)	; $01B376
	rol.w	#3,d2	; $01B37A
	andi.w	#$3,d2	; $01B37C
	move.b	d2,$4(a1)	; $01B380
	move.b	d2,$2A(a1)	; $01B384
	move.b	(a0)+,d2	; $01B388
	add.w	d2,d2	; $01B38A
	add.w	d2,d2	; $01B38C
	move.l	$0(a4,d2.w),(a1)	; $01B38E
	move.b	(a0)+,$2C(a1)	; $01B392
	move.w	a3,$48(a1)	; $01B396
	bra.w	CreateNewSprite4	; $01B39A
loc_01B39E:
	tst.b	(a3)	; $01B39E
	bpl.s	loc_01B3A8	; $01B3A0
	addq.w	#6,a0	; $01B3A2
	moveq	#$0,d1	; $01B3A4
	rts	; $01B3A6
loc_01B3A8:
	move.w	(a0)+,d7	; $01B3A8
	move.w	(a0)+,d1	; $01B3AA
	move.w	d1,d2	; $01B3AC
	bmi.s	loc_01B3C0	; $01B3AE
	and.w	d5,d1	; $01B3B0
	cmp.w	d3,d1	; $01B3B2
	bcc.s	loc_01B3C2	; $01B3B4
	cmp.w	d4,d1	; $01B3B6
	bls.s	loc_01B3C2	; $01B3B8
	addq.w	#2,a0	; $01B3BA
	moveq	#$0,d1	; $01B3BC
	rts	; $01B3BE
loc_01B3C0:
	and.w	d5,d1	; $01B3C0
loc_01B3C2:
	bset	#$7,(a3)	; $01B3C2
	move.w	d7,$10(a1)	; $01B3C6
	move.w	d1,$14(a1)	; $01B3CA
	rol.w	#3,d2	; $01B3CE
	andi.w	#$3,d2	; $01B3D0
	move.b	d2,$4(a1)	; $01B3D4
	move.b	d2,$2A(a1)	; $01B3D8
	move.b	(a0)+,d2	; $01B3DC
	add.w	d2,d2	; $01B3DE
	add.w	d2,d2	; $01B3E0
	move.l	$0(a4,d2.w),(a1)	; $01B3E2
	move.b	(a0)+,$2C(a1)	; $01B3E6
	move.w	a3,$48(a1)	; $01B3EA
	bra.s	CreateNewSprite4	; $01B3EE
loc_01B3F0:
	tst.b	(a3)	; $01B3F0
	bpl.s	loc_01B3FA	; $01B3F2
	addq.w	#6,a0	; $01B3F4
	moveq	#$0,d1	; $01B3F6
	rts	; $01B3F8
loc_01B3FA:
	move.w	(a0)+,d7	; $01B3FA
	move.w	(a0)+,d1	; $01B3FC
	move.w	d1,d2	; $01B3FE
	bmi.s	loc_01B412	; $01B400
	and.w	d5,d1	; $01B402
	cmp.w	d3,d1	; $01B404
	bcs.s	loc_01B40C	; $01B406
	cmp.w	d4,d1	; $01B408
	bls.s	loc_01B414	; $01B40A
loc_01B40C:
	addq.w	#2,a0	; $01B40C
	moveq	#$0,d1	; $01B40E
	rts	; $01B410
loc_01B412:
	and.w	d5,d1	; $01B412
loc_01B414:
	bset	#$7,(a3)	; $01B414
	move.w	d7,$10(a1)	; $01B418
	move.w	d1,$14(a1)	; $01B41C
	rol.w	#3,d2	; $01B420
	andi.w	#$3,d2	; $01B422
	move.b	d2,$4(a1)	; $01B426
	move.b	d2,$2A(a1)	; $01B42A
	move.b	(a0)+,d2	; $01B42E
	add.w	d2,d2	; $01B430
	add.w	d2,d2	; $01B432
	move.l	$0(a4,d2.w),(a1)	; $01B434
	move.b	(a0)+,$2C(a1)	; $01B438
	move.w	a3,$48(a1)	; $01B43C
CreateNewSprite4:
	subq.w	#1,d0	; $01B440
	bmi.s	locret_01B44E	; $01B442
loc_01B444:
	lea	$4A(a1),a1	; $01B444
	tst.l	(a1)	; $01B448
	dbeq	d0,loc_01B444	; $01B44A
locret_01B44E:
	rts	; $01B44E
Create_New_Sprite_01B450:
	lea	(DYNAMIC_OBJECT_RAM).w,a1	; $01B450
	moveq	#$59,d0	; $01B454
	bra.s	loc_01B468	; $01B456
Create_New_Sprite3_01B458:
	movea.l	a0,a1	; $01B458
	move.w	#$CAE2,d0	; $01B45A
	sub.w	a0,d0	; $01B45E
	lsr.w	#6,d0	; $01B460
	move.b	byte_01B474(pc,d0.w),d0	; $01B462
	bmi.s	locret_01B472	; $01B466
loc_01B468:
	lea	$4A(a1),a1	; $01B468
	tst.l	(a1)	; $01B46C
	dbeq	d0,loc_01B468	; $01B46E
locret_01B472:
	rts	; $01B472
byte_01B474:
	dc.b $FF,$00,$01,$02,$03,$04,$05,$05,$06,$07,$08,$09,$0A,$0B,$0B,$0C	; $01B474 data
	dc.b $0D,$0E,$0F,$10,$11,$12,$12,$13,$14,$15,$16,$17,$18,$18,$19,$1A	; $01B484 data
	dc.b $1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$23,$24,$25,$25,$26,$27,$28	; $01B494 data
	dc.b $29,$2A,$2B,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$32,$33,$34,$35,$36	; $01B4A4 data
	dc.b $37,$38,$38,$39,$3A,$3B,$3C,$3D,$3E,$3E,$3F,$40,$41,$42,$43,$44	; $01B4B4 data
	dc.b $45,$45,$46,$47,$48,$49,$4A,$4B,$4B,$4C,$4D,$4E,$4F,$50,$51,$52	; $01B4C4 data
	dc.b $52,$53,$54,$55,$56,$57,$58,$58	; $01B4D4 data
Clear_SpriteRingMem:
	lea	(DYNAMIC_OBJECT_RAM).w,a1	; $01B4DC
	moveq	#$59,d1	; $01B4E0
loc_01B4E2:
	lea	$4A(a1),a1	; $01B4E2
	tst.l	(a1)	; $01B4E6
	beq.s	loc_01B4F6	; $01B4E8
	move.w	$48(a1),d0	; $01B4EA
	beq.s	loc_01B4F6	; $01B4EE
	movea.w	d0,a2	; $01B4F0
	bclr	#$7,(a2)	; $01B4F2
loc_01B4F6:
	dbf	d1,loc_01B4E2	; $01B4F6
	lea	(RING_CONSUMPTION_COUNT).w,a2	; $01B4FA
	move.w	(a2)+,d1	; $01B4FE
	subq.w	#1,d1	; $01B500
	bcs.s	locret_01B51A	; $01B502
loc_01B504:
	move.w	(a2)+,d0	; $01B504
	beq.s	loc_01B504	; $01B506
	movea.w	d0,a1	; $01B508
	move.w	#$FFFF,(a1)	; $01B50A
	clr.w	-$2(a2)	; $01B50E
	subq.w	#1,(RING_CONSUMPTION_COUNT).w	; $01B512
	dbf	d1,loc_01B504	; $01B516
locret_01B51A:
	rts	; $01B51A
Get_LevelSizeStart:
	clr.b	(DEFORM_LOCK).w	; $01B51C
	clr.b	($FFFFEE08).w	; $01B520
	clr.b	(SCROLL_LOCK).w	; $01B524
	clr.b	(SCROLL_LOCK_P2).w	; $01B528
	clr.b	(FAST_V_SCROLL_FLAG).w	; $01B52C
	moveq	#$0,d0	; $01B530
	move.b	d0,(DYNAMIC_RESIZE_ROUTINE).w	; $01B532
	move.w	d0,($FFFFF660).w	; $01B536
	move.w	d0,($FFFFF662).w	; $01B53A
	move.w	(CURRENT_ZONE).w,d0	; $01B53E
	ror.b	#1,d0	; $01B542
	lsr.w	#4,d0	; $01B544
	lea	LevelSizes(pc,d0.w),a0	; $01B546
	move.l	(a0)+,d0	; $01B54A
	move.l	d0,(CAMERA_MIN_X_POS).w	; $01B54C
	move.l	d0,(CAMERA_TARGET_MIN_X_POS).w	; $01B550
	move.l	d0,(CAMERA_MIN_X_POS_P2).w	; $01B554
	move.l	(a0)+,d0	; $01B558
	move.l	d0,(CAMERA_MIN_Y_POS).w	; $01B55A
	move.l	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $01B55E
	move.l	d0,(CAMERA_MIN_Y_POS_P2).w	; $01B562
	move.w	#$60,(DISTANCE_FROM_TOP).w	; $01B566
	move.w	#$60,(DISTANCE_FROM_TOP_P2).w	; $01B56C
	move.w	#$FFFF,(SCREEN_X_WRAP_VALUE).w	; $01B572
	move.w	#$FFFF,(SCREEN_Y_WRAP_VALUE).w	; $01B578
	bra.w	loc_01B702	; $01B57E
LevelSizes:
	dc.b $13,$08,$60,$00,$00,$00,$03,$90,$00,$00,$46,$40,$00,$00,$05,$90	; $01B582 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B592 data
	dc.b $00,$00,$60,$00,$FF,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B5A2 data
	dc.b $00,$00,$60,$00,$00,$00,$0B,$20,$00,$00,$60,$00,$00,$00,$10,$00	; $01B5B2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B5C2 data
	dc.b $00,$00,$70,$00,$FF,$00,$08,$00,$00,$00,$70,$00,$00,$00,$0B,$20	; $01B5D2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B5E2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B5F2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B602 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B612 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B622 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B632 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B642 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B652 data
	dc.b $00,$00,$12,$C0,$01,$00,$01,$90,$00,$00,$12,$C0,$01,$00,$01,$90	; $01B662 data
	dc.b $00,$00,$12,$C0,$02,$00,$03,$90,$00,$00,$12,$C0,$02,$00,$03,$90	; $01B672 data
	dc.b $00,$00,$12,$C0,$01,$00,$01,$90,$00,$00,$12,$C0,$01,$00,$01,$90	; $01B682 data
	dc.b $00,$00,$12,$C0,$FF,$00,$10,$00,$00,$00,$12,$C0,$00,$00,$00,$90	; $01B692 data
	dc.b $00,$00,$12,$C0,$01,$00,$01,$90,$00,$00,$12,$C0,$01,$00,$01,$90	; $01B6A2 data
	dc.b $00,$60,$00,$60,$00,$00,$02,$40,$00,$60,$00,$60,$00,$00,$02,$40	; $01B6B2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B6C2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B6D2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B6E2 data
	dc.b $00,$00,$60,$00,$00,$00,$10,$00,$00,$00,$60,$00,$00,$00,$10,$00	; $01B6F2 data
loc_01B702:
	tst.b	(LAST_STAR_POST_HIT).w	; $01B702
	beq.s	loc_01B71A	; $01B706
	jsr	(Load_Starpost_Settings).l	; $01B708
	move.w	($FFFFB010).w,d1	; $01B70E
	move.w	($FFFFB014).w,d0	; $01B712
	bra.w	loc_01B7CA	; $01B716
loc_01B71A:
	move.w	(CURRENT_ZONE).w,d0	; $01B71A
	ror.b	#1,d0	; $01B71E
	lsr.w	#5,d0	; $01B720
	lea	(Start_Locations).l,a1	; $01B722
	lea	$0(a1,d0.w),a1	; $01B728
	moveq	#$0,d1	; $01B72C
	move.w	(a1)+,d1	; $01B72E
	move.w	d1,($FFFFB010).w	; $01B730
	moveq	#$0,d0	; $01B734
	move.w	(a1),d0	; $01B736
	move.w	d0,($FFFFB014).w	; $01B738
	tst.b	(LAST_STAR_POST_HIT).w	; $01B73C
	bne.w	loc_01B7CA	; $01B740
	cmpi.w	#$0,(CURRENT_ZONE).w	; $01B744
	bne.s	loc_01B774	; $01B74A
	cmpi.w	#$2,(PLAYER_MODE).w	; $01B74C
	bcc.s	loc_01B774	; $01B752
	move.w	#$40,d1	; $01B754
	move.w	d1,($FFFFB010).w	; $01B758
	move.w	#$420,d0	; $01B75C
	move.w	d0,($FFFFB014).w	; $01B760
	move.w	#$0,d1	; $01B764
	move.w	d1,(CAMERA_MIN_X_POS).w	; $01B768
	move.w	d1,(CAMERA_TARGET_MIN_X_POS).w	; $01B76C
	move.w	d1,(CAMERA_MIN_X_POS_P2).w	; $01B770
loc_01B774:
	cmpi.w	#$500,(CURRENT_ZONE).w	; $01B774
	bne.s	loc_01B7CA	; $01B77A
	cmpi.w	#$2,(PLAYER_MODE).w	; $01B77C
	bcs.s	loc_01B7CA	; $01B782
	move.w	#$35A0,d1	; $01B784
	move.w	d1,(CAMERA_MIN_X_POS).w	; $01B788
	move.w	d1,(CAMERA_TARGET_MIN_X_POS).w	; $01B78C
	move.w	d1,(CAMERA_MIN_X_POS_P2).w	; $01B790
	move.w	#$3780,d1	; $01B794
	move.w	d1,($FFFFB010).w	; $01B798
	move.w	#$36F0,d1	; $01B79C
	move.w	d1,(CAMERA_X_POS).w	; $01B7A0
	move.w	d1,(CAMERA_X_POS_P2).w	; $01B7A4
	move.w	#$1E0,d0	; $01B7A8
	move.w	d0,($FFFFB014).w	; $01B7AC
	move.w	#$200,d0	; $01B7B0
	move.w	d0,(CAMERA_MIN_Y_POS).w	; $01B7B4
	move.w	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $01B7B8
	move.w	d0,(CAMERA_MIN_Y_POS_P2).w	; $01B7BC
	move.w	d0,(CAMERA_Y_POS).w	; $01B7C0
	move.w	d0,(CAMERA_Y_POS_P2).w	; $01B7C4
	rts	; $01B7C8
loc_01B7CA:
	subi.w	#$A0,d1	; $01B7CA
	bcc.s	loc_01B7D2	; $01B7CE
	moveq	#$0,d1	; $01B7D0
loc_01B7D2:
	tst.w	($FFFFFFD8).w	; $01B7D2
	bne.s	loc_01B7E2	; $01B7D6
	move.w	(CAMERA_MAX_X_POS).w,d2	; $01B7D8
	cmp.w	d2,d1	; $01B7DC
	bcs.s	loc_01B7E2	; $01B7DE
	move.w	d2,d1	; $01B7E0
loc_01B7E2:
	move.w	d1,(CAMERA_X_POS).w	; $01B7E2
	move.w	d1,(CAMERA_X_POS_P2).w	; $01B7E6
	subi.w	#$60,d0	; $01B7EA
	bcc.s	loc_01B7F2	; $01B7EE
	moveq	#$0,d0	; $01B7F0
loc_01B7F2:
	cmp.w	(CAMERA_MAX_Y_POS).w,d0	; $01B7F2
	blt.s	loc_01B7FC	; $01B7F6
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $01B7F8
loc_01B7FC:
	move.w	d0,(CAMERA_Y_POS).w	; $01B7FC
	move.w	d0,(CAMERA_Y_POS_P2).w	; $01B800
	rts	; $01B804
DeformBgLayer:
	tst.b	(DEFORM_LOCK).w	; $01B806
	beq.s	loc_01B80E	; $01B80A
	rts	; $01B80C
loc_01B80E:
	clr.w	(H_SCROLL_AMOUNT).w	; $01B80E
	clr.w	(V_SCROLL_AMOUNT).w	; $01B812
	clr.w	(H_SCROLL_AMOUNT_P2).w	; $01B816
	clr.w	(V_SCROLL_AMOUNT_P2).w	; $01B81A
	tst.w	($FFFFFFD8).w	; $01B81E
	bne.w	loc_01B86C	; $01B822
	tst.b	(SCROLL_LOCK).w	; $01B826
	bne.s	loc_01B868	; $01B82A
	lea	(PLAYER_1).w,a0	; $01B82C
	lea	(CAMERA_X_POS).w,a1	; $01B830
	lea	(CAMERA_MIN_X_POS).w,a2	; $01B834
	lea	(H_SCROLL_AMOUNT).w,a4	; $01B838
	lea	(H_SCROLL_FRAME_OFFSET).w,a5	; $01B83C
	lea	(POS_TABLE).w,a6	; $01B840
	bsr.w	MoveCameraX	; $01B844
	lea	(CAMERA_Y_POS).w,a1	; $01B848
	lea	(CAMERA_MIN_X_POS).w,a2	; $01B84C
	lea	(V_SCROLL_AMOUNT).w,a4	; $01B850
	move.w	(DISTANCE_FROM_TOP).w,d3	; $01B854
	cmpi.w	#$2,(PLAYER_MODE).w	; $01B858
	bne.s	loc_01B864	; $01B85E
	move.w	(DISTANCE_FROM_TOP_P2).w,d3	; $01B860
loc_01B864:
	bsr.w	MoveCameraY	; $01B864
loc_01B868:
	bra.w	Do_ResizeEvents	; $01B868
loc_01B86C:
	tst.b	(SCROLL_LOCK).w	; $01B86C
	bne.s	loc_01B8AE	; $01B870
	lea	(PLAYER_1).w,a0	; $01B872
	lea	(CAMERA_X_POS).w,a1	; $01B876
	lea	(CAMERA_MIN_X_POS).w,a2	; $01B87A
	lea	(H_SCROLL_AMOUNT).w,a4	; $01B87E
	lea	(H_SCROLL_FRAME_OFFSET).w,a5	; $01B882
	lea	(POS_TABLE).w,a6	; $01B886
	bsr.w	MoveCameraX_2P	; $01B88A
	lea	(CAMERA_Y_POS).w,a1	; $01B88E
	lea	(CAMERA_MIN_X_POS).w,a2	; $01B892
	lea	(V_SCROLL_AMOUNT).w,a4	; $01B896
	move.w	(DISTANCE_FROM_TOP).w,d3	; $01B89A
	cmpi.w	#$2,(PLAYER_MODE).w	; $01B89E
	bne.s	loc_01B8AA	; $01B8A4
	move.w	(DISTANCE_FROM_TOP_P2).w,d3	; $01B8A6
loc_01B8AA:
	bsr.w	MoveCameraY	; $01B8AA
loc_01B8AE:
	tst.b	(SCROLL_LOCK_P2).w	; $01B8AE
	bne.s	loc_01B8E4	; $01B8B2
	lea	(PLAYER_2).w,a0	; $01B8B4
	lea	(CAMERA_X_POS_P2).w,a1	; $01B8B8
	lea	(CAMERA_MIN_X_POS_P2).w,a2	; $01B8BC
	lea	(H_SCROLL_AMOUNT_P2).w,a4	; $01B8C0
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a5	; $01B8C4
	lea	(POS_TABLE_P2).w,a6	; $01B8C8
	bsr.w	MoveCameraX_2P	; $01B8CC
	lea	(CAMERA_Y_POS_P2).w,a1	; $01B8D0
	lea	(CAMERA_MIN_X_POS_P2).w,a2	; $01B8D4
	lea	(V_SCROLL_AMOUNT_P2).w,a4	; $01B8D8
	move.w	(DISTANCE_FROM_TOP_P2).w,d3	; $01B8DC
	bsr.w	MoveCameraY	; $01B8E0
loc_01B8E4:
	bra.w	Do_ResizeEvents	; $01B8E4
MoveCameraX:
	move.w	(a1),d4	; $01B8E8
	tst.b	(TELEPORT_ACTIVE_FLAG).w	; $01B8EA
	bne.s	locret_01B926	; $01B8EE
	move.w	(a5),d1	; $01B8F0
	beq.s	loc_01B912	; $01B8F2
	subi.w	#$100,d1	; $01B8F4
	move.w	d1,(a5)	; $01B8F8
	moveq	#$0,d1	; $01B8FA
	move.b	(a5),d1	; $01B8FC
	lsl.b	#2,d1	; $01B8FE
	addq.b	#4,d1	; $01B900
	move.w	$2(a5),d0	; $01B902
	sub.b	d1,d0	; $01B906
	move.w	$0(a6,d0.w),d0	; $01B908
	andi.w	#$7FFF,d0	; $01B90C
	bra.s	loc_01B916	; $01B910
loc_01B912:
	move.w	$10(a0),d0	; $01B912
loc_01B916:
	sub.w	(a1),d0	; $01B916
	subi.w	#$90,d0	; $01B918
	blt.s	loc_01B928	; $01B91C
	subi.w	#$10,d0	; $01B91E
	bge.s	loc_01B93C	; $01B922
	clr.w	(a4)	; $01B924
locret_01B926:
	rts	; $01B926
loc_01B928:
	cmpi.w	#$FFE8,d0	; $01B928
	bgt.s	loc_01B932	; $01B92C
	move.w	#$FFE8,d0	; $01B92E
loc_01B932:
	add.w	(a1),d0	; $01B932
	cmp.w	(a2),d0	; $01B934
	bgt.s	loc_01B952	; $01B936
	move.w	(a2),d0	; $01B938
	bra.s	loc_01B952	; $01B93A
loc_01B93C:
	cmpi.w	#$18,d0	; $01B93C
	bcs.s	loc_01B946	; $01B940
	move.w	#$18,d0	; $01B942
loc_01B946:
	add.w	(a1),d0	; $01B946
	cmp.w	$2(a2),d0	; $01B948
	blt.s	loc_01B952	; $01B94C
	move.w	$2(a2),d0	; $01B94E
loc_01B952:
	move.w	d0,d1	; $01B952
	sub.w	(a1),d1	; $01B954
	asl.w	#8,d1	; $01B956
	move.w	d0,(a1)	; $01B958
	move.w	d1,(a4)	; $01B95A
	rts	; $01B95C
MoveCameraY:
	moveq	#$0,d1	; $01B95E
	move.w	$14(a0),d0	; $01B960
	sub.w	(a1),d0	; $01B964
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $01B966
	bne.s	loc_01B972	; $01B96C
	and.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $01B96E
loc_01B972:
	btst	#$2,$2A(a0)	; $01B972
	beq.s	loc_01B97C	; $01B978
	subq.w	#5,d0	; $01B97A
loc_01B97C:
	move.w	d3,d1	; $01B97C
	tst.w	($FFFFFFD8).w	; $01B97E
	beq.s	loc_01B986	; $01B982
	lsr.w	#1,d1	; $01B984
loc_01B986:
	btst	#$1,$2A(a0)	; $01B986
	beq.s	loc_01B9A4	; $01B98C
	addi.w	#$20,d0	; $01B98E
	sub.w	d1,d0	; $01B992
	bcs.s	loc_01B9F0	; $01B994
	subi.w	#$40,d0	; $01B996
	bcc.s	loc_01B9F0	; $01B99A
	tst.b	(CAMERA_MAX_Y_POS_CHANGING).w	; $01B99C
	bne.s	loc_01BA02	; $01B9A0
	bra.s	loc_01B9AE	; $01B9A2
loc_01B9A4:
	sub.w	d1,d0	; $01B9A4
	bne.s	loc_01B9B2	; $01B9A6
	tst.b	(CAMERA_MAX_Y_POS_CHANGING).w	; $01B9A8
	bne.s	loc_01BA02	; $01B9AC
loc_01B9AE:
	clr.w	(a4)	; $01B9AE
	rts	; $01B9B0
loc_01B9B2:
	cmpi.w	#$60,d3	; $01B9B2
	bne.s	loc_01B9DE	; $01B9B6
	tst.b	(FAST_V_SCROLL_FLAG).w	; $01B9B8
	bne.s	loc_01B9F0	; $01B9BC
	move.w	$1C(a0),d1	; $01B9BE
	bpl.s	loc_01B9C6	; $01B9C2
	neg.w	d1	; $01B9C4
loc_01B9C6:
	cmpi.w	#$800,d1	; $01B9C6
	bcc.s	loc_01B9F0	; $01B9CA
	move.w	#$600,d1	; $01B9CC
	cmpi.w	#$6,d0	; $01B9D0
	bgt.s	loc_01BA3A	; $01B9D4
	cmpi.w	#$FFFA,d0	; $01B9D6
	blt.s	loc_01BA18	; $01B9DA
	bra.s	loc_01BA08	; $01B9DC
loc_01B9DE:
	move.w	#$200,d1	; $01B9DE
	cmpi.w	#$2,d0	; $01B9E2
	bgt.s	loc_01BA3A	; $01B9E6
	cmpi.w	#$FFFE,d0	; $01B9E8
	blt.s	loc_01BA18	; $01B9EC
	bra.s	loc_01BA08	; $01B9EE
loc_01B9F0:
	move.w	#$1800,d1	; $01B9F0
	cmpi.w	#$18,d0	; $01B9F4
	bgt.s	loc_01BA3A	; $01B9F8
	cmpi.w	#$FFE8,d0	; $01B9FA
	blt.s	loc_01BA18	; $01B9FE
	bra.s	loc_01BA08	; $01BA00
loc_01BA02:
	moveq	#$0,d0	; $01BA02
	move.b	d0,(CAMERA_MAX_Y_POS_CHANGING).w	; $01BA04
loc_01BA08:
	moveq	#$0,d1	; $01BA08
	move.w	d0,d1	; $01BA0A
	add.w	(a1),d1	; $01BA0C
	tst.w	d0	; $01BA0E
	bpl.w	loc_01BA42	; $01BA10
	bra.w	loc_01BA22	; $01BA14
loc_01BA18:
	neg.w	d1	; $01BA18
	ext.l	d1	; $01BA1A
	asl.l	#8,d1	; $01BA1C
	add.l	(a1),d1	; $01BA1E
	swap	d1	; $01BA20
loc_01BA22:
	cmp.w	$4(a2),d1	; $01BA22
	bgt.s	loc_01BA5A	; $01BA26
	cmpi.w	#$FF00,d1	; $01BA28
	bgt.s	loc_01BA34	; $01BA2C
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01BA2E
	bra.s	loc_01BA5A	; $01BA32
loc_01BA34:
	move.w	$4(a2),d1	; $01BA34
	bra.s	loc_01BA5A	; $01BA38
loc_01BA3A:
	ext.l	d1	; $01BA3A
	asl.l	#8,d1	; $01BA3C
	add.l	(a1),d1	; $01BA3E
	swap	d1	; $01BA40
loc_01BA42:
	cmp.w	$6(a2),d1	; $01BA42
	blt.s	loc_01BA5A	; $01BA46
	move.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $01BA48
	addq.w	#1,d3	; $01BA4C
	sub.w	d3,d1	; $01BA4E
	bcs.s	loc_01BA56	; $01BA50
	sub.w	d3,(a1)	; $01BA52
	bra.s	loc_01BA5A	; $01BA54
loc_01BA56:
	move.w	$6(a2),d1	; $01BA56
loc_01BA5A:
	move.w	(a1),d4	; $01BA5A
	swap	d1	; $01BA5C
	move.l	d1,d3	; $01BA5E
	sub.l	(a1),d3	; $01BA60
	ror.l	#8,d3	; $01BA62
	move.w	d3,(a4)	; $01BA64
	move.l	d1,(a1)	; $01BA66
	tst.w	($FFFFFFD8).w	; $01BA68
	beq.s	locret_01BA76	; $01BA6C
	swap	d1	; $01BA6E
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $01BA70
	move.w	d1,(a1)	; $01BA74
locret_01BA76:
	rts	; $01BA76
MoveCameraX_2P:
	move.w	(a1),d4	; $01BA78
	tst.b	(TELEPORT_ACTIVE_FLAG).w	; $01BA7A
	bne.s	locret_01BABC	; $01BA7E
	move.w	(a5),d1	; $01BA80
	beq.s	loc_01BAA2	; $01BA82
	subi.w	#$100,d1	; $01BA84
	move.w	d1,(a5)	; $01BA88
	moveq	#$0,d1	; $01BA8A
	move.b	(a5),d1	; $01BA8C
	lsl.b	#2,d1	; $01BA8E
	addq.b	#4,d1	; $01BA90
	move.w	$2(a5),d0	; $01BA92
	sub.b	d1,d0	; $01BA96
	move.w	$0(a6,d0.w),d0	; $01BA98
	andi.w	#$7FFF,d0	; $01BA9C
	bra.s	loc_01BAA6	; $01BAA0
loc_01BAA2:
	move.w	$10(a0),d0	; $01BAA2
loc_01BAA6:
	move.w	(SCREEN_X_WRAP_VALUE).w,d2	; $01BAA6
	sub.w	(a1),d0	; $01BAAA
	and.w	d2,d0	; $01BAAC
	subi.w	#$90,d0	; $01BAAE
	blt.s	loc_01BABE	; $01BAB2
	subi.w	#$10,d0	; $01BAB4
	bge.s	loc_01BACC	; $01BAB8
	clr.w	(a4)	; $01BABA
locret_01BABC:
	rts	; $01BABC
loc_01BABE:
	cmpi.w	#$FFF0,d0	; $01BABE
	bgt.s	loc_01BAC8	; $01BAC2
	move.w	#$FFF0,d0	; $01BAC4
loc_01BAC8:
	add.w	(a1),d0	; $01BAC8
	bra.s	loc_01BAD8	; $01BACA
loc_01BACC:
	cmpi.w	#$10,d0	; $01BACC
	bcs.s	loc_01BAD6	; $01BAD0
	move.w	#$10,d0	; $01BAD2
loc_01BAD6:
	add.w	(a1),d0	; $01BAD6
loc_01BAD8:
	move.w	d0,d1	; $01BAD8
	sub.w	(a1),d1	; $01BADA
	asl.w	#8,d1	; $01BADC
	and.w	d2,d0	; $01BADE
	addi.w	#$400,d0	; $01BAE0
	move.w	d0,(a1)	; $01BAE4
	move.w	d1,(a4)	; $01BAE6
	rts	; $01BAE8
j_LevelSetup:
	jmp	(LevelSetup).l	; $01BAEA
LoadLevelLoadBlock2:
	move.w	(CURRENT_ZONE).w,d0	; $01BAF0
	bne.s	loc_01BB08	; $01BAF4
	cmpi.w	#$2,(PLAYER_MODE).w	; $01BAF6
	bcc.s	loc_01BB04	; $01BAFC
	tst.b	(LAST_STAR_POST_HIT).w	; $01BAFE
	beq.s	loc_01BB08	; $01BB02
loc_01BB04:
	move.w	#$D00,d0	; $01BB04
loc_01BB08:
	ror.b	#1,d0	; $01BB08
	lsr.w	#4,d0	; $01BB0A
	andi.w	#$1F8,d0	; $01BB0C
	move.w	d0,d1	; $01BB10
	add.w	d0,d0	; $01BB12
	add.w	d1,d0	; $01BB14
	lea	(Data_05C03A).l,a2	; $01BB16
	lea	$0(a2,d0.w),a2	; $01BB1C
	move.l	a2,-(a7)	; $01BB20
	addq.w	#8,a2	; $01BB22
	move.l	(a2)+,d0	; $01BB24
	andi.l	#$FFFFFF,d0	; $01BB26
	move.l	d0,d7	; $01BB2C
	movea.l	d0,a0	; $01BB2E
	lea	(BLOCK_TABLE).w,a1	; $01BB30
	jsr	(loc_001CBC).l	; $01BB34
	move.l	(a2)+,d0	; $01BB3A
	andi.l	#$FFFFFF,d0	; $01BB3C
	cmp.l	d0,d7	; $01BB42
	beq.s	loc_01BB4E	; $01BB44
	movea.l	d0,a0	; $01BB46
	jsr	(loc_001CBC).l	; $01BB48
loc_01BB4E:
	move.l	(a2)+,d0	; $01BB4E
	andi.l	#$FFFFFF,d0	; $01BB50
	move.l	d0,d7	; $01BB56
	movea.l	d0,a0	; $01BB58
	lea	(CHUNK_TABLE).l,a1	; $01BB5A
	jsr	(loc_001CBC).l	; $01BB60
	move.l	(a2)+,d0	; $01BB66
	andi.l	#$FFFFFF,d0	; $01BB68
	cmp.l	d0,d7	; $01BB6E
	beq.s	loc_01BB7A	; $01BB70
	movea.l	d0,a0	; $01BB72
	jsr	(loc_001CBC).l	; $01BB74
loc_01BB7A:
	bsr.w	Load_Level	; $01BB7A
	movea.l	(a7)+,a2	; $01BB7E
	move.b	(a2),d1	; $01BB80
	addq.w	#4,a2	; $01BB82
	moveq	#$0,d0	; $01BB84
	move.b	(a2),d0	; $01BB86
	beq.s	loc_01BB94	; $01BB88
	cmp.b	d0,d1	; $01BB8A
	beq.s	loc_01BB94	; $01BB8C
	jsr	(loc_001984).l	; $01BB8E
loc_01BB94:
	addq.w	#4,a2	; $01BB94
	moveq	#$0,d0	; $01BB96
	move.b	(a2),d0	; $01BB98
	jsr	(loc_0034F4).l	; $01BB9A
	rts	; $01BBA0
Load_Level:
	moveq	#$0,d0	; $01BBA2
	move.w	(CURRENT_ZONE).w,d0	; $01BBA4
	ror.b	#1,d0	; $01BBA8
	lsr.w	#5,d0	; $01BBAA
	andi.w	#$FC,d0	; $01BBAC
	lea	($19BB60).l,a0	; $01BBB0
	movea.l	$0(a0,d0.w),a0	; $01BBB6
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $01BBBA
	move.w	#$7FF,d2	; $01BBBE
loc_01BBC2:
	move.w	(a0)+,(a1)+	; $01BBC2
	dbf	d2,loc_01BBC2	; $01BBC4
	rts	; $01BBC8
Do_ResizeEvents:
	moveq	#$0,d0	; $01BBCA
	move.w	(CURRENT_ZONE).w,d0	; $01BBCC
	ror.b	#1,d0	; $01BBD0
	lsr.w	#6,d0	; $01BBD2
	andi.w	#$3E,d0	; $01BBD4
	move.w	LevelResizeArray(pc,d0.w),d0	; $01BBD8
	jsr	LevelResizeArray(pc,d0.w)	; $01BBDC
	moveq	#$2,d1	; $01BBE0
	move.w	(CAMERA_TARGET_MAX_Y_POS).w,d0	; $01BBE2
	sub.w	(CAMERA_MAX_Y_POS).w,d0	; $01BBE6
	beq.s	locret_01BC0E	; $01BBEA
	bcc.s	loc_01BC10	; $01BBEC
	neg.w	d1	; $01BBEE
	move.w	(CAMERA_Y_POS).w,d0	; $01BBF0
	cmp.w	(CAMERA_TARGET_MAX_Y_POS).w,d0	; $01BBF4
	bls.s	loc_01BC04	; $01BBF8
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BBFA
	andi.w	#$FFFE,(CAMERA_MAX_Y_POS).w	; $01BBFE
loc_01BC04:
	add.w	d1,(CAMERA_MAX_Y_POS).w	; $01BC04
	move.b	#$1,(CAMERA_MAX_Y_POS_CHANGING).w	; $01BC08
locret_01BC0E:
	rts	; $01BC0E
loc_01BC10:
	move.w	(CAMERA_Y_POS).w,d0	; $01BC10
	addi.w	#$8,d0	; $01BC14
	cmp.w	(CAMERA_MAX_Y_POS).w,d0	; $01BC18
	bcs.s	loc_01BC2A	; $01BC1C
	btst	#$1,($FFFFB02A).w	; $01BC1E
	beq.s	loc_01BC2A	; $01BC24
	add.w	d1,d1	; $01BC26
	add.w	d1,d1	; $01BC28
loc_01BC2A:
	add.w	d1,(CAMERA_MAX_Y_POS).w	; $01BC2A
	move.b	#$1,(CAMERA_MAX_Y_POS_CHANGING).w	; $01BC2E
	rts	; $01BC34
LevelResizeArray:
	dc.w AIZ1_Resize-LevelResizeArray	; $01BC36
	dc.w AIZ2_Resize-LevelResizeArray	; $01BC38
	dc.w HCZ1_Resize-LevelResizeArray	; $01BC3A
	dc.w HCZ2_Resize-LevelResizeArray	; $01BC3C
	dc.w MGZ1_Resize-LevelResizeArray	; $01BC3E
	dc.w MGZ1_Resize-LevelResizeArray	; $01BC40
	dc.w CNZ1_Resize-LevelResizeArray	; $01BC42
	dc.w CNZ1_Resize-LevelResizeArray	; $01BC44
	dc.w CNZ1_Resize-LevelResizeArray	; $01BC46
	dc.w CNZ1_Resize-LevelResizeArray	; $01BC48
	dc.w ICZ1_Resize-LevelResizeArray	; $01BC4A
	dc.w ICZ2_Resize-LevelResizeArray	; $01BC4C
	dc.w LBZ1_Resize-LevelResizeArray	; $01BC4E
	dc.w LBZ2_Resize-LevelResizeArray	; $01BC50
	dc.w No_Resize-LevelResizeArray	; $01BC52
	dc.w No_Resize-LevelResizeArray	; $01BC54
	dc.w No_Resize-LevelResizeArray	; $01BC56
	dc.w No_Resize-LevelResizeArray	; $01BC58
	dc.w No_Resize-LevelResizeArray	; $01BC5A
	dc.w No_Resize-LevelResizeArray	; $01BC5C
	dc.w No_Resize-LevelResizeArray	; $01BC5E
	dc.w No_Resize-LevelResizeArray	; $01BC60
	dc.w No_Resize-LevelResizeArray	; $01BC62
	dc.w No_Resize-LevelResizeArray	; $01BC64
	dc.w No_Resize-LevelResizeArray	; $01BC66
	dc.w No_Resize-LevelResizeArray	; $01BC68
	dc.w No_Resize-LevelResizeArray	; $01BC6A
	dc.w No_Resize-LevelResizeArray	; $01BC6C
	dc.w No_Resize-LevelResizeArray	; $01BC6E
	dc.w No_Resize-LevelResizeArray	; $01BC70
	dc.w No_Resize-LevelResizeArray	; $01BC72
	dc.w No_Resize-LevelResizeArray	; $01BC74
	dc.w No_Resize-LevelResizeArray	; $01BC76
	dc.w No_Resize-LevelResizeArray	; $01BC78
	dc.w No_Resize-LevelResizeArray	; $01BC7A
	dc.w No_Resize-LevelResizeArray	; $01BC7C
	dc.w No_Resize-LevelResizeArray	; $01BC7E
	dc.w No_Resize-LevelResizeArray	; $01BC80
	dc.w No_Resize-LevelResizeArray	; $01BC82
	dc.w No_Resize-LevelResizeArray	; $01BC84
	dc.w No_Resize-LevelResizeArray	; $01BC86
	dc.w No_Resize-LevelResizeArray	; $01BC88
	dc.w No_Resize-LevelResizeArray	; $01BC8A
	dc.w No_Resize-LevelResizeArray	; $01BC8C
	dc.w No_Resize-LevelResizeArray	; $01BC8E
	dc.w No_Resize-LevelResizeArray	; $01BC90
	dc.w No_Resize-LevelResizeArray	; $01BC92
	dc.w No_Resize-LevelResizeArray	; $01BC94
AIZ1_Resize:
	moveq	#$0,d0	; $01BC96
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01BC98
	move.w	off_01BCA4(pc,d0.w),d0	; $01BC9C
	jmp	off_01BCA4(pc,d0.w)	; $01BCA0
off_01BCA4:
	dc.w loc_01BCAE-off_01BCA4	; $01BCA4
	dc.w loc_01BCFA-off_01BCA4	; $01BCA6
	dc.w loc_01BD7A-off_01BCA4	; $01BCA8
	dc.w loc_01BDCE-off_01BCA4	; $01BCAA
	dc.w loc_01BE0A-off_01BCA4	; $01BCAC
loc_01BCAE:
	move.b	#$1,(AIZ1_PALETTE_CYCLE_FLAG).w	; $01BCAE
	cmpi.w	#$1000,(CAMERA_X_POS).w	; $01BCB4
	bcs.s	locret_01BCF8	; $01BCBA
	move.b	#$0,(AIZ1_PALETTE_CYCLE_FLAG).w	; $01BCBC
	move.w	(CAMERA_X_POS).w,(CAMERA_MIN_X_POS).w	; $01BCC2
	cmpi.w	#$1308,(CAMERA_X_POS).w	; $01BCC8
	bcs.s	locret_01BCF8	; $01BCCE
	tst.b	(LAST_STAR_POST_HIT).w	; $01BCD0
	bne.s	loc_01BCE6	; $01BCD4
	cmpi.w	#$2,(PLAYER_MODE).w	; $01BCD6
	bcc.s	loc_01BCE6	; $01BCDC
	moveq	#$B,d0	; $01BCDE
	jsr	(loc_001984).l	; $01BCE0
loc_01BCE6:
	moveq	#$2A,d0	; $01BCE6
	jsr	(loc_003510).l	; $01BCE8
	move.w	#$2,(TAILS_CPU_ROUTINE).w	; $01BCEE
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BCF4
locret_01BCF8:
	rts	; $01BCF8
loc_01BCFA:
	move.w	#$1308,(CAMERA_MIN_X_POS).w	; $01BCFA
	cmpi.w	#$1400,(CAMERA_X_POS).w	; $01BD00
	bcs.s	locret_01BD78	; $01BD06
	tst.b	(LAST_STAR_POST_HIT).w	; $01BD08
	bne.s	loc_01BD4C	; $01BD0C
	cmpi.w	#$2,(PLAYER_MODE).w	; $01BD0E
	bcc.s	loc_01BD4C	; $01BD14
	lea	($3A458A).l,a1	; $01BD16
	lea	($FFFF9268).w,a2	; $01BD1C
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $01BD20
	lea	($3A944E).l,a1	; $01BD26
	move.w	#$17C0,d2	; $01BD2C
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01BD30
	st	(EVENTS_FG_5).w	; $01BD36
	move.w	#$500,(ANIM_COUNTERS).w	; $01BD3A
	move.w	#$500,($FFFFF7F2).w	; $01BD40
	move.w	#$500,($FFFFF7F4).w	; $01BD46
loc_01BD4C:
	move.b	#$1,(LAST_STAR_POST_HIT).w	; $01BD4C
	move.w	#$13A0,(SAVED_X_POS).w	; $01BD52
	move.w	#$41A,(SAVED_Y_POS).w	; $01BD58
	jsr	(Save_Level_Data).l	; $01BD5E
	move.l	#$0,(SAVED_TIMER).w	; $01BD64
	moveq	#$8,d0	; $01BD6C
	jsr	(loc_001984).l	; $01BD6E
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BD74
locret_01BD78:
	rts	; $01BD78
loc_01BD7A:
	lea	(word_01BE12).l,a1	; $01BD7A
	bsr.w	Resize_MaxYFromX	; $01BD80
	move.w	#$0,(CAMERA_MIN_Y_POS).w	; $01BD84
	move.w	#$20E,($FFFFFC5E).w	; $01BD8A
	cmpi.w	#$2B00,(CAMERA_X_POS).w	; $01BD90
	bcs.s	loc_01BD9E	; $01BD96
	move.w	#$4,($FFFFFC5E).w	; $01BD98
loc_01BD9E:
	cmpi.w	#$2C00,(CAMERA_X_POS).w	; $01BD9E
	bcs.s	loc_01BDAC	; $01BDA4
	move.w	#$2E0,(CAMERA_MIN_Y_POS).w	; $01BDA6
loc_01BDAC:
	cmpi.w	#$2D80,(CAMERA_X_POS).w	; $01BDAC
	bcs.s	locret_01BDCC	; $01BDB2
	move.w	#$C02,($FFFFFC5E).w	; $01BDB4
	move.w	#$2D80,(CAMERA_MIN_X_POS).w	; $01BDBA
	moveq	#$5A,d0	; $01BDC0
	jsr	(loc_001984).l	; $01BDC2
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BDC8
locret_01BDCC:
	rts	; $01BDCC
loc_01BDCE:
	lea	(word_01BE12).l,a1	; $01BDCE
	bsr.w	Resize_MaxYFromX	; $01BDD4
	move.w	(CAMERA_X_POS).w,(CAMERA_MIN_X_POS).w	; $01BDD8
	cmpi.w	#$2E00,(CAMERA_X_POS).w	; $01BDDE
	bcs.s	locret_01BE08	; $01BDE4
	tst.b	(KOS_MODULES_LEFT).w	; $01BDE6
	bne.s	locret_01BE08	; $01BDEA
	lea	($3AF5D0).l,a1	; $01BDEC
	move.w	#$A000,d2	; $01BDF2
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01BDF6
	moveq	#$C,d0	; $01BDFC
	jsr	(loc_001984).l	; $01BDFE
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BE04
locret_01BE08:
	rts	; $01BE08
loc_01BE0A:
	move.w	(CAMERA_X_POS).w,(CAMERA_MIN_X_POS).w	; $01BE0A
	rts	; $01BE10
word_01BE12:
	dc.b $83,$90,$16,$50,$83,$B0,$1B,$00,$84,$30,$20,$00,$84,$C0,$2B,$00	; $01BE12 data
	dc.b $83,$B0,$2D,$80,$82,$E0,$FF,$FF	; $01BE22 data
AIZ2_Resize:
	moveq	#$0,d0	; $01BE2A
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01BE2C
	move.w	off_01BE38(pc,d0.w),d0	; $01BE30
	jmp	off_01BE38(pc,d0.w)	; $01BE34
off_01BE38:
	dc.w AIZ2_Resize1-off_01BE38	; $01BE38
	dc.w AIZ2_Resize2-off_01BE38	; $01BE3A
	dc.w AIZ2_Resize3-off_01BE38	; $01BE3C
	dc.w AIZ2_Resize4-off_01BE38	; $01BE3E
	dc.w AIZ2_Resize5-off_01BE38	; $01BE40
	dc.w AIZ2_Resize6-off_01BE38	; $01BE42
	dc.w AIZ2_Resize7-off_01BE38	; $01BE44
	dc.w AIZ2_Resize8-off_01BE38	; $01BE46
	dc.w AIZ2_ResizeEnd-off_01BE38	; $01BE48
AIZ2_Resize1:
	cmpi.w	#$380,(CAMERA_X_POS).w	; $01BE4A
	bcs.s	locret_01BE80	; $01BE50
	move.w	#$4F0,d0	; $01BE52
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BE56
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BE5A
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BE5E
	cmpi.w	#$1,(APPARENT_ZONE).w	; $01BE62
	bne.s	locret_01BE80	; $01BE68
	move.w	#$590,d0	; $01BE6A
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BE6E
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BE72
	move.w	#$F50,(CAMERA_MIN_X_POS).w	; $01BE76
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BE7C
locret_01BE80:
	rts	; $01BE80
AIZ2_Resize2:
	cmpi.w	#$300,(CAMERA_Y_POS).w	; $01BE82
	bcc.s	loc_01BED6	; $01BE88
	move.w	#$590,d0	; $01BE8A
	cmpi.w	#$ED0,(CAMERA_X_POS).w	; $01BE8E
	bcs.s	loc_01BE9A	; $01BE94
	move.w	#$2B8,d0	; $01BE96
loc_01BE9A:
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BE9A
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BE9E
	cmpi.w	#$F50,(CAMERA_X_POS).w	; $01BEA2
	bcs.s	locret_01BED4	; $01BEA8
	move.w	#$F50,(CAMERA_MIN_X_POS).w	; $01BEAA
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01BEB0
	bne.s	loc_01BED0	; $01BEB4
	jsr	(Create_New_Sprite_01B450).l	; $01BEB6
	bne.s	loc_01BED0	; $01BEBC
	move.l	#$47E42,(a1)	; $01BEBE
	move.w	#$11F0,$10(a1)	; $01BEC4
	move.w	#$289,$14(a1)	; $01BECA
loc_01BED0:
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BED0
locret_01BED4:
	rts	; $01BED4
loc_01BED6:
	move.w	#$590,d0	; $01BED6
	cmpi.w	#$ED0,(CAMERA_X_POS).w	; $01BEDA
	bcs.s	loc_01BEE6	; $01BEE0
	move.w	#$450,d0	; $01BEE2
loc_01BEE6:
	cmpi.w	#$11A0,(CAMERA_X_POS).w	; $01BEE6
	bcs.s	loc_01BEFE	; $01BEEC
	move.w	#$820,d0	; $01BEEE
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BEF2
	move.w	#$F80,(TARGET_WATER_LEVEL).w	; $01BEF6
	rts	; $01BEFC
loc_01BEFE:
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BEFE
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BF02
	rts	; $01BF06
AIZ2_Resize3:
	cmpi.w	#$1500,(CAMERA_X_POS).w	; $01BF08
	bcs.s	locret_01BF20	; $01BF0E
	move.w	#$630,(CAMERA_MAX_Y_POS).w	; $01BF10
	move.w	#$630,(CAMERA_TARGET_MAX_Y_POS).w	; $01BF16
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BF1C
locret_01BF20:
	rts	; $01BF20
AIZ2_Resize4:
	cmpi.w	#$3C00,(CAMERA_X_POS).w	; $01BF22
	bcs.s	locret_01BF70	; $01BF28
	tst.b	(KOS_MODULES_LEFT).w	; $01BF2A
	bne.s	locret_01BF70	; $01BF2E
	lea	($3B1372).l,a1	; $01BF30
	lea	($FFFF9AB8).w,a2	; $01BF36
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $01BF3A
	lea	($3B48C6).l,a1	; $01BF40
	move.w	#$3F80,d2	; $01BF46
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01BF4A
	lea	($399CC4).l,a1	; $01BF50
	move.w	#$A000,d2	; $01BF56
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01BF5A
	moveq	#$30,d0	; $01BF60
	jsr	(loc_003510).l	; $01BF62
	st	(EVENTS_FG_5).w	; $01BF68
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BF6C
locret_01BF70:
	rts	; $01BF70
AIZ2_Resize5:
	cmpi.w	#$3F00,(CAMERA_X_POS).w	; $01BF72
	bcs.s	locret_01BF8A	; $01BF78
	move.w	#$15A,d0	; $01BF7A
	move.w	d0,(CAMERA_MIN_Y_POS).w	; $01BF7E
	move.w	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $01BF82
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BF86
locret_01BF8A:
	rts	; $01BF8A
AIZ2_Resize6:
	cmpi.w	#$4000,(CAMERA_X_POS).w	; $01BF8C
	bcs.s	locret_01BFA4	; $01BF92
	move.w	#$15A,d0	; $01BF94
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01BF98
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01BF9C
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BFA0
locret_01BFA4:
	rts	; $01BFA4
AIZ2_Resize7:
	cmpi.w	#$4160,(CAMERA_X_POS).w	; $01BFA6
	bcs.s	locret_01BFB6	; $01BFAC
	st	(EVENTS_FG_4).w	; $01BFAE
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BFB2
locret_01BFB6:
	rts	; $01BFB6
AIZ2_Resize8:
	cmpi.w	#$4780,(CAMERA_X_POS).w	; $01BFB8
	bcs.s	locret_01BFC4	; $01BFBE
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BFC0
locret_01BFC4:
	rts	; $01BFC4
AIZ2_ResizeEnd:
	rts	; $01BFC6
HCZ1_Resize:
	moveq	#$0,d0	; $01BFC8
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01BFCA
	move.w	off_01BFD6(pc,d0.w),d0	; $01BFCE
	jmp	off_01BFD6(pc,d0.w)	; $01BFD2
off_01BFD6:
	dc.w loc_01BFDC-off_01BFD6	; $01BFD6
	dc.w loc_01C002-off_01BFD6	; $01BFD8
	dc.w locret_01C03E-off_01BFD6	; $01BFDA
loc_01BFDC:
	cmpi.w	#$360,(CAMERA_X_POS).w	; $01BFDC
	bcc.s	locret_01C000	; $01BFE2
	cmpi.w	#$3E0,(CAMERA_Y_POS).w	; $01BFE4
	bcs.s	locret_01C000	; $01BFEA
	lea	($FFFFFC70).w,a1	; $01BFEC
	move.w	#$B80,(a1)+	; $01BFF0
	move.w	#$240,(a1)+	; $01BFF4
	move.w	#$220,(a1)+	; $01BFF8
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01BFFC

 if * <> $1C000
  fatal "Section size changed: General/Objects/Objects_01A000.asm"
 endif
