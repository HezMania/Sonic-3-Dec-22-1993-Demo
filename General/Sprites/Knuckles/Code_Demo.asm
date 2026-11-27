; ROM $016C36-$018286 (end exclusive)
 if * <> $16C36
  fatal "Section start moved: General/Sprites/Knuckles/Code_Demo.asm"
 endif

; Additional player object absent from standalone retail Sonic 3.
; Most shared-routine names are ancestry hints, not original Sega symbols.
; Flight input: $1794C; vertical update: $17060; horizontal: $170D8.
; Original mapping/DPLC/art pointers include addresses outside this 1 MiB ROM.
; This preservation build retains those references unchanged.

Obj_DemoKnuckles:
	lea	(MAX_SPEED).w,a4	; $016C36
	lea	(DISTANCE_FROM_TOP).w,a5	; $016C3A
	lea	(DUST).w,a6	; $016C3E
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $016C42
	beq.s	DemoKnuckles_Normal	; $016C46
	cmpi.b	#$1,(DEBUG_PLACEMENT_TYPE).w	; $016C48
	beq.s	DemoKnuckles_JmpTo_DebugMode_016C7A	; $016C4E
	btst	#$4,(CTRL_1_PRESSED).w	; $016C50
	beq.s	loc_016C5E	; $016C56
	move.w	#$0,(DEBUG_PLACEMENT_ROUTINE).w	; $016C58
loc_016C5E:
	addq.b	#1,$22(a0)	; $016C5E
	cmpi.b	#$FA,$22(a0)	; $016C62
	bcs.s	loc_016C70	; $016C68
	move.b	#$0,$22(a0)	; $016C6A
loc_016C70:
	bsr.w	DemoKnuckles_Load_PLC	; $016C70
	jmp	(Draw_Sprite_01A5CE).l	; $016C74
DemoKnuckles_JmpTo_DebugMode_016C7A:
	jmp	(Data_05CA74).l ; unresolved original control target $05CA74	; $016C7A
DemoKnuckles_Normal:
	moveq	#$0,d0	; $016C80
	move.b	$5(a0),d0	; $016C82
	move.w	DemoKnuckles_Index(pc,d0.w),d1	; $016C86
	jmp	DemoKnuckles_Index(pc,d1.w)	; $016C8A
DemoKnuckles_Index:
	dc.w DemoKnuckles_Init-DemoKnuckles_Index	; $016C8E
	dc.w DemoKnuckles_Control-DemoKnuckles_Index	; $016C90
	dc.w loc_017CC4-DemoKnuckles_Index	; $016C92
	dc.w loc_017D80-DemoKnuckles_Index	; $016C94
	dc.w loc_017DB2-DemoKnuckles_Index	; $016C96
	dc.w loc_017DC6-DemoKnuckles_Index	; $016C98
	dc.w loc_017DE2-DemoKnuckles_Index	; $016C9A
DemoKnuckles_Init:
	addq.b	#2,$5(a0)	; $016C9C
	move.b	#$13,$1E(a0)	; $016CA0
	move.b	#$9,$1F(a0)	; $016CA6
	move.b	#$13,$44(a0)	; $016CAC
	move.b	#$9,$45(a0)	; $016CB2
	move.l	#$11FD40,$C(a0)	; $016CB8
	move.w	#$100,$8(a0)	; $016CC0
	move.b	#$18,$7(a0)	; $016CC6
	move.b	#$18,$6(a0)	; $016CCC
	move.b	#$4,$4(a0)	; $016CD2
	move.b	#$2,$38(a0)	; $016CD8
	move.w	#$600,(a4)	; $016CDE
	move.w	#$C,$2(a4)	; $016CE2
	move.w	#$80,$4(a4)	; $016CE8
	tst.b	(LAST_STAR_POST_HIT).w	; $016CEE
	bne.s	DemoKnuckles_Sonic_Init_Continued_016D26	; $016CF2
	move.w	#$680,$A(a0)	; $016CF4
	move.b	#$C,$46(a0)	; $016CFA
	move.b	#$D,$47(a0)	; $016D00
	cmpi.b	#$2,(SPECIAL_BONUS_ENTRY_FLAG).w	; $016D06
	beq.s	DemoKnuckles_Sonic_Init_Continued_016D26	; $016D0C
	move.w	$10(a0),(SAVED_X_POS).w	; $016D0E
	move.w	$14(a0),(SAVED_Y_POS).w	; $016D14
	move.w	$A(a0),(SAVED_ART_TILE).w	; $016D1A
	move.w	$46(a0),(SAVED_SOLID_BITS).w	; $016D20
DemoKnuckles_Sonic_Init_Continued_016D26:
	move.b	#$0,$30(a0)	; $016D26
	move.b	#$4,$31(a0)	; $016D2C
	move.b	#$0,(SUPER_SONIC_KNUX_FLAG).w	; $016D32
	move.b	#$1E,$2C(a0)	; $016D38
	subi.w	#$20,$10(a0)	; $016D3E
	addi.w	#$4,$14(a0)	; $016D44
	jsr	(Reset_Player_Position_Array).l	; $016D4A
	addi.w	#$20,$10(a0)	; $016D50
	subi.w	#$4,$14(a0)	; $016D56
	rts	; $016D5C
DemoKnuckles_Control:
	tst.w	($FFFFFFFA).w	; $016D5E
	beq.s	loc_016D86	; $016D62
	btst	#$4,(CTRL_1_PRESSED).w	; $016D64
	beq.s	loc_016D86	; $016D6A
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $016D6C
	clr.b	(CTRL_1_LOCKED).w	; $016D72
	btst	#$5,(CTRL_1_HELD).w	; $016D76
	beq.s	locret_016D84	; $016D7C
	move.w	#$2,(DEBUG_PLACEMENT_ROUTINE).w	; $016D7E
locret_016D84:
	rts	; $016D84
loc_016D86:
	tst.b	(CTRL_1_LOCKED).w	; $016D86
	bne.s	loc_016D92	; $016D8A
	move.w	(CTRL_1_HELD).w,(CTRL_1_HELD_LOGICAL).w	; $016D8C
loc_016D92:
	btst	#$0,$2E(a0)	; $016D92
	beq.s	loc_016DA2	; $016D98
	move.b	#$0,$2F(a0)	; $016D9A
	bra.s	loc_016DBC	; $016DA0
loc_016DA2:
	movem.l	a4/a5/a6,-(a7)	; $016DA2
	moveq	#$0,d0	; $016DA6
	move.b	$2A(a0),d0	; $016DA8
	andi.w	#$6,d0	; $016DAC
	move.w	DemoKnuckles_MovementIndex(pc,d0.w),d1	; $016DB0
	jsr	DemoKnuckles_MovementIndex(pc,d1.w)	; $016DB4
	movem.l	(a7)+,a4/a5/a6	; $016DB8
loc_016DBC:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $016DBC
	bne.s	loc_016DCC	; $016DC2
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $016DC4
	and.w	d0,$14(a0)	; $016DC8
loc_016DCC:
	bsr.s	DemoKnuckles_Sonic_Display_016E1E	; $016DCC
	bsr.w	Sonic_RecordPos	; $016DCE
	bsr.w	DemoKnuckles_Sonic_Water_016EC2	; $016DD2
	move.b	(PRIMARY_ANGLE).w,$3A(a0)	; $016DD6
	move.b	(SECONDARY_ANGLE).w,$3B(a0)	; $016DDC
	tst.b	(WINDTUNNEL_FLAG).w	; $016DE2
	beq.s	loc_016DF4	; $016DE6
	tst.b	$20(a0)	; $016DE8
	bne.s	loc_016DF4	; $016DEC
	move.b	$21(a0),$20(a0)	; $016DEE
loc_016DF4:
	btst	#$1,$2E(a0)	; $016DF4
	bne.s	loc_016E04	; $016DFA
	bsr.w	loc_017E1C	; $016DFC
	bsr.w	DemoKnuckles_Load_PLC	; $016E00
loc_016E04:
	move.b	$2E(a0),d0	; $016E04
	andi.b	#$A0,d0	; $016E08
	bne.s	locret_016E14	; $016E0C
	jsr	(TouchResponse).l	; $016E0E
locret_016E14:
	rts	; $016E14
DemoKnuckles_MovementIndex:
	dc.w DemoKnuckles_MdNormal-DemoKnuckles_MovementIndex	; $016E16
	dc.w DemoKnuckles_MdAir-DemoKnuckles_MovementIndex	; $016E18
	dc.w DemoKnuckles_MdRoll-DemoKnuckles_MovementIndex	; $016E1A
	dc.w DemoKnuckles_MdJump-DemoKnuckles_MovementIndex	; $016E1C
DemoKnuckles_Sonic_Display_016E1E:
	move.b	$34(a0),d0	; $016E1E
	beq.s	loc_016E2C	; $016E22
	subq.b	#1,$34(a0)	; $016E24
	lsr.b	#3,d0	; $016E28
	bcc.s	loc_016E32	; $016E2A
loc_016E2C:
	jsr	(Draw_Sprite_01A5CE).l	; $016E2C
loc_016E32:
	btst	#$1,$2B(a0)	; $016E32
	beq.s	DemoKnuckles_Sonic_ChkShoes_016E6E	; $016E38
	tst.b	$35(a0)	; $016E3A
	beq.s	DemoKnuckles_Sonic_ChkShoes_016E6E	; $016E3E
	move.b	($FFFFFE05).w,d0	; $016E40
	andi.b	#$7,d0	; $016E44
	bne.s	DemoKnuckles_Sonic_ChkShoes_016E6E	; $016E48
	subq.b	#1,$35(a0)	; $016E4A
	bne.s	DemoKnuckles_Sonic_ChkShoes_016E6E	; $016E4E
	tst.b	(BOSS_FLAG).w	; $016E50
	bne.s	DemoKnuckles_Sonic_RmvInvin_016E68	; $016E54
	cmpi.b	#$C,$2C(a0)	; $016E56
	bcs.s	DemoKnuckles_Sonic_RmvInvin_016E68	; $016E5C
	move.w	(CURRENT_MUSIC).w,d0	; $016E5E
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $016E62
DemoKnuckles_Sonic_RmvInvin_016E68:
	bclr	#$1,$2B(a0)	; $016E68
DemoKnuckles_Sonic_ChkShoes_016E6E:
	btst	#$2,$2B(a0)	; $016E6E
	beq.s	DemoKnuckles_Sonic_ExitChk_016EC0	; $016E74
	tst.b	$36(a0)	; $016E76
	beq.s	DemoKnuckles_Sonic_ExitChk_016EC0	; $016E7A
	move.b	($FFFFFE05).w,d0	; $016E7C
	andi.b	#$7,d0	; $016E80
	bne.s	DemoKnuckles_Sonic_ExitChk_016EC0	; $016E84
	subq.b	#1,$36(a0)	; $016E86
	bne.s	DemoKnuckles_Sonic_ExitChk_016EC0	; $016E8A
	move.w	#$600,(a4)	; $016E8C
	move.w	#$C,$2(a4)	; $016E90
	move.w	#$80,$4(a4)	; $016E96
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $016E9C
	beq.s	loc_016EB2	; $016EA0
	move.w	#$A00,(a4)	; $016EA2
	move.w	#$30,$2(a4)	; $016EA6
	move.w	#$100,$4(a4)	; $016EAC
