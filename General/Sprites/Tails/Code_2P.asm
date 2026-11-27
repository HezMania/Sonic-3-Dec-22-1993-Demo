; ROM $013B92-$0140EC (end exclusive)
 if * <> $13B92
  fatal "Section start moved: General/Sprites/Tails/Code_2P.asm"
 endif

Obj_Tails2P:
	cmpa.w	#$B000,a0	; $013B92
	bne.s	loc_013BC0	; $013B96
	lea	(MAX_SPEED).w,a4	; $013B98
	lea	(DISTANCE_FROM_TOP).w,a5	; $013B9C
	lea	(DUST).w,a6	; $013BA0
	move.b	($FFFFB082).w,d0	; $013BA4
	cmp.b	$38(a0),d0	; $013BA8
	bne.s	loc_013BB4	; $013BAC
	bchg	#$3,$4(a0)	; $013BAE
loc_013BB4:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $013BB4
	beq.s	loc_013BDC	; $013BB8
	jmp	(Data_05CA74).l ; unresolved original control target $05CA74	; $013BBA
loc_013BC0:
	lea	(MAX_SPEED_P2).w,a4	; $013BC0
	lea	(DISTANCE_FROM_TOP_P2).w,a5	; $013BC4
	lea	(DUST_P2).w,a6	; $013BC8
	move.b	($FFFFB038).w,d0	; $013BCC
	cmp.b	$38(a0),d0	; $013BD0
	bne.s	loc_013BDC	; $013BD4
	bchg	#$4,$4(a0)	; $013BD6
loc_013BDC:
	moveq	#$0,d0	; $013BDC
	move.b	$5(a0),d0	; $013BDE
	move.w	off_013BEA(pc,d0.w),d1	; $013BE2
	jmp	off_013BEA(pc,d1.w)	; $013BE6
off_013BEA:
	dc.w loc_013BF6-off_013BEA	; $013BEA
	dc.w loc_013D04-off_013BEA	; $013BEC
	dc.w loc_015F44-off_013BEA	; $013BEE
	dc.w loc_015FFE-off_013BEA	; $013BF0
	dc.w loc_01602E-off_013BEA	; $013BF2
	dc.w loc_016042-off_013BEA	; $013BF4
loc_013BF6:
	addq.b	#2,$5(a0)	; $013BF6
	move.b	#$B,$1E(a0)	; $013BFA
	move.b	#$5,$1F(a0)	; $013C00
	move.b	#$B,$44(a0)	; $013C06
	move.b	#$5,$45(a0)	; $013C0C
	move.l	#$1C55AC,$C(a0)	; $013C12
	move.w	#$100,$8(a0)	; $013C1A
	move.b	#$C,$7(a0)	; $013C20
	move.b	#$C,$6(a0)	; $013C26
	move.b	#$84,$4(a0)	; $013C2C
	move.b	#$1,$38(a0)	; $013C32
	lea	(Character_Speeds).l,a1	; $013C38
	moveq	#$0,d0	; $013C3E
	move.b	$38(a0),d0	; $013C40
	lsl.w	#3,d0	; $013C44
	lea	$0(a1,d0.w),a1	; $013C46
	move.w	(a1)+,(a4)	; $013C4A
	move.w	(a1)+,$2(a4)	; $013C4C
	move.w	(a1)+,$4(a4)	; $013C50
	tst.b	(LAST_STAR_POST_HIT).w	; $013C54
	bne.w	loc_013CE0	; $013C58
	move.b	#$C,$46(a0)	; $013C5C
	move.b	#$D,$47(a0)	; $013C62
	cmpa.w	#$B000,a0	; $013C68
	bne.s	loc_013CA8	; $013C6C
	move.w	#$680,$A(a0)	; $013C6E
	cmpi.b	#$12,(CURRENT_ZONE).w	; $013C74
	bne.s	loc_013C82	; $013C7A
	ori.w	#$8000,$A(a0)	; $013C7C
loc_013C82:
	move.w	$10(a0),(SAVED_X_POS).w	; $013C82
	move.w	$14(a0),(SAVED_Y_POS).w	; $013C88
	move.w	$A(a0),(SAVED_ART_TILE).w	; $013C8E
	move.w	$46(a0),(SAVED_SOLID_BITS).w	; $013C94
	move.l	#$169EC,(TAILS_TAILS_2P).w	; $013C9A
	move.w	a0,($FFFFCBF0).w	; $013CA2
	bra.s	loc_013CE0	; $013CA6
