; ROM $028000-$02A000 (end exclusive)
 if * <> $28000
  fatal "Section start moved: General/Objects/Objects_028000.asm"
 endif

loc_028000:
	moveq	#$0,d0	; $028000
	move.b	(a5)+,d0	; $028002
	add.w	d0,d0	; $028004
	add.w	d0,d0	; $028006
	lea	($1CC426).l,a0	; $028008
	adda.w	d0,a0	; $02800E
	move.l	(a0),(a4)	; $028010
	lea	$600(a0),a0	; $028012
	lea	$180(a4),a4	; $028016
	move.l	(a0),(a4)	; $02801A
	lea	-$17C(a4),a4	; $02801C
	dbf	d1,loc_028000	; $028020
	move.l	#$FFFF7C00,d1	; $028024
	move.w	#$5E80,d2	; $02802A
	move.w	#$180,d3	; $02802E
	jsr	(Process_DMA_Queue).l	; $028032
	tst.w	$2(a3)	; $028038
	beq.s	loc_028046	; $02803C
	move.w	#$0,$2(a3)	; $02803E
	bsr.s	AniHCZ_FixUpperBG	; $028044
loc_028046:
	bra.w	AnimateTiles_DoAniPLC	; $028046
loc_02804A:
	move.w	#$1,(a3)	; $02804A
	bsr.s	AniHCZ_FixLowerBG	; $02804E
AniHCZ_FixUpperBG:
	move.l	#$1CC2A6,d1	; $028050
	move.w	#$5B80,d2	; $028056
	move.w	#$C0,d3	; $02805A
	jsr	(Process_DMA_Queue).l	; $02805E
	move.l	#$1CC8A6,d1	; $028064
	move.w	#$5D00,d2	; $02806A
	move.w	#$C0,d3	; $02806E
	jmp	(Process_DMA_Queue).l	; $028072
AniHCZ_FixLowerBG:
	move.l	#$1CC5A6,d1	; $028078
	move.w	#$5E80,d2	; $02807E
	move.w	#$C0,d3	; $028082
	jsr	(Process_DMA_Queue).l	; $028086
	move.l	#$1CCBA6,d1	; $02808C
	move.w	#$6000,d2	; $028092
	move.w	#$C0,d3	; $028096
	jmp	(Process_DMA_Queue).l	; $02809A
sub_0280A0:
	lea	(Data_028A8A).l,a2	; $0280A0
	lea	($FFFFF7F4).w,a3	; $0280A6
	move.w	($FFFFEEE2).w,d1	; $0280AA
	beq.s	loc_02804A	; $0280AE
	bpl.s	loc_0280E8	; $0280B0
	addi.w	#$60,d1	; $0280B2
	bcc.s	loc_0280BE	; $0280B6
	bsr.s	AniHCZ_FixLowerBG	; $0280B8
	bra.w	loc_027F58	; $0280BA
loc_0280BE:
	bsr.s	AniHCZ_FixLowerBG	; $0280BE
	move.l	#$1CC126,d1	; $0280C0
	move.w	#$5B80,d2	; $0280C6
	move.w	#$C0,d3	; $0280CA
	jsr	(Process_DMA_Queue).l	; $0280CE
	move.l	#$1CC726,d1	; $0280D4
	move.w	#$5D00,d2	; $0280DA
	move.w	#$C0,d3	; $0280DE
	jmp	(Process_DMA_Queue).l	; $0280E2
loc_0280E8:
	neg.w	d1	; $0280E8
	addi.w	#$60,d1	; $0280EA
	bcc.s	loc_0280F8	; $0280EE
	bsr.w	AniHCZ_FixUpperBG	; $0280F0
	bra.w	loc_027F58	; $0280F4
loc_0280F8:
	bsr.w	AniHCZ_FixUpperBG	; $0280F8
	move.l	#$1CC426,d1	; $0280FC
	move.w	#$5E80,d2	; $028102
	move.w	#$C0,d3	; $028106
	jsr	(Process_DMA_Queue).l	; $02810A
	move.l	#$1CCA26,d1	; $028110
	move.w	#$6000,d2	; $028116
	move.w	#$C0,d3	; $02811A
	jmp	(Process_DMA_Queue).l	; $02811E
AnimateTiles_HCZ2:
	lea	(ANIM_COUNTERS).w,a3	; $028124
	moveq	#$0,d1	; $028128
	move.w	($FFFFEEE4).w,d1	; $02812A
	andi.w	#$1F,d1	; $02812E
	cmp.b	$1(a3),d1	; $028132
	beq.s	loc_028180	; $028136
	move.b	d1,$1(a3)	; $028138
	move.w	d1,d2	; $02813C
	andi.w	#$7,d1	; $02813E
	lsl.w	#7,d1	; $028142
	move.l	d1,d5	; $028144
	andi.w	#$18,d2	; $028146
	move.w	d2,d0	; $02814A
	lsl.w	#2,d2	; $02814C
	add.w	d2,d1	; $02814E
	lsr.w	#1,d0	; $028150
	lea	word_028184(pc,d0.w),a4	; $028152
	lea	($1CDE66).l,a0	; $028156
	move.w	#$5A40,d4	; $02815C
	add.l	a0,d1	; $028160
	move.w	d4,d2	; $028162
	move.w	(a4)+,d3	; $028164
	add.w	d3,d4	; $028166
	add.w	d3,d4	; $028168
	jsr	(Process_DMA_Queue).l	; $02816A
	move.l	d5,d1	; $028170
	add.l	a0,d1	; $028172
	move.w	d4,d2	; $028174
	move.w	(a4)+,d3	; $028176
	beq.s	loc_028180	; $028178
	jsr	(Process_DMA_Queue).l	; $02817A
loc_028180:
	addq.w	#2,a3	; $028180
	bra.s	loc_028194	; $028182
word_028184:
	dc.b $00,$40,$00,$00,$00,$30,$00,$10,$00,$20,$00,$20,$00,$10,$00,$30	; $028184 data
loc_028194:
	moveq	#$0,d1	; $028194
	move.w	($FFFFEEE4).w,d1	; $028196
	andi.w	#$1F,d1	; $02819A
	cmp.b	$1(a3),d1	; $02819E
	beq.s	loc_0281EC	; $0281A2
	move.b	d1,$1(a3)	; $0281A4
	move.w	d1,d2	; $0281A8
	andi.w	#$7,d1	; $0281AA
	lsl.w	#8,d1	; $0281AE
	move.l	d1,d5	; $0281B0
	andi.w	#$18,d2	; $0281B2
	move.w	d2,d0	; $0281B6
	lsl.w	#3,d2	; $0281B8
	add.w	d2,d1	; $0281BA
	lsr.w	#1,d0	; $0281BC
	lea	word_0281F0(pc,d0.w),a4	; $0281BE
	lea	($1CE266).l,a0	; $0281C2
	move.w	#$5AC0,d4	; $0281C8
	add.l	a0,d1	; $0281CC
	move.w	d4,d2	; $0281CE
	move.w	(a4)+,d3	; $0281D0
	add.w	d3,d4	; $0281D2
	add.w	d3,d4	; $0281D4
	jsr	(Process_DMA_Queue).l	; $0281D6
	move.l	d5,d1	; $0281DC
	add.l	a0,d1	; $0281DE
	move.w	d4,d2	; $0281E0
	move.w	(a4)+,d3	; $0281E2
	beq.s	loc_0281EC	; $0281E4
	jsr	(Process_DMA_Queue).l	; $0281E6
loc_0281EC:
	addq.w	#2,a3	; $0281EC
	bra.s	loc_028200	; $0281EE
word_0281F0:
	dc.b $00,$80,$00,$00,$00,$60,$00,$20,$00,$40,$00,$40,$00,$20,$00,$60	; $0281F0 data
loc_028200:
	moveq	#$0,d1	; $028200
	move.w	($FFFFEEE6).w,d1	; $028202
	andi.w	#$1F,d1	; $028206
	cmp.b	$1(a3),d1	; $02820A
	beq.s	loc_028258	; $02820E
	move.b	d1,$1(a3)	; $028210
	move.w	d1,d2	; $028214
	andi.w	#$7,d1	; $028216
	ror.w	#7,d1	; $02821A
	move.l	d1,d5	; $02821C
	andi.w	#$18,d2	; $02821E
	move.w	d2,d0	; $028222
	lsl.w	#4,d2	; $028224
	add.w	d2,d1	; $028226
	lsr.w	#1,d0	; $028228
	lea	word_02825C(pc,d0.w),a4	; $02822A
	lea	($1CEA66).l,a0	; $02822E
	move.w	#$5BC0,d4	; $028234
	add.l	a0,d1	; $028238
	move.w	d4,d2	; $02823A
	move.w	(a4)+,d3	; $02823C
	add.w	d3,d4	; $02823E
	add.w	d3,d4	; $028240
	jsr	(Process_DMA_Queue).l	; $028242
	move.l	d5,d1	; $028248
	add.l	a0,d1	; $02824A
	move.w	d4,d2	; $02824C
	move.w	(a4)+,d3	; $02824E
	beq.s	loc_028258	; $028250
	jsr	(Process_DMA_Queue).l	; $028252
loc_028258:
	addq.w	#2,a3	; $028258
	bra.s	loc_02826C	; $02825A
word_02825C:
	dc.b $01,$00,$00,$00,$00,$C0,$00,$40,$00,$80,$00,$80,$00,$40,$00,$C0	; $02825C data
loc_02826C:
	moveq	#$0,d1	; $02826C
	move.w	($FFFFEEE6).w,d1	; $02826E
	andi.w	#$3F,d1	; $028272
	cmp.b	$1(a3),d1	; $028276
	beq.s	loc_0282D2	; $02827A
	move.b	d1,$1(a3)	; $02827C
	neg.w	d1	; $028280
	move.w	d1,d2	; $028282
	andi.w	#$7,d1	; $028284
	ror.w	#7,d1	; $028288
	move.w	d1,d0	; $02828A
	add.w	d0,d0	; $02828C
	add.w	d0,d1	; $02828E
	move.l	d1,d5	; $028290
	not.w	d2	; $028292
	andi.w	#$38,d2	; $028294
	move.w	d2,d0	; $028298
	lsl.w	#3,d2	; $02829A
	add.w	d2,d1	; $02829C
	add.w	d2,d2	; $02829E
	add.w	d2,d1	; $0282A0
	lsr.w	#1,d0	; $0282A2
	lea	word_0282D8(pc,d0.w),a4	; $0282A4
	lea	($1CFA66).l,a0	; $0282A8
	move.w	#$5DC0,d4	; $0282AE
	add.l	a0,d1	; $0282B2
	move.w	d4,d2	; $0282B4
	move.w	(a4)+,d3	; $0282B6
	add.w	d3,d4	; $0282B8
	add.w	d3,d4	; $0282BA
	jsr	(Process_DMA_Queue).l	; $0282BC
	move.l	d5,d1	; $0282C2
	add.l	a0,d1	; $0282C4
	move.w	d4,d2	; $0282C6
	move.w	(a4)+,d3	; $0282C8
	beq.s	loc_0282D2	; $0282CA
	jsr	(Process_DMA_Queue).l	; $0282CC
loc_0282D2:
	addq.w	#2,a3	; $0282D2
	bra.w	loc_028982	; $0282D4
word_0282D8:
	dc.b $03,$00,$00,$00,$02,$A0,$00,$60,$02,$40,$00,$C0,$01,$E0,$01,$20	; $0282D8 data
	dc.b $01,$80,$01,$80,$01,$20,$01,$E0,$00,$C0,$02,$40,$00,$60,$02,$A0	; $0282E8 data
AnimateTiles_MGZ:
	tst.b	(BOSS_FLAG).w	; $0282F8
	beq.w	AnimateTiles_DoAniPLC	; $0282FC
	rts	; $028300
AnimateTiles_CNZ:
	lea	(ANIM_COUNTERS).w,a3	; $028302
	moveq	#$0,d1	; $028306
	move.w	($FFFFEEE2).w,d1	; $028308
	sub.w	(CAMERA_X_POS_BG_COPY).w,d1	; $02830C
	andi.w	#$3F,d1	; $028310
	cmp.b	$1(a3),d1	; $028314
	beq.s	loc_028362	; $028318
	move.b	d1,$1(a3)	; $02831A
	move.w	d1,d2	; $02831E
	andi.w	#$7,d1	; $028320
	ror.w	#6,d1	; $028324
	move.l	d1,d5	; $028326
	andi.w	#$38,d2	; $028328
	move.w	d2,d0	; $02832C
	lsl.w	#4,d2	; $02832E
	add.w	d2,d1	; $028330
	lsr.w	#1,d0	; $028332
	lea	word_028368(pc,d0.w),a4	; $028334
	lea	($1DB246).l,a0	; $028338
	move.w	#$6100,d4	; $02833E
	add.l	a0,d1	; $028342
	move.w	d4,d2	; $028344
	move.w	(a4)+,d3	; $028346
	add.w	d3,d4	; $028348
	add.w	d3,d4	; $02834A
	jsr	(Process_DMA_Queue).l	; $02834C
	move.l	d5,d1	; $028352
	add.l	a0,d1	; $028354
	move.w	d4,d2	; $028356
	move.w	(a4)+,d3	; $028358
	beq.s	loc_028362	; $02835A
	jsr	(Process_DMA_Queue).l	; $02835C
loc_028362:
	addq.w	#2,a3	; $028362
	bra.w	loc_028982	; $028364
