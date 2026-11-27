; ROM $0095EA-$00A1EE (end exclusive)
 if * <> $95EA
  fatal "Section start moved: General/Special Stage/Results.asm"
 endif

SpecialStage_Results:
	moveq	#-$1F,d0	; $0095EA
	jsr	(Play_Music).l	; $0095EC
	move.w	#$2700,sr	; $0095F2
	move.w	(VDP_REG_1_COMMAND).w,d0	; $0095F6
	andi.b	#$BF,d0	; $0095FA
	move.w	d0,($C00004).l	; $0095FE
	jsr	(Clear_DisplayData).l	; $009604
	lea	($C00004).l,a6	; $00960A
	move.w	#$8004,(a6)	; $009610
	move.w	#$8230,(a6)	; $009614
	move.w	#$8407,(a6)	; $009618
	move.w	#$8B00,(a6)	; $00961C
	move.w	#$8C81,(a6)	; $009620
	move.w	#$9011,(a6)	; $009624
	lea	(SPRITE_TABLE_INPUT).w,a1	; $009628
	moveq	#$0,d0	; $00962C
	move.w	#$FF,d1	; $00962E
loc_009632:
	move.l	d0,(a1)+	; $009632
	dbf	d1,loc_009632	; $009634
	lea	(PLAYER_1).w,a1	; $009638
	moveq	#$0,d0	; $00963C
	move.w	#$7FF,d1	; $00963E
loc_009642:
	move.l	d0,(a1)+	; $009642
	dbf	d1,loc_009642	; $009644
	clr.w	(DMA_QUEUE).w	; $009648
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $00964C
	clr.w	($FFFFFFD8).w	; $009654
	clr.w	(PLANE_BUFFER).w	; $009658
	clr.w	(SPECIAL_V_INT_ROUTINE).w	; $00965C
	clr.b	(UPDATE_HUD_TIMER).w	; $009660
	lea	ArtNem_RingHUDText(pc),a0	; $009664
	move.l	#$57800003,($C00004).l	; $009668
	jsr	(Nem_Decomp).l	; $009672
	lea	(ArtKosM_ResultsGeneral).l,a1	; $009678
	move.w	#$A400,d2	; $00967E
	jsr	(Queue_Kos_Module).l	; $009682
	lea	(ArtKosM_ResultsSONIC).l,a1	; $009688
	cmpi.w	#$1,(PLAYER_MODE).w	; $00968E
	bls.s	loc_0096B6	; $009694
	lea	(ArtKosM_ResultsKNUCKLES).l,a1	; $009696
	cmpi.w	#$3,(PLAYER_MODE).w	; $00969C
	beq.s	loc_0096B6	; $0096A2
	lea	(ArtKosM_ResultsMILES).l,a1	; $0096A4
	tst.b	($FFFFFFF8).w	; $0096AA
	bpl.s	loc_0096B6	; $0096AE
	lea	(ArtKosM_ResultsTAILS).l,a1	; $0096B0
loc_0096B6:
	move.w	#$B000,d2	; $0096B6
	jsr	(Queue_Kos_Module).l	; $0096BA
	lea	(ArtKosM_SSResults).l,a1	; $0096C0
	move.w	#$20,d2	; $0096C6
	jsr	(Queue_Kos_Module).l	; $0096CA
	lea	Data_00A1EE(pc),a1	; $0096D0
	move.w	#$20,d2	; $0096D4
	jsr	(Queue_Kos_Module).l	; $0096D8
	move.l	#$95E8,($FFFFEF44).w	; $0096DE
loc_0096E6:
	move.b	#$1E,(V_INT_ROUTINE).w	; $0096E6
	jsr	(Process_Kos_Queue).l	; $0096EC
	jsr	(Wait_VSync).l	; $0096F2
	jsr	(Process_Nem_Queue_Init).l	; $0096F8
	jsr	(Process_Kos_Module_Queue).l	; $0096FE
	tst.b	(KOS_MODULES_LEFT).w	; $009704
	bne.s	loc_0096E6	; $009708
	tst.l	(NEM_DECOMP_QUEUE).w	; $00970A
	bne.s	loc_0096E6	; $00970E
	jsr	(HUD_DrawInitial).l	; $009710
	move.b	#$1,(UPDATE_HUD_SCORE).w	; $009716
	lea	Pal_Results(pc),a0	; $00971C
	lea	(NORMAL_PALETTE).w,a1	; $009720
	moveq	#$1F,d0	; $009724
