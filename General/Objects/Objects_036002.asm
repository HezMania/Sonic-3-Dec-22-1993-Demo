; ROM $036002-$038000 (end exclusive)
 if * <> $36002
  fatal "Section start moved: General/Objects/Objects_036002.asm"
 endif

	move.w	(a1)+,d5	; $036002
	move.w	d5,d0	; $036004
	move.b	$3F(a0),d1	; $036006
	andi.b	#$7F,d1	; $03600A
	beq.s	loc_036012	; $03600E
	sub.w	(a1),d0	; $036010
loc_036012:
	move.w	d0,$32(a0)	; $036012
	move.l	a1,$36(a0)	; $036016
	move.w	$1C(a0),d2	; $03601A
	bpl.s	loc_036022	; $03601E
	neg.w	d2	; $036020
loc_036022:
	tst.w	d2	; $036022
	bne.s	loc_03602A	; $036024
	move.w	#$800,d2	; $036026
loc_03602A:
	moveq	#$0,d0	; $03602A
	move.w	d2,d3	; $03602C
	move.w	d4,d0	; $03602E
	sub.w	$10(a0),d0	; $036030
	bge.s	loc_03603A	; $036034
	neg.w	d0	; $036036
	neg.w	d2	; $036038
loc_03603A:
	moveq	#$0,d1	; $03603A
	move.w	d5,d1	; $03603C
	sub.w	$14(a0),d1	; $03603E
	bge.s	loc_036048	; $036042
	neg.w	d1	; $036044
	neg.w	d3	; $036046
loc_036048:
	cmp.w	d0,d1	; $036048
	bcs.s	loc_03607A	; $03604A
	moveq	#$0,d1	; $03604C
	move.w	d5,d1	; $03604E
	sub.w	$14(a0),d1	; $036050
	swap	d1	; $036054
	divs.w	d3,d1	; $036056
	moveq	#$0,d0	; $036058
	move.w	d4,d0	; $03605A
	sub.w	$10(a0),d0	; $03605C
	beq.s	loc_036066	; $036060
	swap	d0	; $036062
	divs.w	d1,d0	; $036064
loc_036066:
	move.w	d0,$18(a0)	; $036066
	move.w	d3,$1A(a0)	; $03606A
	tst.w	d1	; $03606E
	bpl.s	loc_036074	; $036070
	neg.w	d1	; $036072
loc_036074:
	move.w	d1,$3A(a0)	; $036074
	rts	; $036078
loc_03607A:
	moveq	#$0,d0	; $03607A
	move.w	d4,d0	; $03607C
	sub.w	$10(a0),d0	; $03607E
	swap	d0	; $036082
	divs.w	d2,d0	; $036084
	moveq	#$0,d1	; $036086
	move.w	d5,d1	; $036088
	sub.w	$14(a0),d1	; $03608A
	beq.s	loc_036094	; $03608E
	swap	d1	; $036090
	divs.w	d0,d1	; $036092
loc_036094:
	move.w	d1,$1A(a0)	; $036094
	move.w	d2,$18(a0)	; $036098
	tst.w	d0	; $03609C
	bpl.s	loc_0360A2	; $03609E
	neg.w	d0	; $0360A0
loc_0360A2:
	move.w	d0,$3A(a0)	; $0360A2
	rts	; $0360A6
word_0360A8:
	dc.b $00,$06,$1B,$A0,$00,$C6,$00,$00,$1C,$40,$00,$E6,$02,$80,$1C,$E0	; $0360A8 data
	dc.b $03,$85,$1B,$A0,$03,$C4,$80,$01,$1C,$40,$03,$A6,$02,$C0,$1B,$A0	; $0360B8 data
	dc.b $00,$C6,$1C,$E0,$03,$85,$01,$01,$1C,$40,$03,$66,$02,$80,$1B,$A0	; $0360C8 data
	dc.b $00,$C6,$27,$20,$08,$46,$00,$00,$27,$C0,$08,$66,$02,$00,$28,$60	; $0360D8 data
	dc.b $0A,$86,$28,$60,$08,$46,$01,$80,$27,$C0,$08,$66,$02,$00,$27,$20	; $0360E8 data
	dc.b $0A,$86,$27,$20,$0A,$86,$00,$81,$27,$C0,$0A,$66,$02,$00,$28,$60	; $0360F8 data
	dc.b $08,$46,$28,$60,$0A,$86,$01,$01,$27,$C0,$0A,$66,$02,$00,$27,$20	; $036108 data
	dc.b $08,$46	; $036118 data
word_03611A:
	dc.b $00,$06,$17,$60,$05,$46,$81,$80,$16,$C0,$05,$66,$01,$40,$17,$60	; $03611A data
	dc.b $06,$C5,$17,$60,$06,$C5,$81,$81,$16,$C0,$06,$A6,$01,$40,$17,$60	; $03612A data
	dc.b $05,$46,$16,$20,$06,$C4,$00,$81,$16,$C0,$06,$C6,$01,$80,$17,$60	; $03613A data
	dc.b $05,$46,$2A,$A0,$04,$44,$80,$00,$2B,$40,$04,$66,$02,$C0,$2A,$A0	; $03614A data
	dc.b $07,$44,$2B,$E0,$04,$46,$81,$80,$2B,$40,$04,$66,$02,$C0,$2B,$E0	; $03615A data
	dc.b $07,$46,$2A,$A0,$07,$44,$80,$01,$2B,$40,$07,$26,$02,$C0,$2A,$A0	; $03616A data
	dc.b $04,$44,$2B,$E0,$07,$46,$81,$81,$2B,$40,$07,$26,$02,$C0,$2B,$E0	; $03617A data
	dc.b $04,$46	; $03618A data
sub_03618C:
	cmpi.b	#$2,$35(a0)	; $03618C
	beq.s	loc_036204	; $036192
	subq.b	#1,$3A(a0)	; $036194
	bpl.s	loc_0361CC	; $036198
	cmpi.b	#$3,$35(a0)	; $03619A
	beq.s	loc_0361F2	; $0361A0
	move.w	#$0,$3C(a0)	; $0361A2
	move.b	#$2,$35(a0)	; $0361A8
	movea.l	$36(a0),a1	; $0361AE
	move.w	(a1)+,d0	; $0361B2
	move.w	d0,$2E(a0)	; $0361B4
	move.b	$3F(a0),d1	; $0361B8
	andi.b	#$7F,d1	; $0361BC
	beq.s	loc_0361C6	; $0361C0
	move.w	d0,$3C(a0)	; $0361C2
loc_0361C6:
	move.l	a1,$36(a0)	; $0361C6
	bra.s	loc_036204	; $0361CA
loc_0361CC:
	move.l	$10(a0),d2	; $0361CC
	move.l	$14(a0),d3	; $0361D0
	move.w	$18(a0),d0	; $0361D4
	ext.l	d0	; $0361D8
	asl.l	#8,d0	; $0361DA
	add.l	d0,d2	; $0361DC
	move.w	$1A(a0),d0	; $0361DE
	ext.l	d0	; $0361E2
	asl.l	#8,d0	; $0361E4
	add.l	d0,d3	; $0361E6
	move.l	d2,$10(a0)	; $0361E8
	move.l	d3,$14(a0)	; $0361EC
	rts	; $0361F0
loc_0361F2:
	tst.b	$3E(a0)	; $0361F2
	bpl.s	loc_0361FC	; $0361F6
	neg.w	$1C(a0)	; $0361F8
loc_0361FC:
	move.b	#$0,$35(a0)	; $0361FC
	rts	; $036202
loc_036204:
	move.w	$3C(a0),d0	; $036204
	add.w	d0,d0	; $036208
	tst.b	$3F(a0)	; $03620A
	bpl.s	loc_036212	; $03620E
	neg.w	d0	; $036210
loc_036212:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $036212
	muls.w	#$5800,d0	; $036218
	swap	d0	; $03621C
	add.w	$30(a0),d0	; $03621E
	move.w	d0,$10(a0)	; $036222
	move.w	$32(a0),d0	; $036226
	add.w	$3C(a0),d0	; $03622A
	move.w	d0,$14(a0)	; $03622E
	moveq	#$2,d1	; $036232
	move.w	$1C(a0),d0	; $036234
	bpl.s	loc_03623C	; $036238
	neg.w	d0	; $03623A
loc_03623C:
	cmpi.w	#$C00,d0	; $03623C
	bne.s	loc_036244	; $036240
	moveq	#$3,d1	; $036242
loc_036244:
	move.b	$3F(a0),d0	; $036244
	andi.b	#$7F,d0	; $036248
	beq.s	loc_036256	; $03624C
	sub.w	d1,$3C(a0)	; $03624E
	bgt.s	locret_036286	; $036252
	bra.s	loc_036264	; $036254
loc_036256:
	add.w	d1,$3C(a0)	; $036256
	move.w	$2E(a0),d0	; $03625A
	cmp.w	$3C(a0),d0	; $03625E
	bhi.s	locret_036286	; $036262
loc_036264:
	move.b	#$3,$35(a0)	; $036264
	movea.l	$36(a0),a2	; $03626A
	move.w	(a2)+,d4	; $03626E
	move.w	(a2)+,d5	; $036270
	move.w	$1C(a0),d2	; $036272
	bpl.s	loc_03627A	; $036276
	neg.w	d2	; $036278
loc_03627A:
	tst.w	d2	; $03627A
	bne.s	loc_036282	; $03627C
	move.w	#$800,d2	; $03627E
loc_036282:
	bra.w	loc_03602A	; $036282
locret_036286:
	rts	; $036286
Map_MGZTopPlatform:
	dc.b $00,$06,$00,$14,$00,$22	; $036288 data
word_03628E:
	dc.b $00,$02,$F4,$0A,$00,$00,$FF,$E8,$F4,$0A,$00,$09,$00,$00	; $03628E data
word_03629C:
	dc.b $00,$02,$F4,$0A,$00,$12,$FF,$E8,$F4,$0A,$00,$1B,$00,$00	; $03629C data
word_0362AA:
	dc.b $00,$01,$08,$09,$00,$00,$FF,$F4	; $0362AA data
Obj_MGZTopLauncher:
	move.l	#$36288,$C(a0)	; $0362B2
	move.w	#$43FF,$A(a0)	; $0362BA
	ori.b	#$4,$4(a0)	; $0362C0
	move.w	#$200,$8(a0)	; $0362C6
	move.b	#$C,$7(a0)	; $0362CC
	move.b	#$8,$6(a0)	; $0362D2
	move.b	#$2,$22(a0)	; $0362D8
	move.w	#$10,$30(a0)	; $0362DE
	move.w	#$C00,d0	; $0362E4
	btst	#$0,$2A(a0)	; $0362E8
	beq.s	loc_0362F2	; $0362EE
	neg.w	d0	; $0362F0
loc_0362F2:
	move.w	d0,$18(a0)	; $0362F2
	jsr	(Create_New_Sprite3_01B458).l	; $0362F6
	bne.s	loc_03630E	; $0362FC
	move.l	#Obj_MGZTopPlatform,(a1)	; $0362FE
	move.b	#$1,$2C(a1)	; $036304
	move.w	a1,$3E(a0)	; $03630A
loc_03630E:
	move.l	#loc_036314,(a0)	; $03630E
loc_036314:
	movea.w	$3E(a0),a1	; $036314
	move.w	$10(a0),$10(a1)	; $036318
	move.w	$14(a0),$14(a1)	; $03631E
	addq.w	#4,$24(a1)	; $036324
	cmpi.b	#$4,$40(a1)	; $036328
	beq.s	loc_036338	; $03632E
	cmpi.b	#$4,$42(a1)	; $036330
	bne.s	loc_03633E	; $036336
loc_036338:
	move.l	#loc_036344,(a0)	; $036338
loc_03633E:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $03633E
loc_036344:
	movea.w	$3E(a0),a1	; $036344
	addq.w	#1,$14(a0)	; $036348
	subq.w	#1,$30(a0)	; $03634C
	bne.s	loc_03635E	; $036350
	move.l	#loc_036398,(a0)	; $036352
	move.w	#$7F00,$10(a0)	; $036358
loc_03635E:
	cmpi.w	#$4,$30(a0)	; $03635E
	beq.s	loc_03637A	; $036364
	bcs.s	loc_036398	; $036366
	move.w	$10(a0),$10(a1)	; $036368
	move.w	$14(a0),$14(a1)	; $03636E
	addq.w	#4,$24(a1)	; $036374
	bra.s	loc_036398	; $036378
loc_03637A:
	move.w	$18(a0),d1	; $03637A
	move.w	d1,$18(a1)	; $03637E
	move.w	d1,$1C(a1)	; $036382
	move.b	#$1,$34(a1)	; $036386
	bclr	#$1,$2A(a1)	; $03638C
	move.b	#$0,$2C(a1)	; $036392
loc_036398:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $036398
Obj_CGZBladePlatform:
	move.l	#$364E0,$C(a0)	; $03639E
	move.w	#$6300,$A(a0)	; $0363A6
	ori.b	#$4,$4(a0)	; $0363AC
	move.w	#$280,$8(a0)	; $0363B2
	move.b	#$20,$7(a0)	; $0363B8
	move.b	#$8,$6(a0)	; $0363BE
	move.w	$14(a0),$32(a0)	; $0363C4
	bset	#$7,$2A(a0)	; $0363CA
	jsr	(Create_New_Sprite3_01B458).l	; $0363D0
	bne.w	loc_036434	; $0363D6
	move.l	#loc_0364B4,(a1)	; $0363DA
	move.w	$10(a0),$10(a1)	; $0363E0
	move.w	$14(a0),$14(a1)	; $0363E6
	subi.w	#$10,$10(a1)	; $0363EC
	addi.w	#$C,$14(a1)	; $0363F2
	move.b	#$A6,$28(a1)	; $0363F8
	move.w	a0,$3E(a1)	; $0363FE
	jsr	(Create_New_Sprite3_01B458).l	; $036402
	bne.w	loc_036434	; $036408
	move.l	#loc_0364CA,(a1)	; $03640C
	move.w	$10(a0),$10(a1)	; $036412
	move.w	$14(a0),$14(a1)	; $036418
	addi.w	#$10,$10(a1)	; $03641E
	addi.w	#$14,$14(a1)	; $036424
	move.b	#$A6,$28(a1)	; $03642A
	move.w	a0,$3E(a1)	; $036430
