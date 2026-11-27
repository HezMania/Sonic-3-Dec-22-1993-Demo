; ROM $018286-$01A000 (end exclusive)
 if * <> $18286
  fatal "Section start moved: General/Sprites/Common/Objects_018286.asm"
 endif

Obj_AirCountdown:
	moveq	#$0,d0	; $018286
	move.b	$5(a0),d0	; $018288
	move.w	AirCountdown_Index(pc,d0.w),d1	; $01828C
	jmp	AirCountdown_Index(pc,d1.w)	; $018290
AirCountdown_Index:
	dc.w AirCountdown_Init-AirCountdown_Index	; $018294
	dc.w AirCountdown_Animate-AirCountdown_Index	; $018296
	dc.w AirCountdown_ChkWater-AirCountdown_Index	; $018298
	dc.w AirCountdown_Display-AirCountdown_Index	; $01829A
	dc.w AirCountdown_Delete-AirCountdown_Index	; $01829C
	dc.w AirCountdown_Countdown-AirCountdown_Index	; $01829E
	dc.w AirCountdown_AirLeft-AirCountdown_Index	; $0182A0
	dc.w AirCountdown_DisplayNumber-AirCountdown_Index	; $0182A2
	dc.w AirCountdown_Delete-AirCountdown_Index	; $0182A4
AirCountdown_Init:
	addq.b	#2,$5(a0)	; $0182A6
	move.l	#$2F75A,$C(a0)	; $0182AA
	tst.b	$43(a0)	; $0182B2
	beq.s	loc_0182C0	; $0182B6
	move.l	#$2F788,$C(a0)	; $0182B8
loc_0182C0:
	move.w	#$45C,$A(a0)	; $0182C0
	move.b	#$84,$4(a0)	; $0182C6
	move.b	#$10,$7(a0)	; $0182CC
	move.w	#$80,$8(a0)	; $0182D2
	move.b	$2C(a0),d0	; $0182D8
	bpl.s	loc_0182EE	; $0182DC
	addq.b	#8,$5(a0)	; $0182DE
	andi.w	#$7F,d0	; $0182E2
	move.b	d0,$37(a0)	; $0182E6
	bra.w	AirCountdown_Countdown	; $0182EA
loc_0182EE:
	move.b	d0,$20(a0)	; $0182EE
	move.w	$10(a0),$34(a0)	; $0182F2
	move.w	#$FF00,$1A(a0)	; $0182F8
AirCountdown_Animate:
	lea	(Ani_AirCountdown).l,a1	; $0182FE
	jsr	(Animate_Sprite_01A5E4).l	; $018304
AirCountdown_ChkWater:
	move.w	(WATER_LEVEL).w,d0	; $01830A
	cmp.w	$14(a0),d0	; $01830E
	bcs.s	AirCountdown_Wobble	; $018312
	move.b	#$6,$5(a0)	; $018314
	addq.b	#7,$20(a0)	; $01831A
	cmpi.b	#$D,$20(a0)	; $01831E
	beq.s	AirCountdown_Display	; $018324
	bcs.s	AirCountdown_Display	; $018326
	move.b	#$D,$20(a0)	; $018328
	bra.s	AirCountdown_Display	; $01832E
AirCountdown_Wobble:
	tst.w	(WINDTUNNEL_FLAG).w	; $018330
	beq.s	loc_01833A	; $018334
	addq.w	#4,$34(a0)	; $018336
loc_01833A:
	move.b	$26(a0),d0	; $01833A
	addq.b	#1,$26(a0)	; $01833E
	andi.w	#$7F,d0	; $018342
	lea	(AirCountdown_WobbleData).l,a1	; $018346
	move.b	$0(a1,d0.w),d0	; $01834C
	ext.w	d0	; $018350
	add.w	$34(a0),d0	; $018352
	move.w	d0,$10(a0)	; $018356
	bsr.w	AirCountdown_ShowNumber	; $01835A
	jsr	(MoveSprite2_01A5A4).l	; $01835E
	tst.b	$4(a0)	; $018364
	bpl.s	loc_018370	; $018368
	jmp	(Draw_Sprite_01A5CE).l	; $01836A
loc_018370:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $018370
AirCountdown_Display:
	bsr.s	AirCountdown_ShowNumber	; $018376
	lea	(Ani_AirCountdown).l,a1	; $018378
	jsr	(Animate_Sprite_01A5E4).l	; $01837E
	bsr.w	AirCountdown_Load_Art	; $018384
	jmp	(Draw_Sprite_01A5CE).l	; $018388
AirCountdown_Delete:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01838E
AirCountdown_AirLeft:
	movea.l	$40(a0),a2	; $018394
	cmpi.b	#$C,$2C(a2)	; $018398
	bhi.s	loc_0183CE	; $01839E
	subq.w	#1,$3C(a0)	; $0183A0
	bne.s	AirCountdown_Display2	; $0183A4
	move.b	#$E,$5(a0)	; $0183A6
	addq.b	#7,$20(a0)	; $0183AC
	bra.s	AirCountdown_Display	; $0183B0
AirCountdown_Display2:
	lea	(Ani_AirCountdown).l,a1	; $0183B2
	jsr	(Animate_Sprite_01A5E4).l	; $0183B8
	bsr.w	AirCountdown_Load_Art	; $0183BE
	tst.b	$4(a0)	; $0183C2
	bpl.s	loc_0183CE	; $0183C6
	jmp	(Draw_Sprite_01A5CE).l	; $0183C8
loc_0183CE:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0183CE
AirCountdown_DisplayNumber:
	movea.l	$40(a0),a2	; $0183D4
	cmpi.b	#$C,$2C(a2)	; $0183D8
	bhi.s	AirCountdown_Delete	; $0183DE
	bsr.s	AirCountdown_ShowNumber	; $0183E0
	lea	(Ani_AirCountdown).l,a1	; $0183E2
	jsr	(Animate_Sprite_01A5E4).l	; $0183E8
	jmp	(Draw_Sprite_01A5CE).l	; $0183EE
AirCountdown_ShowNumber:
	tst.w	$3C(a0)	; $0183F4
	beq.s	locret_01843E	; $0183F8
	subq.w	#1,$3C(a0)	; $0183FA
	bne.s	locret_01843E	; $0183FE
	cmpi.b	#$7,$20(a0)	; $018400
	bcc.s	locret_01843E	; $018406
	move.w	#$F,$3C(a0)	; $018408
	clr.w	$1A(a0)	; $01840E
	move.b	#$80,$4(a0)	; $018412
	move.w	$10(a0),d0	; $018418
	sub.w	(CAMERA_X_POS).w,d0	; $01841C
	addi.w	#$80,d0	; $018420
	move.w	d0,$10(a0)	; $018424
	move.w	$14(a0),d0	; $018428
	sub.w	(CAMERA_Y_POS).w,d0	; $01842C
	addi.w	#$80,d0	; $018430
	move.w	d0,$14(a0)	; $018434
	move.b	#$C,$5(a0)	; $018438
locret_01843E:
	rts	; $01843E
AirCountdown_WobbleData:
	dc.b $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02	; $018440 data
	dc.b $02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03	; $018450 data
	dc.b $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$02	; $018460 data
	dc.b $02,$02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00	; $018470 data
	dc.b $00,$FF,$FF,$FF,$FF,$FF,$FE,$FE,$FE,$FE,$FE,$FD,$FD,$FD,$FD,$FD	; $018480 data
	dc.b $FD,$FD,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC	; $018490 data
	dc.b $FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FD	; $0184A0 data
	dc.b $FD,$FD,$FD,$FD,$FD,$FD,$FE,$FE,$FE,$FE,$FE,$FF,$FF,$FF,$FF,$FF	; $0184B0 data
	dc.b $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$02,$02,$02,$02,$02	; $0184C0 data
	dc.b $02,$02,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03	; $0184D0 data
	dc.b $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$02	; $0184E0 data
	dc.b $02,$02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00	; $0184F0 data
	dc.b $00,$FF,$FF,$FF,$FF,$FF,$FE,$FE,$FE,$FE,$FE,$FD,$FD,$FD,$FD,$FD	; $018500 data
	dc.b $FD,$FD,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC	; $018510 data
	dc.b $FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FC,$FD	; $018520 data
	dc.b $FD,$FD,$FD,$FD,$FD,$FD,$FE,$FE,$FE,$FE,$FE,$FF,$FF,$FF,$FF,$FF	; $018530 data
AirCountdown_Load_Art:
	moveq	#$0,d1	; $018540
	move.b	$22(a0),d1	; $018542
	cmpi.b	#$9,d1	; $018546
	bcs.s	locret_018586	; $01854A
	cmpi.b	#$13,d1	; $01854C
	bcc.s	locret_018586	; $018550
	cmp.b	$32(a0),d1	; $018552
	beq.s	locret_018586	; $018556
	move.b	d1,$32(a0)	; $018558
	subi.w	#$9,d1	; $01855C
	move.w	d1,d0	; $018560
	add.w	d1,d1	; $018562
	add.w	d0,d1	; $018564
	lsl.w	#6,d1	; $018566
	addi.l	#$1B2EFA,d1	; $018568
	move.w	#$FC00,d2	; $01856E
	tst.b	$43(a0)	; $018572
	beq.s	loc_01857C	; $018576
	move.w	#$FE00,d2	; $018578
loc_01857C:
	move.w	#$60,d3	; $01857C
	jsr	(Process_DMA_Queue).l	; $018580
locret_018586:
	rts	; $018586
AirCountdown_Countdown:
	movea.l	$40(a0),a2	; $018588
	tst.w	$30(a0)	; $01858C
	bne.w	loc_018696	; $018590
	cmpi.b	#$6,$5(a2)	; $018594
	bcc.w	locret_01879A	; $01859A
	btst	#$6,$2B(a2)	; $01859E
	bne.w	locret_01879A	; $0185A4
	btst	#$6,$2A(a2)	; $0185A8
	beq.w	locret_01879A	; $0185AE
	subq.w	#1,$3C(a0)	; $0185B2
	bpl.w	loc_0186AE	; $0185B6
	move.w	#$3B,$3C(a0)	; $0185BA
	move.w	#$1,$3A(a0)	; $0185C0
	jsr	(loc_001FAE).l	; $0185C6
	andi.w	#$1,d0	; $0185CC
	move.b	d0,$38(a0)	; $0185D0
	moveq	#$0,d0	; $0185D4
	move.b	$2C(a2),d0	; $0185D6
	cmpi.w	#$19,d0	; $0185DA
	beq.s	AirCountdown_WarnSound	; $0185DE
	cmpi.w	#$14,d0	; $0185E0
	beq.s	AirCountdown_WarnSound	; $0185E4
	cmpi.w	#$F,d0	; $0185E6
	beq.s	AirCountdown_WarnSound	; $0185EA
	cmpi.w	#$C,d0	; $0185EC
	bhi.s	AirCountdown_ReduceAir	; $0185F0
	bne.s	loc_018602	; $0185F2
	tst.b	$43(a0)	; $0185F4
	bne.s	loc_018602	; $0185F8
	moveq	#$31,d0	; $0185FA
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $0185FC
loc_018602:
	subq.b	#1,$36(a0)	; $018602
	bpl.s	AirCountdown_ReduceAir	; $018606
	move.b	$37(a0),$36(a0)	; $018608
	bset	#$7,$3A(a0)	; $01860E
	bra.s	AirCountdown_ReduceAir	; $018614
AirCountdown_WarnSound:
	tst.b	$43(a0)	; $018616
	bne.s	AirCountdown_ReduceAir	; $01861A
	moveq	#-$57,d0	; $01861C
	jsr	(loc_00160A).l	; $01861E
AirCountdown_ReduceAir:
	subq.b	#1,$2C(a2)	; $018624
	bcc.w	loc_0186AC	; $018628
	move.b	#$81,$2E(a2)	; $01862C
	move.w	#$3B,d0	; $018632
	jsr	(loc_00160A).l	; $018636
	move.b	#$A,$38(a0)	; $01863C
	move.w	#$1,$3A(a0)	; $018642
	move.w	#$78,$30(a0)	; $018648
	movea.l	a2,a1	; $01864E
	bsr.w	Player_ResetAirTimer	; $018650
	move.l	a0,-(a7)	; $018654
	movea.l	a2,a0	; $018656
	bsr.w	Player_TouchFloor	; $018658
	move.b	#$17,$20(a0)	; $01865C
	bset	#$1,$2A(a0)	; $018662
	bset	#$7,$A(a0)	; $018668
	move.w	#$0,$1A(a0)	; $01866E
	move.w	#$0,$18(a0)	; $018674
	move.w	#$0,$1C(a0)	; $01867A
	move.b	#$C,$5(a0)	; $018680
	movea.l	(a7)+,a0	; $018686
	cmpa.w	#$B000,a2	; $018688
	bne.s	locret_018694	; $01868C
	move.b	#$1,(DEFORM_LOCK).w	; $01868E