loc_009726:
	move.l	(a0)+,(a1)+	; $009726
	dbf	d0,loc_009726	; $009728
	cmpi.w	#$3,(PLAYER_MODE).w	; $00972C
	bne.s	loc_009742	; $009732
	move.l	#$84E040C,($FFFFFC04).w	; $009734
	move.w	#$206,($FFFFFC08).w	; $00973C
loc_009742:
	jsr	(Init_SpriteTable).l	; $009742
	move.l	#$9804,($FFFFB128).w	; $009748
	move.w	(VDP_REG_1_COMMAND).w,d0	; $009750
	ori.b	#$40,d0	; $009754
	move.w	d0,($C00004).l	; $009758
loc_00975E:
	move.b	#$8,(V_INT_ROUTINE).w	; $00975E
	jsr	(Wait_VSync).l	; $009764
	addq.w	#1,(LEVEL_FRAME_COUNTER).w	; $00976A
	jsr	(Process_Sprites).l	; $00976E
	jsr	(Render_Sprites).l	; $009774
	cmpi.b	#$8,(GAME_MODE).w	; $00977A
	beq.s	loc_00975E	; $009780
	rts	; $009782
Pal_Results:
	binclude "General/Special Stage/Palettes/Results S3.bin"	; whole_file_exact_match
Obj_SpecialStage_Results:
	moveq	#$0,d0	; $009804
	move.b	$5(a0),d0	; $009806
	move.w	off_009812(pc,d0.w),d1	; $00980A
	jmp	off_009812(pc,d1.w)	; $00980E
off_009812:
	dc.w loc_00981E-off_009812	; $009812
	dc.w loc_009880-off_009812	; $009814
	dc.w loc_0098EC-off_009812	; $009816
	dc.w loc_0098FC-off_009812	; $009818
	dc.w loc_00995C-off_009812	; $00981A
	dc.w loc_0099A8-off_009812	; $00981C
loc_00981E:
	lea	$4A(a0),a1	; $00981E
	lea	Data_0099BC(pc),a2	; $009822
	moveq	#$11,d1	; $009826
loc_009828:
	move.l	(a2)+,(a1)	; $009828
	move.w	(a2)+,$46(a1)	; $00982A
	move.w	(a2)+,$10(a1)	; $00982E
	move.w	(a2)+,$14(a1)	; $009832
	move.b	(a2)+,$22(a1)	; $009836
	move.b	(a2)+,$7(a1)	; $00983A
	move.b	#$40,$4(a1)	; $00983E
	move.l	#$9C92,$C(a1)	; $009844
	move.w	a0,$48(a1)	; $00984C
	lea	$4A(a1),a1	; $009850
	dbf	d1,loc_009828	; $009854
	move.w	(SPECIAL_STAGE_RING_COUNT).w,d0	; $009858
	mulu.w	#$A,d0	; $00985C
	move.w	d0,(RING_BONUS_COUNTDOWN).w	; $009860
	clr.w	(TIME_BONUS_COUNTDOWN).w	; $009864
	tst.w	(SPECIAL_STAGE_RINGS_LEFT).w	; $009868
	bne.s	loc_009874	; $00986C
	move.w	#$1388,(TIME_BONUS_COUNTDOWN).w	; $00986E
loc_009874:
	move.w	#$168,$2E(a0)	; $009874
	addq.b	#2,$5(a0)	; $00987A
	rts	; $00987E
