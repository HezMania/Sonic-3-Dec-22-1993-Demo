; ROM $0140EC-$016ACA (end exclusive)
 if * <> $140EC
  fatal "Section start moved: General/Sprites/Tails/Code.asm"
 endif

Obj_Tails:
	lea	(MAX_SPEED_P2).w,a4	; $0140EC
	lea	(DISTANCE_FROM_TOP_P2).w,a5	; $0140F0
	lea	(DUST_P2).w,a6	; $0140F4
	cmpi.w	#$2,(PLAYER_MODE).w	; $0140F8
	bne.s	Tails_Normal	; $0140FE
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $014100
	beq.s	Tails_Normal	; $014104
	cmpi.b	#$1,(DEBUG_PLACEMENT_TYPE).w	; $014106
	beq.s	loc_014138	; $01410C
	btst	#$4,(CTRL_1_PRESSED).w	; $01410E
	beq.s	loc_01411C	; $014114
	move.w	#$0,(DEBUG_PLACEMENT_ROUTINE).w	; $014116
loc_01411C:
	addq.b	#1,$22(a0)	; $01411C
	cmpi.b	#$D1,$22(a0)	; $014120
	bcs.s	loc_01412E	; $014126
	move.b	#$0,$22(a0)	; $014128
loc_01412E:
	bsr.w	Tails_Load_PLC	; $01412E
	jmp	(Draw_Sprite_01A5CE).l	; $014132
loc_014138:
	jmp	(Data_05CA74).l ; unresolved original control target $05CA74	; $014138
Tails_Normal:
	moveq	#$0,d0	; $01413E
	move.b	$5(a0),d0	; $014140
	move.w	Tails_Index(pc,d0.w),d1	; $014144
	jmp	Tails_Index(pc,d1.w)	; $014148
Tails_Index:
	dc.w Tails_Init-Tails_Index	; $01414C
	dc.w Tails_Control-Tails_Index	; $01414E
	dc.w loc_015F44-Tails_Index	; $014150
	dc.w loc_015FFE-Tails_Index	; $014152
	dc.w loc_01602E-Tails_Index	; $014154
	dc.w loc_016042-Tails_Index	; $014156
	dc.w loc_01605E-Tails_Index	; $014158
Tails_Init:
	addq.b	#2,$5(a0)	; $01415A
	move.b	#$F,$1E(a0)	; $01415E
	move.b	#$9,$1F(a0)	; $014164
	move.b	#$F,$44(a0)	; $01416A
	move.b	#$9,$45(a0)	; $014170
	move.l	#$343488,$C(a0)	; $014176
	move.w	#$100,$8(a0)	; $01417E
	move.b	#$18,$7(a0)	; $014184
	move.b	#$18,$6(a0)	; $01418A
	move.b	#$84,$4(a0)	; $014190
	move.b	#$1,$38(a0)	; $014196
	move.w	#$600,(a4)	; $01419C
	move.w	#$C,$2(a4)	; $0141A0
	move.w	#$80,$4(a4)	; $0141A6
	cmpi.w	#$2,(PLAYER_MODE).w	; $0141AC
	bne.s	loc_0141EE	; $0141B2
	tst.b	(LAST_STAR_POST_HIT).w	; $0141B4
	bne.s	Tails_Init_Continued	; $0141B8
	move.w	#$6A0,$A(a0)	; $0141BA
	move.b	#$C,$46(a0)	; $0141C0
	move.b	#$D,$47(a0)	; $0141C6
	cmpi.b	#$2,(SPECIAL_BONUS_ENTRY_FLAG).w	; $0141CC
	beq.s	Tails_Init_Continued	; $0141D2
	move.w	$10(a0),(SAVED_X_POS).w	; $0141D4
	move.w	$14(a0),(SAVED_Y_POS).w	; $0141DA
	move.w	$A(a0),(SAVED_ART_TILE).w	; $0141E0
	move.w	$46(a0),(SAVED_SOLID_BITS).w	; $0141E6
	bra.s	Tails_Init_Continued	; $0141EC
loc_0141EE:
	move.w	#$6A0,$A(a0)	; $0141EE
	move.w	($FFFFB046).w,$46(a0)	; $0141F4
	tst.w	($FFFFB00A).w	; $0141FA
	bpl.s	Tails_Init_Continued	; $0141FE
	ori.w	#$8000,$A(a0)	; $014200
Tails_Init_Continued:
	move.b	#$0,$30(a0)	; $014206
	move.b	#$4,$31(a0)	; $01420C
	move.b	#$1E,$2C(a0)	; $014212
	cmpi.w	#$20,(TAILS_CPU_ROUTINE).w	; $014218
	beq.s	loc_01422E	; $01421E
	cmpi.w	#$12,(TAILS_CPU_ROUTINE).w	; $014220
	beq.s	loc_01422E	; $014226
	move.w	#$0,(TAILS_CPU_ROUTINE).w	; $014228
loc_01422E:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $01422E
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $014234
	move.l	#$168BC,(TAILS_TAILS).w	; $01423A
	move.w	a0,($FFFFCC3A).w	; $014242
	move.b	(LAST_STAR_POST_HIT).w,(TAILS_CPU_STAR_POST_FLAG).w	; $014246
	rts	; $01424C
Tails_Control:
	cmpi.w	#$2,(PLAYER_MODE).w	; $01424E
	bne.s	loc_01427E	; $014254
	tst.w	($FFFFFFFA).w	; $014256
	beq.s	loc_01427E	; $01425A
	btst	#$4,(CTRL_1_PRESSED).w	; $01425C
	beq.s	loc_01427E	; $014262
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $014264
	clr.b	(CTRL_1_LOCKED).w	; $01426A
	btst	#$5,(CTRL_1_HELD).w	; $01426E
	beq.s	locret_01427C	; $014274
	move.w	#$2,(DEBUG_PLACEMENT_ROUTINE).w	; $014276
locret_01427C:
	rts	; $01427C
loc_01427E:
	cmpa.w	#$B000,a0	; $01427E
	bne.s	loc_0142A6	; $014282
	move.w	(CTRL_1_HELD_LOGICAL).w,(CTRL_2_HELD_LOGICAL).w	; $014284
	tst.b	(CTRL_1_LOCKED).w	; $01428A
	bne.s	loc_0142BC	; $01428E
	move.w	(CTRL_1_HELD).w,(CTRL_2_HELD_LOGICAL).w	; $014290
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $014296
	cmpi.w	#$1A,(TAILS_CPU_ROUTINE).w	; $01429C
	bcc.s	loc_0142B2	; $0142A2
	bra.s	loc_0142BC	; $0142A4
loc_0142A6:
	tst.b	(CTRL_2_LOCKED).w	; $0142A6
	bne.s	loc_0142BC	; $0142AA
	move.w	(CTRL_2_HELD).w,(CTRL_2_HELD_LOGICAL).w	; $0142AC
loc_0142B2:
	tst.w	($FFFFFFD8).w	; $0142B2
	bne.s	loc_0142BC	; $0142B6
	bsr.w	Tails_CPU_Control	; $0142B8
loc_0142BC:
	btst	#$0,$2E(a0)	; $0142BC
	beq.s	loc_0142E4	; $0142C2
	move.b	#$0,$2F(a0)	; $0142C4
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $0142CA
	beq.s	loc_0142FE	; $0142CE
	lea	(PLAYER_1).w,a1	; $0142D0
	clr.b	$2E(a1)	; $0142D4
	bset	#$1,$2A(a1)	; $0142D8
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $0142DE
	bra.s	loc_0142FE	; $0142E2
loc_0142E4:
	movem.l	a4/a5/a6,-(a7)	; $0142E4
	moveq	#$0,d0	; $0142E8
	move.b	$2A(a0),d0	; $0142EA
	andi.w	#$6,d0	; $0142EE
	move.w	Data_014358(pc,d0.w),d1	; $0142F2
	jsr	Data_014358(pc,d1.w)	; $0142F6
	movem.l	(a7)+,a4/a5/a6	; $0142FA
loc_0142FE:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $0142FE
	bne.s	loc_01430E	; $014304
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $014306
	and.w	d0,$14(a0)	; $01430A
loc_01430E:
	bsr.s	Tails_Display	; $01430E
	bsr.w	Sonic_RecordPos	; $014310
	bsr.w	Tails_Water	; $014314
	move.b	(PRIMARY_ANGLE).w,$3A(a0)	; $014318
	move.b	(SECONDARY_ANGLE).w,$3B(a0)	; $01431E
	tst.b	(WINDTUNNEL_FLAG_P2).w	; $014324
	beq.s	loc_014336	; $014328
	tst.b	$20(a0)	; $01432A
	bne.s	loc_014336	; $01432E
	move.b	$21(a0),$20(a0)	; $014330
loc_014336:
	btst	#$1,$2E(a0)	; $014336
	bne.s	loc_014346	; $01433C
	bsr.w	Animate_Tails	; $01433E
	bsr.w	Tails_Load_PLC	; $014342
loc_014346:
	move.b	$2E(a0),d0	; $014346
	andi.b	#$A0,d0	; $01434A
	bne.s	locret_014356	; $01434E
	jsr	(TouchResponse).l	; $014350
locret_014356:
	rts	; $014356
Data_014358:
	dc.w Tails_Stand_Path-Data_014358	; $014358
	dc.w Tails_Stand_Freespace-Data_014358	; $01435A
	dc.w Tails_Spin_Path-Data_014358	; $01435C
	dc.w Tails_Spin_Freespace-Data_014358	; $01435E
Tails_Display:
	move.b	$34(a0),d0	; $014360
	beq.s	loc_01436E	; $014364
	subq.b	#1,$34(a0)	; $014366
	lsr.b	#3,d0	; $01436A
	bcc.s	loc_014374	; $01436C
loc_01436E:
	jsr	(Draw_Sprite_01A5CE).l	; $01436E
loc_014374:
	btst	#$1,$2B(a0)	; $014374
	beq.s	loc_0143B0	; $01437A
	tst.b	$35(a0)	; $01437C
	beq.s	loc_0143B0	; $014380
	move.b	($FFFFFE05).w,d0	; $014382
	andi.b	#$7,d0	; $014386
	bne.s	loc_0143B0	; $01438A
	subq.b	#1,$35(a0)	; $01438C
	bne.s	loc_0143B0	; $014390
	tst.b	(BOSS_FLAG).w	; $014392
	bne.s	loc_0143AA	; $014396
	cmpi.b	#$C,$2C(a0)	; $014398
	bcs.s	loc_0143AA	; $01439E
	move.w	(CURRENT_MUSIC).w,d0	; $0143A0
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $0143A4
loc_0143AA:
	bclr	#$1,$2B(a0)	; $0143AA
loc_0143B0:
	btst	#$2,$2B(a0)	; $0143B0
	beq.s	locret_0143F2	; $0143B6
	tst.b	$36(a0)	; $0143B8
	beq.s	locret_0143F2	; $0143BC
	move.b	($FFFFFE05).w,d0	; $0143BE
	andi.b	#$7,d0	; $0143C2
	bne.s	locret_0143F2	; $0143C6
	subq.b	#1,$36(a0)	; $0143C8
	bne.s	locret_0143F2	; $0143CC
	tst.w	($FFFFFFD8).w	; $0143CE
	bne.s	loc_0143F4	; $0143D2
	move.w	#$600,(a4)	; $0143D4
	move.w	#$C,$2(a4)	; $0143D8
	move.w	#$80,$4(a4)	; $0143DE
	bclr	#$2,$2B(a0)	; $0143E4
	moveq	#$0,d0	; $0143EA
	jmp	(loc_00164C).l	; $0143EC
locret_0143F2:
	rts	; $0143F2
loc_0143F4:
	lea	(Character_Speeds).l,a1	; $0143F4
	moveq	#$0,d0	; $0143FA
	move.b	$38(a0),d0	; $0143FC
	lsl.w	#3,d0	; $014400
	lea	$0(a1,d0.w),a1	; $014402
	move.w	(a1)+,(a4)	; $014406
	move.w	(a1)+,$2(a4)	; $014408
	move.w	(a1)+,$4(a4)	; $01440C
	bclr	#$2,$2B(a0)	; $014410
	rts	; $014416
Tails_CPU_Control:
	move.b	(CTRL_2_HELD).w,d0	; $014418
	andi.b	#$7F,d0	; $01441C
	beq.s	loc_014428	; $014420
	move.w	#$258,(TAILS_CPU_IDLE_TIMER).w	; $014422
loc_014428:
	lea	(PLAYER_1).w,a1	; $014428
	move.w	(TAILS_CPU_ROUTINE).w,d0	; $01442C
	move.w	off_014438(pc,d0.w),d0	; $014430
	jmp	off_014438(pc,d0.w)	; $014434
off_014438:
	dc.w loc_01445C-off_014438	; $014438
	dc.w Tails_Catch_Up_Flying-off_014438	; $01443A
	dc.w Tails_FlySwim_Unknown-off_014438	; $01443C
	dc.w loc_014722-off_014438	; $01443E
	dc.w loc_014900-off_014438	; $014440
	dc.w locret_014980-off_014438	; $014442
	dc.w loc_014982-off_014438	; $014444
	dc.w loc_0149BA-off_014438	; $014446
	dc.w loc_014A4A-off_014438	; $014448
	dc.w loc_014A86-off_014438	; $01444A
	dc.w loc_014A8E-off_014438	; $01444C
	dc.w loc_014AC6-off_014438	; $01444E
	dc.w loc_014B0C-off_014438	; $014450
	dc.w loc_014BB2-off_014438	; $014452
	dc.w loc_014BDC-off_014438	; $014454
	dc.w loc_014C14-off_014438	; $014456
	dc.w loc_014C1C-off_014438	; $014458
	dc.w loc_014C46-off_014438	; $01445A
loc_01445C:
	tst.b	(TAILS_CPU_STAR_POST_FLAG).w	; $01445C
	bne.w	loc_0144E2	; $014460
	cmpi.w	#$0,(CURRENT_ZONE).w	; $014464
	bne.s	loc_01447E	; $01446A
	bsr.w	sub_014892	; $01446C
	move.w	#$A,(TAILS_CPU_ROUTINE).w	; $014470
	move.b	#$83,$2E(a0)	; $014476
	rts	; $01447C
loc_01447E:
	cmpi.w	#$100,(CURRENT_ZONE).w	; $01447E
	beq.w	loc_014500	; $014484
	cmpi.w	#$200,(CURRENT_ZONE).w	; $014488
	beq.w	loc_014500	; $01448E
	cmpi.w	#$300,(CURRENT_ZONE).w	; $014492
	bne.s	loc_0144C0	; $014498
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $01449A
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $0144A0
	move.b	#$2,$2A(a0)	; $0144A6
	move.w	#$18,$10(a0)	; $0144AC
	move.w	#$600,$14(a0)	; $0144B2
	move.w	#$C,(TAILS_CPU_ROUTINE).w	; $0144B8
	rts	; $0144BE
loc_0144C0:
	cmpi.w	#$500,(CURRENT_ZONE).w	; $0144C0
	bne.s	loc_0144DA	; $0144C6
	bsr.w	sub_014892	; $0144C8
	move.w	#$A,(TAILS_CPU_ROUTINE).w	; $0144CC
	move.b	#$83,$2E(a0)	; $0144D2
	rts	; $0144D8
loc_0144DA:
	cmpi.w	#$600,(CURRENT_ZONE).w	; $0144DA
	beq.s	loc_014500	; $0144E0
loc_0144E2:
	move.b	#$0,$20(a0)	; $0144E2
	move.w	#$0,$18(a0)	; $0144E8
	move.w	#$0,$1A(a0)	; $0144EE
	move.w	#$0,$1C(a0)	; $0144F4
	move.b	#$0,$2A(a0)	; $0144FA
loc_014500:
	move.w	#$6,(TAILS_CPU_ROUTINE).w	; $014500
	move.b	#$0,$2E(a0)	; $014506
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $01450C
	rts	; $014512
Tails_Catch_Up_Flying:
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $014514
	andi.b	#$F0,d0	; $014518
	bne.s	loc_01453E	; $01451C
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $01451E
	andi.w	#$3F,d0	; $014522
	bne.w	locret_0145DA	; $014526
	tst.b	$2E(a1)	; $01452A
	bne.w	locret_0145DA	; $01452E
	move.b	$2A(a1),d0	; $014532
	andi.b	#$92,d0	; $014536
	bne.w	locret_0145DA	; $01453A
loc_01453E:
	move.w	#$4,(TAILS_CPU_ROUTINE).w	; $01453E
	move.w	$10(a1),d0	; $014544
	move.w	d0,$10(a0)	; $014548
	move.w	d0,(TAILS_CPU_TARGET_X).w	; $01454C
	move.w	$14(a1),d0	; $014550
	move.w	d0,(TAILS_CPU_TARGET_Y).w	; $014554
	subi.w	#$C0,d0	; $014558
	move.w	d0,$14(a0)	; $01455C
	ori.w	#$8000,$A(a0)	; $014560
	move.w	#$100,$8(a0)	; $014566
	moveq	#$0,d0	; $01456C
	move.w	d0,$18(a0)	; $01456E
	move.w	d0,$1A(a0)	; $014572
	move.w	d0,$1C(a0)	; $014576
	move.b	d0,$2D(a0)	; $01457A
	move.b	d0,$2F(a0)	; $01457E
	move.b	#$2,$2A(a0)	; $014582
	move.b	#$1E,$2C(a0)	; $014588
	move.b	#$81,$2E(a0)	; $01458E
	move.b	d0,$30(a0)	; $014594
	move.b	d0,$31(a0)	; $014598
	move.w	d0,$32(a0)	; $01459C
	move.b	d0,$34(a0)	; $0145A0
	move.b	d0,$35(a0)	; $0145A4
	move.b	d0,$36(a0)	; $0145A8
	move.b	d0,$37(a0)	; $0145AC
	move.b	d0,$39(a0)	; $0145B0
	move.w	d0,$3A(a0)	; $0145B4
	move.b	d0,$3C(a0)	; $0145B8
	move.b	d0,$3D(a0)	; $0145BC
	move.b	d0,$3D(a0)	; $0145C0
	move.w	d0,$3E(a0)	; $0145C4
	move.b	d0,$40(a0)	; $0145C8
	move.b	d0,$41(a0)	; $0145CC
	move.b	#$F0,$25(a0)	; $0145D0
	bsr.w	Tails_Set_Flying_Animation	; $0145D6
locret_0145DA:
	rts	; $0145DA
Tails_FlySwim_Unknown:
	tst.b	$4(a0)	; $0145DC
	bmi.s	loc_01461E	; $0145E0
	addq.w	#1,(TAILS_CPU_FLIGHT_TIMER).w	; $0145E2
	cmpi.w	#$12C,(TAILS_CPU_FLIGHT_TIMER).w	; $0145E6
	bcs.s	loc_014634	; $0145EC
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $0145EE
	move.w	#$2,(TAILS_CPU_ROUTINE).w	; $0145F4
	move.b	#$81,$2E(a0)	; $0145FA
	move.b	#$2,$2A(a0)	; $014600
	move.w	#$0,$10(a0)	; $014606
	move.w	#$0,$14(a0)	; $01460C
	move.b	#$F0,$25(a0)	; $014612
	bsr.w	Tails_Set_Flying_Animation	; $014618
	rts	; $01461C
