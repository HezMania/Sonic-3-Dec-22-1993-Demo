; ROM $024000-$026002 (end exclusive)
 if * <> $24000
  fatal "Section start moved: General/Objects/Objects_024000.asm"
 endif

	dc.b $00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10	; $024000 data
	dc.b $00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$0C,$00,$0C,$00,$0C	; $024010 data
	dc.b $00,$0C	; $024020 data
sub_024022:
	moveq	#$0,d1	; $024022
	move.b	$40(a0),d1	; $024024
	cmpi.b	#$1C,d1	; $024028
	bcs.s	loc_024032	; $02402C
	move.b	#$1C,d1	; $02402E
loc_024032:
	move.b	d1,$22(a0)	; $024032
	add.w	d1,d1	; $024036
	move.w	word_023FE2(pc,d1.w),d1	; $024038
	move.w	($FFFFF740).w,d2	; $02403C
	add.w	d1,d2	; $024040
	cmpi.w	#$80,d2	; $024042
	bhi.s	loc_02406A	; $024046
	sub.w	d1,d2	; $024048
	movem.l	d1/d5/d6/d7/a0/a2/a4,-(a7)	; $02404A
	lea	(KOS_DECOMP_BUFFER).w,a2	; $02404E
	add.w	d2,d0	; $024052
	move.w	d0,$A(a0)	; $024054
	lsl.w	#5,d2	; $024058
	adda.w	d2,a2	; $02405A
	bsr.s	sub_024072	; $02405C
	movem.l	(a7)+,d1/d5/d6/d7/a0/a2/a4	; $02405E
	add.w	d1,($FFFFF740).w	; $024062
	rts	; $024066
	rts	; $024068
loc_02406A:
	bclr	#$7,$4(a0)	; $02406A
	rts	; $024070
sub_024072:
	moveq	#$0,d0	; $024072
	move.b	$40(a0),d0	; $024074
	moveq	#$0,d1	; $024078
	move.b	$20(a0),d1	; $02407A
	movea.l	$42(a0),a1	; $02407E
	ror.w	#4,d1	; $024082
	adda.l	d1,a1	; $024084
	movea.l	a1,a0	; $024086
	adda.w	#$1000,a0	; $024088
	addi.w	#$4,d0	; $02408C
	move.w	d0,d4	; $024090
	lsr.w	#3,d4	; $024092
	move.w	d0,d5	; $024094
	ror.w	#3,d5	; $024096
	andi.w	#$E000,d5	; $024098
	move.w	#$F0,d6	; $02409C
	swap	d6	; $0240A0
	move.w	#$F,d7	; $0240A2
	swap	d7	; $0240A6
	tst.w	d4	; $0240A8
	beq.w	loc_024352	; $0240AA
	cmpi.w	#$1,d4	; $0240AE
	bne.s	loc_0240C2	; $0240B2
	tst.w	d5	; $0240B4
	beq.w	loc_0242D6	; $0240B6
	cmpi.w	#$2000,d5	; $0240BA
	beq.w	loc_024250	; $0240BE
loc_0240C2:
	move.w	d4,d2	; $0240C2
	swap	d2	; $0240C4
	move.w	d5,d2	; $0240C6
	lsr.l	#8,d2	; $0240C8
	move.l	#$400000,d0	; $0240CA
	divu.w	d2,d0	; $0240D0
	lsr.w	#8,d0	; $0240D2
	lsr.w	#3,d0	; $0240D4
	subq.w	#1,d0	; $0240D6
	movea.w	d0,a5	; $0240D8
	moveq	#$0,d2	; $0240DA
	moveq	#$0,d3	; $0240DC
	lea	loc_024134(pc),a6	; $0240DE
loc_0240E2:
	move.w	#$1F,d7	; $0240E2
loc_0240E6:
	swap	d7	; $0240E6
	swap	d3	; $0240E8
	move.w	#$0,d2	; $0240EA
	move.w	#$0,d3	; $0240EE
	movea.l	a2,a4	; $0240F2
	move.w	a5,d6	; $0240F4
	bmi.s	loc_024108	; $0240F6
loc_0240F8:
	swap	d6	; $0240F8
	jsr	(a6)	; $0240FA
	swap	d6	; $0240FC
	dbf	d6,loc_0240F8	; $0240FE
	cmpi.w	#$40,d2	; $024102
	bcc.s	loc_024110	; $024106
loc_024108:
	swap	d6	; $024108
	jsr	sub_02419A(pc)	; $02410A
	swap	d6	; $02410E
loc_024110:
	swap	d3	; $024110
	add.w	d5,d3	; $024112
	bcc.s	loc_02411A	; $024114
	adda.w	#$40,a1	; $024116
loc_02411A:
	move.w	d4,d0	; $02411A
	lsl.w	#6,d0	; $02411C
	adda.w	d0,a1	; $02411E
	cmpa.l	a0,a1	; $024120
	bcc.s	locret_024132	; $024122
	addq.w	#4,a2	; $024124
	swap	d7	; $024126
	dbf	d7,loc_0240E6	; $024128
	lea	$380(a2),a2	; $02412C
	bra.s	loc_0240E2	; $024130
locret_024132:
	rts	; $024132
loc_024134:
	move.b	$0(a1,d2.w),d0	; $024134
	add.w	d5,d3	; $024138
	addx.w	d4,d2	; $02413A
	move.b	$0(a1,d2.w),d1	; $02413C
	add.w	d5,d3	; $024140
	addx.w	d4,d2	; $024142
	and.b	d6,d0	; $024144
	and.b	d7,d1	; $024146
	or.b	d1,d0	; $024148
	move.b	d0,(a4)+	; $02414A
	move.b	$0(a1,d2.w),d0	; $02414C
	add.w	d5,d3	; $024150
	addx.w	d4,d2	; $024152
	move.b	$0(a1,d2.w),d1	; $024154
	add.w	d5,d3	; $024158
	addx.w	d4,d2	; $02415A
	and.b	d6,d0	; $02415C
	and.b	d7,d1	; $02415E
	or.b	d1,d0	; $024160
	move.b	d0,(a4)+	; $024162
	move.b	$0(a1,d2.w),d0	; $024164
	add.w	d5,d3	; $024168
	addx.w	d4,d2	; $02416A
	move.b	$0(a1,d2.w),d1	; $02416C
	add.w	d5,d3	; $024170
	addx.w	d4,d2	; $024172
	and.b	d6,d0	; $024174
	and.b	d7,d1	; $024176
	or.b	d1,d0	; $024178
	move.b	d0,(a4)+	; $02417A
	move.b	$0(a1,d2.w),d0	; $02417C
	add.w	d5,d3	; $024180
	addx.w	d4,d2	; $024182
	move.b	$0(a1,d2.w),d1	; $024184
	add.w	d5,d3	; $024188
	addx.w	d4,d2	; $02418A
	and.b	d6,d0	; $02418C
	and.b	d7,d1	; $02418E
	or.b	d1,d0	; $024190
	move.b	d0,(a4)+	; $024192
	lea	$7C(a4),a4	; $024194
	rts	; $024198
sub_02419A:
	move.b	$0(a1,d2.w),d0	; $02419A
	add.w	d5,d3	; $02419E
	addx.w	d4,d2	; $0241A0
	cmpi.w	#$40,d2	; $0241A2
	bcs.s	loc_0241AC	; $0241A6
	move.b	#$0,d0	; $0241A8
loc_0241AC:
	move.b	$0(a1,d2.w),d1	; $0241AC
	add.w	d5,d3	; $0241B0
	addx.w	d4,d2	; $0241B2
	cmpi.w	#$40,d2	; $0241B4
	bcs.s	loc_0241BE	; $0241B8
	move.b	#$0,d1	; $0241BA
loc_0241BE:
	and.b	d6,d0	; $0241BE
	and.b	d7,d1	; $0241C0
	or.b	d1,d0	; $0241C2
	move.b	d0,(a4)+	; $0241C4
	move.b	$0(a1,d2.w),d0	; $0241C6
	add.w	d5,d3	; $0241CA
	addx.w	d4,d2	; $0241CC
	cmpi.w	#$40,d2	; $0241CE
	bcs.s	loc_0241D8	; $0241D2
	move.b	#$0,d0	; $0241D4
loc_0241D8:
	move.b	$0(a1,d2.w),d1	; $0241D8
	add.w	d5,d3	; $0241DC
	addx.w	d4,d2	; $0241DE
	cmpi.w	#$40,d2	; $0241E0
	bcs.s	loc_0241EA	; $0241E4
	move.b	#$0,d1	; $0241E6
loc_0241EA:
	and.b	d6,d0	; $0241EA
	and.b	d7,d1	; $0241EC
	or.b	d1,d0	; $0241EE
	move.b	d0,(a4)+	; $0241F0
	move.b	$0(a1,d2.w),d0	; $0241F2
	add.w	d5,d3	; $0241F6
	addx.w	d4,d2	; $0241F8
	cmpi.w	#$40,d2	; $0241FA
	bcs.s	loc_024204	; $0241FE
	move.b	#$0,d0	; $024200
loc_024204:
	move.b	$0(a1,d2.w),d1	; $024204
	add.w	d5,d3	; $024208
	addx.w	d4,d2	; $02420A
	cmpi.w	#$40,d2	; $02420C
	bcs.s	loc_024216	; $024210
	move.b	#$0,d1	; $024212
loc_024216:
	and.b	d6,d0	; $024216
	and.b	d7,d1	; $024218
	or.b	d1,d0	; $02421A
	move.b	d0,(a4)+	; $02421C
	move.b	$0(a1,d2.w),d0	; $02421E
	add.w	d5,d3	; $024222
	addx.w	d4,d2	; $024224
	cmpi.w	#$40,d2	; $024226
	bcs.s	loc_024230	; $02422A
	move.b	#$0,d0	; $02422C
loc_024230:
	move.b	$0(a1,d2.w),d1	; $024230
	add.w	d5,d3	; $024234
	addx.w	d4,d2	; $024236
	cmpi.w	#$40,d2	; $024238
	bcs.s	loc_024242	; $02423C
	move.b	#$0,d1	; $02423E
loc_024242:
	and.b	d6,d0	; $024242
	and.b	d7,d1	; $024244
	or.b	d1,d0	; $024246
	move.b	d0,(a4)+	; $024248
	lea	$7C(a4),a4	; $02424A
	rts	; $02424E
loc_024250:
	moveq	#$0,d3	; $024250
	lsl.w	#6,d4	; $024252
	lea	loc_02429E(pc),a6	; $024254
	move.w	#$1,d7	; $024258
loc_02425C:
	swap	d7	; $02425C
	move.w	#$1F,d6	; $02425E
loc_024262:
	swap	d6	; $024262
	movea.l	a1,a3	; $024264
	movea.l	a2,a4	; $024266
	jsr	(a6)	; $024268
	jsr	(a6)	; $02426A
	jsr	(a6)	; $02426C
	jsr	(a6)	; $02426E
	jsr	(a6)	; $024270
	jsr	(a6)	; $024272
	jsr	(a6)	; $024274
	move.b	(a3)+,d0	; $024276
	and.b	d6,d0	; $024278
	move.b	d0,(a4)+	; $02427A
	add.w	d5,d3	; $02427C
	bcc.s	loc_024284	; $02427E
	lea	$40(a1),a1	; $024280
loc_024284:
	adda.w	d4,a1	; $024284
	cmpa.l	a0,a1	; $024286
	bcc.s	locret_02429C	; $024288
	addq.w	#4,a2	; $02428A
	swap	d6	; $02428C
	dbf	d6,loc_024262	; $02428E
	lea	$380(a2),a2	; $024292
	swap	d7	; $024296
	dbf	d7,loc_02425C	; $024298
locret_02429C:
	rts	; $02429C
loc_02429E:
	move.b	(a3)+,d0	; $02429E
	move.b	(a3)+,d1	; $0242A0
	and.b	d6,d0	; $0242A2
	and.b	d7,d1	; $0242A4
	or.b	d1,d0	; $0242A6
	move.b	d0,(a4)+	; $0242A8
	move.b	(a3)+,d0	; $0242AA
	move.b	(a3)+,d1	; $0242AC
	and.b	d6,d0	; $0242AE
	and.b	d7,d1	; $0242B0
	or.b	d1,d0	; $0242B2
	move.b	d0,(a4)+	; $0242B4
	move.b	(a3)+,d0	; $0242B6
	move.b	(a3)+,d1	; $0242B8
	and.b	d6,d0	; $0242BA
	and.b	d7,d1	; $0242BC
	or.b	d1,d0	; $0242BE
	move.b	d0,(a4)+	; $0242C0
	move.b	(a3)+,d0	; $0242C2
	move.b	(a3)+,d1	; $0242C4
	addq.w	#1,a3	; $0242C6
	and.b	d6,d0	; $0242C8
	and.b	d7,d1	; $0242CA
	or.b	d1,d0	; $0242CC
	move.b	d0,(a4)+	; $0242CE
	lea	$7C(a4),a4	; $0242D0
	rts	; $0242D4
loc_0242D6:
	moveq	#$0,d3	; $0242D6
	lsl.w	#6,d4	; $0242D8
	lea	loc_02431C(pc),a6	; $0242DA
	move.w	#$1,d7	; $0242DE
loc_0242E2:
	swap	d7	; $0242E2
	move.w	#$1F,d6	; $0242E4
loc_0242E8:
	swap	d6	; $0242E8
	movea.l	a1,a3	; $0242EA
	movea.l	a2,a4	; $0242EC
	jsr	(a6)	; $0242EE
	jsr	(a6)	; $0242F0
	jsr	(a6)	; $0242F2
	jsr	(a6)	; $0242F4
	jsr	(a6)	; $0242F6
	jsr	(a6)	; $0242F8
	jsr	(a6)	; $0242FA
	jsr	(a6)	; $0242FC
	add.w	d5,d3	; $0242FE
	bcc.s	loc_024306	; $024300
	lea	$40(a1),a1	; $024302