loc_009880:
	tst.w	$2E(a0)	; $009880
	beq.s	loc_00989A	; $009884
	subq.w	#1,$2E(a0)	; $009886
	cmpi.w	#$121,$2E(a0)	; $00988A
	bne.s	locret_0098D8	; $009890
	moveq	#$29,d0	; $009892
	jmp	(Play_Music).l	; $009894
loc_00989A:
	moveq	#$0,d0	; $00989A
	tst.w	(TIME_BONUS_COUNTDOWN).w	; $00989C
	beq.s	loc_0098AC	; $0098A0
	addi.w	#$A,d0	; $0098A2
	subi.w	#$A,(TIME_BONUS_COUNTDOWN).w	; $0098A6
loc_0098AC:
	tst.w	(RING_BONUS_COUNTDOWN).w	; $0098AC
	beq.s	loc_0098BC	; $0098B0
	addi.w	#$A,d0	; $0098B2
	subi.w	#$A,(RING_BONUS_COUNTDOWN).w	; $0098B6
loc_0098BC:
	tst.w	d0	; $0098BC
	beq.s	loc_0098DA	; $0098BE
	jsr	(HUD_AddToScore).l	; $0098C0
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $0098C6
	andi.w	#$3,d0	; $0098CA
	bne.s	locret_0098D8	; $0098CE
	moveq	#$5B,d0	; $0098D0
	jmp	(Play_SFX).l	; $0098D2
locret_0098D8:
	rts	; $0098D8
loc_0098DA:
	moveq	#-$50,d0	; $0098DA
	jsr	(Play_SFX).l	; $0098DC
	move.w	#$78,$2E(a0)	; $0098E2
	addq.b	#2,$5(a0)	; $0098E8
loc_0098EC:
	tst.w	$2E(a0)	; $0098EC
	beq.s	loc_0098F8	; $0098F0
	subq.w	#1,$2E(a0)	; $0098F2
	rts	; $0098F6
loc_0098F8:
	addq.b	#2,$5(a0)	; $0098F8
loc_0098FC:
	tst.w	$2E(a0)	; $0098FC
	beq.s	loc_009908	; $009900
	subq.w	#1,$2E(a0)	; $009902
	rts	; $009906
loc_009908:
	cmpi.w	#$1,(PLAYER_MODE).w	; $009908
	bhi.s	loc_00994A	; $00990E
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009910
	bne.s	loc_00994A	; $009914
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009916
	bcs.s	loc_00994A	; $00991C
	lea	($FFFFB57E).w,a1	; $00991E
	moveq	#$4,d0	; $009922
loc_009924:
	move.l	#loc_009C38,(a1)	; $009924
	lea	$4A(a1),a1	; $00992A
	dbf	d0,loc_009924	; $00992E
	move.w	#$4,($FFFFB640).w	; $009932
	move.w	#$4,($FFFFB6D4).w	; $009938
	move.w	#$5,$30(a0)	; $00993E
	addq.b	#2,$5(a0)	; $009944
	rts	; $009948
loc_00994A:
	move.b	(CTRL_1_PRESSED).w,d0	; $00994A
	andi.w	#$F0,d0	; $00994E
	beq.s	loc_00995A	; $009952
loc_009954:
	move.b	#$0,(GAME_MODE).w	; $009954
loc_00995A:
	rts	; $00995A
loc_00995C:
	tst.w	$30(a0)	; $00995C
	bne.s	locret_0099A6	; $009960
	lea	($FFFFB57E).w,a1	; $009962
	lea	Data_009A94(pc),a2	; $009966
	moveq	#$4,d1	; $00996A
loc_00996C:
	move.l	(a2)+,(a1)	; $00996C
	move.w	(a2)+,$46(a1)	; $00996E
	move.w	(a2)+,$10(a1)	; $009972
	move.w	(a2)+,$14(a1)	; $009976
	move.b	(a2)+,$22(a1)	; $00997A
	move.b	(a2)+,$7(a1)	; $00997E
	move.b	#$40,$4(a1)	; $009982
	move.l	#$9C92,$C(a1)	; $009988
	move.w	a0,$48(a1)	; $009990
	lea	$4A(a1),a1	; $009994
	dbf	d1,loc_00996C	; $009998
	move.w	#$F0,$2E(a0)	; $00999C
	addq.b	#2,$5(a0)	; $0099A2
