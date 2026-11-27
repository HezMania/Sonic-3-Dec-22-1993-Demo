; ROM $0118E6-$013B92 (end exclusive)
 if * <> $118E6
  fatal "Section start moved: General/Sprites/Sonic/Code.asm"
 endif

Obj_Sonic:
	lea	(MAX_SPEED).w,a4	; $0118E6
	lea	(DISTANCE_FROM_TOP).w,a5	; $0118EA
	lea	(DUST).w,a6	; $0118EE
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $0118F2
	beq.s	Sonic_Normal	; $0118F6
	cmpi.b	#$1,(DEBUG_PLACEMENT_TYPE).w	; $0118F8
	beq.s	JmpTo_DebugMode	; $0118FE
	btst	#$4,(CTRL_1_PRESSED).w	; $011900
	beq.s	loc_01190E	; $011906
	move.w	#$0,(DEBUG_PLACEMENT_ROUTINE).w	; $011908
loc_01190E:
	addq.b	#1,$22(a0)	; $01190E
	cmpi.b	#$D9,$22(a0)	; $011912
	bcs.s	loc_011920	; $011918
	move.b	#$0,$22(a0)	; $01191A
loc_011920:
	bsr.w	Sonic_Load_PLC	; $011920
	jmp	(Draw_Sprite_01A5CE).l	; $011924
JmpTo_DebugMode:
	jmp	(Data_05CA74).l ; unresolved original control target $05CA74	; $01192A
Sonic_Normal:
	moveq	#$0,d0	; $011930
	move.b	$5(a0),d0	; $011932
	move.w	Sonic_Index(pc,d0.w),d1	; $011936
	jmp	Sonic_Index(pc,d1.w)	; $01193A
Sonic_Index:
	dc.w Sonic_Init-Sonic_Index	; $01193E
	dc.w Sonic_Control-Sonic_Index	; $011940
	dc.w loc_012E70-Sonic_Index	; $011942
	dc.w loc_012F2C-Sonic_Index	; $011944
	dc.w loc_013102-Sonic_Index	; $011946
	dc.w loc_013116-Sonic_Index	; $011948
	dc.w loc_013132-Sonic_Index	; $01194A
Sonic_Init:
	addq.b	#2,$5(a0)	; $01194C
	move.b	#$13,$1E(a0)	; $011950
	move.b	#$9,$1F(a0)	; $011956
	move.b	#$13,$44(a0)	; $01195C
	move.b	#$9,$45(a0)	; $011962
	move.l	#$340FE0,$C(a0)	; $011968
	move.w	#$100,$8(a0)	; $011970
	move.b	#$18,$7(a0)	; $011976
	move.b	#$18,$6(a0)	; $01197C
	move.b	#$4,$4(a0)	; $011982
	move.b	#$0,$38(a0)	; $011988
	move.w	#$600,(a4)	; $01198E
	move.w	#$C,$2(a4)	; $011992
	move.w	#$80,$4(a4)	; $011998
	tst.b	(LAST_STAR_POST_HIT).w	; $01199E
	bne.s	Sonic_Init_Continued	; $0119A2
	move.w	#$680,$A(a0)	; $0119A4
	move.b	#$C,$46(a0)	; $0119AA
	move.b	#$D,$47(a0)	; $0119B0
	cmpi.b	#$2,(SPECIAL_BONUS_ENTRY_FLAG).w	; $0119B6
	beq.s	Sonic_Init_Continued	; $0119BC
	move.w	$10(a0),(SAVED_X_POS).w	; $0119BE
	move.w	$14(a0),(SAVED_Y_POS).w	; $0119C4
	move.w	$A(a0),(SAVED_ART_TILE).w	; $0119CA
	move.w	$46(a0),(SAVED_SOLID_BITS).w	; $0119D0
Sonic_Init_Continued:
	move.b	#$0,$30(a0)	; $0119D6
	move.b	#$4,$31(a0)	; $0119DC
	move.b	#$0,(SUPER_SONIC_KNUX_FLAG).w	; $0119E2
	move.b	#$1E,$2C(a0)	; $0119E8
	subi.w	#$20,$10(a0)	; $0119EE
	addi.w	#$4,$14(a0)	; $0119F4
	bsr.w	Reset_Player_Position_Array	; $0119FA
	addi.w	#$20,$10(a0)	; $0119FE
	subi.w	#$4,$14(a0)	; $011A04
	rts	; $011A0A
Sonic_Control:
	tst.w	($FFFFFFFA).w	; $011A0C
	beq.s	loc_011A34	; $011A10
	btst	#$4,(CTRL_1_PRESSED).w	; $011A12
	beq.s	loc_011A34	; $011A18
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $011A1A
	clr.b	(CTRL_1_LOCKED).w	; $011A20
	btst	#$5,(CTRL_1_HELD).w	; $011A24
	beq.s	locret_011A32	; $011A2A
	move.w	#$2,(DEBUG_PLACEMENT_ROUTINE).w	; $011A2C
locret_011A32:
	rts	; $011A32
loc_011A34:
	tst.b	(CTRL_1_LOCKED).w	; $011A34
	bne.s	loc_011A40	; $011A38
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $011A3A
loc_011A40:
	btst	#$0,$2E(a0)	; $011A40
	beq.s	loc_011A50	; $011A46
	move.b	#$0,$2F(a0)	; $011A48
	bra.s	loc_011A6A	; $011A4E
loc_011A50:
	movem.l	a4/a5/a6,-(a7)	; $011A50
	moveq	#$0,d0	; $011A54
	move.b	$2A(a0),d0	; $011A56
	andi.w	#$6,d0	; $011A5A
	move.w	Data_011AC8(pc,d0.w),d1	; $011A5E
	jsr	Data_011AC8(pc,d1.w)	; $011A62
	movem.l	(a7)+,a4/a5/a6	; $011A66
loc_011A6A:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $011A6A
	bne.s	loc_011A7A	; $011A70
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $011A72
	and.w	d0,$14(a0)	; $011A76
loc_011A7A:
	bsr.s	Sonic_Display	; $011A7A
	bsr.w	Sonic_Super	; $011A7C
	bsr.w	Sonic_RecordPos	; $011A80
	bsr.w	Sonic_Water	; $011A84
	move.b	(PRIMARY_ANGLE).w,$3A(a0)	; $011A88
	move.b	(SECONDARY_ANGLE).w,$3B(a0)	; $011A8E
	tst.b	(WINDTUNNEL_FLAG).w	; $011A94
	beq.s	loc_011AA6	; $011A98
	tst.b	$20(a0)	; $011A9A
	bne.s	loc_011AA6	; $011A9E
	move.b	$21(a0),$20(a0)	; $011AA0
loc_011AA6:
	btst	#$1,$2E(a0)	; $011AA6
	bne.s	loc_011AB6	; $011AAC
	bsr.w	Animate_Sonic	; $011AAE
	bsr.w	Sonic_Load_PLC	; $011AB2
loc_011AB6:
	move.b	$2E(a0),d0	; $011AB6
	andi.b	#$A0,d0	; $011ABA
	bne.s	locret_011AC6	; $011ABE
	jsr	(TouchResponse).l	; $011AC0
locret_011AC6:
	rts	; $011AC6
Data_011AC8:
	dc.w Sonic_MdNormal-Data_011AC8	; $011AC8
	dc.w Sonic_MdAir-Data_011AC8	; $011ACA
	dc.w Sonic_MdRoll-Data_011AC8	; $011ACC
	dc.w Sonic_MdJump-Data_011AC8	; $011ACE
Sonic_Display:
	move.b	$34(a0),d0	; $011AD0
	beq.s	loc_011ADE	; $011AD4
	subq.b	#1,$34(a0)	; $011AD6
	lsr.b	#3,d0	; $011ADA
	bcc.s	loc_011AE4	; $011ADC
loc_011ADE:
	jsr	(Draw_Sprite_01A5CE).l	; $011ADE
loc_011AE4:
	btst	#$1,$2B(a0)	; $011AE4
	beq.s	Sonic_ChkShoes	; $011AEA
	tst.b	$35(a0)	; $011AEC
	beq.s	Sonic_ChkShoes	; $011AF0
	move.b	($FFFFFE05).w,d0	; $011AF2
	andi.b	#$7,d0	; $011AF6
	bne.s	Sonic_ChkShoes	; $011AFA
	subq.b	#1,$35(a0)	; $011AFC
	bne.s	Sonic_ChkShoes	; $011B00
	tst.b	(BOSS_FLAG).w	; $011B02
	bne.s	Sonic_RmvInvin	; $011B06
	cmpi.b	#$C,$2C(a0)	; $011B08
	bcs.s	Sonic_RmvInvin	; $011B0E
	move.w	(CURRENT_MUSIC).w,d0	; $011B10
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $011B14
Sonic_RmvInvin:
	bclr	#$1,$2B(a0)	; $011B1A
Sonic_ChkShoes:
	btst	#$2,$2B(a0)	; $011B20
	beq.s	Sonic_ExitChk	; $011B26
	tst.b	$36(a0)	; $011B28
	beq.s	Sonic_ExitChk	; $011B2C
	move.b	($FFFFFE05).w,d0	; $011B2E
	andi.b	#$7,d0	; $011B32
	bne.s	Sonic_ExitChk	; $011B36
	subq.b	#1,$36(a0)	; $011B38
	bne.s	Sonic_ExitChk	; $011B3C
	tst.w	($FFFFFFD8).w	; $011B3E
	bne.s	Sonic_ChkShoesCompetition	; $011B42
	move.w	#$600,(a4)	; $011B44
	move.w	#$C,$2(a4)	; $011B48
	move.w	#$80,$4(a4)	; $011B4E
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011B54
	beq.s	loc_011B6A	; $011B58
	move.w	#$A00,(a4)	; $011B5A
	move.w	#$30,$2(a4)	; $011B5E
	move.w	#$100,$4(a4)	; $011B64
loc_011B6A:
	bclr	#$2,$2B(a0)	; $011B6A
	moveq	#$0,d0	; $011B70
	jmp	(loc_00164C).l	; $011B72
Sonic_ExitChk:
	rts	; $011B78
Sonic_ChkShoesCompetition:
	lea	(Character_Speeds).l,a1	; $011B7A
	moveq	#$0,d0	; $011B80
	move.b	$38(a0),d0	; $011B82
	lsl.w	#3,d0	; $011B86
	lea	$0(a1,d0.w),a1	; $011B88
	move.w	(a1)+,(a4)	; $011B8C
	move.w	(a1)+,$2(a4)	; $011B8E
	move.w	(a1)+,$4(a4)	; $011B92
	bclr	#$2,$2B(a0)	; $011B96
	rts	; $011B9C
Sonic_RecordPos:
	tst.w	($FFFFFFD8).w	; $011B9E
	bne.s	Sonic_RecordPosCompetition	; $011BA2
	cmpa.w	#$B000,a0	; $011BA4
	bne.s	locret_011BD2	; $011BA8
	move.w	(POS_TABLE_INDEX).w,d0	; $011BAA
	lea	(POS_TABLE).w,a1	; $011BAE
	lea	$0(a1,d0.w),a1	; $011BB2
	move.w	$10(a0),(a1)+	; $011BB6
	move.w	$14(a0),(a1)+	; $011BBA
	addq.b	#4,($FFFFEE27).w	; $011BBE
	lea	(POS_TABLE_P2).w,a1	; $011BC2
	lea	$0(a1,d0.w),a1	; $011BC6
	move.w	(CTRL_1_HELD_LOGICAL).w,(a1)+	; $011BCA
	move.w	$2A(a0),(a1)+	; $011BCE
locret_011BD2:
	rts	; $011BD2
Sonic_RecordPosCompetition:
	cmpa.w	#$B000,a0	; $011BD4
	bne.s	Sonic_RecordPosCompetitionP2	; $011BD8
	move.w	(POS_TABLE_INDEX).w,d0	; $011BDA
	lea	(POS_TABLE).w,a1	; $011BDE
	lea	$0(a1,d0.w),a1	; $011BE2
	move.w	$10(a0),(a1)+	; $011BE6
	move.w	$14(a0),(a1)+	; $011BEA
	addq.b	#4,($FFFFEE27).w	; $011BEE
	rts	; $011BF2
Sonic_RecordPosCompetitionP2:
	move.w	(POS_TABLE_INDEX_P2).w,d0	; $011BF4
	lea	(POS_TABLE_P2).w,a1	; $011BF8
	lea	$0(a1,d0.w),a1	; $011BFC
	move.w	$10(a0),(a1)+	; $011C00
	move.w	$14(a0),(a1)+	; $011C04
	addq.b	#4,($FFFFEE2B).w	; $011C08
	rts	; $011C0C
Reset_Player_Position_Array:
	cmpa.w	#$B000,a0	; $011C0E
	bne.s	Reset_Player_Position_ArrayP2	; $011C12
	lea	(POS_TABLE).w,a1	; $011C14
	lea	(POS_TABLE_P2).w,a2	; $011C18
	move.w	#$3F,d0	; $011C1C
loc_011C20:
	move.w	$10(a0),(a1)+	; $011C20
	move.w	$14(a0),(a1)+	; $011C24
	move.l	#$0,(a2)+	; $011C28
	dbf	d0,loc_011C20	; $011C2E
	move.w	#$0,(POS_TABLE_INDEX).w	; $011C32
Reset_Player_Position_ArrayP2:
	tst.w	($FFFFFFD8).w	; $011C38
	beq.s	locret_011C58	; $011C3C
	lea	(POS_TABLE_P2).w,a1	; $011C3E
	move.w	#$3F,d0	; $011C42
loc_011C46:
	move.w	$10(a0),(a1)+	; $011C46
	move.w	$14(a0),(a1)+	; $011C4A
	dbf	d0,loc_011C46	; $011C4E
	move.w	#$0,(POS_TABLE_INDEX_P2).w	; $011C52
locret_011C58:
	rts	; $011C58
Sonic_Water:
	tst.b	(WATER_FLAG).w	; $011C5A
	bne.s	Sonic_InWater	; $011C5E
locret_011C60:
	rts	; $011C60
Sonic_InWater:
	move.w	(WATER_LEVEL).w,d0	; $011C62
	cmp.w	$14(a0),d0	; $011C66
	bge.s	Sonic_OutWater	; $011C6A
	bset	#$6,$2A(a0)	; $011C6C
	bne.s	locret_011C60	; $011C72
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $011C74
	movea.l	a0,a1	; $011C78
	bsr.w	Player_ResetAirTimer	; $011C7A
	move.l	#$18286,(BREATHING_BUBBLES).w	; $011C7E
	move.b	#$81,($FFFFCB58).w	; $011C86
	move.l	a0,($FFFFCB6C).w	; $011C8C
	move.w	#$300,(a4)	; $011C90
	move.w	#$6,$2(a4)	; $011C94
	move.w	#$40,$4(a4)	; $011C9A
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011CA0
	beq.s	loc_011CB6	; $011CA4
	move.w	#$500,(a4)	; $011CA6
	move.w	#$18,$2(a4)	; $011CAA
	move.w	#$80,$4(a4)	; $011CB0
loc_011CB6:
	tst.b	$2E(a0)	; $011CB6
	bne.s	locret_011C60	; $011CBA
	asr.w	$18(a0)	; $011CBC
	asr.w	$1A(a0)	; $011CC0
	asr.w	$1A(a0)	; $011CC4
	beq.s	locret_011C60	; $011CC8
	move.w	#$100,$20(a6)	; $011CCA
	move.w	#$39,d0	; $011CD0
	jmp	(loc_00160A).l	; $011CD4
Sonic_OutWater:
	bclr	#$6,$2A(a0)	; $011CDA
	beq.w	locret_011C60	; $011CE0
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $011CE4
	movea.l	a0,a1	; $011CE8
	bsr.w	Player_ResetAirTimer	; $011CEA
	move.w	#$600,(a4)	; $011CEE
	move.w	#$C,$2(a4)	; $011CF2
	move.w	#$80,$4(a4)	; $011CF8
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011CFE
	beq.s	loc_011D14	; $011D02
	move.w	#$A00,(a4)	; $011D04
	move.w	#$30,$2(a4)	; $011D08
	move.w	#$100,$4(a4)	; $011D0E
