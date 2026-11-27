; ROM $0034FE-$004810 (end exclusive)
 if * <> $34FE
  fatal "Section start moved: General/Title/Code.asm"
 endif

Title_Screen:
	moveq	#-$1F,d0	; $0034FE
	bsr.w	Play_Music	; $003500
	bsr.w	Clear_Nem_Queue	; $003504
	bsr.w	Pal_FadeToBlack	; $003508
	move.w	#$2700,sr	; $00350C
loc_003510:
	lea	($C00004).l,a6	; $003510
	move.w	#$8004,(a6)	; $003516
	move.w	#$8230,(a6)	; $00351A
	move.w	#$8407,(a6)	; $00351E
	move.w	#$9011,(a6)	; $003522
	move.w	#$9200,(a6)	; $003526
	move.w	#$8B03,(a6)	; $00352A
	move.w	#$8700,(a6)	; $00352E
	clr.b	(WATER_FULL_SCREEN_FLAG).w	; $003532
	move.w	#$8C81,(a6)	; $003536
	bsr.w	Clear_DisplayData	; $00353A
	lea	(SPRITE_TABLE_INPUT).w,a1	; $00353E
	moveq	#$0,d0	; $003542
	move.w	#$FF,d1	; $003544
loc_003548:
	move.l	d0,(a1)+	; $003548
	dbf	d1,loc_003548	; $00354A
	lea	(PLAYER_1).w,a1	; $00354E
	moveq	#$0,d0	; $003552
	move.w	#$7FF,d1	; $003554
loc_003558:
	move.l	d0,(a1)+	; $003558
	dbf	d1,loc_003558	; $00355A
	lea	(TAILS_CPU_INTERACT).w,a1	; $00355E
	moveq	#$0,d0	; $003562
	move.w	#$3F,d1	; $003564
loc_003568:
	move.l	d0,(a1)+	; $003568
	dbf	d1,loc_003568	; $00356A
	lea	(H_SCROLL_AMOUNT).w,a1	; $00356E
	moveq	#$0,d0	; $003572
	move.w	#$3F,d1	; $003574
loc_003578:
	move.l	d0,(a1)+	; $003578
	dbf	d1,loc_003578	; $00357A
	jsr	(Init_SpriteTable).l	; $00357E
	lea	(NORMAL_PALETTE).w,a1	; $003584
	moveq	#$0,d0	; $003588
	move.w	#$3F,d1	; $00358A
loc_00358E:
	move.l	d0,(a1)+	; $00358E
	dbf	d1,loc_00358E	; $003590
	move.b	#$0,(LAST_STAR_POST_HIT).w	; $003594
	move.b	#$0,(SPECIAL_BONUS_ENTRY_FLAG).w	; $00359A
	move.w	#$0,(DEBUG_PLACEMENT_ROUTINE).w	; $0035A0
	move.w	#$0,($FFFFFFF0).w	; $0035A6
	move.w	#$0,(PALETTE_CYCLE_COUNTER1).w	; $0035AC
	move.w	#$0,($FFFFFFD8).w	; $0035B2
	move.b	#$0,(LEVEL_STARTED_FLAG).w	; $0035B8
	move.b	#$0,($FFFFFFFA).w	; $0035BE
	move.w	#$0,($FFFFFFD8).w	; $0035C4
	move.w	#$0,($FFFFFFD4).w	; $0035CA
	move.w	#$0,($FFFFFFD6).w	; $0035D0
	move.w	#$167,(DEMO_TIMER).w	; $0035D6
	clr.w	(DMA_QUEUE).w	; $0035DC
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $0035E0
	lea	(ArtKos_S3TitleSonic1).l,a0	; $0035E8
	lea	(CHUNK_TABLE).l,a1	; $0035EE
	bsr.w	Kos_Decomp	; $0035F4
	move.w	a1,d3	; $0035F8
	lsr.w	#1,d3	; $0035FA
	move.l	#$FFFF0000,d1	; $0035FC
	move.w	#$0,d2	; $003602
	andi.l	#$FFFFFF,d1	; $003606
	jsr	(Add_To_DMA_Queue).l	; $00360C
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003612
	lea	(MapEni_S3TitleSonic1).l,a0	; $003616
	move.w	#$0,d0	; $00361C
	bsr.w	Eni_Decomp	; $003620
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003624
	move.l	#$40000003,d0	; $003628
	moveq	#$27,d1	; $00362E
	moveq	#$1B,d2	; $003630
	jsr	(Plane_Map_To_VRAM).l	; $003632
	lea	(Pal_TitleSonic1).l,a0	; $003638
	lea	(TARGET_PALETTE).w,a1	; $00363E
	moveq	#$7,d0	; $003642
loc_003644:
	move.l	(a0)+,(a1)+	; $003644
	dbf	d0,loc_003644	; $003646
	move.w	#$F0,(DEMO_TIMER).w	; $00364A
	move.w	(VDP_REG_1_COMMAND).w,d0	; $003650
	ori.b	#$40,d0	; $003654
	move.w	d0,($C00004).l	; $003658
	bsr.w	Pal_FadeFromBlack	; $00365E
	moveq	#-$1,d0	; $003662
	bsr.w	Play_Music	; $003664
	move.w	#$B4,(DEMO_TIMER).w	; $003668
Wait_Sega:
	move.b	#$14,(V_INT_ROUTINE).w	; $00366E
	bsr.w	Wait_VSync	; $003674
	move.b	(CTRL_1_PRESSED).w,d0	; $003678
	andi.b	#$80,d0	; $00367C
	bne.w	loc_00368A	; $003680
	tst.w	(DEMO_TIMER).w	; $003684
	bne.s	Wait_Sega	; $003688
