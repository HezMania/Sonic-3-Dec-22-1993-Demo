; ROM $01C000-$01E000 (end exclusive)
 if * <> $1C000
  fatal "Section start moved: General/Objects/Objects_01C000.asm"
 endif

locret_01C000:
	rts	; $01C000
loc_01C002:
	cmpi.w	#$360,(CAMERA_X_POS).w	; $01C002
	bcc.s	loc_01C018	; $01C008
	cmpi.w	#$3E0,(CAMERA_Y_POS).w	; $01C00A
	bcc.s	locret_01C03C	; $01C010
	subq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C012
	bra.s	loc_01C02C	; $01C016
loc_01C018:
	cmpi.w	#$500,(CAMERA_Y_POS).w	; $01C018
	bcs.s	locret_01C03C	; $01C01E
	cmpi.w	#$900,(CAMERA_X_POS).w	; $01C020
	bcs.s	locret_01C03C	; $01C026
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C028
loc_01C02C:
	lea	($FFFFFC70).w,a1	; $01C02C
	move.w	#$CEE,(a1)+	; $01C030
	move.w	#$ACE,(a1)+	; $01C034
	move.w	#$8A,(a1)+	; $01C038
locret_01C03C:
	rts	; $01C03C
locret_01C03E:
	rts	; $01C03E
HCZ2_Resize:
	moveq	#$0,d0	; $01C040
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01C042
	move.w	off_01C04E(pc,d0.w),d0	; $01C046
	jmp	off_01C04E(pc,d0.w)	; $01C04A
off_01C04E:
	dc.w loc_01C052-off_01C04E	; $01C04E
	dc.w locret_01C064-off_01C04E	; $01C050
loc_01C052:
	cmpi.w	#$C00,(CAMERA_X_POS).w	; $01C052
	bcs.s	locret_01C062	; $01C058
	st	(EVENTS_FG_5).w	; $01C05A
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C05E
locret_01C062:
	rts	; $01C062
locret_01C064:
	rts	; $01C064
MGZ1_Resize:
	moveq	#$0,d0	; $01C066
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01C068
	move.w	off_01C074(pc,d0.w),d0	; $01C06C
	jmp	off_01C074(pc,d0.w)	; $01C070
off_01C074:
	dc.w loc_01C07A-off_01C074	; $01C074
	dc.w loc_01C0B8-off_01C074	; $01C076
	dc.w locret_01C112-off_01C074	; $01C078
loc_01C07A:
	move.w	(CAMERA_Y_POS).w,d0	; $01C07A
	cmpi.w	#$600,d0	; $01C07E
	bcs.s	locret_01C0B6	; $01C082
	cmpi.w	#$700,d0	; $01C084
	bcc.s	locret_01C0B6	; $01C088
	cmpi.w	#$3A00,(CAMERA_X_POS).w	; $01C08A
	bcs.s	locret_01C0B6	; $01C090
	move.w	#$6A0,d0	; $01C092
	move.w	d0,(CAMERA_MIN_Y_POS).w	; $01C096
	move.w	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $01C09A
	move.w	d0,(CAMERA_MAX_Y_POS).w	; $01C09E
	move.w	d0,(CAMERA_TARGET_MAX_Y_POS).w	; $01C0A2
	move.w	#$3C80,d0	; $01C0A6
	move.w	d0,(CAMERA_MAX_X_POS).w	; $01C0AA
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $01C0AE
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C0B2
locret_01C0B6:
	rts	; $01C0B6
loc_01C0B8:
	cmpi.w	#$3A00,(CAMERA_X_POS).w	; $01C0B8
	bcs.s	loc_01C0F2	; $01C0BE
	move.w	#$3C80,d0	; $01C0C0
	cmp.w	(CAMERA_X_POS).w,d0	; $01C0C4
	bhi.s	locret_01C110	; $01C0C8
	move.w	d0,(CAMERA_MIN_X_POS).w	; $01C0CA
	move.w	d0,(CAMERA_TARGET_MIN_X_POS).w	; $01C0CE
	jsr	(Create_New_Sprite_01B450).l	; $01C0D2
	bne.s	loc_01C0EC	; $01C0D8
	move.l	#$4B5C6,(a1)	; $01C0DA
	move.w	#$3D20,$10(a1)	; $01C0E0
	move.w	#$668,$14(a1)	; $01C0E6
loc_01C0EC:
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C0EC
	rts	; $01C0F0
loc_01C0F2:
	move.l	#$1000,d0	; $01C0F2
	move.l	d0,(CAMERA_MIN_Y_POS).w	; $01C0F8
	move.l	d0,(CAMERA_TARGET_MIN_Y_POS).w	; $01C0FC
	move.w	#$6000,d0	; $01C100
	move.w	d0,(CAMERA_MAX_X_POS).w	; $01C104
	move.w	d0,(CAMERA_TARGET_MAX_X_POS).w	; $01C108
	subq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C10C
locret_01C110:
	rts	; $01C110
locret_01C112:
	rts	; $01C112
CNZ1_Resize:
	rts	; $01C114
ICZ1_Resize:
	moveq	#$0,d0	; $01C116
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01C118
	move.w	off_01C124(pc,d0.w),d0	; $01C11C
	jmp	off_01C124(pc,d0.w)	; $01C120
off_01C124:
	dc.w loc_01C12A-off_01C124	; $01C124
	dc.w loc_01C144-off_01C124	; $01C126
	dc.w locret_01C156-off_01C124	; $01C128
loc_01C12A:
	cmpi.w	#$3700,(CAMERA_X_POS).w	; $01C12A
	bcs.s	locret_01C142	; $01C130
	cmpi.w	#$68C,(CAMERA_Y_POS).w	; $01C132
	bcs.s	locret_01C142	; $01C138
	st	(EVENTS_FG_5).w	; $01C13A
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C13E
locret_01C142:
	rts	; $01C142
loc_01C144:
	cmpi.w	#$3940,(CAMERA_X_POS).w	; $01C144
	bcs.s	locret_01C154	; $01C14A
	st	(EVENTS_FG_5).w	; $01C14C
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C150
locret_01C154:
	rts	; $01C154
locret_01C156:
	rts	; $01C156
ICZ2_Resize:
	moveq	#$0,d0	; $01C158
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01C15A
	move.w	off_01C166(pc,d0.w),d0	; $01C15E
	jmp	off_01C166(pc,d0.w)	; $01C162
off_01C166:
	dc.w loc_01C16A-off_01C166	; $01C166
	dc.w locret_01C186-off_01C166	; $01C168
loc_01C16A:
	cmpi.w	#$740,(CAMERA_X_POS).w	; $01C16A
	bcs.s	locret_01C184	; $01C170
	cmpi.w	#$400,(CAMERA_Y_POS).w	; $01C172
	bcc.s	locret_01C184	; $01C178
	move.w	#$740,(CAMERA_MIN_X_POS).w	; $01C17A
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C180
locret_01C184:
	rts	; $01C184
locret_01C186:
	rts	; $01C186
LBZ1_Resize:
	rts	; $01C188
LBZ2_Resize:
	moveq	#$0,d0	; $01C18A
	move.b	(DYNAMIC_RESIZE_ROUTINE).w,d0	; $01C18C
	move.w	off_01C198(pc,d0.w),d0	; $01C190
	jmp	off_01C198(pc,d0.w)	; $01C194
off_01C198:
	dc.w loc_01C19C-off_01C198	; $01C198
	dc.w locret_01C1F4-off_01C198	; $01C19A
loc_01C19C:
	cmpi.w	#$3BC0,(CAMERA_X_POS).w	; $01C19C
	bcs.s	locret_01C1F2	; $01C1A2
	cmpi.w	#$500,(CAMERA_Y_POS).w	; $01C1A4
	bcs.s	locret_01C1F2	; $01C1AA
	addq.b	#2,(DYNAMIC_RESIZE_ROUTINE).w	; $01C1AC
	lea	($3E69B0).l,a1	; $01C1B0
	lea	(BLOCK_TABLE).w,a2	; $01C1B6
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $01C1BA
	lea	($3ED3D4).l,a1	; $01C1C0
	lea	(CHUNK_TABLE).l,a2	; $01C1C6
	jsr	(Unresolved_001E62).l ; unresolved original control target $001E62	; $01C1CC
	lea	($3E8F72).l,a1	; $01C1D2
	move.w	#$0,d2	; $01C1D8
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01C1DC
	lea	($37F6EE).l,a1	; $01C1E2
	move.w	#$B400,d2	; $01C1E8
	jsr	(Unresolved_001D5C).l ; unresolved original control target $001D5C	; $01C1EC
locret_01C1F2:
	rts	; $01C1F2
locret_01C1F4:
	rts	; $01C1F4
No_Resize:
	rts	; $01C1F6
Resize_MaxYFromX:
	move.w	(CAMERA_X_POS).w,d0	; $01C1F8
loc_01C1FC:
	move.l	(a1)+,d1	; $01C1FC
	cmp.w	d1,d0	; $01C1FE
	bhi.s	loc_01C1FC	; $01C200
	swap	d1	; $01C202
	tst.w	d1	; $01C204
	bpl.s	loc_01C210	; $01C206
	andi.w	#$7FFF,d1	; $01C208
	move.w	d1,(CAMERA_MAX_Y_POS).w	; $01C20C
loc_01C210:
	move.w	d1,(CAMERA_TARGET_MAX_Y_POS).w	; $01C210
	rts	; $01C214
	moveq	#$0,d0	; $01C216
	move.b	(LRZ_ROCKS_ROUTINE).w,d0	; $01C218
	move.w	Data_01C224(pc,d0.w),d0	; $01C21C
	jmp	Data_01C224(pc,d0.w)	; $01C220
Data_01C224:
	dc.w loc_01C228-Data_01C224	; $01C224
	dc.w loc_01C25E-Data_01C224	; $01C226
loc_01C228:
	addq.b	#2,(LRZ_ROCKS_ROUTINE).w	; $01C228
	lea	($1EEF6A).l,a1	; $01C22C
	move.w	(CAMERA_X_POS).w,d4	; $01C232
	subq.w	#8,d4	; $01C236
	bhi.s	loc_01C240	; $01C238
	moveq	#$1,d4	; $01C23A
	bra.s	loc_01C240	; $01C23C
loc_01C23E:
	addq.l	#6,a1	; $01C23E
loc_01C240:
	cmp.w	$2(a1),d4	; $01C240
	bhi.s	loc_01C23E	; $01C244
	move.l	a1,(LRZ_ROCKS_ADDR_FRONT).w	; $01C246
	addi.w	#$150,d4	; $01C24A
	bra.s	loc_01C252	; $01C24E
loc_01C250:
	addq.l	#6,a1	; $01C250
loc_01C252:
	cmp.w	$2(a1),d4	; $01C252
	bhi.s	loc_01C250	; $01C256
	move.l	a1,(LRZ_ROCKS_ADDR_BACK).w	; $01C258
	rts	; $01C25C
loc_01C25E:
	movea.l	(LRZ_ROCKS_ADDR_FRONT).w,a1	; $01C25E
	move.w	(CAMERA_X_POS).w,d4	; $01C262
	subq.w	#8,d4	; $01C266
	bhi.s	loc_01C270	; $01C268
	moveq	#$1,d4	; $01C26A
	bra.s	loc_01C270	; $01C26C
loc_01C26E:
	addq.l	#6,a1	; $01C26E
loc_01C270:
	cmp.w	$2(a1),d4	; $01C270
	bhi.s	loc_01C26E	; $01C274
	bra.s	loc_01C27A	; $01C276
loc_01C278:
	subq.l	#6,a1	; $01C278
loc_01C27A:
	cmp.w	-$4(a1),d4	; $01C27A
	bls.s	loc_01C278	; $01C27E
	move.l	a1,(LRZ_ROCKS_ADDR_FRONT).w	; $01C280
	movea.l	(LRZ_ROCKS_ADDR_BACK).w,a2	; $01C284
	addi.w	#$150,d4	; $01C288
	bra.s	loc_01C290	; $01C28C
loc_01C28E:
	addq.l	#6,a2	; $01C28E
loc_01C290:
	cmp.w	$2(a2),d4	; $01C290
	bhi.s	loc_01C28E	; $01C294
	bra.s	loc_01C29A	; $01C296
loc_01C298:
	subq.l	#6,a2	; $01C298
loc_01C29A:
	cmp.w	-$4(a2),d4	; $01C29A
	bls.s	loc_01C298	; $01C29E
	move.l	a2,(LRZ_ROCKS_ADDR_BACK).w	; $01C2A0
	rts	; $01C2A4
sub_01C2A6:
	movea.l	(LRZ_ROCKS_ADDR_FRONT).w,a0	; $01C2A6
	move.l	(LRZ_ROCKS_ADDR_BACK).w,d2	; $01C2AA
	sub.l	a0,d2	; $01C2AE
	beq.s	locret_01C2FA	; $01C2B0
	lea	LRZ_Rock_SpriteData(pc),a1	; $01C2B2
	move.w	#$78,d3	; $01C2B6
	move.w	$4(a3),d4	; $01C2BA
	move.w	#$F0,d5	; $01C2BE
loc_01C2C2:
	move.w	$4(a0),d1	; $01C2C2
	sub.w	d4,d1	; $01C2C6
	addq.w	#8,d1	; $01C2C8
	cmp.w	d5,d1	; $01C2CA
	bcc.s	loc_01C2F4	; $01C2CC
	add.w	d3,d1	; $01C2CE
	move.w	$2(a0),d0	; $01C2D0
	sub.w	(a3),d0	; $01C2D4
	addi.w	#$80,d0	; $01C2D6
	move.w	(a0),d6	; $01C2DA
	lsl.w	#3,d6	; $01C2DC
	lea	$0(a1,d6.w),a2	; $01C2DE
	add.w	(a2)+,d1	; $01C2E2
	move.w	d1,(a6)+	; $01C2E4
	move.w	(a2)+,d6	; $01C2E6
	move.b	d6,(a6)	; $01C2E8
	addq.w	#2,a6	; $01C2EA
	move.w	(a2)+,(a6)+	; $01C2EC
	add.w	(a2)+,d0	; $01C2EE
	move.w	d0,(a6)+	; $01C2F0
	subq.w	#1,d7	; $01C2F2
loc_01C2F4:
	addq.l	#6,a0	; $01C2F4
	subq.w	#6,d2	; $01C2F6
	bne.s	loc_01C2C2	; $01C2F8
locret_01C2FA:
	rts	; $01C2FA
LRZ_Rock_SpriteData:
	binclude "Levels/LRZ/Misc/Rock Sprite Attribute Data S3.bin"	; whole_file_exact_match
Obj_PathSwap:
	move.l	#$1C704,$C(a0)	; $01C354
	move.w	#$26BC,$A(a0)	; $01C35C
	ori.b	#$4,$4(a0)	; $01C362
	move.b	#$40,$7(a0)	; $01C368
	move.b	#$40,$6(a0)	; $01C36E
	move.w	#$280,$8(a0)	; $01C374
	move.b	$2C(a0),d0	; $01C37A
	btst	#$2,d0	; $01C37E
	beq.s	loc_01C3E2	; $01C382
	andi.w	#$7,d0	; $01C384
	move.b	d0,$22(a0)	; $01C388
	andi.w	#$3,d0	; $01C38C
	add.w	d0,d0	; $01C390
	move.w	word_01C3DA(pc,d0.w),$32(a0)	; $01C392
	move.w	$14(a0),d1	; $01C398
	lea	(PLAYER_1).w,a1	; $01C39C
	cmp.w	$14(a1),d1	; $01C3A0
	bcc.s	loc_01C3AC	; $01C3A4
	move.b	#$1,$34(a0)	; $01C3A6
loc_01C3AC:
	lea	(PLAYER_2).w,a1	; $01C3AC
	cmp.w	$14(a1),d1	; $01C3B0
	bcc.s	loc_01C3BC	; $01C3B4
	move.b	#$1,$35(a0)	; $01C3B6