loc_011D14:
	cmpi.b	#$4,$5(a0)	; $011D14
	beq.s	loc_011D30	; $011D1A
	tst.b	$2E(a0)	; $011D1C
	bne.s	loc_011D30	; $011D20
	move.w	$1A(a0),d0	; $011D22
	cmpi.w	#$FC00,d0	; $011D26
	blt.s	loc_011D30	; $011D2A
	asl.w	$1A(a0)	; $011D2C
loc_011D30:
	cmpi.b	#$1C,$20(a0)	; $011D30
	beq.w	locret_011C60	; $011D36
	tst.w	$1A(a0)	; $011D3A
	beq.w	locret_011C60	; $011D3E
	move.w	#$100,$20(a6)	; $011D42
	cmpi.w	#$F000,$1A(a0)	; $011D48
	bgt.s	loc_011D56	; $011D4E
	move.w	#$F000,$1A(a0)	; $011D50
loc_011D56:
	move.w	#$39,d0	; $011D56
	jmp	(loc_00160A).l	; $011D5A
Sonic_MdNormal:
	bsr.w	Sonic_Spindash	; $011D60
	bsr.w	Sonic_Jump	; $011D64
	bsr.w	Player_SlopeResist	; $011D68
	bsr.w	Sonic_Move	; $011D6C
	bsr.w	Sonic_Roll	; $011D70
	bsr.w	Player_LevelBound	; $011D74
	jsr	(MoveSprite2_01A5A4).l	; $011D78
	bsr.w	Player_AnglePos	; $011D7E
	bsr.w	Player_SlopeRepel	; $011D82
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $011D86
	beq.s	locret_011DAA	; $011D8A
	bsr.w	sub_0108D0	; $011D8C
	tst.w	d1	; $011D90
	bmi.w	Kill_Character	; $011D92
	movem.l	a4/a5/a6,-(a7)	; $011D96
	bsr.w	CheckLeftWallDist	; $011D9A
	movem.l	(a7)+,a4/a5/a6	; $011D9E
	tst.w	d1	; $011DA2
	bpl.s	locret_011DAA	; $011DA4
	sub.w	d1,$10(a0)	; $011DA6
locret_011DAA:
	rts	; $011DAA
Sonic_MdAir:
	bsr.w	Sonic_JumpHeight	; $011DAC
	bsr.w	Sonic_ChgJumpDir	; $011DB0
	bsr.w	Player_LevelBound	; $011DB4
	jsr	(MoveSprite_01A584).l	; $011DB8
	btst	#$6,$2A(a0)	; $011DBE
	beq.s	loc_011DCC	; $011DC4
	subi.w	#$28,$1A(a0)	; $011DC6
loc_011DCC:
	bsr.w	Player_JumpAngle	; $011DCC
	bsr.w	Sonic_DoLevelCollision	; $011DD0
	rts	; $011DD4
Sonic_MdRoll:
	tst.b	$3D(a0)	; $011DD6
	bne.s	loc_011DE0	; $011DDA
	bsr.w	Sonic_Jump	; $011DDC
loc_011DE0:
	bsr.w	Player_RollRepel	; $011DE0
	bsr.w	Sonic_RollSpeed	; $011DE4
	bsr.w	Player_LevelBound	; $011DE8
	jsr	(MoveSprite2_01A5A4).l	; $011DEC
	bsr.w	Player_AnglePos	; $011DF2
	bsr.w	Player_SlopeRepel	; $011DF6
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $011DFA
	beq.s	locret_011E1E	; $011DFE
	bsr.w	sub_0108D0	; $011E00
	tst.w	d1	; $011E04
	bmi.w	Kill_Character	; $011E06
	movem.l	a4/a5/a6,-(a7)	; $011E0A
	bsr.w	CheckLeftWallDist	; $011E0E
	movem.l	(a7)+,a4/a5/a6	; $011E12
	tst.w	d1	; $011E16
	bpl.s	locret_011E1E	; $011E18
	sub.w	d1,$10(a0)	; $011E1A
locret_011E1E:
	rts	; $011E1E
Sonic_MdJump:
	bsr.w	Sonic_JumpHeight	; $011E20
	bsr.w	Sonic_ChgJumpDir	; $011E24
	bsr.w	Player_LevelBound	; $011E28
	jsr	(MoveSprite_01A584).l	; $011E2C
	btst	#$6,$2A(a0)	; $011E32
	beq.s	loc_011E40	; $011E38
	subi.w	#$28,$1A(a0)	; $011E3A
loc_011E40:
	bsr.w	Player_JumpAngle	; $011E40
	bsr.w	Sonic_DoLevelCollision	; $011E44
	rts	; $011E48
Sonic_Move:
	move.w	(a4),d6	; $011E4A
	move.w	$2(a4),d5	; $011E4C
	move.w	$4(a4),d4	; $011E50
	tst.b	$2B(a0)	; $011E54
	bmi.w	loc_012104	; $011E58
	tst.w	$32(a0)	; $011E5C
	bne.w	loc_0120BA	; $011E60
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $011E64
	beq.s	Sonic_NotLeft	; $011E6A
	bsr.w	sub_0121AE	; $011E6C
Sonic_NotLeft:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $011E70
	beq.s	Sonic_NotRight	; $011E76
	bsr.w	sub_01223A	; $011E78
Sonic_NotRight:
	move.b	$26(a0),d0	; $011E7C
	addi.b	#$20,d0	; $011E80
	andi.b	#$C0,d0	; $011E84
	bne.w	loc_0120BA	; $011E88
	tst.w	$1C(a0)	; $011E8C
	bne.w	loc_0120BA	; $011E90
	bclr	#$5,$2A(a0)	; $011E94
	move.b	#$5,$20(a0)	; $011E9A
	btst	#$3,$2A(a0)	; $011EA0
	beq.w	Sonic_Balance	; $011EA6
	movea.w	$42(a0),a1	; $011EAA
	tst.b	$2A(a1)	; $011EAE
	bmi.w	loc_012066	; $011EB2
	moveq	#$0,d1	; $011EB6
	move.b	$7(a1),d1	; $011EB8
	move.w	d1,d2	; $011EBC
	add.w	d2,d2	; $011EBE
	subq.w	#2,d2	; $011EC0
	add.w	$10(a0),d1	; $011EC2
	sub.w	$10(a1),d1	; $011EC6
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011ECA
	bne.w	SuperSonic_Balance	; $011ECE
	cmpi.w	#$2,d1	; $011ED2
	blt.s	Sonic_BalanceOnObjLeft	; $011ED6
	cmp.w	d2,d1	; $011ED8
	bge.s	Sonic_BalanceOnObjRight	; $011EDA
	bra.w	loc_012066	; $011EDC
SuperSonic_Balance:
	cmpi.w	#$2,d1	; $011EE0
	blt.w	loc_012058	; $011EE4
	cmp.w	d2,d1	; $011EE8
	bge.w	loc_012048	; $011EEA
	bra.w	loc_012066	; $011EEE
Sonic_BalanceOnObjRight:
	btst	#$0,$2A(a0)	; $011EF2
	bne.s	loc_011F12	; $011EF8
	move.b	#$6,$20(a0)	; $011EFA
	addq.w	#6,d2	; $011F00
	cmp.w	d2,d1	; $011F02
	blt.w	loc_0120BA	; $011F04
	move.b	#$C,$20(a0)	; $011F08
	bra.w	loc_0120BA	; $011F0E
loc_011F12:
	bclr	#$0,$2A(a0)	; $011F12
	move.b	#$6,$20(a0)	; $011F18
	addq.w	#6,d2	; $011F1E
	cmp.w	d2,d1	; $011F20
	blt.w	loc_0120BA	; $011F22
	move.b	#$C,$20(a0)	; $011F26
	bra.w	loc_0120BA	; $011F2C
Sonic_BalanceOnObjLeft:
	btst	#$0,$2A(a0)	; $011F30
	beq.s	loc_011F50	; $011F36
	move.b	#$6,$20(a0)	; $011F38
	cmpi.w	#$FFFC,d1	; $011F3E
	bge.w	loc_0120BA	; $011F42
	move.b	#$C,$20(a0)	; $011F46
	bra.w	loc_0120BA	; $011F4C
loc_011F50:
	bset	#$0,$2A(a0)	; $011F50
	move.b	#$6,$20(a0)	; $011F56
	cmpi.w	#$FFFC,d1	; $011F5C
	bge.w	loc_0120BA	; $011F60
	move.b	#$C,$20(a0)	; $011F64
	bra.w	loc_0120BA	; $011F6A
Sonic_Balance:
	jsr	(ChkFloorEdge).l	; $011F6E
	cmpi.w	#$C,d1	; $011F74
	blt.w	loc_012066	; $011F78
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $011F7C
	bne.w	loc_012040	; $011F80
	cmpi.b	#$3,$3A(a0)	; $011F84
	bne.s	loc_011FE2	; $011F8A
	btst	#$0,$2A(a0)	; $011F8C
	bne.s	loc_011FB8	; $011F92
	move.b	#$6,$20(a0)	; $011F94
	move.w	$10(a0),d3	; $011F9A
	subq.w	#6,d3	; $011F9E
	jsr	(ChkFloorEdge_Part2).l	; $011FA0
	cmpi.w	#$C,d1	; $011FA6
	blt.w	loc_0120BA	; $011FAA
	move.b	#$C,$20(a0)	; $011FAE
	bra.w	loc_0120BA	; $011FB4
loc_011FB8:
	bclr	#$0,$2A(a0)	; $011FB8
	move.b	#$6,$20(a0)	; $011FBE
	move.w	$10(a0),d3	; $011FC4
	subq.w	#6,d3	; $011FC8
	jsr	(ChkFloorEdge_Part2).l	; $011FCA
	cmpi.w	#$C,d1	; $011FD0
	blt.w	loc_0120BA	; $011FD4
	move.b	#$C,$20(a0)	; $011FD8
	bra.w	loc_0120BA	; $011FDE
loc_011FE2:
	cmpi.b	#$3,$3B(a0)	; $011FE2
	bne.s	loc_012066	; $011FE8
	btst	#$0,$2A(a0)	; $011FEA
	beq.s	loc_012016	; $011FF0
	move.b	#$6,$20(a0)	; $011FF2
	move.w	$10(a0),d3	; $011FF8
	addq.w	#6,d3	; $011FFC
	jsr	(ChkFloorEdge_Part2).l	; $011FFE
	cmpi.w	#$C,d1	; $012004
	blt.w	loc_0120BA	; $012008
	move.b	#$C,$20(a0)	; $01200C
	bra.w	loc_0120BA	; $012012
loc_012016:
	bset	#$0,$2A(a0)	; $012016
	move.b	#$6,$20(a0)	; $01201C
	move.w	$10(a0),d3	; $012022
	addq.w	#6,d3	; $012026
	jsr	(ChkFloorEdge_Part2).l	; $012028
	cmpi.w	#$C,d1	; $01202E
	blt.w	loc_0120BA	; $012032
	move.b	#$C,$20(a0)	; $012036
	bra.w	loc_0120BA	; $01203C
loc_012040:
	cmpi.b	#$3,$3A(a0)	; $012040
	bne.s	loc_012050	; $012046
loc_012048:
	bclr	#$0,$2A(a0)	; $012048
	bra.s	loc_01205E	; $01204E
loc_012050:
	cmpi.b	#$3,$3B(a0)	; $012050
	bne.s	loc_012066	; $012056
loc_012058:
	bset	#$0,$2A(a0)	; $012058
loc_01205E:
	move.b	#$6,$20(a0)	; $01205E
	bra.s	loc_0120BA	; $012064
loc_012066:
	btst	#$0,(CTRL_1_HELD_LOGICAL).w	; $012066
	beq.s	loc_012090	; $01206C
	move.b	#$7,$20(a0)	; $01206E
	addq.b	#1,$39(a0)	; $012074
	cmpi.b	#$78,$39(a0)	; $012078
	bcs.s	loc_0120C0	; $01207E
	move.b	#$78,$39(a0)	; $012080
	cmpi.w	#$C8,(a5)	; $012086
	beq.s	loc_0120CC	; $01208A
	addq.w	#2,(a5)	; $01208C
	bra.s	loc_0120CC	; $01208E
loc_012090:
	btst	#$1,(CTRL_1_HELD_LOGICAL).w	; $012090
	beq.s	loc_0120BA	; $012096
	move.b	#$8,$20(a0)	; $012098
	addq.b	#1,$39(a0)	; $01209E
	cmpi.b	#$78,$39(a0)	; $0120A2
	bcs.s	loc_0120C0	; $0120A8
	move.b	#$78,$39(a0)	; $0120AA
	cmpi.w	#$8,(a5)	; $0120B0
	beq.s	loc_0120CC	; $0120B4
	subq.w	#2,(a5)	; $0120B6
	bra.s	loc_0120CC	; $0120B8
loc_0120BA:
	move.b	#$0,$39(a0)	; $0120BA
loc_0120C0:
	cmpi.w	#$60,(a5)	; $0120C0
	beq.s	loc_0120CC	; $0120C4
	bcc.s	loc_0120CA	; $0120C6
	addq.w	#4,(a5)	; $0120C8
loc_0120CA:
	subq.w	#2,(a5)	; $0120CA
loc_0120CC:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $0120CC
	beq.w	loc_0120D8	; $0120D0
	move.w	#$C,d5	; $0120D4
loc_0120D8:
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $0120D8
	andi.b	#$C,d0	; $0120DC
	bne.s	loc_012104	; $0120E0
	move.w	$1C(a0),d0	; $0120E2
	beq.s	loc_012104	; $0120E6
	bmi.s	loc_0120F8	; $0120E8
	sub.w	d5,d0	; $0120EA
	bcc.s	loc_0120F2	; $0120EC
	move.w	#$0,d0	; $0120EE
loc_0120F2:
	move.w	d0,$1C(a0)	; $0120F2
	bra.s	loc_012104	; $0120F6
loc_0120F8:
	add.w	d5,d0	; $0120F8
	bcc.s	loc_012100	; $0120FA
	move.w	#$0,d0	; $0120FC
loc_012100:
	move.w	d0,$1C(a0)	; $012100
loc_012104:
	move.b	$26(a0),d0	; $012104
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $012108
	muls.w	$1C(a0),d1	; $01210E
	asr.l	#8,d1	; $012112
	move.w	d1,$18(a0)	; $012114
	muls.w	$1C(a0),d0	; $012118
	asr.l	#8,d0	; $01211C
	move.w	d0,$1A(a0)	; $01211E
loc_012122:
	btst	#$6,$2E(a0)	; $012122
	bne.w	locret_0121AC	; $012128
	move.b	$26(a0),d0	; $01212C
	addi.b	#$40,d0	; $012130
	bmi.s	locret_0121AC	; $012134
	move.b	#$40,d1	; $012136
	tst.w	$1C(a0)	; $01213A
	beq.s	locret_0121AC	; $01213E
	bmi.s	loc_012144	; $012140
	neg.w	d1	; $012142
loc_012144:
	move.b	$26(a0),d0	; $012144
	add.b	d1,d0	; $012148
	move.w	d0,-(a7)	; $01214A
	bsr.w	sub_0106AE	; $01214C
	move.w	(a7)+,d0	; $012150
	tst.w	d1	; $012152
	bpl.s	locret_0121AC	; $012154
	asl.w	#8,d1	; $012156
	addi.b	#$20,d0	; $012158
	andi.b	#$C0,d0	; $01215C
	beq.s	loc_0121A8	; $012160
	cmpi.b	#$40,d0	; $012162
	beq.s	loc_01218E	; $012166
	cmpi.b	#$80,d0	; $012168
	beq.s	loc_012188	; $01216C
	add.w	d1,$18(a0)	; $01216E
	move.w	#$0,$1C(a0)	; $012172
	btst	#$0,$2A(a0)	; $012178
	bne.s	locret_012186	; $01217E
	bset	#$5,$2A(a0)	; $012180