loc_01461E:
	move.b	#$F0,$25(a0)	; $01461E
	ori.b	#$2,$2A(a0)	; $014624
	bsr.w	Tails_Set_Flying_Animation	; $01462A
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $01462E
loc_014634:
	lea	(POS_TABLE).w,a2	; $014634
	move.w	#$10,d2	; $014638
	lsl.b	#2,d2	; $01463C
	addq.b	#4,d2	; $01463E
	move.w	(POS_TABLE_INDEX).w,d3	; $014640
	sub.b	d2,d3	; $014644
	move.w	$0(a2,d3.w),(TAILS_CPU_TARGET_X).w	; $014646
	move.w	$2(a2,d3.w),(TAILS_CPU_TARGET_Y).w	; $01464C
	bsr.w	Tails_Set_Flying_Animation	; $014652
	move.w	$10(a0),d0	; $014656
	sub.w	(TAILS_CPU_TARGET_X).w,d0	; $01465A
	beq.s	loc_0146A6	; $01465E
	move.w	d0,d2	; $014660
	bpl.s	loc_014666	; $014662
	neg.w	d2	; $014664
loc_014666:
	lsr.w	#4,d2	; $014666
	cmpi.w	#$C,d2	; $014668
	bcs.s	loc_014670	; $01466C
	moveq	#$C,d2	; $01466E
loc_014670:
	move.b	$18(a1),d1	; $014670
	bpl.s	loc_014678	; $014674
	neg.b	d1	; $014676
loc_014678:
	add.b	d1,d2	; $014678
	addq.w	#1,d2	; $01467A
	tst.w	d0	; $01467C
	bmi.s	loc_014692	; $01467E
	bset	#$0,$2A(a0)	; $014680
	cmp.w	d0,d2	; $014686
	bcs.s	loc_01468E	; $014688
	move.w	d0,d2	; $01468A
	moveq	#$0,d0	; $01468C
loc_01468E:
	neg.w	d2	; $01468E
	bra.s	loc_0146A2	; $014690
loc_014692:
	bclr	#$0,$2A(a0)	; $014692
	neg.w	d0	; $014698
	cmp.w	d0,d2	; $01469A
	bcs.s	loc_0146A2	; $01469C
	move.b	d0,d2	; $01469E
	moveq	#$0,d0	; $0146A0
loc_0146A2:
	add.w	d2,$10(a0)	; $0146A2
loc_0146A6:
	moveq	#$1,d2	; $0146A6
	move.w	$14(a0),d1	; $0146A8
	sub.w	(TAILS_CPU_TARGET_Y).w,d1	; $0146AC
	beq.s	loc_0146BA	; $0146B0
	bmi.s	loc_0146B6	; $0146B2
	neg.w	d2	; $0146B4
loc_0146B6:
	add.w	d2,$14(a0)	; $0146B6
loc_0146BA:
	lea	(POS_TABLE_P2).w,a2	; $0146BA
	move.b	$2(a2,d3.w),d2	; $0146BE
	andi.b	#$92,d2	; $0146C2
	bne.s	locret_014720	; $0146C6
	or.w	d0,d1	; $0146C8
	bne.s	locret_014720	; $0146CA
	move.w	#$6,(TAILS_CPU_ROUTINE).w	; $0146CC
	move.b	#$0,$2E(a0)	; $0146D2
	move.b	#$0,$20(a0)	; $0146D8
	move.w	#$0,$18(a0)	; $0146DE
	move.w	#$0,$1A(a0)	; $0146E4
	move.w	#$0,$1C(a0)	; $0146EA
	andi.b	#$40,$2A(a0)	; $0146F0
	ori.b	#$2,$2A(a0)	; $0146F6
	move.w	#$0,$32(a0)	; $0146FC
	andi.w	#$7FFF,$A(a0)	; $014702
	tst.b	$A(a1)	; $014708
	bpl.s	loc_014714	; $01470C
	ori.w	#$8000,$A(a0)	; $01470E
loc_014714:
	move.b	$46(a1),$46(a0)	; $014714
	move.b	$47(a1),$47(a0)	; $01471A
locret_014720:
	rts	; $014720
loc_014722:
	cmpi.b	#$6,($FFFFB005).w	; $014722
	bcs.s	loc_014750	; $014728
	move.w	#$4,(TAILS_CPU_ROUTINE).w	; $01472A
	move.b	#$0,$3D(a0)	; $014730
	move.w	#$0,$3E(a0)	; $014736
	move.b	#$81,$2E(a0)	; $01473C
	move.b	#$2,$2A(a0)	; $014742
	move.b	#$20,$20(a0)	; $014748
	rts	; $01474E
loc_014750:
	bsr.w	sub_0148C4	; $014750
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $014754
	bne.w	loc_014886	; $014758
	tst.b	$2E(a0)	; $01475C
	bmi.w	loc_014886	; $014760
	tst.b	$37(a1)	; $014764
	bmi.w	loc_014886	; $014768
	tst.w	$32(a0)	; $01476C
	beq.s	loc_01477E	; $014770
	tst.w	$1C(a0)	; $014772
	bne.s	loc_01477E	; $014776
	move.w	#$8,(TAILS_CPU_ROUTINE).w	; $014778
loc_01477E:
	lea	(POS_TABLE).w,a2	; $01477E
	move.w	#$10,d1	; $014782
	lsl.b	#2,d1	; $014786
	addq.b	#4,d1	; $014788
	move.w	(POS_TABLE_INDEX).w,d0	; $01478A
	sub.b	d1,d0	; $01478E
	move.w	$0(a2,d0.w),d2	; $014790
	btst	#$3,$2A(a1)	; $014794
	bne.s	loc_0147A8	; $01479A
	cmpi.w	#$400,$1C(a1)	; $01479C
	bge.s	loc_0147A8	; $0147A2
	subi.w	#$20,d2	; $0147A4
loc_0147A8:
	move.w	$2(a2,d0.w),d3	; $0147A8
	lea	(POS_TABLE_P2).w,a2	; $0147AC
	move.w	$0(a2,d0.w),d1	; $0147B0
	move.b	$2(a2,d0.w),d4	; $0147B4
	move.w	d1,d0	; $0147B8
	btst	#$5,$2A(a0)	; $0147BA
	beq.s	loc_0147CA	; $0147C0
	btst	#$5,d4	; $0147C2
	beq.w	loc_014864	; $0147C6
loc_0147CA:
	sub.w	$10(a0),d2	; $0147CA
	beq.s	loc_014818	; $0147CE
	bpl.s	loc_0147F6	; $0147D0
	neg.w	d2	; $0147D2
	cmpi.w	#$30,d2	; $0147D4
	bcs.s	loc_0147E2	; $0147D8
	andi.w	#$F3F3,d1	; $0147DA
	ori.w	#$404,d1	; $0147DE
loc_0147E2:
	tst.w	$1C(a0)	; $0147E2
	beq.s	loc_01482C	; $0147E6
	btst	#$0,$2A(a0)	; $0147E8
	beq.s	loc_01482C	; $0147EE
	subq.w	#1,$10(a0)	; $0147F0
	bra.s	loc_01482C	; $0147F4
loc_0147F6:
	cmpi.w	#$30,d2	; $0147F6
	bcs.s	loc_014804	; $0147FA
	andi.w	#$F3F3,d1	; $0147FC
	ori.w	#$808,d1	; $014800
loc_014804:
	tst.w	$1C(a0)	; $014804
	beq.s	loc_01482C	; $014808
	btst	#$0,$2A(a0)	; $01480A
	bne.s	loc_01482C	; $014810
	addq.w	#1,$10(a0)	; $014812
	bra.s	loc_01482C	; $014816
loc_014818:
	bclr	#$0,$2A(a0)	; $014818
	move.b	d4,d0	; $01481E
	andi.b	#$1,d0	; $014820
	beq.s	loc_01482C	; $014824
	bset	#$0,$2A(a0)	; $014826
loc_01482C:
	tst.b	(TAILS_CPU_AUTO_JUMP_FLAG).w	; $01482C
	beq.s	loc_014844	; $014830
	ori.w	#$7000,d1	; $014832
	btst	#$1,$2A(a0)	; $014836
	bne.s	loc_014880	; $01483C
	move.b	#$0,(TAILS_CPU_AUTO_JUMP_FLAG).w	; $01483E
loc_014844:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $014844
	andi.w	#$FF,d0	; $014848
	beq.s	loc_014854	; $01484C
	cmpi.w	#$40,d2	; $01484E
	bcc.s	loc_014880	; $014852
loc_014854:
	sub.w	$14(a0),d3	; $014854
	beq.s	loc_014880	; $014858
	bpl.s	loc_014880	; $01485A
	neg.w	d3	; $01485C
	cmpi.w	#$20,d3	; $01485E
	bcs.s	loc_014880	; $014862
loc_014864:
	move.b	($FFFFFE05).w,d0	; $014864
	andi.b	#$3F,d0	; $014868
	bne.s	loc_014880	; $01486C
	cmpi.b	#$8,$20(a0)	; $01486E
	beq.s	loc_014880	; $014874
	ori.w	#$7070,d1	; $014876
	move.b	#$1,(TAILS_CPU_AUTO_JUMP_FLAG).w	; $01487A
loc_014880:
	move.w	d1,(CTRL_2_HELD_LOGICAL).w	; $014880
	rts	; $014884
loc_014886:
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $014886
	beq.s	locret_014890	; $01488A
	subq.w	#1,(TAILS_CPU_IDLE_TIMER).w	; $01488C
locret_014890:
	rts	; $014890
sub_014892:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $014892
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $014898
	move.w	#$2,(TAILS_CPU_ROUTINE).w	; $01489E
	move.b	#$81,$2E(a0)	; $0148A4
	move.b	#$2,$2A(a0)	; $0148AA
	move.w	#$7F00,$10(a0)	; $0148B0
	move.w	#$0,$14(a0)	; $0148B6
	move.b	#$0,$2F(a0)	; $0148BC
	rts	; $0148C2
sub_0148C4:
	tst.b	$4(a0)	; $0148C4
	bmi.s	loc_0148F0	; $0148C8
	btst	#$3,$2A(a0)	; $0148CA
	beq.s	loc_0148E0	; $0148D0
	moveq	#$0,d0	; $0148D2
	movea.w	$42(a0),a3	; $0148D4
	move.w	(TAILS_CPU_INTERACT).w,d0	; $0148D8
	cmp.w	(a3),d0	; $0148DC
	bne.s	loc_0148EC	; $0148DE
loc_0148E0:
	addq.w	#1,(TAILS_CPU_FLIGHT_TIMER).w	; $0148E0
	cmpi.w	#$12C,(TAILS_CPU_FLIGHT_TIMER).w	; $0148E4
	bcs.s	loc_0148F6	; $0148EA
loc_0148EC:
	bra.w	sub_014892	; $0148EC
loc_0148F0:
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $0148F0
loc_0148F6:
	movea.w	$42(a0),a3	; $0148F6
	move.w	(a3),(TAILS_CPU_INTERACT).w	; $0148FA
	rts	; $0148FE
loc_014900:
	bsr.w	sub_0148C4	; $014900
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $014904
	bne.w	locret_01497E	; $014908
	tst.w	$32(a0)	; $01490C
	bne.s	locret_01497E	; $014910
	tst.b	$3D(a0)	; $014912
	bne.s	loc_014954	; $014916
	tst.w	$1C(a0)	; $014918
	bne.s	locret_01497E	; $01491C
	bclr	#$0,$2A(a0)	; $01491E
	move.w	$10(a0),d0	; $014924
	sub.w	$10(a1),d0	; $014928
	bcs.s	loc_014934	; $01492C
	bset	#$0,$2A(a0)	; $01492E
loc_014934:
	move.w	#$202,(CTRL_2_HELD_LOGICAL).w	; $014934
	move.b	($FFFFFE05).w,d0	; $01493A
	andi.b	#$7F,d0	; $01493E
	beq.s	loc_014964	; $014942
	cmpi.b	#$8,$20(a0)	; $014944
	bne.s	locret_01497E	; $01494A
	move.w	#$7272,(CTRL_2_HELD_LOGICAL).w	; $01494C
	rts	; $014952
loc_014954:
	move.w	#$202,(CTRL_2_HELD_LOGICAL).w	; $014954
	move.b	($FFFFFE05).w,d0	; $01495A
	andi.b	#$7F,d0	; $01495E
	bne.s	loc_014972	; $014962
loc_014964:
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014964
	move.w	#$6,(TAILS_CPU_ROUTINE).w	; $01496A
	rts	; $014970
loc_014972:
	andi.b	#$1F,d0	; $014972
	bne.s	locret_01497E	; $014976
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014978
locret_01497E:
	rts	; $01497E
locret_014980:
	rts	; $014980
loc_014982:
	move.b	#$1,$2F(a0)	; $014982
	move.b	#$F0,$25(a0)	; $014988
	move.b	#$2,$2A(a0)	; $01498E
	move.w	#$100,$18(a0)	; $014994
	move.w	#$0,$1A(a0)	; $01499A
	move.w	#$0,$1C(a0)	; $0149A0
	lea	(PLAYER_1).w,a1	; $0149A6
	bsr.w	sub_014F3C	; $0149AA
	move.b	#$1,(FLYING_CARRYING_SONIC_FLAG).w	; $0149AE
	move.w	#$E,(TAILS_CPU_ROUTINE).w	; $0149B4
loc_0149BA:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $0149BA
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $0149C0
	move.b	($FFFFFE05).w,d0	; $0149C6
	andi.b	#$1F,d0	; $0149CA
	bne.s	loc_0149D6	; $0149CE
	ori.w	#$808,(CTRL_2_HELD_LOGICAL).w	; $0149D0
loc_0149D6:
	lea	(FLYING_CARRYING_SONIC_FLAG).w,a2	; $0149D6
	lea	(PLAYER_1).w,a1	; $0149DA
	btst	#$1,$2A(a1)	; $0149DE
	bne.s	loc_014A42	; $0149E4
	move.w	#$6,(TAILS_CPU_ROUTINE).w	; $0149E6
	move.b	#$0,$2E(a0)	; $0149EC
	move.b	#$0,$20(a0)	; $0149F2
	move.w	#$0,$18(a0)	; $0149F8
	move.w	#$0,$1A(a0)	; $0149FE
	move.w	#$0,$1C(a0)	; $014A04
	move.b	#$2,$2A(a0)	; $014A0A
	move.w	#$0,$32(a0)	; $014A10
	andi.w	#$7FFF,$A(a0)	; $014A16
	tst.b	$A(a1)	; $014A1C
	bpl.s	loc_014A28	; $014A20
	ori.w	#$8000,$A(a0)	; $014A22
loc_014A28:
	move.b	$46(a1),$46(a0)	; $014A28
	move.b	$47(a1),$47(a0)	; $014A2E
	cmpi.w	#$1,(PLAYER_MODE).w	; $014A34
	bne.s	loc_014A42	; $014A3A
	move.w	#$10,(TAILS_CPU_ROUTINE).w	; $014A3C
loc_014A42:
	move.w	(CTRL_1_HELD).w,d0	; $014A42
	bra.w	Tails_Carry_Sonic	; $014A46
loc_014A4A:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $014A4A
	move.b	#$F0,$25(a0)	; $014A50
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014A56
	move.b	($FFFFFE05).w,d0	; $014A5C
	andi.b	#$F,d0	; $014A60
	bne.s	loc_014A6C	; $014A64
	ori.w	#$7878,(CTRL_2_HELD_LOGICAL).w	; $014A66
loc_014A6C:
	tst.b	$4(a0)	; $014A6C
	bmi.s	locret_014A84	; $014A70
	move.w	#$7F00,$10(a0)	; $014A72
	move.w	#$0,$14(a0)	; $014A78
	move.w	#$A,(TAILS_CPU_ROUTINE).w	; $014A7E
locret_014A84:
	rts	; $014A84
loc_014A86:
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014A86
	rts	; $014A8C
loc_014A8E:
	move.b	#$1,$2F(a0)	; $014A8E
	move.b	#$F0,$25(a0)	; $014A94
	move.b	#$2,$2A(a0)	; $014A9A
	move.w	#$0,$18(a0)	; $014AA0
	move.w	#$0,$1A(a0)	; $014AA6
	move.w	#$0,$1C(a0)	; $014AAC
	lea	(PLAYER_1).w,a1	; $014AB2
	bsr.w	sub_014F3C	; $014AB6
	move.b	#$1,(FLYING_CARRYING_SONIC_FLAG).w	; $014ABA
	move.w	#$16,(TAILS_CPU_ROUTINE).w	; $014AC0
loc_014AC6:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $014AC6
	move.b	#$F0,$25(a0)	; $014ACC
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014AD2
	move.b	($FFFFFE05).w,d0	; $014AD8
	andi.b	#$7,d0	; $014ADC
	bne.s	loc_014AE8	; $014AE0
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014AE2
loc_014AE8:
	move.w	(CAMERA_Y_POS).w,d0	; $014AE8
	addi.w	#$90,d0	; $014AEC
	cmp.w	$14(a0),d0	; $014AF0
	bcs.s	loc_014AFC	; $014AF4
	move.w	#$18,(TAILS_CPU_ROUTINE).w	; $014AF6
loc_014AFC:
	lea	(FLYING_CARRYING_SONIC_FLAG).w,a2	; $014AFC
	lea	(PLAYER_1).w,a1	; $014B00
	move.w	(CTRL_1_HELD).w,d0	; $014B04
	bra.w	Tails_Carry_Sonic	; $014B08
loc_014B0C:
	move.b	#$F0,$25(a0)	; $014B0C
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $014B12
	beq.s	loc_014B24	; $014B16
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $014B18
	bne.w	loc_014BA2	; $014B1C
	bra.w	loc_014CA2	; $014B20
loc_014B24:
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014B24
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $014B2A
	beq.w	loc_014CA2	; $014B2E
	clr.b	($FFFFFAAC).w	; $014B32
	btst	#$1,(CTRL_1_HELD).w	; $014B36
	beq.s	loc_014B58	; $014B3C
	addq.b	#1,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B3E
	cmpi.b	#$C0,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B42
	bcs.s	loc_014B92	; $014B48
	move.b	#$0,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B4A
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014B50
	bra.s	loc_014B92	; $014B56
loc_014B58:
	btst	#$0,(CTRL_1_HELD).w	; $014B58
	beq.s	loc_014B7A	; $014B5E
	addq.b	#1,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B60
	cmpi.b	#$20,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B64
	bcs.s	loc_014B92	; $014B6A
	move.b	#$0,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B6C
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014B72
	bra.s	loc_014B92	; $014B78
loc_014B7A:
	addq.b	#1,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B7A
	cmpi.b	#$58,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B7E
	bcs.s	loc_014B92	; $014B84
	move.b	#$0,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014B86
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014B8C
loc_014B92:
	move.b	(CTRL_1_HELD).w,d0	; $014B92
	andi.b	#$C,d0	; $014B96
	or.b	(CTRL_2_HELD_LOGICAL).w,d0	; $014B9A
	move.b	d0,(CTRL_2_HELD_LOGICAL).w	; $014B9E
loc_014BA2:
	lea	(FLYING_CARRYING_SONIC_FLAG).w,a2	; $014BA2
	lea	(PLAYER_1).w,a1	; $014BA6
	move.w	(CTRL_1_HELD).w,d0	; $014BAA
	bra.w	Tails_Carry_Sonic	; $014BAE
