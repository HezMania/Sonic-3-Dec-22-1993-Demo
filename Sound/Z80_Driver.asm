; Sonic 3 demo Z80 driver. ROM 00E6000h; loaded at Z80 RAM 00000h.
; Decoded entry/control-flow paths; unclassified bytes retained as db.
 cpu z80
 page 0
 org 0
Z80_Entry:
 di ; 00000h
 di ; 00001h
 im 1 ; 00002h
z0004:
 jp z0089 ; 00004h
 db 000h ; 00007h data
Z80_ReadPointer:
 ld hl,(z0015) ; 00008h
 ld b,000h ; 0000Bh
 add hl,bc ; 0000Dh
 ex af,af' ; 0000Eh
 ld a,(hl) ; 0000Fh
 inc hl ; 00010h
 ld h,(hl) ; 00011h
 ld l,a ; 00012h
 ex af,af' ; 00013h
 ret ; 00014h
z0015:
 db 000h,013h,000h ; 00015h data
Z80_ReadIndexedPointer:
 ld c,a ; 00018h
z0019:
 ld b,000h ; 00019h
 add hl,bc ; 0001Bh
 add hl,bc ; 0001Ch
 nop ; 0001Dh
 nop ; 0001Eh
 nop ; 0001Fh
z0020:
 ld a,(hl) ; 00020h
 inc hl ; 00021h
 ld h,(hl) ; 00022h
 ld l,a ; 00023h
 ret ; 00024h
 db 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 00025h data
z0030:
 db 000h,000h,000h,000h,000h,000h,000h,000h ; 00030h data
Z80_Interrupt:
 di ; 00038h
 push af ; 00039h
 push iy ; 0003Ah
 exx ; 0003Ch
z003D:
 ld a,r ; 0003Dh
 ld (01C17h),a ; 0003Fh
 call z0121 ; 00042h
 ld a,(01C02h) ; 00045h
 or a ; 00048h
 jr z,z005D ; 00049h
 ld a,(01C04h) ; 0004Bh
 or a ; 0004Eh
 jr nz,z0059 ; 0004Fh
 ld a,006h ; 00051h
 ld (01C04h),a ; 00053h
 jp z003D ; 00056h
z0059:
 dec a ; 00059h
 ld (01C04h),a ; 0005Ah
z005D:
 xor a ; 0005Dh
 ld (01C21h),a ; 0005Eh
 ld a,(01C30h) ; 00061h
 and 07Fh ; 00064h
 ld c,a ; 00066h
 ld b,000h ; 00067h
 ld hl,z00DC ; 00069h
 add hl,bc ; 0006Ch
 ld a,(hl) ; 0006Dh
 ld hl,06000h ; 0006Eh
 ld (hl),a ; 00071h
 rrca ; 00072h
 ld (hl),a ; 00073h
 rrca ; 00074h
 ld (hl),a ; 00075h
 rrca ; 00076h
 ld (hl),a ; 00077h
 rrca ; 00078h
 ld (hl),a ; 00079h
 rrca ; 0007Ah
 ld (hl),a ; 0007Bh
 rrca ; 0007Ch
 ld (hl),a ; 0007Dh
 rrca ; 0007Eh
 ld (hl),a ; 0007Fh
 xor a ; 00080h
 ld (hl),a ; 00081h
 exx ; 00082h
 pop iy ; 00083h
 pop af ; 00085h
 ld b,001h ; 00086h
 ret ; 00088h
z0089:
 ld sp,02000h ; 00089h
 ld c,000h ; 0008Ch
z008E:
 ld b,000h ; 0008Eh
z0090:
 djnz z0090 ; 00090h
 dec c ; 00092h
 jr z,z008E ; 00093h
 call z0929 ; 00095h
 ld a,080h ; 00098h
 ld a,006h ; 0009Ah
 ld (01C3Eh),a ; 0009Ch
 xor a ; 0009Fh
 ld (01C27h),a ; 000A0h
 ld (01C30h),a ; 000A3h
 ld (01C3Fh),a ; 000A6h
 ld (01C28h),a ; 000A9h
 ld a,005h ; 000ACh
 ld (01C04h),a ; 000AEh
 ei ; 000B1h
 jp z1062 ; 000B2h
z00B5:
 bit 7,(ix+01h) ; 000B5h
 ret nz ; 000B9h
 bit 2,(ix+00h) ; 000BAh
 ret nz ; 000BEh
 add a,(ix+01h) ; 000BFh
 bit 2,(ix+01h) ; 000C2h
 jr nz,z00D1 ; 000C6h
z00C8:
 ld (04000h),a ; 000C8h
 nop ; 000CBh
 ld a,c ; 000CCh
 ld (04001h),a ; 000CDh
 ret ; 000D0h
z00D1:
 sub 004h ; 000D1h
z00D3:
 ld (04002h),a ; 000D3h
 nop ; 000D6h
 ld a,c ; 000D7h
 ld (04003h),a ; 000D8h
 ret ; 000DBh
z00DC:
 db 01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch ; 000DCh data
 db 01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Ch,01Dh,01Dh,01Dh,01Dh,01Dh ; 000ECh data
 db 01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Dh,01Eh,01Eh,01Eh,01Eh,01Eh ; 000FCh data
 db 01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh,01Eh ; 0010Ch data
 db 01Eh,01Eh,01Eh,01Eh,01Eh ; 0011Ch data
z0121:
 call z07E8 ; 00121h
 call z01A2 ; 00124h
z0127:
 call z09B1 ; 00127h
 call z0862 ; 0012Ah
 call z08C6 ; 0012Dh
 ld a,(01C16h) ; 00130h
 cp 029h ; 00133h
 jr nz,z014F ; 00135h
 ld a,(01C0Ah) ; 00137h
 cp 02Ah ; 0013Ah
 jr z,z0142 ; 0013Ch
 cp 032h ; 0013Eh
 jr c,z0146 ; 00140h
z0142:
 xor a ; 00142h
 ld (01C0Ah),a ; 00143h
z0146:
 xor a ; 00146h
 ld (01C0Bh),a ; 00147h
 ld (01C0Ch),a ; 0014Ah
 jr z016E ; 0014Dh
z014F:
 ld a,(01C16h) ; 0014Fh
 cp 0FFh ; 00152h
 jr z,z016E ; 00154h
 ld hl,01C0Ah ; 00156h
 ld e,(hl) ; 00159h
 inc hl ; 0015Ah
 ld d,(hl) ; 0015Bh
 inc hl ; 0015Ch
 ld a,(hl) ; 0015Dh
 or d ; 0015Eh
 or e ; 0015Fh
 jr z,z016E ; 00160h
 call z09C7 ; 00162h
 call z04DF ; 00165h
 call z04DF ; 00168h
 call z04DF ; 0016Bh
z016E:
 ld hl,06000h ; 0016Eh
 ld a,(01C3Eh) ; 00171h
 ld (hl),a ; 00174h
 rra ; 00175h
 ld (hl),a ; 00176h
 rra ; 00177h
 ld (hl),a ; 00178h
 rra ; 00179h
 ld (hl),a ; 0017Ah
 xor a ; 0017Bh
 ld d,001h ; 0017Ch
 ld (hl),d ; 0017Eh
 ld (hl),a ; 0017Fh
 ld (hl),a ; 00180h
 ld (hl),a ; 00181h
 ld (hl),a ; 00182h
 xor a ; 00183h
 ld (01C19h),a ; 00184h
 ld a,(01C16h) ; 00187h
 cp 0FFh ; 0018Ah
 call z,z0A05 ; 0018Ch
 ld ix,01C40h ; 0018Fh
 bit 7,(ix+00h) ; 00193h
 call nz,z0B7A ; 00197h
 ld b,008h ; 0019Ah
 ld ix,01C70h ; 0019Ch
 jr z01BC ; 001A0h
z01A2:
 ld a,001h ; 001A2h
 ld (01C19h),a ; 001A4h
 ld hl,06000h ; 001A7h
 xor a ; 001AAh
 ld e,001h ; 001ABh
 ld (hl),e ; 001ADh
 ld (hl),e ; 001AEh
 ld (hl),e ; 001AFh
z01B0:
 ld (hl),e ; 001B0h
 ld (hl),e ; 001B1h
 ld (hl),a ; 001B2h
 ld (hl),a ; 001B3h
 ld (hl),a ; 001B4h
 ld (hl),a ; 001B5h
 ld ix,01DF0h ; 001B6h
 ld b,007h ; 001BAh
z01BC:
 push bc ; 001BCh
 bit 7,(ix+00h) ; 001BDh
 call nz,z01E6 ; 001C1h
 ld de,z0030 ; 001C4h
 add ix,de ; 001C7h
 pop bc ; 001C9h
 djnz z01BC ; 001CAh
 ld a,(01C08h) ; 001CCh
 or a ; 001CFh
 ret z ; 001D0h
 ld a,(01C2Fh) ; 001D1h
 or a ; 001D4h
 jp nz,z01E1 ; 001D5h
 ld a,(01C08h) ; 001D8h
 ld (01C2Fh),a ; 001DBh
 jp z0127 ; 001DEh
z01E1:
 dec a ; 001E1h
 ld (01C2Fh),a ; 001E2h
 ret ; 001E5h
z01E6:
 bit 7,(ix+01h) ; 001E6h
 jp nz,z0F9C ; 001EAh
 call z0337 ; 001EDh
 jr nz,z0209 ; 001F0h
 call z0274 ; 001F2h
 bit 4,(ix+00h) ; 001F5h
 ret nz ; 001F9h
 call z039B ; 001FAh
 call z046C ; 001FDh
 call z03C6 ; 00200h
 call z0228 ; 00203h
 jp z033F ; 00206h
z0209:
 bit 4,(ix+00h) ; 00209h
 ret nz ; 0020Dh
 call z036A ; 0020Eh
 ld a,(ix+01Eh) ; 00211h
 or a ; 00214h
 jr z,z021D ; 00215h
 dec (ix+01Eh) ; 00217h
 jp z,z0358 ; 0021Ah
z021D:
 call z046C ; 0021Dh
 bit 6,(ix+00h) ; 00220h
 ret nz ; 00224h
 call z03C6 ; 00225h
z0228:
 bit 2,(ix+00h) ; 00228h
 ret nz ; 0022Ch
 bit 0,(ix+00h) ; 0022Dh
 jp nz,z0241 ; 00231h
z0234:
 ld a,0A4h ; 00234h
 ld c,h ; 00236h
 call z00B5 ; 00237h
 ld a,0A0h ; 0023Ah
 ld c,l ; 0023Ch
 call z00B5 ; 0023Dh
 ret ; 00240h
z0241:
 ld a,(ix+01h) ; 00241h
 cp 002h ; 00244h
 jr nz,z0234 ; 00246h
 ld b,004h ; 00248h
 ld hl,z026F ; 0024Ah
z024D:
 push bc ; 0024Dh
 ld a,(hl) ; 0024Eh
 inc hl ; 0024Fh
 push hl ; 00250h
 ex de,hl ; 00251h
 ld c,(hl) ; 00252h
 inc hl ; 00253h
 ld b,(hl) ; 00254h
 inc hl ; 00255h
 ex de,hl ; 00256h
 ld l,(ix+0Dh) ; 00257h
 ld h,(ix+0Eh) ; 0025Ah
 add hl,bc ; 0025Dh
 push af ; 0025Eh
 ld c,h ; 0025Fh
 call z00C8 ; 00260h
 pop af ; 00263h
 sub 004h ; 00264h
 ld c,l ; 00266h
 call z00C8 ; 00267h
 pop hl ; 0026Ah
 pop bc ; 0026Bh
 djnz z024D ; 0026Ch
 ret ; 0026Eh
z026F:
 db 0ADh,0AEh,0ACh,0A6h ; 0026Fh data
z0273:
 ret ; 00273h
z0274:
 ld e,(ix+03h) ; 00274h
 ld d,(ix+04h) ; 00277h
 res 1,(ix+00h) ; 0027Ah
 res 4,(ix+00h) ; 0027Eh
z0282:
 ld a,(de) ; 00282h
 inc de ; 00283h
 cp 0E0h ; 00284h
 jp nc,z0BCF ; 00286h
 ex af,af' ; 00289h
 call z0358 ; 0028Ah
 ex af,af' ; 0028Dh
 bit 3,(ix+00h) ; 0028Eh
 jp nz,z02E5 ; 00292h
 or a ; 00295h
 jp p,z0305 ; 00296h
 sub 081h ; 00299h
 jp p,z02A3 ; 0029Bh
 call z1044 ; 0029Eh
 jr z02D1 ; 002A1h
z02A3:
 add a,(ix+05h) ; 002A3h
 ld hl,z0A88 ; 002A6h
 push af ; 002A9h
 rst 018h ; 002AAh
 pop af ; 002ABh
 bit 7,(ix+01h) ; 002ACh
 jr nz,z02CB ; 002B0h
 push de ; 002B2h
 ld d,008h ; 002B3h
 ld e,00Ch ; 002B5h
 ex af,af' ; 002B7h
 xor a ; 002B8h
z02B9:
 ex af,af' ; 002B9h
 sub e ; 002BAh
 jr c,z02C2 ; 002BBh
 ex af,af' ; 002BDh
 add a,d ; 002BEh
 jr z02B9 ; 002BFh
 ex af,af' ; 002C1h
z02C2:
 add a,e ; 002C2h
 ld hl,z0B30 ; 002C3h
 rst 018h ; 002C6h
 ex af,af' ; 002C7h
 or h ; 002C8h
 ld h,a ; 002C9h
 pop de ; 002CAh