word_028368:
	dc.b $02,$00,$00,$00,$01,$C0,$00,$40,$01,$80,$00,$80,$01,$40,$00,$C0	; $028368 data
	dc.b $01,$00,$01,$00,$00,$C0,$01,$40,$00,$80,$01,$80,$00,$40,$01,$C0	; $028378 data
word_028388:
	dc.b $01,$00,$00,$00,$00,$C0,$00,$40,$00,$80,$00,$80,$00,$40,$00,$C0	; $028388 data
AnimateTiles_ICZ:
	lea	(ANIM_COUNTERS).w,a3	; $028398
	moveq	#$0,d0	; $02839C
	move.w	($FFFFEEE2).w,d0	; $02839E
	sub.w	(CAMERA_X_POS_BG_COPY).w,d0	; $0283A2
	andi.w	#$1F,d0	; $0283A6
	cmp.b	$1(a3),d0	; $0283AA
	beq.s	loc_0283FE	; $0283AE
	move.b	d0,$1(a3)	; $0283B0
	move.l	d0,d1	; $0283B4
	move.w	d0,d2	; $0283B6
	andi.w	#$7,d1	; $0283B8
	ror.w	#7,d1	; $0283BC
	move.l	d1,d5	; $0283BE
	andi.w	#$18,d2	; $0283C0
	move.w	d2,d0	; $0283C4
	lsl.w	#4,d2	; $0283C6
	add.w	d2,d1	; $0283C8
	lsr.w	#1,d0	; $0283CA
	lea	word_028388(pc,d0.w),a4	; $0283CC
	lea	($1DDC46).l,a0	; $0283D0
	move.w	#$21C0,d4	; $0283D6
	add.l	a0,d1	; $0283DA
	move.w	d4,d2	; $0283DC
	move.w	(a4)+,d3	; $0283DE
	add.w	d3,d4	; $0283E0
	add.w	d3,d4	; $0283E2
	jsr	(Process_DMA_Queue).l	; $0283E4
	move.l	d5,d1	; $0283EA
	add.l	a0,d1	; $0283EC
	move.w	d4,d2	; $0283EE
	move.w	(a4)+,d3	; $0283F0
	beq.s	loc_0283FE	; $0283F2
	add.w	d3,d4	; $0283F4
	add.w	d3,d4	; $0283F6
	jsr	(Process_DMA_Queue).l	; $0283F8
loc_0283FE:
	addq.w	#2,a3	; $0283FE
	tst.b	(CURRENT_ACT).w	; $028400
	bne.w	loc_0284C4	; $028404
	moveq	#$0,d1	; $028408
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $02840A
	sub.w	($FFFFEEE4).w,d1	; $02840E
	neg.w	d1	; $028412
	andi.w	#$3F,d1	; $028414
	cmp.b	$1(a3),d1	; $028418
	beq.w	loc_0284C4	; $02841C
	move.b	d1,$1(a3)	; $028420
	add.w	d1,d1	; $028424
	add.w	d1,d1	; $028426
	addi.l	#$1DEC46,d1	; $028428
	move.w	#$2440,d2	; $02842E
	move.w	#$80,d3	; $028432
	jsr	(Process_DMA_Queue).l	; $028436
	moveq	#$0,d1	; $02843C
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $02843E
	move.w	($FFFFEEE4).w,d0	; $028442
	asr.w	#1,d0	; $028446
	sub.w	d0,d1	; $028448
	asr.w	#1,d0	; $02844A
	sub.w	d0,d1	; $02844C
	neg.w	d1	; $02844E
	andi.w	#$1F,d1	; $028450
	add.w	d1,d1	; $028454
	add.w	d1,d1	; $028456
	addi.l	#$1DEE46,d1	; $028458
	move.w	#$2540,d2	; $02845E
	move.w	#$40,d3	; $028462
	jsr	(Process_DMA_Queue).l	; $028466
	moveq	#$0,d1	; $02846C
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $02846E
	move.w	($FFFFEEE4).w,d0	; $028472
	asr.w	#1,d0	; $028476
	sub.w	d0,d1	; $028478
	neg.w	d1	; $02847A
	andi.w	#$F,d1	; $02847C
	add.w	d1,d1	; $028480
	add.w	d1,d1	; $028482
	addi.l	#$1DEF46,d1	; $028484
	move.w	#$25C0,d2	; $02848A
	move.w	#$20,d3	; $02848E
	jsr	(Process_DMA_Queue).l	; $028492
	moveq	#$0,d1	; $028498
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $02849A
	move.w	($FFFFEEE4).w,d0	; $02849E
	asr.w	#2,d0	; $0284A2
	sub.w	d0,d1	; $0284A4
	neg.w	d1	; $0284A6
	andi.w	#$7,d1	; $0284A8
	add.w	d1,d1	; $0284AC
	add.w	d1,d1	; $0284AE
	addi.l	#$1DEFC6,d1	; $0284B0
	move.w	#$2600,d2	; $0284B6
	move.w	#$10,d3	; $0284BA
	jsr	(Process_DMA_Queue).l	; $0284BE
loc_0284C4:
	addq.w	#2,a3	; $0284C4
	bra.w	loc_028982	; $0284C6
	rts	; $0284CA
AnimateTiles_LBZ1:
	lea	(ANIM_COUNTERS).w,a3	; $0284CC
	subq.b	#1,(a3)	; $0284D0
	bcc.s	loc_028500	; $0284D2
	move.b	#$3,(a3)	; $0284D4
	moveq	#$0,d0	; $0284D8
	move.b	$1(a3),d0	; $0284DA
	addq.b	#1,$1(a3)	; $0284DE
	andi.b	#$F,$1(a3)	; $0284E2
	ror.w	#7,d0	; $0284E8
	move.l	#$1E1A06,d1	; $0284EA
	add.l	d0,d1	; $0284F0
	move.w	#$2C00,d2	; $0284F2
	move.w	#$100,d3	; $0284F6
	jsr	(Process_DMA_Queue).l	; $0284FA
loc_028500:
	addq.w	#2,a3	; $028500
	moveq	#$0,d0	; $028502
	move.w	($FFFFEEE2).w,d0	; $028504
	sub.w	(CAMERA_X_POS_BG_COPY).w,d0	; $028508
	andi.w	#$1F,d0	; $02850C
	cmp.b	$1(a3),d0	; $028510
	beq.s	loc_028588	; $028514
	move.b	d0,$1(a3)	; $028516
	moveq	#$0,d1	; $02851A
	move.w	d0,d2	; $02851C
	andi.w	#$7,d0	; $02851E
	move.l	d0,d6	; $028522
	lsl.w	#7,d0	; $028524
	move.w	d0,d1	; $028526
	lsl.w	#2,d0	; $028528
	add.w	d0,d1	; $02852A
	move.l	d1,d5	; $02852C
	andi.w	#$18,d2	; $02852E
	move.w	d2,d0	; $028532
	lsl.w	#2,d2	; $028534
	add.w	d2,d1	; $028536
	lsl.w	#2,d2	; $028538
	add.w	d2,d1	; $02853A
	lsr.w	#1,d0	; $02853C
	lea	word_0285AC(pc,d0.w),a4	; $02853E
	lea	($1DF906).l,a0	; $028542
	move.w	#$6A00,d4	; $028548
	add.l	a0,d1	; $02854C
	move.w	d4,d2	; $02854E
	move.w	(a4)+,d3	; $028550
	add.w	d3,d4	; $028552
	add.w	d3,d4	; $028554
	jsr	(Process_DMA_Queue).l	; $028556
	move.l	d5,d1	; $02855C
	add.l	a0,d1	; $02855E
	move.w	d4,d2	; $028560
	move.w	(a4)+,d3	; $028562
	beq.s	loc_028570	; $028564
	add.w	d3,d4	; $028566
	add.w	d3,d4	; $028568
	jsr	(Process_DMA_Queue).l	; $02856A
loc_028570:
	move.l	d6,d1	; $028570
	lsl.w	#5,d1	; $028572
	lea	($1E0D06).l,a0	; $028574
	add.l	a0,d1	; $02857A
	move.w	d4,d2	; $02857C
	move.w	#$10,d3	; $02857E
	jsr	(Process_DMA_Queue).l	; $028582
loc_028588:
	addq.w	#2,a3	; $028588
	tst.w	(a3)+	; $02858A
	bne.s	loc_02859A	; $02858C
	cmpi.b	#$1,$1(a3)	; $02858E
	beq.s	loc_02859E	; $028594
	move.w	#$0,(a3)	; $028596
loc_02859A:
	bsr.w	loc_028982	; $02859A
loc_02859E:
	lea	($FFFFF7FC).w,a3	; $02859E
	lea	(Data_028BBC).l,a2	; $0285A2
	bra.w	loc_028982	; $0285A8
word_0285AC:
	dc.b $01,$40,$00,$00,$00,$F0,$00,$50,$00,$A0,$00,$A0,$00,$50,$00,$F0	; $0285AC data
AnimateTiles_LBZ2:
	lea	(ANIM_COUNTERS).w,a3	; $0285BC
	tst.b	$F(a3)	; $0285C0
	bne.s	loc_028630	; $0285C4
	subq.b	#1,(a3)	; $0285C6
	bcc.s	loc_0285F6	; $0285C8
	move.b	#$3,(a3)	; $0285CA
	moveq	#$0,d0	; $0285CE
	move.b	$1(a3),d0	; $0285D0
	addq.b	#1,$1(a3)	; $0285D4
	andi.b	#$F,$1(a3)	; $0285D8
	ror.w	#7,d0	; $0285DE
	move.l	#$1E1A06,d1	; $0285E0
	add.l	d0,d1	; $0285E6
	move.w	#$2C00,d2	; $0285E8
	move.w	#$100,d3	; $0285EC
	jsr	(Process_DMA_Queue).l	; $0285F0
loc_0285F6:
	addq.w	#2,a3	; $0285F6
	moveq	#$0,d1	; $0285F8
	move.w	($FFFFEEE4).w,d1	; $0285FA
	sub.w	(CAMERA_X_POS_BG_COPY).w,d1	; $0285FE
	andi.w	#$F,d1	; $028602
	cmp.b	$1(a3),d1	; $028606
	beq.s	loc_028626	; $02860A
	move.b	d1,$1(a3)	; $02860C
	lsl.w	#6,d1	; $028610
	addi.l	#$1E0E06,d1	; $028612
	move.w	#$5C60,d2	; $028618
	move.w	#$20,d3	; $02861C
	jsr	(Process_DMA_Queue).l	; $028620
loc_028626:
	addq.w	#2,a3	; $028626
	bsr.s	sub_028632	; $028628
	addq.w	#4,a3	; $02862A
	bra.w	loc_028982	; $02862C
loc_028630:
	addq.w	#4,a3	; $028630
sub_028632:
	moveq	#$0,d1	; $028632
	move.w	($FFFFEEE2).w,d1	; $028634
	cmp.w	(a3),d1	; $028638
	beq.w	locret_028714	; $02863A
	move.w	d1,(a3)	; $02863E
	tst.w	d1	; $028640
	beq.w	loc_028716	; $028642
	bpl.w	loc_0286B0	; $028646
	addi.w	#$40,d1	; $02864A
	bcc.w	locret_028714	; $02864E
	lsl.w	#6,d1	; $028652
	lea	($FFFF7E00).l,a4	; $028654
	lea	($182460).l,a5	; $02865A
	adda.w	d1,a5	; $028660
	move.w	#$3F,d1	; $028662
loc_028666:
	moveq	#$0,d0	; $028666
	move.b	(a5)+,d0	; $028668
	add.w	d0,d0	; $02866A
	add.w	d0,d0	; $02866C
	lea	($1E1206).l,a0	; $02866E
	adda.w	d0,a0	; $028674
	move.l	(a0),(a4)	; $028676
	lea	$100(a0),a0	; $028678
	lea	$100(a4),a4	; $02867C
	move.l	(a0),(a4)	; $028680
	lea	-$FC(a4),a4	; $028682
	dbf	d1,loc_028666	; $028686
	move.l	#$FFFF7E00,d1	; $02868A
	move.w	#$5860,d2	; $028690
	move.w	#$100,d3	; $028694
	jsr	(Process_DMA_Queue).l	; $028698
	tst.w	$2(a3)	; $02869E
	beq.s	locret_0286AE	; $0286A2
	move.w	#$0,$2(a3)	; $0286A4
	bsr.w	sub_028732	; $0286AA
locret_0286AE:
	rts	; $0286AE
loc_0286B0:
	neg.w	d1	; $0286B0
	addi.w	#$40,d1	; $0286B2
	bcc.s	locret_028714	; $0286B6
	lsl.w	#6,d1	; $0286B8
	lea	($FFFF7E00).l,a4	; $0286BA
	lea	($182460).l,a5	; $0286C0
	adda.w	d1,a5	; $0286C6
	move.w	#$3F,d1	; $0286C8
loc_0286CC:
	moveq	#$0,d0	; $0286CC
	move.b	(a5)+,d0	; $0286CE
	add.w	d0,d0	; $0286D0
	add.w	d0,d0	; $0286D2
	lea	($1E1606).l,a0	; $0286D4
	adda.w	d0,a0	; $0286DA
	move.l	(a0),(a4)	; $0286DC
	lea	$100(a0),a0	; $0286DE
	lea	$100(a4),a4	; $0286E2
	move.l	(a0),(a4)	; $0286E6
	lea	-$FC(a4),a4	; $0286E8
	dbf	d1,loc_0286CC	; $0286EC
	move.l	#$FFFF7E00,d1	; $0286F0
	move.w	#$5A60,d2	; $0286F6
	move.w	#$100,d3	; $0286FA
	jsr	(Process_DMA_Queue).l	; $0286FE
	tst.w	$2(a3)	; $028704
	bmi.s	locret_028712	; $028708
	move.w	#$FFFF,$2(a3)	; $02870A
	bsr.s	sub_02871E	; $028710