loc_016EB2:
	bclr	#$2,$2B(a0)	; $016EB2
	moveq	#$0,d0	; $016EB8
	jmp	(loc_00164C).l	; $016EBA
DemoKnuckles_Sonic_ExitChk_016EC0:
	rts	; $016EC0
DemoKnuckles_Sonic_Water_016EC2:
	tst.b	(WATER_FLAG).w	; $016EC2
	bne.s	DemoKnuckles_Sonic_InWater_016ECA	; $016EC6
locret_016EC8:
	rts	; $016EC8
DemoKnuckles_Sonic_InWater_016ECA:
	move.w	(WATER_LEVEL).w,d0	; $016ECA
	cmp.w	$14(a0),d0	; $016ECE
	bge.s	DemoKnuckles_Sonic_OutWater_016F42	; $016ED2
	bset	#$6,$2A(a0)	; $016ED4
	bne.s	locret_016EC8	; $016EDA
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $016EDC
	movea.l	a0,a1	; $016EE0
	bsr.w	Player_ResetAirTimer	; $016EE2
	move.l	#$18286,(BREATHING_BUBBLES).w	; $016EE6
	move.b	#$81,($FFFFCB58).w	; $016EEE
	move.l	a0,($FFFFCB6C).w	; $016EF4
	move.w	#$300,(a4)	; $016EF8
	move.w	#$6,$2(a4)	; $016EFC
	move.w	#$40,$4(a4)	; $016F02
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $016F08
	beq.s	loc_016F1E	; $016F0C
	move.w	#$500,(a4)	; $016F0E
	move.w	#$18,$2(a4)	; $016F12
	move.w	#$80,$4(a4)	; $016F18
loc_016F1E:
	tst.b	$2E(a0)	; $016F1E
	bne.s	locret_016EC8	; $016F22
	asr.w	$18(a0)	; $016F24
	asr.w	$1A(a0)	; $016F28
	asr.w	$1A(a0)	; $016F2C
	beq.s	locret_016EC8	; $016F30
	move.w	#$100,$20(a6)	; $016F32
	move.w	#$39,d0	; $016F38
	jmp	(loc_00160A).l	; $016F3C
DemoKnuckles_Sonic_OutWater_016F42:
	bclr	#$6,$2A(a0)	; $016F42
	beq.w	locret_016EC8	; $016F48
	addq.b	#1,(WATER_ENTERED_COUNTER).w	; $016F4C
	movea.l	a0,a1	; $016F50
	bsr.w	Player_ResetAirTimer	; $016F52
	move.w	#$600,(a4)	; $016F56
	move.w	#$C,$2(a4)	; $016F5A
	move.w	#$80,$4(a4)	; $016F60
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $016F66
	beq.s	loc_016F7C	; $016F6A
	move.w	#$A00,(a4)	; $016F6C
	move.w	#$30,$2(a4)	; $016F70
	move.w	#$100,$4(a4)	; $016F76
loc_016F7C:
	cmpi.b	#$4,$5(a0)	; $016F7C
	beq.s	loc_016F98	; $016F82
	tst.b	$2E(a0)	; $016F84
	bne.s	loc_016F98	; $016F88
	move.w	$1A(a0),d0	; $016F8A
	cmpi.w	#$FC00,d0	; $016F8E
	blt.s	loc_016F98	; $016F92
	asl.w	$1A(a0)	; $016F94
loc_016F98:
	cmpi.b	#$1C,$20(a0)	; $016F98
	beq.w	locret_016EC8	; $016F9E
	tst.w	$1A(a0)	; $016FA2
	beq.w	locret_016EC8	; $016FA6
	move.w	#$100,$20(a6)	; $016FAA
	cmpi.w	#$F000,$1A(a0)	; $016FB0
	bgt.s	loc_016FBE	; $016FB6
	move.w	#$F000,$1A(a0)	; $016FB8
loc_016FBE:
	move.w	#$39,d0	; $016FBE
	jmp	(loc_00160A).l	; $016FC2
DemoKnuckles_MdNormal:
	bsr.w	DemoKnuckles_Sonic_Spindash_0179DA	; $016FC8
	bsr.w	DemoKnuckles_Sonic_Jump_01783E	; $016FCC
	bsr.w	DemoKnuckles_Player_SlopeResist_017B7E	; $016FD0
	bsr.w	DemoKnuckles_Sonic_Move_0171A6	; $016FD4
	bsr.w	DemoKnuckles_Sonic_Roll_0177D8	; $016FD8
	bsr.w	Player_LevelBound	; $016FDC
	jsr	(MoveSprite2_01A5A4).l	; $016FE0
	bsr.w	Player_AnglePos	; $016FE6
	bsr.w	DemoKnuckles_Player_SlopeRepel_017C02	; $016FEA
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $016FEE
	beq.s	locret_017012	; $016FF2
	bsr.w	sub_0108D0	; $016FF4
	tst.w	d1	; $016FF8
	bmi.w	Kill_Character	; $016FFA
	movem.l	a4/a5/a6,-(a7)	; $016FFE
	bsr.w	CheckLeftWallDist	; $017002
	movem.l	(a7)+,a4/a5/a6	; $017006
	tst.w	d1	; $01700A
	bpl.s	locret_017012	; $01700C
	sub.w	d1,$10(a0)	; $01700E
locret_017012:
	rts	; $017012
DemoKnuckles_MdAir:
	tst.b	$2F(a0)	; $017014
	bne.s	loc_017044	; $017018
	bsr.w	DemoKnuckles_Sonic_JumpHeight_017908	; $01701A
	bsr.w	DemoKnuckles_Sonic_ChgJumpDir_017748	; $01701E
	bsr.w	Player_LevelBound	; $017022
	jsr	(MoveSprite_01A584).l	; $017026
	btst	#$6,$2A(a0)	; $01702C
	beq.s	loc_01703A	; $017032
	subi.w	#$28,$1A(a0)	; $017034
loc_01703A:
	bsr.w	DemoKnuckles_Player_JumpAngle_017C64	; $01703A
	bsr.w	Sonic_DoLevelCollision	; $01703E
	rts	; $017042
loc_017044:
	bsr.w	DemoKnuckles_FlightVertical	; $017044
	bsr.w	DemoKnuckles_FlightHorizontal	; $017048
	bsr.w	Player_LevelBound	; $01704C
	jsr	(MoveSprite2_01A5A4).l	; $017050
	bsr.w	DemoKnuckles_Player_JumpAngle_017C64	; $017056
	bsr.w	Sonic_DoLevelCollision	; $01705A
	rts	; $01705E
DemoKnuckles_FlightVertical:
	cmpi.b	#$1,$2F(a0)	; $017060
	beq.s	loc_01708A	; $017066
	cmpi.w	#$FF00,$1A(a0)	; $017068
	blt.s	loc_017082	; $01706E
	subi.w	#$20,$1A(a0)	; $017070
	addq.b	#1,$2F(a0)	; $017076
	cmpi.b	#$20,$2F(a0)	; $01707A
	bne.s	loc_017088	; $017080
loc_017082:
	move.b	#$1,$2F(a0)	; $017082
loc_017088:
	bra.s	loc_0170B6	; $017088
loc_01708A:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $01708A
	andi.b	#$70,d0	; $01708E
	beq.s	loc_0170B0	; $017092
	cmpi.w	#$FF00,$1A(a0)	; $017094
	blt.s	loc_0170B0	; $01709A
	btst	#$6,$2A(a0)	; $01709C
	beq.s	loc_0170AA	; $0170A2
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $0170A4
	bne.s	loc_0170B0	; $0170A8
loc_0170AA:
	move.b	#$2,$2F(a0)	; $0170AA
loc_0170B0:
	addi.w	#$8,$1A(a0)	; $0170B0
loc_0170B6:
	move.w	(CAMERA_MIN_Y_POS).w,d0	; $0170B6
	addi.w	#$10,d0	; $0170BA
	cmp.w	$14(a0),d0	; $0170BE
	blt.s	loc_0170D0	; $0170C2
	tst.w	$1A(a0)	; $0170C4
	bpl.s	loc_0170D0	; $0170C8
	move.w	#$0,$1A(a0)	; $0170CA
loc_0170D0:
	move.b	#$20,$20(a0)	; $0170D0
	rts	; $0170D6
DemoKnuckles_FlightHorizontal:
	move.w	(a4),d6	; $0170D8
	move.w	$2(a4),d5	; $0170DA
	asl.w	#1,d5	; $0170DE
	move.w	$1C(a0),d0	; $0170E0
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $0170E4
	beq.s	loc_017104	; $0170EA
	bset	#$0,$2A(a0)	; $0170EC
	sub.w	d5,d0	; $0170F2
	move.w	d6,d1	; $0170F4
	neg.w	d1	; $0170F6
	cmp.w	d1,d0	; $0170F8
	bgt.s	loc_017104	; $0170FA
	add.w	d5,d0	; $0170FC
	cmp.w	d1,d0	; $0170FE
	ble.s	loc_017104	; $017100
	move.w	d1,d0	; $017102
loc_017104:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $017104
	beq.s	loc_017120	; $01710A
	bclr	#$0,$2A(a0)	; $01710C
	add.w	d5,d0	; $017112
	cmp.w	d6,d0	; $017114
	blt.s	loc_017120	; $017116
	sub.w	d5,d0	; $017118
	cmp.w	d6,d0	; $01711A
	bge.s	loc_017120	; $01711C
	move.w	d6,d0	; $01711E
loc_017120:
	move.w	d0,$1C(a0)	; $017120
DemoKnuckles_Sonic_Jump_ResetScr_017124:
	cmpi.w	#$60,(a5)	; $017124
	beq.s	loc_017130	; $017128
	bcc.s	loc_01712E	; $01712A
	addq.w	#4,(a5)	; $01712C
loc_01712E:
	subq.w	#2,(a5)	; $01712E
loc_017130:
	rts	; $017130
DemoKnuckles_MdRoll:
	tst.b	$3D(a0)	; $017132
	bne.s	loc_01713C	; $017136
	bsr.w	DemoKnuckles_Sonic_Jump_01783E	; $017138
loc_01713C:
	bsr.w	DemoKnuckles_Player_RollRepel_017BC6	; $01713C
	bsr.w	DemoKnuckles_Sonic_RollSpeed_01761C	; $017140
	bsr.w	Player_LevelBound	; $017144
	jsr	(MoveSprite2_01A5A4).l	; $017148
	bsr.w	Player_AnglePos	; $01714E
	bsr.w	DemoKnuckles_Player_SlopeRepel_017C02	; $017152
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $017156
	beq.s	locret_01717A	; $01715A
	bsr.w	sub_0108D0	; $01715C
	tst.w	d1	; $017160
	bmi.w	Kill_Character	; $017162
	movem.l	a4/a5/a6,-(a7)	; $017166
	bsr.w	CheckLeftWallDist	; $01716A
	movem.l	(a7)+,a4/a5/a6	; $01716E
	tst.w	d1	; $017172
	bpl.s	locret_01717A	; $017174
	sub.w	d1,$10(a0)	; $017176