loc_00368A:
	moveq	#-$2,d0	; $00368A
	bsr.w	Play_Music	; $00368C
	lea	(Pal_Title).l,a1	; $003690
loc_003696:
	move.b	#$2,(V_INT_ROUTINE).w	; $003696
	bsr.w	Wait_VSync	; $00369C
	lea	(NORMAL_PALETTE).w,a2	; $0036A0
	move.l	(a1)+,(a2)+	; $0036A4
	move.l	(a1)+,(a2)+	; $0036A6
	move.l	(a1)+,(a2)+	; $0036A8
	move.w	(a1)+,(a2)+	; $0036AA
	tst.w	-$E(a1)	; $0036AC
	bne.s	loc_003696	; $0036B0
	clr.w	($FFFFF660).w	; $0036B2
	clr.w	($FFFFF662).w	; $0036B6
	move.b	#$FF,(TITLE_ANIM_BUFFER).w	; $0036BA
	move.b	#$0,(TITLE_ANIM_DELAY).w	; $0036C0
	move.w	#$1,(TITLE_ANIM_FRAME).w	; $0036C6
	moveq	#$1,d0	; $0036CC
	bsr.w	TitleSonic_LoadFrame	; $0036CE
	move.w	#$384,(DEMO_TIMER).w	; $0036D2
	lea	(ArtKos_S3TitleSonic8).l,a1	; $0036D8
	lea	(CHUNK_TABLE).l,a2	; $0036DE
	jsr	(Queue_Kos).l	; $0036E4
	moveq	#$25,d0	; $0036EA
	bsr.w	Play_Music	; $0036EC
Wait_Title:
	move.b	#$4,(V_INT_ROUTINE).w	; $0036F0
	jsr	(Process_Kos_Queue).l	; $0036F6
	bsr.w	Wait_VSync	; $0036FC
	bsr.w	Iterate_TitleSonicFrame	; $003700
	jsr	(Process_Sprites).l	; $003704
	jsr	(Render_Sprites).l	; $00370A
	move.b	(CTRL_1_PRESSED).w,d0	; $003710
	andi.b	#$80,d0	; $003714
	bne.w	loc_003724	; $003718
	cmpi.w	#$C,(TITLE_ANIM_FRAME).w	; $00371C
	bcs.s	Wait_Title	; $003722
loc_003724:
	move.w	#$C,(TITLE_ANIM_FRAME).w	; $003724
	lea	(NORMAL_PALETTE).w,a1	; $00372A
	moveq	#$3F,d1	; $00372E
loc_003730:
	move.w	#$EEE,(a1)+	; $003730
	dbf	d1,loc_003730	; $003734
	move.b	#$3,(TITLE_ANIM_DELAY).w	; $003738
	move.b	#$4,(V_INT_ROUTINE).w	; $00373E
	bsr.w	Wait_VSync	; $003744
	move.w	#$2700,sr	; $003748
	lea	(ArtKos_S3TitleSonicD).l,a0	; $00374C
	lea	(CHUNK_TABLE).l,a1	; $003752
	bsr.w	Kos_Decomp	; $003758
	move.w	a1,d3	; $00375C
	lsr.w	#1,d3	; $00375E
	move.l	#$FFFF0000,d1	; $003760
	move.w	#$0,d2	; $003766
	andi.l	#$FFFFFF,d1	; $00376A
	jsr	(Add_To_DMA_Queue).l	; $003770
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003776
	lea	(MapEni_S3TitleSonicD).l,a0	; $00377A
	move.w	#$8000,d0	; $003780
	bsr.w	Eni_Decomp	; $003784
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003788
	move.l	#$40000003,d0	; $00378C
	moveq	#$27,d1	; $003792
	moveq	#$1B,d2	; $003794
	jsr	(Plane_Map_To_VRAM).l	; $003796
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $00379C
	lea	(MapEni_S3TitleBg).l,a0	; $0037A0
	move.w	#$4000,d0	; $0037A6
	bsr.w	Eni_Decomp	; $0037AA
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $0037AE
	move.l	#$60000003,d0	; $0037B2
	moveq	#$27,d1	; $0037B8
	moveq	#$1B,d2	; $0037BA
	jsr	(Plane_Map_To_VRAM).l	; $0037BC
	move.b	#$4,(V_INT_ROUTINE).w	; $0037C2
	bsr.w	Wait_VSync	; $0037C8
	move.w	#$2700,sr	; $0037CC
	lea	(Pal_TitleSonicD).l,a0	; $0037D0
	lea	(TARGET_PALETTE).w,a1	; $0037D6
	moveq	#$1F,d0	; $0037DA
loc_0037DC:
	move.l	(a0)+,(a1)+	; $0037DC
	dbf	d0,loc_0037DC	; $0037DE
	move.l	#$60000002,($C00004).l	; $0037E2
	lea	(ArtNem_Title_S3Banner).l,a0	; $0037EC
	bsr.w	Nem_Decomp	; $0037F2
	move.l	#$50000003,($C00004).l	; $0037F6
	lea	(ArtNem_TitleScreenText).l,a0	; $003800
	bsr.w	Nem_Decomp	; $003806
	move.l	#$56000003,($C00004).l	; $00380A
	lea	(ArtNem_DemoStageSelector).l,a0	; $003814
	bsr.w	Nem_Decomp	; $00381A
	move.l	#$40000002,($C00004).l	; $00381E
	lea	(ArtNem_Title_SonicSprites).l,a0	; $003828
	bsr.w	Nem_Decomp	; $00382E
	move.l	#$3EB6,(PLAYER_1).w	; $003832
	move.l	#$4066,(PLAYER_2).w	; $00383A
	move.l	#$4028,(DYNAMIC_OBJECT_RAM).w	; $003842
	move.l	#$4120,($FFFFB128).w	; $00384A
	move.l	#$4184,($FFFFB172).w	; $003852
	move.l	#$41D6,($FFFFB1BC).w	; $00385A
	nop	; $003862
	nop	; $003864
	nop	; $003866
	nop	; $003868
	nop	; $00386A
	nop	; $00386C
	move.b	#$0,(TITLE_ANIM_DELAY).w	; $00386E