locret_028712:
	rts	; $028712
locret_028714:
	rts	; $028714
loc_028716:
	move.w	#$1,$2(a3)	; $028716
	bsr.s	sub_028732	; $02871C
sub_02871E:
	move.l	#$1E1406,d1	; $02871E
	move.w	#$5860,d2	; $028724
	move.w	#$100,d3	; $028728
	jmp	(Process_DMA_Queue).l	; $02872C
sub_028732:
	move.l	#$1E1806,d1	; $028732
	move.w	#$5A60,d2	; $028738
	move.w	#$100,d3	; $02873C
	jmp	(Process_DMA_Queue).l	; $028740
sub_028746:
	lea	($FFFFF7F4).w,a3	; $028746
	move.w	#$1,$2(a3)	; $02874A
	move.w	($FFFFEEE2).w,d1	; $028750
	beq.s	loc_028716	; $028754
	bpl.s	loc_02875E	; $028756
	bsr.s	sub_028732	; $028758
	bra.w	sub_028632	; $02875A
loc_02875E:
	bsr.s	sub_02871E	; $02875E
	bra.w	sub_028632	; $028760
AnimateTiles_LRZ1:
	lea	(ANIM_COUNTERS).w,a3	; $028764
	moveq	#$0,d0	; $028768
	move.w	($FFFFEEE4).w,d0	; $02876A
	sub.w	(CAMERA_X_POS_BG_COPY).w,d0	; $02876E
	divu.w	#$30,d0	; $028772
	swap	d0	; $028776
	cmp.b	$1(a3),d0	; $028778
	beq.s	loc_0287D2	; $02877C
	move.b	d0,$1(a3)	; $02877E
	moveq	#$0,d1	; $028782
	move.w	d0,d2	; $028784
	andi.w	#$7,d0	; $028786
	lsl.w	#7,d0	; $02878A
	move.w	d0,d1	; $02878C
	lsl.w	#3,d0	; $02878E
	add.w	d0,d1	; $028790
	move.l	d1,d5	; $028792
	andi.w	#$38,d2	; $028794
	move.w	d2,d0	; $028798
	lsl.w	#3,d2	; $02879A
	add.w	d2,d1	; $02879C
	add.w	d2,d2	; $02879E
	add.w	d2,d1	; $0287A0
	lsr.w	#1,d0	; $0287A2
	lea	word_0287D8(pc,d0.w),a4	; $0287A4
	lea	($1E3F86).l,a0	; $0287A8
	move.w	#$6020,d4	; $0287AE
	add.l	a0,d1	; $0287B2
	move.w	d4,d2	; $0287B4
	move.w	(a4)+,d3	; $0287B6
	add.w	d3,d4	; $0287B8
	add.w	d3,d4	; $0287BA
	jsr	(Process_DMA_Queue).l	; $0287BC
	move.l	d5,d1	; $0287C2
	add.l	a0,d1	; $0287C4
	move.w	d4,d2	; $0287C6
	move.w	(a4)+,d3	; $0287C8
	beq.s	loc_0287D2	; $0287CA
	jsr	(Process_DMA_Queue).l	; $0287CC
loc_0287D2:
	addq.w	#2,a3	; $0287D2
	bra.w	loc_0287F0	; $0287D4
word_0287D8:
	dc.b $02,$40,$00,$00,$01,$E0,$00,$60,$01,$80,$00,$C0,$01,$20,$01,$20	; $0287D8 data
	dc.b $00,$C0,$01,$80,$00,$60,$01,$E0	; $0287E8 data
loc_0287F0:
	moveq	#$0,d0	; $0287F0
	move.w	($FFFFEEE2).w,d0	; $0287F2
	sub.w	(CAMERA_X_POS_BG_COPY).w,d0	; $0287F6
	andi.w	#$1F,d0	; $0287FA
	cmp.b	$1(a3),d0	; $0287FE
	beq.s	locret_028850	; $028802
	move.b	d0,$1(a3)	; $028804
	moveq	#$0,d1	; $028808
	move.w	d0,d2	; $02880A
	andi.w	#$7,d0	; $02880C
	lsl.w	#8,d0	; $028810
	move.w	d0,d1	; $028812
	move.l	d1,d5	; $028814
	andi.w	#$18,d2	; $028816
	move.w	d2,d0	; $02881A
	lsl.w	#3,d2	; $02881C
	add.w	d2,d1	; $02881E
	lsr.w	#1,d0	; $028820
	lea	word_028852(pc,d0.w),a4	; $028822
	lea	($1E6386).l,a0	; $028826
	move.w	#$64A0,d4	; $02882C
	add.l	a0,d1	; $028830
	move.w	d4,d2	; $028832
	move.w	(a4)+,d3	; $028834
	add.w	d3,d4	; $028836
	add.w	d3,d4	; $028838
	jsr	(Process_DMA_Queue).l	; $02883A
	move.l	d5,d1	; $028840
	add.l	a0,d1	; $028842
	move.w	d4,d2	; $028844
	move.w	(a4)+,d3	; $028846
	beq.s	locret_028850	; $028848
	jsr	(Process_DMA_Queue).l	; $02884A
locret_028850:
	rts	; $028850
word_028852:
	dc.b $00,$80,$00,$00,$00,$60,$00,$20,$00,$40,$00,$40,$00,$20,$00,$60	; $028852 data
AnimateTiles_DPZ:
	lea	(ANIM_COUNTERS).w,a3	; $028862
	moveq	#$0,d1	; $028866
	move.w	($FFFFEEE2).w,d1	; $028868
	sub.w	(CAMERA_X_POS_BG_COPY).w,d1	; $02886C
	andi.w	#$3F,d1	; $028870
	cmp.b	$1(a3),d1	; $028874
	beq.s	loc_0288C2	; $028878
	move.b	d1,$1(a3)	; $02887A
	move.w	d1,d2	; $02887E
	andi.w	#$7,d1	; $028880
	ror.w	#6,d1	; $028884
	move.l	d1,d5	; $028886
	andi.w	#$38,d2	; $028888
	move.w	d2,d0	; $02888C
	lsl.w	#4,d2	; $02888E
	add.w	d2,d1	; $028890
	lsr.w	#1,d0	; $028892
	lea	word_0288C6(pc,d0.w),a4	; $028894
	lea	($1E8446).l,a0	; $028898
	move.w	#$2A60,d4	; $02889E
	add.l	a0,d1	; $0288A2
	move.w	d4,d2	; $0288A4
	move.w	(a4)+,d3	; $0288A6
	add.w	d3,d4	; $0288A8
	add.w	d3,d4	; $0288AA
	jsr	(Process_DMA_Queue).l	; $0288AC
	move.l	d5,d1	; $0288B2
	add.l	a0,d1	; $0288B4
	move.w	d4,d2	; $0288B6
	move.w	(a4)+,d3	; $0288B8
	beq.s	loc_0288C2	; $0288BA
	jsr	(Process_DMA_Queue).l	; $0288BC
loc_0288C2:
	addq.w	#2,a3	; $0288C2
	bra.s	loc_0288E6	; $0288C4
word_0288C6:
	dc.b $02,$00,$00,$00,$01,$C0,$00,$40,$01,$80,$00,$80,$01,$40,$00,$C0	; $0288C6 data
	dc.b $01,$00,$01,$00,$00,$C0,$01,$40,$00,$80,$01,$80,$00,$40,$01,$C0	; $0288D6 data
loc_0288E6:
	moveq	#$0,d1	; $0288E6
	move.w	($FFFFEEE4).w,d1	; $0288E8
	sub.w	($FFFFEE70).w,d1	; $0288EC
	andi.w	#$3F,d1	; $0288F0
	cmp.b	$1(a3),d1	; $0288F4
	beq.s	loc_028942	; $0288F8
	move.b	d1,$1(a3)	; $0288FA
	move.w	d1,d2	; $0288FE
	andi.w	#$7,d1	; $028900
	ror.w	#6,d1	; $028904
	move.l	d1,d5	; $028906
	andi.w	#$38,d2	; $028908
	move.w	d2,d0	; $02890C
	lsl.w	#4,d2	; $02890E
	add.w	d2,d1	; $028910
	lsr.w	#1,d0	; $028912
	lea	word_0288C6(pc,d0.w),a4	; $028914
	lea	($1E8446).l,a0	; $028918
	move.w	#$2E60,d4	; $02891E
	add.l	a0,d1	; $028922
	move.w	d4,d2	; $028924
	move.w	(a4)+,d3	; $028926
	add.w	d3,d4	; $028928
	add.w	d3,d4	; $02892A
	jsr	(Process_DMA_Queue).l	; $02892C
	move.l	d5,d1	; $028932
	add.l	a0,d1	; $028934
	move.w	d4,d2	; $028936
	move.w	(a4)+,d3	; $028938
	beq.s	loc_028942	; $02893A
	jsr	(Process_DMA_Queue).l	; $02893C
loc_028942:
	addq.w	#2,a3	; $028942
	bra.w	loc_028982	; $028944
AnimateTiles_Gumball:
	lea	(ANIM_COUNTERS).w,a3	; $028948
	moveq	#$0,d1	; $02894C
	move.w	($FFFFEEE2).w,d1	; $02894E
	sub.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $028952
	andi.w	#$1F,d1	; $028956
	cmp.b	$1(a3),d1	; $02895A
	beq.s	locret_02897C	; $02895E
	move.b	d1,$1(a3)	; $028960
	add.w	d1,d1	; $028964
	add.w	d1,d1	; $028966
	addi.l	#$1EA446,d1	; $028968
	move.w	#$A80,d2	; $02896E
	move.w	#$40,d3	; $028972
	jsr	(Process_DMA_Queue).l	; $028976
locret_02897C:
	rts	; $02897C
AnimateTiles_DoAniPLC:
	lea	(ANIM_COUNTERS).w,a3	; $02897E
loc_028982:
	move.w	(a2)+,d6	; $028982
AnimateTiles_DoAniPLC_Part2:
	subq.b	#1,(a3)	; $028984
	bcc.s	loc_0289CA	; $028986
	moveq	#$0,d0	; $028988
	move.b	$1(a3),d0	; $02898A
	cmp.b	$6(a2),d0	; $02898E
	bcs.s	loc_02899A	; $028992
	moveq	#$0,d0	; $028994
	move.b	d0,$1(a3)	; $028996
loc_02899A:
	addq.b	#1,$1(a3)	; $02899A
	move.b	(a2),(a3)	; $02899E
	bpl.s	loc_0289A8	; $0289A0
	add.w	d0,d0	; $0289A2
	move.b	$9(a2,d0.w),(a3)	; $0289A4
loc_0289A8:
	move.b	$8(a2,d0.w),d0	; $0289A8
	lsl.w	#5,d0	; $0289AC
	move.w	$4(a2),d2	; $0289AE
	move.l	(a2),d1	; $0289B2
	andi.l	#$FFFFFF,d1	; $0289B4
	add.l	d0,d1	; $0289BA
	moveq	#$0,d3	; $0289BC
	move.b	$7(a2),d3	; $0289BE
	lsl.w	#4,d3	; $0289C2
	jsr	(Process_DMA_Queue).l	; $0289C4
loc_0289CA:
	move.b	$6(a2),d0	; $0289CA
	tst.b	(a2)	; $0289CE
	bpl.s	loc_0289D4	; $0289D0
	add.b	d0,d0	; $0289D2
loc_0289D4:
	addq.b	#1,d0	; $0289D4
	andi.w	#$FE,d0	; $0289D6
	lea	$8(a2,d0.w),a2	; $0289DA
	addq.w	#2,a3	; $0289DE
	dbf	d6,AnimateTiles_DoAniPLC_Part2	; $0289E0
	rts	; $0289E4
AniPLC_AIZ1:
	dc.b $00,$02,$FF,$1C,$80,$06,$5C,$C0,$09,$0C,$3C,$4F,$30,$05,$18,$05	; $0289E6 data
	dc.b $0C,$05,$00,$4F,$0C,$03,$18,$03,$24,$01,$30,$01,$FF,$1C,$80,$06	; $0289F6 data
	dc.b $5E,$40,$08,$0C,$18,$05,$24,$05,$30,$05,$3C,$27,$00,$05,$0C,$05	; $028A06 data
	dc.b $18,$05,$24,$05,$FF,$1C,$89,$06,$5F,$C0,$08,$06,$00,$07,$06,$03	; $028A16 data
	dc.b $0C,$03,$12,$03,$18,$07,$12,$03,$0C,$03,$06,$03,$00,$04,$03,$1C	; $028A26 data
	dc.b $95,$C6,$16,$60,$04,$17,$00,$17,$2E,$45,$FF,$1C,$8C,$C6,$19,$40	; $028A36 data
	dc.b $09,$0C,$3C,$4F,$30,$05,$18,$05,$0C,$05,$00,$4F,$0C,$03,$18,$03	; $028A46 data
	dc.b $24,$01,$30,$01,$FF,$1C,$8C,$C6,$1A,$C0,$08,$0C,$18,$05,$24,$05	; $028A56 data
	dc.b $30,$05,$3C,$27,$00,$05,$0C,$05,$18,$05,$24,$05,$03,$1C,$AD,$46	; $028A66 data
	dc.b $1C,$40,$04,$04,$00,$04,$08,$0C,$03,$1C,$A1,$46,$1C,$C0,$04,$18	; $028A76 data
	dc.b $00,$18,$30,$48	; $028A86 data