locret_01717A:
	rts	; $01717A
DemoKnuckles_MdJump:
	bsr.w	DemoKnuckles_Sonic_JumpHeight_017908	; $01717C
	bsr.w	DemoKnuckles_Sonic_ChgJumpDir_017748	; $017180
	bsr.w	Player_LevelBound	; $017184
	jsr	(MoveSprite_01A584).l	; $017188
	btst	#$6,$2A(a0)	; $01718E
	beq.s	loc_01719C	; $017194
	subi.w	#$28,$1A(a0)	; $017196
loc_01719C:
	bsr.w	DemoKnuckles_Player_JumpAngle_017C64	; $01719C
	bsr.w	Sonic_DoLevelCollision	; $0171A0
	rts	; $0171A4
DemoKnuckles_Sonic_Move_0171A6:
	move.w	(a4),d6	; $0171A6
	move.w	$2(a4),d5	; $0171A8
	move.w	$4(a4),d4	; $0171AC
	tst.b	$2B(a0)	; $0171B0
	bmi.w	loc_017460	; $0171B4
	tst.w	$32(a0)	; $0171B8
	bne.w	loc_017416	; $0171BC
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $0171C0
	beq.s	DemoKnuckles_Sonic_NotLeft_0171CC	; $0171C6
	bsr.w	sub_01750A	; $0171C8
DemoKnuckles_Sonic_NotLeft_0171CC:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $0171CC
	beq.s	DemoKnuckles_Sonic_NotRight_0171D8	; $0171D2
	bsr.w	sub_017596	; $0171D4
DemoKnuckles_Sonic_NotRight_0171D8:
	move.b	$26(a0),d0	; $0171D8
	addi.b	#$20,d0	; $0171DC
	andi.b	#$C0,d0	; $0171E0
	bne.w	loc_017416	; $0171E4
	tst.w	$1C(a0)	; $0171E8
	bne.w	loc_017416	; $0171EC
	bclr	#$5,$2A(a0)	; $0171F0
	move.b	#$5,$20(a0)	; $0171F6
	btst	#$3,$2A(a0)	; $0171FC
	beq.w	DemoKnuckles_Sonic_Balance_0172CA	; $017202
	movea.w	$42(a0),a1	; $017206
	tst.b	$2A(a1)	; $01720A
	bmi.w	loc_0173C2	; $01720E
	moveq	#$0,d1	; $017212
	move.b	$7(a1),d1	; $017214
	move.w	d1,d2	; $017218
	add.w	d2,d2	; $01721A
	subq.w	#2,d2	; $01721C
	add.w	$10(a0),d1	; $01721E
	sub.w	$10(a1),d1	; $017222
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $017226
	bne.w	DemoKnuckles_SuperSonic_Balance_01723C	; $01722A
	cmpi.w	#$2,d1	; $01722E
	blt.s	DemoKnuckles_Sonic_BalanceOnObjLeft_01728C	; $017232
	cmp.w	d2,d1	; $017234
	bge.s	DemoKnuckles_Sonic_BalanceOnObjRight_01724E	; $017236
	bra.w	loc_0173C2	; $017238
DemoKnuckles_SuperSonic_Balance_01723C:
	cmpi.w	#$2,d1	; $01723C
	blt.w	loc_0173B4	; $017240
	cmp.w	d2,d1	; $017244
	bge.w	loc_0173A4	; $017246
	bra.w	loc_0173C2	; $01724A
DemoKnuckles_Sonic_BalanceOnObjRight_01724E:
	btst	#$0,$2A(a0)	; $01724E
	bne.s	loc_01726E	; $017254
	move.b	#$6,$20(a0)	; $017256
	addq.w	#6,d2	; $01725C
	cmp.w	d2,d1	; $01725E
	blt.w	loc_017416	; $017260
	move.b	#$C,$20(a0)	; $017264
	bra.w	loc_017416	; $01726A
loc_01726E:
	bclr	#$0,$2A(a0)	; $01726E
	move.b	#$6,$20(a0)	; $017274
	addq.w	#6,d2	; $01727A
	cmp.w	d2,d1	; $01727C
	blt.w	loc_017416	; $01727E
	move.b	#$C,$20(a0)	; $017282
	bra.w	loc_017416	; $017288
DemoKnuckles_Sonic_BalanceOnObjLeft_01728C:
	btst	#$0,$2A(a0)	; $01728C
	beq.s	loc_0172AC	; $017292
	move.b	#$6,$20(a0)	; $017294
	cmpi.w	#$FFFC,d1	; $01729A
	bge.w	loc_017416	; $01729E
	move.b	#$C,$20(a0)	; $0172A2
	bra.w	loc_017416	; $0172A8
loc_0172AC:
	bset	#$0,$2A(a0)	; $0172AC
	move.b	#$6,$20(a0)	; $0172B2
	cmpi.w	#$FFFC,d1	; $0172B8
	bge.w	loc_017416	; $0172BC
	move.b	#$C,$20(a0)	; $0172C0
	bra.w	loc_017416	; $0172C6
DemoKnuckles_Sonic_Balance_0172CA:
	jsr	(ChkFloorEdge).l	; $0172CA
	cmpi.w	#$C,d1	; $0172D0
	blt.w	loc_0173C2	; $0172D4
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $0172D8
	bne.w	loc_01739C	; $0172DC
	cmpi.b	#$3,$3A(a0)	; $0172E0
	bne.s	loc_01733E	; $0172E6
	btst	#$0,$2A(a0)	; $0172E8
	bne.s	loc_017314	; $0172EE
	move.b	#$6,$20(a0)	; $0172F0
	move.w	$10(a0),d3	; $0172F6
	subq.w	#6,d3	; $0172FA
	jsr	(ChkFloorEdge_Part2).l	; $0172FC
	cmpi.w	#$C,d1	; $017302
	blt.w	loc_017416	; $017306
	move.b	#$C,$20(a0)	; $01730A
	bra.w	loc_017416	; $017310
loc_017314:
	bclr	#$0,$2A(a0)	; $017314
	move.b	#$6,$20(a0)	; $01731A
	move.w	$10(a0),d3	; $017320
	subq.w	#6,d3	; $017324
	jsr	(ChkFloorEdge_Part2).l	; $017326
	cmpi.w	#$C,d1	; $01732C
	blt.w	loc_017416	; $017330
	move.b	#$C,$20(a0)	; $017334
	bra.w	loc_017416	; $01733A
loc_01733E:
	cmpi.b	#$3,$3B(a0)	; $01733E
	bne.s	loc_0173C2	; $017344
	btst	#$0,$2A(a0)	; $017346
	beq.s	loc_017372	; $01734C
	move.b	#$6,$20(a0)	; $01734E
	move.w	$10(a0),d3	; $017354
	addq.w	#6,d3	; $017358
	jsr	(ChkFloorEdge_Part2).l	; $01735A
	cmpi.w	#$C,d1	; $017360
	blt.w	loc_017416	; $017364
	move.b	#$C,$20(a0)	; $017368
	bra.w	loc_017416	; $01736E
loc_017372:
	bset	#$0,$2A(a0)	; $017372
	move.b	#$6,$20(a0)	; $017378
	move.w	$10(a0),d3	; $01737E
	addq.w	#6,d3	; $017382
	jsr	(ChkFloorEdge_Part2).l	; $017384
	cmpi.w	#$C,d1	; $01738A
	blt.w	loc_017416	; $01738E
	move.b	#$C,$20(a0)	; $017392
	bra.w	loc_017416	; $017398
loc_01739C:
	cmpi.b	#$3,$3A(a0)	; $01739C
	bne.s	loc_0173AC	; $0173A2
loc_0173A4:
	bclr	#$0,$2A(a0)	; $0173A4
	bra.s	loc_0173BA	; $0173AA
loc_0173AC:
	cmpi.b	#$3,$3B(a0)	; $0173AC
	bne.s	loc_0173C2	; $0173B2
loc_0173B4:
	bset	#$0,$2A(a0)	; $0173B4
loc_0173BA:
	move.b	#$6,$20(a0)	; $0173BA
	bra.s	loc_017416	; $0173C0
loc_0173C2:
	btst	#$0,(CTRL_1_HELD_LOGICAL).w	; $0173C2
	beq.s	loc_0173EC	; $0173C8
	move.b	#$7,$20(a0)	; $0173CA
	addq.b	#1,$39(a0)	; $0173D0
	cmpi.b	#$78,$39(a0)	; $0173D4
	bcs.s	loc_01741C	; $0173DA
	move.b	#$78,$39(a0)	; $0173DC
	cmpi.w	#$C8,(a5)	; $0173E2
	beq.s	loc_017428	; $0173E6
	addq.w	#2,(a5)	; $0173E8
	bra.s	loc_017428	; $0173EA
loc_0173EC:
	btst	#$1,(CTRL_1_HELD_LOGICAL).w	; $0173EC
	beq.s	loc_017416	; $0173F2
	move.b	#$8,$20(a0)	; $0173F4
	addq.b	#1,$39(a0)	; $0173FA
	cmpi.b	#$78,$39(a0)	; $0173FE
	bcs.s	loc_01741C	; $017404
	move.b	#$78,$39(a0)	; $017406
	cmpi.w	#$8,(a5)	; $01740C
	beq.s	loc_017428	; $017410
	subq.w	#2,(a5)	; $017412
	bra.s	loc_017428	; $017414
loc_017416:
	move.b	#$0,$39(a0)	; $017416
loc_01741C:
	cmpi.w	#$60,(a5)	; $01741C
	beq.s	loc_017428	; $017420
	bcc.s	loc_017426	; $017422
	addq.w	#4,(a5)	; $017424
loc_017426:
	subq.w	#2,(a5)	; $017426
loc_017428:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $017428
	beq.w	loc_017434	; $01742C
	move.w	#$C,d5	; $017430
loc_017434:
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $017434
	andi.b	#$C,d0	; $017438
	bne.s	loc_017460	; $01743C
	move.w	$1C(a0),d0	; $01743E
	beq.s	loc_017460	; $017442
	bmi.s	loc_017454	; $017444
	sub.w	d5,d0	; $017446
	bcc.s	loc_01744E	; $017448
	move.w	#$0,d0	; $01744A
loc_01744E:
	move.w	d0,$1C(a0)	; $01744E
	bra.s	loc_017460	; $017452
loc_017454:
	add.w	d5,d0	; $017454
	bcc.s	loc_01745C	; $017456
	move.w	#$0,d0	; $017458
loc_01745C:
	move.w	d0,$1C(a0)	; $01745C
loc_017460:
	move.b	$26(a0),d0	; $017460
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $017464
	muls.w	$1C(a0),d1	; $01746A
	asr.l	#8,d1	; $01746E
	move.w	d1,$18(a0)	; $017470
	muls.w	$1C(a0),d0	; $017474
	asr.l	#8,d0	; $017478
	move.w	d0,$1A(a0)	; $01747A