locret_012186:
	rts	; $012186
loc_012188:
	sub.w	d1,$1A(a0)	; $012188
	rts	; $01218C
loc_01218E:
	sub.w	d1,$18(a0)	; $01218E
	move.w	#$0,$1C(a0)	; $012192
	btst	#$0,$2A(a0)	; $012198
	beq.s	locret_012186	; $01219E
	bset	#$5,$2A(a0)	; $0121A0
	rts	; $0121A6
loc_0121A8:
	add.w	d1,$1A(a0)	; $0121A8
locret_0121AC:
	rts	; $0121AC
sub_0121AE:
	move.w	$1C(a0),d0	; $0121AE
	beq.s	loc_0121B6	; $0121B2
	bpl.s	loc_0121E8	; $0121B4
loc_0121B6:
	bset	#$0,$2A(a0)	; $0121B6
	bne.s	loc_0121CA	; $0121BC
	bclr	#$5,$2A(a0)	; $0121BE
	move.b	#$1,$21(a0)	; $0121C4
loc_0121CA:
	sub.w	d5,d0	; $0121CA
	move.w	d6,d1	; $0121CC
	neg.w	d1	; $0121CE
	cmp.w	d1,d0	; $0121D0
	bgt.s	loc_0121DC	; $0121D2
	add.w	d5,d0	; $0121D4
	cmp.w	d1,d0	; $0121D6
	ble.s	loc_0121DC	; $0121D8
	move.w	d1,d0	; $0121DA
loc_0121DC:
	move.w	d0,$1C(a0)	; $0121DC
	move.b	#$0,$20(a0)	; $0121E0
	rts	; $0121E6
loc_0121E8:
	sub.w	d4,d0	; $0121E8
	bcc.s	loc_0121F0	; $0121EA
	move.w	#$FF80,d0	; $0121EC
loc_0121F0:
	move.w	d0,$1C(a0)	; $0121F0
	move.b	$26(a0),d0	; $0121F4
	addi.b	#$20,d0	; $0121F8
	andi.b	#$C0,d0	; $0121FC
	bne.s	locret_012238	; $012200
	cmpi.w	#$400,d0	; $012202
	blt.s	locret_012238	; $012206
	tst.b	$2D(a0)	; $012208
	bmi.s	locret_012238	; $01220C
	move.w	#$36,d0	; $01220E
	jsr	(loc_00160A).l	; $012212
	move.b	#$D,$20(a0)	; $012218
	bclr	#$0,$2A(a0)	; $01221E
	cmpi.b	#$C,$2C(a0)	; $012224
	bcs.s	locret_012238	; $01222A
	move.b	#$6,$5(a6)	; $01222C
	move.b	#$15,$22(a6)	; $012232
locret_012238:
	rts	; $012238
sub_01223A:
	move.w	$1C(a0),d0	; $01223A
	bmi.s	loc_01226E	; $01223E
	bclr	#$0,$2A(a0)	; $012240
	beq.s	loc_012254	; $012246
	bclr	#$5,$2A(a0)	; $012248
	move.b	#$1,$21(a0)	; $01224E
loc_012254:
	add.w	d5,d0	; $012254
	cmp.w	d6,d0	; $012256
	blt.s	loc_012262	; $012258
	sub.w	d5,d0	; $01225A
	cmp.w	d6,d0	; $01225C
	bge.s	loc_012262	; $01225E
	move.w	d6,d0	; $012260
loc_012262:
	move.w	d0,$1C(a0)	; $012262
	move.b	#$0,$20(a0)	; $012266
	rts	; $01226C
loc_01226E:
	add.w	d4,d0	; $01226E
	bcc.s	loc_012276	; $012270
	move.w	#$80,d0	; $012272
loc_012276:
	move.w	d0,$1C(a0)	; $012276
	move.b	$26(a0),d0	; $01227A
	addi.b	#$20,d0	; $01227E
	andi.b	#$C0,d0	; $012282
	bne.s	locret_0122BE	; $012286
	cmpi.w	#$FC00,d0	; $012288
	bgt.s	locret_0122BE	; $01228C
	tst.b	$2D(a0)	; $01228E
	bmi.s	locret_0122BE	; $012292
	move.w	#$36,d0	; $012294
	jsr	(loc_00160A).l	; $012298
	move.b	#$D,$20(a0)	; $01229E
	bset	#$0,$2A(a0)	; $0122A4
	cmpi.b	#$C,$2C(a0)	; $0122AA
	bcs.s	locret_0122BE	; $0122B0
	move.b	#$6,$5(a6)	; $0122B2
	move.b	#$15,$22(a6)	; $0122B8
locret_0122BE:
	rts	; $0122BE
Sonic_RollSpeed:
	move.w	(a4),d6	; $0122C0
	asl.w	#1,d6	; $0122C2
	move.w	$2(a4),d5	; $0122C4
	asr.w	#1,d5	; $0122C8
	move.w	#$20,d4	; $0122CA
	tst.b	$3D(a0)	; $0122CE
	bmi.w	loc_012364	; $0122D2
	tst.b	$2B(a0)	; $0122D6
	bmi.w	loc_012364	; $0122DA
	tst.w	$32(a0)	; $0122DE
	bne.s	loc_0122FC	; $0122E2
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $0122E4
	beq.s	loc_0122F0	; $0122EA
	bsr.w	sub_0123A6	; $0122EC
loc_0122F0:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $0122F0
	beq.s	loc_0122FC	; $0122F6
	bsr.w	sub_0123CA	; $0122F8
loc_0122FC:
	move.w	$1C(a0),d0	; $0122FC
	beq.s	loc_01231E	; $012300
	bmi.s	loc_012312	; $012302
	sub.w	d5,d0	; $012304
	bcc.s	loc_01230C	; $012306
	move.w	#$0,d0	; $012308
loc_01230C:
	move.w	d0,$1C(a0)	; $01230C
	bra.s	loc_01231E	; $012310
loc_012312:
	add.w	d5,d0	; $012312
	bcc.s	loc_01231A	; $012314
	move.w	#$0,d0	; $012316
loc_01231A:
	move.w	d0,$1C(a0)	; $01231A
loc_01231E:
	tst.w	$1C(a0)	; $01231E
	bne.s	loc_012364	; $012322
	tst.b	$3D(a0)	; $012324
	bne.s	loc_012352	; $012328
	bclr	#$2,$2A(a0)	; $01232A
	move.b	$1E(a0),d0	; $012330
	move.b	$44(a0),$1E(a0)	; $012334
	move.b	$45(a0),$1F(a0)	; $01233A
	move.b	#$5,$20(a0)	; $012340
	sub.b	$44(a0),d0	; $012346
	ext.w	d0	; $01234A
	add.w	d0,$14(a0)	; $01234C
	bra.s	loc_012364	; $012350
loc_012352:
	move.w	#$400,$1C(a0)	; $012352
	btst	#$0,$2A(a0)	; $012358
	beq.s	loc_012364	; $01235E
	neg.w	$1C(a0)	; $012360
loc_012364:
	cmpi.w	#$60,(a5)	; $012364
	beq.s	loc_012370	; $012368
	bcc.s	loc_01236E	; $01236A
	addq.w	#4,(a5)	; $01236C
loc_01236E:
	subq.w	#2,(a5)	; $01236E
loc_012370:
	move.b	$26(a0),d0	; $012370
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $012374
	muls.w	$1C(a0),d0	; $01237A
	asr.l	#8,d0	; $01237E
	move.w	d0,$1A(a0)	; $012380
	muls.w	$1C(a0),d1	; $012384
	asr.l	#8,d1	; $012388
	cmpi.w	#$1000,d1	; $01238A
	ble.s	loc_012394	; $01238E
	move.w	#$1000,d1	; $012390
loc_012394:
	cmpi.w	#$F000,d1	; $012394
	bge.s	loc_01239E	; $012398
	move.w	#$F000,d1	; $01239A
loc_01239E:
	move.w	d1,$18(a0)	; $01239E
	bra.w	loc_012122	; $0123A2
sub_0123A6:
	move.w	$1C(a0),d0	; $0123A6
	beq.s	loc_0123AE	; $0123AA
	bpl.s	loc_0123BC	; $0123AC
loc_0123AE:
	bset	#$0,$2A(a0)	; $0123AE
	move.b	#$2,$20(a0)	; $0123B4
	rts	; $0123BA
loc_0123BC:
	sub.w	d4,d0	; $0123BC
	bcc.s	loc_0123C4	; $0123BE
	move.w	#$FF80,d0	; $0123C0
loc_0123C4:
	move.w	d0,$1C(a0)	; $0123C4
	rts	; $0123C8
sub_0123CA:
	move.w	$1C(a0),d0	; $0123CA
	bmi.s	loc_0123DE	; $0123CE
	bclr	#$0,$2A(a0)	; $0123D0
	move.b	#$2,$20(a0)	; $0123D6
	rts	; $0123DC
loc_0123DE:
	add.w	d4,d0	; $0123DE
	bcc.s	loc_0123E6	; $0123E0
	move.w	#$80,d0	; $0123E2
loc_0123E6:
	move.w	d0,$1C(a0)	; $0123E6
	rts	; $0123EA
Sonic_ChgJumpDir:
	move.w	(a4),d6	; $0123EC
	move.w	$2(a4),d5	; $0123EE
	asl.w	#1,d5	; $0123F2
	btst	#$4,$2A(a0)	; $0123F4
	bne.s	Sonic_Jump_ResetScr	; $0123FA
	move.w	$18(a0),d0	; $0123FC
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $012400
	beq.s	loc_012420	; $012406
	bset	#$0,$2A(a0)	; $012408
	sub.w	d5,d0	; $01240E
	move.w	d6,d1	; $012410
	neg.w	d1	; $012412
	cmp.w	d1,d0	; $012414
	bgt.s	loc_012420	; $012416
	add.w	d5,d0	; $012418
	cmp.w	d1,d0	; $01241A
	ble.s	loc_012420	; $01241C
	move.w	d1,d0	; $01241E
loc_012420:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $012420
	beq.s	loc_01243C	; $012426
	bclr	#$0,$2A(a0)	; $012428
	add.w	d5,d0	; $01242E
	cmp.w	d6,d0	; $012430
	blt.s	loc_01243C	; $012432
	sub.w	d5,d0	; $012434
	cmp.w	d6,d0	; $012436
	bge.s	loc_01243C	; $012438
	move.w	d6,d0	; $01243A
loc_01243C:
	move.w	d0,$18(a0)	; $01243C
Sonic_Jump_ResetScr:
	cmpi.w	#$60,(a5)	; $012440
	beq.s	Sonic_JumpPeakDecelerate	; $012444
	bcc.s	loc_01244A	; $012446
	addq.w	#4,(a5)	; $012448
loc_01244A:
	subq.w	#2,(a5)	; $01244A
Sonic_JumpPeakDecelerate:
	cmpi.w	#$FC00,$1A(a0)	; $01244C
	bcs.s	locret_01247A	; $012452
	move.w	$18(a0),d0	; $012454
	move.w	d0,d1	; $012458
	asr.w	#5,d1	; $01245A
	beq.s	locret_01247A	; $01245C
	bmi.s	Sonic_JumpPeakDecelerateLeft	; $01245E
	sub.w	d1,d0	; $012460
	bcc.s	loc_012468	; $012462
	move.w	#$0,d0	; $012464
loc_012468:
	move.w	d0,$18(a0)	; $012468
	rts	; $01246C
Sonic_JumpPeakDecelerateLeft:
	sub.w	d1,d0	; $01246E
	bcs.s	loc_012476	; $012470
	move.w	#$0,d0	; $012472
loc_012476:
	move.w	d0,$18(a0)	; $012476
locret_01247A:
	rts	; $01247A
Player_LevelBound:
	move.l	$10(a0),d1	; $01247C
	move.w	$18(a0),d0	; $012480
	ext.l	d0	; $012484
	asl.l	#8,d0	; $012486
	add.l	d0,d1	; $012488
	swap	d1	; $01248A
	move.w	(CAMERA_MIN_X_POS).w,d0	; $01248C
	addi.w	#$10,d0	; $012490
	cmp.w	d1,d0	; $012494
	bhi.s	Player_Boundary_Sides	; $012496
	move.w	(CAMERA_MAX_X_POS).w,d0	; $012498
	addi.w	#$128,d0	; $01249C
	cmp.w	d1,d0	; $0124A0
	bls.s	Player_Boundary_Sides	; $0124A2
Player_Boundary_CheckBottom:
	tst.b	(DISABLE_DEATH_PLANE).w	; $0124A4
	bne.s	locret_0124B8	; $0124A8
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $0124AA
	addi.w	#$E0,d0	; $0124AE
	cmp.w	$14(a0),d0	; $0124B2
	blt.s	Player_Boundary_Bottom	; $0124B6
locret_0124B8:
	rts	; $0124B8
Player_Boundary_Bottom:
	jmp	(Kill_Character).l	; $0124BA
Player_Boundary_Sides:
	move.w	d0,$10(a0)	; $0124C0
	move.w	#$0,$12(a0)	; $0124C4
	move.w	#$0,$18(a0)	; $0124CA
	move.w	#$0,$1C(a0)	; $0124D0
	bra.s	Player_Boundary_CheckBottom	; $0124D6
Sonic_Roll:
	tst.b	$2B(a0)	; $0124D8
	bmi.s	locret_0124FE	; $0124DC
	move.w	$1C(a0),d0	; $0124DE
	bpl.s	loc_0124E6	; $0124E2
	neg.w	d0	; $0124E4
loc_0124E6:
	cmpi.w	#$80,d0	; $0124E6
	bcs.s	locret_0124FE	; $0124EA
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $0124EC
	andi.b	#$C,d0	; $0124F0
	bne.s	locret_0124FE	; $0124F4
	btst	#$1,(CTRL_1_HELD_LOGICAL).w	; $0124F6
	bne.s	Player_ChkRoll	; $0124FC
locret_0124FE:
	rts	; $0124FE
Player_ChkRoll:
	btst	#$2,$2A(a0)	; $012500
	beq.s	Player_DoRoll	; $012506
	rts	; $012508
Player_DoRoll:
	bset	#$2,$2A(a0)	; $01250A
	move.b	#$E,$1E(a0)	; $012510
	move.b	#$7,$1F(a0)	; $012516
	move.b	#$2,$20(a0)	; $01251C
	addq.w	#5,$14(a0)	; $012522
	move.w	#$3C,d0	; $012526
	jsr	(loc_00160A).l	; $01252A
	tst.w	$1C(a0)	; $012530
	bne.s	locret_01253C	; $012534
	move.w	#$200,$1C(a0)	; $012536
locret_01253C:
	rts	; $01253C
Sonic_Jump:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $01253E
	andi.b	#$70,d0	; $012542
	beq.w	locret_0125FE	; $012546
	moveq	#$0,d0	; $01254A
	move.b	$26(a0),d0	; $01254C
	addi.b	#$80,d0	; $012550
	movem.l	a4/a5/a6,-(a7)	; $012554
	bsr.w	CalcRoomOverHead	; $012558
	movem.l	(a7)+,a4/a5/a6	; $01255C
	cmpi.w	#$6,d1	; $012560
	blt.w	locret_0125FE	; $012564
	move.w	#$680,d2	; $012568
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01256C
	beq.s	loc_012576	; $012570
	move.w	#$800,d2	; $012572
loc_012576:
	btst	#$6,$2A(a0)	; $012576
	beq.s	loc_012582	; $01257C
	move.w	#$380,d2	; $01257E
