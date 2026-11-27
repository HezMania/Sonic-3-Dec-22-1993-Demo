; ROM $03C000-$03E000 (end exclusive)
 if * <> $3C000
  fatal "Section start moved: General/Objects/Objects_03C000.asm"
 endif

	dc.b $01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01	; $03C000 data
	dc.b $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$01,$01,$01	; $03C010 data
	dc.b $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$01,$01,$01,$01	; $03C020 data
	dc.b $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01	; $03C030 data
	dc.b $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01	; $03C040 data
AIZ1_BackgroundInit:
	cmpi.w	#$1300,(CAMERA_X_POS_COPY).w	; $03C04C
	bcc.s	loc_03C078	; $03C052
	lea	(HSCROLL_TABLE).w,a1	; $03C054
	moveq	#$9,d0	; $03C058
loc_03C05A:
	clr.l	(a1)+	; $03C05A
	dbf	d0,loc_03C05A	; $03C05C
	jsr	AIZ1_IntroDeform(pc)	; $03C060
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C064
	jsr	Refresh_PlaneFull(pc)	; $03C068
	lea	AIZ1_IntroDeformArray(pc),a4	; $03C06C
	lea	($FFFFA828).w,a5	; $03C070
	jmp	ApplyDeformation(pc)	; $03C074
loc_03C078:
	move.w	#$8,(EVENTS_ROUTINE_BG).w	; $03C078
	jsr	AIZ1_Deform(pc)	; $03C07E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C082
	clr.l	(HSCROLL_TABLE).w	; $03C086
	move.w	d2,($FFFFA806).w	; $03C08A
	lea	AIZ1_BGDrawArray(pc),a4	; $03C08E
	lea	(HSCROLL_TABLE).w,a5	; $03C092
	jsr	Refresh_PlaneTileDeform(pc)	; $03C096
	jmp	AIZ1_ApplyDeformWater(pc)	; $03C09A
AIZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03C09E
	jmp	loc_03C0A6(pc,d0.w)	; $03C0A2
loc_03C0A6:
	bra.w	AIZ1BGE_Intro	; $03C0A6
	bra.w	AIZ1BGE_NormalRefresh	; $03C0AA
	bra.w	AIZ1BGE_Normal	; $03C0AE
	bra.w	AIZ1BGE_FireTransition	; $03C0B2
	bra.w	AIZ1BGE_FireRefresh	; $03C0B6
	bra.w	AIZ1BGE_Finish	; $03C0BA
AIZ1BGE_Intro:
	tst.w	(EVENTS_FG_5).w	; $03C0BE
	beq.s	loc_03C0F8	; $03C0C2
	tst.w	(KOS_DECOMP_QUEUE_COUNT).w	; $03C0C4
	bne.w	loc_03C0F8	; $03C0C8
	clr.w	(EVENTS_FG_5).w	; $03C0CC
	jsr	AIZ1_Deform(pc)	; $03C0D0
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C0D4
	clr.l	(HSCROLL_TABLE).w	; $03C0D8
	move.w	d2,($FFFFA806).w	; $03C0DC
	addi.w	#$E0,d0	; $03C0E0
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C0E4
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03C0E8
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03C0EC
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C0F2
	bra.s	loc_03C11C	; $03C0F6
loc_03C0F8:
	jsr	AIZ1_IntroDeform(pc)	; $03C0F8
	lea	AIZ1_IntroDrawArray(pc),a4	; $03C0FC
	lea	(HSCROLL_TABLE).w,a5	; $03C100
	moveq	#$20,d6	; $03C104
	moveq	#$A,d5	; $03C106
	jsr	Draw_BG(pc)	; $03C108
	lea	AIZ1_IntroDeformArray(pc),a4	; $03C10C
	lea	($FFFFA828).w,a5	; $03C110
	jmp	ApplyDeformation(pc)	; $03C114
AIZ1BGE_NormalRefresh:
	jsr	AIZ1_Deform(pc)	; $03C118
loc_03C11C:
	lea	AIZ1_BGDrawArray(pc),a4	; $03C11C
	lea	($FFFFA7FC).w,a5	; $03C120
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $03C124
	jsr	Draw_PlaneVertBottomUpComplex(pc)	; $03C128
	bpl.s	loc_03C13E	; $03C12C
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C12E
	bra.s	loc_03C13E	; $03C132
AIZ1BGE_Normal:
	tst.w	(EVENTS_FG_5).w	; $03C134
	bne.s	AIZ1_AIZ2_Transition	; $03C138
	jsr	AIZ1_Deform(pc)	; $03C13A
loc_03C13E:
	lea	AIZ1_BGDrawArray(pc),a4	; $03C13E
	lea	(HSCROLL_TABLE).w,a5	; $03C142
	moveq	#$20,d6	; $03C146
	moveq	#$2,d5	; $03C148
	jsr	Draw_BG(pc)	; $03C14A
	jmp	AIZ1_ApplyDeformWater(pc)	; $03C14E
AIZ1_AIZ2_Transition:
	clr.w	(EVENTS_FG_5).w	; $03C152
	lea	($FFFFFC62).w,a1	; $03C156
	move.l	#$4E006E,(a1)+	; $03C15A
	move.l	#$AE00CE,(a1)+	; $03C160
	move.l	#$2EE0AEE,(a1)	; $03C166
	move.l	#$200000,(CAMERA_Y_POS_BG_COPY).w	; $03C16C
	move.w	#$10,(CAMERA_Y_POS_BG_ROUNDED).w	; $03C174
	move.w	#$68,(EVENTS_BG).w	; $03C17A
	move.w	#$4,(SPECIAL_V_INT_ROUTINE).w	; $03C180
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C186
AIZ1BGE_FireTransition:
	tst.w	($FFFFEED4).w	; $03C18A
	bne.s	loc_03C1AA	; $03C18E
	move.w	(EVENTS_BG).w,d0	; $03C190
	swap	d0	; $03C194
	clr.w	d0	; $03C196
	sub.l	(CAMERA_Y_POS_BG_COPY).w,d0	; $03C198
	asr.l	#5,d0	; $03C19C
	add.l	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C19E
	cmpi.l	#$1400,d0	; $03C1A2
	bcc.s	loc_03C1AE	; $03C1A8
loc_03C1AA:
	jsr	AIZ1_FireRise(pc)	; $03C1AA
loc_03C1AE:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03C1AE
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03C1B2
	move.w	#$1000,d1	; $03C1B6
	moveq	#$20,d6	; $03C1BA
	jsr	Draw_TileRow(pc)	; $03C1BC
	cmpi.w	#$190,(CAMERA_Y_POS_BG_COPY).w	; $03C1C0
	bcs.w	loc_03C25C	; $03C1C6
	movem.l	d7/a0/a2/a3,-(a7)	; $03C1CA
	lea	($3B51E8).l,a1	; $03C1CE
	lea	(CHUNK_TABLE).l,a2	; $03C1D4
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03C1DA
	lea	($3B0052).l,a1	; $03C1E0
	lea	(BLOCK_TABLE).w,a2	; $03C1E6
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03C1EA
	lea	($3B08F2).l,a1	; $03C1F0
	lea	($FFFF9AB8).w,a2	; $03C1F6
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03C1FA
	lea	($3B15D2).l,a1	; $03C200
	move.w	#$0,d2	; $03C206
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03C20A
	lea	($3B3784).l,a1	; $03C210
	move.w	#$3F80,d2	; $03C216
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03C21A
	lea	(Data_0539E0).l,a1	; $03C220
	jsr	(Unresolved_0019B6).l ; unresolved original control target $0019B6	; $03C226
	movem.l	(a7)+,d7/a0/a2/a3	; $03C22C
	jsr	(Create_New_Sprite_01B450).l	; $03C230
	bne.s	loc_03C24A	; $03C236
	move.l	#Obj_AIZTransitionFloor,(a1)	; $03C238
	move.w	#$2FB0,$10(a1)	; $03C23E
	move.w	#$3A0,$14(a1)	; $03C244
loc_03C24A:
	move.w	#$F0,(DRAW_DELAYED_POSITION).w	; $03C24A
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03C250
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C256
	bra.s	loc_03C268	; $03C25A
loc_03C25C:
	jsr	AIZTrans_WavyFlame(pc)	; $03C25C
	jmp	PlainDeformation(pc)	; $03C260
AIZ1BGE_FireRefresh:
	jsr	AIZ1_FireRise(pc)	; $03C264
loc_03C268:
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03C268
	move.w	#$C000,d7	; $03C26C
	move.w	#$180,d1	; $03C270
	moveq	#$0,d2	; $03C274
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C276
	bpl.s	loc_03C288	; $03C27A
	addq.w	#2,a3	; $03C27C
	move.w	#$E000,d7	; $03C27E
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C282
	bra.s	loc_03C294	; $03C286
loc_03C288:
	jsr	AIZTrans_WavyFlame(pc)	; $03C288
	jmp	PlainDeformation(pc)	; $03C28C
AIZ1BGE_Finish:
	jsr	AIZ1_FireRise(pc)	; $03C290
loc_03C294:
	tst.b	(KOS_MODULES_LEFT).w	; $03C294
	bne.w	loc_03C35C	; $03C298
	move.w	#$1,(CURRENT_ZONE).w	; $03C29C
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03C2A2
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03C2A6
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03C2AA
	clr.b	(BOSS_FLAG).w	; $03C2AE
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03C2B2
	jsr	Clear_Switches(pc)	; $03C2B6
	movem.l	d7/a0/a2/a3,-(a7)	; $03C2BA
	jsr	(Load_Level).l	; $03C2BE
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03C2C4
	jsr	(loc_005AC2).l	; $03C2CA
	moveq	#$B,d0	; $03C2D0
	jsr	(loc_003510).l	; $03C2D2
	movem.l	(a7)+,d7/a0/a2/a3	; $03C2D8
	lea	($FFFFFC62).w,a1	; $03C2DC
	move.l	#$4E006E,(a1)+	; $03C2E0
	move.l	#$AE00CE,(a1)+	; $03C2E6
	move.l	#$2EE0AEE,(a1)	; $03C2EC
	move.w	#$2F00,d0	; $03C2F2
	move.w	#$80,d1	; $03C2F6
	sub.w	d0,($FFFFB010).w	; $03C2FA
	sub.w	d1,($FFFFB014).w	; $03C2FE
	sub.w	d0,($FFFFB05A).w	; $03C302
	sub.w	d1,($FFFFB05E).w	; $03C306
	sub.w	d0,(CAMERA_X_POS).w	; $03C30A
	sub.w	d1,(CAMERA_Y_POS).w	; $03C30E
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03C312
	sub.w	d1,(CAMERA_Y_POS_COPY).w	; $03C316
	move.l	#$100010,d0	; $03C31A
	move.l	#$260,d1	; $03C320
	move.l	d0,(CAMERA_MIN_X_POS).w	; $03C326
	move.l	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03C32A
	move.l	d1,(CAMERA_MIN_Y_POS).w	; $03C32E
	move.l	d1,(CAMERA_TARGET_MIN_Y_POS).w	; $03C332
	move.w	(CAMERA_X_POS_COPY).w,(EVENTS_FG_0).w	; $03C336
	move.w	(CAMERA_X_POS_COPY).w,(EVENTS_FG_1).w	; $03C33C
	jsr	Reset_TileOffsetPositionActual(pc)	; $03C342
	addi.w	#$E0,d0	; $03C346
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C34A
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03C34E
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03C352
	clr.w	(EVENTS_ROUTINE_BG).w	; $03C358
loc_03C35C:
	jsr	AIZTrans_WavyFlame(pc)	; $03C35C
	jmp	PlainDeformation(pc)	; $03C360
AIZ1_IntroDeform:
	move.w	(CAMERA_Y_POS_COPY).w,(CAMERA_Y_POS_BG_COPY).w	; $03C364
	move.w	(EVENTS_FG_1).w,d0	; $03C36A
	bmi.s	loc_03C374	; $03C36E
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03C370
loc_03C374:
	asr.w	#1,d0	; $03C374
	lea	($FFFFA828).w,a1	; $03C376
	cmpi.w	#$580,d0	; $03C37A
	blt.s	loc_03C38A	; $03C37E
	moveq	#$24,d1	; $03C380
loc_03C382:
	move.w	d0,(a1)+	; $03C382
	dbf	d1,loc_03C382	; $03C384
	bra.s	loc_03C3AA	; $03C388
loc_03C38A:
	move.w	d0,(a1)+	; $03C38A
	subi.w	#$580,d0	; $03C38C
	swap	d0	; $03C390
	clr.w	d0	; $03C392
	move.l	d0,d1	; $03C394
	asr.l	#5,d1	; $03C396
	moveq	#$23,d2	; $03C398
loc_03C39A:
	add.l	d1,d0	; $03C39A
	move.l	d0,d3	; $03C39C
	swap	d3	; $03C39E
	addi.w	#$580,d3	; $03C3A0
	move.w	d3,(a1)+	; $03C3A4
	dbf	d2,loc_03C39A	; $03C3A6
loc_03C3AA:
	lea	($FFFFA828).w,a1	; $03C3AA
	lea	(HSCROLL_TABLE).w,a5	; $03C3AE
	move.w	(a1)+,d0	; $03C3B2
	bpl.s	loc_03C3B8	; $03C3B4
	moveq	#$0,d0	; $03C3B6
loc_03C3B8:
	move.w	d0,(a5)	; $03C3B8
	addq.w	#4,a5	; $03C3BA
	moveq	#$8,d0	; $03C3BC
loc_03C3BE:
	move.w	(a1),d1	; $03C3BE
	bpl.s	loc_03C3C4	; $03C3C0
	moveq	#$0,d1	; $03C3C2
loc_03C3C4:
	move.w	d1,(a5)	; $03C3C4
	addq.w	#8,a1	; $03C3C6
	addq.w	#4,a5	; $03C3C8
	dbf	d0,loc_03C3BE	; $03C3CA
	rts	; $03C3CE