loc_01747E:
	btst	#$6,$2E(a0)	; $01747E
	bne.w	locret_017508	; $017484
	move.b	$26(a0),d0	; $017488
	addi.b	#$40,d0	; $01748C
	bmi.s	locret_017508	; $017490
	move.b	#$40,d1	; $017492
	tst.w	$1C(a0)	; $017496
	beq.s	locret_017508	; $01749A
	bmi.s	loc_0174A0	; $01749C
	neg.w	d1	; $01749E
loc_0174A0:
	move.b	$26(a0),d0	; $0174A0
	add.b	d1,d0	; $0174A4
	move.w	d0,-(a7)	; $0174A6
	bsr.w	sub_0106AE	; $0174A8
	move.w	(a7)+,d0	; $0174AC
	tst.w	d1	; $0174AE
	bpl.s	locret_017508	; $0174B0
	asl.w	#8,d1	; $0174B2
	addi.b	#$20,d0	; $0174B4
	andi.b	#$C0,d0	; $0174B8
	beq.s	loc_017504	; $0174BC
	cmpi.b	#$40,d0	; $0174BE
	beq.s	loc_0174EA	; $0174C2
	cmpi.b	#$80,d0	; $0174C4
	beq.s	loc_0174E4	; $0174C8
	add.w	d1,$18(a0)	; $0174CA
	move.w	#$0,$1C(a0)	; $0174CE
	btst	#$0,$2A(a0)	; $0174D4
	bne.s	locret_0174E2	; $0174DA
	bset	#$5,$2A(a0)	; $0174DC
locret_0174E2:
	rts	; $0174E2
loc_0174E4:
	sub.w	d1,$1A(a0)	; $0174E4
	rts	; $0174E8
loc_0174EA:
	sub.w	d1,$18(a0)	; $0174EA
	move.w	#$0,$1C(a0)	; $0174EE
	btst	#$0,$2A(a0)	; $0174F4
	beq.s	locret_0174E2	; $0174FA
	bset	#$5,$2A(a0)	; $0174FC
	rts	; $017502
loc_017504:
	add.w	d1,$1A(a0)	; $017504
locret_017508:
	rts	; $017508
sub_01750A:
	move.w	$1C(a0),d0	; $01750A
	beq.s	loc_017512	; $01750E
	bpl.s	loc_017544	; $017510
loc_017512:
	bset	#$0,$2A(a0)	; $017512
	bne.s	loc_017526	; $017518
	bclr	#$5,$2A(a0)	; $01751A
	move.b	#$1,$21(a0)	; $017520
loc_017526:
	sub.w	d5,d0	; $017526
	move.w	d6,d1	; $017528
	neg.w	d1	; $01752A
	cmp.w	d1,d0	; $01752C
	bgt.s	loc_017538	; $01752E
	add.w	d5,d0	; $017530
	cmp.w	d1,d0	; $017532
	ble.s	loc_017538	; $017534
	move.w	d1,d0	; $017536
loc_017538:
	move.w	d0,$1C(a0)	; $017538
	move.b	#$0,$20(a0)	; $01753C
	rts	; $017542
loc_017544:
	sub.w	d4,d0	; $017544
	bcc.s	loc_01754C	; $017546
	move.w	#$FF80,d0	; $017548
loc_01754C:
	move.w	d0,$1C(a0)	; $01754C
	move.b	$26(a0),d0	; $017550
	addi.b	#$20,d0	; $017554
	andi.b	#$C0,d0	; $017558
	bne.s	locret_017594	; $01755C
	cmpi.w	#$400,d0	; $01755E
	blt.s	locret_017594	; $017562
	tst.b	$2D(a0)	; $017564
	bmi.s	locret_017594	; $017568
	move.w	#$36,d0	; $01756A
	jsr	(loc_00160A).l	; $01756E
	move.b	#$D,$20(a0)	; $017574
	bclr	#$0,$2A(a0)	; $01757A
	cmpi.b	#$C,$2C(a0)	; $017580
	bcs.s	locret_017594	; $017586
	move.b	#$6,$5(a6)	; $017588
	move.b	#$15,$22(a6)	; $01758E
locret_017594:
	rts	; $017594
sub_017596:
	move.w	$1C(a0),d0	; $017596
	bmi.s	loc_0175CA	; $01759A
	bclr	#$0,$2A(a0)	; $01759C
	beq.s	loc_0175B0	; $0175A2
	bclr	#$5,$2A(a0)	; $0175A4
	move.b	#$1,$21(a0)	; $0175AA
loc_0175B0:
	add.w	d5,d0	; $0175B0
	cmp.w	d6,d0	; $0175B2
	blt.s	loc_0175BE	; $0175B4
	sub.w	d5,d0	; $0175B6
	cmp.w	d6,d0	; $0175B8
	bge.s	loc_0175BE	; $0175BA
	move.w	d6,d0	; $0175BC
loc_0175BE:
	move.w	d0,$1C(a0)	; $0175BE
	move.b	#$0,$20(a0)	; $0175C2
	rts	; $0175C8
loc_0175CA:
	add.w	d4,d0	; $0175CA
	bcc.s	loc_0175D2	; $0175CC
	move.w	#$80,d0	; $0175CE
loc_0175D2:
	move.w	d0,$1C(a0)	; $0175D2
	move.b	$26(a0),d0	; $0175D6
	addi.b	#$20,d0	; $0175DA
	andi.b	#$C0,d0	; $0175DE
	bne.s	locret_01761A	; $0175E2
	cmpi.w	#$FC00,d0	; $0175E4
	bgt.s	locret_01761A	; $0175E8
	tst.b	$2D(a0)	; $0175EA
	bmi.s	locret_01761A	; $0175EE
	move.w	#$36,d0	; $0175F0
	jsr	(loc_00160A).l	; $0175F4
	move.b	#$D,$20(a0)	; $0175FA
	bset	#$0,$2A(a0)	; $017600
	cmpi.b	#$C,$2C(a0)	; $017606
	bcs.s	locret_01761A	; $01760C
	move.b	#$6,$5(a6)	; $01760E
	move.b	#$15,$22(a6)	; $017614
locret_01761A:
	rts	; $01761A
DemoKnuckles_Sonic_RollSpeed_01761C:
	move.w	(a4),d6	; $01761C
	asl.w	#1,d6	; $01761E
	move.w	$2(a4),d5	; $017620
	asr.w	#1,d5	; $017624
	move.w	#$20,d4	; $017626
	tst.b	$3D(a0)	; $01762A
	bmi.w	loc_0176C0	; $01762E
	tst.b	$2B(a0)	; $017632
	bmi.w	loc_0176C0	; $017636
	tst.w	$32(a0)	; $01763A
	bne.s	loc_017658	; $01763E
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $017640
	beq.s	loc_01764C	; $017646
	bsr.w	sub_017702	; $017648
loc_01764C:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $01764C
	beq.s	loc_017658	; $017652
	bsr.w	sub_017726	; $017654
loc_017658:
	move.w	$1C(a0),d0	; $017658
	beq.s	loc_01767A	; $01765C
	bmi.s	loc_01766E	; $01765E
	sub.w	d5,d0	; $017660
	bcc.s	loc_017668	; $017662
	move.w	#$0,d0	; $017664
loc_017668:
	move.w	d0,$1C(a0)	; $017668
	bra.s	loc_01767A	; $01766C
loc_01766E:
	add.w	d5,d0	; $01766E
	bcc.s	loc_017676	; $017670
	move.w	#$0,d0	; $017672
loc_017676:
	move.w	d0,$1C(a0)	; $017676
loc_01767A:
	tst.w	$1C(a0)	; $01767A
	bne.s	loc_0176C0	; $01767E
	tst.b	$3D(a0)	; $017680
	bne.s	loc_0176AE	; $017684
	bclr	#$2,$2A(a0)	; $017686
	move.b	$1E(a0),d0	; $01768C
	move.b	$44(a0),$1E(a0)	; $017690
	move.b	$45(a0),$1F(a0)	; $017696
	move.b	#$5,$20(a0)	; $01769C
	sub.b	$44(a0),d0	; $0176A2
	ext.w	d0	; $0176A6
	add.w	d0,$14(a0)	; $0176A8
	bra.s	loc_0176C0	; $0176AC
loc_0176AE:
	move.w	#$400,$1C(a0)	; $0176AE
	btst	#$0,$2A(a0)	; $0176B4
	beq.s	loc_0176C0	; $0176BA
	neg.w	$1C(a0)	; $0176BC
loc_0176C0:
	cmpi.w	#$60,(a5)	; $0176C0
	beq.s	loc_0176CC	; $0176C4
	bcc.s	loc_0176CA	; $0176C6
	addq.w	#4,(a5)	; $0176C8
loc_0176CA:
	subq.w	#2,(a5)	; $0176CA
loc_0176CC:
	move.b	$26(a0),d0	; $0176CC
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0176D0
	muls.w	$1C(a0),d0	; $0176D6
	asr.l	#8,d0	; $0176DA
	move.w	d0,$1A(a0)	; $0176DC
	muls.w	$1C(a0),d1	; $0176E0
	asr.l	#8,d1	; $0176E4
	cmpi.w	#$1000,d1	; $0176E6
	ble.s	loc_0176F0	; $0176EA
	move.w	#$1000,d1	; $0176EC
loc_0176F0:
	cmpi.w	#$F000,d1	; $0176F0
	bge.s	loc_0176FA	; $0176F4
	move.w	#$F000,d1	; $0176F6
loc_0176FA:
	move.w	d1,$18(a0)	; $0176FA
	bra.w	loc_01747E	; $0176FE
sub_017702:
	move.w	$1C(a0),d0	; $017702
	beq.s	loc_01770A	; $017706
	bpl.s	loc_017718	; $017708
loc_01770A:
	bset	#$0,$2A(a0)	; $01770A
	move.b	#$2,$20(a0)	; $017710
	rts	; $017716
loc_017718:
	sub.w	d4,d0	; $017718
	bcc.s	loc_017720	; $01771A
	move.w	#$FF80,d0	; $01771C
loc_017720:
	move.w	d0,$1C(a0)	; $017720
	rts	; $017724
sub_017726:
	move.w	$1C(a0),d0	; $017726
	bmi.s	loc_01773A	; $01772A
	bclr	#$0,$2A(a0)	; $01772C
	move.b	#$2,$20(a0)	; $017732
	rts	; $017738
loc_01773A:
	add.w	d4,d0	; $01773A
	bcc.s	loc_017742	; $01773C
	move.w	#$80,d0	; $01773E
loc_017742:
	move.w	d0,$1C(a0)	; $017742
	rts	; $017746
