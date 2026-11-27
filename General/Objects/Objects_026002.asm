; ROM $026002-$028000 (end exclusive)
 if * <> $26002
  fatal "Section start moved: General/Objects/Objects_026002.asm"
 endif

	move.b	(a1)+,d0	; $026002
	ext.w	d0	; $026004
	add.w	$30(a0),d0	; $026006
	move.w	d0,$10(a0)	; $02600A
	move.b	(a1)+,d0	; $02600E
	ext.w	d0	; $026010
	add.w	$32(a0),d0	; $026012
	move.w	d0,$14(a0)	; $026016
	move.b	(a1)+,$7(a0)	; $02601A
	move.b	(a1)+,$6(a0)	; $02601E
	moveq	#$0,d0	; $026022
	move.b	(a1)+,d0	; $026024
	move.w	d0,$36(a0)	; $026026
	move.b	(a1)+,$22(a0)	; $02602A
	tst.b	$34(a0)	; $02602E
	beq.s	loc_026044	; $026032
	move.b	(a1)+,d0	; $026034
	move.w	d0,$36(a0)	; $026036
	move.b	(a1)+,$22(a0)	; $02603A
	move.b	#$0,$34(a0)	; $02603E
loc_026044:
	move.l	#loc_02604A,(a0)	; $026044
loc_02604A:
	move.w	$36(a0),d0	; $02604A
	move.w	off_026084(pc,d0.w),d1	; $02604E
	jsr	off_026084(pc,d1.w)	; $026052
	tst.b	$4(a0)	; $026056
	bpl.s	loc_02607A	; $02605A
	moveq	#$0,d1	; $02605C
	move.b	$7(a0),d1	; $02605E
	addi.w	#$B,d1	; $026062
	moveq	#$0,d2	; $026066
	move.b	$6(a0),d2	; $026068
	move.w	d2,d3	; $02606C
	addq.w	#1,d3	; $02606E
	move.w	$10(a0),d4	; $026070
	jsr	(SolidObjectFull2).l	; $026074
loc_02607A:
	move.w	$30(a0),d0	; $02607A
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02607E
off_026084:
	dc.w loc_026090-off_026084	; $026084
	dc.w loc_0260EA-off_026084	; $026086
	dc.w loc_0260FC-off_026084	; $026088
	dc.w loc_02611E-off_026084	; $02608A
	dc.w loc_0260EA-off_026084	; $02608C
	dc.w loc_02610C-off_026084	; $02608E
loc_026090:
	move.b	$2C(a0),d0	; $026090
	andi.w	#$F,d0	; $026094
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $026098
	tst.b	$0(a3,d0.w)	; $02609C
	beq.s	locret_0260E8	; $0260A0
	addq.b	#1,$22(a0)	; $0260A2
	move.w	#$7,$38(a0)	; $0260A6
	addq.w	#2,$36(a0)	; $0260AC
	jsr	(Create_New_Sprite3_01B458).l	; $0260B0
	bne.w	locret_0260E8	; $0260B6
	move.l	#Obj_LBZTriggerBridge,(a1)	; $0260BA
	move.w	$30(a0),$10(a1)	; $0260C0
	move.w	$32(a0),$14(a1)	; $0260C6
	move.b	$2C(a0),d0	; $0260CC
	addi.b	#$40,d0	; $0260D0
	andi.b	#$7F,d0	; $0260D4
	move.b	d0,$2C(a1)	; $0260D8
	move.w	#$8,$38(a1)	; $0260DC
	move.b	#$1,$34(a1)	; $0260E2
locret_0260E8:
	rts	; $0260E8
loc_0260EA:
	addq.b	#1,$22(a0)	; $0260EA
	subq.w	#1,$38(a0)	; $0260EE
	bne.s	locret_0260FA	; $0260F2
	move.w	#$7FFF,$10(a0)	; $0260F4
locret_0260FA:
	rts	; $0260FA
loc_0260FC:
	subq.b	#1,$22(a0)	; $0260FC
	subq.w	#1,$38(a0)	; $026100
	bne.s	locret_02610A	; $026104
	addq.w	#2,$36(a0)	; $026106
locret_02610A:
	rts	; $02610A
loc_02610C:
	subq.b	#1,$22(a0)	; $02610C
	subq.w	#1,$38(a0)	; $026110
	bne.s	locret_02611C	; $026114
	move.w	#$0,$36(a0)	; $026116
locret_02611C:
	rts	; $02611C
loc_02611E:
	move.b	$2C(a0),d0	; $02611E
	andi.w	#$F,d0	; $026122
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $026126
	tst.b	$0(a3,d0.w)	; $02612A
	bne.s	locret_026176	; $02612E
	addq.b	#1,$22(a0)	; $026130
	move.w	#$7,$38(a0)	; $026134
	addq.w	#2,$36(a0)	; $02613A
	jsr	(Create_New_Sprite3_01B458).l	; $02613E
	bne.w	locret_026176	; $026144
	move.l	#Obj_LBZTriggerBridge,(a1)	; $026148
	move.w	$30(a0),$10(a1)	; $02614E
	move.w	$32(a0),$14(a1)	; $026154
	move.b	$2C(a0),d0	; $02615A
	addi.b	#$40,d0	; $02615E
	andi.b	#$7F,d0	; $026162
	move.b	d0,$2C(a1)	; $026166
	move.w	#$8,$38(a1)	; $02616A
	move.b	#$1,$34(a1)	; $026170
locret_026176:
	rts	; $026176
Map_LBZTriggerBridge:
	dc.b $00,$30,$00,$62,$00,$8E,$00,$B4,$00,$D4,$00,$EE,$01,$02,$01,$10	; $026178 data
	dc.b $01,$18,$01,$4A,$01,$76,$01,$9C,$01,$BC,$01,$D6,$01,$EA,$01,$F8	; $026188 data
	dc.b $02,$00,$02,$32,$02,$5E,$02,$84,$02,$A4,$02,$BE,$02,$D2,$02,$E0	; $026198 data
Frame_224E16:
	dc.b $00,$08,$C0,$05,$00,$10,$FF,$F8,$D0,$05,$00,$10,$FF,$F8,$E0,$05	; $0261A8 data
	dc.b $00,$10,$FF,$F8,$F0,$05,$00,$10,$FF,$F8,$00,$05,$00,$10,$FF,$F8	; $0261B8 data
	dc.b $10,$05,$00,$10,$FF,$F8,$20,$05,$00,$10,$FF,$F8,$30,$05,$00,$10	; $0261C8 data
	dc.b $FF,$F8	; $0261D8 data
Frame_224E48:
	dc.b $00,$07,$D0,$05,$00,$10,$FF,$F8,$E0,$05,$00,$10,$FF,$F8,$F0,$05	; $0261DA data
	dc.b $00,$10,$FF,$F8,$00,$05,$00,$10,$FF,$F8,$10,$05,$00,$10,$FF,$F8	; $0261EA data
	dc.b $20,$05,$00,$10,$FF,$F8,$30,$05,$00,$10,$FF,$F8	; $0261FA data
Frame_224E74:
	dc.b $00,$06,$E0,$05,$00,$10,$FF,$F8,$F0,$05,$00,$10,$FF,$F8,$00,$05	; $026206 data
	dc.b $00,$10,$FF,$F8,$10,$05,$00,$10,$FF,$F8,$20,$05,$00,$10,$FF,$F8	; $026216 data
	dc.b $30,$05,$00,$10,$FF,$F8	; $026226 data
Frame_224E9A:
	dc.b $00,$05,$F0,$05,$00,$10,$FF,$F8,$00,$05,$00,$10,$FF,$F8,$10,$05	; $02622C data
	dc.b $00,$10,$FF,$F8,$20,$05,$00,$10,$FF,$F8,$30,$05,$00,$10,$FF,$F8	; $02623C data
Frame_224EBA:
	dc.b $00,$04,$00,$05,$00,$10,$FF,$F8,$10,$05,$00,$10,$FF,$F8,$20,$05	; $02624C data
	dc.b $00,$10,$FF,$F8,$30,$05,$00,$10,$FF,$F8	; $02625C data
Frame_224ED4:
	dc.b $00,$03,$10,$05,$00,$10,$FF,$F8,$20,$05,$00,$10,$FF,$F8,$30,$05	; $026266 data
	dc.b $00,$10,$FF,$F8	; $026276 data
Frame_224EE8:
	dc.b $00,$02,$20,$05,$00,$10,$FF,$F8,$30,$05,$00,$10,$FF,$F8	; $02627A data
Frame_224EF6:
	dc.b $00,$01,$30,$05,$00,$10,$FF,$F8	; $026288 data
Frame_224EFE:
	dc.b $00,$08,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $026290 data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00	; $0262A0 data
	dc.b $F8,$05,$00,$10,$00,$10,$F8,$05,$00,$10,$00,$20,$F8,$05,$00,$10	; $0262B0 data
	dc.b $00,$30	; $0262C0 data
Frame_224F30:
	dc.b $00,$07,$F8,$05,$00,$10,$FF,$D0,$F8,$05,$00,$10,$FF,$E0,$F8,$05	; $0262C2 data
	dc.b $00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00,$F8,$05,$00,$10,$00,$10	; $0262D2 data
	dc.b $F8,$05,$00,$10,$00,$20,$F8,$05,$00,$10,$00,$30	; $0262E2 data
Frame_224F5C:
	dc.b $00,$06,$F8,$05,$00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05	; $0262EE data
	dc.b $00,$10,$00,$00,$F8,$05,$00,$10,$00,$10,$F8,$05,$00,$10,$00,$20	; $0262FE data
	dc.b $F8,$05,$00,$10,$00,$30	; $02630E data
Frame_224F82:
	dc.b $00,$05,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00,$F8,$05	; $026314 data
	dc.b $00,$10,$00,$10,$F8,$05,$00,$10,$00,$20,$F8,$05,$00,$10,$00,$30	; $026324 data
Frame_224FA2:
	dc.b $00,$04,$F8,$05,$00,$10,$00,$00,$F8,$05,$00,$10,$00,$10,$F8,$05	; $026334 data
	dc.b $00,$10,$00,$20,$F8,$05,$00,$10,$00,$30	; $026344 data
Frame_224FBC:
	dc.b $00,$03,$F8,$05,$00,$10,$00,$10,$F8,$05,$00,$10,$00,$20,$F8,$05	; $02634E data
	dc.b $00,$10,$00,$30	; $02635E data
Frame_224FD0:
	dc.b $00,$02,$F8,$05,$00,$10,$00,$20,$F8,$05,$00,$10,$00,$30	; $026362 data
Frame_224FDE:
	dc.b $00,$01,$F8,$05,$00,$10,$00,$30	; $026370 data
Frame_224FE6:
	dc.b $00,$08,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $026378 data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00	; $026388 data
	dc.b $F8,$05,$00,$10,$00,$10,$F8,$05,$00,$10,$00,$20,$F8,$05,$00,$10	; $026398 data
	dc.b $00,$30	; $0263A8 data
Frame_225018:
	dc.b $00,$07,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $0263AA data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00	; $0263BA data
	dc.b $F8,$05,$00,$10,$00,$10,$F8,$05,$00,$10,$00,$20	; $0263CA data
Frame_225044:
	dc.b $00,$06,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $0263D6 data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00	; $0263E6 data
	dc.b $F8,$05,$00,$10,$00,$10	; $0263F6 data
Frame_22506A:
	dc.b $00,$05,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $0263FC data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0,$F8,$05,$00,$10,$00,$00	; $02640C data
Frame_22508A:
	dc.b $00,$04,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $02641C data
	dc.b $00,$10,$FF,$E0,$F8,$05,$00,$10,$FF,$F0	; $02642C data
Frame_2250A4:
	dc.b $00,$03,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0,$F8,$05	; $026436 data
	dc.b $00,$10,$FF,$E0	; $026446 data
Frame_2250B8:
	dc.b $00,$02,$F8,$05,$00,$10,$FF,$C0,$F8,$05,$00,$10,$FF,$D0	; $02644A data
Frame_2250C6:
	dc.b $00,$01,$F8,$05,$00,$10,$FF,$C0	; $026458 data
byte_026460:
	dc.b $10,$00,$0A,$00	; $026460 data
Obj_LBZPlayerLauncher:
	move.l	#$266DE,$C(a0)	; $026464
	move.w	#$43C3,$A(a0)	; $02646C
	ori.b	#$4,$4(a0)	; $026472
	move.b	#$20,$7(a0)	; $026478
	move.w	#$80,$8(a0)	; $02647E
	move.b	$2C(a0),d0	; $026484
	andi.w	#$2,d0	; $026488
	move.w	byte_026460(pc,d0.w),$34(a0)	; $02648C
	move.l	#loc_026498,(a0)	; $026492