AIZ1_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03C3D0
	asr.w	#1,d0	; $03C3D4
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C3D6
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03C3DA
	subi.w	#$1300,d0	; $03C3DE
	swap	d0	; $03C3E2
	clr.w	d0	; $03C3E4
	asr.l	#5,d0	; $03C3E6
	move.l	d0,d2	; $03C3E8
	add.l	d0,d0	; $03C3EA
	move.l	d0,d1	; $03C3EC
	lsl.l	#3,d0	; $03C3EE
	sub.l	d1,d0	; $03C3F0
	lea	($FFFFA830).w,a1	; $03C3F2
	swap	d0	; $03C3F6
	move.w	d0,(a1)	; $03C3F8
	swap	d0	; $03C3FA
	add.l	d1,d0	; $03C3FC
	swap	d0	; $03C3FE
	move.w	d0,-$2C(a1)	; $03C400
	move.w	d0,$2(a1)	; $03C404
	move.w	d0,$A(a1)	; $03C408
	swap	d0	; $03C40C
	add.l	d1,d0	; $03C40E
	swap	d0	; $03C410
	move.w	d0,$4(a1)	; $03C412
	move.w	d0,$8(a1)	; $03C416
	swap	d0	; $03C41A
	add.l	d1,d0	; $03C41C
	swap	d0	; $03C41E
	move.w	d0,$6(a1)	; $03C420
	lea	($FFFFA816).w,a1	; $03C424
	move.l	d2,d0	; $03C428
	swap	d0	; $03C42A
	move.w	d0,-(a1)	; $03C42C
	swap	d0	; $03C42E
	move.l	($FFFFA83C).w,d3	; $03C430
	addi.l	#$2000,($FFFFA83C).w	; $03C434
	asr.l	#1,d0	; $03C43C
	moveq	#$5,d1	; $03C43E
loc_03C440:
	add.l	d3,d0	; $03C440
	swap	d0	; $03C442
	move.w	d0,-(a1)	; $03C444
	swap	d0	; $03C446
	add.l	d2,d0	; $03C448
	dbf	d1,loc_03C440	; $03C44A
	lea	($FFFFA816).w,a1	; $03C44E
	move.l	d2,d0	; $03C452
	asr.l	#3,d2	; $03C454
	moveq	#$C,d1	; $03C456
loc_03C458:
	add.l	d2,d0	; $03C458
	swap	d0	; $03C45A
	move.w	d0,(a1)+	; $03C45C
	swap	d0	; $03C45E
	dbf	d1,loc_03C458	; $03C460
	rts	; $03C464
AIZ1_ApplyDeformWater:
	lea	AIZ1_DeformArray(pc),a4	; $03C466
	lea	($FFFFA808).w,a5	; $03C46A
	move.w	(WATER_LEVEL).w,d1	; $03C46E
	sub.w	(CAMERA_Y_POS_COPY).w,d1	; $03C472
	cmpi.w	#$E0,d1	; $03C476
	blt.s	loc_03C480	; $03C47A
	jmp	ApplyDeformation(pc)	; $03C47C
loc_03C480:
	subq.w	#1,d1	; $03C480
	jsr	ApplyDeformation3(pc)	; $03C482
	move.l	a1,-(a7)	; $03C486
	lea	($FFFFA840).w,a1	; $03C488
	lea	AIZ1_WaterFGDeformDelta(pc),a6	; $03C48C
	move.w	(WATER_LEVEL).w,d0	; $03C490
	subi.w	#$DE,d1	; $03C494
	neg.w	d1	; $03C498
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03C49A
	add.w	d0,d2	; $03C49E
	add.w	d0,d2	; $03C4A0
	andi.w	#$7E,d2	; $03C4A2
	adda.w	d2,a6	; $03C4A6
	move.w	(CAMERA_X_POS_COPY).w,d6	; $03C4A8
	neg.w	d6	; $03C4AC
	jsr	MakeFGDeformArray(pc)	; $03C4AE
	movea.l	(a7)+,a1	; $03C4B2
	lea	($FFFFA840).w,a2	; $03C4B4
	lea	AIZ1_DeformArray(pc),a4	; $03C4B8
	lea	($FFFFA808).w,a5	; $03C4BC
	lea	AIZ1_WaterBGDeformDelta(pc),a6	; $03C4C0
	move.w	(WATER_LEVEL).w,d0	; $03C4C4
	sub.w	(CAMERA_Y_POS_COPY).w,d0	; $03C4C8
	add.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03C4CC
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03C4D0
	asr.w	#1,d2	; $03C4D4
	add.w	d0,d2	; $03C4D6
	add.w	d0,d2	; $03C4D8
	andi.w	#$7E,d2	; $03C4DA
	adda.w	d2,a6	; $03C4DE
	jmp	ApplyFGandBGDeformation(pc)	; $03C4E0
AIZ1_FireRise:
	cmpi.b	#$6,($FFFFB005).w	; $03C4E4
	bcc.s	locret_03C50A	; $03C4EA
	moveq	#$0,d0	; $03C4EC
	move.w	($FFFFEED4).w,d0	; $03C4EE
	addi.w	#$280,d0	; $03C4F2
	cmpi.w	#$A000,d0	; $03C4F6
	bcs.s	loc_03C500	; $03C4FA
	move.w	#$A000,d0	; $03C4FC
loc_03C500:
	move.w	d0,($FFFFEED4).w	; $03C500
	lsl.l	#4,d0	; $03C504
	add.l	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C506
locret_03C50A:
	rts	; $03C50A
AIZTrans_WavyFlame:
	cmpi.b	#$6,($FFFFB005).w	; $03C50C
	bcc.s	locret_03C556	; $03C512
	addq.w	#6,($FFFFEE8E).w	; $03C514
	move.w	($FFFFEE8E).w,d0	; $03C518
	andi.w	#$60,d0	; $03C51C
	addi.w	#$1000,d0	; $03C520
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03C524
	lea	($FFFFEEEA).w,a1	; $03C528
	lea	AIZ_FlameVScroll(pc),a5	; $03C52C
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03C530
	swap	d0	; $03C534
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $03C536
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03C53A
	asr.w	#2,d2	; $03C53E
	moveq	#$13,d3	; $03C540
loc_03C542:
	addq.w	#2,d2	; $03C542
	andi.w	#$F,d2	; $03C544
	move.b	$0(a5,d2.w),d0	; $03C548
	ext.w	d0	; $03C54C
	add.w	d1,d0	; $03C54E
	move.l	d0,(a1)+	; $03C550
	dbf	d3,loc_03C542	; $03C552
locret_03C556:
	rts	; $03C556
Obj_AIZTransitionFloor:
	tst.b	(CURRENT_ACT).w	; $03C558
	beq.s	loc_03C56A	; $03C55C
	move.w	#$7F00,$10(a0)	; $03C55E
	move.l	#Delete_Current_Sprite_01A5BE,(a0)	; $03C564
loc_03C56A:
	move.b	#$A0,$7(a0)	; $03C56A
	bset	#$7,$2A(a0)	; $03C570
	move.w	#$AB,d1	; $03C576
	moveq	#$10,d2	; $03C57A
	moveq	#$10,d3	; $03C57C
	move.w	$10(a0),d4	; $03C57E
	jmp	(SolidObjectFull2).l	; $03C582
AIZ1_IntroDrawArray:
	dc.b $03,$E0,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10	; $03C588 data
	dc.b $00,$10,$7F,$FF	; $03C598 data
AIZ1_IntroDeformArray:
	dc.b $03,$E0,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04	; $03C59C data
	dc.b $00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04	; $03C5AC data
	dc.b $00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04	; $03C5BC data
	dc.b $00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04,$00,$04	; $03C5CC data
	dc.b $00,$04,$00,$04,$00,$04,$00,$04,$7F,$FF	; $03C5DC data
AIZ1_BGDrawArray:
	dc.b $02,$20,$7F,$FF	; $03C5E6 data
AIZ1_DeformArray:
	dc.b $00,$D0,$00,$20,$00,$30,$00,$30,$00,$10,$00,$10,$00,$10,$80,$0D	; $03C5EA data
	dc.b $00,$0F,$00,$06,$00,$0E,$00,$50,$00,$20,$7F,$FF	; $03C5FA data
AIZ_FlameVScroll:
	dc.b $00,$FF,$FE,$FB,$F8,$F6,$F3,$F2,$F1,$F2,$F3,$F6,$F9,$FB,$FE,$FF	; $03C606 data
AIZ2_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03C616
	jmp	Refresh_PlaneFull(pc)	; $03C61A
AIZ2_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03C61E
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03C622
	move.w	(EVENTS_ROUTINE_FG).w,d0	; $03C626
	jmp	loc_03C62E(pc,d0.w)	; $03C62A
loc_03C62E:
	bra.w	AIZ2SE_Normal	; $03C62E
	bra.w	AIZ2SE_ShipRefresh	; $03C632
	bra.w	AIZ2SE_ShipDraw	; $03C636
	bra.w	AIZ2SE_EndRefresh	; $03C63A
	bra.w	AIZ2SE_End	; $03C63E
AIZ2SE_Normal:
	tst.w	(EVENTS_FG_4).w	; $03C642
	beq.w	DrawTilesAsYouMove	; $03C646
	clr.w	(EVENTS_FG_4).w	; $03C64A
	move.w	#$180,(DRAW_DELAYED_POSITION).w	; $03C64E
	move.w	#$5,(DRAW_DELAYED_ROWCOUNT).w	; $03C654
	clr.l	($FFFFA9F8).w	; $03C65A
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03C65E
	andi.w	#$FFF0,d0	; $03C662
	subi.w	#$10,d0	; $03C666
	move.w	d0,($FFFFA9FE).w	; $03C66A
	move.b	#$1,(SCROLL_LOCK).w	; $03C66E
	move.w	#$4,(SPECIAL_EVENTS_ROUTINE).w	; $03C674
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03C67A
AIZ2SE_ShipRefresh:
	move.w	#$4380,d1	; $03C67E
	move.w	(CAMERA_Y_POS_COPY).w,d2	; $03C682
	subi.w	#$10,d2	; $03C686
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C68A
	bpl.w	loc_03C6FA	; $03C68E
	move.w	#$4020,d0	; $03C692
	move.w	d0,($FFFFA9F6).w	; $03C696
	move.w	d0,($FFFFEE98).w	; $03C69A
	clr.w	($FFFFEE9A).w	; $03C69E
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03C6A2
	addi.w	#$8F0,d0	; $03C6A6
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C6AA
	move.w	d0,($FFFFEE9C).w	; $03C6AE
	move.w	d0,($FFFFEEA2).w	; $03C6B2
	jsr	(Create_New_Sprite_01B450).l	; $03C6B6
	bne.s	loc_03C6C4	; $03C6BC
	move.l	#Obj_AIZBattleship,(a1)	; $03C6BE
loc_03C6C4:
	st	($FFFFEED6).w	; $03C6C4
	move.l	#$3C760,($FFFFF60A).w	; $03C6C8
	clr.b	(WATER_FLAG).w	; $03C6D0
	move.b	#$40,($FFFFF625).w	; $03C6D4
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03C6DA
AIZ2SE_ShipDraw:
	tst.w	(EVENTS_FG_4).w	; $03C6DE
	bne.s	loc_03C712	; $03C6E2
	lea	AIZ2SE_BGShipDrawArray2(pc),a4	; $03C6E4
	lea	($FFFFA9F4).w,a6	; $03C6E8
	move.w	($FFFFEE98).w,(a6)	; $03C6EC
	moveq	#$2,d5	; $03C6F0
	move.w	($FFFFEEA2).w,d6	; $03C6F2
	jsr	Draw_BGNoVert(pc)	; $03C6F6
loc_03C6FA:
	lea	AIZ2SE_BGShipDrawArray1(pc),a4	; $03C6FA
	lea	($FFFFA9F8).w,a6	; $03C6FE
	move.w	(CAMERA_X_POS_COPY).w,$4(a6)	; $03C702
	moveq	#$2,d5	; $03C708
	move.w	(CAMERA_Y_POS_ROUNDED).w,d6	; $03C70A
	jmp	Draw_BGNoVert(pc)	; $03C70E
loc_03C712:
	clr.w	(EVENTS_FG_4).w	; $03C712
	move.w	#$170,(DRAW_DELAYED_POSITION).w	; $03C716
	move.w	#$4,(DRAW_DELAYED_ROWCOUNT).w	; $03C71C
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03C722
AIZ2SE_EndRefresh:
	move.w	#$4380,d1	; $03C726
	move.w	(CAMERA_Y_POS_COPY).w,d2	; $03C72A
	subi.w	#$10,d2	; $03C72E
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C732
	bpl.s	loc_03C6FA	; $03C736
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03C738
	andi.w	#$FFF0,d0	; $03C73C
	subi.w	#$10,d0	; $03C740
	move.w	d0,(CAMERA_X_POS_ROUNDED).w	; $03C744
	move.w	#$46C0,($FFFFEED4).w	; $03C748
	clr.w	($FFFFEED6).w	; $03C74E
	move.b	#$FF,($FFFFF625).w	; $03C752
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03C758
AIZ2SE_End:
	jmp	DrawTilesAsYouMove(pc)	; $03C75C
HInt6:
	move.w	#$8AFF,($C00004).l	; $03C760
	move.l	#$40000010,($C00004).l	; $03C768
	move.w	(CAMERA_Y_POS_COPY).w,($C00000).l	; $03C772
	rte	; $03C77A
AIZ2SE_BGShipDrawArray1:
	dc.b $01,$80,$7F,$FF	; $03C77C data
AIZ2SE_BGShipDrawArray2:
	dc.b $0A,$80,$7F,$FF	; $03C780 data
