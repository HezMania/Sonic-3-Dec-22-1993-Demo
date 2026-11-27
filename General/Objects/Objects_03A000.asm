; ROM $03A000-$03C000 (end exclusive)
 if * <> $3A000
  fatal "Section start moved: General/Objects/Objects_03A000.asm"
 endif

	jmp	(Draw_Sprite_01A5CE).l	; $03A000
loc_03A006:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A006
sub_03A00C:
	move.w	#$D480,d4	; $03A00C
	move.l	#$347850,d6	; $03A010
	lea	($348128).l,a2	; $03A016
	bra.s	loc_03A02E	; $03A01C
sub_03A01E:
	move.w	#$D000,d4	; $03A01E
	move.l	#$345010,d6	; $03A022
	lea	($347F8A).l,a2	; $03A028
loc_03A02E:
	moveq	#$0,d0	; $03A02E
	move.b	$22(a0),d0	; $03A030
	cmp.b	$32(a0),d0	; $03A034
	beq.s	locret_03A072	; $03A038
	move.b	d0,$32(a0)	; $03A03A
	add.w	d0,d0	; $03A03E
	adda.w	$0(a2,d0.w),a2	; $03A040
	move.w	(a2)+,d5	; $03A044
	subq.w	#1,d5	; $03A046
	bmi.s	locret_03A072	; $03A048
loc_03A04A:
	moveq	#$0,d1	; $03A04A
	move.w	(a2)+,d1	; $03A04C
	move.w	d1,d3	; $03A04E
	lsr.w	#8,d3	; $03A050
	andi.w	#$F0,d3	; $03A052
	addi.w	#$10,d3	; $03A056
	andi.w	#$FFF,d1	; $03A05A
	lsl.l	#5,d1	; $03A05E
	add.l	d6,d1	; $03A060
	move.w	d4,d2	; $03A062
	add.w	d3,d4	; $03A064
	add.w	d3,d4	; $03A066
	jsr	(Process_DMA_Queue).l	; $03A068
	dbf	d5,loc_03A04A	; $03A06E
locret_03A072:
	rts	; $03A072
Obj_LevelIntroICZ1:
	lea	(PLAYER_1).w,a1	; $03A074
	move.w	#$800,$18(a1)	; $03A078
	move.w	#$280,$1A(a1)	; $03A07E
	move.w	#$800,$1C(a1)	; $03A084
	bset	#$1,$2A(a1)	; $03A08A
	move.b	#$0,$40(a1)	; $03A090
	move.b	#$E,$1E(a1)	; $03A096
	move.b	#$7,$1F(a1)	; $03A09C
	move.b	#$2,$20(a1)	; $03A0A2
	bset	#$2,$2A(a1)	; $03A0A8
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A0AE
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A0B4
	move.w	#$0,(CTRL_1_HELD).w	; $03A0BA
	move.b	#$0,$22(a1)	; $03A0C0
	move.b	#$3,$2E(a1)	; $03A0C6
	move.b	#$1E,$24(a0)	; $03A0CC
	move.l	#$348020,$C(a0)	; $03A0D2
	move.w	#$6A4,$A(a0)	; $03A0DA
	move.w	#$80,$8(a0)	; $03A0E0
	move.b	#$20,$7(a0)	; $03A0E6
	move.b	#$20,$6(a0)	; $03A0EC
	move.b	#$4,$4(a0)	; $03A0F2
	move.b	#$8,$22(a0)	; $03A0F8
	move.w	#$C0,$10(a0)	; $03A0FE
	move.w	#$170,$14(a0)	; $03A104
	move.l	#loc_03A110,(a0)	; $03A10A
loc_03A110:
	subq.b	#1,$24(a0)	; $03A110
	bne.s	loc_03A126	; $03A114
	lea	(PLAYER_1).w,a2	; $03A116
	move.b	#$0,$2E(a2)	; $03A11A
	move.l	#loc_03A126,(a0)	; $03A120
loc_03A126:
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A126
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A12C
	lea	(PLAYER_1).w,a2	; $03A132
	cmpi.w	#$C0,$10(a2)	; $03A136
	bcs.s	loc_03A156	; $03A13C
	move.w	#$FA00,$1A(a0)	; $03A13E
	move.w	#$400,$18(a2)	; $03A144
	move.w	#$F800,$1A(a2)	; $03A14A
	move.l	#loc_03A162,(a0)	; $03A150
loc_03A156:
	jsr	(sub_03A00C).l	; $03A156
	jmp	(Draw_Sprite_01A5CE).l	; $03A15C
loc_03A162:
	lea	(PLAYER_1).w,a2	; $03A162
	move.w	$10(a2),$10(a0)	; $03A166
	subq.b	#1,$24(a0)	; $03A16C
	bpl.s	loc_03A18A	; $03A170
	move.b	#$1,$24(a0)	; $03A172
	addq.b	#1,$22(a0)	; $03A178
	cmpi.b	#$9,$22(a0)	; $03A17C
	bcs.s	loc_03A18A	; $03A182
	move.b	#$1,$22(a0)	; $03A184
loc_03A18A:
	cmpi.w	#$184,$10(a2)	; $03A18A
	bcs.s	loc_03A1CE	; $03A190
	move.b	#$0,$22(a2)	; $03A192
	move.b	#$2,$2E(a2)	; $03A198
	jsr	(Create_New_Sprite3_01B458).l	; $03A19E
	bne.w	loc_03A1C6	; $03A1A4
	move.l	#loc_039D7E,(a1)	; $03A1A8
	move.w	$10(a2),$10(a1)	; $03A1AE
	move.w	$14(a2),$14(a1)	; $03A1B4
	move.w	$18(a2),$18(a1)	; $03A1BA
	move.w	$1A(a2),$1A(a1)	; $03A1C0
loc_03A1C6:
	move.l	#loc_03A1DE,(a0)	; $03A1C6
	rts	; $03A1CC
loc_03A1CE:
	jsr	(MoveSprite2_01A5A4).l	; $03A1CE
	addi.w	#$28,$1A(a0)	; $03A1D4
	bra.w	loc_03A156	; $03A1DA
loc_03A1DE:
	lea	(PLAYER_1).w,a2	; $03A1DE
	move.w	$10(a2),$10(a0)	; $03A1E2
	move.w	$14(a2),$14(a0)	; $03A1E8
	move.w	(CTRL_1_HELD).w,d0	; $03A1EE
	andi.w	#$F0F0,d0	; $03A1F2
	move.w	d0,(CTRL_1_HELD_LOGICAL).w	; $03A1F6
	tst.b	$2E(a2)	; $03A1FA
	bne.s	locret_03A234	; $03A1FE
	move.b	#$0,(CTRL_1_LOCKED).w	; $03A200
	move.l	#loc_03A236,(a0)	; $03A206
	addi.w	#$14,$14(a0)	; $03A20C
	move.w	#$FE00,$18(a0)	; $03A212
	move.w	#$FC00,$1A(a0)	; $03A218
	move.b	#$84,$4(a0)	; $03A21E
	move.b	#$1,$22(a0)	; $03A224
	move.b	#$1,$24(a0)	; $03A22A
	bra.w	loc_03A156	; $03A230
locret_03A234:
	rts	; $03A234
loc_03A236:
	tst.b	$4(a0)	; $03A236
	bmi.s	loc_03A242	; $03A23A
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A23C
loc_03A242:
	subq.b	#1,$24(a0)	; $03A242
	bpl.s	loc_03A260	; $03A246
	move.b	#$1,$24(a0)	; $03A248
	addq.b	#1,$22(a0)	; $03A24E
	cmpi.b	#$9,$22(a0)	; $03A252
	bcs.s	loc_03A260	; $03A258
	move.b	#$1,$22(a0)	; $03A25A
loc_03A260:
	jsr	(MoveSprite2_01A5A4).l	; $03A260
	addi.w	#$28,$1A(a0)	; $03A266
	bra.w	loc_03A156	; $03A26C
loc_03A270:
	move.l	#loc_03A276,(a0)	; $03A270
loc_03A276:
	movea.w	$30(a0),a3	; $03A276
	lea	(PLAYER_1).w,a2	; $03A27A
	tst.b	$2E(a2)	; $03A27E
	bne.s	loc_03A28A	; $03A282
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A284
loc_03A28A:
	btst	#$1,$2A(a2)	; $03A28A
	bne.s	locret_03A2B2	; $03A290
	bsr.s	sub_03A2B4	; $03A292
	bsr.s	sub_03A2B4	; $03A294
	cmpi.b	#$7,$22(a3)	; $03A296
	beq.s	loc_03A2A6	; $03A29C
	cmpi.b	#$8,$22(a3)	; $03A29E
	bne.s	locret_03A2B2	; $03A2A4
loc_03A2A6:
	bsr.s	sub_03A2B4	; $03A2A6
	bsr.s	sub_03A2B4	; $03A2A8
	bsr.s	sub_03A2B4	; $03A2AA
	bsr.s	sub_03A2B4	; $03A2AC
	bsr.s	sub_03A2B4	; $03A2AE
	bsr.s	sub_03A2B4	; $03A2B0
locret_03A2B2:
	rts	; $03A2B2
sub_03A2B4:
	jsr	(Create_New_Sprite3_01B458).l	; $03A2B4
	bne.w	locret_03A334	; $03A2BA
	move.l	#loc_03A336,(a1)	; $03A2BE
	move.w	#$6B8,$A(a1)	; $03A2C4
	move.l	#$3A368,$C(a1)	; $03A2CA
	move.w	#$100,$8(a1)	; $03A2D2
	move.b	#$4,$7(a1)	; $03A2D8
	move.b	#$4,$6(a1)	; $03A2DE
	move.b	#$84,$4(a1)	; $03A2E4
	move.w	#$1,$20(a1)	; $03A2EA
	move.w	$10(a2),$10(a1)	; $03A2F0
	move.w	$14(a2),$14(a1)	; $03A2F6
	addi.w	#$14,$14(a1)	; $03A2FC
	jsr	(loc_001FAE).l	; $03A302
	move.l	d0,d1	; $03A308
	andi.w	#$1FF,d0	; $03A30A
	neg.w	d0	; $03A30E
	subi.w	#$200,$1A(a1)	; $03A310
	move.w	d0,$1A(a1)	; $03A316
	move.w	#$FF00,$18(a1)	; $03A31A
	move.l	d1,d0	; $03A320
	andi.w	#$F,d0	; $03A322
	sub.w	d0,$10(a1)	; $03A326
	swap	d0	; $03A32A
	andi.w	#$F,d0	; $03A32C
	sub.w	d0,$14(a1)	; $03A330
locret_03A334:
	rts	; $03A334
loc_03A336:
	tst.b	$4(a0)	; $03A336
	bpl.s	loc_03A35A	; $03A33A
	jsr	(MoveSprite2_01A5A4).l	; $03A33C
	lea	(Ani_SnowboardDust).l,a1	; $03A342
	jsr	(Animate_Sprite_01A5E4).l	; $03A348
	tst.b	$5(a0)	; $03A34E
	bne.s	loc_03A35A	; $03A352
	jmp	(Draw_Sprite_01A5CE).l	; $03A354
loc_03A35A:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A35A
Ani_SnowboardDust:
	dc.b $00,$02	; $03A360 data
byte_03A362:
	dc.b $00,$00,$01,$02,$03,$FC	; $03A362 data
Map_SnowboardDust:
	dc.b $00,$08,$00,$10,$00,$18,$00,$20	; $03A368 data
word_03A370:
	dc.b $00,$01,$FC,$00,$00,$00,$FF,$FC	; $03A370 data
word_03A378:
	dc.b $00,$01,$FC,$00,$00,$01,$FF,$FC	; $03A378 data
word_03A380:
	dc.b $00,$01,$FC,$00,$00,$02,$FF,$FC	; $03A380 data
word_03A388:
	dc.b $00,$01,$FC,$00,$00,$03,$FF,$FC	; $03A388 data
ArtNem_SnowboardDust:
	binclude "General/Sprites/Snowboard/Snowboard Dust.bin"	; whole_file_exact_match
Obj_LevelIntro_PlayerLaunchFromGround:
	move.l	#loc_03A410,(a0)	; $03A3D0
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A3D6
	move.b	#$1,(CTRL_2_LOCKED).w	; $03A3DC
	moveq	#$0,d0	; $03A3E2
	move.w	d0,(CTRL_1_HELD_LOGICAL).w	; $03A3E4
	move.w	d0,(CTRL_1_HELD).w	; $03A3E8
	move.w	d0,(CTRL_2_HELD_LOGICAL).w	; $03A3EC
	move.w	d0,(CTRL_2_HELD).w	; $03A3F0
	move.b	#$1E,$24(a0)	; $03A3F4
	lea	(PLAYER_1).w,a1	; $03A3FA
	bsr.s	sub_03A408	; $03A3FE
	lea	(PLAYER_2).w,a1	; $03A400
	tst.l	(a1)	; $03A404
	beq.s	locret_03A40E	; $03A406
sub_03A408:
	move.b	#$3,$2E(a1)	; $03A408
locret_03A40E:
	rts	; $03A40E
loc_03A410:
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A410
	move.b	#$1,(CTRL_2_LOCKED).w	; $03A416
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A41C
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $03A422
	subq.b	#1,$24(a0)	; $03A428
	beq.s	loc_03A430	; $03A42C
	rts	; $03A42E
loc_03A430:
	move.l	#loc_03A462,(a0)	; $03A430
	lea	(PLAYER_1).w,a1	; $03A436
	bsr.s	sub_03A444	; $03A43A
	lea	(PLAYER_2).w,a1	; $03A43C
	tst.l	(a1)	; $03A440
	beq.s	locret_03A460	; $03A442
sub_03A444:
	move.w	#$F500,$1A(a1)	; $03A444
	bset	#$1,$2A(a1)	; $03A44A
	clr.b	$40(a1)	; $03A450
	move.b	#$10,$20(a1)	; $03A454
	move.b	#$1,$2E(a1)	; $03A45A
locret_03A460:
	rts	; $03A460
loc_03A462:
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A462
	move.b	#$1,(CTRL_2_LOCKED).w	; $03A468
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A46E
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $03A474
	lea	(PLAYER_1).w,a2	; $03A47A
	cmpi.w	#$5C0,$14(a2)	; $03A47E
	bcc.s	loc_03A4CC	; $03A484
	move.b	#$0,$2E(a2)	; $03A486
	move.w	#$400,($FFFFCC74).w	; $03A48C
	move.w	#$5C0,($FFFFCC68).w	; $03A492
	lea	(PLAYER_2).w,a2	; $03A498
	tst.l	(a2)	; $03A49C
	beq.s	loc_03A4B2	; $03A49E
	move.b	#$0,$2E(a2)	; $03A4A0
	move.w	#$400,($FFFFCCBE).w	; $03A4A6
	move.w	#$5C0,($FFFFCCB2).w	; $03A4AC
