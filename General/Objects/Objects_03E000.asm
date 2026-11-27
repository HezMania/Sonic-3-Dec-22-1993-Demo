; ROM $03E000-$040000 (end exclusive)
 if * <> $3E000
  fatal "Section start moved: General/Objects/Objects_03E000.asm"
 endif

	move.w	d0,(CAMERA_MAX_X_POS).w	; $03E000
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03E004
	rts	; $03E008
loc_03E00A:
	move.w	d0,(CAMERA_MIN_X_POS).w	; $03E00A
	move.w	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03E00E
	rts	; $03E012
loc_03E014:
	lea	$C(a1),a1	; $03E014
	addq.w	#1,a5	; $03E018
	addq.w	#4,d2	; $03E01A
	dbf	d3,loc_03DFCC	; $03E01C
	rts	; $03E020
MGZ2_QuakeEvent1:
	cmpi.w	#$780,d0	; $03E022
	bcs.w	loc_03E0F8	; $03E026
	move.w	(CAMERA_MAX_X_POS).w,d0	; $03E02A
	cmp.w	(CAMERA_X_POS).w,d0	; $03E02E
	bhi.s	locret_03E064	; $03E032
	move.w	d0,(CAMERA_MIN_X_POS).w	; $03E034
	move.w	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03E038
	st	($FFFFEEE4).w	; $03E03C
	addi.w	#$C,($FFFFEEE2).w	; $03E040
	st	(SCREEN_SHAKE_FLAG).w	; $03E046
	jsr	(Create_New_Sprite_01B450).l	; $03E04A
	bne.s	locret_03E064	; $03E050
	move.l	#$4B240,(a1)	; $03E052
	move.w	#$8E0,$10(a1)	; $03E058
	move.w	#$690,$14(a1)	; $03E05E
locret_03E064:
	rts	; $03E064
MGZ2_QuakeEvent2:
	cmpi.w	#$3200,d0	; $03E066
	bcc.w	loc_03E0F8	; $03E06A
	move.w	(CAMERA_MIN_X_POS).w,d0	; $03E06E
	cmp.w	(CAMERA_X_POS).w,d0	; $03E072
	bcs.s	locret_03E0AE	; $03E076
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03E078
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03E07C
	st	($FFFFEEE5).w	; $03E080
	addi.w	#$C,($FFFFEEE2).w	; $03E084
	st	(SCREEN_SHAKE_FLAG).w	; $03E08A
	jsr	(Create_New_Sprite_01B450).l	; $03E08E
	bne.s	locret_03E0AE	; $03E094
	move.l	#$4B240,(a1)	; $03E096
	bset	#$0,$4(a1)	; $03E09C
	move.w	#$2FA0,$10(a1)	; $03E0A2
	move.w	#$2D0,$14(a1)	; $03E0A8
locret_03E0AE:
	rts	; $03E0AE
MGZ2_QuakeEvent3:
	cmpi.w	#$3480,d0	; $03E0B0
	bcc.s	loc_03E0F8	; $03E0B4
	move.w	(CAMERA_MIN_X_POS).w,d0	; $03E0B6
	cmp.w	(CAMERA_X_POS).w,d0	; $03E0BA
	bcs.s	locret_03E0F6	; $03E0BE
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03E0C0
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03E0C4
	st	($FFFFEEE6).w	; $03E0C8
	addi.w	#$C,($FFFFEEE2).w	; $03E0CC
	st	(SCREEN_SHAKE_FLAG).w	; $03E0D2
	jsr	(Create_New_Sprite_01B450).l	; $03E0D6
	bne.s	locret_03E0F6	; $03E0DC
	move.l	#$4B240,(a1)	; $03E0DE
	bset	#$0,$4(a1)	; $03E0E4
	move.w	#$3300,$10(a1)	; $03E0EA
	move.w	#$790,$14(a1)	; $03E0F0
locret_03E0F6:
	rts	; $03E0F6
loc_03E0F8:
	move.w	#$1000,d0	; $03E0F8
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $03E0FC
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $03E100
	move.l	#$6000,d0	; $03E104
	move.l	d0,(CAMERA_MIN_X_POS).w	; $03E10A
	move.l	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03E10E
	clr.w	($FFFFEEE2).w	; $03E112
	rts	; $03E116
MGZ2_QuakeEvent1Cont:
	cmpi.w	#$980,($FFFFB010).w	; $03E118
	bcc.s	loc_03E14C	; $03E11E
	rts	; $03E120
MGZ2_QuakeEvent2Cont:
	cmpi.w	#$100,($FFFFB014).w	; $03E122
	bcc.s	locret_03E140	; $03E128
	cmpi.w	#$2F80,($FFFFB010).w	; $03E12A
	bcs.s	locret_03E140	; $03E130
	move.w	#$6000,d0	; $03E132
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03E136
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03E13A
	bra.s	loc_03E14C	; $03E13E
locret_03E140:
	rts	; $03E140
MGZ2_QuakeEvent3Cont:
	cmpi.w	#$3200,($FFFFB010).w	; $03E142
	bcs.s	loc_03E14C	; $03E148
	rts	; $03E14A
loc_03E14C:
	move.w	#$1000,d0	; $03E14C
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $03E150
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $03E154
	clr.w	($FFFFEEE2).w	; $03E158
	rts	; $03E15C
MGZ2_ChunkEvent:
	move.w	($FFFFEED6).w,d0	; $03E15E
	jmp	loc_03E166(pc,d0.w)	; $03E162
loc_03E166:
	bra.w	MGZ2_ChunkEventCheck	; $03E166
	bra.w	MGZ2_ChunkEvent1	; $03E16A
	bra.w	MGZ2_ChunkEvent2_3	; $03E16E
	bra.w	MGZ2_ChunkEvent2_3	; $03E172
	bra.w	MGZ2_ChunkEventReset	; $03E176
	rts	; $03E17A
MGZ2_ChunkEventCheck:
	move.w	($FFFFB010).w,d0	; $03E17C
	move.w	($FFFFB014).w,d1	; $03E180
	lea	MGZ2_ChunkEventArray(pc),a1	; $03E184
	moveq	#$4,d2	; $03E188
	moveq	#$2,d3	; $03E18A
loc_03E18C:
	cmp.w	(a1),d0	; $03E18C
	bcs.s	loc_03E1AE	; $03E18E
	cmp.w	$2(a1),d0	; $03E190
	bcc.s	loc_03E1AE	; $03E194
	cmp.w	$4(a1),d1	; $03E196
	bcs.s	loc_03E1AE	; $03E19A
	cmp.w	$6(a1),d1	; $03E19C
	bcc.s	loc_03E1AE	; $03E1A0
	cmpi.w	#$4,d2	; $03E1A2
	bne.s	loc_03E1BA	; $03E1A6
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03E1A8
	bmi.s	loc_03E1BA	; $03E1AC
loc_03E1AE:
	lea	$C(a1),a1	; $03E1AE
	addq.w	#4,d2	; $03E1B2
	dbf	d3,loc_03E18C	; $03E1B4
	rts	; $03E1B8
loc_03E1BA:
	move.w	d2,($FFFFEED6).w	; $03E1BA
	clr.w	($FFFFEED8).w	; $03E1BE
	clr.w	($FFFFEEDA).w	; $03E1C2
	move.w	$8(a1),($FFFFEEDC).w	; $03E1C6
	move.w	$A(a1),($FFFFEEDE).w	; $03E1CC
MGZ2_ChunkEvent1:
	move.w	($FFFFEED8).w,d0	; $03E1D2
	cmpi.w	#$5C,d0	; $03E1D6
	bcs.s	loc_03E20E	; $03E1DA
	clr.w	(SCREEN_SHAKE_FLAG).w	; $03E1DC
	clr.w	(CAMERA_MIN_X_POS).w	; $03E1E0
	clr.w	(CAMERA_TARGET_MIN_X_POS).w	; $03E1E4
	move.w	#$10,($FFFFEED6).w	; $03E1E8
	rts	; $03E1EE
MGZ2_ChunkEvent2_3:
	move.w	($FFFFEED8).w,d0	; $03E1F0
	cmpi.w	#$5C,d0	; $03E1F4
	bcs.s	loc_03E20E	; $03E1F8
	move.w	#$6000,d0	; $03E1FA
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03E1FE
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03E202
	move.w	#$14,($FFFFEED6).w	; $03E206
	rts	; $03E20C
loc_03E20E:
	subq.w	#1,($FFFFEEDA).w	; $03E20E
	bpl.s	locret_03E26C	; $03E212
	move.w	#$6,($FFFFEEDA).w	; $03E214
	move.w	d0,d2	; $03E21A
	bsr.s	MGZ2_ModifyChunk	; $03E21C
	move.w	($FFFFEEDC).w,d0	; $03E21E
	addi.w	#$80,d0	; $03E222
	sub.w	(CAMERA_X_POS_COPY).w,d0	; $03E226
	bcs.s	locret_03E26C	; $03E22A
	cmpi.w	#$1C0,d0	; $03E22C
	bcc.s	locret_03E26C	; $03E230
	move.w	($FFFFEEDE).w,d0	; $03E232
	lea	MGZ2_ScreenRedrawArray(pc),a1	; $03E236
	add.w	$0(a1,d2.w),d0	; $03E23A
	move.w	$2(a1,d2.w),d2	; $03E23E
loc_03E242:
	move.w	(CAMERA_Y_POS_COPY).w,d3	; $03E242
	and.w	(CAMERA_Y_POS_MASK).w,d3	; $03E246
	cmp.w	d3,d0	; $03E24A
	bcs.s	loc_03E264	; $03E24C
	addi.w	#$F0,d3	; $03E24E
	cmp.w	d3,d0	; $03E252
	bcc.s	loc_03E264	; $03E254
	move.w	($FFFFEEDC).w,d1	; $03E256
	moveq	#$8,d6	; $03E25A
	swap	d2	; $03E25C
	jsr	Setup_TileRowDraw(pc)	; $03E25E
	swap	d2	; $03E262
loc_03E264:
	addi.w	#$10,d0	; $03E264
	dbf	d2,loc_03E242	; $03E268
locret_03E26C:
	rts	; $03E26C
MGZ2_ChunkEventReset:
	cmpi.w	#$2A00,($FFFFB010).w	; $03E26E
	bcs.s	locret_03E27E	; $03E274
	clr.w	($FFFFEED6).w	; $03E276
	moveq	#$5C,d0	; $03E27A
	bra.s	MGZ2_ModifyChunk	; $03E27C
locret_03E27E:
	rts	; $03E27E
MGZ2_ModifyChunk:
	lea	MGZ2_ChunkReplaceArray(pc),a1	; $03E280
	lea	($FF5880).l,a5	; $03E284
	bsr.s	sub_03E292	; $03E28A
	lea	($FF7500).l,a5	; $03E28C
sub_03E292:
	lea	($3CBBB4).l,a4	; $03E292
	adda.w	$0(a1,d0.w),a4	; $03E298
	moveq	#$7,d1	; $03E29C
loc_03E29E:
	move.l	(a4)+,(a5)+	; $03E29E
	move.l	(a4)+,(a5)+	; $03E2A0
	move.l	(a4)+,(a5)+	; $03E2A2
	move.l	(a4)+,(a5)+	; $03E2A4
	dbf	d1,loc_03E29E	; $03E2A6
	addq.w	#2,d0	; $03E2AA
	move.w	d0,($FFFFEED8).w	; $03E2AC
	rts	; $03E2B0
Obj_MGZ2LevelCollapseSolid:
	cmpi.w	#$8,(EVENTS_ROUTINE_FG).w	; $03E2B2
	bne.s	loc_03E2C0	; $03E2B8
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03E2BA
loc_03E2C0:
	movea.l	$30(a0),a1	; $03E2C0
	move.w	$2E(a0),d0	; $03E2C4
	add.w	(a1),d0	; $03E2C8
	move.w	d0,$14(a0)	; $03E2CA
	move.b	#$10,$7(a0)	; $03E2CE
	bset	#$7,$2A(a0)	; $03E2D4
	moveq	#$1B,d1	; $03E2DA
	moveq	#$40,d2	; $03E2DC
	moveq	#$40,d3	; $03E2DE
	move.w	$10(a0),d4	; $03E2E0
	jmp	(SolidObjectFull2).l	; $03E2E4
MGZ2_QuakeEventArray:
	dc.b $07,$80,$07,$C0,$05,$80,$06,$00,$05,$A0,$07,$E0,$31,$C0,$32,$00	; $03E2EA data
	dc.b $01,$C0,$02,$80,$01,$E0,$2F,$60,$34,$40,$34,$80,$06,$80,$07,$00	; $03E2FA data
	dc.b $06,$A0,$32,$C0	; $03E30A data
MGZ2_ChunkEventArray:
	dc.b $0F,$68,$0F,$78,$05,$00,$05,$80,$0F,$00,$05,$00,$36,$80,$37,$00	; $03E30E data
	dc.b $02,$F0,$03,$80,$37,$00,$02,$80,$30,$00,$30,$80,$07,$70,$08,$00	; $03E31E data
	dc.b $30,$80,$07,$00	; $03E32E data
MGZ2_ScreenRedrawArray:
	dc.b $00,$40,$00,$03,$00,$50,$00,$03,$00,$50,$00,$04,$00,$60,$00,$04	; $03E332 data
	dc.b $00,$60,$00,$03,$00,$70,$00,$02,$00,$70,$00,$03,$00,$80,$00,$03	; $03E342 data
	dc.b $00,$80,$00,$03,$00,$80,$00,$04,$00,$80,$00,$04,$00,$80,$00,$04	; $03E352 data
	dc.b $00,$80,$00,$05,$00,$90,$00,$05,$00,$A0,$00,$04,$00,$90,$00,$06	; $03E362 data
	dc.b $00,$80,$00,$06,$00,$90,$00,$06,$00,$A0,$00,$05,$00,$B0,$00,$04	; $03E372 data
	dc.b $00,$C0,$00,$03,$00,$D0,$00,$02,$00,$E0,$00,$01	; $03E382 data
MGZ2_ChunkReplaceArray:
	dc.b $01,$00,$05,$00,$01,$80,$05,$80,$02,$00,$06,$00,$02,$80,$06,$80	; $03E38E data
	dc.b $03,$00,$07,$00,$03,$80,$07,$80,$00,$00,$08,$00,$00,$00,$08,$80	; $03E39E data
	dc.b $00,$00,$09,$00,$00,$00,$09,$80,$00,$00,$0A,$00,$00,$00,$0A,$80	; $03E3AE data
	dc.b $00,$00,$0B,$00,$00,$00,$0B,$80,$00,$00,$0C,$00,$00,$00,$0C,$80	; $03E3BE data
	dc.b $00,$00,$0D,$00,$00,$00,$0D,$80,$00,$00,$0E,$00,$00,$00,$0E,$80	; $03E3CE data
	dc.b $00,$00,$0F,$00,$00,$00,$0F,$80,$00,$00,$10,$00,$00,$80,$04,$80	; $03E3DE data
MGZ2_CollapseScrollDelay:
	dc.b $00,$0A,$00,$10,$00,$02,$00,$08,$00,$0E,$00,$06,$00,$00,$00,$0C	; $03E3EE data
	dc.b $00,$12,$00,$04	; $03E3FE data
MGZ2_FGVScrollArray:
	dc.b $3C,$A0,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20	; $03E402 data
	dc.b $00,$20,$7F,$FF	; $03E412 data
MGZ2_BackgroundInit:
	jsr	MGZ2_ClearBottomBG(pc)	; $03E416
	move.w	#$4,(EVENTS_ROUTINE_BG).w	; $03E41A
	clr.w	($FFFFEEA2).w	; $03E420
	move.w	($FFFFB010).w,d0	; $03E424
	move.w	($FFFFB014).w,d1	; $03E428
	cmpi.w	#$500,d1	; $03E42C
	bcc.s	loc_03E452	; $03E430
	cmpi.w	#$3800,d0	; $03E432
	bcs.s	loc_03E49E	; $03E436
	move.w	#$4,(EVENTS_BG).w	; $03E438
	move.l	#$3E75A,d1	; $03E43E
	cmpi.w	#$3A80,d0	; $03E444
	bcs.s	loc_03E494	; $03E448
	move.w	#$220,($FFFFEED4).w	; $03E44A
	bra.s	loc_03E49E	; $03E450
loc_03E452:
	cmpi.w	#$800,d1	; $03E452
	bcs.s	loc_03E478	; $03E456
	cmpi.w	#$34C0,d0	; $03E458
	bcs.s	loc_03E49E	; $03E45C
	move.w	#$8,(EVENTS_BG).w	; $03E45E
	move.l	#$3E76E,d1	; $03E464
	cmpi.w	#$3800,d0	; $03E46A
	bcs.s	loc_03E494	; $03E46E
	move.w	#$1D0,($FFFFEED4).w	; $03E470
	bra.s	loc_03E49E	; $03E476
loc_03E478:
	cmpi.w	#$3900,d0	; $03E478
	bcs.s	loc_03E49E	; $03E47C
	move.w	#$C,(EVENTS_BG).w	; $03E47E
	move.w	#$1D0,($FFFFEED4).w	; $03E484
	st	($FFFFEEE0).w	; $03E48A
	clr.l	($FFFFA838).w	; $03E48E
	bra.s	loc_03E49E	; $03E492