AIZ2_BackgroundInit:
	move.w	(CAMERA_X_POS_COPY).w,(EVENTS_FG_0).w	; $03C784
	move.w	(CAMERA_X_POS_COPY).w,(EVENTS_FG_1).w	; $03C78A
	move.w	#$C,(EVENTS_ROUTINE_BG).w	; $03C790
	cmpi.w	#$3E80,(CAMERA_X_POS_COPY).w	; $03C796
	bcs.s	loc_03C7AA	; $03C79C
	move.w	#$14,(EVENTS_ROUTINE_BG).w	; $03C79E
	move.w	#$4440,($FFFFEED4).w	; $03C7A4
loc_03C7AA:
	jsr	AIZ2_Deform(pc)	; $03C7AA
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C7AE
	moveq	#$0,d1	; $03C7B2
	jsr	Refresh_PlaneFull(pc)	; $03C7B4
	jmp	AIZ2_ApplyDeform(pc)	; $03C7B8
AIZ2_BackgroundEvent:
	lea	(EVENTS_FG_0).w,a1	; $03C7BC
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03C7C0
	move.w	#$100,d2	; $03C7C4
	move.w	#$200,d3	; $03C7C8
	jsr	Adjust_BGDuringLoop(pc)	; $03C7CC
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03C7D0
	jmp	loc_03C7D8(pc,d0.w)	; $03C7D4
loc_03C7D8:
	bra.w	AIZ2BGE_FireRedraw	; $03C7D8
	bra.w	AIZ2BGE_WaitFire	; $03C7DC
	bra.w	AIZ2BGE_BGRedraw	; $03C7E0
	bra.w	AIZ2BGE_Normal	; $03C7E4
	bra.w	AIZ2BGE_ShipRefresh	; $03C7E8
	bra.w	AIZ2BGE_ShipMove	; $03C7EC
AIZ2BGE_FireRedraw:
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03C7F0
	move.w	#$C000,d7	; $03C7F4
	move.w	(CAMERA_X_POS_COPY).w,d1	; $03C7F8
	move.w	(CAMERA_Y_POS_COPY).w,d2	; $03C7FC
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C800
	bmi.s	loc_03C812	; $03C804
	jsr	AIZ1_FireRise(pc)	; $03C806
	jsr	AIZTrans_WavyFlame(pc)	; $03C80A
	jmp	PlainDeformation(pc)	; $03C80E
loc_03C812:
	addq.w	#2,a3	; $03C812
	move.w	#$E000,d7	; $03C814
	clr.w	(EVENTS_BG).w	; $03C818
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C81C
AIZ2BGE_WaitFire:
	jsr	AIZ1_FireRise(pc)	; $03C820
	jsr	AIZTrans_WavyFlame(pc)	; $03C824
	tst.w	(EVENTS_BG).w	; $03C828
	bne.s	loc_03C85E	; $03C82C
	move.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03C82E
	andi.w	#$7F,d0	; $03C832
	cmpi.w	#$20,d0	; $03C836
	bcs.s	loc_03C842	; $03C83A
	cmpi.w	#$30,d0	; $03C83C
	bcs.s	loc_03C846	; $03C840
loc_03C842:
	jmp	PlainDeformation(pc)	; $03C842
loc_03C846:
	addi.w	#$180,d0	; $03C846
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C84A
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C84E
	subi.w	#$10,d0	; $03C852
	move.w	d0,(CAMERA_Y_POS_BG_ROUNDED).w	; $03C856
	st	(EVENTS_BG).w	; $03C85A
loc_03C85E:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03C85E
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03C862
	move.w	#$200,d1	; $03C866
	moveq	#$20,d6	; $03C86A
	jsr	Draw_TileRow(pc)	; $03C86C
	cmpi.w	#$310,(CAMERA_Y_POS_BG_COPY).w	; $03C870
	bcs.s	loc_03C8D6	; $03C876
	movem.l	d7/a0/a2/a3,-(a7)	; $03C878
	moveq	#$C,d0	; $03C87C
	jsr	(loc_001984).l	; $03C87E
	jsr	(LoadEnemyArt).l	; $03C884
	movem.l	(a7)+,d7/a0/a2/a3	; $03C88A
	lea	($FFFFFC62).w,a1	; $03C88E
	move.l	#$8EE00AA,(a1)+	; $03C892
	move.l	#$8E004E,(a1)+	; $03C898
	move.l	#$2E000C,(a1)	; $03C89E
	move.w	#$6000,d0	; $03C8A4
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03C8A8
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03C8AC
	jsr	AIZ2_Deform(pc)	; $03C8B0
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C8B4
	addi.w	#$E0,d0	; $03C8B8
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C8BC
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03C8C0
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03C8C4
	move.w	#$C,(SPECIAL_V_INT_ROUTINE).w	; $03C8CA
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C8D0
	bra.s	loc_03C900	; $03C8D4
loc_03C8D6:
	jsr	AIZ2_ApplyDeform(pc)	; $03C8D6
	lea	($FFFFE002).w,a1	; $03C8DA
	move.w	(CAMERA_X_POS_BG_COPY).w,d0	; $03C8DE
	neg.w	d0	; $03C8E2
	moveq	#$37,d1	; $03C8E4
loc_03C8E6:
	move.w	d0,(a1)	; $03C8E6
	addq.w	#4,a1	; $03C8E8
	move.w	d0,(a1)	; $03C8EA
	addq.w	#4,a1	; $03C8EC
	move.w	d0,(a1)	; $03C8EE
	addq.w	#4,a1	; $03C8F0
	move.w	d0,(a1)	; $03C8F2
	addq.w	#4,a1	; $03C8F4
	dbf	d1,loc_03C8E6	; $03C8F6
	rts	; $03C8FA
AIZ2BGE_BGRedraw:
	jsr	AIZ2_Deform(pc)	; $03C8FC
loc_03C900:
	moveq	#$0,d1	; $03C900
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03C902
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C906
	bpl.s	loc_03C95A	; $03C90A
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C90C
	bra.s	loc_03C95A	; $03C910
AIZ2BGE_Normal:
	jsr	AIZ2_Deform(pc)	; $03C912
	tst.w	(EVENTS_FG_5).w	; $03C916
	beq.s	loc_03C95A	; $03C91A
	clr.w	(EVENTS_FG_5).w	; $03C91C
	move.w	#$A8,d0	; $03C920
	cmpi.w	#$400,(CAMERA_Y_POS_COPY).w	; $03C924
	bcs.s	loc_03C930	; $03C92A
	move.w	#$FE68,d0	; $03C92C
loc_03C930:
	move.w	d0,($FFFFEEE8).w	; $03C930
	add.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C934
	jsr	Reset_TileOffsetPositionEff(pc)	; $03C938
	addi.w	#$E0,d0	; $03C93C
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03C940
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03C944
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03C948
	move.w	#$4440,($FFFFEED4).w	; $03C94E
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C954
	bra.s	loc_03C976	; $03C958
loc_03C95A:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03C95A
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03C95E
	moveq	#$0,d1	; $03C962
	moveq	#$20,d6	; $03C964
	jsr	Draw_TileRow(pc)	; $03C966
	jsr	AIZ2_ApplyDeform(pc)	; $03C96A
	jmp	ShakeScreen_Setup(pc)	; $03C96E
AIZ2BGE_ShipRefresh:
	jsr	AIZ2_Deform(pc)	; $03C972
loc_03C976:
	moveq	#$0,d1	; $03C976
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03C978
	jsr	Draw_PlaneVertBottomUp(pc)	; $03C97C
	bpl.s	loc_03C98C	; $03C980
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03C982
	bra.s	loc_03C98C	; $03C986
AIZ2BGE_ShipMove:
	jsr	AIZ2_Deform(pc)	; $03C988
loc_03C98C:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03C98C
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03C990
	moveq	#$0,d1	; $03C994
	moveq	#$20,d6	; $03C996
	jsr	Draw_TileRow(pc)	; $03C998
	jsr	AIZ2_ApplyDeform(pc)	; $03C99C
	tst.w	($FFFFEED6).w	; $03C9A0
	beq.s	loc_03C9B4	; $03C9A4
	move.w	($FFFFEE9C).w,(V_SCROLL_VALUE_FG).w	; $03C9A6
	move.w	(CAMERA_Y_POS_BG_COPY).w,(V_SCROLL_VALUE_BG).w	; $03C9AC
	addq.w	#4,a7	; $03C9B2
loc_03C9B4:
	jmp	ShakeScreen_Setup(pc)	; $03C9B4
AIZ2_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03C9B8
	move.w	(SCREEN_SHAKE_OFFSET).w,d1	; $03C9BC
	sub.w	d1,d0	; $03C9C0
	asr.w	#1,d0	; $03C9C2
	add.w	d1,d0	; $03C9C4
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C9C6
	cmpi.w	#$10,(EVENTS_ROUTINE_BG).w	; $03C9CA
	bcs.s	loc_03C9DA	; $03C9D0
	move.w	($FFFFEEE8).w,d0	; $03C9D2
	add.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03C9D6
loc_03C9DA:
	move.w	(EVENTS_FG_1).w,d0	; $03C9DA
	swap	d0	; $03C9DE
	clr.w	d0	; $03C9E0
	asr.l	#1,d0	; $03C9E2
	move.l	d0,d1	; $03C9E4
	asr.l	#5,d1	; $03C9E6
	move.l	d1,d2	; $03C9E8
	add.l	d1,d1	; $03C9EA
	add.l	d2,d1	; $03C9EC
	lea	($FFFFA9C0).w,a1	; $03C9EE
	lea	AIZ2_BGDeformMake(pc),a5	; $03C9F2
	moveq	#$0,d2	; $03C9F6
loc_03C9F8:
	move.b	(a5)+,d3	; $03C9F8
	bmi.s	locret_03CA10	; $03C9FA
	ext.w	d3	; $03C9FC
	swap	d0	; $03C9FE
loc_03CA00:
	move.b	(a5)+,d2	; $03CA00
	move.w	d0,$0(a1,d2.w)	; $03CA02
	dbf	d3,loc_03CA00	; $03CA06
	swap	d0	; $03CA0A
	add.l	d1,d0	; $03CA0C
	bra.s	loc_03C9F8	; $03CA0E
locret_03CA10:
	rts	; $03CA10
AIZ2_ApplyDeform:
	lea	(HSCROLL_TABLE).w,a1	; $03CA12
	lea	AIZ2_FGDeformDelta(pc),a6	; $03CA16
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03CA1A
	move.w	#$DF,d1	; $03CA1E
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03CA22
	add.w	d0,d2	; $03CA26
	add.w	d0,d2	; $03CA28
	moveq	#$3E,d3	; $03CA2A
	move.w	(CAMERA_X_POS_COPY).w,d6	; $03CA2C
	neg.w	d6	; $03CA30
	move.w	(WATER_LEVEL).w,d4	; $03CA32
	sub.w	d0,d4	; $03CA36
	bls.s	loc_03CA5C	; $03CA38
	cmp.w	d1,d4	; $03CA3A
	bhi.s	loc_03CA62	; $03CA3C
	move.w	d4,d1	; $03CA3E
	subq.w	#1,d1	; $03CA40
	and.w	d3,d2	; $03CA42
	adda.w	d2,a6	; $03CA44
	jsr	MakeFGDeformArray(pc)	; $03CA46
	move.w	(WATER_LEVEL).w,d0	; $03CA4A
	subi.w	#$DE,d1	; $03CA4E
	neg.w	d1	; $03CA52
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03CA54
	add.w	d0,d2	; $03CA58
	add.w	d0,d2	; $03CA5A
loc_03CA5C:
	lea	AIZ1_WaterFGDeformDelta(pc),a6	; $03CA5C
	moveq	#$7E,d3	; $03CA60
loc_03CA62:
	and.w	d3,d2	; $03CA62
	adda.w	d2,a6	; $03CA64
	jsr	MakeFGDeformArray(pc)	; $03CA66
	lea	(H_SCROLL_BUFFER).w,a1	; $03CA6A
	lea	(HSCROLL_TABLE).w,a2	; $03CA6E
	lea	AIZ2_BGDeformArray(pc),a4	; $03CA72
	lea	($FFFFA9C0).w,a5	; $03CA76
	lea	AIZ2_ALZ_BGDeformDelta(pc),a6	; $03CA7A
	move.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03CA7E
	move.w	#$DF,d1	; $03CA82
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03CA86
	asr.w	#1,d2	; $03CA8A
	add.w	d0,d2	; $03CA8C
	add.w	d0,d2	; $03CA8E
	moveq	#$3E,d3	; $03CA90
	move.w	(WATER_LEVEL).w,d4	; $03CA92
	sub.w	(CAMERA_Y_POS_COPY).w,d4	; $03CA96
	bls.s	loc_03CAD0	; $03CA9A
	cmp.w	d1,d4	; $03CA9C
	bhi.s	loc_03CAD6	; $03CA9E
	move.w	d4,d1	; $03CAA0
	subq.w	#1,d1	; $03CAA2
	and.w	d3,d2	; $03CAA4
	adda.w	d2,a6	; $03CAA6
	jsr	ApplyFGandBGDeformation(pc)	; $03CAA8
	lea	AIZ2_BGDeformArray(pc),a4	; $03CAAC
	lea	($FFFFA9C0).w,a5	; $03CAB0
	move.w	(WATER_LEVEL).w,d0	; $03CAB4
	sub.w	(CAMERA_Y_POS_COPY).w,d0	; $03CAB8
	add.w	(CAMERA_Y_POS_BG_COPY).w,d0	; $03CABC
	subi.w	#$DE,d1	; $03CAC0
	neg.w	d1	; $03CAC4
	move.w	(LEVEL_FRAME_COUNTER).w,d2	; $03CAC6
	asr.w	#1,d2	; $03CACA
	add.w	d0,d2	; $03CACC
	add.w	d0,d2	; $03CACE
loc_03CAD0:
	lea	AIZ1_WaterBGDeformDelta(pc),a6	; $03CAD0
	moveq	#$7E,d3	; $03CAD4
