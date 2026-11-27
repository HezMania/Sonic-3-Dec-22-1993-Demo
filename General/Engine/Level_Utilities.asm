; ROM $00A1EE-$01140A (end exclusive)
 if * <> $A1EE
  fatal "Section start moved: General/Engine/Level_Utilities.asm"
 endif

Data_00A1EE:
	dc.b $07,$40	; $00A1EE data
ArtKos_SSResultsGeneral:
	dc.b $21,$C6,$00,$FF,$0D,$FC,$D1,$FC,$88,$31,$11,$F5,$FC,$01,$FC,$D1	; $00A1F0 data
	dc.b $86,$FF,$FC,$11,$FC,$0D,$C1,$CD,$00,$0C,$1C,$DF,$00,$7F,$38,$DC	; $00A200 data
	dc.b $CC,$F0,$00,$DD,$DD,$F0,$0D,$FC,$DD,$0C,$CC,$0C,$C3,$FF,$DC,$1C	; $00A210 data
	dc.b $FF,$C1,$C1,$ED,$1C,$00,$00,$1D,$FC,$FE,$FF,$10,$11,$DF,$FF,$1F	; $00A220 data
	dc.b $FC,$F1,$08,$23,$CA,$FC,$EF,$11,$EF,$00,$00,$C2,$F3,$D4,$FC,$00	; $00A230 data
	dc.b $00,$CC,$EF,$C4,$FC,$C6,$08,$C1,$F0,$C1,$F0,$C1,$87,$88,$F3,$01	; $00A240 data
	dc.b $C1,$CF,$EB,$1C,$DA,$00,$10,$8C,$FD,$FC,$FD,$11,$03,$00,$F9,$1D	; $00A250 data
	dc.b $82,$BA,$82,$00,$10,$E1,$F5,$C8,$C0,$21,$12,$9C,$CD,$C4,$BC,$02	; $00A260 data
	dc.b $20,$7C,$F3,$6C,$BF,$C6,$CC,$64,$C1,$C4,$1C,$94,$00,$18,$D0,$CF	; $00A270 data
	dc.b $C8,$F7,$D1,$93,$11,$CF,$0D,$6E,$FF,$F8,$0E,$0D,$67,$01,$30,$C0	; $00A280 data
	dc.b $35,$73,$C1,$F0,$00,$92,$C2,$DC,$7A,$C8,$40,$32,$FF,$F8,$0A,$DF	; $00A290 data
	dc.b $88,$FC,$FE,$1C,$2A,$00,$40,$80,$FC,$FC,$FC,$F4,$FA,$0A,$C4,$C0	; $00A2A0 data
	dc.b $00,$F9,$FF,$F8,$08,$80,$0C,$FB,$D0,$35,$40,$04,$41,$60,$C7,$3F	; $00A2B0 data
	dc.b $00,$0E,$37,$EF,$5C,$1C,$FC,$0C,$CC,$48,$28,$F8,$3F,$40,$41,$00	; $00A2C0 data
	dc.b $F9,$10,$91,$ED,$24,$C4,$7F,$12,$B2,$FC,$F8,$0A,$83,$F8,$09,$F0	; $00A2D0 data
	dc.b $9C,$14,$04,$AA,$7F,$F8,$0D,$6B,$EC,$E4,$FD,$88,$FC,$FC,$FC,$04	; $00A2E0 data
	dc.b $40,$FF,$F8,$0B,$F0,$DE,$89,$B2,$0A,$94,$FF,$F8,$0F,$80,$E4,$FF	; $00A2F0 data
	dc.b $80,$F0,$59,$DC,$F6,$40,$A4,$C9,$CB,$C3,$BB,$80,$F0,$0F,$AA,$8A	; $00A300 data
	dc.b $0C,$F8,$0E,$FC,$F8,$0D,$7F,$F0,$15,$EC,$FC,$E4,$FE,$98,$F2,$FC	; $00A310 data
	dc.b $F8,$18,$95,$08,$1B,$0C,$80,$F5,$7F,$EA,$FC,$F4,$00,$80,$EC,$40	; $00A320 data
	dc.b $E4,$40,$54,$C1,$F8,$FF,$F8,$32,$81,$F8,$0B,$55,$FC,$00,$FA,$08	; $00A330 data
	dc.b $FC,$F1,$D8,$A1,$DF,$FC,$1D,$B4,$EC,$D1,$11,$DC,$FD,$2A,$43,$00	; $00A340 data
	dc.b $F9,$8D,$EA,$C5,$E2,$41,$F8,$15,$58,$D5,$1F,$1B,$C5,$84,$F1,$1F	; $00A350 data
	dc.b $C0,$F1,$1F,$C7,$FC,$FC,$EC,$21,$56,$CD,$F1,$40,$DF,$40,$F0,$40	; $00A360 data
	dc.b $F8,$11,$24,$F8,$09,$4D,$A2,$40,$F0,$35,$24,$E2,$CC,$C4,$40,$E8	; $00A370 data
	dc.b $1D,$A0,$4A,$0C,$3C,$EA,$40,$E8,$0E,$C4,$EB,$A8,$41,$0A,$36,$FF	; $00A380 data
	dc.b $FC,$F8,$09,$81,$F0,$0B,$FF,$A1,$F1,$1C,$99,$F1,$C1,$56,$AA,$C1	; $00A390 data
	dc.b $0D,$41,$F8,$0B,$45,$FE,$F8,$11,$EC,$F1,$C8,$24,$C0,$F4,$64,$77	; $00A3A0 data
	dc.b $7C,$B4,$F2,$88,$32,$FC,$D8,$E6,$8D,$C4,$F3,$BC,$2A,$AB,$C0,$C3	; $00A3B0 data
	dc.b $F3,$A7,$DA,$BF,$C0,$E0,$0A,$3C,$DB,$02,$22,$FC,$F8,$0C,$5C,$E9	; $00A3C0 data
	dc.b $55,$FC,$14,$48,$C4,$BD,$FC,$FD,$F4,$EC,$AA,$08,$E4,$48,$EA,$FC	; $00A3D0 data
	dc.b $FF,$40,$DE,$FC,$FD,$9A,$48,$C8,$DF,$FC,$18,$81,$44,$0A,$FC,$F4	; $00A3E0 data
	dc.b $EC,$E4,$FE,$40,$E8,$2E,$A2,$D5,$3F,$FF,$D1,$44,$C0,$E6,$DC,$C0	; $00A3F0 data
	dc.b $F8,$2B,$80,$F4,$C0,$D2,$56,$D5,$1D,$C0,$E3,$1D,$84,$E3,$C0,$F4	; $00A400 data
	dc.b $D1,$E9,$8C,$F1,$40,$F5,$EF,$FE,$20,$22,$0C,$D7,$98,$FC,$8C,$BF	; $00A410 data
	dc.b $92,$04,$90,$FC,$00,$FA,$04,$4A,$24,$84,$04,$D2,$80,$ED,$CC,$C4	; $00A420 data
	dc.b $C0,$EC,$AB,$28,$F1,$58,$EC,$80,$F2,$8D,$F1,$46,$00,$FB,$46,$89	; $00A430 data
	dc.b $F1,$00,$F1,$0C,$D3,$01,$44,$15,$D4,$8C,$FF,$C3,$74,$EB,$C0,$CB	; $00A440 data
	dc.b $B8,$CA,$64,$55,$83,$80,$F0,$1F,$CC,$84,$FD,$88,$FE,$F9,$EB,$C0	; $00A450 data
	dc.b $CA,$94,$A9,$9B,$80,$F0,$20,$98,$FC,$0C,$52,$C2,$FC,$FD,$3C,$CA	; $00A460 data
	dc.b $FC,$0E,$FC,$9C,$98,$24,$0E,$94,$0E,$14,$FF,$FE,$F4,$13,$23,$80	; $00A470 data
	dc.b $FE,$DC,$98,$FC,$2B,$4B,$11,$FC,$AC,$F2,$FC,$E0,$DF,$63,$54,$FC	; $00A480 data
	dc.b $1C,$FC,$CD,$FC,$FF,$FE,$00,$FA,$15,$00,$80,$FE,$40,$D2,$00,$F0	; $00A490 data
	dc.b $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $00A4A0 data
Render_HUD_P1:
	tst.w	($FFFFFFFA).w	; $00A4B0
	bne.s	Render_HUD	; $00A4B4
	rts	; $00A4B6
Render_HUD:
	cmpi.b	#$13,(CURRENT_ZONE).w	; $00A4B8
	bcs.s	loc_00A4D4	; $00A4BE
	moveq	#$8,d4	; $00A4C0
	btst	#$3,($FFFFFE05).w	; $00A4C2
	bne.s	loc_00A4F0	; $00A4C8
	tst.w	(RING_COUNT).w	; $00A4CA
	bne.s	loc_00A4F0	; $00A4CE
	addq.w	#2,d4	; $00A4D0
	bra.s	loc_00A4F0	; $00A4D2
loc_00A4D4:
	moveq	#$0,d4	; $00A4D4
	btst	#$3,($FFFFFE05).w	; $00A4D6
	bne.s	loc_00A4F0	; $00A4DC
	tst.w	(RING_COUNT).w	; $00A4DE
	bne.s	loc_00A4E6	; $00A4E2
	addq.w	#2,d4	; $00A4E4
loc_00A4E6:
	cmpi.b	#$9,($FFFFFE23).w	; $00A4E6
	bne.s	loc_00A4F0	; $00A4EC
	addq.w	#4,d4	; $00A4EE
loc_00A4F0:
	move.b	(LEVEL_STARTED_FLAG).w,d0	; $00A4F0
	ext.w	d0	; $00A4F4
	bpl.s	loc_00A4FE	; $00A4F6
	addq.w	#8,d0	; $00A4F8
	move.b	d0,(LEVEL_STARTED_FLAG).w	; $00A4FA
loc_00A4FE:
	addi.w	#$8F,d0	; $00A4FE
	move.w	#$108,d1	; $00A502
	move.w	#$86CA,d5	; $00A506
	lea	Map_HUD(pc),a1	; $00A50A
	adda.w	$0(a1,d4.w),a1	; $00A50E
	move.w	(a1)+,d4	; $00A512
	subq.w	#1,d4	; $00A514
	bmi.s	locret_00A51E	; $00A516
	jmp	(sub_008D62).l	; $00A518
locret_00A51E:
	rts	; $00A51E
Render_HUD_P2:
	rts	; $00A520
Map_HUD:
	dc.b $00,$0C,$00,$4A,$00,$7C,$00,$B4,$00,$E0,$01,$00	; $00A522 data
word_00A52E:
	dc.b $00,$0A,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00A52E data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$10,$00,$00,$90,$0D,$20,$28,$00,$28	; $00A53E data
	dc.b $A0,$0D,$20,$08,$00,$00,$A0,$01,$20,$00,$00,$20,$A0,$09,$20,$30	; $00A54E data
	dc.b $00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00A55E data
word_00A56C:
	dc.b $00,$08,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00A56C data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$10,$00,$00,$90,$0D,$20,$28,$00,$28	; $00A57C data
	dc.b $A0,$09,$20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E	; $00A58C data
	dc.b $00,$10	; $00A59C data
word_00A59E:
	dc.b $00,$09,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00A59E data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$28,$00,$28,$A0,$0D,$20,$08,$00,$00	; $00A5AE data
	dc.b $A0,$01,$20,$00,$00,$20,$A0,$09,$20,$30,$00,$30,$40,$05,$01,$0A	; $00A5BE data
	dc.b $00,$00,$40,$0D,$21,$0E,$00,$10	; $00A5CE data
word_00A5D6:
	dc.b $00,$07,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00A5D6 data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$28,$00,$28,$A0,$09,$20,$30,$00,$30	; $00A5E6 data
	dc.b $40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00A5F6 data
word_00A602:
	dc.b $00,$05,$80,$0D,$20,$08,$00,$00,$80,$01,$20,$00,$00,$20,$80,$09	; $00A602 data
	dc.b $20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00A612 data
word_00A622:
	dc.b $00,$03,$80,$09,$20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D	; $00A622 data
	dc.b $21,$0E,$00,$10	; $00A632 data
HUD_AddToScore:
	move.b	#$1,(UPDATE_HUD_SCORE).w	; $00A636
	lea	(SCORE).w,a3	; $00A63C
	add.l	d0,(a3)	; $00A640
	move.l	#$F423F,d1	; $00A642
	cmp.l	(a3),d1	; $00A648
	bhi.s	loc_00A64E	; $00A64A
	move.l	d1,(a3)	; $00A64C
loc_00A64E:
	move.l	(a3),d0	; $00A64E
	cmp.l	(NEXT_EXTRA_LIFE_SCORE).w,d0	; $00A650
	bcs.s	locret_00A670	; $00A654
	addi.l	#$1388,(NEXT_EXTRA_LIFE_SCORE).w	; $00A656
	addq.b	#1,(LIFE_COUNT).w	; $00A65E
	addq.b	#1,(UPDATE_HUD_LIFE_COUNT).w	; $00A662
	move.w	#$2A,d0	; $00A666
	jmp	(Play_Music).l	; $00A66A
locret_00A670:
	rts	; $00A670
UpdateHUD:
	nop	; $00A672
	lea	($C00000).l,a6	; $00A674
	tst.w	($FFFFFFD8).w	; $00A67A
	bne.w	loc_00A7DE	; $00A67E
	tst.w	($FFFFFFFA).w	; $00A682
	bne.w	loc_00A754	; $00A686
	tst.b	(UPDATE_HUD_SCORE).w	; $00A68A
	beq.s	loc_00A6A2	; $00A68E
	clr.b	(UPDATE_HUD_SCORE).w	; $00A690
	move.l	#$5C800003,d0	; $00A694
	move.l	(SCORE).w,d1	; $00A69A
	bsr.w	DrawSixDigitNumber	; $00A69E
loc_00A6A2:
	tst.b	(UPDATE_HUD_RING_COUNT).w	; $00A6A2
	beq.s	loc_00A6C2	; $00A6A6
	bpl.s	loc_00A6AE	; $00A6A8
	bsr.w	HUD_DrawZeroRings	; $00A6AA
loc_00A6AE:
	clr.b	(UPDATE_HUD_RING_COUNT).w	; $00A6AE
	move.l	#$5F400003,d0	; $00A6B2
	moveq	#$0,d1	; $00A6B8
	move.w	(RING_COUNT).w,d1	; $00A6BA
	bsr.w	DrawThreeDigitNumber	; $00A6BE
loc_00A6C2:
	tst.b	(UPDATE_HUD_TIMER).w	; $00A6C2
	bpl.s	loc_00A6D0	; $00A6C6
	move.b	#$1,(UPDATE_HUD_TIMER).w	; $00A6C8
	bra.s	loc_00A70A	; $00A6CE
loc_00A6D0:
	beq.s	loc_00A72A	; $00A6D0
	tst.w	(GAME_PAUSED).w	; $00A6D2
	bne.s	loc_00A72A	; $00A6D6
	lea	(TIMER).w,a1	; $00A6D8
	cmpi.l	#$93B3B,(a1)+	; $00A6DC
	beq.w	UpdateHUD_TimeOver	; $00A6E2
	addq.b	#1,-(a1)	; $00A6E6
	cmpi.b	#$3C,(a1)	; $00A6E8
	bcs.s	loc_00A72A	; $00A6EC
	move.b	#$0,(a1)	; $00A6EE
	addq.b	#1,-(a1)	; $00A6F2
	cmpi.b	#$3C,(a1)	; $00A6F4
	bcs.s	loc_00A70A	; $00A6F8
	move.b	#$0,(a1)	; $00A6FA
	addq.b	#1,-(a1)	; $00A6FE
	cmpi.b	#$9,(a1)	; $00A700
	bcs.s	loc_00A70A	; $00A704
	move.b	#$9,(a1)	; $00A706
loc_00A70A:
	move.l	#$5E400003,d0	; $00A70A
	moveq	#$0,d1	; $00A710
	move.b	($FFFFFE23).w,d1	; $00A712
	bsr.w	DrawSingleDigitNumber	; $00A716
	move.l	#$5EC00003,d0	; $00A71A
	moveq	#$0,d1	; $00A720
	move.b	($FFFFFE24).w,d1	; $00A722
	bsr.w	DrawTwoDigitNumber	; $00A726
loc_00A72A:
	tst.b	(UPDATE_HUD_LIFE_COUNT).w	; $00A72A
	beq.s	locret_00A738	; $00A72E
	clr.b	(UPDATE_HUD_LIFE_COUNT).w	; $00A730
	bsr.w	HUD_Lives	; $00A734
locret_00A738:
	rts	; $00A738
UpdateHUD_TimeOver:
	clr.b	(UPDATE_HUD_TIMER).w	; $00A73A
	lea	(PLAYER_1).w,a0	; $00A73E
	cmpi.b	#$6,$5(a0)	; $00A742
	bcc.s	loc_00A74C	; $00A748
	movea.l	a0,a2	; $00A74A
loc_00A74C:
	move.b	#$1,(TIME_OVER_FLAG).w	; $00A74C
	rts	; $00A752
loc_00A754:
	bsr.w	HUD_Debug	; $00A754
	tst.b	(UPDATE_HUD_RING_COUNT).w	; $00A758
	beq.s	loc_00A778	; $00A75C
	bpl.s	loc_00A764	; $00A75E
	bsr.w	HUD_DrawZeroRings	; $00A760
loc_00A764:
	clr.b	(UPDATE_HUD_RING_COUNT).w	; $00A764
	move.l	#$5F400003,d0	; $00A768
	moveq	#$0,d1	; $00A76E
	move.w	(RING_COUNT).w,d1	; $00A770
	bsr.w	DrawThreeDigitNumber	; $00A774
loc_00A778:
	move.l	#$5E400003,d0	; $00A778
	moveq	#$0,d1	; $00A77E
	move.w	(LAG_FRAME_COUNT).w,d1	; $00A780
	bsr.w	DrawSingleDigitNumber	; $00A784
	move.l	#$5EC00003,d0	; $00A788
	moveq	#$0,d1	; $00A78E
	move.b	(SPRITES_DRAWN).w,d1	; $00A790
	bsr.w	DrawTwoDigitNumber	; $00A794
	tst.b	(UPDATE_HUD_LIFE_COUNT).w	; $00A798
	beq.s	loc_00A7A6	; $00A79C
	clr.b	(UPDATE_HUD_LIFE_COUNT).w	; $00A79E
	bsr.w	HUD_Lives	; $00A7A2
loc_00A7A6:
	tst.w	(GAME_PAUSED).w	; $00A7A6
	bne.s	locret_00A7DC	; $00A7AA
	lea	(TIMER).w,a1	; $00A7AC
	cmpi.l	#$93B3B,(a1)+	; $00A7B0
	nop	; $00A7B6
	addq.b	#1,-(a1)	; $00A7B8
	cmpi.b	#$3C,(a1)	; $00A7BA
	bcs.s	locret_00A7DC	; $00A7BE
	move.b	#$0,(a1)	; $00A7C0
	addq.b	#1,-(a1)	; $00A7C4
	cmpi.b	#$3C,(a1)	; $00A7C6
	bcs.s	locret_00A7DC	; $00A7CA
	move.b	#$0,(a1)	; $00A7CC
	addq.b	#1,-(a1)	; $00A7D0
	cmpi.b	#$9,(a1)	; $00A7D2
	bcs.s	locret_00A7DC	; $00A7D6
	move.b	#$9,(a1)	; $00A7D8
locret_00A7DC:
	rts	; $00A7DC
loc_00A7DE:
	tst.w	($FFFFFFFA).w	; $00A7DE
	bne.w	HUD_Debug	; $00A7E2
	rts	; $00A7E6
HUD_DrawZeroRings:
	move.l	#$5F400003,($C00004).l	; $00A7E8
	lea	HUD_Zero_Rings(pc),a2	; $00A7F2
	move.w	#$2,d2	; $00A7F6
	bra.s	loc_00A81E	; $00A7FA
HUD_DrawInitial:
	lea	($C00000).l,a6	; $00A7FC
	bsr.w	HUD_Lives	; $00A802
	tst.w	($FFFFFFD8).w	; $00A806
	bne.s	locret_00A84A	; $00A80A
	move.l	#$5C400003,($C00004).l	; $00A80C
	lea	HUD_Initial_Parts(pc),a2	; $00A816
	move.w	#$E,d2	; $00A81A
loc_00A81E:
	lea	ArtUnc_HUDDigits(pc),a1	; $00A81E
loc_00A822:
	move.w	#$F,d1	; $00A822
	move.b	(a2)+,d0	; $00A826
	bmi.s	loc_00A83E	; $00A828
	ext.w	d0	; $00A82A
	lsl.w	#5,d0	; $00A82C
	lea	$0(a1,d0.w),a3	; $00A82E
loc_00A832:
	move.l	(a3)+,(a6)	; $00A832
	dbf	d1,loc_00A832	; $00A834
loc_00A838:
	dbf	d2,loc_00A822	; $00A838
	rts	; $00A83C
loc_00A83E:
	move.l	#$0,(a6)	; $00A83E
	dbf	d1,loc_00A83E	; $00A844
	bra.s	loc_00A838	; $00A848
locret_00A84A:
	rts	; $00A84A
HUD_Initial_Parts:
	dc.b $16,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$14,$00,$00	; $00A84C data
HUD_Zero_Rings:
	dc.b $FF,$FF,$00,$00	; $00A858 data
HUD_Debug:
	move.l	#$5C400003,($C00004).l	; $00A85C
	move.w	(CAMERA_X_POS).w,d1	; $00A866
	swap	d1	; $00A86A
	move.w	($FFFFB010).w,d1	; $00A86C
	bsr.s	sub_00A87C	; $00A870
	move.w	(CAMERA_Y_POS).w,d1	; $00A872
	swap	d1	; $00A876
	move.w	($FFFFB014).w,d1	; $00A878
sub_00A87C:
	moveq	#$7,d6	; $00A87C
	lea	(ArtUnc_DebugDigits).l,a1	; $00A87E
loc_00A884:
	rol.w	#4,d1	; $00A884
	move.w	d1,d2	; $00A886
	andi.w	#$F,d2	; $00A888
	cmpi.w	#$A,d2	; $00A88C
	bcs.s	loc_00A896	; $00A890
	addi.w	#$7,d2	; $00A892
loc_00A896:
	lsl.w	#5,d2	; $00A896
	lea	$0(a1,d2.w),a3	; $00A898
	move.l	(a3)+,(a6)	; $00A89C
	move.l	(a3)+,(a6)	; $00A89E
	move.l	(a3)+,(a6)	; $00A8A0
	move.l	(a3)+,(a6)	; $00A8A2
	move.l	(a3)+,(a6)	; $00A8A4
	move.l	(a3)+,(a6)	; $00A8A6
	move.l	(a3)+,(a6)	; $00A8A8
	move.l	(a3)+,(a6)	; $00A8AA
	swap	d1	; $00A8AC
	dbf	d6,loc_00A884	; $00A8AE
	rts	; $00A8B2
DrawThreeDigitNumber:
	lea	(dword_00A980).l,a2	; $00A8B4
	moveq	#$2,d6	; $00A8BA
	bra.s	loc_00A8C6	; $00A8BC
DrawSixDigitNumber:
	lea	(dword_00A974).l,a2	; $00A8BE
	moveq	#$5,d6	; $00A8C4
loc_00A8C6:
	moveq	#$0,d4	; $00A8C6
	lea	ArtUnc_HUDDigits(pc),a1	; $00A8C8
loc_00A8CC:
	moveq	#$0,d2	; $00A8CC
	move.l	(a2)+,d3	; $00A8CE
loc_00A8D0:
	sub.l	d3,d1	; $00A8D0
	bcs.s	loc_00A8D8	; $00A8D2
	addq.w	#1,d2	; $00A8D4
	bra.s	loc_00A8D0	; $00A8D6
loc_00A8D8:
	add.l	d3,d1	; $00A8D8
	tst.w	d2	; $00A8DA
	beq.s	loc_00A8E2	; $00A8DC
	move.w	#$1,d4	; $00A8DE
loc_00A8E2:
	tst.w	d4	; $00A8E2
	beq.s	loc_00A910	; $00A8E4
	lsl.w	#6,d2	; $00A8E6
	move.l	d0,$4(a6)	; $00A8E8
	lea	$0(a1,d2.w),a3	; $00A8EC
	move.l	(a3)+,(a6)	; $00A8F0
	move.l	(a3)+,(a6)	; $00A8F2
	move.l	(a3)+,(a6)	; $00A8F4
	move.l	(a3)+,(a6)	; $00A8F6
	move.l	(a3)+,(a6)	; $00A8F8
	move.l	(a3)+,(a6)	; $00A8FA
	move.l	(a3)+,(a6)	; $00A8FC
	move.l	(a3)+,(a6)	; $00A8FE
	move.l	(a3)+,(a6)	; $00A900
	move.l	(a3)+,(a6)	; $00A902
	move.l	(a3)+,(a6)	; $00A904
	move.l	(a3)+,(a6)	; $00A906
	move.l	(a3)+,(a6)	; $00A908
	move.l	(a3)+,(a6)	; $00A90A
	move.l	(a3)+,(a6)	; $00A90C
	move.l	(a3)+,(a6)	; $00A90E
loc_00A910:
	addi.l	#$400000,d0	; $00A910
	dbf	d6,loc_00A8CC	; $00A916
	rts	; $00A91A
	move.l	#$5F800003,($C00004).l	; $00A91C
	lea	($C00000).l,a6	; $00A926
	lea	(dword_00A984).l,a2	; $00A92C
	moveq	#$1,d6	; $00A932
	moveq	#$0,d4	; $00A934
	lea	ArtUnc_HUDDigits(pc),a1	; $00A936
loc_00A93A:
	moveq	#$0,d2	; $00A93A
	move.l	(a2)+,d3	; $00A93C
loc_00A93E:
	sub.l	d3,d1	; $00A93E
	bcs.s	loc_00A946	; $00A940
	addq.w	#1,d2	; $00A942
	bra.s	loc_00A93E	; $00A944
loc_00A946:
	add.l	d3,d1	; $00A946
	lsl.w	#6,d2	; $00A948
	lea	$0(a1,d2.w),a3	; $00A94A
	move.l	(a3)+,(a6)	; $00A94E
	move.l	(a3)+,(a6)	; $00A950
	move.l	(a3)+,(a6)	; $00A952
	move.l	(a3)+,(a6)	; $00A954
	move.l	(a3)+,(a6)	; $00A956
	move.l	(a3)+,(a6)	; $00A958
	move.l	(a3)+,(a6)	; $00A95A
	move.l	(a3)+,(a6)	; $00A95C
	move.l	(a3)+,(a6)	; $00A95E
	move.l	(a3)+,(a6)	; $00A960
	move.l	(a3)+,(a6)	; $00A962
	move.l	(a3)+,(a6)	; $00A964
	move.l	(a3)+,(a6)	; $00A966
	move.l	(a3)+,(a6)	; $00A968
	move.l	(a3)+,(a6)	; $00A96A
	move.l	(a3)+,(a6)	; $00A96C
	dbf	d6,loc_00A93A	; $00A96E
	rts	; $00A972
dword_00A974:
	dc.b $00,$01,$86,$A0,$00,$00,$27,$10	; $00A974 data
dword_00A97C:
	dc.b $00,$00,$03,$E8	; $00A97C data
dword_00A980:
	dc.b $00,$00,$00,$64	; $00A980 data
dword_00A984:
	dc.b $00,$00,$00,$0A	; $00A984 data
dword_00A988:
	dc.b $00,$00,$00,$01	; $00A988 data
DrawSingleDigitNumber:
	lea	(dword_00A988).l,a2	; $00A98C
	moveq	#$0,d6	; $00A992
	bra.s	loc_00A99E	; $00A994
DrawTwoDigitNumber:
	lea	(dword_00A984).l,a2	; $00A996
	moveq	#$1,d6	; $00A99C
loc_00A99E:
	moveq	#$0,d4	; $00A99E
	lea	ArtUnc_HUDDigits(pc),a1	; $00A9A0
loc_00A9A4:
	moveq	#$0,d2	; $00A9A4
	move.l	(a2)+,d3	; $00A9A6
loc_00A9A8:
	sub.l	d3,d1	; $00A9A8
	bcs.s	loc_00A9B0	; $00A9AA
	addq.w	#1,d2	; $00A9AC
	bra.s	loc_00A9A8	; $00A9AE
loc_00A9B0:
	add.l	d3,d1	; $00A9B0
	tst.w	d2	; $00A9B2
	beq.s	loc_00A9BA	; $00A9B4
	move.w	#$1,d4	; $00A9B6
loc_00A9BA:
	lsl.w	#6,d2	; $00A9BA
	move.l	d0,$4(a6)	; $00A9BC
	lea	$0(a1,d2.w),a3	; $00A9C0
	move.l	(a3)+,(a6)	; $00A9C4
	move.l	(a3)+,(a6)	; $00A9C6
	move.l	(a3)+,(a6)	; $00A9C8
	move.l	(a3)+,(a6)	; $00A9CA
	move.l	(a3)+,(a6)	; $00A9CC
	move.l	(a3)+,(a6)	; $00A9CE
	move.l	(a3)+,(a6)	; $00A9D0
	move.l	(a3)+,(a6)	; $00A9D2
	move.l	(a3)+,(a6)	; $00A9D4
	move.l	(a3)+,(a6)	; $00A9D6
	move.l	(a3)+,(a6)	; $00A9D8
	move.l	(a3)+,(a6)	; $00A9DA
	move.l	(a3)+,(a6)	; $00A9DC
	move.l	(a3)+,(a6)	; $00A9DE
	move.l	(a3)+,(a6)	; $00A9E0
	move.l	(a3)+,(a6)	; $00A9E2
	addi.l	#$400000,d0	; $00A9E4
	dbf	d6,loc_00A9A4	; $00A9EA
	rts	; $00A9EE
	lea	(dword_00A97C).l,a2	; $00A9F0
	moveq	#$3,d6	; $00A9F6
	moveq	#$0,d4	; $00A9F8
	lea	ArtUnc_HUDDigits(pc),a1	; $00A9FA
loc_00A9FE:
	moveq	#$0,d2	; $00A9FE
	move.l	(a2)+,d3	; $00AA00
loc_00AA02:
	sub.l	d3,d1	; $00AA02
	bcs.s	loc_00AA0A	; $00AA04
	addq.w	#1,d2	; $00AA06
	bra.s	loc_00AA02	; $00AA08
loc_00AA0A:
	add.l	d3,d1	; $00AA0A
	tst.w	d2	; $00AA0C
	beq.s	loc_00AA14	; $00AA0E
	move.w	#$1,d4	; $00AA10
loc_00AA14:
	tst.w	d4	; $00AA14
	beq.s	loc_00AA44	; $00AA16
	lsl.w	#6,d2	; $00AA18
	lea	$0(a1,d2.w),a3	; $00AA1A
	move.l	(a3)+,(a6)	; $00AA1E
	move.l	(a3)+,(a6)	; $00AA20
	move.l	(a3)+,(a6)	; $00AA22
	move.l	(a3)+,(a6)	; $00AA24
	move.l	(a3)+,(a6)	; $00AA26
	move.l	(a3)+,(a6)	; $00AA28
	move.l	(a3)+,(a6)	; $00AA2A
	move.l	(a3)+,(a6)	; $00AA2C
	move.l	(a3)+,(a6)	; $00AA2E
	move.l	(a3)+,(a6)	; $00AA30
	move.l	(a3)+,(a6)	; $00AA32
	move.l	(a3)+,(a6)	; $00AA34
	move.l	(a3)+,(a6)	; $00AA36
	move.l	(a3)+,(a6)	; $00AA38
	move.l	(a3)+,(a6)	; $00AA3A
	move.l	(a3)+,(a6)	; $00AA3C
loc_00AA3E:
	dbf	d6,loc_00A9FE	; $00AA3E
	rts	; $00AA42
loc_00AA44:
	moveq	#$F,d5	; $00AA44
loc_00AA46:
	move.l	#$0,(a6)	; $00AA46
	dbf	d5,loc_00AA46	; $00AA4C
	bra.s	loc_00AA3E	; $00AA50
HUD_Lives:
	move.l	#$7BA00003,d0	; $00AA52
	moveq	#$0,d1	; $00AA58
	move.b	(LIFE_COUNT).w,d1	; $00AA5A
	lea	(dword_00A984).l,a2	; $00AA5E
	moveq	#$1,d6	; $00AA64
	moveq	#$0,d4	; $00AA66
	lea	ArtUnc_LivesDigits(pc),a1	; $00AA68
loc_00AA6C:
	move.l	d0,$4(a6)	; $00AA6C
	moveq	#$0,d2	; $00AA70
	move.l	(a2)+,d3	; $00AA72
loc_00AA74:
	sub.l	d3,d1	; $00AA74
	bcs.s	loc_00AA7C	; $00AA76
	addq.w	#1,d2	; $00AA78
	bra.s	loc_00AA74	; $00AA7A
loc_00AA7C:
	add.l	d3,d1	; $00AA7C
	tst.w	d2	; $00AA7E
	beq.s	loc_00AA86	; $00AA80
	move.w	#$1,d4	; $00AA82
loc_00AA86:
	tst.w	d4	; $00AA86
	beq.s	loc_00AAAC	; $00AA88
loc_00AA8A:
	lsl.w	#5,d2	; $00AA8A
	lea	$0(a1,d2.w),a3	; $00AA8C
	move.l	(a3)+,(a6)	; $00AA90
	move.l	(a3)+,(a6)	; $00AA92
	move.l	(a3)+,(a6)	; $00AA94
	move.l	(a3)+,(a6)	; $00AA96
	move.l	(a3)+,(a6)	; $00AA98
	move.l	(a3)+,(a6)	; $00AA9A
	move.l	(a3)+,(a6)	; $00AA9C
	move.l	(a3)+,(a6)	; $00AA9E
loc_00AAA0:
	addi.l	#$400000,d0	; $00AAA0
	dbf	d6,loc_00AA6C	; $00AAA6
	rts	; $00AAAA
loc_00AAAC:
	tst.w	d6	; $00AAAC
	beq.s	loc_00AA8A	; $00AAAE
	moveq	#$7,d5	; $00AAB0