loc_03E494:
	jsr	(Create_New_Sprite_01B450).l	; $03E494
	bne.s	loc_03E49E	; $03E49A
	move.l	d1,(a1)	; $03E49C
loc_03E49E:
	jsr	MGZ2_BGDeform(pc)	; $03E49E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03E4A2
	clr.l	(HSCROLL_TABLE).w	; $03E4A6
	move.w	d2,($FFFFA806).w	; $03E4AA
	lea	MGZ2_BGDrawArray(pc),a4	; $03E4AE
	lea	(HSCROLL_TABLE).w,a5	; $03E4B2
	jsr	Refresh_PlaneTileDeform(pc)	; $03E4B6
	lea	MGZ2_BGDeformArray(pc),a4	; $03E4BA
	lea	($FFFFA808).w,a5	; $03E4BE
	jmp	ApplyDeformation(pc)	; $03E4C2
MGZ2_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03E4C6
	jmp	loc_03E4CE(pc,d0.w)	; $03E4CA
loc_03E4CE:
	bra.w	MGZ2BGE_GoRefresh	; $03E4CE
	bra.w	MGZ2BGE_Normal	; $03E4D2
	bra.w	MGZ2BGE_Refresh	; $03E4D6
MGZ2BGE_GoRefresh:
	jsr	MGZ2_ClearBottomBG(pc)	; $03E4DA
	clr.l	(HSCROLL_TABLE).w	; $03E4DE
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03E4E2
	bra.s	loc_03E522	; $03E4E6
MGZ2BGE_Normal:
	jsr	MGZ2_BGEventTrigger(pc)	; $03E4E8
	bne.s	loc_03E522	; $03E4EC
	jsr	MGZ2_BGDeform(pc)	; $03E4EE
loc_03E4F2:
	lea	MGZ2_BGDrawArray(pc),a4	; $03E4F2
	lea	(HSCROLL_TABLE).w,a5	; $03E4F6
	moveq	#$20,d6	; $03E4FA
	moveq	#$2,d5	; $03E4FC
	jsr	Draw_BG(pc)	; $03E4FE
	lea	MGZ2_BGDeformArray(pc),a4	; $03E502
	lea	($FFFFA808).w,a5	; $03E506
	jsr	ApplyDeformation(pc)	; $03E50A
	lea	MGZ2_FGVScrollArray(pc),a4	; $03E50E
	lea	($FFFFA926).w,a5	; $03E512
	jsr	Apply_FGVScroll(pc)	; $03E516
	jsr	Get_BGActualEffectiveDiff(pc)	; $03E51A
	jmp	ShakeScreen_Setup(pc)	; $03E51E
loc_03E522:
	jsr	MGZ2_BGDeform(pc)	; $03E522
	jsr	Reset_TileOffsetPositionEff(pc)	; $03E526
	move.w	d2,($FFFFA806).w	; $03E52A
	addi.w	#$E0,d0	; $03E52E
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03E532
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03E536
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03E53A
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03E540
	bra.s	loc_03E54A	; $03E544
MGZ2BGE_Refresh:
	jsr	MGZ2_BGDeform(pc)	; $03E546
loc_03E54A:
	lea	MGZ2_BGDrawArray(pc),a4	; $03E54A
	lea	($FFFFA7FC).w,a5	; $03E54E
	move.w	(CAMERA_Y_POS_BG_COPY).w,d1	; $03E552
	jsr	Draw_PlaneVertBottomUpComplex(pc)	; $03E556
	bpl.s	loc_03E4F2	; $03E55A
	subq.w	#4,(EVENTS_ROUTINE_BG).w	; $03E55C
	bra.s	loc_03E4F2	; $03E560
MGZ2_BGDeform:
	move.w	(EVENTS_BG).w,d0	; $03E562
	jmp	loc_03E56A(pc,d0.w)	; $03E566
loc_03E56A:
	bra.w	loc_03E5B0	; $03E56A
	bra.w	loc_03E586	; $03E56E
	bra.w	loc_03E57C	; $03E572
	move.w	#$500,d1	; $03E576
	bra.s	loc_03E5B2	; $03E57A
loc_03E57C:
	move.w	#$8F0,d1	; $03E57C
	move.w	#$3200,d2	; $03E580
	bra.s	loc_03E58E	; $03E584
loc_03E586:
	move.w	#$1E0,d1	; $03E586
	move.w	#$3580,d2	; $03E58A
loc_03E58E:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03E58E
	sub.w	d1,d0	; $03E592
	add.w	($FFFFEED4).w,d0	; $03E594
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03E598
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03E59C
	sub.w	d2,d0	; $03E5A0
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03E5A2
	move.w	d0,($FFFFA804).w	; $03E5A6
	move.w	d0,($FFFFA836).w	; $03E5AA
	bra.s	loc_03E5DE	; $03E5AE
loc_03E5B0:
	moveq	#$0,d1	; $03E5B0
loc_03E5B2:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03E5B2
	move.w	(SCREEN_SHAKE_OFFSET).w,d2	; $03E5B6
	sub.w	d2,d0	; $03E5BA
	sub.w	d1,d0	; $03E5BC
	swap	d0	; $03E5BE
	clr.w	d0	; $03E5C0
	asr.l	#4,d0	; $03E5C2
	move.l	d0,d1	; $03E5C4
	add.l	d0,d0	; $03E5C6
	add.l	d1,d0	; $03E5C8
	swap	d0	; $03E5CA
	add.w	d2,d0	; $03E5CC
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03E5CE
	clr.w	(CAMERA_X_POS_BG_COPY).w	; $03E5D2
	clr.w	($FFFFA804).w	; $03E5D6
	clr.w	($FFFFA836).w	; $03E5DA
loc_03E5DE:
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03E5DE
	cmpi.w	#$8,(EVENTS_ROUTINE_FG).w	; $03E5E2
	bne.s	loc_03E5EE	; $03E5E8
	move.w	($FFFFEEDE).w,d0	; $03E5EA
loc_03E5EE:
	swap	d0	; $03E5EE
	clr.w	d0	; $03E5F0
	asr.l	#1,d0	; $03E5F2
	move.l	d0,d1	; $03E5F4
	asr.l	#3,d1	; $03E5F6
	move.l	d1,d2	; $03E5F8
	asr.l	#2,d2	; $03E5FA
	lea	($FFFFA836).w,a1	; $03E5FC
	moveq	#$7,d3	; $03E600
loc_03E602:
	swap	d0	; $03E602
	move.w	d0,-(a1)	; $03E604
	swap	d0	; $03E606
	sub.l	d1,d0	; $03E608
	dbf	d3,loc_03E602	; $03E60A
	tst.w	($FFFFEEE0).w	; $03E60E
	bne.s	loc_03E61C	; $03E612
	addi.l	#$800,($FFFFA838).w	; $03E614
loc_03E61C:
	move.l	($FFFFA838).w,d1	; $03E61C
	lea	($FFFFA808).w,a1	; $03E620
	lea	MGZ2_BGDeformIndex(pc),a5	; $03E624
	move.l	d2,d0	; $03E628
	asr.l	#1,d2	; $03E62A
	moveq	#$E,d3	; $03E62C
loc_03E62E:
	move.w	(a5)+,d4	; $03E62E
	add.l	d1,d0	; $03E630
	swap	d0	; $03E632
	move.w	d0,$0(a1,d4.w)	; $03E634
	swap	d0	; $03E638
	add.l	d2,d0	; $03E63A
	dbf	d3,loc_03E62E	; $03E63C
	lea	MGZ2_BGDeformOffset(pc),a5	; $03E640
	moveq	#$16,d0	; $03E644
loc_03E646:
	move.w	(a5)+,d1	; $03E646
	add.w	d1,(a1)+	; $03E648
	dbf	d0,loc_03E646	; $03E64A
	rts	; $03E64E
MGZ2_ClearBottomBG:
	move.w	(a3),d0	; $03E650
	addq.w	#8,d0	; $03E652
	move.w	d0,$74(a3)	; $03E654
	move.w	d0,$78(a3)	; $03E658
	move.w	d0,$7C(a3)	; $03E65C
	rts	; $03E660
MGZ2_BGEventTrigger:
	tst.w	($FFFFEEA2).w	; $03E662
	beq.s	loc_03E66A	; $03E666
	rts	; $03E668
loc_03E66A:
	move.w	($FFFFB010).w,d0	; $03E66A
	move.w	($FFFFB014).w,d1	; $03E66E
	move.w	(EVENTS_BG).w,d2	; $03E672
	jmp	loc_03E67A(pc,d2.w)	; $03E676
loc_03E67A:
	bra.w	loc_03E708	; $03E67A
	bra.w	loc_03E6DA	; $03E67E
	bra.w	loc_03E6A2	; $03E682
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03E686
	cmpi.w	#$800,d1	; $03E68A
	bcs.w	loc_03E756	; $03E68E
	cmpi.w	#$3A40,d0	; $03E692
	bcs.w	loc_03E756	; $03E696
	move.w	#$8,(EVENTS_BG).w	; $03E69A
	rts	; $03E6A0
loc_03E6A2:
	st	(BACKGROUND_COLLISION_FLAG).w	; $03E6A2
	cmpi.w	#$800,d1	; $03E6A6
	bcc.s	loc_03E6C0	; $03E6AA
	cmpi.w	#$3900,d0	; $03E6AC
	bcs.w	loc_03E756	; $03E6B0
	st	($FFFFEEE0).w	; $03E6B4
	clr.l	($FFFFA838).w	; $03E6B8
	moveq	#$C,d0	; $03E6BC
	bra.s	loc_03E6D2	; $03E6BE
loc_03E6C0:
	cmpi.w	#$900,d1	; $03E6C0
	bcc.w	loc_03E756	; $03E6C4
	cmpi.w	#$34C0,d0	; $03E6C8
	bcc.w	loc_03E756	; $03E6CC
	moveq	#$0,d0	; $03E6D0
loc_03E6D2:
	move.w	d0,(EVENTS_BG).w	; $03E6D2
	moveq	#-$1,d0	; $03E6D6
	rts	; $03E6D8
loc_03E6DA:
	st	(BACKGROUND_COLLISION_FLAG).w	; $03E6DA
	cmpi.w	#$100,d1	; $03E6DE
	bcc.s	loc_03E6EE	; $03E6E2
	cmpi.w	#$3C00,d0	; $03E6E4
	bcs.s	loc_03E6EE	; $03E6E8
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03E6EA
loc_03E6EE:
	cmpi.w	#$80,d1	; $03E6EE
	bcs.s	loc_03E756	; $03E6F2
	cmpi.w	#$180,d1	; $03E6F4
	bcc.s	loc_03E756	; $03E6F8
	cmpi.w	#$3800,d0	; $03E6FA
	bcc.s	loc_03E756	; $03E6FE
	clr.w	(EVENTS_BG).w	; $03E700
	moveq	#-$1,d0	; $03E704
	rts	; $03E706
loc_03E708:
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03E708
	cmpi.w	#$80,d1	; $03E70C
	bcs.s	loc_03E756	; $03E710
	cmpi.w	#$180,d1	; $03E712
	bcc.s	loc_03E728	; $03E716
	cmpi.w	#$3800,d0	; $03E718
	bcs.s	loc_03E756	; $03E71C
	moveq	#$4,d0	; $03E71E
	move.l	#$3E75A,d1	; $03E720
	bra.s	loc_03E742	; $03E726
loc_03E728:
	cmpi.w	#$800,d1	; $03E728
	bcs.s	loc_03E756	; $03E72C
	cmpi.w	#$900,d1	; $03E72E
	bcc.s	loc_03E756	; $03E732
	cmpi.w	#$34C0,d0	; $03E734
	bcs.s	loc_03E756	; $03E738
	moveq	#$8,d0	; $03E73A
	move.l	#$3E76E,d1	; $03E73C
loc_03E742:
	move.w	d0,(EVENTS_BG).w	; $03E742
	clr.w	($FFFFEED4).w	; $03E746
	jsr	(Create_New_Sprite_01B450).l	; $03E74A
	bne.s	locret_03E754	; $03E750
	move.l	d1,(a1)	; $03E752
locret_03E754:
	rts	; $03E754
loc_03E756:
	moveq	#$0,d0	; $03E756
	rts	; $03E758
Obj_MGZ2BGMoveKnux:
	moveq	#$4,d0	; $03E75A
	move.w	#$400,d1	; $03E75C
	move.w	#$38A0,d2	; $03E760
	move.w	#$220,d3	; $03E764
	move.w	#$6000,d4	; $03E768
	bra.s	loc_03E784	; $03E76C
Obj_MGZ2BGMoveSonic:
	moveq	#$8,d0	; $03E76E
	move.w	#$A80,d1	; $03E770
	move.w	#$36D0,d2	; $03E774
	move.w	#$1D0,d3	; $03E778
	move.w	#$6000,d4	; $03E77C
	st	$38(a0)	; $03E780
loc_03E784:
	cmp.w	(EVENTS_BG).w,d0	; $03E784
	beq.s	loc_03E790	; $03E788
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03E78A
loc_03E790:
	cmp.w	($FFFFB014).w,d1	; $03E790
	bcc.s	locret_03E79C	; $03E794
	cmp.w	($FFFFB010).w,d2	; $03E796
	bcs.s	loc_03E79E	; $03E79A
locret_03E79C:
	rts	; $03E79C
loc_03E79E:
	move.w	d3,$2E(a0)	; $03E79E
	move.w	d4,$32(a0)	; $03E7A2
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03E7A6
	move.w	d0,(CAMERA_MIN_X_POS).w	; $03E7AA
	move.w	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03E7AE
	move.l	#loc_03E7B8,(a0)	; $03E7B2
loc_03E7B8:
	move.w	($FFFFEED4).w,d0	; $03E7B8
	cmp.w	$2E(a0),d0	; $03E7BC
	bcs.s	loc_03E7D6	; $03E7C0
	moveq	#$5F,d0	; $03E7C2
	jsr	(loc_00160A).l	; $03E7C4
	move.w	#$E,(SCREEN_SHAKE_FLAG).w	; $03E7CA
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03E7D0
loc_03E7D6:
	move.w	($FFFFB010).w,d2	; $03E7D6
	move.w	($FFFFB014).w,d3	; $03E7DA
	tst.b	$39(a0)	; $03E7DE
	beq.s	loc_03E7EA	; $03E7E2
	move.w	d0,d1	; $03E7E4
	addq.w	#1,d1	; $03E7E6
	bra.s	loc_03E816	; $03E7E8
loc_03E7EA:
	tst.b	$38(a0)	; $03E7EA
	bne.s	loc_03E7FE	; $03E7EE
	cmpi.w	#$200,d3	; $03E7F0
	bcc.s	loc_03E808	; $03E7F4
	cmpi.w	#$3CB0,d2	; $03E7F6
	bcs.s	loc_03E804	; $03E7FA
	bra.s	loc_03E808	; $03E7FC
loc_03E7FE:
	cmpi.w	#$3D50,d2	; $03E7FE
	bcs.s	loc_03E808	; $03E802
loc_03E804:
	st	$39(a0)	; $03E804
loc_03E808:
	move.l	$34(a0),d1	; $03E808
	add.l	$30(a0),d1	; $03E80C
	move.l	d1,$34(a0)	; $03E810
	swap	d1	; $03E814
loc_03E816:
	move.w	d1,($FFFFEED4).w	; $03E816
	sub.w	d0,d1	; $03E81A
	sub.w	d1,($FFFFB014).w	; $03E81C
	sub.w	d1,($FFFFB05E).w	; $03E820
	rts	; $03E824
MGZ2_BGDrawArray:
	dc.b $02,$00,$7F,$FF	; $03E826 data
MGZ2_BGDeformArray:
	dc.b $00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$18,$00,$08,$00,$10	; $03E82A data
	dc.b $00,$08,$00,$08,$00,$10,$00,$08,$00,$08,$00,$08,$00,$05,$00,$2B	; $03E83A data
	dc.b $00,$0C,$00,$06,$00,$06,$00,$08,$00,$08,$00,$18,$00,$D8,$7F,$FF	; $03E84A data
MGZ2_BGDeformIndex:
	dc.b $00,$1C,$00,$18,$00,$1A,$00,$0C,$00,$06,$00,$14,$00,$02,$00,$10	; $03E85A data
	dc.b $00,$16,$00,$12,$00,$0A,$00,$00,$00,$08,$00,$04,$00,$0E	; $03E86A data
MGZ2_BGDeformOffset:
	dc.b $FF,$FB,$FF,$F8,$00,$09,$00,$0A,$00,$02,$FF,$F4,$00,$03,$00,$10	; $03E878 data
	dc.b $FF,$FF,$00,$0D,$FF,$F1,$00,$06,$FF,$F5,$FF,$FC,$00,$0E,$FF,$F8	; $03E888 data
	dc.b $00,$10,$00,$08,$00,$00,$FF,$F8,$00,$10,$00,$08,$00,$00	; $03E898 data
