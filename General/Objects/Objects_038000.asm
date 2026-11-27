; ROM $038000-$03A000 (end exclusive)
 if * <> $38000
  fatal "Section start moved: General/Objects/Objects_038000.asm"
 endif

	dc.b $10,$00,$00,$00,$FF,$D0,$E8,$03,$00,$00,$FF,$E4,$08,$00,$00,$00	; $038000 data
	dc.b $FF,$E4,$18,$00,$00,$00,$FF,$E4	; $038010 data
word_038018:
	dc.b $00,$1B,$E0,$03,$00,$00,$FF,$90,$00,$03,$00,$00,$FF,$90,$E0,$0C	; $038018 data
	dc.b $00,$00,$FF,$98,$F8,$08,$00,$00,$FF,$98,$E0,$03,$00,$00,$FF,$C2	; $038028 data
	dc.b $00,$03,$00,$00,$FF,$C2,$E0,$03,$00,$00,$FF,$D4,$00,$03,$00,$00	; $038038 data
	dc.b $FF,$D4,$F0,$00,$00,$00,$FF,$DC,$F8,$00,$00,$00,$FF,$E4,$00,$00	; $038048 data
	dc.b $00,$00,$FF,$EC,$E0,$03,$00,$00,$FF,$F4,$00,$03,$00,$00,$FF,$F4	; $038058 data
	dc.b $E0,$03,$00,$00,$00,$06,$00,$03,$00,$00,$00,$06,$E0,$08,$00,$00	; $038068 data
	dc.b $00,$20,$E8,$01,$00,$00,$00,$18,$E8,$00,$00,$00,$00,$38,$F8,$08	; $038078 data
	dc.b $00,$00,$00,$20,$00,$02,$00,$00,$00,$38,$10,$00,$00,$00,$00,$18	; $038088 data
	dc.b $18,$08,$00,$00,$00,$20,$E0,$03,$00,$00,$00,$48,$00,$03,$00,$00	; $038098 data
	dc.b $00,$48,$F8,$08,$00,$00,$00,$50,$E0,$03,$00,$00,$00,$68,$00,$03	; $0380A8 data
	dc.b $00,$00,$00,$68	; $0380B8 data
word_0380BC:
	dc.b $00,$13,$E0,$03,$00,$00,$FF,$B8,$E0,$03,$00,$00,$FF,$E8,$00,$02	; $0380BC data
	dc.b $00,$00,$FF,$B8,$00,$02,$00,$00,$FF,$E8,$18,$00,$00,$00,$FF,$C0	; $0380CC data
	dc.b $18,$00,$00,$00,$FF,$E0,$10,$00,$00,$00,$FF,$C8,$10,$00,$00,$00	; $0380DC data
	dc.b $FF,$D8,$08,$00,$00,$00,$FF,$D0,$E0,$03,$00,$00,$00,$00,$00,$03	; $0380EC data
	dc.b $00,$00,$00,$00,$E0,$03,$00,$00,$00,$18,$00,$03,$00,$00,$00,$18	; $0380FC data
	dc.b $E8,$00,$00,$00,$00,$20,$F0,$00,$00,$00,$00,$28,$F8,$00,$00,$00	; $03810C data
	dc.b $00,$30,$00,$00,$00,$00,$00,$38,$E0,$03,$00,$00,$00,$40,$00,$03	; $03811C data
	dc.b $00,$00,$00,$40	; $03812C data
word_038130:
	dc.b $00,$15,$E0,$03,$00,$00,$FF,$A8,$00,$03,$00,$00,$FF,$A8,$18,$0C	; $038130 data
	dc.b $00,$00,$FF,$B0,$E0,$08,$00,$00,$FF,$E0,$18,$08,$00,$00,$FF,$E0	; $038140 data
	dc.b $E8,$02,$00,$00,$FF,$D8,$00,$02,$00,$00,$FF,$D8,$E8,$02,$00,$00	; $038150 data
	dc.b $FF,$F8,$00,$02,$00,$00,$FF,$F8,$E0,$08,$00,$00,$00,$10,$E8,$01	; $038160 data
	dc.b $00,$00,$00,$08,$E8,$00,$00,$00,$00,$28,$F8,$08,$00,$00,$00,$10	; $038170 data
	dc.b $00,$02,$00,$00,$00,$28,$10,$00,$00,$00,$00,$08,$18,$08,$00,$00	; $038180 data
	dc.b $00,$10,$E0,$03,$00,$00,$00,$38,$00,$03,$00,$00,$00,$38,$E0,$0C	; $038190 data
	dc.b $00,$00,$00,$40,$18,$0C,$00,$00,$00,$40,$FC,$08,$00,$00,$00,$40	; $0381A0 data
word_0381B0:
	dc.b $00,$0B,$E0,$0C,$00,$00,$FF,$C8,$E0,$00,$00,$00,$FF,$E8,$E8,$03	; $0381B0 data
	dc.b $00,$00,$FF,$D8,$08,$02,$00,$00,$FF,$D8,$E0,$03,$00,$00,$00,$00	; $0381C0 data
	dc.b $00,$03,$00,$00,$00,$00,$E0,$03,$00,$00,$00,$18,$00,$03,$00,$00	; $0381D0 data
	dc.b $00,$18,$E0,$0C,$00,$00,$00,$20,$18,$0C,$00,$00,$00,$20,$FC,$08	; $0381E0 data
	dc.b $00,$00,$00,$20	; $0381F0 data
word_0381F4:
	dc.b $00,$16,$E0,$03,$00,$00,$FF,$90,$00,$03,$00,$00,$FF,$90,$E0,$0C	; $0381F4 data
	dc.b $00,$00,$FF,$98,$F8,$08,$00,$00,$FF,$98,$E0,$08,$00,$00,$FF,$C8	; $038204 data
	dc.b $F8,$08,$00,$00,$FF,$C8,$E8,$02,$00,$00,$FF,$C0,$E8,$02,$00,$00	; $038214 data
	dc.b $FF,$E0,$00,$03,$00,$00,$FF,$C0,$00,$03,$00,$00,$FF,$E0,$18,$08	; $038224 data
	dc.b $00,$00,$FF,$F8,$E0,$03,$00,$00,$FF,$F0,$00,$02,$00,$00,$FF,$F0	; $038234 data
	dc.b $E0,$03,$00,$00,$00,$10,$00,$02,$00,$00,$00,$10,$E0,$03,$00,$00	; $038244 data
	dc.b $00,$20,$00,$03,$00,$00,$00,$20,$18,$0C,$00,$00,$00,$28,$E0,$0C	; $038254 data
	dc.b $00,$00,$00,$48,$E0,$00,$00,$00,$00,$68,$E8,$03,$00,$00,$00,$58	; $038264 data
	dc.b $08,$02,$00,$00,$00,$58	; $038274 data
word_03827A:
	dc.b $00,$07,$E8,$08,$00,$04,$FF,$A8,$F0,$00,$00,$04,$FF,$A0,$F0,$01	; $03827A data
	dc.b $00,$04,$FF,$C0,$00,$08,$00,$04,$FF,$A8,$08,$01,$00,$04,$FF,$C0	; $03828A data
	dc.b $10,$00,$00,$04,$FF,$A0,$18,$08,$00,$04,$FF,$A8	; $03829A data
word_0382A6:
	dc.b $00,$08,$E8,$08,$00,$04,$FF,$A8,$F0,$00,$00,$04,$FF,$A0,$F0,$01	; $0382A6 data
	dc.b $00,$04,$FF,$C0,$00,$00,$00,$04,$FF,$B8,$08,$00,$00,$04,$FF,$B0	; $0382B6 data
	dc.b $10,$00,$00,$04,$FF,$A8,$18,$0C,$00,$04,$FF,$A0,$18,$00,$00,$04	; $0382C6 data
	dc.b $FF,$C0	; $0382D6 data
word_0382D8:
	dc.b $00,$03,$E8,$03,$00,$04,$FF,$B0,$F0,$00,$00,$04,$FF,$A8,$08,$02	; $0382D8 data
	dc.b $00,$04,$FF,$B0	; $0382E8 data
word_0382EC:
	dc.b $00,$10,$F0,$03,$00,$04,$FF,$80,$E8,$08,$00,$04,$FF,$88,$F0,$00	; $0382EC data
	dc.b $00,$04,$FF,$A0,$10,$00,$00,$04,$FF,$80,$18,$08,$00,$04,$FF,$88	; $0382FC data
	dc.b $00,$08,$00,$04,$FF,$90,$08,$01,$00,$04,$FF,$A0,$E8,$08,$00,$04	; $03830C data
	dc.b $FF,$B8,$18,$08,$00,$04,$FF,$B8,$F0,$03,$00,$04,$FF,$B0,$F0,$03	; $03831C data
	dc.b $00,$04,$FF,$D0,$10,$00,$00,$04,$FF,$B0,$10,$00,$00,$04,$FF,$D0	; $03832C data
	dc.b $E8,$03,$00,$04,$FF,$E4,$08,$00,$00,$04,$FF,$E4,$18,$00,$00,$04	; $03833C data
	dc.b $FF,$E4	; $03834C data
word_03834E:
	dc.b $00,$1B,$E0,$03,$00,$04,$FF,$90,$00,$03,$00,$04,$FF,$90,$E0,$0C	; $03834E data
	dc.b $00,$04,$FF,$98,$F8,$08,$00,$04,$FF,$98,$E0,$03,$00,$04,$FF,$C2	; $03835E data
	dc.b $00,$03,$00,$04,$FF,$C2,$E0,$03,$00,$04,$FF,$D4,$00,$03,$00,$04	; $03836E data
	dc.b $FF,$D4,$F0,$00,$00,$04,$FF,$DC,$F8,$00,$00,$04,$FF,$E4,$00,$00	; $03837E data
	dc.b $00,$04,$FF,$EC,$E0,$03,$00,$04,$FF,$F4,$00,$03,$00,$04,$FF,$F4	; $03838E data
	dc.b $E0,$03,$00,$04,$00,$06,$00,$03,$00,$04,$00,$06,$E0,$08,$00,$04	; $03839E data
	dc.b $00,$20,$E8,$01,$00,$04,$00,$18,$E8,$00,$00,$04,$00,$38,$F8,$08	; $0383AE data
	dc.b $00,$04,$00,$20,$00,$02,$00,$04,$00,$38,$10,$00,$00,$04,$00,$18	; $0383BE data
	dc.b $18,$08,$00,$04,$00,$20,$E0,$03,$00,$04,$00,$48,$00,$03,$00,$04	; $0383CE data
	dc.b $00,$48,$F8,$08,$00,$04,$00,$50,$E0,$03,$00,$04,$00,$68,$00,$03	; $0383DE data
	dc.b $00,$04,$00,$68	; $0383EE data
word_0383F2:
	dc.b $00,$13,$E0,$03,$00,$04,$FF,$B8,$E0,$03,$00,$04,$FF,$E8,$00,$02	; $0383F2 data
	dc.b $00,$04,$FF,$B8,$00,$02,$00,$04,$FF,$E8,$18,$00,$00,$04,$FF,$C0	; $038402 data
	dc.b $18,$00,$00,$04,$FF,$E0,$10,$00,$00,$04,$FF,$C8,$10,$00,$00,$04	; $038412 data
	dc.b $FF,$D8,$08,$00,$00,$04,$FF,$D0,$E0,$03,$00,$04,$00,$00,$00,$03	; $038422 data
	dc.b $00,$04,$00,$00,$E0,$03,$00,$04,$00,$18,$00,$03,$00,$04,$00,$18	; $038432 data
	dc.b $E8,$00,$00,$04,$00,$20,$F0,$00,$00,$04,$00,$28,$F8,$00,$00,$04	; $038442 data
	dc.b $00,$30,$00,$00,$00,$04,$00,$38,$E0,$03,$00,$04,$00,$40,$00,$03	; $038452 data
	dc.b $00,$04,$00,$40	; $038462 data
word_038466:
	dc.b $00,$15,$E0,$03,$00,$04,$FF,$A8,$00,$03,$00,$04,$FF,$A8,$18,$0C	; $038466 data
	dc.b $00,$04,$FF,$B0,$E0,$08,$00,$04,$FF,$E0,$18,$08,$00,$04,$FF,$E0	; $038476 data
	dc.b $E8,$02,$00,$04,$FF,$D8,$00,$02,$00,$04,$FF,$D8,$E8,$02,$00,$04	; $038486 data
	dc.b $FF,$F8,$00,$02,$00,$04,$FF,$F8,$E0,$08,$00,$04,$00,$10,$E8,$01	; $038496 data
	dc.b $00,$04,$00,$08,$E8,$00,$00,$04,$00,$28,$F8,$08,$00,$04,$00,$10	; $0384A6 data
	dc.b $00,$02,$00,$04,$00,$28,$10,$00,$00,$04,$00,$08,$18,$08,$00,$04	; $0384B6 data
	dc.b $00,$10,$E0,$03,$00,$04,$00,$38,$00,$03,$00,$04,$00,$38,$E0,$0C	; $0384C6 data
	dc.b $00,$04,$00,$40,$18,$0C,$00,$04,$00,$40,$FC,$08,$00,$04,$00,$40	; $0384D6 data
word_0384E6:
	dc.b $00,$0B,$E0,$0C,$00,$04,$FF,$C8,$E0,$00,$00,$04,$FF,$E8,$E8,$03	; $0384E6 data
	dc.b $00,$04,$FF,$D8,$08,$02,$00,$04,$FF,$D8,$E0,$03,$00,$04,$00,$00	; $0384F6 data
	dc.b $00,$03,$00,$04,$00,$00,$E0,$03,$00,$04,$00,$18,$00,$03,$00,$04	; $038506 data
	dc.b $00,$18,$E0,$0C,$00,$04,$00,$20,$18,$0C,$00,$04,$00,$20,$FC,$08	; $038516 data
	dc.b $00,$04,$00,$20	; $038526 data