loc_036434:
	move.l	#loc_03643A,(a0)	; $036434
loc_03643A:
	move.b	$2A(a0),d0	; $03643A
	andi.b	#$18,d0	; $03643E
	beq.s	loc_036466	; $036442
	move.w	#$80,d1	; $036444
	cmpi.b	#$18,d0	; $036448
	bne.s	loc_036452	; $03644C
	move.w	#$100,d1	; $03644E
loc_036452:
	add.w	d1,$36(a0)	; $036452
	cmpi.w	#$8000,$36(a0)	; $036456
	bcs.s	loc_036464	; $03645C
	move.w	#$8000,$36(a0)	; $03645E
loc_036464:
	bra.s	loc_03647A	; $036464
loc_036466:
	tst.w	$36(a0)	; $036466
	beq.s	loc_03647A	; $03646A
	subi.w	#$100,$36(a0)	; $03646C
	bcc.s	loc_03647A	; $036472
	move.w	#$0,$36(a0)	; $036474
loc_03647A:
	move.w	$32(a0),d0	; $03647A
	add.b	$36(a0),d0	; $03647E
	move.w	d0,$14(a0)	; $036482
	moveq	#$0,d1	; $036486
	move.b	$7(a0),d1	; $036488
	addi.w	#$7,d1	; $03648C
	moveq	#$0,d2	; $036490
	move.b	$6(a0),d2	; $036492
	move.w	d2,d3	; $036496
	addq.w	#1,d3	; $036498
	move.w	$10(a0),d4	; $03649A
	jsr	(SolidObjectFull).l	; $03649E
	addq.b	#1,$22(a0)	; $0364A4
	andi.b	#$3,$22(a0)	; $0364A8
	jmp	(Draw_Sprite_01A5CE).l	; $0364AE
loc_0364B4:
	movea.w	$3E(a0),a1	; $0364B4
	move.w	$14(a1),$14(a0)	; $0364B8
	addi.w	#$8,$14(a0)	; $0364BE
	jmp	(Add_SpriteToCollisionResponseList).l	; $0364C4
loc_0364CA:
	movea.w	$3E(a0),a1	; $0364CA
	move.w	$14(a1),$14(a0)	; $0364CE
	addi.w	#$10,$14(a0)	; $0364D4
	jmp	(Add_SpriteToCollisionResponseList).l	; $0364DA
Map_CGZBladePlatform:
	dc.b $00,$08,$00,$16,$00,$08,$00,$16	; $0364E0 data
word_0364E8:
	dc.b $00,$02,$F7,$0E,$00,$0C,$FF,$E0,$F7,$0F,$00,$18,$00,$00	; $0364E8 data
word_0364F6:
	dc.b $00,$06,$FF,$04,$E0,$28,$FF,$E0,$07,$0C,$E0,$2A,$FF,$E0,$07,$04	; $0364F6 data
	dc.b $E0,$2E,$00,$00,$0F,$0C,$E0,$30,$00,$00,$F7,$0E,$00,$0C,$FF,$E0	; $036506 data
	dc.b $F7,$0F,$00,$18,$00,$00	; $036516 data
Obj_BPZElephantBlock:
	move.l	#$3667E,$C(a0)	; $03651C
	move.w	#$300,$A(a0)	; $036524
	ori.b	#$4,$4(a0)	; $03652A
	move.w	#$280,$8(a0)	; $036530
	move.b	#$30,$7(a0)	; $036536
	move.b	#$10,$6(a0)	; $03653C
	move.w	$10(a0),$30(a0)	; $036542
	bset	#$6,$4(a0)	; $036548
	move.w	#$1,$16(a0)	; $03654E
	lea	$18(a0),a2	; $036554
	move.w	$10(a0),(a2)+	; $036558
	move.w	$14(a0),(a2)+	; $03655C
	move.w	#$0,(a2)+	; $036560
	move.b	$2C(a0),d0	; $036564
	lsl.w	#8,d0	; $036568
	move.w	d0,$38(a0)	; $03656A
	bset	#$7,$2A(a0)	; $03656E
	btst	#$0,$2A(a0)	; $036574
	beq.s	loc_036590	; $03657A
	move.w	d0,$34(a0)	; $03657C
	move.b	#$1,$3A(a0)	; $036580
	move.l	#loc_0365EE,(a0)	; $036586
	bra.w	loc_0365EE	; $03658C
loc_036590:
	move.l	#loc_036596,(a0)	; $036590
loc_036596:
	bsr.w	sub_036646	; $036596
	lea	$18(a0),a2	; $03659A
	move.w	$30(a0),d0	; $03659E
	move.b	$34(a0),d1	; $0365A2
	ext.w	d1	; $0365A6
	sub.w	d1,d0	; $0365A8
	move.w	d0,(a2)	; $0365AA
	move.w	$30(a0),d0	; $0365AC
	asr.w	#1,d1	; $0365B0
	sub.w	d1,d0	; $0365B2
	move.w	d0,$10(a0)	; $0365B4
	addq.w	#8,d1	; $0365B8
	move.b	d1,$7(a0)	; $0365BA
	move.w	#$0,$4(a2)	; $0365BE
	cmpi.w	#$20,d1	; $0365C4
	bcs.s	loc_0365D0	; $0365C8
	move.w	#$1,$4(a2)	; $0365CA
loc_0365D0:
	addi.w	#$7,d1	; $0365D0
	moveq	#$0,d2	; $0365D4
	move.b	$6(a0),d2	; $0365D6
	move.w	d2,d3	; $0365DA
	addq.w	#1,d3	; $0365DC
	move.w	$10(a0),d4	; $0365DE
	jsr	(SolidObjectFull).l	; $0365E2
	jmp	(Draw_Sprite_01A5CE).l	; $0365E8
loc_0365EE:
	bsr.w	sub_036646	; $0365EE
	lea	$18(a0),a2	; $0365F2
	move.w	$30(a0),d0	; $0365F6
	move.b	$34(a0),d1	; $0365FA
	ext.w	d1	; $0365FE
	add.w	d1,d0	; $036600
	move.w	d0,(a2)	; $036602
	move.w	$30(a0),d0	; $036604
	asr.w	#1,d1	; $036608
	add.w	d1,d0	; $03660A
	move.w	d0,$10(a0)	; $03660C
	addq.w	#8,d1	; $036610
	move.b	d1,$7(a0)	; $036612
	move.w	#$0,$4(a2)	; $036616
	cmpi.w	#$20,d1	; $03661C
	bcs.s	loc_036628	; $036620
	move.w	#$1,$4(a2)	; $036622
loc_036628:
	addi.w	#$7,d1	; $036628
	moveq	#$0,d2	; $03662C
	move.b	$6(a0),d2	; $03662E
	move.w	d2,d3	; $036632
	addq.w	#1,d3	; $036634
	move.w	$10(a0),d4	; $036636
	jsr	(SolidObjectFull).l	; $03663A
	jmp	(Draw_Sprite_01A5CE).l	; $036640
sub_036646:
	tst.b	$3A(a0)	; $036646
	bne.s	loc_036668	; $03664A
	move.w	$38(a0),d0	; $03664C
	addi.w	#$80,$34(a0)	; $036650
	cmp.w	$34(a0),d0	; $036656
	bhi.s	loc_036666	; $03665A
	move.w	d0,$34(a0)	; $03665C
	move.b	#$1,$3A(a0)	; $036660
loc_036666:
	bra.s	locret_03667C	; $036666
loc_036668:
	subi.w	#$80,$34(a0)	; $036668
	bhi.s	locret_03667C	; $03666E
	move.w	#$0,$34(a0)	; $036670
	move.b	#$0,$3A(a0)	; $036676
locret_03667C:
	rts	; $03667C
Map_BPZElephantBlock:
	dc.b $00,$04,$00,$12	; $03667E data
word_036682:
	dc.b $00,$02,$F0,$0F,$00,$6E,$FF,$F8,$F0,$0F,$00,$7E,$00,$18	; $036682 data
word_036690:
	dc.b $00,$03,$F0,$0F,$00,$6E,$FF,$F8,$F0,$0F,$00,$7E,$00,$18,$F0,$0F	; $036690 data
	dc.b $00,$7E,$00,$38	; $0366A0 data
Obj_BPZBalloon:
	move.l	#$367BE,$C(a0)	; $0366A4
	move.w	#$6300,$A(a0)	; $0366AC
	ori.b	#$4,$4(a0)	; $0366B2
	move.w	#$200,$8(a0)	; $0366B8
	move.b	#$10,$7(a0)	; $0366BE
	move.b	#$10,$6(a0)	; $0366C4
	move.b	#$D7,$28(a0)	; $0366CA
	move.l	#loc_0366D6,(a0)	; $0366D0
loc_0366D6:
	tst.b	$29(a0)	; $0366D6
	beq.w	loc_036770	; $0366DA
	lea	(PLAYER_1).w,a1	; $0366DE
	bclr	#$0,$29(a0)	; $0366E2
	beq.s	loc_0366EC	; $0366E8
	bsr.s	sub_036702	; $0366EA
loc_0366EC:
	lea	(PLAYER_2).w,a1	; $0366EC
	bclr	#$1,$29(a0)	; $0366F0
	beq.s	loc_0366FA	; $0366F6
	bsr.s	sub_036702	; $0366F8
loc_0366FA:
	clr.b	$29(a0)	; $0366FA
	bra.w	loc_036770	; $0366FE
sub_036702:
	move.w	$10(a0),d1	; $036702
	move.w	$14(a0),d2	; $036706
	sub.w	$10(a1),d1	; $03670A
	sub.w	$14(a1),d2	; $03670E
	jsr	(loc_00226C).l	; $036712
	move.b	d0,d1	; $036718
	subi.b	#$20,d1	; $03671A
	cmpi.b	#$40,d1	; $03671E
	bcc.s	loc_036732	; $036722
	move.w	#$F700,$1A(a1)	; $036724
	move.b	#$1,$20(a0)	; $03672A
	bra.s	loc_036752	; $036730
loc_036732:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $036732
	muls.w	#$FB80,d1	; $036738
	asr.l	#8,d1	; $03673C
	move.w	d1,$18(a1)	; $03673E
	muls.w	#$FB80,d0	; $036742
	asr.l	#8,d0	; $036746
	move.w	d0,$1A(a1)	; $036748
	move.b	#$2,$20(a0)	; $03674C
loc_036752:
	bset	#$1,$2A(a1)	; $036752
	bclr	#$4,$2A(a1)	; $036758
	bclr	#$5,$2A(a1)	; $03675E
	clr.b	$40(a1)	; $036764
	moveq	#$7B,d0	; $036768
	jmp	(loc_00160A).l	; $03676A
loc_036770:
	lea	(Ani_BPZBalloon).l,a1	; $036770
	jsr	(Animate_Sprite_01A5E4).l	; $036776
	cmpi.b	#$5,$22(a0)	; $03677C
	bcs.s	loc_036792	; $036782
	cmpi.b	#$7,$22(a0)	; $036784
	bcc.s	loc_036792	; $03678A
	jsr	(Add_SpriteToCollisionResponseList).l	; $03678C
loc_036792:
	jmp	(Draw_Sprite_01A5CE).l	; $036792
Ani_BPZBalloon:
	dc.b $00,$08,$00,$18,$00,$1D,$00,$21	; $036798 data
byte_0367A0:
	dc.b $05,$00,$01,$02,$03,$04,$06,$05,$05,$05,$05,$05,$06,$05,$FE,$02	; $0367A0 data
byte_0367B0:
	dc.b $02,$07,$08,$FD,$03	; $0367B0 data
byte_0367B5:
	dc.b $02,$08,$FD,$03	; $0367B5 data
byte_0367B9:
	dc.b $1F,$09,$FD,$00,$00	; $0367B9 data
Map_BPZBalloon:
	dc.b $00,$14,$00,$22,$00,$30,$00,$3E,$00,$4C,$00,$5A,$00,$68,$00,$76	; $0367BE data
	dc.b $00,$84,$00,$98	; $0367CE data
word_0367D2:
	dc.b $00,$02,$08,$00,$00,$13,$FF,$FC,$0D,$00,$E0,$12,$FF,$FC	; $0367D2 data
word_0367E0:
	dc.b $00,$02,$08,$00,$00,$14,$FF,$FC,$0D,$00,$E0,$12,$FF,$FC	; $0367E0 data
word_0367EE:
	dc.b $00,$02,$02,$05,$00,$15,$FF,$F8,$0D,$00,$E0,$12,$FF,$FC	; $0367EE data
word_0367FC:
	dc.b $00,$02,$00,$05,$00,$19,$FF,$F8,$0D,$00,$E0,$12,$FF,$FC	; $0367FC data
word_03680A:
	dc.b $00,$02,$F8,$0A,$00,$1D,$FF,$F4,$0D,$00,$E0,$12,$FF,$FC	; $03680A data