locret_0099A6:
	rts	; $0099A6
loc_0099A8:
	tst.w	$2E(a0)	; $0099A8
	beq.s	loc_0099B4	; $0099AC
	subq.w	#1,$2E(a0)	; $0099AE
	rts	; $0099B2
loc_0099B4:
	move.b	#$0,(GAME_MODE).w	; $0099B4
	rts	; $0099BA
Data_0099BC:
	dc.b $00,$00,$9A,$D0,$01,$20,$04,$E0,$01,$00,$17,$60,$00,$00,$9A,$D0	; $0099BC data
	dc.b $00,$C0,$04,$C0,$01,$18,$18,$58,$00,$00,$9A,$DA,$01,$78,$05,$78	; $0099CC data
	dc.b $01,$18,$01,$40,$00,$00,$9A,$D0,$00,$C0,$05,$00,$01,$28,$19,$40	; $0099DC data
	dc.b $00,$00,$9A,$E4,$01,$78,$05,$B8,$01,$28,$01,$40,$00,$00,$9A,$F6	; $0099EC data
	dc.b $00,$C0,$05,$40,$01,$38,$1A,$48,$00,$00,$9B,$0E,$01,$20,$01,$20	; $0099FC data
	dc.b $00,$D0,$1B,$00,$00,$00,$9B,$0E,$01,$10,$01,$10,$00,$E8,$1C,$01	; $009A0C data
	dc.b $00,$00,$9B,$0E,$01,$30,$01,$30,$00,$E8,$1D,$02,$00,$00,$9B,$0E	; $009A1C data
	dc.b $01,$00,$01,$00,$00,$D0,$1E,$03,$00,$00,$9B,$0E,$01,$40,$01,$40	; $009A2C data
	dc.b $00,$D0,$1F,$04,$00,$00,$9B,$0E,$00,$F0,$00,$F0,$00,$E8,$20,$05	; $009A3C data
	dc.b $00,$00,$9B,$0E,$01,$50,$01,$50,$00,$E8,$21,$06,$00,$00,$9B,$32	; $009A4C data
	dc.b $01,$20,$04,$60,$00,$B8,$22,$60,$00,$00,$9B,$3C,$01,$20,$03,$E0	; $009A5C data
	dc.b $00,$B0,$13,$48,$00,$00,$9B,$A4,$01,$20,$04,$60,$00,$C8,$24,$64	; $009A6C data
	dc.b $00,$00,$9B,$C6,$01,$14,$03,$D4,$00,$98,$25,$20,$00,$00,$9B,$EE	; $009A7C data
	dc.b $01,$18,$04,$58,$00,$B0,$26,$10	; $009A8C data
Data_009A94:
	dc.b $00,$00,$9A,$D0,$01,$20,$04,$20,$00,$98,$27,$60,$00,$00,$9A,$D0	; $009A94 data
	dc.b $01,$00,$04,$00,$00,$98,$13,$48,$00,$00,$9A,$D0,$00,$C0,$04,$40	; $009AA4 data
	dc.b $00,$B0,$28,$20,$00,$00,$9A,$D0,$00,$E8,$04,$68,$00,$B0,$12,$50	; $009AB4 data
	dc.b $00,$00,$9A,$D0,$01,$38,$04,$B8,$00,$B0,$13,$48	; $009AC4 data
loc_009AD0:
	jsr	LevelResults_MoveElement(pc)	; $009AD0
	jmp	(Draw_Sprite).l	; $009AD4
	jsr	LevelResults_MoveElement(pc)	; $009ADA
	move.w	(RING_BONUS_COUNTDOWN).w,d0	; $009ADE
	bra.s	loc_009AEC	; $009AE2
	jsr	LevelResults_MoveElement(pc)	; $009AE4
	move.w	(TIME_BONUS_COUNTDOWN).w,d0	; $009AE8