loc_01C3BC:
	move.l	#loc_01C59A,(a0)	; $01C3BC
	tst.w	($FFFFFFD8).w	; $01C3C2
	beq.w	loc_01C59A	; $01C3C6
	move.l	#loc_01C5C4,(a0)	; $01C3CA
	move.w	#$63D2,$A(a0)	; $01C3D0
	bra.w	loc_01C5C4	; $01C3D6
word_01C3DA:
	dc.b $00,$20,$00,$40,$00,$80,$01,$00	; $01C3DA data
loc_01C3E2:
	andi.w	#$3,d0	; $01C3E2
	move.b	d0,$22(a0)	; $01C3E6
	add.w	d0,d0	; $01C3EA
	move.w	word_01C3DA(pc,d0.w),$32(a0)	; $01C3EC
	move.w	$10(a0),d1	; $01C3F2
	lea	(PLAYER_1).w,a1	; $01C3F6
	cmp.w	$10(a1),d1	; $01C3FA
	bcc.s	loc_01C406	; $01C3FE
	move.b	#$1,$34(a0)	; $01C400
loc_01C406:
	lea	(PLAYER_2).w,a1	; $01C406
	cmp.w	$10(a1),d1	; $01C40A
	bcc.s	loc_01C416	; $01C40E
	move.b	#$1,$35(a0)	; $01C410
loc_01C416:
	move.l	#loc_01C430,(a0)	; $01C416
	tst.w	($FFFFFFD8).w	; $01C41C
	beq.s	loc_01C430	; $01C420
	move.l	#loc_01C45A,(a0)	; $01C422
	move.w	#$63D2,$A(a0)	; $01C428
	bra.s	loc_01C45A	; $01C42E
loc_01C430:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01C430
	bne.w	loc_01C44C	; $01C434
	move.w	$10(a0),d1	; $01C438
	lea	$34(a0),a2	; $01C43C
	lea	(PLAYER_1).w,a1	; $01C440
	bsr.s	sub_01C482	; $01C444
	lea	(PLAYER_2).w,a1	; $01C446
	bsr.s	sub_01C482	; $01C44A
loc_01C44C:
	tst.w	($FFFFFFFA).w	; $01C44C
	beq.w	Delete_Sprite_If_Not_In_Range_01AFC4	; $01C450
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $01C454
loc_01C45A:
	move.w	$10(a0),d1	; $01C45A
	lea	$34(a0),a2	; $01C45E
	lea	(PLAYER_1).w,a1	; $01C462
	bsr.s	sub_01C482	; $01C466
	lea	(PLAYER_2).w,a1	; $01C468
	bsr.s	sub_01C482	; $01C46C
	lea	(BREATHING_BUBBLES).w,a1	; $01C46E
	tst.w	($FFFFFFFA).w	; $01C472
	beq.w	sub_01C482	; $01C476
	bsr.s	sub_01C482	; $01C47A
	jmp	(Draw_Sprite_01A5CE).l	; $01C47C
sub_01C482:
	tst.b	(a2)+	; $01C482
	bne.w	loc_01C514	; $01C484
	cmp.w	$10(a1),d1	; $01C488
	bhi.w	locret_01C598	; $01C48C
	move.b	#$1,-$1(a2)	; $01C490
	move.w	$14(a0),d2	; $01C496
	move.w	d2,d3	; $01C49A
	move.w	$32(a0),d4	; $01C49C
	sub.w	d4,d2	; $01C4A0
	add.w	d4,d3	; $01C4A2
	move.w	$14(a1),d4	; $01C4A4
	cmp.w	d2,d4	; $01C4A8
	blt.w	locret_01C598	; $01C4AA
	cmp.w	d3,d4	; $01C4AE
	bge.w	locret_01C598	; $01C4B0
	move.b	$2C(a0),d0	; $01C4B4
	bpl.s	loc_01C4C4	; $01C4B8
	btst	#$1,$2A(a1)	; $01C4BA
	bne.w	locret_01C598	; $01C4C0
loc_01C4C4:
	move.w	$10(a1),d2	; $01C4C4
	sub.w	d1,d2	; $01C4C8
	bcc.s	loc_01C4CE	; $01C4CA
	neg.w	d2	; $01C4CC
loc_01C4CE:
	cmpi.w	#$40,d2	; $01C4CE
	bcc.w	locret_01C598	; $01C4D2
	btst	#$0,$4(a0)	; $01C4D6
	bne.s	loc_01C4FC	; $01C4DC
	move.b	#$C,$46(a1)	; $01C4DE
	move.b	#$D,$47(a1)	; $01C4E4
	btst	#$3,d0	; $01C4EA
	beq.s	loc_01C4FC	; $01C4EE
	move.b	#$E,$46(a1)	; $01C4F0
	move.b	#$F,$47(a1)	; $01C4F6
loc_01C4FC:
	andi.w	#$7FFF,$A(a1)	; $01C4FC
	btst	#$5,d0	; $01C502
	beq.w	locret_01C598	; $01C506
	ori.w	#$8000,$A(a1)	; $01C50A
	bra.w	locret_01C598	; $01C510
loc_01C514:
	cmp.w	$10(a1),d1	; $01C514
	bls.w	locret_01C598	; $01C518
	move.b	#$0,-$1(a2)	; $01C51C
	move.w	$14(a0),d2	; $01C522
	move.w	d2,d3	; $01C526
	move.w	$32(a0),d4	; $01C528
	sub.w	d4,d2	; $01C52C
	add.w	d4,d3	; $01C52E
	move.w	$14(a1),d4	; $01C530
	cmp.w	d2,d4	; $01C534
	blt.w	locret_01C598	; $01C536
	cmp.w	d3,d4	; $01C53A
	bge.w	locret_01C598	; $01C53C
	move.b	$2C(a0),d0	; $01C540
	bpl.s	loc_01C550	; $01C544
	btst	#$1,$2A(a1)	; $01C546
	bne.w	locret_01C598	; $01C54C
loc_01C550:
	move.w	$10(a1),d2	; $01C550
	sub.w	d1,d2	; $01C554
	bcc.s	loc_01C55A	; $01C556
	neg.w	d2	; $01C558
loc_01C55A:
	cmpi.w	#$40,d2	; $01C55A
	bcc.s	locret_01C598	; $01C55E
	btst	#$0,$4(a0)	; $01C560
	bne.s	loc_01C586	; $01C566
	move.b	#$C,$46(a1)	; $01C568
	move.b	#$D,$47(a1)	; $01C56E
	btst	#$4,d0	; $01C574
	beq.s	loc_01C586	; $01C578
	move.b	#$E,$46(a1)	; $01C57A
	move.b	#$F,$47(a1)	; $01C580
loc_01C586:
	andi.w	#$7FFF,$A(a1)	; $01C586
	btst	#$6,d0	; $01C58C
	beq.s	locret_01C598	; $01C590
	ori.w	#$8000,$A(a1)	; $01C592
locret_01C598:
	rts	; $01C598
loc_01C59A:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01C59A
	bne.w	loc_01C5B6	; $01C59E
	move.w	$14(a0),d1	; $01C5A2
	lea	$34(a0),a2	; $01C5A6
	lea	(PLAYER_1).w,a1	; $01C5AA
	bsr.s	sub_01C5EC	; $01C5AE
	lea	(PLAYER_2).w,a1	; $01C5B0
	bsr.s	sub_01C5EC	; $01C5B4
loc_01C5B6:
	tst.w	($FFFFFFFA).w	; $01C5B6
	beq.w	Delete_Sprite_If_Not_In_Range_01AFC4	; $01C5BA
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $01C5BE
loc_01C5C4:
	move.w	$14(a0),d1	; $01C5C4
	lea	$34(a0),a2	; $01C5C8
	lea	(PLAYER_1).w,a1	; $01C5CC
	bsr.s	sub_01C5EC	; $01C5D0
	lea	(PLAYER_2).w,a1	; $01C5D2
	bsr.s	sub_01C5EC	; $01C5D6
	lea	(BREATHING_BUBBLES).w,a1	; $01C5D8
	tst.w	($FFFFFFFA).w	; $01C5DC
	beq.w	sub_01C5EC	; $01C5E0
	bsr.s	sub_01C5EC	; $01C5E4
	jmp	(Draw_Sprite_01A5CE).l	; $01C5E6
sub_01C5EC:
	tst.b	(a2)+	; $01C5EC
	bne.w	loc_01C67E	; $01C5EE
	cmp.w	$14(a1),d1	; $01C5F2
	bhi.w	locret_01C702	; $01C5F6
	move.b	#$1,-$1(a2)	; $01C5FA
	move.w	$10(a0),d2	; $01C600
	move.w	d2,d3	; $01C604
	move.w	$32(a0),d4	; $01C606
	sub.w	d4,d2	; $01C60A
	add.w	d4,d3	; $01C60C
	move.w	$10(a1),d4	; $01C60E
	cmp.w	d2,d4	; $01C612
	blt.w	locret_01C702	; $01C614
	cmp.w	d3,d4	; $01C618
	bge.w	locret_01C702	; $01C61A
	move.b	$2C(a0),d0	; $01C61E
	bpl.s	loc_01C62E	; $01C622
	btst	#$1,$2A(a1)	; $01C624
	bne.w	locret_01C702	; $01C62A
loc_01C62E:
	move.w	$14(a1),d2	; $01C62E
	sub.w	d1,d2	; $01C632
	bcc.s	loc_01C638	; $01C634
	neg.w	d2	; $01C636
loc_01C638:
	cmpi.w	#$40,d2	; $01C638
	bcc.w	locret_01C702	; $01C63C
	btst	#$0,$4(a0)	; $01C640
	bne.s	loc_01C666	; $01C646
	move.b	#$C,$46(a1)	; $01C648
	move.b	#$D,$47(a1)	; $01C64E
	btst	#$3,d0	; $01C654
	beq.s	loc_01C666	; $01C658
	move.b	#$E,$46(a1)	; $01C65A
	move.b	#$F,$47(a1)	; $01C660
loc_01C666:
	andi.w	#$7FFF,$A(a1)	; $01C666
	btst	#$5,d0	; $01C66C
	beq.w	locret_01C702	; $01C670
	ori.w	#$8000,$A(a1)	; $01C674
	bra.w	locret_01C702	; $01C67A
loc_01C67E:
	cmp.w	$14(a1),d1	; $01C67E
	bls.w	locret_01C702	; $01C682
	move.b	#$0,-$1(a2)	; $01C686
	move.w	$10(a0),d2	; $01C68C
	move.w	d2,d3	; $01C690
	move.w	$32(a0),d4	; $01C692
	sub.w	d4,d2	; $01C696
	add.w	d4,d3	; $01C698
	move.w	$10(a1),d4	; $01C69A
	cmp.w	d2,d4	; $01C69E
	blt.w	locret_01C702	; $01C6A0
	cmp.w	d3,d4	; $01C6A4
	bge.w	locret_01C702	; $01C6A6
	move.b	$2C(a0),d0	; $01C6AA
	bpl.s	loc_01C6BA	; $01C6AE
	btst	#$1,$2A(a1)	; $01C6B0
	bne.w	locret_01C702	; $01C6B6
loc_01C6BA:
	move.w	$14(a1),d2	; $01C6BA
	sub.w	d1,d2	; $01C6BE
	bcc.s	loc_01C6C4	; $01C6C0
	neg.w	d2	; $01C6C2
loc_01C6C4:
	cmpi.w	#$40,d2	; $01C6C4
	bcc.s	locret_01C702	; $01C6C8
	btst	#$0,$4(a0)	; $01C6CA
	bne.s	loc_01C6F0	; $01C6D0
	move.b	#$C,$46(a1)	; $01C6D2
	move.b	#$D,$47(a1)	; $01C6D8
	btst	#$4,d0	; $01C6DE
	beq.s	loc_01C6F0	; $01C6E2
	move.b	#$E,$46(a1)	; $01C6E4
	move.b	#$F,$47(a1)	; $01C6EA
loc_01C6F0:
	andi.w	#$7FFF,$A(a1)	; $01C6F0
	btst	#$6,d0	; $01C6F6
	beq.s	locret_01C702	; $01C6FA
	ori.w	#$8000,$A(a1)	; $01C6FC
locret_01C702:
	rts	; $01C702
Map_PathSwap:
	dc.b $00,$10,$00,$2A,$00,$44,$00,$44,$00,$5E,$00,$78,$00,$92,$00,$92	; $01C704 data
word_01C714:
	dc.b $00,$04,$E0,$05,$00,$00,$FF,$F8,$F0,$05,$00,$00,$FF,$F8,$00,$05	; $01C714 data
	dc.b $00,$00,$FF,$F8,$10,$05,$00,$00,$FF,$F8	; $01C724 data
word_01C72E:
	dc.b $00,$04,$C0,$05,$00,$00,$FF,$F8,$E0,$05,$00,$00,$FF,$F8,$00,$05	; $01C72E data
	dc.b $00,$00,$FF,$F8,$30,$05,$00,$00,$FF,$F8	; $01C73E data
word_01C748:
	dc.b $00,$04,$80,$05,$00,$00,$FF,$F8,$E0,$05,$00,$00,$FF,$F8,$00,$05	; $01C748 data
	dc.b $00,$00,$FF,$F8,$70,$05,$00,$00,$FF,$F8	; $01C758 data
word_01C762:
	dc.b $00,$04,$F8,$05,$00,$00,$FF,$E0,$F8,$05,$00,$00,$FF,$F0,$F8,$05	; $01C762 data
	dc.b $00,$00,$00,$00,$F8,$05,$00,$00,$00,$10	; $01C772 data
word_01C77C:
	dc.b $00,$04,$F8,$05,$00,$00,$FF,$C0,$F8,$05,$00,$00,$FF,$E0,$F8,$05	; $01C77C data
	dc.b $00,$00,$00,$00,$F8,$05,$00,$00,$00,$30	; $01C78C data
word_01C796:
	dc.b $00,$04,$F8,$05,$00,$00,$FF,$80,$F8,$05,$00,$00,$FF,$E0,$F8,$05	; $01C796 data
	dc.b $00,$00,$00,$00,$F8,$05,$00,$00,$00,$70	; $01C7A6 data
Obj_Monitor:
	moveq	#$0,d0	; $01C7B0
	move.b	$5(a0),d0	; $01C7B2
	move.w	Monitor_Index(pc,d0.w),d1	; $01C7B6
	jmp	Monitor_Index(pc,d1.w)	; $01C7BA
Monitor_Index:
	dc.w Obj_MonitorInit-Monitor_Index	; $01C7BE
	dc.w Obj_MonitorMain-Monitor_Index	; $01C7C0
	dc.w Obj_MonitorBreak-Monitor_Index	; $01C7C2
	dc.w Obj_MonitorAnimate-Monitor_Index	; $01C7C4
	dc.w loc_01C896-Monitor_Index	; $01C7C6
Obj_MonitorInit:
	addq.b	#2,$5(a0)	; $01C7C8
	move.b	#$F,$1E(a0)	; $01C7CC
	move.b	#$F,$1F(a0)	; $01C7D2
	move.l	#$1CCEA,$C(a0)	; $01C7D8
	move.w	#$4C4,$A(a0)	; $01C7E0
	move.b	#$4,$4(a0)	; $01C7E6
	move.w	#$180,$8(a0)	; $01C7EC
	move.b	#$E,$7(a0)	; $01C7F2
	move.b	#$10,$6(a0)	; $01C7F8
	move.w	$48(a0),d0	; $01C7FE
	beq.s	loc_01C81A	; $01C802
	movea.w	d0,a2	; $01C804
	btst	#$0,(a2)	; $01C806
	beq.s	loc_01C81A	; $01C80A
	move.b	#$8,$5(a0)	; $01C80C
	move.b	#$B,$22(a0)	; $01C812
	rts	; $01C818