loc_00AAB2:
	move.l	#$0,(a6)	; $00AAB2
	dbf	d5,loc_00AAB2	; $00AAB8
	bra.s	loc_00AAA0	; $00AABC
ArtUnc_HUDDigits:
	binclude "General/Sprites/HUD Icon/HUD Digits.bin"	; whole_file_exact_match
ArtUnc_LivesDigits:
	binclude "General/Sprites/HUD Icon/Lives Digits.bin"	; whole_file_exact_match
ArtUnc_DebugDigits:
	dc.b $FF,$11,$1F,$FF,$F1,$FF,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00AEFE data
	dc.b $11,$FF,$F1,$1F,$F1,$1F,$F1,$FF,$FF,$11,$1F,$FF,$FF,$FF,$FF,$FF	; $00AF0E data
	dc.b $FF,$F1,$1F,$FF,$FF,$11,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF	; $00AF1E data
	dc.b $FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$F1,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00AF2E data
	dc.b $F1,$11,$11,$FF,$11,$FF,$F1,$1F,$FF,$FF,$11,$1F,$FF,$11,$11,$FF	; $00AF3E data
	dc.b $F1,$11,$1F,$FF,$11,$1F,$FF,$FF,$11,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00AF4E data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$F1,$1F,$FF,$FF,$11,$11,$FF	; $00AF5E data
	dc.b $FF,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00AF6E data
	dc.b $FF,$F1,$11,$FF,$FF,$11,$11,$FF,$F1,$1F,$11,$FF,$11,$FF,$11,$FF	; $00AF7E data
	dc.b $11,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF	; $00AF8E data
	dc.b $11,$11,$11,$FF,$11,$FF,$FF,$FF,$11,$11,$11,$FF,$FF,$FF,$F1,$1F	; $00AF9E data
	dc.b $FF,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00AFAE data
	dc.b $FF,$11,$11,$FF,$F1,$1F,$FF,$FF,$11,$FF,$FF,$FF,$11,$11,$11,$FF	; $00AFBE data
	dc.b $11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00AFCE data
	dc.b $11,$11,$11,$1F,$11,$FF,$F1,$1F,$FF,$FF,$11,$FF,$FF,$F1,$1F,$FF	; $00AFDE data
	dc.b $FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF,$FF	; $00AFEE data
	dc.b $F1,$11,$1F,$FF,$11,$FF,$F1,$FF,$11,$1F,$F1,$FF,$F1,$11,$1F,$FF	; $00AFFE data
	dc.b $1F,$F1,$11,$1F,$1F,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00B00E data
	dc.b $F1,$11,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$1F	; $00B01E data
	dc.b $FF,$FF,$F1,$1F,$FF,$FF,$11,$FF,$F1,$11,$1F,$FF,$FF,$FF,$FF,$FF	; $00B02E data
	dc.b $FF,$F1,$1F,$FF,$FF,$11,$11,$1F,$F1,$1F,$FF,$FF,$FF,$11,$11,$FF	; $00B03E data
	dc.b $FF,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$F1,$1F,$FF,$FF,$FF,$FF,$FF	; $00B04E data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F1,$11,$11,$FF	; $00B05E data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $00B06E data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00B07E data
	dc.b $F1,$11,$11,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $00B08E data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$11,$FF,$F1,$11,$11,$1F	; $00B09E data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$FF,$FF	; $00B0AE data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$11,$FF,$F1,$11,$11,$1F	; $00B0BE data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$FF,$FF	; $00B0CE data
	dc.b $F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$FF,$11,$11,$FF	; $00B0DE data
	dc.b $FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$FF,$FF,$FF	; $00B0EE data
	dc.b $11,$11,$11,$1F,$FF,$FF,$11,$1F,$FF,$F1,$11,$FF,$FF,$11,$1F,$FF	; $00B0FE data
	dc.b $F1,$11,$FF,$FF,$11,$1F,$FF,$FF,$11,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00B10E data
	dc.b $FF,$11,$1F,$FF,$F1,$1F,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00B11E data
	dc.b $11,$11,$11,$1F,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$FF,$FF,$FF,$FF	; $00B12E data
	dc.b $11,$11,$11,$FF,$11,$FF,$F1,$1F	; $00B13E data
Data_00B146:
	dc.b $11,$FF,$F1,$1F,$11,$11,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00B146 data
	dc.b $11,$11,$11,$FF,$FF,$FF,$FF,$FF,$FF,$11,$11,$FF,$F1,$1F,$F1,$1F	; $00B156 data
	dc.b $11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$F1,$1F,$F1,$1F	; $00B166 data
	dc.b $FF,$11,$11,$FF,$FF,$FF,$FF,$FF,$11,$11,$1F,$FF,$11,$FF,$11,$FF	; $00B176 data
	dc.b $11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$11,$FF,$11,$FF	; $00B186 data
	dc.b $11,$11,$1F,$FF,$FF,$FF,$FF,$FF,$11,$11,$11,$1F,$11,$FF,$FF,$FF	; $00B196 data
	dc.b $11,$FF,$FF,$FF,$11,$11,$1F,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF	; $00B1A6 data
	dc.b $11,$11,$11,$1F,$FF,$FF,$FF,$FF,$11,$11,$11,$1F,$11,$FF,$FF,$FF	; $00B1B6 data
	dc.b $11,$FF,$FF,$FF	; $00B1C6 data
loc_00B1CA:
	move.b	(a1),-(a0)	; $00B1CA
	dc.b $1F,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF	; $00B1CC data
	dc.b $FF,$FF	; $00B1DC data
	move.w	(a0)+,d1	; $00B1DE
	move.w	(a0)+,d2	; $00B1E0
	jsr	(loc_001770).l	; $00B1E2
	dbf	d7,loc_00B1CA	; $00B1E8
	rts	; $00B1EC
sub_00B1EE:
	lea	(DYNAMIC_OBJECT_RAM).w,a0	; $00B1EE
	bsr.s	sub_00B1F8	; $00B1F2
	lea	($FFFFB250).w,a0	; $00B1F4
sub_00B1F8:
	lea	$4A(a0),a1	; $00B1F8
	lea	$4A(a1),a2	; $00B1FC
	bsr.s	sub_00B22A	; $00B200
	bsr.s	sub_00B22A	; $00B202
	move.w	#$80,$8(a0)	; $00B204
	move.w	#$100,$8(a1)	; $00B20A
	move.w	#$180,$8(a2)	; $00B210
	bset	#$7,$A(a0)	; $00B216
	bclr	#$7,$A(a1)	; $00B21C
	bclr	#$7,$A(a2)	; $00B222
	rts	; $00B228
sub_00B22A:
	move.w	$14(a0),d0	; $00B22A
	cmp.w	$14(a1),d0	; $00B22E
	bgt.s	loc_00B236	; $00B232
	exg	a0,a1	; $00B234
loc_00B236:
	move.w	$14(a1),d0	; $00B236
	cmp.w	$14(a2),d0	; $00B23A
	bgt.s	locret_00B242	; $00B23E
	exg	a1,a2	; $00B240
locret_00B242:
	rts	; $00B242
sub_00B244:
	move.w	#$1,($FFFFFFD8).w	; $00B244
	bra.s	loc_00B250	; $00B24A
Set_Lives_and_Continues:
	clr.w	($FFFFFFD8).w	; $00B24C
loc_00B250:
	move.b	#$3,(LIFE_COUNT).w	; $00B250
	move.b	#$3,(LIFE_COUNT_P2).w	; $00B256
	moveq	#$0,d0	; $00B25C
	move.b	d0,(LAST_STAR_POST_HIT).w	; $00B25E
	move.b	d0,(SPECIAL_BONUS_ENTRY_FLAG).w	; $00B262
	move.w	d0,(RING_COUNT).w	; $00B266
	move.l	d0,(TIMER).w	; $00B26A
	move.l	d0,(SCORE).w	; $00B26E
	move.w	d0,(RING_COUNT_P2).w	; $00B272
	move.l	d0,(TIMER_P2).w	; $00B276
	move.l	d0,(SCORE_P2).w	; $00B27A
	move.b	d0,(CONTINUE_COUNT).w	; $00B27E
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE).w	; $00B282
	move.l	#$1388,(NEXT_EXTRA_LIFE_SCORE_P2).w	; $00B28A
	rts	; $00B292
	dc.b $42,$78,$EF,$56	; $00B294 data
	lea	($200011).l,a0	; $00B298
	lea	($2000BD).l,a1	; $00B29E
	lea	(COMPETITION_SAVED_DATA).w,a2	; $00B2A4
	moveq	#$29,d0	; $00B2A8
	move.w	#$4C44,d1	; $00B2AA
	jsr	Get_From_SRAM(pc)	; $00B2AE
	beq.s	loc_00B2C8	; $00B2B2
	lea	SaveData_GeneralDefault(pc),a0	; $00B2B4
	lea	(COMPETITION_SAVED_DATA).w,a1	; $00B2B8
	moveq	#$28,d0	; $00B2BC
loc_00B2BE:
	move.w	(a0)+,(a1)+	; $00B2BE
	dbf	d0,loc_00B2BE	; $00B2C0
	jsr	loc_00B440(pc)	; $00B2C4
loc_00B2C8:
	lea	($200169).l,a0	; $00B2C8
	lea	($2001F5).l,a1	; $00B2CE
	lea	($FFFFE6CC).w,a2	; $00B2D4
	moveq	#$19,d0	; $00B2D8
	move.w	#$4244,d1	; $00B2DA
	jsr	Get_From_SRAM(pc)	; $00B2DE
	beq.s	loc_00B2F8	; $00B2E2
	lea	SaveData_GameDefault(pc),a0	; $00B2E4
	lea	($FFFFE6CC).w,a1	; $00B2E8
	moveq	#$18,d0	; $00B2EC
loc_00B2EE:
	move.w	(a0)+,(a1)+	; $00B2EE
	dbf	d0,loc_00B2EE	; $00B2F0
	jsr	loc_00B45E(pc)	; $00B2F4
loc_00B2F8:
	clr.w	(DATASELECT_NOSAVE_PLAYER).w	; $00B2F8
	move.b	#$1,(DATASELECT_ENTRY).w	; $00B2FC
	rts	; $00B302
SaveData_GeneralDefault:
	dc.b $80,$00,$00,$00,$80,$00,$00,$00,$80,$00,$00,$00,$00,$01,$02,$00	; $00B304 data
	dc.b $80,$00,$00,$00,$80,$00,$00,$00,$80,$00,$00,$00,$00,$01,$02,$00	; $00B314 data
	dc.b $80,$00,$00,$00,$80,$00,$00,$00,$80,$00,$00,$00,$00,$01,$02,$00	; $00B324 data
	dc.b $80,$00,$00,$00,$80,$00,$00,$00,$80,$00,$00,$00,$00,$01,$02,$00	; $00B334 data
	dc.b $80,$00,$00,$00,$80,$00,$00,$00,$80,$00,$00,$00,$00,$01,$02,$00	; $00B344 data
	dc.b $4C,$44	; $00B354 data
SaveData_GameDefault:
	dc.b $80,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$00	; $00B356 data
	dc.b $80,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$00	; $00B366 data
	dc.b $80,$00,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$00	; $00B376 data
	dc.b $42,$44	; $00B386 data
Get_From_SRAM:
	movea.l	a2,a3	; $00B388
	move.w	d0,d2	; $00B38A
	bsr.s	loc_00B39A	; $00B38C
	beq.s	locret_00B398	; $00B38E
	movea.l	a1,a0	; $00B390
	movea.l	a3,a2	; $00B392
	move.w	d2,d0	; $00B394
	bsr.s	loc_00B39A	; $00B396
locret_00B398:
	rts	; $00B398
loc_00B39A:
	tst.w	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B39A
	beq.s	loc_00B3A4	; $00B39E
	move.w	#$2700,sr	; $00B3A0
loc_00B3A4:
	move.b	#$1,($A130F1).l	; $00B3A4
	movea.l	a2,a6	; $00B3AC
	move.w	d0,d6	; $00B3AE
loc_00B3B0:
	movep.w	$0(a0),d3	; $00B3B0
	move.w	d3,(a2)+	; $00B3B4
	addq.w	#4,a0	; $00B3B6
	dbf	d0,loc_00B3B0	; $00B3B8
	move.b	#$0,($A130F1).l	; $00B3BC
	tst.w	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B3C4
	beq.s	loc_00B3CE	; $00B3C8
	move.w	#$2300,sr	; $00B3CA
loc_00B3CE:
	subq.w	#1,d6	; $00B3CE
	bsr.s	Create_SRAMChecksum	; $00B3D0
	cmp.w	(a6),d7	; $00B3D2
	bne.s	locret_00B3DA	; $00B3D4
	cmp.w	-$2(a6),d1	; $00B3D6
locret_00B3DA:
	rts	; $00B3DA
Create_SRAMChecksum:
	moveq	#$0,d7	; $00B3DC
loc_00B3DE:
	move.w	(a6)+,d5	; $00B3DE
	eor.w	d5,d7	; $00B3E0
	lsr.w	#1,d7	; $00B3E2
	bcc.s	loc_00B3EA	; $00B3E4
	eori.w	#$8810,d7	; $00B3E6
loc_00B3EA:
	dbf	d6,loc_00B3DE	; $00B3EA
	rts	; $00B3EE
Write_SRAM:
	movea.l	a2,a6	; $00B3F0
	move.w	d0,d6	; $00B3F2
	subq.w	#1,d6	; $00B3F4
	bsr.s	Create_SRAMChecksum	; $00B3F6
	move.w	d7,(a6)	; $00B3F8
	tst.w	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B3FA
	beq.s	loc_00B404	; $00B3FE
	move.w	#$2700,sr	; $00B400
loc_00B404:
	move.b	#$1,($A130F1).l	; $00B404
	movea.l	a2,a3	; $00B40C
	move.w	d0,d1	; $00B40E
loc_00B410:
	move.w	(a2)+,d2	; $00B410
	movep.w	d2,$0(a0)	; $00B412
	addq.w	#4,a0	; $00B416
	dbf	d0,loc_00B410	; $00B418
loc_00B41C:
	move.w	(a3)+,d2	; $00B41C
	movep.w	d2,$0(a1)	; $00B41E
	addq.w	#4,a1	; $00B422
	dbf	d1,loc_00B41C	; $00B424
	move.b	#$0,($A130F1).l	; $00B428
	tst.w	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B430
	beq.s	loc_00B43A	; $00B434
	move.w	#$2300,sr	; $00B436
loc_00B43A:
	rts	; $00B43A
loc_00B43C:
	st	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B43C
loc_00B440:
	move.l	a0,-(a7)	; $00B440
	move.w	d7,-(a7)	; $00B442
	lea	($200011).l,a0	; $00B444
	lea	($2000BD).l,a1	; $00B44A
	lea	(COMPETITION_SAVED_DATA).w,a2	; $00B450
	moveq	#$29,d0	; $00B454
	bsr.s	Write_SRAM	; $00B456
	move.w	(a7)+,d7	; $00B458
	movea.l	(a7)+,a0	; $00B45A
	rts	; $00B45C
loc_00B45E:
	move.l	a0,-(a7)	; $00B45E
	move.w	d7,-(a7)	; $00B460
	lea	($200169).l,a0	; $00B462
	lea	($2001F5).l,a1	; $00B468
	lea	($FFFFE6CC).w,a2	; $00B46E
	moveq	#$19,d0	; $00B472
	jsr	Write_SRAM(pc)	; $00B474
	move.w	(a7)+,d7	; $00B478
	movea.l	(a7)+,a0	; $00B47A
	rts	; $00B47C
loc_00B47E:
	tst.b	(APPARENT_ACT).w	; $00B47E
	beq.s	loc_00B4B4	; $00B482
	move.l	($FFFFE6B8).w,d0	; $00B484
	beq.s	loc_00B4B0	; $00B488
	movea.l	d0,a1	; $00B48A
	cmpi.b	#$6,$3(a1)	; $00B48C
	bhi.s	loc_00B4B0	; $00B492
	moveq	#$0,d0	; $00B494
	move.b	(APPARENT_ZONE).w,d0	; $00B496
	move.b	Data_00B4B6(pc,d0.w),$3(a1)	; $00B49A
	clr.b	$7(a1)	; $00B4A0
	clr.b	$1(a1)	; $00B4A4
	st	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B4A8
	jsr	loc_00B45E(pc)	; $00B4AC
loc_00B4B0:
	clr.l	(COLLECTED_SPECIAL_RING_ARRAY).w	; $00B4B0
loc_00B4B4:
	rts	; $00B4B4
Data_00B4B6:
	dc.b $01,$02,$03,$05,$05,$06,$07,$00	; $00B4B6 data
loc_00B4BE:
	move.l	($FFFFE6B8).w,d0	; $00B4BE
	beq.s	locret_00B502	; $00B4C2
	movea.l	d0,a1	; $00B4C4
	move.b	(CURRENT_SPECIAL_STAGE).w,$4(a1)	; $00B4C6
	move.b	(SUPER_EMERALD_COUNT).w,$5(a1)	; $00B4CC
	lea	(COLLECTED_EMERALDS_ARRAY).w,a2	; $00B4D2
	moveq	#$0,d0	; $00B4D6
	moveq	#$6,d1	; $00B4D8
loc_00B4DA:
	tst.b	(a2)+	; $00B4DA
	beq.s	loc_00B4E2	; $00B4DC
	ori.w	#$1,d0	; $00B4DE
loc_00B4E2:
	lsl.b	#1,d0	; $00B4E2
	dbf	d1,loc_00B4DA	; $00B4E4
	move.b	d0,$6(a1)	; $00B4E8
	move.l	(COLLECTED_SPECIAL_RING_ARRAY).w,d0	; $00B4EC
	move.b	d0,$7(a1)	; $00B4F0
	lsr.l	#8,d0	; $00B4F4
	move.b	d0,$1(a1)	; $00B4F6
	clr.w	(SRAM_MASK_INTERRUPTS_FLAG).w	; $00B4FA
	jmp	loc_00B45E(pc)	; $00B4FE
locret_00B502:
	rts	; $00B502
locret_00B504:
	rts	; $00B504
SaveScreen:
	jsr	(Unresolved_00333E).l ; unresolved original control target $00333E	; $00B506
	move.w	#$2700,sr	; $00B50C
	move.w	(VDP_REG_1_COMMAND).w,d0	; $00B510
	andi.b	#$BF,d0	; $00B514
	move.w	d0,($C00004).l	; $00B518
	jsr	(Unresolved_00145E).l ; unresolved original control target $00145E	; $00B51E
	lea	($C00004).l,a5	; $00B524
	move.w	#$8F01,(a5)	; $00B52A
	move.l	#$940F93FF,(a5)	; $00B52E
	move.w	#$9780,(a5)	; $00B534
	move.l	#$50000083,(a5)	; $00B538
	move.w	#$0,($C00000).l	; $00B53E
loc_00B546:
	move.w	(a5),d1	; $00B546
	btst	#$1,d1	; $00B548
	bne.s	loc_00B546	; $00B54C
	move.w	#$8F02,(a5)	; $00B54E
	lea	($C00004).l,a6	; $00B552
	move.w	#$8004,(a6)	; $00B558
	move.w	#$8238,(a6)	; $00B55C
	move.w	#$8338,(a6)	; $00B560
	move.w	#$8406,(a6)	; $00B564
	move.w	#$8700,(a6)	; $00B568
	move.w	#$8B00,(a6)	; $00B56C
	move.w	#$8C81,(a6)	; $00B570
	move.w	#$9003,(a6)	; $00B574
	move.w	#$9280,(a6)	; $00B578
	lea	(SPRITE_TABLE_INPUT).w,a1	; $00B57C
	moveq	#$0,d0	; $00B580
	move.w	#$FF,d1	; $00B582
loc_00B586:
	move.l	d0,(a1)+	; $00B586
	dbf	d1,loc_00B586	; $00B588
	lea	(PLAYER_1).w,a1	; $00B58C
	moveq	#$0,d0	; $00B590
	move.w	#$7FF,d1	; $00B592
loc_00B596:
	move.l	d0,(a1)+	; $00B596
	dbf	d1,loc_00B596	; $00B598
	clr.w	(DMA_QUEUE).w	; $00B59C
	move.l	#$FFFFFB00,(DMA_QUEUE_SLOT).w	; $00B5A0
	clr.w	(LEVEL_FRAME_COUNTER).w	; $00B5A8
	clr.w	($FFFFEEE2).w	; $00B5AC
	clr.w	($FFFFEEE4).w	; $00B5B0
	lea	($39D2A2).l,a0	; $00B5B4
	lea	(CHUNK_TABLE).l,a1	; $00B5BA
	move.w	#$1,d0	; $00B5C0
	jsr	(loc_001B3E).l	; $00B5C4
	lea	(CHUNK_TABLE).l,a1	; $00B5CA
	move.l	#$60000003,d0	; $00B5D0
	moveq	#$27,d1	; $00B5D6
	moveq	#$1B,d2	; $00B5D8
	jsr	(loc_001770).l	; $00B5DA
	lea	($3A2020).l,a0	; $00B5E0
	lea	(CHUNK_TABLE).l,a1	; $00B5E6
	move.w	#$829F,d0	; $00B5EC
	jsr	(loc_001B3E).l	; $00B5F0
	lea	word_00B9C0(pc),a0	; $00B5F6
	jsr	sub_00B78A(pc)	; $00B5FA
	move.l	#$6C400002,($C00004).l	; $00B5FE
	lea	($1EB4C6).l,a0	; $00B608
	jsr	(loc_001844).l	; $00B60E
	lea	byte_00C468(pc),a1	; $00B614
	move.w	#$CD06,d0	; $00B618
	jsr	sub_00C43E(pc)	; $00B61C
	move.w	#$CDB8,d0	; $00B620
	jsr	sub_00C43E(pc)	; $00B624
	lea	($39D4A4).l,a0	; $00B628
	lea	(CHUNK_TABLE).l,a1	; $00B62E
	movea.w	#$20,a2	; $00B634
	jsr	(Data_00B146).l ; unresolved original control target $00B146	; $00B638
	move.l	#$B504,($FFFFEF44).w	; $00B63E
	move.b	#$1E,(V_INT_ROUTINE).w	; $00B646
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $00B64C
	lea	($3A23AA).l,a0	; $00B652
	lea	(CHUNK_TABLE).l,a1	; $00B658
	movea.w	#$53E0,a2	; $00B65E
	jsr	Data_00B146(pc) ; unresolved original control target $00B146	; $00B662
	move.b	#$1E,(V_INT_ROUTINE).w	; $00B666
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $00B66C
	lea	($39D262).l,a0	; $00B672
	lea	(TARGET_PALETTE).w,a1	; $00B678
	moveq	#$7,d0	; $00B67C
loc_00B67E:
	move.l	(a0)+,(a1)+	; $00B67E
	dbf	d0,loc_00B67E	; $00B680
	lea	Pal_Save_Chars(pc),a0	; $00B684
	moveq	#$F,d0	; $00B688
loc_00B68A:
	move.l	(a0)+,(a1)+	; $00B68A
	dbf	d0,loc_00B68A	; $00B68C
	lea	(PLAYER_1).w,a0	; $00B690
	lea	ObjDat_SaveScreen(pc),a1	; $00B694
	move.w	(a1)+,d0	; $00B698
loc_00B69A:
	move.l	(a1)+,(a0)	; $00B69A
	move.w	#$829F,$A(a0)	; $00B69C
	move.l	#$BA12,$C(a0)	; $00B6A2
	move.w	(a1),$10(a0)	; $00B6AA
	move.w	(a1)+,$12(a0)	; $00B6AE
	move.w	(a1)+,$14(a0)	; $00B6B2
	move.b	(a1)+,$22(a0)	; $00B6B6
	move.b	(a1)+,$2E(a0)	; $00B6BA
	move.b	#$40,$4(a0)	; $00B6BE
	lea	$4A(a0),a0	; $00B6C4
	dbf	d0,loc_00B69A	; $00B6C8
	jsr	(Init_SpriteTable_01A4C0).l	; $00B6CC
	jsr	(Process_Sprites_01A52C).l	; $00B6D2
	jsr	(Render_Sprites_01A71C).l	; $00B6D8
	lea	($FFFFFC60).w,a0	; $00B6DE
	lea	($FFFFFCE0).w,a1	; $00B6E2
	moveq	#$7,d0	; $00B6E6
loc_00B6E8:
	move.l	(a0),(a1)+	; $00B6E8
	clr.l	(a0)+	; $00B6EA
	dbf	d0,loc_00B6E8	; $00B6EC
	lea	(ArtKos_SaveScreenS3Zone).l,a0	; $00B6F0
	lea	(CHUNK_TABLE).l,a1	; $00B6F6
	jsr	(loc_001CBC).l	; $00B6FC
	moveq	#$2F,d0	; $00B702
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $00B704
	move.l	#$B7B4,($FFFFEF44).w	; $00B70A
	move.b	#$1E,(V_INT_ROUTINE).w	; $00B712
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $00B718
	move.w	(VDP_REG_1_COMMAND).w,d0	; $00B71E
	ori.b	#$40,d0	; $00B722
	move.w	d0,($C00004).l	; $00B726
	jsr	(locret_003276).l	; $00B72C
SaveScreen_MainLoop:
	move.b	#$1E,(V_INT_ROUTINE).w	; $00B732
	jsr	(Data_001FA2).l ; unresolved original control target $001FA2	; $00B738
	addq.w	#1,(LEVEL_FRAME_COUNTER).w	; $00B73E
	jsr	(Process_Sprites_01A52C).l	; $00B742
	move.w	(CAMERA_X_POS_COPY).w,d0	; $00B748
	neg.w	d0	; $00B74C
	move.w	d0,($FFFFE002).w	; $00B74E
	jsr	(Render_Sprites_01A71C).l	; $00B752
	lea	($FFFFFC42).w,a0	; $00B758
	moveq	#$E,d0	; $00B75C
	btst	#$0,($FFFFFE05).w	; $00B75E
	beq.s	loc_00B772	; $00B764
	lea	Pal_Save_Emeralds(pc),a1	; $00B766
loc_00B76A:
	move.w	(a1)+,(a0)+	; $00B76A
	dbf	d0,loc_00B76A	; $00B76C
	bra.s	loc_00B77A	; $00B770
loc_00B772:
	move.w	#$CCC,(a0)+	; $00B772
	dbf	d0,loc_00B772	; $00B776
loc_00B77A:
	cmpi.b	#$4C,(GAME_MODE).w	; $00B77A
	beq.s	SaveScreen_MainLoop	; $00B780
	moveq	#-$51,d0	; $00B782
	jmp	(loc_00160A).l	; $00B784
sub_00B78A:
	move.w	(a0)+,d7	; $00B78A
loc_00B78C:
	movea.l	(a0)+,a1	; $00B78C
	move.w	(a0)+,d0	; $00B78E
	bsr.s	sub_00B7A2	; $00B790
	move.w	(a0)+,d1	; $00B792
	move.w	(a0)+,d2	; $00B794
	jsr	(Unresolved_001790).l ; unresolved original control target $001790	; $00B796
	dbf	d7,loc_00B78C	; $00B79C
	rts	; $00B7A0
sub_00B7A2:
	swap	d0	; $00B7A2
	clr.w	d0	; $00B7A4
	swap	d0	; $00B7A6
	lsl.l	#2,d0	; $00B7A8
	lsr.w	#2,d0	; $00B7AA
	ori.w	#$4000,d0	; $00B7AC
	swap	d0	; $00B7B0
	rts	; $00B7B2
loc_00B7B4:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $00B7B4
	andi.w	#$C,d0	; $00B7B8
	lea	($3A216A).l,a2	; $00B7BC
	movea.l	$0(a2,d0.w),a2	; $00B7C2
	lea	($FFFFE6CC).w,a0	; $00B7C6
	move.w	#$C31A,d7	; $00B7CA
	moveq	#$5,d6	; $00B7CE
loc_00B7D0:
	lea	($3A20DE).l,a1	; $00B7D0
	tst.b	(a0)	; $00B7D6
	bmi.s	loc_00B7DC	; $00B7D8
	movea.l	a2,a1	; $00B7DA
loc_00B7DC:
	move.w	d7,d0	; $00B7DC
	bsr.s	sub_00B7A2	; $00B7DE
	moveq	#$9,d1	; $00B7E0
	moveq	#$6,d2	; $00B7E2
	jsr	(Unresolved_001790).l ; unresolved original control target $001790	; $00B7E4
	addi.w	#$1A,d7	; $00B7EA
	addq.w	#8,a0	; $00B7EE
	dbf	d6,loc_00B7D0	; $00B7F0
	lea	($FFFFE6CC).w,a0	; $00B7F4
	lea	($FFFFB128).w,a3	; $00B7F8
	move.w	#$CB20,d7	; $00B7FC
	moveq	#$5,d3	; $00B800
loc_00B802:
	move.w	d7,d0	; $00B802
	subq.w	#2,d0	; $00B804
	jsr	sub_00B7A2(pc)	; $00B806
	move.l	d0,$4(a6)	; $00B80A
	move.w	#$82B1,(a6)	; $00B80E
	lea	byte_00C477(pc),a1	; $00B812
	tst.b	(a0)	; $00B816
	bmi.s	loc_00B842	; $00B818
	lea	byte_00C483(pc),a1	; $00B81A
	cmpi.w	#$6,$36(a3)	; $00B81E
	bhi.s	loc_00B842	; $00B824
	lea	byte_00C47D(pc),a1	; $00B826
	move.w	d7,d0	; $00B82A
	subq.w	#2,d0	; $00B82C
	jsr	sub_00C43E(pc)	; $00B82E
	move.w	$36(a3),d0	; $00B832
	move.b	byte_00B858(pc,d0.w),d0	; $00B836
	addi.w	#$A562,d0	; $00B83A
	move.w	d0,(a6)	; $00B83E
	bra.s	loc_00B848	; $00B840
loc_00B842:
	move.w	d7,d0	; $00B842
	jsr	sub_00C43E(pc)	; $00B844
loc_00B848:
	addi.w	#$1A,d7	; $00B848
	addq.w	#8,a0	; $00B84C
	lea	$4A(a3),a3	; $00B84E
	dbf	d3,loc_00B802	; $00B852
	rts	; $00B856
byte_00B858:
	dc.b $01,$02,$03,$04,$05,$05,$06,$00	; $00B858 data
Pal_Save_Chars:
	binclude "General/Save Menu/Palettes/Chars.bin"	; whole_file_exact_match
Pal_Save_Emeralds:
	binclude "General/Save Menu/Palettes/Emeralds.bin"	; whole_file_exact_match
Pal_Save_FinishCard1:
	binclude "General/Save Menu/Palettes/Finish Card 1.bin"	; whole_file_exact_match
Pal_Save_FinishCard2:
	binclude "General/Save Menu/Palettes/Finish Card 2.bin"	; whole_file_exact_match
Pal_Save_ZoneCard1:
	binclude "General/Save Menu/Palettes/Zone Card 1.bin"	; whole_file_exact_match
Pal_Save_ZoneCard2:
	binclude "General/Save Menu/Palettes/Zone Card 2.bin"	; whole_file_exact_match
Pal_Save_ZoneCard3:
	binclude "General/Save Menu/Palettes/Zone Card 3.bin"	; whole_file_exact_match
Pal_Save_ZoneCard4:
	binclude "General/Save Menu/Palettes/Zone Card 4.bin"	; whole_file_exact_match
Pal_Save_ZoneCard8:
	binclude "General/Save Menu/Palettes/Zone Card 8 S3.bin"	; whole_file_exact_match
Pal_Save_ZoneCard5:
	binclude "General/Save Menu/Palettes/Zone Card 5.bin"	; whole_file_exact_match
Pal_Save_ZoneCard6:
	binclude "General/Save Menu/Palettes/Zone Card 6.bin"	; whole_file_exact_match
word_00B9C0:
	dc.b $00,$07,$FF,$FF,$02,$22,$C2,$02,$00,$0A,$00,$0B,$FF,$FF,$00,$00	; $00B9C0 data
	dc.b $C2,$18,$00,$0C,$00,$14,$FF,$FF,$00,$00,$C2,$32,$00,$0C,$00,$14	; $00B9D0 data
	dc.b $FF,$FF,$00,$00,$C2,$4C,$00,$0C,$00,$14,$FF,$FF,$00,$00,$C2,$66	; $00B9E0 data
	dc.b $00,$0C,$00,$14,$FF,$FF,$00,$00,$C2,$80,$00,$0C,$00,$14,$FF,$FF	; $00B9F0 data
	dc.b $00,$00,$C2,$9A,$00,$0C,$00,$14,$FF,$FF,$02,$22,$C2,$B4,$00,$0A	; $00BA00 data
	dc.b $00,$0B	; $00BA10 data
Map_SaveScreen:
	dc.b $00,$36,$00,$38,$00,$A6,$00,$FC,$01,$16,$01,$3C,$01,$4A,$01,$64	; $00BA12 data
	dc.b $01,$78,$01,$86,$01,$8E,$01,$96,$01,$9E,$01,$AC,$01,$C0,$01,$D4	; $00BA22 data
	dc.b $01,$E2,$01,$EA,$01,$F2,$01,$FA,$02,$02,$02,$0A,$02,$12,$02,$1A	; $00BA32 data
	dc.b $02,$40,$02,$66,$02,$8C	; $00BA42 data
word_00BA48:
	dc.b $00,$00	; $00BA48 data
word_00BA4A:
	dc.b $00,$12,$A8,$00,$01,$07,$FF,$D8,$A8,$0C,$01,$08,$FF,$E0,$A8,$0C	; $00BA4A data
	dc.b $01,$08,$00,$00,$A8,$00,$09,$07,$00,$20,$B0,$03,$01,$0C,$FF,$D8	; $00BA5A data
	dc.b $D0,$03,$01,$0C,$FF,$D8,$F0,$03,$01,$0C,$FF,$D8,$10,$03,$01,$0C	; $00BA6A data
	dc.b $FF,$D8,$30,$02,$01,$0C,$FF,$D8,$B0,$03,$09,$0C,$00,$20,$D0,$03	; $00BA7A data
	dc.b $09,$0C,$00,$20,$F0,$03,$09,$0C,$00,$20,$10,$03,$09,$0C,$00,$20	; $00BA8A data
	dc.b $30,$02,$09,$0C,$00,$20,$48,$01,$01,$10,$FF,$D8,$48,$0D,$01,$12	; $00BA9A data
	dc.b $FF,$E0,$48,$0D,$01,$12,$00,$00,$48,$01,$09,$10,$00,$20	; $00BAAA data