loc_003874:
	move.b	#$4,(V_INT_ROUTINE).w	; $003874
	bsr.w	Wait_VSync	; $00387A
	jsr	(Process_Sprites).l	; $00387E
	jsr	(Render_Sprites).l	; $003884
	tst.l	(RESERVED_OBJECT_3).w	; $00388A
	beq.s	loc_003874	; $00388E
	tst.w	(DEMO_TIMER).w	; $003890
	beq.w	loc_003926	; $003894
	move.b	(CTRL_1_PRESSED).w,d0	; $003898
	andi.b	#$80,d0	; $00389C
	beq.w	loc_003874	; $0038A0
	move.b	#$0,(GAME_MODE).w	; $0038A4
	move.b	#$3,(LIFE_COUNT).w	; $0038AA
	move.b	#$3,(LIFE_COUNT_P2).w	; $0038B0
	moveq	#$0,d0	; $0038B6
	move.w	d0,(RING_COUNT).w	; $0038B8
	move.l	d0,(TIMER).w	; $0038BC
	move.l	d0,(SCORE).w	; $0038C0
	move.w	d0,(RING_COUNT_P2).w	; $0038C4
	move.l	d0,(TIMER_P2).w	; $0038C8
	move.l	d0,(SCORE_P2).w	; $0038CC
	move.b	d0,(CONTINUE_COUNT).w	; $0038D0
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE).w	; $0038D4
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE_P2).w	; $0038DC
	moveq	#-$1F,d0	; $0038E4
	bsr.w	Play_SFX	; $0038E6
	moveq	#$0,d0	; $0038EA
	move.w	d0,(CHAOS_EMERALD_COUNT).w	; $0038EC
	move.l	d0,(COLLECTED_EMERALDS_ARRAY).w	; $0038F0
	move.l	d0,($FFFFFFB6).w	; $0038F4
	move.b	#$4,(GAME_MODE).w	; $0038F8
	rts	; $0038FE
	moveq	#$0,d0	; $003900
	move.b	(TITLE_SCREEN_OPTION).w,d0	; $003902
	bne.w	loc_003912	; $003906
	move.b	#$0,(GAME_MODE).w	; $00390A
	rts	; $003910
loc_003912:
	subq.b	#1,d0	; $003912
	bne.s	loc_00391E	; $003914
	move.b	#$0,(GAME_MODE).w	; $003916
	rts	; $00391C
loc_00391E:
	move.b	#$0,(GAME_MODE).w	; $00391E
	rts	; $003924
loc_003926:
	moveq	#-$1F,d0	; $003926
	bsr.w	Play_SFX	; $003928
	move.w	($FFFFFFF2).w,d0	; $00392C
	andi.w	#$7,d0	; $003930
	add.w	d0,d0	; $003934
	move.w	DemoLevels(pc,d0.w),d0	; $003936
	move.w	d0,(CURRENT_ZONE).w	; $00393A
	move.w	d0,(APPARENT_ZONE).w	; $00393E
	move.w	d0,(SAVED_ZONE_AND_ACT).w	; $003942
	addq.w	#1,($FFFFFFF2).w	; $003946
	cmpi.w	#$3,($FFFFFFF2).w	; $00394A
	bcs.s	loc_003958	; $003950
	move.w	#$0,($FFFFFFF2).w	; $003952
loc_003958:
	move.w	#$1,($FFFFFFF0).w	; $003958
	move.b	#$0,(GAME_MODE).w	; $00395E
	move.b	#$3,(LIFE_COUNT).w	; $003964
	move.b	#$3,(LIFE_COUNT_P2).w	; $00396A
	moveq	#$0,d0	; $003970
	move.w	d0,(RING_COUNT).w	; $003972
	move.l	d0,(TIMER).w	; $003976
	move.l	d0,(SCORE).w	; $00397A
	move.w	d0,(RING_COUNT_P2).w	; $00397E
	move.l	d0,(TIMER_P2).w	; $003982
	move.l	d0,(SCORE_P2).w	; $003986
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE).w	; $00398A
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE_P2).w	; $003992
	rts	; $00399A
DemoLevels:
	dc.b $00,$00,$01,$00,$02,$00	; $00399C data
TitleAnim_FlipBuffer:
	tst.b	(TITLE_ANIM_DELAY).w	; $0039A2
	bne.s	loc_0039FC	; $0039A6
	move.b	#$3,(TITLE_ANIM_DELAY).w	; $0039A8
	cmpi.w	#$C,(TITLE_ANIM_FRAME).w	; $0039AE
	bcc.s	loc_003A02	; $0039B4
	move.b	#$3,(TITLE_ANIM_DELAY).w	; $0039B6
	lea	(TARGET_PALETTE).w,a0	; $0039BC
	lea	(NORMAL_PALETTE).w,a1	; $0039C0
	moveq	#$F,d0	; $0039C4
loc_0039C6:
	move.l	(a0)+,(a1)+	; $0039C6
	dbf	d0,loc_0039C6	; $0039C8
	eori.b	#$FF,(TITLE_ANIM_BUFFER).w	; $0039CC
	tst.b	(TITLE_ANIM_BUFFER).w	; $0039D2
	beq.s	loc_0039EA	; $0039D6
	move.w	#$8406,($C00004).l	; $0039D8
	move.w	#$8230,($C00004).l	; $0039E0
	rts	; $0039E8
