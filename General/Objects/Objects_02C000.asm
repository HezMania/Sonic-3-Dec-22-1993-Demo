; ROM $02C000-$02E002 (end exclusive)
 if * <> $2C000
  fatal "Section start moved: General/Objects/Objects_02C000.asm"
 endif

	move.b	d0,d1	; $02C000
	andi.w	#$F,d0	; $02C002
	move.w	d0,d2	; $02C006
	add.w	d0,d0	; $02C008
	move.w	word_02BFC0(pc,d0.w),$32(a0)	; $02C00A
	subq.w	#3,d2	; $02C010
	bcc.s	loc_02C016	; $02C012
	moveq	#$0,d2	; $02C014
loc_02C016:
	lsr.w	#4,d1	; $02C016
	andi.w	#$F,d1	; $02C018
	lsl.w	d2,d1	; $02C01C
	move.w	d1,$34(a0)	; $02C01E
	move.b	#$4,$4(a0)	; $02C022
	move.l	#loc_02C02E,(a0)	; $02C028
loc_02C02E:
	move.w	(LEVEL_FRAME_COUNTER).w,d0	; $02C02E
	add.w	$34(a0),d0	; $02C032
	and.w	$32(a0),d0	; $02C036
	bne.w	loc_02C0F4	; $02C03A
	jsr	(Create_New_Sprite3_01B458).l	; $02C03E
	bne.w	loc_02C0F4	; $02C044
	move.l	#loc_02C0FA,(a1)	; $02C048
	move.w	$10(a0),$10(a1)	; $02C04E
	move.w	$14(a0),$14(a1)	; $02C054
	move.l	#$2C1B2,$C(a1)	; $02C05A
	move.w	#$42E9,$A(a1)	; $02C062
	tst.b	(CURRENT_ACT).w	; $02C068
	bne.s	loc_02C07C	; $02C06C
	move.l	#$2C1C2,$C(a1)	; $02C06E
	move.w	#$43CF,$A(a1)	; $02C076
loc_02C07C:
	move.b	#$18,$7(a1)	; $02C07C
	move.b	#$8,$6(a1)	; $02C082
	move.b	#$4,$4(a1)	; $02C088
	move.w	#$280,$8(a1)	; $02C08E
	movea.l	a1,a2	; $02C094
	jsr	(Create_New_Sprite3_01B458).l	; $02C096
	bne.w	loc_02C0F4	; $02C09C
	move.l	#loc_02C186,(a1)	; $02C0A0
	move.w	$10(a0),$10(a1)	; $02C0A6
	move.w	$14(a0),$14(a1)	; $02C0AC
	move.l	#$2C1D2,$C(a1)	; $02C0B2
	move.w	#$62E9,$A(a1)	; $02C0BA
	tst.b	(CURRENT_ACT).w	; $02C0C0
	bne.s	loc_02C0D4	; $02C0C4
	move.l	#$2C242,$C(a1)	; $02C0C6
	move.w	#$43CF,$A(a1)	; $02C0CE
loc_02C0D4:
	move.b	#$20,$7(a1)	; $02C0D4
	move.b	#$10,$6(a1)	; $02C0DA
	move.b	#$4,$4(a1)	; $02C0E0
	move.w	#$200,$8(a1)	; $02C0E6
	move.w	a2,$3C(a1)	; $02C0EC
	move.w	a1,$3C(a2)	; $02C0F0
loc_02C0F4:
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02C0F4
loc_02C0FA:
	addq.w	#1,$14(a0)	; $02C0FA
	move.w	$14(a0),d0	; $02C0FE
	cmp.w	(WATER_LEVEL).w,d0	; $02C102
	bcs.s	loc_02C114	; $02C106
	move.l	#loc_02C116,(a0)	; $02C108
	move.b	#$3B,$24(a0)	; $02C10E
loc_02C114:
	bra.s	loc_02C132	; $02C114
loc_02C116:
	subq.b	#1,$24(a0)	; $02C116
	bpl.s	loc_02C122	; $02C11A
	move.w	#$7FF0,$10(a0)	; $02C11C
loc_02C122:
	move.b	$24(a0),d0	; $02C122
	andi.b	#$3,d0	; $02C126
	bne.s	loc_02C132	; $02C12A
	bchg	#$0,$36(a0)	; $02C12C
loc_02C132:
	moveq	#$0,d1	; $02C132
	move.b	$7(a0),d1	; $02C134
	moveq	#$8,d3	; $02C138
	move.w	$10(a0),d4	; $02C13A
	jsr	(SolidObjectTop).l	; $02C13E
	move.w	$10(a0),d0	; $02C144
	andi.w	#$FF80,d0	; $02C148
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $02C14C
	cmpi.w	#$280,d0	; $02C150
	bhi.w	loc_02C166	; $02C154
	tst.b	$36(a0)	; $02C158
	bne.s	locret_02C164	; $02C15C
	jmp	(Draw_Sprite_01A5CE).l	; $02C15E
locret_02C164:
	rts	; $02C164
loc_02C166:
	move.w	$3C(a0),d0	; $02C166
	beq.s	loc_02C174	; $02C16A
	movea.w	d0,a1	; $02C16C
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $02C16E
loc_02C174:
	move.w	$48(a0),d0	; $02C174
	beq.s	loc_02C180	; $02C178
	movea.w	d0,a2	; $02C17A
	bclr	#$7,(a2)	; $02C17C
loc_02C180:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02C180
loc_02C186:
	movea.w	$3C(a0),a1	; $02C186
	move.w	$10(a1),$10(a0)	; $02C18A
	move.w	$14(a1),$14(a0)	; $02C190
	subq.b	#1,$24(a0)	; $02C196
	bpl.s	loc_02C1AC	; $02C19A
	move.b	#$3,$24(a0)	; $02C19C
	addq.b	#1,$22(a0)	; $02C1A2
	andi.b	#$3,$22(a0)	; $02C1A6
loc_02C1AC:
	jmp	(Draw_Sprite_01A5CE).l	; $02C1AC
Map_AIZFallingLog2:
	dc.b $00,$02	; $02C1B2 data
Frame_22AE22:
	dc.b $00,$02,$F8,$09,$00,$21,$FF,$E8,$F8,$09,$00,$27,$00,$00	; $02C1B4 data
Map_AIZFallingLog:
	dc.b $00,$02	; $02C1C2 data
Frame_22AE32:
	dc.b $00,$02,$F8,$09,$00,$00,$FF,$E8,$F8,$09,$00,$06,$00,$00	; $02C1C4 data
Map_AIZFallingLogSplash2:
	dc.b $00,$08,$00,$22,$00,$3C,$00,$56	; $02C1D2 data
Frame_22AE48:
	dc.b $00,$04,$F0,$07,$10,$5C,$FF,$E0,$F0,$09,$08,$52,$FF,$F0,$F0,$07	; $02C1DA data
	dc.b $18,$5C,$00,$10,$00,$09,$08,$64,$FF,$F0	; $02C1EA data
Frame_22AE62:
	dc.b $00,$04,$F0,$07,$08,$5C,$00,$10,$00,$09,$10,$52,$FF,$F8,$F0,$07	; $02C1F4 data
	dc.b $00,$5C,$FF,$E0,$F0,$09,$10,$64,$FF,$F8	; $02C204 data
Frame_22AE7C:
	dc.b $00,$04,$F0,$07,$10,$6A,$FF,$E0,$F0,$09,$00,$64,$FF,$F0,$F0,$07	; $02C20E data
	dc.b $18,$6A,$00,$10,$00,$09,$00,$52,$FF,$F0	; $02C21E data
Frame_22AE96:
	dc.b $00,$04,$F0,$07,$08,$6A,$00,$10,$00,$09,$18,$64,$FF,$F8,$F0,$07	; $02C228 data
	dc.b $00,$6A,$FF,$E0,$F0,$09,$18,$52,$FF,$F8	; $02C238 data
Map_AIZFallingLogSplash:
	dc.b $00,$08,$00,$22,$00,$3C,$00,$56	; $02C242 data
Frame_22AEB8:
	dc.b $00,$04,$F0,$07,$00,$0C,$FF,$E0,$F0,$09,$00,$14,$FF,$F0,$F0,$07	; $02C24A data
	dc.b $08,$0C,$00,$10,$00,$09,$00,$1A,$FF,$F0	; $02C25A data
Frame_22AED2:
	dc.b $00,$04,$F0,$07,$18,$0C,$00,$10,$00,$09,$18,$14,$FF,$F8,$F0,$07	; $02C264 data
	dc.b $10,$0C,$FF,$E0,$F0,$09,$18,$1A,$FF,$F8	; $02C274 data
Frame_22AEEC:
	dc.b $00,$04,$F0,$07,$00,$20,$FF,$E0,$F0,$09,$08,$1A,$FF,$F0,$F0,$07	; $02C27E data
	dc.b $08,$20,$00,$10,$00,$09,$08,$14,$FF,$F0	; $02C28E data
Frame_22AF06:
	dc.b $00,$04,$F0,$07,$18,$20,$00,$10,$00,$09,$10,$1A,$FF,$F8,$F0,$07	; $02C298 data
	dc.b $10,$20,$FF,$E0,$F0,$09,$10,$14,$FF,$F8	; $02C2A8 data
Obj_AIZSpikedLog:
	move.l	#$2C482,$C(a0)	; $02C2B2
	move.w	#$42E9,$A(a0)	; $02C2BA
	move.b	#$18,$7(a0)	; $02C2C0
	move.b	#$8,$6(a0)	; $02C2C6
	move.b	#$4,$4(a0)	; $02C2CC
	move.w	#$200,$8(a0)	; $02C2D2
	move.w	$14(a0),$30(a0)	; $02C2D8
	move.b	(WATER_ENTERED_COUNTER).w,$36(a0)	; $02C2DE
	jsr	(Create_New_Sprite3_01B458).l	; $02C2E4
	bne.w	loc_02C308	; $02C2EA
	move.l	#loc_02C448,(a1)	; $02C2EE
	move.b	#$4,$4(a1)	; $02C2F4
	move.b	#$9C,$28(a1)	; $02C2FA
	move.w	a0,$3C(a1)	; $02C300
	move.w	a1,$3C(a0)	; $02C304
loc_02C308:
	move.l	#loc_02C30E,(a0)	; $02C308
loc_02C30E:
	tst.b	$34(a0)	; $02C30E
	bmi.s	loc_02C342	; $02C312
	move.b	$36(a0),d0	; $02C314
	cmp.b	(WATER_ENTERED_COUNTER).w,d0	; $02C318
	beq.s	loc_02C32C	; $02C31C
	move.b	(WATER_ENTERED_COUNTER).w,$36(a0)	; $02C31E
	move.b	#$81,$34(a0)	; $02C324
	bra.s	loc_02C342	; $02C32A
loc_02C32C:
	move.b	$2A(a0),d0	; $02C32C
	andi.b	#$18,d0	; $02C330
	bne.s	loc_02C342	; $02C334
	tst.b	$32(a0)	; $02C336
	beq.s	loc_02C374	; $02C33A
	subq.b	#4,$32(a0)	; $02C33C
	bra.s	loc_02C374	; $02C340
loc_02C342:
	tst.b	$34(a0)	; $02C342
	bne.s	loc_02C360	; $02C346
	move.b	$23(a0),$35(a0)	; $02C348
	move.b	#$0,$23(a0)	; $02C34E
	move.b	#$0,$24(a0)	; $02C354
	move.b	#$1,$34(a0)	; $02C35A
loc_02C360:
	cmpi.b	#$40,$32(a0)	; $02C360
	beq.s	loc_02C36E	; $02C366
	addq.b	#4,$32(a0)	; $02C368
	bra.s	loc_02C374	; $02C36C
loc_02C36E:
	andi.b	#$7F,$34(a0)	; $02C36E
loc_02C374:
	move.b	$32(a0),d0	; $02C374
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02C378
	asr.w	#5,d0	; $02C37E
	add.w	$30(a0),d0	; $02C380
	move.w	d0,$14(a0)	; $02C384
	tst.b	$34(a0)	; $02C388
	beq.s	loc_02C3BE	; $02C38C
	subq.b	#1,$24(a0)	; $02C38E
	bpl.s	loc_02C3F0	; $02C392
	move.b	#$3,$24(a0)	; $02C394
	subq.b	#1,$22(a0)	; $02C39A
	andi.b	#$F,$22(a0)	; $02C39E
	addq.b	#1,$23(a0)	; $02C3A4
	cmpi.b	#$10,$23(a0)	; $02C3A8
	bcs.s	loc_02C3F0	; $02C3AE
	move.b	$35(a0),$23(a0)	; $02C3B0
	move.b	#$0,$34(a0)	; $02C3B6
	bra.s	loc_02C3F0	; $02C3BC
loc_02C3BE:
	subq.b	#1,$24(a0)	; $02C3BE
	bpl.s	loc_02C3F0	; $02C3C2
	move.b	#$17,$24(a0)	; $02C3C4
	moveq	#$0,d0	; $02C3CA
	move.b	$23(a0),d0	; $02C3CC
	addq.b	#1,$23(a0)	; $02C3D0
	move.b	byte_02C3E8(pc,d0.w),$22(a0)	; $02C3D4
	move.b	Data_02C3E9(pc,d0.w),d0	; $02C3DA
	bpl.s	loc_02C3E6	; $02C3DE
	move.b	#$0,$23(a0)	; $02C3E0
loc_02C3E6:
	bra.s	loc_02C3F0	; $02C3E6
byte_02C3E8:
	dc.b $07	; $02C3E8 data
Data_02C3E9:
	dc.b $08,$09,$0A,$09,$08,$FF,$00	; $02C3E9 data
loc_02C3F0:
	moveq	#$0,d1	; $02C3F0
	move.b	$7(a0),d1	; $02C3F2
	addi.w	#$B,d1	; $02C3F6
	moveq	#$0,d2	; $02C3FA
	move.b	$6(a0),d2	; $02C3FC
	move.w	d2,d3	; $02C400
	addq.w	#1,d3	; $02C402
	move.w	$10(a0),d4	; $02C404
	jsr	(SolidObjectFull).l	; $02C408
	move.w	$10(a0),d0	; $02C40E
	andi.w	#$FF80,d0	; $02C412
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $02C416
	cmpi.w	#$280,d0	; $02C41A
	bhi.w	loc_02C428	; $02C41E
	jmp	(Draw_Sprite_01A5CE).l	; $02C422