Data_028A8A:
	dc.b $00,$01,$FF,$1C,$B3,$A6,$61,$80,$03,$24,$00,$02,$24,$01,$48,$02	; $028A8A data
	dc.b $FF,$1C,$CD,$26,$22,$A0,$10,$06,$00,$04,$06,$03,$0C,$02,$12,$01	; $028A9A data
	dc.b $18,$00,$1E,$01,$24,$02,$2A,$03,$30,$04,$2A,$03,$24,$02,$1E,$01	; $028AAA data
	dc.b $18,$00,$12,$01,$0C,$02,$06,$03	; $028ABA data
AniPLC_HCZ2:
	dc.b $00,$01,$03,$1C,$D3,$E6,$4B,$C0,$04,$15,$00,$15,$2A,$3F,$FF,$1C	; $028AC2 data
	dc.b $CD,$26,$22,$A0,$10,$06,$00,$04,$06,$03,$0C,$02,$12,$01,$18,$00	; $028AD2 data
	dc.b $1E,$01,$24,$02,$2A,$03,$30,$04,$2A,$03,$24,$02,$1E,$01,$18,$00	; $028AE2 data
	dc.b $12,$01,$0C,$02,$06,$03	; $028AF2 data
AniPLC_MGZ:
	dc.b $00,$01,$09,$1D,$2A,$66,$44,$40,$06,$30,$00,$30,$60,$90,$C0,$F0	; $028AF8 data
	dc.b $FF,$1D,$4E,$66,$4A,$40,$04,$01,$00,$07,$01,$0E,$02,$07,$01,$0E	; $028B08 data
	dc.b $00,$06,$03,$1D,$4E,$C6,$56,$40,$10,$09,$00,$12,$24,$36,$48,$5A	; $028B18 data
	dc.b $6C,$7E,$09,$1B,$2D,$3F,$51,$63,$75,$87,$03,$1D,$4E,$C6,$57,$60	; $028B28 data
	dc.b $10,$09,$09,$1B,$2D,$3F,$51,$63,$75,$87,$00,$12,$24,$36,$48,$5A	; $028B38 data
	dc.b $6C,$7E,$03,$1D,$60,$C6,$58,$80,$10,$10,$00,$10,$20,$30,$40,$50	; $028B48 data
	dc.b $60,$70,$80,$90,$A0,$B0,$C0,$D0,$E0,$F0,$03,$1D,$80,$C6,$5A,$80	; $028B58 data
	dc.b $08,$20,$00,$20,$40,$60,$80,$A0,$C0,$E0,$03,$1D,$A0,$C6,$5E,$80	; $028B68 data
	dc.b $08,$10,$00,$10,$20,$30,$40,$50,$60,$70,$03,$1D,$B0,$C6,$60,$80	; $028B78 data
	dc.b $06,$04,$00,$04,$08,$00,$04,$08,$01,$1D,$D2,$46,$65,$00,$04,$14	; $028B88 data
	dc.b $00,$14,$28,$3C,$00,$00,$03,$1D,$F0,$06,$23,$C0,$08,$04,$00,$04	; $028B98 data
	dc.b $08,$0C,$10,$14,$18,$1C,$00,$00,$02,$1D,$F4,$06,$6C,$A0,$04,$08	; $028BA8 data
	dc.b $00,$08,$10,$18	; $028BB8 data
Data_028BBC:
	dc.b $00,$01,$07,$1E,$3A,$06,$2E,$00,$04,$05,$00,$05,$0A,$0F,$07,$1E	; $028BBC data
	dc.b $3C,$86,$2E,$A0,$06,$04,$00,$04,$08,$0C,$10,$14,$00,$01,$07,$1E	; $028BCC data
	dc.b $3A,$06,$2E,$00,$04,$05,$00,$05,$0A,$0F,$07,$1E,$3C,$86,$2E,$A0	; $028BDC data
	dc.b $06,$04,$00,$04,$08,$0C,$10,$14,$00,$00,$09,$1E,$6B,$86,$47,$00	; $028BEC data
	dc.b $03,$10,$00,$10,$20,$00,$00,$03,$07,$1E,$71,$86,$23,$00,$06,$07	; $028BFC data
	dc.b $00,$07,$0E,$15,$1C,$23,$05,$1E,$76,$C6,$23,$E0,$0A,$08,$00,$08	; $028C0C data
	dc.b $10,$18,$20,$00,$08,$10,$18,$20,$02,$1E,$7B,$C6,$24,$E0,$02,$03	; $028C1C data
	dc.b $00,$03,$04,$1E,$7C,$86,$25,$40,$02,$01,$00,$01,$00,$00,$0B,$1E	; $028C2C data
	dc.b $7C,$C6,$28,$E0,$05,$0C,$00,$0C,$18,$24,$30,$00	; $028C3C data
AnimateTiles_NULL3:
	rts	; $028C48
Animate_Init:
	cmpi.w	#$100,(CURRENT_ZONE).w	; $028C4A
	bne.s	loc_028C56	; $028C50
	bsr.w	sub_0280A0	; $028C52
loc_028C56:
	cmpi.w	#$101,(CURRENT_ZONE).w	; $028C56
	bne.s	loc_028C6A	; $028C5C
	move.b	#$20,($FFFFF7F1).w	; $028C5E
	move.b	#$40,($FFFFF7F3).w	; $028C64
loc_028C6A:
	cmpi.b	#$3,(CURRENT_ZONE).w	; $028C6A
	bne.s	loc_028CA2	; $028C70
	move.b	#$40,($FFFFF7F1).w	; $028C72
	move.b	#$0,($FFFFF7F2).w	; $028C78
	move.b	#$0,($FFFFF7F4).w	; $028C7E
	move.b	#$0,($FFFFF7F6).w	; $028C84
	move.b	#$2,($FFFFF7F8).w	; $028C8A
	move.b	#$2,($FFFFF7FA).w	; $028C90
	move.b	#$2,($FFFFF7FC).w	; $028C96
	move.b	#$1,($FFFFF7FE).w	; $028C9C
loc_028CA2:
	cmpi.w	#$600,(CURRENT_ZONE).w	; $028CA2
	bne.s	loc_028CB0	; $028CA8
	move.b	#$20,($FFFFF7F3).w	; $028CAA
loc_028CB0:
	cmpi.w	#$601,(CURRENT_ZONE).w	; $028CB0
	bne.s	loc_028CC2	; $028CB6
	bsr.w	sub_028746	; $028CB8
	move.b	#$10,($FFFFF7F1).w	; $028CBC
loc_028CC2:
	cmpi.w	#$900,(CURRENT_ZONE).w	; $028CC2
	bne.s	loc_028CD6	; $028CC8
	move.b	#$FF,($FFFFF7F1).w	; $028CCA
	move.b	#$FF,($FFFFF7F3).w	; $028CD0
loc_028CD6:
	cmpi.w	#$1000,(CURRENT_ZONE).w	; $028CD6
	bne.s	locret_028CEA	; $028CDC
	move.b	#$40,($FFFFF7F1).w	; $028CDE
	move.b	#$40,($FFFFF7F3).w	; $028CE4
locret_028CEA:
	rts	; $028CEA
Obj_LBZSpinLauncher:
	move.l	#$28F54,$C(a0)	; $028CEC
	move.w	#$42EA,$A(a0)	; $028CF4
	move.b	#$20,$7(a0)	; $028CFA
	move.b	#$20,$6(a0)	; $028D00
	ori.b	#$4,$4(a0)	; $028D06
	move.w	#$80,$8(a0)	; $028D0C
	move.l	#loc_028D18,(a0)	; $028D12
loc_028D18:
	move.w	#$2B,d1	; $028D18
	move.w	#$10,d2	; $028D1C
	move.w	$10(a0),d4	; $028D20
	lea	(byte_028F28).l,a2	; $028D24
	lea	$2E(a0),a4	; $028D2A
	tst.b	(a4)	; $028D2E
	beq.s	loc_028D36	; $028D30
	subq.b	#1,(a4)	; $028D32
	bra.s	loc_028D52	; $028D34
loc_028D36:
	lea	(PLAYER_1).w,a1	; $028D36
	moveq	#$3,d6	; $028D3A
	movem.l	d1/d2/d3/d4,-(a7)	; $028D3C
	jsr	(sub_01CE6C).l	; $028D40
	cmpi.w	#$FFFE,d4	; $028D46
	bne.s	loc_028D4E	; $028D4A
	bsr.s	sub_028DAA	; $028D4C
loc_028D4E:
	movem.l	(a7)+,d1/d2/d3/d4	; $028D4E
loc_028D52:
	addq.w	#1,a4	; $028D52
	tst.b	(a4)	; $028D54
	beq.s	loc_028D5C	; $028D56
	subq.b	#1,(a4)	; $028D58
	bra.s	loc_028D70	; $028D5A
loc_028D5C:
	lea	(PLAYER_2).w,a1	; $028D5C
	moveq	#$4,d6	; $028D60
	jsr	(sub_01CE6C).l	; $028D62
	cmpi.w	#$FFFE,d4	; $028D68
	bne.s	loc_028D70	; $028D6C
	bsr.s	sub_028DAA	; $028D6E
loc_028D70:
	move.b	$2A(a0),d6	; $028D70
	andi.b	#$18,d6	; $028D74
	beq.s	loc_028DA4	; $028D78
	move.b	d6,d0	; $028D7A
	andi.b	#$8,d0	; $028D7C
	beq.s	loc_028D90	; $028D80
	lea	$2E(a0),a4	; $028D82
	lea	(PLAYER_1).w,a1	; $028D86
	moveq	#$3,d6	; $028D8A
	bsr.w	sub_028E74	; $028D8C
loc_028D90:
	andi.b	#$10,d6	; $028D90
	beq.s	loc_028DA4	; $028D94
	lea	$2F(a0),a4	; $028D96
	lea	(PLAYER_2).w,a1	; $028D9A
	moveq	#$4,d6	; $028D9E
	bsr.w	sub_028E74	; $028DA0
loc_028DA4:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $028DA4
sub_028DAA:
	btst	#$0,$2A(a0)	; $028DAA
	bne.s	loc_028E12	; $028DB0
	move.w	$10(a1),d0	; $028DB2
	sub.w	$10(a0),d0	; $028DB6
	addi.w	#$18,d0	; $028DBA
	cmpi.w	#$30,d0	; $028DBE
	bcc.s	locret_028E10	; $028DC2
	move.w	$10(a0),d0	; $028DC4
	addi.w	#$10,d0	; $028DC8
	move.w	d0,$10(a1)	; $028DCC
	move.w	$14(a0),$14(a1)	; $028DD0
	move.w	#$0,$18(a1)	; $028DD6
	move.w	#$F600,$1A(a1)	; $028DDC
	move.w	#$800,$1C(a1)	; $028DE2
	bset	#$1,$2A(a1)	; $028DE8
	move.b	#$0,$40(a1)	; $028DEE
	bset	#$2,$2A(a1)	; $028DF4
	move.b	#$E,$1E(a1)	; $028DFA
	move.b	#$7,$1F(a1)	; $028E00
	move.b	#$2,$20(a1)	; $028E06
	move.b	#$10,(a4)	; $028E0C
locret_028E10:
	rts	; $028E10
loc_028E12:
	move.w	$10(a1),d0	; $028E12
	sub.w	$10(a0),d0	; $028E16
	neg.w	d0	; $028E1A
	addi.w	#$18,d0	; $028E1C
	cmpi.w	#$30,d0	; $028E20
	bcc.s	locret_028E10	; $028E24
	move.w	$10(a0),d0	; $028E26
	subi.w	#$10,d0	; $028E2A
	move.w	d0,$10(a1)	; $028E2E
	move.w	$14(a0),$14(a1)	; $028E32
	move.w	#$0,$18(a1)	; $028E38
	move.w	#$F600,$1A(a1)	; $028E3E
	move.w	#$800,$1C(a1)	; $028E44
	bset	#$1,$2A(a1)	; $028E4A
	move.b	#$0,$40(a1)	; $028E50
	bset	#$2,$2A(a1)	; $028E56
	move.b	#$E,$1E(a1)	; $028E5C
	move.b	#$7,$1F(a1)	; $028E62
	move.b	#$2,$20(a1)	; $028E68
	move.b	#$10,(a4)	; $028E6E
	rts	; $028E72
sub_028E74:
	btst	#$0,$2A(a0)	; $028E74
	bne.s	loc_028ED0	; $028E7A
	move.w	$10(a1),d0	; $028E7C
	sub.w	$10(a0),d0	; $028E80
	cmpi.w	#$20,d0	; $028E84
	bcc.s	locret_028E10	; $028E88
	move.w	$10(a0),d0	; $028E8A
	addi.w	#$10,d0	; $028E8E
	move.w	d0,$10(a1)	; $028E92
	move.w	#$0,$18(a1)	; $028E96
	move.w	#$0,$1A(a1)	; $028E9C
	move.w	#$0,$1C(a1)	; $028EA2
	bset	#$1,$2A(a1)	; $028EA8
	move.b	#$0,$40(a1)	; $028EAE
	bclr	#$3,$2A(a1)	; $028EB4
	bclr	#$2,$2A(a1)	; $028EBA
	move.b	#$0,$20(a1)	; $028EC0
	bclr	d6,$2A(a0)	; $028EC6
	move.b	#$20,(a4)	; $028ECA
	rts	; $028ECE