loc_03A4B2:
	moveq	#-$7E,d0	; $03A4B2
	jsr	(loc_00160A).l	; $03A4B4
	move.b	#$0,(CTRL_1_LOCKED).w	; $03A4BA
	move.b	#$0,(CTRL_2_LOCKED).w	; $03A4C0
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A4C6
loc_03A4CC:
	bsr.s	sub_03A4D6	; $03A4CC
	lea	(PLAYER_2).w,a2	; $03A4CE
	tst.l	(a2)	; $03A4D2
	beq.s	locret_03A4F4	; $03A4D4
sub_03A4D6:
	move.w	$18(a2),d0	; $03A4D6
	ext.l	d0	; $03A4DA
	lsl.l	#8,d0	; $03A4DC
	add.l	d0,$10(a2)	; $03A4DE
	move.w	$1A(a2),d0	; $03A4E2
	addi.w	#$38,$1A(a2)	; $03A4E6
	ext.l	d0	; $03A4EC
	lsl.l	#8,d0	; $03A4EE
	add.l	d0,$14(a2)	; $03A4F0
locret_03A4F4:
	rts	; $03A4F4
Obj_LevelIntroICZ1Tails:
	lea	(PLAYER_1).w,a1	; $03A4F6
	move.w	#$800,$18(a1)	; $03A4FA
	move.w	#$480,$1A(a1)	; $03A500
	move.w	#$800,$1C(a1)	; $03A506
	bset	#$1,$2A(a1)	; $03A50C
	move.b	#$0,$40(a1)	; $03A512
	move.b	#$E,$1E(a1)	; $03A518
	move.b	#$7,$1F(a1)	; $03A51E
	move.b	#$2,$20(a1)	; $03A524
	bset	#$2,$2A(a1)	; $03A52A
	move.b	#$3,$2E(a1)	; $03A530
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A536
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A53C
	move.w	#$0,(CTRL_1_HELD).w	; $03A542
	move.b	#$1E,$24(a0)	; $03A548
	move.l	#loc_03A554,(a0)	; $03A54E
loc_03A554:
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A554
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A55A
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $03A560
	subq.b	#1,$24(a0)	; $03A566
	beq.s	loc_03A56E	; $03A56A
	rts	; $03A56C
loc_03A56E:
	lea	(PLAYER_1).w,a2	; $03A56E
	move.b	#$0,$2E(a2)	; $03A572
	move.l	#loc_03A57E,(a0)	; $03A578
loc_03A57E:
	move.b	#$1,(CTRL_1_LOCKED).w	; $03A57E
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $03A584
	lea	(PLAYER_1).w,a2	; $03A58A
	cmpi.w	#$38F0,$10(a2)	; $03A58E
	bcs.s	locret_03A5CE	; $03A594
	bset	#$1,$2A(a2)	; $03A596
	move.w	#$FE00,$18(a2)	; $03A59C
	move.w	#$FC00,$1A(a2)	; $03A5A2
	move.b	#$19,$20(a2)	; $03A5A8
	move.b	#$0,$2E(a2)	; $03A5AE
	move.b	#$0,(CTRL_1_LOCKED).w	; $03A5B4
	move.w	#$14,(SCREEN_SHAKE_FLAG).w	; $03A5BA
	moveq	#$5F,d0	; $03A5C0
	jsr	(loc_00160A).l	; $03A5C2
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03A5C8
locret_03A5CE:
	rts	; $03A5CE
LevelSetup:
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03A5D0
	clr.l	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03A5D4
	clr.w	(SPECIAL_EVENTS_ROUTINE).w	; $03A5D8
	clr.l	(LEVEL_REPEAT_OFFSET).w	; $03A5DC
	clr.l	(EVENTS_ROUTINE_FG).w	; $03A5E0
	clr.l	(EVENTS_FG_4).w	; $03A5E4
	clr.w	(SCREEN_SHAKE_FLAG).w	; $03A5E8
	clr.l	(SCREEN_SHAKE_OFFSET).w	; $03A5EC
	clr.l	(EVENTS_BG).w	; $03A5F0
	clr.l	($FFFFEED6).w	; $03A5F4
	clr.l	($FFFFEEDA).w	; $03A5F8
	clr.l	($FFFFEEDE).w	; $03A5FC
	move.w	#$FFF,(SCREEN_Y_WRAP_VALUE).w	; $03A600
	move.w	#$FF0,(CAMERA_Y_POS_MASK).w	; $03A606
	move.w	#$7C,(LAYOUT_ROW_INDEX_MASK).w	; $03A60C
	move.w	(CAMERA_X_POS).w,(CAMERA_X_POS_COPY).w	; $03A612
	move.w	(CAMERA_Y_POS).w,(CAMERA_Y_POS_COPY).w	; $03A618
	lea	(PLANE_BUFFER).w,a0	; $03A61E
	lea	(BLOCK_TABLE).w,a2	; $03A622
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03A626
	move.w	#$C000,d7	; $03A62A
	move.w	(CURRENT_ZONE).w,d0	; $03A62E
	ror.b	#2,d0	; $03A632
	lsr.w	#3,d0	; $03A634
	movea.l	LevelSetupArray(pc,d0.w),a1	; $03A636
	jsr	(a1)	; $03A63A
	addq.w	#2,a3	; $03A63C
	move.w	#$E000,d7	; $03A63E
	move.w	(CURRENT_ZONE).w,d0	; $03A642
	ror.b	#2,d0	; $03A646
	lsr.w	#3,d0	; $03A648
	movea.l	Data_03A6AE(pc,d0.w),a1	; $03A64A
	jsr	(a1)	; $03A64E
	move.w	(CAMERA_Y_POS_COPY).w,(V_SCROLL_VALUE_FG).w	; $03A650
	move.w	(CAMERA_Y_POS_BG_COPY).w,(V_SCROLL_VALUE_BG).w	; $03A656
	rts	; $03A65C
ScreenEvents:
	move.w	(CAMERA_X_POS).w,(CAMERA_X_POS_COPY).w	; $03A65E
	move.w	(CAMERA_Y_POS).w,(CAMERA_Y_POS_COPY).w	; $03A664
	lea	(PLANE_BUFFER).w,a0	; $03A66A
	lea	(BLOCK_TABLE).w,a2	; $03A66E
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03A672
	move.w	#$C000,d7	; $03A676
	move.w	(CURRENT_ZONE).w,d0	; $03A67A
	ror.b	#2,d0	; $03A67E
	lsr.w	#3,d0	; $03A680
	movea.l	Data_03A6BA(pc,d0.w),a1	; $03A682
	jsr	(a1)	; $03A686
	addq.w	#2,a3	; $03A688
	move.w	#$E000,d7	; $03A68A
	move.w	(CURRENT_ZONE).w,d0	; $03A68E
	ror.b	#2,d0	; $03A692
	lsr.w	#3,d0	; $03A694
	movea.l	Data_03A6BE(pc,d0.w),a1	; $03A696
	jsr	(a1)	; $03A69A
	move.w	(CAMERA_Y_POS_COPY).w,(V_SCROLL_VALUE_FG).w	; $03A69C
	move.w	(CAMERA_Y_POS_BG_COPY).w,(V_SCROLL_VALUE_BG).w	; $03A6A2
	rts	; $03A6A8
LevelSetupArray:
	dc.b $00,$03,$BE,$2C	; $03A6AA data
Data_03A6AE:
	dc.b $00,$03,$C0,$4C,$00,$03,$C6,$16,$00,$03,$C7,$84	; $03A6AE data
Data_03A6BA:
	dc.b $00,$03,$BE,$34	; $03A6BA data
Data_03A6BE:
	dc.b $00,$03,$C0,$9E,$00,$03,$C6,$1E,$00,$03,$C7,$BC,$00,$03,$D6,$1E	; $03A6BE data
	dc.b $00,$03,$D6,$2E,$00,$03,$D9,$40,$00,$03,$D9,$54,$00,$03,$D6,$2A	; $03A6CE data
	dc.b $00,$03,$D6,$5C,$00,$03,$D9,$48,$00,$03,$D9,$9A,$00,$03,$DB,$B2	; $03A6DE data
	dc.b $00,$03,$DB,$CE,$00,$03,$DD,$A6,$00,$03,$E4,$16,$00,$03,$DB,$BE	; $03A6EE data
	dc.b $00,$03,$DB,$E6,$00,$03,$DD,$B6,$00,$03,$E4,$C6,$00,$03,$E8,$A6	; $03A6FE data
	dc.b $00,$03,$E9,$7E,$00,$03,$ED,$C4,$00,$03,$ED,$E6,$00,$03,$E8,$AE	; $03A70E data
	dc.b $00,$03,$E9,$98,$00,$03,$ED,$CC,$00,$03,$EE,$06,$00,$03,$B9,$90	; $03A71E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A72E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$EE,$82	; $03A73E data
	dc.b $00,$03,$EE,$D2,$00,$03,$F2,$A8,$00,$03,$F2,$B4,$00,$03,$EE,$9C	; $03A74E data
	dc.b $00,$03,$EF,$4C,$00,$03,$F2,$B0,$00,$03,$F3,$2A,$00,$03,$F5,$EA	; $03A75E data
	dc.b $00,$03,$F9,$82,$00,$03,$FB,$64,$00,$03,$FB,$E0,$00,$03,$F6,$5C	; $03A76E data
	dc.b $00,$03,$F9,$AA,$00,$03,$FB,$80,$00,$03,$FC,$14,$00,$04,$02,$EA	; $03A77E data
	dc.b $00,$04,$02,$F6,$00,$04,$02,$EA,$00,$04,$02,$F6,$00,$04,$02,$F2	; $03A78E data
	dc.b $00,$04,$03,$08,$00,$04,$02,$F2,$00,$04,$03,$08,$00,$03,$B9,$90	; $03A79E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A7AE data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$04,$03,$36	; $03A7BE data
	dc.b $00,$04,$03,$4A,$00,$04,$03,$36,$00,$04,$03,$4A,$00,$04,$03,$3E	; $03A7CE data
	dc.b $00,$04,$03,$76,$00,$04,$03,$3E,$00,$04,$03,$76,$00,$03,$B9,$90	; $03A7DE data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A7EE data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A7FE data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A80E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A81E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A82E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A83E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A84E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$CE	; $03A85E data
	dc.b $00,$03,$BA,$5E,$00,$03,$B9,$CE,$00,$03,$BA,$5E,$00,$03,$BA,$1C	; $03A86E data
	dc.b $00,$03,$BA,$D0,$00,$03,$BA,$1C,$00,$03,$BA,$D0,$00,$03,$B9,$CE	; $03A87E data
	dc.b $00,$03,$BA,$64,$00,$03,$B9,$CE,$00,$03,$BA,$64,$00,$03,$BA,$1C	; $03A88E data
	dc.b $00,$03,$BA,$DA,$00,$03,$BA,$1C,$00,$03,$BA,$DA,$00,$03,$B9,$CE	; $03A89E data
	dc.b $00,$03,$BA,$6A,$00,$03,$B9,$CE,$00,$03,$BA,$6A,$00,$03,$BA,$1C	; $03A8AE data
	dc.b $00,$03,$BB,$28,$00,$03,$BA,$1C,$00,$03,$BB,$28,$00,$03,$B9,$CE	; $03A8BE data
	dc.b $00,$03,$BA,$70,$00,$03,$B9,$CE,$00,$03,$BA,$70,$00,$03,$BA,$3E	; $03A8CE data
	dc.b $00,$03,$BA,$E4,$00,$03,$BA,$3E,$00,$03,$BA,$E4,$00,$03,$B9,$CE	; $03A8DE data
	dc.b $00,$03,$BA,$A8,$00,$03,$B9,$CE,$00,$03,$BA,$A8,$00,$03,$BA,$1C	; $03A8EE data
	dc.b $00,$03,$BA,$EE,$00,$03,$BA,$1C,$00,$03,$BA,$EE,$00,$04,$04,$26	; $03A8FE data
	dc.b $00,$04,$04,$BA,$00,$04,$04,$26,$00,$04,$04,$BA,$00,$04,$04,$70	; $03A90E data
	dc.b $00,$04,$04,$CC,$00,$04,$04,$70,$00,$04,$04,$CC,$00,$03,$B9,$90	; $03A91E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A92E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A93E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A94E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A95E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A96E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC,$00,$03,$B9,$90	; $03A97E data
	dc.b $00,$03,$B9,$9C,$00,$03,$B9,$90,$00,$03,$B9,$9C,$00,$03,$B9,$98	; $03A98E data
	dc.b $00,$03,$B9,$AC,$00,$03,$B9,$98,$00,$03,$B9,$AC	; $03A99E data
VInt_DrawLevel:
	lea	($C00000).l,a6	; $03A9AA
	lea	(PLANE_BUFFER).w,a0	; $03A9B0
VInt_DrawLevel_2:
	move.w	(a0),d0	; $03A9B4
	beq.s	VInt_DrawLevel_Done	; $03A9B6
	clr.w	(a0)+	; $03A9B8
	move.w	(a0)+,d1	; $03A9BA
	bmi.s	VInt_DrawLevel_Col	; $03A9BC
	move.w	#$8F02,d2	; $03A9BE
	move.w	#$80,d3	; $03A9C2
	bra.s	VInt_DrawLevel_Draw	; $03A9C6
VInt_DrawLevel_Col:
	move.w	#$8F80,d2	; $03A9C8
	moveq	#$2,d3	; $03A9CC
	andi.w	#$7FFF,d1	; $03A9CE
VInt_DrawLevel_Draw:
	move.w	d2,$4(a6)	; $03A9D2
	move.w	d0,d2	; $03A9D6
	move.w	d1,d4	; $03A9D8
	bsr.s	VInt_VRAMWrite	; $03A9DA
	move.w	d2,d0	; $03A9DC
	add.w	d3,d0	; $03A9DE
	move.w	d4,d1	; $03A9E0
	bsr.s	VInt_VRAMWrite	; $03A9E2
	bra.s	VInt_DrawLevel_2	; $03A9E4
VInt_DrawLevel_Done:
	move.w	#$8F02,$4(a6)	; $03A9E6
	rts	; $03A9EC
VInt_VRAMWrite:
	swap	d0	; $03A9EE
	clr.w	d0	; $03A9F0
	swap	d0	; $03A9F2
	lsl.l	#2,d0	; $03A9F4
	lsr.w	#2,d0	; $03A9F6
	ori.w	#$4000,d0	; $03A9F8
	swap	d0	; $03A9FC
	move.l	d0,$4(a6)	; $03A9FE