loc_03CAD6:
	and.w	d3,d2	; $03CAD6
	adda.w	d2,a6	; $03CAD8
	jsr	ApplyFGandBGDeformation(pc)	; $03CADA
	tst.w	($FFFFEED6).w	; $03CADE
	beq.s	locret_03CB04	; $03CAE2
	lea	(H_SCROLL_BUFFER).w,a1	; $03CAE4
	move.w	($FFFFEE98).w,d0	; $03CAE8
	neg.w	d0	; $03CAEC
	moveq	#$F,d1	; $03CAEE
loc_03CAF0:
	move.w	d0,(a1)	; $03CAF0
	addq.w	#4,a1	; $03CAF2
	move.w	d0,(a1)	; $03CAF4
	addq.w	#4,a1	; $03CAF6
	move.w	d0,(a1)	; $03CAF8
	addq.w	#4,a1	; $03CAFA
	move.w	d0,(a1)	; $03CAFC
	addq.w	#4,a1	; $03CAFE
	dbf	d1,loc_03CAF0	; $03CB00
locret_03CB04:
	rts	; $03CB04
AIZ2_DoShipLoop:
	clr.w	(LEVEL_REPEAT_OFFSET).w	; $03CB06
	move.w	(CAMERA_X_POS).w,d0	; $03CB0A
	addq.w	#4,d0	; $03CB0E
	cmp.w	($FFFFEED4).w,d0	; $03CB10
	bcs.s	loc_03CB3A	; $03CB14
	move.w	#$200,d1	; $03CB16
	move.w	d1,(LEVEL_REPEAT_OFFSET).w	; $03CB1A
	sub.w	d1,($FFFFB010).w	; $03CB1E
	sub.w	d1,($FFFFB05A).w	; $03CB22
	sub.w	d1,d0	; $03CB26
	move.w	d0,d1	; $03CB28
	andi.w	#$FFF0,d1	; $03CB2A
	subi.w	#$10,d1	; $03CB2E
	move.w	d1,(CAMERA_X_POS_ROUNDED).w	; $03CB32
	move.w	d1,($FFFFA9FE).w	; $03CB36
loc_03CB3A:
	move.w	d0,(CAMERA_X_POS).w	; $03CB3A
	move.w	d0,(CAMERA_X_POS_COPY).w	; $03CB3E
	move.w	d0,(CAMERA_MIN_X_POS).w	; $03CB42
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03CB46
	addi.w	#$18,d0	; $03CB4A
	cmp.w	($FFFFB010).w,d0	; $03CB4E
	bls.s	loc_03CB60	; $03CB52
	move.w	d0,($FFFFB010).w	; $03CB54
	move.w	#$400,($FFFFB01C).w	; $03CB58
	bra.s	locret_03CB6E	; $03CB5E
loc_03CB60:
	addi.w	#$88,d0	; $03CB60
	cmp.w	($FFFFB010).w,d0	; $03CB64
	bhi.s	locret_03CB6E	; $03CB68
	move.w	d0,($FFFFB010).w	; $03CB6A
locret_03CB6E:
	rts	; $03CB6E
Obj_AIZBattleship:
	move.l	#Obj_AIZBattleshipMain,(a0)	; $03CB70
	move.l	#$3D438,$2E(a0)	; $03CB76
	move.w	#$1A4,$32(a0)	; $03CB7E
	move.w	#$3FBC,d1	; $03CB84
	moveq	#$1,d2	; $03CB88
loc_03CB8A:
	jsr	(Create_New_Sprite3_01B458).l	; $03CB8A
	bne.s	loc_03CBA4	; $03CB90
	move.l	#Obj_BattleshipPropeller,(a1)	; $03CB92
	move.w	d1,$2E(a1)	; $03CB98
	move.w	#$3DCC,d1	; $03CB9C
	dbf	d2,loc_03CB8A	; $03CBA0
loc_03CBA4:
	lea	($FFFFFC20).w,a1	; $03CBA4
	lea	Pal_AIZBattleship(pc),a5	; $03CBA8
	moveq	#$7,d0	; $03CBAC
loc_03CBAE:
	move.l	(a5)+,(a1)+	; $03CBAE
	dbf	d0,loc_03CBAE	; $03CBB0
Obj_AIZBattleshipMain:
	subi.l	#$8800,($FFFFEE98).w	; $03CBB4
	move.w	($FFFFEE98).w,d0	; $03CBBC
	cmpi.w	#$3CDC,d0	; $03CBC0
	bpl.s	loc_03CBE0	; $03CBC4
	move.l	#Obj_AIZ2BossSmall,(a0)	; $03CBC6
	st	(EVENTS_FG_4).w	; $03CBCC
	jsr	(Create_New_Sprite3_01B458).l	; $03CBD0
	bne.s	locret_03CBDE	; $03CBD6
	move.l	#Obj_AIZ2MakeTree,(a1)	; $03CBD8
locret_03CBDE:
	rts	; $03CBDE
loc_03CBE0:
	move.w	d0,d1	; $03CBE0
	subi.w	#$3D5C,d0	; $03CBE2
	bpl.s	loc_03CBF6	; $03CBE6
	neg.w	d0	; $03CBE8
	asr.w	#1,d0	; $03CBEA
	add.w	($FFFFEEA2).w,d0	; $03CBEC
	move.w	d0,($FFFFEE9C).w	; $03CBF0
	bra.s	loc_03CC0C	; $03CBF4
loc_03CBF6:
	asr.w	#2,d1	; $03CBF6
	andi.w	#$F,d1	; $03CBF8
	lea	AIZBattleShip_BobbingMotion(pc),a1	; $03CBFC
	move.b	$0(a1,d1.w),d1	; $03CC00
	add.w	($FFFFEEA2).w,d1	; $03CC04
	move.w	d1,($FFFFEE9C).w	; $03CC08
loc_03CC0C:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03CC0C
	subq.w	#1,d0	; $03CC10
	andi.w	#$F,d0	; $03CC12
	bne.s	loc_03CC20	; $03CC16
	moveq	#-$43,d0	; $03CC18
	jsr	(loc_00160A).l	; $03CC1A
loc_03CC20:
	subq.w	#1,$32(a0)	; $03CC20
	bcc.s	locret_03CC46	; $03CC24
	movea.l	$2E(a0),a2	; $03CC26
	move.w	(a2)+,$32(a0)	; $03CC2A
	bmi.s	locret_03CC46	; $03CC2E
	jsr	(Create_New_Sprite3_01B458).l	; $03CC30
	bne.s	locret_03CC46	; $03CC36
	move.l	#Obj_AIZShipBomb,(a1)	; $03CC38
	move.w	(a2)+,$2E(a1)	; $03CC3E
	move.l	a2,$2E(a0)	; $03CC42
locret_03CC46:
	rts	; $03CC46
Obj_BattleshipPropeller:
	move.l	#Obj_BattleshipPropellerMain,(a0)	; $03CC48
	move.b	#$4,$4(a0)	; $03CC4E
	move.b	#$20,$6(a0)	; $03CC54
	move.b	#$8,$7(a0)	; $03CC5A
	move.w	#$80,$8(a0)	; $03CC60
	move.w	#$500,$A(a0)	; $03CC66
	move.l	#$3D514,$C(a0)	; $03CC6C
	move.w	#$A71,$30(a0)	; $03CC74
Obj_BattleshipPropellerMain:
	cmpi.w	#$C,(EVENTS_ROUTINE_FG).w	; $03CC7A
	bne.s	loc_03CC88	; $03CC80
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03CC82
loc_03CC88:
	lea	Ani_AIZShipPropeller(pc),a1	; $03CC88
	jsr	(Animate_Sprite_01A5E4).l	; $03CC8C
	jsr	Translate_Camera2ObjPosition(pc)	; $03CC92
	jmp	(Draw_Sprite_01A5CE).l	; $03CC96
Obj_AIZShipBomb:
	move.l	#Obj_AIZShipBombMain,(a0)	; $03CC9C
	move.b	#$4,$4(a0)	; $03CCA2
	move.b	#$18,$7(a0)	; $03CCA8
	move.w	#$80,$8(a0)	; $03CCAE
	move.w	#$500,$A(a0)	; $03CCB4
	move.l	#$3D544,$C(a0)	; $03CCBA
	move.b	#$10,$1E(a0)	; $03CCC2
	move.w	#$A60,$30(a0)	; $03CCC8
	move.w	#$6,$32(a0)	; $03CCCE
Obj_AIZShipBombMain:
	moveq	#$0,d0	; $03CCD4
	move.b	$5(a0),d0	; $03CCD6
	jmp	loc_03CCDE(pc,d0.w)	; $03CCDA
loc_03CCDE:
	bra.w	AIZShipBomb_ReadyDrop	; $03CCDE
	bra.w	AIZShipBomb_Delay	; $03CCE2
	bra.w	AIZShipBomb_Drop	; $03CCE6
AIZShipBomb_ReadyDrop:
	addq.w	#2,$30(a0)	; $03CCEA
	cmpi.w	#$A80,$30(a0)	; $03CCEE
	bcs.s	loc_03CD0E	; $03CCF4
	addq.b	#4,$5(a0)	; $03CCF6
	bra.s	loc_03CD0E	; $03CCFA
AIZShipBomb_Delay:
	subq.w	#1,$32(a0)	; $03CCFC
	bne.s	loc_03CD0E	; $03CD00
	addq.b	#4,$5(a0)	; $03CD02
	moveq	#$51,d0	; $03CD06
	jsr	(loc_00160A).l	; $03CD08
loc_03CD0E:
	jsr	Translate_Camera2ObjPosition(pc)	; $03CD0E
	jmp	(Draw_Sprite_01A5CE).l	; $03CD12
AIZShipBomb_Drop:
	move.l	$14(a0),d0	; $03CD18
	add.l	$1A(a0),d0	; $03CD1C
	move.l	d0,$14(a0)	; $03CD20
	addi.l	#$2000,$1A(a0)	; $03CD24
	swap	d0	; $03CD2C
	jsr	Translate_Camera2ObjX(pc)	; $03CD2E
	jsr	(Draw_Sprite_01A5CE).l	; $03CD32
	jsr	(ObjCheckFloorDist).l	; $03CD38
	cmpi.w	#$FFF8,d1	; $03CD3E
	bgt.s	locret_03CD96	; $03CD42
	move.w	#$10,(SCREEN_SHAKE_FLAG).w	; $03CD44
	moveq	#$4E,d0	; $03CD4A
	jsr	(loc_00160A).l	; $03CD4C
	jsr	(Create_New_Sprite3_01B458).l	; $03CD52
	bne.s	loc_03CD90	; $03CD58
	lea	AIZBombExplodeDat(pc),a2	; $03CD5A
	moveq	#$7,d1	; $03CD5E
loc_03CD60:
	move.l	#Obj_AIZBombExplosion,(a1)	; $03CD60
	move.w	$10(a0),$10(a1)	; $03CD66
	move.w	$14(a0),$14(a1)	; $03CD6C
	move.w	(a2)+,d2	; $03CD72
	add.w	d2,$10(a1)	; $03CD74
	move.w	(a2)+,d2	; $03CD78
	add.w	d2,$14(a1)	; $03CD7A
	move.w	(a2)+,$20(a1)	; $03CD7E
	move.w	(a2)+,$2E(a1)	; $03CD82
	jsr	(CreateNewSprite4).l	; $03CD86
	dbne	d1,loc_03CD60	; $03CD8C
loc_03CD90:
	move.l	#Delete_Current_Sprite_01A5BE,(a0)	; $03CD90
locret_03CD96:
	rts	; $03CD96
Translate_Camera2ObjPosition:
	move.w	$30(a0),d0	; $03CD98
	sub.w	($FFFFEE9C).w,d0	; $03CD9C
	add.w	(CAMERA_Y_POS_COPY).w,d0	; $03CDA0
Translate_Camera2ObjX:
	sub.w	(SCREEN_SHAKE_LAST_OFFSET).w,d0	; $03CDA4
	add.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03CDA8
	move.w	d0,$14(a0)	; $03CDAC
	move.w	$2E(a0),d0	; $03CDB0
	sub.w	($FFFFEE98).w,d0	; $03CDB4
	add.w	(CAMERA_X_POS_COPY).w,d0	; $03CDB8
	move.w	d0,$10(a0)	; $03CDBC
	rts	; $03CDC0
Obj_AIZBombExplosion:
	move.w	(LEVEL_REPEAT_OFFSET).w,d0	; $03CDC2
	sub.w	d0,$10(a0)	; $03CDC6
	subq.w	#1,$2E(a0)	; $03CDCA
	bmi.s	loc_03CDD2	; $03CDCE
	rts	; $03CDD0
loc_03CDD2:
	move.l	#Obj_AIZBombExplosionAnim,(a0)	; $03CDD2
	move.b	#$4,$4(a0)	; $03CDD8
	move.b	#$20,$7(a0)	; $03CDDE
	move.w	#$500,$A(a0)	; $03CDE4
	move.l	#$3D544,$C(a0)	; $03CDEA
	move.b	#$8B,$28(a0)	; $03CDF2
	bra.s	loc_03CE02	; $03CDF8
Obj_AIZBombExplosionAnim:
	move.w	(LEVEL_REPEAT_OFFSET).w,d0	; $03CDFA
	sub.w	d0,$10(a0)	; $03CDFE
loc_03CE02:
	lea	Ani_AIZ2BombExplode(pc),a1	; $03CE02
	jsr	(Animate_SpriteIrregularDelay_01A684).l	; $03CE06
	tst.b	$5(a0)	; $03CE0C
	beq.s	loc_03CE18	; $03CE10
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03CE12
loc_03CE18:
	moveq	#$4,d0	; $03CE18
	add.b	$20(a0),d0	; $03CE1A
	cmp.b	$22(a0),d0	; $03CE1E
	bls.s	loc_03CE2A	; $03CE22
	jsr	(Add_SpriteToCollisionResponseList).l	; $03CE24
loc_03CE2A:
	jmp	(Draw_Sprite_01A5CE).l	; $03CE2A