loc_01C81A:
	move.b	#$46,$28(a0)	; $01C81A
	move.b	$2C(a0),$20(a0)	; $01C820
	tst.w	($FFFFFFD8).w	; $01C826
	beq.s	Obj_MonitorMain	; $01C82A
	move.b	#$9,$20(a0)	; $01C82C
Obj_MonitorMain:
	move.b	$3C(a0),d0	; $01C832
	beq.s	loc_01C85A	; $01C836
	bsr.w	MoveSprite_01A584	; $01C838
	tst.w	$1A(a0)	; $01C83C
	bmi.s	loc_01C85A	; $01C840
	jsr	(ObjCheckFloorDist).l	; $01C842
	tst.w	d1	; $01C848
	bpl.w	loc_01C85A	; $01C84A
	add.w	d1,$14(a0)	; $01C84E
	clr.w	$1A(a0)	; $01C852
	clr.b	$3C(a0)	; $01C856
loc_01C85A:
	move.w	#$19,d1	; $01C85A
	move.w	#$10,d2	; $01C85E
	move.w	d2,d3	; $01C862
	addq.w	#1,d3	; $01C864
	move.w	$10(a0),d4	; $01C866
	lea	(PLAYER_1).w,a1	; $01C86A
	moveq	#$3,d6	; $01C86E
	movem.l	d1/d2/d3/d4,-(a7)	; $01C870
	bsr.w	SolidObject_Monitor_Sonic	; $01C874
	movem.l	(a7)+,d1/d2/d3/d4	; $01C878
	lea	(PLAYER_2).w,a1	; $01C87C
	moveq	#$4,d6	; $01C880
	bsr.w	SolidObject_Monitor_Tails	; $01C882
	jsr	(Add_SpriteToCollisionResponseList).l	; $01C886
Obj_MonitorAnimate:
	lea	(Ani_Monitor).l,a1	; $01C88C
	bsr.w	Animate_Sprite_01A5E4	; $01C892
loc_01C896:
	bra.w	Sprite_OnScreen_Test_01AF78	; $01C896
SolidObject_Monitor_Sonic:
	btst	d6,$2A(a0)	; $01C89A
	bne.s	Monitor_ChkOverEdge	; $01C89E
	cmpi.b	#$2,$20(a1)	; $01C8A0
	bne.w	SolidObject_cont	; $01C8A6
	rts	; $01C8AA
SolidObject_Monitor_Tails:
	btst	d6,$2A(a0)	; $01C8AC
	bne.s	Monitor_ChkOverEdge	; $01C8B0
	tst.w	($FFFFFFD8).w	; $01C8B2
	beq.w	SolidObject_cont	; $01C8B6
	cmpi.b	#$2,$20(a1)	; $01C8BA
	bne.w	SolidObject_cont	; $01C8C0
	rts	; $01C8C4
Monitor_ChkOverEdge:
	move.w	d1,d2	; $01C8C6
	add.w	d2,d2	; $01C8C8
	btst	#$1,$2A(a1)	; $01C8CA
	bne.s	loc_01C8E2	; $01C8D0
	move.w	$10(a1),d0	; $01C8D2
	sub.w	$10(a0),d0	; $01C8D6
	add.w	d1,d0	; $01C8DA
	bmi.s	loc_01C8E2	; $01C8DC
	cmp.w	d2,d0	; $01C8DE
	bcs.s	Monitor_CharStandOn	; $01C8E0
loc_01C8E2:
	bclr	#$3,$2A(a1)	; $01C8E2
	bset	#$1,$2A(a1)	; $01C8E8
	bclr	d6,$2A(a0)	; $01C8EE
	moveq	#$0,d4	; $01C8F2
	rts	; $01C8F4
Monitor_CharStandOn:
	move.w	d4,d2	; $01C8F6
	bsr.w	MvSonicOnPtfm	; $01C8F8
	moveq	#$0,d4	; $01C8FC
	rts	; $01C8FE
Obj_MonitorBreak:
	move.b	$2A(a0),d0	; $01C900
	andi.b	#$78,d0	; $01C904
	beq.s	loc_01C930	; $01C908
	move.b	d0,d1	; $01C90A
	andi.b	#$28,d1	; $01C90C
	beq.s	loc_01C91E	; $01C910
	andi.b	#$D7,($FFFFB02A).w	; $01C912
	ori.b	#$2,($FFFFB02A).w	; $01C918
loc_01C91E:
	andi.b	#$50,d0	; $01C91E
	beq.s	loc_01C930	; $01C922
	andi.b	#$D7,($FFFFB074).w	; $01C924
	ori.b	#$2,($FFFFB074).w	; $01C92A
loc_01C930:
	clr.b	$2A(a0)	; $01C930
	addq.b	#2,$5(a0)	; $01C934
	move.b	#$0,$28(a0)	; $01C938
	bsr.w	Create_New_Sprite_01B450	; $01C93E
	bne.s	loc_01C962	; $01C942
	move.l	#Obj_MonitorContents,(a1)	; $01C944
	move.w	$10(a0),$10(a1)	; $01C94A
	move.w	$14(a0),$14(a1)	; $01C950
	move.b	$20(a0),$20(a1)	; $01C956
	move.w	$42(a0),$42(a1)	; $01C95C
loc_01C962:
	bsr.w	Create_New_Sprite_01B450	; $01C962
	bne.s	loc_01C97E	; $01C966
	move.l	#Obj_Explosion,(a1)	; $01C968
	addq.b	#2,$5(a1)	; $01C96E
	move.w	$10(a0),$10(a1)	; $01C972
	move.w	$14(a0),$14(a1)	; $01C978
loc_01C97E:
	move.w	$48(a0),d0	; $01C97E
	beq.s	loc_01C98A	; $01C982
	movea.w	d0,a2	; $01C984
	bset	#$0,(a2)	; $01C986
loc_01C98A:
	move.b	#$A,$20(a0)	; $01C98A
	bra.w	Draw_Sprite_01A5CE	; $01C990
Obj_MonitorContents:
	moveq	#$0,d0	; $01C994
	move.b	$5(a0),d0	; $01C996
	move.w	off_01C9A2(pc,d0.w),d1	; $01C99A
	jmp	off_01C9A2(pc,d1.w)	; $01C99E
off_01C9A2:
	dc.w loc_01C9A8-off_01C9A2	; $01C9A2
	dc.w loc_01C9E8-off_01C9A2	; $01C9A4
	dc.w loc_01CC76-off_01C9A2	; $01C9A6
loc_01C9A8:
	addq.b	#2,$5(a0)	; $01C9A8
	move.w	#$84C4,$A(a0)	; $01C9AC
	move.b	#$24,$4(a0)	; $01C9B2
	move.w	#$180,$8(a0)	; $01C9B8
	move.b	#$8,$7(a0)	; $01C9BE
	move.w	#$FD00,$1A(a0)	; $01C9C4
	moveq	#$0,d0	; $01C9CA
	move.b	$20(a0),d0	; $01C9CC
	addq.b	#1,d0	; $01C9D0
	move.b	d0,$22(a0)	; $01C9D2
	movea.l	#$1CCEA,a1	; $01C9D6
	add.b	d0,d0	; $01C9DC
	adda.w	$0(a1,d0.w),a1	; $01C9DE
	addq.w	#2,a1	; $01C9E2
	move.l	a1,$C(a0)	; $01C9E4
loc_01C9E8:
	bsr.s	sub_01C9EE	; $01C9E8
	bra.w	Draw_Sprite_01A5CE	; $01C9EA
sub_01C9EE:
	tst.w	$1A(a0)	; $01C9EE
	bpl.w	loc_01CA02	; $01C9F2
	bsr.w	MoveSprite2_01A5A4	; $01C9F6
	addi.w	#$18,$1A(a0)	; $01C9FA
	rts	; $01CA00
loc_01CA02:
	addq.b	#2,$5(a0)	; $01CA02
	move.w	#$1D,$24(a0)	; $01CA06
	movea.w	$42(a0),a1	; $01CA0C
	lea	(MONITORS_BROKEN).w,a2	; $01CA10
	cmpa.w	#$B000,a1	; $01CA14
	beq.s	loc_01CA1E	; $01CA18
	lea	(MONITORS_BROKEN_P2).w,a2	; $01CA1A
loc_01CA1E:
	moveq	#$0,d0	; $01CA1E
	move.b	$20(a0),d0	; $01CA20
	add.w	d0,d0	; $01CA24
	move.w	off_01CA2E(pc,d0.w),d0	; $01CA26
	jmp	off_01CA2E(pc,d0.w)	; $01CA2A
off_01CA2E:
	dc.w Monitor_Give_Eggman-off_01CA2E	; $01CA2E
	dc.w Monitor_Give_1up-off_01CA2E	; $01CA30
	dc.w Monitor_Give_Eggman-off_01CA2E	; $01CA32
	dc.w Monitor_Give_Rings-off_01CA2E	; $01CA34
	dc.w Monitor_Give_SpeedShoes-off_01CA2E	; $01CA36
	dc.w Monitor_Give_FireShield-off_01CA2E	; $01CA38
	dc.w Monitor_Give_LightningShield-off_01CA2E	; $01CA3A
	dc.w Monitor_Give_BubbleShield-off_01CA2E	; $01CA3C
	dc.w Monitor_Give_Invincibility-off_01CA2E	; $01CA3E
	dc.w Monitor_Give_SuperSonic-off_01CA2E	; $01CA40
Monitor_Give_Eggman:
	addq.w	#1,(a2)	; $01CA42
	bra.w	sub_023C7E	; $01CA44
Monitor_Give_1up:
	addq.w	#1,(MONITORS_BROKEN).w	; $01CA48
	addq.b	#1,(LIFE_COUNT).w	; $01CA4C
	addq.b	#1,(UPDATE_HUD_LIFE_COUNT).w	; $01CA50
	moveq	#$2A,d0	; $01CA54
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CA56
Monitor_Give_Rings:
	addq.w	#1,(a2)	; $01CA5C
	lea	(RING_COUNT).w,a2	; $01CA5E
	lea	(UPDATE_HUD_RING_COUNT).w,a3	; $01CA62
	lea	(EXTRA_LIFE_FLAGS).w,a4	; $01CA66
	lea	(TOTAL_RING_COUNT).w,a5	; $01CA6A
	addi.w	#$A,(a5)	; $01CA6E
	cmpi.w	#$3E7,(a5)	; $01CA72
	bcs.s	loc_01CA7C	; $01CA76
	move.w	#$3E7,(a5)	; $01CA78
loc_01CA7C:
	addi.w	#$A,(a2)	; $01CA7C
	cmpi.w	#$3E7,(a2)	; $01CA80
	bcs.s	loc_01CA8A	; $01CA84
	move.w	#$3E7,(a2)	; $01CA86
loc_01CA8A:
	ori.b	#$1,(a3)	; $01CA8A
	cmpi.w	#$64,(a2)	; $01CA8E
	bcs.s	loc_01CAA6	; $01CA92
	bset	#$1,(a4)	; $01CA94
	beq.s	loc_01CAAE	; $01CA98
	cmpi.w	#$C8,(a2)	; $01CA9A
	bcs.s	loc_01CAA6	; $01CA9E
	bset	#$2,(a4)	; $01CAA0
	beq.s	loc_01CAAE	; $01CAA4
loc_01CAA6:
	moveq	#$33,d0	; $01CAA6
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CAA8
loc_01CAAE:
	cmpa.w	#$B000,a1	; $01CAAE
	beq.w	Monitor_Give_1up	; $01CAB2
	bra.w	Monitor_Give_Eggman	; $01CAB6
Monitor_Give_SpeedShoes:
	addq.w	#1,(a2)	; $01CABA
	bset	#$2,$2B(a1)	; $01CABC
	move.b	#$96,$36(a1)	; $01CAC2
	cmpa.w	#$B000,a1	; $01CAC8
	bne.s	loc_01CAEA	; $01CACC
	cmpi.w	#$2,(PLAYER_MODE).w	; $01CACE
	beq.s	loc_01CAEA	; $01CAD4
	move.w	#$C00,(MAX_SPEED).w	; $01CAD6
	move.w	#$18,(ACCELERATION).w	; $01CADC
	move.w	#$80,(DECELERATION).w	; $01CAE2
	bra.s	loc_01CAFC	; $01CAE8
loc_01CAEA:
	move.w	#$C00,(MAX_SPEED_P2).w	; $01CAEA
	move.w	#$18,(ACCELERATION_P2).w	; $01CAF0
	move.w	#$80,(DECELERATION_P2).w	; $01CAF6
loc_01CAFC:
	moveq	#$8,d0	; $01CAFC
	jmp	(loc_00164C).l	; $01CAFE
Monitor_Give_FireShield:
	addq.w	#1,(a2)	; $01CB04
	andi.b	#$8E,$2B(a1)	; $01CB06
	bset	#$0,$2B(a1)	; $01CB0C
	bset	#$4,$2B(a1)	; $01CB12
	moveq	#$3E,d0	; $01CB18
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CB1A
	tst.b	$43(a0)	; $01CB20
	bne.s	loc_01CB34	; $01CB24
	move.l	#$194E4,(SHIELD).w	; $01CB26
	move.w	a1,($FFFFCD2A).w	; $01CB2E
	rts	; $01CB32
loc_01CB34:
	move.l	#$194E4,(SHIELD_P2).w	; $01CB34
	move.w	a1,($FFFFCD74).w	; $01CB3C
	rts	; $01CB40
Monitor_Give_LightningShield:
	addq.w	#1,(a2)	; $01CB42
	andi.b	#$8E,$2B(a1)	; $01CB44
	bset	#$0,$2B(a1)	; $01CB4A
	bset	#$5,$2B(a1)	; $01CB50
	moveq	#$41,d0	; $01CB56
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CB58
	tst.b	$43(a0)	; $01CB5E
	bne.s	loc_01CB72	; $01CB62
	move.l	#$195F2,(SHIELD).w	; $01CB64
	move.w	a1,($FFFFCD2A).w	; $01CB6C
	rts	; $01CB70
loc_01CB72:
	move.l	#$195F2,(SHIELD_P2).w	; $01CB72
	move.w	a1,($FFFFCD74).w	; $01CB7A
	rts	; $01CB7E
Monitor_Give_BubbleShield:
	addq.w	#1,(a2)	; $01CB80
	andi.b	#$8E,$2B(a1)	; $01CB82
	bset	#$0,$2B(a1)	; $01CB88
	bset	#$6,$2B(a1)	; $01CB8E
	moveq	#$3F,d0	; $01CB94
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CB96
	tst.b	$43(a0)	; $01CB9C
	bne.s	loc_01CBB0	; $01CBA0
	move.l	#$197E2,(SHIELD).w	; $01CBA2
	move.w	a1,($FFFFCD2A).w	; $01CBAA
	rts	; $01CBAE
loc_01CBB0:
	move.l	#$197E2,(SHIELD_P2).w	; $01CBB0
	move.w	a1,($FFFFCD74).w	; $01CBB8
	rts	; $01CBBC
Monitor_Give_Invincibility:
	addq.w	#1,(a2)	; $01CBBE
	tst.b	(SUPER_SONIC_KNUX_FLAG).w	; $01CBC0
	bne.s	locret_01CC08	; $01CBC4
	bset	#$1,$2B(a1)	; $01CBC6
	move.b	#$96,$35(a1)	; $01CBCC
	tst.b	(BOSS_FLAG).w	; $01CBD2
	bne.s	loc_01CBE8	; $01CBD6
	cmpi.b	#$C,$2C(a1)	; $01CBD8
	bls.s	loc_01CBE8	; $01CBDE
	moveq	#$2C,d0	; $01CBE0
	jsr	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CBE2
loc_01CBE8:
	tst.b	$43(a0)	; $01CBE8
	bne.s	loc_01CBFC	; $01CBEC
	move.l	#$1890A,(INVINCIBILITY_STARS).w	; $01CBEE
	move.w	a1,($FFFFCDBE).w	; $01CBF6
	rts	; $01CBFA