loc_03AA02:
	move.l	(a0)+,(a6)	; $03AA02
	dbf	d1,loc_03AA02	; $03AA04
	rts	; $03AA08
SpecialVInt_VRAMRead:
	swap	d0	; $03AA0A
	clr.w	d0	; $03AA0C
	swap	d0	; $03AA0E
	lsl.l	#2,d0	; $03AA10
	lsr.w	#2,d0	; $03AA12
	swap	d0	; $03AA14
	move.l	d0,$4(a6)	; $03AA16
loc_03AA1A:
	move.l	(a6),(a0)+	; $03AA1A
	dbf	d1,loc_03AA1A	; $03AA1C
	rts	; $03AA20
sub_03AA22:
	lea	($C00000).l,a6	; $03AA22
	lea	(PLANE_BUFFER).w,a0	; $03AA28
loc_03AA2C:
	move.w	(a0),d0	; $03AA2C
	beq.s	locret_03AA46	; $03AA2E
	clr.w	(a0)+	; $03AA30
	move.w	(a0)+,d1	; $03AA32
	move.w	d0,d2	; $03AA34
	move.w	d1,d4	; $03AA36
	bsr.s	VInt_VRAMWrite	; $03AA38
	move.w	d2,d0	; $03AA3A
	add.w	($FFFFEEB0).w,d0	; $03AA3C
	move.w	d4,d1	; $03AA40
	bsr.s	VInt_VRAMWrite	; $03AA42
	bra.s	loc_03AA2C	; $03AA44
locret_03AA46:
	rts	; $03AA46
SpecialVInt_Function:
	lea	($C00000).l,a6	; $03AA48
	move.w	(SPECIAL_V_INT_ROUTINE).w,d0	; $03AA4E
	jmp	SpecialVInt_Array(pc,d0.w)	; $03AA52
SpecialVInt_Array:
	rts	; $03AA56
	nop	; $03AA58
	bra.w	SpecialVInt_VScrollOn	; $03AA5A
	bra.w	SpecialVInt_VScrollCopy	; $03AA5E
	bra.w	SpecialVInt_VScrollOff	; $03AA62
	bra.w	SpecialVInt_LBZ2WindowCopy	; $03AA66
	bra.w	SpecialVInt_LBZ2ScrollAClear	; $03AA6A
	bra.w	SpecialVInt_LBZ2ScrollAClear2	; $03AA6E
	bra.w	SpecialVInt_LBZ2WindowClear	; $03AA72
SpecialVInt_VScrollOn:
	move.w	#$8B07,$4(a6)	; $03AA76
	addq.w	#4,(SPECIAL_V_INT_ROUTINE).w	; $03AA7C
SpecialVInt_VScrollCopy:
	lea	($FFFFEEEA).w,a0	; $03AA80
	move.l	#$40000010,$4(a6)	; $03AA84
	moveq	#$13,d0	; $03AA8C
loc_03AA8E:
	move.l	(a0)+,(a6)	; $03AA8E
	dbf	d0,loc_03AA8E	; $03AA90
	rts	; $03AA94
SpecialVInt_VScrollOff:
	move.w	#$8B03,$4(a6)	; $03AA96
	clr.w	(SPECIAL_V_INT_ROUTINE).w	; $03AA9C
	rts	; $03AAA0
SpecialVInt_LBZ2WindowCopy:
	lea	(VRAM_BUFFER).w,a0	; $03AAA2
	move.w	(DRAW_DELAYED_ROWCOUNT).w,d0	; $03AAA6
	addi.w	#$D,d0	; $03AAAA
	andi.w	#$1F,d0	; $03AAAE
	lsl.w	#7,d0	; $03AAB2
	addi.w	#$C000,d0	; $03AAB4
	move.w	d0,d2	; $03AAB8
	addi.w	#$64,d0	; $03AABA
	moveq	#$6,d1	; $03AABE
	jsr	SpecialVInt_VRAMRead(pc)	; $03AAC0
	move.w	d2,d0	; $03AAC4
	moveq	#$18,d1	; $03AAC6
	jsr	SpecialVInt_VRAMRead(pc)	; $03AAC8
	lea	(VRAM_BUFFER).w,a0	; $03AACC
	move.w	(DRAW_DELAYED_ROWCOUNT).w,d0	; $03AAD0
	lsl.w	#7,d0	; $03AAD4
	addi.w	#$8000,d0	; $03AAD6
	moveq	#$1F,d1	; $03AADA
	jsr	VInt_VRAMWrite(pc)	; $03AADC
	subq.w	#1,(DRAW_DELAYED_ROWCOUNT).w	; $03AAE0
	bpl.s	locret_03AAEA	; $03AAE4
	addq.w	#4,(SPECIAL_V_INT_ROUTINE).w	; $03AAE6
locret_03AAEA:
	rts	; $03AAEA
SpecialVInt_LBZ2ScrollAClear:
	move.l	#$49000003,($C00004).l	; $03AAEC
	moveq	#$0,d0	; $03AAF6
	moveq	#$5F,d1	; $03AAF8
loc_03AAFA:
	move.l	d0,(a6)	; $03AAFA
	move.l	d0,(a6)	; $03AAFC
	dbf	d1,loc_03AAFA	; $03AAFE
	move.w	#$8320,$4(a6)	; $03AB02
	move.w	#$9285,$4(a6)	; $03AB08
	clr.w	(SPECIAL_V_INT_ROUTINE).w	; $03AB0E
	rts	; $03AB12
SpecialVInt_LBZ2ScrollAClear2:
	move.l	#$46000003,($C00004).l	; $03AB14
	moveq	#$0,d0	; $03AB1E
	moveq	#$5F,d1	; $03AB20
loc_03AB22:
	move.l	d0,(a6)	; $03AB22
	move.l	d0,(a6)	; $03AB24
	dbf	d1,loc_03AB22	; $03AB26
	addq.w	#4,(SPECIAL_V_INT_ROUTINE).w	; $03AB2A
	rts	; $03AB2E
SpecialVInt_LBZ2WindowClear:
	lea	(VRAM_BUFFER).w,a0	; $03AB30
	move.w	#$829C,d0	; $03AB34
	moveq	#$18,d1	; $03AB38
	jsr	SpecialVInt_VRAMRead(pc)	; $03AB3A
	move.w	#$8280,d0	; $03AB3E
	moveq	#$6,d1	; $03AB42
	jsr	SpecialVInt_VRAMRead(pc)	; $03AB44
	move.l	#$49000003,($C00004).l	; $03AB48
	moveq	#$5,d0	; $03AB52
loc_03AB54:
	lea	(VRAM_BUFFER).w,a0	; $03AB54
	moveq	#$F,d1	; $03AB58
loc_03AB5A:
	move.l	(a0)+,(a6)	; $03AB5A
	move.l	(a0)+,(a6)	; $03AB5C
	dbf	d1,loc_03AB5A	; $03AB5E
	dbf	d0,loc_03AB54	; $03AB62
	move.w	#$9200,$4(a6)	; $03AB66
	clr.w	(SPECIAL_V_INT_ROUTINE).w	; $03AB6C
	rts	; $03AB70
Draw_TileColumn:
	move.w	(a6),d0	; $03AB72
	andi.w	#$FFF0,d0	; $03AB74
	move.w	(a5),d2	; $03AB78
	move.w	d0,(a5)	; $03AB7A
	move.w	d2,d3	; $03AB7C
	sub.w	d0,d2	; $03AB7E
	beq.w	locret_03ACFE	; $03AB80
	tst.b	d2	; $03AB84
	bpl.s	loc_03AB90	; $03AB86
	neg.w	d2	; $03AB88
	move.w	d3,d0	; $03AB8A
	addi.w	#$150,d0	; $03AB8C
loc_03AB90:
	andi.w	#$30,d2	; $03AB90
	cmpi.w	#$10,d2	; $03AB94
	sne	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03AB98
	movem.w	d1/d6,-(a7)	; $03AB9C
	bsr.s	Setup_TileColumnDraw	; $03ABA0
	movem.w	(a7)+,d1/d6	; $03ABA2
	tst.b	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03ABA6
	beq.w	locret_03ACFE	; $03ABAA
	addi.w	#$10,d0	; $03ABAE
	bra.s	Setup_TileColumnDraw	; $03ABB2
Draw_TileColumn2:
	move.w	(a6),d0	; $03ABB4
	andi.w	#$FFF0,d0	; $03ABB6
	move.w	(a5),d2	; $03ABBA
	move.w	d0,(a5)	; $03ABBC
	move.w	d2,d3	; $03ABBE
	sub.w	d0,d2	; $03ABC0
	beq.w	locret_03ACFE	; $03ABC2
	tst.b	d2	; $03ABC6
	bpl.s	loc_03ABD4	; $03ABC8
	neg.w	d2	; $03ABCA
	move.w	d3,d0	; $03ABCC
	addi.w	#$150,d0	; $03ABCE
	swap	d1	; $03ABD2
loc_03ABD4:
	andi.w	#$30,d2	; $03ABD4
	cmpi.w	#$10,d2	; $03ABD8
	sne	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03ABDC
	movem.w	d1/d6,-(a7)	; $03ABE0
	bsr.s	Setup_TileColumnDraw	; $03ABE4
	movem.w	(a7)+,d1/d6	; $03ABE6
	tst.b	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03ABEA
	beq.w	locret_03ACFE	; $03ABEE
	addi.w	#$10,d0	; $03ABF2
Setup_TileColumnDraw:
	move.w	d1,d2	; $03ABF6
	andi.w	#$70,d2	; $03ABF8
	move.w	d1,d3	; $03ABFC
	lsl.w	#4,d3	; $03ABFE
	andi.w	#$F00,d3	; $03AC00
	asr.w	#4,d1	; $03AC04
	move.w	d1,d4	; $03AC06
	asr.w	#1,d1	; $03AC08
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d1	; $03AC0A
	andi.w	#$F,d4	; $03AC0E
	moveq	#$10,d5	; $03AC12
	sub.w	d4,d5	; $03AC14
	move.w	d5,d4	; $03AC16
	sub.w	d6,d5	; $03AC18
	bmi.s	loc_03AC44	; $03AC1A
	move.w	d0,d5	; $03AC1C
	asr.w	#2,d5	; $03AC1E
	andi.w	#$7C,d5	; $03AC20
	add.w	d7,d5	; $03AC24
	add.w	d3,d5	; $03AC26
	move.w	d5,(a0)+	; $03AC28
	move.w	d6,d5	; $03AC2A
	subq.w	#1,d6	; $03AC2C
	move.w	d6,(a0)+	; $03AC2E
	bset	#$7,-$2(a0)	; $03AC30
	lea	(a0),a1	; $03AC36
	add.w	d5,d5	; $03AC38
	add.w	d5,d5	; $03AC3A
	adda.w	d5,a0	; $03AC3C
	jsr	Get_LevelChunkColumn(pc)	; $03AC3E
	bra.s	loc_03AC92	; $03AC42
loc_03AC44:
	neg.w	d5	; $03AC44
	move.w	d5,-(a7)	; $03AC46
	move.w	d0,d5	; $03AC48
	asr.w	#2,d5	; $03AC4A
	andi.w	#$7C,d5	; $03AC4C
	add.w	d7,d5	; $03AC50
	add.w	d3,d5	; $03AC52
	move.w	d5,(a0)+	; $03AC54
	move.w	d4,d6	; $03AC56
	subq.w	#1,d6	; $03AC58
	move.w	d6,(a0)+	; $03AC5A
	bset	#$7,-$2(a0)	; $03AC5C
	lea	(a0),a1	; $03AC62
	add.w	d4,d4	; $03AC64
	add.w	d4,d4	; $03AC66
	adda.w	d4,a0	; $03AC68
	jsr	Get_LevelChunkColumn(pc)	; $03AC6A
	bsr.s	loc_03AC92	; $03AC6E
	move.w	(a7)+,d6	; $03AC70
	move.w	d0,d5	; $03AC72
	asr.w	#2,d5	; $03AC74
	andi.w	#$7C,d5	; $03AC76
	add.w	d7,d5	; $03AC7A
	move.w	d5,(a0)+	; $03AC7C
	move.w	d6,d5	; $03AC7E
	subq.w	#1,d6	; $03AC80
	move.w	d6,(a0)+	; $03AC82
	bset	#$7,-$2(a0)	; $03AC84
	lea	(a0),a1	; $03AC8A
	add.w	d5,d5	; $03AC8C
	add.w	d5,d5	; $03AC8E
	adda.w	d5,a0	; $03AC90
loc_03AC92:
	swap	d7	; $03AC92
loc_03AC94:
	move.w	$0(a5,d2.w),d3	; $03AC94
	move.w	d3,d4	; $03AC98
	andi.w	#$3FF,d3	; $03AC9A
	lsl.w	#3,d3	; $03AC9E
	move.w	$0(a2,d3.w),d5	; $03ACA0
	swap	d5	; $03ACA4
	move.w	$4(a2,d3.w),d5	; $03ACA6
	move.w	$6(a2,d3.w),d7	; $03ACAA
	move.w	$2(a2,d3.w),d3	; $03ACAE
	swap	d3	; $03ACB2
	move.w	d7,d3	; $03ACB4
	btst	#$B,d4	; $03ACB6
	beq.s	loc_03ACCC	; $03ACBA
	eori.l	#$10001000,d5	; $03ACBC
	eori.l	#$10001000,d3	; $03ACC2
	swap	d5	; $03ACC8
	swap	d3	; $03ACCA
loc_03ACCC:
	btst	#$A,d4	; $03ACCC
	beq.s	loc_03ACE0	; $03ACD0
	eori.l	#$8000800,d5	; $03ACD2
	eori.l	#$8000800,d3	; $03ACD8
	exg	d3,d5	; $03ACDE
loc_03ACE0:
	move.l	d5,(a1)+	; $03ACE0
	move.l	d3,(a0)+	; $03ACE2
	addi.w	#$10,d2	; $03ACE4
	andi.w	#$70,d2	; $03ACE8
	bne.s	loc_03ACF6	; $03ACEC
	addq.w	#4,d1	; $03ACEE
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d1	; $03ACF0
	bsr.s	Get_LevelChunkColumn	; $03ACF4
loc_03ACF6:
	dbf	d6,loc_03AC94	; $03ACF6
	swap	d7	; $03ACFA
	clr.w	(a0)	; $03ACFC
locret_03ACFE:
	rts	; $03ACFE