z02CB:
 ld (ix+0Dh),l ; 002CBh
 ld (ix+0Eh),h ; 002CEh
z02D1:
 ld a,(de) ; 002D1h
 or a ; 002D2h
 jp p,z0304 ; 002D3h
 ld a,(ix+0Ch) ; 002D6h
 ld (ix+0Bh),a ; 002D9h
 jr z030B ; 002DCh
 ld a,(de) ; 002DEh
 inc de ; 002DFh
 ld (ix+011h),a ; 002E0h
 jr z0303 ; 002E3h
z02E5:
 ld h,a ; 002E5h
 ld a,(de) ; 002E6h
 inc de ; 002E7h
 ld l,a ; 002E8h
 or h ; 002E9h
 jr z,z02F8 ; 002EAh
 ld a,(ix+05h) ; 002ECh
 ld b,000h ; 002EFh
 or a ; 002F1h
 jp p,z02F6 ; 002F2h
 dec b ; 002F5h
z02F6:
 ld c,a ; 002F6h
 add hl,bc ; 002F7h
z02F8:
 ld (ix+0Dh),l ; 002F8h
 ld (ix+0Eh),h ; 002FBh
 ld a,(de) ; 002FEh
 inc de ; 002FFh
 ld (ix+011h),a ; 00300h
z0303:
 ld a,(de) ; 00303h
z0304:
 inc de ; 00304h
z0305:
 call z032D ; 00305h
 ld (ix+0Ch),a ; 00308h
z030B:
 ld (ix+03h),e ; 0030Bh
 ld (ix+04h),d ; 0030Eh
 ld a,(ix+0Ch) ; 00311h
 ld (ix+0Bh),a ; 00314h
 bit 1,(ix+00h) ; 00317h
 ret nz ; 0031Bh
 xor a ; 0031Ch
 ld (ix+025h),a ; 0031Dh
 ld (ix+022h),a ; 00320h
 ld (ix+017h),a ; 00323h
 ld a,(ix+01Fh) ; 00326h
 ld (ix+01Eh),a ; 00329h
 ret ; 0032Ch
z032D:
 ld b,(ix+02h) ; 0032Dh
 dec b ; 00330h
 ret z ; 00331h
 ld c,a ; 00332h
z0333:
 add a,c ; 00333h
 djnz z0333 ; 00334h
 ret ; 00336h
z0337:
 ld a,(ix+0Bh) ; 00337h
 dec a ; 0033Ah
 ld (ix+0Bh),a ; 0033Bh
 ret ; 0033Eh
z033F:
 ld a,(ix+0Dh) ; 0033Fh
 or (ix+0Eh) ; 00342h
 ret z ; 00345h
 ld a,(ix+00h) ; 00346h
 and 006h ; 00349h
 ret nz ; 0034Bh
 ld a,(ix+01h) ; 0034Ch
 or 0F0h ; 0034Fh
 ld c,a ; 00351h
 ld a,028h ; 00352h
 call z00C8 ; 00354h
 ret ; 00357h
z0358:
 ld a,(ix+00h) ; 00358h
 and 006h ; 0035Bh
 ret nz ; 0035Dh
z035E:
 ld c,(ix+01h) ; 0035Eh
 bit 7,c ; 00361h
 ret nz ; 00363h
z0364:
 ld a,028h ; 00364h
 call z00C8 ; 00366h
 ret ; 00369h
z036A:
 ld a,(ix+018h) ; 0036Ah
 or a ; 0036Dh
 ret z ; 0036Eh
 ret m ; 0036Fh
 dec a ; 00370h
 ld c,00Ah ; 00371h
 rst 008h ; 00373h
 rst 018h ; 00374h
 call z1012 ; 00375h
 ld h,(ix+01Dh) ; 00378h
 ld l,(ix+01Ch) ; 0037Bh
 ld de,z04AE ; 0037Eh
 ld b,004h ; 00381h
 ld c,(ix+019h) ; 00383h
z0386:
 push af ; 00386h
 sra c ; 00387h
 push bc ; 00389h
 jr nc,z0394 ; 0038Ah
 add a,(hl) ; 0038Ch
 and 07Fh ; 0038Dh
 ld c,a ; 0038Fh
 ld a,(de) ; 00390h
 call z00B5 ; 00391h
z0394:
 pop bc ; 00394h
 inc de ; 00395h
 inc hl ; 00396h
 pop af ; 00397h
 djnz z0386 ; 00398h
 ret ; 0039Ah
z039B:
 bit 7,(ix+07h) ; 0039Bh
 ret z ; 0039Fh
 bit 1,(ix+00h) ; 003A0h
 ret nz ; 003A4h
 ld e,(ix+020h) ; 003A5h
 ld d,(ix+021h) ; 003A8h
 push ix ; 003ABh
 pop hl ; 003ADh
 ld b,000h ; 003AEh
 ld c,024h ; 003B0h
 add hl,bc ; 003B2h
 ex de,hl ; 003B3h
 ldi ; 003B4h
 ldi ; 003B6h
 ldi ; 003B8h
 ld a,(hl) ; 003BAh
 srl a ; 003BBh
 ld (de),a ; 003BDh
 xor a ; 003BEh
 ld (ix+022h),a ; 003BFh
 ld (ix+023h),a ; 003C2h
 ret ; 003C5h
z03C6:
 ld a,(ix+07h) ; 003C6h
 or a ; 003C9h
 ret z ; 003CAh
 cp 080h ; 003CBh
 jr nz,z0417 ; 003CDh
 dec (ix+024h) ; 003CFh
 ret nz ; 003D2h
 inc (ix+024h) ; 003D3h
 push hl ; 003D6h
 ld l,(ix+022h) ; 003D7h
 ld h,(ix+023h) ; 003DAh
 ld e,(ix+020h) ; 003DDh
 ld d,(ix+021h) ; 003E0h
 push de ; 003E3h
 pop iy ; 003E4h
 dec (ix+025h) ; 003E6h
 jr nz,z0402 ; 003E9h
 ld a,(iy+01h) ; 003EBh
 ld (ix+025h),a ; 003EEh
 ld a,(ix+026h) ; 003F1h
 ld c,a ; 003F4h
 and 080h ; 003F5h
 rlca ; 003F7h
 neg ; 003F8h
 ld b,a ; 003FAh
 add hl,bc ; 003FBh
 ld (ix+022h),l ; 003FCh
 ld (ix+023h),h ; 003FFh
z0402:
 pop bc ; 00402h
 add hl,bc ; 00403h
 dec (ix+027h) ; 00404h
 ret nz ; 00407h
 ld a,(iy+03h) ; 00408h
 ld (ix+027h),a ; 0040Bh
 ld a,(ix+026h) ; 0040Eh
 neg ; 00411h
 ld (ix+026h),a ; 00413h
 ret ; 00416h
z0417:
 dec a ; 00417h
 ex de,hl ; 00418h
 ld c,008h ; 00419h
 rst 008h ; 0041Bh
 rst 018h ; 0041Ch
 jr z0422 ; 0041Dh
z041F:
 ld (ix+025h),a ; 0041Fh
z0422:
 push hl ; 00422h
 ld c,(ix+025h) ; 00423h
 ld b,000h ; 00426h
 add hl,bc ; 00428h
 ld a,(hl) ; 00429h
 pop hl ; 0042Ah
 bit 7,a ; 0042Bh
 jp z,z045D ; 0042Dh
 cp 082h ; 00430h
 jr z,z0446 ; 00432h
 cp 080h ; 00434h
 jr z,z044A ; 00436h
 cp 084h ; 00438h
 jr z,z044D ; 0043Ah
 ld h,0FFh ; 0043Ch
 jr nc,z045F ; 0043Eh
 set 6,(ix+00h) ; 00440h
 pop hl ; 00444h
 ret ; 00445h
z0446:
 inc bc ; 00446h
 ld a,(bc) ; 00447h
 jr z041F ; 00448h
z044A:
 xor a ; 0044Ah
 jr z041F ; 0044Bh
z044D:
 inc bc ; 0044Dh
 ld a,(bc) ; 0044Eh
 add a,(ix+022h) ; 0044Fh
 ld (ix+022h),a ; 00452h
 inc (ix+025h) ; 00455h
 inc (ix+025h) ; 00458h
 jr z0422 ; 0045Bh
z045D:
 ld h,000h ; 0045Dh
z045F:
 ld l,a ; 0045Fh
 ld b,(ix+022h) ; 00460h
 inc b ; 00463h
 ex de,hl ; 00464h
z0465:
 add hl,de ; 00465h
 djnz z0465 ; 00466h
 inc (ix+025h) ; 00468h
 ret ; 0046Bh
z046C:
 ld h,(ix+0Eh) ; 0046Ch
 ld l,(ix+0Dh) ; 0046Fh
 ld b,000h ; 00472h
 ld a,(ix+010h) ; 00474h
 or a ; 00477h
 jp p,z047D ; 00478h
 ld b,0FFh ; 0047Bh
z047D:
 ld c,a ; 0047Dh
 add hl,bc ; 0047Eh
 ret ; 0047Fh
z0480:
 ld hl,(01C37h) ; 00480h
 ld a,(01C19h) ; 00483h
 or a ; 00486h
 jr z,z048F ; 00487h
 ld l,(ix+02Ah) ; 00489h
 ld h,(ix+02Bh) ; 0048Ch
z048F:
 xor a ; 0048Fh
 or b ; 00490h
 ret z ; 00491h
 ld de,z0019 ; 00492h
z0495:
 add hl,de ; 00495h
 djnz z0495 ; 00496h
 ret ; 00498h
z0499:
 db 0B0h,030h,038h,034h,03Ch,050h,058h,054h,05Ch,060h,068h,064h,06Ch,070h,078h,074h ; 00499h data
 db 07Ch,080h,088h,084h,08Ch ; 004A9h data
z04AE:
 db 040h,048h,044h,04Ch ; 004AEh data
z04B2:
 db 090h,098h,094h,09Ch ; 004B2h data
z04B6:
 ld de,z0499 ; 004B6h
 ld c,(ix+0Ah) ; 004B9h
 ld a,0B4h ; 004BCh
 call z00B5 ; 004BEh
 call z04D7 ; 004C1h
 ld (ix+01Bh),a ; 004C4h
 ld b,014h ; 004C7h
z04C9:
 call z04D7 ; 004C9h
 djnz z04C9 ; 004CCh
 ld (ix+01Ch),l ; 004CEh
 ld (ix+01Dh),h ; 004D1h
 jp z0C9C ; 004D4h
z04D7:
 ld a,(de) ; 004D7h
 inc de ; 004D8h
 ld c,(hl) ; 004D9h
 inc hl ; 004DAh
 call z00B5 ; 004DBh
 ret ; 004DEh
z04DF:
 ld a,(01C05h) ; 004DFh
 ld (01C09h),a ; 004E2h
 ld a,(01C06h) ; 004E5h
 ld (01C05h),a ; 004E8h
 ld a,(01C07h) ; 004EBh
 ld (01C06h),a ; 004EEh
 xor a ; 004F1h
 ld (01C07h),a ; 004F2h
 ld a,(01C09h) ; 004F5h
z04F8:
 cp 0FFh ; 004F8h
 jp z,z09FB ; 004FAh
 cp 033h ; 004FDh
 jp c,z054A ; 004FFh
 cp 0E0h ; 00502h
 jp c,z0699 ; 00504h
 cp 0E1h ; 00507h
 jp c,z0929 ; 00509h
 cp 0E6h ; 0050Ch
 jp nc,z0929 ; 0050Eh
 sub 0E1h ; 00511h
 ld hl,z051C ; 00513h
 rst 018h ; 00516h
 xor a ; 00517h
 ld (01C18h),a ; 00518h
 jp (hl) ; 0051Bh
z051C:
 db 045h,008h,029h,009h,0A1h,009h,026h,005h,045h,008h ; 0051Ch data
z0526:
 ld ix,01DF0h ; 00526h
 ld b,007h ; 0052Ah
 ld a,001h ; 0052Ch
 ld (01C19h),a ; 0052Eh
z0531:
 push bc ; 00531h
 bit 7,(ix+00h) ; 00532h
 call nz,z0545 ; 00536h
 ld de,z0030 ; 00539h
 add ix,de ; 0053Ch
 pop bc ; 0053Eh
 djnz z0531 ; 0053Fh
 call z0680 ; 00541h
 ret ; 00544h
z0545:
 push hl ; 00545h
 push hl ; 00546h
 jp z0C61 ; 00547h
z054A:
 sub 001h ; 0054Ah
 ret m ; 0054Ch
 push af ; 0054Dh
 cp 029h ; 0054Eh
 jp nz,z05CD ; 00550h
 ld a,(01C29h) ; 00553h
 or a ; 00556h
 jp z,z0572 ; 00557h
 xor a ; 0055Ah
 ld (01C0Ah),a ; 0055Bh
 ld (01C0Bh),a ; 0055Eh
 ld (01C0Ch),a ; 00561h
 ld (01C05h),a ; 00564h
 ld (01C06h),a ; 00567h
 ld (01C07h),a ; 0056Ah
 ld (01C09h),a ; 0056Dh
 pop af ; 00570h
 ret ; 00571h
