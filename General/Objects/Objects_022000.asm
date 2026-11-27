; ROM $022000-$024000 (end exclusive)
 if * <> $22000
  fatal "Section start moved: General/Objects/Objects_022000.asm"
 endif

	move.l	#Obj_AIZSurfboardIntro_Run,(a0)	; $022000
loc_022006:
	lea	(Ani_SurfboardIntro).l,a1	; $022006
	jsr	(Animate_Sprite_01A5E4).l	; $02200C
	jsr	(SurfboardIntro_Load_PLC).l	; $022012
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $022018
Ani_SurfboardIntro:
	dc.b $00,$02	; $02201E data
byte_022020:
	dc.b $06,$07,$08,$09,$FE,$01	; $022020 data
Obj_AIZSurfboardIntro_Run:
	movea.l	a0,a3	; $022026
	lea	(PLAYER_1).w,a0	; $022028
	move.w	#$0,$1A(a0)	; $02202C
	cmpi.w	#$1170,$10(a0)	; $022032
	bcs.s	loc_022048	; $022038
	cmpi.w	#$1270,$10(a0)	; $02203A
	bcc.s	loc_022048	; $022040
	move.w	#$FEC8,$1A(a0)	; $022042
loc_022048:
	jsr	(MoveSprite2_01A5A4).l	; $022048
	cmpi.w	#$13C0,$10(a0)	; $02204E
	bcs.s	loc_022074	; $022054
	move.b	#$0,$2E(a0)	; $022056
	move.l	#Obj_AIZSurfboardIntro_Stop,(a3)	; $02205C
	move.b	#$1,(CTRL_1_LOCKED).w	; $022062
	move.w	#$400,(CTRL_1_HELD_LOGICAL).w	; $022068
	move.w	#$E,$2E(a3)	; $02206E
loc_022074:
	jsr	(Animate_Sonic).l	; $022074
	move.l	a3,-(a7)	; $02207A
	jsr	(Sonic_Load_PLC).l	; $02207C
	movea.l	(a7)+,a0	; $022082
	addi.w	#$8,$10(a0)	; $022084
	move.b	#$0,$22(a0)	; $02208A
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $022090
Obj_AIZSurfboardIntro_Stop:
	subq.w	#1,$2E(a0)	; $022096
	bpl.s	loc_0220C4	; $02209A
	lea	(PLAYER_1).w,a1	; $02209C
	move.w	#$0,$1C(a1)	; $0220A0
	move.w	#$0,$18(a1)	; $0220A6
	move.w	#$0,$1A(a1)	; $0220AC
	move.b	#$0,(CTRL_1_LOCKED).w	; $0220B2
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $0220B8
	move.l	#Obj_AIZSurfboardIntro_CheckDelete,(a0)	; $0220BE
loc_0220C4:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0220C4
Obj_AIZSurfboardIntro_CheckDelete:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0220CA
SurfboardIntro_Move:
	move.w	#$2,d1	; $0220D0
	move.w	($FFFFB010).w,d0	; $0220D4
	cmp.w	$10(a0),d0	; $0220D8
	bcc.s	loc_0220E0	; $0220DC
	neg.w	d1	; $0220DE
loc_0220E0:
	add.w	d1,$18(a0)	; $0220E0
	moveq	#$0,d2	; $0220E4
	lea	(SurfboardIntro_DownFrames).l,a1	; $0220E6
	move.w	#$3,d1	; $0220EC
	move.w	($FFFFB014).w,d0	; $0220F0
	cmp.w	$14(a0),d0	; $0220F4
	bcc.s	loc_022108	; $0220F8
	moveq	#$1,d2	; $0220FA
	lea	(SurfboardIntro_UpFrames).l,a1	; $0220FC
	move.w	#$4,d1	; $022102
	neg.w	d1	; $022106
loc_022108:
	add.w	d1,$1A(a0)	; $022108
	jsr	(MoveSprite2_01A5A4).l	; $02210C
	move.w	$1A(a0),d0	; $022112
	tst.w	d2	; $022116
	bne.s	loc_02211C	; $022118
	neg.w	d0	; $02211A
loc_02211C:
	addi.w	#$80,d0	; $02211C
	cmpi.w	#$100,d0	; $022120
	bcs.s	loc_02212A	; $022124
	move.w	#$100,d0	; $022126
loc_02212A:
	lsr.w	#5,d0	; $02212A
	move.b	$0(a1,d0.w),d0	; $02212C
	addq.b	#1,d0	; $022130
	move.b	d0,$22(a0)	; $022132
	jsr	(SurfboardIntro_Load_PLC).l	; $022136
	subq.w	#1,$2E(a0)	; $02213C
	bpl.s	locret_02215C	; $022140
	move.w	#$5,$2E(a0)	; $022142
	jsr	(Create_New_Sprite3_01B458).l	; $022148
	bne.w	locret_02215C	; $02214E
	move.l	#Obj_SurfboardWaves,(a1)	; $022152
	move.w	a0,$30(a1)	; $022158
locret_02215C:
	rts	; $02215C
SurfboardIntro_DownFrames:
	dc.b $02,$01,$01,$00,$00,$00,$00,$01,$02,$02	; $02215E data
SurfboardIntro_UpFrames:
	dc.b $03,$04,$04,$04,$05,$05,$05,$04,$03,$03	; $022168 data
SurfboardIntro_Load_PLC:
	moveq	#$0,d0	; $022172
	move.b	$22(a0),d0	; $022174
	cmp.b	(PLAYER_PREV_FRAME).w,d0	; $022178
	beq.s	locret_0221C4	; $02217C
	move.b	d0,(PLAYER_PREV_FRAME).w	; $02217E
	lea	(DPLC_SurfboardIntro).l,a2	; $022182
loc_022188:
	add.w	d0,d0	; $022188
	adda.w	$0(a2,d0.w),a2	; $02218A
	move.w	(a2)+,d5	; $02218E
	subq.w	#1,d5	; $022190
	bmi.s	locret_0221C4	; $022192
	move.w	#$D000,d4	; $022194
loc_022198:
	moveq	#$0,d1	; $022198
	move.w	(a2)+,d1	; $02219A
	move.w	d1,d3	; $02219C
	lsr.w	#8,d3	; $02219E
	andi.w	#$F0,d3	; $0221A0
	addi.w	#$10,d3	; $0221A4
	andi.w	#$FFF,d1	; $0221A8
	lsl.l	#5,d1	; $0221AC
	addi.l	#$1C5C88,d1	; $0221AE
	move.w	d4,d2	; $0221B4
	add.w	d3,d4	; $0221B6
	add.w	d3,d4	; $0221B8
	jsr	(Process_DMA_Queue).l	; $0221BA
	dbf	d5,loc_022198	; $0221C0
locret_0221C4:
	rts	; $0221C4
Map_SurfboardIntro:
	dc.b $00,$14,$00,$16,$00,$2A,$00,$3E,$00,$58,$00,$6C,$00,$80,$00,$9A	; $0221C6 data
	dc.b $00,$B4,$00,$C8	; $0221D6 data
word_0221DA:
	dc.b $00,$00	; $0221DA data
word_0221DC:
	dc.b $00,$03,$E8,$0F,$00,$00,$FF,$E8,$08,$0D,$00,$10,$FF,$E0,$08,$0D	; $0221DC data
	dc.b $00,$18,$00,$00	; $0221EC data
word_0221F0:
	dc.b $00,$03,$E8,$0F,$00,$00,$FF,$E8,$08,$0D,$00,$10,$FF,$E0,$08,$0D	; $0221F0 data
	dc.b $00,$18,$00,$00	; $022200 data
word_022204:
	dc.b $00,$04,$E8,$0F,$00,$00,$FF,$E8,$F8,$09,$00,$10,$00,$08,$08,$0D	; $022204 data
	dc.b $00,$16,$FF,$E0,$08,$0D,$00,$1E,$00,$00	; $022214 data
word_02221E:
	dc.b $00,$03,$E8,$0E,$00,$00,$FF,$E8,$00,$0E,$00,$0C,$FF,$E0,$00,$0E	; $02221E data
	dc.b $00,$18,$00,$00	; $02222E data
word_022232:
	dc.b $00,$03,$E8,$0E,$00,$00,$FF,$E8,$00,$0E,$00,$0C,$FF,$E0,$00,$0E	; $022232 data
	dc.b $00,$18,$00,$00	; $022242 data
word_022246:
	dc.b $00,$04,$E8,$0F,$00,$00,$FF,$E8,$F8,$09,$00,$10,$00,$08,$08,$0D	; $022246 data
	dc.b $00,$16,$FF,$E0,$08,$0D,$00,$1E,$00,$00	; $022256 data
word_022260:
	dc.b $00,$04,$E8,$04,$00,$00,$FF,$F4,$F0,$0F,$00,$02,$FF,$EC,$00,$00	; $022260 data
	dc.b $00,$12,$00,$0C,$10,$08,$00,$13,$FF,$EC	; $022270 data
word_02227A:
	dc.b $00,$03,$E8,$09,$00,$00,$FF,$F4,$F8,$0F,$00,$06,$FF,$EC,$F8,$01	; $02227A data
	dc.b $00,$16,$00,$0C	; $02228A data
word_02228E:
	dc.b $00,$03,$E8,$09,$00,$00,$FF,$F4,$F8,$0F,$00,$06,$FF,$EC,$F8,$02	; $02228E data
	dc.b $00,$16,$00,$0C	; $02229E data
DPLC_SurfboardIntro:
	dc.b $00,$14,$00,$16,$00,$1E,$00,$26,$00,$30,$00,$38,$00,$40,$00,$4A	; $0222A2 data
	dc.b $00,$54,$00,$5C	; $0222B2 data
word_0222B6:
	dc.b $00,$00	; $0222B6 data
word_0222B8:
	dc.b $00,$03,$F0,$00,$70,$10,$70,$18	; $0222B8 data
word_0222C0:
	dc.b $00,$03,$F0,$20,$70,$30,$70,$38	; $0222C0 data
word_0222C8:
	dc.b $00,$04,$F0,$40,$50,$50,$70,$56,$70,$5E	; $0222C8 data
word_0222D2:
	dc.b $00,$03,$B0,$66,$B0,$72,$B0,$7E	; $0222D2 data
word_0222DA:
	dc.b $00,$03,$B0,$8A,$B0,$96,$B0,$A2	; $0222DA data
word_0222E2:
	dc.b $00,$04,$F0,$AE,$50,$BE,$70,$C4,$70,$CC	; $0222E2 data
word_0222EC:
	dc.b $00,$04,$10,$D4,$F0,$D6,$00,$E6,$20,$E7	; $0222EC data
word_0222F6:
	dc.b $00,$03,$50,$EA,$F0,$F0,$11,$00	; $0222F6 data
word_0222FE:
	dc.b $00,$03,$51,$02,$F1,$08,$21,$18	; $0222FE data
Obj_SurfboardWaves:
	move.l	#$2252C,$C(a0)	; $022306
	move.w	#$100,$8(a0)	; $02230E
	move.b	#$0,$7(a0)	; $022314
	move.b	#$4,$4(a0)	; $02231A
	move.w	#$3D1,$A(a0)	; $022320
	move.l	#Obj_SurfboardWaves_Main,(a0)	; $022326
	move.w	#$1,$20(a0)	; $02232C
	move.b	#$0,$22(a0)	; $022332
	move.b	#$0,$23(a0)	; $022338
	bset	#$0,$2A(a0)	; $02233E
	movea.w	$30(a0),a1	; $022344
	move.w	$10(a1),$10(a0)	; $022348
	move.w	$14(a1),$14(a0)	; $02234E
	addi.w	#$FFD8,$10(a0)	; $022354
	addi.w	#$18,$14(a0)	; $02235A
Obj_SurfboardWaves_Main:
	lea	(Data_02237E).l,a1	; $022360
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $022366
	tst.b	$5(a0)	; $02236C
	beq.s	loc_022378	; $022370
	move.w	#$7FFF,$10(a0)	; $022372
loc_022378:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $022378
Data_02237E:
	dc.b $00,$02,$00,$01,$01,$02,$02,$03,$03,$03,$04,$02,$05,$02,$FC,$00	; $02237E data
Obj_SurfboardSplash:
	movea.l	a0,a1	; $02238E
	bsr.s	SurfboardSplash_Init	; $022390
	jsr	(Create_New_Sprite3_01B458).l	; $022392
	bne.w	loc_0223BC	; $022398
	bsr.s	SurfboardSplash2_Init	; $02239C
	move.l	#Obj_SurfboardSplash2_Main,(a1)	; $02239E
	move.w	#$80,$8(a1)	; $0223A4
	move.w	#$FFEC,$32(a1)	; $0223AA
	move.w	#$10,$34(a1)	; $0223B0
	move.w	$30(a0),$30(a1)	; $0223B6
loc_0223BC:
	bra.s	Obj_SurfboardSplash_Main	; $0223BC
SurfboardSplash_Init:
	move.l	#Obj_SurfboardSplash_Main,(a1)	; $0223BE
	move.w	#$180,$8(a1)	; $0223C4
	move.w	#$8,$32(a1)	; $0223CA
	move.w	#$18,$34(a1)	; $0223D0
SurfboardSplash2_Init:
	move.l	#$225D4,$C(a1)	; $0223D6
	move.b	#$1C,$7(a1)	; $0223DE
	move.b	#$4,$4(a1)	; $0223E4
	move.w	#$529,$A(a1)	; $0223EA
	move.w	#$1,$20(a1)	; $0223F0
	bset	#$0,$2A(a1)	; $0223F6
	rts	; $0223FC