loc_014BB2:
	move.b	#$1,$2F(a0)	; $014BB2
	move.b	#$F0,$25(a0)	; $014BB8
	move.b	#$2,$2A(a0)	; $014BBE
	move.w	#$0,$18(a0)	; $014BC4
	move.w	#$0,$1A(a0)	; $014BCA
	move.w	#$0,$1C(a0)	; $014BD0
	move.w	#$1C,(TAILS_CPU_ROUTINE).w	; $014BD6
loc_014BDC:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $014BDC
	move.b	#$F0,$25(a0)	; $014BE2
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014BE8
	move.b	($FFFFFE05).w,d0	; $014BEE
	andi.b	#$7,d0	; $014BF2
	bne.s	loc_014BFE	; $014BF6
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014BF8
loc_014BFE:
	move.w	(CAMERA_Y_POS).w,d0	; $014BFE
	addi.w	#$90,d0	; $014C02
	cmp.w	$14(a0),d0	; $014C06
	bcs.s	locret_014C12	; $014C0A
	move.w	#$1E,(TAILS_CPU_ROUTINE).w	; $014C0C
locret_014C12:
	rts	; $014C12
loc_014C14:
	move.b	#$F0,$25(a0)	; $014C14
	rts	; $014C1A
loc_014C1C:
	move.b	#$1,$2F(a0)	; $014C1C
	move.b	#$F0,$25(a0)	; $014C22
	move.b	#$2,$2A(a0)	; $014C28
	move.w	#$100,$18(a0)	; $014C2E
	move.w	#$0,$1A(a0)	; $014C34
	move.w	#$0,$1C(a0)	; $014C3A
	move.w	#$22,(TAILS_CPU_ROUTINE).w	; $014C40
loc_014C46:
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $014C46
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014C4C
	move.b	($FFFFFE05).w,d0	; $014C52
	andi.b	#$1F,d0	; $014C56
	bne.s	loc_014C62	; $014C5A
	ori.w	#$808,(CTRL_2_HELD_LOGICAL).w	; $014C5C
loc_014C62:
	btst	#$1,$2A(a0)	; $014C62
	bne.s	locret_014CA0	; $014C68
	move.w	#$6,(TAILS_CPU_ROUTINE).w	; $014C6A
	move.b	#$0,$2E(a0)	; $014C70
	move.b	#$0,$20(a0)	; $014C76
	move.w	#$0,$18(a0)	; $014C7C
	move.w	#$0,$1A(a0)	; $014C82
	move.w	#$0,$1C(a0)	; $014C88
	move.b	#$2,$2A(a0)	; $014C8E
	move.w	#$0,$32(a0)	; $014C94
	andi.w	#$7FFF,$A(a0)	; $014C9A
locret_014CA0:
	rts	; $014CA0
loc_014CA2:
	tst.b	($FFFFFAAC).w	; $014CA2
	bne.s	loc_014D22	; $014CA6
	lea	(PLAYER_1).w,a1	; $014CA8
	tst.b	$4(a1)	; $014CAC
	bpl.s	loc_014CF0	; $014CB0
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $014CB2
	bne.w	loc_014D6A	; $014CB6
	cmpi.w	#$300,$1A(a1)	; $014CBA
	bge.s	loc_014CF0	; $014CC0
	move.w	#$0,$18(a0)	; $014CC2
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014CC8
	cmpi.w	#$200,$1A(a0)	; $014CCE
	bge.s	loc_014CE8	; $014CD4
	addq.b	#1,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014CD6
	cmpi.b	#$58,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014CDA
	bcs.s	loc_014CEE	; $014CE0
	move.b	#$0,(TAILS_CPU_AUTO_FLY_TIMER).w	; $014CE2
loc_014CE8:
	ori.w	#$7070,(CTRL_2_HELD_LOGICAL).w	; $014CE8
loc_014CEE:
	bra.s	loc_014D6A	; $014CEE
loc_014CF0:
	st	($FFFFFAAC).w	; $014CF0
	move.w	$14(a1),d1	; $014CF4
	sub.w	$14(a0),d1	; $014CF8
	bpl.s	loc_014D00	; $014CFC
	neg.w	d1	; $014CFE
loc_014D00:
	lsr.w	#2,d1	; $014D00
	move.w	d1,d2	; $014D02
	lsr.w	#1,d2	; $014D04
	add.w	d2,d1	; $014D06
	move.w	d1,(CAMERA_STORED_MIN_X_POS).w	; $014D08
	move.w	$10(a1),d1	; $014D0C
	sub.w	$10(a0),d1	; $014D10
	bpl.s	loc_014D18	; $014D14
	neg.w	d1	; $014D16
loc_014D18:
	lsr.w	#2,d1	; $014D18
	move.w	d1,(CAMERA_STORED_MAX_X_POS).w	; $014D1A
	bra.w	loc_014D6A	; $014D1E
loc_014D22:
	move.w	#$0,(CTRL_2_HELD_LOGICAL).w	; $014D22
	lea	(PLAYER_1).w,a1	; $014D28
	move.w	$10(a0),d0	; $014D2C
	move.w	$14(a0),d1	; $014D30
	subi.w	#$10,d1	; $014D34
	move.w	(CAMERA_STORED_MAX_X_POS).w,d2	; $014D38
	bclr	#$0,$2A(a0)	; $014D3C
	cmp.w	$10(a1),d0	; $014D42
	bcs.s	loc_014D50	; $014D46
	bset	#$0,$2A(a0)	; $014D48
	neg.w	d2	; $014D4E
loc_014D50:
	add.w	d2,$18(a0)	; $014D50
	cmp.w	$14(a1),d1	; $014D54
	bcc.s	loc_014D6A	; $014D58
	move.w	(CAMERA_STORED_MIN_X_POS).w,d2	; $014D5A
	cmp.w	$14(a1),d1	; $014D5E
	bcs.s	loc_014D66	; $014D62
	neg.w	d2	; $014D64
loc_014D66:
	add.w	d2,$1A(a0)	; $014D66
loc_014D6A:
	lea	(FLYING_CARRYING_SONIC_FLAG).w,a2	; $014D6A
	lea	(PLAYER_1).w,a1	; $014D6E
	move.w	(CTRL_1_HELD).w,d0	; $014D72
	bra.w	Tails_Carry_Sonic	; $014D76
Tails_Carry_Sonic:
	tst.b	(a2)	; $014D7A
	beq.w	loc_014EDC	; $014D7C
	cmpi.b	#$4,$5(a1)	; $014D80
	bcc.w	loc_014E26	; $014D86
	btst	#$1,$2A(a1)	; $014D8A
	beq.w	loc_014E1A	; $014D90
	move.w	($FFFFF744).w,d1	; $014D94
	cmp.w	$18(a1),d1	; $014D98
	bne.s	loc_014E1A	; $014D9C
	move.w	($FFFFF74C).w,d1	; $014D9E
	cmp.w	$1A(a1),d1	; $014DA2
	bne.s	loc_014E20	; $014DA6
	tst.b	$2E(a1)	; $014DA8
	bmi.s	loc_014E2A	; $014DAC
	andi.b	#$70,d0	; $014DAE
	beq.w	loc_014E34	; $014DB2
	clr.b	$2E(a1)	; $014DB6
	clr.b	(a2)	; $014DBA
	move.b	#$12,$1(a2)	; $014DBC
	andi.w	#$F00,d0	; $014DC2
	beq.w	loc_014DD0	; $014DC6
	move.b	#$3C,$1(a2)	; $014DCA
loc_014DD0:
	btst	#$A,d0	; $014DD0
	beq.s	loc_014DDC	; $014DD4
	move.w	#$FE00,$18(a1)	; $014DD6
loc_014DDC:
	btst	#$B,d0	; $014DDC
	beq.s	loc_014DE8	; $014DE0
	move.w	#$200,$18(a1)	; $014DE2
loc_014DE8:
	move.w	#$FC80,$1A(a1)	; $014DE8
	bset	#$1,$2A(a1)	; $014DEE
	move.b	#$1,$40(a1)	; $014DF4
	move.b	#$E,$1E(a1)	; $014DFA
	move.b	#$7,$1F(a1)	; $014E00
	move.b	#$2,$20(a1)	; $014E06
	bset	#$2,$2A(a1)	; $014E0C
	bclr	#$4,$2A(a1)	; $014E12
	rts	; $014E18
loc_014E1A:
	move.w	#$FF00,$1A(a1)	; $014E1A
loc_014E20:
	move.b	#$0,$40(a1)	; $014E20
loc_014E26:
	clr.b	$2E(a1)	; $014E26
loc_014E2A:
	clr.b	(a2)	; $014E2A
	move.b	#$3C,$1(a2)	; $014E2C
	rts	; $014E32
loc_014E34:
	move.w	$10(a0),$10(a1)	; $014E34
	move.w	$14(a0),$14(a1)	; $014E3A
	addi.w	#$1C,$14(a1)	; $014E40
	andi.b	#$FC,$4(a1)	; $014E46
	andi.b	#$FE,$2A(a1)	; $014E4C
	move.b	$2A(a0),d0	; $014E52
	andi.b	#$1,d0	; $014E56
	or.b	d0,$4(a1)	; $014E5A
	or.b	d0,$2A(a1)	; $014E5E
	subq.b	#1,$24(a1)	; $014E62
	bpl.s	loc_014EA0	; $014E66
	move.b	#$B,$24(a1)	; $014E68
	moveq	#$0,d1	; $014E6E
	move.b	$23(a1),d1	; $014E70
	addq.b	#1,$23(a1)	; $014E74
	move.b	AniRaw_Tails_Carry(pc,d1.w),d0	; $014E78
	cmpi.b	#$FF,d0	; $014E7C
	bne.s	loc_014E8C	; $014E80
	move.b	#$0,$23(a1)	; $014E82
	move.b	AniRaw_Tails_Carry(pc),d0	; $014E88
loc_014E8C:
	move.b	d0,$22(a1)	; $014E8C
	moveq	#$0,d0	; $014E90
	move.b	$22(a1),d0	; $014E92
	move.l	a2,-(a7)	; $014E96
	jsr	(loc_0137B2).l	; $014E98
	movea.l	(a7)+,a2	; $014E9E
loc_014EA0:
	move.w	$18(a0),($FFFFB018).w	; $014EA0
	move.w	$18(a0),($FFFFF744).w	; $014EA6
	move.w	$1A(a0),($FFFFB01A).w	; $014EAC
	move.w	$1A(a0),($FFFFF74C).w	; $014EB2
	movem.l	d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6,-(a7)	; $014EB8
	lea	(PLAYER_1).w,a0	; $014EBC
	bsr.w	Sonic_DoLevelCollision	; $014EC0
	movem.l	(a7)+,d0/d1/d2/d3/d4/d5/d6/d7/a0/a1/a2/a3/a4/a5/a6	; $014EC4
	rts	; $014EC8
AniRaw_Tails_Carry:
	dc.b $91,$91,$90,$90,$90,$90,$90,$90,$92,$92,$92,$92,$92,$92,$91,$91	; $014ECA data
	dc.b $FF,$00	; $014EDA data
loc_014EDC:
	tst.b	$1(a2)	; $014EDC
	beq.s	loc_014EEA	; $014EE0
	subq.b	#1,$1(a2)	; $014EE2
	bne.w	locret_014F3A	; $014EE6
loc_014EEA:
	move.w	$10(a1),d0	; $014EEA
	sub.w	$10(a0),d0	; $014EEE
	addi.w	#$10,d0	; $014EF2
	cmpi.w	#$20,d0	; $014EF6
	bcc.w	locret_014F3A	; $014EFA
	move.w	$14(a1),d1	; $014EFE
	sub.w	$14(a0),d1	; $014F02
	subi.w	#$20,d1	; $014F06
	cmpi.w	#$10,d1	; $014F0A
	bcc.w	locret_014F3A	; $014F0E
	tst.b	$2E(a1)	; $014F12
	bne.s	locret_014F3A	; $014F16
	cmpi.b	#$4,$5(a1)	; $014F18
	bcc.s	locret_014F3A	; $014F1E
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $014F20
	bne.s	locret_014F3A	; $014F24
	tst.b	$3D(a1)	; $014F26
	bne.s	locret_014F3A	; $014F2A
	bsr.s	sub_014F3C	; $014F2C
	moveq	#$4A,d0	; $014F2E
	jsr	(loc_00160A).l	; $014F30
	move.b	#$1,(a2)	; $014F36
locret_014F3A:
	rts	; $014F3A
sub_014F3C:
	clr.w	$18(a1)	; $014F3C
	clr.w	$1A(a1)	; $014F40
	clr.w	$1C(a1)	; $014F44
	clr.w	$26(a1)	; $014F48
	move.w	$10(a0),$10(a1)	; $014F4C
	move.w	$14(a0),$14(a1)	; $014F52
	addi.w	#$1C,$14(a1)	; $014F58
	move.w	#$2200,$20(a1)	; $014F5E
	move.b	#$0,$24(a1)	; $014F64
	move.b	#$0,$23(a1)	; $014F6A
	move.b	#$3,$2E(a1)	; $014F70
	bset	#$1,$2A(a1)	; $014F76
	bclr	#$4,$2A(a1)	; $014F7C
	move.b	#$0,$3D(a1)	; $014F82
	andi.b	#$FC,$4(a1)	; $014F88
	andi.b	#$FE,$2A(a1)	; $014F8E
	move.b	$2A(a0),d0	; $014F94
	andi.b	#$1,d0	; $014F98
	or.b	d0,$4(a1)	; $014F9C
	or.b	d0,$2A(a1)	; $014FA0
	move.w	$18(a0),($FFFFF744).w	; $014FA4
	move.w	$18(a0),$18(a1)	; $014FAA
	move.w	$1A(a0),($FFFFF74C).w	; $014FB0
	move.w	$1A(a0),$1A(a1)	; $014FB6
	rts	; $014FBC
Tails_Water:
	tst.b	(WATER_FLAG).w	; $014FBE
	bne.s	loc_014FC6	; $014FC2
locret_014FC4:
	rts	; $014FC4
loc_014FC6:
	move.w	(WATER_LEVEL).w,d0	; $014FC6
	cmp.w	$14(a0),d0	; $014FCA
	bge.s	loc_015030	; $014FCE
	bset	#$6,$2A(a0)	; $014FD0
	bne.s	locret_014FC4	; $014FD6
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $014FD8
	movea.l	a0,a1	; $014FDC
	bsr.w	Player_ResetAirTimer	; $014FDE
	move.l	#$18286,(BREATHING_BUBBLES_P2).w	; $014FE2
	move.b	#$81,($FFFFCBA2).w	; $014FEA
	move.l	a0,($FFFFCBB6).w	; $014FF0
	move.w	#$300,(a4)	; $014FF4
	move.w	#$6,$2(a4)	; $014FF8
	move.w	#$40,$4(a4)	; $014FFE
	cmpi.w	#$4,(TAILS_CPU_ROUTINE).w	; $015004
	beq.s	loc_015012	; $01500A
	tst.b	$2E(a0)	; $01500C
	bne.s	locret_014FC4	; $015010
loc_015012:
	asr.w	$18(a0)	; $015012
	asr.w	$1A(a0)	; $015016
	asr.w	$1A(a0)	; $01501A
	beq.s	locret_014FC4	; $01501E
	move.w	#$100,$20(a6)	; $015020
	move.w	#$39,d0	; $015026
	jmp	(loc_00160A).l	; $01502A
loc_015030:
	bclr	#$6,$2A(a0)	; $015030
	beq.s	locret_014FC4	; $015036
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $015038
	movea.l	a0,a1	; $01503C
	bsr.w	Player_ResetAirTimer	; $01503E
	move.w	#$600,(a4)	; $015042
	move.w	#$C,$2(a4)	; $015046
	move.w	#$80,$4(a4)	; $01504C
	cmpi.b	#$4,$5(a0)	; $015052
	beq.s	loc_015076	; $015058
	cmpi.w	#$4,(TAILS_CPU_ROUTINE).w	; $01505A
	beq.s	loc_015068	; $015060
	tst.b	$2E(a0)	; $015062
	bne.s	loc_015076	; $015066
loc_015068:
	move.w	$1A(a0),d0	; $015068
	cmpi.w	#$FC00,d0	; $01506C
	blt.s	loc_015076	; $015070
	asl.w	$1A(a0)	; $015072
loc_015076:
	cmpi.b	#$1C,$20(a0)	; $015076
	beq.w	locret_014FC4	; $01507C
	tst.w	$1A(a0)	; $015080
	beq.w	locret_014FC4	; $015084
	move.w	#$100,$20(a6)	; $015088
	cmpi.w	#$F000,$1A(a0)	; $01508E
	bgt.s	loc_01509C	; $015094
	move.w	#$F000,$1A(a0)	; $015096
loc_01509C:
	move.w	#$39,d0	; $01509C
	jmp	(loc_00160A).l	; $0150A0
Tails_Stand_Path:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $0150A6
	beq.s	loc_0150BE	; $0150AA
	lea	(PLAYER_1).w,a1	; $0150AC
	clr.b	$2E(a1)	; $0150B0
	bset	#$1,$2A(a1)	; $0150B4
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $0150BA
loc_0150BE:
	bsr.w	Tails_Spindash	; $0150BE
	bsr.w	Tails_Jump	; $0150C2
	bsr.w	Tails_SlopeResist	; $0150C6
	bsr.w	Tails_InputAcceleration_Path	; $0150CA
	bsr.w	Tails_Roll	; $0150CE
	bsr.w	Tails_Check_Screen_Boundaries	; $0150D2
	jsr	(MoveSprite2_01A5A4).l	; $0150D6
	bsr.w	Player_AnglePos	; $0150DC
	bsr.w	Tails_SlopeRepel	; $0150E0
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $0150E4
	beq.s	locret_015108	; $0150E8
	bsr.w	sub_0108D0	; $0150EA
	tst.w	d1	; $0150EE
	bmi.w	Kill_Character	; $0150F0
	movem.l	a4/a5/a6,-(a7)	; $0150F4
	bsr.w	CheckLeftWallDist	; $0150F8
	movem.l	(a7)+,a4/a5/a6	; $0150FC
	tst.w	d1	; $015100
	bpl.s	locret_015108	; $015102
	sub.w	d1,$10(a0)	; $015104
locret_015108:
	rts	; $015108
Tails_Stand_Freespace:
	tst.b	$2F(a0)	; $01510A
	bne.s	Tails_FlyingSwimming	; $01510E
	bsr.w	Tails_JumpHeight	; $015110
	bsr.w	Tails_InputAcceleration_Freespace	; $015114
	bsr.w	Tails_Check_Screen_Boundaries	; $015118
	jsr	(MoveSprite_01A584).l	; $01511C
	btst	#$6,$2A(a0)	; $015122
	beq.s	loc_015130	; $015128
	subi.w	#$28,$1A(a0)	; $01512A
loc_015130:
	bsr.w	Tails_JumpAngle	; $015130
	bsr.w	Tails_DoLevelCollision	; $015134
	rts	; $015138