z0572:
 ld a,(01C16h) ; 00572h
 cp 029h ; 00575h
 jp z,z05D0 ; 00577h
 xor a ; 0057Ah
 ld (01C0Ah),a ; 0057Bh
 ld (01C0Bh),a ; 0057Eh
 ld (01C0Ch),a ; 00581h
 ld (01C05h),a ; 00584h
 ld (01C06h),a ; 00587h
 ld (01C07h),a ; 0058Ah
 ld a,(01C3Eh) ; 0058Dh
 ld (01C2Dh),a ; 00590h
 ld a,(01C08h) ; 00593h
 ld (01C2Eh),a ; 00596h
 xor a ; 00599h
 ld (01C08h),a ; 0059Ah
 ld hl,01C40h ; 0059Dh
 ld de,01DF0h ; 005A0h
 ld bc,z01B0 ; 005A3h
 ldir ; 005A6h
 ld hl,01DF0h ; 005A8h
 ld de,z0030 ; 005ABh
 ld b,009h ; 005AEh
z05B0:
 ld a,(hl) ; 005B0h
 and 07Fh ; 005B1h
 set 2,(hl) ; 005B3h
 ld (hl),a ; 005B5h
 add hl,de ; 005B6h
 djnz z05B0 ; 005B7h
 ld a,029h ; 005B9h
 ld (01C16h),a ; 005BBh
 ld a,(01C24h) ; 005BEh
 ld (01C2Ch),a ; 005C1h
 ld hl,(01C37h) ; 005C4h
 ld (01C2Ah),hl ; 005C7h
 jp z05D0 ; 005CAh
z05CD:
 call z0929 ; 005CDh
z05D0:
 pop af ; 005D0h
 push af ; 005D1h
 ld hl,z0B48 ; 005D2h
 add a,l ; 005D5h
 ld l,a ; 005D6h
 adc a,h ; 005D7h
 sub l ; 005D8h
 ld h,a ; 005D9h
 ld (005DEh),hl ; 005DAh
 ld a,(z0B48) ; 005DDh
 ld (01C3Eh),a ; 005E0h
 ld hl,06000h ; 005E3h
 ld (hl),a ; 005E6h
 rra ; 005E7h
 ld (hl),a ; 005E8h
 rra ; 005E9h
 ld (hl),a ; 005EAh
 rra ; 005EBh
 ld (hl),a ; 005ECh
 xor a ; 005EDh
 ld d,001h ; 005EEh
 ld (hl),d ; 005F0h
 ld (hl),a ; 005F1h
 ld (hl),a ; 005F2h
 ld (hl),a ; 005F3h
 ld (hl),a ; 005F4h
 ld a,0B6h ; 005F5h
 ld (04002h),a ; 005F7h
 nop ; 005FAh
 ld a,0C0h ; 005FBh
 ld (04003h),a ; 005FDh
 pop af ; 00600h
 ld c,004h ; 00601h
 rst 008h ; 00603h
 rst 018h ; 00604h
 push hl ; 00605h
 push hl ; 00606h
 rst 020h ; 00607h
 ld (01C37h),hl ; 00608h
 pop hl ; 0060Bh
 pop iy ; 0060Ch
 ld a,(iy+05h) ; 0060Eh
 ld (01C13h),a ; 00611h
 ld (01C24h),a ; 00614h
 ld de,00006h ; 00617h
 add hl,de ; 0061Ah
 ld (01C33h),hl ; 0061Bh
 ld hl,z0685 ; 0061Eh
 ld (01C35h),hl ; 00621h
 ld de,01C40h ; 00624h
 ld b,(iy+02h) ; 00627h
 ld a,(iy+04h) ; 0062Ah
z062D:
 push bc ; 0062Dh
 ld hl,(01C35h) ; 0062Eh
 ldi ; 00631h
 ldi ; 00633h
 ld (de),a ; 00635h
 inc de ; 00636h
 ld (01C35h),hl ; 00637h
 ld hl,(01C33h) ; 0063Ah
 ldi ; 0063Dh
 ldi ; 0063Fh
 ldi ; 00641h
 ldi ; 00643h
 ld (01C33h),hl ; 00645h
 call z07AE ; 00648h
 pop bc ; 0064Bh
 djnz z062D ; 0064Ch
 ld a,(iy+03h) ; 0064Eh
 or a ; 00651h
 jp z,z0680 ; 00652h
 ld b,a ; 00655h
 ld hl,z0693 ; 00656h
 ld (01C35h),hl ; 00659h
 ld de,01D60h ; 0065Ch
 ld a,(iy+04h) ; 0065Fh
z0662:
 push bc ; 00662h
 ld hl,(01C35h) ; 00663h
 ldi ; 00666h
 ldi ; 00668h
 ld (de),a ; 0066Ah
 inc de ; 0066Bh
 ld (01C35h),hl ; 0066Ch
 ld hl,(01C33h) ; 0066Fh
 ld bc,00006h ; 00672h
 ldir ; 00675h
 ld (01C33h),hl ; 00677h
 call z07B5 ; 0067Ah
 pop bc ; 0067Dh
 djnz z0662 ; 0067Eh
z0680:
 xor a ; 00680h
 ld (01C09h),a ; 00681h
 ret ; 00684h
z0685:
 db 080h,006h,080h,000h,080h,001h,080h,002h,080h,004h,080h,005h,080h,006h ; 00685h data
z0693:
 db 080h,080h,080h,0A0h,080h,0C0h ; 00693h data
z0699:
 sub 033h ; 00699h
 or a ; 0069Bh
 jp nz,z06A7 ; 0069Ch
 ld a,(01C28h) ; 0069Fh
 xor 001h ; 006A2h
 ld (01C28h),a ; 006A4h
z06A7:
 ex af,af' ; 006A7h
 ld hl,06000h ; 006A8h
 xor a ; 006ABh
 ld e,001h ; 006ACh
 ld (hl),e ; 006AEh
 ld (hl),e ; 006AFh
 ld (hl),e ; 006B0h
 ld (hl),e ; 006B1h
 ld (hl),e ; 006B2h
 ld (hl),a ; 006B3h
 ld (hl),a ; 006B4h
 ld (hl),a ; 006B5h
 ld (hl),a ; 006B6h
 xor a ; 006B7h
 ld c,006h ; 006B8h
 ld (01C19h),a ; 006BAh
 ex af,af' ; 006BDh
 cp 078h ; 006BEh
 jp z,z06F5 ; 006C0h
 cp 089h ; 006C3h
 jp c,z06EF ; 006C5h
 push af ; 006C8h
 ld b,a ; 006C9h
 ld a,(01C25h) ; 006CAh
 sub b ; 006CDh
 jp nz,z06E4 ; 006CEh
 ld a,080h ; 006D1h
 ld (01C26h),a ; 006D3h
 rst 008h ; 006D6h
 pop af ; 006D7h
 ld c,a ; 006D8h
 rst 018h ; 006D9h
 inc hl ; 006DAh
 inc hl ; 006DBh
 inc hl ; 006DCh
 ld a,(hl) ; 006DDh
 ld (01C31h),a ; 006DEh
 jp z0680 ; 006E1h
z06E4:
 xor a ; 006E4h
 ld (01C26h),a ; 006E5h
 pop af ; 006E8h
 ld (01C25h),a ; 006E9h
 jp z06F5 ; 006ECh
z06EF:
 push af ; 006EFh
 xor a ; 006F0h
 ld (01C27h),a ; 006F1h
 pop af ; 006F4h
z06F5:
 rst 008h ; 006F5h
 rst 018h ; 006F6h
 push hl ; 006F7h
 rst 020h ; 006F8h
 ld (01C39h),hl ; 006F9h
 xor a ; 006FCh
 ld (01C15h),a ; 006FDh
 pop hl ; 00700h
 push hl ; 00701h
 pop iy ; 00702h
 ld a,(iy+02h) ; 00704h
 ld (01C3Bh),a ; 00707h
 ld de,z0004 ; 0070Ah
 add hl,de ; 0070Dh
 ld b,(iy+03h) ; 0070Eh
 ld a,b ; 00711h
 ld (01C31h),a ; 00712h
z0715:
 push bc ; 00715h
 push hl ; 00716h
 inc hl ; 00717h
 ld c,(hl) ; 00718h
 call z0778 ; 00719h
 set 2,(hl) ; 0071Ch
 push ix ; 0071Eh
 ld a,(01C19h) ; 00720h
 or a ; 00723h
 jr z,z0729 ; 00724h
 pop hl ; 00726h
 push iy ; 00727h
z0729:
 pop de ; 00729h
 pop hl ; 0072Ah
 ldi ; 0072Bh
 ld a,(de) ; 0072Dh
 cp 002h ; 0072Eh
 call z,z095E ; 00730h
 ldi ; 00733h
 ld a,(01C3Bh) ; 00735h
 ld (de),a ; 00738h
 inc de ; 00739h
 ldi ; 0073Ah
 ldi ; 0073Ch
 ldi ; 0073Eh
 ldi ; 00740h
 call z07AE ; 00742h
 bit 7,(ix+00h) ; 00745h
 jr z,z0757 ; 00749h
 ld a,(ix+01h) ; 0074Bh
 cp (iy+01h) ; 0074Eh
 jr nz,z0757 ; 00751h
 set 2,(iy+00h) ; 00753h
z0757:
 push hl ; 00757h
 ld hl,(01C39h) ; 00758h
 ld a,(01C19h) ; 0075Bh
 or a ; 0075Eh
 jr z,z0765 ; 0075Fh
 push iy ; 00761h
 pop ix ; 00763h
z0765:
 ld (ix+02Ah),l ; 00765h
 ld (ix+02Bh),h ; 00768h
 call z0358 ; 0076Bh
 call z096B ; 0076Eh
 pop hl ; 00771h
 pop bc ; 00772h
 djnz z0715 ; 00773h
 jp z0680 ; 00775h
z0778:
 bit 7,c ; 00778h
 jr nz,z0784 ; 0077Ah
 ld a,c ; 0077Ch
 bit 2,a ; 0077Dh
 jr z,z079B ; 0077Fh
 dec a ; 00781h
 jr z079B ; 00782h
z0784:
 ld a,01Fh ; 00784h
 call z104D ; 00786h
 ld a,0FFh ; 00789h
 ld (07F11h),a ; 0078Bh
 ld a,c ; 0078Eh
 srl a ; 0078Fh
 srl a ; 00791h
 srl a ; 00793h
 srl a ; 00795h
 srl a ; 00797h
 add a,002h ; 00799h
z079B:
 sub 002h ; 0079Bh
 ld (01C32h),a ; 0079Dh
 push af ; 007A0h
 ld hl,z07C8 ; 007A1h
 rst 018h ; 007A4h
 push hl ; 007A5h
 pop ix ; 007A6h
 pop af ; 007A8h
 ld hl,z07D8 ; 007A9h
 rst 018h ; 007ACh
 ret ; 007ADh
z07AE:
 ex af,af' ; 007AEh
 xor a ; 007AFh
 ld (de),a ; 007B0h
 inc de ; 007B1h
 ld (de),a ; 007B2h
 inc de ; 007B3h
 ex af,af' ; 007B4h
z07B5:
 ex de,hl ; 007B5h
 ld (hl),030h ; 007B6h
 inc hl ; 007B8h
 ld (hl),0C0h ; 007B9h
 inc hl ; 007BBh
 ld (hl),001h ; 007BCh
 ld b,024h ; 007BEh
z07C0:
 inc hl ; 007C0h
 ld (hl),000h ; 007C1h
 djnz z07C0 ; 007C3h
 inc hl ; 007C5h
 ex de,hl ; 007C6h
 ret ; 007C7h
z07C8:
 db 0F0h,01Dh,020h,01Eh,050h,01Eh,080h,01Eh,0B0h,01Eh,0E0h,01Eh,010h,01Fh,010h,01Fh ; 007C8h data
z07D8:
 db 0D0h,01Ch,000h,01Dh,030h,01Dh,040h,01Ch,060h,01Dh,090h,01Dh,0C0h,01Dh,0C0h,01Dh ; 007D8h data
z07E8:
 ld hl,01C10h ; 007E8h
 ld a,(hl) ; 007EBh
 or a ; 007ECh
 ret z ; 007EDh
 jp m,z07F9 ; 007EEh
 pop de ; 007F1h
 dec a ; 007F2h
 ret nz ; 007F3h
 ld (hl),002h ; 007F4h
 jp z0972 ; 007F6h
z07F9:
 xor a ; 007F9h
 ld (hl),a ; 007FAh
 ld a,(01C0Dh) ; 007FBh
 or a ; 007FEh
 jp nz,z0929 ; 007FFh
 ld ix,01C70h ; 00802h
 ld b,006h ; 00806h
z0808:
 ld a,(01C11h) ; 00808h
 or a ; 0080Bh
 jr nz,z0814 ; 0080Ch
 bit 7,(ix+00h) ; 0080Eh
 jr z,z081C ; 00812h
z0814:
 ld c,(ix+0Ah) ; 00814h
 ld a,0B4h ; 00817h
 call z00B5 ; 00819h
z081C:
 ld de,z0030 ; 0081Ch
 add ix,de ; 0081Fh
 djnz z0808 ; 00821h
 ld ix,01F40h ; 00823h
 ld b,007h ; 00827h
z0829:
 bit 7,(ix+00h) ; 00829h
 jr z,z083D ; 0082Dh
 bit 7,(ix+01h) ; 0082Fh
 jr nz,z083D ; 00833h
 ld c,(ix+0Ah) ; 00835h
 ld a,0B4h ; 00838h
 call z00B5 ; 0083Ah
z083D:
 ld de,z0030 ; 0083Dh
 add ix,de ; 00840h
 djnz z0829 ; 00842h
 ret ; 00844h
z0845:
 ld a,028h ; 00845h
 ld (01C0Dh),a ; 00847h
 ld a,006h ; 0084Ah
 ld (01C0Fh),a ; 0084Ch
 ld (01C0Eh),a ; 0084Fh