loc_0039EA:
	move.w	#$8407,($C00004).l	; $0039EA
	move.w	#$8238,($C00004).l	; $0039F2
	rts	; $0039FA
loc_0039FC:
	subq.b	#1,(TITLE_ANIM_DELAY).w	; $0039FC
	rts	; $003A00
loc_003A02:
	lea	(TARGET_PALETTE).w,a0	; $003A02
	lea	(NORMAL_PALETTE).w,a1	; $003A06
	moveq	#$1F,d0	; $003A0A
loc_003A0C:
	move.l	(a0)+,(a1)+	; $003A0C
	dbf	d0,loc_003A0C	; $003A0E
	move.w	#$8407,($C00004).l	; $003A12
	move.w	#$8230,($C00004).l	; $003A1A
	rts	; $003A22
Iterate_TitleSonicFrame:
	cmpi.b	#$1,(TITLE_ANIM_DELAY).w	; $003A24
	bne.s	locret_003A40	; $003A2A
	move.w	(TITLE_ANIM_FRAME).w,d0	; $003A2C
	move.b	SonicFrameIndex(pc,d0.w),d0	; $003A30
	ext.w	d0	; $003A34
	bmi.s	loc_003A42	; $003A36
	bsr.w	TitleSonic_LoadFrame	; $003A38
	addq.w	#1,(TITLE_ANIM_FRAME).w	; $003A3C
locret_003A40:
	rts	; $003A40
loc_003A42:
	move.w	#$C,(TITLE_ANIM_FRAME).w	; $003A42
	move.b	#$3,(TITLE_ANIM_DELAY).w	; $003A48
	bra.w	locret_003A5E	; $003A4E
SonicFrameIndex:
	dc.b $01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$FF	; $003A52 data
locret_003A5E:
	rts	; $003A5E
	move.b	(TITLE_ANIM_BUFFER).w,d2	; $003A60
	cmpi.b	#$1,d2	; $003A64
	beq.s	locret_003AB8	; $003A68
	move.w	(V_SCROLL_AMOUNT).w,d0	; $003A6A
	ext.l	d0	; $003A6E
	lsl.l	#8,d0	; $003A70
	add.l	d0,(CAMERA_Y_POS).w	; $003A72
	move.w	(CAMERA_Y_POS).w,d0	; $003A76
	move.w	d0,(V_SCROLL_VALUE_FG).w	; $003A7A
	move.b	#$0,(TITLE_ANIM_BUFFER).w	; $003A7E
	move.w	#$40,d1	; $003A84
	cmpi.w	#$0,d0	; $003A88
	blt.s	loc_003AAA	; $003A8C
	bne.s	loc_003AA0	; $003A8E
	cmpi.w	#$FFA5,(V_SCROLL_AMOUNT).w	; $003A90
	bne.s	loc_003AA0	; $003A96
	move.b	#$1,(TITLE_ANIM_BUFFER).w	; $003A98
	bra.s	locret_003AB8	; $003A9E
loc_003AA0:
	move.b	#$FF,(TITLE_ANIM_BUFFER).w	; $003AA0
	move.w	#$FFC0,d1	; $003AA6
loc_003AAA:
	add.w	d1,(V_SCROLL_AMOUNT).w	; $003AAA
	cmp.b	(TITLE_ANIM_BUFFER).w,d2	; $003AAE
	beq.s	locret_003AB8	; $003AB2
	asr.w	(V_SCROLL_AMOUNT).w	; $003AB4
locret_003AB8:
	rts	; $003AB8
TitleSonic_LoadFrame:
	move.w	d0,d7	; $003ABA
	add.w	d0,d0	; $003ABC
	add.w	d0,d0	; $003ABE
	move.w	d0,d1	; $003AC0
	add.w	d0,d0	; $003AC2
	add.w	d1,d0	; $003AC4
	lea	(Data_003B8A).l,a2	; $003AC6
	lea	$0(a2,d0.w),a2	; $003ACC
	move.w	#$2C60,d3	; $003AD0
	move.l	(a2)+,d0	; $003AD4
	cmpi.w	#$7,d7	; $003AD6
	beq.s	loc_003AF4	; $003ADA
	bcs.s	loc_003B14	; $003ADC
	andi.l	#$FFFFFF,d0	; $003ADE
	movea.l	d0,a0	; $003AE4
	lea	(CHUNK_TABLE).l,a1	; $003AE6
	bsr.w	Kos_Decomp	; $003AEC
	move.w	a1,d3	; $003AF0
	lsr.w	#1,d3	; $003AF2
loc_003AF4:
	move.l	#$FFFF0000,d1	; $003AF4
	move.w	#$0,d2	; $003AFA
	tst.b	(TITLE_ANIM_BUFFER).w	; $003AFE
	beq.s	loc_003B08	; $003B02
	move.w	#$6000,d2	; $003B04
loc_003B08:
	andi.l	#$FFFFFF,d1	; $003B08
	jsr	(Add_To_DMA_Queue).l	; $003B0E
loc_003B14:
	movea.l	(a2)+,a0	; $003B14
	lea	(TARGET_PALETTE).w,a1	; $003B16
	moveq	#$F,d0	; $003B1A
loc_003B1C:
	move.l	(a0)+,(a1)+	; $003B1C
	dbf	d0,loc_003B1C	; $003B1E
	tst.b	(TITLE_ANIM_BUFFER).w	; $003B22
	bne.s	loc_003B54	; $003B26
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003B28
	movea.l	(a2)+,a0	; $003B2C
	move.w	#$0,d0	; $003B2E
	bsr.w	Eni_Decomp	; $003B32
	move.w	#$2700,sr	; $003B36
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003B3A
	move.l	#$40000003,d0	; $003B3E
	moveq	#$27,d1	; $003B44
	moveq	#$1B,d2	; $003B46
	jsr	(Plane_Map_To_VRAM).l	; $003B48
	move.w	#$2300,sr	; $003B4E
	rts	; $003B52