Obj_SurfboardSplash_Main:
	movea.w	$30(a0),a1	; $0223FE
	lea	(Data_022464).l,a2	; $022402
	bsr.w	SurfboardSplash_SetOffsets	; $022408
	move.w	$10(a1),$10(a0)	; $02240C
	move.w	$14(a1),$14(a0)	; $022412
	move.w	$32(a0),d0	; $022418
	add.w	d0,$10(a0)	; $02241C
	move.w	$34(a0),d0	; $022420
	add.w	d0,$14(a0)	; $022424
	cmpi.b	#$7,$22(a1)	; $022428
	bcs.s	loc_022436	; $02242E
	jmp	(Delete_Current_Sprite_01A5BE).l	; $022430
loc_022436:
	cmpi.b	#$5,$22(a1)	; $022436
	bcs.s	loc_02244C	; $02243C
	tst.w	$36(a0)	; $02243E
	beq.s	locret_02244A	; $022442
	subq.w	#1,$36(a0)	; $022444
	bra.s	loc_022452	; $022448
locret_02244A:
	rts	; $02244A
loc_02244C:
	move.w	#$3,$36(a0)	; $02244C
loc_022452:
	lea	(Ani_SurfboardSplash).l,a1	; $022452
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $022458
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02245E
Data_022464:
	dc.b $00,$18,$00,$11,$00,$15,$F8,$15,$F8,$13,$F8,$13,$F8,$13	; $022464 data
Obj_SurfboardSplash2_Main:
	movea.w	$30(a0),a1	; $022472
	lea	(SurfboardSplash2_Offsets).l,a2	; $022476
	bsr.s	SurfboardSplash_SetOffsets	; $02247C
	move.w	$10(a1),$10(a0)	; $02247E
	move.w	$14(a1),$14(a0)	; $022484
	move.w	$32(a0),d0	; $02248A
	add.w	d0,$10(a0)	; $02248E
	move.w	$34(a0),d0	; $022492
	add.w	d0,$14(a0)	; $022496
	cmpi.b	#$7,$22(a1)	; $02249A
	bcs.s	loc_0224A8	; $0224A0
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0224A2
loc_0224A8:
	cmpi.b	#$5,$22(a1)	; $0224A8
	bcc.s	loc_0224BE	; $0224AE
	tst.w	$36(a0)	; $0224B0
	beq.s	locret_0224BC	; $0224B4
	subq.w	#1,$36(a0)	; $0224B6
	bra.s	loc_0224C4	; $0224BA
locret_0224BC:
	rts	; $0224BC
loc_0224BE:
	move.w	#$3,$36(a0)	; $0224BE
loc_0224C4:
	lea	(Ani_SurfboardSplash).l,a1	; $0224C4
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $0224CA
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0224D0
SurfboardSplash2_Offsets:
	dc.b $F8,$12,$F8,$12,$F8,$12,$F8,$12,$F8,$12,$F1,$12,$ED,$17	; $0224D6 data
SurfboardSplash_SetOffsets:
	moveq	#$0,d0	; $0224E4
	move.b	$22(a1),d0	; $0224E6
	add.w	d0,d0	; $0224EA
	move.b	$0(a2,d0.w),d1	; $0224EC
	ext.w	d1	; $0224F0
	moveq	#$1,d2	; $0224F2
	cmp.w	$32(a0),d1	; $0224F4
	beq.s	loc_022502	; $0224F8
	bgt.s	loc_0224FE	; $0224FA
	neg.w	d2	; $0224FC
loc_0224FE:
	add.w	d2,$32(a0)	; $0224FE
loc_022502:
	move.b	$1(a2,d0.w),d1	; $022502
	ext.w	d1	; $022506
	moveq	#$1,d2	; $022508
	cmp.w	$34(a0),d1	; $02250A
	beq.s	locret_022518	; $02250E
	bgt.s	loc_022514	; $022510
	neg.w	d2	; $022512
loc_022514:
	add.w	d2,$34(a0)	; $022514
locret_022518:
	rts	; $022518
Ani_SurfboardSplash:
	dc.b $00,$02	; $02251A data
byte_02251C:
	dc.b $00,$01,$01,$01,$02,$01,$03,$01,$04,$01,$05,$01,$06,$01,$FF,$00	; $02251C data
Map_AIZIntroWaves:
	dc.b $00,$0C,$00,$1A,$00,$3A,$00,$5A,$00,$7A,$00,$94	; $02252C data
Frame_2211A6:
	dc.b $00,$02,$C0,$0B,$00,$00,$00,$08,$E0,$0F,$00,$0C,$00,$00	; $022538 data
Frame_2211B4:
	dc.b $00,$05,$A0,$0F,$00,$1C,$00,$13,$C0,$0B,$00,$2C,$00,$08,$C0,$0B	; $022546 data
	dc.b $00,$38,$00,$20,$E0,$0F,$00,$44,$00,$00,$E0,$0F,$00,$54,$00,$20	; $022556 data
Frame_2211D4:
	dc.b $00,$05,$A0,$0F,$00,$64,$00,$18,$C0,$0F,$00,$74,$00,$08,$C0,$0B	; $022566 data
	dc.b $00,$84,$00,$28,$E0,$0F,$00,$90,$00,$00,$E0,$0F,$00,$A0,$00,$20	; $022576 data
Frame_2211F4:
	dc.b $00,$05,$B0,$0D,$00,$B0,$00,$18,$C0,$0F,$00,$B8,$00,$08,$C0,$0B	; $022586 data
	dc.b $00,$C8,$00,$28,$E0,$0F,$00,$D4,$00,$00,$E0,$0F,$00,$E4,$00,$20	; $022596 data
Frame_221214:
	dc.b $00,$04,$C0,$0F,$00,$F4,$00,$00,$C0,$0B,$01,$04,$00,$20,$E0,$0F	; $0225A6 data
	dc.b $01,$10,$00,$00,$E0,$0F,$01,$20,$00,$20	; $0225B6 data
Frame_22122E:
	dc.b $00,$03,$D0,$0D,$01,$30,$00,$10,$E0,$0F,$01,$38,$00,$00,$E0,$0F	; $0225C0 data
	dc.b $01,$48,$00,$20	; $0225D0 data
Map_SurfboardSplash:
	dc.b $00,$0E,$00,$1C,$00,$2A,$00,$38,$00,$46,$00,$54,$00,$62	; $0225D4 data
word_0225E2:
	dc.b $00,$02,$F0,$09,$00,$00,$00,$00,$F8,$0C,$00,$06,$00,$18	; $0225E2 data
word_0225F0:
	dc.b $00,$02,$F0,$0D,$00,$0A,$00,$00,$F0,$09,$00,$12,$00,$20	; $0225F0 data
word_0225FE:
	dc.b $00,$02,$F0,$0D,$00,$18,$00,$00,$E8,$0A,$00,$20,$00,$20	; $0225FE data
word_02260C:
	dc.b $00,$02,$F0,$0D,$00,$29,$00,$00,$E8,$0A,$00,$31,$00,$20	; $02260C data
word_02261A:
	dc.b $00,$02,$F0,$0D,$00,$3A,$00,$00,$E8,$0A,$00,$42,$00,$20	; $02261A data
word_022628:
	dc.b $00,$02,$F8,$0C,$00,$4B,$00,$00,$F0,$09,$00,$4F,$00,$20	; $022628 data
word_022636:
	dc.b $00,$02,$F8,$0C,$00,$55,$00,$00,$F8,$08,$00,$59,$00,$20	; $022636 data
Obj_Surfboard:
	move.l	#$226F0,$C(a0)	; $022644
	move.w	#$80,$8(a0)	; $02264C
	move.b	#$20,$7(a0)	; $022652
	move.b	#$4,$4(a0)	; $022658
	move.w	#$585,$A(a0)	; $02265E
	move.l	#Obj_Surfboard_Main,(a0)	; $022664
	move.w	#$1,$20(a0)	; $02266A
	move.w	#$800,$18(a0)	; $022670
	move.w	#$FD00,$1A(a0)	; $022676
Obj_Surfboard_Main:
	cmpi.b	#$3,$23(a0)	; $02267C
	bcs.s	loc_022690	; $022682
	tst.w	$18(a0)	; $022684
	beq.s	loc_022690	; $022688
	subi.w	#$10,$18(a0)	; $02268A
loc_022690:
	jsr	(MoveSprite2_01A5A4).l	; $022690
	addi.w	#$20,$1A(a0)	; $022696
	lea	(Ani_Surfboard).l,a1	; $02269C
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $0226A2
	move.b	#$0,$2A(a0)	; $0226A8
	move.b	$23(a0),d0	; $0226AE
	andi.b	#$7,d0	; $0226B2
	cmpi.b	#$4,d0	; $0226B6
	bcs.s	loc_0226C2	; $0226BA
	move.b	#$3,$2A(a0)	; $0226BC
loc_0226C2:
	tst.b	$5(a0)	; $0226C2
	beq.s	loc_0226CE	; $0226C6
	move.w	#$7FFF,$10(a0)	; $0226C8
loc_0226CE:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0226CE
Ani_Surfboard:
	dc.b $00,$02	; $0226D4 data
byte_0226D6:
	dc.b $01,$01,$02,$11,$03,$05,$04,$03,$01,$01,$02,$01,$03,$01,$04,$01	; $0226D6 data
	dc.b $01,$01,$02,$01,$03,$01,$04,$01,$FE,$08	; $0226E6 data
Map_Surfboard:
	dc.b $00,$0A,$00,$0C,$00,$20,$00,$40,$00,$5A	; $0226F0 data
word_0226FA:
	dc.b $00,$00	; $0226FA data
word_0226FC:
	dc.b $00,$03,$FC,$0D,$00,$00,$FF,$E0,$FC,$09,$00,$08,$00,$00,$F4,$01	; $0226FC data
	dc.b $00,$0E,$00,$18	; $02270C data
word_022710:
	dc.b $00,$05,$E4,$02,$00,$10,$00,$0C,$EC,$02,$00,$13,$00,$04,$F4,$02	; $022710 data
	dc.b $00,$16,$FF,$FC,$FC,$01,$00,$19,$FF,$F4,$0C,$05,$00,$1B,$FF,$EC	; $022720 data
word_022730:
	dc.b $00,$04,$E0,$07,$00,$1F,$FF,$F4,$00,$04,$00,$27,$FF,$F4,$08,$00	; $022730 data
	dc.b $00,$29,$FF,$FC,$10,$05,$00,$2A,$FF,$FC	; $022740 data
word_02274A:
	dc.b $00,$05,$EC,$08,$00,$2E,$FF,$E4,$F4,$08,$00,$31,$FF,$EC,$FC,$0C	; $02274A data
	dc.b $00,$34,$FF,$F4,$04,$0C,$00,$38,$FF,$FC,$0C,$04,$00,$3C,$00,$0C	; $02275A data
Obj_Spring:
	move.l	#$2317C,$C(a0)	; $02276A
	move.w	#$4A4,$A(a0)	; $022772
	ori.b	#$4,$4(a0)	; $022778
	move.b	#$10,$7(a0)	; $02277E
	move.b	#$10,$6(a0)	; $022784
	move.w	#$200,$8(a0)	; $02278A
	move.w	$10(a0),$32(a0)	; $022790
	move.w	$14(a0),$34(a0)	; $022796
	move.b	$2C(a0),d0	; $02279C
	lsr.w	#3,d0	; $0227A0
	andi.w	#$E,d0	; $0227A2
	move.w	off_0227AE(pc,d0.w),d0	; $0227A6
	jmp	off_0227AE(pc,d0.w)	; $0227AA
off_0227AE:
	dc.w Spring_Up-off_0227AE	; $0227AE
	dc.w Spring_Horizontal-off_0227AE	; $0227B0
	dc.w Spring_Down-off_0227AE	; $0227B2
	dc.w Spring_UpDiag-off_0227AE	; $0227B4
	dc.w Spring_DownDiag-off_0227AE	; $0227B6
sub_0227B8:
	move.l	#$2317C,$C(a0)	; $0227B8
	move.w	#$4A4,$A(a0)	; $0227C0
	ori.b	#$4,$4(a0)	; $0227C6
	move.b	#$10,$7(a0)	; $0227CC
	move.b	#$10,$6(a0)	; $0227D2
	move.w	#$200,$8(a0)	; $0227D8
	move.w	$10(a0),$32(a0)	; $0227DE
	move.w	$14(a0),$34(a0)	; $0227E4
	move.b	$2C(a0),d0	; $0227EA
	lsr.w	#3,d0	; $0227EE
	andi.w	#$E,d0	; $0227F0
	move.w	off_022804(pc,d0.w),d0	; $0227F4
	jsr	off_022804(pc,d0.w)	; $0227F8
	move.w	#$F800,$30(a0)	; $0227FC
	rts	; $022802
off_022804:
	dc.w Spring_Up-off_022804	; $022804
	dc.w Spring_Horizontal-off_022804	; $022806
	dc.w Spring_Down-off_022804	; $022808
	dc.w Spring_Horizontal-off_022804	; $02280A
	dc.w Spring_Up-off_022804	; $02280C
	dc.w Spring_Down-off_022804	; $02280E
	dc.w Spring_Up-off_022804	; $022810
	dc.w Spring_Down-off_022804	; $022812
Spring_Horizontal:
	move.b	#$2,$20(a0)	; $022814
	move.b	#$3,$22(a0)	; $02281A
	move.w	#$4B4,$A(a0)	; $022820
	move.b	#$8,$7(a0)	; $022826
	move.l	#Obj_Spring_Horizontal,(a0)	; $02282C
	tst.w	($FFFFFFD8).w	; $022832
	beq.w	Spring_Common	; $022836
	move.l	#$23324,$C(a0)	; $02283A
	move.w	#$3AD,$A(a0)	; $022842
	move.l	#Obj_2PSpring_Horizontal,(a0)	; $022848
	bra.w	Spring_Common	; $02284E