loc_012582:
	moveq	#$0,d0	; $012582
	move.b	$26(a0),d0	; $012584
	subi.b	#$40,d0	; $012588
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $01258C
	muls.w	d2,d1	; $012592
	asr.l	#8,d1	; $012594
	add.w	d1,$18(a0)	; $012596
	muls.w	d2,d0	; $01259A
	asr.l	#8,d0	; $01259C
	add.w	d0,$1A(a0)	; $01259E
	bset	#$1,$2A(a0)	; $0125A2
	bclr	#$5,$2A(a0)	; $0125A8
	addq.l	#4,a7	; $0125AE
	move.b	#$1,$40(a0)	; $0125B0
	clr.b	$3C(a0)	; $0125B6
	move.w	#$62,d0	; $0125BA
	jsr	(loc_00160A).l	; $0125BE
	move.b	$44(a0),$1E(a0)	; $0125C4
	move.b	$45(a0),$1F(a0)	; $0125CA
	btst	#$2,$2A(a0)	; $0125D0
	bne.s	Sonic_RollJump	; $0125D6
	move.b	#$E,$1E(a0)	; $0125D8
	move.b	#$7,$1F(a0)	; $0125DE
	move.b	#$2,$20(a0)	; $0125E4
	bset	#$2,$2A(a0)	; $0125EA
	move.b	$1E(a0),d0	; $0125F0
	sub.b	$44(a0),d0	; $0125F4
	ext.w	d0	; $0125F8
	sub.w	d0,$14(a0)	; $0125FA
locret_0125FE:
	rts	; $0125FE
Sonic_RollJump:
	bset	#$4,$2A(a0)	; $012600
	rts	; $012606
Sonic_JumpHeight:
	tst.b	$40(a0)	; $012608
	beq.s	Sonic_UpVelCap	; $01260C
	move.w	#$FC00,d1	; $01260E
	btst	#$6,$2A(a0)	; $012612
	beq.s	loc_01261E	; $012618
	move.w	#$FE00,d1	; $01261A
loc_01261E:
	cmp.w	$1A(a0),d1	; $01261E
	ble.w	Sonic_ShieldMoves	; $012622
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $012626
	andi.b	#$70,d0	; $01262A
	bne.s	locret_012634	; $01262E
	move.w	d1,$1A(a0)	; $012630
locret_012634:
	rts	; $012634
Sonic_UpVelCap:
	tst.b	$3D(a0)	; $012636
	bne.s	locret_01264A	; $01263A
	cmpi.w	#$F040,$1A(a0)	; $01263C
	bge.s	locret_01264A	; $012642
	move.w	#$F040,$1A(a0)	; $012644
locret_01264A:
	rts	; $01264A
Sonic_ShieldMoves:
	tst.b	$2F(a0)	; $01264C
	bne.w	locret_01274E	; $012650
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $012654
	andi.b	#$70,d0	; $012658
	beq.w	locret_01274E	; $01265C
	bclr	#$4,$2A(a0)	; $012660
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $012666
	beq.s	Sonic_FireShield	; $01266A
	move.b	#$1,$2F(a0)	; $01266C
	rts	; $012672
Sonic_FireShield:
	btst	#$1,$2B(a0)	; $012674
	bne.w	locret_01274E	; $01267A
	btst	#$4,$2B(a0)	; $01267E
	beq.s	Sonic_LightningShield	; $012684
	move.b	#$1,($FFFFCD08).w	; $012686
	move.b	#$1,$2F(a0)	; $01268C
	move.w	#$800,d0	; $012692
	btst	#$0,$2A(a0)	; $012696
	beq.s	loc_0126A0	; $01269C
	neg.w	d0	; $01269E
loc_0126A0:
	move.w	d0,$18(a0)	; $0126A0
	move.w	d0,$1C(a0)	; $0126A4
	move.w	#$0,$1A(a0)	; $0126A8
	move.w	#$2000,(H_SCROLL_FRAME_OFFSET).w	; $0126AE
	bsr.w	Reset_Player_Position_Array	; $0126B4
	move.w	#$43,d0	; $0126B8
	jmp	(loc_00160A).l	; $0126BC
Sonic_LightningShield:
	btst	#$5,$2B(a0)	; $0126C2
	beq.s	Sonic_BubbleShield	; $0126C8
	move.b	#$1,($FFFFCD08).w	; $0126CA
	move.b	#$1,$2F(a0)	; $0126D0
	move.w	#$FA80,$1A(a0)	; $0126D6
	clr.b	$40(a0)	; $0126DC
	move.w	#$45,d0	; $0126E0
	jmp	(loc_00160A).l	; $0126E4
Sonic_BubbleShield:
	btst	#$6,$2B(a0)	; $0126EA
	beq.s	Sonic_CheckTransform	; $0126F0
	move.b	#$1,($FFFFCD08).w	; $0126F2
	move.b	#$1,$2F(a0)	; $0126F8
	move.w	#$0,$18(a0)	; $0126FE
	move.w	#$0,$1C(a0)	; $012704
	move.w	#$800,$1A(a0)	; $01270A
	move.w	#$44,d0	; $012710
	jmp	(loc_00160A).l	; $012714
Sonic_CheckTransform:
	cmpi.w	#$7,(CHAOS_EMERALD_COUNT).w	; $01271A
	bcs.s	Sonic_InstaShield	; $012720
	cmpi.w	#$32,(RING_COUNT).w	; $012722
	bcs.s	Sonic_InstaShield	; $012728
	tst.b	(UPDATE_HUD_TIMER).w	; $01272A
	bne.s	Sonic_Transform	; $01272E
Sonic_InstaShield:
	btst	#$0,$2B(a0)	; $012730
	bne.s	locret_01274E	; $012736
	move.b	#$1,($FFFFCD08).w	; $012738
	move.b	#$1,$2F(a0)	; $01273E
	move.w	#$42,d0	; $012744
	jmp	(loc_00160A).l	; $012748
locret_01274E:
	rts	; $01274E
Sonic_Transform:
	move.b	#$1,(SUPER_PALETTE_STATUS).w	; $012750
	move.b	#$F,(PALETTE_TIMER).w	; $012756
	move.b	#$1,(SUPER_SONIC_KNUX_FLAG).w	; $01275C
	move.w	#$3C,(SUPER_FRAME_COUNT).w	; $012762
	move.l	#$341194,$C(a0)	; $012768
	move.b	#$81,$2E(a0)	; $012770
	move.b	#$1F,$20(a0)	; $012776
	move.l	#$1922C,(TAILS_TAILS_2P).w	; $01277C
	move.w	#$A00,(a4)	; $012784
	move.w	#$30,$2(a4)	; $012788
	move.w	#$100,$4(a4)	; $01278E
	move.b	#$0,$35(a0)	; $012794
	bset	#$1,$2B(a0)	; $01279A
	move.w	#$FF9F,d0	; $0127A0
	jsr	(loc_00160A).l	; $0127A4
	move.w	#$2C,d0	; $0127AA
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $0127AE
Sonic_Super:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $0127B4
	beq.w	locret_012854	; $0127B8
	tst.b	(UPDATE_HUD_TIMER).w	; $0127BC
	beq.s	loc_012800	; $0127C0
	subq.w	#1,(SUPER_FRAME_COUNT).w	; $0127C2
	bpl.w	locret_012854	; $0127C6
	move.w	#$3C,(SUPER_FRAME_COUNT).w	; $0127CA
	tst.w	(RING_COUNT).w	; $0127D0
	beq.s	loc_012800	; $0127D4
	ori.b	#$1,(UPDATE_HUD_RING_COUNT).w	; $0127D6
	cmpi.w	#$1,(RING_COUNT).w	; $0127DC
	beq.s	loc_0127F4	; $0127E2
	cmpi.w	#$A,(RING_COUNT).w	; $0127E4
	beq.s	loc_0127F4	; $0127EA
	cmpi.w	#$64,(RING_COUNT).w	; $0127EC
	bne.s	loc_0127FA	; $0127F2
loc_0127F4:
	ori.b	#$80,(UPDATE_HUD_RING_COUNT).w	; $0127F4
loc_0127FA:
	subq.w	#1,(RING_COUNT).w	; $0127FA
	bne.s	locret_012854	; $0127FE
loc_012800:
	move.b	#$2,(SUPER_PALETTE_STATUS).w	; $012800
	move.w	#$1E,(PALETTE_FRAME).w	; $012806
	move.b	#$0,(SUPER_SONIC_KNUX_FLAG).w	; $01280C
	move.b	#$FF,(PLAYER_PREV_FRAME).w	; $012812
	move.l	#$340FE0,$C(a0)	; $012818
	move.b	#$1,$21(a0)	; $012820
	move.b	#$1,$35(a0)	; $012826
	move.w	#$600,(a4)	; $01282C
	move.w	#$C,$2(a4)	; $012830
	move.w	#$80,$4(a4)	; $012836
	btst	#$6,$2A(a0)	; $01283C
	beq.s	locret_012854	; $012842
	move.w	#$300,(a4)	; $012844
	move.w	#$6,$2(a4)	; $012848
	move.w	#$40,$4(a4)	; $01284E
locret_012854:
	rts	; $012854
Sonic_Spindash:
	tst.b	$3D(a0)	; $012856
	bne.s	loc_0128CA	; $01285A
	cmpi.b	#$8,$20(a0)	; $01285C
	bne.s	locret_0128C8	; $012862
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $012864
	andi.b	#$70,d0	; $012868
	beq.w	locret_0128C8	; $01286C
	move.b	#$9,$20(a0)	; $012870
	move.w	#$FFAB,d0	; $012876
	jsr	(loc_00160A).l	; $01287A
	addq.l	#4,a7	; $012880
	move.b	#$1,$3D(a0)	; $012882
	move.w	#$0,$3E(a0)	; $012888
	cmpi.b	#$C,$2C(a0)	; $01288E
	bcs.s	loc_01289C	; $012894
	move.b	#$2,$20(a6)	; $012896
loc_01289C:
	bsr.w	Player_LevelBound	; $01289C
	bsr.w	Player_AnglePos	; $0128A0
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $0128A4
	beq.s	locret_0128C8	; $0128A8
	bsr.w	sub_0108D0	; $0128AA
	tst.w	d1	; $0128AE
	bmi.w	Kill_Character	; $0128B0
	movem.l	a4/a5/a6,-(a7)	; $0128B4
	bsr.w	CheckLeftWallDist	; $0128B8
	movem.l	(a7)+,a4/a5/a6	; $0128BC
	tst.w	d1	; $0128C0
	bpl.s	locret_0128C8	; $0128C2
	sub.w	d1,$10(a0)	; $0128C4
locret_0128C8:
	rts	; $0128C8
loc_0128CA:
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $0128CA
	btst	#$1,d0	; $0128CE
	bne.w	loc_012976	; $0128D2
	move.b	#$E,$1E(a0)	; $0128D6
	move.b	#$7,$1F(a0)	; $0128DC
	move.b	#$2,$20(a0)	; $0128E2
	addq.w	#5,$14(a0)	; $0128E8
	move.b	#$0,$3D(a0)	; $0128EC
	moveq	#$0,d0	; $0128F2
	move.b	$3E(a0),d0	; $0128F4
	add.w	d0,d0	; $0128F8
	move.w	word_012952(pc,d0.w),$1C(a0)	; $0128FA
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $012900
	beq.s	loc_01290C	; $012904
	move.w	word_012964(pc,d0.w),$1C(a0)	; $012906
loc_01290C:
	move.w	$1C(a0),d0	; $01290C
	subi.w	#$800,d0	; $012910
	add.w	d0,d0	; $012914
	andi.w	#$1F00,d0	; $012916
	neg.w	d0	; $01291A
	addi.w	#$2000,d0	; $01291C
	lea	(H_SCROLL_FRAME_OFFSET).w,a1	; $012920
	cmpa.w	#$B000,a0	; $012924
	beq.s	loc_01292E	; $012928
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a1	; $01292A
loc_01292E:
	move.w	d0,(a1)	; $01292E
	btst	#$0,$2A(a0)	; $012930
	beq.s	loc_01293C	; $012936
	neg.w	$1C(a0)	; $012938
loc_01293C:
	bset	#$2,$2A(a0)	; $01293C
	move.b	#$0,$20(a6)	; $012942
	moveq	#-$4A,d0	; $012948
	jsr	(loc_00160A).l	; $01294A
	bra.s	loc_0129BE	; $012950
word_012952:
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $012952 data
	dc.b $0C,$00	; $012962 data
word_012964:
	dc.b $0B,$00,$0B,$80,$0C,$00,$0C,$80,$0D,$00,$0D,$80,$0E,$00,$0E,$80	; $012964 data
	dc.b $0F,$00	; $012974 data
loc_012976:
	tst.w	$3E(a0)	; $012976
	beq.s	loc_01298E	; $01297A
	move.w	$3E(a0),d0	; $01297C
	lsr.w	#5,d0	; $012980
	sub.w	d0,$3E(a0)	; $012982
	bcc.s	loc_01298E	; $012986
	move.w	#$0,$3E(a0)	; $012988
loc_01298E:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $01298E
	andi.b	#$70,d0	; $012992
	beq.w	loc_0129BE	; $012996
	move.w	#$900,$20(a0)	; $01299A
	move.w	#$FFAB,d0	; $0129A0
	jsr	(loc_00160A).l	; $0129A4
	addi.w	#$200,$3E(a0)	; $0129AA
	cmpi.w	#$800,$3E(a0)	; $0129B0
	bcs.s	loc_0129BE	; $0129B6
	move.w	#$800,$3E(a0)	; $0129B8
loc_0129BE:
	addq.l	#4,a7	; $0129BE
	cmpi.w	#$60,(a5)	; $0129C0
	beq.s	loc_0129CC	; $0129C4
	bcc.s	loc_0129CA	; $0129C6
	addq.w	#4,(a5)	; $0129C8
loc_0129CA:
	subq.w	#2,(a5)	; $0129CA
loc_0129CC:
	bsr.w	Player_LevelBound	; $0129CC
	bsr.w	Player_AnglePos	; $0129D0
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $0129D4
	beq.s	locret_0129F8	; $0129D8
	bsr.w	sub_0108D0	; $0129DA
	tst.w	d1	; $0129DE
	bmi.w	Kill_Character	; $0129E0
	movem.l	a4/a5/a6,-(a7)	; $0129E4
	bsr.w	CheckLeftWallDist	; $0129E8
	movem.l	(a7)+,a4/a5/a6	; $0129EC
	tst.w	d1	; $0129F0
	bpl.s	locret_0129F8	; $0129F2
	sub.w	d1,$10(a0)	; $0129F4
locret_0129F8:
	rts	; $0129F8
Player_SlopeResist:
	move.b	$26(a0),d0	; $0129FA
	addi.b	#$60,d0	; $0129FE
	cmpi.b	#$C0,d0	; $012A02
	bcc.s	locret_012A2E	; $012A06
	move.b	$26(a0),d0	; $012A08
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $012A0C
	muls.w	#$20,d0	; $012A12
	asr.l	#8,d0	; $012A16
	tst.w	$1C(a0)	; $012A18
	beq.s	loc_012A30	; $012A1C
	bmi.s	loc_012A2A	; $012A1E
	tst.w	d0	; $012A20
	beq.s	locret_012A28	; $012A22
	add.w	d0,$1C(a0)	; $012A24
locret_012A28:
	rts	; $012A28
loc_012A2A:
	add.w	d0,$1C(a0)	; $012A2A
locret_012A2E:
	rts	; $012A2E
loc_012A30:
	move.w	d0,d1	; $012A30
	bpl.s	loc_012A36	; $012A32
	neg.w	d1	; $012A34
loc_012A36:
	cmpi.w	#$D,d1	; $012A36
	bcs.s	locret_012A2E	; $012A3A
	add.w	d0,$1C(a0)	; $012A3C
	rts	; $012A40
Player_RollRepel:
	move.b	$26(a0),d0	; $012A42
	addi.b	#$60,d0	; $012A46
	cmpi.b	#$C0,d0	; $012A4A
	bcc.s	locret_012A7C	; $012A4E
	move.b	$26(a0),d0	; $012A50
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $012A54
	muls.w	#$50,d0	; $012A5A
	asr.l	#8,d0	; $012A5E
	tst.w	$1C(a0)	; $012A60
	bmi.s	loc_012A72	; $012A64
	tst.w	d0	; $012A66
	bpl.s	loc_012A6C	; $012A68
	asr.l	#2,d0	; $012A6A
loc_012A6C:
	add.w	d0,$1C(a0)	; $012A6C
	rts	; $012A70