Get_LevelChunkColumn:
	movea.w	$0(a3,d1.w),a4	; $03AD00
	move.w	d0,d3	; $03AD04
	asr.w	#7,d3	; $03AD06
	adda.w	d3,a4	; $03AD08
	moveq	#-$1,d3	; $03AD0A
	clr.w	d3	; $03AD0C
	move.b	(a4),d3	; $03AD0E
	lsl.w	#7,d3	; $03AD10
	move.w	d0,d4	; $03AD12
	asr.w	#3,d4	; $03AD14
	andi.w	#$E,d4	; $03AD16
	add.w	d4,d3	; $03AD1A
	movea.l	d3,a5	; $03AD1C
	rts	; $03AD1E
Draw_TileRow:
	move.w	(a6),d0	; $03AD20
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03AD22
	move.w	(a5),d2	; $03AD26
	move.w	d0,(a5)	; $03AD28
	move.w	d2,d3	; $03AD2A
	sub.w	d0,d2	; $03AD2C
	beq.w	locret_03AE8E	; $03AD2E
	tst.b	d2	; $03AD32
	bpl.s	loc_03AD42	; $03AD34
	neg.w	d2	; $03AD36
	move.w	d3,d0	; $03AD38
	addi.w	#$F0,d0	; $03AD3A
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03AD3E
loc_03AD42:
	andi.w	#$30,d2	; $03AD42
	cmpi.w	#$10,d2	; $03AD46
	sne	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03AD4A
	movem.w	d1/d6,-(a7)	; $03AD4E
	bsr.s	Setup_TileRowDraw	; $03AD52
	movem.w	(a7)+,d1/d6	; $03AD54
	tst.b	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03AD58
	beq.w	locret_03AE8E	; $03AD5C
	addi.w	#$10,d0	; $03AD60
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03AD64
	bra.s	Setup_TileRowDraw	; $03AD68
Draw_TileRow2:
	move.w	(a6),d0	; $03AD6A
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03AD6C
	move.w	(a5),d2	; $03AD70
	move.w	d0,(a5)	; $03AD72
	move.w	d2,d3	; $03AD74
	sub.w	d0,d2	; $03AD76
	beq.w	locret_03AE8E	; $03AD78
	tst.b	d2	; $03AD7C
	bpl.s	loc_03AD8E	; $03AD7E
	neg.w	d2	; $03AD80
	move.w	d3,d0	; $03AD82
	addi.w	#$F0,d0	; $03AD84
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03AD88
	swap	d1	; $03AD8C
loc_03AD8E:
	andi.w	#$30,d2	; $03AD8E
	cmpi.w	#$10,d2	; $03AD92
	sne	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03AD96
	movem.w	d1/d6,-(a7)	; $03AD9A
	bsr.s	Setup_TileRowDraw	; $03AD9E
	movem.w	(a7)+,d1/d6	; $03ADA0
	tst.b	(PLANE_DOUBLE_UPDATE_FLAG).w	; $03ADA4
	beq.w	locret_03AE8E	; $03ADA8
	addi.w	#$10,d0	; $03ADAC
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03ADB0
Setup_TileRowDraw:
	asr.w	#4,d1	; $03ADB4
	move.w	d1,d2	; $03ADB6
	move.w	d1,d4	; $03ADB8
	asr.w	#3,d1	; $03ADBA
	add.w	d2,d2	; $03ADBC
	move.w	d2,d3	; $03ADBE
	andi.w	#$E,d2	; $03ADC0
	add.w	d3,d3	; $03ADC4
	andi.w	#$7C,d3	; $03ADC6
	andi.w	#$1F,d4	; $03ADCA
	moveq	#$20,d5	; $03ADCE
	sub.w	d4,d5	; $03ADD0
	move.w	d5,d4	; $03ADD2
	sub.w	d6,d5	; $03ADD4
	bmi.s	loc_03ADFA	; $03ADD6
	move.w	d0,d5	; $03ADD8
	andi.w	#$F0,d5	; $03ADDA
	lsl.w	#4,d5	; $03ADDE
	add.w	d7,d5	; $03ADE0
	add.w	d3,d5	; $03ADE2
	move.w	d5,(a0)+	; $03ADE4
	move.w	d6,d5	; $03ADE6
	subq.w	#1,d6	; $03ADE8
	move.w	d6,(a0)+	; $03ADEA
	lea	(a0),a1	; $03ADEC
	add.w	d5,d5	; $03ADEE
	add.w	d5,d5	; $03ADF0
	adda.w	d5,a0	; $03ADF2
	jsr	Get_LevelAddrChunkRow(pc)	; $03ADF4
	bra.s	loc_03AE3A	; $03ADF8
loc_03ADFA:
	neg.w	d5	; $03ADFA
	move.w	d5,-(a7)	; $03ADFC
	move.w	d0,d5	; $03ADFE
	andi.w	#$F0,d5	; $03AE00
	lsl.w	#4,d5	; $03AE04
	add.w	d7,d5	; $03AE06
	add.w	d3,d5	; $03AE08
	move.w	d5,(a0)+	; $03AE0A
	move.w	d4,d6	; $03AE0C
	subq.w	#1,d6	; $03AE0E
	move.w	d6,(a0)+	; $03AE10
	lea	(a0),a1	; $03AE12
	add.w	d4,d4	; $03AE14
	add.w	d4,d4	; $03AE16
	adda.w	d4,a0	; $03AE18
	bsr.s	Get_LevelAddrChunkRow	; $03AE1A
	bsr.s	loc_03AE3A	; $03AE1C
	move.w	(a7)+,d6	; $03AE1E
	move.w	d0,d5	; $03AE20
	andi.w	#$F0,d5	; $03AE22
	lsl.w	#4,d5	; $03AE26
	add.w	d7,d5	; $03AE28
	move.w	d5,(a0)+	; $03AE2A
	move.w	d6,d5	; $03AE2C
	subq.w	#1,d6	; $03AE2E
	move.w	d6,(a0)+	; $03AE30
	lea	(a0),a1	; $03AE32
	add.w	d5,d5	; $03AE34
	add.w	d5,d5	; $03AE36
	adda.w	d5,a0	; $03AE38
loc_03AE3A:
	move.w	$0(a5,d2.w),d3	; $03AE3A
	move.w	d3,d4	; $03AE3E
	andi.w	#$3FF,d3	; $03AE40
	lsl.w	#3,d3	; $03AE44
	move.l	$0(a2,d3.w),d5	; $03AE46
	move.l	$4(a2,d3.w),d3	; $03AE4A
	btst	#$B,d4	; $03AE4E
	beq.s	loc_03AE62	; $03AE52
	eori.l	#$10001000,d5	; $03AE54
	eori.l	#$10001000,d3	; $03AE5A
	exg	d3,d5	; $03AE60
loc_03AE62:
	btst	#$A,d4	; $03AE62
	beq.s	loc_03AE78	; $03AE66
	eori.l	#$8000800,d5	; $03AE68
	eori.l	#$8000800,d3	; $03AE6E
	swap	d5	; $03AE74
	swap	d3	; $03AE76
loc_03AE78:
	move.l	d5,(a1)+	; $03AE78
	move.l	d3,(a0)+	; $03AE7A
	addq.w	#2,d2	; $03AE7C
	andi.w	#$E,d2	; $03AE7E
	bne.s	loc_03AE88	; $03AE82
	addq.w	#1,d1	; $03AE84
	bsr.s	Get_ChunkRow	; $03AE86
loc_03AE88:
	dbf	d6,loc_03AE3A	; $03AE88
	clr.w	(a0)	; $03AE8C
locret_03AE8E:
	rts	; $03AE8E
Get_LevelAddrChunkRow:
	move.w	d0,d3	; $03AE90
	asr.w	#5,d3	; $03AE92
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d3	; $03AE94
	movea.w	$0(a3,d3.w),a4	; $03AE98
Get_ChunkRow:
	moveq	#-$1,d3	; $03AE9C
	clr.w	d3	; $03AE9E
	move.b	$0(a4,d1.w),d3	; $03AEA0
	lsl.w	#7,d3	; $03AEA4
	move.w	d0,d4	; $03AEA6
	andi.w	#$70,d4	; $03AEA8
	add.w	d4,d3	; $03AEAC
	movea.l	d3,a5	; $03AEAE
	rts	; $03AEB0
sub_03AEB2:
	asr.w	#3,d1	; $03AEB2
	move.w	d1,d2	; $03AEB4
	asr.w	#4,d1	; $03AEB6
	andi.w	#$E,d2	; $03AEB8
	cmpi.w	#$100,($FFFFEEB0).w	; $03AEBC
	beq.s	loc_03AECC	; $03AEC2
	moveq	#$4,d3	; $03AEC4
	move.w	#$1F80,d4	; $03AEC6
	bra.s	loc_03AED2	; $03AECA
loc_03AECC:
	moveq	#$5,d3	; $03AECC
	move.w	#$1F00,d4	; $03AECE
loc_03AED2:
	move.w	d0,d5	; $03AED2
	lsl.w	d3,d5	; $03AED4
	and.w	d4,d5	; $03AED6
	add.w	d7,d5	; $03AED8
	move.w	d5,(a0)+	; $03AEDA
	move.w	d6,d5	; $03AEDC
	subq.w	#1,d6	; $03AEDE
	move.w	d6,(a0)+	; $03AEE0
	lea	(a0),a1	; $03AEE2
	add.w	d5,d5	; $03AEE4
	add.w	d5,d5	; $03AEE6
	adda.w	d5,a0	; $03AEE8
	jsr	Get_LevelAddrChunkRow(pc)	; $03AEEA
	bra.w	loc_03AE3A	; $03AEEE
Refresh_PlaneFull:
	moveq	#$F,d2	; $03AEF2
loc_03AEF4:
	movem.l	d0/d1/d2/a0,-(a7)	; $03AEF4
	moveq	#$20,d6	; $03AEF8
	jsr	Setup_TileRowDraw(pc)	; $03AEFA
	jsr	VInt_DrawLevel(pc)	; $03AEFE
	movem.l	(a7)+,d0/d1/d2/a0	; $03AF02
	addi.w	#$10,d0	; $03AF06
	dbf	d2,loc_03AEF4	; $03AF0A
	rts	; $03AF0E
Refresh_PlaneTileDeform:
	move.w	(a4)+,d2	; $03AF10
	moveq	#$F,d3	; $03AF12
loc_03AF14:
	cmp.w	d2,d0	; $03AF14
	bmi.s	loc_03AF1E	; $03AF16
	add.w	(a4)+,d2	; $03AF18
	addq.w	#4,a5	; $03AF1A
	bra.s	loc_03AF14	; $03AF1C
loc_03AF1E:
	move.w	(a5),d1	; $03AF1E
	moveq	#$20,d6	; $03AF20
	movem.l	d0/d2/d3/a0/a4/a5,-(a7)	; $03AF22
	jsr	Setup_TileRowDraw(pc)	; $03AF26
	jsr	VInt_DrawLevel(pc)	; $03AF2A
	movem.l	(a7)+,d0/d2/d3/a0/a4/a5	; $03AF2E
	addi.w	#$10,d0	; $03AF32
	dbf	d3,loc_03AF14	; $03AF36
	rts	; $03AF3A
Refresh_PlaneDirectVScroll:
	move.w	(a4)+,d2	; $03AF3C
	moveq	#$1F,d3	; $03AF3E
loc_03AF40:
	cmp.w	d2,d0	; $03AF40
	bmi.s	loc_03AF4A	; $03AF42
	add.w	(a4)+,d2	; $03AF44
	addq.w	#4,a5	; $03AF46
	bra.s	loc_03AF40	; $03AF48
loc_03AF4A:
	move.w	(a5),d1	; $03AF4A
	moveq	#$10,d6	; $03AF4C
	movem.l	d0/d2/d3/a0/a4/a5,-(a7)	; $03AF4E
	jsr	Setup_TileColumnDraw(pc)	; $03AF52
	jsr	VInt_DrawLevel(pc)	; $03AF56
	movem.l	(a7)+,d0/d2/d3/a0/a4/a5	; $03AF5A
	addi.w	#$10,d0	; $03AF5E
	dbf	d3,loc_03AF40	; $03AF62
	rts	; $03AF66
Refresh_PlaneFull_Competition:
	movem.l	d0/d1/d2/d6/a0,-(a7)	; $03AF68
	jsr	sub_03AEB2(pc)	; $03AF6C
	jsr	sub_03AA22(pc)	; $03AF70
	movem.l	(a7)+,d0/d1/d2/d6/a0	; $03AF74
	addi.w	#$10,d0	; $03AF78
	dbf	d2,Refresh_PlaneFull_Competition	; $03AF7C
	rts	; $03AF80
Refresh_PlaneScreenDirect:
	move.w	#$2700,sr	; $03AF82
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03AF86
	move.w	(CAMERA_X_POS_COPY).w,d1	; $03AF8A
	moveq	#$E,d2	; $03AF8E
loc_03AF90:
	movem.l	d0/d1/d2/a0,-(a7)	; $03AF90
	moveq	#$15,d6	; $03AF94
	jsr	Setup_TileRowDraw(pc)	; $03AF96
	jsr	VInt_DrawLevel(pc)	; $03AF9A
	movem.l	(a7)+,d0/d1/d2/a0	; $03AF9E
	addi.w	#$10,d0	; $03AFA2
	dbf	d2,loc_03AF90	; $03AFA6
	move.w	#$2300,sr	; $03AFAA
	rts	; $03AFAE
DrawTilesAsYouMove:
	lea	(CAMERA_X_POS_COPY).w,a6	; $03AFB0
	lea	(CAMERA_X_POS_ROUNDED).w,a5	; $03AFB4
	move.w	(CAMERA_Y_POS_COPY).w,d1	; $03AFB8
	moveq	#$F,d6	; $03AFBC
	jsr	Draw_TileColumn(pc)	; $03AFBE
	lea	(CAMERA_Y_POS_COPY).w,a6	; $03AFC2
	lea	(CAMERA_Y_POS_ROUNDED).w,a5	; $03AFC6
	move.w	(CAMERA_X_POS_COPY).w,d1	; $03AFCA
	moveq	#$15,d6	; $03AFCE
	jmp	Draw_TileRow(pc)	; $03AFD0
DrawBGAsYouMove:
	lea	(CAMERA_X_POS_BG_COPY).w,a6	; $03AFD4
	lea	(CAMERA_X_POS_BG_ROUNDED).w,a5	; $03AFD8
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $03AFDC
	moveq	#$F,d6	; $03AFE0
	jsr	Draw_TileColumn(pc)	; $03AFE2
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03AFE6
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03AFEA
	move.w	(CAMERA_X_POS_BG_COPY).w,d1	; $03AFEE
	moveq	#$15,d6	; $03AFF2
	jmp	Draw_TileRow(pc)	; $03AFF4
	movem.l	d5/a4/a5,-(a7)	; $03AFF8
	lea	(CAMERA_Y_POS_COPY).w,a6	; $03AFFC
	jsr	Get_DeformDrawPosVert(pc)	; $03B000
	lea	(CAMERA_Y_POS_ROUNDED).w,a5	; $03B004
	jsr	Draw_TileRow2(pc)	; $03B008
	movem.l	(a7)+,d5/a4/a6	; $03B00C
	move.w	(CAMERA_Y_POS_ROUNDED).w,d6	; $03B010
	bra.s	Draw_BGNoVert	; $03B014