Spring_Down:
	move.b	#$6,$22(a0)	; $022852
	bset	#$1,$2A(a0)	; $022858
	move.l	#Obj_Spring_Down,(a0)	; $02285E
	tst.w	($FFFFFFD8).w	; $022864
	beq.w	Spring_Common	; $022868
	move.l	#Obj_2PSpring_Down,(a0)	; $02286C
	move.l	#$23324,$C(a0)	; $022872
	move.w	#$391,$A(a0)	; $02287A
	bra.w	Spring_Common	; $022880
Spring_UpDiag:
	move.b	#$4,$20(a0)	; $022884
	move.b	#$7,$22(a0)	; $02288A
	move.w	#$43A,$A(a0)	; $022890
	cmpi.b	#$2,(CURRENT_ZONE).w	; $022896
	bne.s	loc_0228A4	; $02289C
	move.w	#$478,$A(a0)	; $02289E
loc_0228A4:
	move.l	#Obj_Spring_UpDiag,(a0)	; $0228A4
	bra.s	Spring_Common	; $0228AA
Spring_DownDiag:
	move.b	#$4,$20(a0)	; $0228AC
	move.b	#$A,$22(a0)	; $0228B2
	move.w	#$43A,$A(a0)	; $0228B8
	cmpi.b	#$2,(CURRENT_ZONE).w	; $0228BE
	bne.s	loc_0228CC	; $0228C4
	move.w	#$478,$A(a0)	; $0228C6
loc_0228CC:
	bset	#$1,$2A(a0)	; $0228CC
	move.l	#Obj_Spring_DownDiag,(a0)	; $0228D2
	bra.s	Spring_Common	; $0228D8
Spring_Up:
	move.l	#Obj_Spring_Up,(a0)	; $0228DA
	tst.w	($FFFFFFD8).w	; $0228E0
	beq.s	Spring_Common	; $0228E4
	move.l	#Obj_2PSpring_Up,(a0)	; $0228E6
	move.l	#$23324,$C(a0)	; $0228EC
	move.w	#$391,$A(a0)	; $0228F4
	cmpi.b	#$12,(CURRENT_ZONE).w	; $0228FA
	bne.s	Spring_Common	; $022900
	ori.w	#$8000,$A(a0)	; $022902
Spring_Common:
	move.b	$2C(a0),d0	; $022908
	andi.w	#$2,d0	; $02290C
	move.w	word_022934(pc,d0.w),$30(a0)	; $022910
	btst	#$1,d0	; $022916
	beq.s	locret_022932	; $02291A
	move.l	#$23192,$C(a0)	; $02291C
	tst.w	($FFFFFFD8).w	; $022924
	beq.s	locret_022932	; $022928
	move.l	#$23332,$C(a0)	; $02292A
locret_022932:
	rts	; $022932
word_022934:
	dc.b $F0,$00,$F6,$00	; $022934 data
Obj_Spring_Up:
	move.w	#$1B,d1	; $022938
	move.w	#$8,d2	; $02293C
	move.w	#$10,d3	; $022940
	move.w	$10(a0),d4	; $022944
	lea	(PLAYER_1).w,a1	; $022948
	moveq	#$3,d6	; $02294C
	movem.l	d1/d2/d3/d4,-(a7)	; $02294E
	bsr.w	SolidObjectFull2_1P	; $022952
	btst	#$3,$2A(a0)	; $022956
	beq.s	loc_022960	; $02295C
	bsr.s	sub_0229DC	; $02295E
loc_022960:
	movem.l	(a7)+,d1/d2/d3/d4	; $022960
	lea	(PLAYER_2).w,a1	; $022964
	moveq	#$4,d6	; $022968
	bsr.w	SolidObjectFull2_1P	; $02296A
	btst	#$4,$2A(a0)	; $02296E
	beq.s	loc_022978	; $022974
	bsr.s	sub_0229DC	; $022976
loc_022978:
	lea	(Ani_Spring).l,a1	; $022978
	jsr	(Animate_Sprite_01A5E4).l	; $02297E
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $022984
Obj_2PSpring_Up:
	move.w	#$13,d1	; $02298A
	move.w	#$8,d2	; $02298E
	move.w	#$10,d3	; $022992
	move.w	$10(a0),d4	; $022996
	lea	(PLAYER_1).w,a1	; $02299A
	moveq	#$3,d6	; $02299E
	movem.l	d1/d2/d3/d4,-(a7)	; $0229A0
	bsr.w	SolidObjectFull2_1P	; $0229A4
	btst	#$3,$2A(a0)	; $0229A8
	beq.s	loc_0229B2	; $0229AE
	bsr.s	sub_0229DC	; $0229B0
loc_0229B2:
	movem.l	(a7)+,d1/d2/d3/d4	; $0229B2
	lea	(PLAYER_2).w,a1	; $0229B6
	moveq	#$4,d6	; $0229BA
	bsr.w	SolidObjectFull2_1P	; $0229BC
	btst	#$4,$2A(a0)	; $0229C0
	beq.s	loc_0229CA	; $0229C6
	bsr.s	sub_0229DC	; $0229C8
loc_0229CA:
	lea	(Ani_Spring).l,a1	; $0229CA
	jsr	(Animate_Sprite_01A5E4).l	; $0229D0
	jmp	(Draw_Sprite_01A5CE).l	; $0229D6
sub_0229DC:
	move.w	#$100,$20(a0)	; $0229DC
	addq.w	#8,$14(a1)	; $0229E2
	move.w	$30(a0),$1A(a1)	; $0229E6
	bset	#$1,$2A(a1)	; $0229EC
	bclr	#$3,$2A(a1)	; $0229F2
	clr.b	$40(a1)	; $0229F8
	clr.b	$3D(a1)	; $0229FC
	move.b	#$10,$20(a1)	; $022A00
	move.b	#$2,$5(a1)	; $022A06
	move.b	$2C(a0),d0	; $022A0C
	bpl.s	loc_022A18	; $022A10
	move.w	#$0,$18(a1)	; $022A12
loc_022A18:
	btst	#$0,d0	; $022A18
	beq.s	loc_022A58	; $022A1C
	move.w	#$1,$1C(a1)	; $022A1E
	move.b	#$1,$27(a1)	; $022A24
	move.b	#$0,$20(a1)	; $022A2A
	move.b	#$0,$30(a1)	; $022A30
	move.b	#$4,$31(a1)	; $022A36
	btst	#$1,d0	; $022A3C
	bne.s	loc_022A48	; $022A40
	move.b	#$1,$30(a1)	; $022A42
loc_022A48:
	btst	#$0,$2A(a1)	; $022A48
	beq.s	loc_022A58	; $022A4E
	neg.b	$27(a1)	; $022A50
	neg.w	$1C(a1)	; $022A54
loc_022A58:
	andi.b	#$C,d0	; $022A58
	cmpi.b	#$4,d0	; $022A5C
	bne.s	loc_022A6E	; $022A60
	move.b	#$C,$46(a1)	; $022A62
	move.b	#$D,$47(a1)	; $022A68
loc_022A6E:
	cmpi.b	#$8,d0	; $022A6E
	bne.s	loc_022A80	; $022A72
	move.b	#$E,$46(a1)	; $022A74
	move.b	#$F,$47(a1)	; $022A7A
loc_022A80:
	moveq	#-$4F,d0	; $022A80
	jmp	(loc_00160A).l	; $022A82
Obj_Spring_Horizontal:
	move.w	#$13,d1	; $022A88
	move.w	#$E,d2	; $022A8C
	move.w	#$F,d3	; $022A90
	move.w	$10(a0),d4	; $022A94
	lea	(PLAYER_1).w,a1	; $022A98
	moveq	#$3,d6	; $022A9C
	movem.l	d1/d2/d3/d4,-(a7)	; $022A9E
	bsr.w	SolidObjectFull2_1P	; $022AA2
	swap	d6	; $022AA6
	andi.w	#$1,d6	; $022AA8
	beq.s	loc_022ACA	; $022AAC
	move.b	$2A(a0),d1	; $022AAE
	move.w	$10(a0),d0	; $022AB2
	sub.w	$10(a1),d0	; $022AB6
	bcs.s	loc_022AC0	; $022ABA
	eori.b	#$1,d1	; $022ABC
loc_022AC0:
	andi.b	#$1,d1	; $022AC0
	bne.s	loc_022ACA	; $022AC4
	bsr.w	sub_022BC8	; $022AC6
loc_022ACA:
	movem.l	(a7)+,d1/d2/d3/d4	; $022ACA
	lea	(PLAYER_2).w,a1	; $022ACE
	moveq	#$4,d6	; $022AD2
	bsr.w	SolidObjectFull2_1P	; $022AD4
	swap	d6	; $022AD8
	andi.w	#$2,d6	; $022ADA
	beq.s	loc_022AFC	; $022ADE
	move.b	$2A(a0),d1	; $022AE0
	move.w	$10(a0),d0	; $022AE4
	sub.w	$10(a1),d0	; $022AE8
	bcs.s	loc_022AF2	; $022AEC
	eori.b	#$1,d1	; $022AEE
loc_022AF2:
	andi.b	#$1,d1	; $022AF2
	bne.s	loc_022AFC	; $022AF6
	bsr.w	sub_022BC8	; $022AF8
loc_022AFC:
	bsr.w	sub_022C9E	; $022AFC
	lea	(Ani_Spring).l,a1	; $022B00
	jsr	(Animate_Sprite_01A5E4).l	; $022B06
	move.w	$32(a0),d0	; $022B0C
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $022B10
Obj_2PSpring_Horizontal:
	move.w	#$F,d1	; $022B16
	move.w	#$C,d2	; $022B1A
	move.w	#$D,d3	; $022B1E
	move.w	$10(a0),d4	; $022B22
	lea	(PLAYER_1).w,a1	; $022B26
	moveq	#$3,d6	; $022B2A
	movem.l	d1/d2/d3/d4,-(a7)	; $022B2C
	bsr.w	SolidObjectFull2_1P	; $022B30
	swap	d6	; $022B34
	andi.w	#$1,d6	; $022B36
	beq.s	loc_022B56	; $022B3A
	move.b	$2A(a0),d1	; $022B3C
	move.w	$10(a0),d0	; $022B40
	sub.w	$10(a1),d0	; $022B44
	bcs.s	loc_022B4E	; $022B48
	eori.b	#$1,d1	; $022B4A
loc_022B4E:
	andi.b	#$1,d1	; $022B4E
	bne.s	loc_022B56	; $022B52
	bsr.s	sub_022B98	; $022B54
loc_022B56:
	movem.l	(a7)+,d1/d2/d3/d4	; $022B56
	lea	(PLAYER_2).w,a1	; $022B5A
	moveq	#$4,d6	; $022B5E
	bsr.w	SolidObjectFull2_1P	; $022B60
	swap	d6	; $022B64
	andi.w	#$2,d6	; $022B66
	beq.s	loc_022B86	; $022B6A
	move.b	$2A(a0),d1	; $022B6C
	move.w	$10(a0),d0	; $022B70
	sub.w	$10(a1),d0	; $022B74
	bcs.s	loc_022B7E	; $022B78
	eori.b	#$1,d1	; $022B7A
loc_022B7E:
	andi.b	#$1,d1	; $022B7E
	bne.s	loc_022B86	; $022B82
	bsr.s	sub_022B98	; $022B84
loc_022B86:
	lea	(Ani_Spring).l,a1	; $022B86
	jsr	(Animate_Sprite_01A5E4).l	; $022B8C
	jmp	(Draw_Sprite_01A5CE).l	; $022B92
sub_022B98:
	move.w	#$300,$20(a0)	; $022B98
	move.w	$30(a0),$18(a1)	; $022B9E
	addq.w	#4,$10(a1)	; $022BA4
	bset	#$0,$2A(a1)	; $022BA8
	btst	#$0,$2A(a0)	; $022BAE
	bne.s	loc_022BC6	; $022BB4
	bclr	#$0,$2A(a1)	; $022BB6
	subi.w	#$8,$10(a1)	; $022BBC
	neg.w	$18(a1)	; $022BC2
loc_022BC6:
	bra.s	loc_022BF6	; $022BC6
sub_022BC8:
	move.w	#$300,$20(a0)	; $022BC8
	move.w	$30(a0),$18(a1)	; $022BCE
	addq.w	#8,$10(a1)	; $022BD4
	bset	#$0,$2A(a1)	; $022BD8
	btst	#$0,$2A(a0)	; $022BDE
	bne.s	loc_022BF6	; $022BE4
	bclr	#$0,$2A(a1)	; $022BE6
	subi.w	#$10,$10(a1)	; $022BEC
	neg.w	$18(a1)	; $022BF2
loc_022BF6:
	move.w	#$F,$32(a1)	; $022BF6
	move.w	$18(a1),$1C(a1)	; $022BFC
	btst	#$2,$2A(a1)	; $022C02
	bne.s	loc_022C10	; $022C08
	move.b	#$0,$20(a1)	; $022C0A
loc_022C10:
	move.b	$2C(a0),d0	; $022C10
	bpl.s	loc_022C1C	; $022C14
	move.w	#$0,$1A(a1)	; $022C16
loc_022C1C:
	btst	#$0,d0	; $022C1C
	beq.s	loc_022C5C	; $022C20
	move.w	#$1,$1C(a1)	; $022C22
	move.b	#$1,$27(a1)	; $022C28
	move.b	#$0,$20(a1)	; $022C2E
	move.b	#$1,$30(a1)	; $022C34
	move.b	#$8,$31(a1)	; $022C3A
	btst	#$1,d0	; $022C40
	bne.s	loc_022C4C	; $022C44
	move.b	#$3,$30(a1)	; $022C46