loc_01CBFC:
	move.l	#$1890A,(INVINCIBILITY_STARS_P2).w	; $01CBFC
	move.w	a1,($FFFFCEE6).w	; $01CC04
locret_01CC08:
	rts	; $01CC08
Monitor_Give_SuperSonic:
	addq.w	#1,(a2)	; $01CC0A
	addi.w	#$32,(RING_COUNT).w	; $01CC0C
	move.b	#$1,(SUPER_PALETTE_STATUS).w	; $01CC12
	move.b	#$F,(PALETTE_TIMER).w	; $01CC18
	move.b	#$1,(SUPER_SONIC_KNUX_FLAG).w	; $01CC1E
	move.w	#$3C,(SUPER_FRAME_COUNT).w	; $01CC24
	move.l	#$341194,($FFFFB00C).w	; $01CC2A
	move.b	#$81,($FFFFB02E).w	; $01CC32
	move.b	#$1F,($FFFFB020).w	; $01CC38
	move.l	#$1922C,(TAILS_TAILS_2P).w	; $01CC3E
	move.w	#$A00,(MAX_SPEED).w	; $01CC46
	move.w	#$30,(ACCELERATION).w	; $01CC4C
	move.w	#$100,(DECELERATION).w	; $01CC52
	move.b	#$0,($FFFFB035).w	; $01CC58
	bset	#$1,$2B(a1)	; $01CC5E
	moveq	#$46,d0	; $01CC64
	jsr	(loc_00160A).l	; $01CC66
	moveq	#$2C,d0	; $01CC6C
	jmp	(Unresolved_0015E2).l ; unresolved original control target $0015E2	; $01CC6E
	rts	; $01CC74
loc_01CC76:
	subq.w	#1,$24(a0)	; $01CC76
	bmi.w	Delete_Current_Sprite_01A5BE	; $01CC7A
	bra.w	Draw_Sprite_01A5CE	; $01CC7E
Ani_Monitor:
	dc.b $00,$16,$00,$1A,$00,$22,$00,$2A,$00,$32,$00,$3A,$00,$42,$00,$4A	; $01CC82 data
	dc.b $00,$52,$00,$5A,$00,$62	; $01CC92 data
byte_01CC98:
	dc.b $01,$00,$01,$FF	; $01CC98 data
byte_01CC9C:
	dc.b $01,$00,$02,$02,$01,$02,$02,$FF	; $01CC9C data
byte_01CCA4:
	dc.b $01,$00,$03,$03,$01,$03,$03,$FF	; $01CCA4 data
byte_01CCAC:
	dc.b $01,$00,$04,$04,$01,$04,$04,$FF	; $01CCAC data
byte_01CCB4:
	dc.b $01,$00,$05,$05,$01,$05,$05,$FF	; $01CCB4 data
byte_01CCBC:
	dc.b $01,$00,$06,$06,$01,$06,$06,$FF	; $01CCBC data
byte_01CCC4:
	dc.b $01,$00,$07,$07,$01,$07,$07,$FF	; $01CCC4 data
byte_01CCCC:
	dc.b $01,$00,$08,$08,$01,$08,$08,$FF	; $01CCCC data
byte_01CCD4:
	dc.b $01,$00,$09,$09,$01,$09,$09,$FF	; $01CCD4 data
byte_01CCDC:
	dc.b $01,$00,$0A,$0A,$01,$0A,$0A,$FF	; $01CCDC data
byte_01CCE4:
	dc.b $02,$00,$01,$0B,$FE,$01	; $01CCE4 data
Map_Monitor:
	dc.b $00,$18,$00,$20,$00,$2E,$00,$3C,$00,$4A,$00,$58,$00,$66,$00,$74	; $01CCEA data
	dc.b $00,$82,$00,$90,$00,$9E,$00,$AC	; $01CCFA data
word_01CD02:
	dc.b $00,$01,$F0,$0F,$00,$00,$FF,$F0	; $01CD02 data
word_01CD0A:
	dc.b $00,$02,$F3,$05,$00,$18,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD0A data
word_01CD18:
	dc.b $00,$02,$F3,$05,$03,$10,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD18 data
word_01CD26:
	dc.b $00,$02,$F3,$05,$00,$1C,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD26 data
word_01CD34:
	dc.b $00,$02,$F3,$05,$20,$20,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD34 data
word_01CD42:
	dc.b $00,$02,$F3,$05,$00,$24,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD42 data
word_01CD50:
	dc.b $00,$02,$F3,$05,$00,$30,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD50 data
word_01CD5E:
	dc.b $00,$02,$F3,$05,$00,$2C,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD5E data
word_01CD6C:
	dc.b $00,$02,$F3,$05,$00,$34,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD6C data
word_01CD7A:
	dc.b $00,$02,$F3,$05,$00,$28,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD7A data
word_01CD88:
	dc.b $00,$02,$F3,$05,$00,$38,$FF,$F8,$F0,$0F,$00,$00,$FF,$F0	; $01CD88 data
word_01CD96:
	dc.b $00,$01,$FF,$0D,$00,$10,$FF,$F0	; $01CD96 data
SolidObjectFull:
	lea	(PLAYER_1).w,a1	; $01CD9E
	moveq	#$3,d6	; $01CDA2
	movem.l	d1/d2/d3/d4,-(a7)	; $01CDA4
	bsr.s	sub_01CDBC	; $01CDA8
	movem.l	(a7)+,d1/d2/d3/d4	; $01CDAA
	lea	(PLAYER_2).w,a1	; $01CDAE
	tst.b	$4(a1)	; $01CDB2
	bpl.w	locret_01CDFC	; $01CDB6
	addq.b	#1,d6	; $01CDBA
sub_01CDBC:
	btst	d6,$2A(a0)	; $01CDBC
	beq.w	loc_01D0D0	; $01CDC0
	move.w	d1,d2	; $01CDC4
	add.w	d2,d2	; $01CDC6
	btst	#$1,$2A(a1)	; $01CDC8
	bne.s	loc_01CDE0	; $01CDCE
	move.w	$10(a1),d0	; $01CDD0
	sub.w	$10(a0),d0	; $01CDD4
	add.w	d1,d0	; $01CDD8
	bmi.s	loc_01CDE0	; $01CDDA
	cmp.w	d2,d0	; $01CDDC
	bcs.s	loc_01CDF4	; $01CDDE
loc_01CDE0:
	bclr	#$3,$2A(a1)	; $01CDE0
	bset	#$1,$2A(a1)	; $01CDE6
	bclr	d6,$2A(a0)	; $01CDEC
	moveq	#$0,d4	; $01CDF0
	rts	; $01CDF2
loc_01CDF4:
	move.w	d4,d2	; $01CDF4
	bsr.w	MvSonicOnPtfm	; $01CDF6
	moveq	#$0,d4	; $01CDFA
locret_01CDFC:
	rts	; $01CDFC
SolidObjectFull2:
	lea	(PLAYER_1).w,a1	; $01CDFE
	moveq	#$3,d6	; $01CE02
	movem.l	d1/d2/d3/d4,-(a7)	; $01CE04
	bsr.s	SolidObjectFull2_1P	; $01CE08
	movem.l	(a7)+,d1/d2/d3/d4	; $01CE0A
	lea	(PLAYER_2).w,a1	; $01CE0E
	addq.b	#1,d6	; $01CE12
SolidObjectFull2_1P:
	btst	d6,$2A(a0)	; $01CE14
	beq.w	SolidObject_cont	; $01CE18
	move.w	d1,d2	; $01CE1C
	add.w	d2,d2	; $01CE1E
	btst	#$1,$2A(a1)	; $01CE20
	bne.s	loc_01CE38	; $01CE26
	move.w	$10(a1),d0	; $01CE28
	sub.w	$10(a0),d0	; $01CE2C
	add.w	d1,d0	; $01CE30
	bmi.s	loc_01CE38	; $01CE32
	cmp.w	d2,d0	; $01CE34
	bcs.s	loc_01CE4C	; $01CE36
loc_01CE38:
	bclr	#$3,$2A(a1)	; $01CE38
	bset	#$1,$2A(a1)	; $01CE3E
	bclr	d6,$2A(a0)	; $01CE44
	moveq	#$0,d4	; $01CE48
	rts	; $01CE4A
loc_01CE4C:
	move.w	d4,d2	; $01CE4C
	bsr.w	MvSonicOnPtfm	; $01CE4E
	moveq	#$0,d4	; $01CE52
	rts	; $01CE54
sub_01CE56:
	lea	(PLAYER_1).w,a1	; $01CE56
	moveq	#$3,d6	; $01CE5A
	movem.l	d1/d2/d3/d4,-(a7)	; $01CE5C
	bsr.s	sub_01CE6C	; $01CE60
	movem.l	(a7)+,d1/d2/d3/d4	; $01CE62
	lea	(PLAYER_2).w,a1	; $01CE66
	addq.b	#1,d6	; $01CE6A
sub_01CE6C:
	btst	d6,$2A(a0)	; $01CE6C
	beq.w	loc_01D016	; $01CE70
	move.w	d1,d2	; $01CE74
	add.w	d2,d2	; $01CE76
	btst	#$1,$2A(a1)	; $01CE78
	bne.s	loc_01CE90	; $01CE7E
	move.w	$10(a1),d0	; $01CE80
	sub.w	$10(a0),d0	; $01CE84
	add.w	d1,d0	; $01CE88
	bmi.s	loc_01CE90	; $01CE8A
	cmp.w	d2,d0	; $01CE8C
	bcs.s	loc_01CEA4	; $01CE8E
loc_01CE90:
	bclr	#$3,$2A(a1)	; $01CE90
	bset	#$1,$2A(a1)	; $01CE96
	bclr	d6,$2A(a0)	; $01CE9C
	moveq	#$0,d4	; $01CEA0
	rts	; $01CEA2
loc_01CEA4:
	move.w	d4,d2	; $01CEA4
	bsr.w	SolidObjSloped2	; $01CEA6
	move.w	d6,d4	; $01CEAA
	addi.b	#$11,d4	; $01CEAC
	bset	d4,d6	; $01CEB0
	moveq	#$0,d4	; $01CEB2
	rts	; $01CEB4
	lea	(PLAYER_1).w,a1	; $01CEB6
	moveq	#$3,d6	; $01CEBA
	movem.l	d1/d2/d3/d4,-(a7)	; $01CEBC
	bsr.s	sub_01CECC	; $01CEC0
	movem.l	(a7)+,d1/d2/d3/d4	; $01CEC2
	lea	(PLAYER_2).w,a1	; $01CEC6
	addq.b	#1,d6	; $01CECA
sub_01CECC:
	btst	d6,$2A(a0)	; $01CECC
	beq.w	loc_01D070	; $01CED0
	move.w	d1,d2	; $01CED4
	add.w	d2,d2	; $01CED6
	btst	#$1,$2A(a1)	; $01CED8
	bne.s	loc_01CEF0	; $01CEDE
	move.w	$10(a1),d0	; $01CEE0
	sub.w	$10(a0),d0	; $01CEE4
	add.w	d1,d0	; $01CEE8
	bmi.s	loc_01CEF0	; $01CEEA
	cmp.w	d2,d0	; $01CEEC
	bcs.s	loc_01CF04	; $01CEEE
loc_01CEF0:
	bclr	#$3,$2A(a1)	; $01CEF0
	bset	#$1,$2A(a1)	; $01CEF6
	bclr	d6,$2A(a0)	; $01CEFC
	moveq	#$0,d4	; $01CF00
	rts	; $01CF02
loc_01CF04:
	move.w	d4,d2	; $01CF04
	bsr.w	SolidObjSloped4	; $01CF06
	moveq	#$0,d4	; $01CF0A
	rts	; $01CF0C
sub_01CF0E:
	lea	(PLAYER_1).w,a1	; $01CF0E
	moveq	#$3,d6	; $01CF12
	movem.l	d1/d2/d3/d4,-(a7)	; $01CF14
	bsr.s	sub_01CF24	; $01CF18
	movem.l	(a7)+,d1/d2/d3/d4	; $01CF1A
	lea	(PLAYER_2).w,a1	; $01CF1E
	addq.b	#1,d6	; $01CF22
sub_01CF24:
	btst	d6,$2A(a0)	; $01CF24
	beq.w	loc_01D016	; $01CF28
	move.w	d1,d2	; $01CF2C
	add.w	d2,d2	; $01CF2E
	btst	#$1,$2A(a1)	; $01CF30
	bne.s	loc_01CF48	; $01CF36
	move.w	$10(a1),d0	; $01CF38
	sub.w	$10(a0),d0	; $01CF3C
	add.w	d1,d0	; $01CF40
	bmi.s	loc_01CF48	; $01CF42
	cmp.w	d2,d0	; $01CF44
	bcs.s	loc_01CF56	; $01CF46
loc_01CF48:
	bclr	#$3,$2A(a1)	; $01CF48
	bclr	d6,$2A(a0)	; $01CF4E
	moveq	#$0,d4	; $01CF52
	rts	; $01CF54
loc_01CF56:
	move.w	d4,d2	; $01CF56
	bsr.w	SolidObjSloped2	; $01CF58
	move.w	d6,d4	; $01CF5C
	addi.b	#$11,d4	; $01CF5E
	bset	d4,d6	; $01CF62
	moveq	#$0,d4	; $01CF64
	rts	; $01CF66
SolidObjectFull_Offset:
	lea	(PLAYER_1).w,a1	; $01CF68
	moveq	#$3,d6	; $01CF6C
	movem.l	d1/d2/d3/d4,-(a7)	; $01CF6E
	bsr.s	sub_01CF7E	; $01CF72
	movem.l	(a7)+,d1/d2/d3/d4	; $01CF74
	lea	(PLAYER_2).w,a1	; $01CF78
	addq.b	#1,d6	; $01CF7C
sub_01CF7E:
	btst	d6,$2A(a0)	; $01CF7E
	beq.w	loc_01CFD4	; $01CF82
	btst	#$1,$2A(a1)	; $01CF86
	bne.s	loc_01CFA0	; $01CF8C
	move.w	$10(a1),d0	; $01CF8E
	sub.w	$10(a0),d0	; $01CF92
	add.w	d1,d0	; $01CF96
	bmi.s	loc_01CFA0	; $01CF98
	add.w	d1,d1	; $01CF9A
	cmp.w	d1,d0	; $01CF9C
	bcs.s	loc_01CFB4	; $01CF9E
loc_01CFA0:
	bclr	#$3,$2A(a1)	; $01CFA0
	bset	#$1,$2A(a1)	; $01CFA6
	bclr	d6,$2A(a0)	; $01CFAC
	moveq	#$0,d4	; $01CFB0
	rts	; $01CFB2
loc_01CFB4:
	move.w	$14(a0),d0	; $01CFB4
	sub.w	d2,d0	; $01CFB8
	add.w	d3,d0	; $01CFBA
	moveq	#$0,d1	; $01CFBC
	move.b	$1E(a1),d1	; $01CFBE
	sub.w	d1,d0	; $01CFC2
	move.w	d0,$14(a1)	; $01CFC4
	sub.w	$10(a0),d4	; $01CFC8
	sub.w	d4,$10(a1)	; $01CFCC
	moveq	#$0,d4	; $01CFD0
	rts	; $01CFD2