word_00BAB8:
	dc.b $00,$0E,$AE,$00,$00,$F9,$FF,$D8,$AE,$0C,$00,$FA,$FF,$E0,$AE,$0C	; $00BAB8 data
	dc.b $00,$FA,$00,$00,$AE,$00,$08,$F9,$00,$20,$B6,$03,$00,$FE,$FF,$D8	; $00BAC8 data
	dc.b $D6,$03,$00,$FE,$FF,$D8,$F6,$00,$00,$FE,$FF,$D8,$B6,$03,$00,$FE	; $00BAD8 data
	dc.b $00,$20,$D6,$03,$00,$FE,$00,$20,$F6,$00,$00,$FE,$00,$20,$FE,$00	; $00BAE8 data
	dc.b $01,$02,$FF,$D8,$FE,$0C,$01,$03,$FF,$E0,$FE,$0C,$01,$03,$00,$00	; $00BAF8 data
	dc.b $FE,$00,$09,$02,$00,$20	; $00BB08 data
word_00BB0E:
	dc.b $00,$04,$F4,$0E,$20,$42,$FF,$C8,$F4,$0E,$20,$4E,$FF,$E8,$F4,$0E	; $00BB0E data
	dc.b $20,$5A,$00,$08,$F4,$06,$20,$66,$00,$28	; $00BB1E data
word_00BB28:
	dc.b $00,$06,$D8,$0E,$28,$6C,$FF,$E8,$F0,$09,$28,$78,$FF,$F0,$D6,$00	; $00BB28 data
	dc.b $28,$7E,$00,$00,$DE,$0D,$28,$7F,$FF,$F8,$EE,$0D,$28,$87,$00,$00	; $00BB38 data
	dc.b $F6,$00,$28,$8F,$FF,$F8	; $00BB48 data
word_00BB4E:
	dc.b $00,$02,$D8,$0E,$28,$6C,$FF,$EE,$F0,$09,$28,$78,$FF,$F6	; $00BB4E data
word_00BB5C:
	dc.b $00,$04,$D8,$00,$20,$7E,$FF,$FF,$E0,$0D,$20,$7F,$FF,$EF,$F0,$0D	; $00BB5C data
	dc.b $20,$87,$FF,$E7,$F8,$00,$20,$8F,$00,$07	; $00BB6C data
word_00BB76:
	dc.b $00,$03,$D8,$0E,$28,$90,$FF,$F3,$F0,$08,$28,$9C,$FF,$F3,$F8,$0C	; $00BB76 data
	dc.b $28,$9F,$FF,$F3	; $00BB86 data
word_00BB8A:
	dc.b $00,$02,$B8,$0E,$20,$A3,$FF,$E4,$B8,$02,$20,$AF,$00,$04	; $00BB8A data
word_00BB98:
	dc.b $00,$01,$B8,$0A,$20,$B2,$FF,$EC	; $00BB98 data
word_00BBA0:
	dc.b $00,$01,$B8,$02,$20,$BB,$FF,$F4	; $00BBA0 data
word_00BBA8:
	dc.b $00,$01,$B8,$0A,$20,$B2,$FF,$EC	; $00BBA8 data
word_00BBB0:
	dc.b $00,$02,$B8,$0E,$20,$BE,$FF,$E4,$B8,$02,$20,$CA,$00,$04	; $00BBB0 data
word_00BBBE:
	dc.b $00,$03,$D0,$0F,$20,$CD,$FF,$EC,$D8,$02,$20,$DD,$00,$0C,$F0,$09	; $00BBBE data
	dc.b $20,$E0,$FF,$F4	; $00BBCE data
word_00BBD2:
	dc.b $00,$03,$D0,$0F,$20,$E6,$FF,$EC,$D8,$02,$20,$F6,$00,$0C,$F0,$09	; $00BBD2 data
	dc.b $20,$E0,$FF,$F4	; $00BBE2 data
word_00BBE6:
	dc.b $00,$02,$C6,$05,$01,$1E,$FF,$F8,$02,$05,$11,$1E,$FF,$F8	; $00BBE6 data
word_00BBF4:
	dc.b $00,$01,$CE,$00,$41,$22,$FF,$FC	; $00BBF4 data
word_00BBFC:
	dc.b $00,$01,$D8,$00,$41,$23,$FF,$E8	; $00BBFC data
word_00BC04:
	dc.b $00,$01,$D8,$00,$41,$24,$00,$10	; $00BC04 data
word_00BC0C:
	dc.b $00,$01,$EE,$00,$41,$25,$FF,$E3	; $00BC0C data
word_00BC14:
	dc.b $00,$01,$EE,$00,$41,$26,$00,$15	; $00BC14 data
word_00BC1C:
	dc.b $00,$01,$FF,$00,$41,$27,$FF,$F1	; $00BC1C data
word_00BC24:
	dc.b $00,$01,$FF,$00,$41,$28,$00,$07	; $00BC24 data
word_00BC2C:
	dc.b $00,$06,$80,$0F,$63,$1B,$FF,$D8,$80,$0F,$63,$2B,$FF,$F8,$80,$07	; $00BC2C data
	dc.b $63,$3B,$00,$18,$A0,$0E,$63,$43,$FF,$D8,$A0,$0E,$63,$4F,$FF,$F8	; $00BC3C data
	dc.b $A0,$06,$63,$5B,$00,$18	; $00BC4C data
word_00BC52:
	dc.b $00,$06,$80,$0F,$61,$29,$FF,$D8,$80,$0F,$61,$39,$FF,$F8,$80,$07	; $00BC52 data
	dc.b $61,$49,$00,$18,$A0,$0E,$61,$51,$FF,$D8,$A0,$0E,$61,$5D,$FF,$F8	; $00BC62 data
	dc.b $A0,$06,$61,$69,$00,$18	; $00BC72 data
word_00BC78:
	dc.b $00,$06,$80,$0F,$61,$6F,$FF,$D8,$80,$0F,$61,$7F,$FF,$F8,$80,$07	; $00BC78 data
	dc.b $61,$8F,$00,$18,$A0,$0E,$61,$97,$FF,$D8,$A0,$0E,$61,$A3,$FF,$F8	; $00BC88 data
	dc.b $A0,$06,$61,$AF,$00,$18	; $00BC98 data
word_00BC9E:
	dc.b $00,$02,$80,$05,$01,$1E,$FF,$F8,$B8,$05,$11,$1E,$FF,$F8	; $00BC9E data
ObjDat_SaveScreen:
	dc.b $00,$09,$00,$01,$A5,$CE,$01,$20,$01,$4C,$03,$00,$00,$00,$BD,$12	; $00BCAC data
	dc.b $01,$20,$00,$E2,$01,$00,$00,$00,$C2,$16,$03,$78,$00,$E0,$0D,$00	; $00BCBC data
	dc.b $00,$00,$BE,$68,$00,$B0,$00,$D0,$00,$00,$00,$00,$BE,$F6,$01,$10	; $00BCCC data
	dc.b $01,$18,$00,$00,$00,$00,$BE,$F6,$01,$78,$01,$18,$00,$01,$00,$00	; $00BCDC data
	dc.b $BE,$F6,$01,$E0,$01,$18,$00,$02,$00,$00,$BE,$F6,$02,$48,$01,$18	; $00BCEC data
	dc.b $00,$03,$00,$00,$BE,$F6,$02,$B0,$01,$18,$00,$04,$00,$00,$BE,$F6	; $00BCFC data
	dc.b $03,$18,$01,$18,$00,$05	; $00BD0C data
Obj_SaveScreen_Selector:
	move.w	#$A8,d0	; $00BD12
	moveq	#$0,d1	; $00BD16
	moveq	#$0,d2	; $00BD18
	move.b	(DATASELECT_ENTRY).w,d2	; $00BD1A
	subq.w	#1,d2	; $00BD1E
	bcs.s	loc_00BD42	; $00BD20
loc_00BD22:
	moveq	#$C,d4	; $00BD22
loc_00BD24:
	addq.w	#8,d0	; $00BD24
	cmpi.w	#$120,d0	; $00BD26
	bls.s	loc_00BD3A	; $00BD2A
	subq.w	#8,d0	; $00BD2C
	addq.w	#8,d1	; $00BD2E
	cmpi.w	#$1F0,d1	; $00BD30
	bls.s	loc_00BD3A	; $00BD34
	subq.w	#8,d1	; $00BD36
	addq.w	#8,d0	; $00BD38
loc_00BD3A:
	dbf	d4,loc_00BD24	; $00BD3A
	dbf	d2,loc_00BD22	; $00BD3E
loc_00BD42:
	move.w	d0,$12(a0)	; $00BD42
	move.w	d1,(CAMERA_X_POS_COPY).w	; $00BD46
	neg.w	d1	; $00BD4A
	move.w	d1,($FFFFE002).w	; $00BD4C
	move.l	#loc_00BD56,(a0)	; $00BD50
loc_00BD56:
	tst.w	($FFFFEEE4).w	; $00BD56
	bne.s	loc_00BD6E	; $00BD5A
	btst	#$4,(CTRL_1_PRESSED).w	; $00BD5C
	beq.s	loc_00BD6E	; $00BD62
	move.b	#$4,(GAME_MODE).w	; $00BD64
	bra.w	loc_00BE2A	; $00BD6A
loc_00BD6E:
	tst.w	($FFFFEEE2).w	; $00BD6E
	bne.w	loc_00BE2A	; $00BD72
	tst.w	$30(a0)	; $00BD76
	bne.s	loc_00BDE6	; $00BD7A
	moveq	#$0,d0	; $00BD7C
	btst	#$2,(CTRL_1_PRESSED).w	; $00BD7E
	beq.s	loc_00BDB0	; $00BD84
	tst.w	($FFFFEEE4).w	; $00BD86
	beq.s	loc_00BD94	; $00BD8A
	cmpi.b	#$1,(DATASELECT_ENTRY).w	; $00BD8C
	beq.s	loc_00BDB0	; $00BD92
loc_00BD94:
	tst.b	(DATASELECT_ENTRY).w	; $00BD94
	beq.s	loc_00BDB0	; $00BD98
	subq.b	#1,(DATASELECT_ENTRY).w	; $00BD9A
	moveq	#-$49,d0	; $00BD9E
	tst.w	($FFFFEEE4).w	; $00BDA0
	beq.s	loc_00BDA8	; $00BDA4
	moveq	#$7B,d0	; $00BDA6
loc_00BDA8:
	jsr	(loc_00160A).l	; $00BDA8
	moveq	#-$8,d0	; $00BDAE
loc_00BDB0:
	btst	#$3,(CTRL_1_PRESSED).w	; $00BDB0
	beq.s	loc_00BDD6	; $00BDB6
	cmpi.b	#$7,(DATASELECT_ENTRY).w	; $00BDB8
	beq.s	loc_00BDD6	; $00BDBE
	addq.b	#1,(DATASELECT_ENTRY).w	; $00BDC0
	moveq	#-$49,d0	; $00BDC4
	tst.w	($FFFFEEE4).w	; $00BDC6
	beq.s	loc_00BDCE	; $00BDCA
	moveq	#$7B,d0	; $00BDCC
loc_00BDCE:
	jsr	(loc_00160A).l	; $00BDCE
	moveq	#$8,d0	; $00BDD4
loc_00BDD6:
	move.w	d0,$2E(a0)	; $00BDD6
	beq.s	loc_00BDE4	; $00BDDA
	move.w	#$D,$30(a0)	; $00BDDC
	bra.s	loc_00BDE6	; $00BDE2
loc_00BDE4:
	bra.s	loc_00BE2A	; $00BDE4
loc_00BDE6:
	move.w	$12(a0),d0	; $00BDE6
	move.w	(CAMERA_X_POS_COPY).w,d1	; $00BDEA
	move.w	$2E(a0),d2	; $00BDEE
	bmi.s	loc_00BE0C	; $00BDF2
	add.w	d2,d0	; $00BDF4
	cmpi.w	#$120,d0	; $00BDF6
	bls.s	loc_00BE1E	; $00BDFA
	sub.w	d2,d0	; $00BDFC
	add.w	d2,d1	; $00BDFE
	cmpi.w	#$1F0,d1	; $00BE00
	bls.s	loc_00BE1E	; $00BE04
	sub.w	d2,d1	; $00BE06
	add.w	d2,d0	; $00BE08
	bra.s	loc_00BE1E	; $00BE0A
loc_00BE0C:
	add.w	d2,d0	; $00BE0C
	cmpi.w	#$120,d0	; $00BE0E
	bcc.s	loc_00BE1E	; $00BE12
	sub.w	d2,d0	; $00BE14
	add.w	d2,d1	; $00BE16
	bpl.s	loc_00BE1E	; $00BE18
	sub.w	d2,d1	; $00BE1A
	add.w	d2,d0	; $00BE1C
loc_00BE1E:
	move.w	d0,$12(a0)	; $00BE1E
	move.w	d1,(CAMERA_X_POS_COPY).w	; $00BE22
	subq.w	#1,$30(a0)	; $00BE26
loc_00BE2A:
	moveq	#$8,d2	; $00BE2A
	move.b	(DATASELECT_ENTRY).w,d1	; $00BE2C
	beq.s	loc_00BE3C	; $00BE30
	neg.w	d2	; $00BE32
	cmpi.b	#$7,d1	; $00BE34
	beq.s	loc_00BE3C	; $00BE38
	moveq	#$0,d2	; $00BE3A
loc_00BE3C:
	add.w	$12(a0),d2	; $00BE3C
	move.w	d2,$10(a0)	; $00BE40
	moveq	#$2,d0	; $00BE44
	cmpi.w	#$F0,d2	; $00BE46
	bcs.s	loc_00BE54	; $00BE4A
	cmpi.w	#$148,d2	; $00BE4C
	bhi.s	loc_00BE54	; $00BE50
	moveq	#$1,d0	; $00BE52
loc_00BE54:
	move.b	d0,$22(a0)	; $00BE54
	btst	#$2,($FFFFFE05).w	; $00BE58
	beq.s	locret_00BE66	; $00BE5E
	jmp	(Draw_Sprite_01A5CE).l	; $00BE60
locret_00BE66:
	rts	; $00BE66
Obj_SaveScreen_NoSave_Slot:
	move.b	#$F,$1D(a0)	; $00BE68
	move.w	(DATASELECT_NOSAVE_PLAYER).w,d0	; $00BE6E
	addq.w	#4,d0	; $00BE72
	move.b	d0,$22(a0)	; $00BE74
	tst.b	(DATASELECT_ENTRY).w	; $00BE78
	bne.s	loc_00BEEE	; $00BE7C
	move.w	($FFFFB078).w,d0	; $00BE7E
	or.w	($FFFFEEE4).w,d0	; $00BE82
	bne.s	loc_00BEEE	; $00BE86
	move.b	(CTRL_1_PRESSED).w,d0	; $00BE88
	andi.w	#$E0,d0	; $00BE8C
	beq.s	loc_00BECE	; $00BE90
	move.b	#$C,(GAME_MODE).w	; $00BE92
	move.w	(DATASELECT_NOSAVE_PLAYER).w,(PLAYER_OPTION).w	; $00BE98
	clr.w	(CURRENT_ZONE).w	; $00BE9E
	clr.w	(APPARENT_ZONE).w	; $00BEA2
	clr.w	(CURRENT_SPECIAL_STAGE).w	; $00BEA6
	clr.w	(CHAOS_EMERALD_COUNT).w	; $00BEAA
	clr.l	(COLLECTED_EMERALDS_ARRAY).w	; $00BEAE
	clr.w	($FFFFFFB6).w	; $00BEB2
	clr.b	($FFFFFFB8).w	; $00BEB6
	clr.l	(COLLECTED_SPECIAL_RING_ARRAY).w	; $00BEBA
	clr.l	($FFFFE6B8).w	; $00BEBE
	jsr	(Set_Lives_and_Continues).l	; $00BEC2
	jmp	(Draw_Sprite_01A5CE).l	; $00BEC8
loc_00BECE:
	move.w	(DATASELECT_NOSAVE_PLAYER).w,d0	; $00BECE
	jsr	sub_00C176(pc)	; $00BED2
	move.w	d0,(DATASELECT_NOSAVE_PLAYER).w	; $00BED6
	addq.w	#4,d0	; $00BEDA
	move.b	d0,$22(a0)	; $00BEDC
	move.w	#$1,$16(a0)	; $00BEE0
	btst	#$4,($FFFFFE05).w	; $00BEE6
	bne.s	loc_00BEF2	; $00BEEC
loc_00BEEE:
	clr.w	$16(a0)	; $00BEEE
loc_00BEF2:
	bra.w	Set_ChildSprites	; $00BEF2
Obj_SaveScreen_Save_Slot:
	jsr	(Create_New_Sprite3_01B458).l	; $00BEF6
	bne.s	loc_00BF08	; $00BEFC
	move.l	#Obj_SaveScreen_Emeralds,(a1)	; $00BEFE
	move.w	a0,$48(a1)	; $00BF04
loc_00BF08:
	moveq	#$0,d0	; $00BF08
	move.b	$2E(a0),d0	; $00BF0A
	lsl.w	#3,d0	; $00BF0E
	addi.l	#$FFFFE6CC,d0	; $00BF10
	move.l	d0,$30(a0)	; $00BF16
	movea.l	d0,a1	; $00BF1A
	move.b	$2(a1),$35(a0)	; $00BF1C
	move.b	$3(a1),$37(a0)	; $00BF22
	move.l	#loc_00BF2E,(a0)	; $00BF28
loc_00BF2E:
	clr.w	$16(a0)	; $00BF2E
	movea.l	$30(a0),a1	; $00BF32
	move.b	(DATASELECT_ENTRY).w,d0	; $00BF36
	subq.b	#1,d0	; $00BF3A
	cmp.b	$2E(a0),d0	; $00BF3C
	beq.s	loc_00BF5A	; $00BF40
	move.b	$3(a1),$37(a0)	; $00BF42
	clr.w	$38(a0)	; $00BF48
loc_00BF4C:
	move.w	$34(a0),d0	; $00BF4C
	addq.w	#4,d0	; $00BF50
	move.b	d0,$22(a0)	; $00BF52
	bra.w	Set_ChildSprites	; $00BF56
loc_00BF5A:
	tst.b	(a1)	; $00BF5A
	bmi.w	loc_00C0B4	; $00BF5C
	move.w	$36(a0),d1	; $00BF60
	jsr	Load_Icon_Art(pc)	; $00BF64
	move.b	#$17,$23(a0)	; $00BF68
	cmpi.w	#$6,$36(a0)	; $00BF6E
	bls.s	loc_00BF86	; $00BF74
	addq.b	#1,$23(a0)	; $00BF76
	cmpi.b	#$7,$5(a1)	; $00BF7A
	bcs.s	loc_00BF86	; $00BF80
	addq.b	#1,$23(a0)	; $00BF82
loc_00BF86:
	tst.w	$38(a0)	; $00BF86
	bne.s	loc_00BF98	; $00BF8A
	cmpi.w	#$6,$36(a0)	; $00BF8C
	bls.s	loc_00C00A	; $00BF92
	st	$38(a0)	; $00BF94
loc_00BF98:
	tst.w	($FFFFB078).w	; $00BF98
	bne.s	loc_00BF4C	; $00BF9C
	tst.w	($FFFFEEE4).w	; $00BF9E
	beq.s	loc_00BFB0	; $00BFA2
	clr.b	$1D(a0)	; $00BFA4
	move.w	#$2,$16(a0)	; $00BFA8
	bra.s	loc_00BF4C	; $00BFAE
loc_00BFB0:
	moveq	#$0,d2	; $00BFB0
	move.w	$36(a0),d1	; $00BFB2
	move.b	(CTRL_1_PRESSED).w,d0	; $00BFB6
	btst	#$1,d0	; $00BFBA
	beq.s	loc_00BFD4	; $00BFBE
	moveq	#$5B,d2	; $00BFC0
	subq.w	#1,d1	; $00BFC2
	bpl.s	loc_00BFCA	; $00BFC4
	moveq	#$6,d1	; $00BFC6
	bra.s	loc_00BFEE	; $00BFC8
loc_00BFCA:
	cmpi.w	#$4,d1	; $00BFCA
	bne.s	loc_00BFEE	; $00BFCE
	subq.w	#1,d1	; $00BFD0
	bra.s	loc_00BFEE	; $00BFD2
loc_00BFD4:
	btst	#$0,d0	; $00BFD4
	beq.s	loc_00BFEE	; $00BFD8
	moveq	#$5B,d2	; $00BFDA
	addq.w	#1,d1	; $00BFDC
	cmpi.w	#$4,d1	; $00BFDE
	bne.s	loc_00BFE6	; $00BFE2
	addq.w	#1,d1	; $00BFE4
loc_00BFE6:
	cmpi.w	#$6,d1	; $00BFE6
	bls.s	loc_00BFEE	; $00BFEA
	moveq	#$0,d1	; $00BFEC
loc_00BFEE:
	move.w	d1,$36(a0)	; $00BFEE
	move.l	d2,d0	; $00BFF2
	jsr	(loc_00160A).l	; $00BFF4
	move.b	#$1A,$1D(a0)	; $00BFFA
	btst	#$4,($FFFFFE05).w	; $00C000
	beq.s	loc_00C012	; $00C006
	bra.s	loc_00C016	; $00C008
loc_00C00A:
	tst.w	($FFFFB078).w	; $00C00A
	bne.w	loc_00BF4C	; $00C00E
loc_00C012:
	clr.b	$1D(a0)	; $00C012
loc_00C016:
	move.w	#$2,$16(a0)	; $00C016
	tst.w	($FFFFEEE4).w	; $00C01C
	bne.w	loc_00BF4C	; $00C020
	move.b	(CTRL_1_PRESSED).w,d0	; $00C024
	andi.w	#$E0,d0	; $00C028
	beq.w	loc_00BF4C	; $00C02C
	move.b	#$C,(GAME_MODE).w	; $00C030
	clr.l	(COLLECTED_SPECIAL_RING_ARRAY).w	; $00C036
	cmpi.b	#$6,$3(a1)	; $00C03A
	bls.s	loc_00C058	; $00C040
	move.w	$36(a0),d0	; $00C042
	cmpi.b	#$6,d0	; $00C046
	bls.s	loc_00C068	; $00C04A
	move.w	#$601,d0	; $00C04C
	move.b	#$20,(GAME_MODE).w	; $00C050
	bra.s	loc_00C06A	; $00C056
loc_00C058:
	move.b	$1(a1),($FFFFFF94).w	; $00C058
	move.b	$7(a1),($FFFFFF95).w	; $00C05E
	move.b	$3(a1),d0	; $00C064
loc_00C068:
	lsl.w	#8,d0	; $00C068
loc_00C06A:
	move.w	d0,(CURRENT_ZONE).w	; $00C06A
	move.w	d0,(APPARENT_ZONE).w	; $00C06E
	moveq	#$0,d0	; $00C072
	move.b	$2(a1),d0	; $00C074
	move.w	d0,(PLAYER_OPTION).w	; $00C078
	move.b	$4(a1),(CURRENT_SPECIAL_STAGE).w	; $00C07C
	moveq	#$0,d0	; $00C082
	move.b	$5(a1),d0	; $00C084
	move.w	d0,(CHAOS_EMERALD_COUNT).w	; $00C088
	move.b	$6(a1),d0	; $00C08C
	lea	(COLLECTED_EMERALDS_ARRAY).w,a3	; $00C090
	moveq	#$6,d1	; $00C094
loc_00C096:
	moveq	#$0,d2	; $00C096
	lsl.b	#1,d0	; $00C098
	bcc.s	loc_00C09E	; $00C09A
	moveq	#$1,d2	; $00C09C
loc_00C09E:
	move.b	d2,(a3)+	; $00C09E
	dbf	d1,loc_00C096	; $00C0A0
	move.l	a1,($FFFFE6B8).w	; $00C0A4
	jsr	(Set_Lives_and_Continues).l	; $00C0A8
	jmp	(Draw_Sprite_01A5CE).l	; $00C0AE
loc_00C0B4:
	move.b	#$F,$1D(a0)	; $00C0B4
	clr.b	$23(a0)	; $00C0BA
	move.w	($FFFFB078).w,d0	; $00C0BE
	or.w	($FFFFEEE4).w,d0	; $00C0C2
	bne.w	loc_00BF4C	; $00C0C6
	move.b	(CTRL_1_PRESSED).w,d0	; $00C0CA
	andi.w	#$E0,d0	; $00C0CE
	beq.s	loc_00C120	; $00C0D2
	move.b	#$C,(GAME_MODE).w	; $00C0D4
	clr.l	(a1)	; $00C0DA
	clr.l	$4(a1)	; $00C0DC
	move.w	$34(a0),d0	; $00C0E0
	move.b	d0,$2(a1)	; $00C0E4
	move.w	d0,(PLAYER_OPTION).w	; $00C0E8
	clr.w	(CURRENT_ZONE).w	; $00C0EC
	clr.w	(APPARENT_ZONE).w	; $00C0F0
	clr.w	(CURRENT_SPECIAL_STAGE).w	; $00C0F4
	clr.w	(CHAOS_EMERALD_COUNT).w	; $00C0F8
	clr.l	(COLLECTED_EMERALDS_ARRAY).w	; $00C0FC
	clr.w	($FFFFFFB6).w	; $00C100
	clr.b	($FFFFFFB8).w	; $00C104
	clr.l	(COLLECTED_SPECIAL_RING_ARRAY).w	; $00C108
	move.l	a1,($FFFFE6B8).w	; $00C10C
	jsr	(Set_Lives_and_Continues).l	; $00C110
	jsr	loc_00B45E(pc)	; $00C116
	jmp	(Draw_Sprite_01A5CE).l	; $00C11A
loc_00C120:
	move.w	$34(a0),d0	; $00C120
	jsr	sub_00C176(pc)	; $00C124
	move.w	d0,$34(a0)	; $00C128
	addq.w	#4,d0	; $00C12C
	move.b	d0,$22(a0)	; $00C12E
	move.w	#$1,$16(a0)	; $00C132
	btst	#$4,($FFFFFE05).w	; $00C138
	bne.s	Set_ChildSprites	; $00C13E
	clr.w	$16(a0)	; $00C140
Set_ChildSprites:
	move.w	$12(a0),d0	; $00C144
	sub.w	(CAMERA_X_POS_COPY).w,d0	; $00C148
	move.w	d0,$10(a0)	; $00C14C
	move.w	$14(a0),d1	; $00C150
	move.w	d0,$18(a0)	; $00C154
	move.w	d1,$1A(a0)	; $00C158
	move.w	d0,$1E(a0)	; $00C15C
	move.w	d1,$20(a0)	; $00C160
	cmpi.b	#$1A,$1D(a0)	; $00C164
	bne.s	loc_00C170	; $00C16A
	subq.w	#8,$1A(a0)	; $00C16C
loc_00C170:
	jmp	(Draw_Sprite_01A5CE).l	; $00C170
sub_00C176:
	moveq	#$0,d2	; $00C176
	tst.w	($FFFFB07A).w	; $00C178
	bne.s	loc_00C1A0	; $00C17C
	move.b	(CTRL_1_PRESSED).w,d1	; $00C17E
	lsr.w	#1,d1	; $00C182
	bcc.s	loc_00C194	; $00C184
	moveq	#$5B,d2	; $00C186
	addq.w	#1,d0	; $00C188
	cmpi.w	#$3,d0	; $00C18A
	bls.s	loc_00C1A0	; $00C18E
	moveq	#$0,d0	; $00C190
	bra.s	loc_00C1A0	; $00C192
loc_00C194:
	lsr.w	#1,d1	; $00C194
	bcc.s	loc_00C1A0	; $00C196
	moveq	#$5B,d2	; $00C198
	subq.w	#1,d0	; $00C19A
	bpl.s	loc_00C1A0	; $00C19C
	moveq	#$3,d0	; $00C19E
loc_00C1A0:
	tst.w	d2	; $00C1A0
	beq.s	locret_00C1B0	; $00C1A2
	move.l	d0,-(a7)	; $00C1A4
	move.l	d2,d0	; $00C1A6
	jsr	(loc_00160A).l	; $00C1A8
	move.l	(a7)+,d0	; $00C1AE
locret_00C1B0:
	rts	; $00C1B0
Obj_SaveScreen_Emeralds:
	move.b	#$40,$4(a0)	; $00C1B2
	move.w	#$829F,$A(a0)	; $00C1B8
	move.l	#$BA12,$C(a0)	; $00C1BE
	move.b	#$40,$7(a0)	; $00C1C6
	move.w	#$7,$16(a0)	; $00C1CC
	movea.w	$48(a0),a1	; $00C1D2
	movea.l	$30(a1),a2	; $00C1D6
	move.b	$6(a2),d4	; $00C1DA
	move.w	$10(a1),d0	; $00C1DE
	move.w	$14(a1),d1	; $00C1E2
	move.w	d0,$10(a0)	; $00C1E6
	move.w	d1,$14(a0)	; $00C1EA
	lea	$18(a0),a1	; $00C1EE
	moveq	#$10,d2	; $00C1F2
	moveq	#$6,d3	; $00C1F4
loc_00C1F6:
	clr.b	$5(a1)	; $00C1F6
	lsl.b	#1,d4	; $00C1FA
	bcc.s	loc_00C208	; $00C1FC
	move.w	d0,(a1)	; $00C1FE
	move.w	d1,$2(a1)	; $00C200
	move.b	d2,$5(a1)	; $00C204
loc_00C208:
	addq.w	#1,d2	; $00C208
	addq.w	#6,a1	; $00C20A
	dbf	d3,loc_00C1F6	; $00C20C
	jmp	(Draw_Sprite_01A5CE).l	; $00C210
Obj_SaveScreen_Delete_Save:
	moveq	#$0,d0	; $00C216
	move.b	$5(a0),d0	; $00C218
	jmp	loc_00C220(pc,d0.w)	; $00C21C
loc_00C220:
	bra.w	loc_00C238	; $00C220
	bra.w	loc_00C254	; $00C224
	bra.w	loc_00C27E	; $00C228
	bra.w	loc_00C316	; $00C22C
	bra.w	loc_00C336	; $00C230
	bra.w	loc_00C356	; $00C234
loc_00C238:
	move.b	#$40,$4(a0)	; $00C238
	move.b	#$30,$7(a0)	; $00C23E
	move.w	#$1,$16(a0)	; $00C244
	move.b	#$8,$1D(a0)	; $00C24A
	addq.b	#4,$5(a0)	; $00C250
loc_00C254:
	cmpi.b	#$7,(DATASELECT_ENTRY).w	; $00C254
	bne.w	loc_00C332	; $00C25A
	move.b	(CTRL_1_PRESSED).w,d0	; $00C25E
	andi.w	#$E0,d0	; $00C262
	beq.w	loc_00C332	; $00C266
	moveq	#$63,d0	; $00C26A
	jsr	(loc_00160A).l	; $00C26C
	st	($FFFFEEE4).w	; $00C272
	addq.b	#4,$5(a0)	; $00C276
	bra.w	loc_00C332	; $00C27A
loc_00C27E:
	jsr	sub_00C398(pc)	; $00C27E
	jsr	sub_00C3D0(pc)	; $00C282
	tst.w	($FFFFB078).w	; $00C286
	bne.s	loc_00C2CE	; $00C28A
	move.b	(CTRL_1_PRESSED).w,d0	; $00C28C
	btst	#$4,d0	; $00C290
	bne.s	loc_00C2E6	; $00C294
	andi.w	#$E0,d0	; $00C296
	beq.s	loc_00C2CE	; $00C29A
	cmpi.b	#$7,(DATASELECT_ENTRY).w	; $00C29C
	beq.s	loc_00C2E6	; $00C2A2
	moveq	#$0,d0	; $00C2A4
	move.b	(DATASELECT_ENTRY).w,d0	; $00C2A6
	subq.w	#1,d0	; $00C2AA
	lsl.w	#3,d0	; $00C2AC
	addi.l	#$FFFFE6CC,d0	; $00C2AE
	move.l	d0,$2E(a0)	; $00C2B4
	movea.l	d0,a1	; $00C2B8
	tst.b	(a1)	; $00C2BA
	bmi.s	loc_00C2E6	; $00C2BC
	moveq	#$63,d0	; $00C2BE
	jsr	(loc_00160A).l	; $00C2C0
	st	($FFFFEEE2).w	; $00C2C6
	addq.b	#8,$5(a0)	; $00C2CA
loc_00C2CE:
	move.w	($FFFFB05A).w,d0	; $00C2CE
	move.w	d0,$10(a0)	; $00C2D2
	move.w	d0,$18(a0)	; $00C2D6
	move.w	$14(a0),$1A(a0)	; $00C2DA
	jmp	(Draw_Sprite_01A5CE).l	; $00C2E0
loc_00C2E6:
	clr.b	$24(a0)	; $00C2E6
	clr.b	$23(a0)	; $00C2EA
	clr.b	$25(a0)	; $00C2EE
	clr.b	$28(a0)	; $00C2F2
	move.b	#$D,$22(a0)	; $00C2F6
	move.b	#$8,$1D(a0)	; $00C2FC
	move.w	($FFFFB05A).w,d0	; $00C302
	add.w	(CAMERA_X_POS_COPY).w,d0	; $00C306
	move.w	d0,$12(a0)	; $00C30A
	addq.b	#4,$5(a0)	; $00C30E
	bra.w	Set_ChildSprites	; $00C312
loc_00C316:
	clr.w	($FFFFEEE4).w	; $00C316
	move.w	$12(a0),d0	; $00C31A
	cmpi.w	#$378,d0	; $00C31E
	bcs.s	loc_00C32C	; $00C322
	move.b	#$4,$5(a0)	; $00C324
	bra.s	loc_00C332	; $00C32A
loc_00C32C:
	addq.w	#8,d0	; $00C32C
	move.w	d0,$12(a0)	; $00C32E
