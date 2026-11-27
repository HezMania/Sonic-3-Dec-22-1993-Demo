; ROM $02E002-$030002 (end exclusive)
 if * <> $2E002
  fatal "Section start moved: General/Objects/Objects_02E002.asm"
 endif

Obj_TitleCardElement:
	movea.w	$48(a0),a1	; $02E002
	move.w	$32(a1),d0	; $02E006
	beq.s	loc_02E02A	; $02E00A
	tst.b	$4(a0)	; $02E00C
	bmi.s	loc_02E01C	; $02E010
	subq.w	#1,$30(a1)	; $02E012
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02E016
loc_02E01C:
	cmp.b	$28(a0),d0	; $02E01C
	bcs.s	loc_02E040	; $02E020
	addi.w	#$20,$10(a0)	; $02E022
	bra.s	loc_02E040	; $02E028
loc_02E02A:
	move.w	$10(a0),d0	; $02E02A
	cmp.w	$46(a0),d0	; $02E02E
	beq.s	loc_02E040	; $02E032
	subi.w	#$10,d0	; $02E034
	move.w	d0,$10(a0)	; $02E038
	st	$34(a1)	; $02E03C
loc_02E040:
	jmp	(Draw_Sprite_01A5CE).l	; $02E040
Obj_TitleCardAct:
	move.l	#Obj_TitleCardElement,(a0)	; $02E046
	move.b	(APPARENT_ZONE).w,d0	; $02E04C
	cmpi.b	#$A,d0	; $02E050
	beq.s	loc_02E05C	; $02E054
	cmpi.b	#$C,d0	; $02E056
	bne.s	Obj_TitleCardElement	; $02E05A
loc_02E05C:
	movea.w	$48(a0),a1	; $02E05C
	subq.w	#1,$30(a1)	; $02E060
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02E064
Obj_TitleCardElement2:
	clr.b	$4(a0)	; $02E06A
	movea.w	$48(a0),a1	; $02E06E
	move.w	$32(a1),d0	; $02E072
	beq.s	loc_02E098	; $02E076
	cmpi.w	#$20C,$10(a0)	; $02E078
	bcs.s	loc_02E08A	; $02E07E
	subq.w	#1,$30(a1)	; $02E080
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02E084
loc_02E08A:
	cmp.b	$28(a0),d0	; $02E08A
	bcs.s	loc_02E0AE	; $02E08E
	addi.w	#$20,$10(a0)	; $02E090
	bra.s	loc_02E0AE	; $02E096
loc_02E098:
	move.w	$10(a0),d0	; $02E098
	cmp.w	$46(a0),d0	; $02E09C
	beq.s	loc_02E0AE	; $02E0A0
	subi.w	#$10,d0	; $02E0A2
	move.w	d0,$10(a0)	; $02E0A6
	st	$34(a1)	; $02E0AA
loc_02E0AE:
	jmp	(Draw_Sprite_01A5CE).l	; $02E0AE
Data_02E0B4:
	dc.b $00,$39,$BD,$C8,$00,$39,$BE,$DA,$00,$39,$C0,$2C,$00,$39,$C1,$EE	; $02E0B4 data
	dc.b $00,$39,$C3,$80,$00,$39,$C4,$E2,$00,$39,$C5,$B4,$00,$39,$BD,$C8	; $02E0C4 data
	dc.b $00,$39,$BD,$C8,$00,$39,$BD,$C8,$00,$39,$BD,$C8,$00,$39,$BD,$C8	; $02E0D4 data
	dc.b $00,$39,$BD,$C8,$00,$39,$BD,$C8,$00,$39,$C7,$06,$00,$39,$C8,$B8	; $02E0E4 data
	dc.b $00,$39,$CA,$DA,$00,$39,$CD,$1C,$00,$39,$CF,$1E,$00,$39,$D1,$00	; $02E0F4 data
	dc.b $00,$39,$D1,$00,$00,$39,$D1,$00	; $02E104 data
Data_02E10C:
	dc.b $00,$02,$DF,$F4,$01,$20,$02,$60,$00,$E0,$04,$80,$00,$03,$00,$02	; $02E10C data
	dc.b $E0,$02,$01,$7C,$02,$FC,$01,$00,$03,$24,$00,$05,$00,$02,$E0,$46	; $02E11C data
	dc.b $01,$84,$03,$44,$01,$20,$02,$1C,$00,$07,$00,$02,$DF,$AA,$00,$C0	; $02E12C data
	dc.b $00,$E0,$00,$10,$01,$00,$00,$01	; $02E13C data
Data_02E144:
	dc.b $00,$02,$E0,$6A,$01,$5C,$02,$1C,$00,$BC,$12,$80,$00,$01	; $02E144 data
Data_02E152:
	dc.b $00,$02,$E0,$02,$00,$C8,$01,$88,$00,$E8,$13,$80,$00,$01,$00,$02	; $02E152 data
	dc.b $E0,$02,$01,$28,$01,$E8,$00,$E8,$14,$80,$00,$01	; $02E162 data
Obj_LevelResults:
	moveq	#$0,d0	; $02E16E
	move.b	$5(a0),d0	; $02E170
	move.w	LevelResults_Index(pc,d0.w),d1	; $02E174
	jmp	LevelResults_Index(pc,d1.w)	; $02E178
LevelResults_Index:
	dc.w Obj_LevelResultsInit-LevelResults_Index	; $02E17C
	dc.w Obj_LevelResultsCreate-LevelResults_Index	; $02E17E
	dc.w Obj_LevelResultsWait-LevelResults_Index	; $02E180
	dc.w Obj_LevelResultsWait2-LevelResults_Index	; $02E182
Obj_LevelResultsInit:
	lea	($39AF1E).l,a1	; $02E184
	move.w	#$A400,d2	; $02E18A
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E18E
	lea	($39B240).l,a1	; $02E194
	tst.b	(APPARENT_ACT).w	; $02E19A
	beq.s	loc_02E1A6	; $02E19E
	lea	($39B302).l,a1	; $02E1A0
loc_02E1A6:
	move.w	#$AE00,d2	; $02E1A6
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E1AA
	lea	($39A786).l,a1	; $02E1B0
	cmpi.w	#$1,(PLAYER_MODE).w	; $02E1B6
	bls.s	loc_02E1DE	; $02E1BC
	lea	($39ACAC).l,a1	; $02E1BE
	cmpi.w	#$3,(PLAYER_MODE).w	; $02E1C4
	beq.s	loc_02E1DE	; $02E1CA
	lea	($39AA18).l,a1	; $02E1CC
	tst.b	($FFFFFFF8).w	; $02E1D2
	bpl.s	loc_02E1DE	; $02E1D6
	lea	($39AB6A).l,a1	; $02E1D8
loc_02E1DE:
	move.w	#$B000,d2	; $02E1DE
	tst.b	(APPARENT_ACT).w	; $02E1E2
	beq.s	loc_02E1EC	; $02E1E6
	move.w	#$B400,d2	; $02E1E8
loc_02E1EC:
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E1EC
	moveq	#$0,d0	; $02E1F2
	move.b	($FFFFFE23).w,d0	; $02E1F4
	mulu.w	#$3C,d0	; $02E1F8
	moveq	#$0,d1	; $02E1FC
	move.b	($FFFFFE24).w,d1	; $02E1FE
	add.w	d1,d0	; $02E202
	cmpi.w	#$257,d0	; $02E204
	bne.s	loc_02E212	; $02E208
	move.w	#$2710,(TIME_BONUS_COUNTDOWN).w	; $02E20A
	bra.s	loc_02E22A	; $02E210
loc_02E212:
	divu.w	#$1E,d0	; $02E212
	moveq	#$7,d1	; $02E216
	cmp.w	d1,d0	; $02E218
	bcs.s	loc_02E21E	; $02E21A
	move.w	d1,d0	; $02E21C
loc_02E21E:
	add.w	d0,d0	; $02E21E
	lea	TimeBonus(pc),a1	; $02E220
	move.w	$0(a1,d0.w),(TIME_BONUS_COUNTDOWN).w	; $02E224
loc_02E22A:
	move.w	(RING_COUNT).w,d0	; $02E22A
	mulu.w	#$A,d0	; $02E22E
	move.w	d0,(RING_BONUS_COUNTDOWN).w	; $02E232
	clr.w	(TOTAL_BONUS_COUNTUP).w	; $02E236
	move.w	#$168,$2E(a0)	; $02E23A
	move.w	#$C,$30(a0)	; $02E240
	addq.b	#2,$5(a0)	; $02E246
	rts	; $02E24A
Obj_LevelResultsCreate:
	tst.b	(KOS_MODULES_LEFT).w	; $02E24C
	bne.s	locret_02E2B6	; $02E250
	jsr	(Create_New_Sprite3_01B458).l	; $02E252
	bne.s	locret_02E2B6	; $02E258
	lea	ObjArray_LevResults(pc),a2	; $02E25A
	moveq	#$B,d1	; $02E25E
loc_02E260:
	move.l	(a2)+,(a1)	; $02E260
	move.w	(a2)+,$46(a1)	; $02E262
	move.w	(a2)+,$10(a1)	; $02E266
	spl	$5(a1)	; $02E26A
	move.w	(a2)+,$14(a1)	; $02E26E
	move.b	(a2)+,$22(a1)	; $02E272
	move.b	(a2)+,$7(a1)	; $02E276
	move.w	(a2)+,d2	; $02E27A
	move.b	d2,$28(a1)	; $02E27C
	move.b	#$40,$4(a1)	; $02E280
	move.l	#$2EF96,$C(a1)	; $02E286
	move.w	a0,$48(a1)	; $02E28E
	jsr	(CreateNewSprite4).l	; $02E292
	dbne	d1,loc_02E260	; $02E298
	addq.b	#2,$5(a0)	; $02E29C
	tst.b	(APPARENT_ACT).w	; $02E2A0
	bne.s	locret_02E2B6	; $02E2A4
	move.b	(APPARENT_ZONE).w,d0	; $02E2A6
	beq.s	locret_02E2B6	; $02E2AA
	cmpi.b	#$5,d0	; $02E2AC
	beq.s	locret_02E2B6	; $02E2B0
	st	(EVENTS_FG_5).w	; $02E2B2
locret_02E2B6:
	rts	; $02E2B6
Obj_LevelResultsWait:
	tst.w	$2E(a0)	; $02E2B8
	beq.s	loc_02E2DE	; $02E2BC
	subq.w	#1,$2E(a0)	; $02E2BE
	cmpi.w	#$121,$2E(a0)	; $02E2C2
	bne.s	locret_02E320	; $02E2C8
	move.b	#$1E,($FFFFB02C).w	; $02E2CA
	move.b	#$1E,($FFFFB076).w	; $02E2D0
	moveq	#$29,d0	; $02E2D6
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $02E2D8
loc_02E2DE:
	moveq	#$0,d0	; $02E2DE
	tst.w	(TIME_BONUS_COUNTDOWN).w	; $02E2E0
	beq.s	loc_02E2F0	; $02E2E4
	addi.w	#$A,d0	; $02E2E6
	subi.w	#$A,(TIME_BONUS_COUNTDOWN).w	; $02E2EA
loc_02E2F0:
	tst.w	(RING_BONUS_COUNTDOWN).w	; $02E2F0
	beq.s	loc_02E300	; $02E2F4
	addi.w	#$A,d0	; $02E2F6
	subi.w	#$A,(RING_BONUS_COUNTDOWN).w	; $02E2FA
loc_02E300:
	add.w	d0,(TOTAL_BONUS_COUNTUP).w	; $02E300
	tst.w	d0	; $02E304
	beq.s	loc_02E322	; $02E306
	jsr	(HUD_AddToScore_00E6F0).l	; $02E308
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02E30E
	andi.w	#$3,d0	; $02E312
	bne.s	locret_02E320	; $02E316
	moveq	#$5B,d0	; $02E318
	jmp	(loc_00160A).l	; $02E31A
locret_02E320:
	rts	; $02E320
loc_02E322:
	moveq	#-$50,d0	; $02E322
	jsr	(loc_00160A).l	; $02E324
	jsr	(loc_00B47E).l	; $02E32A
	move.w	#$5A,$2E(a0)	; $02E330
	addq.b	#2,$5(a0)	; $02E336
Obj_LevelResultsWait2:
	tst.w	$2E(a0)	; $02E33A
	beq.s	loc_02E346	; $02E33E
	subq.w	#1,$2E(a0)	; $02E340
	rts	; $02E344
loc_02E346:
	tst.w	$30(a0)	; $02E346
	beq.s	loc_02E352	; $02E34A
	addq.w	#1,$32(a0)	; $02E34C
	rts	; $02E350
loc_02E352:
	tst.b	(APPARENT_ACT).w	; $02E352
	beq.s	loc_02E366	; $02E356
	clr.b	($FFFFFAA8).w	; $02E358
	st	(END_OF_LEVEL_FLAG).w	; $02E35C
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02E360
loc_02E366:
	move.b	#$1,(APPARENT_ACT).w	; $02E366
	clr.b	(LAST_STAR_POST_HIT).w	; $02E36C
	clr.b	(SPECIAL_BONUS_ENTRY_FLAG).w	; $02E370
	clr.b	($FFFFFAA8).w	; $02E374
	move.l	#Obj_TitleCard,(a0)	; $02E378
	clr.b	$5(a0)	; $02E37E
	st	$3E(a0)	; $02E382
	rts	; $02E386