locret_018694:
	rts	; $018694
loc_018696:
	move.b	#$17,$20(a2)	; $018696
	subq.w	#1,$30(a0)	; $01869C
	bne.s	loc_0186AA	; $0186A0
	move.b	#$6,$5(a2)	; $0186A2
	rts	; $0186A8
loc_0186AA:
	bra.s	loc_0186AE	; $0186AA
loc_0186AC:
	bra.s	AirCountdown_MakeItem	; $0186AC
loc_0186AE:
	tst.w	$3A(a0)	; $0186AE
	beq.w	locret_01879A	; $0186B2
	subq.w	#1,$3E(a0)	; $0186B6
	bpl.w	locret_01879A	; $0186BA
AirCountdown_MakeItem:
	jsr	(loc_001FAE).l	; $0186BE
	andi.w	#$F,d0	; $0186C4
	addq.w	#8,d0	; $0186C8
	move.w	d0,$3E(a0)	; $0186CA
	jsr	(Create_New_Sprite_01B450).l	; $0186CE
	bne.w	locret_01879A	; $0186D4
	move.l	(a0),(a1)	; $0186D8
	move.w	$10(a2),$10(a1)	; $0186DA
	moveq	#$6,d0	; $0186E0
	btst	#$0,$2A(a2)	; $0186E2
	beq.s	loc_0186F2	; $0186E8
	neg.w	d0	; $0186EA
	move.b	#$40,$26(a1)	; $0186EC
loc_0186F2:
	add.w	d0,$10(a1)	; $0186F2
	move.w	$14(a2),$14(a1)	; $0186F6
	move.l	$40(a0),$40(a1)	; $0186FC
	move.b	#$6,$2C(a1)	; $018702
	tst.w	$30(a0)	; $018708
	beq.w	loc_018744	; $01870C
	andi.w	#$7,$3E(a0)	; $018710
	addi.w	#$0,$3E(a0)	; $018716
	move.w	$14(a2),d0	; $01871C
	subi.w	#$C,d0	; $018720
	move.w	d0,$14(a1)	; $018724
	jsr	(loc_001FAE).l	; $018728
	move.b	d0,$26(a1)	; $01872E
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $018732
	andi.b	#$3,d0	; $018736
	bne.s	loc_018790	; $01873A
	move.b	#$E,$2C(a1)	; $01873C
	bra.s	loc_018790	; $018742
loc_018744:
	btst	#$7,$3A(a0)	; $018744
	beq.s	loc_018790	; $01874A
	moveq	#$0,d2	; $01874C
	move.b	$2C(a2),d2	; $01874E
	cmpi.b	#$C,d2	; $018752
	bcc.s	loc_018790	; $018756
	lsr.w	#1,d2	; $018758
	jsr	(loc_001FAE).l	; $01875A
	andi.w	#$3,d0	; $018760
	bne.s	loc_018778	; $018764
	bset	#$6,$3A(a0)	; $018766
	bne.s	loc_018790	; $01876C
	move.b	d2,$2C(a1)	; $01876E
	move.w	#$1C,$3C(a1)	; $018772
loc_018778:
	tst.b	$38(a0)	; $018778
	bne.s	loc_018790	; $01877C
	bset	#$6,$3A(a0)	; $01877E
	bne.s	loc_018790	; $018784
	move.b	d2,$2C(a1)	; $018786
	move.w	#$1C,$3C(a1)	; $01878A
loc_018790:
	subq.b	#1,$38(a0)	; $018790
	bpl.s	locret_01879A	; $018794
	clr.w	$3A(a0)	; $018796
locret_01879A:
	rts	; $01879A
Player_ResetAirTimer:
	cmpi.b	#$C,$2C(a1)	; $01879C
	bhi.s	loc_0187D6	; $0187A2
	cmpa.w	#$B000,a1	; $0187A4
	bne.s	loc_0187D6	; $0187A8
	move.w	(CURRENT_MUSIC).w,d0	; $0187AA
	btst	#$1,$2B(a1)	; $0187AE
	beq.s	loc_0187BA	; $0187B4
	move.w	#$2C,d0	; $0187B6
loc_0187BA:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $0187BA
	beq.w	loc_0187C6	; $0187BE
	move.w	#$2C,d0	; $0187C2
loc_0187C6:
	tst.b	(BOSS_FLAG).w	; $0187C6
	beq.s	loc_0187D0	; $0187CA
	move.w	#$18,d0	; $0187CC
loc_0187D0:
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $0187D0
loc_0187D6:
	move.b	#$1E,$2C(a1)	; $0187D6
	rts	; $0187DC
Ani_AirCountdown:
	dc.b $00,$1E,$00,$27,$00,$30,$00,$39,$00,$42,$00,$4B,$00,$54,$00,$59	; $0187DE data
	dc.b $00,$61,$00,$69,$00,$71,$00,$79,$00,$81,$00,$89,$00,$8B	; $0187EE data
byte_0187FC:
	dc.b $05,$00,$01,$02,$03,$04,$09,$0D,$FC	; $0187FC data
byte_018805:
	dc.b $05,$00,$01,$02,$03,$04,$0C,$12,$FC	; $018805 data
byte_01880E:
	dc.b $05,$00,$01,$02,$03,$04,$0C,$11,$FC	; $01880E data
byte_018817:
	dc.b $05,$00,$01,$02,$03,$04,$0B,$10,$FC	; $018817 data
byte_018820:
	dc.b $05,$00,$01,$02,$03,$04,$0C,$0F,$FC	; $018820 data
byte_018829:
	dc.b $05,$00,$01,$02,$03,$04,$0A,$0E,$FC	; $018829 data
byte_018832:
	dc.b $0E,$00,$01,$02,$FC	; $018832 data
byte_018837:
	dc.b $07,$16,$0D,$16,$0D,$16,$0D,$FC	; $018837 data
byte_01883F:
	dc.b $07,$16,$12,$16,$12,$16,$12,$FC	; $01883F data
byte_018847:
	dc.b $07,$16,$11,$16,$11,$16,$11,$FC	; $018847 data
byte_01884F:
	dc.b $07,$16,$10,$16,$10,$16,$10,$FC	; $01884F data
byte_018857:
	dc.b $07,$16,$0F,$16,$0F,$16,$0F,$FC	; $018857 data
byte_01885F:
	dc.b $07,$16,$0E,$16,$0E,$16,$0E,$FC	; $01885F data
byte_018867:
	dc.b $0E,$FC	; $018867 data
byte_018869:
	dc.b $0E,$01,$02,$03,$04,$FC,$00	; $018869 data
Obj_S2Shield:
	moveq	#$0,d0	; $018870
	move.b	$5(a0),d0	; $018872
	move.w	Obj_S2Shield_Index(pc,d0.w),d1	; $018876
	jmp	Obj_S2Shield_Index(pc,d1.w)	; $01887A
Obj_S2Shield_Index:
	dc.w Obj_S2Shield_Init-Obj_S2Shield_Index	; $01887E
	dc.w Obj_S2Shield_Main-Obj_S2Shield_Index	; $018880
Obj_S2Shield_Init:
	addq.b	#2,$5(a0)	; $018882
	move.l	#$18B4C,$C(a0)	; $018886
	move.b	#$4,$4(a0)	; $01888E
	move.w	#$80,$8(a0)	; $018894
	move.b	#$18,$7(a0)	; $01889A
	move.w	#$79C,$A(a0)	; $0188A0
Obj_S2Shield_Main:
	movea.w	$42(a0),a2	; $0188A6
	btst	#$1,$2B(a2)	; $0188AA
	bne.s	locret_0188F0	; $0188B0
	btst	#$0,$2B(a2)	; $0188B2
	beq.s	Obj_S2Shield_Destroy	; $0188B8
	move.w	$10(a2),$10(a0)	; $0188BA
	move.w	$14(a2),$14(a0)	; $0188C0
	move.b	$2A(a2),$2A(a0)	; $0188C6
	andi.w	#$7FFF,$A(a0)	; $0188CC
	tst.w	$A(a2)	; $0188D2
	bpl.s	Obj_S2Shield_Display	; $0188D6
	ori.w	#$8000,$A(a0)	; $0188D8
Obj_S2Shield_Display:
	lea	(Ani_S2Shield).l,a1	; $0188DE
	jsr	(Animate_Sprite_01A5E4).l	; $0188E4
	jmp	(Draw_Sprite_01A5CE).l	; $0188EA
locret_0188F0:
	rts	; $0188F0
Obj_S2Shield_Destroy:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0188F2
	dc.b $00,$01,$8A,$F7,$00,$0B,$00,$01,$8B,$0C,$16,$0D,$00,$01,$8B,$25	; $0188F8 data
	dc.b $2C,$0D	; $018908 data
Obj_Invincibility:
	move.l	#$348D22,d1	; $01890A
	move.w	#$F380,d2	; $018910
	move.w	#$200,d3	; $018914
	jsr	(Process_DMA_Queue).l	; $018918
	moveq	#$0,d2	; $01891E
	lea	Obj_S2Shield_Destroy(pc),a2	; $018920
	lea	(a0),a1	; $018924
	moveq	#$3,d1	; $018926
loc_018928:
	move.l	#Obj_17670,(a1)	; $018928
	move.l	#$18BF4,$C(a1)	; $01892E
	move.w	#$79C,$A(a1)	; $018936
	move.w	#$80,$8(a1)	; $01893C
	move.b	#$4,$4(a1)	; $018942
	bset	#$6,$4(a1)	; $018948
	move.b	#$10,$7(a1)	; $01894E
	move.w	#$2,$16(a1)	; $018954
	move.w	$42(a0),$42(a1)	; $01895A
	move.b	d2,$36(a1)	; $018960
	addq.w	#1,d2	; $018964
	move.l	(a2)+,$30(a1)	; $018966
	move.w	(a2)+,$34(a1)	; $01896A
	lea	$4A(a1),a1	; $01896E
	dbf	d1,loc_018928	; $018972
	move.l	#loc_018982,(a0)	; $018976
	move.b	#$4,$34(a0)	; $01897C
loc_018982:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $018982
	bne.w	Delete_Current_Sprite_01A5BE	; $018986
	movea.w	$42(a0),a1	; $01898A
	btst	#$1,$2B(a1)	; $01898E
	beq.w	Delete_Current_Sprite_01A5BE	; $018994
	move.w	$10(a1),d0	; $018998
	move.w	d0,$10(a0)	; $01899C
	move.w	$14(a1),d1	; $0189A0
	move.w	d1,$14(a0)	; $0189A4
	lea	$18(a0),a2	; $0189A8
	lea	byte_018AEA(pc),a3	; $0189AC
	moveq	#$0,d5	; $0189B0
loc_0189B2:
	move.w	$38(a0),d2	; $0189B2
	move.b	$0(a3,d2.w),d5	; $0189B6
	bpl.s	loc_0189C2	; $0189BA
	clr.w	$38(a0)	; $0189BC
	bra.s	loc_0189B2	; $0189C0
loc_0189C2:
	addq.w	#1,$38(a0)	; $0189C2
	lea	word_018AAA(pc),a6	; $0189C6
	move.b	$34(a0),d6	; $0189CA
	jsr	sub_018A94(pc)	; $0189CE
	move.w	d2,(a2)+	; $0189D2
	move.w	d3,(a2)+	; $0189D4
	move.w	d5,(a2)+	; $0189D6
	addi.w	#$20,d6	; $0189D8
	jsr	sub_018A94(pc)	; $0189DC
	move.w	d2,(a2)+	; $0189E0
	move.w	d3,(a2)+	; $0189E2
	move.w	d5,(a2)+	; $0189E4
	moveq	#$12,d0	; $0189E6
	btst	#$0,$2A(a1)	; $0189E8
	beq.s	loc_0189F2	; $0189EE
	neg.w	d0	; $0189F0