word_036818:
	dc.b $00,$02,$F0,$0F,$00,$26,$FF,$F0,$0D,$00,$E0,$12,$FF,$FC	; $036818 data
word_036826:
	dc.b $00,$02,$F0,$0F,$00,$36,$FF,$F0,$0D,$00,$E0,$12,$FF,$FC	; $036826 data
word_036834:
	dc.b $00,$02,$F0,$0F,$00,$46,$FF,$F0,$0D,$00,$E0,$12,$FF,$FC	; $036834 data
word_036842:
	dc.b $00,$03,$F0,$0B,$00,$56,$FF,$E8,$F0,$0B,$00,$62,$00,$00,$0D,$00	; $036842 data
	dc.b $E0,$12,$FF,$FC	; $036852 data
word_036856:
	dc.b $00,$01,$0D,$00,$E0,$12,$FF,$FC	; $036856 data
Obj_DPZDisolvingSandBar:
	move.l	#$369BE,$C(a0)	; $03685E
	move.w	#$4280,$A(a0)	; $036866
	ori.b	#$4,$4(a0)	; $03686C
	move.w	#$200,$8(a0)	; $036872
	move.b	#$20,$7(a0)	; $036878
	move.b	#$10,$6(a0)	; $03687E
	tst.b	$2C(a0)	; $036884
	beq.s	loc_03689E	; $036888
	move.l	#$369FA,$C(a0)	; $03688A
	move.b	#$30,$7(a0)	; $036892
	move.b	#$F,$3D(a0)	; $036898
loc_03689E:
	move.b	$3D(a0),$3C(a0)	; $03689E
	bset	#$7,$2A(a0)	; $0368A4
	move.l	#loc_0368B0,(a0)	; $0368AA
loc_0368B0:
	tst.b	$20(a0)	; $0368B0
	bne.s	loc_0368EA	; $0368B4
	move.b	$2A(a0),d0	; $0368B6
	andi.b	#$18,d0	; $0368BA
	beq.s	loc_0368C6	; $0368BE
	move.b	#$1,$3A(a0)	; $0368C0
loc_0368C6:
	tst.b	$3A(a0)	; $0368C6
	beq.s	loc_0368EA	; $0368CA
	subq.b	#1,$3C(a0)	; $0368CC
	bpl.s	loc_0368EA	; $0368D0
	tst.b	$20(a0)	; $0368D2
	bne.s	loc_0368EA	; $0368D6
	move.b	$3D(a0),$3C(a0)	; $0368D8
	move.b	#$0,$3A(a0)	; $0368DE
	move.b	#$1,$20(a0)	; $0368E4
loc_0368EA:
	lea	(Ani_DPZDissolvingSandBar).l,a1	; $0368EA
	jsr	(Animate_Sprite_01A5E4).l	; $0368F0
	moveq	#$0,d0	; $0368F6
	move.b	$22(a0),d0	; $0368F8
	move.b	byte_03694A(pc,d0.w),d3	; $0368FC
	bne.s	loc_036934	; $036900
	lea	(PLAYER_1).w,a1	; $036902
	bclr	#$3,$2A(a0)	; $036906
	beq.s	loc_03691A	; $03690C
	bclr	#$3,$2A(a1)	; $03690E
	bset	#$1,$2A(a1)	; $036914
loc_03691A:
	lea	(PLAYER_2).w,a1	; $03691A
	bclr	#$4,$2A(a0)	; $03691E
	beq.s	loc_036932	; $036924
	bclr	#$3,$2A(a1)	; $036926
	bset	#$1,$2A(a1)	; $03692C
loc_036932:
	bra.s	loc_036944	; $036932
loc_036934:
	moveq	#$0,d1	; $036934
	move.b	$7(a0),d1	; $036936
	move.w	$10(a0),d4	; $03693A
	jsr	(SolidObjectTop).l	; $03693E
loc_036944:
	jmp	(Draw_Sprite_01A5CE).l	; $036944
byte_03694A:
	dc.b $11,$11,$11,$11,$10,$0F,$0E,$0D,$0C,$0B,$0A,$09,$08,$07,$06,$05	; $03694A data
	dc.b $04,$03,$02,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03695A data
Ani_DPZDissolvingSandBar:
	dc.b $00,$08,$00,$0E,$00,$35,$00,$39	; $03696A data
byte_036972:
	dc.b $09,$00,$01,$02,$03,$FF	; $036972 data
byte_036978:
	dc.b $00,$04,$05,$05,$06,$07,$07,$08,$09,$09,$0A,$0B,$0B,$0C,$0D,$0D	; $036978 data
	dc.b $0E,$0F,$0F,$10,$11,$11,$12,$13,$13,$14,$15,$15,$16,$17,$17,$18	; $036988 data
	dc.b $19,$19,$1A,$1B,$1B,$FD,$02	; $036998 data
byte_03699F:
	dc.b $7F,$1C,$FD,$03	; $03699F data
byte_0369A3:
	dc.b $00,$1B,$1A,$19,$18,$17,$16,$15,$14,$13,$12,$11,$10,$0F,$0E,$0D	; $0369A3 data
	dc.b $0C,$0B,$0A,$09,$08,$07,$06,$05,$04,$FD,$00	; $0369B3 data
Map_DPZDissolvingSandBar:
	dc.b $00,$76,$00,$84,$00,$92,$00,$A0,$00,$AE,$00,$AE,$00,$AE,$00,$AE	; $0369BE data
	dc.b $00,$BC,$00,$BC,$00,$BC,$00,$BC,$00,$CA,$00,$CA,$00,$CA,$00,$CA	; $0369CE data
	dc.b $00,$D8,$00,$D8,$00,$D8,$00,$D8,$00,$E6,$00,$E6,$00,$E6,$00,$E6	; $0369DE data
	dc.b $00,$F4,$00,$F4,$00,$F4,$00,$F4,$02,$06,$01,$02	; $0369EE data
Map_DPZDissolvingSandBar2:
	dc.b $00,$C6,$00,$E0,$00,$FA,$01,$14,$01,$2E,$01,$2E,$01,$2E,$01,$2E	; $0369FA data
	dc.b $01,$48,$01,$48,$01,$48,$01,$48,$01,$62,$01,$62,$01,$62,$01,$62	; $036A0A data
	dc.b $01,$7C,$01,$7C,$01,$7C,$01,$7C,$01,$96,$01,$96,$01,$96,$01,$96	; $036A1A data
	dc.b $01,$B0,$01,$B0,$01,$B0,$01,$B0,$01,$CA	; $036A2A data
word_036A34:
	dc.b $00,$02,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F,$00,$10,$00,$00	; $036A34 data
word_036A42:
	dc.b $00,$02,$F0,$0F,$00,$10,$FF,$E0,$F0,$0F,$00,$20,$00,$00	; $036A42 data
word_036A50:
	dc.b $00,$02,$F0,$0F,$00,$20,$FF,$E0,$F0,$0F,$00,$30,$00,$00	; $036A50 data
word_036A5E:
	dc.b $00,$02,$F0,$0F,$00,$30,$FF,$E0,$F0,$0F,$00,$00,$00,$00	; $036A5E data
word_036A6C:
	dc.b $00,$02,$F0,$0F,$00,$40,$FF,$E0,$F0,$0F,$00,$40,$00,$00	; $036A6C data
word_036A7A:
	dc.b $00,$02,$F0,$0F,$00,$50,$FF,$E0,$F0,$0F,$00,$50,$00,$00	; $036A7A data
word_036A88:
	dc.b $00,$02,$F8,$0F,$00,$60,$FF,$E0,$F8,$0F,$00,$60,$00,$00	; $036A88 data
word_036A96:
	dc.b $00,$02,$F8,$0F,$00,$70,$FF,$E0,$F8,$0F,$00,$70,$00,$00	; $036A96 data
word_036AA4:
	dc.b $00,$02,$00,$0F,$00,$80,$FF,$E0,$00,$0F,$00,$80,$00,$00	; $036AA4 data
word_036AB2:
	dc.b $00,$02,$08,$0E,$00,$90,$FF,$E0,$08,$0E,$00,$90,$00,$00	; $036AB2 data
word_036AC0:
	dc.b $00,$04,$F0,$0F,$00,$00,$FF,$C0,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F	; $036AC0 data
	dc.b $00,$10,$00,$00,$F0,$0F,$00,$00,$00,$20	; $036AD0 data
word_036ADA:
	dc.b $00,$04,$F0,$0F,$00,$10,$FF,$C0,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F	; $036ADA data
	dc.b $00,$20,$00,$00,$F0,$0F,$00,$00,$00,$20	; $036AEA data
word_036AF4:
	dc.b $00,$04,$F0,$0F,$00,$20,$FF,$C0,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F	; $036AF4 data
	dc.b $00,$30,$00,$00,$F0,$0F,$00,$00,$00,$20	; $036B04 data
word_036B0E:
	dc.b $00,$04,$F0,$0F,$00,$30,$FF,$C0,$F0,$0F,$00,$00,$FF,$E0,$F0,$0F	; $036B0E data
	dc.b $00,$00,$00,$00,$F0,$0F,$00,$00,$00,$20	; $036B1E data
word_036B28:
	dc.b $00,$04,$F0,$0F,$00,$40,$FF,$C0,$F0,$0F,$00,$40,$FF,$E0,$F0,$0F	; $036B28 data
	dc.b $00,$40,$00,$00,$F0,$0F,$00,$40,$00,$20	; $036B38 data
word_036B42:
	dc.b $00,$04,$F0,$0F,$00,$50,$FF,$C0,$F0,$0F,$00,$50,$FF,$E0,$F0,$0F	; $036B42 data
	dc.b $00,$50,$00,$00,$F0,$0F,$00,$50,$00,$20	; $036B52 data
word_036B5C:
	dc.b $00,$04,$F8,$0F,$00,$60,$FF,$C0,$F8,$0F,$00,$60,$FF,$E0,$F8,$0F	; $036B5C data
	dc.b $00,$60,$00,$00,$F8,$0F,$00,$60,$00,$20	; $036B6C data
word_036B76:
	dc.b $00,$04,$F8,$0F,$00,$70,$FF,$C0,$F8,$0F,$00,$70,$FF,$E0,$F8,$0F	; $036B76 data
	dc.b $00,$70,$00,$00,$F8,$0F,$00,$70,$00,$20	; $036B86 data
word_036B90:
	dc.b $00,$04,$00,$0F,$00,$80,$FF,$C0,$00,$0F,$00,$80,$FF,$E0,$00,$0F	; $036B90 data
	dc.b $00,$80,$00,$00,$00,$0F,$00,$80,$00,$20	; $036BA0 data
word_036BAA:
	dc.b $00,$04,$08,$0E,$00,$90,$FF,$C0,$08,$0E,$00,$90,$FF,$E0,$08,$0E	; $036BAA data
	dc.b $00,$90,$00,$00,$08,$0E,$00,$90,$00,$20	; $036BBA data
word_036BC4:
	dc.b $00,$00	; $036BC4 data
Obj_DPZButton:
	move.l	#$36C74,$C(a0)	; $036BC6
	move.w	#$4280,$A(a0)	; $036BCE
	ori.b	#$4,$4(a0)	; $036BD4
	move.w	#$280,$8(a0)	; $036BDA
	move.b	#$C,$7(a0)	; $036BE0
	move.b	#$8,$6(a0)	; $036BE6
	move.l	#loc_036BF2,(a0)	; $036BEC
loc_036BF2:
	move.w	#$C,d1	; $036BF2
	move.w	#$2,d3	; $036BF6
	move.w	$10(a0),d4	; $036BFA
	jsr	(SolidObjectTop).l	; $036BFE
	lea	($FFFFFC5C).w,a2	; $036C04
	move.b	#$0,$22(a0)	; $036C08
	move.b	$2C(a0),d0	; $036C0E
	andi.w	#$F,d0	; $036C12
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $036C16
	lea	$0(a3,d0.w),a3	; $036C1A
	moveq	#$0,d3	; $036C1E
	move.b	$2A(a0),d0	; $036C20
	andi.b	#$18,d0	; $036C24
	bne.s	loc_036C34	; $036C28
	bclr	d3,(a3)	; $036C2A
	move.l	#$2E000A,(a2)	; $036C2C
	bra.s	loc_036C6E	; $036C32
loc_036C34:
	tst.b	(a3)	; $036C34
	bne.s	loc_036C46	; $036C36
	moveq	#$5B,d0	; $036C38
	jsr	(loc_00160A).l	; $036C3A
	move.b	#$0,$24(a0)	; $036C40
loc_036C46:
	bset	d3,(a3)	; $036C46
	move.b	#$1,$22(a0)	; $036C48
	subq.b	#1,$24(a0)	; $036C4E
	bpl.s	loc_036C6E	; $036C52
	move.b	#$3,$24(a0)	; $036C54
	move.w	(a2),d0	; $036C5A
	move.l	#$2E000A,(a2)	; $036C5C
	cmpi.w	#$2E,d0	; $036C62
	bne.s	loc_036C6E	; $036C66
	move.l	#$C2E0A0E,(a2)	; $036C68
loc_036C6E:
	jmp	(Draw_Sprite_01A5CE).l	; $036C6E
	dc.b $00,$04,$00,$0C,$00,$01,$FC,$08,$00,$9C,$FF,$F4,$00,$01,$FC,$08	; $036C74 data
	dc.b $00,$9F,$FF,$F4	; $036C84 data