loc_022C4C:
	btst	#$0,$2A(a1)	; $022C4C
	beq.s	loc_022C5C	; $022C52
	neg.b	$27(a1)	; $022C54
	neg.w	$1C(a1)	; $022C58
loc_022C5C:
	andi.b	#$C,d0	; $022C5C
	cmpi.b	#$4,d0	; $022C60
	bne.s	loc_022C72	; $022C64
	move.b	#$C,$46(a1)	; $022C66
	move.b	#$D,$47(a1)	; $022C6C
loc_022C72:
	cmpi.b	#$8,d0	; $022C72
	bne.s	loc_022C84	; $022C76
	move.b	#$E,$46(a1)	; $022C78
	move.b	#$F,$47(a1)	; $022C7E
loc_022C84:
	bclr	#$5,$2A(a0)	; $022C84
	bclr	#$6,$2A(a0)	; $022C8A
	bclr	#$5,$2A(a1)	; $022C90
	moveq	#-$4F,d0	; $022C96
	jmp	(loc_00160A).l	; $022C98
sub_022C9E:
	cmpi.b	#$3,$20(a0)	; $022C9E
	beq.w	locret_022D56	; $022CA4
	move.w	$10(a0),d0	; $022CA8
	move.w	d0,d1	; $022CAC
	addi.w	#$28,d1	; $022CAE
	btst	#$0,$2A(a0)	; $022CB2
	beq.s	loc_022CC0	; $022CB8
	move.w	d0,d1	; $022CBA
	subi.w	#$28,d0	; $022CBC
loc_022CC0:
	move.w	$14(a0),d2	; $022CC0
	move.w	d2,d3	; $022CC4
	subi.w	#$18,d2	; $022CC6
	addi.w	#$18,d3	; $022CCA
	lea	(PLAYER_1).w,a1	; $022CCE
	btst	#$1,$2A(a1)	; $022CD2
	bne.s	loc_022D14	; $022CD8
	move.w	$1C(a1),d4	; $022CDA
	btst	#$0,$2A(a0)	; $022CDE
	beq.s	loc_022CE8	; $022CE4
	neg.w	d4	; $022CE6
loc_022CE8:
	tst.w	d4	; $022CE8
	bmi.s	loc_022D14	; $022CEA
	move.w	$10(a1),d4	; $022CEC
	cmp.w	d0,d4	; $022CF0
	bcs.w	loc_022D14	; $022CF2
	cmp.w	d1,d4	; $022CF6
	bcc.w	loc_022D14	; $022CF8
	move.w	$14(a1),d4	; $022CFC
	cmp.w	d2,d4	; $022D00
	bcs.w	loc_022D14	; $022D02
	cmp.w	d3,d4	; $022D06
	bcc.w	loc_022D14	; $022D08
	move.w	d0,-(a7)	; $022D0C
	bsr.w	sub_022BC8	; $022D0E
	move.w	(a7)+,d0	; $022D12
loc_022D14:
	lea	(PLAYER_2).w,a1	; $022D14
	btst	#$1,$2A(a1)	; $022D18
	bne.s	locret_022D56	; $022D1E
	move.w	$1C(a1),d4	; $022D20
	btst	#$0,$2A(a0)	; $022D24
	beq.s	loc_022D2E	; $022D2A
	neg.w	d4	; $022D2C
loc_022D2E:
	tst.w	d4	; $022D2E
	bmi.s	locret_022D56	; $022D30
	move.w	$10(a1),d4	; $022D32
	cmp.w	d0,d4	; $022D36
	bcs.w	locret_022D56	; $022D38
	cmp.w	d1,d4	; $022D3C
	bcc.w	locret_022D56	; $022D3E
	move.w	$14(a1),d4	; $022D42
	cmp.w	d2,d4	; $022D46
	bcs.w	locret_022D56	; $022D48
	cmp.w	d3,d4	; $022D4C
	bcc.w	locret_022D56	; $022D4E
	bsr.w	sub_022BC8	; $022D52
locret_022D56:
	rts	; $022D56
Obj_Spring_Down:
	move.w	#$1B,d1	; $022D58
	move.w	#$8,d2	; $022D5C
	move.w	#$9,d3	; $022D60
	move.w	$10(a0),d4	; $022D64
	lea	(PLAYER_1).w,a1	; $022D68
	moveq	#$3,d6	; $022D6C
	movem.l	d1/d2/d3/d4,-(a7)	; $022D6E
	bsr.w	SolidObjectFull2_1P	; $022D72
	cmpi.w	#$FFFE,d4	; $022D76
	bne.s	loc_022D7E	; $022D7A
	bsr.s	sub_022DFC	; $022D7C
loc_022D7E:
	movem.l	(a7)+,d1/d2/d3/d4	; $022D7E
	lea	(PLAYER_2).w,a1	; $022D82
	moveq	#$4,d6	; $022D86
	bsr.w	SolidObjectFull2_1P	; $022D88
	cmpi.w	#$FFFE,d4	; $022D8C
	bne.s	loc_022D94	; $022D90
	bsr.s	sub_022DFC	; $022D92
loc_022D94:
	lea	(Ani_Spring).l,a1	; $022D94
	jsr	(Animate_Sprite_01A5E4).l	; $022D9A
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $022DA0
Obj_2PSpring_Down:
	move.w	#$13,d1	; $022DA6
	move.w	#$8,d2	; $022DAA
	move.w	#$9,d3	; $022DAE
	move.w	$10(a0),d4	; $022DB2
	lea	(PLAYER_1).w,a1	; $022DB6
	moveq	#$3,d6	; $022DBA
	movem.l	d1/d2/d3/d4,-(a7)	; $022DBC
	bsr.w	SolidObjectFull2_1P	; $022DC0
	cmpi.w	#$FFFE,d4	; $022DC4
	bne.s	loc_022DD0	; $022DC8
	subq.w	#4,$14(a1)	; $022DCA
	bsr.s	loc_022E00	; $022DCE
loc_022DD0:
	movem.l	(a7)+,d1/d2/d3/d4	; $022DD0
	lea	(PLAYER_2).w,a1	; $022DD4
	moveq	#$4,d6	; $022DD8
	bsr.w	SolidObjectFull2_1P	; $022DDA
	cmpi.w	#$FFFE,d4	; $022DDE
	bne.s	loc_022DEA	; $022DE2
	subq.w	#4,$14(a1)	; $022DE4
	bsr.s	loc_022E00	; $022DE8
loc_022DEA:
	lea	(Ani_Spring).l,a1	; $022DEA
	jsr	(Animate_Sprite_01A5E4).l	; $022DF0
	jmp	(Draw_Sprite_01A5CE).l	; $022DF6
sub_022DFC:
	subq.w	#8,$14(a1)	; $022DFC
loc_022E00:
	move.w	#$100,$20(a0)	; $022E00
	move.w	$30(a0),$1A(a1)	; $022E06
	neg.w	$1A(a1)	; $022E0C
	cmpi.w	#$1000,$1A(a1)	; $022E10
	bne.s	loc_022E1E	; $022E16
	move.w	#$D00,$1A(a1)	; $022E18
loc_022E1E:
	move.b	$2C(a0),d0	; $022E1E
	bpl.s	loc_022E2A	; $022E22
	move.w	#$0,$18(a1)	; $022E24
loc_022E2A:
	btst	#$0,d0	; $022E2A
	beq.s	loc_022E6A	; $022E2E
	move.w	#$1,$1C(a1)	; $022E30
	move.b	#$1,$27(a1)	; $022E36
	move.b	#$0,$20(a1)	; $022E3C
	move.b	#$0,$30(a1)	; $022E42
	move.b	#$4,$31(a1)	; $022E48
	btst	#$1,d0	; $022E4E
	bne.s	loc_022E5A	; $022E52
	move.b	#$1,$30(a1)	; $022E54
loc_022E5A:
	btst	#$0,$2A(a1)	; $022E5A
	beq.s	loc_022E6A	; $022E60
	neg.b	$27(a1)	; $022E62
	neg.w	$1C(a1)	; $022E66
loc_022E6A:
	andi.b	#$C,d0	; $022E6A
	cmpi.b	#$4,d0	; $022E6E
	bne.s	loc_022E80	; $022E72
	move.b	#$C,$46(a1)	; $022E74
	move.b	#$D,$47(a1)	; $022E7A
loc_022E80:
	cmpi.b	#$8,d0	; $022E80
	bne.s	loc_022E92	; $022E84
	move.b	#$E,$46(a1)	; $022E86
	move.b	#$F,$47(a1)	; $022E8C
loc_022E92:
	bset	#$1,$2A(a1)	; $022E92
	bclr	#$3,$2A(a1)	; $022E98
	clr.b	$40(a1)	; $022E9E
	move.b	#$2,$5(a1)	; $022EA2
	moveq	#-$4F,d0	; $022EA8
	jmp	(loc_00160A).l	; $022EAA
Obj_Spring_UpDiag:
	move.w	#$1B,d1	; $022EB0
	move.w	#$10,d2	; $022EB4
	move.w	$10(a0),d4	; $022EB8
	lea	byte_02310A(pc),a2	; $022EBC
	lea	(PLAYER_1).w,a1	; $022EC0
	moveq	#$3,d6	; $022EC4
	movem.l	d1/d2/d3/d4,-(a7)	; $022EC6
	bsr.w	sub_01CE6C	; $022ECA
	btst	#$3,$2A(a0)	; $022ECE
	beq.s	loc_022ED8	; $022ED4
	bsr.s	sub_022F06	; $022ED6
loc_022ED8:
	movem.l	(a7)+,d1/d2/d3/d4	; $022ED8
	lea	(PLAYER_2).w,a1	; $022EDC
	moveq	#$4,d6	; $022EE0
	bsr.w	sub_01CE6C	; $022EE2
	btst	#$4,$2A(a0)	; $022EE6
	beq.s	loc_022EF0	; $022EEC
	bsr.s	sub_022F06	; $022EEE
loc_022EF0:
	lea	(Ani_Spring).l,a1	; $022EF0
	jsr	(Animate_Sprite_01A5E4).l	; $022EF6
	move.w	$32(a0),d0	; $022EFC
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $022F00
sub_022F06:
	btst	#$0,$2A(a0)	; $022F06
	bne.s	loc_022F1C	; $022F0C
	move.w	$10(a0),d0	; $022F0E
	subq.w	#4,d0	; $022F12
	cmp.w	$10(a1),d0	; $022F14
	bcs.s	loc_022F2A	; $022F18
	rts	; $022F1A
loc_022F1C:
	move.w	$10(a0),d0	; $022F1C
	addq.w	#4,d0	; $022F20
	cmp.w	$10(a1),d0	; $022F22
	bcc.s	loc_022F2A	; $022F26
	rts	; $022F28
loc_022F2A:
	move.w	#$500,$20(a0)	; $022F2A
	move.w	$30(a0),$1A(a1)	; $022F30
	move.w	$30(a0),$18(a1)	; $022F36
	addq.w	#6,$14(a1)	; $022F3C
	addq.w	#6,$10(a1)	; $022F40
	bset	#$0,$2A(a1)	; $022F44
	btst	#$0,$2A(a0)	; $022F4A
	bne.s	loc_022F62	; $022F50
	bclr	#$0,$2A(a1)	; $022F52
	subi.w	#$C,$10(a1)	; $022F58
	neg.w	$18(a1)	; $022F5E
loc_022F62:
	bset	#$1,$2A(a1)	; $022F62
	bclr	#$3,$2A(a1)	; $022F68
	clr.b	$40(a1)	; $022F6E
	move.b	#$10,$20(a1)	; $022F72
	move.b	#$2,$5(a1)	; $022F78
	move.b	$2C(a0),d0	; $022F7E
	btst	#$0,d0	; $022F82
	beq.s	loc_022FC2	; $022F86
	move.w	#$1,$1C(a1)	; $022F88
	move.b	#$1,$27(a1)	; $022F8E
	move.b	#$0,$20(a1)	; $022F94
	move.b	#$1,$30(a1)	; $022F9A
	move.b	#$8,$31(a1)	; $022FA0
	btst	#$1,d0	; $022FA6
	bne.s	loc_022FB2	; $022FAA
	move.b	#$3,$30(a1)	; $022FAC
loc_022FB2:
	btst	#$0,$2A(a1)	; $022FB2
	beq.s	loc_022FC2	; $022FB8
	neg.b	$27(a1)	; $022FBA
	neg.w	$1C(a1)	; $022FBE
loc_022FC2:
	andi.b	#$C,d0	; $022FC2
	cmpi.b	#$4,d0	; $022FC6
	bne.s	loc_022FD8	; $022FCA
	move.b	#$C,$46(a1)	; $022FCC
	move.b	#$D,$47(a1)	; $022FD2
loc_022FD8:
	cmpi.b	#$8,d0	; $022FD8
	bne.s	loc_022FEA	; $022FDC
	move.b	#$E,$46(a1)	; $022FDE
	move.b	#$F,$47(a1)	; $022FE4
loc_022FEA:
	moveq	#-$4F,d0	; $022FEA
	jmp	(loc_00160A).l	; $022FEC
