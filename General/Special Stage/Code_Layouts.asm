; ROM $004810-$0095EA (end exclusive)
 if * <> $4810
  fatal "Section start moved: General/Special Stage/Code_Layouts.asm"
 endif

SpecialStage:
	moveq	#-$1E,d0	; $004810
	bsr.w	Play_Music	; $004812
	bsr.w	Clear_Nem_Queue	; $004816
	bsr.w	Pal_FadeToWhite	; $00481A
	move.w	#$2700,sr	; $00481E
	lea	($C00004).l,a6	; $004822
	move.w	#$8004,(a6)	; $004828
	move.w	#$8230,(a6)	; $00482C
	move.w	#$8407,(a6)	; $004830
	move.w	#$9001,(a6)	; $004834
	move.w	#$9200,(a6)	; $004838
	move.w	#$8B00,(a6)	; $00483C
	move.w	#$8720,(a6)	; $004840
	clr.b	(WATER_FULL_SCREEN_FLAG).w	; $004844
	move.w	#$8C81,(a6)	; $004848
	bsr.w	Clear_DisplayData	; $00484C
	lea	(SPRITE_TABLE_INPUT).w,a1	; $004850
	moveq	#$0,d0	; $004854
	move.w	#$FF,d1	; $004856
loc_00485A:
	move.l	d0,(a1)+	; $00485A
	dbf	d1,loc_00485A	; $00485C
	lea	(PLAYER_1).w,a1	; $004860
	moveq	#$0,d0	; $004864
	move.w	#$7FF,d1	; $004866
loc_00486A:
	move.l	d0,(a1)+	; $00486A
	dbf	d1,loc_00486A	; $00486C
	lea	(POS_TABLE_P2).w,a1	; $004870
	moveq	#$0,d0	; $004874
	move.w	#$3F,d1	; $004876
loc_00487A:
	move.l	d0,(a1)+	; $00487A
	dbf	d1,loc_00487A	; $00487C
	jsr	(Init_SpriteTable).l	; $004880
	clr.w	(DMA_QUEUE).w	; $004886
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $00488A
	lea	(Pal_SStage_Main).l,a1	; $004892
	lea	(TARGET_PALETTE).w,a2	; $004898
	move.w	#$3F,d0	; $00489C
loc_0048A0:
	move.w	(a1)+,(a2)+	; $0048A0
	dbf	d0,loc_0048A0	; $0048A2
	move.l	#$40000000,($C00004).l	; $0048A6
	lea	(ArtNem_SStageLayout).l,a0	; $0048B0
	bsr.w	Nem_Decomp	; $0048B6
	lea	(MapUnc_SStageLayout).l,a1	; $0048BA
	move.l	#$40000003,d0	; $0048C0
	moveq	#$27,d1	; $0048C6
	moveq	#$1B,d2	; $0048C8
	jsr	(Plane_Map_To_VRAM).l	; $0048CA
	move.l	#$50000003,($C00004).l	; $0048D0
	lea	(ArtNem_SStageSphere).l,a0	; $0048DA
	bsr.w	Nem_Decomp	; $0048E0
	move.l	#$74E00002,($C00004).l	; $0048E4
	lea	(ArtNem_SStageRing).l,a0	; $0048EE
	bsr.w	Nem_Decomp	; $0048F4
	move.l	#$73600002,($C00004).l	; $0048F8
	lea	(ArtNem_SStageBG).l,a0	; $004902
	bsr.w	Nem_Decomp	; $004908
	move.l	#$6BE00002,($C00004).l	; $00490C
	lea	(ArtNem_GetBlueSpheres).l,a0	; $004916
	bsr.w	Nem_Decomp	; $00491C
	move.l	#$5F000003,($C00004).l	; $004920
	lea	(ArtNem_GBSArrow).l,a0	; $00492A
	bsr.w	Nem_Decomp	; $004930
	move.l	#$70200003,($C00004).l	; $004934
	lea	(ArtNem_SStageDigits).l,a0	; $00493E
	bsr.w	Nem_Decomp	; $004944
	lea	(ArtNem_SStageDigits).l,a0	; $004948
	lea	($FFFFE020).w,a4	; $00494E
	bsr.w	Nem_Decomp_To_RAM	; $004952
	move.l	#$71200002,($C00004).l	; $004956
	lea	(ArtNem_SStageIcons).l,a0	; $004960
	bsr.w	Nem_Decomp	; $004966
	move.l	#$74000003,($C00004).l	; $00496A
	lea	(ArtNem_SphereTest).l,a0	; $004974
	bsr.w	Nem_Decomp	; $00497A
	lea	(MapUnc_SSNum000).l,a1	; $00497E
	move.l	#$40840003,d0	; $004984
	moveq	#$7,d1	; $00498A
	moveq	#$2,d2	; $00498C
	jsr	(Plane_Map_To_VRAM).l	; $00498E
	lea	(MapUnc_SSNum000).l,a1	; $004994
	move.l	#$40BC0003,d0	; $00499A
	moveq	#$7,d1	; $0049A0
	moveq	#$2,d2	; $0049A2
	jsr	(Plane_Map_To_VRAM).l	; $0049A4
	lea	(CHUNK_TABLE).l,a1	; $0049AA
	lea	(MapEni_SStageBG).l,a0	; $0049B0
	move.w	#$459B,d0	; $0049B6
	bsr.w	Eni_Decomp	; $0049BA
	lea	(CHUNK_TABLE).l,a1	; $0049BE
	move.l	#$60000003,d0	; $0049C4
	moveq	#$3F,d1	; $0049CA
	moveq	#$1F,d2	; $0049CC
	jsr	(Plane_Map_To_VRAM).l	; $0049CE
	lea	(Demo_SStage_LayoutPointers).l,a2	; $0049D4
	tst.b	($FFFFFFD2).w	; $0049DA
	beq.s	loc_0049EC	; $0049DE
	move.w	(SOUND_TEST_SOUND).w,d0	; $0049E0
	btst	#$6,(CTRL_1_HELD).w	; $0049E4
	bne.s	loc_004A10	; $0049EA
loc_0049EC:
	moveq	#$0,d0	; $0049EC
	move.b	(CURRENT_SPECIAL_STAGE).w,d0	; $0049EE
	cmpi.w	#$7,(CHAOS_EMERALD_COUNT).w	; $0049F2
	bcc.s	loc_004A10	; $0049F8
	lea	(COLLECTED_EMERALDS_ARRAY).w,a1	; $0049FA
loc_0049FE:
	tst.b	$0(a1,d0.w)	; $0049FE
	beq.s	loc_004A10	; $004A02
	addq.w	#1,d0	; $004A04
	cmpi.w	#$7,d0	; $004A06
	bcs.s	loc_0049FE	; $004A0A
	moveq	#$0,d0	; $004A0C
	bra.s	loc_0049FE	; $004A0E
loc_004A10:
	andi.w	#$7,d0	; $004A10
	move.b	d0,(CURRENT_SPECIAL_STAGE).w	; $004A14
	move.w	d0,d1	; $004A18
	lsl.w	#2,d0	; $004A1A
	movea.l	$0(a2,d0.w),a2	; $004A1C
	lea	(LEVEL_LAYOUT_HEADER).w,a3	; $004A20
	move.w	#$FF,d0	; $004A24
loc_004A28:
	move.l	(a2)+,(a3)+	; $004A28
	dbf	d0,loc_004A28	; $004A2A
	move.w	(a2)+,(SPECIAL_STAGE_ANGLE).w	; $004A2E
	move.w	(a2)+,(SPECIAL_STAGE_X_POS).w	; $004A32
	move.w	(a2)+,(SPECIAL_STAGE_Y_POS).w	; $004A36
	move.w	(a2)+,(SPECIAL_STAGE_RINGS_LEFT).w	; $004A3A
	lsl.w	#4,d1	; $004A3E
	lea	(SS_Pal_Map_Ptrs).l,a1	; $004A40
	lea	(TARGET_PALETTE).w,a2	; $004A46
	movea.l	$4(a1,d1.w),a1	; $004A4A
	move.l	a1,(SPECIAL_STAGE_PALETTE_ADDR).w	; $004A4E
	move.l	(a1)+,$70(a2)	; $004A52
	move.l	(a1)+,$74(a2)	; $004A56
	move.l	(a1)+,$78(a2)	; $004A5A
	move.l	(a1)+,$7C(a2)	; $004A5E
	move.l	$10(a1),$50(a2)	; $004A62
	move.w	$14(a1),$54(a2)	; $004A68
	bsr.w	sub_006024	; $004A6E
	bsr.w	Load_SSSprite_Mappings	; $004A72
	clr.b	(LEVEL_STARTED_FLAG).w	; $004A76
	move.b	#$FF,(SPECIAL_STAGE_SPHERE_HUD_FLAG).w	; $004A7A
	move.b	#$80,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $004A80
	move.w	#$1000,(SPECIAL_STAGE_RATE).w	; $004A86
	move.w	#$708,(SPECIAL_STAGE_RATE_TIMER).w	; $004A8C
	move.w	#$0,(CAMERA_X_POS_COPY).w	; $004A92
	move.w	#$0,(CAMERA_Y_POS_COPY).w	; $004A98
	move.w	#$FFFF,(SCREEN_Y_WRAP_VALUE).w	; $004A9E
	move.l	#$5264,(PLAYER_1).w	; $004AA4
	move.l	#$56C8,($FFFFB128).w	; $004AAC
	tst.w	(PLAYER_OPTION).w	; $004AB4
	bne.s	loc_004ACA	; $004AB8
	move.l	#$5490,(PLAYER_2).w	; $004ABA
	move.l	#$572C,($FFFFB172).w	; $004AC2
loc_004ACA:
	move.l	#$50B8,(RESERVED_OBJECT_3).w	; $004ACA
	move.l	#$5100,(DYNAMIC_OBJECT_RAM).w	; $004AD2
	jsr	(Process_Sprites).l	; $004ADA
	bsr.w	Animate_SSRings	; $004AE0
	bsr.w	Touch_SSSprites	; $004AE4
	jsr	(Render_Sprites).l	; $004AE8
	jsr	Draw_SSSprites(pc)	; $004AEE
	bsr.w	sub_005EE2	; $004AF2
	move.b	#$1,(SPECIAL_STAGE_FADE_TIMER).w	; $004AF6
	move.b	#$1C,(V_INT_ROUTINE).w	; $004AFC
	bsr.w	Wait_VSync	; $004B02
	move.b	#$0,(SPECIAL_STAGE_FADE_TIMER).w	; $004B06
	move.w	#$8C89,($C00004).l	; $004B0C
	moveq	#$1C,d0	; $004B14
	bsr.w	Play_Music	; $004B16
	move.w	(VDP_REG_1_COMMAND).w,d0	; $004B1A
	ori.b	#$40,d0	; $004B1E
	move.w	d0,($C00004).l	; $004B22
	bsr.w	Pal_FadeFromWhite	; $004B28
loc_004B2C:
	bsr.w	Pause_Game	; $004B2C
	move.b	#$1C,(V_INT_ROUTINE).w	; $004B30
	jsr	(Process_Kos_Queue).l	; $004B36
	bsr.w	Wait_VSync	; $004B3C
	addq.w	#1,(LEVEL_FRAME_COUNTER).w	; $004B40
	jsr	(Process_Sprites).l	; $004B44
	bsr.w	Animate_SSRings	; $004B4A
	bsr.w	Touch_SSSprites	; $004B4E
	jsr	(Render_Sprites).l	; $004B52
	jsr	Draw_SSSprites(pc)	; $004B58
	bsr.w	sub_005EE2	; $004B5C
	bsr.w	sub_005D2A	; $004B60
	bsr.w	Process_Nem_Queue_Init	; $004B64
	jsr	(Process_Kos_Module_Queue).l	; $004B68
	cmpi.b	#$4,(GAME_MODE).w	; $004B6E
	beq.s	loc_004B2C	; $004B74
	tst.w	($FFFFFFF0).w	; $004B76
	beq.s	loc_004B82	; $004B7A
	move.b	#$0,(GAME_MODE).w	; $004B7C
loc_004B82:
	move.w	#$3C,(DEMO_TIMER).w	; $004B82
	move.w	#$3F,(PALETTE_FADE_INDEX).w	; $004B88
	clr.w	(PAL_FADE_DELAY).w	; $004B8E
loc_004B92:
	move.b	#$1C,(V_INT_ROUTINE).w	; $004B92
	bsr.w	Wait_VSync	; $004B98
	jsr	(Process_Sprites).l	; $004B9C
	bsr.w	Animate_SSRings	; $004BA2
	bsr.w	Touch_SSSprites	; $004BA6
	jsr	(Render_Sprites).l	; $004BAA
	jsr	Draw_SSSprites(pc)	; $004BB0
	bsr.w	sub_005EE2	; $004BB4
	bsr.w	sub_005D2A	; $004BB8
	bsr.w	Process_Nem_Queue_Init	; $004BBC
	jsr	(Process_Kos_Module_Queue).l	; $004BC0
	subq.w	#1,(PAL_FADE_DELAY).w	; $004BC6
	bpl.s	loc_004BD6	; $004BCA
	move.w	#$2,(PAL_FADE_DELAY).w	; $004BCC
	bsr.w	Pal_ToWhite	; $004BD2
loc_004BD6:
	tst.w	(DEMO_TIMER).w	; $004BD6
	bne.s	loc_004B92	; $004BDA
locret_004BDC:
	rts	; $004BDC
Rotate_SSPal:
	tst.b	(SPECIAL_STAGE_FADE_TIMER).w	; $004BDE
	bne.s	locret_004C22	; $004BE2
	lea	(SS_Pal_Map_Ptrs).l,a1	; $004BE4
	move.w	(SPECIAL_STAGE_ANIM_FRAME).w,d0	; $004BEA
	cmpi.w	#$10,d0	; $004BEE
	bcs.s	loc_004C02	; $004BF2
	tst.b	(SPECIAL_STAGE_TURNING).w	; $004BF4
	bpl.s	locret_004C22	; $004BF8
	move.b	(SPECIAL_STAGE_PALETTE_FRAME).w,d0	; $004BFA
	andi.w	#$F,d0	; $004BFE
loc_004C02:
	andi.w	#$E,d0	; $004C02
	neg.w	d0	; $004C06
	addi.w	#$10,d0	; $004C08
	movea.l	(SPECIAL_STAGE_PALETTE_ADDR).w,a1	; $004C0C
	lea	$0(a1,d0.w),a1	; $004C10
	lea	($FFFFFC70).w,a2	; $004C14
	move.w	#$7,d0	; $004C18
loc_004C1C:
	move.w	(a1)+,(a2)+	; $004C1C
	dbf	d0,loc_004C1C	; $004C1E
locret_004C22:
	rts	; $004C22
Update_SSMap:
	lea	($C00000).l,a6	; $004C24
	lea	(SS_Pal_Map_Ptrs).l,a1	; $004C2A
	move.w	(SPECIAL_STAGE_ANIM_FRAME).w,d0	; $004C30
	cmp.b	(SPECIAL_STAGE_PREV_ANIM_FRAME).w,d0	; $004C34
	beq.s	loc_004C80	; $004C38
	move.b	d0,(SPECIAL_STAGE_PREV_ANIM_FRAME).w	; $004C3A
	lsl.w	#3,d0	; $004C3E
	movea.l	$0(a1,d0.w),a3	; $004C40
	lea	$10E(a3),a1	; $004C44
	move.l	#$419E0003,($C00004).l	; $004C48
	moveq	#$9,d1	; $004C52
loc_004C54:
	move.w	(a1)+,(a6)	; $004C54
	dbf	d1,loc_004C54	; $004C56
	lea	$140(a3),a3	; $004C5A
	move.l	#$42000003,d0	; $004C5E
	moveq	#$27,d1	; $004C64
	moveq	#$17,d2	; $004C66
	move.l	#$800000,d4	; $004C68
loc_004C6E:
	move.l	d0,$4(a6)	; $004C6E
	move.w	d1,d3	; $004C72
loc_004C74:
	move.w	(a3)+,(a6)	; $004C74
	dbf	d3,loc_004C74	; $004C76
	add.l	d4,d0	; $004C7A
	dbf	d2,loc_004C6E	; $004C7C
loc_004C80:
	tst.b	(SPECIAL_STAGE_SPHERE_HUD_FLAG).w	; $004C80
	beq.s	loc_004C9A	; $004C84
	move.b	#$0,(SPECIAL_STAGE_SPHERE_HUD_FLAG).w	; $004C86
	move.l	#$40860003,d0	; $004C8C
	move.w	(SPECIAL_STAGE_SPHERES_LEFT).w,d1	; $004C92
	bsr.w	Draw_SSNum	; $004C96