loc_003B54:
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003B54
	movea.l	(a2)+,a0	; $003B58
	move.w	#$300,d0	; $003B5A
	cmpi.w	#$7,d7	; $003B5E
	bcc.s	loc_003B68	; $003B62
	move.w	#$0,d0	; $003B64
loc_003B68:
	bsr.w	Eni_Decomp	; $003B68
	move.w	#$2700,sr	; $003B6C
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $003B70
	move.l	#$60000003,d0	; $003B74
	moveq	#$27,d1	; $003B7A
	moveq	#$1B,d2	; $003B7C
	jsr	(Plane_Map_To_VRAM).l	; $003B7E
	move.w	#$2300,sr	; $003B84
	rts	; $003B88
Data_003B8A:
	dc.b $00,$05,$24,$AC,$00,$00,$3C,$96,$00,$05,$0E,$26,$00,$05,$24,$AC	; $003B8A data
	dc.b $00,$00,$3C,$B6,$00,$05,$0E,$E2,$00,$05,$24,$AC,$00,$00,$3C,$D6	; $003B9A data
	dc.b $00,$05,$0F,$A4,$00,$05,$24,$AC,$00,$00,$3C,$F6,$00,$05,$10,$68	; $003BAA data
	dc.b $00,$05,$24,$AC,$00,$00,$3D,$16,$00,$05,$11,$2C,$00,$05,$24,$AC	; $003BBA data
	dc.b $00,$00,$3D,$36,$00,$05,$11,$F0,$00,$05,$24,$AC,$00,$00,$3D,$56	; $003BCA data
	dc.b $00,$05,$12,$B6,$00,$05,$34,$0C,$00,$00,$3D,$76,$00,$05,$13,$B4	; $003BDA data
	dc.b $00,$05,$5A,$6C,$00,$00,$3D,$96,$00,$05,$14,$9E,$00,$05,$7D,$6C	; $003BEA data
	dc.b $00,$00,$3D,$B6,$00,$05,$15,$6C,$00,$05,$92,$4C,$00,$00,$3D,$D6	; $003BFA data
	dc.b $00,$05,$16,$30,$00,$05,$A5,$6C,$00,$00,$3D,$F6,$00,$05,$16,$CE	; $003C0A data
	dc.b $00,$05,$B7,$4C,$00,$00,$3E,$36,$00,$05,$17,$9E	; $003C1A data
Pal_Title:
	binclude "General/Title/Palettes/S3.bin"	; whole_file_exact_match
Pal_TitleSonic1:
	binclude "General/Title/Palettes/S3 Sonic 1.bin"	; whole_file_exact_match
Pal_TitleSonic2:
	binclude "General/Title/Palettes/S3 Sonic 2.bin"	; whole_file_exact_match
Pal_TitleSonic3:
	binclude "General/Title/Palettes/S3 Sonic 3.bin"	; whole_file_exact_match
Pal_TitleSonic4:
	binclude "General/Title/Palettes/S3 Sonic 3_003CF6.bin"	; whole_file_exact_match
Pal_TitleSonic5:
	binclude "General/Title/Palettes/S3 Sonic 3_003D16.bin"	; whole_file_exact_match
Pal_TitleSonic6:
	binclude "General/Title/Palettes/S3 Sonic 3_003D36.bin"	; whole_file_exact_match
Pal_TitleSonic7:
	binclude "General/Title/Palettes/S3 Sonic 3_003D56.bin"	; whole_file_exact_match
Pal_TitleSonic8:
	binclude "General/Title/Palettes/S3 Sonic 8.bin"	; whole_file_exact_match
Pal_TitleSonic9:
	binclude "General/Title/Palettes/S3 Sonic 9.bin"	; whole_file_exact_match
Pal_TitleSonicA:
	binclude "General/Title/Palettes/S3 Sonic A.bin"	; whole_file_exact_match
Pal_TitleSonicB:
	binclude "General/Title/Palettes/S3 Sonic B.bin"	; whole_file_exact_match
Pal_TitleSonicC:
	binclude "General/Title/Palettes/S3 Sonic C.bin"	; whole_file_exact_match
Pal_TitleSonicD:
	binclude "General/Title/Palettes/S3 Sonic D.bin"	; whole_file_exact_match
Obj_TitleBanner:
	move.l	#$51966,$C(a0)	; $003EB6
	move.w	#$E500,$A(a0)	; $003EBE
	move.w	#$80,$8(a0)	; $003EC4
	move.b	#$80,$7(a0)	; $003ECA
	move.b	#$40,$6(a0)	; $003ED0
	move.w	#$120,$10(a0)	; $003ED6
	move.w	#$F0,$14(a0)	; $003EDC
	move.w	#$400,$1A(a0)	; $003EE2
	move.l	#$FFA00000,$30(a0)	; $003EE8
	move.l	#Obj_TitleBanner_Main,(a0)	; $003EF0
Obj_TitleBanner_Main:
	move.b	$34(a0),d2	; $003EF6
	move.w	$1A(a0),d0	; $003EFA
	ext.l	d0	; $003EFE
	lsl.l	#8,d0	; $003F00
	add.l	d0,$30(a0)	; $003F02
	move.w	$30(a0),d0	; $003F06
	move.b	#$0,$34(a0)	; $003F0A
	move.w	#$40,d1	; $003F10
	cmpi.w	#$0,d0	; $003F14
	blt.s	loc_003F3E	; $003F18
	bne.s	loc_003F34	; $003F1A
	cmpi.w	#$FFA5,$1A(a0)	; $003F1C
	bne.s	loc_003F34	; $003F22
	move.l	#Obj_TitleBanner_Display,(a0)	; $003F24
	move.l	#$3FA2,(RESERVED_OBJECT_3).w	; $003F2A
	bra.s	loc_003F4C	; $003F32