loc_02C428:
	move.w	$3C(a0),d0	; $02C428
	beq.s	loc_02C436	; $02C42C
	movea.w	d0,a1	; $02C42E
	jsr	(Delete_Referenced_Sprite_01A5C0).l	; $02C430
loc_02C436:
	move.w	$48(a0),d0	; $02C436
	beq.s	loc_02C442	; $02C43A
	movea.w	d0,a2	; $02C43C
	bclr	#$7,(a2)	; $02C43E
loc_02C442:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02C442
loc_02C448:
	movea.w	$3C(a0),a1	; $02C448
	move.w	$10(a1),$10(a0)	; $02C44C
	move.w	$14(a1),$14(a0)	; $02C452
	moveq	#$0,d0	; $02C458
	move.b	$22(a1),d0	; $02C45A
	move.b	byte_02C472(pc,d0.w),d0	; $02C45E
	beq.s	locret_02C470	; $02C462
	ext.w	d0	; $02C464
	add.w	d0,$14(a0)	; $02C466
	jmp	(Add_SpriteToCollisionResponseList).l	; $02C46A
locret_02C470:
	rts	; $02C470
byte_02C472:
	dc.b $F4,$F4,$00,$00,$00,$00,$00,$0C,$0C,$0C,$00,$00,$00,$00,$00,$F4	; $02C472 data
Map_AIZSpikedLog:
	dc.b $00,$20,$00,$40,$00,$60,$00,$80,$00,$A0,$00,$C0,$00,$E0,$01,$00	; $02C482 data
	dc.b $01,$20,$01,$40,$01,$60,$01,$7A,$01,$8E,$01,$9C,$01,$B0,$01,$CA	; $02C492 data
Frame_22B110:
	dc.b $00,$05,$F0,$00,$00,$0B,$FF,$EC,$F0,$01,$00,$0C,$FF,$FC,$F3,$01	; $02C4A2 data
	dc.b $00,$0E,$00,$0C,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C4B2 data
Frame_22B130:
	dc.b $00,$05,$F0,$01,$00,$0C,$FF,$EC,$F3,$01,$00,$0E,$FF,$FC,$F6,$01	; $02C4C2 data
	dc.b $00,$10,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C4D2 data
Frame_22B150:
	dc.b $00,$05,$F3,$01,$00,$0E,$FF,$EC,$F6,$01,$00,$10,$FF,$FC,$F9,$01	; $02C4E2 data
	dc.b $00,$12,$00,$0C,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C4F2 data
Frame_22B170:
	dc.b $00,$05,$F6,$01,$00,$10,$FF,$EC,$F9,$01,$00,$12,$FF,$FC,$FC,$00	; $02C502 data
	dc.b $00,$14,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C512 data
Frame_22B190:
	dc.b $00,$05,$F9,$01,$00,$12,$FF,$EC,$FC,$00,$00,$14,$FF,$FC,$F7,$01	; $02C522 data
	dc.b $10,$12,$00,$0C,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C532 data
Frame_22B1B0:
	dc.b $00,$05,$FC,$00,$00,$14,$FF,$EC,$F7,$01,$10,$12,$FF,$FC,$FA,$01	; $02C542 data
	dc.b $10,$10,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C552 data
Frame_22B1D0:
	dc.b $00,$05,$F7,$01,$10,$12,$FF,$EC,$FA,$01,$10,$10,$FF,$FC,$FD,$01	; $02C562 data
	dc.b $10,$0E,$00,$0C,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C572 data
Frame_22B1F0:
	dc.b $00,$05,$FA,$01,$10,$10,$FF,$EC,$FD,$01,$10,$0E,$FF,$FC,$00,$01	; $02C582 data
	dc.b $10,$0C,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C592 data
Frame_22B210:
	dc.b $00,$05,$FD,$01,$10,$0E,$FF,$EC,$00,$01,$10,$0C,$FF,$FC,$08,$00	; $02C5A2 data
	dc.b $10,$0B,$00,$0C,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C5B2 data
Frame_22B230:
	dc.b $00,$05,$00,$01,$10,$0C,$FF,$EC,$08,$00,$10,$0B,$FF,$FC,$08,$00	; $02C5C2 data
	dc.b $10,$0A,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C5D2 data
Frame_22B250:
	dc.b $00,$04,$08,$00,$10,$0B,$FF,$EC,$08,$00,$10,$0A,$FF,$FC,$F8,$09	; $02C5E2 data
	dc.b $00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C5F2 data
Frame_22B26A:
	dc.b $00,$03,$08,$00,$10,$0A,$FF,$EC,$F8,$09,$08,$15,$00,$00,$F8,$09	; $02C5FC data
	dc.b $08,$1B,$FF,$E8	; $02C60C data
Frame_22B27E:
	dc.b $00,$02,$F8,$09,$00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C610 data
Frame_22B28C:
	dc.b $00,$03,$F0,$00,$00,$0A,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09	; $02C61E data
	dc.b $08,$1B,$FF,$E8	; $02C62E data
Frame_22B2A0:
	dc.b $00,$04,$F0,$00,$00,$0A,$FF,$FC,$F0,$00,$00,$0B,$00,$0C,$F8,$09	; $02C632 data
	dc.b $00,$15,$FF,$E8,$F8,$09,$00,$1B,$00,$00	; $02C642 data
Frame_22B2BA:
	dc.b $00,$05,$F0,$00,$00,$0A,$FF,$EC,$F0,$00,$00,$0B,$FF,$FC,$F0,$01	; $02C64C data
	dc.b $00,$0C,$00,$0C,$F8,$09,$08,$15,$00,$00,$F8,$09,$08,$1B,$FF,$E8	; $02C65C data
Obj_StillSprite:
	move.l	#$2C73C,$C(a0)	; $02C66C
	ori.b	#$4,$4(a0)	; $02C674
	moveq	#$0,d0	; $02C67A
	move.b	$2C(a0),d0	; $02C67C
	move.b	d0,$22(a0)	; $02C680
	add.w	d0,d0	; $02C684
	move.w	d0,d1	; $02C686
	add.w	d0,d0	; $02C688
	add.w	d1,d0	; $02C68A
	lea	word_02C6AC(pc,d0.w),a1	; $02C68C
	move.w	(a1)+,$A(a0)	; $02C690
	move.w	(a1)+,$8(a0)	; $02C694
	move.b	(a1)+,$7(a0)	; $02C698
	move.b	(a1)+,$6(a0)	; $02C69C
	move.l	#loc_02C6A6,(a0)	; $02C6A0
loc_02C6A6:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02C6A6
word_02C6AC:
	dc.b $42,$E9,$03,$00,$0C,$0C,$42,$E9,$03,$00,$10,$08,$42,$E9,$03,$00	; $02C6AC data
	dc.b $08,$04,$40,$01,$03,$00,$08,$08,$60,$01,$03,$00,$08,$20,$C2,$E9	; $02C6BC data
	dc.b $03,$00,$0C,$0C,$C0,$01,$00,$00,$40,$40,$C0,$01,$00,$00,$40,$20	; $02C6CC data
	dc.b $40,$01,$03,$00,$40,$10,$C0,$01,$00,$00,$40,$40,$C0,$01,$00,$00	; $02C6DC data
	dc.b $40,$60,$44,$51,$03,$00,$10,$18,$44,$51,$03,$00,$10,$18,$44,$51	; $02C6EC data
	dc.b $03,$00,$10,$18,$44,$51,$03,$00,$10,$18,$C3,$68,$00,$00,$08,$30	; $02C6FC data
	dc.b $C3,$79,$00,$00,$30,$18,$C3,$99,$00,$00,$0C,$10,$C3,$A4,$00,$00	; $02C70C data
	dc.b $20,$34,$40,$38,$03,$00,$04,$10,$44,$0D,$03,$00,$08,$08,$24,$33	; $02C71C data
	dc.b $03,$00,$10,$40,$24,$33,$03,$00,$10,$80,$24,$33,$00,$80,$10,$40	; $02C72C data
Map_StillSprites:
	dc.b $00,$30,$00,$3E,$00,$46,$00,$4E,$00,$56,$00,$30,$00,$64,$00,$C6	; $02C73C data
	dc.b $00,$F8,$01,$12,$01,$4A,$01,$94,$01,$A8,$01,$BC,$01,$D0,$01,$E4	; $02C74C data
	dc.b $01,$FE,$02,$24,$02,$32,$02,$64,$02,$6C,$02,$74,$02,$8E,$02,$74	; $02C75C data
word_02C76C:
	dc.b $00,$02,$F4,$05,$01,$26,$FF,$F4,$04,$08,$01,$2A,$FF,$F4	; $02C76C data
word_02C77A:
	dc.b $00,$01,$F8,$0D,$00,$00,$FF,$F0	; $02C77A data
word_02C782:
	dc.b $00,$01,$FC,$04,$00,$08,$FF,$F8	; $02C782 data
word_02C78A:
	dc.b $00,$01,$F8,$05,$00,$26,$FF,$F8	; $02C78A data
word_02C792:
	dc.b $00,$02,$E0,$07,$00,$3A,$FF,$F8,$00,$07,$00,$42,$FF,$F8	; $02C792 data
word_02C7A0:
	dc.b $00,$10,$C0,$0F,$00,$50,$FF,$C0,$C0,$0F,$00,$50,$FF,$E0,$C0,$0F	; $02C7A0 data
	dc.b $00,$50,$00,$00,$C0,$0F,$00,$50,$00,$20,$E0,$0F,$00,$50,$FF,$C0	; $02C7B0 data
	dc.b $E0,$0F,$00,$50,$FF,$E0,$E0,$0F,$00,$50,$00,$00,$E0,$0F,$00,$50	; $02C7C0 data
	dc.b $00,$20,$00,$0F,$00,$50,$FF,$C0,$00,$0F,$00,$50,$FF,$E0,$00,$0F	; $02C7D0 data
	dc.b $00,$50,$00,$00,$00,$0F,$00,$50,$00,$20,$20,$0F,$00,$50,$FF,$C0	; $02C7E0 data
	dc.b $20,$0F,$00,$50,$FF,$E0,$20,$0F,$00,$50,$00,$00,$20,$0F,$00,$50	; $02C7F0 data
	dc.b $00,$20	; $02C800 data
word_02C802:
	dc.b $00,$08,$E0,$0F,$00,$50,$FF,$C0,$E0,$0F,$00,$50,$FF,$E0,$E0,$0F	; $02C802 data
	dc.b $00,$50,$00,$00,$E0,$0F,$00,$50,$00,$20,$00,$0F,$00,$50,$FF,$C0	; $02C812 data
	dc.b $00,$0F,$00,$50,$FF,$E0,$00,$0F,$00,$50,$00,$00,$00,$0F,$00,$50	; $02C822 data
	dc.b $00,$20	; $02C832 data
word_02C834:
	dc.b $00,$04,$F0,$0F,$00,$50,$FF,$C0,$F0,$0F,$00,$50,$FF,$E0,$F0,$0F	; $02C834 data
	dc.b $00,$50,$00,$00,$F0,$0F,$00,$50,$00,$20	; $02C844 data
word_02C84E:
	dc.b $00,$09,$C0,$0F,$00,$50,$00,$20,$E0,$0F,$00,$50,$00,$00,$E0,$0F	; $02C84E data
	dc.b $00,$50,$00,$20,$00,$0F,$00,$50,$FF,$E0,$00,$0F,$00,$50,$00,$00	; $02C85E data
	dc.b $00,$0F,$00,$50,$00,$20,$20,$0F,$00,$50,$FF,$C0,$20,$0F,$00,$50	; $02C86E data
	dc.b $FF,$E0,$20,$0F,$00,$50,$00,$00	; $02C87E data
word_02C886:
	dc.b $00,$0C,$A0,$0F,$00,$50,$FF,$C0,$C0,$0F,$00,$50,$FF,$C0,$C0,$0F	; $02C886 data
	dc.b $00,$50,$FF,$E0,$E0,$0F,$00,$50,$FF,$C0,$E0,$0F,$00,$50,$FF,$E0	; $02C896 data
	dc.b $E0,$0F,$00,$50,$00,$00,$00,$0F,$00,$50,$FF,$E0,$00,$0F,$00,$50	; $02C8A6 data
	dc.b $00,$00,$00,$0F,$00,$50,$00,$20,$20,$0F,$00,$50,$00,$00,$20,$0F	; $02C8B6 data
	dc.b $00,$50,$00,$20,$40,$0F,$00,$50,$00,$20	; $02C8C6 data
word_02C8D0:
	dc.b $00,$03,$F0,$0E,$00,$03,$FF,$F0,$E8,$00,$00,$00,$FF,$FC,$08,$01	; $02C8D0 data
	dc.b $00,$01,$FF,$FC	; $02C8E0 data
word_02C8E4:
	dc.b $00,$03,$F0,$0E,$08,$03,$FF,$F0,$E8,$00,$00,$00,$FF,$FC,$08,$01	; $02C8E4 data
	dc.b $00,$01,$FF,$FC	; $02C8F4 data
word_02C8F8:
	dc.b $00,$03,$EC,$0B,$00,$0F,$FF,$F4,$E8,$00,$00,$00,$FF,$FC,$08,$01	; $02C8F8 data
	dc.b $00,$01,$FF,$FC	; $02C908 data
word_02C90C:
	dc.b $00,$03,$EC,$0B,$00,$1B,$FF,$F4,$E8,$00,$00,$00,$FF,$FC,$08,$01	; $02C90C data
	dc.b $00,$01,$FF,$FC	; $02C91C data
word_02C920:
	dc.b $00,$04,$D0,$05,$00,$00,$FF,$F8,$E0,$03,$00,$04,$FF,$F8,$00,$02	; $02C920 data
	dc.b $00,$08,$FF,$F8,$18,$06,$00,$0B,$FF,$F8	; $02C930 data