loc_024306:
	adda.w	d4,a1	; $024306
	addq.w	#4,a2	; $024308
	swap	d6	; $02430A
	dbf	d6,loc_0242E8	; $02430C
	lea	$380(a2),a2	; $024310
	swap	d7	; $024314
	dbf	d7,loc_0242E2	; $024316
	rts	; $02431A
loc_02431C:
	move.b	(a3)+,d0	; $02431C
	move.b	(a3)+,d1	; $02431E
	and.b	d6,d0	; $024320
	and.b	d7,d1	; $024322
	or.b	d1,d0	; $024324
	move.b	d0,(a4)+	; $024326
	move.b	(a3)+,d0	; $024328
	move.b	(a3)+,d1	; $02432A
	and.b	d6,d0	; $02432C
	and.b	d7,d1	; $02432E
	or.b	d1,d0	; $024330
	move.b	d0,(a4)+	; $024332
	move.b	(a3)+,d0	; $024334
	move.b	(a3)+,d1	; $024336
	and.b	d6,d0	; $024338
	and.b	d7,d1	; $02433A
	or.b	d1,d0	; $02433C
	move.b	d0,(a4)+	; $02433E
	move.b	(a3)+,d0	; $024340
	move.b	(a3)+,d1	; $024342
	and.b	d6,d0	; $024344
	and.b	d7,d1	; $024346
	or.b	d1,d0	; $024348
	move.b	d0,(a4)+	; $02434A
	lea	$7C(a4),a4	; $02434C
	rts	; $024350
loc_024352:
	cmpi.w	#$E000,d5	; $024352
	bne.w	loc_0243D4	; $024356
	lea	loc_0243A8(pc),a6	; $02435A
	moveq	#$0,d3	; $02435E
	lsl.w	#6,d4	; $024360
	move.w	#$2,d7	; $024362
loc_024366:
	swap	d7	; $024366
	move.w	#$1F,d6	; $024368
loc_02436C:
	swap	d6	; $02436C
	movea.l	a1,a3	; $02436E
	movea.l	a2,a4	; $024370
	jsr	(a6)	; $024372
	jsr	(a6)	; $024374
	jsr	(a6)	; $024376
	jsr	(a6)	; $024378
	jsr	(a6)	; $02437A
	jsr	(a6)	; $02437C
	jsr	(a6)	; $02437E
	jsr	(a6)	; $024380
	jsr	(a6)	; $024382
	move.b	(a3),(a4)	; $024384
	add.w	d5,d3	; $024386
	bcc.s	loc_02438E	; $024388
	lea	$40(a1),a1	; $02438A
loc_02438E:
	adda.w	d4,a1	; $02438E
	cmpa.l	a0,a1	; $024390
	bcc.s	locret_0243A6	; $024392
	addq.w	#4,a2	; $024394
	swap	d6	; $024396
	dbf	d6,loc_02436C	; $024398
	lea	$580(a2),a2	; $02439C
	swap	d7	; $0243A0
	dbf	d7,loc_024366	; $0243A2
locret_0243A6:
	rts	; $0243A6
loc_0243A8:
	move.b	(a3)+,(a4)+	; $0243A8
	move.b	(a3)+,d0	; $0243AA
	move.b	(a3)+,d1	; $0243AC
	and.b	d6,d0	; $0243AE
	and.b	d7,d1	; $0243B0
	or.b	d1,d0	; $0243B2
	move.b	d0,(a4)+	; $0243B4
	move.b	(a3)+,d0	; $0243B6
	move.b	(a3)+,d1	; $0243B8
	and.b	d6,d0	; $0243BA
	and.b	d7,d1	; $0243BC
	or.b	d1,d0	; $0243BE
	move.b	d0,(a4)+	; $0243C0
	move.b	(a3)+,d0	; $0243C2
	move.b	(a3)+,d1	; $0243C4
	and.b	d6,d0	; $0243C6
	and.b	d7,d1	; $0243C8
	or.b	d1,d0	; $0243CA
	move.b	d0,(a4)+	; $0243CC
	lea	$7C(a4),a4	; $0243CE
	rts	; $0243D2
loc_0243D4:
	cmpi.w	#$C000,d5	; $0243D4
	bne.w	loc_02445E	; $0243D8
	moveq	#$0,d3	; $0243DC
	lsl.w	#6,d4	; $0243DE
	lea	loc_02443C(pc),a6	; $0243E0
	move.w	#$3,d7	; $0243E4
loc_0243E8:
	swap	d7	; $0243E8
	move.w	#$1F,d6	; $0243EA
loc_0243EE:
	swap	d6	; $0243EE
	movea.l	a1,a3	; $0243F0
	movea.l	a2,a4	; $0243F2
	jsr	(a6)	; $0243F4
	jsr	(a6)	; $0243F6
	jsr	(a6)	; $0243F8
	jsr	(a6)	; $0243FA
	jsr	(a6)	; $0243FC
	jsr	(a6)	; $0243FE
	jsr	(a6)	; $024400
	jsr	(a6)	; $024402
	jsr	(a6)	; $024404
	jsr	(a6)	; $024406
	move.b	(a3)+,(a4)+	; $024408
	move.b	(a3)+,d0	; $02440A
	move.b	(a3)+,d1	; $02440C
	and.b	d6,d0	; $02440E
	and.b	d7,d1	; $024410
	or.b	d1,d0	; $024412
	move.b	d0,(a4)+	; $024414
	move.b	(a3),d0	; $024416
	move.b	d0,(a4)	; $024418
	add.w	d5,d3	; $02441A
	bcc.s	loc_024422	; $02441C
	lea	$40(a1),a1	; $02441E
loc_024422:
	adda.w	d4,a1	; $024422
	cmpa.l	a0,a1	; $024424
	bcc.s	locret_02443A	; $024426
	addq.w	#4,a2	; $024428
	swap	d6	; $02442A
	dbf	d6,loc_0243EE	; $02442C
	lea	$580(a2),a2	; $024430
	swap	d7	; $024434
	dbf	d7,loc_0243E8	; $024436
locret_02443A:
	rts	; $02443A
loc_02443C:
	move.b	(a3)+,(a4)+	; $02443C
	move.b	(a3)+,d0	; $02443E
	move.b	(a3)+,d1	; $024440
	and.b	d6,d0	; $024442
	and.b	d7,d1	; $024444
	or.b	d1,d0	; $024446
	move.b	d0,(a4)+	; $024448
	move.b	(a3)+,(a4)+	; $02444A
	move.b	(a3)+,d0	; $02444C
	move.b	(a3)+,d1	; $02444E
	and.b	d6,d0	; $024450
	and.b	d7,d1	; $024452
	or.b	d1,d0	; $024454
	move.b	d0,(a4)+	; $024456
	lea	$7C(a4),a4	; $024458
	rts	; $02445C
loc_02445E:
	cmpi.w	#$A000,d5	; $02445E
	bne.w	loc_0244F8	; $024462
	moveq	#$0,d3	; $024466
	lsl.w	#6,d4	; $024468
	lea	loc_0244E2(pc),a5	; $02446A
	lea	loc_0244CA(pc),a6	; $02446E
	move.w	#$3,d7	; $024472
loc_024476:
	swap	d7	; $024476
	move.w	#$1F,d6	; $024478
loc_02447C:
	swap	d6	; $02447C
	movea.l	a1,a3	; $02447E
	movea.l	a2,a4	; $024480
	jsr	(a5)	; $024482
	jsr	(a6)	; $024484
	jsr	(a5)	; $024486
	jsr	(a6)	; $024488
	jsr	(a5)	; $02448A
	jsr	(a6)	; $02448C
	jsr	(a5)	; $02448E
	jsr	(a6)	; $024490
	jsr	(a5)	; $024492
	jsr	(a6)	; $024494
	jsr	(a5)	; $024496
	jsr	(a6)	; $024498
	move.w	(a3)+,(a4)+	; $02449A
	move.b	(a3)+,d0	; $02449C
	move.b	(a3)+,d1	; $02449E
	and.b	d6,d0	; $0244A0
	and.b	d7,d1	; $0244A2
	or.b	d1,d0	; $0244A4
	move.b	d0,(a4)+	; $0244A6
	add.w	d5,d3	; $0244A8
	bcc.s	loc_0244B0	; $0244AA
	lea	$40(a1),a1	; $0244AC
loc_0244B0:
	adda.w	d4,a1	; $0244B0
	cmpa.l	a0,a1	; $0244B2
	bcc.s	locret_0244C8	; $0244B4
	addq.w	#4,a2	; $0244B6
	swap	d6	; $0244B8
	dbf	d6,loc_02447C	; $0244BA
	lea	$780(a2),a2	; $0244BE
	swap	d7	; $0244C2
	dbf	d7,loc_024476	; $0244C4
locret_0244C8:
	rts	; $0244C8
loc_0244CA:
	move.b	(a3)+,(a4)+	; $0244CA
	move.b	(a3)+,(a4)+	; $0244CC
	move.b	(a3)+,d0	; $0244CE
	move.b	(a3)+,d1	; $0244D0
	and.b	d6,d0	; $0244D2
	and.b	d7,d1	; $0244D4
	or.b	d1,d0	; $0244D6
	move.b	d0,(a4)+	; $0244D8
	move.b	(a3)+,(a4)+	; $0244DA
	lea	$7C(a4),a4	; $0244DC
	rts	; $0244E0
loc_0244E2:
	move.w	(a3)+,(a4)+	; $0244E2
	move.b	(a3)+,d0	; $0244E4
	move.b	(a3)+,d1	; $0244E6
	and.b	d6,d0	; $0244E8
	and.b	d7,d1	; $0244EA
	or.b	d1,d0	; $0244EC
	move.b	d0,(a4)+	; $0244EE
	move.b	(a3)+,(a4)+	; $0244F0
	lea	$7C(a4),a4	; $0244F2
	rts	; $0244F6
loc_0244F8:
	moveq	#$0,d3	; $0244F8
	lsl.w	#6,d4	; $0244FA
	moveq	#$3,d7	; $0244FC
loc_0244FE:
	move.w	#$1F,d6	; $0244FE
loc_024502:
	movea.l	a1,a3	; $024502
	movea.l	a2,a4	; $024504
	move.l	(a3)+,(a4)	; $024506
	lea	$80(a4),a4	; $024508
	move.l	(a3)+,(a4)	; $02450C
	lea	$80(a4),a4	; $02450E
	move.l	(a3)+,(a4)	; $024512
	lea	$80(a4),a4	; $024514
	move.l	(a3)+,(a4)	; $024518
	lea	$80(a4),a4	; $02451A
	move.l	(a3)+,(a4)	; $02451E
	lea	$80(a4),a4	; $024520
	move.l	(a3)+,(a4)	; $024524
	lea	$80(a4),a4	; $024526
	move.l	(a3)+,(a4)	; $02452A
	lea	$80(a4),a4	; $02452C
	move.l	(a3)+,(a4)	; $024530
	lea	$80(a4),a4	; $024532
	move.l	(a3)+,(a4)	; $024536
	lea	$80(a4),a4	; $024538
	move.l	(a3)+,(a4)	; $02453C
	lea	$80(a4),a4	; $02453E
	move.l	(a3)+,(a4)	; $024542
	lea	$80(a4),a4	; $024544
	move.l	(a3)+,(a4)	; $024548
	lea	$80(a4),a4	; $02454A
	move.l	(a3)+,(a4)	; $02454E
	lea	$80(a4),a4	; $024550
	move.l	(a3)+,(a4)	; $024554
	lea	$80(a4),a4	; $024556
	move.l	(a3)+,(a4)	; $02455A
	lea	$80(a4),a4	; $02455C
	move.l	(a3)+,(a4)	; $024560
	lea	$80(a4),a4	; $024562
	add.w	d5,d3	; $024566
	bcc.s	loc_02456E	; $024568
	lea	$40(a1),a1	; $02456A
loc_02456E:
	adda.w	d4,a1	; $02456E
	addq.w	#4,a2	; $024570
	dbf	d6,loc_024502	; $024572
	lea	$780(a2),a2	; $024576
	dbf	d7,loc_0244FE	; $02457A
	rts	; $02457E
Map_ScaledArt:
	dc.b $00,$40,$00,$A2,$01,$04,$01,$04,$01,$3C,$01,$3C,$01,$3C,$01,$56	; $024580 data
	dc.b $01,$56,$01,$56,$01,$56,$01,$56,$01,$70,$01,$70,$01,$70,$01,$70	; $024590 data
	dc.b $01,$70,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70	; $0245A0 data
	dc.b $01,$70,$01,$70,$01,$70,$01,$70,$01,$78,$01,$78,$01,$78,$01,$78	; $0245B0 data
word_0245C0:
	dc.b $00,$10,$00,$0F,$00,$00,$00,$00,$00,$0F,$00,$10,$00,$20,$00,$0F	; $0245C0 data
	dc.b $00,$20,$00,$40,$00,$0F,$00,$30,$00,$60,$20,$0F,$00,$40,$00,$00	; $0245D0 data
	dc.b $20,$0F,$00,$50,$00,$20,$20,$0F,$00,$60,$00,$40,$20,$0F,$00,$70	; $0245E0 data
	dc.b $00,$60,$40,$0F,$00,$80,$00,$00,$40,$0F,$00,$90,$00,$20,$40,$0F	; $0245F0 data
	dc.b $00,$A0,$00,$40,$40,$0F,$00,$B0,$00,$60,$60,$0F,$00,$C0,$00,$00	; $024600 data
	dc.b $60,$0F,$00,$D0,$00,$20,$60,$0F,$00,$E0,$00,$40,$60,$0F,$00,$F0	; $024610 data
	dc.b $00,$60	; $024620 data