z0852:
 xor a ; 00852h
 ld (01C40h),a ; 00853h
 ld (01DC0h),a ; 00856h
 ld (01D60h),a ; 00859h
 ld (01D90h),a ; 0085Ch
 jp z09A1 ; 0085Fh
z0862:
 ld hl,01C0Dh ; 00862h
 ld a,(hl) ; 00865h
 or a ; 00866h
 ret z ; 00867h
 call m,z0852 ; 00868h
 res 7,(hl) ; 0086Bh
 ld a,(01C0Fh) ; 0086Dh
 dec a ; 00870h
 jr z,z0877 ; 00871h
 ld (01C0Fh),a ; 00873h
 ret ; 00876h
z0877:
 ld a,(01C0Eh) ; 00877h
 ld (01C0Fh),a ; 0087Ah
 ld a,(01C0Dh) ; 0087Dh
 dec a ; 00880h
 ld (01C0Dh),a ; 00881h
 jp z,z0929 ; 00884h
 ld a,(01C3Eh) ; 00887h
 ld hl,06000h ; 0088Ah
 ld (hl),a ; 0088Dh
 rra ; 0088Eh
 ld (hl),a ; 0088Fh
 rra ; 00890h
 ld (hl),a ; 00891h
 rra ; 00892h
 ld (hl),a ; 00893h
 xor a ; 00894h
 ld d,001h ; 00895h
 ld (hl),d ; 00897h
 ld (hl),a ; 00898h
 ld (hl),a ; 00899h
 ld (hl),a ; 0089Ah
 ld (hl),a ; 0089Bh
 ld ix,01C40h ; 0089Ch
 ld b,006h ; 008A0h
z08A2:
 inc (ix+06h) ; 008A2h
 jp p,z08AD ; 008A5h
 dec (ix+06h) ; 008A8h
 jr z08BE ; 008ABh
z08AD:
 bit 7,(ix+00h) ; 008ADh
 jr z,z08BE ; 008B1h
 bit 2,(ix+00h) ; 008B3h
 jr nz,z08BE ; 008B7h
 push bc ; 008B9h
 call z0C9C ; 008BAh
 pop bc ; 008BDh
z08BE:
 ld de,z0030 ; 008BEh
 add ix,de ; 008C1h
 djnz z08A2 ; 008C3h
 ret ; 008C5h
z08C6:
 ld a,(01C29h) ; 008C6h
 or a ; 008C9h
 ret z ; 008CAh
 ld a,(01C3Eh) ; 008CBh
 ld hl,06000h ; 008CEh
 ld (hl),a ; 008D1h
 rra ; 008D2h
 ld (hl),a ; 008D3h
 rra ; 008D4h
 ld (hl),a ; 008D5h
 rra ; 008D6h
 ld (hl),a ; 008D7h
 xor a ; 008D8h
 ld d,001h ; 008D9h
 ld (hl),d ; 008DBh
 ld (hl),a ; 008DCh
 ld (hl),a ; 008DDh
 ld (hl),a ; 008DEh
 ld (hl),a ; 008DFh
 ld a,(01C0Eh) ; 008E0h
 dec a ; 008E3h
 ld (01C0Eh),a ; 008E4h
 ret nz ; 008E7h
 ld a,(01C0Fh) ; 008E8h
 ld (01C0Eh),a ; 008EBh
 ld b,005h ; 008EEh
 ld ix,01C70h ; 008F0h
 ld de,z0030 ; 008F4h
z08F7:
 ld a,(ix+06h) ; 008F7h
 dec a ; 008FAh
 ld (ix+06h),a ; 008FBh
 push bc ; 008FEh
 call z0C9C ; 008FFh
 pop bc ; 00902h
 add ix,de ; 00903h
 djnz z08F7 ; 00905h
 ld a,(01C29h) ; 00907h
 dec a ; 0090Ah
 ld (01C29h),a ; 0090Bh
 ret nz ; 0090Eh
 ld b,003h ; 0090Fh
 ld ix,01D60h ; 00911h
 ld de,z0030 ; 00915h
z0918:
 res 2,(ix+00h) ; 00918h
 add ix,de ; 0091Ch
 djnz z0918 ; 0091Eh
 ld ix,01C40h ; 00920h
 res 2,(ix+00h) ; 00924h
 ret ; 00928h
z0929:
 ld hl,01C0Dh ; 00929h
 ld de,01C0Eh ; 0092Ch
 ld bc,z03C6 ; 0092Fh
 ld (hl),000h ; 00932h
 ldir ; 00934h
 xor a ; 00936h
 ld (01C08h),a ; 00937h
 ld ix,z0685 ; 0093Ah
 ld b,006h ; 0093Eh
z0940:
 push bc ; 00940h
 call z09DB ; 00941h
 call z096B ; 00944h
 inc ix ; 00947h
 inc ix ; 00949h
 pop bc ; 0094Bh
 djnz z0940 ; 0094Ch
 ld b,007h ; 0094Eh
 xor a ; 00950h
 ld (01C0Dh),a ; 00951h
 call z09A1 ; 00954h
 ld c,000h ; 00957h
 ld a,02Bh ; 00959h
 call z00C8 ; 0095Bh
z095E:
 xor a ; 0095Eh
 ld (01C12h),a ; 0095Fh
 ld c,a ; 00962h
 ld a,027h ; 00963h
 call z00C8 ; 00965h
 jp z0680 ; 00968h
z096B:
 ld a,090h ; 0096Bh
 ld c,000h ; 0096Dh
 jp z09EF ; 0096Fh
z0972:
 call z09A1 ; 00972h
 push bc ; 00975h
 push af ; 00976h
 ld b,003h ; 00977h
 ld a,0B4h ; 00979h
 ld c,000h ; 0097Bh
z097D:
 push af ; 0097Dh
 call z00C8 ; 0097Eh
 pop af ; 00981h
 inc a ; 00982h
 djnz z097D ; 00983h
 ld b,002h ; 00985h
 ld a,0B4h ; 00987h
z0989:
 push af ; 00989h
 call z00D3 ; 0098Ah
 pop af ; 0098Dh
 inc a ; 0098Eh
 djnz z0989 ; 0098Fh
 ld c,000h ; 00991h
 ld b,006h ; 00993h
 ld a,028h ; 00995h
z0997:
 push af ; 00997h
 call z00C8 ; 00998h
 inc c ; 0099Bh
 pop af ; 0099Ch
 djnz z0997 ; 0099Dh
 pop af ; 0099Fh
 pop bc ; 009A0h
z09A1:
 push bc ; 009A1h
 ld b,004h ; 009A2h
 ld a,09Fh ; 009A4h
z09A6:
 ld (07F11h),a ; 009A6h
 add a,020h ; 009A9h
 djnz z09A6 ; 009ABh
 pop bc ; 009ADh
 jp z0680 ; 009AEh
z09B1:
 ld a,(01C24h) ; 009B1h
 ld hl,01C13h ; 009B4h
 add a,(hl) ; 009B7h
 ld (hl),a ; 009B8h
 ret nc ; 009B9h
 ld hl,01C4Bh ; 009BAh
 ld de,z0030 ; 009BDh
 ld b,009h ; 009C0h
z09C2:
 inc (hl) ; 009C2h
 add hl,de ; 009C3h
 djnz z09C2 ; 009C4h
 ret ; 009C6h
z09C7:
 ld hl,01C0Ah ; 009C7h
 ld de,01C05h ; 009CAh
 ldi ; 009CDh
 ldi ; 009CFh
 ldi ; 009D1h
z09D3:
 xor a ; 009D3h
 dec hl ; 009D4h
 ld (hl),a ; 009D5h
 dec hl ; 009D6h
 ld (hl),a ; 009D7h
 dec hl ; 009D8h
 ld (hl),a ; 009D9h
 ret ; 009DAh
z09DB:
 call z09EB ; 009DBh
 ld a,040h ; 009DEh
 ld c,07Fh ; 009E0h
 call z09EF ; 009E2h
 ld c,(ix+01h) ; 009E5h
 jp z0364 ; 009E8h
z09EB:
 ld a,080h ; 009EBh
 ld c,0FFh ; 009EDh
z09EF:
 ld b,004h ; 009EFh
z09F1:
 push af ; 009F1h
 call z00B5 ; 009F2h
 pop af ; 009F5h
 add a,004h ; 009F6h
 djnz z09F1 ; 009F8h
 ret ; 009FAh
z09FB:
 call z0929 ; 009FBh
 ld a,001h ; 009FEh
 ld (01C3Fh),a ; 00A00h
 pop hl ; 00A03h
 ret ; 00A04h
z0A05:
 xor a ; 00A05h
 ld (01C16h),a ; 00A06h
 ld a,(01C2Ch) ; 00A09h
 ld (01C24h),a ; 00A0Ch
 ld a,(01C2Eh) ; 00A0Fh
 ld (01C08h),a ; 00A12h
 ld hl,(01C2Ah) ; 00A15h
 ld (01C37h),hl ; 00A18h
 ld hl,06000h ; 00A1Bh
 ld a,(01C2Dh) ; 00A1Eh
 ld (01C3Eh),a ; 00A21h
 ld (hl),a ; 00A24h
 rra ; 00A25h
 ld (hl),a ; 00A26h
 rra ; 00A27h
 ld (hl),a ; 00A28h
 rra ; 00A29h
 ld (hl),a ; 00A2Ah
 xor a ; 00A2Bh
 ld d,001h ; 00A2Ch
 ld (hl),d ; 00A2Eh
 ld (hl),a ; 00A2Fh
 ld (hl),a ; 00A30h
 ld (hl),a ; 00A31h
 ld (hl),a ; 00A32h
 ld hl,01DF0h ; 00A33h
 ld de,01C40h ; 00A36h
 ld bc,z01B0 ; 00A39h
 ldir ; 00A3Ch
 ld a,(01C40h) ; 00A3Eh
 or 084h ; 00A41h
 ld (01C40h),a ; 00A43h
 ld ix,01C70h ; 00A46h
 ld b,008h ; 00A4Ah
z0A4C:
 ld a,(ix+00h) ; 00A4Ch
 or 084h ; 00A4Fh
 ld (ix+00h),a ; 00A51h
 bit 7,(ix+01h) ; 00A54h
 jp nz,z0A73 ; 00A58h
 res 2,(ix+00h) ; 00A5Bh
 ld a,(ix+06h) ; 00A5Fh
 add a,040h ; 00A62h
 ld (ix+06h),a ; 00A64h
 ld a,(ix+08h) ; 00A67h
 push bc ; 00A6Ah
 ld b,a ; 00A6Bh
 call z0480 ; 00A6Ch
 call z04B6 ; 00A6Fh
 pop bc ; 00A72h
z0A73:
 ld de,z0030 ; 00A73h
 add ix,de ; 00A76h
 djnz z0A4C ; 00A78h
 ld a,040h ; 00A7Ah
 ld (01C29h),a ; 00A7Ch
 ld a,002h ; 00A7Fh
 ld (01C0Fh),a ; 00A81h
 ld (01C0Eh),a ; 00A84h
 ret ; 00A87h
z0A88:
 db 0FFh,003h,0FFh,003h,0FFh,003h,0FFh,003h,0FFh,003h,0FFh,003h,0FFh,003h,0FFh,003h ; 00A88h data
 db 0FFh,003h,0F7h,003h,0BEh,003h,088h,003h,056h,003h,026h,003h,0F9h,002h,0CEh,002h ; 00A98h data
 db 0A5h,002h,080h,002h,05Ch,002h,03Ah,002h,01Ah,002h,0FBh,001h,0DFh,001h,0C4h,001h ; 00AA8h data
 db 0ABh,001h,093h,001h,07Dh,001h,067h,001h,053h,001h,040h,001h,02Eh,001h,01Dh,001h ; 00AB8h data
 db 00Dh,001h,0FEh,000h,0EFh,000h,0E2h,000h,0D6h,000h,0C9h,000h,0BEh,000h,0B4h,000h ; 00AC8h data
 db 0A9h,000h,0A0h,000h,097h,000h,08Fh,000h,087h,000h,07Fh,000h,078h,000h,071h,000h ; 00AD8h data
 db 06Bh,000h,065h,000h,05Fh,000h,05Ah,000h,055h,000h,050h,000h,04Bh,000h,047h,000h ; 00AE8h data
 db 043h,000h,040h,000h,03Ch,000h,039h,000h,036h,000h,033h,000h,030h,000h,02Dh,000h ; 00AF8h data
 db 02Bh,000h,028h,000h,026h,000h,024h,000h,022h,000h,020h,000h,01Fh,000h,01Dh,000h ; 00B08h data
 db 01Bh,000h,01Ah,000h,018h,000h,017h,000h,016h,000h,015h,000h,013h,000h,012h,000h ; 00B18h data
 db 011h,000h,010h,000h,000h,000h,000h,000h ; 00B28h data
z0B30:
 db 084h,002h,0ABh,002h,0D3h,002h,0FEh,002h,02Dh,003h,05Ch,003h,08Fh,003h,0C5h,003h ; 00B30h data
 db 0FFh,003h,03Ch,004h,07Ch,004h,0C0h,004h ; 00B40h data
z0B48:
 db 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,00Ah,00Ah,00Ah,00Ah,00Ah,00Ah ; 00B48h data
 db 00Ah,00Ah,00Ah,00Ah,00Ah,00Ah,00Ah,00Ah,00Ah,009h,00Ah,00Ah,00Bh,00Bh,00Bh,00Bh ; 00B58h data
 db 00Bh,00Bh,00Bh,00Bh,00Bh,00Bh,00Bh,00Bh,00Ah,00Bh,00Bh,00Bh,00Bh,008h,00Ah,008h ; 00B68h data
 db 00Bh,00Bh ; 00B78h data