Obj_LevResultsCharName:
	cmpi.w	#$2,(PLAYER_MODE).w	; $02E388
	beq.s	loc_02E3AC	; $02E38E
	cmpi.w	#$3,(PLAYER_MODE).w	; $02E390
	bne.s	loc_02E3C8	; $02E396
	addq.b	#3,$22(a0)	; $02E398
	moveq	#$30,d0	; $02E39C
	sub.w	d0,$10(a0)	; $02E39E
	sub.w	d0,$46(a0)	; $02E3A2
	add.b	d0,$7(a0)	; $02E3A6
	bra.s	loc_02E3C8	; $02E3AA
loc_02E3AC:
	addq.b	#1,$22(a0)	; $02E3AC
	tst.b	($FFFFFFF8).w	; $02E3B0
	bpl.s	loc_02E3C8	; $02E3B4
	addq.b	#1,$22(a0)	; $02E3B6
	moveq	#$8,d0	; $02E3BA
	add.w	d0,$10(a0)	; $02E3BC
	add.w	d0,$46(a0)	; $02E3C0
	sub.b	d0,$7(a0)	; $02E3C4
loc_02E3C8:
	moveq	#$0,d0	; $02E3C8
	tst.b	(APPARENT_ACT).w	; $02E3CA
	beq.s	loc_02E3D4	; $02E3CE
	move.w	#$20,d0	; $02E3D0
loc_02E3D4:
	move.w	d0,$A(a0)	; $02E3D4
	move.l	#Obj_LevResultsGeneral,(a0)	; $02E3D8
Obj_LevResultsGeneral:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02E3DE
	jmp	(Draw_Sprite_01A5CE).l	; $02E3E2
Obj_LevelResultsTimeBonus:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02E3E8
	move.w	(TIME_BONUS_COUNTDOWN).w,d0	; $02E3EC
	bra.s	loc_02E404	; $02E3F0
Obj_LevelResultsRingBonus:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02E3F2
	move.w	(RING_BONUS_COUNTDOWN).w,d0	; $02E3F6
	bra.s	loc_02E404	; $02E3FA
Obj_LevelResultsTotal:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02E3FC
	move.w	(TOTAL_BONUS_COUNTUP).w,d0	; $02E400
loc_02E404:
	bsr.s	LevResults_DisplayScore_02E40C	; $02E404
	jmp	(Draw_Sprite_01A5CE).l	; $02E406
LevResults_DisplayScore_02E40C:
	move.w	#$7,$16(a0)	; $02E40C
	jsr	LevResults_GetDecimalScore_02E496(pc)	; $02E412
	rol.l	#4,d1	; $02E416
	lea	$18(a0),a1	; $02E418
	move.w	$10(a0),d2	; $02E41C
	subi.w	#$38,d2	; $02E420
	move.w	$14(a0),d3	; $02E424
	moveq	#$0,d4	; $02E428
	moveq	#$6,d5	; $02E42A
loc_02E42C:
	move.w	d2,(a1)+	; $02E42C
	move.w	d3,(a1)+	; $02E42E
	addq.w	#1,a1	; $02E430
	rol.l	#4,d1	; $02E432
	move.w	d1,d0	; $02E434
	andi.w	#$F,d0	; $02E436
	beq.s	loc_02E43E	; $02E43A
	moveq	#$1,d4	; $02E43C
loc_02E43E:
	add.w	d4,d0	; $02E43E
	move.b	d0,(a1)+	; $02E440
	addq.w	#8,d2	; $02E442
	dbf	d5,loc_02E42C	; $02E444
	rts	; $02E448
LevelResults_MoveElement_02E44A:
	movea.w	$48(a0),a1	; $02E44A
	move.w	$32(a1),d0	; $02E44E
	beq.s	loc_02E47E	; $02E452
	tst.b	$4(a0)	; $02E454
	bmi.s	loc_02E466	; $02E458
	subq.w	#1,$30(a1)	; $02E45A
	addq.w	#4,a7	; $02E45E
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02E460
loc_02E466:
	cmp.b	$28(a0),d0	; $02E466
	bcs.s	locret_02E494	; $02E46A
	move.w	#$FFE0,d0	; $02E46C
	tst.b	$5(a0)	; $02E470
	beq.s	loc_02E478	; $02E474
	neg.w	d0	; $02E476
loc_02E478:
	add.w	$10(a0),d0	; $02E478
	bra.s	loc_02E490	; $02E47C
loc_02E47E:
	moveq	#$10,d1	; $02E47E
	move.w	$10(a0),d0	; $02E480
	cmp.w	$46(a0),d0	; $02E484
	beq.s	loc_02E490	; $02E488
	blt.s	loc_02E48E	; $02E48A
	neg.w	d1	; $02E48C
loc_02E48E:
	add.w	d1,d0	; $02E48E
loc_02E490:
	move.w	d0,$10(a0)	; $02E490
locret_02E494:
	rts	; $02E494
LevResults_GetDecimalScore_02E496:
	clr.l	($FFFFEF40).w	; $02E496
	lea	TimeBonus(pc),a1	; $02E49A
	moveq	#$F,d2	; $02E49E
loc_02E4A0:
	ror.w	#1,d0	; $02E4A0
	bcs.s	loc_02E4A8	; $02E4A2
	subq.w	#3,a1	; $02E4A4
	bra.s	loc_02E4B6	; $02E4A6
loc_02E4A8:
	lea	($FFFFEF44).w,a2	; $02E4A8
	addi.w	#$0,d0	; $02E4AC
	abcd	-(a1),-(a2)	; $02E4B0
	abcd	-(a1),-(a2)	; $02E4B2
	abcd	-(a1),-(a2)	; $02E4B4
loc_02E4B6:
	dbf	d2,loc_02E4A0	; $02E4B6
	move.l	($FFFFEF40).w,d1	; $02E4BA
	rts	; $02E4BE
	dc.b $03,$27,$68,$01,$63,$84,$00,$81,$92,$00,$40,$96,$00,$20,$48,$00	; $02E4C0 data
	dc.b $10,$24,$00,$05,$12,$00,$02,$56,$00,$01,$28,$00,$00,$64,$00,$00	; $02E4D0 data
	dc.b $32,$00,$00,$16,$00,$00,$08,$00,$00,$04,$00,$00,$02,$00,$00,$01	; $02E4E0 data
TimeBonus:
	dc.b $13,$88,$13,$88,$03,$E8,$01,$F4,$01,$90,$01,$2C,$00,$64,$00,$0A	; $02E4F0 data
ObjArray_LevResults:
	dc.b $00,$02,$E3,$88,$00,$E0,$FD,$E0,$00,$B8,$13,$48,$00,$01,$00,$02	; $02E500 data
	dc.b $E3,$DE,$01,$30,$FE,$30,$00,$B8,$11,$30,$00,$01,$00,$02,$E3,$DE	; $02E510 data
	dc.b $00,$E8,$04,$68,$00,$CC,$10,$70,$00,$03,$00,$02,$E3,$DE,$01,$60	; $02E520 data
	dc.b $04,$E0,$00,$BC,$0F,$38,$00,$03,$00,$02,$E3,$DE,$00,$C0,$04,$C0	; $02E530 data
	dc.b $00,$F0,$0E,$20,$00,$05,$00,$02,$E3,$DE,$00,$E8,$04,$E8,$00,$F0	; $02E540 data
	dc.b $0C,$30,$00,$05,$00,$02,$E3,$E8,$01,$78,$05,$78,$00,$F0,$01,$40	; $02E550 data
	dc.b $00,$05,$00,$02,$E3,$DE,$00,$C0,$05,$00,$01,$00,$0D,$20,$00,$07	; $02E560 data
	dc.b $00,$02,$E3,$DE,$00,$E8,$05,$28,$01,$00,$0C,$30,$00,$07,$00,$02	; $02E570 data
	dc.b $E3,$F2,$01,$78,$05,$B8,$01,$00,$01,$40,$00,$07,$00,$02,$E3,$DE	; $02E580 data
	dc.b $00,$D4,$05,$54,$01,$1C,$0B,$30,$00,$09,$00,$02,$E3,$FC,$01,$78	; $02E590 data
	dc.b $05,$F8,$01,$1C,$01,$40,$00,$09	; $02E5A0 data
locret_02E5A8:
	rts	; $02E5A8
SpecialStage_Results_02E5AA:
	moveq	#-$1F,d0	; $02E5AA
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $02E5AC
	move.w	#$2700,sr	; $02E5B2
	move.w	(VDP_REG_1_COMMAND).w,d0	; $02E5B6
	andi.b	#$BF,d0	; $02E5BA
	move.w	d0,($C00004).l	; $02E5BE
	jsr	(Unresolved_00145E).l ; unresolved original control target $00145E	; $02E5C4
	lea	($C00004).l,a6	; $02E5CA
	move.w	#$8004,(a6)	; $02E5D0
	move.w	#$8230,(a6)	; $02E5D4
	move.w	#$8407,(a6)	; $02E5D8
	move.w	#$8B00,(a6)	; $02E5DC
	move.w	#$8C81,(a6)	; $02E5E0
	move.w	#$9011,(a6)	; $02E5E4
	lea	(SPRITE_TABLE_INPUT).w,a1	; $02E5E8
	moveq	#$0,d0	; $02E5EC
	move.w	#$FF,d1	; $02E5EE
loc_02E5F2:
	move.l	d0,(a1)+	; $02E5F2
	dbf	d1,loc_02E5F2	; $02E5F4
	lea	(PLAYER_1).w,a1	; $02E5F8
	moveq	#$0,d0	; $02E5FC
	move.w	#$7FF,d1	; $02E5FE
loc_02E602:
	move.l	d0,(a1)+	; $02E602
	dbf	d1,loc_02E602	; $02E604
	clr.w	(DMA_QUEUE).w	; $02E608
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $02E60C
	jsr	(loc_00B4BE).l	; $02E614
	clr.w	($FFFFFFD8).w	; $02E61A
	clr.w	(PLANE_BUFFER).w	; $02E61E
	clr.w	(SPECIAL_V_INT_ROUTINE).w	; $02E622
	clr.b	(UPDATE_HUD_TIMER).w	; $02E626
	moveq	#$0,d0	; $02E62A
	jsr	(loc_0019D0).l	; $02E62C
	lea	($39AF1E).l,a1	; $02E632
	move.w	#$A400,d2	; $02E638
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E63C
	lea	($39A786).l,a1	; $02E642
	cmpi.w	#$1,(PLAYER_MODE).w	; $02E648
	bls.s	loc_02E670	; $02E64E
	lea	($39ACAC).l,a1	; $02E650
	cmpi.w	#$3,(PLAYER_MODE).w	; $02E656
	beq.s	loc_02E670	; $02E65C
	lea	($39AA18).l,a1	; $02E65E
	tst.b	($FFFFFFF8).w	; $02E664
	bpl.s	loc_02E670	; $02E668
	lea	($39AB6A).l,a1	; $02E66A
loc_02E670:
	move.w	#$B000,d2	; $02E670
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E674
	lea	($39B3E4).l,a1	; $02E67A
	move.w	#$20,d2	; $02E680
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02E684
	move.l	#$2E5A8,($FFFFEF44).w	; $02E68A
loc_02E692:
	move.b	#$1E,(V_INT_ROUTINE).w	; $02E692
	jsr	(Unresolved_001EA4).l ; unresolved original control target $001EA4	; $02E698
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $02E69E
	jsr	(Unresolved_001A0A).l ; unresolved original control target $001A0A	; $02E6A4
	jsr	(loc_001DB2).l	; $02E6AA
	tst.b	(KOS_MODULES_LEFT).w	; $02E6B0
	bne.s	loc_02E692	; $02E6B4
	tst.l	(NEM_DECOMP_QUEUE).w	; $02E6B6
	bne.s	loc_02E692	; $02E6BA
	jsr	(HUD_DrawInitial_00E8BA).l	; $02E6BC
	move.b	#$1,(UPDATE_HUD_SCORE).w	; $02E6C2
	lea	Pal_Results_02E730(pc),a0	; $02E6C8
	lea	(NORMAL_PALETTE).w,a1	; $02E6CC
	moveq	#$1F,d0	; $02E6D0
loc_02E6D2:
	move.l	(a0)+,(a1)+	; $02E6D2
	dbf	d0,loc_02E6D2	; $02E6D4
	cmpi.w	#$3,(PLAYER_MODE).w	; $02E6D8
	bne.s	loc_02E6EE	; $02E6DE
	move.l	#$84E040C,($FFFFFC04).w	; $02E6E0
	move.w	#$206,($FFFFFC08).w	; $02E6E8
loc_02E6EE:
	jsr	(Init_SpriteTable_01A4C0).l	; $02E6EE
	move.l	#$2E7B0,($FFFFB128).w	; $02E6F4
	move.w	(VDP_REG_1_COMMAND).w,d0	; $02E6FC
	ori.b	#$40,d0	; $02E700
	move.w	d0,($C00004).l	; $02E704
loc_02E70A:
	move.b	#$8,(V_INT_ROUTINE).w	; $02E70A
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $02E710
	addq.w	#1,(LEVEL_FRAME_COUNTER).w	; $02E716
	jsr	(Process_Sprites_01A52C).l	; $02E71A
	jsr	(Render_Sprites_01A71C).l	; $02E720
	cmpi.b	#$48,(GAME_MODE).w	; $02E726
	beq.s	loc_02E70A	; $02E72C
	rts	; $02E72E
