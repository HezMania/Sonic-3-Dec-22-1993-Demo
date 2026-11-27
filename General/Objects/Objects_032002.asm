; ROM $032002-$034002 (end exclusive)
 if * <> $32002
  fatal "Section start moved: General/Objects/Objects_032002.asm"
 endif

	addi.w	#$8,$1A(a0)	; $032002
	tst.w	$1A(a0)	; $032008
	bmi.s	locret_03201A	; $03200C
	move.w	#$0,$1A(a0)	; $03200E
	move.w	#$200,$20(a0)	; $032014
locret_03201A:
	rts	; $03201A
loc_03201C:
	move.b	$2A(a0),d0	; $03201C
	andi.b	#$18,d0	; $032020
	beq.s	loc_032056	; $032024
	jsr	(MoveSprite2_01A5A4).l	; $032026
	cmpi.w	#$200,$1A(a0)	; $03202C
	bge.s	loc_03203A	; $032032
	addi.w	#$18,$1A(a0)	; $032034
loc_03203A:
	jsr	(ObjCheckFloorDist).l	; $03203A
	tst.w	d1	; $032040
	bpl.s	locret_032054	; $032042
	add.w	d1,$14(a0)	; $032044
	move.l	#loc_031FA2,(a0)	; $032048
	move.w	#$200,$20(a0)	; $03204E
locret_032054:
	rts	; $032054
loc_032056:
	neg.w	$1A(a0)	; $032056
	subi.w	#$80,$1A(a0)	; $03205A
	move.b	#$0,$30(a0)	; $032060
	moveq	#$75,d0	; $032066
	jmp	(loc_00160A).l	; $032068
Map_CNZRisingPlatform:
	dc.b $00,$06,$00,$20,$00,$3A	; $03206E data
Frame_230CE2:
	dc.b $00,$04,$F0,$06,$00,$00,$FF,$D0,$F0,$0E,$00,$06,$FF,$E0,$F0,$0E	; $032074 data
	dc.b $00,$06,$00,$00,$F0,$06,$08,$00,$00,$20	; $032084 data
Frame_230CFC:
	dc.b $00,$04,$F0,$07,$00,$12,$FF,$D0,$F0,$0F,$00,$1A,$FF,$E0,$F0,$0F	; $03208E data
	dc.b $00,$1A,$00,$00,$F0,$07,$08,$12,$00,$20	; $03209E data
Frame_230D16:
	dc.b $00,$04,$F0,$07,$00,$12,$FF,$D0,$F0,$0F,$08,$1A,$FF,$E0,$F0,$0F	; $0320A8 data
	dc.b $08,$1A,$00,$00,$F0,$07,$08,$12,$00,$20	; $0320B8 data
Obj_CNZTrapDoor:
	move.l	#$3215E,$C(a0)	; $0320C2
	move.w	#$43F0,$A(a0)	; $0320CA
	ori.b	#$4,$4(a0)	; $0320D0
	move.w	#$80,$8(a0)	; $0320D6
	move.b	#$20,$7(a0)	; $0320DC
	move.b	#$8,$6(a0)	; $0320E2
	move.l	#loc_0320EE,(a0)	; $0320E8
loc_0320EE:
	lea	(PLAYER_1).w,a1	; $0320EE
	bsr.s	sub_03211E	; $0320F2
	lea	(PLAYER_2).w,a1	; $0320F4
	bsr.s	sub_03211E	; $0320F8
	move.w	#$20,d1	; $0320FA
	move.w	#$9,d3	; $0320FE
	move.w	$10(a0),d4	; $032102
	jsr	(SolidObjectTop).l	; $032106
	lea	(Ani_CNZTrapDoor).l,a1	; $03210C
	jsr	(Animate_Sprite_01A5E4).l	; $032112
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $032118
sub_03211E:
	move.w	$10(a0),d0	; $03211E
	sub.w	$10(a1),d0	; $032122
	addi.w	#$20,d0	; $032126
	cmpi.w	#$40,d0	; $03212A
	bcc.s	locret_032150	; $03212E
	move.w	$14(a0),d0	; $032130
	sub.w	$14(a1),d0	; $032134
	addi.w	#$20,d0	; $032138
	cmpi.w	#$20,d0	; $03213C
	bcc.s	locret_032150	; $032140
	move.b	#$1,$20(a0)	; $032142
	moveq	#$76,d0	; $032148
	jsr	(loc_00160A).l	; $03214A
locret_032150:
	rts	; $032150
Ani_CNZTrapDoor:
	dc.b $00,$04,$00,$07	; $032152 data
byte_032156:
	dc.b $7F,$00,$FF	; $032156 data
byte_032159:
	dc.b $05,$01,$02,$FD,$00	; $032159 data
Map_CNZTrapDoor:
	dc.b $00,$06,$00,$14,$00,$22	; $03215E data
Frame_230DD2:
	dc.b $00,$02,$F6,$0C,$00,$00,$FF,$E0,$F6,$0C,$08,$00,$00,$00	; $032164 data
Frame_230DE0:
	dc.b $00,$02,$EE,$0D,$00,$04,$FF,$E0,$EE,$0D,$08,$04,$00,$00	; $032172 data
Frame_230DEE:
	dc.b $00,$02,$EE,$0D,$00,$0C,$FF,$E0,$EE,$0D,$08,$0C,$00,$00	; $032180 data
Obj_CNZLightBulb:
	move.l	#$321E4,$C(a0)	; $03218E
	move.w	#$4404,$A(a0)	; $032196
	ori.b	#$4,$4(a0)	; $03219C
	move.w	#$280,$8(a0)	; $0321A2
	move.b	#$10,$7(a0)	; $0321A8
	move.b	#$10,$6(a0)	; $0321AE
	tst.b	(WATER_FLAG).w	; $0321B4
	bne.s	loc_0321C2	; $0321B8
	move.l	#loc_0321DE,(a0)	; $0321BA
	bra.s	loc_0321DE	; $0321C0
loc_0321C2:
	move.l	#loc_0321C8,(a0)	; $0321C2
loc_0321C8:
	move.w	(WATER_LEVEL).w,d0	; $0321C8
	cmp.w	$14(a0),d0	; $0321CC
	bcc.s	loc_0321DE	; $0321D0
	move.b	#$1,$22(a0)	; $0321D2
	move.l	#loc_0321DE,(a0)	; $0321D8
loc_0321DE:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0321DE
Map_CNZLightBulb:
	dc.b $00,$04,$00,$1E	; $0321E4 data
Frame_230E56:
	dc.b $00,$04,$E8,$07,$00,$00,$FF,$F0,$E8,$07,$08,$00,$00,$00,$08,$05	; $0321E8 data
	dc.b $00,$08,$FF,$F0,$08,$05,$08,$08,$00,$00	; $0321F8 data
Frame_230E70:
	dc.b $00,$02,$00,$06,$00,$0C,$FF,$F0,$00,$06,$08,$0C,$00,$00	; $032202 data
Obj_CNZHoverFan:
	move.l	#$323A2,$C(a0)	; $032210
	move.w	#$43E8,$A(a0)	; $032218
	ori.b	#$4,$4(a0)	; $03221E
	move.w	#$280,$8(a0)	; $032224
	move.b	#$10,$7(a0)	; $03222A
	move.b	#$10,$6(a0)	; $032230
	move.w	$10(a0),$30(a0)	; $032236
	move.b	$2C(a0),d0	; $03223C
	move.b	d0,d1	; $032240
	andi.w	#$F,d0	; $032242
	addq.w	#4,d0	; $032246
	lsl.w	#4,d0	; $032248
	move.w	d0,$36(a0)	; $03224A
	addi.w	#$30,d0	; $03224E
	move.w	d0,$38(a0)	; $032252
	andi.w	#$70,d1	; $032256
	addi.w	#$18,d1	; $03225A
	move.w	d1,$32(a0)	; $03225E
	add.w	d1,d1	; $032262
	move.w	d1,$34(a0)	; $032264
	move.b	$2C(a0),d0	; $032268
	bmi.s	loc_032278	; $03226C
	move.l	#loc_0322E8,(a0)	; $03226E
	bra.w	loc_0322E8	; $032274
loc_032278:
	andi.w	#$70,d0	; $032278
	move.w	d0,d1	; $03227C
	lsr.w	#4,d0	; $03227E
	move.b	d0,$22(a0)	; $032280
	addi.b	#$10,d1	; $032284
	move.b	d1,$7(a0)	; $032288
	btst	#$0,$2A(a0)	; $03228C
	bne.s	loc_03229E	; $032292
	move.l	#loc_0322B6,(a0)	; $032294
	bra.w	loc_0322B6	; $03229A
loc_03229E:
	move.l	#loc_0322A4,(a0)	; $03229E
loc_0322A4:
	moveq	#$0,d0	; $0322A4
	move.b	($FFFFFE7C).w,d0	; $0322A6
	subi.w	#$30,d0	; $0322AA
	add.w	$30(a0),d0	; $0322AE
	move.w	d0,$10(a0)	; $0322B2
loc_0322B6:
	moveq	#$0,d6	; $0322B6
	lea	(PLAYER_1).w,a1	; $0322B8
	bsr.w	sub_032316	; $0322BC
	lea	(PLAYER_2).w,a1	; $0322C0
	bsr.w	sub_032316	; $0322C4
	tst.w	d6	; $0322C8
	beq.s	loc_0322DE	; $0322CA
	move.b	($FFFFFE05).w,d0	; $0322CC
	andi.b	#$1F,d0	; $0322D0
	bne.s	loc_0322DE	; $0322D4
	moveq	#$72,d0	; $0322D6
	jsr	(loc_00160A).l	; $0322D8
loc_0322DE:
	move.w	$30(a0),d0	; $0322DE
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $0322E2
loc_0322E8:
	moveq	#$0,d6	; $0322E8
	lea	(PLAYER_1).w,a1	; $0322EA
	bsr.w	sub_032316	; $0322EE
	lea	(PLAYER_2).w,a1	; $0322F2
	bsr.w	sub_032316	; $0322F6
	tst.w	d6	; $0322FA
	beq.s	loc_032310	; $0322FC
	move.b	($FFFFFE05).w,d0	; $0322FE
	andi.b	#$1F,d0	; $032302
	bne.s	loc_032310	; $032306
	moveq	#$72,d0	; $032308
	jsr	(loc_00160A).l	; $03230A
loc_032310:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $032310
sub_032316:
	move.w	$10(a1),d0	; $032316
	sub.w	$10(a0),d0	; $03231A
	add.w	$32(a0),d0	; $03231E
	cmp.w	$34(a0),d0	; $032322
	bcc.s	locret_0323A0	; $032326
	moveq	#$0,d1	; $032328
	move.b	($FFFFFE84).w,d1	; $03232A
	add.w	$14(a1),d1	; $03232E
	add.w	$36(a0),d1	; $032332
	sub.w	$14(a0),d1	; $032336
	bcs.s	locret_0323A0	; $03233A
	cmp.w	$38(a0),d1	; $03233C
	bcc.s	locret_0323A0	; $032340
	cmpi.b	#$4,$5(a1)	; $032342
	bcc.w	locret_0323A0	; $032348
	tst.b	$2E(a1)	; $03234C
	bne.s	locret_0323A0	; $032350
	sub.w	$36(a0),d1	; $032352
	bcs.s	loc_03235C	; $032356
	not.w	d1	; $032358
	add.w	d1,d1	; $03235A
loc_03235C:
	add.w	$36(a0),d1	; $03235C
	neg.w	d1	; $032360
	asr.w	#4,d1	; $032362
	add.w	d1,$14(a1)	; $032364
	bset	#$1,$2A(a1)	; $032368
	bclr	#$4,$2A(a1)	; $03236E
	move.w	#$0,$1A(a1)	; $032374
	moveq	#$1,d6	; $03237A
	move.w	#$1,$1C(a1)	; $03237C
	tst.b	$27(a1)	; $032382
	bne.s	locret_0323A0	; $032386
	move.b	#$1,$27(a1)	; $032388
	move.b	#$0,$20(a1)	; $03238E
	move.b	#$7F,$30(a1)	; $032394
	move.b	#$8,$31(a1)	; $03239A
locret_0323A0:
	rts	; $0323A0
Map_CNZHoverFan:
	dc.b $00,$10,$00,$1E,$00,$38,$00,$5E,$00,$5E,$00,$5E,$00,$5E,$00,$5E	; $0323A2 data
Frame_231020:
	dc.b $00,$02,$F0,$0C,$FF,$1C,$FF,$F0,$F8,$0D,$00,$00,$FF,$F0	; $0323B2 data
Frame_23102E:
	dc.b $00,$04,$F0,$0C,$FF,$1C,$FF,$E0,$F8,$0D,$00,$00,$FF,$E0,$F0,$0C	; $0323C0 data
	dc.b $FF,$1C,$00,$00,$F8,$0D,$00,$00,$00,$00	; $0323D0 data
Frame_231048:
	dc.b $00,$06,$F0,$0C,$FF,$1C,$FF,$D0,$F8,$0D,$00,$00,$FF,$D0,$F0,$0C	; $0323DA data
	dc.b $FF,$1C,$FF,$F0,$F8,$0D,$00,$00,$FF,$F0,$F0,$0C,$FF,$1C,$00,$10	; $0323EA data
	dc.b $F8,$0D,$00,$00,$00,$10	; $0323FA data
Frame_23106E:
	dc.b $00,$08,$F0,$0C,$FF,$1C,$FF,$C0,$F8,$0D,$00,$00,$FF,$C0,$F0,$0C	; $032400 data
	dc.b $FF,$1C,$FF,$E0,$F8,$0D,$00,$00,$FF,$E0,$F0,$0C,$FF,$1C,$00,$00	; $032410 data
	dc.b $F8,$0D,$00,$00,$00,$00,$F0,$0C,$FF,$1C,$00,$20,$F8,$0D,$00,$00	; $032420 data
	dc.b $00,$20	; $032430 data
Obj_CNZVacuumTube:
	move.b	$2C(a0),d0	; $032432
	beq.s	loc_032448	; $032436
	add.b	d0,d0	; $032438
	move.b	d0,$34(a0)	; $03243A
	move.l	#loc_0324F6,(a0)	; $03243E
	bra.w	loc_0324F6	; $032444