loc_026498:
	move.w	$10(a0),d0	; $026498
	move.w	d0,d1	; $02649C
	subi.w	#$10,d0	; $02649E
	addi.w	#$10,d1	; $0264A2
	move.w	$14(a0),d2	; $0264A6
	move.w	d2,d3	; $0264AA
	subi.w	#$10,d2	; $0264AC
	addi.w	#$10,d3	; $0264B0
	lea	(PLAYER_1).w,a1	; $0264B4
	btst	#$1,$2A(a1)	; $0264B8
	bne.s	loc_0264EC	; $0264BE
	move.w	$10(a1),d4	; $0264C0
	cmp.w	d0,d4	; $0264C4
	bcs.w	loc_0264EC	; $0264C6
	cmp.w	d1,d4	; $0264CA
	bcc.w	loc_0264EC	; $0264CC
	move.w	$14(a1),d4	; $0264D0
	cmp.w	d2,d4	; $0264D4
	bcs.w	loc_0264EC	; $0264D6
	cmp.w	d3,d4	; $0264DA
	bcc.w	loc_0264EC	; $0264DC
	move.w	d0,-(a7)	; $0264E0
	lea	$38(a0),a2	; $0264E2
	bsr.w	sub_026526	; $0264E6
	move.w	(a7)+,d0	; $0264EA
loc_0264EC:
	lea	(PLAYER_2).w,a1	; $0264EC
	btst	#$1,$2A(a1)	; $0264F0
	bne.s	loc_026520	; $0264F6
	move.w	$10(a1),d4	; $0264F8
	cmp.w	d0,d4	; $0264FC
	bcs.w	loc_026520	; $0264FE
	cmp.w	d1,d4	; $026502
	bcc.w	loc_026520	; $026504
	move.w	$14(a1),d4	; $026508
	cmp.w	d2,d4	; $02650C
	bcs.w	loc_026520	; $02650E
	cmp.w	d3,d4	; $026512
	bcc.w	loc_026520	; $026514
	lea	$3A(a0),a2	; $026518
	bsr.w	sub_026526	; $02651C
loc_026520:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $026520
sub_026526:
	tst.w	(a2)	; $026526
	bne.s	loc_026554	; $026528
	move.l	a1,-(a7)	; $02652A
	jsr	(Create_New_Sprite3_01B458).l	; $02652C
	bne.w	loc_026552	; $026532
	move.l	#loc_0265D0,(a1)	; $026536
	move.w	$10(a0),$10(a1)	; $02653C
	move.w	$14(a0),$14(a1)	; $026542
	move.b	$4(a0),$4(a1)	; $026548
	move.w	a2,$3C(a1)	; $02654E
loc_026552:
	movea.l	(a7)+,a1	; $026552
loc_026554:
	addq.w	#1,(a2)	; $026554
	cmpi.w	#$4,(a2)	; $026556
	beq.s	loc_026578	; $02655A
	move.w	$18(a1),d0	; $02655C
	btst	#$0,$4(a0)	; $026560
	beq.s	loc_02656A	; $026566
	neg.w	d0	; $026568
loc_02656A:
	tst.w	d0	; $02656A
	bpl.s	locret_026576	; $02656C
	asr.w	$1C(a1)	; $02656E
	asr.w	$18(a1)	; $026572
locret_026576:
	rts	; $026576
loc_026578:
	move.w	$18(a1),d0	; $026578
	btst	#$0,$2A(a0)	; $02657C
	beq.s	loc_026586	; $026582
	neg.w	d0	; $026584
loc_026586:
	cmpi.w	#$1000,d0	; $026586
	bge.s	loc_0265C8	; $02658A
	move.w	$34(a0),$18(a1)	; $02658C
	bclr	#$0,$2A(a1)	; $026592
	btst	#$0,$2A(a0)	; $026598
	beq.s	loc_0265AA	; $02659E
	bset	#$0,$2A(a1)	; $0265A0
	neg.w	$18(a1)	; $0265A6
loc_0265AA:
	move.w	#$F,$32(a1)	; $0265AA
	move.w	$18(a1),$1C(a1)	; $0265B0
	bclr	#$5,$2A(a0)	; $0265B6
	bclr	#$6,$2A(a0)	; $0265BC
	bclr	#$5,$2A(a1)	; $0265C2
loc_0265C8:
	moveq	#-$4F,d0	; $0265C8
	jmp	(loc_00160A).l	; $0265CA
loc_0265D0:
	move.l	#$266DE,$C(a0)	; $0265D0
	move.w	#$43C3,$A(a0)	; $0265D8
	ori.b	#$4,$4(a0)	; $0265DE
	move.b	#$8,$7(a0)	; $0265E4
	move.w	#$80,$8(a0)	; $0265EA
	move.w	$10(a0),$30(a0)	; $0265F0
	addi.w	#$10,$14(a0)	; $0265F6
	move.w	$14(a0),$32(a0)	; $0265FC
	move.b	#$1,$22(a0)	; $026602
	move.b	#$80,$40(a0)	; $026608
	bset	#$6,$4(a0)	; $02660E
	move.w	#$4,$16(a0)	; $026614
	move.l	#loc_026620,(a0)	; $02661A
loc_026620:
	move.w	$36(a0),d0	; $026620
	move.w	off_026636(pc,d0.w),d1	; $026624
	jsr	off_026636(pc,d1.w)	; $026628
	bsr.w	sub_02666C	; $02662C
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $026630
off_026636:
	dc.w loc_02663A-off_026636	; $026636
	dc.w loc_026656-off_026636	; $026638
loc_02663A:
	addi.b	#$10,$40(a0)	; $02663A
	cmpi.b	#$D0,$40(a0)	; $026640
	bne.s	locret_026654	; $026646
	movea.w	$3C(a0),a2	; $026648
	move.w	#$0,(a2)	; $02664C
	addq.w	#2,$36(a0)	; $026650
locret_026654:
	rts	; $026654
loc_026656:
	subi.b	#$4,$40(a0)	; $026656
	cmpi.b	#$80,$40(a0)	; $02665C
	bne.s	locret_02666A	; $026662
	move.w	#$7F00,$30(a0)	; $026664
locret_02666A:
	rts	; $02666A
sub_02666C:
	move.b	$40(a0),d0	; $02666C
	btst	#$0,$4(a0)	; $026670
	beq.s	loc_02667E	; $026676
	neg.b	d0	; $026678
	addi.b	#$80,d0	; $02667A
loc_02667E:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02667E
	move.w	$32(a0),d2	; $026684
	move.w	$30(a0),d3	; $026688
	moveq	#$0,d6	; $02668C
	move.w	$16(a0),d6	; $02668E
	subq.w	#1,d6	; $026692
	bcs.s	locret_0266DC	; $026694
	swap	d0	; $026696
	swap	d1	; $026698
	asr.l	#4,d0	; $02669A
	asr.l	#4,d1	; $02669C
	moveq	#$0,d4	; $02669E
	moveq	#$0,d5	; $0266A0
	add.l	d0,d4	; $0266A2
	add.l	d1,d5	; $0266A4
	lea	$18(a0),a2	; $0266A6
loc_0266AA:
	movem.l	d4/d5,-(a7)	; $0266AA
	swap	d4	; $0266AE
	swap	d5	; $0266B0
	add.w	d2,d4	; $0266B2
	add.w	d3,d5	; $0266B4
	move.w	d5,(a2)+	; $0266B6
	move.w	d4,(a2)+	; $0266B8
	movem.l	(a7)+,d4/d5	; $0266BA
	add.l	d0,d4	; $0266BE
	add.l	d1,d5	; $0266C0
	addq.w	#1,a2	; $0266C2
	move.b	#$1,(a2)+	; $0266C4
	dbf	d6,loc_0266AA	; $0266C8
	swap	d4	; $0266CC
	swap	d5	; $0266CE
	add.w	d2,d4	; $0266D0
	add.w	d3,d5	; $0266D2
	move.w	d5,$10(a0)	; $0266D4
	move.w	d4,$14(a0)	; $0266D8
locret_0266DC:
	rts	; $0266DC
Map_LBZPlayerLauncher:
	dc.b $00,$04,$00,$18	; $0266DE data
Frame_225350:
	dc.b $00,$03,$F8,$05,$00,$14,$FF,$E0,$F8,$0D,$00,$18,$FF,$F0,$F8,$05	; $0266E2 data
	dc.b $08,$14,$00,$10	; $0266F2 data
Frame_225364:
	dc.b $00,$01,$F8,$05,$00,$20,$FF,$F8	; $0266F6 data
sub_0266FE:
	move.l	#$267E0,$C(a1)	; $0266FE
	move.w	#$43AC,$A(a1)	; $026706
	move.b	#$10,$7(a1)	; $02670C
	move.b	#$10,$6(a1)	; $026712
	ori.b	#$4,$4(a1)	; $026718
	move.w	#$200,$8(a1)	; $02671E
	rts	; $026724
Obj_LBZFlameThrower:
	movea.l	a0,a1	; $026726
	bsr.s	sub_0266FE	; $026728
	move.l	#loc_026730,(a0)	; $02672A
loc_026730:
	move.b	($FFFFFE0F).w,d0	; $026730
	add.b	$2C(a0),d0	; $026734
	andi.b	#$7F,d0	; $026738
	bne.s	loc_026790	; $02673C
	jsr	(Create_New_Sprite3_01B458).l	; $02673E
	bne.w	loc_026790	; $026744
	move.l	#loc_0267B4,(a1)	; $026748
	bsr.s	sub_0266FE	; $02674E
	move.w	$10(a0),$10(a1)	; $026750
	move.w	$14(a0),$14(a1)	; $026756
	move.b	$2A(a0),$2A(a1)	; $02675C
	move.b	#$9D,$28(a1)	; $026762
	bset	#$4,$2B(a1)	; $026768
	addi.w	#$40,$10(a1)	; $02676E
	btst	#$0,$2A(a0)	; $026774
	beq.s	loc_026782	; $02677A
	subi.w	#$80,$10(a1)	; $02677C
loc_026782:
	tst.b	$4(a0)	; $026782
	bpl.s	loc_026790	; $026786
	moveq	#$43,d0	; $026788
	jsr	(loc_00160A).l	; $02678A
loc_026790:
	moveq	#$0,d1	; $026790
	move.b	$7(a0),d1	; $026792
	addi.w	#$B,d1	; $026796
	moveq	#$0,d2	; $02679A
	move.b	$6(a0),d2	; $02679C
	move.w	d2,d3	; $0267A0
	addq.w	#1,d3	; $0267A2
	move.w	$10(a0),d4	; $0267A4
	jsr	(SolidObjectFull).l	; $0267A8
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0267AE
loc_0267B4:
	lea	(Ani_LBZFlameThrower).l,a1	; $0267B4
	jsr	(Animate_Sprite_01A5E4).l	; $0267BA
	tst.b	$5(a0)	; $0267C0
	beq.s	loc_0267CC	; $0267C4
	move.w	#$7FFF,$10(a0)	; $0267C6
loc_0267CC:
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $0267CC
Ani_LBZFlameThrower:
	dc.b $00,$02	; $0267D2 data
byte_0267D4:
	dc.b $03,$01,$02,$03,$04,$05,$03,$04,$06,$07,$08,$FC	; $0267D4 data
Map_LBZFlameThrower:
	dc.b $00,$12,$00,$1A,$00,$28,$00,$42,$00,$68,$00,$8E,$00,$B4,$00,$DA	; $0267E0 data
	dc.b $00,$F4	; $0267F0 data
Frame_225460:
	dc.b $00,$01,$F0,$0F,$08,$3B,$FF,$F0	; $0267F2 data
Frame_225468:
	dc.b $00,$02,$FC,$04,$00,$4B,$FF,$D0,$FC,$04,$00,$4D,$FF,$E0	; $0267FA data
Frame_225476:
	dc.b $00,$04,$FC,$04,$00,$4D,$FF,$D0,$FC,$04,$00,$4F,$FF,$E0,$FC,$04	; $026808 data
	dc.b $00,$51,$FF,$F0,$F8,$05,$00,$57,$00,$00	; $026818 data
Frame_225490:
	dc.b $00,$06,$FC,$04,$00,$4B,$FF,$D0,$FC,$04,$00,$4D,$FF,$E0,$FC,$04	; $026822 data
	dc.b $00,$4F,$FF,$F0,$FC,$04,$00,$51,$00,$00,$F8,$05,$00,$53,$00,$10	; $026832 data
	dc.b $F8,$05,$00,$57,$00,$20	; $026842 data
Frame_2254B6:
	dc.b $00,$06,$FC,$04,$10,$4B,$FF,$D0,$FC,$04,$10,$4D,$FF,$E0,$FC,$04	; $026848 data
	dc.b $10,$4F,$FF,$F0,$FC,$04,$10,$51,$00,$00,$F8,$05,$10,$53,$00,$10	; $026858 data
	dc.b $F8,$05,$10,$57,$00,$20	; $026868 data
Frame_2254DC:
	dc.b $00,$06,$FC,$04,$00,$4D,$FF,$D0,$FC,$04,$00,$4F,$FF,$E0,$FC,$04	; $02686E data
	dc.b $00,$51,$FF,$F0,$F8,$05,$00,$53,$00,$00,$F8,$05,$18,$53,$00,$10	; $02687E data
	dc.b $F8,$05,$00,$5B,$00,$20	; $02688E data
Frame_225502:
	dc.b $00,$06,$FC,$04,$10,$4D,$FF,$D0,$FC,$04,$10,$4F,$FF,$E0,$FC,$04	; $026894 data
	dc.b $10,$51,$FF,$F0,$F8,$05,$10,$53,$00,$00,$F8,$05,$08,$53,$00,$10	; $0268A4 data
	dc.b $F8,$05,$10,$5B,$00,$20	; $0268B4 data