DemoKnuckles_Sonic_ChgJumpDir_017748:
	move.w	(a4),d6	; $017748
	move.w	$2(a4),d5	; $01774A
	asl.w	#1,d5	; $01774E
	btst	#$4,$2A(a0)	; $017750
	bne.s	DemoKnuckles_Sonic_Jump_ResetScr_01779C	; $017756
	move.w	$18(a0),d0	; $017758
	btst	#$2,(CTRL_1_HELD_LOGICAL).w	; $01775C
	beq.s	loc_01777C	; $017762
	bset	#$0,$2A(a0)	; $017764
	sub.w	d5,d0	; $01776A
	move.w	d6,d1	; $01776C
	neg.w	d1	; $01776E
	cmp.w	d1,d0	; $017770
	bgt.s	loc_01777C	; $017772
	add.w	d5,d0	; $017774
	cmp.w	d1,d0	; $017776
	ble.s	loc_01777C	; $017778
	move.w	d1,d0	; $01777A
loc_01777C:
	btst	#$3,(CTRL_1_HELD_LOGICAL).w	; $01777C
	beq.s	loc_017798	; $017782
	bclr	#$0,$2A(a0)	; $017784
	add.w	d5,d0	; $01778A
	cmp.w	d6,d0	; $01778C
	blt.s	loc_017798	; $01778E
	sub.w	d5,d0	; $017790
	cmp.w	d6,d0	; $017792
	bge.s	loc_017798	; $017794
	move.w	d6,d0	; $017796
loc_017798:
	move.w	d0,$18(a0)	; $017798
DemoKnuckles_Sonic_Jump_ResetScr_01779C:
	cmpi.w	#$60,(a5)	; $01779C
	beq.s	DemoKnuckles_Sonic_JumpPeakDecelerate_0177A8	; $0177A0
	bcc.s	loc_0177A6	; $0177A2
	addq.w	#4,(a5)	; $0177A4
loc_0177A6:
	subq.w	#2,(a5)	; $0177A6
DemoKnuckles_Sonic_JumpPeakDecelerate_0177A8:
	cmpi.w	#$FC00,$1A(a0)	; $0177A8
	bcs.s	locret_0177D6	; $0177AE
	move.w	$18(a0),d0	; $0177B0
	move.w	d0,d1	; $0177B4
	asr.w	#5,d1	; $0177B6
	beq.s	locret_0177D6	; $0177B8
	bmi.s	DemoKnuckles_Sonic_JumpPeakDecelerateLeft_0177CA	; $0177BA
	sub.w	d1,d0	; $0177BC
	bcc.s	loc_0177C4	; $0177BE
	move.w	#$0,d0	; $0177C0
loc_0177C4:
	move.w	d0,$18(a0)	; $0177C4
	rts	; $0177C8
DemoKnuckles_Sonic_JumpPeakDecelerateLeft_0177CA:
	sub.w	d1,d0	; $0177CA
	bcs.s	loc_0177D2	; $0177CC
	move.w	#$0,d0	; $0177CE
loc_0177D2:
	move.w	d0,$18(a0)	; $0177D2
locret_0177D6:
	rts	; $0177D6
DemoKnuckles_Sonic_Roll_0177D8:
	tst.b	$2B(a0)	; $0177D8
	bmi.s	locret_0177FE	; $0177DC
	move.w	$1C(a0),d0	; $0177DE
	bpl.s	loc_0177E6	; $0177E2
	neg.w	d0	; $0177E4
loc_0177E6:
	cmpi.w	#$80,d0	; $0177E6
	bcs.s	locret_0177FE	; $0177EA
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $0177EC
	andi.b	#$C,d0	; $0177F0
	bne.s	locret_0177FE	; $0177F4
	btst	#$1,(CTRL_1_HELD_LOGICAL).w	; $0177F6
	bne.s	DemoKnuckles_Player_ChkRoll_017800	; $0177FC
locret_0177FE:
	rts	; $0177FE
DemoKnuckles_Player_ChkRoll_017800:
	btst	#$2,$2A(a0)	; $017800
	beq.s	DemoKnuckles_Player_DoRoll_01780A	; $017806
	rts	; $017808
DemoKnuckles_Player_DoRoll_01780A:
	bset	#$2,$2A(a0)	; $01780A
	move.b	#$E,$1E(a0)	; $017810
	move.b	#$7,$1F(a0)	; $017816
	move.b	#$2,$20(a0)	; $01781C
	addq.w	#5,$14(a0)	; $017822
	move.w	#$3C,d0	; $017826
	jsr	(loc_00160A).l	; $01782A
	tst.w	$1C(a0)	; $017830
	bne.s	locret_01783C	; $017834
	move.w	#$200,$1C(a0)	; $017836
locret_01783C:
	rts	; $01783C
DemoKnuckles_Sonic_Jump_01783E:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $01783E
	andi.b	#$70,d0	; $017842
	beq.w	locret_0178FE	; $017846
	moveq	#$0,d0	; $01784A
	move.b	$26(a0),d0	; $01784C
	addi.b	#$80,d0	; $017850
	movem.l	a4/a5/a6,-(a7)	; $017854
	bsr.w	CalcRoomOverHead	; $017858
	movem.l	(a7)+,a4/a5/a6	; $01785C
	cmpi.w	#$6,d1	; $017860
	blt.w	locret_0178FE	; $017864
	move.w	#$600,d2	; $017868
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01786C
	beq.s	loc_017876	; $017870
	move.w	#$700,d2	; $017872
loc_017876:
	btst	#$6,$2A(a0)	; $017876
	beq.s	loc_017882	; $01787C
	move.w	#$300,d2	; $01787E
loc_017882:
	moveq	#$0,d0	; $017882
	move.b	$26(a0),d0	; $017884
	subi.b	#$40,d0	; $017888
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $01788C
	muls.w	d2,d1	; $017892
	asr.l	#8,d1	; $017894
	add.w	d1,$18(a0)	; $017896
	muls.w	d2,d0	; $01789A
	asr.l	#8,d0	; $01789C
	add.w	d0,$1A(a0)	; $01789E
	bset	#$1,$2A(a0)	; $0178A2
	bclr	#$5,$2A(a0)	; $0178A8
	addq.l	#4,a7	; $0178AE
	move.b	#$1,$40(a0)	; $0178B0
	clr.b	$3C(a0)	; $0178B6
	move.w	#$62,d0	; $0178BA
	jsr	(loc_00160A).l	; $0178BE
	move.b	$44(a0),$1E(a0)	; $0178C4
	move.b	$45(a0),$1F(a0)	; $0178CA
	btst	#$2,$2A(a0)	; $0178D0
	bne.s	DemoKnuckles_Sonic_RollJump_017900	; $0178D6
	move.b	#$E,$1E(a0)	; $0178D8
	move.b	#$7,$1F(a0)	; $0178DE
	move.b	#$2,$20(a0)	; $0178E4
	bset	#$2,$2A(a0)	; $0178EA
	move.b	$1E(a0),d0	; $0178F0
	sub.b	$44(a0),d0	; $0178F4
	ext.w	d0	; $0178F8
	sub.w	d0,$14(a0)	; $0178FA
locret_0178FE:
	rts	; $0178FE
DemoKnuckles_Sonic_RollJump_017900:
	bset	#$4,$2A(a0)	; $017900
	rts	; $017906
DemoKnuckles_Sonic_JumpHeight_017908:
	tst.b	$40(a0)	; $017908
	beq.s	DemoKnuckles_Sonic_UpVelCap_017936	; $01790C
	move.w	#$FC00,d1	; $01790E
	btst	#$6,$2A(a0)	; $017912
	beq.s	loc_01791E	; $017918
	move.w	#$FE00,d1	; $01791A
loc_01791E:
	cmp.w	$1A(a0),d1	; $01791E
	ble.w	DemoKnuckles_FlightInput	; $017922
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $017926
	andi.b	#$70,d0	; $01792A
	bne.s	locret_017934	; $01792E
	move.w	d1,$1A(a0)	; $017930
locret_017934:
	rts	; $017934
DemoKnuckles_Sonic_UpVelCap_017936:
	tst.b	$3D(a0)	; $017936
	bne.s	locret_01794A	; $01793A
	cmpi.w	#$F040,$1A(a0)	; $01793C
	bge.s	locret_01794A	; $017942
	move.w	#$F040,$1A(a0)	; $017944
locret_01794A:
	rts	; $01794A
DemoKnuckles_FlightInput:
	tst.b	$2F(a0)	; $01794C
	bne.w	locret_0179D8	; $017950
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $017954
	andi.b	#$70,d0	; $017958
	beq.w	locret_0179D8	; $01795C
loc_017960:
	btst	#$2,$2A(a0)	; $017960
	beq.s	loc_017988	; $017966
	bclr	#$2,$2A(a0)	; $017968
	move.b	$1E(a0),d1	; $01796E
	move.b	$44(a0),$1E(a0)	; $017972
	move.b	$45(a0),$1F(a0)	; $017978
	sub.b	$44(a0),d1	; $01797E
	ext.w	d1	; $017982
	add.w	d1,$14(a0)	; $017984
loc_017988:
	bclr	#$4,$2A(a0)	; $017988
	move.b	#$1,$2F(a0)	; $01798E
DemoKnuckles_InitialFlightSpeed:
	move.w	$1C(a0),d0	; $017994
	beq.s	loc_0179BE	; $017998
	bpl.s	loc_01799E	; $01799A
	neg.w	d0	; $01799C
loc_01799E:
	cmpi.w	#$400,d0	; $01799E
	bcc.s	loc_0179A8	; $0179A2
	move.w	#$400,d0	; $0179A4
loc_0179A8:
	bclr	#$0,$2A(a0)	; $0179A8
	tst.w	$1C(a0)	; $0179AE
	bpl.s	loc_0179BC	; $0179B2
	bset	#$0,$2A(a0)	; $0179B4
	neg.w	d0	; $0179BA
loc_0179BC:
	bra.s	loc_0179CC	; $0179BC
loc_0179BE:
	move.w	#$400,d0	; $0179BE
	btst	#$0,$2A(a0)	; $0179C2
	beq.s	loc_0179CC	; $0179C8
	neg.w	d0	; $0179CA
loc_0179CC:
	move.w	d0,$1C(a0)	; $0179CC
	move.w	d0,$18(a0)	; $0179D0
	bsr.w	loc_0170D0	; $0179D4
locret_0179D8:
	rts	; $0179D8
DemoKnuckles_Sonic_Spindash_0179DA:
	tst.b	$3D(a0)	; $0179DA
	bne.s	loc_017A4E	; $0179DE
	cmpi.b	#$8,$20(a0)	; $0179E0
	bne.s	locret_017A4C	; $0179E6
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $0179E8
	andi.b	#$70,d0	; $0179EC
	beq.w	locret_017A4C	; $0179F0
	move.b	#$9,$20(a0)	; $0179F4
	move.w	#$FFAB,d0	; $0179FA
	jsr	(loc_00160A).l	; $0179FE
	addq.l	#4,a7	; $017A04
	move.b	#$1,$3D(a0)	; $017A06
	move.w	#$0,$3E(a0)	; $017A0C
	cmpi.b	#$C,$2C(a0)	; $017A12
	bcs.s	loc_017A20	; $017A18
	move.b	#$2,$20(a6)	; $017A1A
