; ROM $01140A-$0118E6 (end exclusive)
 if * <> $1140A
  fatal "Section start moved: General/Sprites/Sonic/Code_2P.asm"
 endif

Obj_Sonic2P:
	cmpa.w	#$B000,a0	; $01140A
	bne.s	loc_011438	; $01140E
	lea	(MAX_SPEED).w,a4	; $011410
	lea	(DISTANCE_FROM_TOP).w,a5	; $011414
	lea	(DUST).w,a6	; $011418
	move.b	($FFFFB082).w,d0	; $01141C
	cmp.b	$38(a0),d0	; $011420
	bne.s	loc_01142C	; $011424
	bchg	#$3,$4(a0)	; $011426
loc_01142C:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01142C
	beq.s	loc_011454	; $011430
	jmp	(Data_05CA74).l ; unresolved original control target $05CA74	; $011432
loc_011438:
	lea	(MAX_SPEED_P2).w,a4	; $011438
	lea	(DISTANCE_FROM_TOP_P2).w,a5	; $01143C
	lea	(DUST_P2).w,a6	; $011440
	move.b	($FFFFB038).w,d0	; $011444
	cmp.b	$38(a0),d0	; $011448
	bne.s	loc_011454	; $01144C
	bchg	#$4,$4(a0)	; $01144E
loc_011454:
	moveq	#$0,d0	; $011454
	move.b	$5(a0),d0	; $011456
	move.w	off_011462(pc,d0.w),d1	; $01145A
	jmp	off_011462(pc,d1.w)	; $01145E
off_011462:
	dc.w loc_01146E-off_011462	; $011462
	dc.w loc_011586-off_011462	; $011464
	dc.w loc_012E70-off_011462	; $011466
	dc.w loc_012F2C-off_011462	; $011468
	dc.w loc_013102-off_011462	; $01146A
	dc.w loc_013116-off_011462	; $01146C
loc_01146E:
	addq.b	#2,$5(a0)	; $01146E
	move.b	#$B,$1E(a0)	; $011472
	move.b	#$5,$1F(a0)	; $011478
	move.b	#$B,$44(a0)	; $01147E
	move.b	#$5,$45(a0)	; $011484
	move.w	#$100,$8(a0)	; $01148A
	move.b	#$C,$7(a0)	; $011490
	move.b	#$C,$6(a0)	; $011496
	move.b	#$4,$4(a0)	; $01149C
	lea	(Character_Speeds).l,a1	; $0114A2
	moveq	#$0,d0	; $0114A8
	move.b	$38(a0),d0	; $0114AA
	lsl.w	#3,d0	; $0114AE
	lea	$0(a1,d0.w),a1	; $0114B0
	move.w	(a1)+,(a4)	; $0114B4
	move.w	(a1)+,$2(a4)	; $0114B6
	move.w	(a1)+,$4(a4)	; $0114BA
	tst.b	(LAST_STAR_POST_HIT).w	; $0114BE
	bne.w	loc_01156A	; $0114C2
	move.b	#$C,$46(a0)	; $0114C6
	move.b	#$D,$47(a0)	; $0114CC
	cmpa.w	#$B000,a0	; $0114D2
	bne.s	loc_011522	; $0114D6
	move.w	#$680,$A(a0)	; $0114D8
	move.l	#$1C5300,$C(a0)	; $0114DE
	tst.b	$38(a0)	; $0114E6
	beq.s	loc_0114FA	; $0114EA
	move.l	#$1C5970,$C(a0)	; $0114EC
	addi.w	#$2000,$A(a0)	; $0114F4
loc_0114FA:
	cmpi.b	#$12,(CURRENT_ZONE).w	; $0114FA
	bne.s	loc_011508	; $011500
	ori.w	#$8000,$A(a0)	; $011502
loc_011508:
	move.w	$10(a0),(SAVED_X_POS).w	; $011508
	move.w	$14(a0),(SAVED_Y_POS).w	; $01150E
	move.w	$A(a0),(SAVED_ART_TILE).w	; $011514
	move.w	$46(a0),(SAVED_SOLID_BITS).w	; $01151A
	bra.s	loc_01156A	; $011520
loc_011522:
	move.w	#$6A0,$A(a0)	; $011522
	move.l	#$1C5300,$C(a0)	; $011528
	tst.b	$38(a0)	; $011530
	beq.s	loc_011544	; $011534
	move.l	#$1C5970,$C(a0)	; $011536
	addi.w	#$2000,$A(a0)	; $01153E