loc_01CFD4:
	move.w	$10(a1),d0	; $01CFD4
	sub.w	$10(a0),d0	; $01CFD8
	add.w	d1,d0	; $01CFDC
	bmi.w	loc_01D1C0	; $01CFDE
	move.w	d1,d4	; $01CFE2
	add.w	d4,d4	; $01CFE4
	cmp.w	d4,d0	; $01CFE6
	bhi.w	loc_01D1C0	; $01CFE8
	move.w	$14(a0),d5	; $01CFEC
	add.w	d3,d5	; $01CFF0
	move.b	$1E(a1),d3	; $01CFF2
	ext.w	d3	; $01CFF6
	add.w	d3,d2	; $01CFF8
	move.w	$14(a1),d3	; $01CFFA
	sub.w	d5,d3	; $01CFFE
	addq.w	#4,d3	; $01D000
	add.w	d2,d3	; $01D002
	bmi.w	loc_01D1C0	; $01D004
	move.w	d2,d4	; $01D008
	add.w	d4,d4	; $01D00A
	cmp.w	d4,d3	; $01D00C
	bcc.w	loc_01D1C0	; $01D00E
	bra.w	loc_01D11C	; $01D012
loc_01D016:
	move.w	$10(a1),d0	; $01D016
	sub.w	$10(a0),d0	; $01D01A
	add.w	d1,d0	; $01D01E
	bmi.w	loc_01D1C0	; $01D020
	move.w	d1,d3	; $01D024
	add.w	d3,d3	; $01D026
	cmp.w	d3,d0	; $01D028
	bhi.w	loc_01D1C0	; $01D02A
	move.w	d0,d5	; $01D02E
	btst	#$0,$4(a0)	; $01D030
	beq.s	loc_01D03C	; $01D036
	not.w	d5	; $01D038
	add.w	d3,d5	; $01D03A
loc_01D03C:
	lsr.w	#1,d5	; $01D03C
	move.b	$0(a2,d5.w),d3	; $01D03E
	sub.b	(a2),d3	; $01D042
	ext.w	d3	; $01D044
	move.w	$14(a0),d5	; $01D046
	sub.w	d3,d5	; $01D04A
	move.b	$1E(a1),d3	; $01D04C
	ext.w	d3	; $01D050
	add.w	d3,d2	; $01D052
	move.w	$14(a1),d3	; $01D054
	sub.w	d5,d3	; $01D058
	addq.w	#4,d3	; $01D05A
	add.w	d2,d3	; $01D05C
	bmi.w	loc_01D1C0	; $01D05E
	move.w	d2,d4	; $01D062
	add.w	d4,d4	; $01D064
	cmp.w	d4,d3	; $01D066
	bcc.w	loc_01D1C0	; $01D068
	bra.w	loc_01D11C	; $01D06C
loc_01D070:
	move.w	$10(a1),d0	; $01D070
	sub.w	$10(a0),d0	; $01D074
	add.w	d1,d0	; $01D078
	bmi.w	loc_01D1C0	; $01D07A
	move.w	d1,d3	; $01D07E
	add.w	d3,d3	; $01D080
	cmp.w	d3,d0	; $01D082
	bhi.w	loc_01D1C0	; $01D084
	move.w	d0,d5	; $01D088
	btst	#$0,$4(a0)	; $01D08A
	beq.s	loc_01D096	; $01D090
	not.w	d5	; $01D092
	add.w	d3,d5	; $01D094
loc_01D096:
	andi.w	#$FFFE,d5	; $01D096
	move.b	$0(a2,d5.w),d3	; $01D09A
	move.b	$1(a2,d5.w),d2	; $01D09E
	ext.w	d2	; $01D0A2
	ext.w	d3	; $01D0A4
	move.w	$14(a0),d5	; $01D0A6
	sub.w	d3,d5	; $01D0AA
	move.w	$14(a1),d3	; $01D0AC
	sub.w	d5,d3	; $01D0B0
	move.b	$1E(a1),d5	; $01D0B2
	ext.w	d5	; $01D0B6
	add.w	d5,d3	; $01D0B8
	addq.w	#4,d3	; $01D0BA
	bmi.w	loc_01D1C0	; $01D0BC
	add.w	d5,d2	; $01D0C0
	move.w	d2,d4	; $01D0C2
	add.w	d5,d4	; $01D0C4
	cmp.w	d4,d3	; $01D0C6
	bcc.w	loc_01D1C0	; $01D0C8
	bra.w	loc_01D11C	; $01D0CC
loc_01D0D0:
	tst.b	$4(a0)	; $01D0D0
	bpl.w	loc_01D1C0	; $01D0D4
SolidObject_cont:
	move.w	$10(a1),d0	; $01D0D8
	sub.w	$10(a0),d0	; $01D0DC
	add.w	d1,d0	; $01D0E0
	bmi.w	loc_01D1C0	; $01D0E2
	move.w	d1,d3	; $01D0E6
	add.w	d3,d3	; $01D0E8
	cmp.w	d3,d0	; $01D0EA
	bhi.w	loc_01D1C0	; $01D0EC
	move.b	$44(a1),d4	; $01D0F0
	ext.w	d4	; $01D0F4
	add.w	d2,d4	; $01D0F6
	move.b	$1E(a1),d3	; $01D0F8
	ext.w	d3	; $01D0FC
	add.w	d3,d2	; $01D0FE
	move.w	$14(a1),d3	; $01D100
	sub.w	$14(a0),d3	; $01D104
	addq.w	#4,d3	; $01D108
	add.w	d2,d3	; $01D10A
	bmi.w	loc_01D1C0	; $01D10C
	andi.w	#$FFF,d3	; $01D110
	add.w	d2,d4	; $01D114
	cmp.w	d4,d3	; $01D116
	bcc.w	loc_01D1C0	; $01D118
loc_01D11C:
	tst.b	$2E(a1)	; $01D11C
	bmi.w	loc_01D1C0	; $01D120
	cmpi.b	#$6,$5(a1)	; $01D124
	bcc.w	loc_01D1E6	; $01D12A
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01D12E
	bne.w	loc_01D1E6	; $01D132
	move.w	d0,d5	; $01D136
	cmp.w	d0,d1	; $01D138
	bcc.s	loc_01D144	; $01D13A
	add.w	d1,d1	; $01D13C
	sub.w	d1,d0	; $01D13E
	move.w	d0,d5	; $01D140
	neg.w	d5	; $01D142
loc_01D144:
	move.w	d3,d1	; $01D144
	cmp.w	d3,d2	; $01D146
	bcc.s	loc_01D152	; $01D148
	subq.w	#4,d3	; $01D14A
	sub.w	d4,d3	; $01D14C
	move.w	d3,d1	; $01D14E
	neg.w	d1	; $01D150
loc_01D152:
	cmp.w	d1,d5	; $01D152
	bhi.w	loc_01D1EA	; $01D154
loc_01D158:
	cmpi.w	#$4,d1	; $01D158
	bls.w	loc_01D1EA	; $01D15C
	tst.w	d0	; $01D160
	beq.s	loc_01D18C	; $01D162
	bmi.s	loc_01D16E	; $01D164
	tst.w	$18(a1)	; $01D166
	bmi.s	loc_01D18C	; $01D16A
	bra.s	loc_01D174	; $01D16C
loc_01D16E:
	tst.w	$18(a1)	; $01D16E
	bpl.s	loc_01D18C	; $01D172
loc_01D174:
	move.w	#$0,$1C(a1)	; $01D174
	move.w	#$0,$18(a1)	; $01D17A
	tst.b	$37(a1)	; $01D180
	bpl.s	loc_01D18C	; $01D184
	bset	#$6,$37(a1)	; $01D186
loc_01D18C:
	sub.w	d0,$10(a1)	; $01D18C
	btst	#$1,$2A(a1)	; $01D190
	bne.s	loc_01D1B2	; $01D196
	move.l	d6,d4	; $01D198
	addq.b	#2,d4	; $01D19A
	bset	d4,$2A(a0)	; $01D19C
	bset	#$5,$2A(a1)	; $01D1A0
	move.w	d6,d4	; $01D1A6
	addi.b	#$D,d4	; $01D1A8
	bset	d4,d6	; $01D1AC
	moveq	#$1,d4	; $01D1AE
	rts	; $01D1B0
loc_01D1B2:
	bsr.s	sub_01D1D8	; $01D1B2
	move.w	d6,d4	; $01D1B4
	addi.b	#$D,d4	; $01D1B6
	bset	d4,d6	; $01D1BA
	moveq	#$1,d4	; $01D1BC
	rts	; $01D1BE
loc_01D1C0:
	move.l	d6,d4	; $01D1C0
	addq.b	#2,d4	; $01D1C2
	btst	d4,$2A(a0)	; $01D1C4
	beq.s	loc_01D1E6	; $01D1C8
	cmpi.b	#$2,$20(a1)	; $01D1CA
	beq.s	sub_01D1D8	; $01D1D0
	move.w	#$1,$20(a1)	; $01D1D2
sub_01D1D8:
	move.l	d6,d4	; $01D1D8
	addq.b	#2,d4	; $01D1DA
	bclr	d4,$2A(a0)	; $01D1DC
	bclr	#$5,$2A(a1)	; $01D1E0
loc_01D1E6:
	moveq	#$0,d4	; $01D1E6
	rts	; $01D1E8
loc_01D1EA:
	tst.w	d3	; $01D1EA
	bmi.s	loc_01D1F6	; $01D1EC
	cmpi.w	#$10,d3	; $01D1EE
	bcs.s	loc_01D262	; $01D1F2
	bra.s	loc_01D1C0	; $01D1F4
loc_01D1F6:
	btst	#$1,$2A(a1)	; $01D1F6
	bne.s	loc_01D20C	; $01D1FC
	tst.w	$1A(a1)	; $01D1FE
	beq.s	loc_01D234	; $01D202
	bpl.s	loc_01D21C	; $01D204
	tst.w	d3	; $01D206
	bpl.s	loc_01D21C	; $01D208
	bra.s	loc_01D212	; $01D20A
loc_01D20C:
	move.w	#$0,$1C(a1)	; $01D20C
loc_01D212:
	sub.w	d3,$14(a1)	; $01D212
	move.w	#$0,$1A(a1)	; $01D216
loc_01D21C:
	tst.b	$37(a1)	; $01D21C
	bpl.s	loc_01D228	; $01D220
	bset	#$5,$37(a1)	; $01D222
loc_01D228:
	move.w	d6,d4	; $01D228
	addi.b	#$F,d4	; $01D22A
	bset	d4,d6	; $01D22E
	moveq	#-$2,d4	; $01D230
	rts	; $01D232
loc_01D234:
	btst	#$1,$2A(a1)	; $01D234
	bne.s	loc_01D21C	; $01D23A
	move.w	d0,d4	; $01D23C
	bpl.s	loc_01D242	; $01D23E
	neg.w	d4	; $01D240
loc_01D242:
	cmpi.w	#$10,d4	; $01D242
	bcs.w	loc_01D158	; $01D246
	move.l	a0,-(a7)	; $01D24A
	movea.l	a1,a0	; $01D24C
	jsr	(Kill_Character).l	; $01D24E
	movea.l	(a7)+,a0	; $01D254
	move.w	d6,d4	; $01D256
	addi.b	#$F,d4	; $01D258
	bset	d4,d6	; $01D25C
	moveq	#-$2,d4	; $01D25E
	rts	; $01D260
loc_01D262:
	subq.w	#4,d3	; $01D262
	moveq	#$0,d1	; $01D264
	move.b	$7(a0),d1	; $01D266
	move.w	d1,d2	; $01D26A
	add.w	d2,d2	; $01D26C
	add.w	$10(a1),d1	; $01D26E
	sub.w	$10(a0),d1	; $01D272
	bmi.s	loc_01D29A	; $01D276
	cmp.w	d2,d1	; $01D278
	bcc.s	loc_01D29A	; $01D27A
	sub.w	d3,$14(a1)	; $01D27C
	subq.w	#1,$14(a1)	; $01D280
	tst.w	$1A(a1)	; $01D284
	bmi.s	loc_01D29A	; $01D288
	bsr.w	RideObject_SetRide	; $01D28A
	move.w	d6,d4	; $01D28E
	addi.b	#$11,d4	; $01D290
	bset	d4,d6	; $01D294
	moveq	#-$1,d4	; $01D296
	rts	; $01D298
loc_01D29A:
	moveq	#$0,d4	; $01D29A
	rts	; $01D29C
MvSonicOnPtfm:
	move.w	$14(a0),d0	; $01D29E
	sub.w	d3,d0	; $01D2A2
	bra.s	loc_01D2AE	; $01D2A4
	move.w	$14(a0),d0	; $01D2A6
	subi.w	#$9,d0	; $01D2AA
loc_01D2AE:
	tst.b	$2E(a1)	; $01D2AE
	bmi.s	locret_01D2D6	; $01D2B2
	cmpi.b	#$6,$5(a1)	; $01D2B4
	bcc.s	locret_01D2D6	; $01D2BA
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01D2BC
	bne.s	locret_01D2D6	; $01D2C0
	moveq	#$0,d1	; $01D2C2
	move.b	$1E(a1),d1	; $01D2C4
	sub.w	d1,d0	; $01D2C8
	move.w	d0,$14(a1)	; $01D2CA
	sub.w	$10(a0),d2	; $01D2CE
	sub.w	d2,$10(a1)	; $01D2D2
locret_01D2D6:
	rts	; $01D2D6
SolidObjSloped2:
	btst	#$3,$2A(a1)	; $01D2D8
	beq.s	locret_01D318	; $01D2DE
	move.w	$10(a1),d0	; $01D2E0
	sub.w	$10(a0),d0	; $01D2E4
	add.w	d1,d0	; $01D2E8
	lsr.w	#1,d0	; $01D2EA
	btst	#$0,$4(a0)	; $01D2EC
	beq.s	loc_01D2F8	; $01D2F2
	not.w	d0	; $01D2F4
	add.w	d1,d0	; $01D2F6
loc_01D2F8:
	move.b	$0(a2,d0.w),d1	; $01D2F8
	ext.w	d1	; $01D2FC
	move.w	$14(a0),d0	; $01D2FE
	sub.w	d1,d0	; $01D302
	moveq	#$0,d1	; $01D304
	move.b	$1E(a1),d1	; $01D306
	sub.w	d1,d0	; $01D30A
	move.w	d0,$14(a1)	; $01D30C
	sub.w	$10(a0),d2	; $01D310
	sub.w	d2,$10(a1)	; $01D314
locret_01D318:
	rts	; $01D318
SolidObjSloped4:
	btst	#$3,$2A(a1)	; $01D31A
	beq.s	locret_01D318	; $01D320
	move.w	$10(a1),d0	; $01D322
	sub.w	$10(a0),d0	; $01D326
	add.w	d1,d0	; $01D32A
	btst	#$0,$4(a0)	; $01D32C
	beq.s	loc_01D338	; $01D332
	not.w	d0	; $01D334
	add.w	d1,d0	; $01D336
loc_01D338:
	andi.w	#$FFFE,d0	; $01D338
	bra.s	loc_01D2F8	; $01D33C
SolidObjectTop:
	lea	(PLAYER_1).w,a1	; $01D33E
	moveq	#$3,d6	; $01D342
	movem.l	d1/d2/d3/d4,-(a7)	; $01D344
	bsr.s	sub_01D354	; $01D348
	movem.l	(a7)+,d1/d2/d3/d4	; $01D34A
	lea	(PLAYER_2).w,a1	; $01D34E
	addq.b	#1,d6	; $01D352
sub_01D354:
	btst	d6,$2A(a0)	; $01D354
	beq.w	loc_01D46E	; $01D358
	move.w	d1,d2	; $01D35C
	add.w	d2,d2	; $01D35E
	btst	#$1,$2A(a1)	; $01D360
	bne.s	loc_01D378	; $01D366
	move.w	$10(a1),d0	; $01D368
	sub.w	$10(a0),d0	; $01D36C
	add.w	d1,d0	; $01D370
	bmi.s	loc_01D378	; $01D372
	cmp.w	d2,d0	; $01D374
	bcs.s	loc_01D38C	; $01D376
loc_01D378:
	bclr	#$3,$2A(a1)	; $01D378
	bset	#$1,$2A(a1)	; $01D37E
	bclr	d6,$2A(a0)	; $01D384
	moveq	#$0,d4	; $01D388
	rts	; $01D38A