Frame_225528:
	dc.b $00,$04,$FC,$04,$00,$4B,$FF,$F0,$FC,$04,$00,$4D,$00,$00,$FC,$04	; $0268BA data
	dc.b $00,$4F,$00,$10,$F8,$05,$00,$5B,$00,$20	; $0268CA data
Frame_225542:
	dc.b $00,$02,$FC,$04,$00,$4B,$00,$10,$FC,$04,$00,$5F,$00,$20	; $0268D4 data
LBZRideGrapple_Range:
	dc.b $0A,$08,$0C,$78,$12,$08,$14,$F8,$1A,$08,$1B,$B8,$1C,$48,$20,$78	; $0268E2 data
	dc.b $26,$88,$28,$78,$29,$88,$2D,$F8,$2F,$88,$31,$78,$0E,$68,$10,$98	; $0268F2 data
	dc.b $0C,$E8,$14,$98,$0E,$68,$13,$98,$20,$E8,$24,$18,$2B,$08,$2E,$98	; $026902 data
	dc.b $39,$E8,$3C,$98	; $026912 data
Obj_LBZRideGrapple:
	move.b	#$4,$4(a0)	; $026916
	move.b	#$10,$7(a0)	; $02691C
	move.w	#$80,$8(a0)	; $026922
	move.b	#$20,$6(a0)	; $026928
	move.w	$10(a0),$38(a0)	; $02692E
	move.b	$2C(a0),d0	; $026934
	andi.w	#$7F,d0	; $026938
	lsl.w	#2,d0	; $02693C
	move.l	LBZRideGrapple_Range(pc,d0.w),$34(a0)	; $02693E
	move.l	#$26D86,$C(a0)	; $026944
	move.w	#$2433,$A(a0)	; $02694C
	jsr	(Create_New_Sprite3_01B458).l	; $026952
	bne.s	loc_0269BC	; $026958
	move.l	#loc_026AE4,(a1)	; $02695A
	move.w	$10(a0),$10(a1)	; $026960
	move.w	$14(a0),$14(a1)	; $026966
	move.l	$C(a0),$C(a1)	; $02696C
	move.w	$A(a0),$A(a1)	; $026972
	move.b	$4(a0),$4(a1)	; $026978
	move.w	$8(a0),$8(a1)	; $02697E
	bset	#$6,$4(a1)	; $026984
	move.b	#$10,$7(a1)	; $02698A
	move.b	#$20,$6(a1)	; $026990
	moveq	#$6,d1	; $026996
	move.w	d1,$16(a1)	; $026998
	subq.b	#1,d1	; $02699C
	lea	$18(a1),a2	; $02699E
loc_0269A2:
	move.w	$10(a1),(a2)+	; $0269A2
	move.w	$14(a1),(a2)+	; $0269A6
	move.w	#$1,(a2)+	; $0269AA
	dbf	d1,loc_0269A2	; $0269AE
	move.b	#$2,$22(a1)	; $0269B2
	move.w	a1,$3C(a0)	; $0269B8
loc_0269BC:
	move.l	#loc_0269C2,(a0)	; $0269BC
loc_0269C2:
	bsr.w	sub_026C84	; $0269C2
	bsr.w	sub_026AEA	; $0269C6
	tst.w	$30(a0)	; $0269CA
	beq.s	loc_0269DE	; $0269CE
	cmpi.w	#$28,$3A(a0)	; $0269D0
	bne.s	loc_0269DE	; $0269D6
	move.l	#loc_026A32,(a0)	; $0269D8
loc_0269DE:
	move.w	$10(a0),d0	; $0269DE
	andi.w	#$FF80,d0	; $0269E2
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0269E6
	cmpi.w	#$280,d0	; $0269EA
	bhi.w	loc_0269F8	; $0269EE
	jmp	(Draw_Sprite_01A5CE).l	; $0269F2
loc_0269F8:
	move.w	$38(a0),d0	; $0269F8
	andi.w	#$FF80,d0	; $0269FC
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $026A00
	cmpi.w	#$280,d0	; $026A04
	bhi.w	loc_026A12	; $026A08
	jmp	(Draw_Sprite_01A5CE).l	; $026A0C
loc_026A12:
	move.w	$48(a0),d0	; $026A12
	beq.s	loc_026A1E	; $026A16
	movea.w	d0,a2	; $026A18
	bclr	#$7,(a2)	; $026A1A
loc_026A1E:
	move.w	$3C(a0),d0	; $026A1E
	beq.s	loc_026A2C	; $026A22
	movea.w	d0,a1	; $026A24
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $026A26
loc_026A2C:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $026A2C
loc_026A32:
	jsr	(MoveSprite2_01A5A4).l	; $026A32
	btst	#$0,$2A(a0)	; $026A38
	beq.s	loc_026A54	; $026A3E
	subi.w	#$20,$18(a0)	; $026A40
	tst.w	$18(a0)	; $026A46
	bmi.s	loc_026A66	; $026A4A
	subi.w	#$60,$18(a0)	; $026A4C
	bra.s	loc_026A66	; $026A52
loc_026A54:
	addi.w	#$20,$18(a0)	; $026A54
	tst.w	$18(a0)	; $026A5A
	bpl.s	loc_026A66	; $026A5E
	addi.w	#$60,$18(a0)	; $026A60
loc_026A66:
	move.w	$10(a0),d0	; $026A66
	move.w	$34(a0),d1	; $026A6A
	cmp.w	d1,d0	; $026A6E
	bhi.s	loc_026A84	; $026A70
	move.w	d1,$10(a0)	; $026A72
	bsr.s	sub_026AAA	; $026A76
	tst.w	$18(a0)	; $026A78
	bpl.s	loc_026A84	; $026A7C
	move.w	#$0,$18(a0)	; $026A7E
loc_026A84:
	move.w	$36(a0),d1	; $026A84
	cmp.w	d1,d0	; $026A88
	bcs.s	loc_026A9E	; $026A8A
	move.w	d1,$10(a0)	; $026A8C
	bsr.s	sub_026AAA	; $026A90
	tst.w	$18(a0)	; $026A92
	bmi.s	loc_026A9E	; $026A96
	move.w	#$0,$18(a0)	; $026A98
loc_026A9E:
	bsr.w	sub_026C84	; $026A9E
	bsr.w	sub_026AEA	; $026AA2
	bra.w	loc_0269DE	; $026AA6
sub_026AAA:
	tst.b	$2C(a0)	; $026AAA
	bmi.s	locret_026AE2	; $026AAE
	lea	$30(a0),a2	; $026AB0
	lea	(PLAYER_1).w,a1	; $026AB4
	bsr.s	sub_026AC0	; $026AB8
	lea	(PLAYER_2).w,a1	; $026ABA
	addq.w	#1,a2	; $026ABE
sub_026AC0:
	tst.b	(a2)	; $026AC0
	beq.s	locret_026AE2	; $026AC2
	move.w	$18(a0),$18(a1)	; $026AC4
	move.w	#$0,$1A(a1)	; $026ACA
	bset	#$1,$2A(a1)	; $026AD0
	clr.b	$2E(a1)	; $026AD6
	clr.b	(a2)	; $026ADA
	move.b	#$3C,$2(a2)	; $026ADC
locret_026AE2:
	rts	; $026AE2
loc_026AE4:
	jmp	(Draw_Sprite_01A5CE).l	; $026AE4
sub_026AEA:
	movea.w	$3C(a0),a3	; $026AEA
	lea	$31(a0),a2	; $026AEE
	lea	(PLAYER_2).w,a1	; $026AF2
	move.w	(CTRL_2_HELD).w,d0	; $026AF6
	bsr.s	sub_026B06	; $026AFA
	lea	(PLAYER_1).w,a1	; $026AFC
	subq.w	#1,a2	; $026B00
	move.w	(CTRL_1_HELD).w,d0	; $026B02
sub_026B06:
	tst.b	(a2)	; $026B06
	beq.w	loc_026BFA	; $026B08
	tst.b	$4(a1)	; $026B0C
	bpl.s	loc_026B6E	; $026B10
	cmpi.b	#$4,$5(a1)	; $026B12
	bcc.s	loc_026B6E	; $026B18
	andi.b	#$70,d0	; $026B1A
	beq.w	loc_026B7C	; $026B1E
	clr.b	$2E(a1)	; $026B22
	clr.b	(a2)	; $026B26
	move.b	#$12,$2(a2)	; $026B28
	andi.w	#$F00,d0	; $026B2E
	beq.w	loc_026B3C	; $026B32
	move.b	#$3C,$2(a2)	; $026B36
loc_026B3C:
	move.w	$18(a0),$18(a1)	; $026B3C
	move.w	#$FC80,$1A(a1)	; $026B42
	bset	#$1,$2A(a1)	; $026B48
	move.b	#$1,$40(a1)	; $026B4E
	move.b	#$E,$1E(a1)	; $026B54
	move.b	#$7,$1F(a1)	; $026B5A
	move.b	#$2,$20(a1)	; $026B60
	bset	#$2,$2A(a1)	; $026B66
	rts	; $026B6C
loc_026B6E:
	clr.b	$2E(a1)	; $026B6E
	clr.b	(a2)	; $026B72
	move.b	#$3C,$2(a2)	; $026B74
	rts	; $026B7A
loc_026B7C:
	btst	#$A,d0	; $026B7C
	beq.s	loc_026B88	; $026B80
	bset	#$0,$2A(a1)	; $026B82
loc_026B88:
	btst	#$B,d0	; $026B88
	beq.s	loc_026B94	; $026B8C
	bclr	#$0,$2A(a1)	; $026B8E
loc_026B94:
	move.b	$2A(a1),$2A(a0)	; $026B94
	move.b	$2A(a1),d0	; $026B9A
	andi.b	#$1,d0	; $026B9E
	andi.b	#$FE,$4(a1)	; $026BA2
	or.b	d0,$4(a1)	; $026BA8
	move.w	$10(a3),$10(a1)	; $026BAC
	move.w	$14(a3),$14(a1)	; $026BB2
	addi.w	#$24,$14(a1)	; $026BB8
loc_026BBE:
	moveq	#$0,d0	; $026BBE
	move.b	$26(a0),d0	; $026BC0
	btst	#$0,$2A(a1)	; $026BC4
	beq.s	loc_026BCE	; $026BCA
	neg.b	d0	; $026BCC
loc_026BCE:
	addq.b	#8,d0	; $026BCE
	lsr.w	#4,d0	; $026BD0
	move.b	byte_026BEA(pc,d0.w),$22(a1)	; $026BD2
	moveq	#$0,d0	; $026BD8
	move.b	$22(a1),d0	; $026BDA
	move.l	a2,-(a7)	; $026BDE
	jsr	(loc_0137B2).l	; $026BE0
	movea.l	(a7)+,a2	; $026BE6
	rts	; $026BE8
byte_026BEA:
	dc.b $91,$91,$90,$90,$90,$90,$90,$90,$92,$92,$92,$92,$92,$92,$91,$91	; $026BEA data
loc_026BFA:
	tst.b	$2(a2)	; $026BFA
	beq.s	loc_026C08	; $026BFE
	subq.b	#1,$2(a2)	; $026C00
	bne.w	locret_026C82	; $026C04
loc_026C08:
	move.w	$10(a1),d0	; $026C08
	sub.w	$10(a0),d0	; $026C0C
	addi.w	#$10,d0	; $026C10
	cmpi.w	#$20,d0	; $026C14
	bcc.w	locret_026C82	; $026C18
	move.w	$14(a1),d1	; $026C1C
	sub.w	$14(a0),d1	; $026C20
	subi.w	#$18,d1	; $026C24
	cmpi.w	#$18,d1	; $026C28
	bcc.w	locret_026C82	; $026C2C
	tst.b	$2E(a1)	; $026C30
	bne.s	locret_026C82	; $026C34
	cmpi.b	#$4,$5(a1)	; $026C36
	bcc.s	locret_026C82	; $026C3C
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $026C3E
	bne.s	locret_026C82	; $026C42
	move.b	$2A(a1),$2A(a0)	; $026C44
	clr.w	$18(a1)	; $026C4A
	clr.w	$1A(a1)	; $026C4E
	clr.w	$1C(a1)	; $026C52
	move.w	$10(a0),$10(a1)	; $026C56
	move.w	$14(a0),$14(a1)	; $026C5C
	addi.w	#$24,$14(a1)	; $026C62
	move.b	#$14,$20(a1)	; $026C68
	move.b	#$0,$3D(a1)	; $026C6E
	move.b	#$3,$2E(a1)	; $026C74
	move.b	#$1,(a2)	; $026C7A
	bra.w	loc_026BBE	; $026C7E
locret_026C82:
	rts	; $026C82
sub_026C84:
	tst.w	$30(a0)	; $026C84
	beq.s	loc_026C98	; $026C88
	move.w	$3A(a0),d2	; $026C8A
	cmpi.w	#$28,d2	; $026C8E
	beq.s	loc_026CBE	; $026C92
	addq.w	#1,d2	; $026C94
	bra.s	loc_026CBA	; $026C96
loc_026C98:
	move.w	$3A(a0),d2	; $026C98
	beq.s	loc_026CA2	; $026C9C
	subq.w	#1,d2	; $026C9E
	bne.s	loc_026CBA	; $026CA0
loc_026CA2:
	clr.w	$26(a0)	; $026CA2
	clr.b	$40(a0)	; $026CA6
	clr.w	$3E(a0)	; $026CAA
	move.w	#$0,$18(a0)	; $026CAE
	move.l	#loc_0269C2,(a0)	; $026CB4