loc_032448:
	move.l	#loc_03244E,(a0)	; $032448
loc_03244E:
	lea	(PLAYER_1).w,a1	; $03244E
	bsr.w	sub_032464	; $032452
	lea	(PLAYER_2).w,a1	; $032456
	bsr.w	sub_032464	; $03245A
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $03245E
sub_032464:
	move.w	$10(a1),d0	; $032464
	sub.w	$10(a0),d0	; $032468
	btst	#$0,$2A(a0)	; $03246C
	bne.s	loc_032476	; $032472
	neg.w	d0	; $032474
loc_032476:
	addi.w	#$50,d0	; $032476
	cmpi.w	#$A0,d0	; $03247A
	bcc.s	locret_0324F4	; $03247E
	move.w	$14(a1),d1	; $032480
	addi.w	#$20,d1	; $032484
	sub.w	$14(a0),d1	; $032488
	bcs.s	locret_0324F4	; $03248C
	cmpi.w	#$40,d1	; $03248E
	bcc.s	locret_0324F4	; $032492
	cmpi.b	#$4,$5(a1)	; $032494
	bcc.s	locret_0324F4	; $03249A
	tst.b	$2E(a1)	; $03249C
	bne.s	locret_0324F4	; $0324A0
	subi.w	#$50,d0	; $0324A2
	bcc.s	loc_0324C4	; $0324A6
	not.w	d0	; $0324A8
	move.w	#$1000,$1C(a1)	; $0324AA
	btst	#$0,$2A(a0)	; $0324B0
	bne.s	loc_0324BC	; $0324B6
	neg.w	$1C(a1)	; $0324B8
loc_0324BC:
	move.w	$1C(a1),$18(a1)	; $0324BC
	rts	; $0324C2
loc_0324C4:
	add.w	d0,d0	; $0324C4
	addi.w	#$60,d0	; $0324C6
	btst	#$0,$2A(a0)	; $0324CA
	bne.s	loc_0324D4	; $0324D0
	neg.w	d0	; $0324D2
loc_0324D4:
	neg.b	d0	; $0324D4
	asr.w	#4,d0	; $0324D6
	add.w	d0,$10(a1)	; $0324D8
	move.w	$36(a0),d0	; $0324DC
	bne.s	loc_0324EA	; $0324E0
	moveq	#$74,d0	; $0324E2
	jsr	(loc_00160A).l	; $0324E4
loc_0324EA:
	addq.w	#1,$36(a0)	; $0324EA
	andi.w	#$1F,$36(a0)	; $0324EE
locret_0324F4:
	rts	; $0324F4
loc_0324F6:
	lea	$30(a0),a2	; $0324F6
	lea	(PLAYER_1).w,a1	; $0324FA
	bsr.w	sub_032512	; $0324FE
	addq.w	#1,a2	; $032502
	lea	(PLAYER_2).w,a1	; $032504
	bsr.w	sub_032512	; $032508
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $03250C
sub_032512:
	move.b	(a2),d0	; $032512
	bne.w	loc_03259E	; $032514
	move.w	$10(a1),d0	; $032518
	sub.w	$10(a0),d0	; $03251C
	addi.w	#$18,d0	; $032520
	cmpi.w	#$30,d0	; $032524
	bcc.s	locret_03259C	; $032528
	move.w	$14(a1),d1	; $03252A
	sub.w	$14(a0),d1	; $03252E
	addi.w	#$30,d1	; $032532
	cmpi.w	#$50,d1	; $032536
	bcc.s	locret_03259C	; $03253A
	cmpi.b	#$4,$5(a1)	; $03253C
	bcc.s	locret_03259C	; $032542
	tst.b	$2E(a1)	; $032544
	bne.s	locret_03259C	; $032548
	subi.w	#$50,d1	; $03254A
	neg.w	d1	; $03254E
	cmpi.w	#$40,d1	; $032550
	bcs.s	loc_03256C	; $032554
	move.b	#$1,(a2)	; $032556
	move.b	$34(a0),$2(a2)	; $03255A
	move.w	d0,-(a7)	; $032560
	moveq	#$73,d0	; $032562
	jsr	(loc_00160A).l	; $032564
	move.w	(a7)+,d0	; $03256A
loc_03256C:
	asr.w	#2,d1	; $03256C
	cmpi.b	#$1,$38(a1)	; $03256E
	beq.s	loc_032578	; $032574
	asr.w	#1,d1	; $032576
loc_032578:
	sub.w	d1,$14(a1)	; $032578
	moveq	#$1,d2	; $03257C
	cmpi.w	#$18,d0	; $03257E
	beq.s	loc_03258C	; $032582
	bcs.s	loc_032588	; $032584
	neg.w	d2	; $032586
loc_032588:
	add.w	d2,$10(a1)	; $032588
loc_03258C:
	bset	#$1,$2A(a1)	; $03258C
	move.b	#$F,$20(a1)	; $032592
	clr.b	$40(a1)	; $032598
locret_03259C:
	rts	; $03259C
loc_03259E:
	subq.b	#1,d0	; $03259E
	bne.s	locret_0325E2	; $0325A0
	subq.b	#1,$2(a2)	; $0325A2
	beq.s	loc_0325D6	; $0325A6
	subi.w	#$8,$14(a1)	; $0325A8
	moveq	#$1,d2	; $0325AE
	move.w	$10(a1),d0	; $0325B0
	sub.w	$10(a0),d0	; $0325B4
	beq.s	loc_0325C2	; $0325B8
	bcs.s	loc_0325BE	; $0325BA
	neg.w	d2	; $0325BC
loc_0325BE:
	add.w	d2,$10(a1)	; $0325BE
loc_0325C2:
	move.w	#$0,$18(a1)	; $0325C2
	move.w	#$0,$1C(a1)	; $0325C8
	move.w	#$0,$1A(a1)	; $0325CE
	rts	; $0325D4
loc_0325D6:
	move.w	#$F800,$1A(a1)	; $0325D6
	move.b	#$0,(a2)	; $0325DC
	rts	; $0325E0
locret_0325E2:
	rts	; $0325E2
word_0325E4:
	dc.b $04,$E0,$06,$F0,$08,$70,$09,$C0,$0A,$E0,$0C,$00,$0C,$F0,$0D,$E0	; $0325E4 data
Obj_CNZCylinder:
	move.b	$2C(a0),d0	; $0325F4
	move.b	d0,d1	; $0325F8
	lsr.b	#3,d1	; $0325FA
	andi.w	#$E,d1	; $0325FC
	move.w	word_0325E4(pc,d1.w),d1	; $032600
	move.w	d1,$3E(a0)	; $032604
	add.w	d0,d0	; $032608
	andi.w	#$1E,d0	; $03260A
	move.w	d0,$3A(a0)	; $03260E
	move.l	#$32B42,$C(a0)	; $032612
	move.w	#$438E,$A(a0)	; $03261A
	move.b	#$4,$4(a0)	; $032620
	move.w	#$280,$8(a0)	; $032626
	move.b	#$20,$7(a0)	; $03262C
	move.b	#$20,$6(a0)	; $032632
	move.w	$10(a0),$2E(a0)	; $032638
	move.w	$14(a0),$30(a0)	; $03263E
	move.b	$2C(a0),d0	; $032644
	move.b	d0,d1	; $032648
	andi.b	#$F,d0	; $03264A
	subi.b	#$A,d0	; $03264E
	andi.b	#$3,d0	; $032652
	move.b	d0,$44(a0)	; $032656
	andi.w	#$F0,d1	; $03265A
	lsl.w	#2,d1	; $03265E
	btst	#$0,$2A(a0)	; $032660
	beq.s	loc_03266A	; $032666
	neg.w	d1	; $032668
loc_03266A:
	move.w	d1,$46(a0)	; $03266A
	move.l	#loc_032674,(a0)	; $03266E
loc_032674:
	bsr.s	sub_0326CE	; $032674
	lea	$32(a0),a2	; $032676
	lea	(PLAYER_1).w,a1	; $03267A
	moveq	#$3,d6	; $03267E
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $032680
	bsr.w	sub_0329AC	; $032684
	addq.w	#4,a2	; $032688
	lea	(PLAYER_2).w,a1	; $03268A
	moveq	#$4,d6	; $03268E
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $032690
	bsr.w	sub_0329AC	; $032694
	move.w	#$2B,d1	; $032698
	move.w	#$20,d2	; $03269C
	move.w	#$21,d3	; $0326A0
	move.w	$10(a0),d4	; $0326A4
	jsr	(SolidObjectFull).l	; $0326A8
	subq.b	#1,$24(a0)	; $0326AE
	bpl.s	loc_0326C4	; $0326B2
	move.b	#$1,$24(a0)	; $0326B4
	addq.b	#1,$22(a0)	; $0326BA
	andi.b	#$3,$22(a0)	; $0326BE
loc_0326C4:
	move.w	$2E(a0),d0	; $0326C4
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $0326C8
sub_0326CE:
	move.w	$3A(a0),d0	; $0326CE
	move.w	off_0326DA(pc,d0.w),d0	; $0326D2
	jmp	off_0326DA(pc,d0.w)	; $0326D6
off_0326DA:
	dc.w loc_0326F4-off_0326DA	; $0326DA
	dc.w loc_0327DC-off_0326DA	; $0326DC
	dc.w loc_0327FA-off_0326DA	; $0326DE
	dc.w loc_032818-off_0326DA	; $0326E0
	dc.w loc_03283C-off_0326DA	; $0326E2
	dc.w loc_03285A-off_0326DA	; $0326E4
	dc.w loc_032878-off_0326DA	; $0326E6
	dc.w loc_032896-off_0326DA	; $0326E8
	dc.w loc_0328BA-off_0326DA	; $0326EA
	dc.w loc_0328D8-off_0326DA	; $0326EC
	dc.w loc_0328D8-off_0326DA	; $0326EE
	dc.w loc_0328D8-off_0326DA	; $0326F0
	dc.w loc_0328D8-off_0326DA	; $0326F2
loc_0326F4:
	move.w	$3C(a0),d1	; $0326F4
	move.b	$2A(a0),d0	; $0326F8
	andi.b	#$18,d0	; $0326FC
	cmp.w	d1,d0	; $032700
	beq.s	loc_032740	; $032702
	move.w	d0,$3C(a0)	; $032704
	sub.w	d1,d0	; $032708
	bcs.s	loc_032740	; $03270A
	move.w	$1A(a0),d0	; $03270C
	bpl.s	loc_032714	; $032710
	neg.w	d0	; $032712
loc_032714:
	cmpi.w	#$200,d0	; $032714
	bcc.s	loc_032740	; $032718
	move.w	$14(a0),d0	; $03271A
	sub.w	$30(a0),d0	; $03271E
	addi.w	#$40,d0	; $032722
	cmpi.w	#$80,d0	; $032726
	bcc.s	loc_032740	; $03272A
	addi.w	#$400,$1A(a0)	; $03272C
	move.w	$3E(a0),d0	; $032732
	cmp.w	$1A(a0),d0	; $032736
	bgt.s	loc_032740	; $03273A
	move.w	d0,$1A(a0)	; $03273C
loc_032740:
	jsr	(MoveSprite2_01A5A4).l	; $032740
	moveq	#$0,d5	; $032746
	btst	#$3,$2A(a0)	; $032748
	beq.s	loc_032754	; $03274E
	move.b	(CTRL_1_HELD_LOGICAL).w,d5	; $032750
loc_032754:
	btst	#$4,$2A(a0)	; $032754
	beq.s	loc_032760	; $03275A
	or.b	(CTRL_2_HELD_LOGICAL).w,d5	; $03275C
loc_032760:
	move.w	$14(a0),d0	; $032760
	sub.w	$30(a0),d0	; $032764
	beq.s	loc_0327C6	; $032768
	bcc.s	loc_032798	; $03276A
	move.w	$3E(a0),d0	; $03276C
	cmp.w	$1A(a0),d0	; $032770
	ble.s	locret_0327DA	; $032774
	addi.w	#$20,$1A(a0)	; $032776
	tst.w	$1A(a0)	; $03277C
	bmi.s	loc_032790	; $032780
	btst	#$1,d5	; $032782
	beq.s	loc_032796	; $032786
	addi.w	#$20,$1A(a0)	; $032788
	bra.s	loc_032796	; $03278E
loc_032790:
	addi.w	#$10,$1A(a0)	; $032790
loc_032796:
	bra.s	locret_0327DA	; $032796
loc_032798:
	move.w	$3E(a0),d0	; $032798
	neg.w	d0	; $03279C
	cmp.w	$1A(a0),d0	; $03279E
	bge.s	locret_0327DA	; $0327A2
	subi.w	#$20,$1A(a0)	; $0327A4
	tst.w	$1A(a0)	; $0327AA
	bpl.s	loc_0327BE	; $0327AE
	btst	#$0,d5	; $0327B0
	beq.s	loc_0327C4	; $0327B4
	subi.w	#$20,$1A(a0)	; $0327B6
	bra.s	loc_0327C4	; $0327BC
loc_0327BE:
	subi.w	#$10,$1A(a0)	; $0327BE
loc_0327C4:
	bra.s	locret_0327DA	; $0327C4
loc_0327C6:
	move.w	$1A(a0),d0	; $0327C6
	bpl.s	loc_0327CE	; $0327CA
	neg.w	d0	; $0327CC
loc_0327CE:
	cmpi.w	#$80,d0	; $0327CE
	bcc.s	locret_0327DA	; $0327D2
	move.w	#$0,$1A(a0)	; $0327D4
locret_0327DA:
	rts	; $0327DA
loc_0327DC:
	move.b	$26(a0),d0	; $0327DC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0327E0
	asr.w	#3,d0	; $0327E6
	add.w	$2E(a0),d0	; $0327E8
	move.w	d0,$10(a0)	; $0327EC
	move.w	$46(a0),d0	; $0327F0
	add.w	d0,$26(a0)	; $0327F4
	rts	; $0327F8
loc_0327FA:
	move.b	$26(a0),d0	; $0327FA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0327FE
	asr.w	#2,d0	; $032804
	add.w	$2E(a0),d0	; $032806
	move.w	d0,$10(a0)	; $03280A
	move.w	$46(a0),d0	; $03280E
	add.w	d0,$26(a0)	; $032812
	rts	; $032816