loc_004C9A:
	tst.b	(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $004C9A
	bpl.s	locret_004CB4	; $004C9E
	bclr	#$7,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $004CA0
	move.l	#$40BE0003,d0	; $004CA6
	move.w	(SPECIAL_STAGE_RING_COUNT).w,d1	; $004CAC
	bsr.w	Draw_SSNum	; $004CB0
locret_004CB4:
	rts	; $004CB4
SS_Pal_Map_Ptrs:
	dc.b $00,$04,$44,$2C,$00,$00,$4D,$EE,$00,$04,$4C,$EC,$00,$00,$4D,$EE	; $004CB6 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$14,$00,$04,$4C,$EC,$00,$00,$4E,$14	; $004CC6 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$3A,$00,$04,$4C,$EC,$00,$00,$4E,$3A	; $004CD6 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$60,$00,$04,$4C,$EC,$00,$00,$4E,$60	; $004CE6 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$86,$00,$04,$4C,$EC,$00,$00,$4E,$86	; $004CF6 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$AC,$00,$04,$4C,$EC,$00,$00,$4E,$AC	; $004D06 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$D2,$00,$04,$4C,$EC,$00,$00,$4E,$D2	; $004D16 data
	dc.b $00,$04,$44,$2C,$00,$00,$4E,$F8,$00,$04,$4C,$EC,$00,$00,$4E,$F8	; $004D26 data
	dc.b $00,$04,$8A,$2C,$00,$00,$4D,$EE,$00,$04,$81,$6C,$00,$00,$4D,$EE	; $004D36 data
	dc.b $00,$04,$78,$AC,$00,$00,$4D,$EE,$00,$04,$6F,$EC,$00,$00,$4D,$EE	; $004D46 data
	dc.b $00,$04,$67,$2C,$00,$00,$4D,$EE,$00,$04,$5E,$6C,$00,$00,$4D,$EE	; $004D56 data
	dc.b $00,$04,$55,$AC,$00,$00,$4D,$EE	; $004D66 data
Pal_SStage_Main:
	binclude "General/Special Stage/Palettes/Main.bin"	; whole_file_exact_match
Pal_SStage_1:
	binclude "General/Special Stage/Palettes/3-1.bin"	; whole_file_exact_match
Pal_SStage_2:
	binclude "General/Special Stage/Palettes/3-2.bin"	; whole_file_exact_match
Pal_SStage_3:
	binclude "General/Special Stage/Palettes/3-3.bin"	; whole_file_exact_match
Pal_SStage_4:
	binclude "General/Special Stage/Palettes/3-4.bin"	; whole_file_exact_match
Pal_SStage_5:
	binclude "General/Special Stage/Palettes/3-5.bin"	; whole_file_exact_match
Pal_SStage_6:
	binclude "General/Special Stage/Palettes/3-6.bin"	; whole_file_exact_match
Pal_SStage_7:
	binclude "General/Special Stage/Palettes/3-7.bin"	; whole_file_exact_match
Pal_SStage_8:
	binclude "General/Special Stage/Palettes/3-8 S3.bin"	; whole_file_exact_match
Draw_SSNum:
	lea	(SSNum_Precision).l,a2	; $004F1E
	moveq	#$2,d6	; $004F24
	lea	MapUnc_SSNum(pc),a1	; $004F26
loc_004F2A:
	moveq	#$0,d2	; $004F2A
	move.w	(a2)+,d3	; $004F2C
loc_004F2E:
	sub.w	d3,d1	; $004F2E
	bcs.s	loc_004F36	; $004F30
	addq.w	#1,d2	; $004F32
	bra.s	loc_004F2E	; $004F34
loc_004F36:
	add.w	d3,d1	; $004F36
	move.l	d0,$4(a6)	; $004F38
	add.w	d2,d2	; $004F3C
	add.w	d2,d2	; $004F3E
	lea	$0(a1,d2.w),a3	; $004F40
	move.l	(a3),(a6)	; $004F44
	addi.l	#$800000,d0	; $004F46
	move.l	d0,$4(a6)	; $004F4C
	move.l	$28(a3),(a6)	; $004F50
	addi.l	#$800000,d0	; $004F54
	move.l	d0,$4(a6)	; $004F5A
	move.l	$50(a3),(a6)	; $004F5E
	subi.l	#$FC0000,d0	; $004F62
	dbf	d6,loc_004F2A	; $004F68
	rts	; $004F6C
SSNum_Precision:
	dc.b $00,$64,$00,$0A,$00,$01	; $004F6E data
MapUnc_SSNum:
	binclude "General/Special Stage/Uncompressed Map/HUD Numbers.bin"	; whole_file_exact_match
MapUnc_SSNum000:
	binclude "General/Special Stage/Uncompressed Map/HUD.bin"	; whole_file_exact_match
Create_New_Sprite2:
	movea.l	a0,a1	; $00501C
	move.w	#$CF82,d0	; $00501E
	sub.w	a0,d0	; $005022
	lsr.w	#6,d0	; $005024
	move.b	Find_First_Sprite_Table(pc,d0.w),d0	; $005026
	bmi.s	locret_005036	; $00502A
loc_00502C:
	lea	$4A(a1),a1	; $00502C
	tst.l	(a1)	; $005030
	dbeq	d0,loc_00502C	; $005032
locret_005036:
	rts	; $005036
Find_First_Sprite_Table:
	dc.b $FF,$00,$01,$02,$03,$04,$05,$05,$06,$07,$08,$09,$0A,$0B,$0B,$0C	; $005038 data
	dc.b $0D,$0E,$0F,$10,$11,$12,$12,$13,$14,$15,$16,$17,$18,$18,$19,$1A	; $005048 data
	dc.b $1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$23,$24,$25,$25,$26,$27,$28	; $005058 data
	dc.b $29,$2A,$2B,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$32,$33,$34,$35,$36	; $005068 data
	dc.b $37,$38,$38,$39,$3A,$3B,$3C,$3D,$3E,$3E,$3F,$40,$41,$42,$43,$44	; $005078 data
	dc.b $45,$45,$46,$47,$48,$49,$4A,$4B,$4B,$4C,$4D,$4E,$4F,$50,$51,$52	; $005088 data
	dc.b $52,$53,$54,$55,$56,$57,$58,$58,$59,$5A,$5B,$5C,$5D,$5E,$5E,$5F	; $005098 data
	dc.b $60,$61,$62,$63,$64,$65,$65,$66,$67,$68,$69,$6A,$6B,$6B,$6C,$6D	; $0050A8 data
Obj_SStage_7D70:
	move.b	#$80,$7(a0)	; $0050B8
	move.b	#$80,$6(a0)	; $0050BE
	move.w	#$0,$8(a0)	; $0050C4
	move.l	#$50F0,$C(a0)	; $0050CA
	move.w	#$C589,$A(a0)	; $0050D2
	move.w	#$120,$10(a0)	; $0050D8
	move.w	#$94,$14(a0)	; $0050DE
	move.l	#loc_0050EA,(a0)	; $0050E4
loc_0050EA:
	jmp	(Draw_Sprite).l	; $0050EA
	dc.b $00,$02,$00,$02,$F4,$0A,$00,$00,$FF,$A8,$F4,$0A,$00,$09,$00,$40	; $0050F0 data
Obj_SStage_7DB8:
	jsr	(Create_New_Sprite2).l	; $005100
	bne.w	loc_00511C	; $005106
	move.l	#loc_00511C,(a1)	; $00510A
	bset	#$0,$2A(a1)	; $005110
	move.b	#$1,$22(a1)	; $005116
loc_00511C:
	move.b	#$80,$7(a0)	; $00511C
	move.b	#$80,$6(a0)	; $005122
	move.w	#$0,$8(a0)	; $005128
	move.l	#$5218,$C(a0)	; $00512E
	move.w	#$A55F,$A(a0)	; $005136
	move.w	#$120,$10(a0)	; $00513C
	move.w	#$E8,$14(a0)	; $005142
	move.w	#$B4,$32(a0)	; $005148
	move.l	#loc_005154,(a0)	; $00514E
loc_005154:
	tst.w	$32(a0)	; $005154
	beq.s	loc_005164	; $005158
	subq.w	#1,$32(a0)	; $00515A
	jmp	(Draw_Sprite).l	; $00515E
loc_005164:
	cmpi.w	#$C0,$30(a0)	; $005164
	bcs.s	loc_005184	; $00516A
	move.l	#loc_0051A6,(a0)	; $00516C
	addq.b	#2,$22(a0)	; $005172
	tst.w	(SPECIAL_STAGE_VELOCITY).w	; $005176
	bne.s	loc_00518A	; $00517A
	move.b	#$1,(SPECIAL_STAGE_ADVANCING).w	; $00517C
	bra.s	loc_00518A	; $005182
loc_005184:
	addi.w	#$10,$30(a0)	; $005184
loc_00518A:
	move.w	$30(a0),d0	; $00518A
	btst	#$0,$2A(a0)	; $00518E
	bne.s	loc_005198	; $005194
	neg.w	d0	; $005196
loc_005198:
	addi.w	#$120,d0	; $005198
	move.w	d0,$10(a0)	; $00519C
	jmp	(Draw_Sprite).l	; $0051A0
loc_0051A6:
	tst.w	(SPECIAL_STAGE_RINGS_LEFT).w	; $0051A6
	beq.s	loc_0051AE	; $0051AA
	rts	; $0051AC
loc_0051AE:
	subi.w	#$10,$30(a0)	; $0051AE
	bne.s	loc_0051C2	; $0051B4
	move.l	#loc_0051DE,(a0)	; $0051B6
	move.w	#$B4,$32(a0)	; $0051BC
loc_0051C2:
	move.w	$30(a0),d0	; $0051C2
	btst	#$0,$2A(a0)	; $0051C6
	bne.s	loc_0051D0	; $0051CC
	neg.w	d0	; $0051CE
loc_0051D0:
	addi.w	#$120,d0	; $0051D0
	move.w	d0,$10(a0)	; $0051D4
	jmp	(Draw_Sprite).l	; $0051D8
loc_0051DE:
	tst.w	$32(a0)	; $0051DE
	beq.s	loc_0051EE	; $0051E2
	subq.w	#1,$32(a0)	; $0051E4
	jmp	(Draw_Sprite).l	; $0051E8
loc_0051EE:
	cmpi.w	#$C0,$30(a0)	; $0051EE
	bcc.s	loc_0051FC	; $0051F4
	addi.w	#$10,$30(a0)	; $0051F6
loc_0051FC:
	move.w	$30(a0),d0	; $0051FC
	btst	#$0,$2A(a0)	; $005200
	bne.s	loc_00520A	; $005206
	neg.w	d0	; $005208
loc_00520A:
	addi.w	#$120,d0	; $00520A
	move.w	d0,$10(a0)	; $00520E
	jmp	(Draw_Sprite).l	; $005212
Map_GetBlueSpheres:
	dc.b $00,$08,$00,$1C,$00,$30,$00,$3E	; $005218 data
word_005220:
	dc.b $00,$03,$F8,$05,$01,$99,$FF,$B0,$F8,$09,$00,$00,$FF,$C0,$F8,$0D	; $005220 data
	dc.b $00,$06,$FF,$E0	; $005230 data
word_005234:
	dc.b $00,$03,$F8,$0D,$00,$0E,$00,$08,$F8,$09,$00,$16,$00,$28,$F8,$05	; $005234 data
	dc.b $09,$99,$00,$40	; $005244 data
word_005248:
	dc.b $00,$02,$F8,$05,$01,$99,$FF,$D4,$F8,$0D,$00,$1C,$FF,$E4	; $005248 data
word_005256:
	dc.b $00,$02,$F8,$09,$00,$24,$00,$04,$F8,$05,$09,$99,$00,$1C	; $005256 data
Obj_SStage_7F1C:
	move.b	#$4,$4(a0)	; $005264
	move.b	#$10,$7(a0)	; $00526A
	move.b	#$10,$6(a0)	; $005270
	move.w	#$200,$8(a0)	; $005276
	move.l	#$41380,$C(a0)	; $00527C
	move.w	#$87D4,$A(a0)	; $005284
	cmpi.w	#$2,(PLAYER_OPTION).w	; $00528A
	bne.s	loc_0052B4	; $005290
	move.l	#$42406,$C(a0)	; $005292
	move.w	#$A7EB,$A(a0)	; $00529A
	jsr	(Create_New_Sprite2).l	; $0052A0
	bne.w	loc_0052B4	; $0052A6
	move.l	#Obj_SStage_82EE,(a1)	; $0052AA
	move.w	a0,$3E(a1)	; $0052B0
loc_0052B4:
	move.w	#$A0,$30(a0)	; $0052B4
	move.w	#$70,$32(a0)	; $0052BA
	move.w	#$0,$34(a0)	; $0052C0
	move.w	#$F800,$36(a0)	; $0052C6
	move.w	#$0,$38(a0)	; $0052CC
	bsr.w	sub_00574A	; $0052D2
	move.b	#$FF,$3A(a0)	; $0052D6
	move.l	#loc_0052E2,(a0)	; $0052DC
loc_0052E2:
	tst.w	(SPECIAL_STAGE_RATE_TIMER).w	; $0052E2
	beq.s	loc_005316	; $0052E6
	subq.w	#1,(SPECIAL_STAGE_RATE_TIMER).w	; $0052E8
	bne.s	loc_005316	; $0052EC
	move.w	#$708,(SPECIAL_STAGE_RATE_TIMER).w	; $0052EE
	cmpi.w	#$2000,(SPECIAL_STAGE_RATE).w	; $0052F4
	beq.s	loc_005316	; $0052FA
	addi.w	#$400,(SPECIAL_STAGE_RATE).w	; $0052FC
	move.b	(SPECIAL_STAGE_RATE).w,d0	; $005302
	subi.b	#$20,d0	; $005306
	neg.b	d0	; $00530A
	add.b	d0,d0	; $00530C
	addq.b	#8,d0	; $00530E
	jsr	(Change_Music_Tempo).l	; $005310
loc_005316:
	bsr.w	sub_0057BE	; $005316
	moveq	#$C,d0	; $00531A
	move.w	(SPECIAL_STAGE_VELOCITY).w,d1	; $00531C
	beq.s	loc_005340	; $005320
	asr.w	#5,d1	; $005322
	add.w	d1,$24(a0)	; $005324
	moveq	#$0,d0	; $005328
	move.b	$24(a0),d0	; $00532A
	bpl.s	loc_005336	; $00532E
	addi.b	#$C,d0	; $005330
	bra.s	loc_005340	; $005334
loc_005336:
	cmpi.b	#$C,d0	; $005336
	bcs.s	loc_005340	; $00533A
	subi.b	#$C,d0	; $00533C
loc_005340:
	move.b	d0,$24(a0)	; $005340
	lea	(byte_005466).l,a1	; $005344
	tst.b	(SPECIAL_STAGE_JUMPING).w	; $00534A
	bpl.s	loc_005364	; $00534E
	lea	(byte_005474).l,a1	; $005350
	move.w	(SPECIAL_STAGE_VELOCITY).w,d1	; $005356
	bne.s	loc_005364	; $00535A
	move.b	($FFFFFE05).w,d0	; $00535C
	andi.w	#$3,d0	; $005360
loc_005364:
	move.b	$0(a1,d0.w),$22(a0)	; $005364
	tst.b	(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $00536A
	bne.s	loc_005386	; $00536E
	move.w	(CTRL_1_HELD).w,d0	; $005370
	andi.w	#$70,d0	; $005374
	beq.s	loc_005386	; $005378
	tst.b	(SPECIAL_STAGE_JUMPING).w	; $00537A
	bmi.s	loc_005386	; $00537E
	move.b	#$1,(SPECIAL_STAGE_JUMPING).w	; $005380
loc_005386:
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $005386
	andi.b	#$3F,d0	; $00538A
	bne.w	loc_0053EA	; $00538E
	cmpi.b	#$1,(SPECIAL_STAGE_JUMPING).w	; $005392
	bne.s	loc_0053B6	; $005398
	move.l	#$FFF00000,$40(a0)	; $00539A
	move.b	#$80,(SPECIAL_STAGE_JUMPING).w	; $0053A2
	move.b	#$0,(SPECIAL_STAGE_TURNING).w	; $0053A8
	moveq	#$62,d0	; $0053AE
	jsr	(Play_SFX).l	; $0053B0
loc_0053B6:
	tst.b	(SPECIAL_STAGE_JUMPING).w	; $0053B6
	bpl.s	loc_0053EA	; $0053BA
	move.l	$3C(a0),d0	; $0053BC
	add.l	$40(a0),d0	; $0053C0
	bmi.s	loc_0053D0	; $0053C4
	moveq	#$0,d0	; $0053C6
	move.l	d0,$40(a0)	; $0053C8
	move.b	d0,(SPECIAL_STAGE_JUMPING).w	; $0053CC
loc_0053D0:
	move.w	(SPECIAL_STAGE_RATE).w,d1	; $0053D0
	ext.l	d1	; $0053D4
	lsl.l	#4,d1	; $0053D6
	add.l	d1,$40(a0)	; $0053D8
	move.l	d0,$3C(a0)	; $0053DC
	swap	d0	; $0053E0
	addi.w	#$F800,d0	; $0053E2
	move.w	d0,$36(a0)	; $0053E6
loc_0053EA:
	bsr.w	sub_00574A	; $0053EA
	bsr.w	sub_00577C	; $0053EE
	jsr	(Draw_Sprite).l	; $0053F2
	lea	(PLC_SStageSonic).l,a2	; $0053F8
	move.l	#$40000,d6	; $0053FE
	move.w	#$FA80,d4	; $005404
	cmpi.w	#$2,(PLAYER_OPTION).w	; $005408
	bne.s	loc_005420	; $00540E
	lea	(PLC_SStageTails).l,a2	; $005410
	move.l	#$414A6,d6	; $005416
	move.w	#$FD60,d4	; $00541C
loc_005420:
	moveq	#$0,d0	; $005420
	move.b	$22(a0),d0	; $005422
	cmp.b	$3A(a0),d0	; $005426
	beq.s	locret_005464	; $00542A
	move.b	d0,$3A(a0)	; $00542C
	add.w	d0,d0	; $005430
	adda.w	$0(a2,d0.w),a2	; $005432
	move.w	(a2)+,d5	; $005436
	subq.w	#1,d5	; $005438
	bmi.s	locret_005464	; $00543A
loc_00543C:
	moveq	#$0,d1	; $00543C
	move.w	(a2)+,d1	; $00543E
	move.w	d1,d3	; $005440
	lsr.w	#8,d3	; $005442
	andi.w	#$F0,d3	; $005444
	addi.w	#$10,d3	; $005448
	andi.w	#$FFF,d1	; $00544C
	lsl.l	#5,d1	; $005450
	add.l	d6,d1	; $005452
	move.w	d4,d2	; $005454
	add.w	d3,d4	; $005456
	add.w	d3,d4	; $005458
	jsr	(Add_To_DMA_Queue).l	; $00545A
	dbf	d5,loc_00543C	; $005460
locret_005464:
	rts	; $005464
byte_005466:
	dc.b $02,$06,$07,$08,$07,$06,$02,$03,$04,$05,$04,$03,$01,$00	; $005466 data
byte_005474:
	dc.b $09,$0B,$0A,$0B,$09,$0B,$0A,$0B,$09,$0B,$0A,$0B,$0B,$00	; $005474 data
byte_005482:
	dc.b $09,$0A,$0B,$09,$0A,$0B,$09,$0A,$0B,$09,$0A,$0B,$0B,$00	; $005482 data
Obj_SStage_8148:
	move.b	#$4,$4(a0)	; $005490
	move.b	#$10,$7(a0)	; $005496
	move.b	#$10,$6(a0)	; $00549C
	move.w	#$180,$8(a0)	; $0054A2
	move.l	#$42406,$C(a0)	; $0054A8
	move.w	#$A7EB,$A(a0)	; $0054B0
	move.w	#$A0,$30(a0)	; $0054B6
	move.w	#$70,$32(a0)	; $0054BC
	move.w	#$0,$34(a0)	; $0054C2
	move.w	#$F800,$36(a0)	; $0054C8
	move.w	#$FFE0,$38(a0)	; $0054CE
	move.b	#$FF,$3A(a0)	; $0054D4
	bsr.w	sub_005616	; $0054DA
	jsr	(Create_New_Sprite2).l	; $0054DE
	bne.w	loc_0054F2	; $0054E4
	move.l	#Obj_SStage_82EE,(a1)	; $0054E8
	move.w	a0,$3E(a1)	; $0054EE
loc_0054F2:
	move.l	#$54F8,(a0)	; $0054F2
	moveq	#$C,d0	; $0054F8
	move.w	(SPECIAL_STAGE_VELOCITY).w,d1	; $0054FA
	beq.s	loc_00551E	; $0054FE
	asr.w	#5,d1	; $005500
	add.w	d1,$24(a0)	; $005502
	moveq	#$0,d0	; $005506
	move.b	$24(a0),d0	; $005508
	bpl.s	loc_005514	; $00550C
	addi.b	#$C,d0	; $00550E
	bra.s	loc_00551E	; $005512
loc_005514:
	cmpi.b	#$C,d0	; $005514
	bcs.s	loc_00551E	; $005518
	subi.b	#$C,d0	; $00551A
loc_00551E:
	move.b	d0,$24(a0)	; $00551E
	lea	(byte_005466).l,a1	; $005522
	tst.b	(SPECIAL_STAGE_JUMPING_P2).w	; $005528
	beq.s	loc_005542	; $00552C
	lea	(byte_005482).l,a1	; $00552E
	move.w	(SPECIAL_STAGE_VELOCITY).w,d1	; $005534
	bne.s	loc_005542	; $005538
	move.b	($FFFFFE05).w,d0	; $00553A
	andi.w	#$3,d0	; $00553E
loc_005542:
	move.b	$0(a1,d0.w),$22(a0)	; $005542
	bsr.w	sub_0055BA	; $005548
	andi.w	#$70,d0	; $00554C
	beq.s	loc_00556E	; $005550
	tst.b	(SPECIAL_STAGE_JUMPING_P2).w	; $005552
	bne.s	loc_00556E	; $005556
	move.l	#$FFF00000,$40(a0)	; $005558
	move.b	#$1,(SPECIAL_STAGE_JUMPING_P2).w	; $005560
	moveq	#$62,d0	; $005566
	jsr	(Play_SFX).l	; $005568
loc_00556E:
	move.l	$3C(a0),d0	; $00556E
	add.l	$40(a0),d0	; $005572
	bmi.s	loc_005582	; $005576
	moveq	#$0,d0	; $005578
	move.l	d0,$40(a0)	; $00557A
	move.b	d0,(SPECIAL_STAGE_JUMPING_P2).w	; $00557E
loc_005582:
	move.w	(SPECIAL_STAGE_RATE).w,d1	; $005582
	ext.l	d1	; $005586
	lsl.l	#4,d1	; $005588
	add.l	d1,$40(a0)	; $00558A
	move.l	d0,$3C(a0)	; $00558E
	swap	d0	; $005592
	addi.w	#$F800,d0	; $005594
	move.w	d0,$36(a0)	; $005598
	bsr.w	sub_00577C	; $00559C
	jsr	(Draw_Sprite).l	; $0055A0
	lea	(PLC_SStageTails).l,a2	; $0055A6
	move.l	#$414A6,d6	; $0055AC
	move.w	#$FD60,d4	; $0055B2
	bra.w	loc_005420	; $0055B6
sub_0055BA:
	move.w	(POS_TABLE_INDEX).w,d0	; $0055BA
	lea	(POS_TABLE).w,a1	; $0055BE
	lea	$0(a1,d0.w),a1	; $0055C2
	move.w	(CTRL_1_HELD).w,(a1)	; $0055C6
	move.b	(SPECIAL_STAGE_JUMPING).w,$2(a1)	; $0055CA
	addq.b	#4,($FFFFEE27).w	; $0055D0
	move.b	(CTRL_2_HELD).w,d0	; $0055D4
	andi.b	#$7F,d0	; $0055D8
	beq.s	loc_0055E4	; $0055DC
	move.w	#$258,(TAILS_CPU_IDLE_TIMER).w	; $0055DE
loc_0055E4:
	tst.w	(TAILS_CPU_IDLE_TIMER).w	; $0055E4
	beq.s	loc_0055F4	; $0055E8
	subq.w	#1,(TAILS_CPU_IDLE_TIMER).w	; $0055EA
	move.w	(CTRL_2_HELD).w,d0	; $0055EE
	rts	; $0055F2
loc_0055F4:
	lea	(POS_TABLE).w,a1	; $0055F4
	move.w	#$8,d1	; $0055F8
	lsl.b	#2,d1	; $0055FC
	addq.b	#4,d1	; $0055FE
	move.w	(POS_TABLE_INDEX).w,d0	; $005600
	sub.b	d1,d0	; $005604
	move.b	$2(a1,d0.w),d1	; $005606
	moveq	#$0,d0	; $00560A
	tst.b	d1	; $00560C
	bpl.s	locret_005614	; $00560E
	move.w	#$70,d0	; $005610
locret_005614:
	rts	; $005614
sub_005616:
	lea	(POS_TABLE).w,a2	; $005616
	move.w	#$3F,d0	; $00561A
loc_00561E:
	move.l	#$0,(a2)+	; $00561E
	dbf	d0,loc_00561E	; $005624
	move.w	#$0,(POS_TABLE_INDEX).w	; $005628
	move.w	#$0,(TAILS_CPU_IDLE_TIMER).w	; $00562E
	rts	; $005634
Obj_SStage_82EE:
	move.b	#$4,$4(a0)	; $005636
	move.b	#$10,$7(a0)	; $00563C
	move.b	#$10,$6(a0)	; $005642
	move.w	#$100,$8(a0)	; $005648
	move.l	#$42C34,$C(a0)	; $00564E
	move.w	#$A7B0,$A(a0)	; $005656
	move.w	#$A0,$30(a0)	; $00565C
	move.w	#$70,$32(a0)	; $005662
	move.b	#$FF,$3A(a0)	; $005668
	move.b	#$1,$22(a0)	; $00566E
	move.l	#loc_00567A,(a0)	; $005674
loc_00567A:
	movea.w	$3E(a0),a1	; $00567A
	move.w	$10(a1),$10(a0)	; $00567E
	move.w	$14(a1),$14(a0)	; $005684
	move.w	#$2AAA,d0	; $00568A
	move.w	(SPECIAL_STAGE_VELOCITY).w,d1	; $00568E
	bmi.s	loc_005696	; $005692
	add.w	d1,d0	; $005694
loc_005696:
	add.w	d0,$24(a0)	; $005696
	bcc.s	loc_0056AE	; $00569A
	move.b	$22(a0),d0	; $00569C
	addq.b	#1,d0	; $0056A0
	cmpi.b	#$F,d0	; $0056A2
	bcs.s	loc_0056AA	; $0056A6
	moveq	#$1,d0	; $0056A8
loc_0056AA:
	move.b	d0,$22(a0)	; $0056AA
loc_0056AE:
	jsr	(Draw_Sprite).l	; $0056AE
	lea	(PLC_SStageTailstails).l,a2	; $0056B4
	move.l	#$42534,d6	; $0056BA
	move.w	#$F600,d4	; $0056C0
	bra.w	loc_005420	; $0056C4
Obj_SStage_8380:
	move.w	#$0,$34(a0)	; $0056C8
	move.w	#$F800,$36(a0)	; $0056CE
	move.w	#$0,$38(a0)	; $0056D4
loc_0056DA:
	move.b	#$4,$4(a0)	; $0056DA
	move.b	#$10,$7(a0)	; $0056E0
	move.b	#$10,$6(a0)	; $0056E6
	move.w	#$380,$8(a0)	; $0056EC
	move.l	#$5740,$C(a0)	; $0056F2
	move.w	#$E7A0,$A(a0)	; $0056FA
	move.w	#$A0,$30(a0)	; $005700
	move.w	#$70,$32(a0)	; $005706
	move.b	#$FF,$3A(a0)	; $00570C
	bsr.w	sub_00577C	; $005712
	move.l	#loc_00571E,(a0)	; $005716
	rts	; $00571C
loc_00571E:
	tst.b	(SPECIAL_STAGE_FADE_TIMER).w	; $00571E
	beq.s	loc_005726	; $005722
	rts	; $005724
loc_005726:
	jmp	(Draw_Sprite).l	; $005726
Obj_SStage_83E4:
	move.w	#$0,$34(a0)	; $00572C
	move.w	#$F800,$36(a0)	; $005732
	move.w	#$FFE0,$38(a0)	; $005738
	bra.s	loc_0056DA	; $00573E
Map_SStageShadow:
	dc.b $00,$02	; $005740 data
word_005742:
	dc.b $00,$01,$F4,$0F,$00,$00,$FF,$F0	; $005742 data
sub_00574A:
	move.w	(SSTAGE_SCALAR_INDEX_2).w,d0	; $00574A
	lea	(SSTAGE_SCALAR_RESULT_2).w,a1	; $00574E
	bsr.w	GetScalars2	; $005752
	move.w	(SSTAGE_SCALAR_INDEX_1).w,d0	; $005756
	lea	(SSTAGE_SCALAR_RESULT_1).w,a1	; $00575A
	bsr.w	GetScalars2	; $00575E
	move.w	(POS_TABLE_P2).w,d0	; $005762
	lea	(SSTAGE_SCALAR_RESULT_0).w,a1	; $005766
	bsr.w	GetScalars2	; $00576A
	move.w	#$E0,d0	; $00576E
	lea	(SSTAGE_SCALAR_RESULT_3).w,a1	; $005772
	bsr.w	GetScalars2	; $005776
	rts	; $00577A
sub_00577C:
	move.w	$34(a0),d1	; $00577C
	move.w	$36(a0),d2	; $005780
	move.w	$38(a0),d0	; $005784
	bsr.w	sub_00632C	; $005788
	bsr.w	sub_006302	; $00578C
	bsr.w	sub_0062D8	; $005790
	addi.w	#$100,d0	; $005794
	addi.w	#$980,d2	; $005798
	bsr.w	sub_006356	; $00579C
	ext.l	d1	; $0057A0
	lsl.l	#8,d1	; $0057A2
	divs.w	d0,d1	; $0057A4
	ext.l	d2	; $0057A6
	lsl.l	#8,d2	; $0057A8
	divs.w	d0,d2	; $0057AA
	add.w	$30(a0),d1	; $0057AC
	move.w	d1,$10(a0)	; $0057B0
	add.w	$32(a0),d2	; $0057B4
	move.w	d2,$14(a0)	; $0057B8
	rts	; $0057BC
sub_0057BE:
	tst.b	(SPECIAL_STAGE_FADE_TIMER).w	; $0057BE
	beq.s	loc_0057EC	; $0057C2
	cmpi.b	#$61,(SPECIAL_STAGE_FADE_TIMER).w	; $0057C4
	bcc.s	loc_0057D8	; $0057CA
	moveq	#$8,d1	; $0057CC
	add.b	d1,(SPECIAL_STAGE_ANGLE).w	; $0057CE
	addq.b	#1,(SPECIAL_STAGE_FADE_TIMER).w	; $0057D2
	rts	; $0057D6
loc_0057D8:
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $0057D8
	or.w	(SPECIAL_STAGE_Y_POS).w,d0	; $0057DC
	andi.w	#$E0,d0	; $0057E0
	beq.s	loc_0057EC	; $0057E4
	move.b	#$0,(SPECIAL_STAGE_FADE_TIMER).w	; $0057E6
loc_0057EC:
	move.w	(SPECIAL_STAGE_X_POS).w,d3	; $0057EC
	btst	#$6,(SPECIAL_STAGE_ANGLE).w	; $0057F0
	bne.s	loc_0057FC	; $0057F6
	move.w	(SPECIAL_STAGE_Y_POS).w,d3	; $0057F8
loc_0057FC:
	moveq	#$0,d2	; $0057FC
	move.b	(SPECIAL_STAGE_TURNING).w,d1	; $0057FE
	beq.s	loc_005838	; $005802
	andi.w	#$E0,d3	; $005804
	bne.s	loc_005838	; $005808
	tst.b	(SPECIAL_STAGE_JUMPING).w	; $00580A
	bmi.s	loc_005844	; $00580E
	add.b	d1,(SPECIAL_STAGE_ANGLE).w	; $005810
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $005814
	andi.b	#$3F,d0	; $005818
	bne.w	locret_005944	; $00581C
	move.b	#$0,(SPECIAL_STAGE_TURNING).w	; $005820
	move.b	#$0,(SPECIAL_STAGE_BUMPER_LOCK).w	; $005826
	tst.w	(SPECIAL_STAGE_VELOCITY).w	; $00582C
	beq.s	loc_005838	; $005830
	move.b	#$1,(SPECIAL_STAGE_TURN_LOCK).w	; $005832
loc_005838:
	andi.w	#$E0,d3	; $005838
	beq.s	loc_005844	; $00583C
	move.b	#$0,(SPECIAL_STAGE_TURN_LOCK).w	; $00583E
loc_005844:
	move.b	(CTRL_1_HELD).w,d1	; $005844
	move.w	(SPECIAL_STAGE_VELOCITY).w,d2	; $005848
	tst.b	(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $00584C
	bne.w	loc_00591C	; $005850
	tst.b	(SPECIAL_STAGE_BUMPER_LOCK).w	; $005854
	bne.s	loc_00587A	; $005858
	btst	#$0,d1	; $00585A
	beq.s	loc_005866	; $00585E
	move.b	#$1,(SPECIAL_STAGE_ADVANCING).w	; $005860
loc_005866:
	tst.b	(SPECIAL_STAGE_ADVANCING).w	; $005866
	beq.s	loc_00587A	; $00586A
	move.w	(SPECIAL_STAGE_RATE).w,d3	; $00586C
	addi.w	#$200,d2	; $005870
	cmp.w	d3,d2	; $005874
	blt.s	loc_00587A	; $005876
	move.w	d3,d2	; $005878
loc_00587A:
	tst.b	(SPECIAL_STAGE_TURN_LOCK).w	; $00587A
	bne.s	loc_005898	; $00587E
	btst	#$2,d1	; $005880
	beq.s	loc_00588C	; $005884
	move.b	#$4,(SPECIAL_STAGE_TURNING).w	; $005886
loc_00588C:
	btst	#$3,d1	; $00588C
	beq.s	loc_005898	; $005890
	move.b	#$FC,(SPECIAL_STAGE_TURNING).w	; $005892
loc_005898:
	move.w	d2,(SPECIAL_STAGE_VELOCITY).w	; $005898
	tst.b	(SPECIAL_STAGE_BUMPER_LOCK).w	; $00589C
	beq.s	loc_00591C	; $0058A0
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $0058A2
	btst	#$6,(SPECIAL_STAGE_ANGLE).w	; $0058A6
	bne.s	loc_0058B2	; $0058AC
	move.w	(SPECIAL_STAGE_Y_POS).w,d0	; $0058AE
loc_0058B2:
	andi.w	#$E0,d0	; $0058B2
	bne.s	loc_0058F6	; $0058B6
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $0058B8
	addi.w	#$80,d0	; $0058BC
	lsr.w	#8,d0	; $0058C0
	andi.w	#$1F,d0	; $0058C2
	move.w	(SPECIAL_STAGE_Y_POS).w,d1	; $0058C6
	addi.w	#$80,d1	; $0058CA
	lsr.w	#8,d1	; $0058CE
	andi.w	#$1F,d1	; $0058D0
	lsl.w	#5,d1	; $0058D4
	or.b	d0,d1	; $0058D6
	cmp.w	(SPECIAL_STAGE_INTERACT).w,d1	; $0058D8
	beq.s	loc_0058F6	; $0058DC
	move.b	#$0,(SPECIAL_STAGE_BUMPER_LOCK).w	; $0058DE
	move.w	(SPECIAL_STAGE_RATE).w,d2	; $0058E4
	tst.w	(SPECIAL_STAGE_VELOCITY).w	; $0058E8
	bmi.s	loc_0058F0	; $0058EC
	neg.w	d2	; $0058EE
loc_0058F0:
	move.w	d2,(SPECIAL_STAGE_VELOCITY).w	; $0058F0
	rts	; $0058F4
loc_0058F6:
	move.w	(SPECIAL_STAGE_VELOCITY).w,d2	; $0058F6
	bne.s	loc_00591A	; $0058FA
	move.b	#$0,(SPECIAL_STAGE_BUMPER_LOCK).w	; $0058FC
	move.b	#$1,(SPECIAL_STAGE_ADVANCING).w	; $005902
	move.w	(SPECIAL_STAGE_RATE).w,d2	; $005908
	tst.w	(SPECIAL_STAGE_VELOCITY).w	; $00590C
	bmi.s	loc_005914	; $005910
	neg.w	d2	; $005912
loc_005914:
	move.w	d2,(SPECIAL_STAGE_VELOCITY).w	; $005914
	bra.s	loc_00591C	; $005918
loc_00591A:
	neg.w	d2	; $00591A
loc_00591C:
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $00591C
	jsr	(GetSineCosine).l	; $005920
	muls.w	d2,d0	; $005926
	muls.w	d2,d1	; $005928
	swap	d0	; $00592A
	sub.w	d0,(SPECIAL_STAGE_X_POS).w	; $00592C
	swap	d1	; $005930
	sub.w	d1,(SPECIAL_STAGE_Y_POS).w	; $005932
	tst.b	(SPECIAL_STAGE_JUMPING).w	; $005936
	bmi.s	locret_005944	; $00593A
	tst.b	(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $00593C
	bne.s	locret_005944	; $005940
	bsr.s	sub_005946	; $005942
locret_005944:
	rts	; $005944
sub_005946:
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $005946
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $00594A
	addi.w	#$80,d0	; $00594E
	lsr.w	#8,d0	; $005952
	andi.w	#$1F,d0	; $005954
	move.w	(SPECIAL_STAGE_Y_POS).w,d1	; $005958
	addi.w	#$80,d1	; $00595C
	lsr.w	#8,d1	; $005960
	andi.w	#$1F,d1	; $005962
	lsl.w	#5,d1	; $005966
	or.b	d0,d1	; $005968
	lea	$0(a1,d1.w),a1	; $00596A
	move.b	(a1),d2	; $00596E
	beq.w	locret_005A76	; $005970
	cmpi.b	#$1,d2	; $005974
	bne.s	loc_0059B6	; $005978
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $00597A
	or.w	(SPECIAL_STAGE_Y_POS).w,d0	; $00597E
	andi.w	#$E0,d0	; $005982
	bne.s	locret_0059B4	; $005986
	tst.b	(SPECIAL_STAGE_FADE_TIMER).w	; $005988
	bne.s	locret_0059B4	; $00598C
	move.b	#$1,(SPECIAL_STAGE_FADE_TIMER).w	; $00598E
	move.b	#$8,(GAME_MODE).w	; $005994
	tst.b	(SPECIAL_BONUS_ENTRY_FLAG).w	; $00599A
	beq.s	loc_0059AC	; $00599E
	move.w	(SAVED2_ZONE_AND_ACT).w,(CURRENT_ZONE).w	; $0059A0
	ori.b	#$80,(LAST_STAR_POST_HIT).w	; $0059A6
loc_0059AC:
	moveq	#$6A,d0	; $0059AC
	jsr	(Play_SFX).l	; $0059AE
locret_0059B4:
	rts	; $0059B4
loc_0059B6:
	cmpi.b	#$2,d2	; $0059B6
	bne.s	loc_0059D4	; $0059BA
	bsr.w	Find_SStageCollisionResponseSlot	; $0059BC
	bne.s	loc_0059CA	; $0059C0
	move.b	#$2,(a2)	; $0059C2
	move.l	a1,$4(a2)	; $0059C6
loc_0059CA:
	moveq	#$65,d0	; $0059CA
	jsr	(Play_SFX).l	; $0059CC
	rts	; $0059D2
loc_0059D4:
	cmpi.b	#$3,d2	; $0059D4
	bne.s	loc_0059FA	; $0059D8
	tst.b	(SPECIAL_STAGE_BUMPER_LOCK).w	; $0059DA
	bne.s	loc_0059FA	; $0059DE
	move.w	d1,(SPECIAL_STAGE_INTERACT).w	; $0059E0
	move.b	#$1,(SPECIAL_STAGE_BUMPER_LOCK).w	; $0059E4
	move.b	#$0,(SPECIAL_STAGE_ADVANCING).w	; $0059EA
	moveq	#-$56,d0	; $0059F0
	jsr	(Play_SFX).l	; $0059F2
	rts	; $0059F8
loc_0059FA:
	cmpi.b	#$4,d2	; $0059FA
	bne.s	locret_005A76	; $0059FE
	bsr.w	Find_SStageCollisionResponseSlot	; $005A00
	bne.s	loc_005A0E	; $005A04
	move.b	#$1,(a2)	; $005A06
	move.l	a1,$4(a2)	; $005A0A
loc_005A0E:
	subq.w	#1,(SPECIAL_STAGE_RINGS_LEFT).w	; $005A0E
	bne.s	loc_005A1C	; $005A12
	moveq	#$68,d0	; $005A14
	jsr	(Play_Music).l	; $005A16
loc_005A1C:
	addi.w	#$1,(SPECIAL_STAGE_RING_COUNT).w	; $005A1C
	bset	#$7,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $005A22
	cmpi.w	#$32,(SPECIAL_STAGE_RING_COUNT).w	; $005A28
	bcs.s	loc_005A46	; $005A2E
	bset	#$0,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $005A30
	bne.s	loc_005A46	; $005A36
	addq.b	#1,(CONTINUE_COUNT).w	; $005A38
	move.w	#$FFAC,d0	; $005A3C
	jmp	(Play_Music).l	; $005A40
loc_005A46:
	moveq	#$33,d0	; $005A46
	cmpi.w	#$64,(SPECIAL_STAGE_RING_COUNT).w	; $005A48
	bcs.s	loc_005A6E	; $005A4E
	bset	#$1,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $005A50
	beq.s	loc_005A68	; $005A56
	cmpi.w	#$C8,(SPECIAL_STAGE_RING_COUNT).w	; $005A58
	bcs.s	loc_005A6E	; $005A5E
	bset	#$2,(SPECIAL_STAGE_EXTRA_LIFE_FLAGS).w	; $005A60
	bne.s	loc_005A6E	; $005A66
loc_005A68:
	addq.b	#1,(LIFE_COUNT).w	; $005A68
	moveq	#-$47,d0	; $005A6C
loc_005A6E:
	jsr	(Play_SFX).l	; $005A6E
	rts	; $005A74
locret_005A76:
	rts	; $005A76
word_005A78:
	dc.b $00,$18,$00,$06,$00,$01,$00,$1F,$FF,$FF,$00,$1F,$00,$00,$00,$00	; $005A78 data
	dc.b $00,$08,$00,$06,$FF,$FF,$00,$1F,$FF,$FF,$00,$1F,$00,$00,$00,$00	; $005A88 data
	dc.b $00,$08,$00,$1A,$FF,$FF,$00,$1F,$00,$01,$00,$1F,$00,$00,$00,$00	; $005A98 data
	dc.b $00,$18,$00,$1A,$00,$01,$00,$1F,$00,$01,$00,$1F,$00,$00,$00,$00	; $005AA8 data
Draw_SSSprites:
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $005AB8
	andi.w	#$C0,d0	; $005ABC
	lsr.w	#2,d0	; $005AC0
loc_005AC2:
	lea	word_005A78(pc,d0.w),a5	; $005AC2
	moveq	#$0,d1	; $005AC6
	move.b	(SPECIAL_STAGE_X_POS).w,d1	; $005AC8
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $005ACC
	addi.w	#$100,d0	; $005AD0
	move.w	(SPECIAL_STAGE_Y_POS).w,d2	; $005AD4
	andi.w	#$100,d2	; $005AD8
	add.w	d2,d0	; $005ADC
	btst	#$6,(SPECIAL_STAGE_ANGLE).w	; $005ADE
	bne.s	loc_005AF8	; $005AE4
	move.b	(SPECIAL_STAGE_Y_POS).w,d1	; $005AE6
	move.w	(SPECIAL_STAGE_Y_POS).w,d0	; $005AEA
	move.w	(SPECIAL_STAGE_X_POS).w,d2	; $005AEE
	andi.w	#$100,d2	; $005AF2
	add.w	d2,d0	; $005AF6
loc_005AF8:
	tst.b	(SPECIAL_STAGE_ANGLE).w	; $005AF8
	bmi.s	loc_005B0E	; $005AFC
	neg.w	d0	; $005AFE
	addi.w	#$1F,d0	; $005B00
	move.w	d0,d2	; $005B04
	andi.w	#$E0,d2	; $005B06
	beq.s	loc_005B0E	; $005B0A
	addq.b	#1,d1	; $005B0C
loc_005B0E:
	andi.w	#$1E0,d0	; $005B0E
	lsr.w	#5,d0	; $005B12
	move.w	d0,(SPECIAL_STAGE_ANIM_FRAME).w	; $005B14
	move.b	d0,(SPECIAL_STAGE_PALETTE_FRAME).w	; $005B18
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $005B1C
	andi.w	#$38,d0	; $005B20
	beq.s	loc_005B30	; $005B24
	lsr.w	#3,d0	; $005B26
	addi.w	#$F,d0	; $005B28
	move.w	d0,(SPECIAL_STAGE_ANIM_FRAME).w	; $005B2C
loc_005B30:
	lea	(Draw_SSSprite_Normal).l,a0	; $005B30
	tst.w	(SPECIAL_STAGE_CLEAR_TIMER).w	; $005B36
	beq.s	loc_005B42	; $005B3A
	lea	(Draw_SSSprite_FlyAway).l,a0	; $005B3C
loc_005B42:
	btst	#$6,(SPECIAL_STAGE_ANGLE).w	; $005B42
	bne.w	loc_005C04	; $005B48
	move.w	$2(a5),d5	; $005B4C
	add.w	d1,d5	; $005B50
	and.w	$A(a5),d5	; $005B52
	move.w	(SPECIAL_STAGE_ANIM_FRAME).w,d0	; $005B56
	add.w	d0,d0	; $005B5A
	add.w	d0,d0	; $005B5C
	lea	(SStage_PerspectiveMapPtrs).l,a1	; $005B5E
	movea.l	$0(a1,d0.w),a1	; $005B64
	lea	(LEVEL_LAYOUT_HEADER).w,a2	; $005B68
	lea	($FFFF8400).w,a4	; $005B6C
	lea	(SPRITE_TABLE_BUFFER).w,a6	; $005B70
	moveq	#$4F,d7	; $005B74
	moveq	#$0,d6	; $005B76
	move.b	(SPRITES_DRAWN).w,d6	; $005B78
	sub.b	d6,d7	; $005B7C
	lsl.w	#3,d6	; $005B7E
	adda.w	d6,a6	; $005B80
	moveq	#$F,d2	; $005B82
loc_005B84:
	move.w	(a5),d4	; $005B84
	moveq	#$0,d0	; $005B86
	move.b	(SPECIAL_STAGE_X_POS).w,d0	; $005B88
	add.w	d0,d4	; $005B8C
	and.w	$6(a5),d4	; $005B8E
	moveq	#$E,d3	; $005B92
loc_005B94:
	move.w	d5,d0	; $005B94
	lsl.w	#5,d0	; $005B96
	or.b	d4,d0	; $005B98
	move.b	$0(a2,d0.w),d0	; $005B9A
	beq.s	loc_005BE8	; $005B9E
	move.w	(a1),d1	; $005BA0
	andi.w	#$7C,d1	; $005BA2
	beq.s	loc_005BE8	; $005BA6
	lsr.w	#2,d1	; $005BA8
	subq.w	#6,d1	; $005BAA
	cmpi.w	#$10,d1	; $005BAC
	bcc.s	loc_005BE8	; $005BB0
	add.w	d1,d1	; $005BB2
	andi.w	#$FF,d0	; $005BB4
	lsl.w	#3,d0	; $005BB8
	movea.l	$0(a4,d0.w),a3	; $005BBA
	move.w	$4(a4,d0.w),d6	; $005BBE
	cmpi.w	#$54,(a1)	; $005BC2
	bcs.s	loc_005BCC	; $005BC6
	andi.w	#$7FFF,d6	; $005BC8
loc_005BCC:
	move.w	$6(a4,d0.w),d0	; $005BCC
	add.w	d0,d0	; $005BD0
	bcc.s	loc_005BD6	; $005BD2
	moveq	#$0,d1	; $005BD4
loc_005BD6:
	add.w	d0,d1	; $005BD6
	adda.w	$0(a3,d1.w),a3	; $005BD8
	move.w	(a3)+,d1	; $005BDC
	subq.w	#1,d1	; $005BDE
	bmi.s	loc_005BE8	; $005BE0
	jsr	(a0)	; $005BE2
	tst.w	d7	; $005BE4
	bmi.s	locret_005C02	; $005BE6
loc_005BE8:
	addq.w	#6,a1	; $005BE8
	add.w	$4(a5),d4	; $005BEA
	and.w	$6(a5),d4	; $005BEE
	dbf	d3,loc_005B94	; $005BF2
	add.w	$8(a5),d5	; $005BF6
	and.w	$A(a5),d5	; $005BFA
	dbf	d2,loc_005B84	; $005BFE
locret_005C02:
	rts	; $005C02
loc_005C04:
	move.w	$2(a5),d5	; $005C04
	add.w	d1,d5	; $005C08
	and.w	$A(a5),d5	; $005C0A
	move.w	(SPECIAL_STAGE_ANIM_FRAME).w,d0	; $005C0E
	add.w	d0,d0	; $005C12
	add.w	d0,d0	; $005C14
	lea	(SStage_PerspectiveMapPtrs).l,a1	; $005C16
	movea.l	$0(a1,d0.w),a1	; $005C1C
	lea	(LEVEL_LAYOUT_HEADER).w,a2	; $005C20
	lea	($FFFF8400).w,a4	; $005C24
	lea	(SPRITE_TABLE_BUFFER).w,a6	; $005C28
	moveq	#$4F,d7	; $005C2C
	moveq	#$0,d6	; $005C2E
	move.b	(SPRITES_DRAWN).w,d6	; $005C30
	sub.b	d6,d7	; $005C34
	lsl.w	#3,d6	; $005C36
	adda.w	d6,a6	; $005C38
	moveq	#$F,d2	; $005C3A
loc_005C3C:
	move.w	(a5),d4	; $005C3C
	moveq	#$0,d0	; $005C3E
	move.b	(SPECIAL_STAGE_Y_POS).w,d0	; $005C40
	add.w	d0,d4	; $005C44
	and.w	$6(a5),d4	; $005C46
	moveq	#$E,d3	; $005C4A
loc_005C4C:
	move.w	d4,d0	; $005C4C
	lsl.w	#5,d0	; $005C4E
	or.b	d5,d0	; $005C50
	move.b	$0(a2,d0.w),d0	; $005C52
	beq.s	loc_005CA0	; $005C56
	move.w	(a1),d1	; $005C58
	andi.w	#$7C,d1	; $005C5A
	beq.s	loc_005CA0	; $005C5E
	lsr.w	#2,d1	; $005C60
	subq.w	#6,d1	; $005C62
	cmpi.w	#$10,d1	; $005C64
	bcc.s	loc_005CA0	; $005C68
	add.w	d1,d1	; $005C6A
	andi.w	#$FF,d0	; $005C6C
	lsl.w	#3,d0	; $005C70
	movea.l	$0(a4,d0.w),a3	; $005C72
	move.w	$4(a4,d0.w),d6	; $005C76
	cmpi.w	#$54,(a1)	; $005C7A
	bcs.s	loc_005C84	; $005C7E
	andi.w	#$7FFF,d6	; $005C80
loc_005C84:
	move.w	$6(a4,d0.w),d0	; $005C84
	add.w	d0,d0	; $005C88
	bcc.s	loc_005C8E	; $005C8A
	moveq	#$0,d1	; $005C8C
loc_005C8E:
	add.w	d0,d1	; $005C8E
	adda.w	$0(a3,d1.w),a3	; $005C90
	move.w	(a3)+,d1	; $005C94
	subq.w	#1,d1	; $005C96
	bmi.s	loc_005CA0	; $005C98
	jsr	(a0)	; $005C9A
	tst.w	d7	; $005C9C
	bmi.s	locret_005CBA	; $005C9E
loc_005CA0:
	addq.w	#6,a1	; $005CA0
	add.w	$4(a5),d4	; $005CA2
	and.w	$6(a5),d4	; $005CA6
	dbf	d3,loc_005C4C	; $005CAA
	add.w	$8(a5),d5	; $005CAE
	and.w	$A(a5),d5	; $005CB2
	dbf	d2,loc_005C3C	; $005CB6
locret_005CBA:
	rts	; $005CBA
Draw_SSSprite_Normal:
	move.b	(a3)+,d0	; $005CBC
	ext.w	d0	; $005CBE
	add.w	$4(a1),d0	; $005CC0
	move.w	d0,(a6)+	; $005CC4
	move.b	(a3)+,(a6)+	; $005CC6
	addq.w	#1,a6	; $005CC8
	move.w	(a3)+,d0	; $005CCA
	add.w	d6,d0	; $005CCC
	move.w	d0,(a6)+	; $005CCE
	move.w	(a3)+,d0	; $005CD0
	add.w	$2(a1),d0	; $005CD2
	move.w	d0,(a6)+	; $005CD6
	subq.w	#1,d7	; $005CD8
	dbmi	d1,Draw_SSSprite_Normal	; $005CDA
	rts	; $005CDE
Draw_SSSprite_FlyAway:
	move.b	(a3)+,d0	; $005CE0
	ext.w	d0	; $005CE2
	add.w	$4(a1),d0	; $005CE4
	sub.w	(SPECIAL_STAGE_CLEAR_TIMER).w,d0	; $005CE8
	move.w	d0,(a6)+	; $005CEC
	move.b	(a3)+,(a6)+	; $005CEE
	addq.w	#1,a6	; $005CF0
	move.w	(a3)+,d0	; $005CF2
	add.w	d6,d0	; $005CF4
	move.w	d0,(a6)+	; $005CF6
	move.w	(a3)+,d0	; $005CF8
	add.w	$2(a1),d0	; $005CFA
	move.w	d1,-(a7)	; $005CFE
	subi.w	#$120,d0	; $005D00
	move.w	(SPECIAL_STAGE_CLEAR_TIMER).w,d1	; $005D04
	addi.w	#$100,d1	; $005D08
	muls.w	d1,d0	; $005D0C
	asr.l	#8,d0	; $005D0E
	addi.w	#$120,d0	; $005D10
	cmpi.w	#$1D0,d0	; $005D14
	bcs.s	loc_005D1E	; $005D18
	move.w	#$1,d0	; $005D1A
loc_005D1E:
	move.w	(a7)+,d1	; $005D1E
	move.w	d0,(a6)+	; $005D20
	subq.w	#1,d7	; $005D22
	dbmi	d1,Draw_SSSprite_FlyAway	; $005D24
	rts	; $005D28
sub_005D2A:
	move.b	(SPECIAL_STAGE_CLEAR_ROUTINE).w,d1	; $005D2A
	beq.w	locret_005EA0	; $005D2E
	subq.b	#1,d1	; $005D32
	bne.w	loc_005DFE	; $005D34
	cmpi.w	#$100,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D38
	bcc.s	loc_005D6E	; $005D3E
	addq.w	#2,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D40
	cmpi.w	#$2,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D44
	bne.s	loc_005D54	; $005D4A
	moveq	#$66,d0	; $005D4C
	jsr	(Play_Music).l	; $005D4E
loc_005D54:
	cmpi.w	#$40,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D54
	bcs.s	locret_005D6C	; $005D5A
	addq.w	#1,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D5C
	cmpi.w	#$80,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D60
	bcs.s	locret_005D6C	; $005D66
	addq.w	#1,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005D68
locret_005D6C:
	rts	; $005D6C
loc_005D6E:
	addq.b	#1,(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $005D6E
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $005D72
	move.w	#$FF,d0	; $005D76
loc_005D7A:
	move.l	#$0,(a1)+	; $005D7A
	dbf	d0,loc_005D7A	; $005D80
	move.b	(SPECIAL_STAGE_ANGLE).w,d0	; $005D84
	jsr	(GetSineCosine).l	; $005D88
	move.w	(SPECIAL_STAGE_X_POS).w,d2	; $005D8E
	move.w	(SPECIAL_STAGE_Y_POS).w,d3	; $005D92
	asl.w	#3,d0	; $005D96
	asl.w	#3,d1	; $005D98
	sub.w	d0,d2	; $005D9A
	sub.w	d1,d3	; $005D9C
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $005D9E
	move.w	d2,d0	; $005DA2
	addi.w	#$80,d0	; $005DA4
	lsr.w	#8,d0	; $005DA8
	andi.w	#$1F,d0	; $005DAA
	move.w	d3,d1	; $005DAE
	addi.w	#$80,d1	; $005DB0
	lsr.w	#8,d1	; $005DB4
	andi.w	#$1F,d1	; $005DB6
	lsl.w	#5,d1	; $005DBA
	or.b	d0,d1	; $005DBC
	move.b	#$A,$0(a1,d1.w)	; $005DBE
	move.w	d1,(SPECIAL_STAGE_INTERACT).w	; $005DC4
	move.w	#$800,(SPECIAL_STAGE_VELOCITY).w	; $005DC8
	move.b	#$78,(SPECIAL_STAGE_EMERALD_TIMER).w	; $005DCE
	moveq	#$0,d0	; $005DD4
	move.b	(CURRENT_SPECIAL_STAGE).w,d0	; $005DD6
	lea	(Pal_SStage_Emeralds).l,a1	; $005DDA
	lsl.w	#3,d0	; $005DE0
	lea	$0(a1,d0.w),a1	; $005DE2
	lea	($FFFFFC64).w,a2	; $005DE6
	move.l	(a1)+,(a2)+	; $005DEA
	move.l	(a1)+,(a2)+	; $005DEC
	lea	(ArtKosM_SStageChaosEmerald).l,a1	; $005DEE
	move.w	#$B4E0,d2	; $005DF4
	jmp	(Queue_Kos_Module).l	; $005DF8
loc_005DFE:
	subq.b	#1,d1	; $005DFE
	bne.s	loc_005E22	; $005E00
	tst.b	(KOS_MODULES_LEFT).w	; $005E02
	bne.s	locret_005E20	; $005E06
	move.w	#$0,(SPECIAL_STAGE_CLEAR_TIMER).w	; $005E08
	subq.b	#1,(SPECIAL_STAGE_EMERALD_TIMER).w	; $005E0E
	bne.s	locret_005E20	; $005E12
	addq.b	#1,(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $005E14
	moveq	#$2B,d0	; $005E18
	jsr	(Play_Music).l	; $005E1A
locret_005E20:
	rts	; $005E20
loc_005E22:
	subq.b	#1,d1	; $005E22
	bne.s	locret_005EA0	; $005E24
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $005E26
	addi.w	#$80,d0	; $005E2A
	lsr.w	#8,d0	; $005E2E
	andi.w	#$1F,d0	; $005E30
	move.w	(SPECIAL_STAGE_Y_POS).w,d1	; $005E34
	addi.w	#$80,d1	; $005E38
	lsr.w	#8,d1	; $005E3C
	andi.w	#$1F,d1	; $005E3E
	lsl.w	#5,d1	; $005E42
	or.b	d0,d1	; $005E44
	cmp.w	(SPECIAL_STAGE_INTERACT).w,d1	; $005E46
	bne.s	locret_005EA0	; $005E4A
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $005E4C
	or.w	(SPECIAL_STAGE_Y_POS).w,d0	; $005E50
	andi.w	#$E0,d0	; $005E54
	bne.s	locret_005EA0	; $005E58
	cmpi.w	#$7,(CHAOS_EMERALD_COUNT).w	; $005E5A
	bcc.s	loc_005E76	; $005E60
	addq.w	#1,(CHAOS_EMERALD_COUNT).w	; $005E62
	lea	(COLLECTED_EMERALDS_ARRAY).w,a1	; $005E66
	moveq	#$0,d0	; $005E6A
	move.b	(CURRENT_SPECIAL_STAGE).w,d0	; $005E6C
	move.b	#$1,$0(a1,d0.w)	; $005E70
loc_005E76:
	addq.b	#1,(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $005E76
	move.b	#$1,(SPECIAL_STAGE_FADE_TIMER).w	; $005E7A
	move.b	#$8,(GAME_MODE).w	; $005E80
	tst.b	(SPECIAL_BONUS_ENTRY_FLAG).w	; $005E86
	beq.s	loc_005E98	; $005E8A
	move.w	(SAVED2_ZONE_AND_ACT).w,(CURRENT_ZONE).w	; $005E8C
	ori.b	#$80,(LAST_STAR_POST_HIT).w	; $005E92
loc_005E98:
	moveq	#$6A,d0	; $005E98
	jsr	(Play_SFX).l	; $005E9A
locret_005EA0:
	rts	; $005EA0
Pal_SStage_Emeralds:
	binclude "General/Special Stage/Palettes/Emeralds S3.bin"	; whole_file_exact_match
sub_005EE2:
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $005EE2
	sub.w	(SPECIAL_STAGE_PREV_X_POS).w,d0	; $005EE6
	btst	#$6,(SPECIAL_STAGE_ANGLE).w	; $005EEA
	bne.s	loc_005EFA	; $005EF0
	move.w	(SPECIAL_STAGE_Y_POS).w,d0	; $005EF2
	sub.w	(SPECIAL_STAGE_PREV_Y_POS).w,d0	; $005EF6
loc_005EFA:
	tst.b	(SPECIAL_STAGE_ANGLE).w	; $005EFA
	bmi.s	loc_005F02	; $005EFE
	neg.w	d0	; $005F00
loc_005F02:
	asr.w	#2,d0	; $005F02
	add.w	d0,(V_SCROLL_VALUE_BG).w	; $005F04
	moveq	#$0,d1	; $005F08
	move.b	(SPECIAL_STAGE_ANGLE).w,d1	; $005F0A
	asl.w	#2,d1	; $005F0E
	move.w	d1,($FFFFE002).w	; $005F10
	move.w	(SPECIAL_STAGE_X_POS).w,(SPECIAL_STAGE_PREV_X_POS).w	; $005F14
	move.w	(SPECIAL_STAGE_Y_POS).w,(SPECIAL_STAGE_PREV_Y_POS).w	; $005F1A
	rts	; $005F20
Animate_SSRings:
	lea	($FFFF8407).w,a1	; $005F22
	subq.b	#1,(RINGS_FRAME_TIMER).w	; $005F26
	bpl.s	loc_005F46	; $005F2A
	move.b	#$7,(RINGS_FRAME_TIMER).w	; $005F2C
	addi.b	#$10,(RINGS_FRAME).w	; $005F32
	cmpi.b	#$30,(RINGS_FRAME).w	; $005F38
	bcs.s	loc_005F46	; $005F3E
	move.b	#$0,(RINGS_FRAME).w	; $005F40
loc_005F46:
	move.b	(RINGS_FRAME).w,$20(a1)	; $005F46
	rts	; $005F4C
Find_SStageCollisionResponseSlot:
	lea	($FFFF8800).w,a2	; $005F4E
	move.w	#$1F,d0	; $005F52
loc_005F56:
	tst.b	(a2)	; $005F56
	beq.s	locret_005F60	; $005F58
	addq.w	#8,a2	; $005F5A
	dbf	d0,loc_005F56	; $005F5C
locret_005F60:
	rts	; $005F60
Touch_SSSprites:
	lea	($FFFF8800).w,a0	; $005F62
	move.w	#$1F,d7	; $005F66
loc_005F6A:
	moveq	#$0,d0	; $005F6A
	move.b	(a0),d0	; $005F6C
	beq.s	loc_005F78	; $005F6E
	lsl.w	#2,d0	; $005F70
	movea.l	Unresolved_005F7C(pc,d0.w),a1	; $005F72
	jsr	(a1)	; $005F76
loc_005F78:
	addq.w	#8,a0	; $005F78
	dbf	d7,loc_005F6A	; $005F7A
	rts	; $005F7E
off_005F80:
	dc.b $00,$00,$5F,$88,$00,$00,$5F,$B8	; $005F80 data
Touch_SSSprites_Ring:
	subq.b	#1,$2(a0)	; $005F88
	bpl.s	locret_005FB0	; $005F8C
	move.b	#$5,$2(a0)	; $005F8E
	moveq	#$0,d0	; $005F94
	move.b	$3(a0),d0	; $005F96
	addq.b	#1,$3(a0)	; $005F9A
	movea.l	$4(a0),a1	; $005F9E
	move.b	byte_005FB2(pc,d0.w),d0	; $005FA2
	move.b	d0,(a1)	; $005FA6
	bne.s	locret_005FB0	; $005FA8
	clr.l	(a0)	; $005FAA
	clr.l	$4(a0)	; $005FAC
locret_005FB0:
	rts	; $005FB0
byte_005FB2:
	dc.b $05,$06,$07,$08,$00,$00	; $005FB2 data
Touch_SSSprites_BlueSphere:
	subq.b	#1,$2(a0)	; $005FB8
	bpl.s	locret_00600A	; $005FBC
	move.b	#$9,$2(a0)	; $005FBE
	movea.l	$4(a0),a1	; $005FC4
	cmpi.b	#$2,(a1)	; $005FC8
	bne.s	loc_005FE6	; $005FCC
	bsr.w	sub_00600C	; $005FCE
	move.b	#$9,(a1)	; $005FD2
	bsr.s	sub_006040	; $005FD6
	beq.s	locret_005FE4	; $005FD8
	move.b	#$4,(a1)	; $005FDA
	clr.l	(a0)	; $005FDE
	clr.l	$4(a0)	; $005FE0
locret_005FE4:
	rts	; $005FE4
loc_005FE6:
	move.b	#$0,$2(a0)	; $005FE6
	move.w	(SPECIAL_STAGE_X_POS).w,d0	; $005FEC
	or.w	(SPECIAL_STAGE_Y_POS).w,d0	; $005FF0
	andi.w	#$E0,d0	; $005FF4
	beq.s	locret_00600A	; $005FF8
	cmpi.b	#$9,(a1)	; $005FFA
	bne.s	loc_006004	; $005FFE
	move.b	#$1,(a1)	; $006000
loc_006004:
	clr.l	(a0)	; $006004
	clr.l	$4(a0)	; $006006
locret_00600A:
	rts	; $00600A
sub_00600C:
	move.w	d0,-(a7)	; $00600C
	move.b	#$FF,(SPECIAL_STAGE_SPHERE_HUD_FLAG).w	; $00600E
	subq.w	#1,(SPECIAL_STAGE_SPHERES_LEFT).w	; $006014
	bne.s	loc_006020	; $006018
	move.b	#$1,(SPECIAL_STAGE_CLEAR_ROUTINE).w	; $00601A
loc_006020:
	move.w	(a7)+,d0	; $006020
	rts	; $006022
sub_006024:
	lea	(LEVEL_LAYOUT_HEADER).w,a3	; $006024
	moveq	#$0,d1	; $006028
	move.w	#$3FF,d0	; $00602A
loc_00602E:
	cmpi.b	#$2,(a3)+	; $00602E
	bne.s	loc_006036	; $006032
	addq.w	#1,d1	; $006034
loc_006036:
	dbf	d0,loc_00602E	; $006036
	move.w	d1,(SPECIAL_STAGE_SPHERES_LEFT).w	; $00603A
	rts	; $00603E
sub_006040:
	lea	(LEVEL_LAYOUT_HEADER).w,a2	; $006040
	move.l	a1,d5	; $006044
	sub.l	a2,d5	; $006046
	bsr.s	sub_0060C0	; $006048
	moveq	#$0,d6	; $00604A
	move.l	a5,d1	; $00604C
	lea	($FFFF8900).w,a4	; $00604E
	sub.l	a4,d1	; $006052
	beq.s	locret_0060BE	; $006054
loc_006056:
	move.w	(a4)+,d5	; $006056
	lea	(word_006222).l,a3	; $006058
	move.w	#$7,d0	; $00605E
loc_006062:
	move.w	(a3)+,d2	; $006062
	add.w	d5,d2	; $006064
	cmpi.b	#$2,$0(a2,d2.w)	; $006066
	bne.s	loc_00607C	; $00606C
	bsr.w	sub_00600C	; $00606E
	move.b	#$4,$0(a2,d2.w)	; $006072
	move.w	d2,(a5)+	; $006078
	addq.w	#2,d1	; $00607A
loc_00607C:
	dbf	d0,loc_006062	; $00607C
	subq.w	#2,d1	; $006080
	bne.s	loc_006056	; $006082
	move.l	a5,d1	; $006084
	lea	($FFFF8900).w,a4	; $006086
	sub.l	a4,d1	; $00608A
	beq.s	locret_0060BE	; $00608C
loc_00608E:
	move.w	(a4)+,d5	; $00608E
	lea	(word_006222).l,a3	; $006090
	move.w	#$7,d0	; $006096
loc_00609A:
	move.w	(a3)+,d2	; $00609A
	add.w	d5,d2	; $00609C
	cmpi.b	#$1,$0(a2,d2.w)	; $00609E
	bne.s	loc_0060AC	; $0060A4
	move.b	#$4,$0(a2,d2.w)	; $0060A6
loc_0060AC:
	dbf	d0,loc_00609A	; $0060AC
	subq.w	#2,d1	; $0060B0
	bne.s	loc_00608E	; $0060B2
	moveq	#-$47,d0	; $0060B4
	jsr	(Play_SFX).l	; $0060B6
	moveq	#$1,d1	; $0060BC
locret_0060BE:
	rts	; $0060BE
sub_0060C0:
	lea	($FFFF8900).w,a5	; $0060C0
	lea	(word_006222).l,a3	; $0060C4
	moveq	#$0,d2	; $0060CA
	move.w	#$7,d0	; $0060CC
loc_0060D0:
	move.w	(a3)+,d1	; $0060D0
	add.w	d5,d1	; $0060D2
	cmpi.b	#$9,$0(a2,d1.w)	; $0060D4
	bne.s	loc_0060E2	; $0060DA
	move.b	#$1,$0(a2,d1.w)	; $0060DC
loc_0060E2:
	cmpi.b	#$2,$0(a2,d1.w)	; $0060E2
	bne.s	loc_0060EC	; $0060E8
	addq.w	#1,d2	; $0060EA
loc_0060EC:
	dbf	d0,loc_0060D0	; $0060EC
	tst.w	d2	; $0060F0
	beq.w	locret_0061D2	; $0060F2
	moveq	#$0,d2	; $0060F6
	move.w	d5,d1	; $0060F8
loc_0060FA:
	addq.w	#1,d2	; $0060FA
	addi.w	#$FFFF,d1	; $0060FC
	tst.b	$0(a2,d1.w)	; $006100
	bne.s	loc_0060FA	; $006104
	move.w	d5,d1	; $006106
loc_006108:
	addq.w	#1,d2	; $006108
	addi.w	#$1,d1	; $00610A
	tst.b	$0(a2,d1.w)	; $00610E
	bne.s	loc_006108	; $006112
	cmpi.w	#$4,d2	; $006114
	bcs.w	locret_0061D2	; $006118
	moveq	#$0,d2	; $00611C
	move.w	d5,d1	; $00611E
loc_006120:
	addq.w	#1,d2	; $006120
	addi.w	#$FFE0,d1	; $006122
	tst.b	$0(a2,d1.w)	; $006126
	bne.s	loc_006120	; $00612A
	move.w	d5,d1	; $00612C
loc_00612E:
	addq.w	#1,d2	; $00612E
	addi.w	#$20,d1	; $006130
	tst.b	$0(a2,d1.w)	; $006134
	bne.s	loc_00612E	; $006138
	cmpi.w	#$4,d2	; $00613A
	bcs.w	locret_0061D2	; $00613E
	lea	($FFFF8A00).w,a4	; $006142
	lea	(word_006232).l,a3	; $006146
	moveq	#$0,d6	; $00614C
	moveq	#$0,d3	; $00614E
	moveq	#$6,d4	; $006150
	add.w	d3,d4	; $006152
	move.w	d5,d0	; $006154
loc_006156:
	move.w	$0(a3,d4.w),d1	; $006156
	add.w	d0,d1	; $00615A
	move.b	$0(a2,d1.w),d2	; $00615C
	cmpi.b	#$89,d2	; $006160
	beq.s	loc_0061D4	; $006164
	cmpi.b	#$1,d2	; $006166
	bne.s	loc_0061B0	; $00616A
	cmpi.w	#$2,d6	; $00616C
	bcs.s	loc_006190	; $006170
	move.w	d1,d2	; $006172
	sub.w	-$6(a4),d2	; $006174
	cmpi.w	#$FFFF,d2	; $006178
	beq.s	loc_0061B0	; $00617C
	cmpi.w	#$1,d2	; $00617E
	beq.s	loc_0061B0	; $006182
	cmpi.w	#$20,d2	; $006184
	beq.s	loc_0061B0	; $006188
	cmpi.w	#$FFE0,d2	; $00618A
	beq.s	loc_0061B0	; $00618E
loc_006190:
	ori.b	#$80,$0(a2,d0.w)	; $006190
	move.b	d3,(a4)+	; $006196
	move.b	d4,(a4)+	; $006198
	move.w	d0,(a4)+	; $00619A
	addq.w	#1,d6	; $00619C
	move.w	d4,d3	; $00619E
	subq.w	#2,d3	; $0061A0
	andi.w	#$6,d3	; $0061A2
	move.w	#$4,d4	; $0061A6
	add.w	d3,d4	; $0061AA
	move.w	d1,d0	; $0061AC
	bra.s	loc_006156	; $0061AE
loc_0061B0:
	subq.w	#2,d4	; $0061B0
	cmp.w	d3,d4	; $0061B2
	bge.s	loc_006156	; $0061B4
loc_0061B6:
	moveq	#$0,d3	; $0061B6
	moveq	#$0,d4	; $0061B8
	move.w	-(a4),d0	; $0061BA
	move.b	-(a4),d4	; $0061BC
	move.b	-(a4),d3	; $0061BE
	subq.w	#1,d6	; $0061C0
	bcs.s	locret_0061D2	; $0061C2
	andi.b	#$7F,$0(a2,d0.w)	; $0061C4
	subq.w	#2,d4	; $0061CA
	cmp.w	d3,d4	; $0061CC
	bge.s	loc_006156	; $0061CE
	bra.s	loc_0061B6	; $0061D0
locret_0061D2:
	rts	; $0061D2
loc_0061D4:
	movem.l	d0/d3/d6/a4,-(a7)	; $0061D4
	sub.w	d5,d0	; $0061D8
	move.w	d0,d2	; $0061DA
	neg.w	d2	; $0061DC
	lea	($FFFF8A06).w,a4	; $0061DE
	move.w	d5,d3	; $0061E2
loc_0061E4:
	move.w	(a4)+,d0	; $0061E4
	addq.w	#2,a4	; $0061E6
	sub.w	d3,d0	; $0061E8
	cmp.w	d2,d0	; $0061EA
	bne.s	loc_0061F2	; $0061EC
	add.w	d0,d3	; $0061EE
	bra.s	loc_0061E4	; $0061F0
loc_0061F2:
	add.w	d5,d0	; $0061F2
	cmpi.b	#$2,$0(a2,d0.w)	; $0061F4
	beq.s	loc_006210	; $0061FA
	cmpi.b	#$4,$0(a2,d0.w)	; $0061FC
	beq.s	loc_00621C	; $006202
	sub.w	d2,d0	; $006204
	cmpi.b	#$2,$0(a2,d0.w)	; $006206
	beq.s	loc_006210	; $00620C
	bra.s	loc_00621C	; $00620E
loc_006210:
	bsr.w	sub_00600C	; $006210
	move.b	#$4,$0(a2,d0.w)	; $006214
	move.w	d0,(a5)+	; $00621A
loc_00621C:
	movem.l	(a7)+,d0/d3/d6/a4	; $00621C
	bra.s	loc_0061B0	; $006220
word_006222:
	dc.b $FF,$DF,$FF,$E0,$FF,$E1,$FF,$FF,$00,$01,$00,$1F,$00,$20,$00,$21	; $006222 data
word_006232:
	dc.b $FF,$FF,$FF,$E0,$00,$01,$00,$20,$FF,$FF,$FF,$E0	; $006232 data
Load_SSSprite_Mappings:
	lea	($FFFF8400).w,a1	; $00623E
	lea	(Data_006262).l,a0	; $006242
	moveq	#$C,d1	; $006248
loc_00624A:
	move.l	(a0)+,(a1)+	; $00624A
	move.l	(a0)+,(a1)+	; $00624C
	dbf	d1,loc_00624A	; $00624E
	lea	($FFFF8800).w,a1	; $006252
	move.w	#$3F,d1	; $006256
loc_00625A:
	clr.l	(a1)+	; $00625A
	dbf	d1,loc_00625A	; $00625C
	rts	; $006260
Data_006262:
	dc.b $00,$00,$65,$98,$86,$80,$00,$00,$00,$00,$65,$98,$86,$80,$00,$00	; $006262 data
	dc.b $00,$00,$65,$98,$C6,$80,$00,$00,$00,$00,$65,$98,$A6,$80,$00,$00	; $006272 data
	dc.b $00,$00,$66,$3E,$C5,$A7,$00,$00,$00,$00,$66,$3E,$C5,$A7,$80,$30	; $006282 data
	dc.b $00,$00,$66,$3E,$C5,$A7,$80,$31,$00,$00,$66,$3E,$C5,$A7,$80,$32	; $006292 data
	dc.b $00,$00,$66,$3E,$C5,$A7,$80,$33,$00,$00,$65,$98,$C6,$80,$00,$00	; $0062A2 data
	dc.b $00,$00,$67,$E6,$E5,$A7,$00,$00,$00,$00,$65,$98,$C6,$80,$00,$00	; $0062B2 data
	dc.b $00,$00,$65,$98,$C6,$80,$00,$00	; $0062C2 data
	ext.l	d1	; $0062CA
	lsl.l	#8,d1	; $0062CC
	divs.w	d0,d1	; $0062CE
	ext.l	d2	; $0062D0
	lsl.l	#8,d2	; $0062D2
	divs.w	d0,d2	; $0062D4
	rts	; $0062D6
sub_0062D8:
	swap	d0	; $0062D8
	move.w	d1,d3	; $0062DA
	move.w	d2,d4	; $0062DC
	move.w	(SSTAGE_SCALAR_RESULT_2).w,d0	; $0062DE
	muls.w	d0,d3	; $0062E2
	muls.w	d0,d4	; $0062E4
	move.w	($FFFFE410).w,d0	; $0062E6
	muls.w	d0,d1	; $0062EA
	muls.w	d0,d2	; $0062EC
	sub.l	d4,d1	; $0062EE
	add.l	d1,d1	; $0062F0
	add.l	d1,d1	; $0062F2
	swap	d1	; $0062F4
	add.l	d3,d2	; $0062F6
	add.l	d2,d2	; $0062F8
	add.l	d2,d2	; $0062FA
	swap	d2	; $0062FC
	swap	d0	; $0062FE
	rts	; $006300
sub_006302:
	swap	d2	; $006302
	move.w	d0,d3	; $006304
	move.w	d1,d4	; $006306
	move.w	(SSTAGE_SCALAR_RESULT_1).w,d2	; $006308
	muls.w	d2,d3	; $00630C
	muls.w	d2,d4	; $00630E
	move.w	($FFFFE40C).w,d2	; $006310
	muls.w	d2,d0	; $006314
	muls.w	d2,d1	; $006316
	sub.l	d4,d0	; $006318
	add.l	d0,d0	; $00631A
	add.l	d0,d0	; $00631C
	swap	d0	; $00631E
	add.l	d3,d1	; $006320
	add.l	d1,d1	; $006322
	add.l	d1,d1	; $006324
	swap	d1	; $006326
	swap	d2	; $006328
	rts	; $00632A
sub_00632C:
	swap	d1	; $00632C
	move.w	d0,d3	; $00632E
	move.w	d2,d4	; $006330
	move.w	(SSTAGE_SCALAR_RESULT_0).w,d1	; $006332
	muls.w	d1,d3	; $006336
	muls.w	d1,d4	; $006338
	move.w	($FFFFE408).w,d1	; $00633A
	muls.w	d1,d0	; $00633E
	muls.w	d1,d2	; $006340
	sub.l	d4,d0	; $006342
	add.l	d0,d0	; $006344
	add.l	d0,d0	; $006346
	swap	d0	; $006348
	add.l	d3,d2	; $00634A
	add.l	d2,d2	; $00634C
	add.l	d2,d2	; $00634E
	swap	d2	; $006350
	swap	d1	; $006352
	rts	; $006354
sub_006356:
	swap	d1	; $006356
	move.w	d0,d3	; $006358
	move.w	d2,d4	; $00635A
	move.w	(SSTAGE_SCALAR_RESULT_3).w,d1	; $00635C
	muls.w	d1,d3	; $006360
	muls.w	d1,d4	; $006362
	move.w	($FFFFE41E).w,d1	; $006364
	muls.w	d1,d0	; $006368
	muls.w	d1,d2	; $00636A
	sub.l	d4,d0	; $00636C
	add.l	d0,d0	; $00636E
	add.l	d0,d0	; $006370
	swap	d0	; $006372
	add.l	d3,d2	; $006374
	add.l	d2,d2	; $006376
	add.l	d2,d2	; $006378
	swap	d2	; $00637A
	swap	d1	; $00637C
	rts	; $00637E
GetScalars2:
	add.w	d0,d0	; $006380
	andi.w	#$1FE,d0	; $006382
	move.w	ScalarTable2(pc,d0.w),(a1)+	; $006386
	addi.w	#$80,d0	; $00638A
	andi.w	#$1FE,d0	; $00638E
	move.w	ScalarTable2(pc,d0.w),(a1)+	; $006392
	rts	; $006396
ScalarTable2:
	binclude "General/Special Stage/Scalars.bin"	; whole_file_exact_match
Map_SStageSphere:
	dc.b $00,$26,$00,$2E,$00,$36,$00,$3E,$00,$46,$00,$4E,$00,$56,$00,$5E	; $006598 data
	dc.b $00,$66,$00,$6E,$00,$76,$00,$76,$00,$7E,$00,$7E,$00,$86,$00,$86	; $0065A8 data
	dc.b $00,$8E,$00,$96,$00,$9E	; $0065B8 data
word_0065BE:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $0065BE data
word_0065C6:
	dc.b $00,$01,$F0,$0F,$00,$10,$FF,$F0	; $0065C6 data
word_0065CE:
	dc.b $00,$01,$F0,$0F,$00,$20,$FF,$F0	; $0065CE data
word_0065D6:
	dc.b $00,$01,$F0,$0F,$00,$30,$FF,$F0	; $0065D6 data
word_0065DE:
	dc.b $00,$01,$F4,$0A,$00,$40,$FF,$F4	; $0065DE data
word_0065E6:
	dc.b $00,$01,$F4,$0A,$00,$49,$FF,$F4	; $0065E6 data
word_0065EE:
	dc.b $00,$01,$F4,$0A,$00,$52,$FF,$F4	; $0065EE data
word_0065F6:
	dc.b $00,$01,$F4,$0A,$00,$5B,$FF,$F4	; $0065F6 data
word_0065FE:
	dc.b $00,$01,$F8,$05,$00,$64,$FF,$F8	; $0065FE data
word_006606:
	dc.b $00,$01,$F8,$05,$00,$68,$FF,$F8	; $006606 data
word_00660E:
	dc.b $00,$01,$F8,$05,$00,$6C,$FF,$F8	; $00660E data
word_006616:
	dc.b $00,$01,$F8,$05,$00,$70,$FF,$F8	; $006616 data
word_00661E:
	dc.b $00,$01,$FC,$00,$00,$74,$FF,$FC	; $00661E data
word_006626:
	dc.b $00,$01,$FC,$00,$00,$75,$FF,$FC	; $006626 data
word_00662E:
	dc.b $00,$01,$FC,$00,$00,$76,$FF,$FC	; $00662E data
word_006636:
	dc.b $00,$01,$FC,$00,$00,$77,$FF,$FC	; $006636 data
Map_SStageRing:
	dc.b $00,$68,$00,$70,$00,$78,$00,$80,$00,$88,$00,$90,$00,$98,$00,$A0	; $00663E data
	dc.b $00,$A8,$00,$B0,$00,$B0,$00,$B0,$00,$B0,$00,$B0,$00,$B0,$00,$B0	; $00664E data
	dc.b $00,$C8,$00,$D0,$00,$D8,$00,$E0,$00,$E8,$00,$F0,$00,$F8,$01,$00	; $00665E data
	dc.b $01,$08,$01,$10,$01,$10,$01,$10,$01,$10,$01,$10,$01,$10,$01,$10	; $00666E data
	dc.b $01,$28,$01,$30,$01,$38,$01,$40,$01,$48,$01,$50,$01,$58,$01,$60	; $00667E data
	dc.b $01,$68,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70,$01,$70	; $00668E data
	dc.b $01,$88,$01,$90,$01,$98,$01,$A0	; $00669E data
word_0066A6:
	dc.b $00,$01,$F8,$09,$00,$00,$FF,$F4	; $0066A6 data
word_0066AE:
	dc.b $00,$01,$F8,$09,$00,$0C,$FF,$F4	; $0066AE data
word_0066B6:
	dc.b $00,$01,$F4,$0A,$00,$18,$FF,$F4	; $0066B6 data
word_0066BE:
	dc.b $00,$01,$F8,$09,$00,$27,$FF,$F4	; $0066BE data
word_0066C6:
	dc.b $00,$01,$F8,$05,$00,$33,$FF,$F8	; $0066C6 data
word_0066CE:
	dc.b $00,$01,$F8,$05,$00,$39,$FF,$F8	; $0066CE data
word_0066D6:
	dc.b $00,$01,$F8,$05,$00,$3F,$FF,$F8	; $0066D6 data
word_0066DE:
	dc.b $00,$01,$FC,$04,$00,$45,$FF,$F8	; $0066DE data
word_0066E6:
	dc.b $00,$01,$FC,$00,$00,$48,$FF,$FC	; $0066E6 data
word_0066EE:
	dc.b $00,$01,$FC,$00,$00,$4A,$FF,$FC,$00,$01,$FC,$00,$00,$4C,$FF,$FC	; $0066EE data
	dc.b $00,$01,$FC,$00,$00,$4E,$FF,$FC	; $0066FE data
word_006706:
	dc.b $00,$01,$F4,$06,$00,$06,$FF,$F8	; $006706 data
word_00670E:
	dc.b $00,$01,$F4,$06,$00,$12,$FF,$F8	; $00670E data
word_006716:
	dc.b $00,$01,$F4,$06,$00,$21,$FF,$F8	; $006716 data
word_00671E:
	dc.b $00,$01,$F4,$06,$00,$2D,$FF,$F8	; $00671E data
word_006726:
	dc.b $00,$01,$F8,$01,$00,$37,$FF,$FC	; $006726 data
word_00672E:
	dc.b $00,$01,$F8,$01,$00,$3D,$FF,$FC	; $00672E data
word_006736:
	dc.b $00,$01,$F8,$01,$00,$43,$FF,$FC	; $006736 data
word_00673E:
	dc.b $00,$01,$FC,$00,$00,$47,$FF,$FC	; $00673E data
word_006746:
	dc.b $00,$01,$FC,$00,$00,$49,$FF,$FC	; $006746 data
word_00674E:
	dc.b $00,$01,$FC,$00,$00,$4B,$FF,$FC,$00,$01,$FC,$00,$00,$4D,$FF,$FC	; $00674E data
	dc.b $00,$01,$FC,$00,$00,$4F,$FF,$FC	; $00675E data
word_006766:
	dc.b $00,$01,$F4,$06,$08,$06,$FF,$F8	; $006766 data
word_00676E:
	dc.b $00,$01,$F4,$06,$08,$12,$FF,$F8	; $00676E data
word_006776:
	dc.b $00,$01,$F4,$06,$08,$21,$FF,$F8	; $006776 data
word_00677E:
	dc.b $00,$01,$F4,$06,$08,$2D,$FF,$F8	; $00677E data
word_006786:
	dc.b $00,$01,$F8,$01,$08,$37,$FF,$FC	; $006786 data
word_00678E:
	dc.b $00,$01,$F8,$01,$08,$3D,$FF,$FC	; $00678E data
word_006796:
	dc.b $00,$01,$F8,$01,$08,$43,$FF,$FC	; $006796 data
word_00679E:
	dc.b $00,$01,$FC,$00,$08,$47,$FF,$FC	; $00679E data
word_0067A6:
	dc.b $00,$01,$FC,$00,$08,$49,$FF,$FC	; $0067A6 data
word_0067AE:
	dc.b $00,$01,$FC,$00,$08,$4B,$FF,$FC,$00,$01,$FC,$00,$08,$4D,$FF,$FC	; $0067AE data
	dc.b $00,$01,$FC,$00,$08,$4F,$FF,$FC	; $0067BE data
word_0067C6:
	dc.b $00,$01,$F4,$0A,$00,$50,$FF,$F4	; $0067C6 data
word_0067CE:
	dc.b $00,$01,$F4,$0A,$18,$50,$FF,$F4	; $0067CE data
word_0067D6:
	dc.b $00,$01,$F4,$0A,$08,$50,$FF,$F4	; $0067D6 data
word_0067DE:
	dc.b $00,$01,$F4,$0A,$10,$50,$FF,$F4	; $0067DE data
Map_SStageChaosEmerald:
	dc.b $00,$20,$00,$28,$00,$30,$00,$38,$00,$40,$00,$48,$00,$50,$00,$58	; $0067E6 data
	dc.b $00,$60,$00,$68,$00,$70,$00,$70,$00,$78,$00,$78,$00,$80,$00,$88	; $0067F6 data
word_006806:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $006806 data
word_00680E:
	dc.b $00,$01,$F0,$0F,$00,$10,$FF,$F0	; $00680E data
word_006816:
	dc.b $00,$01,$F4,$0A,$00,$20,$FF,$F4	; $006816 data
word_00681E:
	dc.b $00,$01,$F4,$0A,$00,$29,$FF,$F4	; $00681E data
word_006826:
	dc.b $00,$01,$F4,$0A,$00,$32,$FF,$F4	; $006826 data
word_00682E:
	dc.b $00,$01,$F4,$0A,$00,$3B,$FF,$F4	; $00682E data
word_006836:
	dc.b $00,$01,$F8,$05,$00,$44,$FF,$F8	; $006836 data
word_00683E:
	dc.b $00,$01,$F8,$05,$00,$48,$FF,$F8	; $00683E data
word_006846:
	dc.b $00,$01,$F8,$05,$00,$4C,$FF,$F8	; $006846 data
word_00684E:
	dc.b $00,$01,$F8,$05,$00,$50,$FF,$F8	; $00684E data
word_006856:
	dc.b $00,$01,$FC,$00,$00,$54,$FF,$FC	; $006856 data
word_00685E:
	dc.b $00,$01,$FC,$00,$00,$55,$FF,$FC	; $00685E data
word_006866:
	dc.b $00,$01,$FC,$00,$00,$56,$FF,$FC	; $006866 data
word_00686E:
	dc.b $00,$01,$FC,$00,$00,$57,$FF,$FC	; $00686E data
Demo_SStage_LayoutPointers:
	dc.b $00,$00,$68,$96,$00,$00,$6C,$9E,$00,$00,$70,$A6,$00,$00,$74,$AE	; $006876 data
	dc.b $00,$00,$78,$B6,$00,$00,$7C,$BE,$00,$00,$80,$C6,$00,$00,$84,$CE	; $006886 data
Asset_006896:
	binclude "General/Special Stage/Layout/S3 1.bin"	; whole_file_exact_match
SStage2_Layout:
	binclude "General/Special Stage/Layout/S3 2.bin"	; whole_file_exact_match
SStage3_Layout:
	binclude "General/Special Stage/Layout/S3 3.bin"	; whole_file_exact_match
SStage4_Layout:
	binclude "General/Special Stage/Layout/S3 4.bin"	; whole_file_exact_match
SStage5_Layout:
	binclude "General/Special Stage/Layout/S3 5.bin"	; whole_file_exact_match
SStage6_Layout:
	binclude "General/Special Stage/Layout/S3 6.bin"	; whole_file_exact_match
SStage7_Layout:
	binclude "General/Special Stage/Layout/S3 7.bin"	; whole_file_exact_match
Demo_SStage_Layout8:
	binclude "General/Special Stage/Layout/S3 8 Demo.bin"	; 1030 layout bytes identical to retail; excludes retail alignment fill
Init_SpriteTable:
	clr.w	(SPRITEMASK_FLAG).w	; $0088D4
	clr.l	(USE_NORMAL_SPRITE_TABLE).w	; $0088D8
	tst.w	($FFFFFFD8).w	; $0088DC
	beq.s	loc_008904	; $0088E0
	lea	(SPRITE_TABLE_BUFFER).w,a0	; $0088E2
	bsr.s	Init_SpriteTable2	; $0088E6
	bsr.s	Init_SpriteTable_2Player	; $0088E8
	lea	($FF7880).l,a0	; $0088EA
	bsr.s	Init_SpriteTable2	; $0088F0
	bsr.s	Init_SpriteTable_2Player	; $0088F2
	lea	($FF7B00).l,a0	; $0088F4
	bsr.s	Init_SpriteTable2	; $0088FA
	lea	($FF7D80).l,a0	; $0088FC
	bra.s	Init_SpriteTable2	; $008902
loc_008904:
	lea	(SPRITE_TABLE_BUFFER).w,a0	; $008904
Init_SpriteTable2:
	moveq	#$0,d0	; $008908
	moveq	#$1,d1	; $00890A
	moveq	#$4F,d7	; $00890C
loc_00890E:
	move.w	d0,(a0)	; $00890E
	move.b	d1,$3(a0)	; $008910
	addq.w	#1,d1	; $008914
	addq.w	#8,a0	; $008916
	dbf	d7,loc_00890E	; $008918
	move.b	d0,-$5(a0)	; $00891C
	rts	; $008920
Init_SpriteTable_2Player:
	lea	-$280(a0),a0	; $008922
	move.l	#$EB0301,(a0)+	; $008926
	move.l	#$1,(a0)+	; $00892C
	move.l	#$EB0302,(a0)+	; $008932
	move.l	#$0,(a0)	; $008938
	rts	; $00893E
Process_Sprites:
	tst.b	(TELEPORT_ACTIVE_FLAG).w	; $008940
	bne.s	locret_008972	; $008944
	lea	(PLAYER_1).w,a0	; $008946
	tst.w	($FFFFFFD8).w	; $00894A
	bne.s	loc_008960	; $00894E
	cmpi.b	#$C,($FFFFB005).w	; $008950
	beq.s	loc_008960	; $008956
	cmpi.b	#$6,($FFFFB005).w	; $008958
	bcc.s	loc_008974	; $00895E
loc_008960:
	moveq	#$6D,d7	; $008960
sub_008962:
	move.l	(a0),d0	; $008962
	beq.s	loc_00896A	; $008964
	movea.l	d0,a1	; $008966
	jsr	(a1)	; $008968
loc_00896A:
	lea	$4A(a0),a0	; $00896A
	dbf	d7,sub_008962	; $00896E
locret_008972:
	rts	; $008972
loc_008974:
	moveq	#$3,d7	; $008974
	bsr.s	sub_008962	; $008976
	moveq	#$59,d7	; $008978
	bsr.s	sub_008980	; $00897A
	moveq	#$F,d7	; $00897C
	bra.s	sub_008962	; $00897E
sub_008980:
	move.l	(a0),d0	; $008980
	beq.s	loc_00898E	; $008982
	tst.b	$4(a0)	; $008984
	bpl.s	loc_00898E	; $008988
	jsr	Draw_Sprite(pc)	; $00898A
loc_00898E:
	lea	$4A(a0),a0	; $00898E
	dbf	d7,sub_008980	; $008992
	rts	; $008996
MoveSprite:
	move.w	$18(a0),d0	; $008998
	ext.l	d0	; $00899C
	lsl.l	#8,d0	; $00899E
	add.l	d0,$10(a0)	; $0089A0
	move.w	$1A(a0),d0	; $0089A4
	addi.w	#$38,$1A(a0)	; $0089A8
	ext.l	d0	; $0089AE
	lsl.l	#8,d0	; $0089B0
	add.l	d0,$14(a0)	; $0089B2
	rts	; $0089B6
MoveSprite2:
	move.w	$18(a0),d0	; $0089B8
	ext.l	d0	; $0089BC
	lsl.l	#8,d0	; $0089BE
	add.l	d0,$10(a0)	; $0089C0
	move.w	$1A(a0),d0	; $0089C4
	ext.l	d0	; $0089C8
	lsl.l	#8,d0	; $0089CA
	add.l	d0,$14(a0)	; $0089CC
	rts	; $0089D0
Delete_Current_Sprite:
	movea.l	a0,a1	; $0089D2
Delete_Referenced_Sprite:
	moveq	#$11,d0	; $0089D4
	moveq	#$0,d1	; $0089D6
loc_0089D8:
	move.l	d1,(a1)+	; $0089D8
	dbf	d0,loc_0089D8	; $0089DA
	move.w	d1,(a1)+	; $0089DE
	rts	; $0089E0
Draw_Sprite:
	lea	(SPRITE_TABLE_INPUT).w,a1	; $0089E2
	adda.w	$8(a0),a1	; $0089E6
	cmpi.w	#$7E,(a1)	; $0089EA
	bcc.s	locret_0089F6	; $0089EE
	addq.w	#2,(a1)	; $0089F0
	adda.w	(a1),a1	; $0089F2
	move.w	a0,(a1)	; $0089F4
locret_0089F6:
	rts	; $0089F6
Animate_Sprite:
	moveq	#$0,d0	; $0089F8
	move.b	$20(a0),d0	; $0089FA
	cmp.b	$21(a0),d0	; $0089FE
	beq.s	loc_008A10	; $008A02
	move.b	d0,$21(a0)	; $008A04
	clr.b	$23(a0)	; $008A08
	clr.b	$24(a0)	; $008A0C
loc_008A10:
	subq.b	#1,$24(a0)	; $008A10
	bcc.s	locret_008A46	; $008A14
	add.w	d0,d0	; $008A16
	adda.w	$0(a1,d0.w),a1	; $008A18
	move.b	(a1),$24(a0)	; $008A1C
	moveq	#$0,d1	; $008A20
	move.b	$23(a0),d1	; $008A22
	move.b	$1(a1,d1.w),d0	; $008A26
	bmi.s	loc_008A48	; $008A2A
loc_008A2C:
	move.b	d0,$22(a0)	; $008A2C
	move.b	$2A(a0),d1	; $008A30
	andi.b	#$3,d1	; $008A34
	andi.b	#$FC,$4(a0)	; $008A38
	or.b	d1,$4(a0)	; $008A3E
	addq.b	#1,$23(a0)	; $008A42
locret_008A46:
	rts	; $008A46
loc_008A48:
	addq.b	#1,d0	; $008A48
	bne.s	loc_008A58	; $008A4A
	move.b	#$0,$23(a0)	; $008A4C
	move.b	$1(a1),d0	; $008A52
	bra.s	loc_008A2C	; $008A56
loc_008A58:
	addq.b	#1,d0	; $008A58
	bne.s	loc_008A6C	; $008A5A
	move.b	$2(a1,d1.w),d0	; $008A5C
	sub.b	d0,$23(a0)	; $008A60
	sub.b	d0,d1	; $008A64
	move.b	$1(a1,d1.w),d0	; $008A66
	bra.s	loc_008A2C	; $008A6A
loc_008A6C:
	addq.b	#1,d0	; $008A6C
	bne.s	loc_008A78	; $008A6E
	move.b	$2(a1,d1.w),$20(a0)	; $008A70
	rts	; $008A76
loc_008A78:
	addq.b	#1,d0	; $008A78
	bne.s	loc_008A8A	; $008A7A
	addq.b	#2,$5(a0)	; $008A7C
	clr.b	$24(a0)	; $008A80
	addq.b	#1,$23(a0)	; $008A84
	rts	; $008A88
loc_008A8A:
	addq.b	#1,d0	; $008A8A
	bne.s	locret_008A96	; $008A8C
	move.w	#$7F00,$10(a0)	; $008A8E
	rts	; $008A94
locret_008A96:
	rts	; $008A96
Animate_SpriteIrregularDelay:
	moveq	#$0,d0	; $008A98
	move.b	$20(a0),d0	; $008A9A
	cmp.b	$21(a0),d0	; $008A9E
	beq.s	loc_008AB0	; $008AA2
	move.b	d0,$21(a0)	; $008AA4
	clr.b	$23(a0)	; $008AA8
	clr.b	$24(a0)	; $008AAC
loc_008AB0:
	subq.b	#1,$24(a0)	; $008AB0
	bcc.s	locret_008AEA	; $008AB4
	add.w	d0,d0	; $008AB6
	adda.w	$0(a1,d0.w),a1	; $008AB8
	moveq	#$0,d1	; $008ABC
	move.b	$23(a0),d1	; $008ABE
	add.w	d1,d1	; $008AC2
	move.b	$0(a1,d1.w),d0	; $008AC4
	bmi.s	loc_008AEC	; $008AC8
loc_008ACA:
	move.b	$1(a1,d1.w),$24(a0)	; $008ACA
	move.b	d0,$22(a0)	; $008AD0
	move.b	$2A(a0),d1	; $008AD4
	andi.b	#$3,d1	; $008AD8
	andi.b	#$FC,$4(a0)	; $008ADC
	or.b	d1,$4(a0)	; $008AE2
	addq.b	#1,$23(a0)	; $008AE6
locret_008AEA:
	rts	; $008AEA
loc_008AEC:
	addq.b	#1,d0	; $008AEC
	bne.s	loc_008AFA	; $008AEE
	move.b	#$0,$23(a0)	; $008AF0
	move.b	(a1),d0	; $008AF6
	bra.s	loc_008ACA	; $008AF8
loc_008AFA:
	addq.b	#1,d0	; $008AFA
	bne.s	loc_008B10	; $008AFC
	move.b	$1(a1,d1.w),d0	; $008AFE
	sub.b	d0,$23(a0)	; $008B02
	add.w	d0,d0	; $008B06
	sub.b	d0,d1	; $008B08
	move.b	$0(a1,d1.w),d0	; $008B0A
	bra.s	loc_008ACA	; $008B0E
loc_008B10:
	addq.b	#1,d0	; $008B10
	bne.s	loc_008B1C	; $008B12
	move.b	$1(a1,d1.w),$20(a0)	; $008B14
	rts	; $008B1A
loc_008B1C:
	addq.b	#1,d0	; $008B1C
	bne.s	locret_008B2E	; $008B1E
	addq.b	#2,$5(a0)	; $008B20
	clr.b	$24(a0)	; $008B24
	addq.b	#1,$23(a0)	; $008B28
	rts	; $008B2C
locret_008B2E:
	rts	; $008B2E
Render_Sprites:
	tst.w	($FFFFFFD8).w	; $008B30
	bne.w	Render_Sprites_CompetitionMode	; $008B34
	moveq	#$4F,d7	; $008B38
	moveq	#$0,d6	; $008B3A
	lea	(SPRITE_TABLE_INPUT).w,a5	; $008B3C
	lea	(CAMERA_X_POS_COPY).w,a3	; $008B40
	lea	(SPRITE_TABLE_BUFFER).w,a6	; $008B44
	tst.b	(LEVEL_STARTED_FLAG).w	; $008B48
	beq.s	loc_008B50	; $008B4C
	nop	; $008B4E
loc_008B50:
	tst.w	(a5)	; $008B50
	beq.w	Render_Sprites_NextLevel	; $008B52
	lea	$2(a5),a4	; $008B56
loc_008B5A:
	movea.w	(a4)+,a0	; $008B5A
	andi.b	#$7F,$4(a0)	; $008B5C
	move.b	$4(a0),d6	; $008B62
	move.w	$10(a0),d0	; $008B66
	move.w	$14(a0),d1	; $008B6A
	btst	#$6,d6	; $008B6E
	bne.w	loc_008C4E	; $008B72
	btst	#$2,d6	; $008B76
	beq.s	loc_008BB8	; $008B7A
	moveq	#$0,d2	; $008B7C
	move.b	$7(a0),d2	; $008B7E
	sub.w	(a3),d0	; $008B82
	move.w	d0,d3	; $008B84
	add.w	d2,d3	; $008B86
	bmi.s	Render_Sprites_NextObj	; $008B88
	move.w	d0,d3	; $008B8A
	sub.w	d2,d3	; $008B8C
	cmpi.w	#$140,d3	; $008B8E
	bge.s	Render_Sprites_NextObj	; $008B92
	addi.w	#$80,d0	; $008B94
	sub.w	$4(a3),d1	; $008B98
	move.b	$6(a0),d2	; $008B9C
	add.w	d2,d1	; $008BA0
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $008BA2
	move.w	d2,d3	; $008BA6
	add.w	d2,d2	; $008BA8
	addi.w	#$E0,d2	; $008BAA
	cmp.w	d2,d1	; $008BAE
	bcc.s	Render_Sprites_NextObj	; $008BB0
	addi.w	#$80,d1	; $008BB2
	sub.w	d3,d1	; $008BB6
loc_008BB8:
	ori.b	#$80,$4(a0)	; $008BB8
	tst.w	d7	; $008BBE
	bmi.s	Render_Sprites_NextObj	; $008BC0
	movea.l	$C(a0),a1	; $008BC2
	moveq	#$0,d4	; $008BC6
	btst	#$5,d6	; $008BC8
	bne.s	loc_008BDE	; $008BCC
	move.b	$22(a0),d4	; $008BCE
	add.w	d4,d4	; $008BD2
	adda.w	$0(a1,d4.w),a1	; $008BD4
	move.w	(a1)+,d4	; $008BD8
	subq.w	#1,d4	; $008BDA
	bmi.s	Render_Sprites_NextObj	; $008BDC
loc_008BDE:
	move.w	$A(a0),d5	; $008BDE
	jsr	sub_008D62(pc)	; $008BE2
Render_Sprites_NextObj:
	subq.w	#2,(a5)	; $008BE6
	bne.w	loc_008B5A	; $008BE8
Render_Sprites_NextLevel:
	cmpa.l	#$FFFFAC00,a5	; $008BEC
	bne.s	loc_008BFE	; $008BF2
	cmpi.w	#$900,(CURRENT_ZONE).w	; $008BF4
	bne.s	loc_008BFE	; $008BFA
	nop	; $008BFC
loc_008BFE:
	lea	$80(a5),a5	; $008BFE
	cmpa.l	#$FFFFB000,a5	; $008C02
	bcs.w	loc_008B50	; $008C08
	move.w	d7,d6	; $008C0C
	bmi.s	loc_008C1A	; $008C0E
	moveq	#$0,d0	; $008C10
loc_008C12:
	move.w	d0,(a6)	; $008C12
	addq.w	#8,a6	; $008C14
	dbf	d7,loc_008C12	; $008C16
loc_008C1A:
	subi.w	#$4F,d6	; $008C1A
	neg.w	d6	; $008C1E
	move.b	d6,(SPRITES_DRAWN).w	; $008C20
	tst.w	(SPRITEMASK_FLAG).w	; $008C24
	beq.s	locret_008C4C	; $008C28
	clr.w	(SPRITEMASK_FLAG).w	; $008C2A
	lea	($FFFFF7FC).w,a0	; $008C2E
	move.w	#$7C0,d0	; $008C32
	moveq	#$4F,d1	; $008C36
loc_008C38:
	addq.w	#8,a0	; $008C38
	cmp.w	(a0),d0	; $008C3A
	dbeq	d1,loc_008C38	; $008C3C
	bne.s	locret_008C4C	; $008C40
	move.w	#$1,$2(a0)	; $008C42
	clr.w	$A(a0)	; $008C48
locret_008C4C:
	rts	; $008C4C
loc_008C4E:
	btst	#$2,d6	; $008C4E
	bne.s	loc_008C98	; $008C52
	moveq	#$0,d2	; $008C54
	move.b	$7(a0),d2	; $008C56
	subi.w	#$80,d0	; $008C5A
	move.w	d0,d3	; $008C5E
	add.w	d2,d3	; $008C60
	bmi.w	Render_Sprites_NextObj	; $008C62
	move.w	d0,d3	; $008C66
	sub.w	d2,d3	; $008C68
	cmpi.w	#$140,d3	; $008C6A
	bge.w	Render_Sprites_NextObj	; $008C6E
	addi.w	#$80,d0	; $008C72
	move.b	$6(a0),d2	; $008C76
	subi.w	#$80,d1	; $008C7A
	move.w	d1,d3	; $008C7E
	add.w	d2,d3	; $008C80
	bmi.w	Render_Sprites_NextObj	; $008C82
	move.w	d1,d3	; $008C86
	sub.w	d2,d3	; $008C88
	cmpi.w	#$E0,d3	; $008C8A
	bge.w	Render_Sprites_NextObj	; $008C8E
	addi.w	#$80,d1	; $008C92
	bra.s	loc_008CDA	; $008C96
loc_008C98:
	moveq	#$0,d2	; $008C98
	move.b	$7(a0),d2	; $008C9A
	sub.w	(a3),d0	; $008C9E
	move.w	d0,d3	; $008CA0
	add.w	d2,d3	; $008CA2
	bmi.w	Render_Sprites_NextObj	; $008CA4
	move.w	d0,d3	; $008CA8
	sub.w	d2,d3	; $008CAA
	cmpi.w	#$140,d3	; $008CAC
	bge.w	Render_Sprites_NextObj	; $008CB0
	addi.w	#$80,d0	; $008CB4
	sub.w	$4(a3),d1	; $008CB8
	move.b	$6(a0),d2	; $008CBC
	add.w	d2,d1	; $008CC0
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $008CC2
	move.w	d2,d3	; $008CC6
	add.w	d2,d2	; $008CC8
	addi.w	#$E0,d2	; $008CCA
	cmp.w	d2,d1	; $008CCE
	bcc.w	Render_Sprites_NextObj	; $008CD0
	addi.w	#$80,d1	; $008CD4
	sub.w	d3,d1	; $008CD8
loc_008CDA:
	ori.b	#$80,$4(a0)	; $008CDA
	tst.w	d7	; $008CE0
	bmi.w	Render_Sprites_NextObj	; $008CE2
	move.w	$A(a0),d5	; $008CE6
	movea.l	$C(a0),a2	; $008CEA
	moveq	#$0,d4	; $008CEE
	move.b	$22(a0),d4	; $008CF0
	beq.s	loc_008D12	; $008CF4
	add.w	d4,d4	; $008CF6
	lea	(a2),a1	; $008CF8
	adda.w	$0(a1,d4.w),a1	; $008CFA
	move.w	(a1)+,d4	; $008CFE
	subq.w	#1,d4	; $008D00
	bmi.s	loc_008D12	; $008D02
	move.w	d6,d3	; $008D04
	jsr	sub_008E66(pc)	; $008D06
	move.w	d3,d6	; $008D0A
	tst.w	d7	; $008D0C
	bmi.w	Render_Sprites_NextObj	; $008D0E
loc_008D12:
	move.w	$16(a0),d3	; $008D12
	subq.w	#1,d3	; $008D16
	bcs.w	Render_Sprites_NextObj	; $008D18
	lea	$18(a0),a0	; $008D1C
loc_008D20:
	move.w	(a0)+,d0	; $008D20
	move.w	(a0)+,d1	; $008D22
	btst	#$2,d6	; $008D24
	beq.s	loc_008D3C	; $008D28
	sub.w	(a3),d0	; $008D2A
	addi.w	#$80,d0	; $008D2C
	sub.w	$4(a3),d1	; $008D30
	addi.w	#$80,d1	; $008D34
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $008D38
loc_008D3C:
	addq.w	#1,a0	; $008D3C
	moveq	#$0,d4	; $008D3E
	move.b	(a0)+,d4	; $008D40
	add.w	d4,d4	; $008D42
	lea	(a2),a1	; $008D44
	adda.w	$0(a1,d4.w),a1	; $008D46
	move.w	(a1)+,d4	; $008D4A
	subq.w	#1,d4	; $008D4C
	bmi.s	loc_008D58	; $008D4E
	move.w	d6,-(a7)	; $008D50
	jsr	sub_008E66(pc)	; $008D52
	move.w	(a7)+,d6	; $008D56
loc_008D58:
	tst.w	d7	; $008D58
	dbmi	d3,loc_008D20	; $008D5A
	bra.w	Render_Sprites_NextObj	; $008D5E
sub_008D62:
	lsr.b	#1,d6	; $008D62
	bcs.s	loc_008D94	; $008D64
	lsr.b	#1,d6	; $008D66
	bcs.w	loc_008E2E	; $008D68
loc_008D6C:
	move.b	(a1)+,d2	; $008D6C
	ext.w	d2	; $008D6E
	add.w	d1,d2	; $008D70
	move.w	d2,(a6)+	; $008D72
	move.b	(a1)+,(a6)+	; $008D74
	addq.w	#1,a6	; $008D76
	move.w	(a1)+,d2	; $008D78
	add.w	d5,d2	; $008D7A
	move.w	d2,(a6)+	; $008D7C
	move.w	(a1)+,d2	; $008D7E
	add.w	d0,d2	; $008D80
	andi.w	#$1FF,d2	; $008D82
	bne.s	loc_008D8A	; $008D86
	addq.w	#1,d2	; $008D88
loc_008D8A:
	move.w	d2,(a6)+	; $008D8A
	subq.w	#1,d7	; $008D8C
	dbmi	d4,loc_008D6C	; $008D8E
	rts	; $008D92
loc_008D94:
	lsr.b	#1,d6	; $008D94
	bcs.s	loc_008DDE	; $008D96
loc_008D98:
	move.b	(a1)+,d2	; $008D98
	ext.w	d2	; $008D9A
	add.w	d1,d2	; $008D9C
	move.w	d2,(a6)+	; $008D9E
	move.b	(a1)+,d6	; $008DA0
	move.b	d6,(a6)+	; $008DA2
	addq.w	#1,a6	; $008DA4
	move.w	(a1)+,d2	; $008DA6
	add.w	d5,d2	; $008DA8
	eori.w	#$800,d2	; $008DAA
	move.w	d2,(a6)+	; $008DAE
	move.w	(a1)+,d2	; $008DB0
	neg.w	d2	; $008DB2
	move.b	byte_008DCE(pc,d6.w),d6	; $008DB4
	sub.w	d6,d2	; $008DB8
	add.w	d0,d2	; $008DBA
	andi.w	#$1FF,d2	; $008DBC
	bne.s	loc_008DC4	; $008DC0
	addq.w	#1,d2	; $008DC2
loc_008DC4:
	move.w	d2,(a6)+	; $008DC4
	subq.w	#1,d7	; $008DC6
	dbmi	d4,loc_008D98	; $008DC8
	rts	; $008DCC
byte_008DCE:
	dc.b $08,$08,$08,$08,$10,$10,$10,$10,$18,$18,$18,$18,$20,$20,$20,$20	; $008DCE data
loc_008DDE:
	move.b	(a1)+,d2	; $008DDE
	ext.w	d2	; $008DE0
	neg.w	d2	; $008DE2
	move.b	(a1),d6	; $008DE4
	move.b	byte_008E1E(pc,d6.w),d6	; $008DE6
	sub.w	d6,d2	; $008DEA
	add.w	d1,d2	; $008DEC
	move.w	d2,(a6)+	; $008DEE
	move.b	(a1)+,d6	; $008DF0
	move.b	d6,(a6)+	; $008DF2
	addq.w	#1,a6	; $008DF4
	move.w	(a1)+,d2	; $008DF6
	add.w	d5,d2	; $008DF8
	eori.w	#$1800,d2	; $008DFA
	move.w	d2,(a6)+	; $008DFE
	move.w	(a1)+,d2	; $008E00
	neg.w	d2	; $008E02
	move.b	byte_008DCE(pc,d6.w),d6	; $008E04
	sub.w	d6,d2	; $008E08
	add.w	d0,d2	; $008E0A
	andi.w	#$1FF,d2	; $008E0C
	bne.s	loc_008E14	; $008E10
	addq.w	#1,d2	; $008E12
loc_008E14:
	move.w	d2,(a6)+	; $008E14
	subq.w	#1,d7	; $008E16
	dbmi	d4,loc_008DDE	; $008E18
	rts	; $008E1C
byte_008E1E:
	dc.b $08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20	; $008E1E data
loc_008E2E:
	move.b	(a1)+,d2	; $008E2E
	ext.w	d2	; $008E30
	neg.w	d2	; $008E32
	move.b	(a1)+,d6	; $008E34
	move.b	d6,$2(a6)	; $008E36
	move.b	byte_008E1E(pc,d6.w),d6	; $008E3A
	sub.w	d6,d2	; $008E3E
	add.w	d1,d2	; $008E40
	move.w	d2,(a6)+	; $008E42
	addq.w	#2,a6	; $008E44
	move.w	(a1)+,d2	; $008E46
	add.w	d5,d2	; $008E48
	eori.w	#$1000,d2	; $008E4A
	move.w	d2,(a6)+	; $008E4E
	move.w	(a1)+,d2	; $008E50
	add.w	d0,d2	; $008E52
	andi.w	#$1FF,d2	; $008E54
	bne.s	loc_008E5C	; $008E58
	addq.w	#1,d2	; $008E5A
loc_008E5C:
	move.w	d2,(a6)+	; $008E5C
	subq.w	#1,d7	; $008E5E
	dbmi	d4,loc_008E2E	; $008E60
	rts	; $008E64
sub_008E66:
	lsr.b	#1,d6	; $008E66
	bcs.s	loc_008EB8	; $008E68
	lsr.b	#1,d6	; $008E6A
	bcs.w	loc_008F92	; $008E6C
loc_008E70:
	move.b	(a1)+,d2	; $008E70
	ext.w	d2	; $008E72
	add.w	d1,d2	; $008E74
	cmpi.w	#$60,d2	; $008E76
	bls.s	loc_008EB0	; $008E7A
	cmpi.w	#$160,d2	; $008E7C
	bcc.s	loc_008EB0	; $008E80
	move.w	d2,(a6)+	; $008E82
	move.b	(a1)+,(a6)+	; $008E84
	addq.w	#1,a6	; $008E86
	move.w	(a1)+,d2	; $008E88
	add.w	d5,d2	; $008E8A
	move.w	d2,(a6)+	; $008E8C
	move.w	(a1)+,d2	; $008E8E
	add.w	d0,d2	; $008E90
	cmpi.w	#$60,d2	; $008E92
	bls.s	loc_008EA8	; $008E96
	cmpi.w	#$1C0,d2	; $008E98
	bcc.s	loc_008EA8	; $008E9C
	move.w	d2,(a6)+	; $008E9E
	subq.w	#1,d7	; $008EA0
	dbmi	d4,loc_008E70	; $008EA2
	rts	; $008EA6
loc_008EA8:
	subq.w	#6,a6	; $008EA8
	dbf	d4,loc_008E70	; $008EAA
	rts	; $008EAE
loc_008EB0:
	addq.w	#5,a1	; $008EB0
	dbf	d4,loc_008E70	; $008EB2
	rts	; $008EB6
loc_008EB8:
	lsr.b	#1,d6	; $008EB8
	bcs.s	loc_008F22	; $008EBA
loc_008EBC:
	move.b	(a1)+,d2	; $008EBC
	ext.w	d2	; $008EBE
	add.w	d1,d2	; $008EC0
	cmpi.w	#$60,d2	; $008EC2
	bls.s	loc_008F0A	; $008EC6
	cmpi.w	#$160,d2	; $008EC8
	bcc.s	loc_008F0A	; $008ECC
	move.w	d2,(a6)+	; $008ECE
	move.b	(a1)+,d6	; $008ED0
	move.b	d6,(a6)+	; $008ED2
	addq.w	#1,a6	; $008ED4
	move.w	(a1)+,d2	; $008ED6
	add.w	d5,d2	; $008ED8
	eori.w	#$800,d2	; $008EDA
	move.w	d2,(a6)+	; $008EDE
	move.w	(a1)+,d2	; $008EE0
	neg.w	d2	; $008EE2
	move.b	byte_008F12(pc,d6.w),d6	; $008EE4
	sub.w	d6,d2	; $008EE8
	add.w	d0,d2	; $008EEA
	cmpi.w	#$60,d2	; $008EEC
	bls.s	loc_008F02	; $008EF0
	cmpi.w	#$1C0,d2	; $008EF2
	bcc.s	loc_008F02	; $008EF6
	move.w	d2,(a6)+	; $008EF8
	subq.w	#1,d7	; $008EFA
	dbmi	d4,loc_008EBC	; $008EFC
	rts	; $008F00
loc_008F02:
	subq.w	#6,a6	; $008F02
	dbf	d4,loc_008EBC	; $008F04
	rts	; $008F08
loc_008F0A:
	addq.w	#5,a1	; $008F0A
	dbf	d4,loc_008EBC	; $008F0C
	rts	; $008F10
byte_008F12:
	dc.b $08,$08,$08,$08,$10,$10,$10,$10,$18,$18,$18,$18,$20,$20,$20,$20	; $008F12 data
loc_008F22:
	move.b	(a1)+,d2	; $008F22
	ext.w	d2	; $008F24
	neg.w	d2	; $008F26
	move.b	(a1),d6	; $008F28
	move.b	byte_008F82(pc,d6.w),d6	; $008F2A
	sub.w	d6,d2	; $008F2E
	add.w	d1,d2	; $008F30
	cmpi.w	#$60,d2	; $008F32
	bls.s	loc_008F7A	; $008F36
	cmpi.w	#$160,d2	; $008F38
	bcc.s	loc_008F7A	; $008F3C
	move.w	d2,(a6)+	; $008F3E
	move.b	(a1)+,d6	; $008F40
	move.b	d6,(a6)+	; $008F42
	addq.w	#1,a6	; $008F44
	move.w	(a1)+,d2	; $008F46
	add.w	d5,d2	; $008F48
	eori.w	#$1800,d2	; $008F4A
	move.w	d2,(a6)+	; $008F4E
	move.w	(a1)+,d2	; $008F50
	neg.w	d2	; $008F52
	move.b	byte_008F12(pc,d6.w),d6	; $008F54
	sub.w	d6,d2	; $008F58
	add.w	d0,d2	; $008F5A
	cmpi.w	#$60,d2	; $008F5C
	bls.s	loc_008F72	; $008F60
	cmpi.w	#$1C0,d2	; $008F62
	bcc.s	loc_008F72	; $008F66
	move.w	d2,(a6)+	; $008F68
	subq.w	#1,d7	; $008F6A
	dbmi	d4,loc_008F22	; $008F6C
	rts	; $008F70
loc_008F72:
	subq.w	#6,a6	; $008F72
	dbf	d4,loc_008F22	; $008F74
	rts	; $008F78
loc_008F7A:
	addq.w	#5,a1	; $008F7A
	dbf	d4,loc_008F22	; $008F7C
	rts	; $008F80
byte_008F82:
	dc.b $08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20,$08,$10,$18,$20	; $008F82 data
loc_008F92:
	move.b	(a1)+,d2	; $008F92
	ext.w	d2	; $008F94
	neg.w	d2	; $008F96
	move.b	(a1)+,d6	; $008F98
	move.b	d6,$2(a6)	; $008F9A
	move.b	byte_008F82(pc,d6.w),d6	; $008F9E
	sub.w	d6,d2	; $008FA2
	add.w	d1,d2	; $008FA4
	cmpi.w	#$60,d2	; $008FA6
	bls.s	loc_008FE2	; $008FAA
	cmpi.w	#$160,d2	; $008FAC
	bcc.s	loc_008FE2	; $008FB0
	move.w	d2,(a6)+	; $008FB2
	addq.w	#2,a6	; $008FB4
	move.w	(a1)+,d2	; $008FB6
	add.w	d5,d2	; $008FB8
	eori.w	#$1000,d2	; $008FBA
	move.w	d2,(a6)+	; $008FBE
	move.w	(a1)+,d2	; $008FC0
	add.w	d0,d2	; $008FC2
	cmpi.w	#$60,d2	; $008FC4
	bls.s	loc_008FDA	; $008FC8
	cmpi.w	#$1C0,d2	; $008FCA
	bcc.s	loc_008FDA	; $008FCE
	move.w	d2,(a6)+	; $008FD0
	subq.w	#1,d7	; $008FD2
	dbmi	d4,loc_008F92	; $008FD4
	rts	; $008FD8
loc_008FDA:
	subq.w	#6,a6	; $008FDA
	dbf	d4,loc_008F92	; $008FDC
	rts	; $008FE0
loc_008FE2:
	addq.w	#4,a1	; $008FE2
	dbf	d4,loc_008F92	; $008FE4
	rts	; $008FE8
Render_Sprites_CompetitionMode:
	moveq	#$4D,d7	; $008FEA
	moveq	#$0,d6	; $008FEC
	lea	(SPRITE_TABLE_INPUT).w,a5	; $008FEE
	lea	(CAMERA_X_POS_COPY).w,a3	; $008FF2
	lea	($FFFFF810).w,a6	; $008FF6
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $008FFA
	beq.s	loc_009006	; $008FFE
	lea	($FF7890).l,a6	; $009000
loc_009006:
	tst.b	(LEVEL_STARTED_FLAG).w	; $009006
	beq.s	loc_00900E	; $00900A
	nop	; $00900C
loc_00900E:
	move.b	$1(a5),(a5)	; $00900E
	beq.w	loc_0090BA	; $009012
	lea	$2(a5),a4	; $009016
loc_00901A:
	movea.w	(a4)+,a0	; $00901A
	andi.b	#$7F,$4(a0)	; $00901C
	move.b	$4(a0),d6	; $009022
	btst	#$4,d6	; $009026
	bne.w	loc_0090B4	; $00902A
	move.w	$10(a0),d0	; $00902E
	move.w	$14(a0),d1	; $009032
	btst	#$6,d6	; $009036
	bne.w	loc_0091DA	; $00903A
	btst	#$2,d6	; $00903E
	beq.s	loc_009086	; $009042
	moveq	#$0,d2	; $009044
	sub.w	(a3),d0	; $009046
	move.b	$7(a0),d2	; $009048
	add.w	d2,d0	; $00904C
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $00904E
	move.w	d2,d3	; $009052
	add.w	d2,d2	; $009054
	addi.w	#$140,d2	; $009056
	cmp.w	d2,d0	; $00905A
	bcc.s	loc_0090B4	; $00905C
	addi.w	#$80,d0	; $00905E
	sub.w	d3,d0	; $009062
	moveq	#$0,d2	; $009064
	sub.w	$4(a3),d1	; $009066
	move.b	$6(a0),d2	; $00906A
	add.w	d2,d1	; $00906E
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $009070
	move.w	d2,d3	; $009074
	add.w	d2,d2	; $009076
	addi.w	#$70,d2	; $009078
	cmp.w	d2,d1	; $00907C
	bcc.s	loc_0090B4	; $00907E
	addi.w	#$80,d1	; $009080
	sub.w	d3,d1	; $009084
loc_009086:
	ori.b	#$80,$4(a0)	; $009086
	tst.w	d7	; $00908C
	bmi.s	loc_0090B4	; $00908E
	movea.l	$C(a0),a1	; $009090
	moveq	#$0,d4	; $009094
	btst	#$5,d6	; $009096
	bne.s	loc_0090AC	; $00909A
	move.b	$22(a0),d4	; $00909C
	add.w	d4,d4	; $0090A0
	adda.w	$0(a1,d4.w),a1	; $0090A2
	move.w	(a1)+,d4	; $0090A6
	subq.w	#1,d4	; $0090A8
	bmi.s	loc_0090B4	; $0090AA
loc_0090AC:
	move.w	$A(a0),d5	; $0090AC
	jsr	sub_008D62(pc)	; $0090B0
loc_0090B4:
	subq.b	#2,(a5)	; $0090B4
	bne.w	loc_00901A	; $0090B6
loc_0090BA:
	lea	$80(a5),a5	; $0090BA
	cmpa.l	#$FFFFB000,a5	; $0090BE
	bcs.w	loc_00900E	; $0090C4
	tst.w	d7	; $0090C8
	bmi.s	loc_0090D6	; $0090CA
	moveq	#$0,d0	; $0090CC
loc_0090CE:
	move.w	d0,(a6)	; $0090CE
	addq.w	#8,a6	; $0090D0
	dbf	d7,loc_0090CE	; $0090D2
loc_0090D6:
	move.l	($FFFFAD02).w,d0	; $0090D6
	cmpi.l	#$B000B04A,d0	; $0090DA
	bne.s	loc_0090E8	; $0090E0
	swap	d0	; $0090E2
	move.l	d0,($FFFFAD02).w	; $0090E4
loc_0090E8:
	moveq	#$4F,d7	; $0090E8
	lea	(SPRITE_TABLE_INPUT).w,a5	; $0090EA
	lea	(CAMERA_X_POS_P2_COPY).w,a3	; $0090EE
	lea	($FF7B00).l,a6	; $0090F2
	tst.w	(USE_NORMAL_SPRITE_TABLE).w	; $0090F8
	beq.s	loc_009104	; $0090FC
	lea	($FF7D80).l,a6	; $0090FE
loc_009104:
	tst.b	(LEVEL_STARTED_FLAG).w	; $009104
	beq.s	loc_00910C	; $009108
	nop	; $00910A
loc_00910C:
	tst.b	$1(a5)	; $00910C
	beq.w	loc_0091B8	; $009110
	lea	$2(a5),a4	; $009114
loc_009118:
	movea.w	(a4)+,a0	; $009118
	move.b	$4(a0),d6	; $00911A
	btst	#$3,d6	; $00911E
	bne.w	loc_0091B0	; $009122
	move.w	$10(a0),d0	; $009126
	move.w	$14(a0),d1	; $00912A
	btst	#$6,d6	; $00912E
	bne.w	loc_0092A6	; $009132
	btst	#$2,d6	; $009136
	beq.s	loc_00917E	; $00913A
	moveq	#$0,d2	; $00913C
	sub.w	(a3),d0	; $00913E
	move.b	$7(a0),d2	; $009140
	add.w	d2,d0	; $009144
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $009146
	move.w	d2,d3	; $00914A
	add.w	d2,d2	; $00914C
	addi.w	#$140,d2	; $00914E
	cmp.w	d2,d0	; $009152
	bcc.s	loc_0091B0	; $009154
	addi.w	#$80,d0	; $009156
	sub.w	d3,d0	; $00915A
	moveq	#$0,d2	; $00915C
	sub.w	$4(a3),d1	; $00915E
	move.b	$6(a0),d2	; $009162
	add.w	d2,d1	; $009166
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $009168
	move.w	d2,d3	; $00916C
	add.w	d2,d2	; $00916E
	addi.w	#$70,d2	; $009170
	cmp.w	d2,d1	; $009174
	bcc.s	loc_0091B0	; $009176
	addi.w	#$80,d1	; $009178
	sub.w	d3,d1	; $00917C
loc_00917E:
	addi.w	#$70,d1	; $00917E
	ori.b	#$80,$4(a0)	; $009182
	tst.w	d7	; $009188
	bmi.s	loc_0091B0	; $00918A
	movea.l	$C(a0),a1	; $00918C
	moveq	#$0,d4	; $009190
	btst	#$5,d6	; $009192
	bne.s	loc_0091A8	; $009196
	move.b	$22(a0),d4	; $009198
	add.w	d4,d4	; $00919C
	adda.w	$0(a1,d4.w),a1	; $00919E
	move.w	(a1)+,d4	; $0091A2
	subq.w	#1,d4	; $0091A4
	bmi.s	loc_0091B0	; $0091A6
loc_0091A8:
	move.w	$A(a0),d5	; $0091A8
	jsr	sub_008D62(pc)	; $0091AC
loc_0091B0:
	subq.b	#2,$1(a5)	; $0091B0
	bne.w	loc_009118	; $0091B4
loc_0091B8:
	lea	$80(a5),a5	; $0091B8
	cmpa.l	#$FFFFB000,a5	; $0091BC
	bcs.w	loc_00910C	; $0091C2
	tst.w	d7	; $0091C6
	bmi.s	loc_0091D4	; $0091C8
	moveq	#$0,d0	; $0091CA
loc_0091CC:
	move.w	d0,(a6)	; $0091CC
	addq.w	#8,a6	; $0091CE
	dbf	d7,loc_0091CC	; $0091D0
loc_0091D4:
	st	(SWITCH_SPRITE_TABLE).w	; $0091D4
	rts	; $0091D8
loc_0091DA:
	moveq	#$0,d2	; $0091DA
	sub.w	(a3),d0	; $0091DC
	move.b	$7(a0),d2	; $0091DE
	add.w	d2,d0	; $0091E2
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $0091E4
	move.w	d2,d3	; $0091E8
	add.w	d2,d2	; $0091EA
	addi.w	#$140,d2	; $0091EC
	cmp.w	d2,d0	; $0091F0
	bcc.w	loc_0090B4	; $0091F2
	addi.w	#$80,d0	; $0091F6
	sub.w	d3,d0	; $0091FA
	moveq	#$0,d2	; $0091FC
	sub.w	$4(a3),d1	; $0091FE
	move.b	$6(a0),d2	; $009202
	add.w	d2,d1	; $009206
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $009208
	move.w	d2,d3	; $00920C
	add.w	d2,d2	; $00920E
	addi.w	#$70,d2	; $009210
	cmp.w	d2,d1	; $009214
	bcc.w	loc_0090B4	; $009216
	addi.w	#$80,d1	; $00921A
	sub.w	d3,d1	; $00921E
	ori.b	#$80,$4(a0)	; $009220
	tst.w	d7	; $009226
	bmi.w	loc_0090B4	; $009228
	move.w	$A(a0),d5	; $00922C
	movea.l	$C(a0),a2	; $009230
	moveq	#$0,d4	; $009234
	move.b	$22(a0),d4	; $009236
	beq.s	loc_009258	; $00923A
	add.w	d4,d4	; $00923C
	lea	(a2),a1	; $00923E
	adda.w	$0(a1,d4.w),a1	; $009240
	move.w	(a1)+,d4	; $009244
	subq.w	#1,d4	; $009246
	bmi.s	loc_009258	; $009248
	move.w	d6,d3	; $00924A
	jsr	sub_008E66(pc)	; $00924C
	move.w	d3,d6	; $009250
	tst.w	d7	; $009252
	bmi.w	loc_0090B4	; $009254
loc_009258:
	move.w	$16(a0),d3	; $009258
	subq.w	#1,d3	; $00925C
	bcs.w	loc_0090B4	; $00925E
	lea	$18(a0),a0	; $009262
loc_009266:
	move.w	(a0)+,d0	; $009266
	sub.w	(a3),d0	; $009268
	addi.w	#$80,d0	; $00926A
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $00926E
	move.w	(a0)+,d1	; $009272
	sub.w	$4(a3),d1	; $009274
	addi.w	#$80,d1	; $009278
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $00927C
	addq.w	#1,a0	; $009280
	moveq	#$0,d4	; $009282
	move.b	(a0)+,d4	; $009284
	add.w	d4,d4	; $009286
	lea	(a2),a1	; $009288
	adda.w	$0(a1,d4.w),a1	; $00928A
	move.w	(a1)+,d4	; $00928E
	subq.w	#1,d4	; $009290
	bmi.s	loc_00929C	; $009292
	move.w	d6,-(a7)	; $009294
	jsr	sub_008E66(pc)	; $009296
	move.w	(a7)+,d6	; $00929A
loc_00929C:
	tst.w	d7	; $00929C
	dbmi	d3,loc_009266	; $00929E
	bra.w	loc_0090B4	; $0092A2
loc_0092A6:
	moveq	#$0,d2	; $0092A6
	sub.w	(a3),d0	; $0092A8
	move.b	$7(a0),d2	; $0092AA
	add.w	d2,d0	; $0092AE
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $0092B0
	move.w	d2,d3	; $0092B4
	add.w	d2,d2	; $0092B6
	addi.w	#$140,d2	; $0092B8
	cmp.w	d2,d0	; $0092BC
	bcc.w	loc_0091B0	; $0092BE
	addi.w	#$80,d0	; $0092C2
	sub.w	d3,d0	; $0092C6
	moveq	#$0,d2	; $0092C8
	sub.w	$4(a3),d1	; $0092CA
	move.b	$6(a0),d2	; $0092CE
	add.w	d2,d1	; $0092D2
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $0092D4
	move.w	d2,d3	; $0092D8
	add.w	d2,d2	; $0092DA
	addi.w	#$70,d2	; $0092DC
	cmp.w	d2,d1	; $0092E0
	bcc.w	loc_0091B0	; $0092E2
	addi.w	#$F0,d1	; $0092E6
	sub.w	d3,d1	; $0092EA
	ori.b	#$80,$4(a0)	; $0092EC
	tst.w	d7	; $0092F2
	bmi.w	loc_0091B0	; $0092F4
	move.w	$A(a0),d5	; $0092F8
	movea.l	$C(a0),a2	; $0092FC
	moveq	#$0,d4	; $009300
	move.b	$22(a0),d4	; $009302
	beq.s	loc_009324	; $009306
	add.w	d4,d4	; $009308
	lea	(a2),a1	; $00930A
	adda.w	$0(a1,d4.w),a1	; $00930C
	move.w	(a1)+,d4	; $009310
	subq.w	#1,d4	; $009312
	bmi.s	loc_009324	; $009314
	move.w	d6,d3	; $009316
	jsr	sub_008E66(pc)	; $009318
	move.w	d3,d6	; $00931C
	tst.w	d7	; $00931E
	bmi.w	loc_0091B0	; $009320
loc_009324:
	move.w	$16(a0),d3	; $009324
	subq.w	#1,d3	; $009328
	bcs.w	loc_0091B0	; $00932A
	lea	$18(a0),a0	; $00932E
loc_009332:
	move.w	(a0)+,d0	; $009332
	sub.w	(a3),d0	; $009334
	addi.w	#$80,d0	; $009336
	and.w	(SCREEN_X_WRAP_VALUE).w,d0	; $00933A
	move.w	(a0)+,d1	; $00933E
	sub.w	$4(a3),d1	; $009340
	addi.w	#$80,d1	; $009344
	and.w	(SCREEN_Y_WRAP_VALUE).w,d1	; $009348
	addi.w	#$70,d1	; $00934C
	addq.w	#1,a0	; $009350
	moveq	#$0,d4	; $009352
	move.b	(a0)+,d4	; $009354
	add.w	d4,d4	; $009356
	lea	(a2),a1	; $009358
	adda.w	$0(a1,d4.w),a1	; $00935A
	move.w	(a1)+,d4	; $00935E
	subq.w	#1,d4	; $009360
	bmi.s	loc_00936C	; $009362
	move.w	d6,-(a7)	; $009364
	jsr	sub_008E66(pc)	; $009366
	move.w	(a7)+,d6	; $00936A
loc_00936C:
	tst.w	d7	; $00936C
	dbmi	d3,loc_009332	; $00936E
	bra.w	loc_0091B0	; $009372
Sprite_OnScreen_Test:
	move.w	$10(a0),d0	; $009376
	andi.w	#$FF80,d0	; $00937A
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $00937E
	cmpi.w	#$280,d0	; $009382
	bhi.w	loc_00938E	; $009386
	bra.w	Draw_Sprite	; $00938A
loc_00938E:
	move.w	$48(a0),d0	; $00938E
	beq.s	loc_00939A	; $009392
	movea.w	d0,a2	; $009394
	bclr	#$7,(a2)	; $009396
loc_00939A:
	bra.w	Delete_Current_Sprite	; $00939A
Sprite_OnScreen_Test2:
	andi.w	#$FF80,d0	; $00939E
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0093A2
	cmpi.w	#$280,d0	; $0093A6
	bhi.w	loc_0093B2	; $0093AA
	bra.w	Draw_Sprite	; $0093AE
loc_0093B2:
	move.w	$48(a0),d0	; $0093B2
	beq.s	loc_0093BE	; $0093B6
	movea.w	d0,a2	; $0093B8
	bclr	#$7,(a2)	; $0093BA
loc_0093BE:
	bra.w	Delete_Current_Sprite	; $0093BE
Delete_Sprite_If_Not_In_Range:
	move.w	$10(a0),d0	; $0093C2
	andi.w	#$FF80,d0	; $0093C6
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0093CA
	cmpi.w	#$280,d0	; $0093CE
	bhi.w	loc_0093D8	; $0093D2
	rts	; $0093D6
loc_0093D8:
	move.w	$48(a0),d0	; $0093D8
	beq.s	loc_0093E4	; $0093DC
	movea.w	d0,a2	; $0093DE
	bclr	#$7,(a2)	; $0093E0
loc_0093E4:
	bra.w	Delete_Current_Sprite	; $0093E4
	tst.w	($FFFFFFD8).w	; $0093E8
	bne.s	loc_009416	; $0093EC
	move.w	$10(a0),d0	; $0093EE
	andi.w	#$FF80,d0	; $0093F2
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0093F6
	cmpi.w	#$280,d0	; $0093FA
	bhi.w	loc_009406	; $0093FE
	bra.w	Draw_Sprite	; $009402
loc_009406:
	move.w	$48(a0),d0	; $009406
	beq.s	loc_009412	; $00940A
	movea.w	d0,a2	; $00940C
	bclr	#$7,(a2)	; $00940E
loc_009412:
	bra.w	Delete_Current_Sprite	; $009412
loc_009416:
	move.w	$10(a0),d0	; $009416
	andi.w	#$FF00,d0	; $00941A
	move.w	d0,d1	; $00941E
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $009420
	cmpi.w	#$300,d0	; $009424
	bhi.w	loc_009430	; $009428
	bra.w	Draw_Sprite	; $00942C
loc_009430:
	sub.w	($FFFFF7DC).w,d1	; $009430
	cmpi.w	#$300,d1	; $009434
	bhi.w	loc_009440	; $009438
	bra.w	Draw_Sprite	; $00943C
loc_009440:
	move.w	$48(a0),d0	; $009440
	beq.s	loc_00944C	; $009444
	movea.w	d0,a2	; $009446
	bclr	#$7,(a2)	; $009448
loc_00944C:
	bra.w	Delete_Current_Sprite	; $00944C
Sprite_CheckDeleteTouch3:
	move.w	$10(a0),d0	; $009450
loc_009454:
	andi.w	#$FF80,d0	; $009454
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $009458
	cmpi.w	#$280,d0	; $00945C
	bhi.w	loc_009468	; $009460
	bra.w	Draw_Sprite	; $009464
loc_009468:
	move.w	$48(a0),d0	; $009468
	beq.s	loc_009474	; $00946C
	movea.w	d0,a2	; $00946E
	bclr	#$7,(a2)	; $009470
loc_009474:
	bra.w	Delete_Current_Sprite	; $009474
Create_New_Sprite:
	lea	(DYNAMIC_OBJECT_RAM).w,a1	; $009478
	moveq	#$59,d0	; $00947C
	bra.s	loc_009490	; $00947E
Create_New_Sprite3:
	movea.l	a0,a1	; $009480
	move.w	#$CAE2,d0	; $009482
	sub.w	a0,d0	; $009486
	lsr.w	#6,d0	; $009488
	move.b	byte_00949C(pc,d0.w),d0	; $00948A
	bmi.s	locret_00949A	; $00948E
loc_009490:
	lea	$4A(a1),a1	; $009490
	tst.l	(a1)	; $009494
	dbeq	d0,loc_009490	; $009496
locret_00949A:
	rts	; $00949A
byte_00949C:
	dc.b $FF,$00,$01,$02,$03,$04,$05,$05,$06,$07,$08,$09,$0A,$0B,$0B,$0C	; $00949C data
	dc.b $0D,$0E,$0F,$10,$11,$12,$12,$13,$14,$15,$16,$17,$18,$18,$19,$1A	; $0094AC data
	dc.b $1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$23,$24,$25,$25,$26,$27,$28	; $0094BC data
	dc.b $29,$2A,$2B,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$32,$33,$34,$35,$36	; $0094CC data
	dc.b $37,$38,$38,$39,$3A,$3B,$3C,$3D,$3E,$3E,$3F,$40,$41,$42,$43,$44	; $0094DC data
	dc.b $45,$45,$46,$47,$48,$49,$4A,$4B,$4B,$4C,$4D,$4E,$4F,$50,$51,$52	; $0094EC data
	dc.b $52,$53,$54,$55,$56,$57,$58,$58	; $0094FC data
LevResults_DisplayScore:
	move.w	#$7,$16(a0)	; $009504
	jsr	LevResults_GetDecimalScore(pc)	; $00950A
	rol.l	#4,d1	; $00950E
	lea	$18(a0),a1	; $009510
	move.w	$10(a0),d2	; $009514
	subi.w	#$38,d2	; $009518
	move.w	$14(a0),d3	; $00951C
	moveq	#$0,d4	; $009520
	moveq	#$6,d5	; $009522
loc_009524:
	move.w	d2,(a1)+	; $009524
	move.w	d3,(a1)+	; $009526
	addq.w	#1,a1	; $009528
	rol.l	#4,d1	; $00952A
	move.w	d1,d0	; $00952C
	andi.w	#$F,d0	; $00952E
	beq.s	loc_009536	; $009532
	moveq	#$1,d4	; $009534
loc_009536:
	add.w	d4,d0	; $009536
	move.b	d0,(a1)+	; $009538
	addq.w	#8,d2	; $00953A
	dbf	d5,loc_009524	; $00953C
	rts	; $009540
LevelResults_MoveElement:
	movea.w	$48(a0),a1	; $009542
	move.w	$32(a1),d0	; $009546
	beq.s	loc_009576	; $00954A
	tst.b	$4(a0)	; $00954C
	bmi.s	loc_00955E	; $009550
	subq.w	#1,$30(a1)	; $009552
	addq.w	#4,a7	; $009556
	jmp	(Delete_Current_Sprite).l	; $009558
loc_00955E:
	cmp.b	$28(a0),d0	; $00955E
	bcs.s	locret_00958C	; $009562
	move.w	#$FFE0,d0	; $009564
	tst.b	$5(a0)	; $009568
	beq.s	loc_009570	; $00956C
	neg.w	d0	; $00956E
loc_009570:
	add.w	$10(a0),d0	; $009570
	bra.s	loc_009588	; $009574
loc_009576:
	moveq	#$10,d1	; $009576
	move.w	$10(a0),d0	; $009578
	cmp.w	$46(a0),d0	; $00957C
	beq.s	loc_009588	; $009580
	blt.s	loc_009586	; $009582
	neg.w	d1	; $009584
loc_009586:
	add.w	d1,d0	; $009586
loc_009588:
	move.w	d0,$10(a0)	; $009588
locret_00958C:
	rts	; $00958C
LevResults_GetDecimalScore:
	clr.l	($FFFFEF40).w	; $00958E
	lea	locret_0095E8(pc),a1	; $009592
	moveq	#$F,d2	; $009596
loc_009598:
	ror.w	#1,d0	; $009598
	bcs.s	loc_0095A0	; $00959A
	subq.w	#3,a1	; $00959C
	bra.s	loc_0095AE	; $00959E
loc_0095A0:
	lea	($FFFFEF44).w,a2	; $0095A0
	addi.w	#$0,d0	; $0095A4
	abcd	-(a1),-(a2)	; $0095A8
	abcd	-(a1),-(a2)	; $0095AA
	abcd	-(a1),-(a2)	; $0095AC
loc_0095AE:
	dbf	d2,loc_009598	; $0095AE
	move.l	($FFFFEF40).w,d1	; $0095B2
	rts	; $0095B6
	dc.b $03,$27,$68,$01,$63,$84,$00,$81,$92,$00,$40,$96,$00,$20,$48,$00	; $0095B8 data
	dc.b $10,$24,$00,$05,$12,$00,$02,$56,$00,$01,$28,$00,$00,$64,$00,$00	; $0095C8 data
	dc.b $32,$00,$00,$16,$00,$00,$08,$00,$00,$04,$00,$00,$02,$00,$00,$01	; $0095D8 data
locret_0095E8:
	rts	; $0095E8

 if * <> $95EA
  fatal "Section size changed: General/Special Stage/Code_Layouts.asm"
 endif