loc_028ED0:
	move.w	$10(a1),d0	; $028ED0
	sub.w	$10(a0),d0	; $028ED4
	neg.w	d0	; $028ED8
	cmpi.w	#$20,d0	; $028EDA
	bcc.w	locret_028E10	; $028EDE
	move.w	$10(a0),d0	; $028EE2
	subi.w	#$10,d0	; $028EE6
	move.w	d0,$10(a1)	; $028EEA
	move.w	#$0,$18(a1)	; $028EEE
	move.w	#$0,$1A(a1)	; $028EF4
	move.w	#$0,$1C(a1)	; $028EFA
	bset	#$1,$2A(a1)	; $028F00
	move.b	#$0,$40(a1)	; $028F06
	bclr	#$3,$2A(a1)	; $028F0C
	bclr	#$2,$2A(a1)	; $028F12
	move.b	#$0,$20(a1)	; $028F18
	bclr	d6,$2A(a0)	; $028F1E
	move.b	#$20,(a4)	; $028F22
	rts	; $028F26
byte_028F28:
	dc.b $11,$11,$11,$11,$11,$11,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A	; $028F28 data
	dc.b $1B,$1C,$1D,$1E,$1F,$20,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21	; $028F38 data
	dc.b $21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21,$21	; $028F48 data
Map_LBZSpinLauncher:
	dc.b $00,$02	; $028F54 data
Frame_227BC4:
	dc.b $00,$07,$E0,$04,$00,$0C,$FF,$F0,$E0,$0D,$00,$0E,$00,$00,$E8,$0C	; $028F56 data
	dc.b $00,$16,$FF,$E0,$F0,$0D,$00,$1A,$FF,$E0,$F0,$0D,$00,$22,$00,$00	; $028F66 data
	dc.b $00,$0D,$10,$1A,$FF,$E0,$00,$0D,$10,$22,$00,$00	; $028F76 data
Obj_LBZLoweringGrapple:
	move.b	#$4,$4(a0)	; $028F82
	move.b	#$10,$7(a0)	; $028F88
	move.w	#$80,$8(a0)	; $028F8E
	move.b	#$80,$6(a0)	; $028F94
	move.w	$14(a0),$3C(a0)	; $028F9A
	move.l	#$2914E,$C(a0)	; $028FA0
	move.w	#$42EA,$A(a0)	; $028FA8
	move.b	$2C(a0),d0	; $028FAE
	andi.w	#$7F,d0	; $028FB2
	lsl.w	#3,d0	; $028FB6
	move.w	d0,$2E(a0)	; $028FB8
	move.w	#$2,$3A(a0)	; $028FBC
	move.b	$2C(a0),d0	; $028FC2
	bpl.s	loc_028FE2	; $028FC6
	move.w	$2E(a0),d0	; $028FC8
	move.w	d0,$38(a0)	; $028FCC
	move.b	#$1,$36(a0)	; $028FD0
	add.w	d0,$14(a0)	; $028FD6
	lsr.w	#4,d0	; $028FDA
	addq.w	#1,d0	; $028FDC
	move.b	d0,$22(a0)	; $028FDE
loc_028FE2:
	move.l	#loc_028FE8,(a0)	; $028FE2
loc_028FE8:
	tst.b	$36(a0)	; $028FE8
	beq.s	loc_028FF6	; $028FEC
	tst.w	$30(a0)	; $028FEE
	bne.s	loc_02900C	; $028FF2
	bra.s	loc_028FFC	; $028FF4
loc_028FF6:
	tst.w	$30(a0)	; $028FF6
	beq.s	loc_02900C	; $028FFA
loc_028FFC:
	move.w	$38(a0),d2	; $028FFC
	cmp.w	$2E(a0),d2	; $029000
	beq.s	loc_029030	; $029004
	add.w	$3A(a0),d2	; $029006
	bra.s	loc_029016	; $02900A
loc_02900C:
	move.w	$38(a0),d2	; $02900C
	beq.s	loc_029030	; $029010
	sub.w	$3A(a0),d2	; $029012
loc_029016:
	move.w	d2,$38(a0)	; $029016
	move.w	$3C(a0),d0	; $02901A
	add.w	d2,d0	; $02901E
	move.w	d0,$14(a0)	; $029020
	move.w	d2,d0	; $029024
	beq.s	loc_02902C	; $029026
	lsr.w	#4,d0	; $029028
	addq.w	#1,d0	; $02902A
loc_02902C:
	move.b	d0,$22(a0)	; $02902C
loc_029030:
	lea	$30(a0),a2	; $029030
	lea	(PLAYER_1).w,a1	; $029034
	move.w	(CTRL_1_HELD).w,d0	; $029038
	bsr.w	sub_029054	; $02903C
	lea	(PLAYER_2).w,a1	; $029040
	addq.w	#1,a2	; $029044
	move.w	(CTRL_2_HELD).w,d0	; $029046
	bsr.w	sub_029054	; $02904A
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02904E
sub_029054:
	tst.b	(a2)	; $029054
	beq.w	loc_0290CC	; $029056
	tst.b	$4(a1)	; $02905A
	bpl.s	loc_0290B0	; $02905E
	cmpi.b	#$4,$5(a1)	; $029060
	bcc.s	loc_0290B0	; $029066
	andi.b	#$70,d0	; $029068
	beq.w	loc_0290BE	; $02906C
	clr.b	$2E(a1)	; $029070
	clr.b	(a2)	; $029074
	move.b	#$12,$2(a2)	; $029076
	andi.w	#$F00,d0	; $02907C
	beq.w	loc_02908A	; $029080
	move.b	#$3C,$2(a2)	; $029084
loc_02908A:
	btst	#$A,d0	; $02908A
	beq.s	loc_029096	; $02908E
	move.w	#$FE00,$18(a1)	; $029090
loc_029096:
	btst	#$B,d0	; $029096
	beq.s	loc_0290A2	; $02909A
	move.w	#$200,$18(a1)	; $02909C
loc_0290A2:
	move.w	#$FC80,$1A(a1)	; $0290A2
	bset	#$1,$2A(a1)	; $0290A8
	rts	; $0290AE
loc_0290B0:
	clr.b	$2E(a1)	; $0290B0
	clr.b	(a2)	; $0290B4
	move.b	#$3C,$2(a2)	; $0290B6
	rts	; $0290BC
loc_0290BE:
	move.w	$14(a0),$14(a1)	; $0290BE
	addi.w	#$94,$14(a1)	; $0290C4
	rts	; $0290CA
loc_0290CC:
	tst.b	$2(a2)	; $0290CC
	beq.s	loc_0290DA	; $0290D0
	subq.b	#1,$2(a2)	; $0290D2
	bne.w	locret_02914C	; $0290D6
loc_0290DA:
	move.w	$10(a1),d0	; $0290DA
	sub.w	$10(a0),d0	; $0290DE
	addi.w	#$10,d0	; $0290E2
	cmpi.w	#$20,d0	; $0290E6
	bcc.w	locret_02914C	; $0290EA
	move.w	$14(a1),d1	; $0290EE
	sub.w	$14(a0),d1	; $0290F2
	subi.w	#$88,d1	; $0290F6
	cmpi.w	#$18,d1	; $0290FA
	bcc.w	locret_02914C	; $0290FE
	tst.b	$2E(a1)	; $029102
	bmi.s	locret_02914C	; $029106
	cmpi.b	#$4,$5(a1)	; $029108
	bcc.s	locret_02914C	; $02910E
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $029110
	bne.s	locret_02914C	; $029114
	clr.w	$18(a1)	; $029116
	clr.w	$1A(a1)	; $02911A
	clr.w	$1C(a1)	; $02911E
	move.w	$10(a0),$10(a1)	; $029122
	move.w	$14(a0),$14(a1)	; $029128
	addi.w	#$94,$14(a1)	; $02912E
	move.b	#$14,$20(a1)	; $029134
	move.b	#$1,$2E(a1)	; $02913A
	move.b	#$1,(a2)	; $029140
	moveq	#$5B,d0	; $029144
	jsr	(loc_00160A).l	; $029146
locret_02914C:
	rts	; $02914C
Map_LBZLoweringGrapple:
	dc.b $00,$1E,$00,$32,$00,$4C,$00,$6C,$00,$92,$00,$BE,$00,$F0,$01,$28	; $02914E data
	dc.b $01,$66,$01,$AA,$01,$F4,$02,$44,$02,$9A,$02,$F6,$02,$F6	; $02915E data
Frame_227DDA:
	dc.b $00,$03,$50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05	; $02916C data
	dc.b $E1,$4E,$FF,$F8	; $02917C data
Frame_227DEE:
	dc.b $00,$04,$40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05	; $029180 data
	dc.b $E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $029190 data
Frame_227E08:
	dc.b $00,$05,$30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05	; $02919A data
	dc.b $00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $0291AA data
Frame_227E28:
	dc.b $00,$06,$20,$05,$00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05	; $0291BA data
	dc.b $00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8	; $0291CA data
	dc.b $70,$05,$E1,$4E,$FF,$F8	; $0291DA data
Frame_227E4E:
	dc.b $00,$07,$10,$05,$00,$3A,$FF,$F8,$20,$05,$00,$3A,$FF,$F8,$30,$05	; $0291E0 data
	dc.b $00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8	; $0291F0 data
	dc.b $60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $029200 data
Frame_227E7A:
	dc.b $00,$08,$00,$05,$00,$3A,$FF,$F8,$10,$05,$00,$3A,$FF,$F8,$20,$05	; $02920C data
	dc.b $00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8	; $02921C data
	dc.b $50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E	; $02922C data
	dc.b $FF,$F8	; $02923C data
Frame_227EAC:
	dc.b $00,$09,$F0,$05,$00,$3A,$FF,$F8,$00,$05,$00,$3A,$FF,$F8,$10,$05	; $02923E data
	dc.b $00,$3A,$FF,$F8,$20,$05,$00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8	; $02924E data
	dc.b $40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49	; $02925E data
	dc.b $FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $02926E data
Frame_227EE4:
	dc.b $00,$0A,$E0,$05,$00,$3A,$FF,$F8,$F0,$05,$00,$3A,$FF,$F8,$00,$05	; $029276 data
	dc.b $00,$3A,$FF,$F8,$10,$05,$00,$3A,$FF,$F8,$20,$05,$00,$3A,$FF,$F8	; $029286 data
	dc.b $30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A	; $029296 data
	dc.b $FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $0292A6 data
Frame_227F22:
	dc.b $00,$0B,$D0,$05,$00,$3A,$FF,$F8,$E0,$05,$00,$3A,$FF,$F8,$F0,$05	; $0292B4 data
	dc.b $00,$3A,$FF,$F8,$00,$05,$00,$3A,$FF,$F8,$10,$05,$00,$3A,$FF,$F8	; $0292C4 data
	dc.b $20,$05,$00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A	; $0292D4 data
	dc.b $FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05	; $0292E4 data
	dc.b $E1,$4E,$FF,$F8	; $0292F4 data
Frame_227F66:
	dc.b $00,$0C,$C0,$05,$00,$3A,$FF,$F8,$D0,$05,$00,$3A,$FF,$F8,$E0,$05	; $0292F8 data
	dc.b $00,$3A,$FF,$F8,$F0,$05,$00,$3A,$FF,$F8,$00,$05,$00,$3A,$FF,$F8	; $029308 data
	dc.b $10,$05,$00,$3A,$FF,$F8,$20,$05,$00,$3A,$FF,$F8,$30,$05,$00,$3A	; $029318 data
	dc.b $FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05	; $029328 data
	dc.b $E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $029338 data
Frame_227FB0:
	dc.b $00,$0D,$B0,$05,$00,$3A,$FF,$F8,$C0,$05,$00,$3A,$FF,$F8,$D0,$05	; $029342 data
	dc.b $00,$3A,$FF,$F8,$E0,$05,$00,$3A,$FF,$F8,$F0,$05,$00,$3A,$FF,$F8	; $029352 data
	dc.b $00,$05,$00,$3A,$FF,$F8,$10,$05,$00,$3A,$FF,$F8,$20,$05,$00,$3A	; $029362 data
	dc.b $FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05	; $029372 data
	dc.b $00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $029382 data
Frame_228000:
	dc.b $00,$0E,$A0,$05,$00,$3A,$FF,$F8,$B0,$05,$00,$3A,$FF,$F8,$C0,$05	; $029392 data
	dc.b $00,$3A,$FF,$F8,$D0,$05,$00,$3A,$FF,$F8,$E0,$05,$00,$3A,$FF,$F8	; $0293A2 data
	dc.b $F0,$05,$00,$3A,$FF,$F8,$00,$05,$00,$3A,$FF,$F8,$10,$05,$00,$3A	; $0293B2 data
	dc.b $FF,$F8,$20,$05,$00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05	; $0293C2 data
	dc.b $00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8	; $0293D2 data
	dc.b $70,$05,$E1,$4E,$FF,$F8	; $0293E2 data
Frame_228056:
	dc.b $00,$0F,$90,$05,$00,$3A,$FF,$F8,$A0,$05,$00,$3A,$FF,$F8,$B0,$05	; $0293E8 data
	dc.b $00,$3A,$FF,$F8,$C0,$05,$00,$3A,$FF,$F8,$D0,$05,$00,$3A,$FF,$F8	; $0293F8 data
	dc.b $E0,$05,$00,$3A,$FF,$F8,$F0,$05,$00,$3A,$FF,$F8,$00,$05,$00,$3A	; $029408 data
	dc.b $FF,$F8,$10,$05,$00,$3A,$FF,$F8,$20,$05,$00,$3A,$FF,$F8,$30,$05	; $029418 data
	dc.b $00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8,$50,$05,$00,$3A,$FF,$F8	; $029428 data
	dc.b $60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E,$FF,$F8	; $029438 data