Pal_Results_02E730:
	binclude "General/Special Stage/Palettes/Results S3_02E730.bin"	; whole_file_exact_match
Obj_SpecialStage_Results_02E7B0:
	moveq	#$0,d0	; $02E7B0
	move.b	$5(a0),d0	; $02E7B2
	move.w	off_02E7BE(pc,d0.w),d1	; $02E7B6
	jmp	off_02E7BE(pc,d1.w)	; $02E7BA
off_02E7BE:
	dc.w loc_02E7CA-off_02E7BE	; $02E7BE
	dc.w loc_02E82C-off_02E7BE	; $02E7C0
	dc.w loc_02E898-off_02E7BE	; $02E7C2
	dc.w loc_02E8CC-off_02E7BE	; $02E7C4
	dc.w loc_02E922-off_02E7BE	; $02E7C6
	dc.w loc_02E96E-off_02E7BE	; $02E7C8
loc_02E7CA:
	lea	$4A(a0),a1	; $02E7CA
	lea	ObjDat2_2D5F0(pc),a2	; $02E7CE
	moveq	#$12,d1	; $02E7D2
loc_02E7D4:
	move.l	(a2)+,(a1)	; $02E7D4
	move.w	(a2)+,$46(a1)	; $02E7D6
	move.w	(a2)+,$10(a1)	; $02E7DA
	move.w	(a2)+,$14(a1)	; $02E7DE
	move.b	(a2)+,$22(a1)	; $02E7E2
	move.b	(a2)+,$7(a1)	; $02E7E6
	move.b	#$40,$4(a1)	; $02E7EA
	move.l	#$2EF96,$C(a1)	; $02E7F0
	move.w	a0,$48(a1)	; $02E7F8
	lea	$4A(a1),a1	; $02E7FC
	dbf	d1,loc_02E7D4	; $02E800
	move.w	(SPECIAL_STAGE_RING_COUNT).w,d0	; $02E804
	mulu.w	#$A,d0	; $02E808
	move.w	d0,(RING_BONUS_COUNTDOWN).w	; $02E80C
	clr.w	(TIME_BONUS_COUNTDOWN).w	; $02E810
	tst.w	(SPECIAL_STAGE_RINGS_LEFT).w	; $02E814
	bne.s	loc_02E820	; $02E818
	move.w	#$1388,(TIME_BONUS_COUNTDOWN).w	; $02E81A
loc_02E820:
	move.w	#$168,$2E(a0)	; $02E820
	addq.b	#2,$5(a0)	; $02E826
	rts	; $02E82A
loc_02E82C:
	tst.w	$2E(a0)	; $02E82C
	beq.s	loc_02E846	; $02E830
	subq.w	#1,$2E(a0)	; $02E832
	cmpi.w	#$121,$2E(a0)	; $02E836
	bne.s	locret_02E884	; $02E83C
	moveq	#$29,d0	; $02E83E
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $02E840
loc_02E846:
	moveq	#$0,d0	; $02E846
	tst.w	(TIME_BONUS_COUNTDOWN).w	; $02E848
	beq.s	loc_02E858	; $02E84C
	addi.w	#$A,d0	; $02E84E
	subi.w	#$A,(TIME_BONUS_COUNTDOWN).w	; $02E852
loc_02E858:
	tst.w	(RING_BONUS_COUNTDOWN).w	; $02E858
	beq.s	loc_02E868	; $02E85C
	addi.w	#$A,d0	; $02E85E
	subi.w	#$A,(RING_BONUS_COUNTDOWN).w	; $02E862
loc_02E868:
	tst.w	d0	; $02E868
	beq.s	loc_02E886	; $02E86A
	jsr	(HUD_AddToScore_00E6F0).l	; $02E86C
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02E872
	andi.w	#$3,d0	; $02E876
	bne.s	locret_02E884	; $02E87A
	moveq	#$5B,d0	; $02E87C
	jmp	(loc_00160A).l	; $02E87E
locret_02E884:
	rts	; $02E884
loc_02E886:
	moveq	#-$50,d0	; $02E886
	jsr	(loc_00160A).l	; $02E888
	move.w	#$78,$2E(a0)	; $02E88E
	addq.b	#2,$5(a0)	; $02E894
loc_02E898:
	tst.w	$2E(a0)	; $02E898
	beq.s	loc_02E8A4	; $02E89C
	subq.w	#1,$2E(a0)	; $02E89E
	rts	; $02E8A2
loc_02E8A4:
	cmpi.w	#$32,(SPECIAL_STAGE_RING_COUNT).w	; $02E8A4
	bcs.s	loc_02E8C8	; $02E8AA
	jsr	(Create_New_Sprite3_01B458).l	; $02E8AC
	bne.s	loc_02E8C8	; $02E8B2
	move.l	#loc_02EBCE,(a1)	; $02E8B4
	move.w	#$10E,$2E(a0)	; $02E8BA
	moveq	#-$54,d0	; $02E8C0
	jsr	(loc_00160A).l	; $02E8C2
loc_02E8C8:
	addq.b	#2,$5(a0)	; $02E8C8
loc_02E8CC:
	tst.w	$2E(a0)	; $02E8CC
	beq.s	loc_02E8D8	; $02E8D0
	subq.w	#1,$2E(a0)	; $02E8D2
	rts	; $02E8D6
loc_02E8D8:
	cmpi.w	#$1,(PLAYER_MODE).w	; $02E8D8
	bhi.s	loc_02E91A	; $02E8DE
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02E8E0
	bne.s	loc_02E91A	; $02E8E4
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02E8E6
	bcs.s	loc_02E91A	; $02E8EC
	lea	($FFFFB57E).w,a1	; $02E8EE
	moveq	#$4,d0	; $02E8F2
loc_02E8F4:
	move.l	#loc_02EC04,(a1)	; $02E8F4
	lea	$4A(a1),a1	; $02E8FA
	dbf	d0,loc_02E8F4	; $02E8FE
	move.w	#$4,($FFFFB640).w	; $02E902
	move.w	#$4,($FFFFB6D4).w	; $02E908
	move.w	#$5,$30(a0)	; $02E90E
	addq.b	#2,$5(a0)	; $02E914
	rts	; $02E918
loc_02E91A:
	move.b	#$C,(GAME_MODE).w	; $02E91A
	rts	; $02E920
loc_02E922:
	tst.w	$30(a0)	; $02E922
	bne.s	locret_02E96C	; $02E926
	lea	($FFFFB57E).w,a1	; $02E928
	lea	Data_02EA66(pc),a2	; $02E92C
	moveq	#$4,d1	; $02E930
loc_02E932:
	move.l	(a2)+,(a1)	; $02E932
	move.w	(a2)+,$46(a1)	; $02E934
	move.w	(a2)+,$10(a1)	; $02E938
	move.w	(a2)+,$14(a1)	; $02E93C
	move.b	(a2)+,$22(a1)	; $02E940
	move.b	(a2)+,$7(a1)	; $02E944
	move.b	#$40,$4(a1)	; $02E948
	move.l	#$2EF96,$C(a1)	; $02E94E
	move.w	a0,$48(a1)	; $02E956
	lea	$4A(a1),a1	; $02E95A
	dbf	d1,loc_02E932	; $02E95E
	move.w	#$F0,$2E(a0)	; $02E962
	addq.b	#2,$5(a0)	; $02E968
locret_02E96C:
	rts	; $02E96C
loc_02E96E:
	tst.w	$2E(a0)	; $02E96E
	beq.s	loc_02E97A	; $02E972
	subq.w	#1,$2E(a0)	; $02E974
	rts	; $02E978
loc_02E97A:
	move.b	#$C,(GAME_MODE).w	; $02E97A
	rts	; $02E980
ObjDat2_2D5F0:
	dc.b $00,$02,$EA,$A2,$01,$20,$04,$E0,$01,$00,$17,$60,$00,$02,$EA,$A2	; $02E982 data
	dc.b $00,$C0,$04,$C0,$01,$18,$18,$58,$00,$02,$EA,$AC,$01,$78,$05,$78	; $02E992 data
	dc.b $01,$18,$01,$40,$00,$02,$EA,$A2,$00,$C0,$05,$00,$01,$28,$19,$40	; $02E9A2 data
	dc.b $00,$02,$EA,$B6,$01,$78,$05,$B8,$01,$28,$01,$40,$00,$02,$EA,$C8	; $02E9B2 data
	dc.b $00,$C0,$05,$40,$01,$38,$1A,$48,$00,$02,$EA,$DC,$01,$20,$01,$20	; $02E9C2 data
	dc.b $00,$D0,$1B,$00,$00,$02,$EA,$DC,$01,$10,$01,$10,$00,$E8,$1C,$01	; $02E9D2 data
	dc.b $00,$02,$EA,$DC,$01,$30,$01,$30,$00,$E8,$1D,$02,$00,$02,$EA,$DC	; $02E9E2 data
	dc.b $01,$00,$01,$00,$00,$D0,$1E,$03,$00,$02,$EA,$DC,$01,$40,$01,$40	; $02E9F2 data
	dc.b $00,$D0,$1F,$04,$00,$02,$EA,$DC,$00,$F0,$00,$F0,$00,$E8,$20,$05	; $02EA02 data
	dc.b $00,$02,$EA,$DC,$01,$50,$01,$50,$00,$E8,$21,$06,$00,$02,$EA,$FE	; $02EA12 data
	dc.b $01,$20,$04,$60,$00,$A0,$22,$60,$00,$02,$EB,$08,$00,$D4,$03,$94	; $02EA22 data
	dc.b $00,$98,$13,$48,$00,$02,$EB,$3E,$01,$24,$03,$E4,$00,$98,$23,$48	; $02EA32 data
	dc.b $00,$02,$EB,$70,$01,$20,$04,$60,$00,$B0,$24,$64,$00,$02,$EB,$92	; $02EA42 data
	dc.b $01,$14,$03,$D4,$00,$98,$25,$20,$00,$02,$EB,$BA,$01,$18,$04,$58	; $02EA52 data
	dc.b $00,$B0,$26,$10	; $02EA62 data
Data_02EA66:
	dc.b $00,$02,$EA,$A2,$01,$20,$04,$20,$00,$98,$27,$60,$00,$02,$EA,$A2	; $02EA66 data
	dc.b $01,$00,$04,$00,$00,$98,$13,$48,$00,$02,$EA,$A2,$00,$C0,$04,$40	; $02EA76 data
	dc.b $00,$B0,$28,$20,$00,$02,$EA,$A2,$00,$E8,$04,$68,$00,$B0,$12,$50	; $02EA86 data
	dc.b $00,$02,$EA,$A2,$01,$38,$04,$B8,$00,$B0,$13,$48	; $02EA96 data
loc_02EAA2:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02EAA2
	jmp	(Draw_Sprite_01A5CE).l	; $02EAA6
loc_02EAAC:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02EAAC
	move.w	(RING_BONUS_COUNTDOWN).w,d0	; $02EAB0
	bra.s	loc_02EABE	; $02EAB4
loc_02EAB6:
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02EAB6
	move.w	(TIME_BONUS_COUNTDOWN).w,d0	; $02EABA
loc_02EABE:
	jsr	LevResults_DisplayScore_02E40C(pc)	; $02EABE
	jmp	(Draw_Sprite_01A5CE).l	; $02EAC2
loc_02EAC8:
	cmpi.w	#$32,(SPECIAL_STAGE_RING_COUNT).w	; $02EAC8
	bcs.w	loc_02EC30	; $02EACE
	jsr	LevelResults_MoveElement_02E44A(pc)	; $02EAD2
	jmp	(Draw_Sprite_01A5CE).l	; $02EAD6
loc_02EADC:
	lea	(COLLECTED_EMERALDS_ARRAY).w,a1	; $02EADC
	moveq	#$0,d0	; $02EAE0
	move.b	$7(a0),d0	; $02EAE2
	tst.b	$0(a1,d0.w)	; $02EAE6
	beq.w	loc_02EC30	; $02EAEA
	btst	#$0,($FFFFFE05).w	; $02EAEE
	beq.s	locret_02EAFC	; $02EAF4
	jmp	(Draw_Sprite_01A5CE).l	; $02EAF6
locret_02EAFC:
	rts	; $02EAFC
loc_02EAFE:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EAFE
	beq.w	loc_02EC30	; $02EB02
	bra.s	loc_02EAA2	; $02EB06
loc_02EB08:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EB08
	bne.w	loc_02EC30	; $02EB0C
	jsr	sub_02EC36(pc)	; $02EB10
	add.w	d0,$10(a0)	; $02EB14
	add.w	d0,$46(a0)	; $02EB18
	add.b	d1,$22(a0)	; $02EB1C
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02EB20
	bcs.s	loc_02EB34	; $02EB26
	subi.w	#$10,$10(a0)	; $02EB28
	subi.w	#$10,$46(a0)	; $02EB2E
loc_02EB34:
	lea	(loc_02EAA2).l,a1	; $02EB34
	move.l	a1,(a0)	; $02EB3A
	jmp	(a1)	; $02EB3C