word_02C93A:
	dc.b $00,$06,$E8,$09,$00,$00,$FF,$D0,$F8,$0C,$00,$06,$FF,$D0,$00,$0C	; $02C93A data
	dc.b $00,$0A,$FF,$D8,$08,$0D,$00,$0E,$FF,$D8,$08,$09,$00,$16,$FF,$F8	; $02C94A data
	dc.b $10,$0C,$00,$1C,$00,$10	; $02C95A data
word_02C960:
	dc.b $00,$02,$F0,$04,$00,$00,$FF,$FC,$F8,$0A,$00,$02,$FF,$F4	; $02C960 data
word_02C96E:
	dc.b $00,$08,$CC,$07,$00,$00,$FF,$E0,$EC,$06,$00,$08,$FF,$E0,$DC,$07	; $02C96E data
	dc.b $00,$00,$FF,$F0,$FC,$06,$00,$08,$FF,$F0,$EC,$07,$00,$00,$00,$00	; $02C97E data
	dc.b $0C,$06,$00,$08,$00,$00,$FC,$07,$00,$00,$00,$10,$1C,$06,$00,$08	; $02C98E data
	dc.b $00,$10	; $02C99E data
word_02C9A0:
	dc.b $00,$01,$F0,$03,$00,$00,$FF,$FC	; $02C9A0 data
word_02C9A8:
	dc.b $00,$01,$F8,$05,$00,$22,$FF,$F8	; $02C9A8 data
word_02C9B0:
	dc.b $00,$04,$C0,$0F,$00,$09,$FF,$F0,$E0,$0F,$08,$09,$FF,$F0,$00,$0F	; $02C9B0 data
	dc.b $00,$09,$FF,$F0,$20,$0F,$08,$09,$FF,$F0	; $02C9C0 data
word_02C9CA:
	dc.b $00,$08,$80,$0F,$00,$09,$FF,$F0,$A0,$0F,$08,$09,$FF,$F0,$C0,$0F	; $02C9CA data
	dc.b $00,$09,$FF,$F0,$E0,$0F,$08,$09,$FF,$F0,$00,$0F,$00,$09,$FF,$F0	; $02C9DA data
	dc.b $20,$0F,$08,$09,$FF,$F0,$40,$0F,$00,$09,$FF,$F0,$60,$0F,$08,$09	; $02C9EA data
	dc.b $FF,$F0	; $02C9FA data
Obj_AnimatedStillSprite:
	move.l	#$2CA66,$C(a0)	; $02C9FC
	ori.b	#$4,$4(a0)	; $02CA04
	moveq	#$0,d0	; $02CA0A
	move.b	$2C(a0),d0	; $02CA0C
	move.b	d0,$20(a0)	; $02CA10
	add.w	d0,d0	; $02CA14
	move.w	d0,d1	; $02CA16
	add.w	d0,d0	; $02CA18
	add.w	d1,d0	; $02CA1A
	lea	word_02CA48(pc,d0.w),a1	; $02CA1C
	move.w	(a1)+,$A(a0)	; $02CA20
	move.w	(a1)+,$8(a0)	; $02CA24
	move.b	(a1)+,$7(a0)	; $02CA28
	move.b	(a1)+,$6(a0)	; $02CA2C
	move.l	#loc_02CA36,(a0)	; $02CA30
loc_02CA36:
	lea	(Ani_AnimatedStillSprites).l,a1	; $02CA36
	jsr	(Animate_Sprite_01A5E4).l	; $02CA3C
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02CA42
word_02CA48:
	dc.b $62,$E9,$03,$00,$08,$0C,$62,$E9,$03,$00,$08,$0C	; $02CA48 data
Ani_AnimatedStillSprites:
	dc.b $00,$04,$00,$0B	; $02CA54 data
byte_02CA58:
	dc.b $03,$00,$01,$02,$03,$04,$FF	; $02CA58 data
byte_02CA5F:
	dc.b $03,$05,$06,$07,$08,$FF,$00	; $02CA5F data
Map_AnimatedStillSprites:
	dc.b $00,$12,$00,$1A,$00,$22,$00,$2A,$00,$32,$00,$3A,$00,$42,$00,$4A	; $02CA66 data
	dc.b $00,$52	; $02CA76 data
word_02CA78:
	dc.b $00,$01,$F4,$06,$00,$EA,$FF,$F8	; $02CA78 data
word_02CA80:
	dc.b $00,$01,$F4,$06,$00,$F0,$FF,$F8	; $02CA80 data
word_02CA88:
	dc.b $00,$01,$F4,$06,$00,$F6,$FF,$F8	; $02CA88 data
word_02CA90:
	dc.b $00,$01,$F4,$06,$00,$FC,$FF,$F8	; $02CA90 data
word_02CA98:
	dc.b $00,$01,$F4,$06,$08,$F0,$FF,$F8	; $02CA98 data
word_02CAA0:
	dc.b $00,$01,$F0,$07,$01,$02,$FF,$F8	; $02CAA0 data
word_02CAA8:
	dc.b $00,$01,$F0,$07,$01,$0A,$FF,$F8	; $02CAA8 data
word_02CAB0:
	dc.b $00,$01,$F0,$07,$01,$12,$FF,$F8	; $02CAB0 data
word_02CAB8:
	dc.b $00,$01,$F0,$07,$01,$1A,$FF,$F8	; $02CAB8 data
Obj_AIZForegroundPlant:
	move.l	#$2CC7E,$C(a0)	; $02CAC0
	ori.b	#$4,$4(a0)	; $02CAC8
	move.w	$10(a0),$30(a0)	; $02CACE
	move.w	$14(a0),$32(a0)	; $02CAD4
	move.b	$2C(a0),d0	; $02CADA
	andi.w	#$F,d0	; $02CADE
	move.b	d0,$22(a0)	; $02CAE2
	add.w	d0,d0	; $02CAE6
	move.w	d0,d1	; $02CAE8
	add.w	d0,d0	; $02CAEA
	add.w	d1,d0	; $02CAEC
	lea	word_02CB12(pc,d0.w),a1	; $02CAEE
	move.w	(a1)+,$A(a0)	; $02CAF2
	move.w	(a1)+,$8(a0)	; $02CAF6
	move.b	(a1)+,$7(a0)	; $02CAFA
	move.b	(a1)+,$6(a0)	; $02CAFE
	move.b	$2C(a0),d0	; $02CB02
	lsr.w	#2,d0	; $02CB06
	andi.w	#$3C,d0	; $02CB08
	move.l	off_02CB1E(pc,d0.w),(a0)	; $02CB0C
	rts	; $02CB10
word_02CB12:
	dc.b $C3,$33,$00,$00,$20,$30,$C3,$33,$00,$00,$20,$3C	; $02CB12 data
off_02CB1E:
	dc.b $00,$02,$CB,$3A,$00,$02,$CB,$40,$00,$02,$CB,$76,$00,$02,$CB,$AC	; $02CB1E data
	dc.b $00,$02,$CB,$E2,$00,$02,$CC,$18,$00,$02,$CC,$4A	; $02CB2E data
loc_02CB3A:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02CB3A
loc_02CB40:
	move.w	$30(a0),d1	; $02CB40
	move.w	d1,d2	; $02CB44
	subi.w	#$A0,d1	; $02CB46
	sub.w	(CAMERA_X_POS).w,d1	; $02CB4A
	asr.w	#4,d1	; $02CB4E
	add.w	d2,d1	; $02CB50
	move.w	d1,$10(a0)	; $02CB52
	move.w	$32(a0),d1	; $02CB56
	move.w	d1,d2	; $02CB5A
	subi.w	#$70,d1	; $02CB5C
	sub.w	(CAMERA_Y_POS).w,d1	; $02CB60
	asr.w	#4,d1	; $02CB64
	add.w	d2,d1	; $02CB66
	move.w	d1,$14(a0)	; $02CB68
	move.w	$30(a0),d0	; $02CB6C
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CB70
loc_02CB76:
	move.w	$30(a0),d1	; $02CB76
	move.w	d1,d2	; $02CB7A
	subi.w	#$A0,d1	; $02CB7C
	sub.w	(CAMERA_X_POS).w,d1	; $02CB80
	asr.w	#3,d1	; $02CB84
	add.w	d2,d1	; $02CB86
	move.w	d1,$10(a0)	; $02CB88
	move.w	$32(a0),d1	; $02CB8C
	move.w	d1,d2	; $02CB90
	subi.w	#$70,d1	; $02CB92
	sub.w	(CAMERA_Y_POS).w,d1	; $02CB96
	asr.w	#3,d1	; $02CB9A
	add.w	d2,d1	; $02CB9C
	move.w	d1,$14(a0)	; $02CB9E
	move.w	$30(a0),d0	; $02CBA2
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CBA6
loc_02CBAC:
	move.w	$30(a0),d1	; $02CBAC
	move.w	d1,d2	; $02CBB0
	subi.w	#$A0,d1	; $02CBB2
	sub.w	(CAMERA_X_POS).w,d1	; $02CBB6
	asr.w	#2,d1	; $02CBBA
	add.w	d2,d1	; $02CBBC
	move.w	d1,$10(a0)	; $02CBBE
	move.w	$32(a0),d1	; $02CBC2
	move.w	d1,d2	; $02CBC6
	subi.w	#$70,d1	; $02CBC8
	sub.w	(CAMERA_Y_POS).w,d1	; $02CBCC
	asr.w	#2,d1	; $02CBD0
	add.w	d2,d1	; $02CBD2
	move.w	d1,$14(a0)	; $02CBD4
	move.w	$30(a0),d0	; $02CBD8
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CBDC
loc_02CBE2:
	move.w	$30(a0),d1	; $02CBE2
	move.w	d1,d2	; $02CBE6
	subi.w	#$A0,d1	; $02CBE8
	sub.w	(CAMERA_X_POS).w,d1	; $02CBEC
	asr.w	#1,d1	; $02CBF0
	add.w	d2,d1	; $02CBF2
	move.w	d1,$10(a0)	; $02CBF4
	move.w	$32(a0),d1	; $02CBF8
	move.w	d1,d2	; $02CBFC
	subi.w	#$70,d1	; $02CBFE
	sub.w	(CAMERA_Y_POS).w,d1	; $02CC02
	asr.w	#1,d1	; $02CC06
	add.w	d2,d1	; $02CC08
	move.w	d1,$14(a0)	; $02CC0A
	move.w	$30(a0),d0	; $02CC0E
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CC12
loc_02CC18:
	move.w	$30(a0),d1	; $02CC18
	move.w	d1,d2	; $02CC1C
	subi.w	#$A0,d1	; $02CC1E
	sub.w	(CAMERA_X_POS).w,d1	; $02CC22
	add.w	d2,d1	; $02CC26
	move.w	d1,$10(a0)	; $02CC28
	move.w	$32(a0),d1	; $02CC2C
	move.w	d1,d2	; $02CC30
	subi.w	#$70,d1	; $02CC32
	sub.w	(CAMERA_Y_POS).w,d1	; $02CC36
	add.w	d2,d1	; $02CC3A
	move.w	d1,$14(a0)	; $02CC3C
	move.w	$30(a0),d0	; $02CC40
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CC44
loc_02CC4A:
	move.w	$30(a0),d1	; $02CC4A
	move.w	d1,d2	; $02CC4E
	subi.w	#$A0,d1	; $02CC50
	sub.w	(CAMERA_X_POS).w,d1	; $02CC54
	add.w	d1,d1	; $02CC58
	add.w	d2,d1	; $02CC5A
	move.w	d1,$10(a0)	; $02CC5C
	move.w	$32(a0),d1	; $02CC60
	move.w	d1,d2	; $02CC64
	subi.w	#$70,d1	; $02CC66
	sub.w	(CAMERA_Y_POS).w,d1	; $02CC6A
	add.w	d2,d1	; $02CC6E
	move.w	d1,$14(a0)	; $02CC70
	move.w	$30(a0),d0	; $02CC74
	jmp	(Sprite_OnScreen_Test2_01AFA0).l	; $02CC78
Map_AIZForegroundPlant:
	dc.b $00,$04,$00,$36	; $02CC7E data
Frame_22B8F0:
	dc.b $00,$08,$D0,$0E,$00,$64,$FF,$E0,$E8,$0F,$00,$70,$FF,$E0,$08,$09	; $02CC82 data
	dc.b $00,$80,$FF,$E8,$18,$02,$00,$86,$FF,$F8,$E8,$04,$00,$89,$00,$10	; $02CC92 data
	dc.b $F0,$0D,$00,$8B,$00,$00,$00,$09,$00,$93,$00,$00,$10,$02,$00,$99	; $02CCA2 data
	dc.b $00,$00	; $02CCB2 data
Frame_22B922:
	dc.b $00,$08,$C4,$0E,$08,$64,$00,$00,$DC,$0F,$08,$70,$00,$00,$FC,$09	; $02CCB4 data
	dc.b $08,$80,$00,$00,$0C,$02,$08,$86,$00,$00,$DC,$0E,$00,$64,$FF,$E0	; $02CCC4 data
	dc.b $F4,$0F,$00,$70,$FF,$E0,$14,$09,$00,$80,$FF,$E8,$24,$02,$00,$86	; $02CCD4 data
	dc.b $FF,$F8	; $02CCE4 data
Obj_StillSprite_02CCE6:
	move.l	#$2CD2C,$C(a0)	; $02CCE6
	ori.b	#$4,$4(a0)	; $02CCEE
	moveq	#$0,d0	; $02CCF4
	move.b	$2C(a0),d0	; $02CCF6
	move.b	d0,$22(a0)	; $02CCFA
	add.w	d0,d0	; $02CCFE
	move.w	d0,d1	; $02CD00
	add.w	d0,d0	; $02CD02
	add.w	d1,d0	; $02CD04
	lea	word_02CD26(pc,d0.w),a1	; $02CD06
	move.w	(a1)+,$A(a0)	; $02CD0A
	move.w	(a1)+,$8(a0)	; $02CD0E
	move.b	(a1)+,$7(a0)	; $02CD12
	move.b	(a1)+,$6(a0)	; $02CD16
	move.l	#loc_02CD20,(a0)	; $02CD1A
loc_02CD20:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02CD20
word_02CD26:
	dc.b $44,$38,$03,$00,$08,$40	; $02CD26 data
Map_AIZ2FGTree:
	dc.b $00,$02	; $02CD2C data