loc_0189F2:
	add.b	d0,$34(a0)	; $0189F2
	bra.w	Draw_Sprite_01A5CE	; $0189F6
Obj_17670:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $0189FA
	bne.w	Delete_Current_Sprite_01A5BE	; $0189FE
	movea.w	$42(a0),a1	; $018A02
	btst	#$1,$2B(a1)	; $018A06
	beq.w	Delete_Current_Sprite_01A5BE	; $018A0C
	lea	(POS_TABLE_INDEX).w,a5	; $018A10
	lea	(POS_TABLE).w,a6	; $018A14
	move.b	$36(a0),d1	; $018A18
	lsl.b	#2,d1	; $018A1C
	move.w	d1,d2	; $018A1E
	add.w	d1,d1	; $018A20
	add.w	d2,d1	; $018A22
	move.w	(a5),d0	; $018A24
	sub.b	d1,d0	; $018A26
	lea	$0(a6,d0.w),a2	; $018A28
	move.w	(a2)+,d0	; $018A2C
	move.w	(a2)+,d1	; $018A2E
	move.w	d0,$10(a0)	; $018A30
	move.w	d1,$14(a0)	; $018A34
	lea	$18(a0),a2	; $018A38
	movea.l	$30(a0),a3	; $018A3C
loc_018A40:
	move.w	$38(a0),d2	; $018A40
	move.b	$0(a3,d2.w),d5	; $018A44
	bpl.s	loc_018A50	; $018A48
	clr.w	$38(a0)	; $018A4A
	bra.s	loc_018A40	; $018A4E
loc_018A50:
	swap	d5	; $018A50
	add.b	$35(a0),d2	; $018A52
	move.b	$0(a3,d2.w),d5	; $018A56
	addq.w	#1,$38(a0)	; $018A5A
	lea	word_018AAA(pc),a6	; $018A5E
	move.b	$34(a0),d6	; $018A62
	jsr	sub_018A94(pc)	; $018A66
	move.w	d2,(a2)+	; $018A6A
	move.w	d3,(a2)+	; $018A6C
	move.w	d5,(a2)+	; $018A6E
	addi.w	#$20,d6	; $018A70
	swap	d5	; $018A74
	jsr	sub_018A94(pc)	; $018A76
	move.w	d2,(a2)+	; $018A7A
	move.w	d3,(a2)+	; $018A7C
	move.w	d5,(a2)+	; $018A7E
	moveq	#$2,d0	; $018A80
	btst	#$0,$2A(a1)	; $018A82
	beq.s	loc_018A8C	; $018A88
	neg.w	d0	; $018A8A
loc_018A8C:
	add.b	d0,$34(a0)	; $018A8C
	bra.w	Draw_Sprite_01A5CE	; $018A90
sub_018A94:
	andi.w	#$3E,d6	; $018A94
	move.b	$0(a6,d6.w),d2	; $018A98
	move.b	$1(a6,d6.w),d3	; $018A9C
	ext.w	d2	; $018AA0
	ext.w	d3	; $018AA2
	add.w	d0,d2	; $018AA4
	add.w	d1,d3	; $018AA6
	rts	; $018AA8
word_018AAA:
	dc.b $0F,$00,$0F,$03,$0E,$06,$0D,$08,$0B,$0B,$08,$0D,$06,$0E,$03,$0F	; $018AAA data
	dc.b $00,$10,$FC,$0F,$F9,$0E,$F7,$0D,$F4,$0B,$F2,$08,$F1,$06,$F0,$03	; $018ABA data
	dc.b $F0,$00,$F0,$FC,$F1,$F9,$F2,$F7,$F4,$F4,$F7,$F2,$F9,$F1,$FC,$F0	; $018ACA data
	dc.b $FF,$F0,$03,$F0,$06,$F1,$08,$F2,$0B,$F4,$0D,$F7,$0E,$F9,$0F,$FC	; $018ADA data
byte_018AEA:
	dc.b $08,$05,$07,$06,$06,$07,$05,$08,$06,$07,$07,$06,$FF	; $018AEA data
byte_018AF7:
	dc.b $08,$07,$06,$05,$04,$03,$04,$05,$06,$07,$FF,$03,$04,$05,$06,$07	; $018AF7 data
	dc.b $08,$07,$06,$05,$04	; $018B07 data
byte_018B0C:
	dc.b $08,$07,$06,$05,$04,$03,$02,$03,$04,$05,$06,$07,$FF,$02,$03,$04	; $018B0C data
	dc.b $05,$06,$07,$08,$07,$06,$05,$04,$03	; $018B1C data
byte_018B25:
	dc.b $07,$06,$05,$04,$03,$02,$01,$02,$03,$04,$05,$06,$FF,$01,$02,$03	; $018B25 data
	dc.b $04,$05,$06,$07,$06,$05,$04,$03,$02	; $018B35 data
Ani_S2Shield:
	dc.b $00,$02	; $018B3E data
byte_018B40:
	dc.b $00,$05,$00,$05,$01,$05,$02,$05,$03,$05,$04,$FF	; $018B40 data
Map_S2Shield:
	dc.b $00,$0C,$00,$26,$00,$40,$00,$5A,$00,$74,$00,$8E	; $018B4C data
word_018B58:
	dc.b $00,$04,$F0,$05,$00,$00,$FF,$F0,$F0,$05,$08,$00,$00,$00,$00,$05	; $018B58 data
	dc.b $10,$00,$FF,$F0,$00,$05,$18,$00,$00,$00	; $018B68 data
word_018B72:
	dc.b $00,$04,$F0,$05,$00,$04,$FF,$F0,$F0,$05,$08,$04,$00,$00,$00,$05	; $018B72 data
	dc.b $10,$04,$FF,$F0,$00,$05,$18,$04,$00,$00	; $018B82 data
word_018B8C:
	dc.b $00,$04,$F0,$05,$00,$08,$FF,$F0,$F0,$05,$08,$08,$00,$00,$00,$05	; $018B8C data
	dc.b $10,$08,$FF,$F0,$00,$05,$18,$08,$00,$00	; $018B9C data
word_018BA6:
	dc.b $00,$04,$F0,$05,$00,$0C,$FF,$F0,$F0,$05,$08,$0C,$00,$00,$00,$05	; $018BA6 data
	dc.b $10,$0C,$FF,$F0,$00,$05,$18,$0C,$00,$00	; $018BB6 data
word_018BC0:
	dc.b $00,$04,$F0,$05,$00,$10,$FF,$F0,$F0,$05,$08,$10,$00,$00,$00,$05	; $018BC0 data
	dc.b $10,$10,$FF,$F0,$00,$05,$18,$10,$00,$00	; $018BD0 data
word_018BDA:
	dc.b $00,$04,$E0,$0B,$00,$14,$FF,$E8,$E0,$0B,$08,$14,$00,$00,$00,$0B	; $018BDA data
	dc.b $10,$14,$FF,$E8,$00,$0B,$18,$14,$00,$00	; $018BEA data
Map_Invincibility:
	dc.b $00,$12,$00,$14,$00,$1C,$00,$24,$00,$2C,$00,$34,$00,$3C,$00,$44	; $018BF4 data
	dc.b $00,$4C	; $018C04 data
word_018C06:
	dc.b $00,$00	; $018C06 data
word_018C08:
	dc.b $00,$01,$F8,$00,$00,$00,$FF,$FC	; $018C08 data
word_018C10:
	dc.b $00,$01,$F8,$00,$00,$01,$FF,$FC	; $018C10 data
word_018C18:
	dc.b $00,$01,$F8,$01,$00,$02,$FF,$FC	; $018C18 data
word_018C20:
	dc.b $00,$01,$F8,$01,$00,$04,$FF,$FC	; $018C20 data
word_018C28:
	dc.b $00,$01,$F8,$01,$00,$06,$FF,$FC	; $018C28 data
word_018C30:
	dc.b $00,$01,$F8,$05,$00,$08,$FF,$F8	; $018C30 data
word_018C38:
	dc.b $00,$01,$F8,$05,$00,$0C,$FF,$F8	; $018C38 data
word_018C40:
	dc.b $00,$01,$F0,$0F,$00,$10,$FF,$F0	; $018C40 data
Obj_DashDust:
	moveq	#$0,d0	; $018C48
	move.b	$5(a0),d0	; $018C4A
	move.w	off_018C56(pc,d0.w),d1	; $018C4E
	jmp	off_018C56(pc,d1.w)	; $018C52
off_018C56:
	dc.w loc_018C5E-off_018C56	; $018C56
	dc.w loc_018CB4-off_018C56	; $018C58
	dc.w loc_018DA6-off_018C56	; $018C5A
	dc.w loc_018DAA-off_018C56	; $018C5C
loc_018C5E:
	addq.b	#2,$5(a0)	; $018C5E
	move.l	#$18ECA,$C(a0)	; $018C62
	ori.b	#$4,$4(a0)	; $018C6A
	move.w	#$80,$8(a0)	; $018C70
	move.b	#$10,$7(a0)	; $018C76
	move.w	#$7E0,$A(a0)	; $018C7C
	move.w	#$B000,$42(a0)	; $018C82
	move.w	#$FC00,$40(a0)	; $018C88
	cmpa.w	#$CC54,a0	; $018C8E
	beq.s	loc_018CB4	; $018C92
	move.b	#$1,$38(a0)	; $018C94
	cmpi.w	#$2,(PLAYER_MODE).w	; $018C9A
	beq.s	loc_018CB4	; $018CA0
	move.w	#$7F0,$A(a0)	; $018CA2
	move.w	#$B04A,$42(a0)	; $018CA8
	move.w	#$FE00,$40(a0)	; $018CAE
loc_018CB4:
	movea.w	$42(a0),a2	; $018CB4
	moveq	#$0,d0	; $018CB8
	move.b	$20(a0),d0	; $018CBA
	add.w	d0,d0	; $018CBE
	move.w	off_018CC8(pc,d0.w),d1	; $018CC0
	jmp	off_018CC8(pc,d1.w)	; $018CC4
off_018CC8:
	dc.w loc_018D88-off_018CC8	; $018CC8
	dc.w loc_018CD2-off_018CC8	; $018CCA
	dc.w loc_018D2A-off_018CC8	; $018CCC
	dc.w loc_018D80-off_018CC8	; $018CCE
	dc.w loc_018CF6-off_018CC8	; $018CD0
loc_018CD2:
	move.w	(WATER_LEVEL).w,$14(a0)	; $018CD2
	tst.b	$21(a0)	; $018CD8
	bne.w	loc_018D88	; $018CDC
	move.w	$10(a2),$10(a0)	; $018CE0
	move.b	#$0,$2A(a0)	; $018CE6
	andi.w	#$7FFF,$A(a0)	; $018CEC
	bra.w	loc_018D88	; $018CF2
loc_018CF6:
	tst.b	$21(a0)	; $018CF6
	bne.s	loc_018D0E	; $018CFA
	move.w	$10(a2),$10(a0)	; $018CFC
	move.b	#$0,$2A(a0)	; $018D02
	andi.w	#$7FFF,$A(a0)	; $018D08
loc_018D0E:
	lea	(Ani_DashSplashDrown).l,a1	; $018D0E
	jsr	(Animate_Sprite_01A5E4).l	; $018D14
	move.l	#$1EA546,d6	; $018D1A
	bsr.w	SplashDrown_Load_DPLC	; $018D20
	jmp	(Draw_Sprite_01A5CE).l	; $018D24
loc_018D2A:
	cmpi.b	#$C,$2C(a2)	; $018D2A
	bcs.w	loc_018D9E	; $018D30
	cmpi.b	#$4,$5(a2)	; $018D34
	bcc.s	loc_018D9E	; $018D3A
	tst.b	$3D(a2)	; $018D3C
	beq.s	loc_018D9E	; $018D40
	move.w	$10(a2),$10(a0)	; $018D42
	move.w	$14(a2),$14(a0)	; $018D48
	move.b	$2A(a2),$2A(a0)	; $018D4E
	andi.b	#$1,$2A(a0)	; $018D54
	tst.b	$38(a0)	; $018D5A
	beq.s	loc_018D66	; $018D5E
	subi.w	#$4,$14(a0)	; $018D60