word_024622:
	dc.b $00,$10,$00,$0F,$00,$00,$00,$00,$00,$0F,$00,$10,$00,$20,$00,$0F	; $024622 data
	dc.b $00,$20,$00,$40,$00,$07,$00,$30,$00,$60,$20,$0F,$00,$40,$00,$00	; $024632 data
	dc.b $20,$0F,$00,$50,$00,$20,$20,$0F,$00,$60,$00,$40,$20,$07,$00,$70	; $024642 data
	dc.b $00,$60,$40,$0F,$00,$80,$00,$00,$40,$0F,$00,$90,$00,$20,$40,$0F	; $024652 data
	dc.b $00,$A0,$00,$40,$40,$07,$00,$B0,$00,$60,$60,$0F,$00,$C0,$00,$00	; $024662 data
	dc.b $60,$0F,$00,$D0,$00,$20,$60,$0F,$00,$E0,$00,$40,$60,$07,$00,$F0	; $024672 data
	dc.b $00,$60	; $024682 data
word_024684:
	dc.b $00,$09,$00,$0F,$00,$00,$00,$00,$00,$0F,$00,$10,$00,$20,$00,$0F	; $024684 data
	dc.b $00,$20,$00,$40,$20,$0F,$00,$30,$00,$00,$20,$0F,$00,$40,$00,$20	; $024694 data
	dc.b $20,$0F,$00,$50,$00,$40,$40,$0F,$00,$60,$00,$00,$40,$0F,$00,$70	; $0246A4 data
	dc.b $00,$20,$40,$0F,$00,$80,$00,$40	; $0246B4 data
word_0246BC:
	dc.b $00,$04,$00,$0F,$00,$00,$00,$00,$00,$0F,$00,$10,$00,$20,$20,$0F	; $0246BC data
	dc.b $00,$20,$00,$00,$20,$0F,$00,$30,$00,$20	; $0246CC data
word_0246D6:
	dc.b $00,$04,$00,$0F,$00,$00,$00,$00,$00,$07,$00,$10,$00,$20,$20,$0F	; $0246D6 data
	dc.b $00,$20,$00,$00,$20,$07,$00,$30,$00,$20	; $0246E6 data
word_0246F0:
	dc.b $00,$01,$00,$0F,$00,$00,$00,$00	; $0246F0 data
word_0246F8:
	dc.b $00,$01,$00,$07,$00,$00,$00,$00	; $0246F8 data
Obj_SphereTest:
	lea	(word_024BBE).l,a6	; $024700
	movea.l	a0,a1	; $024706
	move.l	#Obj_SphereTest_Main,(a1)	; $024708
	cmpi.b	#$1,$2C(a0)	; $02470E
	beq.w	loc_02472A	; $024714
	cmpi.b	#$2,$2C(a0)	; $024718
	beq.w	loc_0248E8	; $02471E
	tst.b	(CTRL_2_HELD).w	; $024722
	bne.w	loc_0248E8	; $024726
loc_02472A:
	moveq	#$0,d2	; $02472A
	moveq	#$D,d3	; $02472C
	tst.w	(SPHERE_TEST_ADDRESS).w	; $02472E
	bne.s	loc_024768	; $024732
	move.w	a0,(SPHERE_TEST_ADDRESS).w	; $024734
	move.w	#$0,($FFFFE412).w	; $024738
	move.w	#$0,($FFFFE414).w	; $02473E
	move.w	#$200,($FFFFE416).w	; $024744
	move.w	#$0,(POS_TABLE_P2).w	; $02474A
	move.w	#$0,(SSTAGE_SCALAR_INDEX_1).w	; $024750
	move.w	#$0,(SSTAGE_SCALAR_INDEX_2).w	; $024756
	bra.s	loc_02476E	; $02475C
loc_02475E:
	jsr	(Create_New_Sprite3_01B458).l	; $02475E
	bne.w	loc_024872	; $024764
loc_024768:
	move.l	#Obj_EosianSphere,(a1)	; $024768
loc_02476E:
	bsr.w	sub_024892	; $02476E
	bsr.w	sub_0248D2	; $024772
	move.w	d2,d0	; $024776
	addi.w	#$10,d2	; $024778
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02477C
	asr.w	#1,d0	; $024782
	asr.w	#1,d1	; $024784
	move.w	d1,$34(a1)	; $024786
	move.w	d0,$36(a1)	; $02478A
	move.w	#$FFE0,$38(a1)	; $02478E
	move.l	a6,$3A(a1)	; $024794
	adda.w	#$10,a6	; $024798
	dbf	d3,loc_02475E	; $02479C
	moveq	#$0,d2	; $0247A0
	moveq	#$D,d3	; $0247A2
loc_0247A4:
	jsr	(Create_New_Sprite3_01B458).l	; $0247A4
	bne.w	loc_024872	; $0247AA
	move.l	#Obj_EosianSphere,(a1)	; $0247AE
	bsr.w	sub_024892	; $0247B4
	bsr.w	sub_0248D2	; $0247B8
	move.w	d2,d0	; $0247BC
	addi.w	#$10,d2	; $0247BE
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0247C2
	asr.w	#1,d0	; $0247C8
	asr.w	#1,d1	; $0247CA
	move.w	d1,$34(a1)	; $0247CC
	move.w	d0,$36(a1)	; $0247D0
	move.w	#$20,$38(a1)	; $0247D4
	move.l	a6,$3A(a1)	; $0247DA
	adda.w	#$10,a6	; $0247DE
	dbf	d3,loc_0247A4	; $0247E2
	moveq	#$0,d2	; $0247E6
	moveq	#$D,d3	; $0247E8
loc_0247EA:
	jsr	(Create_New_Sprite3_01B458).l	; $0247EA
	bne.w	loc_024872	; $0247F0
	move.l	#Obj_EosianSphere,(a1)	; $0247F4
	bsr.w	sub_024892	; $0247FA
	bsr.w	sub_0248D2	; $0247FE
	move.w	d2,d0	; $024802
	addi.w	#$10,d2	; $024804
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $024808
	asr.w	#1,d0	; $02480E
	asr.w	#1,d1	; $024810
	move.w	#$20,$34(a1)	; $024812
	move.w	d0,$36(a1)	; $024818
	move.w	d1,$38(a1)	; $02481C
	move.l	a6,$3A(a1)	; $024820
	adda.w	#$10,a6	; $024824
	dbf	d3,loc_0247EA	; $024828
	moveq	#$0,d2	; $02482C
	moveq	#$D,d3	; $02482E
loc_024830:
	jsr	(Create_New_Sprite3_01B458).l	; $024830
	bne.w	loc_024872	; $024836
	move.l	#Obj_EosianSphere,(a1)	; $02483A
	bsr.w	sub_024892	; $024840
	bsr.w	sub_0248D2	; $024844
	move.w	d2,d0	; $024848
	addi.w	#$10,d2	; $02484A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02484E
	asr.w	#1,d0	; $024854
	asr.w	#1,d1	; $024856
	move.w	#$FFE0,$34(a1)	; $024858
	move.w	d0,$36(a1)	; $02485E
	move.w	d1,$38(a1)	; $024862
	move.l	a6,$3A(a1)	; $024866
	adda.w	#$10,a6	; $02486A
	dbf	d3,loc_024830	; $02486E
loc_024872:
	lea	(Pal_SphereTest).l,a1	; $024872
	lea	($FFFFFC20).w,a2	; $024878
	move.w	#$F,d0	; $02487C
loc_024880:
	move.w	(a1)+,(a2)+	; $024880
	dbf	d0,loc_024880	; $024882
	moveq	#$9,d0	; $024886
	jsr	(loc_001984).l	; $024888
	bra.w	Obj_SphereTest_Main	; $02488E
sub_024892:
	move.b	#$4,$4(a1)	; $024892
	move.b	#$10,$7(a1)	; $024898
	move.b	#$10,$6(a1)	; $02489E
	move.w	#$200,$8(a1)	; $0248A4
	move.l	#$24F62,$C(a1)	; $0248AA
	move.w	#$24E0,$A(a1)	; $0248B2
	move.w	$10(a0),$10(a1)	; $0248B8
	move.w	$10(a0),$30(a1)	; $0248BE
	move.w	$14(a0),$14(a1)	; $0248C4
	move.w	$14(a0),$32(a1)	; $0248CA
	rts	; $0248D0
sub_0248D2:
	cmpi.w	#$40,d2	; $0248D2
	bne.s	loc_0248DC	; $0248D6
	addi.w	#$10,d2	; $0248D8
loc_0248DC:
	cmpi.w	#$C0,d2	; $0248DC
	bne.s	locret_0248E6	; $0248E0
	addi.w	#$10,d2	; $0248E2
locret_0248E6:
	rts	; $0248E6
loc_0248E8:
	moveq	#$0,d2	; $0248E8
	moveq	#$F,d3	; $0248EA
	tst.w	(SPHERE_TEST_ADDRESS).w	; $0248EC
	bne.s	loc_024926	; $0248F0
	move.w	a0,(SPHERE_TEST_ADDRESS).w	; $0248F2
	move.w	#$0,($FFFFE412).w	; $0248F6
	move.w	#$0,($FFFFE414).w	; $0248FC
	move.w	#$200,($FFFFE416).w	; $024902
	move.w	#$0,(POS_TABLE_P2).w	; $024908
	move.w	#$0,(SSTAGE_SCALAR_INDEX_1).w	; $02490E
	move.w	#$0,(SSTAGE_SCALAR_INDEX_2).w	; $024914
	bra.s	loc_02492C	; $02491A
loc_02491C:
	jsr	(Create_New_Sprite3_01B458).l	; $02491C
	bne.w	loc_0249DE	; $024922
loc_024926:
	move.l	#Obj_EosianSphere,(a1)	; $024926
loc_02492C:
	bsr.w	sub_0249FE	; $02492C
	move.w	d2,d0	; $024930
	addi.w	#$10,d2	; $024932
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $024936
	asr.w	#1,d0	; $02493C
	asr.w	#1,d1	; $02493E
	move.w	d1,$34(a1)	; $024940
	move.w	d0,$36(a1)	; $024944
	move.w	#$0,$38(a1)	; $024948
	move.l	a6,$3A(a1)	; $02494E
	adda.w	#$10,a6	; $024952
	dbf	d3,loc_02491C	; $024956
	moveq	#$0,d2	; $02495A
	moveq	#$F,d3	; $02495C
loc_02495E:
	jsr	(Create_New_Sprite3_01B458).l	; $02495E
	bne.w	loc_0249DE	; $024964
	move.l	#Obj_EosianSphere,(a1)	; $024968
	bsr.w	sub_0249FE	; $02496E
	move.w	d2,d0	; $024972
	addi.w	#$10,d2	; $024974
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $024978
	asr.w	#1,d0	; $02497E
	asr.w	#1,d1	; $024980
	move.w	#$0,$34(a1)	; $024982
	move.w	d0,$36(a1)	; $024988
	move.w	d1,$38(a1)	; $02498C
	move.l	a6,$3A(a1)	; $024990
	adda.w	#$10,a6	; $024994
	dbf	d3,loc_02495E	; $024998
	moveq	#$0,d2	; $02499C
	moveq	#$F,d3	; $02499E
loc_0249A0:
	jsr	(Create_New_Sprite3_01B458).l	; $0249A0
	bne.w	loc_0249DE	; $0249A6
	move.l	#Obj_EosianSphere,(a1)	; $0249AA
	bsr.w	sub_0249FE	; $0249B0
	move.w	d2,d0	; $0249B4
	addi.w	#$10,d2	; $0249B6
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0249BA
	asr.w	#1,d0	; $0249C0
	asr.w	#1,d1	; $0249C2
	move.w	d0,$34(a1)	; $0249C4
	move.w	#$0,$36(a1)	; $0249C8
	move.w	d1,$38(a1)	; $0249CE
	move.l	a6,$3A(a1)	; $0249D2
	adda.w	#$10,a6	; $0249D6
	dbf	d3,loc_0249A0	; $0249DA
loc_0249DE:
	lea	(Pal_SphereTest).l,a1	; $0249DE
	lea	($FFFFFC20).w,a2	; $0249E4
	move.w	#$F,d0	; $0249E8
loc_0249EC:
	move.w	(a1)+,(a2)+	; $0249EC
	dbf	d0,loc_0249EC	; $0249EE
	moveq	#$9,d0	; $0249F2
	jsr	(loc_001984).l	; $0249F4
	bra.w	Obj_SphereTest_Main	; $0249FA
sub_0249FE:
	move.b	#$4,$4(a1)	; $0249FE
	move.b	#$10,$7(a1)	; $024A04
	move.b	#$10,$6(a1)	; $024A0A
	move.w	#$200,$8(a1)	; $024A10
	move.l	#$24F62,$C(a1)	; $024A16
	move.w	#$24E0,$A(a1)	; $024A1E
	move.w	$10(a0),$10(a1)	; $024A24
	move.w	$10(a0),$30(a1)	; $024A2A
	move.w	$14(a0),$14(a1)	; $024A30
	move.w	$14(a0),$32(a1)	; $024A36
	rts	; $024A3C
Pal_SphereTest:
	binclude "General/Special Stage/Palettes/Eosian Spheres.bin"	; whole_file_exact_match
Obj_SphereTest_Main:
	move.b	(CTRL_2_HELD).w,d1	; $024A5E
	btst	#$6,d1	; $024A62
	beq.s	loc_024A74	; $024A66
	cmpi.w	#$800,($FFFFE416).w	; $024A68
	bcc.s	loc_024A74	; $024A6E
	addq.w	#8,($FFFFE416).w	; $024A70