loc_009AEC:
	jsr	LevResults_DisplayScore(pc)	; $009AEC
	jmp	(Draw_Sprite).l	; $009AF0
	cmpi.w	#$32,(SPECIAL_STAGE_RING_COUNT).w	; $009AF6
	bra.w	loc_009C64	; $009AFC
	bcs.w	loc_009C64	; $009B00
	jsr	LevelResults_MoveElement(pc)	; $009B04
	jmp	(Draw_Sprite).l	; $009B08
	rts	; $009B0E
	lea	(COLLECTED_EMERALDS_ARRAY).w,a1	; $009B10
	moveq	#$0,d0	; $009B14
	move.b	$7(a0),d0	; $009B16
	tst.b	$0(a1,d0.w)	; $009B1A
	beq.w	loc_009C64	; $009B1E
	btst	#$0,($FFFFFE05).w	; $009B22
	beq.s	loc_009B30	; $009B28
	jmp	(Draw_Sprite).l	; $009B2A
loc_009B30:
	rts	; $009B30
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009B32
	beq.w	loc_009C64	; $009B36
	bra.s	loc_009AD0	; $009B3A
loc_009B3C:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009B3C
	bne.w	loc_009C64	; $009B40
	jsr	sub_009C6A(pc)	; $009B44
	add.w	d0,$10(a0)	; $009B48
	add.w	d0,$46(a0)	; $009B4C
	add.b	d1,$22(a0)	; $009B50
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009B54
	bcs.s	loc_009B68	; $009B5A
	subi.w	#$10,$10(a0)	; $009B5C
	subi.w	#$10,$46(a0)	; $009B62
loc_009B68:
	lea	(loc_009AD0).l,a1	; $009B68
	move.l	a1,(a0)	; $009B6E
	jmp	(a1)	; $009B70
loc_009B72:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009B72
	bne.w	loc_009C64	; $009B76
	jsr	sub_009C6A(pc)	; $009B7A
	sub.w	d0,$10(a0)	; $009B7E
	sub.w	d0,$46(a0)	; $009B82
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009B86
	bcs.s	loc_009B9A	; $009B8C
	subi.w	#$10,$10(a0)	; $009B8E
	subi.w	#$10,$46(a0)	; $009B94
loc_009B9A:
	lea	(loc_009AD0).l,a1	; $009B9A
loc_009BA0:
	move.l	a1,(a0)	; $009BA0
	jmp	(a1)	; $009BA2
loc_009BA4:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009BA4
	bne.w	loc_009C64	; $009BA8
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009BAC
	bcs.s	loc_009BBC	; $009BB2
	subq.w	#8,$10(a0)	; $009BB4
	subq.w	#8,$46(a0)	; $009BB8
loc_009BBC:
	lea	(loc_009AD0).l,a1	; $009BBC
	move.l	a1,(a0)	; $009BC2
	jmp	(a1)	; $009BC4
loc_009BC6:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009BC6
	bne.w	loc_009C64	; $009BCA
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009BCE
	bcs.w	loc_009C64	; $009BD4
	jsr	sub_009C6A(pc)	; $009BD8
	sub.w	d0,$10(a0)	; $009BDC
	sub.w	d0,$46(a0)	; $009BE0
	lea	(loc_009AD0).l,a1	; $009BE4
	move.l	a1,(a0)	; $009BEA
	jmp	(a1)	; $009BEC
loc_009BEE:
	tst.w	(SPECIAL_STAGE_SPHERES_LEFT).w	; $009BEE
	bne.w	loc_009C64	; $009BF2
	cmpi.b	#$7,(SUPER_EMERALD_COUNT).w	; $009BF6
	bcs.s	loc_009C64	; $009BFC
	bra.w	loc_009AD0	; $009BFE
loc_009C02:
	move.l	#$9C92,$C(a0)	; $009C02
	move.w	#$17C,$10(a0)	; $009C0A
	move.w	#$14C,$14(a0)	; $009C10
	move.w	(PLAYER_MODE).w,d0	; $009C16
	subq.w	#1,d0	; $009C1A
	bcc.s	loc_009C20	; $009C1C
	moveq	#$0,d0	; $009C1E