z0B7A:
 call z0337 ; 00B7Ah
 ret nz ; 00B7Dh
 ld e,(ix+03h) ; 00B7Eh
 ld d,(ix+04h) ; 00B81h
z0B84:
 ld a,(de) ; 00B84h
 inc de ; 00B85h
 cp 0E0h ; 00B86h
 jp nc,z0BC5 ; 00B88h
 or a ; 00B8Bh
 jp m,z0B93 ; 00B8Ch
 dec de ; 00B8Fh
 ld a,(ix+0Dh) ; 00B90h
z0B93:
 ld (ix+0Dh),a ; 00B93h
 cp 080h ; 00B96h
 jp z,z0BB5 ; 00B98h
 res 7,a ; 00B9Bh
 push de ; 00B9Dh
 ex af,af' ; 00B9Eh
 call z0358 ; 00B9Fh
 call z095E ; 00BA2h
 ex af,af' ; 00BA5h
 ld ix,01C40h ; 00BA6h
 bit 2,(ix+00h) ; 00BAAh
 jp nz,z0BB4 ; 00BAEh
 ld (01C30h),a ; 00BB1h
z0BB4:
 pop de ; 00BB4h
z0BB5:
 ld a,(de) ; 00BB5h
 inc de ; 00BB6h
 or a ; 00BB7h
 jp p,z0305 ; 00BB8h
 dec de ; 00BBBh
 ld a,(ix+0Ch) ; 00BBCh
 ld (ix+0Bh),a ; 00BBFh
 jp z030B ; 00BC2h
z0BC5:
 ld hl,z0BCB ; 00BC5h
 jp z0BD2 ; 00BC8h
z0BCB:
 inc de ; 00BCBh
 jp z0B84 ; 00BCCh
z0BCF:
 ld hl,z0BDB ; 00BCFh
z0BD2:
 push hl ; 00BD2h
 sub 0E0h ; 00BD3h
 ld hl,z0BDF ; 00BD5h
 rst 018h ; 00BD8h
 ld a,(de) ; 00BD9h
 jp (hl) ; 00BDAh
z0BDB:
 inc de ; 00BDBh
 jp z0282 ; 00BDCh
z0BDF:
 db 033h,00Ch,059h,00Ch,05Dh,00Ch,061h,00Ch,067h,00Ch,083h,00Ch,085h,00Ch,0BDh,00Ch ; 00BDFh data
 db 0C3h,00Ch,047h,00Ch,02Fh,00Ch,0CDh,00Ch,0E3h,00Ch,0FDh,00Ch,003h,00Dh,010h,00Dh ; 00BEFh data
 db 04Fh,00Dh,05Dh,00Dh,069h,00Dh,011h,00Eh,065h,00Dh,030h,00Eh,039h,00Eh,03Fh,00Eh ; 00BFFh data
 db 056h,00Eh,070h,00Eh,083h,00Eh,089h,00Eh,090h,00Eh,0B2h,00Eh,0C0h,00Eh,007h,00Fh ; 00C0Fh data
z0C1F:
 db 00Eh,00Fh,012h,00Fh,01Ah,00Fh,055h,00Fh,063h,00Fh,072h,00Fh,08Dh,00Fh,096h,00Fh ; 00C1Fh data
z0C2F:
 ld (01C30h),a ; 00C2Fh
 ret ; 00C32h
z0C33:
 ld c,03Fh ; 00C33h
 ld a,(ix+0Ah) ; 00C35h
 and c ; 00C38h
 push de ; 00C39h
 ex de,hl ; 00C3Ah
 or (hl) ; 00C3Bh
 ld (ix+0Ah),a ; 00C3Ch
 ld c,a ; 00C3Fh
 ld a,0B4h ; 00C40h
 call z00B5 ; 00C42h
 pop de ; 00C45h
 ret ; 00C46h
z0C47:
 ld hl,01C27h ; 00C47h
 ld a,(hl) ; 00C4Ah
 add a,(ix+05h) ; 00C4Bh
 ld (ix+05h),a ; 00C4Eh
 cp 010h ; 00C51h
 jp z,z0C57 ; 00C53h
 inc (hl) ; 00C56h
z0C57:
 dec de ; 00C57h
 ret ; 00C58h
z0C59:
 ld (ix+010h),a ; 00C59h
 ret ; 00C5Ch
z0C5D:
 ld (01C16h),a ; 00C5Dh
 ret ; 00C60h
z0C61:
 call z09DB ; 00C61h
 jp z0D69 ; 00C64h
z0C67:
 bit 7,(ix+01h) ; 00C67h
 jr z,z0C7A ; 00C6Bh
 srl a ; 00C6Dh
 srl a ; 00C6Fh
 srl a ; 00C71h
 xor 00Fh ; 00C73h
 and 00Fh ; 00C75h
 jp z0CF9 ; 00C77h
z0C7A:
 xor 07Fh ; 00C7Ah
 and 07Fh ; 00C7Ch
 ld (ix+06h),a ; 00C7Eh
 jr z0C9C ; 00C81h
z0C83:
 inc de ; 00C83h
 ld a,(de) ; 00C84h
z0C85:
 bit 7,(ix+01h) ; 00C85h
 ret nz ; 00C89h
 add a,(ix+06h) ; 00C8Ah
 jp p,z0C99 ; 00C8Dh
 jp pe,z0C97 ; 00C90h
 xor a ; 00C93h
 jp z0C99 ; 00C94h
z0C97:
 ld a,07Fh ; 00C97h
z0C99:
 ld (ix+06h),a ; 00C99h
z0C9C:
 push de ; 00C9Ch
 ld de,z04AE ; 00C9Dh
 ld l,(ix+01Ch) ; 00CA0h
 ld h,(ix+01Dh) ; 00CA3h
 ld b,004h ; 00CA6h
z0CA8:
 ld a,(hl) ; 00CA8h
 or a ; 00CA9h
 jp p,z0CB0 ; 00CAAh
 add a,(ix+06h) ; 00CADh
z0CB0:
 and 07Fh ; 00CB0h
 ld c,a ; 00CB2h
 ld a,(de) ; 00CB3h
 call z00B5 ; 00CB4h
 inc de ; 00CB7h
 inc hl ; 00CB8h
 djnz z0CA8 ; 00CB9h
 pop de ; 00CBBh
 ret ; 00CBCh
z0CBD:
 set 1,(ix+00h) ; 00CBDh
 dec de ; 00CC1h
 ret ; 00CC2h
z0CC3:
 call z032D ; 00CC3h
 ld (ix+01Eh),a ; 00CC6h
 ld (ix+01Fh),a ; 00CC9h
 ret ; 00CCCh
z0CCD:
 inc de ; 00CCDh
 add a,028h ; 00CCEh
 ld c,a ; 00CD0h
 ld b,000h ; 00CD1h
 push ix ; 00CD3h
 pop hl ; 00CD5h
 add hl,bc ; 00CD6h
 ld a,(hl) ; 00CD7h
 dec a ; 00CD8h
 jp z,z0CDE ; 00CD9h
 inc de ; 00CDCh
 ret ; 00CDDh
z0CDE:
 xor a ; 00CDEh
 ld (hl),a ; 00CDFh
 jp z0E39 ; 00CE0h
z0CE3:
 bit 7,(ix+01h) ; 00CE3h
 ret z ; 00CE7h
 res 4,(ix+00h) ; 00CE8h
 dec (ix+017h) ; 00CECh
 add a,(ix+06h) ; 00CEFh
 cp 00Fh ; 00CF2h
 jp c,z0CF9 ; 00CF4h
 ld a,00Fh ; 00CF7h
z0CF9:
 ld (ix+06h),a ; 00CF9h
 ret ; 00CFCh
z0CFD:
 sub 040h ; 00CFDh
 ld (ix+05h),a ; 00CFFh
 ret ; 00D02h
z0D03:
 call z0D0A ; 00D03h
 call z00C8 ; 00D06h
 ret ; 00D09h
z0D0A:
 ex de,hl ; 00D0Ah
 ld a,(hl) ; 00D0Bh
 inc hl ; 00D0Ch
 ld c,(hl) ; 00D0Dh
 ex de,hl ; 00D0Eh
 ret ; 00D0Fh
z0D10:
 bit 7,(ix+01h) ; 00D10h
 jr nz,z0D46 ; 00D14h
 call z09EB ; 00D16h
 ld a,(de) ; 00D19h
 ld (ix+08h),a ; 00D1Ah
 or a ; 00D1Dh
 jp p,z0D3C ; 00D1Eh
 inc de ; 00D21h
 ld a,(de) ; 00D22h
 ld (ix+0Fh),a ; 00D23h
z0D26:
 push de ; 00D26h
 ld a,(ix+0Fh) ; 00D27h
 sub 081h ; 00D2Ah
 ld c,004h ; 00D2Ch
 rst 008h ; 00D2Eh
 rst 018h ; 00D2Fh
 rst 020h ; 00D30h
 ld a,(ix+08h) ; 00D31h
 and 07Fh ; 00D34h
 ld b,a ; 00D36h
 call z048F ; 00D37h
 jr z0D41 ; 00D3Ah
z0D3C:
 push de ; 00D3Ch
 ld b,a ; 00D3Dh
 call z0480 ; 00D3Eh
z0D41:
 call z04B6 ; 00D41h
 pop de ; 00D44h
 ret ; 00D45h
z0D46:
 or a ; 00D46h
 jp p,z0E35 ; 00D47h
 inc de ; 00D4Ah
 jp z0E35 ; 00D4Bh
 ret ; 00D4Eh
z0D4F:
 ld (ix+020h),e ; 00D4Fh
 ld (ix+021h),d ; 00D52h
 ld (ix+07h),080h ; 00D55h
 inc de ; 00D59h
 inc de ; 00D5Ah
 inc de ; 00D5Bh
 ret ; 00D5Ch
z0D5D:
 inc de ; 00D5Dh
 bit 7,(ix+01h) ; 00D5Eh
 jr nz,z0D65 ; 00D62h
 ld a,(de) ; 00D64h
z0D65:
 ld (ix+07h),a ; 00D65h
 ret ; 00D68h
z0D69:
 res 7,(ix+00h) ; 00D69h
 ld a,01Fh ; 00D6Dh
 ld (01C15h),a ; 00D6Fh
 call z0358 ; 00D72h
 ld c,(ix+01h) ; 00D75h
 push ix ; 00D78h
 call z0778 ; 00D7Ah
 ld a,(01C19h) ; 00D7Dh
 or a ; 00D80h
 jr z,z0DFA ; 00D81h
 xor a ; 00D83h
 ld (01C18h),a ; 00D84h
 push hl ; 00D87h
 ld hl,(01C37h) ; 00D88h
 pop ix ; 00D8Bh
 res 2,(ix+00h) ; 00D8Dh
 bit 7,(ix+01h) ; 00D91h
 jr nz,z0DFF ; 00D95h
 bit 7,(ix+00h) ; 00D97h
 jr z,z0DFA ; 00D9Bh
 ld a,002h ; 00D9Dh
 cp (ix+01h) ; 00D9Fh
 jr nz,z0DB1 ; 00DA2h
 ld a,04Fh ; 00DA4h
 bit 0,(ix+00h) ; 00DA6h
 jr nz,z0DAE ; 00DAAh
 and 00Fh ; 00DACh
z0DAE:
 call z0EE9 ; 00DAEh
z0DB1:
 ld a,(ix+08h) ; 00DB1h
 or a ; 00DB4h
 jp p,z0DBD ; 00DB5h
 call z0D26 ; 00DB8h
 jr z0DF7 ; 00DBBh
z0DBD:
 ld b,a ; 00DBDh
 push hl ; 00DBEh
 ld hl,06000h ; 00DBFh
 ld a,(01C3Eh) ; 00DC2h
 ld (hl),a ; 00DC5h
 rra ; 00DC6h
 ld (hl),a ; 00DC7h
 rra ; 00DC8h
 ld (hl),a ; 00DC9h
 rra ; 00DCAh
 ld (hl),a ; 00DCBh
 xor a ; 00DCCh
 ld d,001h ; 00DCDh
 ld (hl),d ; 00DCFh
 ld (hl),a ; 00DD0h
 ld (hl),a ; 00DD1h
 ld (hl),a ; 00DD2h
 ld (hl),a ; 00DD3h
 pop hl ; 00DD4h
 call z048F ; 00DD5h
 call z04B6 ; 00DD8h
 ld hl,06000h ; 00DDBh
 xor a ; 00DDEh
 ld e,001h ; 00DDFh
 ld (hl),e ; 00DE1h
 ld (hl),e ; 00DE2h
 ld (hl),e ; 00DE3h
 ld (hl),e ; 00DE4h
 ld (hl),e ; 00DE5h
 ld (hl),a ; 00DE6h
 ld (hl),a ; 00DE7h
 ld (hl),a ; 00DE8h
 ld (hl),a ; 00DE9h
 ld a,(ix+018h) ; 00DEAh
 or a ; 00DEDh
 jp p,z0DFA ; 00DEEh
 ld e,(ix+019h) ; 00DF1h
 ld d,(ix+01Ah) ; 00DF4h
z0DF7:
 call z0F7C ; 00DF7h
z0DFA:
 pop ix ; 00DFAh
 pop hl ; 00DFCh
 pop hl ; 00DFDh
 ret ; 00DFEh
z0DFF:
 bit 0,(ix+00h) ; 00DFFh
 jr z,z0DFA ; 00E03h
 ld a,(ix+01Ah) ; 00E05h
 or a ; 00E08h
 jp p,z0E0F ; 00E09h
 ld (07F11h),a ; 00E0Ch