loc_00C332:
	bra.w	Set_ChildSprites	; $00C332
loc_00C336:
	jsr	sub_00C398(pc)	; $00C336
	jsr	sub_00C3D0(pc)	; $00C33A
	cmpi.b	#$B,$1D(a0)	; $00C33E
	bne.s	loc_00C350	; $00C344
	move.b	#$C,$1D(a0)	; $00C346
	addq.b	#4,$5(a0)	; $00C34C
loc_00C350:
	jmp	(Draw_Sprite_01A5CE).l	; $00C350
loc_00C356:
	jsr	sub_00C398(pc)	; $00C356
	btst	#$3,(CTRL_1_PRESSED).w	; $00C35A
	bne.s	loc_00C384	; $00C360
	btst	#$2,(CTRL_1_PRESSED).w	; $00C362
	beq.s	loc_00C392	; $00C368
	moveq	#$68,d0	; $00C36A
	jsr	(loc_00160A).l	; $00C36C
	movea.l	$2E(a0),a1	; $00C372
	clr.l	(a1)	; $00C376
	clr.l	$4(a1)	; $00C378
	bset	#$7,(a1)	; $00C37C
	jsr	loc_00B45E(pc)	; $00C380
loc_00C384:
	move.b	#$8,$5(a0)	; $00C384
	clr.w	($FFFFEEE2).w	; $00C38A
	bra.w	loc_00C2E6	; $00C38E
loc_00C392:
	jmp	(Draw_Sprite_01A5CE).l	; $00C392
sub_00C398:
	subq.b	#1,$24(a0)	; $00C398
	bpl.s	locret_00C3BE	; $00C39C
	move.b	#$5,$24(a0)	; $00C39E
loc_00C3A4:
	moveq	#$0,d0	; $00C3A4
	move.b	$23(a0),d0	; $00C3A6
	addq.b	#1,$23(a0)	; $00C3AA
	move.b	byte_00C3C0(pc,d0.w),d0	; $00C3AE
	bpl.s	loc_00C3BA	; $00C3B2
	clr.b	$23(a0)	; $00C3B4
	bra.s	loc_00C3A4	; $00C3B8
loc_00C3BA:
	move.b	d0,$22(a0)	; $00C3BA
locret_00C3BE:
	rts	; $00C3BE
byte_00C3C0:
	dc.b $0D,$0E,$0D,$0E,$0D,$0E,$0D,$0E,$0D,$0E,$0D,$0D,$0D,$0D,$FF,$00	; $00C3C0 data
sub_00C3D0:
	subq.b	#1,$25(a0)	; $00C3D0
	bpl.s	locret_00C3EE	; $00C3D4
	move.b	#$3,$25(a0)	; $00C3D6
	addq.b	#1,$28(a0)	; $00C3DC
	move.b	$28(a0),d0	; $00C3E0
	andi.b	#$3,d0	; $00C3E4
	addq.b	#8,d0	; $00C3E8
	move.b	d0,$1D(a0)	; $00C3EA
locret_00C3EE:
	rts	; $00C3EE
Load_Icon_Art:
	cmpi.b	#$6,d1	; $00C3F0
	bhi.s	loc_00C41C	; $00C3F4
	move.l	a1,-(a7)	; $00C3F6
	move.w	d1,-(a7)	; $00C3F8
	mulu.w	#$8C0,d1	; $00C3FA
	addi.l	#$FFFF0000,d1	; $00C3FE
	move.w	#$B740,d2	; $00C404
	move.w	#$460,d3	; $00C408
	jsr	(Process_DMA_Queue).l	; $00C40C
	move.w	(a7)+,d0	; $00C412
	movea.l	(a7)+,a1	; $00C414
	lea	Pal_Save_ZoneCard1(pc),a2	; $00C416
	bra.s	loc_00C42C	; $00C41A
loc_00C41C:
	lea	Pal_Save_FinishCard1(pc),a2	; $00C41C
	moveq	#$0,d0	; $00C420
	cmpi.b	#$7,$5(a1)	; $00C422
	bcs.s	loc_00C42C	; $00C428
	moveq	#$1,d0	; $00C42A
loc_00C42C:
	lsl.w	#5,d0	; $00C42C
	adda.w	d0,a2	; $00C42E
	lea	($FFFFFC60).w,a3	; $00C430
	moveq	#$7,d0	; $00C434
loc_00C436:
	move.l	(a2)+,(a3)+	; $00C436
	dbf	d0,loc_00C436	; $00C438
	rts	; $00C43C
sub_00C43E:
	lea	($C00000).l,a6	; $00C43E
	jsr	sub_00B7A2(pc)	; $00C444
	move.l	d0,$4(a6)	; $00C448
	move.w	#$A552,d5	; $00C44C
	moveq	#$0,d6	; $00C450
loc_00C452:
	move.b	(a1)+,d6	; $00C452
	bne.s	loc_00C45C	; $00C454
	move.w	#$8000,(a6)	; $00C456
	bra.s	loc_00C452	; $00C45A
loc_00C45C:
	bmi.s	locret_00C466	; $00C45C
	move.w	d5,d4	; $00C45E
	add.w	d6,d4	; $00C460
	move.w	d4,(a6)	; $00C462
	bra.s	loc_00C452	; $00C464
locret_00C466:
	rts	; $00C466
byte_00C468:
	dc.b $2B,$2C,$00,$30,$1E,$33,$22,$FF,$21,$22,$29,$22,$31,$22,$FF	; $00C468 data
byte_00C477:
	dc.b $00,$00,$00,$00,$00,$FF	; $00C477 data
byte_00C47D:
	dc.b $37,$2C,$2B,$22,$00,$FF	; $00C47D data
byte_00C483:
	dc.b $20,$29,$22,$1E,$2F,$FF,$00	; $00C483 data
ArtKos_SaveScreenS3Zone:
	binclude "General/Save Menu/Kosinski Art/Zone Art.bin"	; whole_file_exact_match
Render_HUD_P1_00E56A:
	tst.w	($FFFFFFFA).w	; $00E56A
	bne.s	Render_HUD_00E572	; $00E56E
	rts	; $00E570
Render_HUD_00E572:
	cmpi.b	#$13,(CURRENT_ZONE).w	; $00E572
	bcs.s	loc_00E58E	; $00E578
	moveq	#$8,d4	; $00E57A
	btst	#$3,($FFFFFE05).w	; $00E57C
	bne.s	loc_00E5AA	; $00E582
	tst.w	(RING_COUNT).w	; $00E584
	bne.s	loc_00E5AA	; $00E588
	addq.w	#2,d4	; $00E58A
	bra.s	loc_00E5AA	; $00E58C
loc_00E58E:
	moveq	#$0,d4	; $00E58E
	btst	#$3,($FFFFFE05).w	; $00E590
	bne.s	loc_00E5AA	; $00E596
	tst.w	(RING_COUNT).w	; $00E598
	bne.s	loc_00E5A0	; $00E59C
	addq.w	#2,d4	; $00E59E
loc_00E5A0:
	cmpi.b	#$9,($FFFFFE23).w	; $00E5A0
	bne.s	loc_00E5AA	; $00E5A6
	addq.w	#4,d4	; $00E5A8
loc_00E5AA:
	move.b	(LEVEL_STARTED_FLAG).w,d0	; $00E5AA
	ext.w	d0	; $00E5AE
	bpl.s	loc_00E5B8	; $00E5B0
	addq.w	#8,d0	; $00E5B2
	move.b	d0,(LEVEL_STARTED_FLAG).w	; $00E5B4
loc_00E5B8:
	addi.w	#$8F,d0	; $00E5B8
	move.w	#$108,d1	; $00E5BC
	move.w	#$86CA,d5	; $00E5C0
	lea	Map_HUD_00E5DC(pc),a1	; $00E5C4
	adda.w	$0(a1,d4.w),a1	; $00E5C8
	move.w	(a1)+,d4	; $00E5CC
	subq.w	#1,d4	; $00E5CE
	bmi.s	locret_00E5D8	; $00E5D0
	jmp	(sub_01A95C).l	; $00E5D2
locret_00E5D8:
	rts	; $00E5D8
Render_HUD_P2_00E5DA:
	rts	; $00E5DA
Map_HUD_00E5DC:
	dc.b $00,$0C,$00,$4A,$00,$7C,$00,$B4,$00,$E0,$01,$00	; $00E5DC data
word_00E5E8:
	dc.b $00,$0A,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00E5E8 data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$10,$00,$00,$90,$0D,$20,$28,$00,$28	; $00E5F8 data
	dc.b $A0,$0D,$20,$08,$00,$00,$A0,$01,$20,$00,$00,$20,$A0,$09,$20,$30	; $00E608 data
	dc.b $00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00E618 data
word_00E626:
	dc.b $00,$08,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00E626 data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$10,$00,$00,$90,$0D,$20,$28,$00,$28	; $00E636 data
	dc.b $A0,$09,$20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E	; $00E646 data
	dc.b $00,$10	; $00E656 data
word_00E658:
	dc.b $00,$09,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00E658 data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$28,$00,$28,$A0,$0D,$20,$08,$00,$00	; $00E668 data
	dc.b $A0,$01,$20,$00,$00,$20,$A0,$09,$20,$30,$00,$30,$40,$05,$01,$0A	; $00E678 data
	dc.b $00,$00,$40,$0D,$21,$0E,$00,$10	; $00E688 data
word_00E690:
	dc.b $00,$07,$80,$0D,$20,$00,$00,$00,$80,$0D,$20,$18,$00,$20,$80,$0D	; $00E690 data
	dc.b $20,$20,$00,$40,$90,$0D,$20,$28,$00,$28,$A0,$09,$20,$30,$00,$30	; $00E6A0 data
	dc.b $40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00E6B0 data
word_00E6BC:
	dc.b $00,$05,$80,$0D,$20,$08,$00,$00,$80,$01,$20,$00,$00,$20,$80,$09	; $00E6BC data
	dc.b $20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D,$21,$0E,$00,$10	; $00E6CC data
word_00E6DC:
	dc.b $00,$03,$80,$09,$20,$30,$00,$30,$40,$05,$01,$0A,$00,$00,$40,$0D	; $00E6DC data
	dc.b $21,$0E,$00,$10	; $00E6EC data
HUD_AddToScore_00E6F0:
	move.b	#$1,(UPDATE_HUD_SCORE).w	; $00E6F0
	lea	(SCORE).w,a3	; $00E6F6
	add.l	d0,(a3)	; $00E6FA
	move.l	#$F423F,d1	; $00E6FC
	cmp.l	(a3),d1	; $00E702
	bhi.s	loc_00E708	; $00E704
	move.l	d1,(a3)	; $00E706
loc_00E708:
	move.l	(a3),d0	; $00E708
	cmp.l	(NEXT_EXTRA_LIFE_SCORE).w,d0	; $00E70A
	bcs.s	locret_00E72A	; $00E70E
	addi.l	#$1388,(NEXT_EXTRA_LIFE_SCORE).w	; $00E710
	addq.b	#1,(LIFE_COUNT).w	; $00E718
	addq.b	#1,(UPDATE_HUD_LIFE_COUNT).w	; $00E71C
	move.w	#$2A,d0	; $00E720
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $00E724
locret_00E72A:
	rts	; $00E72A
UpdateHUD_00E72C:
	nop	; $00E72C
	lea	($C00000).l,a6	; $00E72E
	tst.w	($FFFFFFD8).w	; $00E734
	bne.w	loc_00E89C	; $00E738
	tst.w	($FFFFFFFA).w	; $00E73C
	bne.w	loc_00E812	; $00E740
	tst.b	(UPDATE_HUD_SCORE).w	; $00E744
	beq.s	loc_00E75C	; $00E748
	clr.b	(UPDATE_HUD_SCORE).w	; $00E74A
	move.l	#$5C800003,d0	; $00E74E
	move.l	(SCORE).w,d1	; $00E754
	bsr.w	DrawSixDigitNumber_00E97C	; $00E758
loc_00E75C:
	tst.b	(UPDATE_HUD_RING_COUNT).w	; $00E75C
	beq.s	loc_00E77C	; $00E760
	bpl.s	loc_00E768	; $00E762
	bsr.w	HUD_DrawZeroRings_00E8A6	; $00E764
loc_00E768:
	clr.b	(UPDATE_HUD_RING_COUNT).w	; $00E768
	move.l	#$5F400003,d0	; $00E76C
	moveq	#$0,d1	; $00E772
	move.w	(RING_COUNT).w,d1	; $00E774
	bsr.w	DrawThreeDigitNumber_00E972	; $00E778
loc_00E77C:
	tst.b	(UPDATE_HUD_TIMER).w	; $00E77C
	bpl.s	loc_00E78A	; $00E780
	move.b	#$1,(UPDATE_HUD_TIMER).w	; $00E782
	bra.s	loc_00E7C4	; $00E788
loc_00E78A:
	beq.s	loc_00E7E4	; $00E78A
	tst.w	(GAME_PAUSED).w	; $00E78C
	bne.s	loc_00E7E4	; $00E790
	lea	(TIMER).w,a1	; $00E792
	cmpi.l	#$93B3B,(a1)+	; $00E796
	beq.w	UpdateHUD_TimeOver_00E7F4	; $00E79C
	addq.b	#1,-(a1)	; $00E7A0
	cmpi.b	#$3C,(a1)	; $00E7A2
	bcs.s	loc_00E7E4	; $00E7A6
	move.b	#$0,(a1)	; $00E7A8
	addq.b	#1,-(a1)	; $00E7AC
	cmpi.b	#$3C,(a1)	; $00E7AE
	bcs.s	loc_00E7C4	; $00E7B2
	move.b	#$0,(a1)	; $00E7B4
	addq.b	#1,-(a1)	; $00E7B8
	cmpi.b	#$9,(a1)	; $00E7BA
	bcs.s	loc_00E7C4	; $00E7BE
	move.b	#$9,(a1)	; $00E7C0
loc_00E7C4:
	move.l	#$5E400003,d0	; $00E7C4
	moveq	#$0,d1	; $00E7CA
	move.b	($FFFFFE23).w,d1	; $00E7CC
	bsr.w	DrawSingleDigitNumber_00EA4A	; $00E7D0
	move.l	#$5EC00003,d0	; $00E7D4
	moveq	#$0,d1	; $00E7DA
	move.b	($FFFFFE24).w,d1	; $00E7DC
	bsr.w	DrawTwoDigitNumber_00EA54	; $00E7E0
loc_00E7E4:
	tst.b	(UPDATE_HUD_LIFE_COUNT).w	; $00E7E4
	beq.s	locret_00E7F2	; $00E7E8
	clr.b	(UPDATE_HUD_LIFE_COUNT).w	; $00E7EA
	bsr.w	HUD_Lives_00EB10	; $00E7EE
locret_00E7F2:
	rts	; $00E7F2
UpdateHUD_TimeOver_00E7F4:
	clr.b	(UPDATE_HUD_TIMER).w	; $00E7F4
	lea	(PLAYER_1).w,a0	; $00E7F8
	cmpi.b	#$6,$5(a0)	; $00E7FC
	bcc.s	loc_00E80A	; $00E802
	movea.l	a0,a2	; $00E804
	bsr.w	Kill_Character	; $00E806
loc_00E80A:
	move.b	#$1,(TIME_OVER_FLAG).w	; $00E80A
	rts	; $00E810
loc_00E812:
	bsr.w	HUD_Debug_00E91A	; $00E812
	tst.b	(UPDATE_HUD_RING_COUNT).w	; $00E816
	beq.s	loc_00E836	; $00E81A
	bpl.s	loc_00E822	; $00E81C
	bsr.w	HUD_DrawZeroRings_00E8A6	; $00E81E
loc_00E822:
	clr.b	(UPDATE_HUD_RING_COUNT).w	; $00E822
	move.l	#$5F400003,d0	; $00E826
	moveq	#$0,d1	; $00E82C
	move.w	(RING_COUNT).w,d1	; $00E82E
	bsr.w	DrawThreeDigitNumber_00E972	; $00E832
loc_00E836:
	move.l	#$5E400003,d0	; $00E836
	moveq	#$0,d1	; $00E83C
	move.w	(LAG_FRAME_COUNT).w,d1	; $00E83E
	bsr.w	DrawSingleDigitNumber_00EA4A	; $00E842
	move.l	#$5EC00003,d0	; $00E846
	moveq	#$0,d1	; $00E84C
	move.b	(SPRITES_DRAWN).w,d1	; $00E84E
	bsr.w	DrawTwoDigitNumber_00EA54	; $00E852
	tst.b	(UPDATE_HUD_LIFE_COUNT).w	; $00E856
	beq.s	loc_00E864	; $00E85A
	clr.b	(UPDATE_HUD_LIFE_COUNT).w	; $00E85C
	bsr.w	HUD_Lives_00EB10	; $00E860
loc_00E864:
	tst.w	(GAME_PAUSED).w	; $00E864
	bne.s	locret_00E89A	; $00E868
	lea	(TIMER).w,a1	; $00E86A
	cmpi.l	#$93B3B,(a1)+	; $00E86E
	nop	; $00E874
	addq.b	#1,-(a1)	; $00E876
	cmpi.b	#$3C,(a1)	; $00E878
	bcs.s	locret_00E89A	; $00E87C
	move.b	#$0,(a1)	; $00E87E
	addq.b	#1,-(a1)	; $00E882
	cmpi.b	#$3C,(a1)	; $00E884
	bcs.s	locret_00E89A	; $00E888
	move.b	#$0,(a1)	; $00E88A
	addq.b	#1,-(a1)	; $00E88E
	cmpi.b	#$9,(a1)	; $00E890
	bcs.s	locret_00E89A	; $00E894
	move.b	#$9,(a1)	; $00E896
locret_00E89A:
	rts	; $00E89A
loc_00E89C:
	tst.w	($FFFFFFFA).w	; $00E89C
	bne.w	HUD_Debug_00E91A	; $00E8A0
	rts	; $00E8A4
HUD_DrawZeroRings_00E8A6:
	move.l	#$5F400003,($C00004).l	; $00E8A6
	lea	HUD_Zero_Rings_00E916(pc),a2	; $00E8B0
	move.w	#$2,d2	; $00E8B4
	bra.s	loc_00E8DC	; $00E8B8
HUD_DrawInitial_00E8BA:
	lea	($C00000).l,a6	; $00E8BA
	bsr.w	HUD_Lives_00EB10	; $00E8C0
	tst.w	($FFFFFFD8).w	; $00E8C4
	bne.s	locret_00E908	; $00E8C8
	move.l	#$5C400003,($C00004).l	; $00E8CA
	lea	HUD_Initial_Parts_00E90A(pc),a2	; $00E8D4
	move.w	#$E,d2	; $00E8D8
loc_00E8DC:
	lea	ArtUnc_HUDDigits_00EB7C(pc),a1	; $00E8DC
loc_00E8E0:
	move.w	#$F,d1	; $00E8E0
	move.b	(a2)+,d0	; $00E8E4
	bmi.s	loc_00E8FC	; $00E8E6
	ext.w	d0	; $00E8E8
	lsl.w	#5,d0	; $00E8EA
	lea	$0(a1,d0.w),a3	; $00E8EC
loc_00E8F0:
	move.l	(a3)+,(a6)	; $00E8F0
	dbf	d1,loc_00E8F0	; $00E8F2
loc_00E8F6:
	dbf	d2,loc_00E8E0	; $00E8F6
	rts	; $00E8FA
loc_00E8FC:
	move.l	#$0,(a6)	; $00E8FC
	dbf	d1,loc_00E8FC	; $00E902
	bra.s	loc_00E8F6	; $00E906
locret_00E908:
	rts	; $00E908
HUD_Initial_Parts_00E90A:
	dc.b $16,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$14,$00,$00	; $00E90A data
HUD_Zero_Rings_00E916:
	dc.b $FF,$FF,$00,$00	; $00E916 data
HUD_Debug_00E91A:
	move.l	#$5C400003,($C00004).l	; $00E91A
	move.w	(CAMERA_X_POS).w,d1	; $00E924
	swap	d1	; $00E928
	move.w	($FFFFB010).w,d1	; $00E92A
	bsr.s	sub_00E93A	; $00E92E
	move.w	(CAMERA_Y_POS).w,d1	; $00E930
	swap	d1	; $00E934
	move.w	($FFFFB014).w,d1	; $00E936
sub_00E93A:
	moveq	#$7,d6	; $00E93A
	lea	(ArtUnc_DebugDigits_00EFBC).l,a1	; $00E93C
loc_00E942:
	rol.w	#4,d1	; $00E942
	move.w	d1,d2	; $00E944
	andi.w	#$F,d2	; $00E946
	cmpi.w	#$A,d2	; $00E94A
	bcs.s	loc_00E954	; $00E94E
	addi.w	#$7,d2	; $00E950
loc_00E954:
	lsl.w	#5,d2	; $00E954
	lea	$0(a1,d2.w),a3	; $00E956
	move.l	(a3)+,(a6)	; $00E95A
	move.l	(a3)+,(a6)	; $00E95C
	move.l	(a3)+,(a6)	; $00E95E
	move.l	(a3)+,(a6)	; $00E960
	move.l	(a3)+,(a6)	; $00E962
	move.l	(a3)+,(a6)	; $00E964
	move.l	(a3)+,(a6)	; $00E966
	move.l	(a3)+,(a6)	; $00E968
	swap	d1	; $00E96A
	dbf	d6,loc_00E942	; $00E96C
	rts	; $00E970
DrawThreeDigitNumber_00E972:
	lea	(dword_00EA3E).l,a2	; $00E972
	moveq	#$2,d6	; $00E978
	bra.s	loc_00E984	; $00E97A
DrawSixDigitNumber_00E97C:
	lea	(dword_00EA32).l,a2	; $00E97C
	moveq	#$5,d6	; $00E982
loc_00E984:
	moveq	#$0,d4	; $00E984
	lea	ArtUnc_HUDDigits_00EB7C(pc),a1	; $00E986
loc_00E98A:
	moveq	#$0,d2	; $00E98A
	move.l	(a2)+,d3	; $00E98C
loc_00E98E:
	sub.l	d3,d1	; $00E98E
	bcs.s	loc_00E996	; $00E990
	addq.w	#1,d2	; $00E992
	bra.s	loc_00E98E	; $00E994
loc_00E996:
	add.l	d3,d1	; $00E996
	tst.w	d2	; $00E998
	beq.s	loc_00E9A0	; $00E99A
	move.w	#$1,d4	; $00E99C
loc_00E9A0:
	tst.w	d4	; $00E9A0
	beq.s	loc_00E9CE	; $00E9A2
	lsl.w	#6,d2	; $00E9A4
	move.l	d0,$4(a6)	; $00E9A6
	lea	$0(a1,d2.w),a3	; $00E9AA
	move.l	(a3)+,(a6)	; $00E9AE
	move.l	(a3)+,(a6)	; $00E9B0
	move.l	(a3)+,(a6)	; $00E9B2
	move.l	(a3)+,(a6)	; $00E9B4
	move.l	(a3)+,(a6)	; $00E9B6
	move.l	(a3)+,(a6)	; $00E9B8
	move.l	(a3)+,(a6)	; $00E9BA
	move.l	(a3)+,(a6)	; $00E9BC
	move.l	(a3)+,(a6)	; $00E9BE
	move.l	(a3)+,(a6)	; $00E9C0
	move.l	(a3)+,(a6)	; $00E9C2
	move.l	(a3)+,(a6)	; $00E9C4
	move.l	(a3)+,(a6)	; $00E9C6
	move.l	(a3)+,(a6)	; $00E9C8
	move.l	(a3)+,(a6)	; $00E9CA
	move.l	(a3)+,(a6)	; $00E9CC
loc_00E9CE:
	addi.l	#$400000,d0	; $00E9CE
	dbf	d6,loc_00E98A	; $00E9D4
	rts	; $00E9D8
	move.l	#$5F800003,($C00004).l	; $00E9DA
	lea	($C00000).l,a6	; $00E9E4
	lea	(dword_00EA42).l,a2	; $00E9EA
	moveq	#$1,d6	; $00E9F0
	moveq	#$0,d4	; $00E9F2
	lea	ArtUnc_HUDDigits_00EB7C(pc),a1	; $00E9F4
loc_00E9F8:
	moveq	#$0,d2	; $00E9F8
	move.l	(a2)+,d3	; $00E9FA
loc_00E9FC:
	sub.l	d3,d1	; $00E9FC
	bcs.s	loc_00EA04	; $00E9FE
	addq.w	#1,d2	; $00EA00
	bra.s	loc_00E9FC	; $00EA02
loc_00EA04:
	add.l	d3,d1	; $00EA04
	lsl.w	#6,d2	; $00EA06
	lea	$0(a1,d2.w),a3	; $00EA08
	move.l	(a3)+,(a6)	; $00EA0C
	move.l	(a3)+,(a6)	; $00EA0E
	move.l	(a3)+,(a6)	; $00EA10
	move.l	(a3)+,(a6)	; $00EA12
	move.l	(a3)+,(a6)	; $00EA14
	move.l	(a3)+,(a6)	; $00EA16
	move.l	(a3)+,(a6)	; $00EA18
	move.l	(a3)+,(a6)	; $00EA1A
	move.l	(a3)+,(a6)	; $00EA1C
	move.l	(a3)+,(a6)	; $00EA1E
	move.l	(a3)+,(a6)	; $00EA20
	move.l	(a3)+,(a6)	; $00EA22
	move.l	(a3)+,(a6)	; $00EA24
	move.l	(a3)+,(a6)	; $00EA26
	move.l	(a3)+,(a6)	; $00EA28
	move.l	(a3)+,(a6)	; $00EA2A
	dbf	d6,loc_00E9F8	; $00EA2C
	rts	; $00EA30
dword_00EA32:
	dc.b $00,$01,$86,$A0,$00,$00,$27,$10	; $00EA32 data
dword_00EA3A:
	dc.b $00,$00,$03,$E8	; $00EA3A data
dword_00EA3E:
	dc.b $00,$00,$00,$64	; $00EA3E data
dword_00EA42:
	dc.b $00,$00,$00,$0A	; $00EA42 data
dword_00EA46:
	dc.b $00,$00,$00,$01	; $00EA46 data
DrawSingleDigitNumber_00EA4A:
	lea	(dword_00EA46).l,a2	; $00EA4A
	moveq	#$0,d6	; $00EA50
	bra.s	loc_00EA5C	; $00EA52
DrawTwoDigitNumber_00EA54:
	lea	(dword_00EA42).l,a2	; $00EA54
	moveq	#$1,d6	; $00EA5A
loc_00EA5C:
	moveq	#$0,d4	; $00EA5C
	lea	ArtUnc_HUDDigits_00EB7C(pc),a1	; $00EA5E
loc_00EA62:
	moveq	#$0,d2	; $00EA62
	move.l	(a2)+,d3	; $00EA64
loc_00EA66:
	sub.l	d3,d1	; $00EA66
	bcs.s	loc_00EA6E	; $00EA68
	addq.w	#1,d2	; $00EA6A
	bra.s	loc_00EA66	; $00EA6C
loc_00EA6E:
	add.l	d3,d1	; $00EA6E
	tst.w	d2	; $00EA70
	beq.s	loc_00EA78	; $00EA72
	move.w	#$1,d4	; $00EA74
loc_00EA78:
	lsl.w	#6,d2	; $00EA78
	move.l	d0,$4(a6)	; $00EA7A
	lea	$0(a1,d2.w),a3	; $00EA7E
	move.l	(a3)+,(a6)	; $00EA82
	move.l	(a3)+,(a6)	; $00EA84
	move.l	(a3)+,(a6)	; $00EA86
	move.l	(a3)+,(a6)	; $00EA88
	move.l	(a3)+,(a6)	; $00EA8A
	move.l	(a3)+,(a6)	; $00EA8C
	move.l	(a3)+,(a6)	; $00EA8E
	move.l	(a3)+,(a6)	; $00EA90
	move.l	(a3)+,(a6)	; $00EA92
	move.l	(a3)+,(a6)	; $00EA94
	move.l	(a3)+,(a6)	; $00EA96
	move.l	(a3)+,(a6)	; $00EA98
	move.l	(a3)+,(a6)	; $00EA9A
	move.l	(a3)+,(a6)	; $00EA9C
	move.l	(a3)+,(a6)	; $00EA9E
	move.l	(a3)+,(a6)	; $00EAA0
	addi.l	#$400000,d0	; $00EAA2
	dbf	d6,loc_00EA62	; $00EAA8
	rts	; $00EAAC
	lea	(dword_00EA3A).l,a2	; $00EAAE
	moveq	#$3,d6	; $00EAB4
	moveq	#$0,d4	; $00EAB6
	lea	ArtUnc_HUDDigits_00EB7C(pc),a1	; $00EAB8
loc_00EABC:
	moveq	#$0,d2	; $00EABC
	move.l	(a2)+,d3	; $00EABE
loc_00EAC0:
	sub.l	d3,d1	; $00EAC0
	bcs.s	loc_00EAC8	; $00EAC2
	addq.w	#1,d2	; $00EAC4
	bra.s	loc_00EAC0	; $00EAC6
loc_00EAC8:
	add.l	d3,d1	; $00EAC8
	tst.w	d2	; $00EACA
	beq.s	loc_00EAD2	; $00EACC
	move.w	#$1,d4	; $00EACE
loc_00EAD2:
	tst.w	d4	; $00EAD2
	beq.s	loc_00EB02	; $00EAD4
	lsl.w	#6,d2	; $00EAD6
	lea	$0(a1,d2.w),a3	; $00EAD8
	move.l	(a3)+,(a6)	; $00EADC
	move.l	(a3)+,(a6)	; $00EADE
	move.l	(a3)+,(a6)	; $00EAE0
	move.l	(a3)+,(a6)	; $00EAE2
	move.l	(a3)+,(a6)	; $00EAE4
	move.l	(a3)+,(a6)	; $00EAE6
	move.l	(a3)+,(a6)	; $00EAE8
	move.l	(a3)+,(a6)	; $00EAEA
	move.l	(a3)+,(a6)	; $00EAEC
	move.l	(a3)+,(a6)	; $00EAEE
	move.l	(a3)+,(a6)	; $00EAF0
	move.l	(a3)+,(a6)	; $00EAF2
	move.l	(a3)+,(a6)	; $00EAF4
	move.l	(a3)+,(a6)	; $00EAF6
	move.l	(a3)+,(a6)	; $00EAF8
	move.l	(a3)+,(a6)	; $00EAFA
loc_00EAFC:
	dbf	d6,loc_00EABC	; $00EAFC
	rts	; $00EB00
loc_00EB02:
	moveq	#$F,d5	; $00EB02
loc_00EB04:
	move.l	#$0,(a6)	; $00EB04
	dbf	d5,loc_00EB04	; $00EB0A
	bra.s	loc_00EAFC	; $00EB0E
HUD_Lives_00EB10:
	move.l	#$7BA00003,d0	; $00EB10
	moveq	#$0,d1	; $00EB16
	move.b	(LIFE_COUNT).w,d1	; $00EB18
	lea	(dword_00EA42).l,a2	; $00EB1C
	moveq	#$1,d6	; $00EB22
	moveq	#$0,d4	; $00EB24
	lea	ArtUnc_LivesDigits_00EE7C(pc),a1	; $00EB26
loc_00EB2A:
	move.l	d0,$4(a6)	; $00EB2A
	moveq	#$0,d2	; $00EB2E
	move.l	(a2)+,d3	; $00EB30
loc_00EB32:
	sub.l	d3,d1	; $00EB32
	bcs.s	loc_00EB3A	; $00EB34
	addq.w	#1,d2	; $00EB36
	bra.s	loc_00EB32	; $00EB38
loc_00EB3A:
	add.l	d3,d1	; $00EB3A
	tst.w	d2	; $00EB3C
	beq.s	loc_00EB44	; $00EB3E
	move.w	#$1,d4	; $00EB40
loc_00EB44:
	tst.w	d4	; $00EB44
	beq.s	loc_00EB6A	; $00EB46
loc_00EB48:
	lsl.w	#5,d2	; $00EB48
	lea	$0(a1,d2.w),a3	; $00EB4A
	move.l	(a3)+,(a6)	; $00EB4E
	move.l	(a3)+,(a6)	; $00EB50
	move.l	(a3)+,(a6)	; $00EB52
	move.l	(a3)+,(a6)	; $00EB54
	move.l	(a3)+,(a6)	; $00EB56
	move.l	(a3)+,(a6)	; $00EB58
	move.l	(a3)+,(a6)	; $00EB5A
	move.l	(a3)+,(a6)	; $00EB5C
loc_00EB5E:
	addi.l	#$400000,d0	; $00EB5E
	dbf	d6,loc_00EB2A	; $00EB64
	rts	; $00EB68
loc_00EB6A:
	tst.w	d6	; $00EB6A
	beq.s	loc_00EB48	; $00EB6C
	moveq	#$7,d5	; $00EB6E
loc_00EB70:
	move.l	#$0,(a6)	; $00EB70
	dbf	d5,loc_00EB70	; $00EB76
	bra.s	loc_00EB5E	; $00EB7A
ArtUnc_HUDDigits_00EB7C:
	binclude "General/Sprites/HUD Icon/HUD Digits_00EB7C.bin"	; whole_file_exact_match
ArtUnc_LivesDigits_00EE7C:
	binclude "General/Sprites/HUD Icon/Lives Digits_00EE7C.bin"	; whole_file_exact_match