Frame_2280B2:
	dc.b $00,$10,$80,$05,$00,$3A,$FF,$F8,$90,$05,$00,$3A,$FF,$F8,$A0,$05	; $029444 data
	dc.b $00,$3A,$FF,$F8,$B0,$05,$00,$3A,$FF,$F8,$C0,$05,$00,$3A,$FF,$F8	; $029454 data
	dc.b $D0,$05,$00,$3A,$FF,$F8,$E0,$05,$00,$3A,$FF,$F8,$F0,$05,$00,$3A	; $029464 data
	dc.b $FF,$F8,$00,$05,$00,$3A,$FF,$F8,$10,$05,$00,$3A,$FF,$F8,$20,$05	; $029474 data
	dc.b $00,$3A,$FF,$F8,$30,$05,$00,$3A,$FF,$F8,$40,$05,$00,$3A,$FF,$F8	; $029484 data
	dc.b $50,$05,$00,$3A,$FF,$F8,$60,$05,$E1,$49,$FF,$F8,$70,$05,$E1,$4E	; $029494 data
	dc.b $FF,$F8	; $0294A4 data
Obj_MGZLBZSmashingPillar:
	move.l	#$295C8,$C(a0)	; $0294A6
	move.w	#$4455,$A(a0)	; $0294AE
	move.b	#$10,$7(a0)	; $0294B4
	move.b	#$10,$6(a0)	; $0294BA
	move.w	#$80,$8(a0)	; $0294C0
	cmpi.b	#$2,(CURRENT_ZONE).w	; $0294C6
	bne.s	loc_0294EE	; $0294CC
	move.l	#$295D8,$C(a0)	; $0294CE
	move.w	#$4001,$A(a0)	; $0294D6
	move.b	#$20,$7(a0)	; $0294DC
	move.b	#$28,$6(a0)	; $0294E2
	move.w	#$280,$8(a0)	; $0294E8
loc_0294EE:
	move.b	#$4,$4(a0)	; $0294EE
	move.w	$14(a0),$30(a0)	; $0294F4
	moveq	#$0,d0	; $0294FA
	move.b	$2C(a0),d0	; $0294FC
	lsl.w	#3,d0	; $029500
	move.w	d0,$38(a0)	; $029502
	move.l	#loc_02950C,(a0)	; $029506
loc_02950C:
	tst.b	$32(a0)	; $02950C
	bne.s	loc_029558	; $029510
	move.w	$1A(a0),d0	; $029512
	addi.w	#$80,$1A(a0)	; $029516
	ext.l	d0	; $02951C
	lsl.l	#8,d0	; $02951E
	add.l	d0,$34(a0)	; $029520
	move.w	$34(a0),d2	; $029524
	cmp.w	$38(a0),d2	; $029528
	bcs.s	loc_02956C	; $02952C
	clr.w	$1A(a0)	; $02952E
	move.w	$38(a0),$34(a0)	; $029532
	move.b	#$1,$32(a0)	; $029538
	tst.b	$4(a0)	; $02953E
	bpl.s	loc_02956C	; $029542
	moveq	#$5F,d0	; $029544
	cmpi.b	#$2,(CURRENT_ZONE).w	; $029546
	beq.s	loc_029550	; $02954C
	moveq	#-$6A,d0	; $02954E
loc_029550:
	jsr	(loc_00160A).l	; $029550
	bra.s	loc_02956C	; $029556
loc_029558:
	move.w	$34(a0),d2	; $029558
	beq.s	loc_029566	; $02955C
	subq.w	#1,d2	; $02955E
	move.w	d2,$34(a0)	; $029560
	bra.s	loc_02956C	; $029564
loc_029566:
	move.b	#$0,$32(a0)	; $029566
loc_02956C:
	move.w	$30(a0),d0	; $02956C
	add.w	$34(a0),d0	; $029570
	move.w	d0,$14(a0)	; $029574
	moveq	#$0,d1	; $029578
	move.b	$7(a0),d1	; $02957A
	addi.w	#$B,d1	; $02957E
	moveq	#$0,d2	; $029582
	move.b	$6(a0),d2	; $029584
	move.w	d2,d3	; $029588
	addq.w	#1,d3	; $02958A
	move.w	$10(a0),d4	; $02958C
	jsr	(SolidObjectFull).l	; $029590
	swap	d6	; $029596
	andi.w	#$C,d6	; $029598
	bne.s	loc_0295A4	; $02959C
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02959E
loc_0295A4:
	move.b	d6,d0	; $0295A4
	andi.b	#$4,d0	; $0295A6
	beq.s	loc_0295B4	; $0295AA
	lea	(PLAYER_1).w,a1	; $0295AC
	bsr.w	sub_023C7E	; $0295B0
loc_0295B4:
	andi.b	#$8,d6	; $0295B4
	beq.s	loc_0295C2	; $0295B8
	lea	(PLAYER_2).w,a1	; $0295BA
	bsr.w	sub_023C7E	; $0295BE
loc_0295C2:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $0295C2
Map_LBZSmashingSpikes:
	dc.b $00,$02	; $0295C8 data
Frame_228238:
	dc.b $00,$02,$F0,$07,$00,$2F,$FF,$FC,$F0,$03,$00,$2F,$FF,$F4	; $0295CA data
Map_MGZSmashingPillar:
	dc.b $00,$02	; $0295D8 data
Frame_228248:
	dc.b $00,$0A,$D8,$0E,$20,$38,$FF,$E0,$D8,$0E,$28,$38,$00,$00,$F0,$0C	; $0295DA data
	dc.b $00,$44,$FF,$E0,$F0,$0C,$08,$44,$00,$00,$F8,$0E,$20,$38,$FF,$E0	; $0295EA data
	dc.b $F8,$0E,$28,$38,$00,$00,$10,$0C,$00,$44,$FF,$E0,$10,$0C,$08,$44	; $0295FA data
	dc.b $00,$00,$18,$09,$C0,$48,$FF,$E8,$18,$09,$C8,$48,$00,$00	; $02960A data
Obj_LBZGateLaser:
	move.l	#$29726,$C(a0)	; $029618
	move.w	#$42EA,$A(a0)	; $029620
	move.b	#$1C,$7(a0)	; $029626
	move.b	#$4,$6(a0)	; $02962C
	ori.b	#$4,$4(a0)	; $029632
	move.w	#$180,$8(a0)	; $029638
	moveq	#$0,d0	; $02963E
	move.b	$2C(a0),d0	; $029640
	move.w	d0,d1	; $029644
	andi.w	#$F,d0	; $029646
	lsl.w	#3,d0	; $02964A
	add.w	$14(a0),d0	; $02964C
	move.w	d0,$2E(a0)	; $029650
	lsr.b	#1,d1	; $029654
	andi.w	#$78,d1	; $029656
	addq.w	#8,d1	; $02965A
	move.w	d1,$32(a0)	; $02965C
	move.l	#loc_029666,(a0)	; $029660
loc_029666:
	subq.w	#1,$30(a0)	; $029666
	bpl.s	loc_0296AA	; $02966A
	move.w	$32(a0),$30(a0)	; $02966C
	jsr	(Create_New_Sprite3_01B458).l	; $029672
	bne.w	loc_0296AA	; $029678
	bsr.s	sub_0296B0	; $02967C
	jsr	(Create_New_Sprite3_01B458).l	; $02967E
	bne.w	loc_0296AA	; $029684
	bsr.s	sub_0296B0	; $029688
	move.w	#$80,$8(a1)	; $02968A
	move.b	#$2,$22(a1)	; $029690
	move.b	#$98,$28(a1)	; $029696
	move.l	#loc_0296F6,(a1)	; $02969C
	moveq	#-$58,d0	; $0296A2
	jsr	(loc_00160A).l	; $0296A4
loc_0296AA:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $0296AA
sub_0296B0:
	move.l	#loc_0296FC,(a1)	; $0296B0
	move.w	$10(a0),$10(a1)	; $0296B6
	move.w	$14(a0),$14(a1)	; $0296BC
	move.w	$2E(a0),$2E(a1)	; $0296C2
	move.l	#$29726,$C(a1)	; $0296C8
	move.w	#$42EA,$A(a1)	; $0296D0
	move.b	#$1C,$7(a1)	; $0296D6
	move.b	#$4,$6(a1)	; $0296DC
	move.b	$4(a0),$4(a1)	; $0296E2
	move.b	#$1,$22(a1)	; $0296E8
	move.w	#$180,$8(a1)	; $0296EE
	rts	; $0296F4
loc_0296F6:
	jsr	(Add_SpriteToCollisionResponseList).l	; $0296F6
loc_0296FC:
	move.b	($FFFFFE05).w,d0	; $0296FC
	andi.b	#$1,d0	; $029700
	bne.s	loc_02970C	; $029704
	bchg	#$1,$4(a0)	; $029706
loc_02970C:
	move.w	$14(a0),d0	; $02970C
	addq.w	#4,$14(a0)	; $029710
	cmp.w	$2E(a0),d0	; $029714
	bcs.s	loc_029720	; $029718
	move.w	#$7FF0,$10(a0)	; $02971A
loc_029720:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $029720
Map_LBZGateLaser:
	dc.b $00,$06,$00,$14,$00,$1C	; $029726 data
Frame_22839A:
	dc.b $00,$02,$FC,$0C,$00,$36,$FF,$E4,$FC,$08,$00,$36,$00,$04	; $02972C data
Frame_2283A8:
	dc.b $00,$01,$FC,$0C,$00,$36,$FF,$E4	; $02973A data
Frame_2283B0:
	dc.b $00,$01,$FC,$08,$00,$36,$00,$04	; $029742 data
Obj_LBZAlarm:
	move.b	#$4,$4(a0)	; $02974A
	move.b	#$10,$7(a0)	; $029750
	move.b	#$10,$6(a0)	; $029756
	move.w	#$280,$8(a0)	; $02975C
	move.b	#$D7,$28(a0)	; $029762
	move.l	#loc_02976E,(a0)	; $029768
loc_02976E:
	tst.w	$30(a0)	; $02976E
	beq.s	loc_029782	; $029772
	subq.w	#1,$30(a0)	; $029774
	bne.s	loc_0297DA	; $029778
	move.w	#$0,($FFFFF7F4).w	; $02977A
	bra.s	loc_029800	; $029780
loc_029782:
	tst.b	$29(a0)	; $029782
	beq.s	loc_029800	; $029786
	clr.b	$29(a0)	; $029788
	move.w	#$81,$30(a0)	; $02978C
	move.w	#$1,($FFFFF7F4).w	; $029792
	btst	#$0,$2C(a0)	; $029798
	bne.s	locret_0297D8	; $02979E
sub_0297A0:
	jsr	(Create_New_Sprite3_01B458).l	; $0297A0
	bne.s	locret_0297D8	; $0297A6
	move.l	#$5B608,(a1)	; $0297A8
	lea	(PLAYER_1).w,a2	; $0297AE
	move.w	$10(a2),$10(a1)	; $0297B2
	move.w	$14(a2),$14(a1)	; $0297B8
	move.b	$2C(a0),d0	; $0297BE
	add.w	d0,d0	; $0297C2
	add.w	d0,d0	; $0297C4
	andi.w	#$C,d0	; $0297C6
	move.l	word_02980C(pc,d0.w),d0	; $0297CA
	add.w	d0,$14(a1)	; $0297CE
	swap	d0	; $0297D2
	add.w	d0,$10(a1)	; $0297D4
locret_0297D8:
	rts	; $0297D8
loc_0297DA:
	btst	#$0,$2C(a0)	; $0297DA
	beq.s	loc_0297EC	; $0297E0
	cmpi.w	#$41,$30(a0)	; $0297E2
	bne.s	loc_0297EC	; $0297E8
	bsr.s	sub_0297A0	; $0297EA
loc_0297EC:
	move.w	$30(a0),d0	; $0297EC
	andi.b	#$1F,d0	; $0297F0
	bne.s	locret_0297FE	; $0297F4
	moveq	#-$7A,d0	; $0297F6
	jsr	(loc_00160A).l	; $0297F8
locret_0297FE:
	rts	; $0297FE
loc_029800:
	jsr	(Add_SpriteToCollisionResponseList).l	; $029800
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $029806
word_02980C:
	dc.b $00,$C0,$FF,$A0,$00,$C0,$FF,$A0,$FF,$40,$FF,$A0,$FF,$40,$FF,$A0	; $02980C data
Obj_LBZUnusedForceFall:
	move.b	#$4,$4(a0)	; $02981C
	move.b	#$10,$7(a0)	; $029822
	move.b	#$80,$6(a0)	; $029828
	move.b	#$0,$8(a0)	; $02982E
	moveq	#$0,d0	; $029834
	move.b	$2C(a0),d0	; $029836
	lsl.w	#3,d0	; $02983A
	move.w	d0,$2E(a0)	; $02983C
	move.l	#loc_029846,(a0)	; $029840