word_02CD2E:
	dc.b $00,$04,$C0,$07,$00,$00,$FF,$F8,$E0,$07,$00,$00,$FF,$F8,$00,$07	; $02CD2E data
	dc.b $00,$00,$FF,$F8,$20,$07,$00,$00,$FF,$F8	; $02CD3E data
Obj_LBZRollingDrum:
	moveq	#$0,d0	; $02CD48
	move.b	$2C(a0),d0	; $02CD4A
	move.w	d0,$32(a0)	; $02CD4E
	neg.w	d0	; $02CD52
	move.w	d0,$30(a0)	; $02CD54
	move.b	#$80,$7(a0)	; $02CD58
	move.l	#loc_02CD64,(a0)	; $02CD5E
loc_02CD64:
	lea	(PLAYER_1).w,a1	; $02CD64
	lea	($FFFFF7B2).w,a2	; $02CD68
	moveq	#$3,d6	; $02CD6C
	bsr.s	sub_02CD82	; $02CD6E
	lea	(PLAYER_2).w,a1	; $02CD70
	lea	($FFFFF7B3).w,a2	; $02CD74
	addq.b	#1,d6	; $02CD78
	bsr.s	sub_02CD82	; $02CD7A
	jmp	(Delete_Sprite_If_Not_In_Range_01AFC4).l	; $02CD7C
sub_02CD82:
	btst	d6,$2A(a0)	; $02CD82
	bne.w	loc_02CE08	; $02CD86
	move.w	$10(a1),d0	; $02CD8A
	sub.w	$10(a0),d0	; $02CD8E
	cmp.w	$30(a0),d0	; $02CD92
	blt.s	locret_02CE06	; $02CD96
	cmp.w	$32(a0),d0	; $02CD98
	bge.s	locret_02CE06	; $02CD9C
	move.w	$14(a1),d0	; $02CD9E
	sub.w	$14(a0),d0	; $02CDA2
	addi.w	#$53,d0	; $02CDA6
	cmpi.w	#$A6,d0	; $02CDAA
	bcc.s	locret_02CE06	; $02CDAE
	cmpi.w	#$53,d0	; $02CDB0
	bcc.s	loc_02CDBE	; $02CDB4
	tst.w	$1A(a1)	; $02CDB6
	bmi.s	locret_02CE06	; $02CDBA
	bra.s	loc_02CDC6	; $02CDBC
loc_02CDBE:
	cmpi.w	#$38,$1A(a1)	; $02CDBE
	bgt.s	locret_02CE06	; $02CDC4
loc_02CDC6:
	cmpi.b	#$6,$5(a1)	; $02CDC6
	bcc.s	locret_02CE06	; $02CDCC
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $02CDCE
	bne.s	locret_02CE06	; $02CDD2
	cmpi.w	#$8,d0	; $02CDD4
	bcc.s	loc_02CDDE	; $02CDD8
	move.b	#$81,(a2)	; $02CDDA
loc_02CDDE:
	cmpi.w	#$9E,d0	; $02CDDE
	bcs.s	loc_02CDE8	; $02CDE2
	move.b	#$1,(a2)	; $02CDE4
loc_02CDE8:
	jsr	(RideObject_SetRide).l	; $02CDE8
	move.b	#$80,$2D(a1)	; $02CDEE
	move.w	#$1,$20(a1)	; $02CDF4
	tst.w	$1C(a1)	; $02CDFA
	bne.s	locret_02CE06	; $02CDFE
	move.w	#$1,$1C(a1)	; $02CE00
locret_02CE06:
	rts	; $02CE06
loc_02CE08:
	btst	#$1,$2A(a1)	; $02CE08
	bne.s	loc_02CE42	; $02CE0E
	move.w	$10(a1),d0	; $02CE10
	sub.w	$10(a0),d0	; $02CE14
	cmp.w	$30(a0),d0	; $02CE18
	blt.s	loc_02CE24	; $02CE1C
	cmp.w	$32(a0),d0	; $02CE1E
	blt.s	loc_02CE54	; $02CE22
loc_02CE24:
	bclr	#$3,$2A(a1)	; $02CE24
	bclr	d6,$2A(a0)	; $02CE2A
	move.b	#$0,$30(a1)	; $02CE2E
	move.b	#$4,$31(a1)	; $02CE34
	bset	#$1,$2A(a1)	; $02CE3A
	rts	; $02CE40
loc_02CE42:
	move.w	$14(a1),d0	; $02CE42
	sub.w	$14(a0),d0	; $02CE46
	bmi.s	loc_02CE24	; $02CE4A
	move.w	#$400,$1A(a1)	; $02CE4C
	bra.s	loc_02CE24	; $02CE52
loc_02CE54:
	btst	#$3,$2A(a1)	; $02CE54
	beq.s	locret_02CE06	; $02CE5A
	move.b	(a2),d0	; $02CE5C
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02CE5E
	moveq	#$0,d2	; $02CE64
	move.b	$1E(a1),d2	; $02CE66
	lsl.w	#8,d2	; $02CE6A
	addi.w	#$4000,d2	; $02CE6C
	muls.w	d2,d1	; $02CE70
	swap	d1	; $02CE72
	add.w	$14(a0),d1	; $02CE74
	move.w	d1,$14(a1)	; $02CE78
	move.b	(a2),d0	; $02CE7C
	addi.b	#$80,d0	; $02CE7E
	move.b	d0,$27(a1)	; $02CE82
	addq.b	#2,(a2)	; $02CE86
	move.b	#$80,$2D(a1)	; $02CE88
	tst.w	$1C(a1)	; $02CE8E
	bne.s	loc_02CEA0	; $02CE92
	move.w	#$1,$1C(a1)	; $02CE94
	move.b	#$81,$2D(a1)	; $02CE9A
loc_02CEA0:
	bset	#$7,$A(a1)	; $02CEA0
	tst.b	d0	; $02CEA6
	bpl.s	locret_02CEB0	; $02CEA8
	bclr	#$7,$A(a1)	; $02CEAA
locret_02CEB0:
	rts	; $02CEB0
Obj_Button:
	tst.w	($FFFFFFD8).w	; $02CEB2
	bne.w	loc_02CFFA	; $02CEB6
	move.l	#$2D082,$C(a0)	; $02CEBA
	move.w	#$456,$A(a0)	; $02CEC2
	cmpi.b	#$1,(CURRENT_ZONE).w	; $02CEC8
	bne.s	loc_02CEDE	; $02CECE
	move.l	#$2D0AC,$C(a0)	; $02CED0
	move.w	#$2426,$A(a0)	; $02CED8
loc_02CEDE:
	cmpi.b	#$3,(CURRENT_ZONE).w	; $02CEDE
	bne.s	loc_02CEF4	; $02CEE4
	move.l	#$2D0DC,$C(a0)	; $02CEE6
	move.w	#$441A,$A(a0)	; $02CEEE
loc_02CEF4:
	move.b	#$4,$4(a0)	; $02CEF4
	move.b	#$10,$7(a0)	; $02CEFA
	move.w	#$200,$8(a0)	; $02CF00
	addq.w	#4,$14(a0)	; $02CF06
	btst	#$5,$2C(a0)	; $02CF0A
	beq.s	loc_02CF1C	; $02CF10
	move.l	#loc_02CF90,(a0)	; $02CF12
	bra.w	loc_02CF90	; $02CF18
loc_02CF1C:
	move.l	#loc_02CF22,(a0)	; $02CF1C
loc_02CF22:
	tst.b	$4(a0)	; $02CF22
	bpl.s	loc_02CF8A	; $02CF26
	move.w	#$1B,d1	; $02CF28
	move.w	#$4,d2	; $02CF2C
	move.w	#$5,d3	; $02CF30
	move.w	$10(a0),d4	; $02CF34
	jsr	(SolidObjectFull).l	; $02CF38
	move.b	#$0,$22(a0)	; $02CF3E
	move.b	$2C(a0),d0	; $02CF44
	andi.w	#$F,d0	; $02CF48
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $02CF4C
	lea	$0(a3,d0.w),a3	; $02CF50
	moveq	#$0,d3	; $02CF54
	btst	#$6,$2C(a0)	; $02CF56
	beq.s	loc_02CF60	; $02CF5C
	moveq	#$7,d3	; $02CF5E
loc_02CF60:
	move.b	$2A(a0),d0	; $02CF60
	andi.b	#$18,d0	; $02CF64
	bne.s	loc_02CF76	; $02CF68
	btst	#$4,$2C(a0)	; $02CF6A
	bne.s	loc_02CF8A	; $02CF70
	bclr	d3,(a3)	; $02CF72
	bra.s	loc_02CF8A	; $02CF74
loc_02CF76:
	tst.b	(a3)	; $02CF76
	bne.s	loc_02CF82	; $02CF78
	moveq	#$5B,d0	; $02CF7A
	jsr	(loc_00160A).l	; $02CF7C
loc_02CF82:
	bset	d3,(a3)	; $02CF82
	move.b	#$1,$22(a0)	; $02CF84
loc_02CF8A:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02CF8A
loc_02CF90:
	tst.b	$4(a0)	; $02CF90
	bpl.s	loc_02CFF4	; $02CF94
	move.w	#$10,d1	; $02CF96
	move.w	#$6,d3	; $02CF9A
	move.w	$10(a0),d4	; $02CF9E
	jsr	(SolidObjectTop).l	; $02CFA2
	move.b	#$0,$22(a0)	; $02CFA8
	move.b	$2C(a0),d0	; $02CFAE
	andi.w	#$F,d0	; $02CFB2
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $02CFB6
	lea	$0(a3,d0.w),a3	; $02CFBA
	moveq	#$0,d3	; $02CFBE
	btst	#$6,$2C(a0)	; $02CFC0
	beq.s	loc_02CFCA	; $02CFC6
	moveq	#$7,d3	; $02CFC8
loc_02CFCA:
	move.b	$2A(a0),d0	; $02CFCA
	andi.b	#$18,d0	; $02CFCE
	bne.s	loc_02CFE0	; $02CFD2
	btst	#$4,$2C(a0)	; $02CFD4
	bne.s	loc_02CFF4	; $02CFDA
	bclr	d3,(a3)	; $02CFDC
	bra.s	loc_02CFF4	; $02CFDE
loc_02CFE0:
	tst.b	(a3)	; $02CFE0
	bne.s	loc_02CFEC	; $02CFE2
	moveq	#$5B,d0	; $02CFE4
	jsr	(loc_00160A).l	; $02CFE6
loc_02CFEC:
	bset	d3,(a3)	; $02CFEC
	move.b	#$1,$22(a0)	; $02CFEE
loc_02CFF4:
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02CFF4
loc_02CFFA:
	move.l	#$2D10C,$C(a0)	; $02CFFA
	move.w	#$3AD,$A(a0)	; $02D002
	move.b	#$4,$4(a0)	; $02D008
	move.b	#$C,$7(a0)	; $02D00E
	move.w	#$200,$8(a0)	; $02D014
	addq.w	#4,$14(a0)	; $02D01A
	move.l	#loc_02D024,(a0)	; $02D01E
loc_02D024:
	move.w	#$13,d1	; $02D024
	move.w	#$4,d2	; $02D028
	move.w	#$5,d3	; $02D02C
	move.w	$10(a0),d4	; $02D030
	jsr	(SolidObjectFull).l	; $02D034
	move.b	#$0,$22(a0)	; $02D03A
	move.b	$2C(a0),d0	; $02D040
	andi.w	#$F,d0	; $02D044
	lea	(LEVEL_TRIGGER_ARRAY).w,a3	; $02D048
	lea	$0(a3,d0.w),a3	; $02D04C
	moveq	#$0,d3	; $02D050
	move.b	$2A(a0),d0	; $02D052
	andi.b	#$18,d0	; $02D056
	bne.s	loc_02D068	; $02D05A
	btst	#$4,$2C(a0)	; $02D05C
	bne.s	loc_02D07C	; $02D062
	bclr	d3,(a3)	; $02D064
	bra.s	loc_02D07C	; $02D066
loc_02D068:
	tst.b	(a3)	; $02D068
	bne.s	loc_02D074	; $02D06A
	moveq	#$5B,d0	; $02D06C
	jsr	(loc_00160A).l	; $02D06E
loc_02D074:
	bset	d3,(a3)	; $02D074
	move.b	#$1,$22(a0)	; $02D076
loc_02D07C:
	jmp	(Draw_Sprite_01A5CE).l	; $02D07C
Map_Button:
	dc.b $00,$06,$00,$14,$00,$1C	; $02D082 data
word_02D088:
	dc.b $00,$02,$F4,$0C,$00,$00,$FF,$F0,$FC,$04,$00,$04,$FF,$F8	; $02D088 data
word_02D096:
	dc.b $00,$01,$FC,$0C,$00,$00,$FF,$F0	; $02D096 data
word_02D09E:
	dc.b $00,$02,$F8,$0C,$00,$00,$FF,$F0,$00,$04,$00,$04,$FF,$F8	; $02D09E data
Map_Button2:
	dc.b $00,$06,$00,$14,$00,$22	; $02D0AC data
Frame_22BD20:
	dc.b $00,$02,$F8,$05,$00,$00,$FF,$F0,$F8,$05,$08,$00,$00,$00	; $02D0B2 data
Frame_22BD2E:
	dc.b $00,$02,$F8,$05,$00,$04,$FF,$F0,$F8,$05,$08,$04,$00,$00	; $02D0C0 data
Frame_22BD3C:
	dc.b $00,$02,$FC,$05,$00,$00,$FF,$F0,$FC,$05,$08,$00,$00,$00	; $02D0CE data
Map_CNZButton:
	dc.b $00,$06,$00,$14,$00,$22	; $02D0DC data
Frame_22BD50:
	dc.b $00,$02,$F4,$05,$00,$00,$FF,$F0,$F4,$05,$08,$00,$00,$00	; $02D0E2 data
Frame_22BD5E:
	dc.b $00,$02,$FC,$04,$00,$04,$FF,$F0,$FC,$04,$08,$04,$00,$00	; $02D0F0 data
Frame_22BD6C:
	dc.b $00,$02,$F8,$05,$00,$00,$FF,$F0,$F8,$05,$08,$00,$00,$00	; $02D0FE data
Map_2PButton:
	dc.b $00,$06,$00,$0E,$00,$16	; $02D10C data