Tails_FlyingSwimming:
	bsr.w	Tails_Move_FlySwim	; $01513A
	bsr.w	Tails_InputAcceleration_Freespace	; $01513E
	bsr.w	Tails_Check_Screen_Boundaries	; $015142
	jsr	(MoveSprite2_01A5A4).l	; $015146
	bsr.w	Tails_JumpAngle	; $01514C
	movem.l	a4/a5/a6,-(a7)	; $015150
	bsr.w	Tails_DoLevelCollision	; $015154
	movem.l	(a7)+,a4/a5/a6	; $015158
	tst.w	(PLAYER_MODE).w	; $01515C
	bne.s	locret_015172	; $015160
	lea	(FLYING_CARRYING_SONIC_FLAG).w,a2	; $015162
	lea	(PLAYER_1).w,a1	; $015166
	move.w	(CTRL_1_HELD).w,d0	; $01516A
	bsr.w	Tails_Carry_Sonic	; $01516E
locret_015172:
	rts	; $015172
Tails_Move_FlySwim:
	move.b	($FFFFFE05).w,d0	; $015174
	andi.b	#$1,d0	; $015178
	beq.s	loc_015188	; $01517C
	tst.b	$25(a0)	; $01517E
	beq.s	loc_015188	; $015182
	subq.b	#1,$25(a0)	; $015184
loc_015188:
	cmpi.b	#$1,$2F(a0)	; $015188
	beq.s	loc_0151B2	; $01518E
	cmpi.w	#$FF00,$1A(a0)	; $015190
	blt.s	loc_0151AA	; $015196
	subi.w	#$20,$1A(a0)	; $015198
	addq.b	#1,$2F(a0)	; $01519E
	cmpi.b	#$20,$2F(a0)	; $0151A2
	bne.s	loc_0151B0	; $0151A8
loc_0151AA:
	move.b	#$1,$2F(a0)	; $0151AA
loc_0151B0:
	bra.s	loc_0151E4	; $0151B0
loc_0151B2:
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $0151B2
	andi.b	#$70,d0	; $0151B6
	beq.s	loc_0151DE	; $0151BA
	cmpi.w	#$FF00,$1A(a0)	; $0151BC
	blt.s	loc_0151DE	; $0151C2
	tst.b	$25(a0)	; $0151C4
	beq.s	loc_0151DE	; $0151C8
	btst	#$6,$2A(a0)	; $0151CA
	beq.s	loc_0151D8	; $0151D0
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $0151D2
	bne.s	loc_0151DE	; $0151D6
loc_0151D8:
	move.b	#$2,$2F(a0)	; $0151D8
loc_0151DE:
	addi.w	#$8,$1A(a0)	; $0151DE
loc_0151E4:
	move.w	(CAMERA_MIN_Y_POS).w,d0	; $0151E4
	addi.w	#$10,d0	; $0151E8
	cmp.w	$14(a0),d0	; $0151EC
	blt.s	Tails_Set_Flying_Animation	; $0151F0
	tst.w	$1A(a0)	; $0151F2
	bpl.s	Tails_Set_Flying_Animation	; $0151F6
	move.w	#$0,$1A(a0)	; $0151F8
Tails_Set_Flying_Animation:
	btst	#$6,$2A(a0)	; $0151FE
	bne.s	loc_015266	; $015204
	moveq	#$20,d0	; $015206
	tst.w	($FFFFFFD8).w	; $015208
	bne.s	loc_015246	; $01520C
	tst.w	$1A(a0)	; $01520E
	bpl.s	loc_015216	; $015212
	moveq	#$21,d0	; $015214
loc_015216:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $015216
	beq.s	loc_01521E	; $01521A
	addq.b	#2,d0	; $01521C
loc_01521E:
	tst.b	$25(a0)	; $01521E
	bne.s	loc_015246	; $015222
	moveq	#$24,d0	; $015224
	move.b	d0,$20(a0)	; $015226
	tst.b	$4(a0)	; $01522A
	bpl.s	locret_015244	; $01522E
	move.b	($FFFFFE05).w,d0	; $015230
	addq.b	#8,d0	; $015234
	andi.b	#$F,d0	; $015236
	bne.s	locret_015244	; $01523A
	moveq	#-$45,d0	; $01523C
	jsr	(loc_00160A).l	; $01523E
locret_015244:
	rts	; $015244
loc_015246:
	move.b	d0,$20(a0)	; $015246
	tst.b	$4(a0)	; $01524A
	bpl.s	locret_015264	; $01524E
	move.b	($FFFFFE05).w,d0	; $015250
	addq.b	#8,d0	; $015254
	andi.b	#$F,d0	; $015256
	bne.s	locret_015264	; $01525A
	moveq	#-$46,d0	; $01525C
	jsr	(loc_00160A).l	; $01525E
locret_015264:
	rts	; $015264
loc_015266:
	moveq	#$25,d0	; $015266
	tst.w	$1A(a0)	; $015268
	bpl.s	loc_015270	; $01526C
	moveq	#$26,d0	; $01526E
loc_015270:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $015270
	beq.s	loc_015278	; $015274
	moveq	#$27,d0	; $015276
loc_015278:
	tst.b	$25(a0)	; $015278
	bne.s	loc_015280	; $01527C
	moveq	#$28,d0	; $01527E
loc_015280:
	move.b	d0,$20(a0)	; $015280
	rts	; $015284
Tails_Spin_Path:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $015286
	beq.s	loc_01529E	; $01528A
	lea	(PLAYER_1).w,a1	; $01528C
	clr.b	$2E(a1)	; $015290
	bset	#$1,$2A(a1)	; $015294
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $01529A
loc_01529E:
	tst.b	$3D(a0)	; $01529E
	bne.s	loc_0152A8	; $0152A2
	bsr.w	Tails_Jump	; $0152A4
loc_0152A8:
	bsr.w	Tails_RollRepel	; $0152A8
	bsr.w	Tails_RollSpeed	; $0152AC
	bsr.w	Tails_Check_Screen_Boundaries	; $0152B0
	jsr	(MoveSprite2_01A5A4).l	; $0152B4
	bsr.w	Player_AnglePos	; $0152BA
	bsr.w	Tails_SlopeRepel	; $0152BE
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $0152C2
	beq.s	locret_0152E6	; $0152C6
	bsr.w	sub_0108D0	; $0152C8
	tst.w	d1	; $0152CC
	bmi.w	Kill_Character	; $0152CE
	movem.l	a4/a5/a6,-(a7)	; $0152D2
	bsr.w	CheckLeftWallDist	; $0152D6
	movem.l	(a7)+,a4/a5/a6	; $0152DA
	tst.w	d1	; $0152DE
	bpl.s	locret_0152E6	; $0152E0
	sub.w	d1,$10(a0)	; $0152E2
locret_0152E6:
	rts	; $0152E6
Tails_Spin_Freespace:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $0152E8
	beq.s	loc_015300	; $0152EC
	lea	(PLAYER_1).w,a1	; $0152EE
	clr.b	$2E(a1)	; $0152F2
	bset	#$1,$2A(a1)	; $0152F6
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $0152FC
loc_015300:
	bsr.w	Tails_JumpHeight	; $015300
	bsr.w	Tails_InputAcceleration_Freespace	; $015304
	bsr.w	Tails_Check_Screen_Boundaries	; $015308
	jsr	(MoveSprite_01A584).l	; $01530C
	btst	#$6,$2A(a0)	; $015312
	beq.s	loc_015320	; $015318
	subi.w	#$28,$1A(a0)	; $01531A
loc_015320:
	bsr.w	Tails_JumpAngle	; $015320
	bsr.w	Tails_DoLevelCollision	; $015324
	rts	; $015328
Tails_InputAcceleration_Path:
	move.w	(a4),d6	; $01532A
	move.w	$2(a4),d5	; $01532C
	move.w	$4(a4),d4	; $015330
	tst.b	$2B(a0)	; $015334
	bmi.w	loc_015476	; $015338
	tst.w	$32(a0)	; $01533C
	bne.w	loc_015438	; $015340
	btst	#$2,(CTRL_2_HELD_LOGICAL).w	; $015344
	beq.s	loc_015350	; $01534A
	bsr.w	sub_015520	; $01534C
loc_015350:
	btst	#$3,(CTRL_2_HELD_LOGICAL).w	; $015350
	beq.s	loc_01535C	; $015356
	bsr.w	sub_0155AC	; $015358
loc_01535C:
	move.b	$26(a0),d0	; $01535C
	addi.b	#$20,d0	; $015360
	andi.b	#$C0,d0	; $015364
	bne.w	loc_015438	; $015368
	tst.w	$1C(a0)	; $01536C
	bne.w	loc_015438	; $015370
	bclr	#$5,$2A(a0)	; $015374
	move.b	#$5,$20(a0)	; $01537A
	btst	#$3,$2A(a0)	; $015380
	beq.s	loc_0153B2	; $015386
	movea.w	$42(a0),a1	; $015388
	tst.b	$2A(a1)	; $01538C
	bmi.s	loc_0153E4	; $015390
	moveq	#$0,d1	; $015392
	move.b	$7(a1),d1	; $015394
	move.w	d1,d2	; $015398
	add.w	d2,d2	; $01539A
	subq.w	#4,d2	; $01539C
	add.w	$10(a0),d1	; $01539E
	sub.w	$10(a1),d1	; $0153A2
	cmpi.w	#$4,d1	; $0153A6
	blt.s	loc_0153D6	; $0153AA
	cmp.w	d2,d1	; $0153AC
	bge.s	loc_0153C6	; $0153AE
	bra.s	loc_0153E4	; $0153B0
loc_0153B2:
	jsr	(ChkFloorEdge).l	; $0153B2
	cmpi.w	#$C,d1	; $0153B8
	blt.s	loc_0153E4	; $0153BC
	cmpi.b	#$3,$3A(a0)	; $0153BE
	bne.s	loc_0153CE	; $0153C4
loc_0153C6:
	bclr	#$0,$2A(a0)	; $0153C6
	bra.s	loc_0153DC	; $0153CC
loc_0153CE:
	cmpi.b	#$3,$3B(a0)	; $0153CE
	bne.s	loc_0153E4	; $0153D4
loc_0153D6:
	bset	#$0,$2A(a0)	; $0153D6
loc_0153DC:
	move.b	#$6,$20(a0)	; $0153DC
	bra.s	loc_015438	; $0153E2
loc_0153E4:
	btst	#$0,(CTRL_2_HELD_LOGICAL).w	; $0153E4
	beq.s	loc_01540E	; $0153EA
	move.b	#$7,$20(a0)	; $0153EC
	addq.b	#1,$39(a0)	; $0153F2
	cmpi.b	#$78,$39(a0)	; $0153F6
	bcs.s	loc_01543E	; $0153FC
	move.b	#$78,$39(a0)	; $0153FE
	cmpi.w	#$C8,(a5)	; $015404
	beq.s	loc_01544A	; $015408
	addq.w	#2,(a5)	; $01540A
	bra.s	loc_01544A	; $01540C
loc_01540E:
	btst	#$1,(CTRL_2_HELD_LOGICAL).w	; $01540E
	beq.s	loc_015438	; $015414
	move.b	#$8,$20(a0)	; $015416
	addq.b	#1,$39(a0)	; $01541C
	cmpi.b	#$78,$39(a0)	; $015420
	bcs.s	loc_01543E	; $015426
	move.b	#$78,$39(a0)	; $015428
	cmpi.w	#$8,(a5)	; $01542E
	beq.s	loc_01544A	; $015432
	subq.w	#2,(a5)	; $015434
	bra.s	loc_01544A	; $015436
loc_015438:
	move.b	#$0,$39(a0)	; $015438
loc_01543E:
	cmpi.w	#$60,(a5)	; $01543E
	beq.s	loc_01544A	; $015442
	bcc.s	loc_015448	; $015444
	addq.w	#4,(a5)	; $015446
loc_015448:
	subq.w	#2,(a5)	; $015448
loc_01544A:
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $01544A
	andi.b	#$C,d0	; $01544E
	bne.s	loc_015476	; $015452
	move.w	$1C(a0),d0	; $015454
	beq.s	loc_015476	; $015458
	bmi.s	loc_01546A	; $01545A
	sub.w	d5,d0	; $01545C
	bcc.s	loc_015464	; $01545E
	move.w	#$0,d0	; $015460
loc_015464:
	move.w	d0,$1C(a0)	; $015464
	bra.s	loc_015476	; $015468
loc_01546A:
	add.w	d5,d0	; $01546A
	bcc.s	loc_015472	; $01546C
	move.w	#$0,d0	; $01546E
loc_015472:
	move.w	d0,$1C(a0)	; $015472
loc_015476:
	move.b	$26(a0),d0	; $015476
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $01547A
	muls.w	$1C(a0),d1	; $015480
	asr.l	#8,d1	; $015484
	move.w	d1,$18(a0)	; $015486
	muls.w	$1C(a0),d0	; $01548A
	asr.l	#8,d0	; $01548E
	move.w	d0,$1A(a0)	; $015490
loc_015494:
	btst	#$6,$2E(a0)	; $015494
	bne.w	locret_01551E	; $01549A
	move.b	$26(a0),d0	; $01549E
	addi.b	#$40,d0	; $0154A2
	bmi.s	locret_01551E	; $0154A6
	move.b	#$40,d1	; $0154A8
	tst.w	$1C(a0)	; $0154AC
	beq.s	locret_01551E	; $0154B0
	bmi.s	loc_0154B6	; $0154B2
	neg.w	d1	; $0154B4
loc_0154B6:
	move.b	$26(a0),d0	; $0154B6
	add.b	d1,d0	; $0154BA
	move.w	d0,-(a7)	; $0154BC
	bsr.w	sub_0106AE	; $0154BE
	move.w	(a7)+,d0	; $0154C2
	tst.w	d1	; $0154C4
	bpl.s	locret_01551E	; $0154C6
	asl.w	#8,d1	; $0154C8
	addi.b	#$20,d0	; $0154CA
	andi.b	#$C0,d0	; $0154CE
	beq.s	loc_01551A	; $0154D2
	cmpi.b	#$40,d0	; $0154D4
	beq.s	loc_015500	; $0154D8
	cmpi.b	#$80,d0	; $0154DA
	beq.s	loc_0154FA	; $0154DE
	add.w	d1,$18(a0)	; $0154E0
	move.w	#$0,$1C(a0)	; $0154E4
	btst	#$0,$2A(a0)	; $0154EA
	bne.s	locret_0154F8	; $0154F0
	bset	#$5,$2A(a0)	; $0154F2
locret_0154F8:
	rts	; $0154F8
loc_0154FA:
	sub.w	d1,$1A(a0)	; $0154FA
	rts	; $0154FE
loc_015500:
	sub.w	d1,$18(a0)	; $015500
	move.w	#$0,$1C(a0)	; $015504
	btst	#$0,$2A(a0)	; $01550A
	beq.s	locret_0154F8	; $015510
	bset	#$5,$2A(a0)	; $015512
	rts	; $015518
loc_01551A:
	add.w	d1,$1A(a0)	; $01551A
locret_01551E:
	rts	; $01551E
sub_015520:
	move.w	$1C(a0),d0	; $015520
	beq.s	loc_015528	; $015524
	bpl.s	loc_01555A	; $015526
loc_015528:
	bset	#$0,$2A(a0)	; $015528
	bne.s	loc_01553C	; $01552E
	bclr	#$5,$2A(a0)	; $015530
	move.b	#$1,$21(a0)	; $015536
loc_01553C:
	sub.w	d5,d0	; $01553C
	move.w	d6,d1	; $01553E
	neg.w	d1	; $015540
	cmp.w	d1,d0	; $015542
	bgt.s	loc_01554E	; $015544
	add.w	d5,d0	; $015546
	cmp.w	d1,d0	; $015548
	ble.s	loc_01554E	; $01554A
	move.w	d1,d0	; $01554C
loc_01554E:
	move.w	d0,$1C(a0)	; $01554E
	move.b	#$0,$20(a0)	; $015552
	rts	; $015558
loc_01555A:
	sub.w	d4,d0	; $01555A
	bcc.s	loc_015562	; $01555C
	move.w	#$FF80,d0	; $01555E
loc_015562:
	move.w	d0,$1C(a0)	; $015562
	move.b	$26(a0),d0	; $015566
	addi.b	#$20,d0	; $01556A
	andi.b	#$C0,d0	; $01556E
	bne.s	locret_0155AA	; $015572
	cmpi.w	#$400,d0	; $015574
	blt.s	locret_0155AA	; $015578
	tst.b	$2D(a0)	; $01557A
	bmi.s	locret_0155AA	; $01557E
	move.w	#$36,d0	; $015580
	jsr	(loc_00160A).l	; $015584
	move.b	#$D,$20(a0)	; $01558A
	bclr	#$0,$2A(a0)	; $015590
	cmpi.b	#$C,$2C(a0)	; $015596
	bcs.s	locret_0155AA	; $01559C
	move.b	#$6,$5(a6)	; $01559E
	move.b	#$15,$22(a6)	; $0155A4
locret_0155AA:
	rts	; $0155AA
sub_0155AC:
	move.w	$1C(a0),d0	; $0155AC
	bmi.s	loc_0155E0	; $0155B0
	bclr	#$0,$2A(a0)	; $0155B2
	beq.s	loc_0155C6	; $0155B8
	bclr	#$5,$2A(a0)	; $0155BA
	move.b	#$1,$21(a0)	; $0155C0
loc_0155C6:
	add.w	d5,d0	; $0155C6
	cmp.w	d6,d0	; $0155C8
	blt.s	loc_0155D4	; $0155CA
	sub.w	d5,d0	; $0155CC
	cmp.w	d6,d0	; $0155CE
	bge.s	loc_0155D4	; $0155D0
	move.w	d6,d0	; $0155D2
loc_0155D4:
	move.w	d0,$1C(a0)	; $0155D4
	move.b	#$0,$20(a0)	; $0155D8
	rts	; $0155DE
loc_0155E0:
	add.w	d4,d0	; $0155E0
	bcc.s	loc_0155E8	; $0155E2
	move.w	#$80,d0	; $0155E4
loc_0155E8:
	move.w	d0,$1C(a0)	; $0155E8
	move.b	$26(a0),d0	; $0155EC
	addi.b	#$20,d0	; $0155F0
	andi.b	#$C0,d0	; $0155F4
	bne.s	locret_015630	; $0155F8
	cmpi.w	#$FC00,d0	; $0155FA
	bgt.s	locret_015630	; $0155FE
	tst.b	$2D(a0)	; $015600
	bmi.s	locret_015630	; $015604
	move.w	#$36,d0	; $015606
	jsr	(loc_00160A).l	; $01560A
	move.b	#$D,$20(a0)	; $015610
	bset	#$0,$2A(a0)	; $015616
	cmpi.b	#$C,$2C(a0)	; $01561C
	bcs.s	locret_015630	; $015622
	move.b	#$6,$5(a6)	; $015624
	move.b	#$15,$22(a6)	; $01562A
locret_015630:
	rts	; $015630
Tails_RollSpeed:
	move.w	(a4),d6	; $015632
	asl.w	#1,d6	; $015634
	move.w	$2(a4),d5	; $015636
	asr.w	#1,d5	; $01563A
	move.w	$4(a4),d4	; $01563C
	asr.w	#2,d4	; $015640
	tst.b	$3D(a0)	; $015642
	bmi.w	loc_0156D8	; $015646
	tst.b	$2B(a0)	; $01564A
	bmi.w	loc_0156D8	; $01564E
	tst.w	$32(a0)	; $015652
	bne.s	loc_015670	; $015656
	btst	#$2,(CTRL_2_HELD_LOGICAL).w	; $015658
	beq.s	loc_015664	; $01565E
	bsr.w	sub_01571A	; $015660