ArtUnc_DebugDigits_00EFBC:
	dc.b $FF,$11,$1F,$FF,$F1,$FF,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00EFBC data
	dc.b $11,$FF,$F1,$1F,$F1,$1F,$F1,$FF,$FF,$11,$1F,$FF,$FF,$FF,$FF,$FF	; $00EFCC data
	dc.b $FF,$F1,$1F,$FF,$FF,$11,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF	; $00EFDC data
	dc.b $FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$F1,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00EFEC data
	dc.b $F1,$11,$11,$FF,$11,$FF,$F1,$1F,$FF,$FF,$11,$1F,$FF,$11,$11,$FF	; $00EFFC data
	dc.b $F1,$11,$1F,$FF,$11,$1F,$FF,$FF,$11,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00F00C data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$F1,$1F,$FF,$FF,$11,$11,$FF	; $00F01C data
	dc.b $FF,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F02C data
	dc.b $FF,$F1,$11,$FF,$FF,$11,$11,$FF,$F1,$1F,$11,$FF,$11,$FF,$11,$FF	; $00F03C data
	dc.b $11,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF	; $00F04C data
	dc.b $11,$11,$11,$FF,$11,$FF,$FF,$FF,$11,$11,$11,$FF,$FF,$FF,$F1,$1F	; $00F05C data
	dc.b $FF,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F06C data
	dc.b $FF,$11,$11,$FF,$F1,$1F,$FF,$FF,$11,$FF,$FF,$FF,$11,$11,$11,$FF	; $00F07C data
	dc.b $11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F08C data
	dc.b $11,$11,$11,$1F,$11,$FF,$F1,$1F,$FF,$FF,$11,$FF,$FF,$F1,$1F,$FF	; $00F09C data
	dc.b $FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF,$FF	; $00F0AC data
	dc.b $F1,$11,$1F,$FF,$11,$FF,$F1,$FF,$11,$1F,$F1,$FF,$F1,$11,$1F,$FF	; $00F0BC data
	dc.b $1F,$F1,$11,$1F,$1F,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F0CC data
	dc.b $F1,$11,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$F1,$11,$11,$1F	; $00F0DC data
	dc.b $FF,$FF,$F1,$1F,$FF,$FF,$11,$FF,$F1,$11,$1F,$FF,$FF,$FF,$FF,$FF	; $00F0EC data
	dc.b $FF,$F1,$1F,$FF,$FF,$11,$11,$1F,$F1,$1F,$FF,$FF,$FF,$11,$11,$FF	; $00F0FC data
	dc.b $FF,$FF,$F1,$1F,$F1,$11,$11,$FF,$FF,$F1,$1F,$FF,$FF,$FF,$FF,$FF	; $00F10C data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F1,$11,$11,$FF	; $00F11C data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $00F12C data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F1,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F13C data
	dc.b $F1,$11,$11,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $00F14C data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$11,$FF,$F1,$11,$11,$1F	; $00F15C data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$FF,$FF	; $00F16C data
	dc.b $FF,$FF,$FF,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$11,$FF,$F1,$11,$11,$1F	; $00F17C data
	dc.b $F1,$11,$11,$1F,$FF,$FF,$11,$FF,$FF,$FF,$1F,$FF,$FF,$FF,$FF,$FF	; $00F18C data
	dc.b $F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$F1,$1F,$FF,$11,$11,$FF	; $00F19C data
	dc.b $FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$F1,$1F,$FF,$FF,$FF,$FF,$FF	; $00F1AC data
	dc.b $11,$11,$11,$1F,$FF,$FF,$11,$1F,$FF,$F1,$11,$FF,$FF,$11,$1F,$FF	; $00F1BC data
	dc.b $F1,$11,$FF,$FF,$11,$1F,$FF,$FF,$11,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00F1CC data
	dc.b $FF,$11,$1F,$FF,$F1,$1F,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00F1DC data
	dc.b $11,$11,$11,$1F,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$FF,$FF,$FF,$FF	; $00F1EC data
	dc.b $11,$11,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$11,$11,$11,$FF	; $00F1FC data
	dc.b $11,$FF,$F1,$1F,$11,$FF,$F1,$1F,$11,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F20C data
	dc.b $FF,$11,$11,$FF,$F1,$1F,$F1,$1F,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF	; $00F21C data
	dc.b $11,$FF,$FF,$FF,$F1,$1F,$F1,$1F,$FF,$11,$11,$FF,$FF,$FF,$FF,$FF	; $00F22C data
	dc.b $11,$11,$1F,$FF,$11,$FF,$11,$FF,$11,$FF,$F1,$1F,$11,$FF,$F1,$1F	; $00F23C data
	dc.b $11,$FF,$F1,$1F,$11,$FF,$11,$FF,$11,$11,$1F,$FF,$FF,$FF,$FF,$FF	; $00F24C data
	dc.b $11,$11,$11,$1F,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$11,$1F,$FF	; $00F25C data
	dc.b $11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$11,$11,$1F,$FF,$FF,$FF,$FF	; $00F26C data
	dc.b $11,$11,$11,$1F,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$11,$1F,$FF	; $00F27C data
	dc.b $11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$11,$FF,$FF,$FF,$FF,$FF,$FF,$FF	; $00F28C data
Load_Rings:
	moveq	#$0,d0	; $00F29C
	move.b	(RINGS_MANAGER_ROUTINE).w,d0	; $00F29E
	move.w	off_00F2AA(pc,d0.w),d0	; $00F2A2
	jmp	off_00F2AA(pc,d0.w)	; $00F2A6
off_00F2AA:
	dc.w loc_00F2AE-off_00F2AA	; $00F2AA
	dc.w loc_00F2EC-off_00F2AA	; $00F2AC
loc_00F2AE:
	addq.b	#2,(RINGS_MANAGER_ROUTINE).w	; $00F2AE
	bsr.w	sub_00F46A	; $00F2B2
	movea.l	(RING_START_ADDR_ROM).w,a1	; $00F2B6
	lea	(RING_STATUS_TABLE).w,a2	; $00F2BA
	move.w	(CAMERA_X_POS).w,d4	; $00F2BE
	subq.w	#8,d4	; $00F2C2
	bhi.s	loc_00F2CE	; $00F2C4
	moveq	#$1,d4	; $00F2C6
	bra.s	loc_00F2CE	; $00F2C8
loc_00F2CA:
	addq.w	#4,a1	; $00F2CA
	addq.w	#2,a2	; $00F2CC
loc_00F2CE:
	cmp.w	(a1),d4	; $00F2CE
	bhi.s	loc_00F2CA	; $00F2D0
	move.l	a1,(RING_START_ADDR_ROM).w	; $00F2D2
	move.w	a2,(RING_START_ADDR_RAM).w	; $00F2D6
	addi.w	#$150,d4	; $00F2DA
	bra.s	loc_00F2E2	; $00F2DE
loc_00F2E0:
	addq.w	#4,a1	; $00F2E0
loc_00F2E2:
	cmp.w	(a1),d4	; $00F2E2
	bhi.s	loc_00F2E0	; $00F2E4
	move.l	a1,(RING_END_ADDR_ROM).w	; $00F2E6
	rts	; $00F2EA
loc_00F2EC:
	lea	(RING_CONSUMPTION_COUNT).w,a2	; $00F2EC
	move.w	(a2)+,d1	; $00F2F0
	subq.w	#1,d1	; $00F2F2
	bcs.s	loc_00F320	; $00F2F4
loc_00F2F6:
	move.w	(a2)+,d0	; $00F2F6
	beq.s	loc_00F2F6	; $00F2F8
	movea.w	d0,a1	; $00F2FA
	subq.b	#1,(a1)	; $00F2FC
	bne.s	loc_00F31C	; $00F2FE
	move.b	#$6,(a1)	; $00F300
	addq.b	#1,$1(a1)	; $00F304
	cmpi.b	#$8,$1(a1)	; $00F308
	bne.s	loc_00F31C	; $00F30E
	move.w	#$FFFF,(a1)	; $00F310
	clr.w	-$2(a2)	; $00F314
	subq.w	#1,(RING_CONSUMPTION_COUNT).w	; $00F318
loc_00F31C:
	dbf	d1,loc_00F2F6	; $00F31C
loc_00F320:
	movea.l	(RING_START_ADDR_ROM).w,a1	; $00F320
	movea.w	(RING_START_ADDR_RAM).w,a2	; $00F324
	move.w	(CAMERA_X_POS).w,d4	; $00F328
	subq.w	#8,d4	; $00F32C
	bhi.s	loc_00F338	; $00F32E
	moveq	#$1,d4	; $00F330
	bra.s	loc_00F338	; $00F332
loc_00F334:
	addq.w	#4,a1	; $00F334
	addq.w	#2,a2	; $00F336
loc_00F338:
	cmp.w	(a1),d4	; $00F338
	bhi.s	loc_00F334	; $00F33A
	bra.s	loc_00F342	; $00F33C
loc_00F33E:
	subq.w	#4,a1	; $00F33E
	subq.w	#2,a2	; $00F340
loc_00F342:
	cmp.w	-$4(a1),d4	; $00F342
	bls.s	loc_00F33E	; $00F346
	move.l	a1,(RING_START_ADDR_ROM).w	; $00F348
	move.w	a2,(RING_START_ADDR_RAM).w	; $00F34C
	movea.l	(RING_END_ADDR_ROM).w,a2	; $00F350
	addi.w	#$150,d4	; $00F354
	bra.s	loc_00F35C	; $00F358
loc_00F35A:
	addq.w	#4,a2	; $00F35A
loc_00F35C:
	cmp.w	(a2),d4	; $00F35C
	bhi.s	loc_00F35A	; $00F35E
	bra.s	loc_00F364	; $00F360
loc_00F362:
	subq.w	#4,a2	; $00F362
loc_00F364:
	cmp.w	-$4(a2),d4	; $00F364
	bls.s	loc_00F362	; $00F368
	move.l	a2,(RING_END_ADDR_ROM).w	; $00F36A
	rts	; $00F36E
Test_Ring_Collisions:
	cmpi.b	#$5A,$34(a0)	; $00F370
	bcc.w	locret_00F434	; $00F376
	movea.l	(RING_START_ADDR_ROM).w,a1	; $00F37A
	movea.l	(RING_END_ADDR_ROM).w,a2	; $00F37E
	cmpa.l	a1,a2	; $00F382
	beq.w	locret_00F434	; $00F384
	movea.w	(RING_START_ADDR_RAM).w,a4	; $00F388
	btst	#$5,$2B(a0)	; $00F38C
	beq.s	Test_Ring_Collisions_NoAttraction	; $00F392
	move.w	$10(a0),d2	; $00F394
	move.w	$14(a0),d3	; $00F398
	subi.w	#$40,d2	; $00F39C
	subi.w	#$40,d3	; $00F3A0
	move.w	#$6,d1	; $00F3A4
	move.w	#$C,d6	; $00F3A8
	move.w	#$80,d4	; $00F3AC
	move.w	#$80,d5	; $00F3B0
	bra.s	Test_Ring_Collisions_NextRing	; $00F3B4
Test_Ring_Collisions_NoAttraction:
	move.w	$10(a0),d2	; $00F3B6
	move.w	$14(a0),d3	; $00F3BA
	subi.w	#$8,d2	; $00F3BE
	moveq	#$0,d5	; $00F3C2
	move.b	$1E(a0),d5	; $00F3C4
	subq.b	#3,d5	; $00F3C8
	sub.w	d5,d3	; $00F3CA
	move.w	#$6,d1	; $00F3CC
	move.w	#$C,d6	; $00F3D0
	move.w	#$10,d4	; $00F3D4
	add.w	d5,d5	; $00F3D8
Test_Ring_Collisions_NextRing:
	tst.w	(a4)	; $00F3DA
	bne.w	loc_00F42A	; $00F3DC
	move.w	(a1),d0	; $00F3E0
	sub.w	d1,d0	; $00F3E2
	sub.w	d2,d0	; $00F3E4
	bcc.s	loc_00F3F0	; $00F3E6
	add.w	d6,d0	; $00F3E8
	bcs.s	loc_00F3F6	; $00F3EA
	bra.w	loc_00F42A	; $00F3EC
loc_00F3F0:
	cmp.w	d4,d0	; $00F3F0
	bhi.w	loc_00F42A	; $00F3F2
loc_00F3F6:
	move.w	$2(a1),d0	; $00F3F6
	sub.w	d1,d0	; $00F3FA
	sub.w	d3,d0	; $00F3FC
	bcc.s	loc_00F408	; $00F3FE
	add.w	d6,d0	; $00F400
	bcs.s	loc_00F40E	; $00F402
	bra.w	loc_00F42A	; $00F404
loc_00F408:
	cmp.w	d5,d0	; $00F408
	bhi.w	loc_00F42A	; $00F40A
loc_00F40E:
	btst	#$5,$2B(a0)	; $00F40E
	bne.s	Test_Ring_Collisions_AttractRing	; $00F414
loc_00F416:
	move.w	#$604,(a4)	; $00F416
	bsr.s	sub_00F436	; $00F41A
	lea	(RING_CONSUMPTION_LIST).w,a3	; $00F41C
loc_00F420:
	tst.w	(a3)+	; $00F420
	bne.s	loc_00F420	; $00F422
	move.w	a4,-(a3)	; $00F424
	addq.w	#1,(RING_CONSUMPTION_COUNT).w	; $00F426
loc_00F42A:
	addq.w	#4,a1	; $00F42A
	addq.w	#2,a4	; $00F42C
	cmpa.l	a1,a2	; $00F42E
	bne.w	Test_Ring_Collisions_NextRing	; $00F430
locret_00F434:
	rts	; $00F434
sub_00F436:
	subq.w	#1,(PERFECT_RINGS_LEFT).w	; $00F436
	jmp	(GiveRing).l	; $00F43A
Test_Ring_Collisions_AttractRing:
	movea.l	a1,a3	; $00F440
	jsr	(Create_New_Sprite_01B450).l	; $00F442
	bne.w	loc_00F466	; $00F448
	move.l	#Obj_Attracted_Ring,(a1)	; $00F44C
	move.w	(a3),$10(a1)	; $00F452
	move.w	$2(a3),$14(a1)	; $00F456
	move.w	a4,$30(a1)	; $00F45C
	move.w	#$FFFF,(a4)	; $00F460
	rts	; $00F464
loc_00F466:
	movea.l	a3,a1	; $00F466
	bra.s	loc_00F416	; $00F468
sub_00F46A:
	moveq	#$0,d0	; $00F46A
	tst.b	(RESPAWN_TABLE_KEEP).w	; $00F46C
	bne.s	loc_00F480	; $00F470
	lea	(RING_STATUS_TABLE).w,a1	; $00F472
	move.w	#$FF,d1	; $00F476
loc_00F47A:
	move.l	d0,(a1)+	; $00F47A
	dbf	d1,loc_00F47A	; $00F47C
loc_00F480:
	lea	(RING_CONSUMPTION_COUNT).w,a1	; $00F480
	moveq	#$1F,d1	; $00F484
loc_00F486:
	move.l	d0,(a1)+	; $00F486
	dbf	d1,loc_00F486	; $00F488
	lea	($FE0000).l,a1	; $00F48C
	move.w	#$1FF,d1	; $00F492
loc_00F496:
	move.l	d0,(a1)+	; $00F496
	dbf	d1,loc_00F496	; $00F498
	move.l	#$FE0000,(RING_START_ADDR_ROM).w	; $00F49C
	move.w	(CURRENT_ZONE).w,d0	; $00F4A4
	ror.b	#1,d0	; $00F4A8
	lsr.w	#5,d0	; $00F4AA
	lea	(Data_0A0198).l,a1	; $00F4AC
	movea.l	$0(a1,d0.w),a1	; $00F4B2
	lea	($FE0004).l,a2	; $00F4B6
	moveq	#$0,d5	; $00F4BC
loc_00F4BE:
	move.w	(a1)+,d2	; $00F4BE
	bmi.s	loc_00F4FE	; $00F4C0
	move.w	(a1)+,d3	; $00F4C2
	bmi.s	loc_00F4E2	; $00F4C4
	move.w	d3,d0	; $00F4C6
	rol.w	#4,d0	; $00F4C8
	andi.w	#$7,d0	; $00F4CA
	andi.w	#$FFF,d3	; $00F4CE
loc_00F4D2:
	move.w	d2,(a2)+	; $00F4D2
	move.w	d3,(a2)+	; $00F4D4
	addi.w	#$18,d2	; $00F4D6
	addq.w	#1,d5	; $00F4DA
	dbf	d0,loc_00F4D2	; $00F4DC
	bra.s	loc_00F4BE	; $00F4E0
loc_00F4E2:
	move.w	d3,d0	; $00F4E2
	rol.w	#4,d0	; $00F4E4
	andi.w	#$7,d0	; $00F4E6
	andi.w	#$FFF,d3	; $00F4EA
loc_00F4EE:
	move.w	d2,(a2)+	; $00F4EE
	move.w	d3,(a2)+	; $00F4F0
	addi.w	#$18,d3	; $00F4F2
	addq.w	#1,d5	; $00F4F6
	dbf	d0,loc_00F4EE	; $00F4F8
	bra.s	loc_00F4BE	; $00F4FC
loc_00F4FE:
	move.w	d5,(PERFECT_RINGS_LEFT).w	; $00F4FE
	move.w	#$0,($FFFFFF06).w	; $00F502
	moveq	#-$1,d0	; $00F508
	move.l	d0,(a2)+	; $00F50A
	subq.w	#1,a2	; $00F50C
	move.l	a2,($FE0800).l	; $00F50E
	lea	($FE0000).l,a1	; $00F514
	move.w	#$1FE,d3	; $00F51A
loc_00F51E:
	move.w	d3,d4	; $00F51E
	lea	$4(a1),a2	; $00F520
	move.w	(a1),d0	; $00F524
loc_00F526:
	move.w	(a2),d1	; $00F526
	beq.s	loc_00F536	; $00F528
	cmp.w	d1,d0	; $00F52A
	bls.s	loc_00F536	; $00F52C
	move.l	(a2),d0	; $00F52E
	move.l	(a1),(a2)	; $00F530
	move.l	d0,(a1)	; $00F532
	swap	d0	; $00F534
loc_00F536:
	addq.w	#4,a2	; $00F536
	dbf	d4,loc_00F526	; $00F538
	addq.w	#4,a1	; $00F53C
	dbf	d3,loc_00F51E	; $00F53E
	rts	; $00F542
Render_Rings:
	movea.l	(RING_START_ADDR_ROM).w,a0	; $00F544
	move.l	(RING_END_ADDR_ROM).w,d2	; $00F548
	sub.l	a0,d2	; $00F54C
	beq.s	locret_00F5AA	; $00F54E
	movea.w	(RING_START_ADDR_RAM).w,a4	; $00F550
	lea	CMap_Ring(pc),a1	; $00F554
	move.w	$4(a3),d4	; $00F558
	move.w	#$F0,d5	; $00F55C
	move.w	(SCREEN_Y_WRAP_VALUE).w,d3	; $00F560
loc_00F564:
	tst.w	(a4)+	; $00F564
	bmi.s	loc_00F5A4	; $00F566
	move.w	$2(a0),d1	; $00F568
	sub.w	d4,d1	; $00F56C
	addq.w	#8,d1	; $00F56E
	and.w	d3,d1	; $00F570
	cmp.w	d5,d1	; $00F572
	bcc.s	loc_00F5A4	; $00F574
	addi.w	#$78,d1	; $00F576
	move.w	(a0),d0	; $00F57A
	sub.w	(a3),d0	; $00F57C
	addi.w	#$80,d0	; $00F57E
	move.b	-$1(a4),d6	; $00F582
	bne.s	loc_00F58C	; $00F586
	move.b	(RINGS_FRAME).w,d6	; $00F588
loc_00F58C:
	lsl.w	#3,d6	; $00F58C
	lea	$0(a1,d6.w),a2	; $00F58E
	add.w	(a2)+,d1	; $00F592
	move.w	d1,(a6)+	; $00F594
	move.w	(a2)+,d6	; $00F596
	move.b	d6,(a6)	; $00F598
	addq.w	#2,a6	; $00F59A
	move.w	(a2)+,(a6)+	; $00F59C
	add.w	(a2)+,d0	; $00F59E
	move.w	d0,(a6)+	; $00F5A0
	subq.w	#1,d7	; $00F5A2
loc_00F5A4:
	addq.w	#4,a0	; $00F5A4
	subq.w	#4,d2	; $00F5A6
	bne.s	loc_00F564	; $00F5A8
locret_00F5AA:
	rts	; $00F5AA
CMap_Ring:
	dc.b $FF,$F8,$00,$05,$26,$BC,$FF,$F8,$FF,$F8,$00,$05,$26,$C0,$FF,$F8	; $00F5AC data
	dc.b $FF,$F8,$00,$01,$26,$C4,$FF,$FC,$FF,$F8,$00,$05,$2E,$C0,$FF,$F8	; $00F5BC data
	dc.b $FF,$F8,$00,$05,$26,$C6,$FF,$F8,$FF,$F8,$00,$05,$3E,$C6,$FF,$F8	; $00F5CC data
	dc.b $FF,$F8,$00,$05,$2E,$C6,$FF,$F8,$FF,$F8,$00,$05,$36,$C6,$FF,$F8	; $00F5DC data
S2_SpecialCNZBumpers:
	moveq	#$0,d0	; $00F5EC
	move.b	(CNZ_BUMPER_ROUTINE).w,d0	; $00F5EE
	move.w	SpecialCNZBumpers_Index(pc,d0.w),d0	; $00F5F2
	jmp	SpecialCNZBumpers_Index(pc,d0.w)	; $00F5F6
SpecialCNZBumpers_Index:
	dc.w SpecialCNZBumpers_Init-SpecialCNZBumpers_Index	; $00F5FA
	dc.w SpecialCNZBumpers_Main-SpecialCNZBumpers_Index	; $00F5FC
SpecialCNZBumpers_Init:
	addq.b	#2,(CNZ_BUMPER_ROUTINE).w	; $00F5FE
	lea	(SpecialCNZBumpers_Act1).l,a1	; $00F602
	tst.b	(CURRENT_ACT).w	; $00F608
	beq.s	loc_00F614	; $00F60C
	lea	(SpecialCNZBumpers_Act2).l,a1	; $00F60E
loc_00F614:
	move.w	(CAMERA_X_POS).w,d4	; $00F614
	subq.w	#8,d4	; $00F618
	bhi.s	loc_00F624	; $00F61A
	moveq	#$1,d4	; $00F61C
	bra.s	loc_00F624	; $00F61E
loc_00F620:
	lea	$6(a1),a1	; $00F620
loc_00F624:
	cmp.w	$2(a1),d4	; $00F624
	bhi.s	loc_00F620	; $00F628
	move.l	a1,(CNZ_VISIBLE_BUMPERS_START).w	; $00F62A
	move.l	a1,(CNZ_VISIBLE_BUMPERS_START_P2).w	; $00F62E
	addi.w	#$150,d4	; $00F632
	bra.s	loc_00F63C	; $00F636
loc_00F638:
	lea	$6(a1),a1	; $00F638
loc_00F63C:
	cmp.w	$2(a1),d4	; $00F63C
	bhi.s	loc_00F638	; $00F640
	move.l	a1,(CNZ_VISIBLE_BUMPERS_END).w	; $00F642
	move.l	a1,(CNZ_VISIBLE_BUMPERS_END_P2).w	; $00F646
	move.b	#$1,(CNZ_BUMPER_UNK).w	; $00F64A
	rts	; $00F650
SpecialCNZBumpers_Main:
	movea.l	(CNZ_VISIBLE_BUMPERS_START).w,a1	; $00F652
	move.w	(CAMERA_X_POS).w,d4	; $00F656
	subq.w	#8,d4	; $00F65A
	bhi.s	loc_00F666	; $00F65C
	moveq	#$1,d4	; $00F65E
	bra.s	loc_00F666	; $00F660
loc_00F662:
	lea	$6(a1),a1	; $00F662
loc_00F666:
	cmp.w	$2(a1),d4	; $00F666
	bhi.s	loc_00F662	; $00F66A
	bra.s	loc_00F670	; $00F66C
loc_00F66E:
	subq.w	#6,a1	; $00F66E
loc_00F670:
	cmp.w	-$4(a1),d4	; $00F670
	bls.s	loc_00F66E	; $00F674
	move.l	a1,(CNZ_VISIBLE_BUMPERS_START).w	; $00F676
	movea.l	(CNZ_VISIBLE_BUMPERS_END).w,a2	; $00F67A
	addi.w	#$150,d4	; $00F67E
	bra.s	loc_00F688	; $00F682
loc_00F684:
	lea	$6(a2),a2	; $00F684
loc_00F688:
	cmp.w	$2(a2),d4	; $00F688
	bhi.s	loc_00F684	; $00F68C
	bra.s	loc_00F692	; $00F68E
loc_00F690:
	subq.w	#6,a2	; $00F690
loc_00F692:
	cmp.w	-$4(a2),d4	; $00F692
	bls.s	loc_00F690	; $00F696
	move.l	a2,(CNZ_VISIBLE_BUMPERS_END).w	; $00F698
	tst.w	($FFFFFFD8).w	; $00F69C
	bne.s	loc_00F6AC	; $00F6A0
	move.l	a1,(CNZ_VISIBLE_BUMPERS_START_P2).w	; $00F6A2
	move.l	a2,(CNZ_VISIBLE_BUMPERS_END_P2).w	; $00F6A6
	rts	; $00F6AA
loc_00F6AC:
	movea.l	(CNZ_VISIBLE_BUMPERS_START_P2).w,a1	; $00F6AC
	move.w	(CAMERA_X_POS_P2).w,d4	; $00F6B0
	subq.w	#8,d4	; $00F6B4
	bhi.s	loc_00F6C0	; $00F6B6
	moveq	#$1,d4	; $00F6B8
	bra.s	loc_00F6C0	; $00F6BA
loc_00F6BC:
	lea	$6(a1),a1	; $00F6BC
loc_00F6C0:
	cmp.w	$2(a1),d4	; $00F6C0
	bhi.s	loc_00F6BC	; $00F6C4
	bra.s	loc_00F6CA	; $00F6C6
loc_00F6C8:
	subq.w	#6,a1	; $00F6C8
loc_00F6CA:
	cmp.w	-$4(a1),d4	; $00F6CA
	bls.s	loc_00F6C8	; $00F6CE
	move.l	a1,(CNZ_VISIBLE_BUMPERS_START_P2).w	; $00F6D0
	movea.l	(CNZ_VISIBLE_BUMPERS_END_P2).w,a2	; $00F6D4
	addi.w	#$150,d4	; $00F6D8
	bra.s	loc_00F6E2	; $00F6DC
loc_00F6DE:
	lea	$6(a2),a2	; $00F6DE
loc_00F6E2:
	cmp.w	$2(a2),d4	; $00F6E2
	bhi.s	loc_00F6DE	; $00F6E6
	bra.s	loc_00F6EC	; $00F6E8
loc_00F6EA:
	subq.w	#6,a2	; $00F6EA
loc_00F6EC:
	cmp.w	-$4(a2),d4	; $00F6EC
	bls.s	loc_00F6EA	; $00F6F0
	move.l	a2,(CNZ_VISIBLE_BUMPERS_END_P2).w	; $00F6F2
	rts	; $00F6F6
Check_CNZ_Bumpers:
	movea.l	(CNZ_VISIBLE_BUMPERS_START).w,a1	; $00F6F8
	movea.l	(CNZ_VISIBLE_BUMPERS_END).w,a2	; $00F6FC
	cmpa.w	#$B000,a0	; $00F700
	beq.s	loc_00F70E	; $00F704
	movea.l	(CNZ_VISIBLE_BUMPERS_START_P2).w,a1	; $00F706
	movea.l	(CNZ_VISIBLE_BUMPERS_END_P2).w,a2	; $00F70A
loc_00F70E:
	cmpa.l	a1,a2	; $00F70E
	beq.w	locret_00F7A8	; $00F710
	move.w	$10(a0),d2	; $00F714
	move.w	$14(a0),d3	; $00F718
	subi.w	#$9,d2	; $00F71C
	moveq	#$0,d5	; $00F720
	move.b	$1E(a0),d5	; $00F722
	subq.b	#3,d5	; $00F726
	sub.w	d5,d3	; $00F728
	cmpi.b	#$4D,$22(a0)	; $00F72A
	bne.s	loc_00F738	; $00F730
	addi.w	#$C,d3	; $00F732
	moveq	#$A,d5	; $00F736
loc_00F738:
	move.w	#$12,d4	; $00F738
	add.w	d5,d5	; $00F73C
CNZ_Bumper_Loop:
	move.w	(a1),d0	; $00F73E
	andi.w	#$E,d0	; $00F740
	lea	byte_00F788(pc,d0.w),a3	; $00F744
	moveq	#$0,d1	; $00F748
	move.b	(a3)+,d1	; $00F74A
	move.w	$2(a1),d0	; $00F74C
	sub.w	d1,d0	; $00F750
	sub.w	d2,d0	; $00F752
	bcc.s	loc_00F760	; $00F754
	add.w	d1,d1	; $00F756
	add.w	d1,d0	; $00F758
	bcs.s	loc_00F766	; $00F75A
	bra.w	CNZ_Bumper_Next	; $00F75C
loc_00F760:
	cmp.w	d4,d0	; $00F760
	bhi.w	CNZ_Bumper_Next	; $00F762
loc_00F766:
	moveq	#$0,d1	; $00F766
	move.b	(a3)+,d1	; $00F768
	move.w	$4(a1),d0	; $00F76A
	sub.w	d1,d0	; $00F76E
	sub.w	d3,d0	; $00F770
	bcc.s	loc_00F780	; $00F772
	add.w	d1,d1	; $00F774
	add.w	d1,d0	; $00F776
	bcs.w	loc_00F794	; $00F778
	bra.w	CNZ_Bumper_Next	; $00F77C
loc_00F780:
	cmp.w	d5,d0	; $00F780
	bhi.w	CNZ_Bumper_Next	; $00F782
	bra.s	loc_00F794	; $00F786
byte_00F788:
	dc.b $20,$20,$20,$20,$40,$08,$40,$08,$08,$40,$08,$40	; $00F788 data
loc_00F794:
	move.w	(a1),d0	; $00F794
	move.w	off_00F7AA(pc,d0.w),d0	; $00F796
	jmp	off_00F7AA(pc,d0.w)	; $00F79A
CNZ_Bumper_Next:
	lea	$6(a1),a1	; $00F79E
	cmpa.l	a1,a2	; $00F7A2
	bne.w	CNZ_Bumper_Loop	; $00F7A4
locret_00F7A8:
	rts	; $00F7A8
off_00F7AA:
	dc.w loc_00F7B6-off_00F7AA	; $00F7AA
	dc.w loc_00F868-off_00F7AA	; $00F7AC
	dc.w loc_00F8CE-off_00F7AA	; $00F7AE
	dc.w loc_00F926-off_00F7AA	; $00F7B0
	dc.w loc_00F97C-off_00F7AA	; $00F7B2
	dc.w loc_00F9D4-off_00F7AA	; $00F7B4
loc_00F7B6:
	move.w	$4(a1),d0	; $00F7B6
	sub.w	$14(a0),d0	; $00F7BA
	neg.w	d0	; $00F7BE
	cmpi.w	#$20,d0	; $00F7C0
	blt.s	loc_00F7D0	; $00F7C4
	move.w	#$A00,$1A(a0)	; $00F7C6
	bra.w	loc_00FA2A	; $00F7CC
loc_00F7D0:
	move.w	$2(a1),d0	; $00F7D0
	sub.w	$10(a0),d0	; $00F7D4
	neg.w	d0	; $00F7D8
	cmpi.w	#$20,d0	; $00F7DA
	blt.s	loc_00F7EA	; $00F7DE
	move.w	#$A00,$18(a0)	; $00F7E0
	bra.w	loc_00FA2A	; $00F7E6
loc_00F7EA:
	move.w	$2(a1),d0	; $00F7EA
	sub.w	$10(a0),d0	; $00F7EE
	cmpi.w	#$20,d0	; $00F7F2
	blt.s	loc_00F7FC	; $00F7F6
	move.w	#$20,d0	; $00F7F8
loc_00F7FC:
	add.w	$4(a1),d0	; $00F7FC
	subq.w	#8,d0	; $00F800
	move.w	$14(a0),d1	; $00F802
	addi.w	#$E,d1	; $00F806
	sub.w	d1,d0	; $00F80A
	bcc.s	locret_00F818	; $00F80C
	move.w	#$20,d3	; $00F80E
	bsr.s	loc_00F81A	; $00F812
	bra.w	loc_00FA2A	; $00F814
locret_00F818:
	rts	; $00F818
loc_00F81A:
	move.w	$18(a0),d1	; $00F81A
	move.w	$1A(a0),d2	; $00F81E
	jsr	(loc_00226C).l	; $00F822
	move.b	d0,($FFFFFFDC).w	; $00F828
	sub.w	d3,d0	; $00F82C
	move.w	d0,d1	; $00F82E
	bpl.s	loc_00F834	; $00F830
	neg.w	d1	; $00F832
loc_00F834:
	neg.w	d0	; $00F834
	add.w	d3,d0	; $00F836
	move.b	d0,($FFFFFFDD).w	; $00F838
	move.b	d1,($FFFFFFDF).w	; $00F83C
	cmpi.b	#$38,d1	; $00F840
	bcs.s	loc_00F848	; $00F844
	move.w	d3,d0	; $00F846
loc_00F848:
	move.b	d0,($FFFFFFDE).w	; $00F848
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $00F84C
	muls.w	#$F600,d1	; $00F852
	asr.l	#8,d1	; $00F856
	move.w	d1,$18(a0)	; $00F858
	muls.w	#$F600,d0	; $00F85C
	asr.l	#8,d0	; $00F860
	move.w	d0,$1A(a0)	; $00F862
	rts	; $00F866
loc_00F868:
	move.w	$4(a1),d0	; $00F868
	sub.w	$14(a0),d0	; $00F86C
	neg.w	d0	; $00F870
	cmpi.w	#$20,d0	; $00F872
	blt.s	loc_00F882	; $00F876
	move.w	#$A00,$1A(a0)	; $00F878
	bra.w	loc_00FA2A	; $00F87E
loc_00F882:
	move.w	$2(a1),d0	; $00F882
	sub.w	$10(a0),d0	; $00F886
	cmpi.w	#$20,d0	; $00F88A
	blt.s	loc_00F89A	; $00F88E
	move.w	#$F600,$18(a0)	; $00F890
	bra.w	loc_00FA2A	; $00F896
loc_00F89A:
	move.w	$2(a1),d0	; $00F89A
	sub.w	$10(a0),d0	; $00F89E
	neg.w	d0	; $00F8A2
	cmpi.w	#$20,d0	; $00F8A4
	blt.s	loc_00F8AE	; $00F8A8
	move.w	#$20,d0	; $00F8AA