word_03852A:
	dc.b $00,$16,$E0,$03,$00,$04,$FF,$90,$00,$03,$00,$04,$FF,$90,$E0,$0C	; $03852A data
	dc.b $00,$04,$FF,$98,$F8,$08,$00,$04,$FF,$98,$E0,$08,$00,$04,$FF,$C8	; $03853A data
	dc.b $F8,$08,$00,$04,$FF,$C8,$E8,$02,$00,$04,$FF,$C0,$E8,$02,$00,$04	; $03854A data
	dc.b $FF,$E0,$00,$03,$00,$04,$FF,$C0,$00,$03,$00,$04,$FF,$E0,$18,$08	; $03855A data
	dc.b $00,$04,$FF,$F8,$E0,$03,$00,$04,$FF,$F0,$00,$02,$00,$04,$FF,$F0	; $03856A data
	dc.b $E0,$03,$00,$04,$00,$10,$00,$02,$00,$04,$00,$10,$E0,$03,$00,$04	; $03857A data
	dc.b $00,$20,$00,$03,$00,$04,$00,$20,$18,$0C,$00,$04,$00,$28,$E0,$0C	; $03858A data
	dc.b $00,$04,$00,$48,$E0,$00,$00,$04,$00,$68,$E8,$03,$00,$04,$00,$58	; $03859A data
	dc.b $08,$02,$00,$04,$00,$58	; $0385AA data
word_0385B0:
	dc.b $00,$00	; $0385B0 data
loc_0385B2:
	move.l	#$FF7000,$C(a0)	; $0385B2
	move.w	#$8600,$A(a0)	; $0385BA
	move.w	#$0,$8(a0)	; $0385C0
	move.b	#$40,$7(a0)	; $0385C6
	move.b	#$10,$6(a0)	; $0385CC
	move.w	#$C8,$10(a0)	; $0385D2
	move.w	#$90,$14(a0)	; $0385D8
	bset	#$3,$4(a0)	; $0385DE
	lea	(word_0387B2).l,a1	; $0385E4
	lea	($FF7000).l,a2	; $0385EA
	move.w	#$19,d0	; $0385F0
loc_0385F4:
	move.w	(a1)+,(a2)+	; $0385F4
	dbf	d0,loc_0385F4	; $0385F6
	move.l	#loc_038600,(a0)	; $0385FA
loc_038600:
	lea	(SCORE).w,a1	; $038600
	lea	($FF700A).l,a2	; $038604
	lea	($FFFFFE23).w,a3	; $03860A
	moveq	#$0,d1	; $03860E
	move.b	(COMPETITION_LAP_COUNT).w,d1	; $038610
	lea	(UPDATE_HUD_TIMER).w,a4	; $038614
	lea	(COMPETITION_TIME_RECORD).w,a5	; $038618
	lea	($FF7828).l,a6	; $03861C
	bra.s	loc_0386A0	; $038622
loc_038624:
	tst.b	(NOT_GHOST_FLAG).w	; $038624
	bne.s	loc_038630	; $038628
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03862A
loc_038630:
	move.l	#$FF7080,$C(a0)	; $038630
	move.w	#$8600,$A(a0)	; $038638
	move.w	#$0,$8(a0)	; $03863E
	move.b	#$40,$7(a0)	; $038644
	move.b	#$10,$6(a0)	; $03864A
	move.w	#$C8,$10(a0)	; $038650
	move.w	#$90,$14(a0)	; $038656
	bset	#$4,$4(a0)	; $03865C
	lea	(word_0387B2).l,a1	; $038662
	lea	($FF7080).l,a2	; $038668
	move.w	#$19,d0	; $03866E
loc_038672:
	move.w	(a1)+,(a2)+	; $038672
	dbf	d0,loc_038672	; $038674
	move.l	#loc_03867E,(a0)	; $038678
loc_03867E:
	lea	(SCORE_P2).w,a1	; $03867E
	lea	($FF708A).l,a2	; $038682
	lea	($FFFFFED3).w,a3	; $038688
	moveq	#$0,d1	; $03868C
	move.b	(COMPETITION_LAP_COUNT_2P).w,d1	; $03868E
	lea	(UPDATE_HUD_TIMER_P2).w,a4	; $038692
	lea	(COMPETITION_TIME_RECORD_P2).w,a5	; $038696
	lea	($FF7840).l,a6	; $03869A
loc_0386A0:
	tst.b	(a4)	; $0386A0
	beq.s	loc_0386D4	; $0386A2
	bmi.s	loc_0386D4	; $0386A4
	cmpi.l	#$93B63,(a5)	; $0386A6
	bcs.s	loc_0386BA	; $0386AC
	move.b	#$80,(a4)	; $0386AE
	move.l	#$93B63,(a5)	; $0386B2
	bra.s	loc_0386F4	; $0386B8
loc_0386BA:
	addq.b	#1,-(a1)	; $0386BA
	cmpi.b	#$3C,(a1)	; $0386BC
	bcs.s	loc_0386D4	; $0386C0
	move.b	#$0,(a1)	; $0386C2
	addq.b	#1,-(a1)	; $0386C6
	cmpi.b	#$3C,(a1)	; $0386C8
	bcs.s	loc_0386D4	; $0386CC
	move.b	#$0,(a1)	; $0386CE
	addq.b	#1,-(a1)	; $0386D2
loc_0386D4:
	move.l	-$1(a3),d6	; $0386D4
	jsr	(loc_009BA0).l	; $0386D8
	cmpi.w	#$5,d1	; $0386DE
	bcc.s	loc_0386F4	; $0386E2
	lsl.w	#2,d1	; $0386E4
	move.l	d6,$0(a6,d1.w)	; $0386E6
	move.l	$14(a6),d5	; $0386EA
	jsr	sub_03789A(pc)	; $0386EE
	move.l	d6,(a5)	; $0386F2
loc_0386F4:
	addq.w	#1,a5	; $0386F4
	lea	word_03874E(pc),a1	; $0386F6
	moveq	#$0,d0	; $0386FA
	move.b	(a5)+,d0	; $0386FC
	lsl.w	#2,d0	; $0386FE
	move.l	$0(a1,d0.w),(a2)+	; $038700
	addq.w	#8,a2	; $038704
	moveq	#$0,d0	; $038706
	move.b	(a5)+,d0	; $038708
	moveq	#$0,d2	; $03870A
loc_03870C:
	subi.w	#$A,d0	; $03870C
	bcs.s	loc_038716	; $038710
	addq.w	#4,d2	; $038712
	bra.s	loc_03870C	; $038714
loc_038716:
	addi.w	#$A,d0	; $038716
	move.l	$0(a1,d2.w),(a2)+	; $03871A
	addq.w	#2,a2	; $03871E
	lsl.w	#2,d0	; $038720
	move.l	$0(a1,d0.w),(a2)+	; $038722
	addq.w	#8,a2	; $038726
	moveq	#$0,d0	; $038728
	move.b	(a5)+,d0	; $03872A
	moveq	#$0,d2	; $03872C
loc_03872E:
	subi.w	#$A,d0	; $03872E
	bcs.s	loc_038738	; $038732
	addq.w	#4,d2	; $038734
	bra.s	loc_03872E	; $038736
loc_038738:
	addi.w	#$A,d0	; $038738
	move.l	$0(a1,d2.w),(a2)+	; $03873C
	addq.w	#2,a2	; $038740
	lsl.w	#2,d0	; $038742
	move.l	$0(a1,d0.w),(a2)+	; $038744
	jmp	(Draw_Sprite_01A5CE).l	; $038748
word_03874E:
	dc.b $F8,$05,$00,$08,$F8,$01,$00,$0C,$F8,$05,$00,$0E,$F8,$05,$00,$12	; $03874E data
	dc.b $F8,$05,$00,$16,$F8,$05,$00,$1A,$F8,$05,$00,$1E,$F8,$05,$00,$22	; $03875E data
	dc.b $F8,$05,$00,$26,$F8,$05,$00,$2A	; $03876E data
byte_038776:
	dc.b $00,$01,$03,$05,$06,$08,$0A,$0B,$0D,$0F,$10,$12,$14,$15,$17,$19	; $038776 data
	dc.b $1A,$1C,$1E,$1F,$21,$23,$24,$26,$28,$29,$2B,$2D,$2E,$30,$32,$33	; $038786 data
	dc.b $35,$37,$38,$3A,$3C,$3D,$3F,$41,$42,$44,$46,$47,$49,$4B,$4C,$4E	; $038796 data
	dc.b $50,$51,$53,$55,$56,$58,$5A,$5B,$5D,$5F,$60,$62	; $0387A6 data
word_0387B2:
	dc.b $00,$02,$00,$08,$F8,$0D,$00,$00,$FF,$C0,$F8,$05,$00,$08,$FF,$E8	; $0387B2 data
	dc.b $F0,$00,$00,$2E,$FF,$F4,$F8,$05,$00,$08,$FF,$FC,$F8,$05,$00,$08	; $0387C2 data
	dc.b $00,$08,$F0,$00,$00,$2F,$00,$14,$F8,$05,$00,$08,$00,$1C,$F8,$05	; $0387D2 data
	dc.b $00,$08,$00,$28	; $0387E2 data
loc_0387E6:
	move.l	#$3888E,$C(a0)	; $0387E6
	move.w	#$8750,$A(a0)	; $0387EE
	move.w	#$0,$8(a0)	; $0387F4
	move.b	#$10,$7(a0)	; $0387FA
	move.b	#$10,$6(a0)	; $038800
	move.w	#$120,$10(a0)	; $038806
	move.w	#$E0,$14(a0)	; $03880C
	tst.b	$2C(a0)	; $038812
	beq.s	loc_038832	; $038816
	tst.b	(NOT_GHOST_FLAG).w	; $038818
	bne.s	loc_038824	; $03881C
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03881E
loc_038824:
	bset	#$4,$4(a0)	; $038824
	move.l	#loc_038866,(a0)	; $03882A
	bra.s	loc_038866	; $038830
loc_038832:
	bset	#$3,$4(a0)	; $038832
	move.l	#loc_03883E,(a0)	; $038838
loc_03883E:
	moveq	#$0,d0	; $03883E
	tst.w	(RING_COUNT).w	; $038840
	beq.s	loc_038848	; $038844
	moveq	#$3,d0	; $038846
loc_038848:
	btst	#$2,($FFFFB02B).w	; $038848
	beq.s	loc_03885C	; $03884E
	moveq	#$1,d0	; $038850
	cmpi.w	#$C00,(MAX_SPEED).w	; $038852
	beq.s	loc_03885C	; $038858
	moveq	#$2,d0	; $03885A
loc_03885C:
	move.b	d0,$22(a0)	; $03885C
	jmp	(Draw_Sprite_01A5CE).l	; $038860
loc_038866:
	moveq	#$0,d0	; $038866
	tst.w	(RING_COUNT_P2).w	; $038868
	beq.s	loc_038870	; $03886C
	moveq	#$3,d0	; $03886E
loc_038870:
	btst	#$2,($FFFFB075).w	; $038870
	beq.s	loc_038884	; $038876
	moveq	#$1,d0	; $038878
	cmpi.w	#$C00,(MAX_SPEED_P2).w	; $03887A
	beq.s	loc_038884	; $038880
	moveq	#$2,d0	; $038882
loc_038884:
	move.b	d0,$22(a0)	; $038884
	jmp	(Draw_Sprite_01A5CE).l	; $038888
Map_2PItemIcon:
	dc.b $00,$08,$00,$22,$00,$42,$00,$62	; $03888E data
word_038896:
	dc.b $00,$04,$F0,$0C,$00,$00,$FF,$F0,$F8,$01,$00,$04,$FF,$F0,$F8,$01	; $038896 data
	dc.b $08,$04,$00,$08,$08,$0C,$10,$00,$FF,$F0	; $0388A6 data
word_0388B0:
	dc.b $00,$05,$F0,$0C,$00,$00,$FF,$F0,$F8,$01,$00,$04,$FF,$F0,$F8,$01	; $0388B0 data
	dc.b $08,$04,$00,$08,$08,$0C,$10,$00,$FF,$F0,$F8,$05,$FC,$76,$FF,$F8	; $0388C0 data
word_0388D0:
	dc.b $00,$05,$F0,$0C,$00,$00,$FF,$F0,$F8,$01,$00,$04,$FF,$F0,$F8,$01	; $0388D0 data
	dc.b $08,$04,$00,$08,$08,$0C,$10,$00,$FF,$F0,$F8,$05,$FC,$7A,$FF,$F8	; $0388E0 data
word_0388F0:
	dc.b $00,$05,$F0,$0C,$00,$00,$FF,$F0,$F8,$01,$00,$04,$FF,$F0,$F8,$01	; $0388F0 data
	dc.b $08,$04,$00,$08,$08,$0C,$10,$00,$FF,$F0,$F8,$05,$5C,$82,$FF,$F8	; $038900 data
	move.l	#$389EA,$C(a0)	; $038910
	move.w	#$875E,$A(a0)	; $038918
	move.w	#$0,$8(a0)	; $03891E
	move.b	#$4,$7(a0)	; $038924
	move.b	#$4,$6(a0)	; $03892A
	tst.b	$2C(a0)	; $038930
	beq.s	loc_038968	; $038934
	tst.b	(NOT_GHOST_FLAG).w	; $038936
	bne.s	loc_038942	; $03893A
	jmp	(Delete_Current_Sprite_01A5BE).l	; $03893C