Obj_AIZ2MakeTree:
	cmpi.w	#$44D0,(CAMERA_X_POS_COPY).w	; $03CE30
	bcc.s	loc_03CE3A	; $03CE36
	rts	; $03CE38
loc_03CE3A:
	move.l	#loc_03CE4E,(a0)	; $03CE3A
	move.w	(EVENTS_FG_1).w,$2E(a0)	; $03CE40
	move.l	#$3D4CE,$30(a0)	; $03CE46
loc_03CE4E:
	movea.l	$30(a0),a2	; $03CE4E
	tst.w	(a2)	; $03CE52
	bpl.s	loc_03CE5C	; $03CE54
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03CE56
loc_03CE5C:
	move.w	(EVENTS_FG_1).w,d0	; $03CE5C
	sub.w	$2E(a0),d0	; $03CE60
	cmp.w	(a2)+,d0	; $03CE64
	bcs.s	locret_03CE7E	; $03CE66
	jsr	(Create_New_Sprite3_01B458).l	; $03CE68
	bne.s	locret_03CE7E	; $03CE6E
	move.l	#Obj_AIZ2BGTree,(a1)	; $03CE70
	move.w	(a2)+,$8(a1)	; $03CE76
	move.l	a2,$30(a0)	; $03CE7A
locret_03CE7E:
	rts	; $03CE7E
Obj_AIZ2BGTree:
	move.l	#Obj_AIZ2BGTreeMove,(a0)	; $03CE80
	move.w	#$438,$A(a0)	; $03CE86
	move.l	#$3D5DA,$C(a0)	; $03CE8C
	move.w	#$E9,$14(a0)	; $03CE94
	move.w	#$1C0,$2E(a0)	; $03CE9A
	move.w	(EVENTS_FG_1).w,$30(a0)	; $03CEA0
Obj_AIZ2BGTreeMove:
	cmpi.w	#$4880,(CAMERA_X_POS_COPY).w	; $03CEA6
	bcs.s	loc_03CEB4	; $03CEAC
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03CEAE
loc_03CEB4:
	move.w	(EVENTS_FG_1).w,d0	; $03CEB4
	sub.w	$30(a0),d0	; $03CEB8
	move.w	d0,d1	; $03CEBC
	asr.w	#2,d0	; $03CEBE
	sub.w	d0,d1	; $03CEC0
	move.w	$2E(a0),d0	; $03CEC2
	sub.w	d1,d0	; $03CEC6
	move.w	d0,$10(a0)	; $03CEC8
	cmpi.w	#$1C0,d0	; $03CECC
	bcc.s	locret_03CED8	; $03CED0
	jmp	(Draw_Sprite_01A5CE).l	; $03CED2
locret_03CED8:
	rts	; $03CED8
Obj_AIZ2BossSmall:
	move.l	#Obj_AIZ2BossSmallMain,(a0)	; $03CEDA
	move.w	#$300,$8(a0)	; $03CEE0
	move.w	#$500,$A(a0)	; $03CEE6
	move.l	#$3D5F6,$C(a0)	; $03CEEC
	move.w	#$30,$10(a0)	; $03CEF4
	move.w	#$D8,$14(a0)	; $03CEFA
	move.w	#$5,$18(a0)	; $03CF00
	clr.w	$2E(a0)	; $03CF06
	lea	($FFFFFC22).w,a1	; $03CF0A
	lea	Pal_AIZBossSmall(pc),a5	; $03CF0E
	moveq	#$6,d0	; $03CF12
loc_03CF14:
	move.l	(a5)+,(a1)+	; $03CF14
	dbf	d0,loc_03CF14	; $03CF16
Obj_AIZ2BossSmallMain:
	tst.b	$2E(a0)	; $03CF1A
	bne.s	loc_03CF2C	; $03CF1E
	cmpi.w	#$4670,(CAMERA_X_POS_COPY).w	; $03CF20
	bcs.s	locret_03CF96	; $03CF26
	st	$2E(a0)	; $03CF28
loc_03CF2C:
	cmpi.w	#$240,$10(a0)	; $03CF2C
	bcs.s	loc_03CF4C	; $03CF32
	clr.b	(SCROLL_LOCK).w	; $03CF34
	clr.w	(SPECIAL_EVENTS_ROUTINE).w	; $03CF38
	clr.w	(LEVEL_REPEAT_OFFSET).w	; $03CF3C
	move.w	#$6000,(CAMERA_MAX_X_POS).w	; $03CF40
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03CF46
loc_03CF4C:
	move.l	$10(a0),d0	; $03CF4C
	move.l	$18(a0),d1	; $03CF50
	add.l	d1,d0	; $03CF54
	move.l	d0,$10(a0)	; $03CF56
	tst.b	$2F(a0)	; $03CF5A
	bne.s	loc_03CF72	; $03CF5E
	subi.l	#$E80,d1	; $03CF60
	cmpi.l	#$FFFF0000,d1	; $03CF66
	sle	$2F(a0)	; $03CF6C
	bra.s	loc_03CF78	; $03CF70
loc_03CF72:
	addi.l	#$E80,d1	; $03CF72
loc_03CF78:
	move.l	d1,$18(a0)	; $03CF78
	jsr	(Draw_Sprite_01A5CE).l	; $03CF7C
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03CF82
	subq.w	#1,d0	; $03CF86
	andi.w	#$F,d0	; $03CF88
	bne.s	locret_03CF96	; $03CF8C
	moveq	#-$42,d0	; $03CF8E
	jsr	(loc_00160A).l	; $03CF90
locret_03CF96:
	rts	; $03CF96
AIZ2_BGDeformArray:
	dc.b $00,$10,$00,$20,$00,$38,$00,$58,$00,$28,$00,$40,$00,$38,$00,$18	; $03CF98 data
	dc.b $00,$18,$00,$90,$00,$48,$00,$10,$00,$18,$00,$20,$00,$38,$00,$58	; $03CFA8 data
	dc.b $00,$28,$00,$40,$00,$38,$00,$18,$00,$18,$00,$90,$00,$48,$00,$10	; $03CFB8 data
	dc.b $7F,$FF	; $03CFC8 data
AIZ2_BGDeformMake:
	dc.b $01,$12,$2A,$03,$10,$14,$28,$2C,$03,$0E,$16,$26,$2E,$04,$00,$0C	; $03CFCA data
	dc.b $18,$24,$30,$03,$02,$0A,$1A,$22,$03,$04,$08,$1C,$20,$01,$06,$1E	; $03CFDA data
	dc.b $FF,$00	; $03CFEA data
AIZ2_FGDeformDelta:
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03CFEC data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03CFFC data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D00C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D01C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D02C data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D03C data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D04C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D05C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D06C data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D07C data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D08C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D09C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D0AC data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D0BC data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D0CC data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D0DC data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D0EC data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D0FC data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D10C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D11C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D12C data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D13C data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D14C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D15C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D16C data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D17C data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D18C data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D19C data
	dc.b $00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00	; $03D1AC data
	dc.b $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00,$00,$00,$00	; $03D1BC data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03D1CC data
	dc.b $00,$00,$00,$01,$00,$00,$00,$00,$00,$01,$00,$01,$00,$00,$00,$00	; $03D1DC data
AIZ2_ALZ_BGDeformDelta:
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D1EC data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D1FC data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D20C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D21C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D22C data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D23C data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D24C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D25C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D26C data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D27C data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D28C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D29C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D2AC data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D2BC data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D2CC data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D2DC data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D2EC data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D2FC data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D30C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D31C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D32C data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D33C data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D34C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D35C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D36C data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D37C data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D38C data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D39C data
	dc.b $FF,$FE,$00,$01,$00,$02,$00,$02,$FF,$FF,$00,$02,$00,$02,$00,$01	; $03D3AC data
	dc.b $00,$02,$FF,$FF,$FF,$FE,$FF,$FE,$FF,$FE,$00,$01,$FF,$FF,$FF,$FF	; $03D3BC data
	dc.b $FF,$FF,$00,$00,$FF,$FE,$00,$00,$00,$00,$00,$00,$FF,$FE,$00,$00	; $03D3CC data
	dc.b $FF,$FE,$00,$02,$00,$00,$FF,$FE,$00,$02,$00,$02,$FF,$FF,$FF,$FE	; $03D3DC data
Pal_AIZBattleship:
	binclude "Levels/AIZ/Palettes/Battleship.bin"	; whole_file_exact_match
Pal_AIZBossSmall:
	binclude "Levels/AIZ/Palettes/Boss Small.bin"	; whole_file_exact_match
AIZBattleShip_BobbingMotion:
	dc.b $04,$04,$03,$03,$02,$01,$01,$00,$00,$00,$01,$01,$02,$03,$03,$04	; $03D428 data
AIZBattleship_BombScript:
	dc.b $00,$20,$3F,$5C,$00,$20,$3F,$2C,$00,$20,$3F,$5C,$00,$20,$3F,$2C	; $03D438 data
	dc.b $00,$20,$3F,$5C,$00,$38,$3F,$2C,$00,$20,$3E,$DC,$00,$20,$3E,$AC	; $03D448 data
	dc.b $00,$20,$3E,$DC,$00,$20,$3E,$AC,$00,$20,$3E,$DC,$00,$38,$3E,$AC	; $03D458 data
	dc.b $00,$20,$3E,$5C,$00,$20,$3E,$2C,$00,$20,$3E,$5C,$00,$20,$3E,$2C	; $03D468 data
	dc.b $00,$20,$3E,$5C,$00,$38,$3E,$2C,$00,$40,$3D,$EC,$00,$40,$3D,$EC	; $03D478 data
	dc.b $00,$40,$3D,$EC,$FF,$FF	; $03D488 data
AIZBombExplodeDat:
	dc.b $00,$00,$FF,$C4,$00,$00,$00,$0A,$00,$00,$FF,$F4,$01,$01,$00,$09	; $03D48E data
	dc.b $FF,$FC,$FF,$CC,$00,$00,$00,$08,$00,$0C,$FF,$FC,$01,$01,$00,$07	; $03D49E data
	dc.b $FF,$F4,$FF,$FC,$01,$01,$00,$05,$00,$08,$FF,$DC,$00,$00,$00,$04	; $03D4AE data
	dc.b $FF,$F8,$FF,$E4,$00,$00,$00,$02,$00,$00,$FF,$F4,$00,$00,$00,$00	; $03D4BE data
AIZMakeTreeScript:
	dc.b $00,$00,$02,$80,$00,$32,$03,$80,$00,$8E,$02,$80,$01,$03,$03,$80	; $03D4CE data
	dc.b $01,$79,$02,$80,$01,$C6,$03,$80,$02,$33,$02,$80,$02,$A0,$03,$80	; $03D4DE data
	dc.b $03,$0A,$02,$80,$03,$7C,$03,$80,$03,$C7,$02,$80,$04,$01,$03,$80	; $03D4EE data
	dc.b $04,$39,$02,$80,$04,$6E,$03,$80,$04,$CA,$02,$80,$05,$0C,$03,$80	; $03D4FE data
	dc.b $05,$57,$02,$80,$FF,$FF	; $03D50E data
Map_AIZShipPropeller:
	dc.b $00,$08,$00,$10,$00,$18,$00,$20	; $03D514 data
word_03D51C:
	dc.b $00,$01,$F0,$03,$A0,$00,$FF,$FC	; $03D51C data
word_03D524:
	dc.b $00,$01,$F4,$02,$A0,$04,$FF,$FC	; $03D524 data
word_03D52C:
	dc.b $00,$01,$FC,$00,$A0,$07,$FF,$FC	; $03D52C data
word_03D534:
	dc.b $00,$01,$F4,$02,$B0,$04,$FF,$FC	; $03D534 data
Ani_AIZShipPropeller:
	dc.b $00,$02	; $03D53C data
byte_03D53E:
	dc.b $02,$00,$01,$02,$03,$FF	; $03D53E data
Map_AIZ2BombExplode:
	dc.b $00,$18,$00,$20,$00,$28,$00,$30,$00,$38,$00,$40,$00,$48,$00,$50	; $03D544 data
	dc.b $00,$58,$00,$60,$00,$68,$00,$70	; $03D554 data
word_03D55C:
	dc.b $00,$01,$F0,$0B,$20,$08,$FF,$F4	; $03D55C data
word_03D564:
	dc.b $00,$01,$FC,$0E,$00,$14,$FF,$F0	; $03D564 data
word_03D56C:
	dc.b $00,$01,$F4,$0F,$00,$20,$FF,$F0	; $03D56C data
word_03D574:
	dc.b $00,$01,$F4,$0F,$00,$30,$FF,$F0	; $03D574 data
word_03D57C:
	dc.b $00,$01,$F4,$0E,$00,$40,$FF,$F0	; $03D57C data
word_03D584:
	dc.b $00,$01,$F4,$0E,$00,$4C,$FF,$F0	; $03D584 data
word_03D58C:
	dc.b $00,$01,$00,$05,$00,$58,$FF,$F8	; $03D58C data
word_03D594:
	dc.b $00,$01,$FC,$0A,$00,$5C,$FF,$F4	; $03D594 data
word_03D59C:
	dc.b $00,$01,$FC,$0A,$00,$65,$FF,$F4	; $03D59C data
word_03D5A4:
	dc.b $00,$01,$FC,$0A,$00,$6E,$FF,$F4	; $03D5A4 data
word_03D5AC:
	dc.b $00,$01,$FC,$0A,$00,$77,$FF,$F4	; $03D5AC data
word_03D5B4:
	dc.b $00,$01,$FC,$09,$00,$80,$FF,$F4	; $03D5B4 data
Ani_AIZ2BombExplode:
	dc.b $00,$04,$00,$10	; $03D5BC data
byte_03D5C0:
	dc.b $01,$03,$02,$04,$03,$05,$04,$05,$05,$05,$FC,$00	; $03D5C0 data
byte_03D5CC:
	dc.b $06,$02,$07,$03,$08,$04,$09,$05,$0A,$05,$0B,$05,$FC,$00	; $03D5CC data