loc_015664:
	btst	#$3,(CTRL_2_HELD_LOGICAL).w	; $015664
	beq.s	loc_015670	; $01566A
	bsr.w	sub_01573E	; $01566C
loc_015670:
	move.w	$1C(a0),d0	; $015670
	beq.s	loc_015692	; $015674
	bmi.s	loc_015686	; $015676
	sub.w	d5,d0	; $015678
	bcc.s	loc_015680	; $01567A
	move.w	#$0,d0	; $01567C
loc_015680:
	move.w	d0,$1C(a0)	; $015680
	bra.s	loc_015692	; $015684
loc_015686:
	add.w	d5,d0	; $015686
	bcc.s	loc_01568E	; $015688
	move.w	#$0,d0	; $01568A
loc_01568E:
	move.w	d0,$1C(a0)	; $01568E
loc_015692:
	tst.w	$1C(a0)	; $015692
	bne.s	loc_0156D8	; $015696
	tst.b	$3D(a0)	; $015698
	bne.s	loc_0156C6	; $01569C
	bclr	#$2,$2A(a0)	; $01569E
	move.b	$1E(a0),d0	; $0156A4
	move.b	$44(a0),$1E(a0)	; $0156A8
	move.b	$45(a0),$1F(a0)	; $0156AE
	move.b	#$5,$20(a0)	; $0156B4
	sub.b	$44(a0),d0	; $0156BA
	ext.w	d0	; $0156BE
	add.w	d0,$14(a0)	; $0156C0
	bra.s	loc_0156D8	; $0156C4
loc_0156C6:
	move.w	#$400,$1C(a0)	; $0156C6
	btst	#$0,$2A(a0)	; $0156CC
	beq.s	loc_0156D8	; $0156D2
	neg.w	$1C(a0)	; $0156D4
loc_0156D8:
	cmpi.w	#$60,(a5)	; $0156D8
	beq.s	loc_0156E4	; $0156DC
	bcc.s	loc_0156E2	; $0156DE
	addq.w	#4,(a5)	; $0156E0
loc_0156E2:
	subq.w	#2,(a5)	; $0156E2
loc_0156E4:
	move.b	$26(a0),d0	; $0156E4
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0156E8
	muls.w	$1C(a0),d0	; $0156EE
	asr.l	#8,d0	; $0156F2
	move.w	d0,$1A(a0)	; $0156F4
	muls.w	$1C(a0),d1	; $0156F8
	asr.l	#8,d1	; $0156FC
	cmpi.w	#$1000,d1	; $0156FE
	ble.s	loc_015708	; $015702
	move.w	#$1000,d1	; $015704
loc_015708:
	cmpi.w	#$F000,d1	; $015708
	bge.s	loc_015712	; $01570C
	move.w	#$F000,d1	; $01570E
loc_015712:
	move.w	d1,$18(a0)	; $015712
	bra.w	loc_015494	; $015716
sub_01571A:
	move.w	$1C(a0),d0	; $01571A
	beq.s	loc_015722	; $01571E
	bpl.s	loc_015730	; $015720
loc_015722:
	bset	#$0,$2A(a0)	; $015722
	move.b	#$2,$20(a0)	; $015728
	rts	; $01572E
loc_015730:
	sub.w	d4,d0	; $015730
	bcc.s	loc_015738	; $015732
	move.w	#$FF80,d0	; $015734
loc_015738:
	move.w	d0,$1C(a0)	; $015738
	rts	; $01573C
sub_01573E:
	move.w	$1C(a0),d0	; $01573E
	bmi.s	loc_015752	; $015742
	bclr	#$0,$2A(a0)	; $015744
	move.b	#$2,$20(a0)	; $01574A
	rts	; $015750
loc_015752:
	add.w	d4,d0	; $015752
	bcc.s	loc_01575A	; $015754
	move.w	#$80,d0	; $015756
loc_01575A:
	move.w	d0,$1C(a0)	; $01575A
	rts	; $01575E
Tails_InputAcceleration_Freespace:
	move.w	(a4),d6	; $015760
	move.w	$2(a4),d5	; $015762
	asl.w	#1,d5	; $015766
	btst	#$4,$2A(a0)	; $015768
	bne.s	loc_0157B4	; $01576E
	move.w	$18(a0),d0	; $015770
	btst	#$2,(CTRL_2_HELD_LOGICAL).w	; $015774
	beq.s	loc_015794	; $01577A
	bset	#$0,$2A(a0)	; $01577C
	sub.w	d5,d0	; $015782
	move.w	d6,d1	; $015784
	neg.w	d1	; $015786
	cmp.w	d1,d0	; $015788
	bgt.s	loc_015794	; $01578A
	add.w	d5,d0	; $01578C
	cmp.w	d1,d0	; $01578E
	ble.s	loc_015794	; $015790
	move.w	d1,d0	; $015792
loc_015794:
	btst	#$3,(CTRL_2_HELD_LOGICAL).w	; $015794
	beq.s	loc_0157B0	; $01579A
	bclr	#$0,$2A(a0)	; $01579C
	add.w	d5,d0	; $0157A2
	cmp.w	d6,d0	; $0157A4
	blt.s	loc_0157B0	; $0157A6
	sub.w	d5,d0	; $0157A8
	cmp.w	d6,d0	; $0157AA
	bge.s	loc_0157B0	; $0157AC
	move.w	d6,d0	; $0157AE
loc_0157B0:
	move.w	d0,$18(a0)	; $0157B0
loc_0157B4:
	cmpi.w	#$60,(a5)	; $0157B4
	beq.s	loc_0157C0	; $0157B8
	bcc.s	loc_0157BE	; $0157BA
	addq.w	#4,(a5)	; $0157BC
loc_0157BE:
	subq.w	#2,(a5)	; $0157BE
loc_0157C0:
	cmpi.w	#$FC00,$1A(a0)	; $0157C0
	bcs.s	locret_0157EE	; $0157C6
	move.w	$18(a0),d0	; $0157C8
	move.w	d0,d1	; $0157CC
	asr.w	#5,d1	; $0157CE
	beq.s	locret_0157EE	; $0157D0
	bmi.s	loc_0157E2	; $0157D2
	sub.w	d1,d0	; $0157D4
	bcc.s	loc_0157DC	; $0157D6
	move.w	#$0,d0	; $0157D8
loc_0157DC:
	move.w	d0,$18(a0)	; $0157DC
	rts	; $0157E0
loc_0157E2:
	sub.w	d1,d0	; $0157E2
	bcs.s	loc_0157EA	; $0157E4
	move.w	#$0,d0	; $0157E6
loc_0157EA:
	move.w	d0,$18(a0)	; $0157EA
locret_0157EE:
	rts	; $0157EE
Tails_Check_Screen_Boundaries:
	move.l	$10(a0),d1	; $0157F0
	move.w	$18(a0),d0	; $0157F4
	ext.l	d0	; $0157F8
	asl.l	#8,d0	; $0157FA
	add.l	d0,d1	; $0157FC
	swap	d1	; $0157FE
	move.w	(CAMERA_MIN_X_POS).w,d0	; $015800
	addi.w	#$10,d0	; $015804
	cmp.w	d1,d0	; $015808
	bhi.s	loc_015834	; $01580A
	move.w	(CAMERA_MAX_X_POS).w,d0	; $01580C
	addi.w	#$128,d0	; $015810
	cmp.w	d1,d0	; $015814
	bls.s	loc_015834	; $015816
loc_015818:
	tst.b	(DISABLE_DEATH_PLANE).w	; $015818
	bne.s	locret_01582C	; $01581C
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $01581E
	addi.w	#$E0,d0	; $015822
	cmp.w	$14(a0),d0	; $015826
	blt.s	loc_01582E	; $01582A
locret_01582C:
	rts	; $01582C
loc_01582E:
	jmp	(Kill_Character).l	; $01582E
loc_015834:
	move.w	d0,$10(a0)	; $015834
	move.w	#$0,$12(a0)	; $015838
	move.w	#$0,$18(a0)	; $01583E
	move.w	#$0,$1C(a0)	; $015844
	bra.s	loc_015818	; $01584A
Tails_Roll:
	tst.b	$2B(a0)	; $01584C
	bmi.s	locret_015872	; $015850
	move.w	$1C(a0),d0	; $015852
	bpl.s	loc_01585A	; $015856
	neg.w	d0	; $015858
loc_01585A:
	cmpi.w	#$80,d0	; $01585A
	bcs.s	locret_015872	; $01585E
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $015860
	andi.b	#$C,d0	; $015864
	bne.s	locret_015872	; $015868
	btst	#$1,(CTRL_2_HELD_LOGICAL).w	; $01586A
	bne.s	loc_015874	; $015870
locret_015872:
	rts	; $015872
loc_015874:
	btst	#$2,$2A(a0)	; $015874
	beq.s	loc_01587E	; $01587A
	rts	; $01587C
loc_01587E:
	bset	#$2,$2A(a0)	; $01587E
	move.b	#$E,$1E(a0)	; $015884
	move.b	#$7,$1F(a0)	; $01588A
	move.b	#$2,$20(a0)	; $015890
	addq.w	#1,$14(a0)	; $015896
	move.w	#$3C,d0	; $01589A
	jsr	(loc_00160A).l	; $01589E
	tst.w	$1C(a0)	; $0158A4
	bne.s	locret_0158B0	; $0158A8
	move.w	#$200,$1C(a0)	; $0158AA
locret_0158B0:
	rts	; $0158B0
Tails_Jump:
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $0158B2
	andi.b	#$70,d0	; $0158B6
	beq.w	locret_015968	; $0158BA
	moveq	#$0,d0	; $0158BE
	move.b	$26(a0),d0	; $0158C0
	addi.b	#$80,d0	; $0158C4
	movem.l	a4/a5/a6,-(a7)	; $0158C8
	bsr.w	CalcRoomOverHead	; $0158CC
	movem.l	(a7)+,a4/a5/a6	; $0158D0
	cmpi.w	#$6,d1	; $0158D4
	blt.w	locret_015968	; $0158D8
	move.w	#$680,d2	; $0158DC
	btst	#$6,$2A(a0)	; $0158E0
	beq.s	loc_0158EC	; $0158E6
	move.w	#$380,d2	; $0158E8
loc_0158EC:
	moveq	#$0,d0	; $0158EC
	move.b	$26(a0),d0	; $0158EE
	subi.b	#$40,d0	; $0158F2
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0158F6
	muls.w	d2,d1	; $0158FC
	asr.l	#8,d1	; $0158FE
	add.w	d1,$18(a0)	; $015900
	muls.w	d2,d0	; $015904
	asr.l	#8,d0	; $015906
	add.w	d0,$1A(a0)	; $015908
	bset	#$1,$2A(a0)	; $01590C
	bclr	#$5,$2A(a0)	; $015912
	addq.l	#4,a7	; $015918
	move.b	#$1,$40(a0)	; $01591A
	clr.b	$3C(a0)	; $015920
	move.w	#$62,d0	; $015924
	jsr	(loc_00160A).l	; $015928
	move.b	$44(a0),$1E(a0)	; $01592E
	move.b	$45(a0),$1F(a0)	; $015934
	btst	#$2,$2A(a0)	; $01593A
	bne.s	loc_01596A	; $015940
	move.b	#$E,$1E(a0)	; $015942
	move.b	#$7,$1F(a0)	; $015948
	move.b	#$2,$20(a0)	; $01594E
	bset	#$2,$2A(a0)	; $015954
	move.b	$1E(a0),d0	; $01595A
	sub.b	$44(a0),d0	; $01595E
	ext.w	d0	; $015962
	sub.w	d0,$14(a0)	; $015964
locret_015968:
	rts	; $015968
loc_01596A:
	bset	#$4,$2A(a0)	; $01596A
	rts	; $015970
Tails_JumpHeight:
	tst.b	$40(a0)	; $015972
	beq.s	loc_01599E	; $015976
	move.w	#$FC00,d1	; $015978
	btst	#$6,$2A(a0)	; $01597C
	beq.s	loc_015988	; $015982
	move.w	#$FE00,d1	; $015984
loc_015988:
	cmp.w	$1A(a0),d1	; $015988
	ble.s	Tails_Test_For_Flight	; $01598C
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $01598E
	andi.b	#$70,d0	; $015992
	bne.s	locret_01599C	; $015996
	move.w	d1,$1A(a0)	; $015998
locret_01599C:
	rts	; $01599C
loc_01599E:
	tst.b	$3D(a0)	; $01599E
	bne.s	locret_0159B2	; $0159A2
	cmpi.w	#$F040,$1A(a0)	; $0159A4
	bge.s	locret_0159B2	; $0159AA
	move.w	#$F040,$1A(a0)	; $0159AC
locret_0159B2:
	rts	; $0159B2
Tails_Test_For_Flight:
	tst.b	$2F(a0)	; $0159B4
	bne.w	locret_015A14	; $0159B8
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $0159BC
	andi.b	#$70,d0	; $0159C0
	beq.w	locret_015A14	; $0159C4
	cmpi.w	#$2,(PLAYER_MODE).w	; $0159C8
	beq.s	loc_0159D6	; $0159CE
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $0159D0
	beq.s	locret_015A14	; $0159D4
loc_0159D6:
	btst	#$2,$2A(a0)	; $0159D6
	beq.s	loc_0159FE	; $0159DC
	bclr	#$2,$2A(a0)	; $0159DE
	move.b	$1E(a0),d1	; $0159E4
	move.b	$44(a0),$1E(a0)	; $0159E8
	move.b	$45(a0),$1F(a0)	; $0159EE
	sub.b	$44(a0),d1	; $0159F4
	ext.w	d1	; $0159F8
	add.w	d1,$14(a0)	; $0159FA
loc_0159FE:
	bclr	#$4,$2A(a0)	; $0159FE
	move.b	#$1,$2F(a0)	; $015A04
	move.b	#$F0,$25(a0)	; $015A0A
	bsr.w	Tails_Set_Flying_Animation	; $015A10
locret_015A14:
	rts	; $015A14
Tails_Spindash:
	tst.b	$3D(a0)	; $015A16
	bne.s	loc_015A8A	; $015A1A
	cmpi.b	#$8,$20(a0)	; $015A1C
	bne.s	locret_015A88	; $015A22
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $015A24
	andi.b	#$70,d0	; $015A28
	beq.w	locret_015A88	; $015A2C
	move.b	#$9,$20(a0)	; $015A30
	move.w	#$FFAB,d0	; $015A36
	jsr	(loc_00160A).l	; $015A3A
	addq.l	#4,a7	; $015A40
	move.b	#$1,$3D(a0)	; $015A42
	move.w	#$0,$3E(a0)	; $015A48
	cmpi.b	#$C,$2C(a0)	; $015A4E
	bcs.s	loc_015A5C	; $015A54
	move.b	#$2,$20(a6)	; $015A56
loc_015A5C:
	bsr.w	Tails_Check_Screen_Boundaries	; $015A5C
	bsr.w	Player_AnglePos	; $015A60
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $015A64
	beq.s	locret_015A88	; $015A68
	bsr.w	sub_0108D0	; $015A6A
	tst.w	d1	; $015A6E
	bmi.w	Kill_Character	; $015A70
	movem.l	a4/a5/a6,-(a7)	; $015A74
	bsr.w	CheckLeftWallDist	; $015A78
	movem.l	(a7)+,a4/a5/a6	; $015A7C
	tst.w	d1	; $015A80
	bpl.s	locret_015A88	; $015A82
	sub.w	d1,$10(a0)	; $015A84
locret_015A88:
	rts	; $015A88
loc_015A8A:
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $015A8A
	btst	#$1,d0	; $015A8E
	bne.w	loc_015B1A	; $015A92
	move.b	#$E,$1E(a0)	; $015A96
	move.b	#$7,$1F(a0)	; $015A9C
	move.b	#$2,$20(a0)	; $015AA2
	addq.w	#1,$14(a0)	; $015AA8
	move.b	#$0,$3D(a0)	; $015AAC
	moveq	#$0,d0	; $015AB2
	move.b	$3E(a0),d0	; $015AB4
	add.w	d0,d0	; $015AB8
	move.w	word_015B08(pc,d0.w),$1C(a0)	; $015ABA
	move.w	$1C(a0),d0	; $015AC0
	subi.w	#$800,d0	; $015AC4
	add.w	d0,d0	; $015AC8
	andi.w	#$1F00,d0	; $015ACA
	neg.w	d0	; $015ACE
	addi.w	#$2000,d0	; $015AD0
	lea	(H_SCROLL_FRAME_OFFSET).w,a1	; $015AD4
	cmpa.w	#$B000,a0	; $015AD8
	beq.s	loc_015AE2	; $015ADC
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a1	; $015ADE
loc_015AE2:
	move.w	d0,(a1)	; $015AE2
	btst	#$0,$2A(a0)	; $015AE4
	beq.s	loc_015AF0	; $015AEA
	neg.w	$1C(a0)	; $015AEC
loc_015AF0:
	bset	#$2,$2A(a0)	; $015AF0
	move.b	#$0,$20(a6)	; $015AF6
	move.w	#$FFB6,d0	; $015AFC
	jsr	(loc_00160A).l	; $015B00
	bra.s	loc_015B62	; $015B06
word_015B08:
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $015B08 data
	dc.b $0C,$00	; $015B18 data
loc_015B1A:
	tst.w	$3E(a0)	; $015B1A
	beq.s	loc_015B32	; $015B1E
	move.w	$3E(a0),d0	; $015B20
	lsr.w	#5,d0	; $015B24
	sub.w	d0,$3E(a0)	; $015B26
	bcc.s	loc_015B32	; $015B2A
	move.w	#$0,$3E(a0)	; $015B2C
loc_015B32:
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $015B32
	andi.b	#$70,d0	; $015B36
	beq.w	loc_015B62	; $015B3A
	move.w	#$900,$20(a0)	; $015B3E
	move.w	#$FFAB,d0	; $015B44
	jsr	(loc_00160A).l	; $015B48
	addi.w	#$200,$3E(a0)	; $015B4E
	cmpi.w	#$800,$3E(a0)	; $015B54
	bcs.s	loc_015B62	; $015B5A
	move.w	#$800,$3E(a0)	; $015B5C
loc_015B62:
	addq.l	#4,a7	; $015B62
	cmpi.w	#$60,(a5)	; $015B64
	beq.s	loc_015B70	; $015B68
	bcc.s	loc_015B6E	; $015B6A
	addq.w	#4,(a5)	; $015B6C
loc_015B6E:
	subq.w	#2,(a5)	; $015B6E
loc_015B70:
	bsr.w	Tails_Check_Screen_Boundaries	; $015B70
	bsr.w	Player_AnglePos	; $015B74
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $015B78
	beq.s	locret_015B9C	; $015B7C
	bsr.w	sub_0108D0	; $015B7E
	tst.w	d1	; $015B82
	bmi.w	Kill_Character	; $015B84
	movem.l	a4/a5/a6,-(a7)	; $015B88
	bsr.w	CheckLeftWallDist	; $015B8C
	movem.l	(a7)+,a4/a5/a6	; $015B90
	tst.w	d1	; $015B94
	bpl.s	locret_015B9C	; $015B96
	sub.w	d1,$10(a0)	; $015B98