loc_038942:
	move.w	#$90,$10(a0)	; $038942
	move.w	#$84,$14(a0)	; $038948
	move.w	($FFFFB05A).w,$30(a0)	; $03894E
	bset	#$4,$4(a0)	; $038954
	move.b	#$2,$22(a0)	; $03895A
	move.l	#loc_0389E0,(a0)	; $038960
	bra.s	loc_0389E0	; $038966
loc_038968:
	move.w	#$90,$10(a0)	; $038968
	move.w	#$E8,$14(a0)	; $03896E
	move.w	($FFFFB010).w,$30(a0)	; $038974
	bset	#$3,$4(a0)	; $03897A
	move.b	#$1,$22(a0)	; $038980
	move.l	#loc_03898C,(a0)	; $038986
loc_03898C:
	move.w	($FFFFB010).w,d0	; $03898C
	move.w	(SAVED_X_POS).w,d1	; $038990
loc_038994:
	tst.w	($FFFFEEE6).w	; $038994
	beq.s	loc_0389A4	; $038998
	move.w	#$0,$34(a0)	; $03899A
	move.w	d1,$30(a0)	; $0389A0
loc_0389A4:
	move.w	d0,d1	; $0389A4
	sub.w	$30(a0),d0	; $0389A6
	beq.s	loc_0389CC	; $0389AA
	bcc.s	loc_0389BA	; $0389AC
	cmpi.w	#$FE00,d0	; $0389AE
	bge.s	loc_0389C4	; $0389B2
	addi.w	#$400,d0	; $0389B4
	bra.s	loc_0389C4	; $0389B8
loc_0389BA:
	cmpi.w	#$200,d0	; $0389BA
	blt.s	loc_0389C4	; $0389BE
	subi.w	#$400,d0	; $0389C0
loc_0389C4:
	add.w	d0,$34(a0)	; $0389C4
	move.w	d1,$30(a0)	; $0389C8
loc_0389CC:
	move.w	$34(a0),d0	; $0389CC
	asr.w	#6,d0	; $0389D0
	addi.w	#$90,d0	; $0389D2
	move.w	d0,$10(a0)	; $0389D6
	jmp	(Draw_Sprite_01A5CE).l	; $0389DA
loc_0389E0:
	move.w	($FFFFB05A).w,d0	; $0389E0
	move.w	(SAVED2_X_POS).w,d1	; $0389E4
	bra.s	loc_038994	; $0389E8
Map_2PPosition:
	dc.b $00,$0A,$00,$12,$00,$1A,$00,$22,$00,$2A	; $0389EA data
word_0389F4:
	dc.b $00,$01,$FC,$00,$00,$00,$FF,$FC	; $0389F4 data
word_0389FC:
	dc.b $00,$01,$FC,$00,$00,$01,$FF,$FC	; $0389FC data
word_038A04:
	dc.b $00,$01,$FC,$00,$00,$02,$FF,$FC	; $038A04 data
word_038A0C:
	dc.b $00,$01,$FC,$00,$00,$03,$FF,$FC	; $038A0C data
word_038A14:
	dc.b $00,$01,$FC,$00,$00,$04,$FF,$FC	; $038A14 data
Obj_EMZDripper:
	move.l	#$38B76,$C(a0)	; $038A1C
	move.w	#$6300,$A(a0)	; $038A24
	move.b	#$4,$4(a0)	; $038A2A
	move.w	#$280,$8(a0)	; $038A30
	move.b	#$8,$7(a0)	; $038A36
	move.b	#$8,$6(a0)	; $038A3C
	move.b	#$4,$1F(a0)	; $038A42
	move.b	#$4,$1E(a0)	; $038A48
	btst	#$0,$2A(a0)	; $038A4E
	beq.s	loc_038A6E	; $038A54
	move.w	#$C300,$A(a0)	; $038A56
	move.b	#$3,$22(a0)	; $038A5C
	move.l	#Draw_Sprite_01A5CE,(a0)	; $038A62
	jmp	(Draw_Sprite_01A5CE).l	; $038A68
loc_038A6E:
	move.l	#loc_038A74,(a0)	; $038A6E
loc_038A74:
	move.b	($FFFFFE05).w,d0	; $038A74
	add.b	$2C(a0),d0	; $038A78
	andi.b	#$7F,d0	; $038A7C
	bne.s	loc_038AAC	; $038A80
	jsr	(Create_New_Sprite3_01B458).l	; $038A82
	bne.w	loc_038AAC	; $038A88
	moveq	#$2C,d0	; $038A8C
loc_038A8E:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $038A8E
	subq.w	#2,d0	; $038A94
	bcc.s	loc_038A8E	; $038A96
	move.l	#loc_038AB2,(a1)	; $038A98
	move.w	#$4300,$A(a1)	; $038A9E
	move.b	#$1,$22(a1)	; $038AA4
	moveq	#$0,d0	; $038AAA
loc_038AAC:
	jmp	(Draw_Sprite_01A5CE).l	; $038AAC
loc_038AB2:
	jsr	(MoveSprite2_01A5A4).l	; $038AB2
	addi.w	#$8,$1A(a0)	; $038AB8
	jsr	(ObjCheckFloorDist).l	; $038ABE
	tst.w	d1	; $038AC4
	bpl.s	loc_038AEC	; $038AC6
	move.l	#loc_038B58,(a0)	; $038AC8
	move.w	#$100,$18(a0)	; $038ACE
	neg.w	$1A(a0)	; $038AD4
	asr.w	$1A(a0)	; $038AD8
	asr.w	$1A(a0)	; $038ADC
	move.b	#$2,$22(a0)	; $038AE0
	bsr.s	sub_038B16	; $038AE6
	bsr.s	sub_038B16	; $038AE8
	bsr.s	sub_038B16	; $038AEA
loc_038AEC:
	cmpi.w	#$FF00,(CAMERA_MIN_Y_POS).w	; $038AEC
	bne.s	loc_038AFC	; $038AF2
	move.w	(SCREEN_Y_WRAP_VALUE).w,d0	; $038AF4
	and.w	d0,$14(a0)	; $038AF8
loc_038AFC:
	move.w	(CAMERA_MAX_Y_POS).w,d0	; $038AFC
	addi.w	#$60,d0	; $038B00
	cmp.w	$14(a0),d0	; $038B04
	bge.s	loc_038B10	; $038B08
	jmp	(Delete_Current_Sprite_01A5BE).l	; $038B0A
loc_038B10:
	jmp	(Draw_Sprite_01A5CE).l	; $038B10
sub_038B16:
	jsr	(Create_New_Sprite3_01B458).l	; $038B16
	bne.w	locret_038B56	; $038B1C
	moveq	#$2C,d0	; $038B20
loc_038B22:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $038B22
	subq.w	#2,d0	; $038B28
	bcc.s	loc_038B22	; $038B2A
	jsr	(loc_001FAE).l	; $038B2C
	move.w	d0,d1	; $038B32
	andi.w	#$1FF,d0	; $038B34
	subi.w	#$100,d0	; $038B38
	move.w	d0,$18(a1)	; $038B3C
	rol.w	#4,d1	; $038B40
	andi.w	#$F,d1	; $038B42
	addi.w	#$1A,d1	; $038B46
	move.b	d1,$3C(a1)	; $038B4A
	subi.w	#$10,$1A(a0)	; $038B4E
	moveq	#$0,d0	; $038B54
locret_038B56:
	rts	; $038B56
loc_038B58:
	jsr	(MoveSprite2_01A5A4).l	; $038B58
	addi.w	#$8,$1A(a0)	; $038B5E
	subq.b	#1,$3C(a0)	; $038B64
	bne.s	loc_038B70	; $038B68
	jmp	(Delete_Current_Sprite_01A5BE).l	; $038B6A
loc_038B70:
	jmp	(Draw_Sprite_01A5CE).l	; $038B70
Map_EMZDripper:
	dc.b $00,$08,$00,$10,$00,$18,$00,$20	; $038B76 data
word_038B7E:
	dc.b $00,$01,$FC,$04,$00,$00,$FF,$F8	; $038B7E data
word_038B86:
	dc.b $00,$01,$FC,$00,$00,$02,$FF,$FC	; $038B86 data
word_038B8E:
	dc.b $00,$01,$FC,$00,$00,$03,$FF,$FC	; $038B8E data
word_038B96:
	dc.b $00,$01,$FC,$00,$00,$04,$FF,$FC	; $038B96 data
locret_038B9E:
	rts	; $038B9E
Obj_WaterDrop:
	move.l	#$38CE0,$C(a0)	; $038BA0
	move.w	#$235C,$A(a0)	; $038BA8
	ori.b	#$4,$4(a0)	; $038BAE
	move.w	#$0,$8(a0)	; $038BB4
	move.b	#$8,$7(a0)	; $038BBA
	move.b	#$8,$6(a0)	; $038BC0
	move.b	#$8,$1F(a0)	; $038BC6
	move.b	#$7,$1E(a0)	; $038BCC
	move.b	#$6,$22(a0)	; $038BD2
	move.l	#loc_038BDE,(a0)	; $038BD8
loc_038BDE:
	subq.w	#1,$30(a0)	; $038BDE
	bpl.s	loc_038C1A	; $038BE2
	moveq	#$0,d0	; $038BE4
	move.b	$2C(a0),d0	; $038BE6
	lsl.w	#2,d0	; $038BEA
	move.w	d0,$30(a0)	; $038BEC
	tst.b	$4(a0)	; $038BF0
	bpl.s	loc_038C1A	; $038BF4
	jsr	(Create_New_Sprite3_01B458).l	; $038BF6
	bne.w	loc_038C1A	; $038BFC
	moveq	#$2C,d0	; $038C00
loc_038C02:
	move.w	$0(a0,d0.w),$0(a1,d0.w)	; $038C02
	subq.w	#2,d0	; $038C08
	bcc.s	loc_038C02	; $038C0A
	move.l	#loc_038C20,(a1)	; $038C0C
	move.b	#$C7,$28(a1)	; $038C12
	moveq	#$0,d0	; $038C18
loc_038C1A:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $038C1A
loc_038C20:
	tst.b	$5(a0)	; $038C20
	beq.s	loc_038C5A	; $038C24
	jsr	(MoveSprite2_01A5A4).l	; $038C26
	addi.w	#$8,$1A(a0)	; $038C2C
	jsr	(ObjCheckFloorDist).l	; $038C32
	tst.w	d1	; $038C38
	bpl.s	loc_038C5A	; $038C3A
	add.w	d1,$14(a0)	; $038C3C
	clr.w	$1A(a0)	; $038C40
	move.w	#$101,$20(a0)	; $038C44
	move.l	#loc_038C5A,(a0)	; $038C4A
	move.b	#$1,$24(a0)	; $038C50
	clr.b	$23(a0)	; $038C56
loc_038C5A:
	lea	(Ani_HCZWaterDrop).l,a1	; $038C5A
	jsr	(Animate_Sprite_01A5E4).l	; $038C60
	cmpi.b	#$4,$5(a0)	; $038C66
	bne.s	loc_038C74	; $038C6C
	jmp	(Delete_Current_Sprite_01A5BE).l	; $038C6E
loc_038C74:
	tst.b	$29(a0)	; $038C74
	beq.s	loc_038C9A	; $038C78
	lea	(PLAYER_1).w,a2	; $038C7A
	bclr	#$0,$29(a0)	; $038C7E
	beq.s	loc_038C88	; $038C84
	bsr.s	sub_038CA6	; $038C86
loc_038C88:
	lea	(PLAYER_2).w,a2	; $038C88
	bclr	#$1,$29(a0)	; $038C8C
	beq.s	loc_038C96	; $038C92
	bsr.s	sub_038CA6	; $038C94
loc_038C96:
	clr.b	$29(a0)	; $038C96
loc_038C9A:
	jsr	(Add_SpriteToCollisionResponseList).l	; $038C9A
	jmp	(Draw_Sprite_01A5CE).l	; $038CA0
sub_038CA6:
	cmpi.b	#$5,$20(a2)	; $038CA6
	bne.s	loc_038CB4	; $038CAC
	move.b	#$0,$21(a2)	; $038CAE
loc_038CB4:
	move.b	#$1,$20(a0)	; $038CB4
	move.l	#loc_038C5A,(a0)	; $038CBA
	move.b	#$0,$28(a0)	; $038CC0
	move.b	#$2,$5(a0)	; $038CC6
	rts	; $038CCC
Ani_HCZWaterDrop:
	dc.b $00,$04,$00,$0D	; $038CCE data
byte_038CD2:
	dc.b $04,$00,$01,$02,$02,$FC,$03,$FE,$01	; $038CD2 data
byte_038CDB:
	dc.b $04,$04,$05,$FC,$00	; $038CDB data
Map_HCZWaterDrop:
	dc.b $00,$0E,$00,$16,$00,$1E,$00,$26,$00,$2E,$00,$36,$00,$3E	; $038CE0 data
Frame_23795C:
	dc.b $00,$01,$F8,$04,$00,$00,$FF,$F8	; $038CEE data
Frame_237964:
	dc.b $00,$01,$F8,$04,$00,$02,$FF,$F8	; $038CF6 data
Frame_23796C:
	dc.b $00,$01,$F8,$01,$00,$04,$FF,$FC	; $038CFE data
Frame_237974:
	dc.b $00,$01,$F8,$01,$00,$06,$FF,$FC	; $038D06 data
Frame_23797C:
	dc.b $00,$01,$00,$04,$00,$08,$FF,$F8	; $038D0E data
Frame_237984:
	dc.b $00,$01,$00,$04,$00,$0A,$FF,$F8	; $038D16 data