CNZ1_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03E8A6
	jmp	Refresh_PlaneFull(pc)	; $03E8AA
CNZ1_ScreenEvent:
	tst.w	($FFFFEED8).w	; $03E8AE
	beq.s	loc_03E8BC	; $03E8B2
	clr.w	($FFFFEED8).w	; $03E8B4
	jmp	Refresh_PlaneScreenDirect(pc)	; $03E8B8
loc_03E8BC:
	jsr	DrawTilesAsYouMove(pc)	; $03E8BC
	lea	(EVENTS_BG).w,a5	; $03E8C0
	tst.l	(a5)	; $03E8C4
	beq.w	locret_03E97C	; $03E8C6
	move.w	(a5)+,d0	; $03E8CA
	move.w	(a5),d1	; $03E8CC
	clr.l	-$2(a5)	; $03E8CE
	move.w	d0,d2	; $03E8D2
	move.w	d1,d3	; $03E8D4
	asr.w	#3,d2	; $03E8D6
	move.w	d2,d4	; $03E8D8
	asr.w	#4,d2	; $03E8DA
	move.w	d3,d5	; $03E8DC
	asr.w	#5,d3	; $03E8DE
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d3	; $03E8E0
	movea.w	$0(a3,d3.w),a4	; $03E8E4
	moveq	#-$1,d6	; $03E8E8
	clr.w	d6	; $03E8EA
	move.b	$0(a4,d2.w),d6	; $03E8EC
	lsl.w	#7,d6	; $03E8F0
	andi.w	#$C,d4	; $03E8F2
	andi.w	#$60,d5	; $03E8F6
	add.w	d4,d6	; $03E8FA
	add.w	d5,d6	; $03E8FC
	movea.l	d6,a4	; $03E8FE
	clr.l	(a4)	; $03E900
	clr.l	$10(a4)	; $03E902
	asr.w	#2,d0	; $03E906
	andi.w	#$78,d0	; $03E908
	lsl.w	#4,d1	; $03E90C
	andi.w	#$E00,d1	; $03E90E
	add.w	d1,d0	; $03E912
	add.w	d7,d0	; $03E914
	moveq	#$0,d1	; $03E916
	move.w	d0,(a0)+	; $03E918
	move.w	#$1,(a0)+	; $03E91A
	move.l	d1,(a0)+	; $03E91E
	move.l	d1,(a0)+	; $03E920
	move.l	d1,(a0)+	; $03E922
	move.l	d1,(a0)+	; $03E924
	addi.w	#$100,d0	; $03E926
	move.w	d0,(a0)+	; $03E92A
	move.w	#$1,(a0)+	; $03E92C
	move.l	d1,(a0)+	; $03E930
	move.l	d1,(a0)+	; $03E932
	move.l	d1,(a0)+	; $03E934
	move.l	d1,(a0)+	; $03E936
	clr.w	(a0)	; $03E938
	movea.w	$18(a3),a4	; $03E93A
	lea	$64(a4),a4	; $03E93E
	moveq	#$0,d1	; $03E942
	clr.w	($FFFFEED6).w	; $03E944
	moveq	#$3,d3	; $03E948
loc_03E94A:
	lea	(a4),a5	; $03E94A
	moveq	#$2,d2	; $03E94C
loc_03E94E:
	moveq	#-$1,d0	; $03E94E
	clr.w	d0	; $03E950
	move.b	(a5)+,d0	; $03E952
	lsl.w	#7,d0	; $03E954
	add.w	d1,d0	; $03E956
	movea.l	d0,a6	; $03E958
	tst.l	(a6)+	; $03E95A
	bne.s	locret_03E97C	; $03E95C
	tst.l	(a6)+	; $03E95E
	bne.s	locret_03E97C	; $03E960
	tst.l	(a6)+	; $03E962
	bne.s	locret_03E97C	; $03E964
	tst.l	(a6)	; $03E966
	bne.s	locret_03E97C	; $03E968
	dbf	d2,loc_03E94E	; $03E96A
	addi.w	#$20,d1	; $03E96E
	addi.w	#$20,($FFFFEED6).w	; $03E972
	dbf	d3,loc_03E94A	; $03E978
locret_03E97C:
	rts	; $03E97C
CNZ1_BackgroundInit:
	jsr	CNZ1_Deform(pc)	; $03E97E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03E982
	moveq	#$0,d1	; $03E986
	jsr	Refresh_PlaneFull(pc)	; $03E988
	lea	CNZ1_BGDeformArray(pc),a4	; $03E98C
	lea	(HSCROLL_TABLE).w,a5	; $03E990
	jmp	ApplyDeformation(pc)	; $03E994
CNZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03E998
	jmp	loc_03E9A0(pc,d0.w)	; $03E99C
loc_03E9A0:
	bra.w	CNZ1BGE_Normal	; $03E9A0
	bra.w	CNZ1BGE_BossStart	; $03E9A4
	bra.w	CNZ1BGE_Boss	; $03E9A8
	bra.w	CNZ1BGE_AfterBoss	; $03E9AC
	bra.w	CNZ1BGE_FGRefresh	; $03E9B0
	bra.w	CNZ1BGE_FGRefresh2	; $03E9B4
	bra.w	CNZ1BGE_DoTransition	; $03E9B8
CNZ1BGE_Normal:
	cmpi.w	#$3000,(CAMERA_X_POS_COPY).w	; $03E9BC
	bcs.s	loc_03EA0A	; $03E9C2
	cmpi.w	#$54C,(CAMERA_Y_POS_COPY).w	; $03E9C4
	bcs.s	loc_03E9E4	; $03E9CA
	move.w	#$700,d0	; $03E9CC
	sub.w	d0,($FFFFB014).w	; $03E9D0
	sub.w	d0,($FFFFB05E).w	; $03E9D4
	sub.w	d0,(CAMERA_Y_POS).w	; $03E9D8
	sub.w	d0,(CAMERA_Y_POS_COPY).w	; $03E9DC
	jsr	Reset_TileOffsetPositionActual(pc)	; $03E9E0
loc_03E9E4:
	jsr	CNZ1_BossLevelScroll(pc)	; $03E9E4
	jsr	Reset_TileOffsetPositionEff(pc)	; $03E9E8
	lea	(Data_04D43E).l,a1	; $03E9EC
	jsr	(Data_05536E).l ; unresolved original control target $05536E	; $03E9F2
	move.w	#$1C0,d0	; $03E9F8
	move.w	d0,(CAMERA_MIN_Y_POS).w	; $03E9FC
	move.w	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $03EA00
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EA04
	bra.s	loc_03EA2E	; $03EA08
loc_03EA0A:
	jsr	CNZ1_Deform(pc)	; $03EA0A
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03EA0E
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03EA12
	moveq	#$0,d1	; $03EA16
	moveq	#$20,d6	; $03EA18
	jsr	Draw_TileRow(pc)	; $03EA1A
	lea	CNZ1_BGDeformArray(pc),a4	; $03EA1E
	lea	(HSCROLL_TABLE).w,a5	; $03EA22
	jmp	ApplyDeformation(pc)	; $03EA26
CNZ1BGE_BossStart:
	jsr	CNZ1_BossLevelScroll(pc)	; $03EA2A
loc_03EA2E:
	jsr	DrawBGAsYouMove(pc)	; $03EA2E
	jmp	PlainDeformation(pc)	; $03EA32
CNZ1BGE_Boss:
	jsr	CNZ1_BossLevelScroll2(pc)	; $03EA36
	lea	(CAMERA_X_POS_BG_COPY).w,a6	; $03EA3A
	lea	(CAMERA_X_POS_BG_ROUNDED).w,a5	; $03EA3E
	move.w	#$200,d1	; $03EA42
	moveq	#$10,d6	; $03EA46
	jsr	Draw_TileColumn(pc)	; $03EA48
	jmp	PlainDeformation(pc)	; $03EA4C
CNZ1BGE_AfterBoss:
	tst.w	(EVENTS_FG_5).w	; $03EA50
	bne.s	loc_03EA66	; $03EA54
	jsr	CNZ1_BossLevelScroll2(pc)	; $03EA56
	jsr	DrawBGAsYouMove(pc)	; $03EA5A
	jsr	PlainDeformation(pc)	; $03EA5E
	jmp	Get_BGActualEffectiveDiff(pc)	; $03EA62
loc_03EA66:
	clr.w	(EVENTS_FG_5).w	; $03EA66
	move.w	#$2F0,(DRAW_DELAYED_POSITION).w	; $03EA6A
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03EA70
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EA76
CNZ1BGE_FGRefresh:
	move.w	#$C000,d7	; $03EA7A
	moveq	#$0,d1	; $03EA7E
	move.w	#$200,d2	; $03EA80
	jsr	Draw_PlaneVertSingleBottomUp(pc)	; $03EA84
	bmi.s	loc_03EA9E	; $03EA88
	move.w	#$E000,d7	; $03EA8A
	jsr	CNZ1_BossLevelScroll2(pc)	; $03EA8E
	jsr	DrawBGAsYouMove(pc)	; $03EA92
	jsr	PlainDeformation(pc)	; $03EA96
	jmp	Get_BGActualEffectiveDiff(pc)	; $03EA9A
loc_03EA9E:
	movea.w	$C(a3),a1	; $03EA9E
	addq.w	#4,a1	; $03EAA2
	move.w	-$8(a3),d0	; $03EAA4
	subq.w	#5,d0	; $03EAA8
	movea.w	$12(a3),a5	; $03EAAA
	lea	$63(a5),a5	; $03EAAE
	move.w	-$A(a3),d1	; $03EAB2
	subq.w	#5,d1	; $03EAB6
	moveq	#$5,d2	; $03EAB8
loc_03EABA:
	move.b	(a1)+,(a5)+	; $03EABA
	move.b	(a1)+,(a5)+	; $03EABC
	move.b	(a1)+,(a5)+	; $03EABE
	move.b	(a1)+,(a5)+	; $03EAC0
	move.b	(a1)+,(a5)+	; $03EAC2
	adda.w	d0,a1	; $03EAC4
	adda.w	d1,a5	; $03EAC6
	dbf	d2,loc_03EABA	; $03EAC8
	clr.b	(BACKGROUND_COLLISION_FLAG).w	; $03EACC
	clr.w	($FFFFEEDA).w	; $03EAD0
	move.w	#$1C0,d0	; $03EAD4
	add.w	d0,($FFFFB014).w	; $03EAD8
	add.w	d0,($FFFFB05E).w	; $03EADC
	add.w	d0,(CAMERA_Y_POS).w	; $03EAE0
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03EAE4
	jsr	Reset_TileOffsetPositionActual(pc)	; $03EAE8
	addi.w	#$E0,d0	; $03EAEC
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03EAF0
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03EAF4
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03EAF8
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EAFE
CNZ1BGE_FGRefresh2:
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03EB02
	move.w	#$C000,d7	; $03EB06
	move.w	(CAMERA_X_POS_COPY).w,d1	; $03EB0A
	move.w	(CAMERA_Y_POS_COPY).w,d2	; $03EB0E
	jsr	Draw_PlaneVertSingleBottomUp(pc)	; $03EB12
	bmi.s	loc_03EB2A	; $03EB16
	addq.w	#2,a3	; $03EB18
	move.w	#$E000,d7	; $03EB1A
	jsr	CNZ1_BossLevelScroll2(pc)	; $03EB1E
	jsr	DrawBGAsYouMove(pc)	; $03EB22
	jmp	PlainDeformation(pc)	; $03EB26
loc_03EB2A:
	addq.w	#2,a3	; $03EB2A
	move.w	#$E000,d7	; $03EB2C
	jsr	(Create_New_Sprite_01B450).l	; $03EB30
	bne.s	loc_03EB44	; $03EB36
	move.l	#$53874,(a1)	; $03EB38
	move.w	#$32C0,$10(a1)	; $03EB3E
loc_03EB44:
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EB44
CNZ1BGE_DoTransition:
	tst.w	(EVENTS_FG_5).w	; $03EB48
	beq.w	loc_03EC02	; $03EB4C
	clr.w	(EVENTS_FG_5).w	; $03EB50
	movem.l	d7/a0/a2/a3,-(a7)	; $03EB54
	moveq	#$18,d0	; $03EB58
	jsr	(loc_001984).l	; $03EB5A
	moveq	#$19,d0	; $03EB60
	jsr	(loc_001984).l	; $03EB62
	move.w	#$301,(CURRENT_ZONE).w	; $03EB68
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03EB6E
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03EB72
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03EB76
	clr.b	(BOSS_FLAG).w	; $03EB7A
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03EB7E
	jsr	Clear_Switches(pc)	; $03EB82
	jsr	(Load_Level).l	; $03EB86
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03EB8C
	jsr	(loc_005AC2).l	; $03EB92
	move.w	#$8014,($C00004).l	; $03EB98
	moveq	#$11,d0	; $03EBA0
	jsr	(loc_003510).l	; $03EBA2
	movem.l	(a7)+,d7/a0/a2/a3	; $03EBA8
	move.w	#$3000,d0	; $03EBAC
	move.w	#$FE00,d1	; $03EBB0
	sub.w	d0,($FFFFB010).w	; $03EBB4
	sub.w	d1,($FFFFB014).w	; $03EBB8
	sub.w	d0,($FFFFB05A).w	; $03EBBC
	sub.w	d1,($FFFFB05E).w	; $03EBC0
	jsr	Offset_ObjectsDuringTransition(pc)	; $03EBC4
	sub.w	d0,(CAMERA_X_POS).w	; $03EBC8
	sub.w	d1,(CAMERA_Y_POS).w	; $03EBCC
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03EBD0
	sub.w	d1,(CAMERA_Y_POS_COPY).w	; $03EBD4
	sub.w	d0,(CAMERA_MIN_X_POS).w	; $03EBD8
	sub.w	d0,(CAMERA_MAX_X_POS).w	; $03EBDC
	sub.w	d1,(CAMERA_MIN_Y_POS).w	; $03EBE0
	sub.w	d1,(CAMERA_MAX_Y_POS).w	; $03EBE4
	move.w	(CAMERA_MAX_Y_POS).w,(CAMERA_TARGET_MAX_Y_POS).w	; $03EBE8
	jsr	Reset_TileOffsetPositionActual(pc)	; $03EBEE
	move.w	#$2F0,(DRAW_DELAYED_POSITION).w	; $03EBF2
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03EBF8
	clr.w	(EVENTS_ROUTINE_BG).w	; $03EBFE
loc_03EC02:
	jsr	CNZ1_BossLevelScroll2(pc)	; $03EC02
	jsr	DrawBGAsYouMove(pc)	; $03EC06
	jmp	PlainDeformation(pc)	; $03EC0A
CNZ1_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03EC0E
	swap	d0	; $03EC12
	clr.w	d0	; $03EC14
	asr.l	#4,d0	; $03EC16
	move.l	d0,d1	; $03EC18
	asr.l	#1,d1	; $03EC1A
	add.l	d1,d0	; $03EC1C
	asr.l	#2,d1	; $03EC1E
	add.l	d1,d0	; $03EC20
	swap	d0	; $03EC22
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03EC24
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03EC28
	swap	d0	; $03EC2C
	clr.w	d0	; $03EC2E
	asr.l	#1,d0	; $03EC30
	move.l	d0,d1	; $03EC32
	asr.l	#3,d1	; $03EC34
	lea	($FFFFA80A).w,a1	; $03EC36
	swap	d0	; $03EC3A
	move.w	d0,-(a1)	; $03EC3C
	swap	d0	; $03EC3E
	sub.l	d1,d0	; $03EC40
	swap	d0	; $03EC42
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03EC44
	move.w	d0,-(a1)	; $03EC48
	swap	d0	; $03EC4A
	sub.l	d1,d0	; $03EC4C
	sub.l	d1,d0	; $03EC4E
	swap	d0	; $03EC50
	move.w	d0,($FFFFEEE2).w	; $03EC52
	swap	d0	; $03EC56
	sub.l	d1,d0	; $03EC58
	swap	d0	; $03EC5A
	move.w	d0,-(a1)	; $03EC5C
	swap	d0	; $03EC5E
	sub.l	d1,d0	; $03EC60
	sub.l	d1,d0	; $03EC62
	swap	d0	; $03EC64
	move.w	d0,-(a1)	; $03EC66
	swap	d0	; $03EC68
	sub.l	d1,d0	; $03EC6A
	asr.l	#1,d1	; $03EC6C
	sub.l	d1,d0	; $03EC6E
	swap	d0	; $03EC70
	move.w	d0,-(a1)	; $03EC72
	rts	; $03EC74
CNZ1_BossLevelScroll:
	cmpi.w	#$1E0,(CAMERA_Y_POS_BG_COPY).w	; $03EC76
	bcs.s	CNZ1_BossLevelScroll2	; $03EC7C
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EC7E
CNZ1_BossLevelScroll2:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03EC82
	subi.w	#$100,d0	; $03EC86
	add.w	($FFFFEEDA).w,d0	; $03EC8A
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03EC8E
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03EC92
	subi.w	#$2F80,d0	; $03EC96
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03EC9A
	rts	; $03EC9E