loc_026CBA:
	move.w	d2,$3A(a0)	; $026CBA
loc_026CBE:
	mulu.w	#$33,d2	; $026CBE
	move.w	$18(a0),d0	; $026CC2
	bne.s	loc_026D02	; $026CC6
	tst.b	$40(a0)	; $026CC8
	bne.s	loc_026CE8	; $026CCC
	move.w	$3E(a0),d1	; $026CCE
	addi.w	#$40,d1	; $026CD2
	move.w	d1,$3E(a0)	; $026CD6
	add.w	d1,$26(a0)	; $026CDA
	bmi.s	loc_026D00	; $026CDE
	move.b	#$1,$40(a0)	; $026CE0
	bra.s	loc_026D00	; $026CE6
loc_026CE8:
	move.w	$3E(a0),d1	; $026CE8
	subi.w	#$40,d1	; $026CEC
	move.w	d1,$3E(a0)	; $026CF0
	add.w	d1,$26(a0)	; $026CF4
	bpl.s	loc_026D00	; $026CF8
	move.b	#$0,$40(a0)	; $026CFA
loc_026D00:
	bra.s	loc_026D42	; $026D00
loc_026D02:
	neg.w	d0	; $026D02
	asl.w	#2,d0	; $026D04
	sub.w	$26(a0),d0	; $026D06
	bge.s	loc_026D1C	; $026D0A
	cmpi.w	#$D000,$26(a0)	; $026D0C
	ble.s	loc_026D1C	; $026D12
	subi.w	#$180,$26(a0)	; $026D14
	bra.s	loc_026D2A	; $026D1A
loc_026D1C:
	cmpi.w	#$3000,$26(a0)	; $026D1C
	bge.s	loc_026D2A	; $026D22
	addi.w	#$180,$26(a0)	; $026D24
loc_026D2A:
	move.b	#$0,$40(a0)	; $026D2A
	tst.w	$18(a0)	; $026D30
	bpl.s	loc_026D3C	; $026D34
	move.b	#$1,$40(a0)	; $026D36
loc_026D3C:
	move.w	#$0,$3E(a0)	; $026D3C
loc_026D42:
	move.b	$26(a0),d0	; $026D42
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $026D46
	muls.w	d2,d0	; $026D4C
	muls.w	d2,d1	; $026D4E
	move.l	$10(a0),d2	; $026D50
	move.l	$14(a0),d3	; $026D54
	movea.w	$3C(a0),a1	; $026D58
	moveq	#$5,d4	; $026D5C
	lea	$18(a1),a2	; $026D5E
loc_026D62:
	swap	d2	; $026D62
	swap	d3	; $026D64
	move.w	d2,(a2)+	; $026D66
	move.w	d3,(a2)+	; $026D68
	addq.w	#2,a2	; $026D6A
	swap	d2	; $026D6C
	swap	d3	; $026D6E
	add.l	d0,d2	; $026D70
	add.l	d1,d3	; $026D72
	dbf	d4,loc_026D62	; $026D74
	move.w	$36(a1),$10(a1)	; $026D78
	move.w	$38(a1),$14(a1)	; $026D7E
	rts	; $026D84
Map_LBZRideGrapple:
	dc.b $00,$06,$00,$0E,$00,$16	; $026D86 data
word_026D8C:
	dc.b $00,$01,$F0,$05,$00,$00,$FF,$F8	; $026D8C data
word_026D94:
	dc.b $00,$01,$FC,$00,$00,$04,$FF,$FC	; $026D94 data
word_026D9C:
	dc.b $00,$01,$00,$05,$00,$05,$FF,$F8	; $026D9C data
Obj_LBZCupElevator:
	move.l	#$2752C,$C(a0)	; $026DA4
	move.w	#$440D,$A(a0)	; $026DAC
	move.b	#$4,$4(a0)	; $026DB2
	move.w	#$80,$8(a0)	; $026DB8
	move.b	#$20,$7(a0)	; $026DBE
	move.b	#$10,$6(a0)	; $026DC4
	move.w	$10(a0),$30(a0)	; $026DCA
	move.w	$14(a0),$32(a0)	; $026DD0
	jsr	(Create_New_Sprite3_01B458).l	; $026DD6
	bne.w	loc_026E90	; $026DDC
	move.l	#Obj_LBZCupElevatorAttach,(a1)	; $026DE0
	move.l	#$2752C,$C(a1)	; $026DE6
	move.w	#$440D,$A(a1)	; $026DEE
	move.b	#$4,$4(a1)	; $026DF4
	move.w	#$80,$8(a1)	; $026DFA
	move.b	#$20,$7(a1)	; $026E00
	move.b	#$10,$6(a1)	; $026E06
	move.w	$10(a0),$10(a1)	; $026E0C
	move.w	$10(a0),$30(a1)	; $026E12
	move.w	$14(a0),$14(a1)	; $026E18
	move.b	#$1,$22(a1)	; $026E1E
	addi.w	#$18,$10(a1)	; $026E24
	btst	#$0,$2A(a0)	; $026E2A
	bne.s	loc_026E38	; $026E30
	subi.w	#$30,$10(a1)	; $026E32
loc_026E38:
	move.w	a0,$40(a1)	; $026E38
	move.w	a1,$42(a0)	; $026E3C
	jsr	(Create_New_Sprite3_01B458).l	; $026E40
	bne.w	loc_026E90	; $026E46
	move.l	#Obj_LBZCupElevatorBase,(a1)	; $026E4A
	move.l	#$2752C,$C(a1)	; $026E50
	move.w	#$440D,$A(a1)	; $026E58
	move.b	#$4,$4(a1)	; $026E5E
	move.w	#$100,$8(a1)	; $026E64
	move.b	#$20,$7(a1)	; $026E6A
	move.b	#$10,$6(a1)	; $026E70
	move.w	$10(a0),$10(a1)	; $026E76
	move.w	$14(a0),$14(a1)	; $026E7C
	move.b	#$2,$22(a1)	; $026E82
	move.w	a0,$40(a1)	; $026E88
	move.w	a1,$40(a0)	; $026E8C
loc_026E90:
	moveq	#$0,d0	; $026E90
	move.b	$2C(a0),d0	; $026E92
	andi.w	#$F,d0	; $026E96
	lsl.w	#5,d0	; $026E9A
	move.w	d0,d1	; $026E9C
	add.w	d0,d0	; $026E9E
	add.w	d1,d0	; $026EA0
	move.w	d0,$38(a0)	; $026EA2
	move.w	#$0,$26(a0)	; $026EA6
	addi.w	#$40,$10(a0)	; $026EAC
	btst	#$0,$2A(a0)	; $026EB2
	bne.s	loc_026EC6	; $026EB8
	subi.w	#$80,$10(a0)	; $026EBA
	move.w	#$8080,$26(a0)	; $026EC0
loc_026EC6:
	move.b	$2C(a0),d1	; $026EC6
	andi.w	#$70,d1	; $026ECA
	beq.s	loc_026EEC	; $026ECE
	move.w	d0,$3A(a0)	; $026ED0
	add.w	d0,$32(a0)	; $026ED4
	move.w	#$6,$36(a0)	; $026ED8
	btst	#$0,$2C(a0)	; $026EDE
	beq.s	loc_026EEC	; $026EE4
	addi.b	#$80,$27(a0)	; $026EE6
loc_026EEC:
	move.l	#Obj_LBZCupElevatorMain,(a0)	; $026EEC
Obj_LBZCupElevatorMain:
	bsr.w	LBZCupElevator_Action	; $026EF2
	move.w	$10(a0),d4	; $026EF6
	move.b	$26(a0),d0	; $026EFA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $026EFE
	asr.w	#2,d1	; $026F04
	add.w	$30(a0),d1	; $026F06
	move.w	d1,$10(a0)	; $026F0A
	moveq	#$0,d1	; $026F0E
	move.b	$7(a0),d1	; $026F10
	addi.w	#$B,d1	; $026F14
	moveq	#$0,d2	; $026F18
	move.b	$6(a0),d2	; $026F1A
	move.w	d2,d3	; $026F1E
	addq.w	#1,d3	; $026F20
	lea	$3C(a0),a2	; $026F22
	lea	(PLAYER_1).w,a1	; $026F26
	moveq	#$3,d6	; $026F2A
	move.w	(CTRL_1_HELD_LOGICAL).w,d0	; $026F2C
	movem.l	d1/d2/d3/d4,-(a7)	; $026F30
	bsr.w	LBZCupElevator_PlayerControl	; $026F34
	movem.l	(a7)+,d1/d2/d3/d4	; $026F38
	lea	$3D(a0),a2	; $026F3C
	lea	(PLAYER_2).w,a1	; $026F40
	moveq	#$4,d6	; $026F44
	move.w	(CTRL_2_HELD_LOGICAL).w,d0	; $026F46
	bsr.w	LBZCupElevator_PlayerControl	; $026F4A
	bra.w	loc_0272B8	; $026F4E
LBZCupElevator_Action:
	move.w	$36(a0),d0	; $026F52
	move.w	off_026F5E(pc,d0.w),d1	; $026F56
	jmp	off_026F5E(pc,d1.w)	; $026F5A
off_026F5E:
	dc.w LBZCupElev_WaitEnter-off_026F5E	; $026F5E
	dc.w LBZCupElev_MoveUp-off_026F5E	; $026F60
	dc.w LBZCupElev_WaitExit1-off_026F5E	; $026F62
	dc.w LBZCupElev_WaitEnter-off_026F5E	; $026F64
	dc.w LBZCupElev_MoveDown-off_026F5E	; $026F66
	dc.w LBZCupElev_WaitExit2-off_026F5E	; $026F68
	dc.w LBZCupElev_Spin1-off_026F5E	; $026F6A
	dc.w LBZCupElev_Fling1-off_026F5E	; $026F6C
	dc.w LBZCupElev_Fling2-off_026F5E	; $026F6E
	dc.w LBZCupElev_Spin2-off_026F5E	; $026F70
	dc.w LBZCupElev_Fling3-off_026F5E	; $026F72
LBZCupElev_WaitEnter:
	tst.w	$3C(a0)	; $026F74
	beq.s	locret_026F84	; $026F78
	move.w	#$1,$34(a0)	; $026F7A
	addq.w	#2,$36(a0)	; $026F80
locret_026F84:
	rts	; $026F84
LBZCupElev_MoveUp:
	move.w	$3A(a0),d0	; $026F86
	cmp.w	$38(a0),d0	; $026F8A
	bne.s	loc_026FB8	; $026F8E
	tst.b	$2C(a0)	; $026F90
	bpl.s	loc_026FA6	; $026F94
	move.w	#$C,$36(a0)	; $026F96
	move.w	#$600,$2E(a0)	; $026F9C
	bra.w	LBZCupElev_Spin1	; $026FA2
loc_026FA6:
	move.w	#$80,$8(a0)	; $026FA6
	move.w	#$0,$34(a0)	; $026FAC
	addq.w	#2,$36(a0)	; $026FB2
	rts	; $026FB6
loc_026FB8:
	addq.w	#4,$3A(a0)	; $026FB8
	move.w	$3A(a0),d0	; $026FBC
	move.w	d0,d1	; $026FC0
	mulu.w	#$155,d0	; $026FC2
	lsr.w	#8,d0	; $026FC6
	add.b	$27(a0),d0	; $026FC8
	move.b	d0,$26(a0)	; $026FCC
	move.w	$32(a0),d0	; $026FD0
	sub.w	d1,d0	; $026FD4
	move.w	d0,$14(a0)	; $026FD6
	cmpi.w	#$200,$8(a0)	; $026FDA
	bne.s	loc_026FF8	; $026FE0
	tst.b	$26(a0)	; $026FE2
	bpl.s	locret_026FF6	; $026FE6
	move.w	#$80,$8(a0)	; $026FE8
	moveq	#$72,d0	; $026FEE
	jsr	(loc_00160A).l	; $026FF0
locret_026FF6:
	rts	; $026FF6
loc_026FF8:
	tst.b	$26(a0)	; $026FF8
	bmi.s	locret_02700C	; $026FFC
	move.w	#$200,$8(a0)	; $026FFE
	moveq	#$72,d0	; $027004
	jsr	(loc_00160A).l	; $027006
locret_02700C:
	rts	; $02700C
LBZCupElev_WaitExit1:
	tst.w	$3C(a0)	; $02700E
	bne.s	locret_027018	; $027012
	addq.w	#2,$36(a0)	; $027014
locret_027018:
	rts	; $027018
LBZCupElev_MoveDown:
	tst.w	$3A(a0)	; $02701A
	bne.s	loc_027048	; $02701E
	tst.b	$2C(a0)	; $027020
	bpl.s	loc_027036	; $027024
	move.w	#$12,$36(a0)	; $027026
	move.w	#$600,$2E(a0)	; $02702C
	bra.w	LBZCupElev_Spin1	; $027032
loc_027036:
	move.w	#$80,$8(a0)	; $027036
	move.w	#$0,$34(a0)	; $02703C
	addq.w	#2,$36(a0)	; $027042
	rts	; $027046