Obj_2PItem:
	move.l	#$373CA,$C(a0)	; $036C88
	move.w	#$3C6,$A(a0)	; $036C90
	ori.b	#$4,$4(a0)	; $036C96
	move.w	#$280,$8(a0)	; $036C9C
	move.b	#$8,$7(a0)	; $036CA2
	move.b	#$8,$6(a0)	; $036CA8
	move.b	#$4,$1F(a0)	; $036CAE
	move.b	#$8,$1E(a0)	; $036CB4
	move.w	$10(a0),$30(a0)	; $036CBA
	move.w	$14(a0),$32(a0)	; $036CC0
	move.b	$2C(a0),$26(a0)	; $036CC6
	moveq	#$1,d0	; $036CCC
	bclr	#$0,$2A(a0)	; $036CCE
	beq.s	loc_036CD8	; $036CD4
	neg.b	d0	; $036CD6
loc_036CD8:
	move.b	d0,$27(a0)	; $036CD8
	move.b	#$3,$20(a0)	; $036CDC
	move.b	#$7,$20(a0)	; $036CE2
	move.b	#$C7,$28(a0)	; $036CE8
	move.l	#loc_036CF4,(a0)	; $036CEE
loc_036CF4:
	bsr.s	sub_036D60	; $036CF4
	move.b	$26(a0),d0	; $036CF6
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $036CFA
	asl.w	#3,d1	; $036D00
	move.w	d1,d2	; $036D02
	add.w	d1,d1	; $036D04
	add.w	d1,d2	; $036D06
	add.w	d1,d1	; $036D08
	add.w	d2,d1	; $036D0A
	asr.w	#8,d1	; $036D0C
	add.w	$30(a0),d1	; $036D0E
	and.w	(SCREEN_X_WRAP_VALUE).w,d1	; $036D12
	addi.w	#$400,d1	; $036D16
	move.w	d1,$10(a0)	; $036D1A
	asl.w	#3,d0	; $036D1E
	move.w	d0,d2	; $036D20
	add.w	d0,d0	; $036D22
	add.w	d0,d2	; $036D24
	add.w	d0,d0	; $036D26
	add.w	d2,d0	; $036D28
	asr.w	#8,d0	; $036D2A
	add.w	$32(a0),d0	; $036D2C
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $036D30
	bne.s	loc_036D3C	; $036D36
	and.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $036D38
loc_036D3C:
	move.w	d0,$14(a0)	; $036D3C
	move.b	$27(a0),d0	; $036D40
	add.b	d0,$26(a0)	; $036D44
	lea	(Ani_2PItem).l,a1	; $036D48
	jsr	(Animate_Sprite_01A5E4).l	; $036D4E
	jsr	(Add_SpriteToCollisionResponseList).l	; $036D54
	jmp	(Draw_Sprite_01A5CE).l	; $036D5A
sub_036D60:
	tst.b	$29(a0)	; $036D60
	beq.s	locret_036D86	; $036D64
	lea	(PLAYER_1).w,a2	; $036D66
	bclr	#$0,$29(a0)	; $036D6A
	beq.s	loc_036D74	; $036D70
	bsr.s	sub_036D88	; $036D72
loc_036D74:
	lea	(PLAYER_2).w,a2	; $036D74
	bclr	#$1,$29(a0)	; $036D78
	beq.s	loc_036D82	; $036D7E
	bsr.s	sub_036D88	; $036D80
loc_036D82:
	clr.b	$29(a0)	; $036D82
locret_036D86:
	rts	; $036D86
sub_036D88:
	moveq	#$0,d0	; $036D88
	move.b	$20(a0),d0	; $036D8A
	add.w	d0,d0	; $036D8E
	move.w	off_036D9A(pc,d0.w),d0	; $036D90
	jsr	off_036D9A(pc,d0.w)	; $036D94
	rts	; $036D98
off_036D9A:
	dc.w loc_036DAA-off_036D9A	; $036D9A
	dc.w loc_036DFC-off_036D9A	; $036D9C
	dc.w loc_036E4E-off_036D9A	; $036D9E
	dc.w loc_036F0C-off_036D9A	; $036DA0
	dc.w loc_036F36-off_036D9A	; $036DA2
	dc.w loc_036F76-off_036D9A	; $036DA4
	dc.w loc_036F9A-off_036D9A	; $036DA6
	dc.w locret_036FBE-off_036D9A	; $036DA8
loc_036DAA:
	bset	#$2,$2B(a2)	; $036DAA
	move.b	#$4B,$36(a2)	; $036DB0
	cmpa.w	#$B000,a2	; $036DB6
	bne.s	loc_036DD0	; $036DBA
	move.w	#$C00,(MAX_SPEED).w	; $036DBC
	move.w	#$18,(ACCELERATION).w	; $036DC2
	move.w	#$80,(DECELERATION).w	; $036DC8
	bra.s	loc_036DE2	; $036DCE
loc_036DD0:
	move.w	#$C00,(MAX_SPEED_P2).w	; $036DD0
	move.w	#$18,(ACCELERATION_P2).w	; $036DD6
	move.w	#$80,(DECELERATION_P2).w	; $036DDC
loc_036DE2:
	move.b	#$7,$20(a0)	; $036DE2
	move.b	#$0,$28(a0)	; $036DE8
	move.l	#$3733E,d1	; $036DEE
	moveq	#$9,d2	; $036DF4
	bsr.w	sub_03735C	; $036DF6
	rts	; $036DFA
loc_036DFC:
	bset	#$2,$2B(a2)	; $036DFC
	move.b	#$4B,$36(a2)	; $036E02
	cmpa.w	#$B000,a2	; $036E08
	bne.s	loc_036E22	; $036E0C
	move.w	#$300,(MAX_SPEED).w	; $036E0E
	move.w	#$8,(ACCELERATION).w	; $036E14
	move.w	#$20,(DECELERATION).w	; $036E1A
	bra.s	loc_036E34	; $036E20
loc_036E22:
	move.w	#$300,(MAX_SPEED_P2).w	; $036E22
	move.w	#$8,(ACCELERATION_P2).w	; $036E28
	move.w	#$20,(DECELERATION_P2).w	; $036E2E
loc_036E34:
	move.b	#$7,$20(a0)	; $036E34
	move.b	#$0,$28(a0)	; $036E3A
	move.l	#$3733E,d1	; $036E40
	moveq	#$9,d2	; $036E46
	bsr.w	sub_03735C	; $036E48
	rts	; $036E4C
loc_036E4E:
	lea	(PLAYER_1).w,a2	; $036E4E
	lea	(PLAYER_2).w,a3	; $036E52
	move.b	$2B(a2),d0	; $036E56
	move.b	$2B(a3),$2B(a2)	; $036E5A
	move.b	d0,$2B(a3)	; $036E60
	move.b	$36(a2),d0	; $036E64
	move.b	$36(a3),$36(a2)	; $036E68
	move.b	d0,$36(a3)	; $036E6E
	move.w	(MAX_SPEED).w,d0	; $036E72
	move.w	(ACCELERATION).w,d1	; $036E76
	move.w	(DECELERATION).w,d2	; $036E7A
	move.w	(MAX_SPEED_P2).w,d3	; $036E7E
	move.w	(ACCELERATION_P2).w,d4	; $036E82
	move.w	(DECELERATION_P2).w,d5	; $036E86
	move.w	d0,-(a7)	; $036E8A
	lea	(Character_Speeds).l,a1	; $036E8C
	moveq	#$0,d0	; $036E92
	move.b	$38(a2),d0	; $036E94
	lsl.w	#3,d0	; $036E98
	lea	$0(a1,d0.w),a1	; $036E9A
	move.w	(a1)+,(MAX_SPEED).w	; $036E9E
	move.w	(a1)+,(ACCELERATION).w	; $036EA2
	move.w	(a1)+,(DECELERATION).w	; $036EA6
	lea	(Character_Speeds).l,a1	; $036EAA
	moveq	#$0,d0	; $036EB0
	move.b	$38(a3),d0	; $036EB2
	lsl.w	#3,d0	; $036EB6
	lea	$0(a1,d0.w),a1	; $036EB8
	move.w	(a1)+,(MAX_SPEED_P2).w	; $036EBC
	move.w	(a1)+,(ACCELERATION_P2).w	; $036EC0
	move.w	(a1)+,(DECELERATION_P2).w	; $036EC4
	move.w	(a7)+,d0	; $036EC8
	btst	#$2,$2B(a2)	; $036ECA
	beq.s	loc_036EDE	; $036ED0
	move.w	d3,(MAX_SPEED).w	; $036ED2
	move.w	d4,(ACCELERATION).w	; $036ED6
	move.w	d5,(DECELERATION).w	; $036EDA
loc_036EDE:
	btst	#$2,$2B(a3)	; $036EDE
	beq.s	loc_036EF2	; $036EE4
	move.w	d0,(MAX_SPEED_P2).w	; $036EE6
	move.w	d1,(ACCELERATION_P2).w	; $036EEA
	move.w	d2,(DECELERATION_P2).w	; $036EEE
loc_036EF2:
	move.b	#$7,$20(a0)	; $036EF2
	move.b	#$0,$28(a0)	; $036EF8
	move.l	#$3733E,d1	; $036EFE
	moveq	#$9,d2	; $036F04
	bsr.w	sub_03735C	; $036F06
	rts	; $036F0A
loc_036F0C:
	move.b	#$7,$20(a0)	; $036F0C
	move.b	#$0,$28(a0)	; $036F12
	move.l	#$3733E,d1	; $036F18
	moveq	#$8,d2	; $036F1E
	bsr.w	sub_03735C	; $036F20
	cmpa.w	#$B000,a2	; $036F24
	bne.s	loc_036F30	; $036F28
	jmp	(GiveRing).l	; $036F2A
loc_036F30:
	jmp	(GiveRing_Tails).l	; $036F30
loc_036F36:
	move.b	#$7,$20(a0)	; $036F36
	clr.b	$28(a0)	; $036F3C
	clr.b	$29(a0)	; $036F40
	lea	(BREATHING_BUBBLES).w,a1	; $036F44
	tst.l	(a1)	; $036F48
	moveq	#$2C,d0	; $036F4A
loc_036F4C:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $036F4C
	subq.w	#2,d0	; $036F52
	bcc.s	loc_036F4C	; $036F54
	move.l	#loc_036FC0,(a1)	; $036F56
	move.b	#$4,$20(a1)	; $036F5C
	move.w	$46(a2),$46(a1)	; $036F62
	tst.w	$A(a2)	; $036F68
	bpl.s	locret_036F74	; $036F6C
	ori.w	#$8000,$A(a1)	; $036F6E
locret_036F74:
	rts	; $036F74
loc_036F76:
	move.b	#$7,$20(a0)	; $036F76
	clr.b	$28(a0)	; $036F7C
	clr.b	$29(a0)	; $036F80
	move.l	#$36FDA,d1	; $036F84
	moveq	#$5,d2	; $036F8A
	bsr.w	sub_03735C	; $036F8C
	bne.s	locret_036F98	; $036F90
	move.w	$46(a2),$46(a1)	; $036F92
locret_036F98:
	rts	; $036F98
loc_036F9A:
	move.b	#$7,$20(a0)	; $036F9A
	clr.b	$28(a0)	; $036FA0
	clr.b	$29(a0)	; $036FA4
	move.l	#$36FE2,d1	; $036FA8
	moveq	#$6,d2	; $036FAE
	bsr.w	sub_03735C	; $036FB0
	bne.s	locret_036FBC	; $036FB4
	move.w	$46(a2),$46(a1)	; $036FB6
locret_036FBC:
	rts	; $036FBC
locret_036FBE:
	rts	; $036FBE
loc_036FC0:
	move.w	#$FC00,$1C(a0)	; $036FC0
	move.b	#$0,$26(a0)	; $036FC6
	move.b	#$0,$2A(a0)	; $036FCC
	move.l	#$371CE,d2	; $036FD2
	bra.s	loc_036FE8	; $036FD8
loc_036FDA:
	move.l	#$370E6,d2	; $036FDA
	bra.s	loc_036FE8	; $036FE0
loc_036FE2:
	move.l	#$37030,d2	; $036FE2
loc_036FE8:
	move.l	d2,-(a7)	; $036FE8
	jsr	(MoveSprite_01A584).l	; $036FEA
	jsr	(ObjCheckFloorDist).l	; $036FF0
	move.l	(a7)+,d2	; $036FF6
	tst.w	d1	; $036FF8
	bpl.s	loc_037008	; $036FFA
	add.w	d1,$14(a0)	; $036FFC
	move.l	d2,(a0)	; $037000
	move.b	#$C7,$28(a0)	; $037002
loc_037008:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $037008
	bne.s	loc_037018	; $03700E
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $037010
	and.w	d0,$14(a0)	; $037014
loc_037018:
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $037018
	addi.w	#$60,d0	; $03701C
	cmp.w	$14(a0),d0	; $037020
	bge.s	loc_03702C	; $037024
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037026
loc_03702C:
	bra.w	loc_03733E	; $03702C
loc_037030:
	tst.b	$29(a0)	; $037030
	beq.s	loc_037056	; $037034
	lea	(PLAYER_1).w,a2	; $037036
	bclr	#$0,$29(a0)	; $03703A
	beq.s	loc_037044	; $037040
	bsr.s	sub_037082	; $037042
loc_037044:
	lea	(PLAYER_2).w,a2	; $037044
	bclr	#$1,$29(a0)	; $037048
	beq.s	loc_037052	; $03704E
	bsr.s	sub_037082	; $037050
loc_037052:
	clr.b	$29(a0)	; $037052
loc_037056:
	lea	(Ani_2PItem).l,a1	; $037056
	jsr	(Animate_Sprite_01A5E4).l	; $03705C
	tst.b	$5(a0)	; $037062
	beq.s	loc_03706E	; $037066
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037068
loc_03706E:
	cmpi.b	#$9,$20(a0)	; $03706E
	beq.s	loc_03707C	; $037074
	jsr	(Add_SpriteToCollisionResponseList).l	; $037076