loc_013CA8:
	move.w	#$6A0,$A(a0)	; $013CA8
	cmpi.b	#$12,(CURRENT_ZONE).w	; $013CAE
	bne.s	loc_013CBC	; $013CB4
	ori.w	#$8000,$A(a0)	; $013CB6
loc_013CBC:
	move.w	$10(a0),(SAVED2_X_POS).w	; $013CBC
	move.w	$14(a0),(SAVED2_Y_POS).w	; $013CC2
	move.w	$A(a0),(SAVED2_ART_TILE).w	; $013CC8
	move.w	$46(a0),(SAVED2_SOLID_BITS).w	; $013CCE
	move.l	#$169EC,(TAILS_TAILS).w	; $013CD4
	move.w	a0,($FFFFCC3A).w	; $013CDC
loc_013CE0:
	move.b	#$0,$30(a0)	; $013CE0
	move.b	#$4,$31(a0)	; $013CE6
	move.b	#$1E,$2C(a0)	; $013CEC
	move.w	#$0,(TAILS_CPU_ROUTINE).w	; $013CF2
	move.w	#$258,(TAILS_CPU_IDLE_TIMER).w	; $013CF8
	move.w	#$0,(TAILS_CPU_FLIGHT_TIMER).w	; $013CFE
loc_013D04:
	tst.w	($FFFFFFFA).w	; $013D04
	beq.s	loc_013D24	; $013D08
	cmpa.w	#$B000,a0	; $013D0A
	bne.s	loc_013D24	; $013D0E
	btst	#$4,(CTRL_1_PRESSED).w	; $013D10
	beq.s	loc_013D24	; $013D16
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $013D18
	clr.b	(CTRL_1_LOCKED).w	; $013D1E
	rts	; $013D22
loc_013D24:
	cmpa.w	#$B000,a0	; $013D24
	bne.s	loc_013D44	; $013D28
	move.w	(CTRL_1_HELD_LOGICAL).w,(CTRL_2_HELD_LOGICAL).w	; $013D2A
	tst.b	(CTRL_1_LOCKED).w	; $013D30
	bne.s	loc_013D50	; $013D34
	move.w	(CTRL_1_HELD).w,(CTRL_2_HELD_LOGICAL).w	; $013D36
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $013D3C
	bra.s	loc_013D50	; $013D42
loc_013D44:
	tst.b	(CTRL_2_LOCKED).w	; $013D44
	bne.s	loc_013D50	; $013D48
	move.w	(CTRL_2_HELD).w,(CTRL_2_HELD_LOGICAL).w	; $013D4A
loc_013D50:
	bsr.w	Tails_Display	; $013D50
	btst	#$0,$2E(a0)	; $013D54
	bne.s	loc_013D6E	; $013D5A
	moveq	#$0,d0	; $013D5C
	move.b	$2A(a0),d0	; $013D5E
	andi.w	#$6,d0	; $013D62
	move.w	off_013DBE(pc,d0.w),d1	; $013D66
	jsr	off_013DBE(pc,d1.w)	; $013D6A
loc_013D6E:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $013D6E
	bne.s	loc_013D7E	; $013D74
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $013D76
	and.w	d0,$14(a0)	; $013D7A
loc_013D7E:
	move.w	(SCREEN_X_WRAP_VALUE).w,d0	; $013D7E
	and.w	d0,$10(a0)	; $013D82
	addi.w	#$400,$10(a0)	; $013D86
	bsr.w	Sonic_RecordPos	; $013D8C
	move.b	(PRIMARY_ANGLE).w,$3A(a0)	; $013D90
	move.b	(SECONDARY_ANGLE).w,$3B(a0)	; $013D96
	btst	#$1,$2E(a0)	; $013D9C
	bne.s	loc_013DAC	; $013DA2
	bsr.w	Animate_Tails2P	; $013DA4
	bsr.w	Tails2P_Load_PLC	; $013DA8