loc_003F34:
	move.b	#$FF,$34(a0)	; $003F34
	move.w	#$FFC0,d1	; $003F3A
loc_003F3E:
	add.w	d1,$1A(a0)	; $003F3E
	cmp.b	$34(a0),d2	; $003F42
	beq.s	loc_003F4C	; $003F46
	asr.w	$1A(a0)	; $003F48
loc_003F4C:
	move.w	$30(a0),d0	; $003F4C
	neg.w	d0	; $003F50
	addi.w	#$F0,d0	; $003F52
	move.w	d0,$14(a0)	; $003F56
Obj_TitleBanner_Display:
	subq.b	#1,$24(a0)	; $003F5A
	bpl.s	loc_003F70	; $003F5E
	move.b	#$9,$24(a0)	; $003F60
	addq.b	#4,$23(a0)	; $003F66
	andi.b	#$1C,$23(a0)	; $003F6A
loc_003F70:
	moveq	#$0,d0	; $003F70
	move.b	$23(a0),d0	; $003F72
	move.l	Pal_TitleWaterRot(pc,d0.w),($FFFFFCDA).w	; $003F76
	jmp	(Draw_Sprite).l	; $003F7C
Pal_TitleWaterRot:
	dc.b $0E,$42,$0E,$C6,$0E,$82,$0E,$C6,$0E,$C6,$0E,$42,$0E,$C6,$0E,$82	; $003F82 data
	dc.b $0E,$C6,$0E,$42,$0E,$C6,$0E,$C6,$0E,$C6,$0E,$42,$0E,$82,$0E,$C6	; $003F92 data
Obj_TitleTM:
	move.l	#$51966,$C(a0)	; $003FA2
	move.w	#$E500,$A(a0)	; $003FAA
	move.w	#$188,$10(a0)	; $003FB0
	move.w	#$108,$14(a0)	; $003FB6
	move.w	#$80,$8(a0)	; $003FBC
	move.b	#$C,$7(a0)	; $003FC2
	move.b	#$4,$6(a0)	; $003FC8
	move.b	#$1,$22(a0)	; $003FCE
	move.l	#Obj_TitleTM_Display,(a0)	; $003FD4
Obj_TitleTM_Display:
	jmp	(Draw_Sprite).l	; $003FDA
OldDebugCode:
	lea	(Data_00401C).l,a1	; $003FE0
	move.w	($FFFFFFD6).w,d0	; $003FE6
	adda.w	d0,a1	; $003FEA
	move.b	(CTRL_1_PRESSED_TITLE).w,d0	; $003FEC
	andi.b	#$7F,d0	; $003FF0
	beq.s	locret_00401A	; $003FF4
	move.b	(CTRL_1_HELD_TITLE).w,d0	; $003FF6
	cmp.b	(a1),d0	; $003FFA
	bne.s	loc_004014	; $003FFC
	addq.w	#1,($FFFFFFD6).w	; $003FFE
	tst.b	$1(a1)	; $004002
	bne.s	locret_00401A	; $004006
	move.w	#$101,($FFFFFFD2).w	; $004008
	moveq	#-$47,d0	; $00400E
	bsr.w	Play_SFX	; $004010
loc_004014:
	move.w	#$0,($FFFFFFD6).w	; $004014
locret_00401A:
	rts	; $00401A
Data_00401C:
	dc.b $20,$30,$70,$10,$50,$70,$40,$60,$70,$71,$72,$00	; $00401C data
Obj_TitleCopyright:
	move.l	#$42B4,$C(a0)	; $004028
	move.w	#$E680,$A(a0)	; $004030
	move.w	#$158,$10(a0)	; $004036
	move.w	#$14C,$14(a0)	; $00403C
	move.w	#$80,$8(a0)	; $004042
	move.b	#$C,$7(a0)	; $004048
	move.b	#$4,$6(a0)	; $00404E
	move.b	#$3,$22(a0)	; $004054
	move.l	#Obj_TitleCopyright_Display,(a0)	; $00405A
Obj_TitleCopyright_Display:
	jmp	(Draw_Sprite).l	; $004060
Obj_TitleSelection:
	move.w	#$F0,$10(a0)	; $004066
	move.w	#$140,$14(a0)	; $00406C
	move.l	#$4342,$C(a0)	; $004072
	move.w	#$C6B0,$A(a0)	; $00407A
	andi.b	#$1,(TITLE_SCREEN_OPTION).w	; $004080
	move.b	(TITLE_SCREEN_OPTION).w,$22(a0)	; $004086
	move.b	#$8,$22(a0)	; $00408C
	move.l	#$4098,(a0)	; $004092
	move.b	(CTRL_1_HELD).w,d0	; $004098
	cmpi.b	#$71,d0	; $00409C
	bne.s	loc_0040B0	; $0040A0
	move.l	#$40B6,($FFFFB206).w	; $0040A2
	move.w	#$0,(CTRL_1_HELD).w	; $0040AA
loc_0040B0:
	jmp	(Draw_Sprite).l	; $0040B0