loc_032818:
	move.b	$26(a0),d0	; $032818
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03281C
	asr.w	#2,d0	; $032822
	move.w	d0,d1	; $032824
	asr.w	#1,d0	; $032826
	add.w	d1,d0	; $032828
	add.w	$2E(a0),d0	; $03282A
	move.w	d0,$10(a0)	; $03282E
	move.w	$46(a0),d0	; $032832
	add.w	d0,$26(a0)	; $032836
	rts	; $03283A
loc_03283C:
	move.b	$26(a0),d0	; $03283C
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $032840
	asr.w	#1,d0	; $032846
	add.w	$2E(a0),d0	; $032848
	move.w	d0,$10(a0)	; $03284C
	move.w	$46(a0),d0	; $032850
	add.w	d0,$26(a0)	; $032854
	rts	; $032858
loc_03285A:
	move.b	$26(a0),d0	; $03285A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03285E
	asr.w	#3,d0	; $032864
	add.w	$30(a0),d0	; $032866
	move.w	d0,$14(a0)	; $03286A
	move.w	$46(a0),d0	; $03286E
	add.w	d0,$26(a0)	; $032872
	rts	; $032876
loc_032878:
	move.b	$26(a0),d0	; $032878
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03287C
	asr.w	#2,d0	; $032882
	add.w	$30(a0),d0	; $032884
	move.w	d0,$14(a0)	; $032888
	move.w	$46(a0),d0	; $03288C
	add.w	d0,$26(a0)	; $032890
	rts	; $032894
loc_032896:
	move.b	$26(a0),d0	; $032896
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $03289A
	asr.w	#2,d0	; $0328A0
	move.w	d0,d1	; $0328A2
	asr.w	#1,d0	; $0328A4
	add.w	d1,d0	; $0328A6
	add.w	$30(a0),d0	; $0328A8
	move.w	d0,$14(a0)	; $0328AC
	move.w	$46(a0),d0	; $0328B0
	add.w	d0,$26(a0)	; $0328B4
	rts	; $0328B8
loc_0328BA:
	move.b	$26(a0),d0	; $0328BA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0328BE
	asr.w	#1,d0	; $0328C4
	add.w	$30(a0),d0	; $0328C6
	move.w	d0,$14(a0)	; $0328CA
	move.w	$46(a0),d0	; $0328CE
	add.w	d0,$26(a0)	; $0328D2
	rts	; $0328D6
loc_0328D8:
	move.w	$46(a0),d0	; $0328D8
	bpl.s	loc_03291A	; $0328DC
	add.w	d0,$26(a0)	; $0328DE
	move.b	$26(a0),d0	; $0328E2
	cmpi.b	#$80,d0	; $0328E6
	bcc.s	loc_032902	; $0328EA
	andi.b	#$7F,d0	; $0328EC
	addi.b	#$80,d0	; $0328F0
	move.b	d0,$26(a0)	; $0328F4
	subq.b	#1,$44(a0)	; $0328F8
	andi.b	#$3,$44(a0)	; $0328FC
loc_032902:
	move.w	#$20,d2	; $032902
	move.b	$26(a0),d0	; $032906
	cmpi.b	#$80,d0	; $03290A
	bcc.s	loc_032942	; $03290E
	move.b	#$80,d0	; $032910
	move.b	d0,$26(a0)	; $032914
	bra.s	loc_032942	; $032918
loc_03291A:
	add.w	d0,$26(a0)	; $03291A
	move.b	$26(a0),d0	; $03291E
	cmpi.b	#$80,d0	; $032922
	bcc.s	loc_03293E	; $032926
	andi.b	#$7F,d0	; $032928
	addi.b	#$80,d0	; $03292C
	move.b	d0,$26(a0)	; $032930
	addq.b	#1,$44(a0)	; $032934
	andi.b	#$3,$44(a0)	; $032938
loc_03293E:
	move.w	#$20,d2	; $03293E
loc_032942:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $032942
	asr.w	#3,d1	; $032948
	move.b	$44(a0),d3	; $03294A
	andi.b	#$3,d3	; $03294E
	bne.s	loc_032968	; $032952
	add.w	$2E(a0),d1	; $032954
	move.w	d1,$10(a0)	; $032958
	neg.w	d2	; $03295C
	add.w	$30(a0),d2	; $03295E
	move.w	d2,$14(a0)	; $032962
	rts	; $032966
loc_032968:
	subq.b	#1,d3	; $032968
	bne.s	loc_03297E	; $03296A
	add.w	$30(a0),d1	; $03296C
	move.w	d1,$14(a0)	; $032970
	add.w	$2E(a0),d2	; $032974
	move.w	d2,$10(a0)	; $032978
	rts	; $03297C
loc_03297E:
	subq.b	#1,d3	; $03297E
	bne.s	loc_032996	; $032980
	neg.w	d1	; $032982
	add.w	$2E(a0),d1	; $032984
	move.w	d1,$10(a0)	; $032988
	add.w	$30(a0),d2	; $03298C
	move.w	d2,$14(a0)	; $032990
	rts	; $032994
loc_032996:
	neg.w	d1	; $032996
	add.w	$30(a0),d1	; $032998
	move.w	d1,$14(a0)	; $03299C
	neg.w	d2	; $0329A0
	add.w	$2E(a0),d2	; $0329A2
	move.w	d2,$10(a0)	; $0329A6
	rts	; $0329AA
sub_0329AC:
	move.b	(a2),d0	; $0329AC
	bne.s	loc_032A24	; $0329AE
	btst	d6,$2A(a0)	; $0329B0
	beq.s	locret_032A22	; $0329B4
	move.b	#$0,$1(a2)	; $0329B6
	move.w	$10(a1),d0	; $0329BC
	sub.w	$10(a0),d0	; $0329C0
	bpl.s	loc_0329CE	; $0329C4
	neg.w	d0	; $0329C6
	move.b	#$80,$1(a2)	; $0329C8
loc_0329CE:
	move.b	d0,$2(a2)	; $0329CE
	move.w	#$0,$18(a1)	; $0329D2
	move.w	#$0,$1A(a1)	; $0329D8
	move.w	#$0,$1C(a1)	; $0329DE
	move.b	#$3,$2E(a1)	; $0329E4
	move.b	$44(a1),$1E(a1)	; $0329EA
	move.b	$45(a1),$1F(a1)	; $0329F0
	bclr	#$2,$2A(a1)	; $0329F6
	bclr	#$1,$2A(a1)	; $0329FC
	bclr	#$5,$2A(a1)	; $032A02
	bclr	#$4,$2A(a1)	; $032A08
	move.b	#$0,$40(a1)	; $032A0E
	move.b	#$0,$20(a1)	; $032A14
	move.b	#$1,(a2)	; $032A1A
	bra.w	loc_032AF6	; $032A1E
locret_032A22:
	rts	; $032A22
loc_032A24:
	tst.b	$4(a1)	; $032A24
	bpl.w	loc_032ADE	; $032A28
	cmpi.b	#$4,$5(a1)	; $032A2C
	bcc.w	loc_032ADE	; $032A32
	btst	d6,$2A(a0)	; $032A36
	beq.w	loc_032AF0	; $032A3A
	moveq	#$0,d0	; $032A3E
	move.b	$1(a2),d0	; $032A40
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $032A44
	addi.w	#$100,d0	; $032A4A
	asr.w	#2,d0	; $032A4E
	move.b	d0,$3(a2)	; $032A50
	moveq	#$0,d2	; $032A54
	move.w	$2(a2),d2	; $032A56
	muls.w	d2,d1	; $032A5A
	swap	d1	; $032A5C
	add.w	$10(a0),d1	; $032A5E
	move.w	d1,$10(a1)	; $032A62
	addq.b	#2,$1(a2)	; $032A66
	move.w	#$100,$8(a1)	; $032A6A
	move.b	$35(a0),d0	; $032A70
	cmp.b	$3(a2),d0	; $032A74
	bls.s	loc_032A80	; $032A78
	move.w	#$80,$8(a1)	; $032A7A
loc_032A80:
	move.w	#$0,$1C(a1)	; $032A80
	move.w	$1A(a0),d0	; $032A86
	bpl.s	loc_032A8E	; $032A8A
	neg.w	d0	; $032A8C
loc_032A8E:
	btst	#$1,$2A(a1)	; $032A8E
	bne.s	loc_032AA2	; $032A94
	cmpi.w	#$480,d0	; $032A96
	bcs.s	loc_032AA2	; $032A9A
	move.w	#$800,$1C(a1)	; $032A9C
loc_032AA2:
	andi.b	#$70,d5	; $032AA2
	beq.s	loc_032AF6	; $032AA6
	move.b	#$1,$40(a1)	; $032AA8
	move.b	#$E,$1E(a1)	; $032AAE
	move.b	#$7,$1F(a1)	; $032AB4
	move.b	#$2,$20(a1)	; $032ABA
	bset	#$2,$2A(a1)	; $032AC0
	move.w	$1A(a0),$1A(a1)	; $032AC6
	addi.w	#$F980,$1A(a1)	; $032ACC
	move.w	#$0,$18(a1)	; $032AD2
	move.w	#$0,$1C(a1)	; $032AD8
loc_032ADE:
	bset	#$1,$2A(a1)	; $032ADE
	move.w	#$100,$8(a1)	; $032AE4
	move.b	#$0,$2E(a1)	; $032AEA
loc_032AF0:
	move.b	#$0,(a2)	; $032AF0
	rts	; $032AF4
loc_032AF6:
	moveq	#$0,d0	; $032AF6
	move.b	$1(a2),d0	; $032AF8
loc_032AFC:
	addi.b	#$B,d0	; $032AFC
	divu.w	#$16,d0	; $032B00
	move.b	PlayerTwistFrames(pc,d0.w),$22(a1)	; $032B04
	andi.b	#$FC,$4(a1)	; $032B0A
	move.b	PlayerTwistFlip(pc,d0.w),d0	; $032B10
	or.b	d0,$4(a1)	; $032B14
	moveq	#$0,d0	; $032B18
	move.b	$22(a1),d0	; $032B1A
	move.l	a2,-(a7)	; $032B1E
	jsr	(loc_0137B2).l	; $032B20
	movea.l	(a7)+,a2	; $032B26
	rts	; $032B28
PlayerTwistFrames:
	dc.b $55,$59,$5A,$5B,$5A,$59,$55,$56,$57,$58,$57,$56	; $032B2A data
PlayerTwistFlip:
	dc.b $00,$01,$01,$00,$00,$00,$01,$01,$01,$00,$00,$00	; $032B36 data
Map_CNZCylinder:
	dc.b $00,$08,$00,$3A,$00,$6C,$00,$9E	; $032B42 data
Frame_2317B8:
	dc.b $00,$08,$E0,$0D,$00,$00,$FF,$E0,$E0,$0D,$00,$08,$00,$00,$F0,$0D	; $032B4A data
	dc.b $10,$00,$FF,$E0,$F0,$0D,$10,$08,$00,$00,$00,$0D,$00,$00,$FF,$E0	; $032B5A data
	dc.b $00,$0D,$00,$08,$00,$00,$10,$0D,$10,$00,$FF,$E0,$10,$0D,$10,$08	; $032B6A data
	dc.b $00,$00	; $032B7A data
Frame_2317EA:
	dc.b $00,$08,$E0,$0D,$00,$10,$FF,$E0,$E0,$0D,$00,$18,$00,$00,$F0,$0D	; $032B7C data
	dc.b $10,$10,$FF,$E0,$F0,$0D,$10,$18,$00,$00,$00,$0D,$00,$10,$FF,$E0	; $032B8C data
	dc.b $00,$0D,$00,$18,$00,$00,$10,$0D,$10,$10,$FF,$E0,$10,$0D,$10,$18	; $032B9C data
	dc.b $00,$00	; $032BAC data
Frame_23181C:
	dc.b $00,$08,$E0,$0D,$00,$20,$FF,$E0,$E0,$0D,$00,$28,$00,$00,$F0,$0D	; $032BAE data
	dc.b $10,$20,$FF,$E0,$F0,$0D,$10,$28,$00,$00,$00,$0D,$00,$20,$FF,$E0	; $032BBE data
	dc.b $00,$0D,$00,$28,$00,$00,$10,$0D,$10,$20,$FF,$E0,$10,$0D,$10,$28	; $032BCE data
	dc.b $00,$00	; $032BDE data
Frame_23184E:
	dc.b $00,$08,$E0,$0D,$08,$18,$FF,$E0,$E0,$0D,$08,$10,$00,$00,$F0,$0D	; $032BE0 data
	dc.b $18,$18,$FF,$E0,$F0,$0D,$18,$10,$00,$00,$00,$0D,$08,$18,$FF,$E0	; $032BF0 data
	dc.b $00,$0D,$08,$10,$00,$00,$10,$0D,$18,$18,$FF,$E0,$10,$0D,$18,$10	; $032C00 data
	dc.b $00,$00	; $032C10 data
Obj_HCZSpinningColumn:
	move.l	#$32E80,$C(a0)	; $032C12
	move.w	#$4040,$A(a0)	; $032C1A
	move.b	#$4,$4(a0)	; $032C20
	move.w	#$280,$8(a0)	; $032C26
	move.b	#$10,$7(a0)	; $032C2C
	move.b	#$20,$6(a0)	; $032C32
	move.w	$10(a0),$2E(a0)	; $032C38
	move.w	$14(a0),$30(a0)	; $032C3E
	move.b	$2C(a0),d0	; $032C44
	move.w	d0,d1	; $032C48
	add.w	d0,d0	; $032C4A
	andi.w	#$6,d0	; $032C4C
	move.w	d0,$3A(a0)	; $032C50
	andi.w	#$F0,d1	; $032C54
	move.w	d1,$40(a0)	; $032C58
	move.w	#$1,$42(a0)	; $032C5C
	cmpi.w	#$E0,d1	; $032C62
	bne.s	loc_032C6C	; $032C66
	neg.w	$42(a0)	; $032C68
loc_032C6C:
	move.l	#loc_032C72,(a0)	; $032C6C