Draw_BG:
	movem.l	d5/a4/a5,-(a7)	; $03B016
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03B01A
	jsr	Get_DeformDrawPosVert(pc)	; $03B01E
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03B022
	jsr	Draw_TileRow2(pc)	; $03B026
	movem.l	(a7)+,d5/a4/a6	; $03B02A
	move.w	(CAMERA_Y_POS_BG_ROUNDED).w,d6	; $03B02E
Draw_BGNoVert:
	move.w	d6,d1	; $03B032
loc_03B034:
	sub.w	(a4)+,d6	; $03B034
	bmi.s	loc_03B044	; $03B036
	move.w	(a6)+,d0	; $03B038
	andi.w	#$FFF0,d0	; $03B03A
	move.w	d0,(a6)+	; $03B03E
	subq.w	#1,d5	; $03B040
	bra.s	loc_03B034	; $03B042
loc_03B044:
	neg.w	d6	; $03B044
	lsr.w	#4,d6	; $03B046
	moveq	#$F,d4	; $03B048
	sub.w	d6,d4	; $03B04A
	bcc.s	loc_03B052	; $03B04C
	moveq	#$0,d4	; $03B04E
	moveq	#$F,d6	; $03B050
loc_03B052:
	movem.w	d1/d4/d5/d6,-(a7)	; $03B052
	movem.l	a4/a6,-(a7)	; $03B056
	lea	$2(a6),a5	; $03B05A
	jsr	Draw_TileColumn(pc)	; $03B05E
	movem.l	(a7)+,a4/a6	; $03B062
	movem.w	(a7)+,d1/d4/d5/d6	; $03B066
	addq.w	#4,a6	; $03B06A
	tst.w	d4	; $03B06C
	beq.s	loc_03B086	; $03B06E
	lsl.w	#4,d6	; $03B070
	add.w	d6,d1	; $03B072
	subq.w	#1,d5	; $03B074
	move.w	(a4)+,d6	; $03B076
	lsr.w	#4,d6	; $03B078
	move.w	d4,d0	; $03B07A
	sub.w	d6,d4	; $03B07C
	bpl.s	loc_03B052	; $03B07E
	move.w	d0,d6	; $03B080
	moveq	#$0,d4	; $03B082
	bra.s	loc_03B052	; $03B084
loc_03B086:
	subq.w	#1,d5	; $03B086
	beq.s	locret_03B094	; $03B088
	move.w	(a6)+,d0	; $03B08A
	andi.w	#$FFF0,d0	; $03B08C
	move.w	d0,(a6)+	; $03B090
	bra.s	loc_03B086	; $03B092
locret_03B094:
	rts	; $03B094
Get_DeformDrawPosVert:
	move.w	(a4)+,d2	; $03B096
	move.w	(a6),d0	; $03B098
	bsr.s	sub_03B0A0	; $03B09A
	addi.w	#$E0,d0	; $03B09C
sub_03B0A0:
	cmp.w	d2,d0	; $03B0A0
	bmi.s	loc_03B0AA	; $03B0A2
	add.w	(a4)+,d2	; $03B0A4
	addq.w	#4,a5	; $03B0A6
	bra.s	sub_03B0A0	; $03B0A8
loc_03B0AA:
	move.w	(a5),d1	; $03B0AA
	swap	d1	; $03B0AC
	rts	; $03B0AE
DrawTilesVDeform:
	movem.l	d5/a4/a5,-(a7)	; $03B0B0
	lea	(CAMERA_X_POS_COPY).w,a6	; $03B0B4
	jsr	Get_XDeformRange(pc)	; $03B0B8
	lea	(CAMERA_X_POS_ROUNDED).w,a5	; $03B0BC
	jsr	Draw_TileColumn2(pc)	; $03B0C0
	movem.l	(a7)+,d5/a4/a6	; $03B0C4
	move.w	(CAMERA_X_POS_ROUNDED).w,d6	; $03B0C8
	bra.s	loc_03B0EA	; $03B0CC
DrawTilesVDeform2:
	movem.l	d5/a4/a5,-(a7)	; $03B0CE
	lea	(CAMERA_X_POS_BG_COPY).w,a6	; $03B0D2
	jsr	Get_XDeformRange(pc)	; $03B0D6
	lea	(CAMERA_X_POS_BG_ROUNDED).w,a5	; $03B0DA
	jsr	Draw_TileColumn2(pc)	; $03B0DE
	movem.l	(a7)+,d5/a4/a6	; $03B0E2
	move.w	(CAMERA_X_POS_BG_ROUNDED).w,d6	; $03B0E6
loc_03B0EA:
	move.w	d6,d1	; $03B0EA
loc_03B0EC:
	sub.w	(a4)+,d6	; $03B0EC
	bcs.s	loc_03B0FC	; $03B0EE
	move.w	(a6)+,d0	; $03B0F0
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03B0F2
	move.w	d0,(a6)+	; $03B0F6
	subq.w	#1,d5	; $03B0F8
	bra.s	loc_03B0EC	; $03B0FA
loc_03B0FC:
	neg.w	d6	; $03B0FC
	lsr.w	#4,d6	; $03B0FE
	moveq	#$15,d4	; $03B100
	sub.w	d6,d4	; $03B102
	bcc.s	loc_03B10A	; $03B104
	moveq	#$0,d4	; $03B106
	moveq	#$15,d6	; $03B108
loc_03B10A:
	movem.w	d1/d4/d5/d6,-(a7)	; $03B10A
	movem.l	a4/a6,-(a7)	; $03B10E
	lea	$2(a6),a5	; $03B112
	jsr	Draw_TileRow(pc)	; $03B116
	movem.l	(a7)+,a4/a6	; $03B11A
	movem.w	(a7)+,d1/d4/d5/d6	; $03B11E
	addq.w	#4,a6	; $03B122
	tst.w	d4	; $03B124
	beq.s	loc_03B13E	; $03B126
	lsl.w	#4,d6	; $03B128
	add.w	d6,d1	; $03B12A
	subq.w	#1,d5	; $03B12C
	move.w	(a4)+,d6	; $03B12E
	lsr.w	#4,d6	; $03B130
	move.w	d4,d0	; $03B132
	sub.w	d6,d4	; $03B134
	bcc.s	loc_03B10A	; $03B136
	move.w	d0,d6	; $03B138
	moveq	#$0,d4	; $03B13A
	bra.s	loc_03B10A	; $03B13C
loc_03B13E:
	subq.w	#1,d5	; $03B13E
	beq.s	locret_03B14C	; $03B140
	move.w	(a6)+,d0	; $03B142
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03B144
	move.w	d0,(a6)+	; $03B148
	bra.s	loc_03B13E	; $03B14A
locret_03B14C:
	rts	; $03B14C
Get_XDeformRange:
	move.w	(a4)+,d2	; $03B14E
	move.w	(a6),d0	; $03B150
	bsr.s	sub_03B158	; $03B152
	addi.w	#$140,d0	; $03B154
sub_03B158:
	cmp.w	d2,d0	; $03B158
	bcs.s	loc_03B162	; $03B15A
	add.w	(a4)+,d2	; $03B15C
	addq.w	#4,a5	; $03B15E
	bra.s	sub_03B158	; $03B160
loc_03B162:
	move.w	(a5),d1	; $03B162
	swap	d1	; $03B164
	rts	; $03B166
Draw_PlaneVertBottomUp:
	movem.w	d1/d2,-(a7)	; $03B168
	bsr.s	Draw_PlaneVertSingleBottomUp	; $03B16C
	movem.w	(a7)+,d1/d2	; $03B16E
	bpl.s	Draw_PlaneVertSingleBottomUp	; $03B172
	rts	; $03B174
Draw_PlaneVertSingleBottomUp:
	and.w	(CAMERA_Y_POS_MASK).w,d2	; $03B176
	move.w	d2,d3	; $03B17A
	addi.w	#$F0,d3	; $03B17C
	and.w	(CAMERA_Y_POS_MASK).w,d3	; $03B180
	move.w	(DRAW_DELAYED_POSITION).w,d0	; $03B184
	cmp.w	d2,d0	; $03B188
	bcs.s	loc_03B196	; $03B18A
	cmp.w	d3,d0	; $03B18C
	bhi.s	loc_03B196	; $03B18E
	moveq	#$20,d6	; $03B190
	jsr	Setup_TileRowDraw(pc)	; $03B192
loc_03B196:
	subi.w	#$10,(DRAW_DELAYED_POSITION).w	; $03B196
	subq.w	#1,(DRAW_DELAYED_ROWCOUNT).w	; $03B19C
	rts	; $03B1A0
Draw_PlaneVertBottomUpComplex:
	movem.l	d1/a4/a5,-(a7)	; $03B1A2
	bsr.s	sub_03B1B0	; $03B1A6
	movem.l	(a7)+,d1/a4/a5	; $03B1A8
	bpl.s	sub_03B1B0	; $03B1AC
	rts	; $03B1AE
sub_03B1B0:
	and.w	(CAMERA_Y_POS_MASK).w,d1	; $03B1B0
	move.w	d1,d2	; $03B1B4
	addi.w	#$F0,d2	; $03B1B6
	and.w	(CAMERA_Y_POS_MASK).w,d2	; $03B1BA
	move.w	(DRAW_DELAYED_POSITION).w,d0	; $03B1BE
	cmp.w	d1,d0	; $03B1C2
	bcs.s	loc_03B1D8	; $03B1C4
	cmp.w	d2,d0	; $03B1C6
	bhi.s	loc_03B1D8	; $03B1C8
loc_03B1CA:
	addq.w	#4,a5	; $03B1CA
	cmp.w	(a4)+,d0	; $03B1CC
	bpl.s	loc_03B1CA	; $03B1CE
	move.w	(a5),d1	; $03B1D0
	moveq	#$20,d6	; $03B1D2
	jsr	Setup_TileRowDraw(pc)	; $03B1D4
loc_03B1D8:
	subi.w	#$10,(DRAW_DELAYED_POSITION).w	; $03B1D8
	subq.w	#1,(DRAW_DELAYED_ROWCOUNT).w	; $03B1DE
	rts	; $03B1E2
PlainDeformation:
	lea	(H_SCROLL_BUFFER).w,a1	; $03B1E4
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B1E8
	neg.w	d0	; $03B1EC
	swap	d0	; $03B1EE
	move.w	(CAMERA_X_POS_BG_COPY).w,d0	; $03B1F0
	neg.w	d0	; $03B1F4
	moveq	#$37,d1	; $03B1F6
loc_03B1F8:
	move.l	d0,(a1)+	; $03B1F8
	move.l	d0,(a1)+	; $03B1FA
	move.l	d0,(a1)+	; $03B1FC
	move.l	d0,(a1)+	; $03B1FE
	dbf	d1,loc_03B1F8	; $03B200
	rts	; $03B204
MakeFGDeformArray:
	move.w	d1,d0	; $03B206
	lsr.w	#1,d0	; $03B208
	bcc.s	loc_03B212	; $03B20A
loc_03B20C:
	move.w	(a6)+,d5	; $03B20C
	add.w	d6,d5	; $03B20E
	move.w	d5,(a1)+	; $03B210
loc_03B212:
	move.w	(a6)+,d5	; $03B212
	add.w	d6,d5	; $03B214
	move.w	d5,(a1)+	; $03B216
	dbf	d0,loc_03B20C	; $03B218
	rts	; $03B21C
ApplyDeformation:
	move.w	#$DF,d1	; $03B21E
ApplyDeformation3:
	lea	(H_SCROLL_BUFFER).w,a1	; $03B222
	move.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03B226
	move.w	(CAMERA_X_POS_COPY).w,d3	; $03B22A
ApplyDeformation2:
	move.w	(a4)+,d2	; $03B22E
	smi	d4	; $03B230
	bpl.s	loc_03B238	; $03B232
	andi.w	#$7FFF,d2	; $03B234
loc_03B238:
	sub.w	d2,d0	; $03B238
	bmi.s	loc_03B24A	; $03B23A
	addq.w	#2,a5	; $03B23C
	tst.b	d4	; $03B23E
	beq.s	ApplyDeformation2	; $03B240
	subq.w	#2,a5	; $03B242
	add.w	d2,d2	; $03B244
	adda.w	d2,a5	; $03B246
	bra.s	ApplyDeformation2	; $03B248
loc_03B24A:
	tst.b	d4	; $03B24A
	beq.s	loc_03B254	; $03B24C
	add.w	d0,d2	; $03B24E
	add.w	d2,d2	; $03B250
	adda.w	d2,a5	; $03B252
loc_03B254:
	neg.w	d0	; $03B254
	move.w	d1,d2	; $03B256
	sub.w	d0,d2	; $03B258
	bcc.s	loc_03B260	; $03B25A
	move.w	d1,d0	; $03B25C
	addq.w	#1,d0	; $03B25E
loc_03B260:
	neg.w	d3	; $03B260
	swap	d3	; $03B262
loc_03B264:
	subq.w	#1,d0	; $03B264
loc_03B266:
	tst.b	d4	; $03B266
	beq.s	loc_03B280	; $03B268
	lsr.w	#1,d0	; $03B26A
	bcc.s	loc_03B274	; $03B26C
loc_03B26E:
	move.w	(a5)+,d3	; $03B26E
	neg.w	d3	; $03B270
	move.l	d3,(a1)+	; $03B272
loc_03B274:
	move.w	(a5)+,d3	; $03B274
	neg.w	d3	; $03B276
	move.l	d3,(a1)+	; $03B278
	dbf	d0,loc_03B26E	; $03B27A
	bra.s	loc_03B290	; $03B27E
loc_03B280:
	move.w	(a5)+,d3	; $03B280
	neg.w	d3	; $03B282
	lsr.w	#1,d0	; $03B284
	bcc.s	loc_03B28A	; $03B286
loc_03B288:
	move.l	d3,(a1)+	; $03B288
loc_03B28A:
	move.l	d3,(a1)+	; $03B28A
	dbf	d0,loc_03B288	; $03B28C
loc_03B290:
	tst.w	d2	; $03B290
	bmi.s	locret_03B2A8	; $03B292
	move.w	(a4)+,d0	; $03B294
	smi	d4	; $03B296
	bpl.s	loc_03B29E	; $03B298
	andi.w	#$7FFF,d0	; $03B29A