loc_011544:
	cmpi.b	#$12,(CURRENT_ZONE).w	; $011544
	bne.s	loc_011552	; $01154A
	ori.w	#$8000,$A(a0)	; $01154C
loc_011552:
	move.w	$10(a0),(SAVED2_X_POS).w	; $011552
	move.w	$14(a0),(SAVED2_Y_POS).w	; $011558
	move.w	$A(a0),(SAVED2_ART_TILE).w	; $01155E
	move.w	$46(a0),(SAVED2_SOLID_BITS).w	; $011564
loc_01156A:
	move.b	#$0,$30(a0)	; $01156A
	move.b	#$4,$31(a0)	; $011570
	move.b	#$0,(SUPER_SONIC_KNUX_FLAG).w	; $011576
	move.b	#$1E,$2C(a0)	; $01157C
	bsr.w	Reset_Player_Position_Array	; $011582
loc_011586:
	tst.w	($FFFFFFFA).w	; $011586
	beq.s	loc_0115A6	; $01158A
	cmpa.w	#$B000,a0	; $01158C
	bne.s	loc_0115A6	; $011590
	btst	#$4,(CTRL_1_PRESSED).w	; $011592
	beq.s	loc_0115A6	; $011598
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $01159A
	clr.b	(CTRL_1_LOCKED).w	; $0115A0
	rts	; $0115A4
loc_0115A6:
	cmpa.w	#$B000,a0	; $0115A6
	bne.s	loc_0115BA	; $0115AA
	tst.b	(CTRL_1_LOCKED).w	; $0115AC
	bne.s	loc_0115C6	; $0115B0
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $0115B2
	bra.s	loc_0115C6	; $0115B8