loc_032C72:
	bsr.s	sub_032CCE	; $032C72
	lea	$32(a0),a2	; $032C74
	lea	(PLAYER_1).w,a1	; $032C78
	moveq	#$3,d6	; $032C7C
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $032C7E
	bsr.w	sub_032D40	; $032C82
	addq.w	#4,a2	; $032C86
	lea	(PLAYER_2).w,a1	; $032C88
	moveq	#$4,d6	; $032C8C
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $032C8E
	bsr.w	sub_032D40	; $032C92
	move.w	#$1B,d1	; $032C96
	move.w	#$20,d2	; $032C9A
	move.w	#$21,d3	; $032C9E
	move.w	$10(a0),d4	; $032CA2
	jsr	(SolidObjectFull).l	; $032CA6
	subq.b	#1,$24(a0)	; $032CAC
	bpl.s	loc_032CC4	; $032CB0
	move.b	#$7,$24(a0)	; $032CB2
	subq.b	#1,$22(a0)	; $032CB8
	bcc.s	loc_032CC4	; $032CBC
	move.b	#$2,$22(a0)	; $032CBE
loc_032CC4:
	move.w	$2E(a0),d0	; $032CC4
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $032CC8
sub_032CCE:
	move.w	$3A(a0),d0	; $032CCE
	move.w	off_032CDA(pc,d0.w),d0	; $032CD2
	jmp	off_032CDA(pc,d0.w)	; $032CD6
off_032CDA:
	dc.w locret_032CE0-off_032CDA	; $032CDA
	dc.w loc_032CE2-off_032CDA	; $032CDC
	dc.w loc_032D22-off_032CDA	; $032CDE
locret_032CE0:
	rts	; $032CE0
loc_032CE2:
	move.w	$42(a0),d1	; $032CE2
	bmi.s	loc_032CFA	; $032CE6
	move.w	$40(a0),d0	; $032CE8
	add.w	d1,d0	; $032CEC
	cmpi.w	#$E0,d0	; $032CEE
	bne.s	loc_032CF8	; $032CF2
	neg.w	$42(a0)	; $032CF4
loc_032CF8:
	bra.s	loc_032D06	; $032CF8
loc_032CFA:
	move.w	$40(a0),d0	; $032CFA
	add.w	d1,d0	; $032CFE
	bne.s	loc_032D06	; $032D00
	neg.w	$42(a0)	; $032D02
loc_032D06:
	move.w	d0,$40(a0)	; $032D06
	subi.w	#$70,d0	; $032D0A
	btst	#$0,$2A(a0)	; $032D0E
	beq.s	loc_032D18	; $032D14
	neg.w	d0	; $032D16
loc_032D18:
	add.w	$2E(a0),d0	; $032D18
	move.w	d0,$10(a0)	; $032D1C
	rts	; $032D20
loc_032D22:
	moveq	#$0,d0	; $032D22
	move.b	($FFFFFE8C).w,d0	; $032D24
	btst	#$0,$2A(a0)	; $032D28
	beq.s	loc_032D36	; $032D2E
	neg.w	d0	; $032D30
	addi.w	#$80,d0	; $032D32
loc_032D36:
	add.w	$30(a0),d0	; $032D36
	move.w	d0,$14(a0)	; $032D3A
	rts	; $032D3E
sub_032D40:
	move.b	(a2),d0	; $032D40
	bne.s	loc_032DB8	; $032D42
	btst	d6,$2A(a0)	; $032D44
	beq.s	locret_032DB6	; $032D48
	move.b	#$0,$1(a2)	; $032D4A
	move.w	$10(a1),d0	; $032D50
	sub.w	$10(a0),d0	; $032D54
	bpl.s	loc_032D62	; $032D58
	neg.w	d0	; $032D5A
	move.b	#$80,$1(a2)	; $032D5C
loc_032D62:
	move.b	d0,$2(a2)	; $032D62
	move.w	#$0,$18(a1)	; $032D66
	move.w	#$0,$1A(a1)	; $032D6C
	move.w	#$0,$1C(a1)	; $032D72
	move.b	#$3,$2E(a1)	; $032D78
	move.b	$44(a1),$1E(a1)	; $032D7E
	move.b	$45(a1),$1F(a1)	; $032D84
	bclr	#$2,$2A(a1)	; $032D8A
	bclr	#$1,$2A(a1)	; $032D90
	bclr	#$5,$2A(a1)	; $032D96
	bclr	#$4,$2A(a1)	; $032D9C
	move.b	#$0,$40(a1)	; $032DA2
	move.b	#$0,$20(a1)	; $032DA8
	move.b	#$1,(a2)	; $032DAE
	bra.w	loc_032AF6	; $032DB2
locret_032DB6:
	rts	; $032DB6
loc_032DB8:
	tst.b	$4(a1)	; $032DB8
	bpl.w	loc_032E68	; $032DBC
	cmpi.b	#$4,$5(a1)	; $032DC0
	bcc.w	loc_032E68	; $032DC6
	btst	d6,$2A(a0)	; $032DCA
	beq.w	loc_032E7A	; $032DCE
	tst.b	$2(a2)	; $032DD2
	beq.s	loc_032DDC	; $032DD6
	subq.b	#1,$2(a2)	; $032DD8
loc_032DDC:
	moveq	#$0,d0	; $032DDC
	move.b	$1(a2),d0	; $032DDE
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $032DE2
	addi.w	#$100,d0	; $032DE8
	asr.w	#2,d0	; $032DEC
	move.b	d0,$3(a2)	; $032DEE
	moveq	#$0,d2	; $032DF2
	move.w	$2(a2),d2	; $032DF4
	muls.w	d2,d1	; $032DF8
	swap	d1	; $032DFA
	add.w	$10(a0),d1	; $032DFC
	move.w	d1,$10(a1)	; $032E00
	addq.b	#2,$1(a2)	; $032E04
	move.w	#$0,$1C(a1)	; $032E08
	move.w	$1A(a0),d0	; $032E0E
	bpl.s	loc_032E16	; $032E12
	neg.w	d0	; $032E14
loc_032E16:
	btst	#$1,$2A(a1)	; $032E16
	bne.s	loc_032E2A	; $032E1C
	cmpi.w	#$480,d0	; $032E1E
	bcs.s	loc_032E2A	; $032E22
	move.w	#$800,$1C(a1)	; $032E24
loc_032E2A:
	andi.b	#$70,d5	; $032E2A
	beq.w	loc_032AF6	; $032E2E
	move.b	#$1,$40(a1)	; $032E32
	move.b	#$E,$1E(a1)	; $032E38
	move.b	#$7,$1F(a1)	; $032E3E
	move.b	#$2,$20(a1)	; $032E44
	bset	#$2,$2A(a1)	; $032E4A
	move.w	$1A(a0),$1A(a1)	; $032E50
	addi.w	#$F980,$1A(a1)	; $032E56
	move.w	#$0,$18(a1)	; $032E5C
	move.w	#$0,$1C(a1)	; $032E62
loc_032E68:
	bset	#$1,$2A(a1)	; $032E68
	move.w	#$100,$8(a1)	; $032E6E
	move.b	#$0,$2E(a1)	; $032E74
loc_032E7A:
	move.b	#$0,(a2)	; $032E7A
	rts	; $032E7E
Map_HCZSpinningColumn:
	dc.b $00,$06,$00,$26,$00,$46	; $032E80 data
Frame_231AF4:
	dc.b $00,$05,$E0,$0C,$20,$10,$FF,$F0,$E8,$0D,$00,$00,$FF,$F0,$F8,$0D	; $032E86 data
	dc.b $00,$00,$FF,$F0,$08,$0D,$00,$00,$FF,$F0,$18,$0C,$20,$18,$FF,$F0	; $032E96 data
Frame_231B14:
	dc.b $00,$05,$E0,$0C,$20,$14,$FF,$F0,$E8,$0D,$00,$08,$FF,$F0,$F8,$0D	; $032EA6 data
	dc.b $00,$08,$FF,$F0,$08,$0D,$00,$08,$FF,$F0,$18,$0C,$20,$1C,$FF,$F0	; $032EB6 data
Frame_231B34:
	dc.b $00,$05,$E0,$0C,$28,$10,$FF,$F0,$E8,$0D,$08,$00,$FF,$F0,$F8,$0D	; $032EC6 data
	dc.b $08,$00,$FF,$F0,$08,$0D,$08,$00,$FF,$F0,$18,$0C,$28,$18,$FF,$F0	; $032ED6 data
Obj_CNZGiantWheel:
	move.b	#$60,$32(a0)	; $032EE6
	move.l	#loc_032EF2,(a0)	; $032EEC
loc_032EF2:
	lea	$36(a0),a2	; $032EF2
	lea	(PLAYER_1).w,a1	; $032EF6
	bsr.s	sub_032F0A	; $032EFA
	addq.w	#1,a2	; $032EFC
	lea	(PLAYER_2).w,a1	; $032EFE
	bsr.s	sub_032F0A	; $032F02
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $032F04
sub_032F0A:
	moveq	#$0,d2	; $032F0A
	move.b	$32(a0),d2	; $032F0C
	move.w	d2,d3	; $032F10
	add.w	d3,d3	; $032F12
	move.w	$10(a1),d0	; $032F14
	sub.w	$10(a0),d0	; $032F18
	add.w	d2,d0	; $032F1C
	cmp.w	d3,d0	; $032F1E
	bcc.s	loc_032F3C	; $032F20
	move.w	$14(a1),d1	; $032F22
	sub.w	$14(a0),d1	; $032F26
	add.w	d2,d1	; $032F2A
	cmp.w	d3,d1	; $032F2C
	bcc.s	loc_032F3C	; $032F2E
	btst	#$1,$2A(a1)	; $032F30
	beq.s	loc_032F48	; $032F36
	clr.b	(a2)	; $032F38
	rts	; $032F3A
loc_032F3C:
	tst.b	(a2)	; $032F3C
	beq.s	locret_032F46	; $032F3E
	clr.b	$3C(a1)	; $032F40
	clr.b	(a2)	; $032F44
locret_032F46:
	rts	; $032F46
loc_032F48:
	tst.b	(a2)	; $032F48
	bne.s	loc_032F6E	; $032F4A
	move.b	#$1,(a2)	; $032F4C
	btst	#$2,$2A(a1)	; $032F50
	bne.s	loc_032F5C	; $032F56
	clr.b	$20(a1)	; $032F58
loc_032F5C:
	bclr	#$5,$2A(a1)	; $032F5C
	move.b	#$1,$21(a1)	; $032F62
	move.b	#$1,$3C(a1)	; $032F68
loc_032F6E:
	move.w	$1C(a1),d0	; $032F6E
	btst	#$0,$2A(a0)	; $032F72
	beq.s	loc_032F96	; $032F78
	cmpi.w	#$FC00,d0	; $032F7A
	ble.s	loc_032F88	; $032F7E
	move.w	#$FC00,$1C(a1)	; $032F80
	rts	; $032F86
loc_032F88:
	cmpi.w	#$F100,d0	; $032F88
	bge.s	locret_032F94	; $032F8C
	move.w	#$F100,$1C(a1)	; $032F8E
locret_032F94:
	rts	; $032F94
loc_032F96:
	cmpi.w	#$400,d0	; $032F96
	bge.s	loc_032FA4	; $032F9A
	move.w	#$400,$1C(a1)	; $032F9C
	rts	; $032FA2
loc_032FA4:
	cmpi.w	#$F00,d0	; $032FA4
	ble.s	locret_032FB0	; $032FA8
	move.w	#$F00,$1C(a1)	; $032FAA
locret_032FB0:
	rts	; $032FB0
Obj_CNZTriangleBumpers:
	moveq	#$0,d0	; $032FB2
	move.b	$2C(a0),d0	; $032FB4
	move.w	d0,$34(a0)	; $032FB8
	add.w	d0,d0	; $032FBC
	move.w	d0,$32(a0)	; $032FBE
	move.l	#loc_032FC8,(a0)	; $032FC2
loc_032FC8:
	lea	(PLAYER_1).w,a1	; $032FC8
	bsr.s	sub_032FDA	; $032FCC
	lea	(PLAYER_2).w,a1	; $032FCE
	bsr.s	sub_032FDA	; $032FD2
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $032FD4
sub_032FDA:
	move.w	$10(a1),d0	; $032FDA
	sub.w	$10(a0),d0	; $032FDE
	add.w	$34(a0),d0	; $032FE2
	cmp.w	$32(a0),d0	; $032FE6
	bcc.s	locret_033006	; $032FEA
	move.w	$14(a1),d1	; $032FEC
	sub.w	$14(a0),d1	; $032FF0
	addi.w	#$14,d1	; $032FF4
	cmpi.w	#$28,d1	; $032FF8
	bcc.s	locret_033006	; $032FFC
	cmpi.b	#$4,$5(a1)	; $032FFE
	bcs.s	loc_033008	; $033004
locret_033006:
	rts	; $033006
loc_033008:
	move.w	#$F800,$18(a1)	; $033008
	move.w	#$F800,$1A(a1)	; $03300E
	bset	#$0,$2A(a1)	; $033014
	btst	#$0,$2A(a0)	; $03301A
	bne.s	loc_03302C	; $033020
	bclr	#$0,$2A(a1)	; $033022
	neg.w	$18(a1)	; $033028
loc_03302C:
	btst	#$1,$2A(a0)	; $03302C
	beq.s	loc_033038	; $033032
	neg.w	$1A(a1)	; $033034
loc_033038:
	move.w	#$F,$32(a1)	; $033038
	move.w	$18(a1),$1C(a1)	; $03303E
	btst	#$2,$2A(a1)	; $033044
	bne.s	loc_033052	; $03304A
	move.b	#$0,$20(a1)	; $03304C
loc_033052:
	tst.b	$27(a1)	; $033052
	bne.s	loc_03307C	; $033056
	move.b	#$1,$27(a1)	; $033058
	move.b	#$0,$20(a1)	; $03305E
	move.b	#$3,$30(a1)	; $033064
	move.b	#$8,$31(a1)	; $03306A
	btst	#$0,$2A(a1)	; $033070
	beq.s	loc_03307C	; $033076
	neg.b	$27(a1)	; $033078