loc_02EB3E:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EB3E
	bne.w	loc_02EC30	; $02EB42
	jsr	sub_02EC36(pc)	; $02EB46
	sub.w	d0,$10(a0)	; $02EB4A
	sub.w	d0,$46(a0)	; $02EB4E
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02EB52
	bcs.s	loc_02EB66	; $02EB58
	subi.w	#$10,$10(a0)	; $02EB5A
	subi.w	#$10,$46(a0)	; $02EB60
loc_02EB66:
	lea	(loc_02EAA2).l,a1	; $02EB66
	move.l	a1,(a0)	; $02EB6C
	jmp	(a1)	; $02EB6E
loc_02EB70:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EB70
	bne.w	loc_02EC30	; $02EB74
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02EB78
	bcs.s	loc_02EB88	; $02EB7E
	subq.w	#8,$10(a0)	; $02EB80
	subq.w	#8,$46(a0)	; $02EB84
loc_02EB88:
	lea	(loc_02EAA2).l,a1	; $02EB88
	move.l	a1,(a0)	; $02EB8E
	jmp	(a1)	; $02EB90
loc_02EB92:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EB92
	bne.w	loc_02EC30	; $02EB96
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02EB9A
	bcs.w	loc_02EC30	; $02EBA0
	jsr	sub_02EC36(pc)	; $02EBA4
	sub.w	d0,$10(a0)	; $02EBA8
	sub.w	d0,$46(a0)	; $02EBAC
	lea	(loc_02EAA2).l,a1	; $02EBB0
	move.l	a1,(a0)	; $02EBB6
	jmp	(a1)	; $02EBB8
loc_02EBBA:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $02EBBA
	bne.w	loc_02EC30	; $02EBBE
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $02EBC2
	bcs.s	loc_02EC30	; $02EBC8
	bra.w	loc_02EAA2	; $02EBCA
loc_02EBCE:
	move.l	#$2EF96,$C(a0)	; $02EBCE
	move.w	#$17C,$10(a0)	; $02EBD6
	move.w	#$14C,$14(a0)	; $02EBDC
	move.w	(PLAYER_MODE).w,d0	; $02EBE2
	subq.w	#1,d0	; $02EBE6
	bcc.s	loc_02EBEC	; $02EBE8
	moveq	#$0,d0	; $02EBEA
loc_02EBEC:
	addi.w	#$29,d0	; $02EBEC
	move.b	d0,$22(a0)	; $02EBF0
	btst	#$3,($FFFFFE05).w	; $02EBF4
	beq.s	locret_02EC02	; $02EBFA
	jmp	(Draw_Sprite_01A5CE).l	; $02EBFC
locret_02EC02:
	rts	; $02EC02
loc_02EC04:
	tst.w	$2E(a0)	; $02EC04
	beq.s	loc_02EC10	; $02EC08
	subq.w	#1,$2E(a0)	; $02EC0A
	bra.s	loc_02EC2A	; $02EC0E
loc_02EC10:
	tst.b	$4(a0)	; $02EC10
	bmi.s	loc_02EC24	; $02EC14
	movea.w	$48(a0),a1	; $02EC16
	subq.w	#1,$30(a1)	; $02EC1A
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02EC1E
loc_02EC24:
	addi.w	#$20,$10(a0)	; $02EC24
loc_02EC2A:
	jmp	(Draw_Sprite_01A5CE).l	; $02EC2A
loc_02EC30:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02EC30
sub_02EC36:
	moveq	#$0,d0	; $02EC36
	moveq	#$0,d1	; $02EC38
	cmpi.w	#$1,(PLAYER_MODE).w	; $02EC3A
	bls.s	locret_02EC5C	; $02EC40
	moveq	#-$18,d0	; $02EC42
	moveq	#$3,d1	; $02EC44
	cmpi.w	#$3,(PLAYER_MODE).w	; $02EC46
	beq.s	locret_02EC5C	; $02EC4C
	moveq	#$0,d0	; $02EC4E
	moveq	#$1,d1	; $02EC50
	tst.b	($FFFFFFF8).w	; $02EC52
	bpl.s	locret_02EC5C	; $02EC56
	moveq	#$4,d0	; $02EC58
	moveq	#$2,d1	; $02EC5A
locret_02EC5C:
	rts	; $02EC5C
Map_GameOver_02EC5E:
	dc.b $00,$08,$00,$16,$00,$24,$00,$32	; $02EC5E data
word_02EC66:
	dc.b $00,$02,$F8,$0D,$00,$00,$FF,$B8,$F8,$0D,$00,$08,$FF,$D8	; $02EC66 data
word_02EC74:
	dc.b $00,$02,$F8,$0D,$00,$14,$00,$08,$F8,$0D,$00,$0C,$00,$28	; $02EC74 data
word_02EC82:
	dc.b $00,$02,$F8,$09,$00,$1C,$FF,$C4,$F8,$0D,$00,$08,$FF,$DC	; $02EC82 data
word_02EC90:
	dc.b $00,$02,$F8,$0D,$00,$14,$00,$0C,$F8,$0D,$00,$0C,$00,$2C	; $02EC90 data
Map_TitleCard:
	dc.b $00,$2A,$00,$2C,$00,$8E,$00,$9C,$00,$B6,$00,$FA,$01,$32,$01,$7C	; $02EC9E data
	dc.b $01,$CC,$02,$1C,$02,$42,$00,$2A,$00,$2A,$00,$2A,$00,$2A,$00,$2A	; $02ECAE data
	dc.b $00,$2A,$00,$2A,$02,$80,$02,$B8,$02,$D8	; $02ECBE data
Map_TitleCard_Blank:
	dc.b $00,$00	; $02ECC8 data
Map_TitleCard_Banner:
	dc.b $00,$10,$58,$09,$85,$10,$FF,$E8,$58,$09,$85,$16,$00,$00,$90,$0F	; $02ECCA data
	dc.b $85,$00,$FF,$E0,$90,$0F,$85,$00,$00,$00,$B0,$0F,$85,$00,$FF,$E0	; $02ECDA data
	dc.b $B0,$0F,$85,$00,$00,$00,$D0,$0F,$85,$00,$FF,$E0,$D0,$0F,$85,$00	; $02ECEA data
	dc.b $00,$00,$F0,$0F,$85,$00,$FF,$E0,$F0,$0F,$85,$00,$00,$00,$10,$0F	; $02ECFA data
	dc.b $85,$00,$FF,$E0,$10,$0F,$85,$00,$00,$00,$30,$0F,$85,$00,$FF,$E0	; $02ED0A data
	dc.b $30,$0F,$85,$00,$00,$00,$50,$0F,$85,$00,$FF,$E0,$50,$0F,$85,$00	; $02ED1A data
	dc.b $00,$00	; $02ED2A data
Map_TitleCard_Act:
	dc.b $00,$02,$10,$09,$85,$37,$FF,$E4,$00,$0F,$85,$3D,$FF,$F5	; $02ED2C data
Map_TitleCard_Zone:
	dc.b $00,$04,$00,$06,$85,$31,$FF,$DC,$00,$0A,$85,$28,$FF,$EC,$00,$06	; $02ED3A data
	dc.b $85,$22,$00,$04,$00,$06,$85,$1C,$00,$14	; $02ED4A data
Map_TitleCard_AIZ:
	dc.b $00,$0B,$00,$06,$85,$4D,$FF,$E0,$00,$06,$85,$22,$FF,$F0,$00,$06	; $02ED54 data
	dc.b $85,$59,$00,$00,$00,$06,$85,$1C,$00,$10,$00,$02,$85,$62,$00,$20	; $02ED64 data
	dc.b $00,$02,$85,$5F,$00,$30,$00,$06,$85,$65,$00,$38,$00,$02,$85,$62	; $02ED74 data
	dc.b $00,$48,$00,$06,$85,$4D,$00,$50,$00,$06,$85,$22,$00,$60,$00,$06	; $02ED84 data
	dc.b $85,$53,$00,$70	; $02ED94 data
Map_TitleCard_HCZ:
	dc.b $00,$09,$00,$06,$85,$59,$FF,$F0,$00,$06,$85,$6E,$00,$00,$00,$06	; $02ED98 data
	dc.b $85,$53,$00,$10,$00,$06,$85,$62,$00,$20,$00,$0A,$85,$28,$00,$30	; $02EDA8 data
	dc.b $00,$06,$85,$4D,$00,$48,$00,$02,$85,$5F,$00,$58,$00,$06,$85,$68	; $02EDB8 data
	dc.b $00,$60,$00,$06,$85,$6E,$00,$70	; $02EDC8 data
Map_TitleCard_MGZ:
	dc.b $00,$0C,$00,$0A,$85,$68,$FF,$B8,$00,$06,$85,$4D,$FF,$D0,$00,$06	; $02EDD0 data
	dc.b $85,$71,$FF,$E0,$00,$06,$85,$53,$FF,$F0,$00,$02,$85,$65,$00,$00	; $02EDE0 data
	dc.b $00,$06,$85,$1C,$00,$08,$00,$06,$85,$5F,$00,$20,$00,$06,$85,$4D	; $02EDF0 data
	dc.b $00,$30,$00,$06,$85,$71,$00,$40,$00,$06,$85,$59,$00,$50,$00,$06	; $02EE00 data
	dc.b $85,$1C,$00,$60,$00,$06,$85,$22,$00,$70	; $02EE10 data
Map_TitleCard_CNZ:
	dc.b $00,$0D,$00,$06,$85,$53,$FF,$C0,$00,$06,$85,$4D,$FF,$D0,$00,$06	; $02EE1A data
	dc.b $85,$6B,$FF,$E0,$00,$06,$85,$22,$FF,$F0,$00,$02,$85,$65,$00,$00	; $02EE2A data
	dc.b $00,$06,$85,$77,$00,$08,$00,$06,$85,$4D,$00,$18,$00,$02,$85,$68	; $02EE3A data
	dc.b $00,$28,$00,$06,$85,$22,$00,$38,$00,$02,$85,$65,$00,$48,$00,$06	; $02EE4A data
	dc.b $85,$59,$00,$50,$00,$06,$85,$5F,$00,$60,$00,$06,$85,$71,$00,$70	; $02EE5A data
Map_TitleCard_FBZ:
	dc.b $00,$0D,$00,$06,$85,$59,$FF,$B8,$00,$02,$85,$68,$FF,$C8,$00,$06	; $02EE6A data
	dc.b $85,$77,$FF,$D0,$00,$02,$85,$65,$FF,$E0,$00,$06,$85,$22,$FF,$E8	; $02EE7A data
	dc.b $00,$06,$85,$5F,$FF,$F8,$00,$06,$85,$53,$00,$10,$00,$06,$85,$4D	; $02EE8A data
	dc.b $00,$20,$00,$06,$85,$71,$00,$30,$00,$06,$85,$71,$00,$40,$00,$06	; $02EE9A data
	dc.b $85,$1C,$00,$50,$00,$06,$85,$6B,$00,$60,$00,$06,$85,$77,$00,$70	; $02EEAA data
Map_TitleCard_ICZ:
	dc.b $00,$06,$00,$02,$85,$59,$00,$28,$00,$06,$85,$53,$00,$30,$00,$06	; $02EEBA data
	dc.b $85,$1C,$00,$40,$00,$06,$85,$53,$00,$50,$00,$06,$85,$4D,$00,$60	; $02EECA data
	dc.b $00,$06,$85,$5C,$00,$70	; $02EEDA data
Map_TitleCard_LBZ:
	dc.b $00,$0A,$00,$02,$85,$65,$FF,$E0,$00,$06,$85,$4D,$FF,$E8,$00,$06	; $02EEE0 data
	dc.b $85,$6E,$FF,$F8,$00,$06,$85,$22,$00,$08,$00,$06,$85,$59,$00,$18	; $02EEF0 data
	dc.b $00,$06,$85,$5F,$00,$28,$00,$06,$85,$53,$00,$40,$00,$06,$85,$4D	; $02EF00 data
	dc.b $00,$50,$00,$06,$85,$68,$00,$60,$00,$06,$85,$1C,$00,$70	; $02EF10 data
Map_TitleCard_Competition:
	dc.b $00,$09,$EC,$0F,$85,$00,$FF,$C4,$EC,$0F,$85,$10,$FF,$E4,$EC,$0F	; $02EF1E data
	dc.b $85,$20,$00,$04,$EC,$09,$85,$30,$00,$24,$FC,$04,$85,$36,$00,$24	; $02EF2E data
	dc.b $04,$00,$85,$35,$00,$24,$0C,$0C,$85,$38,$FF,$C4,$0C,$0C,$85,$38	; $02EF3E data
	dc.b $FF,$E4,$0C,$0C,$85,$3C,$00,$04	; $02EF4E data
Map_TitleCard_Bonus:
	dc.b $00,$05,$00,$06,$85,$53,$00,$00,$00,$0A,$85,$28,$00,$10,$00,$06	; $02EF56 data
	dc.b $85,$5F,$00,$28,$00,$06,$85,$71,$00,$38,$00,$06,$85,$65,$00,$48	; $02EF66 data
Map_TitleCard_Stage:
	dc.b $00,$05,$00,$06,$85,$65,$00,$00,$00,$06,$85,$6B,$00,$10,$00,$06	; $02EF76 data
	dc.b $85,$4D,$00,$20,$00,$06,$85,$59,$00,$30,$00,$06,$85,$1C,$00,$40	; $02EF86 data