loc_024A74:
	btst	#$5,d1	; $024A74
	beq.s	loc_024A86	; $024A78
	cmpi.w	#$81,($FFFFE416).w	; $024A7A
	bcs.s	loc_024A86	; $024A80
	subq.w	#8,($FFFFE416).w	; $024A82
loc_024A86:
	tst.w	$3E(a0)	; $024A86
	bne.s	loc_024AAC	; $024A8A
	btst	#$0,d1	; $024A8C
	bne.s	loc_024A96	; $024A90
	addq.w	#3,(POS_TABLE_P2).w	; $024A92
loc_024A96:
	btst	#$3,d1	; $024A96
	bne.s	loc_024AA0	; $024A9A
	addq.w	#2,(SSTAGE_SCALAR_INDEX_1).w	; $024A9C
loc_024AA0:
	btst	#$4,d1	; $024AA0
	bne.s	loc_024AAA	; $024AA4
	addq.w	#1,(SSTAGE_SCALAR_INDEX_2).w	; $024AA6
loc_024AAA:
	bra.s	loc_024ACA	; $024AAA
loc_024AAC:
	btst	#$0,d1	; $024AAC
	beq.s	loc_024AB6	; $024AB0
	subq.w	#1,(POS_TABLE_P2).w	; $024AB2
loc_024AB6:
	btst	#$3,d1	; $024AB6
	beq.s	loc_024AC0	; $024ABA
	addq.w	#1,(SSTAGE_SCALAR_INDEX_1).w	; $024ABC
loc_024AC0:
	btst	#$4,d1	; $024AC0
	beq.s	loc_024ACA	; $024AC4
	addq.w	#1,(SSTAGE_SCALAR_INDEX_2).w	; $024AC6
loc_024ACA:
	btst	#$7,(CTRL_2_PRESSED).w	; $024ACA
	beq.s	loc_024AEA	; $024AD0
	eori.w	#$FFFF,$3E(a0)	; $024AD2
	move.w	#$0,(POS_TABLE_P2).w	; $024AD8
	move.w	#$0,(SSTAGE_SCALAR_INDEX_1).w	; $024ADE
	move.w	#$0,(SSTAGE_SCALAR_INDEX_2).w	; $024AE4
loc_024AEA:
	btst	#$1,d1	; $024AEA
	bne.s	loc_024AF4	; $024AEE
	addq.w	#8,($FFFFE414).w	; $024AF0
loc_024AF4:
	btst	#$2,d1	; $024AF4
	bne.s	loc_024AFE	; $024AF8
	subq.w	#8,($FFFFE414).w	; $024AFA
loc_024AFE:
	move.w	(SSTAGE_SCALAR_INDEX_2).w,d0	; $024AFE
	lea	(SSTAGE_SCALAR_RESULT_2).w,a1	; $024B02
	bsr.w	GetScalars	; $024B06
	move.w	(SSTAGE_SCALAR_INDEX_1).w,d0	; $024B0A
	lea	(SSTAGE_SCALAR_RESULT_1).w,a1	; $024B0E
	bsr.w	GetScalars	; $024B12
	move.w	(POS_TABLE_P2).w,d0	; $024B16
	lea	(SSTAGE_SCALAR_RESULT_0).w,a1	; $024B1A
	bsr.w	GetScalars	; $024B1E
Obj_EosianSphere:
	move.w	$10(a0),d0	; $024B22
	andi.w	#$FF80,d0	; $024B26
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $024B2A
	cmpi.w	#$280,d0	; $024B2E
	bhi.w	loc_024B38	; $024B32
	bra.s	loc_024B56	; $024B36
loc_024B38:
	move.w	$48(a0),d0	; $024B38
	beq.s	loc_024B44	; $024B3C
	movea.w	d0,a2	; $024B3E
	bclr	#$7,(a2)	; $024B40
loc_024B44:
	cmpa.w	(SPHERE_TEST_ADDRESS).w,a0	; $024B44
	bne.s	loc_024B50	; $024B48
	move.w	#$0,(SPHERE_TEST_ADDRESS).w	; $024B4A
loc_024B50:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $024B50
loc_024B56:
	movea.l	$3A(a0),a6	; $024B56
	move.w	$34(a0),d1	; $024B5A
	move.w	$36(a0),d2	; $024B5E
	move.w	$38(a0),d0	; $024B62
	bsr.w	sub_024D20	; $024B66
	bsr.w	sub_024CF6	; $024B6A
	add.w	($FFFFE416).w,d0	; $024B6E
	cmpi.w	#$80,d0	; $024B72
	blt.s	locret_024BBC	; $024B76
	bsr.w	sub_024CCC	; $024B78
	add.w	($FFFFE414).w,d2	; $024B7C
	bsr.w	sub_024CBE	; $024B80
	add.w	$30(a0),d1	; $024B84
	move.w	d1,$10(a0)	; $024B88
	add.w	$32(a0),d2	; $024B8C
	move.w	d2,$14(a0)	; $024B90
	subi.w	#$80,d0	; $024B94
	lsr.w	#5,d0	; $024B98
	addi.w	#$0,d0	; $024B9A
	cmpi.w	#$10,d0	; $024B9E
	bcs.s	loc_024BA8	; $024BA2
	move.w	#$F,d0	; $024BA4
loc_024BA8:
	move.b	d0,$22(a0)	; $024BA8
	lsl.w	#6,d0	; $024BAC
	andi.w	#$380,d0	; $024BAE
	move.w	d0,$8(a0)	; $024BB2
	jsr	(Draw_Sprite_01A5CE).l	; $024BB6
locret_024BBC:
	rts	; $024BBC
word_024BBE:
	dc.b $FF,$90,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024BBE data
	dc.b $FF,$B0,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024BCE data
	dc.b $FF,$D0,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024BDE data
	dc.b $FF,$F0,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024BEE data
	dc.b $00,$10,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024BFE data
	dc.b $00,$30,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C0E data
	dc.b $00,$50,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C1E data
	dc.b $00,$70,$80,$00,$FF,$90,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C2E data
	dc.b $FF,$90,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C3E data
	dc.b $FF,$B0,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C4E data
	dc.b $FF,$D0,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C5E data
	dc.b $FF,$F0,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C6E data
	dc.b $00,$10,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C7E data
	dc.b $00,$30,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C8E data
	dc.b $00,$50,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024C9E data
	dc.b $00,$70,$80,$00,$00,$70,$80,$00,$00,$00,$80,$00,$00,$00,$02,$34	; $024CAE data
sub_024CBE:
	ext.l	d1	; $024CBE
	lsl.l	#8,d1	; $024CC0
	divs.w	d0,d1	; $024CC2
	ext.l	d2	; $024CC4
	lsl.l	#8,d2	; $024CC6
	divs.w	d0,d2	; $024CC8
	rts	; $024CCA
sub_024CCC:
	swap	d0	; $024CCC
	move.w	d1,d3	; $024CCE
	move.w	d2,d4	; $024CD0
	move.w	(SSTAGE_SCALAR_RESULT_2).w,d0	; $024CD2
	muls.w	d0,d3	; $024CD6
	muls.w	d0,d4	; $024CD8
	move.w	($FFFFE410).w,d0	; $024CDA
	muls.w	d0,d1	; $024CDE
	muls.w	d0,d2	; $024CE0
	sub.l	d4,d1	; $024CE2
	add.l	d1,d1	; $024CE4
	add.l	d1,d1	; $024CE6
	swap	d1	; $024CE8
	add.l	d3,d2	; $024CEA
	add.l	d2,d2	; $024CEC
	add.l	d2,d2	; $024CEE
	swap	d2	; $024CF0
	swap	d0	; $024CF2
	rts	; $024CF4
sub_024CF6:
	swap	d2	; $024CF6
	move.w	d0,d3	; $024CF8
	move.w	d1,d4	; $024CFA
	move.w	(SSTAGE_SCALAR_RESULT_1).w,d2	; $024CFC
	muls.w	d2,d3	; $024D00
	muls.w	d2,d4	; $024D02
	move.w	($FFFFE40C).w,d2	; $024D04
	muls.w	d2,d0	; $024D08
	muls.w	d2,d1	; $024D0A
	sub.l	d4,d0	; $024D0C
	add.l	d0,d0	; $024D0E
	add.l	d0,d0	; $024D10
	swap	d0	; $024D12
	add.l	d3,d1	; $024D14
	add.l	d1,d1	; $024D16
	add.l	d1,d1	; $024D18
	swap	d1	; $024D1A
	swap	d2	; $024D1C
	rts	; $024D1E
sub_024D20:
	swap	d1	; $024D20
	move.w	d0,d3	; $024D22
	move.w	d2,d4	; $024D24
	move.w	(SSTAGE_SCALAR_RESULT_0).w,d1	; $024D26
	muls.w	d1,d3	; $024D2A
	muls.w	d1,d4	; $024D2C
	move.w	($FFFFE408).w,d1	; $024D2E
	muls.w	d1,d0	; $024D32
	muls.w	d1,d2	; $024D34
	sub.l	d4,d0	; $024D36
	add.l	d0,d0	; $024D38
	add.l	d0,d0	; $024D3A
	swap	d0	; $024D3C
	add.l	d3,d2	; $024D3E
	add.l	d2,d2	; $024D40
	add.l	d2,d2	; $024D42
	swap	d2	; $024D44
	swap	d1	; $024D46
	rts	; $024D48
GetScalars:
	add.w	d0,d0	; $024D4A
	andi.w	#$1FE,d0	; $024D4C
	move.w	ScalarTable(pc,d0.w),(a1)+	; $024D50
	addi.w	#$80,d0	; $024D54
	andi.w	#$1FE,d0	; $024D58
	move.w	ScalarTable(pc,d0.w),(a1)+	; $024D5C
	rts	; $024D60
ScalarTable:
	binclude "General/Special Stage/Scalars_024D62.bin"	; whole_file_exact_match
Map_SphereTest:
	dc.b $00,$20,$00,$28,$00,$30,$00,$38,$00,$40,$00,$48,$00,$50,$00,$58	; $024F62 data
	dc.b $00,$60,$00,$68,$00,$70,$00,$78,$00,$80,$00,$88,$00,$90,$00,$98	; $024F72 data
word_024F82:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $024F82 data
word_024F8A:
	dc.b $00,$01,$F0,$0F,$00,$10,$FF,$F0	; $024F8A data
word_024F92:
	dc.b $00,$01,$F0,$0F,$00,$20,$FF,$F0	; $024F92 data
word_024F9A:
	dc.b $00,$01,$F0,$0F,$00,$30,$FF,$F0	; $024F9A data
word_024FA2:
	dc.b $00,$01,$F0,$0F,$00,$40,$FF,$F0	; $024FA2 data
word_024FAA:
	dc.b $00,$01,$F0,$0F,$00,$50,$FF,$F0	; $024FAA data
word_024FB2:
	dc.b $00,$01,$F0,$0F,$00,$60,$FF,$F0	; $024FB2 data
word_024FBA:
	dc.b $00,$01,$F0,$0F,$00,$70,$FF,$F0	; $024FBA data
word_024FC2:
	dc.b $00,$01,$F8,$05,$00,$80,$FF,$F8	; $024FC2 data
word_024FCA:
	dc.b $00,$01,$F8,$05,$00,$84,$FF,$F8	; $024FCA data
word_024FD2:
	dc.b $00,$01,$F8,$05,$00,$88,$FF,$F8	; $024FD2 data
word_024FDA:
	dc.b $00,$01,$F8,$05,$00,$8C,$FF,$F8	; $024FDA data
word_024FE2:
	dc.b $00,$01,$F8,$05,$00,$90,$FF,$F8	; $024FE2 data
word_024FEA:
	dc.b $00,$01,$F8,$05,$00,$94,$FF,$F8	; $024FEA data
word_024FF2:
	dc.b $00,$01,$F8,$05,$00,$98,$FF,$F8	; $024FF2 data
word_024FFA:
	dc.b $00,$01,$F8,$05,$00,$9C,$FF,$F8	; $024FFA data
Obj_TwistedRamp:
	lea	(PLAYER_1).w,a1	; $025002
	bsr.s	sub_025034	; $025006
	lea	(PLAYER_2).w,a1	; $025008
	bsr.s	sub_025034	; $02500C
	move.w	$10(a0),d0	; $02500E
	andi.w	#$FF80,d0	; $025012
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $025016
	cmpi.w	#$280,d0	; $02501A
	bhi.s	loc_025022	; $02501E
	rts	; $025020
loc_025022:
	move.w	$48(a0),d0	; $025022
	beq.s	loc_02502E	; $025026
	movea.w	d0,a2	; $025028
	bclr	#$7,(a2)	; $02502A
loc_02502E:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02502E
sub_025034:
	btst	#$1,$2A(a1)	; $025034
	bne.w	locret_0250BA	; $02503A
	move.w	$10(a1),d0	; $02503E
	addi.w	#$10,d0	; $025042
	sub.w	$10(a0),d0	; $025046
	bcs.s	locret_0250BA	; $02504A
	cmpi.w	#$20,d0	; $02504C
	bge.s	locret_0250BA	; $025050
	move.w	$14(a1),d0	; $025052
	sub.w	$14(a0),d0	; $025056
	cmpi.w	#$FFEC,d0	; $02505A
	blt.s	locret_0250BA	; $02505E
	cmpi.w	#$20,d0	; $025060
	bgt.s	locret_0250BA	; $025064
	cmpi.w	#$400,$18(a1)	; $025066
	blt.s	locret_0250BA	; $02506C
	tst.b	$2E(a1)	; $02506E
	bne.s	locret_0250BA	; $025072
	move.w	#$F900,$1A(a1)	; $025074
	addi.w	#$400,$18(a1)	; $02507A
	bset	#$1,$2A(a1)	; $025080
	move.b	#$2,$5(a1)	; $025086
	move.w	#$1,$1C(a1)	; $02508C
	move.b	#$1,$27(a1)	; $025092
	move.b	#$0,$20(a1)	; $025098
	move.b	#$0,$30(a1)	; $02509E
	move.b	#$4,$31(a1)	; $0250A4
	btst	#$0,$2A(a1)	; $0250AA
	beq.s	locret_0250BA	; $0250B0
	neg.b	$27(a1)	; $0250B2
	neg.w	$1C(a1)	; $0250B6