loc_03B29E:
	move.w	d2,d3	; $03B29E
	sub.w	d0,d2	; $03B2A0
	bpl.s	loc_03B264	; $03B2A2
	move.w	d3,d0	; $03B2A4
	bra.s	loc_03B266	; $03B2A6
locret_03B2A8:
	rts	; $03B2A8
ApplyFGandBGDeformation:
	swap	d7	; $03B2AA
	swap	d3	; $03B2AC
loc_03B2AE:
	move.w	(a4)+,d3	; $03B2AE
	smi	d7	; $03B2B0
	bpl.s	loc_03B2B8	; $03B2B2
	andi.w	#$7FFF,d3	; $03B2B4
loc_03B2B8:
	sub.w	d3,d0	; $03B2B8
	bmi.s	loc_03B2CA	; $03B2BA
	addq.w	#2,a5	; $03B2BC
	tst.b	d7	; $03B2BE
	beq.s	loc_03B2AE	; $03B2C0
	subq.w	#2,a5	; $03B2C2
	add.w	d3,d3	; $03B2C4
	adda.w	d3,a5	; $03B2C6
	bra.s	loc_03B2AE	; $03B2C8
loc_03B2CA:
	tst.b	d7	; $03B2CA
	beq.s	loc_03B2D4	; $03B2CC
	add.w	d0,d3	; $03B2CE
	add.w	d3,d3	; $03B2D0
	adda.w	d3,a5	; $03B2D2
loc_03B2D4:
	swap	d3	; $03B2D4
	neg.w	d0	; $03B2D6
	move.w	d1,d4	; $03B2D8
	sub.w	d0,d4	; $03B2DA
	bcc.s	loc_03B2E2	; $03B2DC
	move.w	d1,d0	; $03B2DE
	addq.w	#1,d0	; $03B2E0
loc_03B2E2:
	subq.w	#1,d0	; $03B2E2
loc_03B2E4:
	tst.b	d7	; $03B2E4
	beq.s	loc_03B30A	; $03B2E6
	lsr.w	#1,d0	; $03B2E8
	bcc.s	loc_03B2F8	; $03B2EA
loc_03B2EC:
	move.w	(a2)+,d6	; $03B2EC
	swap	d6	; $03B2EE
	move.w	(a5)+,d6	; $03B2F0
	neg.w	d6	; $03B2F2
	add.w	(a6)+,d6	; $03B2F4
	move.l	d6,(a1)+	; $03B2F6
loc_03B2F8:
	move.w	(a2)+,d6	; $03B2F8
	swap	d6	; $03B2FA
	move.w	(a5)+,d6	; $03B2FC
	neg.w	d6	; $03B2FE
	add.w	(a6)+,d6	; $03B300
	move.l	d6,(a1)+	; $03B302
	dbf	d0,loc_03B2EC	; $03B304
	bra.s	loc_03B32A	; $03B308
loc_03B30A:
	move.w	(a5)+,d5	; $03B30A
	neg.w	d5	; $03B30C
	lsr.w	#1,d0	; $03B30E
	bcc.s	loc_03B31C	; $03B310
loc_03B312:
	move.w	(a2)+,d6	; $03B312
	swap	d6	; $03B314
	move.w	(a6)+,d6	; $03B316
	add.w	d5,d6	; $03B318
	move.l	d6,(a1)+	; $03B31A
loc_03B31C:
	move.w	(a2)+,d6	; $03B31C
	swap	d6	; $03B31E
	move.w	(a6)+,d6	; $03B320
	add.w	d5,d6	; $03B322
	move.l	d6,(a1)+	; $03B324
	dbf	d0,loc_03B312	; $03B326
loc_03B32A:
	tst.w	d4	; $03B32A
	bmi.s	loc_03B342	; $03B32C
	move.w	(a4)+,d0	; $03B32E
	smi	d7	; $03B330
	bpl.s	loc_03B338	; $03B332
	andi.w	#$7FFF,d0	; $03B334
loc_03B338:
	move.w	d4,d5	; $03B338
	sub.w	d0,d4	; $03B33A
	bpl.s	loc_03B2E2	; $03B33C
	move.w	d5,d0	; $03B33E
	bra.s	loc_03B2E4	; $03B340
loc_03B342:
	swap	d7	; $03B342
	rts	; $03B344
Apply_FGVScroll:
	lea	($FFFFEEEA).w,a1	; $03B346
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $03B34A
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B34E
	move.w	d0,d2	; $03B352
	andi.w	#$F,d2	; $03B354
	beq.s	loc_03B35E	; $03B358
	addi.w	#$10,d0	; $03B35A
loc_03B35E:
	lsr.w	#4,d0	; $03B35E
loc_03B360:
	addq.w	#2,a5	; $03B360
	move.w	(a4)+,d2	; $03B362
	lsr.w	#4,d2	; $03B364
	sub.w	d2,d0	; $03B366
	bpl.s	loc_03B360	; $03B368
	neg.w	d0	; $03B36A
	moveq	#$13,d2	; $03B36C
	sub.w	d0,d2	; $03B36E
	bcc.s	loc_03B374	; $03B370
	moveq	#$14,d0	; $03B372
loc_03B374:
	subq.w	#1,d0	; $03B374
loc_03B376:
	move.w	(a5)+,d3	; $03B376
loc_03B378:
	move.w	d3,(a1)+	; $03B378
	move.w	d1,(a1)+	; $03B37A
	dbf	d0,loc_03B378	; $03B37C
	tst.w	d2	; $03B380
	bmi.s	locret_03B392	; $03B382
	move.w	(a4)+,d0	; $03B384
	lsr.w	#4,d0	; $03B386
	move.w	d2,d3	; $03B388
	sub.w	d0,d2	; $03B38A
	bpl.s	loc_03B374	; $03B38C
	move.w	d3,d0	; $03B38E
	bra.s	loc_03B376	; $03B390
locret_03B392:
	rts	; $03B392
Reset_TileOffsetPositionActual:
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B394
	move.w	d0,d1	; $03B398
	andi.w	#$FFF0,d0	; $03B39A
	move.w	d0,(CAMERA_X_POS_ROUNDED).w	; $03B39E
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03B3A2
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03B3A6
	move.w	d0,(CAMERA_Y_POS_ROUNDED).w	; $03B3AA
	rts	; $03B3AE
Reset_TileOffsetPositionEff:
	move.w	(CAMERA_X_POS_BG_COPY).w,d0	; $03B3B0
	move.w	d0,d1	; $03B3B4
	andi.w	#$FFF0,d0	; $03B3B6
	move.w	d0,d2	; $03B3BA
	move.w	d0,(CAMERA_X_POS_BG_ROUNDED).w	; $03B3BC
	move.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03B3C0
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03B3C4
	move.w	d0,(CAMERA_Y_POS_BG_ROUNDED).w	; $03B3C8
	rts	; $03B3CC
Update_CameraPositionP2:
	move.w	(CAMERA_X_POS_P2).w,(CAMERA_X_POS_P2_COPY).w	; $03B3CE
	move.w	(CAMERA_Y_POS_P2).w,(CAMERA_Y_POS_P2_COPY).w	; $03B3D4
	rts	; $03B3DA
Update_VScrollValueP2:
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03B3DC
	subi.w	#$70,d0	; $03B3E0
	move.w	d0,(V_SCROLL_VALUE_FG_P2).w	; $03B3E4
	move.w	($FFFFEE74).w,d0	; $03B3E8
	subi.w	#$70,d0	; $03B3EC
	move.w	d0,(V_SCROLL_VALUE_BG_P2).w	; $03B3F0
	rts	; $03B3F4
SpecialEvents:
	cmpi.b	#$6,($FFFFB005).w	; $03B3F6
	bcc.s	locret_03B410	; $03B3FC
	move.w	(SPECIAL_EVENTS_ROUTINE).w,d0	; $03B3FE
	movea.l	off_03B408(pc,d0.w),a0	; $03B402
	jmp	(a0)	; $03B406
off_03B408:
	dc.b $00,$03,$B4,$10,$00,$03,$CB,$06	; $03B408 data
locret_03B410:
	rts	; $03B410
Adjust_BGDuringLoop:
	move.w	(a1),d1	; $03B412
	move.w	d0,(a1)+	; $03B414
	sub.w	d1,d0	; $03B416
	bpl.s	loc_03B426	; $03B418
	neg.w	d0	; $03B41A
	cmp.w	d2,d0	; $03B41C
	bcs.s	loc_03B422	; $03B41E
	sub.w	d3,d0	; $03B420
loc_03B422:
	sub.w	d0,(a1)+	; $03B422
	rts	; $03B424
loc_03B426:
	cmp.w	d2,d0	; $03B426
	bcs.s	loc_03B42C	; $03B428
	sub.w	d3,d0	; $03B42A
loc_03B42C:
	add.w	d0,(a1)+	; $03B42C
	rts	; $03B42E
Get_BGActualEffectiveDiff:
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B430
	sub.w	(CAMERA_X_POS_BG_COPY).w,d0	; $03B434
	move.w	d0,(CAMERA_X_DIFF).w	; $03B438
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03B43C
	sub.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03B440
	move.w	d0,(CAMERA_Y_DIFF).w	; $03B444
	rts	; $03B448
ShakeScreen_Setup:
	move.w	(SCREEN_SHAKE_OFFSET).w,(SCREEN_SHAKE_LAST_OFFSET).w	; $03B44A
	cmpi.b	#$6,($FFFFB005).w	; $03B450
	bcc.s	loc_03B484	; $03B456
	move.w	(SCREEN_SHAKE_FLAG).w,d0	; $03B458
	beq.s	loc_03B484	; $03B45C
	bmi.s	loc_03B472	; $03B45E
	subq.w	#1,d0	; $03B460
	move.w	d0,(SCREEN_SHAKE_FLAG).w	; $03B462
	move.b	ScreenShakeArray(pc,d0.w),d0	; $03B466
	ext.w	d0	; $03B46A
	move.w	d0,(SCREEN_SHAKE_OFFSET).w	; $03B46C
	rts	; $03B470
loc_03B472:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03B472
	andi.w	#$3F,d0	; $03B476
	move.b	ScreenShakeArray2(pc,d0.w),d0	; $03B47A
	move.w	d0,(SCREEN_SHAKE_OFFSET).w	; $03B47E
	rts	; $03B482
loc_03B484:
	clr.w	(SCREEN_SHAKE_OFFSET).w	; $03B484
	rts	; $03B488
Offset_ObjectsDuringTransition:
	lea	($FFFFB128).w,a1	; $03B48A
	moveq	#$59,d2	; $03B48E
loc_03B490:
	tst.l	(a1)	; $03B490
	beq.s	loc_03B4A4	; $03B492
	btst	#$2,$4(a1)	; $03B494
	beq.s	loc_03B4A4	; $03B49A
	sub.w	d0,$10(a1)	; $03B49C
	sub.w	d1,$14(a1)	; $03B4A0
loc_03B4A4:
	lea	$4A(a1),a1	; $03B4A4
	dbf	d2,loc_03B490	; $03B4A8
	rts	; $03B4AC
ScreenShakeArray:
	dc.b $01,$FF,$01,$FF,$02,$FE,$02,$FE,$03,$FD,$03,$FD,$04,$FC,$04,$FC	; $03B4AE data
	dc.b $05,$FB,$05,$FB	; $03B4BE data
ScreenShakeArray2:
	dc.b $01,$02,$01,$03,$01,$02,$02,$01,$02,$03,$01,$02,$01,$02,$00,$00	; $03B4C2 data
	dc.b $02,$00,$03,$02,$02,$03,$02,$02,$01,$03,$00,$00,$01,$00,$01,$03	; $03B4D2 data
	dc.b $01,$02,$01,$03,$01,$02,$02,$01,$02,$03,$01,$02,$01,$02,$00,$00	; $03B4E2 data
	dc.b $02,$00,$03,$02,$02,$03,$02,$02,$01,$03,$00,$00,$01,$00,$01,$03	; $03B4F2 data
AIZ1_WaterFGDeformDelta:
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B502 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03B512 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF	; $03B522 data
	dc.b [40]$FF	; $03B532 fill
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B55A data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B56A data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B57A data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B58A data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B59A data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B5AA data
	dc.b [32]$FF	; $03B5BA fill
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B5DA data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B5EA data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B5FA data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B60A data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B61A data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B62A data
	dc.b [32]$FF	; $03B63A fill
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B65A data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B66A data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B67A data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B68A data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B69A data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B6AA data
	dc.b [32]$FF	; $03B6BA fill
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B6DA data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B6EA data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B6FA data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B70A data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03B71A data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B72A data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B73A data
AIZ1_WaterBGDeformDelta:
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B742 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B752 data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B762 data
	dc.b $FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01	; $03B772 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF	; $03B782 data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01	; $03B792 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$FF,$FF,$FF,$FE	; $03B7A2 data
	dc.b $FF,$FE,$FF,$FF,$00,$00,$00,$02,$00,$02,$00,$02,$00,$02,$00,$00	; $03B7B2 data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B7C2 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B7D2 data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B7E2 data
	dc.b $FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01	; $03B7F2 data
LBZ_WaterWaveArray2:
	dc.b $00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF	; $03B802 data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01	; $03B812 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$FF,$FF,$FF,$FE	; $03B822 data
	dc.b $FF,$FE,$FF,$FF,$00,$00,$00,$02,$00,$02,$00,$02,$00,$02,$00,$00	; $03B832 data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B842 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B852 data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B862 data
	dc.b $FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01	; $03B872 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF	; $03B882 data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01	; $03B892 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$FF,$FF,$FF,$FE	; $03B8A2 data
	dc.b $FF,$FE,$FF,$FF,$00,$00,$00,$02,$00,$02,$00,$02,$00,$02,$00,$00	; $03B8B2 data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B8C2 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B8D2 data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B8E2 data
	dc.b $FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01	; $03B8F2 data
LBZ_WaterWaveArray:
	dc.b $00,$01,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF	; $03B902 data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01	; $03B912 data
	dc.b $00,$01,$00,$01,$00,$01,$00,$01,$00,$01,$00,$00,$FF,$FF,$FF,$FE	; $03B922 data
	dc.b $FF,$FE,$FF,$FF,$00,$00,$00,$02,$00,$02,$00,$02,$00,$02,$00,$00	; $03B932 data
	dc.b $00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B942 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01,$00,$01	; $03B952 data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $03B962 data
	dc.b $FF,$FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01	; $03B972 data
Clear_Switches:
	lea	(LEVEL_TRIGGER_ARRAY).w,a1	; $03B982
	moveq	#$7,d0	; $03B986
loc_03B988:
	clr.l	(a1)+	; $03B988
	dbf	d0,loc_03B988	; $03B98A
	rts	; $03B98E
NoScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03B990
	jmp	Refresh_PlaneFull(pc)	; $03B994