Map_Results:
	dc.b $00,$58,$00,$5A,$00,$62,$00,$6A,$00,$72,$00,$7A,$00,$82,$00,$8A	; $02EF96 data
	dc.b $00,$92,$00,$9A,$00,$A2,$00,$AA,$00,$BE,$00,$D2,$00,$DA,$00,$E2	; $02EFA6 data
	dc.b $00,$F0,$01,$16,$01,$2A,$01,$3E,$01,$52,$01,$66,$01,$74,$01,$8E	; $02EFB6 data
	dc.b $01,$AE,$01,$C8,$01,$DC,$01,$F0,$01,$F8,$02,$00,$02,$08,$02,$10	; $02EFC6 data
	dc.b $02,$18,$02,$20,$02,$28,$02,$72,$02,$8C,$02,$D6,$02,$E4,$02,$EC	; $02EFD6 data
	dc.b $03,$12,$03,$20,$03,$28,$03,$30	; $02EFE6 data
word_02EFEE:
	dc.b $00,$00	; $02EFEE data
word_02EFF0:
	dc.b $00,$01,$00,$01,$A5,$20,$00,$00	; $02EFF0 data
word_02EFF8:
	dc.b $00,$01,$00,$01,$A5,$22,$00,$00	; $02EFF8 data
word_02F000:
	dc.b $00,$01,$00,$01,$A5,$24,$00,$00	; $02F000 data
word_02F008:
	dc.b $00,$01,$00,$01,$A5,$26,$00,$00	; $02F008 data
word_02F010:
	dc.b $00,$01,$00,$01,$A5,$28,$00,$00	; $02F010 data
word_02F018:
	dc.b $00,$01,$00,$01,$A5,$2A,$00,$00	; $02F018 data
word_02F020:
	dc.b $00,$01,$00,$01,$A5,$2C,$00,$00	; $02F020 data
word_02F028:
	dc.b $00,$01,$00,$01,$A5,$2E,$00,$00	; $02F028 data
word_02F030:
	dc.b $00,$01,$00,$01,$A5,$30,$00,$00	; $02F030 data
word_02F038:
	dc.b $00,$01,$00,$01,$A5,$32,$00,$00	; $02F038 data
word_02F040:
	dc.b $00,$03,$00,$01,$A5,$44,$00,$00,$00,$0D,$A5,$42,$00,$08,$F6,$06	; $02F040 data
	dc.b $85,$34,$00,$24	; $02F050 data
word_02F054:
	dc.b $00,$03,$00,$0D,$A5,$3A,$00,$00,$00,$01,$A6,$CA,$00,$20,$F6,$06	; $02F054 data
	dc.b $85,$34,$00,$24	; $02F064 data
word_02F068:
	dc.b $00,$01,$00,$0D,$A6,$D2,$00,$00	; $02F068 data
word_02F070:
	dc.b $00,$01,$00,$0D,$A6,$DA,$00,$00	; $02F070 data
word_02F078:
	dc.b $00,$02,$10,$09,$85,$4A,$00,$00,$00,$0F,$85,$70,$00,$11	; $02F078 data
word_02F086:
	dc.b $00,$06,$00,$05,$85,$60,$00,$00,$00,$05,$85,$54,$00,$10,$00,$05	; $02F086 data
	dc.b $85,$5C,$00,$20,$00,$05,$85,$58,$00,$30,$00,$05,$85,$64,$00,$40	; $02F096 data
	dc.b $00,$0D,$85,$50,$00,$50	; $02F0A6 data
word_02F0AC:
	dc.b $00,$03,$00,$05,$85,$50,$00,$00,$00,$05,$85,$58,$00,$10,$00,$05	; $02F0AC data
	dc.b $85,$60,$00,$1E	; $02F0BC data
word_02F0C0:
	dc.b $00,$03,$00,$0D,$85,$80,$00,$00,$00,$0D,$85,$88,$00,$20,$00,$05	; $02F0C0 data
	dc.b $85,$90,$00,$40	; $02F0D0 data
word_02F0D4:
	dc.b $00,$03,$00,$0D,$85,$94,$00,$01,$00,$0D,$85,$9C,$00,$21,$00,$01	; $02F0D4 data
	dc.b $85,$A4,$00,$41	; $02F0E4 data
word_02F0E8:
	dc.b $00,$03,$00,$0D,$85,$80,$00,$06,$00,$0D,$85,$88,$00,$26,$00,$01	; $02F0E8 data
	dc.b $85,$90,$00,$46	; $02F0F8 data
word_02F0FC:
	dc.b $00,$02,$00,$0D,$85,$80,$00,$01,$00,$0D,$85,$88,$00,$21	; $02F0FC data
word_02F10A:
	dc.b $00,$04,$00,$0D,$85,$80,$00,$04,$00,$0D,$85,$88,$00,$24,$00,$0D	; $02F10A data
	dc.b $85,$90,$00,$44,$00,$09,$85,$98,$00,$64	; $02F11A data
word_02F124:
	dc.b $00,$05,$00,$0D,$66,$CA,$FF,$A0,$00,$01,$66,$E2,$FF,$C0,$00,$09	; $02F124 data
	dc.b $26,$E4,$00,$28,$00,$0D,$26,$EA,$00,$40,$F6,$06,$05,$34,$FF,$C4	; $02F134 data
word_02F144:
	dc.b $00,$04,$00,$0D,$66,$D2,$00,$00,$00,$0D,$65,$3A,$00,$28,$00,$01	; $02F144 data
	dc.b $66,$CA,$00,$48,$F6,$06,$05,$34,$00,$4C	; $02F154 data
word_02F15E:
	dc.b $00,$03,$00,$0D,$60,$59,$00,$00,$00,$09,$60,$61,$00,$20,$F6,$06	; $02F15E data
	dc.b $05,$34,$00,$34	; $02F16E data
word_02F172:
	dc.b $00,$03,$00,$0D,$60,$67,$00,$00,$00,$0D,$60,$6F,$00,$20,$F6,$06	; $02F172 data
	dc.b $05,$34,$00,$3C	; $02F182 data
word_02F186:
	dc.b $00,$01,$F8,$05,$40,$49,$FF,$F8	; $02F186 data
word_02F18E:
	dc.b $00,$01,$F8,$05,$40,$45,$FF,$F8	; $02F18E data
word_02F196:
	dc.b $00,$01,$F8,$05,$40,$4D,$FF,$F8	; $02F196 data
word_02F19E:
	dc.b $00,$01,$F8,$05,$20,$45,$FF,$F8	; $02F19E data
word_02F1A6:
	dc.b $00,$01,$F8,$05,$00,$55,$FF,$F8	; $02F1A6 data
word_02F1AE:
	dc.b $00,$01,$F8,$05,$00,$51,$FF,$F8	; $02F1AE data
word_02F1B6:
	dc.b $00,$01,$F8,$05,$20,$49,$FF,$F8	; $02F1B6 data
word_02F1BE:
	dc.b $00,$0C,$00,$05,$60,$37,$FF,$A0,$00,$05,$60,$2F,$FF,$B0,$00,$05	; $02F1BE data
	dc.b $60,$11,$FF,$C0,$00,$05,$60,$09,$FF,$D0,$00,$01,$60,$1D,$FF,$E0	; $02F1CE data
	dc.b $00,$05,$60,$01,$FF,$E8,$00,$05,$60,$1F,$FF,$F8,$00,$05,$60,$37	; $02F1DE data
	dc.b $00,$10,$00,$05,$60,$3B,$00,$20,$00,$05,$60,$01,$00,$30,$00,$05	; $02F1EE data
	dc.b $60,$15,$00,$40,$00,$05,$60,$11,$00,$50	; $02F1FE data
word_02F208:
	dc.b $00,$04,$00,$05,$60,$15,$00,$00,$00,$05,$60,$2B,$00,$10,$00,$05	; $02F208 data
	dc.b $60,$3B,$00,$20,$00,$05,$60,$01,$00,$38	; $02F218 data
word_02F222:
	dc.b $00,$0C,$00,$05,$60,$09,$FF,$9C,$00,$05,$60,$19,$FF,$AC,$00,$05	; $02F222 data
	dc.b $60,$01,$FF,$BC,$00,$05,$60,$2B,$FF,$CC,$00,$05,$60,$37,$FF,$DC	; $02F232 data
	dc.b $00,$05,$60,$11,$FF,$F4,$00,$05,$60,$23,$00,$04,$00,$05,$60,$11	; $02F242 data
	dc.b $00,$14,$00,$05,$60,$33,$00,$24,$00,$05,$60,$01,$00,$34,$00,$05	; $02F252 data
	dc.b $60,$1F,$00,$44,$00,$05,$60,$0D,$00,$54	; $02F262 data
word_02F26C:
	dc.b $00,$02,$00,$05,$60,$1F,$00,$48,$00,$05,$60,$1F,$00,$58	; $02F26C data
word_02F27A:
	dc.b $00,$01,$00,$05,$60,$37,$00,$64	; $02F27A data
word_02F282:
	dc.b $00,$06,$00,$05,$60,$27,$FF,$A0,$00,$05,$60,$2B,$FF,$B0,$00,$09	; $02F282 data
	dc.b $60,$3F,$FF,$C0,$00,$05,$60,$09,$00,$30,$00,$05,$60,$01,$00,$40	; $02F292 data
	dc.b $00,$05,$60,$27,$00,$50	; $02F2A2 data
word_02F2A8:
	dc.b $00,$02,$00,$05,$60,$05,$00,$00,$00,$05,$60,$11,$00,$10	; $02F2A8 data
word_02F2B6:
	dc.b $00,$01,$E8,$0A,$00,$77,$FF,$F4	; $02F2B6 data
word_02F2BE:
	dc.b $00,$01,$E8,$0A,$00,$80,$FF,$F4	; $02F2BE data
word_02F2C6:
	dc.b $00,$01,$E8,$0A,$00,$89,$FF,$F4	; $02F2C6 data
LoadEnemyArt:
	lea	off_02F2F2(pc),a6	; $02F2CE
	move.w	(APPARENT_ZONE).w,d0	; $02F2D2
	ror.b	#1,d0	; $02F2D6
	lsr.w	#6,d0	; $02F2D8
	adda.w	$0(a6,d0.w),a6	; $02F2DA
	move.w	(a6)+,d6	; $02F2DE
	bmi.s	locret_02F2F0	; $02F2E0
loc_02F2E2:
	movea.l	(a6)+,a1	; $02F2E2
	move.w	(a6)+,d2	; $02F2E4
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02F2E6
	dbf	d6,loc_02F2E2	; $02F2EC
locret_02F2F0:
	rts	; $02F2F0
off_02F2F2:
	dc.b $00,$34,$00,$34,$00,$48,$00,$62,$00,$7C,$00,$90,$00,$9E,$00,$9E	; $02F2F2 data
	dc.b $00,$B8,$00,$B8,$00,$C6,$00,$C6,$00,$D4,$00,$D4,$00,$D4,$00,$D4	; $02F302 data
	dc.b $00,$D4,$00,$D4,$00,$D4,$00,$D4,$00,$D4,$00,$D4,$00,$D4,$00,$D4	; $02F312 data
	dc.b $00,$D4,$00,$D4	; $02F322 data
PLCKosM_AIZ:
	dc.b $00,$02,$00,$36,$80,$0C,$A9,$00,$00,$36,$7D,$CA,$A5,$40,$00,$36	; $02F326 data
	dc.b $81,$FE,$AB,$E0,$00,$03,$00,$36,$A7,$C6,$A7,$20,$00,$36,$A9,$68	; $02F336 data
	dc.b $A0,$00,$00,$36,$A6,$C4,$A9,$A0,$00,$36,$AD,$8A,$AB,$20,$00,$03	; $02F346 data
	dc.b $00,$36,$A5,$52,$A7,$20,$00,$36,$A9,$68,$A0,$00,$00,$36,$A6,$C4	; $02F356 data
	dc.b $A9,$A0,$00,$36,$AD,$8A,$AB,$20,$00,$02,$00,$36,$E0,$C4,$A6,$00	; $02F366 data
	dc.b $00,$36,$B0,$2C,$A9,$E0,$00,$36,$D5,$72,$AE,$00,$00,$01,$00,$36	; $02F376 data
	dc.b $E0,$C4,$A6,$00,$00,$36,$E2,$D6,$A9,$E0,$00,$03,$00,$37,$00,$CA	; $02F386 data
	dc.b $A4,$80,$00,$37,$03,$EC,$AA,$40,$00,$37,$00,$58,$AE,$00,$00,$37	; $02F396 data
	dc.b $06,$0E,$AE,$80,$00,$01,$00,$37,$15,$5A,$A0,$00,$00,$37,$18,$5C	; $02F3A6 data
	dc.b $A5,$00,$00,$01,$00,$37,$51,$34,$AB,$00,$00,$37,$51,$C6,$A9,$00	; $02F3B6 data
	dc.b $00,$03,$00,$37,$79,$96,$A4,$80,$00,$37,$7D,$1A,$AD,$C0,$00,$37	; $02F3C6 data
	dc.b $7B,$E8,$A8,$E0,$00,$37,$7D,$FC,$AB,$00	; $02F3D6 data
Obj_Bubbler:
	moveq	#$0,d0	; $02F3E0
	move.b	$5(a0),d0	; $02F3E2
	move.w	off_02F3EE(pc,d0.w),d1	; $02F3E6
	jmp	off_02F3EE(pc,d1.w)	; $02F3EA
