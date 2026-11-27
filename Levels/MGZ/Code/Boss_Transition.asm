; ROM $016ACA-$016C36 (end exclusive)
 if * <> $16ACA
  fatal "Section start moved: Levels/MGZ/Code/Boss_Transition.asm"
 endif

Obj_MGZ2_BossTransition:
	cmpi.w	#$2,(PLAYER_MODE).w	; $016ACA
	beq.w	loc_016BC2	; $016AD0
	move.w	(CAMERA_X_POS).w,d0	; $016AD4
	addi.w	#$40,d0	; $016AD8
	move.w	d0,$10(a0)	; $016ADC
	move.w	(CAMERA_Y_POS).w,d0	; $016AE0
	addi.w	#$100,d0	; $016AE4
	move.w	d0,$14(a0)	; $016AE8
	lea	(PLAYER_2).w,a1	; $016AEC
	tst.b	$4(a1)	; $016AF0
	bmi.s	loc_016B1A	; $016AF4
	move.w	$10(a0),$10(a1)	; $016AF6
	move.w	$14(a0),$14(a1)	; $016AFC
	subq.w	#1,$14(a1)	; $016B02
	move.l	#$140EC,(PLAYER_2).w	; $016B06
	move.w	#$12,(TAILS_CPU_ROUTINE).w	; $016B0E
	move.w	#$0,(FLYING_CARRYING_SONIC_FLAG).w	; $016B14
loc_016B1A:
	move.w	#$168,$30(a0)	; $016B1A
	move.l	#loc_016B26,(a0)	; $016B20
loc_016B26:
	subq.w	#1,$30(a0)	; $016B26
	bne.s	loc_016B32	; $016B2A
	move.l	#loc_016B32,(a0)	; $016B2C
loc_016B32:
	tst.b	(FLYING_CARRYING_SONIC_FLAG).w	; $016B32
	bne.s	loc_016B76	; $016B36
	lea	(PLAYER_1).w,a1	; $016B38
	move.w	$14(a0),d0	; $016B3C
	cmp.w	$14(a1),d0	; $016B40
	bcc.s	loc_016B76	; $016B44
	move.w	d0,$14(a1)	; $016B46
	move.w	#$0,$18(a1)	; $016B4A
	move.w	#$0,$1A(a1)	; $016B50
	move.w	#$0,$1C(a1)	; $016B56
	move.b	#$0,$3D(a1)	; $016B5C
	cmpi.w	#$14,(TAILS_CPU_ROUTINE).w	; $016B62
	bcs.s	loc_016B70	; $016B68
	move.w	$10(a1),$10(a0)	; $016B6A
loc_016B70:
	move.b	#$2,$5(a1)	; $016B70
loc_016B76:
	tst.b	($FFFFB004).w	; $016B76
	bmi.s	locret_016BC0	; $016B7A
	cmpi.b	#$2,($FFFFB005).w	; $016B7C
	bne.s	locret_016BC0	; $016B82
	lea	(PLAYER_2).w,a1	; $016B84
	move.w	$14(a0),d0	; $016B88
	cmp.w	$14(a1),d0	; $016B8C
	bcc.s	locret_016BC0	; $016B90
	move.w	#$12,(TAILS_CPU_ROUTINE).w	; $016B92
	tst.w	$30(a0)	; $016B98
	bne.s	locret_016BC0	; $016B9C
	move.w	d0,$14(a1)	; $016B9E
	move.b	#$2,$5(a1)	; $016BA2
	move.b	#$0,$2E(a1)	; $016BA8
	move.b	#$0,$3D(a1)	; $016BAE
	move.w	$10(a0),$10(a1)	; $016BB4
	move.w	#$14,(TAILS_CPU_ROUTINE).w	; $016BBA
locret_016BC0:
	rts	; $016BC0
loc_016BC2:
	move.w	(CAMERA_X_POS).w,d0	; $016BC2
	addi.w	#$40,d0	; $016BC6
	move.w	d0,$10(a0)	; $016BCA
	move.w	(CAMERA_Y_POS).w,d0	; $016BCE
	addi.w	#$100,d0	; $016BD2
	move.w	d0,$14(a0)	; $016BD6
	move.w	#$168,$30(a0)	; $016BDA
	move.l	#loc_016BE6,(a0)	; $016BE0
loc_016BE6:
	subq.w	#1,$30(a0)	; $016BE6
	bne.s	loc_016BFC	; $016BEA
	move.l	#loc_016BFC,(a0)	; $016BEC
	lea	(PLAYER_1).w,a1	; $016BF2
	move.w	$10(a0),$10(a1)	; $016BF6
loc_016BFC:
	lea	(PLAYER_1).w,a1	; $016BFC
	move.w	$14(a0),d0	; $016C00
	cmp.w	$14(a1),d0	; $016C04
	bcc.s	locret_016C34	; $016C08
	move.w	d0,$14(a1)	; $016C0A
	addq.w	#8,$14(a1)	; $016C0E
	tst.w	$30(a0)	; $016C12
	bne.s	locret_016C34	; $016C16
	move.w	d0,$14(a1)	; $016C18
	move.b	#$2,$5(a1)	; $016C1C
	move.b	#$0,$2E(a1)	; $016C22
	move.b	#$0,$3D(a1)	; $016C28
	move.w	#$1A,(TAILS_CPU_ROUTINE).w	; $016C2E
locret_016C34:
	rts	; $016C34

 if * <> $16C36
  fatal "Section size changed: Levels/MGZ/Code/Boss_Transition.asm"
 endif