loc_029846:
	move.w	$10(a0),d1	; $029846
	move.w	d1,d2	; $02984A
	subi.w	#$10,d1	; $02984C
	addi.w	#$10,d2	; $029850
	move.w	$14(a0),d3	; $029854
	move.w	d3,d4	; $029858
	sub.w	$2E(a0),d3	; $02985A
	add.w	$2E(a0),d4	; $02985E
	lea	(PLAYER_1).w,a1	; $029862
	bsr.s	sub_029874	; $029866
	lea	(PLAYER_2).w,a1	; $029868
	bsr.s	sub_029874	; $02986C
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02986E
sub_029874:
	move.w	$10(a1),d0	; $029874
	cmp.w	d1,d0	; $029878
	bcs.s	locret_0298C4	; $02987A
	cmp.w	d2,d0	; $02987C
	bcc.s	locret_0298C4	; $02987E
	move.w	$14(a1),d0	; $029880
	cmp.w	d3,d0	; $029884
	bcs.s	locret_0298C4	; $029886
	cmp.w	d4,d0	; $029888
	bcc.s	locret_0298C4	; $02988A
	cmpi.b	#$1A,$20(a1)	; $02988C
	beq.s	locret_0298C4	; $029892
	move.w	#$0,$18(a1)	; $029894
	move.w	#$400,$1A(a1)	; $02989A
	move.w	#$0,$1C(a1)	; $0298A0
	bset	#$1,$2A(a1)	; $0298A6
	move.b	#$0,$40(a1)	; $0298AC
	bclr	#$3,$2A(a1)	; $0298B2
	bclr	#$2,$2A(a1)	; $0298B8
	move.b	#$1A,$20(a1)	; $0298BE
locret_0298C4:
	rts	; $0298C4
Obj_AutomaticTunnelDelayed:
	subq.b	#1,$24(a0)	; $0298C6
	bmi.s	loc_0298CE	; $0298CA
	rts	; $0298CC
loc_0298CE:
	move.b	#$0,$24(a0)	; $0298CE
Obj_AutomaticTunnel:
	ori.b	#$4,$4(a0)	; $0298D4
	move.b	#$10,$7(a0)	; $0298DA
	move.w	#$280,$8(a0)	; $0298E0
	move.l	#loc_0298EC,(a0)	; $0298E6
loc_0298EC:
	lea	(PLAYER_1).w,a1	; $0298EC
	lea	$30(a0),a4	; $0298F0
	bsr.s	sub_029912	; $0298F4
	lea	(PLAYER_2).w,a1	; $0298F6
	lea	$3A(a0),a4	; $0298FA
	bsr.s	sub_029912	; $0298FE
	move.b	$30(a0),d0	; $029900
	add.b	$3A(a0),d0	; $029904
	beq.s	loc_02990C	; $029908
	rts	; $02990A
loc_02990C:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02990C
sub_029912:
	moveq	#$0,d0	; $029912
	move.b	(a4),d0	; $029914
	move.w	AutoTunnel_Index(pc,d0.w),d0	; $029916
	jmp	AutoTunnel_Index(pc,d0.w)	; $02991A
AutoTunnel_Index:
	dc.w Obj_AutoTunnelInit-AutoTunnel_Index	; $02991E
	dc.w Obj_AutoTunnelRun-AutoTunnel_Index	; $029920
	dc.w Obj_AutoTunnelLastMove-AutoTunnel_Index	; $029922
Obj_AutoTunnelInit:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $029924
	bne.w	locret_0299D6	; $029928
	move.w	$10(a1),d0	; $02992C
	sub.w	$10(a0),d0	; $029930
	addi.w	#$10,d0	; $029934
	cmpi.w	#$20,d0	; $029938
	bcc.w	locret_0299D6	; $02993C
	move.w	$14(a1),d1	; $029940
	sub.w	$14(a0),d1	; $029944
	addi.w	#$18,d1	; $029948
	cmpi.w	#$28,d1	; $02994C
	bcc.w	locret_0299D6	; $029950
	tst.b	$2E(a1)	; $029954
	bne.s	locret_0299D6	; $029958
	addq.b	#2,(a4)	; $02995A
	move.b	#$81,$2E(a1)	; $02995C
	move.b	#$2,$20(a1)	; $029962
	clr.b	$40(a1)	; $029968
	move.w	#$800,$1C(a1)	; $02996C
	move.w	#$0,$18(a1)	; $029972
	move.w	#$0,$1A(a1)	; $029978
	bclr	#$5,$2A(a0)	; $02997E
	bclr	#$5,$2A(a1)	; $029984
	bset	#$1,$2A(a1)	; $02998A
	move.w	$10(a0),$10(a1)	; $029990
	move.w	$14(a0),$14(a1)	; $029996
	clr.b	$1(a4)	; $02999C
	bsr.w	AutoTunnel_GetPath	; $0299A0
	moveq	#$3C,d0	; $0299A4
	jsr	(loc_00160A).l	; $0299A6
	btst	#$5,$2C(a0)	; $0299AC
	beq.s	locret_0299D6	; $0299B2
	tst.b	(CURRENT_ACT).w	; $0299B4
	beq.s	locret_0299D6	; $0299B8
	bclr	#$4,$2B(a1)	; $0299BA
	beq.s	loc_0299C8	; $0299C0
	bclr	#$0,$2B(a1)	; $0299C2
loc_0299C8:
	bclr	#$5,$2B(a1)	; $0299C8
	beq.s	locret_0299D6	; $0299CE
	bclr	#$0,$2B(a1)	; $0299D0
locret_0299D6:
	rts	; $0299D6
Obj_AutoTunnelRun:
	subq.b	#1,$2(a4)	; $0299D8
	bhi.w	loc_029A6C	; $0299DC
	movea.l	$6(a4),a2	; $0299E0
	move.w	(a2)+,d4	; $0299E4
	move.w	d4,$10(a1)	; $0299E6
	move.w	(a2)+,d5	; $0299EA
	move.w	d5,$14(a1)	; $0299EC
	tst.b	$2C(a0)	; $0299F0
	bpl.s	loc_0299F8	; $0299F4
	subq.w	#8,a2	; $0299F6
loc_0299F8:
	move.l	a2,$6(a4)	; $0299F8
	subq.w	#4,$4(a4)	; $0299FC
	beq.s	loc_029A0E	; $029A00
	move.w	(a2)+,d4	; $029A02
	move.w	(a2)+,d5	; $029A04
	move.w	#$1000,d2	; $029A06
	bra.w	AutoTunnel_CalcSpeed	; $029A0A
loc_029A0E:
	addq.b	#2,(a4)	; $029A0E
	move.b	#$2,$2(a4)	; $029A10
	andi.w	#$FFF,$14(a1)	; $029A16
	btst	#$6,$2C(a0)	; $029A1C
	bne.s	loc_029A30	; $029A22
	move.w	#$0,$18(a1)	; $029A24
	move.w	#$0,$1A(a1)	; $029A2A
loc_029A30:
	moveq	#-$7F,d0	; $029A30
	jsr	(loc_00160A).l	; $029A32
	btst	#$5,$2C(a0)	; $029A38
	beq.s	loc_029A6C	; $029A3E
	movea.l	a1,a2	; $029A40
	jsr	(Create_New_Sprite3_01B458).l	; $029A42
	bne.w	loc_029A6A	; $029A48
	move.l	#Obj_TunnelExhaustControl,(a1)	; $029A4C
	move.w	$10(a2),$10(a1)	; $029A52
	move.w	$14(a2),$14(a1)	; $029A58
	move.w	$18(a2),$18(a1)	; $029A5E
	move.w	$1A(a2),$1A(a1)	; $029A64
loc_029A6A:
	movea.l	a2,a1	; $029A6A
loc_029A6C:
	move.l	$10(a1),d2	; $029A6C
	move.l	$14(a1),d3	; $029A70
	move.w	$18(a1),d0	; $029A74
	ext.l	d0	; $029A78
	asl.l	#8,d0	; $029A7A
	add.l	d0,d2	; $029A7C
	move.w	$1A(a1),d0	; $029A7E
	ext.l	d0	; $029A82
	asl.l	#8,d0	; $029A84
	add.l	d0,d3	; $029A86
	move.l	d2,$10(a1)	; $029A88
	move.l	d3,$14(a1)	; $029A8C
	rts	; $029A90
Obj_AutoTunnelLastMove:
	subq.b	#1,$2(a4)	; $029A92
	bne.s	loc_029A9E	; $029A96
	clr.b	$2E(a1)	; $029A98
	clr.b	(a4)	; $029A9C
loc_029A9E:
	addi.w	#$38,$1A(a1)	; $029A9E
	bra.s	loc_029A6C	; $029AA4
AutoTunnel_GetPath:
	move.b	$2C(a0),d0	; $029AA6
	bpl.s	loc_029ADA	; $029AAA
	andi.w	#$1F,d0	; $029AAC
	add.w	d0,d0	; $029AB0
	add.w	d0,d0	; $029AB2
	lea	(Data_0A0258).l,a2	; $029AB4
	movea.l	$0(a2,d0.w),a2	; $029ABA
	move.w	(a2)+,d0	; $029ABE
	subq.w	#4,d0	; $029AC0
	move.w	d0,$4(a4)	; $029AC2
	lea	$0(a2,d0.w),a2	; $029AC6
	move.w	(a2)+,d4	; $029ACA
	move.w	d4,$10(a1)	; $029ACC
	move.w	(a2)+,d5	; $029AD0
	move.w	d5,$14(a1)	; $029AD2
	subq.w	#8,a2	; $029AD6
	bra.s	loc_029B10	; $029AD8
loc_029ADA:
	cmpi.b	#$10,d0	; $029ADA
	bne.s	loc_029AEA	; $029ADE
	cmpi.w	#$2,(PLAYER_MODE).w	; $029AE0
	bne.s	loc_029AEA	; $029AE6
	moveq	#$0,d0	; $029AE8
loc_029AEA:
	andi.w	#$1F,d0	; $029AEA
	add.w	d0,d0	; $029AEE
	add.w	d0,d0	; $029AF0
	lea	(Data_0A0258).l,a2	; $029AF2
	movea.l	$0(a2,d0.w),a2	; $029AF8
	move.w	(a2)+,$4(a4)	; $029AFC
	subq.w	#4,$4(a4)	; $029B00
	move.w	(a2)+,d4	; $029B04
	move.w	d4,$10(a1)	; $029B06
	move.w	(a2)+,d5	; $029B0A
	move.w	d5,$14(a1)	; $029B0C
loc_029B10:
	move.l	a2,$6(a4)	; $029B10
	move.w	(a2)+,d4	; $029B14
	move.w	(a2)+,d5	; $029B16
	move.w	#$1000,d2	; $029B18
AutoTunnel_CalcSpeed:
	moveq	#$0,d0	; $029B1C
	move.w	d2,d3	; $029B1E
	move.w	d4,d0	; $029B20
	sub.w	$10(a1),d0	; $029B22
	bge.s	loc_029B2C	; $029B26
	neg.w	d0	; $029B28
	neg.w	d2	; $029B2A
loc_029B2C:
	moveq	#$0,d1	; $029B2C
	move.w	d5,d1	; $029B2E
	sub.w	$14(a1),d1	; $029B30
	bge.s	loc_029B3A	; $029B34
	neg.w	d1	; $029B36
	neg.w	d3	; $029B38
loc_029B3A:
	cmp.w	d0,d1	; $029B3A
	bcs.s	loc_029B6C	; $029B3C
	moveq	#$0,d1	; $029B3E
	move.w	d5,d1	; $029B40
	sub.w	$14(a1),d1	; $029B42
	swap	d1	; $029B46
	divs.w	d3,d1	; $029B48
	moveq	#$0,d0	; $029B4A
	move.w	d4,d0	; $029B4C
	sub.w	$10(a1),d0	; $029B4E
	beq.s	loc_029B58	; $029B52
	swap	d0	; $029B54
	divs.w	d1,d0	; $029B56
loc_029B58:
	move.w	d0,$18(a1)	; $029B58
	move.w	d3,$1A(a1)	; $029B5C
	tst.w	d1	; $029B60
	bpl.s	loc_029B66	; $029B62
	neg.w	d1	; $029B64
loc_029B66:
	move.w	d1,$2(a4)	; $029B66
	rts	; $029B6A
loc_029B6C:
	moveq	#$0,d0	; $029B6C
	move.w	d4,d0	; $029B6E
	sub.w	$10(a1),d0	; $029B70
	swap	d0	; $029B74
	divs.w	d2,d0	; $029B76
	moveq	#$0,d1	; $029B78
	move.w	d5,d1	; $029B7A
	sub.w	$14(a1),d1	; $029B7C
	beq.s	loc_029B86	; $029B80
	swap	d1	; $029B82
	divs.w	d0,d1	; $029B84
loc_029B86:
	move.w	d1,$1A(a1)	; $029B86
	move.w	d2,$18(a1)	; $029B8A
	tst.w	d0	; $029B8E
	bpl.s	loc_029B94	; $029B90
	neg.w	d0	; $029B92
loc_029B94:
	move.w	d0,$2(a4)	; $029B94
	rts	; $029B98
Obj_TunnelExhaustControl:
	move.l	#$29F8E,$C(a0)	; $029B9A
	move.w	#$42EA,$A(a0)	; $029BA2
	move.b	#$10,$7(a0)	; $029BA8
	move.b	#$10,$6(a0)	; $029BAE
	ori.b	#$4,$4(a0)	; $029BB4
	move.w	#$180,$8(a0)	; $029BBA
	tst.b	$2C(a0)	; $029BC0
	beq.s	loc_029BD0	; $029BC4
	move.l	#Obj_TunnelExContinuous,(a0)	; $029BC6
	bra.w	Obj_TunnelExContinuous	; $029BCC
loc_029BD0:
	move.w	#$3C,$30(a0)	; $029BD0
	tst.w	$1A(a0)	; $029BD6
	beq.s	loc_029BE6	; $029BDA
	bmi.s	loc_029BF8	; $029BDC
	move.w	#$6,$26(a0)	; $029BDE
	bra.s	loc_029BF8	; $029BE4