loc_03307C:
	clr.b	$40(a1)	; $03307C
	bset	#$1,$2A(a1)	; $033080
	bclr	#$4,$2A(a1)	; $033086
	bclr	#$5,$2A(a1)	; $03308C
	moveq	#$7B,d0	; $033092
	jmp	(loc_00160A).l	; $033094
Obj_SinkingMud:
	move.b	$2C(a0),d0	; $03309A
	lsl.w	#3,d0	; $03309E
	move.b	d0,$7(a0)	; $0330A0
	move.w	$14(a0),$30(a0)	; $0330A4
	move.b	#$30,$38(a0)	; $0330AA
	move.b	#$30,$3A(a0)	; $0330B0
	bset	#$7,$2A(a0)	; $0330B6
	move.l	#loc_0331AE,(a0)	; $0330BC
	tst.w	($FFFFFFD8).w	; $0330C2
	bne.w	loc_0331AE	; $0330C6
	move.l	#loc_0330D0,(a0)	; $0330CA
loc_0330D0:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0330D0
	bne.w	loc_033184	; $0330D4
	lea	(PLAYER_1).w,a1	; $0330D8
	btst	#$3,$2A(a0)	; $0330DC
	bne.s	loc_03310C	; $0330E2
	cmpi.b	#$30,$38(a0)	; $0330E4
	bcc.s	loc_0330F0	; $0330EA
	addq.b	#2,$38(a0)	; $0330EC
loc_0330F0:
	btst	#$3,$2A(a1)	; $0330F0
	beq.s	loc_033116	; $0330F6
	movea.w	$42(a1),a2	; $0330F8
	cmpi.l	#loc_0330D0,(a2)	; $0330FC
	bne.s	loc_033116	; $033102
	move.b	$38(a2),$38(a0)	; $033104
	bra.s	loc_033116	; $03310A
loc_03310C:
	tst.b	$38(a0)	; $03310C
	beq.s	loc_03318A	; $033110
	subq.b	#1,$38(a0)	; $033112
loc_033116:
	moveq	#$0,d1	; $033116
	move.b	$7(a0),d1	; $033118
	moveq	#$0,d3	; $03311C
	move.b	$38(a0),d3	; $03311E
	moveq	#$3,d6	; $033122
	move.w	$10(a0),d4	; $033124
	jsr	(sub_01D354).l	; $033128
	lea	(PLAYER_2).w,a1	; $03312E
	btst	#$4,$2A(a0)	; $033132
	bne.s	loc_033162	; $033138
	cmpi.b	#$30,$3A(a0)	; $03313A
	bcc.s	loc_033146	; $033140
	addq.b	#2,$3A(a0)	; $033142
loc_033146:
	btst	#$3,$2A(a1)	; $033146
	beq.s	loc_03316C	; $03314C
	movea.w	$42(a1),a2	; $03314E
	cmpi.l	#loc_0330D0,(a2)	; $033152
	bne.s	loc_03316C	; $033158
	move.b	$3A(a2),$3A(a0)	; $03315A
	bra.s	loc_03316C	; $033160
loc_033162:
	tst.b	$3A(a0)	; $033162
	beq.s	loc_033192	; $033166
	subq.b	#1,$3A(a0)	; $033168
loc_03316C:
	moveq	#$0,d1	; $03316C
	move.b	$7(a0),d1	; $03316E
	moveq	#$0,d3	; $033172
	move.b	$3A(a0),d3	; $033174
	moveq	#$4,d6	; $033178
	move.w	$10(a0),d4	; $03317A
	jsr	(sub_01D354).l	; $03317E
loc_033184:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $033184
loc_03318A:
	move.b	#$30,$38(a0)	; $03318A
	bra.s	loc_033198	; $033190
loc_033192:
	move.b	#$30,$3A(a0)	; $033192
loc_033198:
	not.b	d1	; $033198
	and.b	d1,$2A(a0)	; $03319A
	move.l	a0,-(a7)	; $03319E
	movea.l	a0,a2	; $0331A0
	movea.l	a1,a0	; $0331A2
	jsr	(Kill_Character).l	; $0331A4
	movea.l	(a7)+,a0	; $0331AA
	rts	; $0331AC
loc_0331AE:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0331AE
	bne.w	locret_033266	; $0331B2
	lea	(PLAYER_1).w,a1	; $0331B6
	btst	#$3,$2A(a0)	; $0331BA
	bne.s	loc_0331EA	; $0331C0
	cmpi.b	#$30,$38(a0)	; $0331C2
	bcc.s	loc_0331CE	; $0331C8
	addq.b	#2,$38(a0)	; $0331CA
loc_0331CE:
	btst	#$3,$2A(a1)	; $0331CE
	beq.s	loc_0331F4	; $0331D4
	movea.w	$42(a1),a2	; $0331D6
	cmpi.l	#loc_0330D0,(a2)	; $0331DA
	bne.s	loc_0331F4	; $0331E0
	move.b	$38(a2),$38(a0)	; $0331E2
	bra.s	loc_0331F4	; $0331E8
loc_0331EA:
	tst.b	$38(a0)	; $0331EA
	beq.s	loc_033268	; $0331EE
	subq.b	#1,$38(a0)	; $0331F0
loc_0331F4:
	moveq	#$0,d1	; $0331F4
	move.b	$7(a0),d1	; $0331F6
	moveq	#$0,d3	; $0331FA
	move.b	$38(a0),d3	; $0331FC
	lsr.w	#1,d3	; $033200
	moveq	#$3,d6	; $033202
	move.w	$10(a0),d4	; $033204
	jsr	(sub_01D354).l	; $033208
	lea	(PLAYER_2).w,a1	; $03320E
	btst	#$4,$2A(a0)	; $033212
	bne.s	loc_033242	; $033218
	cmpi.b	#$30,$3A(a0)	; $03321A
	bcc.s	loc_033226	; $033220
	addq.b	#2,$3A(a0)	; $033222
loc_033226:
	btst	#$3,$2A(a1)	; $033226
	beq.s	loc_03324C	; $03322C
	movea.w	$42(a1),a2	; $03322E
	cmpi.l	#loc_0330D0,(a2)	; $033232
	bne.s	loc_03324C	; $033238
	move.b	$3A(a2),$3A(a0)	; $03323A
	bra.s	loc_03324C	; $033240
loc_033242:
	tst.b	$3A(a0)	; $033242
	beq.s	loc_033270	; $033246
	subq.b	#1,$3A(a0)	; $033248
loc_03324C:
	moveq	#$0,d1	; $03324C
	move.b	$7(a0),d1	; $03324E
	moveq	#$0,d3	; $033252
	move.b	$3A(a0),d3	; $033254
	lsr.w	#1,d3	; $033258
	moveq	#$4,d6	; $03325A
	move.w	$10(a0),d4	; $03325C
	jsr	(sub_01D354).l	; $033260
locret_033266:
	rts	; $033266
loc_033268:
	move.b	#$30,$38(a0)	; $033268
	bra.s	loc_033276	; $03326E
loc_033270:
	move.b	#$30,$3A(a0)	; $033270
loc_033276:
	not.b	d1	; $033276
	and.b	d1,$2A(a0)	; $033278
	move.l	a0,-(a7)	; $03327C
	movea.l	a0,a2	; $03327E
	movea.l	a1,a0	; $033280
	jsr	(Kill_Character).l	; $033282
	movea.l	(a7)+,a0	; $033288
	rts	; $03328A
Obj_CGZTriangleBumpers:
	move.b	#$8,$7(a0)	; $03328C
	move.b	#$40,$6(a0)	; $033292
	move.b	$2C(a0),d0	; $033298
	lsr.b	#4,d0	; $03329C
	andi.b	#$7,d0	; $03329E
	move.b	d0,$22(a0)	; $0332A2
	beq.s	loc_0332AE	; $0332A6
	move.b	#$80,$6(a0)	; $0332A8
loc_0332AE:
	move.l	#loc_0332B4,(a0)	; $0332AE
loc_0332B4:
	move.w	#$10,d1	; $0332B4
	moveq	#$0,d2	; $0332B8
	move.b	$6(a0),d2	; $0332BA
	move.w	d2,d3	; $0332BE
	addq.w	#1,d3	; $0332C0
	move.w	$10(a0),d4	; $0332C2
	lea	(PLAYER_1).w,a1	; $0332C6
	moveq	#$3,d6	; $0332CA
	movem.l	d1/d2/d3/d4,-(a7)	; $0332CC
	jsr	(SolidObjectFull2_1P).l	; $0332D0
	cmpi.b	#$1,d4	; $0332D6
	bne.s	loc_0332FE	; $0332DA
	btst	#$1,$2A(a1)	; $0332DC
	beq.s	loc_0332FE	; $0332E2
	move.b	$2A(a0),d1	; $0332E4
	move.w	$10(a0),d0	; $0332E8
	sub.w	$10(a1),d0	; $0332EC
	bcs.s	loc_0332F6	; $0332F0
	eori.b	#$1,d1	; $0332F2
loc_0332F6:
	andi.b	#$1,d1	; $0332F6
	bne.s	loc_0332FE	; $0332FA
	bsr.s	sub_033338	; $0332FC
loc_0332FE:
	movem.l	(a7)+,d1/d2/d3/d4	; $0332FE
	lea	(PLAYER_2).w,a1	; $033302
	moveq	#$4,d6	; $033306
	jsr	(SolidObjectFull2_1P).l	; $033308
	cmpi.b	#$1,d4	; $03330E
	bne.s	locret_033336	; $033312
	btst	#$1,$2A(a1)	; $033314
	beq.s	locret_033336	; $03331A
	move.b	$2A(a0),d1	; $03331C
	move.w	$10(a0),d0	; $033320
	sub.w	$10(a1),d0	; $033324
	bcs.s	loc_03332E	; $033328
	eori.b	#$1,d1	; $03332A
loc_03332E:
	andi.b	#$1,d1	; $03332E
	bne.s	locret_033336	; $033332
	bsr.s	sub_033338	; $033334
locret_033336:
	rts	; $033336
sub_033338:
	cmpi.b	#$4,$5(a1)	; $033338
	bcs.s	loc_033342	; $03333E
	rts	; $033340
loc_033342:
	move.w	#$F800,$18(a1)	; $033342
	move.w	#$400,$1A(a1)	; $033348
	bset	#$0,$2A(a1)	; $03334E
	btst	#$0,$2A(a0)	; $033354
	bne.s	loc_033366	; $03335A
	bclr	#$0,$2A(a1)	; $03335C
	neg.w	$18(a1)	; $033362
loc_033366:
	move.w	#$F,$32(a1)	; $033366
	move.w	$18(a1),$1C(a1)	; $03336C
	btst	#$2,$2A(a1)	; $033372
	bne.s	loc_033380	; $033378
	move.b	#$0,$20(a1)	; $03337A
loc_033380:
	move.b	$2C(a0),d0	; $033380
	bpl.s	loc_03338C	; $033384
	move.w	#$0,$1A(a1)	; $033386
loc_03338C:
	btst	#$0,d0	; $03338C
	beq.s	loc_0333CC	; $033390
	move.w	#$1,$1C(a1)	; $033392
	move.b	#$1,$27(a1)	; $033398
	move.b	#$0,$20(a1)	; $03339E
	move.b	#$1,$30(a1)	; $0333A4
	move.b	#$8,$31(a1)	; $0333AA
	btst	#$1,d0	; $0333B0
	bne.s	loc_0333BC	; $0333B4
	move.b	#$3,$30(a1)	; $0333B6
loc_0333BC:
	btst	#$0,$2A(a1)	; $0333BC
	beq.s	loc_0333CC	; $0333C2
	neg.b	$27(a1)	; $0333C4
	neg.w	$1C(a1)	; $0333C8
loc_0333CC:
	andi.b	#$C,d0	; $0333CC
	cmpi.b	#$4,d0	; $0333D0
	bne.s	loc_0333E2	; $0333D4
	move.b	#$C,$46(a1)	; $0333D6
	move.b	#$D,$47(a1)	; $0333DC
loc_0333E2:
	cmpi.b	#$8,d0	; $0333E2
	bne.s	loc_0333F4	; $0333E6
	move.b	#$E,$46(a1)	; $0333E8
	move.b	#$F,$47(a1)	; $0333EE
loc_0333F4:
	bclr	#$5,$2A(a0)	; $0333F4
	bclr	#$6,$2A(a0)	; $0333FA
	bclr	#$5,$2A(a1)	; $033400
	bclr	#$4,$2A(a1)	; $033406
	moveq	#$7B,d0	; $03340C
	jmp	(loc_00160A).l	; $03340E
Obj_Bumper:
	move.l	#$33660,$C(a0)	; $033414
	move.w	#$4364,$A(a0)	; $03341C
	move.b	#$4,$4(a0)	; $033422
	move.b	#$10,$7(a0)	; $033428
	move.b	#$10,$6(a0)	; $03342E
	move.w	#$80,$8(a0)	; $033434
	move.b	#$D7,$28(a0)	; $03343A
	move.w	$10(a0),$30(a0)	; $033440
	move.w	$14(a0),$32(a0)	; $033446
	tst.w	($FFFFFFD8).w	; $03344C
	beq.s	loc_03346A	; $033450
	move.l	#$33680,$C(a0)	; $033452
	move.w	#$2300,$A(a0)	; $03345A
	move.l	#loc_0335AE,(a0)	; $033460
	bra.w	loc_0335AE	; $033466
loc_03346A:
	move.l	#loc_0334AC,(a0)	; $03346A
	move.b	$2C(a0),d0	; $033470
	beq.s	loc_0334AC	; $033474
	move.b	d0,$26(a0)	; $033476
	move.l	#loc_033480,(a0)	; $03347A
loc_033480:
	move.b	($FFFFFE05).w,d0	; $033480
	btst	#$0,$2A(a0)	; $033484
	beq.s	loc_03348E	; $03348A
	neg.b	d0	; $03348C
loc_03348E:
	add.b	$26(a0),d0	; $03348E
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $033492
	asr.w	#2,d1	; $033498
	asr.w	#2,d0	; $03349A
	add.w	$30(a0),d1	; $03349C
	add.w	$32(a0),d0	; $0334A0
	move.w	d1,$10(a0)	; $0334A4
	move.w	d0,$14(a0)	; $0334A8