loc_013DAC:
	move.b	$2E(a0),d0	; $013DAC
	andi.b	#$A0,d0	; $013DB0
	bne.s	locret_013DBC	; $013DB4
	jsr	(TouchResponse_CompetitionMode).l	; $013DB6
locret_013DBC:
	rts	; $013DBC
off_013DBE:
	dc.w loc_013DC6-off_013DBE	; $013DBE
	dc.w loc_013DEA-off_013DBE	; $013DC0
	dc.w loc_013EFA-off_013DBE	; $013DC2
	dc.w loc_013F1C-off_013DBE	; $013DC4
loc_013DC6:
	bsr.w	sub_013FB0	; $013DC6
	bsr.w	Tails_Jump	; $013DCA
	bsr.w	Tails_SlopeResist	; $013DCE
	bsr.w	Tails_InputAcceleration_Path	; $013DD2
	bsr.w	sub_013F4A	; $013DD6
	jsr	(MoveSprite2_01A5A4).l	; $013DDA
	bsr.w	Player_AnglePos	; $013DE0
	bsr.w	Tails_SlopeRepel	; $013DE4
	rts	; $013DE8
loc_013DEA:
	tst.b	$2F(a0)	; $013DEA
	bne.s	loc_013E1E	; $013DEE
	bsr.w	Tails_JumpHeight	; $013DF0
	bsr.w	Tails_InputAcceleration_Freespace	; $013DF4
	jsr	(MoveSprite_01A584).l	; $013DF8
	btst	#$6,$2A(a0)	; $013DFE
	beq.s	loc_013E0C	; $013E04
	subi.w	#$28,$1A(a0)	; $013E06
loc_013E0C:
	bsr.w	Tails_JumpAngle	; $013E0C
	movem.l	a4/a5/a6,-(a7)	; $013E10
	bsr.w	Tails_DoLevelCollision	; $013E14
	movem.l	(a7)+,a4/a5/a6	; $013E18
	rts	; $013E1C
loc_013E1E:
	bsr.w	sub_013E3E	; $013E1E
	bsr.w	Tails_InputAcceleration_Freespace	; $013E22
	jsr	(MoveSprite2_01A5A4).l	; $013E26
	bsr.w	Tails_JumpAngle	; $013E2C
	movem.l	a4/a5/a6,-(a7)	; $013E30
	bsr.w	Tails_DoLevelCollision	; $013E34
	movem.l	(a7)+,a4/a5/a6	; $013E38
	rts	; $013E3C
sub_013E3E:
	move.b	($FFFFFE05).w,d0	; $013E3E
	andi.b	#$1,d0	; $013E42
	beq.s	loc_013E52	; $013E46
	tst.b	$25(a0)	; $013E48
	beq.s	loc_013E52	; $013E4C
	subq.b	#1,$25(a0)	; $013E4E
loc_013E52:
	cmpi.b	#$1,$2F(a0)	; $013E52
	beq.s	loc_013E7C	; $013E58
	cmpi.w	#$FF00,$1A(a0)	; $013E5A
	blt.s	loc_013E74	; $013E60
	subi.w	#$20,$1A(a0)	; $013E62
	addq.b	#1,$2F(a0)	; $013E68
	cmpi.b	#$20,$2F(a0)	; $013E6C
	bne.s	loc_013E7A	; $013E72
loc_013E74:
	move.b	#$1,$2F(a0)	; $013E74
loc_013E7A:
	bra.s	loc_013EAE	; $013E7A
loc_013E7C:
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $013E7C
	andi.b	#$70,d0	; $013E80
	beq.s	loc_013EA8	; $013E84
	cmpi.w	#$FF00,$1A(a0)	; $013E86
	blt.s	loc_013EA8	; $013E8C
	tst.b	$25(a0)	; $013E8E
	beq.s	loc_013EA8	; $013E92
	btst	#$6,$2A(a0)	; $013E94
	beq.s	loc_013EA2	; $013E9A
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $013E9C
	bne.s	loc_013EA8	; $013EA0
loc_013EA2:
	move.b	#$2,$2F(a0)	; $013EA2
loc_013EA8:
	addi.w	#$8,$1A(a0)	; $013EA8