Obj_Spring_DownDiag:
	move.w	#$1B,d1	; $022FF2
	move.w	#$10,d2	; $022FF6
	move.w	$10(a0),d4	; $022FFA
	lea	byte_023126(pc),a2	; $022FFE
	lea	(PLAYER_1).w,a1	; $023002
	moveq	#$3,d6	; $023006
	movem.l	d1/d2/d3/d4,-(a7)	; $023008
	bsr.w	sub_01CE6C	; $02300C
	cmpi.w	#$FFFE,d4	; $023010
	bne.s	loc_023018	; $023014
	bsr.s	sub_023044	; $023016
loc_023018:
	movem.l	(a7)+,d1/d2/d3/d4	; $023018
	lea	(PLAYER_2).w,a1	; $02301C
	moveq	#$4,d6	; $023020
	bsr.w	sub_01CE6C	; $023022
	cmpi.w	#$FFFE,d4	; $023026
	bne.s	loc_02302E	; $02302A
	bsr.s	sub_023044	; $02302C
loc_02302E:
	lea	(Ani_Spring).l,a1	; $02302E
	jsr	(Animate_Sprite_01A5E4).l	; $023034
	move.w	$32(a0),d0	; $02303A
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02303E
sub_023044:
	move.w	#$500,$20(a0)	; $023044
	move.w	$30(a0),$1A(a1)	; $02304A
	neg.w	$1A(a1)	; $023050
	move.w	$30(a0),$18(a1)	; $023054
	subq.w	#6,$14(a1)	; $02305A
	addq.w	#6,$10(a1)	; $02305E
	bset	#$0,$2A(a1)	; $023062
	btst	#$0,$2A(a0)	; $023068
	bne.s	loc_023080	; $02306E
	bclr	#$0,$2A(a1)	; $023070
	subi.w	#$C,$10(a1)	; $023076
	neg.w	$18(a1)	; $02307C
loc_023080:
	bset	#$1,$2A(a1)	; $023080
	bclr	#$3,$2A(a1)	; $023086
	clr.b	$40(a1)	; $02308C
	move.b	#$2,$5(a1)	; $023090
	move.b	$2C(a0),d0	; $023096
	btst	#$0,d0	; $02309A
	beq.s	loc_0230DA	; $02309E
	move.w	#$1,$1C(a1)	; $0230A0
	move.b	#$1,$27(a1)	; $0230A6
	move.b	#$0,$20(a1)	; $0230AC
	move.b	#$1,$30(a1)	; $0230B2
	move.b	#$8,$31(a1)	; $0230B8
	btst	#$1,d0	; $0230BE
	bne.s	loc_0230CA	; $0230C2
	move.b	#$3,$30(a1)	; $0230C4
loc_0230CA:
	btst	#$0,$2A(a1)	; $0230CA
	beq.s	loc_0230DA	; $0230D0
	neg.b	$27(a1)	; $0230D2
	neg.w	$1C(a1)	; $0230D6
loc_0230DA:
	andi.b	#$C,d0	; $0230DA
	cmpi.b	#$4,d0	; $0230DE
	bne.s	loc_0230F0	; $0230E2
	move.b	#$C,$46(a1)	; $0230E4
	move.b	#$D,$47(a1)	; $0230EA
loc_0230F0:
	cmpi.b	#$8,d0	; $0230F0
	bne.s	loc_023102	; $0230F4
	move.b	#$E,$46(a1)	; $0230F6
	move.b	#$F,$47(a1)	; $0230FC
loc_023102:
	moveq	#-$4F,d0	; $023102
	jmp	(loc_00160A).l	; $023104
byte_02310A:
	dc.b $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$0E,$0C,$0A,$08	; $02310A data
	dc.b $06,$04,$02,$00,$FE,$FC,$FC,$FC,$FC,$FC,$FC,$FC	; $02311A data
byte_023126:
	dc.b $F4,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F0,$F2,$F4,$F6,$F8	; $023126 data
	dc.b $FA,$FC,$FE,$00,$02,$04,$04,$04,$04,$04,$04,$04	; $023136 data
Ani_Spring:
	dc.b $00,$0C,$00,$0F,$00,$1B,$00,$1E,$00,$2A,$00,$2D	; $023142 data
byte_02314E:
	dc.b $0F,$00,$FF	; $02314E data
byte_023151:
	dc.b $00,$01,$00,$00,$02,$02,$02,$02,$02,$02,$FD,$00	; $023151 data
byte_02315D:
	dc.b $0F,$03,$FF	; $02315D data
byte_023160:
	dc.b $00,$04,$03,$03,$05,$05,$05,$05,$05,$05,$FD,$02	; $023160 data
byte_02316C:
	dc.b $0F,$07,$FF	; $02316C data
byte_02316F:
	dc.b $00,$08,$07,$07,$09,$09,$09,$09,$09,$09,$FD,$04,$00	; $02316F data
Map_Spring:
	dc.b $00,$2C,$00,$3A,$00,$42,$00,$74,$00,$82,$00,$8A,$00,$BC,$00,$D8	; $02317C data
	dc.b $00,$F2,$01,$06,$01,$26	; $02318C data
Map_Spring2:
	dc.b $00,$3A,$00,$48,$00,$50,$00,$82,$00,$90,$00,$98,$00,$B4,$01,$2A	; $023192 data
	dc.b $01,$44,$01,$58,$01,$78	; $0231A2 data
word_0231A8:
	dc.b $00,$02,$F8,$0C,$00,$00,$FF,$F0,$00,$04,$00,$08,$FF,$F8	; $0231A8 data
word_0231B6:
	dc.b $00,$01,$00,$0C,$00,$00,$FF,$F0	; $0231B6 data
word_0231BE:
	dc.b $00,$02,$E8,$0C,$00,$00,$FF,$F0,$F0,$06,$00,$0A,$FF,$F8	; $0231BE data
word_0231CC:
	dc.b $00,$02,$F8,$0C,$20,$04,$FF,$F0,$00,$04,$00,$08,$FF,$F8	; $0231CC data
word_0231DA:
	dc.b $00,$01,$00,$0C,$20,$04,$FF,$F0	; $0231DA data
word_0231E2:
	dc.b $00,$02,$E8,$0C,$20,$04,$FF,$F0,$F0,$06,$00,$0A,$FF,$F8	; $0231E2 data
word_0231F0:
	dc.b $00,$02,$F0,$03,$00,$00,$00,$00,$F8,$01,$00,$08,$FF,$F8	; $0231F0 data
word_0231FE:
	dc.b $00,$01,$F0,$03,$00,$00,$FF,$F8	; $0231FE data
word_023206:
	dc.b $00,$02,$F0,$03,$00,$00,$00,$10,$F8,$09,$00,$0A,$FF,$F8	; $023206 data
word_023214:
	dc.b $00,$02,$F0,$03,$20,$04,$00,$00,$F8,$01,$00,$08,$FF,$F8	; $023214 data
word_023222:
	dc.b $00,$01,$F0,$03,$20,$04,$FF,$F8	; $023222 data
word_02322A:
	dc.b $00,$02,$F0,$03,$20,$04,$00,$10,$F8,$09,$00,$0A,$FF,$F8	; $02322A data
word_023238:
	dc.b $00,$02,$00,$0C,$10,$00,$FF,$F0,$F8,$04,$10,$08,$FF,$F8	; $023238 data
word_023246:
	dc.b $00,$02,$00,$0C,$30,$04,$FF,$F0,$F8,$04,$10,$08,$FF,$F8	; $023246 data
word_023254:
	dc.b $00,$04,$F1,$08,$00,$00,$FF,$EB,$F9,$08,$00,$03,$FF,$F3,$01,$05	; $023254 data
	dc.b $00,$06,$FF,$FB,$FB,$05,$00,$14,$FF,$F1	; $023264 data
word_02326E:
	dc.b $00,$03,$F7,$08,$00,$00,$FF,$E6,$FF,$08,$00,$03,$FF,$EE,$07,$05	; $02326E data
	dc.b $00,$06,$FF,$F6	; $02327E data
word_023282:
	dc.b $00,$05,$E6,$08,$00,$00,$FF,$F6,$EE,$08,$00,$03,$FF,$FE,$F6,$05	; $023282 data
	dc.b $00,$06,$00,$06,$F5,$04,$00,$18,$FF,$FA,$FD,$04,$00,$1A,$FF,$F2	; $023292 data
word_0232A2:
	dc.b $00,$04,$07,$08,$10,$00,$FF,$EB,$FF,$08,$10,$03,$FF,$F3,$EF,$05	; $0232A2 data
	dc.b $10,$06,$FF,$FB,$F5,$05,$10,$14,$FF,$F1	; $0232B2 data
word_0232BC:
	dc.b $00,$04,$F1,$08,$20,$0A,$FF,$EB,$F9,$08,$20,$0D,$FF,$F3,$01,$05	; $0232BC data
	dc.b $20,$10,$FF,$FB,$FB,$05,$00,$14,$FF,$F1	; $0232CC data
word_0232D6:
	dc.b $00,$03,$F7,$08,$20,$0A,$FF,$E6,$FF,$08,$20,$0D,$FF,$EE,$07,$05	; $0232D6 data
	dc.b $20,$10,$FF,$F6	; $0232E6 data
word_0232EA:
	dc.b $00,$05,$E6,$08,$20,$0A,$FF,$F6,$EE,$08,$20,$0D,$FF,$FE,$F6,$05	; $0232EA data
	dc.b $20,$10,$00,$06,$F5,$04,$00,$18,$FF,$FA,$FD,$04,$00,$1A,$FF,$F2	; $0232FA data
word_02330A:
	dc.b $00,$04,$07,$08,$30,$0A,$FF,$EB,$FF,$08,$30,$0D,$FF,$F3,$EF,$05	; $02330A data
	dc.b $30,$10,$FF,$FB,$F5,$05,$10,$14,$FF,$F1	; $02331A data
Map_2PSpring:
	dc.b $00,$1C,$00,$2A,$00,$32,$00,$46,$00,$54,$00,$5C,$00,$70	; $023324 data
Map_Spring3:
	dc.b $00,$70,$00,$7E,$00,$86,$00,$9A,$00,$A8,$00,$B0,$00,$C4	; $023332 data
word_023340:
	dc.b $00,$02,$F6,$08,$00,$00,$FF,$F4,$FB,$08,$00,$06,$FF,$F4	; $023340 data
word_02334E:
	dc.b $00,$01,$FB,$08,$00,$00,$FF,$F4	; $02334E data
word_023356:
	dc.b $00,$03,$F1,$08,$00,$00,$FF,$F4,$F3,$00,$00,$09,$FF,$FC,$FB,$08	; $023356 data
	dc.b $00,$0A,$FF,$F4	; $023366 data
word_02336A:
	dc.b $00,$02,$F4,$02,$08,$00,$00,$02,$F4,$02,$08,$06,$FF,$FD	; $02336A data
word_023378:
	dc.b $00,$01,$F4,$02,$08,$00,$FF,$FD	; $023378 data
word_023380:
	dc.b $00,$03,$F4,$02,$08,$00,$00,$07,$FC,$00,$08,$09,$00,$05,$F4,$02	; $023380 data
	dc.b $08,$0A,$FF,$FD	; $023390 data
word_023394:
	dc.b $00,$02,$02,$08,$10,$00,$FF,$F4,$FD,$08,$10,$06,$FF,$F4	; $023394 data
word_0233A2:
	dc.b $00,$02,$F6,$08,$00,$03,$FF,$F4,$FB,$08,$00,$06,$FF,$F4	; $0233A2 data
word_0233B0:
	dc.b $00,$01,$FB,$08,$00,$03,$FF,$F4	; $0233B0 data
word_0233B8:
	dc.b $00,$03,$F1,$08,$00,$03,$FF,$F4,$F3,$00,$00,$09,$FF,$FC,$FB,$08	; $0233B8 data
	dc.b $00,$0A,$FF,$F4	; $0233C8 data
word_0233CC:
	dc.b $00,$02,$F4,$02,$08,$03,$00,$02,$F4,$02,$08,$06,$FF,$FD	; $0233CC data
word_0233DA:
	dc.b $00,$01,$F4,$02,$08,$03,$FF,$FD	; $0233DA data
word_0233E2:
	dc.b $00,$03,$F4,$02,$08,$03,$00,$07,$FC,$00,$08,$09,$00,$05,$F4,$02	; $0233E2 data
	dc.b $08,$0A,$FF,$FD	; $0233F2 data
word_0233F6:
	dc.b $00,$02,$02,$08,$10,$03,$FF,$F4,$FD,$08,$10,$06,$FF,$F4	; $0233F6 data
Obj_RetractingSpring:
	bsr.w	Obj_Spring	; $023404
	move.b	$2C(a0),d0	; $023408
	lsr.w	#3,d0	; $02340C
	andi.w	#$E,d0	; $02340E
	move.w	off_02341A(pc,d0.w),d1	; $023412
	jmp	off_02341A(pc,d1.w)	; $023416
off_02341A:
	dc.w loc_023424-off_02341A	; $02341A
	dc.w loc_023440-off_02341A	; $02341C
	dc.w loc_02345C-off_02341A	; $02341E
	dc.w loc_023478-off_02341A	; $023420
	dc.w loc_0234A8-off_02341A	; $023422
loc_023424:
	move.l	#loc_02342A,(a0)	; $023424
loc_02342A:
	bsr.w	sub_0234D8	; $02342A
	moveq	#$0,d0	; $02342E
	move.b	$36(a0),d0	; $023430
	add.w	$34(a0),d0	; $023434
	move.w	d0,$14(a0)	; $023438
	bra.w	Obj_Spring_Up	; $02343C
loc_023440:
	move.l	#loc_023446,(a0)	; $023440
loc_023446:
	bsr.w	sub_0234D8	; $023446
	moveq	#$0,d0	; $02344A
	move.b	$36(a0),d0	; $02344C
	add.w	$32(a0),d0	; $023450
	move.w	d0,$10(a0)	; $023454
	bra.w	Obj_Spring_Horizontal	; $023458