loc_009C20:
	addi.w	#$29,d0	; $009C20
	move.b	d0,$22(a0)	; $009C24
	btst	#$3,($FFFFFE05).w	; $009C28
	beq.s	locret_009C36	; $009C2E
	jmp	(Draw_Sprite).l	; $009C30
locret_009C36:
	rts	; $009C36
loc_009C38:
	tst.w	$2E(a0)	; $009C38
	beq.s	loc_009C44	; $009C3C
	subq.w	#1,$2E(a0)	; $009C3E
	bra.s	loc_009C5E	; $009C42
loc_009C44:
	tst.b	$4(a0)	; $009C44
	bmi.s	loc_009C58	; $009C48
	movea.w	$48(a0),a1	; $009C4A
	subq.w	#1,$30(a1)	; $009C4E
	jmp	(Delete_Current_Sprite).l	; $009C52
loc_009C58:
	addi.w	#$20,$10(a0)	; $009C58
loc_009C5E:
	jmp	(Draw_Sprite).l	; $009C5E
loc_009C64:
	jmp	(Delete_Current_Sprite).l	; $009C64
sub_009C6A:
	moveq	#$0,d0	; $009C6A
	moveq	#$0,d1	; $009C6C
	cmpi.w	#$1,(PLAYER_MODE).w	; $009C6E
	bls.s	locret_009C90	; $009C74
	moveq	#-$18,d0	; $009C76
	moveq	#$3,d1	; $009C78
	cmpi.w	#$3,(PLAYER_MODE).w	; $009C7A
	beq.s	locret_009C90	; $009C80
	moveq	#$0,d0	; $009C82
	moveq	#$1,d1	; $009C84
	tst.b	($FFFFFFF8).w	; $009C86
	bpl.s	locret_009C90	; $009C8A
	moveq	#$4,d0	; $009C8C
	moveq	#$2,d1	; $009C8E
locret_009C90:
	rts	; $009C90
Map_GameOver:
	dc.b $00,$58,$00,$5A,$00,$62,$00,$6A,$00,$72,$00,$7A,$00,$82,$00,$8A	; $009C92 data
	dc.b $00,$92,$00,$9A,$00,$A2,$00,$AA,$00,$BE,$00,$D2,$00,$DA,$00,$E2	; $009CA2 data
	dc.b $00,$F0,$01,$16,$01,$2A,$01,$3E,$01,$5E,$01,$72,$01,$80,$01,$9A	; $009CB2 data
	dc.b $01,$BA,$01,$D4,$01,$E8,$01,$FC,$02,$04,$02,$0C,$02,$14,$02,$1C	; $009CC2 data
	dc.b $02,$24,$02,$2C,$02,$34,$02,$66,$02,$80,$02,$BE,$02,$CC,$02,$D4	; $009CD2 data
	dc.b $02,$FA,$03,$08,$03,$10,$03,$18	; $009CE2 data
word_009CEA:
	dc.b $00,$00	; $009CEA data
word_009CEC:
	dc.b $00,$01,$00,$01,$A5,$20,$00,$00	; $009CEC data
word_009CF4:
	dc.b $00,$01,$00,$01,$A5,$22,$00,$00	; $009CF4 data
word_009CFC:
	dc.b $00,$01,$00,$01,$A5,$24,$00,$00	; $009CFC data
word_009D04:
	dc.b $00,$01,$00,$01,$A5,$26,$00,$00	; $009D04 data
word_009D0C:
	dc.b $00,$01,$00,$01,$A5,$28,$00,$00	; $009D0C data
word_009D14:
	dc.b $00,$01,$00,$01,$A5,$2A,$00,$00	; $009D14 data
word_009D1C:
	dc.b $00,$01,$00,$01,$A5,$2C,$00,$00	; $009D1C data
word_009D24:
	dc.b $00,$01,$00,$01,$A5,$2E,$00,$00	; $009D24 data