Obj_CNZMinibossScrollControl:
	moveq	#$0,d0	; $03ECA0
	move.b	$5(a0),d0	; $03ECA2
	jmp	loc_03ECAA(pc,d0.w)	; $03ECA6
loc_03ECAA:
	bra.w	Obj_CNZMinibossScrollInit	; $03ECAA
	bra.w	Obj_CNZMinibossScrollMain	; $03ECAE
	bra.w	Obj_CNZMinibossScrollWait	; $03ECB2
	bra.w	Obj_CNZMinibossScrollSlow	; $03ECB6
	bra.w	Obj_CNZMinibossScrollWait2	; $03ECBA
	bra.w	Obj_CNZMinibossScrollWait3	; $03ECBE
Obj_CNZMinibossScrollInit:
	lea	(LEVEL_LAYOUT_MAIN).w,a3	; $03ECC2
	movea.w	$14(a3),a1	; $03ECC6
	move.b	$63(a1),d0	; $03ECCA
	suba.w	-$8(a3),a1	; $03ECCE
	move.b	d0,$63(a1)	; $03ECD2
	addq.w	#2,a3	; $03ECD6
	movea.w	(a3),a1	; $03ECD8
	move.b	$4(a1),d0	; $03ECDA
	move.w	-$8(a3),d1	; $03ECDE
	adda.w	d1,a1	; $03ECE2
	move.b	d0,$4(a1)	; $03ECE4
	adda.w	d1,a1	; $03ECE8
	move.b	d0,$4(a1)	; $03ECEA
	addq.b	#4,$5(a0)	; $03ECEE
Obj_CNZMinibossScrollMain:
	tst.w	(EVENTS_FG_5).w	; $03ECF2
	bne.s	loc_03ED14	; $03ECF6
	move.l	($FFFFEEDE).w,d0	; $03ECF8
	cmpi.l	#$40000,d0	; $03ECFC
	bcc.s	loc_03ED0E	; $03ED02
	addi.l	#$200,d0	; $03ED04
	move.l	d0,($FFFFEEDE).w	; $03ED0A
loc_03ED0E:
	add.l	d0,($FFFFEEDA).w	; $03ED0E
	rts	; $03ED12
loc_03ED14:
	clr.w	(EVENTS_FG_5).w	; $03ED14
	addq.b	#4,$5(a0)	; $03ED18
Obj_CNZMinibossScrollWait:
	move.w	($FFFFEEDA).w,d0	; $03ED1C
	andi.w	#$FF,d0	; $03ED20
	cmpi.w	#$4,d0	; $03ED24
	bcs.s	loc_03ED34	; $03ED28
	move.l	($FFFFEEDE).w,d0	; $03ED2A
	add.l	d0,($FFFFEEDA).w	; $03ED2E
	rts	; $03ED32
loc_03ED34:
	addq.b	#4,$5(a0)	; $03ED34
Obj_CNZMinibossScrollSlow:
	move.l	($FFFFEEDE).w,d0	; $03ED38
	cmpi.l	#$10000,d0	; $03ED3C
	bls.s	loc_03ED54	; $03ED42
	subi.l	#$400,d0	; $03ED44
	move.l	d0,($FFFFEEDE).w	; $03ED4A
	add.l	d0,($FFFFEEDA).w	; $03ED4E
	rts	; $03ED52
loc_03ED54:
	addq.b	#4,$5(a0)	; $03ED54
Obj_CNZMinibossScrollWait2:
	move.w	($FFFFEEDA).w,d0	; $03ED58
	andi.w	#$FF,d0	; $03ED5C
	cmpi.w	#$4,d0	; $03ED60
	bcs.s	loc_03ED70	; $03ED64
	move.l	($FFFFEEDE).w,d0	; $03ED66
	add.l	d0,($FFFFEEDA).w	; $03ED6A
	rts	; $03ED6E
loc_03ED70:
	move.w	d0,($FFFFEEDA).w	; $03ED70
	move.w	#$1000,(CAMERA_TARGET_MAX_Y_POS).w	; $03ED74
	st	(BACKGROUND_COLLISION_FLAG).w	; $03ED7A
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03ED7E
	movea.w	(LEVEL_LAYOUT_MAIN).w,a1	; $03ED82
	lea	$67(a1),a1	; $03ED86
	move.w	(LEVEL_LAYOUT_HEADER).w,d0	; $03ED8A
	moveq	#$0,d1	; $03ED8E
	moveq	#$6,d2	; $03ED90
loc_03ED92:
	move.b	d1,(a1)	; $03ED92
	adda.w	d0,a1	; $03ED94
	dbf	d2,loc_03ED92	; $03ED96
	addq.b	#4,$5(a0)	; $03ED9A
Obj_CNZMinibossScrollWait3:
	cmpi.w	#$1C0,($FFFFEEDA).w	; $03ED9E
	bcc.s	loc_03EDB0	; $03EDA4
	move.l	($FFFFEEDE).w,d0	; $03EDA6
	add.l	d0,($FFFFEEDA).w	; $03EDAA
	rts	; $03EDAE
loc_03EDB0:
	st	(EVENTS_FG_5).w	; $03EDB0
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03EDB4
CNZ1_BGDeformArray:
	dc.b $00,$80,$00,$30,$00,$60,$00,$C0,$7F,$FF	; $03EDBA data
CNZ2_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03EDC4
	jmp	Refresh_PlaneFull(pc)	; $03EDC8
CNZ2_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03EDCC
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03EDD0
	tst.w	($FFFFEED8).w	; $03EDD4
	beq.s	loc_03EDE2	; $03EDD8
	clr.w	($FFFFEED8).w	; $03EDDA
	jmp	Refresh_PlaneScreenDirect(pc)	; $03EDDE
loc_03EDE2:
	jmp	DrawTilesAsYouMove(pc)	; $03EDE2
CNZ2_BackgroundInit:
	move.w	#$8,(EVENTS_ROUTINE_BG).w	; $03EDE6
	jsr	CNZ1_Deform(pc)	; $03EDEC
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EDF0
	moveq	#$0,d1	; $03EDF4
	jsr	Refresh_PlaneFull(pc)	; $03EDF6
	lea	CNZ1_BGDeformArray(pc),a4	; $03EDFA
	lea	(HSCROLL_TABLE).w,a5	; $03EDFE
	jmp	ApplyDeformation(pc)	; $03EE02
CNZ2_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03EE06
	jmp	loc_03EE0E(pc,d0.w)	; $03EE0A
loc_03EE0E:
	bra.w	loc_03EE1A	; $03EE0E
	bra.w	loc_03EE48	; $03EE12
	bra.w	loc_03EE5E	; $03EE16
loc_03EE1A:
	moveq	#$0,d1	; $03EE1A
	move.w	#$200,d2	; $03EE1C
	jsr	Draw_PlaneVertSingleBottomUp(pc)	; $03EE20
	bpl.w	PlainDeformation	; $03EE24
	jsr	CNZ1_Deform(pc)	; $03EE28
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EE2C
	addi.w	#$E0,d0	; $03EE30
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03EE34
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03EE38
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03EE3C
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EE42
	bra.s	loc_03EE4C	; $03EE46
loc_03EE48:
	jsr	CNZ1_Deform(pc)	; $03EE48
loc_03EE4C:
	moveq	#$0,d1	; $03EE4C
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03EE4E
	jsr	Draw_PlaneVertSingleBottomUp(pc)	; $03EE52
	bpl.s	loc_03EE62	; $03EE56
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EE58
	bra.s	loc_03EE62	; $03EE5C
loc_03EE5E:
	jsr	CNZ1_Deform(pc)	; $03EE5E
loc_03EE62:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03EE62
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03EE66
	moveq	#$0,d1	; $03EE6A
	moveq	#$20,d6	; $03EE6C
	jsr	Draw_TileRow(pc)	; $03EE6E
	lea	CNZ1_BGDeformArray(pc),a4	; $03EE72
	lea	(HSCROLL_TABLE).w,a5	; $03EE76
	jsr	ApplyDeformation(pc)	; $03EE7A
	jmp	ShakeScreen_Setup(pc)	; $03EE7E
ICZ1_ScreenInit:
	move.w	#$7FF,(SCREEN_Y_WRAP_VALUE).w	; $03EE82
	move.w	#$7F0,(CAMERA_Y_POS_MASK).w	; $03EE88
	move.w	#$3C,(LAYOUT_ROW_INDEX_MASK).w	; $03EE8E
	jsr	Reset_TileOffsetPositionActual(pc)	; $03EE94
	jmp	Refresh_PlaneFull(pc)	; $03EE98
ICZ1_ScreenEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03EE9C
	jmp	loc_03EEA4(pc,d0.w)	; $03EEA0
loc_03EEA4:
	bra.w	ICZ1SE_Init	; $03EEA4
	bra.w	ICZ1SE_WaitQuake	; $03EEA8
	bra.w	ICZ1SE_Normal	; $03EEAC
	bra.w	ICZ1SE_Normal	; $03EEB0
	bra.w	ICZ1SE_Normal	; $03EEB4
	bra.w	ICZ1SE_Normal	; $03EEB8
ICZ1SE_Init:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03EEBC
	add.w	d0,(CAMERA_X_POS_COPY).w	; $03EEC0
	bra.s	ICZ1SE_Normal	; $03EEC4
ICZ1SE_WaitQuake:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03EEC6
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03EECA
ICZ1SE_Normal:
	jmp	DrawTilesAsYouMove(pc)	; $03EECE
ICZ1_BackgroundInit:
	lea	(a3),a1	; $03EED2
	moveq	#$7,d0	; $03EED4
loc_03EED6:
	move.w	(a1),$20(a1)	; $03EED6
	addq.w	#4,a1	; $03EEDA
	dbf	d0,loc_03EED6	; $03EEDC
	move.w	(CAMERA_Y_POS_COPY).w,(EVENTS_FG_0).w	; $03EEE0
	move.w	(CAMERA_Y_POS_COPY).w,(EVENTS_FG_1).w	; $03EEE6
	cmpi.w	#$3940,(CAMERA_X_POS_COPY).w	; $03EEEC
	bcc.s	loc_03EF2E	; $03EEF2
	cmpi.w	#$3600,(CAMERA_X_POS_COPY).w	; $03EEF4
	bcs.s	loc_03EF02	; $03EEFA
	addi.w	#$2800,(EVENTS_FG_1).w	; $03EEFC
loc_03EF02:
	cmpi.w	#$580,(CAMERA_Y_POS_COPY).w	; $03EF02
	bcc.s	loc_03EF2E	; $03EF08
	clr.w	($FFFFEEE8).w	; $03EF0A
	jsr	ICZ1_SetIntroPal(pc)	; $03EF0E
	jsr	ICZ1_IntroDeform(pc)	; $03EF12
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EF16
	move.w	#$1880,d1	; $03EF1A
	jsr	Refresh_PlaneFull(pc)	; $03EF1E
	lea	ICZ1_IntroBGDeformArray(pc),a4	; $03EF22
	lea	(HSCROLL_TABLE).w,a5	; $03EF26
	jmp	ApplyDeformation(pc)	; $03EF2A
loc_03EF2E:
	move.w	#$10,(EVENTS_ROUTINE_BG).w	; $03EF2E
	st	($FFFFEEE8).w	; $03EF34
	jsr	ICZ1_SetIndoorPal(pc)	; $03EF38
	jsr	ICZ1_Deform(pc)	; $03EF3C
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EF40
	jsr	Refresh_PlaneFull(pc)	; $03EF44
	jmp	PlainDeformation(pc)	; $03EF48
ICZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03EF4C
	jmp	loc_03EF54(pc,d0.w)	; $03EF50
loc_03EF54:
	bra.w	ICZ1BGE_Intro	; $03EF54
	bra.w	ICZ1BGE_SnowFall	; $03EF58
	bra.w	ICZ1BGE_Refresh	; $03EF5C
	bra.w	ICZ1BGE_Refresh2	; $03EF60
	bra.w	ICZ1BGE_Normal	; $03EF64
	bra.w	ICZ1BGE_Transition	; $03EF68
ICZ1BGE_Intro:
	tst.w	(EVENTS_FG_5).w	; $03EF6C
	beq.s	loc_03EF8C	; $03EF70
	clr.w	(EVENTS_FG_5).w	; $03EF72
	clr.l	(EVENTS_BG).w	; $03EF76
	clr.l	($FFFFEED6).w	; $03EF7A
	jsr	ICZ1_BigSnowFall(pc)	; $03EF7E
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EF82
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EF86
	bra.s	loc_03EFBC	; $03EF8A
loc_03EF8C:
	jsr	ICZ1_IntroDeform(pc)	; $03EF8C
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03EF90
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03EF94
	move.w	#$1880,d1	; $03EF98
	moveq	#$20,d6	; $03EF9C
	jsr	Draw_TileRow(pc)	; $03EF9E
	lea	ICZ1_IntroBGDeformArray(pc),a4	; $03EFA2
	lea	(HSCROLL_TABLE).w,a5	; $03EFA6
	jsr	ApplyDeformation(pc)	; $03EFAA
	jmp	ShakeScreen_Setup(pc)	; $03EFAE
ICZ1BGE_SnowFall:
	tst.w	(EVENTS_FG_5).w	; $03EFB2
	bne.s	loc_03EFC8	; $03EFB6
	jsr	ICZ1_BigSnowFall(pc)	; $03EFB8
loc_03EFBC:
	jsr	DrawBGAsYouMove(pc)	; $03EFBC
	jsr	PlainDeformation(pc)	; $03EFC0
	jmp	ShakeScreen_Setup(pc)	; $03EFC4
loc_03EFC8:
	clr.w	(EVENTS_FG_5).w	; $03EFC8
	move.w	#$2E0,(DRAW_DELAYED_POSITION).w	; $03EFCC
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03EFD2
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03EFD8
ICZ1BGE_Refresh:
	move.w	#$1880,d1	; $03EFDC
	move.w	#$200,d2	; $03EFE0
	jsr	Draw_PlaneVertBottomUp(pc)	; $03EFE4
	bpl.w	PlainDeformation	; $03EFE8
	jsr	ICZ1_Deform(pc)	; $03EFEC
	jsr	Reset_TileOffsetPositionEff(pc)	; $03EFF0
	addi.w	#$E0,d0	; $03EFF4
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03EFF8
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03EFFC
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03F000
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F006
	bra.s	loc_03F010	; $03F00A
ICZ1BGE_Refresh2:
	jsr	ICZ1_Deform(pc)	; $03F00C
loc_03F010:
	move.w	(CAMERA_X_POS_BG_COPY).w,d1	; $03F010
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03F014
	jsr	Draw_PlaneVertBottomUp(pc)	; $03F018
	bpl.s	loc_03F07E	; $03F01C
	st	($FFFFEEE8).w	; $03F01E
	jsr	ICZ1_SetIndoorPal(pc)	; $03F022
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F026
	bra.s	loc_03F07E	; $03F02A
ICZ1BGE_Normal:
	cmpi.w	#$6900,(CAMERA_X_POS_COPY).w	; $03F02C
	bcs.s	loc_03F07A	; $03F032
	movem.l	d7/a0/a2/a3,-(a7)	; $03F034
	lea	($3DCFBC).l,a1	; $03F038
	lea	($FFFF0A00).l,a2	; $03F03E
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03F044
	lea	($3DA26A).l,a1	; $03F04A
	lea	($FFFF9408).w,a2	; $03F050
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03F054
	lea	($3DAF0A).l,a1	; $03F05A
	move.w	#$2440,d2	; $03F060
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03F064
	moveq	#$20,d0	; $03F06A
	jsr	(loc_001984).l	; $03F06C
	movem.l	(a7)+,d7/a0/a2/a3	; $03F072
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F076
loc_03F07A:
	jsr	ICZ1_Deform(pc)	; $03F07A
loc_03F07E:
	jsr	DrawBGAsYouMove(pc)	; $03F07E
	jmp	PlainDeformation(pc)	; $03F082