loc_027048:
	subq.w	#4,$3A(a0)	; $027048
	move.w	$3A(a0),d0	; $02704C
	move.w	d0,d1	; $027050
	mulu.w	#$155,d0	; $027052
	lsr.w	#8,d0	; $027056
	add.b	$27(a0),d0	; $027058
	move.b	d0,$26(a0)	; $02705C
	move.w	$32(a0),d0	; $027060
	sub.w	d1,d0	; $027064
	move.w	d0,$14(a0)	; $027066
	cmpi.w	#$200,$8(a0)	; $02706A
	bne.s	loc_027088	; $027070
	tst.b	$26(a0)	; $027072
	bpl.s	locret_027086	; $027076
	move.w	#$80,$8(a0)	; $027078
	moveq	#$72,d0	; $02707E
	jsr	(loc_00160A).l	; $027080
locret_027086:
	rts	; $027086
loc_027088:
	tst.b	$26(a0)	; $027088
	bmi.s	locret_02709C	; $02708C
	move.w	#$200,$8(a0)	; $02708E
	moveq	#$72,d0	; $027094
	jsr	(loc_00160A).l	; $027096
locret_02709C:
	rts	; $02709C
LBZCupElev_WaitExit2:
	tst.w	$3C(a0)	; $02709E
	bne.s	locret_0270AA	; $0270A2
	move.w	#$0,$36(a0)	; $0270A4
locret_0270AA:
	rts	; $0270AA
LBZCupElev_Spin1:
	cmpi.w	#$1000,$2E(a0)	; $0270AC
	bne.s	loc_027104	; $0270B2
	btst	#$0,$2A(a0)	; $0270B4
	bne.s	loc_0270E0	; $0270BA
	move.b	$26(a0),d0	; $0270BC
	addi.b	#$40,d0	; $0270C0
	cmpi.b	#$F0,d0	; $0270C4
	bcs.s	loc_02710A	; $0270C8
	move.b	#$C0,$26(a0)	; $0270CA
	movea.w	$42(a0),a1	; $0270D0
	move.w	#$7FFF,$30(a1)	; $0270D4
	addq.w	#2,$36(a0)	; $0270DA
	rts	; $0270DE
loc_0270E0:
	move.b	$26(a0),d0	; $0270E0
	addi.b	#$C0,d0	; $0270E4
	cmpi.b	#$F0,d0	; $0270E8
	bcs.s	loc_02710A	; $0270EC
	move.b	#$40,$26(a0)	; $0270EE
	movea.w	$42(a0),a1	; $0270F4
	move.w	#$7FFF,$30(a1)	; $0270F8
	addq.w	#4,$36(a0)	; $0270FE
	rts	; $027102
loc_027104:
	addi.w	#$10,$2E(a0)	; $027104
loc_02710A:
	move.b	$2E(a0),d0	; $02710A
	add.b	d0,$26(a0)	; $02710E
	cmpi.w	#$200,$8(a0)	; $027112
	bne.s	loc_027130	; $027118
	tst.b	$26(a0)	; $02711A
	bpl.s	locret_02712E	; $02711E
	move.w	#$80,$8(a0)	; $027120
	moveq	#$72,d0	; $027126
	jsr	(loc_00160A).l	; $027128
locret_02712E:
	rts	; $02712E
loc_027130:
	tst.b	$26(a0)	; $027130
	bmi.s	locret_027144	; $027134
	move.w	#$200,$8(a0)	; $027136
	moveq	#$72,d0	; $02713C
	jsr	(loc_00160A).l	; $02713E
locret_027144:
	rts	; $027144
LBZCupElev_Spin2:
	cmpi.w	#$1000,$2E(a0)	; $027146
	bne.s	loc_027172	; $02714C
	move.b	$26(a0),d0	; $02714E
	addi.b	#$B0,d0	; $027152
	cmpi.b	#$F0,d0	; $027156
	bcs.s	loc_027178	; $02715A
	move.b	#$40,$26(a0)	; $02715C
	movea.w	$42(a0),a1	; $027162
	move.w	#$7FFF,$30(a1)	; $027166
	addq.w	#2,$36(a0)	; $02716C
	rts	; $027170
loc_027172:
	addi.w	#$10,$2E(a0)	; $027172
loc_027178:
	move.b	$2E(a0),d0	; $027178
	sub.b	d0,$26(a0)	; $02717C
	cmpi.w	#$200,$8(a0)	; $027180
	bne.s	loc_02719E	; $027186
	tst.b	$26(a0)	; $027188
	bpl.s	locret_02719C	; $02718C
	move.w	#$80,$8(a0)	; $02718E
	moveq	#$72,d0	; $027194
	jsr	(loc_00160A).l	; $027196
locret_02719C:
	rts	; $02719C
loc_02719E:
	tst.b	$26(a0)	; $02719E
	bmi.s	locret_0271B2	; $0271A2
	move.w	#$200,$8(a0)	; $0271A4
	moveq	#$72,d0	; $0271AA
	jsr	(loc_00160A).l	; $0271AC
locret_0271B2:
	rts	; $0271B2
LBZCupElev_Fling1:
	cmpi.w	#$16C0,$30(a0)	; $0271B4
	bcs.s	loc_0271D0	; $0271BA
	move.w	#$16C0,$30(a0)	; $0271BC
	move.w	#$FE00,$18(a0)	; $0271C2
	move.w	#$0,$1A(a0)	; $0271C8
	bra.s	loc_027220	; $0271CE
loc_0271D0:
	addi.w	#$10,$30(a0)	; $0271D0
	rts	; $0271D6
LBZCupElev_Fling2:
	cmpi.w	#$2AE0,$30(a0)	; $0271D8
	bhi.s	loc_0271F4	; $0271DE
	move.w	#$2AE0,$30(a0)	; $0271E0
	move.w	#$200,$18(a0)	; $0271E6
	move.w	#$0,$1A(a0)	; $0271EC
	bra.s	loc_027220	; $0271F2
loc_0271F4:
	subi.w	#$10,$30(a0)	; $0271F4
	rts	; $0271FA
LBZCupElev_Fling3:
	cmpi.w	#$2B20,$30(a0)	; $0271FC
	bcs.s	loc_027218	; $027202
	move.w	#$2B20,$30(a0)	; $027204
	move.w	#$FE00,$18(a0)	; $02720A
	move.w	#$0,$1A(a0)	; $027210
	bra.s	loc_027220	; $027216
loc_027218:
	addi.w	#$10,$30(a0)	; $027218
	rts	; $02721E
loc_027220:
	move.l	#Obj_LBZElevatorCupFlicker,(a0)	; $027220
	moveq	#$35,d0	; $027226
	jsr	(loc_00160A).l	; $027228
	lea	$3C(a0),a2	; $02722E
	lea	(PLAYER_1).w,a1	; $027232
	move.w	#$FD00,d0	; $027236
	bsr.s	sub_027248	; $02723A
	lea	$3D(a0),a2	; $02723C
	lea	(PLAYER_2).w,a1	; $027240
	move.w	#$FC00,d0	; $027244
sub_027248:
	move.b	#$12,$2(a2)	; $027248
	tst.b	(a2)	; $02724E
	beq.s	locret_027292	; $027250
	move.b	#$4,$5(a1)	; $027252
	bclr	#$3,$2A(a1)	; $027258
	bclr	#$5,$2A(a1)	; $02725E
	bset	#$1,$2A(a1)	; $027264
	move.w	d0,$1A(a1)	; $02726A
	move.w	#$FE00,$18(a1)	; $02726E
	btst	#$0,$2A(a0)	; $027274
	beq.s	loc_027286	; $02727A
	neg.w	$18(a1)	; $02727C
	bset	#$0,$2A(a1)	; $027280
loc_027286:
	move.w	#$0,$1C(a1)	; $027286
	move.b	#$1A,$20(a1)	; $02728C
locret_027292:
	rts	; $027292
Obj_LBZElevatorCupFlicker:
	jsr	(MoveSprite_01A584).l	; $027294
	tst.b	$4(a0)	; $02729A
	bmi.s	loc_0272A6	; $02729E
	move.w	#$7FFF,$10(a0)	; $0272A0
loc_0272A6:
	move.b	($FFFFFE05).w,d0	; $0272A6
	andi.b	#$1,d0	; $0272AA
	beq.s	locret_0272B6	; $0272AE
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0272B0
locret_0272B6:
	rts	; $0272B6
loc_0272B8:
	move.w	$30(a0),d0	; $0272B8
	andi.w	#$FF80,d0	; $0272BC
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0272C0
	cmpi.w	#$280,d0	; $0272C4
	bhi.w	loc_0272D2	; $0272C8
	jmp	(Draw_Sprite_01A5CE).l	; $0272CC
loc_0272D2:
	move.w	$48(a0),d0	; $0272D2
	beq.s	loc_0272DE	; $0272D6
	movea.w	d0,a2	; $0272D8
	bclr	#$7,(a2)	; $0272DA
loc_0272DE:
	lea	(PLAYER_1).w,a1	; $0272DE
	moveq	#$3,d6	; $0272E2
	bsr.s	LBZCupElevator_ReleasePlayer	; $0272E4
	lea	(PLAYER_2).w,a1	; $0272E6
	moveq	#$4,d6	; $0272EA
	bsr.s	LBZCupElevator_ReleasePlayer	; $0272EC
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0272EE
LBZCupElevator_ReleasePlayer:
	bclr	d6,$2A(a0)	; $0272F4
	beq.w	locret_027318	; $0272F8
	move.w	#$100,$8(a1)	; $0272FC
	clr.b	$2E(a1)	; $027302
	bclr	#$3,$2A(a1)	; $027306
	bclr	#$5,$2A(a1)	; $02730C
	bset	#$1,$2A(a1)	; $027312
locret_027318:
	rts	; $027318
LBZCupElevator_PlayerControl:
	tst.b	(a2)	; $02731A
	bne.s	loc_027386	; $02731C
	tst.b	$2(a2)	; $02731E
	beq.s	loc_02732A	; $027322
	subq.b	#1,$2(a2)	; $027324
	rts	; $027328
loc_02732A:
	move.b	$26(a0),d0	; $02732A
	subi.b	#$20,d0	; $02732E
	cmpi.b	#$40,d0	; $027332
	bcs.w	locret_02746C	; $027336
	jsr	(SolidObjectFull2_1P).l	; $02733A
	btst	d6,$2A(a0)	; $027340
	beq.w	locret_02746C	; $027344
	tst.w	$34(a0)	; $027348
	bne.s	loc_027366	; $02734C
	move.w	$10(a1),d0	; $02734E
	sub.w	$10(a0),d0	; $027352
	addi.w	#$8,d0	; $027356
	bmi.w	locret_02746C	; $02735A
	cmpi.w	#$10,d0	; $02735E
	bcc.w	locret_02746C	; $027362
loc_027366:
	move.b	#$1,(a2)	; $027366
	move.b	#$3,$2E(a1)	; $02736A
	clr.w	$18(a1)	; $027370
	clr.w	$1A(a1)	; $027374
	clr.w	$1C(a1)	; $027378
	move.b	#$0,$20(a1)	; $02737C
	bra.w	loc_027434	; $027382
loc_027386:
	tst.b	$4(a1)	; $027386
	bpl.w	loc_027414	; $02738A
	cmpi.b	#$4,$5(a1)	; $02738E
	bcc.s	loc_027414	; $027394
	andi.b	#$70,d0	; $027396
	beq.w	loc_027434	; $02739A
	tst.b	($FFFFFAA9).w	; $02739E
	bne.w	loc_027434	; $0273A2
	move.w	#$100,$8(a1)	; $0273A6
	clr.b	$2E(a1)	; $0273AC
	bclr	d6,$2A(a0)	; $0273B0
	bclr	#$3,$2A(a1)	; $0273B4
	bclr	#$5,$2A(a1)	; $0273BA
	bset	#$1,$2A(a1)	; $0273C0
	move.b	#$0,$40(a1)	; $0273C6
	move.b	#$E,$1E(a1)	; $0273CC
	move.b	#$7,$1F(a1)	; $0273D2
	move.b	#$2,$20(a1)	; $0273D8
	bset	#$2,$2A(a1)	; $0273DE
	bclr	#$4,$2A(a1)	; $0273E4
	move.b	#$0,(a2)	; $0273EA
	move.b	#$12,$2(a2)	; $0273EE
	btst	#$A,d0	; $0273F4
	beq.s	loc_027400	; $0273F8
	move.w	#$FE00,$18(a1)	; $0273FA
loc_027400:
	btst	#$B,d0	; $027400
	beq.s	loc_02740C	; $027404
	move.w	#$200,$18(a1)	; $027406
loc_02740C:
	move.w	#$FB80,$1A(a1)	; $02740C
	rts	; $027412
loc_027414:
	bclr	d6,$2A(a0)	; $027414
	bclr	#$3,$2A(a1)	; $027418
	move.w	#$100,$8(a1)	; $02741E
	clr.b	$2E(a1)	; $027424
	move.b	#$0,(a2)	; $027428
	move.b	#$3C,$2(a2)	; $02742C
	rts	; $027432
loc_027434:
	move.w	$10(a0),$10(a1)	; $027434
	move.w	$14(a0),d0	; $02743A
	subi.w	#$10,d0	; $02743E
	move.w	d0,$14(a1)	; $027442
	move.w	#$280,$8(a1)	; $027446
	move.b	$26(a0),d0	; $02744C
	addi.b	#$20,d0	; $027450
	cmpi.b	#$C0,d0	; $027454
	bcs.s	loc_027460	; $027458
	move.w	#$100,$8(a1)	; $02745A