Frame_22BD80:
	dc.b $00,$01,$F8,$08,$00,$0D,$FF,$F4	; $02D112 data
Frame_22BD88:
	dc.b $00,$01,$F8,$08,$00,$10,$FF,$F4	; $02D11A data
Frame_22BD90:
	dc.b $00,$01,$FC,$08,$00,$0D,$FF,$F4	; $02D122 data
Obj_Animal:
	moveq	#$0,d0	; $02D12A
	move.b	$5(a0),d0	; $02D12C
	move.w	off_02D138(pc,d0.w),d1	; $02D130
	jmp	off_02D138(pc,d1.w)	; $02D134
off_02D138:
	dc.b $01,$1C,$02,$44,$02,$A0,$02,$E0,$02,$A0,$02,$A0,$02,$A0,$02,$E0	; $02D138 data
	dc.b $02,$A0,$02,$E0,$02,$A0,$02,$A0,$02,$A0,$02,$A0,$03,$66,$03,$88	; $02D148 data
	dc.b $03,$88,$03,$A8,$03,$E4,$04,$40,$04,$60,$04,$40,$04,$60,$04,$40	; $02D158 data
	dc.b $04,$A0,$04,$00	; $02D168 data
byte_02D16C:
	dc.b $05,$01,$00,$03,$05,$01,$00,$05,$06,$05,$02,$03,$06,$01,$06,$05	; $02D16C data
	dc.b $06,$05,$06,$05,$06,$05,$06,$05,$06,$05	; $02D17C data
word_02D186:
	dc.b $FE,$00,$FC,$00,$00,$02,$D7,$3A,$FE,$00,$FD,$00,$00,$02,$D6,$C2	; $02D186 data
	dc.b $FE,$80,$FD,$00,$00,$02,$D7,$3A,$FE,$C0,$FE,$80,$00,$02,$D7,$1C	; $02D196 data
	dc.b $FE,$40,$FD,$00,$00,$02,$D6,$FE,$FD,$00,$FC,$00,$00,$02,$D6,$C2	; $02D1A6 data
	dc.b $FD,$80,$FC,$80,$00,$02,$D6,$E0,$FD,$80,$FD,$00,$00,$02,$D6,$C2	; $02D1B6 data
	dc.b $FE,$00,$FC,$80,$00,$02,$D6,$E0,$FD,$40,$FD,$00,$00,$02,$D6,$E0	; $02D1C6 data
	dc.b $FE,$C0,$FE,$00,$00,$02,$D6,$E0,$FE,$00,$FD,$00,$00,$02,$D6,$E0	; $02D1D6 data
word_02D1E6:
	dc.b $FB,$C0,$FC,$00,$FB,$C0,$FC,$00,$FB,$C0,$FC,$00,$FD,$00,$FC,$00	; $02D1E6 data
	dc.b $FD,$00,$FC,$00,$FE,$80,$FD,$00,$FE,$80,$FD,$00,$FE,$C0,$FE,$80	; $02D1F6 data
	dc.b $FE,$40,$FD,$00,$FE,$00,$FD,$00,$FD,$80,$FC,$80	; $02D206 data
off_02D212:
	dc.b $00,$02,$D6,$C2,$00,$02,$D6,$C2,$00,$02,$D6,$C2,$00,$02,$D7,$3A	; $02D212 data
	dc.b $00,$02,$D7,$3A,$00,$02,$D7,$3A,$00,$02,$D7,$3A,$00,$02,$D7,$1C	; $02D222 data
	dc.b $00,$02,$D6,$FE,$00,$02,$D6,$C2,$00,$02,$D6,$E0	; $02D232 data
word_02D23E:
	dc.b $05,$A5,$05,$A5,$05,$A5,$05,$53,$05,$53,$05,$73,$05,$73,$05,$85	; $02D23E data
	dc.b $05,$93,$05,$65,$05,$B3	; $02D24E data
loc_02D254:
	tst.b	$2C(a0)	; $02D254
	beq.w	loc_02D2C0	; $02D258
	moveq	#$0,d0	; $02D25C
	move.b	$2C(a0),d0	; $02D25E
	add.w	d0,d0	; $02D262
	move.b	d0,$5(a0)	; $02D264
	subi.w	#$14,d0	; $02D268
	move.w	word_02D23E(pc,d0.w),$A(a0)	; $02D26C
	add.w	d0,d0	; $02D272
	move.l	off_02D212(pc,d0.w),$C(a0)	; $02D274
	lea	word_02D1E6(pc),a1	; $02D27A
	move.w	$0(a1,d0.w),$32(a0)	; $02D27E
	move.w	$0(a1,d0.w),$18(a0)	; $02D284
	move.w	$2(a1,d0.w),$34(a0)	; $02D28A
	move.w	$2(a1,d0.w),$1A(a0)	; $02D290
	move.b	#$C,$1E(a0)	; $02D296
	move.b	#$4,$4(a0)	; $02D29C
	bset	#$0,$4(a0)	; $02D2A2
	move.w	#$300,$8(a0)	; $02D2A8
	move.b	#$8,$7(a0)	; $02D2AE
	move.b	#$7,$24(a0)	; $02D2B4
	jmp	(Draw_Sprite_01A5CE).l	; $02D2BA
loc_02D2C0:
	addq.b	#2,$5(a0)	; $02D2C0
	jsr	(loc_001FAE).l	; $02D2C4
	move.w	#$580,$A(a0)	; $02D2CA
	andi.w	#$1,d0	; $02D2D0
	beq.s	loc_02D2DC	; $02D2D4
	move.w	#$592,$A(a0)	; $02D2D6
loc_02D2DC:
	moveq	#$0,d1	; $02D2DC
	move.b	(CURRENT_ZONE).w,d1	; $02D2DE
	add.w	d1,d1	; $02D2E2
	add.w	d0,d1	; $02D2E4
	lea	byte_02D16C(pc),a1	; $02D2E6
	move.b	$0(a1,d1.w),d0	; $02D2EA
	move.b	d0,$30(a0)	; $02D2EE
	lsl.w	#3,d0	; $02D2F2
	lea	word_02D186(pc),a1	; $02D2F4
	adda.w	d0,a1	; $02D2F8
	move.w	(a1)+,$32(a0)	; $02D2FA
	move.w	(a1)+,$34(a0)	; $02D2FE
	move.l	(a1)+,$C(a0)	; $02D302
	move.b	#$C,$1E(a0)	; $02D306
	move.b	#$4,$4(a0)	; $02D30C
	bset	#$0,$4(a0)	; $02D312
	move.w	#$300,$8(a0)	; $02D318
	move.b	#$8,$7(a0)	; $02D31E
	move.b	#$7,$24(a0)	; $02D324
	move.b	#$2,$22(a0)	; $02D32A
	move.w	#$FC00,$1A(a0)	; $02D330
	tst.b	$38(a0)	; $02D336
	bne.s	loc_02D366	; $02D33A
	jsr	(Create_New_Sprite_01B450).l	; $02D33C
	bne.s	loc_02D360	; $02D342
	move.l	#Obj_EnemyScore,(a1)	; $02D344
	move.w	$10(a0),$10(a1)	; $02D34A
	move.w	$14(a0),$14(a1)	; $02D350
	move.w	$3E(a0),d0	; $02D356
	lsr.w	#1,d0	; $02D35A
	move.b	d0,$22(a1)	; $02D35C
loc_02D360:
	jmp	(Draw_Sprite_01A5CE).l	; $02D360
loc_02D366:
	move.b	#$1C,$5(a0)	; $02D366
	clr.w	$18(a0)	; $02D36C
	jmp	(Draw_Sprite_01A5CE).l	; $02D370
loc_02D376:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02D376
loc_02D37C:
	tst.b	$4(a0)	; $02D37C
	bpl.s	loc_02D376	; $02D380
	jsr	(MoveSprite_01A584).l	; $02D382
	tst.w	$1A(a0)	; $02D388
	bmi.s	loc_02D3D2	; $02D38C
	jsr	(ObjCheckFloorDist).l	; $02D38E
	tst.w	d1	; $02D394
	bpl.s	loc_02D3D2	; $02D396
	add.w	d1,$14(a0)	; $02D398
	move.w	$32(a0),$18(a0)	; $02D39C
	move.w	$34(a0),$1A(a0)	; $02D3A2
	move.b	#$1,$22(a0)	; $02D3A8
	move.b	$30(a0),d0	; $02D3AE
	add.b	d0,d0	; $02D3B2
	addq.b	#4,d0	; $02D3B4
	move.b	d0,$5(a0)	; $02D3B6
	tst.b	$38(a0)	; $02D3BA
	beq.s	loc_02D3D2	; $02D3BE
	btst	#$4,($FFFFFE0F).w	; $02D3C0
	beq.s	loc_02D3D2	; $02D3C6
	neg.w	$18(a0)	; $02D3C8
	bchg	#$0,$4(a0)	; $02D3CC
loc_02D3D2:
	jmp	(Draw_Sprite_01A5CE).l	; $02D3D2
loc_02D3D8:
	jsr	(MoveSprite_01A584).l	; $02D3D8
	move.b	#$1,$22(a0)	; $02D3DE
	tst.w	$1A(a0)	; $02D3E4
	bmi.s	loc_02D404	; $02D3E8
	move.b	#$0,$22(a0)	; $02D3EA
	jsr	(ObjCheckFloorDist).l	; $02D3F0
	tst.w	d1	; $02D3F6
	bpl.s	loc_02D404	; $02D3F8
	add.w	d1,$14(a0)	; $02D3FA
	move.w	$34(a0),$1A(a0)	; $02D3FE
loc_02D404:
	tst.b	$2C(a0)	; $02D404
	bne.s	loc_02D480	; $02D408
	tst.b	$4(a0)	; $02D40A
	bpl.w	loc_02D376	; $02D40E
	jmp	(Draw_Sprite_01A5CE).l	; $02D412
loc_02D418:
	jsr	(MoveSprite2_01A5A4).l	; $02D418
	addi.w	#$18,$1A(a0)	; $02D41E
	tst.w	$1A(a0)	; $02D424
	bmi.s	loc_02D456	; $02D428
	jsr	(ObjCheckFloorDist).l	; $02D42A
	tst.w	d1	; $02D430
	bpl.s	loc_02D456	; $02D432
	add.w	d1,$14(a0)	; $02D434
	move.w	$34(a0),$1A(a0)	; $02D438
	tst.b	$2C(a0)	; $02D43E
	beq.s	loc_02D456	; $02D442
	cmpi.b	#$A,$2C(a0)	; $02D444
	beq.s	loc_02D456	; $02D44A
	neg.w	$18(a0)	; $02D44C
	bchg	#$0,$4(a0)	; $02D450
loc_02D456:
	subq.b	#1,$24(a0)	; $02D456
	bpl.s	loc_02D46C	; $02D45A
	move.b	#$1,$24(a0)	; $02D45C
	addq.b	#1,$22(a0)	; $02D462
	andi.b	#$1,$22(a0)	; $02D466
loc_02D46C:
	tst.b	$2C(a0)	; $02D46C
	bne.s	loc_02D480	; $02D470
	tst.b	$4(a0)	; $02D472
	bpl.w	loc_02D376	; $02D476
	jmp	(Draw_Sprite_01A5CE).l	; $02D47A
loc_02D480:
	move.w	$10(a0),d0	; $02D480
	sub.w	($FFFFB010).w,d0	; $02D484
	bcs.s	loc_02D498	; $02D488
	subi.w	#$180,d0	; $02D48A
	bpl.s	loc_02D498	; $02D48E
	tst.b	$4(a0)	; $02D490
	bpl.w	loc_02D376	; $02D494
loc_02D498:
	jmp	(Draw_Sprite_01A5CE).l	; $02D498
loc_02D49E:
	tst.b	$4(a0)	; $02D49E
	bpl.w	loc_02D376	; $02D4A2
	subq.w	#1,$36(a0)	; $02D4A6
	bne.w	loc_02D4BA	; $02D4AA
	move.b	#$2,$5(a0)	; $02D4AE
	move.w	#$80,$8(a0)	; $02D4B4
loc_02D4BA:
	jmp	(Draw_Sprite_01A5CE).l	; $02D4BA
loc_02D4C0:
	bsr.w	sub_02D66E	; $02D4C0
	bcc.s	loc_02D4DC	; $02D4C4
	move.w	$32(a0),$18(a0)	; $02D4C6
	move.w	$34(a0),$1A(a0)	; $02D4CC
	move.b	#$E,$5(a0)	; $02D4D2
	bra.w	loc_02D418	; $02D4D8
loc_02D4DC:
	bra.w	loc_02D480	; $02D4DC
loc_02D4E0:
	bsr.w	sub_02D66E	; $02D4E0
	bpl.s	loc_02D518	; $02D4E4
	clr.w	$18(a0)	; $02D4E6
	clr.w	$32(a0)	; $02D4EA
	jsr	(MoveSprite2_01A5A4).l	; $02D4EE
	addi.w	#$18,$1A(a0)	; $02D4F4
	bsr.w	sub_02D62E	; $02D4FA
	bsr.w	sub_02D656	; $02D4FE
	subq.b	#1,$24(a0)	; $02D502
	bpl.s	loc_02D518	; $02D506
	move.b	#$1,$24(a0)	; $02D508
	addq.b	#1,$22(a0)	; $02D50E
	andi.b	#$1,$22(a0)	; $02D512
loc_02D518:
	bra.w	loc_02D480	; $02D518
loc_02D51C:
	bsr.w	sub_02D66E	; $02D51C
	bpl.s	loc_02D574	; $02D520
	move.w	$32(a0),$18(a0)	; $02D522
	move.w	$34(a0),$1A(a0)	; $02D528
	move.b	#$4,$5(a0)	; $02D52E
	bra.w	loc_02D3D8	; $02D534
loc_02D538:
	jsr	(MoveSprite_01A584).l	; $02D538
	move.b	#$1,$22(a0)	; $02D53E
	tst.w	$1A(a0)	; $02D544
	bmi.s	loc_02D574	; $02D548
	move.b	#$0,$22(a0)	; $02D54A
	jsr	(ObjCheckFloorDist).l	; $02D550
	tst.w	d1	; $02D556
	bpl.s	loc_02D574	; $02D558
	not.b	$2D(a0)	; $02D55A
	bne.s	loc_02D56A	; $02D55E
	neg.w	$18(a0)	; $02D560
	bchg	#$0,$4(a0)	; $02D564