ICZ1BGE_Transition:
	tst.w	(KOS_DECOMP_QUEUE_COUNT).w	; $03F086
	bne.w	loc_03F138	; $03F08A
	move.w	#$501,(CURRENT_ZONE).w	; $03F08E
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03F094
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03F098
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03F09C
	clr.b	(BOSS_FLAG).w	; $03F0A0
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03F0A4
	jsr	Clear_Switches(pc)	; $03F0A8
	movem.l	d7/a0/a2/a3,-(a7)	; $03F0AC
	jsr	(Load_Level).l	; $03F0B0
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03F0B6
	jsr	(loc_005AC2).l	; $03F0BC
	move.w	#$8014,($C00004).l	; $03F0C2
	moveq	#$15,d0	; $03F0CA
	jsr	(loc_003510).l	; $03F0CC
	movem.l	(a7)+,d7/a0/a2/a3	; $03F0D2
	move.w	#$6880,d0	; $03F0D6
	move.w	#$FF00,d1	; $03F0DA
	sub.w	d0,($FFFFB010).w	; $03F0DE
	sub.w	d1,($FFFFB014).w	; $03F0E2
	sub.w	d0,($FFFFB05A).w	; $03F0E6
	sub.w	d1,($FFFFB05E).w	; $03F0EA
	jsr	Offset_ObjectsDuringTransition(pc)	; $03F0EE
	sub.w	d0,(CAMERA_X_POS).w	; $03F0F2
	sub.w	d1,(CAMERA_Y_POS).w	; $03F0F6
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03F0FA
	sub.w	d1,(CAMERA_Y_POS_COPY).w	; $03F0FE
	move.l	#$7000,d0	; $03F102
	move.l	d0,(CAMERA_MIN_X_POS).w	; $03F108
	move.l	d0,(CAMERA_TARGET_MIN_X_POS).w	; $03F10C
	move.l	#$B20,d0	; $03F110
	move.l	d0,(CAMERA_MIN_Y_POS).w	; $03F116
	move.l	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $03F11A
	move.w	#$FFF,(SCREEN_Y_WRAP_VALUE).w	; $03F11E
	move.w	#$FF0,(CAMERA_Y_POS_MASK).w	; $03F124
	move.w	#$7C,(LAYOUT_ROW_INDEX_MASK).w	; $03F12A
	jsr	Reset_TileOffsetPositionActual(pc)	; $03F130
	clr.w	(EVENTS_ROUTINE_BG).w	; $03F134
loc_03F138:
	jsr	ICZ1_Deform(pc)	; $03F138
	jmp	PlainDeformation(pc)	; $03F13C
ICZ1_IntroDeform:
	lea	(EVENTS_FG_0).w,a1	; $03F140
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03F144
	move.w	#$400,d2	; $03F148
	move.w	#$800,d3	; $03F14C
	jsr	Adjust_BGDuringLoop(pc)	; $03F150
	move.w	(EVENTS_FG_1).w,d0	; $03F154
	asr.w	#7,d0	; $03F158
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03F15A
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F15E
	move.w	(SCREEN_SHAKE_OFFSET).w,d3	; $03F162
	sub.w	d3,d0	; $03F166
	swap	d0	; $03F168
	clr.w	d0	; $03F16A
	asr.l	#5,d0	; $03F16C
	move.l	d0,d1	; $03F16E
	swap	d0	; $03F170
	add.w	d3,d0	; $03F172
	swap	d0	; $03F174
	lea	(HSCROLL_TABLE).w,a1	; $03F176
	moveq	#$4,d2	; $03F17A
	bsr.s	sub_03F188	; $03F17C
	add.l	d1,d0	; $03F17E
	move.l	d1,d2	; $03F180
	asr.l	#1,d2	; $03F182
	add.l	d2,d1	; $03F184
	moveq	#$8,d2	; $03F186
sub_03F188:
	swap	d0	; $03F188
	move.w	d0,(a1)+	; $03F18A
	swap	d0	; $03F18C
	add.l	d1,d0	; $03F18E
	dbf	d2,sub_03F188	; $03F190
	rts	; $03F194
ICZ1_BigSnowFall:
	cmpi.w	#$FEE0,(EVENTS_BG).w	; $03F196
	ble.s	loc_03F1C8	; $03F19C
	st	(SCREEN_SHAKE_FLAG).w	; $03F19E
	addi.l	#$2400,($FFFFEED6).w	; $03F1A2
	move.l	($FFFFEED6).w,d0	; $03F1AA
	sub.l	d0,(EVENTS_BG).w	; $03F1AE
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03F1B2
	subq.w	#1,d0	; $03F1B6
	andi.w	#$F,d0	; $03F1B8
	bne.s	loc_03F1D4	; $03F1BC
	moveq	#$6F,d0	; $03F1BE
	jsr	(loc_00160A).l	; $03F1C0
	bra.s	loc_03F1D4	; $03F1C6
loc_03F1C8:
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03F1C8
	bpl.s	loc_03F1D4	; $03F1CC
	move.w	#$4,(SCREEN_SHAKE_FLAG).w	; $03F1CE
loc_03F1D4:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03F1D4
	subi.w	#$460,d0	; $03F1D8
	add.w	(EVENTS_BG).w,d0	; $03F1DC
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03F1E0
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F1E4
	subi.w	#$1D40,d0	; $03F1E8
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03F1EC
	rts	; $03F1F0
ICZ1_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03F1F2
	asr.w	#1,d0	; $03F1F6
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03F1F8
	asr.w	#1,d0	; $03F1FC
	move.w	d0,($FFFFEEE4).w	; $03F1FE
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F202
	asr.w	#1,d0	; $03F206
	subi.w	#$1D80,d0	; $03F208
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03F20C
	asr.w	#1,d0	; $03F210
	move.w	d0,($FFFFEEE2).w	; $03F212
	rts	; $03F216
ICZ1_SetIntroPal:
	tst.b	(GAME_MODE).w	; $03F218
	bmi.s	loc_03F224	; $03F21C
	lea	($FFFFFC62).w,a1	; $03F21E
	bsr.s	sub_03F228	; $03F222
loc_03F224:
	lea	($FFFFFCE2).w,a1	; $03F224
sub_03F228:
	move.l	#$EEE0EEC,(a1)+	; $03F228
	move.l	#$EEA0ECA,(a1)+	; $03F22E
	move.l	#$EC80EA6,(a1)+	; $03F234
	move.l	#$E860E64,(a1)+	; $03F23A
	move.l	#$E400E00,(a1)+	; $03F240
	move.l	#$C000000,(a1)+	; $03F246
	move.l	#$AEC0CEA,(a1)+	; $03F24C
	move.w	#$E80,(a1)	; $03F252
	rts	; $03F256
ICZ1_SetIndoorPal:
	tst.b	(GAME_MODE).w	; $03F258
	bmi.s	loc_03F264	; $03F25C
	lea	($FFFFFC62).w,a1	; $03F25E
	bsr.s	sub_03F268	; $03F262
loc_03F264:
	lea	($FFFFFCE2).w,a1	; $03F264
sub_03F268:
	move.l	#$EC00E40,(a1)+	; $03F268
	move.l	#$E040C00,(a1)+	; $03F26E
	move.l	#$6000200,(a1)+	; $03F274
	move.l	#$E64,(a1)+	; $03F27A
	move.l	#$E240A02,(a1)+	; $03F280
	move.w	#$402,(a1)	; $03F286
	rts	; $03F28A
ICZ1_IntroBGDeformArray:
	dc.b $00,$44,$00,$0C,$00,$0B,$00,$0D,$00,$18,$00,$50,$00,$02,$00,$06	; $03F28C data
	dc.b $00,$08,$00,$10,$00,$18,$00,$20,$00,$28,$7F,$FF	; $03F29C data
ICZ2_ScreenInit:
	jsr	Reset_TileOffsetPositionActual(pc)	; $03F2A8
	jmp	Refresh_PlaneFull(pc)	; $03F2AC
ICZ2_ScreenEvent:
	jmp	DrawTilesAsYouMove(pc)	; $03F2B0
ICZ2_BackgroundInit:
	move.w	#$4,(EVENTS_ROUTINE_BG).w	; $03F2B4
	cmpi.w	#$3600,(CAMERA_X_POS_COPY).w	; $03F2BA
	bcc.s	loc_03F2DA	; $03F2C0
	cmpi.w	#$720,(CAMERA_Y_POS_COPY).w	; $03F2C2
	bcc.s	loc_03F308	; $03F2C8
	cmpi.w	#$1000,(CAMERA_X_POS_COPY).w	; $03F2CA
	bcc.s	loc_03F2DA	; $03F2D0
	cmpi.w	#$580,(CAMERA_Y_POS_COPY).w	; $03F2D2
	bcc.s	loc_03F308	; $03F2D8
loc_03F2DA:
	clr.w	($FFFFEEE8).w	; $03F2DA
	cmpi.w	#$720,(CAMERA_X_POS_COPY).w	; $03F2DE
	bcc.s	loc_03F2EC	; $03F2E4
	jsr	ICZ2_SetICZ1Pal(pc)	; $03F2E6
	bra.s	loc_03F2F0	; $03F2EA
loc_03F2EC:
	jsr	ICZ2_SetOutdoorsPal(pc)	; $03F2EC
loc_03F2F0:
	jsr	ICZ2_OutDeform(pc)	; $03F2F0
	moveq	#$0,d0	; $03F2F4
	moveq	#$0,d1	; $03F2F6
	jsr	Refresh_PlaneFull(pc)	; $03F2F8
	lea	ICZ2_OutBGDeformArray(pc),a4	; $03F2FC
	lea	(HSCROLL_TABLE).w,a5	; $03F300
	jmp	ApplyDeformation(pc)	; $03F304
loc_03F308:
	st	($FFFFEEE8).w	; $03F308
	jsr	ICZ2_SetIndoorsPal(pc)	; $03F30C
	jsr	ICZ2_InDeform(pc)	; $03F310
	jsr	Reset_TileOffsetPositionEff(pc)	; $03F314
	moveq	#$0,d1	; $03F318
	jsr	Refresh_PlaneFull(pc)	; $03F31A
	lea	ICZ2_InBGDeformArray(pc),a4	; $03F31E
	lea	(HSCROLL_TABLE).w,a5	; $03F322
	jmp	ApplyDeformation(pc)	; $03F326
ICZ2_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03F32A
	jmp	loc_03F332(pc,d0.w)	; $03F32E
loc_03F332:
	bra.w	ICZ2BGE_FromICZ1	; $03F332
	bra.w	ICZ2BGE_Normal	; $03F336
	bra.w	ICZ2BGE_Refresh	; $03F33A
ICZ2BGE_FromICZ1:
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F33E
	cmpi.w	#$580,(CAMERA_Y_POS_COPY).w	; $03F342
	bcc.s	loc_03F36A	; $03F348
	bra.s	loc_03F3C8	; $03F34A
ICZ2BGE_Normal:
	tst.w	($FFFFEEE8).w	; $03F34C
	bne.s	loc_03F3A4	; $03F350
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F352
	cmpi.w	#$1000,d0	; $03F356
	bcs.s	loc_03F394	; $03F35A
	cmpi.w	#$3600,d0	; $03F35C
	bcc.s	loc_03F394	; $03F360
	cmpi.w	#$720,(CAMERA_Y_POS_COPY).w	; $03F362
	bcs.s	loc_03F394	; $03F368
loc_03F36A:
	st	($FFFFEEE8).w	; $03F36A
	jsr	ICZ2_SetIndoorsPal(pc)	; $03F36E
	jsr	ICZ2_InDeform(pc)	; $03F372
	jsr	Reset_TileOffsetPositionEff(pc)	; $03F376
	addi.w	#$E0,d0	; $03F37A
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03F37E
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03F382
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03F386
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F38C
	bra.w	loc_03F442	; $03F390
loc_03F394:
	jsr	ICZ2_OutDeform(pc)	; $03F394
loc_03F398:
	lea	ICZ2_OutBGDeformArray(pc),a4	; $03F398
	lea	(HSCROLL_TABLE).w,a5	; $03F39C
	jmp	ApplyDeformation(pc)	; $03F3A0
loc_03F3A4:
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F3A4
	cmpi.w	#$1900,d0	; $03F3A8
	bcs.s	loc_03F3B4	; $03F3AC
	cmpi.w	#$1B80,d0	; $03F3AE
	bcs.s	loc_03F3FE	; $03F3B2
loc_03F3B4:
	cmpi.w	#$1000,d0	; $03F3B4
	bcs.s	loc_03F3FE	; $03F3B8
	cmpi.w	#$3600,d0	; $03F3BA
	bcc.s	loc_03F3FE	; $03F3BE
	cmpi.w	#$720,(CAMERA_Y_POS_COPY).w	; $03F3C0
	bcc.s	loc_03F3FE	; $03F3C6
loc_03F3C8:
	clr.w	($FFFFEEE8).w	; $03F3C8
	cmpi.w	#$720,(CAMERA_X_POS_COPY).w	; $03F3CC
	bcc.s	loc_03F3DA	; $03F3D2
	jsr	ICZ2_SetICZ1Pal(pc)	; $03F3D4
	bra.s	loc_03F3DE	; $03F3D8
loc_03F3DA:
	jsr	ICZ2_SetOutdoorsPal(pc)	; $03F3DA
loc_03F3DE:
	jsr	ICZ2_OutDeform(pc)	; $03F3DE
	jsr	Reset_TileOffsetPositionEff(pc)	; $03F3E2
	addi.w	#$E0,d0	; $03F3E6
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03F3EA
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03F3EE
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03F3F2
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F3F8
	bra.s	loc_03F428	; $03F3FC
loc_03F3FE:
	jsr	ICZ2_InDeform(pc)	; $03F3FE
loc_03F402:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03F402
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03F406
	moveq	#$0,d1	; $03F40A
	moveq	#$20,d6	; $03F40C
	jsr	Draw_TileRow(pc)	; $03F40E
	lea	ICZ2_InBGDeformArray(pc),a4	; $03F412
	lea	(HSCROLL_TABLE).w,a5	; $03F416
	jmp	ApplyDeformation(pc)	; $03F41A
ICZ2BGE_Refresh:
	tst.w	($FFFFEEE8).w	; $03F41E
	bne.s	loc_03F43E	; $03F422
	jsr	ICZ2_OutDeform(pc)	; $03F424
loc_03F428:
	moveq	#$0,d1	; $03F428
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03F42A
	jsr	Draw_PlaneVertBottomUp(pc)	; $03F42E
	bpl.w	loc_03F398	; $03F432
	subq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F436
	bra.w	loc_03F398	; $03F43A
loc_03F43E:
	jsr	ICZ2_InDeform(pc)	; $03F43E
loc_03F442:
	moveq	#$0,d1	; $03F442
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03F444
	jsr	Draw_PlaneVertBottomUp(pc)	; $03F448
	bpl.s	loc_03F402	; $03F44C
	subq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F44E
	bra.s	loc_03F402	; $03F452
ICZ2_OutDeform:
	clr.w	(CAMERA_Y_POS_BG_COPY).w	; $03F454
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F458
	move.w	(LEVEL_FRAME_COUNTER).w,d1	; $03F45C
	asr.w	#1,d1	; $03F460
	add.w	d1,d0	; $03F462
	swap	d0	; $03F464
	clr.w	d0	; $03F466
	asr.l	#1,d0	; $03F468
	andi.l	#$7FFFFF,d0	; $03F46A
	move.l	d0,d1	; $03F470
	asr.l	#6,d1	; $03F472
	lea	($FFFFA864).w,a1	; $03F474
	moveq	#$27,d2	; $03F478
loc_03F47A:
	swap	d0	; $03F47A
	move.w	d0,-(a1)	; $03F47C
	swap	d0	; $03F47E
	sub.l	d1,d0	; $03F480
	dbf	d2,loc_03F47A	; $03F482
	lea	(HSCROLL_TABLE).w,a1	; $03F486
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F48A
	swap	d0	; $03F48E
	clr.w	d0	; $03F490
	asr.l	#1,d0	; $03F492
	move.l	d0,d1	; $03F494
	asr.l	#1,d0	; $03F496
	add.l	d0,d1	; $03F498
	move.l	d1,$64(a1)	; $03F49A
	asr.l	#2,d0	; $03F49E
	move.l	d0,d1	; $03F4A0
	swap	d0	; $03F4A2
	move.w	d0,(a1)+	; $03F4A4
	swap	d0	; $03F4A6
	add.l	d1,d0	; $03F4A8
	swap	d0	; $03F4AA
	move.w	d0,(a1)+	; $03F4AC
	move.w	(LEVEL_FRAME_COUNTER).w,d1	; $03F4AE
	lsr.w	#2,d1	; $03F4B2
	andi.w	#$3E,d1	; $03F4B4
	lea	AIZ2_ALZ_BGDeformDelta(pc),a5	; $03F4B8
	adda.w	d1,a5	; $03F4BC
	moveq	#$7,d1	; $03F4BE
loc_03F4C0:
	move.w	(a5)+,d2	; $03F4C0
	add.w	d0,d2	; $03F4C2
	move.w	d2,(a1)+	; $03F4C4
	dbf	d1,loc_03F4C0	; $03F4C6
	rts	; $03F4CA
ICZ2_InDeform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03F4CC
	subi.w	#$700,d0	; $03F4D0
	asr.w	#2,d0	; $03F4D4
	addi.w	#$118,d0	; $03F4D6
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03F4DA
	lea	(HSCROLL_TABLE).w,a1	; $03F4DE
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03F4E2
	swap	d0	; $03F4E6
	clr.w	d0	; $03F4E8
	asr.l	#1,d0	; $03F4EA
	move.l	d0,d1	; $03F4EC
	asr.l	#3,d1	; $03F4EE
	swap	d0	; $03F4F0
	move.w	d0,(a1)	; $03F4F2
	move.w	d0,$10(a1)	; $03F4F4
	swap	d0	; $03F4F8
	sub.l	d1,d0	; $03F4FA
	swap	d0	; $03F4FC
	move.w	d0,$2(a1)	; $03F4FE
	move.w	d0,$E(a1)	; $03F502
	swap	d0	; $03F506
	sub.l	d1,d0	; $03F508
	swap	d0	; $03F50A
	move.w	d0,$4(a1)	; $03F50C
	move.w	d0,$C(a1)	; $03F510
	swap	d0	; $03F514
	sub.l	d1,d0	; $03F516
	swap	d0	; $03F518
	move.w	d0,$6(a1)	; $03F51A
	move.w	d0,$A(a1)	; $03F51E
	swap	d0	; $03F522
	sub.l	d1,d0	; $03F524
	swap	d0	; $03F526
	move.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03F528
	move.w	d0,$8(a1)	; $03F52C
	swap	d0	; $03F530
	sub.l	d1,d0	; $03F532
	swap	d0	; $03F534
	move.w	d0,($FFFFEEE2).w	; $03F536
	rts	; $03F53A