locret_0250BA:
	rts	; $0250BA
byte_0250BC:
	dc.b $20,$08,$00,$00,$20,$08,$01,$00	; $0250BC data
Obj_LBZMovingPlatform:
	move.l	#$255C0,$C(a0)	; $0250C4
	move.w	#$43C3,$A(a0)	; $0250CC
	move.b	#$4,$4(a0)	; $0250D2
	move.w	#$180,$8(a0)	; $0250D8
	moveq	#$0,d0	; $0250DE
	move.b	$2C(a0),d0	; $0250E0
	bpl.s	loc_0250F6	; $0250E4
	andi.w	#$7F,d0	; $0250E6
	lsl.w	#4,d0	; $0250EA
	move.w	d0,$38(a0)	; $0250EC
	moveq	#$17,d0	; $0250F0
	move.b	d0,$2C(a0)	; $0250F2
loc_0250F6:
	lsr.w	#2,d0	; $0250F6
	andi.w	#$1C,d0	; $0250F8
	lea	byte_0250BC(pc,d0.w),a2	; $0250FC
	move.b	(a2)+,$7(a0)	; $025100
	move.b	(a2)+,$6(a0)	; $025104
	move.b	(a2)+,$22(a0)	; $025108
	move.w	$10(a0),$30(a0)	; $02510C
	move.w	$10(a0),$32(a0)	; $025112
	move.w	$14(a0),$34(a0)	; $025118
	move.b	$2A(a0),$2E(a0)	; $02511E
	move.w	#$280,$42(a0)	; $025124
	move.w	$10(a0),$44(a0)	; $02512A
	moveq	#$0,d0	; $025130
	move.b	$2C(a0),d0	; $025132
	andi.w	#$F,d0	; $025136
	subq.w	#8,d0	; $02513A
	bcs.s	loc_025166	; $02513C
	cmpi.w	#$4,d0	; $02513E
	bcc.s	loc_02515A	; $025142
	lsl.w	#2,d0	; $025144
	lea	($FFFFFE9A).w,a2	; $025146
	lea	$0(a2,d0.w),a2	; $02514A
	tst.w	(a2)	; $02514E
	bpl.s	loc_025166	; $025150
	bchg	#$0,$2E(a0)	; $025152
	bra.s	loc_025166	; $025158
loc_02515A:
	move.w	#$380,$42(a0)	; $02515A
	addi.w	#$100,$44(a0)	; $025160
loc_025166:
	move.b	$2C(a0),d0	; $025166
	andi.b	#$F,d0	; $02516A
	add.b	d0,d0	; $02516E
	move.b	d0,$2C(a0)	; $025170
	move.l	#loc_02517A,(a0)	; $025174
loc_02517A:
	move.w	$10(a0),-(a7)	; $02517A
	moveq	#$0,d0	; $02517E
	move.b	$2C(a0),d0	; $025180
	move.w	LBZMovingPlatformIndex(pc,d0.w),d1	; $025184
	jsr	LBZMovingPlatformIndex(pc,d1.w)	; $025188
	move.w	(a7)+,d4	; $02518C
	tst.b	$4(a0)	; $02518E
	bpl.s	loc_0251A4	; $025192
	moveq	#$0,d1	; $025194
	move.b	$7(a0),d1	; $025196
	move.w	#$9,d3	; $02519A
	jsr	(SolidObjectTop).l	; $02519E
loc_0251A4:
	move.w	$44(a0),d0	; $0251A4
	andi.w	#$FF80,d0	; $0251A8
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0251AC
	cmp.w	$42(a0),d0	; $0251B0
	bhi.w	loc_0251BE	; $0251B4
	jmp	(Draw_Sprite_01A5CE).l	; $0251B8
loc_0251BE:
	tst.b	$3D(a0)	; $0251BE
	beq.s	loc_0251CE	; $0251C2
	movea.w	$3E(a0),a1	; $0251C4
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $0251C8
loc_0251CE:
	move.w	$48(a0),d0	; $0251CE
	beq.s	loc_0251DA	; $0251D2
	movea.w	d0,a2	; $0251D4
	bclr	#$7,(a2)	; $0251D6
loc_0251DA:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0251DA
LBZMovingPlatformIndex:
	dc.b $00,$38,$00,$70,$00,$7C,$00,$9E,$00,$AA,$00,$CC,$00,$E6,$01,$04	; $0251E0 data
	dc.b $03,$20,$03,$32,$03,$42,$03,$52,$01,$54,$01,$B0,$01,$DA	; $0251F0 data
FloatingPlatformIndex:
	dc.b $00,$1A,$00,$52,$00,$5E,$00,$80,$00,$8C,$00,$AE,$00,$C8,$02,$6E	; $0251FE data
	dc.b $03,$02,$03,$14,$03,$24,$03,$34,$01,$36	; $02520E data
Platform_Stationary:
	move.b	$2A(a0),d0	; $025218
	andi.b	#$18,d0	; $02521C
	bne.s	loc_02522E	; $025220
	tst.b	$3A(a0)	; $025222
	beq.s	loc_02523A	; $025226
	subq.b	#4,$3A(a0)	; $025228
	bra.s	loc_02523A	; $02522C
loc_02522E:
	cmpi.b	#$40,$3A(a0)	; $02522E
	beq.s	loc_02523A	; $025234
	addq.b	#4,$3A(a0)	; $025236
loc_02523A:
	move.b	$3A(a0),d0	; $02523A
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02523E
	asr.w	#6,d0	; $025244
	add.w	$34(a0),d0	; $025246
	move.w	d0,$14(a0)	; $02524A
	rts	; $02524E
Platform_Horizontal64:
	move.w	#$40,d1	; $025250
	moveq	#$0,d0	; $025254
	move.b	($FFFFFE78).w,d0	; $025256
	bra.s	sub_025266	; $02525A
Platform_Horizontal128:
	move.w	#$80,d1	; $02525C
	moveq	#$0,d0	; $025260
	move.b	($FFFFFE8C).w,d0	; $025262
sub_025266:
	btst	#$0,$2A(a0)	; $025266
	beq.s	loc_025272	; $02526C
	neg.w	d0	; $02526E
	add.w	d1,d0	; $025270
loc_025272:
	move.w	$30(a0),d1	; $025272
	add.w	d0,d1	; $025276
	move.w	d1,$10(a0)	; $025278
	rts	; $02527C
Platform_Vertical64:
	move.w	#$40,d1	; $02527E
	moveq	#$0,d0	; $025282
	move.b	($FFFFFE78).w,d0	; $025284
	bra.s	loc_025294	; $025288
Platform_Vertical128:
	move.w	#$80,d1	; $02528A
	moveq	#$0,d0	; $02528E
	move.b	($FFFFFE8C).w,d0	; $025290
loc_025294:
	btst	#$0,$2A(a0)	; $025294
	beq.s	loc_0252A0	; $02529A
	neg.w	d0	; $02529C
	add.w	d1,d0	; $02529E
loc_0252A0:
	move.w	$34(a0),d1	; $0252A0
	sub.w	d0,d1	; $0252A4
	move.w	d1,$14(a0)	; $0252A6
	rts	; $0252AA
Platform_DiagonalUp:
	move.w	#$80,d1	; $0252AC
	moveq	#$0,d0	; $0252B0
	move.b	($FFFFFE8C).w,d0	; $0252B2
	bsr.s	sub_025266	; $0252B6
	move.w	#$40,d1	; $0252B8
	moveq	#$0,d0	; $0252BC
	move.b	($FFFFFE8C).w,d0	; $0252BE
	lsr.b	#1,d0	; $0252C2
	bra.s	loc_025294	; $0252C4
Platform_DiagonalDown:
	move.w	#$80,d1	; $0252C6
	moveq	#$0,d0	; $0252CA
	move.b	($FFFFFE8C).w,d0	; $0252CC
	neg.w	d0	; $0252D0
	add.w	d1,d0	; $0252D2
	bsr.s	sub_025266	; $0252D4
	move.w	#$40,d1	; $0252D6
	moveq	#$0,d0	; $0252DA
	move.b	($FFFFFE8C).w,d0	; $0252DC
	lsr.b	#1,d0	; $0252E0
	bra.s	loc_025294	; $0252E2
Platform_DiagonalLift:
	move.b	$2A(a0),d0	; $0252E4
	andi.b	#$18,d0	; $0252E8
	bne.s	loc_025304	; $0252EC
	move.w	$38(a0),d2	; $0252EE
	move.w	$36(a0),d1	; $0252F2
	beq.s	locret_025332	; $0252F6
	subq.w	#4,d1	; $0252F8
	bcc.s	loc_0252FE	; $0252FA
	moveq	#$0,d1	; $0252FC
loc_0252FE:
	move.w	d1,$36(a0)	; $0252FE
	bra.s	loc_025318	; $025302
loc_025304:
	move.w	$38(a0),d2	; $025304
	move.w	$36(a0),d1	; $025308
	addq.w	#2,d1	; $02530C
	cmp.w	d2,d1	; $02530E
	bcs.s	loc_025314	; $025310
	move.w	d2,d1	; $025312
loc_025314:
	move.w	d1,$36(a0)	; $025314
loc_025318:
	move.w	$32(a0),d0	; $025318
	sub.w	d1,d0	; $02531C
	move.w	d0,$10(a0)	; $02531E
	move.w	d0,$30(a0)	; $025322
	lsr.w	#1,d1	; $025326
	move.w	$34(a0),d0	; $025328
	sub.w	d1,d0	; $02532C
	move.w	d0,$14(a0)	; $02532E
locret_025332:
	rts	; $025332
Platform_Horizontal256:
	move.w	#$7F,d2	; $025334
	tst.b	$3C(a0)	; $025338
	bne.s	loc_02535A	; $02533C
	move.w	$40(a0),d1	; $02533E
	addq.w	#4,d1	; $025342
	move.w	d1,$40(a0)	; $025344
	add.w	d1,$36(a0)	; $025348
	cmp.b	$36(a0),d2	; $02534C
	bhi.s	loc_025374	; $025350
	move.b	#$1,$3C(a0)	; $025352
	bra.s	loc_025374	; $025358
loc_02535A:
	move.w	$40(a0),d1	; $02535A
	subq.w	#4,d1	; $02535E
	move.w	d1,$40(a0)	; $025360
	add.w	d1,$36(a0)	; $025364
	cmp.b	$36(a0),d2	; $025368
	bls.s	loc_025374	; $02536C
	move.b	#$0,$3C(a0)	; $02536E
loc_025374:
	moveq	#$0,d0	; $025374
	move.b	$36(a0),d0	; $025376
	btst	#$0,$2A(a0)	; $02537A
	beq.s	loc_025386	; $025380
	neg.w	d0	; $025382
	add.w	d2,d0	; $025384
loc_025386:
	add.w	$30(a0),d0	; $025386
	move.w	d0,$10(a0)	; $02538A
	rts	; $02538E
Platform_FallingDelayed:
	tst.w	$3A(a0)	; $025390
	bne.s	loc_0253A8	; $025394
	move.b	$2A(a0),d0	; $025396
	andi.b	#$18,d0	; $02539A
	beq.s	locret_0253A6	; $02539E
	move.w	#$1E,$3A(a0)	; $0253A0
locret_0253A6:
	rts	; $0253A6
loc_0253A8:
	subq.w	#1,$3A(a0)	; $0253A8
	bne.s	locret_0253A6	; $0253AC
	move.w	#$20,$3A(a0)	; $0253AE
	addq.b	#2,$2C(a0)	; $0253B4
	rts	; $0253B8
Platform_Falling:
	tst.w	$3A(a0)	; $0253BA
	beq.s	loc_0253E8	; $0253BE
	subq.w	#1,$3A(a0)	; $0253C0
	bne.s	loc_0253E8	; $0253C4
	bclr	#$3,$2A(a0)	; $0253C6
	beq.s	loc_0253D4	; $0253CC
	lea	(PLAYER_1).w,a1	; $0253CE
	bsr.s	sub_02541C	; $0253D2
loc_0253D4:
	bclr	#$4,$2A(a0)	; $0253D4
	beq.s	loc_0253E2	; $0253DA
	lea	(PLAYER_2).w,a1	; $0253DC
	bsr.s	sub_02541C	; $0253E0
loc_0253E2:
	move.l	#Obj_FallingPlatformIntangible,(a0)	; $0253E2
loc_0253E8:
	move.l	$14(a0),d3	; $0253E8
	move.w	$1A(a0),d0	; $0253EC
	ext.l	d0	; $0253F0
	asl.l	#8,d0	; $0253F2
	add.l	d0,d3	; $0253F4
	move.l	d3,$14(a0)	; $0253F6
	addi.w	#$38,$1A(a0)	; $0253FA
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $025400
	addi.w	#$120,d0	; $025404
	cmp.w	$14(a0),d0	; $025408
	bcc.s	locret_02541A	; $02540C
	move.w	#$7F00,$10(a0)	; $02540E
	move.w	#$7F00,$44(a0)	; $025414
locret_02541A:
	rts	; $02541A