z0E0F:
 jr z0DFA ; 00E0Fh
z0E11:
 bit 2,(ix+01h) ; 00E11h
 ret nz ; 00E15h
 ld a,0DFh ; 00E16h
 ld (07F11h),a ; 00E18h
 ld a,(de) ; 00E1Bh
 ld (ix+01Ah),a ; 00E1Ch
 set 0,(ix+00h) ; 00E1Fh
 or a ; 00E23h
 jr nz,z0E2C ; 00E24h
 res 0,(ix+00h) ; 00E26h
 ld a,0FFh ; 00E2Ah
z0E2C:
 ld (07F11h),a ; 00E2Ch
 ret ; 00E2Fh
z0E30:
 bit 7,(ix+01h) ; 00E30h
 ret z ; 00E34h
z0E35:
 ld (ix+08h),a ; 00E35h
 ret ; 00E38h
z0E39:
 ex de,hl ; 00E39h
 ld e,(hl) ; 00E3Ah
 inc hl ; 00E3Bh
 ld d,(hl) ; 00E3Ch
 dec de ; 00E3Dh
 ret ; 00E3Eh
z0E3F:
 inc de ; 00E3Fh
 add a,028h ; 00E40h
 ld c,a ; 00E42h
 ld b,000h ; 00E43h
 push ix ; 00E45h
 pop hl ; 00E47h
 add hl,bc ; 00E48h
 ld a,(hl) ; 00E49h
 or a ; 00E4Ah
 jr nz,z0E4F ; 00E4Bh
 ld a,(de) ; 00E4Dh
 ld (hl),a ; 00E4Eh
z0E4F:
 inc de ; 00E4Fh
 dec (hl) ; 00E50h
 jp nz,z0E39 ; 00E51h
 inc de ; 00E54h
 ret ; 00E55h
z0E56:
 ld c,a ; 00E56h
 inc de ; 00E57h
 ld a,(de) ; 00E58h
 ld b,a ; 00E59h
 push bc ; 00E5Ah
 push ix ; 00E5Bh
 pop hl ; 00E5Dh
 dec (ix+09h) ; 00E5Eh
 ld c,(ix+09h) ; 00E61h
 dec (ix+09h) ; 00E64h
 ld b,000h ; 00E67h
 add hl,bc ; 00E69h
 ld (hl),d ; 00E6Ah
 dec hl ; 00E6Bh
 ld (hl),e ; 00E6Ch
 pop de ; 00E6Dh
 dec de ; 00E6Eh
 ret ; 00E6Fh
z0E70:
 push ix ; 00E70h
 pop hl ; 00E72h
 ld c,(ix+09h) ; 00E73h
 ld b,000h ; 00E76h
 add hl,bc ; 00E78h
 ld e,(hl) ; 00E79h
 inc hl ; 00E7Ah
 ld d,(hl) ; 00E7Bh
 inc (ix+09h) ; 00E7Ch
 inc (ix+09h) ; 00E7Fh
 ret ; 00E82h
z0E83:
 res 7,(ix+07h) ; 00E83h
 dec de ; 00E87h
 ret ; 00E88h
z0E89:
 add a,(ix+05h) ; 00E89h
 ld (ix+05h),a ; 00E8Ch
 ret ; 00E8Fh
z0E90:
 ld a,(01C26h) ; 00E90h
 cp 080h ; 00E93h
 jp z,z0EA1 ; 00E95h
 xor a ; 00E98h
 ld (01C25h),a ; 00E99h
 ld (01C26h),a ; 00E9Ch
 inc de ; 00E9Fh
 ret ; 00EA0h
z0EA1:
 ld a,(01C31h) ; 00EA1h
 dec a ; 00EA4h
 ld (01C31h),a ; 00EA5h
 jp nz,z0E39 ; 00EA8h
 xor a ; 00EABh
 ld (01C26h),a ; 00EACh
 jp z0E39 ; 00EAFh
z0EB2:
 cp 001h ; 00EB2h
 jr nz,z0EBB ; 00EB4h
 set 3,(ix+00h) ; 00EB6h
 ret ; 00EBAh
z0EBB:
 res 3,(ix+00h) ; 00EBBh
 ret ; 00EBFh
z0EC0:
 ld a,(ix+01h) ; 00EC0h
 cp 002h ; 00EC3h
 jr nz,z0EF3 ; 00EC5h
 set 0,(ix+00h) ; 00EC7h
 ex de,hl ; 00ECBh
 call z0273 ; 00ECCh
 ld b,004h ; 00ECFh
z0ED1:
 push bc ; 00ED1h
 ld a,(hl) ; 00ED2h
 inc hl ; 00ED3h
 push hl ; 00ED4h
 ld hl,z0EF7 ; 00ED5h
 add a,a ; 00ED8h
 ld c,a ; 00ED9h
 ld b,000h ; 00EDAh
 add hl,bc ; 00EDCh
 ldi ; 00EDDh
 ldi ; 00EDFh
 pop hl ; 00EE1h
 pop bc ; 00EE2h
 djnz z0ED1 ; 00EE3h
 ex de,hl ; 00EE5h
 dec de ; 00EE6h
 ld a,04Fh ; 00EE7h
z0EE9:
 ld (01C12h),a ; 00EE9h
 ld c,a ; 00EECh
 ld a,027h ; 00EEDh
 call z00C8 ; 00EEFh
 ret ; 00EF2h
z0EF3:
 inc de ; 00EF3h
 inc de ; 00EF4h
 inc de ; 00EF5h
 ret ; 00EF6h
z0EF7:
 db 000h,000h,032h,001h,08Eh,001h,0E4h,001h,034h,002h,07Eh,002h,0C2h,002h,0F0h,002h ; 00EF7h data
z0F07:
 ld hl,z0C1F ; 00F07h
 rst 018h ; 00F0Ah
 inc de ; 00F0Bh
 ld a,(de) ; 00F0Ch
 jp (hl) ; 00F0Dh
z0F0E:
 ld (01C24h),a ; 00F0Eh
 ret ; 00F11h
z0F12:
 push ix ; 00F12h
 call z04F8 ; 00F14h
 pop ix ; 00F17h
 ret ; 00F19h
z0F1A:
 ld (01C11h),a ; 00F1Ah
 or a ; 00F1Dh
 jr z,z0F3D ; 00F1Eh
 push ix ; 00F20h
 push de ; 00F22h
 ld ix,01C40h ; 00F23h
 ld b,009h ; 00F27h
 ld de,z0030 ; 00F29h
z0F2C:
 res 7,(ix+00h) ; 00F2Ch
 call z035E ; 00F30h
 add ix,de ; 00F33h
 djnz z0F2C ; 00F35h
 pop de ; 00F37h
 pop ix ; 00F38h
 jp z09A1 ; 00F3Ah
z0F3D:
 push ix ; 00F3Dh
 push de ; 00F3Fh
 ld ix,01C40h ; 00F40h
 ld b,009h ; 00F44h
 ld de,z0030 ; 00F46h
z0F49:
 set 7,(ix+00h) ; 00F49h
 add ix,de ; 00F4Dh
 djnz z0F49 ; 00F4Fh
 pop de ; 00F51h
 pop ix ; 00F52h
 ret ; 00F54h
z0F55:
 ex de,hl ; 00F55h
 ld e,(hl) ; 00F56h
 inc hl ; 00F57h
 ld d,(hl) ; 00F58h
 inc hl ; 00F59h
 ld c,(hl) ; 00F5Ah
 ld b,000h ; 00F5Bh
 inc hl ; 00F5Dh
 ex de,hl ; 00F5Eh
 ldir ; 00F5Fh
 dec de ; 00F61h
 ret ; 00F62h
z0F63:
 ld b,009h ; 00F63h
 ld hl,01C42h ; 00F65h
z0F68:
 push bc ; 00F68h
 ld bc,z0030 ; 00F69h
 ld (hl),a ; 00F6Ch
 add hl,bc ; 00F6Dh
 pop bc ; 00F6Eh
 djnz z0F68 ; 00F6Fh
 ret ; 00F71h
z0F72:
 ld (ix+018h),080h ; 00F72h
 ld (ix+019h),e ; 00F76h
 ld (ix+01Ah),d ; 00F79h
z0F7C:
 ld hl,z04B2 ; 00F7Ch
 ld b,004h ; 00F7Fh
z0F81:
 ld a,(de) ; 00F81h
 inc de ; 00F82h
 ld c,a ; 00F83h
 ld a,(hl) ; 00F84h
 inc hl ; 00F85h
 call z00B5 ; 00F86h
 djnz z0F81 ; 00F89h
 dec de ; 00F8Bh
 ret ; 00F8Ch
z0F8D:
 ld (ix+018h),a ; 00F8Dh
 inc de ; 00F90h
 ld a,(de) ; 00F91h
 ld (ix+019h),a ; 00F92h
 ret ; 00F95h
z0F96:
 xor a ; 00F96h
 ld (01C27h),a ; 00F97h
 dec de ; 00F9Ah
 ret ; 00F9Bh
z0F9C:
 call z0337 ; 00F9Ch
 jr nz,z0FAE ; 00F9Fh
 call z0274 ; 00FA1h
 bit 4,(ix+00h) ; 00FA4h
 ret nz ; 00FA8h
 call z039B ; 00FA9h
 jr z0FBA ; 00FACh
z0FAE:
 ld a,(ix+01Eh) ; 00FAEh
 or a ; 00FB1h
 jr z,z0FBA ; 00FB2h
 dec (ix+01Eh) ; 00FB4h
 jp z,z1044 ; 00FB7h
z0FBA:
 call z046C ; 00FBAh
 call z03C6 ; 00FBDh
 bit 2,(ix+00h) ; 00FC0h
 ret nz ; 00FC4h
 ld c,(ix+01h) ; 00FC5h
 ld a,l ; 00FC8h
 and 00Fh ; 00FC9h
 or c ; 00FCBh
 ld (07F11h),a ; 00FCCh
 ld a,l ; 00FCFh
 and 0F0h ; 00FD0h
 or h ; 00FD2h
 rrca ; 00FD3h
 rrca ; 00FD4h
 rrca ; 00FD5h
 rrca ; 00FD6h
 ld (07F11h),a ; 00FD7h
 ld a,(ix+08h) ; 00FDAh
 or a ; 00FDDh
 ld c,000h ; 00FDEh
 jr z,z0FEB ; 00FE0h
 dec a ; 00FE2h
 ld c,00Ah ; 00FE3h
 rst 008h ; 00FE5h
 rst 018h ; 00FE6h
 call z1012 ; 00FE7h
 ld c,a ; 00FEAh
z0FEB:
 bit 4,(ix+00h) ; 00FEBh
 ret nz ; 00FEFh
 ld a,(ix+06h) ; 00FF0h
 add a,c ; 00FF3h
 bit 4,a ; 00FF4h
 jr z,z0FFA ; 00FF6h
 ld a,00Fh ; 00FF8h
z0FFA:
 or (ix+01h) ; 00FFAh
 add a,010h ; 00FFDh
 bit 0,(ix+00h) ; 00FFFh
 jr nz,z1009 ; 01003h
 ld (07F11h),a ; 01005h
 ret ; 01008h
z1009:
 add a,020h ; 01009h
 ld (07F11h),a ; 0100Bh
 ret ; 0100Eh
z100F:
 ld (ix+017h),a ; 0100Fh
z1012:
 push hl ; 01012h
 ld c,(ix+017h) ; 01013h
 ld b,000h ; 01016h
 add hl,bc ; 01018h
 ld a,(hl) ; 01019h
 pop hl ; 0101Ah
 bit 7,a ; 0101Bh
 jr z,z1040 ; 0101Dh
 cp 083h ; 0101Fh
 jr z,z102F ; 01021h
 cp 081h ; 01023h
 jr z,z103A ; 01025h
 cp 080h ; 01027h
 jr z,z1037 ; 01029h
 inc bc ; 0102Bh
 ld a,(bc) ; 0102Ch
 jr z100F ; 0102Dh
z102F:
 set 4,(ix+00h) ; 0102Fh
 pop hl ; 01033h
 jp z1044 ; 01034h
z1037:
 xor a ; 01037h
 jr z100F ; 01038h
z103A:
 pop hl ; 0103Ah
 set 4,(ix+00h) ; 0103Bh
 ret ; 0103Fh
z1040:
 inc (ix+017h) ; 01040h
 ret ; 01043h
z1044:
 set 4,(ix+00h) ; 01044h
 bit 2,(ix+00h) ; 01048h
 ret nz ; 0104Ch
z104D:
 ld a,01Fh ; 0104Dh
 add a,(ix+01h) ; 0104Fh
 or a ; 01052h
 ret p ; 01053h
 ld (07F11h),a ; 01054h
 bit 0,(ix+00h) ; 01057h
 ret z ; 0105Bh
 ld a,0FFh ; 0105Ch
 ld (07F11h),a ; 0105Eh
 ret ; 01061h
z1062:
 di ; 01062h
 ld a,02Bh ; 01063h
 ld c,000h ; 01065h
 call z00C8 ; 01067h