locret_015B9C:
	rts	; $015B9C
Tails_SlopeResist:
	move.b	$26(a0),d0	; $015B9E
	addi.b	#$60,d0	; $015BA2
	cmpi.b	#$C0,d0	; $015BA6
	bcc.s	locret_015BD2	; $015BAA
	move.b	$26(a0),d0	; $015BAC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $015BB0
	muls.w	#$20,d0	; $015BB6
	asr.l	#8,d0	; $015BBA
	tst.w	$1C(a0)	; $015BBC
	beq.s	locret_015BD2	; $015BC0
	bmi.s	loc_015BCE	; $015BC2
	tst.w	d0	; $015BC4
	beq.s	locret_015BCC	; $015BC6
	add.w	d0,$1C(a0)	; $015BC8
locret_015BCC:
	rts	; $015BCC
loc_015BCE:
	add.w	d0,$1C(a0)	; $015BCE
locret_015BD2:
	rts	; $015BD2
Tails_RollRepel:
	move.b	$26(a0),d0	; $015BD4
	addi.b	#$60,d0	; $015BD8
	cmpi.b	#$C0,d0	; $015BDC
	bcc.s	locret_015C0E	; $015BE0
	move.b	$26(a0),d0	; $015BE2
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $015BE6
	muls.w	#$50,d0	; $015BEC
	asr.l	#8,d0	; $015BF0
	tst.w	$1C(a0)	; $015BF2
	bmi.s	loc_015C04	; $015BF6
	tst.w	d0	; $015BF8
	bpl.s	loc_015BFE	; $015BFA
	asr.l	#2,d0	; $015BFC
loc_015BFE:
	add.w	d0,$1C(a0)	; $015BFE
	rts	; $015C02
loc_015C04:
	tst.w	d0	; $015C04
	bmi.s	loc_015C0A	; $015C06
	asr.l	#2,d0	; $015C08
loc_015C0A:
	add.w	d0,$1C(a0)	; $015C0A
locret_015C0E:
	rts	; $015C0E
Tails_SlopeRepel:
	nop	; $015C10
	tst.b	$3C(a0)	; $015C12
	bne.s	locret_015C4A	; $015C16
	tst.w	$32(a0)	; $015C18
	bne.s	loc_015C4C	; $015C1C
	move.b	$26(a0),d0	; $015C1E
	addi.b	#$20,d0	; $015C22
	andi.b	#$C0,d0	; $015C26
	beq.s	locret_015C4A	; $015C2A
	move.w	$1C(a0),d0	; $015C2C
	bpl.s	loc_015C34	; $015C30
	neg.w	d0	; $015C32
loc_015C34:
	cmpi.w	#$280,d0	; $015C34
	bcc.s	locret_015C4A	; $015C38
	clr.w	$1C(a0)	; $015C3A
	bset	#$1,$2A(a0)	; $015C3E
	move.w	#$1E,$32(a0)	; $015C44
locret_015C4A:
	rts	; $015C4A
loc_015C4C:
	subq.w	#1,$32(a0)	; $015C4C
	rts	; $015C50
Tails_JumpAngle:
	move.b	$26(a0),d0	; $015C52
	beq.s	loc_015C6C	; $015C56
	bpl.s	loc_015C62	; $015C58
	addq.b	#2,d0	; $015C5A
	bcc.s	loc_015C60	; $015C5C
	moveq	#$0,d0	; $015C5E
loc_015C60:
	bra.s	loc_015C68	; $015C60
loc_015C62:
	subq.b	#2,d0	; $015C62
	bcc.s	loc_015C68	; $015C64
	moveq	#$0,d0	; $015C66
loc_015C68:
	move.b	d0,$26(a0)	; $015C68
loc_015C6C:
	move.b	$27(a0),d0	; $015C6C
	beq.s	locret_015CB0	; $015C70
	tst.w	$1C(a0)	; $015C72
	bmi.s	loc_015C90	; $015C76
loc_015C78:
	move.b	$31(a0),d1	; $015C78
	add.b	d1,d0	; $015C7C
	bcc.s	loc_015C8E	; $015C7E
	subq.b	#1,$30(a0)	; $015C80
	bcc.s	loc_015C8E	; $015C84
	move.b	#$0,$30(a0)	; $015C86
	moveq	#$0,d0	; $015C8C
loc_015C8E:
	bra.s	loc_015CAC	; $015C8E
loc_015C90:
	tst.b	$2D(a0)	; $015C90
	bmi.s	loc_015C78	; $015C94
	move.b	$31(a0),d1	; $015C96
	sub.b	d1,d0	; $015C9A
	bcc.s	loc_015CAC	; $015C9C
	subq.b	#1,$30(a0)	; $015C9E
	bcc.s	loc_015CAC	; $015CA2
	move.b	#$0,$30(a0)	; $015CA4
	moveq	#$0,d0	; $015CAA
loc_015CAC:
	move.b	d0,$27(a0)	; $015CAC
locret_015CB0:
	rts	; $015CB0
Tails_DoLevelCollision:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $015CB2
	cmpi.b	#$C,$46(a0)	; $015CB8
	beq.s	loc_015CC6	; $015CBE
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $015CC0
loc_015CC6:
	move.b	$47(a0),d5	; $015CC6
	move.w	$18(a0),d1	; $015CCA
	move.w	$1A(a0),d2	; $015CCE
	jsr	(loc_00226C).l	; $015CD2
	subi.b	#$20,d0	; $015CD8
	andi.b	#$C0,d0	; $015CDC
	cmpi.b	#$40,d0	; $015CE0
	beq.w	loc_015D94	; $015CE4
	cmpi.b	#$80,d0	; $015CE8
	beq.w	loc_015E10	; $015CEC
	cmpi.b	#$C0,d0	; $015CF0
	beq.w	loc_015E6C	; $015CF4
	bsr.w	CheckLeftWallDist	; $015CF8
	tst.w	d1	; $015CFC
	bpl.s	loc_015D0A	; $015CFE
	sub.w	d1,$10(a0)	; $015D00
	move.w	#$0,$18(a0)	; $015D04
loc_015D0A:
	bsr.w	CheckRightWallDist	; $015D0A
	tst.w	d1	; $015D0E
	bpl.s	loc_015D1C	; $015D10
	add.w	d1,$10(a0)	; $015D12
	move.w	#$0,$18(a0)	; $015D16
loc_015D1C:
	bsr.w	Sonic_CheckFloor	; $015D1C
	tst.w	d1	; $015D20
	bpl.s	locret_015D92	; $015D22
	move.b	$1A(a0),d2	; $015D24
	addq.b	#8,d2	; $015D28
	neg.b	d2	; $015D2A
	cmp.b	d2,d1	; $015D2C
	bge.s	loc_015D34	; $015D2E
	cmp.b	d2,d0	; $015D30
	blt.s	locret_015D92	; $015D32
loc_015D34:
	add.w	d1,$14(a0)	; $015D34
	move.b	d3,$26(a0)	; $015D38
	move.b	d3,d0	; $015D3C
	addi.b	#$20,d0	; $015D3E
	andi.b	#$40,d0	; $015D42
	bne.s	loc_015D6C	; $015D46
	move.b	d3,d0	; $015D48
	addi.b	#$10,d0	; $015D4A
	andi.b	#$20,d0	; $015D4E
	beq.s	loc_015D5A	; $015D52
	asr.w	$1A(a0)	; $015D54
	bra.s	loc_015D80	; $015D58
loc_015D5A:
	move.w	#$0,$1A(a0)	; $015D5A
	move.w	$18(a0),$1C(a0)	; $015D60
	bsr.w	Tails_TouchFloor_Check_Spindash	; $015D66
	rts	; $015D6A
loc_015D6C:
	move.w	#$0,$18(a0)	; $015D6C
	cmpi.w	#$FC0,$1A(a0)	; $015D72
	ble.s	loc_015D80	; $015D78
	move.w	#$FC0,$1A(a0)	; $015D7A
loc_015D80:
	bsr.w	Tails_TouchFloor_Check_Spindash	; $015D80
	move.w	$1A(a0),$1C(a0)	; $015D84
	tst.b	d3	; $015D8A
	bpl.s	locret_015D92	; $015D8C
	neg.w	$1C(a0)	; $015D8E
locret_015D92:
	rts	; $015D92
loc_015D94:
	bsr.w	CheckLeftWallDist	; $015D94
	tst.w	d1	; $015D98
	bpl.s	loc_015DAC	; $015D9A
	sub.w	d1,$10(a0)	; $015D9C
	move.w	#$0,$18(a0)	; $015DA0
	move.w	$1A(a0),$1C(a0)	; $015DA6
loc_015DAC:
	bsr.w	Sonic_CheckCeiling	; $015DAC
	tst.w	d1	; $015DB0
	bpl.s	loc_015DE2	; $015DB2
	neg.w	d1	; $015DB4
	cmpi.w	#$14,d1	; $015DB6
	bcc.s	loc_015DCE	; $015DBA
	add.w	d1,$14(a0)	; $015DBC
	tst.w	$1A(a0)	; $015DC0
	bpl.s	locret_015DCC	; $015DC4
	move.w	#$0,$1A(a0)	; $015DC6
locret_015DCC:
	rts	; $015DCC
loc_015DCE:
	bsr.w	CheckRightWallDist	; $015DCE
	tst.w	d1	; $015DD2
	bpl.s	locret_015DE0	; $015DD4
	add.w	d1,$10(a0)	; $015DD6
	move.w	#$0,$18(a0)	; $015DDA
locret_015DE0:
	rts	; $015DE0
loc_015DE2:
	tst.b	(WINDTUNNEL_FLAG_P2).w	; $015DE2
	bne.s	loc_015DEE	; $015DE6
	tst.w	$1A(a0)	; $015DE8
	bmi.s	locret_015E0E	; $015DEC
loc_015DEE:
	bsr.w	Sonic_CheckFloor	; $015DEE
	tst.w	d1	; $015DF2
	bpl.s	locret_015E0E	; $015DF4
	add.w	d1,$14(a0)	; $015DF6
	move.b	d3,$26(a0)	; $015DFA
	move.w	#$0,$1A(a0)	; $015DFE
	move.w	$18(a0),$1C(a0)	; $015E04
	bsr.w	Tails_TouchFloor_Check_Spindash	; $015E0A
locret_015E0E:
	rts	; $015E0E
loc_015E10:
	bsr.w	CheckLeftWallDist	; $015E10
	tst.w	d1	; $015E14
	bpl.s	loc_015E22	; $015E16
	sub.w	d1,$10(a0)	; $015E18
	move.w	#$0,$18(a0)	; $015E1C
loc_015E22:
	bsr.w	CheckRightWallDist	; $015E22
	tst.w	d1	; $015E26
	bpl.s	loc_015E34	; $015E28
	add.w	d1,$10(a0)	; $015E2A
	move.w	#$0,$18(a0)	; $015E2E
loc_015E34:
	bsr.w	Sonic_CheckCeiling	; $015E34
	tst.w	d1	; $015E38
	bpl.s	locret_015E6A	; $015E3A
	sub.w	d1,$14(a0)	; $015E3C
	move.b	d3,d0	; $015E40
	addi.b	#$20,d0	; $015E42
	andi.b	#$40,d0	; $015E46
	bne.s	loc_015E54	; $015E4A
	move.w	#$0,$1A(a0)	; $015E4C
	rts	; $015E52
loc_015E54:
	move.b	d3,$26(a0)	; $015E54
	bsr.w	Tails_TouchFloor_Check_Spindash	; $015E58
	move.w	$1A(a0),$1C(a0)	; $015E5C
	tst.b	d3	; $015E62
	bpl.s	locret_015E6A	; $015E64
	neg.w	$1C(a0)	; $015E66
locret_015E6A:
	rts	; $015E6A
loc_015E6C:
	bsr.w	CheckRightWallDist	; $015E6C
	tst.w	d1	; $015E70
	bpl.s	loc_015E84	; $015E72
	add.w	d1,$10(a0)	; $015E74
	move.w	#$0,$18(a0)	; $015E78
	move.w	$1A(a0),$1C(a0)	; $015E7E
loc_015E84:
	bsr.w	Sonic_CheckCeiling	; $015E84
	tst.w	d1	; $015E88
	bpl.s	loc_015E9E	; $015E8A
	sub.w	d1,$14(a0)	; $015E8C
	tst.w	$1A(a0)	; $015E90
	bpl.s	locret_015E9C	; $015E94
	move.w	#$0,$1A(a0)	; $015E96
locret_015E9C:
	rts	; $015E9C
loc_015E9E:
	tst.b	(WINDTUNNEL_FLAG_P2).w	; $015E9E
	bne.s	loc_015EAA	; $015EA2
	tst.w	$1A(a0)	; $015EA4
	bmi.s	locret_015ECA	; $015EA8
loc_015EAA:
	bsr.w	Sonic_CheckFloor	; $015EAA
	tst.w	d1	; $015EAE
	bpl.s	locret_015ECA	; $015EB0
	add.w	d1,$14(a0)	; $015EB2
	move.b	d3,$26(a0)	; $015EB6
	move.w	#$0,$1A(a0)	; $015EBA
	move.w	$18(a0),$1C(a0)	; $015EC0
	bsr.w	Tails_TouchFloor_Check_Spindash	; $015EC6
locret_015ECA:
	rts	; $015ECA
Tails_TouchFloor_Check_Spindash:
	tst.b	$3D(a0)	; $015ECC
	bne.s	loc_015F06	; $015ED0
	move.b	#$0,$20(a0)	; $015ED2
Tails_TouchFloor:
	move.b	$1E(a0),d0	; $015ED8
	move.b	$44(a0),$1E(a0)	; $015EDC
	move.b	$45(a0),$1F(a0)	; $015EE2
	btst	#$2,$2A(a0)	; $015EE8
	beq.s	loc_015F06	; $015EEE
	bclr	#$2,$2A(a0)	; $015EF0
	move.b	#$0,$20(a0)	; $015EF6
	sub.b	$44(a0),d0	; $015EFC
	ext.w	d0	; $015F00
	add.w	d0,$14(a0)	; $015F02
loc_015F06:
	bclr	#$1,$2A(a0)	; $015F06
	bclr	#$5,$2A(a0)	; $015F0C
	bclr	#$4,$2A(a0)	; $015F12
	move.b	#$0,$40(a0)	; $015F18
	move.w	#$0,(CHAIN_BONUS_COUNTER).w	; $015F1E
	move.b	#$0,$27(a0)	; $015F24
	move.b	#$0,$2D(a0)	; $015F2A
	move.b	#$0,$30(a0)	; $015F30
	move.b	#$0,$39(a0)	; $015F36
	move.b	#$0,$2F(a0)	; $015F3C
	rts	; $015F42
loc_015F44:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $015F44
	beq.s	loc_015F5C	; $015F48
	lea	(PLAYER_1).w,a1	; $015F4A
	clr.b	$2E(a1)	; $015F4E
	bset	#$1,$2A(a1)	; $015F52
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $015F58
loc_015F5C:
	jsr	(MoveSprite2_01A5A4).l	; $015F5C
	addi.w	#$30,$1A(a0)	; $015F62
	btst	#$6,$2A(a0)	; $015F68
	beq.s	loc_015F76	; $015F6E
	subi.w	#$20,$1A(a0)	; $015F70
loc_015F76:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $015F76
	bne.s	loc_015F86	; $015F7C
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $015F7E
	and.w	d0,$14(a0)	; $015F82
loc_015F86:
	bsr.w	sub_015F9C	; $015F86
	bsr.w	Tails_Check_Screen_Boundaries	; $015F8A
	bsr.w	Sonic_RecordPos	; $015F8E
	bsr.w	sub_016090	; $015F92
	jmp	(Draw_Sprite_01A5CE).l	; $015F96
sub_015F9C:
	tst.b	(DISABLE_DEATH_PLANE).w	; $015F9C
	bne.s	loc_015FB2	; $015FA0
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $015FA2
	addi.w	#$E0,d0	; $015FA6
	cmp.w	$14(a0),d0	; $015FAA
	blt.w	loc_015FF8	; $015FAE
loc_015FB2:
	movem.l	a4/a5/a6,-(a7)	; $015FB2
	bsr.w	Tails_DoLevelCollision	; $015FB6
	movem.l	(a7)+,a4/a5/a6	; $015FBA
	btst	#$1,$2A(a0)	; $015FBE
	bne.s	locret_015FF6	; $015FC4
	moveq	#$0,d0	; $015FC6
	move.w	d0,$1A(a0)	; $015FC8
	move.w	d0,$18(a0)	; $015FCC
	move.w	d0,$1C(a0)	; $015FD0
	move.b	d0,$2E(a0)	; $015FD4
	move.b	#$0,$20(a0)	; $015FD8
	move.w	#$100,$8(a0)	; $015FDE
	move.b	#$2,$5(a0)	; $015FE4
	move.b	#$78,$34(a0)	; $015FEA
	move.b	#$0,$3D(a0)	; $015FF0
locret_015FF6:
	rts	; $015FF6
loc_015FF8:
	jmp	(Kill_Character).l	; $015FF8
loc_015FFE:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $015FFE
	beq.s	loc_016016	; $016002
	lea	(PLAYER_1).w,a1	; $016004
	clr.b	$2E(a1)	; $016008
	bset	#$1,$2A(a1)	; $01600C
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $016012
loc_016016:
	bsr.w	sub_012F5E	; $016016
	jsr	(MoveSprite_01A584).l	; $01601A
	bsr.w	Sonic_RecordPos	; $016020
	bsr.w	sub_016090	; $016024
	jmp	(Draw_Sprite_01A5CE).l	; $016028
loc_01602E:
	tst.w	$3E(a0)	; $01602E
	beq.s	locret_016040	; $016032
	subq.w	#1,$3E(a0)	; $016034
	bne.s	locret_016040	; $016038
	move.w	#$1,(RESTART_LEVEL_FLAG).w	; $01603A
locret_016040:
	rts	; $016040
loc_016042:
	tst.w	(H_SCROLL_AMOUNT_P2).w	; $016042
	bne.s	loc_016054	; $016046
	tst.w	(V_SCROLL_AMOUNT_P2).w	; $016048
	bne.s	loc_016054	; $01604C
	move.b	#$2,$5(a0)	; $01604E
loc_016054:
	bsr.w	sub_016090	; $016054
	jmp	(Draw_Sprite_01A5CE).l	; $016058
loc_01605E:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $01605E
	beq.s	loc_016076	; $016062
	lea	(PLAYER_1).w,a1	; $016064
	clr.b	$2E(a1)	; $016068
	bset	#$1,$2A(a1)	; $01606C
	clr.w	(FLYING_CARRYING_SONIC_FLAG).w	; $016072
loc_016076:
	jsr	(MoveSprite2_01A5A4).l	; $016076
	addi.w	#$10,$1A(a0)	; $01607C
	bsr.w	Sonic_RecordPos	; $016082
	bsr.w	sub_016090	; $016086
	jmp	(Draw_Sprite_01A5CE).l	; $01608A
sub_016090:
	tst.w	($FFFFFFD8).w	; $016090
	bne.s	loc_01609C	; $016094
	bsr.s	Animate_Tails	; $016096
	bra.w	Tails_Load_PLC	; $016098