loc_018D66:
	tst.b	$21(a0)	; $018D66
	bne.s	loc_018D88	; $018D6A
	andi.w	#$7FFF,$A(a0)	; $018D6C
	tst.w	$A(a2)	; $018D72
	bpl.s	loc_018D88	; $018D76
	ori.w	#$8000,$A(a0)	; $018D78
	bra.s	loc_018D88	; $018D7E
loc_018D80:
	cmpi.b	#$C,$2C(a2)	; $018D80
	bcs.s	loc_018D9E	; $018D86
loc_018D88:
	lea	(Ani_DashSplashDrown).l,a1	; $018D88
	jsr	(Animate_Sprite_01A5E4).l	; $018D8E
	bsr.w	DashDust_Load_DPLC	; $018D94
	jmp	(Draw_Sprite_01A5CE).l	; $018D98
loc_018D9E:
	move.b	#$0,$20(a0)	; $018D9E
	rts	; $018DA4
loc_018DA6:
	bra.w	Delete_Current_Sprite_01A5BE	; $018DA6
loc_018DAA:
	movea.w	$42(a0),a2	; $018DAA
	cmpi.b	#$D,$20(a2)	; $018DAE
	beq.s	loc_018DC4	; $018DB4
	move.b	#$2,$5(a0)	; $018DB6
	move.b	#$0,$36(a0)	; $018DBC
	rts	; $018DC2
loc_018DC4:
	subq.b	#1,$36(a0)	; $018DC4
	bpl.s	loc_018E3C	; $018DC8
	move.b	#$3,$36(a0)	; $018DCA
	bsr.w	Create_New_Sprite_01B450	; $018DD0
	bne.s	loc_018E3C	; $018DD4
	move.l	(a0),(a1)	; $018DD6
	move.w	$10(a2),$10(a1)	; $018DD8
	move.w	$14(a2),$14(a1)	; $018DDE
	addi.w	#$10,$14(a1)	; $018DE4
	tst.b	$38(a0)	; $018DEA
	beq.s	loc_018DF6	; $018DEE
	subi.w	#$4,$14(a1)	; $018DF0
loc_018DF6:
	move.b	#$0,$2A(a1)	; $018DF6
	move.b	#$3,$20(a1)	; $018DFC
	addq.b	#2,$5(a1)	; $018E02
	move.l	$C(a0),$C(a1)	; $018E06
	move.b	$4(a0),$4(a1)	; $018E0C
	move.w	#$80,$8(a1)	; $018E12
	move.b	#$4,$7(a1)	; $018E18
	move.w	$A(a0),$A(a1)	; $018E1E
	move.w	$42(a0),$42(a1)	; $018E24
	andi.w	#$7FFF,$A(a1)	; $018E2A
	tst.w	$A(a2)	; $018E30
	bpl.s	loc_018E3C	; $018E34
	ori.w	#$8000,$A(a1)	; $018E36
loc_018E3C:
	bsr.s	DashDust_Load_DPLC	; $018E3C
	rts	; $018E3E
DashDust_Load_DPLC:
	move.l	#$349122,d6	; $018E40
SplashDrown_Load_DPLC:
	moveq	#$0,d0	; $018E46
	move.b	$22(a0),d0	; $018E48
	cmp.b	$34(a0),d0	; $018E4C
	beq.s	locret_018E94	; $018E50
	move.b	d0,$34(a0)	; $018E52
	lea	(DPLC_DashSplashDrown).l,a2	; $018E56
	add.w	d0,d0	; $018E5C
	adda.w	$0(a2,d0.w),a2	; $018E5E
	move.w	(a2)+,d5	; $018E62
	subq.w	#1,d5	; $018E64
	bmi.s	locret_018E94	; $018E66
	move.w	$40(a0),d4	; $018E68
loc_018E6C:
	moveq	#$0,d1	; $018E6C
	move.w	(a2)+,d1	; $018E6E
	move.w	d1,d3	; $018E70
	lsr.w	#8,d3	; $018E72
	andi.w	#$F0,d3	; $018E74
	addi.w	#$10,d3	; $018E78
	andi.w	#$FFF,d1	; $018E7C
	lsl.l	#5,d1	; $018E80
	add.l	d6,d1	; $018E82
	move.w	d4,d2	; $018E84
	add.w	d3,d4	; $018E86
	add.w	d3,d4	; $018E88
	jsr	(Process_DMA_Queue).l	; $018E8A
	dbf	d5,loc_018E6C	; $018E90
locret_018E94:
	rts	; $018E94
Ani_DashSplashDrown:
	dc.b $00,$0A,$00,$0D,$00,$19,$00,$22,$00,$28	; $018E96 data
byte_018EA0:
	dc.b $1F,$00,$FF	; $018EA0 data
byte_018EA3:
	dc.b $03,$01,$02,$03,$04,$05,$06,$07,$08,$09,$FD,$00	; $018EA3 data
byte_018EAF:
	dc.b $01,$0A,$0B,$0C,$0D,$0E,$0F,$10,$FF	; $018EAF data
byte_018EB8:
	dc.b $03,$11,$12,$13,$14,$FC	; $018EB8 data
byte_018EBE:
	dc.b $05,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$FD,$00,$00	; $018EBE data
Map_DashDust:
	dc.b $00,$3C,$00,$3E,$00,$46,$00,$4E,$00,$56,$00,$5E,$00,$66,$00,$6E	; $018ECA data
	dc.b $00,$76,$00,$7E,$00,$86,$00,$8E,$00,$96,$00,$9E,$00,$A6,$00,$AE	; $018EDA data
	dc.b $00,$B6,$00,$BE,$00,$C6,$00,$CE,$00,$D6,$00,$3C,$00,$DE,$00,$E6	; $018EEA data
	dc.b $00,$E6,$00,$E6,$00,$E6,$00,$E6,$00,$E6,$00,$E6	; $018EFA data
word_018F06:
	dc.b $00,$00	; $018F06 data
word_018F08:
	dc.b $00,$01,$F2,$09,$00,$00,$FF,$F0	; $018F08 data
word_018F10:
	dc.b $00,$01,$E2,$0F,$00,$00,$FF,$F0	; $018F10 data
word_018F18:
	dc.b $00,$01,$E2,$0F,$00,$00,$FF,$F0	; $018F18 data
word_018F20:
	dc.b $00,$01,$E2,$0F,$00,$00,$FF,$F0	; $018F20 data
word_018F28:
	dc.b $00,$01,$E2,$0F,$00,$00,$FF,$F0	; $018F28 data
word_018F30:
	dc.b $00,$01,$EA,$0E,$00,$00,$FF,$F0	; $018F30 data
word_018F38:
	dc.b $00,$01,$F2,$0D,$00,$00,$FF,$F0	; $018F38 data
word_018F40:
	dc.b $00,$01,$FA,$0C,$00,$00,$FF,$F0	; $018F40 data
word_018F48:
	dc.b $00,$01,$FA,$0C,$00,$00,$FF,$F0	; $018F48 data
word_018F50:
	dc.b $00,$01,$04,$0D,$00,$00,$FF,$E0	; $018F50 data
word_018F58:
	dc.b $00,$01,$04,$0D,$00,$00,$FF,$E0	; $018F58 data
word_018F60:
	dc.b $00,$01,$04,$0D,$00,$00,$FF,$E0	; $018F60 data
word_018F68:
	dc.b $00,$01,$FC,$0E,$00,$00,$FF,$E0	; $018F68 data
word_018F70:
	dc.b $00,$01,$FC,$0E,$00,$00,$FF,$E0	; $018F70 data
word_018F78:
	dc.b $00,$01,$FC,$0E,$00,$00,$FF,$E0	; $018F78 data
word_018F80:
	dc.b $00,$01,$FC,$0E,$00,$00,$FF,$E0	; $018F80 data
word_018F88:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $018F88 data
word_018F90:
	dc.b $00,$01,$F8,$05,$00,$04,$FF,$F8	; $018F90 data
word_018F98:
	dc.b $00,$01,$F8,$05,$00,$08,$FF,$F8	; $018F98 data
word_018FA0:
	dc.b $00,$01,$F8,$05,$00,$0C,$FF,$F8	; $018FA0 data
word_018FA8:
	dc.b $00,$01,$E8,$0E,$00,$00,$FF,$F0	; $018FA8 data
word_018FB0:
	dc.b $00,$01,$E0,$0F,$00,$00,$FF,$F0	; $018FB0 data
DPLC_DashSplashDrown:
	dc.b $00,$3C,$00,$3E,$00,$42,$00,$46,$00,$4A,$00,$4E,$00,$52,$00,$56	; $018FB8 data
	dc.b $00,$5A,$00,$5E,$00,$62,$00,$66,$00,$6A,$00,$6E,$00,$72,$00,$76	; $018FC8 data
	dc.b $00,$7A,$00,$7E,$00,$7E,$00,$7E,$00,$7E,$00,$80,$00,$84,$00,$88	; $018FD8 data
	dc.b $00,$8C,$00,$90,$00,$94,$00,$98,$00,$9C,$00,$A0	; $018FE8 data
word_018FF4:
	dc.b $00,$00	; $018FF4 data
word_018FF6:
	dc.b $00,$01,$50,$00	; $018FF6 data
word_018FFA:
	dc.b $00,$01,$F0,$06	; $018FFA data
word_018FFE:
	dc.b $00,$01,$F0,$16	; $018FFE data
word_019002:
	dc.b $00,$01,$F0,$26	; $019002 data
word_019006:
	dc.b $00,$01,$F0,$36	; $019006 data
word_01900A:
	dc.b $00,$01,$B0,$46	; $01900A data
word_01900E:
	dc.b $00,$01,$70,$52	; $01900E data
word_019012:
	dc.b $00,$01,$30,$5A	; $019012 data
word_019016:
	dc.b $00,$01,$30,$5E	; $019016 data
word_01901A:
	dc.b $00,$01,$70,$62	; $01901A data
word_01901E:
	dc.b $00,$01,$70,$6A	; $01901E data
word_019022:
	dc.b $00,$01,$70,$72	; $019022 data
word_019026:
	dc.b $00,$01,$B0,$7A	; $019026 data
word_01902A:
	dc.b $00,$01,$B0,$86	; $01902A data
word_01902E:
	dc.b $00,$01,$B0,$92	; $01902E data
word_019032:
	dc.b $00,$01,$B0,$9E	; $019032 data
word_019036:
	dc.b $00,$00	; $019036 data
word_019038:
	dc.b $00,$01,$F0,$AA	; $019038 data
word_01903C:
	dc.b $00,$01,$B0,$00	; $01903C data
word_019040:
	dc.b $00,$01,$F0,$0C	; $019040 data
word_019044:
	dc.b $00,$01,$F0,$1C	; $019044 data
word_019048:
	dc.b $00,$01,$F0,$2C	; $019048 data
word_01904C:
	dc.b $00,$01,$F0,$3C	; $01904C data
word_019050:
	dc.b $00,$01,$F0,$4C	; $019050 data
word_019054:
	dc.b $00,$01,$F0,$5C	; $019054 data
word_019058:
	dc.b $00,$01,$F0,$6C	; $019058 data
Obj_DashDust2P:
	moveq	#$0,d0	; $01905C
	move.b	$5(a0),d0	; $01905E
	move.w	off_01906A(pc,d0.w),d1	; $019062
	jmp	off_01906A(pc,d1.w)	; $019066
off_01906A:
	dc.w loc_019072-off_01906A	; $01906A
	dc.w loc_0190A8-off_01906A	; $01906C
	dc.w loc_019136-off_01906A	; $01906E
	dc.w loc_01913A-off_01906A	; $019070
loc_019072:
	addq.b	#2,$5(a0)	; $019072
	move.l	#$191E2,$C(a0)	; $019076
	ori.b	#$4,$4(a0)	; $01907E
	move.w	#$80,$8(a0)	; $019084
	move.b	#$10,$7(a0)	; $01908A
	move.w	#$7E0,$A(a0)	; $019090
	move.w	#$B000,$42(a0)	; $019096
	cmpa.w	#$CC54,a0	; $01909C
	beq.s	loc_0190A8	; $0190A0
	move.w	#$B04A,$42(a0)	; $0190A2
loc_0190A8:
	movea.w	$42(a0),a2	; $0190A8
	moveq	#$0,d0	; $0190AC
	move.b	$20(a0),d0	; $0190AE
	add.w	d0,d0	; $0190B2
	move.w	off_0190BC(pc,d0.w),d1	; $0190B4
	jmp	off_0190BC(pc,d1.w)	; $0190B8