NoScreenEvent:
	jmp	DrawTilesAsYouMove(pc)	; $03B998
NoBackgroundInit:
	jsr	No_Deform(pc)	; $03B99C
	jsr	Reset_TileOffsetPositionEff(pc)	; $03B9A0
	jsr	Refresh_PlaneFull(pc)	; $03B9A4
	jmp	PlainDeformation(pc)	; $03B9A8
NoBackgroundEvent:
	jsr	No_Deform(pc)	; $03B9AC
	jsr	DrawBGAsYouMove(pc)	; $03B9B0
	jmp	PlainDeformation(pc)	; $03B9B4
No_Deform:
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B9B8
	asr.w	#3,d0	; $03B9BC
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03B9BE
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03B9C2
	asr.w	#3,d0	; $03B9C6
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03B9C8
	rts	; $03B9CC
Comp_ScreenInit:
	jsr	Update_CameraPositionP2(pc)	; $03B9CE
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03B9D2
	move.w	d0,(EVENTS_FG_0).w	; $03B9D6
	move.w	d0,(EVENTS_FG_1).w	; $03B9DA
	move.w	(CAMERA_X_POS_P2_COPY).w,d0	; $03B9DE
	move.w	d0,(EVENTS_FG_2).w	; $03B9E2
	move.w	d0,($FFFFEEBA).w	; $03B9E6
	moveq	#$0,d0	; $03B9EA
	move.b	(CURRENT_ZONE).w,d0	; $03B9EC
	lsl.w	#4,d0	; $03B9F0
	lea	loc_03BCBA(pc),a1	; $03B9F2
	adda.w	d0,a1	; $03B9F6
	move.w	(a1)+,(SCREEN_X_WRAP_VALUE).w	; $03B9F8
	move.w	(a1)+,(SCREEN_Y_WRAP_VALUE).w	; $03B9FC
	move.w	(a1)+,(CAMERA_Y_POS_MASK).w	; $03BA00
	move.w	(a1)+,(LAYOUT_ROW_INDEX_MASK).w	; $03BA04
	move.w	(a1)+,($FFFFEEB0).w	; $03BA08
	move.w	(a1)+,d0	; $03BA0C
	move.w	(a1)+,d2	; $03BA0E
	move.w	(a1)+,d6	; $03BA10
	moveq	#$0,d1	; $03BA12
	move.w	#$8000,d7	; $03BA14
	jmp	Refresh_PlaneFull_Competition(pc)	; $03BA18
Comp_ScreenEvent:
	jsr	Update_CameraPositionP2(pc)	; $03BA1C
	move.w	(SCREEN_X_WRAP_VALUE).w,d2	; $03BA20
	addq.w	#1,d2	; $03BA24
	move.w	d2,d3	; $03BA26
	lsr.w	#1,d2	; $03BA28
	lea	(EVENTS_FG_0).w,a1	; $03BA2A
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03BA2E
	jsr	Adjust_BGDuringLoop(pc)	; $03BA32
	move.w	(CAMERA_X_POS_P2_COPY).w,d0	; $03BA36
	jmp	Adjust_BGDuringLoop(pc)	; $03BA3A
CGZ_ScreenEvent:
	bsr.s	Comp_ScreenEvent	; $03BA3E
	move.w	(SCREEN_Y_WRAP_VALUE).w,d2	; $03BA40
	addq.w	#1,d2	; $03BA44
	move.w	d2,d3	; $03BA46
	lsr.w	#1,d2	; $03BA48
	lea	(EVENTS_BG).w,a1	; $03BA4A
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BA4E
	jsr	Adjust_BGDuringLoop(pc)	; $03BA52
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BA56
	jmp	Adjust_BGDuringLoop(pc)	; $03BA5A
ALZ_BackgroundInit:
	jsr	ALZ_BackgroundEvent(pc)	; $03BA5E
	bra.s	Comp_BackgroundInit	; $03BA62
BPZ_BackgroundInit:
	jsr	BPZ_BackgroundEvent(pc)	; $03BA64
	bra.s	Comp_BackgroundInit	; $03BA68
DPZ_BackgroundInit:
	jsr	DPZ_BackgroundEvent(pc)	; $03BA6A
	bra.s	Comp_BackgroundInit	; $03BA6E
CGZ_BackgroundInit:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BA70
	move.w	d0,(EVENTS_BG).w	; $03BA74
	move.w	d0,($FFFFEED4).w	; $03BA78
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BA7C
	move.w	d0,($FFFFEED6).w	; $03BA80
	move.w	d0,($FFFFEED8).w	; $03BA84
	moveq	#$0,d0	; $03BA88
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $03BA8A
	addq.w	#1,d0	; $03BA8E
	lsl.w	#8,d0	; $03BA90
	subi.w	#$70,d0	; $03BA92
	move.l	#$900000,d1	; $03BA96
	divu.w	d0,d1	; $03BA9C
	move.w	d1,($FFFFEEDA).w	; $03BA9E
	jsr	CGZ_BackgroundEvent(pc)	; $03BAA2
	bra.s	Comp_BackgroundInit	; $03BAA6
EMZ_BackgroundInit:
	jsr	EMZ_BackgroundEvent(pc)	; $03BAA8
Comp_BackgroundInit:
	move.l	(V_SCROLL_VALUE_FG_P2).w,(V_SCROLL_VALUE_P2_COPY).w	; $03BAAC
	moveq	#$0,d0	; $03BAB2
	move.b	(CURRENT_ZONE).w,d0	; $03BAB4
	lsl.w	#4,d0	; $03BAB8
	lea	loc_03BCC6(pc),a1	; $03BABA
	adda.w	d0,a1	; $03BABE
	move.w	(a1)+,d2	; $03BAC0
	move.w	(a1)+,d6	; $03BAC2
	moveq	#$0,d0	; $03BAC4
	moveq	#$0,d1	; $03BAC6
	move.w	#$A000,d7	; $03BAC8
	jmp	Refresh_PlaneFull_Competition(pc)	; $03BACC
ALZ_BackgroundEvent:
	jsr	ALZ_Deformation(pc)	; $03BAD0
	lea	ALZ_BGDeformArray(pc),a4	; $03BAD4
	bra.s	loc_03BAF6	; $03BAD8
BPZ_BackgroundEvent:
	jsr	BPZ_Deformation(pc)	; $03BADA
	lea	BPZ_BGDeformArray(pc),a4	; $03BADE
	bra.s	loc_03BAF6	; $03BAE2
CGZ_BackgroundEvent:
	jsr	CGZ_Deformation(pc)	; $03BAE4
	lea	CGZ_BGDeformArray(pc),a4	; $03BAE8
	bra.s	loc_03BAF6	; $03BAEC
EMZ_BackgroundEvent:
	jsr	EMZ_Deformation(pc)	; $03BAEE
	lea	EMZ_BGDeformArray(pc),a4	; $03BAF2
loc_03BAF6:
	lea	(H_SCROLL_BUFFER).w,a1	; $03BAF6
	movea.l	a4,a6	; $03BAFA
	lea	(HSCROLL_TABLE).w,a5	; $03BAFC
	move.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03BB00
	move.w	(CAMERA_X_POS_COPY).w,d3	; $03BB04
	moveq	#$6B,d1	; $03BB08
	jsr	ApplyDeformation2(pc)	; $03BB0A
	movea.l	a6,a4	; $03BB0E
	lea	($FFFFA900).w,a5	; $03BB10
	move.w	($FFFFEE74).w,d0	; $03BB14
	subq.w	#4,d0	; $03BB18
	move.w	(CAMERA_X_POS_P2_COPY).w,d3	; $03BB1A
	moveq	#$73,d1	; $03BB1E
	jsr	ApplyDeformation2(pc)	; $03BB20
	jmp	Update_VScrollValueP2(pc)	; $03BB24
DPZ_BackgroundEvent:
	jsr	DPZ_Deformation(pc)	; $03BB28
	lea	(H_SCROLL_BUFFER).w,a1	; $03BB2C
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03BB30
	move.w	(CAMERA_X_POS_BG_COPY).w,d1	; $03BB34
	moveq	#$1A,d2	; $03BB38
	bsr.s	sub_03BB4C	; $03BB3A
	move.w	(CAMERA_X_POS_P2_COPY).w,d0	; $03BB3C
	move.w	($FFFFEE70).w,d1	; $03BB40
	moveq	#$1C,d2	; $03BB44
	bsr.s	sub_03BB4C	; $03BB46
	jmp	Update_VScrollValueP2(pc)	; $03BB48
sub_03BB4C:
	neg.w	d0	; $03BB4C
	swap	d0	; $03BB4E
	neg.w	d1	; $03BB50
	move.w	d1,d0	; $03BB52
loc_03BB54:
	move.l	d0,(a1)+	; $03BB54
	move.l	d0,(a1)+	; $03BB56
	move.l	d0,(a1)+	; $03BB58
	move.l	d0,(a1)+	; $03BB5A
	dbf	d2,loc_03BB54	; $03BB5C
	rts	; $03BB60
ALZ_Deformation:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BB62
	bsr.s	sub_03BB9A	; $03BB66
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03BB68
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BB6C
	bsr.s	sub_03BB9A	; $03BB70
	move.w	d0,($FFFFEE74).w	; $03BB72
	addq.w	#3,(EVENTS_BG).w	; $03BB76
	addi.l	#$1000,($FFFFEED4).w	; $03BB7A
	lea	AIZ2_ALZ_BGDeformDelta(pc),a4	; $03BB82
	lea	(HSCROLL_TABLE).w,a1	; $03BB86
	move.w	(EVENTS_FG_1).w,d0	; $03BB8A
	bsr.s	sub_03BBB0	; $03BB8E
	lea	($FFFFA900).w,a1	; $03BB90
	move.w	($FFFFEEBA).w,d0	; $03BB94
	bra.s	sub_03BBB0	; $03BB98
sub_03BB9A:
	subi.w	#$148,d0	; $03BB9A
	swap	d0	; $03BB9E
	clr.w	d0	; $03BBA0
	move.l	d0,d1	; $03BBA2
	asr.l	#2,d1	; $03BBA4
	sub.l	d1,d0	; $03BBA6
	swap	d0	; $03BBA8
	addi.w	#$48,d0	; $03BBAA
	rts	; $03BBAE
sub_03BBB0:
	swap	d0	; $03BBB0
	clr.w	d0	; $03BBB2
	asr.l	#1,d0	; $03BBB4
	move.l	d0,$90(a1)	; $03BBB6
	asr.l	#3,d0	; $03BBBA
	lea	$C(a1),a5	; $03BBBC
	move.l	d0,d1	; $03BBC0
	asr.l	#2,d1	; $03BBC2
	move.l	d1,d2	; $03BBC4
	move.l	($FFFFEED4).w,d3	; $03BBC6
	moveq	#$5,d4	; $03BBCA
loc_03BBCC:
	add.l	d3,d1	; $03BBCC
	swap	d1	; $03BBCE
	move.w	d1,-(a5)	; $03BBD0
	swap	d1	; $03BBD2
	add.l	d2,d1	; $03BBD4
	dbf	d4,loc_03BBCC	; $03BBD6
	movem.w	(a5),d1/d2/d3/d4/d5/d6	; $03BBDA
	move.w	d2,(a5)+	; $03BBDE
	move.w	d6,(a5)+	; $03BBE0
	move.w	d1,(a5)+	; $03BBE2
	move.w	d4,(a5)+	; $03BBE4
	move.w	d3,(a5)+	; $03BBE6
	move.w	d5,(a5)	; $03BBE8
	lea	$C(a1),a5	; $03BBEA
	move.l	d0,d1	; $03BBEE
	move.l	d1,d2	; $03BBF0
	asr.l	#1,d2	; $03BBF2
	moveq	#$2,d3	; $03BBF4
loc_03BBF6:
	swap	d1	; $03BBF6
	move.w	d1,(a5)+	; $03BBF8
	swap	d1	; $03BBFA
	add.l	d2,d1	; $03BBFC
	dbf	d3,loc_03BBF6	; $03BBFE
	move.w	(EVENTS_BG).w,d1	; $03BC02
	lsr.w	#3,d1	; $03BC06
	andi.w	#$3E,d1	; $03BC08
	lea	$0(a4,d1.w),a6	; $03BC0C
	swap	d0	; $03BC10
	moveq	#$3E,d1	; $03BC12
loc_03BC14:
	move.w	(a6)+,d2	; $03BC14
	add.w	d0,d2	; $03BC16
	move.w	d2,(a5)+	; $03BC18
	dbf	d1,loc_03BC14	; $03BC1A
	rts	; $03BC1E
BPZ_Deformation:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BC20
	bsr.s	sub_03BC48	; $03BC24
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03BC26
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BC2A
	bsr.s	sub_03BC48	; $03BC2E
	move.w	d0,($FFFFEE74).w	; $03BC30
	lea	($FFFFA80E).w,a1	; $03BC34
	move.w	(EVENTS_FG_1).w,d0	; $03BC38
	bsr.s	sub_03BC54	; $03BC3C
	lea	($FFFFA90E).w,a1	; $03BC3E
	move.w	($FFFFEEBA).w,d0	; $03BC42
	bsr.s	sub_03BC54	; $03BC46
sub_03BC48:
	subi.w	#$2C8,d0	; $03BC48
	asr.w	#1,d0	; $03BC4C
	addi.w	#$90,d0	; $03BC4E
	rts	; $03BC52
sub_03BC54:
	swap	d0	; $03BC54
	clr.w	d0	; $03BC56
	asr.l	#1,d0	; $03BC58
	move.l	d0,d1	; $03BC5A
	asr.l	#3,d1	; $03BC5C
	moveq	#$6,d2	; $03BC5E
loc_03BC60:
	swap	d0	; $03BC60
	move.w	d0,-(a1)	; $03BC62
	swap	d0	; $03BC64
	sub.l	d1,d0	; $03BC66
	dbf	d2,loc_03BC60	; $03BC68
	rts	; $03BC6C
DPZ_Deformation:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BC6E
	bsr.s	sub_03BCA4	; $03BC72
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03BC74
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BC78
	bsr.s	sub_03BCA4	; $03BC7C
	addi.w	#$80,d0	; $03BC7E
	move.w	d0,($FFFFEE74).w	; $03BC82
	move.w	(EVENTS_FG_1).w,d0	; $03BC86
	bsr.s	sub_03BCAE	; $03BC8A
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03BC8C
	move.w	d1,($FFFFEEE2).w	; $03BC90
	move.w	($FFFFEEBA).w,d0	; $03BC94
	bsr.s	sub_03BCAE	; $03BC98
	move.w	d0,($FFFFEE70).w	; $03BC9A
	move.w	d1,($FFFFEEE4).w	; $03BC9E
	rts	; $03BCA2