loc_01609C:
	bsr.w	Animate_Tails2P	; $01609C
	bra.w	Tails2P_Load_PLC	; $0160A0
Animate_Tails:
	lea	(AniTails).l,a1	; $0160A4
Animate_Tails_Part2:
	moveq	#$0,d0	; $0160AA
	move.b	$20(a0),d0	; $0160AC
	cmp.b	$21(a0),d0	; $0160B0
	beq.s	loc_0160CC	; $0160B4
	move.b	d0,$21(a0)	; $0160B6
	move.b	#$0,$23(a0)	; $0160BA
	move.b	#$0,$24(a0)	; $0160C0
	bclr	#$5,$2A(a0)	; $0160C6
loc_0160CC:
	add.w	d0,d0	; $0160CC
	adda.w	$0(a1,d0.w),a1	; $0160CE
	move.b	(a1),d0	; $0160D2
	bmi.s	loc_01613C	; $0160D4
	move.b	$2A(a0),d1	; $0160D6
	andi.b	#$1,d1	; $0160DA
	andi.b	#$FC,$4(a0)	; $0160DE
	or.b	d1,$4(a0)	; $0160E4
	subq.b	#1,$24(a0)	; $0160E8
	bpl.s	locret_01610A	; $0160EC
	move.b	d0,$24(a0)	; $0160EE
sub_0160F2:
	moveq	#$0,d1	; $0160F2
	move.b	$23(a0),d1	; $0160F4
	move.b	$1(a1,d1.w),d0	; $0160F8
	cmpi.b	#$F0,d0	; $0160FC
	bcc.s	loc_01610C	; $016100
loc_016102:
	move.b	d0,$22(a0)	; $016102
	addq.b	#1,$23(a0)	; $016106
locret_01610A:
	rts	; $01610A
loc_01610C:
	addq.b	#1,d0	; $01610C
	bne.s	loc_01611C	; $01610E
	move.b	#$0,$23(a0)	; $016110
	move.b	$1(a1),d0	; $016116
	bra.s	loc_016102	; $01611A
loc_01611C:
	addq.b	#1,d0	; $01611C
	bne.s	loc_016130	; $01611E
	move.b	$2(a1,d1.w),d0	; $016120
	sub.b	d0,$23(a0)	; $016124
	sub.b	d0,d1	; $016128
	move.b	$1(a1,d1.w),d0	; $01612A
	bra.s	loc_016102	; $01612E
loc_016130:
	addq.b	#1,d0	; $016130
	bne.s	locret_01613A	; $016132
	move.b	$2(a1,d1.w),$20(a0)	; $016134
locret_01613A:
	rts	; $01613A
loc_01613C:
	addq.b	#1,d0	; $01613C
	bne.w	loc_01620A	; $01613E
	moveq	#$0,d0	; $016142
	tst.b	$2D(a0)	; $016144
	bmi.w	loc_01333A	; $016148
	move.b	$27(a0),d0	; $01614C
	bne.w	loc_01333A	; $016150
	moveq	#$0,d1	; $016154
	move.b	$26(a0),d0	; $016156
	bmi.s	loc_016160	; $01615A
	beq.s	loc_016160	; $01615C
	subq.b	#1,d0	; $01615E
loc_016160:
	move.b	$2A(a0),d2	; $016160
	andi.b	#$1,d2	; $016164
	bne.s	loc_01616C	; $016168
	not.b	d0	; $01616A
loc_01616C:
	addi.b	#$10,d0	; $01616C
	bpl.s	loc_016174	; $016170
	moveq	#$3,d1	; $016172
loc_016174:
	andi.b	#$FC,$4(a0)	; $016174
	eor.b	d1,d2	; $01617A
	or.b	d2,$4(a0)	; $01617C
	btst	#$5,$2A(a0)	; $016180
	bne.w	loc_016256	; $016186
	lsr.b	#4,d0	; $01618A
	andi.b	#$6,d0	; $01618C
	move.w	$1C(a0),d2	; $016190
	bpl.s	loc_016198	; $016194
	neg.w	d2	; $016196
loc_016198:
	tst.b	$2B(a0)	; $016198
	bpl.w	loc_0161A2	; $01619C
	add.w	d2,d2	; $0161A0
loc_0161A2:
	move.b	d0,d3	; $0161A2
	add.b	d3,d3	; $0161A4
	add.b	d3,d3	; $0161A6
	lea	(AniTails00).l,a1	; $0161A8
	cmpi.w	#$600,d2	; $0161AE
	bcs.s	loc_0161CC	; $0161B2
	lea	(AniTails01).l,a1	; $0161B4
	move.b	d0,d3	; $0161BA
	add.b	d3,d3	; $0161BC
	cmpi.w	#$700,d2	; $0161BE
	bcs.s	loc_0161CC	; $0161C2
	lea	(AniTails1F).l,a1	; $0161C4
	move.b	d0,d3	; $0161CA
loc_0161CC:
	moveq	#$0,d1	; $0161CC
	move.b	$23(a0),d1	; $0161CE
	move.b	$1(a1,d1.w),d0	; $0161D2
	cmpi.b	#$FF,d0	; $0161D6
	bne.s	loc_0161E6	; $0161DA
	move.b	#$0,$23(a0)	; $0161DC
	move.b	$1(a1),d0	; $0161E2
loc_0161E6:
	move.b	d0,$22(a0)	; $0161E6
	add.b	d3,$22(a0)	; $0161EA
	subq.b	#1,$24(a0)	; $0161EE
	bpl.s	locret_016208	; $0161F2
	neg.w	d2	; $0161F4
	addi.w	#$800,d2	; $0161F6
	bpl.s	loc_0161FE	; $0161FA
	moveq	#$0,d2	; $0161FC
loc_0161FE:
	lsr.w	#8,d2	; $0161FE
	move.b	d2,$24(a0)	; $016200
	addq.b	#1,$23(a0)	; $016204
locret_016208:
	rts	; $016208
loc_01620A:
	subq.b	#1,$24(a0)	; $01620A
	bpl.w	locret_01610A	; $01620E
	addq.b	#1,d0	; $016212
	bne.s	loc_016290	; $016214
	move.w	$1C(a0),d2	; $016216
	bpl.s	loc_01621E	; $01621A
	neg.w	d2	; $01621C
loc_01621E:
	lea	(AniTails03).l,a1	; $01621E
	cmpi.w	#$600,d2	; $016224
	bcc.s	loc_016230	; $016228
	lea	(AniTails02).l,a1	; $01622A
loc_016230:
	neg.w	d2	; $016230
	addi.w	#$400,d2	; $016232
	bpl.s	loc_01623A	; $016236
	moveq	#$0,d2	; $016238
loc_01623A:
	lsr.w	#8,d2	; $01623A
	move.b	d2,$24(a0)	; $01623C
	move.b	$2A(a0),d1	; $016240
	andi.b	#$1,d1	; $016244
	andi.b	#$FC,$4(a0)	; $016248
	or.b	d1,$4(a0)	; $01624E
	bra.w	sub_0160F2	; $016252
loc_016256:
	subq.b	#1,$24(a0)	; $016256
	bpl.w	locret_01610A	; $01625A
	move.w	$1C(a0),d2	; $01625E
	bmi.s	loc_016266	; $016262
	neg.w	d2	; $016264
loc_016266:
	addi.w	#$800,d2	; $016266
	bpl.s	loc_01626E	; $01626A
	moveq	#$0,d2	; $01626C
loc_01626E:
	lsr.w	#6,d2	; $01626E
	move.b	d2,$24(a0)	; $016270
	lea	(AniTails04).l,a1	; $016274
	move.b	$2A(a0),d1	; $01627A
	andi.b	#$1,d1	; $01627E
	andi.b	#$FC,$4(a0)	; $016282
	or.b	d1,$4(a0)	; $016288
	bra.w	sub_0160F2	; $01628C
loc_016290:
	move.w	$18(a2),d1	; $016290
	move.w	$1A(a2),d2	; $016294
	jsr	(loc_00226C).l	; $016298
	moveq	#$0,d1	; $01629E
	move.b	$2A(a0),d2	; $0162A0
	andi.b	#$1,d2	; $0162A4
	bne.s	loc_0162AE	; $0162A8
	not.b	d0	; $0162AA
	bra.s	loc_0162B2	; $0162AC
loc_0162AE:
	addi.b	#$80,d0	; $0162AE
loc_0162B2:
	addi.b	#$10,d0	; $0162B2
	bpl.s	loc_0162BA	; $0162B6
	moveq	#$3,d1	; $0162B8
loc_0162BA:
	andi.b	#$FC,$4(a0)	; $0162BA
	eor.b	d1,d2	; $0162C0
	or.b	d2,$4(a0)	; $0162C2
	lsr.b	#3,d0	; $0162C6
	andi.b	#$C,d0	; $0162C8
	move.b	d0,d3	; $0162CC
	lea	(AniTails_Tail03).l,a1	; $0162CE
	move.b	#$3,$24(a0)	; $0162D4
	bsr.w	sub_0160F2	; $0162DA
	add.b	d3,$22(a0)	; $0162DE
	rts	; $0162E2
AniTails:
	dc.b $00,$52,$00,$5C,$00,$66,$00,$6B,$00,$70,$00,$7A,$00,$B8,$00,$D0	; $0162E4 data
	dc.b $00,$D3,$00,$D6,$00,$DB,$00,$DE,$00,$E1,$00,$E5,$00,$EC,$00,$EF	; $0162F4 data
	dc.b $00,$F9,$01,$08,$01,$0C,$01,$12,$01,$17,$01,$1A,$01,$21,$01,$24	; $016304 data
	dc.b $01,$27,$01,$2A,$01,$2E,$01,$31,$01,$35,$01,$38,$01,$42,$01,$4C	; $016314 data
	dc.b $01,$56,$01,$59,$01,$5C,$01,$5F,$01,$62,$01,$66,$01,$6D,$01,$74	; $016324 data
	dc.b $01,$78	; $016334 data
AniTails00:
	dc.b $FF,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $016336 data
AniTails01:
	dc.b $FF,$21,$22,$23,$24,$FF,$FF,$FF,$FF,$FF	; $016340 data
AniTails02:
	dc.b $01,$96,$97,$98,$FF	; $01634A data
AniTails03:
	dc.b $00,$96,$97,$98,$FF	; $01634F data
AniTails04:
	dc.b $FD,$A9,$AA,$AB,$AC,$FF,$FF,$FF,$FF,$FF	; $016354 data
AniTails05:
	dc.b $07,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AF,$AE,$AD,$AD,$AD	; $01635E data
	dc.b $AD,$AD,$AD,$AD,$AD,$AF,$AE,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD,$AD	; $01636E data
	dc.b $B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1,$B1	; $01637E data
	dc.b $B2,$B3,$B4,$B3,$B4,$B3,$B4,$B3,$B4,$B3,$B4,$B2,$FE,$1C	; $01638E data
AniTails06:
	dc.b $09,$9A,$9A,$9B,$9B,$9A,$9A,$9B,$9B,$9A,$9A,$9B,$9B,$9A,$9A,$9B	; $01639C data
	dc.b $9B,$9A,$9A,$9B,$9B,$9A,$9B,$FF	; $0163AC data
AniTails07:
	dc.b $3F,$B0,$FF	; $0163B4 data
AniTails08:
	dc.b $3F,$99,$FF	; $0163B7 data
AniTails09:
	dc.b $00,$86,$87,$88,$FF	; $0163BA data
AniTails0A:
	dc.b $3F,$82,$FF	; $0163BF data
AniTails0B:
	dc.b $0F,$8D,$FF	; $0163C2 data
AniTails0C:
	dc.b $09,$A4,$9B,$FF	; $0163C5 data
AniTails0D:
	dc.b $03,$8E,$8F,$8E,$8F,$FD,$00	; $0163C9 data
AniTails0E:
	dc.b $09,$B5,$FF	; $0163D0 data
AniTails0F:
	dc.b $09,$B5,$B6,$B7,$B8,$B9,$BA,$BB,$BC,$FF	; $0163D3 data
AniTails10:
	dc.b $03,$8B,$8C,$8B,$8C,$8B,$8C,$8B,$8C,$8B,$8C,$8B,$8C,$FD,$00	; $0163DD data
AniTails11:
	dc.b $01,$9D,$9E,$FF	; $0163EC data
AniTails12:
	dc.b $0F,$01,$02,$03,$FE,$01	; $0163F0 data
AniTails13:
	dc.b $0F,$A5,$A6,$FE,$01	; $0163F6 data
AniTails14:
	dc.b $13,$91,$FF	; $0163FB data
AniTails15:
	dc.b $0B,$9F,$9F,$03,$04,$FD,$00	; $0163FE data
AniTails16:
	dc.b $20,$9C,$FF	; $016405 data
AniTails17:
	dc.b $2F,$9C,$FF	; $016408 data
AniTails18:
	dc.b $03,$9C,$FF	; $01640B data
AniTails19:
	dc.b $09,$CB,$CC,$FF	; $01640E data
AniTails1A:
	dc.b $40,$8A,$FF	; $016412 data
AniTails1B:
	dc.b $09,$89,$8A,$FF	; $016415 data
AniTails1C:
	dc.b $77,$00,$FF	; $016419 data
AniTails1D:
	dc.b $03,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $01641C data
AniTails1E:
	dc.b $03,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $016426 data
AniTails1F:
	dc.b $FF,$C3,$C4,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $016430 data
AniTails20:
	dc.b $1F,$A0,$FF	; $01643A data
AniTails21:
	dc.b $1F,$A0,$FF	; $01643D data
AniTails22:
	dc.b $1F,$A2,$FF	; $016440 data
AniTails23:
	dc.b $1F,$A1,$FF	; $016443 data
AniTails24:
	dc.b $0B,$A3,$A4,$FF	; $016446 data
AniTails25:
	dc.b $07,$BD,$BE,$BF,$C0,$C1,$FF	; $01644A data
AniTails26:
	dc.b $03,$BD,$BE,$BF,$C0,$C1,$FF	; $016451 data
AniTails27:
	dc.b $04,$CF,$D0,$FF	; $016458 data
AniTails28:
	dc.b $0B,$C2,$CD,$CE,$FF,$00	; $01645C data
Tails_Tail_Load_PLC:
	moveq	#$0,d0	; $016462
	move.b	$22(a0),d0	; $016464
	cmp.b	(PLAYER_PREV_FRAME_P2_TAIL).w,d0	; $016468
	beq.s	locret_0164E4	; $01646C
	move.b	d0,(PLAYER_PREV_FRAME_P2_TAIL).w	; $01646E
	lea	($344D74).l,a2	; $016472
	add.w	d0,d0	; $016478
	adda.w	$0(a2,d0.w),a2	; $01647A
	move.w	(a2)+,d5	; $01647E
	subq.w	#1,d5	; $016480
	bmi.s	locret_0164E4	; $016482
	move.w	#$D600,d4	; $016484
	move.l	#$336620,d6	; $016488
	bra.s	loc_0164BC	; $01648E
Tails_Load_PLC:
	moveq	#$0,d0	; $016490
	move.b	$22(a0),d0	; $016492
Tails_Load_PLC2:
	cmp.b	(PLAYER_PREV_FRAME_P2).w,d0	; $016496
	beq.s	locret_0164E4	; $01649A
	move.b	d0,(PLAYER_PREV_FRAME_P2).w	; $01649C
	lea	($344456).l,a2	; $0164A0
	add.w	d0,d0	; $0164A6
	adda.w	$0(a2,d0.w),a2	; $0164A8
	move.w	(a2)+,d5	; $0164AC
	subq.w	#1,d5	; $0164AE
	bmi.s	locret_0164E4	; $0164B0
	move.w	#$D400,d4	; $0164B2
	move.l	#$3200E0,d6	; $0164B6
loc_0164BC:
	moveq	#$0,d1	; $0164BC
	move.w	(a2)+,d1	; $0164BE
	move.w	d1,d3	; $0164C0
	lsr.w	#8,d3	; $0164C2
	andi.w	#$F0,d3	; $0164C4
	addi.w	#$10,d3	; $0164C8
	andi.w	#$FFF,d1	; $0164CC
	lsl.l	#5,d1	; $0164D0
	add.l	d6,d1	; $0164D2
	move.w	d4,d2	; $0164D4
	add.w	d3,d4	; $0164D6
	add.w	d3,d4	; $0164D8
	jsr	(Process_DMA_Queue).l	; $0164DA
	dbf	d5,loc_0164BC	; $0164E0
locret_0164E4:
	rts	; $0164E4
Animate_Tails2P:
	lea	(AniTails2P).l,a1	; $0164E6
loc_0164EC:
	moveq	#$0,d0	; $0164EC
	move.b	$20(a0),d0	; $0164EE
	cmp.b	$21(a0),d0	; $0164F2
	beq.s	loc_01650E	; $0164F6
	move.b	d0,$21(a0)	; $0164F8
	move.b	#$0,$23(a0)	; $0164FC
	move.b	#$0,$24(a0)	; $016502
	bclr	#$5,$2A(a0)	; $016508
loc_01650E:
	add.w	d0,d0	; $01650E
	adda.w	$0(a1,d0.w),a1	; $016510
	move.b	(a1),d0	; $016514
	bmi.s	loc_01657E	; $016516
	move.b	$2A(a0),d1	; $016518
	andi.b	#$1,d1	; $01651C
	andi.b	#$FC,$4(a0)	; $016520
	or.b	d1,$4(a0)	; $016526
	subq.b	#1,$24(a0)	; $01652A
	bpl.s	locret_01654C	; $01652E
	move.b	d0,$24(a0)	; $016530
sub_016534:
	moveq	#$0,d1	; $016534
	move.b	$23(a0),d1	; $016536
	move.b	$1(a1,d1.w),d0	; $01653A
	cmpi.b	#$F0,d0	; $01653E
	bcc.s	loc_01654E	; $016542
loc_016544:
	move.b	d0,$22(a0)	; $016544
	addq.b	#1,$23(a0)	; $016548
locret_01654C:
	rts	; $01654C
loc_01654E:
	addq.b	#1,d0	; $01654E
	bne.s	loc_01655E	; $016550
	move.b	#$0,$23(a0)	; $016552
	move.b	$1(a1),d0	; $016558
	bra.s	loc_016544	; $01655C
loc_01655E:
	addq.b	#1,d0	; $01655E
	bne.s	loc_016572	; $016560
	move.b	$2(a1,d1.w),d0	; $016562
	sub.b	d0,$23(a0)	; $016566
	sub.b	d0,d1	; $01656A
	move.b	$1(a1,d1.w),d0	; $01656C
	bra.s	loc_016544	; $016570
loc_016572:
	addq.b	#1,d0	; $016572
	bne.s	locret_01657C	; $016574
	move.b	$2(a1,d1.w),$20(a0)	; $016576
locret_01657C:
	rts	; $01657C
loc_01657E:
	addq.b	#1,d0	; $01657E
	bne.w	loc_016698	; $016580
	moveq	#$0,d0	; $016584
	move.b	$27(a0),d0	; $016586
	bne.w	loc_016632	; $01658A
	moveq	#$0,d1	; $01658E
	move.b	$26(a0),d0	; $016590
	bmi.s	loc_01659A	; $016594
	beq.s	loc_01659A	; $016596
	subq.b	#1,d0	; $016598