off_0190BC:
	dc.w loc_0190C4-off_0190BC	; $0190BC
	dc.w loc_0190C4-off_0190BC	; $0190BE
	dc.w loc_0190CC-off_0190BC	; $0190C0
	dc.w loc_019114-off_0190BC	; $0190C2
loc_0190C4:
	move.b	#$0,$22(a0)	; $0190C4
	bra.s	loc_01911C	; $0190CA
loc_0190CC:
	cmpi.b	#$C,$2C(a2)	; $0190CC
	bcs.s	loc_01912E	; $0190D2
	cmpi.b	#$4,$5(a2)	; $0190D4
	bcc.s	loc_01912E	; $0190DA
	tst.b	$3D(a2)	; $0190DC
	beq.s	loc_01912E	; $0190E0
	move.w	$10(a2),$10(a0)	; $0190E2
	move.w	$14(a2),$14(a0)	; $0190E8
	move.b	$2A(a2),$2A(a0)	; $0190EE
	andi.b	#$1,$2A(a0)	; $0190F4
	tst.b	$21(a0)	; $0190FA
	bne.s	loc_01911C	; $0190FE
	andi.w	#$7FFF,$A(a0)	; $019100
	tst.w	$A(a2)	; $019106
	bpl.s	loc_01911C	; $01910A
	ori.w	#$8000,$A(a0)	; $01910C
	bra.s	loc_01911C	; $019112
loc_019114:
	cmpi.b	#$C,$2C(a2)	; $019114
	bcs.s	loc_01912E	; $01911A
loc_01911C:
	lea	(Ani_DashDust2P).l,a1	; $01911C
	jsr	(Animate_Sprite_01A5E4).l	; $019122
	jmp	(Draw_Sprite_01A5CE).l	; $019128
loc_01912E:
	move.b	#$0,$20(a0)	; $01912E
	rts	; $019134
loc_019136:
	bra.w	Delete_Current_Sprite_01A5BE	; $019136
loc_01913A:
	movea.w	$42(a0),a2	; $01913A
	cmpi.b	#$D,$20(a2)	; $01913E
	beq.s	loc_019154	; $019144
	move.b	#$2,$5(a0)	; $019146
	move.b	#$0,$36(a0)	; $01914C
	rts	; $019152
loc_019154:
	move.b	#$0,$22(a0)	; $019154
	subq.b	#1,$36(a0)	; $01915A
	bpl.s	locret_0191C6	; $01915E
	move.b	#$3,$36(a0)	; $019160
	bsr.w	Create_New_Sprite_01B450	; $019166
	bne.s	locret_0191C6	; $01916A
	move.l	(a0),(a1)	; $01916C
	move.w	$10(a2),$10(a1)	; $01916E
	move.w	$14(a2),$14(a1)	; $019174
	addi.w	#$C,$14(a1)	; $01917A
	move.b	#$0,$2A(a1)	; $019180
	move.b	#$3,$20(a1)	; $019186
	addq.b	#2,$5(a1)	; $01918C
	move.l	$C(a0),$C(a1)	; $019190
	move.b	$4(a0),$4(a1)	; $019196
	move.w	#$80,$8(a1)	; $01919C
	move.b	#$4,$7(a1)	; $0191A2
	move.w	$A(a0),$A(a1)	; $0191A8
	move.w	$42(a0),$42(a1)	; $0191AE
	andi.w	#$7FFF,$A(a1)	; $0191B4
	tst.w	$A(a2)	; $0191BA
	bpl.s	locret_0191C6	; $0191BE
	ori.w	#$8000,$A(a1)	; $0191C0
locret_0191C6:
	rts	; $0191C6
Ani_DashDust2P:
	dc.b $00,$08,$00,$0B,$00,$0F,$00,$15	; $0191C8 data
byte_0191D0:
	dc.b $1F,$00,$FF	; $0191D0 data
byte_0191D3:
	dc.b $03,$00,$FD,$00	; $0191D3 data
byte_0191D7:
	dc.b $01,$01,$02,$03,$04,$FF	; $0191D7 data
byte_0191DD:
	dc.b $05,$05,$06,$07,$FC	; $0191DD data
Map_DashDust2P:
	dc.b $00,$10,$00,$12,$00,$1A,$00,$22,$00,$2A,$00,$32,$00,$3A,$00,$42	; $0191E2 data
word_0191F2:
	dc.b $00,$00	; $0191F2 data
word_0191F4:
	dc.b $00,$01,$04,$08,$00,$00,$FF,$EC	; $0191F4 data
word_0191FC:
	dc.b $00,$01,$04,$08,$00,$03,$FF,$EC	; $0191FC data
word_019204:
	dc.b $00,$01,$FC,$09,$00,$06,$FF,$EC	; $019204 data
word_01920C:
	dc.b $00,$01,$FC,$09,$00,$0C,$FF,$EC	; $01920C data
word_019214:
	dc.b $00,$01,$FC,$00,$00,$12,$FF,$FC	; $019214 data
word_01921C:
	dc.b $00,$01,$FC,$00,$00,$13,$FF,$FC	; $01921C data
word_019224:
	dc.b $00,$01,$FC,$00,$00,$14,$FF,$FC	; $019224 data
Obj_SuperSonic_Stars:
	move.l	#$34A862,d1	; $01922C
	move.w	#$F380,d2	; $019232
	move.w	#$1A0,d3	; $019236
	jsr	(Process_DMA_Queue).l	; $01923A
	move.l	#$193B4,$C(a0)	; $019240
	move.b	#$4,$4(a0)	; $019248
	move.w	#$80,$8(a0)	; $01924E
	move.b	#$18,$7(a0)	; $019254
	move.b	#$18,$6(a0)	; $01925A
	move.w	#$79C,$A(a0)	; $019260
	btst	#$7,($FFFFB00A).w	; $019266
	beq.s	loc_019274	; $01926C
	bset	#$7,$A(a0)	; $01926E
loc_019274:
	move.l	#loc_01927A,(a0)	; $019274
loc_01927A:
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01927A
	beq.w	loc_019306	; $01927E
	tst.b	$20(a0)	; $019282
	beq.s	loc_01928C	; $019286
	bsr.w	sub_01930C	; $019288
loc_01928C:
	tst.b	$34(a0)	; $01928C
	beq.s	loc_0192D6	; $019290
	subq.b	#1,$24(a0)	; $019292
	bpl.s	loc_0192BE	; $019296
	move.b	#$1,$24(a0)	; $019298
	addq.b	#1,$22(a0)	; $01929E
	cmpi.b	#$6,$22(a0)	; $0192A2
	bcs.s	loc_0192BE	; $0192A8
	move.b	#$0,$22(a0)	; $0192AA
	move.b	#$0,$34(a0)	; $0192B0
	move.b	#$1,$35(a0)	; $0192B6
	rts	; $0192BC
loc_0192BE:
	tst.b	$35(a0)	; $0192BE
	bne.s	loc_0192D0	; $0192C2
loc_0192C4:
	move.w	($FFFFB010).w,$10(a0)	; $0192C4
	move.w	($FFFFB014).w,$14(a0)	; $0192CA
loc_0192D0:
	jmp	(Draw_Sprite_01A5CE).l	; $0192D0
loc_0192D6:
	tst.b	($FFFFB02E).w	; $0192D6
	bne.s	loc_0192F8	; $0192DA
	move.w	($FFFFB01C).w,d0	; $0192DC
	bpl.s	loc_0192E4	; $0192E0
	neg.w	d0	; $0192E2
loc_0192E4:
	cmpi.w	#$800,d0	; $0192E4
	bcs.s	loc_0192F8	; $0192E8
	move.b	#$0,$22(a0)	; $0192EA
	move.b	#$1,$34(a0)	; $0192F0
	bra.s	loc_0192C4	; $0192F6
loc_0192F8:
	move.b	#$0,$34(a0)	; $0192F8
	move.b	#$0,$35(a0)	; $0192FE
	rts	; $019304
loc_019306:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $019306
sub_01930C:
	move.b	#$0,$20(a0)	; $01930C
	lea	(PLAYER_1).w,a2	; $019312
	moveq	#$F,d5	; $019316
	move.w	#$488,d4	; $019318
loc_01931C:
	bsr.w	Create_New_Sprite_01B450	; $01931C
	bne.w	locret_019394	; $019320
	move.l	#Obj_SuperSonic_Stars_Timer,(a1)	; $019324
	move.w	$10(a2),$10(a1)	; $01932A
	move.w	$14(a2),$14(a1)	; $019330
	move.l	#$193C0,$C(a1)	; $019336
	move.w	#$879C,$A(a1)	; $01933E
	move.b	#$84,$4(a1)	; $019344
	move.w	#$380,$8(a1)	; $01934A
	move.b	#$8,$7(a1)	; $019350
	move.b	#$8,$6(a1)	; $019356
	tst.w	d4	; $01935C
	bmi.s	loc_019384	; $01935E
	move.w	d4,d0	; $019360
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $019362
	move.w	d4,d2	; $019368
	lsr.w	#8,d2	; $01936A
	asl.w	d2,d0	; $01936C
	asl.w	d2,d1	; $01936E
	move.w	d0,d2	; $019370
	move.w	d1,d3	; $019372
	addi.b	#$10,d4	; $019374
	bcc.s	loc_019384	; $019378
	subi.w	#$80,d4	; $01937A
	bcc.s	loc_019384	; $01937E
	move.w	#$488,d4	; $019380
loc_019384:
	move.w	d2,$18(a1)	; $019384
	move.w	d3,$1A(a1)	; $019388
	neg.w	d2	; $01938C
	neg.w	d4	; $01938E
	dbf	d5,loc_01931C	; $019390
locret_019394:
	rts	; $019394
Obj_SuperSonic_Stars_Timer:
	tst.b	$4(a0)	; $019396
	bmi.s	loc_0193A2	; $01939A
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01939C
loc_0193A2:
	addq.b	#1,$22(a0)	; $0193A2
	andi.b	#$3,$22(a0)	; $0193A6
	bsr.w	MoveSprite2_01A5A4	; $0193AC
	bra.w	Draw_Sprite_01A5CE	; $0193B0
Map_SuperSonic_Stars:
	dc.b $00,$14,$00,$16,$00,$1E,$00,$38,$00,$1E,$00,$16	; $0193B4 data
Map_SuperSonic_Stars2:
	dc.b $00,$46,$00,$4E,$00,$46,$00,$56	; $0193C0 data
word_0193C8:
	dc.b $00,$00	; $0193C8 data
word_0193CA:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $0193CA data
word_0193D2:
	dc.b $00,$04,$F0,$05,$00,$04,$FF,$F0,$F0,$05,$08,$04,$00,$00,$00,$05	; $0193D2 data
	dc.b $10,$04,$FF,$F0,$00,$05,$18,$04,$00,$00	; $0193E2 data
word_0193EC:
	dc.b $00,$04,$E8,$0A,$00,$08,$FF,$E8,$E8,$0A,$08,$08,$00,$00,$00,$0A	; $0193EC data
	dc.b $10,$08,$FF,$E8,$00,$0A,$18,$08,$00,$00	; $0193FC data
word_019406:
	dc.b $00,$01,$FC,$00,$00,$11,$FF,$FC	; $019406 data
word_01940E:
	dc.b $00,$01,$F8,$05,$00,$12,$FF,$F8	; $01940E data
word_019416:
	dc.b $00,$01,$F8,$05,$00,$16,$FF,$F8	; $019416 data
Obj_InstaShield:
	move.l	#$19FE0,$C(a0)	; $01941E
	move.l	#$1A064,$3C(a0)	; $019426
	move.l	#$34ABA2,$38(a0)	; $01942E
	move.b	#$4,$4(a0)	; $019436
	move.w	#$80,$8(a0)	; $01943C
	move.b	#$18,$7(a0)	; $019442
	move.b	#$18,$6(a0)	; $019448
	move.w	#$79C,$A(a0)	; $01944E
	move.w	#$F380,$40(a0)	; $019454
	btst	#$7,($FFFFB00A).w	; $01945A
	beq.s	loc_019468	; $019460
	bset	#$7,$A(a0)	; $019462