Frame_23798C:
	dc.b $00,$01,$FC,$00,$FC,$A4,$FF,$FC	; $038D1E data
Obj_HCZWaterSplash:
	tst.b	$2C(a0)	; $038D26
	beq.s	loc_038D9C	; $038D2A
	move.l	#$3900C,$C(a0)	; $038D2C
	move.w	#$36E,$A(a0)	; $038D34
	tst.b	(CURRENT_ACT).w	; $038D3A
	beq.s	loc_038D46	; $038D3E
	move.w	#$344,$A(a0)	; $038D40
loc_038D46:
	ori.b	#$4,$4(a0)	; $038D46
	move.w	#$300,$8(a0)	; $038D4C
	move.b	#$A0,$7(a0)	; $038D52
	move.b	#$80,$6(a0)	; $038D58
	move.b	#$FF,$31(a0)	; $038D5E
	move.b	#$0,$2A(a0)	; $038D64
	bset	#$6,$4(a0)	; $038D6A
	move.w	#$2,$16(a0)	; $038D70
	lea	$18(a0),a2	; $038D76
	move.w	$10(a0),(a2)+	; $038D7A
	move.w	$14(a0),(a2)+	; $038D7E
	move.w	#$5,(a2)+	; $038D82
	move.w	$10(a0),(a2)+	; $038D86
	move.w	$14(a0),(a2)+	; $038D8A
	move.w	#$505,(a2)+	; $038D8E
	move.l	#loc_038E1C,(a0)	; $038D92
	bra.w	loc_038E1C	; $038D98
loc_038D9C:
	move.l	#$38FF2,$C(a0)	; $038D9C
	move.w	#$43B2,$A(a0)	; $038DA4
	ori.b	#$4,$4(a0)	; $038DAA
	move.w	#$300,$8(a0)	; $038DB0
	move.b	#$28,$7(a0)	; $038DB6
	move.b	#$20,$6(a0)	; $038DBC
	move.b	#$FF,$30(a0)	; $038DC2
	move.l	#loc_038DCE,(a0)	; $038DC8
loc_038DCE:
	subq.b	#1,$24(a0)	; $038DCE
	bpl.s	loc_038DE4	; $038DD2
	move.b	#$7,$24(a0)	; $038DD4
	addq.b	#1,$22(a0)	; $038DDA
	andi.b	#$3,$22(a0)	; $038DDE
loc_038DE4:
	tst.b	$4(a0)	; $038DE4
	bpl.s	loc_038E16	; $038DE8
	moveq	#$0,d1	; $038DEA
	move.b	$22(a0),d1	; $038DEC
	cmp.b	$30(a0),d1	; $038DF0
	beq.s	loc_038E16	; $038DF4
	move.b	d1,$30(a0)	; $038DF6
	lsl.w	#8,d1	; $038DFA
	move.w	d1,d0	; $038DFC
	add.w	d0,d0	; $038DFE
	add.w	d0,d1	; $038E00
	addi.l	#$392B14,d1	; $038E02
	move.w	#$7640,d2	; $038E08
	move.w	#$180,d3	; $038E0C
	jsr	(Process_DMA_Queue).l	; $038E10
loc_038E16:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $038E16
loc_038E1C:
	move.w	($FFFFB010).w,$10(a0)	; $038E1C
	move.w	(WATER_LEVEL).w,$14(a0)	; $038E22
	bsr.s	sub_038E9E	; $038E28
	tst.b	$2A(a0)	; $038E2A
	beq.s	loc_038E62	; $038E2E
	move.b	($FFFFFE05).w,d0	; $038E30
	addq.b	#2,d0	; $038E34
	andi.b	#$F,d0	; $038E36
	bne.s	loc_038E44	; $038E3A
	moveq	#-$25,d0	; $038E3C
	jsr	(loc_00160A).l	; $038E3E
loc_038E44:
	subq.b	#1,$24(a0)	; $038E44
	bpl.s	loc_038E62	; $038E48
	move.b	#$2,$24(a0)	; $038E4A
	addq.b	#1,$30(a0)	; $038E50
	cmpi.b	#$5,$30(a0)	; $038E54
	bcs.s	loc_038E62	; $038E5A
	move.b	#$0,$30(a0)	; $038E5C
loc_038E62:
	moveq	#$0,d1	; $038E62
	move.b	$30(a0),d1	; $038E64
	cmp.b	$31(a0),d1	; $038E68
	beq.s	loc_038E98	; $038E6C
	move.b	d1,$31(a0)	; $038E6E
	lsl.w	#7,d1	; $038E72
	move.w	d1,d0	; $038E74
	add.w	d0,d0	; $038E76
	add.w	d0,d1	; $038E78
	addi.l	#$392394,d1	; $038E7A
	move.w	#$6DC0,d2	; $038E80
	tst.b	(CURRENT_ACT).w	; $038E84
	beq.s	loc_038E8E	; $038E88
	move.w	#$6880,d2	; $038E8A
loc_038E8E:
	move.w	#$C0,d3	; $038E8E
	jsr	(Process_DMA_Queue).l	; $038E92
loc_038E98:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $038E98
sub_038E9E:
	lea	(PLAYER_1).w,a1	; $038E9E
	lea	$18(a0),a2	; $038EA2
	moveq	#$3,d6	; $038EA6
	move.w	(CTRL_1_HELD_LOGICAL).w,d5	; $038EA8
	bsr.s	sub_038EE8	; $038EAC
	bclr	#$0,$4(a0)	; $038EAE
	btst	#$0,$2A(a1)	; $038EB4
	beq.s	loc_038EC2	; $038EBA
	bset	#$0,$4(a0)	; $038EBC
loc_038EC2:
	lea	(PLAYER_2).w,a1	; $038EC2
	lea	$1E(a0),a2	; $038EC6
	moveq	#$4,d6	; $038ECA
	move.w	(CTRL_2_HELD_LOGICAL).w,d5	; $038ECC
	bsr.s	sub_038EE8	; $038ED0
	move.b	$4(a0),d0	; $038ED2
	add.b	$2A(a1),d0	; $038ED6
	andi.b	#$1,d0	; $038EDA
	beq.s	locret_038EE6	; $038EDE
	move.b	#$5,$5(a2)	; $038EE0
locret_038EE6:
	rts	; $038EE6
sub_038EE8:
	btst	d6,$2A(a0)	; $038EE8
	bne.s	loc_038F3C	; $038EEC
	tst.w	$1A(a1)	; $038EEE
	bne.s	locret_038F3A	; $038EF2
	moveq	#$0,d1	; $038EF4
	move.b	$1E(a1),d1	; $038EF6
	add.w	$14(a1),d1	; $038EFA
	addq.w	#1,d1	; $038EFE
	cmp.w	(WATER_LEVEL).w,d1	; $038F00
	bne.s	locret_038F3A	; $038F04
	move.w	$18(a1),d0	; $038F06
	bpl.s	loc_038F0E	; $038F0A
	neg.w	d0	; $038F0C
loc_038F0E:
	cmpi.w	#$700,d0	; $038F0E
	bcs.s	locret_038F3A	; $038F12
	bset	d6,$2A(a0)	; $038F14
	move.w	$10(a1),(a2)	; $038F18
	move.w	(WATER_LEVEL).w,$2(a2)	; $038F1C
	move.b	#$0,$5(a2)	; $038F22
	bclr	#$0,$2A(a1)	; $038F28
	tst.w	$18(a1)	; $038F2E
	bpl.s	locret_038F3A	; $038F32
	bset	#$0,$2A(a1)	; $038F34
locret_038F3A:
	rts	; $038F3A
loc_038F3C:
	move.w	d5,d0	; $038F3C
	andi.w	#$70,d0	; $038F3E
	bne.s	loc_038FBC	; $038F42
	move.w	(WATER_LEVEL).w,d0	; $038F44
	moveq	#$0,d1	; $038F48
	move.b	$1E(a1),d1	; $038F4A
	sub.w	d1,d0	; $038F4E
	subq.w	#1,d0	; $038F50
	cmp.w	$14(a1),d0	; $038F52
	bhi.s	loc_038FB0	; $038F56
	move.w	$18(a1),d1	; $038F58
	bpl.s	loc_038F60	; $038F5C
	neg.w	d1	; $038F5E
loc_038F60:
	cmpi.w	#$700,d1	; $038F60
	bcs.s	loc_038FB0	; $038F64
	move.w	d0,$14(a1)	; $038F66
	move.w	#$0,$1A(a1)	; $038F6A
	move.w	$10(a1),(a2)	; $038F70
	move.w	(WATER_LEVEL).w,$2(a2)	; $038F74
	btst	#$1,$2A(a1)	; $038F7A
	beq.s	locret_038FBA	; $038F80
	andi.w	#$C00,d5	; $038F82
	bne.s	locret_038FBA	; $038F86
	move.w	#$C,d1	; $038F88
	move.w	$18(a1),d0	; $038F8C
	beq.s	loc_038FB0	; $038F90
	bmi.s	loc_038FA2	; $038F92
	sub.w	d1,d0	; $038F94
	bcc.s	loc_038F9C	; $038F96
	move.w	#$0,d0	; $038F98
loc_038F9C:
	move.w	d0,$18(a1)	; $038F9C
	bra.s	locret_038FBA	; $038FA0
loc_038FA2:
	add.w	d1,d0	; $038FA2
	bcc.s	loc_038FAA	; $038FA4
	move.w	#$0,d0	; $038FA6
loc_038FAA:
	move.w	d0,$18(a1)	; $038FAA
	bra.s	locret_038FBA	; $038FAE
loc_038FB0:
	bclr	d6,$2A(a0)	; $038FB0
	move.b	#$5,$5(a2)	; $038FB4
locret_038FBA:
	rts	; $038FBA
loc_038FBC:
	bclr	d6,$2A(a0)	; $038FBC
	move.b	#$5,$5(a2)	; $038FC0
	move.w	#$F980,$1A(a1)	; $038FC6
	bset	#$1,$2A(a1)	; $038FCC
	move.b	#$1,$40(a1)	; $038FD2
	move.b	#$E,$1E(a1)	; $038FD8
	move.b	#$7,$1F(a1)	; $038FDE
	move.b	#$2,$20(a1)	; $038FE4
	bset	#$2,$2A(a1)	; $038FEA
	rts	; $038FF0
Map_HCZWaterSplash:
	dc.b $00,$0A,$00,$0A,$00,$0A,$00,$0A,$00,$26	; $038FF2 data
Frame_237C6A:
	dc.b $00,$02,$F0,$0B,$00,$00,$FF,$E8,$F0,$0B,$00,$0C,$00,$00	; $038FFC data
Frame_247C78:
	dc.b $00,$00	; $03900A data
Map_HCZWaterSplash2:
	dc.b $00,$0C,$00,$0C,$00,$0C,$00,$0C,$00,$0C,$FF,$FE	; $03900C data
Frame_237C86:
	dc.b $00,$02,$F0,$0D,$00,$00,$FF,$C8,$F0,$05,$00,$08,$FF,$E8	; $039018 data
Obj_TensionBridge:
	move.l	#loc_039170,(a0)	; $039026
	move.l	#$39982,$C(a0)	; $03902C
	move.w	#$4038,$A(a0)	; $039034
	move.w	#$200,$8(a0)	; $03903A
	cmpi.b	#$5,(CURRENT_ZONE).w	; $039040
	bne.s	loc_03906E	; $039046
	move.l	#loc_039212,(a0)	; $039048
	move.l	#$3994A,$C(a0)	; $03904E
	move.w	#$43B6,$A(a0)	; $039056
	tst.b	$2C(a0)	; $03905C
	bpl.s	loc_03906E	; $039060
	move.l	#loc_0392D6,(a0)	; $039062
	andi.b	#$7F,$2C(a0)	; $039068
loc_03906E:
	tst.b	$2C(a0)	; $03906E
	bpl.s	loc_039080	; $039072
	move.l	#loc_039146,(a0)	; $039074
	andi.b	#$7F,$2C(a0)	; $03907A
loc_039080:
	move.b	#$4,$4(a0)	; $039080
	move.b	#$80,$7(a0)	; $039086
	move.b	#$8,$6(a0)	; $03908C
	move.w	$14(a0),d2	; $039092
	move.w	d2,$3C(a0)	; $039096
	move.w	$10(a0),d3	; $03909A
	lea	$2C(a0),a2	; $03909E
	moveq	#$0,d1	; $0390A2
	move.b	(a2),d1	; $0390A4
	move.w	d1,d0	; $0390A6
	lsr.w	#1,d0	; $0390A8
	lsl.w	#4,d0	; $0390AA
	sub.w	d0,d3	; $0390AC
	swap	d1	; $0390AE
	move.w	#$8,d1	; $0390B0
	bsr.s	sub_0390E6	; $0390B4
	move.w	$30(a1),d0	; $0390B6
	subq.w	#8,d0	; $0390BA
	move.w	d0,$10(a1)	; $0390BC
	move.l	a1,$30(a0)	; $0390C0
	swap	d1	; $0390C4
	subq.w	#8,d1	; $0390C6
	bls.s	loc_0390E2	; $0390C8
	move.w	d1,d4	; $0390CA
	bsr.s	sub_0390E6	; $0390CC
	move.l	a1,$34(a0)	; $0390CE
	move.w	d4,d0	; $0390D2
	add.w	d0,d0	; $0390D4
	add.w	d4,d0	; $0390D6
	move.w	$18(a1,d0.w),d0	; $0390D8
	subq.w	#8,d0	; $0390DC
	move.w	d0,$10(a1)	; $0390DE
loc_0390E2:
	bra.w	loc_039170	; $0390E2