ICZ2_SetOutdoorsPal:
	tst.b	(GAME_MODE).w	; $03F53C
	bmi.s	loc_03F548	; $03F540
	lea	($FFFFFC62).w,a1	; $03F542
	bsr.s	sub_03F54C	; $03F546
loc_03F548:
	lea	($FFFFFCE2).w,a1	; $03F548
sub_03F54C:
	move.l	#$EEE0EEA,(a1)+	; $03F54C
	move.l	#$EC80EA4,(a1)+	; $03F552
	move.l	#$C820C60,(a1)+	; $03F558
	move.l	#$C400E20,(a1)+	; $03F55E
	move.l	#$A000E00,(a1)	; $03F564
	rts	; $03F56A
ICZ2_SetIndoorsPal:
	tst.b	(GAME_MODE).w	; $03F56C
	bmi.s	loc_03F578	; $03F570
	lea	($FFFFFC62).w,a1	; $03F572
	bsr.s	sub_03F57C	; $03F576
loc_03F578:
	lea	($FFFFFCE2).w,a1	; $03F578
sub_03F57C:
	move.l	#$EE20E24,(a1)+	; $03F57C
	move.l	#$E040E02,(a1)+	; $03F582
	move.l	#$4020200,(a1)+	; $03F588
	move.l	#$E20,(a1)+	; $03F58E
	move.l	#$E400840,(a1)+	; $03F594
	move.w	#$600,(a1)	; $03F59A
	rts	; $03F59E
ICZ2_SetICZ1Pal:
	tst.b	(GAME_MODE).w	; $03F5A0
	bmi.s	loc_03F5AC	; $03F5A4
	lea	($FFFFFC62).w,a1	; $03F5A6
	bsr.s	sub_03F5B0	; $03F5AA
loc_03F5AC:
	lea	($FFFFFCE2).w,a1	; $03F5AC
sub_03F5B0:
	move.l	#$EEC0CC6,(a1)+	; $03F5B0
	move.l	#$C800C60,(a1)+	; $03F5B6
	move.l	#$C400A40,(a1)+	; $03F5BC
	move.l	#$8200620,(a1)+	; $03F5C2
	move.l	#$2000600,(a1)	; $03F5C8
	rts	; $03F5CE
ICZ2_OutBGDeformArray:
	dc.b $00,$5A,$00,$26,$80,$30,$7F,$FF	; $03F5D0 data
ICZ2_InBGDeformArray:
	dc.b $01,$A0,$00,$40,$00,$20,$00,$18,$00,$40,$00,$08,$00,$08,$00,$18	; $03F5D8 data
	dc.b $7F,$FF	; $03F5E8 data
LBZ1_ScreenInit:
	move.w	$4(a3),d0	; $03F5EA
	subi.w	#$76,d0	; $03F5EE
	move.w	d0,$70(a3)	; $03F5F2
	move.w	d0,$74(a3)	; $03F5F6
	move.w	d0,$78(a3)	; $03F5FA
	move.w	d0,$7C(a3)	; $03F5FE
	lea	($FFFFA948).w,a1	; $03F602
	moveq	#$D,d0	; $03F606
loc_03F608:
	clr.l	(a1)+	; $03F608
	dbf	d0,loc_03F608	; $03F60A
	jsr	LBZ1_EventVScroll(pc)	; $03F60E
	lea	($FFFFA900).w,a1	; $03F612
	moveq	#$B,d0	; $03F616
loc_03F618:
	move.w	(a1)+,d1	; $03F618
	and.w	(CAMERA_Y_POS_MASK).w,d1	; $03F61A
	move.w	d1,(a1)+	; $03F61E
	dbf	d0,loc_03F618	; $03F620
	cmpi.w	#$3,(PLAYER_MODE).w	; $03F624
	beq.s	loc_03F642	; $03F62A
	cmpi.w	#$3B60,(CAMERA_X_POS_COPY).w	; $03F62C
	bcs.s	loc_03F646	; $03F632
	jsr	(Create_New_Sprite_01B450).l	; $03F634
	bne.s	loc_03F642	; $03F63A
	move.l	#Obj_LBZ1InvisibleBarrier,(a1)	; $03F63C
loc_03F642:
	jsr	LBZ1_ModEndingLayout(pc)	; $03F642
loc_03F646:
	move.w	($FFFFB010).w,d0	; $03F646
	move.w	($FFFFB014).w,d1	; $03F64A
	moveq	#$0,d2	; $03F64E
	jsr	LBZ1_CheckLayoutMod(pc)	; $03F650
	jsr	Reset_TileOffsetPositionActual(pc)	; $03F654
	jmp	Refresh_PlaneFull(pc)	; $03F658
LBZ1_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03F65C
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03F660
	cmpi.w	#$55,(EVENTS_FG_4).w	; $03F664
	bne.s	loc_03F694	; $03F66A
	clr.w	(EVENTS_FG_4).w	; $03F66C
	cmpi.w	#$540,(CAMERA_Y_POS_COPY).w	; $03F670
	bcc.s	loc_03F686	; $03F676
	movea.w	$8(a3),a1	; $03F678
	move.b	#$DA,$7D(a1)	; $03F67C
	jmp	Refresh_PlaneScreenDirect(pc)	; $03F682
loc_03F686:
	movea.w	$4C(a3),a1	; $03F686
	move.b	#$DB,$79(a1)	; $03F68A
	jmp	Refresh_PlaneScreenDirect(pc)	; $03F690
loc_03F694:
	move.w	($FFFFB010).w,d0	; $03F694
	move.w	($FFFFB014).w,d1	; $03F698
	move.w	(EVENTS_BG).w,d2	; $03F69C
	bne.s	loc_03F6AE	; $03F6A0
	jsr	LBZ1_CheckLayoutMod(pc)	; $03F6A2
	tst.w	d3	; $03F6A6
	bmi.s	loc_03F700	; $03F6A8
	jmp	Refresh_PlaneScreenDirect(pc)	; $03F6AA
loc_03F6AE:
	lea	Data_03F95E(pc),a1	; $03F6AE
	adda.w	d2,a1	; $03F6B2
	cmp.w	(a1)+,d0	; $03F6B4
	bcs.s	loc_03F6BE	; $03F6B6
	cmp.w	(a1)+,d0	; $03F6B8
	bhi.s	loc_03F6BE	; $03F6BA
	bra.s	loc_03F700	; $03F6BC
loc_03F6BE:
	clr.w	(EVENTS_BG).w	; $03F6BE
	lsr.w	#1,d2	; $03F6C2
	jsr	Unresolved_03F6CA(pc,d2.w)	; $03F6C4
	jmp	Refresh_PlaneScreenDirect(pc)	; $03F6C8
loc_03F6CC:
	bra.s	LBZ1_LayoutExitMod1	; $03F6CC
	bra.s	LBZ1_LayoutExitMod2	; $03F6CE
	bra.s	LBZ1_LayoutExitMod3	; $03F6D0
	bra.s	LBZ1_LayoutExitMod4	; $03F6D2
LBZ1_LayoutExitMod1:
	movea.w	(a3),a5	; $03F6D4
	lea	$88(a5),a5	; $03F6D6
	bra.w	LBZ1_DoMod1	; $03F6DA
LBZ1_LayoutExitMod2:
	movea.w	$24(a3),a5	; $03F6DE
	lea	$8A(a5),a5	; $03F6E2
	bra.w	LBZ1_DoMod2	; $03F6E6
LBZ1_LayoutExitMod3:
	movea.w	(a3),a5	; $03F6EA
	lea	$98(a5),a5	; $03F6EC
	bra.w	LBZ1_DoMod3	; $03F6F0
LBZ1_LayoutExitMod4:
	movea.w	$30(a3),a5	; $03F6F4
	lea	$9A(a5),a5	; $03F6F8
	bra.w	LBZ1_DoMod4	; $03F6FC
loc_03F700:
	jsr	LBZ1_EventVScroll(pc)	; $03F700
	lea	LBZ1_FGVScrollArray(pc),a4	; $03F704
	lea	($FFFFA900).w,a5	; $03F708
	moveq	#$F,d6	; $03F70C
	moveq	#$C,d5	; $03F70E
	jmp	DrawTilesVDeform(pc)	; $03F710
LBZ1_EventVScroll:
	tst.w	(EVENTS_FG_4).w	; $03F714
	beq.w	loc_03F7C6	; $03F718
	bpl.s	loc_03F738	; $03F71C
	move.w	#$1,(EVENTS_FG_4).w	; $03F71E
	move.w	#$4,(SPECIAL_V_INT_ROUTINE).w	; $03F724
	jsr	(Create_New_Sprite_01B450).l	; $03F72A
	bne.s	loc_03F738	; $03F730
	move.l	#Obj_LBZ1InvisibleBarrier,(a1)	; $03F732
loc_03F738:
	lea	($FFFFA94C).w,a1	; $03F738
	lea	LBZ1_CollapseScrollSpeed(pc),a5	; $03F73C
	move.l	$2C(a1),d0	; $03F740
	addi.l	#$100,$2C(a1)	; $03F744
	move.w	$30(a1),d1	; $03F74C
	addq.w	#1,$30(a1)	; $03F750
	asr.w	#6,d1	; $03F754
	moveq	#$A,d2	; $03F756
	moveq	#$9,d3	; $03F758
loc_03F75A:
	addq.w	#2,d1	; $03F75A
	andi.w	#$E,d1	; $03F75C
	move.w	$0(a5,d1.w),d4	; $03F760
	ext.l	d4	; $03F764
	lsl.l	#4,d4	; $03F766
	move.l	(a1),d5	; $03F768
	sub.l	d4,d5	; $03F76A
	sub.l	d0,d5	; $03F76C
	swap	d5	; $03F76E
	cmpi.w	#$FD00,d5	; $03F770
	bgt.s	loc_03F77C	; $03F774
	move.w	#$FD00,d5	; $03F776
	subq.w	#1,d2	; $03F77A
loc_03F77C:
	swap	d5	; $03F77C
	move.l	d5,(a1)+	; $03F77E
	dbf	d3,loc_03F75A	; $03F780
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03F784
	subq.w	#1,d0	; $03F788
	andi.w	#$F,d0	; $03F78A
	bne.s	loc_03F79C	; $03F78E
	tst.w	d2	; $03F790
	beq.s	loc_03F79C	; $03F792
	moveq	#-$34,d0	; $03F794
	jsr	(loc_00160A).l	; $03F796
loc_03F79C:
	tst.w	d2	; $03F79C
	bne.s	loc_03F7C6	; $03F79E
	clr.w	(SCREEN_SHAKE_FLAG).w	; $03F7A0
	clr.w	(EVENTS_FG_4).w	; $03F7A4
	move.w	#$C,(SPECIAL_V_INT_ROUTINE).w	; $03F7A8
	jsr	LBZ1_ModEndingLayout(pc)	; $03F7AE
	lea	($FFFFA948).w,a1	; $03F7B2
	moveq	#$D,d0	; $03F7B6
loc_03F7B8:
	clr.l	(a1)+	; $03F7B8
	dbf	d0,loc_03F7B8	; $03F7BA
	moveq	#$5F,d0	; $03F7BE
	jsr	(loc_00160A).l	; $03F7C0
loc_03F7C6:
	lea	($FFFFA900).w,a1	; $03F7C6
	lea	($FFFFA930).w,a4	; $03F7CA
	lea	($FFFFA948).w,a5	; $03F7CE
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03F7D2
	moveq	#$B,d1	; $03F7D6
loc_03F7D8:
	move.w	(a5),d2	; $03F7D8
	add.w	d0,d2	; $03F7DA
	move.w	d2,(a1)	; $03F7DC
	move.w	d2,(a4)+	; $03F7DE
	addq.w	#4,a1	; $03F7E0
	addq.w	#4,a5	; $03F7E2
	dbf	d1,loc_03F7D8	; $03F7E4
	rts	; $03F7E8
LBZ1_CheckLayoutMod:
	lea	LBZ1_LayoutModRange(pc),a1	; $03F7EA
	moveq	#$3,d3	; $03F7EE
loc_03F7F0:
	lea	(a1),a5	; $03F7F0
	cmp.w	(a5)+,d0	; $03F7F2
	bcs.s	loc_03F812	; $03F7F4
	cmp.w	(a5)+,d0	; $03F7F6
	bhi.s	loc_03F812	; $03F7F8
	cmp.w	(a5)+,d1	; $03F7FA
	bcs.s	loc_03F812	; $03F7FC
	cmp.w	(a5)+,d1	; $03F7FE
	bhi.s	loc_03F812	; $03F800
	tst.w	d2	; $03F802
	bne.s	loc_03F81C	; $03F804
	cmpi.w	#$1580,d0	; $03F806
	bcs.s	loc_03F81C	; $03F80A
	cmpi.w	#$400,d1	; $03F80C
	bcs.s	loc_03F81C	; $03F810
loc_03F812:
	addq.w	#8,a1	; $03F812
	addq.w	#4,d2	; $03F814
	dbf	d3,loc_03F7F0	; $03F816
	rts	; $03F81A
loc_03F81C:
	addq.w	#4,d2	; $03F81C
	move.w	d2,(EVENTS_BG).w	; $03F81E
	lsr.w	#1,d2	; $03F822
	jmp	Unresolved_03F826(pc,d2.w)	; $03F824
LBZ1_LayoutModBranch:
	bra.s	LBZ1_LayoutMod1	; $03F828
	bra.s	LBZ1_LayoutMod2	; $03F82A
	bra.s	LBZ1_LayoutMod3	; $03F82C
	bra.s	LBZ1_LayoutMod4	; $03F82E
LBZ1_LayoutMod1:
	movea.w	(a3),a5	; $03F830
	lea	$80(a5),a5	; $03F832
	bra.w	LBZ1_DoMod1	; $03F836
LBZ1_LayoutMod2:
	movea.w	$24(a3),a5	; $03F83A
	lea	$80(a5),a5	; $03F83E
	bra.s	LBZ1_DoMod2	; $03F842
LBZ1_LayoutMod3:
	tst.w	($FFFFEED4).w	; $03F844
	beq.s	loc_03F852	; $03F848
	clr.w	(EVENTS_BG).w	; $03F84A
	moveq	#-$1,d3	; $03F84E
	rts	; $03F850
loc_03F852:
	movea.w	(a3),a5	; $03F852
	lea	$94(a5),a5	; $03F854
	bra.s	LBZ1_DoMod3	; $03F858
LBZ1_LayoutMod4:
	movea.w	$30(a3),a5	; $03F85A
	lea	$94(a5),a5	; $03F85E
LBZ1_DoMod4:
	movea.w	(a3),a1	; $03F862
	lea	$7A(a1),a1	; $03F864
	move.w	-$8(a3),d0	; $03F868
	subq.w	#6,d0	; $03F86C
	moveq	#$5,d1	; $03F86E
loc_03F870:
	move.l	(a5)+,(a1)+	; $03F870
	move.w	(a5)+,(a1)+	; $03F872
	adda.w	d0,a5	; $03F874
	adda.w	d0,a1	; $03F876
	dbf	d1,loc_03F870	; $03F878
	rts	; $03F87C
LBZ1_DoMod3:
	movea.w	(a3),a1	; $03F87E
	lea	$74(a1),a1	; $03F880
	move.w	-$8(a3),d0	; $03F884
	subq.w	#4,d0	; $03F888
	moveq	#$B,d1	; $03F88A
loc_03F88C:
	move.l	(a5)+,(a1)+	; $03F88C
	adda.w	d0,a5	; $03F88E
	adda.w	d0,a1	; $03F890
	dbf	d1,loc_03F88C	; $03F892
	rts	; $03F896
LBZ1_DoMod2:
	movea.w	(a3),a1	; $03F898
	lea	$42(a1),a1	; $03F89A
	move.w	-$8(a3),d0	; $03F89E
	subi.w	#$A,d0	; $03F8A2
	moveq	#$D,d1	; $03F8A6
loc_03F8A8:
	move.l	(a5)+,(a1)+	; $03F8A8
	move.l	(a5)+,(a1)+	; $03F8AA
	move.w	(a5)+,(a1)+	; $03F8AC
	adda.w	d0,a5	; $03F8AE
	adda.w	d0,a1	; $03F8B0
	dbf	d1,loc_03F8A8	; $03F8B2
	rts	; $03F8B6
LBZ1_DoMod1:
	movea.w	$8(a3),a1	; $03F8B8
	lea	$26(a1),a1	; $03F8BC
	move.w	-$8(a3),d0	; $03F8C0
	subq.w	#8,d0	; $03F8C4
	moveq	#$8,d1	; $03F8C6