sub_02541C:
	bset	#$1,$2A(a1)	; $02541C
	bclr	#$3,$2A(a1)	; $025422
	move.b	#$2,$5(a1)	; $025428
	move.w	$1A(a0),$1A(a1)	; $02542E
	rts	; $025434
Obj_FallingPlatformIntangible:
	move.l	$14(a0),d3	; $025436
	move.w	$1A(a0),d0	; $02543A
	ext.l	d0	; $02543E
	asl.l	#8,d0	; $025440
	add.l	d0,d3	; $025442
	move.l	d3,$14(a0)	; $025444
	addi.w	#$38,$1A(a0)	; $025448
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $02544E
	addi.w	#$120,d0	; $025452
	cmp.w	$14(a0),d0	; $025456
	bcc.s	loc_025468	; $02545A
	move.w	#$7F00,$10(a0)	; $02545C
	move.w	#$7F00,$44(a0)	; $025462
loc_025468:
	bra.w	loc_0251A4	; $025468
Platform_Rising:
	tst.b	$3C(a0)	; $02546C
	bne.s	loc_02548A	; $025470
	move.b	$2A(a0),d0	; $025472
	andi.b	#$18,d0	; $025476
	beq.s	locret_025488	; $02547A
	move.b	#$1,$3C(a0)	; $02547C
	move.b	#$C,$1E(a0)	; $025482
locret_025488:
	rts	; $025488
loc_02548A:
	jsr	(MoveSprite2_01A5A4).l	; $02548A
	moveq	#$8,d1	; $025490
	move.w	$34(a0),d0	; $025492
	subi.w	#$80,d0	; $025496
	cmp.w	$14(a0),d0	; $02549A
	bcc.s	loc_0254A6	; $02549E
	neg.w	d1	; $0254A0
	add.w	d1,$1A(a0)	; $0254A2
loc_0254A6:
	jsr	(ObjCheckCeilingDist).l	; $0254A6
	tst.w	d1	; $0254AC
	bpl.s	loc_0254BE	; $0254AE
	sub.w	d1,$14(a0)	; $0254B0
	clr.b	$3C(a0)	; $0254B4
	clr.w	$1A(a0)	; $0254B8
	rts	; $0254BC
loc_0254BE:
	btst	#$3,$2A(a0)	; $0254BE
	beq.s	loc_0254DE	; $0254C4
	move.l	a0,-(a7)	; $0254C6
	lea	(PLAYER_1).w,a0	; $0254C8
	jsr	(sub_0108D0).l	; $0254CC
	tst.w	d1	; $0254D2
	bpl.s	loc_0254DC	; $0254D4
	jsr	(Kill_Character).l	; $0254D6
loc_0254DC:
	movea.l	(a7)+,a0	; $0254DC
loc_0254DE:
	btst	#$4,$2A(a0)	; $0254DE
	beq.s	locret_0254FE	; $0254E4
	move.l	a0,-(a7)	; $0254E6
	lea	(PLAYER_2).w,a0	; $0254E8
	jsr	(sub_0108D0).l	; $0254EC
	tst.w	d1	; $0254F2
	bpl.s	loc_0254FC	; $0254F4
	jsr	(Kill_Character).l	; $0254F6
loc_0254FC:
	movea.l	(a7)+,a0	; $0254FC
locret_0254FE:
	rts	; $0254FE
Platform_Square32:
	move.w	#$10,d1	; $025500
	moveq	#$0,d0	; $025504
	move.b	($FFFFFE98).w,d0	; $025506
	lsr.w	#1,d0	; $02550A
	move.w	($FFFFFE9A).w,d3	; $02550C
	bra.s	loc_025540	; $025510
Platform_Square96:
	move.w	#$30,d1	; $025512
	moveq	#$0,d0	; $025516
	move.b	($FFFFFE9C).w,d0	; $025518
	move.w	($FFFFFE9E).w,d3	; $02551C
	bra.s	loc_025540	; $025520
Platform_Square160:
	move.w	#$50,d1	; $025522
	moveq	#$0,d0	; $025526
	move.b	($FFFFFEA0).w,d0	; $025528
	move.w	($FFFFFEA2).w,d3	; $02552C
	bra.s	loc_025540	; $025530
Platform_Square224:
	move.w	#$70,d1	; $025532
	moveq	#$0,d0	; $025536
	move.b	($FFFFFEA4).w,d0	; $025538
	move.w	($FFFFFEA6).w,d3	; $02553C
loc_025540:
	tst.w	d3	; $025540
	bne.s	loc_02554E	; $025542
	addq.b	#1,$2E(a0)	; $025544
	andi.b	#$3,$2E(a0)	; $025548
loc_02554E:
	move.b	$2E(a0),d2	; $02554E
	andi.b	#$3,d2	; $025552
	bne.s	loc_02556E	; $025556
	sub.w	d1,d0	; $025558
	add.w	$30(a0),d0	; $02555A
	move.w	d0,$10(a0)	; $02555E
	neg.w	d1	; $025562
	add.w	$34(a0),d1	; $025564
	move.w	d1,$14(a0)	; $025568
	rts	; $02556C
loc_02556E:
	subq.b	#1,d2	; $02556E
	bne.s	loc_02558C	; $025570
	subq.w	#1,d1	; $025572
	sub.w	d1,d0	; $025574
	neg.w	d0	; $025576
	add.w	$34(a0),d0	; $025578
	move.w	d0,$14(a0)	; $02557C
	addq.w	#1,d1	; $025580
	add.w	$30(a0),d1	; $025582
	move.w	d1,$10(a0)	; $025586
	rts	; $02558A
loc_02558C:
	subq.b	#1,d2	; $02558C
	bne.s	loc_0255AA	; $02558E
	subq.w	#1,d1	; $025590
	sub.w	d1,d0	; $025592
	neg.w	d0	; $025594
	add.w	$30(a0),d0	; $025596
	move.w	d0,$10(a0)	; $02559A
	addq.w	#1,d1	; $02559E
	add.w	$34(a0),d1	; $0255A0
	move.w	d1,$14(a0)	; $0255A4
	rts	; $0255A8
loc_0255AA:
	sub.w	d1,d0	; $0255AA
	add.w	$34(a0),d0	; $0255AC
	move.w	d0,$14(a0)	; $0255B0
	neg.w	d1	; $0255B4
	add.w	$30(a0),d1	; $0255B6
	move.w	d1,$10(a0)	; $0255BA
	rts	; $0255BE
Map_LBZMovingPlatform:
	dc.b $00,$06,$00,$14,$00,$22	; $0255C0 data
word_0255C6:
	dc.b $00,$02,$F8,$0D,$00,$00,$FF,$E0,$F8,$0D,$08,$00,$00,$00	; $0255C6 data
word_0255D4:
	dc.b $00,$02,$F8,$0D,$00,$08,$FF,$E0,$F8,$0D,$08,$00,$00,$00	; $0255D4 data
word_0255E2:
	dc.b $00,$02,$04,$0C,$00,$00,$FF,$E0,$04,$0C,$08,$00,$00,$00	; $0255E2 data
Obj_LBZUnusedBarPlatform:
	jsr	(Create_New_Sprite3_01B458).l	; $0255F0
	bne.w	loc_025646	; $0255F6
	move.w	$10(a0),$10(a1)	; $0255FA
	move.w	$14(a0),$14(a1)	; $025600
	move.b	$2A(a0),$2A(a1)	; $025606
	move.l	#$25772,$C(a1)	; $02560C
	move.w	#$42EA,$A(a1)	; $025614
	move.b	#$4,$4(a1)	; $02561A
	move.w	#$180,$8(a1)	; $025620
	move.b	#$20,$7(a1)	; $025626
	move.b	#$10,$6(a1)	; $02562C
	move.w	a0,$3E(a1)	; $025632
	move.l	#loc_02564A,(a1)	; $025636
	move.w	a1,$3E(a0)	; $02563C
	move.b	#$1,$3D(a0)	; $025640
loc_025646:
	bra.w	Obj_LBZMovingPlatform	; $025646
loc_02564A:
	move.w	$10(a0),d4	; $02564A
	movea.w	$3E(a0),a1	; $02564E
	move.w	$10(a1),$10(a0)	; $025652
	move.w	$14(a1),$14(a0)	; $025658
	sub.w	$10(a1),d4	; $02565E
	bsr.s	sub_02566A	; $025662
	jmp	(Draw_Sprite_01A5CE).l	; $025664
sub_02566A:
	lea	$33(a0),a2	; $02566A
	lea	(PLAYER_2).w,a1	; $02566E
	move.w	(CTRL_2_HELD).w,d0	; $025672
	bsr.s	sub_025682	; $025676
	lea	(PLAYER_1).w,a1	; $025678
	subq.w	#1,a2	; $02567C
	move.w	(CTRL_1_HELD).w,d0	; $02567E
sub_025682:
	tst.b	(a2)	; $025682
	beq.w	loc_0256FE	; $025684
	tst.b	$4(a1)	; $025688
	bpl.s	loc_0256DE	; $02568C
	cmpi.b	#$4,$5(a1)	; $02568E
	bcc.s	loc_0256DE	; $025694
	andi.b	#$70,d0	; $025696
	beq.w	loc_0256EC	; $02569A
	clr.b	$2E(a1)	; $02569E
	clr.b	(a2)	; $0256A2
	move.b	#$12,$2(a2)	; $0256A4
	andi.w	#$F00,d0	; $0256AA
	beq.w	loc_0256B8	; $0256AE
	move.b	#$3C,$2(a2)	; $0256B2
loc_0256B8:
	btst	#$A,d0	; $0256B8
	beq.s	loc_0256C4	; $0256BC
	move.w	#$FE00,$18(a1)	; $0256BE
loc_0256C4:
	btst	#$B,d0	; $0256C4
	beq.s	loc_0256D0	; $0256C8
	move.w	#$200,$18(a1)	; $0256CA
loc_0256D0:
	move.w	#$FC80,$1A(a1)	; $0256D0
	bset	#$1,$2A(a1)	; $0256D6
	rts	; $0256DC
loc_0256DE:
	clr.b	$2E(a1)	; $0256DE
	clr.b	(a2)	; $0256E2
	move.b	#$3C,$2(a2)	; $0256E4
	rts	; $0256EA
loc_0256EC:
	sub.w	d4,$10(a1)	; $0256EC
	move.w	$14(a0),$14(a1)	; $0256F0
	addi.w	#$24,$14(a1)	; $0256F6
	rts	; $0256FC
loc_0256FE:
	tst.b	$2(a2)	; $0256FE
	beq.s	loc_02570C	; $025702
	subq.b	#1,$2(a2)	; $025704
	bne.w	locret_025770	; $025708
loc_02570C:
	move.w	$10(a1),d0	; $02570C
	sub.w	$10(a0),d0	; $025710
	addi.w	#$1C,d0	; $025714
	cmpi.w	#$38,d0	; $025718
	bcc.w	locret_025770	; $02571C
	move.w	$14(a1),d1	; $025720
	sub.w	$14(a0),d1	; $025724
	subi.w	#$18,d1	; $025728
	cmpi.w	#$18,d1	; $02572C
	bcc.w	locret_025770	; $025730
	tst.b	$2E(a1)	; $025734
	bne.s	locret_025770	; $025738
	cmpi.b	#$4,$5(a1)	; $02573A
	bcc.s	locret_025770	; $025740
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $025742
	bne.s	locret_025770	; $025746
	clr.w	$18(a1)	; $025748
	clr.w	$1A(a1)	; $02574C
	clr.w	$1C(a1)	; $025750
	move.w	$14(a0),$14(a1)	; $025754
	addi.w	#$24,$14(a1)	; $02575A
	move.b	#$14,$20(a1)	; $025760
	move.b	#$1,$2E(a1)	; $025766
	move.b	#$1,(a2)	; $02576C
locret_025770:
	rts	; $025770
Map_LBZUnusedBarPlatform:
	dc.b $00,$02	; $025772 data
word_025774:
	dc.b $00,$02,$08,$0C,$00,$00,$FF,$E0,$08,$0C,$08,$00,$00,$00	; $025774 data
byte_025782:
	dc.b $20,$20,$00,$00,$18,$0C,$00,$00,$20,$14,$00,$00	; $025782 data
Obj_FloatingPlatform:
	cmpi.w	#$0,(CURRENT_ZONE).w	; $02578E
	bne.s	loc_0257A4	; $025794
	move.l	#$2592A,$C(a0)	; $025796
	move.w	#$43F7,$A(a0)	; $02579E
loc_0257A4:
	cmpi.w	#$1,(CURRENT_ZONE).w	; $0257A4
	bne.s	loc_0257BA	; $0257AA
	move.l	#$2592A,$C(a0)	; $0257AC
	move.w	#$4440,$A(a0)	; $0257B4
loc_0257BA:
	cmpi.b	#$1,(CURRENT_ZONE).w	; $0257BA
	bne.s	loc_0257D0	; $0257C0
	move.l	#$25910,$C(a0)	; $0257C2
	move.w	#$441D,$A(a0)	; $0257CA
loc_0257D0:
	cmpi.b	#$2,(CURRENT_ZONE).w	; $0257D0
	bne.s	loc_0257E6	; $0257D6
	move.l	#$258DC,$C(a0)	; $0257D8
	move.w	#$4001,$A(a0)	; $0257E0