sub_0390E6:
	jsr	(Create_New_Sprite3_01B458).l	; $0390E6
	bne.s	locret_039144	; $0390EC
	move.l	#loc_03920C,(a1)	; $0390EE
	move.w	$10(a0),$10(a1)	; $0390F4
	move.w	$14(a0),$14(a1)	; $0390FA
	move.l	$C(a0),$C(a1)	; $039100
	move.w	$A(a0),$A(a1)	; $039106
	move.b	$4(a0),$4(a1)	; $03910C
	move.w	$8(a0),$8(a1)	; $039112
	bset	#$6,$4(a1)	; $039118
	move.b	#$40,$7(a1)	; $03911E
	move.b	#$8,$6(a1)	; $039124
	move.w	d1,$16(a1)	; $03912A
	subq.b	#1,d1	; $03912E
	lea	$18(a1),a2	; $039130
loc_039134:
	move.w	d3,(a2)+	; $039134
	move.w	d2,(a2)+	; $039136
	move.w	#$0,(a2)+	; $039138
	addi.w	#$10,d3	; $03913C
	dbf	d1,loc_039134	; $039140
locret_039144:
	rts	; $039144
loc_039146:
	move.b	$2C(a0),d0	; $039146
	andi.w	#$F,d0	; $03914A
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $03914E
	lea	$0(a3,d0.w),a3	; $039152
	tst.b	(a3)	; $039156
	beq.s	loc_039170	; $039158
	move.l	#loc_03929C,(a0)	; $03915A
	move.b	#$E,$34(a0)	; $039160
	move.l	#$39274,d4	; $039166
	bra.w	loc_039358	; $03916C
loc_039170:
	move.b	$2A(a0),d0	; $039170
	andi.b	#$18,d0	; $039174
	bne.s	loc_039186	; $039178
	tst.b	$3E(a0)	; $03917A
	beq.s	loc_0391B2	; $03917E
	subq.b	#4,$3E(a0)	; $039180
	bra.s	loc_0391AE	; $039184
loc_039186:
	andi.b	#$10,d0	; $039186
	beq.s	loc_0391A2	; $03918A
	move.b	$3F(a0),d0	; $03918C
	sub.b	$3B(a0),d0	; $039190
	beq.s	loc_0391A2	; $039194
	bcc.s	loc_03919E	; $039196
	addq.b	#1,$3F(a0)	; $039198
	bra.s	loc_0391A2	; $03919C
loc_03919E:
	subq.b	#1,$3F(a0)	; $03919E
loc_0391A2:
	cmpi.b	#$40,$3E(a0)	; $0391A2
	beq.s	loc_0391AE	; $0391A8
	addq.b	#4,$3E(a0)	; $0391AA
loc_0391AE:
	bsr.w	sub_039652	; $0391AE
loc_0391B2:
	moveq	#$0,d1	; $0391B2
	move.b	$2C(a0),d1	; $0391B4
	lsl.w	#3,d1	; $0391B8
	move.w	d1,d2	; $0391BA
	addq.w	#8,d1	; $0391BC
	add.w	d2,d2	; $0391BE
	moveq	#$8,d3	; $0391C0
	move.w	$10(a0),d4	; $0391C2
	bsr.w	sub_039418	; $0391C6
loc_0391CA:
	move.w	$10(a0),d0	; $0391CA
	andi.w	#$FF80,d0	; $0391CE
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $0391D2
	cmpi.w	#$280,d0	; $0391D6
	bhi.s	loc_0391DE	; $0391DA
	rts	; $0391DC
loc_0391DE:
	movea.l	$30(a0),a1	; $0391DE
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $0391E2
	cmpi.b	#$8,$2C(a0)	; $0391E8
	bls.s	loc_0391FA	; $0391EE
	movea.l	$34(a0),a1	; $0391F0
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $0391F4
loc_0391FA:
	move.w	$48(a0),d0	; $0391FA
	beq.s	loc_039206	; $0391FE
	movea.w	d0,a2	; $039200
	bclr	#$7,(a2)	; $039202
loc_039206:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $039206
loc_03920C:
	jmp	(Draw_Sprite_01A5CE).l	; $03920C
loc_039212:
	move.b	$2A(a0),d0	; $039212
	andi.b	#$18,d0	; $039216
	bne.s	loc_039228	; $03921A
	tst.b	$3E(a0)	; $03921C
	beq.s	loc_039254	; $039220
	subq.b	#4,$3E(a0)	; $039222
	bra.s	loc_039250	; $039226
loc_039228:
	andi.b	#$10,d0	; $039228
	beq.s	loc_039244	; $03922C
	move.b	$3F(a0),d0	; $03922E
	sub.b	$3B(a0),d0	; $039232
	beq.s	loc_039244	; $039236
	bcc.s	loc_039240	; $039238
	addq.b	#1,$3F(a0)	; $03923A
	bra.s	loc_039244	; $03923E
loc_039240:
	subq.b	#1,$3F(a0)	; $039240
loc_039244:
	cmpi.b	#$40,$3E(a0)	; $039244
	beq.s	loc_039250	; $03924A
	addq.b	#4,$3E(a0)	; $03924C
loc_039250:
	bsr.w	sub_039652	; $039250
loc_039254:
	moveq	#$0,d1	; $039254
	move.b	$2C(a0),d1	; $039256
	lsl.w	#3,d1	; $03925A
	move.w	d1,d2	; $03925C
	addq.w	#8,d1	; $03925E
	add.w	d2,d2	; $039260
	moveq	#$8,d3	; $039262
	move.w	$10(a0),d4	; $039264
	bsr.w	sub_039418	; $039268
	bsr.w	sub_0395A2	; $03926C
	bra.w	loc_0391CA	; $039270
loc_039274:
	tst.b	$34(a0)	; $039274
	beq.s	loc_039284	; $039278
	subq.b	#1,$34(a0)	; $03927A
	jmp	(Draw_Sprite_01A5CE).l	; $03927E
loc_039284:
	jsr	(MoveSprite_01A584).l	; $039284
	tst.b	$4(a0)	; $03928A
	bpl.s	loc_039296	; $03928E
	jmp	(Draw_Sprite_01A5CE).l	; $039290
loc_039296:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $039296
loc_03929C:
	tst.b	$34(a0)	; $03929C
	beq.s	loc_0392A8	; $0392A0
	subq.b	#1,$34(a0)	; $0392A2
	rts	; $0392A6
loc_0392A8:
	bclr	#$3,$2A(a0)	; $0392A8
	beq.s	loc_0392BC	; $0392AE
	bclr	#$3,($FFFFB02A).w	; $0392B0
	bset	#$1,($FFFFB02A).w	; $0392B6
loc_0392BC:
	bclr	#$4,$2A(a0)	; $0392BC
	beq.s	loc_0392D0	; $0392C2
	bclr	#$3,($FFFFB074).w	; $0392C4
	bset	#$1,($FFFFB074).w	; $0392CA
loc_0392D0:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $0392D0
loc_0392D6:
	bsr.w	sub_039704	; $0392D6
	move.l	#loc_0392E0,(a0)	; $0392DA
loc_0392E0:
	move.b	$2A(a0),d0	; $0392E0
	andi.b	#$18,d0	; $0392E4
	bne.s	loc_0392F6	; $0392E8
	tst.b	$3E(a0)	; $0392EA
	beq.s	loc_039338	; $0392EE
	subq.b	#4,$3E(a0)	; $0392F0
	bra.s	loc_039334	; $0392F4
loc_0392F6:
	moveq	#$0,d1	; $0392F6
	move.b	$2C(a0),d1	; $0392F8
	lsl.w	#3,d1	; $0392FC
	move.w	d1,d2	; $0392FE
	addq.w	#8,d1	; $039300
	add.w	d2,d2	; $039302
	bsr.w	sub_039568	; $039304
	move.b	$2A(a0),d0	; $039308
	andi.b	#$10,d0	; $03930C
	beq.s	loc_039328	; $039310
	move.b	$3F(a0),d0	; $039312
	sub.b	$3B(a0),d0	; $039316
	beq.s	loc_039328	; $03931A
	bcc.s	loc_039324	; $03931C
	addq.b	#1,$3F(a0)	; $03931E
	bra.s	loc_039328	; $039322
loc_039324:
	subq.b	#1,$3F(a0)	; $039324
loc_039328:
	cmpi.b	#$40,$3E(a0)	; $039328
	beq.s	loc_039334	; $03932E
	addq.b	#4,$3E(a0)	; $039330
loc_039334:
	bsr.w	sub_039704	; $039334
loc_039338:
	moveq	#$0,d1	; $039338
	move.b	$2C(a0),d1	; $03933A
	lsl.w	#3,d1	; $03933E
	move.w	d1,d2	; $039340
	addq.w	#8,d1	; $039342
	add.w	d2,d2	; $039344
	moveq	#$8,d3	; $039346
	move.w	$10(a0),d4	; $039348
	bsr.w	sub_0394BA	; $03934C
	bsr.w	sub_0395A2	; $039350
	bra.w	loc_0391CA	; $039354
loc_039358:
	movea.l	$30(a0),a3	; $039358
	bsr.s	sub_03936E	; $03935C
	cmpi.b	#$8,$2C(a0)	; $03935E
	bls.s	locret_03936C	; $039364
	movea.l	$34(a0),a3	; $039366
	bsr.s	sub_03936E	; $03936A
locret_03936C:
	rts	; $03936C
sub_03936E:
	lea	(byte_039408).l,a4	; $03936E
	lea	$18(a3),a2	; $039374
	move.w	$16(a3),d6	; $039378
	subq.w	#1,d6	; $03937C
	bclr	#$6,$4(a3)	; $03937E
	movea.l	a3,a1	; $039384
	bra.s	loc_039390	; $039386
loc_039388:
	jsr	(Create_New_Sprite3_01B458).l	; $039388
	bne.s	loc_0393F4	; $03938E
loc_039390:
	move.l	d4,(a1)	; $039390
	move.l	$C(a3),$C(a1)	; $039392
	move.b	$4(a3),$4(a1)	; $039398
	move.w	$A(a3),$A(a1)	; $03939E
	move.w	$8(a3),$8(a1)	; $0393A4
	move.b	$7(a3),$7(a1)	; $0393AA
	move.b	$6(a3),$6(a1)	; $0393B0
	move.w	$8(a3),$8(a1)	; $0393B6
	move.w	(a2)+,$10(a1)	; $0393BC
	move.w	(a2)+,$14(a1)	; $0393C0
	move.w	(a2)+,d0	; $0393C4
	move.b	d0,$22(a1)	; $0393C6
	move.b	(a4)+,$34(a1)	; $0393CA
	movea.l	a1,a5	; $0393CE
	jsr	(Create_New_Sprite3_01B458).l	; $0393D0
	bne.s	loc_0393F4	; $0393D6
	move.l	#loc_01D6B0,(a1)	; $0393D8
	move.w	$10(a5),$10(a1)	; $0393DE
	move.w	$14(a5),$14(a1)	; $0393E4
	move.b	-$1(a4),$24(a1)	; $0393EA
	dbf	d6,loc_039388	; $0393F0
loc_0393F4:
	move.w	#$0,$18(a3)	; $0393F4
	move.w	#$0,$1A(a3)	; $0393FA
	moveq	#-$7D,d0	; $039400
	jmp	(loc_00160A).l	; $039402
byte_039408:
	dc.b $08,$10,$0C,$0E,$06,$0A,$04,$02,$08,$10,$0C,$0E,$06,$0A,$04,$02	; $039408 data
sub_039418:
	lea	(PLAYER_2).w,a1	; $039418
	moveq	#$4,d6	; $03941C
	moveq	#$3B,d5	; $03941E
	movem.l	d1/d2/d3/d4,-(a7)	; $039420
	bsr.s	sub_039432	; $039424
	movem.l	(a7)+,d1/d2/d3/d4	; $039426
	lea	(PLAYER_1).w,a1	; $03942A
	subq.b	#1,d6	; $03942E
	moveq	#$3F,d5	; $039430
sub_039432:
	btst	d6,$2A(a0)	; $039432
	beq.s	loc_039496	; $039436
	btst	#$1,$2A(a1)	; $039438
	bne.s	loc_039452	; $03943E
	moveq	#$0,d0	; $039440
	move.w	$10(a1),d0	; $039442
	sub.w	$10(a0),d0	; $039446
	add.w	d1,d0	; $03944A
	bmi.s	loc_039452	; $03944C
	cmp.w	d2,d0	; $03944E
	bcs.s	loc_039460	; $039450
loc_039452:
	bclr	#$3,$2A(a1)	; $039452
	bclr	d6,$2A(a0)	; $039458
	moveq	#$0,d4	; $03945C
	rts	; $03945E
loc_039460:
	lsr.w	#4,d0	; $039460
	move.b	d0,$0(a0,d5.w)	; $039462
	movea.l	$30(a0),a2	; $039466
	cmpi.w	#$8,d0	; $03946A
	bcs.s	loc_039478	; $03946E
	movea.l	$34(a0),a2	; $039470
	subi.w	#$8,d0	; $039474
loc_039478:
	add.w	d0,d0	; $039478
	move.w	d0,d1	; $03947A
	add.w	d0,d0	; $03947C
	add.w	d1,d0	; $03947E
	move.w	$1A(a2,d0.w),d0	; $039480
	subq.w	#8,d0	; $039484
	moveq	#$0,d1	; $039486
	move.b	$1E(a1),d1	; $039488
	sub.w	d1,d0	; $03948C
	move.w	d0,$14(a1)	; $03948E
	moveq	#$0,d4	; $039492
	rts	; $039494