loc_017A20:
	bsr.w	Player_LevelBound	; $017A20
	bsr.w	Player_AnglePos	; $017A24
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $017A28
	beq.s	locret_017A4C	; $017A2C
	bsr.w	sub_0108D0	; $017A2E
	tst.w	d1	; $017A32
	bmi.w	Kill_Character	; $017A34
	movem.l	a4/a5/a6,-(a7)	; $017A38
	bsr.w	CheckLeftWallDist	; $017A3C
	movem.l	(a7)+,a4/a5/a6	; $017A40
	tst.w	d1	; $017A44
	bpl.s	locret_017A4C	; $017A46
	sub.w	d1,$10(a0)	; $017A48
locret_017A4C:
	rts	; $017A4C
loc_017A4E:
	move.b	(CTRL_1_HELD_LOGICAL).w,d0	; $017A4E
	btst	#$1,d0	; $017A52
	bne.w	loc_017AFA	; $017A56
	move.b	#$E,$1E(a0)	; $017A5A
	move.b	#$7,$1F(a0)	; $017A60
	move.b	#$2,$20(a0)	; $017A66
	addq.w	#5,$14(a0)	; $017A6C
	move.b	#$0,$3D(a0)	; $017A70
	moveq	#$0,d0	; $017A76
	move.b	$3E(a0),d0	; $017A78
	add.w	d0,d0	; $017A7C
	move.w	word_017AD6(pc,d0.w),$1C(a0)	; $017A7E
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $017A84
	beq.s	loc_017A90	; $017A88
	move.w	word_017AE8(pc,d0.w),$1C(a0)	; $017A8A
loc_017A90:
	move.w	$1C(a0),d0	; $017A90
	subi.w	#$800,d0	; $017A94
	add.w	d0,d0	; $017A98
	andi.w	#$1F00,d0	; $017A9A
	neg.w	d0	; $017A9E
	addi.w	#$2000,d0	; $017AA0
	lea	(H_SCROLL_FRAME_OFFSET).w,a1	; $017AA4
	cmpa.w	#$B000,a0	; $017AA8
	beq.s	loc_017AB2	; $017AAC
	lea	(H_SCROLL_FRAME_OFFSET_P2).w,a1	; $017AAE
loc_017AB2:
	move.w	d0,(a1)	; $017AB2
	btst	#$0,$2A(a0)	; $017AB4
	beq.s	loc_017AC0	; $017ABA
	neg.w	$1C(a0)	; $017ABC
loc_017AC0:
	bset	#$2,$2A(a0)	; $017AC0
	move.b	#$0,$20(a6)	; $017AC6
	moveq	#-$4A,d0	; $017ACC
	jsr	(loc_00160A).l	; $017ACE
	bra.s	loc_017B42	; $017AD4
word_017AD6:
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $017AD6 data
	dc.b $0C,$00	; $017AE6 data
word_017AE8:
	dc.b $0B,$00,$0B,$80,$0C,$00,$0C,$80,$0D,$00,$0D,$80,$0E,$00,$0E,$80	; $017AE8 data
	dc.b $0F,$00	; $017AF8 data
loc_017AFA:
	tst.w	$3E(a0)	; $017AFA
	beq.s	loc_017B12	; $017AFE
	move.w	$3E(a0),d0	; $017B00
	lsr.w	#5,d0	; $017B04
	sub.w	d0,$3E(a0)	; $017B06
	bcc.s	loc_017B12	; $017B0A
	move.w	#$0,$3E(a0)	; $017B0C
loc_017B12:
	move.b	(CTRL_1_PRESSED_LOGICAL).w,d0	; $017B12
	andi.b	#$70,d0	; $017B16
	beq.w	loc_017B42	; $017B1A
	move.w	#$900,$20(a0)	; $017B1E
	move.w	#$FFAB,d0	; $017B24
	jsr	(loc_00160A).l	; $017B28
	addi.w	#$200,$3E(a0)	; $017B2E
	cmpi.w	#$800,$3E(a0)	; $017B34
	bcs.s	loc_017B42	; $017B3A
	move.w	#$800,$3E(a0)	; $017B3C
loc_017B42:
	addq.l	#4,a7	; $017B42
	cmpi.w	#$60,(a5)	; $017B44
	beq.s	loc_017B50	; $017B48
	bcc.s	loc_017B4E	; $017B4A
	addq.w	#4,(a5)	; $017B4C
loc_017B4E:
	subq.w	#2,(a5)	; $017B4E
loc_017B50:
	bsr.w	Player_LevelBound	; $017B50
	bsr.w	Player_AnglePos	; $017B54
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $017B58
	beq.s	locret_017B7C	; $017B5C
	bsr.w	sub_0108D0	; $017B5E
	tst.w	d1	; $017B62
	bmi.w	Kill_Character	; $017B64
	movem.l	a4/a5/a6,-(a7)	; $017B68
	bsr.w	CheckLeftWallDist	; $017B6C
	movem.l	(a7)+,a4/a5/a6	; $017B70
	tst.w	d1	; $017B74
	bpl.s	locret_017B7C	; $017B76
	sub.w	d1,$10(a0)	; $017B78
locret_017B7C:
	rts	; $017B7C
DemoKnuckles_Player_SlopeResist_017B7E:
	move.b	$26(a0),d0	; $017B7E
	addi.b	#$60,d0	; $017B82
	cmpi.b	#$C0,d0	; $017B86
	bcc.s	locret_017BB2	; $017B8A
	move.b	$26(a0),d0	; $017B8C
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $017B90
	muls.w	#$20,d0	; $017B96
	asr.l	#8,d0	; $017B9A
	tst.w	$1C(a0)	; $017B9C
	beq.s	loc_017BB4	; $017BA0
	bmi.s	loc_017BAE	; $017BA2
	tst.w	d0	; $017BA4
	beq.s	locret_017BAC	; $017BA6
	add.w	d0,$1C(a0)	; $017BA8
locret_017BAC:
	rts	; $017BAC
loc_017BAE:
	add.w	d0,$1C(a0)	; $017BAE
locret_017BB2:
	rts	; $017BB2
loc_017BB4:
	move.w	d0,d1	; $017BB4
	bpl.s	loc_017BBA	; $017BB6
	neg.w	d1	; $017BB8
loc_017BBA:
	cmpi.w	#$D,d1	; $017BBA
	bcs.s	locret_017BB2	; $017BBE
	add.w	d0,$1C(a0)	; $017BC0
	rts	; $017BC4
DemoKnuckles_Player_RollRepel_017BC6:
	move.b	$26(a0),d0	; $017BC6
	addi.b	#$60,d0	; $017BCA
	cmpi.b	#$C0,d0	; $017BCE
	bcc.s	locret_017C00	; $017BD2
	move.b	$26(a0),d0	; $017BD4
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $017BD8
	muls.w	#$50,d0	; $017BDE
	asr.l	#8,d0	; $017BE2
	tst.w	$1C(a0)	; $017BE4
	bmi.s	loc_017BF6	; $017BE8
	tst.w	d0	; $017BEA
	bpl.s	loc_017BF0	; $017BEC
	asr.l	#2,d0	; $017BEE
loc_017BF0:
	add.w	d0,$1C(a0)	; $017BF0
	rts	; $017BF4
loc_017BF6:
	tst.w	d0	; $017BF6
	bmi.s	loc_017BFC	; $017BF8
	asr.l	#2,d0	; $017BFA
loc_017BFC:
	add.w	d0,$1C(a0)	; $017BFC
locret_017C00:
	rts	; $017C00
DemoKnuckles_Player_SlopeRepel_017C02:
	nop	; $017C02
	tst.b	$3C(a0)	; $017C04
	bne.s	locret_017C46	; $017C08
	tst.w	$32(a0)	; $017C0A
	bne.s	loc_017C5E	; $017C0E
	move.b	$26(a0),d0	; $017C10
	addi.b	#$18,d0	; $017C14
	cmpi.b	#$30,d0	; $017C18
	bcs.s	locret_017C46	; $017C1C
	move.w	$1C(a0),d0	; $017C1E
	bpl.s	loc_017C26	; $017C22
	neg.w	d0	; $017C24
loc_017C26:
	cmpi.w	#$280,d0	; $017C26
	bcc.s	locret_017C46	; $017C2A
	move.w	#$1E,$32(a0)	; $017C2C
	move.b	$26(a0),d0	; $017C32
	addi.b	#$30,d0	; $017C36
	cmpi.b	#$60,d0	; $017C3A
	bcs.s	loc_017C48	; $017C3E
	bset	#$1,$2A(a0)	; $017C40
locret_017C46:
	rts	; $017C46
loc_017C48:
	cmpi.b	#$30,d0	; $017C48
	bcs.s	loc_017C56	; $017C4C
	addi.w	#$80,$1C(a0)	; $017C4E
	rts	; $017C54
loc_017C56:
	subi.w	#$80,$1C(a0)	; $017C56
	rts	; $017C5C
loc_017C5E:
	subq.w	#1,$32(a0)	; $017C5E
	rts	; $017C62
DemoKnuckles_Player_JumpAngle_017C64:
	move.b	$26(a0),d0	; $017C64
	beq.s	DemoKnuckles_Player_JumpFlip_017C7E	; $017C68
	bpl.s	loc_017C74	; $017C6A
	addq.b	#2,d0	; $017C6C
	bcc.s	loc_017C72	; $017C6E
	moveq	#$0,d0	; $017C70
loc_017C72:
	bra.s	DemoKnuckles_Player_JumpAngleSet_017C7A	; $017C72
loc_017C74:
	subq.b	#2,d0	; $017C74
	bcc.s	DemoKnuckles_Player_JumpAngleSet_017C7A	; $017C76
	moveq	#$0,d0	; $017C78
DemoKnuckles_Player_JumpAngleSet_017C7A:
	move.b	d0,$26(a0)	; $017C7A
DemoKnuckles_Player_JumpFlip_017C7E:
	move.b	$27(a0),d0	; $017C7E
	beq.s	locret_017CC2	; $017C82
	tst.w	$1C(a0)	; $017C84
	bmi.s	DemoKnuckles_Player_JumpLeftFlip_017CA2	; $017C88
DemoKnuckles_Player_JumpRightFlip_017C8A:
	move.b	$31(a0),d1	; $017C8A
	add.b	d1,d0	; $017C8E
	bcc.s	loc_017CA0	; $017C90
	subq.b	#1,$30(a0)	; $017C92
	bcc.s	loc_017CA0	; $017C96
	move.b	#$0,$30(a0)	; $017C98
	moveq	#$0,d0	; $017C9E
loc_017CA0:
	bra.s	DemoKnuckles_Player_JumpFlipSet_017CBE	; $017CA0