loc_012A72:
	tst.w	d0	; $012A72
	bmi.s	loc_012A78	; $012A74
	asr.l	#2,d0	; $012A76
loc_012A78:
	add.w	d0,$1C(a0)	; $012A78
locret_012A7C:
	rts	; $012A7C
Player_SlopeRepel:
	nop	; $012A7E
	tst.b	$3C(a0)	; $012A80
	bne.s	locret_012AC2	; $012A84
	tst.w	$32(a0)	; $012A86
	bne.s	loc_012ADA	; $012A8A
	move.b	$26(a0),d0	; $012A8C
	addi.b	#$18,d0	; $012A90
	cmpi.b	#$30,d0	; $012A94
	bcs.s	locret_012AC2	; $012A98
	move.w	$1C(a0),d0	; $012A9A
	bpl.s	loc_012AA2	; $012A9E
	neg.w	d0	; $012AA0
loc_012AA2:
	cmpi.w	#$280,d0	; $012AA2
	bcc.s	locret_012AC2	; $012AA6
	move.w	#$1E,$32(a0)	; $012AA8
	move.b	$26(a0),d0	; $012AAE
	addi.b	#$30,d0	; $012AB2
	cmpi.b	#$60,d0	; $012AB6
	bcs.s	loc_012AC4	; $012ABA
	bset	#$1,$2A(a0)	; $012ABC
locret_012AC2:
	rts	; $012AC2
loc_012AC4:
	cmpi.b	#$30,d0	; $012AC4
	bcs.s	loc_012AD2	; $012AC8
	addi.w	#$80,$1C(a0)	; $012ACA
	rts	; $012AD0
loc_012AD2:
	subi.w	#$80,$1C(a0)	; $012AD2
	rts	; $012AD8
loc_012ADA:
	subq.w	#1,$32(a0)	; $012ADA
	rts	; $012ADE
Player_JumpAngle:
	move.b	$26(a0),d0	; $012AE0
	beq.s	Player_JumpFlip	; $012AE4
	bpl.s	loc_012AF0	; $012AE6
	addq.b	#2,d0	; $012AE8
	bcc.s	loc_012AEE	; $012AEA
	moveq	#$0,d0	; $012AEC
loc_012AEE:
	bra.s	Player_JumpAngleSet	; $012AEE
loc_012AF0:
	subq.b	#2,d0	; $012AF0
	bcc.s	Player_JumpAngleSet	; $012AF2
	moveq	#$0,d0	; $012AF4
Player_JumpAngleSet:
	move.b	d0,$26(a0)	; $012AF6
Player_JumpFlip:
	move.b	$27(a0),d0	; $012AFA
	beq.s	locret_012B3E	; $012AFE
	tst.w	$1C(a0)	; $012B00
	bmi.s	Player_JumpLeftFlip	; $012B04
Player_JumpRightFlip:
	move.b	$31(a0),d1	; $012B06
	add.b	d1,d0	; $012B0A
	bcc.s	loc_012B1C	; $012B0C
	subq.b	#1,$30(a0)	; $012B0E
	bcc.s	loc_012B1C	; $012B12
	move.b	#$0,$30(a0)	; $012B14
	moveq	#$0,d0	; $012B1A
loc_012B1C:
	bra.s	Player_JumpFlipSet	; $012B1C
Player_JumpLeftFlip:
	tst.b	$2D(a0)	; $012B1E
	bmi.s	Player_JumpRightFlip	; $012B22
	move.b	$31(a0),d1	; $012B24
	sub.b	d1,d0	; $012B28
	bcc.s	Player_JumpFlipSet	; $012B2A
	subq.b	#1,$30(a0)	; $012B2C
	bcc.s	Player_JumpFlipSet	; $012B30
	move.b	#$0,$30(a0)	; $012B32
	moveq	#$0,d0	; $012B38
Player_JumpFlipSet:
	move.b	d0,$27(a0)	; $012B3A
locret_012B3E:
	rts	; $012B3E
Sonic_DoLevelCollision:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $012B40
	cmpi.b	#$C,$46(a0)	; $012B46
	beq.s	loc_012B54	; $012B4C
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $012B4E
loc_012B54:
	move.b	$47(a0),d5	; $012B54
	move.w	$18(a0),d1	; $012B58
	move.w	$1A(a0),d2	; $012B5C
	jsr	(loc_00226C).l	; $012B60
	subi.b	#$20,d0	; $012B66
	andi.b	#$C0,d0	; $012B6A
	cmpi.b	#$40,d0	; $012B6E
	beq.w	Player_HitLeftWall	; $012B72
	cmpi.b	#$80,d0	; $012B76
	beq.w	Player_HitCeilingAndWalls	; $012B7A
	cmpi.b	#$C0,d0	; $012B7E
	beq.w	loc_012CFA	; $012B82
	bsr.w	CheckLeftWallDist	; $012B86
	tst.w	d1	; $012B8A
	bpl.s	loc_012B98	; $012B8C
	sub.w	d1,$10(a0)	; $012B8E
	move.w	#$0,$18(a0)	; $012B92
loc_012B98:
	bsr.w	CheckRightWallDist	; $012B98
	tst.w	d1	; $012B9C
	bpl.s	loc_012BAA	; $012B9E
	add.w	d1,$10(a0)	; $012BA0
	move.w	#$0,$18(a0)	; $012BA4
loc_012BAA:
	bsr.w	Sonic_CheckFloor	; $012BAA
	tst.w	d1	; $012BAE
	bpl.s	locret_012C20	; $012BB0
	move.b	$1A(a0),d2	; $012BB2
	addq.b	#8,d2	; $012BB6
	neg.b	d2	; $012BB8
	cmp.b	d2,d1	; $012BBA
	bge.s	loc_012BC2	; $012BBC
	cmp.b	d2,d0	; $012BBE
	blt.s	locret_012C20	; $012BC0
loc_012BC2:
	add.w	d1,$14(a0)	; $012BC2
	move.b	d3,$26(a0)	; $012BC6
	move.b	d3,d0	; $012BCA
	addi.b	#$20,d0	; $012BCC
	andi.b	#$40,d0	; $012BD0
	bne.s	loc_012BFA	; $012BD4
	move.b	d3,d0	; $012BD6
	addi.b	#$10,d0	; $012BD8
	andi.b	#$20,d0	; $012BDC
	beq.s	loc_012BE8	; $012BE0
	asr.w	$1A(a0)	; $012BE2
	bra.s	loc_012C0E	; $012BE6
loc_012BE8:
	move.w	#$0,$1A(a0)	; $012BE8
	move.w	$18(a0),$1C(a0)	; $012BEE
	bsr.w	Player_TouchFloor_Check_Spindash	; $012BF4
	rts	; $012BF8
loc_012BFA:
	move.w	#$0,$18(a0)	; $012BFA
	cmpi.w	#$FC0,$1A(a0)	; $012C00
	ble.s	loc_012C0E	; $012C06
	move.w	#$FC0,$1A(a0)	; $012C08
loc_012C0E:
	bsr.w	Player_TouchFloor_Check_Spindash	; $012C0E
	move.w	$1A(a0),$1C(a0)	; $012C12
	tst.b	d3	; $012C18
	bpl.s	locret_012C20	; $012C1A
	neg.w	$1C(a0)	; $012C1C
locret_012C20:
	rts	; $012C20
Player_HitLeftWall:
	bsr.w	CheckLeftWallDist	; $012C22
	tst.w	d1	; $012C26
	bpl.s	Player_HitCeiling	; $012C28
	sub.w	d1,$10(a0)	; $012C2A
	move.w	#$0,$18(a0)	; $012C2E
	move.w	$1A(a0),$1C(a0)	; $012C34
Player_HitCeiling:
	bsr.w	Sonic_CheckCeiling	; $012C3A
	tst.w	d1	; $012C3E
	bpl.s	loc_012C70	; $012C40
	neg.w	d1	; $012C42
	cmpi.w	#$14,d1	; $012C44
	bcc.s	loc_012C5C	; $012C48
	add.w	d1,$14(a0)	; $012C4A
	tst.w	$1A(a0)	; $012C4E
	bpl.s	locret_012C5A	; $012C52
	move.w	#$0,$1A(a0)	; $012C54
locret_012C5A:
	rts	; $012C5A
loc_012C5C:
	bsr.w	CheckRightWallDist	; $012C5C
	tst.w	d1	; $012C60
	bpl.s	locret_012C6E	; $012C62
	add.w	d1,$10(a0)	; $012C64
	move.w	#$0,$18(a0)	; $012C68
locret_012C6E:
	rts	; $012C6E
loc_012C70:
	tst.b	(WINDTUNNEL_FLAG).w	; $012C70
	bne.s	loc_012C7C	; $012C74
	tst.w	$1A(a0)	; $012C76
	bmi.s	locret_012C9C	; $012C7A
loc_012C7C:
	bsr.w	Sonic_CheckFloor	; $012C7C
	tst.w	d1	; $012C80
	bpl.s	locret_012C9C	; $012C82
	add.w	d1,$14(a0)	; $012C84
	move.b	d3,$26(a0)	; $012C88
	move.w	#$0,$1A(a0)	; $012C8C
	move.w	$18(a0),$1C(a0)	; $012C92
	bsr.w	Player_TouchFloor_Check_Spindash	; $012C98
locret_012C9C:
	rts	; $012C9C
Player_HitCeilingAndWalls:
	bsr.w	CheckLeftWallDist	; $012C9E
	tst.w	d1	; $012CA2
	bpl.s	loc_012CB0	; $012CA4
	sub.w	d1,$10(a0)	; $012CA6
	move.w	#$0,$18(a0)	; $012CAA
loc_012CB0:
	bsr.w	CheckRightWallDist	; $012CB0
	tst.w	d1	; $012CB4
	bpl.s	loc_012CC2	; $012CB6
	add.w	d1,$10(a0)	; $012CB8
	move.w	#$0,$18(a0)	; $012CBC
loc_012CC2:
	bsr.w	Sonic_CheckCeiling	; $012CC2
	tst.w	d1	; $012CC6
	bpl.s	locret_012CF8	; $012CC8
	sub.w	d1,$14(a0)	; $012CCA
	move.b	d3,d0	; $012CCE
	addi.b	#$20,d0	; $012CD0
	andi.b	#$40,d0	; $012CD4
	bne.s	loc_012CE2	; $012CD8
	move.w	#$0,$1A(a0)	; $012CDA
	rts	; $012CE0
loc_012CE2:
	move.b	d3,$26(a0)	; $012CE2
	bsr.w	Player_TouchFloor_Check_Spindash	; $012CE6
	move.w	$1A(a0),$1C(a0)	; $012CEA
	tst.b	d3	; $012CF0
	bpl.s	locret_012CF8	; $012CF2
	neg.w	$1C(a0)	; $012CF4
locret_012CF8:
	rts	; $012CF8
loc_012CFA:
	bsr.w	CheckRightWallDist	; $012CFA
	tst.w	d1	; $012CFE
	bpl.s	loc_012D12	; $012D00
	add.w	d1,$10(a0)	; $012D02
	move.w	#$0,$18(a0)	; $012D06
	move.w	$1A(a0),$1C(a0)	; $012D0C
loc_012D12:
	bsr.w	Sonic_CheckCeiling	; $012D12
	tst.w	d1	; $012D16
	bpl.s	loc_012D2C	; $012D18
	sub.w	d1,$14(a0)	; $012D1A
	tst.w	$1A(a0)	; $012D1E
	bpl.s	locret_012D2A	; $012D22
	move.w	#$0,$1A(a0)	; $012D24
locret_012D2A:
	rts	; $012D2A
loc_012D2C:
	tst.b	(WINDTUNNEL_FLAG).w	; $012D2C
	bne.s	loc_012D38	; $012D30
	tst.w	$1A(a0)	; $012D32
	bmi.s	locret_012D58	; $012D36
loc_012D38:
	bsr.w	Sonic_CheckFloor	; $012D38
	tst.w	d1	; $012D3C
	bpl.s	locret_012D58	; $012D3E
	add.w	d1,$14(a0)	; $012D40
	move.b	d3,$26(a0)	; $012D44
	move.w	#$0,$1A(a0)	; $012D48
	move.w	$18(a0),$1C(a0)	; $012D4E
	bsr.w	Player_TouchFloor_Check_Spindash	; $012D54
locret_012D58:
	rts	; $012D58
Player_TouchFloor_Check_Spindash:
	tst.b	$3D(a0)	; $012D5A
	bne.s	loc_012D9E	; $012D5E
	move.b	#$0,$20(a0)	; $012D60
Player_TouchFloor:
	cmpi.l	#Obj_Tails,(a0)	; $012D66
	beq.w	Tails_TouchFloor	; $012D6C
	move.b	$1E(a0),d0	; $012D70
	move.b	$44(a0),$1E(a0)	; $012D74
	move.b	$45(a0),$1F(a0)	; $012D7A
	btst	#$2,$2A(a0)	; $012D80
	beq.s	loc_012D9E	; $012D86
	bclr	#$2,$2A(a0)	; $012D88
	move.b	#$0,$20(a0)	; $012D8E
	sub.b	$44(a0),d0	; $012D94
	ext.w	d0	; $012D98
	add.w	d0,$14(a0)	; $012D9A
loc_012D9E:
	bclr	#$1,$2A(a0)	; $012D9E
	bclr	#$5,$2A(a0)	; $012DA4
	bclr	#$4,$2A(a0)	; $012DAA
	move.b	#$0,$40(a0)	; $012DB0
	move.w	#$0,(CHAIN_BONUS_COUNTER).w	; $012DB6
	move.b	#$0,$27(a0)	; $012DBC
	move.b	#$0,$2D(a0)	; $012DC2
	move.b	#$0,$30(a0)	; $012DC8
	move.b	#$0,$39(a0)	; $012DCE
	tst.b	$2F(a0)	; $012DD4
	beq.s	locret_012DEA	; $012DD8
	btst	#$6,$2B(a0)	; $012DDA
	beq.s	loc_012DE4	; $012DE0
	bsr.s	BubbleShield_Bounce	; $012DE2
loc_012DE4:
	move.b	#$0,$2F(a0)	; $012DE4
locret_012DEA:
	rts	; $012DEA
BubbleShield_Bounce:
	movem.l	d1/d2,-(a7)	; $012DEC
	move.w	#$780,d2	; $012DF0
	btst	#$6,$2A(a0)	; $012DF4
	beq.s	loc_012E00	; $012DFA
	move.w	#$400,d2	; $012DFC
loc_012E00:
	moveq	#$0,d0	; $012E00
	move.b	$26(a0),d0	; $012E02
	subi.b	#$40,d0	; $012E06
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $012E0A
	muls.w	d2,d1	; $012E10
	asr.l	#8,d1	; $012E12
	add.w	d1,$18(a0)	; $012E14
	muls.w	d2,d0	; $012E18
	asr.l	#8,d0	; $012E1A
	add.w	d0,$1A(a0)	; $012E1C
	movem.l	(a7)+,d1/d2	; $012E20
	bset	#$1,$2A(a0)	; $012E24
	bclr	#$5,$2A(a0)	; $012E2A
	move.b	#$1,$40(a0)	; $012E30
	clr.b	$3C(a0)	; $012E36
	move.b	#$E,$1E(a0)	; $012E3A
	move.b	#$7,$1F(a0)	; $012E40
	move.b	#$2,$20(a0)	; $012E46
	bset	#$2,$2A(a0)	; $012E4C
	move.b	$1E(a0),d0	; $012E52
	sub.b	$44(a0),d0	; $012E56
	ext.w	d0	; $012E5A
	sub.w	d0,$14(a0)	; $012E5C
	move.b	#$2,($FFFFCD08).w	; $012E60
	move.w	#$44,d0	; $012E66
	jmp	(loc_00160A).l	; $012E6A
loc_012E70:
	tst.w	($FFFFFFFA).w	; $012E70
	beq.s	loc_012E8A	; $012E74
	btst	#$4,(CTRL_1_PRESSED).w	; $012E76
	beq.s	loc_012E8A	; $012E7C
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $012E7E
	clr.b	(CTRL_1_LOCKED).w	; $012E84
	rts	; $012E88