loc_039496:
	move.w	d1,-(a7)	; $039496
	jsr	(sub_01D450).l	; $039498
	move.w	(a7)+,d1	; $03949E
	btst	d6,$2A(a0)	; $0394A0
	beq.s	locret_0394B8	; $0394A4
	moveq	#$0,d0	; $0394A6
	move.w	$10(a1),d0	; $0394A8
	sub.w	$10(a0),d0	; $0394AC
	add.w	d1,d0	; $0394B0
	lsr.w	#4,d0	; $0394B2
	move.b	d0,$0(a0,d5.w)	; $0394B4
locret_0394B8:
	rts	; $0394B8
sub_0394BA:
	lea	(PLAYER_2).w,a1	; $0394BA
	moveq	#$4,d6	; $0394BE
	moveq	#$3B,d5	; $0394C0
	movem.l	d1/d2/d3/d4,-(a7)	; $0394C2
	bsr.s	sub_0394D4	; $0394C6
	movem.l	(a7)+,d1/d2/d3/d4	; $0394C8
	lea	(PLAYER_1).w,a1	; $0394CC
	subq.b	#1,d6	; $0394D0
	moveq	#$3F,d5	; $0394D2
sub_0394D4:
	btst	d6,$2A(a0)	; $0394D4
	beq.s	loc_039534	; $0394D8
	btst	#$1,$2A(a1)	; $0394DA
	bne.s	loc_0394F4	; $0394E0
	moveq	#$0,d0	; $0394E2
	move.w	$10(a1),d0	; $0394E4
	sub.w	$10(a0),d0	; $0394E8
	add.w	d1,d0	; $0394EC
	bmi.s	loc_0394F4	; $0394EE
	cmp.w	d2,d0	; $0394F0
	bcs.s	loc_039502	; $0394F2
loc_0394F4:
	bclr	#$3,$2A(a1)	; $0394F4
	bclr	d6,$2A(a0)	; $0394FA
	moveq	#$0,d4	; $0394FE
	rts	; $039500
loc_039502:
	lsr.w	#4,d0	; $039502
	movea.l	$30(a0),a2	; $039504
	cmpi.w	#$8,d0	; $039508
	bcs.s	loc_039516	; $03950C
	movea.l	$34(a0),a2	; $03950E
	subi.w	#$8,d0	; $039512
loc_039516:
	add.w	d0,d0	; $039516
	move.w	d0,d1	; $039518
	add.w	d0,d0	; $03951A
	add.w	d1,d0	; $03951C
	move.w	$1A(a2,d0.w),d0	; $03951E
	subq.w	#8,d0	; $039522
	moveq	#$0,d1	; $039524
	move.b	$1E(a1),d1	; $039526
	sub.w	d1,d0	; $03952A
	move.w	d0,$14(a1)	; $03952C
	moveq	#$0,d4	; $039530
	rts	; $039532
loc_039534:
	bsr.s	sub_039538	; $039534
	rts	; $039536
sub_039538:
	tst.w	$1A(a1)	; $039538
	bmi.s	locret_039566	; $03953C
	move.w	$10(a1),d0	; $03953E
	sub.w	$10(a0),d0	; $039542
	add.w	d1,d0	; $039546
	bmi.s	locret_039566	; $039548
	cmp.w	d2,d0	; $03954A
	bcc.s	locret_039566	; $03954C
	lsr.w	#4,d0	; $03954E
	move.w	d0,d3	; $039550
	add.w	d0,d0	; $039552
	add.w	d0,d3	; $039554
	neg.w	d3	; $039556
	addq.w	#8,d3	; $039558
	move.w	$14(a0),d0	; $03955A
	sub.w	d3,d0	; $03955E
	jmp	(loc_01D492).l	; $039560
locret_039566:
	rts	; $039566
sub_039568:
	lea	(PLAYER_2).w,a1	; $039568
	moveq	#$4,d6	; $03956C
	moveq	#$3B,d5	; $03956E
	bsr.s	sub_03957A	; $039570
	lea	(PLAYER_1).w,a1	; $039572
	subq.b	#1,d6	; $039576
	moveq	#$3F,d5	; $039578
sub_03957A:
	btst	d6,$2A(a0)	; $03957A
	beq.s	locret_0395A0	; $03957E
	btst	#$1,$2A(a1)	; $039580
	bne.s	locret_0395A0	; $039586
	moveq	#$0,d0	; $039588
	move.w	$10(a1),d0	; $03958A
	sub.w	$10(a0),d0	; $03958E
	add.w	d1,d0	; $039592
	bmi.s	locret_0395A0	; $039594
	cmp.w	d2,d0	; $039596
	bcc.s	locret_0395A0	; $039598
	lsr.w	#4,d0	; $03959A
	move.b	d0,$0(a0,d5.w)	; $03959C
locret_0395A0:
	rts	; $0395A0
sub_0395A2:
	movea.l	$30(a0),a1	; $0395A2
	lea	$1D(a1),a1	; $0395A6
	movea.l	$34(a0),a2	; $0395AA
	lea	$1D(a2),a2	; $0395AE
	moveq	#-$2,d3	; $0395B2
	moveq	#-$2,d4	; $0395B4
	move.b	$2A(a0),d0	; $0395B6
	andi.w	#$8,d0	; $0395BA
	beq.s	loc_0395CE	; $0395BE
	tst.w	($FFFFB018).w	; $0395C0
	beq.s	loc_0395CE	; $0395C4
	move.b	$3F(a0),d0	; $0395C6
	bsr.w	sub_03961E	; $0395CA
loc_0395CE:
	move.b	$2A(a0),d0	; $0395CE
	andi.w	#$10,d0	; $0395D2
	beq.s	loc_0395E6	; $0395D6
	tst.w	($FFFFB062).w	; $0395D8
	beq.s	loc_0395E6	; $0395DC
	move.b	$3B(a0),d0	; $0395DE
	bsr.w	sub_03961E	; $0395E2
loc_0395E6:
	movea.l	$30(a0),a1	; $0395E6
	lea	$4D(a1),a2	; $0395EA
	lea	$1D(a1),a1	; $0395EE
	moveq	#$0,d1	; $0395F2
	move.b	$2C(a0),d1	; $0395F4
	subq.b	#1,d1	; $0395F8
loc_0395FA:
	tst.b	(a1)	; $0395FA
	beq.s	loc_03960A	; $0395FC
	addq.b	#1,(a1)	; $0395FE
	cmpi.b	#$C,(a1)	; $039600
	bcs.s	loc_03960A	; $039604
	move.b	#$0,(a1)	; $039606
loc_03960A:
	addq.w	#6,a1	; $03960A
	cmpa.w	a2,a1	; $03960C
	bne.s	loc_039618	; $03960E
	movea.l	$34(a0),a1	; $039610
	lea	$1D(a1),a1	; $039614
loc_039618:
	dbf	d1,loc_0395FA	; $039618
	rts	; $03961C
sub_03961E:
	cmpi.b	#$8,d0	; $03961E
	bcc.s	loc_03963A	; $039622
	move.w	d0,d1	; $039624
	add.w	d0,d0	; $039626
	add.w	d1,d0	; $039628
	add.w	d0,d0	; $03962A
	tst.b	$0(a1,d0.w)	; $03962C
	bne.s	locret_039638	; $039630
	move.b	#$1,$0(a1,d0.w)	; $039632
locret_039638:
	rts	; $039638
loc_03963A:
	subq.w	#8,d0	; $03963A
	move.w	d0,d1	; $03963C
	add.w	d0,d0	; $03963E
	add.w	d1,d0	; $039640
	add.w	d0,d0	; $039642
	tst.b	$0(a2,d0.w)	; $039644
	bne.s	locret_039650	; $039648
	move.b	#$1,$0(a2,d0.w)	; $03964A
locret_039650:
	rts	; $039650
sub_039652:
	move.b	$3E(a0),d0	; $039652
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039656
	move.w	d0,d4	; $03965C
	lea	(BridgeBendData).l,a4	; $03965E
	moveq	#$0,d0	; $039664
	move.b	$2C(a0),d0	; $039666
	lsl.w	#4,d0	; $03966A
	moveq	#$0,d3	; $03966C
	move.b	$3F(a0),d3	; $03966E
	move.w	d3,d2	; $039672
	add.w	d0,d3	; $039674
	moveq	#$0,d5	; $039676
	lea	(loc_03973A).l,a5	; $039678
	move.b	$0(a5,d3.w),d5	; $03967E
	andi.w	#$F,d3	; $039682
	lsl.w	#4,d3	; $039686
	lea	$0(a4,d3.w),a3	; $039688
	movea.l	$30(a0),a1	; $03968C
	lea	$4A(a1),a2	; $039690
	lea	$1A(a1),a1	; $039694
loc_039698:
	moveq	#$0,d0	; $039698
	move.b	(a3)+,d0	; $03969A
	addq.w	#1,d0	; $03969C
	mulu.w	d5,d0	; $03969E
	mulu.w	d4,d0	; $0396A0
	swap	d0	; $0396A2
	add.w	$3C(a0),d0	; $0396A4
	move.w	d0,(a1)	; $0396A8
	addq.w	#6,a1	; $0396AA
	cmpa.w	a2,a1	; $0396AC
	bne.s	loc_0396B8	; $0396AE
	movea.l	$34(a0),a1	; $0396B0
	lea	$1A(a1),a1	; $0396B4
loc_0396B8:
	dbf	d2,loc_039698	; $0396B8
	moveq	#$0,d0	; $0396BC
	move.b	$2C(a0),d0	; $0396BE
	moveq	#$0,d3	; $0396C2
	move.b	$3F(a0),d3	; $0396C4
	addq.b	#1,d3	; $0396C8
	sub.b	d0,d3	; $0396CA
	neg.b	d3	; $0396CC
	bmi.s	locret_039702	; $0396CE
	move.w	d3,d2	; $0396D0
	lsl.w	#4,d3	; $0396D2
	lea	$0(a4,d3.w),a3	; $0396D4
	adda.w	d2,a3	; $0396D8
	subq.w	#1,d2	; $0396DA
	bcs.s	locret_039702	; $0396DC
loc_0396DE:
	moveq	#$0,d0	; $0396DE
	move.b	-(a3),d0	; $0396E0
	addq.w	#1,d0	; $0396E2
	mulu.w	d5,d0	; $0396E4
	mulu.w	d4,d0	; $0396E6
	swap	d0	; $0396E8
	add.w	$3C(a0),d0	; $0396EA
	move.w	d0,(a1)	; $0396EE
	addq.w	#6,a1	; $0396F0
	cmpa.w	a2,a1	; $0396F2
	bne.s	loc_0396FE	; $0396F4
	movea.l	$34(a0),a1	; $0396F6
	lea	$1A(a1),a1	; $0396FA
loc_0396FE:
	dbf	d2,loc_0396DE	; $0396FE
locret_039702:
	rts	; $039702
sub_039704:
	move.b	$3E(a0),d0	; $039704
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039708
	move.w	d0,d4	; $03970E
	lea	(BridgeBendData).l,a4	; $039710
	moveq	#$0,d0	; $039716
	move.b	$2C(a0),d0	; $039718
	lsl.w	#4,d0	; $03971C
	moveq	#$0,d3	; $03971E
	move.b	$3F(a0),d3	; $039720
	move.w	d3,d2	; $039724
	add.w	d0,d3	; $039726
	moveq	#$0,d5	; $039728
	lea	(loc_03973A).l,a5	; $03972A
	move.b	$0(a5,d3.w),d5	; $039730
	andi.w	#$F,d3	; $039734
	lsl.w	#4,d3	; $039738
loc_03973A:
	lea	$0(a4,d3.w),a3	; $03973A
	move.w	$3C(a0),d6	; $03973E
	movea.l	$30(a0),a1	; $039742
	lea	$4A(a1),a2	; $039746
	lea	$1A(a1),a1	; $03974A
loc_03974E:
	moveq	#$0,d0	; $03974E
	move.b	(a3)+,d0	; $039750
	addq.w	#1,d0	; $039752
	mulu.w	d5,d0	; $039754
	mulu.w	d4,d0	; $039756
	swap	d0	; $039758
	add.w	d6,d0	; $03975A
	addq.w	#3,d6	; $03975C
	move.w	d0,(a1)	; $03975E
	addq.w	#6,a1	; $039760
	cmpa.w	a2,a1	; $039762
	bne.s	loc_03976E	; $039764
	movea.l	$34(a0),a1	; $039766
	lea	$1A(a1),a1	; $03976A
loc_03976E:
	dbf	d2,loc_03974E	; $03976E
	moveq	#$0,d0	; $039772
	move.b	$2C(a0),d0	; $039774
	moveq	#$0,d3	; $039778
	move.b	$3F(a0),d3	; $03977A
	addq.b	#1,d3	; $03977E
	sub.b	d0,d3	; $039780
	neg.b	d3	; $039782
	bmi.s	locret_0397B8	; $039784
	move.w	d3,d2	; $039786
	lsl.w	#4,d3	; $039788
	lea	$0(a4,d3.w),a3	; $03978A
	adda.w	d2,a3	; $03978E
	subq.w	#1,d2	; $039790
	bcs.s	locret_0397B8	; $039792
loc_039794:
	moveq	#$0,d0	; $039794
	move.b	-(a3),d0	; $039796
	addq.w	#1,d0	; $039798
	mulu.w	d5,d0	; $03979A
	mulu.w	d4,d0	; $03979C
	swap	d0	; $03979E
	add.w	d6,d0	; $0397A0
	addq.w	#3,d6	; $0397A2
	move.w	d0,(a1)	; $0397A4
	addq.w	#6,a1	; $0397A6
	cmpa.w	a2,a1	; $0397A8
	bne.s	loc_0397B4	; $0397AA
	movea.l	$34(a0),a1	; $0397AC
	lea	$1A(a1),a1	; $0397B0