loc_02345C:
	move.l	#loc_023462,(a0)	; $02345C
loc_023462:
	bsr.w	sub_0234D8	; $023462
	moveq	#$0,d0	; $023466
	move.b	$36(a0),d0	; $023468
	add.w	$34(a0),d0	; $02346C
	move.w	d0,$14(a0)	; $023470
	bra.w	Obj_Spring_Down	; $023474
loc_023478:
	move.l	#loc_02347E,(a0)	; $023478
loc_02347E:
	bsr.w	sub_0234D8	; $02347E
	moveq	#$0,d0	; $023482
	move.b	$36(a0),d0	; $023484
	move.w	d0,d1	; $023488
	btst	#$0,$2A(a0)	; $02348A
	bne.s	loc_023494	; $023490
	neg.w	d0	; $023492
loc_023494:
	add.w	$32(a0),d0	; $023494
	move.w	d0,$10(a0)	; $023498
	add.w	$34(a0),d1	; $02349C
	move.w	d1,$14(a0)	; $0234A0
	bra.w	Obj_Spring_UpDiag	; $0234A4
loc_0234A8:
	move.l	#loc_0234AE,(a0)	; $0234A8
loc_0234AE:
	bsr.w	sub_0234D8	; $0234AE
	moveq	#$0,d0	; $0234B2
	move.b	$36(a0),d0	; $0234B4
	move.w	d0,d1	; $0234B8
	btst	#$0,$2A(a0)	; $0234BA
	beq.s	loc_0234C4	; $0234C0
	neg.w	d0	; $0234C2
loc_0234C4:
	add.w	$32(a0),d0	; $0234C4
	move.w	d0,$10(a0)	; $0234C8
	add.w	$34(a0),d1	; $0234CC
	move.w	d1,$14(a0)	; $0234D0
	bra.w	Obj_Spring_DownDiag	; $0234D4
sub_0234D8:
	tst.w	$3A(a0)	; $0234D8
	beq.s	loc_0234F4	; $0234DC
	subq.w	#1,$3A(a0)	; $0234DE
	bne.s	locret_023536	; $0234E2
	tst.b	$4(a0)	; $0234E4
	bpl.s	locret_023536	; $0234E8
	moveq	#$52,d0	; $0234EA
	jsr	(loc_00160A).l	; $0234EC
	bra.s	locret_023536	; $0234F2
loc_0234F4:
	tst.w	$38(a0)	; $0234F4
	beq.s	loc_023516	; $0234F8
	subi.w	#$800,$36(a0)	; $0234FA
	bcc.s	locret_023536	; $023500
	move.w	#$0,$36(a0)	; $023502
	move.w	#$0,$38(a0)	; $023508
	move.w	#$3C,$3A(a0)	; $02350E
	bra.s	locret_023536	; $023514
loc_023516:
	addi.w	#$800,$36(a0)	; $023516
	cmpi.w	#$2000,$36(a0)	; $02351C
	bcs.s	locret_023536	; $023522
	move.w	#$2000,$36(a0)	; $023524
	move.w	#$1,$38(a0)	; $02352A
	move.w	#$3C,$3A(a0)	; $023530
locret_023536:
	rts	; $023536
byte_023538:
	dc.b $0C,$08,$00,$01,$0C,$08,$00,$00,$0C,$08,$00,$01,$08,$0C,$01,$00	; $023538 data
	dc.b $0C,$08,$02,$01,$0C,$08,$03,$01,$0C,$08,$02,$01,$0C,$08,$03,$01	; $023548 data
Obj_2PRetractingSpring:
	jsr	(Create_New_Sprite3_01B458).l	; $023558
	bne.w	loc_02362E	; $02355E
	move.l	#loc_0238F0,(a1)	; $023562
	move.l	#$2396A,$C(a1)	; $023568
	move.w	#$391,$A(a1)	; $023570
	cmpi.b	#$12,(CURRENT_ZONE).w	; $023576
	bne.s	loc_023586	; $02357C
	move.l	#$23972,$C(a1)	; $02357E
loc_023586:
	move.b	$2C(a0),d0	; $023586
	move.b	d0,$2C(a1)	; $02358A
	lsr.b	#2,d0	; $02358E
	andi.w	#$1C,d0	; $023590
	lea	byte_023538(pc,d0.w),a2	; $023594
	move.b	(a2)+,$7(a1)	; $023598
	move.b	(a2)+,$6(a1)	; $02359C
	move.b	(a2)+,d0	; $0235A0
	move.b	d0,$22(a1)	; $0235A2
	bne.s	loc_0235AE	; $0235A6
	move.l	#loc_02394A,(a1)	; $0235A8
loc_0235AE:
	andi.b	#$F0,$2C(a0)	; $0235AE
	move.b	(a2)+,d1	; $0235B4
	or.b	d1,$2C(a0)	; $0235B6
	move.w	$10(a0),$10(a1)	; $0235BA
	move.w	$14(a0),$14(a1)	; $0235C0
	moveq	#$0,d2	; $0235C6
	moveq	#$0,d3	; $0235C8
	cmpi.b	#$1,d0	; $0235CA
	bne.s	loc_0235E0	; $0235CE
	moveq	#$C,d2	; $0235D0
	btst	#$0,$2A(a0)	; $0235D2
	bne.s	loc_0235DC	; $0235D8
	neg.w	d2	; $0235DA
loc_0235DC:
	add.w	d2,$10(a1)	; $0235DC
loc_0235E0:
	cmpi.b	#$2,d0	; $0235E0
	bne.s	loc_0235EC	; $0235E4
	moveq	#$B,d3	; $0235E6
	add.w	d3,$14(a1)	; $0235E8
loc_0235EC:
	cmpi.b	#$3,d0	; $0235EC
	bne.s	loc_0235F8	; $0235F0
	moveq	#-$B,d3	; $0235F2
	add.w	d3,$14(a1)	; $0235F4
loc_0235F8:
	move.w	d2,$30(a1)	; $0235F8
	move.w	d3,$32(a1)	; $0235FC
	bclr	#$1,$2A(a0)	; $023600
	beq.s	loc_02360E	; $023606
	move.b	#$1,$3C(a0)	; $023608
loc_02360E:
	move.b	$2A(a0),$2A(a1)	; $02360E
	move.b	$4(a0),$4(a1)	; $023614
	ori.b	#$4,$4(a1)	; $02361A
	move.w	#$200,$8(a1)	; $023620
	move.w	a0,$3E(a1)	; $023626
	move.w	a1,$3E(a0)	; $02362A
loc_02362E:
	bsr.w	sub_0227B8	; $02362E
loc_023632:
	move.b	$2C(a0),d0	; $023632
	lsr.w	#3,d0	; $023636
	andi.w	#$E,d0	; $023638
	move.w	off_023644(pc,d0.w),d1	; $02363C
	jmp	off_023644(pc,d1.w)	; $023640
off_023644:
	dc.w loc_023654-off_023644	; $023644
	dc.w loc_023670-off_023644	; $023646
	dc.w loc_02368C-off_023644	; $023648
	dc.w loc_0236A8-off_023644	; $02364A
	dc.w loc_0236C4-off_023644	; $02364C
	dc.w loc_0236E0-off_023644	; $02364E
	dc.w loc_0236C4-off_023644	; $023650
	dc.w loc_0236E0-off_023644	; $023652
loc_023654:
	move.l	#loc_02365A,(a0)	; $023654
loc_02365A:
	bsr.w	sub_0236FC	; $02365A
	moveq	#$0,d0	; $02365E
	move.b	$36(a0),d0	; $023660
	add.w	$34(a0),d0	; $023664
	move.w	d0,$14(a0)	; $023668
	bra.w	Obj_2PSpring_Up	; $02366C
loc_023670:
	move.l	#loc_023676,(a0)	; $023670
loc_023676:
	bsr.w	sub_0236FC	; $023676
	moveq	#$0,d0	; $02367A
	move.b	$36(a0),d0	; $02367C
	add.w	$32(a0),d0	; $023680
	move.w	d0,$10(a0)	; $023684
	bra.w	Obj_2PSpring_Horizontal	; $023688
loc_02368C:
	move.l	#loc_023692,(a0)	; $02368C
loc_023692:
	bsr.w	sub_0236FC	; $023692
	moveq	#$0,d0	; $023696
	move.b	$36(a0),d0	; $023698
	add.w	$34(a0),d0	; $02369C
	move.w	d0,$14(a0)	; $0236A0
	bra.w	Obj_2PSpring_Down	; $0236A4
loc_0236A8:
	move.l	#loc_0236AE,(a0)	; $0236A8
loc_0236AE:
	bsr.w	sub_0236FC	; $0236AE
	moveq	#$0,d0	; $0236B2
	move.b	$36(a0),d0	; $0236B4
	add.w	$34(a0),d0	; $0236B8
	move.w	d0,$14(a0)	; $0236BC
	bra.w	Obj_2PSpring_Horizontal	; $0236C0
loc_0236C4:
	move.l	#loc_0236CA,(a0)	; $0236C4
loc_0236CA:
	bsr.w	sub_0236FC	; $0236CA
	moveq	#$0,d0	; $0236CE
	move.b	$36(a0),d0	; $0236D0
	add.w	$32(a0),d0	; $0236D4
	move.w	d0,$10(a0)	; $0236D8
	bra.w	Obj_2PSpring_Up	; $0236DC
loc_0236E0:
	move.l	#loc_0236E6,(a0)	; $0236E0
loc_0236E6:
	bsr.w	sub_0236FC	; $0236E6
	moveq	#$0,d0	; $0236EA
	move.b	$36(a0),d0	; $0236EC
	add.w	$32(a0),d0	; $0236F0
	move.w	d0,$10(a0)	; $0236F4
	bra.w	Obj_2PSpring_Down	; $0236F8
sub_0236FC:
	tst.b	$2C(a0)	; $0236FC
	bmi.s	loc_023762	; $023700
	tst.w	$3A(a0)	; $023702
	beq.s	loc_02371E	; $023706
	subq.w	#1,$3A(a0)	; $023708
	bne.s	locret_023760	; $02370C
	tst.b	$4(a0)	; $02370E
	bpl.s	locret_023760	; $023712
	moveq	#$52,d0	; $023714
	jsr	(loc_00160A).l	; $023716
	bra.s	locret_023760	; $02371C
loc_02371E:
	tst.w	$38(a0)	; $02371E
	beq.s	loc_023740	; $023722
	subi.w	#$800,$36(a0)	; $023724
	bcc.s	locret_023760	; $02372A
	move.w	#$0,$36(a0)	; $02372C
	move.w	#$0,$38(a0)	; $023732
	move.w	#$3C,$3A(a0)	; $023738
	bra.s	locret_023760	; $02373E
loc_023740:
	addi.w	#$800,$36(a0)	; $023740
	cmpi.w	#$1800,$36(a0)	; $023746
	bcs.s	locret_023760	; $02374C
	move.w	#$1800,$36(a0)	; $02374E
	move.w	#$1,$38(a0)	; $023754
	move.w	#$3C,$3A(a0)	; $02375A
locret_023760:
	rts	; $023760
loc_023762:
	tst.b	$3C(a0)	; $023762
	beq.w	loc_02382C	; $023766
	tst.w	$3A(a0)	; $02376A
	beq.s	loc_023782	; $02376E
	subq.w	#1,$3A(a0)	; $023770
	bne.w	locret_02382A	; $023774
	move.w	#$0,$38(a0)	; $023778
	bra.w	locret_02382A	; $02377E
loc_023782:
	tst.w	$38(a0)	; $023782
	bne.w	loc_023810	; $023786
	tst.w	$36(a0)	; $02378A
	beq.w	locret_02382A	; $02378E
	subi.w	#$800,$36(a0)	; $023792
	bhi.w	locret_02382A	; $023798
	move.w	#$0,$36(a0)	; $02379C
	move.b	$2C(a0),d0	; $0237A2
	andi.b	#$F0,d0	; $0237A6
	cmpi.b	#$E0,d0	; $0237AA
	bne.s	loc_0237DC	; $0237AE
	addi.w	#$16,$14(a0)	; $0237B0
	bchg	#$1,$2A(a0)	; $0237B6
	bchg	#$1,$4(a0)	; $0237BC
	andi.b	#$F,$2C(a0)	; $0237C2
	ori.b	#$F0,$2C(a0)	; $0237C8
	move.l	#loc_023632,(a0)	; $0237CE
	movea.w	$3E(a0),a1	; $0237D4
	neg.w	$32(a1)	; $0237D8
loc_0237DC:
	cmpi.b	#$F0,d0	; $0237DC
	bne.s	loc_02380E	; $0237E0
	subi.w	#$16,$14(a0)	; $0237E2
	bchg	#$1,$2A(a0)	; $0237E8
	bchg	#$1,$4(a0)	; $0237EE
	andi.b	#$F,$2C(a0)	; $0237F4
	ori.b	#$E0,$2C(a0)	; $0237FA
	move.l	#loc_023632,(a0)	; $023800
	movea.w	$3E(a0),a1	; $023806
	neg.w	$32(a1)	; $02380A
loc_02380E:
	bra.s	locret_02382A	; $02380E
loc_023810:
	addi.w	#$800,$36(a0)	; $023810
	cmpi.w	#$1800,$36(a0)	; $023816
	bcs.s	locret_02382A	; $02381C
	move.w	#$1800,$36(a0)	; $02381E
	move.w	#$B4,$3A(a0)	; $023824
locret_02382A:
	rts	; $02382A