z106A:
 ei ; 0106Ah
 ld a,(01C3Fh) ; 0106Bh
 or a ; 0106Eh
 jp nz,z10FE ; 0106Fh
 ld a,(01C30h) ; 01072h
 or a ; 01075h
 jr z,z106A ; 01076h
 ld a,02Bh ; 01078h
 ld c,080h ; 0107Ah
 di ; 0107Ch
 call z00C8 ; 0107Dh
 ei ; 01080h
 ld iy,z10EE ; 01081h
 ld hl,01C30h ; 01085h
 ld a,(hl) ; 01088h
 dec a ; 01089h
 set 7,(hl) ; 0108Ah
 ld hl,08000h ; 0108Ch
 rst 018h ; 0108Fh
 ld c,080h ; 01090h
 ld a,(hl) ; 01092h
 ld (010A3h),a ; 01093h
 ld (010C0h),a ; 01096h
 inc hl ; 01099h
 ld e,(hl) ; 0109Ah
 inc hl ; 0109Bh
 ld d,(hl) ; 0109Ch
 inc hl ; 0109Dh
 ld a,(hl) ; 0109Eh
 inc hl ; 0109Fh
 ld h,(hl) ; 010A0h
 ld l,a ; 010A1h
z10A2:
 ld b,00Ah ; 010A2h
 ei ; 010A4h
z10A5:
 djnz z10A5 ; 010A5h
 di ; 010A7h
 ld a,02Ah ; 010A8h
 ld (04000h),a ; 010AAh
 ld a,(hl) ; 010ADh
 rlca ; 010AEh
 rlca ; 010AFh
 rlca ; 010B0h
 rlca ; 010B1h
 and 00Fh ; 010B2h
 ld (010BAh),a ; 010B4h
 ld a,c ; 010B7h
 add a,(iy+00h) ; 010B8h
 ld (04001h),a ; 010BBh
 ld c,a ; 010BEh
 ld b,00Ah ; 010BFh
 ei ; 010C1h
z10C2:
 djnz z10C2 ; 010C2h
 di ; 010C4h
 ld a,02Ah ; 010C5h
 ld (04000h),a ; 010C7h
 ld a,(hl) ; 010CAh
 and 00Fh ; 010CBh
 ld (010D3h),a ; 010CDh
 ld a,c ; 010D0h
 add a,(iy+00h) ; 010D1h
 ld (04001h),a ; 010D4h
 ei ; 010D7h
 ld c,a ; 010D8h
 ld a,(01C30h) ; 010D9h
 or a ; 010DCh
 jp p,z106A ; 010DDh
 inc hl ; 010E0h
 dec de ; 010E1h
 ld a,d ; 010E2h
 or e ; 010E3h
 jp nz,z10A2 ; 010E4h
 xor a ; 010E7h
 ld (01C30h),a ; 010E8h
 jp z1062 ; 010EBh
z10EE:
 db 000h,001h,002h,004h,008h,010h,020h,040h,080h,0FFh,0FEh,0FCh,0F8h,0F0h,0E0h,0C0h ; 010EEh data
z10FE:
 di ; 010FEh
 call z09C7 ; 010FFh
 ld a,02Bh ; 01102h
 ld (04000h),a ; 01104h
 nop ; 01107h
 ld a,080h ; 01108h
 ld (04001h),a ; 0110Ah
 ld a,01Fh ; 0110Dh
 ld b,008h ; 0110Fh
z1111:
 ld (06000h),a ; 01111h
 rrca ; 01114h
 djnz z1111 ; 01115h
 xor a ; 01117h
 ld (06000h),a ; 01118h
 ld hl,08000h ; 0111Bh
 ld de,05E2Fh ; 0111Eh
 ld a,02Ah ; 01121h
 ld (04000h),a ; 01123h
 nop ; 01126h
z1127:
 ld a,(hl) ; 01127h
 ld (04001h),a ; 01128h
 ld a,(01C0Ah) ; 0112Bh
 cp 0FEh ; 0112Eh
 jr z,z113E ; 01130h
 nop ; 01132h
 nop ; 01133h
 ld b,00Ch ; 01134h
z1136:
 djnz z1136 ; 01136h
 inc hl ; 01138h
 dec de ; 01139h
 ld a,d ; 0113Ah
 or e ; 0113Bh
 jr nz,z1127 ; 0113Ch