sub_03BCA4:
	subi.w	#$148,d0	; $03BCA4
	asr.w	#4,d0	; $03BCA8
	addq.w	#8,d0	; $03BCAA
	rts	; $03BCAC
sub_03BCAE:
	asr.w	#1,d0	; $03BCAE
	move.w	d0,d1	; $03BCB0
	asr.w	#2,d1	; $03BCB2
	rts	; $03BCB4
CGZ_Deformation:
	move.w	($FFFFEED4).w,d0	; $03BCB6
loc_03BCBA:
	bsr.s	sub_03BCDE	; $03BCBA
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03BCBC
	move.w	($FFFFEED8).w,d0	; $03BCC0
	bsr.s	sub_03BCDE	; $03BCC4
loc_03BCC6:
	move.w	d0,($FFFFEE74).w	; $03BCC6
	lea	($FFFFA80A).w,a1	; $03BCCA
	move.w	(EVENTS_FG_1).w,d0	; $03BCCE
	bsr.s	sub_03BCEE	; $03BCD2
	lea	($FFFFA90A).w,a1	; $03BCD4
	move.w	($FFFFEEBA).w,d0	; $03BCD8
	bsr.s	sub_03BCEE	; $03BCDC
sub_03BCDE:
	bmi.s	loc_03BCEA	; $03BCDE
	move.w	($FFFFEEDA).w,d1	; $03BCE0
	mulu.w	d1,d0	; $03BCE4
	swap	d0	; $03BCE6
	rts	; $03BCE8
loc_03BCEA:
	moveq	#$0,d0	; $03BCEA
	rts	; $03BCEC
sub_03BCEE:
	swap	d0	; $03BCEE
	clr.w	d0	; $03BCF0
	asr.l	#1,d0	; $03BCF2
	move.l	d0,d1	; $03BCF4
	asr.l	#2,d1	; $03BCF6
	moveq	#$3,d2	; $03BCF8
loc_03BCFA:
	swap	d0	; $03BCFA
	move.w	d0,-(a1)	; $03BCFC
	swap	d0	; $03BCFE
	sub.l	d1,d0	; $03BD00
	dbf	d2,loc_03BCFA	; $03BD02
	asr.l	#2,d1	; $03BD06
	swap	d1	; $03BD08
	addi.w	#$100,d1	; $03BD0A
	move.w	d1,-(a1)	; $03BD0E
	rts	; $03BD10
EMZ_Deformation:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03BD12
	bsr.s	sub_03BD3A	; $03BD16
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03BD18
	move.w	(CAMERA_Y_POS_P2_COPY).w,d0	; $03BD1C
	bsr.s	sub_03BD3A	; $03BD20
	move.w	d0,($FFFFEE74).w	; $03BD22
	lea	(HSCROLL_TABLE).w,a1	; $03BD26
	move.w	(EVENTS_FG_1).w,d0	; $03BD2A
	bsr.s	sub_03BD50	; $03BD2E
	lea	($FFFFA900).w,a1	; $03BD30
	move.w	($FFFFEEBA).w,d0	; $03BD34
	bsr.s	sub_03BD50	; $03BD38
sub_03BD3A:
	subi.w	#$148,d0	; $03BD3A
	swap	d0	; $03BD3E
	clr.w	d0	; $03BD40
	move.l	d0,d1	; $03BD42
	asr.l	#2,d1	; $03BD44
	sub.l	d1,d0	; $03BD46
	swap	d0	; $03BD48
	addi.w	#$48,d0	; $03BD4A
	rts	; $03BD4E
sub_03BD50:
	swap	d0	; $03BD50
	clr.w	d0	; $03BD52
	asr.l	#3,d0	; $03BD54
	move.l	d0,d1	; $03BD56
	swap	d0	; $03BD58
	move.w	d0,$E(a1)	; $03BD5A
	swap	d0	; $03BD5E
	add.l	d1,d0	; $03BD60
	swap	d0	; $03BD62
	move.w	d0,$C(a1)	; $03BD64
	move.w	d0,$10(a1)	; $03BD68
	swap	d0	; $03BD6C
	add.l	d1,d0	; $03BD6E
	swap	d0	; $03BD70
	move.w	d0,$6(a1)	; $03BD72
	move.w	d0,$A(a1)	; $03BD76
	move.w	d0,$12(a1)	; $03BD7A
	swap	d0	; $03BD7E
	add.l	d1,d0	; $03BD80
	swap	d0	; $03BD82
	move.w	d0,(a1)	; $03BD84
	move.w	d0,$4(a1)	; $03BD86
	move.w	d0,$8(a1)	; $03BD8A
	swap	d0	; $03BD8E
	add.l	d1,d0	; $03BD90
	swap	d0	; $03BD92
	move.w	d0,$2(a1)	; $03BD94
	rts	; $03BD98
Comp_ScreenInitArray:
	dc.b $03,$FF,$01,$FF,$01,$F0,$00,$0C,$01,$00,$01,$00,$00,$0F,$00,$40	; $03BD9A data
	dc.b $01,$FF,$03,$FF,$03,$F0,$00,$1C,$00,$80,$02,$00,$00,$1F,$00,$20	; $03BDAA data
	dc.b $03,$FF,$01,$FF,$01,$F0,$00,$0C,$01,$00,$01,$00,$00,$0F,$00,$40	; $03BDBA data
	dc.b $03,$FF,$00,$FF,$00,$F0,$00,$04,$01,$00,$01,$00,$00,$0F,$00,$40	; $03BDCA data
	dc.b $03,$FF,$01,$FF,$01,$F0,$00,$0C,$01,$00,$01,$00,$00,$0F,$00,$40	; $03BDDA data
ALZ_BGDeformArray:
	dc.b $00,$18,$00,$08,$00,$08,$00,$08,$00,$08,$00,$08,$00,$2E,$00,$06	; $03BDEA data
	dc.b $00,$0D,$80,$3F,$7F,$FF	; $03BDFA data
BPZ_BGDeformArray:
	dc.b $00,$88,$00,$16,$00,$0A,$00,$28,$00,$10,$00,$08,$7F,$FF	; $03BE00 data
CGZ_BGDeformArray:
	dc.b $00,$50,$00,$08,$00,$10,$00,$10,$7F,$FF	; $03BE0E data
EMZ_BGDeformArray:
	dc.b $00,$10,$00,$10,$00,$10,$00,$10,$00,$08,$00,$0C,$00,$24,$00,$38	; $03BE18 data
	dc.b $00,$20,$7F,$FF	; $03BE28 data
AIZ1_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03BE2C
	jmp	Refresh_PlaneFull(pc)	; $03BE30
AIZ1_ScreenEvent:
	jsr	DrawTilesAsYouMove(pc)	; $03BE34
	move.w	(EVENTS_FG_4).w,d0	; $03BE38
	beq.w	locret_03BEDA	; $03BE3C
	cmpi.w	#$2D30,(CAMERA_X_POS_COPY).w	; $03BE40
	bcc.w	AIZ1SE_ChangeChunk1	; $03BE46
	cmpi.w	#$39,d0	; $03BE4A
	bcc.w	AIZ1SE_ChangeChunk1	; $03BE4E
	cmpi.w	#$34,d0	; $03BE52
	bcs.s	loc_03BE5E	; $03BE56
	bsr.w	AIZ1SE_ChangeChunk2	; $03BE58
	bra.s	loc_03BE74	; $03BE5C
loc_03BE5E:
	cmpi.w	#$24,d0	; $03BE5E
	bcs.s	loc_03BE6A	; $03BE62
	bsr.w	AIZ1SE_ChangeChunk3	; $03BE64
	bra.s	loc_03BE74	; $03BE68
loc_03BE6A:
	cmpi.w	#$14,d0	; $03BE6A
	bcs.s	loc_03BE74	; $03BE6E
	bsr.w	AIZ1SE_ChangeChunk4	; $03BE70
loc_03BE74:
	lea	AIZ_TreeRevealArray(pc),a6	; $03BE74
	btst	#$0,d0	; $03BE78
	bne.s	loc_03BE82	; $03BE7C
	lea	$10(a6),a6	; $03BE7E
loc_03BE82:
	subq.w	#1,d0	; $03BE82
	lsr.w	#1,d0	; $03BE84
	move.w	d0,(EVENTS_BG).w	; $03BE86
	cmpi.w	#$3,d0	; $03BE8A
	bcs.s	loc_03BE96	; $03BE8E
	move.w	#$2,(EVENTS_BG).w	; $03BE90
loc_03BE96:
	lsl.w	#4,d0	; $03BE96
	neg.w	d0	; $03BE98
	addi.w	#$470,d0	; $03BE9A
loc_03BE9E:
	cmp.w	(CAMERA_Y_POS_ROUNDED).w,d0	; $03BE9E
	bcc.s	loc_03BEB4	; $03BEA2
	lea	$20(a6),a6	; $03BEA4
	addi.w	#$10,d0	; $03BEA8
	subq.w	#1,(EVENTS_BG).w	; $03BEAC
	bpl.s	loc_03BE9E	; $03BEB0
	bra.s	AIZ1SE_ChangeChunk1	; $03BEB2
loc_03BEB4:
	move.w	#$2C80,d1	; $03BEB4
	moveq	#$10,d6	; $03BEB8
	move.l	a0,-(a7)	; $03BEBA
	jsr	Setup_TileRowDraw(pc)	; $03BEBC
	movea.l	(a7)+,a0	; $03BEC0
	subi.w	#$280,d0	; $03BEC2
	moveq	#$0,d1	; $03BEC6
	moveq	#$F,d6	; $03BEC8
	bsr.s	AIZ_TreeReveal	; $03BECA
	lea	$10(a6),a6	; $03BECC
	addi.w	#$290,d0	; $03BED0
	subq.w	#1,(EVENTS_BG).w	; $03BED4
	bpl.s	loc_03BE9E	; $03BED8
locret_03BEDA:
	rts	; $03BEDA
AIZ1SE_ChangeChunk1:
	clr.w	(EVENTS_FG_4).w	; $03BEDC
	movea.w	$14(a3),a1	; $03BEE0
	movea.w	(a3),a5	; $03BEE4
	move.b	(a5),$59(a1)	; $03BEE6
	move.b	$1(a5),$5A(a1)	; $03BEEA
AIZ1SE_ChangeChunk2:
	movea.w	$18(a3),a1	; $03BEF0
	movea.w	$4(a3),a5	; $03BEF4
	move.b	(a5),$59(a1)	; $03BEF8
	move.b	$1(a5),$5A(a1)	; $03BEFC
AIZ1SE_ChangeChunk3:
	movea.w	$1C(a3),a1	; $03BF02
	movea.w	$8(a3),a5	; $03BF06
	move.b	(a5),$59(a1)	; $03BF0A
	move.b	$1(a5),$5A(a1)	; $03BF0E
AIZ1SE_ChangeChunk4:
	movea.w	$20(a3),a1	; $03BF14
	movea.w	$C(a3),a5	; $03BF18
	move.b	(a5),$59(a1)	; $03BF1C
	move.b	$1(a5),$5A(a1)	; $03BF20
	rts	; $03BF26
AIZ_TreeReveal:
	asr.w	#4,d1	; $03BF28
	move.w	d1,d2	; $03BF2A
	asr.w	#3,d1	; $03BF2C
	add.w	d2,d2	; $03BF2E
	andi.w	#$E,d2	; $03BF30
	addq.w	#4,a0	; $03BF34
	movea.l	a0,a1	; $03BF36
	lea	$40(a0),a0	; $03BF38
	jsr	Get_LevelAddrChunkRow(pc)	; $03BF3C
loc_03BF40:
	move.w	$0(a5,d2.w),d3	; $03BF40
	move.w	d3,d4	; $03BF44
	andi.w	#$3FF,d3	; $03BF46
	lsl.w	#3,d3	; $03BF4A
	move.l	$0(a2,d3.w),d5	; $03BF4C
	move.l	$4(a2,d3.w),d3	; $03BF50
	btst	#$B,d4	; $03BF54
	beq.s	loc_03BF68	; $03BF58
	eori.l	#$10001000,d5	; $03BF5A
	eori.l	#$10001000,d3	; $03BF60
	exg	d3,d5	; $03BF66
loc_03BF68:
	btst	#$A,d4	; $03BF68
	beq.s	loc_03BF7E	; $03BF6C
	eori.l	#$8000800,d5	; $03BF6E
	eori.l	#$8000800,d3	; $03BF74
	swap	d5	; $03BF7A
	swap	d3	; $03BF7C
loc_03BF7E:
	tst.b	(a6)+	; $03BF7E
	beq.s	loc_03BF84	; $03BF80
	move.l	d5,(a1)	; $03BF82
loc_03BF84:
	addq.w	#4,a1	; $03BF84
	tst.b	$F(a6)	; $03BF86
	beq.s	loc_03BF8E	; $03BF8A
	move.l	d3,(a0)	; $03BF8C
loc_03BF8E:
	addq.w	#4,a0	; $03BF8E
	addq.w	#2,d2	; $03BF90
	andi.w	#$E,d2	; $03BF92
	bne.s	loc_03BF9E	; $03BF96
	addq.w	#1,d1	; $03BF98
	jsr	Get_ChunkRow(pc)	; $03BF9A
loc_03BF9E:
	dbf	d6,loc_03BF40	; $03BF9E
	clr.w	(a0)	; $03BFA2
	rts	; $03BFA4
Obj_AIZ1TreeRevealControl:
	tst.w	$2E(a0)	; $03BFA6
	beq.s	loc_03BFB8	; $03BFAA
	tst.w	(EVENTS_FG_4).w	; $03BFAC
	bne.s	loc_03BFB8	; $03BFB0
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03BFB2
loc_03BFB8:
	subq.w	#1,$2E(a0)	; $03BFB8
	move.w	#$480,d0	; $03BFBC
	sub.w	($FFFFB014).w,d0	; $03BFC0
	lsr.w	#3,d0	; $03BFC4
	addq.w	#3,d0	; $03BFC6
	cmp.w	(EVENTS_FG_4).w,d0	; $03BFC8
	bcc.s	loc_03BFD6	; $03BFCC
	btst	#$0,$2F(a0)	; $03BFCE
	beq.s	locret_03BFDA	; $03BFD4
loc_03BFD6:
	addq.w	#1,(EVENTS_FG_4).w	; $03BFD6
locret_03BFDA:
	rts	; $03BFDA
AIZ_TreeRevealArray:
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03BFDC data
	dc.b $00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00	; $03BFEC data
	dc.b $00,$00,$00,$01	; $03BFFC data

 if * <> $3C000
  fatal "Section size changed: General/Objects/Objects_03A000.asm"
 endif