loc_03707C:
	jmp	(Draw_Sprite_01A5CE).l	; $03707C
sub_037082:
	move.w	$46(a2),d0	; $037082
	cmp.w	$46(a0),d0	; $037086
	beq.s	loc_03708E	; $03708A
	rts	; $03708C
loc_03708E:
	move.b	#$A,$20(a0)	; $03708E
	move.w	#$F600,$1A(a2)	; $037094
	bset	#$1,$2A(a2)	; $03709A
	bclr	#$4,$2A(a2)	; $0370A0
	bclr	#$5,$2A(a2)	; $0370A6
	clr.b	$40(a2)	; $0370AC
	move.w	#$1,$1C(a2)	; $0370B0
	move.b	#$1,$27(a2)	; $0370B6
	move.b	#$0,$20(a2)	; $0370BC
	move.b	#$0,$30(a2)	; $0370C2
	move.b	#$4,$31(a2)	; $0370C8
	btst	#$0,$2A(a2)	; $0370CE
	beq.s	loc_0370DE	; $0370D4
	neg.b	$27(a2)	; $0370D6
	neg.w	$1C(a2)	; $0370DA
loc_0370DE:
	moveq	#$7B,d0	; $0370DE
	jmp	(loc_00160A).l	; $0370E0
loc_0370E6:
	tst.b	$29(a0)	; $0370E6
	beq.s	loc_03710C	; $0370EA
	lea	(PLAYER_1).w,a2	; $0370EC
	bclr	#$0,$29(a0)	; $0370F0
	beq.s	loc_0370FA	; $0370F6
	bsr.s	sub_037170	; $0370F8
loc_0370FA:
	lea	(PLAYER_2).w,a2	; $0370FA
	bclr	#$1,$29(a0)	; $0370FE
	beq.s	loc_037108	; $037104
	bsr.s	sub_037170	; $037106
loc_037108:
	clr.b	$29(a0)	; $037108
loc_03710C:
	lea	(Ani_2PItem).l,a1	; $03710C
	jsr	(Animate_Sprite_01A5E4).l	; $037112
	tst.b	$3C(a0)	; $037118
	beq.s	loc_037158	; $03711C
	movea.w	$3E(a0),a1	; $03711E
	subq.b	#1,$3C(a0)	; $037122
	beq.s	loc_03714C	; $037126
	move.w	#$20,d1	; $037128
	move.w	$1C(a1),d0	; $03712C
	bpl.s	loc_037140	; $037130
	add.w	d1,$1C(a1)	; $037132
	bcc.s	loc_037164	; $037136
	move.w	#$0,$1C(a1)	; $037138
	bra.s	loc_03714C	; $03713E
loc_037140:
	sub.w	d1,$1C(a1)	; $037140
	bcc.s	loc_037164	; $037144
	move.w	#$0,$1C(a1)	; $037146
loc_03714C:
	move.w	#$5,$32(a1)	; $03714C
	andi.b	#$7F,$2B(a1)	; $037152
loc_037158:
	tst.b	$5(a0)	; $037158
	beq.s	loc_037164	; $03715C
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03715E
loc_037164:
	jsr	(Add_SpriteToCollisionResponseList).l	; $037164
	jmp	(Draw_Sprite_01A5CE).l	; $03716A
sub_037170:
	move.w	$46(a2),d0	; $037170
	cmp.w	$46(a0),d0	; $037174
	bne.s	locret_0371CC	; $037178
	tst.b	$2B(a2)	; $03717A
	bmi.s	locret_0371CC	; $03717E
	btst	#$1,$2A(a2)	; $037180
	bne.s	locret_0371CC	; $037186
	tst.w	$1C(a2)	; $037188
	beq.s	locret_0371CC	; $03718C
	move.b	#$9,$20(a0)	; $03718E
	move.b	#$0,$28(a0)	; $037194
	move.w	#$200,d1	; $03719A
	move.w	$1C(a2),d0	; $03719E
	bpl.s	loc_0371A8	; $0371A2
	neg.w	d0	; $0371A4
	neg.w	d1	; $0371A6
loc_0371A8:
	cmpi.w	#$200,d0	; $0371A8
	bcc.s	loc_0371B2	; $0371AC
	add.w	d1,$1C(a2)	; $0371AE
loc_0371B2:
	asl.w	$1C(a2)	; $0371B2
	move.b	#$1B,$20(a2)	; $0371B6
	ori.b	#$80,$2B(a2)	; $0371BC
	move.w	a2,$3E(a0)	; $0371C2
	move.b	#$3C,$3C(a0)	; $0371C6
locret_0371CC:
	rts	; $0371CC
loc_0371CE:
	tst.b	$29(a0)	; $0371CE
	beq.s	loc_0371F4	; $0371D2
	lea	(PLAYER_1).w,a2	; $0371D4
	bclr	#$0,$29(a0)	; $0371D8
	beq.s	loc_0371E2	; $0371DE
	bsr.s	sub_03722A	; $0371E0
loc_0371E2:
	lea	(PLAYER_2).w,a2	; $0371E2
	bclr	#$1,$29(a0)	; $0371E6
	beq.s	loc_0371F0	; $0371EC
	bsr.s	sub_03722A	; $0371EE
loc_0371F0:
	clr.b	$29(a0)	; $0371F0
loc_0371F4:
	bsr.w	sub_03724A	; $0371F4
	move.b	$26(a0),d0	; $0371F8
	addi.b	#$10,d0	; $0371FC
	lsr.b	#5,d0	; $037200
	addi.b	#$11,d0	; $037202
	move.b	d0,$22(a0)	; $037206
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $03720A
	addi.w	#$60,d0	; $03720E
	cmp.w	$14(a0),d0	; $037212
	bge.s	loc_03721E	; $037216
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037218
loc_03721E:
	jsr	(Add_SpriteToCollisionResponseList).l	; $03721E
	jmp	(Draw_Sprite_01A5CE).l	; $037224
sub_03722A:
	move.w	$46(a2),d0	; $03722A
	cmp.w	$46(a0),d0	; $03722E
	beq.s	loc_037236	; $037232
	rts	; $037234
loc_037236:
	move.l	#loc_03733E,(a0)	; $037236
	move.b	#$B,$20(a0)	; $03723C
	movea.l	a2,a1	; $037242
	jmp	(sub_023C7E).l	; $037244
sub_03724A:
	btst	#$1,$2A(a0)	; $03724A
	bne.s	loc_0372B4	; $037250
	move.b	$26(a0),d0	; $037252
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $037256
	muls.w	$1C(a0),d1	; $03725C
	asr.l	#8,d1	; $037260
	move.w	d1,$18(a0)	; $037262
	muls.w	$1C(a0),d0	; $037266
	asr.l	#8,d0	; $03726A
	move.w	d0,$1A(a0)	; $03726C
	jsr	(MoveSprite2_01A5A4).l	; $037270
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $037276
	and.w	d0,$14(a0)	; $03727A
	move.w	(SCREEN_X_WRAP_VALUE).w,d0	; $03727E
	and.w	d0,$10(a0)	; $037282
	addi.w	#$400,$10(a0)	; $037286
	jsr	(Player_AnglePos).l	; $03728C
	move.b	$26(a0),d0	; $037292
	bne.s	locret_0372B2	; $037296
	jsr	(sub_010DF6).l	; $037298
	tst.w	d1	; $03729E
	bpl.s	locret_0372B2	; $0372A0
	sub.w	d1,$10(a0)	; $0372A2
	move.l	#loc_03733E,(a0)	; $0372A6
	move.b	#$B,$20(a0)	; $0372AC
locret_0372B2:
	rts	; $0372B2
loc_0372B4:
	subi.w	#$10,$18(a0)	; $0372B4
	cmpi.w	#$FC00,$18(a0)	; $0372BA
	bgt.s	loc_0372C8	; $0372C0
	move.w	#$FC00,$18(a0)	; $0372C2
loc_0372C8:
	jsr	(MoveSprite_01A584).l	; $0372C8
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $0372CE
	and.w	d0,$14(a0)	; $0372D2
	move.w	(SCREEN_X_WRAP_VALUE).w,d0	; $0372D6
	and.w	d0,$10(a0)	; $0372DA
	addi.w	#$400,$10(a0)	; $0372DE
	jsr	(ChkFloorEdge).l	; $0372E4
	tst.w	d1	; $0372EA
	bpl.s	loc_037300	; $0372EC
	add.w	d1,$14(a0)	; $0372EE
	bclr	#$1,$2A(a0)	; $0372F2
	move.b	#$0,$26(a0)	; $0372F8
	rts	; $0372FE
loc_037300:
	move.b	$26(a0),d0	; $037300
	beq.s	loc_03731A	; $037304
	bpl.s	loc_037310	; $037306
	addq.b	#2,d0	; $037308
	bcc.s	loc_037316	; $03730A
	moveq	#$0,d0	; $03730C
	bra.s	loc_037316	; $03730E
loc_037310:
	subq.b	#2,d0	; $037310
	bcc.s	loc_037316	; $037312
	moveq	#$0,d0	; $037314
loc_037316:
	move.b	d0,$26(a0)	; $037316
loc_03731A:
	move.b	$26(a0),d0	; $03731A
	bne.s	locret_03733C	; $03731E
	jsr	(sub_010DF6).l	; $037320
	tst.w	d1	; $037326
	bpl.s	locret_03733C	; $037328
	sub.w	d1,$10(a0)	; $03732A
	move.l	#loc_03733E,(a0)	; $03732E
	move.b	#$B,$20(a0)	; $037334
	rts	; $03733A
locret_03733C:
	rts	; $03733C
loc_03733E:
	lea	(Ani_2PItem).l,a1	; $03733E
	jsr	(Animate_Sprite_01A5E4).l	; $037344
	tst.b	$5(a0)	; $03734A
	beq.s	loc_037356	; $03734E
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037350
loc_037356:
	jmp	(Draw_Sprite_01A5CE).l	; $037356
sub_03735C:
	jsr	(Create_New_Sprite3_01B458).l	; $03735C
	bne.w	locret_03737A	; $037362
	moveq	#$2C,d0	; $037366
loc_037368:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $037368
	subq.w	#2,d0	; $03736E
	bcc.s	loc_037368	; $037370
	move.l	d1,(a1)	; $037372
	move.b	d2,$20(a1)	; $037374
	moveq	#$0,d0	; $037378
locret_03737A:
	rts	; $03737A
Ani_2PItem:
	dc.b $00,$18,$00,$1B,$00,$1E,$00,$21,$00,$27,$00,$2A,$00,$2D,$00,$30	; $03737C data
	dc.b $00,$33,$00,$39,$00,$42,$00,$47	; $03738C data
byte_037394:
	dc.b $1F,$00,$FF	; $037394 data
byte_037397:
	dc.b $1F,$01,$FF	; $037397 data
byte_03739A:
	dc.b $1F,$02,$FF	; $03739A data
byte_03739D:
	dc.b $07,$03,$04,$05,$19,$FF	; $03739D data
byte_0373A3:
	dc.b $1F,$11,$FF	; $0373A3 data
byte_0373A6:
	dc.b $1F,$06,$FF	; $0373A6 data
byte_0373A9:
	dc.b $1F,$07,$FF	; $0373A9 data
byte_0373AC:
	dc.b $1F,$1A,$FF	; $0373AC data
byte_0373AF:
	dc.b $05,$09,$0A,$0B,$0C,$FC	; $0373AF data
byte_0373B5:
	dc.b $05,$0D,$0E,$0F,$10,$FC,$1A,$FE,$01	; $0373B5 data
byte_0373BE:
	dc.b $0B,$08,$07,$FD,$09	; $0373BE data
byte_0373C3:
	dc.b $05,$1B,$1C,$1D,$1E,$1F,$FC	; $0373C3 data
Map_2PItem:
	dc.b $00,$40,$00,$48,$00,$50,$00,$58,$00,$60,$00,$68,$00,$70,$00,$78	; $0373CA data
	dc.b $00,$80,$00,$88,$00,$90,$00,$98,$00,$A0,$00,$A8,$00,$B0,$00,$B8	; $0373DA data
	dc.b $00,$C0,$00,$C8,$00,$D0,$00,$D8,$00,$E0,$00,$E8,$00,$F0,$00,$F8	; $0373EA data
	dc.b $01,$00,$01,$08,$01,$10,$01,$12,$01,$1A,$01,$22,$01,$2A,$01,$32	; $0373FA data
word_03740A:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $03740A data
word_037412:
	dc.b $00,$01,$F8,$05,$00,$04,$FF,$F8	; $037412 data
word_03741A:
	dc.b $00,$01,$F8,$05,$00,$08,$FF,$F8	; $03741A data
word_037422:
	dc.b $00,$01,$F8,$05,$60,$0C,$FF,$F8	; $037422 data
word_03742A:
	dc.b $00,$01,$F8,$05,$60,$10,$FF,$F8	; $03742A data
word_037432:
	dc.b $00,$01,$F8,$01,$60,$14,$FF,$FC	; $037432 data
word_03743A:
	dc.b $00,$01,$F8,$05,$00,$16,$FF,$F8	; $03743A data
word_037442:
	dc.b $00,$01,$F8,$05,$00,$1A,$FF,$F8	; $037442 data
word_03744A:
	dc.b $00,$01,$F8,$05,$00,$1E,$FF,$F8	; $03744A data
word_037452:
	dc.b $00,$01,$F8,$05,$60,$22,$FF,$F8	; $037452 data