loc_02382C:
	tst.w	$3A(a0)	; $02382C
	beq.s	loc_023844	; $023830
	subq.w	#1,$3A(a0)	; $023832
	bne.w	locret_0238EE	; $023836
	move.w	#$0,$38(a0)	; $02383A
	bra.w	locret_0238EE	; $023840
loc_023844:
	tst.w	$38(a0)	; $023844
	beq.s	loc_023864	; $023848
	subi.w	#$800,$36(a0)	; $02384A
	bcc.w	locret_0238EE	; $023850
	move.w	#$0,$36(a0)	; $023854
	move.w	#$B4,$3A(a0)	; $02385A
	bra.w	locret_0238EE	; $023860
loc_023864:
	cmpi.w	#$1800,$36(a0)	; $023864
	beq.w	locret_0238EE	; $02386A
	addi.w	#$800,$36(a0)	; $02386E
	cmpi.w	#$1800,$36(a0)	; $023874
	bcs.s	locret_0238EE	; $02387A
	move.w	#$1800,$36(a0)	; $02387C
	move.b	$2C(a0),d0	; $023882
	andi.b	#$F0,d0	; $023886
	cmpi.b	#$E0,d0	; $02388A
	bne.s	loc_0238BC	; $02388E
	addi.w	#$16,$14(a0)	; $023890
	bchg	#$1,$2A(a0)	; $023896
	bchg	#$1,$4(a0)	; $02389C
	andi.b	#$F,$2C(a0)	; $0238A2
	ori.b	#$F0,$2C(a0)	; $0238A8
	move.l	#loc_023632,(a0)	; $0238AE
	movea.w	$3E(a0),a1	; $0238B4
	neg.w	$32(a1)	; $0238B8
loc_0238BC:
	cmpi.b	#$F0,d0	; $0238BC
	bne.s	locret_0238EE	; $0238C0
	subi.w	#$16,$14(a0)	; $0238C2
	bchg	#$1,$2A(a0)	; $0238C8
	bchg	#$1,$4(a0)	; $0238CE
	andi.b	#$F,$2C(a0)	; $0238D4
	ori.b	#$E0,$2C(a0)	; $0238DA
	move.l	#loc_023632,(a0)	; $0238E0
	movea.w	$3E(a0),a1	; $0238E6
	neg.w	$32(a1)	; $0238EA
locret_0238EE:
	rts	; $0238EE
loc_0238F0:
	movea.w	$3E(a0),a1	; $0238F0
	move.w	$10(a1),d2	; $0238F4
	move.w	$14(a1),d3	; $0238F8
	add.w	$30(a0),d2	; $0238FC
	add.w	$32(a0),d3	; $023900
	move.w	d2,$10(a0)	; $023904
	move.w	d3,$14(a0)	; $023908
	move.b	$2C(a0),d1	; $02390C
	bpl.s	loc_023926	; $023910
	andi.w	#$F,d1	; $023912
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $023916
	tst.b	$0(a3,d1.w)	; $02391A
	beq.s	loc_023926	; $02391E
	move.w	#$1,$38(a1)	; $023920
loc_023926:
	moveq	#$0,d1	; $023926
	move.b	$7(a0),d1	; $023928
	addi.w	#$7,d1	; $02392C
	moveq	#$0,d2	; $023930
	move.b	$6(a0),d2	; $023932
	move.w	d2,d3	; $023936
	addq.w	#1,d3	; $023938
	move.w	$10(a0),d4	; $02393A
	jsr	(SolidObjectFull).l	; $02393E
	jmp	(Draw_Sprite_01A5CE).l	; $023944
loc_02394A:
	move.b	$2C(a0),d1	; $02394A
	bpl.s	locret_023968	; $02394E
	andi.w	#$F,d1	; $023950
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $023954
	tst.b	$0(a3,d1.w)	; $023958
	beq.s	locret_023968	; $02395C
	movea.w	$3E(a0),a1	; $02395E
	move.w	#$1,$38(a1)	; $023962
locret_023968:
	rts	; $023968
Map_2PRetractingSpring:
	dc.b $00,$10,$00,$12,$00,$1A,$00,$1A	; $02396A data
Map_2PRetractingSpring_2:
	dc.b $00,$08,$00,$1A,$00,$12,$00,$12	; $023972 data
word_02397A:
	dc.b $00,$00	; $02397A data
word_02397C:
	dc.b $00,$01,$F4,$06,$08,$2F,$FF,$F8	; $02397C data
word_023984:
	dc.b $00,$01,$F8,$09,$60,$0D,$FF,$F4	; $023984 data
word_02398C:
	dc.b $00,$01,$F4,$0A,$47,$74,$FF,$F0	; $02398C data
byte_023994:
	dc.b $10,$10,$20,$10,$30,$10,$40,$10,$10,$10,$10,$20,$10,$30,$10,$40	; $023994 data
Obj_Spikes:
	ori.b	#$4,$4(a0)	; $0239A4
	move.w	#$200,$8(a0)	; $0239AA
	move.b	$2C(a0),d0	; $0239B0
	andi.w	#$F0,d0	; $0239B4
	lsr.w	#3,d0	; $0239B8
	tst.w	($FFFFFFD8).w	; $0239BA
	bne.s	loc_023A32	; $0239BE
	lea	byte_023994(pc,d0.w),a1	; $0239C0
	move.b	(a1)+,$7(a0)	; $0239C4
	move.b	(a1)+,$6(a0)	; $0239C8
	move.l	#loc_023A8E,(a0)	; $0239CC
	move.l	#$23DEE,$C(a0)	; $0239D2
	move.w	#$49C,$A(a0)	; $0239DA
	lsr.w	#1,d0	; $0239E0
	move.b	d0,$22(a0)	; $0239E2
	cmpi.b	#$4,d0	; $0239E6
	bcs.s	loc_0239F8	; $0239EA
	move.l	#loc_023AE0,(a0)	; $0239EC
	move.w	#$494,$A(a0)	; $0239F2
loc_0239F8:
	btst	#$1,$2A(a0)	; $0239F8
	beq.s	loc_023A06	; $0239FE
	move.l	#loc_023B3C,(a0)	; $023A00
loc_023A06:
	move.w	$10(a0),$30(a0)	; $023A06
	move.w	$14(a0),$32(a0)	; $023A0C
	move.b	$2C(a0),d0	; $023A12
	andi.b	#$F,d0	; $023A16
	add.b	d0,d0	; $023A1A
	move.b	d0,$2C(a0)	; $023A1C
	rts	; $023A20
byte_023A22:
	dc.b $0C,$0C,$18,$0C,$24,$0C,$30,$0C,$0C,$0C,$0C,$18,$0C,$24,$0C,$30	; $023A22 data
loc_023A32:
	lea	byte_023A22(pc,d0.w),a1	; $023A32
	move.b	(a1)+,$7(a0)	; $023A36
	move.b	(a1)+,$6(a0)	; $023A3A
	move.l	#loc_023B8C,(a0)	; $023A3E
	move.l	#$23EFE,$C(a0)	; $023A44
	move.w	#$391,$A(a0)	; $023A4C
	lsr.w	#1,d0	; $023A52
	move.b	d0,$22(a0)	; $023A54
	cmpi.b	#$4,d0	; $023A58
	bcs.s	loc_023A64	; $023A5C
	move.l	#loc_023BDA,(a0)	; $023A5E
loc_023A64:
	btst	#$1,$2A(a0)	; $023A64
	beq.s	loc_023A72	; $023A6A
	move.l	#loc_023C32,(a0)	; $023A6C
loc_023A72:
	move.w	$10(a0),$30(a0)	; $023A72
	move.w	$14(a0),$32(a0)	; $023A78
	move.b	$2C(a0),d0	; $023A7E
	andi.b	#$F,d0	; $023A82
	add.b	d0,d0	; $023A86
	move.b	d0,$2C(a0)	; $023A88
	rts	; $023A8C
loc_023A8E:
	bsr.w	sub_023CB4	; $023A8E
	moveq	#$0,d1	; $023A92
	move.b	$7(a0),d1	; $023A94
	addi.w	#$B,d1	; $023A98
	moveq	#$0,d2	; $023A9C
	move.b	$6(a0),d2	; $023A9E
	move.w	d2,d3	; $023AA2
	addq.w	#1,d3	; $023AA4
	move.w	$10(a0),d4	; $023AA6
	bsr.w	SolidObjectFull	; $023AAA
	move.b	$2A(a0),d6	; $023AAE
	andi.b	#$18,d6	; $023AB2
	beq.s	loc_023AD6	; $023AB6
	move.b	d6,d0	; $023AB8
	andi.b	#$8,d0	; $023ABA
	beq.s	loc_023AC8	; $023ABE
	lea	(PLAYER_1).w,a1	; $023AC0
	bsr.w	sub_023C7E	; $023AC4
loc_023AC8:
	andi.b	#$10,d6	; $023AC8
	beq.s	loc_023AD6	; $023ACC
	lea	(PLAYER_2).w,a1	; $023ACE
	bsr.w	sub_023C7E	; $023AD2
loc_023AD6:
	move.w	$30(a0),d0	; $023AD6
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $023ADA
loc_023AE0:
	bsr.w	sub_023CB4	; $023AE0
	moveq	#$0,d1	; $023AE4
	move.b	$7(a0),d1	; $023AE6
	addi.w	#$B,d1	; $023AEA
	moveq	#$0,d2	; $023AEE
	move.b	$6(a0),d2	; $023AF0
	move.w	d2,d3	; $023AF4
	addq.w	#1,d3	; $023AF6
	move.w	$10(a0),d4	; $023AF8
	bsr.w	SolidObjectFull	; $023AFC
	swap	d6	; $023B00
	andi.w	#$3,d6	; $023B02
	beq.s	loc_023B32	; $023B06
	move.b	d6,d0	; $023B08
	andi.b	#$1,d0	; $023B0A
	beq.s	loc_023B1E	; $023B0E
	lea	(PLAYER_1).w,a1	; $023B10
	bsr.w	sub_023C7E	; $023B14
	bclr	#$5,$2A(a0)	; $023B18
loc_023B1E:
	andi.b	#$2,d6	; $023B1E
	beq.s	loc_023B32	; $023B22
	lea	(PLAYER_2).w,a1	; $023B24
	bsr.w	sub_023C7E	; $023B28
	bclr	#$6,$2A(a0)	; $023B2C
loc_023B32:
	move.w	$30(a0),d0	; $023B32
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $023B36
loc_023B3C:
	bsr.w	sub_023CB4	; $023B3C
	moveq	#$0,d1	; $023B40
	move.b	$7(a0),d1	; $023B42
	addi.w	#$B,d1	; $023B46
	moveq	#$0,d2	; $023B4A
	move.b	$6(a0),d2	; $023B4C
	move.w	d2,d3	; $023B50
	addq.w	#1,d3	; $023B52
	move.w	$10(a0),d4	; $023B54
	bsr.w	SolidObjectFull	; $023B58
	swap	d6	; $023B5C
	andi.w	#$C,d6	; $023B5E
	beq.s	loc_023B82	; $023B62
	move.b	d6,d0	; $023B64
	andi.b	#$4,d0	; $023B66
	beq.s	loc_023B74	; $023B6A
	lea	(PLAYER_1).w,a1	; $023B6C
	bsr.w	sub_023C7E	; $023B70
loc_023B74:
	andi.b	#$8,d6	; $023B74
	beq.s	loc_023B82	; $023B78
	lea	(PLAYER_2).w,a1	; $023B7A
	bsr.w	sub_023C7E	; $023B7E
loc_023B82:
	move.w	$30(a0),d0	; $023B82
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $023B86
loc_023B8C:
	bsr.w	sub_023D52	; $023B8C
	moveq	#$0,d1	; $023B90
	move.b	$7(a0),d1	; $023B92
	addi.w	#$7,d1	; $023B96
	moveq	#$0,d2	; $023B9A
	move.b	$6(a0),d2	; $023B9C
	move.w	d2,d3	; $023BA0
	addq.w	#1,d3	; $023BA2
	move.w	$10(a0),d4	; $023BA4
	bsr.w	SolidObjectFull	; $023BA8
	move.b	$2A(a0),d6	; $023BAC
	andi.b	#$18,d6	; $023BB0
	beq.s	loc_023BD4	; $023BB4
	move.b	d6,d0	; $023BB6
	andi.b	#$8,d0	; $023BB8
	beq.s	loc_023BC6	; $023BBC
	lea	(PLAYER_1).w,a1	; $023BBE
	bsr.w	sub_023C7E	; $023BC2
loc_023BC6:
	andi.b	#$10,d6	; $023BC6
	beq.s	loc_023BD4	; $023BCA
	lea	(PLAYER_2).w,a1	; $023BCC
	bsr.w	sub_023C7E	; $023BD0
loc_023BD4:
	jmp	(Draw_Sprite_01A5CE).l	; $023BD4
loc_023BDA:
	bsr.w	sub_023D52	; $023BDA
	moveq	#$0,d1	; $023BDE
	move.b	$7(a0),d1	; $023BE0
	addi.w	#$7,d1	; $023BE4
	moveq	#$0,d2	; $023BE8
	move.b	$6(a0),d2	; $023BEA
	move.w	d2,d3	; $023BEE
	addq.w	#1,d3	; $023BF0
	move.w	$10(a0),d4	; $023BF2
	bsr.w	SolidObjectFull	; $023BF6
	swap	d6	; $023BFA
	andi.w	#$3,d6	; $023BFC
	beq.s	loc_023C2C	; $023C00
	move.b	d6,d0	; $023C02
	andi.b	#$1,d0	; $023C04
	beq.s	loc_023C18	; $023C08
	lea	(PLAYER_1).w,a1	; $023C0A
	bsr.w	sub_023C7E	; $023C0E
	bclr	#$5,$2A(a0)	; $023C12