DemoKnuckles_Player_JumpLeftFlip_017CA2:
	tst.b	$2D(a0)	; $017CA2
	bmi.s	DemoKnuckles_Player_JumpRightFlip_017C8A	; $017CA6
	move.b	$31(a0),d1	; $017CA8
	sub.b	d1,d0	; $017CAC
	bcc.s	DemoKnuckles_Player_JumpFlipSet_017CBE	; $017CAE
	subq.b	#1,$30(a0)	; $017CB0
	bcc.s	DemoKnuckles_Player_JumpFlipSet_017CBE	; $017CB4
	move.b	#$0,$30(a0)	; $017CB6
	moveq	#$0,d0	; $017CBC
DemoKnuckles_Player_JumpFlipSet_017CBE:
	move.b	d0,$27(a0)	; $017CBE
locret_017CC2:
	rts	; $017CC2
loc_017CC4:
	tst.w	($FFFFFFFA).w	; $017CC4
	beq.s	loc_017CDE	; $017CC8
	btst	#$4,(CTRL_1_PRESSED).w	; $017CCA
	beq.s	loc_017CDE	; $017CD0
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $017CD2
	clr.b	(CTRL_1_LOCKED).w	; $017CD8
	rts	; $017CDC
loc_017CDE:
	jsr	(MoveSprite2_01A5A4).l	; $017CDE
	addi.w	#$30,$1A(a0)	; $017CE4
	btst	#$6,$2A(a0)	; $017CEA
	beq.s	loc_017CF8	; $017CF0
	subi.w	#$20,$1A(a0)	; $017CF2
loc_017CF8:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $017CF8
	bne.s	loc_017D08	; $017CFE
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $017D00
	and.w	d0,$14(a0)	; $017D04
loc_017D08:
	bsr.w	sub_017D1E	; $017D08
	bsr.w	Player_LevelBound	; $017D0C
	bsr.w	Sonic_RecordPos	; $017D10
	bsr.w	loc_017E16	; $017D14
	jmp	(Draw_Sprite_01A5CE).l	; $017D18
sub_017D1E:
	tst.b	(DISABLE_DEATH_PLANE).w	; $017D1E
	bne.s	loc_017D34	; $017D22
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $017D24
	addi.w	#$E0,d0	; $017D28
	cmp.w	$14(a0),d0	; $017D2C
	blt.w	loc_017D7A	; $017D30
loc_017D34:
	movem.l	a4/a5/a6,-(a7)	; $017D34
	bsr.w	Sonic_DoLevelCollision	; $017D38
	movem.l	(a7)+,a4/a5/a6	; $017D3C
	btst	#$1,$2A(a0)	; $017D40
	bne.s	locret_017D78	; $017D46
	moveq	#$0,d0	; $017D48
	move.w	d0,$1A(a0)	; $017D4A
	move.w	d0,$18(a0)	; $017D4E
	move.w	d0,$1C(a0)	; $017D52
	move.b	d0,$2E(a0)	; $017D56
	move.b	#$0,$20(a0)	; $017D5A
	move.w	#$100,$8(a0)	; $017D60
	move.b	#$2,$5(a0)	; $017D66
	move.b	#$78,$34(a0)	; $017D6C
	move.b	#$0,$3D(a0)	; $017D72
locret_017D78:
	rts	; $017D78
loc_017D7A:
	jmp	(Kill_Character).l	; $017D7A
loc_017D80:
	tst.w	($FFFFFFFA).w	; $017D80
	beq.s	loc_017D9A	; $017D84
	btst	#$4,(CTRL_1_PRESSED).w	; $017D86
	beq.s	loc_017D9A	; $017D8C
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $017D8E
	clr.b	(CTRL_1_LOCKED).w	; $017D94
	rts	; $017D98
loc_017D9A:
	bsr.w	sub_012F5E	; $017D9A
	jsr	(MoveSprite_01A584).l	; $017D9E
	bsr.w	Sonic_RecordPos	; $017DA4
	bsr.w	loc_017E16	; $017DA8
	jmp	(Draw_Sprite_01A5CE).l	; $017DAC
loc_017DB2:
	tst.w	$3E(a0)	; $017DB2
	beq.s	locret_017DC4	; $017DB6
	subq.w	#1,$3E(a0)	; $017DB8
	bne.s	locret_017DC4	; $017DBC
	move.w	#$1,(RESTART_LEVEL_FLAG).w	; $017DBE
locret_017DC4:
	rts	; $017DC4
loc_017DC6:
	tst.w	(H_SCROLL_AMOUNT).w	; $017DC6
	bne.s	loc_017DD8	; $017DCA
	tst.w	(V_SCROLL_AMOUNT).w	; $017DCC
	bne.s	loc_017DD8	; $017DD0
	move.b	#$2,$5(a0)	; $017DD2
loc_017DD8:
	bsr.w	loc_017E16	; $017DD8
	jmp	(Draw_Sprite_01A5CE).l	; $017DDC
loc_017DE2:
	tst.w	($FFFFFFFA).w	; $017DE2
	beq.s	loc_017DFC	; $017DE6
	btst	#$4,(CTRL_1_PRESSED).w	; $017DE8
	beq.s	loc_017DFC	; $017DEE
	move.w	#$1,(DEBUG_PLACEMENT_ROUTINE).w	; $017DF0
	clr.b	(CTRL_1_LOCKED).w	; $017DF6
	rts	; $017DFA
loc_017DFC:
	jsr	(MoveSprite2_01A5A4).l	; $017DFC
	addi.w	#$10,$1A(a0)	; $017E02
	bsr.w	Sonic_RecordPos	; $017E08
	bsr.w	loc_017E16	; $017E0C
	jmp	(Draw_Sprite_01A5CE).l	; $017E10
loc_017E16:
	bsr.s	loc_017E1C	; $017E16
	bra.w	DemoKnuckles_Load_PLC	; $017E18
loc_017E1C:
	lea	(DemoKnuckles_AnimationIndex).l,a1	; $017E1C
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $017E22
	beq.s	loc_017E2E	; $017E26
	lea	(Data_0181AA).l,a1	; $017E28
loc_017E2E:
	moveq	#$0,d0	; $017E2E
	move.b	$20(a0),d0	; $017E30
	cmp.b	$21(a0),d0	; $017E34
	beq.s	loc_017E50	; $017E38
	move.b	d0,$21(a0)	; $017E3A
	move.b	#$0,$23(a0)	; $017E3E
	move.b	#$0,$24(a0)	; $017E44
	bclr	#$5,$2A(a0)	; $017E4A
loc_017E50:
	add.w	d0,d0	; $017E50
	adda.w	$0(a1,d0.w),a1	; $017E52
	move.b	(a1),d0	; $017E56
	bmi.s	loc_017EC0	; $017E58
	move.b	$2A(a0),d1	; $017E5A
	andi.b	#$1,d1	; $017E5E
	andi.b	#$FC,$4(a0)	; $017E62
	or.b	d1,$4(a0)	; $017E68
	subq.b	#1,$24(a0)	; $017E6C
	bpl.s	locret_017E8E	; $017E70
	move.b	d0,$24(a0)	; $017E72
loc_017E76:
	moveq	#$0,d1	; $017E76
	move.b	$23(a0),d1	; $017E78
	move.b	$1(a1,d1.w),d0	; $017E7C
	cmpi.b	#$FC,d0	; $017E80
	bcc.s	loc_017E90	; $017E84
loc_017E86:
	move.b	d0,$22(a0)	; $017E86
	addq.b	#1,$23(a0)	; $017E8A
locret_017E8E:
	rts	; $017E8E
loc_017E90:
	addq.b	#1,d0	; $017E90
	bne.s	loc_017EA0	; $017E92
	move.b	#$0,$23(a0)	; $017E94
	move.b	$1(a1),d0	; $017E9A
	bra.s	loc_017E86	; $017E9E
loc_017EA0:
	addq.b	#1,d0	; $017EA0
	bne.s	loc_017EB4	; $017EA2
	move.b	$2(a1,d1.w),d0	; $017EA4
	sub.b	d0,$23(a0)	; $017EA8
	sub.b	d0,d1	; $017EAC
	move.b	$1(a1,d1.w),d0	; $017EAE
	bra.s	loc_017E86	; $017EB2
loc_017EB4:
	addq.b	#1,d0	; $017EB4
	bne.s	locret_017EBE	; $017EB6
	move.b	$2(a1,d1.w),$20(a0)	; $017EB8
locret_017EBE:
	rts	; $017EBE
loc_017EC0:
	addq.b	#1,d0	; $017EC0
	bne.w	loc_017FDC	; $017EC2
	moveq	#$0,d0	; $017EC6
	tst.b	$2D(a0)	; $017EC8
	bmi.w	loc_01333A	; $017ECC
	move.b	$27(a0),d0	; $017ED0
	bne.w	loc_01333A	; $017ED4
	moveq	#$0,d1	; $017ED8
	move.b	$26(a0),d0	; $017EDA
	bmi.s	loc_017EE4	; $017EDE
	beq.s	loc_017EE4	; $017EE0
	subq.b	#1,d0	; $017EE2
loc_017EE4:
	move.b	$2A(a0),d2	; $017EE4
	andi.b	#$1,d2	; $017EE8
	bne.s	loc_017EF0	; $017EEC
	not.b	d0	; $017EEE
loc_017EF0:
	addi.b	#$10,d0	; $017EF0
	bpl.s	loc_017EF8	; $017EF4
	moveq	#$3,d1	; $017EF6
loc_017EF8:
	andi.b	#$FC,$4(a0)	; $017EF8
	eor.b	d1,d2	; $017EFE
	or.b	d2,$4(a0)	; $017F00
	btst	#$5,$2A(a0)	; $017F04
	bne.w	loc_018024	; $017F0A
	lsr.b	#4,d0	; $017F0E
	andi.b	#$6,d0	; $017F10
	move.w	$1C(a0),d2	; $017F14
	bpl.s	loc_017F1C	; $017F18
	neg.w	d2	; $017F1A
loc_017F1C:
	tst.b	$2B(a0)	; $017F1C
	bpl.w	loc_017F26	; $017F20
	add.w	d2,d2	; $017F24
loc_017F26:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $017F26
	bne.s	loc_017F82	; $017F2A
	lea	(Data_0180BC).l,a1	; $017F2C
	cmpi.w	#$600,d2	; $017F32
	bcc.s	loc_017F40	; $017F36
	lea	(Data_0180B2).l,a1	; $017F38
	add.b	d0,d0	; $017F3E
loc_017F40:
	add.b	d0,d0	; $017F40
	move.b	d0,d3	; $017F42
	moveq	#$0,d1	; $017F44
	move.b	$23(a0),d1	; $017F46
	move.b	$1(a1,d1.w),d0	; $017F4A
	cmpi.b	#$FF,d0	; $017F4E
	bne.s	loc_017F5E	; $017F52
	move.b	#$0,$23(a0)	; $017F54
	move.b	$1(a1),d0	; $017F5A
loc_017F5E:
	move.b	d0,$22(a0)	; $017F5E
	add.b	d3,$22(a0)	; $017F62
	subq.b	#1,$24(a0)	; $017F66
	bpl.s	locret_017F80	; $017F6A
	neg.w	d2	; $017F6C
	addi.w	#$800,d2	; $017F6E
	bpl.s	loc_017F76	; $017F72
	moveq	#$0,d2	; $017F74