word_03745A:
	dc.b $00,$01,$F8,$05,$78,$22,$FF,$F8	; $03745A data
word_037462:
	dc.b $00,$01,$F8,$05,$68,$22,$FF,$F8	; $037462 data
word_03746A:
	dc.b $00,$01,$F8,$05,$70,$22,$FF,$F8	; $03746A data
word_037472:
	dc.b $00,$01,$F8,$05,$00,$26,$FF,$F8	; $037472 data
word_03747A:
	dc.b $00,$01,$F8,$05,$18,$26,$FF,$F8	; $03747A data
word_037482:
	dc.b $00,$01,$F8,$05,$08,$26,$FF,$F8	; $037482 data
word_03748A:
	dc.b $00,$01,$F8,$05,$10,$26,$FF,$F8	; $03748A data
word_037492:
	dc.b $00,$01,$F8,$05,$00,$2A,$FF,$F8	; $037492 data
word_03749A:
	dc.b $00,$01,$F8,$05,$00,$36,$FF,$F8	; $03749A data
word_0374A2:
	dc.b $00,$01,$F8,$05,$00,$2E,$FF,$F8	; $0374A2 data
word_0374AA:
	dc.b $00,$01,$F8,$05,$10,$32,$FF,$F8	; $0374AA data
word_0374B2:
	dc.b $00,$01,$F8,$05,$18,$2A,$FF,$F8	; $0374B2 data
word_0374BA:
	dc.b $00,$01,$F8,$05,$18,$36,$FF,$F8	; $0374BA data
word_0374C2:
	dc.b $00,$01,$F8,$05,$18,$2E,$FF,$F8	; $0374C2 data
word_0374CA:
	dc.b $00,$01,$F8,$05,$08,$32,$FF,$F8	; $0374CA data
word_0374D2:
	dc.b $00,$01,$F8,$05,$68,$10,$FF,$F8	; $0374D2 data
word_0374DA:
	dc.b $00,$00	; $0374DA data
word_0374DC:
	dc.b $00,$01,$F8,$05,$03,$76,$FF,$F8	; $0374DC data
word_0374E4:
	dc.b $00,$01,$F8,$05,$03,$7A,$FF,$F8	; $0374E4 data
word_0374EC:
	dc.b $00,$01,$F8,$05,$03,$7E,$FF,$F8	; $0374EC data
word_0374F4:
	dc.b $00,$01,$F8,$05,$03,$82,$FF,$F8	; $0374F4 data
word_0374FC:
	dc.b $00,$01,$F8,$05,$03,$86,$FF,$F8	; $0374FC data
Obj_2PGoalMarker:
	move.l	#$3791E,$C(a0)	; $037504
	move.w	#$6BC,$A(a0)	; $03750C
	ori.b	#$4,$4(a0)	; $037512
	move.w	#$280,$8(a0)	; $037518
	move.b	#$8,$7(a0)	; $03751E
	move.b	#$20,$6(a0)	; $037524
	move.w	$10(a0),$30(a0)	; $03752A
	move.w	$14(a0),$32(a0)	; $037530
	moveq	#$0,d0	; $037536
	move.b	$2C(a0),d0	; $037538
	lsl.w	#3,d0	; $03753C
	subi.w	#$14,d0	; $03753E
	move.w	d0,$38(a0)	; $037542
	move.b	#$5,(COMPETITION_TOTAL_LAPS).w	; $037546
	clr.w	(COMPETITION_CURRENT_LAP).w	; $03754C
	clr.w	($FFFFEEE6).w	; $037550
	clr.b	(UPDATE_HUD_TIMER).w	; $037554
	clr.l	(TIMER).w	; $037558
	clr.b	(UPDATE_HUD_TIMER_P2).w	; $03755C
	clr.l	(TIMER_P2).w	; $037560
	clr.w	(RING_COUNT).w	; $037564
	clr.w	(RING_COUNT_P2).w	; $037568
	jsr	sub_03787E(pc)	; $03756C
	jsr	(Create_New_Sprite3_01B458).l	; $037570
	bne.w	loc_037608	; $037576
	move.l	#loc_0387E6,(a1)	; $03757A
	jsr	(Create_New_Sprite3_01B458).l	; $037580
	bne.w	loc_037608	; $037586
	move.l	#loc_0387E6,(a1)	; $03758A
	move.b	#$1,$2C(a1)	; $037590
	jsr	(Create_New_Sprite3_01B458).l	; $037596
	bne.w	loc_037608	; $03759C
	move.l	#loc_03795E,(a1)	; $0375A0
	jsr	(Create_New_Sprite3_01B458).l	; $0375A6
	bne.w	loc_037608	; $0375AC
	move.l	#loc_03795E,(a1)	; $0375B0
	move.b	#$1,$2C(a1)	; $0375B6
	jsr	(Create_New_Sprite3_01B458).l	; $0375BC
	bne.w	loc_037608	; $0375C2
	move.l	#loc_037A5E,(a1)	; $0375C6
	move.w	#$120,$10(a1)	; $0375CC
	move.w	#$B8,$14(a1)	; $0375D2
	jsr	(Create_New_Sprite3_01B458).l	; $0375D8
	bne.w	loc_037608	; $0375DE
	move.l	#loc_0385B2,(a1)	; $0375E2
	jsr	(Create_New_Sprite3_01B458).l	; $0375E8
	bne.w	loc_037608	; $0375EE
	move.l	#loc_038624,(a1)	; $0375F2
	jsr	(Create_New_Sprite3_01B458).l	; $0375F8
	bne.w	loc_037608	; $0375FE
	move.l	#locret_038B9E,(a1)	; $037602
loc_037608:
	move.l	#loc_03760E,(a0)	; $037608
loc_03760E:
	move.w	$10(a0),d1	; $03760E
	lea	$34(a0),a2	; $037612
	lea	(PLAYER_1).w,a1	; $037616
	lea	(COMPETITION_CURRENT_LAP).w,a3	; $03761A
	lea	($FFFFF74A).w,a4	; $03761E
	lea	(TIMER).w,a5	; $037622
	lea	($FF7828).l,a6	; $037626
	bsr.w	sub_037720	; $03762C
	lea	(PLAYER_2).w,a1	; $037630
	lea	(COMPETITION_CURRENT_LAP_2P).w,a3	; $037634
	lea	($FFFFF74B).w,a4	; $037638
	lea	(TIMER_P2).w,a5	; $03763C
	lea	($FF7840).l,a6	; $037640
	bsr.w	sub_037720	; $037646
	lea	(Ani_2PGoalMarker).l,a1	; $03764A
	jsr	(Animate_Sprite_01A5E4).l	; $037650
	move.w	$36(a0),(COMPETITION_LAP_COUNT).w	; $037656
	jmp	(Draw_Sprite_01A5CE).l	; $03765C
loc_037662:
	subq.w	#1,$3C(a0)	; $037662
	bne.w	loc_03770E	; $037666
	lea	(PLAYER_1).w,a1	; $03766A
	move.w	(SAVED_X_POS).w,$10(a1)	; $03766E
	move.w	(SAVED_Y_POS).w,$14(a1)	; $037674
	move.w	(SAVED_ART_TILE).w,$A(a1)	; $03767A
	move.w	(SAVED_SOLID_BITS).w,$46(a1)	; $037680
	move.w	#$0,$18(a1)	; $037686
	move.w	#$0,$1A(a1)	; $03768C
	move.w	#$0,$1C(a1)	; $037692
	move.b	#$2,$2A(a1)	; $037698
	move.w	#$0,$32(a1)	; $03769E
	tst.b	(NOT_GHOST_FLAG).w	; $0376A4
	beq.s	loc_0376E4	; $0376A8
	lea	(PLAYER_2).w,a1	; $0376AA
	move.w	(SAVED2_X_POS).w,$10(a1)	; $0376AE
	move.w	(SAVED2_Y_POS).w,$14(a1)	; $0376B4
	move.w	(SAVED2_ART_TILE).w,$A(a1)	; $0376BA
	move.w	(SAVED2_SOLID_BITS).w,$46(a1)	; $0376C0
	move.w	#$0,$18(a1)	; $0376C6
	move.w	#$0,$1A(a1)	; $0376CC
	move.w	#$0,$1C(a1)	; $0376D2
	move.b	#$2,$2A(a1)	; $0376D8
	move.w	#$0,$32(a1)	; $0376DE
loc_0376E4:
	clr.w	(COMPETITION_CURRENT_LAP).w	; $0376E4
	clr.b	(UPDATE_HUD_TIMER).w	; $0376E8
	clr.l	(TIMER).w	; $0376EC
	clr.b	(UPDATE_HUD_TIMER_P2).w	; $0376F0
	clr.l	(TIMER_P2).w	; $0376F4
	clr.b	(CTRL_1_LOCKED).w	; $0376F8
	clr.b	(CTRL_2_LOCKED).w	; $0376FC
	jsr	sub_03787E(pc)	; $037700
	clr.w	($FFFFEEE6).w	; $037704
	move.l	#loc_03760E,(a0)	; $037708
loc_03770E:
	lea	(Ani_2PGoalMarker).l,a1	; $03770E
	jsr	(Animate_Sprite_01A5E4).l	; $037714
	jmp	(Draw_Sprite_01A5CE).l	; $03771A
sub_037720:
	tst.b	(a4)	; $037720
	bne.w	loc_037820	; $037722
	tst.b	(a2)+	; $037726
	bne.w	loc_037830	; $037728
	cmp.w	$10(a1),d1	; $03772C
	bhi.w	locret_03787C	; $037730
	move.b	#$1,-$1(a2)	; $037734
	move.w	$14(a0),d2	; $03773A
	move.w	d2,d3	; $03773E
	sub.w	$38(a0),d2	; $037740
	addi.w	#$14,d3	; $037744
	move.w	$14(a1),d4	; $037748
	cmp.w	d2,d4	; $03774C
	blt.w	locret_03787C	; $03774E
	cmp.w	d3,d4	; $037752
	bge.w	locret_03787C	; $037754
	move.w	$10(a1),d2	; $037758
	sub.w	d1,d2	; $03775C
	bcc.s	loc_037762	; $03775E
	neg.w	d2	; $037760
loc_037762:
	cmpi.w	#$20,d2	; $037762
	bcc.w	locret_03787C	; $037766
	cmpi.b	#$C,$46(a1)	; $03776A
	bne.s	locret_0377BE	; $037770
	move.b	(a3),d0	; $037772
	beq.s	loc_0377C0	; $037774
	cmp.b	$1(a2),d0	; $037776
	bls.s	loc_0377BC	; $03777A
	move.b	d0,$1(a2)	; $03777C
	subq.b	#1,d0	; $037780
	bmi.s	loc_0377A0	; $037782
	cmpi.b	#$5,d0	; $037784
	bcc.s	loc_0377A0	; $037788
	ext.w	d0	; $03778A
	lsl.w	#2,d0	; $03778C
	move.l	$0(a6,d0.w),d5	; $03778E
	move.l	$14(a6),d6	; $037792
	jsr	sub_03789A(pc)	; $037796
	move.l	d6,$14(a6)	; $03779A
	clr.l	(a5)	; $03779E
loc_0377A0:
	sub.w	$14(a0),d4	; $0377A0
	neg.w	d4	; $0377A4
	cmpi.w	#$14,d4	; $0377A6
	bge.s	loc_0377BC	; $0377AA
	move.w	$3A(a0),d0	; $0377AC
	andi.w	#$F,d0	; $0377B0
	bsr.w	sub_0378CE	; $0377B4
	addq.w	#2,$3A(a0)	; $0377B8
loc_0377BC:
	addq.b	#1,(a3)	; $0377BC
locret_0377BE:
	rts	; $0377BE
loc_0377C0:
	tst.b	$1(a2)	; $0377C0
	bne.s	loc_0377BC	; $0377C4
	tst.b	(UPDATE_HUD_TIMER).w	; $0377C6
	bne.s	loc_0377BC	; $0377CA
	move.b	#$1,(CTRL_1_LOCKED).w	; $0377CC
	move.b	#$1,(CTRL_2_LOCKED).w	; $0377D2
	move.w	#$0,(CTRL_1_HELD_LOGICAL).w	; $0377D8
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $0377DE
	move.l	#loc_037662,(a0)	; $0377E4
	move.w	#$78,$3C(a0)	; $0377EA
	st	($FFFFEEE6).w	; $0377F0
	movea.l	a1,a6	; $0377F4
	jsr	(Create_New_Sprite3_01B458).l	; $0377F6
	bne.s	locret_03781E	; $0377FC
	move.l	#loc_037DDC,(a1)	; $0377FE
	move.b	#$8,$4(a1)	; $037804
	cmpa.w	#$B000,a6	; $03780A
	beq.s	loc_037816	; $03780E
	eori.b	#$18,$4(a1)	; $037810
loc_037816:
	moveq	#-$4E,d0	; $037816
	jmp	(loc_00160A).l	; $037818
locret_03781E:
	rts	; $03781E
loc_037820:
	clr.b	(a4)	; $037820
	move.b	#$0,(a2)+	; $037822
	subq.b	#1,(a3)	; $037826
	bcc.s	locret_03782E	; $037828
	move.b	#$0,(a3)	; $03782A
locret_03782E:
	rts	; $03782E
loc_037830:
	cmp.w	$10(a1),d1	; $037830
	bls.w	locret_03787C	; $037834
	move.b	#$0,-$1(a2)	; $037838
	move.w	$14(a0),d2	; $03783E
	move.w	d2,d3	; $037842
	sub.w	$38(a0),d2	; $037844
	addi.w	#$14,d3	; $037848
	move.w	$14(a1),d4	; $03784C
	cmp.w	d2,d4	; $037850
	blt.w	locret_03787C	; $037852
	cmp.w	d3,d4	; $037856
	bge.w	locret_03787C	; $037858
	move.w	$10(a1),d2	; $03785C
	sub.w	d1,d2	; $037860
	bcc.s	loc_037866	; $037862
	neg.w	d2	; $037864