loc_0334AC:
	tst.b	$29(a0)	; $0334AC
	beq.w	loc_033572	; $0334B0
	lea	(PLAYER_1).w,a1	; $0334B4
	bclr	#$0,$29(a0)	; $0334B8
	beq.s	loc_0334C2	; $0334BE
	bsr.s	sub_0334D8	; $0334C0
loc_0334C2:
	lea	(PLAYER_2).w,a1	; $0334C2
	bclr	#$1,$29(a0)	; $0334C6
	beq.s	loc_0334D0	; $0334CC
	bsr.s	sub_0334D8	; $0334CE
loc_0334D0:
	clr.b	$29(a0)	; $0334D0
	bra.w	loc_033572	; $0334D4
sub_0334D8:
	move.w	$10(a0),d1	; $0334D8
	move.w	$14(a0),d2	; $0334DC
	sub.w	$10(a1),d1	; $0334E0
	sub.w	$14(a1),d2	; $0334E4
	jsr	(loc_00226C).l	; $0334E8
	move.b	(LEVEL_FRAME_COUNTER).w,d1	; $0334EE
	andi.w	#$3,d1	; $0334F2
	add.w	d1,d0	; $0334F6
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0334F8
	muls.w	#$F900,d1	; $0334FE
	asr.l	#8,d1	; $033502
	move.w	d1,$18(a1)	; $033504
	muls.w	#$F900,d0	; $033508
	asr.l	#8,d0	; $03350C
	move.w	d0,$1A(a1)	; $03350E
	bset	#$1,$2A(a1)	; $033512
	bclr	#$4,$2A(a1)	; $033518
	bclr	#$5,$2A(a1)	; $03351E
	clr.b	$40(a1)	; $033524
	move.b	#$1,$20(a0)	; $033528
	moveq	#-$56,d0	; $03352E
	jsr	(loc_00160A).l	; $033530
	move.w	$48(a0),d0	; $033536
	beq.s	loc_033546	; $03353A
	movea.w	d0,a2	; $03353C
	cmpi.b	#$8A,(a2)	; $03353E
	bcc.s	locret_033570	; $033542
	addq.b	#1,(a2)	; $033544
loc_033546:
	moveq	#$1,d0	; $033546
	movea.w	a1,a3	; $033548
	jsr	(HUD_AddToScore_00E6F0).l	; $03354A
	jsr	(Create_New_Sprite_01B450).l	; $033550
	bne.s	locret_033570	; $033556
	move.l	#Obj_EnemyScore,(a1)	; $033558
	move.w	$10(a0),$10(a1)	; $03355E
	move.w	$14(a0),$14(a1)	; $033564
	move.b	#$4,$22(a1)	; $03356A
locret_033570:
	rts	; $033570
loc_033572:
	lea	(Ani_Bumper).l,a1	; $033572
	jsr	(Animate_Sprite_01A5E4).l	; $033578
	move.w	$30(a0),d0	; $03357E
	andi.w	#$FF80,d0	; $033582
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $033586
	cmpi.w	#$280,d0	; $03358A
	bhi.s	loc_03359C	; $03358E
	jsr	(Add_SpriteToCollisionResponseList).l	; $033590
	jmp	(Draw_Sprite_01A5CE).l	; $033596
loc_03359C:
	move.w	$48(a0),d0	; $03359C
	beq.s	loc_0335A8	; $0335A0
	movea.w	d0,a2	; $0335A2
	bclr	#$7,(a2)	; $0335A4
loc_0335A8:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0335A8
loc_0335AE:
	tst.b	$29(a0)	; $0335AE
	beq.w	loc_03363A	; $0335B2
	lea	(PLAYER_1).w,a1	; $0335B6
	bclr	#$0,$29(a0)	; $0335BA
	beq.s	loc_0335C4	; $0335C0
	bsr.s	sub_0335DA	; $0335C2
loc_0335C4:
	lea	(PLAYER_2).w,a1	; $0335C4
	bclr	#$1,$29(a0)	; $0335C8
	beq.s	loc_0335D2	; $0335CE
	bsr.s	sub_0335DA	; $0335D0
loc_0335D2:
	clr.b	$29(a0)	; $0335D2
	bra.w	loc_03363A	; $0335D6
sub_0335DA:
	move.w	$10(a0),d1	; $0335DA
	move.w	$14(a0),d2	; $0335DE
	sub.w	$10(a1),d1	; $0335E2
	sub.w	$14(a1),d2	; $0335E6
	jsr	(loc_00226C).l	; $0335EA
	move.b	(LEVEL_FRAME_COUNTER).w,d1	; $0335F0
	andi.w	#$3,d1	; $0335F4
	add.w	d1,d0	; $0335F8
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0335FA
	muls.w	#$F900,d1	; $033600
	asr.l	#8,d1	; $033604
	move.w	d1,$18(a1)	; $033606
	muls.w	#$F900,d0	; $03360A
	asr.l	#8,d0	; $03360E
	move.w	d0,$1A(a1)	; $033610
	bset	#$1,$2A(a1)	; $033614
	bclr	#$4,$2A(a1)	; $03361A
	bclr	#$5,$2A(a1)	; $033620
	clr.b	$40(a1)	; $033626
	move.b	#$1,$20(a0)	; $03362A
	moveq	#$7B,d0	; $033630
	jsr	(loc_00160A).l	; $033632
	rts	; $033638
loc_03363A:
	lea	(Ani_Bumper).l,a1	; $03363A
	jsr	(Animate_Sprite_01A5E4).l	; $033640
	jsr	(Add_SpriteToCollisionResponseList).l	; $033646
	jmp	(Draw_Sprite_01A5CE).l	; $03364C
Ani_Bumper:
	dc.b $00,$04,$00,$07	; $033652 data
byte_033656:
	dc.b $0F,$00,$FF	; $033656 data
byte_033659:
	dc.b $03,$01,$00,$01,$FD,$00,$00	; $033659 data
Map_Bumper:
	dc.b $00,$04,$00,$12	; $033660 data
Frame_2322D2:
	dc.b $00,$02,$F0,$07,$00,$00,$FF,$F0,$F0,$07,$08,$00,$00,$00	; $033664 data
Frame_2322E0:
	dc.b $00,$02,$F0,$07,$00,$08,$FF,$F0,$F0,$07,$08,$08,$00,$00	; $033672 data
Map_2PBumper:
	dc.b $00,$04,$00,$0C	; $033680 data
Frame_2322F2:
	dc.b $00,$01,$F4,$0A,$00,$00,$FF,$F4	; $033684 data
Frame_2322FA:
	dc.b $00,$01,$F4,$0A,$00,$09,$FF,$F4	; $03368C data
Obj_CNZSpiralTube:
	lea	(PLAYER_1).w,a1	; $033694
	lea	$30(a0),a4	; $033698
	bsr.s	sub_0336BA	; $03369C
	lea	(PLAYER_2).w,a1	; $03369E
	lea	$3A(a0),a4	; $0336A2
	bsr.s	sub_0336BA	; $0336A6
	move.b	$30(a0),d0	; $0336A8
	add.b	$3A(a0),d0	; $0336AC
	beq.s	loc_0336B4	; $0336B0
	rts	; $0336B2
loc_0336B4:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $0336B4
sub_0336BA:
	moveq	#$0,d0	; $0336BA
	move.b	(a4),d0	; $0336BC
	move.w	off_0336C6(pc,d0.w),d0	; $0336BE
	jmp	off_0336C6(pc,d0.w)	; $0336C2
off_0336C6:
	dc.w loc_0336CE-off_0336C6	; $0336C6
	dc.w loc_03375A-off_0336C6	; $0336C8
	dc.w loc_033796-off_0336C6	; $0336CA
	dc.w loc_0337DA-off_0336C6	; $0336CC
loc_0336CE:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0336CE
	bne.w	locret_033758	; $0336D2
	move.w	$10(a1),d0	; $0336D6
	sub.w	$10(a0),d0	; $0336DA
	addi.w	#$40,d0	; $0336DE
	cmpi.w	#$80,d0	; $0336E2
	bcc.s	locret_033758	; $0336E6
	move.w	$14(a1),d1	; $0336E8
	sub.w	$14(a0),d1	; $0336EC
	addi.w	#$10,d1	; $0336F0
	cmpi.w	#$20,d1	; $0336F4
	bcc.s	locret_033758	; $0336F8
	tst.b	$2E(a1)	; $0336FA
	bne.s	locret_033758	; $0336FE
	addq.b	#2,(a4)	; $033700
	move.b	#$81,$2E(a1)	; $033702
	move.b	#$2,$20(a1)	; $033708
	move.w	#$800,$1C(a1)	; $03370E
	move.w	#$0,$18(a1)	; $033714
	move.w	#$0,$1A(a1)	; $03371A
	bclr	#$5,$2A(a1)	; $033720
	bset	#$1,$2A(a1)	; $033726
	clr.b	$1(a4)	; $03372C
	moveq	#$30,d1	; $033730
	cmpi.w	#$40,d0	; $033732
	bcc.s	loc_033740	; $033736
	neg.w	d1	; $033738
	move.b	#$80,$1(a4)	; $03373A
loc_033740:
	add.w	$10(a0),d1	; $033740
	move.w	d1,$10(a1)	; $033744
	move.w	$14(a0),$14(a1)	; $033748
	move.w	#$3C,d0	; $03374E
	jsr	(loc_00160A).l	; $033752
locret_033758:
	rts	; $033758
loc_03375A:
	move.b	$1(a4),d0	; $03375A
	addq.b	#8,$1(a4)	; $03375E
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $033762
	asr.w	#3,d1	; $033768
	move.w	d1,d0	; $03376A
	asr.w	#1,d1	; $03376C
	add.w	d1,d0	; $03376E
	add.w	$10(a0),d0	; $033770
	move.w	d0,$10(a1)	; $033774
	moveq	#$0,d0	; $033778
	btst	#$0,($FFFFFE21).w	; $03377A
	beq.s	loc_033786	; $033780
	move.w	#$80,d0	; $033782
loc_033786:
	cmp.b	$1(a4),d0	; $033786
	bne.s	locret_033794	; $03378A
	addq.b	#2,(a4)	; $03378C
	move.w	#$C0,$2(a4)	; $03378E
locret_033794:
	rts	; $033794
loc_033796:
	move.b	$1(a4),d0	; $033796
	addi.b	#$C,$1(a4)	; $03379A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0337A0
	asr.w	#3,d1	; $0337A6
	move.w	d1,d0	; $0337A8
	asr.w	#1,d1	; $0337AA
	add.w	d1,d0	; $0337AC
	add.w	$10(a0),d0	; $0337AE
	move.w	d0,$10(a1)	; $0337B2
	addq.w	#2,$14(a1)	; $0337B6
	subq.w	#1,$2(a4)	; $0337BA
	bne.s	locret_0337D8	; $0337BE
	moveq	#$0,d0	; $0337C0
	move.w	$10(a0),d1	; $0337C2
	sub.w	$10(a1),d1	; $0337C6
	bcc.s	loc_0337CE	; $0337CA
	moveq	#$1,d0	; $0337CC
loc_0337CE:
	add.b	$2C(a0),d0	; $0337CE
	bsr.w	sub_03383E	; $0337D2
	addq.b	#2,(a4)	; $0337D6
locret_0337D8:
	rts	; $0337D8
loc_0337DA:
	subq.b	#1,$2(a4)	; $0337DA
	bpl.s	loc_033806	; $0337DE
	movea.l	$6(a4),a2	; $0337E0
	move.w	(a2)+,d4	; $0337E4
	move.w	d4,$10(a1)	; $0337E6
	move.w	(a2)+,d5	; $0337EA
	move.w	d5,$14(a1)	; $0337EC
	move.l	a2,$6(a4)	; $0337F0
	subq.w	#4,$4(a4)	; $0337F4
	beq.s	loc_03382C	; $0337F8
	move.w	(a2)+,d4	; $0337FA
	move.w	(a2)+,d5	; $0337FC
	move.w	#$C00,d2	; $0337FE
	bra.w	loc_03386E	; $033802
loc_033806:
	move.l	$10(a1),d2	; $033806
	move.l	$14(a1),d3	; $03380A
	move.w	$18(a1),d0	; $03380E
	ext.l	d0	; $033812
	asl.l	#8,d0	; $033814
	add.l	d0,d2	; $033816
	move.w	$1A(a1),d0	; $033818
	ext.l	d0	; $03381C
	asl.l	#8,d0	; $03381E
	add.l	d0,d3	; $033820
	move.l	d2,$10(a1)	; $033822
	move.l	d3,$14(a1)	; $033826
	rts	; $03382A
loc_03382C:
	andi.w	#$FFF,$14(a1)	; $03382C
	clr.b	(a4)	; $033832
	clr.b	$2E(a1)	; $033834
	clr.b	$40(a1)	; $033838
	bra.s	loc_033806	; $03383C
sub_03383E:
	andi.w	#$F,d0	; $03383E
	add.w	d0,d0	; $033842
	lea	(off_0338EC).l,a2	; $033844
	adda.w	$0(a2,d0.w),a2	; $03384A
	move.w	(a2)+,$4(a4)	; $03384E
	subq.w	#4,$4(a4)	; $033852
	move.w	(a2)+,d4	; $033856
	move.w	d4,$10(a1)	; $033858
	move.w	(a2)+,d5	; $03385C
	move.w	d5,$14(a1)	; $03385E
	move.l	a2,$6(a4)	; $033862
	move.w	(a2)+,d4	; $033866
	move.w	(a2)+,d5	; $033868
	move.w	#$C00,d2	; $03386A
loc_03386E:
	moveq	#$0,d0	; $03386E
	move.w	d2,d3	; $033870
	move.w	d4,d0	; $033872
	sub.w	$10(a1),d0	; $033874
	bge.s	loc_03387E	; $033878
	neg.w	d0	; $03387A
	neg.w	d2	; $03387C
loc_03387E:
	moveq	#$0,d1	; $03387E
	move.w	d5,d1	; $033880
	sub.w	$14(a1),d1	; $033882
	bge.s	loc_03388C	; $033886
	neg.w	d1	; $033888
	neg.w	d3	; $03388A