loc_029BE6:
	move.w	#$C,$26(a0)	; $029BE6
	tst.w	$18(a0)	; $029BEC
	bmi.s	loc_029BF8	; $029BF0
	move.w	#$12,$26(a0)	; $029BF2
loc_029BF8:
	tst.b	(CURRENT_ACT).w	; $029BF8
	bne.s	loc_029C08	; $029BFC
	move.l	#Obj_TunnelExSmoke,(a0)	; $029BFE
	bra.w	Obj_TunnelExSmoke	; $029C04
loc_029C08:
	move.l	#Obj_TunnelExhaustControlMain,(a0)	; $029C08
Obj_TunnelExhaustControlMain:
	subq.w	#1,$2E(a0)	; $029C0E
	bpl.s	loc_029C84	; $029C12
	move.w	#$3,$2E(a0)	; $029C14
	jsr	(Create_New_Sprite3_01B458).l	; $029C1A
	bne.w	loc_029C84	; $029C20
	move.l	#Obj_TunnelExhaustUp,(a1)	; $029C24
	move.w	$10(a0),$10(a1)	; $029C2A
	move.w	$14(a0),$14(a1)	; $029C30
	move.l	#$29F8E,$C(a1)	; $029C36
	move.w	#$42EA,$A(a1)	; $029C3E
	move.b	#$10,$7(a1)	; $029C44
	move.b	#$10,$6(a1)	; $029C4A
	move.w	#$380,$8(a1)	; $029C50
	move.w	$26(a0),d0	; $029C56
	cmpi.w	#$6,d0	; $029C5A
	bne.s	loc_029C66	; $029C5E
	move.l	#Obj_TunnelExhaustDown,(a1)	; $029C60
loc_029C66:
	lea	word_029C96(pc,d0.w),a2	; $029C66
	move.w	(a2)+,$18(a1)	; $029C6A
	move.w	(a2)+,$1A(a1)	; $029C6E
	move.b	(a2)+,$4(a1)	; $029C72
	move.b	(a2)+,$22(a1)	; $029C76
	bne.s	loc_029C84	; $029C7A
	move.l	#Obj_TunnelExhaustHorz,(a1)	; $029C7C
	bsr.s	sub_029CAE	; $029C82
loc_029C84:
	subq.w	#1,$30(a0)	; $029C84
	bpl.s	loc_029C90	; $029C88
	move.w	#$7FF0,$10(a0)	; $029C8A
loc_029C90:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $029C90
word_029C96:
	dc.b $00,$00,$FA,$00,$86,$01,$00,$00,$04,$00,$84,$01,$FA,$00,$00,$00	; $029C96 data
	dc.b $85,$00,$06,$00,$00,$00,$84,$00	; $029CA6 data
sub_029CAE:
	moveq	#$0,d0	; $029CAE
	move.w	$30(a0),d0	; $029CB0
	subi.w	#$3C,d0	; $029CB4
	neg.w	d0	; $029CB8
	lsl.w	#4,d0	; $029CBA
	tst.w	$18(a1)	; $029CBC
	bmi.s	loc_029CC4	; $029CC0
	neg.w	d0	; $029CC2
loc_029CC4:
	add.w	d0,$18(a1)	; $029CC4
	rts	; $029CC8
Obj_TunnelExhaustUp:
	move.b	($FFFFFE05).w,d0	; $029CCA
	andi.b	#$1,d0	; $029CCE
	bne.s	loc_029CDA	; $029CD2
	bchg	#$0,$4(a0)	; $029CD4
loc_029CDA:
	jsr	(MoveSprite_01A584).l	; $029CDA
	tst.b	$4(a0)	; $029CE0
	bmi.s	loc_029CF2	; $029CE4
	tst.w	$1A(a0)	; $029CE6
	bmi.s	loc_029CF2	; $029CEA
	move.w	#$7FF0,$10(a0)	; $029CEC
loc_029CF2:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $029CF2
Obj_TunnelExhaustDown:
	move.b	($FFFFFE05).w,d0	; $029CF8
	andi.b	#$1,d0	; $029CFC
	bne.s	loc_029D08	; $029D00
	bchg	#$0,$4(a0)	; $029D02
loc_029D08:
	jsr	(MoveSprite_01A584).l	; $029D08
	tst.b	$4(a0)	; $029D0E
	bmi.s	loc_029D22	; $029D12
	cmpi.w	#$C00,$1A(a0)	; $029D14
	blt.s	loc_029D22	; $029D1A
	move.w	#$7FF0,$10(a0)	; $029D1C
loc_029D22:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $029D22
Obj_TunnelExhaustHorz:
	move.b	($FFFFFE05).w,d0	; $029D28
	andi.b	#$1,d0	; $029D2C
	bne.s	loc_029D38	; $029D30
	bchg	#$1,$4(a0)	; $029D32
loc_029D38:
	jsr	(MoveSprite_01A584).l	; $029D38
	tst.b	$4(a0)	; $029D3E
	bmi.s	loc_029D52	; $029D42
	cmpi.w	#$600,$1A(a0)	; $029D44
	blt.s	loc_029D52	; $029D4A
	move.w	#$7FF0,$10(a0)	; $029D4C
loc_029D52:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $029D52
Obj_TunnelExContinuous:
	move.b	($FFFFFE05).w,d0	; $029D58
	andi.b	#$3,d0	; $029D5C
	bne.s	loc_029DBC	; $029D60
	jsr	(Create_New_Sprite3_01B458).l	; $029D62
	bne.w	loc_029DBC	; $029D68
	move.l	#Obj_TunnelExhaustTimed,(a1)	; $029D6C
	move.w	$10(a0),$10(a1)	; $029D72
	move.w	$14(a0),$14(a1)	; $029D78
	move.l	#$29F8E,$C(a1)	; $029D7E
	move.w	#$42EA,$A(a1)	; $029D86
	move.b	#$10,$7(a1)	; $029D8C
	move.b	#$10,$6(a1)	; $029D92
	move.w	#$380,$8(a1)	; $029D98
	move.w	#$0,$18(a1)	; $029D9E
	move.w	#$400,$1A(a1)	; $029DA4
	move.b	#$84,$4(a1)	; $029DAA
	move.b	#$1,$22(a1)	; $029DB0
	move.w	#$B,$2E(a1)	; $029DB6
loc_029DBC:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $029DBC
Obj_TunnelExhaustTimed:
	subq.w	#1,$2E(a0)	; $029DC2
	bpl.s	loc_029DD4	; $029DC6
	move.w	#$B,$2E(a0)	; $029DC8
	move.w	#$7FF0,$10(a0)	; $029DCE
loc_029DD4:
	move.b	($FFFFFE05).w,d0	; $029DD4
	andi.b	#$1,d0	; $029DD8
	bne.s	loc_029DE4	; $029DDC
	bchg	#$0,$4(a0)	; $029DDE
loc_029DE4:
	jsr	(MoveSprite_01A584).l	; $029DE4
	tst.b	$4(a0)	; $029DEA
	bmi.s	loc_029DF6	; $029DEE
	move.w	#$7FF0,$10(a0)	; $029DF0
loc_029DF6:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $029DF6
Obj_TunnelExSmoke:
	move.b	($FFFFFE05).w,d0	; $029DFC
	andi.b	#$3,d0	; $029E00
	bne.s	loc_029E2E	; $029E04
	jsr	(Create_New_Sprite3_01B458).l	; $029E06
	bne.w	loc_029E2E	; $029E0C
	move.l	#Obj_FireShield_Dissipate,(a1)	; $029E10
	move.w	$10(a0),$10(a1)	; $029E16
	move.w	$14(a0),$14(a1)	; $029E1C
	move.w	$18(a0),$18(a1)	; $029E22
	move.w	$1A(a0),$1A(a1)	; $029E28
loc_029E2E:
	subq.w	#1,$30(a0)	; $029E2E
	bpl.s	loc_029E3A	; $029E32
	move.w	#$7FF0,$10(a0)	; $029E34
loc_029E3A:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $029E3A
	move.l	#$29F8E,$C(a0)	; $029E40
	move.w	#$42EA,$A(a0)	; $029E48
	move.b	#$10,$7(a0)	; $029E4E
	move.b	#$10,$6(a0)	; $029E54
	ori.b	#$4,$4(a0)	; $029E5A
	move.w	#$180,$8(a0)	; $029E60
	move.w	#$78,$30(a0)	; $029E66
	move.l	#loc_029E72,(a0)	; $029E6C
loc_029E72:
	tst.b	$32(a0)	; $029E72
	bne.s	loc_029EEC	; $029E76
	subq.w	#1,$2E(a0)	; $029E78
	bpl.s	loc_029EEC	; $029E7C
	move.w	#$3,$2E(a0)	; $029E7E
	jsr	(Create_New_Sprite3_01B458).l	; $029E84
	bne.w	loc_029EEC	; $029E8A
	move.l	#loc_029F04,(a1)	; $029E8E
	move.w	$10(a0),$10(a1)	; $029E94
	move.w	$14(a0),$14(a1)	; $029E9A
	move.l	#$29F8E,$C(a1)	; $029EA0
	move.w	#$42EA,$A(a1)	; $029EA8
	move.b	#$10,$7(a1)	; $029EAE
	move.b	#$10,$6(a1)	; $029EB4
	move.w	#$380,$8(a1)	; $029EBA
	ori.b	#$4,$4(a1)	; $029EC0
	bset	#$0,$4(a1)	; $029EC6
	move.w	#$F800,$18(a1)	; $029ECC
	moveq	#$0,d0	; $029ED2
	move.b	$2C(a0),d0	; $029ED4
	addq.w	#1,d0	; $029ED8
	add.w	d0,d0	; $029EDA
	move.w	d0,$2E(a1)	; $029EDC
	addi.w	#$10,$10(a1)	; $029EE0
	move.b	#$C6,$28(a1)	; $029EE6
loc_029EEC:
	subq.w	#1,$30(a0)	; $029EEC
	bpl.s	loc_029EFE	; $029EF0
	move.w	#$78,$30(a0)	; $029EF2
	eori.b	#$FF,$32(a0)	; $029EF8
loc_029EFE:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $029EFE
loc_029F04:
	move.b	($FFFFFE05).w,d0	; $029F04
	andi.b	#$1,d0	; $029F08
	bne.s	loc_029F14	; $029F0C
	bchg	#$1,$4(a0)	; $029F0E
loc_029F14:
	jsr	(MoveSprite2_01A5A4).l	; $029F14
	subq.w	#1,$2E(a0)	; $029F1A
	bpl.s	loc_029F26	; $029F1E
	move.w	#$7FF0,$10(a0)	; $029F20
loc_029F26:
	move.b	$29(a0),d0	; $029F26
	beq.w	loc_029F4A	; $029F2A
	lea	(PLAYER_1).w,a1	; $029F2E
	bclr	#$0,$29(a0)	; $029F32
	beq.s	loc_029F3C	; $029F38
	bsr.s	sub_029F50	; $029F3A
loc_029F3C:
	lea	(PLAYER_2).w,a1	; $029F3C
	bclr	#$1,$29(a0)	; $029F40
	beq.s	loc_029F4A	; $029F46
	bsr.s	sub_029F50	; $029F48
loc_029F4A:
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $029F4A
sub_029F50:
	tst.b	$2E(a1)	; $029F50
	bne.s	locret_029F8C	; $029F54
	move.w	$14(a0),$14(a1)	; $029F56
	cmpi.w	#$F000,$18(a1)	; $029F5C
	beq.s	locret_029F8C	; $029F62
	move.b	#$1A,$20(a1)	; $029F64
	clr.b	$40(a1)	; $029F6A
	move.w	#$0,$1C(a1)	; $029F6E
	move.w	#$F000,$18(a1)	; $029F74
	move.w	#$0,$1A(a1)	; $029F7A
	bclr	#$5,$2A(a1)	; $029F80
	bset	#$1,$2A(a1)	; $029F86
locret_029F8C:
	rts	; $029F8C
Map_TunnelExhaust:
	dc.b $00,$04,$00,$0C	; $029F8E data
word_029F92:
	dc.b $00,$01,$F4,$0E,$00,$2A,$FF,$F0	; $029F92 data
word_029F9A:
	dc.b $00,$01,$F0,$0B,$00,$2A,$FF,$F4	; $029F9A data
Obj_LBZTubeElevator:
	move.l	#$2A536,$C(a0)	; $029FA2
	move.w	#$2455,$A(a0)	; $029FAA
	move.b	#$18,$7(a0)	; $029FB0
	move.b	#$30,$6(a0)	; $029FB6
	ori.b	#$4,$4(a0)	; $029FBC
	move.w	#$80,$8(a0)	; $029FC2
	move.w	$10(a0),$44(a0)	; $029FC8
	move.w	$14(a0),$46(a0)	; $029FCE
	btst	#$6,$2C(a0)	; $029FD4
	beq.s	loc_029FF0	; $029FDA
	move.b	#$0,$22(a0)	; $029FDC
	move.b	#$0,$26(a0)	; $029FE2
	move.l	#Obj_LBZTubeElevatorClosed,(a0)	; $029FE8
	bra.s	Obj_LBZTubeElevatorClosed	; $029FEE
loc_029FF0:
	jsr	(Create_New_Sprite3_01B458).l	; $029FF0
	bne.w	loc_02A03C	; $029FF6
	move.l	#loc_02A0F0,(a1)	; $029FFA

 if * <> $2A000
  fatal "Section size changed: General/Objects/Objects_028000.asm"
 endif