loc_037866:
	cmpi.w	#$20,d2	; $037866
	bcc.s	locret_03787C	; $03786A
	cmpi.b	#$C,$46(a1)	; $03786C
	bne.s	locret_03787C	; $037872
	subq.b	#1,(a3)	; $037874
	bcc.s	locret_03787C	; $037876
	move.b	#$0,(a3)	; $037878
locret_03787C:
	rts	; $03787C
sub_03787E:
	lea	($FF7828).l,a1	; $03787E
	moveq	#$B,d0	; $037884
loc_037886:
	clr.l	(a1)+	; $037886
	dbf	d0,loc_037886	; $037888
	clr.l	(COMPETITION_TIME_RECORD).w	; $03788C
	clr.l	(COMPETITION_TIME_RECORD_P2).w	; $037890
	st	(COMPETITION_TIME_ATTACK_NEW_TOP_RECORD).w	; $037894
	rts	; $037898
sub_03789A:
	add.b	d5,d6	; $03789A
	moveq	#$0,d3	; $03789C
	cmpi.b	#$64,d6	; $03789E
	bcs.s	loc_0378AA	; $0378A2
	subi.b	#$64,d6	; $0378A4
	moveq	#$1,d3	; $0378A8
loc_0378AA:
	ror.l	#8,d5	; $0378AA
	ror.l	#8,d6	; $0378AC
	add.b	d3,d6	; $0378AE
	add.b	d5,d6	; $0378B0
	moveq	#$0,d3	; $0378B2
	cmpi.b	#$3C,d6	; $0378B4
	bcs.s	loc_0378C0	; $0378B8
	subi.b	#$3C,d6	; $0378BA
	moveq	#$1,d3	; $0378BE
loc_0378C0:
	ror.l	#8,d5	; $0378C0
	ror.l	#8,d6	; $0378C2
	add.b	d3,d6	; $0378C4
	add.b	d5,d6	; $0378C6
	swap	d5	; $0378C8
	swap	d6	; $0378CA
	rts	; $0378CC
sub_0378CE:
	tst.b	(COMPETITION_ITEMS).w	; $0378CE
	bne.s	locret_0378FC	; $0378D2
	lea	(byte_0378FE).l,a4	; $0378D4
	adda.w	d0,a4	; $0378DA
	lea	(DYNAMIC_OBJECT_RAM).w,a1	; $0378DC
	moveq	#$59,d0	; $0378E0
loc_0378E2:
	lea	$4A(a1),a1	; $0378E2
	cmpi.l	#loc_036CF4,(a1)	; $0378E6
	bne.s	loc_0378F8	; $0378EC
	move.b	(a4)+,$20(a1)	; $0378EE
	move.b	#$C7,$28(a1)	; $0378F2
loc_0378F8:
	dbf	d0,loc_0378E2	; $0378F8
locret_0378FC:
	rts	; $0378FC
byte_0378FE:
	dc.b $00,$01,$02,$03,$04,$05,$06,$00,$01,$02,$03,$04,$05,$06,$02,$03	; $0378FE data
	dc.b $00,$01,$02,$03,$04,$05,$06,$00	; $03790E data
Ani_2PGoalMarker:
	dc.b $00,$02	; $037916 data
byte_037918:
	dc.b $05,$00,$01,$02,$03,$FF	; $037918 data
Map_2PGoalMarker:
	dc.b $00,$08,$00,$16,$00,$24,$00,$32	; $03791E data
word_037926:
	dc.b $00,$02,$EC,$02,$00,$00,$FF,$FC,$04,$01,$00,$03,$FF,$FC	; $037926 data
word_037934:
	dc.b $00,$02,$EC,$02,$00,$05,$FF,$FC,$04,$01,$00,$03,$FF,$FC	; $037934 data
word_037942:
	dc.b $00,$02,$EC,$02,$00,$08,$FF,$FC,$04,$01,$00,$03,$FF,$FC	; $037942 data
word_037950:
	dc.b $00,$02,$EC,$02,$00,$0B,$FF,$FC,$04,$01,$00,$03,$FF,$FC	; $037950 data
loc_03795E:
	move.l	#$379FA,$C(a0)	; $03795E
	move.w	#$8700,$A(a0)	; $037966
	move.w	#$0,$8(a0)	; $03796C
	move.b	#$8,$7(a0)	; $037972
	move.b	#$C,$6(a0)	; $037978
	move.w	#$190,$10(a0)	; $03797E
	move.w	#$98,$14(a0)	; $037984
	tst.b	$2C(a0)	; $03798A
	beq.s	loc_0379AA	; $03798E
	tst.b	(NOT_GHOST_FLAG).w	; $037990
	bne.s	loc_03799C	; $037994
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037996
loc_03799C:
	bset	#$4,$4(a0)	; $03799C
	move.l	#loc_0379D8,(a0)	; $0379A2
	bra.s	loc_0379D8	; $0379A8
loc_0379AA:
	bset	#$3,$4(a0)	; $0379AA
	move.l	#loc_0379B6,(a0)	; $0379B0
loc_0379B6:
	move.b	(COMPETITION_CURRENT_LAP).w,d0	; $0379B6
	cmp.b	(COMPETITION_TOTAL_LAPS).w,d0	; $0379BA
	ble.s	loc_0379C4	; $0379BE
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $0379C0
loc_0379C4:
	subi.b	#$A,d0	; $0379C4
	bcc.s	loc_0379C4	; $0379C8
	addi.b	#$A,d0	; $0379CA
	move.b	d0,$22(a0)	; $0379CE
	jmp	(Draw_Sprite_01A5CE).l	; $0379D2
loc_0379D8:
	move.b	(COMPETITION_CURRENT_LAP_2P).w,d0	; $0379D8
	cmp.b	(COMPETITION_TOTAL_LAPS).w,d0	; $0379DC
	ble.s	loc_0379E6	; $0379E0
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $0379E2
loc_0379E6:
	subi.b	#$A,d0	; $0379E6
	bcc.s	loc_0379E6	; $0379EA
	addi.b	#$A,d0	; $0379EC
	move.b	d0,$22(a0)	; $0379F0
	jmp	(Draw_Sprite_01A5CE).l	; $0379F4
Map_2PLapNumbers:
	dc.b $00,$14,$00,$1C,$00,$24,$00,$2C,$00,$34,$00,$3C,$00,$44,$00,$4C	; $0379FA data
	dc.b $00,$54,$00,$5C	; $037A0A data
word_037A0E:
	dc.b $00,$01,$F4,$06,$00,$00,$FF,$F8	; $037A0E data
word_037A16:
	dc.b $00,$01,$F4,$06,$00,$06,$FF,$F8	; $037A16 data
word_037A1E:
	dc.b $00,$01,$F4,$06,$00,$0C,$FF,$F8	; $037A1E data
word_037A26:
	dc.b $00,$01,$F4,$06,$00,$12,$FF,$F8	; $037A26 data
word_037A2E:
	dc.b $00,$01,$F4,$06,$00,$18,$FF,$F8	; $037A2E data
word_037A36:
	dc.b $00,$01,$F4,$06,$00,$1E,$FF,$F8	; $037A36 data
word_037A3E:
	dc.b $00,$01,$F4,$06,$00,$24,$FF,$F8	; $037A3E data
word_037A46:
	dc.b $00,$01,$F4,$06,$00,$2A,$FF,$F8	; $037A46 data
word_037A4E:
	dc.b $00,$01,$F4,$06,$00,$30,$FF,$F8	; $037A4E data
word_037A56:
	dc.b $00,$01,$F4,$06,$00,$36,$FF,$F8	; $037A56 data
loc_037A5E:
	move.l	#$37F1E,$C(a0)	; $037A5E
	move.w	#$8756,$A(a0)	; $037A66
	move.w	#$0,$8(a0)	; $037A6C
	move.b	#$80,$7(a0)	; $037A72
	move.b	#$28,$6(a0)	; $037A78
	move.l	#loc_037A90,(a0)	; $037A7E
	tst.b	(NOT_GHOST_FLAG).w	; $037A84
	bne.s	loc_037A90	; $037A88
	bset	#$3,$4(a0)	; $037A8A
loc_037A90:
	lea	(Ani_2PNeonDisplay).l,a1	; $037A90
	jsr	(Animate_Sprite_01A5E4).l	; $037A96
	cmpi.b	#$1,$20(a0)	; $037A9C
	bne.s	loc_037AD2	; $037AA2
	cmpi.b	#$5,$24(a0)	; $037AA4
	bne.s	loc_037AD2	; $037AAA
	moveq	#-$59,d0	; $037AAC
	move.b	$23(a0),d1	; $037AAE
	cmpi.b	#$1,d1	; $037AB2
	beq.s	loc_037ACC	; $037AB6
	cmpi.b	#$B,d1	; $037AB8
	beq.s	loc_037ACC	; $037ABC
	cmpi.b	#$15,d1	; $037ABE
	beq.s	loc_037ACC	; $037AC2
	moveq	#-$53,d0	; $037AC4
	cmpi.b	#$1F,d1	; $037AC6
	bne.s	loc_037AD2	; $037ACA
loc_037ACC:
	jsr	(loc_00160A).l	; $037ACC
loc_037AD2:
	bsr.s	sub_037AE2	; $037AD2
	tst.w	($FFFFEEE6).w	; $037AD4
	bne.s	locret_037AE0	; $037AD8
	jmp	(Draw_Sprite_01A5CE).l	; $037ADA
locret_037AE0:
	rts	; $037AE0
sub_037AE2:
	move.b	$3A(a0),d0	; $037AE2
	bne.s	loc_037B18	; $037AE6
	tst.b	(CTRL_1_LOCKED).w	; $037AE8
	beq.s	loc_037AFC	; $037AEC
	move.w	#$1,$20(a0)	; $037AEE
	move.b	#$A,$22(a0)	; $037AF4
	rts	; $037AFA
loc_037AFC:
	cmpi.b	#$3,$22(a0)	; $037AFC
	bne.s	locret_037B16	; $037B02
	move.b	#$1,(UPDATE_HUD_TIMER).w	; $037B04
	move.b	#$1,(UPDATE_HUD_TIMER_P2).w	; $037B0A
	move.b	#$1,$3A(a0)	; $037B10
locret_037B16:
	rts	; $037B16
loc_037B18:
	subq.b	#1,d0	; $037B18
	bne.w	loc_037BF4	; $037B1A
	move.l	#$93B63,d0	; $037B1E
	cmp.l	(COMPETITION_TIME_RECORD).w,d0	; $037B24
	bls.s	loc_037B30	; $037B28
	cmp.l	(COMPETITION_TIME_RECORD_P2).w,d0	; $037B2A
	bhi.s	loc_037B3C	; $037B2E
loc_037B30:
	move.b	#$2,$3A(a0)	; $037B30
	move.w	#$78,($FFFFEEE8).w	; $037B36
loc_037B3C:
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $037B3C
	cmp.b	(COMPETITION_CURRENT_LAP).w,d0	; $037B40
	bcc.s	loc_037BB6	; $037B44
	move.b	#$3,$20(a0)	; $037B46
	tst.b	(NOT_GHOST_FLAG).w	; $037B4C
	beq.s	loc_037B56	; $037B50
	addq.b	#1,$20(a0)	; $037B52
loc_037B56:
	bset	#$3,$4(a0)	; $037B56
	move.b	#$2,$3A(a0)	; $037B5C
	move.w	#$78,($FFFFEEE8).w	; $037B62
	tst.b	(NOT_GHOST_FLAG).w	; $037B68
	beq.s	loc_037B7A	; $037B6C
	tst.b	(COMPETITION_TYPE).w	; $037B6E
	bne.s	loc_037B7A	; $037B72
	move.w	#$168,($FFFFEEE8).w	; $037B74
loc_037B7A:
	move.b	#$80,(UPDATE_HUD_TIMER).w	; $037B7A
	jsr	sub_037D54(pc)	; $037B80
	moveq	#$6A,d0	; $037B84
	jsr	(loc_00160A).l	; $037B86
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $037B8C
	cmp.b	(COMPETITION_CURRENT_LAP_2P).w,d0	; $037B90
	bcc.s	loc_037BB0	; $037B94
	move.b	#$6,$20(a0)	; $037B96
	bclr	#$3,$4(a0)	; $037B9C
	move.w	#$78,($FFFFEEE8).w	; $037BA2
	move.b	#$80,(UPDATE_HUD_TIMER_P2).w	; $037BA8
	rts	; $037BAE
loc_037BB0:
	bsr.w	sub_037D2A	; $037BB0
	rts	; $037BB4
loc_037BB6:
	cmp.b	(COMPETITION_CURRENT_LAP_2P).w,d0	; $037BB6
	bcc.s	locret_037BF2	; $037BBA
	move.b	#$4,$20(a0)	; $037BBC
	bset	#$4,$4(a0)	; $037BC2
	move.b	#$2,$3A(a0)	; $037BC8
	move.w	#$78,($FFFFEEE8).w	; $037BCE
	tst.b	(COMPETITION_TYPE).w	; $037BD4
	bne.s	loc_037BE0	; $037BD8
	move.w	#$168,($FFFFEEE8).w	; $037BDA
loc_037BE0:
	move.b	#$80,(UPDATE_HUD_TIMER_P2).w	; $037BE0
	bsr.w	sub_037D2A	; $037BE6
	moveq	#$6A,d0	; $037BEA
	jsr	(loc_00160A).l	; $037BEC