loc_03388C:
	cmp.w	d0,d1	; $03388C
	bcs.s	loc_0338BE	; $03388E
	moveq	#$0,d1	; $033890
	move.w	d5,d1	; $033892
	sub.w	$14(a1),d1	; $033894
	swap	d1	; $033898
	divs.w	d3,d1	; $03389A
	moveq	#$0,d0	; $03389C
	move.w	d4,d0	; $03389E
	sub.w	$10(a1),d0	; $0338A0
	beq.s	loc_0338AA	; $0338A4
	swap	d0	; $0338A6
	divs.w	d1,d0	; $0338A8
loc_0338AA:
	move.w	d0,$18(a1)	; $0338AA
	move.w	d3,$1A(a1)	; $0338AE
	tst.w	d1	; $0338B2
	bpl.s	loc_0338B8	; $0338B4
	neg.w	d1	; $0338B6
loc_0338B8:
	move.w	d1,$2(a4)	; $0338B8
	rts	; $0338BC
loc_0338BE:
	moveq	#$0,d0	; $0338BE
	move.w	d4,d0	; $0338C0
	sub.w	$10(a1),d0	; $0338C2
	swap	d0	; $0338C6
	divs.w	d2,d0	; $0338C8
	moveq	#$0,d1	; $0338CA
	move.w	d5,d1	; $0338CC
	sub.w	$14(a1),d1	; $0338CE
	beq.s	loc_0338D8	; $0338D2
	swap	d1	; $0338D4
	divs.w	d0,d1	; $0338D6
loc_0338D8:
	move.w	d1,$1A(a1)	; $0338D8
	move.w	d2,$18(a1)	; $0338DC
	tst.w	d0	; $0338E0
	bpl.s	loc_0338E6	; $0338E2
	neg.w	d0	; $0338E4
loc_0338E6:
	move.w	d0,$2(a4)	; $0338E6
	rts	; $0338EA
off_0338EC:
	dc.b $00,$08,$00,$16,$00,$24,$00,$32	; $0338EC data
word_0338F4:
	dc.b $00,$0C,$13,$90,$02,$D0,$12,$30,$02,$D0,$12,$30,$03,$00	; $0338F4 data
word_033902:
	dc.b $00,$0C,$13,$F0,$02,$D0,$15,$60,$02,$D0,$15,$60,$02,$80	; $033902 data
word_033910:
	dc.b $00,$0C,$20,$90,$06,$50,$20,$30,$06,$50,$20,$30,$06,$80	; $033910 data
word_03391E:
	dc.b $00,$0C,$20,$F0,$06,$50,$21,$E0,$06,$50,$21,$E0,$06,$00	; $03391E data
Obj_CNZBarberPoleSprite:
	tst.b	$2C(a0)	; $03392C
	beq.s	loc_03393C	; $033930
	move.l	#loc_033B74,(a0)	; $033932
	bra.w	loc_033B74	; $033938
loc_03393C:
	move.l	#loc_033942,(a0)	; $03393C
loc_033942:
	lea	$30(a0),a2	; $033942
	lea	(PLAYER_1).w,a1	; $033946
	moveq	#$3,d6	; $03394A
	bsr.s	sub_03395E	; $03394C
	addq.w	#6,a2	; $03394E
	lea	(PLAYER_2).w,a1	; $033950
	addq.b	#1,d6	; $033954
	bsr.s	sub_03395E	; $033956
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $033958
sub_03395E:
	btst	d6,$2A(a0)	; $03395E
	bne.w	loc_033A82	; $033962
	btst	#$3,$2A(a1)	; $033966
	bne.w	loc_0339F6	; $03396C
	moveq	#$0,d0	; $033970
	move.b	$1F(a1),d0	; $033972
	neg.w	d0	; $033976
	add.w	$10(a1),d0	; $033978
	sub.w	$10(a0),d0	; $03397C
	addi.w	#$40,d0	; $033980
	cmpi.w	#$A0,d0	; $033984
	bcc.s	locret_0339F4	; $033988
	subi.w	#$61,d0	; $03398A
	moveq	#$0,d1	; $03398E
	move.b	$1E(a1),d1	; $033990
	add.w	$14(a1),d1	; $033994
	sub.w	$14(a0),d1	; $033998
	sub.w	d0,d1	; $03399C
	cmpi.w	#$10,d1	; $03399E
	bcc.s	locret_0339F4	; $0339A2
	tst.b	$2E(a1)	; $0339A4
	bne.s	locret_0339F4	; $0339A8
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0339AA
	bne.s	locret_0339F4	; $0339AE
	btst	#$1,$2A(a1)	; $0339B0
	beq.s	loc_0339BE	; $0339B6
	tst.w	$1A(a1)	; $0339B8
	bmi.s	locret_0339F4	; $0339BC
loc_0339BE:
	move.l	$10(a1),(a2)	; $0339BE
	move.w	(a2),d0	; $0339C2
	sub.w	$10(a0),d0	; $0339C4
	addi.w	#$40,d0	; $0339C8
	move.w	d0,(a2)	; $0339CC
	move.w	#$0,$4(a2)	; $0339CE
	subi.w	#$18,d0	; $0339D4
	cmpi.w	#$70,d0	; $0339D8
	bcc.s	loc_0339E4	; $0339DC
	move.w	#$1,$4(a2)	; $0339DE
loc_0339E4:
	bsr.w	sub_033DA4	; $0339E4
	move.b	#$20,$26(a1)	; $0339E8
	move.b	#$2,$2D(a1)	; $0339EE
locret_0339F4:
	rts	; $0339F4
loc_0339F6:
	moveq	#$0,d0	; $0339F6
	move.b	$1F(a1),d0	; $0339F8
	neg.w	d0	; $0339FC
	add.w	$10(a1),d0	; $0339FE
	sub.w	$10(a0),d0	; $033A02
	addi.w	#$30,d0	; $033A06
	cmpi.w	#$80,d0	; $033A0A
	bcc.s	locret_033A80	; $033A0E
	subi.w	#$51,d0	; $033A10
	moveq	#$0,d1	; $033A14
	move.b	$1E(a1),d1	; $033A16
	add.w	$14(a1),d1	; $033A1A
	sub.w	$14(a0),d1	; $033A1E
	sub.w	d0,d1	; $033A22
	cmpi.w	#$10,d1	; $033A24
	bcc.s	locret_033A80	; $033A28
	tst.b	$2E(a1)	; $033A2A
	bne.s	locret_033A80	; $033A2E
	btst	#$1,$2A(a1)	; $033A30
	beq.s	loc_033A3E	; $033A36
	tst.w	$1A(a1)	; $033A38
	bmi.s	locret_033A80	; $033A3C
loc_033A3E:
	movea.w	$42(a1),a3	; $033A3E
	cmpi.l	#loc_033942,(a3)	; $033A42
	bne.s	locret_033A80	; $033A48
	move.l	$10(a1),(a2)	; $033A4A
	move.w	(a2),d0	; $033A4E
	sub.w	$10(a0),d0	; $033A50
	addi.w	#$40,d0	; $033A54
	move.w	d0,(a2)	; $033A58
	move.w	#$0,$4(a2)	; $033A5A
	subi.w	#$20,d0	; $033A60
	cmpi.w	#$60,d0	; $033A64
	bcc.s	loc_033A70	; $033A68
	move.w	#$1,$4(a2)	; $033A6A
loc_033A70:
	bsr.w	sub_033DA4	; $033A70
	move.b	#$20,$26(a1)	; $033A74
	move.b	#$2,$2D(a1)	; $033A7A
locret_033A80:
	rts	; $033A80
loc_033A82:
	tst.w	$4(a2)	; $033A82
	bne.s	loc_033A9E	; $033A86
	move.w	$1C(a1),d0	; $033A88
	bpl.s	loc_033A90	; $033A8C
	neg.w	d0	; $033A8E
loc_033A90:
	cmpi.w	#$118,d0	; $033A90
	bcc.s	loc_033A9E	; $033A94
	bset	#$1,$2A(a1)	; $033A96
	bra.s	loc_033AC6	; $033A9C
loc_033A9E:
	btst	#$1,$2A(a1)	; $033A9E
	bne.s	loc_033AC6	; $033AA4
	move.w	$18(a1),d0	; $033AA6
	ext.l	d0	; $033AAA
	lsl.l	#6,d0	; $033AAC
	move.l	d0,d1	; $033AAE
	add.l	d0,d0	; $033AB0
	add.l	d1,d0	; $033AB2
	add.l	d0,(a2)	; $033AB4
	moveq	#$0,d0	; $033AB6
	move.b	$1F(a1),d0	; $033AB8
	neg.w	d0	; $033ABC
	add.w	(a2),d0	; $033ABE
	cmpi.w	#$A0,d0	; $033AC0
	bcs.s	loc_033AE4	; $033AC4
loc_033AC6:
	bclr	#$3,$2A(a1)	; $033AC6
	bclr	d6,$2A(a0)	; $033ACC
	move.b	#$0,$30(a1)	; $033AD0
	move.b	#$4,$31(a1)	; $033AD6
	andi.w	#$7FFF,$A(a1)	; $033ADC
	rts	; $033AE2
loc_033AE4:
	btst	#$3,$2A(a1)	; $033AE4
	beq.w	locret_033B72	; $033AEA
	move.w	d0,d2	; $033AEE
	subi.b	#$10,d0	; $033AF0
	bcc.s	loc_033AFE	; $033AF4
	move.w	#$0,$4(a2)	; $033AF6
	moveq	#$0,d0	; $033AFC
loc_033AFE:
	cmpi.b	#$80,d0	; $033AFE
	bcs.s	loc_033B0E	; $033B02
	move.w	#$0,$4(a2)	; $033B04
	move.w	#$80,d0	; $033B0A
loc_033B0E:
	andi.w	#$7FFF,$A(a1)	; $033B0E
	cmpi.b	#$34,d0	; $033B14
	bcc.s	loc_033B20	; $033B18
	ori.w	#$8000,$A(a1)	; $033B1A
loc_033B20:
	tst.w	$4(a2)	; $033B20
	beq.s	loc_033B28	; $033B24
	moveq	#$0,d0	; $033B26
loc_033B28:
	add.w	d0,d0	; $033B28
	move.b	d0,$27(a1)	; $033B2A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $033B2E
	move.w	d1,d4	; $033B34
	asr.w	#4,d1	; $033B36
	move.w	d1,d3	; $033B38
	add.w	d2,d1	; $033B3A
	add.w	$10(a0),d1	; $033B3C
	subi.w	#$50,d1	; $033B40
	moveq	#$0,d0	; $033B44
	move.b	$1F(a1),d0	; $033B46
	muls.w	d4,d0	; $033B4A
	asr.w	#8,d0	; $033B4C
	add.w	d0,d1	; $033B4E
	move.w	d1,$10(a1)	; $033B50
	move.w	d2,d0	; $033B54
	subi.w	#$51,d0	; $033B56
	move.w	$14(a0),d2	; $033B5A
	sub.w	d3,d2	; $033B5E
	add.w	d0,d2	; $033B60
	moveq	#$0,d1	; $033B62
	move.b	$1E(a1),d1	; $033B64
	muls.w	d4,d1	; $033B68
	asr.w	#8,d1	; $033B6A
	sub.w	d1,d2	; $033B6C
	move.w	d2,$14(a1)	; $033B6E
locret_033B72:
	rts	; $033B72
loc_033B74:
	lea	$30(a0),a2	; $033B74
	lea	(PLAYER_1).w,a1	; $033B78
	moveq	#$3,d6	; $033B7C
	bsr.s	sub_033B90	; $033B7E
	addq.w	#6,a2	; $033B80
	lea	(PLAYER_2).w,a1	; $033B82
	addq.b	#1,d6	; $033B86
	bsr.s	sub_033B90	; $033B88
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $033B8A
sub_033B90:
	btst	d6,$2A(a0)	; $033B90
	bne.w	loc_033CB0	; $033B94
	btst	#$3,$2A(a1)	; $033B98
	bne.w	loc_033C26	; $033B9E
	moveq	#$0,d0	; $033BA2
	move.b	$1F(a1),d0	; $033BA4
	add.w	$10(a1),d0	; $033BA8
	sub.w	$10(a0),d0	; $033BAC
	addi.w	#$60,d0	; $033BB0
	cmpi.w	#$A0,d0	; $033BB4
	bcc.s	locret_033C24	; $033BB8
	subi.w	#$3E,d0	; $033BBA
	moveq	#$0,d1	; $033BBE
	move.b	$1E(a1),d1	; $033BC0
	add.w	$14(a1),d1	; $033BC4
	sub.w	$14(a0),d1	; $033BC8
	add.w	d0,d1	; $033BCC
	cmpi.w	#$10,d1	; $033BCE
	bcc.s	locret_033C24	; $033BD2
	tst.b	$2E(a1)	; $033BD4
	bne.s	locret_033C24	; $033BD8
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $033BDA
	bne.s	locret_033C24	; $033BDE
	btst	#$1,$2A(a1)	; $033BE0
	beq.s	loc_033BEE	; $033BE6
	tst.w	$1A(a1)	; $033BE8
	bmi.s	locret_033C24	; $033BEC
loc_033BEE:
	move.l	$10(a1),(a2)	; $033BEE
	move.w	(a2),d0	; $033BF2
	sub.w	$10(a0),d0	; $033BF4
	addi.w	#$60,d0	; $033BF8
	move.w	d0,(a2)	; $033BFC
	move.w	#$0,$4(a2)	; $033BFE
	subi.w	#$18,d0	; $033C04
	cmpi.w	#$70,d0	; $033C08
	bcc.s	loc_033C14	; $033C0C
	move.w	#$1,$4(a2)	; $033C0E
loc_033C14:
	bsr.w	sub_033DA4	; $033C14
	move.b	#$E0,$26(a1)	; $033C18
	move.b	#$3,$2D(a1)	; $033C1E
locret_033C24:
	rts	; $033C24