loc_02D56A:
	add.w	d1,$14(a0)	; $02D56A
	move.w	$34(a0),$1A(a0)	; $02D56E
loc_02D574:
	bra.w	loc_02D480	; $02D574
loc_02D578:
	bsr.w	sub_02D66E	; $02D578
	bpl.s	loc_02D594	; $02D57C
	clr.w	$18(a0)	; $02D57E
	clr.w	$32(a0)	; $02D582
	jsr	(MoveSprite_01A584).l	; $02D586
	bsr.w	sub_02D62E	; $02D58C
	bsr.w	sub_02D656	; $02D590
loc_02D594:
	bra.w	loc_02D480	; $02D594
loc_02D598:
	bsr.w	sub_02D66E	; $02D598
	bpl.s	loc_02D5D4	; $02D59C
	jsr	(MoveSprite_01A584).l	; $02D59E
	move.b	#$1,$22(a0)	; $02D5A4
	tst.w	$1A(a0)	; $02D5AA
	bmi.s	loc_02D5D4	; $02D5AE
	move.b	#$0,$22(a0)	; $02D5B0
	jsr	(ObjCheckFloorDist).l	; $02D5B6
	tst.w	d1	; $02D5BC
	bpl.s	loc_02D5D4	; $02D5BE
	neg.w	$18(a0)	; $02D5C0
	bchg	#$0,$4(a0)	; $02D5C4
	add.w	d1,$14(a0)	; $02D5CA
	move.w	$34(a0),$1A(a0)	; $02D5CE
loc_02D5D4:
	bra.w	loc_02D480	; $02D5D4
loc_02D5D8:
	bsr.w	sub_02D66E	; $02D5D8
	bpl.s	loc_02D62A	; $02D5DC
	jsr	(MoveSprite2_01A5A4).l	; $02D5DE
	addi.w	#$18,$1A(a0)	; $02D5E4
	tst.w	$1A(a0)	; $02D5EA
	bmi.s	loc_02D614	; $02D5EE
	jsr	(ObjCheckFloorDist).l	; $02D5F0
	tst.w	d1	; $02D5F6
	bpl.s	loc_02D614	; $02D5F8
	not.b	$2D(a0)	; $02D5FA
	bne.s	loc_02D60A	; $02D5FE
	neg.w	$18(a0)	; $02D600
	bchg	#$0,$4(a0)	; $02D604
loc_02D60A:
	add.w	d1,$14(a0)	; $02D60A
	move.w	$34(a0),$1A(a0)	; $02D60E
loc_02D614:
	subq.b	#1,$24(a0)	; $02D614
	bpl.s	loc_02D62A	; $02D618
	move.b	#$1,$24(a0)	; $02D61A
	addq.b	#1,$22(a0)	; $02D620
	andi.b	#$1,$22(a0)	; $02D624
loc_02D62A:
	bra.w	loc_02D480	; $02D62A
sub_02D62E:
	move.b	#$1,$22(a0)	; $02D62E
	tst.w	$1A(a0)	; $02D634
	bmi.s	locret_02D654	; $02D638
	move.b	#$0,$22(a0)	; $02D63A
	jsr	(ObjCheckFloorDist).l	; $02D640
	tst.w	d1	; $02D646
	bpl.s	locret_02D654	; $02D648
	add.w	d1,$14(a0)	; $02D64A
	move.w	$34(a0),$1A(a0)	; $02D64E
locret_02D654:
	rts	; $02D654
sub_02D656:
	bset	#$0,$4(a0)	; $02D656
	move.w	$10(a0),d0	; $02D65C
	sub.w	($FFFFB010).w,d0	; $02D660
	bcc.s	locret_02D66C	; $02D664
	bclr	#$0,$4(a0)	; $02D666
locret_02D66C:
	rts	; $02D66C
sub_02D66E:
	move.w	($FFFFB010).w,d0	; $02D66E
	sub.w	$10(a0),d0	; $02D672
	subi.w	#$B8,d0	; $02D676
	rts	; $02D67A
Obj_EnemyScore:
	move.l	#$2D758,$C(a0)	; $02D67C
	move.w	#$85E4,$A(a0)	; $02D684
	move.b	#$4,$4(a0)	; $02D68A
	move.w	#$80,$8(a0)	; $02D690
	move.b	#$8,$7(a0)	; $02D696
	move.w	#$FD00,$1A(a0)	; $02D69C
	move.l	#loc_02D6A8,(a0)	; $02D6A2
loc_02D6A8:
	tst.w	$1A(a0)	; $02D6A8
	bpl.w	loc_02D376	; $02D6AC
	jsr	(MoveSprite2_01A5A4).l	; $02D6B0
	addi.w	#$18,$1A(a0)	; $02D6B6
	jmp	(Draw_Sprite_01A5CE).l	; $02D6BC
Map_Animals1:
	dc.b $00,$0E,$00,$16,$00,$06	; $02D6C2 data
word_02D6C8:
	dc.b $00,$01,$F4,$06,$00,$00,$FF,$F8	; $02D6C8 data
word_02D6D0:
	dc.b $00,$01,$F8,$05,$00,$06,$FF,$F8	; $02D6D0 data
word_02D6D8:
	dc.b $00,$01,$F8,$05,$00,$0A,$FF,$F8	; $02D6D8 data
Map_Animals2:
	dc.b $00,$0E,$00,$16,$00,$06	; $02D6E0 data
word_02D6E6:
	dc.b $00,$01,$F4,$06,$00,$00,$FF,$F8	; $02D6E6 data
word_02D6EE:
	dc.b $00,$01,$F8,$09,$00,$06,$FF,$F4	; $02D6EE data
word_02D6F6:
	dc.b $00,$01,$F8,$09,$00,$0C,$FF,$F4	; $02D6F6 data
Map_Animals3:
	dc.b $00,$0E,$00,$16,$00,$06	; $02D6FE data
word_02D704:
	dc.b $00,$01,$F4,$06,$00,$00,$FF,$F8	; $02D704 data
word_02D70C:
	dc.b $00,$01,$F8,$09,$00,$06,$FF,$F4	; $02D70C data
word_02D714:
	dc.b $00,$01,$F8,$09,$00,$0C,$FF,$F4	; $02D714 data
Map_Animals4:
	dc.b $00,$0E,$00,$16,$00,$06	; $02D71C data
word_02D722:
	dc.b $00,$01,$F8,$06,$00,$00,$FF,$F8	; $02D722 data
word_02D72A:
	dc.b $00,$01,$FC,$05,$00,$06,$FF,$F8	; $02D72A data
word_02D732:
	dc.b $00,$01,$FC,$05,$00,$0A,$FF,$F8	; $02D732 data
Map_Animals5:
	dc.b $00,$0E,$00,$16,$00,$06	; $02D73A data
word_02D740:
	dc.b $00,$01,$F4,$06,$00,$00,$FF,$F8	; $02D740 data
word_02D748:
	dc.b $00,$01,$F4,$06,$00,$06,$FF,$F8	; $02D748 data
word_02D750:
	dc.b $00,$01,$F4,$06,$00,$0C,$FF,$F8	; $02D750 data
Map_EnemyScore:
	dc.b $00,$0E,$00,$16,$00,$1E,$00,$26,$00,$34,$00,$3C,$00,$4A	; $02D758 data
word_02D766:
	dc.b $00,$01,$FC,$04,$00,$00,$FF,$FA	; $02D766 data
word_02D76E:
	dc.b $00,$01,$FC,$04,$00,$02,$FF,$F8	; $02D76E data
word_02D776:
	dc.b $00,$01,$FC,$04,$00,$04,$FF,$F8	; $02D776 data
word_02D77E:
	dc.b $00,$02,$FC,$00,$00,$00,$FF,$F8,$FC,$04,$00,$06,$00,$00	; $02D77E data
word_02D78C:
	dc.b $00,$01,$FC,$00,$00,$00,$FF,$FC	; $02D78C data
word_02D794:
	dc.b $00,$02,$FC,$04,$00,$00,$FF,$F8,$FC,$04,$00,$06,$00,$05	; $02D794 data
word_02D7A2:
	dc.b $00,$02,$FC,$04,$00,$04,$FF,$F8,$FC,$04,$00,$06,$00,$07	; $02D7A2 data
Obj_StarPost:
	moveq	#$0,d0	; $02D7B0
	move.b	$5(a0),d0	; $02D7B2
	move.w	off_02D7BE(pc,d0.w),d1	; $02D7B6
	jmp	off_02D7BE(pc,d1.w)	; $02D7BA
off_02D7BE:
	dc.w loc_02D7C8-off_02D7BE	; $02D7BE
	dc.w loc_02D81A-off_02D7BE	; $02D7C0
	dc.w loc_02D900-off_02D7BE	; $02D7C2
	dc.w loc_02D912-off_02D7BE	; $02D7C4
	dc.w loc_02DC40-off_02D7BE	; $02D7C6
loc_02D7C8:
	addq.b	#2,$5(a0)	; $02D7C8
	move.l	#$2DB50,$C(a0)	; $02D7CC
	move.w	#$5EC,$A(a0)	; $02D7D4
	move.b	#$4,$4(a0)	; $02D7DA
	move.b	#$8,$7(a0)	; $02D7E0
	move.b	#$28,$6(a0)	; $02D7E6
	move.w	#$280,$8(a0)	; $02D7EC
	movea.w	$48(a0),a2	; $02D7F2
	btst	#$0,(a2)	; $02D7F6
	bne.s	loc_02D810	; $02D7FA
	move.b	(LAST_STAR_POST_HIT).w,d1	; $02D7FC
	andi.b	#$7F,d1	; $02D800
	move.b	$2C(a0),d2	; $02D804
	andi.b	#$7F,d2	; $02D808
	cmp.b	d2,d1	; $02D80C
	bcs.s	loc_02D81A	; $02D80E
loc_02D810:
	bset	#$0,(a2)	; $02D810
	move.b	#$2,$20(a0)	; $02D814
loc_02D81A:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $02D81A
	bne.w	loc_02D900	; $02D81E
	lea	(PLAYER_1).w,a3	; $02D822
	move.b	(LAST_STAR_POST_HIT).w,d1	; $02D826
	bsr.s	sub_02D830	; $02D82A
	bra.w	loc_02D900	; $02D82C
sub_02D830:
	andi.b	#$7F,d1	; $02D830
	move.b	$2C(a0),d2	; $02D834
	andi.b	#$7F,d2	; $02D838
	cmp.b	d2,d1	; $02D83C
	bcc.w	loc_02D8F2	; $02D83E
	move.w	$10(a3),d0	; $02D842
	sub.w	$10(a0),d0	; $02D846
	addi.w	#$8,d0	; $02D84A
	cmpi.w	#$10,d0	; $02D84E
	bcc.w	locret_02D8F0	; $02D852
	move.w	$14(a3),d0	; $02D856
	sub.w	$14(a0),d0	; $02D85A
	addi.w	#$40,d0	; $02D85E
	cmpi.w	#$68,d0	; $02D862
	bcc.w	locret_02D8F0	; $02D866
	moveq	#$63,d0	; $02D86A
	jsr	(loc_00160A).l	; $02D86C
	jsr	(Create_New_Sprite_01B450).l	; $02D872
	bne.s	loc_02D8D8	; $02D878
	move.l	#Obj_StarPost,(a1)	; $02D87A
	move.b	#$6,$5(a1)	; $02D880
	move.w	$10(a0),$30(a1)	; $02D886
	move.w	$14(a0),$32(a1)	; $02D88C
	subi.w	#$14,$32(a1)	; $02D892
	move.l	$C(a0),$C(a1)	; $02D898
	move.w	$A(a0),$A(a1)	; $02D89E
	move.b	#$4,$4(a1)	; $02D8A4
	move.b	#$8,$7(a1)	; $02D8AA
	move.b	#$8,$6(a1)	; $02D8B0
	move.w	#$200,$8(a1)	; $02D8B6
	move.b	#$2,$22(a1)	; $02D8BC
	move.w	#$20,$36(a1)	; $02D8C2
	move.w	a0,$3E(a1)	; $02D8C8
	cmpi.w	#$32,(RING_COUNT).w	; $02D8CC
	bcs.s	loc_02D8D8	; $02D8D2
	bsr.w	sub_02DBD0	; $02D8D4
loc_02D8D8:
	move.b	#$1,$20(a0)	; $02D8D8
	bsr.w	sub_02D96C	; $02D8DE
	move.b	#$4,$5(a0)	; $02D8E2
	movea.w	$48(a0),a2	; $02D8E8
	bset	#$0,(a2)	; $02D8EC
locret_02D8F0:
	rts	; $02D8F0
loc_02D8F2:
	tst.b	$20(a0)	; $02D8F2
	bne.s	locret_02D8FE	; $02D8F6
	move.b	#$2,$20(a0)	; $02D8F8
locret_02D8FE:
	rts	; $02D8FE
loc_02D900:
	lea	(Ani_Starpost).l,a1	; $02D900
	jsr	(Animate_Sprite_01A5E4).l	; $02D906
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02D90C
loc_02D912:
	subq.w	#1,$36(a0)	; $02D912
	bpl.s	loc_02D936	; $02D916
	movea.w	$3E(a0),a1	; $02D918
	cmpi.l	#Obj_StarPost,(a1)	; $02D91C
	bne.s	loc_02D930	; $02D922
	move.b	#$2,$20(a1)	; $02D924
	move.b	#$0,$22(a1)	; $02D92A
loc_02D930:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02D930
loc_02D936:
	move.b	$26(a0),d0	; $02D936
	subi.b	#$10,$26(a0)	; $02D93A
	subi.b	#$40,d0	; $02D940
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02D944
	muls.w	#$C00,d1	; $02D94A
	swap	d1	; $02D94E
	add.w	$30(a0),d1	; $02D950
	move.w	d1,$10(a0)	; $02D954
	muls.w	#$C00,d0	; $02D958
	swap	d0	; $02D95C
	add.w	$32(a0),d0	; $02D95E
	move.w	d0,$14(a0)	; $02D962
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $02D966
sub_02D96C:
	move.b	$2C(a0),(LAST_STAR_POST_HIT).w	; $02D96C
	move.w	$10(a0),(SAVED_X_POS).w	; $02D972
	move.w	$14(a0),(SAVED_Y_POS).w	; $02D978