loc_01D38C:
	move.w	d4,d2	; $01D38C
	bsr.w	MvSonicOnPtfm	; $01D38E
	moveq	#$0,d4	; $01D392
	rts	; $01D394
SolidObjectTopSloped2:
	lea	(PLAYER_1).w,a1	; $01D396
	moveq	#$3,d6	; $01D39A
	movem.l	d1/d2/d3/d4,-(a7)	; $01D39C
	bsr.s	sub_01D3AC	; $01D3A0
	movem.l	(a7)+,d1/d2/d3/d4	; $01D3A2
	lea	(PLAYER_2).w,a1	; $01D3A6
	addq.b	#1,d6	; $01D3AA
sub_01D3AC:
	btst	d6,$2A(a0)	; $01D3AC
	beq.w	SolidObjCheckSloped2	; $01D3B0
	move.w	d1,d2	; $01D3B4
	add.w	d2,d2	; $01D3B6
	btst	#$1,$2A(a1)	; $01D3B8
	bne.s	loc_01D3D0	; $01D3BE
	move.w	$10(a1),d0	; $01D3C0
	sub.w	$10(a0),d0	; $01D3C4
	add.w	d1,d0	; $01D3C8
	bmi.s	loc_01D3D0	; $01D3CA
	cmp.w	d2,d0	; $01D3CC
	bcs.s	loc_01D3E4	; $01D3CE
loc_01D3D0:
	bclr	#$3,$2A(a1)	; $01D3D0
	bset	#$1,$2A(a1)	; $01D3D6
	bclr	d6,$2A(a0)	; $01D3DC
	moveq	#$0,d4	; $01D3E0
	rts	; $01D3E2
loc_01D3E4:
	move.w	d4,d2	; $01D3E4
	bsr.w	SolidObjSloped2	; $01D3E6
	moveq	#$0,d4	; $01D3EA
	rts	; $01D3EC
SolidObjectTopSloped:
	lea	(PLAYER_1).w,a1	; $01D3EE
	moveq	#$3,d6	; $01D3F2
	movem.l	d1/d2/d3/d4,-(a7)	; $01D3F4
	bsr.s	sub_01D404	; $01D3F8
	movem.l	(a7)+,d1/d2/d3/d4	; $01D3FA
	lea	(PLAYER_2).w,a1	; $01D3FE
	addq.b	#1,d6	; $01D402
sub_01D404:
	btst	d6,$2A(a0)	; $01D404
	bne.s	loc_01D416	; $01D408
	btst	#$3,$2A(a1)	; $01D40A
	bne.s	loc_01D442	; $01D410
	bra.w	loc_01D46E	; $01D412
loc_01D416:
	move.w	d1,d2	; $01D416
	add.w	d2,d2	; $01D418
	btst	#$1,$2A(a1)	; $01D41A
	bne.s	loc_01D432	; $01D420
	move.w	$10(a1),d0	; $01D422
	sub.w	$10(a0),d0	; $01D426
	add.w	d1,d0	; $01D42A
	bmi.s	loc_01D432	; $01D42C
	cmp.w	d2,d0	; $01D42E
	bcs.s	loc_01D446	; $01D430
loc_01D432:
	bclr	#$3,$2A(a1)	; $01D432
	bset	#$1,$2A(a1)	; $01D438
	bclr	d6,$2A(a0)	; $01D43E
loc_01D442:
	moveq	#$0,d4	; $01D442
	rts	; $01D444
loc_01D446:
	move.w	d4,d2	; $01D446
	bsr.w	MvSonicOnPtfm	; $01D448
	moveq	#$0,d4	; $01D44C
	rts	; $01D44E
sub_01D450:
	tst.w	$1A(a1)	; $01D450
	bmi.w	locret_01D50C	; $01D454
	move.w	$10(a1),d0	; $01D458
	sub.w	$10(a0),d0	; $01D45C
	add.w	d1,d0	; $01D460
	bmi.w	locret_01D50C	; $01D462
	cmp.w	d2,d0	; $01D466
	bcc.w	locret_01D50C	; $01D468
	bra.s	loc_01D48C	; $01D46C
loc_01D46E:
	tst.w	$1A(a1)	; $01D46E
	bmi.w	locret_01D50C	; $01D472
	move.w	$10(a1),d0	; $01D476
	sub.w	$10(a0),d0	; $01D47A
	add.w	d1,d0	; $01D47E
	bmi.w	locret_01D50C	; $01D480
	add.w	d1,d1	; $01D484
	cmp.w	d1,d0	; $01D486
	bcc.w	locret_01D50C	; $01D488
loc_01D48C:
	move.w	$14(a0),d0	; $01D48C
	sub.w	d3,d0	; $01D490
loc_01D492:
	move.w	$14(a1),d2	; $01D492
	move.b	$1E(a1),d1	; $01D496
	ext.w	d1	; $01D49A
	add.w	d2,d1	; $01D49C
	addq.w	#4,d1	; $01D49E
	sub.w	d1,d0	; $01D4A0
	bhi.w	locret_01D50C	; $01D4A2
	cmpi.w	#$FFF0,d0	; $01D4A6
	bcs.w	locret_01D50C	; $01D4AA
	tst.b	$2E(a1)	; $01D4AE
	bmi.w	locret_01D50C	; $01D4B2
	cmpi.b	#$6,$5(a1)	; $01D4B6
	bcc.w	locret_01D50C	; $01D4BC
	add.w	d0,d2	; $01D4C0
	addq.w	#3,d2	; $01D4C2
	move.w	d2,$14(a1)	; $01D4C4
RideObject_SetRide:
	btst	#$3,$2A(a1)	; $01D4C8
	beq.s	loc_01D4D8	; $01D4CE
	movea.w	$42(a1),a3	; $01D4D0
	bclr	d6,$2A(a3)	; $01D4D4
loc_01D4D8:
	move.w	a0,$42(a1)	; $01D4D8
	move.b	#$0,$26(a1)	; $01D4DC
	move.w	#$0,$1A(a1)	; $01D4E2
	move.w	$18(a1),$1C(a1)	; $01D4E8
	bset	#$3,$2A(a1)	; $01D4EE
	bset	d6,$2A(a0)	; $01D4F4
	bclr	#$1,$2A(a1)	; $01D4F8
	beq.s	locret_01D50C	; $01D4FE
	move.l	a0,-(a7)	; $01D500
	movea.l	a1,a0	; $01D502
	jsr	(Player_TouchFloor).l	; $01D504
	movea.l	(a7)+,a0	; $01D50A
locret_01D50C:
	rts	; $01D50C
SolidObjCheckSloped2:
	tst.w	$1A(a1)	; $01D50E
	bmi.w	locret_01D50C	; $01D512
	move.w	$10(a1),d0	; $01D516
	sub.w	$10(a0),d0	; $01D51A
	add.w	d1,d0	; $01D51E
	bmi.s	locret_01D50C	; $01D520
	add.w	d1,d1	; $01D522
	cmp.w	d1,d0	; $01D524
	bcc.s	locret_01D50C	; $01D526
	btst	#$0,$4(a0)	; $01D528
	beq.s	loc_01D534	; $01D52E
	not.w	d0	; $01D530
	add.w	d1,d0	; $01D532
loc_01D534:
	lsr.w	#1,d0	; $01D534
	move.b	$0(a2,d0.w),d3	; $01D536
	ext.w	d3	; $01D53A
	move.w	$14(a0),d0	; $01D53C
	sub.w	d3,d0	; $01D540
	bra.w	loc_01D492	; $01D542
CheckPlayerReleaseFromObj:
	lea	(PLAYER_1).w,a1	; $01D546
	btst	#$3,$2A(a0)	; $01D54A
	beq.s	loc_01D574	; $01D550
	jsr	(SonicOnObjHitFloor).l	; $01D552
	tst.w	d1	; $01D558
	beq.s	loc_01D55E	; $01D55A
	bpl.s	loc_01D574	; $01D55C
loc_01D55E:
	lea	(PLAYER_1).w,a1	; $01D55E
	bclr	#$3,$2A(a1)	; $01D562
	bset	#$1,$2A(a1)	; $01D568
	bclr	#$3,$2A(a0)	; $01D56E
loc_01D574:
	lea	(PLAYER_2).w,a1	; $01D574
	btst	#$4,$2A(a0)	; $01D578
	beq.s	loc_01D5A2	; $01D57E
	jsr	(SonicOnObjHitFloor).l	; $01D580
	tst.w	d1	; $01D586
	beq.s	loc_01D58C	; $01D588
	bpl.s	loc_01D5A2	; $01D58A
loc_01D58C:
	lea	(PLAYER_2).w,a1	; $01D58C
	bclr	#$3,$2A(a1)	; $01D590
	bset	#$1,$2A(a1)	; $01D596
	bclr	#$4,$2A(a0)	; $01D59C
loc_01D5A2:
	moveq	#$0,d4	; $01D5A2
	rts	; $01D5A4
Obj_Explosion:
	moveq	#$0,d0	; $01D5A6
	move.b	$5(a0),d0	; $01D5A8
	move.w	off_01D5B4(pc,d0.w),d1	; $01D5AC
	jmp	off_01D5B4(pc,d1.w)	; $01D5B0
off_01D5B4:
	dc.w loc_01D5BA-off_01D5B4	; $01D5B4
	dc.w loc_01D5DE-off_01D5B4	; $01D5B6
	dc.w loc_01D632-off_01D5B4	; $01D5B8
loc_01D5BA:
	addq.b	#2,$5(a0)	; $01D5BA
	jsr	(Create_New_Sprite_01B450).l	; $01D5BE
	bne.s	loc_01D5DE	; $01D5C4
	move.l	#Obj_Animal,(a1)	; $01D5C6
	move.w	$10(a0),$10(a1)	; $01D5CC
	move.w	$14(a0),$14(a1)	; $01D5D2
	move.w	$3E(a0),$3E(a1)	; $01D5D8
loc_01D5DE:
	addq.b	#2,$5(a0)	; $01D5DE
	move.l	#$1D71C,$C(a0)	; $01D5E2
	move.w	$A(a0),d0	; $01D5EA
	andi.w	#$8000,d0	; $01D5EE
	ori.w	#$5A0,d0	; $01D5F2
	move.w	d0,$A(a0)	; $01D5F6
	move.b	#$4,$4(a0)	; $01D5FA
	move.w	#$80,$8(a0)	; $01D600
	move.b	#$0,$28(a0)	; $01D606
	move.b	#$C,$7(a0)	; $01D60C
	move.b	#$C,$6(a0)	; $01D612
	move.b	#$3,$24(a0)	; $01D618
	move.b	#$0,$22(a0)	; $01D61E
	moveq	#$3D,d0	; $01D624
	jsr	(loc_00160A).l	; $01D626
	move.l	#loc_01D632,(a0)	; $01D62C
loc_01D632:
	subq.b	#1,$24(a0)	; $01D632
	bpl.s	loc_01D64C	; $01D636
	move.b	#$7,$24(a0)	; $01D638
	addq.b	#1,$22(a0)	; $01D63E
	cmpi.b	#$5,$22(a0)	; $01D642
	beq.w	Delete_Current_Sprite_01A5BE	; $01D648
loc_01D64C:
	jmp	(Draw_Sprite_01A5CE).l	; $01D64C
Obj_FireShield_Dissipate:
	move.l	#$1D71C,$C(a0)	; $01D652
	move.w	#$5A0,$A(a0)	; $01D65A
	move.b	#$4,$4(a0)	; $01D660
	move.w	#$280,$8(a0)	; $01D666
	move.b	#$C,$7(a0)	; $01D66C
	move.b	#$C,$6(a0)	; $01D672
	move.b	#$3,$24(a0)	; $01D678
	move.b	#$1,$22(a0)	; $01D67E
	move.l	#loc_01D68A,(a0)	; $01D684
loc_01D68A:
	jsr	(MoveSprite2_01A5A4).l	; $01D68A
	subq.b	#1,$24(a0)	; $01D690
	bpl.s	loc_01D6AA	; $01D694
	move.b	#$3,$24(a0)	; $01D696
	addq.b	#1,$22(a0)	; $01D69C
	cmpi.b	#$5,$22(a0)	; $01D6A0
	beq.w	Delete_Current_Sprite_01A5BE	; $01D6A6
loc_01D6AA:
	jmp	(Draw_Sprite_01A5CE).l	; $01D6AA
loc_01D6B0:
	move.l	#$1D71C,$C(a0)	; $01D6B0
	move.w	#$85A0,$A(a0)	; $01D6B8
	move.b	#$4,$4(a0)	; $01D6BE
	move.w	#$100,$8(a0)	; $01D6C4
	move.b	#$C,$7(a0)	; $01D6CA
	move.b	#$C,$6(a0)	; $01D6D0
	move.b	#$0,$22(a0)	; $01D6D6
	move.l	#loc_01D6E2,(a0)	; $01D6DC
loc_01D6E2:
	subq.b	#1,$24(a0)	; $01D6E2
	bmi.s	loc_01D6EA	; $01D6E6
	rts	; $01D6E8
loc_01D6EA:
	move.b	#$3,$24(a0)	; $01D6EA
	move.l	#loc_01D6F6,(a0)	; $01D6F0
loc_01D6F6:
	jsr	(MoveSprite2_01A5A4).l	; $01D6F6
	subq.b	#1,$24(a0)	; $01D6FC
	bpl.s	loc_01D716	; $01D700
	move.b	#$7,$24(a0)	; $01D702
	addq.b	#1,$22(a0)	; $01D708
	cmpi.b	#$5,$22(a0)	; $01D70C
	beq.w	Delete_Current_Sprite_01A5BE	; $01D712
loc_01D716:
	jmp	(Draw_Sprite_01A5CE).l	; $01D716
Map_Explosion:
	dc.b $00,$0A,$00,$12,$00,$1A,$00,$22,$00,$2A	; $01D71C data
word_01D726:
	dc.b $00,$01,$F8,$05,$00,$00,$FF,$F8	; $01D726 data
word_01D72E:
	dc.b $00,$01,$F0,$0F,$20,$04,$FF,$F0	; $01D72E data
word_01D736:
	dc.b $00,$01,$F0,$0F,$20,$14,$FF,$F0	; $01D736 data
word_01D73E:
	dc.b $00,$01,$F0,$0F,$20,$24,$FF,$F0	; $01D73E data
word_01D746:
	dc.b $00,$01,$F0,$0F,$20,$34,$FF,$F0	; $01D746 data
Obj_AIZ1Tree:
	dc.b $21,$7C,$00,$01,$D7,$7A,$00,$0C,$31,$7C,$01,$80,$00,$08,$11,$7C	; $01D74E data
	dc.b $00,$08,$00,$07,$11,$7C,$00,$04,$00,$04,$31,$7C,$40,$01,$00,$0A	; $01D75E data
	dc.b $20,$BC,$00,$01,$D7,$74,$4E,$F9,$00,$01,$AF,$78,$00,$02,$00,$03	; $01D76E data
	dc.b $E8,$05,$00,$38,$FF,$F8,$F8,$05,$00,$38,$FF,$F8,$08,$05,$00,$38	; $01D77E data
	dc.b $FF,$F8,$21,$7C,$00,$01,$D7,$BC,$00,$0C,$31,$7C,$03,$80,$00,$08	; $01D78E data
	dc.b $11,$7C,$00,$20,$00,$07,$11,$7C,$00,$04,$00,$04,$31,$7C,$43,$24	; $01D79E data
	dc.b $00,$0A,$20,$BC,$00,$01,$D7,$B6,$4E,$F9,$00,$01,$AF,$78,$00,$02	; $01D7AE data
	dc.b $00,$03,$F4,$0C,$00,$00,$FF,$E0,$FC,$04,$00,$04,$FF,$F8,$F4,$0A	; $01D7BE data
	dc.b $00,$06,$00,$08	; $01D7CE data