off_02F3EE:
	dc.w loc_02F3FA-off_02F3EE	; $02F3EE
	dc.w loc_02F458-off_02F3EE	; $02F3F0
	dc.w loc_02F472-off_02F3EE	; $02F3F2
	dc.w loc_02F4D4-off_02F3EE	; $02F3F4
	dc.w loc_02F4F2-off_02F3EE	; $02F3F6
	dc.w loc_02F4F8-off_02F3EE	; $02F3F8
loc_02F3FA:
	addq.b	#2,$5(a0)	; $02F3FA
	move.l	#$2F75A,$C(a0)	; $02F3FE
	move.w	#$45C,$A(a0)	; $02F406
	move.b	#$84,$4(a0)	; $02F40C
	move.b	#$10,$7(a0)	; $02F412
	move.w	#$80,$8(a0)	; $02F418
	move.b	$2C(a0),d0	; $02F41E
	bpl.s	loc_02F43E	; $02F422
	addq.b	#8,$5(a0)	; $02F424
	andi.w	#$7F,d0	; $02F428
	move.b	d0,$32(a0)	; $02F42C
	move.b	d0,$33(a0)	; $02F430
	move.b	#$8,$20(a0)	; $02F434
	bra.w	loc_02F4F8	; $02F43A
loc_02F43E:
	move.b	d0,$20(a0)	; $02F43E
	move.w	$10(a0),$30(a0)	; $02F442
	move.w	#$FF78,$1A(a0)	; $02F448
	jsr	(loc_001FAE).l	; $02F44E
	move.b	d0,$26(a0)	; $02F454
loc_02F458:
	lea	(Ani_Bubbler).l,a1	; $02F458
	jsr	(Animate_Sprite_01A5E4).l	; $02F45E
	cmpi.b	#$6,$22(a0)	; $02F464
	bne.s	loc_02F472	; $02F46A
	move.b	#$1,$2E(a0)	; $02F46C
loc_02F472:
	move.w	(WATER_LEVEL).w,d0	; $02F472
	cmp.w	$14(a0),d0	; $02F476
	bcs.s	loc_02F48A	; $02F47A
	move.b	#$6,$5(a0)	; $02F47C
	addq.b	#4,$20(a0)	; $02F482
	bra.w	loc_02F4D4	; $02F486
loc_02F48A:
	move.b	$26(a0),d0	; $02F48A
	addq.b	#1,$26(a0)	; $02F48E
	andi.w	#$7F,d0	; $02F492
	lea	(AirCountdown_WobbleData).l,a1	; $02F496
	move.b	$0(a1,d0.w),d0	; $02F49C
	ext.w	d0	; $02F4A0
	add.w	$30(a0),d0	; $02F4A2
	move.w	d0,$10(a0)	; $02F4A6
	tst.b	$2E(a0)	; $02F4AA
	beq.s	loc_02F4BC	; $02F4AE
	bsr.w	sub_02F650	; $02F4B0
	cmpi.b	#$6,$5(a0)	; $02F4B4
	beq.s	loc_02F4D4	; $02F4BA
loc_02F4BC:
	jsr	(MoveSprite2_01A5A4).l	; $02F4BC
	tst.b	$4(a0)	; $02F4C2
	bpl.s	loc_02F4CE	; $02F4C6
	jmp	(Draw_Sprite_01A5CE).l	; $02F4C8
loc_02F4CE:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02F4CE
loc_02F4D4:
	lea	(Ani_Bubbler).l,a1	; $02F4D4
	jsr	(Animate_Sprite_01A5E4).l	; $02F4DA
	tst.b	$4(a0)	; $02F4E0
	bpl.s	loc_02F4EC	; $02F4E4
	jmp	(Draw_Sprite_01A5CE).l	; $02F4E6
loc_02F4EC:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02F4EC
loc_02F4F2:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02F4F2
loc_02F4F8:
	tst.w	$36(a0)	; $02F4F8
	bne.s	loc_02F55A	; $02F4FC
	move.w	(WATER_LEVEL).w,d0	; $02F4FE
	cmp.w	$14(a0),d0	; $02F502
	bcc.w	loc_02F604	; $02F506
	tst.b	$4(a0)	; $02F50A
	bpl.w	loc_02F604	; $02F50E
	subq.w	#1,$38(a0)	; $02F512
	bpl.w	loc_02F5F8	; $02F516
	move.w	#$1,$36(a0)	; $02F51A
loc_02F520:
	jsr	(loc_001FAE).l	; $02F520
	move.w	d0,d1	; $02F526
	andi.w	#$7,d0	; $02F528
	cmpi.w	#$6,d0	; $02F52C
	bcc.s	loc_02F520	; $02F530
	move.b	d0,$34(a0)	; $02F532
	andi.w	#$C,d1	; $02F536
	lea	(byte_02F63E).l,a1	; $02F53A
	adda.w	d1,a1	; $02F540
	move.l	a1,$3C(a0)	; $02F542
	subq.b	#1,$32(a0)	; $02F546
	bpl.s	loc_02F558	; $02F54A
	move.b	$33(a0),$32(a0)	; $02F54C
	bset	#$7,$36(a0)	; $02F552
loc_02F558:
	bra.s	loc_02F562	; $02F558
loc_02F55A:
	subq.w	#1,$38(a0)	; $02F55A
	bpl.w	loc_02F5F8	; $02F55E
loc_02F562:
	jsr	(loc_001FAE).l	; $02F562
	andi.w	#$1F,d0	; $02F568
	move.w	d0,$38(a0)	; $02F56C
	jsr	(Create_New_Sprite_01B450).l	; $02F570
	bne.s	loc_02F5DC	; $02F576
	move.l	(a0),(a1)	; $02F578
	move.w	$10(a0),$10(a1)	; $02F57A
	jsr	(loc_001FAE).l	; $02F580
	andi.w	#$F,d0	; $02F586
	subq.w	#8,d0	; $02F58A
	add.w	d0,$10(a1)	; $02F58C
	move.w	$14(a0),$14(a1)	; $02F590
	moveq	#$0,d0	; $02F596
	move.b	$34(a0),d0	; $02F598
	movea.l	$3C(a0),a2	; $02F59C
	move.b	$0(a2,d0.w),$2C(a1)	; $02F5A0
	btst	#$7,$36(a0)	; $02F5A6
	beq.s	loc_02F5DC	; $02F5AC
	jsr	(loc_001FAE).l	; $02F5AE
	andi.w	#$3,d0	; $02F5B4
	bne.s	loc_02F5C8	; $02F5B8
	bset	#$6,$36(a0)	; $02F5BA
	bne.s	loc_02F5DC	; $02F5C0
	move.b	#$2,$2C(a1)	; $02F5C2
loc_02F5C8:
	tst.b	$34(a0)	; $02F5C8
	bne.s	loc_02F5DC	; $02F5CC
	bset	#$6,$36(a0)	; $02F5CE
	bne.s	loc_02F5DC	; $02F5D4
	move.b	#$2,$2C(a1)	; $02F5D6
loc_02F5DC:
	subq.b	#1,$34(a0)	; $02F5DC
	bpl.s	loc_02F5F8	; $02F5E0
	jsr	(loc_001FAE).l	; $02F5E2
	andi.w	#$7F,d0	; $02F5E8
	addi.w	#$80,d0	; $02F5EC
	add.w	d0,$38(a0)	; $02F5F0
	clr.w	$36(a0)	; $02F5F4
loc_02F5F8:
	lea	(Ani_Bubbler).l,a1	; $02F5F8
	jsr	(Animate_Sprite_01A5E4).l	; $02F5FE
loc_02F604:
	move.w	$10(a0),d0	; $02F604
	andi.w	#$FF80,d0	; $02F608
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $02F60C
	cmpi.w	#$280,d0	; $02F610
	bhi.w	loc_02F626	; $02F614
	move.w	(WATER_LEVEL).w,d0	; $02F618
	cmp.w	$14(a0),d0	; $02F61C
	bcs.w	loc_02F638	; $02F620
	rts	; $02F624
loc_02F626:
	move.w	$48(a0),d0	; $02F626
	beq.s	loc_02F632	; $02F62A
	movea.w	d0,a2	; $02F62C
	bclr	#$7,(a2)	; $02F62E
loc_02F632:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02F632
loc_02F638:
	jmp	(Draw_Sprite_01A5CE).l	; $02F638
byte_02F63E:
	dc.b $00,$01,$00,$00,$00,$00,$01,$00,$00,$00,$00,$01,$00,$01,$00,$00	; $02F63E data
	dc.b $01,$00	; $02F64E data
sub_02F650:
	lea	(PLAYER_1).w,a1	; $02F650
	bsr.s	sub_02F65A	; $02F654
	lea	(PLAYER_2).w,a1	; $02F656
sub_02F65A:
	tst.b	$2E(a1)	; $02F65A
	bmi.w	locret_02F724	; $02F65E
	move.w	$10(a1),d0	; $02F662
	move.w	$10(a0),d1	; $02F666
	subi.w	#$10,d1	; $02F66A
	cmp.w	d0,d1	; $02F66E
	bcc.w	locret_02F724	; $02F670
	addi.w	#$20,d1	; $02F674
	cmp.w	d0,d1	; $02F678
	bcs.w	locret_02F724	; $02F67A
	move.w	$14(a1),d0	; $02F67E
	move.w	$14(a0),d1	; $02F682
	cmp.w	d0,d1	; $02F686
	bcc.w	locret_02F724	; $02F688
	addi.w	#$10,d1	; $02F68C
	cmp.w	d0,d1	; $02F690
	bcs.w	locret_02F724	; $02F692
	btst	#$6,$2B(a1)	; $02F696
	bne.w	locret_02F724	; $02F69C
	jsr	(Player_ResetAirTimer).l	; $02F6A0
	moveq	#$38,d0	; $02F6A6
	jsr	(loc_00160A).l	; $02F6A8
	clr.w	$18(a1)	; $02F6AE
	clr.w	$1A(a1)	; $02F6B2
	clr.w	$1C(a1)	; $02F6B6
	move.b	#$15,$20(a1)	; $02F6BA
	move.w	#$23,$32(a1)	; $02F6C0
	move.b	#$0,$40(a1)	; $02F6C6
	bclr	#$5,$2A(a1)	; $02F6CC
	bclr	#$4,$2A(a1)	; $02F6D2
	btst	#$2,$2A(a1)	; $02F6D8
	beq.w	loc_02F712	; $02F6DE
	cmpi.l	#Obj_Sonic,(a1)	; $02F6E2
	bne.s	loc_02F702	; $02F6E8
	bclr	#$2,$2A(a1)	; $02F6EA
	move.b	#$13,$1E(a1)	; $02F6F0
	move.b	#$9,$1F(a1)	; $02F6F6
	subq.w	#5,$14(a1)	; $02F6FC
	bra.s	loc_02F712	; $02F700
loc_02F702:
	move.b	#$F,$1E(a1)	; $02F702
	move.b	#$9,$1F(a1)	; $02F708
	subq.w	#1,$14(a1)	; $02F70E
loc_02F712:
	cmpi.b	#$6,$5(a0)	; $02F712
	beq.s	locret_02F724	; $02F718
	move.b	#$6,$5(a0)	; $02F71A
	addq.b	#4,$20(a0)	; $02F720
locret_02F724:
	rts	; $02F724
Ani_Bubbler:
	dc.b $00,$12,$00,$17,$00,$1D,$00,$24,$00,$28,$00,$28,$00,$2A,$00,$2A	; $02F726 data
	dc.b $00,$2E	; $02F736 data
byte_02F738:
	dc.b $0E,$00,$01,$02,$FC	; $02F738 data
byte_02F73D:
	dc.b $0E,$01,$02,$03,$04,$FC	; $02F73D data
byte_02F743:
	dc.b $0E,$02,$03,$04,$05,$06,$FC	; $02F743 data
byte_02F74A:
	dc.b $02,$05,$06,$FC	; $02F74A data
byte_02F74E:
	dc.b $04,$FC	; $02F74E data
byte_02F750:
	dc.b $04,$07,$08,$FC	; $02F750 data
byte_02F754:
	dc.b $0F,$13,$14,$15,$FF,$00	; $02F754 data
Map_Bubbler:
	dc.b $00,$5C,$00,$64,$00,$6C,$00,$74,$00,$7C,$00,$84,$00,$8C,$00,$94	; $02F75A data
	dc.b $00,$AE,$00,$C8,$00,$C8,$00,$C8,$00,$C8,$00,$C8,$00,$C8,$00,$C8	; $02F76A data
	dc.b $00,$C8,$00,$C8,$00,$C8,$00,$D0,$00,$D8,$00,$E0,$00,$E8	; $02F77A data
Map_Bubbler2:
	dc.b $00,$2E,$00,$36,$00,$3E,$00,$46,$00,$4E,$00,$56,$00,$5E,$00,$66	; $02F788 data
	dc.b $00,$80,$00,$BC,$00,$BC,$00,$BC,$00,$BC,$00,$BC,$00,$BC,$00,$BC	; $02F798 data
	dc.b $00,$BC,$00,$BC,$00,$BC,$00,$A2,$00,$AA,$00,$B2,$00,$BA	; $02F7A8 data