Save_Level_Data:
	move.b	(LAST_STAR_POST_HIT).w,(SAVED_LAST_STAR_POST_HIT).w	; $02D97E
	move.w	(CURRENT_ZONE).w,(SAVED_ZONE_AND_ACT).w	; $02D984
	move.w	(APPARENT_ZONE).w,(SAVED_APPARENT_ZONE_AND_ACT).w	; $02D98A
	move.w	($FFFFB00A).w,(SAVED_ART_TILE).w	; $02D990
	move.w	($FFFFB046).w,(SAVED_SOLID_BITS).w	; $02D996
	move.w	(RING_COUNT).w,(SAVED_RING_COUNT).w	; $02D99C
	move.b	(EXTRA_LIFE_FLAGS).w,(SAVED_EXTRA_LIFE_FLAGS).w	; $02D9A2
	move.l	(TIMER).w,(SAVED_TIMER).w	; $02D9A8
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,(SAVED_DYNAMIC_RESIZE_ROUTINE).w	; $02D9AE
	move.w	(CAMERA_MAX_Y_POS).w,(SAVED_CAMERA_MAX_Y_POS).w	; $02D9B4
	move.w	(CAMERA_X_POS).w,(SAVED_CAMERA_X_POS).w	; $02D9BA
	move.w	(CAMERA_Y_POS).w,(SAVED_CAMERA_Y_POS).w	; $02D9C0
	move.w	(MEAN_WATER_LEVEL).w,(SAVED_MEAN_WATER_LEVEL).w	; $02D9C6
	move.b	(WATER_FULL_SCREEN_FLAG).w,(SAVED_WATER_FULL_SCREEN_FLAG).w	; $02D9CC
	rts	; $02D9D2
Save_Level_Data2:
	move.b	(LAST_STAR_POST_HIT).w,(SAVED2_LAST_STAR_POST_HIT).w	; $02D9D4
	move.w	(CURRENT_ZONE).w,(SAVED2_ZONE_AND_ACT).w	; $02D9DA
	move.w	(APPARENT_ZONE).w,(SAVED2_APPARENT_ZONE_AND_ACT).w	; $02D9E0
	move.w	$10(a0),(SAVED2_X_POS).w	; $02D9E6
	move.w	$14(a0),(SAVED2_Y_POS).w	; $02D9EC
	move.w	($FFFFB00A).w,(SAVED2_ART_TILE).w	; $02D9F2
	move.w	($FFFFB046).w,(SAVED2_SOLID_BITS).w	; $02D9F8
	move.w	(RING_COUNT).w,(SAVED2_RING_COUNT).w	; $02D9FE
	move.b	(EXTRA_LIFE_FLAGS).w,(SAVED2_EXTRA_LIFE_FLAGS).w	; $02DA04
	move.l	(TIMER).w,(SAVED2_TIMER).w	; $02DA0A
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,(SAVED2_DYNAMIC_RESIZE_ROUTINE).w	; $02DA10
	move.w	(CAMERA_MAX_Y_POS).w,(SAVED2_CAMERA_MAX_Y_POS).w	; $02DA16
	move.w	(CAMERA_X_POS).w,(SAVED2_CAMERA_X_POS).w	; $02DA1C
	move.w	(CAMERA_Y_POS).w,(SAVED2_CAMERA_Y_POS).w	; $02DA22
	move.w	(MEAN_WATER_LEVEL).w,(SAVED2_MEAN_WATER_LEVEL).w	; $02DA28
	move.b	(WATER_FULL_SCREEN_FLAG).w,(SAVED2_WATER_FULL_SCREEN_FLAG).w	; $02DA2E
	move.b	($FFFFB02B).w,(SAVED2_STATUS_SECONDARY).w	; $02DA34
	rts	; $02DA3A
Load_Starpost_Settings:
	tst.b	(SPECIAL_BONUS_ENTRY_FLAG).w	; $02DA3C
	bne.w	loc_02DACA	; $02DA40
	move.b	(SAVED_LAST_STAR_POST_HIT).w,(LAST_STAR_POST_HIT).w	; $02DA44
	move.w	(SAVED_ZONE_AND_ACT).w,(CURRENT_ZONE).w	; $02DA4A
	move.w	(SAVED_APPARENT_ZONE_AND_ACT).w,(APPARENT_ZONE).w	; $02DA50
	move.w	(SAVED_X_POS).w,($FFFFB010).w	; $02DA56
	move.w	(SAVED_Y_POS).w,($FFFFB014).w	; $02DA5C
	move.w	(SAVED_RING_COUNT).w,(RING_COUNT).w	; $02DA62
	move.b	(SAVED_EXTRA_LIFE_FLAGS).w,(EXTRA_LIFE_FLAGS).w	; $02DA68
	tst.b	(RESPAWN_TABLE_KEEP).w	; $02DA6E
	bne.s	loc_02DA7C	; $02DA72
	clr.w	(RING_COUNT).w	; $02DA74
	clr.b	(EXTRA_LIFE_FLAGS).w	; $02DA78
loc_02DA7C:
	move.l	(SAVED_TIMER).w,(TIMER).w	; $02DA7C
	move.b	#$3B,($FFFFFE25).w	; $02DA82
	subq.b	#1,($FFFFFE24).w	; $02DA88
	move.w	(SAVED_ART_TILE).w,($FFFFB00A).w	; $02DA8C
	move.w	(SAVED_SOLID_BITS).w,($FFFFB046).w	; $02DA92
	move.b	(SAVED_DYNAMIC_RESIZE_ROUTINE).w,(DYNAMIC_RESIZE_ROUTINE).w	; $02DA98
	move.w	(SAVED_CAMERA_MAX_Y_POS).w,(CAMERA_MAX_Y_POS).w	; $02DA9E
	move.w	(SAVED_CAMERA_MAX_Y_POS).w,(CAMERA_TARGET_MAX_Y_POS).w	; $02DAA4
	move.w	(SAVED_CAMERA_X_POS).w,(CAMERA_X_POS).w	; $02DAAA
	move.w	(SAVED_CAMERA_Y_POS).w,(CAMERA_Y_POS).w	; $02DAB0
	tst.b	(WATER_FLAG).w	; $02DAB6
	beq.s	locret_02DAC8	; $02DABA
	move.w	(SAVED_MEAN_WATER_LEVEL).w,(MEAN_WATER_LEVEL).w	; $02DABC
	move.b	(SAVED_WATER_FULL_SCREEN_FLAG).w,(WATER_FULL_SCREEN_FLAG).w	; $02DAC2
locret_02DAC8:
	rts	; $02DAC8
loc_02DACA:
	clr.b	(SPECIAL_BONUS_ENTRY_FLAG).w	; $02DACA
	move.w	(SAVED2_ZONE_AND_ACT).w,(CURRENT_ZONE).w	; $02DACE
	move.w	(SAVED2_APPARENT_ZONE_AND_ACT).w,(APPARENT_ZONE).w	; $02DAD4
	move.w	(SAVED2_X_POS).w,($FFFFB010).w	; $02DADA
	move.w	(SAVED2_Y_POS).w,($FFFFB014).w	; $02DAE0
	move.w	(SAVED2_RING_COUNT).w,(RING_COUNT).w	; $02DAE6
	move.b	(SAVED2_EXTRA_LIFE_FLAGS).w,(EXTRA_LIFE_FLAGS).w	; $02DAEC
	move.l	(SAVED2_TIMER).w,(TIMER).w	; $02DAF2
	move.b	#$3B,($FFFFFE25).w	; $02DAF8
	subq.b	#1,($FFFFFE24).w	; $02DAFE
	move.w	(SAVED2_ART_TILE).w,($FFFFB00A).w	; $02DB02
	move.w	(SAVED2_SOLID_BITS).w,($FFFFB046).w	; $02DB08
	move.b	(SAVED2_DYNAMIC_RESIZE_ROUTINE).w,(DYNAMIC_RESIZE_ROUTINE).w	; $02DB0E
	move.w	(SAVED2_CAMERA_MAX_Y_POS).w,(CAMERA_MAX_Y_POS).w	; $02DB14
	move.w	(SAVED2_CAMERA_MAX_Y_POS).w,(CAMERA_TARGET_MAX_Y_POS).w	; $02DB1A
	move.w	(SAVED2_CAMERA_X_POS).w,(CAMERA_X_POS).w	; $02DB20
	move.w	(SAVED2_CAMERA_Y_POS).w,(CAMERA_Y_POS).w	; $02DB26
	tst.b	(WATER_FLAG).w	; $02DB2C
	beq.s	locret_02DB3E	; $02DB30
	move.w	(SAVED2_MEAN_WATER_LEVEL).w,(MEAN_WATER_LEVEL).w	; $02DB32
	move.b	(SAVED2_WATER_FULL_SCREEN_FLAG).w,(WATER_FULL_SCREEN_FLAG).w	; $02DB38
locret_02DB3E:
	rts	; $02DB3E
Ani_Starpost:
	dc.b $00,$06,$00,$09,$00,$0C	; $02DB40 data
byte_02DB46:
	dc.b $0F,$00,$FF	; $02DB46 data
byte_02DB49:
	dc.b $0F,$01,$FF	; $02DB49 data
byte_02DB4C:
	dc.b $03,$00,$04,$FF	; $02DB4C data
Map_StarPost:
	dc.b $00,$0A,$00,$24,$00,$38,$00,$40,$00,$48	; $02DB50 data
word_02DB5A:
	dc.b $00,$04,$E8,$01,$00,$0E,$FF,$FC,$F8,$03,$00,$10,$FF,$F8,$F8,$03	; $02DB5A data
	dc.b $08,$10,$00,$00,$D8,$05,$00,$06,$FF,$F8	; $02DB6A data
word_02DB74:
	dc.b $00,$03,$E8,$01,$00,$0E,$FF,$FC,$F8,$03,$00,$10,$FF,$F8,$F8,$03	; $02DB74 data
	dc.b $08,$10,$00,$00	; $02DB84 data
word_02DB88:
	dc.b $00,$01,$F8,$05,$00,$06,$FF,$F8	; $02DB88 data
word_02DB90:
	dc.b $00,$01,$F8,$05,$00,$0A,$FF,$F8	; $02DB90 data
word_02DB98:
	dc.b $00,$04,$E8,$01,$00,$0E,$FF,$FC,$F8,$03,$00,$10,$FF,$F8,$F8,$03	; $02DB98 data
	dc.b $08,$10,$00,$00,$D8,$05,$00,$0A,$FF,$F8	; $02DBA8 data
Map_StarpostStars:
	dc.b $00,$06,$00,$0E,$00,$16	; $02DBB2 data
word_02DBB8:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $02DBB8 data
word_02DBC0:
	dc.b $00,$01,$FC,$00,$00,$04,$FF,$FC	; $02DBC0 data
word_02DBC8:
	dc.b $00,$01,$FC,$00,$00,$05,$FF,$FC	; $02DBC8 data
sub_02DBD0:
	moveq	#$3,d1	; $02DBD0
	moveq	#$0,d2	; $02DBD2
loc_02DBD4:
	jsr	(Create_New_Sprite_01B450).l	; $02DBD4
	bne.s	locret_02DC3E	; $02DBDA
	move.l	(a0),(a1)	; $02DBDC
	move.l	#$2DBB2,$C(a1)	; $02DBDE
	move.w	#$5EC,$A(a1)	; $02DBE6
	move.b	#$4,$4(a1)	; $02DBEC
	move.b	#$8,$5(a1)	; $02DBF2
	move.w	$10(a0),d0	; $02DBF8
	move.w	d0,$10(a1)	; $02DBFC
	move.w	d0,$30(a1)	; $02DC00
	move.w	$14(a0),d0	; $02DC04
	subi.w	#$30,d0	; $02DC08
	move.w	d0,$14(a1)	; $02DC0C
	move.w	d0,$32(a1)	; $02DC10
	move.w	$8(a0),$8(a1)	; $02DC14
	move.b	#$8,$7(a1)	; $02DC1A
	move.b	#$1,$22(a1)	; $02DC20
	move.w	#$FC00,$18(a1)	; $02DC26
	move.w	#$0,$1A(a1)	; $02DC2C
	move.w	d2,$34(a1)	; $02DC32
	addi.w	#$40,d2	; $02DC36
	dbf	d1,loc_02DBD4	; $02DC3A
locret_02DC3E:
	rts	; $02DC3E
loc_02DC40:
	move.b	$29(a0),d0	; $02DC40
	beq.w	loc_02DC82	; $02DC44
	andi.b	#$1,d0	; $02DC48
	beq.s	loc_02DC7E	; $02DC4C
	move.b	#$2,(SPECIAL_BONUS_ENTRY_FLAG).w	; $02DC4E
	move.w	#$1300,(CURRENT_ZONE).w	; $02DC54
	move.w	#$1300,(APPARENT_ZONE).w	; $02DC5A
	move.b	#$0,(LAST_STAR_POST_HIT).w	; $02DC60
	move.b	#$1,(RESTART_LEVEL_FLAG).w	; $02DC66
	move.b	($FFFFB02B).w,(SAVED2_STATUS_SECONDARY).w	; $02DC6C
	move.b	#$1,(RESPAWN_TABLE_KEEP).w	; $02DC72
	jsr	(Clear_SpriteRingMem).l	; $02DC78
loc_02DC7E:
	clr.b	$29(a0)	; $02DC7E
loc_02DC82:
	addi.w	#$A,$34(a0)	; $02DC82
	move.w	$34(a0),d0	; $02DC88
	andi.w	#$FF,d0	; $02DC8C
	jsr	(Data_001FD4).l ; unresolved original control target $001FD4	; $02DC90
	asr.w	#5,d0	; $02DC96
	asr.w	#3,d1	; $02DC98
	move.w	d1,d3	; $02DC9A
	move.w	$34(a0),d2	; $02DC9C
	andi.w	#$3E0,d2	; $02DCA0
	lsr.w	#5,d2	; $02DCA4
	moveq	#$2,d5	; $02DCA6
	moveq	#$0,d4	; $02DCA8
	cmpi.w	#$10,d2	; $02DCAA
	ble.s	loc_02DCB2	; $02DCAE
	neg.w	d1	; $02DCB0