loc_027460:
	moveq	#$0,d0	; $027460
	move.b	$26(a0),d0	; $027462
	jmp	(loc_032AFC).l	; $027466
locret_02746C:
	rts	; $02746C
Obj_LBZCupElevatorBase:
	movea.w	$40(a0),a1	; $02746E
	move.w	$14(a1),$14(a0)	; $027472
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $027478
Obj_LBZCupElevatorAttach:
	movea.w	$40(a0),a1	; $02747E
	move.w	$14(a1),$14(a0)	; $027482
	move.b	$26(a1),$26(a0)	; $027488
	move.w	#$180,$8(a0)	; $02748E
	move.b	$26(a0),d0	; $027494
	bpl.s	loc_0274A0	; $027498
	move.w	#$100,$8(a0)	; $02749A
loc_0274A0:
	andi.b	#$FE,$4(a0)	; $0274A0
	subi.b	#$40,d0	; $0274A6
	bpl.s	loc_0274B2	; $0274AA
	ori.b	#$1,$4(a0)	; $0274AC
loc_0274B2:
	move.b	$26(a0),d0	; $0274B2
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0274B6
	move.w	d1,d2	; $0274BC
	add.w	d1,d1	; $0274BE
	add.w	d2,d1	; $0274C0
	asr.w	#5,d1	; $0274C2
	add.w	$30(a0),d1	; $0274C4
	move.w	d1,$10(a0)	; $0274C8
	move.w	$30(a0),d0	; $0274CC
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $0274D0
Obj_LBZCupElevatorPole:
	move.l	#$2752C,$C(a0)	; $0274D6
	move.w	#$440D,$A(a0)	; $0274DE
	move.b	#$4,$4(a0)	; $0274E4
	move.w	#$180,$8(a0)	; $0274EA
	move.b	#$8,$7(a0)	; $0274F0
	move.b	#$30,$6(a0)	; $0274F6
	move.w	$10(a0),$30(a0)	; $0274FC
	move.w	$14(a0),$32(a0)	; $027502
	move.b	#$3,$22(a0)	; $027508
	tst.b	$2C(a0)	; $02750E
	beq.s	loc_027520	; $027512
	move.b	#$60,$6(a0)	; $027514
	move.b	#$4,$22(a0)	; $02751A
loc_027520:
	move.l	#loc_027526,(a0)	; $027520
loc_027526:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $027526
Map_LBZCupElevator:
	dc.b $00,$0A,$00,$18,$00,$20,$00,$2E,$00,$42	; $02752C data
Frame_2261A4:
	dc.b $00,$02,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F,$08,$00,$00,$00	; $027536 data
Frame_2261B2:
	dc.b $00,$01,$F8,$05,$00,$10,$FF,$F8	; $027544 data
Frame_2261BA:
	dc.b $00,$02,$F4,$06,$00,$14,$FF,$F0,$F4,$06,$08,$14,$00,$00	; $02754C data
Frame_2261C8:
	dc.b $00,$03,$D0,$07,$00,$1A,$FF,$F8,$F0,$07,$00,$1A,$FF,$F8,$10,$07	; $02755A data
	dc.b $00,$1A,$FF,$F8	; $02756A data
Frame_2261DC:
	dc.b $00,$06,$A0,$07,$00,$1A,$FF,$F8,$C0,$07,$00,$1A,$FF,$F8,$E0,$07	; $02756E data
	dc.b $00,$1A,$FF,$F8,$00,$07,$00,$1A,$FF,$F8,$20,$07,$00,$1A,$FF,$F8	; $02757E data
	dc.b $40,$07,$00,$1A,$FF,$F8	; $02758E data
Obj_LBZUnusedTiltingBridge:
	move.l	#$27872,$C(a0)	; $027594
	move.w	#$43C3,$A(a0)	; $02759C
	ori.b	#$4,$4(a0)	; $0275A2
	move.b	#$40,$7(a0)	; $0275A8
	move.b	#$40,$6(a0)	; $0275AE
	move.w	#$200,$8(a0)	; $0275B4
	move.b	#$80,$42(a0)	; $0275BA
	move.b	#$1,$22(a0)	; $0275C0
	jsr	(Create_New_Sprite3_01B458).l	; $0275C6
	bne.w	loc_02761E	; $0275CC
	move.l	#loc_02766E,(a1)	; $0275D0
	move.l	#$27872,$C(a1)	; $0275D6
	move.w	#$43C3,$A(a1)	; $0275DE
	ori.b	#$4,$4(a1)	; $0275E4
	move.b	#$40,$7(a1)	; $0275EA
	move.b	#$40,$6(a1)	; $0275F0
	move.w	#$200,$8(a1)	; $0275F6
	move.w	$10(a0),$10(a1)	; $0275FC
	move.w	$14(a0),$14(a1)	; $027602
	move.b	#$80,$42(a1)	; $027608
	bset	#$6,$4(a1)	; $02760E
	move.w	#$6,$16(a1)	; $027614
	move.w	a0,$3C(a1)	; $02761A
loc_02761E:
	move.b	#$10,$42(a0)	; $02761E
	move.l	#loc_02762A,(a0)	; $027624
loc_02762A:
	btst	#$4,(CTRL_2_HELD).w	; $02762A
	beq.s	loc_027638	; $027630
	move.b	#$0,$42(a0)	; $027632
loc_027638:
	btst	#$5,(CTRL_2_HELD).w	; $027638
	beq.s	loc_027646	; $02763E
	addi.b	#$1,$42(a0)	; $027640
loc_027646:
	btst	#$6,(CTRL_2_HELD).w	; $027646
	beq.s	loc_027654	; $02764C
	subi.b	#$1,$42(a0)	; $02764E
loc_027654:
	moveq	#$0,d1	; $027654
	move.b	$7(a0),d1	; $027656
	moveq	#$8,d2	; $02765A
	move.w	d2,d3	; $02765C
	addq.w	#1,d3	; $02765E
	move.w	$10(a0),d4	; $027660
	bsr.w	sub_0276FE	; $027664
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $027668
loc_02766E:
	movea.w	$3C(a0),a1	; $02766E
	move.b	$42(a1),$42(a0)	; $027672
	bsr.w	sub_027682	; $027678
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02767C
sub_027682:
	move.b	$42(a0),d0	; $027682
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $027686
	move.w	$14(a0),d2	; $02768C
	move.w	$10(a0),d3	; $027690
	swap	d0	; $027694
	swap	d1	; $027696
	asr.l	#5,d0	; $027698
	asr.l	#5,d1	; $02769A
	move.l	d0,d4	; $02769C
	move.l	d1,d5	; $02769E
	add.l	d0,d0	; $0276A0
	add.l	d1,d1	; $0276A2
	movem.l	d0/d1/d2/d3/d4/d5,-(a7)	; $0276A4
	add.l	d0,d4	; $0276A8
	add.l	d1,d5	; $0276AA
	lea	$18(a0),a2	; $0276AC
	moveq	#$2,d6	; $0276B0
loc_0276B2:
	movem.l	d4/d5,-(a7)	; $0276B2
	swap	d4	; $0276B6
	swap	d5	; $0276B8
	add.w	d2,d4	; $0276BA
	add.w	d3,d5	; $0276BC
	move.w	d5,(a2)+	; $0276BE
	move.w	d4,(a2)+	; $0276C0
	movem.l	(a7)+,d4/d5	; $0276C2
	add.l	d0,d4	; $0276C6
	add.l	d1,d5	; $0276C8
	addq.w	#2,a2	; $0276CA
	dbf	d6,loc_0276B2	; $0276CC
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5	; $0276D0
	neg.l	d4	; $0276D4
	neg.l	d5	; $0276D6
	sub.l	d0,d4	; $0276D8
	sub.l	d1,d5	; $0276DA
	moveq	#$2,d6	; $0276DC
loc_0276DE:
	movem.l	d4/d5,-(a7)	; $0276DE
	swap	d4	; $0276E2
	swap	d5	; $0276E4
	add.w	d2,d4	; $0276E6
	add.w	d3,d5	; $0276E8
	move.w	d5,(a2)+	; $0276EA
	move.w	d4,(a2)+	; $0276EC
	movem.l	(a7)+,d4/d5	; $0276EE
	sub.l	d0,d4	; $0276F2
	sub.l	d1,d5	; $0276F4
	addq.w	#2,a2	; $0276F6
	dbf	d6,loc_0276DE	; $0276F8
	rts	; $0276FC
sub_0276FE:
	lea	(Data_000030).w,a2	; $0276FE
	lea	(PLAYER_1).w,a1	; $027702
	moveq	#$3,d6	; $027706
	movem.l	d1/d2/d3,-(a7)	; $027708
	bsr.s	sub_02771C	; $02770C
	movem.l	(a7)+,d1/d2/d3	; $02770E
	lea	(Data_000034).w,a2	; $027712
	lea	(PLAYER_2).w,a1	; $027716
	addq.b	#1,d6	; $02771A
sub_02771C:
	btst	d6,$2A(a0)	; $02771C
	beq.w	loc_0277DA	; $027720
	move.w	$1C(a1),d0	; $027724
	move.b	$42(a0),d4	; $027728
	addi.b	#$40,d4	; $02772C
	bpl.s	loc_027734	; $027730
	neg.w	d0	; $027732
loc_027734:
	add.w	d0,(a2)	; $027734
	btst	#$1,$2A(a1)	; $027736
	bne.s	loc_027762	; $02773C
	move.b	$42(a0),d0	; $02773E
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $027742
	tst.w	d1	; $027748
	bmi.s	loc_02774E	; $02774A
	neg.w	d1	; $02774C
loc_02774E:
	asr.w	#2,d1	; $02774E
	move.w	$10(a1),d0	; $027750
	sub.w	$10(a0),d0	; $027754
	cmp.w	d1,d0	; $027758
	blt.s	loc_027762	; $02775A
	neg.w	d1	; $02775C
	cmp.w	d1,d0	; $02775E
	blt.s	loc_027776	; $027760
loc_027762:
	bclr	#$3,$2A(a1)	; $027762
	bset	#$1,$2A(a1)	; $027768
	bclr	d6,$2A(a0)	; $02776E
	moveq	#$0,d4	; $027772
	rts	; $027774
loc_027776:
	bsr.w	sub_02777E	; $027776
	moveq	#$0,d4	; $02777A
	rts	; $02777C
sub_02777E:
	move.w	d3,d5	; $02777E
	move.b	$42(a0),d0	; $027780
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $027784
	move.w	$14(a0),d2	; $02778A
	move.w	$10(a0),d3	; $02778E
	move.w	(a2),d4	; $027792
	muls.w	d4,d0	; $027794
	muls.w	d4,d1	; $027796
	swap	d0	; $027798
	swap	d1	; $02779A
	add.w	d0,d2	; $02779C
	add.w	d1,d3	; $02779E
	move.b	$42(a0),d0	; $0277A0
	move.b	d0,d1	; $0277A4
	addi.b	#$40,d1	; $0277A6
	bpl.s	loc_0277B0	; $0277AA
	addi.b	#$80,d0	; $0277AC
loc_0277B0:
	move.b	d0,$26(a1)	; $0277B0
	moveq	#$0,d1	; $0277B4
	move.b	$1E(a1),d1	; $0277B6
	add.w	d1,d5	; $0277BA
	lsl.w	#8,d5	; $0277BC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0277BE
	muls.w	d5,d0	; $0277C4
	muls.w	d5,d1	; $0277C6
	swap	d0	; $0277C8
	swap	d1	; $0277CA
	add.w	d0,d3	; $0277CC
	sub.w	d1,d2	; $0277CE
	move.w	d2,$14(a1)	; $0277D0
	move.w	d3,$10(a1)	; $0277D4
	rts	; $0277D8
loc_0277DA:
	tst.w	$1A(a1)	; $0277DA
	bmi.w	locret_027870	; $0277DE
	move.b	$42(a0),d0	; $0277E2
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0277E6
	move.w	d0,d4	; $0277EC
	move.w	d1,d2	; $0277EE
	tst.w	d1	; $0277F0
	bmi.s	loc_0277F6	; $0277F2
	neg.w	d1	; $0277F4
loc_0277F6:
	asr.w	#2,d1	; $0277F6
	move.w	$10(a1),d0	; $0277F8
	sub.w	$10(a0),d0	; $0277FC
	cmp.w	d1,d0	; $027800
	blt.s	locret_027870	; $027802
	neg.w	d1	; $027804
	cmp.w	d1,d0	; $027806
	bge.s	locret_027870	; $027808
	swap	d0	; $02780A
	divs.w	d2,d0	; $02780C
	move.w	d0,(a2)	; $02780E
	neg.w	d4	; $027810
	muls.w	d4,d0	; $027812
	swap	d0	; $027814
	move.w	d3,d5	; $027816
	add.w	d0,d3	; $027818
	move.w	$14(a0),d0	; $02781A
	sub.w	d3,d0	; $02781E
	move.w	$14(a1),d2	; $027820
	move.b	$1E(a1),d1	; $027824
	ext.w	d1	; $027828
	add.w	d2,d1	; $02782A
	addq.w	#4,d1	; $02782C
	sub.w	d1,d0	; $02782E
	bhi.s	locret_027870	; $027830
	cmpi.w	#$FFF0,d0	; $027832
	bcs.s	locret_027870	; $027836
	tst.b	$2E(a1)	; $027838
	bmi.s	locret_027870	; $02783C
	cmpi.b	#$6,$5(a1)	; $02783E
	bcc.s	locret_027870	; $027844
	move.b	$42(a0),d0	; $027846
	move.b	d0,d1	; $02784A
	addi.b	#$40,d1	; $02784C
	bpl.s	loc_027856	; $027850
	addi.b	#$80,d0	; $027852