word_02F7B6:
	dc.b $00,$01,$FC,$00,$00,$00,$FF,$FC	; $02F7B6 data
word_02F7BE:
	dc.b $00,$01,$FC,$00,$00,$01,$FF,$FC	; $02F7BE data
word_02F7C6:
	dc.b $00,$01,$FC,$00,$00,$02,$FF,$FC	; $02F7C6 data
word_02F7CE:
	dc.b $00,$01,$F8,$05,$00,$03,$FF,$F8	; $02F7CE data
word_02F7D6:
	dc.b $00,$01,$F8,$05,$00,$07,$FF,$F8	; $02F7D6 data
word_02F7DE:
	dc.b $00,$01,$F4,$0A,$00,$0B,$FF,$F4	; $02F7DE data
word_02F7E6:
	dc.b $00,$01,$F0,$0F,$00,$14,$FF,$F0	; $02F7E6 data
word_02F7EE:
	dc.b $00,$04,$F0,$05,$00,$24,$FF,$F0,$F0,$05,$08,$24,$00,$00,$00,$05	; $02F7EE data
	dc.b $10,$24,$FF,$F0,$00,$05,$18,$24,$00,$00	; $02F7FE data
word_02F808:
	dc.b $00,$04,$F0,$05,$00,$28,$FF,$F0,$F0,$05,$08,$28,$00,$00,$00,$05	; $02F808 data
	dc.b $10,$28,$FF,$F0,$00,$05,$18,$28,$00,$00	; $02F818 data
word_02F822:
	dc.b $00,$01,$F4,$06,$03,$84,$FF,$F8	; $02F822 data
word_02F82A:
	dc.b $00,$01,$F8,$05,$00,$2C,$FF,$F8	; $02F82A data
word_02F832:
	dc.b $00,$01,$F8,$05,$00,$30,$FF,$F8	; $02F832 data
word_02F83A:
	dc.b $00,$01,$F8,$05,$00,$34,$FF,$F8	; $02F83A data
word_02F842:
	dc.b $00,$00	; $02F842 data
word_02F844:
	dc.b $00,$01,$F4,$06,$03,$94,$FF,$F8	; $02F844 data
Obj_HCZWaterRush:
	move.l	#$2F99E,$C(a0)	; $02F84C
	ori.b	#$4,$4(a0)	; $02F854
	move.w	#$437A,$A(a0)	; $02F85A
	move.b	#$4,$4(a0)	; $02F860
	move.w	#$80,$8(a0)	; $02F866
	move.b	#$40,$7(a0)	; $02F86C
	move.b	#$20,$6(a0)	; $02F872
	move.b	#$2,$22(a0)	; $02F878
	jsr	(Create_New_Sprite3_01B458).l	; $02F87E
	bne.w	loc_02F8D0	; $02F884
	move.l	#loc_02F95A,(a1)	; $02F888
	move.w	$10(a0),$10(a1)	; $02F88E
	move.w	$14(a0),$14(a1)	; $02F894
	subi.w	#$30,$10(a1)	; $02F89A
	move.l	#$2FAFE,$C(a1)	; $02F8A0
	move.w	#$43D4,$A(a1)	; $02F8A8
	move.b	#$10,$7(a1)	; $02F8AE
	move.b	#$20,$6(a1)	; $02F8B4
	move.b	#$4,$4(a1)	; $02F8BA
	move.w	#$280,$8(a1)	; $02F8C0
	move.b	#$1,$22(a1)	; $02F8C6
	move.w	a1,$3C(a0)	; $02F8CC
loc_02F8D0:
	move.b	#$3,($FFFFF7C7).w	; $02F8D0
	move.l	#loc_02F8DC,(a0)	; $02F8D6
loc_02F8DC:
	tst.b	(LEVEL_TRIGGER_ARRAY).w	; $02F8DC
	beq.s	loc_02F900	; $02F8E0
	move.b	#$3,$22(a0)	; $02F8E2
	move.b	#$1,$24(a0)	; $02F8E8
	move.l	#loc_02F906,(a0)	; $02F8EE
	move.b	#$0,($FFFFF7C7).w	; $02F8F4
	move.b	#$1,(PALETTE_CYCLE_COUNTERS).w	; $02F8FA
loc_02F900:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02F900
loc_02F906:
	subq.b	#1,$24(a0)	; $02F906
	bpl.s	loc_02F946	; $02F90A
	move.b	#$1,$24(a0)	; $02F90C
	addq.b	#1,$22(a0)	; $02F912
	cmpi.b	#$2,$22(a0)	; $02F916
	bne.s	loc_02F940	; $02F91C
	addi.w	#$20,$10(a0)	; $02F91E
	cmpi.w	#$580,$10(a0)	; $02F924
	bne.s	loc_02F940	; $02F92A
	cmpi.w	#$5A0,$14(a0)	; $02F92C
	bne.s	loc_02F940	; $02F932
	subi.w	#$20,$10(a0)	; $02F934
	subi.w	#$20,$14(a0)	; $02F93A
loc_02F940:
	andi.b	#$1,$22(a0)	; $02F940
loc_02F946:
	cmpi.w	#$980,$10(a0)	; $02F946
	bcs.s	loc_02F954	; $02F94C
	move.w	#$7F00,$10(a0)	; $02F94E
loc_02F954:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02F954
loc_02F95A:
	tst.b	(LEVEL_TRIGGER_ARRAY).w	; $02F95A
	beq.s	loc_02F97A	; $02F95E
	move.l	#loc_02F966,(a0)	; $02F960
loc_02F966:
	subi.w	#$10,$14(a0)	; $02F966
	cmpi.w	#$560,$14(a0)	; $02F96C
	bne.s	loc_02F97A	; $02F972
	move.w	#$7F00,$10(a0)	; $02F974
loc_02F97A:
	moveq	#$0,d1	; $02F97A
	move.b	$7(a0),d1	; $02F97C
	addi.w	#$B,d1	; $02F980
	moveq	#$0,d2	; $02F984
	move.b	$6(a0),d2	; $02F986
	move.w	d2,d3	; $02F98A
	addq.w	#1,d3	; $02F98C
	move.w	$10(a0),d4	; $02F98E
	jsr	(SolidObjectFull).l	; $02F992
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02F998
Map_HCZWaterRush:
	dc.b $00,$78,$00,$EC,$00,$08,$00,$3A	; $02F99E data
Frame_22E614:
	dc.b $00,$08,$E0,$07,$00,$20,$FF,$E0,$E0,$0F,$00,$18,$FF,$F0,$E0,$0F	; $02F9A6 data
	dc.b $00,$18,$00,$10,$E0,$0F,$00,$18,$00,$30,$00,$0F,$00,$30,$FF,$E0	; $02F9B6 data
	dc.b $00,$0F,$00,$30,$00,$00,$00,$0F,$00,$30,$00,$20,$00,$07,$00,$30	; $02F9C6 data
	dc.b $00,$40	; $02F9D6 data
Frame_22E646:
	dc.b $00,$0A,$E0,$07,$00,$20,$FF,$E0,$E0,$0F,$00,$18,$FF,$F0,$E0,$0F	; $02F9D8 data
	dc.b $00,$18,$00,$10,$E0,$0F,$00,$18,$00,$30,$00,$0F,$00,$00,$FF,$C0	; $02F9E8 data
	dc.b $00,$07,$00,$48,$FF,$E0,$00,$07,$00,$38,$FF,$F0,$00,$0F,$00,$30	; $02F9F8 data
	dc.b $00,$00,$00,$0F,$00,$30,$00,$20,$00,$07,$00,$30,$00,$40	; $02FA08 data
Frame_22E684:
	dc.b $00,$13,$E0,$0F,$00,$00,$FF,$C0,$E0,$07,$00,$10,$FF,$E0,$E0,$0F	; $02FA16 data
	dc.b $00,$18,$FF,$F0,$E0,$0F,$00,$18,$00,$10,$E0,$0F,$00,$18,$00,$30	; $02FA26 data
	dc.b $E0,$0F,$00,$18,$00,$50,$E0,$07,$00,$18,$00,$70,$00,$0F,$00,$00	; $02FA36 data
	dc.b $FF,$D0,$00,$07,$00,$28,$FF,$F0,$00,$0F,$00,$30,$00,$00,$00,$0F	; $02FA46 data
	dc.b $00,$30,$00,$20,$00,$0F,$00,$30,$00,$40,$00,$0F,$00,$30,$00,$60	; $02FA56 data
	dc.b $20,$0F,$00,$00,$FF,$E0,$20,$07,$00,$28,$00,$00,$20,$0F,$00,$30	; $02FA66 data
	dc.b $00,$10,$20,$0F,$00,$30,$00,$30,$20,$0F,$00,$30,$00,$50,$20,$07	; $02FA76 data
	dc.b $00,$30,$00,$70	; $02FA86 data
Frame_22E6F8:
	dc.b $00,$13,$E0,$0F,$00,$00,$FF,$D0,$E0,$07,$00,$40,$FF,$F0,$E0,$07	; $02FA8A data
	dc.b $00,$20,$00,$00,$E0,$0F,$00,$18,$00,$10,$E0,$0F,$00,$18,$00,$30	; $02FA9A data
	dc.b $E0,$0F,$00,$18,$00,$50,$E0,$07,$00,$18,$00,$70,$00,$0F,$00,$00	; $02FAAA data
	dc.b $FF,$E0,$00,$07,$00,$48,$00,$00,$00,$07,$00,$38,$00,$10,$00,$0F	; $02FABA data
	dc.b $00,$30,$00,$20,$00,$0F,$00,$30,$00,$40,$00,$0F,$00,$30,$00,$60	; $02FACA data
	dc.b $20,$0F,$00,$00,$FF,$F0,$20,$07,$00,$48,$00,$10,$20,$07,$00,$38	; $02FADA data
	dc.b $00,$20,$20,$0F,$00,$30,$00,$30,$20,$0F,$00,$30,$00,$50,$20,$07	; $02FAEA data
	dc.b $00,$30,$00,$70	; $02FAFA data
Map_HCZWaterRushBlock:
	dc.b $00,$04,$00,$0C	; $02FAFE data
Frame_22E770:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $02FB02 data
Frame_22E778:
	dc.b $00,$02,$E0,$0F,$00,$00,$FF,$F0,$00,$0F,$00,$00,$FF,$F0	; $02FB0A data
Obj_HCZWaterWall:
	tst.b	$2C(a0)	; $02FB18
	beq.s	loc_02FB26	; $02FB1C
	move.l	#loc_02FEB6,(a0)	; $02FB1E
	rts	; $02FB24
loc_02FB26:
	move.w	($FFFFB014).w,d0	; $02FB26
	cmpi.w	#$500,d0	; $02FB2A
	bcc.s	loc_02FB36	; $02FB2E
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02FB30
loc_02FB36:
	lea	($390C02).l,a1	; $02FB36
	move.w	#$A000,d2	; $02FB3C
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02FB40
	move.l	#loc_02FB4C,(a0)	; $02FB46
loc_02FB4C:
	tst.b	(KOS_MODULES_LEFT).w	; $02FB4C
	beq.s	loc_02FB54	; $02FB50
	rts	; $02FB52
loc_02FB54:
	ori.b	#$4,$4(a0)	; $02FB54
	move.w	#$300,$8(a0)	; $02FB5A
	move.l	#$301A2,$C(a0)	; $02FB60
	move.w	#$4500,$A(a0)	; $02FB68
	move.b	#$80,$7(a0)	; $02FB6E
	move.b	#$20,$6(a0)	; $02FB74
	bset	#$6,$4(a0)	; $02FB7A
	move.w	#$1,$16(a0)	; $02FB80
	lea	$18(a0),a2	; $02FB86
	move.w	$10(a0),(a2)+	; $02FB8A
	move.w	$14(a0),(a2)+	; $02FB8E
	move.w	#$20,$30(a0)	; $02FB92
	move.l	#loc_02FB9E,(a0)	; $02FB98
loc_02FB9E:
	move.w	($FFFFB010).w,d0	; $02FB9E
	subi.w	#$60,d0	; $02FBA2
	cmp.w	$10(a0),d0	; $02FBA6
	bcs.w	loc_02FC28	; $02FBAA
	move.l	#loc_02FC5E,(a0)	; $02FBAE
	moveq	#$57,d0	; $02FBB4
	jsr	(loc_00160A).l	; $02FBB6
	lea	(byte_02FC2E).l,a3	; $02FBBC
	move.w	$10(a0),d2	; $02FBC2
	addi.w	#$60,d2	; $02FBC6
	move.w	$14(a0),d3	; $02FBCA
	moveq	#$7,d1	; $02FBCE
loc_02FBD0:
	jsr	(Create_New_Sprite3_01B458).l	; $02FBD0
	bne.s	loc_02FC28	; $02FBD6
	move.l	#loc_02FD3C,(a1)	; $02FBD8
	move.l	#$302A0,$C(a1)	; $02FBDE
	move.w	#$4558,$A(a1)	; $02FBE6
	move.b	#$84,$4(a1)	; $02FBEC
	move.b	(a3)+,d0	; $02FBF2
	ext.w	d0	; $02FBF4
	add.w	d2,d0	; $02FBF6
	move.w	d0,$10(a1)	; $02FBF8
	move.b	(a3)+,d0	; $02FBFC
	ext.w	d0	; $02FBFE
	add.w	d3,d0	; $02FC00
	move.w	d0,$14(a1)	; $02FC02
	move.w	#$380,$8(a1)	; $02FC06
	move.b	#$18,$7(a1)	; $02FC0C
	move.b	#$18,$6(a1)	; $02FC12
	move.w	(a3)+,$18(a1)	; $02FC18
	move.w	(a3)+,$1A(a1)	; $02FC1C
	move.b	d1,$22(a1)	; $02FC20
	dbf	d1,loc_02FBD0	; $02FC24