DemoTitle_StageSelector:
	move.w	#$158,$10(a0)	; $0040B6
	move.w	#$140,$14(a0)	; $0040BC
	move.l	#$4342,$C(a0)	; $0040C2
	move.w	#$C6B0,$A(a0)	; $0040CA
	move.b	(CURRENT_SPECIAL_STAGE).w,$22(a0)	; $0040D0
	move.l	#$40DC,(a0)	; $0040D6
	moveq	#$0,d2	; $0040DC
	move.b	(CURRENT_SPECIAL_STAGE).w,d2	; $0040DE
	move.b	(CTRL_1_PRESSED).w,d0	; $0040E2
	btst	#$0,d0	; $0040E6
	beq.s	loc_0040F4	; $0040EA
	subq.b	#1,d2	; $0040EC
	bcc.s	loc_0040F4	; $0040EE
	move.b	#$7,d2	; $0040F0
loc_0040F4:
	btst	#$1,d0	; $0040F4
	beq.s	loc_004104	; $0040F8
	addq.b	#1,d2	; $0040FA
loc_0040FC:
	cmpi.b	#$8,d2	; $0040FC
	bcs.s	loc_004104	; $004100
	moveq	#$0,d2	; $004102
loc_004104:
	move.b	d2,$22(a0)	; $004104
	move.b	d2,(CURRENT_SPECIAL_STAGE).w	; $004108
	andi.b	#$3,d0	; $00410C
	beq.s	loc_00411A	; $004110
	moveq	#$5B,d0	; $004112
	jsr	(Play_SFX).l	; $004114
loc_00411A:
	jmp	(Draw_Sprite).l	; $00411A
Obj_TitleSonicFinger:
	move.l	#$460A,$C(a0)	; $004120
	move.w	#$A400,$A(a0)	; $004128
	move.w	#$148,$10(a0)	; $00412E
	move.w	#$DC,$14(a0)	; $004134
	move.w	#$180,$8(a0)	; $00413A
	move.b	#$18,$7(a0)	; $004140
	move.b	#$1C,$6(a0)	; $004146
	move.l	#Obj_TitleSonicFinger_Display,(a0)	; $00414C
Obj_TitleSonicFinger_Display:
	lea	(Ani_TitleSonicFinger).l,a1	; $004152
	jsr	(Animate_Sprite).l	; $004158
	jmp	(Draw_Sprite).l	; $00415E
Ani_TitleSonicFinger:
	dc.b $00,$02	; $004164 data
byte_004166:
	dc.b $05,$04,$04,$04,$04,$04,$04,$00,$04,$01,$04,$00,$04,$01,$04,$00	; $004166 data
	dc.b $04,$01,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$FF	; $004176 data
Obj_TitleSonicWink:
	move.l	#$460A,$C(a0)	; $004184
	move.w	#$A400,$A(a0)	; $00418C
	move.w	#$F8,$10(a0)	; $004192
	move.w	#$C8,$14(a0)	; $004198
	move.w	#$180,$8(a0)	; $00419E
	move.b	#$10,$7(a0)	; $0041A4
	move.b	#$18,$6(a0)	; $0041AA
	move.l	#Obj_TitleSonicWink_Display,(a0)	; $0041B0
Obj_TitleSonicWink_Display:
	lea	(Data_0041C8).l,a1	; $0041B6
	jsr	(Animate_SpriteIrregularDelay).l	; $0041BC
	jmp	(Draw_Sprite).l	; $0041C2
Data_0041C8:
	dc.b $00,$02,$02,$01,$03,$07,$02,$05,$04,$67,$04,$2F,$FF,$00	; $0041C8 data
Obj_TitleTailsPlane:
	move.l	#$4666,$C(a0)	; $0041D6
	move.w	#$6400,$A(a0)	; $0041DE
	move.w	#$0,$10(a0)	; $0041E4
	move.w	#$C0,$14(a0)	; $0041EA
	move.w	#$380,$8(a0)	; $0041F0
	move.b	#$18,$7(a0)	; $0041F6
	move.b	#$8,$6(a0)	; $0041FC
	move.l	#loc_004208,(a0)	; $004202
loc_004208:
	tst.b	$30(a0)	; $004208
	bne.s	loc_00422E	; $00420C
	addq.w	#1,$10(a0)	; $00420E
	cmpi.w	#$240,$10(a0)	; $004212
	bne.s	loc_00422C	; $004218
	move.b	#$1,$30(a0)	; $00421A
	bset	#$0,$2A(a0)	; $004220
	move.w	#$D0,$14(a0)	; $004226
loc_00422C:
	bra.s	loc_00424C	; $00422C
loc_00422E:
	subq.w	#1,$10(a0)	; $00422E
	cmpi.w	#$0,$10(a0)	; $004232
	bne.s	loc_00424C	; $004238
	move.b	#$0,$30(a0)	; $00423A
	bclr	#$0,$2A(a0)	; $004240
	move.w	#$C0,$14(a0)	; $004246
loc_00424C:
	lea	(Data_00425E).l,a1	; $00424C
	jsr	(Animate_Sprite).l	; $004252
	jmp	(Draw_Sprite).l	; $004258
Data_00425E:
	dc.b $00,$02,$01,$00,$01,$02,$03,$04,$05,$FF	; $00425E data
S3_Level_Select_Code:
	lea	(LSelect3CodeDat).l,a1	; $004268
	move.w	($FFFFFFD4).w,d0	; $00426E
	adda.w	d0,a1	; $004272
	move.b	(CTRL_1_PRESSED_TITLE).w,d0	; $004274
	andi.b	#$7F,d0	; $004278
	beq.s	locret_0042A8	; $00427C
	move.b	(CTRL_1_HELD_TITLE).w,d0	; $00427E
	cmp.b	(a1),d0	; $004282
	bne.s	loc_0042A2	; $004284
	addq.w	#1,($FFFFFFD4).w	; $004286
	tst.b	$1(a1)	; $00428A
	bne.s	locret_0042A8	; $00428E
	move.w	#$101,($FFFFFFD0).w	; $004290
	move.w	#$101,($FFFFFFD2).w	; $004296
	moveq	#$33,d0	; $00429C
	bsr.w	Play_SFX	; $00429E