loc_0115BA:
	tst.b	(CTRL_2_LOCKED).w	; $0115BA
	bne.s	loc_0115C6	; $0115BE
	move.w	(CTRL_2_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $0115C0
loc_0115C6:
	bsr.w	Sonic_Display	; $0115C6
	btst	#$0,$2E(a0)	; $0115CA
	bne.s	loc_0115E4	; $0115D0
	moveq	#$0,d0	; $0115D2
	move.b	$2A(a0),d0	; $0115D4
	andi.w	#$6,d0	; $0115D8
	move.w	off_011634(pc,d0.w),d1	; $0115DC
	jsr	off_011634(pc,d1.w)	; $0115E0
loc_0115E4:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $0115E4
	bne.s	loc_0115F4	; $0115EA
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $0115EC
	and.w	d0,$14(a0)	; $0115F0
loc_0115F4:
	move.w	(SCREEN_X_WRAP_VALUE).w,d0	; $0115F4
	and.w	d0,$10(a0)	; $0115F8
	addi.w	#$400,$10(a0)	; $0115FC
	bsr.w	Sonic_RecordPos	; $011602
	move.b	(PRIMARY_ANGLE).w,$3A(a0)	; $011606
	move.b	(SECONDARY_ANGLE).w,$3B(a0)	; $01160C
	btst	#$1,$2E(a0)	; $011612
	bne.s	loc_011622	; $011618
	bsr.w	Animate_SonicKnuckles_2P	; $01161A
	bsr.w	SonicKnuckles2P_Load_PLC	; $01161E
loc_011622:
	move.b	$2E(a0),d0	; $011622
	andi.b	#$A0,d0	; $011626
	bne.s	locret_011632	; $01162A
	jsr	(TouchResponse_CompetitionMode).l	; $01162C
locret_011632:
	rts	; $011632
off_011634:
	dc.w loc_01163C-off_011634	; $011634
	dc.w loc_0116AE-off_011634	; $011636
	dc.w loc_0116DC-off_011634	; $011638
	dc.w loc_0116FE-off_011634	; $01163A
loc_01163C:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $01163C
	andi.b	#$70,d0	; $011640
	bne.s	loc_01168A	; $011644
	cmpi.b	#$A,$20(a0)	; $011646
	beq.s	locret_0116AC	; $01164C
	cmpi.b	#$B,$20(a0)	; $01164E
	beq.s	locret_0116AC	; $011654
	cmpi.b	#$5,$20(a0)	; $011656
	bne.s	loc_01168A	; $01165C
	cmpi.b	#$1E,$23(a0)	; $01165E
	bcs.s	loc_01168A	; $011664
	bsr.w	Player_SlopeResist	; $011666
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $01166A
	andi.b	#$7F,d0	; $01166E
	beq.s	loc_0116A4	; $011672
	move.b	#$A,$20(a0)	; $011674
	cmpi.b	#$AC,$23(a0)	; $01167A
	bcs.s	loc_0116A4	; $011680
	move.b	#$B,$20(a0)	; $011682
	bra.s	loc_0116A4	; $011688
loc_01168A:
	bsr.w	sub_011792	; $01168A
	bsr.w	Sonic_Jump	; $01168E
	bsr.w	Player_SlopeResist	; $011692
	bsr.w	Sonic_Move	; $011696
	bsr.w	sub_01172C	; $01169A
	jsr	(MoveSprite2_01A5A4).l	; $01169E
loc_0116A4:
	bsr.w	Player_AnglePos	; $0116A4
	bsr.w	Player_SlopeRepel	; $0116A8
locret_0116AC:
	rts	; $0116AC
loc_0116AE:
	bsr.w	Sonic_JumpHeight	; $0116AE
	bsr.w	Sonic_ChgJumpDir	; $0116B2
	jsr	(MoveSprite_01A584).l	; $0116B6
	btst	#$6,$2A(a0)	; $0116BC
	beq.s	loc_0116CA	; $0116C2
	subi.w	#$28,$1A(a0)	; $0116C4
loc_0116CA:
	bsr.w	Player_JumpAngle	; $0116CA
	movem.l	a4/a5/a6,-(a7)	; $0116CE
	bsr.w	Sonic_DoLevelCollision	; $0116D2
	movem.l	(a7)+,a4/a5/a6	; $0116D6
	rts	; $0116DA
loc_0116DC:
	tst.b	$3D(a0)	; $0116DC
	bne.s	loc_0116E6	; $0116E0
	bsr.w	Sonic_Jump	; $0116E2
loc_0116E6:
	bsr.w	Player_RollRepel	; $0116E6
	bsr.w	Sonic_RollSpeed	; $0116EA
	jsr	(MoveSprite2_01A5A4).l	; $0116EE
	bsr.w	Player_AnglePos	; $0116F4
	bsr.w	Player_SlopeRepel	; $0116F8
	rts	; $0116FC
loc_0116FE:
	bsr.w	Sonic_JumpHeight	; $0116FE
	bsr.w	Sonic_ChgJumpDir	; $011702
	jsr	(MoveSprite_01A584).l	; $011706
	btst	#$6,$2A(a0)	; $01170C
	beq.s	loc_01171A	; $011712
	subi.w	#$28,$1A(a0)	; $011714
loc_01171A:
	bsr.w	Player_JumpAngle	; $01171A
	movem.l	a4/a5/a6,-(a7)	; $01171E
	bsr.w	Sonic_DoLevelCollision	; $011722
	movem.l	(a7)+,a4/a5/a6	; $011726
	rts	; $01172A
sub_01172C:
	tst.b	$2B(a0)	; $01172C
	bmi.s	locret_011752	; $011730
	move.w	$1C(a0),d0	; $011732
	bpl.s	loc_01173A	; $011736
	neg.w	d0	; $011738
loc_01173A:
	cmpi.w	#$80,d0	; $01173A
	bcs.s	locret_011752	; $01173E
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $011740
	andi.b	#$C,d0	; $011744
	bne.s	locret_011752	; $011748
	btst	#$1,(CTRL_1_HELD_LOGICAL).w	; $01174A
	bne.s	loc_011754	; $011750
locret_011752:
	rts	; $011752
loc_011754:
	btst	#$2,$2A(a0)	; $011754
	beq.s	loc_01175E	; $01175A
	rts	; $01175C
loc_01175E:
	bset	#$2,$2A(a0)	; $01175E
	move.b	#$7,$1E(a0)	; $011764
	move.b	#$3,$1F(a0)	; $01176A
	move.b	#$2,$20(a0)	; $011770
	addq.w	#4,$14(a0)	; $011776
	move.w	#$3C,d0	; $01177A
	jsr	(loc_00160A).l	; $01177E
	tst.w	$1C(a0)	; $011784
	bne.s	locret_011790	; $011788
	move.w	#$200,$1C(a0)	; $01178A
locret_011790:
	rts	; $011790
sub_011792:
	tst.b	$3D(a0)	; $011792
	bne.s	loc_0117DE	; $011796
	cmpi.b	#$8,$20(a0)	; $011798
	bne.s	locret_0117DC	; $01179E
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $0117A0
	andi.b	#$70,d0	; $0117A4
	beq.w	locret_0117DC	; $0117A8
	move.b	#$9,$20(a0)	; $0117AC
	move.w	#$FFAB,d0	; $0117B2
	jsr	(loc_00160A).l	; $0117B6
	addq.l	#4,a7	; $0117BC
	move.b	#$1,$3D(a0)	; $0117BE
	move.w	#$0,$3E(a0)	; $0117C4
	cmpi.b	#$C,$2C(a0)	; $0117CA
	bcs.s	loc_0117D8	; $0117D0
	move.b	#$2,$20(a6)	; $0117D2
loc_0117D8:
	bsr.w	Player_AnglePos	; $0117D8
locret_0117DC:
	rts	; $0117DC
loc_0117DE:
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $0117DE
	btst	#$1,d0	; $0117E2
	bne.w	loc_01188A	; $0117E6
	move.b	#$7,$1E(a0)	; $0117EA
	move.b	#$3,$1F(a0)	; $0117F0
	move.b	#$2,$20(a0)	; $0117F6
	addq.w	#4,$14(a0)	; $0117FC
	move.b	#$0,$3D(a0)	; $011800
	moveq	#$0,d0	; $011806
	move.b	$3E(a0),d0	; $011808
	add.w	d0,d0	; $01180C
	move.w	word_011866(pc,d0.w),$1C(a0)	; $01180E
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011814
	beq.s	loc_011820	; $011818
	move.w	word_011878(pc,d0.w),$1C(a0)	; $01181A
loc_011820:
	move.w	$1C(a0),d0	; $011820
	subi.w	#$800,d0	; $011824
	add.w	d0,d0	; $011828
	andi.w	#$1F00,d0	; $01182A
	neg.w	d0	; $01182E
	addi.w	#$2000,d0	; $011830
	lea	(H_SCROLL_FRAME_OFFSET).w,a1	; $011834
	cmpa.w	#$B000,a0	; $011838
	beq.s	loc_011842	; $01183C
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a1	; $01183E
loc_011842:
	move.w	d0,(a1)	; $011842
	btst	#$0,$2A(a0)	; $011844
	beq.s	loc_011850	; $01184A
	neg.w	$1C(a0)	; $01184C
loc_011850:
	bset	#$2,$2A(a0)	; $011850
	move.b	#$0,$20(a6)	; $011856
	moveq	#-$4A,d0	; $01185C
	jsr	(loc_00160A).l	; $01185E
	bra.s	loc_0118D2	; $011864
word_011866:
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $011866 data
	dc.b $0C,$00	; $011876 data
word_011878:
	dc.b $0B,$00,$0B,$80,$0C,$00,$0C,$80,$0D,$00,$0D,$80,$0E,$00,$0E,$80	; $011878 data
	dc.b $0F,$00	; $011888 data
loc_01188A:
	tst.w	$3E(a0)	; $01188A
	beq.s	loc_0118A2	; $01188E
	move.w	$3E(a0),d0	; $011890
	lsr.w	#5,d0	; $011894
	sub.w	d0,$3E(a0)	; $011896
	bcc.s	loc_0118A2	; $01189A
	move.w	#$0,$3E(a0)	; $01189C
loc_0118A2:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $0118A2
	andi.b	#$70,d0	; $0118A6
	beq.w	loc_0118D2	; $0118AA
	move.w	#$900,$20(a0)	; $0118AE
	move.w	#$FFAB,d0	; $0118B4
	jsr	(loc_00160A).l	; $0118B8
	addi.w	#$200,$3E(a0)	; $0118BE
	cmpi.w	#$800,$3E(a0)	; $0118C4
	bcs.s	loc_0118D2	; $0118CA
	move.w	#$800,$3E(a0)	; $0118CC
loc_0118D2:
	addq.l	#4,a7	; $0118D2
	cmpi.w	#$60,(a5)	; $0118D4
	beq.s	loc_0118E0	; $0118D8
	bcc.s	loc_0118DE	; $0118DA
	addq.w	#4,(a5)	; $0118DC
loc_0118DE:
	subq.w	#2,(a5)	; $0118DE
loc_0118E0:
	bsr.w	Player_AnglePos	; $0118E0
	rts	; $0118E4

 if * <> $118E6
  fatal "Section size changed: General/Sprites/Sonic/Code_2P.asm"
 endif