loc_00F8AE:
	add.w	$4(a1),d0	; $00F8AE
	subq.w	#8,d0	; $00F8B2
	move.w	$14(a0),d1	; $00F8B4
	addi.w	#$E,d1	; $00F8B8
	sub.w	d1,d0	; $00F8BC
	bcc.s	locret_00F8CC	; $00F8BE
	move.w	#$60,d3	; $00F8C0
	bsr.w	loc_00F81A	; $00F8C4
	bra.w	loc_00FA2A	; $00F8C8
locret_00F8CC:
	rts	; $00F8CC
loc_00F8CE:
	move.w	$4(a1),d0	; $00F8CE
	sub.w	$14(a0),d0	; $00F8D2
	neg.w	d0	; $00F8D6
	cmpi.w	#$8,d0	; $00F8D8
	blt.s	loc_00F8E8	; $00F8DC
	move.w	#$A00,$1A(a0)	; $00F8DE
	bra.w	loc_00FA2A	; $00F8E4
loc_00F8E8:
	move.w	$2(a1),d0	; $00F8E8
	sub.w	$10(a0),d0	; $00F8EC
	cmpi.w	#$40,d0	; $00F8F0
	blt.s	loc_00F900	; $00F8F4
	move.w	#$F600,$18(a0)	; $00F8F6
	bra.w	loc_00FA2A	; $00F8FC
loc_00F900:
	neg.w	d0	; $00F900
	cmpi.w	#$40,d0	; $00F902
	blt.s	loc_00F912	; $00F906
	move.w	#$A00,$18(a0)	; $00F908
	bra.w	loc_00FA2A	; $00F90E
loc_00F912:
	move.w	#$38,d3	; $00F912
	tst.w	d0	; $00F916
	bmi.s	loc_00F91E	; $00F918
	move.w	#$48,d3	; $00F91A
loc_00F91E:
	bsr.w	loc_00F81A	; $00F91E
	bra.w	loc_00FA2A	; $00F922
loc_00F926:
	move.w	$4(a1),d0	; $00F926
	sub.w	$14(a0),d0	; $00F92A
	cmpi.w	#$8,d0	; $00F92E
	blt.s	loc_00F93E	; $00F932
	move.w	#$F600,$1A(a0)	; $00F934
	bra.w	loc_00FA2A	; $00F93A
loc_00F93E:
	move.w	$2(a1),d0	; $00F93E
	sub.w	$10(a0),d0	; $00F942
	cmpi.w	#$40,d0	; $00F946
	blt.s	loc_00F956	; $00F94A
	move.w	#$F600,$18(a0)	; $00F94C
	bra.w	loc_00FA2A	; $00F952
loc_00F956:
	neg.w	d0	; $00F956
	cmpi.w	#$40,d0	; $00F958
	blt.s	loc_00F968	; $00F95C
	move.w	#$A00,$18(a0)	; $00F95E
	bra.w	loc_00FA2A	; $00F964
loc_00F968:
	move.w	#$C8,d3	; $00F968
	tst.w	d0	; $00F96C
	bmi.s	loc_00F974	; $00F96E
	move.w	#$B8,d3	; $00F970
loc_00F974:
	bsr.w	loc_00F81A	; $00F974
	bra.w	loc_00FA2A	; $00F978
loc_00F97C:
	move.w	$2(a1),d0	; $00F97C
	sub.w	$10(a0),d0	; $00F980
	neg.w	d0	; $00F984
	cmpi.w	#$8,d0	; $00F986
	blt.s	loc_00F996	; $00F98A
	move.w	#$A00,$18(a0)	; $00F98C
	bra.w	loc_00FA2A	; $00F992
loc_00F996:
	move.w	$4(a1),d0	; $00F996
	sub.w	$14(a0),d0	; $00F99A
	cmpi.w	#$40,d0	; $00F99E
	blt.s	loc_00F9AE	; $00F9A2
	move.w	#$F600,$1A(a0)	; $00F9A4
	bra.w	loc_00FA2A	; $00F9AA
loc_00F9AE:
	neg.w	d0	; $00F9AE
	cmpi.w	#$40,d0	; $00F9B0
	blt.s	loc_00F9C0	; $00F9B4
	move.w	#$A00,$18(a0)	; $00F9B6
	bra.w	loc_00FA2A	; $00F9BC
loc_00F9C0:
	move.w	#$8,d3	; $00F9C0
	tst.w	d0	; $00F9C4
	bmi.s	loc_00F9CC	; $00F9C6
	move.w	#$F8,d3	; $00F9C8
loc_00F9CC:
	bsr.w	loc_00F81A	; $00F9CC
	bra.w	loc_00FA2A	; $00F9D0
loc_00F9D4:
	move.w	$2(a1),d0	; $00F9D4
	sub.w	$10(a0),d0	; $00F9D8
	cmpi.w	#$8,d0	; $00F9DC
	blt.s	loc_00F9EC	; $00F9E0
	move.w	#$A00,$18(a0)	; $00F9E2
	bra.w	loc_00FA2A	; $00F9E8
loc_00F9EC:
	move.w	$4(a1),d0	; $00F9EC
	sub.w	$14(a0),d0	; $00F9F0
	cmpi.w	#$40,d0	; $00F9F4
	blt.s	loc_00FA04	; $00F9F8
	move.w	#$F600,$1A(a0)	; $00F9FA
	bra.w	loc_00FA2A	; $00FA00
loc_00FA04:
	neg.w	d0	; $00FA04
	cmpi.w	#$40,d0	; $00FA06
	blt.s	loc_00FA16	; $00FA0A
	move.w	#$A00,$18(a0)	; $00FA0C
	bra.w	loc_00FA2A	; $00FA12
loc_00FA16:
	move.w	#$78,d3	; $00FA16
	tst.w	d0	; $00FA1A
	bmi.s	loc_00FA22	; $00FA1C
	move.w	#$88,d3	; $00FA1E
loc_00FA22:
	bsr.w	loc_00F81A	; $00FA22
	bra.w	loc_00FA2A	; $00FA26
loc_00FA2A:
	bset	#$1,$2A(a0)	; $00FA2A
	bclr	#$4,$2A(a0)	; $00FA30
	bclr	#$5,$2A(a0)	; $00FA36
	clr.b	$40(a0)	; $00FA3C
	move.w	#$D9,d0	; $00FA40
	jmp	(loc_00160A).l	; $00FA44
SpecialCNZBumpers_Act1:
	dc.b $00,$0A,$04,$10,$05,$40,$00,$00,$05,$60,$05,$20,$00,$0A,$08,$10	; $00FA4A data
	dc.b $04,$00,$00,$08,$08,$F0,$04,$00,$00,$04,$0C,$40,$01,$E0,$00,$04	; $00FA5A data
	dc.b $0C,$C0,$01,$E0,$00,$04,$0D,$40,$01,$E0,$00,$04,$0D,$C0,$01,$E0	; $00FA6A data
	dc.b $00,$04,$0E,$40,$01,$E0,$00,$04,$0E,$40,$04,$60,$00,$04,$0E,$C0	; $00FA7A data
	dc.b $04,$60,$00,$04,$0F,$40,$04,$60,$00,$04,$0F,$C0,$04,$60,$00,$06	; $00FA8A data
	dc.b $11,$C0,$01,$20,$00,$04,$11,$C0,$01,$E0,$00,$06,$12,$40,$01,$20	; $00FA9A data
	dc.b $00,$04,$12,$40,$01,$E0,$00,$06,$12,$C0,$01,$20,$00,$06,$14,$40	; $00FAAA data
	dc.b $03,$20,$00,$04,$14,$40,$03,$E0,$00,$06,$14,$40,$04,$20,$00,$06	; $00FABA data
	dc.b $14,$C0,$03,$20,$00,$0A,$15,$90,$06,$40,$00,$06,$15,$C0,$04,$20	; $00FACA data
	dc.b $00,$08,$15,$F0,$06,$C0,$00,$0A,$16,$10,$06,$C0,$00,$06,$16,$40	; $00FADA data
	dc.b $04,$20,$00,$08,$16,$70,$06,$40,$00,$06,$19,$C0,$02,$20,$00,$00	; $00FAEA data
	dc.b $19,$E0,$03,$60,$00,$06,$1A,$40,$02,$20,$00,$02,$1A,$60,$03,$20	; $00FAFA data
	dc.b $00,$02,$1A,$A0,$06,$E0,$00,$04,$1A,$C0,$03,$60,$00,$06,$1A,$C0	; $00FB0A data
	dc.b $06,$20,$00,$04,$1A,$C0,$07,$60,$00,$04,$1B,$40,$03,$60,$00,$06	; $00FB1A data
	dc.b $1B,$40,$06,$20,$00,$04,$1B,$40,$07,$60,$00,$04,$1B,$C0,$03,$60	; $00FB2A data
	dc.b $00,$06,$1B,$C0,$06,$20,$00,$04,$1B,$C0,$07,$60,$00,$04,$1C,$40	; $00FB3A data
	dc.b $07,$60,$00,$04,$1C,$C0,$07,$60,$00,$00,$1C,$E0,$03,$60,$00,$00	; $00FB4A data
	dc.b $1D,$20,$03,$20,$00,$02,$1F,$60,$06,$20,$00,$00,$20,$60,$06,$20	; $00FB5A data
	dc.b $00,$00,$20,$A0,$04,$A0,$00,$02,$21,$E0,$01,$A0,$00,$02,$22,$60	; $00FB6A data
	dc.b $04,$E0,$00,$08,$22,$F0,$01,$C0,$00,$08,$23,$F0,$03,$C0,$00,$00	; $00FB7A data
	dc.b $FF,$FF,$00,$00	; $00FB8A data
SpecialCNZBumpers_Act2:
	dc.b $00,$00,$00,$00,$00,$00,$00,$02,$0D,$A0,$05,$A0,$00,$00,$0E,$E0	; $00FB8E data
	dc.b $05,$A0,$00,$02,$13,$20,$03,$20,$00,$00,$13,$60,$02,$A0,$00,$04	; $00FB9E data
	dc.b $15,$40,$01,$E0,$00,$06,$15,$40,$02,$20,$00,$04,$15,$C0,$01,$E0	; $00FBAE data
	dc.b $00,$06,$15,$C0,$02,$20,$00,$04,$16,$40,$01,$E0,$00,$06,$16,$40	; $00FBBE data
	dc.b $02,$20,$00,$06,$17,$40,$07,$20,$00,$04,$17,$40,$07,$E0,$00,$06	; $00FBCE data
	dc.b $17,$C0,$07,$20,$00,$04,$17,$C0,$07,$E0,$00,$0A,$18,$10,$02,$40	; $00FBDE data
	dc.b $00,$06,$18,$40,$07,$20,$00,$04,$18,$40,$07,$E0,$00,$06,$18,$C0	; $00FBEE data
	dc.b $07,$20,$00,$04,$18,$C0,$07,$E0,$00,$0A,$18,$90,$03,$C0,$00,$08	; $00FBFE data
	dc.b $19,$30,$02,$40,$00,$06,$19,$40,$07,$20,$00,$04,$19,$40,$07,$E0	; $00FC0E data
	dc.b $00,$06,$19,$C0,$07,$20,$00,$04,$19,$C0,$07,$E0,$00,$06,$1A,$40	; $00FC1E data
	dc.b $07,$20,$00,$04,$1A,$40,$07,$E0,$00,$06,$1A,$C0,$07,$20,$00,$04	; $00FC2E data
	dc.b $1A,$C0,$07,$E0,$00,$0A,$1C,$90,$02,$40,$00,$02,$1C,$A0,$03,$60	; $00FC3E data
	dc.b $00,$02,$1D,$20,$03,$E0,$00,$04,$1D,$C0,$01,$E0,$00,$06,$1D,$C0	; $00FC4E data
	dc.b $02,$20,$00,$04,$1E,$40,$01,$E0,$00,$06,$1E,$40,$02,$20,$00,$08	; $00FC5E data
	dc.b $1E,$70,$03,$80,$00,$04,$1E,$C0,$05,$E0,$00,$06,$1F,$80,$05,$90	; $00FC6E data
	dc.b $00,$02,$22,$20,$01,$A0,$00,$02,$22,$60,$01,$E0,$00,$02,$22,$A0	; $00FC7E data
	dc.b $02,$20,$00,$02,$22,$E0,$02,$60,$00,$02,$23,$A0,$04,$E0,$00,$00	; $00FC8E data
	dc.b $25,$20,$05,$20,$00,$08,$25,$30,$01,$C0,$00,$08,$25,$30,$02,$C0	; $00FC9E data
	dc.b $00,$08,$25,$30,$03,$40,$00,$08,$25,$30,$03,$C0,$00,$08,$25,$30	; $00FCAE data
	dc.b $04,$C0,$00,$00,$25,$A0,$03,$60,$00,$00,$25,$E0,$03,$20,$00,$00	; $00FCBE data
	dc.b $FF,$FF,$00,$00	; $00FCCE data
Player_AnglePos:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $00FCD2
	cmpi.b	#$C,$46(a0)	; $00FCD8
	beq.s	loc_00FCE6	; $00FCDE
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $00FCE0
loc_00FCE6:
	move.b	$46(a0),d5	; $00FCE6
	btst	#$3,$2A(a0)	; $00FCEA
	beq.s	loc_00FCFE	; $00FCF0
	moveq	#$0,d0	; $00FCF2
	move.b	d0,(PRIMARY_ANGLE).w	; $00FCF4
	move.b	d0,(SECONDARY_ANGLE).w	; $00FCF8
	rts	; $00FCFC
loc_00FCFE:
	moveq	#$3,d0	; $00FCFE
	move.b	d0,(PRIMARY_ANGLE).w	; $00FD00
	move.b	d0,(SECONDARY_ANGLE).w	; $00FD04
	move.b	$26(a0),d0	; $00FD08
	addi.b	#$20,d0	; $00FD0C
	bpl.s	loc_00FD20	; $00FD10
	move.b	$26(a0),d0	; $00FD12
	bpl.s	loc_00FD1A	; $00FD16
	subq.b	#1,d0	; $00FD18
loc_00FD1A:
	addi.b	#$20,d0	; $00FD1A
	bra.s	loc_00FD2C	; $00FD1E
loc_00FD20:
	move.b	$26(a0),d0	; $00FD20
	bpl.s	loc_00FD28	; $00FD24
	addq.b	#1,d0	; $00FD26
loc_00FD28:
	addi.b	#$1F,d0	; $00FD28
loc_00FD2C:
	andi.b	#$C0,d0	; $00FD2C
	cmpi.b	#$40,d0	; $00FD30
	beq.w	Player_WalkVertL	; $00FD34
	cmpi.b	#$80,d0	; $00FD38
	beq.w	Player_WalkCeiling	; $00FD3C
	cmpi.b	#$C0,d0	; $00FD40
	beq.w	Player_WalkVertR	; $00FD44
	move.w	$14(a0),d2	; $00FD48
	move.w	$10(a0),d3	; $00FD4C
	moveq	#$0,d0	; $00FD50
	move.b	$1E(a0),d0	; $00FD52
	ext.w	d0	; $00FD56
	add.w	d0,d2	; $00FD58
	move.b	$1F(a0),d0	; $00FD5A
	ext.w	d0	; $00FD5E
	add.w	d0,d3	; $00FD60
	lea	(PRIMARY_ANGLE).w,a4	; $00FD62
	movea.w	#$10,a3	; $00FD66
	move.w	#$0,d6	; $00FD6A
	bsr.w	FindFloor	; $00FD6E
	move.w	d1,-(a7)	; $00FD72
	move.w	$14(a0),d2	; $00FD74
	move.w	$10(a0),d3	; $00FD78
	moveq	#$0,d0	; $00FD7C
	move.b	$1E(a0),d0	; $00FD7E
	ext.w	d0	; $00FD82
	add.w	d0,d2	; $00FD84
	move.b	$1F(a0),d0	; $00FD86
	ext.w	d0	; $00FD8A
	neg.w	d0	; $00FD8C
	add.w	d0,d3	; $00FD8E
	lea	(SECONDARY_ANGLE).w,a4	; $00FD90
	movea.w	#$10,a3	; $00FD94
	move.w	#$0,d6	; $00FD98
	bsr.w	FindFloor	; $00FD9C
	move.w	(a7)+,d0	; $00FDA0
	bsr.w	Player_Angle	; $00FDA2
	tst.w	d1	; $00FDA6
	beq.s	locret_00FDB6	; $00FDA8
	bpl.s	loc_00FDB8	; $00FDAA
	cmpi.w	#$FFF2,d1	; $00FDAC
	blt.s	locret_00FDB6	; $00FDB0
	add.w	d1,$14(a0)	; $00FDB2
locret_00FDB6:
	rts	; $00FDB6
loc_00FDB8:
	tst.b	$3C(a0)	; $00FDB8
	bne.s	loc_00FDD6	; $00FDBC
	move.b	$18(a0),d0	; $00FDBE
	bpl.s	loc_00FDC6	; $00FDC2
	neg.b	d0	; $00FDC4
loc_00FDC6:
	addq.b	#4,d0	; $00FDC6
	cmpi.b	#$E,d0	; $00FDC8
	bcs.s	loc_00FDD2	; $00FDCC
	move.b	#$E,d0	; $00FDCE
loc_00FDD2:
	cmp.b	d0,d1	; $00FDD2
	bgt.s	loc_00FDDC	; $00FDD4
loc_00FDD6:
	add.w	d1,$14(a0)	; $00FDD6
	rts	; $00FDDA
loc_00FDDC:
	bset	#$1,$2A(a0)	; $00FDDC
	bclr	#$5,$2A(a0)	; $00FDE2
	move.b	#$1,$21(a0)	; $00FDE8
	rts	; $00FDEE
Player_Angle:
	move.w	d0,d3	; $00FDF0
	move.b	(SECONDARY_ANGLE).w,d2	; $00FDF2
	cmp.w	d0,d1	; $00FDF6
	ble.s	loc_00FE02	; $00FDF8
	move.b	(PRIMARY_ANGLE).w,d2	; $00FDFA
	move.w	d1,d3	; $00FDFE
	move.w	d0,d1	; $00FE00
loc_00FE02:
	btst	#$0,d2	; $00FE02
	bne.s	loc_00FE1E	; $00FE06
	move.b	d2,d0	; $00FE08
	sub.b	$26(a0),d0	; $00FE0A
	bpl.s	loc_00FE12	; $00FE0E
	neg.b	d0	; $00FE10
loc_00FE12:
	cmpi.b	#$20,d0	; $00FE12
	bcc.s	loc_00FE1E	; $00FE16
	move.b	d2,$26(a0)	; $00FE18
	rts	; $00FE1C
loc_00FE1E:
	move.b	$26(a0),d2	; $00FE1E
	addi.b	#$20,d2	; $00FE22
	andi.b	#$C0,d2	; $00FE26
	move.b	d2,$26(a0)	; $00FE2A
	rts	; $00FE2E
Player_WalkVertR:
	move.w	$14(a0),d2	; $00FE30
	move.w	$10(a0),d3	; $00FE34
	moveq	#$0,d0	; $00FE38
	move.b	$1F(a0),d0	; $00FE3A
	ext.w	d0	; $00FE3E
	neg.w	d0	; $00FE40
	add.w	d0,d2	; $00FE42
	move.b	$1E(a0),d0	; $00FE44
	ext.w	d0	; $00FE48
	add.w	d0,d3	; $00FE4A
	lea	(PRIMARY_ANGLE).w,a4	; $00FE4C
	movea.w	#$10,a3	; $00FE50
	move.w	#$0,d6	; $00FE54
	bsr.w	FindWall	; $00FE58
	move.w	d1,-(a7)	; $00FE5C
	move.w	$14(a0),d2	; $00FE5E
	move.w	$10(a0),d3	; $00FE62
	moveq	#$0,d0	; $00FE66
	move.b	$1F(a0),d0	; $00FE68
	ext.w	d0	; $00FE6C
	add.w	d0,d2	; $00FE6E
	move.b	$1E(a0),d0	; $00FE70
	ext.w	d0	; $00FE74
	add.w	d0,d3	; $00FE76
	lea	(SECONDARY_ANGLE).w,a4	; $00FE78
	movea.w	#$10,a3	; $00FE7C
	move.w	#$0,d6	; $00FE80
	bsr.w	FindWall	; $00FE84
	move.w	(a7)+,d0	; $00FE88
	bsr.w	Player_Angle	; $00FE8A
	tst.w	d1	; $00FE8E
	beq.s	locret_00FEA4	; $00FE90
	bpl.s	loc_00FEC6	; $00FE92
	cmpi.w	#$FFF2,d1	; $00FE94
	blt.s	loc_00FEB2	; $00FE98
	tst.b	$41(a0)	; $00FE9A
	bne.s	loc_00FEA6	; $00FE9E
	add.w	d1,$10(a0)	; $00FEA0
locret_00FEA4:
	rts	; $00FEA4
loc_00FEA6:
	subq.b	#1,$41(a0)	; $00FEA6
	move.b	#$C0,$26(a0)	; $00FEAA
	rts	; $00FEB0
loc_00FEB2:
	tst.w	(CURRENT_ZONE).w	; $00FEB2
	bne.s	locret_00FEA4	; $00FEB6
	move.b	#$C0,$26(a0)	; $00FEB8
	move.b	#$3,$41(a0)	; $00FEBE
	rts	; $00FEC4
loc_00FEC6:
	tst.b	$3C(a0)	; $00FEC6
	bne.s	loc_00FEE4	; $00FECA
	move.b	$1A(a0),d0	; $00FECC
	bpl.s	loc_00FED4	; $00FED0
	neg.b	d0	; $00FED2
loc_00FED4:
	addq.b	#4,d0	; $00FED4
	cmpi.b	#$E,d0	; $00FED6
	bcs.s	loc_00FEE0	; $00FEDA
	move.b	#$E,d0	; $00FEDC
loc_00FEE0:
	cmp.b	d0,d1	; $00FEE0
	bgt.s	loc_00FEEA	; $00FEE2
loc_00FEE4:
	add.w	d1,$10(a0)	; $00FEE4
	rts	; $00FEE8
loc_00FEEA:
	bset	#$1,$2A(a0)	; $00FEEA
	bclr	#$5,$2A(a0)	; $00FEF0
	move.b	#$1,$21(a0)	; $00FEF6
	rts	; $00FEFC
Player_WalkCeiling:
	move.w	$14(a0),d2	; $00FEFE
	move.w	$10(a0),d3	; $00FF02
	moveq	#$0,d0	; $00FF06
	move.b	$1E(a0),d0	; $00FF08
	ext.w	d0	; $00FF0C
	sub.w	d0,d2	; $00FF0E
	eori.w	#$F,d2	; $00FF10
	move.b	$1F(a0),d0	; $00FF14
	ext.w	d0	; $00FF18
	add.w	d0,d3	; $00FF1A
	lea	(PRIMARY_ANGLE).w,a4	; $00FF1C
	movea.w	#$FFF0,a3	; $00FF20
	move.w	#$800,d6	; $00FF24
	bsr.w	FindFloor	; $00FF28
	move.w	d1,-(a7)	; $00FF2C
	move.w	$14(a0),d2	; $00FF2E
	move.w	$10(a0),d3	; $00FF32
	moveq	#$0,d0	; $00FF36
	move.b	$1E(a0),d0	; $00FF38
	ext.w	d0	; $00FF3C
	sub.w	d0,d2	; $00FF3E
	eori.w	#$F,d2	; $00FF40
	move.b	$1F(a0),d0	; $00FF44
	ext.w	d0	; $00FF48
	sub.w	d0,d3	; $00FF4A
	lea	(SECONDARY_ANGLE).w,a4	; $00FF4C
	movea.w	#$FFF0,a3	; $00FF50
	move.w	#$800,d6	; $00FF54
	bsr.w	FindFloor	; $00FF58
	move.w	(a7)+,d0	; $00FF5C
	bsr.w	Player_Angle	; $00FF5E
	tst.w	d1	; $00FF62
	beq.s	locret_00FF72	; $00FF64
	bpl.s	loc_00FF74	; $00FF66
	cmpi.w	#$FFF2,d1	; $00FF68
	blt.s	locret_00FF72	; $00FF6C
	sub.w	d1,$14(a0)	; $00FF6E
locret_00FF72:
	rts	; $00FF72
loc_00FF74:
	tst.b	$3C(a0)	; $00FF74
	bne.s	loc_00FF92	; $00FF78
	move.b	$18(a0),d0	; $00FF7A
	bpl.s	loc_00FF82	; $00FF7E
	neg.b	d0	; $00FF80
loc_00FF82:
	addq.b	#4,d0	; $00FF82
	cmpi.b	#$E,d0	; $00FF84
	bcs.s	loc_00FF8E	; $00FF88
	move.b	#$E,d0	; $00FF8A
loc_00FF8E:
	cmp.b	d0,d1	; $00FF8E
	bgt.s	loc_00FF98	; $00FF90
loc_00FF92:
	sub.w	d1,$14(a0)	; $00FF92
	rts	; $00FF96
loc_00FF98:
	bset	#$1,$2A(a0)	; $00FF98
	bclr	#$5,$2A(a0)	; $00FF9E
	move.b	#$1,$21(a0)	; $00FFA4
	rts	; $00FFAA
Player_WalkVertL:
	move.w	$14(a0),d2	; $00FFAC
	move.w	$10(a0),d3	; $00FFB0
	moveq	#$0,d0	; $00FFB4
	move.b	$1F(a0),d0	; $00FFB6
	ext.w	d0	; $00FFBA
	sub.w	d0,d2	; $00FFBC
	move.b	$1E(a0),d0	; $00FFBE
	ext.w	d0	; $00FFC2
	sub.w	d0,d3	; $00FFC4
	eori.w	#$F,d3	; $00FFC6
	lea	(PRIMARY_ANGLE).w,a4	; $00FFCA
	movea.w	#$FFF0,a3	; $00FFCE
	move.w	#$400,d6	; $00FFD2
	bsr.w	FindWall	; $00FFD6
	move.w	d1,-(a7)	; $00FFDA
	move.w	$14(a0),d2	; $00FFDC
	move.w	$10(a0),d3	; $00FFE0
	moveq	#$0,d0	; $00FFE4
	move.b	$1F(a0),d0	; $00FFE6
	ext.w	d0	; $00FFEA
	add.w	d0,d2	; $00FFEC
	move.b	$1E(a0),d0	; $00FFEE
	ext.w	d0	; $00FFF2
	sub.w	d0,d3	; $00FFF4
	eori.w	#$F,d3	; $00FFF6
	lea	(SECONDARY_ANGLE).w,a4	; $00FFFA
	movea.w	#$FFF0,a3	; $00FFFE
	move.w	#$400,d6	; $010002
	bsr.w	FindWall	; $010006
	move.w	(a7)+,d0	; $01000A
	bsr.w	Player_Angle	; $01000C
	tst.w	d1	; $010010
	beq.s	locret_010020	; $010012
	bpl.s	loc_010022	; $010014
	cmpi.w	#$FFF2,d1	; $010016
	blt.s	locret_010020	; $01001A
	sub.w	d1,$10(a0)	; $01001C
locret_010020:
	rts	; $010020
loc_010022:
	tst.b	$3C(a0)	; $010022
	bne.s	loc_010040	; $010026
	move.b	$1A(a0),d0	; $010028
	bpl.s	loc_010030	; $01002C
	neg.b	d0	; $01002E
loc_010030:
	addq.b	#4,d0	; $010030
	cmpi.b	#$E,d0	; $010032
	bcs.s	loc_01003C	; $010036
	move.b	#$E,d0	; $010038
loc_01003C:
	cmp.b	d0,d1	; $01003C
	bgt.s	loc_010046	; $01003E
loc_010040:
	sub.w	d1,$10(a0)	; $010040
	rts	; $010044
loc_010046:
	bset	#$1,$2A(a0)	; $010046
	bclr	#$5,$2A(a0)	; $01004C
	move.b	#$1,$21(a0)	; $010052
	rts	; $010058
GetFloorPosition_BG:
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $01005A
	move.w	d2,d0	; $01005E
	lsr.w	#5,d0	; $010060
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d0	; $010062
	move.w	$A(a1,d0.w),d0	; $010066
	move.w	d3,d1	; $01006A
	lsr.w	#3,d1	; $01006C
	move.w	d1,d4	; $01006E
	lsr.w	#4,d1	; $010070
	add.w	d1,d0	; $010072
	moveq	#-$1,d1	; $010074
	clr.w	d1	; $010076
	movea.w	d0,a1	; $010078
	move.b	(a1),d1	; $01007A
	add.w	d1,d1	; $01007C
	move.w	ChunkAddrArray(pc,d1.w),d1	; $01007E
	move.w	d2,d0	; $010082
	andi.w	#$70,d0	; $010084
	add.w	d0,d1	; $010088
	andi.w	#$E,d4	; $01008A
	add.w	d4,d1	; $01008E
	movea.l	d1,a1	; $010090
	rts	; $010092
GetFloorPosition_FG:
	lea	(LEVEL_LAYOUT_HEADER).w,a1	; $010094
	move.w	d2,d0	; $010098
	lsr.w	#5,d0	; $01009A
	and.w	(LAYOUT_ROW_INDEX_MASK).w,d0	; $01009C
	move.w	$8(a1,d0.w),d0	; $0100A0
	move.w	d3,d1	; $0100A4
	lsr.w	#3,d1	; $0100A6
	move.w	d1,d4	; $0100A8
	lsr.w	#4,d1	; $0100AA
	add.w	d1,d0	; $0100AC
	moveq	#-$1,d1	; $0100AE
	clr.w	d1	; $0100B0
	movea.w	d0,a1	; $0100B2
	move.b	(a1),d1	; $0100B4
	add.w	d1,d1	; $0100B6
	move.w	ChunkAddrArray(pc,d1.w),d1	; $0100B8
	move.w	d2,d0	; $0100BC
	andi.w	#$70,d0	; $0100BE
	add.w	d0,d1	; $0100C2
	andi.w	#$E,d4	; $0100C4
	add.w	d4,d1	; $0100C8
	movea.l	d1,a1	; $0100CA
	rts	; $0100CC
ChunkAddrArray:
	dc.b $00,$00,$00,$80,$01,$00,$01,$80,$02,$00,$02,$80,$03,$00,$03,$80	; $0100CE data
	dc.b $04,$00,$04,$80,$05,$00,$05,$80,$06,$00,$06,$80,$07,$00,$07,$80	; $0100DE data
	dc.b $08,$00,$08,$80,$09,$00,$09,$80,$0A,$00,$0A,$80,$0B,$00,$0B,$80	; $0100EE data
	dc.b $0C,$00,$0C,$80,$0D,$00,$0D,$80,$0E,$00,$0E,$80,$0F,$00,$0F,$80	; $0100FE data
	dc.b $10,$00,$10,$80,$11,$00,$11,$80,$12,$00,$12,$80,$13,$00,$13,$80	; $01010E data
	dc.b $14,$00,$14,$80,$15,$00,$15,$80,$16,$00,$16,$80,$17,$00,$17,$80	; $01011E data
	dc.b $18,$00,$18,$80,$19,$00,$19,$80,$1A,$00,$1A,$80,$1B,$00,$1B,$80	; $01012E data
	dc.b $1C,$00,$1C,$80,$1D,$00,$1D,$80,$1E,$00,$1E,$80,$1F,$00,$1F,$80	; $01013E data
	dc.b $20,$00,$20,$80,$21,$00,$21,$80,$22,$00,$22,$80,$23,$00,$23,$80	; $01014E data
	dc.b $24,$00,$24,$80,$25,$00,$25,$80,$26,$00,$26,$80,$27,$00,$27,$80	; $01015E data
	dc.b $28,$00,$28,$80,$29,$00,$29,$80,$2A,$00,$2A,$80,$2B,$00,$2B,$80	; $01016E data
	dc.b $2C,$00,$2C,$80,$2D,$00,$2D,$80,$2E,$00,$2E,$80,$2F,$00,$2F,$80	; $01017E data
	dc.b $30,$00,$30,$80,$31,$00,$31,$80,$32,$00,$32,$80,$33,$00,$33,$80	; $01018E data
	dc.b $34,$00,$34,$80,$35,$00,$35,$80,$36,$00,$36,$80,$37,$00,$37,$80	; $01019E data
	dc.b $38,$00,$38,$80,$39,$00,$39,$80,$3A,$00,$3A,$80,$3B,$00,$3B,$80	; $0101AE data
	dc.b $3C,$00,$3C,$80,$3D,$00,$3D,$80,$3E,$00,$3E,$80,$3F,$00,$3F,$80	; $0101BE data
	dc.b $40,$00,$40,$80,$41,$00,$41,$80,$42,$00,$42,$80,$43,$00,$43,$80	; $0101CE data
	dc.b $44,$00,$44,$80,$45,$00,$45,$80,$46,$00,$46,$80,$47,$00,$47,$80	; $0101DE data
	dc.b $48,$00,$48,$80,$49,$00,$49,$80,$4A,$00,$4A,$80,$4B,$00,$4B,$80	; $0101EE data
	dc.b $4C,$00,$4C,$80,$4D,$00,$4D,$80,$4E,$00,$4E,$80,$4F,$00,$4F,$80	; $0101FE data
	dc.b $50,$00,$50,$80,$51,$00,$51,$80,$52,$00,$52,$80,$53,$00,$53,$80	; $01020E data
	dc.b $54,$00,$54,$80,$55,$00,$55,$80,$56,$00,$56,$80,$57,$00,$57,$80	; $01021E data
	dc.b $58,$00,$58,$80,$59,$00,$59,$80,$5A,$00,$5A,$80,$5B,$00,$5B,$80	; $01022E data
	dc.b $5C,$00,$5C,$80,$5D,$00,$5D,$80,$5E,$00,$5E,$80,$5F,$00,$5F,$80	; $01023E data
	dc.b $60,$00,$60,$80,$61,$00,$61,$80,$62,$00,$62,$80,$63,$00,$63,$80	; $01024E data
	dc.b $64,$00,$64,$80,$65,$00,$65,$80,$66,$00,$66,$80,$67,$00,$67,$80	; $01025E data
	dc.b $68,$00,$68,$80,$69,$00,$69,$80,$6A,$00,$6A,$80,$6B,$00,$6B,$80	; $01026E data
	dc.b $6C,$00,$6C,$80,$6D,$00,$6D,$80,$6E,$00,$6E,$80,$6F,$00,$6F,$80	; $01027E data
	dc.b $70,$00,$70,$80,$71,$00,$71,$80,$72,$00,$72,$80,$73,$00,$73,$80	; $01028E data
	dc.b $74,$00,$74,$80,$75,$00,$75,$80,$76,$00,$76,$80,$77,$00,$77,$80	; $01029E data
	dc.b $78,$00,$78,$80,$79,$00,$79,$80,$7A,$00,$7A,$80,$7B,$00,$7B,$80	; $0102AE data
	dc.b $7C,$00,$7C,$80,$7D,$00,$7D,$80,$7E,$00,$7E,$80,$7F,$00,$7F,$80	; $0102BE data