Map_AIZ2BGTree:
	dc.b $00,$02	; $03D5DA data
word_03D5DC:
	dc.b $00,$04,$C0,$07,$40,$00,$00,$00,$E0,$07,$40,$00,$00,$00,$00,$07	; $03D5DC data
	dc.b $40,$00,$00,$00,$20,$07,$40,$00,$00,$00	; $03D5EC data
Map_AIZ2BossSmall:
	dc.b $00,$02	; $03D5F6 data
word_03D5F8:
	dc.b $00,$06,$E4,$0E,$20,$86,$FF,$F0,$F4,$00,$20,$92,$FF,$E8,$F4,$00	; $03D5F8 data
	dc.b $20,$93,$00,$10,$FC,$0E,$20,$94,$FF,$E0,$FC,$0E,$20,$A0,$00,$00	; $03D608 data
	dc.b $14,$0C,$20,$AC,$FF,$F0	; $03D618 data
HCZ1_ScreenInit:
	clr.w	($FFFFEEE8).w	; $03D61E
	jsr	Reset_TileOffsetPositionActual(pc)	; $03D622
	jmp	Refresh_PlaneFull(pc)	; $03D626
HCZ1_ScreenEvent:
	jmp	DrawTilesAsYouMove(pc)	; $03D62A
HCZ1_BackgroundInit:
	jsr	HCZ1_Deform(pc)	; $03D62E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03D632
	moveq	#$0,d1	; $03D636
	jsr	Refresh_PlaneFull(pc)	; $03D638
	moveq	#$60,d0	; $03D63C
	cmp.w	($FFFFEEE2).w,d0	; $03D63E
	blt.s	loc_03D64C	; $03D642
	neg.w	d0	; $03D644
	cmp.w	($FFFFEEE2).w,d0	; $03D646
	bgt.s	loc_03D650	; $03D64A
loc_03D64C:
	move.w	d0,($FFFFEEE2).w	; $03D64C
loc_03D650:
	lea	HCZ1_BGDeformArray(pc),a4	; $03D650
	lea	(HSCROLL_TABLE).w,a5	; $03D654
	jmp	ApplyDeformation(pc)	; $03D658
HCZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03D65C
	jmp	loc_03D664(pc,d0.w)	; $03D660
loc_03D664:
	bra.w	HCZ1BGE_Normal	; $03D664
	bra.w	HCZ1BGE_DoTransition	; $03D668
HCZ1BGE_Normal:
	tst.w	(EVENTS_FG_5).w	; $03D66C
	beq.s	loc_03D6C8	; $03D670
	clr.w	(EVENTS_FG_5).w	; $03D672
	movem.l	d7/a0/a2/a3,-(a7)	; $03D676
	lea	($3C18EE).l,a1	; $03D67A
	lea	($FFFF0A00).l,a2	; $03D680
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03D686
	lea	($3BF17C).l,a1	; $03D68C
	lea	($FFFF9558).w,a2	; $03D692
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03D696
	lea	($3BFA6C).l,a1	; $03D69C
	move.w	#$2360,d2	; $03D6A2
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03D6A6
	moveq	#$10,d0	; $03D6AC
	jsr	(loc_001984).l	; $03D6AE
	moveq	#$11,d0	; $03D6B4
	jsr	(loc_001984).l	; $03D6B6
	movem.l	(a7)+,d7/a0/a2/a3	; $03D6BC
	st	($FFFFEEE8).w	; $03D6C0
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03D6C4
loc_03D6C8:
	jsr	HCZ1_Deform(pc)	; $03D6C8
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03D6CC
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03D6D0
	moveq	#$0,d1	; $03D6D4
	moveq	#$20,d6	; $03D6D6
	jsr	Draw_TileRow(pc)	; $03D6D8
	lea	HCZ1_BGDeformArray(pc),a4	; $03D6DC
	lea	(HSCROLL_TABLE).w,a5	; $03D6E0
	jmp	ApplyDeformation(pc)	; $03D6E4
HCZ1BGE_DoTransition:
	tst.b	(KOS_MODULES_LEFT).w	; $03D6E8
	bne.w	loc_03D778	; $03D6EC
	move.w	#$101,(CURRENT_ZONE).w	; $03D6F0
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03D6F6
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03D6FA
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03D6FE
	clr.b	(BOSS_FLAG).w	; $03D702
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03D706
	jsr	Clear_Switches(pc)	; $03D70A
	move.l	#$38D26,($FFFFB172).w	; $03D70E
	move.b	#$1,($FFFFB19E).w	; $03D716
	movem.l	d7/a0/a2/a3,-(a7)	; $03D71C
	jsr	(Load_Level).l	; $03D720
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03D726
	jsr	(loc_005AC2).l	; $03D72C
	move.w	#$6A0,d0	; $03D732
	move.w	d0,(WATER_LEVEL).w	; $03D736
	move.w	d0,(MEAN_WATER_LEVEL).w	; $03D73A
	move.w	d0,(TARGET_WATER_LEVEL).w	; $03D73E
	moveq	#$D,d0	; $03D742
	jsr	(loc_003510).l	; $03D744
	movem.l	(a7)+,d7/a0/a2/a3	; $03D74A
	move.w	#$3600,d0	; $03D74E
	moveq	#$0,d1	; $03D752
	sub.w	d0,($FFFFB010).w	; $03D754
	sub.w	d0,($FFFFB05A).w	; $03D758
	jsr	Offset_ObjectsDuringTransition(pc)	; $03D75C
	sub.w	d0,(CAMERA_X_POS).w	; $03D760
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03D764
	sub.w	d0,(CAMERA_MIN_X_POS).w	; $03D768
	sub.w	d0,(CAMERA_MAX_X_POS).w	; $03D76C
	jsr	Reset_TileOffsetPositionActual(pc)	; $03D770
	clr.w	(EVENTS_ROUTINE_BG).w	; $03D774
loc_03D778:
	jsr	HCZ1_Deform(pc)	; $03D778
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03D77C
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03D780
	moveq	#$0,d1	; $03D784
	moveq	#$20,d6	; $03D786
	jsr	Draw_TileRow(pc)	; $03D788
	lea	HCZ1_BGDeformArray(pc),a4	; $03D78C
	lea	(HSCROLL_TABLE).w,a5	; $03D790
	jmp	ApplyDeformation(pc)	; $03D794
HCZ1_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03D798
	subi.w	#$610,d0	; $03D79C
	move.w	d0,d1	; $03D7A0
	asr.w	#2,d0	; $03D7A2
	move.w	d0,d2	; $03D7A4
	addi.w	#$190,d0	; $03D7A6
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03D7AA
	sub.w	d1,d2	; $03D7AE
	move.w	d2,($FFFFEEE2).w	; $03D7B0
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03D7B4
	swap	d0	; $03D7B8
	clr.w	d0	; $03D7BA
	tst.w	d2	; $03D7BC
	beq.w	loc_03D874	; $03D7BE
	move.l	d0,d1	; $03D7C2
	move.l	d0,d3	; $03D7C4
	asr.l	#7,d3	; $03D7C6
	moveq	#$2F,d4	; $03D7C8
	cmpi.w	#$FFA0,d2	; $03D7CA
	bgt.s	loc_03D7EC	; $03D7CE
	lea	($FFFFA81A).w,a1	; $03D7D0
loc_03D7D4:
	swap	d1	; $03D7D4
	move.w	d1,(a1)+	; $03D7D6
	swap	d1	; $03D7D8
	sub.l	d3,d1	; $03D7DA
	swap	d1	; $03D7DC
	move.w	d1,(a1)+	; $03D7DE
	swap	d1	; $03D7E0
	sub.l	d3,d1	; $03D7E2
	dbf	d4,loc_03D7D4	; $03D7E4
	bra.w	loc_03D874	; $03D7E8
loc_03D7EC:
	lea	($FFFFA99A).w,a1	; $03D7EC
loc_03D7F0:
	swap	d1	; $03D7F0
	move.w	d1,-(a1)	; $03D7F2
	swap	d1	; $03D7F4
	sub.l	d3,d1	; $03D7F6
	swap	d1	; $03D7F8
	move.w	d1,-(a1)	; $03D7FA
	swap	d1	; $03D7FC
	sub.l	d3,d1	; $03D7FE
	dbf	d4,loc_03D7F0	; $03D800
	cmpi.w	#$60,d2	; $03D804
	bge.s	loc_03D874	; $03D808
	lea	($FFFFA8DA).w,a1	; $03D80A
	lea	(a1),a5	; $03D80E
	lea	($180000).l,a6	; $03D810
	move.w	d2,d1	; $03D816
	bmi.s	loc_03D848	; $03D818
	move.w	d1,d3	; $03D81A
	neg.w	d3	; $03D81C
	addi.w	#$60,d3	; $03D81E
	lsl.w	#5,d3	; $03D822
	adda.w	d3,a6	; $03D824
	add.w	d3,d3	; $03D826
	adda.w	d3,a6	; $03D828
	subq.w	#1,d1	; $03D82A
	moveq	#$0,d3	; $03D82C
	lsr.w	#1,d1	; $03D82E
	bcc.s	loc_03D83A	; $03D830
loc_03D832:
	move.b	(a6)+,d3	; $03D832
	add.w	d3,d3	; $03D834
	move.w	$0(a5,d3.w),(a1)+	; $03D836
loc_03D83A:
	move.b	(a6)+,d3	; $03D83A
	add.w	d3,d3	; $03D83C
	move.w	$0(a5,d3.w),(a1)+	; $03D83E
	dbf	d1,loc_03D832	; $03D842
	bra.s	loc_03D874	; $03D846
loc_03D848:
	move.w	d1,d3	; $03D848
	addi.w	#$60,d3	; $03D84A
	lsl.w	#5,d3	; $03D84E
	adda.w	d3,a6	; $03D850
	add.w	d3,d3	; $03D852
	adda.w	d3,a6	; $03D854
	neg.w	d1	; $03D856
	subq.w	#1,d1	; $03D858
	moveq	#$0,d3	; $03D85A
	lsr.w	#1,d1	; $03D85C
	bcc.s	loc_03D868	; $03D85E
loc_03D860:
	move.b	(a6)+,d3	; $03D860
	add.w	d3,d3	; $03D862
	move.w	$0(a5,d3.w),-(a1)	; $03D864
loc_03D868:
	move.b	(a6)+,d3	; $03D868
	add.w	d3,d3	; $03D86A
	move.w	$0(a5,d3.w),-(a1)	; $03D86C
	dbf	d1,loc_03D860	; $03D870
loc_03D874:
	move.l	d0,d1	; $03D874
	asr.l	#2,d0	; $03D876
	asr.l	#5,d1	; $03D878
	lea	(HSCROLL_TABLE).w,a1	; $03D87A
	swap	d0	; $03D87E
	move.w	d0,(a1)	; $03D880
	move.w	d0,$18(a1)	; $03D882
	move.w	d0,d3	; $03D886
	swap	d0	; $03D888
	sub.l	d1,d0	; $03D88A
	swap	d0	; $03D88C
	move.w	d0,$2(a1)	; $03D88E
	move.w	d0,$16(a1)	; $03D892
	swap	d0	; $03D896
	sub.l	d1,d0	; $03D898
	swap	d0	; $03D89A
	move.w	d0,$4(a1)	; $03D89C
	move.w	d0,$14(a1)	; $03D8A0
	swap	d0	; $03D8A4
	sub.l	d1,d0	; $03D8A6
	swap	d0	; $03D8A8
	move.w	d0,$6(a1)	; $03D8AA
	move.w	d0,$12(a1)	; $03D8AE
	swap	d0	; $03D8B2
	sub.l	d1,d0	; $03D8B4
	swap	d0	; $03D8B6
	move.w	d0,$8(a1)	; $03D8B8
	move.w	d0,$10(a1)	; $03D8BC
	swap	d0	; $03D8C0
	sub.l	d1,d0	; $03D8C2
	swap	d0	; $03D8C4
	move.w	d0,$A(a1)	; $03D8C6
	move.w	d0,$E(a1)	; $03D8CA
	swap	d0	; $03D8CE
	sub.l	d1,d0	; $03D8D0
	swap	d0	; $03D8D2
	move.w	d0,$C(a1)	; $03D8D4
	move.w	d0,$19A(a1)	; $03D8D8
	move.w	d0,d4	; $03D8DC
	tst.w	d2	; $03D8DE
	bpl.s	loc_03D902	; $03D8E0
	lea	($FFFFA8DA).w,a1	; $03D8E2
	moveq	#$2F,d0	; $03D8E6
loc_03D8E8:
	move.w	d4,(a1)+	; $03D8E8
	move.w	d4,(a1)+	; $03D8EA
	dbf	d0,loc_03D8E8	; $03D8EC
	moveq	#$5F,d0	; $03D8F0
	add.w	d2,d0	; $03D8F2
	bmi.s	locret_03D920	; $03D8F4
	lea	($FFFFA81A).w,a1	; $03D8F6
loc_03D8FA:
	move.w	d3,(a1)+	; $03D8FA
	dbf	d0,loc_03D8FA	; $03D8FC
	bra.s	locret_03D920	; $03D900
loc_03D902:
	lea	($FFFFA81A).w,a1	; $03D902
	moveq	#$2F,d0	; $03D906
loc_03D908:
	move.w	d3,(a1)+	; $03D908
	move.w	d3,(a1)+	; $03D90A
	dbf	d0,loc_03D908	; $03D90C
	moveq	#$5F,d0	; $03D910
	sub.w	d2,d0	; $03D912
	bmi.s	locret_03D920	; $03D914
	lea	($FFFFA99A).w,a1	; $03D916
loc_03D91A:
	move.w	d4,-(a1)	; $03D91A
	dbf	d0,loc_03D91A	; $03D91C
locret_03D920:
	rts	; $03D920