loc_012E8A:
	jsr	(MoveSprite2_01A5A4).l	; $012E8A
	addi.w	#$30,$1A(a0)	; $012E90
	btst	#$6,$2A(a0)	; $012E96
	beq.s	loc_012EA4	; $012E9C
	subi.w	#$20,$1A(a0)	; $012E9E
loc_012EA4:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $012EA4
	bne.s	loc_012EB4	; $012EAA
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $012EAC
	and.w	d0,$14(a0)	; $012EB0
loc_012EB4:
	bsr.w	sub_012ECA	; $012EB4
	bsr.w	Player_LevelBound	; $012EB8
	bsr.w	Sonic_RecordPos	; $012EBC
	bsr.w	sub_013166	; $012EC0
	jmp	(Draw_Sprite_01A5CE).l	; $012EC4
sub_012ECA:
	tst.b	(DISABLE_DEATH_PLANE).w	; $012ECA
	bne.s	loc_012EE0	; $012ECE
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $012ED0
	addi.w	#$E0,d0	; $012ED4
	cmp.w	$14(a0),d0	; $012ED8
	blt.w	loc_012F26	; $012EDC
loc_012EE0:
	movem.l	a4/a5/a6,-(a7)	; $012EE0
	bsr.w	Sonic_DoLevelCollision	; $012EE4
	movem.l	(a7)+,a4/a5/a6	; $012EE8
	btst	#$1,$2A(a0)	; $012EEC
	bne.s	locret_012F24	; $012EF2
	moveq	#$0,d0	; $012EF4
	move.w	d0,$1A(a0)	; $012EF6
	move.w	d0,$18(a0)	; $012EFA
	move.w	d0,$1C(a0)	; $012EFE
	move.b	d0,$2E(a0)	; $012F02
	move.b	#$0,$20(a0)	; $012F06
	move.w	#$100,$8(a0)	; $012F0C
	move.b	#$2,$5(a0)	; $012F12
	move.b	#$78,$34(a0)	; $012F18
	move.b	#$0,$3D(a0)	; $012F1E
locret_012F24:
	rts	; $012F24
loc_012F26:
	jmp	(Kill_Character).l	; $012F26
loc_012F2C:
	tst.w	($FFFFFFFA).w	; $012F2C
	beq.s	loc_012F46	; $012F30
	btst	#$4,(CTRL_1_PRESSED).w	; $012F32
	beq.s	loc_012F46	; $012F38
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $012F3A
	clr.b	(CTRL_1_LOCKED).w	; $012F40
	rts	; $012F44
loc_012F46:
	bsr.w	sub_012F5E	; $012F46
	jsr	(MoveSprite_01A584).l	; $012F4A
	bsr.w	Sonic_RecordPos	; $012F50
	bsr.w	sub_013166	; $012F54
	jmp	(Draw_Sprite_01A5CE).l	; $012F58
sub_012F5E:
	cmpa.w	#$B000,a0	; $012F5E
	bne.s	loc_012F70	; $012F62
	move.w	(CAMERA_Y_POS).w,d0	; $012F64
	move.b	#$1,(SCROLL_LOCK).w	; $012F68
	bra.s	loc_012F7A	; $012F6E
loc_012F70:
	move.w	(CAMERA_Y_POS).w,d0	; $012F70
	move.b	#$1,(SCROLL_LOCK_P2).w	; $012F74
loc_012F7A:
	move.b	#$0,$3D(a0)	; $012F7A
	addi.w	#$100,d0	; $012F80
	tst.w	($FFFFFFD8).w	; $012F84
	beq.s	loc_012F8E	; $012F88
	subi.w	#$70,d0	; $012F8A
loc_012F8E:
	cmp.w	$14(a0),d0	; $012F8E
	bge.w	locret_01304C	; $012F92
	tst.w	($FFFFFFD8).w	; $012F96
	bne.w	loc_01304E	; $012F9A
	cmpi.b	#$1,$38(a0)	; $012F9E
	bne.s	loc_012FB8	; $012FA4
	cmpi.w	#$2,(PLAYER_MODE).w	; $012FA6
	beq.s	loc_012FB8	; $012FAC
	move.b	#$2,$5(a0)	; $012FAE
	bra.w	sub_014892	; $012FB4
loc_012FB8:
	move.b	#$8,$5(a0)	; $012FB8
	move.w	#$3C,$3E(a0)	; $012FBE
	move.b	#$0,(RESPAWN_TABLE_KEEP).w	; $012FC4
	addq.b	#1,(UPDATE_HUD_LIFE_COUNT).w	; $012FCA
	subq.b	#1,(LIFE_COUNT).w	; $012FCE
	bne.s	loc_01301E	; $012FD2
	move.w	#$0,$3E(a0)	; $012FD4
	move.l	#$2DD3E,(RESERVED_OBJECT_3).w	; $012FDA
	move.l	#$2DD3E,(DYNAMIC_OBJECT_RAM).w	; $012FE2
	move.b	#$0,($FFFFB0B6).w	; $012FEA
	move.b	#$1,($FFFFB100).w	; $012FF0
	move.w	a0,($FFFFB0D2).w	; $012FF6
	clr.b	(TIME_OVER_FLAG).w	; $012FFA
loc_012FFE:
	clr.b	(UPDATE_HUD_TIMER).w	; $012FFE
	clr.b	(UPDATE_HUD_TIMER_P2).w	; $013002
	move.b	#$8,$5(a0)	; $013006
	move.w	#$27,d0	; $01300C
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $013010
	moveq	#$3,d0	; $013016
	jmp	(loc_0019D0).l	; $013018
loc_01301E:
	tst.b	(TIME_OVER_FLAG).w	; $01301E
	beq.s	locret_01304C	; $013022
	move.w	#$0,$3E(a0)	; $013024
	move.l	#$2DD3E,(RESERVED_OBJECT_3).w	; $01302A
	move.l	#$2DD3E,(DYNAMIC_OBJECT_RAM).w	; $013032
	move.b	#$2,($FFFFB0B6).w	; $01303A
	move.b	#$3,($FFFFB100).w	; $013040
	move.w	a0,($FFFFB0D2).w	; $013046
	bra.s	loc_012FFE	; $01304A
locret_01304C:
	rts	; $01304C
loc_01304E:
	move.b	#$2,$5(a0)	; $01304E
	cmpa.w	#$B000,a0	; $013054
	bne.s	loc_013088	; $013058
	move.b	#$0,(SCROLL_LOCK).w	; $01305A
	move.w	(SAVED_X_POS).w,$10(a0)	; $013060
	move.w	(SAVED_Y_POS).w,$14(a0)	; $013066
	move.w	(SAVED_ART_TILE).w,$A(a0)	; $01306C
	move.w	(SAVED_SOLID_BITS).w,$46(a0)	; $013072
	clr.w	(RING_COUNT).w	; $013078
	clr.b	(EXTRA_LIFE_FLAGS).w	; $01307C
	move.b	#$1,($FFFFF74A).w	; $013080
	bra.s	loc_0130B0	; $013086
loc_013088:
	move.b	#$0,(SCROLL_LOCK_P2).w	; $013088
	move.w	(SAVED2_X_POS).w,$10(a0)	; $01308E
	move.w	(SAVED2_Y_POS).w,$14(a0)	; $013094
	move.w	(SAVED2_ART_TILE).w,$A(a0)	; $01309A
	move.w	(SAVED2_SOLID_BITS).w,$46(a0)	; $0130A0
	clr.w	(RING_COUNT_P2).w	; $0130A6
	move.b	#$1,($FFFFF74B).w	; $0130AA
loc_0130B0:
	move.b	#$0,$2E(a0)	; $0130B0
	move.b	#$5,$20(a0)	; $0130B6
	move.w	#$0,$18(a0)	; $0130BC
	move.w	#$0,$1A(a0)	; $0130C2
	move.w	#$0,$1C(a0)	; $0130C8
	move.b	#$2,$2A(a0)	; $0130CE
	move.w	#$0,$32(a0)	; $0130D4
	move.w	#$0,$3E(a0)	; $0130DA
	clr.b	$36(a0)	; $0130E0
	lea	(Character_Speeds).l,a1	; $0130E4
	moveq	#$0,d0	; $0130EA
	move.b	$38(a0),d0	; $0130EC
	lsl.w	#3,d0	; $0130F0
	lea	$0(a1,d0.w),a1	; $0130F2
	move.w	(a1)+,(a4)	; $0130F6
	move.w	(a1)+,$2(a4)	; $0130F8
	move.w	(a1)+,$4(a4)	; $0130FC
	rts	; $013100
loc_013102:
	tst.w	$3E(a0)	; $013102
	beq.s	locret_013114	; $013106
	subq.w	#1,$3E(a0)	; $013108
	bne.s	locret_013114	; $01310C
	move.w	#$1,(RESTART_LEVEL_FLAG).w	; $01310E
locret_013114:
	rts	; $013114
loc_013116:
	tst.w	(H_SCROLL_AMOUNT).w	; $013116
	bne.s	loc_013128	; $01311A
	tst.w	(V_SCROLL_AMOUNT).w	; $01311C
	bne.s	loc_013128	; $013120
	move.b	#$2,$5(a0)	; $013122
loc_013128:
	bsr.w	sub_013166	; $013128
	jmp	(Draw_Sprite_01A5CE).l	; $01312C
loc_013132:
	tst.w	($FFFFFFFA).w	; $013132
	beq.s	loc_01314C	; $013136
	btst	#$4,(CTRL_1_PRESSED).w	; $013138
	beq.s	loc_01314C	; $01313E
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $013140
	clr.b	(CTRL_1_LOCKED).w	; $013146
	rts	; $01314A
loc_01314C:
	jsr	(MoveSprite2_01A5A4).l	; $01314C
	addi.w	#$10,$1A(a0)	; $013152
	bsr.w	Sonic_RecordPos	; $013158
	bsr.w	sub_013166	; $01315C
	jmp	(Draw_Sprite_01A5CE).l	; $013160
sub_013166:
	tst.w	($FFFFFFD8).w	; $013166
	bne.s	loc_013172	; $01316A
	bsr.s	Animate_Sonic	; $01316C
	bra.w	Sonic_Load_PLC	; $01316E
loc_013172:
	bsr.w	Animate_SonicKnuckles_2P	; $013172
	bra.w	SonicKnuckles2P_Load_PLC	; $013176
Animate_Sonic:
	lea	(AniSonic).l,a1	; $01317A
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $013180
	beq.s	loc_01318C	; $013184
	lea	(AniSuperSonic).l,a1	; $013186
loc_01318C:
	moveq	#$0,d0	; $01318C
	move.b	$20(a0),d0	; $01318E
	cmp.b	$21(a0),d0	; $013192
	beq.s	loc_0131AE	; $013196
	move.b	d0,$21(a0)	; $013198
	move.b	#$0,$23(a0)	; $01319C
	move.b	#$0,$24(a0)	; $0131A2
	bclr	#$5,$2A(a0)	; $0131A8
loc_0131AE:
	add.w	d0,d0	; $0131AE
	adda.w	$0(a1,d0.w),a1	; $0131B0
	move.b	(a1),d0	; $0131B4
	bmi.s	loc_01321E	; $0131B6
	move.b	$2A(a0),d1	; $0131B8
	andi.b	#$1,d1	; $0131BC
	andi.b	#$FC,$4(a0)	; $0131C0
	or.b	d1,$4(a0)	; $0131C6
	subq.b	#1,$24(a0)	; $0131CA
	bpl.s	locret_0131EC	; $0131CE
	move.b	d0,$24(a0)	; $0131D0
loc_0131D4:
	moveq	#$0,d1	; $0131D4
	move.b	$23(a0),d1	; $0131D6
	move.b	$1(a1,d1.w),d0	; $0131DA
	cmpi.b	#$FC,d0	; $0131DE
	bcc.s	loc_0131EE	; $0131E2
loc_0131E4:
	move.b	d0,$22(a0)	; $0131E4
	addq.b	#1,$23(a0)	; $0131E8
locret_0131EC:
	rts	; $0131EC
loc_0131EE:
	addq.b	#1,d0	; $0131EE
	bne.s	loc_0131FE	; $0131F0
	move.b	#$0,$23(a0)	; $0131F2
	move.b	$1(a1),d0	; $0131F8
	bra.s	loc_0131E4	; $0131FC
loc_0131FE:
	addq.b	#1,d0	; $0131FE
	bne.s	loc_013212	; $013200
	move.b	$2(a1,d1.w),d0	; $013202
	sub.b	d0,$23(a0)	; $013206
	sub.b	d0,d1	; $01320A
	move.b	$1(a1,d1.w),d0	; $01320C
	bra.s	loc_0131E4	; $013210
loc_013212:
	addq.b	#1,d0	; $013212
	bne.s	locret_01321C	; $013214
	move.b	$2(a1,d1.w),$20(a0)	; $013216
locret_01321C:
	rts	; $01321C
loc_01321E:
	addq.b	#1,d0	; $01321E
	bne.w	loc_0134B4	; $013220
	moveq	#$0,d0	; $013224
	tst.b	$2D(a0)	; $013226
	bmi.w	loc_01333A	; $01322A
	move.b	$27(a0),d0	; $01322E
	bne.w	loc_01333A	; $013232
	moveq	#$0,d1	; $013236
	move.b	$26(a0),d0	; $013238
	bmi.s	loc_013242	; $01323C
	beq.s	loc_013242	; $01323E
	subq.b	#1,d0	; $013240
loc_013242:
	move.b	$2A(a0),d2	; $013242
	andi.b	#$1,d2	; $013246
	bne.s	loc_01324E	; $01324A
	not.b	d0	; $01324C
loc_01324E:
	addi.b	#$10,d0	; $01324E
	bpl.s	loc_013256	; $013252
	moveq	#$3,d1	; $013254
loc_013256:
	andi.b	#$FC,$4(a0)	; $013256
	eor.b	d1,d2	; $01325C
	or.b	d2,$4(a0)	; $01325E
	btst	#$5,$2A(a0)	; $013262
	bne.w	loc_0134FC	; $013268
	lsr.b	#4,d0	; $01326C
	andi.b	#$6,d0	; $01326E
	move.w	$1C(a0),d2	; $013272
	bpl.s	loc_01327A	; $013276
	neg.w	d2	; $013278
loc_01327A:
	tst.b	$2B(a0)	; $01327A
	bpl.w	loc_013284	; $01327E
	add.w	d2,d2	; $013282
loc_013284:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $013284
	bne.s	loc_0132E0	; $013288
	lea	(AniSonic01).l,a1	; $01328A
	cmpi.w	#$600,d2	; $013290
	bcc.s	loc_01329E	; $013294
	lea	(AniSonic00).l,a1	; $013296
	add.b	d0,d0	; $01329C
loc_01329E:
	add.b	d0,d0	; $01329E
	move.b	d0,d3	; $0132A0
	moveq	#$0,d1	; $0132A2
	move.b	$23(a0),d1	; $0132A4
	move.b	$1(a1,d1.w),d0	; $0132A8
	cmpi.b	#$FF,d0	; $0132AC
	bne.s	loc_0132BC	; $0132B0
	move.b	#$0,$23(a0)	; $0132B2
	move.b	$1(a1),d0	; $0132B8
loc_0132BC:
	move.b	d0,$22(a0)	; $0132BC
	add.b	d3,$22(a0)	; $0132C0
	subq.b	#1,$24(a0)	; $0132C4
	bpl.s	locret_0132DE	; $0132C8
	neg.w	d2	; $0132CA
	addi.w	#$800,d2	; $0132CC
	bpl.s	loc_0132D4	; $0132D0
	moveq	#$0,d2	; $0132D2
loc_0132D4:
	lsr.w	#8,d2	; $0132D4
	move.b	d2,$24(a0)	; $0132D6
	addq.b	#1,$23(a0)	; $0132DA
locret_0132DE:
	rts	; $0132DE