loc_033C26:
	moveq	#$0,d0	; $033C26
	move.b	$1F(a1),d0	; $033C28
	add.w	$10(a1),d0	; $033C2C
	sub.w	$10(a0),d0	; $033C30
	addi.w	#$50,d0	; $033C34
	cmpi.w	#$80,d0	; $033C38
	bcc.s	locret_033CAE	; $033C3C
	subi.w	#$2E,d0	; $033C3E
	moveq	#$0,d1	; $033C42
	move.b	$1E(a1),d1	; $033C44
	add.w	$14(a1),d1	; $033C48
	sub.w	$14(a0),d1	; $033C4C
	add.w	d0,d1	; $033C50
	cmpi.w	#$10,d1	; $033C52
	bcc.s	locret_033CAE	; $033C56
	tst.b	$2E(a1)	; $033C58
	bne.s	locret_033CAE	; $033C5C
	btst	#$1,$2A(a1)	; $033C5E
	beq.s	loc_033C6C	; $033C64
	tst.w	$1A(a1)	; $033C66
	bmi.s	locret_033CAE	; $033C6A
loc_033C6C:
	movea.w	$42(a1),a3	; $033C6C
	cmpi.l	#loc_033B74,(a3)	; $033C70
	bne.s	locret_033CAE	; $033C76
	move.l	$10(a1),(a2)	; $033C78
	move.w	(a2),d0	; $033C7C
	sub.w	$10(a0),d0	; $033C7E
	addi.w	#$60,d0	; $033C82
	move.w	d0,(a2)	; $033C86
	move.w	#$0,$4(a2)	; $033C88
	subi.w	#$20,d0	; $033C8E
	cmpi.w	#$60,d0	; $033C92
	bcc.s	loc_033C9E	; $033C96
	move.w	#$1,$4(a2)	; $033C98
loc_033C9E:
	bsr.w	sub_033DA4	; $033C9E
	move.b	#$E0,$26(a1)	; $033CA2
	move.b	#$3,$2D(a1)	; $033CA8
locret_033CAE:
	rts	; $033CAE
loc_033CB0:
	tst.w	$4(a2)	; $033CB0
	bne.s	loc_033CCC	; $033CB4
	move.w	$1C(a1),d0	; $033CB6
	bpl.s	loc_033CBE	; $033CBA
	neg.w	d0	; $033CBC
loc_033CBE:
	cmpi.w	#$118,d0	; $033CBE
	bcc.s	loc_033CCC	; $033CC2
	bset	#$1,$2A(a1)	; $033CC4
	bra.s	loc_033CF2	; $033CCA
loc_033CCC:
	btst	#$1,$2A(a1)	; $033CCC
	bne.s	loc_033CF2	; $033CD2
	move.w	$18(a1),d0	; $033CD4
	ext.l	d0	; $033CD8
	lsl.l	#6,d0	; $033CDA
	move.l	d0,d1	; $033CDC
	add.l	d0,d0	; $033CDE
	add.l	d1,d0	; $033CE0
	add.l	d0,(a2)	; $033CE2
	moveq	#$0,d0	; $033CE4
	move.b	$1F(a1),d0	; $033CE6
	add.w	(a2),d0	; $033CEA
	cmpi.w	#$A0,d0	; $033CEC
	bcs.s	loc_033D10	; $033CF0
loc_033CF2:
	bclr	#$3,$2A(a1)	; $033CF2
	bclr	d6,$2A(a0)	; $033CF8
	move.b	#$0,$30(a1)	; $033CFC
	move.b	#$4,$31(a1)	; $033D02
	andi.w	#$7FFF,$A(a1)	; $033D08
	rts	; $033D0E
loc_033D10:
	btst	#$3,$2A(a1)	; $033D10
	beq.w	locret_033DA2	; $033D16
	move.w	d0,d2	; $033D1A
	subi.b	#$10,d0	; $033D1C
	bcc.s	loc_033D2A	; $033D20
	move.w	#$0,$4(a2)	; $033D22
	moveq	#$0,d0	; $033D28
loc_033D2A:
	cmpi.b	#$80,d0	; $033D2A
	bcs.s	loc_033D3A	; $033D2E
	move.w	#$0,$4(a2)	; $033D30
	move.w	#$80,d0	; $033D36
loc_033D3A:
	andi.w	#$7FFF,$A(a1)	; $033D3A
	cmpi.b	#$4C,d0	; $033D40
	bcs.s	loc_033D4C	; $033D44
	ori.w	#$8000,$A(a1)	; $033D46
loc_033D4C:
	tst.w	$4(a2)	; $033D4C
	beq.s	loc_033D54	; $033D50
	moveq	#$0,d0	; $033D52
loc_033D54:
	neg.b	d0	; $033D54
	add.w	d0,d0	; $033D56
	move.b	d0,$27(a1)	; $033D58
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $033D5C
	move.w	d1,d4	; $033D62
	asr.w	#4,d1	; $033D64
	move.w	d1,d3	; $033D66
	neg.w	d1	; $033D68
	add.w	d2,d1	; $033D6A
	add.w	$10(a0),d1	; $033D6C
	subi.w	#$50,d1	; $033D70
	moveq	#$0,d0	; $033D74
	move.b	$1F(a1),d0	; $033D76
	muls.w	d4,d0	; $033D7A
	asr.w	#8,d0	; $033D7C
	sub.w	d0,d1	; $033D7E
	move.w	d1,$10(a1)	; $033D80
	move.w	d2,d0	; $033D84
	subi.w	#$4E,d0	; $033D86
	move.w	$14(a0),d2	; $033D8A
	sub.w	d3,d2	; $033D8E
	sub.w	d0,d2	; $033D90
	moveq	#$0,d1	; $033D92
	move.b	$1E(a1),d1	; $033D94
	muls.w	d4,d1	; $033D98
	asr.w	#8,d1	; $033D9A
	sub.w	d1,d2	; $033D9C
	move.w	d2,$14(a1)	; $033D9E
locret_033DA2:
	rts	; $033DA2
sub_033DA4:
	btst	#$3,$2A(a1)	; $033DA4
	beq.s	loc_033DB4	; $033DAA
	movea.w	$42(a1),a3	; $033DAC
	bclr	d6,$2A(a3)	; $033DB0
loc_033DB4:
	move.w	a0,$42(a1)	; $033DB4
	btst	#$1,$2A(a1)	; $033DB8
	beq.s	loc_033DF0	; $033DBE
	move.w	#$0,$1A(a1)	; $033DC0
	move.w	$18(a1),$1C(a1)	; $033DC6
	move.l	a0,-(a7)	; $033DCC
	movea.l	a1,a0	; $033DCE
	move.w	a0,d1	; $033DD0
	subi.w	#$B000,d1	; $033DD2
	bne.s	loc_033DE8	; $033DD6
	cmpi.w	#$2,(PLAYER_MODE).w	; $033DD8
	beq.s	loc_033DE8	; $033DDE
	jsr	(Player_TouchFloor).l	; $033DE0
	bra.s	loc_033DEE	; $033DE6
loc_033DE8:
	jsr	(Tails_TouchFloor).l	; $033DE8
loc_033DEE:
	movea.l	(a7)+,a0	; $033DEE
loc_033DF0:
	bset	#$3,$2A(a1)	; $033DF0
	bclr	#$1,$2A(a1)	; $033DF6
	bset	d6,$2A(a0)	; $033DFC
	rts	; $033E00
Obj_CNZWireCage:
	moveq	#$0,d0	; $033E02
	move.b	$2C(a0),d0	; $033E04
	lsl.w	#3,d0	; $033E08
	move.w	d0,$38(a0)	; $033E0A
	add.w	d0,d0	; $033E0E
	move.w	d0,$3A(a0)	; $033E10
	moveq	#$1,d1	; $033E14
	btst	#$0,$2A(a0)	; $033E16
	bne.s	loc_033E20	; $033E1C
	neg.w	d1	; $033E1E
loc_033E20:
	move.w	d1,$1A(a0)	; $033E20
	move.l	#loc_033E2A,(a0)	; $033E24
loc_033E2A:
	lea	(PLAYER_1).w,a1	; $033E2A
	lea	$30(a0),a2	; $033E2E
	moveq	#$3,d6	; $033E32
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $033E34
	bsr.s	sub_033E90	; $033E38
	lea	(PLAYER_2).w,a1	; $033E3A
	lea	$34(a0),a2	; $033E3E
	addq.b	#1,d6	; $033E42
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $033E44
	bsr.s	sub_033E90	; $033E48
	move.b	($FFFFFE05).w,d0	; $033E4A
	andi.b	#$3F,d0	; $033E4E
	bne.s	loc_033E8A	; $033E52
	move.w	$10(a0),d0	; $033E54
	sub.w	(CAMERA_X_POS).w,d0	; $033E58
	addi.w	#$40,d0	; $033E5C
	cmpi.w	#$1C0,d0	; $033E60
	bcc.s	loc_033E8A	; $033E64
	move.w	$14(a1),d0	; $033E66
	sub.w	$14(a0),d0	; $033E6A
	add.w	$38(a0),d0	; $033E6E
	addi.w	#$40,d0	; $033E72
	move.w	$3A(a0),d1	; $033E76
	addi.w	#$80,d1	; $033E7A
	cmp.w	d1,d0	; $033E7E
	bcc.s	loc_033E8A	; $033E80
	moveq	#-$3A,d0	; $033E82
	jsr	(loc_00160A).l	; $033E84
loc_033E8A:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $033E8A
sub_033E90:
	btst	d6,$2A(a0)	; $033E90
	bne.w	loc_033F6C	; $033E94
	tst.b	$1(a2)	; $033E98
	beq.s	loc_033EA4	; $033E9C
	subq.b	#1,$1(a2)	; $033E9E
	rts	; $033EA2
loc_033EA4:
	moveq	#$0,d1	; $033EA4
	move.b	$1E(a1),d1	; $033EA6
	addi.w	#$44,d1	; $033EAA
	move.w	$10(a1),d0	; $033EAE
	sub.w	$10(a0),d0	; $033EB2
	add.w	d1,d0	; $033EB6
	add.w	d1,d1	; $033EB8
	cmp.w	d1,d0	; $033EBA
	bcc.w	locret_033F6A	; $033EBC
	move.w	$14(a1),d0	; $033EC0
	sub.w	$14(a0),d0	; $033EC4
	add.w	$38(a0),d0	; $033EC8
	cmp.w	$3A(a0),d0	; $033ECC
	bcc.w	locret_033F6A	; $033ED0
	tst.b	$2E(a1)	; $033ED4
	bne.w	locret_033F6A	; $033ED8
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $033EDC
	bne.w	locret_033F6A	; $033EE0
	subi.w	#$10,d0	; $033EE4
	bcc.s	loc_033EEE	; $033EE8
	sub.w	d0,$14(a1)	; $033EEA
loc_033EEE:
	btst	#$1,$2A(a1)	; $033EEE
	beq.w	loc_033F24	; $033EF4
	tst.b	$26(a1)	; $033EF8
	beq.s	loc_033F18	; $033EFC
	bclr	#$1,$2A(a1)	; $033EFE
	move.w	$1C(a1),d0	; $033F04
	bpl.s	loc_033F0C	; $033F08
	neg.w	d0	; $033F0A
loc_033F0C:
	cmpi.w	#$400,d0	; $033F0C
	bcc.s	loc_033F24	; $033F10
	bset	#$1,$2A(a1)	; $033F12
loc_033F18:
	move.b	#$1,$1(a2)	; $033F18
	bset	#$0,$2E(a1)	; $033F1E
loc_033F24:
	bsr.w	sub_0341FA	; $033F24
	move.b	#$80,(a2)	; $033F28
	move.b	#$C0,$26(a1)	; $033F2C
	move.w	$10(a1),d0	; $033F32
	sub.w	$10(a0),d0	; $033F36
	bcs.s	loc_033F46	; $033F3A
	move.b	#$40,$26(a1)	; $033F3C
	move.b	#$0,(a2)	; $033F42
loc_033F46:
	bclr	#$0,$2A(a1)	; $033F46
	bclr	#$0,$4(a1)	; $033F4C
	bclr	#$1,$4(a1)	; $033F52
	bset	#$6,$2E(a1)	; $033F58
	bset	#$1,$2E(a1)	; $033F5E
	move.b	#$0,$20(a1)	; $033F64
locret_033F6A:
	rts	; $033F6A
loc_033F6C:
	tst.b	$1(a2)	; $033F6C
	bne.w	loc_0340AA	; $033F70
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $033F74
	bne.s	loc_033FDA	; $033F78
	move.w	$1C(a1),d0	; $033F7A
	bpl.s	loc_033F82	; $033F7E
	neg.w	d0	; $033F80
loc_033F82:
	cmpi.w	#$300,d0	; $033F82
	bcc.s	loc_033F98	; $033F86
	move.b	#$1,$1(a2)	; $033F88
	bset	#$0,$2E(a1)	; $033F8E
	bra.w	loc_0340AA	; $033F94
loc_033F98:
	btst	#$1,$2A(a1)	; $033F98
	beq.s	loc_033FC8	; $033F9E
	move.w	#$F800,$18(a1)	; $033FA0
	move.w	#$FE00,$1A(a1)	; $033FA6
	bset	#$0,$2A(a1)	; $033FAC
	move.w	$10(a1),d0	; $033FB2
	sub.w	$10(a0),d0	; $033FB6
	bcs.s	loc_033FDA	; $033FBA
	neg.w	$18(a1)	; $033FBC
	bclr	#$0,$2A(a1)	; $033FC0
	bra.s	loc_033FDA	; $033FC6
loc_033FC8:
	move.w	$14(a1),d0	; $033FC8
	sub.w	$14(a0),d0	; $033FCC
	add.w	$38(a0),d0	; $033FD0
	cmp.w	$3A(a0),d0	; $033FD4
	bcs.s	loc_03401C	; $033FD8
loc_033FDA:
	move.b	#$0,$26(a1)	; $033FDA
	bclr	#$2,$2A(a1)	; $033FE0
	move.b	#$13,$1E(a1)	; $033FE6
	move.b	#$9,$1F(a1)	; $033FEC
	move.w	#$1,$20(a1)	; $033FF2
	bclr	#$3,$2A(a1)	; $033FF8
	bclr	d6,$2A(a0)	; $033FFE

 if * <> $34002
  fatal "Section size changed: General/Objects/Objects_032002.asm"
 endif