FindFloor:
	lea	(GetFloorPosition_FG).l,a5	; $0102CE
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $0102D4
	beq.s	sub_010308	; $0102D8
	bsr.s	sub_010308	; $0102DA
	move.b	(a4),$1(a4)	; $0102DC
	move.w	d1,-(a7)	; $0102E0
	sub.w	(CAMERA_X_DIFF).w,d3	; $0102E2
	sub.w	(CAMERA_Y_DIFF).w,d2	; $0102E6
	lea	(GetFloorPosition_BG).l,a5	; $0102EA
	bsr.s	sub_010308	; $0102F0
	add.w	(CAMERA_X_DIFF).w,d3	; $0102F2
	add.w	(CAMERA_Y_DIFF).w,d2	; $0102F6
	move.w	(a7)+,d0	; $0102FA
	cmp.w	d0,d1	; $0102FC
	ble.s	locret_010306	; $0102FE
	move.b	$1(a4),(a4)	; $010300
	move.w	d0,d1	; $010304
locret_010306:
	rts	; $010306
sub_010308:
	jsr	(a5)	; $010308
	move.w	(a1),d0	; $01030A
	move.w	d0,d4	; $01030C
	andi.w	#$3FF,d0	; $01030E
	beq.s	loc_010318	; $010312
	btst	d5,d4	; $010314
	bne.s	loc_010326	; $010316
loc_010318:
	add.w	a3,d2	; $010318
	bsr.w	sub_0103AC	; $01031A
	sub.w	a3,d2	; $01031E
	addi.w	#$10,d1	; $010320
	rts	; $010324
loc_010326:
	movea.l	(COLLISION_ADDR).w,a2	; $010326
	add.w	d0,d0	; $01032A
	move.w	$0(a2,d0.w),d0	; $01032C
	beq.s	loc_010318	; $010330
	lea	($1834A0).l,a2	; $010332
	move.b	$0(a2,d0.w),(a4)	; $010338
	lsl.w	#4,d0	; $01033C
	move.w	d3,d1	; $01033E
	btst	#$A,d4	; $010340
	beq.s	loc_01034A	; $010344
	not.w	d1	; $010346
	neg.b	(a4)	; $010348
loc_01034A:
	btst	#$B,d4	; $01034A
	beq.s	loc_01035A	; $01034E
	addi.b	#$40,(a4)	; $010350
	neg.b	(a4)	; $010354
	subi.b	#$40,(a4)	; $010356
loc_01035A:
	andi.w	#$F,d1	; $01035A
	add.w	d0,d1	; $01035E
	lea	($1836A0).l,a2	; $010360
	move.b	$0(a2,d1.w),d0	; $010366
	ext.w	d0	; $01036A
	eor.w	d6,d4	; $01036C
	btst	#$B,d4	; $01036E
	beq.s	loc_010376	; $010372
	neg.w	d0	; $010374
loc_010376:
	tst.w	d0	; $010376
	beq.s	loc_010318	; $010378
	bmi.s	loc_010392	; $01037A
	cmpi.b	#$10,d0	; $01037C
	beq.s	loc_01039E	; $010380
	move.w	d2,d1	; $010382
	andi.w	#$F,d1	; $010384
	add.w	d1,d0	; $010388
	move.w	#$F,d1	; $01038A
	sub.w	d0,d1	; $01038E
	rts	; $010390
loc_010392:
	move.w	d2,d1	; $010392
	andi.w	#$F,d1	; $010394
	add.w	d1,d0	; $010398
	bpl.w	loc_010318	; $01039A
loc_01039E:
	sub.w	a3,d2	; $01039E
	bsr.w	sub_0103AC	; $0103A0
	add.w	a3,d2	; $0103A4
	subi.w	#$10,d1	; $0103A6
	rts	; $0103AA
sub_0103AC:
	jsr	(a5)	; $0103AC
	move.w	(a1),d0	; $0103AE
	move.w	d0,d4	; $0103B0
	andi.w	#$3FF,d0	; $0103B2
	beq.s	loc_0103BC	; $0103B6
	btst	d5,d4	; $0103B8
	bne.s	loc_0103CA	; $0103BA
loc_0103BC:
	move.w	#$F,d1	; $0103BC
	move.w	d2,d0	; $0103C0
	andi.w	#$F,d0	; $0103C2
	sub.w	d0,d1	; $0103C6
	rts	; $0103C8
loc_0103CA:
	movea.l	(COLLISION_ADDR).w,a2	; $0103CA
	add.w	d0,d0	; $0103CE
	move.w	$0(a2,d0.w),d0	; $0103D0
	beq.s	loc_0103BC	; $0103D4
	lea	($1834A0).l,a2	; $0103D6
	move.b	$0(a2,d0.w),(a4)	; $0103DC
	lsl.w	#4,d0	; $0103E0
	move.w	d3,d1	; $0103E2
	btst	#$A,d4	; $0103E4
	beq.s	loc_0103EE	; $0103E8
	not.w	d1	; $0103EA
	neg.b	(a4)	; $0103EC
loc_0103EE:
	btst	#$B,d4	; $0103EE
	beq.s	loc_0103FE	; $0103F2
	addi.b	#$40,(a4)	; $0103F4
	neg.b	(a4)	; $0103F8
	subi.b	#$40,(a4)	; $0103FA
loc_0103FE:
	andi.w	#$F,d1	; $0103FE
	add.w	d0,d1	; $010402
	lea	($1836A0).l,a2	; $010404
	move.b	$0(a2,d1.w),d0	; $01040A
	ext.w	d0	; $01040E
	eor.w	d6,d4	; $010410
	btst	#$B,d4	; $010412
	beq.s	loc_01041A	; $010416
	neg.w	d0	; $010418
loc_01041A:
	tst.w	d0	; $01041A
	beq.s	loc_0103BC	; $01041C
	bmi.s	loc_010430	; $01041E
	move.w	d2,d1	; $010420
	andi.w	#$F,d1	; $010422
	add.w	d1,d0	; $010426
	move.w	#$F,d1	; $010428
	sub.w	d0,d1	; $01042C
	rts	; $01042E
loc_010430:
	move.w	d2,d1	; $010430
	andi.w	#$F,d1	; $010432
	add.w	d1,d0	; $010436
	bpl.w	loc_0103BC	; $010438
	not.w	d1	; $01043C
	rts	; $01043E
loc_010440:
	lea	(GetFloorPosition_FG).l,a5	; $010440
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $010446
	beq.s	sub_01047A	; $01044A
	bsr.s	sub_01047A	; $01044C
	move.b	(a4),$1(a4)	; $01044E
	move.w	d1,-(a7)	; $010452
	sub.w	(CAMERA_X_DIFF).w,d3	; $010454
	sub.w	(CAMERA_Y_DIFF).w,d2	; $010458
	lea	(GetFloorPosition_BG).l,a5	; $01045C
	bsr.s	sub_01047A	; $010462
	add.w	(CAMERA_X_DIFF).w,d3	; $010464
	add.w	(CAMERA_Y_DIFF).w,d2	; $010468
	move.w	(a7)+,d0	; $01046C
	cmp.w	d0,d1	; $01046E
	ble.s	locret_010478	; $010470
	move.b	$1(a4),(a4)	; $010472
	move.w	d0,d1	; $010476
locret_010478:
	rts	; $010478
sub_01047A:
	jsr	(a5)	; $01047A
	move.w	(a1),d0	; $01047C
	move.w	d0,d4	; $01047E
	andi.w	#$3FF,d0	; $010480
	beq.s	loc_01048A	; $010484
	btst	d5,d4	; $010486
	bne.s	loc_010490	; $010488
loc_01048A:
	move.w	#$10,d1	; $01048A
	rts	; $01048E
loc_010490:
	movea.l	(COLLISION_ADDR).w,a2	; $010490
	add.w	d0,d0	; $010494
	move.w	$0(a2,d0.w),d0	; $010496
	beq.s	loc_01048A	; $01049A
	lea	($1834A0).l,a2	; $01049C
	move.b	$0(a2,d0.w),(a4)	; $0104A2
	lsl.w	#4,d0	; $0104A6
	move.w	d3,d1	; $0104A8
	btst	#$A,d4	; $0104AA
	beq.s	loc_0104B4	; $0104AE
	not.w	d1	; $0104B0
	neg.b	(a4)	; $0104B2
loc_0104B4:
	btst	#$B,d4	; $0104B4
	beq.s	loc_0104C4	; $0104B8
	addi.b	#$40,(a4)	; $0104BA
	neg.b	(a4)	; $0104BE
	subi.b	#$40,(a4)	; $0104C0
loc_0104C4:
	andi.w	#$F,d1	; $0104C4
	add.w	d0,d1	; $0104C8
	lea	($1836A0).l,a2	; $0104CA
	move.b	$0(a2,d1.w),d0	; $0104D0
	ext.w	d0	; $0104D4
	eor.w	d6,d4	; $0104D6
	btst	#$B,d4	; $0104D8
	beq.s	loc_0104E0	; $0104DC
	neg.w	d0	; $0104DE
loc_0104E0:
	tst.w	d0	; $0104E0
	beq.s	loc_01048A	; $0104E2
	bmi.s	loc_0104FC	; $0104E4
	cmpi.b	#$10,d0	; $0104E6
	beq.s	loc_010508	; $0104EA
	move.w	d2,d1	; $0104EC
	andi.w	#$F,d1	; $0104EE
	add.w	d1,d0	; $0104F2
	move.w	#$F,d1	; $0104F4
	sub.w	d0,d1	; $0104F8
	rts	; $0104FA
loc_0104FC:
	move.w	d2,d1	; $0104FC
	andi.w	#$F,d1	; $0104FE
	add.w	d1,d0	; $010502
	bpl.w	loc_01048A	; $010504
loc_010508:
	sub.w	a3,d2	; $010508
	bsr.w	sub_0103AC	; $01050A
	add.w	a3,d2	; $01050E
	subi.w	#$10,d1	; $010510
	rts	; $010514
FindWall:
	lea	(GetFloorPosition_FG).l,a5	; $010516
	tst.b	(BACKGROUND_COLLISION_FLAG).w	; $01051C
	beq.s	sub_010574	; $010520
	bsr.s	sub_010574	; $010522
	move.b	(a4),$1(a4)	; $010524
	move.w	d1,-(a7)	; $010528
	move.w	a3,d0	; $01052A
	bpl.s	loc_01053C	; $01052C
	eori.w	#$F,d3	; $01052E
	sub.w	(CAMERA_X_DIFF).w,d3	; $010532
	eori.w	#$F,d3	; $010536
	bra.s	loc_010540	; $01053A
loc_01053C:
	sub.w	(CAMERA_X_DIFF).w,d3	; $01053C
loc_010540:
	sub.w	(CAMERA_Y_DIFF).w,d2	; $010540
	lea	(GetFloorPosition_BG).l,a5	; $010544
	bsr.s	sub_010574	; $01054A
	move.w	a3,d0	; $01054C
	bpl.s	loc_01055E	; $01054E
	eori.w	#$F,d3	; $010550
	add.w	(CAMERA_X_DIFF).w,d3	; $010554
	eori.w	#$F,d3	; $010558
	bra.s	loc_010562	; $01055C
loc_01055E:
	add.w	(CAMERA_X_DIFF).w,d3	; $01055E
loc_010562:
	add.w	(CAMERA_Y_DIFF).w,d2	; $010562
	move.w	(a7)+,d0	; $010566
	cmp.w	d0,d1	; $010568
	ble.s	locret_010572	; $01056A
	move.b	$1(a4),(a4)	; $01056C
	move.w	d0,d1	; $010570
locret_010572:
	rts	; $010572
sub_010574:
	jsr	(a5)	; $010574
	move.w	(a1),d0	; $010576
	move.w	d0,d4	; $010578
	andi.w	#$3FF,d0	; $01057A
	beq.s	loc_010584	; $01057E
	btst	d5,d4	; $010580
	bne.s	loc_010592	; $010582
loc_010584:
	add.w	a3,d3	; $010584
	bsr.w	sub_010618	; $010586
	sub.w	a3,d3	; $01058A
	addi.w	#$10,d1	; $01058C
	rts	; $010590
loc_010592:
	movea.l	(COLLISION_ADDR).w,a2	; $010592
	add.w	d0,d0	; $010596
	move.w	$0(a2,d0.w),d0	; $010598
	beq.s	loc_010584	; $01059C
	lea	($1834A0).l,a2	; $01059E
	move.b	$0(a2,d0.w),(a4)	; $0105A4
	lsl.w	#4,d0	; $0105A8
	move.w	d2,d1	; $0105AA
	btst	#$B,d4	; $0105AC
	beq.s	loc_0105BE	; $0105B0
	not.w	d1	; $0105B2
	addi.b	#$40,(a4)	; $0105B4
	neg.b	(a4)	; $0105B8
	subi.b	#$40,(a4)	; $0105BA
loc_0105BE:
	btst	#$A,d4	; $0105BE
	beq.s	loc_0105C6	; $0105C2
	neg.b	(a4)	; $0105C4
loc_0105C6:
	andi.w	#$F,d1	; $0105C6
	add.w	d0,d1	; $0105CA
	lea	($1856A0).l,a2	; $0105CC
	move.b	$0(a2,d1.w),d0	; $0105D2
	ext.w	d0	; $0105D6
	eor.w	d6,d4	; $0105D8
	btst	#$A,d4	; $0105DA
	beq.s	loc_0105E2	; $0105DE
	neg.w	d0	; $0105E0
loc_0105E2:
	tst.w	d0	; $0105E2
	beq.s	loc_010584	; $0105E4
	bmi.s	loc_0105FE	; $0105E6
	cmpi.b	#$10,d0	; $0105E8
	beq.s	loc_01060A	; $0105EC
	move.w	d3,d1	; $0105EE
	andi.w	#$F,d1	; $0105F0
	add.w	d1,d0	; $0105F4
	move.w	#$F,d1	; $0105F6
	sub.w	d0,d1	; $0105FA
	rts	; $0105FC
loc_0105FE:
	move.w	d3,d1	; $0105FE
	andi.w	#$F,d1	; $010600
	add.w	d1,d0	; $010604
	bpl.w	loc_010584	; $010606
loc_01060A:
	sub.w	a3,d3	; $01060A
	bsr.w	sub_010618	; $01060C
	add.w	a3,d3	; $010610
	subi.w	#$10,d1	; $010612
	rts	; $010616
sub_010618:
	jsr	(a5)	; $010618
	move.w	(a1),d0	; $01061A
	move.w	d0,d4	; $01061C
	andi.w	#$3FF,d0	; $01061E
	beq.s	loc_010628	; $010622
	btst	d5,d4	; $010624
	bne.s	loc_010636	; $010626
loc_010628:
	move.w	#$F,d1	; $010628
	move.w	d3,d0	; $01062C
	andi.w	#$F,d0	; $01062E
	sub.w	d0,d1	; $010632
	rts	; $010634
loc_010636:
	movea.l	(COLLISION_ADDR).w,a2	; $010636
	add.w	d0,d0	; $01063A
	move.w	$0(a2,d0.w),d0	; $01063C
	beq.s	loc_010628	; $010640
	lea	($1834A0).l,a2	; $010642
	move.b	$0(a2,d0.w),(a4)	; $010648
	lsl.w	#4,d0	; $01064C
	move.w	d2,d1	; $01064E
	btst	#$B,d4	; $010650
	beq.s	loc_010662	; $010654
	not.w	d1	; $010656
	addi.b	#$40,(a4)	; $010658
	neg.b	(a4)	; $01065C
	subi.b	#$40,(a4)	; $01065E
loc_010662:
	btst	#$A,d4	; $010662
	beq.s	loc_01066A	; $010666
	neg.b	(a4)	; $010668
loc_01066A:
	andi.w	#$F,d1	; $01066A
	add.w	d0,d1	; $01066E
	lea	($1856A0).l,a2	; $010670
	move.b	$0(a2,d1.w),d0	; $010676
	ext.w	d0	; $01067A
	eor.w	d6,d4	; $01067C
	btst	#$A,d4	; $01067E
	beq.s	loc_010686	; $010682
	neg.w	d0	; $010684
loc_010686:
	tst.w	d0	; $010686
	beq.s	loc_010628	; $010688
	bmi.s	loc_01069C	; $01068A
	move.w	d3,d1	; $01068C
	andi.w	#$F,d1	; $01068E
	add.w	d1,d0	; $010692
	move.w	#$F,d1	; $010694
	sub.w	d0,d1	; $010698
	rts	; $01069A
loc_01069C:
	move.w	d3,d1	; $01069C
	andi.w	#$F,d1	; $01069E
	add.w	d1,d0	; $0106A2
	bpl.w	loc_010628	; $0106A4
	not.w	d1	; $0106A8
	rts	; $0106AA
ConvertCollisionArray:
	rts	; $0106AC
sub_0106AE:
	tst.w	($FFFFFFD8).w	; $0106AE
	bne.w	sub_01073E	; $0106B2
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0106B6
	cmpi.b	#$C,$46(a0)	; $0106BC
	beq.s	loc_0106CA	; $0106C2
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0106C4
loc_0106CA:
	move.b	$47(a0),d5	; $0106CA
	move.l	$10(a0),d3	; $0106CE
	move.l	$14(a0),d2	; $0106D2
	move.w	$18(a0),d1	; $0106D6
	ext.l	d1	; $0106DA
	asl.l	#8,d1	; $0106DC
	add.l	d1,d3	; $0106DE
	move.w	$1A(a0),d1	; $0106E0
	ext.l	d1	; $0106E4
	asl.l	#8,d1	; $0106E6
	add.l	d1,d2	; $0106E8
	swap	d2	; $0106EA
	swap	d3	; $0106EC
	move.b	d0,(PRIMARY_ANGLE).w	; $0106EE
	move.b	d0,(SECONDARY_ANGLE).w	; $0106F2
	move.b	d0,d1	; $0106F6
	addi.b	#$20,d0	; $0106F8
	bpl.s	loc_01070A	; $0106FC
	move.b	d1,d0	; $0106FE
	bpl.s	loc_010704	; $010700
	subq.b	#1,d0	; $010702
loc_010704:
	addi.b	#$20,d0	; $010704
	bra.s	loc_010714	; $010708
loc_01070A:
	move.b	d1,d0	; $01070A
	bpl.s	loc_010710	; $01070C
	addq.b	#1,d0	; $01070E
loc_010710:
	addi.b	#$1F,d0	; $010710
loc_010714:
	andi.b	#$C0,d0	; $010714
	beq.w	CheckFloorDist_Part2	; $010718
	cmpi.b	#$80,d0	; $01071C
	beq.w	CheckCeilingDist_Part2	; $010720
	tst.w	($FFFFFFD8).w	; $010724
	bne.s	loc_010732	; $010728
	andi.b	#$38,d1	; $01072A
	bne.s	loc_010732	; $01072E
	addq.w	#8,d2	; $010730
loc_010732:
	cmpi.b	#$40,d0	; $010732
	beq.w	loc_010DB2	; $010736
	bra.w	loc_010B12	; $01073A
sub_01073E:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $01073E
	cmpi.b	#$C,$46(a0)	; $010744
	beq.s	loc_010752	; $01074A
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $01074C
loc_010752:
	move.b	$47(a0),d5	; $010752
	move.l	$10(a0),d3	; $010756
	move.l	$14(a0),d2	; $01075A
	move.w	$18(a0),d1	; $01075E
	ext.l	d1	; $010762
	asl.l	#8,d1	; $010764
	add.l	d1,d3	; $010766
	move.w	$1A(a0),d1	; $010768
	ext.l	d1	; $01076C
	asl.l	#8,d1	; $01076E
	add.l	d1,d2	; $010770
	swap	d2	; $010772
	swap	d3	; $010774
	move.b	d0,(PRIMARY_ANGLE).w	; $010776
	move.b	d0,(SECONDARY_ANGLE).w	; $01077A
	move.b	d0,d1	; $01077E
	addi.b	#$20,d0	; $010780
	bpl.s	loc_010792	; $010784
	move.b	d1,d0	; $010786
	bpl.s	loc_01078C	; $010788
	subq.b	#1,d0	; $01078A
loc_01078C:
	addi.b	#$20,d0	; $01078C
	bra.s	loc_01079C	; $010790
loc_010792:
	move.b	d1,d0	; $010792
	bpl.s	loc_010798	; $010794
	addq.b	#1,d0	; $010796
loc_010798:
	addi.b	#$1F,d0	; $010798
loc_01079C:
	andi.b	#$C0,d0	; $01079C
	beq.w	sub_0108B2	; $0107A0
	cmpi.b	#$80,d0	; $0107A4
	beq.w	loc_010C78	; $0107A8
	cmpi.b	#$40,d0	; $0107AC
	beq.w	loc_010DD2	; $0107B0
	bra.w	loc_010B2E	; $0107B4
CalcRoomOverHead:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0107B8
	cmpi.b	#$C,$46(a0)	; $0107BE
	beq.s	loc_0107CC	; $0107C4
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0107C6
loc_0107CC:
	move.b	$47(a0),d5	; $0107CC
	move.b	d0,(PRIMARY_ANGLE).w	; $0107D0
	move.b	d0,(SECONDARY_ANGLE).w	; $0107D4
	addi.b	#$20,d0	; $0107D8
	andi.b	#$C0,d0	; $0107DC
	cmpi.b	#$40,d0	; $0107E0
	beq.w	CheckLeftCeilingDist	; $0107E4
	cmpi.b	#$80,d0	; $0107E8
	beq.w	Sonic_CheckCeiling	; $0107EC
	cmpi.b	#$C0,d0	; $0107F0
	beq.w	CheckRightCeilingDist	; $0107F4
Sonic_CheckFloor:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0107F8
	cmpi.b	#$C,$46(a0)	; $0107FE
	beq.s	loc_01080C	; $010804
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010806
loc_01080C:
	move.b	$46(a0),d5	; $01080C
	move.w	$14(a0),d2	; $010810
	move.w	$10(a0),d3	; $010814
	moveq	#$0,d0	; $010818
	move.b	$1E(a0),d0	; $01081A
	ext.w	d0	; $01081E
	add.w	d0,d2	; $010820
	move.b	$1F(a0),d0	; $010822
	ext.w	d0	; $010826
	add.w	d0,d3	; $010828
	lea	(PRIMARY_ANGLE).w,a4	; $01082A
	movea.w	#$10,a3	; $01082E
	move.w	#$0,d6	; $010832
	bsr.w	FindFloor	; $010836
	move.w	d1,-(a7)	; $01083A
	move.w	$14(a0),d2	; $01083C
	move.w	$10(a0),d3	; $010840
	moveq	#$0,d0	; $010844
	move.b	$1E(a0),d0	; $010846
	ext.w	d0	; $01084A
	add.w	d0,d2	; $01084C
	move.b	$1F(a0),d0	; $01084E
	ext.w	d0	; $010852
	sub.w	d0,d3	; $010854
	lea	(SECONDARY_ANGLE).w,a4	; $010856
	movea.w	#$10,a3	; $01085A
	move.w	#$0,d6	; $01085E
	bsr.w	FindFloor	; $010862
	move.w	(a7)+,d0	; $010866
	move.b	#$0,d2	; $010868
loc_01086C:
	move.b	(SECONDARY_ANGLE).w,d3	; $01086C
	cmp.w	d0,d1	; $010870
	ble.s	loc_01087A	; $010872
	move.b	(PRIMARY_ANGLE).w,d3	; $010874
	exg	d0,d1	; $010878
loc_01087A:
	btst	#$0,d3	; $01087A
	beq.s	locret_010882	; $01087E
	move.b	d2,d3	; $010880
locret_010882:
	rts	; $010882
CheckFloorDist:
	move.w	$14(a0),d2	; $010884
	move.w	$10(a0),d3	; $010888
CheckFloorDist_Part2:
	addi.w	#$A,d2	; $01088C
	lea	(PRIMARY_ANGLE).w,a4	; $010890
	movea.w	#$10,a3	; $010894
	move.w	#$0,d6	; $010898
	bsr.w	FindFloor	; $01089C
	move.b	#$0,d2	; $0108A0
loc_0108A4:
	move.b	(PRIMARY_ANGLE).w,d3	; $0108A4
	btst	#$0,d3	; $0108A8
	beq.s	locret_0108B0	; $0108AC
	move.b	d2,d3	; $0108AE
locret_0108B0:
	rts	; $0108B0
sub_0108B2:
	move.b	$1F(a0),d0	; $0108B2
	ext.w	d0	; $0108B6
	add.w	d0,d2	; $0108B8
	lea	(PRIMARY_ANGLE).w,a4	; $0108BA
	movea.w	#$10,a3	; $0108BE
	move.w	#$0,d6	; $0108C2
	bsr.w	FindFloor	; $0108C6
	move.b	#$0,d2	; $0108CA
	bra.s	loc_0108A4	; $0108CE
sub_0108D0:
	move.w	$10(a0),d3	; $0108D0
	move.w	$14(a0),d2	; $0108D4
	subq.w	#4,d2	; $0108D8
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0108DA
	cmpi.b	#$D,$47(a0)	; $0108E0
	beq.s	loc_0108EE	; $0108E6
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $0108E8
loc_0108EE:
	lea	(PRIMARY_ANGLE).w,a4	; $0108EE
	move.b	#$0,(a4)	; $0108F2
	movea.w	#$10,a3	; $0108F6
	move.w	#$0,d6	; $0108FA
	move.b	$47(a0),d5	; $0108FE
	movem.l	a4/a5/a6,-(a7)	; $010902
	bsr.w	FindFloor	; $010906
	movem.l	(a7)+,a4/a5/a6	; $01090A
	move.b	(PRIMARY_ANGLE).w,d3	; $01090E
	btst	#$0,d3	; $010912
	beq.s	locret_01091C	; $010916
	move.b	#$0,d3	; $010918
locret_01091C:
	rts	; $01091C
ChkFloorEdge:
	move.w	$10(a0),d3	; $01091E
ChkFloorEdge_Part2:
	move.w	$14(a0),d2	; $010922
	moveq	#$0,d0	; $010926
	move.b	$1E(a0),d0	; $010928
	ext.w	d0	; $01092C
	add.w	d0,d2	; $01092E
ChkFloorEdge_Part3:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010930
	cmpi.b	#$C,$46(a0)	; $010936
	beq.s	loc_010944	; $01093C
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $01093E
loc_010944:
	lea	(PRIMARY_ANGLE).w,a4	; $010944
	move.b	#$0,(a4)	; $010948
	movea.w	#$10,a3	; $01094C
	move.w	#$0,d6	; $010950
	move.b	$46(a0),d5	; $010954
	movem.l	a4/a5/a6,-(a7)	; $010958
	bsr.w	FindFloor	; $01095C
	movem.l	(a7)+,a4/a5/a6	; $010960
	move.b	(PRIMARY_ANGLE).w,d3	; $010964
	btst	#$0,d3	; $010968
	beq.s	locret_010972	; $01096C
	move.b	#$0,d3	; $01096E
locret_010972:
	rts	; $010972
SonicOnObjHitFloor:
	move.w	$10(a1),d3	; $010974
	move.w	$14(a1),d2	; $010978
	moveq	#$0,d0	; $01097C
	move.b	$1E(a1),d0	; $01097E
	ext.w	d0	; $010982
	add.w	d0,d2	; $010984
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010986
	cmpi.b	#$C,$46(a1)	; $01098C
	beq.s	loc_01099A	; $010992
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010994
loc_01099A:
	lea	(PRIMARY_ANGLE).w,a4	; $01099A
	move.b	#$0,(a4)	; $01099E
	movea.w	#$10,a3	; $0109A2
	move.w	#$0,d6	; $0109A6
	move.b	$46(a1),d5	; $0109AA
	bsr.w	FindFloor	; $0109AE
	move.b	(PRIMARY_ANGLE).w,d3	; $0109B2
	btst	#$0,d3	; $0109B6
	beq.s	locret_0109C0	; $0109BA
	move.b	#$0,d3	; $0109BC
locret_0109C0:
	rts	; $0109C0
ObjCheckFloorDist:
	move.w	$10(a0),d3	; $0109C2
ObjCheckFloorDist2:
	move.w	$14(a0),d2	; $0109C6
	move.b	$1E(a0),d0	; $0109CA
	ext.w	d0	; $0109CE
	add.w	d0,d2	; $0109D0
	lea	(PRIMARY_ANGLE).w,a4	; $0109D2
	move.b	#$0,(a4)	; $0109D6
	movea.w	#$10,a3	; $0109DA
	move.w	#$0,d6	; $0109DE
	moveq	#$C,d5	; $0109E2
	bsr.w	FindFloor	; $0109E4
	move.b	(PRIMARY_ANGLE).w,d3	; $0109E8
	btst	#$0,d3	; $0109EC
	beq.s	locret_0109F6	; $0109F0
	move.b	#$0,d3	; $0109F2
locret_0109F6:
	rts	; $0109F6
FireCheckFloorDist:
	move.w	$10(a1),d3	; $0109F8
	move.w	$14(a1),d2	; $0109FC
	move.b	$1E(a1),d0	; $010A00
	ext.w	d0	; $010A04
	add.w	d0,d2	; $010A06
	lea	(PRIMARY_ANGLE).w,a4	; $010A08
	move.b	#$0,(a4)	; $010A0C
	movea.w	#$10,a3	; $010A10
	move.w	#$0,d6	; $010A14
	moveq	#$C,d5	; $010A18
	bra.w	FindFloor	; $010A1A
RingCheckFloorDist:
	move.w	$10(a0),d3	; $010A1E
	move.w	$14(a0),d2	; $010A22
	move.b	$1E(a0),d0	; $010A26
	ext.w	d0	; $010A2A
	add.w	d0,d2	; $010A2C
	lea	(PRIMARY_ANGLE).w,a4	; $010A2E
	move.b	#$0,(a4)	; $010A32
	movea.w	#$10,a3	; $010A36
	move.w	#$0,d6	; $010A3A
	moveq	#$C,d5	; $010A3E
	bra.w	loc_010440	; $010A40
CheckRightCeilingDist:
	move.w	$14(a0),d2	; $010A44
	move.w	$10(a0),d3	; $010A48
	moveq	#$0,d0	; $010A4C
	move.b	$1F(a0),d0	; $010A4E
	ext.w	d0	; $010A52
	sub.w	d0,d2	; $010A54
	move.b	$1E(a0),d0	; $010A56
	ext.w	d0	; $010A5A
	add.w	d0,d3	; $010A5C
	lea	(PRIMARY_ANGLE).w,a4	; $010A5E
	movea.w	#$10,a3	; $010A62
	move.w	#$0,d6	; $010A66
	bsr.w	FindWall	; $010A6A
	move.w	d1,-(a7)	; $010A6E
	move.w	$14(a0),d2	; $010A70
	move.w	$10(a0),d3	; $010A74
	moveq	#$0,d0	; $010A78
	move.b	$1F(a0),d0	; $010A7A
	ext.w	d0	; $010A7E
	add.w	d0,d2	; $010A80
	move.b	$1E(a0),d0	; $010A82
	ext.w	d0	; $010A86
	add.w	d0,d3	; $010A88
	lea	(SECONDARY_ANGLE).w,a4	; $010A8A
	movea.w	#$10,a3	; $010A8E
	move.w	#$0,d6	; $010A92
	bsr.w	FindWall	; $010A96
	move.w	(a7)+,d0	; $010A9A
	move.b	#$C0,d2	; $010A9C
	bra.w	loc_01086C	; $010AA0
sub_010AA4:
	move.w	$14(a0),d2	; $010AA4
	move.w	$10(a0),d3	; $010AA8
	moveq	#$0,d0	; $010AAC
	move.b	$1E(a0),d0	; $010AAE
	ext.w	d0	; $010AB2
	sub.w	d0,d2	; $010AB4
	move.b	$1F(a0),d0	; $010AB6
	ext.w	d0	; $010ABA
	add.w	d0,d3	; $010ABC
	lea	(PRIMARY_ANGLE).w,a4	; $010ABE
	movea.w	#$10,a3	; $010AC2
	move.w	#$0,d6	; $010AC6
	bsr.w	FindWall	; $010ACA
	move.w	d1,-(a7)	; $010ACE
	move.w	$14(a0),d2	; $010AD0
	move.w	$10(a0),d3	; $010AD4
	moveq	#$0,d0	; $010AD8
	move.b	$1E(a0),d0	; $010ADA
	ext.w	d0	; $010ADE
	add.w	d0,d2	; $010AE0
	move.b	$1F(a0),d0	; $010AE2
	ext.w	d0	; $010AE6
	add.w	d0,d3	; $010AE8
	lea	(SECONDARY_ANGLE).w,a4	; $010AEA
	movea.w	#$10,a3	; $010AEE
	move.w	#$0,d6	; $010AF2
	bsr.w	FindWall	; $010AF6
	move.w	(a7)+,d0	; $010AFA
	move.b	#$C0,d2	; $010AFC
	bra.w	loc_01086C	; $010B00
CheckRightWallDist:
	move.w	$14(a0),d2	; $010B04
	move.w	$10(a0),d3	; $010B08
	tst.w	($FFFFFFD8).w	; $010B0C
	bne.s	loc_010B2E	; $010B10
loc_010B12:
	addi.w	#$A,d3	; $010B12
	lea	(PRIMARY_ANGLE).w,a4	; $010B16
	movea.w	#$10,a3	; $010B1A
	move.w	#$0,d6	; $010B1E
	bsr.w	FindWall	; $010B22
	move.b	#$C0,d2	; $010B26
	bra.w	loc_0108A4	; $010B2A