HCZ1_BGDeformArray:
	dc.b $00,$40,$00,$08,$00,$08,$00,$05,$00,$05,$00,$06,$00,$F0,$00,$06	; $03D922 data
	dc.b $00,$05,$00,$05,$00,$08,$00,$08,$00,$30,$80,$C0,$7F,$FF	; $03D932 data
HCZ2_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03D940
	jmp	Refresh_PlaneFull(pc)	; $03D944
HCZ2_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03D948
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03D94C
	jmp	DrawTilesAsYouMove(pc)	; $03D950
HCZ2_BackgroundInit:
	cmpi.w	#$C00,(CAMERA_X_POS_COPY).w	; $03D954
	bcc.s	loc_03D97A	; $03D95A
	cmpi.w	#$500,(CAMERA_Y_POS_COPY).w	; $03D95C
	bcs.s	loc_03D97A	; $03D962
	move.w	#$4,(EVENTS_ROUTINE_BG).w	; $03D964
	jsr	HCZ2_WallMove(pc)	; $03D96A
	jsr	Reset_TileOffsetPositionEff(pc)	; $03D96E
	jsr	Refresh_PlaneFull(pc)	; $03D972
	jmp	PlainDeformation(pc)	; $03D976
loc_03D97A:
	move.w	#$10,(EVENTS_ROUTINE_BG).w	; $03D97A
	jsr	HCZ2_Deform(pc)	; $03D980
	jsr	Reset_TileOffsetPositionEff(pc)	; $03D984
	moveq	#$0,d1	; $03D988
	jsr	Refresh_PlaneFull(pc)	; $03D98A
	lea	HCZ2_BGDeformArray(pc),a4	; $03D98E
	lea	(HSCROLL_TABLE).w,a5	; $03D992
	jmp	ApplyDeformation(pc)	; $03D996
HCZ2_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03D99A
	jmp	loc_03D9A2(pc,d0.w)	; $03D99E
loc_03D9A2:
	bra.w	HCZ2BGE_WallMoveInit	; $03D9A2
	bra.w	HCZ2BGE_WallMove	; $03D9A6
	bra.w	HCZ2BGE_NormalTransition	; $03D9AA
	bra.w	HCZ2BGE_NormalRefresh	; $03D9AE
	bra.w	HCZ2BGE_Normal	; $03D9B2
HCZ2BGE_WallMoveInit:
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03D9B6
HCZ2BGE_WallMove:
	tst.w	(EVENTS_FG_5).w	; $03D9BA
	bne.s	loc_03D9FE	; $03D9BE
	jsr	HCZ2_WallMove(pc)	; $03D9C0
	jsr	DrawBGAsYouMove(pc)	; $03D9C4
	jsr	PlainDeformation(pc)	; $03D9C8
	jsr	ShakeScreen_Setup(pc)	; $03D9CC
	jsr	Get_BGActualEffectiveDiff(pc)	; $03D9D0
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03D9D4
	move.w	($FFFFB010).w,d0	; $03D9D8
	cmpi.w	#$3F0,d0	; $03D9DC
	bcs.s	locret_03D9FC	; $03D9E0
	cmpi.w	#$C10,d0	; $03D9E2
	bcc.s	locret_03D9FC	; $03D9E6
	move.w	($FFFFB014).w,d0	; $03D9E8
	cmpi.w	#$600,d0	; $03D9EC
	bcs.s	locret_03D9FC	; $03D9F0
	cmpi.w	#$840,d0	; $03D9F2
	bcc.s	locret_03D9FC	; $03D9F6
	st	(BACKGROUND_COLLISION_FLAG).w	; $03D9F8
locret_03D9FC:
	rts	; $03D9FC
loc_03D9FE:
	clr.w	(EVENTS_FG_5).w	; $03D9FE
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03DA02
	bpl.s	loc_03DA0C	; $03DA06
	clr.w	(SCREEN_SHAKE_FLAG).w	; $03DA08
loc_03DA0C:
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03DA0C
	move.w	#$F0,(DRAW_DELAYED_POSITION).w	; $03DA10
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03DA16
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03DA1C
HCZ2BGE_NormalTransition:
	move.w	#$400,d1	; $03DA20
	moveq	#$0,d2	; $03DA24
	jsr	Draw_PlaneVertSingleBottomUp(pc)	; $03DA26
	bpl.w	PlainDeformation	; $03DA2A
	jsr	HCZ2_Deform(pc)	; $03DA2E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03DA32
	addi.w	#$E0,d0	; $03DA36
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03DA3A
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03DA3E
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03DA42
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03DA48
	bra.s	loc_03DA52	; $03DA4C
HCZ2BGE_NormalRefresh:
	jsr	HCZ2_Deform(pc)	; $03DA4E
loc_03DA52:
	moveq	#$0,d1	; $03DA52
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03DA54
	jsr	Draw_PlaneVertBottomUp(pc)	; $03DA58
	bpl.s	loc_03DA68	; $03DA5C
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03DA5E
	bra.s	loc_03DA68	; $03DA62
HCZ2BGE_Normal:
	jsr	HCZ2_Deform(pc)	; $03DA64
loc_03DA68:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03DA68
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03DA6C
	moveq	#$0,d1	; $03DA70
	moveq	#$20,d6	; $03DA72
	jsr	Draw_TileRow(pc)	; $03DA74
	lea	HCZ2_BGDeformArray(pc),a4	; $03DA78
	lea	(HSCROLL_TABLE).w,a5	; $03DA7C
	jmp	ApplyDeformation(pc)	; $03DA80
HCZ2_WallMove:
	cmpi.b	#$6,($FFFFB005).w	; $03DA84
	bcc.s	loc_03DAE6	; $03DA8A
	move.l	#$E000,d0	; $03DA8C
	cmpi.w	#$A88,($FFFFB010).w	; $03DA92
	bcs.s	loc_03DAA0	; $03DA98
	move.l	#$14000,d0	; $03DA9A
loc_03DAA0:
	move.w	(EVENTS_BG).w,d1	; $03DAA0
	beq.s	loc_03DAC2	; $03DAA4
	cmpi.w	#$FA00,d1	; $03DAA6
	bgt.s	loc_03DACE	; $03DAAA
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03DAAC
	bpl.s	loc_03DAE6	; $03DAB0
	move.w	#$E,(SCREEN_SHAKE_FLAG).w	; $03DAB2
	moveq	#$5F,d0	; $03DAB8
	jsr	(loc_00160A).l	; $03DABA
	bra.s	loc_03DAE6	; $03DAC0
loc_03DAC2:
	cmpi.w	#$680,($FFFFB010).w	; $03DAC2
	bcs.s	loc_03DAE6	; $03DAC8
	st	(SCREEN_SHAKE_FLAG).w	; $03DACA
loc_03DACE:
	sub.l	d0,(EVENTS_BG).w	; $03DACE
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03DAD2
	subq.w	#1,d0	; $03DAD6
	andi.w	#$F,d0	; $03DAD8
	bne.s	loc_03DAE6	; $03DADC
	moveq	#$6F,d0	; $03DADE
	jsr	(loc_00160A).l	; $03DAE0
loc_03DAE6:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03DAE6
	subi.w	#$500,d0	; $03DAEA
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03DAEE
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03DAF2
	subi.w	#$200,d0	; $03DAF6
	add.w	(EVENTS_BG).w,d0	; $03DAFA
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03DAFE
	rts	; $03DB02
HCZ2_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03DB04
	asr.w	#2,d0	; $03DB08
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03DB0A
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03DB0E
	swap	d0	; $03DB12
	clr.w	d0	; $03DB14
	asr.l	#1,d0	; $03DB16
	move.l	d0,d1	; $03DB18
	asr.l	#3,d1	; $03DB1A
	lea	(HSCROLL_TABLE).w,a1	; $03DB1C
	lea	HCZ2_BGDeformIndex(pc),a5	; $03DB20
	moveq	#$0,d2	; $03DB24
loc_03DB26:
	move.b	(a5)+,d3	; $03DB26
	bmi.s	loc_03DB3E	; $03DB28
	ext.w	d3	; $03DB2A
	swap	d0	; $03DB2C
loc_03DB2E:
	move.b	(a5)+,d2	; $03DB2E
	move.w	d0,$0(a1,d2.w)	; $03DB30
	dbf	d3,loc_03DB2E	; $03DB34
	swap	d0	; $03DB38
	sub.l	d1,d0	; $03DB3A
	bra.s	loc_03DB26	; $03DB3C
loc_03DB3E:
	move.w	$12(a1),d0	; $03DB3E
	sub.w	$A(a1),d0	; $03DB42
	move.w	d0,($FFFFEEE2).w	; $03DB46
	move.w	$6(a1),d0	; $03DB4A
	sub.w	$12(a1),d0	; $03DB4E
	move.w	d0,($FFFFEEE4).w	; $03DB52
	move.w	$4(a1),d0	; $03DB56
	sub.w	$12(a1),d0	; $03DB5A
	move.w	d0,($FFFFEEE6).w	; $03DB5E
	rts	; $03DB62
HCZ2_BGDeformArray:
	dc.b $00,$08,$00,$08,$00,$90,$00,$10,$00,$08,$00,$30,$00,$18,$00,$08	; $03DB64 data
	dc.b $00,$08,$00,$A8,$00,$30,$00,$18,$00,$08,$00,$08,$00,$A8,$00,$30	; $03DB74 data
	dc.b $00,$18,$00,$08,$00,$08,$00,$B0,$00,$10,$00,$08,$7F,$FF	; $03DB84 data
HCZ2_BGDeformIndex:
	dc.b $03,$0A,$14,$1E,$2C,$02,$0C,$16,$20,$05,$00,$08,$0E,$18,$22,$2A	; $03DB92 data
	dc.b $03,$02,$10,$1A,$24,$01,$12,$1C,$01,$06,$28,$01,$04,$26,$FF,$00	; $03DBA2 data
MGZ1_ScreenInit:
	clr.w	($FFFFEEE8).w	; $03DBB2
	jsr	Reset_TileOffsetPositionActual(pc)	; $03DBB6
	jmp	Refresh_PlaneFull(pc)	; $03DBBA
MGZ1_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03DBBE
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03DBC2
	jsr	Do_ShakeSound(pc)	; $03DBC6
	jmp	DrawTilesAsYouMove(pc)	; $03DBCA
MGZ1_BackgroundInit:
	jsr	MGZ1_Deform(pc)	; $03DBCE
	moveq	#$0,d0	; $03DBD2
	moveq	#$0,d1	; $03DBD4
	jsr	Refresh_PlaneFull(pc)	; $03DBD6
	lea	MGZ1_BGDeformArray(pc),a4	; $03DBDA
	lea	(HSCROLL_TABLE).w,a5	; $03DBDE
	jmp	ApplyDeformation(pc)	; $03DBE2
MGZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03DBE6
	jmp	loc_03DBEE(pc,d0.w)	; $03DBEA
loc_03DBEE:
	bra.w	MGZ1BGE_Normal	; $03DBEE
	bra.w	MGZ1BGE_Transition	; $03DBF2
MGZ1BGE_Normal:
	tst.w	(EVENTS_FG_5).w	; $03DBF6
	beq.s	loc_03DC46	; $03DBFA
	clr.w	(EVENTS_FG_5).w	; $03DBFC
	movem.l	d7/a0/a2/a3,-(a7)	; $03DC00
	lea	($3CB1C4).l,a1	; $03DC04
	lea	($FFFF6B00).l,a2	; $03DC0A
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03DC10
	lea	($3C9CD2).l,a1	; $03DC16
	lea	($FFFF9C60).w,a2	; $03DC1C
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03DC20
	lea	($3CA132).l,a1	; $03DC26
	move.w	#$4A40,d2	; $03DC2C
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03DC30
	moveq	#$14,d0	; $03DC36
	jsr	(loc_001984).l	; $03DC38
	movem.l	(a7)+,d7/a0/a2/a3	; $03DC3E
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03DC42
loc_03DC46:
	jsr	MGZ1_Deform(pc)	; $03DC46
	lea	MGZ1_BGDeformArray(pc),a4	; $03DC4A
	lea	(HSCROLL_TABLE).w,a5	; $03DC4E
	jsr	ApplyDeformation(pc)	; $03DC52
	jmp	ShakeScreen_Setup(pc)	; $03DC56
MGZ1BGE_Transition:
	tst.b	(KOS_MODULES_LEFT).w	; $03DC5A
	bne.w	loc_03DCF2	; $03DC5E
	move.w	#$201,(CURRENT_ZONE).w	; $03DC62
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03DC68
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03DC6C
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03DC70
	clr.b	(BOSS_FLAG).w	; $03DC74
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03DC78
	jsr	Clear_Switches(pc)	; $03DC7C
	movem.l	d7/a0/a2/a3,-(a7)	; $03DC80
	jsr	(Load_Level).l	; $03DC84
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03DC8A
	moveq	#$F,d0	; $03DC90
	jsr	(loc_003510).l	; $03DC92
	movem.l	(a7)+,d7/a0/a2/a3	; $03DC98
	move.w	#$2E00,d0	; $03DC9C
	move.w	#$600,d1	; $03DCA0
	sub.w	d0,($FFFFB010).w	; $03DCA4
	sub.w	d1,($FFFFB014).w	; $03DCA8
	sub.w	d0,($FFFFB05A).w	; $03DCAC
	sub.w	d1,($FFFFB05E).w	; $03DCB0
	jsr	Offset_ObjectsDuringTransition(pc)	; $03DCB4
	sub.w	d0,(CAMERA_X_POS).w	; $03DCB8
	sub.w	d1,(CAMERA_Y_POS).w	; $03DCBC
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03DCC0
	sub.w	d1,(CAMERA_Y_POS_COPY).w	; $03DCC4
	sub.w	d0,(CAMERA_MIN_X_POS).w	; $03DCC8
	sub.w	d0,(CAMERA_MAX_X_POS).w	; $03DCCC
	sub.w	d1,(CAMERA_MIN_Y_POS).w	; $03DCD0
	sub.w	d1,(CAMERA_MAX_Y_POS).w	; $03DCD4
	move.w	(CAMERA_MAX_Y_POS).w,(CAMERA_TARGET_MAX_Y_POS).w	; $03DCD8
	jsr	Reset_TileOffsetPositionActual(pc)	; $03DCDE
	clr.l	($FFFFEEE2).w	; $03DCE2
	clr.w	($FFFFEEE6).w	; $03DCE6
	clr.w	($FFFFEEA2).w	; $03DCEA
	clr.w	(EVENTS_ROUTINE_BG).w	; $03DCEE