loc_023C18:
	andi.b	#$2,d6	; $023C18
	beq.s	loc_023C2C	; $023C1C
	lea	(PLAYER_2).w,a1	; $023C1E
	bsr.w	sub_023C7E	; $023C22
	bclr	#$6,$2A(a0)	; $023C26
loc_023C2C:
	jmp	(Draw_Sprite_01A5CE).l	; $023C2C
loc_023C32:
	bsr.w	sub_023D52	; $023C32
	moveq	#$0,d1	; $023C36
	move.b	$7(a0),d1	; $023C38
	addi.w	#$7,d1	; $023C3C
	moveq	#$0,d2	; $023C40
	move.b	$6(a0),d2	; $023C42
	move.w	d2,d3	; $023C46
	addq.w	#1,d3	; $023C48
	move.w	$10(a0),d4	; $023C4A
	bsr.w	SolidObjectFull	; $023C4E
	swap	d6	; $023C52
	andi.w	#$C,d6	; $023C54
	beq.s	loc_023C78	; $023C58
	move.b	d6,d0	; $023C5A
	andi.b	#$4,d0	; $023C5C
	beq.s	loc_023C6A	; $023C60
	lea	(PLAYER_1).w,a1	; $023C62
	bsr.w	sub_023C7E	; $023C66
loc_023C6A:
	andi.b	#$8,d6	; $023C6A
	beq.s	loc_023C78	; $023C6E
	lea	(PLAYER_2).w,a1	; $023C70
	bsr.w	sub_023C7E	; $023C74
loc_023C78:
	jmp	(Draw_Sprite_01A5CE).l	; $023C78
sub_023C7E:
	btst	#$1,$2B(a1)	; $023C7E
	bne.s	locret_023CB2	; $023C84
	tst.b	$34(a1)	; $023C86
	bne.s	locret_023CB2	; $023C8A
	cmpi.b	#$4,$5(a1)	; $023C8C
	bcc.s	locret_023CB2	; $023C92
	move.l	$14(a1),d3	; $023C94
	move.w	$1A(a1),d0	; $023C98
	ext.l	d0	; $023C9C
	asl.l	#8,d0	; $023C9E
	sub.l	d0,d3	; $023CA0
	move.l	d3,$14(a1)	; $023CA2
	movea.l	a0,a2	; $023CA6
	movea.l	a1,a0	; $023CA8
	jsr	(HurtCharacter).l	; $023CAA
	movea.l	a2,a0	; $023CB0
locret_023CB2:
	rts	; $023CB2
sub_023CB4:
	moveq	#$0,d0	; $023CB4
	move.b	$2C(a0),d0	; $023CB6
	move.w	off_023CC2(pc,d0.w),d1	; $023CBA
	jmp	off_023CC2(pc,d1.w)	; $023CBE
off_023CC2:
	dc.w locret_023CC8-off_023CC2	; $023CC2
	dc.w loc_023CCA-off_023CC2	; $023CC4
	dc.w loc_023CDE-off_023CC2	; $023CC6
locret_023CC8:
	rts	; $023CC8
loc_023CCA:
	bsr.w	sub_023CF2	; $023CCA
	moveq	#$0,d0	; $023CCE
	move.b	$34(a0),d0	; $023CD0
	add.w	$32(a0),d0	; $023CD4
	move.w	d0,$14(a0)	; $023CD8
	rts	; $023CDC
loc_023CDE:
	bsr.w	sub_023CF2	; $023CDE
	moveq	#$0,d0	; $023CE2
	move.b	$34(a0),d0	; $023CE4
	add.w	$30(a0),d0	; $023CE8
	move.w	d0,$10(a0)	; $023CEC
	rts	; $023CF0
sub_023CF2:
	tst.w	$38(a0)	; $023CF2
	beq.s	loc_023D0E	; $023CF6
	subq.w	#1,$38(a0)	; $023CF8
	bne.s	locret_023D50	; $023CFC
	tst.b	$4(a0)	; $023CFE
	bpl.s	locret_023D50	; $023D02
	moveq	#$52,d0	; $023D04
	jsr	(loc_00160A).l	; $023D06
	bra.s	locret_023D50	; $023D0C
loc_023D0E:
	tst.w	$36(a0)	; $023D0E
	beq.s	loc_023D30	; $023D12
	subi.w	#$800,$34(a0)	; $023D14
	bcc.s	locret_023D50	; $023D1A
	move.w	#$0,$34(a0)	; $023D1C
	move.w	#$0,$36(a0)	; $023D22
	move.w	#$3C,$38(a0)	; $023D28
	bra.s	locret_023D50	; $023D2E
loc_023D30:
	addi.w	#$800,$34(a0)	; $023D30
	cmpi.w	#$2000,$34(a0)	; $023D36
	bcs.s	locret_023D50	; $023D3C
	move.w	#$2000,$34(a0)	; $023D3E
	move.w	#$1,$36(a0)	; $023D44
	move.w	#$3C,$38(a0)	; $023D4A
locret_023D50:
	rts	; $023D50
sub_023D52:
	moveq	#$0,d0	; $023D52
	move.b	$2C(a0),d0	; $023D54
	move.w	off_023D60(pc,d0.w),d1	; $023D58
	jmp	off_023D60(pc,d1.w)	; $023D5C
off_023D60:
	dc.b $FF,$68,$00,$06,$00,$1A	; $023D60 data
loc_023D66:
	bsr.w	sub_023D8E	; $023D66
	moveq	#$0,d0	; $023D6A
	move.b	$34(a0),d0	; $023D6C
	add.w	$32(a0),d0	; $023D70
	move.w	d0,$14(a0)	; $023D74
	rts	; $023D78
loc_023D7A:
	bsr.w	sub_023D8E	; $023D7A
	moveq	#$0,d0	; $023D7E
	move.b	$34(a0),d0	; $023D80
	add.w	$30(a0),d0	; $023D84
	move.w	d0,$10(a0)	; $023D88
	rts	; $023D8C
sub_023D8E:
	tst.w	$38(a0)	; $023D8E
	beq.s	loc_023DAA	; $023D92
	subq.w	#1,$38(a0)	; $023D94
	bne.s	locret_023DEC	; $023D98
	tst.b	$4(a0)	; $023D9A
	bpl.s	locret_023DEC	; $023D9E
	moveq	#$52,d0	; $023DA0
	jsr	(loc_00160A).l	; $023DA2
	bra.s	locret_023DEC	; $023DA8
loc_023DAA:
	tst.w	$36(a0)	; $023DAA
	beq.s	loc_023DCC	; $023DAE
	subi.w	#$800,$34(a0)	; $023DB0
	bcc.s	locret_023DEC	; $023DB6
	move.w	#$0,$34(a0)	; $023DB8
	move.w	#$0,$36(a0)	; $023DBE
	move.w	#$3C,$38(a0)	; $023DC4
	bra.s	locret_023DEC	; $023DCA
loc_023DCC:
	addi.w	#$800,$34(a0)	; $023DCC
	cmpi.w	#$1800,$34(a0)	; $023DD2
	bcs.s	locret_023DEC	; $023DD8
	move.w	#$1800,$34(a0)	; $023DDA
	move.w	#$1,$36(a0)	; $023DE0
	move.w	#$3C,$38(a0)	; $023DE6
locret_023DEC:
	rts	; $023DEC
Map_Spikes:
	dc.b $00,$10,$00,$1E,$00,$38,$00,$5E,$00,$90,$00,$9E,$00,$B8,$00,$DE	; $023DEE data
word_023DFE:
	dc.b $00,$02,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$00,$00,$00,$00	; $023DFE data
word_023E0C:
	dc.b $00,$04,$F0,$07,$00,$00,$FF,$E0,$F0,$07,$00,$00,$FF,$F0,$F0,$07	; $023E0C data
	dc.b $00,$00,$00,$00,$F0,$07,$00,$00,$00,$10	; $023E1C data
word_023E26:
	dc.b $00,$06,$F0,$07,$00,$00,$FF,$D0,$F0,$07,$00,$00,$FF,$E0,$F0,$07	; $023E26 data
	dc.b $00,$00,$FF,$F0,$F0,$07,$00,$00,$00,$00,$F0,$07,$00,$00,$00,$10	; $023E36 data
	dc.b $F0,$07,$00,$00,$00,$20	; $023E46 data
word_023E4C:
	dc.b $00,$08,$F0,$07,$00,$00,$FF,$C0,$F0,$07,$00,$00,$FF,$D0,$F0,$07	; $023E4C data
	dc.b $00,$00,$FF,$E0,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$00,$00,$00,$00	; $023E5C data
	dc.b $F0,$07,$00,$00,$00,$10,$F0,$07,$00,$00,$00,$20,$F0,$07,$00,$00	; $023E6C data
	dc.b $00,$30	; $023E7C data
word_023E7E:
	dc.b $00,$02,$F0,$0D,$08,$00,$FF,$F0,$00,$0D,$08,$00,$FF,$F0	; $023E7E data
word_023E8C:
	dc.b $00,$04,$E0,$0D,$08,$00,$FF,$F0,$F0,$0D,$08,$00,$FF,$F0,$00,$0D	; $023E8C data
	dc.b $08,$00,$FF,$F0,$10,$0D,$08,$00,$FF,$F0	; $023E9C data
word_023EA6:
	dc.b $00,$06,$D0,$0D,$08,$00,$FF,$F0,$E0,$0D,$08,$00,$FF,$F0,$F0,$0D	; $023EA6 data
	dc.b $08,$00,$FF,$F0,$00,$0D,$08,$00,$FF,$F0,$10,$0D,$08,$00,$FF,$F0	; $023EB6 data
	dc.b $20,$0D,$08,$00,$FF,$F0	; $023EC6 data
word_023ECC:
	dc.b $00,$08,$C0,$0D,$08,$00,$FF,$F0,$D0,$0D,$08,$00,$FF,$F0,$E0,$0D	; $023ECC data
	dc.b $08,$00,$FF,$F0,$F0,$0D,$08,$00,$FF,$F0,$00,$0D,$08,$00,$FF,$F0	; $023EDC data
	dc.b $10,$0D,$08,$00,$FF,$F0,$20,$0D,$08,$00,$FF,$F0,$30,$0D,$08,$00	; $023EEC data
	dc.b $FF,$F0	; $023EFC data
Map_2PSpikes:
	dc.b $00,$10,$00,$18,$00,$26,$00,$3A,$00,$54,$00,$5C,$00,$6A,$00,$7E	; $023EFE data
word_023F0E:
	dc.b $00,$01,$F4,$0A,$00,$13,$FF,$F4	; $023F0E data
word_023F16:
	dc.b $00,$02,$F4,$0A,$00,$13,$FF,$E8,$F4,$0A,$00,$13,$00,$00	; $023F16 data
word_023F24:
	dc.b $00,$03,$F4,$0A,$00,$13,$FF,$DC,$F4,$0A,$00,$13,$FF,$F4,$F4,$0A	; $023F24 data
	dc.b $00,$13,$00,$0C	; $023F34 data
word_023F38:
	dc.b $00,$04,$F4,$0A,$00,$13,$FF,$D0,$F4,$0A,$00,$13,$FF,$E8,$F4,$0A	; $023F38 data
	dc.b $00,$13,$00,$00,$F4,$0A,$00,$13,$00,$18	; $023F48 data
word_023F52:
	dc.b $00,$01,$F4,$0A,$00,$13,$FF,$F4	; $023F52 data
word_023F5A:
	dc.b $00,$02,$E8,$0A,$00,$13,$FF,$F4,$00,$0A,$00,$13,$FF,$F4	; $023F5A data
word_023F68:
	dc.b $00,$03,$DC,$0A,$00,$13,$FF,$F4,$F4,$0A,$00,$13,$FF,$F4,$0C,$0A	; $023F68 data
	dc.b $00,$13,$FF,$F4	; $023F78 data
word_023F7C:
	dc.b $00,$04,$D0,$0A,$00,$13,$FF,$F4,$E8,$0A,$00,$13,$FF,$F4,$00,$0A	; $023F7C data
	dc.b $00,$13,$FF,$F4,$18,$0A,$00,$13,$FF,$F4	; $023F8C data
Init_ArtScaling:
	moveq	#$0,d1	; $023F96
	move.w	d1,($FFFFF740).w	; $023F98
	movea.w	d1,a0	; $023F9C
	movea.w	d1,a1	; $023F9E
	movea.w	d1,a2	; $023FA0
	movea.w	d1,a3	; $023FA2
	movea.w	d1,a4	; $023FA4
	movea.w	d1,a5	; $023FA6
	lea	(H_SCROLL_BUFFER).w,a6	; $023FA8
	move.w	#$F,d1	; $023FAC
loc_023FB0:
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FB0
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FB4
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FB8
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FBC
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FC0
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FC4
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FC8
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FCC
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FD0
	movem.l	a0/a1/a2/a3/a4/a5,-(a6)	; $023FD4
	movem.l	a0/a1/a2/a3,-(a6)	; $023FD8
	dbf	d1,loc_023FB0	; $023FDC
	rts	; $023FE0
word_023FE2:
	dc.b $01,$00,$00,$FC,$00,$90,$00,$90,$00,$40,$00,$40,$00,$40,$00,$3C	; $023FE2 data
	dc.b $00,$3C,$00,$3C,$00,$3C,$00,$3C,$00,$10,$00,$10,$00,$10	; $023FF2 data

 if * <> $24000
  fatal "Section size changed: General/Objects/Objects_022000.asm"
 endif