loc_0257E6:
	move.b	#$4,$4(a0)	; $0257E6
	move.w	#$180,$8(a0)	; $0257EC
	moveq	#$0,d0	; $0257F2
	move.b	$2C(a0),d0	; $0257F4
	lsr.w	#2,d0	; $0257F8
	andi.w	#$1C,d0	; $0257FA
	lea	byte_025782(pc,d0.w),a2	; $0257FE
	move.b	(a2)+,$7(a0)	; $025802
	move.b	(a2)+,$6(a0)	; $025806
	move.b	(a2)+,$22(a0)	; $02580A
	move.w	$10(a0),$30(a0)	; $02580E
	move.w	$10(a0),$32(a0)	; $025814
	move.w	$14(a0),$34(a0)	; $02581A
	move.b	$2A(a0),$2E(a0)	; $025820
	move.w	#$280,$42(a0)	; $025826
	move.w	$10(a0),$44(a0)	; $02582C
	moveq	#$0,d0	; $025832
	move.b	$2C(a0),d0	; $025834
	andi.w	#$F,d0	; $025838
	subq.w	#8,d0	; $02583C
	bcs.s	loc_025868	; $02583E
	cmpi.w	#$4,d0	; $025840
	bcc.s	loc_02585C	; $025844
	lsl.w	#2,d0	; $025846
	lea	($FFFFFE9A).w,a2	; $025848
	lea	$0(a2,d0.w),a2	; $02584C
	tst.w	(a2)	; $025850
	bpl.s	loc_025868	; $025852
	bchg	#$0,$2E(a0)	; $025854
	bra.s	loc_025868	; $02585A
loc_02585C:
	move.w	#$380,$42(a0)	; $02585C
	addi.w	#$100,$44(a0)	; $025862
loc_025868:
	move.b	$2C(a0),d0	; $025868
	andi.b	#$F,d0	; $02586C
	add.b	d0,d0	; $025870
	move.b	d0,$2C(a0)	; $025872
	move.l	#loc_02587C,(a0)	; $025876
loc_02587C:
	move.w	$10(a0),-(a7)	; $02587C
	moveq	#$0,d0	; $025880
	move.b	$2C(a0),d0	; $025882
	lea	(FloatingPlatformIndex).l,a1	; $025886
	move.w	$0(a1,d0.w),d1	; $02588C
	jsr	$0(a1,d1.w)	; $025890
	move.w	(a7)+,d4	; $025894
	tst.b	$4(a0)	; $025896
	bpl.s	loc_0258B0	; $02589A
	moveq	#$0,d1	; $02589C
	move.b	$7(a0),d1	; $02589E
	moveq	#$0,d3	; $0258A2
	move.b	$6(a0),d3	; $0258A4
	addq.w	#1,d3	; $0258A8
	jsr	(SolidObjectTop).l	; $0258AA
loc_0258B0:
	move.w	$44(a0),d0	; $0258B0
	andi.w	#$FF80,d0	; $0258B4
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0258B8
	cmp.w	$42(a0),d0	; $0258BC
	bhi.w	loc_0258CA	; $0258C0
	jmp	(Draw_Sprite_01A5CE).l	; $0258C4
loc_0258CA:
	move.w	$48(a0),d0	; $0258CA
	beq.s	loc_0258D6	; $0258CE
	movea.w	d0,a2	; $0258D0
	bclr	#$7,(a2)	; $0258D2
loc_0258D6:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0258D6
Map_MGZFloatingPlatform:
	dc.b $00,$02	; $0258DC data
word_0258DE:
	dc.b $00,$08,$DC,$0D,$00,$00,$FF,$E0,$DC,$0D,$00,$00,$00,$00,$EC,$0D	; $0258DE data
	dc.b $00,$08,$FF,$E0,$EC,$0D,$08,$08,$00,$00,$FC,$0D,$00,$08,$FF,$E0	; $0258EE data
	dc.b $FC,$0D,$08,$08,$00,$00,$0C,$0D,$00,$10,$FF,$E0,$0C,$0D,$08,$10	; $0258FE data
	dc.b $00,$00	; $02590E data
Map_HCZFloatingPlatform:
	dc.b $00,$04,$00,$12	; $025910 data
word_025914:
	dc.b $00,$02,$F4,$0A,$00,$00,$FF,$E8,$F4,$0A,$08,$00,$00,$00	; $025914 data
word_025922:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $025922 data
Map_AIZFloatingPlatform:
	dc.b $00,$02	; $02592A data
word_02592C:
	dc.b $00,$04,$E6,$0E,$00,$00,$FF,$E0,$E6,$0E,$08,$00,$00,$00,$FE,$0D	; $02592C data
	dc.b $00,$0C,$FF,$E0,$FE,$0D,$00,$0C,$00,$00	; $02593C data
Obj_HCZSnakeBlocks:
	move.l	#$25910,$C(a0)	; $025946
	move.w	#$28,$A(a0)	; $02594E
	move.b	#$4,$4(a0)	; $025954
	move.w	#$180,$8(a0)	; $02595A
	move.b	#$10,$7(a0)	; $025960
	move.b	#$10,$6(a0)	; $025966
	move.b	#$1,$22(a0)	; $02596C
	move.w	$10(a0),$30(a0)	; $025972
	move.w	$14(a0),$34(a0)	; $025978
	move.b	$2A(a0),$2E(a0)	; $02597E
	moveq	#$1,d0	; $025984
	move.b	$2C(a0),d1	; $025986
	bpl.s	loc_02598E	; $02598A
	neg.w	d0	; $02598C
loc_02598E:
	move.b	d0,$40(a0)	; $02598E
	andi.b	#$7F,d1	; $025992
	move.b	d1,$26(a0)	; $025996
	move.w	#$280,$42(a0)	; $02599A
	move.w	$10(a0),$44(a0)	; $0259A0
	move.l	#loc_0259AC,(a0)	; $0259A6
loc_0259AC:
	bsr.s	sub_0259F8	; $0259AC
	moveq	#$0,d1	; $0259AE
	move.b	$7(a0),d1	; $0259B0
	addi.w	#$B,d1	; $0259B4
	moveq	#$0,d2	; $0259B8
	move.b	$6(a0),d2	; $0259BA
	move.w	d2,d3	; $0259BE
	addq.w	#1,d3	; $0259C0
	move.w	$10(a0),d4	; $0259C2
	jsr	(SolidObjectFull).l	; $0259C6
	move.w	$44(a0),d0	; $0259CC
	andi.w	#$FF80,d0	; $0259D0
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0259D4
	cmp.w	$42(a0),d0	; $0259D8
	bhi.w	loc_0259E6	; $0259DC
	jmp	(Draw_Sprite_01A5CE).l	; $0259E0
loc_0259E6:
	move.w	$48(a0),d0	; $0259E6
	beq.s	loc_0259F2	; $0259EA
	movea.w	d0,a2	; $0259EC
	bclr	#$7,(a2)	; $0259EE
loc_0259F2:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0259F2
sub_0259F8:
	move.b	$40(a0),d0	; $0259F8
	bpl.s	loc_025A22	; $0259FC
	add.b	d0,$26(a0)	; $0259FE
	bcs.s	loc_025A0E	; $025A02
	subq.b	#1,$2E(a0)	; $025A04
	andi.b	#$3,$2E(a0)	; $025A08
loc_025A0E:
	move.w	#$40,d2	; $025A0E
	move.b	$26(a0),d0	; $025A12
	cmpi.b	#$80,d0	; $025A16
	bcc.s	loc_025A44	; $025A1A
	move.b	#$80,d0	; $025A1C
	bra.s	loc_025A44	; $025A20
loc_025A22:
	add.b	d0,$26(a0)	; $025A22
	bne.s	loc_025A32	; $025A26
	addq.b	#1,$2E(a0)	; $025A28
	andi.b	#$3,$2E(a0)	; $025A2C
loc_025A32:
	move.w	#$40,d2	; $025A32
	move.b	$26(a0),d0	; $025A36
	cmpi.b	#$80,d0	; $025A3A
	bcc.s	loc_025A44	; $025A3E
	move.b	#$80,d0	; $025A40
loc_025A44:
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $025A44
	asr.w	#2,d1	; $025A4A
	move.b	$2E(a0),d3	; $025A4C
	andi.b	#$3,d3	; $025A50
	bne.s	loc_025A6A	; $025A54
	add.w	$30(a0),d1	; $025A56
	move.w	d1,$10(a0)	; $025A5A
	neg.w	d2	; $025A5E
	add.w	$34(a0),d2	; $025A60
	move.w	d2,$14(a0)	; $025A64
	rts	; $025A68
loc_025A6A:
	subq.b	#1,d3	; $025A6A
	bne.s	loc_025A80	; $025A6C
	add.w	$34(a0),d1	; $025A6E
	move.w	d1,$14(a0)	; $025A72
	add.w	$30(a0),d2	; $025A76
	move.w	d2,$10(a0)	; $025A7A
	rts	; $025A7E
loc_025A80:
	subq.b	#1,d3	; $025A80
	bne.s	loc_025A98	; $025A82
	neg.w	d1	; $025A84
	add.w	$30(a0),d1	; $025A86
	move.w	d1,$10(a0)	; $025A8A
	add.w	$34(a0),d2	; $025A8E
	move.w	d2,$14(a0)	; $025A92
	rts	; $025A96
loc_025A98:
	neg.w	d1	; $025A98
	add.w	$34(a0),d1	; $025A9A
	move.w	d1,$14(a0)	; $025A9E
	neg.w	d2	; $025AA2
	add.w	$30(a0),d2	; $025AA4
	move.w	d2,$10(a0)	; $025AA8
	rts	; $025AAC
byte_025AAE:
	dc.b $10,$18,$20,$38,$40,$68	; $025AAE data
Obj_LBZUnusedElevator:
	move.l	#$25C7C,$C(a0)	; $025AB4
	move.w	#$43C3,$A(a0)	; $025ABC
	move.b	#$4,$4(a0)	; $025AC2
	move.w	#$200,$8(a0)	; $025AC8
	move.b	#$30,$7(a0)	; $025ACE
	move.b	#$8,$6(a0)	; $025AD4
	move.w	$14(a0),$32(a0)	; $025ADA
	move.w	#$8000,$16(a0)	; $025AE0
	moveq	#$0,d0	; $025AE6
	move.b	$2C(a0),d0	; $025AE8
	lsr.w	#4,d0	; $025AEC
	andi.w	#$F,d0	; $025AEE
	move.b	byte_025AAE(pc,d0.w),d0	; $025AF2
	lsl.w	#3,d0	; $025AF6
	move.w	d0,$38(a0)	; $025AF8
	sub.w	d0,$14(a0)	; $025AFC
	btst	#$0,$2A(a0)	; $025B00
	beq.s	loc_025B14	; $025B06
	add.w	d0,d0	; $025B08
	add.w	d0,$14(a0)	; $025B0A
	move.b	#$1,$34(a0)	; $025B0E
loc_025B14:
	move.l	#loc_025B1A,(a0)	; $025B14
loc_025B1A:
	move.w	$36(a0),d0	; $025B1A
	move.w	off_025B50(pc,d0.w),d1	; $025B1E
	jsr	off_025B50(pc,d1.w)	; $025B22
	tst.b	$4(a0)	; $025B26
	bpl.s	loc_025B4A	; $025B2A
	moveq	#$0,d1	; $025B2C
	move.b	$7(a0),d1	; $025B2E
	addi.w	#$B,d1	; $025B32
	moveq	#$0,d2	; $025B36
	move.b	$6(a0),d2	; $025B38
	move.w	d2,d3	; $025B3C
	addq.w	#1,d3	; $025B3E
	move.w	$10(a0),d4	; $025B40
	jsr	(SolidObjectFull).l	; $025B44
loc_025B4A:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $025B4A
off_025B50:
	dc.w loc_025B58-off_025B50	; $025B50
	dc.w loc_025B76-off_025B50	; $025B52
	dc.w loc_025BA2-off_025B50	; $025B54
	dc.w loc_025BC0-off_025B50	; $025B56
loc_025B58:
	move.b	$2C(a0),d0	; $025B58
	andi.w	#$F,d0	; $025B5C
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $025B60
	tst.b	$0(a3,d0.w)	; $025B64
	beq.s	locret_025B74	; $025B68
	move.w	#$8000,$16(a0)	; $025B6A
	addq.w	#2,$36(a0)	; $025B70
locret_025B74:
	rts	; $025B74
loc_025B76:
	bsr.w	sub_025BEC	; $025B76
	tst.w	$1A(a0)	; $025B7A
	bne.s	locret_025BA0	; $025B7E
	addq.w	#2,$36(a0)	; $025B80
	move.w	d0,$14(a0)	; $025B84
	move.w	$38(a0),d0	; $025B88
	sub.w	d0,$14(a0)	; $025B8C
	btst	#$0,$2A(a0)	; $025B90
	bne.s	locret_025BA0	; $025B96
	add.w	d0,d0	; $025B98
	add.w	d0,$14(a0)	; $025B9A
	rts	; $025B9E
locret_025BA0:
	rts	; $025BA0
loc_025BA2:
	move.b	$2C(a0),d0	; $025BA2
	andi.w	#$F,d0	; $025BA6
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $025BAA
	tst.b	$0(a3,d0.w)	; $025BAE
	bne.s	locret_025BBE	; $025BB2
	move.w	#$8000,$16(a0)	; $025BB4
	addq.w	#2,$36(a0)	; $025BBA
locret_025BBE:
	rts	; $025BBE
loc_025BC0:
	bsr.w	sub_025BEC	; $025BC0
	tst.w	$1A(a0)	; $025BC4
	bne.s	locret_025BEA	; $025BC8
	clr.w	$36(a0)	; $025BCA
	move.w	d0,$14(a0)	; $025BCE
	move.w	$38(a0),d0	; $025BD2
	sub.w	d0,$14(a0)	; $025BD6
	btst	#$0,$2A(a0)	; $025BDA
	beq.s	locret_025BEA	; $025BE0
	add.w	d0,d0	; $025BE2
	add.w	d0,$14(a0)	; $025BE4
	rts	; $025BE8
locret_025BEA:
	rts	; $025BEA