Obj_AutoSpin:
	move.l	#$1C704,$C(a0)	; $01D7D2
	move.w	#$6BC,$A(a0)	; $01D7DA
	ori.b	#$4,$4(a0)	; $01D7E0
	move.b	#$80,$7(a0)	; $01D7E6
	move.b	#$80,$6(a0)	; $01D7EC
	move.w	#$280,$8(a0)	; $01D7F2
	move.b	$2C(a0),d0	; $01D7F8
	btst	#$2,d0	; $01D7FC
	beq.s	loc_01D84C	; $01D800
	andi.w	#$7,d0	; $01D802
	move.b	d0,$22(a0)	; $01D806
	andi.w	#$3,d0	; $01D80A
	add.w	d0,d0	; $01D80E
	move.w	word_01D844(pc,d0.w),$32(a0)	; $01D810
	move.w	$14(a0),d1	; $01D816
	lea	(PLAYER_1).w,a1	; $01D81A
	cmp.w	$14(a1),d1	; $01D81E
	bcc.s	loc_01D82A	; $01D822
	move.b	#$1,$34(a0)	; $01D824
loc_01D82A:
	lea	(PLAYER_2).w,a1	; $01D82A
	cmp.w	$14(a1),d1	; $01D82E
	bcc.s	loc_01D83A	; $01D832
	move.b	#$1,$35(a0)	; $01D834
loc_01D83A:
	move.l	#loc_01D98C,(a0)	; $01D83A
	bra.w	loc_01D98C	; $01D840
word_01D844:
	dc.b $00,$20,$00,$40,$00,$80,$01,$00	; $01D844 data
loc_01D84C:
	andi.w	#$3,d0	; $01D84C
	move.b	d0,$22(a0)	; $01D850
	add.w	d0,d0	; $01D854
	move.w	word_01D844(pc,d0.w),$32(a0)	; $01D856
	move.w	$10(a0),d1	; $01D85C
	lea	(PLAYER_1).w,a1	; $01D860
	cmp.w	$10(a1),d1	; $01D864
	bcc.s	loc_01D870	; $01D868
	move.b	#$1,$34(a0)	; $01D86A
loc_01D870:
	lea	(PLAYER_2).w,a1	; $01D870
	cmp.w	$10(a1),d1	; $01D874
	bcc.s	loc_01D880	; $01D878
	move.b	#$1,$35(a0)	; $01D87A
loc_01D880:
	move.l	#loc_01D886,(a0)	; $01D880
loc_01D886:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01D886
	bne.w	loc_01D94E	; $01D88A
	move.w	$10(a0),d1	; $01D88E
	lea	$34(a0),a2	; $01D892
	lea	(PLAYER_1).w,a1	; $01D896
	bsr.s	sub_01D8AA	; $01D89A
	lea	(PLAYER_2).w,a1	; $01D89C
	cmpi.w	#$4,(TAILS_CPU_ROUTINE).w	; $01D8A0
	beq.w	loc_01D94E	; $01D8A6
sub_01D8AA:
	tst.b	(a2)+	; $01D8AA
	bne.s	loc_01D900	; $01D8AC
	cmp.w	$10(a1),d1	; $01D8AE
	bhi.w	loc_01D94E	; $01D8B2
	move.b	#$1,-$1(a2)	; $01D8B6
	move.w	$14(a0),d2	; $01D8BC
	move.w	d2,d3	; $01D8C0
	move.w	$32(a0),d4	; $01D8C2
	sub.w	d4,d2	; $01D8C6
	add.w	d4,d3	; $01D8C8
	move.w	$14(a1),d4	; $01D8CA
	cmp.w	d2,d4	; $01D8CE
	bcs.s	loc_01D94E	; $01D8D0
	cmp.w	d3,d4	; $01D8D2
	bcc.s	loc_01D94E	; $01D8D4
	btst	#$0,$4(a0)	; $01D8D6
	bne.s	loc_01D8F8	; $01D8DC
	move.w	#$580,$1C(a1)	; $01D8DE
	move.b	#$1,$3D(a1)	; $01D8E4
	tst.b	$2C(a0)	; $01D8EA
	bpl.s	loc_01D8F6	; $01D8EE
	move.b	#$81,$3D(a1)	; $01D8F0
loc_01D8F6:
	bra.s	loc_01D95C	; $01D8F6
loc_01D8F8:
	move.b	#$0,$3D(a1)	; $01D8F8
	bra.s	loc_01D94E	; $01D8FE
loc_01D900:
	cmp.w	$10(a1),d1	; $01D900
	bls.s	loc_01D94E	; $01D904
	move.b	#$0,-$1(a2)	; $01D906
	move.w	$14(a0),d2	; $01D90C
	move.w	d2,d3	; $01D910
	move.w	$32(a0),d4	; $01D912
	sub.w	d4,d2	; $01D916
	add.w	d4,d3	; $01D918
	move.w	$14(a1),d4	; $01D91A
	cmp.w	d2,d4	; $01D91E
	bcs.s	loc_01D94E	; $01D920
	cmp.w	d3,d4	; $01D922
	bcc.s	loc_01D94E	; $01D924
	btst	#$0,$4(a0)	; $01D926
	beq.s	loc_01D948	; $01D92C
	move.w	#$FA80,$1C(a1)	; $01D92E
	move.b	#$1,$3D(a1)	; $01D934
	tst.b	$2C(a0)	; $01D93A
	bpl.s	loc_01D946	; $01D93E
	move.b	#$81,$3D(a1)	; $01D940
loc_01D946:
	bra.s	loc_01D95C	; $01D946
loc_01D948:
	move.b	#$0,$3D(a1)	; $01D948
loc_01D94E:
	tst.w	($FFFFFFFA).w	; $01D94E
	beq.w	Delete_Sprite_If_Not_In_Range_01AFC4	; $01D952
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $01D956
loc_01D95C:
	btst	#$2,$2A(a1)	; $01D95C
	beq.s	loc_01D966	; $01D962
	rts	; $01D964
loc_01D966:
	bset	#$2,$2A(a1)	; $01D966
	move.b	#$E,$1E(a1)	; $01D96C
	move.b	#$7,$1F(a1)	; $01D972
	move.b	#$2,$20(a1)	; $01D978
	addq.w	#5,$14(a1)	; $01D97E
	moveq	#$3C,d0	; $01D982
	jsr	(loc_00160A).l	; $01D984
	rts	; $01D98A
loc_01D98C:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01D98C
	bne.w	loc_01DA84	; $01D990
	move.w	$14(a0),d1	; $01D994
	lea	$34(a0),a2	; $01D998
	lea	(PLAYER_1).w,a1	; $01D99C
	bsr.s	sub_01D9B0	; $01D9A0
	lea	(PLAYER_2).w,a1	; $01D9A2
	cmpi.w	#$4,(TAILS_CPU_ROUTINE).w	; $01D9A6
	beq.w	loc_01DA84	; $01D9AC
sub_01D9B0:
	tst.b	(a2)+	; $01D9B0
	bne.s	loc_01DA26	; $01D9B2
	cmp.w	$14(a1),d1	; $01D9B4
	bhi.w	loc_01DA84	; $01D9B8
	move.b	#$1,-$1(a2)	; $01D9BC
	move.w	$10(a0),d2	; $01D9C2
	move.w	d2,d3	; $01D9C6
	move.w	$32(a0),d4	; $01D9C8
	sub.w	d4,d2	; $01D9CC
	add.w	d4,d3	; $01D9CE
	move.w	$10(a1),d4	; $01D9D0
	cmp.w	d2,d4	; $01D9D4
	bcs.w	loc_01DA84	; $01D9D6
	cmp.w	d3,d4	; $01D9DA
	bcc.w	loc_01DA84	; $01D9DC
	btst	#$0,$4(a0)	; $01D9E0
	bne.s	loc_01DA1E	; $01D9E6
	move.b	#$1,$3D(a1)	; $01D9E8
	tst.b	$2C(a0)	; $01D9EE
	bpl.s	loc_01D9FA	; $01D9F2
	move.b	#$81,$3D(a1)	; $01D9F4
loc_01D9FA:
	btst	#$6,$2C(a0)	; $01D9FA
	beq.s	loc_01DA1A	; $01DA00
	bclr	#$1,$2A(a1)	; $01DA02
	move.b	#$40,$26(a1)	; $01DA08
	move.w	$1A(a1),$1C(a1)	; $01DA0E
	move.w	#$0,$18(a1)	; $01DA14
loc_01DA1A:
	bra.w	loc_01D95C	; $01DA1A
loc_01DA1E:
	move.b	#$0,$3D(a1)	; $01DA1E
	bra.s	loc_01DA84	; $01DA24
loc_01DA26:
	cmp.w	$14(a1),d1	; $01DA26
	bls.s	loc_01DA84	; $01DA2A
	move.b	#$0,-$1(a2)	; $01DA2C
	move.w	$10(a0),d2	; $01DA32
	move.w	d2,d3	; $01DA36
	move.w	$32(a0),d4	; $01DA38
	sub.w	d4,d2	; $01DA3C
	add.w	d4,d3	; $01DA3E
	move.w	$10(a1),d4	; $01DA40
	cmp.w	d2,d4	; $01DA44
	bcs.s	loc_01DA84	; $01DA46
	cmp.w	d3,d4	; $01DA48
	bcc.s	loc_01DA84	; $01DA4A
	btst	#$0,$4(a0)	; $01DA4C
	beq.s	loc_01DA7E	; $01DA52
	move.b	#$1,$3D(a1)	; $01DA54
	tst.b	$2C(a0)	; $01DA5A
	bpl.s	loc_01DA66	; $01DA5E
	move.b	#$81,$3D(a1)	; $01DA60
loc_01DA66:
	btst	#$6,$2C(a0)	; $01DA66
	beq.s	loc_01DA7A	; $01DA6C
	bclr	#$1,$2A(a1)	; $01DA6E
	move.b	#$40,$26(a1)	; $01DA74
loc_01DA7A:
	bra.w	loc_01D95C	; $01DA7A
loc_01DA7E:
	move.b	#$0,$3D(a1)	; $01DA7E
loc_01DA84:
	tst.w	($FFFFFFFA).w	; $01DA84
	beq.w	Delete_Sprite_If_Not_In_Range_01AFC4	; $01DA88
	jmp	(Sprite_OnScreen_Test_01AF78).l	; $01DA8C
Data_01DA92:
	dc.b $96,$94,$95,$00	; $01DA92 data
Obj_S2LavaMarker:
	moveq	#$0,d0	; $01DA96
	move.b	$2C(a0),d0	; $01DA98
	move.b	Data_01DA92(pc,d0.w),$28(a0)	; $01DA9C
	move.l	#$1DB1C,$C(a0)	; $01DAA2
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01DAAA
	beq.s	loc_01DAB8	; $01DAAE
	move.l	#$1DB24,$C(a0)	; $01DAB0
loc_01DAB8:
	move.w	#$86BC,$A(a0)	; $01DAB8
	move.b	#$84,$4(a0)	; $01DABE
	move.b	#$80,$7(a0)	; $01DAC4
	move.b	#$80,$6(a0)	; $01DACA
	move.w	#$200,$8(a0)	; $01DAD0
	move.b	$2C(a0),$22(a0)	; $01DAD6
	move.l	#loc_01DAE2,(a0)	; $01DADC
loc_01DAE2:
	tst.w	($FFFFFFD8).w	; $01DAE2
	bne.s	loc_01DAFC	; $01DAE6
	move.w	$10(a0),d0	; $01DAE8
	andi.w	#$FF80,d0	; $01DAEC
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01DAF0
	cmpi.w	#$280,d0	; $01DAF4
	bhi.w	loc_01DB0A	; $01DAF8
loc_01DAFC:
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01DAFC
	beq.s	locret_01DB08	; $01DB00
	jsr	(Draw_Sprite_01A5CE).l	; $01DB02
locret_01DB08:
	rts	; $01DB08
loc_01DB0A:
	move.w	$48(a0),d0	; $01DB0A
	beq.s	loc_01DB16	; $01DB0E
	movea.w	d0,a2	; $01DB10
	bclr	#$7,(a2)	; $01DB12
loc_01DB16:
	jmp	(Delete_Current_Sprite_01A5BE).l	; $01DB16
Map_S2LavaMarker:
	dc.b $00,$06,$00,$06,$00,$06	; $01DB1C data
word_01DB22:
	dc.b $00,$00	; $01DB22 data
Map_S2LavaMarkerDebug:
	dc.b $00,$06,$00,$20,$00,$3A	; $01DB24 data
word_01DB2A:
	dc.b $00,$04,$E0,$05,$00,$34,$FF,$E0,$E0,$05,$00,$34,$00,$10,$10,$05	; $01DB2A data
	dc.b $00,$34,$FF,$E0,$10,$05,$00,$34,$00,$10	; $01DB3A data
word_01DB44:
	dc.b $00,$04,$E0,$05,$00,$34,$FF,$C0,$E0,$05,$00,$34,$00,$30,$10,$05	; $01DB44 data
	dc.b $00,$34,$FF,$C0,$10,$05,$00,$34,$00,$30	; $01DB54 data
word_01DB5E:
	dc.b $00,$04,$E0,$05,$00,$34,$FF,$80,$E0,$05,$00,$34,$00,$70,$10,$05	; $01DB5E data
	dc.b $00,$34,$FF,$80,$10,$05,$00,$34,$00,$70	; $01DB6E data
Obj_InvisibleBlock:
	move.l	#$1DC20,$C(a0)	; $01DB78
	move.w	#$86BC,$A(a0)	; $01DB80
	ori.b	#$4,$4(a0)	; $01DB86
	move.w	#$200,$8(a0)	; $01DB8C
	move.b	$2C(a0),d0	; $01DB92
	move.b	d0,d1	; $01DB96
	andi.w	#$F0,d0	; $01DB98
	addi.w	#$10,d0	; $01DB9C
	lsr.w	#1,d0	; $01DBA0
	move.b	d0,$7(a0)	; $01DBA2
	andi.w	#$F,d1	; $01DBA6
	addq.w	#1,d1	; $01DBAA
	lsl.w	#3,d1	; $01DBAC
	move.b	d1,$6(a0)	; $01DBAE
	tst.w	($FFFFFFD8).w	; $01DBB2
	beq.s	loc_01DBC0	; $01DBB6
	move.l	#loc_01DC04,(a0)	; $01DBB8
	bra.s	loc_01DC04	; $01DBBE
loc_01DBC0:
	move.l	#loc_01DBC6,(a0)	; $01DBC0
loc_01DBC6:
	moveq	#$0,d1	; $01DBC6
	move.b	$7(a0),d1	; $01DBC8
	addi.w	#$B,d1	; $01DBCC
	moveq	#$0,d2	; $01DBD0
	move.b	$6(a0),d2	; $01DBD2
	move.w	d2,d3	; $01DBD6
	addq.w	#1,d3	; $01DBD8
	move.w	$10(a0),d4	; $01DBDA
	bsr.w	SolidObjectFull2	; $01DBDE
	move.w	$10(a0),d0	; $01DBE2
	andi.w	#$FF80,d0	; $01DBE6
	sub.w	(CAMERA_X_POS_COARSE_BACK).w,d0	; $01DBEA
	cmpi.w	#$280,d0	; $01DBEE
	bhi.w	loc_01DB0A	; $01DBF2
	tst.w	(DEBUG_PLACEMENT_ROUTINE).w	; $01DBF6
	beq.s	locret_01DC02	; $01DBFA
	jmp	(Draw_Sprite_01A5CE).l	; $01DBFC
locret_01DC02:
	rts	; $01DC02
loc_01DC04:
	moveq	#$0,d1	; $01DC04
	move.b	$7(a0),d1	; $01DC06
	addi.w	#$B,d1	; $01DC0A
	moveq	#$0,d2	; $01DC0E
	move.b	$6(a0),d2	; $01DC10
	move.w	d2,d3	; $01DC14
	addq.w	#1,d3	; $01DC16
	move.w	$10(a0),d4	; $01DC18
	bra.w	SolidObjectFull2	; $01DC1C