loc_02DCB2:
	andi.w	#$F,d2	; $02DCB2
	cmpi.w	#$8,d2	; $02DCB6
	ble.s	loc_02DCC2	; $02DCBA
	neg.w	d2	; $02DCBC
	andi.w	#$7,d2	; $02DCBE
loc_02DCC2:
	lsr.w	#1,d2	; $02DCC2
	beq.s	loc_02DCC8	; $02DCC4
	add.w	d1,d4	; $02DCC6
loc_02DCC8:
	asl.w	#1,d1	; $02DCC8
	dbf	d5,loc_02DCC2	; $02DCCA
	asr.w	#4,d4	; $02DCCE
	add.w	d4,d0	; $02DCD0
	addq.w	#1,$36(a0)	; $02DCD2
	move.w	$36(a0),d1	; $02DCD6
	cmpi.w	#$80,d1	; $02DCDA
	beq.s	loc_02DCEC	; $02DCDE
	bgt.s	loc_02DCF2	; $02DCE0
loc_02DCE2:
	muls.w	d1,d0	; $02DCE2
	muls.w	d1,d3	; $02DCE4
	asr.w	#7,d0	; $02DCE6
	asr.w	#7,d3	; $02DCE8
	bra.s	loc_02DD04	; $02DCEA
loc_02DCEC:
	move.b	#$D8,$28(a0)	; $02DCEC
loc_02DCF2:
	cmpi.w	#$180,d1	; $02DCF2
	ble.s	loc_02DD04	; $02DCF6
	neg.w	d1	; $02DCF8
	addi.w	#$200,d1	; $02DCFA
	bmi.w	loc_02DD38	; $02DCFE
	bra.s	loc_02DCE2	; $02DD02
loc_02DD04:
	move.w	$30(a0),d2	; $02DD04
	add.w	d3,d2	; $02DD08
	move.w	d2,$10(a0)	; $02DD0A
	move.w	$32(a0),d2	; $02DD0E
	add.w	d0,d2	; $02DD12
	move.w	d2,$14(a0)	; $02DD14
	addq.b	#1,$23(a0)	; $02DD18
	move.b	$23(a0),d0	; $02DD1C
	andi.w	#$6,d0	; $02DD20
	lsr.w	#1,d0	; $02DD24
	cmpi.b	#$3,d0	; $02DD26
	bne.s	loc_02DD2E	; $02DD2A
	moveq	#$1,d0	; $02DD2C
loc_02DD2E:
	move.b	d0,$22(a0)	; $02DD2E
	jmp	(Sprite_CheckDeleteTouch3_01B052).l	; $02DD32
loc_02DD38:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02DD38
Obj_GameOver:
	tst.l	(NEM_DECOMP_QUEUE).w	; $02DD3E
	beq.s	loc_02DD46	; $02DD42
	rts	; $02DD44
loc_02DD46:
	move.w	#$50,$10(a0)	; $02DD46
	btst	#$0,$22(a0)	; $02DD4C
	beq.s	loc_02DD5A	; $02DD52
	move.w	#$1F0,$10(a0)	; $02DD54
loc_02DD5A:
	move.w	#$F0,$14(a0)	; $02DD5A
	move.l	#$2EC5E,$C(a0)	; $02DD60
	move.w	#$879C,$A(a0)	; $02DD68
	move.w	#$0,$8(a0)	; $02DD6E
	move.l	#loc_02DD7A,(a0)	; $02DD74
loc_02DD7A:
	moveq	#$10,d1	; $02DD7A
	cmpi.w	#$120,$10(a0)	; $02DD7C
	beq.s	loc_02DD92	; $02DD82
	bcs.s	loc_02DD88	; $02DD84
	neg.w	d1	; $02DD86
loc_02DD88:
	add.w	d1,$10(a0)	; $02DD88
	jmp	(Draw_Sprite_01A5CE).l	; $02DD8C
loc_02DD92:
	move.w	#$1E0,$24(a0)	; $02DD92
	move.l	#loc_02DDA0,(a0)	; $02DD98
	rts	; $02DD9E
loc_02DDA0:
	move.w	#$0,(COLLISION_RESPONSE_LIST).w	; $02DDA0
	btst	#$0,$22(a0)	; $02DDA6
	bne.w	loc_02DDF2	; $02DDAC
	move.b	(CTRL_1_PRESSED).w,d0	; $02DDB0
	or.b	(CTRL_2_PRESSED).w,d0	; $02DDB4
	andi.b	#$F0,d0	; $02DDB8
	bne.s	loc_02DDCE	; $02DDBC
	tst.w	$24(a0)	; $02DDBE
	beq.s	loc_02DDCE	; $02DDC2
	subq.w	#1,$24(a0)	; $02DDC4
	jmp	(Draw_Sprite_01A5CE).l	; $02DDC8
loc_02DDCE:
	tst.b	(TIME_OVER_FLAG).w	; $02DDCE
	bne.s	loc_02DDE8	; $02DDD2
	move.b	#$14,(GAME_MODE).w	; $02DDD4
	tst.b	(CONTINUE_COUNT).w	; $02DDDA
	bne.s	loc_02DDF2	; $02DDDE
	move.b	#$0,(GAME_MODE).w	; $02DDE0
	bra.s	loc_02DDF2	; $02DDE6
loc_02DDE8:
	clr.l	(SAVED_TIMER).w	; $02DDE8
	move.w	#$1,(RESTART_LEVEL_FLAG).w	; $02DDEC
loc_02DDF2:
	jmp	(Draw_Sprite_01A5CE).l	; $02DDF2
Obj_TitleCard:
	moveq	#$0,d0	; $02DDF8
	move.b	$5(a0),d0	; $02DDFA
	move.w	TitleCard_Index(pc,d0.w),d1	; $02DDFE
	jmp	TitleCard_Index(pc,d1.w)	; $02DE02
TitleCard_Index:
	dc.w Obj_TitleCardInit-TitleCard_Index	; $02DE06
	dc.w Obj_TitleCardCreate-TitleCard_Index	; $02DE08
	dc.w Obj_TitleCardWait-TitleCard_Index	; $02DE0A
	dc.w Obj_TitleCardWait2-TitleCard_Index	; $02DE0C
Obj_TitleCardInit:
	cmpi.b	#$E,(CURRENT_ZONE).w	; $02DE0E
	bcs.s	loc_02DE28	; $02DE14
	cmpi.b	#$12,(CURRENT_ZONE).w	; $02DE16
	bhi.s	loc_02DE28	; $02DE1C
	st	$44(a0)	; $02DE1E
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02DE22
loc_02DE28:
	lea	($39BBE6).l,a1	; $02DE28
	move.w	#$A000,d2	; $02DE2E
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02DE32
	lea	($39B240).l,a1	; $02DE38
	tst.b	(APPARENT_ACT).w	; $02DE3E
	beq.s	loc_02DE4A	; $02DE42
	lea	($39B302).l,a1	; $02DE44
loc_02DE4A:
	move.w	#$A7A0,d2	; $02DE4A
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02DE4E
	lea	Data_02E0B4(pc),a1	; $02DE54
	moveq	#$0,d0	; $02DE58
	move.b	(APPARENT_ZONE).w,d0	; $02DE5A
	lsl.w	#2,d0	; $02DE5E
	movea.l	$0(a1,d0.w),a1	; $02DE60
	move.w	#$A9A0,d2	; $02DE64
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $02DE68
	move.w	#$5A,$2E(a0)	; $02DE6E
	clr.w	$32(a0)	; $02DE74
	st	$48(a0)	; $02DE78
	addq.b	#2,$5(a0)	; $02DE7C
	rts	; $02DE80
Obj_TitleCardCreate:
	tst.b	(KOS_MODULES_LEFT).w	; $02DE82
	bne.w	locret_02DF08	; $02DE86
	jsr	(Create_New_Sprite3_01B458).l	; $02DE8A
	bne.s	locret_02DF08	; $02DE90
	lea	Data_02E152(pc),a2	; $02DE92
	moveq	#$1,d1	; $02DE96
	cmpi.b	#$13,(CURRENT_ZONE).w	; $02DE98
	bcc.s	loc_02DEB2	; $02DE9E
	lea	Data_02E10C(pc),a2	; $02DEA0
	moveq	#$3,d1	; $02DEA4
	tst.b	$44(a0)	; $02DEA6
	beq.s	loc_02DEB2	; $02DEAA
	lea	Data_02E144(pc),a2	; $02DEAC
	moveq	#$0,d1	; $02DEB0
loc_02DEB2:
	addq.w	#1,$30(a0)	; $02DEB2
	move.l	(a2)+,(a1)	; $02DEB6
	move.w	(a2)+,$46(a1)	; $02DEB8
	move.w	(a2)+,$10(a1)	; $02DEBC
	move.w	(a2)+,$14(a1)	; $02DEC0
	move.b	(a2)+,$22(a1)	; $02DEC4
	move.b	(a2)+,$7(a1)	; $02DEC8
	move.w	(a2)+,d2	; $02DECC
	move.b	d2,$28(a1)	; $02DECE
	move.b	#$40,$4(a1)	; $02DED2
	move.l	#$2EC9E,$C(a1)	; $02DED8
	move.w	a0,$48(a1)	; $02DEE0
	jsr	(CreateNewSprite4).l	; $02DEE4
	dbne	d1,loc_02DEB2	; $02DEEA
	tst.b	$3E(a0)	; $02DEEE
	beq.s	loc_02DF04	; $02DEF2
	cmpi.b	#$6,(APPARENT_ZONE).w	; $02DEF4
	bne.s	loc_02DF04	; $02DEFA
	moveq	#$25,d0	; $02DEFC
	jsr	(loc_001984).l	; $02DEFE
loc_02DF04:
	addq.b	#2,$5(a0)	; $02DF04
locret_02DF08:
	rts	; $02DF08
Obj_TitleCardWait:
	tst.w	$34(a0)	; $02DF0A
	beq.s	loc_02DF16	; $02DF0E
	clr.w	$34(a0)	; $02DF10
	rts	; $02DF14
loc_02DF16:
	tst.w	$3E(a0)	; $02DF16
	beq.s	loc_02DF52	; $02DF1A
	clr.l	(TIMER).w	; $02DF1C
	clr.w	(RING_COUNT).w	; $02DF20
	clr.w	(TOTAL_RING_COUNT).w	; $02DF24
	clr.b	(EXTRA_LIFE_FLAGS).w	; $02DF28
	clr.l	(TIMER_P2).w	; $02DF2C
	clr.w	(RING_COUNT_P2).w	; $02DF30
	clr.w	(TOTAL_RING_COUNT_P2).w	; $02DF34
	st	(UPDATE_HUD_TIMER).w	; $02DF38
	st	(UPDATE_HUD_RING_COUNT).w	; $02DF3C
	move.b	#$1E,($FFFFB02C).w	; $02DF40
	move.b	#$1E,($FFFFB076).w	; $02DF46
	jsr	(Data_055554).l ; unresolved original control target $055554	; $02DF4C
loc_02DF52:
	clr.w	$48(a0)	; $02DF52
	addq.b	#2,$5(a0)	; $02DF56
	rts	; $02DF5A
Obj_TitleCardWait2:
	tst.w	$2E(a0)	; $02DF5C
	beq.s	loc_02DF68	; $02DF60
	subq.w	#1,$2E(a0)	; $02DF62
	rts	; $02DF66
loc_02DF68:
	tst.w	$30(a0)	; $02DF68
	beq.s	loc_02DF74	; $02DF6C
	addq.w	#1,$32(a0)	; $02DF6E
	rts	; $02DF72
loc_02DF74:
	tst.b	$44(a0)	; $02DF74
	bne.s	loc_02DFA4	; $02DF78
	cmpi.b	#$13,(CURRENT_ZONE).w	; $02DF7A
	bcc.s	loc_02DFA4	; $02DF80
	tst.w	$3E(a0)	; $02DF82
	beq.s	loc_02DF8E	; $02DF86
	st	(END_OF_LEVEL_FLAG).w	; $02DF88
	bra.s	loc_02DF9A	; $02DF8C
loc_02DF8E:
	lea	(Data_0539E0).l,a1	; $02DF8E
	jsr	(Unresolved_0019B6).l ; unresolved original control target $0019B6	; $02DF94
loc_02DF9A:
	jsr	LoadEnemyArt(pc)	; $02DF9A
	jsr	(Data_0558C2).l ; unresolved original control target $0558C2	; $02DF9E
loc_02DFA4:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02DFA4
Obj_TitleCardRedBanner:
	movea.w	$48(a0),a1	; $02DFAA
	move.w	$32(a1),d0	; $02DFAE
	beq.s	loc_02DFD2	; $02DFB2
	tst.b	$4(a0)	; $02DFB4
	bmi.s	loc_02DFC4	; $02DFB8
	subq.w	#1,$30(a1)	; $02DFBA
	jmp	(Delete_Current_Sprite_01A5BE).l	; $02DFBE
loc_02DFC4:
	cmp.b	$28(a0),d0	; $02DFC4
	bcs.s	loc_02DFE8	; $02DFC8
	subi.w	#$20,$14(a0)	; $02DFCA
	bra.s	loc_02DFE8	; $02DFD0
loc_02DFD2:
	move.w	$14(a0),d0	; $02DFD2
	cmp.w	$46(a0),d0	; $02DFD6
	beq.s	loc_02DFE8	; $02DFDA
	addi.w	#$10,d0	; $02DFDC
	move.w	d0,$14(a0)	; $02DFE0
	st	$34(a1)	; $02DFE4
loc_02DFE8:
	move.b	#$70,$6(a0)	; $02DFE8
	jmp	(Draw_Sprite_01A5CE).l	; $02DFEE
Obj_TitleCardName:
	move.b	(APPARENT_ZONE).w,d0	; $02DFF4
	add.b	d0,$22(a0)	; $02DFF8
	move.l	#Obj_TitleCardElement,(a0)	; $02DFFC

 if * <> $2E002
  fatal "Section size changed: General/Objects/Objects_02C000.asm"
 endif