sub_025BEC:
	move.w	$14(a0),d2	; $025BEC
	moveq	#$8,d1	; $025BF0
	tst.b	$34(a0)	; $025BF2
	bne.s	loc_025C3A	; $025BF6
	add.w	d1,$1A(a0)	; $025BF8
	move.w	$1A(a0),d0	; $025BFC
	ext.l	d0	; $025C00
	lsl.l	#8,d0	; $025C02
	add.l	d0,$14(a0)	; $025C04
	move.w	$32(a0),d0	; $025C08
	cmp.w	$14(a0),d0	; $025C0C
	bhi.s	locret_025C7A	; $025C10
	beq.s	loc_025C2A	; $025C12
	sub.w	d0,d2	; $025C14
	neg.w	d2	; $025C16
	add.w	d0,d2	; $025C18
	move.w	d2,$14(a0)	; $025C1A
	neg.w	$16(a0)	; $025C1E
	move.b	#$1,$34(a0)	; $025C22
	bra.s	locret_025C7A	; $025C28
loc_025C2A:
	neg.w	$16(a0)	; $025C2A
	add.w	d1,$1A(a0)	; $025C2E
	move.b	#$1,$34(a0)	; $025C32
	bra.s	locret_025C7A	; $025C38
loc_025C3A:
	sub.w	d1,$1A(a0)	; $025C3A
	move.w	$1A(a0),d0	; $025C3E
	ext.l	d0	; $025C42
	lsl.l	#8,d0	; $025C44
	add.l	d0,$14(a0)	; $025C46
	move.w	$32(a0),d0	; $025C4A
	cmp.w	$14(a0),d0	; $025C4E
	bcs.s	locret_025C7A	; $025C52
	beq.s	loc_025C6C	; $025C54
	sub.w	d0,d2	; $025C56
	neg.w	d2	; $025C58
	add.w	d0,d2	; $025C5A
	move.w	d2,$14(a0)	; $025C5C
	neg.w	$16(a0)	; $025C60
	move.b	#$0,$34(a0)	; $025C64
	bra.s	locret_025C7A	; $025C6A
loc_025C6C:
	neg.w	$16(a0)	; $025C6C
	sub.w	d1,$1A(a0)	; $025C70
	move.b	#$0,$34(a0)	; $025C74
locret_025C7A:
	rts	; $025C7A
Map_LBZUnusedElevator:
	dc.b $00,$02	; $025C7C data
Frame_2248EC:
	dc.b $00,$06,$F8,$0D,$00,$10,$FF,$D0,$F8,$05,$00,$14,$FF,$F0,$F8,$05	; $025C7E data
	dc.b $00,$14,$00,$00,$F8,$0D,$08,$10,$00,$10,$08,$05,$00,$18,$FF,$F0	; $025C8E data
	dc.b $08,$05,$08,$18,$00,$00	; $025C9E data
Obj_LBZExplodingTrigger:
	move.l	#$25D3A,$C(a0)	; $025CA4
	move.w	#$4433,$A(a0)	; $025CAC
	ori.b	#$4,$4(a0)	; $025CB2
	move.b	#$10,$7(a0)	; $025CB8
	move.b	#$10,$6(a0)	; $025CBE
	move.w	#$280,$8(a0)	; $025CC4
	move.b	#$C6,$28(a0)	; $025CCA
	move.l	#loc_025CD6,(a0)	; $025CD0
loc_025CD6:
	move.b	$29(a0),d0	; $025CD6
	beq.w	loc_025D0C	; $025CDA
	move.b	$2C(a0),d0	; $025CDE
	andi.w	#$F,d0	; $025CE2
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $025CE6
	lea	$0(a3,d0.w),a3	; $025CEA
	moveq	#$0,d3	; $025CEE
	lea	(PLAYER_1).w,a1	; $025CF0
	bclr	#$0,$29(a0)	; $025CF4
	beq.s	loc_025CFE	; $025CFA
	bsr.s	sub_025D12	; $025CFC
loc_025CFE:
	lea	(PLAYER_2).w,a1	; $025CFE
	bclr	#$1,$29(a0)	; $025D02
	beq.s	loc_025D0C	; $025D08
	bsr.s	sub_025D12	; $025D0A
loc_025D0C:
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $025D0C
sub_025D12:
	cmpi.b	#$2,$20(a1)	; $025D12
	bne.s	locret_025D38	; $025D18
	neg.w	$18(a1)	; $025D1A
	neg.w	$1A(a1)	; $025D1E
	bchg	d3,(a3)	; $025D22
	move.l	#Obj_Explosion,(a0)	; $025D24
	move.b	#$2,$5(a0)	; $025D2A
	clr.b	$28(a0)	; $025D30
	clr.b	$29(a0)	; $025D34
locret_025D38:
	rts	; $025D38
	dc.b $00,$02,$00,$01,$F4,$0A,$00,$19,$FF,$F4	; $025D3A data
Obj_MGZDashTrigger:
	move.l	#$25F1A,$C(a0)	; $025D44
	move.w	#$235F,$A(a0)	; $025D4C
	ori.b	#$4,$4(a0)	; $025D52
	move.b	#$10,$7(a0)	; $025D58
	move.b	#$10,$6(a0)	; $025D5E
	move.w	#$280,$8(a0)	; $025D64
	bset	#$6,$4(a0)	; $025D6A
	move.w	#$1,$16(a0)	; $025D70
	lea	$18(a0),a2	; $025D76
	move.w	$10(a0),(a2)+	; $025D7A
	move.w	$14(a0),(a2)+	; $025D7E
	move.w	#$0,(a2)+	; $025D82
	move.l	#loc_025D8C,(a0)	; $025D86
loc_025D8C:
	move.w	#$1B,d1	; $025D8C
	move.w	#$10,d2	; $025D90
	move.w	$10(a0),d4	; $025D94
	lea	(byte_025EFE).l,a2	; $025D98
	jsr	(sub_01CE56).l	; $025D9E
	swap	d6	; $025DA4
	andi.w	#$33,d6	; $025DA6
	beq.s	loc_025E12	; $025DAA
	move.b	d6,d0	; $025DAC
	andi.b	#$11,d0	; $025DAE
	beq.s	loc_025DE0	; $025DB2
	lea	(PLAYER_1).w,a1	; $025DB4
	cmpi.b	#$9,$20(a1)	; $025DB8
	bne.s	loc_025DE0	; $025DBE
	move.w	#$3C,$30(a0)	; $025DC0
	move.b	#$1,$32(a0)	; $025DC6
	move.b	$2A(a1),d0	; $025DCC
	add.b	$2A(a0),d0	; $025DD0
	andi.b	#$1,d0	; $025DD4
	bne.s	loc_025DE0	; $025DD8
	move.b	#$FF,$32(a0)	; $025DDA
loc_025DE0:
	andi.b	#$22,d6	; $025DE0
	beq.s	loc_025E12	; $025DE4
	lea	(PLAYER_2).w,a1	; $025DE6
	cmpi.b	#$9,$20(a1)	; $025DEA
	bne.s	loc_025E12	; $025DF0
	move.w	#$3C,$30(a0)	; $025DF2
	move.b	#$1,$32(a0)	; $025DF8
	move.b	$2A(a1),d0	; $025DFE
	add.b	$2A(a0),d0	; $025E02
	andi.b	#$1,d0	; $025E06
	bne.s	loc_025E12	; $025E0A
	move.b	#$FF,$32(a0)	; $025E0C
loc_025E12:
	tst.w	$30(a0)	; $025E12
	beq.s	loc_025E90	; $025E16
	move.b	$2C(a0),d0	; $025E18
	andi.w	#$F,d0	; $025E1C
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $025E20
	lea	$0(a3,d0.w),a3	; $025E24
	subq.w	#1,$30(a0)	; $025E28
	bne.s	loc_025E3A	; $025E2C
	move.b	#$0,(a3)	; $025E2E
	move.b	#$0,$22(a0)	; $025E32
	bra.s	loc_025E90	; $025E38
loc_025E3A:
	move.b	#$1,(a3)	; $025E3A
	move.b	$2A(a0),d6	; $025E3E
	andi.w	#$18,d6	; $025E42
	beq.s	loc_025E62	; $025E46
	move.w	d6,d0	; $025E48
	andi.w	#$8,d0	; $025E4A
	beq.s	loc_025E56	; $025E4E
	lea	(PLAYER_1).w,a1	; $025E50
	bsr.s	sub_025E96	; $025E54
loc_025E56:
	andi.w	#$10,d6	; $025E56
	beq.s	loc_025E62	; $025E5A
	lea	(PLAYER_2).w,a1	; $025E5C
	bsr.s	sub_025E96	; $025E60
loc_025E62:
	subq.b	#1,$24(a0)	; $025E62
	bpl.s	loc_025E7C	; $025E66
	move.b	#$1,$24(a0)	; $025E68
	move.b	$32(a0),d0	; $025E6E
	add.b	d0,$1D(a0)	; $025E72
	andi.b	#$3,$1D(a0)	; $025E76
loc_025E7C:
	tst.b	$22(a0)	; $025E7C
	beq.s	loc_025E8A	; $025E80
	move.b	#$0,$22(a0)	; $025E82
	bra.s	loc_025E90	; $025E88
loc_025E8A:
	move.b	#$4,$22(a0)	; $025E8A
loc_025E90:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $025E90
sub_025E96:
	move.w	$10(a0),d1	; $025E96
	subi.w	#$10,d1	; $025E9A
	btst	#$0,$2A(a0)	; $025E9E
	beq.s	loc_025EAA	; $025EA4
	addi.w	#$20,d1	; $025EA6
loc_025EAA:
	move.w	$14(a0),d2	; $025EAA
	addi.w	#$10,d2	; $025EAE
	sub.w	$10(a1),d1	; $025EB2
	sub.w	$14(a1),d2	; $025EB6
	jsr	(loc_00226C).l	; $025EBA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $025EC0
	muls.w	#$F900,d1	; $025EC6
	asr.l	#8,d1	; $025ECA
	move.w	d1,$18(a1)	; $025ECC
	muls.w	#$F900,d0	; $025ED0
	asr.l	#8,d0	; $025ED4
	move.w	d0,$1A(a1)	; $025ED6
	bset	#$1,$2A(a1)	; $025EDA
	bclr	#$4,$2A(a1)	; $025EE0
	bclr	#$5,$2A(a1)	; $025EE6
	clr.b	$40(a1)	; $025EEC
	clr.b	$3D(a1)	; $025EF0
	moveq	#$7B,d0	; $025EF4
	jsr	(loc_00160A).l	; $025EF6
	rts	; $025EFC
byte_025EFE:
	dc.b $10,$10,$10,$10,$10,$10,$10,$10,$10,$0F,$0F,$0E,$0E,$0D,$0C,$0A	; $025EFE data
	dc.b $08,$06,$04,$00,$FC,$F8,$F6,$F6,$F6,$F6,$F6,$F6	; $025F0E data
Map_MGZDashTrigger:
	dc.b $00,$0A,$00,$1E,$00,$2C,$00,$40,$00,$4E	; $025F1A data
Frame_224B92:
	dc.b $00,$03,$08,$05,$00,$3D,$FF,$E0,$08,$05,$08,$3D,$FF,$F0,$F0,$0F	; $025F24 data
	dc.b $08,$24,$FF,$F0	; $025F34 data
Frame_224BA6:
	dc.b $00,$02,$04,$0A,$00,$41,$FF,$E4,$F0,$0F,$08,$24,$FF,$F0	; $025F38 data
Frame_224BB4:
	dc.b $00,$03,$00,$05,$00,$4A,$FF,$E8,$10,$05,$10,$4A,$FF,$E8,$F0,$0F	; $025F46 data
	dc.b $08,$24,$FF,$F0	; $025F56 data
Frame_224BC8:
	dc.b $00,$02,$04,$0A,$08,$41,$FF,$E4,$F0,$0F,$08,$24,$FF,$F0	; $025F5A data
Frame_224BD6:
	dc.b $00,$02,$F4,$08,$08,$34,$FF,$F0,$FC,$09,$08,$37,$FF,$F8	; $025F68 data
byte_025F76:
	dc.b $48,$00,$08,$40,$00,$00,$0A,$08,$00,$48,$40,$08,$00,$08,$0A,$10	; $025F76 data
	dc.b $B8,$00,$08,$40,$00,$00,$0A,$08,$00,$48,$40,$08,$00,$10,$0A,$18	; $025F86 data
	dc.b $00,$48,$40,$08,$06,$08,$04,$10,$48,$00,$08,$40,$06,$00,$04,$08	; $025F96 data
	dc.b $00,$48,$40,$08,$06,$10,$04,$18,$B8,$00,$08,$40,$06,$00,$04,$08	; $025FA6 data
Obj_LBZTriggerBridge:
	move.b	$2C(a0),d0	; $025FB6
	move.b	d0,d1	; $025FBA
	andi.w	#$F,d1	; $025FBC
	tst.b	$34(a0)	; $025FC0
	bne.s	loc_025FD2	; $025FC4
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $025FC6
	tst.b	$0(a3,d0.w)	; $025FCA
	beq.s	loc_025FD2	; $025FCE
	addq.w	#4,d0	; $025FD0
loc_025FD2:
	lsr.b	#1,d0	; $025FD2
	andi.w	#$38,d0	; $025FD4
	lea	byte_025F76(pc,d0.w),a1	; $025FD8
	move.l	#$26178,$C(a0)	; $025FDC
	move.w	#$43C3,$A(a0)	; $025FE4
	move.b	#$4,$4(a0)	; $025FEA
	move.w	#$200,$8(a0)	; $025FF0
	move.w	$10(a0),$30(a0)	; $025FF6
	move.w	$14(a0),$32(a0)	; $025FFC

 if * <> $26002
  fatal "Section size changed: General/Objects/Objects_024000.asm"
 endif