loc_03DCF2:
	jsr	MGZ1_Deform(pc)	; $03DCF2
	lea	MGZ1_BGDeformArray(pc),a4	; $03DCF6
	lea	(HSCROLL_TABLE).w,a5	; $03DCFA
	jmp	ApplyDeformation(pc)	; $03DCFE
MGZ1_Deform:
	move.w	(SCREEN_SHAKE_OFFSET).w,(CAMERA_Y_POS_BG_COPY).w	; $03DD02
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03DD08
	swap	d0	; $03DD0C
	clr.w	d0	; $03DD0E
	asr.l	#2,d0	; $03DD10
	move.l	d0,d1	; $03DD12
	asr.l	#4,d1	; $03DD14
	lea	($FFFFA81C).w,a1	; $03DD16
	moveq	#$8,d2	; $03DD1A
loc_03DD1C:
	swap	d0	; $03DD1C
	move.w	d0,-(a1)	; $03DD1E
	swap	d0	; $03DD20
	sub.l	d1,d0	; $03DD22
	dbf	d2,loc_03DD1C	; $03DD24
	lea	(HSCROLL_TABLE).w,a1	; $03DD28
	move.l	($FFFFA81C).w,d2	; $03DD2C
	addi.l	#$500,($FFFFA81C).w	; $03DD30
	asr.l	#1,d0	; $03DD38
	moveq	#$4,d3	; $03DD3A
loc_03DD3C:
	add.l	d2,d0	; $03DD3C
	addi.l	#$500,d2	; $03DD3E
	swap	d0	; $03DD44
	move.w	d0,(a1)+	; $03DD46
	swap	d0	; $03DD48
	add.l	d1,d0	; $03DD4A
	dbf	d3,loc_03DD3C	; $03DD4C
	move.w	-$2(a1),d0	; $03DD50
	move.w	-$4(a1),-$2(a1)	; $03DD54
	move.w	d0,-$4(a1)	; $03DD5A
	rts	; $03DD5E
Do_ShakeSound:
	cmpi.b	#$6,($FFFFB005).w	; $03DD60
	bcc.s	locret_03DD88	; $03DD66
	tst.w	($FFFFEEE8).w	; $03DD68
	bne.s	locret_03DD88	; $03DD6C
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03DD6E
	bpl.s	locret_03DD88	; $03DD72
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03DD74
	subq.w	#1,d0	; $03DD78
	andi.w	#$F,d0	; $03DD7A
	bne.s	locret_03DD88	; $03DD7E
	moveq	#$6F,d0	; $03DD80
	jsr	(loc_00160A).l	; $03DD82
locret_03DD88:
	rts	; $03DD88
MGZ1_BGDeformArray:
	dc.b $00,$10,$00,$04,$00,$04,$00,$08,$00,$08,$00,$08,$00,$0D,$00,$13	; $03DD8A data
	dc.b $00,$08,$00,$08,$00,$08,$00,$08,$00,$18,$7F,$FF	; $03DD9A data
MGZ2_ScreenInit:
	clr.l	($FFFFEEE2).w	; $03DDA6
	clr.l	($FFFFEEE6).w	; $03DDAA
	jsr	Reset_TileOffsetPositionActual(pc)	; $03DDAE
	jmp	Refresh_PlaneFull(pc)	; $03DDB2
MGZ2_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03DDB6
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03DDBA
	jsr	Do_ShakeSound(pc)	; $03DDBE
	move.w	(EVENTS_ROUTINE_FG).w,d0	; $03DDC2
	jmp	loc_03DDCA(pc,d0.w)	; $03DDC6
loc_03DDCA:
	bra.w	MGZ2SE_Normal	; $03DDCA
	bra.w	MGZ2SE_Collapse	; $03DDCE
	bra.w	MGZ2SE_MoveBG	; $03DDD2
MGZ2SE_Normal:
	tst.w	(EVENTS_FG_4).w	; $03DDD6
	bne.s	loc_03DDE8	; $03DDDA
	jsr	MGZ2_QuakeEvent(pc)	; $03DDDC
	jsr	MGZ2_ChunkEvent(pc)	; $03DDE0
	jmp	DrawTilesAsYouMove(pc)	; $03DDE4
loc_03DDE8:
	clr.w	(EVENTS_FG_4).w	; $03DDE8
	st	($FFFFEEE8).w	; $03DDEC
	move.w	#$14,(SCREEN_SHAKE_FLAG).w	; $03DDF0
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03DDF6
MGZ2SE_Collapse:
	jsr	MGZ2_LevelCollapse(pc)	; $03DDFA
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03DDFE
	bmi.s	loc_03DE08	; $03DE02
	jmp	DrawTilesAsYouMove(pc)	; $03DE04
loc_03DE08:
	lea	MGZ2_FGVScrollArray(pc),a4	; $03DE08
	lea	($FFFFA900).w,a5	; $03DE0C
	moveq	#$F,d6	; $03DE10
	moveq	#$A,d5	; $03DE12
	jmp	DrawTilesVDeform(pc)	; $03DE14
MGZ2SE_MoveBG:
	move.l	($FFFFEEDA).w,d0	; $03DE18
	cmpi.l	#$50000,d0	; $03DE1C
	bcc.s	loc_03DE2E	; $03DE22
	addi.l	#$800,d0	; $03DE24
	move.l	d0,($FFFFEEDA).w	; $03DE2A
loc_03DE2E:
	swap	d0	; $03DE2E
	add.w	d0,($FFFFEEDE).w	; $03DE30
	jmp	DrawTilesAsYouMove(pc)	; $03DE34
MGZ2_LevelCollapse:
	cmpi.b	#$6,($FFFFB005).w	; $03DE38
	bcc.w	locret_03DF92	; $03DE3E
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03DE42
	bmi.w	loc_03DEF8	; $03DE46
	bne.w	locret_03DF92	; $03DE4A
	movea.w	$38(a3),a1	; $03DE4E
	lea	$79(a1),a1	; $03DE52
	move.w	-$8(a3),d0	; $03DE56
	subq.w	#3,d0	; $03DE5A
	moveq	#$2,d1	; $03DE5C
loc_03DE5E:
	clr.b	(a1)+	; $03DE5E
	clr.b	(a1)+	; $03DE60
	clr.b	(a1)+	; $03DE62
	adda.w	d0,a1	; $03DE64
	dbf	d1,loc_03DE5E	; $03DE66
	lea	($FFFFA902).w,a1	; $03DE6A
	lea	($FFFFA93C).w,a5	; $03DE6E
	lea	$28(a5),a6	; $03DE72
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03DE76
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03DE7A
	moveq	#$9,d1	; $03DE7E
loc_03DE80:
	move.w	d0,(a1)	; $03DE80
	addq.w	#4,a1	; $03DE82
	clr.l	(a5)+	; $03DE84
	clr.l	(a6)+	; $03DE86
	dbf	d1,loc_03DE80	; $03DE88
	jsr	(Create_New_Sprite_01B450).l	; $03DE8C
	bne.s	loc_03DEE6	; $03DE92
	move.w	#$3C90,d1	; $03DE94
	move.l	#$5C00790,d2	; $03DE98
	move.l	#$FFFFA93C,d3	; $03DE9E
	moveq	#$9,d4	; $03DEA4
loc_03DEA6:
	move.l	#Obj_MGZ2LevelCollapseSolid,(a1)	; $03DEA6
	move.w	d1,$10(a1)	; $03DEAC
	move.w	d2,$2E(a1)	; $03DEB0
	move.l	d3,$30(a1)	; $03DEB4
	swap	d2	; $03DEB8
	jsr	(CreateNewSprite4).l	; $03DEBA
	bne.s	loc_03DEE6	; $03DEC0
	move.l	#Obj_MGZ2LevelCollapseSolid,(a1)	; $03DEC2
	move.w	d1,$10(a1)	; $03DEC8
	move.w	d2,$2E(a1)	; $03DECC
	move.l	d3,$30(a1)	; $03DED0
	addi.w	#$20,d1	; $03DED4
	swap	d2	; $03DED8
	addq.l	#4,d3	; $03DEDA
	jsr	(CreateNewSprite4).l	; $03DEDC
	dbne	d4,loc_03DEA6	; $03DEE2
loc_03DEE6:
	st	(SCREEN_SHAKE_FLAG).w	; $03DEE6
	clr.w	($FFFFEED8).w	; $03DEEA
	st	($FFFFEEA2).w	; $03DEEE
	move.w	#$4,(SPECIAL_V_INT_ROUTINE).w	; $03DEF2
loc_03DEF8:
	lea	($FFFFA900).w,a1	; $03DEF8
	lea	$28(a1),a4	; $03DEFC
	lea	$14(a4),a5	; $03DF00
	lea	MGZ2_CollapseScrollDelay(pc),a6	; $03DF04
	move.w	($FFFFEED8).w,d0	; $03DF08
	addq.w	#1,($FFFFEED8).w	; $03DF0C
	moveq	#$A,d1	; $03DF10
	moveq	#$9,d2	; $03DF12
loc_03DF14:
	cmp.w	(a6)+,d0	; $03DF14
	bcs.s	loc_03DF20	; $03DF16
	addi.l	#$500,$64(a1)	; $03DF18
loc_03DF20:
	move.l	$64(a1),d3	; $03DF20
	add.l	d3,(a5)+	; $03DF24
	move.w	-$4(a5),d3	; $03DF26
	cmpi.w	#$2E0,d3	; $03DF2A
	bcs.s	loc_03DF36	; $03DF2E
	move.w	#$2E0,d3	; $03DF30
	subq.w	#1,d1	; $03DF34
loc_03DF36:
	move.w	(CAMERA_Y_POS_COPY).w,d4	; $03DF36
	sub.w	d3,d4	; $03DF3A
	move.w	d4,(a4)+	; $03DF3C
	move.w	d4,(a1)	; $03DF3E
	addq.w	#4,a1	; $03DF40
	dbf	d2,loc_03DF14	; $03DF42
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03DF46
	subq.w	#1,d0	; $03DF4A
	andi.w	#$F,d0	; $03DF4C
	bne.s	loc_03DF5A	; $03DF50
	moveq	#-$34,d0	; $03DF52
	jsr	(loc_00160A).l	; $03DF54
loc_03DF5A:
	tst.w	d1	; $03DF5A
	bne.s	locret_03DF92	; $03DF5C
	movea.w	$2C(a3),a1	; $03DF5E
	lea	$79(a1),a1	; $03DF62
	move.w	-$8(a3),d0	; $03DF66
	subq.w	#3,d0	; $03DF6A
	moveq	#$2,d1	; $03DF6C
loc_03DF6E:
	clr.b	(a1)+	; $03DF6E
	clr.b	(a1)+	; $03DF70
	clr.b	(a1)+	; $03DF72
	adda.w	d0,a1	; $03DF74
	dbf	d1,loc_03DF6E	; $03DF76
	clr.w	(SCREEN_SHAKE_FLAG).w	; $03DF7A
	clr.l	($FFFFEEDA).w	; $03DF7E
	move.w	(CAMERA_X_POS_COPY).w,($FFFFEEDE).w	; $03DF82
	move.w	#$C,(SPECIAL_V_INT_ROUTINE).w	; $03DF88
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03DF8E
locret_03DF92:
	rts	; $03DF92
MGZ2_QuakeEvent:
	move.w	($FFFFB010).w,d0	; $03DF94
	move.w	($FFFFB014).w,d1	; $03DF98
	move.w	($FFFFEEE2).w,d2	; $03DF9C
	jmp	loc_03DFA4(pc,d2.w)	; $03DFA0
loc_03DFA4:
	bra.w	MGZ2_QuakeEventCheck	; $03DFA4
	bra.w	MGZ2_QuakeEvent1	; $03DFA8
	bra.w	MGZ2_QuakeEvent2	; $03DFAC
	bra.w	MGZ2_QuakeEvent3	; $03DFB0
	bra.w	MGZ2_QuakeEvent1Cont	; $03DFB4
	bra.w	MGZ2_QuakeEvent2Cont	; $03DFB8
	bra.w	MGZ2_QuakeEvent3Cont	; $03DFBC
MGZ2_QuakeEventCheck:
	lea	($FFFFEEE4).w,a5	; $03DFC0
	lea	MGZ2_QuakeEventArray(pc),a1	; $03DFC4
	moveq	#$4,d2	; $03DFC8
	moveq	#$2,d3	; $03DFCA
loc_03DFCC:
	tst.b	(a5)	; $03DFCC
	bne.s	loc_03E014	; $03DFCE
	cmp.w	(a1),d0	; $03DFD0
	bcs.s	loc_03E014	; $03DFD2
	cmp.w	$2(a1),d0	; $03DFD4
	bcc.s	loc_03E014	; $03DFD8
	cmp.w	$4(a1),d1	; $03DFDA
	bcs.s	loc_03E014	; $03DFDE
	cmp.w	$6(a1),d1	; $03DFE0
	bcc.s	loc_03E014	; $03DFE4
	move.w	d2,($FFFFEEE2).w	; $03DFE6
	move.w	$8(a1),d0	; $03DFEA
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $03DFEE
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $03DFF2
	move.w	$A(a1),d0	; $03DFF6
	cmpi.w	#$4,d2	; $03DFFA
	bne.s	loc_03E00A	; $03DFFE

 if * <> $3E000
  fatal "Section size changed: General/Objects/Objects_03C000.asm"
 endif