loc_03F8C8:
	move.l	(a5)+,(a1)+	; $03F8C8
	move.l	(a5)+,(a1)+	; $03F8CA
	adda.w	d0,a5	; $03F8CC
	adda.w	d0,a1	; $03F8CE
	dbf	d1,loc_03F8C8	; $03F8D0
	rts	; $03F8D4
LBZ1_ModEndingLayout:
	movea.w	(a3),a1	; $03F8D6
	lea	$74(a1),a1	; $03F8D8
	move.w	-$8(a3),d0	; $03F8DC
	subq.w	#4,d0	; $03F8E0
	moveq	#$B,d1	; $03F8E2
loc_03F8E4:
	clr.l	(a1)+	; $03F8E4
	adda.w	d0,a1	; $03F8E6
	dbf	d1,loc_03F8E4	; $03F8E8
	st	($FFFFEED4).w	; $03F8EC
	rts	; $03F8F0
Obj_LBZ1InvisibleBarrier:
	cmpi.w	#$3D80,(CAMERA_X_POS_COPY).w	; $03F8F2
	bcs.s	loc_03F900	; $03F8F8
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03F8FA
loc_03F900:
	move.w	#$3BC0,d4	; $03F900
	move.w	d4,$10(a0)	; $03F904
	move.w	#$100,$14(a0)	; $03F908
	move.b	#$40,$7(a0)	; $03F90E
	bset	#$7,$2A(a0)	; $03F914
	moveq	#$4B,d1	; $03F91A
	move.w	#$100,d2	; $03F91C
	move.w	#$100,d3	; $03F920
	jmp	(SolidObjectFull2).l	; $03F924
LBZ1_FGVScrollArray:
	dc.b $3B,$60,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10	; $03F92A data
	dc.b $00,$10,$00,$10,$00,$10,$7F,$FF	; $03F93A data
LBZ1_LayoutModRange:
	dc.b $13,$E0,$16,$A0,$01,$00,$05,$80,$21,$60,$25,$20,$00,$00,$07,$00	; $03F942 data
	dc.b $3A,$60,$3B,$A0,$00,$00,$06,$00,$3D,$E0,$3F,$A0	; $03F952 data
Data_03F95E:
	dc.b $00,$00,$03,$00	; $03F95E data
LBZ1_LayoutModExitRange:
	dc.b $13,$76,$17,$0A,$20,$F6,$25,$8A,$39,$F6,$3C,$0A,$3D,$76,$40,$0A	; $03F962 data
LBZ1_CollapseScrollSpeed:
	dc.b $01,$EE,$01,$F2,$00,$C7,$01,$B3,$01,$B7,$01,$98,$00,$0E,$01,$39	; $03F972 data
LBZ1_BackgroundInit:
	jsr	LBZ1_Deform(pc)	; $03F982
	jsr	Reset_TileOffsetPositionEff(pc)	; $03F986
	move.w	d2,($FFFFA802).w	; $03F98A
	clr.l	($FFFFA804).w	; $03F98E
	lea	LBZ1_BGDrawArray(pc),a4	; $03F992
	lea	(HSCROLL_TABLE).w,a5	; $03F996
	jsr	Refresh_PlaneTileDeform(pc)	; $03F99A
	lea	LBZ1_BGDeformArray(pc),a4	; $03F99E
	lea	($FFFFA808).w,a5	; $03F9A2
	jmp	ApplyDeformation(pc)	; $03F9A6
LBZ1_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03F9AA
	jmp	loc_03F9B2(pc,d0.w)	; $03F9AE
loc_03F9B2:
	bra.w	LBZ1BGE_Normal	; $03F9B2
	bra.w	LBZ1BGE_DoTransition	; $03F9B6
LBZ1BGE_Normal:
	tst.w	(EVENTS_FG_5).w	; $03F9BA
	beq.s	loc_03FA02	; $03F9BE
	clr.w	(EVENTS_FG_5).w	; $03F9C0
	movem.l	d7/a0/a2/a3,-(a7)	; $03F9C4
	lea	($3EAF04).l,a1	; $03F9C8
	lea	(CHUNK_TABLE).l,a2	; $03F9CE
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03F9D4
	lea	($3E5F70).l,a1	; $03F9DA
	lea	($FFFF96B8).w,a2	; $03F9E0
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $03F9E4
	lea	($3E77D0).l,a1	; $03F9EA
	move.w	#$33A0,d2	; $03F9F0
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $03F9F4
	movem.l	(a7)+,d7/a0/a2/a3	; $03F9FA
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03F9FE
loc_03FA02:
	jsr	LBZ1_Deform(pc)	; $03FA02
	lea	LBZ1_BGDrawArray(pc),a4	; $03FA06
	lea	(HSCROLL_TABLE).w,a5	; $03FA0A
	moveq	#$20,d6	; $03FA0E
	moveq	#$2,d5	; $03FA10
	jsr	Draw_BG(pc)	; $03FA12
	lea	LBZ1_BGDeformArray(pc),a4	; $03FA16
	lea	($FFFFA808).w,a5	; $03FA1A
	jsr	ApplyDeformation(pc)	; $03FA1E
	lea	LBZ1_FGVScrollArray(pc),a4	; $03FA22
	lea	($FFFFA92E).w,a5	; $03FA26
	jsr	Apply_FGVScroll(pc)	; $03FA2A
	jmp	ShakeScreen_Setup(pc)	; $03FA2E
LBZ1BGE_DoTransition:
	tst.b	(KOS_MODULES_LEFT).w	; $03FA32
	bne.w	loc_03FADC	; $03FA36
	move.w	#$601,(CURRENT_ZONE).w	; $03FA3A
	clr.b	(DYNAMIC_RESIZE_ROUTINE).w	; $03FA40
	clr.b	(OBJECT_LOAD_ROUTINE).w	; $03FA44
	clr.b	(RINGS_MANAGER_ROUTINE).w	; $03FA48
	clr.b	(BOSS_FLAG).w	; $03FA4C
	clr.b	(RESPAWN_TABLE_KEEP).w	; $03FA50
	jsr	Clear_Switches(pc)	; $03FA54
	movem.l	d7/a0/a2/a3,-(a7)	; $03FA58
	jsr	(Load_Level).l	; $03FA5C
	jsr	(Unresolved_0058EA).l ; unresolved original control target $0058EA	; $03FA62
	jsr	(loc_005AC2).l	; $03FA68
	move.w	#$8014,($C00004).l	; $03FA6E
	moveq	#$17,d0	; $03FA76
	jsr	(loc_003510).l	; $03FA78
	movem.l	(a7)+,d7/a0/a2/a3	; $03FA7E
	move.w	#$3A00,d0	; $03FA82
	moveq	#$0,d1	; $03FA86
	sub.w	d0,($FFFFB010).w	; $03FA88
	sub.w	d0,($FFFFB05A).w	; $03FA8C
	jsr	Offset_ObjectsDuringTransition(pc)	; $03FA90
	sub.w	d0,(CAMERA_X_POS).w	; $03FA94
	sub.w	d0,(CAMERA_X_POS_COPY).w	; $03FA98
	sub.w	d0,(CAMERA_MIN_X_POS).w	; $03FA9C
	sub.w	d0,(CAMERA_MAX_X_POS).w	; $03FAA0
	jsr	Reset_TileOffsetPositionActual(pc)	; $03FAA4
	clr.l	(EVENTS_BG).w	; $03FAA8
	clr.l	($FFFFEEE6).w	; $03FAAC
	clr.w	($FFFFEEA0).w	; $03FAB0
	clr.w	($FFFFEF40).w	; $03FAB4
	move.w	#$40,($FFFFEEE2).w	; $03FAB8
	cmpi.w	#$540,(CAMERA_Y_POS_COPY).w	; $03FABE
	bcs.s	loc_03FACA	; $03FAC4
	neg.w	($FFFFEEE2).w	; $03FAC6
loc_03FACA:
	movem.l	d7/a0/a2/a3,-(a7)	; $03FACA
	jsr	(sub_028746).l	; $03FACE
	movem.l	(a7)+,d7/a0/a2/a3	; $03FAD4
	clr.w	(EVENTS_ROUTINE_BG).w	; $03FAD8
loc_03FADC:
	lea	LBZ1_BGDeformArray(pc),a4	; $03FADC
	lea	($FFFFA808).w,a5	; $03FAE0
	jmp	ApplyDeformation(pc)	; $03FAE4
LBZ1_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03FAE8
	move.w	(SCREEN_SHAKE_OFFSET).w,d1	; $03FAEC
	sub.w	d1,d0	; $03FAF0
	asr.w	#4,d0	; $03FAF2
	add.w	d1,d0	; $03FAF4
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03FAF6
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03FAFA
	swap	d0	; $03FAFE
	clr.w	d0	; $03FB00
	asr.l	#4,d0	; $03FB02
	move.l	d0,d1	; $03FB04
	asr.l	#1,d0	; $03FB06
	swap	d0	; $03FB08
	move.w	d0,($FFFFEEE2).w	; $03FB0A
	swap	d0	; $03FB0E
	swap	d1	; $03FB10
	move.w	d1,(CAMERA_X_POS_BG_COPY).w	; $03FB12
	move.w	d1,(HSCROLL_TABLE).w	; $03FB16
	move.w	d1,($FFFFA808).w	; $03FB1A
	swap	d1	; $03FB1E
	lea	($FFFFA80A).w,a1	; $03FB20
	add.l	d0,d1	; $03FB24
	add.l	d0,d1	; $03FB26
	asr.l	#2,d0	; $03FB28
	moveq	#$3,d2	; $03FB2A
loc_03FB2C:
	swap	d1	; $03FB2C
	move.w	d1,(a1)+	; $03FB2E
	swap	d1	; $03FB30
	add.l	d0,d1	; $03FB32
	dbf	d2,loc_03FB2C	; $03FB34
	moveq	#$A,d0	; $03FB38
	add.w	d0,($FFFFEEE2).w	; $03FB3A
	add.w	d0,(CAMERA_X_POS_BG_COPY).w	; $03FB3E
	add.w	d0,(HSCROLL_TABLE).w	; $03FB42
	add.w	d0,($FFFFA808).w	; $03FB46
	lea	($FFFFA80A).w,a1	; $03FB4A
	addq.w	#4,(a1)+	; $03FB4E
	subq.w	#2,(a1)+	; $03FB50
	addq.w	#7,(a1)	; $03FB52
	rts	; $03FB54
LBZ1_BGDrawArray:
	dc.b $00,$D0,$7F,$FF	; $03FB56 data
LBZ1_BGDeformArray:
	dc.b $00,$D0,$00,$18,$00,$08,$00,$08,$7F,$FF	; $03FB5A data
LBZ2_ScreenInit:
	move.w	#$4,(EVENTS_ROUTINE_FG).w	; $03FB64
	clr.l	($FFFFEEE6).w	; $03FB6A
	clr.w	($FFFFEEA0).w	; $03FB6E
	clr.w	($FFFFEF40).w	; $03FB72
	bsr.s	LBZ2_LayoutMod	; $03FB76
	jsr	Reset_TileOffsetPositionActual(pc)	; $03FB78
	jmp	Refresh_PlaneFull(pc)	; $03FB7C
LBZ2_ScreenEvent:
	move.w	(SCREEN_SHAKE_OFFSET).w,d0	; $03FB80
	add.w	d0,(CAMERA_Y_POS_COPY).w	; $03FB84
	move.w	(EVENTS_ROUTINE_FG).w,d0	; $03FB88
	jmp	loc_03FB90(pc,d0.w)	; $03FB8C
loc_03FB90:
	bra.w	LBZ2SE_FromTransition	; $03FB90
	bra.w	LBZ2SE_Normal	; $03FB94
LBZ2SE_FromTransition:
	cmpi.w	#$3,(PLAYER_MODE).w	; $03FB98
	beq.s	loc_03FBD6	; $03FB9E
	cmpi.w	#$60A,($FFFFB010).w	; $03FBA0
	bcs.s	loc_03FBB2	; $03FBA6
	bsr.s	LBZ2_LayoutMod	; $03FBA8
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03FBAA
	jmp	Refresh_PlaneScreenDirect(pc)	; $03FBAE
loc_03FBB2:
	jmp	DrawTilesAsYouMove(pc)	; $03FBB2
LBZ2_LayoutMod:
	movea.w	(a3),a5	; $03FBB6
	lea	$94(a5),a5	; $03FBB8
	movea.w	(a3),a1	; $03FBBC
	addq.w	#6,a1	; $03FBBE
	move.w	-$8(a3),d0	; $03FBC0
	subq.w	#6,d0	; $03FBC4
	moveq	#$5,d1	; $03FBC6
loc_03FBC8:
	move.l	(a5)+,(a1)+	; $03FBC8
	move.w	(a5)+,(a1)+	; $03FBCA
	adda.w	d0,a5	; $03FBCC
	adda.w	d0,a1	; $03FBCE
	dbf	d1,loc_03FBC8	; $03FBD0
	rts	; $03FBD4
loc_03FBD6:
	bsr.s	LBZ2_LayoutMod	; $03FBD6
	addq.w	#4,(EVENTS_ROUTINE_FG).w	; $03FBD8
LBZ2SE_Normal:
	jmp	DrawTilesAsYouMove(pc)	; $03FBDC
LBZ2_BackgroundInit:
	move.w	#$8,(EVENTS_ROUTINE_BG).w	; $03FBE0
	jsr	LBZ2_Deform(pc)	; $03FBE6
	jsr	Reset_TileOffsetPositionEff(pc)	; $03FBEA
	moveq	#$0,d1	; $03FBEE
	jsr	Refresh_PlaneFull(pc)	; $03FBF0
	moveq	#$40,d0	; $03FBF4
	cmp.w	($FFFFEEE2).w,d0	; $03FBF6
	blt.s	loc_03FC04	; $03FBFA
	neg.w	d0	; $03FBFC
	cmp.w	($FFFFEEE2).w,d0	; $03FBFE
	bgt.s	loc_03FC08	; $03FC02
loc_03FC04:
	move.w	d0,($FFFFEEE2).w	; $03FC04
loc_03FC08:
	lea	Data_040272(pc),a4	; $03FC08
	lea	(HSCROLL_TABLE).w,a5	; $03FC0C
	jmp	ApplyDeformation(pc)	; $03FC10
LBZ2_BackgroundEvent:
	move.w	(EVENTS_ROUTINE_BG).w,d0	; $03FC14
	jmp	loc_03FC1C(pc,d0.w)	; $03FC18
loc_03FC1C:
	bra.w	LBZ2BGE_FromTransition	; $03FC1C
	bra.w	LBZ2BGE_Refresh	; $03FC20
	bra.w	LBZ2BGE_Normal	; $03FC24
	bra.w	LBZ2BGE_DeathEgg	; $03FC28
	bra.w	LBZ2BGE_PlatformDetach	; $03FC2C
	bra.w	LBZ2BGE_Falling	; $03FC30
LBZ2BGE_FromTransition:
	jsr	LBZ2_Deform(pc)	; $03FC34
	jsr	Reset_TileOffsetPositionEff(pc)	; $03FC38
	addi.w	#$E0,d0	; $03FC3C
	and.w	(CAMERA_Y_POS_MASK).w,d0	; $03FC40
	move.w	d0,(DRAW_DELAYED_POSITION).w	; $03FC44
	move.w	#$F,(DRAW_DELAYED_ROWCOUNT).w	; $03FC48
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03FC4E
	bra.s	loc_03FC58	; $03FC52
LBZ2BGE_Refresh:
	jsr	LBZ2_Deform(pc)	; $03FC54
loc_03FC58:
	moveq	#$0,d1	; $03FC58
	move.w	(CAMERA_Y_POS_BG_COPY).w,d2	; $03FC5A
	jsr	Draw_PlaneVertBottomUp(pc)	; $03FC5E
	bpl.s	loc_03FC74	; $03FC62
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03FC64
	bra.s	loc_03FC74	; $03FC68
LBZ2BGE_Normal:
	tst.w	(EVENTS_FG_5).w	; $03FC6A
	bne.s	loc_03FC94	; $03FC6E
	jsr	LBZ2_Deform(pc)	; $03FC70
loc_03FC74:
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03FC74
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03FC78
	moveq	#$0,d1	; $03FC7C
	moveq	#$20,d6	; $03FC7E
	jsr	Draw_TileRow(pc)	; $03FC80
	lea	Data_040272(pc),a4	; $03FC84
	lea	(HSCROLL_TABLE).w,a5	; $03FC88
	jsr	ApplyDeformation(pc)	; $03FC8C
	jmp	ShakeScreen_Setup(pc)	; $03FC90