locret_037BF2:
	rts	; $037BF2
loc_037BF4:
	subq.b	#1,d0	; $037BF4
	bne.w	loc_037CC8	; $037BF6
	tst.b	(COMPETITION_TYPE).w	; $037BFA
	beq.s	loc_037C2C	; $037BFE
	tst.b	(UPDATE_HUD_TIMER).w	; $037C00
	bpl.s	locret_037C2A	; $037C04
	tst.b	(NOT_GHOST_FLAG).w	; $037C06
	beq.s	loc_037C12	; $037C0A
	tst.b	(UPDATE_HUD_TIMER_P2).w	; $037C0C
	bpl.s	locret_037C2A	; $037C10
loc_037C12:
	subq.w	#1,($FFFFEEE8).w	; $037C12
	bpl.s	locret_037C2A	; $037C16
	move.b	#$40,(GAME_MODE).w	; $037C18
	tst.b	(COMPETITION_TYPE).w	; $037C1E
	bpl.s	locret_037C2A	; $037C22
	move.b	#$50,(GAME_MODE).w	; $037C24
locret_037C2A:
	rts	; $037C2A
loc_037C2C:
	move.b	(COMPETITION_CURRENT_LAP).w,d0	; $037C2C
	tst.b	(UPDATE_HUD_TIMER).w	; $037C30
	bpl.s	loc_037C40	; $037C34
	move.b	(COMPETITION_CURRENT_LAP_2P).w,d0	; $037C36
	tst.b	(UPDATE_HUD_TIMER).w	; $037C3A
	bmi.s	loc_037C46	; $037C3E
loc_037C40:
	cmp.b	(COMPETITION_TOTAL_LAPS).w,d0	; $037C40
	beq.s	loc_037C4C	; $037C44
loc_037C46:
	subq.w	#1,($FFFFEEE8).w	; $037C46
	bmi.s	loc_037C60	; $037C4A
loc_037C4C:
	cmpi.l	#$93B63,(COMPETITION_TIME_RECORD).w	; $037C4C
	bcc.s	loc_037C60	; $037C54
	cmpi.l	#$93B63,(COMPETITION_TIME_RECORD_P2).w	; $037C56
	bcs.s	locret_037CBC	; $037C5E
loc_037C60:
	moveq	#$0,d0	; $037C60
	move.b	(CURRENT_ZONE).w,d0	; $037C62
	subi.b	#$E,d0	; $037C66
	move.b	byte_037CC3(pc,d0.w),d0	; $037C6A
	lea	($FF7800).l,a1	; $037C6E
	move.l	(COMPETITION_TIME_RECORD).w,$0(a1,d0.w)	; $037C74
	move.l	(COMPETITION_TIME_RECORD_P2).w,$14(a1,d0.w)	; $037C7A
	tst.b	(UPDATE_HUD_TIMER).w	; $037C80
	bmi.s	loc_037C8E	; $037C84
	move.l	#$93B63,$0(a1,d0.w)	; $037C86
loc_037C8E:
	tst.b	(UPDATE_HUD_TIMER_P2).w	; $037C8E
	bmi.s	loc_037C9C	; $037C92
	move.l	#$93B63,$14(a1,d0.w)	; $037C94
loc_037C9C:
	move.b	(CURRENT_ZONE).w,d0	; $037C9C
	subi.b	#$E,d0	; $037CA0
	move.b	byte_037CBE(pc,d0.w),d0	; $037CA4
	beq.s	loc_037CB6	; $037CA8
	move.b	d0,(CURRENT_ZONE).w	; $037CAA
	move.b	#$1,(RESTART_LEVEL_FLAG).w	; $037CAE
	rts	; $037CB4
loc_037CB6:
	move.b	#$44,(GAME_MODE).w	; $037CB6
locret_037CBC:
	rts	; $037CBC
byte_037CBE:
	dc.b $0F,$11,$12,$10,$00	; $037CBE data
byte_037CC3:
	dc.b $00,$04,$0C,$08,$10	; $037CC3 data
loc_037CC8:
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $037CC8
	cmp.b	(COMPETITION_CURRENT_LAP).w,d0	; $037CCC
	bcc.s	loc_037CF8	; $037CD0
	tst.b	(UPDATE_HUD_TIMER).w	; $037CD2
	bmi.s	loc_037CF8	; $037CD6
	move.b	#$5,$20(a0)	; $037CD8
	bset	#$3,$4(a0)	; $037CDE
	move.b	#$80,(UPDATE_HUD_TIMER).w	; $037CE4
	move.w	#$78,($FFFFEEE8).w	; $037CEA
	moveq	#$6A,d0	; $037CF0
	jsr	(loc_00160A).l	; $037CF2
loc_037CF8:
	move.b	(COMPETITION_TOTAL_LAPS).w,d0	; $037CF8
	cmp.b	(COMPETITION_CURRENT_LAP_2P).w,d0	; $037CFC
	bcc.s	locret_037D28	; $037D00
	tst.b	(UPDATE_HUD_TIMER_P2).w	; $037D02
	bmi.s	locret_037D28	; $037D06
	move.b	#$5,$20(a0)	; $037D08
	bset	#$4,$4(a0)	; $037D0E
	move.b	#$80,(UPDATE_HUD_TIMER_P2).w	; $037D14
	move.w	#$78,($FFFFEEE8).w	; $037D1A
	moveq	#$6A,d0	; $037D20
	jsr	(loc_00160A).l	; $037D22
locret_037D28:
	rts	; $037D28
sub_037D2A:
	jsr	(Create_New_Sprite3_01B458).l	; $037D2A
	bne.w	locret_037D52	; $037D30
	move.l	#loc_037A5E,(a1)	; $037D34
	move.w	#$120,$10(a1)	; $037D3A
	move.w	#$B8,$14(a1)	; $037D40
	move.b	#$2,$20(a1)	; $037D46
	move.b	#$3,$3A(a1)	; $037D4C
locret_037D52:
	rts	; $037D52
sub_037D54:
	tst.b	(COMPETITION_TYPE).w	; $037D54
	bpl.w	locret_037DDA	; $037D58
	moveq	#$0,d0	; $037D5C
	move.b	(CURRENT_ZONE).w,d0	; $037D5E
	subi.w	#$E,d0	; $037D62
	lsl.w	#4,d0	; $037D66
	lea	(COMPETITION_SAVED_DATA).w,a1	; $037D68
	adda.w	d0,a1	; $037D6C
	move.l	(COMPETITION_TIME_RECORD).w,d0	; $037D6E
	cmp.l	(a1),d0	; $037D72
	bcc.s	loc_037D9A	; $037D74
	move.b	$D(a1),$E(a1)	; $037D76
	move.b	$C(a1),$D(a1)	; $037D7C
	move.b	($FFFFFFDA).w,$C(a1)	; $037D82
	move.l	$4(a1),$8(a1)	; $037D88
	move.l	(a1),$4(a1)	; $037D8E
	move.l	d0,(a1)	; $037D92
	clr.b	(COMPETITION_TIME_ATTACK_NEW_TOP_RECORD).w	; $037D94
	bra.s	loc_037DD4	; $037D98
loc_037D9A:
	cmp.l	$4(a1),d0	; $037D9A
	bcc.s	loc_037DBE	; $037D9E
	move.b	$D(a1),$E(a1)	; $037DA0
	move.b	($FFFFFFDA).w,$D(a1)	; $037DA6
	move.l	$4(a1),$8(a1)	; $037DAC
	move.l	d0,$4(a1)	; $037DB2
	move.b	#$1,(COMPETITION_TIME_ATTACK_NEW_TOP_RECORD).w	; $037DB6
	bra.s	loc_037DD4	; $037DBC
loc_037DBE:
	cmp.l	$8(a1),d0	; $037DBE
	bcc.s	locret_037DDA	; $037DC2
	move.b	($FFFFFFDA).w,$E(a1)	; $037DC4
	move.l	d0,$8(a1)	; $037DCA
	move.b	#$2,(COMPETITION_TIME_ATTACK_NEW_TOP_RECORD).w	; $037DCE
loc_037DD4:
	jsr	(loc_00B43C).l	; $037DD4
locret_037DDA:
	rts	; $037DDA
loc_037DDC:
	move.l	#$37F1E,$C(a0)	; $037DDC
	move.w	#$8756,$A(a0)	; $037DE4
	move.w	#$0,$8(a0)	; $037DEA
	move.b	#$80,$7(a0)	; $037DF0
	move.b	#$28,$6(a0)	; $037DF6
	move.w	#$120,$10(a0)	; $037DFC
	move.w	#$B8,$14(a0)	; $037E02
	move.b	#$7,$20(a0)	; $037E08
	move.l	#loc_037E14,(a0)	; $037E0E
loc_037E14:
	tst.w	($FFFFEEE6).w	; $037E14
	bne.s	loc_037E20	; $037E18
	jmp	(Delete_Current_Sprite_01A5BE).l	; $037E1A
loc_037E20:
	lea	(Ani_2PNeonDisplay).l,a1	; $037E20
	jsr	(Animate_Sprite_01A5E4).l	; $037E26
	jmp	(Draw_Sprite_01A5CE).l	; $037E2C
Ani_2PNeonDisplay:
	dc.b $00,$10,$00,$14,$00,$3F,$00,$42,$00,$64,$00,$86,$00,$A8,$00,$CA	; $037E32 data
byte_037E42:
	dc.b $3B,$12,$FD,$01	; $037E42 data
byte_037E46:
	dc.b $05,$00,$09,$00,$09,$00,$09,$00,$09,$00,$09,$01,$0A,$01,$0A,$01	; $037E46 data
	dc.b $0A,$01,$0A,$01,$0A,$02,$0B,$02,$0B,$02,$0B,$02,$0B,$02,$0B,$03	; $037E56 data
	dc.b $0C,$03,$0C,$03,$0C,$03,$0C,$03,$0C,$FD,$02	; $037E66 data
byte_037E71:
	dc.b $3B,$12,$FF	; $037E71 data
byte_037E74:
	dc.b $05,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04	; $037E74 data
	dc.b $0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$04,$0D,$FD	; $037E84 data
	dc.b $02,$FF	; $037E94 data
byte_037E96:
	dc.b $05,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05	; $037E96 data
	dc.b $0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$05,$0E,$FD	; $037EA6 data
	dc.b $02,$FF	; $037EB6 data
byte_037EB8:
	dc.b $05,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06	; $037EB8 data
	dc.b $0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$06,$0F,$FD	; $037EC8 data
	dc.b $02,$FF	; $037ED8 data
byte_037EDA:
	dc.b $05,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$07	; $037EDA data
	dc.b $10,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$07,$10,$FD	; $037EEA data
	dc.b $02,$FF	; $037EFA data
byte_037EFC:
	dc.b $05,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$08	; $037EFC data
	dc.b $11,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$08,$11,$FD	; $037F0C data
	dc.b $02,$FF	; $037F1C data
Map_2PNeonDisplay:
	dc.b $00,$26,$00,$52,$00,$84,$00,$98,$00,$FA,$01,$9E,$02,$12,$02,$92	; $037F1E data
	dc.b $02,$D6,$03,$5C,$03,$88,$03,$BA,$03,$CE,$04,$30,$04,$D4,$05,$48	; $037F2E data
	dc.b $05,$C8,$06,$0C,$06,$92	; $037F3E data
word_037F44:
	dc.b $00,$07,$E8,$08,$00,$00,$FF,$A8,$F0,$00,$00,$00,$FF,$A0,$F0,$01	; $037F44 data
	dc.b $00,$00,$FF,$C0,$00,$08,$00,$00,$FF,$A8,$08,$01,$00,$00,$FF,$C0	; $037F54 data
	dc.b $10,$00,$00,$00,$FF,$A0,$18,$08,$00,$00,$FF,$A8	; $037F64 data
word_037F70:
	dc.b $00,$08,$E8,$08,$00,$00,$FF,$A8,$F0,$00,$00,$00,$FF,$A0,$F0,$01	; $037F70 data
	dc.b $00,$00,$FF,$C0,$00,$00,$00,$00,$FF,$B8,$08,$00,$00,$00,$FF,$B0	; $037F80 data
	dc.b $10,$00,$00,$00,$FF,$A8,$18,$0C,$00,$00,$FF,$A0,$18,$00,$00,$00	; $037F90 data
	dc.b $FF,$C0	; $037FA0 data
word_037FA2:
	dc.b $00,$03,$E8,$03,$00,$00,$FF,$B0,$F0,$00,$00,$00,$FF,$A8,$08,$02	; $037FA2 data
	dc.b $00,$00,$FF,$B0	; $037FB2 data
word_037FB6:
	dc.b $00,$10,$F0,$03,$00,$00,$FF,$80,$E8,$08,$00,$00,$FF,$88,$F0,$00	; $037FB6 data
	dc.b $00,$00,$FF,$A0,$10,$00,$00,$00,$FF,$80,$18,$08,$00,$00,$FF,$88	; $037FC6 data
	dc.b $00,$08,$00,$00,$FF,$90,$08,$01,$00,$00,$FF,$A0,$E8,$08,$00,$00	; $037FD6 data
	dc.b $FF,$B8,$18,$08,$00,$00,$FF,$B8,$F0,$03,$00,$00,$FF,$B0,$F0,$03	; $037FE6 data
	dc.b $00,$00,$FF,$D0,$10,$00,$00,$00,$FF,$B0	; $037FF6 data

 if * <> $38000
  fatal "Section size changed: General/Objects/Objects_036002.asm"
 endif