loc_013EAE:
	move.w	(CAMERA_MIN_Y_POS).w,d0	; $013EAE
	addi.w	#$10,d0	; $013EB2
	cmp.w	$14(a0),d0	; $013EB6
	blt.s	loc_013EC8	; $013EBA
	tst.w	$1A(a0)	; $013EBC
	bpl.s	loc_013EC8	; $013EC0
	move.w	#$0,$1A(a0)	; $013EC2
loc_013EC8:
	tst.b	$25(a0)	; $013EC8
	bne.s	loc_013EE4	; $013ECC
	move.b	($FFFFFE05).w,d0	; $013ECE
	addq.b	#8,d0	; $013ED2
	andi.b	#$F,d0	; $013ED4
	bne.s	locret_013EE2	; $013ED8
	moveq	#-$45,d0	; $013EDA
	jsr	(loc_00160A).l	; $013EDC
locret_013EE2:
	rts	; $013EE2
loc_013EE4:
	move.b	($FFFFFE05).w,d0	; $013EE4
	addq.b	#8,d0	; $013EE8
	andi.b	#$F,d0	; $013EEA
	bne.s	locret_013EF8	; $013EEE
	moveq	#-$46,d0	; $013EF0
	jsr	(loc_00160A).l	; $013EF2
locret_013EF8:
	rts	; $013EF8
loc_013EFA:
	tst.b	$3D(a0)	; $013EFA
	bne.s	loc_013F04	; $013EFE
	bsr.w	Tails_Jump	; $013F00
loc_013F04:
	bsr.w	Tails_RollRepel	; $013F04
	bsr.w	Tails_RollSpeed	; $013F08
	jsr	(MoveSprite2_01A5A4).l	; $013F0C
	bsr.w	Player_AnglePos	; $013F12
	bsr.w	Tails_SlopeRepel	; $013F16
	rts	; $013F1A
loc_013F1C:
	bsr.w	Tails_JumpHeight	; $013F1C
	bsr.w	Tails_InputAcceleration_Freespace	; $013F20
	jsr	(MoveSprite_01A584).l	; $013F24
	btst	#$6,$2A(a0)	; $013F2A
	beq.s	loc_013F38	; $013F30
	subi.w	#$28,$1A(a0)	; $013F32
loc_013F38:
	bsr.w	Tails_JumpAngle	; $013F38
	movem.l	a4/a5/a6,-(a7)	; $013F3C
	bsr.w	Tails_DoLevelCollision	; $013F40
	movem.l	(a7)+,a4/a5/a6	; $013F44
	rts	; $013F48
sub_013F4A:
	tst.b	$2B(a0)	; $013F4A
	bmi.s	locret_013F70	; $013F4E
	move.w	$1C(a0),d0	; $013F50
	bpl.s	loc_013F58	; $013F54
	neg.w	d0	; $013F56
loc_013F58:
	cmpi.w	#$80,d0	; $013F58
	bcs.s	locret_013F70	; $013F5C
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $013F5E
	andi.b	#$C,d0	; $013F62
	bne.s	locret_013F70	; $013F66
	btst	#$1,(CTRL_2_HELD_LOGICAL).w	; $013F68
	bne.s	loc_013F72	; $013F6E
locret_013F70:
	rts	; $013F70
loc_013F72:
	btst	#$2,$2A(a0)	; $013F72
	beq.s	loc_013F7C	; $013F78
	rts	; $013F7A
loc_013F7C:
	bset	#$2,$2A(a0)	; $013F7C
	move.b	#$7,$1E(a0)	; $013F82
	move.b	#$3,$1F(a0)	; $013F88
	move.b	#$2,$20(a0)	; $013F8E
	addq.w	#4,$14(a0)	; $013F94
	move.w	#$3C,d0	; $013F98
	jsr	(loc_00160A).l	; $013F9C
	tst.w	$1C(a0)	; $013FA2
	bne.s	locret_013FAE	; $013FA6
	move.w	#$200,$1C(a0)	; $013FA8
locret_013FAE:
	rts	; $013FAE