loc_019468:
	move.w	#$1,$20(a0)	; $019468
	move.b	#$FF,$34(a0)	; $01946E
	move.l	#Obj_InstaShield_Main,(a0)	; $019474
Obj_InstaShield_Main:
	movea.w	$42(a0),a2	; $01947A
	btst	#$1,$2B(a2)	; $01947E
	bne.s	locret_0194E2	; $019484
	move.w	$10(a2),$10(a0)	; $019486
	move.w	$14(a2),$14(a0)	; $01948C
	move.b	$2A(a2),$2A(a0)	; $019492
	andi.b	#$1,$2A(a0)	; $019498
	andi.w	#$7FFF,$A(a0)	; $01949E
	tst.w	$A(a2)	; $0194A4
	bpl.s	loc_0194B0	; $0194A8
	ori.w	#$8000,$A(a0)	; $0194AA
loc_0194B0:
	lea	(Ani_InstaShield).l,a1	; $0194B0
	jsr	(Animate_Sprite_01A5E4).l	; $0194B6
	cmpi.b	#$7,$22(a0)	; $0194BC
	bne.s	loc_0194CA	; $0194C2
	move.b	#$2,$2F(a2)	; $0194C4
loc_0194CA:
	tst.b	$22(a0)	; $0194CA
	beq.s	loc_0194D8	; $0194CE
	cmpi.b	#$3,$22(a0)	; $0194D0
	bne.s	loc_0194DC	; $0194D6
loc_0194D8:
	bsr.w	PLCLoad_Shields	; $0194D8
loc_0194DC:
	jmp	(Draw_Sprite_01A5CE).l	; $0194DC
locret_0194E2:
	rts	; $0194E2
Obj_FireShield:
	move.l	#$199D6,$C(a0)	; $0194E4
	move.l	#$19BF6,$3C(a0)	; $0194EC
	move.l	#$34B222,$38(a0)	; $0194F4
	move.b	#$4,$4(a0)	; $0194FC
	move.w	#$80,$8(a0)	; $019502
	move.b	#$18,$7(a0)	; $019508
	move.b	#$18,$6(a0)	; $01950E
	move.w	#$79C,$A(a0)	; $019514
	move.w	#$F380,$40(a0)	; $01951A
	btst	#$7,($FFFFB00A).w	; $019520
	beq.s	loc_01952E	; $019526
	bset	#$7,$A(a0)	; $019528
loc_01952E:
	move.w	#$1,$20(a0)	; $01952E
	move.b	#$FF,$34(a0)	; $019534
	move.l	#Obj_FireShield_Main,(a0)	; $01953A
Obj_FireShield_Main:
	movea.w	$42(a0),a2	; $019540
	btst	#$1,$2B(a2)	; $019544
	bne.s	locret_0195C0	; $01954A
	cmpi.b	#$1C,$20(a2)	; $01954C
	beq.s	locret_0195C0	; $019552
	btst	#$0,$2B(a2)	; $019554
	beq.w	Obj_FireShield_Destroy	; $01955A
	btst	#$6,$2A(a2)	; $01955E
	bne.s	Obj_FireShield_DestroyUnderwater	; $019564
	move.w	$10(a2),$10(a0)	; $019566
	move.w	$14(a2),$14(a0)	; $01956C
	tst.b	$20(a0)	; $019572
	bne.s	loc_019596	; $019576
	move.b	$2A(a2),$2A(a0)	; $019578
	andi.b	#$1,$2A(a0)	; $01957E
	andi.w	#$7FFF,$A(a0)	; $019584
	tst.w	$A(a2)	; $01958A
	bpl.s	loc_019596	; $01958E
	ori.w	#$8000,$A(a0)	; $019590
loc_019596:
	lea	(Ani_FireShield).l,a1	; $019596
	jsr	(Animate_Sprite_01A5E4).l	; $01959C
	move.w	#$80,$8(a0)	; $0195A2
	cmpi.b	#$F,$22(a0)	; $0195A8
	bcs.s	loc_0195B6	; $0195AE
	move.w	#$200,$8(a0)	; $0195B0
loc_0195B6:
	bsr.w	PLCLoad_Shields	; $0195B6
	jmp	(Draw_Sprite_01A5CE).l	; $0195BA
locret_0195C0:
	rts	; $0195C0
Obj_FireShield_DestroyUnderwater:
	andi.b	#$8E,$2B(a2)	; $0195C2
	jsr	(Create_New_Sprite_01B450).l	; $0195C8
	bne.w	Obj_FireShield_Destroy	; $0195CE
	move.l	#Obj_FireShield_Dissipate,(a1)	; $0195D2
	move.w	$10(a0),$10(a1)	; $0195D8
	move.w	$14(a0),$14(a1)	; $0195DE
Obj_FireShield_Destroy:
	andi.b	#$8E,$2B(a2)	; $0195E4
	move.l	#Obj_InstaShield,(a0)	; $0195EA
	rts	; $0195F0
Obj_LightningShield:
	move.l	#$34E402,d1	; $0195F2
	move.w	#$F760,d2	; $0195F8
	move.w	#$50,d3	; $0195FC
	jsr	(Process_DMA_Queue).l	; $019600
	move.l	#$19CD8,$C(a0)	; $019606
	move.l	#$19E0A,$3C(a0)	; $01960E
	move.l	#$34D3C2,$38(a0)	; $019616
	move.b	#$4,$4(a0)	; $01961E
	move.w	#$80,$8(a0)	; $019624
	move.b	#$18,$7(a0)	; $01962A
	move.b	#$18,$6(a0)	; $019630
	move.w	#$79C,$A(a0)	; $019636
	move.w	#$F380,$40(a0)	; $01963C
	btst	#$7,($FFFFB00A).w	; $019642
	beq.s	loc_019650	; $019648
	bset	#$7,$A(a0)	; $01964A
loc_019650:
	move.w	#$1,$20(a0)	; $019650
	move.b	#$FF,$34(a0)	; $019656
	move.l	#Obj_LightningShield_Main,(a0)	; $01965C
Obj_LightningShield_Main:
	movea.w	$42(a0),a2	; $019662
	btst	#$1,$2B(a2)	; $019666
	bne.s	locret_0196E8	; $01966C
	cmpi.b	#$1C,$20(a2)	; $01966E
	beq.s	locret_0196E8	; $019674
	btst	#$0,$2B(a2)	; $019676
	beq.w	Obj_LightningShield_Destroy	; $01967C
	btst	#$6,$2A(a2)	; $019680
	bne.s	Obj_LightningShield_DestroyUnderwater	; $019686
	move.w	$10(a2),$10(a0)	; $019688
	move.w	$14(a2),$14(a0)	; $01968E
	move.b	$2A(a2),$2A(a0)	; $019694
	andi.b	#$1,$2A(a0)	; $01969A
	andi.w	#$7FFF,$A(a0)	; $0196A0
	tst.w	$A(a2)	; $0196A6
	bpl.s	loc_0196B2	; $0196AA
	ori.w	#$8000,$A(a0)	; $0196AC
loc_0196B2:
	tst.b	$20(a0)	; $0196B2
	beq.s	Obj_LightningShield_Display	; $0196B6
	bsr.s	Obj_LightningShield_CreateSpark	; $0196B8
	clr.b	$20(a0)	; $0196BA
Obj_LightningShield_Display:
	lea	(Ani_LightningShield).l,a1	; $0196BE
	jsr	(Animate_Sprite_01A5E4).l	; $0196C4
	move.w	#$80,$8(a0)	; $0196CA
	cmpi.b	#$E,$22(a0)	; $0196D0
	bcs.s	loc_0196DE	; $0196D6
	move.w	#$200,$8(a0)	; $0196D8
loc_0196DE:
	bsr.w	PLCLoad_Shields	; $0196DE
	jmp	(Draw_Sprite_01A5CE).l	; $0196E2
locret_0196E8:
	rts	; $0196E8
Obj_LightningShield_DestroyUnderwater:
	tst.w	(PALETTE_FADE_TIMER).w	; $0196EA
	bne.s	Obj_LightningShield_Destroy	; $0196EE
	andi.b	#$8E,$2B(a2)	; $0196F0
	lea	(WATER_PALETTE).w,a1	; $0196F6
	lea	(TARGET_WATER_PALETTE).w,a2	; $0196FA
	move.w	#$1F,d0	; $0196FE
loc_019702:
	move.l	(a1),(a2)+	; $019702
	move.l	#$EEE0EEE,(a1)+	; $019704
	dbf	d0,loc_019702	; $01970A
	move.w	#$0,($FFFFF0C0).w	; $01970E
	move.b	#$3,$24(a0)	; $019714
	move.l	#Obj_LightningShield_DestroyUnderwater2,(a0)	; $01971A
	rts	; $019720
Obj_LightningShield_Destroy:
	andi.b	#$8E,$2B(a2)	; $019722
	move.l	#Obj_InstaShield,(a0)	; $019728
	rts	; $01972E
Obj_LightningShield_CreateSpark:
	lea	(SparkVelocities).l,a2	; $019730
	moveq	#$3,d1	; $019736
loc_019738:
	bsr.w	Create_New_Sprite_01B450	; $019738
	bne.s	locret_019786	; $01973C
	move.l	#Obj_LightningShield_Spark,(a1)	; $01973E
	move.w	$10(a0),$10(a1)	; $019744
	move.w	$14(a0),$14(a1)	; $01974A
	move.l	$C(a0),$C(a1)	; $019750
	move.w	$A(a0),$A(a1)	; $019756
	move.b	#$4,$4(a1)	; $01975C
	move.w	#$80,$8(a1)	; $019762
	move.b	#$8,$7(a1)	; $019768
	move.b	#$8,$6(a1)	; $01976E
	move.b	#$1,$20(a1)	; $019774
	move.w	(a2)+,$18(a1)	; $01977A
	move.w	(a2)+,$1A(a1)	; $01977E
	dbf	d1,loc_019738	; $019782
locret_019786:
	rts	; $019786
SparkVelocities:
	dc.b $FE,$00,$FE,$00,$02,$00,$FE,$00,$FE,$00,$02,$00,$02,$00,$02,$00	; $019788 data
Obj_LightningShield_Spark:
	jsr	(MoveSprite2_01A5A4).l	; $019798
	addi.w	#$18,$1A(a0)	; $01979E
	lea	(Ani_LightningShield).l,a1	; $0197A4
	jsr	(Animate_Sprite_01A5E4).l	; $0197AA
	tst.b	$5(a0)	; $0197B0
	bne.s	Obj_LightningShield_Spark_Delete	; $0197B4
	jmp	(Draw_Sprite_01A5CE).l	; $0197B6
Obj_LightningShield_Spark_Delete:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0197BC
Obj_LightningShield_DestroyUnderwater2:
	subq.b	#1,$24(a0)	; $0197C2
	bpl.s	locret_0197E0	; $0197C6
	lea	(TARGET_WATER_PALETTE).w,a1	; $0197C8
	lea	(WATER_PALETTE).w,a2	; $0197CC
	move.w	#$1F,d0	; $0197D0
loc_0197D4:
	move.l	(a1)+,(a2)+	; $0197D4
	dbf	d0,loc_0197D4	; $0197D6
	move.l	#Obj_InstaShield,(a0)	; $0197DA
locret_0197E0:
	rts	; $0197E0
Obj_BubbleShield:
	move.l	#$19E92,$C(a0)	; $0197E2
	move.l	#$19F86,$3C(a0)	; $0197EA
	move.l	#$34E4A2,$38(a0)	; $0197F2
	move.b	#$4,$4(a0)	; $0197FA
	move.w	#$80,$8(a0)	; $019800
	move.b	#$18,$7(a0)	; $019806
	move.b	#$18,$6(a0)	; $01980C
	move.w	#$79C,$A(a0)	; $019812
	move.w	#$F380,$40(a0)	; $019818
	btst	#$7,($FFFFB00A).w	; $01981E
	beq.s	loc_01982C	; $019824
	bset	#$7,$A(a0)	; $019826
loc_01982C:
	move.w	#$1,$20(a0)	; $01982C
	move.b	#$FF,$34(a0)	; $019832
	movea.w	$42(a0),a1	; $019838
	bsr.w	Player_ResetAirTimer	; $01983C
	move.l	#Obj_BubbleShield_Main,(a0)	; $019840