loc_0397B4:
	dbf	d2,loc_039794	; $0397B4
locret_0397B8:
	rts	; $0397B8
	dc.b $02,$04,$06,$08,$08,$06,$04,$02,$00,$00,$00,$00,$00,$00,$00,$00	; $0397BA data
	dc.b $02,$04,$06,$08,$0A,$08,$06,$04,$02,$00,$00,$00,$00,$00,$00,$00	; $0397CA data
	dc.b $02,$04,$06,$08,$0A,$0A,$08,$06,$04,$02,$00,$00,$00,$00,$00,$00	; $0397DA data
	dc.b $02,$04,$06,$08,$0A,$0C,$0A,$08,$06,$04,$02,$00,$00,$00,$00,$00	; $0397EA data
	dc.b $02,$04,$06,$08,$0A,$0C,$0C,$0A,$08,$06,$04,$02,$00,$00,$00,$00	; $0397FA data
	dc.b $02,$04,$06,$08,$0A,$0C,$0E,$0C,$0A,$08,$06,$04,$02,$00,$00,$00	; $03980A data
	dc.b $02,$04,$06,$08,$0A,$0C,$0E,$0E,$0C,$0A,$08,$06,$04,$02,$00,$00	; $03981A data
	dc.b $02,$04,$06,$08,$0A,$0C,$0E,$10,$0E,$0C,$0A,$08,$06,$04,$02,$00	; $03982A data
	dc.b $02,$04,$06,$08,$0A,$0C,$0E,$10,$10,$0E,$0C,$0A,$08,$06,$04,$02	; $03983A data
BridgeBendData:
	dc.b $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03984A data
	dc.b $B5,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03985A data
	dc.b $7E,$DB,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03986A data
	dc.b $61,$B5,$EC,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03987A data
	dc.b $4A,$93,$CD,$F3,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03988A data
	dc.b $3E,$7E,$B0,$DB,$F6,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $03989A data
	dc.b $38,$6D,$9D,$C5,$E4,$F8,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00	; $0398AA data
	dc.b $31,$61,$8E,$B5,$D4,$EC,$FB,$FF,$00,$00,$00,$00,$00,$00,$00,$00	; $0398BA data
	dc.b $2B,$56,$7E,$A2,$C1,$DB,$EE,$FB,$FF,$00,$00,$00,$00,$00,$00,$00	; $0398CA data
	dc.b $25,$4A,$73,$93,$B0,$CD,$E1,$F3,$FC,$FF,$00,$00,$00,$00,$00,$00	; $0398DA data
	dc.b $1F,$44,$67,$88,$A7,$BD,$D4,$E7,$F4,$FD,$FF,$00,$00,$00,$00,$00	; $0398EA data
	dc.b $1F,$3E,$5C,$7E,$98,$B0,$C9,$DB,$EA,$F6,$FD,$FF,$00,$00,$00,$00	; $0398FA data
	dc.b $19,$38,$56,$73,$8E,$A7,$BD,$D1,$E1,$EE,$F8,$FE,$FF,$00,$00,$00	; $03990A data
	dc.b $19,$38,$50,$6D,$83,$9D,$B0,$C5,$D8,$E4,$F1,$F8,$FE,$FF,$00,$00	; $03991A data
	dc.b $19,$31,$4A,$67,$7E,$93,$A7,$BD,$CD,$DB,$E7,$F3,$F9,$FE,$FF,$00	; $03992A data
	dc.b $19,$31,$4A,$61,$78,$8E,$A2,$B5,$C5,$D4,$E1,$EC,$F4,$FB,$FE,$FF	; $03993A data
Map_ICZTensionBridge:
	dc.b $00,$18,$00,$18,$00,$18,$00,$20,$00,$20,$00,$20,$00,$28,$00,$28	; $03994A data
	dc.b $00,$28,$00,$30,$00,$30,$00,$30	; $03995A data
word_039962:
	dc.b $00,$01,$F8,$05,$00,$7E,$FF,$F8	; $039962 data
word_03996A:
	dc.b $00,$01,$F8,$05,$00,$82,$FF,$F8	; $03996A data
word_039972:
	dc.b $00,$01,$F9,$05,$00,$86,$FF,$F9	; $039972 data
word_03997A:
	dc.b $00,$01,$F8,$05,$00,$8A,$FF,$F8	; $03997A data
Map_TensionBridge:
	dc.b $00,$04,$00,$0C	; $039982 data
word_039986:
	dc.b $00,$01,$F8,$05,$00,$04,$FF,$F8	; $039986 data
word_03998E:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $03998E data
byte_039996:
	dc.b $02,$04,$04,$04,$04,$04,$0C,$00	; $039996 data
byte_03999E:
	dc.b $02,$04,$06,$06,$06,$06,$08,$08,$08,$08,$0A,$0A,$00,$00	; $03999E data
byte_0399AC:
	dc.b $02,$04,$06,$06,$06,$06,$08,$08,$08,$08,$0A,$00	; $0399AC data
byte_0399B8:
	dc.b $02,$04,$06,$06,$06,$06,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08	; $0399B8 data
	dc.b $08,$08,$0E,$00	; $0399C8 data
word_0399CC:
	dc.b $08,$40,$01,$20,$00,$03,$99,$96,$15,$40,$06,$20,$00,$03,$99,$9E	; $0399CC data
	dc.b $17,$40,$03,$A0,$00,$03,$99,$9E,$1C,$C0,$06,$20,$00,$03,$99,$96	; $0399DC data
	dc.b $1F,$C0,$02,$A0,$00,$03,$99,$AC,$24,$C0,$02,$20,$00,$03,$99,$B8	; $0399EC data
	dc.b $26,$C0,$01,$20,$00,$03,$99,$96,$30,$40,$06,$20,$00,$03,$99,$9E	; $0399FC data
Obj_HCZTwistingLoop:
	move.b	$2C(a0),d0	; $039A0C
	andi.w	#$7F,d0	; $039A10
	lsl.w	#3,d0	; $039A14
	lea	word_0399CC(pc,d0.w),a1	; $039A16
	move.w	(a1)+,$30(a0)	; $039A1A
	move.w	(a1)+,$32(a0)	; $039A1E
	move.l	(a1)+,$40(a0)	; $039A22
	move.l	#loc_039A2C,(a0)	; $039A26
loc_039A2C:
	lea	(PLAYER_1).w,a1	; $039A2C
	lea	$34(a0),a4	; $039A30
	bsr.s	sub_039A52	; $039A34
	lea	(PLAYER_2).w,a1	; $039A36
	lea	$3A(a0),a4	; $039A3A
	bsr.s	sub_039A52	; $039A3E
	move.b	$34(a0),d0	; $039A40
	add.b	$3A(a0),d0	; $039A44
	beq.s	loc_039A4C	; $039A48
	rts	; $039A4A
loc_039A4C:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $039A4C
sub_039A52:
	moveq	#$0,d0	; $039A52
	move.b	(a4),d0	; $039A54
	move.w	off_039A82(pc,d0.w),d0	; $039A56
	jsr	off_039A82(pc,d0.w)	; $039A5A
	tst.b	(a4)	; $039A5E
	beq.s	locret_039A80	; $039A60
	bsr.w	sub_039B98	; $039A62
	moveq	#$0,d0	; $039A66
	move.w	$2(a4),d0	; $039A68
	divu.w	#$60,d0	; $039A6C
	movea.l	$40(a0),a2	; $039A70
	move.b	$0(a2,d0.w),(a4)	; $039A74
	bne.s	locret_039A80	; $039A78
	move.b	#$0,$2E(a1)	; $039A7A
locret_039A80:
	rts	; $039A80
off_039A82:
	dc.w loc_039A92-off_039A82	; $039A82
	dc.w loc_039BEC-off_039A82	; $039A84
	dc.w loc_039C46-off_039A82	; $039A86
	dc.w loc_039C7E-off_039A82	; $039A88
	dc.w loc_039CAE-off_039A82	; $039A8A
	dc.w loc_039CEE-off_039A82	; $039A8C
	dc.w loc_039D1E-off_039A82	; $039A8E
	dc.w loc_039D4E-off_039A82	; $039A90
loc_039A92:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $039A92
	bne.w	locret_039B26	; $039A96
	tst.b	$2C(a0)	; $039A9A
	bmi.w	loc_039B28	; $039A9E
	move.w	$10(a1),d0	; $039AA2
	sub.w	$10(a0),d0	; $039AA6
	addi.w	#$8,d0	; $039AAA
	cmpi.w	#$10,d0	; $039AAE
	bcc.s	locret_039B26	; $039AB2
	move.w	$14(a1),d1	; $039AB4
	sub.w	$14(a0),d1	; $039AB8
	cmpi.w	#$30,d1	; $039ABC
	bcc.s	locret_039B26	; $039AC0
	tst.b	$2E(a1)	; $039AC2
	bne.s	locret_039B26	; $039AC6
	btst	#$0,$2A(a0)	; $039AC8
	beq.s	loc_039AE2	; $039ACE
	tst.w	$1C(a1)	; $039AD0
	bpl.s	locret_039B26	; $039AD4
	tst.w	$18(a1)	; $039AD6
	bpl.s	locret_039B26	; $039ADA
	neg.w	$1C(a1)	; $039ADC
	bra.s	loc_039AE8	; $039AE0
loc_039AE2:
	tst.w	$1C(a1)	; $039AE2
	bmi.s	locret_039B26	; $039AE6
loc_039AE8:
	addq.b	#2,(a4)	; $039AE8
	move.b	#$1,$2E(a1)	; $039AEA
	move.b	#$2,$20(a1)	; $039AF0
	move.b	#$E,$1E(a1)	; $039AF6
	move.b	#$7,$1F(a1)	; $039AFC
	move.b	#$2,$20(a1)	; $039B02
	bset	#$2,$2A(a1)	; $039B08
	bclr	#$5,$2A(a1)	; $039B0E
	move.b	#$28,$26(a1)	; $039B14
	move.w	$14(a1),d1	; $039B1A
	sub.w	$32(a0),d1	; $039B1E
	move.w	d1,$2(a4)	; $039B22
locret_039B26:
	rts	; $039B26
loc_039B28:
	move.w	$10(a1),d0	; $039B28
	sub.w	$10(a0),d0	; $039B2C
	addi.w	#$10,d0	; $039B30
	cmpi.w	#$20,d0	; $039B34
	bcc.s	locret_039B26	; $039B38
	move.w	$14(a1),d1	; $039B3A
	sub.w	$14(a0),d1	; $039B3E
	addi.w	#$10,d1	; $039B42
	cmpi.w	#$10,d1	; $039B46
	bcc.s	locret_039B26	; $039B4A
	tst.b	$2E(a1)	; $039B4C
	bne.s	locret_039B26	; $039B50
	tst.w	$1C(a1)	; $039B52
	bpl.s	locret_039B26	; $039B56
	addq.b	#2,(a4)	; $039B58
	move.b	#$1,$2E(a1)	; $039B5A
	move.b	#$2,$20(a1)	; $039B60
	move.b	#$E,$1E(a1)	; $039B66
	move.b	#$7,$1F(a1)	; $039B6C
	move.b	#$2,$20(a1)	; $039B72
	bset	#$2,$2A(a1)	; $039B78
	bclr	#$5,$2A(a1)	; $039B7E
	move.b	#$28,$26(a1)	; $039B84
	move.w	$14(a1),d1	; $039B8A
	sub.w	$32(a0),d1	; $039B8E
	move.w	d1,$2(a4)	; $039B92
	rts	; $039B96
sub_039B98:
	move.b	$26(a1),d0	; $039B98
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039B9C
	muls.w	$1C(a1),d1	; $039BA2
	asr.l	#8,d1	; $039BA6
	move.w	d1,$18(a1)	; $039BA8
	muls.w	$1C(a1),d0	; $039BAC
	asr.l	#8,d0	; $039BB0
	move.w	d0,$1A(a1)	; $039BB2
	move.b	$26(a1),d0	; $039BB6
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039BBA
	muls.w	#$50,d0	; $039BC0
	asr.l	#8,d0	; $039BC4
	tst.w	$1C(a1)	; $039BC6
	bmi.s	loc_039BE0	; $039BCA
	tst.w	d0	; $039BCC
	bpl.s	loc_039BD2	; $039BCE
	asr.l	#2,d0	; $039BD0
loc_039BD2:
	cmpi.w	#$1800,$1C(a1)	; $039BD2
	bge.s	locret_039BEA	; $039BD8
	add.w	d0,$1C(a1)	; $039BDA
	rts	; $039BDE
loc_039BE0:
	tst.w	d0	; $039BE0
	bmi.s	loc_039BE6	; $039BE2
	asr.l	#2,d0	; $039BE4
loc_039BE6:
	add.w	d0,$1C(a1)	; $039BE6
locret_039BEA:
	rts	; $039BEA
loc_039BEC:
	move.w	$2(a4),d0	; $039BEC
	subi.w	#$16,d0	; $039BF0
	bcc.s	loc_039C12	; $039BF4
	tst.w	$1C(a1)	; $039BF6
	bpl.s	loc_039C10	; $039BFA
	move.b	#$0,(a4)	; $039BFC
	move.b	#$0,$2E(a1)	; $039C00
	move.b	#$70,$26(a1)	; $039C06
	bra.w	sub_039B98	; $039C0C
loc_039C10:
	moveq	#$0,d0	; $039C10