loc_0042A2:
	move.w	#$0,($FFFFFFD4).w	; $0042A2
locret_0042A8:
	rts	; $0042A8
LSelect3CodeDat:
	dc.b $01,$01,$02,$02,$01,$01,$01,$01,$00,$00	; $0042AA data
Map_TitleScreenText:
	dc.b $00,$08,$00,$34,$00,$60,$00,$7A	; $0042B4 data
word_0042BC:
	dc.b $00,$07,$00,$0C,$20,$00,$00,$00,$00,$0C,$20,$04,$00,$20,$00,$0C	; $0042BC data
	dc.b $20,$08,$00,$40,$10,$0C,$00,$0C,$00,$00,$10,$0C,$00,$10,$00,$20	; $0042CC data
	dc.b $10,$0C,$00,$14,$00,$40,$00,$04,$20,$24,$FF,$EC	; $0042DC data
word_0042E8:
	dc.b $00,$07,$00,$0C,$00,$00,$00,$00,$00,$0C,$00,$04,$00,$20,$00,$0C	; $0042E8 data
	dc.b $00,$08,$00,$40,$10,$0C,$20,$0C,$00,$00,$10,$0C,$20,$10,$00,$20	; $0042F8 data
	dc.b $10,$0C,$20,$14,$00,$40,$10,$04,$20,$24,$FF,$EC	; $004308 data
word_004314:
	dc.b $00,$04,$08,$0C,$20,$18,$00,$00,$08,$0C,$20,$1C,$00,$20,$08,$0C	; $004314 data
	dc.b $20,$20,$00,$40,$08,$04,$20,$24,$FF,$EC	; $004324 data
word_00432E:
	dc.b $00,$03,$00,$00,$00,$26,$00,$00,$00,$0C,$00,$27,$00,$10,$00,$0C	; $00432E data
	dc.b $00,$2B,$00,$38,$00,$12,$00,$1A,$00,$22,$00,$2A,$00,$32,$00,$3A	; $00433E data
	dc.b $00,$42,$00,$4A,$00,$52,$00,$01,$00,$00,$00,$0C,$00,$00,$00,$01	; $00434E data
	dc.b $00,$00,$00,$0D,$00,$00,$00,$01,$00,$00,$00,$0E,$00,$00,$00,$01	; $00435E data
	dc.b $00,$00,$00,$0F,$00,$00,$00,$01,$00,$00,$00,$10,$00,$00,$00,$01	; $00436E data
	dc.b $00,$00,$00,$11,$00,$00,$00,$01,$00,$00,$00,$12,$00,$00,$00,$01	; $00437E data
	dc.b $00,$00,$00,$13,$00,$00,$00,$03,$00,$0C,$20,$00,$00,$00,$00,$0C	; $00438E data
	dc.b $20,$04,$00,$20,$00,$0C,$20,$08,$00,$40	; $00439E data
ArtNem_TitleScreenText:
	binclude "General/Title/Nemesis Art/S3 Screen Text.bin"	; whole_file_exact_match
Map_TitleSonicAnim:
	dc.b $00,$0A,$00,$24,$00,$3E,$00,$4C,$00,$5A	; $00460A data
word_004614:
	dc.b $00,$04,$E4,$0B,$00,$00,$FF,$E8,$E4,$0B,$00,$0C,$00,$00,$04,$0A	; $004614 data
	dc.b $00,$18,$FF,$E8,$04,$0A,$00,$21,$00,$00	; $004624 data
word_00462E:
	dc.b $00,$04,$E4,$0B,$00,$2A,$FF,$E8,$E4,$0B,$00,$36,$00,$00,$04,$0A	; $00462E data
	dc.b $00,$42,$FF,$E8,$04,$0A,$00,$4B,$00,$00	; $00463E data
word_004648:
	dc.b $00,$02,$E8,$0F,$00,$54,$FF,$F0,$08,$0D,$00,$64,$FF,$F0	; $004648 data
word_004656:
	dc.b $00,$02,$E8,$0F,$00,$6C,$FF,$F0,$08,$0D,$00,$7C,$FF,$F0	; $004656 data
word_004664:
	dc.b $00,$00	; $004664 data
Map_TitleTailsPlane:
	dc.b $00,$0C,$00,$1A,$00,$28,$00,$36,$00,$44,$00,$52	; $004666 data
word_004672:
	dc.b $00,$02,$F4,$0E,$00,$84,$FF,$E8,$F4,$06,$00,$9C,$00,$08	; $004672 data
word_004680:
	dc.b $00,$02,$F4,$0E,$00,$90,$FF,$E8,$F4,$06,$00,$A2,$00,$08	; $004680 data
word_00468E:
	dc.b $00,$02,$F4,$0E,$00,$84,$FF,$E8,$F4,$06,$00,$A8,$00,$08	; $00468E data
word_00469C:
	dc.b $00,$02,$F4,$0E,$00,$90,$FF,$E8,$F4,$06,$00,$9C,$00,$08	; $00469C data
word_0046AA:
	dc.b $00,$02,$F4,$0E,$00,$84,$FF,$E8,$F4,$06,$00,$A2,$00,$08	; $0046AA data
word_0046B8:
	dc.b $00,$02,$F4,$0E,$00,$90,$FF,$E8,$F4,$06,$00,$A8,$00,$08	; $0046B8 data
ArtNem_DemoStageSelector:
	binclude "General/Title/Nemesis Art/Demo Stage Selector.bin"	; Nemesis stream consumed through 480F; 704 output bytes
	dc.b $00	; $00480F data

 if * <> $4810
  fatal "Section size changed: General/Title/Code.asm"
 endif