loc_03FC94:
	clr.w	(EVENTS_FG_5).w	; $03FC94
	move.w	$8(a3),(a3)	; $03FC98
	move.w	$C(a3),$4(a3)	; $03FC9C
	move.w	#$4390,d0	; $03FCA2
	move.w	d0,(CAMERA_MAX_X_POS).w	; $03FCA6
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $03FCAA
	move.w	#$668,d0	; $03FCAE
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $03FCB2
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $03FCB6
	move.w	#$3C,($FFFFEEE0).w	; $03FCBA
	move.w	#$1E00,($FFFFEEA2).w	; $03FCC0
	move.l	#$6200,($FFFFEE9C).w	; $03FCC6
	st	(SCROLL_LOCK).w	; $03FCCE
	st	($FFFFEF40).w	; $03FCD2
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03FCD6
LBZ2BGE_DeathEgg:
	tst.w	($FFFFEF40).w	; $03FCDA
	beq.s	loc_03FD00	; $03FCDE
	tst.w	(SCREEN_SHAKE_FLAG).w	; $03FCE0
	bne.s	loc_03FCEC	; $03FCE4
	clr.w	($FFFFEF40).w	; $03FCE6
	bra.s	loc_03FD00	; $03FCEA
loc_03FCEC:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03FCEC
	subq.w	#1,d0	; $03FCF0
	andi.w	#$F,d0	; $03FCF2
	bne.s	loc_03FD00	; $03FCF6
	moveq	#-$33,d0	; $03FCF8
	jsr	(loc_00160A).l	; $03FCFA
loc_03FD00:
	tst.w	(EVENTS_FG_5).w	; $03FD00
	beq.w	loc_03FDAE	; $03FD04
	jsr	Data_040250(pc) ; unresolved original control target $040250	; $03FD08
	tst.w	($FFFFEE9C).w	; $03FD0C
	bpl.w	loc_03FDAE	; $03FD10
	clr.w	(EVENTS_FG_5).w	; $03FD14
	move.w	#$1B,(DRAW_DELAYED_ROWCOUNT).w	; $03FD18
	move.w	#$10,(SPECIAL_V_INT_ROUTINE).w	; $03FD1E
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03FD24
	bra.w	loc_03FDAE	; $03FD28
LBZ2BGE_PlatformDetach:
	tst.w	(SPECIAL_V_INT_ROUTINE).w	; $03FD2C
	bne.s	sub_03FDAA	; $03FD30
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $03FD32
	andi.w	#$3,d0	; $03FD36
	bne.s	loc_03FD78	; $03FD3A
	move.w	($FFFFEEE8).w,d0	; $03FD3C
	cmpi.w	#$28,d0	; $03FD40
	bcs.s	loc_03FD72	; $03FD44
	clr.w	($FFFFEEE8).w	; $03FD46
	move.w	#$18,(SPECIAL_V_INT_ROUTINE).w	; $03FD4A
	movea.w	$2A(a3),a1	; $03FD50
	lea	$87(a1),a1	; $03FD54
	clr.b	(a1)	; $03FD58
	clr.b	$1(a1)	; $03FD5A
	clr.b	$2(a1)	; $03FD5E
	adda.w	-$A(a3),a1	; $03FD62
	clr.b	(a1)+	; $03FD66
	clr.b	(a1)+	; $03FD68
	clr.b	(a1)	; $03FD6A
	addq.w	#4,(EVENTS_ROUTINE_BG).w	; $03FD6C
	bra.s	LBZ2BGE_Falling	; $03FD70
loc_03FD72:
	addq.w	#1,d0	; $03FD72
	move.w	d0,($FFFFEEE8).w	; $03FD74
loc_03FD78:
	bsr.s	sub_03FDAA	; $03FD78
	move.w	(CAMERA_Y_POS_COPY).w,(V_SCROLL_VALUE_FG).w	; $03FD7A
	move.w	(CAMERA_Y_POS_BG_COPY).w,(V_SCROLL_VALUE_BG).w	; $03FD80
	move.w	($FFFFEEE8).w,d0	; $03FD86
	add.w	d0,(V_SCROLL_VALUE_FG).w	; $03FD8A
	addq.w	#4,a7	; $03FD8E
	rts	; $03FD90
LBZ2BGE_Falling:
	cmpi.w	#$260,(CAMERA_Y_POS_BG_COPY).w	; $03FD92
	bcs.s	sub_03FDAA	; $03FD98
	st	(SCROLL_LOCK).w	; $03FD9A
	move.w	(CAMERA_Y_POS).w,(CAMERA_Y_POS_COPY).w	; $03FD9E
	subq.w	#2,(CAMERA_Y_POS).w	; $03FDA4
	rts	; $03FDA8
sub_03FDAA:
	jsr	Data_040250(pc) ; unresolved original control target $040250	; $03FDAA
loc_03FDAE:
	jsr	Data_04017A(pc) ; unresolved original control target $04017A	; $03FDAE
	jsr	LBZ2_DeathEggDeform(pc)	; $03FDB2
	lea	(CAMERA_Y_POS_BG_COPY).w,a6	; $03FDB6
	lea	(CAMERA_Y_POS_BG_ROUNDED).w,a5	; $03FDBA
	moveq	#$0,d1	; $03FDBE
	moveq	#$20,d6	; $03FDC0
	jsr	Draw_TileRow(pc)	; $03FDC2
	lea	Data_040296(pc),a4	; $03FDC6
	lea	(HSCROLL_TABLE).w,a5	; $03FDCA
	jsr	ApplyDeformation(pc)	; $03FDCE
	jmp	ShakeScreen_Setup(pc)	; $03FDD2
LBZ2_Deform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03FDD6
	move.w	(SCREEN_SHAKE_OFFSET).w,d3	; $03FDDA
	sub.w	d3,d0	; $03FDDE
	subi.w	#$5F0,d0	; $03FDE0
	move.w	d0,d1	; $03FDE4
	swap	d0	; $03FDE6
	clr.w	d0	; $03FDE8
	asr.l	#1,d0	; $03FDEA
	move.l	d0,d2	; $03FDEC
	asr.l	#3,d2	; $03FDEE
	sub.l	d2,d0	; $03FDF0
	asr.l	#2,d2	; $03FDF2
	sub.l	d2,d0	; $03FDF4
	swap	d0	; $03FDF6
	move.w	d0,d2	; $03FDF8
	addi.w	#$2C0,d0	; $03FDFA
	add.w	d3,d0	; $03FDFE
	move.w	d0,(CAMERA_Y_POS_BG_COPY).w	; $03FE00
	sub.w	d1,d2	; $03FE04
	move.w	d2,($FFFFEEE2).w	; $03FE06
	move.w	(CAMERA_X_POS_COPY).w,d0	; $03FE0A
	swap	d0	; $03FE0E
	clr.w	d0	; $03FE10
	tst.w	d2	; $03FE12
	beq.w	loc_03FEC8	; $03FE14
	move.l	d0,d1	; $03FE18
	move.l	d0,d3	; $03FE1A
	asr.l	#6,d3	; $03FE1C
	move.l	d3,d4	; $03FE1E
	asr.l	#3,d4	; $03FE20
	sub.l	d4,d3	; $03FE22
	moveq	#$1F,d4	; $03FE24
	cmpi.w	#$FFC0,d2	; $03FE26
	bgt.s	loc_03FE48	; $03FE2A
	lea	($FFFFA81E).w,a1	; $03FE2C
loc_03FE30:
	swap	d1	; $03FE30
	move.w	d1,(a1)+	; $03FE32
	swap	d1	; $03FE34
	sub.l	d3,d1	; $03FE36
	swap	d1	; $03FE38
	move.w	d1,(a1)+	; $03FE3A
	swap	d1	; $03FE3C
	sub.l	d3,d1	; $03FE3E
	dbf	d4,loc_03FE30	; $03FE40
	bra.w	loc_03FEC8	; $03FE44
loc_03FE48:
	lea	($FFFFA91E).w,a1	; $03FE48
loc_03FE4C:
	swap	d1	; $03FE4C
	move.w	d1,-(a1)	; $03FE4E
	swap	d1	; $03FE50
	sub.l	d3,d1	; $03FE52
	swap	d1	; $03FE54
	move.w	d1,-(a1)	; $03FE56
	swap	d1	; $03FE58
	sub.l	d3,d1	; $03FE5A
	dbf	d4,loc_03FE4C	; $03FE5C
	cmpi.w	#$40,d2	; $03FE60
	bge.s	loc_03FEC8	; $03FE64
	lea	($FFFFA89E).w,a1	; $03FE66
	lea	(a1),a5	; $03FE6A
	lea	($182460).l,a6	; $03FE6C
	move.w	d2,d1	; $03FE72
	bmi.s	loc_03FEA0	; $03FE74
	move.w	d1,d3	; $03FE76
	neg.w	d3	; $03FE78
	addi.w	#$40,d3	; $03FE7A
	lsl.w	#6,d3	; $03FE7E
	adda.w	d3,a6	; $03FE80
	subq.w	#1,d1	; $03FE82
	moveq	#$0,d3	; $03FE84
	lsr.w	#1,d1	; $03FE86
	bcc.s	loc_03FE92	; $03FE88
loc_03FE8A:
	move.b	(a6)+,d3	; $03FE8A
	add.w	d3,d3	; $03FE8C
	move.w	$0(a5,d3.w),(a1)+	; $03FE8E
loc_03FE92:
	move.b	(a6)+,d3	; $03FE92
	add.w	d3,d3	; $03FE94
	move.w	$0(a5,d3.w),(a1)+	; $03FE96
	dbf	d1,loc_03FE8A	; $03FE9A
	bra.s	loc_03FEC8	; $03FE9E
loc_03FEA0:
	move.w	d1,d3	; $03FEA0
	addi.w	#$40,d3	; $03FEA2
	lsl.w	#6,d3	; $03FEA6
	adda.w	d3,a6	; $03FEA8
	neg.w	d1	; $03FEAA
	subq.w	#1,d1	; $03FEAC
	moveq	#$0,d3	; $03FEAE
	lsr.w	#1,d1	; $03FEB0
	bcc.s	loc_03FEBC	; $03FEB2
loc_03FEB4:
	move.b	(a6)+,d3	; $03FEB4
	add.w	d3,d3	; $03FEB6
	move.w	$0(a5,d3.w),-(a1)	; $03FEB8
loc_03FEBC:
	move.b	(a6)+,d3	; $03FEBC
	add.w	d3,d3	; $03FEBE
	move.w	$0(a5,d3.w),-(a1)	; $03FEC0
	dbf	d1,loc_03FEB4	; $03FEC4
loc_03FEC8:
	lea	($FFFFA9E2).w,a1	; $03FEC8
	move.l	d0,d1	; $03FECC
	asr.l	#1,d1	; $03FECE
	move.l	d1,d3	; $03FED0
	asr.l	#3,d3	; $03FED2
	swap	d1	; $03FED4
	move.w	d1,(CAMERA_X_POS_BG_COPY).w	; $03FED6
	move.w	d1,-(a1)	; $03FEDA
	swap	d1	; $03FEDC
	sub.l	d3,d1	; $03FEDE
	swap	d1	; $03FEE0
	move.w	d1,($FFFFEEE4).w	; $03FEE2
	move.w	d1,-(a1)	; $03FEE6
	swap	d1	; $03FEE8
	lea	Data_0402E0(pc),a5	; $03FEEA
	sub.l	d3,d1	; $03FEEE
	moveq	#$4,d4	; $03FEF0
loc_03FEF2:
	sub.l	d3,d1	; $03FEF2
	swap	d1	; $03FEF4
	move.w	(a5)+,d5	; $03FEF6
loc_03FEF8:
	move.w	d1,-(a1)	; $03FEF8
	move.w	d1,-(a1)	; $03FEFA
	move.w	d1,-(a1)	; $03FEFC
	move.w	d1,-(a1)	; $03FEFE
	dbf	d5,loc_03FEF8	; $03FF00
	swap	d1	; $03FF04
	dbf	d4,loc_03FEF2	; $03FF06
	moveq	#$3F,d3	; $03FF0A
	tst.w	d2	; $03FF0C
	bmi.s	loc_03FF14	; $03FF0E
	sub.w	d2,d3	; $03FF10
	bcs.s	loc_03FF22	; $03FF12
loc_03FF14:
	swap	d1	; $03FF14
	lsr.w	#1,d3	; $03FF16
	bcc.s	loc_03FF1C	; $03FF18
loc_03FF1A:
	move.w	d1,-(a1)	; $03FF1A
loc_03FF1C:
	move.w	d1,-(a1)	; $03FF1C
	dbf	d3,loc_03FF1A	; $03FF1E
loc_03FF22:
	lea	(HSCROLL_TABLE).w,a1	; $03FF22
	lea	Data_0402C6(pc),a5	; $03FF26
	move.l	d0,d1	; $03FF2A
	asr.l	#6,d1	; $03FF2C
	move.l	d1,d3	; $03FF2E
	move.l	($FFFFA9E2).w,d4	; $03FF30
	addi.l	#$E00,($FFFFA9E2).w	; $03FF34
	moveq	#$C,d5	; $03FF3C
loc_03FF3E:
	move.w	(a5)+,d6	; $03FF3E
	add.l	d4,d1	; $03FF40
	swap	d1	; $03FF42
	move.w	d1,$0(a1,d6.w)	; $03FF44
	swap	d1	; $03FF48
	add.l	d3,d1	; $03FF4A
	dbf	d5,loc_03FF3E	; $03FF4C
	move.l	d0,d1	; $03FF50
	asr.l	#4,d1	; $03FF52
	move.l	d1,d3	; $03FF54
	asr.l	#1,d3	; $03FF56
	lea	($FFFFA81A).w,a1	; $03FF58
	swap	d1	; $03FF5C
	move.w	d1,(a1)+	; $03FF5E
	swap	d1	; $03FF60
	add.l	d3,d1	; $03FF62
	swap	d1	; $03FF64
	move.w	d1,(a1)+	; $03FF66
	tst.w	d2	; $03FF68
	bpl.s	loc_03FF7E	; $03FF6A
	moveq	#$3F,d4	; $03FF6C
	add.w	d2,d4	; $03FF6E
	bmi.s	loc_03FF9C	; $03FF70
	cmpi.w	#$30,d4	; $03FF72
	bcs.s	loc_03FF90	; $03FF76
	subi.w	#$30,d4	; $03FF78
	bra.s	loc_03FF80	; $03FF7C
loc_03FF7E:
	moveq	#$F,d4	; $03FF7E
loc_03FF80:
	moveq	#$17,d5	; $03FF80
loc_03FF82:
	move.w	d1,(a1)+	; $03FF82
	move.w	d1,(a1)+	; $03FF84
	dbf	d5,loc_03FF82	; $03FF86
	swap	d1	; $03FF8A
	add.l	d3,d1	; $03FF8C
	swap	d1	; $03FF8E
loc_03FF90:
	lsr.w	#1,d4	; $03FF90
	bcc.s	loc_03FF96	; $03FF92
loc_03FF94:
	move.w	d1,(a1)+	; $03FF94
loc_03FF96:
	move.w	d1,(a1)+	; $03FF96
	dbf	d4,loc_03FF94	; $03FF98
loc_03FF9C:
	moveq	#$3F,d0	; $03FF9C
	sub.w	d2,d0	; $03FF9E
	bmi.s	locret_03FFD4	; $03FFA0
	addi.w	#$60,d0	; $03FFA2
	cmpi.w	#$E0,d0	; $03FFA6
	bcs.s	loc_03FFB0	; $03FFAA
	move.w	#$DF,d0	; $03FFAC
loc_03FFB0:
	lea	($FFFFA9DE).w,a1	; $03FFB0
	lea	LBZ_WaterWaveArray(pc),a5	; $03FFB4
	move.w	(LEVEL_FRAME_COUNTER).w,d1	; $03FFB8
	asr.w	#1,d1	; $03FFBC
	andi.w	#$7E,d1	; $03FFBE
	adda.w	d1,a5	; $03FFC2
	lsr.w	#1,d0	; $03FFC4
	bcc.s	loc_03FFCC	; $03FFC6
loc_03FFC8:
	move.w	-(a5),d3	; $03FFC8
	add.w	d3,-(a1)	; $03FFCA
loc_03FFCC:
	move.w	-(a5),d3	; $03FFCC
	add.w	d3,-(a1)	; $03FFCE
	dbf	d0,loc_03FFC8	; $03FFD0
locret_03FFD4:
	rts	; $03FFD4
LBZ2_DeathEggDeform:
	move.w	(CAMERA_Y_POS_COPY).w,d0	; $03FFD6
	move.w	(SCREEN_SHAKE_OFFSET).w,d3	; $03FFDA
	sub.w	d3,d0	; $03FFDE
	subi.w	#$5F0,d0	; $03FFE0
	sub.w	($FFFFEED4).w,d0	; $03FFE4
	sub.w	($FFFFEED8).w,d0	; $03FFE8
	move.w	d0,d1	; $03FFEC
	swap	d0	; $03FFEE
	clr.w	d0	; $03FFF0
	asr.l	#1,d0	; $03FFF2
	move.l	d0,d2	; $03FFF4
	asr.l	#3,d2	; $03FFF6
	sub.l	d2,d0	; $03FFF8
	asr.l	#2,d2	; $03FFFA
	sub.l	d2,d0	; $03FFFC
	swap	d0	; $03FFFE

 if * <> $40000
  fatal "Section size changed: General/Objects/Objects_03E000.asm"
 endif