loc_039C12:
	mulu.w	#$DD,d0	; $039C12
	lsr.w	#8,d0	; $039C16
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039C18
	muls.w	#$D800,d0	; $039C1E
	swap	d0	; $039C22
	add.w	$30(a0),d0	; $039C24
	move.w	d0,$10(a1)	; $039C28
	move.w	$2(a4),d0	; $039C2C
	add.w	$32(a0),d0	; $039C30
	move.w	d0,$14(a1)	; $039C34
	move.w	$1A(a1),d0	; $039C38
	ext.l	d0	; $039C3C
	asl.l	#8,d0	; $039C3E
	add.l	d0,$2(a4)	; $039C40
	rts	; $039C44
loc_039C46:
	move.w	$2(a4),d0	; $039C46
	mulu.w	#$AA,d0	; $039C4A
	asr.w	#8,d0	; $039C4E
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039C50
	muls.w	#$D800,d0	; $039C56
	swap	d0	; $039C5A
	add.w	$30(a0),d0	; $039C5C
	move.w	d0,$10(a1)	; $039C60
	move.w	$2(a4),d0	; $039C64
	add.w	$32(a0),d0	; $039C68
	move.w	d0,$14(a1)	; $039C6C
	move.w	$1A(a1),d0	; $039C70
	ext.l	d0	; $039C74
	asl.l	#8,d0	; $039C76
	add.l	d0,$2(a4)	; $039C78
	rts	; $039C7C
loc_039C7E:
	move.w	$2(a4),d0	; $039C7E
	subi.w	#$C0,d0	; $039C82
	muls.w	#$AA,d0	; $039C86
	asr.l	#8,d0	; $039C8A
	add.w	$30(a0),d0	; $039C8C
	move.w	d0,$10(a1)	; $039C90
	move.w	$2(a4),d0	; $039C94
	add.w	$32(a0),d0	; $039C98
	move.w	d0,$14(a1)	; $039C9C
	move.w	$1A(a1),d0	; $039CA0
	ext.l	d0	; $039CA4
	asl.l	#8,d0	; $039CA6
	add.l	d0,$2(a4)	; $039CA8
	rts	; $039CAC
loc_039CAE:
	move.w	$2(a4),d0	; $039CAE
	subi.w	#$180,d0	; $039CB2
	mulu.w	#$AA,d0	; $039CB6
	asr.w	#8,d0	; $039CBA
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $039CBC
	muls.w	#$D800,d0	; $039CC2
	swap	d0	; $039CC6
	addi.w	#$100,d0	; $039CC8
	add.w	$30(a0),d0	; $039CCC
	move.w	d0,$10(a1)	; $039CD0
	move.w	$2(a4),d0	; $039CD4
	add.w	$32(a0),d0	; $039CD8
	move.w	d0,$14(a1)	; $039CDC
	move.w	$1A(a1),d0	; $039CE0
	ext.l	d0	; $039CE4
	asl.l	#8,d0	; $039CE6
	add.l	d0,$2(a4)	; $039CE8
	rts	; $039CEC
loc_039CEE:
	move.w	$2(a4),d0	; $039CEE
	subi.w	#$240,d0	; $039CF2
	muls.w	#$AA,d0	; $039CF6
	asr.l	#8,d0	; $039CFA
	add.w	$30(a0),d0	; $039CFC
	move.w	d0,$10(a1)	; $039D00
	move.w	$2(a4),d0	; $039D04
	add.w	$32(a0),d0	; $039D08
	move.w	d0,$14(a1)	; $039D0C
	move.w	$1A(a1),d0	; $039D10
	ext.l	d0	; $039D14
	asl.l	#8,d0	; $039D16
	add.l	d0,$2(a4)	; $039D18
	rts	; $039D1C
loc_039D1E:
	move.w	$2(a4),d0	; $039D1E
	subi.w	#$240,d0	; $039D22
	muls.w	#$AA,d0	; $039D26
	asr.l	#8,d0	; $039D2A
	add.w	$30(a0),d0	; $039D2C
	move.w	d0,$10(a1)	; $039D30
	move.w	$2(a4),d0	; $039D34
	add.w	$32(a0),d0	; $039D38
	move.w	d0,$14(a1)	; $039D3C
	move.w	$1A(a1),d0	; $039D40
	ext.l	d0	; $039D44
	asl.l	#8,d0	; $039D46
	add.l	d0,$2(a4)	; $039D48
	rts	; $039D4C
loc_039D4E:
	move.w	$2(a4),d0	; $039D4E
	subi.w	#$540,d0	; $039D52
	muls.w	#$AA,d0	; $039D56
	asr.l	#8,d0	; $039D5A
	add.w	$30(a0),d0	; $039D5C
	move.w	d0,$10(a1)	; $039D60
	move.w	$2(a4),d0	; $039D64
	add.w	$32(a0),d0	; $039D68
	move.w	d0,$14(a1)	; $039D6C
	move.w	$1A(a1),d0	; $039D70
	ext.l	d0	; $039D74
	asl.l	#8,d0	; $039D76
	add.l	d0,$2(a4)	; $039D78
	rts	; $039D7C
loc_039D7E:
	move.w	#$680,$A(a0)	; $039D7E
	move.l	#$347E30,$C(a0)	; $039D84
	move.w	#$100,$8(a0)	; $039D8C
	move.b	#$20,$7(a0)	; $039D92
	move.b	#$20,$6(a0)	; $039D98
	move.b	#$4,$4(a0)	; $039D9E
	move.b	#$6,$22(a0)	; $039DA4
	move.w	#$1,$20(a0)	; $039DAA
	jsr	(Create_New_Sprite3_01B458).l	; $039DB0
	bne.w	loc_039DC4	; $039DB6
	move.l	#loc_03A270,(a1)	; $039DBA
	move.w	a0,$30(a1)	; $039DC0
loc_039DC4:
	move.l	#loc_039DCA,(a0)	; $039DC4
loc_039DCA:
	lea	(PLAYER_1).w,a1	; $039DCA
	move.w	$10(a1),$10(a0)	; $039DCE
	move.w	$14(a1),$14(a0)	; $039DD4
	btst	#$1,$2A(a1)	; $039DDA
	bne.s	loc_039DEE	; $039DE0
	move.b	#$1,$20(a0)	; $039DE2
	move.l	#loc_039E30,(a0)	; $039DE8
loc_039DEE:
	lea	(Ani_SonicSnowboard).l,a1	; $039DEE
	jsr	(Animate_Sprite_01A5E4).l	; $039DF4
	jsr	(sub_03A01E).l	; $039DFA
	jmp	(Draw_Sprite_01A5CE).l	; $039E00
Ani_SonicSnowboard:
	dc.b $00,$0C,$00,$12,$00,$15,$00,$18,$00,$24,$00,$27	; $039E06 data
byte_039E12:
	dc.b $07,$06,$07,$08,$FE,$01	; $039E12 data
byte_039E18:
	dc.b $1F,$09,$FF	; $039E18 data
byte_039E1B:
	dc.b $1F,$0A,$FF	; $039E1B data
byte_039E1E:
	dc.b $07,$06,$06,$06,$06,$06,$06,$06,$07,$08,$07,$FF	; $039E1E data
byte_039E2A:
	dc.b $1F,$0B,$FF	; $039E2A data
byte_039E2D:
	dc.b $1F,$0C,$FF	; $039E2D data
loc_039E30:
	lea	(PLAYER_1).w,a2	; $039E30
	move.w	$10(a2),$10(a0)	; $039E34
	move.w	$14(a2),$14(a0)	; $039E3A
	moveq	#$0,d0	; $039E40
	move.b	$26(a2),d0	; $039E42
	addq.b	#5,d0	; $039E46
	lsr.w	#4,d0	; $039E48
	move.b	byte_039E82(pc,d0.w),$20(a0)	; $039E4A
	btst	#$1,$2A(a2)	; $039E50
	beq.s	loc_039E92	; $039E56
	move.b	#$0,$20(a0)	; $039E58
	tst.w	$18(a2)	; $039E5E
	beq.s	loc_039E72	; $039E62
	cmpi.w	#$1000,$18(a2)	; $039E64
	blt.s	loc_039E72	; $039E6A
	move.w	#$1000,$18(a2)	; $039E6C
loc_039E72:
	cmpi.w	#$FE00,$1A(a2)	; $039E72
	bge.s	loc_039EE4	; $039E78
	move.w	#$FE00,$1A(a2)	; $039E7A
	bra.s	loc_039EE4	; $039E80
byte_039E82:
	dc.b $04,$05,$02,$01,$01,$01,$01,$01,$00,$01,$02,$00,$01,$02,$00,$04	; $039E82 data
loc_039E92:
	move.b	($FFFFFE05).w,d0	; $039E92
	andi.b	#$F,d0	; $039E96
	bne.s	loc_039EA4	; $039E9A
	moveq	#-$38,d0	; $039E9C
	jsr	(loc_00160A).l	; $039E9E
loc_039EA4:
	cmpi.w	#$1310,$10(a2)	; $039EA4
	bcs.s	loc_039EE4	; $039EAA
	moveq	#$1,d0	; $039EAC
	cmpi.w	#$1330,$10(a2)	; $039EAE
	bcs.s	loc_039EC8	; $039EB4
	cmpi.w	#$2210,$10(a2)	; $039EB6
	bcs.s	loc_039EE4	; $039EBC
	cmpi.w	#$2230,$10(a2)	; $039EBE
	bcc.s	loc_039EE4	; $039EC4
	moveq	#$2,d0	; $039EC6
loc_039EC8:
	cmp.b	$36(a0),d0	; $039EC8
	beq.s	loc_039EE4	; $039ECC
	move.b	d0,$36(a0)	; $039ECE
	move.b	#$3,$2E(a2)	; $039ED2
	move.l	#loc_039F8E,(a0)	; $039ED8
	move.w	#$0,$34(a0)	; $039EDE
loc_039EE4:
	lea	(Ani_SonicSnowboard).l,a1	; $039EE4
	jsr	(Animate_Sprite_01A5E4).l	; $039EEA
	cmpi.b	#$8,$22(a0)	; $039EF0
	bne.s	loc_039F08	; $039EF6
	cmpi.w	#$1000,$1C(a2)	; $039EF8
	blt.s	loc_039F08	; $039EFE
	subi.w	#$8,$1C(a2)	; $039F00
	bra.s	loc_039F16	; $039F06
loc_039F08:
	cmpi.w	#$1000,$1C(a2)	; $039F08
	bge.s	loc_039F16	; $039F0E
	move.w	#$1000,$1C(a2)	; $039F10
loc_039F16:
	cmpi.w	#$3880,$10(a2)	; $039F16
	bcs.s	loc_039F5C	; $039F1C
	tst.w	$18(a2)	; $039F1E
	bne.s	loc_039F5C	; $039F22
	move.l	#loc_03A006,(a0)	; $039F24
	bset	#$1,$2A(a2)	; $039F2A
	move.w	#$FE00,$18(a2)	; $039F30
	move.w	#$FC00,$1A(a2)	; $039F36
	move.b	#$19,$20(a2)	; $039F3C
	move.b	#$0,$2E(a2)	; $039F42
	move.w	#$14,(SCREEN_SHAKE_FLAG).w	; $039F48
	moveq	#$5F,d0	; $039F4E
	jsr	(loc_00160A).l	; $039F50
	move.w	#$2,(TAILS_CPU_ROUTINE).w	; $039F56
loc_039F5C:
	btst	#$1,$2A(a2)	; $039F5C
	bne.s	loc_039F82	; $039F62
	move.b	$22(a0),d0	; $039F64
	cmp.b	$32(a0),d0	; $039F68
	beq.s	loc_039F82	; $039F6C
	cmpi.b	#$7,d0	; $039F6E
	beq.s	loc_039F7A	; $039F72
	cmpi.b	#$8,d0	; $039F74
	bne.s	loc_039F82	; $039F78
loc_039F7A:
	moveq	#$7E,d0	; $039F7A
	jsr	(loc_00160A).l	; $039F7C
loc_039F82:
	jsr	(sub_03A01E).l	; $039F82
	jmp	(Draw_Sprite_01A5CE).l	; $039F88
loc_039F8E:
	lea	(PLAYER_1).w,a2	; $039F8E
	move.w	$34(a0),d0	; $039F92
	addq.w	#6,$34(a0)	; $039F96
	lea	($344E80).l,a1	; $039F9A
	cmpi.b	#$1,$36(a0)	; $039FA0
	beq.s	loc_039FAE	; $039FA6
	lea	($344F48).l,a1	; $039FA8
loc_039FAE:
	lea	$0(a1,d0.w),a1	; $039FAE
	move.w	(a1)+,d0	; $039FB2
	move.w	d0,$10(a0)	; $039FB4
	move.w	d0,$10(a2)	; $039FB8
	move.w	(a1)+,d0	; $039FBC
	move.w	d0,$14(a0)	; $039FBE
	move.w	d0,$14(a2)	; $039FC2
	move.w	(a1)+,d0	; $039FC6
	move.b	d0,$22(a0)	; $039FC8
	tst.w	(a1)	; $039FCC
	bpl.s	loc_039FE8	; $039FCE
	move.b	#$E,$46(a2)	; $039FD0
	move.b	#$F,$47(a2)	; $039FD6
	move.b	#$2,$2E(a2)	; $039FDC
	move.l	#loc_039E30,(a0)	; $039FE2
loc_039FE8:
	move.b	$22(a0),d0	; $039FE8
	cmp.b	$32(a0),d0	; $039FEC
	beq.s	loc_039FFA	; $039FF0
	moveq	#$7E,d0	; $039FF2
	jsr	(loc_00160A).l	; $039FF4
loc_039FFA:
	jsr	(sub_03A01E).l	; $039FFA

 if * <> $3A000
  fatal "Section size changed: General/Objects/Objects_038000.asm"
 endif