Map_InvisibleBlock:
	dc.b $00,$06,$00,$20,$00,$3A	; $01DC20 data
word_01DC26:
	dc.b $00,$04,$F0,$05,$00,$1C,$FF,$F0,$F0,$05,$00,$1C,$00,$00,$00,$05	; $01DC26 data
	dc.b $00,$1C,$FF,$F0,$00,$05,$00,$1C,$00,$00	; $01DC36 data
word_01DC40:
	dc.b $00,$04,$E0,$05,$00,$1C,$FF,$C0,$E0,$05,$00,$1C,$00,$30,$10,$05	; $01DC40 data
	dc.b $00,$1C,$FF,$C0,$10,$05,$00,$1C,$00,$30	; $01DC50 data
word_01DC5A:
	dc.b $00,$04,$E0,$05,$00,$1C,$FF,$80,$E0,$05,$00,$1C,$00,$70,$10,$05	; $01DC5A data
	dc.b $00,$1C,$FF,$80,$10,$05,$00,$1C,$00,$70	; $01DC6A data
byte_01DC74:
	dc.b $14,$28,$20,$00,$24,$48,$30,$01,$34,$68,$40,$02	; $01DC74 data
Obj_HCZBreakableBar:
	move.l	#$1E15C,$C(a0)	; $01DC80
	move.w	#$43CA,$A(a0)	; $01DC88
	move.b	#$4,$4(a0)	; $01DC8E
	move.w	#$200,$8(a0)	; $01DC94
	moveq	#$0,d0	; $01DC9A
	move.b	$2C(a0),d0	; $01DC9C
	move.w	d0,d1	; $01DCA0
	andi.b	#$F,d0	; $01DCA2
	mulu.w	#$3C,d0	; $01DCA6
	move.w	d0,$30(a0)	; $01DCAA
	andi.w	#$30,d1	; $01DCAE
	lsr.w	#2,d1	; $01DCB2
	lea	byte_01DC74(pc,d1.w),a1	; $01DCB4
	tst.b	$2C(a0)	; $01DCB8
	bpl.s	loc_01DCE8	; $01DCBC
	moveq	#$0,d0	; $01DCBE
	move.b	(a1)+,d0	; $01DCC0
	move.w	d0,$36(a0)	; $01DCC2
	move.b	(a1)+,d0	; $01DCC6
	move.w	d0,$38(a0)	; $01DCC8
	move.b	(a1)+,$7(a0)	; $01DCCC
	move.b	#$4,$6(a0)	; $01DCD0
	move.b	(a1)+,d0	; $01DCD6
	addq.b	#4,d0	; $01DCD8
	move.b	d0,$22(a0)	; $01DCDA
	move.l	#loc_01DEBE,(a0)	; $01DCDE
	bra.w	loc_01DEBE	; $01DCE4
loc_01DCE8:
	moveq	#$0,d0	; $01DCE8
	move.b	(a1)+,d0	; $01DCEA
	move.w	d0,$36(a0)	; $01DCEC
	move.b	(a1)+,d0	; $01DCF0
	move.w	d0,$38(a0)	; $01DCF2
	move.b	#$4,$7(a0)	; $01DCF6
	move.b	(a1)+,$6(a0)	; $01DCFC
	move.b	(a1)+,$22(a0)	; $01DD00
	move.l	#loc_01DD0A,(a0)	; $01DD04
loc_01DD0A:
	lea	$32(a0),a2	; $01DD0A
	tst.w	$30(a0)	; $01DD0E
	beq.s	loc_01DD20	; $01DD12
	tst.w	(a2)	; $01DD14
	beq.s	loc_01DD20	; $01DD16
	subq.w	#1,$30(a0)	; $01DD18
	beq.w	loc_01DE46	; $01DD1C
loc_01DD20:
	lea	(PLAYER_1).w,a1	; $01DD20
	move.w	(CTRL_1_HELD).w,d1	; $01DD24
	moveq	#$0,d2	; $01DD28
	bsr.s	sub_01DD46	; $01DD2A
	addq.w	#1,a2	; $01DD2C
	lea	(PLAYER_2).w,a1	; $01DD2E
	move.w	(CTRL_2_HELD).w,d1	; $01DD32
	moveq	#$1,d2	; $01DD36
	bsr.s	sub_01DD46	; $01DD38
	tst.b	$3A(a0)	; $01DD3A
	bne.w	loc_01DE46	; $01DD3E
	bra.w	Sprite_OnScreen_Test_01AF78	; $01DD42
sub_01DD46:
	tst.b	(a2)	; $01DD46
	beq.s	loc_01DDA8	; $01DD48
	move.w	$14(a0),d0	; $01DD4A
	sub.w	$36(a0),d0	; $01DD4E
	btst	#$8,d1	; $01DD52
	beq.s	loc_01DD66	; $01DD56
	subq.w	#1,$14(a1)	; $01DD58
	cmp.w	$14(a1),d0	; $01DD5C
	bcs.s	loc_01DD66	; $01DD60
	move.w	d0,$14(a1)	; $01DD62
loc_01DD66:
	add.w	$38(a0),d0	; $01DD66
	btst	#$9,d1	; $01DD6A
	beq.s	loc_01DD7E	; $01DD6E
	addq.w	#1,$14(a1)	; $01DD70
	cmp.w	$14(a1),d0	; $01DD74
	bcc.s	loc_01DD7E	; $01DD78
	move.w	d0,$14(a1)	; $01DD7A
loc_01DD7E:
	andi.w	#$70,d1	; $01DD7E
	beq.w	locret_01DE44	; $01DD82
	clr.b	(a2)	; $01DD86
	move.b	#$3C,$2(a2)	; $01DD88
	bclr	d2,($FFFFF7C7).w	; $01DD8E
	andi.b	#$FE,$2E(a1)	; $01DD92
	btst	#$6,$2C(a0)	; $01DD98
	bne.s	locret_01DDA6	; $01DD9E
	move.b	#$1,$3A(a0)	; $01DDA0
locret_01DDA6:
	rts	; $01DDA6
loc_01DDA8:
	tst.b	$2(a2)	; $01DDA8
	beq.s	loc_01DDB4	; $01DDAC
	subq.b	#1,$2(a2)	; $01DDAE
	rts	; $01DDB2
loc_01DDB4:
	moveq	#$0,d1	; $01DDB4
	move.b	$6(a0),d1	; $01DDB6
	move.w	$14(a0),d0	; $01DDBA
	sub.w	d1,d0	; $01DDBE
	move.w	$14(a1),d2	; $01DDC0
	cmp.w	d0,d2	; $01DDC4
	bcs.s	locret_01DE44	; $01DDC6
	add.w	d1,d0	; $01DDC8
	add.w	d1,d0	; $01DDCA
	cmp.w	d0,d2	; $01DDCC
	bcc.s	locret_01DE44	; $01DDCE
	move.w	$10(a0),d0	; $01DDD0
	addi.w	#$14,d0	; $01DDD4
	cmp.w	$10(a1),d0	; $01DDD8
	bcc.s	locret_01DE44	; $01DDDC
	addi.w	#$10,d0	; $01DDDE
	cmp.w	$10(a1),d0	; $01DDE2
	bcs.s	locret_01DE44	; $01DDE6
	cmpi.b	#$4,$5(a1)	; $01DDE8
	bcc.s	locret_01DE44	; $01DDEE
	tst.b	$2E(a1)	; $01DDF0
	bne.s	locret_01DE44	; $01DDF4
	move.w	$14(a0),d0	; $01DDF6
	sub.w	$36(a0),d0	; $01DDFA
	cmp.w	$14(a1),d0	; $01DDFE
	bcs.s	loc_01DE08	; $01DE02
	move.w	d0,$14(a1)	; $01DE04
loc_01DE08:
	add.w	$38(a0),d0	; $01DE08
	cmp.w	$14(a1),d0	; $01DE0C
	bcc.s	loc_01DE16	; $01DE10
	move.w	d0,$14(a1)	; $01DE12
loc_01DE16:
	clr.w	$18(a1)	; $01DE16
	clr.w	$1A(a1)	; $01DE1A
	move.w	$10(a0),d0	; $01DE1E
	addi.w	#$14,d0	; $01DE22
	move.w	d0,$10(a1)	; $01DE26
	bclr	#$0,$2A(a1)	; $01DE2A
	move.b	#$11,$20(a1)	; $01DE30
	move.b	#$1,$2E(a1)	; $01DE36
	bset	d2,($FFFFF7C7).w	; $01DE3C
	move.b	#$1,(a2)	; $01DE40
locret_01DE44:
	rts	; $01DE44
loc_01DE46:
	tst.b	$32(a0)	; $01DE46
	beq.s	loc_01DE52	; $01DE4A
	andi.b	#$FE,($FFFFB02E).w	; $01DE4C
loc_01DE52:
	tst.b	$33(a0)	; $01DE52
	beq.s	loc_01DE5E	; $01DE56
	andi.b	#$FE,($FFFFB078).w	; $01DE58
loc_01DE5E:
	clr.b	($FFFFF7C7).w	; $01DE5E
	clr.w	$32(a0)	; $01DE62
	move.l	#loc_01DE98,(a0)	; $01DE66
	move.b	#$3,$22(a0)	; $01DE6C
	move.w	#$400,$18(a0)	; $01DE72
	move.w	#$0,$1A(a0)	; $01DE78
	lea	(word_01E062).l,a4	; $01DE7E
	lea	(byte_01E04A).l,a2	; $01DE84
	moveq	#$0,d1	; $01DE8A
	move.b	$6(a0),d1	; $01DE8C
	lsr.w	#2,d1	; $01DE90
	subq.w	#1,d1	; $01DE92
	bsr.w	sub_01E0E2	; $01DE94
loc_01DE98:
	tst.b	$3F(a0)	; $01DE98
	beq.s	loc_01DEA4	; $01DE9C
	subq.b	#1,$3F(a0)	; $01DE9E
	bra.s	loc_01DEB0	; $01DEA2
loc_01DEA4:
	jsr	(MoveSprite2_01A5A4).l	; $01DEA4
	addi.w	#$8,$1A(a0)	; $01DEAA
loc_01DEB0:
	tst.b	$4(a0)	; $01DEB0
	bpl.w	loc_01DB0A	; $01DEB4
	jmp	(Draw_Sprite_01A5CE).l	; $01DEB8
loc_01DEBE:
	lea	$32(a0),a2	; $01DEBE
	tst.w	$30(a0)	; $01DEC2
	beq.s	loc_01DED4	; $01DEC6
	tst.w	(a2)	; $01DEC8
	beq.s	loc_01DED4	; $01DECA
	subq.w	#1,$30(a0)	; $01DECC
	beq.w	loc_01DFF4	; $01DED0
loc_01DED4:
	lea	(PLAYER_1).w,a1	; $01DED4
	move.w	(CTRL_1_HELD).w,d1	; $01DED8
	moveq	#$0,d2	; $01DEDC
	bsr.s	sub_01DEFA	; $01DEDE
	addq.w	#1,a2	; $01DEE0
	lea	(PLAYER_2).w,a1	; $01DEE2
	move.w	(CTRL_2_HELD).w,d1	; $01DEE6
	moveq	#$1,d2	; $01DEEA
	bsr.s	sub_01DEFA	; $01DEEC
	tst.b	$3A(a0)	; $01DEEE
	bne.w	loc_01DFF4	; $01DEF2
	bra.w	Sprite_OnScreen_Test_01AF78	; $01DEF6
sub_01DEFA:
	tst.b	(a2)	; $01DEFA
	beq.s	loc_01DF5C	; $01DEFC
	move.w	$10(a0),d0	; $01DEFE
	sub.w	$36(a0),d0	; $01DF02
	btst	#$A,d1	; $01DF06
	beq.s	loc_01DF1A	; $01DF0A
	subq.w	#1,$10(a1)	; $01DF0C
	cmp.w	$10(a1),d0	; $01DF10
	bcs.s	loc_01DF1A	; $01DF14
	move.w	d0,$10(a1)	; $01DF16
loc_01DF1A:
	add.w	$38(a0),d0	; $01DF1A
	btst	#$B,d1	; $01DF1E
	beq.s	loc_01DF32	; $01DF22
	addq.w	#1,$10(a1)	; $01DF24
	cmp.w	$10(a1),d0	; $01DF28
	bcc.s	loc_01DF32	; $01DF2C
	move.w	d0,$10(a1)	; $01DF2E
loc_01DF32:
	andi.w	#$70,d1	; $01DF32
	beq.w	locret_01DFF2	; $01DF36
	clr.b	(a2)	; $01DF3A
	move.b	#$3C,$2(a2)	; $01DF3C
	bclr	d2,($FFFFF7C7).w	; $01DF42
	andi.b	#$FE,$2E(a1)	; $01DF46
	btst	#$6,$2C(a0)	; $01DF4C
	bne.s	locret_01DF5A	; $01DF52
	move.b	#$1,$3A(a0)	; $01DF54
locret_01DF5A:
	rts	; $01DF5A
loc_01DF5C:
	tst.b	$2(a2)	; $01DF5C
	beq.s	loc_01DF68	; $01DF60
	subq.b	#1,$2(a2)	; $01DF62
	rts	; $01DF66
loc_01DF68:
	moveq	#$0,d1	; $01DF68
	move.b	$7(a0),d1	; $01DF6A
	move.w	$10(a0),d0	; $01DF6E
	sub.w	d1,d0	; $01DF72
	move.w	$10(a1),d2	; $01DF74
	cmp.w	d0,d2	; $01DF78
	bcs.s	locret_01DFF2	; $01DF7A
	add.w	d1,d0	; $01DF7C
	add.w	d1,d0	; $01DF7E
	cmp.w	d0,d2	; $01DF80
	bcc.s	locret_01DFF2	; $01DF82
	move.w	$14(a0),d0	; $01DF84
	subi.w	#$14,d0	; $01DF88
	cmp.w	$14(a1),d0	; $01DF8C
	bcc.s	locret_01DFF2	; $01DF90
	addi.w	#$10,d0	; $01DF92
	cmp.w	$14(a1),d0	; $01DF96
	bcs.s	locret_01DFF2	; $01DF9A
	cmpi.b	#$4,$5(a1)	; $01DF9C
	bcc.s	locret_01DFF2	; $01DFA2
	tst.b	$2E(a1)	; $01DFA4
	bne.s	locret_01DFF2	; $01DFA8
	move.w	$10(a0),d0	; $01DFAA
	sub.w	$36(a0),d0	; $01DFAE
	cmp.w	$10(a1),d0	; $01DFB2
	bcs.s	loc_01DFBC	; $01DFB6
	move.w	d0,$10(a1)	; $01DFB8
loc_01DFBC:
	add.w	$38(a0),d0	; $01DFBC
	cmp.w	$10(a1),d0	; $01DFC0
	bcc.s	loc_01DFCA	; $01DFC4
	move.w	d0,$10(a1)	; $01DFC6
loc_01DFCA:
	clr.w	$18(a1)	; $01DFCA
	clr.w	$1A(a1)	; $01DFCE
	move.w	$14(a0),d0	; $01DFD2
	subi.w	#$14,d0	; $01DFD6
	move.w	d0,$14(a1)	; $01DFDA
	move.b	#$14,$20(a1)	; $01DFDE
	move.b	#$1,$2E(a1)	; $01DFE4
	bset	d2,($FFFFF7C7).w	; $01DFEA
	move.b	#$1,(a2)	; $01DFEE
locret_01DFF2:
	rts	; $01DFF2
loc_01DFF4:
	tst.b	$32(a0)	; $01DFF4
	beq.s	loc_01E000	; $01DFF8
	andi.b	#$FE,($FFFFB02E).w	; $01DFFA

 if * <> $1E000
  fatal "Section size changed: General/Objects/Objects_01C000.asm"
 endif