z113E:
 xor a ; 0113Eh
 ld (01C3Fh),a ; 0113Fh
 ld hl,01C0Dh ; 01142h
 call z09D3 ; 01145h
 jp z1062 ; 01148h
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0114Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0115Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0116Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0117Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0118Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0119Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011ABh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011BBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011CBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011DBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011EBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 011FBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0120Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0121Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0122Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0123Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0124Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0125Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0126Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0127Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0128Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 0129Bh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 012ABh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 012BBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 012CBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 012DBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh ; 012EBh data
 db 0FFh,0FFh,0FFh,0FFh,0FFh,01Ah,016h,0D8h,017h,01Ah,016h,07Eh,016h,00Eh,013h,087h ; 012FBh data
 db 013h,033h,000h,01Fh,013h,01Eh,013h,02Bh,013h,038h,013h,046h,013h,052h,013h,064h ; 0130Bh data
 db 013h,075h,013h,000h,001h,002h,001h,000h,0FFh,0FEh,0FDh,0FCh,0FDh,0FEh,0FFh,083h ; 0131Bh data
 db 000h,000h,000h,000h,013h,026h,039h,04Ch,05Fh,072h,07Fh,072h,083h,001h,002h,003h ; 0132Bh data
 db 002h,001h,000h,0FFh,0FEh,0FDh,0FEh,0FFh,000h,082h,000h,000h,000h,001h,003h,001h ; 0133Bh data
 db 000h,0FFh,0FDh,0FFh,000h,082h,002h,000h,000h,000h,000h,000h,00Ah,014h,01Eh,014h ; 0134Bh data
 db 00Ah,000h,0F6h,0ECh,0E2h,0ECh,0F6h,082h,004h,000h,000h,000h,000h,016h,02Ch,042h ; 0135Bh data
 db 02Ch,016h,000h,0EAh,0D4h,0BEh,0D4h,0EAh,082h,003h,001h,002h,003h,004h,003h,002h ; 0136Bh data
 db 001h,000h,0FFh,0FEh,0FDh,0FCh,0FDh,0FEh,0FFh,000h,082h,001h,0D5h,013h,0D7h,013h ; 0137Bh data
 db 0DEh,013h,0F7h,013h,003h,014h,00Eh,014h,01Dh,014h,026h,014h,037h,014h,042h,014h ; 0138Bh data
 db 057h,014h,061h,014h,06Ah,014h,06Ch,014h,06Eh,014h,075h,014h,094h,014h,09Bh,014h ; 0139Bh data
 db 0A6h,014h,0B5h,014h,0BBh,014h,0CCh,014h,0D7h,014h,0ECh,014h,005h,015h,00Eh,015h ; 013ABh data
 db 015h,015h,01Eh,015h,02Fh,015h,05Ch,015h,05Fh,015h,063h,015h,070h,015h,082h,015h ; 013BBh data
 db 089h,015h,092h,015h,096h,015h,0A8h,015h,00Dh,016h,002h,083h,000h,002h,004h,006h ; 013CBh data
 db 008h,010h,083h,002h,001h,000h,000h,001h,002h,002h,002h,002h,002h,002h,002h,002h ; 013DBh data
 db 002h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h,081h,000h,000h,002h,003h ; 013EBh data
 db 004h,004h,005h,005h,005h,006h,006h,081h,003h,000h,001h,001h,001h,002h,003h,004h ; 013FBh data
 db 004h,005h,081h,000h,000h,001h,001h,002h,003h,004h,005h,005h,006h,008h,007h,007h ; 0140Bh data
 db 006h,081h,001h,00Ch,003h,00Fh,002h,007h,003h,00Fh,080h,000h,000h,000h,002h,003h ; 0141Bh data
 db 003h,004h,005h,006h,007h,008h,009h,00Ah,00Bh,00Eh,00Fh,083h,003h,002h,001h,001h ; 0142Bh data
 db 000h,000h,001h,002h,003h,004h,081h,001h,000h,000h,000h,000h,001h,001h,001h,002h ; 0143Bh data
 db 002h,002h,003h,003h,003h,003h,004h,004h,004h,005h,005h,081h,010h,020h,030h,040h ; 0144Bh data
 db 030h,020h,010h,000h,0F0h,080h,000h,000h,001h,001h,003h,003h,004h,005h,083h,000h ; 0145Bh data
 db 081h,002h,083h,000h,002h,004h,006h,008h,010h,083h,009h,009h,009h,008h,008h,008h ; 0146Bh data
 db 007h,007h,007h,006h,006h,006h,005h,005h,005h,004h,004h,004h,003h,003h,003h,002h ; 0147Bh data
 db 002h,002h,001h,001h,001h,000h,000h,000h,081h,001h,001h,001h,000h,000h,000h,081h ; 0148Bh data
 db 003h,000h,001h,001h,001h,002h,003h,004h,004h,005h,081h,000h,000h,001h,001h,002h ; 0149Bh data
 db 003h,004h,005h,005h,006h,008h,007h,007h,006h,081h,00Ah,005h,000h,004h,008h,083h ; 014ABh data
 db 000h,000h,000h,002h,003h,003h,004h,005h,006h,007h,008h,009h,00Ah,00Bh,00Eh,00Fh ; 014BBh data
 db 083h,003h,002h,001h,001h,000h,000h,001h,002h,003h,004h,081h,001h,000h,000h,000h ; 014CBh data
 db 000h,001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h,005h,005h ; 014DBh data
 db 081h,010h,020h,030h,040h,030h,020h,010h,000h,010h,020h,030h,040h,030h,020h,010h ; 014EBh data
 db 000h,010h,020h,030h,040h,030h,020h,010h,000h,080h,000h,000h,001h,001h,003h,003h ; 014FBh data
 db 004h,005h,083h,000h,002h,004h,006h,008h,016h,083h,000h,000h,001h,001h,003h,003h ; 0150Bh data
 db 004h,005h,083h,004h,004h,004h,004h,003h,003h,003h,003h,002h,002h,002h,002h,001h ; 0151Bh data
 db 001h,001h,001h,083h,000h,000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,002h ; 0152Bh data
 db 003h,003h,003h,003h,004h,004h,004h,004h,005h,005h,005h,005h,006h,006h,006h,006h ; 0153Bh data
 db 007h,007h,007h,007h,008h,008h,008h,008h,009h,009h,009h,009h,00Ah,00Ah,00Ah,00Ah ; 0154Bh data
 db 081h,000h,00Ah,083h,000h,002h,004h,081h,030h,020h,010h,000h,000h,000h,000h,000h ; 0155Bh data
 db 008h,010h,020h,030h,081h,000h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h ; 0156Bh data
 db 006h,006h,006h,008h,008h,00Ah,083h,000h,002h,003h,004h,006h,007h,081h,002h,001h ; 0157Bh data
 db 000h,000h,000h,002h,004h,007h,081h,00Fh,001h,005h,083h,008h,006h,002h,003h,004h ; 0158Bh data
 db 005h,006h,007h,008h,009h,00Ah,00Bh,00Ch,00Dh,00Eh,00Fh,010h,083h,000h,000h,000h ; 0159Bh data
 db 000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h ; 015ABh data
 db 001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,003h,003h,003h,003h,003h ; 015BBh data
 db 003h,003h,003h,003h,003h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,005h ; 015CBh data
 db 005h,005h,005h,005h,005h,005h,005h,005h,005h,006h,006h,006h,006h,006h,006h,006h ; 015DBh data
 db 006h,006h,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,008h,008h ; 015EBh data
 db 008h,008h,008h,008h,008h,008h,008h,009h,009h,009h,009h,009h,009h,009h,009h,009h ; 015FBh data
 db 009h,083h,000h,002h,002h,002h,003h,003h,003h,004h,004h,004h,005h,005h,083h,000h ; 0160Bh data
 db 080h,06Dh,09Bh,0BCh,0B0h,0C6h,0C0h,064h,0D3h,07Bh,0D9h,08Fh,0E4h,0A9h,0DDh,0F1h ; 0161Bh data
 db 0EBh,089h,0F1h,0AAh,086h,000h,080h,045h,093h,0C8h,08Dh,0A7h,097h,0AFh,09Dh,031h ; 0162Bh data
 db 0A3h,09Bh,0A9h,08Eh,0AFh,09Ch,0B9h,029h,0CBh,04Fh,0CFh,03Ah,0D4h,04Ch,0D8h,07Ch ; 0163Bh data
 db 0DBh,0F0h,0F6h,078h,0E0h,0DBh,0E5h,000h,080h,0E8h,08Ah,0FDh,097h,0F7h,099h,0FDh ; 0164Bh data
 db 0A4h,0ECh,0B0h,024h,0C3h,047h,0DAh,08Fh,0E1h,087h,0E5h,020h,0EAh,07Bh,0ECh,073h ; 0165Bh data
 db 0EEh,095h,0F0h,098h,0F2h,064h,0F3h,0E4h,0F5h,0A0h,0F1h,027h,0F0h,061h,0FAh,0BEh ; 0166Bh data
 db 0FAh,0FEh,0FBh,030h,0DEh,05Eh,0DEh,06Fh,0DEh,0A1h,0DEh,0C5h,0DEh,0F4h,0DEh,02Ah ; 0167Bh data
 db 0DFh,06Bh,0DFh,096h,0DFh,0E5h,0DFh,023h,0E0h,05Dh,0E0h,088h,0E0h,0ABh,0E0h,0CEh ; 0168Bh data
 db 0E0h,0F1h,0E0h,009h,0E1h,022h,0E1h,04Fh,0E1h,077h,0E1h,0A4h,0E1h,0C4h,0E1h,0DEh ; 0169Bh data
 db 0E1h,006h,0E2h,02Eh,0E2h,078h,0E2h,0A2h,0E2h,0CFh,0E2h,013h,0E3h,022h,0E3h,05Ah ; 016ABh data
 db 0E3h,08Bh,0E3h,0A8h,0E3h,0E8h,0E3h,02Bh,0E4h,053h,0E4h,063h,0E4h,081h,0E4h,09Ah ; 016BBh data
 db 0E4h,0F6h,0E4h,023h,0E5h,030h,0E5h,058h,0E5h,081h,0E5h,0B2h,0E5h,0DAh,0E5h,01Bh ; 016CBh data
 db 0E6h,04Ch,0E6h,062h,0E6h,08Ch,0E6h,0ABh,0E6h,0E1h,0E6h,030h,0E7h,05Ch,0E7h,0B0h ; 016DBh data
 db 0E7h,0DDh,0E7h,011h,0E8h,023h,0E8h,033h,0E8h,052h,0E8h,086h,0E8h,096h,0E8h,0E0h ; 016EBh data
 db 0E8h,0EAh,0E8h,017h,0E9h,04Bh,0E9h,078h,0E9h,0A7h,0E9h,0D1h,0E9h,01Bh,0EAh,048h ; 016FBh data
 db 0EAh,093h,0EAh,0C7h,0EAh,0F7h,0EAh,028h,0EBh,055h,0EBh,06Dh,0EBh,08Bh,0EBh,0BAh ; 0170Bh data
 db 0EBh,005h,0ECh,032h,0ECh,07Eh,0ECh,0ABh,0ECh,0D8h,0ECh,005h,0EDh,03Bh,0EDh,068h ; 0171Bh data
 db 0EDh,075h,0EDh,0A9h,0EDh,0DFh,0EDh,010h,0EEh,02Ah,0EEh,05Bh,0EEh,091h,0EEh,0C3h ; 0172Bh data
 db 0EEh,0F9h,0EEh,02Dh,0EFh,077h,0EFh,0A6h,0EFh,0D5h,0EFh,009h,0F0h,01Ch,0F0h,068h ; 0173Bh data
 db 0F0h,090h,0F0h,0AFh,0F0h,014h,0F1h,04Bh,0F1h,07Fh,0F1h,0C0h,0F1h,0FCh,0F1h,014h ; 0174Bh data
 db 0F2h,03Ch,0F2h,074h,0F2h,0A1h,0F2h,0CEh,0F2h,0FBh,0F2h,013h,0F3h,03Bh,0F3h,065h ; 0175Bh data
 db 0F3h,08Fh,0F3h,0EAh,0F3h,02Ah,0F4h,09Ch,0F4h,0ABh,0F4h,0DAh,0F4h,007h,0F5h,082h ; 0176Bh data
 db 0F5h,0D7h,0F5h,003h,0F6h,07Dh,0F6h,0AAh,0F6h,0D2h,0F6h,013h,0F7h,045h,0F7h,06Ch ; 0177Bh data
 db 0F7h,094h,0F7h,0BEh,0F7h,0CEh,0F7h,0F9h,0F7h,037h,0F8h,06Ah,0F8h,09Ch,0F8h,0D1h ; 0178Bh data
 db 0F8h,007h,0F9h,01Eh,0F9h,04Eh,0F9h,07Eh,0F9h,0B7h,0F9h,0F2h,0F9h,021h,0FAh,02Bh ; 0179Bh data
 db 0FAh,066h,0FAh,09Ch,0FAh,0D7h,0FAh,012h,0FBh,045h,0FBh,060h,0FBh,06Ah,0FBh,0A1h ; 017ABh data
 db 0FBh,0BEh,0FBh,0F4h,0FBh,02Dh,0FCh,064h,0FCh,09Dh,0FCh,0CEh,0FCh,0FFh,0FCh,032h ; 017BBh data
 db 0FDh,062h,0FDh,094h,0FDh,094h,0FDh,094h,0FDh,094h,0FDh,094h,0FDh,03Ch,001h,000h ; 017CBh data
 db 000h,000h,01Fh,01Fh,015h,01Fh,011h,00Dh,012h,005h,007h,004h,009h,002h,055h,03Ah ; 017DBh data
 db 025h,01Ah,01Ah,080h,007h,080h,03Dh,001h,001h,001h,001h,094h,019h,019h,019h,00Fh ; 017EBh data
 db 00Dh,00Dh,00Dh,007h,004h,004h,004h,025h,01Ah,01Ah,01Ah,015h,080h,080h,080h,003h ; 017FBh data
 db 000h,0D7h,033h,002h,05Fh,09Fh,05Fh,01Fh,013h,00Fh,00Ah,00Ah,010h,00Fh,002h,009h ; 0180Bh data
 db 035h,015h,025h,01Ah,013h,016h,015h,080h,034h,070h,072h,031h,031h,01Fh,01Fh,01Fh ; 0181Bh data
 db 01Fh,010h,006h,006h,006h,001h,006h,006h,006h,035h,01Ah,015h,01Ah,010h,083h,018h ; 0182Bh data
 db 083h,03Eh,077h,071h,032h,031h,01Fh,01Fh,01Fh,01Fh,00Dh,006h,000h,000h,008h,006h ; 0183Bh data
 db 000h,000h,015h,00Ah,00Ah,00Ah,01Bh,080h,080h,080h,034h,033h,041h,07Eh,074h,05Bh ; 0184Bh data
 db 09Fh,05Fh,01Fh,004h,007h,007h,008h,000h,000h,000h,000h,0FFh,0FFh,0EFh,0FFh,023h ; 0185Bh data
 db 080h,029h,087h,03Ah,001h,007h,031h,071h,08Eh,08Eh,08Dh,053h,00Eh,00Eh,00Eh,003h ; 0186Bh data
 db 000h,000h,000h,007h,01Fh,0FFh,01Fh,00Fh,018h,028h,027h,080h,03Ch,032h,032h,071h ; 0187Bh data
 db 042h,01Fh,018h,01Fh,01Eh,007h,01Fh,007h,01Fh,000h,000h,000h,000h,01Fh,00Fh,01Fh ; 0188Bh data
 db 00Fh,01Eh,080h,00Ch,080h,03Ch,071h,072h,03Fh,034h,08Dh,052h,09Fh,01Fh,009h,000h ; 0189Bh data
 db 000h,00Dh,000h,000h,000h,000h,023h,008h,002h,0F7h,015h,080h,01Dh,087h,03Dh,001h ; 018ABh data
 db 001h,000h,000h,08Eh,052h,014h,04Ch,008h,008h,00Eh,003h,000h,000h,000h,000h,01Fh ; 018BBh data
 db 01Fh,01Fh,01Fh,01Bh,080h,080h,09Bh,03Ah,001h,001h,001h,002h,08Dh,007h,007h,052h ; 018CBh data
 db 009h,000h,000h,003h,001h,002h,002h,000h,052h,002h,002h,028h,018h,022h,018h,080h ; 018DBh data
 db 03Ch,036h,031h,076h,071h,094h,09Fh,096h,09Fh,012h,000h,014h,00Fh,004h,00Ah,004h ; 018EBh data
 db 00Dh,02Fh,00Fh,04Fh,02Fh,033h,080h,01Ah,080h,034h,033h,041h,07Eh,074h,05Bh,09Fh ; 018FBh data
 db 05Fh,01Fh,004h,007h,007h,008h,000h,000h,000h,000h,0FFh,0FFh,0EFh,0FFh,023h,090h ; 0190Bh data
 db 029h,097h,038h,063h,031h,031h,031h,010h,013h,01Ah,01Bh,00Eh,000h,000h,000h,000h ; 0191Bh data
 db 000h,000h,000h,03Fh,00Fh,00Fh,00Fh,01Ah,019h,01Ah,080h,03Ah,031h,025h,073h,041h ; 0192Bh data
 db 05Fh,01Fh,01Fh,09Ch,008h,005h,004h,005h,003h,004h,002h,002h,02Fh,02Fh,01Fh,02Fh ; 0193Bh data
 db 029h,027h,01Fh,080h,004h,071h,041h,031h,031h,012h,012h,012h,012h,000h,000h,000h ; 0194Bh data
 db 000h,000h,000h,000h,000h,00Fh,00Fh,00Fh,00Fh,023h,080h,023h,080h,014h,075h,072h ; 0195Bh data
 db 035h,032h,09Fh,09Fh,09Fh,09Fh,005h,005h,000h,00Ah,005h,005h,007h,005h,02Fh,0FFh ; 0196Bh data
 db 00Fh,02Fh,01Eh,080h,014h,080h,03Dh,001h,000h,001h,002h,012h,01Fh,01Fh,014h,007h ; 0197Bh data
 db 002h,002h,00Ah,005h,005h,005h,005h,02Fh,02Fh,02Fh,0AFh,01Ch,080h,082h,080h,01Ch ; 0198Bh data
 db 073h,072h,033h,032h,094h,099h,094h,099h,008h,00Ah,008h,00Ah,000h,005h,000h,005h ; 0199Bh data
 db 03Fh,04Fh,03Fh,04Fh,01Eh,080h,019h,080h,031h,033h,001h,000h,000h,09Fh,01Fh,01Fh ; 019ABh data
 db 01Fh,00Dh,00Ah,00Ah,00Ah,00Ah,007h,007h,007h,0FFh,0AFh,0AFh,0AFh,01Eh,01Eh,01Eh ; 019BBh data
 db 080h,03Ah,070h,076h,030h,071h,01Fh,095h,01Fh,01Fh,00Eh,00Fh,005h,00Ch,007h,006h ; 019CBh data
 db 006h,007h,02Fh,04Fh,01Fh,05Fh,021h,012h,028h,080h,028h,071h,000h,030h,001h,01Fh ; 019DBh data
 db 01Fh,01Dh,01Fh,013h,013h,006h,005h,003h,003h,002h,005h,04Fh,04Fh,02Fh,03Fh,00Eh ; 019EBh data
 db 014h,01Eh,080h,03Eh,038h,001h,07Ah,034h,059h,0D9h,05Fh,09Ch,00Fh,004h,00Fh,00Ah ; 019FBh data
 db 002h,002h,005h,005h,0AFh,0AFh,066h,066h,028h,080h,0A3h,080h,039h,032h,031h,072h ; 01A0Bh data
 db 071h,01Fh,01Fh,01Fh,01Fh,000h,000h,000h,000h,000h,000h,000h,000h,00Fh,00Fh,00Fh ; 01A1Bh data
 db 00Fh,01Bh,032h,028h,080h,007h,034h,074h,032h,071h,01Fh,01Fh,01Fh,01Fh,00Ah,00Ah ; 01A2Bh data
 db 005h,003h,000h,000h,000h,000h,03Fh,03Fh,02Fh,02Fh,08Ah,08Ah,080h,080h,03Ah,031h ; 01A3Bh data
 db 037h,031h,031h,08Dh,08Dh,08Eh,053h,00Eh,00Eh,00Eh,003h,000h,000h,000h,000h,01Fh ; 01A4Bh data
 db 0FFh,01Fh,00Fh,017h,028h,026h,080h,03Bh,03Ah,031h,071h,074h,0DFh,01Fh,01Fh,0DFh ; 01A5Bh data
 db 000h,00Ah,00Ah,005h,000h,005h,005h,003h,00Fh,05Fh,01Fh,05Fh,032h,01Eh,00Fh,080h ; 01A6Bh data
 db 005h,004h,001h,002h,004h,08Dh,01Fh,015h,052h,006h,000h,000h,004h,002h,008h,000h ; 01A7Bh data
 db 000h,01Fh,00Fh,00Fh,02Fh,016h,090h,084h,08Ch,02Ch,071h,074h,032h,032h,01Fh,012h ; 01A8Bh data
 db 01Fh,012h,000h,00Ah,000h,00Ah,000h,000h,000h,000h,00Fh,01Fh,00Fh,01Fh,016h,080h ; 01A9Bh data
 db 017h,080h,03Ah,001h,007h,001h,001h,08Eh,08Eh,08Dh,053h,00Eh,00Eh,00Eh,003h,000h ; 01AABh data
 db 000h,000h,007h,01Fh,0FFh,01Fh,00Fh,018h,028h,027h,08Fh,036h,07Ah,032h,051h,011h ; 01ABBh data
 db 01Fh,01Fh,059h,01Ch,00Ah,00Dh,006h,00Ah,007h,000h,002h,002h,0AFh,05Fh,05Fh,05Fh ; 01ACBh data
 db 01Eh,08Bh,081h,080h,03Ch,071h,072h,03Fh,034h,08Dh,052h,09Fh,01Fh,009h,000h,000h ; 01ADBh data
 db 00Dh,000h,000h,000h,000h,023h,008h,002h,0F7h,015h,085h,01Dh,08Ah,03Eh,077h,071h ; 01AEBh data
 db 032h,031h,01Fh,01Fh,01Fh,01Fh,00Dh,006h,000h,000h,008h,006h,000h,000h,015h,00Ah ; 01AFBh data
 db 00Ah,00Ah,01Bh,08Fh,08Fh,08Fh,007h,034h,074h,032h,071h,01Fh,01Fh,01Fh,01Fh,00Ah ; 01B0Bh data
 db 00Ah,005h,003h,000h,000h,000h,000h,03Fh,03Fh,02Fh,02Fh,08Ah,08Ah,08Ah,08Ah,020h ; 01B1Bh data
 db 036h,035h,030h,031h,0DFh,0DFh,09Fh,09Fh,007h,006h,009h,006h,007h,006h,006h,008h ; 01B2Bh data
 db 020h,010h,010h,0F8h,019h,037h,013h,080h ; 01B3Bh data
Z80_DriverEnd:
 if $ <> 01B43h
  fatal "Z80 driver size changed"
 endif
 END