word_009D2C:
	dc.b $00,$01,$00,$01,$A5,$30,$00,$00	; $009D2C data
word_009D34:
	dc.b $00,$01,$00,$01,$A5,$32,$00,$00	; $009D34 data
word_009D3C:
	dc.b $00,$03,$00,$01,$A5,$44,$00,$00,$00,$0D,$A5,$42,$00,$08,$F6,$06	; $009D3C data
	dc.b $85,$34,$00,$24	; $009D4C data
word_009D50:
	dc.b $00,$03,$00,$0D,$A5,$3A,$00,$00,$00,$01,$A6,$CA,$00,$20,$F6,$06	; $009D50 data
	dc.b $85,$34,$00,$24	; $009D60 data
word_009D64:
	dc.b $00,$01,$00,$0D,$A6,$D2,$00,$00	; $009D64 data
word_009D6C:
	dc.b $00,$01,$00,$0D,$A6,$DA,$00,$00	; $009D6C data
word_009D74:
	dc.b $00,$02,$10,$09,$85,$4A,$00,$00,$00,$0F,$85,$70,$00,$11	; $009D74 data
word_009D82:
	dc.b $00,$06,$00,$05,$85,$60,$00,$00,$00,$05,$85,$54,$00,$10,$00,$05	; $009D82 data
	dc.b $85,$5C,$00,$20,$00,$05,$85,$58,$00,$30,$00,$05,$85,$64,$00,$40	; $009D92 data
	dc.b $00,$0D,$85,$50,$00,$50	; $009DA2 data
word_009DA8:
	dc.b $00,$03,$00,$05,$85,$50,$00,$00,$00,$05,$85,$58,$00,$10,$00,$05	; $009DA8 data
	dc.b $85,$60,$00,$1E	; $009DB8 data
word_009DBC:
	dc.b $00,$03,$00,$0D,$85,$80,$00,$00,$00,$0D,$85,$88,$00,$20,$00,$05	; $009DBC data
	dc.b $85,$90,$00,$40	; $009DCC data
word_009DD0:
	dc.b $00,$05,$00,$05,$60,$05,$FF,$D8,$00,$05,$60,$1F,$FF,$E8,$00,$05	; $009DD0 data
	dc.b $60,$1F,$FF,$F8,$00,$05,$60,$17,$00,$08,$00,$05,$60,$37,$00,$18	; $009DE0 data
word_009DF0:
	dc.b $00,$03,$00,$0D,$85,$80,$00,$06,$00,$0D,$85,$88,$00,$26,$00,$01	; $009DF0 data
	dc.b $85,$90,$00,$46	; $009E00 data
word_009E04:
	dc.b $00,$02,$00,$0D,$85,$80,$00,$01,$00,$0D,$85,$88,$00,$21	; $009E04 data
word_009E12:
	dc.b $00,$04,$00,$0D,$85,$80,$00,$04,$00,$0D,$85,$88,$00,$24,$00,$0D	; $009E12 data
	dc.b $85,$90,$00,$44,$00,$09,$85,$98,$00,$64	; $009E22 data
word_009E2C:
	dc.b $00,$05,$00,$0D,$66,$CA,$FF,$A0,$00,$01,$66,$E2,$FF,$C0,$00,$09	; $009E2C data
	dc.b $26,$E4,$00,$28,$00,$0D,$26,$EA,$00,$40,$F6,$06,$05,$34,$FF,$C4	; $009E3C data
word_009E4C:
	dc.b $00,$04,$00,$0D,$66,$D2,$00,$00,$00,$0D,$65,$3A,$00,$28,$00,$01	; $009E4C data
	dc.b $66,$CA,$00,$48,$F6,$06,$05,$34,$00,$4C	; $009E5C data
word_009E66:
	dc.b $00,$03,$00,$0D,$60,$59,$00,$00,$00,$09,$60,$61,$00,$20,$F6,$06	; $009E66 data
	dc.b $05,$34,$00,$34	; $009E76 data