loc_01659A:
	move.b	$2A(a0),d2	; $01659A
	andi.b	#$1,d2	; $01659E
	bne.s	loc_0165A6	; $0165A2
	not.b	d0	; $0165A4
loc_0165A6:
	addi.b	#$10,d0	; $0165A6
	bpl.s	loc_0165AE	; $0165AA
	moveq	#$3,d1	; $0165AC
loc_0165AE:
	andi.b	#$FC,$4(a0)	; $0165AE
	eor.b	d1,d2	; $0165B4
	or.b	d2,$4(a0)	; $0165B6
	btst	#$5,$2A(a0)	; $0165BA
	bne.w	loc_0166E4	; $0165C0
	lsr.b	#5,d0	; $0165C4
	andi.b	#$3,d0	; $0165C6
	move.w	$1C(a0),d2	; $0165CA
	bpl.s	loc_0165D2	; $0165CE
	neg.w	d2	; $0165D0
loc_0165D2:
	tst.b	$2B(a0)	; $0165D2
	bpl.w	loc_0165DC	; $0165D6
	add.w	d2,d2	; $0165DA
loc_0165DC:
	move.b	d0,d3	; $0165DC
	lea	(AniTails2P01).l,a1	; $0165DE
	cmpi.w	#$600,d2	; $0165E4
	bcc.s	loc_0165F2	; $0165E8
	lea	(AniTails2P00).l,a1	; $0165EA
	add.b	d0,d0	; $0165F0
loc_0165F2:
	add.b	d0,d3	; $0165F2
	moveq	#$0,d1	; $0165F4
	move.b	$23(a0),d1	; $0165F6
	move.b	$1(a1,d1.w),d0	; $0165FA
	cmpi.b	#$FF,d0	; $0165FE
	bne.s	loc_01660E	; $016602
	move.b	#$0,$23(a0)	; $016604
	move.b	$1(a1),d0	; $01660A
loc_01660E:
	move.b	d0,$22(a0)	; $01660E
	add.b	d3,$22(a0)	; $016612
	subq.b	#1,$24(a0)	; $016616
	bpl.s	locret_016630	; $01661A
	neg.w	d2	; $01661C
	addi.w	#$800,d2	; $01661E
	bpl.s	loc_016626	; $016622
	moveq	#$0,d2	; $016624
loc_016626:
	lsr.w	#8,d2	; $016626
	move.b	d2,$24(a0)	; $016628
	addq.b	#1,$23(a0)	; $01662C
locret_016630:
	rts	; $016630
loc_016632:
	move.b	$27(a0),d0	; $016632
	moveq	#$0,d1	; $016636
	move.b	$2A(a0),d2	; $016638
	andi.b	#$1,d2	; $01663C
	bne.s	loc_016660	; $016640
	andi.b	#$FC,$4(a0)	; $016642
	addi.b	#$16,d0	; $016648
	divu.w	#$2C,d0	; $01664C
	addi.b	#$15,d0	; $016650
	move.b	d0,$22(a0)	; $016654
	move.b	#$0,$24(a0)	; $016658
	rts	; $01665E
loc_016660:
	andi.b	#$FC,$4(a0)	; $016660
	tst.b	$2D(a0)	; $016666
	bpl.s	loc_016678	; $01666A
	ori.b	#$1,$4(a0)	; $01666C
	addi.b	#$16,d0	; $016672
	bra.s	loc_016684	; $016676
loc_016678:
	ori.b	#$3,$4(a0)	; $016678
	neg.b	d0	; $01667E
	addi.b	#$9A,d0	; $016680
loc_016684:
	divu.w	#$2C,d0	; $016684
	addi.b	#$15,d0	; $016688
	move.b	d0,$22(a0)	; $01668C
	move.b	#$0,$24(a0)	; $016690
	rts	; $016696
loc_016698:
	subq.b	#1,$24(a0)	; $016698
	bpl.w	locret_01654C	; $01669C
	addq.b	#1,d0	; $0166A0
	bne.s	loc_01671E	; $0166A2
	move.w	$1C(a0),d2	; $0166A4
	bpl.s	loc_0166AC	; $0166A8
	neg.w	d2	; $0166AA
loc_0166AC:
	lea	(AniTails2P03).l,a1	; $0166AC
	cmpi.w	#$600,d2	; $0166B2
	bcc.s	loc_0166BE	; $0166B6
	lea	(AniTails2P02).l,a1	; $0166B8
loc_0166BE:
	neg.w	d2	; $0166BE
	addi.w	#$400,d2	; $0166C0
	bpl.s	loc_0166C8	; $0166C4
	moveq	#$0,d2	; $0166C6
loc_0166C8:
	lsr.w	#8,d2	; $0166C8
	move.b	d2,$24(a0)	; $0166CA
	move.b	$2A(a0),d1	; $0166CE
	andi.b	#$1,d1	; $0166D2
	andi.b	#$FC,$4(a0)	; $0166D6
	or.b	d1,$4(a0)	; $0166DC
	bra.w	sub_016534	; $0166E0
loc_0166E4:
	subq.b	#1,$24(a0)	; $0166E4
	bpl.w	locret_01654C	; $0166E8
	move.w	$1C(a0),d2	; $0166EC
	bmi.s	loc_0166F4	; $0166F0
	neg.w	d2	; $0166F2
loc_0166F4:
	addi.w	#$800,d2	; $0166F4
	bpl.s	loc_0166FC	; $0166F8
	moveq	#$0,d2	; $0166FA
loc_0166FC:
	lsr.w	#6,d2	; $0166FC
	move.b	d2,$24(a0)	; $0166FE
	lea	(AniTails2P04).l,a1	; $016702
	move.b	$2A(a0),d1	; $016708
	andi.b	#$1,d1	; $01670C
	andi.b	#$FC,$4(a0)	; $016710
	or.b	d1,$4(a0)	; $016716
	bra.w	sub_016534	; $01671A
loc_01671E:
	move.w	$18(a2),d1	; $01671E
	move.w	$1A(a2),d2	; $016722
	jsr	(loc_00226C).l	; $016726
	moveq	#$0,d1	; $01672C
	move.b	$2A(a0),d2	; $01672E
	andi.b	#$1,d2	; $016732
	bne.s	loc_01673C	; $016736
	not.b	d0	; $016738
	bra.s	loc_016740	; $01673A
loc_01673C:
	addi.b	#$80,d0	; $01673C
loc_016740:
	addi.b	#$10,d0	; $016740
	bpl.s	loc_016748	; $016744
	moveq	#$3,d1	; $016746
loc_016748:
	andi.b	#$FC,$4(a0)	; $016748
	eor.b	d1,d2	; $01674E
	or.b	d2,$4(a0)	; $016750
	lsr.b	#5,d0	; $016754
	andi.b	#$3,d0	; $016756
	move.b	d0,d3	; $01675A
	add.b	d0,d0	; $01675C
	add.b	d0,d3	; $01675E
	lea	(AniTails2P_Tail03).l,a1	; $016760
	move.b	#$3,$24(a0)	; $016766
	bsr.w	sub_016534	; $01676C
	add.b	d3,$22(a0)	; $016770
	rts	; $016774
AniTails2P:
	dc.b $00,$42,$00,$48,$00,$4E,$00,$53,$00,$58,$00,$5E,$00,$5E,$00,$5E	; $016776 data
	dc.b $00,$79,$00,$7C,$00,$5E,$00,$5E,$00,$5E,$00,$80,$00,$87,$00,$8A	; $016786 data
	dc.b $00,$8D,$00,$91,$00,$94,$00,$97,$00,$9A,$00,$9D,$00,$A0,$00,$A3	; $016796 data
	dc.b $00,$A6,$00,$A9,$00,$A9,$00,$AC,$00,$AF,$00,$B2,$00,$B5,$00,$B8	; $0167A6 data
	dc.b $00,$BE	; $0167B6 data
AniTails2P00:
	dc.b $FF,$01,$02,$03,$02,$FF	; $0167B8 data
AniTails2P01:
	dc.b $FF,$0D,$0E,$FF,$FF,$FF	; $0167BE data
AniTails2P02:
	dc.b $01,$28,$29,$2A,$FF	; $0167C4 data
AniTails2P03:
	dc.b $01,$28,$29,$2A,$FF	; $0167C9 data
AniTails2P04:
	dc.b $FD,$25,$26,$FF,$FF,$FF	; $0167CE data
AniTails2P05:
	dc.b $07,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1D	; $0167D4 data
	dc.b $1E,$1D,$1E,$1D,$1E,$1D,$1E,$1D,$1E,$FE,$10	; $0167E4 data
AniTails2P08:
	dc.b $05,$2B,$FF	; $0167EF data
AniTails2P09:
	dc.b $00,$23,$24,$FF	; $0167F2 data
AniTails2P0D:
	dc.b $05,$22,$22,$22,$22,$FD,$00	; $0167F6 data
AniTails2P0E:
	dc.b $07,$15,$FF	; $0167FD data
AniTails2P0F:
	dc.b $07,$15,$FF	; $016800 data
AniTails2P10:
	dc.b $2F,$15,$FD,$00	; $016803 data
AniTails2P11:
	dc.b $01,$15,$FF	; $016807 data
AniTails2P12:
	dc.b $0F,$1F,$FF	; $01680A data
AniTails2P13:
	dc.b $0F,$1F,$FF	; $01680D data
AniTails2P14:
	dc.b $13,$15,$FF	; $016810 data
AniTails2P15:
	dc.b $0B,$15,$FF	; $016813 data
AniTails2P16:
	dc.b $20,$20,$FF	; $016816 data
AniTails2P17:
	dc.b $20,$20,$FF	; $016819 data
AniTails2P18:
	dc.b $20,$20,$FF	; $01681C data
AniTails2P1A:
	dc.b $40,$21,$FF	; $01681F data
AniTails2P1B:
	dc.b $09,$21,$FF	; $016822 data
AniTails2P1C:
	dc.b $77,$00,$FF	; $016825 data
AniTails2P1D:
	dc.b $03,$1B,$FF	; $016828 data
AniTails2P1E:
	dc.b $03,$1B,$FF	; $01682B data
AniTails2P1F:
	dc.b $FF,$0D,$0E,$FF,$FF,$FF	; $01682E data
AniTails2P20:
	dc.b $01,$2C,$2D,$FF	; $016834 data
Tails2P_Tail_Load_PLC:
	moveq	#$0,d0	; $016838
	move.b	$22(a0),d0	; $01683A
	lea	($1C5912).l,a2	; $01683E
	add.w	d0,d0	; $016844
	adda.w	$0(a2,d0.w),a2	; $016846
	move.w	(a2)+,d5	; $01684A
	subq.w	#1,d5	; $01684C
	bmi.s	locret_0168BA	; $01684E
	move.l	#$33D5E0,d6	; $016850
	move.w	#$D600,d4	; $016856
	cmpa.w	#$CC0A,a0	; $01685A
	beq.s	loc_016892	; $01685E
	move.w	#$D200,d4	; $016860
	bra.s	loc_016892	; $016864
Tails2P_Load_PLC:
	moveq	#$0,d0	; $016866
	move.b	$22(a0),d0	; $016868
	lea	($1C5804).l,a2	; $01686C
	add.w	d0,d0	; $016872
	adda.w	$0(a2,d0.w),a2	; $016874
	move.w	(a2)+,d5	; $016878
	subq.w	#1,d5	; $01687A
	bmi.s	locret_0168BA	; $01687C
	move.l	#$33A840,d6	; $01687E
	move.w	#$D000,d4	; $016884
	cmpa.w	#$B000,a0	; $016888
	beq.s	loc_016892	; $01688C
	move.w	#$D400,d4	; $01688E
loc_016892:
	moveq	#$0,d1	; $016892
	move.w	(a2)+,d1	; $016894
	move.w	d1,d3	; $016896
	lsr.w	#8,d3	; $016898
	andi.w	#$F0,d3	; $01689A
	addi.w	#$10,d3	; $01689E
	andi.w	#$FFF,d1	; $0168A2
	lsl.l	#5,d1	; $0168A6
	add.l	d6,d1	; $0168A8
	move.w	d4,d2	; $0168AA
	add.w	d3,d4	; $0168AC
	add.w	d3,d4	; $0168AE
	jsr	(Process_DMA_Queue).l	; $0168B0
	dbf	d5,loc_016892	; $0168B6
locret_0168BA:
	rts	; $0168BA
Obj_Tails_Tail:
	move.l	#$344BB8,$C(a0)	; $0168BC
	move.w	#$6B0,$A(a0)	; $0168C4
	move.w	#$100,$8(a0)	; $0168CA
	move.b	#$18,$7(a0)	; $0168D0
	move.b	#$18,$6(a0)	; $0168D6
	move.b	#$4,$4(a0)	; $0168DC
	move.l	#Obj_Tails_Tail_Main,(a0)	; $0168E2
Obj_Tails_Tail_Main:
	movea.w	$30(a0),a2	; $0168E8
	move.b	$26(a2),$26(a0)	; $0168EC
	move.b	$2A(a2),$2A(a0)	; $0168F2
	move.w	$10(a2),$10(a0)	; $0168F8
	move.w	$14(a2),$14(a0)	; $0168FE
	move.w	$8(a2),$8(a0)	; $016904
	andi.w	#$7FFF,$A(a0)	; $01690A
	tst.w	$A(a2)	; $016910
	bpl.s	loc_01691C	; $016914
	ori.w	#$8000,$A(a0)	; $016916
loc_01691C:
	moveq	#$0,d0	; $01691C
	move.b	$20(a2),d0	; $01691E
	btst	#$5,$2A(a2)	; $016922
	beq.s	loc_016932	; $016928
	tst.b	(WINDTUNNEL_FLAG_P2).w	; $01692A
	bne.s	loc_016932	; $01692E
	moveq	#$4,d0	; $016930
loc_016932:
	cmp.b	$34(a0),d0	; $016932
	beq.s	loc_016942	; $016936
	move.b	d0,$34(a0)	; $016938
	move.b	Obj_Tails_Tail_AniSelection(pc,d0.w),$20(a0)	; $01693C
loc_016942:
	lea	(AniTails_Tail).l,a1	; $016942
	bsr.w	Animate_Tails_Part2	; $016948
	bsr.w	Tails_Tail_Load_PLC	; $01694C
	jmp	(Draw_Sprite_01A5CE).l	; $016950
Obj_Tails_Tail_AniSelection:
	dc.b $00,$00,$03,$03,$09,$01,$00,$02,$01,$07,$00,$00,$00,$08,$00,$00	; $016956 data
	dc.b $00,$00,$00,$00,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $016966 data
	dc.b $0B,$0C,$0B,$0C,$0B,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $016976 data
	dc.b $00,$00	; $016986 data
AniTails_Tail:
	dc.b $00,$1A,$00,$1D,$00,$24,$00,$2C,$00,$32,$00,$38,$00,$3E,$00,$44	; $016988 data
	dc.b $00,$4A,$00,$50,$00,$56,$00,$5C,$00,$60	; $016998 data
AniTails_Tail00:
	dc.b $20,$00,$FF	; $0169A2 data
AniTails_Tail01:
	dc.b $07,$22,$23,$24,$25,$26,$FF	; $0169A5 data
AniTails_Tail02:
	dc.b $03,$22,$23,$24,$25,$26,$FD,$01	; $0169AC data
AniTails_Tail03:
	dc.b $FC,$05,$06,$07,$08,$FF	; $0169B4 data
AniTails_Tail04:
	dc.b $03,$09,$0A,$0B,$0C,$FF	; $0169BA data
AniTails_Tail05:
	dc.b $03,$0D,$0E,$0F,$10,$FF	; $0169C0 data
AniTails_Tail06:
	dc.b $03,$11,$12,$13,$14,$FF	; $0169C6 data
AniTails_Tail07:
	dc.b $02,$01,$02,$03,$04,$FF	; $0169CC data
AniTails_Tail08:
	dc.b $02,$1A,$1B,$1C,$1D,$FF	; $0169D2 data
AniTails_Tail09:
	dc.b $09,$1E,$1F,$20,$21,$FF	; $0169D8 data
AniTails_Tail0A:
	dc.b $09,$29,$2A,$2B,$2C,$FF	; $0169DE data
AniTails_Tail0B:
	dc.b $01,$27,$28,$FF	; $0169E4 data
AniTails_Tail0C:
	dc.b $00,$27,$28,$FF	; $0169E8 data
Obj_Tails2P_Tail:
	move.l	#$1C576A,$C(a0)	; $0169EC
	move.w	#$6B0,$A(a0)	; $0169F4
	cmpa.w	#$CC0A,a0	; $0169FA
	beq.s	loc_016A06	; $0169FE
	move.w	#$690,$A(a0)	; $016A00
loc_016A06:
	move.w	#$100,$8(a0)	; $016A06
	move.b	#$18,$7(a0)	; $016A0C
	move.b	#$18,$6(a0)	; $016A12
	move.b	#$4,$4(a0)	; $016A18
	move.l	#loc_016A24,(a0)	; $016A1E
loc_016A24:
	movea.w	$30(a0),a2	; $016A24
	move.b	$26(a2),$26(a0)	; $016A28
	move.b	$2A(a2),$2A(a0)	; $016A2E
	move.w	$10(a2),$10(a0)	; $016A34
	move.w	$14(a2),$14(a0)	; $016A3A
	move.w	$8(a2),$8(a0)	; $016A40
	andi.w	#$7FFF,$A(a0)	; $016A46
	tst.w	$A(a2)	; $016A4C
	bpl.s	loc_016A58	; $016A50
	ori.w	#$8000,$A(a0)	; $016A52
loc_016A58:
	moveq	#$0,d0	; $016A58
	move.b	$20(a2),d0	; $016A5A
	btst	#$5,$2A(a2)	; $016A5E
	beq.s	loc_016A6E	; $016A64
	cmpi.b	#$5,d0	; $016A66
	beq.s	loc_016A6E	; $016A6A
	moveq	#$4,d0	; $016A6C
loc_016A6E:
	cmp.b	$34(a0),d0	; $016A6E
	beq.s	loc_016A7E	; $016A72
	move.b	d0,$34(a0)	; $016A74
	move.b	byte_016A92(pc,d0.w),$20(a0)	; $016A78
loc_016A7E:
	lea	(AniTails2P_Tail).l,a1	; $016A7E
	bsr.w	loc_0164EC	; $016A84
	bsr.w	Tails2P_Tail_Load_PLC	; $016A88
	jmp	(Draw_Sprite_01A5CE).l	; $016A8C
byte_016A92:
	dc.b $00,$00,$03,$03,$00,$01,$01,$01,$01,$00,$01,$01,$01,$00,$00,$00	; $016A92 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $016AA2 data
	dc.b $00,$00	; $016AB2 data
AniTails2P_Tail:
	dc.b $00,$08,$00,$0B,$00,$0B,$00,$10	; $016AB4 data
AniTails2P_Tail00:
	dc.b $20,$00,$FF	; $016ABC data
AniTails2P_Tail01:
	dc.b $07,$01,$02,$03,$FF	; $016ABF data
AniTails2P_Tail03:
	dc.b $FC,$04,$05,$06,$FF,$00	; $016AC4 data

 if * <> $16ACA
  fatal "Section size changed: General/Sprites/Tails/Code.asm"
 endif