loc_0132E0:
	lea	(AniSuperSonic01).l,a1	; $0132E0
	cmpi.w	#$800,d2	; $0132E6
	bcc.s	loc_0132F8	; $0132EA
	lea	(AniSuperSonic00).l,a1	; $0132EC
	add.b	d0,d0	; $0132F2
	add.b	d0,d0	; $0132F4
	bra.s	loc_0132FA	; $0132F6
loc_0132F8:
	add.b	d0,d0	; $0132F8
loc_0132FA:
	move.b	d0,d3	; $0132FA
	moveq	#$0,d1	; $0132FC
	move.b	$23(a0),d1	; $0132FE
	move.b	$1(a1,d1.w),d0	; $013302
	cmpi.b	#$FF,d0	; $013306
	bne.s	loc_013316	; $01330A
	move.b	#$0,$23(a0)	; $01330C
	move.b	$1(a1),d0	; $013312
loc_013316:
	move.b	d0,$22(a0)	; $013316
	add.b	d3,$22(a0)	; $01331A
	subq.b	#1,$24(a0)	; $01331E
	bpl.s	locret_013338	; $013322
	neg.w	d2	; $013324
	addi.w	#$800,d2	; $013326
	bpl.s	loc_01332E	; $01332A
	moveq	#$0,d2	; $01332C
loc_01332E:
	lsr.w	#8,d2	; $01332E
	move.b	d2,$24(a0)	; $013330
	addq.b	#1,$23(a0)	; $013334
locret_013338:
	rts	; $013338
loc_01333A:
	move.b	$2D(a0),d1	; $01333A
	andi.w	#$7F,d1	; $01333E
	bne.s	loc_0133B0	; $013342
	move.b	$27(a0),d0	; $013344
	moveq	#$0,d1	; $013348
	move.b	$2A(a0),d2	; $01334A
	andi.b	#$1,d2	; $01334E
	bne.s	loc_013386	; $013352
	andi.b	#$FC,$4(a0)	; $013354
	tst.b	$2D(a0)	; $01335A
	bpl.s	loc_01336E	; $01335E
	ori.b	#$2,$4(a0)	; $013360
	neg.b	d0	; $013366
	addi.b	#$8F,d0	; $013368
	bra.s	loc_013372	; $01336C
loc_01336E:
	addi.b	#$B,d0	; $01336E
loc_013372:
	divu.w	#$16,d0	; $013372
	addi.b	#$31,d0	; $013376
	move.b	d0,$22(a0)	; $01337A
	move.b	#$0,$24(a0)	; $01337E
	rts	; $013384
loc_013386:
	andi.b	#$FC,$4(a0)	; $013386
	ori.b	#$3,$4(a0)	; $01338C
	neg.b	d0	; $013392
	addi.b	#$8F,d0	; $013394
	divu.w	#$16,d0	; $013398
	addi.b	#$31,d0	; $01339C
	move.b	d0,$22(a0)	; $0133A0
	move.b	#$0,$24(a0)	; $0133A4
	rts	; $0133AA
byte_0133AC:
	dc.b $00,$3D,$49,$49	; $0133AC data
loc_0133B0:
	move.b	byte_0133AC(pc,d1.w),d3	; $0133B0
	cmpi.b	#$1,d1	; $0133B4
	bne.s	loc_013408	; $0133B8
	move.b	$27(a0),d0	; $0133BA
	moveq	#$0,d1	; $0133BE
	move.b	$2A(a0),d2	; $0133C0
	andi.b	#$1,d2	; $0133C4
	bne.s	loc_0133E6	; $0133C8
	andi.b	#$FC,$4(a0)	; $0133CA
	addi.b	#$F8,d0	; $0133D0
	divu.w	#$16,d0	; $0133D4
	add.b	d3,d0	; $0133D8
	move.b	d0,$22(a0)	; $0133DA
	move.b	#$0,$24(a0)	; $0133DE
	rts	; $0133E4
loc_0133E6:
	andi.b	#$FC,$4(a0)	; $0133E6
	ori.b	#$1,$4(a0)	; $0133EC
	addi.b	#$F8,d0	; $0133F2
	divu.w	#$16,d0	; $0133F6
	add.b	d3,d0	; $0133FA
	move.b	d0,$22(a0)	; $0133FC
	move.b	#$0,$24(a0)	; $013400
	rts	; $013406
loc_013408:
	cmpi.b	#$2,d1	; $013408
	bne.s	loc_01345E	; $01340C
	move.b	$27(a0),d0	; $01340E
	moveq	#$0,d1	; $013412
	move.b	$2A(a0),d2	; $013414
	andi.b	#$1,d2	; $013418
	bne.s	loc_01343A	; $01341C
	andi.b	#$FC,$4(a0)	; $01341E
	addi.b	#$B,d0	; $013424
	divu.w	#$16,d0	; $013428
	add.b	d3,d0	; $01342C
	move.b	d0,$22(a0)	; $01342E
	move.b	#$0,$24(a0)	; $013432
	rts	; $013438
loc_01343A:
	andi.b	#$FC,$4(a0)	; $01343A
	ori.b	#$3,$4(a0)	; $013440
	neg.b	d0	; $013446
	addi.b	#$8F,d0	; $013448
	divu.w	#$16,d0	; $01344C
	add.b	d3,d0	; $013450
	move.b	d0,$22(a0)	; $013452
	move.b	#$0,$24(a0)	; $013456
	rts	; $01345C
loc_01345E:
	move.b	$27(a0),d0	; $01345E
	moveq	#$0,d1	; $013462
	move.b	$2A(a0),d2	; $013464
	andi.b	#$1,d2	; $013468
	bne.s	loc_013492	; $01346C
	andi.b	#$FC,$4(a0)	; $01346E
	ori.b	#$2,$4(a0)	; $013474
	neg.b	d0	; $01347A
	addi.b	#$8F,d0	; $01347C
	divu.w	#$16,d0	; $013480
	add.b	d3,d0	; $013484
	move.b	d0,$22(a0)	; $013486
	move.b	#$0,$24(a0)	; $01348A
	rts	; $013490
loc_013492:
	andi.b	#$FC,$4(a0)	; $013492
	ori.b	#$1,$4(a0)	; $013498
	addi.b	#$B,d0	; $01349E
	divu.w	#$16,d0	; $0134A2
	add.b	d3,d0	; $0134A6
	move.b	d0,$22(a0)	; $0134A8
	move.b	#$0,$24(a0)	; $0134AC
	rts	; $0134B2
loc_0134B4:
	subq.b	#1,$24(a0)	; $0134B4
	bpl.w	locret_0131EC	; $0134B8
	move.w	$1C(a0),d2	; $0134BC
	bpl.s	loc_0134C4	; $0134C0
	neg.w	d2	; $0134C2
loc_0134C4:
	lea	(AniSonic03).l,a1	; $0134C4
	cmpi.w	#$600,d2	; $0134CA
	bcc.s	loc_0134D6	; $0134CE
	lea	(AniSonic02).l,a1	; $0134D0
loc_0134D6:
	neg.w	d2	; $0134D6
	addi.w	#$400,d2	; $0134D8
	bpl.s	loc_0134E0	; $0134DC
	moveq	#$0,d2	; $0134DE
loc_0134E0:
	lsr.w	#8,d2	; $0134E0
	move.b	d2,$24(a0)	; $0134E2
	move.b	$2A(a0),d1	; $0134E6
	andi.b	#$1,d1	; $0134EA
	andi.b	#$FC,$4(a0)	; $0134EE
	or.b	d1,$4(a0)	; $0134F4
	bra.w	loc_0131D4	; $0134F8
loc_0134FC:
	subq.b	#1,$24(a0)	; $0134FC
	bpl.w	locret_0131EC	; $013500
	move.w	$1C(a0),d2	; $013504
	bmi.s	loc_01350C	; $013508
	neg.w	d2	; $01350A
loc_01350C:
	addi.w	#$800,d2	; $01350C
	bpl.s	loc_013514	; $013510
	moveq	#$0,d2	; $013512
loc_013514:
	lsr.w	#6,d2	; $013514
	move.b	d2,$24(a0)	; $013516
	lea	(AniSonic04).l,a1	; $01351A
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $013520
	beq.s	loc_01352C	; $013524
	lea	(AniSuperSonic04).l,a1	; $013526
loc_01352C:
	move.b	$2A(a0),d1	; $01352C
	andi.b	#$1,d1	; $013530
	andi.b	#$FC,$4(a0)	; $013534
	or.b	d1,$4(a0)	; $01353A
	bra.w	loc_0131D4	; $01353E
AniSonic:
	dc.b $00,$48,$00,$52,$00,$5C,$00,$66,$00,$70,$00,$7A,$00,$E7,$00,$EC	; $013542 data
	dc.b $00,$F1,$00,$F6,$01,$02,$01,$19,$01,$1C,$01,$21,$01,$28,$01,$2B	; $013552 data
	dc.b $01,$35,$01,$39,$01,$3D,$01,$43,$01,$51,$01,$54,$01,$5B,$01,$5E	; $013562 data
	dc.b $01,$61,$01,$64,$01,$68,$01,$6B,$01,$6F,$01,$72,$01,$76,$01,$FE	; $013572 data
	dc.b $01,$7E,$01,$82,$01,$86,$01,$8C	; $013582 data
AniSonic00:
	dc.b $FF,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $01358A data
AniSonic01:
	dc.b $FF,$21,$22,$23,$24,$FF,$FF,$FF,$FF,$FF	; $013594 data
AniSonic02:
	dc.b $FE,$96,$97,$96,$98,$96,$99,$96,$9A,$FF	; $01359E data
AniSonic03:
	dc.b $FE,$96,$97,$96,$98,$96,$99,$96,$9A,$FF	; $0135A8 data
AniSonic04:
	dc.b $FD,$B6,$B7,$B8,$B9,$FF,$FF,$FF,$FF,$FF	; $0135B2 data
AniSonic05:
	dc.b $05,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA,$BA	; $0135BC data
	dc.b [35]$BA	; $0135CC fill
	dc.b $BB,$BC,$BC,$BD,$BD,$BE,$BE,$BD,$BD,$BE,$BE,$BD,$BD,$BE,$BE,$BD	; $0135EF data
	dc.b $BD,$BE,$BE,$BD,$BD,$BE,$BE,$BD,$BD,$BE,$BE,$BD,$BD,$BE,$BE,$BD	; $0135FF data
	dc.b $BD,$BE,$BE,$AD,$AD,$AD,$AD,$AD,$AD,$AE,$AE,$AE,$AE,$AE,$AE,$AF	; $01360F data
	dc.b $D9,$D9,$D9,$D9,$D9,$D9,$AF,$AF,$FE,$35	; $01361F data
AniSonic06:
	dc.b $07,$A4,$A5,$A6,$FF	; $013629 data
AniSonic07:
	dc.b $05,$C3,$C4,$FE,$01	; $01362E data
AniSonic08:
	dc.b $05,$9B,$9C,$FE,$01	; $013633 data
AniSonic09:
	dc.b $00,$86,$87,$86,$88,$86,$89,$86,$8A,$86,$8B,$FF	; $013638 data
AniSonic0A:
	dc.b $09,$BA,$C5,$C6,$C6,$C6,$C6,$C6,$C6,$C7,$C7,$C7,$C7,$C7,$C7,$C7	; $013644 data
	dc.b $C7,$C7,$C7,$C7,$C7,$FD,$00	; $013654 data
AniSonic0B:
	dc.b $0F,$8F,$FF	; $01365B data
AniSonic0C:
	dc.b $05,$A1,$A2,$A3,$FF	; $01365E data
AniSonic0D:
	dc.b $03,$9D,$9E,$9F,$A0,$FD,$00	; $013663 data
AniSonic0E:
	dc.b $07,$C8,$FF	; $01366A data
AniSonic0F:
	dc.b $07,$C8,$C9,$CA,$CB,$CC,$CD,$CE,$CF,$FF	; $01366D data
AniSonic10:
	dc.b $2F,$8E,$FD,$00	; $013677 data
AniSonic11:
	dc.b $01,$AA,$AB,$FF	; $01367B data
AniSonic12:
	dc.b $0F,$43,$43,$43,$FE,$01	; $01367F data
AniSonic13:
	dc.b $07,$B0,$B2,$B2,$B2,$B2,$B2,$B2,$B1,$B2,$B3,$B2,$FE,$04	; $013685 data
AniSonic14:
	dc.b $13,$91,$FF	; $013693 data
AniSonic15:
	dc.b $0B,$AC,$AC,$03,$04,$FD,$00	; $013696 data
AniSonic16:
	dc.b $20,$A8,$FF	; $01369D data
AniSonic17:
	dc.b $20,$A9,$FF	; $0136A0 data
AniSonic18:
	dc.b $20,$A7,$FF	; $0136A3 data
AniSonic19:
	dc.b $09,$D7,$D8,$FF	; $0136A6 data
AniSonic1A:
	dc.b $40,$8D,$FF	; $0136AA data
AniSonic1B:
	dc.b $09,$8C,$8D,$FF	; $0136AD data
AniSonic1C:
	dc.b $77,$00,$FF	; $0136B1 data
AniSonic1D:
	dc.b $13,$D0,$D1,$FF	; $0136B4 data
AniSonic1E:
	dc.b $03,$CF,$C8,$C9,$CA,$CB,$FE,$04	; $0136B8 data
AniSonic20:
	dc.b $09,$08,$09,$FF	; $0136C0 data
AniSonic21:
	dc.b $03,$07,$FD,$00	; $0136C4 data
AniSonic22:
	dc.b $0B,$90,$91,$92,$91,$FF	; $0136C8 data
AniSonic23:
	dc.b $0B,$90,$91,$92,$91,$FD,$00,$00	; $0136CE data
AniSuperSonic:
	dc.b $00,$40,$00,$4A,$FE,$C8,$FE,$D2,$00,$54,$00,$5E,$00,$62,$FF,$58	; $0136D6 data
	dc.b $00,$67,$FF,$62,$FF,$6E,$FF,$85,$FF,$88,$FF,$8D,$FF,$94,$FF,$97	; $0136E6 data
	dc.b $FF,$A1,$FF,$A5,$FF,$A9,$FF,$AF,$FF,$BD,$FF,$C0,$FF,$C7,$FF,$CA	; $0136F6 data
	dc.b $FF,$CD,$FF,$D0,$FF,$D4,$FF,$D7,$FF,$DB,$FF,$DE,$FF,$E2,$00,$6A	; $013706 data
AniSuperSonic00:
	dc.b $FF,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $013716 data
AniSuperSonic01:
	dc.b $FF,$21,$22,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $013720 data
AniSuperSonic04:
	dc.b $FD,$B6,$B7,$B8,$B9,$FF,$FF,$FF,$FF,$FF	; $01372A data
AniSuperSonic05:
	dc.b $07,$BA,$BB,$FF	; $013734 data
AniSuperSonic06:
	dc.b $09,$A1,$A2,$A3,$FF	; $013738 data
AniSuperSonic08:
	dc.b $05,$9B,$FF	; $01373D data
AniSonic1F:
	dc.b $02,$D2,$D2,$D3,$D3,$D4,$D5,$D6,$D5,$D6,$D5,$D6,$D5,$D6,$FD,$00	; $013740 data
Sonic_Load_PLC:
	moveq	#$0,d0	; $013750
	move.b	$22(a0),d0	; $013752
Sonic_Load_PLC2:
	cmp.b	(PLAYER_PREV_FRAME).w,d0	; $013756
	beq.s	locret_0137B0	; $01375A
	move.b	d0,(PLAYER_PREV_FRAME).w	; $01375C
	lea	($3428AC).l,a2	; $013760
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $013766
	beq.s	loc_013772	; $01376A
	lea	($342A60).l,a2	; $01376C
loc_013772:
	add.w	d0,d0	; $013772
	adda.w	$0(a2,d0.w),a2	; $013774
	move.w	(a2)+,d5	; $013778
	subq.w	#1,d5	; $01377A
	bmi.s	locret_0137B0	; $01377C
	move.w	#$D000,d4	; $01377E
	move.l	#$300000,d6	; $013782