loc_027856:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $027856
	muls.w	#$1B00,d0	; $02785C
	swap	d0	; $027860
	sub.w	d0,(a2)	; $027862
	move.w	d5,d3	; $027864
	bsr.w	sub_02777E	; $027866
	jmp	(RideObject_SetRide).l	; $02786A
locret_027870:
	rts	; $027870
Map_LBZUnusedTiltingBridge:
	dc.b $00,$04,$00,$0C	; $027872 data
Frame_2264E4:
	dc.b $00,$01,$F8,$05,$00,$37,$FF,$F8	; $027876 data
Frame_2264EC:
	dc.b $00,$02,$F0,$07,$00,$2F,$FF,$F0,$F0,$07,$08,$2F,$00,$00	; $02787E data
Obj_LBZPipePlug:
	move.b	#$10,$1E(a0)	; $02788C
	move.l	#$27BE6,$C(a0)	; $027892
	move.w	#$42E6,$A(a0)	; $02789A
	move.b	#$10,$7(a0)	; $0278A0
	move.b	#$20,$6(a0)	; $0278A6
	move.l	#$27B66,$3C(a0)	; $0278AC
	move.b	#$4,$4(a0)	; $0278B4
	move.w	#$200,$8(a0)	; $0278BA
	move.b	#$7,$22(a0)	; $0278C0
	move.l	#loc_0278CC,(a0)	; $0278C6
loc_0278CC:
	move.w	($FFFFB018).w,$30(a0)	; $0278CC
	move.w	($FFFFB062).w,$32(a0)	; $0278D2
	move.w	#$1B,d1	; $0278D8
	move.w	#$20,d2	; $0278DC
	move.w	#$21,d3	; $0278E0
	move.w	$10(a0),d4	; $0278E4
	jsr	(SolidObjectFull).l	; $0278E8
	move.b	$2A(a0),d0	; $0278EE
	andi.b	#$60,d0	; $0278F2
	bne.s	loc_0278FE	; $0278F6
loc_0278F8:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0278F8
loc_0278FE:
	lea	(PLAYER_1).w,a1	; $0278FE
	move.w	$30(a0),d1	; $027902
	btst	#$5,$2A(a0)	; $027906
	beq.s	loc_02794A	; $02790C
	cmpi.b	#$2,$20(a1)	; $02790E
	bne.s	loc_02794A	; $027914
	move.w	d1,d0	; $027916
	bpl.s	loc_02791C	; $027918
	neg.w	d0	; $02791A
loc_02791C:
	cmpi.w	#$480,d0	; $02791C
	bcs.s	loc_02794A	; $027920
	bclr	#$6,$2A(a0)	; $027922
	beq.s	loc_02797E	; $027928
	lea	(PLAYER_2).w,a2	; $02792A
	bclr	#$5,$2A(a2)	; $02792E
	cmpi.b	#$2,$20(a2)	; $027934
	bne.s	loc_02797E	; $02793A
	move.w	$32(a0),$18(a2)	; $02793C
	move.w	$18(a2),$1C(a2)	; $027942
	bra.s	loc_02797E	; $027948
loc_02794A:
	lea	(PLAYER_2).w,a1	; $02794A
	move.w	$32(a0),d1	; $02794E
	btst	#$6,$2A(a0)	; $027952
	beq.s	loc_0278F8	; $027958
	cmpi.b	#$2,$20(a1)	; $02795A
	bne.s	loc_0278F8	; $027960
	move.w	d1,d0	; $027962
	bpl.s	loc_027968	; $027964
	neg.w	d0	; $027966
loc_027968:
	cmpi.w	#$480,d0	; $027968
	bcs.w	loc_0278F8	; $02796C
	bclr	#$6,$2A(a0)	; $027970
	beq.s	loc_02797E	; $027976
	bclr	#$5,($FFFFB074).w	; $027978
loc_02797E:
	bclr	#$5,$2A(a0)	; $02797E
	beq.s	loc_02798C	; $027984
	bclr	#$5,($FFFFB02A).w	; $027986
loc_02798C:
	move.w	d1,$18(a1)	; $02798C
	addq.w	#4,$10(a1)	; $027990
	lea	(word_027B66).l,a4	; $027994
	move.w	$10(a0),d0	; $02799A
	cmp.w	$10(a1),d0	; $02799E
	bcs.s	loc_0279B0	; $0279A2
	subi.w	#$8,$10(a1)	; $0279A4
	lea	(word_027BA6).l,a4	; $0279AA
loc_0279B0:
	move.w	$18(a1),$1C(a1)	; $0279B0
	move.b	$2C(a0),d1	; $0279B6
	beq.s	loc_027A18	; $0279BA
	cmpi.b	#$1F,d1	; $0279BC
	beq.s	loc_0279EC	; $0279C0
	jsr	(Create_New_Sprite3_01B458).l	; $0279C2
	bne.w	loc_027A18	; $0279C8
	move.l	#Obj_AutomaticTunnelDelayed,(a1)	; $0279CC
	move.w	$10(a0),$10(a1)	; $0279D2
	move.w	$14(a0),$14(a1)	; $0279D8
	addq.w	#2,$14(a1)	; $0279DE
	move.b	#$7,$24(a1)	; $0279E2
	move.b	d1,$2C(a1)	; $0279E8
loc_0279EC:
	jsr	(Create_New_Sprite3_01B458).l	; $0279EC
	bne.w	loc_027A18	; $0279F2
	move.l	#Obj_TunnelExhaustControl,(a1)	; $0279F6
	move.w	$10(a0),$10(a1)	; $0279FC
	move.w	$14(a0),$14(a1)	; $027A02
	subi.w	#$20,$14(a1)	; $027A08
	move.w	#$1,$1A(a1)	; $027A0E
	move.b	d1,$2C(a1)	; $027A14
loc_027A18:
	move.l	#loc_027A20,(a0)	; $027A18
	bsr.s	sub_027A80	; $027A1E
loc_027A20:
	jsr	(MoveSprite2_01A5A4).l	; $027A20
	addi.w	#$18,$1A(a0)	; $027A26
	tst.b	$4(a0)	; $027A2C
	bpl.w	loc_027A3A	; $027A30
	jmp	(Draw_Sprite_01A5CE).l	; $027A34
loc_027A3A:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $027A3A
loc_027A40:
	moveq	#$0,d0	; $027A40
	move.b	$23(a0),$22(a0)	; $027A42
	addq.b	#1,$23(a0)	; $027A48
	cmpi.b	#$6,$23(a0)	; $027A4C
	bcs.s	loc_027A5A	; $027A52
	move.b	#$0,$23(a0)	; $027A54
loc_027A5A:
	jsr	(MoveSprite2_01A5A4).l	; $027A5A
	addi.w	#$18,$1A(a0)	; $027A60
	tst.b	$4(a0)	; $027A66
	bpl.w	loc_027A3A	; $027A6A
	jmp	(Draw_Sprite_01A5CE).l	; $027A6E
Data_027A74:
	dc.b $00,$01,$02,$03,$05,$00,$00,$01,$02,$03,$05,$00	; $027A74 data
sub_027A80:
	lea	(Data_027A74).l,a5	; $027A80
	moveq	#$0,d0	; $027A86
	move.b	$22(a0),d0	; $027A88
	add.w	d0,d0	; $027A8C
	movea.l	$C(a0),a3	; $027A8E
	lea	$1A(a3),a2	; $027A92
	adda.w	$0(a3,d0.w),a2	; $027A96
	move.l	#$27A40,d4	; $027A9A
	move.b	$4(a0),d5	; $027AA0
	moveq	#$B,d1	; $027AA4
loc_027AA6:
	jsr	(Create_New_Sprite3_01B458).l	; $027AA6
	bne.w	loc_027B5E	; $027AAC
	move.l	d4,(a1)	; $027AB0
	move.l	a3,$C(a1)	; $027AB2
	move.b	d5,$4(a1)	; $027AB6
	move.w	$A(a0),$A(a1)	; $027ABA
	move.b	$8(a0),$8(a1)	; $027AC0
	move.b	$7(a0),$7(a1)	; $027AC6
	move.w	(a4)+,$18(a1)	; $027ACC
	move.w	(a4)+,$1A(a1)	; $027AD0
	move.b	(a5)+,$22(a1)	; $027AD4
	move.b	$22(a1),$23(a1)	; $027AD8
	move.b	(a2),d0	; $027ADE
	addq.w	#4,a2	; $027AE0
	ext.w	d0	; $027AE2
	add.w	$14(a0),d0	; $027AE4
	move.w	d0,$14(a1)	; $027AE8
	move.w	(a2)+,d0	; $027AEC
	add.w	$10(a0),d0	; $027AEE
	move.w	d0,$10(a1)	; $027AF2
	dbf	d1,loc_027AA6	; $027AF6
	moveq	#$0,d0	; $027AFA
	move.b	$22(a0),d0	; $027AFC
	add.w	d0,d0	; $027B00
	movea.l	$C(a0),a3	; $027B02
	adda.w	$0(a3,d0.w),a3	; $027B06
	move.w	(a3)+,d1	; $027B0A
	subq.w	#1,d1	; $027B0C
	moveq	#$3,d1	; $027B0E
	bset	#$5,$4(a0)	; $027B10
	move.l	(a0),d4	; $027B16
	move.b	$4(a0),d5	; $027B18
	movea.l	a0,a1	; $027B1C
	bra.s	loc_027B2A	; $027B1E
loc_027B20:
	jsr	(Create_New_Sprite3_01B458).l	; $027B20
	bne.s	loc_027B5E	; $027B26
	addq.w	#6,a3	; $027B28
loc_027B2A:
	move.l	d4,(a1)	; $027B2A
	move.l	a3,$C(a1)	; $027B2C
	move.b	d5,$4(a1)	; $027B30
	move.w	$10(a0),$10(a1)	; $027B34
	move.w	$14(a0),$14(a1)	; $027B3A
	move.w	$A(a0),$A(a1)	; $027B40
	move.b	$8(a0),$8(a1)	; $027B46
	move.b	$7(a0),$7(a1)	; $027B4C
	move.w	(a4)+,$18(a1)	; $027B52
	move.w	(a4)+,$1A(a1)	; $027B56
	dbf	d1,loc_027B20	; $027B5A
loc_027B5E:
	moveq	#$59,d0	; $027B5E
	jmp	(loc_00160A).l	; $027B60
word_027B66:
	dc.b $FC,$80,$FD,$C0,$FD,$00,$FD,$B0,$FD,$80,$FD,$A0,$FE,$00,$FD,$A0	; $027B66 data
	dc.b $FE,$80,$FD,$B0,$FF,$00,$FD,$C0,$FC,$80,$FF,$40,$FD,$00,$FF,$30	; $027B76 data
	dc.b $FD,$80,$FF,$20,$FE,$00,$FF,$20,$FE,$80,$FF,$30,$FF,$00,$FF,$40	; $027B86 data
	dc.b $FC,$00,$FD,$40,$FF,$00,$FD,$40,$FC,$00,$FF,$80,$FF,$00,$FF,$80	; $027B96 data
word_027BA6:
	dc.b $01,$00,$FD,$C0,$01,$80,$FD,$B0,$02,$00,$FD,$A0,$02,$80,$FD,$A0	; $027BA6 data
	dc.b $03,$00,$FD,$B0,$03,$80,$FD,$C0,$01,$00,$FF,$40,$01,$80,$FF,$30	; $027BB6 data
	dc.b $02,$00,$FF,$20,$02,$80,$FF,$20,$03,$00,$FF,$30,$03,$80,$FF,$40	; $027BC6 data
	dc.b $01,$00,$FD,$40,$04,$00,$FD,$40,$01,$00,$FF,$80,$04,$00,$FF,$80	; $027BD6 data
Map_LBZPipePlug:
	dc.b $00,$72,$00,$7A,$00,$82,$00,$8A,$00,$92,$00,$9A,$00,$A2,$00,$10	; $027BE6 data
Frame_226864:
	dc.b $00,$10,$E0,$05,$00,$04,$FF,$F0,$E0,$05,$08,$04,$00,$00,$10,$05	; $027BF6 data
	dc.b $10,$04,$FF,$F0,$10,$05,$18,$04,$00,$00,$F0,$01,$00,$08,$FF,$F1	; $027C06 data
	dc.b $F0,$01,$00,$0A,$FF,$F4,$F0,$01,$00,$0C,$FF,$F9,$F0,$01,$00,$0E	; $027C16 data
	dc.b $FF,$FF,$F0,$01,$08,$0A,$00,$04,$F0,$01,$08,$08,$00,$07,$00,$01	; $027C26 data
	dc.b $00,$08,$FF,$F1,$00,$01,$00,$0A,$FF,$F4,$00,$01,$00,$0C,$FF,$F9	; $027C36 data
	dc.b $00,$01,$00,$0E,$FF,$FF,$00,$01,$08,$0A,$00,$04,$00,$01,$08,$08	; $027C46 data
	dc.b $00,$07	; $027C56 data