loc_02FC28:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02FC28
byte_02FC2E:
	dc.b $00,$E8,$04,$00,$FF,$80,$00,$F8,$06,$00,$FF,$C0,$00,$08,$06,$00	; $02FC2E data
	dc.b $00,$40,$00,$18,$04,$00,$00,$80,$00,$E8,$03,$00,$FC,$80,$00,$F8	; $02FC3E data
	dc.b $04,$00,$FC,$C0,$00,$08,$03,$00,$01,$00,$00,$18,$05,$00,$FF,$00	; $02FC4E data
loc_02FC5E:
	tst.w	$30(a0)	; $02FC5E
	beq.s	loc_02FC6C	; $02FC62
	subq.w	#1,$30(a0)	; $02FC64
	addq.w	#8,$10(a0)	; $02FC68
loc_02FC6C:
	jsr	(Create_New_Sprite3_01B458).l	; $02FC6C
	bne.w	loc_02FCEA	; $02FC72
	move.l	#loc_02FE00,(a1)	; $02FC76
	move.l	$C(a0),$C(a1)	; $02FC7C
	move.b	#$84,$4(a1)	; $02FC82
	move.w	$10(a0),$10(a1)	; $02FC88
	move.w	$14(a0),$14(a1)	; $02FC8E
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02FC94
	jsr	(loc_001FAE).l	; $02FC98
	move.w	d0,d1	; $02FC9E
	andi.w	#$F,d0	; $02FCA0
	lsl.w	#3,d0	; $02FCA4
	subi.w	#$50,d0	; $02FCA6
	add.w	d0,$10(a1)	; $02FCAA
	addi.w	#$18,$14(a1)	; $02FCAE
	move.w	#$4530,$A(a1)	; $02FCB4
	lsr.w	#4,d1	; $02FCBA
	andi.w	#$3,d1	; $02FCBC
	bne.s	loc_02FCC8	; $02FCC0
	move.w	#$45C,$A(a1)	; $02FCC2
loc_02FCC8:
	move.b	d1,$20(a1)	; $02FCC8
	move.w	#$380,$8(a1)	; $02FCCC
	move.b	#$18,$7(a1)	; $02FCD2
	move.b	#$18,$6(a1)	; $02FCD8
	move.w	#$400,$18(a1)	; $02FCDE
	move.w	#$0,$1A(a1)	; $02FCE4
loc_02FCEA:
	lea	$18(a0),a2	; $02FCEA
	move.w	$10(a0),(a2)+	; $02FCEE
	move.w	$14(a0),(a2)+	; $02FCF2
	tst.b	$4(a0)	; $02FCF6
	bmi.s	loc_02FD22	; $02FCFA
	clr.b	(PALETTE_CYCLE_COUNTERS).w	; $02FCFC
	move.w	#$FFE3,d0	; $02FD00
	jsr	(loc_00160A).l	; $02FD04
	move.w	#$FFE4,d0	; $02FD0A
	jsr	(loc_00160A).l	; $02FD0E
	move.w	#$96,$30(a0)	; $02FD14
	move.l	#loc_02FD28,(a0)	; $02FD1A
	rts	; $02FD20
loc_02FD22:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02FD22
loc_02FD28:
	subq.w	#1,$30(a0)	; $02FD28
	bmi.s	loc_02FD30	; $02FD2C
	rts	; $02FD2E
loc_02FD30:
	jsr	(LoadEnemyArt).l	; $02FD30
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02FD36
loc_02FD3C:
	subq.b	#1,$24(a0)	; $02FD3C
	bpl.s	loc_02FD52	; $02FD40
	move.b	#$2,$24(a0)	; $02FD42
	addq.b	#1,$22(a0)	; $02FD48
	andi.b	#$7,$22(a0)	; $02FD4C
loc_02FD52:
	jsr	(MoveSprite2_01A5A4).l	; $02FD52
	addi.w	#$38,$1A(a0)	; $02FD58
	move.w	(WATER_LEVEL).w,d0	; $02FD5E
	cmp.w	$14(a0),d0	; $02FD62
	bcc.s	loc_02FDC4	; $02FD66
	move.w	#$0,$1A(a0)	; $02FD68
	asr.w	$18(a0)	; $02FD6E
	asr.w	$18(a0)	; $02FD72
	move.l	#loc_02FDCA,(a0)	; $02FD76
	jsr	(Create_New_Sprite3_01B458).l	; $02FD7C
	bne.w	loc_02FDC4	; $02FD82
	move.l	#loc_02FE60,(a1)	; $02FD86
	move.l	#$301A2,$C(a1)	; $02FD8C
	move.w	#$2530,$A(a1)	; $02FD94
	move.b	#$84,$4(a1)	; $02FD9A
	move.w	$10(a0),$10(a1)	; $02FDA0
	move.w	(WATER_LEVEL).w,$14(a1)	; $02FDA6
	move.w	#$200,$8(a1)	; $02FDAC
	move.b	#$18,$7(a1)	; $02FDB2
	move.b	#$18,$6(a1)	; $02FDB8
	move.b	#$8,$20(a1)	; $02FDBE
loc_02FDC4:
	jmp	(Draw_Sprite_01A5CE).l	; $02FDC4
loc_02FDCA:
	subq.b	#1,$24(a0)	; $02FDCA
	bpl.s	loc_02FDE0	; $02FDCE
	move.b	#$9,$24(a0)	; $02FDD0
	addq.b	#1,$22(a0)	; $02FDD6
	andi.b	#$7,$22(a0)	; $02FDDA
loc_02FDE0:
	jsr	(MoveSprite2_01A5A4).l	; $02FDE0
	addi.w	#$8,$1A(a0)	; $02FDE6
	tst.b	$4(a0)	; $02FDEC
	bpl.w	loc_02FDFA	; $02FDF0
	jmp	(Draw_Sprite_01A5CE).l	; $02FDF4
loc_02FDFA:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02FDFA
loc_02FE00:
	jsr	(MoveSprite2_01A5A4).l	; $02FE00
	addi.w	#$28,$1A(a0)	; $02FE06
	move.w	(WATER_LEVEL).w,d0	; $02FE0C
	cmp.w	$14(a0),d0	; $02FE10
	bcc.s	loc_02FE24	; $02FE14
	move.w	d0,$14(a0)	; $02FE16
	move.l	#loc_02FE3E,(a0)	; $02FE1A
	addq.b	#4,$20(a0)	; $02FE20
loc_02FE24:
	tst.b	$4(a0)	; $02FE24
	bpl.w	loc_02FDFA	; $02FE28
	lea	(Ani_HCZWaterWall).l,a1	; $02FE2C
	jsr	(Animate_Sprite_01A5E4).l	; $02FE32
	jmp	(Draw_Sprite_01A5CE).l	; $02FE38
loc_02FE3E:
	tst.b	$4(a0)	; $02FE3E
	bpl.w	loc_02FDFA	; $02FE42
	lea	(Ani_HCZWaterWall).l,a1	; $02FE46
	jsr	(Animate_Sprite_01A5E4).l	; $02FE4C
	tst.b	$5(a0)	; $02FE52
	bne.w	loc_02FDFA	; $02FE56
	jmp	(Draw_Sprite_01A5CE).l	; $02FE5A
loc_02FE60:
	tst.b	$4(a0)	; $02FE60
	bpl.w	loc_02FDFA	; $02FE64
	lea	(Ani_HCZWaterWall).l,a1	; $02FE68
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $02FE6E
	tst.b	$5(a0)	; $02FE74
	bne.w	loc_02FDFA	; $02FE78
	jmp	(Draw_Sprite_01A5CE).l	; $02FE7C
Ani_HCZWaterWall:
	dc.b $00,$12,$00,$15,$00,$1A,$00,$1A,$00,$1E,$00,$20,$00,$20,$00,$20	; $02FE82 data
	dc.b $00,$23	; $02FE92 data
byte_02FE94:
	dc.b $77,$02,$FF	; $02FE94 data
byte_02FE97:
	dc.b $01,$03,$04,$05,$FF	; $02FE97 data
byte_02FE9C:
	dc.b $00,$06,$07,$FF	; $02FE9C data
byte_02FEA0:
	dc.b $09,$FC	; $02FEA0 data
byte_02FEA2:
	dc.b $09,$08,$FC	; $02FEA2 data
byte_02FEA5:
	dc.b $08,$01,$09,$01,$0A,$00,$09,$01,$0A,$01,$09,$00,$0A,$04,$08,$02	; $02FEA5 data
	dc.b $FC	; $02FEB5 data
loc_02FEB6:
	move.w	($FFFFB010).w,d0	; $02FEB6
	addi.w	#$30,d0	; $02FEBA
	sub.w	$10(a0),d0	; $02FEBE
	cmpi.w	#$60,d0	; $02FEC2
	bcc.s	loc_02FEDA	; $02FEC6
	move.w	($FFFFB014).w,d0	; $02FEC8
	addi.w	#$40,d0	; $02FECC
	sub.w	$14(a0),d0	; $02FED0
	cmpi.w	#$10,d0	; $02FED4
	bcs.s	loc_02FEE0	; $02FED8
loc_02FEDA:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02FEDA
loc_02FEE0:
	lea	($391394).l,a1	; $02FEE0
	move.w	#$A000,d2	; $02FEE6
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02FEEA
	move.b	#$1,$22(a0)	; $02FEF0
	move.b	#$81,($FFFFB02E).w	; $02FEF6
	move.b	#$81,($FFFFB078).w	; $02FEFC
	move.l	#loc_02FF08,(a0)	; $02FF02
loc_02FF08:
	tst.b	(KOS_MODULES_LEFT).w	; $02FF08
	beq.s	loc_02FF1C	; $02FF0C
	subi.w	#$8,($FFFFB014).w	; $02FF0E
	subi.w	#$8,($FFFFB05E).w	; $02FF14
	rts	; $02FF1A
loc_02FF1C:
	ori.b	#$4,$4(a0)	; $02FF1C
	move.w	#$300,$8(a0)	; $02FF22
	move.l	#$301A2,$C(a0)	; $02FF28
	move.w	#$4500,$A(a0)	; $02FF30
	move.b	#$20,$7(a0)	; $02FF36
	move.b	#$60,$6(a0)	; $02FF3C
	move.w	#$60,$30(a0)	; $02FF42
	move.b	#$1C,($FFFFB020).w	; $02FF48
	move.b	#$1C,($FFFFB06A).w	; $02FF4E
	move.l	#loc_02FF5A,(a0)	; $02FF54
loc_02FF5A:
	tst.w	$30(a0)	; $02FF5A
	beq.s	loc_02FF68	; $02FF5E
	subq.w	#1,$30(a0)	; $02FF60
	subq.w	#8,$14(a0)	; $02FF64
loc_02FF68:
	subi.w	#$8,($FFFFB014).w	; $02FF68
	subi.w	#$8,($FFFFB05E).w	; $02FF6E
	cmpi.w	#$28,$30(a0)	; $02FF74
	bhi.w	locret_03000A	; $02FF7A
	move.b	#$1A,($FFFFB020).w	; $02FF7E
	move.b	#$1A,($FFFFB06A).w	; $02FF84
	move.l	#loc_03003C,(a0)	; $02FF8A
	moveq	#$57,d0	; $02FF90
	jsr	(loc_00160A).l	; $02FF92
	move.b	#$1,(PALETTE_CYCLE_COUNTERS).w	; $02FF98
	lea	(byte_03000C).l,a3	; $02FF9E
	move.w	$10(a0),d2	; $02FFA4
	move.w	$14(a0),d3	; $02FFA8
	subi.w	#$80,d3	; $02FFAC
	moveq	#$7,d1	; $02FFB0
loc_02FFB2:
	jsr	(Create_New_Sprite3_01B458).l	; $02FFB2
	bne.s	locret_03000A	; $02FFB8
	move.l	#loc_02FD3C,(a1)	; $02FFBA
	move.l	#$302A0,$C(a1)	; $02FFC0
	move.w	#$4558,$A(a1)	; $02FFC8
	move.b	#$84,$4(a1)	; $02FFCE
	move.b	(a3)+,d0	; $02FFD4
	ext.w	d0	; $02FFD6
	add.w	d2,d0	; $02FFD8
	move.w	d0,$10(a1)	; $02FFDA
	move.b	(a3)+,d0	; $02FFDE
	ext.w	d0	; $02FFE0
	add.w	d3,d0	; $02FFE2
	move.w	d0,$14(a1)	; $02FFE4
	move.w	#$280,$8(a1)	; $02FFE8
	move.b	#$18,$7(a1)	; $02FFEE
	move.b	#$18,$6(a1)	; $02FFF4
	move.w	(a3)+,$18(a1)	; $02FFFA
	move.w	(a3)+,$1A(a1)	; $02FFFE

 if * <> $30002
  fatal "Section size changed: General/Objects/Objects_02E002.asm"
 endif