loc_013788:
	moveq	#$0,d1	; $013788
	move.w	(a2)+,d1	; $01378A
	move.w	d1,d3	; $01378C
	lsr.w	#8,d3	; $01378E
	andi.w	#$F0,d3	; $013790
	addi.w	#$10,d3	; $013794
	andi.w	#$FFF,d1	; $013798
	lsl.l	#5,d1	; $01379C
	add.l	d6,d1	; $01379E
	move.w	d4,d2	; $0137A0
	add.w	d3,d4	; $0137A2
	add.w	d3,d4	; $0137A4
	jsr	(Process_DMA_Queue).l	; $0137A6
	dbf	d5,loc_013788	; $0137AC
locret_0137B0:
	rts	; $0137B0
loc_0137B2:
	tst.b	$38(a1)	; $0137B2
	beq.s	Sonic_Load_PLC2	; $0137B6
	cmpi.b	#$1,$38(a1)	; $0137B8
	beq.w	Tails_Load_PLC2	; $0137BE
	bra.w	DemoKnuckles_Sonic_Load_PLC2_01822A	; $0137C2
Animate_SonicKnuckles_2P:
	lea	(AniSonic2P).l,a1	; $0137C6
	tst.b	$38(a0)	; $0137CC
	beq.s	loc_0137D8	; $0137D0
	lea	(AniKnuckles2P).l,a1	; $0137D2
loc_0137D8:
	moveq	#$0,d0	; $0137D8
	move.b	$20(a0),d0	; $0137DA
	cmp.b	$21(a0),d0	; $0137DE
	beq.s	loc_0137FA	; $0137E2
	move.b	d0,$21(a0)	; $0137E4
	move.b	#$0,$23(a0)	; $0137E8
	move.b	#$0,$24(a0)	; $0137EE
	bclr	#$5,$2A(a0)	; $0137F4
loc_0137FA:
	add.w	d0,d0	; $0137FA
	adda.w	$0(a1,d0.w),a1	; $0137FC
	move.b	(a1),d0	; $013800
	bmi.s	loc_01386A	; $013802
	move.b	$2A(a0),d1	; $013804
	andi.b	#$1,d1	; $013808
	andi.b	#$FC,$4(a0)	; $01380C
	or.b	d1,$4(a0)	; $013812
	subq.b	#1,$24(a0)	; $013816
	bpl.s	locret_013838	; $01381A
	move.b	d0,$24(a0)	; $01381C
loc_013820:
	moveq	#$0,d1	; $013820
	move.b	$23(a0),d1	; $013822
	move.b	$1(a1,d1.w),d0	; $013826
	cmpi.b	#$FC,d0	; $01382A
	bcc.s	loc_01383A	; $01382E
loc_013830:
	move.b	d0,$22(a0)	; $013830
	addq.b	#1,$23(a0)	; $013834
locret_013838:
	rts	; $013838
loc_01383A:
	addq.b	#1,d0	; $01383A
	bne.s	loc_01384A	; $01383C
	move.b	#$0,$23(a0)	; $01383E
	move.b	$1(a1),d0	; $013844
	bra.s	loc_013830	; $013848
loc_01384A:
	addq.b	#1,d0	; $01384A
	bne.s	loc_01385E	; $01384C
	move.b	$2(a1,d1.w),d0	; $01384E
	sub.b	d0,$23(a0)	; $013852
	sub.b	d0,d1	; $013856
	move.b	$1(a1,d1.w),d0	; $013858
	bra.s	loc_013830	; $01385C
loc_01385E:
	addq.b	#1,d0	; $01385E
	bne.s	locret_013868	; $013860
	move.b	$2(a1,d1.w),$20(a0)	; $013862
locret_013868:
	rts	; $013868
loc_01386A:
	addq.b	#1,d0	; $01386A
	bne.w	loc_013984	; $01386C
	moveq	#$0,d0	; $013870
	move.b	$27(a0),d0	; $013872
	bne.w	loc_01391E	; $013876
	moveq	#$0,d1	; $01387A
	move.b	$26(a0),d0	; $01387C
	bmi.s	loc_013886	; $013880
	beq.s	loc_013886	; $013882
	subq.b	#1,d0	; $013884
loc_013886:
	move.b	$2A(a0),d2	; $013886
	andi.b	#$1,d2	; $01388A
	bne.s	loc_013892	; $01388E
	not.b	d0	; $013890
loc_013892:
	addi.b	#$10,d0	; $013892
	bpl.s	loc_01389A	; $013896
	moveq	#$3,d1	; $013898
loc_01389A:
	andi.b	#$FC,$4(a0)	; $01389A
	eor.b	d1,d2	; $0138A0
	or.b	d2,$4(a0)	; $0138A2
	btst	#$5,$2A(a0)	; $0138A6
	bne.w	loc_0139CC	; $0138AC
	lsr.b	#5,d0	; $0138B0
	andi.b	#$3,d0	; $0138B2
	move.w	$1C(a0),d2	; $0138B6
	bpl.s	loc_0138BE	; $0138BA
	neg.w	d2	; $0138BC
loc_0138BE:
	tst.b	$2B(a0)	; $0138BE
	bpl.w	loc_0138C8	; $0138C2
	add.w	d2,d2	; $0138C6
loc_0138C8:
	move.b	d0,d3	; $0138C8
	lea	(AniSonic2P01).l,a1	; $0138CA
	cmpi.w	#$600,d2	; $0138D0
	bcc.s	loc_0138DE	; $0138D4
	lea	(AniSonic2P00).l,a1	; $0138D6
	add.b	d0,d0	; $0138DC
loc_0138DE:
	add.b	d0,d3	; $0138DE
	moveq	#$0,d1	; $0138E0
	move.b	$23(a0),d1	; $0138E2
	move.b	$1(a1,d1.w),d0	; $0138E6
	cmpi.b	#$FF,d0	; $0138EA
	bne.s	loc_0138FA	; $0138EE
	move.b	#$0,$23(a0)	; $0138F0
	move.b	$1(a1),d0	; $0138F6
loc_0138FA:
	move.b	d0,$22(a0)	; $0138FA
	add.b	d3,$22(a0)	; $0138FE
	subq.b	#1,$24(a0)	; $013902
	bpl.s	locret_01391C	; $013906
	neg.w	d2	; $013908
	addi.w	#$800,d2	; $01390A
	bpl.s	loc_013912	; $01390E
	moveq	#$0,d2	; $013910
loc_013912:
	lsr.w	#8,d2	; $013912
	move.b	d2,$24(a0)	; $013914
	addq.b	#1,$23(a0)	; $013918
locret_01391C:
	rts	; $01391C
loc_01391E:
	move.b	$27(a0),d0	; $01391E
	moveq	#$0,d1	; $013922
	move.b	$2A(a0),d2	; $013924
	andi.b	#$1,d2	; $013928
	bne.s	loc_01394C	; $01392C
	andi.b	#$FC,$4(a0)	; $01392E
	addi.b	#$16,d0	; $013934
	divu.w	#$2C,d0	; $013938
	addi.b	#$15,d0	; $01393C
	move.b	d0,$22(a0)	; $013940
	move.b	#$0,$24(a0)	; $013944
	rts	; $01394A
loc_01394C:
	andi.b	#$FC,$4(a0)	; $01394C
	tst.b	$2D(a0)	; $013952
	bpl.s	loc_013964	; $013956
	ori.b	#$1,$4(a0)	; $013958
	addi.b	#$16,d0	; $01395E
	bra.s	loc_013970	; $013962
loc_013964:
	ori.b	#$3,$4(a0)	; $013964
	neg.b	d0	; $01396A
	addi.b	#$9A,d0	; $01396C
loc_013970:
	divu.w	#$2C,d0	; $013970
	addi.b	#$15,d0	; $013974
	move.b	d0,$22(a0)	; $013978
	move.b	#$0,$24(a0)	; $01397C
	rts	; $013982
loc_013984:
	subq.b	#1,$24(a0)	; $013984
	bpl.w	locret_013838	; $013988
	move.w	$1C(a0),d2	; $01398C
	bpl.s	loc_013994	; $013990
	neg.w	d2	; $013992
loc_013994:
	lea	(AniSonic2P03).l,a1	; $013994
	cmpi.w	#$600,d2	; $01399A
	bcc.s	loc_0139A6	; $01399E
	lea	(AniSonic2P02).l,a1	; $0139A0
loc_0139A6:
	neg.w	d2	; $0139A6
	addi.w	#$400,d2	; $0139A8
	bpl.s	loc_0139B0	; $0139AC
	moveq	#$0,d2	; $0139AE
loc_0139B0:
	lsr.w	#8,d2	; $0139B0
	move.b	d2,$24(a0)	; $0139B2
	move.b	$2A(a0),d1	; $0139B6
	andi.b	#$1,d1	; $0139BA
	andi.b	#$FC,$4(a0)	; $0139BE
	or.b	d1,$4(a0)	; $0139C4
	bra.w	loc_013820	; $0139C8
loc_0139CC:
	subq.b	#1,$24(a0)	; $0139CC
	bpl.w	locret_013838	; $0139D0
	move.w	$1C(a0),d2	; $0139D4
	bmi.s	loc_0139DC	; $0139D8
	neg.w	d2	; $0139DA
loc_0139DC:
	addi.w	#$800,d2	; $0139DC
	bpl.s	loc_0139E4	; $0139E0
	moveq	#$0,d2	; $0139E2
loc_0139E4:
	lsr.w	#6,d2	; $0139E4
	lea	(AniSonic2P04).l,a1	; $0139E6
	tst.b	$38(a0)	; $0139EC
	beq.s	loc_0139FA	; $0139F0
	lea	(AniKnuckles2P04).l,a1	; $0139F2
	lsr.w	#2,d2	; $0139F8
loc_0139FA:
	move.b	d2,$24(a0)	; $0139FA
	move.b	$2A(a0),d1	; $0139FE
	andi.b	#$1,d1	; $013A02
	andi.b	#$FC,$4(a0)	; $013A06
	or.b	d1,$4(a0)	; $013A0C
	bra.w	loc_013820	; $013A10
AniSonic2P:
	dc.b $00,$90,$00,$96,$00,$9C,$00,$A2,$00,$A8,$00,$B4,$00,$B4,$00,$B4	; $013A14 data
	dc.b $00,$CF,$00,$D2,$00,$B4,$00,$B4,$00,$B4,$00,$D6,$00,$DD,$00,$E0	; $013A24 data
	dc.b $00,$E3,$00,$E7,$00,$EA,$00,$ED,$00,$F0,$00,$F3,$00,$F6,$00,$F9	; $013A34 data
	dc.b $00,$FC,$00,$FF,$00,$FF,$01,$02,$01,$05,$00,$B4,$00,$B4,$FD,$2C	; $013A44 data
	dc.b $01,$08,$01,$0B,$01,$0F,$01,$12	; $013A54 data
AniKnuckles2P:
	dc.b $00,$48,$00,$4E,$00,$54,$00,$5A,$00,$66,$00,$6C,$00,$6C,$00,$6C	; $013A5C data
	dc.b $00,$87,$00,$8A,$00,$6C,$00,$6C,$00,$6C,$00,$8E,$00,$95,$00,$98	; $013A6C data
	dc.b $00,$9B,$00,$9F,$00,$A2,$00,$A5,$00,$A8,$00,$AB,$00,$AE,$00,$B1	; $013A7C data
	dc.b $00,$B4,$00,$B7,$00,$B7,$00,$BA,$00,$BD,$00,$6C,$00,$6C,$FC,$E4	; $013A8C data
	dc.b $00,$C0,$00,$C3,$00,$C7,$00,$CA	; $013A9C data
AniSonic2P00:
	dc.b $FF,$01,$02,$03,$02,$FF	; $013AA4 data
AniSonic2P01:
	dc.b $FF,$0D,$0E,$FF,$FF,$FF	; $013AAA data
AniSonic2P02:
	dc.b $FE,$29,$28,$2A,$28,$FF	; $013AB0 data
AniSonic2P03:
	dc.b $FE,$29,$28,$2A,$28,$FF	; $013AB6 data
AniSonic2P04:
	dc.b $FD,$25,$26,$FF,$FF,$FF	; $013ABC data
AniKnuckles2P04:
	dc.b $FD,$25,$26,$27,$26,$FF	; $013AC2 data
AniSonic2P05:
	dc.b $07,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1C,$1C,$1C,$1C,$1C,$1C,$1D	; $013AC8 data
	dc.b $1E,$1D,$1E,$1D,$1E,$1D,$1E,$1D,$1E,$FE,$10	; $013AD8 data
AniSonic2P08:
	dc.b $05,$2B,$FF	; $013AE3 data
AniSonic2P09:
	dc.b $00,$23,$24,$FF	; $013AE6 data
AniSonic2P0D:
	dc.b $05,$22,$22,$22,$22,$FD,$00	; $013AEA data
AniSonic2P0E:
	dc.b $07,$15,$FF	; $013AF1 data
AniSonic2P0F:
	dc.b $07,$15,$FF	; $013AF4 data
AniSonic2P10:
	dc.b $2F,$15,$FD,$00	; $013AF7 data
AniSonic2P11:
	dc.b $01,$15,$FF	; $013AFB data
AniSonic2P12:
	dc.b $0F,$15,$FF	; $013AFE data
AniSonic2P13:
	dc.b $0F,$1F,$FF	; $013B01 data
AniSonic2P14:
	dc.b $13,$15,$FF	; $013B04 data
AniSonic2P15:
	dc.b $0B,$15,$FF	; $013B07 data
AniSonic2P16:
	dc.b $20,$20,$FF	; $013B0A data
AniSonic2P17:
	dc.b $20,$20,$FF	; $013B0D data
AniSonic2P18:
	dc.b $20,$20,$FF	; $013B10 data
AniSonic2P1A:
	dc.b $40,$21,$FF	; $013B13 data
AniSonic2P1B:
	dc.b $09,$21,$FF	; $013B16 data
AniSonic2P1C:
	dc.b $77,$00,$FF	; $013B19 data
AniSonic2P20:
	dc.b $09,$1B,$FF	; $013B1C data
AniSonic2P21:
	dc.b $03,$1B,$FD,$00	; $013B1F data
AniSonic2P22:
	dc.b $0B,$1B,$FF	; $013B23 data
AniSonic2P23:
	dc.b $0B,$1B,$FF,$00	; $013B26 data
SonicKnuckles2P_Load_PLC:
	moveq	#$0,d0	; $013B2A
	move.b	$22(a0),d0	; $013B2C
	lea	($1C54AA).l,a2	; $013B30
	move.l	#$337780,d6	; $013B36
	tst.b	$38(a0)	; $013B3C
	beq.s	loc_013B4E	; $013B40
	lea	($1C5B5E).l,a2	; $013B42
	move.l	#$33DB60,d6	; $013B48
loc_013B4E:
	add.w	d0,d0	; $013B4E
	adda.w	$0(a2,d0.w),a2	; $013B50
	move.w	(a2)+,d5	; $013B54
	subq.w	#1,d5	; $013B56
	bmi.s	locret_013B90	; $013B58
	move.w	#$D000,d4	; $013B5A
	cmpa.w	#$B000,a0	; $013B5E
	beq.s	loc_013B68	; $013B62
	move.w	#$D400,d4	; $013B64
loc_013B68:
	moveq	#$0,d1	; $013B68
	move.w	(a2)+,d1	; $013B6A
	move.w	d1,d3	; $013B6C
	lsr.w	#8,d3	; $013B6E
	andi.w	#$F0,d3	; $013B70
	addi.w	#$10,d3	; $013B74
	andi.w	#$FFF,d1	; $013B78
	lsl.l	#5,d1	; $013B7C
	add.l	d6,d1	; $013B7E
	move.w	d4,d2	; $013B80
	add.w	d3,d4	; $013B82
	add.w	d3,d4	; $013B84
	jsr	(Process_DMA_Queue).l	; $013B86
	dbf	d5,loc_013B68	; $013B8C
locret_013B90:
	rts	; $013B90

 if * <> $13B92
  fatal "Section size changed: General/Sprites/Sonic/Code.asm"
 endif