Obj_BubbleShield_Main:
	movea.w	$42(a0),a2	; $019846
	btst	#$1,$2B(a2)	; $01984A
	bne.s	locret_0198A2	; $019850
	cmpi.b	#$1C,$20(a2)	; $019852
	beq.s	locret_0198A2	; $019858
	btst	#$0,$2B(a2)	; $01985A
	beq.s	Obj_BubbleShield_Destroy	; $019860
	move.w	$10(a2),$10(a0)	; $019862
	move.w	$14(a2),$14(a0)	; $019868
	move.b	$2A(a2),$2A(a0)	; $01986E
	andi.b	#$1,$2A(a0)	; $019874
	andi.w	#$7FFF,$A(a0)	; $01987A
	tst.w	$A(a2)	; $019880
	bpl.s	loc_01988C	; $019884
	ori.w	#$8000,$A(a0)	; $019886
loc_01988C:
	lea	(Ani_BubbleShield).l,a1	; $01988C
	jsr	(Animate_Sprite_01A5E4).l	; $019892
	bsr.w	PLCLoad_Shields	; $019898
	jmp	(Draw_Sprite_01A5CE).l	; $01989C
locret_0198A2:
	rts	; $0198A2
Obj_BubbleShield_Destroy:
	andi.b	#$8E,$2B(a2)	; $0198A4
	move.l	#Obj_InstaShield,(a0)	; $0198AA
	rts	; $0198B0
PLCLoad_Shields:
	moveq	#$0,d0	; $0198B2
	move.b	$22(a0),d0	; $0198B4
	cmp.b	$34(a0),d0	; $0198B8
	beq.s	locret_019900	; $0198BC
	move.b	d0,$34(a0)	; $0198BE
	movea.l	$3C(a0),a2	; $0198C2
	add.w	d0,d0	; $0198C6
	adda.w	$0(a2,d0.w),a2	; $0198C8
	move.w	(a2)+,d5	; $0198CC
	subq.w	#1,d5	; $0198CE
	bmi.s	locret_019900	; $0198D0
	move.w	$40(a0),d4	; $0198D2
PLCLoad_Shields_ReadEntry:
	moveq	#$0,d1	; $0198D6
	move.w	(a2)+,d1	; $0198D8
	move.w	d1,d3	; $0198DA
	lsr.w	#8,d3	; $0198DC
	andi.w	#$F0,d3	; $0198DE
	addi.w	#$10,d3	; $0198E2
	andi.w	#$FFF,d1	; $0198E6
	lsl.l	#5,d1	; $0198EA
	add.l	$38(a0),d1	; $0198EC
	move.w	d4,d2	; $0198F0
	add.w	d3,d4	; $0198F2
	add.w	d3,d4	; $0198F4
	jsr	(Process_DMA_Queue).l	; $0198F6
	dbf	d5,PLCLoad_Shields_ReadEntry	; $0198FC
locret_019900:
	rts	; $019900
Ani_InstaShield:
	dc.b $00,$04,$00,$07	; $019902 data
byte_019906:
	dc.b $1F,$06,$FF	; $019906 data
byte_019909:
	dc.b $00,$00,$01,$02,$03,$04,$05,$06,$06,$06,$06,$06,$06,$06,$07,$FD	; $019909 data
	dc.b $00	; $019919 data
Ani_FireShield:
	dc.b $00,$04,$00,$18	; $01991A data
byte_01991E:
	dc.b $01,$00,$0F,$01,$10,$02,$11,$03,$12,$04,$13,$05,$14,$06,$15,$07	; $01991E data
	dc.b $16,$08,$17,$FF	; $01992E data
byte_019932:
	dc.b $01,$09,$0A,$0B,$0C,$0D,$0E,$09,$0A,$0B,$0C,$0D,$0E,$FD,$00,$00	; $019932 data
Ani_LightningShield:
	dc.b $00,$04,$00,$30	; $019942 data
byte_019946:
	dc.b $01,$00,$00,$01,$01,$02,$02,$03,$03,$04,$04,$05,$05,$06,$06,$07	; $019946 data
	dc.b $07,$08,$08,$09,$0A,$0B,$16,$16,$15,$15,$14,$14,$13,$13,$12,$12	; $019956 data
	dc.b $11,$11,$10,$10,$0F,$0F,$0E,$0E,$09,$0A,$0B,$FF	; $019966 data
byte_019972:
	dc.b $00,$0C,$0D,$17,$0C,$0D,$17,$0C,$0D,$17,$0C,$0D,$17,$0C,$0D,$17	; $019972 data
	dc.b $0C,$0D,$17,$0C,$0D,$FC,$FF,$00	; $019982 data
Ani_BubbleShield:
	dc.b $00,$06,$00,$3E,$00,$45	; $01998A data
byte_019990:
	dc.b $01,$00,$09,$00,$09,$00,$09,$01,$0A,$01,$0A,$01,$0A,$02,$09,$02	; $019990 data
	dc.b $09,$02,$09,$03,$0A,$03,$0A,$03,$0A,$04,$09,$04,$09,$04,$09,$05	; $0199A0 data
	dc.b $0A,$05,$0A,$05,$0A,$06,$09,$06,$09,$06,$09,$07,$0A,$07,$0A,$07	; $0199B0 data
	dc.b $0A,$08,$09,$08,$09,$08,$09,$FF	; $0199C0 data
byte_0199C8:
	dc.b $05,$09,$0B,$0B,$0B,$FD,$00	; $0199C8 data
byte_0199CF:
	dc.b $05,$0C,$0C,$0B,$FD,$00,$00	; $0199CF data
Map_FireShield:
	dc.b $00,$32,$00,$46,$00,$5A,$00,$6E,$00,$82,$00,$9C,$00,$B0,$00,$C4	; $0199D6 data
	dc.b $00,$D8,$00,$EC,$01,$00,$01,$1A,$01,$34,$01,$48,$01,$62,$01,$7C	; $0199E6 data
	dc.b $01,$8A,$01,$98,$01,$AC,$01,$C0,$01,$DA,$01,$EE,$02,$02,$02,$10	; $0199F6 data
	dc.b $02,$1E	; $019A06 data
word_019A08:
	dc.b $00,$03,$08,$00,$00,$00,$FF,$F0,$10,$08,$00,$01,$FF,$E8,$08,$09	; $019A08 data
	dc.b $00,$04,$00,$00	; $019A18 data
word_019A1C:
	dc.b $00,$03,$00,$04,$00,$00,$FF,$F0,$08,$09,$00,$02,$FF,$E8,$08,$09	; $019A1C data
	dc.b $00,$08,$00,$00	; $019A2C data
word_019A30:
	dc.b $00,$03,$F8,$00,$00,$00,$FF,$F8,$00,$0A,$00,$01,$FF,$E8,$00,$0A	; $019A30 data
	dc.b $00,$0A,$00,$00	; $019A40 data
word_019A44:
	dc.b $00,$03,$F0,$08,$00,$00,$FF,$F0,$F8,$0A,$00,$03,$FF,$E8,$F8,$0A	; $019A44 data
	dc.b $00,$0C,$00,$00	; $019A54 data
word_019A58:
	dc.b $00,$04,$F0,$09,$00,$00,$FF,$E8,$F0,$09,$00,$06,$00,$00,$00,$09	; $019A58 data
	dc.b $10,$00,$FF,$E8,$00,$09,$10,$06,$00,$00	; $019A68 data
word_019A72:
	dc.b $00,$03,$08,$08,$18,$00,$FF,$F8,$F0,$0A,$18,$03,$00,$00,$F0,$0A	; $019A72 data
	dc.b $18,$0C,$FF,$E8	; $019A82 data
word_019A86:
	dc.b $00,$03,$00,$00,$18,$00,$00,$00,$E8,$0A,$18,$01,$00,$00,$E8,$0A	; $019A86 data
	dc.b $18,$0A,$FF,$E8	; $019A96 data
word_019A9A:
	dc.b $00,$03,$F8,$04,$18,$00,$00,$00,$E8,$09,$18,$02,$00,$00,$E8,$09	; $019A9A data
	dc.b $18,$08,$FF,$E8	; $019AAA data
word_019AAE:
	dc.b $00,$03,$F0,$00,$18,$00,$00,$08,$E8,$08,$18,$01,$00,$00,$E8,$09	; $019AAE data
	dc.b $18,$04,$FF,$E8	; $019ABE data
word_019AC2:
	dc.b $00,$03,$E8,$07,$00,$00,$00,$0C,$08,$08,$00,$08,$00,$04,$10,$04	; $019AC2 data
	dc.b $00,$0B,$00,$0C	; $019AD2 data
word_019AD6:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$EC,$E8,$0A,$00,$09,$00,$04,$00,$0A	; $019AD6 data
	dc.b $10,$00,$FF,$EC,$00,$0A,$10,$09,$00,$04	; $019AE6 data
word_019AF0:
	dc.b $00,$04,$E8,$0E,$00,$00,$FF,$E4,$E8,$0A,$00,$0C,$00,$04,$00,$0E	; $019AF0 data
	dc.b $10,$15,$FF,$E4,$00,$0A,$10,$0C,$00,$04	; $019B00 data
word_019B0A:
	dc.b $00,$03,$F8,$07,$10,$00,$00,$0C,$F0,$08,$10,$08,$00,$04,$E8,$04	; $019B0A data
	dc.b $10,$0B,$00,$0C	; $019B1A data
word_019B1E:
	dc.b $00,$04,$E8,$0E,$00,$00,$FF,$E4,$E8,$0A,$00,$0C,$00,$04,$00,$0E	; $019B1E data
	dc.b $10,$00,$FF,$E4,$00,$0A,$10,$0C,$00,$04	; $019B2E data
word_019B38:
	dc.b $00,$04,$E8,$0E,$00,$00,$FF,$E0,$E8,$0E,$00,$0C,$00,$00,$00,$0E	; $019B38 data
	dc.b $10,$00,$FF,$E0,$00,$0E,$10,$0C,$00,$00	; $019B48 data
word_019B52:
	dc.b $00,$02,$E8,$09,$00,$00,$FF,$E8,$E8,$09,$00,$06,$00,$00	; $019B52 data
word_019B60:
	dc.b $00,$02,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$00,$09,$00,$00	; $019B60 data
word_019B6E:
	dc.b $00,$03,$E8,$0B,$00,$00,$FF,$E8,$E8,$0A,$00,$0C,$00,$00,$00,$00	; $019B6E data
	dc.b $00,$15,$00,$08	; $019B7E data
word_019B82:
	dc.b $00,$03,$E8,$0B,$00,$00,$FF,$E8,$E8,$0B,$00,$0C,$00,$00,$08,$04	; $019B82 data
	dc.b $00,$18,$00,$08	; $019B92 data
word_019B96:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$00,$09,$00,$00,$00,$0A	; $019B96 data
	dc.b $10,$00,$FF,$E8,$00,$0A,$10,$09,$00,$00	; $019BA6 data
word_019BB0:
	dc.b $00,$03,$F8,$0B,$18,$00,$00,$00,$F8,$0B,$18,$0C,$FF,$E8,$F0,$04	; $019BB0 data
	dc.b $18,$18,$FF,$E8	; $019BC0 data
word_019BC4:
	dc.b $00,$03,$F8,$0B,$18,$00,$00,$00,$00,$0A,$18,$0C,$FF,$E8,$F8,$00	; $019BC4 data
	dc.b $18,$15,$FF,$F0	; $019BD4 data
word_019BD8:
	dc.b $00,$02,$00,$0A,$18,$00,$FF,$E8,$00,$0A,$18,$09,$00,$00	; $019BD8 data
word_019BE6:
	dc.b $00,$02,$08,$09,$18,$00,$00,$00,$08,$09,$18,$06,$FF,$E8	; $019BE6 data
word_019BF4:
	dc.b $00,$00	; $019BF4 data
DPLC_FireShield:
	dc.b $00,$32,$00,$3A,$00,$42,$00,$4A,$00,$52,$00,$58,$00,$60,$00,$68	; $019BF6 data
	dc.b $00,$70,$00,$78,$00,$80,$00,$86,$00,$8E,$00,$96,$00,$9C,$00,$A2	; $019C06 data
	dc.b $00,$A8,$00,$AE,$00,$B6,$00,$BE,$00,$C4,$00,$CC,$00,$D4,$00,$DA	; $019C16 data
	dc.b $00,$E0	; $019C26 data