loc_017F76:
	lsr.w	#8,d2	; $017F76
	move.b	d2,$24(a0)	; $017F78
	addq.b	#1,$23(a0)	; $017F7C
locret_017F80:
	rts	; $017F80
loc_017F82:
	lea	(DemoKnuckles_AniSuperSonic01_0181F4).l,a1	; $017F82
	cmpi.w	#$800,d2	; $017F88
	bcc.s	loc_017F9A	; $017F8C
	lea	(DemoKnuckles_AniSuperSonic00_0181EA).l,a1	; $017F8E
	add.b	d0,d0	; $017F94
	add.b	d0,d0	; $017F96
	bra.s	loc_017F9C	; $017F98
loc_017F9A:
	add.b	d0,d0	; $017F9A
loc_017F9C:
	move.b	d0,d3	; $017F9C
	moveq	#$0,d1	; $017F9E
	move.b	$23(a0),d1	; $017FA0
	move.b	$1(a1,d1.w),d0	; $017FA4
	cmpi.b	#$FF,d0	; $017FA8
	bne.s	loc_017FB8	; $017FAC
	move.b	#$0,$23(a0)	; $017FAE
	move.b	$1(a1),d0	; $017FB4
loc_017FB8:
	move.b	d0,$22(a0)	; $017FB8
	add.b	d3,$22(a0)	; $017FBC
	subq.b	#1,$24(a0)	; $017FC0
	bpl.s	locret_017FDA	; $017FC4
	neg.w	d2	; $017FC6
	addi.w	#$800,d2	; $017FC8
	bpl.s	loc_017FD0	; $017FCC
	moveq	#$0,d2	; $017FCE
loc_017FD0:
	lsr.w	#8,d2	; $017FD0
	move.b	d2,$24(a0)	; $017FD2
	addq.b	#1,$23(a0)	; $017FD6
locret_017FDA:
	rts	; $017FDA
loc_017FDC:
	subq.b	#1,$24(a0)	; $017FDC
	bpl.w	locret_017E8E	; $017FE0
	move.w	$1C(a0),d2	; $017FE4
	bpl.s	loc_017FEC	; $017FE8
	neg.w	d2	; $017FEA
loc_017FEC:
	lea	(Data_0180D0).l,a1	; $017FEC
	cmpi.w	#$600,d2	; $017FF2
	bcc.s	loc_017FFE	; $017FF6
	lea	(Data_0180C6).l,a1	; $017FF8
loc_017FFE:
	neg.w	d2	; $017FFE
	addi.w	#$400,d2	; $018000
	bpl.s	loc_018008	; $018004
	moveq	#$0,d2	; $018006
loc_018008:
	lsr.w	#8,d2	; $018008
	move.b	d2,$24(a0)	; $01800A
	move.b	$2A(a0),d1	; $01800E
	andi.b	#$1,d1	; $018012
	andi.b	#$FC,$4(a0)	; $018016
	or.b	d1,$4(a0)	; $01801C
	bra.w	loc_017E76	; $018020
loc_018024:
	subq.b	#1,$24(a0)	; $018024
	bpl.w	locret_017E8E	; $018028
	move.w	$1C(a0),d2	; $01802C
	bmi.s	loc_018034	; $018030
	neg.w	d2	; $018032
loc_018034:
	addi.w	#$800,d2	; $018034
	bpl.s	loc_01803C	; $018038
	moveq	#$0,d2	; $01803A
loc_01803C:
	lsr.w	#6,d2	; $01803C
	move.b	d2,$24(a0)	; $01803E
	lea	(Data_0180DA).l,a1	; $018042
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $018048
	beq.s	loc_018054	; $01804C
	lea	(DemoKnuckles_AniSuperSonic04_0181FE).l,a1	; $01804E
loc_018054:
	move.b	$2A(a0),d1	; $018054
	andi.b	#$1,d1	; $018058
	andi.b	#$FC,$4(a0)	; $01805C
	or.b	d1,$4(a0)	; $018062
	bra.w	loc_017E76	; $018066
DemoKnuckles_AnimationIndex:
	dc.b $00,$48,$00,$52,$00,$5C,$00,$66,$00,$70,$00,$7A,$00,$92,$00,$97	; $01806A data
	dc.b $00,$9C,$00,$A1,$00,$AD,$00,$C4,$00,$C7,$00,$CC,$00,$D3,$00,$D6	; $01807A data
	dc.b $00,$E2,$00,$E6,$00,$EA,$00,$F0,$00,$FE,$01,$01,$01,$08,$01,$0B	; $01808A data
	dc.b $01,$0E,$01,$11,$01,$15,$01,$18,$01,$1C,$01,$1F,$01,$23,$01,$AA	; $01809A data
	dc.b $01,$2B,$01,$2E,$01,$32,$01,$38	; $0180AA data
Data_0180B2:
	dc.b $FF,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $0180B2 data
Data_0180BC:
	dc.b $FF,$21,$22,$23,$24,$FF,$FF,$FF,$FF,$FF	; $0180BC data
Data_0180C6:
	dc.b $FE,$9A,$96,$9A,$97,$9A,$98,$9A,$99,$FF	; $0180C6 data
Data_0180D0:
	dc.b $FE,$9A,$96,$9A,$97,$9A,$98,$9A,$99,$FF	; $0180D0 data
Data_0180DA:
	dc.b $FD,$CE,$CF,$D0,$D1,$FF,$FF,$FF,$FF,$FF,$0F,$D2,$D2,$D2,$D2,$D2	; $0180DA data
	dc.b $D2,$D2,$D2,$D2,$D2,$D3,$D4,$D5,$D6,$D7,$D8,$D9,$DA,$DB,$DC,$DD	; $0180EA data
	dc.b $DE,$FF,$07,$9F,$A0,$A1,$FF,$05,$D5,$D6,$FE,$01,$05,$9B,$9C,$FE	; $0180FA data
	dc.b $01,$00,$86,$87,$86,$88,$86,$89,$86,$8A,$86,$8B,$FF,$09,$BA,$C5	; $01810A data
	dc.b $C6,$C6,$C6,$C6,$C6,$C6,$C7,$C7,$C7,$C7,$C7,$C7,$C7,$C7,$C7,$C7	; $01811A data
	dc.b $C7,$C7,$FD,$00,$0F,$8F,$FF,$05,$A1,$A2,$A3,$FF,$03,$9D,$9E,$9F	; $01812A data
	dc.b $A0,$FD,$00,$07,$C0,$FF,$05,$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$C8	; $01813A data
	dc.b $C9,$FF,$2F,$8E,$FD,$00,$01,$AE,$AF,$FF,$0F,$43,$43,$43,$FE,$01	; $01814A data
	dc.b $07,$B1,$B3,$B3,$B3,$B3,$B3,$B3,$B2,$B3,$B4,$B3,$FE,$04,$13,$91	; $01815A data
	dc.b $FF,$0B,$B0,$B0,$03,$04,$FD,$00,$20,$AC,$FF,$20,$AD,$FF,$20,$AB	; $01816A data
	dc.b $FF,$09,$D7,$D8,$FF,$40,$8D,$FF,$09,$8C,$8D,$FF,$77,$00,$FF,$13	; $01817A data
	dc.b $D0,$D1,$FF,$03,$CF,$C8,$C9,$CA,$CB,$FE,$04,$1F,$C0,$FF,$03,$07	; $01818A data
	dc.b $FD,$00,$0B,$90,$91,$92,$91,$FF,$0B,$90,$91,$92,$91,$FD,$00,$00	; $01819A data
Data_0181AA:
	dc.b $00,$40,$00,$4A,$FF,$1C,$FF,$26,$00,$54,$00,$5E,$00,$62,$FF,$57	; $0181AA data
	dc.b $00,$67,$FF,$61,$FF,$6D,$FF,$84,$FF,$87,$FF,$8C,$FF,$93,$FF,$96	; $0181BA data
	dc.b $FF,$A2,$FF,$A6,$FF,$AA,$FF,$B0,$FF,$BE,$FF,$C1,$FF,$C8,$FF,$CB	; $0181CA data
	dc.b $FF,$CE,$FF,$D1,$FF,$D5,$FF,$D8,$FF,$DC,$FF,$DF,$FF,$E3,$00,$6A	; $0181DA data
DemoKnuckles_AniSuperSonic00_0181EA:
	dc.b $FF,$01,$02,$03,$04,$05,$06,$07,$08,$FF	; $0181EA data
DemoKnuckles_AniSuperSonic01_0181F4:
	dc.b $FF,$21,$22,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $0181F4 data
DemoKnuckles_AniSuperSonic04_0181FE:
	dc.b $FD,$B6,$B7,$B8,$B9,$FF,$FF,$FF,$FF,$FF	; $0181FE data
DemoKnuckles_AniSuperSonic05_018208:
	dc.b $07,$BA,$BB,$FF	; $018208 data
DemoKnuckles_AniSuperSonic06_01820C:
	dc.b $09,$A1,$A2,$A3,$FF	; $01820C data
DemoKnuckles_AniSuperSonic08_018211:
	dc.b $05,$9B,$FF	; $018211 data
DemoKnuckles_AniSonic1F_018214:
	dc.b $02,$D2,$D2,$D3,$D3,$D4,$D5,$D6,$D5,$D6,$D5,$D6,$D5,$D6,$FD,$00	; $018214 data
DemoKnuckles_Load_PLC:
	moveq	#$0,d0	; $018224
	move.b	$22(a0),d0	; $018226
DemoKnuckles_Sonic_Load_PLC2_01822A:
	cmp.b	(PLAYER_PREV_FRAME).w,d0	; $01822A
	beq.s	locret_018284	; $01822E
	move.b	d0,(PLAYER_PREV_FRAME).w	; $018230
	lea	($1211B8).l,a2	; $018234
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01823A
	beq.s	loc_018246	; $01823E
	lea	($342A60).l,a2	; $018240
loc_018246:
	add.w	d0,d0	; $018246
	adda.w	$0(a2,d0.w),a2	; $018248
	move.w	(a2)+,d5	; $01824C
	subq.w	#1,d5	; $01824E
	bmi.s	locret_018284	; $018250
	move.w	#$D000,d4	; $018252
	move.l	#$100000,d6	; $018256
loc_01825C:
	moveq	#$0,d1	; $01825C
	move.w	(a2)+,d1	; $01825E
	move.w	d1,d3	; $018260
	lsr.w	#8,d3	; $018262
	andi.w	#$F0,d3	; $018264
	addi.w	#$10,d3	; $018268
	andi.w	#$FFF,d1	; $01826C
	lsl.l	#5,d1	; $018270
	add.l	d6,d1	; $018272
	move.w	d4,d2	; $018274
	add.w	d3,d4	; $018276
	add.w	d3,d4	; $018278
	jsr	(Process_DMA_Queue).l	; $01827A
	dbf	d5,loc_01825C	; $018280
locret_018284:
	rts	; $018284

 if * <> $18286
  fatal "Section size changed: General/Sprites/Knuckles/Code_Demo.asm"
 endif