Frame_2268C6:
	dc.b $00,$01,$00,$01,$00,$08,$00,$00	; $027C58 data
Frame_2268CE:
	dc.b $00,$01,$00,$01,$00,$0A,$00,$00	; $027C60 data
Frame_2268D6:
	dc.b $00,$01,$00,$01,$00,$0C,$00,$00	; $027C68 data
Frame_2268DE:
	dc.b $00,$01,$00,$01,$00,$0E,$00,$00	; $027C70 data
Frame_2268E6:
	dc.b $00,$01,$00,$01,$08,$0C,$00,$00	; $027C78 data
Frame_2268EE:
	dc.b $00,$01,$00,$01,$08,$0A,$00,$00	; $027C80 data
Frame_2268F6:
	dc.b $00,$01,$00,$01,$08,$08,$00,$00	; $027C88 data
Obj_LBZUnusedSolidHurt:
	move.l	#$27D8C,$C(a0)	; $027C90
	move.w	#$42EA,$A(a0)	; $027C98
	move.b	#$10,$7(a0)	; $027C9E
	move.b	#$10,$6(a0)	; $027CA4
	move.b	#$4,$4(a0)	; $027CAA
	move.w	#$200,$8(a0)	; $027CB0
	move.w	$14(a0),$30(a0)	; $027CB6
	move.l	#loc_027CC2,(a0)	; $027CBC
loc_027CC2:
	tst.b	$2E(a0)	; $027CC2
	beq.s	loc_027CF8	; $027CC6
	move.w	$1A(a0),d0	; $027CC8
	addi.w	#$8,$1A(a0)	; $027CCC
	ext.l	d0	; $027CD2
	lsl.l	#8,d0	; $027CD4
	add.l	d0,$14(a0)	; $027CD6
	move.w	$30(a0),d0	; $027CDA
	addq.w	#2,d0	; $027CDE
	cmp.w	$14(a0),d0	; $027CE0
	bcc.s	loc_027CF8	; $027CE4
	move.w	$30(a0),$14(a0)	; $027CE6
	clr.w	$16(a0)	; $027CEC
	clr.w	$1A(a0)	; $027CF0
	clr.b	$2E(a0)	; $027CF4
loc_027CF8:
	move.w	#$1B,d1	; $027CF8
	move.w	#$10,d2	; $027CFC
	move.w	#$11,d3	; $027D00
	move.w	$10(a0),d4	; $027D04
	lea	(PLAYER_1).w,a1	; $027D08
	moveq	#$3,d6	; $027D0C
	movem.l	d1/d2/d3/d4,-(a7)	; $027D0E
	jsr	(SolidObjectFull2_1P).l	; $027D12
	cmpi.w	#$FFFE,d4	; $027D18
	bne.s	loc_027D20	; $027D1C
	bsr.s	sub_027D72	; $027D1E
loc_027D20:
	movem.l	(a7)+,d1/d2/d3/d4	; $027D20
	lea	(PLAYER_2).w,a1	; $027D24
	moveq	#$4,d6	; $027D28
	jsr	(SolidObjectFull2_1P).l	; $027D2A
	cmpi.w	#$FFFE,d4	; $027D30
	bne.s	loc_027D38	; $027D34
	bsr.s	sub_027D72	; $027D36
loc_027D38:
	move.b	$2A(a0),d6	; $027D38
	andi.b	#$18,d6	; $027D3C
	beq.s	loc_027D60	; $027D40
	move.b	d6,d0	; $027D42
	andi.b	#$8,d0	; $027D44
	beq.s	loc_027D52	; $027D48
	lea	(PLAYER_1).w,a1	; $027D4A
	bsr.w	sub_023C7E	; $027D4E
loc_027D52:
	andi.b	#$10,d6	; $027D52
	beq.s	loc_027D60	; $027D56
	lea	(PLAYER_2).w,a1	; $027D58
	bsr.w	sub_023C7E	; $027D5C
loc_027D60:
	lea	(Ani_LBZUnusedSolidHurt).l,a1	; $027D60
	jsr	(Animate_Sprite_01A5E4).l	; $027D66
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $027D6C
sub_027D72:
	move.w	#$FFC0,$1A(a0)	; $027D72
	move.b	#$1,$2E(a0)	; $027D78
	rts	; $027D7E
Ani_LBZUnusedSolidHurt:
	dc.b $00,$02	; $027D80 data
byte_027D82:
	dc.b $0B,$00,$01,$02,$01,$00,$03,$04,$03,$FF	; $027D82 data
Map_LBZUnusedSolidHurt:
	dc.b $00,$0A,$00,$24,$00,$3E,$00,$5E,$00,$78	; $027D8C data
word_027D96:
	dc.b $00,$04,$E8,$07,$00,$10,$FF,$F0,$E8,$07,$08,$10,$00,$00,$08,$04	; $027D96 data
	dc.b $00,$18,$FF,$F0,$08,$04,$08,$18,$00,$00	; $027DA6 data
word_027DB0:
	dc.b $00,$04,$F0,$06,$00,$1A,$FF,$F0,$E8,$07,$00,$20,$00,$00,$08,$04	; $027DB0 data
	dc.b $00,$18,$FF,$F0,$08,$04,$08,$18,$00,$00	; $027DC0 data
word_027DCA:
	dc.b $00,$05,$E8,$04,$00,$28,$00,$08,$F0,$06,$00,$2A,$FF,$F0,$08,$04	; $027DCA data
	dc.b $00,$18,$FF,$F0,$F0,$07,$00,$30,$00,$00,$F0,$00,$00,$38,$00,$10	; $027DDA data
word_027DEA:
	dc.b $00,$04,$F0,$06,$08,$1A,$00,$00,$E8,$07,$08,$20,$FF,$F0,$08,$04	; $027DEA data
	dc.b $08,$18,$00,$00,$08,$04,$00,$18,$FF,$F0	; $027DFA data
word_027E04:
	dc.b $00,$05,$E8,$04,$08,$28,$FF,$E8,$F0,$06,$08,$2A,$00,$00,$08,$04	; $027E04 data
	dc.b $08,$18,$00,$00,$F0,$07,$08,$30,$FF,$F0,$F0,$00,$08,$38,$FF,$E8	; $027E14 data
Animate_Tiles:
	moveq	#$0,d0	; $027E24
	move.w	(CURRENT_ZONE).w,d0	; $027E26
	ror.b	#1,d0	; $027E2A
	lsr.w	#5,d0	; $027E2C
	andi.w	#$FC,d0	; $027E2E
	move.w	Offs_AniPLC(pc,d0.w),d1	; $027E32
	lea	Offs_AniFunc(pc,d1.w),a2	; $027E36
	move.w	Offs_AniFunc(pc,d0.w),d0	; $027E3A
	jmp	Offs_AniFunc(pc,d0.w)	; $027E3E
	rts	; $027E42
Offs_AniFunc:
	dc.b $00,$C2	; $027E44 data
Offs_AniPLC:
	dc.b $0B,$A2,$00,$D2,$0B,$EE,$01,$08,$0C,$46,$02,$E0,$0C,$7E,$04,$B4	; $027E46 data
	dc.b $0C,$B4,$04,$B4,$0C,$B4,$04,$BE,$0C,$D4,$04,$BE,$0C,$D4,$00,$C0	; $027E56 data
	dc.b $0D,$58,$00,$C0,$0D,$58,$05,$54,$0D,$58,$05,$54,$0D,$58,$06,$88	; $027E66 data
	dc.b $0D,$6A,$07,$78,$0D,$94,$00,$C0,$0D,$B0,$00,$C0,$0D,$B0,$00,$C0	; $027E76 data
	dc.b $0D,$B0,$00,$C0,$0D,$B0,$09,$20,$0D,$B0,$00,$C0,$0D,$B0,$00,$C0	; $027E86 data
	dc.b $0D,$B0,$00,$C0,$0D,$B0,$00,$C0,$0D,$B0,$00,$C0,$0D,$B0,$00,$C0	; $027E96 data
	dc.b $0D,$B0,$00,$C0,$0D,$B0,$00,$C0,$0D,$B0,$00,$C0,$0D,$B0,$0B,$3A	; $027EA6 data
	dc.b $0D,$B0,$0B,$3A,$0D,$B0,$0B,$3A,$0D,$BE,$0B,$3A,$0D,$BE,$0A,$1E	; $027EB6 data
	dc.b $0D,$F4,$0A,$1E,$0D,$F4,$00,$C0,$0E,$04,$00,$C0,$0E,$04,$00,$C0	; $027EC6 data
	dc.b $0E,$04,$00,$C0,$0E,$04,$0B,$04,$0E,$04,$0B,$04,$0E,$04,$00,$C0	; $027ED6 data
	dc.b $0E,$04,$00,$C0,$0E,$04,$00,$C0,$0E,$04,$00,$C0,$0E,$04,$00,$C0	; $027EE6 data
	dc.b $0E,$04,$00,$C0,$0E,$04,$00,$C0,$0E,$04,$00,$C0,$0E,$04	; $027EF6 data
AnimateTiles_NULL:
	rts	; $027F04
AnimateTiles_AIZ1:
	tst.b	(BOSS_FLAG).w	; $027F06
	bne.s	locret_027F14	; $027F0A
	tst.b	(DYNAMIC_RESIZE_ROUTINE).w	; $027F0C
	bne.w	AnimateTiles_DoAniPLC	; $027F10
locret_027F14:
	rts	; $027F14
AnimateTiles_AIZ2:
	tst.b	(BOSS_FLAG).w	; $027F16
	bne.s	locret_027F4A	; $027F1A
	cmpi.w	#$1C0,(CAMERA_X_POS).w	; $027F1C
	bcc.w	AnimateTiles_DoAniPLC	; $027F22
	lea	(ANIM_COUNTERS).w,a3	; $027F26
	addq.w	#2,a2	; $027F2A
	moveq	#$0,d6	; $027F2C
	bsr.w	AnimateTiles_DoAniPLC_Part2	; $027F2E
	clr.l	(a3)	; $027F32
	clr.l	(a3)	; $027F34
	move.l	#$1CAF46,d1	; $027F36
	move.w	#$1940,d2	; $027F3C
	move.w	#$230,d3	; $027F40
	jmp	(Process_DMA_Queue).l	; $027F44
locret_027F4A:
	rts	; $027F4A
AnimateTiles_HCZ1:
	tst.b	($FFFFEEE8).w	; $027F4C
	beq.s	loc_027F54	; $027F50
	rts	; $027F52
loc_027F54:
	lea	($FFFFF7F4).w,a3	; $027F54
loc_027F58:
	moveq	#$0,d1	; $027F58
	move.w	($FFFFEEE2).w,d1	; $027F5A
	cmp.w	(a3),d1	; $027F5E
	beq.w	loc_028046	; $027F60
	move.w	d1,(a3)	; $027F64
	tst.w	d1	; $027F66
	beq.w	loc_02804A	; $027F68
	bpl.w	loc_027FDE	; $027F6C
	addi.w	#$60,d1	; $027F70
	bcc.w	loc_028046	; $027F74
	move.w	d1,d0	; $027F78
	add.w	d1,d1	; $027F7A
	add.w	d0,d1	; $027F7C
	lsl.w	#5,d1	; $027F7E
	lea	($FFFF7C00).l,a4	; $027F80
	lea	($180000).l,a5	; $027F86
	adda.w	d1,a5	; $027F8C
	move.w	#$5F,d1	; $027F8E
loc_027F92:
	moveq	#$0,d0	; $027F92
	move.b	(a5)+,d0	; $027F94
	add.w	d0,d0	; $027F96
	add.w	d0,d0	; $027F98
	lea	($1CC126).l,a0	; $027F9A
	adda.w	d0,a0	; $027FA0
	move.l	(a0),(a4)	; $027FA2
	lea	$600(a0),a0	; $027FA4
	lea	$180(a4),a4	; $027FA8
	move.l	(a0),(a4)	; $027FAC
	lea	-$17C(a4),a4	; $027FAE
	dbf	d1,loc_027F92	; $027FB2
	move.l	#$FFFF7C00,d1	; $027FB6
	move.w	#$5B80,d2	; $027FBC
	move.w	#$180,d3	; $027FC0
	jsr	(Process_DMA_Queue).l	; $027FC4
	tst.w	$2(a3)	; $027FCA
	bmi.s	loc_027FDA	; $027FCE
	move.w	#$FFFF,$2(a3)	; $027FD0
	bsr.w	AniHCZ_FixLowerBG	; $027FD6
loc_027FDA:
	bra.w	loc_028046	; $027FDA
loc_027FDE:
	neg.w	d1	; $027FDE
	addi.w	#$60,d1	; $027FE0
	bcc.s	loc_028046	; $027FE4
	move.w	d1,d0	; $027FE6
	add.w	d1,d1	; $027FE8
	add.w	d0,d1	; $027FEA
	lsl.w	#5,d1	; $027FEC
	lea	($FFFF7C00).l,a4	; $027FEE
	lea	($180000).l,a5	; $027FF4
	adda.w	d1,a5	; $027FFA
	move.w	#$5F,d1	; $027FFC

 if * <> $28000
  fatal "Section size changed: General/Objects/Objects_026002.asm"
 endif