loc_010B2E:
	move.b	$1F(a0),d0	; $010B2E
	ext.w	d0	; $010B32
	add.w	d0,d3	; $010B34
	lea	(PRIMARY_ANGLE).w,a4	; $010B36
	movea.w	#$10,a3	; $010B3A
	move.w	#$0,d6	; $010B3E
	bsr.w	FindWall	; $010B42
	move.b	#$C0,d2	; $010B46
	bra.w	loc_0108A4	; $010B4A
ObjCheckRightWallDist:
	add.w	$10(a0),d3	; $010B4E
	move.w	$14(a0),d2	; $010B52
	lea	(PRIMARY_ANGLE).w,a4	; $010B56
	move.b	#$0,(a4)	; $010B5A
	movea.w	#$10,a3	; $010B5E
	move.w	#$0,d6	; $010B62
	moveq	#$D,d5	; $010B66
	bsr.w	FindWall	; $010B68
	move.b	(PRIMARY_ANGLE).w,d3	; $010B6C
	btst	#$0,d3	; $010B70
	beq.s	locret_010B7A	; $010B74
	move.b	#$C0,d3	; $010B76
locret_010B7A:
	rts	; $010B7A
Sonic_CheckCeiling:
	move.w	$14(a0),d2	; $010B7C
	move.w	$10(a0),d3	; $010B80
	moveq	#$0,d0	; $010B84
	move.b	$1E(a0),d0	; $010B86
	ext.w	d0	; $010B8A
	sub.w	d0,d2	; $010B8C
	eori.w	#$F,d2	; $010B8E
	move.b	$1F(a0),d0	; $010B92
	ext.w	d0	; $010B96
	add.w	d0,d3	; $010B98
	lea	(PRIMARY_ANGLE).w,a4	; $010B9A
	movea.w	#$FFF0,a3	; $010B9E
	move.w	#$800,d6	; $010BA2
	bsr.w	FindFloor	; $010BA6
	move.w	d1,-(a7)	; $010BAA
	move.w	$14(a0),d2	; $010BAC
	move.w	$10(a0),d3	; $010BB0
	moveq	#$0,d0	; $010BB4
	move.b	$1E(a0),d0	; $010BB6
	ext.w	d0	; $010BBA
	sub.w	d0,d2	; $010BBC
	eori.w	#$F,d2	; $010BBE
	move.b	$1F(a0),d0	; $010BC2
	ext.w	d0	; $010BC6
	sub.w	d0,d3	; $010BC8
	lea	(SECONDARY_ANGLE).w,a4	; $010BCA
	movea.w	#$FFF0,a3	; $010BCE
	move.w	#$800,d6	; $010BD2
	bsr.w	FindFloor	; $010BD6
	move.w	(a7)+,d0	; $010BDA
	move.b	#$80,d2	; $010BDC
	bra.w	loc_01086C	; $010BE0
sub_010BE4:
	move.w	$14(a0),d2	; $010BE4
	move.w	$10(a0),d3	; $010BE8
	moveq	#$0,d0	; $010BEC
	move.b	$1E(a0),d0	; $010BEE
	ext.w	d0	; $010BF2
	sub.w	d0,d2	; $010BF4
	eori.w	#$F,d2	; $010BF6
	move.b	$1F(a0),d0	; $010BFA
	ext.w	d0	; $010BFE
	subq.w	#2,d0	; $010C00
	add.w	d0,d3	; $010C02
	lea	(PRIMARY_ANGLE).w,a4	; $010C04
	movea.w	#$FFF0,a3	; $010C08
	move.w	#$800,d6	; $010C0C
	bsr.w	FindFloor	; $010C10
	move.w	d1,-(a7)	; $010C14
	move.w	$14(a0),d2	; $010C16
	move.w	$10(a0),d3	; $010C1A
	moveq	#$0,d0	; $010C1E
	move.b	$1E(a0),d0	; $010C20
	ext.w	d0	; $010C24
	sub.w	d0,d2	; $010C26
	eori.w	#$F,d2	; $010C28
	move.b	$1F(a0),d0	; $010C2C
	ext.w	d0	; $010C30
	subq.w	#2,d0	; $010C32
	sub.w	d0,d3	; $010C34
	lea	(SECONDARY_ANGLE).w,a4	; $010C36
	movea.w	#$FFF0,a3	; $010C3A
	move.w	#$800,d6	; $010C3E
	bsr.w	FindFloor	; $010C42
	move.w	(a7)+,d0	; $010C46
	move.b	#$80,d2	; $010C48
	bra.w	loc_01086C	; $010C4C
CheckCeilingDist:
	move.w	$14(a0),d2	; $010C50
	move.w	$10(a0),d3	; $010C54
CheckCeilingDist_Part2:
	subi.w	#$A,d2	; $010C58
	eori.w	#$F,d2	; $010C5C
	lea	(PRIMARY_ANGLE).w,a4	; $010C60
	movea.w	#$FFF0,a3	; $010C64
	move.w	#$800,d6	; $010C68
	bsr.w	FindFloor	; $010C6C
	move.b	#$80,d2	; $010C70
	bra.w	loc_0108A4	; $010C74
loc_010C78:
	move.b	$1F(a0),d0	; $010C78
	ext.w	d0	; $010C7C
	sub.w	d0,d2	; $010C7E
	eori.w	#$F,d2	; $010C80
	lea	(PRIMARY_ANGLE).w,a4	; $010C84
	movea.w	#$FFF0,a3	; $010C88
	move.w	#$800,d6	; $010C8C
	bsr.w	FindFloor	; $010C90
	move.b	#$80,d2	; $010C94
	bra.w	loc_0108A4	; $010C98
ObjCheckCeilingDist:
	move.w	$14(a0),d2	; $010C9C
	move.w	$10(a0),d3	; $010CA0
	moveq	#$0,d0	; $010CA4
	move.b	$1E(a0),d0	; $010CA6
	ext.w	d0	; $010CAA
	sub.w	d0,d2	; $010CAC
	eori.w	#$F,d2	; $010CAE
	lea	(PRIMARY_ANGLE).w,a4	; $010CB2
	movea.w	#$FFF0,a3	; $010CB6
	move.w	#$800,d6	; $010CBA
	moveq	#$D,d5	; $010CBE
	bsr.w	FindFloor	; $010CC0
	move.b	(PRIMARY_ANGLE).w,d3	; $010CC4
	btst	#$0,d3	; $010CC8
	beq.s	locret_010CD2	; $010CCC
	move.b	#$80,d3	; $010CCE
locret_010CD2:
	rts	; $010CD2
CheckLeftCeilingDist:
	move.w	$14(a0),d2	; $010CD4
	move.w	$10(a0),d3	; $010CD8
	moveq	#$0,d0	; $010CDC
	move.b	$1F(a0),d0	; $010CDE
	ext.w	d0	; $010CE2
	sub.w	d0,d2	; $010CE4
	move.b	$1E(a0),d0	; $010CE6
	ext.w	d0	; $010CEA
	sub.w	d0,d3	; $010CEC
	eori.w	#$F,d3	; $010CEE
	lea	(PRIMARY_ANGLE).w,a4	; $010CF2
	movea.w	#$FFF0,a3	; $010CF6
	move.w	#$400,d6	; $010CFA
	bsr.w	FindWall	; $010CFE
	move.w	d1,-(a7)	; $010D02
	move.w	$14(a0),d2	; $010D04
	move.w	$10(a0),d3	; $010D08
	moveq	#$0,d0	; $010D0C
	move.b	$1F(a0),d0	; $010D0E
	ext.w	d0	; $010D12
	add.w	d0,d2	; $010D14
	move.b	$1E(a0),d0	; $010D16
	ext.w	d0	; $010D1A
	sub.w	d0,d3	; $010D1C
	eori.w	#$F,d3	; $010D1E
	lea	(SECONDARY_ANGLE).w,a4	; $010D22
	movea.w	#$FFF0,a3	; $010D26
	move.w	#$400,d6	; $010D2A
	bsr.w	FindWall	; $010D2E
	move.w	(a7)+,d0	; $010D32
	move.b	#$40,d2	; $010D34
	bra.w	loc_01086C	; $010D38
sub_010D3C:
	move.w	$14(a0),d2	; $010D3C
	move.w	$10(a0),d3	; $010D40
	moveq	#$0,d0	; $010D44
	move.b	$1E(a0),d0	; $010D46
	ext.w	d0	; $010D4A
	sub.w	d0,d2	; $010D4C
	move.b	$1F(a0),d0	; $010D4E
	ext.w	d0	; $010D52
	sub.w	d0,d3	; $010D54
	eori.w	#$F,d3	; $010D56
	lea	(PRIMARY_ANGLE).w,a4	; $010D5A
	movea.w	#$FFF0,a3	; $010D5E
	move.w	#$400,d6	; $010D62
	bsr.w	FindWall	; $010D66
	move.w	d1,-(a7)	; $010D6A
	move.w	$14(a0),d2	; $010D6C
	move.w	$10(a0),d3	; $010D70
	moveq	#$0,d0	; $010D74
	move.b	$1E(a0),d0	; $010D76
	ext.w	d0	; $010D7A
	add.w	d0,d2	; $010D7C
	move.b	$1F(a0),d0	; $010D7E
	ext.w	d0	; $010D82
	sub.w	d0,d3	; $010D84
	eori.w	#$F,d3	; $010D86
	lea	(SECONDARY_ANGLE).w,a4	; $010D8A
	movea.w	#$FFF0,a3	; $010D8E
	move.w	#$400,d6	; $010D92
	bsr.w	FindWall	; $010D96
	move.w	(a7)+,d0	; $010D9A
	move.b	#$40,d2	; $010D9C
	bra.w	loc_01086C	; $010DA0
CheckLeftWallDist:
	move.w	$14(a0),d2	; $010DA4
	move.w	$10(a0),d3	; $010DA8
	tst.w	($FFFFFFD8).w	; $010DAC
	bne.s	loc_010DD2	; $010DB0
loc_010DB2:
	subi.w	#$A,d3	; $010DB2
	eori.w	#$F,d3	; $010DB6
	lea	(PRIMARY_ANGLE).w,a4	; $010DBA
	movea.w	#$FFF0,a3	; $010DBE
	move.w	#$400,d6	; $010DC2
	bsr.w	FindWall	; $010DC6
	move.b	#$40,d2	; $010DCA
	bra.w	loc_0108A4	; $010DCE
loc_010DD2:
	move.b	$1F(a0),d0	; $010DD2
	ext.w	d0	; $010DD6
	sub.w	d0,d3	; $010DD8
	eori.w	#$F,d3	; $010DDA
	lea	(PRIMARY_ANGLE).w,a4	; $010DDE
	movea.w	#$FFF0,a3	; $010DE2
	move.w	#$400,d6	; $010DE6
	bsr.w	FindWall	; $010DEA
	move.b	#$40,d2	; $010DEE
	bra.w	loc_0108A4	; $010DF2
sub_010DF6:
	move.l	(PRIMARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010DF6
	cmpi.b	#$C,$46(a0)	; $010DFC
	beq.s	loc_010E0A	; $010E02
	move.l	(SECONDARY_COLLISION_ADDR).w,(COLLISION_ADDR).w	; $010E04
loc_010E0A:
	move.w	$10(a0),d3	; $010E0A
	move.w	$14(a0),d2	; $010E0E
	move.b	$1E(a0),d0	; $010E12
	ext.w	d0	; $010E16
	sub.w	d0,d3	; $010E18
	eori.w	#$F,d3	; $010E1A
	lea	(PRIMARY_ANGLE).w,a4	; $010E1E
	move.b	#$0,(a4)	; $010E22
	movea.w	#$FFF0,a3	; $010E26
	move.w	#$400,d6	; $010E2A
	move.b	$47(a0),d5	; $010E2E
	bsr.w	FindWall	; $010E32
	move.b	(PRIMARY_ANGLE).w,d3	; $010E36
	btst	#$0,d3	; $010E3A
	beq.s	locret_010E44	; $010E3E
	move.b	#$40,d3	; $010E40
locret_010E44:
	rts	; $010E44
ObjCheckLeftWallDist:
	add.w	$10(a0),d3	; $010E46
ObjCheckLeftWallDist_Part2:
	move.w	$14(a0),d2	; $010E4A
	lea	(PRIMARY_ANGLE).w,a4	; $010E4E
	move.b	#$0,(a4)	; $010E52
	movea.w	#$FFF0,a3	; $010E56
	move.w	#$400,d6	; $010E5A
	moveq	#$D,d5	; $010E5E
	bsr.w	FindWall	; $010E60
	move.b	(PRIMARY_ANGLE).w,d3	; $010E64
	btst	#$0,d3	; $010E68
	beq.s	locret_010E72	; $010E6C
	move.b	#$40,d3	; $010E6E
locret_010E72:
	rts	; $010E72
	rts	; $010E74
TouchResponse_CompetitionMode:
	nop	; $010E76
	move.w	$10(a0),d2	; $010E78
	move.w	$14(a0),d3	; $010E7C
	subi.w	#$4,d2	; $010E80
	moveq	#$0,d5	; $010E84
	move.b	$1E(a0),d5	; $010E86
	subq.b	#3,d5	; $010E8A
	sub.w	d5,d3	; $010E8C
	move.w	#$8,d4	; $010E8E
	add.w	d5,d5	; $010E92
	bra.s	Touch_Process	; $010E94
TouchResponse:
	nop	; $010E96
	jsr	(Test_Ring_Collisions).l	; $010E98
	bsr.w	ShieldTouchResponse	; $010E9E
	tst.b	$38(a0)	; $010EA2
	bne.s	Touch_NoInstaShield	; $010EA6
	move.b	$2B(a0),d0	; $010EA8
	andi.b	#$73,d0	; $010EAC
	bne.s	Touch_NoInstaShield	; $010EB0
	cmpi.b	#$1,$2F(a0)	; $010EB2
	bne.s	Touch_NoInstaShield	; $010EB8
	move.b	$2B(a0),d0	; $010EBA
	move.w	d0,-(a7)	; $010EBE
	bset	#$1,$2B(a0)	; $010EC0
	move.w	$10(a0),d2	; $010EC6
	move.w	$14(a0),d3	; $010ECA
	subi.w	#$18,d2	; $010ECE
	subi.w	#$18,d3	; $010ED2
	move.w	#$30,d4	; $010ED6
	move.w	#$30,d5	; $010EDA
	bsr.s	Touch_Process	; $010EDE
	move.w	(a7)+,d0	; $010EE0
	btst	#$1,d0	; $010EE2
	bne.s	loc_010EEE	; $010EE6
	bclr	#$1,$2B(a0)	; $010EE8
loc_010EEE:
	moveq	#$0,d0	; $010EEE
	rts	; $010EF0
Touch_NoInstaShield:
	move.w	$10(a0),d2	; $010EF2
	move.w	$14(a0),d3	; $010EF6
	subi.w	#$8,d2	; $010EFA
	moveq	#$0,d5	; $010EFE
	move.b	$1E(a0),d5	; $010F00
	subq.b	#3,d5	; $010F04
	sub.w	d5,d3	; $010F06
	move.w	#$10,d4	; $010F08
	add.w	d5,d5	; $010F0C
Touch_Process:
	lea	(COLLISION_RESPONSE_LIST).w,a4	; $010F0E
	move.w	(a4)+,d6	; $010F12
	beq.s	locret_010F24	; $010F14
Touch_Loop:
	movea.w	(a4)+,a1	; $010F16
	move.b	$28(a1),d0	; $010F18
	bne.s	Touch_Width	; $010F1C
Touch_NextObj:
	subq.w	#2,d6	; $010F1E
	bne.s	Touch_Loop	; $010F20
	moveq	#$0,d0	; $010F22
locret_010F24:
	rts	; $010F24
Touch_Width:
	andi.w	#$3F,d0	; $010F26
	add.w	d0,d0	; $010F2A
	lea	Touch_Sizes(pc,d0.w),a2	; $010F2C
	moveq	#$0,d1	; $010F30
	move.b	(a2)+,d1	; $010F32
	move.w	$10(a1),d0	; $010F34
	sub.w	d1,d0	; $010F38
	sub.w	d2,d0	; $010F3A
	bcc.s	loc_010F46	; $010F3C
	add.w	d1,d1	; $010F3E
	add.w	d1,d0	; $010F40
	bcs.s	Touch_Height	; $010F42
	bra.s	Touch_NextObj	; $010F44
loc_010F46:
	cmp.w	d4,d0	; $010F46
	bhi.s	Touch_NextObj	; $010F48
Touch_Height:
	moveq	#$0,d1	; $010F4A
	move.b	(a2)+,d1	; $010F4C
	move.w	$14(a1),d0	; $010F4E
	sub.w	d1,d0	; $010F52
	sub.w	d3,d0	; $010F54
	bcc.s	loc_010F62	; $010F56
	add.w	d1,d1	; $010F58
	add.w	d1,d0	; $010F5A
	bcs.w	Touch_ChkValue	; $010F5C
	bra.s	Touch_NextObj	; $010F60
loc_010F62:
	cmp.w	d5,d0	; $010F62
	bhi.s	Touch_NextObj	; $010F64
	bra.w	Touch_ChkValue	; $010F66
Touch_Sizes:
	dc.b $04,$04,$14,$14,$0C,$14,$14,$0C,$04,$10,$0C,$12,$10,$10,$06,$06	; $010F6A data
	dc.b $18,$0C,$0C,$10,$10,$08,$08,$08,$14,$10,$14,$08,$0E,$0E,$18,$18	; $010F7A data
	dc.b $28,$10,$10,$18,$08,$10,$20,$70,$40,$20,$80,$20,$20,$20,$08,$08	; $010F8A data
	dc.b $04,$04,$20,$08,$0C,$0C,$08,$04,$18,$04,$28,$04,$04,$08,$04,$18	; $010F9A data
	dc.b $04,$28,$18,$18,$18,$18,$0C,$18,$48,$08,$18,$28,$10,$04,$20,$02	; $010FAA data
	dc.b $10,$1C,$0C,$24,$10,$02,$04,$40,$18,$40,$20,$10,$1C,$14,$10,$02	; $010FBA data
	dc.b $10,$01,$02,$08	; $010FCA data
Touch_ChkValue:
	move.b	$28(a1),d1	; $010FCE
	andi.b	#$C0,d1	; $010FD2
	beq.w	Touch_Enemy	; $010FD6
	cmpi.b	#$C0,d1	; $010FDA
	beq.w	Touch_Special	; $010FDE
	tst.b	d1	; $010FE2
	bmi.w	Touch_ChkHurt	; $010FE4
	move.b	$28(a1),d0	; $010FE8
	andi.b	#$3F,d0	; $010FEC
	cmpi.b	#$6,d0	; $010FF0
	beq.s	Touch_Monitor	; $010FF4
	move.b	($FFFFB034).w,d0	; $010FF6
	tst.w	($FFFFFFD8).w	; $010FFA
	beq.s	loc_011004	; $010FFE
	move.b	$34(a0),d0	; $011000
loc_011004:
	cmpi.b	#$5A,d0	; $011004
	bcc.w	locret_011012	; $011008
	move.b	#$4,$5(a1)	; $01100C
locret_011012:
	rts	; $011012
Touch_Monitor:
	tst.w	$1A(a0)	; $011014
	bpl.s	loc_011040	; $011018
	move.w	$14(a0),d0	; $01101A
	subi.w	#$10,d0	; $01101E
	cmp.w	$14(a1),d0	; $011022
	bcs.s	locret_011062	; $011026
	neg.w	$1A(a0)	; $011028
	move.w	#$FE80,$1A(a1)	; $01102C
	tst.b	$3C(a1)	; $011032
	bne.s	locret_011062	; $011036
	move.b	#$4,$3C(a1)	; $011038
	rts	; $01103E
loc_011040:
	cmpa.w	#$B000,a0	; $011040
	beq.s	loc_01104C	; $011044
	tst.w	($FFFFFFD8).w	; $011046
	beq.s	locret_011062	; $01104A
loc_01104C:
	cmpi.b	#$2,$20(a0)	; $01104C
	bne.s	locret_011062	; $011052
	neg.w	$1A(a0)	; $011054
	move.b	#$4,$5(a1)	; $011058
	move.w	a0,$42(a1)	; $01105E
locret_011062:
	rts	; $011062
Touch_Enemy:
	btst	#$1,$2B(a0)	; $011064
	bne.s	loc_0110BA	; $01106A
	cmpi.b	#$9,$20(a0)	; $01106C
	beq.s	loc_0110BA	; $011072
	cmpi.b	#$2,$20(a0)	; $011074
	beq.s	loc_0110BA	; $01107A
	cmpi.b	#$1,$38(a0)	; $01107C
	bne.w	Touch_ChkHurt	; $011082
	tst.b	$2F(a0)	; $011086
	beq.w	Touch_ChkHurt	; $01108A
	btst	#$6,$2A(a0)	; $01108E
	bne.w	Touch_ChkHurt	; $011094
	move.w	$10(a0),d1	; $011098
	move.w	$14(a0),d2	; $01109C
	sub.w	$10(a1),d1	; $0110A0
	sub.w	$14(a1),d2	; $0110A4
	jsr	(loc_00226C).l	; $0110A8
	subi.b	#$20,d0	; $0110AE
	cmpi.b	#$40,d0	; $0110B2
	bcc.w	Touch_ChkHurt	; $0110B6
loc_0110BA:
	tst.b	$29(a1)	; $0110BA
	beq.s	Touch_EnemyNormal	; $0110BE
	neg.w	$18(a0)	; $0110C0
	neg.w	$1A(a0)	; $0110C4
	neg.w	$1C(a0)	; $0110C8
	move.b	$28(a1),$25(a1)	; $0110CC
	move.b	#$0,$28(a1)	; $0110D2
	subq.b	#1,$29(a1)	; $0110D8
	bne.s	locret_0110E4	; $0110DC
	bset	#$7,$2A(a1)	; $0110DE
locret_0110E4:
	rts	; $0110E4
Touch_EnemyNormal:
	btst	#$2,$2A(a1)	; $0110E6
	beq.s	loc_0110F8	; $0110EC
	move.b	$3B(a1),d0	; $0110EE
	movea.w	$3C(a1),a2	; $0110F2
	bclr	d0,(a2)	; $0110F6
loc_0110F8:
	bset	#$7,$2A(a1)	; $0110F8
	moveq	#$0,d0	; $0110FE
	move.w	(CHAIN_BONUS_COUNTER).w,d0	; $011100
	addq.w	#2,(CHAIN_BONUS_COUNTER).w	; $011104
	cmpi.w	#$6,d0	; $011108
	bcs.s	loc_011110	; $01110C
	moveq	#$6,d0	; $01110E
loc_011110:
	move.w	d0,$3E(a1)	; $011110
	move.w	Enemy_Points(pc,d0.w),d0	; $011114
	cmpi.w	#$20,(CHAIN_BONUS_COUNTER).w	; $011118
	bcs.s	loc_01112A	; $01111E
	move.w	#$3E8,d0	; $011120
	move.w	#$A,$3E(a1)	; $011124
loc_01112A:
	movea.w	a0,a3	; $01112A
	bsr.w	HUD_AddToScore_00E6F0	; $01112C
	move.l	#Obj_Explosion,(a1)	; $011130
	move.b	#$0,$5(a1)	; $011136
	tst.w	$1A(a0)	; $01113C
	bmi.s	loc_011152	; $011140
	move.w	$14(a0),d0	; $011142
	cmp.w	$14(a1),d0	; $011146
	bcc.s	loc_01115A	; $01114A
	neg.w	$1A(a0)	; $01114C
	rts	; $011150
loc_011152:
	addi.w	#$100,$1A(a0)	; $011152
	rts	; $011158
loc_01115A:
	subi.w	#$100,$1A(a0)	; $01115A
	rts	; $011160
Enemy_Points:
	dc.b $00,$0A,$00,$14,$00,$32,$00,$64	; $011162 data
	bset	#$7,$2A(a1)	; $01116A
Touch_ChkHurt:
	move.b	$2B(a0),d0	; $011170
	andi.b	#$73,d0	; $011174
	beq.s	Touch_ChkHurt_NoPowerUp	; $011178
	and.b	$2B(a1),d0	; $01117A
	bne.s	Touch_ChkHurt_Return	; $01117E
	btst	#$0,$2B(a0)	; $011180
	bne.s	Touch_ChkHurt_HaveShield	; $011186
Touch_ChkHurt2:
	btst	#$1,$2B(a0)	; $011188
	beq.s	Touch_Hurt	; $01118E
Touch_ChkHurt_Return:
	moveq	#-$1,d0	; $011190
	rts	; $011192
Touch_ChkHurt_NoPowerUp:
	cmpi.b	#$1,$2F(a0)	; $011194
	bne.s	Touch_ChkHurt2	; $01119A
Touch_ChkHurt_HaveShield:
	move.b	$2B(a1),d0	; $01119C
	andi.b	#$8,d0	; $0111A0
	beq.s	Touch_ChkHurt2	; $0111A4
	move.w	$10(a0),d1	; $0111A6
	move.w	$14(a0),d2	; $0111AA
	sub.w	$10(a1),d1	; $0111AE
	sub.w	$14(a1),d2	; $0111B2
	jsr	(loc_00226C).l	; $0111B6
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0111BC
	muls.w	#$F800,d1	; $0111C2
	asr.l	#8,d1	; $0111C6
	move.w	d1,$18(a1)	; $0111C8
	muls.w	#$F800,d0	; $0111CC
	asr.l	#8,d0	; $0111D0
	move.w	d0,$1A(a1)	; $0111D2
	clr.b	$28(a1)	; $0111D6
	bra.s	Touch_ChkHurt_Return	; $0111DA
Touch_Hurt:
	nop	; $0111DC
	tst.b	$34(a0)	; $0111DE
	bne.s	Touch_ChkHurt_Return	; $0111E2
	movea.l	a1,a2	; $0111E4
HurtCharacter:
	move.w	(RING_COUNT).w,d0	; $0111E6
	cmpa.w	#$B000,a0	; $0111EA
	beq.s	loc_0111FA	; $0111EE
	tst.w	($FFFFFFD8).w	; $0111F0
	beq.s	loc_011232	; $0111F4
	move.w	(RING_COUNT_P2).w,d0	; $0111F6
loc_0111FA:
	btst	#$0,$2B(a0)	; $0111FA
	bne.s	loc_01122C	; $011200
	tst.b	$37(a0)	; $011202
	bmi.s	loc_011232	; $011206
	tst.w	d0	; $011208
	beq.w	Kill_Character	; $01120A
	jsr	(Create_New_Sprite_01B450).l	; $01120E
	bne.s	loc_01122C	; $011214
	move.l	#Obj_Bouncing_Ring,(a1)	; $011216
	move.w	$10(a0),$10(a1)	; $01121C
	move.w	$14(a0),$14(a1)	; $011222
	move.w	a0,$3E(a1)	; $011228
loc_01122C:
	andi.b	#$8E,$2B(a0)	; $01122C
loc_011232:
	move.b	#$4,$5(a0)	; $011232
	jsr	(Player_TouchFloor).l	; $011238
	bset	#$1,$2A(a0)	; $01123E
	move.w	#$FC00,$1A(a0)	; $011244
	move.w	#$FE00,$18(a0)	; $01124A
	btst	#$6,$2A(a0)	; $011250
	beq.s	loc_011264	; $011256
	move.w	#$FE00,$1A(a0)	; $011258
	move.w	#$FF00,$18(a0)	; $01125E
loc_011264:
	move.w	$10(a0),d0	; $011264
	cmp.w	$10(a2),d0	; $011268
	bcs.s	loc_011272	; $01126C
	neg.w	$18(a0)	; $01126E
loc_011272:
	move.w	#$0,$1C(a0)	; $011272
	move.b	#$1A,$20(a0)	; $011278
	move.b	#$78,$34(a0)	; $01127E
	moveq	#$35,d0	; $011284
	jsr	(loc_00160A).l	; $011286
	moveq	#-$1,d0	; $01128C
	rts	; $01128E
Kill_Character:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $011290
	bne.s	loc_0112D6	; $011294
	clr.b	$2B(a0)	; $011296
	clr.b	$37(a0)	; $01129A
	move.b	#$6,$5(a0)	; $01129E
	jsr	(Player_TouchFloor).l	; $0112A4
	bset	#$1,$2A(a0)	; $0112AA
	move.w	#$F900,$1A(a0)	; $0112B0
	move.w	#$0,$18(a0)	; $0112B6
	move.w	#$0,$1C(a0)	; $0112BC
	move.b	#$18,$20(a0)	; $0112C2
	bset	#$7,$A(a0)	; $0112C8
	moveq	#$35,d0	; $0112CE
	jsr	(loc_00160A).l	; $0112D0
loc_0112D6:
	moveq	#-$1,d0	; $0112D6
	rts	; $0112D8
Touch_Special:
	move.b	$28(a1),d1	; $0112DA
	andi.b	#$3F,d1	; $0112DE
	cmpi.b	#$7,d1	; $0112E2
	beq.s	loc_01131A	; $0112E6
	cmpi.b	#$6,d1	; $0112E8
	beq.s	loc_01131A	; $0112EC
	cmpi.b	#$A,d1	; $0112EE
	beq.s	loc_01131A	; $0112F2
	cmpi.b	#$C,d1	; $0112F4
	beq.s	loc_01131A	; $0112F8
	cmpi.b	#$15,d1	; $0112FA
	beq.s	loc_01131A	; $0112FE
	cmpi.b	#$16,d1	; $011300
	beq.s	loc_01131A	; $011304
	cmpi.b	#$17,d1	; $011306
	beq.s	loc_01131A	; $01130A
	cmpi.b	#$18,d1	; $01130C
	beq.s	loc_01131A	; $011310
	cmpi.b	#$21,d1	; $011312
	beq.s	loc_01131A	; $011316
	rts	; $011318
loc_01131A:
	move.w	a0,d1	; $01131A
	subi.w	#$B000,d1	; $01131C
	beq.s	loc_011326	; $011320
	addq.b	#1,$29(a1)	; $011322
loc_011326:
	addq.b	#1,$29(a1)	; $011326
	rts	; $01132A
Add_SpriteToCollisionResponseList:
	lea	(COLLISION_RESPONSE_LIST).w,a1	; $01132C
	cmpi.w	#$7E,(a1)	; $011330
	bcc.s	locret_01133C	; $011334
	addq.w	#2,(a1)	; $011336
	adda.w	(a1),a1	; $011338
	move.w	a0,(a1)	; $01133A
locret_01133C:
	rts	; $01133C
ShieldTouchResponse:
	move.b	$2B(a0),d0	; $01133E
	andi.b	#$71,d0	; $011342
	beq.s	locret_01137C	; $011346
	move.w	$10(a0),d2	; $011348
	move.w	$14(a0),d3	; $01134C
	subi.w	#$18,d2	; $011350
	subi.w	#$18,d3	; $011354
	move.w	#$30,d4	; $011358
	move.w	#$30,d5	; $01135C
	lea	(COLLISION_RESPONSE_LIST).w,a4	; $011360
	move.w	(a4)+,d6	; $011364
	beq.s	locret_01137C	; $011366
ShieldTouch_Loop:
	movea.w	(a4)+,a1	; $011368
	move.b	$28(a1),d0	; $01136A
	andi.b	#$C0,d0	; $01136E
	cmpi.b	#$80,d0	; $011372
	beq.s	ShieldTouch_Width	; $011376
ShieldTouch_NextObj:
	subq.w	#2,d6	; $011378
	bne.s	ShieldTouch_Loop	; $01137A
locret_01137C:
	rts	; $01137C
ShieldTouch_Width:
	move.b	$28(a1),d0	; $01137E
	andi.w	#$3F,d0	; $011382
	beq.s	ShieldTouch_NextObj	; $011386
	add.w	d0,d0	; $011388
	lea	(Touch_Sizes).l,a2	; $01138A
	lea	$0(a2,d0.w),a2	; $011390
	moveq	#$0,d1	; $011394
	move.b	(a2)+,d1	; $011396
	move.w	$10(a1),d0	; $011398
	sub.w	d1,d0	; $01139C
	sub.w	d2,d0	; $01139E
	bcc.s	loc_0113AA	; $0113A0
	add.w	d1,d1	; $0113A2
	add.w	d1,d0	; $0113A4
	bcs.s	ShieldTouch_Height	; $0113A6
	bra.s	ShieldTouch_NextObj	; $0113A8
loc_0113AA:
	cmp.w	d4,d0	; $0113AA
	bhi.s	ShieldTouch_NextObj	; $0113AC
ShieldTouch_Height:
	moveq	#$0,d1	; $0113AE
	move.b	(a2)+,d1	; $0113B0
	move.w	$14(a1),d0	; $0113B2
	sub.w	d1,d0	; $0113B6
	sub.w	d3,d0	; $0113B8
	bcc.s	loc_0113C6	; $0113BA
	add.w	d1,d1	; $0113BC
	add.w	d1,d0	; $0113BE
	bcs.w	loc_0113CA	; $0113C0
	bra.s	ShieldTouch_NextObj	; $0113C4
loc_0113C6:
	cmp.w	d5,d0	; $0113C6
	bhi.s	ShieldTouch_NextObj	; $0113C8
loc_0113CA:
	move.b	$2B(a1),d0	; $0113CA
	andi.b	#$8,d0	; $0113CE
	beq.s	ShieldTouch_NextObj	; $0113D2
	move.w	$10(a0),d1	; $0113D4
	move.w	$14(a0),d2	; $0113D8
	sub.w	$10(a1),d1	; $0113DC
	sub.w	$14(a1),d2	; $0113E0
	jsr	(loc_00226C).l	; $0113E4
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $0113EA
	muls.w	#$F800,d1	; $0113F0
	asr.l	#8,d1	; $0113F4
	move.w	d1,$18(a1)	; $0113F6
	muls.w	#$F800,d0	; $0113FA
	asr.l	#8,d0	; $0113FE
	move.w	d0,$1A(a1)	; $011400
	clr.b	$28(a1)	; $011404
	rts	; $011408

 if * <> $1140A
  fatal "Section size changed: General/Engine/Level_Utilities.asm"
 endif