word_019C28:
	dc.b $00,$03,$00,$00,$20,$01,$50,$04	; $019C28 data
word_019C30:
	dc.b $00,$03,$10,$0A,$50,$0C,$50,$12	; $019C30 data
word_019C38:
	dc.b $00,$03,$00,$18,$80,$19,$80,$22	; $019C38 data
word_019C40:
	dc.b $00,$03,$20,$2B,$80,$2E,$80,$37	; $019C40 data
word_019C48:
	dc.b $00,$02,$50,$40,$50,$46	; $019C48 data
word_019C4E:
	dc.b $00,$03,$20,$2B,$80,$2E,$80,$37	; $019C4E data
word_019C56:
	dc.b $00,$03,$00,$18,$80,$19,$80,$22	; $019C56 data
word_019C5E:
	dc.b $00,$03,$10,$0A,$50,$0C,$50,$12	; $019C5E data
word_019C66:
	dc.b $00,$03,$00,$00,$20,$01,$50,$04	; $019C66 data
word_019C6E:
	dc.b $00,$03,$70,$4C,$20,$54,$10,$57	; $019C6E data
word_019C76:
	dc.b $00,$02,$80,$59,$80,$62	; $019C76 data
word_019C7C:
	dc.b $00,$03,$B0,$6B,$80,$77,$B0,$6B	; $019C7C data
word_019C84:
	dc.b $00,$03,$70,$4C,$20,$54,$10,$57	; $019C84 data
word_019C8C:
	dc.b $00,$02,$B0,$80,$80,$8C	; $019C8C data
word_019C92:
	dc.b $00,$02,$B0,$95,$B0,$A1	; $019C92 data
word_019C98:
	dc.b $00,$02,$50,$AD,$50,$B3	; $019C98 data
word_019C9E:
	dc.b $00,$02,$80,$B9,$80,$C2	; $019C9E data
word_019CA4:
	dc.b $00,$03,$B0,$CB,$80,$D7,$00,$E0	; $019CA4 data
word_019CAC:
	dc.b $00,$03,$B0,$E1,$B0,$ED,$10,$F9	; $019CAC data
word_019CB4:
	dc.b $00,$02,$80,$FB,$81,$04	; $019CB4 data
word_019CBA:
	dc.b $00,$03,$B0,$E1,$B0,$ED,$10,$F9	; $019CBA data
word_019CC2:
	dc.b $00,$03,$B0,$CB,$80,$D7,$00,$E0	; $019CC2 data
word_019CCA:
	dc.b $00,$02,$80,$C2,$80,$B9	; $019CCA data
word_019CD0:
	dc.b $00,$02,$50,$AD,$50,$B3	; $019CD0 data
word_019CD6:
	dc.b $00,$00	; $019CD6 data
Map_LightningShield:
	dc.b $00,$30,$00,$44,$00,$52,$00,$66,$00,$7A,$00,$88,$00,$9C,$00,$B0	; $019CD8 data
	dc.b $00,$BE,$00,$D2,$00,$EC,$01,$06,$01,$20,$01,$28,$00,$30,$00,$44	; $019CE8 data
	dc.b $00,$52,$00,$66,$00,$7A,$00,$88,$00,$9C,$00,$B0,$00,$BE,$01,$30	; $019CF8 data
word_019D08:
	dc.b $00,$03,$E8,$0C,$00,$00,$FF,$F8,$F0,$07,$00,$04,$00,$08,$10,$0C	; $019D08 data
	dc.b $00,$0C,$FF,$F8	; $019D18 data
word_019D1C:
	dc.b $00,$02,$E8,$0A,$00,$00,$00,$00,$00,$0A,$00,$09,$00,$00	; $019D1C data
word_019D2A:
	dc.b $00,$03,$E8,$08,$00,$00,$FF,$F8,$F0,$0B,$00,$03,$00,$00,$10,$08	; $019D2A data
	dc.b $00,$0F,$FF,$F8	; $019D3A data
word_019D3E:
	dc.b $00,$03,$E8,$08,$00,$00,$FF,$F8,$F0,$0E,$00,$03,$FF,$F8,$08,$09	; $019D3E data
	dc.b $00,$0F,$FF,$F8	; $019D4E data
word_019D52:
	dc.b $00,$02,$E8,$06,$00,$00,$FF,$F8,$00,$06,$00,$06,$FF,$F8	; $019D52 data
word_019D60:
	dc.b $00,$03,$E8,$08,$08,$00,$FF,$F0,$F0,$0E,$08,$03,$FF,$E8,$08,$09	; $019D60 data
	dc.b $08,$0F,$FF,$F0	; $019D70 data
word_019D74:
	dc.b $00,$03,$E8,$08,$08,$00,$FF,$F0,$F0,$0B,$08,$03,$FF,$E8,$10,$08	; $019D74 data
	dc.b $08,$0F,$FF,$F0	; $019D84 data
word_019D88:
	dc.b $00,$02,$E8,$0A,$08,$00,$FF,$E8,$00,$0A,$08,$09,$FF,$E8	; $019D88 data
word_019D96:
	dc.b $00,$03,$E8,$0C,$08,$00,$FF,$E8,$F0,$07,$08,$04,$FF,$E8,$10,$0C	; $019D96 data
	dc.b $08,$0C,$FF,$E8	; $019DA6 data
word_019DAA:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$00,$0A,$00,$09,$FF,$E8,$E8,$0A	; $019DAA data
	dc.b $18,$09,$00,$00,$00,$0A,$18,$00,$00,$00	; $019DBA data
word_019DC4:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$00,$09,$00,$00,$00,$0A	; $019DC4 data
	dc.b $18,$09,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019DD4 data
word_019DDE:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$08,$00,$00,$00,$00,$0A	; $019DDE data
	dc.b $10,$00,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019DEE data
word_019DF8:
	dc.b $00,$01,$FC,$00,$00,$1F,$FF,$FC	; $019DF8 data
word_019E00:
	dc.b $00,$01,$F8,$05,$00,$20,$FF,$F8	; $019E00 data
word_019E08:
	dc.b $00,$00	; $019E08 data
DPLC_LightningShield:
	dc.b $00,$2E,$00,$36,$00,$3C,$00,$44,$00,$4C,$00,$52,$00,$5A,$00,$62	; $019E0A data
	dc.b $00,$68,$00,$70,$00,$76,$00,$7C,$00,$80,$00,$84,$00,$2E,$00,$36	; $019E1A data
	dc.b $00,$3C,$00,$44,$00,$4C,$00,$52,$00,$5A,$00,$62,$00,$68	; $019E2A data
word_019E38:
	dc.b $00,$03,$30,$00,$70,$04,$30,$0C	; $019E38 data
word_019E40:
	dc.b $00,$02,$80,$10,$80,$19	; $019E40 data
word_019E46:
	dc.b $00,$03,$20,$22,$B0,$25,$20,$31	; $019E46 data
word_019E4E:
	dc.b $00,$03,$20,$34,$B0,$37,$50,$43	; $019E4E data
word_019E56:
	dc.b $00,$02,$50,$49,$50,$4F	; $019E56 data
word_019E5C:
	dc.b $00,$03,$20,$34,$B0,$37,$50,$43	; $019E5C data
word_019E64:
	dc.b $00,$03,$20,$22,$B0,$25,$20,$31	; $019E64 data
word_019E6C:
	dc.b $00,$02,$80,$10,$80,$19	; $019E6C data
word_019E72:
	dc.b $00,$03,$30,$00,$70,$04,$30,$0C	; $019E72 data
word_019E7A:
	dc.b $00,$02,$80,$55,$80,$5E	; $019E7A data
word_019E80:
	dc.b $00,$02,$80,$67,$80,$70	; $019E80 data
word_019E86:
	dc.b $00,$01,$80,$79	; $019E86 data
word_019E8A:
	dc.b $00,$01,$00,$82	; $019E8A data
word_019E8E:
	dc.b $00,$01,$30,$83	; $019E8E data
Map_BubbleShield:
	dc.b $00,$1A,$00,$22,$00,$30,$00,$3E,$00,$4C,$00,$5A,$00,$68,$00,$76	; $019E92 data
	dc.b $00,$84,$00,$92,$00,$AC,$00,$C6,$00,$E0	; $019EA2 data
word_019EAC:
	dc.b $00,$01,$E8,$0C,$00,$00,$FF,$F0	; $019EAC data
word_019EB4:
	dc.b $00,$02,$E8,$09,$00,$00,$FF,$E8,$E8,$09,$08,$00,$00,$00	; $019EB4 data
word_019EC2:
	dc.b $00,$02,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$08,$00,$00,$00	; $019EC2 data
word_019ED0:
	dc.b $00,$02,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$08,$00,$00,$00	; $019ED0 data
word_019EDE:
	dc.b $00,$02,$F0,$0B,$00,$00,$FF,$E8,$F0,$0B,$08,$00,$00,$00	; $019EDE data
word_019EEC:
	dc.b $00,$02,$00,$0A,$10,$00,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019EEC data
word_019EFA:
	dc.b $00,$02,$00,$0A,$10,$00,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019EFA data
word_019F08:
	dc.b $00,$02,$08,$09,$10,$00,$FF,$E8,$08,$09,$18,$00,$00,$00	; $019F08 data
word_019F16:
	dc.b $00,$02,$10,$04,$10,$00,$FF,$F0,$10,$04,$18,$00,$00,$00	; $019F16 data
word_019F24:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$00,$09,$00,$00,$00,$0A	; $019F24 data
	dc.b $10,$00,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019F34 data
word_019F3E:
	dc.b $00,$04,$E8,$0A,$00,$00,$FF,$E8,$E8,$0A,$00,$09,$00,$00,$00,$0A	; $019F3E data
	dc.b $10,$00,$FF,$E8,$00,$0A,$18,$00,$00,$00	; $019F4E data
word_019F58:
	dc.b $00,$04,$EC,$0D,$00,$00,$FF,$E4,$EC,$09,$00,$08,$00,$04,$FC,$0E	; $019F58 data
	dc.b $00,$0E,$FF,$E4,$FC,$0A,$08,$0E,$00,$04	; $019F68 data
word_019F72:
	dc.b $00,$03,$F0,$0F,$00,$00,$FF,$DC,$F0,$03,$00,$10,$FF,$FC,$F0,$0F	; $019F72 data
	dc.b $00,$14,$00,$04	; $019F82 data
DPLC_BubbleShield:
	dc.b $00,$1A,$00,$1E,$00,$22,$00,$26,$00,$2A,$00,$2E,$00,$32,$00,$36	; $019F86 data
	dc.b $00,$3A,$00,$3E,$00,$44,$00,$4A,$00,$52	; $019F96 data
word_019FA0:
	dc.b $00,$01,$30,$00	; $019FA0 data
word_019FA4:
	dc.b $00,$01,$50,$04	; $019FA4 data
word_019FA8:
	dc.b $00,$01,$80,$0A	; $019FA8 data
word_019FAC:
	dc.b $00,$01,$80,$13	; $019FAC data
word_019FB0:
	dc.b $00,$01,$B0,$1C	; $019FB0 data
word_019FB4:
	dc.b $00,$01,$80,$13	; $019FB4 data
word_019FB8:
	dc.b $00,$01,$80,$0A	; $019FB8 data
word_019FBC:
	dc.b $00,$01,$50,$04	; $019FBC data
word_019FC0:
	dc.b $00,$01,$10,$00	; $019FC0 data
word_019FC4:
	dc.b $00,$02,$80,$28,$80,$31	; $019FC4 data
word_019FCA:
	dc.b $00,$02,$80,$3A,$80,$43	; $019FCA data
word_019FD0:
	dc.b $00,$03,$70,$4C,$50,$54,$B0,$5A	; $019FD0 data
word_019FD8:
	dc.b $00,$03,$F0,$66,$30,$76,$F0,$7A	; $019FD8 data
Map_InstaShield:
	dc.b $00,$10,$00,$24,$00,$38,$00,$46,$00,$5A,$00,$6E,$00,$82,$00,$82	; $019FE0 data
word_019FF0:
	dc.b $00,$03,$E8,$08,$00,$00,$FF,$F0,$F0,$04,$00,$03,$FF,$F8,$F8,$00	; $019FF0 data

 if * <> $1A000
  fatal "Section size changed: General/Sprites/Common/Objects_018286.asm"
 endif