sub_013FB0:
	tst.b	$3D(a0)	; $013FB0
	bne.s	loc_014000	; $013FB4
	cmpi.b	#$8,$20(a0)	; $013FB6
	bne.s	locret_013FFE	; $013FBC
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $013FBE
	andi.b	#$70,d0	; $013FC2
	beq.w	locret_013FFE	; $013FC6
	move.b	#$9,$20(a0)	; $013FCA
	move.w	#$FFAB,d0	; $013FD0
	jsr	(loc_00160A).l	; $013FD4
	addq.l	#4,a7	; $013FDA
	move.b	#$1,$3D(a0)	; $013FDC
	move.w	#$0,$3E(a0)	; $013FE2
	cmpi.b	#$C,$2C(a0)	; $013FE8
	bcs.s	loc_013FF6	; $013FEE
	move.b	#$2,$20(a6)	; $013FF0
loc_013FF6:
	bsr.w	Tails_Check_Screen_Boundaries	; $013FF6
	bsr.w	Player_AnglePos	; $013FFA
locret_013FFE:
	rts	; $013FFE
loc_014000:
	move.b	(CTRL_2_HELD_LOGICAL).w,d0	; $014000
	btst	#$1,d0	; $014004
	bne.w	loc_014090	; $014008
	move.b	#$7,$1E(a0)	; $01400C
	move.b	#$3,$1F(a0)	; $014012
	move.b	#$2,$20(a0)	; $014018
	addq.w	#4,$14(a0)	; $01401E
	move.b	#$0,$3D(a0)	; $014022
	moveq	#$0,d0	; $014028
	move.b	$3E(a0),d0	; $01402A
	add.w	d0,d0	; $01402E
	move.w	word_01407E(pc,d0.w),$1C(a0)	; $014030
	move.w	$1C(a0),d0	; $014036
	subi.w	#$800,d0	; $01403A
	add.w	d0,d0	; $01403E
	andi.w	#$1F00,d0	; $014040
	neg.w	d0	; $014044
	addi.w	#$2000,d0	; $014046
	lea	(H_SCROLL_FRAME_OFFSET).w,a1	; $01404A
	cmpa.w	#$B000,a0	; $01404E
	beq.s	loc_014058	; $014052
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a1	; $014054
loc_014058:
	move.w	d0,(a1)	; $014058
	btst	#$0,$2A(a0)	; $01405A
	beq.s	loc_014066	; $014060
	neg.w	$1C(a0)	; $014062
loc_014066:
	bset	#$2,$2A(a0)	; $014066
	move.b	#$0,$20(a6)	; $01406C
	move.w	#$FFB6,d0	; $014072
	jsr	(loc_00160A).l	; $014076
	bra.s	loc_0140D8	; $01407C
word_01407E:
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $01407E data
	dc.b $0C,$00	; $01408E data
loc_014090:
	tst.w	$3E(a0)	; $014090
	beq.s	loc_0140A8	; $014094
	move.w	$3E(a0),d0	; $014096
	lsr.w	#5,d0	; $01409A
	sub.w	d0,$3E(a0)	; $01409C
	bcc.s	loc_0140A8	; $0140A0
	move.w	#$0,$3E(a0)	; $0140A2
loc_0140A8:
	move.b	(CTRL_2_PRESSED_LOGICAL).w,d0	; $0140A8
	andi.b	#$70,d0	; $0140AC
	beq.w	loc_0140D8	; $0140B0
	move.w	#$900,$20(a0)	; $0140B4
	move.w	#$FFAB,d0	; $0140BA
	jsr	(loc_00160A).l	; $0140BE
	addi.w	#$200,$3E(a0)	; $0140C4
	cmpi.w	#$800,$3E(a0)	; $0140CA
	bcs.s	loc_0140D8	; $0140D0
	move.w	#$800,$3E(a0)	; $0140D2
loc_0140D8:
	addq.l	#4,a7	; $0140D8
	cmpi.w	#$60,(a5)	; $0140DA
	beq.s	loc_0140E6	; $0140DE
	bcc.s	loc_0140E4	; $0140E0
	addq.w	#4,(a5)	; $0140E2
loc_0140E4:
	subq.w	#2,(a5)	; $0140E4
loc_0140E6:
	bsr.w	Player_AnglePos	; $0140E6
	rts	; $0140EA

 if * <> $140EC
  fatal "Section size changed: General/Sprites/Tails/Code_2P.asm"
 endif