word_009E7A:
	dc.b $00,$03,$00,$0D,$60,$67,$00,$00,$00,$0D,$60,$6F,$00,$20,$F6,$06	; $009E7A data
	dc.b $05,$34,$00,$3C	; $009E8A data
word_009E8E:
	dc.b $00,$01,$F8,$05,$40,$49,$FF,$F8	; $009E8E data
word_009E96:
	dc.b $00,$01,$F8,$05,$40,$45,$FF,$F8	; $009E96 data
word_009E9E:
	dc.b $00,$01,$F8,$05,$40,$4D,$FF,$F8	; $009E9E data
word_009EA6:
	dc.b $00,$01,$F8,$05,$20,$45,$FF,$F8	; $009EA6 data
word_009EAE:
	dc.b $00,$01,$F8,$05,$00,$55,$FF,$F8	; $009EAE data
word_009EB6:
	dc.b $00,$01,$F8,$05,$00,$51,$FF,$F8	; $009EB6 data
word_009EBE:
	dc.b $00,$01,$F8,$05,$20,$49,$FF,$F8	; $009EBE data
word_009EC6:
	dc.b $00,$08,$00,$05,$60,$11,$FF,$BC,$00,$05,$60,$01,$FF,$CC,$00,$05	; $009EC6 data
	dc.b $60,$1B,$FF,$DC,$00,$05,$60,$0D,$FF,$EC,$00,$05,$60,$1F,$00,$04	; $009ED6 data
	dc.b $00,$05,$60,$2F,$00,$14,$00,$05,$60,$0D,$00,$24,$00,$05,$60,$23	; $009EE6 data
	dc.b $00,$34,$00,$04,$00,$05,$60,$15,$00,$00,$00,$05,$60,$2B,$00,$10	; $009EF6 data
	dc.b $00,$05,$60,$3B,$00,$20,$00,$05,$60,$01,$00,$38,$00,$0A,$00,$05	; $009F06 data
	dc.b $60,$33,$FF,$AC,$00,$05,$60,$1F,$FF,$BC,$00,$05,$60,$2B,$FF,$CC	; $009F16 data
	dc.b $00,$05,$60,$1B,$FF,$E4,$00,$05,$60,$01,$FF,$F4,$00,$05,$60,$09	; $009F26 data
	dc.b $00,$04,$00,$05,$60,$0D,$00,$14,$00,$01,$60,$15,$00,$2C,$00,$05	; $009F36 data
	dc.b $60,$27,$00,$34,$00,$05,$60,$37,$00,$44	; $009F46 data
word_009F50:
	dc.b $00,$02,$00,$05,$60,$1F,$00,$48,$00,$05,$60,$1F,$00,$58	; $009F50 data
word_009F5E:
	dc.b $00,$01,$00,$05,$60,$37,$00,$64	; $009F5E data
word_009F66:
	dc.b $00,$06,$00,$05,$60,$27,$FF,$A0,$00,$05,$60,$2B,$FF,$B0,$00,$09	; $009F66 data
	dc.b $60,$3F,$FF,$C0,$00,$05,$60,$09,$00,$30,$00,$05,$60,$01,$00,$40	; $009F76 data
	dc.b $00,$05,$60,$27,$00,$50	; $009F86 data
word_009F8C:
	dc.b $00,$02,$00,$05,$60,$05,$00,$00,$00,$05,$60,$11,$00,$10	; $009F8C data
word_009F9A:
	dc.b $00,$01,$E8,$0A,$00,$77,$FF,$F4	; $009F9A data
word_009FA2:
	dc.b $00,$01,$E8,$0A,$00,$80,$FF,$F4	; $009FA2 data
word_009FAA:
	dc.b $00,$01,$E8,$0A,$00,$89,$FF,$F4	; $009FAA data
ArtNem_RingHUDText:
	binclude "General/Sprites/Ring/RingHUDText.bin"	; whole_file_exact_match

 if * <> $A1EE
  fatal "Section size changed: General/Special Stage/Results.asm"
 endif
