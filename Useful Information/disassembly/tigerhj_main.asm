0000: d3 06        out  ($06),a
0002: ed 56        im   1
0004: fb           ei
0005: c3 87 a7     jp   $A787
0008: e5           push hl
0009: 2a f5 c1     ld   hl,($C1F5)
000c: 19           add  hl,de
000d: 29           add  hl,hl
000e: eb           ex   de,hl
000f: 59           ld   e,c
0010: 6f           ld   l,a
0011: 78           ld   a,b
0012: 26 00        ld   h,$00
0014: 8c           adc  a,h
0015: 29           add  hl,hl
0016: 29           add  hl,hl
0017: 01 00 e0     ld   bc,$E000
001a: 09           add  hl,bc
001b: 73           ld   (hl),e
001c: 23           inc  hl
001d: 72           ld   (hl),d
001e: 23           inc  hl
001f: 77           ld   (hl),a
0020: 23           inc  hl
0021: eb           ex   de,hl
0022: c1           pop  bc
0023: 2a fb c1     ld   hl,($C1FB)
0026: 09           add  hl,bc
0027: 29           add  hl,hl
0028: eb           ex   de,hl
0029: 72           ld   (hl),d
002a: c9           ret
002b: f5           push af
002c: db 00        in   a,($00)
002e: 0f           rrca
002f: 38 fb        jr   c,$002C
0031: db 00        in   a,($00)
0033: 0f           rrca
0034: 30 fb        jr   nc,$0031
0036: f1           pop  af
0037: c9           ret
0038: d3 06        out  ($06),a
003a: f5           push af
003b: 21 a7 c7     ld   hl,$C7A7
003e: 06 06        ld   b,$06
0040: 7e           ld   a,(hl)
0041: b7           or   a
0042: 28 36        jr   z,$007A
0044: c5           push bc
0045: e5           push hl
0046: 6f           ld   l,a
0047: 26 00        ld   h,$00
0049: 5f           ld   e,a
004a: 54           ld   d,h
004b: 29           add  hl,hl
004c: 29           add  hl,hl
004d: 19           add  hl,de
004e: 11 f0 36     ld   de,$36F0
0051: 19           add  hl,de
0052: 7e           ld   a,(hl)
0053: 23           inc  hl
0054: 4e           ld   c,(hl)
0055: 23           inc  hl
0056: 46           ld   b,(hl)
0057: 23           inc  hl
0058: 5e           ld   e,(hl)
0059: 23           inc  hl
005a: 56           ld   d,(hl)
005b: 2a 05 c2     ld   hl,($C205)
005e: 09           add  hl,bc
005f: 01 40 00     ld   bc,$0040
0062: 08           ex   af,af'
0063: 1a           ld   a,(de)
0064: fe ff        cp   $FF
0066: 28 0c        jr   z,$0074
0068: 77           ld   (hl),a
0069: 08           ex   af,af'
006a: cb dc        set  3,h
006c: 77           ld   (hl),a
006d: cb 9c        res  3,h
006f: 09           add  hl,bc
0070: 13           inc  de
0071: c3 62 00     jp   $0062
0074: e1           pop  hl
0075: 70           ld   (hl),b
0076: 23           inc  hl
0077: c1           pop  bc
0078: 10 c6        djnz $0040
007a: 2a 35 c1     ld   hl,($C135)
007d: 7c           ld   a,h
007e: b7           or   a
007f: 28 12        jr   z,$0093
0081: 11 00 c0     ld   de,$C000
0084: cd 9d 06     call $069D
0087: 2a 35 c1     ld   hl,($C135)
008a: cb dc        set  3,h
008c: cd 9d 06     call $069D
008f: af           xor  a
0090: 32 36 c1     ld   ($C136),a
0093: 21 39 c1     ld   hl,$C139
0096: 7e           ld   a,(hl)
0097: b7           or   a
0098: 28 27        jr   z,$00C1
009a: 36 00        ld   (hl),$00
009c: 47           ld   b,a
009d: 23           inc  hl
009e: 4e           ld   c,(hl)
009f: 2a 37 c1     ld   hl,($C137)
00a2: ed 5b 3b c1  ld   de,($C13B)
00a6: c5           push bc
00a7: e5           push hl
00a8: 1a           ld   a,(de)
00a9: 77           ld   (hl),a
00aa: 13           inc  de
00ab: cb dc        set  3,h
00ad: 1a           ld   a,(de)
00ae: 77           ld   (hl),a
00af: cb 9c        res  3,h
00b1: 13           inc  de
00b2: 3e 40        ld   a,$40
00b4: 85           add  a,l
00b5: 6f           ld   l,a
00b6: 30 01        jr   nc,$00B9
00b8: 24           inc  h
00b9: 0d           dec  c
00ba: 20 ec        jr   nz,$00A8
00bc: e1           pop  hl
00bd: 23           inc  hl
00be: c1           pop  bc
00bf: 10 e5        djnz $00A6
00c1: 2a 32 c1     ld   hl,($C132)
00c4: 22 00 e8     ld   ($E800),hl
00c7: 3a 34 c1     ld   a,($C134)
00ca: 32 02 e8     ld   ($E802),a
00cd: 3a 1b c2     ld   a,($C21B)
00d0: e6 02        and  $02
00d2: c2 46 01     jp   nz,$0146
00d5: 01 40 00     ld   bc,$0040
00d8: 3a 1d c2     ld   a,($C21D)
00db: e6 40        and  $40
00dd: 20 20        jr   nz,$00FF
00df: 2a 05 c2     ld   hl,($C205)
00e2: 11 62 f0     ld   de,$F062
00e5: 19           add  hl,de
00e6: 11 54 c1     ld   de,$C154
00e9: 1a           ld   a,(de)
00ea: 77           ld   (hl),a
00eb: 1c           inc  e
00ec: 09           add  hl,bc
00ed: 1a           ld   a,(de)
00ee: 77           ld   (hl),a
00ef: 1c           inc  e
00f0: 09           add  hl,bc
00f1: 1a           ld   a,(de)
00f2: 77           ld   (hl),a
00f3: 1c           inc  e
00f4: 09           add  hl,bc
00f5: 1a           ld   a,(de)
00f6: 77           ld   (hl),a
00f7: 1c           inc  e
00f8: 09           add  hl,bc
00f9: 1a           ld   a,(de)
00fa: 77           ld   (hl),a
00fb: 1c           inc  e
00fc: 09           add  hl,bc
00fd: 1a           ld   a,(de)
00fe: 77           ld   (hl),a
00ff: 2a 05 c2     ld   hl,($C205)
0102: 11 22 f3     ld   de,$F322
0105: 19           add  hl,de
0106: 11 5a c1     ld   de,$C15A
0109: 1a           ld   a,(de)
010a: 77           ld   (hl),a
010b: 1c           inc  e
010c: 09           add  hl,bc
010d: 1a           ld   a,(de)
010e: 77           ld   (hl),a
010f: 1c           inc  e
0110: 09           add  hl,bc
0111: 1a           ld   a,(de)
0112: 77           ld   (hl),a
0113: 1c           inc  e
0114: 09           add  hl,bc
0115: 1a           ld   a,(de)
0116: 77           ld   (hl),a
0117: 1c           inc  e
0118: 09           add  hl,bc
0119: 1a           ld   a,(de)
011a: 77           ld   (hl),a
011b: 1c           inc  e
011c: 09           add  hl,bc
011d: 1a           ld   a,(de)
011e: 77           ld   (hl),a
011f: 3a 1d c2     ld   a,($C21D)
0122: e6 40        and  $40
0124: 28 20        jr   z,$0146
0126: 2a 05 c2     ld   hl,($C205)
0129: 11 a2 f5     ld   de,$F5A2
012c: 19           add  hl,de
012d: 11 60 c1     ld   de,$C160
0130: 1a           ld   a,(de)
0131: 77           ld   (hl),a
0132: 1c           inc  e
0133: 09           add  hl,bc
0134: 1a           ld   a,(de)
0135: 77           ld   (hl),a
0136: 1c           inc  e
0137: 09           add  hl,bc
0138: 1a           ld   a,(de)
0139: 77           ld   (hl),a
013a: 1c           inc  e
013b: 09           add  hl,bc
013c: 1a           ld   a,(de)
013d: 77           ld   (hl),a
013e: 1c           inc  e
013f: 09           add  hl,bc
0140: 1a           ld   a,(de)
0141: 77           ld   (hl),a
0142: 1c           inc  e
0143: 09           add  hl,bc
0144: 1a           ld   a,(de)
0145: 77           ld   (hl),a
0146: 3a 42 c1     ld   a,($C142)
0149: b7           or   a
014a: 28 31        jr   z,$017D
014c: 2a 43 c1     ld   hl,($C143)
014f: 3a 45 c1     ld   a,($C145)
0152: 77           ld   (hl),a
0153: 11 40 00     ld   de,$0040
0156: 19           add  hl,de
0157: 3a 46 c1     ld   a,($C146)
015a: 77           ld   (hl),a
015b: 19           add  hl,de
015c: 3a 47 c1     ld   a,($C147)
015f: 77           ld   (hl),a
0160: 01 45 f4     ld   bc,$F445
0163: 2a 05 c2     ld   hl,($C205)
0166: 09           add  hl,bc
0167: 3a 48 c1     ld   a,($C148)
016a: 77           ld   (hl),a
016b: 2b           dec  hl
016c: 3a 49 c1     ld   a,($C149)
016f: 77           ld   (hl),a
0170: 11 c1 ff     ld   de,$FFC1
0173: 19           add  hl,de
0174: 3a 4a c1     ld   a,($C14A)
0177: 77           ld   (hl),a
0178: 2b           dec  hl
0179: 3a 4b c1     ld   a,($C14B)
017c: 77           ld   (hl),a
017d: 21 24 c1     ld   hl,$C124
0180: 7e           ld   a,(hl)
0181: 23           inc  hl
0182: be           cp   (hl)
0183: 28 2c        jr   z,$01B1
0185: 34           inc  (hl)
0186: 2a 26 c1     ld   hl,($C126)
0189: 3e 18        ld   a,$18
018b: 36 52        ld   (hl),$52
018d: cb dc        set  3,h
018f: 77           ld   (hl),a
0190: cb 9c        res  3,h
0192: 23           inc  hl
0193: 36 50        ld   (hl),$50
0195: cb dc        set  3,h
0197: 77           ld   (hl),a
0198: cb 9c        res  3,h
019a: 11 3f 00     ld   de,$003F
019d: 19           add  hl,de
019e: 36 53        ld   (hl),$53
01a0: cb dc        set  3,h
01a2: 77           ld   (hl),a
01a3: cb 9c        res  3,h
01a5: 23           inc  hl
01a6: 36 51        ld   (hl),$51
01a8: cb dc        set  3,h
01aa: 77           ld   (hl),a
01ab: cb 9c        res  3,h
01ad: 19           add  hl,de
01ae: 22 26 c1     ld   ($C126),hl
01b1: 21 4a c2     ld   hl,$C24A
01b4: 7e           ld   a,(hl)
01b5: fe 03        cp   $03
01b7: 20 2e        jr   nz,$01E7
01b9: 36 01        ld   (hl),$01
01bb: 2a 05 c2     ld   hl,($C205)
01be: 11 81 f6     ld   de,$F681
01c1: 19           add  hl,de
01c2: 0e 98        ld   c,$98
01c4: 36 6e        ld   (hl),$6E
01c6: cb dc        set  3,h
01c8: 71           ld   (hl),c
01c9: 23           inc  hl
01ca: 71           ld   (hl),c
01cb: cb 9c        res  3,h
01cd: 36 6c        ld   (hl),$6C
01cf: 11 3f 00     ld   de,$003F
01d2: 19           add  hl,de
01d3: 36 6f        ld   (hl),$6F
01d5: cb dc        set  3,h
01d7: 71           ld   (hl),c
01d8: 23           inc  hl
01d9: 71           ld   (hl),c
01da: cb 9c        res  3,h
01dc: 36 6d        ld   (hl),$6D
01de: 19           add  hl,de
01df: 3a 30 c2     ld   a,($C230)
01e2: 77           ld   (hl),a
01e3: cb dc        set  3,h
01e5: 36 64        ld   (hl),$64
01e7: 3a 4b c2     ld   a,($C24B)
01ea: b7           or   a
01eb: 28 0c        jr   z,$01F9
01ed: 3a 4c c2     ld   a,($C24C)
01f0: 21 0b f1     ld   hl,$F10B
01f3: 01 06 16     ld   bc,$1606
01f6: cd a1 05     call $05A1
01f9: 11 4c c1     ld   de,$C14C
01fc: 1a           ld   a,(de)
01fd: b7           or   a
01fe: 28 1b        jr   z,$021B
0200: 47           ld   b,a
0201: 21 00 c8     ld   hl,$C800
0204: 7e           ld   a,(hl)
0205: 3c           inc  a
0206: 20 13        jr   nz,$021B
0208: 70           ld   (hl),b
0209: 21 4d c1     ld   hl,$C14D
020c: ed a0        ldi
020e: ed a0        ldi
0210: ed a0        ldi
0212: ed a0        ldi
0214: ed a0        ldi
0216: ed a0        ldi
0218: ed a0        ldi
021a: 12           ld   (de),a
021b: 3e 01        ld   a,$01
021d: 32 d5 c0     ld   ($C0D5),a
0220: 2a d6 c0     ld   hl,($C0D6)
0223: 23           inc  hl
0224: 22 d6 c0     ld   ($C0D6),hl
0227: 21 06 c8     ld   hl,$C806
022a: 7e           ld   a,(hl)
022b: 36 ff        ld   (hl),$FF
022d: b7           or   a
022e: ca 38 02     jp   z,$0238
0231: 3a df c1     ld   a,($C1DF)
0234: b7           or   a
0235: ca 00 00     jp   z,$0000
0238: db 00        in   a,($00)
023a: 0f           rrca
023b: 38 fb        jr   c,$0238
023d: f1           pop  af
023e: fb           ei
023f: c9           ret
0240: 31 00 c8     ld   sp,$C800
0243: cd cd 07     call $07CD
0246: cd 31 05     call $0531
0249: cd 9d 10     call $109D
024c: cd f3 0d     call $0DF3
024f: cd 01 0e     call $0E01
0252: 3a 3c c0     ld   a,($C03C)
0255: 87           add  a,a
0256: 87           add  a,a
0257: 5f           ld   e,a
0258: 21 41 c0     ld   hl,$C041
025b: 85           add  a,l
025c: 6f           ld   l,a
025d: 7e           ld   a,(hl)
025e: 07           rlca
025f: 30 23        jr   nc,$0284
0261: e5           push hl
0262: 7b           ld   a,e
0263: 11 3d c0     ld   de,$C03D
0266: ed a0        ldi
0268: ed a0        ldi
026a: ed a0        ldi
026c: ed a0        ldi
026e: 21 00 03     ld   hl,$0300
0271: 85           add  a,l
0272: 6f           ld   l,a
0273: 11 78 02     ld   de,$0278
0276: d5           push de
0277: e9           jp   (hl)
0278: d1           pop  de
0279: 21 3d c0     ld   hl,$C03D
027c: ed a0        ldi
027e: ed a0        ldi
0280: ed a0        ldi
0282: ed a0        ldi
0284: 21 3c c0     ld   hl,$C03C
0287: 34           inc  (hl)
0288: 7e           ld   a,(hl)
0289: fe 25        cp   $25
028b: c2 55 02     jp   nz,$0255
028e: cd 2d 0a     call $0A2D
0291: af           xor  a
0292: 32 3c c0     ld   ($C03C),a
0295: cd e0 17     call $17E0
0298: 3a 1b c2     ld   a,($C21B)
029b: e6 04        and  $04
029d: 28 14        jr   z,$02B3
029f: 3a 2b c2     ld   a,($C22B)
02a2: 4f           ld   c,a
02a3: 3a d6 c0     ld   a,($C0D6)
02a6: e6 3f        and  $3F
02a8: 28 05        jr   z,$02AF
02aa: ee 20        xor  $20
02ac: 20 05        jr   nz,$02B3
02ae: 0c           inc  c
02af: 79           ld   a,c
02b0: cd 5e 06     call $065E
02b3: 3e 01        ld   a,$01
02b5: cd e4 04     call $04E4
02b8: c3 52 02     jp   $0252
02bb: 01 01 01     ld   bc,$0101
02be: 02           ld   (bc),a
02bf: ff           rst  $38
02c0: 08           ex   af,af'
02c1: ff           rst  $38
02c2: ff           rst  $38
02c3: ff           rst  $38
02c4: ff           rst  $38
02c5: ff           rst  $38
02c6: ff           rst  $38
02c7: ff           rst  $38
02c8: 04           inc  b
02c9: ff           rst  $38
02ca: ff           rst  $38
02cb: ff           rst  $38
02cc: 04           inc  b
02cd: ff           rst  $38
02ce: ff           rst  $38
02cf: ff           rst  $38
02d0: 02           ld   (bc),a
02d1: ff           rst  $38
02d2: 01 04 ff     ld   bc,$FF04
02d5: ff           rst  $38
02d6: ff           rst  $38
02d7: 08           ex   af,af'
02d8: ff           rst  $38
02d9: ff           rst  $38
02da: ff           rst  $38
02db: ff           rst  $38
02dc: ff           rst  $38
02dd: ff           rst  $38
02de: ff           rst  $38
02df: 01 ff ff     ld   bc,$FFFF
02e2: ff           rst  $38
02e3: ff           rst  $38
02e4: ff           rst  $38
02e5: ff           rst  $38
02e6: ff           rst  $38
02e7: ff           rst  $38
02e8: ff           rst  $38
02e9: ff           rst  $38
02ea: ff           rst  $38
02eb: ff           rst  $38
02ec: ff           rst  $38
02ed: ff           rst  $38
02ee: ff           rst  $38
02ef: ff           rst  $38
02f0: ff           rst  $38
02f1: ff           rst  $38
02f2: ff           rst  $38
02f3: ff           rst  $38
02f4: ff           rst  $38
02f5: ff           rst  $38
02f6: ff           rst  $38
02f7: ff           rst  $38
02f8: ff           rst  $38
02f9: ff           rst  $38
02fa: ff           rst  $38
02fb: ff           rst  $38
02fc: ff           rst  $38
02fd: ff           rst  $38
02fe: ff           rst  $38
02ff: ff           rst  $38
0300: c3 17 11     jp   $1117
0303: 00           nop
0304: c3 c8 15     jp   $15C8
0307: 00           nop
0308: c3 04 1a     jp   $1A04
030b: 00           nop
030c: c3 56 27     jp   $2756
030f: 00           nop
0310: c3 56 27     jp   $2756
0313: 00           nop
0314: c3 4c 29     jp   $294C
0317: 00           nop
0318: c3 4c 29     jp   $294C
031b: 00           nop
031c: c3 4c 29     jp   $294C
031f: 00           nop
0320: c3 4c 29     jp   $294C
0323: 00           nop
0324: c3 4c 29     jp   $294C
0327: 00           nop
0328: c3 4c 29     jp   $294C
032b: 00           nop
032c: c3 4c 29     jp   $294C
032f: 00           nop
0330: c3 4c 29     jp   $294C
0333: 00           nop
0334: c3 de 2b     jp   $2BDE
0337: 00           nop
0338: c3 de 2b     jp   $2BDE
033b: 00           nop
033c: c3 de 2b     jp   $2BDE
033f: 00           nop
0340: c3 de 2b     jp   $2BDE
0343: 00           nop
0344: c3 91 2d     jp   $2D91
0347: 00           nop
0348: c3 91 2d     jp   $2D91
034b: 00           nop
034c: c3 91 2d     jp   $2D91
034f: 00           nop
0350: c3 91 2d     jp   $2D91
0353: 00           nop
0354: c3 52 2f     jp   $2F52
0357: 00           nop
0358: c3 52 2f     jp   $2F52
035b: 00           nop
035c: c3 40 32     jp   $3240
035f: 00           nop
0360: c3 2d 3d     jp   $3D2D
0363: 00           nop
0364: c3 2d 3d     jp   $3D2D
0367: 00           nop
0368: c3 2d 3d     jp   $3D2D
036b: 00           nop
036c: c3 2d 3d     jp   $3D2D
036f: 00           nop
0370: c3 2d 3f     jp   $3F2D
0373: 00           nop
0374: c3 2d 3f     jp   $3F2D
0377: 00           nop
0378: c3 2d 3f     jp   $3F2D
037b: 00           nop
037c: c3 2d 3f     jp   $3F2D
037f: 00           nop
0380: c3 2d 3f     jp   $3F2D
0383: 00           nop
0384: c3 2d 3f     jp   $3F2D
0387: 00           nop
0388: c3 2d 3f     jp   $3F2D
038b: 00           nop
038c: c3 2d 3f     jp   $3F2D
038f: 00           nop
0390: c3 52 0c     jp   $0C52
0393: 21 a5 c7     ld   hl,$C7A5
0396: 7b           ld   a,e
0397: 86           add  a,(hl)
0398: 27           daa
0399: 77           ld   (hl),a
039a: 23           inc  hl
039b: 7a           ld   a,d
039c: 8e           adc  a,(hl)
039d: 27           daa
039e: 77           ld   (hl),a
039f: c9           ret
03a0: dd 4e 01     ld   c,(ix+$01)
03a3: dd 46 02     ld   b,(ix+$02)
03a6: 2a f7 c1     ld   hl,($C1F7)
03a9: 09           add  hl,bc
03aa: 29           add  hl,hl
03ab: 5c           ld   e,h
03ac: 16 00        ld   d,$00
03ae: cb 12        rl   d
03b0: dd 4e 04     ld   c,(ix+$04)
03b3: dd 46 05     ld   b,(ix+$05)
03b6: 2a ff c1     ld   hl,($C1FF)
03b9: 09           add  hl,bc
03ba: 29           add  hl,hl
03bb: 7c           ld   a,h
03bc: 01 00 e0     ld   bc,$E000
03bf: 61           ld   h,c
03c0: dd 6e 0f     ld   l,(ix+$0f)
03c3: 29           add  hl,hl
03c4: 29           add  hl,hl
03c5: 09           add  hl,bc
03c6: 47           ld   b,a
03c7: dd 4e 00     ld   c,(ix+$00)
03ca: 71           ld   (hl),c
03cb: 23           inc  hl
03cc: 73           ld   (hl),e
03cd: dd 7e 03     ld   a,(ix+$03)
03d0: b2           or   d
03d1: 23           inc  hl
03d2: 77           ld   (hl),a
03d3: 23           inc  hl
03d4: 70           ld   (hl),b
03d5: 0c           inc  c
03d6: 23           inc  hl
03d7: 71           ld   (hl),c
03d8: 23           inc  hl
03d9: 73           ld   (hl),e
03da: 23           inc  hl
03db: 77           ld   (hl),a
03dc: 78           ld   a,b
03dd: c6 10        add  a,$10
03df: 23           inc  hl
03e0: 77           ld   (hl),a
03e1: 0c           inc  c
03e2: 23           inc  hl
03e3: 71           ld   (hl),c
03e4: 7b           ld   a,e
03e5: d6 10        sub  $10
03e7: 5f           ld   e,a
03e8: 30 01        jr   nc,$03EB
03ea: 15           dec  d
03eb: 23           inc  hl
03ec: 73           ld   (hl),e
03ed: dd 7e 03     ld   a,(ix+$03)
03f0: b2           or   d
03f1: 23           inc  hl
03f2: 77           ld   (hl),a
03f3: 23           inc  hl
03f4: 70           ld   (hl),b
03f5: 0c           inc  c
03f6: 23           inc  hl
03f7: 71           ld   (hl),c
03f8: 23           inc  hl
03f9: 73           ld   (hl),e
03fa: 23           inc  hl
03fb: 77           ld   (hl),a
03fc: 78           ld   a,b
03fd: c6 10        add  a,$10
03ff: 23           inc  hl
0400: 77           ld   (hl),a
0401: c9           ret
0402: 11 00 e0     ld   de,$E000
0405: 63           ld   h,e
0406: dd 6e 0f     ld   l,(ix+$0f)
0409: 29           add  hl,hl
040a: 29           add  hl,hl
040b: 19           add  hl,de
040c: eb           ex   de,hl
040d: dd e5        push ix
040f: e1           pop  hl
0410: ed a0        ldi
0412: 4e           ld   c,(hl)
0413: 23           inc  hl
0414: 46           ld   b,(hl)
0415: e5           push hl
0416: 2a f5 c1     ld   hl,($C1F5)
0419: 09           add  hl,bc
041a: 29           add  hl,hl
041b: 7c           ld   a,h
041c: 12           ld   (de),a
041d: e1           pop  hl
041e: 23           inc  hl
041f: 7e           ld   a,(hl)
0420: ce 00        adc  a,$00
0422: 13           inc  de
0423: 12           ld   (de),a
0424: 23           inc  hl
0425: 4e           ld   c,(hl)
0426: 23           inc  hl
0427: 46           ld   b,(hl)
0428: 2a fb c1     ld   hl,($C1FB)
042b: 09           add  hl,bc
042c: 29           add  hl,hl
042d: 7c           ld   a,h
042e: 13           inc  de
042f: 12           ld   (de),a
0430: c9           ret
0431: 01 00 e0     ld   bc,$E000
0434: 61           ld   h,c
0435: dd 6e 0f     ld   l,(ix+$0f)
0438: 29           add  hl,hl
0439: 29           add  hl,hl
043a: 09           add  hl,bc
043b: ed 4b 01 c2  ld   bc,($C201)
043f: 11 80 01     ld   de,$0180
0442: 70           ld   (hl),b
0443: 23           inc  hl
0444: 73           ld   (hl),e
0445: 23           inc  hl
0446: 72           ld   (hl),d
0447: 23           inc  hl
0448: 71           ld   (hl),c
0449: 23           inc  hl
044a: 70           ld   (hl),b
044b: 23           inc  hl
044c: 73           ld   (hl),e
044d: 23           inc  hl
044e: 72           ld   (hl),d
044f: 23           inc  hl
0450: 71           ld   (hl),c
0451: 23           inc  hl
0452: 70           ld   (hl),b
0453: 23           inc  hl
0454: 73           ld   (hl),e
0455: 23           inc  hl
0456: 72           ld   (hl),d
0457: 23           inc  hl
0458: 71           ld   (hl),c
0459: 23           inc  hl
045a: 70           ld   (hl),b
045b: 23           inc  hl
045c: 73           ld   (hl),e
045d: 23           inc  hl
045e: 72           ld   (hl),d
045f: 23           inc  hl
0460: 71           ld   (hl),c
0461: c9           ret
0462: 11 00 e0     ld   de,$E000
0465: 63           ld   h,e
0466: dd 6e 0f     ld   l,(ix+$0f)
0469: 29           add  hl,hl
046a: 29           add  hl,hl
046b: 19           add  hl,de
046c: ed 5b 01 c2  ld   de,($C201)
0470: 72           ld   (hl),d
0471: 23           inc  hl
0472: 36 80        ld   (hl),$80
0474: 23           inc  hl
0475: 36 01        ld   (hl),$01
0477: 23           inc  hl
0478: 73           ld   (hl),e
0479: c9           ret
047a: 11 00 e0     ld   de,$E000
047d: 63           ld   h,e
047e: 6f           ld   l,a
047f: 29           add  hl,hl
0480: 29           add  hl,hl
0481: 19           add  hl,de
0482: ed 5b 01 c2  ld   de,($C201)
0486: 72           ld   (hl),d
0487: 23           inc  hl
0488: 36 80        ld   (hl),$80
048a: 23           inc  hl
048b: 36 01        ld   (hl),$01
048d: 23           inc  hl
048e: 73           ld   (hl),e
048f: 00           nop
0490: c9           ret
0491: 3e 01        ld   a,$01
0493: cd e4 04     call $04E4
0496: af           xor  a
0497: cd 7a 04     call $047A
049a: 21 00 e0     ld   hl,$E000
049d: 11 04 e0     ld   de,$E004
04a0: 01 fc 07     ld   bc,$07FC
04a3: ed b0        ldir
04a5: c9           ret
04a6: 01 00 00     ld   bc,$0000
04a9: c5           push bc
04aa: 4f           ld   c,a
04ab: 21 bb 02     ld   hl,$02BB
04ae: 85           add  a,l
04af: 6f           ld   l,a
04b0: 46           ld   b,(hl)
04b1: 79           ld   a,c
04b2: 87           add  a,a
04b3: 87           add  a,a
04b4: 21 41 c0     ld   hl,$C041
04b7: 85           add  a,l
04b8: 6f           ld   l,a
04b9: 7e           ld   a,(hl)
04ba: 07           rlca
04bb: 30 05        jr   nc,$04C2
04bd: 0c           inc  c
04be: 10 f1        djnz $04B1
04c0: c1           pop  bc
04c1: c9           ret
04c2: 79           ld   a,c
04c3: f6 80        or   $80
04c5: 77           ld   (hl),a
04c6: 23           inc  hl
04c7: 36 00        ld   (hl),$00
04c9: c1           pop  bc
04ca: 23           inc  hl
04cb: 71           ld   (hl),c
04cc: 23           inc  hl
04cd: 70           ld   (hl),b
04ce: c9           ret
04cf: e6 7f        and  $7F
04d1: 21 3c c0     ld   hl,$C03C
04d4: be           cp   (hl)
04d5: 23           inc  hl
04d6: 28 09        jr   z,$04E1
04d8: 5f           ld   e,a
04d9: 87           add  a,a
04da: 87           add  a,a
04db: 21 41 c0     ld   hl,$C041
04de: 85           add  a,l
04df: 6f           ld   l,a
04e0: 7b           ld   a,e
04e1: 36 00        ld   (hl),$00
04e3: c9           ret
04e4: f5           push af
04e5: d3 07        out  ($07),a
04e7: 3a d5 c0     ld   a,($C0D5)
04ea: 3d           dec  a
04eb: 20 fa        jr   nz,$04E7
04ed: 32 d5 c0     ld   ($C0D5),a
04f0: f1           pop  af
04f1: 3d           dec  a
04f2: 20 f0        jr   nz,$04E4
04f4: c9           ret
04f5: 3a 1b c2     ld   a,($C21B)
04f8: 07           rlca
04f9: d8           ret  c
04fa: 3a 2a c2     ld   a,($C22A)
04fd: fe 0d        cp   $0D
04ff: 38 02        jr   c,$0503
0501: 3e 0c        ld   a,$0C
0503: 6f           ld   l,a
0504: 26 00        ld   h,$00
0506: 22 24 c1     ld   ($C124),hl
0509: 11 01 f0     ld   de,$F001
050c: 2a 05 c2     ld   hl,($C205)
050f: 19           add  hl,de
0510: 22 26 c1     ld   ($C126),hl
0513: 3e 03        ld   a,$03
0515: 32 4a c2     ld   ($C24A),a
0518: c9           ret
0519: 06 12        ld   b,$12
051b: 21 1f c2     ld   hl,$C21F
051e: 11 31 c2     ld   de,$C231
0521: 4e           ld   c,(hl)
0522: 1a           ld   a,(de)
0523: 77           ld   (hl),a
0524: 79           ld   a,c
0525: 12           ld   (de),a
0526: 23           inc  hl
0527: 13           inc  de
0528: 10 f7        djnz $0521
052a: c9           ret
052b: cd 2b 00     call $002B
052e: d3 04        out  ($04),a
0530: c9           ret
0531: cd 2b 00     call $002B
0534: d3 05        out  ($05),a
0536: c9           ret
0537: 3a 1b c2     ld   a,($C21B)
053a: 07           rlca
053b: 38 47        jr   c,$0584
053d: cd 54 0e     call $0E54
0540: 3a 09 c8     ld   a,($C809)
0543: e6 10        and  $10
0545: 21 07 c8     ld   hl,$C807
0548: 20 50        jr   nz,$059A
054a: 3a 1d c2     ld   a,($C21D)
054d: e6 40        and  $40
054f: 28 03        jr   z,$0554
0551: 21 08 c8     ld   hl,$C808
0554: 46           ld   b,(hl)
0555: af           xor  a
0556: cb 40        bit  0,b
0558: ca 5d 05     jp   z,$055D
055b: f6 10        or   $10
055d: cb 48        bit  1,b
055f: ca 64 05     jp   z,$0564
0562: f6 20        or   $20
0564: cb 60        bit  4,b
0566: ca 6b 05     jp   z,$056B
0569: f6 01        or   $01
056b: cb 68        bit  5,b
056d: ca 72 05     jp   z,$0572
0570: f6 04        or   $04
0572: cb 70        bit  6,b
0574: ca 79 05     jp   z,$0579
0577: f6 02        or   $02
0579: cb 78        bit  7,b
057b: ca 80 05     jp   z,$0580
057e: f6 08        or   $08
0580: 32 43 c2     ld   ($C243),a
0583: c9           ret
0584: 2a d8 c0     ld   hl,($C0D8)
0587: 11 da c0     ld   de,$C0DA
058a: 1a           ld   a,(de)
058b: b7           or   a
058c: 20 06        jr   nz,$0594
058e: 23           inc  hl
058f: 7e           ld   a,(hl)
0590: 23           inc  hl
0591: 22 d8 c0     ld   ($C0D8),hl
0594: 3d           dec  a
0595: 12           ld   (de),a
0596: 7e           ld   a,(hl)
0597: c3 80 05     jp   $0580
059a: 7e           ld   a,(hl)
059b: 23           inc  hl
059c: b6           or   (hl)
059d: 47           ld   b,a
059e: c3 55 05     jp   $0555
05a1: ed 5b 05 c2  ld   de,($C205)
05a5: 19           add  hl,de
05a6: c5           push bc
05a7: e5           push hl
05a8: 77           ld   (hl),a
05a9: 23           inc  hl
05aa: 0d           dec  c
05ab: 20 fb        jr   nz,$05A8
05ad: e1           pop  hl
05ae: 01 40 00     ld   bc,$0040
05b1: 09           add  hl,bc
05b2: c1           pop  bc
05b3: 10 f1        djnz $05A6
05b5: c9           ret
05b6: 21 00 d0     ld   hl,$D000
05b9: 11 c0 d7     ld   de,$D7C0
05bc: 06 10        ld   b,$10
05be: c5           push bc
05bf: cd 06 06     call $0606
05c2: 01 40 00     ld   bc,$0040
05c5: 09           add  hl,bc
05c6: eb           ex   de,hl
05c7: 01 c0 ff     ld   bc,$FFC0
05ca: 09           add  hl,bc
05cb: eb           ex   de,hl
05cc: c1           pop  bc
05cd: 10 ef        djnz $05BE
05cf: 21 01 f0     ld   hl,$F001
05d2: 06 08        ld   b,$08
05d4: 3e 60        ld   a,$60
05d6: 08           ex   af,af'
05d7: 3e 2d        ld   a,$2D
05d9: c5           push bc
05da: e5           push hl
05db: 01 21 04     ld   bc,$0421
05de: cd 2b 00     call $002B
05e1: cd 14 06     call $0614
05e4: e1           pop  hl
05e5: 01 00 01     ld   bc,$0100
05e8: 09           add  hl,bc
05e9: c1           pop  bc
05ea: 10 ed        djnz $05D9
05ec: 21 00 00     ld   hl,$0000
05ef: 22 32 c1     ld   ($C132),hl
05f2: 3a 04 c2     ld   a,($C204)
05f5: 32 34 c1     ld   ($C134),a
05f8: 21 a7 c7     ld   hl,$C7A7
05fb: 11 a8 c7     ld   de,$C7A8
05fe: 01 05 00     ld   bc,$0005
0601: 36 00        ld   (hl),$00
0603: ed b0        ldir
0605: c9           ret
0606: 3e 08        ld   a,$08
0608: 08           ex   af,af'
0609: 3e 00        ld   a,$00
060b: 01 40 01     ld   bc,$0140
060e: cd 2b 00     call $002B
0611: cd 14 06     call $0614
0614: d5           push de
0615: e5           push hl
0616: c5           push bc
0617: cd a6 05     call $05A6
061a: 08           ex   af,af'
061b: c1           pop  bc
061c: e1           pop  hl
061d: e5           push hl
061e: cb dc        set  3,h
0620: c5           push bc
0621: cd a6 05     call $05A6
0624: 08           ex   af,af'
0625: c1           pop  bc
0626: d1           pop  de
0627: e1           pop  hl
0628: c9           ret
0629: 3e 60        ld   a,$60
062b: 21 15 f0     ld   hl,$F015
062e: 01 0a 10     ld   bc,$100A
0631: cd 2b 00     call $002B
0634: cd a6 05     call $05A6
0637: 21 15 f4     ld   hl,$F415
063a: 01 0a 10     ld   bc,$100A
063d: cd 2b 00     call $002B
0640: c3 a6 05     jp   $05A6
0643: 21 01 f0     ld   hl,$F001
0646: 06 04        ld   b,$04
0648: 3e 60        ld   a,$60
064a: c5           push bc
064b: e5           push hl
064c: 01 23 08     ld   bc,$0823
064f: cd 2b 00     call $002B
0652: cd a6 05     call $05A6
0655: e1           pop  hl
0656: 01 00 02     ld   bc,$0200
0659: 09           add  hl,bc
065a: c1           pop  bc
065b: 10 ed        djnz $064A
065d: c9           ret
065e: 4f           ld   c,a
065f: 21 a7 c7     ld   hl,$C7A7
0662: 06 06        ld   b,$06
0664: 7e           ld   a,(hl)
0665: b7           or   a
0666: 28 04        jr   z,$066C
0668: 23           inc  hl
0669: 10 f9        djnz $0664
066b: c9           ret
066c: 71           ld   (hl),c
066d: c9           ret
066e: 3e 10        ld   a,$10
0670: cd 5e 06     call $065E
0673: cd 2b 00     call $002B
0676: 2a 05 c2     ld   hl,($C205)
0679: 11 42 f4     ld   de,$F442
067c: 19           add  hl,de
067d: 3a 03 c8     ld   a,($C803)
0680: 06 00        ld   b,$00
0682: 04           inc  b
0683: d6 0a        sub  $0A
0685: 30 fb        jr   nc,$0682
0687: 05           dec  b
0688: 20 02        jr   nz,$068C
068a: 06 2d        ld   b,$2D
068c: 70           ld   (hl),b
068d: cb dc        set  3,h
068f: 36 64        ld   (hl),$64
0691: 11 40 00     ld   de,$0040
0694: 19           add  hl,de
0695: 36 64        ld   (hl),$64
0697: cb 9c        res  3,h
0699: c6 0a        add  a,$0A
069b: 77           ld   (hl),a
069c: c9           ret
069d: 01 40 00     ld   bc,$0040
06a0: 1a           ld   a,(de)
06a1: 77           ld   (hl),a
06a2: 1c           inc  e
06a3: 09           add  hl,bc
06a4: 1a           ld   a,(de)
06a5: 77           ld   (hl),a
06a6: 1c           inc  e
06a7: 09           add  hl,bc
06a8: 1a           ld   a,(de)
06a9: 77           ld   (hl),a
06aa: 1c           inc  e
06ab: 09           add  hl,bc
06ac: 1a           ld   a,(de)
06ad: 77           ld   (hl),a
06ae: 1c           inc  e
06af: 09           add  hl,bc
06b0: 1a           ld   a,(de)
06b1: 77           ld   (hl),a
06b2: 1c           inc  e
06b3: 09           add  hl,bc
06b4: 1a           ld   a,(de)
06b5: 77           ld   (hl),a
06b6: 1c           inc  e
06b7: 09           add  hl,bc
06b8: 1a           ld   a,(de)
06b9: 77           ld   (hl),a
06ba: 1c           inc  e
06bb: 09           add  hl,bc
06bc: 1a           ld   a,(de)
06bd: 77           ld   (hl),a
06be: 1c           inc  e
06bf: 09           add  hl,bc
06c0: 1a           ld   a,(de)
06c1: 77           ld   (hl),a
06c2: 1c           inc  e
06c3: 09           add  hl,bc
06c4: 1a           ld   a,(de)
06c5: 77           ld   (hl),a
06c6: 1c           inc  e
06c7: 09           add  hl,bc
06c8: 1a           ld   a,(de)
06c9: 77           ld   (hl),a
06ca: 1c           inc  e
06cb: 09           add  hl,bc
06cc: 1a           ld   a,(de)
06cd: 77           ld   (hl),a
06ce: 1c           inc  e
06cf: 09           add  hl,bc
06d0: 1a           ld   a,(de)
06d1: 77           ld   (hl),a
06d2: 1c           inc  e
06d3: 09           add  hl,bc
06d4: 1a           ld   a,(de)
06d5: 77           ld   (hl),a
06d6: 1c           inc  e
06d7: 09           add  hl,bc
06d8: 1a           ld   a,(de)
06d9: 77           ld   (hl),a
06da: 1c           inc  e
06db: 09           add  hl,bc
06dc: 1a           ld   a,(de)
06dd: 77           ld   (hl),a
06de: 1c           inc  e
06df: 09           add  hl,bc
06e0: 1a           ld   a,(de)
06e1: 77           ld   (hl),a
06e2: 1c           inc  e
06e3: 09           add  hl,bc
06e4: 1a           ld   a,(de)
06e5: 77           ld   (hl),a
06e6: 1c           inc  e
06e7: 09           add  hl,bc
06e8: 1a           ld   a,(de)
06e9: 77           ld   (hl),a
06ea: 1c           inc  e
06eb: 09           add  hl,bc
06ec: 1a           ld   a,(de)
06ed: 77           ld   (hl),a
06ee: 1c           inc  e
06ef: 09           add  hl,bc
06f0: 1a           ld   a,(de)
06f1: 77           ld   (hl),a
06f2: 1c           inc  e
06f3: 09           add  hl,bc
06f4: 1a           ld   a,(de)
06f5: 77           ld   (hl),a
06f6: 1c           inc  e
06f7: 09           add  hl,bc
06f8: 1a           ld   a,(de)
06f9: 77           ld   (hl),a
06fa: 1c           inc  e
06fb: 09           add  hl,bc
06fc: 1a           ld   a,(de)
06fd: 77           ld   (hl),a
06fe: 1c           inc  e
06ff: 09           add  hl,bc
0700: 1a           ld   a,(de)
0701: 77           ld   (hl),a
0702: 1c           inc  e
0703: 09           add  hl,bc
0704: 1a           ld   a,(de)
0705: 77           ld   (hl),a
0706: 1c           inc  e
0707: 09           add  hl,bc
0708: 1a           ld   a,(de)
0709: 77           ld   (hl),a
070a: 1c           inc  e
070b: 09           add  hl,bc
070c: 1a           ld   a,(de)
070d: 77           ld   (hl),a
070e: 1c           inc  e
070f: 09           add  hl,bc
0710: 1a           ld   a,(de)
0711: 77           ld   (hl),a
0712: 1c           inc  e
0713: 09           add  hl,bc
0714: 1a           ld   a,(de)
0715: 77           ld   (hl),a
0716: 1c           inc  e
0717: c9           ret
0718: 3e 01        ld   a,$01
071a: 32 66 c1     ld   ($C166),a
071d: 11 67 c1     ld   de,$C167
0720: ed 4b 05 c2  ld   bc,($C205)
0724: c5           push bc
0725: 21 22 f8     ld   hl,$F822
0728: 09           add  hl,bc
0729: e5           push hl
072a: cd 2b 00     call $002B
072d: cd 45 07     call $0745
0730: e1           pop  hl
0731: cb 9c        res  3,h
0733: cd 45 07     call $0745
0736: c1           pop  bc
0737: 21 23 f8     ld   hl,$F823
073a: 09           add  hl,bc
073b: e5           push hl
073c: cd 2b 00     call $002B
073f: cd 45 07     call $0745
0742: e1           pop  hl
0743: cb 9c        res  3,h
0745: 01 40 00     ld   bc,$0040
0748: 3e 1e        ld   a,$1E
074a: 08           ex   af,af'
074b: 7e           ld   a,(hl)
074c: 12           ld   (de),a
074d: 13           inc  de
074e: 09           add  hl,bc
074f: 08           ex   af,af'
0750: 3d           dec  a
0751: 20 f7        jr   nz,$074A
0753: c9           ret
0754: af           xor  a
0755: 32 66 c1     ld   ($C166),a
0758: 11 67 c1     ld   de,$C167
075b: ed 4b 05 c2  ld   bc,($C205)
075f: c5           push bc
0760: 21 22 f8     ld   hl,$F822
0763: 09           add  hl,bc
0764: e5           push hl
0765: cd 2b 00     call $002B
0768: cd 80 07     call $0780
076b: e1           pop  hl
076c: cb 9c        res  3,h
076e: cd 80 07     call $0780
0771: c1           pop  bc
0772: 21 23 f8     ld   hl,$F823
0775: 09           add  hl,bc
0776: e5           push hl
0777: cd 2b 00     call $002B
077a: cd 80 07     call $0780
077d: e1           pop  hl
077e: cb 9c        res  3,h
0780: 01 40 00     ld   bc,$0040
0783: 3e 1e        ld   a,$1E
0785: 08           ex   af,af'
0786: 1a           ld   a,(de)
0787: 77           ld   (hl),a
0788: 13           inc  de
0789: 09           add  hl,bc
078a: 08           ex   af,af'
078b: 3d           dec  a
078c: 20 f7        jr   nz,$0785
078e: c9           ret
078f: 3e 60        ld   a,$60
0791: cd 2b 00     call $002B
0794: ed 5b 05 c2  ld   de,($C205)
0798: 19           add  hl,de
0799: 11 40 00     ld   de,$0040
079c: 77           ld   (hl),a
079d: 19           add  hl,de
079e: 10 fc        djnz $079C
07a0: c9           ret
07a1: 2a 05 c2     ld   hl,($C205)
07a4: 11 1d f1     ld   de,$F11D
07a7: 19           add  hl,de
07a8: 11 70 68     ld   de,$6870
07ab: cd ae 07     call $07AE
07ae: 01 16 04     ld   bc,$0416
07b1: cd 2b 00     call $002B
07b4: c5           push bc
07b5: e5           push hl
07b6: 73           ld   (hl),e
07b7: cb dc        set  3,h
07b9: 72           ld   (hl),d
07ba: cb 9c        res  3,h
07bc: 13           inc  de
07bd: 3e 40        ld   a,$40
07bf: 85           add  a,l
07c0: 6f           ld   l,a
07c1: 30 01        jr   nc,$07C4
07c3: 24           inc  h
07c4: 0d           dec  c
07c5: 20 ef        jr   nz,$07B6
07c7: e1           pop  hl
07c8: 2b           dec  hl
07c9: c1           pop  bc
07ca: 10 e8        djnz $07B4
07cc: c9           ret
07cd: 21 00 d0     ld   hl,$D000
07d0: 11 01 d0     ld   de,$D001
07d3: 01 ff 07     ld   bc,$07FF
07d6: 36 00        ld   (hl),$00
07d8: ed b0        ldir
07da: 21 00 d8     ld   hl,$D800
07dd: 11 01 d8     ld   de,$D801
07e0: 01 ff 07     ld   bc,$07FF
07e3: 36 08        ld   (hl),$08
07e5: ed b0        ldir
07e7: 21 00 f0     ld   hl,$F000
07ea: 11 01 f0     ld   de,$F001
07ed: 01 ff 07     ld   bc,$07FF
07f0: 36 2d        ld   (hl),$2D
07f2: ed b0        ldir
07f4: 21 00 f8     ld   hl,$F800
07f7: 11 01 f8     ld   de,$F801
07fa: 01 ff 07     ld   bc,$07FF
07fd: 36 60        ld   (hl),$60
07ff: ed b0        ldir
0801: 3e 60        ld   a,$60
0803: 21 00 f0     ld   hl,$F000
0806: 01 01 20     ld   bc,$2001
0809: cd a6 05     call $05A6
080c: 01 01 20     ld   bc,$2001
080f: 21 24 f0     ld   hl,$F024
0812: c3 a6 05     jp   $05A6
0815: 4f           ld   c,a
0816: 3a 09 c8     ld   a,($C809)
0819: e6 08        and  $08
081b: 20 07        jr   nz,$0824
081d: 79           ld   a,c
081e: e6 3f        and  $3F
0820: fe 11        cp   $11
0822: 28 05        jr   z,$0829
0824: 3a 1b c2     ld   a,($C21B)
0827: 07           rlca
0828: d8           ret  c
0829: 79           ld   a,c
082a: 21 4c c1     ld   hl,$C14C
082d: fe fe        cp   $FE
082f: 28 2f        jr   z,$0860
0831: 07           rlca
0832: 30 0e        jr   nc,$0842
0834: cb 3f        srl  a
0836: 06 08        ld   b,$08
0838: e5           push hl
0839: be           cp   (hl)
083a: 20 02        jr   nz,$083E
083c: 36 00        ld   (hl),$00
083e: 23           inc  hl
083f: 10 f8        djnz $0839
0841: e1           pop  hl
0842: 06 06        ld   b,$06
0844: fe 03        cp   $03
0846: 28 0d        jr   z,$0855
0848: fe 04        cp   $04
084a: 28 09        jr   z,$0855
084c: fe 01        cp   $01
084e: 28 04        jr   z,$0854
0850: fe 02        cp   $02
0852: 20 02        jr   nz,$0856
0854: 04           inc  b
0855: 04           inc  b
0856: 7e           ld   a,(hl)
0857: b7           or   a
0858: 20 02        jr   nz,$085C
085a: 71           ld   (hl),c
085b: c9           ret
085c: 23           inc  hl
085d: 10 f7        djnz $0856
085f: c9           ret
0860: 71           ld   (hl),c
0861: 23           inc  hl
0862: 36 00        ld   (hl),$00
0864: 21 00 00     ld   hl,$0000
0867: 22 4e c1     ld   ($C14E),hl
086a: 22 50 c1     ld   ($C150),hl
086d: 22 52 c1     ld   ($C152),hl
0870: c9           ret
0871: dd e5        push ix
0873: 3e 13        ld   a,$13
0875: cd 5e 06     call $065E
0878: 01 14 0a     ld   bc,$0A14
087b: 11 59 f2     ld   de,$F259
087e: 2a 05 c2     ld   hl,($C205)
0881: 19           add  hl,de
0882: eb           ex   de,hl
0883: 21 e0 c0     ld   hl,$C0E0
0886: dd 21 1a c1  ld   ix,$C11A
088a: fd 21 fc c0  ld   iy,$C0FC
088e: c5           push bc
088f: 79           ld   a,c
0890: d9           exx
0891: cd 5e 06     call $065E
0894: d9           exx
0895: 79           ld   a,c
0896: c6 0c        add  a,$0C
0898: d9           exx
0899: cd 5e 06     call $065E
089c: d9           exx
089d: d5           push de
089e: e5           push hl
089f: dd e5        push ix
08a1: fd e5        push iy
08a3: 3e 01        ld   a,$01
08a5: cd e4 04     call $04E4
08a8: fd e1        pop  iy
08aa: dd e1        pop  ix
08ac: e1           pop  hl
08ad: d1           pop  de
08ae: 0e 01        ld   c,$01
08b0: cd 2b 00     call $002B
08b3: cd 7f 11     call $117F
08b6: 01 06 00     ld   bc,$0006
08b9: 09           add  hl,bc
08ba: 01 80 01     ld   bc,$0180
08bd: eb           ex   de,hl
08be: 09           add  hl,bc
08bf: eb           ex   de,hl
08c0: dd 7e 00     ld   a,(ix+$00)
08c3: 06 03        ld   b,$03
08c5: 0e ff        ld   c,$FF
08c7: d6 0a        sub  $0A
08c9: 0c           inc  c
08ca: 30 fb        jr   nc,$08C7
08cc: c6 0a        add  a,$0A
08ce: 20 06        jr   nz,$08D6
08d0: 0d           dec  c
08d1: 0c           inc  c
08d2: 20 02        jr   nz,$08D6
08d4: 3e 2d        ld   a,$2D
08d6: cd 2b 00     call $002B
08d9: 12           ld   (de),a
08da: 79           ld   a,c
08db: e5           push hl
08dc: 21 c0 ff     ld   hl,$FFC0
08df: 19           add  hl,de
08e0: eb           ex   de,hl
08e1: e1           pop  hl
08e2: 10 e1        djnz $08C5
08e4: 01 c0 01     ld   bc,$01C0
08e7: eb           ex   de,hl
08e8: 09           add  hl,bc
08e9: dd 23        inc  ix
08eb: 06 03        ld   b,$03
08ed: cd 2b 00     call $002B
08f0: fd 7e 00     ld   a,(iy+$00)
08f3: 77           ld   (hl),a
08f4: fd 23        inc  iy
08f6: d5           push de
08f7: 11 40 00     ld   de,$0040
08fa: 19           add  hl,de
08fb: d1           pop  de
08fc: 10 f2        djnz $08F0
08fe: 01 3e fb     ld   bc,$FB3E
0901: 09           add  hl,bc
0902: eb           ex   de,hl
0903: c1           pop  bc
0904: 0c           inc  c
0905: 10 87        djnz $088E
0907: dd e1        pop  ix
0909: c9           ret
090a: 3a 3f c0     ld   a,($C03F)
090d: 07           rlca
090e: 30 09        jr   nc,$0919
0910: 3a 34 c1     ld   a,($C134)
0913: c6 07        add  a,$07
0915: 32 34 c1     ld   ($C134),a
0918: c9           ret
0919: 21 3f c0     ld   hl,$C03F
091c: cb fe        set  7,(hl)
091e: 21 16 d0     ld   hl,$D016
0921: 11 80 09     ld   de,$0980
0924: 06 08        ld   b,$08
0926: c5           push bc
0927: e5           push hl
0928: 1a           ld   a,(de)
0929: 13           inc  de
092a: 01 08 01     ld   bc,$0108
092d: cd 2b 00     call $002B
0930: cd a6 05     call $05A6
0933: e1           pop  hl
0934: cb dc        set  3,h
0936: 1a           ld   a,(de)
0937: 13           inc  de
0938: 01 08 01     ld   bc,$0108
093b: cd a6 05     call $05A6
093e: e5           push hl
093f: cb 9c        res  3,h
0941: 1a           ld   a,(de)
0942: 13           inc  de
0943: 01 08 01     ld   bc,$0108
0946: cd a6 05     call $05A6
0949: e1           pop  hl
094a: 1a           ld   a,(de)
094b: 13           inc  de
094c: 01 08 01     ld   bc,$0108
094f: cd a6 05     call $05A6
0952: e5           push hl
0953: cb 9c        res  3,h
0955: 1a           ld   a,(de)
0956: 13           inc  de
0957: 01 08 01     ld   bc,$0108
095a: cd a6 05     call $05A6
095d: e1           pop  hl
095e: 1a           ld   a,(de)
095f: 13           inc  de
0960: 01 08 01     ld   bc,$0108
0963: cd a6 05     call $05A6
0966: e5           push hl
0967: cb 9c        res  3,h
0969: 1a           ld   a,(de)
096a: 13           inc  de
096b: 01 08 01     ld   bc,$0108
096e: cd a6 05     call $05A6
0971: e1           pop  hl
0972: 1a           ld   a,(de)
0973: 13           inc  de
0974: 01 08 01     ld   bc,$0108
0977: cd a6 05     call $05A6
097a: cb 9c        res  3,h
097c: c1           pop  bc
097d: 10 a7        djnz $0926
097f: c9           ret
0980: 00           nop
0981: 08           ex   af,af'
0982: 08           ex   af,af'
0983: 18 05        jr   $098A
0985: 88           adc  a,b
0986: 07           rlca
0987: 18 05        jr   $098E
0989: f8           ret  m
098a: 06 18        ld   b,$18
098c: 04           inc  b
098d: f8           ret  m
098e: 05           dec  b
098f: 18 03        jr   $0994
0991: f8           ret  m
0992: 04           inc  b
0993: 78           ld   a,b
0994: 0d           dec  c
0995: 68           ld   l,b
0996: 03           inc  bc
0997: 18 02        jr   $099B
0999: 78           ld   a,b
099a: 02           ld   (bc),a
099b: 18 05        jr   $09A2
099d: 68           ld   l,b
099e: 01 18 01     ld   bc,$0118
09a1: 18 05        jr   $09A8
09a3: 68           ld   l,b
09a4: 02           ld   (bc),a
09a5: 18 02        jr   $09A9
09a7: 78           ld   a,b
09a8: 03           inc  bc
09a9: 18 0d        jr   $09B8
09ab: 68           ld   l,b
09ac: 04           inc  b
09ad: 78           ld   a,b
09ae: 03           inc  bc
09af: f8           ret  m
09b0: 05           dec  b
09b1: 18 04        jr   $09B7
09b3: f8           ret  m
09b4: 06 18        ld   b,$18
09b6: 05           dec  b
09b7: f8           ret  m
09b8: 07           rlca
09b9: 18 05        jr   $09C0
09bb: 88           adc  a,b
09bc: 08           ex   af,af'
09bd: 18 00        jr   $09BF
09bf: 08           ex   af,af'
09c0: 21 28 c1     ld   hl,$C128
09c3: 34           inc  (hl)
09c4: 21 09 0c     ld   hl,$0C09
09c7: 11 db c0     ld   de,$C0DB
09ca: 01 49 00     ld   bc,$0049
09cd: ed b0        ldir
09cf: cd 26 0b     call $0B26
09d2: cd 18 07     call $0718
09d5: cd 56 0b     call $0B56
09d8: cd 91 04     call $0491
09db: cd b6 05     call $05B6
09de: 3e 00        ld   a,$00
09e0: cd a6 04     call $04A6
09e3: 3a 03 c2     ld   a,($C203)
09e6: 4f           ld   c,a
09e7: ed 79        out  (c),a
09e9: cd 54 07     call $0754
09ec: 21 80 00     ld   hl,$0080
09ef: 22 1b c2     ld   ($C21B),hl
09f2: 3e 24        ld   a,$24
09f4: c3 a6 04     jp   $04A6
09f7: cb 5f        bit  3,a
09f9: 28 13        jr   z,$0A0E
09fb: 0e 0e        ld   c,$0E
09fd: 3a d6 c0     ld   a,($C0D6)
0a00: e6 3f        and  $3F
0a02: 28 06        jr   z,$0A0A
0a04: ee 20        xor  $20
0a06: 20 06        jr   nz,$0A0E
0a08: 0e 54        ld   c,$54
0a0a: 79           ld   a,c
0a0b: cd 5e 06     call $065E
0a0e: 3a 09 c8     ld   a,($C809)
0a11: e6 40        and  $40
0a13: c2 8f 3a     jp   nz,$3A8F
0a16: 3a 03 c8     ld   a,($C803)
0a19: b7           or   a
0a1a: 3a 1b c2     ld   a,($C21B)
0a1d: ca 3a 0a     jp   z,$0A3A
0a20: 3e 91        ld   a,$91
0a22: cd 15 08     call $0815
0a25: cd 0c 0b     call $0B0C
0a28: 21 00 03     ld   hl,$0300
0a2b: 18 c2        jr   $09EF
0a2d: 3a 28 c1     ld   a,($C128)
0a30: 0f           rrca
0a31: 30 8d        jr   nc,$09C0
0a33: 3a 1b c2     ld   a,($C21B)
0a36: cb 7f        bit  7,a
0a38: 20 bd        jr   nz,$09F7
0a3a: e6 61        and  $61
0a3c: c8           ret  z
0a3d: 0f           rrca
0a3e: 38 47        jr   c,$0A87
0a40: 3a 2b c2     ld   a,($C22B)
0a43: cd 5e 06     call $065E
0a46: 3e 01        ld   a,$01
0a48: cd e4 04     call $04E4
0a4b: 21 1b c2     ld   hl,$C21B
0a4e: cb 7e        bit  7,(hl)
0a50: f5           push af
0a51: c4 0c 0b     call nz,$0B0C
0a54: f1           pop  af
0a55: c2 ec 09     jp   nz,$09EC
0a58: cb 96        res  2,(hl)
0a5a: cb b6        res  6,(hl)
0a5c: ed 4b 2d c2  ld   bc,($C22D)
0a60: 21 29 c1     ld   hl,$C129
0a63: 71           ld   (hl),c
0a64: 3a 2a c2     ld   a,($C22A)
0a67: b7           or   a
0a68: f5           push af
0a69: c4 0c 0b     call nz,$0B0C
0a6c: f1           pop  af
0a6d: 20 31        jr   nz,$0AA0
0a6f: 21 1e c2     ld   hl,$C21E
0a72: cb c6        set  0,(hl)
0a74: 2b           dec  hl
0a75: 7e           ld   a,(hl)
0a76: b0           or   b
0a77: 77           ld   (hl),a
0a78: 3e 0e        ld   a,$0E
0a7a: cd 5e 06     call $065E
0a7d: 3e 14        ld   a,$14
0a7f: cd 15 08     call $0815
0a82: 3e 80        ld   a,$80
0a84: c3 e4 04     jp   $04E4
0a87: 21 1b c2     ld   hl,$C21B
0a8a: cb 86        res  0,(hl)
0a8c: 23           inc  hl
0a8d: 23           inc  hl
0a8e: 7e           ld   a,(hl)
0a8f: 23           inc  hl
0a90: cb 86        res  0,(hl)
0a92: e6 30        and  $30
0a94: fe 30        cp   $30
0a96: 20 08        jr   nz,$0AA0
0a98: 3e 00        ld   a,$00
0a9a: cd cf 04     call $04CF
0a9d: c3 d2 09     jp   $09D2
0aa0: cd b6 05     call $05B6
0aa3: 3a 29 c1     ld   a,($C129)
0aa6: 21 1d c2     ld   hl,$C21D
0aa9: a6           and  (hl)
0aaa: 20 31        jr   nz,$0ADD
0aac: 3a 09 c8     ld   a,($C809)
0aaf: e6 10        and  $10
0ab1: 20 20        jr   nz,$0AD3
0ab3: cd 18 07     call $0718
0ab6: 06 13        ld   b,$13
0ab8: 21 f5 c1     ld   hl,$C1F5
0abb: 11 08 c2     ld   de,$C208
0abe: cd 21 05     call $0521
0ac1: 3a 04 c2     ld   a,($C204)
0ac4: 32 34 c1     ld   ($C134),a
0ac7: 3a 03 c2     ld   a,($C203)
0aca: 4f           ld   c,a
0acb: ed 79        out  (c),a
0acd: cd 54 07     call $0754
0ad0: cd 91 04     call $0491
0ad3: 21 1d c2     ld   hl,$C21D
0ad6: 7e           ld   a,(hl)
0ad7: ee 40        xor  $40
0ad9: 77           ld   (hl),a
0ada: cd 19 05     call $0519
0add: 3a d6 c0     ld   a,($C0D6)
0ae0: 6f           ld   l,a
0ae1: 26 00        ld   h,$00
0ae3: 11 9c 0f     ld   de,$0F9C
0ae6: 19           add  hl,de
0ae7: 7e           ld   a,(hl)
0ae8: 23           inc  hl
0ae9: e5           push hl
0aea: 06 30        ld   b,$30
0aec: cd b7 10     call $10B7
0aef: 3e 01        ld   a,$01
0af1: cd e4 04     call $04E4
0af4: 3e 01        ld   a,$01
0af6: cd cc 10     call $10CC
0af9: e1           pop  hl
0afa: be           cp   (hl)
0afb: 28 09        jr   z,$0B06
0afd: 1e 47        ld   e,$47
0aff: 16 00        ld   d,$00
0b01: 21 98 c1     ld   hl,$C198
0b04: 19           add  hl,de
0b05: 73           ld   (hl),e
0b06: 21 00 05     ld   hl,$0500
0b09: c3 ef 09     jp   $09EF
0b0c: 06 24        ld   b,$24
0b0e: 3e 01        ld   a,$01
0b10: cd cf 04     call $04CF
0b13: 3c           inc  a
0b14: 10 fa        djnz $0B10
0b16: 21 43 c2     ld   hl,$C243
0b19: 11 44 c2     ld   de,$C244
0b1c: 36 00        ld   (hl),$00
0b1e: 01 69 05     ld   bc,$0569
0b21: ed b0        ldir
0b23: c3 91 04     jp   $0491
0b26: cd 56 0b     call $0B56
0b29: 0e 00        ld   c,$00
0b2b: 21 e3 c0     ld   hl,$C0E3
0b2e: 11 54 c1     ld   de,$C154
0b31: cd 7f 11     call $117F
0b34: 21 dd c0     ld   hl,$C0DD
0b37: 11 5a c1     ld   de,$C15A
0b3a: cd 7f 11     call $117F
0b3d: 3e 01        ld   a,$01
0b3f: cd 5e 06     call $065E
0b42: 3e 03        ld   a,$03
0b44: cd 5e 06     call $065E
0b47: 3e 07        ld   a,$07
0b49: cd 5e 06     call $065E
0b4c: 3e 08        ld   a,$08
0b4e: cd 5e 06     call $065E
0b51: 3e 01        ld   a,$01
0b53: c3 e4 04     jp   $04E4
0b56: 3a 09 c8     ld   a,($C809)
0b59: e6 20        and  $20
0b5b: 21 80 06     ld   hl,$0680
0b5e: 11 80 08     ld   de,$0880
0b61: 28 01        jr   z,$0B64
0b63: eb           ex   de,hl
0b64: 22 f5 c1     ld   ($C1F5),hl
0b67: ed 53 08 c2  ld   ($C208),de
0b6b: 21 80 0a     ld   hl,$0A80
0b6e: 11 80 0c     ld   de,$0C80
0b71: 28 01        jr   z,$0B74
0b73: eb           ex   de,hl
0b74: 22 f7 c1     ld   ($C1F7),hl
0b77: ed 53 0a c2  ld   ($C20A),de
0b7b: 21 80 02     ld   hl,$0280
0b7e: 11 80 04     ld   de,$0480
0b81: 28 01        jr   z,$0B84
0b83: eb           ex   de,hl
0b84: 22 f9 c1     ld   ($C1F9),hl
0b87: ed 53 0c c2  ld   ($C20C),de
0b8b: 21 00 04     ld   hl,$0400
0b8e: 11 00 fc     ld   de,$FC00
0b91: 28 01        jr   z,$0B94
0b93: eb           ex   de,hl
0b94: 22 fb c1     ld   ($C1FB),hl
0b97: ed 53 0e c2  ld   ($C20E),de
0b9b: 21 00 08     ld   hl,$0800
0b9e: 11 00 00     ld   de,$0000
0ba1: 28 01        jr   z,$0BA4
0ba3: eb           ex   de,hl
0ba4: 22 fd c1     ld   ($C1FD),hl
0ba7: ed 53 10 c2  ld   ($C210),de
0bab: 21 00 00     ld   hl,$0000
0bae: 11 00 f8     ld   de,$F800
0bb1: 28 01        jr   z,$0BB4
0bb3: eb           ex   de,hl
0bb4: 22 ff c1     ld   ($C1FF),hl
0bb7: ed 53 12 c2  ld   ($C212),de
0bbb: 21 01 3f     ld   hl,$3F01
0bbe: 11 ef 3f     ld   de,$3FEF
0bc1: 28 01        jr   z,$0BC4
0bc3: eb           ex   de,hl
0bc4: 22 01 c2     ld   ($C201),hl
0bc7: ed 53 14 c2  ld   ($C214),de
0bcb: 3e 03        ld   a,$03
0bcd: 06 02        ld   b,$02
0bcf: 11 03 c2     ld   de,$C203
0bd2: 21 16 c2     ld   hl,$C216
0bd5: 28 01        jr   z,$0BD8
0bd7: eb           ex   de,hl
0bd8: 12           ld   (de),a
0bd9: 70           ld   (hl),b
0bda: 3e f1        ld   a,$F1
0bdc: 06 ff        ld   b,$FF
0bde: 11 04 c2     ld   de,$C204
0be1: 21 17 c2     ld   hl,$C217
0be4: 28 01        jr   z,$0BE7
0be6: eb           ex   de,hl
0be7: 12           ld   (de),a
0be8: 70           ld   (hl),b
0be9: 21 80 00     ld   hl,$0080
0bec: 11 00 00     ld   de,$0000
0bef: 28 01        jr   z,$0BF2
0bf1: eb           ex   de,hl
0bf2: 22 05 c2     ld   ($C205),hl
0bf5: ed 53 18 c2  ld   ($C218),de
0bf9: 3e ce        ld   a,$CE
0bfb: 06 cc        ld   b,$CC
0bfd: 11 07 c2     ld   de,$C207
0c00: 21 1a c2     ld   hl,$C21A
0c03: 28 01        jr   z,$0C06
0c05: eb           ex   de,hl
0c06: 12           ld   (de),a
0c07: 70           ld   (hl),b
0c08: c9           ret
0c09: 00           nop
0c0a: 20 00        jr   nz,$0C0C
0c0c: 00           nop
0c0d: 20 00        jr   nz,$0C0F
0c0f: 00           nop
0c10: 18 00        jr   $0C12
0c12: 00           nop
0c13: 16 00        ld   d,$00
0c15: 00           nop
0c16: 14           inc  d
0c17: 00           nop
0c18: 00           nop
0c19: 12           ld   (de),a
0c1a: 00           nop
0c1b: 00           nop
0c1c: 10 00        djnz $0C1E
0c1e: 00           nop
0c1f: 08           ex   af,af'
0c20: 00           nop
0c21: 00           nop
0c22: 06 00        ld   b,$00
0c24: 00           nop
0c25: 04           inc  b
0c26: 00           nop
0c27: 00           nop
0c28: 02           ld   (bc),a
0c29: 00           nop
0c2a: 1c           inc  e
0c2b: 11 12 17     ld   de,$1712
0c2e: 13           inc  de
0c2f: 1e 14        ld   e,$14
0c31: 1e 14        ld   e,$14
0c33: 1e 1c        ld   e,$1C
0c35: 11 12 17     ld   de,$1712
0c38: 13           inc  de
0c39: 1e 14        ld   e,$14
0c3b: 1e 1c        ld   e,$1C
0c3d: 0a           ld   a,(bc)
0c3e: 17           rla
0c3f: 0c           inc  c
0c40: 11 18 1e     ld   de,$1E18
0c43: 16 0e        ld   d,$0E
0c45: 1d           dec  e
0c46: 18 0a        jr   $0C52
0c48: 05           dec  b
0c49: 05           dec  b
0c4a: 05           dec  b
0c4b: 04           inc  b
0c4c: 04           inc  b
0c4d: 04           inc  b
0c4e: 03           inc  bc
0c4f: 03           inc  bc
0c50: 02           ld   (bc),a
0c51: 02           ld   (bc),a
0c52: 21 40 c0     ld   hl,$C040
0c55: 7e           ld   a,(hl)
0c56: b7           or   a
0c57: 28 02        jr   z,$0C5B
0c59: 35           dec  (hl)
0c5a: c9           ret
0c5b: 21 1c c2     ld   hl,$C21C
0c5e: 7e           ld   a,(hl)
0c5f: b7           or   a
0c60: 20 2e        jr   nz,$0C90
0c62: 34           inc  (hl)
0c63: 21 1d c2     ld   hl,$C21D
0c66: 11 1e c2     ld   de,$C21E
0c69: 01 25 00     ld   bc,$0025
0c6c: 36 00        ld   (hl),$00
0c6e: ed b0        ldir
0c70: cd b0 0d     call $0DB0
0c73: 32 2a c2     ld   ($C22A),a
0c76: 32 3c c2     ld   ($C23C),a
0c79: 3e 01        ld   a,$01
0c7b: 32 2b c2     ld   ($C22B),a
0c7e: 3e 04        ld   a,$04
0c80: 32 3d c2     ld   ($C23D),a
0c83: 21 10 20     ld   hl,$2010
0c86: 22 2d c2     ld   ($C22D),hl
0c89: 21 20 10     ld   hl,$1020
0c8c: 22 3f c2     ld   ($C23F),hl
0c8f: c9           ret
0c90: fe 01        cp   $01
0c92: 21 3f c0     ld   hl,$C03F
0c95: c2 18 0d     jp   nz,$0D18
0c98: cb 46        bit  0,(hl)
0c9a: 20 21        jr   nz,$0CBD
0c9c: 34           inc  (hl)
0c9d: cd b6 05     call $05B6
0ca0: cd 29 06     call $0629
0ca3: cd a1 07     call $07A1
0ca6: 3e 01        ld   a,$01
0ca8: 32 4b c2     ld   ($C24B),a
0cab: 3e 60        ld   a,$60
0cad: 32 4c c2     ld   ($C24C),a
0cb0: 3e 0f        ld   a,$0F
0cb2: cd 5e 06     call $065E
0cb5: 3e 01        ld   a,$01
0cb7: cd e4 04     call $04E4
0cba: c3 12 0e     jp   $0E12
0cbd: cd 0a 09     call $090A
0cc0: 21 3f c0     ld   hl,$C03F
0cc3: cb 4e        bit  1,(hl)
0cc5: 20 07        jr   nz,$0CCE
0cc7: 2b           dec  hl
0cc8: 34           inc  (hl)
0cc9: c0           ret  nz
0cca: 23           inc  hl
0ccb: cb ce        set  1,(hl)
0ccd: c9           ret
0cce: cd fb 1e     call $1EFB
0cd1: 21 3e c0     ld   hl,$C03E
0cd4: 5e           ld   e,(hl)
0cd5: 34           inc  (hl)
0cd6: 23           inc  hl
0cd7: 20 1f        jr   nz,$0CF8
0cd9: cb 5e        bit  3,(hl)
0cdb: 20 03        jr   nz,$0CE0
0cdd: cb de        set  3,(hl)
0cdf: c9           ret
0ce0: 36 00        ld   (hl),$00
0ce2: 23           inc  hl
0ce3: 36 c8        ld   (hl),$C8
0ce5: cd 89 1f     call $1F89
0ce8: 21 1c c2     ld   hl,$C21C
0ceb: 36 02        ld   (hl),$02
0ced: cd b6 05     call $05B6
0cf0: 3e 55        ld   a,$55
0cf2: cd 5e 06     call $065E
0cf5: c3 71 08     jp   $0871
0cf8: cb 56        bit  2,(hl)
0cfa: c0           ret  nz
0cfb: cb 3b        srl  e
0cfd: cb 3b        srl  e
0cff: 16 00        ld   d,$00
0d01: 21 c2 0d     ld   hl,$0DC2
0d04: 19           add  hl,de
0d05: 7e           ld   a,(hl)
0d06: fe ff        cp   $FF
0d08: 20 0a        jr   nz,$0D14
0d0a: af           xor  a
0d0b: 32 4b c2     ld   ($C24B),a
0d0e: 21 3f c0     ld   hl,$C03F
0d11: cb d6        set  2,(hl)
0d13: c9           ret
0d14: 32 4c c2     ld   ($C24C),a
0d17: c9           ret
0d18: fe 02        cp   $02
0d1a: 20 08        jr   nz,$0D24
0d1c: 21 1c c2     ld   hl,$C21C
0d1f: 36 05        ld   (hl),$05
0d21: c3 b6 05     jp   $05B6
0d24: fe 03        cp   $03
0d26: 20 74        jr   nz,$0D9C
0d28: cb 46        bit  0,(hl)
0d2a: 20 1b        jr   nz,$0D47
0d2c: 34           inc  (hl)
0d2d: cd 63 0c     call $0C63
0d30: cd b6 05     call $05B6
0d33: 3a 66 c1     ld   a,($C166)
0d36: b7           or   a
0d37: c4 54 07     call nz,$0754
0d3a: 3e 0a        ld   a,$0A
0d3c: cd 5e 06     call $065E
0d3f: 3e 0b        ld   a,$0B
0d41: cd 5e 06     call $065E
0d44: c3 38 0e     jp   $0E38
0d47: cd 6e 06     call $066E
0d4a: 3a 03 c8     ld   a,($C803)
0d4d: fe 02        cp   $02
0d4f: 30 10        jr   nc,$0D61
0d51: 3e 0c        ld   a,$0C
0d53: cd 5e 06     call $065E
0d56: 3a 0b c8     ld   a,($C80B)
0d59: e6 10        and  $10
0d5b: c8           ret  z
0d5c: 01 10 01     ld   bc,$0110
0d5f: 18 12        jr   $0D73
0d61: 3e 0d        ld   a,$0D
0d63: cd 5e 06     call $065E
0d66: 3a 0b c8     ld   a,($C80B)
0d69: cb 67        bit  4,a
0d6b: 20 ef        jr   nz,$0D5C
0d6d: e6 20        and  $20
0d6f: c8           ret  z
0d70: 01 80 02     ld   bc,$0280
0d73: 21 02 c8     ld   hl,$C802
0d76: cb 46        bit  0,(hl)
0d78: 20 f9        jr   nz,$0D73
0d7a: 21 03 c8     ld   hl,$C803
0d7d: 7e           ld   a,(hl)
0d7e: 90           sub  b
0d7f: 77           ld   (hl),a
0d80: 21 1c c2     ld   hl,$C21C
0d83: 36 05        ld   (hl),$05
0d85: 23           inc  hl
0d86: 71           ld   (hl),c
0d87: cd f3 10     call $10F3
0d8a: cd 24 0f     call $0F24
0d8d: cd 6c 0f     call $0F6C
0d90: cd 82 0f     call $0F82
0d93: cd 88 0f     call $0F88
0d96: cd 00 11     call $1100
0d99: c3 b6 05     jp   $05B6
0d9c: 21 ca 0d     ld   hl,$0DCA
0d9f: 22 d8 c0     ld   ($C0D8),hl
0da2: af           xor  a
0da3: 32 da c0     ld   ($C0DA),a
0da6: 3e 24        ld   a,$24
0da8: cd cf 04     call $04CF
0dab: 3e 01        ld   a,$01
0dad: c3 a6 04     jp   $04A6
0db0: 3a 0a c8     ld   a,($C80A)
0db3: e6 03        and  $03
0db5: 5f           ld   e,a
0db6: 16 00        ld   d,$00
0db8: 21 be 0d     ld   hl,$0DBE
0dbb: 19           add  hl,de
0dbc: 7e           ld   a,(hl)
0dbd: c9           ret
0dbe: 03           inc  bc
0dbf: 05           dec  b
0dc0: 01 02 60     ld   bc,$6002
0dc3: 5a           ld   e,d
0dc4: 5b           ld   e,e
0dc5: 5c           ld   e,h
0dc6: 5d           ld   e,l
0dc7: 5e           ld   e,(hl)
0dc8: 5f           ld   e,a
0dc9: 2d           dec  l
0dca: ff           rst  $38
0dcb: 40           ld   b,b
0dcc: 13           inc  de
0dcd: 80           add  a,b
0dce: 18 80        jr   $0D50
0dd0: 12           ld   (de),a
0dd1: 60           ld   h,b
0dd2: 18 20        jr   $0DF4
0dd4: 11 40 1c     ld   de,$1C40
0dd7: 20 18        jr   nz,$0DF1
0dd9: 40           ld   b,b
0dda: 12           ld   (de),a
0ddb: 60           ld   h,b
0ddc: 18 20        jr   $0DFE
0dde: 11 20 16     ld   de,$1620
0de1: 40           ld   b,b
0de2: 12           ld   (de),a
0de3: 60           ld   h,b
0de4: 18 60        jr   $0E46
0de6: 12           ld   (de),a
0de7: 10 38        djnz $0E21
0de9: 60           ld   h,b
0dea: 12           ld   (de),a
0deb: 20 1c        jr   nz,$0E09
0ded: 20 18        jr   nz,$0E07
0def: 10 38        djnz $0E29
0df1: ff           rst  $38
0df2: 00           nop
0df3: af           xor  a
0df4: 32 df c1     ld   ($C1DF),a
0df7: 32 e7 c1     ld   ($C1E7),a
0dfa: 21 00 00     ld   hl,$0000
0dfd: 22 e5 c1     ld   ($C1E5),hl
0e00: c9           ret
0e01: 21 0d 0e     ld   hl,$0E0D
0e04: 11 e0 c1     ld   de,$C1E0
0e07: 01 05 00     ld   bc,$0005
0e0a: ed b0        ldir
0e0c: c9           ret
0e0d: 34           inc  (hl)
0e0e: 21 29 34     ld   hl,$3429
0e11: 2f           cpl
0e12: ed 5b 05 c2  ld   de,($C205)
0e16: dd 21 5b f1  ld   ix,$F15B
0e1a: dd 19        add  ix,de
0e1c: fd 21 c9 c1  ld   iy,$C1C9
0e20: 06 05        ld   b,$05
0e22: 0e 17        ld   c,$17
0e24: 11 40 00     ld   de,$0040
0e27: cd 2b 00     call $002B
0e2a: dd 7e e9     ld   a,(ix-$17)
0e2d: 81           add  a,c
0e2e: fd 77 17     ld   (iy+$17),a
0e31: dd 19        add  ix,de
0e33: fd 23        inc  iy
0e35: 10 f3        djnz $0E2A
0e37: c9           ret
0e38: 11 ff c0     ld   de,$C0FF
0e3b: 2e e5        ld   l,$E5
0e3d: 26 00        ld   h,$00
0e3f: 19           add  hl,de
0e40: 06 05        ld   b,$05
0e42: af           xor  a
0e43: 86           add  a,(hl)
0e44: 2b           dec  hl
0e45: 10 fc        djnz $0E43
0e47: fe e1        cp   $E1
0e49: c8           ret  z
0e4a: 1e 27        ld   e,$27
0e4c: 16 00        ld   d,$00
0e4e: 21 b8 c1     ld   hl,$C1B8
0e51: 19           add  hl,de
0e52: 73           ld   (hl),e
0e53: c9           ret
0e54: 3a e7 c1     ld   a,($C1E7)
0e57: 2a e5 c1     ld   hl,($C1E5)
0e5a: 95           sub  l
0e5b: 86           add  a,(hl)
0e5c: 32 e7 c1     ld   ($C1E7),a
0e5f: 23           inc  hl
0e60: 22 e5 c1     ld   ($C1E5),hl
0e63: 01 01 40     ld   bc,$4001
0e66: 09           add  hl,bc
0e67: d0           ret  nc
0e68: 22 e5 c1     ld   ($C1E5),hl
0e6b: 7d           ld   a,l
0e6c: 21 e7 c1     ld   hl,$C1E7
0e6f: ae           xor  (hl)
0e70: 77           ld   (hl),a
0e71: c8           ret  z
0e72: 21 a8 c1     ld   hl,$C1A8
0e75: 06 00        ld   b,$00
0e77: 0e 37        ld   c,$37
0e79: 09           add  hl,bc
0e7a: 71           ld   (hl),c
0e7b: c9           ret
0e7c: 1f           rra
0e7d: c5           push bc
0e7e: 7b           ld   a,e
0e7f: 48           ld   c,b
0e80: ec 78 03     call pe,$0378
0e83: 01 dd 2d     ld   bc,$2DDD
0e86: ff           rst  $38
0e87: dd           db   $dd
0e88: d7           rst  $10
0e89: 08           ex   af,af'
0e8a: e6 00        and  $00
0e8c: 85           add  a,l
0e8d: a5           and  l
0e8e: 53           ld   d,e
0e8f: 79           ld   a,c
0e90: ab           xor  e
0e91: c6 1c        add  a,$1C
0e93: 01 27 0c     ld   bc,$0C27
0e96: 51           ld   d,c
0e97: 91           sub  c
0e98: 5b           ld   e,e
0e99: 18 28        jr   $0EC3
0e9b: 00           nop
0e9c: d1           pop  de
0e9d: 60           ld   h,b
0e9e: 1c           inc  e
0e9f: ef           rst  $28
0ea0: 85           add  a,l
0ea1: f2 28 01     jp   p,$0128
0ea4: 9f           sbc  a,a
0ea5: f1           pop  af
0ea6: e0           ret  po
0ea7: 30 88        jr   nc,$0E31
0ea9: d0           ret  nc
0eaa: 73           ld   (hl),e
0eab: 01 99 81     ld   bc,$8199
0eae: 17           rla
0eaf: 32 47 4f     ld   ($4F47),a
0eb2: 4c           ld   c,h
0eb3: 00           nop
0eb4: 6f           ld   l,a
0eb5: 2d           dec  l
0eb6: e8           ret  pe
0eb7: 66           ld   h,(hl)
0eb8: d1           pop  de
0eb9: 9b           sbc  a,e
0eba: d8           ret  c
0ebb: 00           nop
0ebc: b9           cp   c
0ebd: 2b           dec  hl
0ebe: 1b           dec  de
0ebf: 7d           ld   a,l
0ec0: a9           xor  c
0ec1: 1d           dec  e
0ec2: b9           cp   c
0ec3: 00           nop
0ec4: d7           rst  $10
0ec5: 26 c0        ld   h,$C0
0ec7: 9f           sbc  a,a
0ec8: b1           or   c
0ec9: a4           and  h
0eca: 57           ld   d,a
0ecb: 01 db f2     ld   bc,$F2DB
0ece: 10 1c        djnz $0EEC
0ed0: 35           dec  (hl)
0ed1: 82           add  a,d
0ed2: 9f           sbc  a,a
0ed3: 00           nop
0ed4: cd ce 1f     call $1FCE
0ed7: 68           ld   l,b
0ed8: e1           pop  hl
0ed9: d4 50 00     call nc,$0050
0edc: d7           rst  $10
0edd: 7d           ld   a,l
0ede: ce 16        adc  a,$16
0ee0: ae           xor  (hl)
0ee1: c8           ret  z
0ee2: 42           ld   b,d
0ee3: 01 65 b4     ld   bc,$B465
0ee6: c6 fa        add  a,$FA
0ee8: 87           add  a,a
0ee9: 85           add  a,l
0eea: 58           ld   e,b
0eeb: 01 31 ad     ld   bc,$AD31
0eee: 48           ld   c,b
0eef: 17           rla
0ef0: db b4        in   a,($B4)
0ef2: 01 00 4f     ld   bc,$4F00
0ef5: f5           push af
0ef6: 02           ld   (bc),a
0ef7: da 55 53     jp   c,$5355
0efa: 66           ld   h,(hl)
0efb: 00           nop
0efc: d1           pop  de
0efd: a7           and  a
0efe: b6           or   (hl)
0eff: 5a           ld   e,d
0f00: 23           inc  hl
0f01: 25           dec  h
0f02: 32 01 eb     ld   ($EB01),a
0f05: 4d           ld   c,l
0f06: 59           ld   e,c
0f07: 0a           ld   a,(bc)
0f08: a3           and  e
0f09: b7           or   a
0f0a: d5           push de
0f0b: 00           nop
0f0c: 49           ld   c,c
0f0d: f3           di
0f0e: c4 30 50     call nz,$5030
0f11: 29           add  hl,hl
0f12: d6 00        sub  $00
0f14: 91           sub  c
0f15: ff           rst  $38
0f16: 54           ld   d,h
0f17: 45           ld   b,l
0f18: ce a6        adc  a,$A6
0f1a: 79           ld   a,c
0f1b: 01 01 02     ld   bc,$0201
0f1e: 04           inc  b
0f1f: 08           ex   af,af'
0f20: 10 20        djnz $0F42
0f22: 40           ld   b,b
0f23: 80           add  a,b
0f24: 21 e8 c1     ld   hl,$C1E8
0f27: 22 eb c1     ld   ($C1EB),hl
0f2a: 06 08        ld   b,$08
0f2c: 21 ed c1     ld   hl,$C1ED
0f2f: 36 00        ld   (hl),$00
0f31: 23           inc  hl
0f32: 10 fb        djnz $0F2F
0f34: 06 14        ld   b,$14
0f36: 78           ld   a,b
0f37: 3d           dec  a
0f38: 4f           ld   c,a
0f39: e6 07        and  $07
0f3b: 21 1c 0f     ld   hl,$0F1C
0f3e: 16 00        ld   d,$00
0f40: 5f           ld   e,a
0f41: 19           add  hl,de
0f42: 7e           ld   a,(hl)
0f43: 59           ld   e,c
0f44: cb 3b        srl  e
0f46: cb 3b        srl  e
0f48: cb 3b        srl  e
0f4a: 2a eb c1     ld   hl,($C1EB)
0f4d: 19           add  hl,de
0f4e: a6           and  (hl)
0f4f: 28 18        jr   z,$0F69
0f51: 59           ld   e,c
0f52: cb 23        sla  e
0f54: cb 23        sla  e
0f56: cb 23        sla  e
0f58: 21 7c 0e     ld   hl,$0E7C
0f5b: 19           add  hl,de
0f5c: 0e 08        ld   c,$08
0f5e: 11 ed c1     ld   de,$C1ED
0f61: 1a           ld   a,(de)
0f62: 8e           adc  a,(hl)
0f63: 12           ld   (de),a
0f64: 23           inc  hl
0f65: 13           inc  de
0f66: 0d           dec  c
0f67: 20 f8        jr   nz,$0F61
0f69: 10 cb        djnz $0F36
0f6b: c9           ret
0f6c: 11 ed c1     ld   de,$C1ED
0f6f: 21 40 00     ld   hl,$0040
0f72: 06 08        ld   b,$08
0f74: e5           push hl
0f75: c5           push bc
0f76: 45           ld   b,l
0f77: 1a           ld   a,(de)
0f78: cd b7 10     call $10B7
0f7b: c1           pop  bc
0f7c: e1           pop  hl
0f7d: 23           inc  hl
0f7e: 13           inc  de
0f7f: 10 f3        djnz $0F74
0f81: c9           ret
0f82: 3e 0e        ld   a,$0E
0f84: cd cc 10     call $10CC
0f87: c9           ret
0f88: 21 40 00     ld   hl,$0040
0f8b: 11 e8 c1     ld   de,$C1E8
0f8e: 06 03        ld   b,$03
0f90: e5           push hl
0f91: 7d           ld   a,l
0f92: cd c3 10     call $10C3
0f95: e1           pop  hl
0f96: 12           ld   (de),a
0f97: 23           inc  hl
0f98: 13           inc  de
0f99: 10 f5        djnz $0F90
0f9b: c9           ret
0f9c: 00           nop
0f9d: 11 32 63     ld   de,$6332
0fa0: a4           and  h
0fa1: f5           push af
0fa2: 56           ld   d,(hl)
0fa3: c7           rst  $00
0fa4: 48           ld   c,b
0fa5: d9           exx
0fa6: 7a           ld   a,d
0fa7: 2b           dec  hl
0fa8: ec bd 9e     call pe,$9EBD
0fab: 8f           adc  a,a
0fac: 90           sub  b
0fad: a1           and  c
0fae: c2 f3 34     jp   nz,$34F3
0fb1: 85           add  a,l
0fb2: e6 57        and  $57
0fb4: d8           ret  c
0fb5: 69           ld   l,c
0fb6: 0a           ld   a,(bc)
0fb7: bb           cp   e
0fb8: 7c           ld   a,h
0fb9: 4d           ld   c,l
0fba: 2e 1f        ld   l,$1F
0fbc: 20 31        jr   nz,$0FEF
0fbe: 52           ld   d,d
0fbf: 83           add  a,e
0fc0: c4 15 76     call nz,$7615
0fc3: e7           rst  $20
0fc4: 68           ld   l,b
0fc5: f9           ld   sp,hl
0fc6: 9a           sbc  a,d
0fc7: 4b           ld   c,e
0fc8: 0c           inc  c
0fc9: dd be af     cp   (ix-$51)
0fcc: b0           or   b
0fcd: c1           pop  bc
0fce: e2 13 54     jp   po,$5413
0fd1: a5           and  l
0fd2: 06 77        ld   b,$77
0fd4: f8           ret  m
0fd5: 89           adc  a,c
0fd6: 2a db 9c     ld   hl,($9CDB)
0fd9: 6d           ld   l,l
0fda: 4e           ld   c,(hl)
0fdb: 3f           ccf
0fdc: 40           ld   b,b
0fdd: 51           ld   d,c
0fde: 72           ld   (hl),d
0fdf: a3           and  e
0fe0: e4 35 96     call po,$9635
0fe3: 07           rlca
0fe4: 88           adc  a,b
0fe5: 19           add  hl,de
0fe6: ba           cp   d
0fe7: 6b           ld   l,e
0fe8: 2c           inc  l
0fe9: fd           db   $fd
0fea: de cf        sbc  a,$CF
0fec: d0           ret  nc
0fed: e1           pop  hl
0fee: 02           ld   (bc),a
0fef: 33           inc  sp
0ff0: 74           ld   (hl),h
0ff1: c5           push bc
0ff2: 26 97        ld   h,$97
0ff4: 18 a9        jr   $0F9F
0ff6: 4a           ld   c,d
0ff7: fb           ei
0ff8: bc           cp   h
0ff9: 8d           adc  a,l
0ffa: 6e           ld   l,(hl)
0ffb: 5f           ld   e,a
0ffc: 60           ld   h,b
0ffd: 71           ld   (hl),c
0ffe: 92           sub  d
0fff: c3 04 55     jp   $5504
1002: b6           or   (hl)
1003: 27           daa
1004: a8           xor  b
1005: 39           add  hl,sp
1006: da 8b 4c     jp   c,$4C8B
1009: 1d           dec  e
100a: fe ef        cp   $EF
100c: f0           ret  p
100d: 01 22 53     ld   bc,$5322
1010: 94           sub  h
1011: e5           push hl
1012: 46           ld   b,(hl)
1013: b7           or   a
1014: 38 c9        jr   c,$0FDF
1016: 6a           ld   l,d
1017: 1b           dec  de
1018: dc ad 8e     call c,$8EAD
101b: 7f           ld   a,a
101c: 80           add  a,b
101d: 91           sub  c
101e: b2           or   d
101f: e3           ex   (sp),hl
1020: 24           inc  h
1021: 75           ld   (hl),l
1022: d6 47        sub  $47
1024: c8           ret  z
1025: 59           ld   e,c
1026: fa ab 6c     jp   m,$6CAB
1029: 3d           dec  a
102a: 1e 0f        ld   e,$0F
102c: 10 21        djnz $104F
102e: 42           ld   b,d
102f: 73           ld   (hl),e
1030: b4           or   h
1031: 05           dec  b
1032: 66           ld   h,(hl)
1033: d7           rst  $10
1034: 58           ld   e,b
1035: e9           jp   (hl)
1036: 8a           adc  a,d
1037: 3b           dec  sp
1038: fc cd ae     call m,$AECD
103b: 9f           sbc  a,a
103c: a0           and  b
103d: b1           or   c
103e: d2 03 44     jp   nc,$4403
1041: 95           sub  l
1042: f6 67        or   $67
1044: e8           ret  pe
1045: 79           ld   a,c
1046: 1a           ld   a,(de)
1047: cb 8c        res  1,h
1049: 5d           ld   e,l
104a: 3e 2f        ld   a,$2F
104c: 30 41        jr   nc,$108F
104e: 62           ld   h,d
104f: 93           sub  e
1050: d4 25 86     call nc,$8625
1053: f7           rst  $30
1054: 78           ld   a,b
1055: 09           add  hl,bc
1056: aa           xor  d
1057: 5b           ld   e,e
1058: 1c           inc  e
1059: ed           db   $ed
105a: ce bf        adc  a,$BF
105c: c0           ret  nz
105d: d1           pop  de
105e: f2 23 64     jp   p,$6423
1061: b5           or   l
1062: 16 87        ld   d,$87
1064: 08           ex   af,af'
1065: 99           sbc  a,c
1066: 3a eb ac     ld   a,($ACEB)
1069: 7d           ld   a,l
106a: 5e           ld   e,(hl)
106b: 4f           ld   c,a
106c: 50           ld   d,b
106d: 61           ld   h,c
106e: 82           add  a,d
106f: b3           or   e
1070: f4 45 a6     call p,$A645
1073: 17           rla
1074: 98           sbc  a,b
1075: 29           add  hl,hl
1076: ca 7b 3c     jp   z,$3C7B
1079: 0d           dec  c
107a: ee df        xor  $DF
107c: e0           ret  po
107d: f1           pop  af
107e: 12           ld   (de),a
107f: 43           ld   b,e
1080: 84           add  a,h
1081: d5           push de
1082: 36 a7        ld   (hl),$A7
1084: 28 b9        jr   z,$103F
1086: 5a           ld   e,d
1087: 0b           dec  bc
1088: cc 9d 7e     call z,$7E9D
108b: 6f           ld   l,a
108c: 70           ld   (hl),b
108d: 81           add  a,c
108e: a2           and  d
108f: d3 14        out  ($14),a
1091: 65           ld   h,l
1092: c6 37        add  a,$37
1094: b8           cp   b
1095: 49           ld   c,c
1096: ea 9b 5c     jp   pe,$5C9B
1099: 2d           dec  l
109a: 0e ff        ld   c,$FF
109c: 00           nop
109d: 3a 03 e8     ld   a,($E803)
10a0: f6 73        or   $73
10a2: cd d5 10     call $10D5
10a5: cd e1 10     call $10E1
10a8: fe 83        cp   $83
10aa: c8           ret  z
10ab: 3e 11        ld   a,$11
10ad: cd 5e 06     call $065E
10b0: 3e 01        ld   a,$01
10b2: cd e4 04     call $04E4
10b5: 18 fe        jr   $10B5
10b7: f5           push af
10b8: 78           ld   a,b
10b9: f6 80        or   $80
10bb: cd d5 10     call $10D5
10be: f1           pop  af
10bf: cd d5 10     call $10D5
10c2: c9           ret
10c3: e6 7f        and  $7F
10c5: cd d5 10     call $10D5
10c8: cd e1 10     call $10E1
10cb: c9           ret
10cc: e6 0f        and  $0F
10ce: cd d5 10     call $10D5
10d1: cd e1 10     call $10E1
10d4: c9           ret
10d5: f5           push af
10d6: db 00        in   a,($00)
10d8: cb 4f        bit  1,a
10da: 28 fa        jr   z,$10D6
10dc: f1           pop  af
10dd: 32 03 e8     ld   ($E803),a
10e0: c9           ret
10e1: db 00        in   a,($00)
10e3: cb 57        bit  2,a
10e5: 20 fa        jr   nz,$10E1
10e7: 00           nop
10e8: 00           nop
10e9: 00           nop
10ea: 00           nop
10eb: 00           nop
10ec: 00           nop
10ed: 00           nop
10ee: 00           nop
10ef: 3a 03 e8     ld   a,($E803)
10f2: c9           ret
10f3: 3a 04 c2     ld   a,($C204)
10f6: 32 e8 c1     ld   ($C1E8),a
10f9: 3a 2b c2     ld   a,($C22B)
10fc: 32 e9 c1     ld   ($C1E9),a
10ff: c9           ret
1100: 3a e8 c1     ld   a,($C1E8)
1103: 32 04 c2     ld   ($C204),a
1106: 3a e9 c1     ld   a,($C1E9)
1109: 32 2b c2     ld   ($C22B),a
110c: c9           ret
110d: 3a 1c c2     ld   a,($C21C)
1110: fe 05        cp   $05
1112: c0           ret  nz
1113: 34           inc  (hl)
1114: c3 60 14     jp   $1460
1117: 3a 1b c2     ld   a,($C21B)
111a: 07           rlca
111b: d8           ret  c
111c: 21 3e c0     ld   hl,$C03E
111f: cb 46        bit  0,(hl)
1121: 28 ea        jr   z,$110D
1123: 3a 1e c2     ld   a,($C21E)
1126: 0f           rrca
1127: da f8 11     jp   c,$11F8
112a: 2a a5 c7     ld   hl,($C7A5)
112d: 7c           ld   a,h
112e: b5           or   l
112f: c8           ret  z
1130: 11 25 c2     ld   de,$C225
1133: 1a           ld   a,(de)
1134: 85           add  a,l
1135: 27           daa
1136: 12           ld   (de),a
1137: 13           inc  de
1138: 1a           ld   a,(de)
1139: 8c           adc  a,h
113a: 27           daa
113b: 12           ld   (de),a
113c: 13           inc  de
113d: 1a           ld   a,(de)
113e: ce 00        adc  a,$00
1140: 27           daa
1141: 12           ld   (de),a
1142: 21 00 00     ld   hl,$0000
1145: 22 a5 c7     ld   ($C7A5),hl
1148: dc d2 14     call c,$14D2
114b: cd b0 11     call $11B0
114e: 3a 1d c2     ld   a,($C21D)
1151: e6 40        and  $40
1153: 11 54 c1     ld   de,$C154
1156: 28 03        jr   z,$115B
1158: 11 60 c1     ld   de,$C160
115b: 21 27 c2     ld   hl,$C227
115e: 0e 00        ld   c,$00
1160: cd 7f 11     call $117F
1163: 21 27 c2     ld   hl,$C227
1166: 11 dd c0     ld   de,$C0DD
1169: cd e3 14     call $14E3
116c: d0           ret  nc
116d: 21 25 c2     ld   hl,$C225
1170: 11 db c0     ld   de,$C0DB
1173: ed a0        ldi
1175: ed a0        ldi
1177: ed a0        ldi
1179: 2b           dec  hl
117a: 11 5a c1     ld   de,$C15A
117d: 0e 00        ld   c,$00
117f: af           xor  a
1180: cd 86 11     call $1186
1183: cd 86 11     call $1186
1186: 06 02        ld   b,$02
1188: ed 6f        rld  (hl)
118a: 38 0d        jr   c,$1199
118c: 28 04        jr   z,$1192
118e: 37           scf
118f: c3 99 11     jp   $1199
1192: eb           ex   de,hl
1193: 36 2d        ld   (hl),$2D
1195: eb           ex   de,hl
1196: c3 9a 11     jp   $119A
1199: 12           ld   (de),a
119a: 08           ex   af,af'
119b: 79           ld   a,c
119c: b7           or   a
119d: 13           inc  de
119e: 20 07        jr   nz,$11A7
11a0: 08           ex   af,af'
11a1: 10 e5        djnz $1188
11a3: ed 6f        rld  (hl)
11a5: 2b           dec  hl
11a6: c9           ret
11a7: 3e 3f        ld   a,$3F
11a9: 83           add  a,e
11aa: 5f           ld   e,a
11ab: 30 f3        jr   nc,$11A0
11ad: 14           inc  d
11ae: 18 f0        jr   $11A0
11b0: 21 29 c2     ld   hl,$C229
11b3: 11 27 c2     ld   de,$C227
11b6: 06 02        ld   b,$02
11b8: cd e5 14     call $14E5
11bb: d8           ret  c
11bc: cd cb 11     call $11CB
11bf: 21 2a c2     ld   hl,$C22A
11c2: 34           inc  (hl)
11c3: cd f5 04     call $04F5
11c6: 3e 05        ld   a,$05
11c8: c3 15 08     jp   $0815
11cb: 3a 29 c2     ld   a,($C229)
11ce: 3c           inc  a
11cf: c8           ret  z
11d0: ed 5b 23 c2  ld   de,($C223)
11d4: 21 28 c2     ld   hl,$C228
11d7: 1a           ld   a,(de)
11d8: 86           add  a,(hl)
11d9: 27           daa
11da: 77           ld   (hl),a
11db: 13           inc  de
11dc: 23           inc  hl
11dd: 1a           ld   a,(de)
11de: 4f           ld   c,a
11df: cb bf        res  7,a
11e1: 8e           adc  a,(hl)
11e2: 27           daa
11e3: 30 01        jr   nc,$11E6
11e5: 9f           sbc  a,a
11e6: 77           ld   (hl),a
11e7: cb 79        bit  7,c
11e9: c0           ret  nz
11ea: 13           inc  de
11eb: ed 53 23 c2  ld   ($C223),de
11ef: c9           ret
11f0: 20 00        jr   nz,$11F2
11f2: 80           add  a,b
11f3: 80           add  a,b
11f4: 50           ld   d,b
11f5: 00           nop
11f6: 20 81        jr   nz,$1179
11f8: dd 21 4d c2  ld   ix,$C24D
11fc: cb 7e        bit  7,(hl)
11fe: 20 7e        jr   nz,$127E
1200: cb fe        set  7,(hl)
1202: cd f4 13     call $13F4
1205: d2 c2 13     jp   nc,$13C2
1208: f5           push af
1209: 3e 54        ld   a,$54
120b: cd 5e 06     call $065E
120e: 3e 12        ld   a,$12
1210: cd 5e 06     call $065E
1213: 3e 01        ld   a,$01
1215: cd e4 04     call $04E4
1218: cd 71 08     call $0871
121b: cd f4 14     call $14F4
121e: 3e 64        ld   a,$64
1220: 06 1a        ld   b,$1A
1222: cd 91 07     call $0791
1225: 21 5c 0d     ld   hl,$0D5C
1228: 22 2f c1     ld   ($C12F),hl
122b: 3e 1e        ld   a,$1E
122d: cd 5e 06     call $065E
1230: 3e 1f        ld   a,$1F
1232: cd 5e 06     call $065E
1235: 3e 0a        ld   a,$0A
1237: 32 2b c1     ld   ($C12B),a
123a: 21 4f 15     ld   hl,$154F
123d: 11 45 c1     ld   de,$C145
1240: 01 07 00     ld   bc,$0007
1243: ed b0        ldir
1245: 21 59 f6     ld   hl,$F659
1248: cd f7 14     call $14F7
124b: ed 5b 05 c2  ld   de,($C205)
124f: 19           add  hl,de
1250: 22 43 c1     ld   ($C143),hl
1253: 21 42 c1     ld   hl,$C142
1256: 34           inc  (hl)
1257: 3a 03 c8     ld   a,($C803)
125a: 32 3f c0     ld   ($C03F),a
125d: 3e fe        ld   a,$FE
125f: cd 15 08     call $0815
1262: 06 16        ld   b,$16
1264: 3a 2a c1     ld   a,($C12A)
1267: fe 03        cp   $03
1269: 30 02        jr   nc,$126D
126b: 06 15        ld   b,$15
126d: 78           ld   a,b
126e: cd 15 08     call $0815
1271: af           xor  a
1272: 32 2f c2     ld   ($C22F),a
1275: 3e 01        ld   a,$01
1277: cd e4 04     call $04E4
127a: f1           pop  af
127b: c3 d2 13     jp   $13D2
127e: cb 76        bit  6,(hl)
1280: c2 94 13     jp   nz,$1394
1283: 23           inc  hl
1284: 3a 03 c8     ld   a,($C803)
1287: b7           or   a
1288: 28 0c        jr   z,$1296
128a: be           cp   (hl)
128b: c2 51 13     jp   nz,$1351
128e: 3a 0b c8     ld   a,($C80B)
1291: e6 30        and  $30
1293: c2 51 13     jp   nz,$1351
1296: 2b           dec  hl
1297: cb 6e        bit  5,(hl)
1299: c2 51 13     jp   nz,$1351
129c: 3e 80        ld   a,$80
129e: 32 1f c2     ld   ($C21F),a
12a1: 3a d6 c0     ld   a,($C0D6)
12a4: f5           push af
12a5: 4f           ld   c,a
12a6: e6 03        and  $03
12a8: 20 0d        jr   nz,$12B7
12aa: 79           ld   a,c
12ab: e6 04        and  $04
12ad: 0f           rrca
12ae: 0f           rrca
12af: c6 3d        add  a,$3D
12b1: dd 77 00     ld   (ix+$00),a
12b4: cd 02 04     call $0402
12b7: cd 14 15     call $1514
12ba: f1           pop  af
12bb: 4f           ld   c,a
12bc: e6 07        and  $07
12be: 20 13        jr   nz,$12D3
12c0: 3a 2a c1     ld   a,($C12A)
12c3: cb 59        bit  3,c
12c5: 20 07        jr   nz,$12CE
12c7: c6 4a        add  a,$4A
12c9: cd 5e 06     call $065E
12cc: 18 05        jr   $12D3
12ce: c6 2a        add  a,$2A
12d0: cd 5e 06     call $065E
12d3: cd 37 05     call $0537
12d6: 21 2d c1     ld   hl,$C12D
12d9: 4e           ld   c,(hl)
12da: 77           ld   (hl),a
12db: 47           ld   b,a
12dc: 23           inc  hl
12dd: e6 0a        and  $0A
12df: 28 2c        jr   z,$130D
12e1: 3e 0c        ld   a,$0C
12e3: 96           sub  (hl)
12e4: 28 03        jr   z,$12E9
12e6: 34           inc  (hl)
12e7: 18 29        jr   $1312
12e9: 77           ld   (hl),a
12ea: 21 2b c1     ld   hl,$C12B
12ed: cb 58        bit  3,b
12ef: 20 0b        jr   nz,$12FC
12f1: 34           inc  (hl)
12f2: 7e           ld   a,(hl)
12f3: fe 2e        cp   $2E
12f5: 20 0e        jr   nz,$1305
12f7: 3e 0a        ld   a,$0A
12f9: 77           ld   (hl),a
12fa: 18 09        jr   $1305
12fc: 35           dec  (hl)
12fd: 7e           ld   a,(hl)
12fe: fe 09        cp   $09
1300: 20 03        jr   nz,$1305
1302: 3e 2d        ld   a,$2D
1304: 77           ld   (hl),a
1305: 08           ex   af,af'
1306: cd 01 15     call $1501
1309: 08           ex   af,af'
130a: 77           ld   (hl),a
130b: 18 05        jr   $1312
130d: 3e 0c        ld   a,$0C
130f: 32 2e c1     ld   ($C12E),a
1312: 78           ld   a,b
1313: e6 30        and  $30
1315: c8           ret  z
1316: 79           ld   a,c
1317: e6 30        and  $30
1319: c0           ret  nz
131a: 21 2b c1     ld   hl,$C12B
131d: 7e           ld   a,(hl)
131e: 23           inc  hl
131f: fe 2c        cp   $2C
1321: 28 2e        jr   z,$1351
1323: fe 2b        cp   $2B
1325: 7e           ld   a,(hl)
1326: 20 0f        jr   nz,$1337
1328: b7           or   a
1329: c8           ret  z
132a: cd 0c 15     call $150C
132d: 35           dec  (hl)
132e: 3a 31 c1     ld   a,($C131)
1331: 2b           dec  hl
1332: 77           ld   (hl),a
1333: 06 fc        ld   b,$FC
1335: 18 12        jr   $1349
1337: fe 02        cp   $02
1339: 28 16        jr   z,$1351
133b: 34           inc  (hl)
133c: 2b           dec  hl
133d: 7e           ld   a,(hl)
133e: 32 31 c1     ld   ($C131),a
1341: 08           ex   af,af'
1342: cd 01 15     call $1501
1345: 08           ex   af,af'
1346: 77           ld   (hl),a
1347: 06 04        ld   b,$04
1349: dd 7e 05     ld   a,(ix+$05)
134c: 80           add  a,b
134d: dd 77 05     ld   (ix+$05),a
1350: c9           ret
1351: af           xor  a
1352: 32 42 c1     ld   ($C142),a
1355: 32 30 c1     ld   ($C130),a
1358: 3a 2a c1     ld   a,($C12A)
135b: f5           push af
135c: c6 4a        add  a,$4A
135e: cd 5e 06     call $065E
1361: 3e 01        ld   a,$01
1363: cd e4 04     call $04E4
1366: f1           pop  af
1367: 4f           ld   c,a
1368: 87           add  a,a
1369: 81           add  a,c
136a: 4f           ld   c,a
136b: 06 00        ld   b,$00
136d: 21 fc c0     ld   hl,$C0FC
1370: 09           add  hl,bc
1371: 11 45 c1     ld   de,$C145
1374: 06 03        ld   b,$03
1376: 1a           ld   a,(de)
1377: fe 2b        cp   $2B
1379: 38 02        jr   c,$137D
137b: 3e 2d        ld   a,$2D
137d: 77           ld   (hl),a
137e: 13           inc  de
137f: 23           inc  hl
1380: 10 f4        djnz $1376
1382: cd 0c 0b     call $0B0C
1385: 21 3e c0     ld   hl,$C03E
1388: cb f6        set  6,(hl)
138a: 3e fe        ld   a,$FE
138c: cd 15 08     call $0815
138f: 3e 17        ld   a,$17
1391: c3 15 08     jp   $0815
1394: 21 30 c1     ld   hl,$C130
1397: 7e           ld   a,(hl)
1398: 34           inc  (hl)
1399: fe 30        cp   $30
139b: 30 16        jr   nc,$13B3
139d: 4f           ld   c,a
139e: e6 03        and  $03
13a0: c0           ret  nz
13a1: cb 51        bit  2,c
13a3: 3e b4        ld   a,$B4
13a5: 28 02        jr   z,$13A9
13a7: 3e 64        ld   a,$64
13a9: f5           push af
13aa: cd f4 14     call $14F4
13ad: f1           pop  af
13ae: 06 1a        ld   b,$1A
13b0: c3 91 07     jp   $0791
13b3: 3e 60        ld   a,$60
13b5: cd e4 04     call $04E4
13b8: 21 2a c1     ld   hl,$C12A
13bb: af           xor  a
13bc: 06 08        ld   b,$08
13be: 77           ld   (hl),a
13bf: 23           inc  hl
13c0: 10 fc        djnz $13BE
13c2: cd 0c 0b     call $0B0C
13c5: 21 3e c0     ld   hl,$C03E
13c8: 36 01        ld   (hl),$01
13ca: 23           inc  hl
13cb: 36 00        ld   (hl),$00
13cd: 21 1b c2     ld   hl,$C21B
13d0: 34           inc  (hl)
13d1: c9           ret
13d2: 07           rlca
13d3: 07           rlca
13d4: 07           rlca
13d5: c6 1a        add  a,$1A
13d7: dd 77 02     ld   (ix+$02),a
13da: dd 36 01 00  ld   (ix+$01),$00
13de: 3a 07 c2     ld   a,($C207)
13e1: 1f           rra
13e2: dd 77 05     ld   (ix+$05),a
13e5: dd cb 04 1e  rr   (ix+$04)
13e9: dd 36 00 3d  ld   (ix+$00),$3D
13ed: dd 36 03 0e  ld   (ix+$03),$0E
13f1: c3 02 04     jp   $0402
13f4: 21 27 c2     ld   hl,$C227
13f7: 11 fb c0     ld   de,$C0FB
13fa: 0e 0a        ld   c,$0A
13fc: e5           push hl
13fd: d5           push de
13fe: cd e3 14     call $14E3
1401: d1           pop  de
1402: e1           pop  hl
1403: 30 06        jr   nc,$140B
1405: 1b           dec  de
1406: 1b           dec  de
1407: 1b           dec  de
1408: 0d           dec  c
1409: 20 f1        jr   nz,$13FC
140b: 79           ld   a,c
140c: 32 2a c1     ld   ($C12A),a
140f: 3e 0a        ld   a,$0A
1411: 91           sub  c
1412: c8           ret  z
1413: 3d           dec  a
1414: 4f           ld   c,a
1415: 87           add  a,a
1416: 06 00        ld   b,$00
1418: 11 fb c0     ld   de,$C0FB
141b: f5           push af
141c: 28 07        jr   z,$1425
141e: 81           add  a,c
141f: 4f           ld   c,a
1420: 21 f8 c0     ld   hl,$C0F8
1423: ed b8        lddr
1425: 0e 03        ld   c,$03
1427: 21 27 c2     ld   hl,$C227
142a: ed b8        lddr
142c: 11 19 c1     ld   de,$C119
142f: f1           pop  af
1430: f5           push af
1431: 28 09        jr   z,$143C
1433: 4f           ld   c,a
1434: 0f           rrca
1435: 81           add  a,c
1436: 4f           ld   c,a
1437: 21 16 c1     ld   hl,$C116
143a: ed b8        lddr
143c: 3e 2d        ld   a,$2D
143e: 12           ld   (de),a
143f: 1b           dec  de
1440: 12           ld   (de),a
1441: 1b           dec  de
1442: eb           ex   de,hl
1443: 36 0a        ld   (hl),$0A
1445: 11 23 c1     ld   de,$C123
1448: f1           pop  af
1449: 0f           rrca
144a: 28 06        jr   z,$1452
144c: 4f           ld   c,a
144d: 21 22 c1     ld   hl,$C122
1450: ed b8        lddr
1452: f5           push af
1453: 3a 2c c2     ld   a,($C22C)
1456: fe 20        cp   $20
1458: 38 02        jr   c,$145C
145a: d6 08        sub  $08
145c: 12           ld   (de),a
145d: f1           pop  af
145e: 37           scf
145f: c9           ret
1460: 3a 0a c8     ld   a,($C80A)
1463: 21 f0 11     ld   hl,$11F0
1466: e6 10        and  $10
1468: 28 03        jr   z,$146D
146a: 21 f4 11     ld   hl,$11F4
146d: 22 23 c2     ld   ($C223),hl
1470: 22 35 c2     ld   ($C235),hl
1473: cd de 14     call $14DE
1476: 21 27 c2     ld   hl,$C227
1479: 11 54 c1     ld   de,$C154
147c: 0e 00        ld   c,$00
147e: cd 7f 11     call $117F
1481: cd cb 11     call $11CB
1484: cd 19 05     call $0519
1487: cd de 14     call $14DE
148a: 21 27 c2     ld   hl,$C227
148d: 11 60 c1     ld   de,$C160
1490: 0e 00        ld   c,$00
1492: cd 7f 11     call $117F
1495: cd cb 11     call $11CB
1498: cd 19 05     call $0519
149b: 21 2a c1     ld   hl,$C12A
149e: 06 08        ld   b,$08
14a0: cd ee 14     call $14EE
14a3: 21 00 00     ld   hl,$0000
14a6: 22 a5 c7     ld   ($C7A5),hl
14a9: 3e 01        ld   a,$01
14ab: cd 5e 06     call $065E
14ae: 3e 03        ld   a,$03
14b0: cd 5e 06     call $065E
14b3: 3e 05        ld   a,$05
14b5: cd 5e 06     call $065E
14b8: 3e 09        ld   a,$09
14ba: cd 5e 06     call $065E
14bd: 3a 1d c2     ld   a,($C21D)
14c0: 07           rlca
14c1: 30 0a        jr   nc,$14CD
14c3: 3e 04        ld   a,$04
14c5: cd 5e 06     call $065E
14c8: 3e 06        ld   a,$06
14ca: cd 5e 06     call $065E
14cd: 3e 01        ld   a,$01
14cf: c3 e4 04     jp   $04E4
14d2: 06 03        ld   b,$03
14d4: 3e 99        ld   a,$99
14d6: 21 25 c2     ld   hl,$C225
14d9: 77           ld   (hl),a
14da: 23           inc  hl
14db: 10 fc        djnz $14D9
14dd: c9           ret
14de: 06 05        ld   b,$05
14e0: af           xor  a
14e1: 18 f3        jr   $14D6
14e3: 06 03        ld   b,$03
14e5: b7           or   a
14e6: 1a           ld   a,(de)
14e7: be           cp   (hl)
14e8: c0           ret  nz
14e9: 1b           dec  de
14ea: 2b           dec  hl
14eb: 10 f9        djnz $14E6
14ed: c9           ret
14ee: 36 00        ld   (hl),$00
14f0: 23           inc  hl
14f1: 10 fb        djnz $14EE
14f3: c9           ret
14f4: 21 99 f8     ld   hl,$F899
14f7: 3a 2a c1     ld   a,($C12A)
14fa: 87           add  a,a
14fb: 5f           ld   e,a
14fc: 16 00        ld   d,$00
14fe: ed 52        sbc  hl,de
1500: c9           ret
1501: 3a 2c c1     ld   a,($C12C)
1504: 5f           ld   e,a
1505: 16 00        ld   d,$00
1507: 21 45 c1     ld   hl,$C145
150a: 19           add  hl,de
150b: c9           ret
150c: e5           push hl
150d: cd 01 15     call $1501
1510: 36 2d        ld   (hl),$2D
1512: e1           pop  hl
1513: c9           ret
1514: 2a 2f c1     ld   hl,($C12F)
1517: 2b           dec  hl
1518: 22 2f c1     ld   ($C12F),hl
151b: e5           push hl
151c: af           xor  a
151d: 4f           ld   c,a
151e: 11 39 00     ld   de,$0039
1521: 3c           inc  a
1522: ed 52        sbc  hl,de
1524: 30 fb        jr   nc,$1521
1526: 3f           ccf
1527: ed 5a        adc  hl,de
1529: e1           pop  hl
152a: c0           ret  nz
152b: 3d           dec  a
152c: 20 07        jr   nz,$1535
152e: eb           ex   de,hl
152f: 21 3e c0     ld   hl,$C03E
1532: cb ee        set  5,(hl)
1534: eb           ex   de,hl
1535: d6 0a        sub  $0A
1537: 0c           inc  c
1538: 30 fb        jr   nc,$1535
153a: c6 22        add  a,$22
153c: 0d           dec  c
153d: 87           add  a,a
153e: 21 48 c1     ld   hl,$C148
1541: 77           ld   (hl),a
1542: 23           inc  hl
1543: 3c           inc  a
1544: 77           ld   (hl),a
1545: 23           inc  hl
1546: 79           ld   a,c
1547: 87           add  a,a
1548: c6 30        add  a,$30
154a: 77           ld   (hl),a
154b: 23           inc  hl
154c: 3c           inc  a
154d: 77           ld   (hl),a
154e: c9           ret
154f: 0a           ld   a,(bc)
1550: 2d           dec  l
1551: 2d           dec  l
1552: 30 31        jr   nc,$1585
1554: 3c           inc  a
1555: 3d           dec  a
1556: b7           or   a
1557: 20 48        jr   nz,$15A1
1559: 34           inc  (hl)
155a: 21 1f c2     ld   hl,$C21F
155d: cb 8e        res  1,(hl)
155f: 21 41 c1     ld   hl,$C141
1562: 34           inc  (hl)
1563: 3a 1b c2     ld   a,($C21B)
1566: 07           rlca
1567: 30 16        jr   nc,$157F
1569: 7e           ld   a,(hl)
156a: e6 03        and  $03
156c: 5f           ld   e,a
156d: 21 1f c2     ld   hl,$C21F
1570: cb c6        set  0,(hl)
1572: 23           inc  hl
1573: 36 ff        ld   (hl),$FF
1575: 16 00        ld   d,$00
1577: 21 dc 17     ld   hl,$17DC
157a: 19           add  hl,de
157b: 7e           ld   a,(hl)
157c: 32 2c c2     ld   ($C22C),a
157f: cd 0b 16     call $160B
1582: 3e 08        ld   a,$08
1584: 32 44 c2     ld   ($C244),a
1587: 21 d7 17     ld   hl,$17D7
158a: 22 3d c1     ld   ($C13D),hl
158d: 22 3f c1     ld   ($C13F),hl
1590: 21 1b c2     ld   hl,$C21B
1593: cb ce        set  1,(hl)
1595: cd 18 07     call $0718
1598: cd 43 06     call $0643
159b: cd a6 1d     call $1DA6
159e: c3 b2 15     jp   $15B2
15a1: fe 01        cp   $01
15a3: c2 4e 17     jp   nz,$174E
15a6: 2a 3f c0     ld   hl,($C03F)
15a9: cd 1b 16     call $161B
15ac: cd a1 16     call $16A1
15af: cd 10 17     call $1710
15b2: 2a 32 c1     ld   hl,($C132)
15b5: 11 08 00     ld   de,$0008
15b8: 19           add  hl,de
15b9: 22 32 c1     ld   ($C132),hl
15bc: cb 0c        rrc  h
15be: d8           ret  c
15bf: 7d           ld   a,l
15c0: b7           or   a
15c1: c0           ret  nz
15c2: 3e 02        ld   a,$02
15c4: 32 3e c0     ld   ($C03E),a
15c7: c9           ret
15c8: 21 3e c0     ld   hl,$C03E
15cb: 7e           ld   a,(hl)
15cc: fe 03        cp   $03
15ce: da 56 15     jp   c,$1556
15d1: 3a 1f c2     ld   a,($C21F)
15d4: e6 02        and  $02
15d6: c0           ret  nz
15d7: 7e           ld   a,(hl)
15d8: fe 03        cp   $03
15da: c2 96 16     jp   nz,$1696
15dd: 34           inc  (hl)
15de: af           xor  a
15df: 32 44 c2     ld   ($C244),a
15e2: 3a 33 c1     ld   a,($C133)
15e5: 0f           rrca
15e6: 3a 32 c1     ld   a,($C132)
15e9: 38 03        jr   c,$15EE
15eb: b7           or   a
15ec: 28 09        jr   z,$15F7
15ee: e6 07        and  $07
15f0: c0           ret  nz
15f1: 2a 3f c0     ld   hl,($C03F)
15f4: c3 1b 16     jp   $161B
15f7: 21 2c c2     ld   hl,$C22C
15fa: 34           inc  (hl)
15fb: 28 0c        jr   z,$1609
15fd: 7e           ld   a,(hl)
15fe: e6 1f        and  $1F
1600: 20 09        jr   nz,$160B
1602: 7e           ld   a,(hl)
1603: c6 08        add  a,$08
1605: 77           ld   (hl),a
1606: c3 0b 16     jp   $160B
1609: 36 e8        ld   (hl),$E8
160b: 3a 2c c2     ld   a,($C22C)
160e: e6 1f        and  $1F
1610: 67           ld   h,a
1611: 2e 00        ld   l,$00
1613: cb 3c        srl  h
1615: cb 1d        rr   l
1617: 11 6c 4d     ld   de,$4D6C
161a: 19           add  hl,de
161b: 46           ld   b,(hl)
161c: 23           inc  hl
161d: 4e           ld   c,(hl)
161e: 23           inc  hl
161f: 22 3f c0     ld   ($C03F),hl
1622: 3a 33 c1     ld   a,($C133)
1625: 0f           rrca
1626: 3a 32 c1     ld   a,($C132)
1629: 1f           rra
162a: 0f           rrca
162b: 0f           rrca
162c: e6 3f        and  $3F
162e: 5f           ld   e,a
162f: 16 00        ld   d,$00
1631: 21 00 d0     ld   hl,$D000
1634: 19           add  hl,de
1635: 22 35 c1     ld   ($C135),hl
1638: 68           ld   l,b
1639: 58           ld   e,b
163a: 62           ld   h,d
163b: 29           add  hl,hl
163c: 29           add  hl,hl
163d: 29           add  hl,hl
163e: 29           add  hl,hl
163f: 29           add  hl,hl
1640: ed 52        sbc  hl,de
1642: 11 4e 68     ld   de,$684E
1645: 19           add  hl,de
1646: 11 1e c0     ld   de,$C01E
1649: 7e           ld   a,(hl)
164a: 23           inc  hl
164b: 06 1e        ld   b,$1E
164d: 12           ld   (de),a
164e: 13           inc  de
164f: 10 fc        djnz $164D
1651: e5           push hl
1652: fd e1        pop  iy
1654: 06 00        ld   b,$00
1656: 09           add  hl,bc
1657: 06 1e        ld   b,$1E
1659: 11 00 c0     ld   de,$C000
165c: 7e           ld   a,(hl)
165d: 12           ld   (de),a
165e: 23           inc  hl
165f: 13           inc  de
1660: 0c           inc  c
1661: 79           ld   a,c
1662: fe 1e        cp   $1E
1664: 20 03        jr   nz,$1669
1666: fd e5        push iy
1668: e1           pop  hl
1669: 10 f1        djnz $165C
166b: 3a 33 c1     ld   a,($C133)
166e: 0f           rrca
166f: d8           ret  c
1670: 3a 32 c1     ld   a,($C132)
1673: fe d8        cp   $D8
1675: c0           ret  nz
1676: 3a 2c c2     ld   a,($C22C)
1679: e6 1f        and  $1F
167b: 07           rlca
167c: 4f           ld   c,a
167d: 06 00        ld   b,$00
167f: 21 6c 5d     ld   hl,$5D6C
1682: 09           add  hl,bc
1683: 5e           ld   e,(hl)
1684: 23           inc  hl
1685: 56           ld   d,(hl)
1686: ed 53 3d c1  ld   ($C13D),de
168a: 21 4e 87     ld   hl,$874E
168d: 09           add  hl,bc
168e: 5e           ld   e,(hl)
168f: 23           inc  hl
1690: 56           ld   d,(hl)
1691: ed 53 3f c1  ld   ($C13F),de
1695: c9           ret
1696: fe 04        cp   $04
1698: 20 5d        jr   nz,$16F7
169a: 34           inc  (hl)
169b: 3a 32 c1     ld   a,($C132)
169e: e6 07        and  $07
16a0: c0           ret  nz
16a1: 3a 33 c1     ld   a,($C133)
16a4: 0f           rrca
16a5: 3a 32 c1     ld   a,($C132)
16a8: 1f           rra
16a9: 0f           rrca
16aa: 0f           rrca
16ab: c6 25        add  a,$25
16ad: e6 3f        and  $3F
16af: 2a 3d c1     ld   hl,($C13D)
16b2: be           cp   (hl)
16b3: c0           ret  nz
16b4: f5           push af
16b5: 23           inc  hl
16b6: 46           ld   b,(hl)
16b7: 23           inc  hl
16b8: 78           ld   a,b
16b9: 3c           inc  a
16ba: 28 29        jr   z,$16E5
16bc: 7e           ld   a,(hl)
16bd: 23           inc  hl
16be: 4e           ld   c,(hl)
16bf: 23           inc  hl
16c0: 22 3d c1     ld   ($C13D),hl
16c3: 21 44 c2     ld   hl,$C244
16c6: cb 5e        bit  3,(hl)
16c8: 20 07        jr   nz,$16D1
16ca: cd a9 04     call $04A9
16cd: f1           pop  af
16ce: c3 af 16     jp   $16AF
16d1: fe 1c        cp   $1C
16d3: 20 07        jr   nz,$16DC
16d5: cd a9 04     call $04A9
16d8: f1           pop  af
16d9: c3 af 16     jp   $16AF
16dc: fe 18        cp   $18
16de: cc a9 04     call z,$04A9
16e1: f1           pop  af
16e2: c3 af 16     jp   $16AF
16e5: f1           pop  af
16e6: 22 3d c1     ld   ($C13D),hl
16e9: 3a 44 c2     ld   a,($C244)
16ec: e6 08        and  $08
16ee: c0           ret  nz
16ef: 21 1f c2     ld   hl,$C21F
16f2: cb 86        res  0,(hl)
16f4: cb ce        set  1,(hl)
16f6: c9           ret
16f7: 36 03        ld   (hl),$03
16f9: 3e 01        ld   a,$01
16fb: 32 44 c2     ld   ($C244),a
16fe: 3a 32 c1     ld   a,($C132)
1701: e6 07        and  $07
1703: cc 10 17     call z,$1710
1706: 2a 32 c1     ld   hl,($C132)
1709: 23           inc  hl
170a: 22 32 c1     ld   ($C132),hl
170d: c3 b8 32     jp   $32B8
1710: 3a 33 c1     ld   a,($C133)
1713: 0f           rrca
1714: 3a 32 c1     ld   a,($C132)
1717: 1f           rra
1718: 0f           rrca
1719: 0f           rrca
171a: c6 25        add  a,$25
171c: e6 3f        and  $3F
171e: 2a 3f c1     ld   hl,($C13F)
1721: be           cp   (hl)
1722: c0           ret  nz
1723: 23           inc  hl
1724: 5e           ld   e,(hl)
1725: 16 00        ld   d,$00
1727: 23           inc  hl
1728: eb           ex   de,hl
1729: 29           add  hl,hl
172a: 29           add  hl,hl
172b: 29           add  hl,hl
172c: 29           add  hl,hl
172d: 29           add  hl,hl
172e: 29           add  hl,hl
172f: 4f           ld   c,a
1730: 06 00        ld   b,$00
1732: 09           add  hl,bc
1733: 01 00 d0     ld   bc,$D000
1736: 09           add  hl,bc
1737: 22 37 c1     ld   ($C137),hl
173a: eb           ex   de,hl
173b: 5e           ld   e,(hl)
173c: 23           inc  hl
173d: 56           ld   d,(hl)
173e: 23           inc  hl
173f: 22 3f c1     ld   ($C13F),hl
1742: eb           ex   de,hl
1743: 11 39 c1     ld   de,$C139
1746: ed a0        ldi
1748: ed a0        ldi
174a: 22 3b c1     ld   ($C13B),hl
174d: c9           ret
174e: cd 2b 00     call $002B
1751: 3a 48 c2     ld   a,($C248)
1754: b7           or   a
1755: 20 16        jr   nz,$176D
1757: 32 44 c2     ld   ($C244),a
175a: 3c           inc  a
175b: 32 48 c2     ld   ($C248),a
175e: 21 d2 f3     ld   hl,$F3D2
1761: 22 46 c2     ld   ($C246),hl
1764: af           xor  a
1765: 32 49 c2     ld   ($C249),a
1768: 3e 01        ld   a,$01
176a: c3 e4 04     jp   $04E4
176d: 21 48 c2     ld   hl,$C248
1770: 7e           ld   a,(hl)
1771: 3d           dec  a
1772: fe 46        cp   $46
1774: 28 3b        jr   z,$17B1
1776: 34           inc  (hl)
1777: e6 03        and  $03
1779: 21 49 c2     ld   hl,$C249
177c: cb 47        bit  0,a
177e: 20 01        jr   nz,$1781
1780: 34           inc  (hl)
1781: 5f           ld   e,a
1782: 16 00        ld   d,$00
1784: 7e           ld   a,(hl)
1785: 47           ld   b,a
1786: 21 d8 17     ld   hl,$17D8
1789: 19           add  hl,de
178a: 5e           ld   e,(hl)
178b: cb 7b        bit  7,e
178d: 28 01        jr   z,$1790
178f: 15           dec  d
1790: 2a 46 c2     ld   hl,($C246)
1793: 0e 2d        ld   c,$2D
1795: 7c           ld   a,h
1796: fe f0        cp   $F0
1798: 38 0b        jr   c,$17A5
179a: fe f8        cp   $F8
179c: 30 07        jr   nc,$17A5
179e: 71           ld   (hl),c
179f: cb dc        set  3,h
17a1: 36 60        ld   (hl),$60
17a3: cb 9c        res  3,h
17a5: 05           dec  b
17a6: 19           add  hl,de
17a7: 28 02        jr   z,$17AB
17a9: 18 ea        jr   $1795
17ab: 22 46 c2     ld   ($C246),hl
17ae: c3 4e 17     jp   $174E
17b1: 3e 03        ld   a,$03
17b3: 32 3e c0     ld   ($C03E),a
17b6: 21 1f c2     ld   hl,$C21F
17b9: cb 46        bit  0,(hl)
17bb: 20 02        jr   nz,$17BF
17bd: cb ce        set  1,(hl)
17bf: 3e 02        ld   a,$02
17c1: cd a6 04     call $04A6
17c4: cd 54 07     call $0754
17c7: 3e 01        ld   a,$01
17c9: cd e4 04     call $04E4
17cc: 21 1b c2     ld   hl,$C21B
17cf: cb de        set  3,(hl)
17d1: cb 7e        bit  7,(hl)
17d3: c0           ret  nz
17d4: 36 04        ld   (hl),$04
17d6: c9           ret
17d7: ff           rst  $38
17d8: c0           ret  nz
17d9: ff           rst  $38
17da: 40           ld   b,b
17db: 01 02 05     ld   bc,$0502
17de: 09           add  hl,bc
17df: 0c           inc  c
17e0: 3a d6 c0     ld   a,($C0D6)
17e3: 0f           rrca
17e4: 38 23        jr   c,$1809
17e6: dd 21 ad c2  ld   ix,$C2AD
17ea: 0e 09        ld   c,$09
17ec: fd 21 6d c4  ld   iy,$C46D
17f0: 06 0e        ld   b,$0E
17f2: 11 20 00     ld   de,$0020
17f5: dd 7e 06     ld   a,(ix+$06)
17f8: e6 c0        and  $C0
17fa: fe 80        cp   $80
17fc: cc 1d 19     call z,$191D
17ff: 0d           dec  c
1800: c8           ret  z
1801: 11 10 00     ld   de,$0010
1804: dd 19        add  ix,de
1806: c3 ec 17     jp   $17EC
1809: 3a 43 c3     ld   a,($C343)
180c: e6 c0        and  $C0
180e: fe 80        cp   $80
1810: 20 3d        jr   nz,$184F
1812: dd 21 3d c3  ld   ix,$C33D
1816: cd 1d 18     call $181D
1819: dd 21 4d c3  ld   ix,$C34D
181d: fd 21 6d c4  ld   iy,$C46D
1821: 06 0e        ld   b,$0E
1823: 11 20 00     ld   de,$0020
1826: cd 1d 19     call $191D
1829: dd cb 06 b6  res  6,(ix+$06)
182d: 78           ld   a,b
182e: b7           or   a
182f: 28 06        jr   z,$1837
1831: cd 45 19     call $1945
1834: c3 29 18     jp   $1829
1837: 06 10        ld   b,$10
1839: 11 10 00     ld   de,$0010
183c: 78           ld   a,b
183d: b7           or   a
183e: 28 0a        jr   z,$184A
1840: cd 45 19     call $1945
1843: dd cb 06 b6  res  6,(ix+$06)
1847: c3 3c 18     jp   $183C
184a: dd cb 06 f6  set  6,(ix+$06)
184e: c9           ret
184f: 3a 53 c2     ld   a,($C253)
1852: 4f           ld   c,a
1853: e6 c0        and  $C0
1855: fe 80        cp   $80
1857: c0           ret  nz
1858: dd 21 4d c2  ld   ix,$C24D
185c: 3a 4f c2     ld   a,($C24F)
185f: c6 05        add  a,$05
1861: 5f           ld   e,a
1862: d6 03        sub  $03
1864: 57           ld   d,a
1865: 79           ld   a,c
1866: cb 6f        bit  5,a
1868: 20 26        jr   nz,$1890
186a: 3a 52 c2     ld   a,($C252)
186d: d6 05        sub  $05
186f: 47           ld   b,a
1870: c6 02        add  a,$02
1872: 4f           ld   c,a
1873: d9           exx
1874: fd 21 2d c6  ld   iy,$C62D
1878: 06 10        ld   b,$10
187a: 11 10 00     ld   de,$0010
187d: cd 45 19     call $1945
1880: d9           exx
1881: 3a 53 c2     ld   a,($C253)
1884: 4f           ld   c,a
1885: e6 9f        and  $9F
1887: 47           ld   b,a
1888: 79           ld   a,c
1889: e6 40        and  $40
188b: 0f           rrca
188c: b0           or   b
188d: 32 53 c2     ld   ($C253),a
1890: e6 10        and  $10
1892: 20 24        jr   nz,$18B8
1894: 3a 52 c2     ld   a,($C252)
1897: c6 03        add  a,$03
1899: 47           ld   b,a
189a: c6 02        add  a,$02
189c: 4f           ld   c,a
189d: d9           exx
189e: fd 21 2d c6  ld   iy,$C62D
18a2: 06 10        ld   b,$10
18a4: 11 10 00     ld   de,$0010
18a7: cd 45 19     call $1945
18aa: 3a 53 c2     ld   a,($C253)
18ad: cb 77        bit  6,a
18af: 28 07        jr   z,$18B8
18b1: cb b7        res  6,a
18b3: cb e7        set  4,a
18b5: 32 53 c2     ld   ($C253),a
18b8: fd 21 6d c2  ld   iy,$C26D
18bc: 11 10 00     ld   de,$0010
18bf: 06 01        ld   b,$01
18c1: cd 1d 19     call $191D
18c4: 3a 83 c2     ld   a,($C283)
18c7: e6 e0        and  $E0
18c9: fe 80        cp   $80
18cb: 20 09        jr   nz,$18D6
18cd: fd 21 7d c2  ld   iy,$C27D
18d1: 06 01        ld   b,$01
18d3: cd 45 19     call $1945
18d6: 3a 93 c2     ld   a,($C293)
18d9: e6 e0        and  $E0
18db: fe 80        cp   $80
18dd: 20 09        jr   nz,$18E8
18df: fd 21 8d c2  ld   iy,$C28D
18e3: 06 01        ld   b,$01
18e5: cd 45 19     call $1945
18e8: fd 21 2d c6  ld   iy,$C62D
18ec: dd cb 06 b6  res  6,(ix+$06)
18f0: 06 10        ld   b,$10
18f2: cd 45 19     call $1945
18f5: 3a 83 c2     ld   a,($C283)
18f8: e6 e0        and  $E0
18fa: fe a0        cp   $A0
18fc: 20 0d        jr   nz,$190B
18fe: dd 21 7d c2  ld   ix,$C27D
1902: fd 21 2d c6  ld   iy,$C62D
1906: 06 10        ld   b,$10
1908: cd 1d 19     call $191D
190b: 3a 93 c2     ld   a,($C293)
190e: e6 e0        and  $E0
1910: fe a0        cp   $A0
1912: c0           ret  nz
1913: dd 21 8d c2  ld   ix,$C28D
1917: fd 21 2d c6  ld   iy,$C62D
191b: 06 10        ld   b,$10
191d: d9           exx
191e: dd 7e 02     ld   a,(ix+$02)
1921: 4f           ld   c,a
1922: dd 86 0b     add  a,(ix+$0b)
1925: 30 01        jr   nc,$1928
1927: 9f           sbc  a,a
1928: 5f           ld   e,a
1929: 79           ld   a,c
192a: dd 96 0c     sub  (ix+$0c)
192d: 30 01        jr   nc,$1930
192f: af           xor  a
1930: 57           ld   d,a
1931: dd 7e 05     ld   a,(ix+$05)
1934: 47           ld   b,a
1935: dd 86 0d     add  a,(ix+$0d)
1938: 30 01        jr   nc,$193B
193a: 9f           sbc  a,a
193b: 4f           ld   c,a
193c: 78           ld   a,b
193d: dd 96 0e     sub  (ix+$0e)
1940: 30 01        jr   nc,$1943
1942: af           xor  a
1943: 47           ld   b,a
1944: d9           exx
1945: d9           exx
1946: fd 7e 06     ld   a,(iy+$06)
1949: e6 c0        and  $C0
194b: fe 80        cp   $80
194d: 20 38        jr   nz,$1987
194f: fd 7e 02     ld   a,(iy+$02)
1952: 6f           ld   l,a
1953: fd 86 0b     add  a,(iy+$0b)
1956: 30 01        jr   nc,$1959
1958: 9f           sbc  a,a
1959: ba           cp   d
195a: 38 2b        jr   c,$1987
195c: 7d           ld   a,l
195d: fd 96 0c     sub  (iy+$0c)
1960: 30 01        jr   nc,$1963
1962: af           xor  a
1963: bb           cp   e
1964: 30 21        jr   nc,$1987
1966: fd 7e 05     ld   a,(iy+$05)
1969: 6f           ld   l,a
196a: fd 86 0d     add  a,(iy+$0d)
196d: 30 01        jr   nc,$1970
196f: 9f           sbc  a,a
1970: b8           cp   b
1971: 38 14        jr   c,$1987
1973: 7d           ld   a,l
1974: fd 96 0e     sub  (iy+$0e)
1977: 30 01        jr   nc,$197A
1979: af           xor  a
197a: b9           cp   c
197b: 30 0a        jr   nc,$1987
197d: dd cb 06 f6  set  6,(ix+$06)
1981: fd cb 06 f6  set  6,(iy+$06)
1985: d9           exx
1986: c9           ret
1987: d9           exx
1988: fd 19        add  iy,de
198a: 10 b9        djnz $1945
198c: c9           ret
198d: 34           inc  (hl)
198e: 21 2a c2     ld   hl,$C22A
1991: 35           dec  (hl)
1992: cd f5 04     call $04F5
1995: 11 4d c2     ld   de,$C24D
1998: 21 6f 1e     ld   hl,$1E6F
199b: 01 20 00     ld   bc,$0020
199e: ed b0        ldir
19a0: 3a 09 c8     ld   a,($C809)
19a3: 07           rlca
19a4: 30 06        jr   nc,$19AC
19a6: 21 55 35     ld   hl,$3555
19a9: 22 55 c2     ld   ($C255),hl
19ac: dd 21 ad c2  ld   ix,$C2AD
19b0: 11 10 00     ld   de,$0010
19b3: 21 b5 36     ld   hl,$36B5
19b6: 06 09        ld   b,$09
19b8: dd 36 03 00  ld   (ix+$03),$00
19bc: dd 75 08     ld   (ix+$08),l
19bf: dd 74 09     ld   (ix+$09),h
19c2: dd 36 0b 03  ld   (ix+$0b),$03
19c6: dd 36 0c 06  ld   (ix+$0c),$06
19ca: dd 36 0d 04  ld   (ix+$0d),$04
19ce: dd 36 0e 05  ld   (ix+$0e),$05
19d2: dd 19        add  ix,de
19d4: 10 e2        djnz $19B8
19d6: 06 0f        ld   b,$0F
19d8: 3a 1f c2     ld   a,($C21F)
19db: 0f           rrca
19dc: 38 17        jr   c,$19F5
19de: 21 40 c0     ld   hl,$C040
19e1: cb d6        set  2,(hl)
19e3: 21 d7 1e     ld   hl,$1ED7
19e6: 22 5d c2     ld   ($C25D),hl
19e9: 3e 40        ld   a,$40
19eb: 32 62 c2     ld   ($C262),a
19ee: dd 21 4d c2  ld   ix,$C24D
19f2: c3 06 1c     jp   $1C06
19f5: 3e 02        ld   a,$02
19f7: 32 21 c2     ld   ($C221),a
19fa: 3e 01        ld   a,$01
19fc: cd 15 08     call $0815
19ff: 3e 17        ld   a,$17
1a01: c3 a6 04     jp   $04A6
1a04: 3a 20 c2     ld   a,($C220)
1a07: 3c           inc  a
1a08: 28 14        jr   z,$1A1E
1a0a: fe 04        cp   $04
1a0c: 38 04        jr   c,$1A12
1a0e: 01 1e 1a     ld   bc,$1A1E
1a11: c5           push bc
1a12: 3d           dec  a
1a13: 4f           ld   c,a
1a14: 07           rlca
1a15: 81           add  a,c
1a16: 4f           ld   c,a
1a17: 06 00        ld   b,$00
1a19: 21 63 1e     ld   hl,$1E63
1a1c: 09           add  hl,bc
1a1d: e9           jp   (hl)
1a1e: 21 40 c0     ld   hl,$C040
1a21: cb 46        bit  0,(hl)
1a23: ca 8d 19     jp   z,$198D
1a26: cd 1a 25     call $251A
1a29: cd 8f 21     call $218F
1a2c: cd 54 24     call $2454
1a2f: dd 21 4d c2  ld   ix,$C24D
1a33: dd cb 06 5e  bit  3,(ix+$06)
1a37: c0           ret  nz
1a38: 3a 1f c2     ld   a,($C21F)
1a3b: 0f           rrca
1a3c: 38 0e        jr   c,$1A4C
1a3e: dd cb 06 be  res  7,(ix+$06)
1a42: 21 62 c2     ld   hl,$C262
1a45: 7e           ld   a,(hl)
1a46: fe 40        cp   $40
1a48: d2 06 1c     jp   nc,$1C06
1a4b: 34           inc  (hl)
1a4c: 21 53 c2     ld   hl,$C253
1a4f: 7e           ld   a,(hl)
1a50: cb 77        bit  6,a
1a52: 28 54        jr   z,$1AA8
1a54: 36 08        ld   (hl),$08
1a56: af           xor  a
1a57: 32 6a c2     ld   ($C26A),a
1a5a: 3e 0e        ld   a,$0E
1a5c: 32 50 c2     ld   ($C250),a
1a5f: 3e f3        ld   a,$F3
1a61: cd 7a 04     call $047A
1a64: 11 08 0e     ld   de,$0E08
1a67: dd 21 7d c2  ld   ix,$C27D
1a6b: dd cb 06 6e  bit  5,(ix+$06)
1a6f: 20 06        jr   nz,$1A77
1a71: dd cb 06 76  bit  6,(ix+$06)
1a75: 28 0d        jr   z,$1A84
1a77: dd 72 03     ld   (ix+$03),d
1a7a: dd 73 06     ld   (ix+$06),e
1a7d: d5           push de
1a7e: 3e 03        ld   a,$03
1a80: cd cf 04     call $04CF
1a83: d1           pop  de
1a84: dd cb 16 6e  bit  5,(ix+$16)
1a88: 20 06        jr   nz,$1A90
1a8a: dd cb 06 76  bit  6,(ix+$06)
1a8e: 28 0b        jr   z,$1A9B
1a90: dd 72 13     ld   (ix+$13),d
1a93: dd 73 16     ld   (ix+$16),e
1a96: 3e 04        ld   a,$04
1a98: cd cf 04     call $04CF
1a9b: 3e fe        ld   a,$FE
1a9d: cd 15 08     call $0815
1aa0: 3e 11        ld   a,$11
1aa2: cd 15 08     call $0815
1aa5: c3 36 23     jp   $2336
1aa8: 3a 6a c2     ld   a,($C26A)
1aab: 0f           rrca
1aac: 4f           ld   c,a
1aad: 0f           rrca
1aae: 81           add  a,c
1aaf: 16 00        ld   d,$00
1ab1: 5f           ld   e,a
1ab2: 21 8f 1e     ld   hl,$1E8F
1ab5: 19           add  hl,de
1ab6: 22 5d c2     ld   ($C25D),hl
1ab9: cd 37 05     call $0537
1abc: e6 3f        and  $3F
1abe: 4f           ld   c,a
1abf: 3e 18        ld   a,$18
1ac1: 21 63 c2     ld   hl,$C263
1ac4: cb 61        bit  4,c
1ac6: 28 09        jr   z,$1AD1
1ac8: 34           inc  (hl)
1ac9: be           cp   (hl)
1aca: 30 06        jr   nc,$1AD2
1acc: dd cb 1f c6  set  0,(ix+$1f)
1ad0: af           xor  a
1ad1: 77           ld   (hl),a
1ad2: cb 69        bit  5,c
1ad4: 28 13        jr   z,$1AE9
1ad6: 21 6c c2     ld   hl,$C26C
1ad9: cb 4e        bit  1,(hl)
1adb: 20 0c        jr   nz,$1AE9
1add: 3a 21 c2     ld   a,($C221)
1ae0: b7           or   a
1ae1: 28 06        jr   z,$1AE9
1ae3: cb ce        set  1,(hl)
1ae5: af           xor  a
1ae6: 32 47 c3     ld   ($C347),a
1ae9: 21 4e c2     ld   hl,$C24E
1aec: 7e           ld   a,(hl)
1aed: 17           rla
1aee: 23           inc  hl
1aef: 7e           ld   a,(hl)
1af0: 17           rla
1af1: 23           inc  hl
1af2: 23           inc  hl
1af3: fe f8        cp   $F8
1af5: 38 04        jr   c,$1AFB
1af7: cb 81        res  0,c
1af9: 18 06        jr   $1B01
1afb: fe 11        cp   $11
1afd: 30 02        jr   nc,$1B01
1aff: cb 91        res  2,c
1b01: 7e           ld   a,(hl)
1b02: 17           rla
1b03: 23           inc  hl
1b04: 7e           ld   a,(hl)
1b05: 17           rla
1b06: 06 e0        ld   b,$E0
1b08: 21 93 c2     ld   hl,$C293
1b0b: cb 6e        bit  5,(hl)
1b0d: 28 02        jr   z,$1B11
1b0f: 06 d0        ld   b,$D0
1b11: b8           cp   b
1b12: 38 04        jr   c,$1B18
1b14: cb 89        res  1,c
1b16: 18 10        jr   $1B28
1b18: 06 11        ld   b,$11
1b1a: 21 83 c2     ld   hl,$C283
1b1d: cb 6e        bit  5,(hl)
1b1f: 28 02        jr   z,$1B23
1b21: 06 21        ld   b,$21
1b23: b8           cp   b
1b24: 30 02        jr   nc,$1B28
1b26: cb 99        res  3,c
1b28: 79           ld   a,c
1b29: e6 0f        and  $0F
1b2b: 28 0e        jr   z,$1B3B
1b2d: 21 eb 1e     ld   hl,$1EEB
1b30: 5f           ld   e,a
1b31: 16 00        ld   d,$00
1b33: 19           add  hl,de
1b34: 7e           ld   a,(hl)
1b35: 32 54 c2     ld   ($C254),a
1b38: cd b6 33     call $33B6
1b3b: dd e5        push ix
1b3d: cd 19 23     call $2319
1b40: dd e1        pop  ix
1b42: 06 03        ld   b,$03
1b44: 3a 40 c0     ld   a,($C040)
1b47: e6 0c        and  $0C
1b49: 28 0e        jr   z,$1B59
1b4b: 3a 60 c2     ld   a,($C260)
1b4e: 04           inc  b
1b4f: fe 90        cp   $90
1b51: 30 06        jr   nc,$1B59
1b53: 05           dec  b
1b54: fe 60        cp   $60
1b56: 30 01        jr   nc,$1B59
1b58: 05           dec  b
1b59: 21 5f c2     ld   hl,$C25F
1b5c: 7e           ld   a,(hl)
1b5d: 34           inc  (hl)
1b5e: b8           cp   b
1b5f: 38 02        jr   c,$1B63
1b61: af           xor  a
1b62: 77           ld   (hl),a
1b63: 87           add  a,a
1b64: 87           add  a,a
1b65: 5f           ld   e,a
1b66: 16 00        ld   d,$00
1b68: fd 2a 5d c2  ld   iy,($C25D)
1b6c: fd 19        add  iy,de
1b6e: dd 7e 05     ld   a,(ix+$05)
1b71: fe 74        cp   $74
1b73: 30 29        jr   nc,$1B9E
1b75: 3a d6 c0     ld   a,($C0D6)
1b78: 0f           rrca
1b79: 30 07        jr   nc,$1B82
1b7b: 3e f3        ld   a,$F3
1b7d: cd 7a 04     call $047A
1b80: 18 1c        jr   $1B9E
1b82: 01 00 08     ld   bc,$0800
1b85: 3a 40 c0     ld   a,($C040)
1b88: e6 02        and  $02
1b8a: c4 0c 1e     call nz,$1E0C
1b8d: 2a 4e c2     ld   hl,($C24E)
1b90: ed 42        sbc  hl,bc
1b92: eb           ex   de,hl
1b93: 2a 51 c2     ld   hl,($C251)
1b96: 09           add  hl,bc
1b97: 06 00        ld   b,$00
1b99: 0e 3c        ld   c,$3C
1b9b: 3e f3        ld   a,$F3
1b9d: cf           rst  $08
1b9e: dd 4e 01     ld   c,(ix+$01)
1ba1: dd 46 02     ld   b,(ix+$02)
1ba4: 2a f7 c1     ld   hl,($C1F7)
1ba7: 09           add  hl,bc
1ba8: 29           add  hl,hl
1ba9: 5c           ld   e,h
1baa: 16 00        ld   d,$00
1bac: cb 12        rl   d
1bae: dd 4e 04     ld   c,(ix+$04)
1bb1: dd 46 05     ld   b,(ix+$05)
1bb4: 2a ff c1     ld   hl,($C1FF)
1bb7: 09           add  hl,bc
1bb8: 29           add  hl,hl
1bb9: 7c           ld   a,h
1bba: 01 00 e0     ld   bc,$E000
1bbd: 61           ld   h,c
1bbe: dd 6e 0f     ld   l,(ix+$0f)
1bc1: 29           add  hl,hl
1bc2: 29           add  hl,hl
1bc3: 09           add  hl,bc
1bc4: 47           ld   b,a
1bc5: fd 4e 00     ld   c,(iy+$00)
1bc8: 71           ld   (hl),c
1bc9: 23           inc  hl
1bca: 73           ld   (hl),e
1bcb: 23           inc  hl
1bcc: dd 7e 03     ld   a,(ix+$03)
1bcf: b2           or   d
1bd0: 77           ld   (hl),a
1bd1: 23           inc  hl
1bd2: 70           ld   (hl),b
1bd3: 23           inc  hl
1bd4: fd 4e 01     ld   c,(iy+$01)
1bd7: 71           ld   (hl),c
1bd8: 23           inc  hl
1bd9: 73           ld   (hl),e
1bda: 23           inc  hl
1bdb: 77           ld   (hl),a
1bdc: 23           inc  hl
1bdd: 78           ld   a,b
1bde: c6 10        add  a,$10
1be0: 77           ld   (hl),a
1be1: 23           inc  hl
1be2: fd 4e 02     ld   c,(iy+$02)
1be5: 71           ld   (hl),c
1be6: 23           inc  hl
1be7: 7b           ld   a,e
1be8: d6 10        sub  $10
1bea: 5f           ld   e,a
1beb: 30 01        jr   nc,$1BEE
1bed: 15           dec  d
1bee: 73           ld   (hl),e
1bef: 23           inc  hl
1bf0: dd 7e 03     ld   a,(ix+$03)
1bf3: b2           or   d
1bf4: 77           ld   (hl),a
1bf5: 23           inc  hl
1bf6: 70           ld   (hl),b
1bf7: 23           inc  hl
1bf8: fd 4e 03     ld   c,(iy+$03)
1bfb: 71           ld   (hl),c
1bfc: 23           inc  hl
1bfd: 73           ld   (hl),e
1bfe: 23           inc  hl
1bff: 77           ld   (hl),a
1c00: 23           inc  hl
1c01: 78           ld   a,b
1c02: c6 10        add  a,$10
1c04: 77           ld   (hl),a
1c05: c9           ret
1c06: 21 40 c0     ld   hl,$C040
1c09: cb 4e        bit  1,(hl)
1c0b: 20 22        jr   nz,$1C2F
1c0d: cb ce        set  1,(hl)
1c0f: dd cb 06 be  res  7,(ix+$06)
1c13: dd 36 13 c0  ld   (ix+$13),$C0
1c17: cb 56        bit  2,(hl)
1c19: 21 95 34     ld   hl,$3495
1c1c: 22 55 c2     ld   ($C255),hl
1c1f: c0           ret  nz
1c20: 21 bf 1e     ld   hl,$1EBF
1c23: 22 5d c2     ld   ($C25D),hl
1c26: 21 00 00     ld   hl,$0000
1c29: 22 60 c2     ld   ($C260),hl
1c2c: c3 36 23     jp   $2336
1c2f: cb 56        bit  2,(hl)
1c31: c2 44 1d     jp   nz,$1D44
1c34: 11 50 3b     ld   de,$3B50
1c37: cb 5e        bit  3,(hl)
1c39: 20 2a        jr   nz,$1C65
1c3b: 3a 4f c2     ld   a,($C24F)
1c3e: e6 7f        and  $7F
1c40: 93           sub  e
1c41: 30 02        jr   nc,$1C45
1c43: ed 44        neg
1c45: fe 24        cp   $24
1c47: 30 35        jr   nc,$1C7E
1c49: 3a 52 c2     ld   a,($C252)
1c4c: e6 7f        and  $7F
1c4e: 92           sub  d
1c4f: 30 02        jr   nc,$1C53
1c51: ed 44        neg
1c53: fe 24        cp   $24
1c55: 30 27        jr   nc,$1C7E
1c57: cb de        set  3,(hl)
1c59: d9           exx
1c5a: 3e fe        ld   a,$FE
1c5c: cd 15 08     call $0815
1c5f: 3e 0f        ld   a,$0F
1c61: cd 15 08     call $0815
1c64: d9           exx
1c65: cb 66        bit  4,(hl)
1c67: 20 21        jr   nz,$1C8A
1c69: e5           push hl
1c6a: dd 6e 02     ld   l,(ix+$02)
1c6d: dd 66 05     ld   h,(ix+$05)
1c70: b7           or   a
1c71: ed 52        sbc  hl,de
1c73: e1           pop  hl
1c74: 20 08        jr   nz,$1C7E
1c76: cb e6        set  4,(hl)
1c78: dd 36 04 80  ld   (ix+$04),$80
1c7c: 18 0c        jr   $1C8A
1c7e: e5           push hl
1c7f: eb           ex   de,hl
1c80: cd 06 33     call $3306
1c83: 32 54 c2     ld   ($C254),a
1c86: cd b6 33     call $33B6
1c89: e1           pop  hl
1c8a: cb 7e        bit  7,(hl)
1c8c: c2 19 1d     jp   nz,$1D19
1c8f: cb 76        bit  6,(hl)
1c91: 20 4f        jr   nz,$1CE2
1c93: cb 6e        bit  5,(hl)
1c95: 20 35        jr   nz,$1CCC
1c97: cb 5e        bit  3,(hl)
1c99: ca 42 1b     jp   z,$1B42
1c9c: dd 34 13     inc  (ix+$13)
1c9f: 3a 60 c2     ld   a,($C260)
1ca2: fe c0        cp   $C0
1ca4: c2 88 1d     jp   nz,$1D88
1ca7: cb ee        set  5,(hl)
1ca9: fd 21 e7 1e  ld   iy,$1EE7
1cad: cd 9e 1b     call $1B9E
1cb0: 3e f3        ld   a,$F3
1cb2: cd 7a 04     call $047A
1cb5: 3e fe        ld   a,$FE
1cb7: cd 15 08     call $0815
1cba: 3e 12        ld   a,$12
1cbc: cd 15 08     call $0815
1cbf: 3e 17        ld   a,$17
1cc1: cd cf 04     call $04CF
1cc4: 3e 17        ld   a,$17
1cc6: cd a6 04     call $04A6
1cc9: cd 1b 1e     call $1E1B
1ccc: dd 34 14     inc  (ix+$14)
1ccf: 3a 61 c2     ld   a,($C261)
1cd2: d6 ff        sub  $FF
1cd4: c0           ret  nz
1cd5: 32 65 c2     ld   ($C265),a
1cd8: 3e fe        ld   a,$FE
1cda: cd 15 08     call $0815
1cdd: 21 40 c0     ld   hl,$C040
1ce0: cb f6        set  6,(hl)
1ce2: 21 22 c2     ld   hl,$C222
1ce5: 7e           ld   a,(hl)
1ce6: b7           or   a
1ce7: 28 22        jr   z,$1D0B
1ce9: 11 07 00     ld   de,$0007
1cec: dd 34 18     inc  (ix+$18)
1cef: 3a 65 c2     ld   a,($C265)
1cf2: e6 01        and  $01
1cf4: c2 93 03     jp   nz,$0393
1cf7: 32 65 c2     ld   ($C265),a
1cfa: 35           dec  (hl)
1cfb: 1e 18        ld   e,$18
1cfd: cd 93 03     call $0393
1d00: 3a d6 c0     ld   a,($C0D6)
1d03: e6 02        and  $02
1d05: c0           ret  nz
1d06: 3e 10        ld   a,$10
1d08: c3 15 08     jp   $0815
1d0b: dd 34 18     inc  (ix+$18)
1d0e: 3a 65 c2     ld   a,($C265)
1d11: fe 60        cp   $60
1d13: d8           ret  c
1d14: 21 40 c0     ld   hl,$C040
1d17: cb fe        set  7,(hl)
1d19: af           xor  a
1d1a: 32 53 c2     ld   ($C253),a
1d1d: 32 6a c2     ld   ($C26A),a
1d20: cb d6        set  2,(hl)
1d22: 3e fe        ld   a,$FE
1d24: cd 15 08     call $0815
1d27: 3e 0e        ld   a,$0E
1d29: cd 15 08     call $0815
1d2c: 21 1f c2     ld   hl,$C21F
1d2f: cb 8e        res  1,(hl)
1d31: 3e 41        ld   a,$41
1d33: cd 5e 06     call $065E
1d36: 3e 42        ld   a,$42
1d38: cd 5e 06     call $065E
1d3b: 3e 43        ld   a,$43
1d3d: cd 5e 06     call $065E
1d40: af           xor  a
1d41: 32 2f c2     ld   ($C22F),a
1d44: 21 b3 1e     ld   hl,$1EB3
1d47: dd 35 13     dec  (ix+$13)
1d4a: 20 3f        jr   nz,$1D8B
1d4c: dd cb 06 fe  set  7,(ix+$06)
1d50: 06 01        ld   b,$01
1d52: 3a 6c c2     ld   a,($C26C)
1d55: e6 c0        and  $C0
1d57: 28 02        jr   z,$1D5B
1d59: 06 02        ld   b,$02
1d5b: 78           ld   a,b
1d5c: cd 15 08     call $0815
1d5f: 21 1f c2     ld   hl,$C21F
1d62: cb 8e        res  1,(hl)
1d64: 34           inc  (hl)
1d65: 23           inc  hl
1d66: 23           inc  hl
1d67: 36 02        ld   (hl),$02
1d69: 21 40 c0     ld   hl,$C040
1d6c: 36 01        ld   (hl),$01
1d6e: 21 8f 1e     ld   hl,$1E8F
1d71: 22 5d c2     ld   ($C25D),hl
1d74: 21 15 35     ld   hl,$3515
1d77: 3a 09 c8     ld   a,($C809)
1d7a: 07           rlca
1d7b: 30 03        jr   nc,$1D80
1d7d: 21 55 35     ld   hl,$3555
1d80: 22 55 c2     ld   ($C255),hl
1d83: dd 36 15 00  ld   (ix+$15),$00
1d87: c9           ret
1d88: 21 bf 1e     ld   hl,$1EBF
1d8b: dd 7e 13     ld   a,(ix+$13)
1d8e: 4f           ld   c,a
1d8f: e6 3f        and  $3F
1d91: c2 42 1b     jp   nz,$1B42
1d94: 57           ld   d,a
1d95: 79           ld   a,c
1d96: e6 c0        and  $C0
1d98: 0f           rrca
1d99: 0f           rrca
1d9a: 0f           rrca
1d9b: 5f           ld   e,a
1d9c: 0f           rrca
1d9d: 83           add  a,e
1d9e: 5f           ld   e,a
1d9f: 19           add  hl,de
1da0: 22 5d c2     ld   ($C25D),hl
1da3: c3 42 1b     jp   $1B42
1da6: 3e ff        ld   a,$FF
1da8: 06 08        ld   b,$08
1daa: 11 f0 ff     ld   de,$FFF0
1dad: 21 ac c6     ld   hl,$C6AC
1db0: cd 06 1e     call $1E06
1db3: 3e f4        ld   a,$F4
1db5: 32 5c c2     ld   ($C25C),a
1db8: 3e f2        ld   a,$F2
1dba: 06 08        ld   b,$08
1dbc: 21 2c c7     ld   hl,$C72C
1dbf: cd 06 1e     call $1E06
1dc2: 06 03        ld   b,$03
1dc4: 21 9c c2     ld   hl,$C29C
1dc7: cd 06 1e     call $1E06
1dca: 06 0a        ld   b,$0A
1dcc: 21 3c c3     ld   hl,$C33C
1dcf: cd 06 1e     call $1E06
1dd2: d6 03        sub  $03
1dd4: 32 4c c3     ld   ($C34C),a
1dd7: d6 08        sub  $08
1dd9: 01 05 0e     ld   bc,$0E05
1ddc: 1e e0        ld   e,$E0
1dde: 21 1c c6     ld   hl,$C61C
1de1: cd 00 1e     call $1E00
1de4: d6 20        sub  $20
1de6: 01 04 12     ld   bc,$1204
1de9: 1e f0        ld   e,$F0
1deb: 21 6c c4     ld   hl,$C46C
1dee: cd 00 1e     call $1E00
1df1: 3e 46        ld   a,$46
1df3: 21 30 c7     ld   hl,$C730
1df6: 11 06 00     ld   de,$0006
1df9: 06 14        ld   b,$14
1dfb: 77           ld   (hl),a
1dfc: 19           add  hl,de
1dfd: 10 fc        djnz $1DFB
1dff: c9           ret
1e00: 91           sub  c
1e01: 77           ld   (hl),a
1e02: 19           add  hl,de
1e03: 10 fb        djnz $1E00
1e05: c9           ret
1e06: 77           ld   (hl),a
1e07: 3d           dec  a
1e08: 19           add  hl,de
1e09: 10 fb        djnz $1E06
1e0b: c9           ret
1e0c: 3a 60 c2     ld   a,($C260)
1e0f: 2f           cpl
1e10: e6 f0        and  $F0
1e12: 0f           rrca
1e13: 0f           rrca
1e14: 0f           rrca
1e15: 0f           rrca
1e16: 1f           rra
1e17: cb 19        rr   c
1e19: 47           ld   b,a
1e1a: c9           ret
1e1b: 3e 34        ld   a,$34
1e1d: cd 5e 06     call $065E
1e20: 21 21 c2     ld   hl,$C221
1e23: 7e           ld   a,(hl)
1e24: e5           push hl
1e25: c6 36        add  a,$36
1e27: cd 5e 06     call $065E
1e2a: 0e 00        ld   c,$00
1e2c: 3e 39        ld   a,$39
1e2e: dd 46 1f     ld   b,(ix+$1f)
1e31: cb 78        bit  7,b
1e33: 28 02        jr   z,$1E37
1e35: 3c           inc  a
1e36: 0c           inc  c
1e37: cb 70        bit  6,b
1e39: 28 02        jr   z,$1E3D
1e3b: 3c           inc  a
1e3c: 0c           inc  c
1e3d: c5           push bc
1e3e: cd 5e 06     call $065E
1e41: c1           pop  bc
1e42: e1           pop  hl
1e43: 7e           ld   a,(hl)
1e44: 81           add  a,c
1e45: f5           push af
1e46: 07           rlca
1e47: 07           rlca
1e48: 4f           ld   c,a
1e49: 07           rlca
1e4a: 07           rlca
1e4b: 81           add  a,c
1e4c: 23           inc  hl
1e4d: 77           ld   (hl),a
1e4e: f1           pop  af
1e4f: b7           or   a
1e50: 28 0c        jr   z,$1E5E
1e52: c6 3b        add  a,$3B
1e54: f5           push af
1e55: 3e 35        ld   a,$35
1e57: cd 5e 06     call $065E
1e5a: f1           pop  af
1e5b: c3 5e 06     jp   $065E
1e5e: 3e 40        ld   a,$40
1e60: c3 5e 06     jp   $065E
1e63: c3 aa 1f     jp   $1FAA
1e66: c3 14 20     jp   $2014
1e69: c3 5b 20     jp   $205B
1e6c: c3 98 20     jp   $2098
1e6f: 00           nop
1e70: 00           nop
1e71: 21 00 00     ld   hl,$0000
1e74: 3c           inc  a
1e75: 80           add  a,b
1e76: 00           nop
1e77: 15           dec  d
1e78: 35           dec  (hl)
1e79: 00           nop
1e7a: 06 05        ld   b,$05
1e7c: 03           inc  bc
1e7d: 03           inc  bc
1e7e: f4 8f 1e     call p,$1E8F
1e81: 00           nop
1e82: 00           nop
1e83: 00           nop
1e84: 00           nop
1e85: 20 00        jr   nz,$1E87
1e87: 00           nop
1e88: 00           nop
1e89: 00           nop
1e8a: 00           nop
1e8b: 00           nop
1e8c: 00           nop
1e8d: 00           nop
1e8e: 00           nop
1e8f: 00           nop
1e90: 01 02 03     ld   bc,$0302
1e93: 04           inc  b
1e94: 05           dec  b
1e95: 06 07        ld   b,$07
1e97: 08           ex   af,af'
1e98: 09           add  hl,bc
1e99: 0a           ld   a,(bc)
1e9a: 0b           dec  bc
1e9b: 00           nop
1e9c: 2b           dec  hl
1e9d: 02           ld   (bc),a
1e9e: 03           inc  bc
1e9f: 04           inc  b
1ea0: 2c           inc  l
1ea1: 06 07        ld   b,$07
1ea3: 08           ex   af,af'
1ea4: 2d           dec  l
1ea5: 0a           ld   a,(bc)
1ea6: 0b           dec  bc
1ea7: 28 01        jr   z,$1EAA
1ea9: 02           ld   (bc),a
1eaa: 03           inc  bc
1eab: 29           add  hl,hl
1eac: 05           dec  b
1ead: 06 07        ld   b,$07
1eaf: 2a 09 0a     ld   hl,($0A09)
1eb2: 0b           dec  bc
1eb3: 28 2b        jr   z,$1EE0
1eb5: 02           ld   (bc),a
1eb6: 03           inc  bc
1eb7: 29           add  hl,hl
1eb8: 2c           inc  l
1eb9: 06 07        ld   b,$07
1ebb: 2a 2d 0a     ld   hl,($0A2D)
1ebe: 0b           dec  bc
1ebf: 0c           inc  c
1ec0: 0d           dec  c
1ec1: 0e 0f        ld   c,$0F
1ec3: 10 11        djnz $1ED6
1ec5: 12           ld   (de),a
1ec6: 13           inc  de
1ec7: 10 11        djnz $1EDA
1ec9: 12           ld   (de),a
1eca: 13           inc  de
1ecb: 14           inc  d
1ecc: 15           dec  d
1ecd: 16 17        ld   d,$17
1ecf: 18 19        jr   $1EEA
1ed1: 1a           ld   a,(de)
1ed2: 1b           dec  de
1ed3: 18 19        jr   $1EEE
1ed5: 1a           ld   a,(de)
1ed6: 1b           dec  de
1ed7: 1c           inc  e
1ed8: 1d           dec  e
1ed9: 1e 1f        ld   e,$1F
1edb: 20 21        jr   nz,$1EFE
1edd: 22 23 20     ld   ($2023),hl
1ee0: 21 22 23     ld   hl,$2322
1ee3: 1c           inc  e
1ee4: 1d           dec  e
1ee5: 1e 1f        ld   e,$1F
1ee7: 24           inc  h
1ee8: 25           dec  h
1ee9: 26 27        ld   h,$27
1eeb: 00           nop
1eec: 00           nop
1eed: 08           ex   af,af'
1eee: 04           inc  b
1eef: 10 00        djnz $1EF1
1ef1: 0c           inc  c
1ef2: 04           inc  b
1ef3: 18 1c        jr   $1F11
1ef5: 08           ex   af,af'
1ef6: 04           inc  b
1ef7: 14           inc  d
1ef8: 1c           inc  e
1ef9: 0c           inc  c
1efa: 04           inc  b
1efb: 11 00 3c     ld   de,$3C00
1efe: 21 4d c2     ld   hl,$C24D
1f01: cb 46        bit  0,(hl)
1f03: 20 30        jr   nz,$1F35
1f05: 34           inc  (hl)
1f06: 21 00 1c     ld   hl,$1C00
1f09: 01 d5 03     ld   bc,$03D5
1f0c: 3e 01        ld   a,$01
1f0e: c5           push bc
1f0f: e5           push hl
1f10: 06 0a        ld   b,$0A
1f12: f5           push af
1f13: c5           push bc
1f14: d5           push de
1f15: e5           push hl
1f16: 06 44        ld   b,$44
1f18: cf           rst  $08
1f19: e1           pop  hl
1f1a: 11 00 08     ld   de,$0800
1f1d: 19           add  hl,de
1f1e: d1           pop  de
1f1f: c1           pop  bc
1f20: 0c           inc  c
1f21: f1           pop  af
1f22: 3c           inc  a
1f23: 10 ed        djnz $1F12
1f25: 21 00 f8     ld   hl,$F800
1f28: 19           add  hl,de
1f29: eb           ex   de,hl
1f2a: e1           pop  hl
1f2b: c1           pop  bc
1f2c: 08           ex   af,af'
1f2d: 3e 0a        ld   a,$0A
1f2f: 81           add  a,c
1f30: 4f           ld   c,a
1f31: 08           ex   af,af'
1f32: 10 da        djnz $1F0E
1f34: c9           ret
1f35: dd 21 90 1f  ld   ix,$1F90
1f39: 3a d6 c0     ld   a,($C0D6)
1f3c: 0f           rrca
1f3d: 30 04        jr   nc,$1F43
1f3f: dd 21 9d 1f  ld   ix,$1F9D
1f43: 21 00 14     ld   hl,$1400
1f46: af           xor  a
1f47: 06 0b        ld   b,$0B
1f49: cd 71 1f     call $1F71
1f4c: 11 00 34     ld   de,$3400
1f4f: 21 00 5c     ld   hl,$5C00
1f52: 3e 13        ld   a,$13
1f54: 06 02        ld   b,$02
1f56: cd 71 1f     call $1F71
1f59: 3a d6 c0     ld   a,($C0D6)
1f5c: 0f           rrca
1f5d: d0           ret  nc
1f5e: af           xor  a
1f5f: cd 7a 04     call $047A
1f62: 3e 01        ld   a,$01
1f64: cd 7a 04     call $047A
1f67: 3e 07        ld   a,$07
1f69: cd 7a 04     call $047A
1f6c: 3e 08        ld   a,$08
1f6e: c3 7a 04     jp   $047A
1f71: f5           push af
1f72: c5           push bc
1f73: d5           push de
1f74: e5           push hl
1f75: 06 44        ld   b,$44
1f77: dd 4e 00     ld   c,(ix+$00)
1f7a: cf           rst  $08
1f7b: e1           pop  hl
1f7c: 11 00 08     ld   de,$0800
1f7f: 19           add  hl,de
1f80: d1           pop  de
1f81: c1           pop  bc
1f82: f1           pop  af
1f83: 3c           inc  a
1f84: dd 23        inc  ix
1f86: 10 e9        djnz $1F71
1f88: c9           ret
1f89: af           xor  a
1f8a: 32 4d c2     ld   ($C24D),a
1f8d: c3 91 04     jp   $0491
1f90: d4 d5 d6     call nc,$D6D5
1f93: d7           rst  $10
1f94: d8           ret  c
1f95: d9           exx
1f96: da db dc     jp   c,$DCDB
1f99: dd           db   $dd
1f9a: de e7        sbc  a,$E7
1f9c: e8           ret  pe
1f9d: d4 d5 d4     call nc,$D4D5
1fa0: d5           push de
1fa1: f3           di
1fa2: db dc        in   a,($DC)
1fa4: db dc        in   a,($DC)
1fa6: f4 f5 f6     call p,$F6F5
1fa9: f7           rst  $30
1faa: 3a f3 c5     ld   a,($C5F3)
1fad: 0f           rrca
1fae: 38 37        jr   c,$1FE7
1fb0: 3e 13        ld   a,$13
1fb2: cd 15 08     call $0815
1fb5: 21 4b 21     ld   hl,$214B
1fb8: 11 ed c5     ld   de,$C5ED
1fbb: 01 0a 00     ld   bc,$000A
1fbe: ed b0        ldir
1fc0: 11 0d c6     ld   de,$C60D
1fc3: 0e 0a        ld   c,$0A
1fc5: ed b0        ldir
1fc7: 11 2d c6     ld   de,$C62D
1fca: 06 04        ld   b,$04
1fcc: c5           push bc
1fcd: 01 0a 00     ld   bc,$000A
1fd0: ed b0        ldir
1fd2: 3e 06        ld   a,$06
1fd4: 83           add  a,e
1fd5: 5f           ld   e,a
1fd6: 7a           ld   a,d
1fd7: ce 00        adc  a,$00
1fd9: 57           ld   d,a
1fda: c1           pop  bc
1fdb: 10 ef        djnz $1FCC
1fdd: 11 4d c2     ld   de,$C24D
1fe0: 21 6f 1e     ld   hl,$1E6F
1fe3: 0e 08        ld   c,$08
1fe5: ed b0        ldir
1fe7: dd 21 ed c5  ld   ix,$C5ED
1feb: 3a ef c5     ld   a,($C5EF)
1fee: 07           rlca
1fef: 38 10        jr   c,$2001
1ff1: fe 50        cp   $50
1ff3: 38 0c        jr   c,$2001
1ff5: dd 34 0b     inc  (ix+$0b)
1ff8: dd 7e 0b     ld   a,(ix+$0b)
1ffb: fe 20        cp   $20
1ffd: d2 2f 21     jp   nc,$212F
2000: c9           ret
2001: cd b6 33     call $33B6
2004: dd 21 0d c6  ld   ix,$C60D
2008: cd b6 33     call $33B6
200b: cd f3 20     call $20F3
200e: cd 19 21     call $2119
2011: c3 06 21     jp   $2106
2014: dd 21 2d c6  ld   ix,$C62D
2018: 21 f3 c5     ld   hl,$C5F3
201b: cb 4e        bit  1,(hl)
201d: 20 2c        jr   nz,$204B
201f: cb ce        set  1,(hl)
2021: 3e 18        ld   a,$18
2023: 32 34 c6     ld   ($C634),a
2026: 32 44 c6     ld   ($C644),a
2029: 3e 08        ld   a,$08
202b: 32 54 c6     ld   ($C654),a
202e: 32 64 c6     ld   ($C664),a
2031: 21 55 34     ld   hl,$3455
2034: 22 35 c6     ld   ($C635),hl
2037: 22 45 c6     ld   ($C645),hl
203a: 22 55 c6     ld   ($C655),hl
203d: 22 65 c6     ld   ($C665),hl
2040: fd 21 e7 1e  ld   iy,$1EE7
2044: dd 21 4d c2  ld   ix,$C24D
2048: cd 9e 1b     call $1B9E
204b: 21 f9 c5     ld   hl,$C5F9
204e: 7e           ld   a,(hl)
204f: fe 28        cp   $28
2051: d2 2f 21     jp   nc,$212F
2054: 34           inc  (hl)
2055: cd f3 20     call $20F3
2058: c3 06 21     jp   $2106
205b: 21 f7 c5     ld   hl,$C5F7
205e: 34           inc  (hl)
205f: 7e           ld   a,(hl)
2060: fe 60        cp   $60
2062: 38 20        jr   c,$2084
2064: cd 2f 21     call $212F
2067: 21 2d c6     ld   hl,$C62D
206a: 11 ad c6     ld   de,$C6AD
206d: 06 04        ld   b,$04
206f: c5           push bc
2070: 01 0f 00     ld   bc,$000F
2073: ed b0        ldir
2075: 23           inc  hl
2076: 13           inc  de
2077: c1           pop  bc
2078: 10 f5        djnz $206F
207a: cd 34 21     call $2134
207d: dd 21 ad c6  ld   ix,$C6AD
2081: c3 0a 21     jp   $210A
2084: e6 1f        and  $1F
2086: c0           ret  nz
2087: 21 2d c6     ld   hl,$C62D
208a: 11 10 00     ld   de,$0010
208d: 06 04        ld   b,$04
208f: 3e 04        ld   a,$04
2091: 86           add  a,(hl)
2092: 77           ld   (hl),a
2093: 19           add  hl,de
2094: 10 f9        djnz $208F
2096: 18 6e        jr   $2106
2098: dd 21 ed c5  ld   ix,$C5ED
209c: cd 9b 33     call $339B
209f: dd 21 0d c6  ld   ix,$C60D
20a3: cd 9b 33     call $339B
20a6: dd 21 ad c6  ld   ix,$C6AD
20aa: 06 04        ld   b,$04
20ac: 11 10 00     ld   de,$0010
20af: d9           exx
20b0: cd 9b 33     call $339B
20b3: d9           exx
20b4: dd 19        add  ix,de
20b6: 10 f7        djnz $20AF
20b8: 3a ef c5     ld   a,($C5EF)
20bb: 07           rlca
20bc: 30 2c        jr   nc,$20EA
20be: fe f0        cp   $F0
20c0: 30 28        jr   nc,$20EA
20c2: dd 21 ed c5  ld   ix,$C5ED
20c6: dd 36 06 00  ld   (ix+$06),$00
20ca: cd 31 04     call $0431
20cd: dd 21 0d c6  ld   ix,$C60D
20d1: dd 36 06 00  ld   (ix+$06),$00
20d5: cd 31 04     call $0431
20d8: dd 21 ad c6  ld   ix,$C6AD
20dc: cd 38 21     call $2138
20df: 3e ff        ld   a,$FF
20e1: 32 20 c2     ld   ($C220),a
20e4: 3e 17        ld   a,$17
20e6: cd a6 04     call $04A6
20e9: c9           ret
20ea: cd 19 21     call $2119
20ed: dd 21 ad c6  ld   ix,$C6AD
20f1: 18 17        jr   $210A
20f3: dd 21 2d c6  ld   ix,$C62D
20f7: 06 04        ld   b,$04
20f9: 11 10 00     ld   de,$0010
20fc: d9           exx
20fd: cd b6 33     call $33B6
2100: d9           exx
2101: dd 19        add  ix,de
2103: 10 f7        djnz $20FC
2105: c9           ret
2106: dd 21 2d c6  ld   ix,$C62D
210a: 06 04        ld   b,$04
210c: 11 10 00     ld   de,$0010
210f: d9           exx
2110: cd 02 04     call $0402
2113: d9           exx
2114: dd 19        add  ix,de
2116: 10 f7        djnz $210F
2118: c9           ret
2119: dd 21 ed c5  ld   ix,$C5ED
211d: fd 21 87 21  ld   iy,$2187
2121: cd 9e 1b     call $1B9E
2124: dd 21 0d c6  ld   ix,$C60D
2128: fd 21 8b 21  ld   iy,$218B
212c: c3 9e 1b     jp   $1B9E
212f: 21 20 c2     ld   hl,$C220
2132: 34           inc  (hl)
2133: c9           ret
2134: dd 21 2d c6  ld   ix,$C62D
2138: 11 10 00     ld   de,$0010
213b: 01 00 04     ld   bc,$0400
213e: d9           exx
213f: cd 62 04     call $0462
2142: d9           exx
2143: dd 71 06     ld   (ix+$06),c
2146: dd 19        add  ix,de
2148: 10 f4        djnz $213E
214a: c9           ret
214b: 00           nop
214c: 00           nop
214d: f8           ret  m
214e: 44           ld   b,h
214f: 00           nop
2150: 40           ld   b,b
2151: 01 00 b5     ld   bc,$B500
2154: 34           inc  (hl)
2155: 00           nop
2156: 00           nop
2157: f0           ret  p
2158: 44           ld   b,h
2159: 00           nop
215a: 40           ld   b,b
215b: 01 00 b5     ld   bc,$B500
215e: 34           inc  (hl)
215f: 46           ld   b,(hl)
2160: 00           nop
2161: f4 42 80     call p,$8042
2164: 38 01        jr   c,$2167
2166: 00           nop
2167: b5           or   l
2168: 34           inc  (hl)
2169: 47           ld   b,a
216a: 00           nop
216b: ec 42 80     call pe,$8042
216e: 38 01        jr   c,$2171
2170: 00           nop
2171: b5           or   l
2172: 34           inc  (hl)
2173: 48           ld   c,b
2174: 00           nop
2175: f4 42 80     call p,$8042
2178: 40           ld   b,b
2179: 01 00 b5     ld   bc,$B500
217c: 34           inc  (hl)
217d: 49           ld   c,c
217e: 00           nop
217f: ec 42 80     call pe,$8042
2182: 40           ld   b,b
2183: 01 00 b5     ld   bc,$B500
2186: 34           inc  (hl)
2187: 40           ld   b,b
2188: 43           ld   b,e
2189: 41           ld   b,c
218a: 44           ld   b,h
218b: 41           ld   b,c
218c: 44           ld   b,h
218d: 42           ld   b,d
218e: 45           ld   b,l
218f: 3a 6c c2     ld   a,($C26C)
2192: 0f           rrca
2193: d2 2f 22     jp   nc,$222F
2196: 21 b3 c2     ld   hl,$C2B3
2199: 06 03        ld   b,$03
219b: 11 10 00     ld   de,$0010
219e: cb 46        bit  0,(hl)
21a0: 20 06        jr   nz,$21A8
21a2: 19           add  hl,de
21a3: 10 f9        djnz $219E
21a5: c3 2a 22     jp   $222A
21a8: 34           inc  (hl)
21a9: e5           push hl
21aa: dd e1        pop  ix
21ac: 21 69 c2     ld   hl,$C269
21af: 3a 6c c2     ld   a,($C26C)
21b2: 07           rlca
21b3: 30 16        jr   nc,$21CB
21b5: dd 34 30     inc  (ix+$30)
21b8: dd 72 34     ld   (ix+$34),d
21bb: 01 30 00     ld   bc,$0030
21be: cb 7e        bit  7,(hl)
21c0: 28 03        jr   z,$21C5
21c2: 01 32 18     ld   bc,$1832
21c5: dd 71 2a     ld   (ix+$2a),c
21c8: dd 70 31     ld   (ix+$31),b
21cb: 07           rlca
21cc: 30 16        jr   nc,$21E4
21ce: dd 34 60     inc  (ix+$60)
21d1: dd 72 64     ld   (ix+$64),d
21d4: 01 30 00     ld   bc,$0030
21d7: cb 76        bit  6,(hl)
21d9: 28 03        jr   z,$21DE
21db: 01 33 08     ld   bc,$0833
21de: dd 71 5a     ld   (ix+$5a),c
21e1: dd 70 61     ld   (ix+$61),b
21e4: dd 36 fa 30  ld   (ix-$06),$30
21e8: dd 72 04     ld   (ix+$04),d
21eb: 21 2f c2     ld   hl,$C22F
21ee: 34           inc  (hl)
21ef: 3e 0b        ld   a,$0B
21f1: cd 15 08     call $0815
21f4: 3a 6c c2     ld   a,($C26C)
21f7: e6 c0        and  $C0
21f9: 28 2f        jr   z,$222A
21fb: 11 fa ff     ld   de,$FFFA
21fe: dd 19        add  ix,de
2200: dd e5        push ix
2202: e1           pop  hl
2203: 23           inc  hl
2204: 7e           ld   a,(hl)
2205: dd 77 31     ld   (ix+$31),a
2208: dd 77 61     ld   (ix+$61),a
220b: 23           inc  hl
220c: 7e           ld   a,(hl)
220d: d6 03        sub  $03
220f: dd 77 32     ld   (ix+$32),a
2212: dd 77 62     ld   (ix+$62),a
2215: 23           inc  hl
2216: 23           inc  hl
2217: 7e           ld   a,(hl)
2218: dd 77 34     ld   (ix+$34),a
221b: dd 77 64     ld   (ix+$64),a
221e: 23           inc  hl
221f: 7e           ld   a,(hl)
2220: d6 0c        sub  $0C
2222: dd 77 35     ld   (ix+$35),a
2225: c6 18        add  a,$18
2227: dd 77 65     ld   (ix+$65),a
222a: 21 6c c2     ld   hl,$C26C
222d: cb 86        res  0,(hl)
222f: 06 09        ld   b,$09
2231: dd 21 ad c2  ld   ix,$C2AD
2235: c5           push bc
2236: dd 7e 06     ld   a,(ix+$06)
2239: cb 5f        bit  3,a
223b: 20 05        jr   nz,$2242
223d: e6 c2        and  $C2
223f: c4 a9 22     call nz,$22A9
2242: 11 10 00     ld   de,$0010
2245: dd 19        add  ix,de
2247: c1           pop  bc
2248: 10 eb        djnz $2235
224a: 3a 53 c2     ld   a,($C253)
224d: cb 7f        bit  7,a
224f: c8           ret  z
2250: 4f           ld   c,a
2251: 21 b3 c2     ld   hl,$C2B3
2254: 11 10 00     ld   de,$0010
2257: 06 03        ld   b,$03
2259: cb 46        bit  0,(hl)
225b: c0           ret  nz
225c: 19           add  hl,de
225d: 10 fa        djnz $2259
225f: 06 03        ld   b,$03
2261: 1e 10        ld   e,$10
2263: ed 52        sbc  hl,de
2265: e5           push hl
2266: 7e           ld   a,(hl)
2267: b7           or   a
2268: 20 08        jr   nz,$2272
226a: 1e 30        ld   e,$30
226c: 19           add  hl,de
226d: b6           or   (hl)
226e: 20 02        jr   nz,$2272
2270: 19           add  hl,de
2271: b6           or   (hl)
2272: e1           pop  hl
2273: 28 03        jr   z,$2278
2275: 10 ea        djnz $2261
2277: c9           ret
2278: 34           inc  (hl)
2279: e5           push hl
227a: dd e1        pop  ix
227c: dd 36 fa 2e  ld   (ix-$06),$2E
2280: 3a 6c c2     ld   a,($C26C)
2283: 07           rlca
2284: 30 03        jr   nc,$2289
2286: dd 34 30     inc  (ix+$30)
2289: 07           rlca
228a: d0           ret  nc
228b: dd 34 60     inc  (ix+$60)
228e: c9           ret
228f: 21 4e c2     ld   hl,$C24E
2292: 7e           ld   a,(hl)
2293: dd 77 01     ld   (ix+$01),a
2296: 23           inc  hl
2297: 7e           ld   a,(hl)
2298: c6 04        add  a,$04
229a: dd 77 02     ld   (ix+$02),a
229d: 23           inc  hl
229e: 23           inc  hl
229f: 7e           ld   a,(hl)
22a0: dd 77 04     ld   (ix+$04),a
22a3: 23           inc  hl
22a4: 7e           ld   a,(hl)
22a5: dd 77 05     ld   (ix+$05),a
22a8: c9           ret
22a9: cb 77        bit  6,a
22ab: 20 37        jr   nz,$22E4
22ad: e6 02        and  $02
22af: 28 12        jr   z,$22C3
22b1: dd 7e 0a     ld   a,(ix+$0a)
22b4: dd 34 0a     inc  (ix+$0a)
22b7: fe 08        cp   $08
22b9: 38 08        jr   c,$22C3
22bb: dd cb 06 fe  set  7,(ix+$06)
22bf: dd cb 06 8e  res  1,(ix+$06)
22c3: dd 7e 02     ld   a,(ix+$02)
22c6: fe 8d        cp   $8D
22c8: 30 1a        jr   nc,$22E4
22ca: dd 7e 05     ld   a,(ix+$05)
22cd: fe 78        cp   $78
22cf: 30 13        jr   nc,$22E4
22d1: 11 0a 00     ld   de,$000A
22d4: dd 7e 0a     ld   a,(ix+$0a)
22d7: fe 20        cp   $20
22d9: 28 33        jr   z,$230E
22db: dd 34 0a     inc  (ix+$0a)
22de: cd b6 33     call $33B6
22e1: c3 02 04     jp   $0402
22e4: dd 36 06 00  ld   (ix+$06),$00
22e8: c3 62 04     jp   $0462
22eb: 11 0a 00     ld   de,$000A
22ee: dd cb 36 7e  bit  7,(ix+$36)
22f2: 28 0a        jr   z,$22FE
22f4: dd 73 36     ld   (ix+$36),e
22f7: dd 36 33 0e  ld   (ix+$33),$0E
22fb: dd 72 3a     ld   (ix+$3a),d
22fe: dd cb 66 7e  bit  7,(ix+$66)
2302: 28 0a        jr   z,$230E
2304: dd 73 66     ld   (ix+$66),e
2307: dd 36 63 0e  ld   (ix+$63),$0E
230b: dd 72 6a     ld   (ix+$6a),d
230e: dd 73 06     ld   (ix+$06),e
2311: dd 36 03 0e  ld   (ix+$03),$0E
2315: dd 72 0a     ld   (ix+$0a),d
2318: c9           ret
2319: dd 21 ad c2  ld   ix,$C2AD
231d: 06 03        ld   b,$03
231f: c5           push bc
2320: dd 7e 06     ld   a,(ix+$06)
2323: 0f           rrca
2324: 30 07        jr   nc,$232D
2326: c1           pop  bc
2327: cd 8f 22     call $228F
232a: c3 02 04     jp   $0402
232d: 11 10 00     ld   de,$0010
2330: dd 19        add  ix,de
2332: c1           pop  bc
2333: 10 ea        djnz $231F
2335: c9           ret
2336: dd 21 ad c2  ld   ix,$C2AD
233a: 11 10 00     ld   de,$0010
233d: 06 03        ld   b,$03
233f: dd cb 06 46  bit  0,(ix+$06)
2343: 28 0c        jr   z,$2351
2345: dd 72 06     ld   (ix+$06),d
2348: dd 72 36     ld   (ix+$36),d
234b: dd 72 66     ld   (ix+$66),d
234e: c3 62 04     jp   $0462
2351: dd 19        add  ix,de
2353: 10 ea        djnz $233F
2355: c9           ret
2356: cb d6        set  2,(hl)
2358: 21 21 c2     ld   hl,$C221
235b: 35           dec  (hl)
235c: cd 8f 22     call $228F
235f: 3a 47 c3     ld   a,($C347)
2362: b7           or   a
2363: 28 0b        jr   z,$2370
2365: 3e 04        ld   a,$04
2367: cd 15 08     call $0815
236a: 21 6a c2     ld   hl,$C26A
236d: af           xor  a
236e: 18 16        jr   $2386
2370: 3e 03        ld   a,$03
2372: cd 15 08     call $0815
2375: 21 6a c2     ld   hl,$C26A
2378: 3e 06        ld   a,$06
237a: cb 66        bit  4,(hl)
237c: 20 04        jr   nz,$2382
237e: cb e6        set  4,(hl)
2380: 18 04        jr   $2386
2382: cb ee        set  5,(hl)
2384: ed 44        neg
2386: dd 86 05     add  a,(ix+$05)
2389: dd 77 05     ld   (ix+$05),a
238c: 3a 53 c2     ld   a,($C253)
238f: e6 cf        and  $CF
2391: b6           or   (hl)
2392: 32 53 c2     ld   ($C253),a
2395: dd 36 03 40  ld   (ix+$03),$40
2399: 21 43 c3     ld   hl,$C343
239c: 36 02        ld   (hl),$02
239e: 23           inc  hl
239f: af           xor  a
23a0: 77           ld   (hl),a
23a1: 23           inc  hl
23a2: 11 d5 34     ld   de,$34D5
23a5: 73           ld   (hl),e
23a6: 23           inc  hl
23a7: 72           ld   (hl),d
23a8: 11 20 36     ld   de,$3620
23ab: 23           inc  hl
23ac: 23           inc  hl
23ad: 73           ld   (hl),e
23ae: 23           inc  hl
23af: 73           ld   (hl),e
23b0: 23           inc  hl
23b1: 72           ld   (hl),d
23b2: 23           inc  hl
23b3: 72           ld   (hl),d
23b4: 21 58 c3     ld   hl,$C358
23b7: 36 08        ld   (hl),$08
23b9: 23           inc  hl
23ba: 36 58        ld   (hl),$58
23bc: 23           inc  hl
23bd: 73           ld   (hl),e
23be: 23           inc  hl
23bf: 73           ld   (hl),e
23c0: c9           ret
23c1: 3a 47 c3     ld   a,($C347)
23c4: fe 0c        cp   $0C
23c6: 28 18        jr   z,$23E0
23c8: 4f           ld   c,a
23c9: 3c           inc  a
23ca: 32 47 c3     ld   ($C347),a
23cd: 79           ld   a,c
23ce: e6 03        and  $03
23d0: 20 08        jr   nz,$23DA
23d2: 79           ld   a,c
23d3: 0f           rrca
23d4: 0f           rrca
23d5: c6 84        add  a,$84
23d7: 32 3d c3     ld   ($C33D),a
23da: cd b6 33     call $33B6
23dd: c3 02 04     jp   $0402
23e0: af           xor  a
23e1: 32 47 c3     ld   ($C347),a
23e4: cb de        set  3,(hl)
23e6: 4f           ld   c,a
23e7: dd 5e 02     ld   e,(ix+$02)
23ea: dd 56 05     ld   d,(ix+$05)
23ed: 21 f7 24     ld   hl,$24F7
23f0: dd 36 00 80  ld   (ix+$00),$80
23f4: dd 71 01     ld   (ix+$01),c
23f7: dd 73 02     ld   (ix+$02),e
23fa: dd 36 03 40  ld   (ix+$03),$40
23fe: dd 71 04     ld   (ix+$04),c
2401: dd 72 05     ld   (ix+$05),d
2404: dd 36 06 02  ld   (ix+$06),$02
2408: 7e           ld   a,(hl)
2409: dd 77 07     ld   (ix+$07),a
240c: e6 0f        and  $0F
240e: 23           inc  hl
240f: 78           ld   a,b
2410: d9           exx
2411: 21 b5 36     ld   hl,$36B5
2414: 28 0a        jr   z,$2420
2416: 21 d5 36     ld   hl,$36D5
2419: fe 07        cp   $07
241b: 30 03        jr   nc,$2420
241d: 21 d5 35     ld   hl,$35D5
2420: dd 75 08     ld   (ix+$08),l
2423: dd 74 09     ld   (ix+$09),h
2426: 11 10 00     ld   de,$0010
2429: dd 19        add  ix,de
242b: d9           exx
242c: 10 c2        djnz $23F0
242e: c9           ret
242f: 32 47 c3     ld   ($C347),a
2432: cb e6        set  4,(hl)
2434: 57           ld   d,a
2435: 3e 82        ld   a,$82
2437: 32 43 c3     ld   ($C343),a
243a: 32 53 c3     ld   ($C353),a
243d: 78           ld   a,b
243e: e6 03        and  $03
2440: 5f           ld   e,a
2441: 21 0a 25     ld   hl,$250A
2444: 19           add  hl,de
2445: 7e           ld   a,(hl)
2446: dd 77 00     ld   (ix+$00),a
2449: dd 36 03 0e  ld   (ix+$03),$0E
244d: 1e 10        ld   e,$10
244f: dd 19        add  ix,de
2451: 10 ea        djnz $243D
2453: c9           ret
2454: 06 13        ld   b,$13
2456: dd 21 3d c3  ld   ix,$C33D
245a: 21 6c c2     ld   hl,$C26C
245d: cb 4e        bit  1,(hl)
245f: c8           ret  z
2460: cb 56        bit  2,(hl)
2462: ca 56 23     jp   z,$2356
2465: cb 5e        bit  3,(hl)
2467: ca c1 23     jp   z,$23C1
246a: cb 66        bit  4,(hl)
246c: 20 41        jr   nz,$24AF
246e: 3a 47 c3     ld   a,($C347)
2471: d6 14        sub  $14
2473: 28 ba        jr   z,$242F
2475: dd 34 0a     inc  (ix+$0a)
2478: c5           push bc
2479: dd 7e 06     ld   a,(ix+$06)
247c: b7           or   a
247d: 28 27        jr   z,$24A6
247f: 3a d6 c0     ld   a,($C0D6)
2482: 80           add  a,b
2483: 0f           rrca
2484: 30 05        jr   nc,$248B
2486: e6 83        and  $83
2488: dd 77 00     ld   (ix+$00),a
248b: 78           ld   a,b
248c: fe 13        cp   $13
248e: 28 13        jr   z,$24A3
2490: cd b6 33     call $33B6
2493: dd 7e 05     ld   a,(ix+$05)
2496: fe 78        cp   $78
2498: 38 09        jr   c,$24A3
249a: dd 36 06 00  ld   (ix+$06),$00
249e: cd 62 04     call $0462
24a1: 18 03        jr   $24A6
24a3: cd 02 04     call $0402
24a6: 11 10 00     ld   de,$0010
24a9: dd 19        add  ix,de
24ab: c1           pop  bc
24ac: 10 ca        djnz $2478
24ae: c9           ret
24af: 3a 47 c3     ld   a,($C347)
24b2: d6 10        sub  $10
24b4: 28 27        jr   z,$24DD
24b6: dd 34 0a     inc  (ix+$0a)
24b9: c5           push bc
24ba: dd 7e 06     ld   a,(ix+$06)
24bd: b7           or   a
24be: 28 14        jr   z,$24D4
24c0: 3a 47 c3     ld   a,($C347)
24c3: 80           add  a,b
24c4: e6 0f        and  $0F
24c6: 5f           ld   e,a
24c7: 16 00        ld   d,$00
24c9: 21 0a 25     ld   hl,$250A
24cc: 19           add  hl,de
24cd: 7e           ld   a,(hl)
24ce: dd 77 00     ld   (ix+$00),a
24d1: cd a0 03     call $03A0
24d4: 11 10 00     ld   de,$0010
24d7: dd 19        add  ix,de
24d9: c1           pop  bc
24da: 10 dd        djnz $24B9
24dc: c9           ret
24dd: dd 77 06     ld   (ix+$06),a
24e0: dd 77 0a     ld   (ix+$0a),a
24e3: c5           push bc
24e4: cd 31 04     call $0431
24e7: c1           pop  bc
24e8: 11 10 00     ld   de,$0010
24eb: dd 19        add  ix,de
24ed: 10 ee        djnz $24DD
24ef: 21 6c c2     ld   hl,$C26C
24f2: 7e           ld   a,(hl)
24f3: e6 e1        and  $E1
24f5: 77           ld   (hl),a
24f6: c9           ret
24f7: 00           nop
24f8: 00           nop
24f9: 03           inc  bc
24fa: 05           dec  b
24fb: 08           ex   af,af'
24fc: 0b           dec  bc
24fd: 0d           dec  c
24fe: 10 13        djnz $2513
2500: 15           dec  d
2501: 18 1b        jr   $251E
2503: 1d           dec  e
2504: 03           inc  bc
2505: 08           ex   af,af'
2506: 0d           dec  c
2507: 13           inc  de
2508: 18 1d        jr   $2527
250a: 88           adc  a,b
250b: 8c           adc  a,h
250c: 90           sub  b
250d: 94           sub  h
250e: 90           sub  b
250f: 8c           adc  a,h
2510: 88           adc  a,b
2511: 8c           adc  a,h
2512: 90           sub  b
2513: 94           sub  h
2514: 90           sub  b
2515: 8c           adc  a,h
2516: 88           adc  a,b
2517: 8c           adc  a,h
2518: 90           sub  b
2519: 94           sub  h
251a: dd 21 4d c2  ld   ix,$C24D
251e: dd cb 06 5e  bit  3,(ix+$06)
2522: ca a2 25     jp   z,$25A2
2525: dd cb 06 56  bit  2,(ix+$06)
2529: 20 23        jr   nz,$254E
252b: 3a 6b c2     ld   a,($C26B)
252e: fe 20        cp   $20
2530: 38 09        jr   c,$253B
2532: dd cb 06 d6  set  2,(ix+$06)
2536: cd 31 04     call $0431
2539: 18 13        jr   $254E
253b: dd 34 1e     inc  (ix+$1e)
253e: 4f           ld   c,a
253f: e6 03        and  $03
2541: 20 5f        jr   nz,$25A2
2543: 21 ea 26     ld   hl,$26EA
2546: cd de 26     call $26DE
2549: cd a0 03     call $03A0
254c: 18 54        jr   $25A2
254e: 21 b3 c2     ld   hl,$C2B3
2551: 11 10 00     ld   de,$0010
2554: 06 16        ld   b,$16
2556: cb 4e        bit  1,(hl)
2558: 20 48        jr   nz,$25A2
255a: 19           add  hl,de
255b: 10 f9        djnz $2556
255d: 1e 20        ld   e,$20
255f: 06 0e        ld   b,$0E
2561: cb 5e        bit  3,(hl)
2563: 20 3d        jr   nz,$25A2
2565: 19           add  hl,de
2566: 10 f9        djnz $2561
2568: 21 64 c2     ld   hl,$C264
256b: 34           inc  (hl)
256c: 7e           ld   a,(hl)
256d: d6 60        sub  $60
256f: d8           ret  c
2570: 77           ld   (hl),a
2571: 3e 02        ld   a,$02
2573: cd cf 04     call $04CF
2576: 21 1b c2     ld   hl,$C21B
2579: cb f6        set  6,(hl)
257b: 21 1f c2     ld   hl,$C21F
257e: cb c6        set  0,(hl)
2580: 23           inc  hl
2581: 36 ff        ld   (hl),$FF
2583: 3a 2a c2     ld   a,($C22A)
2586: b7           or   a
2587: c8           ret  z
2588: 3a 2c c2     ld   a,($C22C)
258b: fe 13        cp   $13
258d: 30 0a        jr   nc,$2599
258f: 2a 32 c1     ld   hl,($C132)
2592: cb 44        bit  0,h
2594: c0           ret  nz
2595: 7d           ld   a,l
2596: fe d0        cp   $D0
2598: d0           ret  nc
2599: 21 2c c2     ld   hl,$C22C
259c: 7e           ld   a,(hl)
259d: e6 07        and  $07
259f: c8           ret  z
25a0: 35           dec  (hl)
25a1: c9           ret
25a2: 3a 53 c2     ld   a,($C253)
25a5: e6 30        and  $30
25a7: 21 6a c2     ld   hl,$C26A
25aa: 4f           ld   c,a
25ab: 96           sub  (hl)
25ac: 28 16        jr   z,$25C4
25ae: 71           ld   (hl),c
25af: 23           inc  hl
25b0: 23           inc  hl
25b1: cb 4e        bit  1,(hl)
25b3: 20 0b        jr   nz,$25C0
25b5: fe 30        cp   $30
25b7: 3e 0c        ld   a,$0C
25b9: 32 47 c3     ld   ($C347),a
25bc: cb ce        set  1,(hl)
25be: 20 04        jr   nz,$25C4
25c0: 21 21 c2     ld   hl,$C221
25c3: 35           dec  (hl)
25c4: dd 21 ad c2  ld   ix,$C2AD
25c8: 11 10 00     ld   de,$0010
25cb: 06 09        ld   b,$09
25cd: d9           exx
25ce: dd cb 06 5e  bit  3,(ix+$06)
25d2: 28 45        jr   z,$2619
25d4: dd 7e 0a     ld   a,(ix+$0a)
25d7: b7           or   a
25d8: 28 14        jr   z,$25EE
25da: fe 08        cp   $08
25dc: 38 14        jr   c,$25F2
25de: af           xor  a
25df: dd 77 06     ld   (ix+$06),a
25e2: dd 77 0a     ld   (ix+$0a),a
25e5: dd 36 03 00  ld   (ix+$03),$00
25e9: cd 62 04     call $0462
25ec: 18 2b        jr   $2619
25ee: dd cb 06 be  res  7,(ix+$06)
25f2: dd 34 0a     inc  (ix+$0a)
25f5: 0f           rrca
25f6: 38 1b        jr   c,$2613
25f8: 5f           ld   e,a
25f9: 16 00        ld   d,$00
25fb: 21 f6 26     ld   hl,$26F6
25fe: dd 7e 07     ld   a,(ix+$07)
2601: b7           or   a
2602: 28 0a        jr   z,$260E
2604: 21 fa 26     ld   hl,$26FA
2607: fe 18        cp   $18
2609: 28 03        jr   z,$260E
260b: 21 fe 26     ld   hl,$26FE
260e: 19           add  hl,de
260f: 7e           ld   a,(hl)
2610: dd 77 00     ld   (ix+$00),a
2613: cd 9b 33     call $339B
2616: cd 02 04     call $0402
2619: d9           exx
261a: dd 19        add  ix,de
261c: 10 af        djnz $25CD
261e: 06 02        ld   b,$02
2620: dd 21 7d c2  ld   ix,$C27D
2624: 11 10 00     ld   de,$0010
2627: d9           exx
2628: dd cb 06 5e  bit  3,(ix+$06)
262c: 28 28        jr   z,$2656
262e: dd 7e 0a     ld   a,(ix+$0a)
2631: fe 10        cp   $10
2633: 38 10        jr   c,$2645
2635: af           xor  a
2636: dd 77 06     ld   (ix+$06),a
2639: dd 77 0a     ld   (ix+$0a),a
263c: dd 36 03 40  ld   (ix+$03),$40
2640: cd 62 04     call $0462
2643: 18 11        jr   $2656
2645: 4f           ld   c,a
2646: dd 34 0a     inc  (ix+$0a)
2649: e6 03        and  $03
264b: 20 06        jr   nz,$2653
264d: 21 f2 26     ld   hl,$26F2
2650: cd de 26     call $26DE
2653: cd 02 04     call $0402
2656: d9           exx
2657: dd 19        add  ix,de
2659: 10 cc        djnz $2627
265b: dd 21 6d c4  ld   ix,$C46D
265f: 06 0e        ld   b,$0E
2661: 11 20 00     ld   de,$0020
2664: d9           exx
2665: dd cb 06 5e  bit  3,(ix+$06)
2669: 28 6d        jr   z,$26D8
266b: dd cb 06 56  bit  2,(ix+$06)
266f: 20 40        jr   nz,$26B1
2671: dd cb 06 d6  set  2,(ix+$06)
2675: dd 36 03 0e  ld   (ix+$03),$0E
2679: dd 36 09 00  ld   (ix+$09),$00
267d: dd 5e 1d     ld   e,(ix+$1d)
2680: dd 56 1e     ld   d,(ix+$1e)
2683: cd 93 03     call $0393
2686: 3e 09        ld   a,$09
2688: cd 15 08     call $0815
268b: dd 7e 1c     ld   a,(ix+$1c)
268e: 3c           inc  a
268f: 20 20        jr   nz,$26B1
2691: 21 2d c7     ld   hl,$C72D
2694: 06 14        ld   b,$14
2696: 11 06 00     ld   de,$0006
2699: 7e           ld   a,(hl)
269a: b7           or   a
269b: 28 05        jr   z,$26A2
269d: 19           add  hl,de
269e: 10 f9        djnz $2699
26a0: 18 0f        jr   $26B1
26a2: 36 94        ld   (hl),$94
26a4: 23           inc  hl
26a5: 23           inc  hl
26a6: dd 7e 02     ld   a,(ix+$02)
26a9: 77           ld   (hl),a
26aa: 23           inc  hl
26ab: 23           inc  hl
26ac: 23           inc  hl
26ad: dd 7e 05     ld   a,(ix+$05)
26b0: 77           ld   (hl),a
26b1: dd 7e 09     ld   a,(ix+$09)
26b4: fe 10        cp   $10
26b6: 38 0d        jr   c,$26C5
26b8: dd 7e 06     ld   a,(ix+$06)
26bb: e6 f1        and  $F1
26bd: dd 77 06     ld   (ix+$06),a
26c0: cd 31 04     call $0431
26c3: 18 13        jr   $26D8
26c5: dd 34 09     inc  (ix+$09)
26c8: 4f           ld   c,a
26c9: 0f           rrca
26ca: 38 06        jr   c,$26D2
26cc: 21 02 27     ld   hl,$2702
26cf: cd e1 26     call $26E1
26d2: cd 9b 33     call $339B
26d5: cd a0 03     call $03A0
26d8: d9           exx
26d9: dd 19        add  ix,de
26db: 10 87        djnz $2664
26dd: c9           ret
26de: 79           ld   a,c
26df: 0f           rrca
26e0: 0f           rrca
26e1: 5f           ld   e,a
26e2: 16 00        ld   d,$00
26e4: 19           add  hl,de
26e5: 7e           ld   a,(hl)
26e6: dd 77 00     ld   (ix+$00),a
26e9: c9           ret
26ea: a8           xor  b
26eb: ac           xor  h
26ec: b0           or   b
26ed: b4           or   h
26ee: b8           cp   b
26ef: bc           cp   h
26f0: f8           ret  m
26f1: fc f4 f5     call m,$F5F4
26f4: f6 f7        or   $F7
26f6: e8           ret  pe
26f7: e9           jp   (hl)
26f8: ea eb ec     jp   pe,$ECEB
26fb: ed           db   $ed
26fc: ee ef        xor  $EF
26fe: f0           ret  p
26ff: f1           pop  af
2700: f2 f3 a8     jp   p,$A8F3
2703: ac           xor  h
2704: b0           or   b
2705: b4           or   h
2706: b8           cp   b
2707: bc           cp   h
2708: f8           ret  m
2709: fc dd 21     call m,$21DD
270c: 7d           ld   a,l
270d: c2 3a 3d     jp   nz,$3D3A
2710: c0           ret  nz
2711: fe 83        cp   $83
2713: 28 04        jr   z,$2719
2715: dd 21 8d c2  ld   ix,$C28D
2719: 08           ex   af,af'
271a: dd 7e 06     ld   a,(ix+$06)
271d: b7           or   a
271e: c2 dd 28     jp   nz,$28DD
2721: 34           inc  (hl)
2722: 23           inc  hl
2723: b6           or   (hl)
2724: dd 22 3f c0  ld   ($C03F),ix
2728: dd e5        push ix
272a: d1           pop  de
272b: 21 e3 28     ld   hl,$28E3
272e: 01 0f 00     ld   bc,$000F
2731: ed b0        ldir
2733: 28 04        jr   z,$2739
2735: dd 36 03 56  ld   (ix+$03),$56
2739: 3a 1b c2     ld   a,($C21B)
273c: 07           rlca
273d: 38 02        jr   c,$2741
273f: ed 5f        ld   a,r
2741: e6 3f        and  $3F
2743: c6 1c        add  a,$1C
2745: dd 77 05     ld   (ix+$05),a
2748: fe 3c        cp   $3C
274a: 30 04        jr   nc,$2750
274c: dd 36 07 0f  ld   (ix+$07),$0F
2750: 08           ex   af,af'
2751: c8           ret  z
2752: dd 34 06     inc  (ix+$06)
2755: c9           ret
2756: 21 3e c0     ld   hl,$C03E
2759: cb 46        bit  0,(hl)
275b: 28 ad        jr   z,$270A
275d: dd 2a 3f c0  ld   ix,($C03F)
2761: cb 56        bit  2,(hl)
2763: c2 3d 28     jp   nz,$283D
2766: cb 4e        bit  1,(hl)
2768: 20 32        jr   nz,$279C
276a: dd cb 06 76  bit  6,(ix+$06)
276e: 20 0e        jr   nz,$277E
2770: dd 7e 02     ld   a,(ix+$02)
2773: fe fc        cp   $FC
2775: d2 d6 28     jp   nc,$28D6
2778: cd b6 33     call $33B6
277b: c3 5e 28     jp   $285E
277e: cb ce        set  1,(hl)
2780: dd cb 06 ee  set  5,(ix+$06)
2784: dd 36 0a 00  ld   (ix+$0a),$00
2788: 3e 08        ld   a,$08
278a: cd 15 08     call $0815
278d: 11 00 01     ld   de,$0100
2790: cd 93 03     call $0393
2793: 21 95 35     ld   hl,$3595
2796: dd 75 08     ld   (ix+$08),l
2799: dd 74 09     ld   (ix+$09),h
279c: 3a 4f c2     ld   a,($C24F)
279f: 6f           ld   l,a
27a0: 3a 52 c2     ld   a,($C252)
27a3: d6 0c        sub  $0C
27a5: dd cb 06 46  bit  0,(ix+$06)
27a9: 28 02        jr   z,$27AD
27ab: c6 18        add  a,$18
27ad: 67           ld   h,a
27ae: e5           push hl
27af: cd 06 33     call $3306
27b2: dd 77 07     ld   (ix+$07),a
27b5: cd b6 33     call $33B6
27b8: e1           pop  hl
27b9: 3a 3e c0     ld   a,($C03E)
27bc: e6 08        and  $08
27be: 20 1b        jr   nz,$27DB
27c0: dd 7e 0a     ld   a,(ix+$0a)
27c3: fe 07        cp   $07
27c5: 30 0c        jr   nc,$27D3
27c7: dd 34 0a     inc  (ix+$0a)
27ca: 5f           ld   e,a
27cb: 16 00        ld   d,$00
27cd: 21 f8 28     ld   hl,$28F8
27d0: c3 85 28     jp   $2885
27d3: 3a 3e c0     ld   a,($C03E)
27d6: f6 08        or   $08
27d8: 32 3e c0     ld   ($C03E),a
27db: dd 5e 02     ld   e,(ix+$02)
27de: dd 56 05     ld   d,(ix+$05)
27e1: b7           or   a
27e2: ed 52        sbc  hl,de
27e4: 20 78        jr   nz,$285E
27e6: 3a 6c c2     ld   a,($C26C)
27e9: e6 c0        and  $C0
27eb: 20 0a        jr   nz,$27F7
27ed: 3e fe        ld   a,$FE
27ef: cd 15 08     call $0815
27f2: 3e 02        ld   a,$02
27f4: cd 15 08     call $0815
27f7: dd cb 06 b6  res  6,(ix+$06)
27fb: dd 7e 06     ld   a,(ix+$06)
27fe: 21 3e c0     ld   hl,$C03E
2801: cb d6        set  2,(hl)
2803: 21 b3 c2     ld   hl,$C2B3
2806: 11 10 00     ld   de,$0010
2809: 06 03        ld   b,$03
280b: cb 46        bit  0,(hl)
280d: 20 05        jr   nz,$2814
280f: 19           add  hl,de
2810: 10 f9        djnz $280B
2812: 18 0a        jr   $281E
2814: 1e 30        ld   e,$30
2816: cb 47        bit  0,a
2818: 28 02        jr   z,$281C
281a: 1e 60        ld   e,$60
281c: 19           add  hl,de
281d: 34           inc  (hl)
281e: 0f           rrca
281f: 3e 80        ld   a,$80
2821: 30 01        jr   nc,$2824
2823: 0f           rrca
2824: 4f           ld   c,a
2825: 21 6c c2     ld   hl,$C26C
2828: b6           or   (hl)
2829: 77           ld   (hl),a
282a: 21 69 c2     ld   hl,$C269
282d: dd 7e 03     ld   a,(ix+$03)
2830: fe 40        cp   $40
2832: 79           ld   a,c
2833: 28 03        jr   z,$2838
2835: b6           or   (hl)
2836: 18 02        jr   $283A
2838: 2f           cpl
2839: a6           and  (hl)
283a: 77           ld   (hl),a
283b: 18 21        jr   $285E
283d: dd cb 06 76  bit  6,(ix+$06)
2841: 20 4a        jr   nz,$288D
2843: cd 8f 22     call $228F
2846: dd 7e 02     ld   a,(ix+$02)
2849: d6 04        sub  $04
284b: dd 77 02     ld   (ix+$02),a
284e: dd 7e 05     ld   a,(ix+$05)
2851: d6 0c        sub  $0C
2853: dd cb 06 46  bit  0,(ix+$06)
2857: 28 02        jr   z,$285B
2859: c6 18        add  a,$18
285b: dd 77 05     ld   (ix+$05),a
285e: dd 7e 0a     ld   a,(ix+$0a)
2861: dd 34 0a     inc  (ix+$0a)
2864: fe 03        cp   $03
2866: 38 04        jr   c,$286C
2868: af           xor  a
2869: dd 77 0a     ld   (ix+$0a),a
286c: 5f           ld   e,a
286d: 16 00        ld   d,$00
286f: 21 f2 28     ld   hl,$28F2
2872: dd 7e 03     ld   a,(ix+$03)
2875: fe 40        cp   $40
2877: 28 03        jr   z,$287C
2879: 21 ff 28     ld   hl,$28FF
287c: dd cb 06 6e  bit  5,(ix+$06)
2880: 28 03        jr   z,$2885
2882: 23           inc  hl
2883: 23           inc  hl
2884: 23           inc  hl
2885: 19           add  hl,de
2886: 7e           ld   a,(hl)
2887: dd 77 00     ld   (ix+$00),a
288a: c3 02 04     jp   $0402
288d: 3e 09        ld   a,$09
288f: cd 15 08     call $0815
2892: dd 7e 06     ld   a,(ix+$06)
2895: ee 88        xor  $88
2897: dd 77 06     ld   (ix+$06),a
289a: dd 36 03 0e  ld   (ix+$03),$0E
289e: dd 36 0a 00  ld   (ix+$0a),$00
28a2: 11 e3 c2     ld   de,$C2E3
28a5: 21 6c c2     ld   hl,$C26C
28a8: 0f           rrca
28a9: 3e 7f        ld   a,$7F
28ab: 30 05        jr   nc,$28B2
28ad: 3e bf        ld   a,$BF
28af: 11 13 c3     ld   de,$C313
28b2: a6           and  (hl)
28b3: 77           ld   (hl),a
28b4: e6 c0        and  $C0
28b6: 20 0c        jr   nz,$28C4
28b8: e5           push hl
28b9: 3e fe        ld   a,$FE
28bb: cd 15 08     call $0815
28be: 3e 01        ld   a,$01
28c0: cd 15 08     call $0815
28c3: e1           pop  hl
28c4: eb           ex   de,hl
28c5: 11 10 00     ld   de,$0010
28c8: 06 03        ld   b,$03
28ca: cb 46        bit  0,(hl)
28cc: 28 03        jr   z,$28D1
28ce: 72           ld   (hl),d
28cf: 18 0c        jr   $28DD
28d1: 19           add  hl,de
28d2: 10 f6        djnz $28CA
28d4: 18 07        jr   $28DD
28d6: dd 36 06 00  ld   (ix+$06),$00
28da: cd 62 04     call $0462
28dd: 3a 3d c0     ld   a,($C03D)
28e0: c3 cf 04     jp   $04CF
28e3: 00           nop
28e4: 00           nop
28e5: 94           sub  h
28e6: 40           ld   b,b
28e7: 00           nop
28e8: 00           nop
28e9: 80           add  a,b
28ea: 11 b5 34     ld   de,$34B5
28ed: 00           nop
28ee: 04           inc  b
28ef: 04           inc  b
28f0: 04           inc  b
28f1: 04           inc  b
28f2: c3 c4 c5     jp   $C5C4
28f5: c0           ret  nz
28f6: c1           pop  bc
28f7: c2 c6 c7     jp   nz,$C7C6
28fa: c8           ret  z
28fb: c9           ret
28fc: ca cb cc     jp   z,$CCCB
28ff: 91           sub  c
2900: 92           sub  d
2901: 93           sub  e
2902: 9e           sbc  a,(hl)
2903: 9f           sbc  a,a
2904: a2           and  d
2905: 11 fe 45     ld   de,$45FE
2908: cd a5 2a     call $2AA5
290b: dd 36 03 0a  ld   (ix+$03),$0A
290f: 11 95 34     ld   de,$3495
2912: dd 73 08     ld   (ix+$08),e
2915: dd 72 09     ld   (ix+$09),d
2918: dd 7e 07     ld   a,(ix+$07)
291b: dd 77 14     ld   (ix+$14),a
291e: dd 36 0b 06  ld   (ix+$0b),$06
2922: dd 36 0c 06  ld   (ix+$0c),$06
2926: dd 36 0d 05  ld   (ix+$0d),$05
292a: dd 36 0e 05  ld   (ix+$0e),$05
292e: 3a 3d c0     ld   a,($C03D)
2931: d6 05        sub  $05
2933: e6 07        and  $07
2935: dd 77 15     ld   (ix+$15),a
2938: c6 d2        add  a,$D2
293a: dd 77 17     ld   (ix+$17),a
293d: dd 36 1c ff  ld   (ix+$1c),$FF
2941: dd 36 1d 27  ld   (ix+$1d),$27
2945: dd 36 1e 00  ld   (ix+$1e),$00
2949: c3 d7 29     jp   $29D7
294c: 21 3e c0     ld   hl,$C03E
294f: cb 46        bit  0,(hl)
2951: 28 b2        jr   z,$2905
2953: cd e2 2a     call $2AE2
2956: dd 7e 12     ld   a,(ix+$12)
2959: e6 03        and  $03
295b: 20 09        jr   nz,$2966
295d: dd 35 13     dec  (ix+$13)
2960: ca d1 29     jp   z,$29D1
2963: c3 ff 29     jp   $29FF
2966: 3d           dec  a
2967: 20 1d        jr   nz,$2986
2969: dd 7e 07     ld   a,(ix+$07)
296c: f5           push af
296d: dd 7e 12     ld   a,(ix+$12)
2970: e6 70        and  $70
2972: 0f           rrca
2973: 0f           rrca
2974: dd 77 07     ld   (ix+$07),a
2977: cd b6 33     call $33B6
297a: f1           pop  af
297b: dd 77 07     ld   (ix+$07),a
297e: dd 35 13     dec  (ix+$13)
2981: 28 4e        jr   z,$29D1
2983: c3 ff 29     jp   $29FF
2986: cd b6 33     call $33B6
2989: dd 7e 12     ld   a,(ix+$12)
298c: e6 70        and  $70
298e: 0f           rrca
298f: 0f           rrca
2990: dd be 07     cp   (ix+$07)
2993: 28 3c        jr   z,$29D1
2995: 3a d6 c0     ld   a,($C0D6)
2998: e6 07        and  $07
299a: 20 1a        jr   nz,$29B6
299c: 0e fc        ld   c,$FC
299e: 06 fe        ld   b,$FE
29a0: dd cb 12 46  bit  0,(ix+$12)
29a4: 20 04        jr   nz,$29AA
29a6: 0e 04        ld   c,$04
29a8: 06 02        ld   b,$02
29aa: dd 7e 07     ld   a,(ix+$07)
29ad: 81           add  a,c
29ae: e6 1f        and  $1F
29b0: dd 77 07     ld   (ix+$07),a
29b3: c3 c5 29     jp   $29C5
29b6: e6 03        and  $03
29b8: c2 02 2a     jp   nz,$2A02
29bb: 06 fe        ld   b,$FE
29bd: dd cb 12 46  bit  0,(ix+$12)
29c1: 20 02        jr   nz,$29C5
29c3: 06 02        ld   b,$02
29c5: dd 7e 14     ld   a,(ix+$14)
29c8: 80           add  a,b
29c9: e6 1e        and  $1E
29cb: dd 77 14     ld   (ix+$14),a
29ce: c3 02 2a     jp   $2A02
29d1: dd 6e 10     ld   l,(ix+$10)
29d4: dd 66 11     ld   h,(ix+$11)
29d7: 7e           ld   a,(hl)
29d8: 07           rlca
29d9: 30 14        jr   nc,$29EF
29db: 07           rlca
29dc: 30 0c        jr   nc,$29EA
29de: 3a 41 c1     ld   a,($C141)
29e1: 0f           rrca
29e2: 38 06        jr   c,$29EA
29e4: 23           inc  hl
29e5: 23           inc  hl
29e6: 23           inc  hl
29e7: c3 d7 29     jp   $29D7
29ea: 23           inc  hl
29eb: 7e           ld   a,(hl)
29ec: 23           inc  hl
29ed: 66           ld   h,(hl)
29ee: 6f           ld   l,a
29ef: 7e           ld   a,(hl)
29f0: dd 77 12     ld   (ix+$12),a
29f3: 23           inc  hl
29f4: 7e           ld   a,(hl)
29f5: dd 77 13     ld   (ix+$13),a
29f8: 23           inc  hl
29f9: dd 75 10     ld   (ix+$10),l
29fc: dd 74 11     ld   (ix+$11),h
29ff: cd 56 2a     call $2A56
2a02: dd 7e 07     ld   a,(ix+$07)
2a05: c6 40        add  a,$40
2a07: dd 77 00     ld   (ix+$00),a
2a0a: cd a0 03     call $03A0
2a0d: dd 7e 14     ld   a,(ix+$14)
2a10: c6 60        add  a,$60
2a12: dd 5e 01     ld   e,(ix+$01)
2a15: dd 56 02     ld   d,(ix+$02)
2a18: dd 6e 04     ld   l,(ix+$04)
2a1b: dd 66 05     ld   h,(ix+$05)
2a1e: 4f           ld   c,a
2a1f: dd 46 03     ld   b,(ix+$03)
2a22: 08           ex   af,af'
2a23: dd 7e 0f     ld   a,(ix+$0f)
2a26: c6 04        add  a,$04
2a28: cf           rst  $08
2a29: dd 7e 14     ld   a,(ix+$14)
2a2c: 07           rlca
2a2d: 5f           ld   e,a
2a2e: 16 00        ld   d,$00
2a30: 21 37 2b     ld   hl,$2B37
2a33: 19           add  hl,de
2a34: 08           ex   af,af'
2a35: 3c           inc  a
2a36: 5e           ld   e,(hl)
2a37: 23           inc  hl
2a38: 56           ld   d,(hl)
2a39: 23           inc  hl
2a3a: 4e           ld   c,(hl)
2a3b: 23           inc  hl
2a3c: 46           ld   b,(hl)
2a3d: dd 6e 01     ld   l,(ix+$01)
2a40: dd 66 02     ld   h,(ix+$02)
2a43: 19           add  hl,de
2a44: eb           ex   de,hl
2a45: dd 6e 04     ld   l,(ix+$04)
2a48: dd 66 05     ld   h,(ix+$05)
2a4b: 09           add  hl,bc
2a4c: 4f           ld   c,a
2a4d: dd 46 03     ld   b,(ix+$03)
2a50: dd 7e 17     ld   a,(ix+$17)
2a53: c3 08 00     jp   $0008
2a56: dd 7e 02     ld   a,(ix+$02)
2a59: fe 90        cp   $90
2a5b: d0           ret  nc
2a5c: dd 7e 15     ld   a,(ix+$15)
2a5f: b7           or   a
2a60: 28 04        jr   z,$2A66
2a62: dd 35 15     dec  (ix+$15)
2a65: c9           ret
2a66: cd fe 32     call $32FE
2a69: 4f           ld   c,a
2a6a: e6 1e        and  $1E
2a6c: dd be 14     cp   (ix+$14)
2a6f: 20 1c        jr   nz,$2A8D
2a71: 6f           ld   l,a
2a72: 26 00        ld   h,$00
2a74: 11 77 2b     ld   de,$2B77
2a77: 19           add  hl,de
2a78: dd 7e 02     ld   a,(ix+$02)
2a7b: 86           add  a,(hl)
2a7c: 5f           ld   e,a
2a7d: 23           inc  hl
2a7e: dd 7e 05     ld   a,(ix+$05)
2a81: 86           add  a,(hl)
2a82: 57           ld   d,a
2a83: cd 92 32     call $3292
2a86: cd 1c 2b     call $2B1C
2a89: dd 77 15     ld   (ix+$15),a
2a8c: c9           ret
2a8d: 3a d6 c0     ld   a,($C0D6)
2a90: e6 07        and  $07
2a92: c0           ret  nz
2a93: 79           ld   a,c
2a94: dd 4e 14     ld   c,(ix+$14)
2a97: cd 60 33     call $3360
2a9a: 4f           ld   c,a
2a9b: dd 96 14     sub  (ix+$14)
2a9e: 81           add  a,c
2a9f: e6 1e        and  $1E
2aa1: dd 77 14     ld   (ix+$14),a
2aa4: c9           ret
2aa5: 34           inc  (hl)
2aa6: d5           push de
2aa7: cd 87 33     call $3387
2aaa: d1           pop  de
2aab: 38 2e        jr   c,$2ADB
2aad: 23           inc  hl
2aae: 4e           ld   c,(hl)
2aaf: 23           inc  hl
2ab0: 7e           ld   a,(hl)
2ab1: dd 77 05     ld   (ix+$05),a
2ab4: dd 36 01 00  ld   (ix+$01),$00
2ab8: dd 36 04 00  ld   (ix+$04),$00
2abc: dd cb 06 fe  set  7,(ix+$06)
2ac0: dd 22 3f c0  ld   ($C03F),ix
2ac4: 06 00        ld   b,$00
2ac6: cb 21        sla  c
2ac8: cb 10        rl   b
2aca: eb           ex   de,hl
2acb: 09           add  hl,bc
2acc: 5e           ld   e,(hl)
2acd: 23           inc  hl
2ace: 56           ld   d,(hl)
2acf: eb           ex   de,hl
2ad0: 7e           ld   a,(hl)
2ad1: dd 77 02     ld   (ix+$02),a
2ad4: 23           inc  hl
2ad5: 7e           ld   a,(hl)
2ad6: dd 77 07     ld   (ix+$07),a
2ad9: 23           inc  hl
2ada: c9           ret
2adb: e1           pop  hl
2adc: 3a 3d c0     ld   a,($C03D)
2adf: c3 cf 04     jp   $04CF
2ae2: dd 2a 3f c0  ld   ix,($C03F)
2ae6: cd 9b 33     call $339B
2ae9: dd 7e 02     ld   a,(ix+$02)
2aec: d6 98        sub  $98
2aee: fe 60        cp   $60
2af0: 30 0b        jr   nc,$2AFD
2af2: e1           pop  hl
2af3: dd 36 06 00  ld   (ix+$06),$00
2af7: cd 31 04     call $0431
2afa: c3 07 2b     jp   $2B07
2afd: dd cb 06 76  bit  6,(ix+$06)
2b01: c8           ret  z
2b02: e1           pop  hl
2b03: dd 36 06 08  ld   (ix+$06),$08
2b07: dd 7e 0f     ld   a,(ix+$0f)
2b0a: c6 04        add  a,$04
2b0c: cd 7a 04     call $047A
2b0f: dd 7e 17     ld   a,(ix+$17)
2b12: b7           or   a
2b13: c4 7a 04     call nz,$047A
2b16: 3a 3d c0     ld   a,($C03D)
2b19: c3 cf 04     jp   $04CF
2b1c: 3a 0a c8     ld   a,($C80A)
2b1f: e6 0c        and  $0C
2b21: 07           rlca
2b22: 07           rlca
2b23: c6 24        add  a,$24
2b25: 47           ld   b,a
2b26: 3a 2c c2     ld   a,($C22C)
2b29: ed 44        neg
2b2b: e6 fe        and  $FE
2b2d: 0f           rrca
2b2e: 90           sub  b
2b2f: 38 03        jr   c,$2B34
2b31: fe 21        cp   $21
2b33: d0           ret  nc
2b34: 3e 20        ld   a,$20
2b36: c9           ret
2b37: 00           nop
2b38: 08           ex   af,af'
2b39: 00           nop
2b3a: 00           nop
2b3b: 00           nop
2b3c: 08           ex   af,af'
2b3d: 00           nop
2b3e: 04           inc  b
2b3f: 00           nop
2b40: 04           inc  b
2b41: 00           nop
2b42: 04           inc  b
2b43: 00           nop
2b44: 04           inc  b
2b45: 00           nop
2b46: 08           ex   af,af'
2b47: 00           nop
2b48: 00           nop
2b49: 00           nop
2b4a: 08           ex   af,af'
2b4b: 00           nop
2b4c: fc 00 08     call m,$0800
2b4f: 00           nop
2b50: fc 00 04     call m,$0400
2b53: 00           nop
2b54: f8           ret  m
2b55: 00           nop
2b56: 04           inc  b
2b57: 00           nop
2b58: f8           ret  m
2b59: 00           nop
2b5a: 00           nop
2b5b: 00           nop
2b5c: f8           ret  m
2b5d: 00           nop
2b5e: fc 00 fc     call m,$FC00
2b61: 00           nop
2b62: fc 00 fc     call m,$FC00
2b65: 00           nop
2b66: f8           ret  m
2b67: 00           nop
2b68: 00           nop
2b69: 00           nop
2b6a: f8           ret  m
2b6b: 00           nop
2b6c: 04           inc  b
2b6d: 00           nop
2b6e: f8           ret  m
2b6f: 00           nop
2b70: 04           inc  b
2b71: 00           nop
2b72: fc 00 08     call m,$0800
2b75: 00           nop
2b76: fc 09 00     call m,$0009
2b79: 08           ex   af,af'
2b7a: 04           inc  b
2b7b: 07           rlca
2b7c: 07           rlca
2b7d: 04           inc  b
2b7e: 08           ex   af,af'
2b7f: 00           nop
2b80: 09           add  hl,bc
2b81: fc 08 f9     call m,$F908
2b84: 07           rlca
2b85: f8           ret  m
2b86: 04           inc  b
2b87: f7           rst  $30
2b88: 00           nop
2b89: f8           ret  m
2b8a: fc f9 f9     call m,$F9F9
2b8d: fc f8 00     call m,$00F8
2b90: f7           rst  $30
2b91: 04           inc  b
2b92: f8           ret  m
2b93: 07           rlca
2b94: f9           ld   sp,hl
2b95: 08           ex   af,af'
2b96: fc 11 10     call m,$1011
2b99: 2d           dec  l
2b9a: cd a5 2a     call $2AA5
2b9d: dd 36 03 46  ld   (ix+$03),$46
2ba1: 11 95 34     ld   de,$3495
2ba4: dd 73 08     ld   (ix+$08),e
2ba7: dd 72 09     ld   (ix+$09),d
2baa: dd 36 0b 04  ld   (ix+$0b),$04
2bae: dd 36 0c 05  ld   (ix+$0c),$05
2bb2: dd 36 0d 03  ld   (ix+$0d),$03
2bb6: dd 36 0e 03  ld   (ix+$0e),$03
2bba: 11 e6 2c     ld   de,$2CE6
2bbd: dd 36 14 10  ld   (ix+$14),$10
2bc1: dd 73 15     ld   (ix+$15),e
2bc4: dd 72 16     ld   (ix+$16),d
2bc7: dd 36 17 00  ld   (ix+$17),$00
2bcb: dd 36 18 18  ld   (ix+$18),$18
2bcf: dd 36 1c 00  ld   (ix+$1c),$00
2bd3: dd 36 1d 19  ld   (ix+$1d),$19
2bd7: dd 36 1e 00  ld   (ix+$1e),$00
2bdb: c3 11 2c     jp   $2C11
2bde: 21 3e c0     ld   hl,$C03E
2be1: cb 46        bit  0,(hl)
2be3: 28 b2        jr   z,$2B97
2be5: cd e2 2a     call $2AE2
2be8: dd 35 13     dec  (ix+$13)
2beb: 28 1e        jr   z,$2C0B
2bed: dd 7e 12     ld   a,(ix+$12)
2bf0: dd be 07     cp   (ix+$07)
2bf3: 28 2c        jr   z,$2C21
2bf5: 3a d6 c0     ld   a,($C0D6)
2bf8: e6 03        and  $03
2bfa: 20 25        jr   nz,$2C21
2bfc: dd 4e 07     ld   c,(ix+$07)
2bff: dd 7e 12     ld   a,(ix+$12)
2c02: cd 60 33     call $3360
2c05: dd 77 07     ld   (ix+$07),a
2c08: c3 21 2c     jp   $2C21
2c0b: dd 6e 10     ld   l,(ix+$10)
2c0e: dd 66 11     ld   h,(ix+$11)
2c11: 7e           ld   a,(hl)
2c12: dd 77 12     ld   (ix+$12),a
2c15: 23           inc  hl
2c16: 7e           ld   a,(hl)
2c17: dd 77 13     ld   (ix+$13),a
2c1a: 23           inc  hl
2c1b: dd 75 10     ld   (ix+$10),l
2c1e: dd 74 11     ld   (ix+$11),h
2c21: cd b6 33     call $33B6
2c24: dd 7e 18     ld   a,(ix+$18)
2c27: b7           or   a
2c28: 28 06        jr   z,$2C30
2c2a: dd 35 18     dec  (ix+$18)
2c2d: c3 65 2c     jp   $2C65
2c30: cd fe 32     call $32FE
2c33: 4f           ld   c,a
2c34: e6 1e        and  $1E
2c36: dd be 14     cp   (ix+$14)
2c39: 20 12        jr   nz,$2C4D
2c3b: dd 5e 02     ld   e,(ix+$02)
2c3e: dd 56 05     ld   d,(ix+$05)
2c41: cd 92 32     call $3292
2c44: cd 1c 2b     call $2B1C
2c47: dd 77 18     ld   (ix+$18),a
2c4a: c3 65 2c     jp   $2C65
2c4d: 3a d6 c0     ld   a,($C0D6)
2c50: e6 07        and  $07
2c52: 20 11        jr   nz,$2C65
2c54: 79           ld   a,c
2c55: dd 4e 14     ld   c,(ix+$14)
2c58: cd 60 33     call $3360
2c5b: 4f           ld   c,a
2c5c: dd 96 14     sub  (ix+$14)
2c5f: 81           add  a,c
2c60: e6 1e        and  $1E
2c62: dd 77 14     ld   (ix+$14),a
2c65: dd 5e 01     ld   e,(ix+$01)
2c68: dd 56 02     ld   d,(ix+$02)
2c6b: dd 6e 04     ld   l,(ix+$04)
2c6e: dd 66 05     ld   h,(ix+$05)
2c71: dd 7e 14     ld   a,(ix+$14)
2c74: 0f           rrca
2c75: c6 d8        add  a,$D8
2c77: 4f           ld   c,a
2c78: 06 02        ld   b,$02
2c7a: dd 7e 0f     ld   a,(ix+$0f)
2c7d: c6 04        add  a,$04
2c7f: cf           rst  $08
2c80: dd 7e 07     ld   a,(ix+$07)
2c83: e6 1c        and  $1C
2c85: 0f           rrca
2c86: 5f           ld   e,a
2c87: 16 00        ld   d,$00
2c89: dd 6e 15     ld   l,(ix+$15)
2c8c: dd 66 16     ld   h,(ix+$16)
2c8f: 19           add  hl,de
2c90: 5e           ld   e,(hl)
2c91: 23           inc  hl
2c92: 56           ld   d,(hl)
2c93: eb           ex   de,hl
2c94: 7e           ld   a,(hl)
2c95: 5f           ld   e,a
2c96: 3a d6 c0     ld   a,($C0D6)
2c99: e6 04        and  $04
2c9b: 7b           ld   a,e
2c9c: 28 02        jr   z,$2CA0
2c9e: c6 18        add  a,$18
2ca0: 23           inc  hl
2ca1: 5e           ld   e,(hl)
2ca2: 23           inc  hl
2ca3: 56           ld   d,(hl)
2ca4: 23           inc  hl
2ca5: 4e           ld   c,(hl)
2ca6: 23           inc  hl
2ca7: 46           ld   b,(hl)
2ca8: e5           push hl
2ca9: dd 6e 01     ld   l,(ix+$01)
2cac: dd 66 02     ld   h,(ix+$02)
2caf: 19           add  hl,de
2cb0: eb           ex   de,hl
2cb1: dd 6e 04     ld   l,(ix+$04)
2cb4: dd 66 05     ld   h,(ix+$05)
2cb7: 09           add  hl,bc
2cb8: 4f           ld   c,a
2cb9: dd 46 03     ld   b,(ix+$03)
2cbc: 08           ex   af,af'
2cbd: dd 7e 0f     ld   a,(ix+$0f)
2cc0: cf           rst  $08
2cc1: e1           pop  hl
2cc2: 08           ex   af,af'
2cc3: 3c           inc  a
2cc4: 23           inc  hl
2cc5: 5e           ld   e,(hl)
2cc6: 23           inc  hl
2cc7: 56           ld   d,(hl)
2cc8: 23           inc  hl
2cc9: 4e           ld   c,(hl)
2cca: 23           inc  hl
2ccb: 46           ld   b,(hl)
2ccc: dd 6e 01     ld   l,(ix+$01)
2ccf: dd 66 02     ld   h,(ix+$02)
2cd2: 19           add  hl,de
2cd3: eb           ex   de,hl
2cd4: dd 6e 04     ld   l,(ix+$04)
2cd7: dd 66 05     ld   h,(ix+$05)
2cda: 09           add  hl,bc
2cdb: 4f           ld   c,a
2cdc: dd 46 03     ld   b,(ix+$03)
2cdf: dd 7e 0f     ld   a,(ix+$0f)
2ce2: 3c           inc  a
2ce3: c3 08 00     jp   $0008
2ce6: f6 2c        or   $2C
2ce8: ff           rst  $38
2ce9: 2c           inc  l
2cea: ff           rst  $38
2ceb: 2c           inc  l
2cec: 07           rlca
2ced: 2d           dec  l
2cee: 07           rlca
2cef: 2d           dec  l
2cf0: 10 2d        djnz $2D1F
2cf2: 10 2d        djnz $2D21
2cf4: 10 2d        djnz $2D23
2cf6: 00           nop
2cf7: 00           nop
2cf8: 04           inc  b
2cf9: 00           nop
2cfa: 00           nop
2cfb: 00           nop
2cfc: fc 00 00     call m,$0000
2cff: 00           nop
2d00: 00           nop
2d01: 00           nop
2d02: fc 00 00     call m,$0000
2d05: 00           nop
2d06: 04           inc  b
2d07: 04           inc  b
2d08: 00           nop
2d09: 04           inc  b
2d0a: 00           nop
2d0b: 00           nop
2d0c: 00           nop
2d0d: fc 00 00     call m,$0000
2d10: 14           inc  d
2d11: 2d           dec  l
2d12: 1e 2d        ld   e,$2D
2d14: 97           sub  a
2d15: 10 10        djnz $2D27
2d17: 00           nop
2d18: 10 00        djnz $2D1A
2d1a: 10 00        djnz $2D1C
2d1c: 10 00        djnz $2D1E
2d1e: f9           ld   sp,hl
2d1f: 00           nop
2d20: 00           nop
2d21: 00           nop
2d22: 00           nop
2d23: 00           nop
2d24: 00           nop
2d25: 00           nop
2d26: 00           nop
2d27: 00           nop
2d28: 00           nop
2d29: 00           nop
2d2a: 00           nop
2d2b: 00           nop
2d2c: 00           nop
2d2d: 00           nop
2d2e: 00           nop
2d2f: 00           nop
2d30: 3a 3f c0     ld   a,($C03F)
2d33: f6 01        or   $01
2d35: 32 3e c0     ld   ($C03E),a
2d38: cd 87 33     call $3387
2d3b: 3a 3d c0     ld   a,($C03D)
2d3e: da cf 04     jp   c,$04CF
2d41: dd 36 1d 13  ld   (ix+$1d),$13
2d45: dd 36 1e 00  ld   (ix+$1e),$00
2d49: 3a 3e c0     ld   a,($C03E)
2d4c: 07           rlca
2d4d: da 41 2e     jp   c,$2E41
2d50: 3a 40 c0     ld   a,($C040)
2d53: dd 77 05     ld   (ix+$05),a
2d56: dd 36 02 94  ld   (ix+$02),$94
2d5a: dd 36 10 00  ld   (ix+$10),$00
2d5e: dd 36 01 00  ld   (ix+$01),$00
2d62: dd 36 04 00  ld   (ix+$04),$00
2d66: dd 36 03 08  ld   (ix+$03),$08
2d6a: dd cb 06 fe  set  7,(ix+$06)
2d6e: dd 36 07 00  ld   (ix+$07),$00
2d72: dd 36 0b 04  ld   (ix+$0b),$04
2d76: dd 36 0c 04  ld   (ix+$0c),$04
2d7a: dd 36 0d 04  ld   (ix+$0d),$04
2d7e: dd 36 0e 04  ld   (ix+$0e),$04
2d82: dd 36 00 31  ld   (ix+$00),$31
2d86: dd 36 1c ff  ld   (ix+$1c),$FF
2d8a: dd 22 3f c0  ld   ($C03F),ix
2d8e: c3 0f 2e     jp   $2E0F
2d91: 3a 3e c0     ld   a,($C03E)
2d94: b7           or   a
2d95: 28 99        jr   z,$2D30
2d97: 07           rlca
2d98: 30 19        jr   nc,$2DB3
2d9a: cd e2 2a     call $2AE2
2d9d: 3a d6 c0     ld   a,($C0D6)
2da0: e6 03        and  $03
2da2: 20 09        jr   nz,$2DAD
2da4: dd 7e 15     ld   a,(ix+$15)
2da7: b7           or   a
2da8: 28 03        jr   z,$2DAD
2daa: dd 35 15     dec  (ix+$15)
2dad: cd 56 2a     call $2A56
2db0: c3 0d 2a     jp   $2A0D
2db3: cd e2 2a     call $2AE2
2db6: 3a d6 c0     ld   a,($C0D6)
2db9: 3c           inc  a
2dba: e6 03        and  $03
2dbc: 20 51        jr   nz,$2E0F
2dbe: cd fe 32     call $32FE
2dc1: 4f           ld   c,a
2dc2: e6 1e        and  $1E
2dc4: dd be 07     cp   (ix+$07)
2dc7: 28 14        jr   z,$2DDD
2dc9: 79           ld   a,c
2dca: dd 4e 07     ld   c,(ix+$07)
2dcd: cd 60 33     call $3360
2dd0: 4f           ld   c,a
2dd1: dd 96 07     sub  (ix+$07)
2dd4: 81           add  a,c
2dd5: e6 1e        and  $1E
2dd7: dd 77 07     ld   (ix+$07),a
2dda: c3 0f 2e     jp   $2E0F
2ddd: dd 7e 10     ld   a,(ix+$10)
2de0: b7           or   a
2de1: 28 06        jr   z,$2DE9
2de3: dd 35 10     dec  (ix+$10)
2de6: c3 0f 2e     jp   $2E0F
2de9: dd 5e 07     ld   e,(ix+$07)
2dec: 16 00        ld   d,$00
2dee: 21 77 2b     ld   hl,$2B77
2df1: 19           add  hl,de
2df2: 5e           ld   e,(hl)
2df3: 23           inc  hl
2df4: 56           ld   d,(hl)
2df5: dd 7e 02     ld   a,(ix+$02)
2df8: 83           add  a,e
2df9: 5f           ld   e,a
2dfa: dd 7e 05     ld   a,(ix+$05)
2dfd: 82           add  a,d
2dfe: 57           ld   d,a
2dff: 79           ld   a,c
2e00: cd 92 32     call $3292
2e03: cd 1c 2b     call $2B1C
2e06: 0f           rrca
2e07: 0f           rrca
2e08: d6 02        sub  $02
2e0a: e6 3f        and  $3F
2e0c: dd 77 10     ld   (ix+$10),a
2e0f: cd 02 04     call $0402
2e12: dd 7e 07     ld   a,(ix+$07)
2e15: 5f           ld   e,a
2e16: 0f           rrca
2e17: c6 98        add  a,$98
2e19: cb 03        rlc  e
2e1b: 16 00        ld   d,$00
2e1d: 21 91 2e     ld   hl,$2E91
2e20: 19           add  hl,de
2e21: 5e           ld   e,(hl)
2e22: 23           inc  hl
2e23: 56           ld   d,(hl)
2e24: 23           inc  hl
2e25: 4e           ld   c,(hl)
2e26: 23           inc  hl
2e27: 46           ld   b,(hl)
2e28: dd 6e 01     ld   l,(ix+$01)
2e2b: dd 66 02     ld   h,(ix+$02)
2e2e: 19           add  hl,de
2e2f: eb           ex   de,hl
2e30: dd 6e 04     ld   l,(ix+$04)
2e33: dd 66 05     ld   h,(ix+$05)
2e36: 09           add  hl,bc
2e37: 4f           ld   c,a
2e38: 06 08        ld   b,$08
2e3a: dd 7e 0f     ld   a,(ix+$0f)
2e3d: 3c           inc  a
2e3e: c3 08 00     jp   $0008
2e41: dd 36 1c 00  ld   (ix+$1c),$00
2e45: 3a 40 c0     ld   a,($C040)
2e48: dd 77 05     ld   (ix+$05),a
2e4b: fe 3c        cp   $3C
2e4d: 3e 08        ld   a,$08
2e4f: 38 02        jr   c,$2E53
2e51: 3e 18        ld   a,$18
2e53: dd 77 14     ld   (ix+$14),a
2e56: dd 36 02 94  ld   (ix+$02),$94
2e5a: dd 36 01 00  ld   (ix+$01),$00
2e5e: dd 36 04 00  ld   (ix+$04),$00
2e62: dd 36 03 4a  ld   (ix+$03),$4A
2e66: dd cb 06 fe  set  7,(ix+$06)
2e6a: dd 36 0b 04  ld   (ix+$0b),$04
2e6e: dd 36 0c 06  ld   (ix+$0c),$06
2e72: dd 36 0d 04  ld   (ix+$0d),$04
2e76: dd 36 0e 04  ld   (ix+$0e),$04
2e7a: dd 7e 0f     ld   a,(ix+$0f)
2e7d: dd 77 17     ld   (ix+$17),a
2e80: dd 22 3f c0  ld   ($C03F),ix
2e84: 3a 3d c0     ld   a,($C03D)
2e87: e6 03        and  $03
2e89: 07           rlca
2e8a: 07           rlca
2e8b: 07           rlca
2e8c: 07           rlca
2e8d: dd 77 15     ld   (ix+$15),a
2e90: c9           ret
2e91: 00           nop
2e92: 05           dec  b
2e93: 00           nop
2e94: 00           nop
2e95: 00           nop
2e96: 04           inc  b
2e97: 80           add  a,b
2e98: 01 00 03     ld   bc,$0300
2e9b: 00           nop
2e9c: 03           inc  bc
2e9d: 80           add  a,b
2e9e: 01 00 04     ld   bc,$0400
2ea1: 00           nop
2ea2: 00           nop
2ea3: 00           nop
2ea4: 05           dec  b
2ea5: 80           add  a,b
2ea6: fe 00        cp   $00
2ea8: 04           inc  b
2ea9: 00           nop
2eaa: fd           db   $fd
2eab: 00           nop
2eac: 03           inc  bc
2ead: 80           add  a,b
2eae: fc 00 02     call m,$0200
2eb1: 00           nop
2eb2: fb           ei
2eb3: 00           nop
2eb4: 00           nop
2eb5: 00           nop
2eb6: fc 00 fe     call m,$FE00
2eb9: 00           nop
2eba: fd           db   $fd
2ebb: 00           nop
2ebc: fd           db   $fd
2ebd: 00           nop
2ebe: fe 80        cp   $80
2ec0: fb           ei
2ec1: 00           nop
2ec2: 00           nop
2ec3: 80           add  a,b
2ec4: fa 80 02     jp   m,$0280
2ec7: 80           add  a,b
2ec8: fb           ei
2ec9: 00           nop
2eca: 03           inc  bc
2ecb: 00           nop
2ecc: fd           db   $fd
2ecd: 00           nop
2ece: 04           inc  b
2ecf: 00           nop
2ed0: fe 34        cp   $34
2ed2: cd 87 33     call $3387
2ed5: 3a 3d c0     ld   a,($C03D)
2ed8: da cf 04     jp   c,$04CF
2edb: 11 47 00     ld   de,$0047
2ede: 21 98 c1     ld   hl,$C198
2ee1: 19           add  hl,de
2ee2: 7e           ld   a,(hl)
2ee3: b7           or   a
2ee4: ca eb 2e     jp   z,$2EEB
2ee7: d3 00        out  ($00),a
2ee9: d3 01        out  ($01),a
2eeb: dd e5        push ix
2eed: e1           pop  hl
2eee: 23           inc  hl
2eef: 36 00        ld   (hl),$00
2ef1: 23           inc  hl
2ef2: 36 a0        ld   (hl),$A0
2ef4: 23           inc  hl
2ef5: 36 02        ld   (hl),$02
2ef7: 23           inc  hl
2ef8: 36 00        ld   (hl),$00
2efa: 23           inc  hl
2efb: 3a 40 c0     ld   a,($C040)
2efe: 77           ld   (hl),a
2eff: 23           inc  hl
2f00: cb fe        set  7,(hl)
2f02: 23           inc  hl
2f03: 23           inc  hl
2f04: 11 95 34     ld   de,$3495
2f07: 73           ld   (hl),e
2f08: 23           inc  hl
2f09: 72           ld   (hl),d
2f0a: 23           inc  hl
2f0b: 36 00        ld   (hl),$00
2f0d: 23           inc  hl
2f0e: 36 0c        ld   (hl),$0C
2f10: 23           inc  hl
2f11: 36 0c        ld   (hl),$0C
2f13: 23           inc  hl
2f14: 36 0a        ld   (hl),$0A
2f16: 23           inc  hl
2f17: 36 0c        ld   (hl),$0C
2f19: 23           inc  hl
2f1a: 23           inc  hl
2f1b: 3a 3d c0     ld   a,($C03D)
2f1e: e6 01        and  $01
2f20: 07           rlca
2f21: 07           rlca
2f22: 07           rlca
2f23: 07           rlca
2f24: c6 6c        add  a,$6C
2f26: 77           ld   (hl),a
2f27: 23           inc  hl
2f28: 36 00        ld   (hl),$00
2f2a: 23           inc  hl
2f2b: 36 00        ld   (hl),$00
2f2d: 23           inc  hl
2f2e: 36 00        ld   (hl),$00
2f30: dd 36 1c 00  ld   (ix+$1c),$00
2f34: dd 36 1d 00  ld   (ix+$1d),$00
2f38: dd 36 1e 07  ld   (ix+$1e),$07
2f3c: 3a 3f c0     ld   a,($C03F)
2f3f: dd 22 3f c0  ld   ($C03F),ix
2f43: 07           rlca
2f44: 6f           ld   l,a
2f45: 26 00        ld   h,$00
2f47: 11 c9 31     ld   de,$31C9
2f4a: 19           add  hl,de
2f4b: 5e           ld   e,(hl)
2f4c: 23           inc  hl
2f4d: 56           ld   d,(hl)
2f4e: eb           ex   de,hl
2f4f: c3 ad 30     jp   $30AD
2f52: 21 3e c0     ld   hl,$C03E
2f55: cb 46        bit  0,(hl)
2f57: ca d1 2e     jp   z,$2ED1
2f5a: dd 2a 3f c0  ld   ix,($C03F)
2f5e: cd 9b 33     call $339B
2f61: dd cb 06 6e  bit  5,(ix+$06)
2f65: c2 9a 2f     jp   nz,$2F9A
2f68: dd cb 06 76  bit  6,(ix+$06)
2f6c: 28 2c        jr   z,$2F9A
2f6e: 3e 0c        ld   a,$0C
2f70: cd 15 08     call $0815
2f73: 11 17 00     ld   de,$0017
2f76: cd 93 03     call $0393
2f79: dd cb 06 b6  res  6,(ix+$06)
2f7d: dd 36 03 0a  ld   (ix+$03),$0A
2f81: dd 34 0a     inc  (ix+$0a)
2f84: dd 7e 0a     ld   a,(ix+$0a)
2f87: fe 14        cp   $14
2f89: 38 0f        jr   c,$2F9A
2f8b: dd cb 06 ee  set  5,(ix+$06)
2f8f: dd 36 18 00  ld   (ix+$18),$00
2f93: dd cb 06 de  set  3,(ix+$06)
2f97: c3 c9 30     jp   $30C9
2f9a: dd 7e 02     ld   a,(ix+$02)
2f9d: c6 14        add  a,$14
2f9f: fe fc        cp   $FC
2fa1: 38 16        jr   c,$2FB9
2fa3: 3a 3d c0     ld   a,($C03D)
2fa6: cd cf 04     call $04CF
2fa9: dd 36 06 00  ld   (ix+$06),$00
2fad: dd 7e 10     ld   a,(ix+$10)
2fb0: 06 10        ld   b,$10
2fb2: cd 7a 04     call $047A
2fb5: 3c           inc  a
2fb6: 10 fa        djnz $2FB2
2fb8: c9           ret
2fb9: dd cb 06 6e  bit  5,(ix+$06)
2fbd: c2 c9 30     jp   nz,$30C9
2fc0: dd 7e 18     ld   a,(ix+$18)
2fc3: b7           or   a
2fc4: c4 b6 33     call nz,$33B6
2fc7: cd fe 32     call $32FE
2fca: 4f           ld   c,a
2fcb: dd e5        push ix
2fcd: e1           pop  hl
2fce: 11 11 00     ld   de,$0011
2fd1: 19           add  hl,de
2fd2: 3a d6 c0     ld   a,($C0D6)
2fd5: 57           ld   d,a
2fd6: e6 06        and  $06
2fd8: ca 52 30     jp   z,$3052
2fdb: 0f           rrca
2fdc: 47           ld   b,a
2fdd: dd 7e 02     ld   a,(ix+$02)
2fe0: d6 06        sub  $06
2fe2: 5f           ld   e,a
2fe3: 79           ld   a,c
2fe4: 10 13        djnz $2FF9
2fe6: e6 1e        and  $1E
2fe8: be           cp   (hl)
2fe9: 20 5a        jr   nz,$3045
2feb: 7a           ld   a,d
2fec: e6 39        and  $39
2fee: 20 62        jr   nz,$3052
2ff0: dd 7e 05     ld   a,(ix+$05)
2ff3: d6 01        sub  $01
2ff5: 57           ld   d,a
2ff6: c3 2c 30     jp   $302C
2ff9: 23           inc  hl
2ffa: 10 19        djnz $3015
2ffc: 3d           dec  a
2ffd: e6 1f        and  $1F
2fff: 4f           ld   c,a
3000: e6 1e        and  $1E
3002: be           cp   (hl)
3003: 20 40        jr   nz,$3045
3005: 7a           ld   a,d
3006: e6 79        and  $79
3008: fe 20        cp   $20
300a: 20 46        jr   nz,$3052
300c: dd 7e 05     ld   a,(ix+$05)
300f: d6 06        sub  $06
3011: 57           ld   d,a
3012: c3 2c 30     jp   $302C
3015: 23           inc  hl
3016: 3c           inc  a
3017: e6 1f        and  $1F
3019: 4f           ld   c,a
301a: e6 1e        and  $1E
301c: be           cp   (hl)
301d: 20 26        jr   nz,$3045
301f: 7a           ld   a,d
3020: e6 79        and  $79
3022: fe 60        cp   $60
3024: 20 2c        jr   nz,$3052
3026: dd 7e 05     ld   a,(ix+$05)
3029: c6 05        add  a,$05
302b: 57           ld   d,a
302c: cd 92 32     call $3292
302f: 38 21        jr   c,$3052
3031: 3a 43 c2     ld   a,($C243)
3034: 0f           rrca
3035: 0f           rrca
3036: 79           ld   a,c
3037: 3c           inc  a
3038: 30 02        jr   nc,$303C
303a: d6 02        sub  $02
303c: e6 1f        and  $1F
303e: 4f           ld   c,a
303f: cd 92 32     call $3292
3042: c3 52 30     jp   $3052
3045: 79           ld   a,c
3046: 4e           ld   c,(hl)
3047: e5           push hl
3048: cd 60 33     call $3360
304b: e1           pop  hl
304c: 4f           ld   c,a
304d: 96           sub  (hl)
304e: 81           add  a,c
304f: e6 1e        and  $1E
3051: 77           ld   (hl),a
3052: dd 7e 0f     ld   a,(ix+$0f)
3055: dd 6e 01     ld   l,(ix+$01)
3058: dd 66 02     ld   h,(ix+$02)
305b: 11 00 fc     ld   de,$FC00
305e: 19           add  hl,de
305f: eb           ex   de,hl
3060: dd 6e 04     ld   l,(ix+$04)
3063: dd 66 05     ld   h,(ix+$05)
3066: 01 00 ff     ld   bc,$FF00
3069: 09           add  hl,bc
306a: 47           ld   b,a
306b: dd 7e 11     ld   a,(ix+$11)
306e: 0f           rrca
306f: c6 d8        add  a,$D8
3071: 4f           ld   c,a
3072: 78           ld   a,b
3073: 06 02        ld   b,$02
3075: f5           push af
3076: e5           push hl
3077: d5           push de
3078: cf           rst  $08
3079: d1           pop  de
307a: e1           pop  hl
307b: 01 00 fb     ld   bc,$FB00
307e: 09           add  hl,bc
307f: c1           pop  bc
3080: 04           inc  b
3081: dd 7e 12     ld   a,(ix+$12)
3084: 0f           rrca
3085: c6 d8        add  a,$D8
3087: 4f           ld   c,a
3088: 78           ld   a,b
3089: 06 02        ld   b,$02
308b: f5           push af
308c: e5           push hl
308d: d5           push de
308e: cf           rst  $08
308f: d1           pop  de
3090: e1           pop  hl
3091: 01 00 0a     ld   bc,$0A00
3094: 09           add  hl,bc
3095: c1           pop  bc
3096: 04           inc  b
3097: dd 7e 13     ld   a,(ix+$13)
309a: 0f           rrca
309b: c6 d8        add  a,$D8
309d: 4f           ld   c,a
309e: 78           ld   a,b
309f: 06 02        ld   b,$02
30a1: cf           rst  $08
30a2: dd 35 19     dec  (ix+$19)
30a5: 20 22        jr   nz,$30C9
30a7: dd 6e 16     ld   l,(ix+$16)
30aa: dd 66 17     ld   h,(ix+$17)
30ad: 7e           ld   a,(hl)
30ae: e6 03        and  $03
30b0: dd 77 18     ld   (ix+$18),a
30b3: e6 01        and  $01
30b5: 07           rlca
30b6: 07           rlca
30b7: 07           rlca
30b8: 07           rlca
30b9: dd 77 07     ld   (ix+$07),a
30bc: 7e           ld   a,(hl)
30bd: e6 fc        and  $FC
30bf: dd 77 19     ld   (ix+$19),a
30c2: 23           inc  hl
30c3: dd 75 16     ld   (ix+$16),l
30c6: dd 74 17     ld   (ix+$17),h
30c9: dd cb 06 5e  bit  3,(ix+$06)
30cd: 28 04        jr   z,$30D3
30cf: dd 36 03 02  ld   (ix+$03),$02
30d3: fd 21 a9 31  ld   iy,$31A9
30d7: dd 7e 18     ld   a,(ix+$18)
30da: b7           or   a
30db: 28 0b        jr   z,$30E8
30dd: 3a d6 c0     ld   a,($C0D6)
30e0: e6 04        and  $04
30e2: 28 04        jr   z,$30E8
30e4: fd 21 b9 31  ld   iy,$31B9
30e8: dd 6e 01     ld   l,(ix+$01)
30eb: dd 66 02     ld   h,(ix+$02)
30ee: e5           push hl
30ef: 11 00 08     ld   de,$0800
30f2: 19           add  hl,de
30f3: dd 75 01     ld   (ix+$01),l
30f6: dd 74 02     ld   (ix+$02),h
30f9: dd 6e 04     ld   l,(ix+$04)
30fc: dd 66 05     ld   h,(ix+$05)
30ff: e5           push hl
3100: 11 00 f8     ld   de,$F800
3103: 19           add  hl,de
3104: dd 75 04     ld   (ix+$04),l
3107: dd 74 05     ld   (ix+$05),h
310a: dd 7e 0f     ld   a,(ix+$0f)
310d: f5           push af
310e: dd 7e 10     ld   a,(ix+$10)
3111: dd 77 0f     ld   (ix+$0f),a
3114: cd 9e 1b     call $1B9E
3117: dd 6e 04     ld   l,(ix+$04)
311a: dd 66 05     ld   h,(ix+$05)
311d: 11 00 10     ld   de,$1000
3120: 19           add  hl,de
3121: dd 75 04     ld   (ix+$04),l
3124: dd 74 05     ld   (ix+$05),h
3127: 11 04 00     ld   de,$0004
312a: fd 19        add  iy,de
312c: dd 7e 0f     ld   a,(ix+$0f)
312f: 83           add  a,e
3130: dd 77 0f     ld   (ix+$0f),a
3133: cd 9e 1b     call $1B9E
3136: dd 6e 01     ld   l,(ix+$01)
3139: dd 66 02     ld   h,(ix+$02)
313c: 11 00 f0     ld   de,$F000
313f: 19           add  hl,de
3140: dd 75 01     ld   (ix+$01),l
3143: dd 74 02     ld   (ix+$02),h
3146: dd 6e 04     ld   l,(ix+$04)
3149: dd 66 05     ld   h,(ix+$05)
314c: 19           add  hl,de
314d: dd 75 04     ld   (ix+$04),l
3150: dd 74 05     ld   (ix+$05),h
3153: 11 04 00     ld   de,$0004
3156: fd 19        add  iy,de
3158: dd 7e 0f     ld   a,(ix+$0f)
315b: 83           add  a,e
315c: dd 77 0f     ld   (ix+$0f),a
315f: cd 9e 1b     call $1B9E
3162: dd 6e 04     ld   l,(ix+$04)
3165: dd 66 05     ld   h,(ix+$05)
3168: 11 00 10     ld   de,$1000
316b: 19           add  hl,de
316c: dd 75 04     ld   (ix+$04),l
316f: dd 74 05     ld   (ix+$05),h
3172: 11 04 00     ld   de,$0004
3175: fd 19        add  iy,de
3177: dd 7e 0f     ld   a,(ix+$0f)
317a: 83           add  a,e
317b: dd 77 0f     ld   (ix+$0f),a
317e: cd 9e 1b     call $1B9E
3181: f1           pop  af
3182: dd 77 0f     ld   (ix+$0f),a
3185: e1           pop  hl
3186: dd 75 04     ld   (ix+$04),l
3189: dd 74 05     ld   (ix+$05),h
318c: e1           pop  hl
318d: dd 75 01     ld   (ix+$01),l
3190: dd 74 02     ld   (ix+$02),h
3193: dd 36 03 02  ld   (ix+$03),$02
3197: dd 7e 06     ld   a,(ix+$06)
319a: e6 28        and  $28
319c: c8           ret  z
319d: dd 36 03 08  ld   (ix+$03),$08
31a1: e6 08        and  $08
31a3: c8           ret  z
31a4: dd 36 03 0e  ld   (ix+$03),$0E
31a8: c9           ret
31a9: c0           ret  nz
31aa: c1           pop  bc
31ab: c4 c5 c2     call nz,$C2C5
31ae: c3 c6 c7     jp   $C7C6
31b1: c8           ret  z
31b2: c9           ret
31b3: cc cd ca     call z,$CACD
31b6: cb ce        set  1,(hl)
31b8: cf           rst  $08
31b9: d0           ret  nc
31ba: c1           pop  bc
31bb: d1           pop  de
31bc: c5           push bc
31bd: c2 d4 c6     jp   nz,$C6D4
31c0: d5           push de
31c1: d2 c9 d3     jp   nc,$D3C9
31c4: cd ca d6     call $D6CA
31c7: ce d7        adc  a,$D7
31c9: d1           pop  de
31ca: 31 dd 31     ld   sp,$31DD
31cd: e9           jp   (hl)
31ce: 31 f6 31     ld   sp,$31F6
31d1: a1           and  c
31d2: 20 52        jr   nz,$3226
31d4: 20 51        jr   nz,$3227
31d6: 92           sub  d
31d7: 40           ld   b,b
31d8: 72           ld   (hl),d
31d9: 61           ld   h,c
31da: 40           ld   b,b
31db: f1           pop  af
31dc: f1           pop  af
31dd: 61           ld   h,c
31de: 40           ld   b,b
31df: 92           sub  d
31e0: 31 52 40     ld   sp,$4052
31e3: 41           ld   b,c
31e4: 82           add  a,d
31e5: 20 22        jr   nz,$3209
31e7: f1           pop  af
31e8: f1           pop  af
31e9: 91           sub  c
31ea: 20 92        jr   nz,$317E
31ec: 40           ld   b,b
31ed: 22 21 10     ld   ($1021),hl
31f0: 52           ld   d,d
31f1: 20 32        jr   nz,$3225
31f3: 80           add  a,b
31f4: f1           pop  af
31f5: f1           pop  af
31f6: 3c           inc  a
31f7: 32 3e c0     ld   ($C03E),a
31fa: 3a 2c c2     ld   a,($C22C)
31fd: e6 f0        and  $F0
31ff: 0f           rrca
3200: 0f           rrca
3201: 0f           rrca
3202: 0f           rrca
3203: 4f           ld   c,a
3204: 3a 0a c8     ld   a,($C80A)
3207: e6 0c        and  $0C
3209: 0f           rrca
320a: 0f           rrca
320b: 81           add  a,c
320c: 11 10 00     ld   de,$0010
320f: 21 95 35     ld   hl,$3595
3212: fe 04        cp   $04
3214: 38 03        jr   c,$3219
3216: 21 b5 35     ld   hl,$35B5
3219: dd 36 00 00  ld   (ix+$00),$00
321d: dd 36 03 0e  ld   (ix+$03),$0E
3221: dd 36 06 00  ld   (ix+$06),$00
3225: dd 75 08     ld   (ix+$08),l
3228: dd 74 09     ld   (ix+$09),h
322b: dd 36 0b 00  ld   (ix+$0b),$00
322f: dd 36 0c 01  ld   (ix+$0c),$01
3233: dd 36 0d 00  ld   (ix+$0d),$00
3237: dd 36 0e 01  ld   (ix+$0e),$01
323b: dd 19        add  ix,de
323d: 10 da        djnz $3219
323f: c9           ret
3240: dd 21 2d c6  ld   ix,$C62D
3244: 11 10 00     ld   de,$0010
3247: 06 10        ld   b,$10
3249: 3a 3e c0     ld   a,($C03E)
324c: b7           or   a
324d: 28 a7        jr   z,$31F6
324f: dd 7e 06     ld   a,(ix+$06)
3252: b7           or   a
3253: d9           exx
3254: c4 5d 32     call nz,$325D
3257: d9           exx
3258: dd 19        add  ix,de
325a: 10 f3        djnz $324F
325c: c9           ret
325d: dd cb 06 76  bit  6,(ix+$06)
3261: 20 20        jr   nz,$3283
3263: dd 7e 02     ld   a,(ix+$02)
3266: fe 90        cp   $90
3268: 30 19        jr   nc,$3283
326a: dd 7e 05     ld   a,(ix+$05)
326d: fe 78        cp   $78
326f: 30 12        jr   nc,$3283
3271: cd b6 33     call $33B6
3274: 3a d6 c0     ld   a,($C0D6)
3277: e6 0c        and  $0C
3279: 0f           rrca
327a: 0f           rrca
327b: c6 38        add  a,$38
327d: dd 77 00     ld   (ix+$00),a
3280: c3 02 04     jp   $0402
3283: dd 36 06 00  ld   (ix+$06),$00
3287: dd 36 01 00  ld   (ix+$01),$00
328b: dd 36 04 00  ld   (ix+$04),$00
328f: c3 62 04     jp   $0462
3292: 3a 1f c2     ld   a,($C21F)
3295: e6 82        and  $82
3297: c0           ret  nz
3298: d5           push de
3299: 21 33 c6     ld   hl,$C633
329c: 11 10 00     ld   de,$0010
329f: 06 10        ld   b,$10
32a1: 7e           ld   a,(hl)
32a2: b7           or   a
32a3: 28 06        jr   z,$32AB
32a5: 19           add  hl,de
32a6: 10 f9        djnz $32A1
32a8: d1           pop  de
32a9: 37           scf
32aa: c9           ret
32ab: d1           pop  de
32ac: cb fe        set  7,(hl)
32ae: 23           inc  hl
32af: 71           ld   (hl),c
32b0: 2b           dec  hl
32b1: 2b           dec  hl
32b2: 72           ld   (hl),d
32b3: 2b           dec  hl
32b4: 2b           dec  hl
32b5: 2b           dec  hl
32b6: 73           ld   (hl),e
32b7: c9           ret
32b8: 06 14        ld   b,$14
32ba: 21 2d c7     ld   hl,$C72D
32bd: 7e           ld   a,(hl)
32be: b7           or   a
32bf: 20 07        jr   nz,$32C8
32c1: 11 06 00     ld   de,$0006
32c4: 19           add  hl,de
32c5: 10 f6        djnz $32BD
32c7: c9           ret
32c8: 3c           inc  a
32c9: e6 f7        and  $F7
32cb: f6 04        or   $04
32cd: 77           ld   (hl),a
32ce: 23           inc  hl
32cf: 7e           ld   a,(hl)
32d0: 07           rlca
32d1: 30 0f        jr   nc,$32E2
32d3: 36 00        ld   (hl),$00
32d5: 23           inc  hl
32d6: 7e           ld   a,(hl)
32d7: fe f7        cp   $F7
32d9: 20 0b        jr   nz,$32E6
32db: 2b           dec  hl
32dc: 2b           dec  hl
32dd: 36 00        ld   (hl),$00
32df: c3 c1 32     jp   $32C1
32e2: 36 80        ld   (hl),$80
32e4: 23           inc  hl
32e5: 35           dec  (hl)
32e6: 2b           dec  hl
32e7: 2b           dec  hl
32e8: e5           push hl
32e9: c5           push bc
32ea: eb           ex   de,hl
32eb: 78           ld   a,b
32ec: 3d           dec  a
32ed: 07           rlca
32ee: 07           rlca
32ef: 6f           ld   l,a
32f0: 01 00 e0     ld   bc,$E000
32f3: 61           ld   h,c
32f4: 09           add  hl,bc
32f5: eb           ex   de,hl
32f6: cd 10 04     call $0410
32f9: c1           pop  bc
32fa: e1           pop  hl
32fb: c3 c1 32     jp   $32C1
32fe: 3a 52 c2     ld   a,($C252)
3301: 67           ld   h,a
3302: 3a 4f c2     ld   a,($C24F)
3305: 6f           ld   l,a
3306: 7d           ld   a,l
3307: dd 5e 02     ld   e,(ix+$02)
330a: dd 56 05     ld   d,(ix+$05)
330d: 93           sub  e
330e: 01 04 01     ld   bc,$0104
3311: 1e 1c        ld   e,$1C
3313: 30 07        jr   nc,$331C
3315: ed 44        neg
3317: 01 0c 02     ld   bc,$020C
331a: 1e 14        ld   e,$14
331c: 6f           ld   l,a
331d: 7c           ld   a,h
331e: 92           sub  d
331f: 30 04        jr   nc,$3325
3321: ed 44        neg
3323: 04           inc  b
3324: 4b           ld   c,e
3325: 5f           ld   e,a
3326: eb           ex   de,hl
3327: 10 fd        djnz $3326
3329: 7d           ld   a,l
332a: bb           cp   e
332b: 30 03        jr   nc,$3330
332d: 06 80        ld   b,$80
332f: eb           ex   de,hl
3330: 7d           ld   a,l
3331: 93           sub  e
3332: 93           sub  e
3333: 30 0d        jr   nc,$3342
3335: 83           add  a,e
3336: 87           add  a,a
3337: 38 1b        jr   c,$3354
3339: 87           add  a,a
333a: 38 18        jr   c,$3354
333c: bb           cp   e
333d: 30 15        jr   nc,$3354
333f: c3 55 33     jp   $3355
3342: 04           inc  b
3343: 6f           ld   l,a
3344: 7b           ld   a,e
3345: bd           cp   l
3346: 30 0c        jr   nc,$3354
3348: 04           inc  b
3349: fe 20        cp   $20
334b: 30 07        jr   nc,$3354
334d: 87           add  a,a
334e: 87           add  a,a
334f: 87           add  a,a
3350: bd           cp   l
3351: 30 01        jr   nc,$3354
3353: 04           inc  b
3354: 04           inc  b
3355: 78           ld   a,b
3356: b7           or   a
3357: f2 5c 33     jp   p,$335C
335a: ed 44        neg
335c: 81           add  a,c
335d: e6 1f        and  $1F
335f: c9           ret
3360: b9           cp   c
3361: c8           ret  z
3362: 47           ld   b,a
3363: a9           xor  c
3364: e6 10        and  $10
3366: 78           ld   a,b
3367: 20 04        jr   nz,$336D
3369: 91           sub  c
336a: c3 7c 33     jp   $337C
336d: b9           cp   c
336e: 38 07        jr   c,$3377
3370: 91           sub  c
3371: fe 10        cp   $10
3373: 3f           ccf
3374: c3 7c 33     jp   $337C
3377: 91           sub  c
3378: ed 44        neg
337a: fe 10        cp   $10
337c: 79           ld   a,c
337d: 38 04        jr   c,$3383
337f: 3c           inc  a
3380: e6 1f        and  $1F
3382: c9           ret
3383: 3d           dec  a
3384: e6 1f        and  $1F
3386: c9           ret
3387: dd 21 6d c4  ld   ix,$C46D
338b: 11 20 00     ld   de,$0020
338e: 06 0e        ld   b,$0E
3390: dd 7e 06     ld   a,(ix+$06)
3393: b7           or   a
3394: c8           ret  z
3395: dd 19        add  ix,de
3397: 10 f7        djnz $3390
3399: 37           scf
339a: c9           ret
339b: 3a 44 c2     ld   a,($C244)
339e: b7           or   a
339f: c8           ret  z
33a0: dd 6e 01     ld   l,(ix+$01)
33a3: dd 66 02     ld   h,(ix+$02)
33a6: 1e 00        ld   e,$00
33a8: cb 3f        srl  a
33aa: cb 1b        rr   e
33ac: 57           ld   d,a
33ad: ed 52        sbc  hl,de
33af: dd 75 01     ld   (ix+$01),l
33b2: dd 74 02     ld   (ix+$02),h
33b5: c9           ret
33b6: dd 6e 08     ld   l,(ix+$08)
33b9: dd 66 09     ld   h,(ix+$09)
33bc: dd 7e 07     ld   a,(ix+$07)
33bf: 4f           ld   c,a
33c0: e6 07        and  $07
33c2: 07           rlca
33c3: 07           rlca
33c4: 5f           ld   e,a
33c5: 16 00        ld   d,$00
33c7: 19           add  hl,de
33c8: 5e           ld   e,(hl)
33c9: 23           inc  hl
33ca: 56           ld   d,(hl)
33cb: 23           inc  hl
33cc: 7e           ld   a,(hl)
33cd: 23           inc  hl
33ce: 66           ld   h,(hl)
33cf: 6f           ld   l,a
33d0: 79           ld   a,c
33d1: e6 18        and  $18
33d3: 0f           rrca
33d4: 0f           rrca
33d5: cb 0f        rrc  a
33d7: 20 1b        jr   nz,$33F4
33d9: dd 4e 04     ld   c,(ix+$04)
33dc: dd 46 05     ld   b,(ix+$05)
33df: 09           add  hl,bc
33e0: dd 75 04     ld   (ix+$04),l
33e3: dd 74 05     ld   (ix+$05),h
33e6: dd 6e 01     ld   l,(ix+$01)
33e9: dd 66 02     ld   h,(ix+$02)
33ec: 19           add  hl,de
33ed: dd 75 01     ld   (ix+$01),l
33f0: dd 74 02     ld   (ix+$02),h
33f3: c9           ret
33f4: 47           ld   b,a
33f5: 10 1e        djnz $3415
33f7: eb           ex   de,hl
33f8: dd 4e 04     ld   c,(ix+$04)
33fb: dd 46 05     ld   b,(ix+$05)
33fe: 09           add  hl,bc
33ff: dd 75 04     ld   (ix+$04),l
3402: dd 74 05     ld   (ix+$05),h
3405: dd 6e 01     ld   l,(ix+$01)
3408: dd 66 02     ld   h,(ix+$02)
340b: b7           or   a
340c: ed 52        sbc  hl,de
340e: dd 75 01     ld   (ix+$01),l
3411: dd 74 02     ld   (ix+$02),h
3414: c9           ret
3415: 10 21        djnz $3438
3417: 4d           ld   c,l
3418: 44           ld   b,h
3419: dd 6e 04     ld   l,(ix+$04)
341c: dd 66 05     ld   h,(ix+$05)
341f: b7           or   a
3420: ed 42        sbc  hl,bc
3422: dd 75 04     ld   (ix+$04),l
3425: dd 74 05     ld   (ix+$05),h
3428: dd 6e 01     ld   l,(ix+$01)
342b: dd 66 02     ld   h,(ix+$02)
342e: b7           or   a
342f: ed 52        sbc  hl,de
3431: dd 75 01     ld   (ix+$01),l
3434: dd 74 02     ld   (ix+$02),h
3437: c9           ret
3438: dd 4e 01     ld   c,(ix+$01)
343b: dd 46 02     ld   b,(ix+$02)
343e: 09           add  hl,bc
343f: dd 75 01     ld   (ix+$01),l
3442: dd 74 02     ld   (ix+$02),h
3445: dd 6e 04     ld   l,(ix+$04)
3448: dd 66 05     ld   h,(ix+$05)
344b: b7           or   a
344c: ed 52        sbc  hl,de
344e: dd 75 04     ld   (ix+$04),l
3451: dd 74 05     ld   (ix+$05),h
3454: c9           ret
3455: 1a           ld   a,(de)
3456: 00           nop
3457: 00           nop
3458: 00           nop
3459: 18 00        jr   $345B
345b: 04           inc  b
345c: 00           nop
345d: 16 00        ld   d,$00
345f: 09           add  hl,bc
3460: 00           nop
3461: 14           inc  d
3462: 00           nop
3463: 0d           dec  c
3464: 00           nop
3465: 12           ld   (de),a
3466: 00           nop
3467: 12           ld   (de),a
3468: 00           nop
3469: 0d           dec  c
346a: 00           nop
346b: 14           inc  d
346c: 00           nop
346d: 09           add  hl,bc
346e: 00           nop
346f: 16 00        ld   d,$00
3471: 04           inc  b
3472: 00           nop
3473: 18 00        jr   $3475
3475: 34           inc  (hl)
3476: 00           nop
3477: 00           nop
3478: 00           nop
3479: 30 00        jr   nc,$347B
347b: 09           add  hl,bc
347c: 00           nop
347d: 2c           inc  l
347e: 00           nop
347f: 12           ld   (de),a
3480: 00           nop
3481: 28 00        jr   z,$3483
3483: 1b           dec  de
3484: 00           nop
3485: 24           inc  h
3486: 00           nop
3487: 24           inc  h
3488: 00           nop
3489: 1b           dec  de
348a: 00           nop
348b: 28 00        jr   z,$348D
348d: 12           ld   (de),a
348e: 00           nop
348f: 2c           inc  l
3490: 00           nop
3491: 09           add  hl,bc
3492: 00           nop
3493: 30 00        jr   nc,$3495
3495: 4d           ld   c,l
3496: 00           nop
3497: 00           nop
3498: 00           nop
3499: 47           ld   b,a
349a: 00           nop
349b: 0e 00        ld   c,$00
349d: 41           ld   b,c
349e: 00           nop
349f: 1b           dec  de
34a0: 00           nop
34a1: 3b           dec  sp
34a2: 00           nop
34a3: 28 00        jr   z,$34A5
34a5: 35           dec  (hl)
34a6: 00           nop
34a7: 35           dec  (hl)
34a8: 00           nop
34a9: 28 00        jr   z,$34AB
34ab: 3b           dec  sp
34ac: 00           nop
34ad: 1b           dec  de
34ae: 00           nop
34af: 41           ld   b,c
34b0: 00           nop
34b1: 0e 00        ld   c,$00
34b3: 47           ld   b,a
34b4: 00           nop
34b5: 66           ld   h,(hl)
34b6: 00           nop
34b7: 00           nop
34b8: 00           nop
34b9: 5e           ld   e,(hl)
34ba: 00           nop
34bb: 12           ld   (de),a
34bc: 00           nop
34bd: 56           ld   d,(hl)
34be: 00           nop
34bf: 23           inc  hl
34c0: 00           nop
34c1: 4e           ld   c,(hl)
34c2: 00           nop
34c3: 35           dec  (hl)
34c4: 00           nop
34c5: 46           ld   b,(hl)
34c6: 00           nop
34c7: 46           ld   b,(hl)
34c8: 00           nop
34c9: 35           dec  (hl)
34ca: 00           nop
34cb: 4e           ld   c,(hl)
34cc: 00           nop
34cd: 23           inc  hl
34ce: 00           nop
34cf: 56           ld   d,(hl)
34d0: 00           nop
34d1: 12           ld   (de),a
34d2: 00           nop
34d3: 5e           ld   e,(hl)
34d4: 00           nop
34d5: 80           add  a,b
34d6: 00           nop
34d7: 00           nop
34d8: 00           nop
34d9: 76           halt
34da: 00           nop
34db: 16 00        ld   d,$00
34dd: 6c           ld   l,h
34de: 00           nop
34df: 2c           inc  l
34e0: 00           nop
34e1: 62           ld   h,d
34e2: 00           nop
34e3: 42           ld   b,d
34e4: 00           nop
34e5: 58           ld   e,b
34e6: 00           nop
34e7: 58           ld   e,b
34e8: 00           nop
34e9: 42           ld   b,d
34ea: 00           nop
34eb: 62           ld   h,d
34ec: 00           nop
34ed: 2c           inc  l
34ee: 00           nop
34ef: 6c           ld   l,h
34f0: 00           nop
34f1: 16 00        ld   d,$00
34f3: 76           halt
34f4: 00           nop
34f5: 9a           sbc  a,d
34f6: 00           nop
34f7: 00           nop
34f8: 00           nop
34f9: 8e           adc  a,(hl)
34fa: 00           nop
34fb: 1a           ld   a,(de)
34fc: 00           nop
34fd: 82           add  a,d
34fe: 00           nop
34ff: 35           dec  (hl)
3500: 00           nop
3501: 76           halt
3502: 00           nop
3503: 50           ld   d,b
3504: 00           nop
3505: 6a           ld   l,d
3506: 00           nop
3507: 6a           ld   l,d
3508: 00           nop
3509: 50           ld   d,b
350a: 00           nop
350b: 76           halt
350c: 00           nop
350d: 35           dec  (hl)
350e: 00           nop
350f: 82           add  a,d
3510: 00           nop
3511: 1a           ld   a,(de)
3512: 00           nop
3513: 8e           adc  a,(hl)
3514: 00           nop
3515: b4           or   h
3516: 00           nop
3517: 00           nop
3518: 00           nop
3519: a6           and  (hl)
351a: 00           nop
351b: 1f           rra
351c: 00           nop
351d: 98           sbc  a,b
351e: 00           nop
351f: 3e 00        ld   a,$00
3521: 8a           adc  a,d
3522: 00           nop
3523: 5d           ld   e,l
3524: 00           nop
3525: 7c           ld   a,h
3526: 00           nop
3527: 7c           ld   a,h
3528: 00           nop
3529: 5d           ld   e,l
352a: 00           nop
352b: 8a           adc  a,d
352c: 00           nop
352d: 3e 00        ld   a,$00
352f: 98           sbc  a,b
3530: 00           nop
3531: 1f           rra
3532: 00           nop
3533: a6           and  (hl)
3534: 00           nop
3535: cd 00 00     call $0000
3538: 00           nop
3539: bd           cp   l
353a: 00           nop
353b: 24           inc  h
353c: 00           nop
353d: ad           xor  l
353e: 00           nop
353f: 47           ld   b,a
3540: 00           nop
3541: 9d           sbc  a,l
3542: 00           nop
3543: 6a           ld   l,d
3544: 00           nop
3545: 8d           adc  a,l
3546: 00           nop
3547: 8d           adc  a,l
3548: 00           nop
3549: 6a           ld   l,d
354a: 00           nop
354b: 9d           sbc  a,l
354c: 00           nop
354d: 47           ld   b,a
354e: 00           nop
354f: ad           xor  l
3550: 00           nop
3551: 24           inc  h
3552: 00           nop
3553: bd           cp   l
3554: 00           nop
3555: e6 00        and  $00
3557: 00           nop
3558: 00           nop
3559: d4 00 27     call nc,$2700
355c: 00           nop
355d: c2 00 4f     jp   nz,$4F00
3560: 00           nop
3561: b0           or   b
3562: 00           nop
3563: 77           ld   (hl),a
3564: 00           nop
3565: 9e           sbc  a,(hl)
3566: 00           nop
3567: 9e           sbc  a,(hl)
3568: 00           nop
3569: 77           ld   (hl),a
356a: 00           nop
356b: b0           or   b
356c: 00           nop
356d: 4f           ld   c,a
356e: 00           nop
356f: c2 00 27     jp   nz,$2700
3572: 00           nop
3573: d4 00 00     call nc,$0000
3576: 01 00 00     ld   bc,$0000
3579: ec 00 2c     call pe,$2C00
357c: 00           nop
357d: d8           ret  c
357e: 00           nop
357f: 58           ld   e,b
3580: 00           nop
3581: c4 00 84     call nz,$8400
3584: 00           nop
3585: b0           or   b
3586: 00           nop
3587: b0           or   b
3588: 00           nop
3589: 84           add  a,h
358a: 00           nop
358b: c4 00 58     call nz,$5800
358e: 00           nop
358f: d8           ret  c
3590: 00           nop
3591: 2c           inc  l
3592: 00           nop
3593: ec 00 1a     call pe,$1A00
3596: 01 00 00     ld   bc,$0000
3599: 04           inc  b
359a: 01 31 00     ld   bc,$0031
359d: ee 00        xor  $00
359f: 61           ld   h,c
35a0: 00           nop
35a1: d8           ret  c
35a2: 00           nop
35a3: 92           sub  d
35a4: 00           nop
35a5: c2 00 c2     jp   nz,$C200
35a8: 00           nop
35a9: 92           sub  d
35aa: 00           nop
35ab: d8           ret  c
35ac: 00           nop
35ad: 61           ld   h,c
35ae: 00           nop
35af: ee 00        xor  $00
35b1: 31 00 04     ld   sp,$0400
35b4: 01 34 01     ld   bc,$0134
35b7: 00           nop
35b8: 00           nop
35b9: 1c           inc  e
35ba: 01 35 00     ld   bc,$0035
35bd: 04           inc  b
35be: 01 6a 00     ld   bc,$006A
35c1: ec 00 9f     call pe,$9F00
35c4: 00           nop
35c5: d4 00 d4     call nc,$D400
35c8: 00           nop
35c9: 9f           sbc  a,a
35ca: 00           nop
35cb: ec 00 6a     call pe,$6A00
35ce: 00           nop
35cf: 04           inc  b
35d0: 01 35 00     ld   bc,$0035
35d3: 1c           inc  e
35d4: 01 4d 01     ld   bc,$014D
35d7: 00           nop
35d8: 00           nop
35d9: 33           inc  sp
35da: 01 3a 00     ld   bc,$003A
35dd: 19           add  hl,de
35de: 01 73 00     ld   bc,$0073
35e1: ff           rst  $38
35e2: 00           nop
35e3: ac           xor  h
35e4: 00           nop
35e5: e5           push hl
35e6: 00           nop
35e7: e5           push hl
35e8: 00           nop
35e9: ac           xor  h
35ea: 00           nop
35eb: e1           pop  hl
35ec: 00           nop
35ed: 73           ld   (hl),e
35ee: 00           nop
35ef: 19           add  hl,de
35f0: 01 3a 00     ld   bc,$003A
35f3: 33           inc  sp
35f4: 01 66 01     ld   bc,$0166
35f7: 00           nop
35f8: 00           nop
35f9: 4a           ld   c,d
35fa: 01 3e 00     ld   bc,$003E
35fd: 2e 01        ld   l,$01
35ff: 7b           ld   a,e
3600: 00           nop
3601: 12           ld   (de),a
3602: 01 b9 00     ld   bc,$00B9
3605: f6 00        or   $00
3607: f6 00        or   $00
3609: b9           cp   c
360a: 00           nop
360b: 12           ld   (de),a
360c: 01 7b 00     ld   bc,$007B
360f: 2e 01        ld   l,$01
3611: 3e 00        ld   a,$00
3613: 4a           ld   c,d
3614: 01 80 01     ld   bc,$0180
3617: 00           nop
3618: 00           nop
3619: 62           ld   h,d
361a: 01 42 00     ld   bc,$0042
361d: 44           ld   b,h
361e: 01 84 00     ld   bc,$0084
3621: 26 01        ld   h,$01
3623: c6 00        add  a,$00
3625: 08           ex   af,af'
3626: 01 08 01     ld   bc,$0108
3629: c6 00        add  a,$00
362b: 26 01        ld   h,$01
362d: 84           add  a,h
362e: 00           nop
362f: 44           ld   b,h
3630: 01 42 00     ld   bc,$0042
3633: 62           ld   h,d
3634: 01 9a 01     ld   bc,$019A
3637: 00           nop
3638: 00           nop
3639: 7a           ld   a,d
363a: 01 46 00     ld   bc,$0046
363d: 5a           ld   e,d
363e: 01 8d 00     ld   bc,$008D
3641: 3a 01 d3     ld   a,($D301)
3644: 00           nop
3645: 1a           ld   a,(de)
3646: 01 1a 01     ld   bc,$011A
3649: d3 00        out  ($00),a
364b: 3a 01 8d     ld   a,($8D01)
364e: 00           nop
364f: 5a           ld   e,d
3650: 01 46 00     ld   bc,$0046
3653: 7a           ld   a,d
3654: 01 b4 01     ld   bc,$01B4
3657: 00           nop
3658: 00           nop
3659: 92           sub  d
365a: 01 4b 00     ld   bc,$004B
365d: 70           ld   (hl),b
365e: 01 96 00     ld   bc,$0096
3661: 4e           ld   c,(hl)
3662: 01 e1 00     ld   bc,$00E1
3665: 2c           inc  l
3666: 01 2c 01     ld   bc,$012C
3669: e1           pop  hl
366a: 00           nop
366b: 4e           ld   c,(hl)
366c: 01 96 00     ld   bc,$0096
366f: 70           ld   (hl),b
3670: 01 4b 00     ld   bc,$004B
3673: 92           sub  d
3674: 01 cd 01     ld   bc,$01CD
3677: 00           nop
3678: 00           nop
3679: a9           xor  c
367a: 01 50 00     ld   bc,$0050
367d: 85           add  a,l
367e: 01 9f 00     ld   bc,$009F
3681: 61           ld   h,c
3682: 01 ee 00     ld   bc,$00EE
3685: 3d           dec  a
3686: 01 3d 01     ld   bc,$013D
3689: ee 00        xor  $00
368b: 61           ld   h,c
368c: 01 9f 00     ld   bc,$009F
368f: 85           add  a,l
3690: 01 50 00     ld   bc,$0050
3693: a9           xor  c
3694: 01 e6 01     ld   bc,$01E6
3697: 00           nop
3698: 00           nop
3699: c0           ret  nz
369a: 01 54 00     ld   bc,$0054
369d: 9a           sbc  a,d
369e: 01 a7 00     ld   bc,$00A7
36a1: 74           ld   (hl),h
36a2: 01 fb 00     ld   bc,$00FB
36a5: 4e           ld   c,(hl)
36a6: 01 4e 01     ld   bc,$014E
36a9: fb           ei
36aa: 00           nop
36ab: 74           ld   (hl),h
36ac: 01 a7 00     ld   bc,$00A7
36af: 9a           sbc  a,d
36b0: 01 54 00     ld   bc,$0054
36b3: c0           ret  nz
36b4: 01 00 02     ld   bc,$0200
36b7: 00           nop
36b8: 00           nop
36b9: d8           ret  c
36ba: 01 58 00     ld   bc,$0058
36bd: b0           or   b
36be: 01 b0 00     ld   bc,$00B0
36c1: 88           adc  a,b
36c2: 01 08 01     ld   bc,$0108
36c5: 60           ld   h,b
36c6: 01 60 01     ld   bc,$0160
36c9: 08           ex   af,af'
36ca: 01 88 01     ld   bc,$0188
36cd: b0           or   b
36ce: 00           nop
36cf: b0           or   b
36d0: 01 58 00     ld   bc,$0058
36d3: d8           ret  c
36d4: 01 80 02     ld   bc,$0280
36d7: 00           nop
36d8: 00           nop
36d9: 4e           ld   c,(hl)
36da: 02           ld   (bc),a
36db: 6e           ld   l,(hl)
36dc: 00           nop
36dd: 1c           inc  e
36de: 02           ld   (bc),a
36df: dc 00 ea     call c,$EA00
36e2: 01 4a 01     ld   bc,$014A
36e5: b8           cp   b
36e6: 01 b8 01     ld   bc,$01B8
36e9: 4a           ld   c,d
36ea: 01 ea 01     ld   bc,$01EA
36ed: dc 00 1c     call c,$1C00
36f0: 02           ld   (bc),a
36f1: 6e           ld   l,(hl)
36f2: 00           nop
36f3: 4e           ld   c,(hl)
36f4: 02           ld   (bc),a
36f5: 60           ld   h,b
36f6: e3           ex   (sp),hl
36f7: f0           ret  p
36f8: ab           xor  e
36f9: 39           add  hl,sp
36fa: 60           ld   h,b
36fb: e3           ex   (sp),hl
36fc: f0           ret  p
36fd: c3 39 60     jp   $6039
3700: 62           ld   h,d
3701: f0           ret  p
3702: bb           cp   e
3703: 39           add  hl,sp
3704: 60           ld   h,b
3705: 23           inc  hl
3706: f6 af        or   $AF
3708: 39           add  hl,sp
3709: 60           ld   h,b
370a: 23           inc  hl
370b: f6 c3        or   $C3
370d: 39           add  hl,sp
370e: 60           ld   h,b
370f: a2           and  d
3710: f5           push af
3711: bb           cp   e
3712: 39           add  hl,sp
3713: 60           ld   h,b
3714: a3           and  e
3715: f2 b2 38     jp   p,$38B2
3718: 60           ld   h,b
3719: 22 f3 bb     ld   ($BBF3),hl
371c: 39           add  hl,sp
371d: 60           ld   h,b
371e: a2           and  d
371f: f5           push af
3720: b3           or   e
3721: 39           add  hl,sp
3722: 6c           ld   l,h
3723: 55           ld   d,l
3724: f3           di
3725: c4 38 6c     call nz,$6C38
3728: 51           ld   d,c
3729: f2 c9 38     jp   p,$38C9
372c: 6c           ld   l,h
372d: 13           inc  de
372e: f2 14 39     jp   p,$3914
3731: 6c           ld   l,h
3732: d3 f1        out  ($F1),a
3734: 94           sub  h
3735: 39           add  hl,sp
3736: 64           ld   h,h
3737: 92           sub  d
3738: f2 d6 38     jp   p,$38D6
373b: 94           sub  h
373c: c4 f0 e7     call nz,$E7F0
373f: 38 64        jr   c,$37A5
3741: 82           add  a,d
3742: f2 0d 39     jp   p,$390D
3745: 60           ld   h,b
3746: 10 f3        djnz $373B
3748: bd           cp   l
3749: 38 8c        jr   c,$36D7
374b: de f1        sbc  a,$F1
374d: 24           inc  h
374e: 39           add  hl,sp
374f: 6c           ld   l,h
3750: 5b           ld   e,e
3751: f0           ret  p
3752: 38 39        jr   c,$378D
3754: 60           ld   h,b
3755: d9           exx
3756: f0           ret  p
3757: 55           ld   d,l
3758: 39           add  hl,sp
3759: 60           ld   h,b
375a: d7           rst  $10
375b: f0           ret  p
375c: 59           ld   e,c
375d: 39           add  hl,sp
375e: 60           ld   h,b
375f: d5           push de
3760: f0           ret  p
3761: 5d           ld   e,l
3762: 39           add  hl,sp
3763: 60           ld   h,b
3764: d3 f0        out  ($F0),a
3766: 61           ld   h,c
3767: 39           add  hl,sp
3768: 60           ld   h,b
3769: d1           pop  de
376a: f0           ret  p
376b: 65           ld   h,l
376c: 39           add  hl,sp
376d: 60           ld   h,b
376e: cf           rst  $08
376f: f0           ret  p
3770: 69           ld   l,c
3771: 39           add  hl,sp
3772: 60           ld   h,b
3773: cd f0 6d     call $6DF0
3776: 39           add  hl,sp
3777: 60           ld   h,b
3778: cb f0        set  6,b
377a: 71           ld   (hl),c
377b: 39           add  hl,sp
377c: 60           ld   h,b
377d: c9           ret
377e: f0           ret  p
377f: 75           ld   (hl),l
3780: 39           add  hl,sp
3781: 60           ld   h,b
3782: 87           add  a,a
3783: f0           ret  p
3784: 79           ld   a,c
3785: 39           add  hl,sp
3786: 94           sub  h
3787: 45           ld   b,l
3788: f2 7e 39     jp   p,$397E
378b: 94           sub  h
378c: 44           ld   b,h
378d: f2 88 39     jp   p,$3988
3790: 60           ld   h,b
3791: d9           exx
3792: f3           di
3793: 92           sub  d
3794: 39           add  hl,sp
3795: 60           ld   h,b
3796: d7           rst  $10
3797: f3           di
3798: 92           sub  d
3799: 39           add  hl,sp
379a: 60           ld   h,b
379b: d5           push de
379c: f3           di
379d: 92           sub  d
379e: 39           add  hl,sp
379f: 60           ld   h,b
37a0: d3 f3        out  ($F3),a
37a2: 92           sub  d
37a3: 39           add  hl,sp
37a4: 60           ld   h,b
37a5: d1           pop  de
37a6: f3           di
37a7: 92           sub  d
37a8: 39           add  hl,sp
37a9: 60           ld   h,b
37aa: cf           rst  $08
37ab: f3           di
37ac: 92           sub  d
37ad: 39           add  hl,sp
37ae: 60           ld   h,b
37af: cd f3 92     call $92F3
37b2: 39           add  hl,sp
37b3: 60           ld   h,b
37b4: cb f3        set  6,e
37b6: 92           sub  d
37b7: 39           add  hl,sp
37b8: 60           ld   h,b
37b9: c9           ret
37ba: f3           di
37bb: 92           sub  d
37bc: 39           add  hl,sp
37bd: 60           ld   h,b
37be: c7           rst  $00
37bf: f3           di
37c0: 92           sub  d
37c1: 39           add  hl,sp
37c2: 60           ld   h,b
37c3: d9           exx
37c4: f0           ret  p
37c5: a6           and  (hl)
37c6: 39           add  hl,sp
37c7: 60           ld   h,b
37c8: d7           rst  $10
37c9: f0           ret  p
37ca: a6           and  (hl)
37cb: 39           add  hl,sp
37cc: 60           ld   h,b
37cd: d5           push de
37ce: f0           ret  p
37cf: a6           and  (hl)
37d0: 39           add  hl,sp
37d1: 60           ld   h,b
37d2: d3 f0        out  ($F0),a
37d4: a6           and  (hl)
37d5: 39           add  hl,sp
37d6: 60           ld   h,b
37d7: d1           pop  de
37d8: f0           ret  p
37d9: a6           and  (hl)
37da: 39           add  hl,sp
37db: 60           ld   h,b
37dc: cf           rst  $08
37dd: f0           ret  p
37de: a6           and  (hl)
37df: 39           add  hl,sp
37e0: 60           ld   h,b
37e1: cd f0 a6     call $A6F0
37e4: 39           add  hl,sp
37e5: 60           ld   h,b
37e6: cb f0        set  6,b
37e8: a6           and  (hl)
37e9: 39           add  hl,sp
37ea: 60           ld   h,b
37eb: c9           ret
37ec: f0           ret  p
37ed: a6           and  (hl)
37ee: 39           add  hl,sp
37ef: 60           ld   h,b
37f0: 87           add  a,a
37f1: f0           ret  p
37f2: a6           and  (hl)
37f3: 39           add  hl,sp
37f4: 6c           ld   l,h
37f5: cd f1 c7     call $C7F1
37f8: 39           add  hl,sp
37f9: 64           ld   h,h
37fa: c9           ret
37fb: f1           pop  af
37fc: d0           ret  nc
37fd: 39           add  hl,sp
37fe: 6c           ld   l,h
37ff: 0d           dec  c
3800: f4 e3 39     call p,$39E3
3803: 6c           ld   l,h
3804: 0d           dec  c
3805: f4 eb 39     call p,$39EB
3808: 6c           ld   l,h
3809: 0d           dec  c
380a: f4 f4 39     call p,$39F4
380d: 6c           ld   l,h
380e: cb f1        set  6,c
3810: fd 39        add  iy,sp
3812: 6c           ld   l,h
3813: cb f1        set  6,c
3815: 10 3a        djnz $3851
3817: 6c           ld   l,h
3818: cb f1        set  6,c
381a: 24           inc  h
381b: 3a 64 89     ld   a,($8964)
381e: f3           di
381f: 38 3a        jr   c,$385B
3821: 64           ld   h,h
3822: 49           ld   c,c
3823: f3           di
3824: 3a 3a 64     ld   a,($643A)
3827: 49           ld   c,c
3828: f3           di
3829: 3d           dec  a
382a: 3a 64 49     ld   a,($4964)
382d: f3           di
382e: 40           ld   b,b
382f: 3a 6c c9     ld   a,($C96C)
3832: f1           pop  af
3833: 43           ld   b,e
3834: 3a 60 cd     ld   a,($CD60)
3837: f1           pop  af
3838: 4c           ld   c,h
3839: 3a 60 cb     ld   a,($CB60)
383c: f1           pop  af
383d: 4c           ld   c,h
383e: 3a 60 c9     ld   a,($C960)
3841: f1           pop  af
3842: 4c           ld   c,h
3843: 3a 60 00     ld   a,($0060)
3846: f6 61        or   $61
3848: 3a 60 c0     ld   a,($C060)
384b: f5           push af
384c: b3           or   e
384d: 39           add  hl,sp
384e: 60           ld   h,b
384f: 00           nop
3850: f6 68        or   $68
3852: 3a 60 00     ld   a,($0060)
3855: f6 6b        or   $6B
3857: 3a 60 9f     ld   a,($9F60)
385a: f4 70 3a     call p,$3A70
385d: 60           ld   h,b
385e: 9d           sbc  a,l
385f: f4 76 3a     call p,$3A76
3862: 64           ld   h,h
3863: d9           exx
3864: f0           ret  p
3865: 55           ld   d,l
3866: 39           add  hl,sp
3867: 64           ld   h,h
3868: d7           rst  $10
3869: f0           ret  p
386a: 59           ld   e,c
386b: 39           add  hl,sp
386c: 64           ld   h,h
386d: d5           push de
386e: f0           ret  p
386f: 5d           ld   e,l
3870: 39           add  hl,sp
3871: 64           ld   h,h
3872: d3 f0        out  ($F0),a
3874: 61           ld   h,c
3875: 39           add  hl,sp
3876: 64           ld   h,h
3877: d1           pop  de
3878: f0           ret  p
3879: 65           ld   h,l
387a: 39           add  hl,sp
387b: 64           ld   h,h
387c: cf           rst  $08
387d: f0           ret  p
387e: 69           ld   l,c
387f: 39           add  hl,sp
3880: 64           ld   h,h
3881: cd f0 6d     call $6DF0
3884: 39           add  hl,sp
3885: 64           ld   h,h
3886: cb f0        set  6,b
3888: 71           ld   (hl),c
3889: 39           add  hl,sp
388a: 64           ld   h,h
388b: c9           ret
388c: f0           ret  p
388d: 75           ld   (hl),l
388e: 39           add  hl,sp
388f: 64           ld   h,h
3890: 87           add  a,a
3891: f0           ret  p
3892: 79           ld   a,c
3893: 39           add  hl,sp
3894: 60           ld   h,b
3895: 12           ld   (de),a
3896: f2 4c 3a     jp   p,$3A4C
3899: 64           ld   h,h
389a: de f1        sbc  a,$F1
389c: 7d           ld   a,l
389d: 3a 50 52     ld   a,($5250)
38a0: 53           ld   d,e
38a1: 60           ld   h,b
38a2: 54           ld   d,h
38a3: 55           ld   d,l
38a4: 56           ld   d,(hl)
38a5: 57           ld   d,a
38a6: 58           ld   e,b
38a7: ff           rst  $38
38a8: 51           ld   d,c
38a9: 52           ld   d,d
38aa: 53           ld   d,e
38ab: 60           ld   h,b
38ac: 54           ld   d,h
38ad: 55           ld   d,l
38ae: 56           ld   d,(hl)
38af: 57           ld   d,a
38b0: 58           ld   e,b
38b1: ff           rst  $38
38b2: 11 12 10     ld   de,$1012
38b5: 11 2d 1c     ld   de,$1C2D
38b8: 0c           inc  c
38b9: 18 1b        jr   $38D6
38bb: 0e ff        ld   c,$FF
38bd: 0b           dec  bc
38be: 0a           ld   a,(bc)
38bf: 0d           dec  c
38c0: 2d           dec  l
38c1: 11 20 ff     ld   de,$FF20
38c4: 19           add  hl,de
38c5: 1e 1c        ld   e,$1C
38c7: 11 ff 1c     ld   de,$1CFF
38ca: 1d           dec  e
38cb: 0a           ld   a,(bc)
38cc: 1b           dec  de
38cd: 1d           dec  e
38ce: 2d           dec  l
38cf: 0b           dec  bc
38d0: 1e 1d        ld   e,$1D
38d2: 1d           dec  e
38d3: 18 17        jr   $38EC
38d5: ff           rst  $38
38d6: 10 0a        djnz $38E2
38d8: 16 0e        ld   d,$0E
38da: 2d           dec  l
38db: 18 1f        jr   $38FC
38dd: 0e 1b        ld   c,$1B
38df: ff           rst  $38
38e0: 2e 2d        ld   l,$2D
38e2: 01 09 08     ld   bc,$0809
38e5: 05           dec  b
38e6: ff           rst  $38
38e7: 2e 2d        ld   l,$2D
38e9: 1d           dec  e
38ea: 0a           ld   a,(bc)
38eb: 12           ld   (de),a
38ec: 1d           dec  e
38ed: 18 2d        jr   $391C
38ef: 0a           ld   a,(bc)
38f0: 16 0e        ld   d,$0E
38f2: 1b           dec  de
38f3: 12           ld   (de),a
38f4: 0c           inc  c
38f5: 0a           ld   a,(bc)
38f6: 2d           dec  l
38f7: 0c           inc  c
38f8: 18 1b        jr   $3915
38fa: 19           add  hl,de
38fb: 26 01        ld   h,$01
38fd: 09           add  hl,bc
38fe: 08           ex   af,af'
38ff: 05           dec  b
3900: ff           rst  $38
3901: 0d           dec  c
3902: 1e 16        ld   e,$16
3904: 16 22        ld   d,$22
3906: ff           rst  $38
3907: 0d           dec  c
3908: 1e 16        ld   e,$16
390a: 16 22        ld   d,$22
390c: ff           rst  $38
390d: 0c           inc  c
390e: 1b           dec  de
390f: 0e 0d        ld   c,$0D
3911: 12           ld   (de),a
3912: 1d           dec  e
3913: ff           rst  $38
3914: 18 17        jr   $392D
3916: 15           dec  d
3917: 22 2d 18     ld   ($182D),hl
391a: 17           rla
391b: 0e 2d        ld   c,$2D
391d: 19           add  hl,de
391e: 15           dec  d
391f: 0a           ld   a,(bc)
3920: 22 0e 1b     ld   ($1B0E),hl
3923: ff           rst  $38
3924: 1b           dec  de
3925: 0e 1c        ld   c,$1C
3927: 0e 1b        ld   c,$1B
3929: 1f           rra
392a: 0e 2d        ld   c,$2D
392c: 22 18 1e     ld   ($1E18),hl
392f: 1b           dec  de
3930: 2d           dec  l
3931: 17           rla
3932: 0a           ld   a,(bc)
3933: 16 0e        ld   d,$0E
3935: 2d           dec  l
3936: 24           inc  h
3937: ff           rst  $38
3938: 1b           dec  de
3939: 0a           ld   a,(bc)
393a: 17           rla
393b: 14           inc  d
393c: 12           ld   (de),a
393d: 17           rla
393e: 10 2d        djnz $396D
3940: 2d           dec  l
3941: 2d           dec  l
3942: 1c           inc  e
3943: 0c           inc  c
3944: 18 1b        jr   $3961
3946: 0e 2d        ld   c,$2D
3948: 2d           dec  l
3949: 2d           dec  l
394a: 0a           ld   a,(bc)
394b: 1b           dec  de
394c: 0e 0a        ld   c,$0A
394e: 2d           dec  l
394f: 2d           dec  l
3950: 17           rla
3951: 0a           ld   a,(bc)
3952: 16 0e        ld   d,$0E
3954: ff           rst  $38
3955: 01 1c 1d     ld   bc,$1D1C
3958: ff           rst  $38
3959: 02           ld   (bc),a
395a: 17           rla
395b: 0d           dec  c
395c: ff           rst  $38
395d: 03           inc  bc
395e: 1b           dec  de
395f: 0d           dec  c
3960: ff           rst  $38
3961: 04           inc  b
3962: 1d           dec  e
3963: 11 ff 05     ld   de,$05FF
3966: 1d           dec  e
3967: 11 ff 06     ld   de,$06FF
396a: 1d           dec  e
396b: 11 ff 07     ld   de,$07FF
396e: 1d           dec  e
396f: 11 ff 08     ld   de,$08FF
3972: 1d           dec  e
3973: 11 ff 09     ld   de,$09FF
3976: 1d           dec  e
3977: 11 ff 01     ld   de,$01FF
397a: 00           nop
397b: 1d           dec  e
397c: 11 ff 44     ld   de,$44FF
397f: 45           ld   b,l
3980: 48           ld   c,b
3981: 49           ld   c,c
3982: 4c           ld   c,h
3983: 4d           ld   c,l
3984: 2d           dec  l
3985: 3c           inc  a
3986: 30 ff        jr   nc,$3987
3988: 46           ld   b,(hl)
3989: 47           ld   b,a
398a: 4a           ld   c,d
398b: 4b           ld   c,e
398c: 4e           ld   c,(hl)
398d: 4f           ld   c,a
398e: 2d           dec  l
398f: 3d           dec  a
3990: 31 ff 00     ld   sp,$00FF
3993: ff           rst  $38
3994: 18 17        jr   $39AD
3996: 0e 2d        ld   c,$2D
3998: 18 1b        jr   $39B5
399a: 2d           dec  l
399b: 1d           dec  e
399c: 20 18        jr   nz,$39B6
399e: 2d           dec  l
399f: 19           add  hl,de
39a0: 15           dec  d
39a1: 0a           ld   a,(bc)
39a2: 22 0e 1b     ld   ($1B0E),hl
39a5: ff           rst  $38
39a6: 2d           dec  l
39a7: 2d           dec  l
39a8: 2d           dec  l
39a9: 2d           dec  l
39aa: ff           rst  $38
39ab: 01 1e 19     ld   bc,$191E
39ae: ff           rst  $38
39af: 02           ld   (bc),a
39b0: 1e 19        ld   e,$19
39b2: ff           rst  $38
39b3: 2d           dec  l
39b4: 2d           dec  l
39b5: 2d           dec  l
39b6: 2d           dec  l
39b7: 2d           dec  l
39b8: 2d           dec  l
39b9: 2d           dec  l
39ba: ff           rst  $38
39bb: 2d           dec  l
39bc: 2d           dec  l
39bd: 2d           dec  l
39be: 2d           dec  l
39bf: 2d           dec  l
39c0: 2d           dec  l
39c1: 00           nop
39c2: ff           rst  $38
39c3: 2d           dec  l
39c4: 2d           dec  l
39c5: 2d           dec  l
39c6: ff           rst  $38
39c7: 22 18 1e     ld   ($1E18),hl
39ca: 2d           dec  l
39cb: 11 0a 1f     ld   de,$1F0A
39ce: 0e ff        ld   c,$FF
39d0: 0b           dec  bc
39d1: 18 17        jr   $39EA
39d3: 1e 1c        ld   e,$1C
39d5: 2d           dec  l
39d6: 2d           dec  l
39d7: 2d           dec  l
39d8: 00           nop
39d9: 00           nop
39da: 00           nop
39db: 2d           dec  l
39dc: 19           add  hl,de
39dd: 18 12        jr   $39F1
39df: 17           rla
39e0: 1d           dec  e
39e1: 1c           inc  e
39e2: ff           rst  $38
39e3: 17           rla
39e4: 18 2d        jr   $3A13
39e6: 0b           dec  bc
39e7: 18 16        jr   $39FF
39e9: 0b           dec  bc
39ea: ff           rst  $38
39eb: 18 17        jr   $3A04
39ed: 0e 2d        ld   c,$2D
39ef: 0b           dec  bc
39f0: 18 16        jr   $3A08
39f2: 0b           dec  bc
39f3: ff           rst  $38
39f4: 1d           dec  e
39f5: 20 18        jr   nz,$3A0F
39f7: 2d           dec  l
39f8: 0b           dec  bc
39f9: 18 16        jr   $3A11
39fb: 0b           dec  bc
39fc: ff           rst  $38
39fd: 0a           ld   a,(bc)
39fe: 17           rla
39ff: 0d           dec  c
3a00: 2d           dec  l
3a01: 17           rla
3a02: 18 2d        jr   $3A31
3a04: 15           dec  d
3a05: 12           ld   (de),a
3a06: 1d           dec  e
3a07: 1d           dec  e
3a08: 15           dec  d
3a09: 0e 2d        ld   c,$2D
3a0b: 11 0e 15     ld   de,$150E
3a0e: 12           ld   (de),a
3a0f: ff           rst  $38
3a10: 0a           ld   a,(bc)
3a11: 17           rla
3a12: 0d           dec  c
3a13: 2d           dec  l
3a14: 18 17        jr   $3A2D
3a16: 0e 2d        ld   c,$2D
3a18: 15           dec  d
3a19: 12           ld   (de),a
3a1a: 1d           dec  e
3a1b: 1d           dec  e
3a1c: 15           dec  d
3a1d: 0e 2d        ld   c,$2D
3a1f: 11 0e 15     ld   de,$150E
3a22: 12           ld   (de),a
3a23: ff           rst  $38
3a24: 0a           ld   a,(bc)
3a25: 17           rla
3a26: 0d           dec  c
3a27: 2d           dec  l
3a28: 1d           dec  e
3a29: 20 18        jr   nz,$3A43
3a2b: 2d           dec  l
3a2c: 15           dec  d
3a2d: 12           ld   (de),a
3a2e: 1d           dec  e
3a2f: 1d           dec  e
3a30: 15           dec  d
3a31: 0e 2d        ld   c,$2D
3a33: 11 0e 15     ld   de,$150E
3a36: 12           ld   (de),a
3a37: ff           rst  $38
3a38: 05           dec  b
3a39: ff           rst  $38
3a3a: 01 00 ff     ld   bc,$FF00
3a3d: 01 05 ff     ld   bc,$FF05
3a40: 02           ld   (bc),a
3a41: 00           nop
3a42: ff           rst  $38
3a43: 17           rla
3a44: 18 2d        jr   $3A73
3a46: 0b           dec  bc
3a47: 18 17        jr   $3A60
3a49: 1e 1c        ld   e,$1C
3a4b: ff           rst  $38
3a4c: 2d           dec  l
3a4d: 2d           dec  l
3a4e: 2d           dec  l
3a4f: 2d           dec  l
3a50: 2d           dec  l
3a51: 2d           dec  l
3a52: 2d           dec  l
3a53: 2d           dec  l
3a54: 2d           dec  l
3a55: 2d           dec  l
3a56: 2d           dec  l
3a57: 2d           dec  l
3a58: 2d           dec  l
3a59: 2d           dec  l
3a5a: 2d           dec  l
3a5b: 2d           dec  l
3a5c: 2d           dec  l
3a5d: 2d           dec  l
3a5e: 2d           dec  l
3a5f: 2d           dec  l
3a60: ff           rst  $38
3a61: 00           nop
3a62: 00           nop
3a63: 00           nop
3a64: 00           nop
3a65: 00           nop
3a66: 00           nop
3a67: ff           rst  $38
3a68: 00           nop
3a69: 00           nop
3a6a: ff           rst  $38
3a6b: 00           nop
3a6c: 00           nop
3a6d: 00           nop
3a6e: 00           nop
3a6f: ff           rst  $38
3a70: 00           nop
3a71: 00           nop
3a72: 00           nop
3a73: 00           nop
3a74: 00           nop
3a75: ff           rst  $38
3a76: 00           nop
3a77: 00           nop
3a78: 00           nop
3a79: 00           nop
3a7a: 00           nop
3a7b: 00           nop
3a7c: ff           rst  $38
3a7d: 0e 21        ld   c,$21
3a7f: 0c           inc  c
3a80: 0e 15        ld   c,$15
3a82: 15           dec  d
3a83: 0e 17        ld   c,$17
3a85: 1d           dec  e
3a86: 2d           dec  l
3a87: 19           add  hl,de
3a88: 15           dec  d
3a89: 0a           ld   a,(bc)
3a8a: 22 0e 1b     ld   ($1B0E),hl
3a8d: 1c           inc  e
3a8e: ff           rst  $38
3a8f: cd 91 04     call $0491
3a92: cd b6 05     call $05B6
3a95: cd 2b 05     call $052B
3a98: 11 9b f0     ld   de,$F09B
3a9b: cd b4 3b     call $3BB4
3a9e: 11 8c f0     ld   de,$F08C
3aa1: cd b4 3b     call $3BB4
3aa4: 21 02 3c     ld   hl,$3C02
3aa7: cd dc 3b     call $3BDC
3aaa: 21 11 3c     ld   hl,$3C11
3aad: cd dc 3b     call $3BDC
3ab0: 21 32 3c     ld   hl,$3C32
3ab3: cd dc 3b     call $3BDC
3ab6: 21 3b 3c     ld   hl,$3C3B
3ab9: cd dc 3b     call $3BDC
3abc: 21 44 3c     ld   hl,$3C44
3abf: cd dc 3b     call $3BDC
3ac2: 21 5f 3c     ld   hl,$3C5F
3ac5: cd dc 3b     call $3BDC
3ac8: 21 4d 3c     ld   hl,$3C4D
3acb: cd dc 3b     call $3BDC
3ace: 21 6c 3c     ld   hl,$3C6C
3ad1: cd dc 3b     call $3BDC
3ad4: 21 8d 3c     ld   hl,$3C8D
3ad7: cd dc 3b     call $3BDC
3ada: 21 96 3c     ld   hl,$3C96
3add: cd dc 3b     call $3BDC
3ae0: 21 a8 3c     ld   hl,$3CA8
3ae3: cd dc 3b     call $3BDC
3ae6: cd 31 05     call $0531
3ae9: cd 2b 00     call $002B
3aec: 3a 09 c8     ld   a,($C809)
3aef: 11 1b f1     ld   de,$F11B
3af2: cd c2 3b     call $3BC2
3af5: 3a 0a c8     ld   a,($C80A)
3af8: 11 0c f1     ld   de,$F10C
3afb: cd c2 3b     call $3BC2
3afe: cd 2b 00     call $002B
3b01: 3a 09 c8     ld   a,($C809)
3b04: cb 7f        bit  7,a
3b06: 21 20 3c     ld   hl,$3C20
3b09: 20 03        jr   nz,$3B0E
3b0b: 21 29 3c     ld   hl,$3C29
3b0e: cd dc 3b     call $3BDC
3b11: 3a 09 c8     ld   a,($C809)
3b14: cb 6f        bit  5,a
3b16: 21 cb 3c     ld   hl,$3CCB
3b19: 20 03        jr   nz,$3B1E
3b1b: 21 bb 3c     ld   hl,$3CBB
3b1e: cd dc 3b     call $3BDC
3b21: 3a 09 c8     ld   a,($C809)
3b24: cb 67        bit  4,a
3b26: 21 db 3c     ld   hl,$3CDB
3b29: 20 03        jr   nz,$3B2E
3b2b: 21 e5 3c     ld   hl,$3CE5
3b2e: cd dc 3b     call $3BDC
3b31: 3a 09 c8     ld   a,($C809)
3b34: cb 5f        bit  3,a
3b36: 21 f5 3c     ld   hl,$3CF5
3b39: 20 03        jr   nz,$3B3E
3b3b: 21 ef 3c     ld   hl,$3CEF
3b3e: cd dc 3b     call $3BDC
3b41: cd 2b 00     call $002B
3b44: 3a 09 c8     ld   a,($C809)
3b47: e6 07        and  $07
3b49: fe 07        cp   $07
3b4b: 20 08        jr   nz,$3B55
3b4d: 21 fb 3c     ld   hl,$3CFB
3b50: cd dc 3b     call $3BDC
3b53: 18 24        jr   $3B79
3b55: 21 7e 3c     ld   hl,$3C7E
3b58: cd dc 3b     call $3BDC
3b5b: 3a 09 c8     ld   a,($C809)
3b5e: e6 07        and  $07
3b60: 87           add  a,a
3b61: 5f           ld   e,a
3b62: 16 00        ld   d,$00
3b64: 21 f4 3b     ld   hl,$3BF4
3b67: 19           add  hl,de
3b68: eb           ex   de,hl
3b69: 2a 05 c2     ld   hl,($C205)
3b6c: 01 16 f2     ld   bc,$F216
3b6f: 09           add  hl,bc
3b70: 1a           ld   a,(de)
3b71: 77           ld   (hl),a
3b72: 13           inc  de
3b73: 01 80 01     ld   bc,$0180
3b76: 09           add  hl,bc
3b77: 1a           ld   a,(de)
3b78: 77           ld   (hl),a
3b79: cd 2b 00     call $002B
3b7c: 3a 0a c8     ld   a,($C80A)
3b7f: cb 67        bit  4,a
3b81: 21 0b 3d     ld   hl,$3D0B
3b84: 28 03        jr   z,$3B89
3b86: 21 1c 3d     ld   hl,$3D1C
3b89: cd dc 3b     call $3BDC
3b8c: cd 2b 00     call $002B
3b8f: 3a 0a c8     ld   a,($C80A)
3b92: 0f           rrca
3b93: 0f           rrca
3b94: e6 03        and  $03
3b96: 2a 05 c2     ld   hl,($C205)
3b99: 11 c8 f6     ld   de,$F6C8
3b9c: 19           add  hl,de
3b9d: 77           ld   (hl),a
3b9e: cd b0 0d     call $0DB0
3ba1: 2a 05 c2     ld   hl,($C205)
3ba4: 11 c6 f6     ld   de,$F6C6
3ba7: 19           add  hl,de
3ba8: 77           ld   (hl),a
3ba9: 3a 09 c8     ld   a,($C809)
3bac: e6 40        and  $40
3bae: c2 e9 3a     jp   nz,$3AE9
3bb1: c3 00 00     jp   $0000
3bb4: 2a 05 c2     ld   hl,($C205)
3bb7: 19           add  hl,de
3bb8: 3e 01        ld   a,$01
3bba: 06 08        ld   b,$08
3bbc: 77           ld   (hl),a
3bbd: 3c           inc  a
3bbe: 2b           dec  hl
3bbf: 10 fb        djnz $3BBC
3bc1: c9           ret
3bc2: 2a 05 c2     ld   hl,($C205)
3bc5: 19           add  hl,de
3bc6: 4f           ld   c,a
3bc7: 06 08        ld   b,$08
3bc9: cb 01        rlc  c
3bcb: 11 f0 3c     ld   de,$3CF0
3bce: 38 03        jr   c,$3BD3
3bd0: 11 f6 3c     ld   de,$3CF6
3bd3: e5           push hl
3bd4: cd e5 3b     call $3BE5
3bd7: e1           pop  hl
3bd8: 2b           dec  hl
3bd9: 10 ee        djnz $3BC9
3bdb: c9           ret
3bdc: 5e           ld   e,(hl)
3bdd: 23           inc  hl
3bde: 56           ld   d,(hl)
3bdf: eb           ex   de,hl
3be0: ed 4b 05 c2  ld   bc,($C205)
3be4: 09           add  hl,bc
3be5: 13           inc  de
3be6: 1a           ld   a,(de)
3be7: fe ff        cp   $FF
3be9: c8           ret  z
3bea: 77           ld   (hl),a
3beb: 3e 40        ld   a,$40
3bed: 85           add  a,l
3bee: 6f           ld   l,a
3bef: 30 f4        jr   nc,$3BE5
3bf1: 24           inc  h
3bf2: 18 f1        jr   $3BE5
3bf4: 01 01 01     ld   bc,$0101
3bf7: 02           ld   (bc),a
3bf8: 01 03 02     ld   bc,$0203
3bfb: 01 02 03     ld   bc,$0302
3bfe: 03           inc  bc
3bff: 01 03 01     ld   bc,$0103
3c02: 5d           ld   e,l
3c03: f2 0d 12     jp   p,$120D
3c06: 19           add  hl,de
3c07: 2d           dec  l
3c08: 1c           inc  e
3c09: 20 12        jr   nz,$3C1D
3c0b: 1d           dec  e
3c0c: 0c           inc  c
3c0d: 11 2d 01     ld   de,$012D
3c10: ff           rst  $38
3c11: 4e           ld   c,(hl)
3c12: f2 0d 12     jp   p,$120D
3c15: 19           add  hl,de
3c16: 2d           dec  l
3c17: 1c           inc  e
3c18: 20 12        jr   nz,$3C2C
3c1a: 1d           dec  e
3c1b: 0c           inc  c
3c1c: 11 2d 02     ld   de,$022D
3c1f: ff           rst  $38
3c20: 9b           sbc  a,e
3c21: f5           push af
3c22: 2d           dec  l
3c23: 2d           dec  l
3c24: 0f           rrca
3c25: 0a           ld   a,(bc)
3c26: 1c           inc  e
3c27: 1d           dec  e
3c28: ff           rst  $38
3c29: 9b           sbc  a,e
3c2a: f5           push af
3c2b: 17           rla
3c2c: 18 1b        jr   $3C49
3c2e: 16 0a        ld   d,$0A
3c30: 15           dec  d
3c31: ff           rst  $38
3c32: 0c           inc  c
3c33: f2 1e 17     jp   p,$171E
3c36: 1e 1c        ld   e,$1C
3c38: 0e 0d        ld   c,$0D
3c3a: ff           rst  $38
3c3b: 0b           dec  bc
3c3c: f2 1e 17     jp   p,$171E
3c3f: 1e 1c        ld   e,$1C
3c41: 0e 0d        ld   c,$0D
3c43: ff           rst  $38
3c44: 0a           ld   a,(bc)
3c45: f2 1e 17     jp   p,$171E
3c48: 1e 1c        ld   e,$1C
3c4a: 0e 0d        ld   c,$0D
3c4c: ff           rst  $38
3c4d: 1a           ld   a,(de)
3c4e: f2 0d 12     jp   p,$120D
3c51: 19           add  hl,de
3c52: 2d           dec  l
3c53: 1c           inc  e
3c54: 20 12        jr   nz,$3C68
3c56: 1d           dec  e
3c57: 0c           inc  c
3c58: 11 2d 1d     ld   de,$1D2D
3c5b: 0e 1c        ld   c,$1C
3c5d: 1d           dec  e
3c5e: ff           rst  $38
3c5f: 1b           dec  de
3c60: f2 11 0e     jp   p,$0E11
3c63: 1b           dec  de
3c64: 18 2d        jr   $3C93
3c66: 1c           inc  e
3c67: 19           add  hl,de
3c68: 0e 0e        ld   c,$0E
3c6a: 0d           dec  c
3c6b: ff           rst  $38
3c6c: 17           rla
3c6d: f2 0a 0d     jp   p,$0D0A
3c70: 1f           rra
3c71: 0e 1b        ld   c,$1B
3c73: 1d           dec  e
3c74: 12           ld   (de),a
3c75: 1c           inc  e
3c76: 0e 2d        ld   c,$2D
3c78: 1c           inc  e
3c79: 18 1e        jr   $3C99
3c7b: 17           rla
3c7c: 0d           dec  c
3c7d: ff           rst  $38
3c7e: 56           ld   d,(hl)
3c7f: f2 0c 18     jp   p,$180C
3c82: 12           ld   (de),a
3c83: 17           rla
3c84: 2d           dec  l
3c85: 2d           dec  l
3c86: 0c           inc  c
3c87: 1b           dec  de
3c88: 0e 0d        ld   c,$0D
3c8a: 12           ld   (de),a
3c8b: 1d           dec  e
3c8c: ff           rst  $38
3c8d: 09           add  hl,bc
3c8e: f2 0e 21     jp   p,$210E
3c91: 0c           inc  c
3c92: 0e 17        ld   c,$17
3c94: 1d           dec  e
3c95: ff           rst  $38
3c96: 08           ex   af,af'
3c97: f2 10 0a     jp   p,$0A10
3c9a: 16 0e        ld   d,$0E
3c9c: 2d           dec  l
3c9d: 0d           dec  c
3c9e: 12           ld   (de),a
3c9f: 0f           rrca
3ca0: 0f           rrca
3ca1: 12           ld   (de),a
3ca2: 0c           inc  c
3ca3: 1e 15        ld   e,$15
3ca5: 1d           dec  e
3ca6: 22 ff 06     ld   ($06FF),hl
3ca9: f2 17 1e     jp   p,$1E17
3cac: 16 0b        ld   d,$0B
3cae: 0e 1b        ld   c,$1B
3cb0: 2d           dec  l
3cb1: 18 0f        jr   $3CC2
3cb3: 2d           dec  l
3cb4: 11 0e 1b     ld   de,$1B0E
3cb7: 18 0e        jr   $3CC7
3cb9: 1c           inc  e
3cba: ff           rst  $38
3cbb: 19           add  hl,de
3cbc: f2 17 18     jp   p,$1817
3cbf: 1b           dec  de
3cc0: 16 0a        ld   d,$0A
3cc2: 15           dec  d
3cc3: 2d           dec  l
3cc4: 1c           inc  e
3cc5: 0c           inc  c
3cc6: 1b           dec  de
3cc7: 0e 0e        ld   c,$0E
3cc9: 17           rla
3cca: ff           rst  $38
3ccb: 19           add  hl,de
3ccc: f2 12 17     jp   p,$1712
3ccf: 1f           rra
3cd0: 0e 1b        ld   c,$1B
3cd2: 1d           dec  e
3cd3: 2d           dec  l
3cd4: 1c           inc  e
3cd5: 0c           inc  c
3cd6: 1b           dec  de
3cd7: 0e 0e        ld   c,$0E
3cd9: 17           rla
3cda: ff           rst  $38
3cdb: 18 f2        jr   $3CCF
3cdd: 1e 19        ld   e,$19
3cdf: 1b           dec  de
3ce0: 12           ld   (de),a
3ce1: 10 11        djnz $3CF4
3ce3: 1d           dec  e
3ce4: ff           rst  $38
3ce5: 18 f2        jr   $3CD9
3ce7: 1d           dec  e
3ce8: 0a           ld   a,(bc)
3ce9: 0b           dec  bc
3cea: 15           dec  d
3ceb: 0e 2d        ld   c,$2D
3ced: 2d           dec  l
3cee: ff           rst  $38
3cef: 97           sub  a
3cf0: f6 18        or   $18
3cf2: 17           rla
3cf3: 2d           dec  l
3cf4: ff           rst  $38
3cf5: 97           sub  a
3cf6: f6 18        or   $18
3cf8: 0f           rrca
3cf9: 0f           rrca
3cfa: ff           rst  $38
3cfb: 16 f2        ld   d,$F2
3cfd: 0f           rrca
3cfe: 1b           dec  de
3cff: 0e 0e        ld   c,$0E
3d01: 2d           dec  l
3d02: 19           add  hl,de
3d03: 15           dec  d
3d04: 0a           ld   a,(bc)
3d05: 22 2d 2d     ld   ($2D2D),hl
3d08: 2d           dec  l
3d09: 2d           dec  l
3d0a: ff           rst  $38
3d0b: c9           ret
3d0c: f3           di
3d0d: 02           ld   (bc),a
3d0e: 00           nop
3d0f: 00           nop
3d10: 00           nop
3d11: 00           nop
3d12: 2d           dec  l
3d13: 29           add  hl,hl
3d14: 2d           dec  l
3d15: 08           ex   af,af'
3d16: 00           nop
3d17: 00           nop
3d18: 00           nop
3d19: 00           nop
3d1a: 2d           dec  l
3d1b: ff           rst  $38
3d1c: c9           ret
3d1d: f3           di
3d1e: 05           dec  b
3d1f: 00           nop
3d20: 00           nop
3d21: 00           nop
3d22: 00           nop
3d23: 2d           dec  l
3d24: 29           add  hl,hl
3d25: 2d           dec  l
3d26: 01 02 00     ld   bc,$0002
3d29: 00           nop
3d2a: 00           nop
3d2b: 00           nop
3d2c: ff           rst  $38
3d2d: 21 3e c0     ld   hl,$C03E
3d30: cb 7e        bit  7,(hl)
3d32: 20 65        jr   nz,$3D99
3d34: 3a 3f c0     ld   a,($C03F)
3d37: fe 07        cp   $07
3d39: 20 0a        jr   nz,$3D45
3d3b: 3e 0d        ld   a,$0D
3d3d: cd 15 08     call $0815
3d40: 21 3e c0     ld   hl,$C03E
3d43: 3e 07        ld   a,$07
3d45: 4f           ld   c,a
3d46: f6 80        or   $80
3d48: 77           ld   (hl),a
3d49: cd 87 33     call $3387
3d4c: da 9f 3e     jp   c,$3E9F
3d4f: 3a 40 c0     ld   a,($C040)
3d52: 08           ex   af,af'
3d53: dd 22 3f c0  ld   ($C03F),ix
3d57: 2a 3f c0     ld   hl,($C03F)
3d5a: eb           ex   de,hl
3d5b: 21 a5 3e     ld   hl,$3EA5
3d5e: 79           ld   a,c
3d5f: 07           rlca
3d60: 07           rlca
3d61: 07           rlca
3d62: 07           rlca
3d63: 81           add  a,c
3d64: 4f           ld   c,a
3d65: 06 00        ld   b,$00
3d67: 09           add  hl,bc
3d68: 01 0f 00     ld   bc,$000F
3d6b: ed b0        ldir
3d6d: 7e           ld   a,(hl)
3d6e: dd 77 1d     ld   (ix+$1d),a
3d71: 23           inc  hl
3d72: 7e           ld   a,(hl)
3d73: dd 77 1e     ld   (ix+$1e),a
3d76: dd 36 17 00  ld   (ix+$17),$00
3d7a: dd 36 1c ff  ld   (ix+$1c),$FF
3d7e: 08           ex   af,af'
3d7f: 4f           ld   c,a
3d80: 3a 3e c0     ld   a,($C03E)
3d83: fe 86        cp   $86
3d85: 30 0b        jr   nc,$3D92
3d87: e6 02        and  $02
3d89: 20 07        jr   nz,$3D92
3d8b: dd 71 02     ld   (ix+$02),c
3d8e: cd 9b 33     call $339B
3d91: c9           ret
3d92: dd 71 05     ld   (ix+$05),c
3d95: cd 9b 33     call $339B
3d98: c9           ret
3d99: 7e           ld   a,(hl)
3d9a: fe 80        cp   $80
3d9c: 20 17        jr   nz,$3DB5
3d9e: dd 2a 3f c0  ld   ix,($C03F)
3da2: dd cb 06 76  bit  6,(ix+$06)
3da6: 28 0d        jr   z,$3DB5
3da8: 3e 06        ld   a,$06
3daa: cd 15 08     call $0815
3dad: dd 36 1d 00  ld   (ix+$1d),$00
3db1: dd 36 1e 05  ld   (ix+$1e),$05
3db5: cd e2 2a     call $2AE2
3db8: 21 3e c0     ld   hl,$C03E
3dbb: 7e           ld   a,(hl)
3dbc: e6 07        and  $07
3dbe: fe 07        cp   $07
3dc0: ca 5b 3e     jp   z,$3E5B
3dc3: fe 06        cp   $06
3dc5: ca 43 3e     jp   z,$3E43
3dc8: cb 57        bit  2,a
3dca: 20 5e        jr   nz,$3E2A
3dcc: 0f           rrca
3dcd: 38 5b        jr   c,$3E2A
3dcf: 0f           rrca
3dd0: 30 19        jr   nc,$3DEB
3dd2: dd 7e 08     ld   a,(ix+$08)
3dd5: b7           or   a
3dd6: 28 0e        jr   z,$3DE6
3dd8: 4f           ld   c,a
3dd9: 3a d6 c0     ld   a,($C0D6)
3ddc: 0f           rrca
3ddd: 38 01        jr   c,$3DE0
3ddf: 0d           dec  c
3de0: dd 71 08     ld   (ix+$08),c
3de3: c3 a0 03     jp   $03A0
3de6: 21 3e c0     ld   hl,$C03E
3de9: cb 8e        res  1,(hl)
3deb: dd 6e 04     ld   l,(ix+$04)
3dee: dd 66 05     ld   h,(ix+$05)
3df1: dd 5e 09     ld   e,(ix+$09)
3df4: dd 56 0a     ld   d,(ix+$0a)
3df7: 19           add  hl,de
3df8: dd 75 04     ld   (ix+$04),l
3dfb: dd 74 05     ld   (ix+$05),h
3dfe: 7c           ld   a,h
3dff: 21 f0 ff     ld   hl,$FFF0
3e02: 19           add  hl,de
3e03: dd 75 09     ld   (ix+$09),l
3e06: dd 74 0a     ld   (ix+$0a),h
3e09: 08           ex   af,af'
3e0a: cd a0 03     call $03A0
3e0d: 08           ex   af,af'
3e0e: cb 27        sla  a
3e10: 38 0f        jr   c,$3E21
3e12: fe f0        cp   $F0
3e14: d8           ret  c
3e15: dd 7e 0f     ld   a,(ix+$0f)
3e18: 3c           inc  a
3e19: cd 7a 04     call $047A
3e1c: c6 02        add  a,$02
3e1e: c3 7a 04     jp   $047A
3e21: fe f0        cp   $F0
3e23: 38 73        jr   c,$3E98
3e25: dd 7e 0f     ld   a,(ix+$0f)
3e28: 18 ef        jr   $3E19
3e2a: dd 7e 0a     ld   a,(ix+$0a)
3e2d: b7           or   a
3e2e: 28 0e        jr   z,$3E3E
3e30: 4f           ld   c,a
3e31: 3a d6 c0     ld   a,($C0D6)
3e34: 0f           rrca
3e35: 38 01        jr   c,$3E38
3e37: 0d           dec  c
3e38: dd 71 0a     ld   (ix+$0a),c
3e3b: cd b6 33     call $33B6
3e3e: dd 7e 05     ld   a,(ix+$05)
3e41: 18 c6        jr   $3E09
3e43: cd 80 3e     call $3E80
3e46: 3a d6 c0     ld   a,($C0D6)
3e49: e6 03        and  $03
3e4b: c2 a0 03     jp   nz,$03A0
3e4e: 21 c0 ff     ld   hl,$FFC0
3e51: 19           add  hl,de
3e52: dd 75 09     ld   (ix+$09),l
3e55: dd 74 0a     ld   (ix+$0a),h
3e58: c3 a0 03     jp   $03A0
3e5b: cd 80 3e     call $3E80
3e5e: cd a0 03     call $03A0
3e61: dd 7e 02     ld   a,(ix+$02)
3e64: c6 f8        add  a,$F8
3e66: 57           ld   d,a
3e67: dd 5e 01     ld   e,(ix+$01)
3e6a: dd 7e 05     ld   a,(ix+$05)
3e6d: c6 08        add  a,$08
3e6f: 67           ld   h,a
3e70: dd 6e 04     ld   l,(ix+$04)
3e73: 0e 9c        ld   c,$9C
3e75: dd 46 03     ld   b,(ix+$03)
3e78: dd 7e 0f     ld   a,(ix+$0f)
3e7b: c6 04        add  a,$04
3e7d: c3 08 00     jp   $0008
3e80: dd 6e 01     ld   l,(ix+$01)
3e83: dd 66 02     ld   h,(ix+$02)
3e86: dd 5e 09     ld   e,(ix+$09)
3e89: dd 56 0a     ld   d,(ix+$0a)
3e8c: 19           add  hl,de
3e8d: dd 75 01     ld   (ix+$01),l
3e90: dd 74 02     ld   (ix+$02),h
3e93: dd 36 1c 00  ld   (ix+$1c),$00
3e97: c9           ret
3e98: cd 31 04     call $0431
3e9b: dd 36 06 00  ld   (ix+$06),$00
3e9f: 3a 3d c0     ld   a,($C03D)
3ea2: c3 cf 04     jp   $04CF
3ea5: 30 00        jr   nc,$3EA7
3ea7: 00           nop
3ea8: 4a           ld   c,d
3ea9: 80           add  a,b
3eaa: 7f           ld   a,a
3eab: 80           add  a,b
3eac: 00           nop
3ead: 00           nop
3eae: 80           add  a,b
3eaf: ff           rst  $38
3eb0: 05           dec  b
3eb1: 05           dec  b
3eb2: 05           dec  b
3eb3: 05           dec  b
3eb4: 00           nop
3eb5: 05           dec  b
3eb6: 38 00        jr   c,$3EB8
3eb8: 00           nop
3eb9: 4a           ld   c,d
3eba: 80           add  a,b
3ebb: ff           rst  $38
3ebc: 80           add  a,b
3ebd: 08           ex   af,af'
3ebe: 75           ld   (hl),l
3ebf: 34           inc  (hl)
3ec0: a0           and  b
3ec1: 05           dec  b
3ec2: 05           dec  b
3ec3: 05           dec  b
3ec4: 05           dec  b
3ec5: 15           dec  d
3ec6: 00           nop
3ec7: 30 00        jr   nc,$3EC9
3ec9: 97           sub  a
3eca: 4a           ld   c,d
3ecb: 00           nop
3ecc: 00           nop
3ecd: 80           add  a,b
3ece: 00           nop
3ecf: ff           rst  $38
3ed0: 80           add  a,b
3ed1: ff           rst  $38
3ed2: 05           dec  b
3ed3: 05           dec  b
3ed4: 05           dec  b
3ed5: 05           dec  b
3ed6: 15           dec  d
3ed7: 00           nop
3ed8: 3c           inc  a
3ed9: 00           nop
3eda: 97           sub  a
3edb: 4a           ld   c,d
3edc: 00           nop
3edd: 00           nop
3ede: 80           add  a,b
3edf: 10 75        djnz $3F56
3ee1: 34           inc  (hl)
3ee2: 60           ld   h,b
3ee3: 05           dec  b
3ee4: 05           dec  b
3ee5: 05           dec  b
3ee6: 05           dec  b
3ee7: 15           dec  d
3ee8: 00           nop
3ee9: 10 00        djnz $3EEB
3eeb: 00           nop
3eec: 4e           ld   c,(hl)
3eed: 80           add  a,b
3eee: ff           rst  $38
3eef: 80           add  a,b
3ef0: 08           ex   af,af'
3ef1: b5           or   l
3ef2: 34           inc  (hl)
3ef3: ff           rst  $38
3ef4: 06 02        ld   b,$02
3ef6: 05           dec  b
3ef7: 05           dec  b
3ef8: 15           dec  d
3ef9: 00           nop
3efa: 08           ex   af,af'
3efb: 00           nop
3efc: 00           nop
3efd: 5e           ld   e,(hl)
3efe: 80           add  a,b
3eff: 7f           ld   a,a
3f00: 80           add  a,b
3f01: 18 b5        jr   $3EB8
3f03: 34           inc  (hl)
3f04: ff           rst  $38
3f05: 06 02        ld   b,$02
3f07: 05           dec  b
3f08: 05           dec  b
3f09: 15           dec  d
3f0a: 00           nop
3f0b: 3c           inc  a
3f0c: 00           nop
3f0d: 97           sub  a
3f0e: 4a           ld   c,d
3f0f: 00           nop
3f10: 00           nop
3f11: 80           add  a,b
3f12: 00           nop
3f13: 00           nop
3f14: 00           nop
3f15: 00           nop
3f16: 05           dec  b
3f17: 05           dec  b
3f18: 05           dec  b
3f19: 05           dec  b
3f1a: 20 00        jr   nz,$3F1C
3f1c: 98           sbc  a,b
3f1d: 00           nop
3f1e: 97           sub  a
3f1f: 4a           ld   c,d
3f20: 00           nop
3f21: 00           nop
3f22: 80           add  a,b
3f23: 00           nop
3f24: 00           nop
3f25: 80           add  a,b
3f26: fd           db   $fd
3f27: 05           dec  b
3f28: 05           dec  b
3f29: 05           dec  b
3f2a: 05           dec  b
3f2b: 20 00        jr   nz,$3F2D
3f2d: 21 3e c0     ld   hl,$C03E
3f30: cb 46        bit  0,(hl)
3f32: 20 75        jr   nz,$3FA9
3f34: 34           inc  (hl)
3f35: 3a 3f c0     ld   a,($C03F)
3f38: fe 81        cp   $81
3f3a: 28 5d        jr   z,$3F99
3f3c: cd 87 33     call $3387
3f3f: da 9f 3e     jp   c,$3E9F
3f42: 3a 40 c0     ld   a,($C040)
3f45: dd 77 05     ld   (ix+$05),a
3f48: 3a 3f c0     ld   a,($C03F)
3f4b: 47           ld   b,a
3f4c: 17           rla
3f4d: da d0 3f     jp   c,$3FD0
3f50: 4f           ld   c,a
3f51: 07           rlca
3f52: 07           rlca
3f53: 81           add  a,c
3f54: 80           add  a,b
3f55: dd 22 3f c0  ld   ($C03F),ix
3f59: 2a 3f c0     ld   hl,($C03F)
3f5c: eb           ex   de,hl
3f5d: 21 0f 40     ld   hl,$400F
3f60: 4f           ld   c,a
3f61: 06 00        ld   b,$00
3f63: 09           add  hl,bc
3f64: ed a0        ldi
3f66: af           xor  a
3f67: 12           ld   (de),a
3f68: 13           inc  de
3f69: ed a0        ldi
3f6b: ed a0        ldi
3f6d: eb           ex   de,hl
3f6e: 77           ld   (hl),a
3f6f: 23           inc  hl
3f70: 23           inc  hl
3f71: 36 80        ld   (hl),$80
3f73: 0e 04        ld   c,$04
3f75: 06 00        ld   b,$00
3f77: 09           add  hl,bc
3f78: eb           ex   de,hl
3f79: ed a0        ldi
3f7b: ed a0        ldi
3f7d: ed a0        ldi
3f7f: ed a0        ldi
3f81: ed a0        ldi
3f83: 7e           ld   a,(hl)
3f84: dd 77 1d     ld   (ix+$1d),a
3f87: 23           inc  hl
3f88: 7e           ld   a,(hl)
3f89: dd 77 1e     ld   (ix+$1e),a
3f8c: 23           inc  hl
3f8d: 7e           ld   a,(hl)
3f8e: dd 77 1c     ld   (ix+$1c),a
3f91: dd 36 17 00  ld   (ix+$17),$00
3f95: cd 9b 33     call $339B
3f98: c9           ret
3f99: dd 21 6d c2  ld   ix,$C26D
3f9d: dd cb 06 7e  bit  7,(ix+$06)
3fa1: 28 02        jr   z,$3FA5
3fa3: 35           dec  (hl)
3fa4: c9           ret
3fa5: cb f6        set  6,(hl)
3fa7: 18 99        jr   $3F42
3fa9: cb 7e        bit  7,(hl)
3fab: 20 34        jr   nz,$3FE1
3fad: cd e2 2a     call $2AE2
3fb0: dd 7e 0a     ld   a,(ix+$0a)
3fb3: b7           or   a
3fb4: ca a0 03     jp   z,$03A0
3fb7: 08           ex   af,af'
3fb8: cd 02 04     call $0402
3fbb: 08           ex   af,af'
3fbc: 3d           dec  a
3fbd: c8           ret  z
3fbe: 3d           dec  a
3fbf: dd 7e 00     ld   a,(ix+$00)
3fc2: 28 06        jr   z,$3FCA
3fc4: 21 ff 2c     ld   hl,$2CFF
3fc7: c3 a1 2c     jp   $2CA1
3fca: 21 f7 2c     ld   hl,$2CF7
3fcd: c3 a1 2c     jp   $2CA1
3fd0: cb fe        set  7,(hl)
3fd2: dd 77 07     ld   (ix+$07),a
3fd5: 21 f7 3f     ld   hl,$3FF7
3fd8: 4f           ld   c,a
3fd9: 06 00        ld   b,$00
3fdb: 09           add  hl,bc
3fdc: 7e           ld   a,(hl)
3fdd: 23           inc  hl
3fde: 66           ld   h,(hl)
3fdf: 6f           ld   l,a
3fe0: e9           jp   (hl)
3fe1: cb 76        bit  6,(hl)
3fe3: 20 0c        jr   nz,$3FF1
3fe5: dd 2a 3f c0  ld   ix,($C03F)
3fe9: dd 4e 07     ld   c,(ix+$07)
3fec: 21 03 40     ld   hl,$4003
3fef: 18 e8        jr   $3FD9
3ff1: dd 21 6d c2  ld   ix,$C26D
3ff5: 18 f2        jr   $3FE9
3ff7: 0c           inc  c
3ff8: 41           ld   b,c
3ff9: b8           cp   b
3ffa: 42           ld   b,d
3ffb: 0e 42        ld   c,$42
3ffd: 81           add  a,c
3ffe: 44           ld   b,h
3fff: f0           ret  p
4000: 43           ld   b,e
4001: 40           ld   b,b
4002: 45           ld   b,l
4003: 43           ld   b,e
4004: 41           ld   b,c
4005: e1           pop  hl
4006: 42           ld   b,d
4007: 3e 42        ld   a,$42
4009: b4           or   h
400a: 44           ld   b,h
400b: 45           ld   b,l
400c: 44           ld   b,h
400d: 4c           ld   c,h
400e: 45           ld   b,l
400f: 30 97        jr   nc,$3FA8
4011: 4a           ld   c,d
4012: 00           nop
4013: 06 05        ld   b,$05
4015: 05           dec  b
4016: 05           dec  b
4017: 10 00        djnz $4019
4019: ff           rst  $38
401a: 34           inc  (hl)
401b: 97           sub  a
401c: 4a           ld   c,d
401d: 00           nop
401e: 06 05        ld   b,$05
4020: 05           dec  b
4021: 05           dec  b
4022: 10 00        djnz $4024
4024: ff           rst  $38
4025: 38 97        jr   c,$3FBE
4027: 4a           ld   c,d
4028: 00           nop
4029: 06 05        ld   b,$05
402b: 05           dec  b
402c: 05           dec  b
402d: 10 00        djnz $402F
402f: ff           rst  $38
4030: 3c           inc  a
4031: 97           sub  a
4032: 4a           ld   c,d
4033: 00           nop
4034: 06 05        ld   b,$05
4036: 05           dec  b
4037: 05           dec  b
4038: 10 00        djnz $403A
403a: ff           rst  $38
403b: 52           ld   d,d
403c: 94           sub  h
403d: 4e           ld   c,(hl)
403e: 01 04 04     ld   bc,$0404
4041: 04           inc  b
4042: 04           inc  b
4043: 05           dec  b
4044: 00           nop
4045: 00           nop
4046: 53           ld   d,e
4047: 94           sub  h
4048: 4e           ld   c,(hl)
4049: 01 04 04     ld   bc,$0404
404c: 04           inc  b
404d: 04           inc  b
404e: 05           dec  b
404f: 00           nop
4050: 00           nop
4051: 80           add  a,b
4052: 93           sub  e
4053: 04           inc  b
4054: 03           inc  bc
4055: 04           inc  b
4056: 03           inc  bc
4057: 05           dec  b
4058: 05           dec  b
4059: 10 00        djnz $405B
405b: ff           rst  $38
405c: 82           add  a,d
405d: 93           sub  e
405e: 04           inc  b
405f: 03           inc  bc
4060: 04           inc  b
4061: 03           inc  bc
4062: 05           dec  b
4063: 05           dec  b
4064: 10 00        djnz $4066
4066: ff           rst  $38
4067: 84           add  a,h
4068: 97           sub  a
4069: 04           inc  b
406a: 02           ld   (bc),a
406b: 06 05        ld   b,$05
406d: 03           inc  bc
406e: 03           inc  bc
406f: 10 00        djnz $4071
4071: ff           rst  $38
4072: 86           add  a,(hl)
4073: 97           sub  a
4074: 04           inc  b
4075: 02           ld   (bc),a
4076: 06 05        ld   b,$05
4078: 03           inc  bc
4079: 03           inc  bc
407a: 10 00        djnz $407C
407c: ff           rst  $38
407d: 54           ld   d,h
407e: 93           sub  e
407f: 46           ld   b,(hl)
4080: 03           inc  bc
4081: 04           inc  b
4082: 03           inc  bc
4083: 05           dec  b
4084: 05           dec  b
4085: 10 00        djnz $4087
4087: ff           rst  $38
4088: 56           ld   d,(hl)
4089: 93           sub  e
408a: 48           ld   c,b
408b: 03           inc  bc
408c: 04           inc  b
408d: 03           inc  bc
408e: 05           dec  b
408f: 05           dec  b
4090: 10 00        djnz $4092
4092: ff           rst  $38
4093: 5a           ld   e,d
4094: 97           sub  a
4095: 46           ld   b,(hl)
4096: 02           ld   (bc),a
4097: 06 05        ld   b,$05
4099: 03           inc  bc
409a: 03           inc  bc
409b: 10 00        djnz $409D
409d: ff           rst  $38
409e: 58           ld   e,b
409f: 97           sub  a
40a0: 48           ld   c,b
40a1: 02           ld   (bc),a
40a2: 06 05        ld   b,$05
40a4: 03           inc  bc
40a5: 03           inc  bc
40a6: 10 00        djnz $40A8
40a8: ff           rst  $38
40a9: 87           add  a,a
40aa: 94           sub  h
40ab: 58           ld   e,b
40ac: 01 02 03     ld   bc,$0302
40af: 02           ld   (bc),a
40b0: 02           ld   (bc),a
40b1: 05           dec  b
40b2: 00           nop
40b3: 00           nop
40b4: 5c           ld   e,h
40b5: 94           sub  h
40b6: 4e           ld   c,(hl)
40b7: 03           inc  bc
40b8: 04           inc  b
40b9: 02           ld   (bc),a
40ba: 08           ex   af,af'
40bb: 08           ex   af,af'
40bc: 05           dec  b
40bd: 00           nop
40be: 00           nop
40bf: 5e           ld   e,(hl)
40c0: 94           sub  h
40c1: 4e           ld   c,(hl)
40c2: 03           inc  bc
40c3: 04           inc  b
40c4: 02           ld   (bc),a
40c5: 08           ex   af,af'
40c6: 08           ex   af,af'
40c7: 05           dec  b
40c8: 00           nop
40c9: 00           nop
40ca: 88           adc  a,b
40cb: 97           sub  a
40cc: 44           ld   b,h
40cd: 00           nop
40ce: 05           dec  b
40cf: 05           dec  b
40d0: 05           dec  b
40d1: 05           dec  b
40d2: 10 00        djnz $40D4
40d4: ff           rst  $38
40d5: 8c           adc  a,h
40d6: 97           sub  a
40d7: 44           ld   b,h
40d8: 00           nop
40d9: 05           dec  b
40da: 05           dec  b
40db: 05           dec  b
40dc: 05           dec  b
40dd: 10 00        djnz $40DF
40df: ff           rst  $38
40e0: 08           ex   af,af'
40e1: 98           sbc  a,b
40e2: 5e           ld   e,(hl)
40e3: 00           nop
40e4: 05           dec  b
40e5: 02           ld   (bc),a
40e6: 05           dec  b
40e7: 05           dec  b
40e8: 10 00        djnz $40EA
40ea: ff           rst  $38
40eb: 0c           inc  c
40ec: 98           sbc  a,b
40ed: 5e           ld   e,(hl)
40ee: 00           nop
40ef: 05           dec  b
40f0: 02           ld   (bc),a
40f1: 05           dec  b
40f2: 05           dec  b
40f3: 10 00        djnz $40F5
40f5: ff           rst  $38
40f6: 14           inc  d
40f7: 94           sub  h
40f8: 4e           ld   c,(hl)
40f9: 03           inc  bc
40fa: 03           inc  bc
40fb: 02           ld   (bc),a
40fc: 04           inc  b
40fd: 04           inc  b
40fe: 05           dec  b
40ff: 00           nop
4100: 00           nop
4101: 16 94        ld   d,$94
4103: 46           ld   b,(hl)
4104: 01 02 03     ld   bc,$0302
4107: 02           ld   (bc),a
4108: 02           ld   (bc),a
4109: 05           dec  b
410a: 00           nop
410b: 00           nop
410c: dd 22 3f c0  ld   ($C03F),ix
4110: 2a 3f c0     ld   hl,($C03F)
4113: 36 a4        ld   (hl),$A4
4115: af           xor  a
4116: 23           inc  hl
4117: 77           ld   (hl),a
4118: 23           inc  hl
4119: 36 97        ld   (hl),$97
411b: 23           inc  hl
411c: 36 4e        ld   (hl),$4E
411e: 23           inc  hl
411f: 77           ld   (hl),a
4120: 23           inc  hl
4121: 23           inc  hl
4122: 36 80        ld   (hl),$80
4124: 23           inc  hl
4125: 23           inc  hl
4126: 77           ld   (hl),a
4127: 23           inc  hl
4128: 77           ld   (hl),a
4129: 23           inc  hl
412a: 23           inc  hl
412b: 36 08        ld   (hl),$08
412d: 23           inc  hl
412e: 36 08        ld   (hl),$08
4130: 23           inc  hl
4131: 36 08        ld   (hl),$08
4133: 23           inc  hl
4134: 36 08        ld   (hl),$08
4136: 23           inc  hl
4137: 7e           ld   a,(hl)
4138: c6 04        add  a,$04
413a: 23           inc  hl
413b: 36 bc        ld   (hl),$BC
413d: 23           inc  hl
413e: 77           ld   (hl),a
413f: cd 9b 33     call $339B
4142: c9           ret
4143: dd 2a 3f c0  ld   ix,($C03F)
4147: cd 9b 33     call $339B
414a: dd 7e 02     ld   a,(ix+$02)
414d: c6 10        add  a,$10
414f: fe f8        cp   $F8
4151: d2 98 3e     jp   nc,$3E98
4154: dd 7e 06     ld   a,(ix+$06)
4157: 07           rlca
4158: 07           rlca
4159: d0           ret  nc
415a: 07           rlca
415b: d4 fe 41     call nc,$41FE
415e: dd 7e 08     ld   a,(ix+$08)
4161: 3c           inc  a
4162: dd 77 08     ld   (ix+$08),a
4165: 21 3e c0     ld   hl,$C03E
4168: cb 6e        bit  5,(hl)
416a: 20 22        jr   nz,$418E
416c: fe 40        cp   $40
416e: 38 14        jr   c,$4184
4170: dd 36 00 b4  ld   (ix+$00),$B4
4174: cb ee        set  5,(hl)
4176: cb e6        set  4,(hl)
4178: dd 7e 02     ld   a,(ix+$02)
417b: dd 77 15     ld   (ix+$15),a
417e: af           xor  a
417f: dd 77 14     ld   (ix+$14),a
4182: 18 16        jr   $419A
4184: e6 18        and  $18
4186: 0f           rrca
4187: c6 a4        add  a,$A4
4189: dd 77 00     ld   (ix+$00),a
418c: 18 0c        jr   $419A
418e: e6 07        and  $07
4190: 20 08        jr   nz,$419A
4192: dd 7e 00     ld   a,(ix+$00)
4195: ee 0c        xor  $0C
4197: dd 77 00     ld   (ix+$00),a
419a: cd a0 03     call $03A0
419d: 21 3e c0     ld   hl,$C03E
41a0: cb 66        bit  4,(hl)
41a2: c8           ret  z
41a3: dd 7e 09     ld   a,(ix+$09)
41a6: 3c           inc  a
41a7: dd 77 09     ld   (ix+$09),a
41aa: cb 5e        bit  3,(hl)
41ac: 20 1f        jr   nz,$41CD
41ae: fe 20        cp   $20
41b0: 38 12        jr   c,$41C4
41b2: dd 36 10 be  ld   (ix+$10),$BE
41b6: cb de        set  3,(hl)
41b8: dd 7e 02     ld   a,(ix+$02)
41bb: dd 77 17     ld   (ix+$17),a
41be: af           xor  a
41bf: dd 77 16     ld   (ix+$16),a
41c2: 18 15        jr   $41D9
41c4: e6 0f        and  $0F
41c6: 20 11        jr   nz,$41D9
41c8: dd 34 10     inc  (ix+$10)
41cb: 18 0c        jr   $41D9
41cd: e6 0f        and  $0F
41cf: 20 08        jr   nz,$41D9
41d1: dd 7e 10     ld   a,(ix+$10)
41d4: ee 01        xor  $01
41d6: dd 77 10     ld   (ix+$10),a
41d9: dd 6e 14     ld   l,(ix+$14)
41dc: dd 66 15     ld   h,(ix+$15)
41df: 01 c0 ff     ld   bc,$FFC0
41e2: 09           add  hl,bc
41e3: dd 75 14     ld   (ix+$14),l
41e6: dd 74 15     ld   (ix+$15),h
41e9: eb           ex   de,hl
41ea: dd 6e 04     ld   l,(ix+$04)
41ed: dd 66 05     ld   h,(ix+$05)
41f0: 24           inc  h
41f1: 24           inc  h
41f2: dd 4e 10     ld   c,(ix+$10)
41f5: dd 46 03     ld   b,(ix+$03)
41f8: dd 7e 11     ld   a,(ix+$11)
41fb: c3 08 00     jp   $0008
41fe: 11 10 00     ld   de,$0010
4201: cd 93 03     call $0393
4204: dd cb 06 ee  set  5,(ix+$06)
4208: 3e 09        ld   a,$09
420a: cd 15 08     call $0815
420d: c9           ret
420e: dd 22 3f c0  ld   ($C03F),ix
4212: af           xor  a
4213: dd 77 01     ld   (ix+$01),a
4216: dd 36 02 97  ld   (ix+$02),$97
421a: dd 36 03 58  ld   (ix+$03),$58
421e: dd 77 04     ld   (ix+$04),a
4221: dd 36 06 80  ld   (ix+$06),$80
4225: dd 77 08     ld   (ix+$08),a
4228: dd 77 09     ld   (ix+$09),a
422b: dd 36 0b 08  ld   (ix+$0b),$08
422f: dd 36 0c 08  ld   (ix+$0c),$08
4233: dd 36 0d 04  ld   (ix+$0d),$04
4237: dd 36 0e 04  ld   (ix+$0e),$04
423b: c3 9b 33     jp   $339B
423e: dd 2a 3f c0  ld   ix,($C03F)
4242: cd 9b 33     call $339B
4245: dd 7e 02     ld   a,(ix+$02)
4248: c6 10        add  a,$10
424a: fe f8        cp   $F8
424c: d2 98 3e     jp   nc,$3E98
424f: 21 3e c0     ld   hl,$C03E
4252: cb 6e        bit  5,(hl)
4254: 20 20        jr   nz,$4276
4256: dd cb 06 76  bit  6,(ix+$06)
425a: 28 3c        jr   z,$4298
425c: dd 7e 08     ld   a,(ix+$08)
425f: 3c           inc  a
4260: dd 77 08     ld   (ix+$08),a
4263: fe 32        cp   $32
4265: 38 31        jr   c,$4298
4267: cb ee        set  5,(hl)
4269: e5           push hl
426a: 11 00 10     ld   de,$1000
426d: cd 93 03     call $0393
4270: 3e 06        ld   a,$06
4272: cd 15 08     call $0815
4275: e1           pop  hl
4276: dd 7e 09     ld   a,(ix+$09)
4279: 3c           inc  a
427a: dd 77 09     ld   (ix+$09),a
427d: cb 66        bit  4,(hl)
427f: 20 10        jr   nz,$4291
4281: fe 10        cp   $10
4283: 30 0c        jr   nc,$4291
4285: fe 0f        cp   $0F
4287: 20 02        jr   nz,$428B
4289: cb e6        set  4,(hl)
428b: e6 18        and  $18
428d: 06 22        ld   b,$22
428f: 18 04        jr   $4295
4291: e6 08        and  $08
4293: 06 28        ld   b,$28
4295: 0f           rrca
4296: 0f           rrca
4297: 80           add  a,b
4298: cb 6e        bit  5,(hl)
429a: 20 02        jr   nz,$429E
429c: 3e 20        ld   a,$20
429e: 21 f7 2c     ld   hl,$2CF7
42a1: cd a1 2c     call $2CA1
42a4: dd cb 06 76  bit  6,(ix+$06)
42a8: c8           ret  z
42a9: dd cb 06 b6  res  6,(ix+$06)
42ad: 11 01 00     ld   de,$0001
42b0: cd 93 03     call $0393
42b3: 3e 0a        ld   a,$0A
42b5: c3 15 08     jp   $0815
42b8: af           xor  a
42b9: dd 77 01     ld   (ix+$01),a
42bc: dd 36 02 94  ld   (ix+$02),$94
42c0: dd 36 03 46  ld   (ix+$03),$46
42c4: dd 77 04     ld   (ix+$04),a
42c7: dd 36 06 80  ld   (ix+$06),$80
42cb: 3e 04        ld   a,$04
42cd: dd 77 0b     ld   (ix+$0b),a
42d0: dd 77 0c     ld   (ix+$0c),a
42d3: dd 77 0d     ld   (ix+$0d),a
42d6: dd 77 0e     ld   (ix+$0e),a
42d9: af           xor  a
42da: 21 3f c0     ld   hl,$C03F
42dd: 77           ld   (hl),a
42de: 23           inc  hl
42df: 77           ld   (hl),a
42e0: c9           ret
42e1: dd cb 06 76  bit  6,(ix+$06)
42e5: c2 be 43     jp   nz,$43BE
42e8: dd 7e 02     ld   a,(ix+$02)
42eb: c6 04        add  a,$04
42ed: fe f8        cp   $F8
42ef: d2 98 3e     jp   nc,$3E98
42f2: 3a d6 c0     ld   a,($C0D6)
42f5: e6 02        and  $02
42f7: 0f           rrca
42f8: c6 a0        add  a,$A0
42fa: dd 77 00     ld   (ix+$00),a
42fd: cd 02 04     call $0402
4300: 21 3f c0     ld   hl,$C03F
4303: 7e           ld   a,(hl)
4304: e6 03        and  $03
4306: 20 1e        jr   nz,$4326
4308: 23           inc  hl
4309: 7e           ld   a,(hl)
430a: b7           or   a
430b: cc 6b 43     call z,$436B
430e: 35           dec  (hl)
430f: 28 12        jr   z,$4323
4311: 01 cf ff     ld   bc,$FFCF
4314: 11 76 00     ld   de,$0076
4317: cd 7b 43     call $437B
431a: 7c           ld   a,h
431b: fe 58        cp   $58
431d: d8           ret  c
431e: 21 40 c0     ld   hl,$C040
4321: 36 00        ld   (hl),$00
4323: 2b           dec  hl
4324: 34           inc  (hl)
4325: c9           ret
4326: 3d           dec  a
4327: 20 22        jr   nz,$434B
4329: 11 96 43     ld   de,$4396
432c: 23           inc  hl
432d: 7e           ld   a,(hl)
432e: 3c           inc  a
432f: fe 50        cp   $50
4331: 38 05        jr   c,$4338
4333: af           xor  a
4334: 77           ld   (hl),a
4335: 2b           dec  hl
4336: 34           inc  (hl)
4337: c9           ret
4338: 77           ld   (hl),a
4339: e6 70        and  $70
433b: 0f           rrca
433c: 0f           rrca
433d: eb           ex   de,hl
433e: 5f           ld   e,a
433f: 16 00        ld   d,$00
4341: 19           add  hl,de
4342: 4e           ld   c,(hl)
4343: 23           inc  hl
4344: 46           ld   b,(hl)
4345: 23           inc  hl
4346: 5e           ld   e,(hl)
4347: 23           inc  hl
4348: 56           ld   d,(hl)
4349: 18 30        jr   $437B
434b: 3d           dec  a
434c: 20 18        jr   nz,$4366
434e: 23           inc  hl
434f: 7e           ld   a,(hl)
4350: b7           or   a
4351: cc 6b 43     call z,$436B
4354: 35           dec  (hl)
4355: 28 cc        jr   z,$4323
4357: 01 cf ff     ld   bc,$FFCF
435a: 11 8a ff     ld   de,$FF8A
435d: cd 7b 43     call $437B
4360: 7c           ld   a,h
4361: fe 20        cp   $20
4363: 38 b9        jr   c,$431E
4365: c9           ret
4366: 11 aa 43     ld   de,$43AA
4369: 18 c1        jr   $432C
436b: 3a 4f c2     ld   a,($C24F)
436e: ed 44        neg
4370: 47           ld   b,a
4371: 3a 52 c2     ld   a,($C252)
4374: 80           add  a,b
4375: e6 1f        and  $1F
4377: c6 20        add  a,$20
4379: 77           ld   (hl),a
437a: c9           ret
437b: dd 6e 01     ld   l,(ix+$01)
437e: dd 66 02     ld   h,(ix+$02)
4381: 09           add  hl,bc
4382: dd 75 01     ld   (ix+$01),l
4385: dd 74 02     ld   (ix+$02),h
4388: dd 6e 04     ld   l,(ix+$04)
438b: dd 66 05     ld   h,(ix+$05)
438e: 19           add  hl,de
438f: dd 75 04     ld   (ix+$04),l
4392: dd 74 05     ld   (ix+$05),h
4395: c9           ret
4396: a6           and  (hl)
4397: ff           rst  $38
4398: 5a           ld   e,d
4399: 00           nop
439a: 8a           adc  a,d
439b: ff           rst  $38
439c: 31 00 80     ld   sp,$8000
439f: ff           rst  $38
43a0: 00           nop
43a1: 00           nop
43a2: 8a           adc  a,d
43a3: ff           rst  $38
43a4: cf           rst  $08
43a5: ff           rst  $38
43a6: a6           and  (hl)
43a7: ff           rst  $38
43a8: a6           and  (hl)
43a9: ff           rst  $38
43aa: a6           and  (hl)
43ab: ff           rst  $38
43ac: a6           and  (hl)
43ad: ff           rst  $38
43ae: 8a           adc  a,d
43af: ff           rst  $38
43b0: cf           rst  $08
43b1: ff           rst  $38
43b2: 80           add  a,b
43b3: ff           rst  $38
43b4: 00           nop
43b5: 00           nop
43b6: 8a           adc  a,d
43b7: ff           rst  $38
43b8: 31 00 a6     ld   sp,$A600
43bb: ff           rst  $38
43bc: 5a           ld   e,d
43bd: 00           nop
43be: 3a 53 c2     ld   a,($C253)
43c1: 47           ld   b,a
43c2: e6 30        and  $30
43c4: 20 0e        jr   nz,$43D4
43c6: 11 00 03     ld   de,$0300
43c9: cd 93 03     call $0393
43cc: 3e 06        ld   a,$06
43ce: cd 15 08     call $0815
43d1: c3 98 3e     jp   $3E98
43d4: 3e 20        ld   a,$20
43d6: cb 68        bit  5,b
43d8: 20 01        jr   nz,$43DB
43da: 0f           rrca
43db: a8           xor  b
43dc: 32 53 c2     ld   ($C253),a
43df: e6 30        and  $30
43e1: 32 6a c2     ld   ($C26A),a
43e4: 21 21 c2     ld   hl,$C221
43e7: 34           inc  (hl)
43e8: 3e 07        ld   a,$07
43ea: cd 15 08     call $0815
43ed: c3 98 3e     jp   $3E98
43f0: 3a 2f c2     ld   a,($C22F)
43f3: e6 0f        and  $0F
43f5: 3a 3d c0     ld   a,($C03D)
43f8: c2 cf 04     jp   nz,$04CF
43fb: 3a 44 c2     ld   a,($C244)
43fe: e6 08        and  $08
4400: 3a 3d c0     ld   a,($C03D)
4403: c2 cf 04     jp   nz,$04CF
4406: af           xor  a
4407: 32 2f c2     ld   ($C22F),a
440a: dd 36 00 9d  ld   (ix+$00),$9D
440e: dd 36 01 00  ld   (ix+$01),$00
4412: dd 36 02 3e  ld   (ix+$02),$3E
4416: dd 36 03 48  ld   (ix+$03),$48
441a: dd cb 06 fe  set  7,(ix+$06)
441e: dd 36 0b 04  ld   (ix+$0b),$04
4422: dd 36 0c 04  ld   (ix+$0c),$04
4426: dd 36 0d 04  ld   (ix+$0d),$04
442a: dd 36 0e 04  ld   (ix+$0e),$04
442e: dd 36 17 00  ld   (ix+$17),$00
4432: dd 36 1c ff  ld   (ix+$1c),$FF
4436: dd 36 1d 00  ld   (ix+$1d),$00
443a: dd 36 1e 10  ld   (ix+$1e),$10
443e: dd 22 3f c0  ld   ($C03F),ix
4442: c3 02 04     jp   $0402
4445: cd e2 2a     call $2AE2
4448: dd 6e 04     ld   l,(ix+$04)
444b: dd 66 05     ld   h,(ix+$05)
444e: 11 80 ff     ld   de,$FF80
4451: 19           add  hl,de
4452: dd 75 04     ld   (ix+$04),l
4455: dd 74 05     ld   (ix+$05),h
4458: 7c           ld   a,h
4459: fe fc        cp   $FC
445b: c2 02 04     jp   nz,$0402
445e: cd 62 04     call $0462
4461: dd 36 06 00  ld   (ix+$06),$00
4465: 3a 3d c0     ld   a,($C03D)
4468: cd cf 04     call $04CF
446b: 3a 2f c2     ld   a,($C22F)
446e: fe 03        cp   $03
4470: c0           ret  nz
4471: 21 2a c2     ld   hl,$C22A
4474: 7e           ld   a,(hl)
4475: fe 05        cp   $05
4477: d0           ret  nc
4478: 34           inc  (hl)
4479: 3e 05        ld   a,$05
447b: cd 15 08     call $0815
447e: c3 f5 04     jp   $04F5
4481: dd 22 3f c0  ld   ($C03F),ix
4485: af           xor  a
4486: dd 77 01     ld   (ix+$01),a
4489: dd 36 02 94  ld   (ix+$02),$94
448d: dd 77 04     ld   (ix+$04),a
4490: dd 36 06 80  ld   (ix+$06),$80
4494: dd 77 0a     ld   (ix+$0a),a
4497: 3e 04        ld   a,$04
4499: dd 77 0b     ld   (ix+$0b),a
449c: dd 77 0c     ld   (ix+$0c),a
449f: dd 77 0d     ld   (ix+$0d),a
44a2: dd 77 0e     ld   (ix+$0e),a
44a5: dd 36 1c ff  ld   (ix+$1c),$FF
44a9: dd 36 1d 10  ld   (ix+$1d),$10
44ad: dd 36 1e 00  ld   (ix+$1e),$00
44b1: c3 9b 33     jp   $339B
44b4: dd 2a 3f c0  ld   ix,($C03F)
44b8: cd 9b 33     call $339B
44bb: dd 7e 02     ld   a,(ix+$02)
44be: c6 08        add  a,$08
44c0: fe f8        cp   $F8
44c2: d2 98 3e     jp   nc,$3E98
44c5: dd cb 06 76  bit  6,(ix+$06)
44c9: dd 7e 0a     ld   a,(ix+$0a)
44cc: 20 2a        jr   nz,$44F8
44ce: 3c           inc  a
44cf: fe c0        cp   $C0
44d1: 38 01        jr   c,$44D4
44d3: af           xor  a
44d4: dd 77 0a     ld   (ix+$0a),a
44d7: 4f           ld   c,a
44d8: 21 34 45     ld   hl,$4534
44db: e6 c0        and  $C0
44dd: 07           rlca
44de: 07           rlca
44df: 07           rlca
44e0: 07           rlca
44e1: 5f           ld   e,a
44e2: 16 00        ld   d,$00
44e4: 19           add  hl,de
44e5: 79           ld   a,c
44e6: e6 08        and  $08
44e8: 0f           rrca
44e9: 0f           rrca
44ea: 5f           ld   e,a
44eb: 19           add  hl,de
44ec: 7e           ld   a,(hl)
44ed: 23           inc  hl
44ee: dd 77 00     ld   (ix+$00),a
44f1: 7e           ld   a,(hl)
44f2: dd 77 03     ld   (ix+$03),a
44f5: c3 02 04     jp   $0402
44f8: f5           push af
44f9: 3a 3d c0     ld   a,($C03D)
44fc: cd cf 04     call $04CF
44ff: f1           pop  af
4500: 07           rlca
4501: 38 1a        jr   c,$451D
4503: 07           rlca
4504: 38 0d        jr   c,$4513
4506: 3e 03        ld   a,$03
4508: 01 01 00     ld   bc,$0001
450b: cd a9 04     call $04A9
450e: dc 2e 45     call c,$452E
4511: 18 12        jr   $4525
4513: 3e 03        ld   a,$03
4515: cd a6 04     call $04A6
4518: dc 2e 45     call c,$452E
451b: 18 08        jr   $4525
451d: 3e 1c        ld   a,$1C
451f: 01 81 3c     ld   bc,$3C81
4522: cd a9 04     call $04A9
4525: dd 36 06 08  ld   (ix+$06),$08
4529: 3e 06        ld   a,$06
452b: c3 15 08     jp   $0815
452e: 11 00 03     ld   de,$0300
4531: c3 93 03     jp   $0393
4534: f8           ret  m
4535: 46           ld   b,(hl)
4536: f9           ld   sp,hl
4537: 46           ld   b,(hl)
4538: fe 42        cp   $42
453a: ff           rst  $38
453b: 42           ld   b,d
453c: fa 48 fb     jp   m,$FB48
453f: 48           ld   c,b
4540: cd 81 44     call $4481
4543: dd 36 09 00  ld   (ix+$09),$00
4547: dd 36 03 4e  ld   (ix+$03),$4E
454b: c9           ret
454c: dd 2a 3f c0  ld   ix,($C03F)
4550: cd 9b 33     call $339B
4553: dd 4e 0a     ld   c,(ix+$0a)
4556: 0c           inc  c
4557: dd 71 0a     ld   (ix+$0a),c
455a: dd 7e 09     ld   a,(ix+$09)
455d: e6 03        and  $03
455f: 28 5d        jr   z,$45BE
4561: dd cb 06 76  bit  6,(ix+$06)
4565: 20 67        jr   nz,$45CE
4567: 3d           dec  a
4568: 20 18        jr   nz,$4582
456a: 79           ld   a,c
456b: fe 0f        cp   $0F
456d: 38 07        jr   c,$4576
456f: dd 34 09     inc  (ix+$09)
4572: dd 36 0a 00  ld   (ix+$0a),$00
4576: e6 0c        and  $0C
4578: 0f           rrca
4579: 0f           rrca
457a: c6 ce        add  a,$CE
457c: dd 77 00     ld   (ix+$00),a
457f: c3 02 04     jp   $0402
4582: 3d           dec  a
4583: 20 14        jr   nz,$4599
4585: 79           ld   a,c
4586: fe 60        cp   $60
4588: 38 07        jr   c,$4591
458a: dd 34 09     inc  (ix+$09)
458d: dd 36 0a 00  ld   (ix+$0a),$00
4591: e6 04        and  $04
4593: 0f           rrca
4594: 0f           rrca
4595: c6 d2        add  a,$D2
4597: 18 e3        jr   $457C
4599: 79           ld   a,c
459a: fe 0f        cp   $0F
459c: 38 16        jr   c,$45B4
459e: dd 7e 02     ld   a,(ix+$02)
45a1: fe 40        cp   $40
45a3: da 98 3e     jp   c,$3E98
45a6: dd cb 06 f6  set  6,(ix+$06)
45aa: dd 34 09     inc  (ix+$09)
45ad: dd 36 0a 00  ld   (ix+$0a),$00
45b1: c3 62 04     jp   $0462
45b4: e6 0c        and  $0C
45b6: 0f           rrca
45b7: 0f           rrca
45b8: ed 44        neg
45ba: c6 d1        add  a,$D1
45bc: 18 be        jr   $457C
45be: 79           ld   a,c
45bf: fe 40        cp   $40
45c1: d8           ret  c
45c2: dd 34 09     inc  (ix+$09)
45c5: dd 36 0a 00  ld   (ix+$0a),$00
45c9: dd cb 06 b6  res  6,(ix+$06)
45cd: c9           ret
45ce: 3a 30 c2     ld   a,($C230)
45d1: 3c           inc  a
45d2: fe 0a        cp   $0A
45d4: 38 0f        jr   c,$45E5
45d6: 21 2a c2     ld   hl,$C22A
45d9: 34           inc  (hl)
45da: cd f5 04     call $04F5
45dd: 3e 05        ld   a,$05
45df: cd 15 08     call $0815
45e2: af           xor  a
45e3: 18 07        jr   $45EC
45e5: f5           push af
45e6: 3e 06        ld   a,$06
45e8: cd 15 08     call $0815
45eb: f1           pop  af
45ec: 32 30 c2     ld   ($C230),a
45ef: 21 4a c2     ld   hl,$C24A
45f2: cb ce        set  1,(hl)
45f4: dd 36 06 08  ld   (ix+$06),$08
45f8: 3a 3d c0     ld   a,($C03D)
45fb: c3 cf 04     jp   $04CF
45fe: 5e           ld   e,(hl)
45ff: 47           ld   b,a
4600: 63           ld   h,e
4601: 47           ld   b,a
4602: 68           ld   l,b
4603: 47           ld   b,a
4604: 71           ld   (hl),c
4605: 47           ld   b,a
4606: 85           add  a,l
4607: 47           ld   b,a
4608: 91           sub  c
4609: 47           ld   b,a
460a: 9f           sbc  a,a
460b: 47           ld   b,a
460c: a6           and  (hl)
460d: 47           ld   b,a
460e: b8           cp   b
460f: 47           ld   b,a
4610: c5           push bc
4611: 47           ld   b,a
4612: d2 47 d4     jp   nc,$D447
4615: 47           ld   b,a
4616: dd           db   $dd
4617: 47           ld   b,a
4618: e4 47 eb     call po,$EB47
461b: 47           ld   b,a
461c: f4 47 07     call p,$0747
461f: 48           ld   c,b
4620: 12           ld   (de),a
4621: 48           ld   c,b
4622: 21 48 2f     ld   hl,$2F48
4625: 48           ld   c,b
4626: 36 48        ld   (hl),$48
4628: 3f           ccf
4629: 48           ld   c,b
462a: 54           ld   d,h
462b: 48           ld   c,b
462c: 6b           ld   l,e
462d: 48           ld   c,b
462e: 7e           ld   a,(hl)
462f: 48           ld   c,b
4630: 91           sub  c
4631: 48           ld   c,b
4632: 9d           sbc  a,l
4633: 48           ld   c,b
4634: a6           and  (hl)
4635: 48           ld   c,b
4636: b2           or   d
4637: 48           ld   c,b
4638: bb           cp   e
4639: 48           ld   c,b
463a: c4 48 cb     call nz,$CB48
463d: 48           ld   c,b
463e: d6 48        sub  $48
4640: ed 48        in   c,(c)
4642: 04           inc  b
4643: 49           ld   c,c
4644: 0d           dec  c
4645: 49           ld   c,c
4646: 14           inc  d
4647: 49           ld   c,c
4648: 19           add  hl,de
4649: 49           ld   c,c
464a: 1e 49        ld   e,$49
464c: 20 49        jr   nz,$4697
464e: 25           dec  h
464f: 49           ld   c,c
4650: 27           daa
4651: 49           ld   c,c
4652: 2c           inc  l
4653: 49           ld   c,c
4654: 33           inc  sp
4655: 49           ld   c,c
4656: 3a 49 43     ld   a,($4349)
4659: 49           ld   c,c
465a: 4a           ld   c,d
465b: 49           ld   c,c
465c: 51           ld   d,c
465d: 49           ld   c,c
465e: 5e           ld   e,(hl)
465f: 49           ld   c,c
4660: 69           ld   l,c
4661: 49           ld   c,c
4662: 6e           ld   l,(hl)
4663: 49           ld   c,c
4664: 77           ld   (hl),a
4665: 49           ld   c,c
4666: 7e           ld   a,(hl)
4667: 49           ld   c,c
4668: 85           add  a,l
4669: 49           ld   c,c
466a: 8c           adc  a,h
466b: 49           ld   c,c
466c: 93           sub  e
466d: 49           ld   c,c
466e: 9a           sbc  a,d
466f: 49           ld   c,c
4670: a1           and  c
4671: 49           ld   c,c
4672: a8           xor  b
4673: 49           ld   c,c
4674: af           xor  a
4675: 49           ld   c,c
4676: b6           or   (hl)
4677: 49           ld   c,c
4678: bd           cp   l
4679: 49           ld   c,c
467a: c4 49 cf     call nz,$CF49
467d: 49           ld   c,c
467e: d8           ret  c
467f: 49           ld   c,c
4680: e1           pop  hl
4681: 49           ld   c,c
4682: ea 49 f1     jp   pe,$F149
4685: 49           ld   c,c
4686: f8           ret  m
4687: 49           ld   c,c
4688: ff           rst  $38
4689: 49           ld   c,c
468a: 0a           ld   a,(bc)
468b: 4a           ld   c,d
468c: 11 4a 18     ld   de,$184A
468f: 4a           ld   c,d
4690: 1f           rra
4691: 4a           ld   c,d
4692: 26 4a        ld   h,$4A
4694: 2f           cpl
4695: 4a           ld   c,d
4696: 38 4a        jr   c,$46E2
4698: 43           ld   b,e
4699: 4a           ld   c,d
469a: 48           ld   c,b
469b: 4a           ld   c,d
469c: 4d           ld   c,l
469d: 4a           ld   c,d
469e: 4f           ld   c,a
469f: 4a           ld   c,d
46a0: 53           ld   d,e
46a1: 4a           ld   c,d
46a2: 55           ld   d,l
46a3: 4a           ld   c,d
46a4: 62           ld   h,d
46a5: 4a           ld   c,d
46a6: 69           ld   l,c
46a7: 4a           ld   c,d
46a8: 70           ld   (hl),b
46a9: 4a           ld   c,d
46aa: 77           ld   (hl),a
46ab: 4a           ld   c,d
46ac: 7e           ld   a,(hl)
46ad: 4a           ld   c,d
46ae: 89           adc  a,c
46af: 4a           ld   c,d
46b0: 94           sub  h
46b1: 4a           ld   c,d
46b2: a1           and  c
46b3: 4a           ld   c,d
46b4: b4           or   h
46b5: 4a           ld   c,d
46b6: c1           pop  bc
46b7: 4a           ld   c,d
46b8: d4 4a df     call nc,$DF4A
46bb: 4a           ld   c,d
46bc: ee 4a        xor  $4A
46be: 09           add  hl,bc
46bf: 4b           ld   c,e
46c0: 12           ld   (de),a
46c1: 4b           ld   c,e
46c2: 17           rla
46c3: 4b           ld   c,e
46c4: 22 4b 2d     ld   ($2D4B),hl
46c7: 4b           ld   c,e
46c8: 38 4b        jr   c,$4715
46ca: 3f           ccf
46cb: 4b           ld   c,e
46cc: 46           ld   b,(hl)
46cd: 4b           ld   c,e
46ce: 4d           ld   c,l
46cf: 4b           ld   c,e
46d0: 54           ld   d,h
46d1: 4b           ld   c,e
46d2: 63           ld   h,e
46d3: 4b           ld   c,e
46d4: 72           ld   (hl),d
46d5: 4b           ld   c,e
46d6: 81           add  a,c
46d7: 4b           ld   c,e
46d8: 88           adc  a,b
46d9: 4b           ld   c,e
46da: 8f           adc  a,a
46db: 4b           ld   c,e
46dc: 93           sub  e
46dd: 4b           ld   c,e
46de: a2           and  d
46df: 4b           ld   c,e
46e0: ae           xor  (hl)
46e1: 4b           ld   c,e
46e2: b5           or   l
46e3: 4b           ld   c,e
46e4: bc           cp   h
46e5: 4b           ld   c,e
46e6: c9           ret
46e7: 4b           ld   c,e
46e8: d4 4b dd     call nc,$DD4B
46eb: 4b           ld   c,e
46ec: e4 4b ef     call po,$EF4B
46ef: 4b           ld   c,e
46f0: f6 4b        or   $4B
46f2: fb           ei
46f3: 4b           ld   c,e
46f4: 02           ld   (bc),a
46f5: 4c           ld   c,h
46f6: 0d           dec  c
46f7: 4c           ld   c,h
46f8: 14           inc  d
46f9: 4c           ld   c,h
46fa: 23           inc  hl
46fb: 4c           ld   c,h
46fc: 2a 4c 2c     ld   hl,($2C4C)
46ff: 4c           ld   c,h
4700: 31 4c 36     ld   sp,$364C
4703: 4c           ld   c,h
4704: 38 4c        jr   c,$4752
4706: 3d           dec  a
4707: 4c           ld   c,h
4708: 44           ld   b,h
4709: 4c           ld   c,h
470a: 4b           ld   c,e
470b: 4c           ld   c,h
470c: 50           ld   d,b
470d: 4c           ld   c,h
470e: 52           ld   d,d
470f: 4c           ld   c,h
4710: 57           ld   d,a
4711: 4c           ld   c,h
4712: 5c           ld   e,h
4713: 4c           ld   c,h
4714: 5e           ld   e,(hl)
4715: 4c           ld   c,h
4716: 63           ld   h,e
4717: 4c           ld   c,h
4718: 6a           ld   l,d
4719: 4c           ld   c,h
471a: 71           ld   (hl),c
471b: 4c           ld   c,h
471c: 78           ld   a,b
471d: 4c           ld   c,h
471e: 7f           ld   a,a
471f: 4c           ld   c,h
4720: 86           add  a,(hl)
4721: 4c           ld   c,h
4722: 8d           adc  a,l
4723: 4c           ld   c,h
4724: 94           sub  h
4725: 4c           ld   c,h
4726: 9b           sbc  a,e
4727: 4c           ld   c,h
4728: a6           and  (hl)
4729: 4c           ld   c,h
472a: ad           xor  l
472b: 4c           ld   c,h
472c: b4           or   h
472d: 4c           ld   c,h
472e: bb           cp   e
472f: 4c           ld   c,h
4730: d2 4c e3     jp   nc,$E34C
4733: 4c           ld   c,h
4734: f4 4c 09     call p,$094C
4737: 4d           ld   c,l
4738: 18 4d        jr   $4787
473a: 1f           rra
473b: 4d           ld   c,l
473c: 26 4d        ld   h,$4D
473e: 2d           dec  l
473f: 4d           ld   c,l
4740: 34           inc  (hl)
4741: 4d           ld   c,l
4742: 3f           ccf
4743: 4d           ld   c,l
4744: 46           ld   b,(hl)
4745: 4d           ld   c,l
4746: 46           ld   b,(hl)
4747: 4d           ld   c,l
4748: 46           ld   b,(hl)
4749: 4d           ld   c,l
474a: 46           ld   b,(hl)
474b: 4d           ld   c,l
474c: 46           ld   b,(hl)
474d: 4d           ld   c,l
474e: 46           ld   b,(hl)
474f: 4d           ld   c,l
4750: 46           ld   b,(hl)
4751: 4d           ld   c,l
4752: 46           ld   b,(hl)
4753: 4d           ld   c,l
4754: 46           ld   b,(hl)
4755: 4d           ld   c,l
4756: 46           ld   b,(hl)
4757: 4d           ld   c,l
4758: 46           ld   b,(hl)
4759: 4d           ld   c,l
475a: 46           ld   b,(hl)
475b: 4d           ld   c,l
475c: 46           ld   b,(hl)
475d: 4d           ld   c,l
475e: 97           sub  a
475f: 10 80        djnz $46E1
4761: 64           ld   h,h
4762: 4d           ld   c,l
4763: 97           sub  a
4764: 10 80        djnz $46E6
4766: 48           ld   c,b
4767: 4d           ld   c,l
4768: f9           ld   sp,hl
4769: 00           nop
476a: 01 00 01     ld   bc,$0100
476d: 30 80        jr   nc,$46EF
476f: 46           ld   b,(hl)
4770: 4d           ld   c,l
4771: 97           sub  a
4772: 08           ex   af,af'
4773: 00           nop
4774: a0           and  b
4775: 21 90 c0     ld   hl,$C090
4778: 4c           ld   c,h
4779: 4d           ld   c,l
477a: 21 a6 00     ld   hl,$00A6
477d: 10 61        djnz $47E0
477f: bb           cp   e
4780: 21 36 80     ld   hl,$8036
4783: 5d           ld   e,l
4784: 4d           ld   c,l
4785: 4e           ld   c,(hl)
4786: 18 61        jr   $47E9
4788: c7           rst  $00
4789: c0           ret  nz
478a: 56           ld   d,(hl)
478b: 4d           ld   c,l
478c: 61           ld   h,c
478d: 60           ld   h,b
478e: 80           add  a,b
478f: 64           ld   h,h
4790: 4d           ld   c,l
4791: 97           sub  a
4792: 10 41        djnz $47D5
4794: d3 23        out  ($23),a
4796: 00           nop
4797: 21 85 c0     ld   hl,$C085
479a: 9f           sbc  a,a
479b: 47           ld   b,a
479c: 80           add  a,b
479d: 4c           ld   c,h
479e: 4d           ld   c,l
479f: 21 23 03     ld   hl,$0323
47a2: 00           nop
47a3: 80           add  a,b
47a4: 46           ld   b,(hl)
47a5: 4d           ld   c,l
47a6: f9           ld   sp,hl
47a7: 00           nop
47a8: 01 e7 c0     ld   bc,$C0E7
47ab: b8           cp   b
47ac: 47           ld   b,a
47ad: 22 00 21     ld   ($2100),hl
47b0: 74           ld   (hl),h
47b1: 03           inc  bc
47b2: 00           nop
47b3: 01 00 80     ld   bc,$8000
47b6: 46           ld   b,(hl)
47b7: 4d           ld   c,l
47b8: 01 1d 63     ld   bc,$631D
47bb: 00           nop
47bc: 61           ld   h,c
47bd: 40           ld   b,b
47be: 02           ld   (bc),a
47bf: 00           nop
47c0: 01 50 80     ld   bc,$8050
47c3: 46           ld   b,(hl)
47c4: 4d           ld   c,l
47c5: 97           sub  a
47c6: 10 41        djnz $4809
47c8: 47           ld   b,a
47c9: 62           ld   h,d
47ca: 00           nop
47cb: 61           ld   h,c
47cc: 00           nop
47cd: 61           ld   h,c
47ce: 33           inc  sp
47cf: 80           add  a,b
47d0: 51           ld   d,c
47d1: 4d           ld   c,l
47d2: 97           sub  a
47d3: 10 41        djnz $4816
47d5: 57           ld   d,a
47d6: 62           ld   h,d
47d7: 00           nop
47d8: 61           ld   h,c
47d9: 33           inc  sp
47da: 80           add  a,b
47db: 51           ld   d,c
47dc: 4d           ld   c,l
47dd: 97           sub  a
47de: 10 41        djnz $4821
47e0: 95           sub  l
47e1: 80           add  a,b
47e2: d4 47 97     call nc,$9747
47e5: 10 00        djnz $47E7
47e7: 00           nop
47e8: 80           add  a,b
47e9: 48           ld   c,b
47ea: 4d           ld   c,l
47eb: f9           ld   sp,hl
47ec: 00           nop
47ed: 01 00 01     ld   bc,$0100
47f0: 00           nop
47f1: 80           add  a,b
47f2: 64           ld   h,h
47f3: 4d           ld   c,l
47f4: f9           ld   sp,hl
47f5: 00           nop
47f6: 01 00 01     ld   bc,$0100
47f9: 0b           dec  bc
47fa: 73           ld   (hl),e
47fb: 00           nop
47fc: 71           ld   (hl),c
47fd: 44           ld   b,h
47fe: 02           ld   (bc),a
47ff: 00           nop
4800: 01 bb 00     ld   bc,$00BB
4803: 00           nop
4804: 80           add  a,b
4805: 48           ld   c,b
4806: 4d           ld   c,l
4807: 97           sub  a
4808: 10 41        djnz $484B
480a: 29           add  hl,hl
480b: 00           nop
480c: 00           nop
480d: 01 e3 80     ld   bc,$80E3
4810: 48           ld   c,b
4811: 4d           ld   c,l
4812: 97           sub  a
4813: 10 41        djnz $4856
4815: 1b           dec  de
4816: 23           inc  hl
4817: 00           nop
4818: 21 36 42     ld   hl,$4236
481b: 00           nop
481c: 41           ld   b,c
481d: 29           add  hl,hl
481e: 80           add  a,b
481f: 64           ld   h,h
4820: 4d           ld   c,l
4821: 97           sub  a
4822: 10 00        djnz $4824
4824: 00           nop
4825: 00           nop
4826: 00           nop
4827: 01 43 c0     ld   bc,$C043
482a: 48           ld   c,b
482b: 4d           ld   c,l
482c: 80           add  a,b
482d: 64           ld   h,h
482e: 4d           ld   c,l
482f: 97           sub  a
4830: 10 41        djnz $4873
4832: 6a           ld   l,d
4833: 80           add  a,b
4834: 64           ld   h,h
4835: 4d           ld   c,l
4836: 97           sub  a
4837: 08           ex   af,af'
4838: 00           nop
4839: 20 21        jr   nz,$485C
483b: 5e           ld   e,(hl)
483c: 80           add  a,b
483d: 64           ld   h,h
483e: 4d           ld   c,l
483f: 97           sub  a
4840: 00           nop
4841: 00           nop
4842: 00           nop
4843: 01 4c 73     ld   bc,$734C
4846: 00           nop
4847: 71           ld   (hl),c
4848: 6a           ld   l,d
4849: 02           ld   (bc),a
484a: 00           nop
484b: 01 5e 63     ld   bc,$635E
484e: 00           nop
484f: 61           ld   h,c
4850: 50           ld   d,b
4851: 80           add  a,b
4852: 64           ld   h,h
4853: 4d           ld   c,l
4854: 5e           ld   e,(hl)
4855: 08           ex   af,af'
4856: 21 c4 03     ld   hl,$03C4
4859: 00           nop
485a: 01 86 73     ld   bc,$7386
485d: 00           nop
485e: 71           ld   (hl),c
485f: 6a           ld   l,d
4860: 02           ld   (bc),a
4861: 00           nop
4862: 01 50 63     ld   bc,$6350
4865: 00           nop
4866: 61           ld   h,c
4867: 18 80        jr   $47E9
4869: 64           ld   h,h
486a: 4d           ld   c,l
486b: 4e           ld   c,(hl)
486c: 08           ex   af,af'
486d: 21 c4 03     ld   hl,$03C4
4870: 00           nop
4871: 01 86 73     ld   bc,$7386
4874: 00           nop
4875: 71           ld   (hl),c
4876: 6a           ld   l,d
4877: 02           ld   (bc),a
4878: 00           nop
4879: 01 28 80     ld   bc,$8028
487c: 64           ld   h,h
487d: 4d           ld   c,l
487e: 3e 08        ld   a,$08
4880: 21 c4 03     ld   hl,$03C4
4883: 00           nop
4884: 01 86 73     ld   bc,$7386
4887: 00           nop
4888: 71           ld   (hl),c
4889: 58           ld   e,b
488a: 31 50 71     ld   sp,$7150
488d: 58           ld   e,b
488e: 80           add  a,b
488f: 64           ld   h,h
4890: 4d           ld   c,l
4891: 97           sub  a
4892: 18 c0        jr   $4854
4894: 51           ld   d,c
4895: 4d           ld   c,l
4896: 00           nop
4897: 60           ld   h,b
4898: 21 86 80     ld   hl,$8086
489b: 64           ld   h,h
489c: 4d           ld   c,l
489d: 97           sub  a
489e: 10 00        djnz $48A0
48a0: 30 41        jr   nc,$48E3
48a2: 78           ld   a,b
48a3: 80           add  a,b
48a4: 64           ld   h,h
48a5: 4d           ld   c,l
48a6: 97           sub  a
48a7: 08           ex   af,af'
48a8: 00           nop
48a9: 70           ld   (hl),b
48aa: 21 a4 c0     ld   hl,$C0A4
48ad: 4c           ld   c,h
48ae: 4d           ld   c,l
48af: 80           add  a,b
48b0: 64           ld   h,h
48b1: 4d           ld   c,l
48b2: 97           sub  a
48b3: 08           ex   af,af'
48b4: 00           nop
48b5: 30 21        jr   nc,$48D8
48b7: 20 80        jr   nz,$4839
48b9: 4c           ld   c,h
48ba: 4d           ld   c,l
48bb: 97           sub  a
48bc: 08           ex   af,af'
48bd: 00           nop
48be: 58           ld   e,b
48bf: 21 60 80     ld   hl,$8060
48c2: 4c           ld   c,h
48c3: 4d           ld   c,l
48c4: 58           ld   e,b
48c5: 08           ex   af,af'
48c6: 21 83 80     ld   hl,$8083
48c9: 64           ld   h,h
48ca: 4d           ld   c,l
48cb: 2e 08        ld   l,$08
48cd: 21 c4 03     ld   hl,$03C4
48d0: 00           nop
48d1: 01 60 80     ld   bc,$8060
48d4: 64           ld   h,h
48d5: 4d           ld   c,l
48d6: f9           ld   sp,hl
48d7: 00           nop
48d8: 01 00 01     ld   bc,$0100
48db: 0b           dec  bc
48dc: 73           ld   (hl),e
48dd: 00           nop
48de: 71           ld   (hl),c
48df: 86           add  a,(hl)
48e0: 02           ld   (bc),a
48e1: 00           nop
48e2: 01 55 22     ld   bc,$2255
48e5: 00           nop
48e6: 21 ca 42     ld   hl,$42CA
48e9: 00           nop
48ea: 80           add  a,b
48eb: 48           ld   c,b
48ec: 4d           ld   c,l
48ed: f9           ld   sp,hl
48ee: 00           nop
48ef: 01 00 01     ld   bc,$0100
48f2: 0b           dec  bc
48f3: 73           ld   (hl),e
48f4: 00           nop
48f5: 71           ld   (hl),c
48f6: c8           ret  z
48f7: 02           ld   (bc),a
48f8: 00           nop
48f9: 01 20 22     ld   bc,$2220
48fc: 00           nop
48fd: 21 f0 03     ld   hl,$03F0
4900: 00           nop
4901: 80           add  a,b
4902: 46           ld   b,(hl)
4903: 4d           ld   c,l
4904: f9           ld   sp,hl
4905: 00           nop
4906: 01 00 01     ld   bc,$0100
4909: 00           nop
490a: 80           add  a,b
490b: 64           ld   h,h
490c: 4d           ld   c,l
490d: 97           sub  a
490e: 10 41        djnz $4951
4910: 6a           ld   l,d
4911: 80           add  a,b
4912: 64           ld   h,h
4913: 4d           ld   c,l
4914: 97           sub  a
4915: 08           ex   af,af'
4916: 80           add  a,b
4917: 20 49        jr   nz,$4962
4919: 84           add  a,h
491a: 18 80        jr   $489C
491c: 27           daa
491d: 49           ld   c,c
491e: 70           ld   (hl),b
491f: 08           ex   af,af'
4920: 21 c8 80     ld   hl,$80C8
4923: 4c           ld   c,h
4924: 4d           ld   c,l
4925: 5c           ld   e,h
4926: 18 61        jr   $4989
4928: c8           ret  z
4929: 80           add  a,b
492a: 51           ld   d,c
492b: 4d           ld   c,l
492c: 48           ld   c,b
492d: 08           ex   af,af'
492e: 21 ae 80     ld   hl,$80AE
4931: 64           ld   h,h
4932: 4d           ld   c,l
4933: 34           inc  (hl)
4934: 18 61        jr   $4997
4936: ae           xor  (hl)
4937: 80           add  a,b
4938: 64           ld   h,h
4939: 4d           ld   c,l
493a: 97           sub  a
493b: 18 61        jr   $499E
493d: 00           nop
493e: 61           ld   h,c
493f: 5b           ld   e,e
4940: 80           add  a,b
4941: 64           ld   h,h
4942: 4d           ld   c,l
4943: 97           sub  a
4944: 08           ex   af,af'
4945: 21 93 80     ld   hl,$8093
4948: 64           ld   h,h
4949: 4d           ld   c,l
494a: 97           sub  a
494b: 18 61        jr   $49AE
494d: 93           sub  e
494e: 80           add  a,b
494f: 64           ld   h,h
4950: 4d           ld   c,l
4951: 7f           ld   a,a
4952: 18 61        jr   $49B5
4954: 00           nop
4955: 61           ld   h,c
4956: 26 02        ld   h,$02
4958: 00           nop
4959: 01 78 80     ld   bc,$8078
495c: 64           ld   h,h
495d: 4d           ld   c,l
495e: 97           sub  a
495f: 14           inc  d
4960: 51           ld   d,c
4961: 11 43 00     ld   de,$0043
4964: 41           ld   b,c
4965: 43           ld   b,e
4966: 80           add  a,b
4967: 64           ld   h,h
4968: 4d           ld   c,l
4969: 97           sub  a
496a: 08           ex   af,af'
496b: 80           add  a,b
496c: 64           ld   h,h
496d: 4d           ld   c,l
496e: 97           sub  a
496f: 08           ex   af,af'
4970: 00           nop
4971: 40           ld   b,b
4972: 21 86 80     ld   hl,$8086
4975: 64           ld   h,h
4976: 4d           ld   c,l
4977: 48           ld   c,b
4978: 08           ex   af,af'
4979: 21 bb 80     ld   hl,$80BB
497c: 64           ld   h,h
497d: 4d           ld   c,l
497e: 38 08        jr   c,$4988
4980: 21 78 80     ld   hl,$8078
4983: 64           ld   h,h
4984: 4d           ld   c,l
4985: 97           sub  a
4986: 0c           inc  c
4987: 31 44 80     ld   sp,$8044
498a: 64           ld   h,h
498b: 4d           ld   c,l
498c: 97           sub  a
498d: 14           inc  d
498e: 51           ld   d,c
498f: 44           ld   b,h
4990: 80           add  a,b
4991: 64           ld   h,h
4992: 4d           ld   c,l
4993: 48           ld   c,b
4994: 18 61        jr   $49F7
4996: 93           sub  e
4997: 80           add  a,b
4998: 64           ld   h,h
4999: 4d           ld   c,l
499a: 28 04        jr   z,$49A0
499c: 11 d9 80     ld   de,$80D9
499f: 64           ld   h,h
49a0: 4d           ld   c,l
49a1: 38 04        jr   c,$49A7
49a3: 11 d9 80     ld   de,$80D9
49a6: 64           ld   h,h
49a7: 4d           ld   c,l
49a8: 28 1c        jr   z,$49C6
49aa: 71           ld   (hl),c
49ab: d9           exx
49ac: 80           add  a,b
49ad: 64           ld   h,h
49ae: 4d           ld   c,l
49af: 38 1c        jr   c,$49CD
49b1: 71           ld   (hl),c
49b2: d9           exx
49b3: 80           add  a,b
49b4: 64           ld   h,h
49b5: 4d           ld   c,l
49b6: 70           ld   (hl),b
49b7: 08           ex   af,af'
49b8: 21 29 80     ld   hl,$8029
49bb: 64           ld   h,h
49bc: 4d           ld   c,l
49bd: 70           ld   (hl),b
49be: 18 61        jr   $4A21
49c0: 29           add  hl,hl
49c1: 80           add  a,b
49c2: 64           ld   h,h
49c3: 4d           ld   c,l
49c4: 6b           ld   l,e
49c5: 18 61        jr   $4A28
49c7: 5e           ld   e,(hl)
49c8: 02           ld   (bc),a
49c9: 00           nop
49ca: 01 78 80     ld   bc,$8078
49cd: 64           ld   h,h
49ce: 4d           ld   c,l
49cf: 57           ld   d,a
49d0: 18 61        jr   $4A33
49d2: 00           nop
49d3: 61           ld   h,c
49d4: 18 80        jr   $4956
49d6: 64           ld   h,h
49d7: 4d           ld   c,l
49d8: 97           sub  a
49d9: 08           ex   af,af'
49da: 21 00 21     ld   hl,$2100
49dd: 5b           ld   e,e
49de: 80           add  a,b
49df: 64           ld   h,h
49e0: 4d           ld   c,l
49e1: 73           ld   (hl),e
49e2: 18 61        jr   $4A45
49e4: 00           nop
49e5: 61           ld   h,c
49e6: 18 80        jr   $4968
49e8: 64           ld   h,h
49e9: 4d           ld   c,l
49ea: 43           ld   b,e
49eb: 08           ex   af,af'
49ec: 21 51 80     ld   hl,$8051
49ef: 64           ld   h,h
49f0: 4d           ld   c,l
49f1: 43           ld   b,e
49f2: 18 61        jr   $4A55
49f4: 51           ld   d,c
49f5: 80           add  a,b
49f6: 64           ld   h,h
49f7: 4d           ld   c,l
49f8: 5c           ld   e,h
49f9: 18 61        jr   $4A5C
49fb: c8           ret  z
49fc: 80           add  a,b
49fd: 64           ld   h,h
49fe: 4d           ld   c,l
49ff: 4c           ld   c,h
4a00: 18 61        jr   $4A63
4a02: 5e           ld   e,(hl)
4a03: 43           ld   b,e
4a04: 00           nop
4a05: 41           ld   b,c
4a06: 5e           ld   e,(hl)
4a07: 80           add  a,b
4a08: 64           ld   h,h
4a09: 4d           ld   c,l
4a0a: 3c           inc  a
4a0b: 18 61        jr   $4A6E
4a0d: 86           add  a,(hl)
4a0e: 80           add  a,b
4a0f: 64           ld   h,h
4a10: 4d           ld   c,l
4a11: 2c           inc  l
4a12: 18 61        jr   $4A75
4a14: 43           ld   b,e
4a15: 80           add  a,b
4a16: 64           ld   h,h
4a17: 4d           ld   c,l
4a18: 3c           inc  a
4a19: 08           ex   af,af'
4a1a: 21 36 80     ld   hl,$8036
4a1d: 64           ld   h,h
4a1e: 4d           ld   c,l
4a1f: 97           sub  a
4a20: 00           nop
4a21: 00           nop
4a22: c0           ret  nz
4a23: 80           add  a,b
4a24: 55           ld   d,l
4a25: 4a           ld   c,d
4a26: 97           sub  a
4a27: 18 00        jr   $4A29
4a29: c0           ret  nz
4a2a: 61           ld   h,c
4a2b: 5e           ld   e,(hl)
4a2c: 80           add  a,b
4a2d: 53           ld   d,e
4a2e: 4a           ld   c,d
4a2f: 97           sub  a
4a30: 18 00        jr   $4A32
4a32: c0           ret  nz
4a33: 61           ld   h,c
4a34: f0           ret  p
4a35: 80           add  a,b
4a36: 53           ld   d,e
4a37: 4a           ld   c,d
4a38: 97           sub  a
4a39: 18 00        jr   $4A3B
4a3b: c0           ret  nz
4a3c: 61           ld   h,c
4a3d: 00           nop
4a3e: 61           ld   h,c
4a3f: 4e           ld   c,(hl)
4a40: 80           add  a,b
4a41: 53           ld   d,e
4a42: 4a           ld   c,d
4a43: 68           ld   l,b
4a44: 18 80        jr   $49C6
4a46: 4f           ld   c,a
4a47: 4a           ld   c,d
4a48: 58           ld   e,b
4a49: 18 80        jr   $49CB
4a4b: 4f           ld   c,a
4a4c: 4a           ld   c,d
4a4d: 48           ld   c,b
4a4e: 18 61        jr   $4AB1
4a50: 00           nop
4a51: 61           ld   h,c
4a52: 6c           ld   l,h
4a53: 02           ld   (bc),a
4a54: 00           nop
4a55: 01 c8 12     ld   bc,$12C8
4a58: 00           nop
4a59: 11 76 22     ld   de,$2276
4a5c: 00           nop
4a5d: 21 f0 80     ld   hl,$80F0
4a60: 4c           ld   c,h
4a61: 4d           ld   c,l
4a62: 97           sub  a
4a63: 08           ex   af,af'
4a64: 21 43 80     ld   hl,$8043
4a67: 4c           ld   c,h
4a68: 4d           ld   c,l
4a69: 64           ld   h,h
4a6a: 08           ex   af,af'
4a6b: 21 a0 80     ld   hl,$80A0
4a6e: 64           ld   h,h
4a6f: 4d           ld   c,l
4a70: 54           ld   d,h
4a71: 08           ex   af,af'
4a72: 21 5e 80     ld   hl,$805E
4a75: 64           ld   h,h
4a76: 4d           ld   c,l
4a77: 64           ld   h,h
4a78: 18 61        jr   $4ADB
4a7a: 5e           ld   e,(hl)
4a7b: 80           add  a,b
4a7c: 64           ld   h,h
4a7d: 4d           ld   c,l
4a7e: 97           sub  a
4a7f: 10 41        djnz $4AC2
4a81: 93           sub  e
4a82: 23           inc  hl
4a83: 00           nop
4a84: 21 36 80     ld   hl,$8036
4a87: 64           ld   h,h
4a88: 4d           ld   c,l
4a89: 97           sub  a
4a8a: 10 41        djnz $4ACD
4a8c: 93           sub  e
4a8d: 62           ld   h,d
4a8e: 00           nop
4a8f: 61           ld   h,c
4a90: 36 80        ld   (hl),$80
4a92: 64           ld   h,h
4a93: 4d           ld   c,l
4a94: 34           inc  (hl)
4a95: 08           ex   af,af'
4a96: 21 6a 03     ld   hl,$036A
4a99: 00           nop
4a9a: 01 00 01     ld   bc,$0100
4a9d: 83           add  a,e
4a9e: 80           add  a,b
4a9f: 64           ld   h,h
4aa0: 4d           ld   c,l
4aa1: 34           inc  (hl)
4aa2: 18 61        jr   $4B05
4aa4: 38 02        jr   c,$4AA8
4aa6: 00           nop
4aa7: 01 b0 73     ld   bc,$73B0
4aaa: 00           nop
4aab: 71           ld   (hl),c
4aac: 90           sub  b
4aad: 02           ld   (bc),a
4aae: 00           nop
4aaf: 01 6a 80     ld   bc,$806A
4ab2: 64           ld   h,h
4ab3: 4d           ld   c,l
4ab4: 24           inc  h
4ab5: 08           ex   af,af'
4ab6: 21 6a 03     ld   hl,$036A
4ab9: 00           nop
4aba: 01 00 01     ld   bc,$0100
4abd: 40           ld   b,b
4abe: 80           add  a,b
4abf: 64           ld   h,h
4ac0: 4d           ld   c,l
4ac1: 24           inc  h
4ac2: 18 61        jr   $4B25
4ac4: 38 02        jr   c,$4AC8
4ac6: 00           nop
4ac7: 01 b0 73     ld   bc,$73B0
4aca: 00           nop
4acb: 71           ld   (hl),c
4acc: 90           sub  b
4acd: 02           ld   (bc),a
4ace: 00           nop
4acf: 01 29 80     ld   bc,$8029
4ad2: 64           ld   h,h
4ad3: 4d           ld   c,l
4ad4: 14           inc  d
4ad5: 08           ex   af,af'
4ad6: 21 6a 03     ld   hl,$036A
4ad9: 00           nop
4ada: 01 00 80     ld   bc,$8000
4add: 64           ld   h,h
4ade: 4d           ld   c,l
4adf: 14           inc  d
4ae0: 18 61        jr   $4B43
4ae2: 38 02        jr   c,$4AE6
4ae4: 00           nop
4ae5: 01 b0 73     ld   bc,$73B0
4ae8: 00           nop
4ae9: 71           ld   (hl),c
4aea: 54           ld   d,h
4aeb: 80           add  a,b
4aec: 64           ld   h,h
4aed: 4d           ld   c,l
4aee: f9           ld   sp,hl
4aef: 00           nop
4af0: 01 93 63     ld   bc,$6393
4af3: 00           nop
4af4: 61           ld   h,c
4af5: 51           ld   d,c
4af6: 72           ld   (hl),d
4af7: 00           nop
4af8: 71           ld   (hl),c
4af9: 76           halt
4afa: 02           ld   (bc),a
4afb: 00           nop
4afc: 01 f8 12     ld   bc,$12F8
4aff: 00           nop
4b00: 11 65 22     ld   de,$2265
4b03: 00           nop
4b04: 21 d6 80     ld   hl,$80D6
4b07: 4c           ld   c,h
4b08: 4d           ld   c,l
4b09: 97           sub  a
4b0a: 08           ex   af,af'
4b0b: 00           nop
4b0c: 10 21        djnz $4B2F
4b0e: 90           sub  b
4b0f: 80           add  a,b
4b10: 64           ld   h,h
4b11: 4d           ld   c,l
4b12: 97           sub  a
4b13: 0c           inc  c
4b14: 80           add  a,b
4b15: 64           ld   h,h
4b16: 4d           ld   c,l
4b17: 97           sub  a
4b18: 10 41        djnz $4B5B
4b1a: 5e           ld   e,(hl)
4b1b: 23           inc  hl
4b1c: 00           nop
4b1d: 21 c8 80     ld   hl,$80C8
4b20: 64           ld   h,h
4b21: 4d           ld   c,l
4b22: 97           sub  a
4b23: 10 41        djnz $4B66
4b25: 93           sub  e
4b26: 23           inc  hl
4b27: 00           nop
4b28: 21 86 80     ld   hl,$8086
4b2b: 64           ld   h,h
4b2c: 4d           ld   c,l
4b2d: 97           sub  a
4b2e: 10 41        djnz $4B71
4b30: c8           ret  z
4b31: 23           inc  hl
4b32: 00           nop
4b33: 21 43 80     ld   hl,$8043
4b36: 64           ld   h,h
4b37: 4d           ld   c,l
4b38: 97           sub  a
4b39: 10 41        djnz $4B7C
4b3b: a0           and  b
4b3c: 80           add  a,b
4b3d: 64           ld   h,h
4b3e: 4d           ld   c,l
4b3f: 68           ld   l,b
4b40: 18 61        jr   $4BA3
4b42: f0           ret  p
4b43: 80           add  a,b
4b44: 64           ld   h,h
4b45: 4d           ld   c,l
4b46: 58           ld   e,b
4b47: 18 61        jr   $4BAA
4b49: ae           xor  (hl)
4b4a: 80           add  a,b
4b4b: 64           ld   h,h
4b4c: 4d           ld   c,l
4b4d: 48           ld   c,b
4b4e: 18 61        jr   $4BB1
4b50: 6a           ld   l,d
4b51: 80           add  a,b
4b52: 64           ld   h,h
4b53: 4d           ld   c,l
4b54: 68           ld   l,b
4b55: 08           ex   af,af'
4b56: 21 36 32     ld   hl,$3236
4b59: 00           nop
4b5a: 31 65 23     ld   sp,$2365
4b5d: 00           nop
4b5e: 21 f0 80     ld   hl,$80F0
4b61: 64           ld   h,h
4b62: 4d           ld   c,l
4b63: 58           ld   e,b
4b64: 08           ex   af,af'
4b65: 21 36 32     ld   hl,$3236
4b68: 00           nop
4b69: 31 65 23     ld   sp,$2365
4b6c: 00           nop
4b6d: 21 ae 80     ld   hl,$80AE
4b70: 64           ld   h,h
4b71: 4d           ld   c,l
4b72: 48           ld   c,b
4b73: 08           ex   af,af'
4b74: 21 36 32     ld   hl,$3236
4b77: 00           nop
4b78: 31 65 23     ld   sp,$2365
4b7b: 00           nop
4b7c: 21 6a 80     ld   hl,$806A
4b7f: 64           ld   h,h
4b80: 4d           ld   c,l
4b81: 68           ld   l,b
4b82: 18 61        jr   $4BE5
4b84: bb           cp   e
4b85: 80           add  a,b
4b86: 64           ld   h,h
4b87: 4d           ld   c,l
4b88: 97           sub  a
4b89: 10 41        djnz $4BCC
4b8b: 4e           ld   c,(hl)
4b8c: 80           add  a,b
4b8d: 93           sub  e
4b8e: 4b           ld   c,e
4b8f: 97           sub  a
4b90: 10 41        djnz $4BD3
4b92: 82           add  a,d
4b93: 52           ld   d,d
4b94: 00           nop
4b95: 51           ld   d,c
4b96: 22 43 00     ld   ($0043),hl
4b99: 41           ld   b,c
4b9a: 34           inc  (hl)
4b9b: 52           ld   d,d
4b9c: 00           nop
4b9d: 51           ld   d,c
4b9e: 44           ld   b,h
4b9f: 80           add  a,b
4ba0: 51           ld   d,c
4ba1: 4d           ld   c,l
4ba2: 30 08        jr   nc,$4BAC
4ba4: 21 78 03     ld   hl,$0378
4ba7: 00           nop
4ba8: 01 51 00     ld   bc,$0051
4bab: 14           inc  d
4bac: 41           ld   b,c
4bad: 00           nop
4bae: 70           ld   (hl),b
4baf: 18 61        jr   $4C12
4bb1: 51           ld   d,c
4bb2: 80           add  a,b
4bb3: 64           ld   h,h
4bb4: 4d           ld   c,l
4bb5: 70           ld   (hl),b
4bb6: 08           ex   af,af'
4bb7: 21 36 80     ld   hl,$8036
4bba: 64           ld   h,h
4bbb: 4d           ld   c,l
4bbc: 48           ld   c,b
4bbd: 18 61        jr   $4C20
4bbf: 00           nop
4bc0: 61           ld   h,c
4bc1: 26 02        ld   h,$02
4bc3: 00           nop
4bc4: 01 6a 80     ld   bc,$806A
4bc7: 64           ld   h,h
4bc8: 4d           ld   c,l
4bc9: 50           ld   d,b
4bca: 18 61        jr   $4C2D
4bcc: 86           add  a,(hl)
4bcd: 02           ld   (bc),a
4bce: 00           nop
4bcf: 01 36 80     ld   bc,$8036
4bd2: 64           ld   h,h
4bd3: 4d           ld   c,l
4bd4: 50           ld   d,b
4bd5: 08           ex   af,af'
4bd6: 21 00 21     ld   hl,$2100
4bd9: 76           halt
4bda: 80           add  a,b
4bdb: 64           ld   h,h
4bdc: 4d           ld   c,l
4bdd: 58           ld   e,b
4bde: 18 61        jr   $4C41
4be0: 3c           inc  a
4be1: 80           add  a,b
4be2: 64           ld   h,h
4be3: 4d           ld   c,l
4be4: 6c           ld   l,h
4be5: 08           ex   af,af'
4be6: 21 ae 42     ld   hl,$42AE
4be9: 00           nop
4bea: 41           ld   b,c
4beb: 36 80        ld   (hl),$80
4bed: 64           ld   h,h
4bee: 4d           ld   c,l
4bef: 70           ld   (hl),b
4bf0: 18 61        jr   $4C53
4bf2: 3c           inc  a
4bf3: 80           add  a,b
4bf4: 64           ld   h,h
4bf5: 4d           ld   c,l
4bf6: 58           ld   e,b
4bf7: 08           ex   af,af'
4bf8: 80           add  a,b
4bf9: 2c           inc  l
4bfa: 4c           ld   c,h
4bfb: 58           ld   e,b
4bfc: 18 61        jr   $4C5F
4bfe: 93           sub  e
4bff: 80           add  a,b
4c00: 64           ld   h,h
4c01: 4d           ld   c,l
4c02: 97           sub  a
4c03: 10 41        djnz $4C46
4c05: bb           cp   e
4c06: 23           inc  hl
4c07: 00           nop
4c08: 21 29 80     ld   hl,$8029
4c0b: 64           ld   h,h
4c0c: 4d           ld   c,l
4c0d: 48           ld   c,b
4c0e: 18 61        jr   $4C71
4c10: 51           ld   d,c
4c11: 80           add  a,b
4c12: 64           ld   h,h
4c13: 4d           ld   c,l
4c14: 28 08        jr   z,$4C1E
4c16: 21 51 13     ld   hl,$1351
4c19: 00           nop
4c1a: 11 76 03     ld   de,$0376
4c1d: 00           nop
4c1e: 01 29 80     ld   bc,$8029
4c21: 64           ld   h,h
4c22: 4d           ld   c,l
4c23: 38 08        jr   c,$4C2D
4c25: 21 98 80     ld   hl,$8098
4c28: 4c           ld   c,h
4c29: 4d           ld   c,l
4c2a: 38 08        jr   c,$4C34
4c2c: 21 bb 80     ld   hl,$80BB
4c2f: 64           ld   h,h
4c30: 4d           ld   c,l
4c31: 58           ld   e,b
4c32: 08           ex   af,af'
4c33: 80           add  a,b
4c34: 38 4c        jr   c,$4C82
4c36: 38 08        jr   c,$4C40
4c38: 21 78 80     ld   hl,$8078
4c3b: 5d           ld   e,l
4c3c: 4d           ld   c,l
4c3d: 50           ld   d,b
4c3e: 08           ex   af,af'
4c3f: 21 6a 80     ld   hl,$806A
4c42: 64           ld   h,h
4c43: 4d           ld   c,l
4c44: 50           ld   d,b
4c45: 18 61        jr   $4CA8
4c47: 6a           ld   l,d
4c48: 80           add  a,b
4c49: 64           ld   h,h
4c4a: 4d           ld   c,l
4c4b: 34           inc  (hl)
4c4c: 08           ex   af,af'
4c4d: 80           add  a,b
4c4e: 52           ld   d,d
4c4f: 4c           ld   c,h
4c50: 80           add  a,b
4c51: 08           ex   af,af'
4c52: 21 36 80     ld   hl,$8036
4c55: 64           ld   h,h
4c56: 4d           ld   c,l
4c57: 34           inc  (hl)
4c58: 18 80        jr   $4BDA
4c5a: 5e           ld   e,(hl)
4c5b: 4c           ld   c,h
4c5c: 80           add  a,b
4c5d: 18 61        jr   $4CC0
4c5f: 36 80        ld   (hl),$80
4c61: 64           ld   h,h
4c62: 4d           ld   c,l
4c63: 50           ld   d,b
4c64: 08           ex   af,af'
4c65: 21 f6 80     ld   hl,$80F6
4c68: 64           ld   h,h
4c69: 4d           ld   c,l
4c6a: 90           sub  b
4c6b: 18 61        jr   $4CCE
4c6d: f6 80        or   $80
4c6f: 64           ld   h,h
4c70: 4d           ld   c,l
4c71: 44           ld   b,h
4c72: 08           ex   af,af'
4c73: 21 b3 80     ld   hl,$80B3
4c76: 64           ld   h,h
4c77: 4d           ld   c,l
4c78: 84           add  a,h
4c79: 18 61        jr   $4CDC
4c7b: b3           or   e
4c7c: 80           add  a,b
4c7d: 64           ld   h,h
4c7e: 4d           ld   c,l
4c7f: 38 08        jr   c,$4C89
4c81: 21 71 80     ld   hl,$8071
4c84: 64           ld   h,h
4c85: 4d           ld   c,l
4c86: 78           ld   a,b
4c87: 18 61        jr   $4CEA
4c89: 71           ld   (hl),c
4c8a: 80           add  a,b
4c8b: 64           ld   h,h
4c8c: 4d           ld   c,l
4c8d: 2c           inc  l
4c8e: 08           ex   af,af'
4c8f: 21 2d 80     ld   hl,$802D
4c92: 64           ld   h,h
4c93: 4d           ld   c,l
4c94: 6c           ld   l,h
4c95: 08           ex   af,af'
4c96: 61           ld   h,c
4c97: 2d           dec  l
4c98: 80           add  a,b
4c99: 64           ld   h,h
4c9a: 4d           ld   c,l
4c9b: 97           sub  a
4c9c: 10 41        djnz $4CDF
4c9e: 50           ld   d,b
4c9f: 23           inc  hl
4ca0: 00           nop
4ca1: 21 78 80     ld   hl,$8078
4ca4: 64           ld   h,h
4ca5: 4d           ld   c,l
4ca6: 97           sub  a
4ca7: 10 41        djnz $4CEA
4ca9: 68           ld   l,b
4caa: 80           add  a,b
4cab: 64           ld   h,h
4cac: 4d           ld   c,l
4cad: 44           ld   b,h
4cae: 08           ex   af,af'
4caf: 21 40 80     ld   hl,$8040
4cb2: 64           ld   h,h
4cb3: 4d           ld   c,l
4cb4: 97           sub  a
4cb5: 08           ex   af,af'
4cb6: 21 93 80     ld   hl,$8093
4cb9: 64           ld   h,h
4cba: 4d           ld   c,l
4cbb: 24           inc  h
4cbc: 08           ex   af,af'
4cbd: 21 9c 03     ld   hl,$039C
4cc0: 00           nop
4cc1: 01 bb 63     ld   bc,$63BB
4cc4: 00           nop
4cc5: 61           ld   h,c
4cc6: 46           ld   b,(hl)
4cc7: 02           ld   (bc),a
4cc8: 00           nop
4cc9: 01 ae 22     ld   bc,$22AE
4ccc: 00           nop
4ccd: 21 43 80     ld   hl,$8043
4cd0: 64           ld   h,h
4cd1: 4d           ld   c,l
4cd2: 60           ld   h,b
4cd3: 08           ex   af,af'
4cd4: 21 4c 03     ld   hl,$034C
4cd7: 00           nop
4cd8: 01 ae 22     ld   bc,$22AE
4cdb: 00           nop
4cdc: 21 00 21     ld   hl,$2100
4cdf: 10 80        djnz $4C61
4ce1: 64           ld   h,h
4ce2: 4d           ld   c,l
4ce3: 60           ld   h,b
4ce4: 18 61        jr   $4D47
4ce6: 00           nop
4ce7: 61           ld   h,c
4ce8: 3e 02        ld   a,$02
4cea: 00           nop
4ceb: 01 ae 22     ld   bc,$22AE
4cee: 00           nop
4cef: 21 93 80     ld   hl,$8093
4cf2: 64           ld   h,h
4cf3: 4d           ld   c,l
4cf4: 24           inc  h
4cf5: 18 61        jr   $4D58
4cf7: 1b           dec  de
4cf8: 02           ld   (bc),a
4cf9: 00           nop
4cfa: 01 bb 63     ld   bc,$63BB
4cfd: 00           nop
4cfe: 61           ld   h,c
4cff: 00           nop
4d00: 61           ld   h,c
4d01: 10 02        djnz $4D05
4d03: 00           nop
4d04: 01 c8 80     ld   bc,$80C8
4d07: 64           ld   h,h
4d08: 4d           ld   c,l
4d09: 50           ld   d,b
4d0a: 08           ex   af,af'
4d0b: 21 4c 03     ld   hl,$034C
4d0e: 00           nop
4d0f: 01 ae 22     ld   bc,$22AE
4d12: 00           nop
4d13: 21 cc 80     ld   hl,$80CC
4d16: 64           ld   h,h
4d17: 4d           ld   c,l
4d18: 97           sub  a
4d19: 18 61        jr   $4D7C
4d1b: bb           cp   e
4d1c: 80           add  a,b
4d1d: 51           ld   d,c
4d1e: 4d           ld   c,l
4d1f: 48           ld   c,b
4d20: 08           ex   af,af'
4d21: 21 43 80     ld   hl,$8043
4d24: 64           ld   h,h
4d25: 4d           ld   c,l
4d26: 48           ld   c,b
4d27: 18 61        jr   $4D8A
4d29: 43           ld   b,e
4d2a: 80           add  a,b
4d2b: 64           ld   h,h
4d2c: 4d           ld   c,l
4d2d: 48           ld   c,b
4d2e: 08           ex   af,af'
4d2f: 21 00 80     ld   hl,$8000
4d32: 64           ld   h,h
4d33: 4d           ld   c,l
4d34: 97           sub  a
4d35: 10 41        djnz $4D78
4d37: 67           ld   h,a
4d38: 62           ld   h,d
4d39: 00           nop
4d3a: 61           ld   h,c
4d3b: f8           ret  m
4d3c: 80           add  a,b
4d3d: 64           ld   h,h
4d3e: 4d           ld   c,l
4d3f: 97           sub  a
4d40: 10 00        djnz $4D42
4d42: 70           ld   (hl),b
4d43: 80           add  a,b
4d44: 48           ld   c,b
4d45: 4d           ld   c,l
4d46: 01 d6 41     ld   bc,$41D6
4d49: 00           nop
4d4a: 41           ld   b,c
4d4b: 00           nop
4d4c: 42           ld   b,d
4d4d: 00           nop
4d4e: 80           add  a,b
4d4f: 48           ld   c,b
4d50: 4d           ld   c,l
4d51: 43           ld   b,e
4d52: 00           nop
4d53: 80           add  a,b
4d54: 48           ld   c,b
4d55: 4d           ld   c,l
4d56: 02           ld   (bc),a
4d57: 00           nop
4d58: 01 6a 80     ld   bc,$806A
4d5b: 48           ld   c,b
4d5c: 4d           ld   c,l
4d5d: 03           inc  bc
4d5e: 00           nop
4d5f: 01 6a 80     ld   bc,$806A
4d62: 48           ld   c,b
4d63: 4d           ld   c,l
4d64: 00           nop
4d65: 00           nop
4d66: 00           nop
4d67: 00           nop
4d68: 00           nop
4d69: 00           nop
4d6a: 00           nop
4d6b: 00           nop
4d6c: e8           ret  pe
4d6d: 00           nop
4d6e: e7           rst  $20
4d6f: 00           nop
4d70: ea 00 e9     jp   pe,$E900
4d73: 00           nop
4d74: e8           ret  pe
4d75: 00           nop
4d76: e7           rst  $20
4d77: 00           nop
4d78: ea 00 e9     jp   pe,$E900
4d7b: 00           nop
4d7c: e8           ret  pe
4d7d: 00           nop
4d7e: e7           rst  $20
4d7f: 00           nop
4d80: 21 00 20     ld   hl,$2000
4d83: 00           nop
4d84: 1f           rra
4d85: 00           nop
4d86: 1e 00        ld   e,$00
4d88: 03           inc  bc
4d89: 00           nop
4d8a: 02           ld   (bc),a
4d8b: 12           ld   (de),a
4d8c: 01 12 00     ld   bc,$0012
4d8f: 12           ld   (de),a
4d90: 47           ld   b,a
4d91: 00           nop
4d92: 46           ld   b,(hl)
4d93: 00           nop
4d94: 45           ld   b,l
4d95: 00           nop
4d96: 05           dec  b
4d97: 0c           inc  c
4d98: 04           inc  b
4d99: 0c           inc  c
4d9a: 03           inc  bc
4d9b: 0c           inc  c
4d9c: 02           ld   (bc),a
4d9d: 00           nop
4d9e: 01 00 00     ld   bc,$0000
4da1: 00           nop
4da2: 05           dec  b
4da3: 00           nop
4da4: e6 00        and  $00
4da6: dd           db   $dd
4da7: 10 dc        djnz $4D85
4da9: 00           nop
4daa: db 00        in   a,($00)
4dac: da 00 d9     jp   c,$D900
4daf: 00           nop
4db0: d8           ret  c
4db1: 00           nop
4db2: 46           ld   b,(hl)
4db3: 16 45        ld   d,$45
4db5: 16 05        ld   d,$05
4db7: 16 04        ld   d,$04
4db9: 16 03        ld   d,$03
4dbb: 16 02        ld   d,$02
4dbd: 16 01        ld   d,$01
4dbf: 16 e5        ld   d,$E5
4dc1: 16 dd        ld   d,$DD
4dc3: 00           nop
4dc4: dc 00 db     call c,$DB00
4dc7: 00           nop
4dc8: da 00 d9     jp   c,$D900
4dcb: 00           nop
4dcc: d8           ret  c
4dcd: 00           nop
4dce: 46           ld   b,(hl)
4dcf: 00           nop
4dd0: 45           ld   b,l
4dd1: 00           nop
4dd2: 05           dec  b
4dd3: 00           nop
4dd4: 04           inc  b
4dd5: 00           nop
4dd6: 03           inc  bc
4dd7: 00           nop
4dd8: 02           ld   (bc),a
4dd9: 00           nop
4dda: 01 00 00     ld   bc,$0000
4ddd: 00           nop
4dde: 05           dec  b
4ddf: 00           nop
4de0: 04           inc  b
4de1: 00           nop
4de2: 1d           dec  e
4de3: 00           nop
4de4: 1c           inc  e
4de5: 00           nop
4de6: 1b           dec  de
4de7: 00           nop
4de8: 1a           ld   a,(de)
4de9: 00           nop
4dea: 09           add  hl,bc
4deb: 00           nop
4dec: 08           ex   af,af'
4ded: 00           nop
4dee: d5           push de
4def: 00           nop
4df0: d4 00 07     call nc,$0700
4df3: 00           nop
4df4: 06 00        ld   b,$00
4df6: 44           ld   b,h
4df7: 00           nop
4df8: 43           ld   b,e
4df9: 00           nop
4dfa: 0e 00        ld   c,$00
4dfc: 0e 00        ld   c,$00
4dfe: 0e 00        ld   c,$00
4e00: 0e 00        ld   c,$00
4e02: 0e 00        ld   c,$00
4e04: 0e 00        ld   c,$00
4e06: 0e 00        ld   c,$00
4e08: 0e 00        ld   c,$00
4e0a: 0e 00        ld   c,$00
4e0c: 0e 00        ld   c,$00
4e0e: bc           cp   h
4e0f: 00           nop
4e10: 0f           rrca
4e11: 00           nop
4e12: 0f           rrca
4e13: 00           nop
4e14: aa           xor  d
4e15: 00           nop
4e16: 0f           rrca
4e17: 00           nop
4e18: bb           cp   e
4e19: 00           nop
4e1a: a5           and  l
4e1b: 00           nop
4e1c: ae           xor  (hl)
4e1d: 00           nop
4e1e: ad           xor  l
4e1f: 00           nop
4e20: ac           xor  h
4e21: 00           nop
4e22: a5           and  l
4e23: 00           nop
4e24: a5           and  l
4e25: 00           nop
4e26: a6           and  (hl)
4e27: 00           nop
4e28: a6           and  (hl)
4e29: 00           nop
4e2a: a5           and  l
4e2b: 00           nop
4e2c: a5           and  l
4e2d: 00           nop
4e2e: a6           and  (hl)
4e2f: 00           nop
4e30: a6           and  (hl)
4e31: 00           nop
4e32: a5           and  l
4e33: 00           nop
4e34: a5           and  l
4e35: 00           nop
4e36: a6           and  (hl)
4e37: 00           nop
4e38: a6           and  (hl)
4e39: 00           nop
4e3a: a5           and  l
4e3b: 00           nop
4e3c: a5           and  l
4e3d: 00           nop
4e3e: a6           and  (hl)
4e3f: 00           nop
4e40: a6           and  (hl)
4e41: 00           nop
4e42: a5           and  l
4e43: 00           nop
4e44: a5           and  l
4e45: 00           nop
4e46: a6           and  (hl)
4e47: 00           nop
4e48: a6           and  (hl)
4e49: 00           nop
4e4a: a5           and  l
4e4b: 00           nop
4e4c: a5           and  l
4e4d: 00           nop
4e4e: a6           and  (hl)
4e4f: 00           nop
4e50: a6           and  (hl)
4e51: 00           nop
4e52: a5           and  l
4e53: 00           nop
4e54: a5           and  l
4e55: 00           nop
4e56: a6           and  (hl)
4e57: 00           nop
4e58: a6           and  (hl)
4e59: 00           nop
4e5a: a5           and  l
4e5b: 00           nop
4e5c: a5           and  l
4e5d: 00           nop
4e5e: a6           and  (hl)
4e5f: 00           nop
4e60: a6           and  (hl)
4e61: 00           nop
4e62: a5           and  l
4e63: 00           nop
4e64: a5           and  l
4e65: 00           nop
4e66: a6           and  (hl)
4e67: 00           nop
4e68: a6           and  (hl)
4e69: 00           nop
4e6a: a5           and  l
4e6b: 00           nop
4e6c: a5           and  l
4e6d: 00           nop
4e6e: a6           and  (hl)
4e6f: 00           nop
4e70: a6           and  (hl)
4e71: 00           nop
4e72: a5           and  l
4e73: 00           nop
4e74: a5           and  l
4e75: 00           nop
4e76: a6           and  (hl)
4e77: 00           nop
4e78: a6           and  (hl)
4e79: 00           nop
4e7a: a5           and  l
4e7b: 00           nop
4e7c: a5           and  l
4e7d: 00           nop
4e7e: a6           and  (hl)
4e7f: 00           nop
4e80: a6           and  (hl)
4e81: 00           nop
4e82: a5           and  l
4e83: 00           nop
4e84: a5           and  l
4e85: 00           nop
4e86: a6           and  (hl)
4e87: 00           nop
4e88: a6           and  (hl)
4e89: 00           nop
4e8a: ab           xor  e
4e8b: 00           nop
4e8c: 0f           rrca
4e8d: 00           nop
4e8e: 0f           rrca
4e8f: 00           nop
4e90: aa           xor  d
4e91: 00           nop
4e92: 0f           rrca
4e93: 00           nop
4e94: a9           xor  c
4e95: 00           nop
4e96: a8           xor  b
4e97: 00           nop
4e98: a8           xor  b
4e99: 00           nop
4e9a: a7           and  a
4e9b: 00           nop
4e9c: a7           and  a
4e9d: 00           nop
4e9e: a8           xor  b
4e9f: 00           nop
4ea0: a8           xor  b
4ea1: 00           nop
4ea2: a7           and  a
4ea3: 00           nop
4ea4: a7           and  a
4ea5: 00           nop
4ea6: a8           xor  b
4ea7: 00           nop
4ea8: a8           xor  b
4ea9: 00           nop
4eaa: a7           and  a
4eab: 00           nop
4eac: a7           and  a
4ead: 00           nop
4eae: a8           xor  b
4eaf: 00           nop
4eb0: a8           xor  b
4eb1: 00           nop
4eb2: a7           and  a
4eb3: 00           nop
4eb4: a7           and  a
4eb5: 00           nop
4eb6: a8           xor  b
4eb7: 00           nop
4eb8: a8           xor  b
4eb9: 00           nop
4eba: ab           xor  e
4ebb: 00           nop
4ebc: 0f           rrca
4ebd: 00           nop
4ebe: 0f           rrca
4ebf: 00           nop
4ec0: aa           xor  d
4ec1: 00           nop
4ec2: 0f           rrca
4ec3: 00           nop
4ec4: a9           xor  c
4ec5: 06 a8        ld   b,$A8
4ec7: 06 a8        ld   b,$A8
4ec9: 06 a7        ld   b,$A7
4ecb: 06 a7        ld   b,$A7
4ecd: 06 a8        ld   b,$A8
4ecf: 06 a8        ld   b,$A8
4ed1: 06 a7        ld   b,$A7
4ed3: 06 a7        ld   b,$A7
4ed5: 06 a8        ld   b,$A8
4ed7: 06 a8        ld   b,$A8
4ed9: 06 a7        ld   b,$A7
4edb: 06 a7        ld   b,$A7
4edd: 06 a8        ld   b,$A8
4edf: 06 a8        ld   b,$A8
4ee1: 06 a7        ld   b,$A7
4ee3: 06 a7        ld   b,$A7
4ee5: 06 a8        ld   b,$A8
4ee7: 06 a8        ld   b,$A8
4ee9: 06 a7        ld   b,$A7
4eeb: 06 a7        ld   b,$A7
4eed: 06 a8        ld   b,$A8
4eef: 06 a8        ld   b,$A8
4ef1: 06 ab        ld   b,$AB
4ef3: 06 0f        ld   b,$0F
4ef5: 00           nop
4ef6: 0f           rrca
4ef7: 00           nop
4ef8: 0f           rrca
4ef9: 00           nop
4efa: bf           cp   a
4efb: 18 be        jr   $4EBB
4efd: 18 bf        jr   $4EBE
4eff: 18 be        jr   $4EBF
4f01: 18 bf        jr   $4EC2
4f03: 18 be        jr   $4EC3
4f05: 18 0f        jr   $4F16
4f07: 00           nop
4f08: 0f           rrca
4f09: 00           nop
4f0a: 0f           rrca
4f0b: 00           nop
4f0c: 0f           rrca
4f0d: 00           nop
4f0e: 0f           rrca
4f0f: 00           nop
4f10: 0f           rrca
4f11: 00           nop
4f12: 0f           rrca
4f13: 00           nop
4f14: 0f           rrca
4f15: 00           nop
4f16: 0f           rrca
4f17: 00           nop
4f18: 0f           rrca
4f19: 00           nop
4f1a: 0f           rrca
4f1b: 00           nop
4f1c: 0f           rrca
4f1d: 00           nop
4f1e: 0f           rrca
4f1f: 00           nop
4f20: 0f           rrca
4f21: 00           nop
4f22: 0f           rrca
4f23: 00           nop
4f24: 0f           rrca
4f25: 00           nop
4f26: 0f           rrca
4f27: 00           nop
4f28: 0f           rrca
4f29: 00           nop
4f2a: 0f           rrca
4f2b: 00           nop
4f2c: 0f           rrca
4f2d: 00           nop
4f2e: 0f           rrca
4f2f: 00           nop
4f30: 0f           rrca
4f31: 00           nop
4f32: 0f           rrca
4f33: 00           nop
4f34: 0f           rrca
4f35: 00           nop
4f36: 0f           rrca
4f37: 00           nop
4f38: 0f           rrca
4f39: 00           nop
4f3a: 0f           rrca
4f3b: 00           nop
4f3c: 0f           rrca
4f3d: 00           nop
4f3e: 0f           rrca
4f3f: 00           nop
4f40: 0f           rrca
4f41: 00           nop
4f42: 0f           rrca
4f43: 00           nop
4f44: 0f           rrca
4f45: 00           nop
4f46: 0f           rrca
4f47: 00           nop
4f48: 0f           rrca
4f49: 00           nop
4f4a: 0f           rrca
4f4b: 00           nop
4f4c: 0f           rrca
4f4d: 00           nop
4f4e: 0f           rrca
4f4f: 00           nop
4f50: 0f           rrca
4f51: 00           nop
4f52: be           cp   (hl)
4f53: 00           nop
4f54: 92           sub  d
4f55: 00           nop
4f56: 91           sub  c
4f57: 00           nop
4f58: 90           sub  b
4f59: 00           nop
4f5a: 8f           adc  a,a
4f5b: 00           nop
4f5c: 8e           adc  a,(hl)
4f5d: 00           nop
4f5e: 8d           adc  a,l
4f5f: 00           nop
4f60: 8c           adc  a,h
4f61: 00           nop
4f62: 91           sub  c
4f63: 00           nop
4f64: 90           sub  b
4f65: 00           nop
4f66: 8f           adc  a,a
4f67: 00           nop
4f68: 2a 00 29     ld   hl,($2900)
4f6b: 00           nop
4f6c: 28 00        jr   z,$4F6E
4f6e: 91           sub  c
4f6f: 00           nop
4f70: 90           sub  b
4f71: 00           nop
4f72: 8f           adc  a,a
4f73: 00           nop
4f74: 91           sub  c
4f75: 00           nop
4f76: 90           sub  b
4f77: 00           nop
4f78: 8f           adc  a,a
4f79: 00           nop
4f7a: 2a 00 29     ld   hl,($2900)
4f7d: 00           nop
4f7e: 28 00        jr   z,$4F80
4f80: 8e           adc  a,(hl)
4f81: 00           nop
4f82: 8d           adc  a,l
4f83: 00           nop
4f84: 8c           adc  a,h
4f85: 00           nop
4f86: 91           sub  c
4f87: 00           nop
4f88: 90           sub  b
4f89: 00           nop
4f8a: 8f           adc  a,a
4f8b: 00           nop
4f8c: 2a 00 29     ld   hl,($2900)
4f8f: 00           nop
4f90: 28 00        jr   z,$4F92
4f92: 2a 00 29     ld   hl,($2900)
4f95: 00           nop
4f96: 28 00        jr   z,$4F98
4f98: 8e           adc  a,(hl)
4f99: 00           nop
4f9a: 8d           adc  a,l
4f9b: 00           nop
4f9c: 8c           adc  a,h
4f9d: 00           nop
4f9e: 91           sub  c
4f9f: 00           nop
4fa0: 90           sub  b
4fa1: 00           nop
4fa2: 8f           adc  a,a
4fa3: 00           nop
4fa4: 2a 00 29     ld   hl,($2900)
4fa7: 00           nop
4fa8: 28 00        jr   z,$4FAA
4faa: 2a 00 29     ld   hl,($2900)
4fad: 00           nop
4fae: 28 00        jr   z,$4FB0
4fb0: 8e           adc  a,(hl)
4fb1: 00           nop
4fb2: 8d           adc  a,l
4fb3: 00           nop
4fb4: 8c           adc  a,h
4fb5: 00           nop
4fb6: 91           sub  c
4fb7: 00           nop
4fb8: 90           sub  b
4fb9: 00           nop
4fba: 8f           adc  a,a
4fbb: 00           nop
4fbc: 2a 00 29     ld   hl,($2900)
4fbf: 00           nop
4fc0: 28 00        jr   z,$4FC2
4fc2: 91           sub  c
4fc3: 00           nop
4fc4: 90           sub  b
4fc5: 00           nop
4fc6: 8f           adc  a,a
4fc7: 00           nop
4fc8: 8e           adc  a,(hl)
4fc9: 00           nop
4fca: 8d           adc  a,l
4fcb: 00           nop
4fcc: 8b           adc  a,e
4fcd: 00           nop
4fce: 05           dec  b
4fcf: 00           nop
4fd0: 04           inc  b
4fd1: 00           nop
4fd2: 03           inc  bc
4fd3: 00           nop
4fd4: 02           ld   (bc),a
4fd5: 00           nop
4fd6: 01 00 00     ld   bc,$0000
4fd9: 00           nop
4fda: 47           ld   b,a
4fdb: 00           nop
4fdc: 46           ld   b,(hl)
4fdd: 00           nop
4fde: 45           ld   b,l
4fdf: 00           nop
4fe0: 05           dec  b
4fe1: 0c           inc  c
4fe2: 04           inc  b
4fe3: 0c           inc  c
4fe4: 03           inc  bc
4fe5: 0c           inc  c
4fe6: 02           ld   (bc),a
4fe7: 18 01        jr   $4FEA
4fe9: 18 00        jr   $4FEB
4feb: 18 47        jr   $5034
4fed: 18 46        jr   $5035
4fef: 18 45        jr   $5036
4ff1: 18 05        jr   $4FF8
4ff3: 12           ld   (de),a
4ff4: 04           inc  b
4ff5: 12           ld   (de),a
4ff6: 03           inc  bc
4ff7: 12           ld   (de),a
4ff8: 02           ld   (bc),a
4ff9: 06 01        ld   b,$01
4ffb: 06 00        ld   b,$00
4ffd: 06 47        ld   b,$47
4fff: 00           nop
5000: 46           ld   b,(hl)
5001: 00           nop
5002: 45           ld   b,l
5003: 00           nop
5004: d3 00        out  ($00),a
5006: d2 00 d1     jp   nc,$D100
5009: 00           nop
500a: d0           ret  nc
500b: 00           nop
500c: cf           rst  $08
500d: 00           nop
500e: ce 00        adc  a,$00
5010: cd 00 cc     call $CC00
5013: 00           nop
5014: cb 00        rlc  b
5016: ca 00 c9     jp   z,$C900
5019: 00           nop
501a: c8           ret  z
501b: 00           nop
501c: c7           rst  $00
501d: 00           nop
501e: c6 00        add  a,$00
5020: c5           push bc
5021: 00           nop
5022: c4 00 c3     call nz,$C300
5025: 00           nop
5026: c2 00 c1     jp   nz,$C100
5029: 00           nop
502a: c0           ret  nz
502b: 00           nop
502c: 03           inc  bc
502d: 00           nop
502e: 02           ld   (bc),a
502f: 06 01        ld   b,$01
5031: 06 00        ld   b,$00
5033: 06 47        ld   b,$47
5035: 06 46        ld   b,$46
5037: 06 45        ld   b,$45
5039: 06 05        ld   b,$05
503b: 0c           inc  c
503c: 04           inc  b
503d: 0c           inc  c
503e: 03           inc  bc
503f: 0c           inc  c
5040: 02           ld   (bc),a
5041: 0c           inc  c
5042: 01 0c 00     ld   bc,$000C
5045: 0c           inc  c
5046: 47           ld   b,a
5047: 18 46        jr   $508F
5049: 18 45        jr   $5090
504b: 18 05        jr   $5052
504d: 06 04        ld   b,$04
504f: 06 03        ld   b,$03
5051: 06 02        ld   b,$02
5053: 00           nop
5054: 01 00 00     ld   bc,$0000
5057: 00           nop
5058: 59           ld   e,c
5059: 00           nop
505a: 58           ld   e,b
505b: 00           nop
505c: 0c           inc  c
505d: 00           nop
505e: 0c           inc  c
505f: 08           ex   af,af'
5060: 0c           inc  c
5061: 18 57        jr   $50BA
5063: 00           nop
5064: 56           ld   d,(hl)
5065: 00           nop
5066: 55           ld   d,l
5067: 00           nop
5068: 54           ld   d,h
5069: 00           nop
506a: 22 00 22     ld   ($2200),hl
506d: 00           nop
506e: 22 00 22     ld   ($2200),hl
5071: 00           nop
5072: 22 00 22     ld   ($2200),hl
5075: 00           nop
5076: 22 00 22     ld   ($2200),hl
5079: 00           nop
507a: 22 00 22     ld   ($2200),hl
507d: 00           nop
507e: 22 00 22     ld   ($2200),hl
5081: 00           nop
5082: 22 00 22     ld   ($2200),hl
5085: 00           nop
5086: 22 00 22     ld   ($2200),hl
5089: 00           nop
508a: 22 00 22     ld   ($2200),hl
508d: 00           nop
508e: 22 00 4d     ld   ($4D00),hl
5091: 00           nop
5092: 4c           ld   c,h
5093: 00           nop
5094: 4b           ld   c,e
5095: 00           nop
5096: 4a           ld   c,d
5097: 00           nop
5098: 4d           ld   c,l
5099: 00           nop
509a: 4c           ld   c,h
509b: 00           nop
509c: 4b           ld   c,e
509d: 00           nop
509e: 4a           ld   c,d
509f: 00           nop
50a0: 49           ld   c,c
50a1: 00           nop
50a2: 48           ld   c,b
50a3: 00           nop
50a4: 09           add  hl,bc
50a5: 00           nop
50a6: 08           ex   af,af'
50a7: 00           nop
50a8: d7           rst  $10
50a9: 00           nop
50aa: d6 00        sub  $00
50ac: 07           rlca
50ad: 00           nop
50ae: 06 00        ld   b,$00
50b0: d5           push de
50b1: 00           nop
50b2: d4 00 83     call nc,$8300
50b5: 02           ld   (bc),a
50b6: 82           add  a,d
50b7: 02           ld   (bc),a
50b8: 0d           dec  c
50b9: 00           nop
50ba: 0d           dec  c
50bb: 00           nop
50bc: 0d           dec  c
50bd: 00           nop
50be: 96           sub  (hl)
50bf: 00           nop
50c0: 95           sub  l
50c1: 00           nop
50c2: 94           sub  h
50c3: 00           nop
50c4: 93           sub  e
50c5: 00           nop
50c6: 13           inc  de
50c7: 00           nop
50c8: 12           ld   (de),a
50c9: 00           nop
50ca: 11 00 10     ld   de,$1000
50cd: 00           nop
50ce: 7e           ld   a,(hl)
50cf: 00           nop
50d0: 7d           ld   a,l
50d1: 00           nop
50d2: 7c           ld   a,h
50d3: 00           nop
50d4: 7b           ld   a,e
50d5: 00           nop
50d6: 7c           ld   a,h
50d7: 02           ld   (bc),a
50d8: 7b           ld   a,e
50d9: 02           ld   (bc),a
50da: 7a           ld   a,d
50db: 02           ld   (bc),a
50dc: 79           ld   a,c
50dd: 02           ld   (bc),a
50de: 11 06 10     ld   de,$1006
50e1: 06 3f        ld   b,$3F
50e3: 06 3e        ld   b,$3E
50e5: 06 3d        ld   b,$3D
50e7: 06 0d        ld   b,$0D
50e9: 00           nop
50ea: 0d           dec  c
50eb: 00           nop
50ec: 0d           dec  c
50ed: 00           nop
50ee: 0d           dec  c
50ef: 00           nop
50f0: 0d           dec  c
50f1: 00           nop
50f2: 0d           dec  c
50f3: 00           nop
50f4: 96           sub  (hl)
50f5: 18 95        jr   $508C
50f7: 18 94        jr   $508D
50f9: 18 93        jr   $508E
50fb: 18 13        jr   $5110
50fd: 18 12        jr   $5111
50ff: 18 78        jr   $5179
5101: 14           inc  d
5102: 77           ld   (hl),a
5103: 14           inc  d
5104: 74           ld   (hl),h
5105: 16 73        ld   d,$73
5107: 16 13        ld   d,$13
5109: 16 12        ld   d,$12
510b: 16 11        ld   d,$11
510d: 16 10        ld   d,$10
510f: 16 3f        ld   d,$3F
5111: 16 3e        ld   d,$3E
5113: 16 3d        ld   d,$3D
5115: 16 0d        ld   d,$0D
5117: 00           nop
5118: 0d           dec  c
5119: 00           nop
511a: 0d           dec  c
511b: 00           nop
511c: 0d           dec  c
511d: 00           nop
511e: 81           add  a,c
511f: 00           nop
5120: 80           add  a,b
5121: 00           nop
5122: 7f           ld   a,a
5123: 00           nop
5124: 07           rlca
5125: 00           nop
5126: 06 00        ld   b,$00
5128: 21 00 20     ld   hl,$2000
512b: 00           nop
512c: 1f           rra
512d: 00           nop
512e: 1e 00        ld   e,$00
5130: 03           inc  bc
5131: 00           nop
5132: 47           ld   b,a
5133: 06 46        ld   b,$46
5135: 06 45        ld   b,$45
5137: 06 05        ld   b,$05
5139: 00           nop
513a: 04           inc  b
513b: 00           nop
513c: 03           inc  bc
513d: 00           nop
513e: 02           ld   (bc),a
513f: 00           nop
5140: 01 00 00     ld   bc,$0000
5143: 00           nop
5144: 47           ld   b,a
5145: 12           ld   (de),a
5146: 46           ld   b,(hl)
5147: 12           ld   (de),a
5148: 45           ld   b,l
5149: 12           ld   (de),a
514a: 05           dec  b
514b: 12           ld   (de),a
514c: 04           inc  b
514d: 12           ld   (de),a
514e: 03           inc  bc
514f: 12           ld   (de),a
5150: 02           ld   (bc),a
5151: 00           nop
5152: 01 00 00     ld   bc,$0000
5155: 00           nop
5156: 47           ld   b,a
5157: 0c           inc  c
5158: 46           ld   b,(hl)
5159: 0c           inc  c
515a: 45           ld   b,l
515b: 0c           inc  c
515c: 05           dec  b
515d: 06 04        ld   b,$04
515f: 06 03        ld   b,$03
5161: 06 02        ld   b,$02
5163: 18 01        jr   $5166
5165: 18 00        jr   $5167
5167: 18 47        jr   $51B0
5169: 00           nop
516a: 46           ld   b,(hl)
516b: 00           nop
516c: 45           ld   b,l
516d: 00           nop
516e: 05           dec  b
516f: 18 04        jr   $5175
5171: 18 03        jr   $5176
5173: 18 02        jr   $5177
5175: 18 01        jr   $5178
5177: 18 00        jr   $5179
5179: 18 47        jr   $51C2
517b: 0c           inc  c
517c: 46           ld   b,(hl)
517d: 0c           inc  c
517e: 45           ld   b,l
517f: 0c           inc  c
5180: 05           dec  b
5181: 0c           inc  c
5182: 04           inc  b
5183: 0c           inc  c
5184: 03           inc  bc
5185: 0c           inc  c
5186: 02           ld   (bc),a
5187: 00           nop
5188: 01 00 00     ld   bc,$0000
518b: 00           nop
518c: 47           ld   b,a
518d: 00           nop
518e: 46           ld   b,(hl)
518f: 00           nop
5190: 45           ld   b,l
5191: 00           nop
5192: 05           dec  b
5193: 06 04        ld   b,$04
5195: 06 03        ld   b,$03
5197: 06 02        ld   b,$02
5199: 00           nop
519a: 01 00 00     ld   bc,$0000
519d: 00           nop
519e: 47           ld   b,a
519f: 06 46        ld   b,$46
51a1: 06 45        ld   b,$45
51a3: 06 05        ld   b,$05
51a5: 0c           inc  c
51a6: 04           inc  b
51a7: 0c           inc  c
51a8: 03           inc  bc
51a9: 0c           inc  c
51aa: 02           ld   (bc),a
51ab: 00           nop
51ac: 01 00 00     ld   bc,$0000
51af: 00           nop
51b0: 47           ld   b,a
51b1: 0c           inc  c
51b2: 46           ld   b,(hl)
51b3: 0c           inc  c
51b4: 45           ld   b,l
51b5: 0c           inc  c
51b6: 05           dec  b
51b7: 0c           inc  c
51b8: 04           inc  b
51b9: 0c           inc  c
51ba: 03           inc  bc
51bb: 0c           inc  c
51bc: 02           ld   (bc),a
51bd: 06 01        ld   b,$01
51bf: 06 00        ld   b,$00
51c1: 06 47        ld   b,$47
51c3: 06 46        ld   b,$46
51c5: 06 45        ld   b,$45
51c7: 06 05        ld   b,$05
51c9: 00           nop
51ca: 04           inc  b
51cb: 00           nop
51cc: 03           inc  bc
51cd: 00           nop
51ce: 02           ld   (bc),a
51cf: 18 01        jr   $51D2
51d1: 18 00        jr   $51D3
51d3: 18 47        jr   $521C
51d5: 00           nop
51d6: 46           ld   b,(hl)
51d7: 00           nop
51d8: 45           ld   b,l
51d9: 00           nop
51da: 02           ld   (bc),a
51db: 00           nop
51dc: 01 00 99     ld   bc,$9900
51df: 00           nop
51e0: 9e           sbc  a,(hl)
51e1: 00           nop
51e2: 9d           sbc  a,l
51e3: 00           nop
51e4: 9b           sbc  a,e
51e5: 00           nop
51e6: 9e           sbc  a,(hl)
51e7: 00           nop
51e8: 9d           sbc  a,l
51e9: 00           nop
51ea: 9c           sbc  a,h
51eb: 00           nop
51ec: 47           ld   b,a
51ed: 00           nop
51ee: 46           ld   b,(hl)
51ef: 00           nop
51f0: 45           ld   b,l
51f1: 00           nop
51f2: 05           dec  b
51f3: 00           nop
51f4: 04           inc  b
51f5: 00           nop
51f6: 03           inc  bc
51f7: 00           nop
51f8: 02           ld   (bc),a
51f9: 00           nop
51fa: 01 00 99     ld   bc,$9900
51fd: 00           nop
51fe: 9e           sbc  a,(hl)
51ff: 00           nop
5200: 9d           sbc  a,l
5201: 00           nop
5202: 9b           sbc  a,e
5203: 00           nop
5204: 9e           sbc  a,(hl)
5205: 00           nop
5206: 9d           sbc  a,l
5207: 00           nop
5208: 9c           sbc  a,h
5209: 00           nop
520a: 02           ld   (bc),a
520b: 00           nop
520c: 01 00 00     ld   bc,$0000
520f: 00           nop
5210: 47           ld   b,a
5211: 06 46        ld   b,$46
5213: 06 45        ld   b,$45
5215: 06 05        ld   b,$05
5217: 00           nop
5218: 04           inc  b
5219: 00           nop
521a: 03           inc  bc
521b: 00           nop
521c: 02           ld   (bc),a
521d: 06 01        ld   b,$01
521f: 06 00        ld   b,$00
5221: 06 47        ld   b,$47
5223: 00           nop
5224: 46           ld   b,(hl)
5225: 00           nop
5226: 45           ld   b,l
5227: 00           nop
5228: 02           ld   (bc),a
5229: 00           nop
522a: 01 00 99     ld   bc,$9900
522d: 00           nop
522e: 9e           sbc  a,(hl)
522f: 00           nop
5230: 9d           sbc  a,l
5231: 00           nop
5232: 9b           sbc  a,e
5233: 00           nop
5234: 9a           sbc  a,d
5235: 00           nop
5236: 0f           rrca
5237: 00           nop
5238: bf           cp   a
5239: 12           ld   (de),a
523a: be           cp   (hl)
523b: 12           ld   (de),a
523c: bf           cp   a
523d: 12           ld   (de),a
523e: be           cp   (hl)
523f: 12           ld   (de),a
5240: ae           xor  (hl)
5241: 00           nop
5242: ad           xor  l
5243: 00           nop
5244: ac           xor  h
5245: 00           nop
5246: ae           xor  (hl)
5247: 00           nop
5248: ad           xor  l
5249: 00           nop
524a: ac           xor  h
524b: 00           nop
524c: ae           xor  (hl)
524d: 00           nop
524e: ad           xor  l
524f: 00           nop
5250: ac           xor  h
5251: 00           nop
5252: bf           cp   a
5253: 08           ex   af,af'
5254: be           cp   (hl)
5255: 08           ex   af,af'
5256: bf           cp   a
5257: 08           ex   af,af'
5258: be           cp   (hl)
5259: 08           ex   af,af'
525a: bf           cp   a
525b: 08           ex   af,af'
525c: be           cp   (hl)
525d: 08           ex   af,af'
525e: b8           cp   b
525f: 00           nop
5260: b8           cp   b
5261: 00           nop
5262: b8           cp   b
5263: 00           nop
5264: 0e 00        ld   c,$00
5266: 0e 00        ld   c,$00
5268: 0e 00        ld   c,$00
526a: 0e 00        ld   c,$00
526c: 30 00        jr   nc,$526E
526e: 2f           cpl
526f: 00           nop
5270: 2e 00        ld   l,$00
5272: 2d           dec  l
5273: 00           nop
5274: 2c           inc  l
5275: 00           nop
5276: 2b           dec  hl
5277: 00           nop
5278: 0d           dec  c
5279: 00           nop
527a: 0d           dec  c
527b: 00           nop
527c: 0d           dec  c
527d: 00           nop
527e: 0d           dec  c
527f: 00           nop
5280: 0d           dec  c
5281: 00           nop
5282: 0d           dec  c
5283: 00           nop
5284: 0d           dec  c
5285: 00           nop
5286: 0d           dec  c
5287: 00           nop
5288: 0d           dec  c
5289: 00           nop
528a: 0d           dec  c
528b: 00           nop
528c: 0d           dec  c
528d: 00           nop
528e: 0d           dec  c
528f: 00           nop
5290: 0d           dec  c
5291: 00           nop
5292: 0d           dec  c
5293: 00           nop
5294: 0d           dec  c
5295: 00           nop
5296: 0d           dec  c
5297: 00           nop
5298: 0d           dec  c
5299: 00           nop
529a: 0d           dec  c
529b: 00           nop
529c: 0d           dec  c
529d: 00           nop
529e: 0d           dec  c
529f: 00           nop
52a0: 0d           dec  c
52a1: 00           nop
52a2: 0d           dec  c
52a3: 00           nop
52a4: 0d           dec  c
52a5: 00           nop
52a6: 0d           dec  c
52a7: 00           nop
52a8: 0d           dec  c
52a9: 00           nop
52aa: 0d           dec  c
52ab: 00           nop
52ac: ff           rst  $38
52ad: 05           dec  b
52ae: fe 05        cp   $05
52b0: fd           db   $fd
52b1: 05           dec  b
52b2: fc 05 6d     call m,$6D05
52b5: 05           dec  b
52b6: 6c           ld   l,h
52b7: 05           dec  b
52b8: 6b           ld   l,e
52b9: 05           dec  b
52ba: 6a           ld   l,d
52bb: 05           dec  b
52bc: 6d           ld   l,l
52bd: 05           dec  b
52be: 6c           ld   l,h
52bf: 05           dec  b
52c0: 6b           ld   l,e
52c1: 05           dec  b
52c2: 6a           ld   l,d
52c3: 05           dec  b
52c4: 6d           ld   l,l
52c5: 09           add  hl,bc
52c6: 6c           ld   l,h
52c7: 09           add  hl,bc
52c8: 6b           ld   l,e
52c9: 09           add  hl,bc
52ca: 6a           ld   l,d
52cb: 09           add  hl,bc
52cc: 0d           dec  c
52cd: 00           nop
52ce: 0d           dec  c
52cf: 00           nop
52d0: 0d           dec  c
52d1: 00           nop
52d2: 0d           dec  c
52d3: 00           nop
52d4: 0d           dec  c
52d5: 00           nop
52d6: 0d           dec  c
52d7: 00           nop
52d8: 0d           dec  c
52d9: 00           nop
52da: 0d           dec  c
52db: 00           nop
52dc: 0d           dec  c
52dd: 00           nop
52de: 0d           dec  c
52df: 00           nop
52e0: 0d           dec  c
52e1: 00           nop
52e2: 0d           dec  c
52e3: 00           nop
52e4: 0d           dec  c
52e5: 00           nop
52e6: 0d           dec  c
52e7: 00           nop
52e8: 0d           dec  c
52e9: 00           nop
52ea: 0d           dec  c
52eb: 00           nop
52ec: ff           rst  $38
52ed: 1a           ld   a,(de)
52ee: fe 1a        cp   $1A
52f0: fd           db   $fd
52f1: 1a           ld   a,(de)
52f2: fc 1a 6d     call m,$6D1A
52f5: 1a           ld   a,(de)
52f6: 6c           ld   l,h
52f7: 1a           ld   a,(de)
52f8: 6b           ld   l,e
52f9: 1a           ld   a,(de)
52fa: 6a           ld   l,d
52fb: 1a           ld   a,(de)
52fc: 69           ld   l,c
52fd: 1a           ld   a,(de)
52fe: 68           ld   l,b
52ff: 1a           ld   a,(de)
5300: 67           ld   h,a
5301: 1a           ld   a,(de)
5302: 66           ld   h,(hl)
5303: 1a           ld   a,(de)
5304: 65           ld   h,l
5305: 16 64        ld   d,$64
5307: 16 63        ld   d,$63
5309: 16 62        ld   d,$62
530b: 16 0d        ld   d,$0D
530d: 00           nop
530e: 0d           dec  c
530f: 00           nop
5310: 0d           dec  c
5311: 00           nop
5312: 0d           dec  c
5313: 00           nop
5314: 0d           dec  c
5315: 00           nop
5316: 81           add  a,c
5317: 00           nop
5318: 80           add  a,b
5319: 00           nop
531a: 7f           ld   a,a
531b: 00           nop
531c: 09           add  hl,bc
531d: 00           nop
531e: 08           ex   af,af'
531f: 00           nop
5320: d5           push de
5321: 00           nop
5322: d4 00 07     call nc,$0700
5325: 00           nop
5326: 06 00        ld   b,$00
5328: 21 00 20     ld   hl,$2000
532b: 00           nop
532c: 1f           rra
532d: 00           nop
532e: 1e 00        ld   e,$00
5330: 03           inc  bc
5331: 00           nop
5332: 47           ld   b,a
5333: 0c           inc  c
5334: 46           ld   b,(hl)
5335: 0c           inc  c
5336: 45           ld   b,l
5337: 0c           inc  c
5338: 05           dec  b
5339: 00           nop
533a: 04           inc  b
533b: 00           nop
533c: 03           inc  bc
533d: 00           nop
533e: 05           dec  b
533f: 0c           inc  c
5340: 04           inc  b
5341: 0c           inc  c
5342: 03           inc  bc
5343: 0c           inc  c
5344: 02           ld   (bc),a
5345: 0c           inc  c
5346: 01 0c 00     ld   bc,$000C
5349: 0c           inc  c
534a: 05           dec  b
534b: 18 04        jr   $5351
534d: 18 03        jr   $5352
534f: 18 02        jr   $5353
5351: 06 01        ld   b,$01
5353: 06 00        ld   b,$00
5355: 06 05        ld   b,$05
5357: 00           nop
5358: 04           inc  b
5359: 00           nop
535a: 03           inc  bc
535b: 00           nop
535c: 02           ld   (bc),a
535d: 00           nop
535e: 01 00 00     ld   bc,$0000
5361: 00           nop
5362: 05           dec  b
5363: 00           nop
5364: 04           inc  b
5365: 00           nop
5366: 03           inc  bc
5367: 00           nop
5368: 02           ld   (bc),a
5369: 00           nop
536a: 01 00 00     ld   bc,$0000
536d: 00           nop
536e: 47           ld   b,a
536f: 06 46        ld   b,$46
5371: 06 45        ld   b,$45
5373: 06 02        ld   b,$02
5375: 00           nop
5376: 01 00 00     ld   bc,$0000
5379: 00           nop
537a: 05           dec  b
537b: 0c           inc  c
537c: 04           inc  b
537d: 0c           inc  c
537e: 03           inc  bc
537f: 0c           inc  c
5380: 02           ld   (bc),a
5381: 0c           inc  c
5382: 01 0c 00     ld   bc,$000C
5385: 0c           inc  c
5386: 47           ld   b,a
5387: 00           nop
5388: 46           ld   b,(hl)
5389: 00           nop
538a: 45           ld   b,l
538b: 00           nop
538c: 05           dec  b
538d: 12           ld   (de),a
538e: 04           inc  b
538f: 12           ld   (de),a
5390: 03           inc  bc
5391: 12           ld   (de),a
5392: a4           and  h
5393: 00           nop
5394: a3           and  e
5395: 00           nop
5396: a2           and  d
5397: 00           nop
5398: a1           and  c
5399: 00           nop
539a: a0           and  b
539b: 00           nop
539c: 9f           sbc  a,a
539d: 00           nop
539e: 9e           sbc  a,(hl)
539f: 00           nop
53a0: 9d           sbc  a,l
53a1: 00           nop
53a2: 9c           sbc  a,h
53a3: 00           nop
53a4: a4           and  h
53a5: 00           nop
53a6: a3           and  e
53a7: 00           nop
53a8: a2           and  d
53a9: 00           nop
53aa: a1           and  c
53ab: 00           nop
53ac: a0           and  b
53ad: 00           nop
53ae: 9f           sbc  a,a
53af: 00           nop
53b0: 9e           sbc  a,(hl)
53b1: 00           nop
53b2: 9d           sbc  a,l
53b3: 00           nop
53b4: 9c           sbc  a,h
53b5: 00           nop
53b6: a4           and  h
53b7: 00           nop
53b8: a3           and  e
53b9: 00           nop
53ba: a2           and  d
53bb: 00           nop
53bc: a1           and  c
53bd: 00           nop
53be: a0           and  b
53bf: 00           nop
53c0: 9f           sbc  a,a
53c1: 00           nop
53c2: 9e           sbc  a,(hl)
53c3: 00           nop
53c4: 9d           sbc  a,l
53c5: 00           nop
53c6: 9c           sbc  a,h
53c7: 00           nop
53c8: 47           ld   b,a
53c9: 00           nop
53ca: 46           ld   b,(hl)
53cb: 00           nop
53cc: 45           ld   b,l
53cd: 00           nop
53ce: 02           ld   (bc),a
53cf: 00           nop
53d0: 01 00 99     ld   bc,$9900
53d3: 00           nop
53d4: 9e           sbc  a,(hl)
53d5: 00           nop
53d6: 9d           sbc  a,l
53d7: 00           nop
53d8: 9c           sbc  a,h
53d9: 00           nop
53da: a4           and  h
53db: 00           nop
53dc: a3           and  e
53dd: 00           nop
53de: a2           and  d
53df: 00           nop
53e0: a1           and  c
53e1: 00           nop
53e2: a0           and  b
53e3: 00           nop
53e4: 9f           sbc  a,a
53e5: 00           nop
53e6: 9e           sbc  a,(hl)
53e7: 00           nop
53e8: 9d           sbc  a,l
53e9: 00           nop
53ea: 9b           sbc  a,e
53eb: 00           nop
53ec: 9a           sbc  a,d
53ed: 00           nop
53ee: 0f           rrca
53ef: 00           nop
53f0: 0f           rrca
53f1: 00           nop
53f2: 0f           rrca
53f3: 00           nop
53f4: 0f           rrca
53f5: 00           nop
53f6: 0f           rrca
53f7: 00           nop
53f8: 0f           rrca
53f9: 00           nop
53fa: 0f           rrca
53fb: 00           nop
53fc: 0f           rrca
53fd: 00           nop
53fe: 0f           rrca
53ff: 00           nop
5400: 0f           rrca
5401: 00           nop
5402: bf           cp   a
5403: 12           ld   (de),a
5404: be           cp   (hl)
5405: 12           ld   (de),a
5406: bf           cp   a
5407: 12           ld   (de),a
5408: be           cp   (hl)
5409: 12           ld   (de),a
540a: bf           cp   a
540b: 12           ld   (de),a
540c: be           cp   (hl)
540d: 12           ld   (de),a
540e: bf           cp   a
540f: 12           ld   (de),a
5410: be           cp   (hl)
5411: 12           ld   (de),a
5412: af           xor  a
5413: 00           nop
5414: 0f           rrca
5415: 00           nop
5416: af           xor  a
5417: 00           nop
5418: 0f           rrca
5419: 00           nop
541a: af           xor  a
541b: 00           nop
541c: 0f           rrca
541d: 00           nop
541e: 0f           rrca
541f: 00           nop
5420: 0f           rrca
5421: 00           nop
5422: 0f           rrca
5423: 00           nop
5424: 0f           rrca
5425: 00           nop
5426: 0f           rrca
5427: 00           nop
5428: 0f           rrca
5429: 00           nop
542a: 0f           rrca
542b: 00           nop
542c: ae           xor  (hl)
542d: 00           nop
542e: ad           xor  l
542f: 00           nop
5430: ac           xor  h
5431: 00           nop
5432: 0e 00        ld   c,$00
5434: 0e 00        ld   c,$00
5436: 42           ld   b,d
5437: 00           nop
5438: 41           ld   b,c
5439: 00           nop
543a: 40           ld   b,b
543b: 00           nop
543c: 0b           dec  bc
543d: 00           nop
543e: 0a           ld   a,(bc)
543f: 00           nop
5440: d7           rst  $10
5441: 00           nop
5442: d6 00        sub  $00
5444: 09           add  hl,bc
5445: 00           nop
5446: 08           ex   af,af'
5447: 00           nop
5448: d5           push de
5449: 00           nop
544a: d4 00 07     call nc,$0700
544d: 00           nop
544e: 06 00        ld   b,$00
5450: d7           rst  $10
5451: 00           nop
5452: d6 00        sub  $00
5454: 09           add  hl,bc
5455: 00           nop
5456: 08           ex   af,af'
5457: 00           nop
5458: 83           add  a,e
5459: 00           nop
545a: 82           add  a,d
545b: 00           nop
545c: 0d           dec  c
545d: 00           nop
545e: 0d           dec  c
545f: 00           nop
5460: 0d           dec  c
5461: 00           nop
5462: 0d           dec  c
5463: 00           nop
5464: 0d           dec  c
5465: 00           nop
5466: 0d           dec  c
5467: 00           nop
5468: 0d           dec  c
5469: 00           nop
546a: 0d           dec  c
546b: 00           nop
546c: 0d           dec  c
546d: 00           nop
546e: 0d           dec  c
546f: 00           nop
5470: 0d           dec  c
5471: 00           nop
5472: 0d           dec  c
5473: 00           nop
5474: 0d           dec  c
5475: 00           nop
5476: 0d           dec  c
5477: 00           nop
5478: 0d           dec  c
5479: 00           nop
547a: 0d           dec  c
547b: 00           nop
547c: 0d           dec  c
547d: 00           nop
547e: 0d           dec  c
547f: 00           nop
5480: 0d           dec  c
5481: 00           nop
5482: 0d           dec  c
5483: 00           nop
5484: 0d           dec  c
5485: 00           nop
5486: 0d           dec  c
5487: 00           nop
5488: 0d           dec  c
5489: 00           nop
548a: 0d           dec  c
548b: 00           nop
548c: 0d           dec  c
548d: 00           nop
548e: 0d           dec  c
548f: 00           nop
5490: 0d           dec  c
5491: 00           nop
5492: 0d           dec  c
5493: 00           nop
5494: 0d           dec  c
5495: 00           nop
5496: 0d           dec  c
5497: 00           nop
5498: 0d           dec  c
5499: 00           nop
549a: 0d           dec  c
549b: 00           nop
549c: 0d           dec  c
549d: 00           nop
549e: 0d           dec  c
549f: 00           nop
54a0: 0d           dec  c
54a1: 00           nop
54a2: 0d           dec  c
54a3: 00           nop
54a4: 0d           dec  c
54a5: 00           nop
54a6: 0d           dec  c
54a7: 00           nop
54a8: 0d           dec  c
54a9: 00           nop
54aa: 0d           dec  c
54ab: 00           nop
54ac: 0d           dec  c
54ad: 00           nop
54ae: 3c           inc  a
54af: 00           nop
54b0: 3b           dec  sp
54b1: 00           nop
54b2: 3a 00 39     ld   a,($3900)
54b5: 00           nop
54b6: 38 00        jr   c,$54B8
54b8: 37           scf
54b9: 00           nop
54ba: 36 00        ld   (hl),$00
54bc: 35           dec  (hl)
54bd: 00           nop
54be: 34           inc  (hl)
54bf: 00           nop
54c0: 33           inc  sp
54c1: 00           nop
54c2: 32 00 3f     ld   ($3F00),a
54c5: 00           nop
54c6: 3e 00        ld   a,$00
54c8: 3d           dec  a
54c9: 00           nop
54ca: 0d           dec  c
54cb: 00           nop
54cc: 0d           dec  c
54cd: 00           nop
54ce: 0d           dec  c
54cf: 00           nop
54d0: 81           add  a,c
54d1: 00           nop
54d2: 80           add  a,b
54d3: 00           nop
54d4: 7f           ld   a,a
54d5: 00           nop
54d6: 0b           dec  bc
54d7: 00           nop
54d8: 0a           ld   a,(bc)
54d9: 00           nop
54da: d7           rst  $10
54db: 00           nop
54dc: d6 00        sub  $00
54de: 07           rlca
54df: 00           nop
54e0: 06 00        ld   b,$00
54e2: 21 00 20     ld   hl,$2000
54e5: 00           nop
54e6: 1f           rra
54e7: 00           nop
54e8: 1e 00        ld   e,$00
54ea: 03           inc  bc
54eb: 00           nop
54ec: 47           ld   b,a
54ed: 12           ld   (de),a
54ee: 46           ld   b,(hl)
54ef: 12           ld   (de),a
54f0: 45           ld   b,l
54f1: 12           ld   (de),a
54f2: 05           dec  b
54f3: 00           nop
54f4: 04           inc  b
54f5: 00           nop
54f6: 03           inc  bc
54f7: 00           nop
54f8: 02           ld   (bc),a
54f9: 00           nop
54fa: 01 00 00     ld   bc,$0000
54fd: 00           nop
54fe: 05           dec  b
54ff: 0c           inc  c
5500: 04           inc  b
5501: 0c           inc  c
5502: 03           inc  bc
5503: 0c           inc  c
5504: 02           ld   (bc),a
5505: 0c           inc  c
5506: 01 0c 00     ld   bc,$000C
5509: 0c           inc  c
550a: 47           ld   b,a
550b: 00           nop
550c: 46           ld   b,(hl)
550d: 00           nop
550e: 45           ld   b,l
550f: 00           nop
5510: 02           ld   (bc),a
5511: 06 01        ld   b,$01
5513: 06 00        ld   b,$00
5515: 06 05        ld   b,$05
5517: 12           ld   (de),a
5518: 04           inc  b
5519: 12           ld   (de),a
551a: 03           inc  bc
551b: 12           ld   (de),a
551c: 02           ld   (bc),a
551d: 12           ld   (de),a
551e: 01 12 00     ld   bc,$0012
5521: 12           ld   (de),a
5522: 47           ld   b,a
5523: 12           ld   (de),a
5524: 46           ld   b,(hl)
5525: 12           ld   (de),a
5526: 45           ld   b,l
5527: 12           ld   (de),a
5528: 05           dec  b
5529: 00           nop
552a: 04           inc  b
552b: 00           nop
552c: 03           inc  bc
552d: 00           nop
552e: 02           ld   (bc),a
552f: 00           nop
5530: 01 00 00     ld   bc,$0000
5533: 00           nop
5534: 47           ld   b,a
5535: 06 46        ld   b,$46
5537: 06 45        ld   b,$45
5539: 06 05        ld   b,$05
553b: 12           ld   (de),a
553c: 04           inc  b
553d: 12           ld   (de),a
553e: 03           inc  bc
553f: 12           ld   (de),a
5540: 02           ld   (bc),a
5541: 00           nop
5542: 01 00 00     ld   bc,$0000
5545: 00           nop
5546: 47           ld   b,a
5547: 12           ld   (de),a
5548: 46           ld   b,(hl)
5549: 12           ld   (de),a
554a: 45           ld   b,l
554b: 12           ld   (de),a
554c: 05           dec  b
554d: 12           ld   (de),a
554e: 04           inc  b
554f: 12           ld   (de),a
5550: 03           inc  bc
5551: 12           ld   (de),a
5552: 02           ld   (bc),a
5553: 00           nop
5554: 01 00 00     ld   bc,$0000
5557: 00           nop
5558: 02           ld   (bc),a
5559: 00           nop
555a: 01 00 00     ld   bc,$0000
555d: 00           nop
555e: 47           ld   b,a
555f: 06 46        ld   b,$46
5561: 06 45        ld   b,$45
5563: 06 05        ld   b,$05
5565: 06 04        ld   b,$04
5567: 06 03        ld   b,$03
5569: 06 02        ld   b,$02
556b: 00           nop
556c: 01 00 00     ld   bc,$0000
556f: 00           nop
5570: 47           ld   b,a
5571: 00           nop
5572: 46           ld   b,(hl)
5573: 00           nop
5574: 45           ld   b,l
5575: 00           nop
5576: 05           dec  b
5577: 00           nop
5578: 04           inc  b
5579: 00           nop
557a: 03           inc  bc
557b: 00           nop
557c: 02           ld   (bc),a
557d: 00           nop
557e: 01 00 00     ld   bc,$0000
5581: 00           nop
5582: 05           dec  b
5583: 00           nop
5584: 04           inc  b
5585: 00           nop
5586: 03           inc  bc
5587: 00           nop
5588: 02           ld   (bc),a
5589: 00           nop
558a: 01 00 00     ld   bc,$0000
558d: 00           nop
558e: 47           ld   b,a
558f: 00           nop
5590: 46           ld   b,(hl)
5591: 00           nop
5592: 45           ld   b,l
5593: 00           nop
5594: 05           dec  b
5595: 00           nop
5596: 04           inc  b
5597: 00           nop
5598: 03           inc  bc
5599: 00           nop
559a: 02           ld   (bc),a
559b: 00           nop
559c: 01 00 00     ld   bc,$0000
559f: 00           nop
55a0: 47           ld   b,a
55a1: 00           nop
55a2: 46           ld   b,(hl)
55a3: 00           nop
55a4: 45           ld   b,l
55a5: 00           nop
55a6: d3 00        out  ($00),a
55a8: d2 00 c2     jp   nc,$C200
55ab: 07           rlca
55ac: f0           ret  p
55ad: 00           nop
55ae: c2 07 c2     jp   nz,$C207
55b1: 07           rlca
55b2: c2 07 f0     jp   nz,$F007
55b5: 00           nop
55b6: c2 07 c2     jp   nz,$C207
55b9: 07           rlca
55ba: c2 07 f0     jp   nz,$F007
55bd: 00           nop
55be: c2 07 c2     jp   nz,$C207
55c1: 07           rlca
55c2: c2 07 f1     jp   nz,$F107
55c5: 00           nop
55c6: f1           pop  af
55c7: 00           nop
55c8: f1           pop  af
55c9: 00           nop
55ca: f1           pop  af
55cb: 00           nop
55cc: c2 07 c2     jp   nz,$C207
55cf: 07           rlca
55d0: ba           cp   d
55d1: 00           nop
55d2: b9           cp   c
55d3: 00           nop
55d4: 0d           dec  c
55d5: 00           nop
55d6: 0d           dec  c
55d7: 00           nop
55d8: 0d           dec  c
55d9: 00           nop
55da: 0d           dec  c
55db: 00           nop
55dc: 0d           dec  c
55dd: 00           nop
55de: 0d           dec  c
55df: 00           nop
55e0: 0d           dec  c
55e1: 00           nop
55e2: 0d           dec  c
55e3: 00           nop
55e4: 0d           dec  c
55e5: 00           nop
55e6: 0d           dec  c
55e7: 00           nop
55e8: 0d           dec  c
55e9: 00           nop
55ea: 0d           dec  c
55eb: 00           nop
55ec: 81           add  a,c
55ed: 00           nop
55ee: 80           add  a,b
55ef: 00           nop
55f0: 7f           ld   a,a
55f1: 00           nop
55f2: 0b           dec  bc
55f3: 00           nop
55f4: 0a           ld   a,(bc)
55f5: 00           nop
55f6: d7           rst  $10
55f7: 00           nop
55f8: d6 00        sub  $00
55fa: 07           rlca
55fb: 00           nop
55fc: 06 00        ld   b,$00
55fe: d5           push de
55ff: 00           nop
5600: d4 00 09     call nc,$0900
5603: 00           nop
5604: 08           ex   af,af'
5605: 00           nop
5606: d7           rst  $10
5607: 00           nop
5608: d6 00        sub  $00
560a: 0b           dec  bc
560b: 00           nop
560c: 0a           ld   a,(bc)
560d: 00           nop
560e: d5           push de
560f: 00           nop
5610: d4 00 07     call nc,$0700
5613: 00           nop
5614: 06 00        ld   b,$00
5616: 44           ld   b,h
5617: 00           nop
5618: 43           ld   b,e
5619: 00           nop
561a: f3           di
561b: 00           nop
561c: f3           di
561d: 00           nop
561e: f3           di
561f: 00           nop
5620: 97           sub  a
5621: 00           nop
5622: 98           sbc  a,b
5623: 00           nop
5624: 98           sbc  a,b
5625: 06 97        ld   b,$97
5627: 00           nop
5628: 97           sub  a
5629: 00           nop
562a: 98           sbc  a,b
562b: 12           ld   (de),a
562c: 8a           adc  a,d
562d: 09           add  hl,bc
562e: 89           adc  a,c
562f: 09           add  hl,bc
5630: 88           adc  a,b
5631: 09           add  hl,bc
5632: 97           sub  a
5633: 03           inc  bc
5634: 98           sbc  a,b
5635: 03           inc  bc
5636: 97           sub  a
5637: 03           inc  bc
5638: 98           sbc  a,b
5639: 15           dec  d
563a: 97           sub  a
563b: 03           inc  bc
563c: 87           add  a,a
563d: 03           inc  bc
563e: 86           add  a,(hl)
563f: 03           inc  bc
5640: 85           add  a,l
5641: 03           inc  bc
5642: 84           add  a,h
5643: 03           inc  bc
5644: 97           sub  a
5645: 00           nop
5646: 97           sub  a
5647: 00           nop
5648: 98           sbc  a,b
5649: 06 97        ld   b,$97
564b: 00           nop
564c: 87           add  a,a
564d: 06 86        ld   b,$86
564f: 06 85        ld   b,$85
5651: 06 84        ld   b,$84
5653: 06 98        ld   b,$98
5655: 0f           rrca
5656: 97           sub  a
5657: 09           add  hl,bc
5658: 98           sbc  a,b
5659: 09           add  hl,bc
565a: 97           sub  a
565b: 09           add  hl,bc
565c: 87           add  a,a
565d: 09           add  hl,bc
565e: 86           add  a,(hl)
565f: 09           add  hl,bc
5660: 85           add  a,l
5661: 09           add  hl,bc
5662: 84           add  a,h
5663: 09           add  hl,bc
5664: 97           sub  a
5665: 00           nop
5666: 97           sub  a
5667: 00           nop
5668: 98           sbc  a,b
5669: 0c           inc  c
566a: 97           sub  a
566b: 00           nop
566c: 98           sbc  a,b
566d: 00           nop
566e: 97           sub  a
566f: 00           nop
5670: 87           add  a,a
5671: 00           nop
5672: 86           add  a,(hl)
5673: 00           nop
5674: 85           add  a,l
5675: 00           nop
5676: 84           add  a,h
5677: 00           nop
5678: 97           sub  a
5679: 03           inc  bc
567a: 97           sub  a
567b: 03           inc  bc
567c: 98           sbc  a,b
567d: 0f           rrca
567e: 98           sbc  a,b
567f: 09           add  hl,bc
5680: 97           sub  a
5681: 03           inc  bc
5682: 97           sub  a
5683: 03           inc  bc
5684: 97           sub  a
5685: 03           inc  bc
5686: 87           add  a,a
5687: 15           dec  d
5688: 86           add  a,(hl)
5689: 15           dec  d
568a: 85           add  a,l
568b: 15           dec  d
568c: 84           add  a,h
568d: 15           dec  d
568e: 97           sub  a
568f: 00           nop
5690: 97           sub  a
5691: 00           nop
5692: 97           sub  a
5693: 00           nop
5694: 98           sbc  a,b
5695: 00           nop
5696: 97           sub  a
5697: 00           nop
5698: 98           sbc  a,b
5699: 12           ld   (de),a
569a: 8a           adc  a,d
569b: 03           inc  bc
569c: 89           adc  a,c
569d: 03           inc  bc
569e: 88           adc  a,b
569f: 03           inc  bc
56a0: 97           sub  a
56a1: 03           inc  bc
56a2: 97           sub  a
56a3: 03           inc  bc
56a4: 98           sbc  a,b
56a5: 03           inc  bc
56a6: 98           sbc  a,b
56a7: 0f           rrca
56a8: 97           sub  a
56a9: 03           inc  bc
56aa: 98           sbc  a,b
56ab: 1b           dec  de
56ac: f3           di
56ad: 03           inc  bc
56ae: f3           di
56af: 03           inc  bc
56b0: f2 03 42     jp   p,$4203
56b3: 00           nop
56b4: 41           ld   b,c
56b5: 00           nop
56b6: 40           ld   b,b
56b7: 00           nop
56b8: 0b           dec  bc
56b9: 00           nop
56ba: 0a           ld   a,(bc)
56bb: 00           nop
56bc: d7           rst  $10
56bd: 00           nop
56be: d6 00        sub  $00
56c0: 09           add  hl,bc
56c1: 00           nop
56c2: 08           ex   af,af'
56c3: 00           nop
56c4: d5           push de
56c5: 00           nop
56c6: d4 00 07     call nc,$0700
56c9: 00           nop
56ca: 06 00        ld   b,$00
56cc: 83           add  a,e
56cd: 00           nop
56ce: 82           add  a,d
56cf: 00           nop
56d0: 0d           dec  c
56d1: 00           nop
56d2: 0d           dec  c
56d3: 00           nop
56d4: 0d           dec  c
56d5: 00           nop
56d6: 0d           dec  c
56d7: 00           nop
56d8: 0d           dec  c
56d9: 00           nop
56da: 0d           dec  c
56db: 00           nop
56dc: ff           rst  $38
56dd: 03           inc  bc
56de: fe 03        cp   $03
56e0: fd           db   $fd
56e1: 03           inc  bc
56e2: fc 03 6d     call m,$6D03
56e5: 03           inc  bc
56e6: 6c           ld   l,h
56e7: 03           inc  bc
56e8: 6b           ld   l,e
56e9: 03           inc  bc
56ea: 6a           ld   l,d
56eb: 03           inc  bc
56ec: 6d           ld   l,l
56ed: 03           inc  bc
56ee: 6c           ld   l,h
56ef: 03           inc  bc
56f0: 6b           ld   l,e
56f1: 03           inc  bc
56f2: 6a           ld   l,d
56f3: 03           inc  bc
56f4: 5d           ld   e,l
56f5: 03           inc  bc
56f6: 5c           ld   e,h
56f7: 03           inc  bc
56f8: 5b           ld   e,e
56f9: 03           inc  bc
56fa: 5a           ld   e,d
56fb: 03           inc  bc
56fc: 6d           ld   l,l
56fd: 07           rlca
56fe: 6c           ld   l,h
56ff: 07           rlca
5700: 6b           ld   l,e
5701: 07           rlca
5702: 6a           ld   l,d
5703: 07           rlca
5704: 69           ld   l,c
5705: 0b           dec  bc
5706: 68           ld   l,b
5707: 0b           dec  bc
5708: 67           ld   h,a
5709: 0b           dec  bc
570a: 66           ld   h,(hl)
570b: 0b           dec  bc
570c: 61           ld   h,c
570d: 0b           dec  bc
570e: 60           ld   h,b
570f: 0b           dec  bc
5710: 5f           ld   e,a
5711: 0b           dec  bc
5712: 5e           ld   e,(hl)
5713: 0b           dec  bc
5714: 61           ld   h,c
5715: 0b           dec  bc
5716: 60           ld   h,b
5717: 0b           dec  bc
5718: 5f           ld   e,a
5719: 0b           dec  bc
571a: 5e           ld   e,(hl)
571b: 0b           dec  bc
571c: 65           ld   h,l
571d: 07           rlca
571e: 64           ld   h,h
571f: 07           rlca
5720: 63           ld   h,e
5721: 07           rlca
5722: 62           ld   h,d
5723: 07           rlca
5724: 6d           ld   l,l
5725: 03           inc  bc
5726: 6c           ld   l,h
5727: 03           inc  bc
5728: 6b           ld   l,e
5729: 03           inc  bc
572a: 6a           ld   l,d
572b: 03           inc  bc
572c: fb           ei
572d: 03           inc  bc
572e: fa 03 f9     jp   m,$F903
5731: 03           inc  bc
5732: f8           ret  m
5733: 03           inc  bc
5734: 0d           dec  c
5735: 00           nop
5736: 0d           dec  c
5737: 00           nop
5738: 0d           dec  c
5739: 00           nop
573a: 0d           dec  c
573b: 00           nop
573c: 0d           dec  c
573d: 00           nop
573e: 0d           dec  c
573f: 00           nop
5740: 0d           dec  c
5741: 00           nop
5742: 0d           dec  c
5743: 00           nop
5744: 0d           dec  c
5745: 00           nop
5746: 0d           dec  c
5747: 00           nop
5748: 72           ld   (hl),d
5749: 15           dec  d
574a: 71           ld   (hl),c
574b: 15           dec  d
574c: 70           ld   (hl),b
574d: 15           dec  d
574e: 6f           ld   l,a
574f: 15           dec  d
5750: 6e           ld   l,(hl)
5751: 15           dec  d
5752: 0e 00        ld   c,$00
5754: 0e 00        ld   c,$00
5756: 0e 00        ld   c,$00
5758: 0e 00        ld   c,$00
575a: 0e 00        ld   c,$00
575c: 30 00        jr   nc,$575E
575e: 2f           cpl
575f: 00           nop
5760: 2e 00        ld   l,$00
5762: 2d           dec  l
5763: 00           nop
5764: 2c           inc  l
5765: 00           nop
5766: 2b           dec  hl
5767: 00           nop
5768: 0d           dec  c
5769: 00           nop
576a: 0d           dec  c
576b: 00           nop
576c: 0d           dec  c
576d: 00           nop
576e: 0d           dec  c
576f: 00           nop
5770: 0d           dec  c
5771: 00           nop
5772: 0d           dec  c
5773: 00           nop
5774: 0d           dec  c
5775: 00           nop
5776: 0d           dec  c
5777: 00           nop
5778: 0d           dec  c
5779: 00           nop
577a: 0d           dec  c
577b: 00           nop
577c: 0d           dec  c
577d: 06 0d        ld   b,$0D
577f: 06 96        ld   b,$96
5781: 06 95        ld   b,$95
5783: 06 94        ld   b,$94
5785: 06 93        ld   b,$93
5787: 06 13        ld   b,$13
5789: 06 12        ld   b,$12
578b: 06 78        ld   b,$78
578d: 02           ld   (bc),a
578e: 77           ld   (hl),a
578f: 02           ld   (bc),a
5790: 76           halt
5791: 02           ld   (bc),a
5792: 75           ld   (hl),l
5793: 02           ld   (bc),a
5794: 74           ld   (hl),h
5795: 02           ld   (bc),a
5796: 73           ld   (hl),e
5797: 02           ld   (bc),a
5798: 13           inc  de
5799: 02           ld   (bc),a
579a: 12           ld   (de),a
579b: 02           ld   (bc),a
579c: 78           ld   a,b
579d: 1c           inc  e
579e: 77           ld   (hl),a
579f: 1c           inc  e
57a0: 74           ld   (hl),h
57a1: 00           nop
57a2: 73           ld   (hl),e
57a3: 00           nop
57a4: 13           inc  de
57a5: 00           nop
57a6: 12           ld   (de),a
57a7: 00           nop
57a8: 11 00 10     ld   de,$1000
57ab: 00           nop
57ac: 3f           ccf
57ad: 00           nop
57ae: 3e 00        ld   a,$00
57b0: 3d           dec  a
57b1: 00           nop
57b2: 0d           dec  c
57b3: 00           nop
57b4: 0d           dec  c
57b5: 00           nop
57b6: 0d           dec  c
57b7: 00           nop
57b8: 0d           dec  c
57b9: 00           nop
57ba: ff           rst  $38
57bb: 16 fe        ld   d,$FE
57bd: 16 fd        ld   d,$FD
57bf: 16 fc        ld   d,$FC
57c1: 16 6d        ld   d,$6D
57c3: 16 6c        ld   d,$6C
57c5: 16 6b        ld   d,$6B
57c7: 16 6a        ld   d,$6A
57c9: 16 69        ld   d,$69
57cb: 1a           ld   a,(de)
57cc: 68           ld   l,b
57cd: 1a           ld   a,(de)
57ce: 67           ld   h,a
57cf: 1a           ld   a,(de)
57d0: 66           ld   h,(hl)
57d1: 1a           ld   a,(de)
57d2: 61           ld   h,c
57d3: 1a           ld   a,(de)
57d4: 60           ld   h,b
57d5: 1a           ld   a,(de)
57d6: 5f           ld   e,a
57d7: 1a           ld   a,(de)
57d8: 5e           ld   e,(hl)
57d9: 1a           ld   a,(de)
57da: 65           ld   h,l
57db: 1a           ld   a,(de)
57dc: 64           ld   h,h
57dd: 1a           ld   a,(de)
57de: 63           ld   h,e
57df: 1a           ld   a,(de)
57e0: 62           ld   h,d
57e1: 1a           ld   a,(de)
57e2: 6d           ld   l,l
57e3: 16 6c        ld   d,$6C
57e5: 16 6b        ld   d,$6B
57e7: 16 6a        ld   d,$6A
57e9: 16 fb        ld   d,$FB
57eb: 16 fa        ld   d,$FA
57ed: 16 f9        ld   d,$F9
57ef: 16 f8        ld   d,$F8
57f1: 16 0d        ld   d,$0D
57f3: 00           nop
57f4: 0d           dec  c
57f5: 00           nop
57f6: 0d           dec  c
57f7: 00           nop
57f8: 0d           dec  c
57f9: 00           nop
57fa: 81           add  a,c
57fb: 00           nop
57fc: 80           add  a,b
57fd: 00           nop
57fe: 7f           ld   a,a
57ff: 00           nop
5800: 0b           dec  bc
5801: 00           nop
5802: 0a           ld   a,(bc)
5803: 00           nop
5804: d5           push de
5805: 00           nop
5806: d4 00 09     call nc,$0900
5809: 00           nop
580a: 08           ex   af,af'
580b: 00           nop
580c: d7           rst  $10
580d: 00           nop
580e: d6 00        sub  $00
5810: 07           rlca
5811: 00           nop
5812: 06 00        ld   b,$00
5814: d5           push de
5815: 00           nop
5816: d4 00 0b     call nc,$0B00
5819: 00           nop
581a: 0a           ld   a,(bc)
581b: 00           nop
581c: 21 00 20     ld   hl,$2000
581f: 00           nop
5820: 1f           rra
5821: 00           nop
5822: 1e 00        ld   e,$00
5824: 1d           dec  e
5825: 00           nop
5826: 1c           inc  e
5827: 00           nop
5828: 1b           dec  de
5829: 00           nop
582a: 1a           ld   a,(de)
582b: 00           nop
582c: 0b           dec  bc
582d: 00           nop
582e: 0a           ld   a,(bc)
582f: 00           nop
5830: d5           push de
5831: 00           nop
5832: d4 00 09     call nc,$0900
5835: 00           nop
5836: 08           ex   af,af'
5837: 00           nop
5838: 83           add  a,e
5839: 00           nop
583a: 82           add  a,d
583b: 00           nop
583c: 0d           dec  c
583d: 00           nop
583e: 0d           dec  c
583f: 00           nop
5840: 0d           dec  c
5841: 00           nop
5842: 0d           dec  c
5843: 00           nop
5844: 0d           dec  c
5845: 00           nop
5846: 0d           dec  c
5847: 00           nop
5848: 0d           dec  c
5849: 00           nop
584a: 0d           dec  c
584b: 00           nop
584c: 0d           dec  c
584d: 00           nop
584e: 0d           dec  c
584f: 00           nop
5850: 0d           dec  c
5851: 00           nop
5852: 0d           dec  c
5853: 00           nop
5854: 5d           ld   e,l
5855: 07           rlca
5856: 5c           ld   e,h
5857: 07           rlca
5858: 5b           ld   e,e
5859: 07           rlca
585a: 5a           ld   e,d
585b: 07           rlca
585c: 6d           ld   l,l
585d: 0b           dec  bc
585e: 6c           ld   l,h
585f: 0b           dec  bc
5860: 6b           ld   l,e
5861: 0b           dec  bc
5862: 6a           ld   l,d
5863: 0b           dec  bc
5864: 6d           ld   l,l
5865: 0f           rrca
5866: 6c           ld   l,h
5867: 0f           rrca
5868: 6b           ld   l,e
5869: 0f           rrca
586a: 6a           ld   l,d
586b: 0f           rrca
586c: 6d           ld   l,l
586d: 0f           rrca
586e: 6c           ld   l,h
586f: 0f           rrca
5870: 6b           ld   l,e
5871: 0f           rrca
5872: 6a           ld   l,d
5873: 0f           rrca
5874: 0d           dec  c
5875: 00           nop
5876: 0d           dec  c
5877: 00           nop
5878: 0d           dec  c
5879: 00           nop
587a: 0d           dec  c
587b: 00           nop
587c: 0d           dec  c
587d: 00           nop
587e: 0d           dec  c
587f: 00           nop
5880: 0d           dec  c
5881: 00           nop
5882: 0d           dec  c
5883: 00           nop
5884: 0d           dec  c
5885: 00           nop
5886: 31 00 0d     ld   sp,$0D00
5889: 00           nop
588a: 0d           dec  c
588b: 00           nop
588c: 0d           dec  c
588d: 00           nop
588e: 72           ld   (hl),d
588f: 00           nop
5890: 71           ld   (hl),c
5891: 00           nop
5892: 70           ld   (hl),b
5893: 00           nop
5894: 6f           ld   l,a
5895: 00           nop
5896: 6e           ld   l,(hl)
5897: 00           nop
5898: 0e 00        ld   c,$00
589a: 0e 00        ld   c,$00
589c: 0e 00        ld   c,$00
589e: 0e 00        ld   c,$00
58a0: 0e 00        ld   c,$00
58a2: 0e 00        ld   c,$00
58a4: 0e 00        ld   c,$00
58a6: 0e 00        ld   c,$00
58a8: 0e 00        ld   c,$00
58aa: 0e 00        ld   c,$00
58ac: 0e 00        ld   c,$00
58ae: 0e 00        ld   c,$00
58b0: 0e 00        ld   c,$00
58b2: 0e 00        ld   c,$00
58b4: 0e 00        ld   c,$00
58b6: 0e 00        ld   c,$00
58b8: 0e 00        ld   c,$00
58ba: 0e 00        ld   c,$00
58bc: af           xor  a
58bd: 00           nop
58be: 0f           rrca
58bf: 00           nop
58c0: b6           or   (hl)
58c1: 00           nop
58c2: b6           or   (hl)
58c3: 00           nop
58c4: b6           or   (hl)
58c5: 00           nop
58c6: b5           or   l
58c7: 00           nop
58c8: b4           or   h
58c9: 00           nop
58ca: b6           or   (hl)
58cb: 00           nop
58cc: b6           or   (hl)
58cd: 00           nop
58ce: b6           or   (hl)
58cf: 00           nop
58d0: 0f           rrca
58d1: 00           nop
58d2: b3           or   e
58d3: 00           nop
58d4: b7           or   a
58d5: 00           nop
58d6: b7           or   a
58d7: 00           nop
58d8: b7           or   a
58d9: 00           nop
58da: b7           or   a
58db: 00           nop
58dc: b7           or   a
58dd: 00           nop
58de: b7           or   a
58df: 00           nop
58e0: b7           or   a
58e1: 00           nop
58e2: b7           or   a
58e3: 00           nop
58e4: b7           or   a
58e5: 00           nop
58e6: 27           daa
58e7: 00           nop
58e8: b8           cp   b
58e9: 00           nop
58ea: b8           cp   b
58eb: 00           nop
58ec: b8           cp   b
58ed: 00           nop
58ee: b8           cp   b
58ef: 00           nop
58f0: 26 00        ld   h,$00
58f2: 0e 00        ld   c,$00
58f4: 0e 00        ld   c,$00
58f6: 0e 00        ld   c,$00
58f8: 0e 00        ld   c,$00
58fa: 0e 00        ld   c,$00
58fc: 0e 00        ld   c,$00
58fe: 0e 00        ld   c,$00
5900: 0e 00        ld   c,$00
5902: 0e 00        ld   c,$00
5904: 0e 00        ld   c,$00
5906: 0e 00        ld   c,$00
5908: 0e 00        ld   c,$00
590a: 0e 00        ld   c,$00
590c: 0e 00        ld   c,$00
590e: 0e 00        ld   c,$00
5910: 0e 00        ld   c,$00
5912: 0e 00        ld   c,$00
5914: 0e 00        ld   c,$00
5916: 0e 00        ld   c,$00
5918: 0e 00        ld   c,$00
591a: 0e 00        ld   c,$00
591c: 0e 00        ld   c,$00
591e: 42           ld   b,d
591f: 00           nop
5920: 41           ld   b,c
5921: 00           nop
5922: 40           ld   b,b
5923: 00           nop
5924: 0b           dec  bc
5925: 00           nop
5926: 0a           ld   a,(bc)
5927: 00           nop
5928: d7           rst  $10
5929: 00           nop
592a: d6 00        sub  $00
592c: 09           add  hl,bc
592d: 00           nop
592e: 08           ex   af,af'
592f: 00           nop
5930: d5           push de
5931: 00           nop
5932: d4 00 07     call nc,$0700
5935: 00           nop
5936: 06 00        ld   b,$00
5938: 21 00 20     ld   hl,$2000
593b: 00           nop
593c: 1f           rra
593d: 00           nop
593e: 1e 00        ld   e,$00
5940: 03           inc  bc
5941: 00           nop
5942: 02           ld   (bc),a
5943: 00           nop
5944: 01 00 00     ld   bc,$0000
5947: 00           nop
5948: 47           ld   b,a
5949: 12           ld   (de),a
594a: 46           ld   b,(hl)
594b: 12           ld   (de),a
594c: 45           ld   b,l
594d: 12           ld   (de),a
594e: 05           dec  b
594f: 12           ld   (de),a
5950: 04           inc  b
5951: 12           ld   (de),a
5952: 03           inc  bc
5953: 12           ld   (de),a
5954: 02           ld   (bc),a
5955: 00           nop
5956: 01 00 00     ld   bc,$0000
5959: 00           nop
595a: 05           dec  b
595b: 00           nop
595c: 04           inc  b
595d: 00           nop
595e: 1d           dec  e
595f: 00           nop
5960: 1c           inc  e
5961: 00           nop
5962: 1b           dec  de
5963: 00           nop
5964: 1a           ld   a,(de)
5965: 00           nop
5966: 0b           dec  bc
5967: 00           nop
5968: 0a           ld   a,(bc)
5969: 00           nop
596a: d5           push de
596b: 00           nop
596c: d4 00 09     call nc,$0900
596f: 00           nop
5970: 08           ex   af,af'
5971: 00           nop
5972: d7           rst  $10
5973: 00           nop
5974: d6 00        sub  $00
5976: 09           add  hl,bc
5977: 00           nop
5978: 08           ex   af,af'
5979: 00           nop
597a: d5           push de
597b: 00           nop
597c: d4 00 07     call nc,$0700
597f: 00           nop
5980: 06 00        ld   b,$00
5982: e2 00 df     jp   po,$DF00
5985: 04           inc  b
5986: df           rst  $18
5987: 0a           ld   a,(bc)
5988: e1           pop  hl
5989: 00           nop
598a: e0           ret  po
598b: 00           nop
598c: e1           pop  hl
598d: 00           nop
598e: e0           ret  po
598f: 00           nop
5990: e1           pop  hl
5991: 00           nop
5992: e0           ret  po
5993: 02           ld   (bc),a
5994: df           rst  $18
5995: 1b           dec  de
5996: df           rst  $18
5997: 0b           dec  bc
5998: df           rst  $18
5999: 02           ld   (bc),a
599a: df           rst  $18
599b: 0f           rrca
599c: df           rst  $18
599d: 00           nop
599e: df           rst  $18
599f: 08           ex   af,af'
59a0: df           rst  $18
59a1: 00           nop
59a2: df           rst  $18
59a3: 04           inc  b
59a4: df           rst  $18
59a5: 18 df        jr   $5986
59a7: 11 e1 00     ld   de,$00E1
59aa: e0           ret  po
59ab: 00           nop
59ac: e1           pop  hl
59ad: 00           nop
59ae: e0           ret  po
59af: 00           nop
59b0: e1           pop  hl
59b1: 00           nop
59b2: e0           ret  po
59b3: 00           nop
59b4: e1           pop  hl
59b5: 00           nop
59b6: e0           ret  po
59b7: 00           nop
59b8: de 00        sbc  a,$00
59ba: de 07        sbc  a,$07
59bc: de 0a        sbc  a,$0A
59be: de 01        sbc  a,$01
59c0: de 04        sbc  a,$04
59c2: de 0d        sbc  a,$0D
59c4: de 18        sbc  a,$18
59c6: dc 00 db     call c,$DB00
59c9: 00           nop
59ca: da 00 dc     jp   c,$DC00
59cd: 01 dc 00     ld   bc,$00DC
59d0: db 00        in   a,($00)
59d2: da 00 d9     jp   c,$D900
59d5: 00           nop
59d6: d8           ret  c
59d7: 00           nop
59d8: e1           pop  hl
59d9: 00           nop
59da: e0           ret  po
59db: 00           nop
59dc: e1           pop  hl
59dd: 00           nop
59de: e0           ret  po
59df: 00           nop
59e0: e1           pop  hl
59e1: 00           nop
59e2: e0           ret  po
59e3: 00           nop
59e4: e4 00 e3     call po,$E300
59e7: 00           nop
59e8: dd           db   $dd
59e9: 00           nop
59ea: dc 01 dc     call c,$DC01
59ed: 00           nop
59ee: db 00        in   a,($00)
59f0: da 00 d9     jp   c,$D900
59f3: 02           ld   (bc),a
59f4: d8           ret  c
59f5: 02           ld   (bc),a
59f6: 02           ld   (bc),a
59f7: 00           nop
59f8: 01 00 00     ld   bc,$0000
59fb: 00           nop
59fc: 47           ld   b,a
59fd: 00           nop
59fe: 46           ld   b,(hl)
59ff: 00           nop
5a00: 45           ld   b,l
5a01: 00           nop
5a02: 05           dec  b
5a03: 00           nop
5a04: e6 00        and  $00
5a06: dd           db   $dd
5a07: 02           ld   (bc),a
5a08: dc 00 db     call c,$DB00
5a0b: 00           nop
5a0c: da 00 d9     jp   c,$D900
5a0f: 08           ex   af,af'
5a10: d8           ret  c
5a11: 08           ex   af,af'
5a12: 46           ld   b,(hl)
5a13: 00           nop
5a14: 45           ld   b,l
5a15: 00           nop
5a16: 05           dec  b
5a17: 00           nop
5a18: 04           inc  b
5a19: 00           nop
5a1a: 03           inc  bc
5a1b: 00           nop
5a1c: 02           ld   (bc),a
5a1d: 00           nop
5a1e: 01 00 e5     ld   bc,$E500
5a21: 00           nop
5a22: dd           db   $dd
5a23: 08           ex   af,af'
5a24: 0e 00        ld   c,$00
5a26: 0e 00        ld   c,$00
5a28: 0e 00        ld   c,$00
5a2a: 0e 00        ld   c,$00
5a2c: 0e 00        ld   c,$00
5a2e: 0e 00        ld   c,$00
5a30: 30 00        jr   nc,$5A32
5a32: 2f           cpl
5a33: 00           nop
5a34: 2e 00        ld   l,$00
5a36: 2d           dec  l
5a37: 00           nop
5a38: 2c           inc  l
5a39: 00           nop
5a3a: 2b           dec  hl
5a3b: 00           nop
5a3c: 0d           dec  c
5a3d: 00           nop
5a3e: 0d           dec  c
5a3f: 00           nop
5a40: 0d           dec  c
5a41: 00           nop
5a42: 0d           dec  c
5a43: 00           nop
5a44: ff           rst  $38
5a45: 05           dec  b
5a46: fe 05        cp   $05
5a48: fd           db   $fd
5a49: 05           dec  b
5a4a: fc 05 6d     call m,$6D05
5a4d: 05           dec  b
5a4e: 6c           ld   l,h
5a4f: 05           dec  b
5a50: 6b           ld   l,e
5a51: 05           dec  b
5a52: 6a           ld   l,d
5a53: 05           dec  b
5a54: 6d           ld   l,l
5a55: 05           dec  b
5a56: 6c           ld   l,h
5a57: 05           dec  b
5a58: 6b           ld   l,e
5a59: 05           dec  b
5a5a: 6a           ld   l,d
5a5b: 05           dec  b
5a5c: 61           ld   h,c
5a5d: 09           add  hl,bc
5a5e: 60           ld   h,b
5a5f: 09           add  hl,bc
5a60: 5f           ld   e,a
5a61: 09           add  hl,bc
5a62: 5e           ld   e,(hl)
5a63: 09           add  hl,bc
5a64: 61           ld   h,c
5a65: 0d           dec  c
5a66: 60           ld   h,b
5a67: 0d           dec  c
5a68: 5f           ld   e,a
5a69: 0d           dec  c
5a6a: 5e           ld   e,(hl)
5a6b: 0d           dec  c
5a6c: 61           ld   h,c
5a6d: 11 60 11     ld   de,$1160
5a70: 5f           ld   e,a
5a71: 11 5e 11     ld   de,$115E
5a74: 65           ld   h,l
5a75: 0d           dec  c
5a76: 64           ld   h,h
5a77: 0d           dec  c
5a78: 63           ld   h,e
5a79: 0d           dec  c
5a7a: 62           ld   h,d
5a7b: 0d           dec  c
5a7c: 6d           ld   l,l
5a7d: 09           add  hl,bc
5a7e: 6c           ld   l,h
5a7f: 09           add  hl,bc
5a80: 6b           ld   l,e
5a81: 09           add  hl,bc
5a82: 6a           ld   l,d
5a83: 09           add  hl,bc
5a84: 6d           ld   l,l
5a85: 09           add  hl,bc
5a86: 6c           ld   l,h
5a87: 09           add  hl,bc
5a88: 6b           ld   l,e
5a89: 09           add  hl,bc
5a8a: 6a           ld   l,d
5a8b: 09           add  hl,bc
5a8c: 5d           ld   e,l
5a8d: 05           dec  b
5a8e: 5c           ld   e,h
5a8f: 05           dec  b
5a90: 5b           ld   e,e
5a91: 05           dec  b
5a92: 5a           ld   e,d
5a93: 05           dec  b
5a94: 0d           dec  c
5a95: 00           nop
5a96: 0d           dec  c
5a97: 00           nop
5a98: 0d           dec  c
5a99: 00           nop
5a9a: 0d           dec  c
5a9b: 00           nop
5a9c: 0d           dec  c
5a9d: 00           nop
5a9e: 0d           dec  c
5a9f: 00           nop
5aa0: 0d           dec  c
5aa1: 00           nop
5aa2: 72           ld   (hl),d
5aa3: 00           nop
5aa4: 71           ld   (hl),c
5aa5: 00           nop
5aa6: 70           ld   (hl),b
5aa7: 00           nop
5aa8: 6f           ld   l,a
5aa9: 00           nop
5aaa: 6e           ld   l,(hl)
5aab: 00           nop
5aac: 0e 00        ld   c,$00
5aae: 0e 00        ld   c,$00
5ab0: 0e 00        ld   c,$00
5ab2: 0e 00        ld   c,$00
5ab4: af           xor  a
5ab5: 00           nop
5ab6: 0f           rrca
5ab7: 00           nop
5ab8: b0           or   b
5ab9: 00           nop
5aba: 0f           rrca
5abb: 00           nop
5abc: b2           or   d
5abd: 00           nop
5abe: b1           or   c
5abf: 00           nop
5ac0: 0f           rrca
5ac1: 00           nop
5ac2: b0           or   b
5ac3: 00           nop
5ac4: 0f           rrca
5ac5: 00           nop
5ac6: af           xor  a
5ac7: 00           nop
5ac8: 0e 00        ld   c,$00
5aca: 0e 00        ld   c,$00
5acc: 24           inc  h
5acd: 10 24        djnz $5AF3
5acf: 10 24        djnz $5AF5
5ad1: 10 24        djnz $5AF7
5ad3: 10 24        djnz $5AF9
5ad5: 10 0e        djnz $5AE5
5ad7: 00           nop
5ad8: 0e 00        ld   c,$00
5ada: ef           rst  $28
5adb: 00           nop
5adc: 0f           rrca
5add: 00           nop
5ade: 0f           rrca
5adf: 00           nop
5ae0: 0f           rrca
5ae1: 00           nop
5ae2: 0f           rrca
5ae3: 00           nop
5ae4: ee 00        xor  $00
5ae6: 0e 00        ld   c,$00
5ae8: 0e 00        ld   c,$00
5aea: 0e 00        ld   c,$00
5aec: 23           inc  hl
5aed: 00           nop
5aee: 23           inc  hl
5aef: 00           nop
5af0: 23           inc  hl
5af1: 00           nop
5af2: 23           inc  hl
5af3: 00           nop
5af4: 23           inc  hl
5af5: 00           nop
5af6: 23           inc  hl
5af7: 00           nop
5af8: 23           inc  hl
5af9: 00           nop
5afa: 23           inc  hl
5afb: 00           nop
5afc: 23           inc  hl
5afd: 00           nop
5afe: 23           inc  hl
5aff: 00           nop
5b00: 23           inc  hl
5b01: 00           nop
5b02: 23           inc  hl
5b03: 00           nop
5b04: 23           inc  hl
5b05: 00           nop
5b06: 23           inc  hl
5b07: 00           nop
5b08: f7           rst  $30
5b09: 04           inc  b
5b0a: f6 04        or   $04
5b0c: ed           db   $ed
5b0d: 04           inc  b
5b0e: ec 04 ed     call pe,$ED04
5b11: 04           inc  b
5b12: ec 04 ed     call pe,$ED04
5b15: 04           inc  b
5b16: ec 04 ed     call pe,$ED04
5b19: 04           inc  b
5b1a: ec 04 f5     call pe,$F504
5b1d: 04           inc  b
5b1e: f4 04 23     call p,$2304
5b21: 00           nop
5b22: 23           inc  hl
5b23: 00           nop
5b24: 23           inc  hl
5b25: 00           nop
5b26: 23           inc  hl
5b27: 00           nop
5b28: 23           inc  hl
5b29: 00           nop
5b2a: 23           inc  hl
5b2b: 00           nop
5b2c: f7           rst  $30
5b2d: 0e f6        ld   c,$F6
5b2f: 0e ed        ld   c,$ED
5b31: 0e ec        ld   c,$EC
5b33: 0e ed        ld   c,$ED
5b35: 0e ec        ld   c,$EC
5b37: 0e ed        ld   c,$ED
5b39: 0e ec        ld   c,$EC
5b3b: 0e ed        ld   c,$ED
5b3d: 0e ec        ld   c,$EC
5b3f: 0e f5        ld   c,$F5
5b41: 0e f4        ld   c,$F4
5b43: 0e 23        ld   c,$23
5b45: 00           nop
5b46: 23           inc  hl
5b47: 00           nop
5b48: 23           inc  hl
5b49: 00           nop
5b4a: 23           inc  hl
5b4b: 00           nop
5b4c: 23           inc  hl
5b4d: 00           nop
5b4e: 23           inc  hl
5b4f: 00           nop
5b50: 23           inc  hl
5b51: 00           nop
5b52: 23           inc  hl
5b53: 00           nop
5b54: 23           inc  hl
5b55: 00           nop
5b56: 23           inc  hl
5b57: 00           nop
5b58: 23           inc  hl
5b59: 00           nop
5b5a: 23           inc  hl
5b5b: 00           nop
5b5c: 23           inc  hl
5b5d: 00           nop
5b5e: ab           xor  e
5b5f: 00           nop
5b60: 0f           rrca
5b61: 00           nop
5b62: 0f           rrca
5b63: 00           nop
5b64: aa           xor  d
5b65: 00           nop
5b66: 0f           rrca
5b67: 00           nop
5b68: a9           xor  c
5b69: 00           nop
5b6a: b8           cp   b
5b6b: 00           nop
5b6c: b8           cp   b
5b6d: 00           nop
5b6e: b8           cp   b
5b6f: 00           nop
5b70: b8           cp   b
5b71: 00           nop
5b72: 0e 00        ld   c,$00
5b74: 0e 00        ld   c,$00
5b76: 30 00        jr   nc,$5B78
5b78: 2f           cpl
5b79: 00           nop
5b7a: 2e 00        ld   l,$00
5b7c: 2d           dec  l
5b7d: 00           nop
5b7e: 2c           inc  l
5b7f: 00           nop
5b80: 2b           dec  hl
5b81: 00           nop
5b82: 0d           dec  c
5b83: 00           nop
5b84: 31 00 0d     ld   sp,$0D00
5b87: 00           nop
5b88: 0d           dec  c
5b89: 00           nop
5b8a: 0d           dec  c
5b8b: 00           nop
5b8c: 0d           dec  c
5b8d: 00           nop
5b8e: 0d           dec  c
5b8f: 00           nop
5b90: 0d           dec  c
5b91: 00           nop
5b92: 0d           dec  c
5b93: 00           nop
5b94: 0d           dec  c
5b95: 00           nop
5b96: 0d           dec  c
5b97: 00           nop
5b98: 0d           dec  c
5b99: 00           nop
5b9a: 0d           dec  c
5b9b: 00           nop
5b9c: 0d           dec  c
5b9d: 00           nop
5b9e: 0d           dec  c
5b9f: 00           nop
5ba0: 0d           dec  c
5ba1: 00           nop
5ba2: 0d           dec  c
5ba3: 00           nop
5ba4: 0d           dec  c
5ba5: 00           nop
5ba6: 0d           dec  c
5ba7: 00           nop
5ba8: 0d           dec  c
5ba9: 00           nop
5baa: 0d           dec  c
5bab: 00           nop
5bac: 72           ld   (hl),d
5bad: 00           nop
5bae: 71           ld   (hl),c
5baf: 00           nop
5bb0: 70           ld   (hl),b
5bb1: 00           nop
5bb2: 6f           ld   l,a
5bb3: 00           nop
5bb4: 6e           ld   l,(hl)
5bb5: 00           nop
5bb6: 0e 00        ld   c,$00
5bb8: 0e 00        ld   c,$00
5bba: 30 15        jr   nc,$5BD1
5bbc: 2f           cpl
5bbd: 15           dec  d
5bbe: 2e 15        ld   l,$15
5bc0: 2d           dec  l
5bc1: 15           dec  d
5bc2: 2c           inc  l
5bc3: 15           dec  d
5bc4: 2b           dec  hl
5bc5: 15           dec  d
5bc6: 0d           dec  c
5bc7: 00           nop
5bc8: 5d           ld   e,l
5bc9: 05           dec  b
5bca: 5c           ld   e,h
5bcb: 05           dec  b
5bcc: 5b           ld   e,e
5bcd: 05           dec  b
5bce: 5a           ld   e,d
5bcf: 05           dec  b
5bd0: 5d           ld   e,l
5bd1: 05           dec  b
5bd2: 5c           ld   e,h
5bd3: 05           dec  b
5bd4: 5b           ld   e,e
5bd5: 05           dec  b
5bd6: 5a           ld   e,d
5bd7: 05           dec  b
5bd8: 0d           dec  c
5bd9: 00           nop
5bda: 0d           dec  c
5bdb: 00           nop
5bdc: 0d           dec  c
5bdd: 00           nop
5bde: 0d           dec  c
5bdf: 00           nop
5be0: 0d           dec  c
5be1: 00           nop
5be2: 0d           dec  c
5be3: 00           nop
5be4: 0d           dec  c
5be5: 00           nop
5be6: 0d           dec  c
5be7: 00           nop
5be8: 0d           dec  c
5be9: 00           nop
5bea: 0d           dec  c
5beb: 00           nop
5bec: 96           sub  (hl)
5bed: 00           nop
5bee: 95           sub  l
5bef: 00           nop
5bf0: 94           sub  h
5bf1: 00           nop
5bf2: 93           sub  e
5bf3: 00           nop
5bf4: 13           inc  de
5bf5: 00           nop
5bf6: 12           ld   (de),a
5bf7: 00           nop
5bf8: 11 00 10     ld   de,$1000
5bfb: 00           nop
5bfc: 13           inc  de
5bfd: 00           nop
5bfe: 12           ld   (de),a
5bff: 00           nop
5c00: 11 00 10     ld   de,$1000
5c03: 00           nop
5c04: 3f           ccf
5c05: 00           nop
5c06: 3e 00        ld   a,$00
5c08: 3d           dec  a
5c09: 00           nop
5c0a: 0d           dec  c
5c0b: 00           nop
5c0c: 96           sub  (hl)
5c0d: 00           nop
5c0e: 95           sub  l
5c0f: 00           nop
5c10: 94           sub  h
5c11: 00           nop
5c12: 93           sub  e
5c13: 00           nop
5c14: 13           inc  de
5c15: 00           nop
5c16: 12           ld   (de),a
5c17: 00           nop
5c18: 11 00 10     ld   de,$1000
5c1b: 00           nop
5c1c: 13           inc  de
5c1d: 00           nop
5c1e: 12           ld   (de),a
5c1f: 00           nop
5c20: 11 00 10     ld   de,$1000
5c23: 00           nop
5c24: 3f           ccf
5c25: 00           nop
5c26: 3e 00        ld   a,$00
5c28: 3d           dec  a
5c29: 00           nop
5c2a: 0d           dec  c
5c2b: 00           nop
5c2c: 72           ld   (hl),d
5c2d: 00           nop
5c2e: 71           ld   (hl),c
5c2f: 00           nop
5c30: 70           ld   (hl),b
5c31: 00           nop
5c32: 6f           ld   l,a
5c33: 00           nop
5c34: 6e           ld   l,(hl)
5c35: 00           nop
5c36: 0e 00        ld   c,$00
5c38: 0e 00        ld   c,$00
5c3a: 0e 00        ld   c,$00
5c3c: 0e 00        ld   c,$00
5c3e: 0e 00        ld   c,$00
5c40: e1           pop  hl
5c41: 00           nop
5c42: e0           ret  po
5c43: 00           nop
5c44: e1           pop  hl
5c45: 00           nop
5c46: e0           ret  po
5c47: 00           nop
5c48: e1           pop  hl
5c49: 00           nop
5c4a: e0           ret  po
5c4b: 00           nop
5c4c: e1           pop  hl
5c4d: 00           nop
5c4e: e0           ret  po
5c4f: 00           nop
5c50: de 07        sbc  a,$07
5c52: de 0a        sbc  a,$0A
5c54: de 01        sbc  a,$01
5c56: de 04        sbc  a,$04
5c58: de 0d        sbc  a,$0D
5c5a: dc 00 db     call c,$DB00
5c5d: 00           nop
5c5e: da 00 dc     jp   c,$DC00
5c61: 01 dc 00     ld   bc,$00DC
5c64: db 00        in   a,($00)
5c66: da 00 d9     jp   c,$D900
5c69: 00           nop
5c6a: d8           ret  c
5c6b: 00           nop
5c6c: dc 08 db     call c,$DB08
5c6f: 08           ex   af,af'
5c70: da 08 d9     jp   c,$D908
5c73: 08           ex   af,af'
5c74: d8           ret  c
5c75: 08           ex   af,af'
5c76: 02           ld   (bc),a
5c77: 06 01        ld   b,$01
5c79: 06 00        ld   b,$00
5c7b: 06 47        ld   b,$47
5c7d: 06 46        ld   b,$46
5c7f: 06 45        ld   b,$45
5c81: 06 05        ld   b,$05
5c83: 06 e6        ld   b,$E6
5c85: 06 dd        ld   b,$DD
5c87: 08           ex   af,af'
5c88: dc 00 db     call c,$DB00
5c8b: 00           nop
5c8c: da 00 d9     jp   c,$D900
5c8f: 1c           inc  e
5c90: d8           ret  c
5c91: 1c           inc  e
5c92: 46           ld   b,(hl)
5c93: 14           inc  d
5c94: 45           ld   b,l
5c95: 14           inc  d
5c96: 05           dec  b
5c97: 14           inc  d
5c98: 04           inc  b
5c99: 14           inc  d
5c9a: 03           inc  bc
5c9b: 14           inc  d
5c9c: 02           ld   (bc),a
5c9d: 14           inc  d
5c9e: 01 14 e5     ld   bc,$E514
5ca1: 14           inc  d
5ca2: dd           db   $dd
5ca3: 1c           inc  e
5ca4: dc 00 db     call c,$DB00
5ca7: 00           nop
5ca8: da 00 d9     jp   c,$D900
5cab: 02           ld   (bc),a
5cac: d8           ret  c
5cad: 02           ld   (bc),a
5cae: 02           ld   (bc),a
5caf: 00           nop
5cb0: 01 00 00     ld   bc,$0000
5cb3: 00           nop
5cb4: 47           ld   b,a
5cb5: 00           nop
5cb6: 46           ld   b,(hl)
5cb7: 00           nop
5cb8: 45           ld   b,l
5cb9: 00           nop
5cba: 05           dec  b
5cbb: 00           nop
5cbc: e6 00        and  $00
5cbe: dd           db   $dd
5cbf: 02           ld   (bc),a
5cc0: 22 00 22     ld   ($2200),hl
5cc3: 00           nop
5cc4: 22 00 22     ld   ($2200),hl
5cc7: 00           nop
5cc8: 22 00 22     ld   ($2200),hl
5ccb: 00           nop
5ccc: 22 00 22     ld   ($2200),hl
5ccf: 00           nop
5cd0: 22 00 22     ld   ($2200),hl
5cd3: 00           nop
5cd4: 22 00 22     ld   ($2200),hl
5cd7: 00           nop
5cd8: 22 00 22     ld   ($2200),hl
5cdb: 00           nop
5cdc: 22 00 22     ld   ($2200),hl
5cdf: 00           nop
5ce0: 22 00 22     ld   ($2200),hl
5ce3: 00           nop
5ce4: 22 00 22     ld   ($2200),hl
5ce7: 00           nop
5ce8: 22 00 22     ld   ($2200),hl
5ceb: 00           nop
5cec: 22 00 22     ld   ($2200),hl
5cef: 00           nop
5cf0: 22 00 22     ld   ($2200),hl
5cf3: 00           nop
5cf4: 22 00 4d     ld   ($4D00),hl
5cf7: 00           nop
5cf8: 4c           ld   c,h
5cf9: 00           nop
5cfa: 4b           ld   c,e
5cfb: 00           nop
5cfc: 4a           ld   c,d
5cfd: 00           nop
5cfe: 4d           ld   c,l
5cff: 00           nop
5d00: 4c           ld   c,h
5d01: 00           nop
5d02: 4b           ld   c,e
5d03: 00           nop
5d04: 4a           ld   c,d
5d05: 00           nop
5d06: 49           ld   c,c
5d07: 00           nop
5d08: 48           ld   c,b
5d09: 00           nop
5d0a: 09           add  hl,bc
5d0b: 00           nop
5d0c: 08           ex   af,af'
5d0d: 00           nop
5d0e: d5           push de
5d0f: 00           nop
5d10: d4 00 07     call nc,$0700
5d13: 00           nop
5d14: 06 00        ld   b,$00
5d16: 21 00 20     ld   hl,$2000
5d19: 00           nop
5d1a: 1f           rra
5d1b: 00           nop
5d1c: 1e 00        ld   e,$00
5d1e: 03           inc  bc
5d1f: 00           nop
5d20: 02           ld   (bc),a
5d21: 18 01        jr   $5D24
5d23: 18 00        jr   $5D25
5d25: 18 05        jr   $5D2C
5d27: 0c           inc  c
5d28: 04           inc  b
5d29: 0c           inc  c
5d2a: 03           inc  bc
5d2b: 0c           inc  c
5d2c: 47           ld   b,a
5d2d: 00           nop
5d2e: 46           ld   b,(hl)
5d2f: 00           nop
5d30: 45           ld   b,l
5d31: 00           nop
5d32: 02           ld   (bc),a
5d33: 0c           inc  c
5d34: 01 0c 00     ld   bc,$000C
5d37: 0c           inc  c
5d38: 05           dec  b
5d39: 00           nop
5d3a: 04           inc  b
5d3b: 00           nop
5d3c: 03           inc  bc
5d3d: 00           nop
5d3e: 02           ld   (bc),a
5d3f: 00           nop
5d40: 01 00 00     ld   bc,$0000
5d43: 00           nop
5d44: 47           ld   b,a
5d45: 12           ld   (de),a
5d46: 46           ld   b,(hl)
5d47: 12           ld   (de),a
5d48: 45           ld   b,l
5d49: 12           ld   (de),a
5d4a: 05           dec  b
5d4b: 12           ld   (de),a
5d4c: 04           inc  b
5d4d: 12           ld   (de),a
5d4e: 03           inc  bc
5d4f: 12           ld   (de),a
5d50: 02           ld   (bc),a
5d51: 00           nop
5d52: 01 00 00     ld   bc,$0000
5d55: 00           nop
5d56: 47           ld   b,a
5d57: 12           ld   (de),a
5d58: 46           ld   b,(hl)
5d59: 12           ld   (de),a
5d5a: 45           ld   b,l
5d5b: 12           ld   (de),a
5d5c: 05           dec  b
5d5d: 00           nop
5d5e: 04           inc  b
5d5f: 00           nop
5d60: 03           inc  bc
5d61: 00           nop
5d62: 02           ld   (bc),a
5d63: 18 01        jr   $5D66
5d65: 18 00        jr   $5D67
5d67: 18 47        jr   $5DB0
5d69: 00           nop
5d6a: 46           ld   b,(hl)
5d6b: 00           nop
5d6c: ac           xor  h
5d6d: 5d           ld   e,l
5d6e: cd 5d 0e     call $0E5D
5d71: 5e           ld   e,(hl)
5d72: 67           ld   h,a
5d73: 5e           ld   e,(hl)
5d74: b0           or   b
5d75: 5e           ld   e,(hl)
5d76: ed 5e        im   2
5d78: 22 5f 7b     ld   ($7B5F),hl
5d7b: 5f           ld   e,a
5d7c: b0           or   b
5d7d: 5f           ld   e,a
5d7e: eb           ex   de,hl
5d7f: 5f           ld   e,a
5d80: 30 60        jr   nc,$5DE2
5d82: 9d           sbc  a,l
5d83: 60           ld   h,b
5d84: ca 60 33     jp   z,$3360
5d87: 61           ld   h,c
5d88: 9c           sbc  a,h
5d89: 61           ld   h,c
5d8a: 19           add  hl,de
5d8b: 62           ld   h,d
5d8c: 5a           ld   e,d
5d8d: 62           ld   h,d
5d8e: b1           or   c
5d8f: 62           ld   h,d
5d90: 02           ld   (bc),a
5d91: 63           ld   h,e
5d92: 57           ld   d,a
5d93: 63           ld   h,e
5d94: 98           sbc  a,b
5d95: 63           ld   h,e
5d96: c1           pop  bc
5d97: 63           ld   h,e
5d98: 1e 64        ld   e,$64
5d9a: 93           sub  e
5d9b: 64           ld   h,h
5d9c: d4 64 1b     call nc,$1B64
5d9f: 65           ld   h,l
5da0: 70           ld   (hl),b
5da1: 65           ld   h,l
5da2: 05           dec  b
5da3: 66           ld   h,(hl)
5da4: 8a           adc  a,d
5da5: 66           ld   h,(hl)
5da6: 17           rla
5da7: 67           ld   h,a
5da8: 78           ld   a,b
5da9: 67           ld   h,a
5daa: d1           pop  de
5dab: 67           ld   h,a
5dac: 10 3c        djnz $5DEA
5dae: 1c           inc  e
5daf: 15           dec  d
5db0: 16 70        ld   d,$70
5db2: 1c           inc  e
5db3: 15           dec  d
5db4: 26 38        ld   h,$38
5db6: 05           dec  b
5db7: 00           nop
5db8: 26 70        ld   h,$70
5dba: 05           dec  b
5dbb: 00           nop
5dbc: 2c           inc  l
5dbd: 0c           inc  c
5dbe: 05           dec  b
5dbf: 31 2f 38     ld   sp,$382F
5dc2: 1c           inc  e
5dc3: 15           dec  d
5dc4: 35           dec  (hl)
5dc5: 70           ld   (hl),b
5dc6: 05           dec  b
5dc7: a1           and  c
5dc8: 37           scf
5dc9: 70           ld   (hl),b
5dca: 1c           inc  e
5dcb: 15           dec  d
5dcc: ff           rst  $38
5dcd: 0a           ld   a,(bc)
5dce: 24           inc  h
5dcf: 1c           inc  e
5dd0: 0d           dec  c
5dd1: 0b           dec  bc
5dd2: 14           inc  d
5dd3: 1c           inc  e
5dd4: 80           add  a,b
5dd5: 0c           inc  c
5dd6: 50           ld   d,b
5dd7: 1c           inc  e
5dd8: 80           add  a,b
5dd9: 12           ld   (de),a
5dda: 04           inc  b
5ddb: 05           dec  b
5ddc: 2d           dec  l
5ddd: 14           inc  d
5dde: 70           ld   (hl),b
5ddf: 05           dec  b
5de0: 2e 14        ld   l,$14
5de2: 08           ex   af,af'
5de3: 05           dec  b
5de4: 31 16 48     ld   sp,$4816
5de7: 1c           inc  e
5de8: 10 1b        djnz $5E05
5dea: 38 1c        jr   c,$5E08
5dec: 0f           rrca
5ded: 2b           dec  hl
5dee: 0c           inc  c
5def: 1c           inc  e
5df0: 0b           dec  bc
5df1: 2b           dec  hl
5df2: 24           inc  h
5df3: 1c           inc  e
5df4: 0a           ld   a,(bc)
5df5: 2e 7b        ld   l,$7B
5df7: 1c           inc  e
5df8: 84           add  a,h
5df9: 2f           cpl
5dfa: 24           inc  h
5dfb: 05           dec  b
5dfc: 31 30 0c     ld   sp,$0C30
5dff: 1c           inc  e
5e00: 07           rlca
5e01: 34           inc  (hl)
5e02: 0c           inc  c
5e03: 05           dec  b
5e04: 31 35 24     ld   sp,$2435
5e07: 1c           inc  e
5e08: 06 37        ld   b,$37
5e0a: 3a 05 01     ld   a,($0105)
5e0d: ff           rst  $38
5e0e: 00           nop
5e0f: 3a 05 01     ld   a,($0105)
5e12: 02           ld   (bc),a
5e13: 64           ld   h,h
5e14: 1c           inc  e
5e15: 82           add  a,d
5e16: 0a           ld   a,(bc)
5e17: 14           inc  d
5e18: 1c           inc  e
5e19: 80           add  a,b
5e1a: 0d           dec  c
5e1b: 45           ld   b,l
5e1c: 05           dec  b
5e1d: 02           ld   (bc),a
5e1e: 0d           dec  c
5e1f: 3a 05 01     ld   a,($0105)
5e22: 0f           rrca
5e23: 0c           inc  c
5e24: 05           dec  b
5e25: 03           inc  bc
5e26: 19           add  hl,de
5e27: 24           inc  h
5e28: 1c           inc  e
5e29: 80           add  a,b
5e2a: 1a           ld   a,(de)
5e2b: 66           ld   h,(hl)
5e2c: 1c           inc  e
5e2d: 80           add  a,b
5e2e: 20 0d        jr   nz,$5E3D
5e30: 05           dec  b
5e31: 05           dec  b
5e32: 22 68 1c     ld   ($1C68),hl
5e35: 80           add  a,b
5e36: 24           inc  h
5e37: 0d           dec  c
5e38: 05           dec  b
5e39: a2           and  d
5e3a: 24           inc  h
5e3b: 3a 05 0d     ld   a,($0D05)
5e3e: 24           inc  h
5e3f: 7a           ld   a,d
5e40: 05           dec  b
5e41: 04           inc  b
5e42: 30 6e        jr   nc,$5EB2
5e44: 05           dec  b
5e45: 09           add  hl,bc
5e46: 31 22 05     ld   sp,$0522
5e49: 0a           ld   a,(bc)
5e4a: 31 38 1c     ld   sp,$1C38
5e4d: 0c           inc  c
5e4e: 31 0c 1c     ld   sp,$1C0C
5e51: 80           add  a,b
5e52: 33           inc  sp
5e53: 44           ld   b,h
5e54: 1c           inc  e
5e55: 80           add  a,b
5e56: 36 10        ld   (hl),$10
5e58: 1c           inc  e
5e59: 0a           ld   a,(bc)
5e5a: 37           scf
5e5b: 50           ld   d,b
5e5c: 1c           inc  e
5e5d: 80           add  a,b
5e5e: 3c           inc  a
5e5f: 22 05 0c     ld   ($0C05),hl
5e62: 3d           dec  a
5e63: 45           ld   b,l
5e64: 05           dec  b
5e65: 07           rlca
5e66: ff           rst  $38
5e67: 05           dec  b
5e68: 0c           inc  c
5e69: 05           dec  b
5e6a: 31 0a 0c     ld   sp,$0C0A
5e6d: 05           dec  b
5e6e: 31 17 1c     ld   sp,$1C17
5e71: 1c           inc  e
5e72: 08           ex   af,af'
5e73: 17           rla
5e74: 24           inc  h
5e75: 1c           inc  e
5e76: 08           ex   af,af'
5e77: 18 0c        jr   $5E85
5e79: 1c           inc  e
5e7a: 12           ld   (de),a
5e7b: 1d           dec  e
5e7c: 0c           inc  c
5e7d: 1c           inc  e
5e7e: 12           ld   (de),a
5e7f: 28 08        jr   z,$5E89
5e81: 05           dec  b
5e82: 31 28 1c     ld   sp,$1C28
5e85: 05           dec  b
5e86: 31 29 30     ld   sp,$3029
5e89: 1c           inc  e
5e8a: 85           add  a,l
5e8b: 2a 3c 05     ld   hl,($053C)
5e8e: 21 2a 4c     ld   hl,$4C2A
5e91: 05           dec  b
5e92: 20 2a        jr   nz,$5EBE
5e94: 5c           ld   e,h
5e95: 05           dec  b
5e96: 0f           rrca
5e97: 2a 6c 05     ld   hl,($056C)
5e9a: 0e 2e        ld   c,$2E
5e9c: 6c           ld   l,h
5e9d: 1c           inc  e
5e9e: 12           ld   (de),a
5e9f: 30 3c        jr   nc,$5EDD
5ea1: 05           dec  b
5ea2: 31 30 4c     ld   sp,$4C30
5ea5: 05           dec  b
5ea6: 31 30 08     ld   sp,$0830
5ea9: 1c           inc  e
5eaa: 0e 33        ld   c,$33
5eac: 6c           ld   l,h
5ead: 1c           inc  e
5eae: 12           ld   (de),a
5eaf: ff           rst  $38
5eb0: 0d           dec  c
5eb1: 5c           ld   e,h
5eb2: 05           dec  b
5eb3: 01 13 5c     ld   bc,$5C13
5eb6: 05           dec  b
5eb7: 01 14 70     ld   bc,$7014
5eba: 05           dec  b
5ebb: 31 19 5c     ld   sp,$5C19
5ebe: 05           dec  b
5ebf: 01 20 5c     ld   bc,$5C20
5ec2: 05           dec  b
5ec3: 01 20 0c     ld   bc,$0C20
5ec6: 0d           dec  c
5ec7: 00           nop
5ec8: 24           inc  h
5ec9: 60           ld   h,b
5eca: 1c           inc  e
5ecb: 83           add  a,e
5ecc: 26 1c        ld   h,$1C
5ece: 0d           dec  c
5ecf: 00           nop
5ed0: 28 34        jr   z,$5F06
5ed2: 0d           dec  c
5ed3: 00           nop
5ed4: 2c           inc  l
5ed5: 5c           ld   e,h
5ed6: 11 80 2c     ld   de,$2C80
5ed9: 6c           ld   l,h
5eda: 11 80 30     ld   de,$3080
5edd: 28 0d        jr   z,$5EEC
5edf: 00           nop
5ee0: 35           dec  (hl)
5ee1: 3c           inc  a
5ee2: 0d           dec  c
5ee3: 00           nop
5ee4: 36 0c        ld   (hl),$0C
5ee6: 0d           dec  c
5ee7: 00           nop
5ee8: 39           add  hl,sp
5ee9: 20 0d        jr   nz,$5EF8
5eeb: 00           nop
5eec: ff           rst  $38
5eed: 00           nop
5eee: 34           inc  (hl)
5eef: 0d           dec  c
5ef0: 00           nop
5ef1: 02           ld   (bc),a
5ef2: 14           inc  d
5ef3: 0d           dec  c
5ef4: 00           nop
5ef5: 02           ld   (bc),a
5ef6: 44           ld   b,h
5ef7: 0d           dec  c
5ef8: 00           nop
5ef9: 0d           dec  c
5efa: 40           ld   b,b
5efb: 1c           inc  e
5efc: 01 0d 58     ld   bc,$580D
5eff: 1c           inc  e
5f00: 01 0d 28     ld   bc,$280D
5f03: 1c           inc  e
5f04: 00           nop
5f05: 10 3c        djnz $5F43
5f07: 1c           inc  e
5f08: 04           inc  b
5f09: 10 54        djnz $5F5F
5f0b: 1c           inc  e
5f0c: 04           inc  b
5f0d: 12           ld   (de),a
5f0e: 58           ld   e,b
5f0f: 18 02        jr   $5F13
5f11: 1c           inc  e
5f12: 30 1c        jr   nc,$5F30
5f14: 05           dec  b
5f15: 1c           inc  e
5f16: 38 1c        jr   c,$5F34
5f18: 05           dec  b
5f19: 1d           dec  e
5f1a: 08           ex   af,af'
5f1b: 1c           inc  e
5f1c: 85           add  a,l
5f1d: 3e 08        ld   a,$08
5f1f: 05           dec  b
5f20: 00           nop
5f21: ff           rst  $38
5f22: 02           ld   (bc),a
5f23: 40           ld   b,b
5f24: 05           dec  b
5f25: 10 06        djnz $5F2D
5f27: 58           ld   e,b
5f28: 05           dec  b
5f29: 11 0a 68     ld   de,$680A
5f2c: 05           dec  b
5f2d: 12           ld   (de),a
5f2e: 0c           inc  c
5f2f: 14           inc  d
5f30: 05           dec  b
5f31: 13           inc  de
5f32: 0c           inc  c
5f33: 0c           inc  c
5f34: 1c           inc  e
5f35: 83           add  a,e
5f36: 0d           dec  c
5f37: 58           ld   e,b
5f38: 05           dec  b
5f39: 13           inc  de
5f3a: 0e 28        ld   c,$28
5f3c: 05           dec  b
5f3d: 13           inc  de
5f3e: 10 7b        djnz $5FBB
5f40: 1c           inc  e
5f41: 84           add  a,h
5f42: 12           ld   (de),a
5f43: 58           ld   e,b
5f44: 05           dec  b
5f45: 00           nop
5f46: 12           ld   (de),a
5f47: 30 1c        jr   nc,$5F65
5f49: 07           rlca
5f4a: 15           dec  d
5f4b: 30 1c        jr   nc,$5F69
5f4d: 11 17 44     ld   de,$4417
5f50: 05           dec  b
5f51: 19           add  hl,de
5f52: 26 3c        ld   h,$3C
5f54: 05           dec  b
5f55: 14           inc  d
5f56: 26 50        ld   h,$50
5f58: 05           dec  b
5f59: 14           inc  d
5f5a: 29           add  hl,hl
5f5b: 28 05        jr   z,$5F62
5f5d: 31 2a 3c     ld   sp,$3C2A
5f60: 05           dec  b
5f61: 15           dec  d
5f62: 34           inc  (hl)
5f63: fe 05        cp   $05
5f65: 16 38        ld   d,$38
5f67: fe 05        cp   $05
5f69: 17           rla
5f6a: 3c           inc  a
5f6b: fe 05        cp   $05
5f6d: 18 3e        jr   $5FAD
5f6f: 34           inc  (hl)
5f70: 05           dec  b
5f71: 31 3e 44     ld   sp,$443E
5f74: 05           dec  b
5f75: 31 3e 50     ld   sp,$503E
5f78: 05           dec  b
5f79: 14           inc  d
5f7a: ff           rst  $38
5f7b: 00           nop
5f7c: fe 05        cp   $05
5f7e: 1f           rra
5f7f: 02           ld   (bc),a
5f80: 64           ld   h,h
5f81: 05           dec  b
5f82: 31 03 40     ld   sp,$4003
5f85: 05           dec  b
5f86: 31 07 54     ld   sp,$5407
5f89: 05           dec  b
5f8a: 23           inc  hl
5f8b: 08           ex   af,af'
5f8c: 24           inc  h
5f8d: 11 80 0a     ld   de,$0A80
5f90: 58           ld   e,b
5f91: 05           dec  b
5f92: 30 15        jr   nc,$5FA9
5f94: 08           ex   af,af'
5f95: 05           dec  b
5f96: 14           inc  d
5f97: 19           add  hl,de
5f98: 48           ld   c,b
5f99: 1c           inc  e
5f9a: 85           add  a,l
5f9b: 24           inc  h
5f9c: 7a           ld   a,d
5f9d: 05           dec  b
5f9e: 44           ld   b,h
5f9f: 28 7a        jr   z,$601B
5fa1: 05           dec  b
5fa2: 45           ld   b,l
5fa3: 2c           inc  l
5fa4: 7a           ld   a,d
5fa5: 05           dec  b
5fa6: 46           ld   b,(hl)
5fa7: 2c           inc  l
5fa8: fe 05        cp   $05
5faa: 48           ld   c,b
5fab: 30 7a        jr   nc,$6027
5fad: 05           dec  b
5fae: 47           ld   b,a
5faf: ff           rst  $38
5fb0: 00           nop
5fb1: ff           rst  $38
5fb2: 14           inc  d
5fb3: 44           ld   b,h
5fb4: 11 00 20     ld   de,$2000
5fb7: 68           ld   l,b
5fb8: 0d           dec  c
5fb9: 01 21 30     ld   bc,$3021
5fbc: 11 00 21     ld   de,$2100
5fbf: 48           ld   c,b
5fc0: 11 00 26     ld   de,$2600
5fc3: 5c           ld   e,h
5fc4: 0d           dec  c
5fc5: 01 28 70     ld   bc,$7028
5fc8: 0d           dec  c
5fc9: 01 2e 64     ld   bc,$642E
5fcc: 0d           dec  c
5fcd: 01 2e 2e     ld   bc,$2E2E
5fd0: 05           dec  b
5fd1: 1a           ld   a,(de)
5fd2: 33           inc  sp
5fd3: 49           ld   c,c
5fd4: 05           dec  b
5fd5: 1a           ld   a,(de)
5fd6: 36 30        ld   (hl),$30
5fd8: 11 00 36     ld   de,$3600
5fdb: 48           ld   c,b
5fdc: 11 00 3b     ld   de,$3B00
5fdf: 08           ex   af,af'
5fe0: 05           dec  b
5fe1: 1b           dec  de
5fe2: 3b           dec  sp
5fe3: 1c           inc  e
5fe4: 05           dec  b
5fe5: 1d           dec  e
5fe6: 3b           dec  sp
5fe7: 30 05        jr   nc,$5FEE
5fe9: 1c           inc  e
5fea: ff           rst  $38
5feb: 0a           ld   a,(bc)
5fec: 0c           inc  c
5fed: 05           dec  b
5fee: 31 0a 20     ld   sp,$200A
5ff1: 05           dec  b
5ff2: 31 0a 34     ld   sp,$340A
5ff5: 05           dec  b
5ff6: 31 0b 44     ld   sp,$440B
5ff9: 1c           inc  e
5ffa: 85           add  a,l
5ffb: 0b           dec  bc
5ffc: fe 05        cp   $05
5ffe: 1e 23        ld   e,$23
6000: 08           ex   af,af'
6001: 11 80 23     ld   de,$2380
6004: 18 11        jr   $6017
6006: 80           add  a,b
6007: 2f           cpl
6008: 74           ld   (hl),h
6009: 1c           inc  e
600a: 13           inc  de
600b: 2f           cpl
600c: 64           ld   h,h
600d: 1c           inc  e
600e: 14           inc  d
600f: 2f           cpl
6010: 54           ld   d,h
6011: 1c           inc  e
6012: 14           inc  d
6013: 2f           cpl
6014: 44           ld   b,h
6015: 1c           inc  e
6016: 14           inc  d
6017: 2f           cpl
6018: 34           inc  (hl)
6019: 1c           inc  e
601a: 13           inc  de
601b: 2f           cpl
601c: 24           inc  h
601d: 1c           inc  e
601e: 13           inc  de
601f: 34           inc  (hl)
6020: 6c           ld   l,h
6021: 18 04        jr   $6027
6023: 36 30        ld   (hl),$30
6025: 1c           inc  e
6026: 83           add  a,e
6027: 38 68        jr   c,$6091
6029: 18 04        jr   $602F
602b: 3d           dec  a
602c: 7b           ld   a,e
602d: 1c           inc  e
602e: 84           add  a,h
602f: ff           rst  $38
6030: 0b           dec  bc
6031: 34           inc  (hl)
6032: 11 80 0c     ld   de,$0C80
6035: 50           ld   d,b
6036: 11 80 0d     ld   de,$0D80
6039: 24           inc  h
603a: 11 80 0e     ld   de,$0E80
603d: 68           ld   l,b
603e: 11 80 11     ld   de,$1180
6041: 14           inc  d
6042: 05           dec  b
6043: 14           inc  d
6044: 12           ld   (de),a
6045: 60           ld   h,b
6046: 05           dec  b
6047: 31 12 4c     ld   sp,$4C12
604a: 05           dec  b
604b: 31 16 0c     ld   sp,$0C16
604e: 05           dec  b
604f: 14           inc  d
6050: 16 70        ld   d,$70
6052: 1c           inc  e
6053: 11 17 58     ld   de,$5817
6056: 1c           inc  e
6057: 06 19        ld   b,$19
6059: 5c           ld   e,h
605a: 1c           inc  e
605b: 06 1b        ld   b,$1B
605d: 70           ld   (hl),b
605e: 1c           inc  e
605f: 11 1c 5c     ld   de,$5C1C
6062: 1c           inc  e
6063: 11 1d 08     ld   de,$081D
6066: 1c           inc  e
6067: 83           add  a,e
6068: 25           dec  h
6069: 5c           ld   e,h
606a: 11 80 2c     ld   de,$2C80
606d: 3c           inc  a
606e: 15           dec  d
606f: 00           nop
6070: 2f           cpl
6071: 18 11        jr   $6084
6073: 80           add  a,b
6074: 32 08 11     ld   ($1108),a
6077: 80           add  a,b
6078: 36 5c        ld   (hl),$5C
607a: 11 80 38     ld   de,$3880
607d: 08           ex   af,af'
607e: 1c           inc  e
607f: 85           add  a,l
6080: 38 14        jr   c,$6096
6082: 1c           inc  e
6083: 85           add  a,l
6084: 38 20        jr   c,$60A6
6086: 1c           inc  e
6087: 85           add  a,l
6088: 39           add  hl,sp
6089: 6c           ld   l,h
608a: 11 80 3c     ld   de,$3C80
608d: 08           ex   af,af'
608e: 05           dec  b
608f: 49           ld   c,c
6090: 3c           inc  a
6091: 28 05        jr   z,$6098
6093: 4a           ld   c,d
6094: 3c           inc  a
6095: 54           ld   d,h
6096: 05           dec  b
6097: 4b           ld   c,e
6098: 3c           inc  a
6099: 70           ld   (hl),b
609a: 05           dec  b
609b: 4c           ld   c,h
609c: ff           rst  $38
609d: 03           inc  bc
609e: 54           ld   d,h
609f: 05           dec  b
60a0: 00           nop
60a1: 08           ex   af,af'
60a2: 7a           ld   a,d
60a3: 05           dec  b
60a4: 4d           ld   c,l
60a5: 0c           inc  c
60a6: 7a           ld   a,d
60a7: 05           dec  b
60a8: 4e           ld   c,(hl)
60a9: 10 7a        djnz $6125
60ab: 05           dec  b
60ac: 4f           ld   c,a
60ad: 10 6c        djnz $611B
60af: 05           dec  b
60b0: 01 12 58     ld   bc,$5812
60b3: 05           dec  b
60b4: 53           ld   d,e
60b5: 13           inc  de
60b6: 08           ex   af,af'
60b7: 1c           inc  e
60b8: 83           add  a,e
60b9: 2c           inc  l
60ba: 5c           ld   e,h
60bb: 11 80 38     ld   de,$3880
60be: 14           inc  d
60bf: 11 80 3c     ld   de,$3C80
60c2: 30 0d        jr   nc,$60D1
60c4: 00           nop
60c5: 3d           dec  a
60c6: 4c           ld   c,h
60c7: 0d           dec  c
60c8: 00           nop
60c9: ff           rst  $38
60ca: 02           ld   (bc),a
60cb: 2c           inc  l
60cc: 0d           dec  c
60cd: 00           nop
60ce: 03           inc  bc
60cf: 50           ld   d,b
60d0: 0d           dec  c
60d1: 00           nop
60d2: 04           inc  b
60d3: 3c           inc  a
60d4: 0d           dec  c
60d5: 00           nop
60d6: 08           ex   af,af'
60d7: 2c           inc  l
60d8: 0d           dec  c
60d9: 00           nop
60da: 0a           ld   a,(bc)
60db: 48           ld   c,b
60dc: 0d           dec  c
60dd: 00           nop
60de: 0c           inc  c
60df: 34           inc  (hl)
60e0: 0d           dec  c
60e1: 00           nop
60e2: 0e 68        ld   c,$68
60e4: 0d           dec  c
60e5: 00           nop
60e6: 14           inc  d
60e7: 70           ld   (hl),b
60e8: 0d           dec  c
60e9: 00           nop
60ea: 15           dec  d
60eb: 40           ld   b,b
60ec: 11 00 19     ld   de,$1900
60ef: 44           ld   b,h
60f0: 05           dec  b
60f1: 31 1c 70     ld   sp,$701C
60f4: 0d           dec  c
60f5: 00           nop
60f6: 1e 40        ld   e,$40
60f8: 11 00 22     ld   de,$2200
60fb: 08           ex   af,af'
60fc: 05           dec  b
60fd: 31 22 1c     ld   sp,$1C22
6100: 05           dec  b
6101: 31 22 30     ld   sp,$3022
6104: 05           dec  b
6105: 31 22 44     ld   sp,$4422
6108: 1c           inc  e
6109: 85           add  a,l
610a: 24           inc  h
610b: 70           ld   (hl),b
610c: 0d           dec  c
610d: 00           nop
610e: 27           daa
610f: 40           ld   b,b
6110: 11 00 2b     ld   de,$2B00
6113: 08           ex   af,af'
6114: 05           dec  b
6115: 32 2b 1c     ld   ($1C2B),a
6118: 05           dec  b
6119: 32 2c 70     ld   ($702C),a
611c: 0d           dec  c
611d: 00           nop
611e: 2d           dec  l
611f: fe 05        cp   $05
6121: 33           inc  sp
6122: 31 fe 05     ld   sp,$05FE
6125: 34           inc  (hl)
6126: 34           inc  (hl)
6127: 70           ld   (hl),b
6128: 0d           dec  c
6129: 00           nop
612a: 39           add  hl,sp
612b: 40           ld   b,b
612c: 11 00 3d     ld   de,$3D00
612f: 08           ex   af,af'
6130: 05           dec  b
6131: 32 ff 05     ld   ($05FF),a
6134: 04           inc  b
6135: 1c           inc  e
6136: 0e 07        ld   c,$07
6138: 78           ld   a,b
6139: 05           dec  b
613a: 36 0b        ld   (hl),$0B
613c: 68           ld   l,b
613d: 05           dec  b
613e: 36 0c        ld   (hl),$0C
6140: fe 05        cp   $05
6142: 34           inc  (hl)
6143: 0e 00        ld   c,$00
6145: 05           dec  b
6146: 35           dec  (hl)
6147: 0f           rrca
6148: 78           ld   a,b
6149: 05           dec  b
614a: 36 10        ld   (hl),$10
614c: 3c           inc  a
614d: 1c           inc  e
614e: 85           add  a,l
614f: 12           ld   (de),a
6150: 10 05        djnz $6157
6152: 35           dec  (hl)
6153: 13           inc  de
6154: 68           ld   l,b
6155: 05           dec  b
6156: 36 16        ld   (hl),$16
6158: 00           nop
6159: 05           dec  b
615a: 35           dec  (hl)
615b: 23           inc  hl
615c: 5c           ld   e,h
615d: 1c           inc  e
615e: 83           add  a,e
615f: 28 74        jr   z,$61D5
6161: 18 05        jr   $6168
6163: 2c           inc  l
6164: 64           ld   h,h
6165: 18 05        jr   $616C
6167: 2f           cpl
6168: 7a           ld   a,d
6169: 05           dec  b
616a: 37           scf
616b: 2f           cpl
616c: fe 05        cp   $05
616e: 34           inc  (hl)
616f: 30 fe        jr   nc,$616F
6171: 05           dec  b
6172: 33           inc  sp
6173: 30 54        jr   nc,$61C9
6175: 18 05        jr   $617C
6177: 36 7b        ld   (hl),$7B
6179: 1c           inc  e
617a: 84           add  a,h
617b: 38 08        jr   c,$6185
617d: 11 80 38     ld   de,$3880
6180: 34           inc  (hl)
6181: 18 05        jr   $6188
6183: 39           add  hl,sp
6184: 18 11        jr   $6197
6186: 80           add  a,b
6187: 3a 60 11     ld   a,($1160)
618a: 80           add  a,b
618b: 3b           dec  sp
618c: 30 05        jr   nc,$6193
618e: 00           nop
618f: 3b           dec  sp
6190: 48           ld   c,b
6191: 05           dec  b
6192: 00           nop
6193: 3b           dec  sp
6194: 70           ld   (hl),b
6195: 11 80 3c     ld   de,$3C80
6198: 24           inc  h
6199: 18 05        jr   $61A0
619b: ff           rst  $38
619c: 00           nop
619d: 24           inc  h
619e: 05           dec  b
619f: 00           nop
61a0: 00           nop
61a1: 54           ld   d,h
61a2: 05           dec  b
61a3: 00           nop
61a4: 01 3c 05     ld   bc,$053C
61a7: 00           nop
61a8: 05           dec  b
61a9: 2c           inc  l
61aa: 05           dec  b
61ab: 00           nop
61ac: 05           dec  b
61ad: 4c           ld   c,h
61ae: 05           dec  b
61af: 00           nop
61b0: 09           add  hl,bc
61b1: fe 05        cp   $05
61b3: 3c           inc  a
61b4: 09           add  hl,bc
61b5: 7a           ld   a,d
61b6: 05           dec  b
61b7: 3d           dec  a
61b8: 0a           ld   a,(bc)
61b9: 30 05        jr   nc,$61C0
61bb: 00           nop
61bc: 0a           ld   a,(bc)
61bd: 48           ld   c,b
61be: 05           dec  b
61bf: 00           nop
61c0: 0d           dec  c
61c1: 3c           inc  a
61c2: 1c           inc  e
61c3: 83           add  a,e
61c4: 0e fe        ld   c,$FE
61c6: 05           dec  b
61c7: 3c           inc  a
61c8: 0e 7a        ld   c,$7A
61ca: 05           dec  b
61cb: 3d           dec  a
61cc: 1a           ld   a,(de)
61cd: 00           nop
61ce: 05           dec  b
61cf: 35           dec  (hl)
61d0: 1a           ld   a,(de)
61d1: 78           ld   a,b
61d2: 05           dec  b
61d3: 36 1b        ld   (hl),$1B
61d5: 18 05        jr   $61DC
61d7: 00           nop
61d8: 1c           inc  e
61d9: 60           ld   h,b
61da: 11 80 1c     ld   de,$1C80
61dd: fe 05        cp   $05
61df: 3c           inc  a
61e0: 1c           inc  e
61e1: 7a           ld   a,d
61e2: 05           dec  b
61e3: 3d           dec  a
61e4: 1e 2c        ld   e,$2C
61e6: 11 80 1f     ld   de,$1F80
61e9: 4c           ld   c,h
61ea: 11 80 21     ld   de,$2180
61ed: fe 05        cp   $05
61ef: 39           add  hl,sp
61f0: 21 7a 05     ld   hl,$057A
61f3: 3b           dec  sp
61f4: 21 fe 05     ld   hl,$05FE
61f7: 38 21        jr   c,$621A
61f9: 7a           ld   a,d
61fa: 05           dec  b
61fb: 3a 27 28     ld   a,($2827)
61fe: 05           dec  b
61ff: 31 27 14     ld   sp,$1427
6202: 05           dec  b
6203: 31 2f 3c     ld   sp,$3C2F
6206: 05           dec  b
6207: 01 2f fe     ld   bc,$FE2F
620a: 05           dec  b
620b: 24           inc  h
620c: 34           inc  (hl)
620d: 7a           ld   a,d
620e: 05           dec  b
620f: 25           dec  h
6210: 39           add  hl,sp
6211: fe 05        cp   $05
6213: 26 3e        ld   h,$3E
6215: 7a           ld   a,d
6216: 05           dec  b
6217: 28 ff        jr   z,$6218
6219: 03           inc  bc
621a: fe 05        cp   $05
621c: 2a 06 14     ld   hl,($1406)
621f: 11 80 08     ld   de,$0880
6222: 7a           ld   a,d
6223: 05           dec  b
6224: 2b           dec  hl
6225: 0c           inc  c
6226: 5c           ld   e,h
6227: 11 80 18     ld   de,$1880
622a: 44           ld   b,h
622b: 11 80 18     ld   de,$1880
622e: 08           ex   af,af'
622f: 0d           dec  c
6230: 00           nop
6231: 19           add  hl,de
6232: 2c           inc  l
6233: 0d           dec  c
6234: 00           nop
6235: 1c           inc  e
6236: 34           inc  (hl)
6237: 0d           dec  c
6238: 00           nop
6239: 1e 28        ld   e,$28
623b: 0d           dec  c
623c: 00           nop
623d: 20 0c        jr   nz,$624B
623f: 0d           dec  c
6240: 00           nop
6241: 22 34 0d     ld   ($0D34),hl
6244: 00           nop
6245: 24           inc  h
6246: 1c           inc  e
6247: 0d           dec  c
6248: 00           nop
6249: 26 10        ld   h,$10
624b: 0d           dec  c
624c: 00           nop
624d: 29           add  hl,hl
624e: 08           ex   af,af'
624f: 0d           dec  c
6250: 00           nop
6251: 2b           dec  hl
6252: 18 0d        jr   $6261
6254: 00           nop
6255: 2e 0c        ld   l,$0C
6257: 0d           dec  c
6258: 00           nop
6259: ff           rst  $38
625a: 01 ff 08     ld   bc,$08FF
625d: 14           inc  d
625e: 11 80 0f     ld   de,$0F80
6261: 6c           ld   l,h
6262: 11 80 10     ld   de,$1080
6265: 3c           inc  a
6266: 18 06        jr   $626E
6268: 17           rla
6269: 14           inc  d
626a: 11 80 17     ld   de,$1780
626d: 54           ld   d,h
626e: 1c           inc  e
626f: 03           inc  bc
6270: 20 70        jr   nz,$62E2
6272: 1c           inc  e
6273: 00           nop
6274: 25           dec  h
6275: 70           ld   (hl),b
6276: 1c           inc  e
6277: 00           nop
6278: 2d           dec  l
6279: 14           inc  d
627a: 1c           inc  e
627b: 01 2d 24     ld   bc,$242D
627e: 1c           inc  e
627f: 01 2d 34     ld   bc,$342D
6282: 1c           inc  e
6283: 01 2d 44     ld   bc,$442D
6286: 1c           inc  e
6287: 01 2e 58     ld   bc,$582E
628a: 1c           inc  e
628b: 83           add  a,e
628c: 34           inc  (hl)
628d: 74           ld   (hl),h
628e: 05           dec  b
628f: 2c           inc  l
6290: 38 04        jr   c,$6296
6292: 05           dec  b
6293: 2d           dec  l
6294: 38 34        jr   c,$62CA
6296: 18 01        jr   $6299
6298: 38 74        jr   c,$630E
629a: 05           dec  b
629b: 2e 3a        ld   l,$3A
629d: 7a           ld   a,d
629e: 05           dec  b
629f: 2f           cpl
62a0: 3c           inc  a
62a1: 04           inc  b
62a2: 05           dec  b
62a3: 2d           dec  l
62a4: 3c           inc  a
62a5: 74           ld   (hl),h
62a6: 05           dec  b
62a7: 2e 3c        ld   l,$3C
62a9: 34           inc  (hl)
62aa: 18 01        jr   $62AD
62ac: 3f           ccf
62ad: 7a           ld   a,d
62ae: 05           dec  b
62af: 3e ff        ld   a,$FF
62b1: 00           nop
62b2: 34           inc  (hl)
62b3: 18 01        jr   $62B6
62b5: 04           inc  b
62b6: 7a           ld   a,d
62b7: 05           dec  b
62b8: 3f           ccf
62b9: 18 70        jr   $632B
62bb: 05           dec  b
62bc: 2c           inc  l
62bd: 1c           inc  e
62be: 08           ex   af,af'
62bf: 05           dec  b
62c0: 40           ld   b,b
62c1: 20 7a        jr   nz,$633D
62c3: 05           dec  b
62c4: 41           ld   b,c
62c5: 23           inc  hl
62c6: 04           inc  b
62c7: 05           dec  b
62c8: 2d           dec  l
62c9: 23           inc  hl
62ca: 74           ld   (hl),h
62cb: 05           dec  b
62cc: 2e 28        ld   l,$28
62ce: 10 1c        djnz $62EC
62d0: 07           rlca
62d1: 2d           dec  l
62d2: 2c           inc  l
62d3: 05           dec  b
62d4: 00           nop
62d5: 2d           dec  l
62d6: 3c           inc  a
62d7: 05           dec  b
62d8: 00           nop
62d9: 2d           dec  l
62da: 4c           ld   c,h
62db: 05           dec  b
62dc: 00           nop
62dd: 32 54 1c     ld   ($1C54),a
62e0: 83           add  a,e
62e1: 32 48 1c     ld   ($1C48),a
62e4: 85           add  a,l
62e5: 35           dec  (hl)
62e6: 04           inc  b
62e7: 05           dec  b
62e8: 2d           dec  l
62e9: 35           dec  (hl)
62ea: 74           ld   (hl),h
62eb: 05           dec  b
62ec: 2e 38        ld   l,$38
62ee: fe 05        cp   $05
62f0: 42           ld   b,d
62f1: 38 7a        jr   c,$636D
62f3: 05           dec  b
62f4: 43           ld   b,e
62f5: 3b           dec  sp
62f6: 30 05        jr   nc,$62FD
62f8: 31 3b 44     ld   sp,$443B
62fb: 05           dec  b
62fc: 31 3c 58     ld   sp,$583C
62ff: 1c           inc  e
6300: 06 ff        ld   b,$FF
6302: 02           ld   (bc),a
6303: fe 05        cp   $05
6305: 42           ld   b,d
6306: 02           ld   (bc),a
6307: 7a           ld   a,d
6308: 05           dec  b
6309: 43           ld   b,e
630a: 06 70        ld   b,$70
630c: 05           dec  b
630d: 31 09 08     ld   sp,$0809
6310: 05           dec  b
6311: 31 0e 20     ld   sp,$200E
6314: 05           dec  b
6315: 00           nop
6316: 10 10        djnz $6328
6318: 1c           inc  e
6319: 83           add  a,e
631a: 11 48 05     ld   de,$0548
631d: 31 12 fe     ld   sp,$FE12
6320: 05           dec  b
6321: 54           ld   d,h
6322: 14           inc  d
6323: 7b           ld   a,e
6324: 1c           inc  e
6325: 84           add  a,h
6326: 16 fe        ld   d,$FE
6328: 05           dec  b
6329: 55           ld   d,l
632a: 18 7a        jr   $63A6
632c: 05           dec  b
632d: 56           ld   d,(hl)
632e: 1a           ld   a,(de)
632f: 08           ex   af,af'
6330: 05           dec  b
6331: 31 1b 70     ld   sp,$701B
6334: 05           dec  b
6335: 31 1c 48     ld   sp,$481C
6338: 05           dec  b
6339: 31 1f fe     ld   sp,$FE1F
633c: 05           dec  b
633d: 54           ld   d,h
633e: 1f           rra
633f: 7a           ld   a,d
6340: 05           dec  b
6341: 56           ld   d,(hl)
6342: 20 38        jr   nz,$637C
6344: 05           dec  b
6345: 31 2d 7a     ld   sp,$7A2D
6348: 05           dec  b
6349: 56           ld   d,(hl)
634a: 31 fe 05     ld   sp,$05FE
634d: 55           ld   d,l
634e: 3f           ccf
634f: 20 05        jr   nz,$6356
6351: 57           ld   d,a
6352: 3f           ccf
6353: 64           ld   h,h
6354: 05           dec  b
6355: 58           ld   e,b
6356: ff           rst  $38
6357: 07           rlca
6358: 34           inc  (hl)
6359: 11 80 08     ld   de,$0880
635c: 14           inc  d
635d: 05           dec  b
635e: 00           nop
635f: 0c           inc  c
6360: fe 05        cp   $05
6362: 59           ld   e,c
6363: 0c           inc  c
6364: 7a           ld   a,d
6365: 05           dec  b
6366: 5a           ld   e,d
6367: 10 fe        djnz $6367
6369: 05           dec  b
636a: 5b           ld   e,e
636b: 10 7a        djnz $63E7
636d: 05           dec  b
636e: 5c           ld   e,h
636f: 14           inc  d
6370: fe 05        cp   $05
6372: 5d           ld   e,l
6373: 14           inc  d
6374: 7a           ld   a,d
6375: 05           dec  b
6376: 5e           ld   e,(hl)
6377: 1a           ld   a,(de)
6378: 4c           ld   c,h
6379: 1c           inc  e
637a: 85           add  a,l
637b: 1e 58        ld   e,$58
637d: 11 80 23     ld   de,$2380
6380: 34           inc  (hl)
6381: 05           dec  b
6382: 01 23 68     ld   bc,$6823
6385: 11 80 26     ld   de,$2680
6388: 0c           inc  c
6389: 11 80 27     ld   de,$2780
638c: fe 05        cp   $05
638e: 55           ld   d,l
638f: 2c           inc  l
6390: 24           inc  h
6391: 15           dec  d
6392: 01 30 54     ld   bc,$5430
6395: 15           dec  d
6396: 02           ld   (bc),a
6397: ff           rst  $38
6398: 07           rlca
6399: 38 1c        jr   c,$63B7
639b: 83           add  a,e
639c: 0e 6c        ld   c,$6C
639e: 11 80 19     ld   de,$1980
63a1: 7b           ld   a,e
63a2: 1c           inc  e
63a3: 84           add  a,h
63a4: 20 3c        jr   nz,$63E2
63a6: 05           dec  b
63a7: 6d           ld   l,l
63a8: 20 fe        jr   nz,$63A8
63aa: 05           dec  b
63ab: 70           ld   (hl),b
63ac: 24           inc  h
63ad: 3c           inc  a
63ae: 05           dec  b
63af: 6e           ld   l,(hl)
63b0: 25           dec  h
63b1: 50           ld   d,b
63b2: 05           dec  b
63b3: 31 26 08     ld   sp,$0826
63b6: 11 80 2b     ld   de,$2B80
63b9: 50           ld   d,b
63ba: 11 80 3d     ld   de,$3D80
63bd: 50           ld   d,b
63be: 11 80 ff     ld   de,$FF80
63c1: 00           nop
63c2: 3c           inc  a
63c3: 05           dec  b
63c4: 5f           ld   e,a
63c5: 01 60 05     ld   bc,$0560
63c8: 01 02 70     ld   bc,$7002
63cb: 05           dec  b
63cc: 01 03 60     ld   bc,$6003
63cf: 05           dec  b
63d0: 01 04 08     ld   bc,$0804
63d3: 11 80 04     ld   de,$0480
63d6: 70           ld   (hl),b
63d7: 05           dec  b
63d8: 01 05 70     ld   bc,$7005
63db: 11 80 06     ld   de,$0680
63de: 30 05        jr   nc,$63E5
63e0: 31 06 40     ld   sp,$4006
63e3: 05           dec  b
63e4: 31 06 50     ld   sp,$5006
63e7: 05           dec  b
63e8: 31 28 08     ld   sp,$0828
63eb: 11 80 28     ld   de,$2880
63ee: 30 05        jr   nc,$63F5
63f0: 60           ld   h,b
63f1: 28 44        jr   z,$6437
63f3: 05           dec  b
63f4: 60           ld   h,b
63f5: 28 1c        jr   z,$6413
63f7: 1c           inc  e
63f8: 85           add  a,l
63f9: 2c           inc  l
63fa: 44           ld   b,h
63fb: 05           dec  b
63fc: 60           ld   h,b
63fd: 30 5c        jr   nc,$645B
63ff: 05           dec  b
6400: 61           ld   h,c
6401: 34           inc  (hl)
6402: 4c           ld   c,h
6403: 05           dec  b
6404: 61           ld   h,c
6405: 34           inc  (hl)
6406: 08           ex   af,af'
6407: 05           dec  b
6408: 62           ld   h,d
6409: 38 3c        jr   c,$6447
640b: 05           dec  b
640c: 61           ld   h,c
640d: 38 08        jr   c,$6417
640f: 05           dec  b
6410: 63           ld   h,e
6411: 3c           inc  a
6412: 08           ex   af,af'
6413: 05           dec  b
6414: 64           ld   h,h
6415: 3e 70        ld   a,$70
6417: 05           dec  b
6418: 31 3f 34     ld   sp,$343F
641b: 05           dec  b
641c: 00           nop
641d: ff           rst  $38
641e: 00           nop
641f: 08           ex   af,af'
6420: 05           dec  b
6421: 65           ld   h,l
6422: 01 20 05     ld   bc,$0520
6425: 00           nop
6426: 01 0c 1c     ld   bc,$1C0C
6429: 07           rlca
642a: 04           inc  b
642b: 0c           inc  c
642c: 1c           inc  e
642d: 12           ld   (de),a
642e: 06 20        ld   b,$20
6430: 1c           inc  e
6431: 06 07        ld   b,$07
6433: 70           ld   (hl),b
6434: 05           dec  b
6435: 31 08 48     ld   sp,$4808
6438: 05           dec  b
6439: 31 08 5c     ld   sp,$5C08
643c: 05           dec  b
643d: 31 09 0c     ld   sp,$0C09
6440: 1c           inc  e
6441: 12           ld   (de),a
6442: 09           add  hl,bc
6443: 20 1c        jr   nz,$6461
6445: 12           ld   (de),a
6446: 09           add  hl,bc
6447: 34           inc  (hl)
6448: 1c           inc  e
6449: 83           add  a,e
644a: 0d           dec  c
644b: 30 1c        jr   nc,$6469
644d: 16 19        ld   d,$19
644f: 6c           ld   l,h
6450: 11 80 1a     ld   de,$1A80
6453: 0c           inc  c
6454: 11 80 25     ld   de,$2580
6457: 30 11        jr   nc,$646A
6459: 80           add  a,b
645a: 25           dec  h
645b: 40           ld   b,b
645c: 11 80 26     ld   de,$2680
645f: 58           ld   e,b
6460: 18 07        jr   $6469
6462: 28 7b        jr   z,$64DF
6464: 1c           inc  e
6465: 84           add  a,h
6466: 2a 58 1c     ld   hl,($1C58)
6469: 00           nop
646a: 2a 6c 1c     ld   hl,($1C6C)
646d: 00           nop
646e: 2e 58        ld   l,$58
6470: 1c           inc  e
6471: 00           nop
6472: 2e 6c        ld   l,$6C
6474: 1c           inc  e
6475: 00           nop
6476: 2e 7a        ld   l,$7A
6478: 05           dec  b
6479: 71           ld   (hl),c
647a: 2e fe        ld   l,$FE
647c: 05           dec  b
647d: 72           ld   (hl),d
647e: 30 7a        jr   nc,$64FA
6480: 05           dec  b
6481: 73           ld   (hl),e
6482: 32 7a 05     ld   ($057A),a
6485: 74           ld   (hl),h
6486: 32 fe 05     ld   ($05FE),a
6489: 75           ld   (hl),l
648a: 36 10        ld   (hl),$10
648c: 11 80 36     ld   de,$3680
648f: 20 11        jr   nz,$64A2
6491: 80           add  a,b
6492: ff           rst  $38
6493: 00           nop
6494: 4c           ld   c,h
6495: 18 03        jr   $649A
6497: 04           inc  b
6498: 7a           ld   a,d
6499: 05           dec  b
649a: 76           halt
649b: 04           inc  b
649c: fe 05        cp   $05
649e: 77           ld   (hl),a
649f: 05           dec  b
64a0: 48           ld   c,b
64a1: 05           dec  b
64a2: 31 06 7a     ld   sp,$7A06
64a5: 05           dec  b
64a6: 78           ld   a,b
64a7: 06 18        ld   b,$18
64a9: 11 80 06     ld   de,$0680
64ac: 28 11        jr   z,$64BF
64ae: 80           add  a,b
64af: 0c           inc  c
64b0: 60           ld   h,b
64b1: 18 01        jr   $64B4
64b3: 14           inc  d
64b4: 7a           ld   a,d
64b5: 05           dec  b
64b6: 6c           ld   l,h
64b7: 16 20        ld   d,$20
64b9: 1c           inc  e
64ba: 85           add  a,l
64bb: 20 7a        jr   nz,$6537
64bd: 05           dec  b
64be: 66           ld   h,(hl)
64bf: 20 fe        jr   nz,$64BF
64c1: 05           dec  b
64c2: 69           ld   l,c
64c3: 24           inc  h
64c4: 7a           ld   a,d
64c5: 05           dec  b
64c6: 67           ld   h,a
64c7: 24           inc  h
64c8: fe 05        cp   $05
64ca: 6a           ld   l,d
64cb: 28 7a        jr   z,$6547
64cd: 05           dec  b
64ce: 68           ld   l,b
64cf: 28 fe        jr   z,$64CF
64d1: 05           dec  b
64d2: 6b           ld   l,e
64d3: ff           rst  $38
64d4: 02           ld   (bc),a
64d5: ff           rst  $38
64d6: 0f           rrca
64d7: 70           ld   (hl),b
64d8: 05           dec  b
64d9: 31 15 24     ld   sp,$2415
64dc: 05           dec  b
64dd: 94           sub  h
64de: 15           dec  d
64df: 34           inc  (hl)
64e0: 05           dec  b
64e1: 94           sub  h
64e2: 19           add  hl,de
64e3: 24           inc  h
64e4: 05           dec  b
64e5: 95           sub  l
64e6: 19           add  hl,de
64e7: 34           inc  (hl)
64e8: 05           dec  b
64e9: 95           sub  l
64ea: 1d           dec  e
64eb: 24           inc  h
64ec: 05           dec  b
64ed: 95           sub  l
64ee: 1d           dec  e
64ef: 34           inc  (hl)
64f0: 05           dec  b
64f1: 95           sub  l
64f2: 20 08        jr   nz,$64FC
64f4: 05           dec  b
64f5: 31 20 1c     ld   sp,$1C20
64f8: 05           dec  b
64f9: 31 20 4c     ld   sp,$4C20
64fc: 05           dec  b
64fd: 31 22 7b     ld   sp,$7B22
6500: 1c           inc  e
6501: 84           add  a,h
6502: 24           inc  h
6503: fe 05        cp   $05
6505: 96           sub  (hl)
6506: 2f           cpl
6507: 44           ld   b,h
6508: 05           dec  b
6509: 97           sub  a
650a: 2f           cpl
650b: 70           ld   (hl),b
650c: 05           dec  b
650d: 95           sub  l
650e: 2f           cpl
650f: 60           ld   h,b
6510: 05           dec  b
6511: 95           sub  l
6512: 2f           cpl
6513: 26 05        ld   h,$05
6515: 31 34 38     ld   sp,$3834
6518: 05           dec  b
6519: 94           sub  h
651a: ff           rst  $38
651b: 00           nop
651c: 44           ld   b,h
651d: 05           dec  b
651e: 31 00 58     ld   sp,$5800
6521: 05           dec  b
6522: 31 04 fe     ld   sp,$FE04
6525: 05           dec  b
6526: 96           sub  (hl)
6527: 1c           inc  e
6528: fe 05        cp   $05
652a: 98           sbc  a,b
652b: 1c           inc  e
652c: fe 05        cp   $05
652e: 99           sbc  a,c
652f: 1c           inc  e
6530: 7a           ld   a,d
6531: 05           dec  b
6532: 9a           sbc  a,d
6533: 1c           inc  e
6534: 7a           ld   a,d
6535: 05           dec  b
6536: 9b           sbc  a,e
6537: 1d           dec  e
6538: 08           ex   af,af'
6539: 1c           inc  e
653a: 83           add  a,e
653b: 20 fe        jr   nz,$653B
653d: 05           dec  b
653e: 9c           sbc  a,h
653f: 23           inc  hl
6540: 08           ex   af,af'
6541: 05           dec  b
6542: 00           nop
6543: 23           inc  hl
6544: 6c           ld   l,h
6545: 05           dec  b
6546: 00           nop
6547: 24           inc  h
6548: 4c           ld   c,h
6549: 11 80 25     ld   de,$2580
654c: 34           inc  (hl)
654d: 11 80 30     ld   de,$3080
6550: 5c           ld   e,h
6551: 11 80 31     ld   de,$3180
6554: 1c           inc  e
6555: 11 80 34     ld   de,$3480
6558: 54           ld   d,h
6559: 05           dec  b
655a: 61           ld   h,c
655b: 38 44        jr   c,$65A1
655d: 05           dec  b
655e: 61           ld   h,c
655f: 38 fe        jr   c,$655F
6561: 05           dec  b
6562: 79           ld   a,c
6563: 38 7a        jr   c,$65DF
6565: 05           dec  b
6566: 7a           ld   a,d
6567: 3c           inc  a
6568: 30 05        jr   nc,$656F
656a: 7b           ld   a,e
656b: 3c           inc  a
656c: 7a           ld   a,d
656d: 05           dec  b
656e: 7c           ld   a,h
656f: ff           rst  $38
6570: 01 30 05     ld   bc,$0530
6573: 7b           ld   a,e
6574: 01 10 05     ld   bc,$0510
6577: 61           ld   h,c
6578: 04           inc  b
6579: fe 05        cp   $05
657b: 7d           ld   a,l
657c: 04           inc  b
657d: 28 05        jr   z,$6584
657f: 7b           ld   a,e
6580: 0a           ld   a,(bc)
6581: 40           ld   b,b
6582: 11 80 0e     ld   de,$0E80
6585: 4c           ld   c,h
6586: 11 80 11     ld   de,$1180
6589: 48           ld   c,b
658a: 05           dec  b
658b: 31 15 28     ld   sp,$2815
658e: 05           dec  b
658f: 01 16 4c     ld   bc,$4C16
6592: 05           dec  b
6593: 31 16 60     ld   sp,$6016
6596: 11 80 19     ld   de,$1980
6599: 70           ld   (hl),b
659a: 11 80 20     ld   de,$2080
659d: fe 05        cp   $05
659f: 7e           ld   a,(hl)
65a0: 21 08 11     ld   hl,$1108
65a3: 80           add  a,b
65a4: 21 18 11     ld   hl,$1118
65a7: 80           add  a,b
65a8: 24           inc  h
65a9: fe 05        cp   $05
65ab: 79           ld   a,c
65ac: 24           inc  h
65ad: fe 05        cp   $05
65af: 7f           ld   a,a
65b0: 25           dec  h
65b1: 04           inc  b
65b2: 05           dec  b
65b3: 2d           dec  l
65b4: 25           dec  h
65b5: 74           ld   (hl),h
65b6: 05           dec  b
65b7: 2e 28        ld   l,$28
65b9: fe 05        cp   $05
65bb: 81           add  a,c
65bc: 28 fe        jr   z,$65BC
65be: 05           dec  b
65bf: 82           add  a,d
65c0: 2a 04 05     ld   hl,($0504)
65c3: 2d           dec  l
65c4: 2a 74 05     ld   hl,($0574)
65c7: 2e 2f        ld   l,$2F
65c9: 08           ex   af,af'
65ca: 11 80 2f     ld   de,$2F80
65cd: 18 11        jr   $65E0
65cf: 80           add  a,b
65d0: 31 44 05     ld   sp,$0544
65d3: 31 31 58     ld   sp,$5831
65d6: 05           dec  b
65d7: 31 31 6c     ld   sp,$6C31
65da: 05           dec  b
65db: 31 33 20     ld   sp,$2033
65de: 11 80 33     ld   de,$3380
65e1: 30 11        jr   nc,$65F4
65e3: 80           add  a,b
65e4: 38 04        jr   c,$65EA
65e6: 05           dec  b
65e7: 2d           dec  l
65e8: 38 74        jr   c,$665E
65ea: 05           dec  b
65eb: 2e 3c        ld   l,$3C
65ed: fe 05        cp   $05
65ef: 84           add  a,h
65f0: 3c           inc  a
65f1: 7a           ld   a,d
65f2: 05           dec  b
65f3: 85           add  a,l
65f4: 3e fe        ld   a,$FE
65f6: 05           dec  b
65f7: 86           add  a,(hl)
65f8: 3e 7a        ld   a,$7A
65fa: 05           dec  b
65fb: 89           adc  a,c
65fc: 3e 7a        ld   a,$7A
65fe: 05           dec  b
65ff: 8a           adc  a,d
6600: 3e fe        ld   a,$FE
6602: 05           dec  b
6603: 87           add  a,a
6604: ff           rst  $38
6605: 01 10 05     ld   bc,$0510
6608: 31 03 34     ld   sp,$3403
660b: 1c           inc  e
660c: 83           add  a,e
660d: 05           dec  b
660e: 68           ld   l,b
660f: 11 80 0b     ld   de,$0B80
6612: 70           ld   (hl),b
6613: 05           dec  b
6614: 31 0b 5c     ld   sp,$5C0B
6617: 05           dec  b
6618: 31 11 08     ld   sp,$0811
661b: 05           dec  b
661c: 00           nop
661d: 13           inc  de
661e: 2c           inc  l
661f: 11 80 13     ld   de,$1380
6622: 40           ld   b,b
6623: 11 80 13     ld   de,$1380
6626: 7b           ld   a,e
6627: 1c           inc  e
6628: 84           add  a,h
6629: 15           dec  d
662a: 70           ld   (hl),b
662b: 05           dec  b
662c: 00           nop
662d: 1a           ld   a,(de)
662e: 08           ex   af,af'
662f: 05           dec  b
6630: 00           nop
6631: 1a           ld   a,(de)
6632: 1c           inc  e
6633: 05           dec  b
6634: 31 1c fe     ld   sp,$FE1C
6637: 05           dec  b
6638: 8c           adc  a,h
6639: 1c           inc  e
663a: 7a           ld   a,d
663b: 05           dec  b
663c: 8d           adc  a,l
663d: 1f           rra
663e: fe 05        cp   $05
6640: 8e           adc  a,(hl)
6641: 1f           rra
6642: 7a           ld   a,d
6643: 05           dec  b
6644: 8f           adc  a,a
6645: 22 fe 05     ld   ($05FE),hl
6648: 90           sub  b
6649: 22 7a 05     ld   ($057A),hl
664c: 91           sub  c
664d: 25           dec  h
664e: fe 05        cp   $05
6650: 92           sub  d
6651: 25           dec  h
6652: 7a           ld   a,d
6653: 05           dec  b
6654: 93           sub  e
6655: 26 14        ld   h,$14
6657: 11 80 26     ld   de,$2680
665a: 28 11        jr   z,$666D
665c: 80           add  a,b
665d: 27           daa
665e: 4c           ld   c,h
665f: 05           dec  b
6660: 00           nop
6661: 2c           inc  l
6662: 58           ld   e,b
6663: 05           dec  b
6664: 31 2c 6c     ld   sp,$6C2C
6667: 05           dec  b
6668: 31 2d 44     ld   sp,$442D
666b: 05           dec  b
666c: 31 2d 30     ld   sp,$302D
666f: 05           dec  b
6670: 31 2d 1c     ld   sp,$1C2D
6673: 05           dec  b
6674: 31 2d 08     ld   sp,$082D
6677: 05           dec  b
6678: 31 31 38     ld   sp,$3831
667b: 05           dec  b
667c: 31 31 4c     ld   sp,$4C31
667f: 05           dec  b
6680: 31 3a 04     ld   sp,$043A
6683: 05           dec  b
6684: 2d           dec  l
6685: 3a 74 05     ld   a,($0574)
6688: 2e ff        ld   l,$FF
668a: 00           nop
668b: 08           ex   af,af'
668c: 1c           inc  e
668d: 11 00 1c     ld   de,$1C00
6690: 1c           inc  e
6691: 11 00 44     ld   de,$4400
6694: 1c           inc  e
6695: 09           add  hl,bc
6696: 01 2c 1c     ld   bc,$1C2C
6699: 08           ex   af,af'
669a: 01 38 1c     ld   bc,$1C38
669d: 09           add  hl,bc
669e: 01 5c 1c     ld   bc,$1C5C
66a1: 11 03 70     ld   de,$7003
66a4: 1c           inc  e
66a5: 11 05 08     ld   de,$0805
66a8: 1c           inc  e
66a9: 11 06 24     ld   de,$2406
66ac: 1c           inc  e
66ad: 06 07        ld   b,$07
66af: fe 05        cp   $05
66b1: 8c           adc  a,h
66b2: 08           ex   af,af'
66b3: 40           ld   b,b
66b4: 05           dec  b
66b5: 31 08 54     ld   sp,$5408
66b8: 05           dec  b
66b9: 31 08 68     ld   sp,$6808
66bc: 05           dec  b
66bd: 31 0a fe     ld   sp,$FE0A
66c0: 05           dec  b
66c1: 8e           adc  a,(hl)
66c2: 0d           dec  c
66c3: fe 05        cp   $05
66c5: 90           sub  b
66c6: 0e 0c        ld   c,$0C
66c8: 11 80 0f     ld   de,$0F80
66cb: 6c           ld   l,h
66cc: 11 80 10     ld   de,$1080
66cf: 4c           ld   c,h
66d0: 11 80 10     ld   de,$1080
66d3: fe 05        cp   $05
66d5: 92           sub  d
66d6: 11 28 11     ld   de,$1128
66d9: 80           add  a,b
66da: 13           inc  de
66db: 0c           inc  c
66dc: 05           dec  b
66dd: 00           nop
66de: 13           inc  de
66df: 6c           ld   l,h
66e0: 05           dec  b
66e1: 00           nop
66e2: 14           inc  d
66e3: 3c           inc  a
66e4: 05           dec  b
66e5: 00           nop
66e6: 26 20        ld   h,$20
66e8: 15           dec  d
66e9: 02           ld   (bc),a
66ea: 26 54        ld   h,$54
66ec: 15           dec  d
66ed: 01 26 70     ld   bc,$7026
66f0: 05           dec  b
66f1: 00           nop
66f2: 2b           dec  hl
66f3: 08           ex   af,af'
66f4: 05           dec  b
66f5: 01 2e 3c     ld   bc,$3C2E
66f8: 05           dec  b
66f9: 01 2f 08     ld   bc,$082F
66fc: 05           dec  b
66fd: 00           nop
66fe: 31 3c 05     ld   sp,$053C
6701: 01 38 08     ld   bc,$0838
6704: 11 80 3a     ld   de,$3A80
6707: 3c           inc  a
6708: 05           dec  b
6709: 31 3b 0c     ld   sp,$0C3B
670c: 05           dec  b
670d: 31 3b 6c     ld   sp,$6C3B
6710: 11 80 3d     ld   de,$3D80
6713: 20 11        jr   nz,$6726
6715: 80           add  a,b
6716: ff           rst  $38
6717: 00           nop
6718: 48           ld   c,b
6719: 1c           inc  e
671a: 85           add  a,l
671b: 15           dec  d
671c: 3c           inc  a
671d: 05           dec  b
671e: 01 19 3c     ld   bc,$3C19
6721: 05           dec  b
6722: 01 1f 74     ld   bc,$741F
6725: 05           dec  b
6726: 9d           sbc  a,l
6727: 20 0c        jr   nz,$6735
6729: 05           dec  b
672a: 31 20 28     ld   sp,$2820
672d: 11 80 22     ld   de,$2280
6730: 70           ld   (hl),b
6731: 1c           inc  e
6732: 83           add  a,e
6733: 24           inc  h
6734: 4c           ld   c,h
6735: 11 80 24     ld   de,$2480
6738: 5c           ld   e,h
6739: 11 80 24     ld   de,$2480
673c: 7b           ld   a,e
673d: 1c           inc  e
673e: 84           add  a,h
673f: 25           dec  h
6740: 24           inc  h
6741: 05           dec  b
6742: 31 27 0c     ld   sp,$0C27
6745: 11 80 29     ld   de,$2980
6748: 54           ld   d,h
6749: 1c           inc  e
674a: 06 2a        ld   b,$2A
674c: 34           inc  (hl)
674d: 05           dec  b
674e: 31 2c 0c     ld   sp,$0C2C
6751: 05           dec  b
6752: 31 2c 48     ld   sp,$482C
6755: 1c           inc  e
6756: 08           ex   af,af'
6757: 2c           inc  l
6758: 58           ld   e,b
6759: 1c           inc  e
675a: 11 2d 6c     ld   de,$6C2D
675d: 1c           inc  e
675e: 11 38 20     ld   de,$2038
6761: 05           dec  b
6762: 31 38 48     ld   sp,$4838
6765: 05           dec  b
6766: 31 38 70     ld   sp,$7038
6769: 05           dec  b
676a: 31 39 0c     ld   sp,$0C39
676d: 05           dec  b
676e: 31 39 34     ld   sp,$3439
6771: 05           dec  b
6772: 31 39 5c     ld   sp,$5C39
6775: 05           dec  b
6776: 31 ff 00     ld   sp,$00FF
6779: 04           inc  b
677a: 05           dec  b
677b: 2d           dec  l
677c: 00           nop
677d: 74           ld   (hl),h
677e: 05           dec  b
677f: 2e 05        ld   l,$05
6781: 70           ld   (hl),b
6782: 05           dec  b
6783: 00           nop
6784: 07           rlca
6785: 18 05        jr   $678C
6787: 00           nop
6788: 0a           ld   a,(bc)
6789: 70           ld   (hl),b
678a: 05           dec  b
678b: 00           nop
678c: 0e 28        ld   c,$28
678e: 05           dec  b
678f: 31 0e 3c     ld   sp,$3C0E
6792: 05           dec  b
6793: 31 0e 50     ld   sp,$500E
6796: 05           dec  b
6797: 31 14 fe     ld   sp,$FE14
679a: 05           dec  b
679b: 9e           sbc  a,(hl)
679c: 14           inc  d
679d: 7a           ld   a,d
679e: 05           dec  b
679f: 9f           sbc  a,a
67a0: 15           dec  d
67a1: 40           ld   b,b
67a2: 05           dec  b
67a3: 00           nop
67a4: 1c           inc  e
67a5: 28 05        jr   z,$67AC
67a7: 31 1c 50     ld   sp,$501C
67aa: 05           dec  b
67ab: 31 22 fe     ld   sp,$FE22
67ae: 05           dec  b
67af: 9e           sbc  a,(hl)
67b0: 22 7a 05     ld   ($057A),hl
67b3: 9f           sbc  a,a
67b4: 24           inc  h
67b5: 70           ld   (hl),b
67b6: 05           dec  b
67b7: 00           nop
67b8: 2a 60 05     ld   hl,($0560)
67bb: 31 30 fe     ld   sp,$FE30
67be: 05           dec  b
67bf: 9e           sbc  a,(hl)
67c0: 30 7a        jr   nc,$683C
67c2: 05           dec  b
67c3: 9f           sbc  a,a
67c4: 38 30        jr   c,$67F6
67c6: 05           dec  b
67c7: 01 3b 60     ld   bc,$603B
67ca: 15           dec  d
67cb: 02           ld   (bc),a
67cc: 3c           inc  a
67cd: 38 15        jr   c,$67E4
67cf: 00           nop
67d0: ff           rst  $38
67d1: 00           nop
67d2: fe 05        cp   $05
67d4: a0           and  b
67d5: 02           ld   (bc),a
67d6: 4c           ld   c,h
67d7: 1c           inc  e
67d8: 83           add  a,e
67d9: 04           inc  b
67da: fe 05        cp   $05
67dc: 9e           sbc  a,(hl)
67dd: 06 4c        ld   b,$4C
67df: 1c           inc  e
67e0: 83           add  a,e
67e1: 08           ex   af,af'
67e2: fe 05        cp   $05
67e4: 9e           sbc  a,(hl)
67e5: 0b           dec  bc
67e6: 28 1c        jr   z,$6804
67e8: 85           add  a,l
67e9: 0c           inc  c
67ea: fe 05        cp   $05
67ec: 9e           sbc  a,(hl)
67ed: 27           daa
67ee: 0c           inc  c
67ef: 18 07        jr   $67F8
67f1: 28 21        jr   z,$6814
67f3: 18 07        jr   $67FC
67f5: 29           add  hl,hl
67f6: 54           ld   d,h
67f7: 18 07        jr   $6800
67f9: 2a 3c 18     ld   hl,($183C)
67fc: 07           rlca
67fd: 2b           dec  hl
67fe: 6c           ld   l,h
67ff: 18 07        jr   $6808
6801: 2c           inc  l
6802: 10 18        djnz $681C
6804: 07           rlca
6805: 2d           dec  l
6806: 2c           inc  l
6807: 18 07        jr   $6810
6809: 2e 44        ld   l,$44
680b: 18 07        jr   $6814
680d: 2f           cpl
680e: 68           ld   l,b
680f: 18 07        jr   $6818
6811: 30 1c        jr   nc,$682F
6813: 18 07        jr   $681C
6815: 31 0c 18     ld   sp,$180C
6818: 07           rlca
6819: 32 34 18     ld   ($1834),a
681c: 07           rlca
681d: 33           inc  sp
681e: 4c           ld   c,h
681f: 18 07        jr   $6828
6821: 34           inc  (hl)
6822: 6c           ld   l,h
6823: 18 07        jr   $682C
6825: 35           dec  (hl)
6826: 3c           inc  a
6827: 18 07        jr   $6830
6829: 36 24        ld   (hl),$24
682b: 18 07        jr   $6834
682d: 37           scf
682e: 54           ld   d,h
682f: 18 07        jr   $6838
6831: 38 10        jr   c,$6843
6833: 18 07        jr   $683C
6835: 39           add  hl,sp
6836: 68           ld   l,b
6837: 18 07        jr   $6840
6839: 3a 38 18     ld   a,($1838)
683c: 07           rlca
683d: 3b           dec  sp
683e: 24           inc  h
683f: 18 07        jr   $6848
6841: 3c           inc  a
6842: 4c           ld   c,h
6843: 18 07        jr   $684C
6845: 3f           ccf
6846: 0c           inc  c
6847: 18 07        jr   $6850
6849: 3f           ccf
684a: 6c           ld   l,h
684b: 18 07        jr   $6854
684d: ff           rst  $38
684e: e8           ret  pe
684f: 0a           ld   a,(bc)
6850: 10 11        djnz $6863
6852: 12           ld   (de),a
6853: 13           inc  de
6854: 1a           ld   a,(de)
6855: 0a           ld   a,(bc)
6856: 1b           dec  de
6857: 1c           inc  e
6858: 0a           ld   a,(bc)
6859: 0a           ld   a,(bc)
685a: 23           inc  hl
685b: 24           inc  h
685c: 27           daa
685d: 28 0a        jr   z,$6869
685f: 0a           ld   a,(bc)
6860: 0a           ld   a,(bc)
6861: 2b           dec  hl
6862: 27           daa
6863: 28 31        jr   z,$6896
6865: 34           inc  (hl)
6866: 35           dec  (hl)
6867: 36 27        ld   (hl),$27
6869: 28 39        jr   z,$68A4
686b: 3a 3d e8     ld   a,($E83D)
686e: 14           inc  d
686f: 15           dec  d
6870: 16 17        ld   d,$17
6872: 0a           ld   a,(bc)
6873: 0a           ld   a,(bc)
6874: 0a           ld   a,(bc)
6875: 1e 1f        ld   e,$1F
6877: 20 1d        jr   nz,$6896
6879: 25           dec  h
687a: 0a           ld   a,(bc)
687b: 0a           ld   a,(bc)
687c: 0a           ld   a,(bc)
687d: 0a           ld   a,(bc)
687e: 0a           ld   a,(bc)
687f: 0a           ld   a,(bc)
6880: 2c           inc  l
6881: 17           rla
6882: 0a           ld   a,(bc)
6883: 30 0a        jr   nc,$688F
6885: 37           scf
6886: 38 1f        jr   c,$68A7
6888: 0a           ld   a,(bc)
6889: 3b           dec  sp
688a: 3c           inc  a
688b: 3e e8        ld   a,$E8
688d: 0a           ld   a,(bc)
688e: 18 19        jr   $68A9
6890: 0a           ld   a,(bc)
6891: 0a           ld   a,(bc)
6892: 0a           ld   a,(bc)
6893: 0a           ld   a,(bc)
6894: 0a           ld   a,(bc)
6895: 21 22 0a     ld   hl,$0A22
6898: 0a           ld   a,(bc)
6899: 26 29        ld   h,$29
689b: 2a 0a 0a     ld   hl,($0A0A)
689e: 2d           dec  l
689f: 24           inc  h
68a0: 2e 2f        ld   l,$2F
68a2: 32 33 41     ld   ($4133),a
68a5: 0a           ld   a,(bc)
68a6: 0a           ld   a,(bc)
68a7: 3f           ccf
68a8: 40           ld   b,b
68a9: 0a           ld   a,(bc)
68aa: 0a           ld   a,(bc)
68ab: e9           jp   (hl)
68ac: ff           rst  $38
68ad: d1           pop  de
68ae: d2 ff ff     jp   nc,$FFFF
68b1: ff           rst  $38
68b2: ff           rst  $38
68b3: ff           rst  $38
68b4: d5           push de
68b5: d6 ff        sub  $FF
68b7: ff           rst  $38
68b8: ff           rst  $38
68b9: ff           rst  $38
68ba: df           rst  $18
68bb: ff           rst  $38
68bc: ff           rst  $38
68bd: e5           push hl
68be: e6 e9        and  $E9
68c0: ea ee ef     jp   pe,$EFEE
68c3: ff           rst  $38
68c4: ff           rst  $38
68c5: f3           di
68c6: f4 ff ff     call p,$FFFF
68c9: ff           rst  $38
68ca: e9           jp   (hl)
68cb: d0           ret  nc
68cc: ff           rst  $38
68cd: d3 ff        out  ($FF),a
68cf: ff           rst  $38
68d0: ff           rst  $38
68d1: ff           rst  $38
68d2: ff           rst  $38
68d3: d7           rst  $10
68d4: d8           ret  c
68d5: db dc        in   a,($DC)
68d7: dd           db   $dd
68d8: de e0        sbc  a,$E0
68da: ff           rst  $38
68db: ff           rst  $38
68dc: e7           rst  $20
68dd: e8           ret  pe
68de: eb           ex   de,hl
68df: ec ff f0     call pe,$F0FF
68e2: f1           pop  af
68e3: f2 f5 f6     jp   p,$F6F5
68e6: ff           rst  $38
68e7: ff           rst  $38
68e8: f9           ld   sp,hl
68e9: e9           jp   (hl)
68ea: ff           rst  $38
68eb: ff           rst  $38
68ec: d4 ff ff     call nc,$FFFF
68ef: ff           rst  $38
68f0: ff           rst  $38
68f1: ff           rst  $38
68f2: d9           exx
68f3: da ff ff     jp   c,$FFFF
68f6: ff           rst  $38
68f7: ff           rst  $38
68f8: e1           pop  hl
68f9: e2 e3 e4     jp   po,$E4E3
68fc: ff           rst  $38
68fd: ff           rst  $38
68fe: ed           db   $ed
68ff: ff           rst  $38
6900: ff           rst  $38
6901: ff           rst  $38
6902: ff           rst  $38
6903: ff           rst  $38
6904: f7           rst  $30
6905: f8           ret  m
6906: fa fb e9     jp   m,$E9FB
6909: 00           nop
690a: 01 04 05     ld   bc,$0504
690d: 08           ex   af,af'
690e: 09           add  hl,bc
690f: 0c           inc  c
6910: 0d           dec  c
6911: 10 11        djnz $6924
6913: 14           inc  d
6914: 15           dec  d
6915: 18 19        jr   $6930
6917: 1c           inc  e
6918: 1d           dec  e
6919: 20 21        jr   nz,$693C
691b: 24           inc  h
691c: 25           dec  h
691d: 28 29        jr   z,$6948
691f: 2c           inc  l
6920: 2d           dec  l
6921: 30 31        jr   nc,$6954
6923: 34           inc  (hl)
6924: 35           dec  (hl)
6925: 38 39        jr   c,$6960
6927: e9           jp   (hl)
6928: 02           ld   (bc),a
6929: 03           inc  bc
692a: 06 07        ld   b,$07
692c: 0a           ld   a,(bc)
692d: 0b           dec  bc
692e: 0e 0f        ld   c,$0F
6930: 12           ld   (de),a
6931: 13           inc  de
6932: 16 17        ld   d,$17
6934: 1a           ld   a,(de)
6935: 1b           dec  de
6936: 1e 1f        ld   e,$1F
6938: 22 23 26     ld   ($2623),hl
693b: 27           daa
693c: 2a 2b 2e     ld   hl,($2E2B)
693f: 2f           cpl
6940: 32 33 36     ld   ($3633),a
6943: 37           scf
6944: 3a 3b eb     ld   a,($EB3B)
6947: 00           nop
6948: 01 04 05     ld   bc,$0504
694b: 08           ex   af,af'
694c: 09           add  hl,bc
694d: 0c           inc  c
694e: 0d           dec  c
694f: 10 11        djnz $6962
6951: 14           inc  d
6952: 15           dec  d
6953: 18 19        jr   $696E
6955: 1c           inc  e
6956: 1d           dec  e
6957: 20 21        jr   nz,$697A
6959: 24           inc  h
695a: 25           dec  h
695b: 28 29        jr   z,$6986
695d: 2c           inc  l
695e: 2d           dec  l
695f: 30 31        jr   nc,$6992
6961: 34           inc  (hl)
6962: 35           dec  (hl)
6963: 38 39        jr   c,$699E
6965: eb           ex   de,hl
6966: 02           ld   (bc),a
6967: 03           inc  bc
6968: 06 07        ld   b,$07
696a: 0a           ld   a,(bc)
696b: 0b           dec  bc
696c: 0e 0f        ld   c,$0F
696e: 12           ld   (de),a
696f: 13           inc  de
6970: 16 17        ld   d,$17
6972: 1a           ld   a,(de)
6973: 1b           dec  de
6974: 1e 1f        ld   e,$1F
6976: 22 23 26     ld   ($2623),hl
6979: 27           daa
697a: 2a 2b 2e     ld   hl,($2E2B)
697d: 2f           cpl
697e: 32 33 36     ld   ($3633),a
6981: 37           scf
6982: 3a 3b dd     ld   a,($DD3B)
6985: 00           nop
6986: 01 04 05     ld   bc,$0504
6989: 08           ex   af,af'
698a: 09           add  hl,bc
698b: 0c           inc  c
698c: 0d           dec  c
698d: 00           nop
698e: 01 04 05     ld   bc,$0504
6991: 08           ex   af,af'
6992: 09           add  hl,bc
6993: 0c           inc  c
6994: 0d           dec  c
6995: 00           nop
6996: 01 04 05     ld   bc,$0504
6999: 08           ex   af,af'
699a: 09           add  hl,bc
699b: 0c           inc  c
699c: 0d           dec  c
699d: 00           nop
699e: 01 04 05     ld   bc,$0504
69a1: 08           ex   af,af'
69a2: 09           add  hl,bc
69a3: dd           db   $dd
69a4: 02           ld   (bc),a
69a5: 03           inc  bc
69a6: 06 07        ld   b,$07
69a8: 0a           ld   a,(bc)
69a9: 0b           dec  bc
69aa: 0e 0f        ld   c,$0F
69ac: 02           ld   (bc),a
69ad: 03           inc  bc
69ae: 06 07        ld   b,$07
69b0: 0a           ld   a,(bc)
69b1: 0b           dec  bc
69b2: 0e 0f        ld   c,$0F
69b4: 02           ld   (bc),a
69b5: 03           inc  bc
69b6: 06 07        ld   b,$07
69b8: 0a           ld   a,(bc)
69b9: 0b           dec  bc
69ba: 0e 0f        ld   c,$0F
69bc: 02           ld   (bc),a
69bd: 03           inc  bc
69be: 06 07        ld   b,$07
69c0: 0a           ld   a,(bc)
69c1: 0b           dec  bc
69c2: dc 09 09     call c,$0909
69c5: 09           add  hl,bc
69c6: 09           add  hl,bc
69c7: 09           add  hl,bc
69c8: 09           add  hl,bc
69c9: 09           add  hl,bc
69ca: 35           dec  (hl)
69cb: 36 37        ld   (hl),$37
69cd: 38 39        jr   c,$6A08
69cf: 09           add  hl,bc
69d0: 09           add  hl,bc
69d1: 09           add  hl,bc
69d2: 09           add  hl,bc
69d3: 09           add  hl,bc
69d4: 09           add  hl,bc
69d5: 09           add  hl,bc
69d6: 09           add  hl,bc
69d7: 09           add  hl,bc
69d8: 09           add  hl,bc
69d9: 09           add  hl,bc
69da: 09           add  hl,bc
69db: 09           add  hl,bc
69dc: 32 33 34     ld   ($3433),a
69df: 09           add  hl,bc
69e0: 09           add  hl,bc
69e1: a8           xor  b
69e2: 00           nop
69e3: 00           nop
69e4: 00           nop
69e5: 00           nop
69e6: 00           nop
69e7: 00           nop
69e8: 00           nop
69e9: 00           nop
69ea: 00           nop
69eb: 00           nop
69ec: 00           nop
69ed: 00           nop
69ee: 00           nop
69ef: 00           nop
69f0: 00           nop
69f1: 00           nop
69f2: 00           nop
69f3: 00           nop
69f4: 00           nop
69f5: 00           nop
69f6: 00           nop
69f7: 00           nop
69f8: 00           nop
69f9: 00           nop
69fa: 00           nop
69fb: 00           nop
69fc: 00           nop
69fd: 00           nop
69fe: 00           nop
69ff: 00           nop
6a00: cc 00 00     call z,$0000
6a03: 00           nop
6a04: 00           nop
6a05: 00           nop
6a06: 00           nop
6a07: 00           nop
6a08: 00           nop
6a09: 00           nop
6a0a: 00           nop
6a0b: 00           nop
6a0c: 00           nop
6a0d: 00           nop
6a0e: 00           nop
6a0f: 00           nop
6a10: 00           nop
6a11: 00           nop
6a12: 00           nop
6a13: 00           nop
6a14: 00           nop
6a15: 00           nop
6a16: 00           nop
6a17: 00           nop
6a18: 00           nop
6a19: 00           nop
6a1a: 00           nop
6a1b: 00           nop
6a1c: 00           nop
6a1d: 00           nop
6a1e: 00           nop
6a1f: cc 03 03     call z,$0303
6a22: 03           inc  bc
6a23: 03           inc  bc
6a24: 03           inc  bc
6a25: 03           inc  bc
6a26: 03           inc  bc
6a27: 03           inc  bc
6a28: 03           inc  bc
6a29: 03           inc  bc
6a2a: 03           inc  bc
6a2b: 03           inc  bc
6a2c: 03           inc  bc
6a2d: 03           inc  bc
6a2e: 03           inc  bc
6a2f: 03           inc  bc
6a30: 03           inc  bc
6a31: 03           inc  bc
6a32: 03           inc  bc
6a33: 03           inc  bc
6a34: 03           inc  bc
6a35: 03           inc  bc
6a36: 03           inc  bc
6a37: 03           inc  bc
6a38: 03           inc  bc
6a39: 03           inc  bc
6a3a: 03           inc  bc
6a3b: 03           inc  bc
6a3c: 03           inc  bc
6a3d: 03           inc  bc
6a3e: ab           xor  e
6a3f: 30 31        jr   nc,$6A72
6a41: 34           inc  (hl)
6a42: 35           dec  (hl)
6a43: 38 39        jr   c,$6A7E
6a45: f8           ret  m
6a46: f9           ld   sp,hl
6a47: 00           nop
6a48: 01 04 05     ld   bc,$0504
6a4b: 58           ld   e,b
6a4c: 59           ld   e,c
6a4d: f0           ret  p
6a4e: f0           ret  p
6a4f: f0           ret  p
6a50: 68           ld   l,b
6a51: 18 19        jr   $6A6C
6a53: 1c           inc  e
6a54: 1d           dec  e
6a55: 20 21        jr   nz,$6A78
6a57: 24           inc  h
6a58: 25           dec  h
6a59: 28 29        jr   z,$6A84
6a5b: 2c           inc  l
6a5c: 2d           dec  l
6a5d: ab           xor  e
6a5e: 32 33 36     ld   ($3633),a
6a61: 37           scf
6a62: 3a 3b fa     ld   a,($FA3B)
6a65: fb           ei
6a66: 02           ld   (bc),a
6a67: 03           inc  bc
6a68: 06 07        ld   b,$07
6a6a: 5a           ld   e,d
6a6b: 5b           ld   e,e
6a6c: f0           ret  p
6a6d: f0           ret  p
6a6e: f0           ret  p
6a6f: 69           ld   l,c
6a70: 1a           ld   a,(de)
6a71: 1b           dec  de
6a72: 1e 1f        ld   e,$1F
6a74: 22 23 26     ld   ($2623),hl
6a77: 27           daa
6a78: 2a 2b 2e     ld   hl,($2E2B)
6a7b: 2f           cpl
6a7c: ab           xor  e
6a7d: 2c           inc  l
6a7e: 2d           dec  l
6a7f: 30 31        jr   nc,$6AB2
6a81: 34           inc  (hl)
6a82: 35           dec  (hl)
6a83: 38 39        jr   c,$6ABE
6a85: f8           ret  m
6a86: f9           ld   sp,hl
6a87: 00           nop
6a88: 01 5c 5d     ld   bc,$5D5C
6a8b: f0           ret  p
6a8c: f0           ret  p
6a8d: f0           ret  p
6a8e: 6a           ld   l,d
6a8f: 14           inc  d
6a90: 15           dec  d
6a91: 18 19        jr   $6AAC
6a93: 1c           inc  e
6a94: 1d           dec  e
6a95: 20 21        jr   nz,$6AB8
6a97: 24           inc  h
6a98: 25           dec  h
6a99: 28 29        jr   z,$6AC4
6a9b: ab           xor  e
6a9c: 2e 2f        ld   l,$2F
6a9e: 32 33 36     ld   ($3633),a
6aa1: 37           scf
6aa2: 3a 3b fa     ld   a,($FA3B)
6aa5: fb           ei
6aa6: 02           ld   (bc),a
6aa7: 03           inc  bc
6aa8: 5e           ld   e,(hl)
6aa9: 5f           ld   e,a
6aaa: f0           ret  p
6aab: f0           ret  p
6aac: f0           ret  p
6aad: 6b           ld   l,e
6aae: 16 17        ld   d,$17
6ab0: 1a           ld   a,(de)
6ab1: 1b           dec  de
6ab2: 1e 1f        ld   e,$1F
6ab4: 22 23 26     ld   ($2623),hl
6ab7: 27           daa
6ab8: 2a 2b ab     ld   hl,($AB2B)
6abb: 34           inc  (hl)
6abc: 35           dec  (hl)
6abd: 38 39        jr   c,$6AF8
6abf: 3c           inc  a
6ac0: 3d           dec  a
6ac1: 3e 3f        ld   a,$3F
6ac3: 40           ld   b,b
6ac4: 41           ld   b,c
6ac5: 42           ld   b,d
6ac6: 43           ld   b,e
6ac7: 44           ld   b,h
6ac8: 45           ld   b,l
6ac9: 46           ld   b,(hl)
6aca: 47           ld   b,a
6acb: 48           ld   c,b
6acc: 49           ld   c,c
6acd: 4a           ld   c,d
6ace: 4b           ld   c,e
6acf: 4c           ld   c,h
6ad0: 4d           ld   c,l
6ad1: 4e           ld   c,(hl)
6ad2: 4f           ld   c,a
6ad3: 50           ld   d,b
6ad4: 51           ld   d,c
6ad5: 52           ld   d,d
6ad6: 53           ld   d,e
6ad7: 54           ld   d,h
6ad8: 55           ld   d,l
6ad9: ab           xor  e
6ada: 36 37        ld   (hl),$37
6adc: 3a 3b 56     ld   a,($563B)
6adf: 57           ld   d,a
6ae0: 60           ld   h,b
6ae1: 61           ld   h,c
6ae2: 60           ld   h,b
6ae3: 61           ld   h,c
6ae4: 62           ld   h,d
6ae5: 63           ld   h,e
6ae6: 62           ld   h,d
6ae7: 63           ld   h,e
6ae8: 60           ld   h,b
6ae9: 61           ld   h,c
6aea: 62           ld   h,d
6aeb: 63           ld   h,e
6aec: 60           ld   h,b
6aed: 61           ld   h,c
6aee: 60           ld   h,b
6aef: 61           ld   h,c
6af0: 62           ld   h,d
6af1: 63           ld   h,e
6af2: 60           ld   h,b
6af3: 61           ld   h,c
6af4: 60           ld   h,b
6af5: 61           ld   h,c
6af6: 62           ld   h,d
6af7: 63           ld   h,e
6af8: ab           xor  e
6af9: 28 29        jr   z,$6B24
6afb: 2c           inc  l
6afc: 2d           dec  l
6afd: 58           ld   e,b
6afe: 59           ld   e,c
6aff: f0           ret  p
6b00: f0           ret  p
6b01: f0           ret  p
6b02: f0           ret  p
6b03: f0           ret  p
6b04: f0           ret  p
6b05: f0           ret  p
6b06: f0           ret  p
6b07: f0           ret  p
6b08: f0           ret  p
6b09: f0           ret  p
6b0a: f0           ret  p
6b0b: f0           ret  p
6b0c: f0           ret  p
6b0d: f0           ret  p
6b0e: f0           ret  p
6b0f: f0           ret  p
6b10: f0           ret  p
6b11: f0           ret  p
6b12: f0           ret  p
6b13: f0           ret  p
6b14: f0           ret  p
6b15: f0           ret  p
6b16: f0           ret  p
6b17: ab           xor  e
6b18: 2a 2b 2e     ld   hl,($2E2B)
6b1b: 2f           cpl
6b1c: 5a           ld   e,d
6b1d: 5b           ld   e,e
6b1e: f0           ret  p
6b1f: f0           ret  p
6b20: f0           ret  p
6b21: f0           ret  p
6b22: f0           ret  p
6b23: f0           ret  p
6b24: f0           ret  p
6b25: f0           ret  p
6b26: f0           ret  p
6b27: f0           ret  p
6b28: f0           ret  p
6b29: f0           ret  p
6b2a: f0           ret  p
6b2b: f0           ret  p
6b2c: f0           ret  p
6b2d: f0           ret  p
6b2e: f0           ret  p
6b2f: f0           ret  p
6b30: f0           ret  p
6b31: f0           ret  p
6b32: f0           ret  p
6b33: f0           ret  p
6b34: f0           ret  p
6b35: f0           ret  p
6b36: ab           xor  e
6b37: 0c           inc  c
6b38: 0d           dec  c
6b39: 10 11        djnz $6B4C
6b3b: 5c           ld   e,h
6b3c: 5d           ld   e,l
6b3d: f0           ret  p
6b3e: f0           ret  p
6b3f: f0           ret  p
6b40: f0           ret  p
6b41: f0           ret  p
6b42: f0           ret  p
6b43: f0           ret  p
6b44: f0           ret  p
6b45: f0           ret  p
6b46: f0           ret  p
6b47: f0           ret  p
6b48: f0           ret  p
6b49: f0           ret  p
6b4a: f0           ret  p
6b4b: f0           ret  p
6b4c: f0           ret  p
6b4d: f0           ret  p
6b4e: f0           ret  p
6b4f: f0           ret  p
6b50: f0           ret  p
6b51: f0           ret  p
6b52: f0           ret  p
6b53: f0           ret  p
6b54: f0           ret  p
6b55: ab           xor  e
6b56: 0e 0f        ld   c,$0F
6b58: 12           ld   (de),a
6b59: 13           inc  de
6b5a: 5e           ld   e,(hl)
6b5b: 5f           ld   e,a
6b5c: f0           ret  p
6b5d: f0           ret  p
6b5e: f0           ret  p
6b5f: f0           ret  p
6b60: f0           ret  p
6b61: f0           ret  p
6b62: f0           ret  p
6b63: f0           ret  p
6b64: f0           ret  p
6b65: f0           ret  p
6b66: f0           ret  p
6b67: f0           ret  p
6b68: f0           ret  p
6b69: f0           ret  p
6b6a: f0           ret  p
6b6b: f0           ret  p
6b6c: f0           ret  p
6b6d: f0           ret  p
6b6e: f0           ret  p
6b6f: f0           ret  p
6b70: f0           ret  p
6b71: f0           ret  p
6b72: f0           ret  p
6b73: f0           ret  p
6b74: e9           jp   (hl)
6b75: 0c           inc  c
6b76: 0d           dec  c
6b77: 10 11        djnz $6B8A
6b79: 14           inc  d
6b7a: 15           dec  d
6b7b: 4a           ld   c,d
6b7c: 4b           ld   c,e
6b7d: 4c           ld   c,h
6b7e: 4d           ld   c,l
6b7f: 4e           ld   c,(hl)
6b80: 4f           ld   c,a
6b81: 50           ld   d,b
6b82: 51           ld   d,c
6b83: 52           ld   d,d
6b84: 53           ld   d,e
6b85: 54           ld   d,h
6b86: 55           ld   d,l
6b87: 56           ld   d,(hl)
6b88: 57           ld   d,a
6b89: 58           ld   e,b
6b8a: 59           ld   e,c
6b8b: 5a           ld   e,d
6b8c: 5b           ld   e,e
6b8d: 04           inc  b
6b8e: 05           dec  b
6b8f: 08           ex   af,af'
6b90: 09           add  hl,bc
6b91: 0c           inc  c
6b92: 0d           dec  c
6b93: e9           jp   (hl)
6b94: 0e 0f        ld   c,$0F
6b96: 45           ld   b,l
6b97: 46           ld   b,(hl)
6b98: 47           ld   b,a
6b99: 48           ld   c,b
6b9a: 49           ld   c,c
6b9b: be           cp   (hl)
6b9c: bf           cp   a
6b9d: ff           rst  $38
6b9e: ff           rst  $38
6b9f: ff           rst  $38
6ba0: ff           rst  $38
6ba1: ff           rst  $38
6ba2: d7           rst  $10
6ba3: d8           ret  c
6ba4: db dc        in   a,($DC)
6ba6: dd           db   $dd
6ba7: de e0        sbc  a,$E0
6ba9: ff           rst  $38
6baa: ff           rst  $38
6bab: 5c           ld   e,h
6bac: 5d           ld   e,l
6bad: 5e           ld   e,(hl)
6bae: 5f           ld   e,a
6baf: 60           ld   h,b
6bb0: 61           ld   h,c
6bb1: 0f           rrca
6bb2: e9           jp   (hl)
6bb3: 10 42        djnz $6BF7
6bb5: 43           ld   b,e
6bb6: bd           cp   l
6bb7: fa fb ff     jp   m,$FFFB
6bba: ff           rst  $38
6bbb: d4 ff ff     call nc,$FFFF
6bbe: ff           rst  $38
6bbf: ff           rst  $38
6bc0: ff           rst  $38
6bc1: d9           exx
6bc2: da ff ff     jp   c,$FFFF
6bc5: ff           rst  $38
6bc6: ff           rst  $38
6bc7: e1           pop  hl
6bc8: e2 e3 e4     jp   po,$E4E3
6bcb: ff           rst  $38
6bcc: ff           rst  $38
6bcd: ed           db   $ed
6bce: ff           rst  $38
6bcf: 62           ld   h,d
6bd0: 63           ld   h,e
6bd1: e9           jp   (hl)
6bd2: 40           ld   b,b
6bd3: 41           ld   b,c
6bd4: fd           db   $fd
6bd5: ff           rst  $38
6bd6: ff           rst  $38
6bd7: ff           rst  $38
6bd8: ff           rst  $38
6bd9: ff           rst  $38
6bda: d5           push de
6bdb: d6 ff        sub  $FF
6bdd: ff           rst  $38
6bde: ff           rst  $38
6bdf: ff           rst  $38
6be0: df           rst  $18
6be1: ff           rst  $38
6be2: ff           rst  $38
6be3: e5           push hl
6be4: e6 e9        and  $E9
6be6: ea ee ef     jp   pe,$EFEE
6be9: ff           rst  $38
6bea: ff           rst  $38
6beb: f3           di
6bec: f4 ff ff     call p,$FFFF
6bef: 64           ld   h,h
6bf0: e9           jp   (hl)
6bf1: d0           ret  nc
6bf2: fc d3 ff     call m,$FFD3
6bf5: ff           rst  $38
6bf6: ff           rst  $38
6bf7: ff           rst  $38
6bf8: ff           rst  $38
6bf9: d7           rst  $10
6bfa: d8           ret  c
6bfb: db dc        in   a,($DC)
6bfd: 74           ld   (hl),h
6bfe: 75           ld   (hl),l
6bff: 76           halt
6c00: 77           ld   (hl),a
6c01: 78           ld   a,b
6c02: 79           ld   a,c
6c03: 7a           ld   a,d
6c04: 7b           ld   a,e
6c05: 7c           ld   a,h
6c06: 7d           ld   a,l
6c07: 7e           ld   a,(hl)
6c08: f1           pop  af
6c09: f2 f5 f6     jp   p,$F6F5
6c0c: ff           rst  $38
6c0d: ff           rst  $38
6c0e: f9           ld   sp,hl
6c0f: e9           jp   (hl)
6c10: ff           rst  $38
6c11: ff           rst  $38
6c12: d4 ff ff     call nc,$FFFF
6c15: ff           rst  $38
6c16: ff           rst  $38
6c17: 6e           ld   l,(hl)
6c18: 6f           ld   l,a
6c19: 70           ld   (hl),b
6c1a: 71           ld   (hl),c
6c1b: 72           ld   (hl),d
6c1c: 73           ld   (hl),e
6c1d: 03           inc  bc
6c1e: 06 07        ld   b,$07
6c20: 0a           ld   a,(bc)
6c21: 0b           dec  bc
6c22: 0e 0f        ld   c,$0F
6c24: 12           ld   (de),a
6c25: 13           inc  de
6c26: 7f           ld   a,a
6c27: 80           add  a,b
6c28: 81           add  a,c
6c29: 82           add  a,d
6c2a: f7           rst  $30
6c2b: f8           ret  m
6c2c: fa fb e9     jp   m,$E9FB
6c2f: ff           rst  $38
6c30: ff           rst  $38
6c31: d5           push de
6c32: 69           ld   l,c
6c33: 6a           ld   l,d
6c34: 6b           ld   l,e
6c35: 6c           ld   l,h
6c36: 6d           ld   l,l
6c37: 14           inc  d
6c38: 15           dec  d
6c39: 18 19        jr   $6C54
6c3b: 1c           inc  e
6c3c: 1d           dec  e
6c3d: 20 21        jr   nz,$6C60
6c3f: 24           inc  h
6c40: 25           dec  h
6c41: 28 29        jr   z,$6C6C
6c43: 2c           inc  l
6c44: 2d           dec  l
6c45: 30 31        jr   nc,$6C78
6c47: 34           inc  (hl)
6c48: 83           add  a,e
6c49: 84           add  a,h
6c4a: 85           add  a,l
6c4b: ff           rst  $38
6c4c: ff           rst  $38
6c4d: e9           jp   (hl)
6c4e: 65           ld   h,l
6c4f: 66           ld   h,(hl)
6c50: 67           ld   h,a
6c51: 68           ld   l,b
6c52: 0e 0f        ld   c,$0F
6c54: 12           ld   (de),a
6c55: 13           inc  de
6c56: 16 17        ld   d,$17
6c58: 1a           ld   a,(de)
6c59: 1b           dec  de
6c5a: 1e 1f        ld   e,$1F
6c5c: 22 23 26     ld   ($2623),hl
6c5f: 27           daa
6c60: 2a 2b 2e     ld   hl,($2E2B)
6c63: 2f           cpl
6c64: 32 33 36     ld   ($3633),a
6c67: 37           scf
6c68: 3a 86 87     ld   a,($8786)
6c6b: 88           adc  a,b
6c6c: dd           db   $dd
6c6d: fe ff        cp   $FF
6c6f: fe ff        cp   $FF
6c71: fe ff        cp   $FF
6c73: fe ff        cp   $FF
6c75: fe ff        cp   $FF
6c77: fe ff        cp   $FF
6c79: fe ff        cp   $FF
6c7b: fe ff        cp   $FF
6c7d: fe ff        cp   $FF
6c7f: fe ff        cp   $FF
6c81: fe ff        cp   $FF
6c83: fe ff        cp   $FF
6c85: fe ff        cp   $FF
6c87: fe ff        cp   $FF
6c89: fe ff        cp   $FF
6c8b: 88           adc  a,b
6c8c: aa           xor  d
6c8d: ab           xor  e
6c8e: aa           xor  d
6c8f: ab           xor  e
6c90: aa           xor  d
6c91: ab           xor  e
6c92: aa           xor  d
6c93: ab           xor  e
6c94: aa           xor  d
6c95: ab           xor  e
6c96: aa           xor  d
6c97: ab           xor  e
6c98: aa           xor  d
6c99: ab           xor  e
6c9a: aa           xor  d
6c9b: ab           xor  e
6c9c: aa           xor  d
6c9d: ab           xor  e
6c9e: aa           xor  d
6c9f: ab           xor  e
6ca0: aa           xor  d
6ca1: ab           xor  e
6ca2: aa           xor  d
6ca3: ab           xor  e
6ca4: aa           xor  d
6ca5: ab           xor  e
6ca6: aa           xor  d
6ca7: ab           xor  e
6ca8: aa           xor  d
6ca9: ab           xor  e
6caa: 88           adc  a,b
6cab: 0a           ld   a,(bc)
6cac: 0a           ld   a,(bc)
6cad: 0a           ld   a,(bc)
6cae: 0a           ld   a,(bc)
6caf: 0a           ld   a,(bc)
6cb0: 0a           ld   a,(bc)
6cb1: 0a           ld   a,(bc)
6cb2: 0a           ld   a,(bc)
6cb3: 0a           ld   a,(bc)
6cb4: 0a           ld   a,(bc)
6cb5: 0a           ld   a,(bc)
6cb6: 0a           ld   a,(bc)
6cb7: 0a           ld   a,(bc)
6cb8: 0a           ld   a,(bc)
6cb9: 0a           ld   a,(bc)
6cba: 0a           ld   a,(bc)
6cbb: 08           ex   af,af'
6cbc: 08           ex   af,af'
6cbd: 08           ex   af,af'
6cbe: 08           ex   af,af'
6cbf: 08           ex   af,af'
6cc0: 08           ex   af,af'
6cc1: 08           ex   af,af'
6cc2: 08           ex   af,af'
6cc3: 08           ex   af,af'
6cc4: 08           ex   af,af'
6cc5: 08           ex   af,af'
6cc6: 08           ex   af,af'
6cc7: 08           ex   af,af'
6cc8: 08           ex   af,af'
6cc9: 88           adc  a,b
6cca: 08           ex   af,af'
6ccb: 08           ex   af,af'
6ccc: 08           ex   af,af'
6ccd: 08           ex   af,af'
6cce: 08           ex   af,af'
6ccf: 08           ex   af,af'
6cd0: 08           ex   af,af'
6cd1: 08           ex   af,af'
6cd2: 0a           ld   a,(bc)
6cd3: 0a           ld   a,(bc)
6cd4: 0a           ld   a,(bc)
6cd5: 0a           ld   a,(bc)
6cd6: 0a           ld   a,(bc)
6cd7: 0a           ld   a,(bc)
6cd8: 0a           ld   a,(bc)
6cd9: 0a           ld   a,(bc)
6cda: 08           ex   af,af'
6cdb: 08           ex   af,af'
6cdc: 08           ex   af,af'
6cdd: 08           ex   af,af'
6cde: 08           ex   af,af'
6cdf: 08           ex   af,af'
6ce0: 08           ex   af,af'
6ce1: 08           ex   af,af'
6ce2: 08           ex   af,af'
6ce3: 08           ex   af,af'
6ce4: 08           ex   af,af'
6ce5: 08           ex   af,af'
6ce6: 08           ex   af,af'
6ce7: 08           ex   af,af'
6ce8: cd 43 43     call $4343
6ceb: 43           ld   b,e
6cec: 43           ld   b,e
6ced: 43           ld   b,e
6cee: 43           ld   b,e
6cef: 43           ld   b,e
6cf0: 43           ld   b,e
6cf1: 43           ld   b,e
6cf2: 43           ld   b,e
6cf3: 43           ld   b,e
6cf4: 43           ld   b,e
6cf5: 43           ld   b,e
6cf6: 43           ld   b,e
6cf7: 43           ld   b,e
6cf8: 43           ld   b,e
6cf9: 43           ld   b,e
6cfa: 43           ld   b,e
6cfb: 43           ld   b,e
6cfc: 43           ld   b,e
6cfd: 43           ld   b,e
6cfe: 43           ld   b,e
6cff: 3f           ccf
6d00: 3f           ccf
6d01: 3f           ccf
6d02: 3f           ccf
6d03: 3f           ccf
6d04: 3f           ccf
6d05: 3f           ccf
6d06: 3f           ccf
6d07: cd 44 44     call $4444
6d0a: 44           ld   b,h
6d0b: 44           ld   b,h
6d0c: 44           ld   b,h
6d0d: 44           ld   b,h
6d0e: 44           ld   b,h
6d0f: 44           ld   b,h
6d10: 44           ld   b,h
6d11: 44           ld   b,h
6d12: 44           ld   b,h
6d13: 44           ld   b,h
6d14: 44           ld   b,h
6d15: 44           ld   b,h
6d16: 44           ld   b,h
6d17: 44           ld   b,h
6d18: 44           ld   b,h
6d19: 40           ld   b,b
6d1a: 40           ld   b,b
6d1b: 40           ld   b,b
6d1c: 40           ld   b,b
6d1d: 42           ld   b,d
6d1e: 3f           ccf
6d1f: 3f           ccf
6d20: 3f           ccf
6d21: 3f           ccf
6d22: 3f           ccf
6d23: 3f           ccf
6d24: 3f           ccf
6d25: 3f           ccf
6d26: f8           ret  m
6d27: 0a           ld   a,(bc)
6d28: 10 11        djnz $6D3B
6d2a: 12           ld   (de),a
6d2b: 13           inc  de
6d2c: 1a           ld   a,(de)
6d2d: 0a           ld   a,(bc)
6d2e: 1b           dec  de
6d2f: 1c           inc  e
6d30: 0a           ld   a,(bc)
6d31: 0a           ld   a,(bc)
6d32: 23           inc  hl
6d33: 24           inc  h
6d34: 27           daa
6d35: 28 0a        jr   z,$6D41
6d37: 0a           ld   a,(bc)
6d38: 0a           ld   a,(bc)
6d39: 0a           ld   a,(bc)
6d3a: 0a           ld   a,(bc)
6d3b: fb           ei
6d3c: 03           inc  bc
6d3d: 03           inc  bc
6d3e: 03           inc  bc
6d3f: 03           inc  bc
6d40: 03           inc  bc
6d41: 03           inc  bc
6d42: 03           inc  bc
6d43: 03           inc  bc
6d44: 03           inc  bc
6d45: f8           ret  m
6d46: 14           inc  d
6d47: 15           dec  d
6d48: 16 17        ld   d,$17
6d4a: 0a           ld   a,(bc)
6d4b: 0a           ld   a,(bc)
6d4c: 0a           ld   a,(bc)
6d4d: 1e 1f        ld   e,$1F
6d4f: 20 1d        jr   nz,$6D6E
6d51: 25           dec  h
6d52: 0a           ld   a,(bc)
6d53: 0a           ld   a,(bc)
6d54: 0a           ld   a,(bc)
6d55: 0a           ld   a,(bc)
6d56: 0a           ld   a,(bc)
6d57: 0a           ld   a,(bc)
6d58: 0a           ld   a,(bc)
6d59: 0a           ld   a,(bc)
6d5a: fb           ei
6d5b: 03           inc  bc
6d5c: 03           inc  bc
6d5d: 03           inc  bc
6d5e: 03           inc  bc
6d5f: 03           inc  bc
6d60: 03           inc  bc
6d61: 03           inc  bc
6d62: 03           inc  bc
6d63: 03           inc  bc
6d64: f8           ret  m
6d65: 0a           ld   a,(bc)
6d66: 18 19        jr   $6D81
6d68: 0a           ld   a,(bc)
6d69: 0a           ld   a,(bc)
6d6a: 0a           ld   a,(bc)
6d6b: 0a           ld   a,(bc)
6d6c: 0a           ld   a,(bc)
6d6d: 21 22 0a     ld   hl,$0A22
6d70: 0a           ld   a,(bc)
6d71: 26 29        ld   h,$29
6d73: 2a 0a 0a     ld   hl,($0A0A)
6d76: 0a           ld   a,(bc)
6d77: 0a           ld   a,(bc)
6d78: 0a           ld   a,(bc)
6d79: fb           ei
6d7a: 03           inc  bc
6d7b: 03           inc  bc
6d7c: 03           inc  bc
6d7d: 03           inc  bc
6d7e: 03           inc  bc
6d7f: 03           inc  bc
6d80: 03           inc  bc
6d81: 03           inc  bc
6d82: 03           inc  bc
6d83: 9d           sbc  a,l
6d84: a0           and  b
6d85: a1           and  c
6d86: a2           and  d
6d87: a3           and  e
6d88: 9f           sbc  a,a
6d89: 9f           sbc  a,a
6d8a: 9f           sbc  a,a
6d8b: 9f           sbc  a,a
6d8c: 9f           sbc  a,a
6d8d: 9f           sbc  a,a
6d8e: 9f           sbc  a,a
6d8f: 9f           sbc  a,a
6d90: 9f           sbc  a,a
6d91: 9f           sbc  a,a
6d92: 9f           sbc  a,a
6d93: 9f           sbc  a,a
6d94: 9f           sbc  a,a
6d95: 9f           sbc  a,a
6d96: 9f           sbc  a,a
6d97: 9f           sbc  a,a
6d98: 9f           sbc  a,a
6d99: 9f           sbc  a,a
6d9a: 9f           sbc  a,a
6d9b: 9f           sbc  a,a
6d9c: 9f           sbc  a,a
6d9d: 9f           sbc  a,a
6d9e: 9f           sbc  a,a
6d9f: 9f           sbc  a,a
6da0: af           xor  a
6da1: 3f           ccf
6da2: 9d           sbc  a,l
6da3: 3f           ccf
6da4: 3f           ccf
6da5: 3f           ccf
6da6: 3f           ccf
6da7: a4           and  h
6da8: 9f           sbc  a,a
6da9: 9f           sbc  a,a
6daa: 9f           sbc  a,a
6dab: 9f           sbc  a,a
6dac: 9f           sbc  a,a
6dad: 9f           sbc  a,a
6dae: 9f           sbc  a,a
6daf: 9f           sbc  a,a
6db0: 9f           sbc  a,a
6db1: 9f           sbc  a,a
6db2: 9f           sbc  a,a
6db3: 9f           sbc  a,a
6db4: 9f           sbc  a,a
6db5: 9f           sbc  a,a
6db6: 9f           sbc  a,a
6db7: 9f           sbc  a,a
6db8: 9f           sbc  a,a
6db9: 9f           sbc  a,a
6dba: 9f           sbc  a,a
6dbb: 9f           sbc  a,a
6dbc: 9f           sbc  a,a
6dbd: 9f           sbc  a,a
6dbe: aa           xor  d
6dbf: 3f           ccf
6dc0: 3f           ccf
6dc1: 9d           sbc  a,l
6dc2: 3f           ccf
6dc3: 3f           ccf
6dc4: 3f           ccf
6dc5: 3f           ccf
6dc6: 3f           ccf
6dc7: a5           and  l
6dc8: 9f           sbc  a,a
6dc9: 9f           sbc  a,a
6dca: 9f           sbc  a,a
6dcb: 9f           sbc  a,a
6dcc: 9f           sbc  a,a
6dcd: 9f           sbc  a,a
6dce: 9f           sbc  a,a
6dcf: 9f           sbc  a,a
6dd0: 9f           sbc  a,a
6dd1: 9f           sbc  a,a
6dd2: 9f           sbc  a,a
6dd3: 9f           sbc  a,a
6dd4: 9f           sbc  a,a
6dd5: 9f           sbc  a,a
6dd6: 9f           sbc  a,a
6dd7: 9f           sbc  a,a
6dd8: 9f           sbc  a,a
6dd9: 9f           sbc  a,a
6dda: 9f           sbc  a,a
6ddb: 9f           sbc  a,a
6ddc: af           xor  a
6ddd: 3f           ccf
6dde: 3f           ccf
6ddf: 3f           ccf
6de0: 9d           sbc  a,l
6de1: 3f           ccf
6de2: 3f           ccf
6de3: 3f           ccf
6de4: 3f           ccf
6de5: 3f           ccf
6de6: 3f           ccf
6de7: a6           and  (hl)
6de8: a7           and  a
6de9: 9f           sbc  a,a
6dea: 9f           sbc  a,a
6deb: 9f           sbc  a,a
6dec: 9f           sbc  a,a
6ded: 9f           sbc  a,a
6dee: 9f           sbc  a,a
6def: 9f           sbc  a,a
6df0: 9f           sbc  a,a
6df1: 9f           sbc  a,a
6df2: 9f           sbc  a,a
6df3: 9f           sbc  a,a
6df4: 9f           sbc  a,a
6df5: 9f           sbc  a,a
6df6: 9f           sbc  a,a
6df7: ab           xor  e
6df8: ac           xor  h
6df9: ad           xor  l
6dfa: ae           xor  (hl)
6dfb: 3f           ccf
6dfc: 3f           ccf
6dfd: 3f           ccf
6dfe: 3f           ccf
6dff: 9d           sbc  a,l
6e00: 3f           ccf
6e01: 3f           ccf
6e02: 3f           ccf
6e03: 3f           ccf
6e04: 3f           ccf
6e05: 3f           ccf
6e06: 3f           ccf
6e07: 3f           ccf
6e08: a0           and  b
6e09: a1           and  c
6e0a: a2           and  d
6e0b: a3           and  e
6e0c: a8           xor  b
6e0d: a9           xor  c
6e0e: a8           xor  b
6e0f: a9           xor  c
6e10: 9f           sbc  a,a
6e11: 9f           sbc  a,a
6e12: 9f           sbc  a,a
6e13: 9f           sbc  a,a
6e14: 9f           sbc  a,a
6e15: af           xor  a
6e16: 3f           ccf
6e17: 3f           ccf
6e18: 3f           ccf
6e19: 3f           ccf
6e1a: 3f           ccf
6e1b: 3f           ccf
6e1c: 3f           ccf
6e1d: 3f           ccf
6e1e: 9d           sbc  a,l
6e1f: 3f           ccf
6e20: 3f           ccf
6e21: 3f           ccf
6e22: 3f           ccf
6e23: 3f           ccf
6e24: 3f           ccf
6e25: 3f           ccf
6e26: 3f           ccf
6e27: 3f           ccf
6e28: 3f           ccf
6e29: 3f           ccf
6e2a: 3f           ccf
6e2b: 3f           ccf
6e2c: 3f           ccf
6e2d: 3f           ccf
6e2e: 3f           ccf
6e2f: a6           and  (hl)
6e30: a7           and  a
6e31: a8           xor  b
6e32: a9           xor  c
6e33: aa           xor  d
6e34: 3f           ccf
6e35: 3f           ccf
6e36: 3f           ccf
6e37: 3f           ccf
6e38: 3f           ccf
6e39: 3f           ccf
6e3a: 3f           ccf
6e3b: 3f           ccf
6e3c: 3f           ccf
6e3d: ad           xor  l
6e3e: b0           or   b
6e3f: b0           or   b
6e40: b0           or   b
6e41: b0           or   b
6e42: b0           or   b
6e43: b0           or   b
6e44: b0           or   b
6e45: b0           or   b
6e46: b0           or   b
6e47: b0           or   b
6e48: b0           or   b
6e49: b0           or   b
6e4a: b0           or   b
6e4b: b0           or   b
6e4c: b0           or   b
6e4d: b0           or   b
6e4e: b0           or   b
6e4f: b0           or   b
6e50: b0           or   b
6e51: b0           or   b
6e52: b0           or   b
6e53: b0           or   b
6e54: b0           or   b
6e55: b0           or   b
6e56: b0           or   b
6e57: b0           or   b
6e58: b0           or   b
6e59: b0           or   b
6e5a: b0           or   b
6e5b: b0           or   b
6e5c: ab           xor  e
6e5d: 18 19        jr   $6E78
6e5f: 3e 3f        ld   a,$3F
6e61: 40           ld   b,b
6e62: 41           ld   b,c
6e63: 42           ld   b,d
6e64: 43           ld   b,e
6e65: 44           ld   b,h
6e66: 45           ld   b,l
6e67: 46           ld   b,(hl)
6e68: 47           ld   b,a
6e69: 7d           ld   a,l
6e6a: 7e           ld   a,(hl)
6e6b: f0           ret  p
6e6c: f0           ret  p
6e6d: f0           ret  p
6e6e: 64           ld   h,h
6e6f: 66           ld   h,(hl)
6e70: 01 04 05     ld   bc,$0504
6e73: 08           ex   af,af'
6e74: 09           add  hl,bc
6e75: 0c           inc  c
6e76: 0d           dec  c
6e77: 10 11        djnz $6E8A
6e79: 14           inc  d
6e7a: 15           dec  d
6e7b: ab           xor  e
6e7c: 56           ld   d,(hl)
6e7d: 57           ld   d,a
6e7e: 60           ld   h,b
6e7f: 61           ld   h,c
6e80: 62           ld   h,d
6e81: 63           ld   h,e
6e82: 62           ld   h,d
6e83: 63           ld   h,e
6e84: 60           ld   h,b
6e85: 61           ld   h,c
6e86: 62           ld   h,d
6e87: 61           ld   h,c
6e88: 77           ld   (hl),a
6e89: f0           ret  p
6e8a: f0           ret  p
6e8b: f0           ret  p
6e8c: f0           ret  p
6e8d: 65           ld   h,l
6e8e: 67           ld   h,a
6e8f: 03           inc  bc
6e90: 06 07        ld   b,$07
6e92: 0a           ld   a,(bc)
6e93: 0b           dec  bc
6e94: 0e 0f        ld   c,$0F
6e96: 12           ld   (de),a
6e97: 13           inc  de
6e98: 16 17        ld   d,$17
6e9a: ab           xor  e
6e9b: 58           ld   e,b
6e9c: 59           ld   e,c
6e9d: f0           ret  p
6e9e: f0           ret  p
6e9f: f0           ret  p
6ea0: f0           ret  p
6ea1: f0           ret  p
6ea2: f0           ret  p
6ea3: f0           ret  p
6ea4: f0           ret  p
6ea5: f0           ret  p
6ea6: f0           ret  p
6ea7: f0           ret  p
6ea8: f0           ret  p
6ea9: f0           ret  p
6eaa: f0           ret  p
6eab: f0           ret  p
6eac: f0           ret  p
6ead: 68           ld   l,b
6eae: 0d           dec  c
6eaf: 10 11        djnz $6EC2
6eb1: 14           inc  d
6eb2: 15           dec  d
6eb3: 18 19        jr   $6ECE
6eb5: 1c           inc  e
6eb6: 1d           dec  e
6eb7: 20 21        jr   nz,$6EDA
6eb9: ab           xor  e
6eba: 5a           ld   e,d
6ebb: 5b           ld   e,e
6ebc: f0           ret  p
6ebd: f0           ret  p
6ebe: f0           ret  p
6ebf: f0           ret  p
6ec0: f0           ret  p
6ec1: f0           ret  p
6ec2: f0           ret  p
6ec3: f0           ret  p
6ec4: f0           ret  p
6ec5: f0           ret  p
6ec6: f0           ret  p
6ec7: f0           ret  p
6ec8: f0           ret  p
6ec9: f0           ret  p
6eca: f0           ret  p
6ecb: f0           ret  p
6ecc: 69           ld   l,c
6ecd: 0f           rrca
6ece: 12           ld   (de),a
6ecf: 13           inc  de
6ed0: 16 17        ld   d,$17
6ed2: 1a           ld   a,(de)
6ed3: 1b           dec  de
6ed4: 1e 1f        ld   e,$1F
6ed6: 22 23 ab     ld   ($AB23),hl
6ed9: 5c           ld   e,h
6eda: 5d           ld   e,l
6edb: f0           ret  p
6edc: f0           ret  p
6edd: f0           ret  p
6ede: f0           ret  p
6edf: f0           ret  p
6ee0: f0           ret  p
6ee1: f0           ret  p
6ee2: f0           ret  p
6ee3: f0           ret  p
6ee4: f0           ret  p
6ee5: f0           ret  p
6ee6: f0           ret  p
6ee7: f0           ret  p
6ee8: f0           ret  p
6ee9: f0           ret  p
6eea: f0           ret  p
6eeb: 6a           ld   l,d
6eec: 21 24 25     ld   hl,$2524
6eef: 28 29        jr   z,$6F1A
6ef1: 2c           inc  l
6ef2: 2d           dec  l
6ef3: 00           nop
6ef4: 01 04 05     ld   bc,$0504
6ef7: ab           xor  e
6ef8: 5e           ld   e,(hl)
6ef9: 5f           ld   e,a
6efa: f0           ret  p
6efb: f0           ret  p
6efc: f0           ret  p
6efd: f0           ret  p
6efe: f0           ret  p
6eff: f0           ret  p
6f00: f0           ret  p
6f01: f0           ret  p
6f02: f0           ret  p
6f03: f0           ret  p
6f04: f0           ret  p
6f05: f0           ret  p
6f06: f0           ret  p
6f07: f0           ret  p
6f08: f0           ret  p
6f09: f0           ret  p
6f0a: 6b           ld   l,e
6f0b: 23           inc  hl
6f0c: 26 27        ld   h,$27
6f0e: 2a 2b 2e     ld   hl,($2E2B)
6f11: 2f           cpl
6f12: 02           ld   (bc),a
6f13: 03           inc  bc
6f14: 06 07        ld   b,$07
6f16: ab           xor  e
6f17: 08           ex   af,af'
6f18: 7f           ld   a,a
6f19: 80           add  a,b
6f1a: 81           add  a,c
6f1b: 82           add  a,d
6f1c: 83           add  a,e
6f1d: 84           add  a,h
6f1e: 85           add  a,l
6f1f: 86           add  a,(hl)
6f20: 87           add  a,a
6f21: f0           ret  p
6f22: f0           ret  p
6f23: f0           ret  p
6f24: f0           ret  p
6f25: f0           ret  p
6f26: f0           ret  p
6f27: f0           ret  p
6f28: f0           ret  p
6f29: 6c           ld   l,h
6f2a: 05           dec  b
6f2b: 08           ex   af,af'
6f2c: 09           add  hl,bc
6f2d: 0c           inc  c
6f2e: 0d           dec  c
6f2f: 10 11        djnz $6F42
6f31: 14           inc  d
6f32: 15           dec  d
6f33: 18 19        jr   $6F4E
6f35: ab           xor  e
6f36: 0a           ld   a,(bc)
6f37: 0b           dec  bc
6f38: 0e 0f        ld   c,$0F
6f3a: 12           ld   (de),a
6f3b: 13           inc  de
6f3c: 16 17        ld   d,$17
6f3e: 1a           ld   a,(de)
6f3f: 1b           dec  de
6f40: 88           adc  a,b
6f41: 89           adc  a,c
6f42: f0           ret  p
6f43: f0           ret  p
6f44: f0           ret  p
6f45: f0           ret  p
6f46: f0           ret  p
6f47: f0           ret  p
6f48: 6d           ld   l,l
6f49: 07           rlca
6f4a: 0a           ld   a,(bc)
6f4b: 0b           dec  bc
6f4c: 0e 0f        ld   c,$0F
6f4e: 12           ld   (de),a
6f4f: 13           inc  de
6f50: 16 17        ld   d,$17
6f52: 1a           ld   a,(de)
6f53: 1b           dec  de
6f54: ab           xor  e
6f55: 04           inc  b
6f56: 05           dec  b
6f57: 08           ex   af,af'
6f58: 09           add  hl,bc
6f59: 0c           inc  c
6f5a: 0d           dec  c
6f5b: 10 11        djnz $6F6E
6f5d: 14           inc  d
6f5e: 15           dec  d
6f5f: 18 8a        jr   $6EEB
6f61: 8b           adc  a,e
6f62: f0           ret  p
6f63: f0           ret  p
6f64: f0           ret  p
6f65: f0           ret  p
6f66: f0           ret  p
6f67: f0           ret  p
6f68: 6e           ld   l,(hl)
6f69: f4 6f 70     call p,$706F
6f6c: 71           ld   (hl),c
6f6d: 24           inc  h
6f6e: 25           dec  h
6f6f: 28 29        jr   z,$6F9A
6f71: 2c           inc  l
6f72: 2d           dec  l
6f73: ab           xor  e
6f74: 06 07        ld   b,$07
6f76: 0a           ld   a,(bc)
6f77: 0b           dec  bc
6f78: 0e 0f        ld   c,$0F
6f7a: 12           ld   (de),a
6f7b: 13           inc  de
6f7c: 8c           adc  a,h
6f7d: 8d           adc  a,l
6f7e: 8e           adc  a,(hl)
6f7f: 8f           adc  a,a
6f80: f0           ret  p
6f81: f0           ret  p
6f82: f0           ret  p
6f83: f0           ret  p
6f84: f0           ret  p
6f85: f0           ret  p
6f86: f0           ret  p
6f87: f0           ret  p
6f88: f0           ret  p
6f89: 72           ld   (hl),d
6f8a: 73           ld   (hl),e
6f8b: 74           ld   (hl),h
6f8c: 75           ld   (hl),l
6f8d: 76           halt
6f8e: 78           ld   a,b
6f8f: 79           ld   a,c
6f90: 2e 2f        ld   l,$2F
6f92: ab           xor  e
6f93: 30 31        jr   nc,$6FC6
6f95: 34           inc  (hl)
6f96: 35           dec  (hl)
6f97: 38 39        jr   c,$6FD2
6f99: 90           sub  b
6f9a: 91           sub  c
6f9b: 92           sub  d
6f9c: 93           sub  e
6f9d: f0           ret  p
6f9e: f0           ret  p
6f9f: f0           ret  p
6fa0: f0           ret  p
6fa1: f0           ret  p
6fa2: f0           ret  p
6fa3: f0           ret  p
6fa4: f0           ret  p
6fa5: f0           ret  p
6fa6: f0           ret  p
6fa7: f0           ret  p
6fa8: f0           ret  p
6fa9: f0           ret  p
6faa: f0           ret  p
6fab: f0           ret  p
6fac: f0           ret  p
6fad: f0           ret  p
6fae: 7a           ld   a,d
6faf: 7b           ld   a,e
6fb0: f5           push af
6fb1: ab           xor  e
6fb2: c6 c7        add  a,$C7
6fb4: c8           ret  z
6fb5: c9           ret
6fb6: ca cb cc     jp   z,$CCCB
6fb9: cd f0 f0     call $F0F0
6fbc: f0           ret  p
6fbd: f0           ret  p
6fbe: f0           ret  p
6fbf: f0           ret  p
6fc0: f0           ret  p
6fc1: f0           ret  p
6fc2: f0           ret  p
6fc3: f0           ret  p
6fc4: f0           ret  p
6fc5: f0           ret  p
6fc6: b0           or   b
6fc7: b1           or   c
6fc8: b2           or   d
6fc9: b3           or   e
6fca: b4           or   h
6fcb: b1           or   c
6fcc: b2           or   d
6fcd: b3           or   e
6fce: b4           or   h
6fcf: b5           or   l
6fd0: ab           xor  e
6fd1: 1c           inc  e
6fd2: 1d           dec  e
6fd3: 20 21        jr   nz,$6FF6
6fd5: 24           inc  h
6fd6: 25           dec  h
6fd7: 28 29        jr   z,$7002
6fd9: c0           ret  nz
6fda: c1           pop  bc
6fdb: c2 cd f0     jp   nz,$F0CD
6fde: f0           ret  p
6fdf: f0           ret  p
6fe0: f0           ret  p
6fe1: f0           ret  p
6fe2: f0           ret  p
6fe3: b0           or   b
6fe4: f6 08        or   $08
6fe6: 09           add  hl,bc
6fe7: 0c           inc  c
6fe8: 0d           dec  c
6fe9: 10 11        djnz $6FFC
6feb: 14           inc  d
6fec: 15           dec  d
6fed: 18 19        jr   $7008
6fef: ab           xor  e
6ff0: 1e 1f        ld   e,$1F
6ff2: 22 23 26     ld   ($2623),hl
6ff5: 27           daa
6ff6: 2a 2b 2e     ld   hl,($2E2B)
6ff9: 2f           cpl
6ffa: 32 33 ce     ld   ($CE33),a
6ffd: cf           rst  $08
6ffe: f0           ret  p
6fff: f0           ret  p
7000: f0           ret  p
7001: d0           ret  nc
7002: 06 07        ld   b,$07
7004: 0a           ld   a,(bc)
7005: 0b           dec  bc
7006: 0e 0f        ld   c,$0F
7008: 12           ld   (de),a
7009: 13           inc  de
700a: 16 17        ld   d,$17
700c: 1a           ld   a,(de)
700d: 1b           dec  de
700e: eb           ex   de,hl
700f: f8           ret  m
7010: fb           ei
7011: 00           nop
7012: 01 3c 3d     ld   bc,$3D3C
7015: 3e 3f        ld   a,$3F
7017: 40           ld   b,b
7018: 41           ld   b,c
7019: 42           ld   b,d
701a: 43           ld   b,e
701b: 44           ld   b,h
701c: 45           ld   b,l
701d: 46           ld   b,(hl)
701e: 47           ld   b,a
701f: 48           ld   c,b
7020: 49           ld   c,c
7021: 4a           ld   c,d
7022: 4b           ld   c,e
7023: 4c           ld   c,h
7024: 4d           ld   c,l
7025: 4e           ld   c,(hl)
7026: 4f           ld   c,a
7027: 50           ld   d,b
7028: 51           ld   d,c
7029: 52           ld   d,d
702a: 53           ld   d,e
702b: 54           ld   d,h
702c: 55           ld   d,l
702d: eb           ex   de,hl
702e: a4           and  h
702f: a5           and  l
7030: a8           xor  b
7031: a9           xor  c
7032: ac           xor  h
7033: ad           xor  l
7034: 60           ld   h,b
7035: 61           ld   h,c
7036: 60           ld   h,b
7037: 61           ld   h,c
7038: 62           ld   h,d
7039: 63           ld   h,e
703a: 62           ld   h,d
703b: 63           ld   h,e
703c: 60           ld   h,b
703d: 61           ld   h,c
703e: 62           ld   h,d
703f: 63           ld   h,e
7040: 60           ld   h,b
7041: 61           ld   h,c
7042: 60           ld   h,b
7043: 61           ld   h,c
7044: 62           ld   h,d
7045: 63           ld   h,e
7046: 60           ld   h,b
7047: 61           ld   h,c
7048: 60           ld   h,b
7049: 61           ld   h,c
704a: 62           ld   h,d
704b: 63           ld   h,e
704c: eb           ex   de,hl
704d: a6           and  (hl)
704e: a7           and  a
704f: aa           xor  d
7050: ab           xor  e
7051: ae           xor  (hl)
7052: af           xor  a
7053: f0           ret  p
7054: f0           ret  p
7055: f0           ret  p
7056: f0           ret  p
7057: f0           ret  p
7058: f0           ret  p
7059: f0           ret  p
705a: f0           ret  p
705b: f0           ret  p
705c: f0           ret  p
705d: f0           ret  p
705e: f0           ret  p
705f: f0           ret  p
7060: f0           ret  p
7061: f0           ret  p
7062: f0           ret  p
7063: f0           ret  p
7064: f0           ret  p
7065: f0           ret  p
7066: f0           ret  p
7067: f0           ret  p
7068: f0           ret  p
7069: f0           ret  p
706a: f0           ret  p
706b: eb           ex   de,hl
706c: f0           ret  p
706d: f0           ret  p
706e: f0           ret  p
706f: f0           ret  p
7070: f0           ret  p
7071: f0           ret  p
7072: f0           ret  p
7073: b7           or   a
7074: b8           cp   b
7075: b9           cp   c
7076: ba           cp   d
7077: bb           cp   e
7078: bc           cp   h
7079: bd           cp   l
707a: be           cp   (hl)
707b: bf           cp   a
707c: c0           ret  nz
707d: c1           pop  bc
707e: c2 c3 c4     jp   nz,$C4C3
7081: f0           ret  p
7082: f0           ret  p
7083: f0           ret  p
7084: f0           ret  p
7085: f0           ret  p
7086: f0           ret  p
7087: f0           ret  p
7088: f0           ret  p
7089: f0           ret  p
708a: eb           ex   de,hl
708b: b0           or   b
708c: b1           or   c
708d: b2           or   d
708e: b3           or   e
708f: b4           or   h
7090: b5           or   l
7091: b6           or   (hl)
7092: 13           inc  de
7093: 16 17        ld   d,$17
7095: 1a           ld   a,(de)
7096: 1b           dec  de
7097: 1e 1f        ld   e,$1F
7099: 22 23 26     ld   ($2623),hl
709c: 27           daa
709d: 2a 2b 2e     ld   hl,($2E2B)
70a0: c5           push bc
70a1: c6 c7        add  a,$C7
70a3: c8           ret  z
70a4: c9           ret
70a5: ca cb cc     jp   z,$CCCB
70a8: cd ed c9     call $C9ED
70ab: d1           pop  de
70ac: d2 d4 c9     jp   nc,$C9D4
70af: c9           ret
70b0: c9           ret
70b1: c9           ret
70b2: df           rst  $18
70b3: ca c9 c9     jp   z,$C9C9
70b6: c9           ret
70b7: e1           pop  hl
70b8: e2 e7 c9     jp   po,$C9E7
70bb: c9           ret
70bc: c9           ret
70bd: ed           db   $ed
70be: ee c9        xor  $C9
70c0: c9           ret
70c1: f8           ret  m
70c2: f9           ld   sp,hl
70c3: fa cb c9     jp   m,$C9CB
70c6: c9           ret
70c7: c9           ret
70c8: ed           db   $ed
70c9: d0           ret  nc
70ca: d3 c9        out  ($C9),a
70cc: d5           push de
70cd: d8           ret  c
70ce: d9           exx
70cf: da db dc     jp   c,$DCDB
70d2: e0           ret  po
70d3: c9           ret
70d4: c9           ret
70d5: e3           ex   (sp),hl
70d6: e4 c9 e8     call po,$E8C9
70d9: e9           jp   (hl)
70da: c9           ret
70db: c9           ret
70dc: ef           rst  $28
70dd: c9           ret
70de: f1           pop  af
70df: f4 f5 c9     call p,$C9F5
70e2: fb           ei
70e3: c9           ret
70e4: c9           ret
70e5: c9           ret
70e6: cf           rst  $08
70e7: ed           db   $ed
70e8: c9           ret
70e9: c9           ret
70ea: d7           rst  $10
70eb: d6 c9        sub  $C9
70ed: c9           ret
70ee: c9           ret
70ef: dd           db   $dd
70f0: de c9        sbc  a,$C9
70f2: c9           ret
70f3: c9           ret
70f4: c9           ret
70f5: e5           push hl
70f6: e6 c9        and  $C9
70f8: ea eb ec     jp   pe,$ECEB
70fb: f0           ret  p
70fc: f2 f3 f6     jp   p,$F6F3
70ff: f7           rst  $30
7100: fc fd cc     call m,$CCFD
7103: cd ce c9     call $C9CE
7106: dd           db   $dd
7107: 10 11        djnz $711A
7109: 00           nop
710a: 01 04 05     ld   bc,$0504
710d: 08           ex   af,af'
710e: 09           add  hl,bc
710f: 28 29        jr   z,$713A
7111: 14           inc  d
7112: 15           dec  d
7113: 18 19        jr   $712E
7115: 1c           inc  e
7116: 1d           dec  e
7117: 20 21        jr   nz,$713A
7119: 1c           inc  e
711a: 1d           dec  e
711b: 20 21        jr   nz,$713E
711d: 1c           inc  e
711e: 1d           dec  e
711f: 20 21        jr   nz,$7142
7121: 1c           inc  e
7122: 1d           dec  e
7123: 20 21        jr   nz,$7146
7125: dd           db   $dd
7126: 12           ld   (de),a
7127: 13           inc  de
7128: 02           ld   (bc),a
7129: 03           inc  bc
712a: 06 07        ld   b,$07
712c: 0a           ld   a,(bc)
712d: 2c           inc  l
712e: 2a 2b 16     ld   hl,($162B)
7131: 17           rla
7132: 1a           ld   a,(de)
7133: 1b           dec  de
7134: 1e 1f        ld   e,$1F
7136: 22 23 1e     ld   ($1E23),hl
7139: 1f           rra
713a: 22 23 1e     ld   ($1E23),hl
713d: 1f           rra
713e: 22 23 1e     ld   ($1E23),hl
7141: 1f           rra
7142: 22 23 dd     ld   ($DD23),hl
7145: 08           ex   af,af'
7146: 09           add  hl,bc
7147: 0c           inc  c
7148: 0d           dec  c
7149: 10 11        djnz $715C
714b: 00           nop
714c: 2d           dec  l
714d: 2e ff        ld   l,$FF
714f: fe ff        cp   $FF
7151: fe ff        cp   $FF
7153: fe ff        cp   $FF
7155: fe ff        cp   $FF
7157: fe ff        cp   $FF
7159: fe ff        cp   $FF
715b: fe ff        cp   $FF
715d: fe ff        cp   $FF
715f: fe ff        cp   $FF
7161: fe ff        cp   $FF
7163: dd           db   $dd
7164: 0a           ld   a,(bc)
7165: 0b           dec  bc
7166: 0e 0f        ld   c,$0F
7168: 12           ld   (de),a
7169: 13           inc  de
716a: 02           ld   (bc),a
716b: 2f           cpl
716c: 30 ff        jr   nc,$716D
716e: fe ff        cp   $FF
7170: fe ff        cp   $FF
7172: fe ff        cp   $FF
7174: fe ff        cp   $FF
7176: fe ff        cp   $FF
7178: fe ff        cp   $FF
717a: fe ff        cp   $FF
717c: fe ff        cp   $FF
717e: fe ff        cp   $FF
7180: fe ff        cp   $FF
7182: dd           db   $dd
7183: 04           inc  b
7184: 05           dec  b
7185: 08           ex   af,af'
7186: 09           add  hl,bc
7187: 0c           inc  c
7188: 0d           dec  c
7189: 10 31        djnz $71BC
718b: 32 ff fe     ld   ($FEFF),a
718e: ff           rst  $38
718f: fe ff        cp   $FF
7191: fe ff        cp   $FF
7193: fe ff        cp   $FF
7195: fe ff        cp   $FF
7197: fe ff        cp   $FF
7199: fe ff        cp   $FF
719b: fe ff        cp   $FF
719d: fe ff        cp   $FF
719f: fe ff        cp   $FF
71a1: dd           db   $dd
71a2: 06 07        ld   b,$07
71a4: 0a           ld   a,(bc)
71a5: 0b           dec  bc
71a6: 0e 0f        ld   c,$0F
71a8: 12           ld   (de),a
71a9: 33           inc  sp
71aa: 34           inc  (hl)
71ab: ff           rst  $38
71ac: fe ff        cp   $FF
71ae: fe ff        cp   $FF
71b0: fe ff        cp   $FF
71b2: fe ff        cp   $FF
71b4: fe ff        cp   $FF
71b6: fe ff        cp   $FF
71b8: fe ff        cp   $FF
71ba: fe ff        cp   $FF
71bc: fe ff        cp   $FF
71be: fe ff        cp   $FF
71c0: ed           db   $ed
71c1: 00           nop
71c2: 01 04 05     ld   bc,$0504
71c5: 08           ex   af,af'
71c6: 09           add  hl,bc
71c7: 0c           inc  c
71c8: 0d           dec  c
71c9: 40           ld   b,b
71ca: 4b           ld   c,e
71cb: c9           ret
71cc: c9           ret
71cd: c9           ret
71ce: e1           pop  hl
71cf: e2 e7 c9     jp   po,$C9E7
71d2: 3f           ccf
71d3: 04           inc  b
71d4: 05           dec  b
71d5: 08           ex   af,af'
71d6: 09           add  hl,bc
71d7: 0c           inc  c
71d8: 0d           dec  c
71d9: 10 11        djnz $71EC
71db: 14           inc  d
71dc: 15           dec  d
71dd: 18 19        jr   $71F8
71df: ed           db   $ed
71e0: 02           ld   (bc),a
71e1: 03           inc  bc
71e2: 06 07        ld   b,$07
71e4: 0a           ld   a,(bc)
71e5: 0b           dec  bc
71e6: 0e 0f        ld   c,$0F
71e8: 41           ld   b,c
71e9: 4c           ld   c,h
71ea: c9           ret
71eb: c9           ret
71ec: e3           ex   (sp),hl
71ed: e4 c9 e8     call po,$E8C9
71f0: e9           jp   (hl)
71f1: 44           ld   b,h
71f2: 06 07        ld   b,$07
71f4: 0a           ld   a,(bc)
71f5: 0b           dec  bc
71f6: 0e 0f        ld   c,$0F
71f8: 12           ld   (de),a
71f9: 13           inc  de
71fa: 16 17        ld   d,$17
71fc: 1a           ld   a,(de)
71fd: 1b           dec  de
71fe: ed           db   $ed
71ff: 04           inc  b
7200: 05           dec  b
7201: 08           ex   af,af'
7202: 09           add  hl,bc
7203: 0c           inc  c
7204: 0d           dec  c
7205: 10 11        djnz $7218
7207: 42           ld   b,d
7208: 4d           ld   c,l
7209: c9           ret
720a: c9           ret
720b: c9           ret
720c: e5           push hl
720d: e6 c9        and  $C9
720f: ea 47 08     jp   pe,$0847
7212: 09           add  hl,bc
7213: 0c           inc  c
7214: 0d           dec  c
7215: 10 11        djnz $7228
7217: 00           nop
7218: 01 04 05     ld   bc,$0504
721b: 08           ex   af,af'
721c: 09           add  hl,bc
721d: ed           db   $ed
721e: 06 07        ld   b,$07
7220: 0a           ld   a,(bc)
7221: 0b           dec  bc
7222: 0e 0f        ld   c,$0F
7224: 12           ld   (de),a
7225: 13           inc  de
7226: 43           ld   b,e
7227: 4e           ld   c,(hl)
7228: c9           ret
7229: f8           ret  m
722a: f9           ld   sp,hl
722b: fa cb c9     jp   m,$C9CB
722e: c9           ret
722f: 48           ld   c,b
7230: 0a           ld   a,(bc)
7231: 0b           dec  bc
7232: 0e 0f        ld   c,$0F
7234: 12           ld   (de),a
7235: 13           inc  de
7236: 02           ld   (bc),a
7237: 03           inc  bc
7238: 06 07        ld   b,$07
723a: 0a           ld   a,(bc)
723b: 0b           dec  bc
723c: ed           db   $ed
723d: 10 11        djnz $7250
723f: 00           nop
7240: 01 04 05     ld   bc,$0504
7243: 08           ex   af,af'
7244: 09           add  hl,bc
7245: 45           ld   b,l
7246: 4f           ld   c,a
7247: f4 f5 c9     call p,$C9F5
724a: fb           ei
724b: c9           ret
724c: c9           ret
724d: c9           ret
724e: 49           ld   c,c
724f: 00           nop
7250: 01 04 05     ld   bc,$0504
7253: 08           ex   af,af'
7254: 09           add  hl,bc
7255: 0c           inc  c
7256: 0d           dec  c
7257: 10 11        djnz $726A
7259: 00           nop
725a: 01 ed 12     ld   bc,$12ED
725d: 13           inc  de
725e: 02           ld   (bc),a
725f: 03           inc  bc
7260: 06 07        ld   b,$07
7262: 0a           ld   a,(bc)
7263: 0b           dec  bc
7264: 46           ld   b,(hl)
7265: 50           ld   d,b
7266: f6 f7        or   $F7
7268: fc fd cc     call m,$CCFD
726b: cd ce 4a     call $4ACE
726e: 02           ld   (bc),a
726f: 03           inc  bc
7270: 06 07        ld   b,$07
7272: 0a           ld   a,(bc)
7273: 0b           dec  bc
7274: 0e 0f        ld   c,$0F
7276: 12           ld   (de),a
7277: 13           inc  de
7278: 02           ld   (bc),a
7279: 03           inc  bc
727a: dc 10 11     call c,$1110
727d: 10 11        djnz $7290
727f: 10 11        djnz $7292
7281: 10 11        djnz $7294
7283: 10 11        djnz $7296
7285: 10 11        djnz $7298
7287: 10 11        djnz $729A
7289: 10 11        djnz $729C
728b: 10 11        djnz $729E
728d: 10 11        djnz $72A0
728f: 3c           inc  a
7290: 3d           dec  a
7291: 40           ld   b,b
7292: 41           ld   b,c
7293: 43           ld   b,e
7294: 44           ld   b,h
7295: 45           ld   b,l
7296: 46           ld   b,(hl)
7297: 46           ld   b,(hl)
7298: 47           ld   b,a
7299: dc 10 11     call c,$1110
729c: 10 11        djnz $72AF
729e: 10 11        djnz $72B1
72a0: 10 11        djnz $72B3
72a2: 10 11        djnz $72B5
72a4: 10 48        djnz $72EE
72a6: 49           ld   c,c
72a7: 4c           ld   c,h
72a8: 4d           ld   c,l
72a9: 4f           ld   c,a
72aa: 70           ld   (hl),b
72ab: 71           ld   (hl),c
72ac: 72           ld   (hl),d
72ad: 73           ld   (hl),e
72ae: 3e 3f        ld   a,$3F
72b0: 42           ld   b,d
72b1: 09           add  hl,bc
72b2: 09           add  hl,bc
72b3: 09           add  hl,bc
72b4: 09           add  hl,bc
72b5: 09           add  hl,bc
72b6: 09           add  hl,bc
72b7: 09           add  hl,bc
72b8: dc 10 11     call c,$1110
72bb: 3c           inc  a
72bc: 3d           dec  a
72bd: 40           ld   b,b
72be: 41           ld   b,c
72bf: 43           ld   b,e
72c0: 44           ld   b,h
72c1: 45           ld   b,l
72c2: 46           ld   b,(hl)
72c3: 47           ld   b,a
72c4: 4a           ld   c,d
72c5: 4b           ld   c,e
72c6: 4e           ld   c,(hl)
72c7: 09           add  hl,bc
72c8: 09           add  hl,bc
72c9: 09           add  hl,bc
72ca: 09           add  hl,bc
72cb: 09           add  hl,bc
72cc: 09           add  hl,bc
72cd: 09           add  hl,bc
72ce: 09           add  hl,bc
72cf: 09           add  hl,bc
72d0: 09           add  hl,bc
72d1: 32 33 34     ld   ($3433),a
72d4: 09           add  hl,bc
72d5: 09           add  hl,bc
72d6: 09           add  hl,bc
72d7: dc 3a 3b     call c,$3B3A
72da: 3e 3f        ld   a,$3F
72dc: 42           ld   b,d
72dd: 09           add  hl,bc
72de: 09           add  hl,bc
72df: 09           add  hl,bc
72e0: 09           add  hl,bc
72e1: 09           add  hl,bc
72e2: 09           add  hl,bc
72e3: 09           add  hl,bc
72e4: 09           add  hl,bc
72e5: 09           add  hl,bc
72e6: 09           add  hl,bc
72e7: 35           dec  (hl)
72e8: 36 37        ld   (hl),$37
72ea: 38 39        jr   c,$7325
72ec: 09           add  hl,bc
72ed: 09           add  hl,bc
72ee: 09           add  hl,bc
72ef: 09           add  hl,bc
72f0: 09           add  hl,bc
72f1: 09           add  hl,bc
72f2: 09           add  hl,bc
72f3: 09           add  hl,bc
72f4: 09           add  hl,bc
72f5: 09           add  hl,bc
72f6: dc 09 17     call c,$1709
72f9: 12           ld   (de),a
72fa: 13           inc  de
72fb: 18 19        jr   $7316
72fd: 09           add  hl,bc
72fe: 09           add  hl,bc
72ff: 09           add  hl,bc
7300: 1e 1f        ld   e,$1F
7302: 21 22 23     ld   hl,$2322
7305: 24           inc  h
7306: 27           daa
7307: 28 18        jr   z,$7321
7309: 19           add  hl,de
730a: 2a 2b 2e     ld   hl,($2E2B)
730d: 2f           cpl
730e: 2e 22        ld   l,$22
7310: 23           inc  hl
7311: 74           ld   (hl),h
7312: 75           ld   (hl),l
7313: 78           ld   a,b
7314: 79           ld   a,c
7315: dc 16 0a     call c,$0A16
7318: 14           inc  d
7319: 15           dec  d
731a: 0a           ld   a,(bc)
731b: 0a           ld   a,(bc)
731c: 1a           ld   a,(de)
731d: 1b           dec  de
731e: 1c           inc  e
731f: 1d           dec  e
7320: 20 0a        jr   nz,$732C
7322: 0a           ld   a,(bc)
7323: 25           dec  h
7324: 26 29        ld   h,$29
7326: 16 0a        ld   d,$0A
7328: 0a           ld   a,(bc)
7329: 2c           inc  l
732a: 2d           dec  l
732b: 30 31        jr   nc,$735E
732d: 0a           ld   a,(bc)
732e: 0a           ld   a,(bc)
732f: 25           dec  h
7330: 76           halt
7331: 77           ld   (hl),a
7332: 0a           ld   a,(bc)
7333: 0a           ld   a,(bc)
7334: ae           xor  (hl)
7335: 48           ld   c,b
7336: 18 19        jr   $7351
7338: 1c           inc  e
7339: 1d           dec  e
733a: 4c           ld   c,h
733b: 17           rla
733c: 17           rla
733d: 17           rla
733e: 17           rla
733f: 17           rla
7340: 17           rla
7341: 17           rla
7342: 17           rla
7343: 17           rla
7344: 17           rla
7345: 17           rla
7346: 17           rla
7347: 17           rla
7348: 17           rla
7349: 17           rla
734a: 17           rla
734b: 17           rla
734c: 17           rla
734d: 17           rla
734e: 17           rla
734f: 17           rla
7350: 17           rla
7351: 17           rla
7352: 17           rla
7353: ae           xor  (hl)
7354: 4a           ld   c,d
7355: 1a           ld   a,(de)
7356: 1b           dec  de
7357: 1e 1f        ld   e,$1F
7359: 4e           ld   c,(hl)
735a: 17           rla
735b: 17           rla
735c: 17           rla
735d: 17           rla
735e: 17           rla
735f: 17           rla
7360: 17           rla
7361: 17           rla
7362: 17           rla
7363: 17           rla
7364: 17           rla
7365: 17           rla
7366: 17           rla
7367: 17           rla
7368: 17           rla
7369: 17           rla
736a: 17           rla
736b: 17           rla
736c: 17           rla
736d: 17           rla
736e: 17           rla
736f: 17           rla
7370: 17           rla
7371: 17           rla
7372: ae           xor  (hl)
7373: 49           ld   c,c
7374: 20 21        jr   nz,$7397
7376: 24           inc  h
7377: 25           dec  h
7378: 4d           ld   c,l
7379: 17           rla
737a: 17           rla
737b: 17           rla
737c: 17           rla
737d: 17           rla
737e: 17           rla
737f: 17           rla
7380: 17           rla
7381: 17           rla
7382: 17           rla
7383: 17           rla
7384: 17           rla
7385: 17           rla
7386: 17           rla
7387: 17           rla
7388: 17           rla
7389: 17           rla
738a: 17           rla
738b: 17           rla
738c: 17           rla
738d: 17           rla
738e: 17           rla
738f: 17           rla
7390: 17           rla
7391: ae           xor  (hl)
7392: 4b           ld   c,e
7393: 22 23 26     ld   ($2623),hl
7396: 27           daa
7397: 4f           ld   c,a
7398: 17           rla
7399: 17           rla
739a: 17           rla
739b: 17           rla
739c: 17           rla
739d: 17           rla
739e: 17           rla
739f: 17           rla
73a0: 17           rla
73a1: 17           rla
73a2: 17           rla
73a3: 17           rla
73a4: 17           rla
73a5: 17           rla
73a6: 17           rla
73a7: 17           rla
73a8: 17           rla
73a9: 17           rla
73aa: 17           rla
73ab: 17           rla
73ac: 17           rla
73ad: 17           rla
73ae: 17           rla
73af: 17           rla
73b0: ae           xor  (hl)
73b1: 48           ld   c,b
73b2: 38 39        jr   c,$73ED
73b4: 3c           inc  a
73b5: 3d           dec  a
73b6: 18 19        jr   $73D1
73b8: 1c           inc  e
73b9: 1d           dec  e
73ba: 28 29        jr   z,$73E5
73bc: 2c           inc  l
73bd: 2d           dec  l
73be: 38 39        jr   c,$73F9
73c0: 3c           inc  a
73c1: 3d           dec  a
73c2: 4c           ld   c,h
73c3: 17           rla
73c4: 17           rla
73c5: 17           rla
73c6: 17           rla
73c7: 17           rla
73c8: 17           rla
73c9: 17           rla
73ca: 17           rla
73cb: 17           rla
73cc: 17           rla
73cd: 17           rla
73ce: 17           rla
73cf: ae           xor  (hl)
73d0: 4a           ld   c,d
73d1: 3a 3b 3e     ld   a,($3E3B)
73d4: 3f           ccf
73d5: 1a           ld   a,(de)
73d6: 1b           dec  de
73d7: 1e 1f        ld   e,$1F
73d9: 2a 2b 2e     ld   hl,($2E2B)
73dc: 2f           cpl
73dd: 3a 3b 3e     ld   a,($3E3B)
73e0: 3f           ccf
73e1: 4d           ld   c,l
73e2: 17           rla
73e3: 17           rla
73e4: 17           rla
73e5: 17           rla
73e6: 17           rla
73e7: 17           rla
73e8: 17           rla
73e9: 17           rla
73ea: 17           rla
73eb: 17           rla
73ec: 17           rla
73ed: 17           rla
73ee: ae           xor  (hl)
73ef: 49           ld   c,c
73f0: 40           ld   b,b
73f1: 41           ld   b,c
73f2: 44           ld   b,h
73f3: 45           ld   b,l
73f4: 20 21        jr   nz,$7417
73f6: 24           inc  h
73f7: 25           dec  h
73f8: 30 31        jr   nc,$742B
73fa: 34           inc  (hl)
73fb: 35           dec  (hl)
73fc: 40           ld   b,b
73fd: 41           ld   b,c
73fe: 44           ld   b,h
73ff: 45           ld   b,l
7400: 4d           ld   c,l
7401: 17           rla
7402: 17           rla
7403: 17           rla
7404: 17           rla
7405: 17           rla
7406: 17           rla
7407: 17           rla
7408: 17           rla
7409: 17           rla
740a: 17           rla
740b: 17           rla
740c: 17           rla
740d: ae           xor  (hl)
740e: 4b           ld   c,e
740f: 42           ld   b,d
7410: 43           ld   b,e
7411: 46           ld   b,(hl)
7412: 47           ld   b,a
7413: 42           ld   b,d
7414: 23           inc  hl
7415: 26 27        ld   h,$27
7417: 32 33 36     ld   ($3633),a
741a: 37           scf
741b: 42           ld   b,d
741c: 43           ld   b,e
741d: 46           ld   b,(hl)
741e: 47           ld   b,a
741f: 4f           ld   c,a
7420: 17           rla
7421: 17           rla
7422: 17           rla
7423: 17           rla
7424: 17           rla
7425: 17           rla
7426: 17           rla
7427: 17           rla
7428: 17           rla
7429: 17           rla
742a: 17           rla
742b: 17           rla
742c: ae           xor  (hl)
742d: 48           ld   c,b
742e: 28 29        jr   z,$7459
7430: 2c           inc  l
7431: 2d           dec  l
7432: 38 39        jr   c,$746D
7434: 3c           inc  a
7435: 3d           dec  a
7436: 18 19        jr   $7451
7438: 1c           inc  e
7439: 1d           dec  e
743a: 4c           ld   c,h
743b: 17           rla
743c: 17           rla
743d: 17           rla
743e: 17           rla
743f: 17           rla
7440: 17           rla
7441: 17           rla
7442: 17           rla
7443: 17           rla
7444: 17           rla
7445: 17           rla
7446: 17           rla
7447: 17           rla
7448: 17           rla
7449: 17           rla
744a: 17           rla
744b: ae           xor  (hl)
744c: 4a           ld   c,d
744d: 2a 2b 2e     ld   hl,($2E2B)
7450: 2f           cpl
7451: 3a 3b 3e     ld   a,($3E3B)
7454: 3f           ccf
7455: 1a           ld   a,(de)
7456: 1b           dec  de
7457: 1e 1f        ld   e,$1F
7459: 4e           ld   c,(hl)
745a: 17           rla
745b: 17           rla
745c: 17           rla
745d: 17           rla
745e: 17           rla
745f: 17           rla
7460: 17           rla
7461: 17           rla
7462: 17           rla
7463: 17           rla
7464: 17           rla
7465: 17           rla
7466: 17           rla
7467: 17           rla
7468: 17           rla
7469: 17           rla
746a: ae           xor  (hl)
746b: 49           ld   c,c
746c: 30 31        jr   nc,$749F
746e: 34           inc  (hl)
746f: 35           dec  (hl)
7470: 40           ld   b,b
7471: 41           ld   b,c
7472: 44           ld   b,h
7473: 45           ld   b,l
7474: 20 21        jr   nz,$7497
7476: 24           inc  h
7477: 25           dec  h
7478: 4d           ld   c,l
7479: 17           rla
747a: 17           rla
747b: 17           rla
747c: 17           rla
747d: 17           rla
747e: 17           rla
747f: 17           rla
7480: 17           rla
7481: 17           rla
7482: 17           rla
7483: 17           rla
7484: 17           rla
7485: 17           rla
7486: 17           rla
7487: 17           rla
7488: 17           rla
7489: ae           xor  (hl)
748a: 4b           ld   c,e
748b: 32 33 36     ld   ($3633),a
748e: 37           scf
748f: 42           ld   b,d
7490: 43           ld   b,e
7491: 46           ld   b,(hl)
7492: 47           ld   b,a
7493: 22 23 26     ld   ($2623),hl
7496: 27           daa
7497: 4f           ld   c,a
7498: 17           rla
7499: 17           rla
749a: 17           rla
749b: 17           rla
749c: 17           rla
749d: 17           rla
749e: 17           rla
749f: 17           rla
74a0: 17           rla
74a1: 17           rla
74a2: 17           rla
74a3: 17           rla
74a4: 17           rla
74a5: 17           rla
74a6: 17           rla
74a7: 17           rla
74a8: ae           xor  (hl)
74a9: 48           ld   c,b
74aa: 18 19        jr   $74C5
74ac: 1c           inc  e
74ad: 1d           dec  e
74ae: 28 29        jr   z,$74D9
74b0: 2c           inc  l
74b1: 2d           dec  l
74b2: 38 39        jr   c,$74ED
74b4: 3c           inc  a
74b5: 3d           dec  a
74b6: 4c           ld   c,h
74b7: 17           rla
74b8: 17           rla
74b9: 17           rla
74ba: 17           rla
74bb: 17           rla
74bc: 17           rla
74bd: 17           rla
74be: 17           rla
74bf: 17           rla
74c0: 17           rla
74c1: 17           rla
74c2: 17           rla
74c3: 17           rla
74c4: 17           rla
74c5: 17           rla
74c6: 17           rla
74c7: ae           xor  (hl)
74c8: 4a           ld   c,d
74c9: 1a           ld   a,(de)
74ca: 1b           dec  de
74cb: 1e 1f        ld   e,$1F
74cd: 2a 2b 2e     ld   hl,($2E2B)
74d0: 2f           cpl
74d1: 3a 3b 3e     ld   a,($3E3B)
74d4: 3f           ccf
74d5: 4e           ld   c,(hl)
74d6: 17           rla
74d7: 17           rla
74d8: 17           rla
74d9: 17           rla
74da: 17           rla
74db: 17           rla
74dc: 17           rla
74dd: 17           rla
74de: 17           rla
74df: 17           rla
74e0: 17           rla
74e1: 17           rla
74e2: 17           rla
74e3: 17           rla
74e4: 17           rla
74e5: 17           rla
74e6: ae           xor  (hl)
74e7: 49           ld   c,c
74e8: 20 21        jr   nz,$750B
74ea: 24           inc  h
74eb: 25           dec  h
74ec: 30 31        jr   nc,$751F
74ee: 34           inc  (hl)
74ef: 35           dec  (hl)
74f0: 40           ld   b,b
74f1: 41           ld   b,c
74f2: 44           ld   b,h
74f3: 45           ld   b,l
74f4: 4d           ld   c,l
74f5: 17           rla
74f6: 17           rla
74f7: 17           rla
74f8: 17           rla
74f9: 17           rla
74fa: 17           rla
74fb: 17           rla
74fc: 17           rla
74fd: 17           rla
74fe: 17           rla
74ff: 17           rla
7500: 17           rla
7501: 17           rla
7502: 17           rla
7503: 17           rla
7504: 17           rla
7505: ae           xor  (hl)
7506: 4b           ld   c,e
7507: 22 23 26     ld   ($2623),hl
750a: 27           daa
750b: 32 33 36     ld   ($3633),a
750e: 37           scf
750f: 42           ld   b,d
7510: 43           ld   b,e
7511: 46           ld   b,(hl)
7512: 47           ld   b,a
7513: 4f           ld   c,a
7514: 17           rla
7515: 17           rla
7516: 17           rla
7517: 17           rla
7518: 17           rla
7519: 17           rla
751a: 17           rla
751b: 17           rla
751c: 17           rla
751d: 17           rla
751e: 17           rla
751f: 17           rla
7520: 17           rla
7521: 17           rla
7522: 17           rla
7523: 17           rla
7524: ae           xor  (hl)
7525: 48           ld   c,b
7526: 18 19        jr   $7541
7528: 1c           inc  e
7529: 1d           dec  e
752a: 28 29        jr   z,$7555
752c: 2c           inc  l
752d: 2d           dec  l
752e: 4c           ld   c,h
752f: 17           rla
7530: 17           rla
7531: 17           rla
7532: 17           rla
7533: 17           rla
7534: 17           rla
7535: 17           rla
7536: 17           rla
7537: 17           rla
7538: 17           rla
7539: 17           rla
753a: 17           rla
753b: 17           rla
753c: 17           rla
753d: 17           rla
753e: 17           rla
753f: 17           rla
7540: 17           rla
7541: 17           rla
7542: 17           rla
7543: ae           xor  (hl)
7544: 4a           ld   c,d
7545: 1a           ld   a,(de)
7546: 1b           dec  de
7547: 1e 1f        ld   e,$1F
7549: 2a 2b 2e     ld   hl,($2E2B)
754c: 2f           cpl
754d: 4e           ld   c,(hl)
754e: 17           rla
754f: 17           rla
7550: 17           rla
7551: 17           rla
7552: 17           rla
7553: 17           rla
7554: 17           rla
7555: 17           rla
7556: 17           rla
7557: 17           rla
7558: 17           rla
7559: 17           rla
755a: 17           rla
755b: 17           rla
755c: 17           rla
755d: 17           rla
755e: 17           rla
755f: 17           rla
7560: 17           rla
7561: 17           rla
7562: ae           xor  (hl)
7563: 49           ld   c,c
7564: 20 21        jr   nz,$7587
7566: 24           inc  h
7567: 25           dec  h
7568: 30 31        jr   nc,$759B
756a: 34           inc  (hl)
756b: 35           dec  (hl)
756c: 4d           ld   c,l
756d: 17           rla
756e: 17           rla
756f: 17           rla
7570: 17           rla
7571: 17           rla
7572: 17           rla
7573: 17           rla
7574: 17           rla
7575: 17           rla
7576: 17           rla
7577: 17           rla
7578: 17           rla
7579: 17           rla
757a: 17           rla
757b: 17           rla
757c: 17           rla
757d: 17           rla
757e: 17           rla
757f: 17           rla
7580: 17           rla
7581: ae           xor  (hl)
7582: 4b           ld   c,e
7583: 22 23 26     ld   ($2623),hl
7586: 27           daa
7587: 32 33 36     ld   ($3633),a
758a: 37           scf
758b: 4f           ld   c,a
758c: 17           rla
758d: 17           rla
758e: 17           rla
758f: 17           rla
7590: 17           rla
7591: 17           rla
7592: 17           rla
7593: 17           rla
7594: 17           rla
7595: 17           rla
7596: 17           rla
7597: 17           rla
7598: 17           rla
7599: 17           rla
759a: 17           rla
759b: 17           rla
759c: 17           rla
759d: 17           rla
759e: 17           rla
759f: 17           rla
75a0: 9d           sbc  a,l
75a1: c0           ret  nz
75a2: b1           or   c
75a3: c0           ret  nz
75a4: b2           or   d
75a5: 3f           ccf
75a6: 3f           ccf
75a7: 3f           ccf
75a8: 3f           ccf
75a9: 3f           ccf
75aa: 3f           ccf
75ab: 3f           ccf
75ac: 3f           ccf
75ad: 3f           ccf
75ae: 3f           ccf
75af: 3f           ccf
75b0: 3f           ccf
75b1: 3f           ccf
75b2: 3f           ccf
75b3: 3f           ccf
75b4: 3f           ccf
75b5: 3f           ccf
75b6: 3f           ccf
75b7: 3f           ccf
75b8: 3f           ccf
75b9: 3f           ccf
75ba: 3f           ccf
75bb: 3f           ccf
75bc: 3f           ccf
75bd: 3f           ccf
75be: c3 9d 9f     jp   $9F9D
75c1: 9f           sbc  a,a
75c2: 9f           sbc  a,a
75c3: 9f           sbc  a,a
75c4: b3           or   e
75c5: 3f           ccf
75c6: 3f           ccf
75c7: b4           or   h
75c8: b5           or   l
75c9: b6           or   (hl)
75ca: b7           or   a
75cb: c0           ret  nz
75cc: b1           or   c
75cd: b2           or   d
75ce: 3f           ccf
75cf: 3f           ccf
75d0: 3f           ccf
75d1: 3f           ccf
75d2: 3f           ccf
75d3: 3f           ccf
75d4: 3f           ccf
75d5: 3f           ccf
75d6: 3f           ccf
75d7: 3f           ccf
75d8: 3f           ccf
75d9: 3f           ccf
75da: 3f           ccf
75db: c5           push bc
75dc: c6 9f        add  a,$9F
75de: 9d           sbc  a,l
75df: 9f           sbc  a,a
75e0: 9f           sbc  a,a
75e1: 9f           sbc  a,a
75e2: 9f           sbc  a,a
75e3: 9f           sbc  a,a
75e4: c0           ret  nz
75e5: b1           or   c
75e6: 9f           sbc  a,a
75e7: 9f           sbc  a,a
75e8: 9f           sbc  a,a
75e9: 9f           sbc  a,a
75ea: 9f           sbc  a,a
75eb: 9f           sbc  a,a
75ec: 9f           sbc  a,a
75ed: b3           or   e
75ee: 3f           ccf
75ef: 3f           ccf
75f0: 3f           ccf
75f1: 3f           ccf
75f2: 3f           ccf
75f3: 3f           ccf
75f4: 3f           ccf
75f5: 3f           ccf
75f6: 3f           ccf
75f7: 3f           ccf
75f8: 3f           ccf
75f9: c4 9f 9f     call nz,$9F9F
75fc: 9f           sbc  a,a
75fd: 9d           sbc  a,l
75fe: 9f           sbc  a,a
75ff: 9f           sbc  a,a
7600: 9f           sbc  a,a
7601: 9f           sbc  a,a
7602: 9f           sbc  a,a
7603: 9f           sbc  a,a
7604: 9f           sbc  a,a
7605: 9f           sbc  a,a
7606: 9f           sbc  a,a
7607: 9f           sbc  a,a
7608: 9f           sbc  a,a
7609: 9f           sbc  a,a
760a: 9f           sbc  a,a
760b: 9f           sbc  a,a
760c: 9f           sbc  a,a
760d: b8           cp   b
760e: b9           cp   c
760f: c1           pop  bc
7610: c2 3f 3f     jp   nz,$3F3F
7613: 3f           ccf
7614: 3f           ccf
7615: 3f           ccf
7616: 3f           ccf
7617: c3 9f 9f     jp   $9F9F
761a: 9f           sbc  a,a
761b: 9f           sbc  a,a
761c: 9d           sbc  a,l
761d: 9f           sbc  a,a
761e: 9f           sbc  a,a
761f: 9f           sbc  a,a
7620: 9f           sbc  a,a
7621: 9f           sbc  a,a
7622: 9f           sbc  a,a
7623: 9f           sbc  a,a
7624: 9f           sbc  a,a
7625: 9f           sbc  a,a
7626: 9f           sbc  a,a
7627: 9f           sbc  a,a
7628: 9f           sbc  a,a
7629: 9f           sbc  a,a
762a: 9f           sbc  a,a
762b: 9f           sbc  a,a
762c: 9f           sbc  a,a
762d: 9f           sbc  a,a
762e: 9f           sbc  a,a
762f: 9f           sbc  a,a
7630: b2           or   d
7631: 3f           ccf
7632: b4           or   h
7633: b5           or   l
7634: b6           or   (hl)
7635: b7           or   a
7636: 9f           sbc  a,a
7637: 9f           sbc  a,a
7638: 9f           sbc  a,a
7639: 9f           sbc  a,a
763a: 9f           sbc  a,a
763b: ab           xor  e
763c: 28 29        jr   z,$7667
763e: 2c           inc  l
763f: 2d           dec  l
7640: 30 31        jr   nc,$7673
7642: 34           inc  (hl)
7643: 35           dec  (hl)
7644: 38 39        jr   c,$767F
7646: d1           pop  de
7647: d7           rst  $10
7648: d3 d4        out  ($D4),a
764a: f0           ret  p
764b: f0           ret  p
764c: f0           ret  p
764d: d9           exx
764e: 10 11        djnz $7661
7650: 14           inc  d
7651: 15           dec  d
7652: 18 19        jr   $766D
7654: 1c           inc  e
7655: 1d           dec  e
7656: 20 21        jr   nz,$7679
7658: 24           inc  h
7659: 25           dec  h
765a: ab           xor  e
765b: 2a 2b 2e     ld   hl,($2E2B)
765e: 2f           cpl
765f: 32 33 36     ld   ($3633),a
7662: 37           scf
7663: 3a 3b d2     ld   a,($D23B)
7666: d8           ret  c
7667: d5           push de
7668: d6 f0        sub  $F0
766a: f0           ret  p
766b: f0           ret  p
766c: da 12 13     jp   c,$1312
766f: 16 17        ld   d,$17
7671: 1a           ld   a,(de)
7672: 1b           dec  de
7673: 1e 1f        ld   e,$1F
7675: 22 23 26     ld   ($2623),hl
7678: 27           daa
7679: ab           xor  e
767a: 2c           inc  l
767b: 2d           dec  l
767c: 30 31        jr   nc,$76AF
767e: 34           inc  (hl)
767f: 35           dec  (hl)
7680: 38 39        jr   c,$76BB
7682: d1           pop  de
7683: d7           rst  $10
7684: d3 d4        out  ($D4),a
7686: f0           ret  p
7687: f0           ret  p
7688: f0           ret  p
7689: f0           ret  p
768a: dd           db   $dd
768b: 11 14 15     ld   de,$1514
768e: 18 19        jr   $76A9
7690: 1c           inc  e
7691: 1d           dec  e
7692: 20 21        jr   nz,$76B5
7694: 24           inc  h
7695: 25           dec  h
7696: 28 29        jr   z,$76C1
7698: ab           xor  e
7699: 2e 2f        ld   l,$2F
769b: 32 33 36     ld   ($3633),a
769e: 37           scf
769f: 3a 3b d2     ld   a,($D23B)
76a2: d8           ret  c
76a3: d5           push de
76a4: d6 f0        sub  $F0
76a6: f0           ret  p
76a7: f0           ret  p
76a8: dc db 13     call c,$13DB
76ab: 16 17        ld   d,$17
76ad: 1a           ld   a,(de)
76ae: 1b           dec  de
76af: 1e 1f        ld   e,$1F
76b1: 22 23 26     ld   ($2623),hl
76b4: 27           daa
76b5: 2a 2b ab     ld   hl,($AB2B)
76b8: 18 19        jr   $76D3
76ba: 1c           inc  e
76bb: 1d           dec  e
76bc: 20 21        jr   nz,$76DF
76be: 24           inc  h
76bf: 25           dec  h
76c0: 28 df        jr   z,$76A1
76c2: e0           ret  po
76c3: f0           ret  p
76c4: f0           ret  p
76c5: f0           ret  p
76c6: f7           rst  $30
76c7: 39           add  hl,sp
76c8: f8           ret  m
76c9: f9           ld   sp,hl
76ca: 00           nop
76cb: 01 04 05     ld   bc,$0504
76ce: 08           ex   af,af'
76cf: 09           add  hl,bc
76d0: 0c           inc  c
76d1: 0d           dec  c
76d2: 10 11        djnz $76E5
76d4: 14           inc  d
76d5: 15           dec  d
76d6: ab           xor  e
76d7: 1a           ld   a,(de)
76d8: 1b           dec  de
76d9: 1e 1f        ld   e,$1F
76db: 22 23 26     ld   ($2623),hl
76de: 27           daa
76df: 2a e1 e2     ld   hl,($E2E1)
76e2: f0           ret  p
76e3: f0           ret  p
76e4: de db        sbc  a,$DB
76e6: 3b           dec  sp
76e7: fa fb 02     jp   m,$02FB
76ea: 03           inc  bc
76eb: 06 07        ld   b,$07
76ed: 0a           ld   a,(bc)
76ee: 0b           dec  bc
76ef: 0e 0f        ld   c,$0F
76f1: 12           ld   (de),a
76f2: 13           inc  de
76f3: 16 17        ld   d,$17
76f5: ab           xor  e
76f6: 1c           inc  e
76f7: 1d           dec  e
76f8: 20 21        jr   nz,$771B
76fa: 24           inc  h
76fb: 25           dec  h
76fc: 28 29        jr   z,$7727
76fe: ee ef        xor  $EF
7700: f0           ret  p
7701: f0           ret  p
7702: f0           ret  p
7703: f3           di
7704: e9           jp   (hl)
7705: f9           ld   sp,hl
7706: 00           nop
7707: 01 04 05     ld   bc,$0504
770a: 08           ex   af,af'
770b: 09           add  hl,bc
770c: 0c           inc  c
770d: 0d           dec  c
770e: 10 11        djnz $7721
7710: 14           inc  d
7711: 15           dec  d
7712: 18 19        jr   $772D
7714: ab           xor  e
7715: 1e 1f        ld   e,$1F
7717: 22 23 26     ld   ($2623),hl
771a: 27           daa
771b: 2a 2b f1     ld   hl,($F12B)
771e: f2 f0 f0     jp   p,$F0F0
7721: f0           ret  p
7722: ea eb fb     jp   pe,$FBEB
7725: 02           ld   (bc),a
7726: 03           inc  bc
7727: 06 07        ld   b,$07
7729: 0a           ld   a,(bc)
772a: 0b           dec  bc
772b: 0e 0f        ld   c,$0F
772d: 12           ld   (de),a
772e: 13           inc  de
772f: 16 17        ld   d,$17
7731: 1a           ld   a,(de)
7732: 1b           dec  de
7733: ab           xor  e
7734: 00           nop
7735: 01 04 05     ld   bc,$0504
7738: 08           ex   af,af'
7739: 09           add  hl,bc
773a: 0c           inc  c
773b: 0d           dec  c
773c: 10 e4        djnz $7722
773e: e3           ex   (sp),hl
773f: f0           ret  p
7740: f0           ret  p
7741: f0           ret  p
7742: ed           db   $ed
7743: e8           ret  pe
7744: e9           jp   (hl)
7745: 25           dec  h
7746: 28 29        jr   z,$7771
7748: 2c           inc  l
7749: 2d           dec  l
774a: 30 31        jr   nc,$777D
774c: 34           inc  (hl)
774d: 35           dec  (hl)
774e: 38 39        jr   c,$7789
7750: f8           ret  m
7751: f9           ld   sp,hl
7752: ab           xor  e
7753: 02           ld   (bc),a
7754: 03           inc  bc
7755: 06 07        ld   b,$07
7757: 0a           ld   a,(bc)
7758: 0b           dec  bc
7759: 0e 0f        ld   c,$0F
775b: 12           ld   (de),a
775c: 13           inc  de
775d: e5           push hl
775e: e6 f0        and  $F0
7760: f0           ret  p
7761: f0           ret  p
7762: ea eb 27     jp   pe,$27EB
7765: 2a 2b 2e     ld   hl,($2E2B)
7768: 2f           cpl
7769: 32 33 36     ld   ($3633),a
776c: 37           scf
776d: 3a 3b fa     ld   a,($FA3B)
7770: fb           ei
7771: ab           xor  e
7772: f8           ret  m
7773: f9           ld   sp,hl
7774: 00           nop
7775: 01 04 05     ld   bc,$0504
7778: 08           ex   af,af'
7779: 09           add  hl,bc
777a: 0c           inc  c
777b: 0d           dec  c
777c: 10 e4        djnz $7762
777e: e3           ex   (sp),hl
777f: f0           ret  p
7780: f0           ret  p
7781: f0           ret  p
7782: ed           db   $ed
7783: ec 24 25     call pe,$2524
7786: 28 29        jr   z,$77B1
7788: 2c           inc  l
7789: 2d           dec  l
778a: 30 31        jr   nc,$77BD
778c: 34           inc  (hl)
778d: 35           dec  (hl)
778e: 38 39        jr   c,$77C9
7790: ab           xor  e
7791: fa fb 02     jp   m,$02FB
7794: 03           inc  bc
7795: 06 07        ld   b,$07
7797: 0a           ld   a,(bc)
7798: 0b           dec  bc
7799: 0e 0f        ld   c,$0F
779b: 12           ld   (de),a
779c: 13           inc  de
779d: e5           push hl
779e: e6 f0        and  $F0
77a0: f0           ret  p
77a1: f0           ret  p
77a2: e7           rst  $20
77a3: 26 27        ld   h,$27
77a5: 2a 2b 2e     ld   hl,($2E2B)
77a8: 2f           cpl
77a9: 32 33 36     ld   ($3633),a
77ac: 37           scf
77ad: 3a 3b ab     ld   a,($AB3B)
77b0: f8           ret  m
77b1: fb           ei
77b2: 00           nop
77b3: 01 3c 3d     ld   bc,$3D3C
77b6: 3e 3f        ld   a,$3F
77b8: 40           ld   b,b
77b9: 41           ld   b,c
77ba: 42           ld   b,d
77bb: 43           ld   b,e
77bc: 44           ld   b,h
77bd: 45           ld   b,l
77be: 46           ld   b,(hl)
77bf: 47           ld   b,a
77c0: 48           ld   c,b
77c1: 49           ld   c,c
77c2: 4a           ld   c,d
77c3: 4b           ld   c,e
77c4: 4c           ld   c,h
77c5: 4d           ld   c,l
77c6: 4e           ld   c,(hl)
77c7: 4f           ld   c,a
77c8: 50           ld   d,b
77c9: 51           ld   d,c
77ca: 52           ld   d,d
77cb: 53           ld   d,e
77cc: 54           ld   d,h
77cd: 55           ld   d,l
77ce: ab           xor  e
77cf: a4           and  h
77d0: a5           and  l
77d1: a8           xor  b
77d2: a9           xor  c
77d3: ac           xor  h
77d4: ad           xor  l
77d5: 60           ld   h,b
77d6: 61           ld   h,c
77d7: 60           ld   h,b
77d8: 61           ld   h,c
77d9: 62           ld   h,d
77da: 63           ld   h,e
77db: 62           ld   h,d
77dc: 63           ld   h,e
77dd: 60           ld   h,b
77de: 61           ld   h,c
77df: 62           ld   h,d
77e0: 63           ld   h,e
77e1: 60           ld   h,b
77e2: 61           ld   h,c
77e3: 60           ld   h,b
77e4: 61           ld   h,c
77e5: 62           ld   h,d
77e6: 63           ld   h,e
77e7: 60           ld   h,b
77e8: 61           ld   h,c
77e9: 60           ld   h,b
77ea: 61           ld   h,c
77eb: 62           ld   h,d
77ec: 63           ld   h,e
77ed: ab           xor  e
77ee: a6           and  (hl)
77ef: a7           and  a
77f0: aa           xor  d
77f1: ab           xor  e
77f2: ae           xor  (hl)
77f3: af           xor  a
77f4: f0           ret  p
77f5: f0           ret  p
77f6: f0           ret  p
77f7: f0           ret  p
77f8: f0           ret  p
77f9: f0           ret  p
77fa: f0           ret  p
77fb: f0           ret  p
77fc: f0           ret  p
77fd: f0           ret  p
77fe: f0           ret  p
77ff: f0           ret  p
7800: f0           ret  p
7801: f0           ret  p
7802: f0           ret  p
7803: f0           ret  p
7804: f0           ret  p
7805: f0           ret  p
7806: f0           ret  p
7807: f0           ret  p
7808: f0           ret  p
7809: f0           ret  p
780a: f0           ret  p
780b: f0           ret  p
780c: ab           xor  e
780d: f0           ret  p
780e: f0           ret  p
780f: f0           ret  p
7810: f0           ret  p
7811: f0           ret  p
7812: f0           ret  p
7813: f0           ret  p
7814: b7           or   a
7815: b8           cp   b
7816: b9           cp   c
7817: ba           cp   d
7818: bb           cp   e
7819: bc           cp   h
781a: bd           cp   l
781b: be           cp   (hl)
781c: bf           cp   a
781d: c0           ret  nz
781e: c1           pop  bc
781f: c2 c3 c4     jp   nz,$C4C3
7822: f0           ret  p
7823: f0           ret  p
7824: f0           ret  p
7825: f0           ret  p
7826: f0           ret  p
7827: f0           ret  p
7828: f0           ret  p
7829: f0           ret  p
782a: f0           ret  p
782b: ab           xor  e
782c: b0           or   b
782d: b1           or   c
782e: b2           or   d
782f: b3           or   e
7830: b4           or   h
7831: b5           or   l
7832: b6           or   (hl)
7833: 13           inc  de
7834: 16 17        ld   d,$17
7836: 1a           ld   a,(de)
7837: 1b           dec  de
7838: 1e 1f        ld   e,$1F
783a: 22 23 26     ld   ($2623),hl
783d: 27           daa
783e: 2a 2b 2e     ld   hl,($2E2B)
7841: c5           push bc
7842: c6 c7        add  a,$C7
7844: c8           ret  z
7845: c9           ret
7846: ca cb cc     jp   z,$CCCB
7849: cd ef ee     call $EEEF
784c: ee ee        xor  $EE
784e: ee ee        xor  $EE
7850: ea 1c 1d     jp   pe,$1D1C
7853: 1e 21        ld   e,$21
7855: 22 23 24     ld   ($2423),hl
7858: 23           inc  hl
7859: 24           inc  h
785a: 25           dec  h
785b: 26 27        ld   h,$27
785d: 28 2b        jr   z,$788A
785f: 2c           inc  l
7860: ee ee        xor  $EE
7862: ea ee ee     jp   pe,$EEEE
7865: ee ee        xor  $EE
7867: ee ea        xor  $EA
7869: ef           rst  $28
786a: ee ee        xor  $EE
786c: ee ee        xor  $EE
786e: 1b           dec  de
786f: 18 19        jr   $788A
7871: 1f           rra
7872: 20 ee        jr   nz,$7862
7874: ee ee        xor  $EE
7876: ee ee        xor  $EE
7878: ea ee ee     jp   pe,$EEEE
787b: 29           add  hl,hl
787c: 2a 2d 2e     ld   hl,($2E2D)
787f: 2f           cpl
7880: 30 31        jr   nc,$78B3
7882: ee ee        xor  $EE
7884: ee ee        xor  $EE
7886: ee ea        xor  $EA
7888: ef           rst  $28
7889: ee ee        xor  $EE
788b: 12           ld   (de),a
788c: 13           inc  de
788d: 16 1a        ld   d,$1A
788f: ee ee        xor  $EE
7891: ea ee ee     jp   pe,$EEEE
7894: ee ee        xor  $EE
7896: ee ea        xor  $EA
7898: ee ee        xor  $EE
789a: ee ee        xor  $EE
789c: ee ea        xor  $EA
789e: ee 32        xor  $32
78a0: 33           inc  sp
78a1: 34           inc  (hl)
78a2: 35           dec  (hl)
78a3: ee ee        xor  $EE
78a5: ee ea        xor  $EA
78a7: ef           rst  $28
78a8: 10 11        djnz $78BB
78aa: 14           inc  d
78ab: 15           dec  d
78ac: 17           rla
78ad: ee ee        xor  $EE
78af: ee ea        xor  $EA
78b1: ee ee        xor  $EE
78b3: ee ee        xor  $EE
78b5: ee ea        xor  $EA
78b7: ee ee        xor  $EE
78b9: ee ee        xor  $EE
78bb: ee ea        xor  $EA
78bd: ee ee        xor  $EE
78bf: ee ee        xor  $EE
78c1: 36 37        ld   (hl),$37
78c3: 38 39        jr   c,$78FE
78c5: 3a ef 25     ld   a,($25EF)
78c8: 26 27        ld   h,$27
78ca: 28 2b        jr   z,$78F7
78cc: 2c           inc  l
78cd: ee ee        xor  $EE
78cf: ea ee ee     jp   pe,$EEEE
78d2: ee ee        xor  $EE
78d4: ee ea        xor  $EA
78d6: ee ee        xor  $EE
78d8: 4d           ld   c,l
78d9: 4e           ld   c,(hl)
78da: 4f           ld   c,a
78db: 21 22 23     ld   hl,$2322
78de: 24           inc  h
78df: 21 22 23     ld   hl,$2322
78e2: 24           inc  h
78e3: 21 22 ef     ld   hl,$EF22
78e6: 4a           ld   c,d
78e7: 4b           ld   c,e
78e8: 29           add  hl,hl
78e9: 2a 2d 2e     ld   hl,($2E2D)
78ec: 3b           dec  sp
78ed: 3c           inc  a
78ee: 3d           dec  a
78ef: 3e 41        ld   a,$41
78f1: ee ee        xor  $EE
78f3: ee 46        xor  $46
78f5: 47           ld   b,a
78f6: 4c           ld   c,h
78f7: 14           inc  d
78f8: 15           dec  d
78f9: 50           ld   d,b
78fa: ee ee        xor  $EE
78fc: ee ea        xor  $EA
78fe: ee ee        xor  $EE
7900: ee ee        xor  $EE
7902: ee ea        xor  $EA
7904: ef           rst  $28
7905: ee ee        xor  $EE
7907: ee ee        xor  $EE
7909: ee ea        xor  $EA
790b: ee ee        xor  $EE
790d: 3f           ccf
790e: 40           ld   b,b
790f: 43           ld   b,e
7910: 44           ld   b,h
7911: 42           ld   b,d
7912: 45           ld   b,l
7913: 48           ld   c,b
7914: 49           ld   c,c
7915: 4b           ld   c,e
7916: ea ee ee     jp   pe,$EEEE
7919: ee ee        xor  $EE
791b: ee ea        xor  $EA
791d: ee ee        xor  $EE
791f: ee ee        xor  $EE
7921: ee ea        xor  $EA
7923: fd           db   $fd
7924: c9           ret
7925: c9           ret
7926: df           rst  $18
7927: ca c9 c9     jp   z,$C9C9
792a: c9           ret
792b: e1           pop  hl
792c: e2 e7 c9     jp   po,$C9E7
792f: c9           ret
7930: c9           ret
7931: ed           db   $ed
7932: ee c9        xor  $C9
7934: c9           ret
7935: f8           ret  m
7936: f9           ld   sp,hl
7937: fa bd bb     jp   m,$BBBD
793a: bb           cp   e
793b: bb           cp   e
793c: bb           cp   e
793d: bb           cp   e
793e: bb           cp   e
793f: bb           cp   e
7940: bb           cp   e
7941: bb           cp   e
7942: fd           db   $fd
7943: c9           ret
7944: c9           ret
7945: df           rst  $18
7946: ca c9 c9     jp   z,$C9C9
7949: c9           ret
794a: e1           pop  hl
794b: e2 e7 c9     jp   po,$C9E7
794e: c9           ret
794f: c9           ret
7950: ed           db   $ed
7951: ee c9        xor  $C9
7953: c9           ret
7954: f8           ret  m
7955: f9           ld   sp,hl
7956: fa bc ba     jp   m,$BABC
7959: ba           cp   d
795a: ba           cp   d
795b: ba           cp   d
795c: ba           cp   d
795d: ba           cp   d
795e: ba           cp   d
795f: ba           cp   d
7960: ba           cp   d
7961: fd           db   $fd
7962: da db dc     jp   c,$DCDB
7965: e0           ret  po
7966: c9           ret
7967: c9           ret
7968: e3           ex   (sp),hl
7969: e4 c9 e8     call po,$E8C9
796c: e9           jp   (hl)
796d: c9           ret
796e: c9           ret
796f: ef           rst  $28
7970: c9           ret
7971: f1           pop  af
7972: f4 f5 c9     call p,$C9F5
7975: fb           ei
7976: bc           cp   h
7977: ba           cp   d
7978: ba           cp   d
7979: ba           cp   d
797a: ba           cp   d
797b: ba           cp   d
797c: ba           cp   d
797d: ba           cp   d
797e: ba           cp   d
797f: ba           cp   d
7980: fd           db   $fd
7981: c9           ret
7982: dd           db   $dd
7983: de c9        sbc  a,$C9
7985: c9           ret
7986: c9           ret
7987: c9           ret
7988: e5           push hl
7989: e6 c9        and  $C9
798b: ea eb ec     jp   pe,$ECEB
798e: f0           ret  p
798f: f2 f3 f6     jp   p,$F6F3
7992: f7           rst  $30
7993: fc fd bc     call m,$BCFD
7996: ba           cp   d
7997: ba           cp   d
7998: ba           cp   d
7999: ba           cp   d
799a: ba           cp   d
799b: ba           cp   d
799c: ba           cp   d
799d: ba           cp   d
799e: ba           cp   d
799f: fd           db   $fd
79a0: c9           ret
79a1: d1           pop  de
79a2: d2 d4 c9     jp   nc,$C9D4
79a5: c9           ret
79a6: c9           ret
79a7: c9           ret
79a8: df           rst  $18
79a9: ca c9 c9     jp   z,$C9C9
79ac: c9           ret
79ad: e1           pop  hl
79ae: e2 e7 c9     jp   po,$C9E7
79b1: c9           ret
79b2: c9           ret
79b3: ed           db   $ed
79b4: bc           cp   h
79b5: ba           cp   d
79b6: ba           cp   d
79b7: ba           cp   d
79b8: ba           cp   d
79b9: ba           cp   d
79ba: ba           cp   d
79bb: ba           cp   d
79bc: ba           cp   d
79bd: ba           cp   d
79be: fd           db   $fd
79bf: d0           ret  nc
79c0: d3 c9        out  ($C9),a
79c2: d5           push de
79c3: d8           ret  c
79c4: d9           exx
79c5: da db dc     jp   c,$DCDB
79c8: e0           ret  po
79c9: c9           ret
79ca: c9           ret
79cb: e3           ex   (sp),hl
79cc: e4 c9 e8     call po,$E8C9
79cf: e9           jp   (hl)
79d0: c9           ret
79d1: c9           ret
79d2: ef           rst  $28
79d3: bc           cp   h
79d4: ba           cp   d
79d5: ba           cp   d
79d6: ba           cp   d
79d7: ba           cp   d
79d8: ba           cp   d
79d9: ba           cp   d
79da: ba           cp   d
79db: ba           cp   d
79dc: ba           cp   d
79dd: fd           db   $fd
79de: c9           ret
79df: c9           ret
79e0: d7           rst  $10
79e1: d6 c9        sub  $C9
79e3: c9           ret
79e4: c9           ret
79e5: dd           db   $dd
79e6: de c9        sbc  a,$C9
79e8: c9           ret
79e9: c9           ret
79ea: c9           ret
79eb: e5           push hl
79ec: e6 c9        and  $C9
79ee: ea eb ec     jp   pe,$ECEB
79f1: f0           ret  p
79f2: bc           cp   h
79f3: ba           cp   d
79f4: ba           cp   d
79f5: ba           cp   d
79f6: ba           cp   d
79f7: ba           cp   d
79f8: ba           cp   d
79f9: ba           cp   d
79fa: ba           cp   d
79fb: ba           cp   d
79fc: fc 63 5e     call m,$5E63
79ff: 5f           ld   e,a
7a00: 63           ld   h,e
7a01: 63           ld   h,e
7a02: 5e           ld   e,(hl)
7a03: 5f           ld   e,a
7a04: 63           ld   h,e
7a05: 63           ld   h,e
7a06: 5e           ld   e,(hl)
7a07: 5f           ld   e,a
7a08: 63           ld   h,e
7a09: 63           ld   h,e
7a0a: 5e           ld   e,(hl)
7a0b: 5f           ld   e,a
7a0c: 63           ld   h,e
7a0d: 63           ld   h,e
7a0e: 5e           ld   e,(hl)
7a0f: 5f           ld   e,a
7a10: 63           ld   h,e
7a11: 03           inc  bc
7a12: 03           inc  bc
7a13: 03           inc  bc
7a14: 03           inc  bc
7a15: 03           inc  bc
7a16: 03           inc  bc
7a17: 03           inc  bc
7a18: 03           inc  bc
7a19: 03           inc  bc
7a1a: 03           inc  bc
7a1b: ab           xor  e
7a1c: 18 19        jr   $7A37
7a1e: 1c           inc  e
7a1f: 1d           dec  e
7a20: 20 21        jr   nz,$7A43
7a22: fc fd 46     call m,$46FD
7a25: 47           ld   b,a
7a26: 48           ld   c,b
7a27: 49           ld   c,c
7a28: 7d           ld   a,l
7a29: 7e           ld   a,(hl)
7a2a: f0           ret  p
7a2b: f0           ret  p
7a2c: f0           ret  p
7a2d: 64           ld   h,h
7a2e: 66           ld   h,(hl)
7a2f: 01 04 05     ld   bc,$0504
7a32: 08           ex   af,af'
7a33: 09           add  hl,bc
7a34: 0c           inc  c
7a35: 0d           dec  c
7a36: 10 11        djnz $7A49
7a38: 14           inc  d
7a39: 15           dec  d
7a3a: ab           xor  e
7a3b: 1a           ld   a,(de)
7a3c: 1b           dec  de
7a3d: 1e 1f        ld   e,$1F
7a3f: 22 23 fe     ld   ($FE23),hl
7a42: ff           rst  $38
7a43: 60           ld   h,b
7a44: 61           ld   h,c
7a45: 62           ld   h,d
7a46: 61           ld   h,c
7a47: 7e           ld   a,(hl)
7a48: f0           ret  p
7a49: f0           ret  p
7a4a: f0           ret  p
7a4b: f0           ret  p
7a4c: 65           ld   h,l
7a4d: 67           ld   h,a
7a4e: 03           inc  bc
7a4f: 06 07        ld   b,$07
7a51: 0a           ld   a,(bc)
7a52: 0b           dec  bc
7a53: 0e 0f        ld   c,$0F
7a55: 12           ld   (de),a
7a56: 13           inc  de
7a57: 16 17        ld   d,$17
7a59: ab           xor  e
7a5a: 40           ld   b,b
7a5b: 41           ld   b,c
7a5c: 42           ld   b,d
7a5d: 43           ld   b,e
7a5e: 44           ld   b,h
7a5f: 45           ld   b,l
7a60: 7d           ld   a,l
7a61: 7e           ld   a,(hl)
7a62: f0           ret  p
7a63: f0           ret  p
7a64: f0           ret  p
7a65: f0           ret  p
7a66: f0           ret  p
7a67: f0           ret  p
7a68: f0           ret  p
7a69: f0           ret  p
7a6a: f0           ret  p
7a6b: f0           ret  p
7a6c: 99           sbc  a,c
7a6d: 3f           ccf
7a6e: 45           ld   b,l
7a6f: 46           ld   b,(hl)
7a70: 47           ld   b,a
7a71: 48           ld   c,b
7a72: 49           ld   c,c
7a73: 4a           ld   c,d
7a74: 4b           ld   c,e
7a75: 4c           ld   c,h
7a76: 4d           ld   c,l
7a77: 4e           ld   c,(hl)
7a78: ab           xor  e
7a79: 62           ld   h,d
7a7a: 63           ld   h,e
7a7b: 60           ld   h,b
7a7c: 61           ld   h,c
7a7d: 62           ld   h,d
7a7e: 61           ld   h,c
7a7f: 7e           ld   a,(hl)
7a80: f0           ret  p
7a81: f0           ret  p
7a82: f0           ret  p
7a83: f0           ret  p
7a84: f0           ret  p
7a85: f0           ret  p
7a86: f0           ret  p
7a87: f0           ret  p
7a88: f0           ret  p
7a89: f0           ret  p
7a8a: f0           ret  p
7a8b: f0           ret  p
7a8c: 72           ld   (hl),d
7a8d: 61           ld   h,c
7a8e: 60           ld   h,b
7a8f: 61           ld   h,c
7a90: 62           ld   h,d
7a91: 63           ld   h,e
7a92: 60           ld   h,b
7a93: 61           ld   h,c
7a94: 62           ld   h,d
7a95: 61           ld   h,c
7a96: 62           ld   h,d
7a97: ef           rst  $28
7a98: ee ee        xor  $EE
7a9a: ea ee ee     jp   pe,$EEEE
7a9d: ee ee        xor  $EE
7a9f: ee ea        xor  $EA
7aa1: ee ee        xor  $EE
7aa3: ee ee        xor  $EE
7aa5: ee ea        xor  $EA
7aa7: ee ee        xor  $EE
7aa9: ee ee        xor  $EE
7aab: ee ea        xor  $EA
7aad: ee ee        xor  $EE
7aaf: ee ee        xor  $EE
7ab1: ee ea        xor  $EA
7ab3: ee ee        xor  $EE
7ab5: ee ef        xor  $EF
7ab7: ee ee        xor  $EE
7ab9: ed           db   $ed
7aba: eb           ex   de,hl
7abb: eb           ex   de,hl
7abc: eb           ex   de,hl
7abd: eb           ex   de,hl
7abe: eb           ex   de,hl
7abf: ec ee ee     call pe,$EEEE
7ac2: ee ee        xor  $EE
7ac4: ee ed        xor  $ED
7ac6: eb           ex   de,hl
7ac7: eb           ex   de,hl
7ac8: eb           ex   de,hl
7ac9: eb           ex   de,hl
7aca: eb           ex   de,hl
7acb: ec ee ee     call pe,$EEEE
7ace: ee ee        xor  $EE
7ad0: ee ea        xor  $EA
7ad2: ee ee        xor  $EE
7ad4: ee f8        xor  $F8
7ad6: da db dc     jp   c,$DCDB
7ad9: dd           db   $dd
7ada: da da da     jp   c,$DADA
7add: de df        sbc  a,$DF
7adf: da da e0     jp   c,$E0DA
7ae2: da da da     jp   c,$DADA
7ae5: da da da     jp   c,$DADA
7ae8: e1           pop  hl
7ae9: e2 28 31     jp   po,$3128
7aec: 34           inc  (hl)
7aed: 35           dec  (hl)
7aee: 36 27        ld   (hl),$27
7af0: 28 39        jr   z,$7B2B
7af2: 3a 3d f8     ld   a,($F83D)
7af5: 03           inc  bc
7af6: 03           inc  bc
7af7: 03           inc  bc
7af8: 03           inc  bc
7af9: 03           inc  bc
7afa: 03           inc  bc
7afb: 03           inc  bc
7afc: 03           inc  bc
7afd: 03           inc  bc
7afe: 03           inc  bc
7aff: 03           inc  bc
7b00: 03           inc  bc
7b01: 03           inc  bc
7b02: 03           inc  bc
7b03: 03           inc  bc
7b04: 03           inc  bc
7b05: 03           inc  bc
7b06: 03           inc  bc
7b07: d5           push de
7b08: da e4 da     jp   c,$DAE4
7b0b: da da da     jp   c,$DADA
7b0e: da e5 da     jp   c,$DAE5
7b11: da da f8     jp   c,$F8DA
7b14: 03           inc  bc
7b15: 03           inc  bc
7b16: 03           inc  bc
7b17: 03           inc  bc
7b18: 03           inc  bc
7b19: 03           inc  bc
7b1a: 03           inc  bc
7b1b: 03           inc  bc
7b1c: 03           inc  bc
7b1d: 03           inc  bc
7b1e: 03           inc  bc
7b1f: 03           inc  bc
7b20: 03           inc  bc
7b21: 03           inc  bc
7b22: 03           inc  bc
7b23: 03           inc  bc
7b24: 03           inc  bc
7b25: 03           inc  bc
7b26: d5           push de
7b27: e3           ex   (sp),hl
7b28: 28 31        jr   z,$7B5B
7b2a: 34           inc  (hl)
7b2b: 35           dec  (hl)
7b2c: 36 27        ld   (hl),$27
7b2e: 28 39        jr   z,$7B69
7b30: 3a 3d f8     ld   a,($F83D)
7b33: d3 d3        out  ($D3),a
7b35: d3 d3        out  ($D3),a
7b37: d3 d3        out  ($D3),a
7b39: d3 d3        out  ($D3),a
7b3b: d3 d3        out  ($D3),a
7b3d: d3 d3        out  ($D3),a
7b3f: d3 d3        out  ($D3),a
7b41: d3 d3        out  ($D3),a
7b43: d3 d3        out  ($D3),a
7b45: d4 d8 28     call nc,$28D8
7b48: 31 34 35     ld   sp,$3534
7b4b: 36 27        ld   (hl),$27
7b4d: 28 39        jr   z,$7B88
7b4f: 3a 3b f8     ld   a,($F83B)
7b52: 03           inc  bc
7b53: 03           inc  bc
7b54: 03           inc  bc
7b55: 03           inc  bc
7b56: 03           inc  bc
7b57: 03           inc  bc
7b58: 03           inc  bc
7b59: 03           inc  bc
7b5a: 03           inc  bc
7b5b: 03           inc  bc
7b5c: 03           inc  bc
7b5d: 03           inc  bc
7b5e: 03           inc  bc
7b5f: 03           inc  bc
7b60: 03           inc  bc
7b61: 03           inc  bc
7b62: 03           inc  bc
7b63: 03           inc  bc
7b64: d5           push de
7b65: 00           nop
7b66: 0a           ld   a,(bc)
7b67: 30 0a        jr   nc,$7B73
7b69: 37           scf
7b6a: 38 1f        jr   c,$7B8B
7b6c: 0a           ld   a,(bc)
7b6d: 3b           dec  sp
7b6e: 3c           inc  a
7b6f: 3e f8        ld   a,$F8
7b71: 03           inc  bc
7b72: 03           inc  bc
7b73: 03           inc  bc
7b74: 03           inc  bc
7b75: 03           inc  bc
7b76: 03           inc  bc
7b77: 03           inc  bc
7b78: 03           inc  bc
7b79: 03           inc  bc
7b7a: 03           inc  bc
7b7b: 03           inc  bc
7b7c: 03           inc  bc
7b7d: 03           inc  bc
7b7e: 03           inc  bc
7b7f: 03           inc  bc
7b80: 03           inc  bc
7b81: 03           inc  bc
7b82: 03           inc  bc
7b83: d6 d9        sub  $D9
7b85: 2f           cpl
7b86: 32 33 41     ld   ($4133),a
7b89: 0a           ld   a,(bc)
7b8a: 0a           ld   a,(bc)
7b8b: 3f           ccf
7b8c: 40           ld   b,b
7b8d: 0a           ld   a,(bc)
7b8e: 0a           ld   a,(bc)
7b8f: f8           ret  m
7b90: d2 d2 d2     jp   nc,$D2D2
7b93: d2 d2 d2     jp   nc,$D2D2
7b96: d2 d2 d2     jp   nc,$D2D2
7b99: d2 d2 d2     jp   nc,$D2D2
7b9c: d2 d2 d2     jp   nc,$D2D2
7b9f: d2 d2 d2     jp   nc,$D2D2
7ba2: d7           rst  $10
7ba3: a6           and  (hl)
7ba4: 1c           inc  e
7ba5: 0a           ld   a,(bc)
7ba6: 0a           ld   a,(bc)
7ba7: 23           inc  hl
7ba8: 24           inc  h
7ba9: 27           daa
7baa: 28 0a        jr   z,$7BB6
7bac: 0a           ld   a,(bc)
7bad: 0a           ld   a,(bc)
7bae: f8           ret  m
7baf: 76           halt
7bb0: 76           halt
7bb1: 76           halt
7bb2: 76           halt
7bb3: 76           halt
7bb4: 76           halt
7bb5: 76           halt
7bb6: 76           halt
7bb7: 89           adc  a,c
7bb8: 76           halt
7bb9: 76           halt
7bba: 7d           ld   a,l
7bbb: 77           ld   (hl),a
7bbc: 6c           ld   l,h
7bbd: 6c           ld   l,h
7bbe: 68           ld   l,b
7bbf: 69           ld   l,c
7bc0: 64           ld   h,h
7bc1: 60           ld   h,b
7bc2: 61           ld   h,c
7bc3: 58           ld   e,b
7bc4: 59           ld   e,c
7bc5: 1d           dec  e
7bc6: 25           dec  h
7bc7: 0a           ld   a,(bc)
7bc8: 0a           ld   a,(bc)
7bc9: 0a           ld   a,(bc)
7bca: 0a           ld   a,(bc)
7bcb: 0a           ld   a,(bc)
7bcc: 0a           ld   a,(bc)
7bcd: f8           ret  m
7bce: 94           sub  h
7bcf: 94           sub  h
7bd0: 95           sub  l
7bd1: 8c           adc  a,h
7bd2: 8d           adc  a,l
7bd3: 85           add  a,l
7bd4: 86           add  a,(hl)
7bd5: 81           add  a,c
7bd6: 82           add  a,d
7bd7: 7f           ld   a,a
7bd8: 79           ld   a,c
7bd9: 7a           ld   a,d
7bda: 70           ld   (hl),b
7bdb: 71           ld   (hl),c
7bdc: 6d           ld   l,l
7bdd: 03           inc  bc
7bde: 03           inc  bc
7bdf: 65           ld   h,l
7be0: 03           inc  bc
7be1: 03           inc  bc
7be2: 5a           ld   e,d
7be3: 5b           ld   e,e
7be4: 54           ld   d,h
7be5: 55           ld   d,l
7be6: 50           ld   d,b
7be7: 51           ld   d,c
7be8: 2a 0a 0a     ld   hl,($0A0A)
7beb: 0a           ld   a,(bc)
7bec: f8           ret  m
7bed: 96           sub  (hl)
7bee: 96           sub  (hl)
7bef: 97           sub  a
7bf0: 8e           adc  a,(hl)
7bf1: 8f           adc  a,a
7bf2: 87           add  a,a
7bf3: 88           adc  a,b
7bf4: 83           add  a,e
7bf5: 84           add  a,h
7bf6: 80           add  a,b
7bf7: 7b           ld   a,e
7bf8: 7c           ld   a,h
7bf9: 72           ld   (hl),d
7bfa: 73           ld   (hl),e
7bfb: 6e           ld   l,(hl)
7bfc: 03           inc  bc
7bfd: 03           inc  bc
7bfe: 66           ld   h,(hl)
7bff: 03           inc  bc
7c00: 03           inc  bc
7c01: 5c           ld   e,h
7c02: 5d           ld   e,l
7c03: 56           ld   d,(hl)
7c04: 57           ld   d,a
7c05: 52           ld   d,d
7c06: 53           ld   d,e
7c07: 28 39        jr   z,$7C42
7c09: 3a 3d f8     ld   a,($F83D)
7c0c: 98           sbc  a,b
7c0d: 98           sbc  a,b
7c0e: 99           sbc  a,c
7c0f: 92           sub  d
7c10: 93           sub  e
7c11: 90           sub  b
7c12: 90           sub  b
7c13: 91           sub  c
7c14: 8a           adc  a,d
7c15: 8b           adc  a,e
7c16: 78           ld   a,b
7c17: 7e           ld   a,(hl)
7c18: 74           ld   (hl),h
7c19: 75           ld   (hl),l
7c1a: 6f           ld   l,a
7c1b: 6a           ld   l,d
7c1c: 6b           ld   l,e
7c1d: 67           ld   h,a
7c1e: 62           ld   h,d
7c1f: 63           ld   h,e
7c20: 5e           ld   e,(hl)
7c21: 5f           ld   e,a
7c22: 00           nop
7c23: 00           nop
7c24: 9a           sbc  a,d
7c25: 9b           sbc  a,e
7c26: 9c           sbc  a,h
7c27: 3b           dec  sp
7c28: 3c           inc  a
7c29: 3e f8        ld   a,$F8
7c2b: a7           and  a
7c2c: a7           and  a
7c2d: a8           xor  b
7c2e: a7           and  a
7c2f: a7           and  a
7c30: a7           and  a
7c31: a7           and  a
7c32: a7           and  a
7c33: a8           xor  b
7c34: a9           xor  c
7c35: a7           and  a
7c36: a7           and  a
7c37: a7           and  a
7c38: a4           and  h
7c39: a5           and  l
7c3a: a4           and  h
7c3b: a4           and  h
7c3c: a3           and  e
7c3d: a1           and  c
7c3e: a2           and  d
7c3f: 9d           sbc  a,l
7c40: 9e           sbc  a,(hl)
7c41: 9f           sbc  a,a
7c42: a0           and  b
7c43: 0a           ld   a,(bc)
7c44: 0a           ld   a,(bc)
7c45: 3f           ccf
7c46: 40           ld   b,b
7c47: 0a           ld   a,(bc)
7c48: 0a           ld   a,(bc)
7c49: cc 00 00     call z,$0000
7c4c: 00           nop
7c4d: 00           nop
7c4e: 00           nop
7c4f: 00           nop
7c50: 00           nop
7c51: 00           nop
7c52: 00           nop
7c53: 00           nop
7c54: 00           nop
7c55: 00           nop
7c56: 00           nop
7c57: 54           ld   d,h
7c58: 03           inc  bc
7c59: 53           ld   d,e
7c5a: 03           inc  bc
7c5b: 03           inc  bc
7c5c: 55           ld   d,l
7c5d: 00           nop
7c5e: 00           nop
7c5f: 00           nop
7c60: 00           nop
7c61: 00           nop
7c62: 00           nop
7c63: 00           nop
7c64: 00           nop
7c65: 00           nop
7c66: 00           nop
7c67: 00           nop
7c68: cc 00 00     call z,$0000
7c6b: 00           nop
7c6c: 00           nop
7c6d: 00           nop
7c6e: 00           nop
7c6f: 00           nop
7c70: 00           nop
7c71: 00           nop
7c72: 00           nop
7c73: 00           nop
7c74: 00           nop
7c75: 00           nop
7c76: 54           ld   d,h
7c77: 03           inc  bc
7c78: 03           inc  bc
7c79: 03           inc  bc
7c7a: 03           inc  bc
7c7b: 55           ld   d,l
7c7c: 00           nop
7c7d: 00           nop
7c7e: 00           nop
7c7f: 00           nop
7c80: 00           nop
7c81: 00           nop
7c82: 00           nop
7c83: 00           nop
7c84: 00           nop
7c85: 00           nop
7c86: 00           nop
7c87: cc 00 00     call z,$0000
7c8a: 58           ld   e,b
7c8b: 03           inc  bc
7c8c: 59           ld   e,c
7c8d: 00           nop
7c8e: 00           nop
7c8f: 00           nop
7c90: 00           nop
7c91: 00           nop
7c92: 00           nop
7c93: 00           nop
7c94: 00           nop
7c95: 54           ld   d,h
7c96: 03           inc  bc
7c97: 53           ld   d,e
7c98: 03           inc  bc
7c99: 03           inc  bc
7c9a: 55           ld   d,l
7c9b: 00           nop
7c9c: 00           nop
7c9d: 00           nop
7c9e: 00           nop
7c9f: 00           nop
7ca0: 00           nop
7ca1: 00           nop
7ca2: 00           nop
7ca3: 00           nop
7ca4: 00           nop
7ca5: 00           nop
7ca6: cc 00 00     call z,$0000
7ca9: 58           ld   e,b
7caa: 03           inc  bc
7cab: 59           ld   e,c
7cac: 00           nop
7cad: 00           nop
7cae: 00           nop
7caf: 00           nop
7cb0: 00           nop
7cb1: 00           nop
7cb2: 00           nop
7cb3: 00           nop
7cb4: 54           ld   d,h
7cb5: 03           inc  bc
7cb6: 03           inc  bc
7cb7: 03           inc  bc
7cb8: 03           inc  bc
7cb9: 55           ld   d,l
7cba: 00           nop
7cbb: 00           nop
7cbc: 00           nop
7cbd: 00           nop
7cbe: 00           nop
7cbf: 00           nop
7cc0: 00           nop
7cc1: 00           nop
7cc2: 00           nop
7cc3: 00           nop
7cc4: 00           nop
7cc5: cc 51 51     call z,$5151
7cc8: 5a           ld   e,d
7cc9: 03           inc  bc
7cca: 5b           ld   e,e
7ccb: 51           ld   d,c
7ccc: 51           ld   d,c
7ccd: 51           ld   d,c
7cce: 51           ld   d,c
7ccf: 51           ld   d,c
7cd0: 51           ld   d,c
7cd1: 51           ld   d,c
7cd2: 56           ld   d,(hl)
7cd3: 5a           ld   e,d
7cd4: 03           inc  bc
7cd5: 03           inc  bc
7cd6: 03           inc  bc
7cd7: 03           inc  bc
7cd8: 5b           ld   e,e
7cd9: 56           ld   d,(hl)
7cda: 51           ld   d,c
7cdb: 51           ld   d,c
7cdc: 51           ld   d,c
7cdd: 51           ld   d,c
7cde: 51           ld   d,c
7cdf: 51           ld   d,c
7ce0: 51           ld   d,c
7ce1: 51           ld   d,c
7ce2: 51           ld   d,c
7ce3: 51           ld   d,c
7ce4: cc 50 03     call z,$0350
7ce7: 03           inc  bc
7ce8: 50           ld   d,b
7ce9: 50           ld   d,b
7cea: 03           inc  bc
7ceb: 03           inc  bc
7cec: 50           ld   d,b
7ced: 50           ld   d,b
7cee: 03           inc  bc
7cef: 03           inc  bc
7cf0: 50           ld   d,b
7cf1: 50           ld   d,b
7cf2: 03           inc  bc
7cf3: 03           inc  bc
7cf4: 03           inc  bc
7cf5: 03           inc  bc
7cf6: 03           inc  bc
7cf7: 03           inc  bc
7cf8: 50           ld   d,b
7cf9: 50           ld   d,b
7cfa: 03           inc  bc
7cfb: 03           inc  bc
7cfc: 50           ld   d,b
7cfd: 50           ld   d,b
7cfe: 03           inc  bc
7cff: 03           inc  bc
7d00: 50           ld   d,b
7d01: 50           ld   d,b
7d02: 03           inc  bc
7d03: cc 52 52     call z,$5252
7d06: 5c           ld   e,h
7d07: 03           inc  bc
7d08: 5d           ld   e,l
7d09: 52           ld   d,d
7d0a: 52           ld   d,d
7d0b: 52           ld   d,d
7d0c: 52           ld   d,d
7d0d: 52           ld   d,d
7d0e: 52           ld   d,d
7d0f: 52           ld   d,d
7d10: 57           ld   d,a
7d11: 5c           ld   e,h
7d12: 03           inc  bc
7d13: 03           inc  bc
7d14: 03           inc  bc
7d15: 03           inc  bc
7d16: 5d           ld   e,l
7d17: 57           ld   d,a
7d18: 52           ld   d,d
7d19: 52           ld   d,d
7d1a: 52           ld   d,d
7d1b: 52           ld   d,d
7d1c: 52           ld   d,d
7d1d: 52           ld   d,d
7d1e: 52           ld   d,d
7d1f: 52           ld   d,d
7d20: 52           ld   d,d
7d21: 52           ld   d,d
7d22: cc 60 60     call z,$6060
7d25: 60           ld   h,b
7d26: 60           ld   h,b
7d27: 60           ld   h,b
7d28: 60           ld   h,b
7d29: 60           ld   h,b
7d2a: 60           ld   h,b
7d2b: 60           ld   h,b
7d2c: 60           ld   h,b
7d2d: 60           ld   h,b
7d2e: 60           ld   h,b
7d2f: 60           ld   h,b
7d30: 60           ld   h,b
7d31: 60           ld   h,b
7d32: 60           ld   h,b
7d33: 60           ld   h,b
7d34: 60           ld   h,b
7d35: 60           ld   h,b
7d36: 60           ld   h,b
7d37: 60           ld   h,b
7d38: 60           ld   h,b
7d39: 60           ld   h,b
7d3a: 60           ld   h,b
7d3b: 60           ld   h,b
7d3c: 60           ld   h,b
7d3d: 60           ld   h,b
7d3e: 60           ld   h,b
7d3f: 60           ld   h,b
7d40: 60           ld   h,b
7d41: cc 62 62     call z,$6262
7d44: 62           ld   h,d
7d45: 62           ld   h,d
7d46: 62           ld   h,d
7d47: 62           ld   h,d
7d48: 62           ld   h,d
7d49: 62           ld   h,d
7d4a: 62           ld   h,d
7d4b: 62           ld   h,d
7d4c: 62           ld   h,d
7d4d: 62           ld   h,d
7d4e: 62           ld   h,d
7d4f: 62           ld   h,d
7d50: 62           ld   h,d
7d51: 62           ld   h,d
7d52: 62           ld   h,d
7d53: 62           ld   h,d
7d54: 62           ld   h,d
7d55: 62           ld   h,d
7d56: 62           ld   h,d
7d57: 62           ld   h,d
7d58: 62           ld   h,d
7d59: 62           ld   h,d
7d5a: 62           ld   h,d
7d5b: 62           ld   h,d
7d5c: 62           ld   h,d
7d5d: 62           ld   h,d
7d5e: 62           ld   h,d
7d5f: 62           ld   h,d
7d60: cc 61 61     call z,$6161
7d63: 61           ld   h,c
7d64: 61           ld   h,c
7d65: 61           ld   h,c
7d66: 61           ld   h,c
7d67: 61           ld   h,c
7d68: 61           ld   h,c
7d69: 61           ld   h,c
7d6a: 61           ld   h,c
7d6b: 61           ld   h,c
7d6c: 61           ld   h,c
7d6d: 61           ld   h,c
7d6e: 61           ld   h,c
7d6f: 61           ld   h,c
7d70: 61           ld   h,c
7d71: 61           ld   h,c
7d72: 61           ld   h,c
7d73: 61           ld   h,c
7d74: 61           ld   h,c
7d75: 61           ld   h,c
7d76: 61           ld   h,c
7d77: 61           ld   h,c
7d78: 61           ld   h,c
7d79: 61           ld   h,c
7d7a: 61           ld   h,c
7d7b: 61           ld   h,c
7d7c: 61           ld   h,c
7d7d: 61           ld   h,c
7d7e: 61           ld   h,c
7d7f: cc 64 64     call z,$6464
7d82: 64           ld   h,h
7d83: 64           ld   h,h
7d84: 64           ld   h,h
7d85: 64           ld   h,h
7d86: 64           ld   h,h
7d87: 64           ld   h,h
7d88: 64           ld   h,h
7d89: 64           ld   h,h
7d8a: 64           ld   h,h
7d8b: 64           ld   h,h
7d8c: 64           ld   h,h
7d8d: 64           ld   h,h
7d8e: 64           ld   h,h
7d8f: 64           ld   h,h
7d90: 64           ld   h,h
7d91: 64           ld   h,h
7d92: 64           ld   h,h
7d93: 64           ld   h,h
7d94: 64           ld   h,h
7d95: 64           ld   h,h
7d96: 64           ld   h,h
7d97: 64           ld   h,h
7d98: 64           ld   h,h
7d99: 64           ld   h,h
7d9a: 64           ld   h,h
7d9b: 64           ld   h,h
7d9c: 64           ld   h,h
7d9d: 64           ld   h,h
7d9e: cc 03 03     call z,$0303
7da1: 03           inc  bc
7da2: 03           inc  bc
7da3: 01 01 01     ld   bc,$0101
7da6: 01 01 01     ld   bc,$0101
7da9: 01 01 01     ld   bc,$0101
7dac: 03           inc  bc
7dad: 03           inc  bc
7dae: 03           inc  bc
7daf: 03           inc  bc
7db0: 03           inc  bc
7db1: 03           inc  bc
7db2: 03           inc  bc
7db3: 03           inc  bc
7db4: 03           inc  bc
7db5: 03           inc  bc
7db6: 03           inc  bc
7db7: 03           inc  bc
7db8: 03           inc  bc
7db9: 03           inc  bc
7dba: 03           inc  bc
7dbb: 03           inc  bc
7dbc: 03           inc  bc
7dbd: cc 69 69     call z,$6969
7dc0: 6a           ld   l,d
7dc1: 6a           ld   l,d
7dc2: 6a           ld   l,d
7dc3: 6a           ld   l,d
7dc4: 69           ld   l,c
7dc5: 69           ld   l,c
7dc6: 6a           ld   l,d
7dc7: 6a           ld   l,d
7dc8: 6a           ld   l,d
7dc9: 6a           ld   l,d
7dca: 69           ld   l,c
7dcb: 69           ld   l,c
7dcc: 6a           ld   l,d
7dcd: 6a           ld   l,d
7dce: 6a           ld   l,d
7dcf: 6a           ld   l,d
7dd0: 69           ld   l,c
7dd1: 69           ld   l,c
7dd2: 6a           ld   l,d
7dd3: 6a           ld   l,d
7dd4: 6a           ld   l,d
7dd5: 6a           ld   l,d
7dd6: 69           ld   l,c
7dd7: 69           ld   l,c
7dd8: 6a           ld   l,d
7dd9: 6a           ld   l,d
7dda: 6a           ld   l,d
7ddb: 6a           ld   l,d
7ddc: cc 6b 6b     call z,$6B6B
7ddf: 6c           ld   l,h
7de0: 6c           ld   l,h
7de1: 6c           ld   l,h
7de2: 6c           ld   l,h
7de3: 6b           ld   l,e
7de4: 6b           ld   l,e
7de5: 6c           ld   l,h
7de6: 6c           ld   l,h
7de7: 6c           ld   l,h
7de8: 6c           ld   l,h
7de9: 6b           ld   l,e
7dea: 6b           ld   l,e
7deb: 6c           ld   l,h
7dec: 6c           ld   l,h
7ded: 6c           ld   l,h
7dee: 6c           ld   l,h
7def: 6b           ld   l,e
7df0: 6b           ld   l,e
7df1: 6c           ld   l,h
7df2: 6c           ld   l,h
7df3: 6c           ld   l,h
7df4: 6c           ld   l,h
7df5: 6b           ld   l,e
7df6: 6b           ld   l,e
7df7: 6c           ld   l,h
7df8: 6c           ld   l,h
7df9: 6c           ld   l,h
7dfa: 6c           ld   l,h
7dfb: cc 64 64     call z,$6464
7dfe: 64           ld   h,h
7dff: 64           ld   h,h
7e00: 64           ld   h,h
7e01: 64           ld   h,h
7e02: 64           ld   h,h
7e03: 64           ld   h,h
7e04: 64           ld   h,h
7e05: 64           ld   h,h
7e06: 64           ld   h,h
7e07: 64           ld   h,h
7e08: 64           ld   h,h
7e09: 64           ld   h,h
7e0a: 64           ld   h,h
7e0b: 64           ld   h,h
7e0c: 03           inc  bc
7e0d: 03           inc  bc
7e0e: 03           inc  bc
7e0f: 03           inc  bc
7e10: 03           inc  bc
7e11: 03           inc  bc
7e12: 64           ld   h,h
7e13: 64           ld   h,h
7e14: 64           ld   h,h
7e15: 64           ld   h,h
7e16: 64           ld   h,h
7e17: 64           ld   h,h
7e18: 64           ld   h,h
7e19: 64           ld   h,h
7e1a: cc 6a 6a     call z,$6A6A
7e1d: 6a           ld   l,d
7e1e: 6a           ld   l,d
7e1f: 69           ld   l,c
7e20: 69           ld   l,c
7e21: 6a           ld   l,d
7e22: 6a           ld   l,d
7e23: 6a           ld   l,d
7e24: 6a           ld   l,d
7e25: 69           ld   l,c
7e26: 69           ld   l,c
7e27: 6a           ld   l,d
7e28: 6a           ld   l,d
7e29: 6a           ld   l,d
7e2a: 6a           ld   l,d
7e2b: 69           ld   l,c
7e2c: 69           ld   l,c
7e2d: 69           ld   l,c
7e2e: 69           ld   l,c
7e2f: 69           ld   l,c
7e30: 69           ld   l,c
7e31: 69           ld   l,c
7e32: 69           ld   l,c
7e33: 69           ld   l,c
7e34: 69           ld   l,c
7e35: 69           ld   l,c
7e36: 69           ld   l,c
7e37: 69           ld   l,c
7e38: 69           ld   l,c
7e39: cc 6c 6c     call z,$6C6C
7e3c: 6c           ld   l,h
7e3d: 6c           ld   l,h
7e3e: 6b           ld   l,e
7e3f: 6b           ld   l,e
7e40: 6c           ld   l,h
7e41: 6c           ld   l,h
7e42: 6c           ld   l,h
7e43: 6c           ld   l,h
7e44: 6b           ld   l,e
7e45: 6b           ld   l,e
7e46: 6c           ld   l,h
7e47: 6c           ld   l,h
7e48: 6c           ld   l,h
7e49: 6c           ld   l,h
7e4a: 6b           ld   l,e
7e4b: 6b           ld   l,e
7e4c: 6b           ld   l,e
7e4d: 6b           ld   l,e
7e4e: 6b           ld   l,e
7e4f: 6b           ld   l,e
7e50: 6b           ld   l,e
7e51: 6b           ld   l,e
7e52: 6b           ld   l,e
7e53: 6b           ld   l,e
7e54: 6b           ld   l,e
7e55: 6b           ld   l,e
7e56: 6b           ld   l,e
7e57: 6b           ld   l,e
7e58: cc 03 03     call z,$0303
7e5b: 03           inc  bc
7e5c: 03           inc  bc
7e5d: 03           inc  bc
7e5e: 03           inc  bc
7e5f: 03           inc  bc
7e60: 03           inc  bc
7e61: 03           inc  bc
7e62: 03           inc  bc
7e63: 03           inc  bc
7e64: 03           inc  bc
7e65: 03           inc  bc
7e66: 03           inc  bc
7e67: 03           inc  bc
7e68: 03           inc  bc
7e69: 03           inc  bc
7e6a: 03           inc  bc
7e6b: 03           inc  bc
7e6c: 03           inc  bc
7e6d: 03           inc  bc
7e6e: 03           inc  bc
7e6f: 64           ld   h,h
7e70: 64           ld   h,h
7e71: 64           ld   h,h
7e72: 64           ld   h,h
7e73: 64           ld   h,h
7e74: 64           ld   h,h
7e75: 64           ld   h,h
7e76: 64           ld   h,h
7e77: cc 00 00     call z,$0000
7e7a: 00           nop
7e7b: 00           nop
7e7c: 00           nop
7e7d: 00           nop
7e7e: 00           nop
7e7f: 00           nop
7e80: 00           nop
7e81: 00           nop
7e82: 00           nop
7e83: 00           nop
7e84: 00           nop
7e85: 00           nop
7e86: 00           nop
7e87: 00           nop
7e88: 6d           ld   l,l
7e89: 03           inc  bc
7e8a: 03           inc  bc
7e8b: 03           inc  bc
7e8c: 03           inc  bc
7e8d: 6e           ld   l,(hl)
7e8e: 00           nop
7e8f: 00           nop
7e90: 00           nop
7e91: 00           nop
7e92: 00           nop
7e93: 00           nop
7e94: 00           nop
7e95: 00           nop
7e96: cc 03 03     call z,$0303
7e99: 03           inc  bc
7e9a: 03           inc  bc
7e9b: 03           inc  bc
7e9c: 03           inc  bc
7e9d: 03           inc  bc
7e9e: 03           inc  bc
7e9f: 03           inc  bc
7ea0: 03           inc  bc
7ea1: 03           inc  bc
7ea2: 03           inc  bc
7ea3: 03           inc  bc
7ea4: 03           inc  bc
7ea5: 03           inc  bc
7ea6: 03           inc  bc
7ea7: 03           inc  bc
7ea8: 03           inc  bc
7ea9: 03           inc  bc
7eaa: 03           inc  bc
7eab: 03           inc  bc
7eac: 03           inc  bc
7ead: 00           nop
7eae: 00           nop
7eaf: 00           nop
7eb0: 00           nop
7eb1: 00           nop
7eb2: 00           nop
7eb3: 00           nop
7eb4: 00           nop
7eb5: 1f           rra
7eb6: 67           ld   h,a
7eb7: 68           ld   l,b
7eb8: 6c           ld   l,h
7eb9: 6c           ld   l,h
7eba: 6c           ld   l,h
7ebb: 67           ld   h,a
7ebc: 68           ld   l,b
7ebd: 67           ld   h,a
7ebe: 6c           ld   l,h
7ebf: 6c           ld   l,h
7ec0: 6c           ld   l,h
7ec1: 6c           ld   l,h
7ec2: 68           ld   l,b
7ec3: 6c           ld   l,h
7ec4: 6c           ld   l,h
7ec5: 67           ld   h,a
7ec6: 68           ld   l,b
7ec7: 6a           ld   l,d
7ec8: 6e           ld   l,(hl)
7ec9: 6e           ld   l,(hl)
7eca: 6e           ld   l,(hl)
7ecb: 6e           ld   l,(hl)
7ecc: 66           ld   h,(hl)
7ecd: 6c           ld   l,h
7ece: 6c           ld   l,h
7ecf: 67           ld   h,a
7ed0: 68           ld   l,b
7ed1: 67           ld   h,a
7ed2: 6c           ld   l,h
7ed3: 6c           ld   l,h
7ed4: 1f           rra
7ed5: 69           ld   l,c
7ed6: 69           ld   l,c
7ed7: 69           ld   l,c
7ed8: 69           ld   l,c
7ed9: 69           ld   l,c
7eda: 69           ld   l,c
7edb: 69           ld   l,c
7edc: 69           ld   l,c
7edd: 69           ld   l,c
7ede: 69           ld   l,c
7edf: 69           ld   l,c
7ee0: 69           ld   l,c
7ee1: 69           ld   l,c
7ee2: 69           ld   l,c
7ee3: 69           ld   l,c
7ee4: 69           ld   l,c
7ee5: 69           ld   l,c
7ee6: 6b           ld   l,e
7ee7: 61           ld   h,c
7ee8: 61           ld   h,c
7ee9: 61           ld   h,c
7eea: 61           ld   h,c
7eeb: 6d           ld   l,l
7eec: 69           ld   l,c
7eed: 69           ld   l,c
7eee: 69           ld   l,c
7eef: 69           ld   l,c
7ef0: 69           ld   l,c
7ef1: 69           ld   l,c
7ef2: 69           ld   l,c
7ef3: cc 51 51     call z,$5151
7ef6: 51           ld   d,c
7ef7: 51           ld   d,c
7ef8: 51           ld   d,c
7ef9: 51           ld   d,c
7efa: 51           ld   d,c
7efb: 51           ld   d,c
7efc: 51           ld   d,c
7efd: 51           ld   d,c
7efe: 51           ld   d,c
7eff: 51           ld   d,c
7f00: 56           ld   d,(hl)
7f01: 5a           ld   e,d
7f02: 03           inc  bc
7f03: 03           inc  bc
7f04: 03           inc  bc
7f05: 03           inc  bc
7f06: 5b           ld   e,e
7f07: 56           ld   d,(hl)
7f08: 51           ld   d,c
7f09: 51           ld   d,c
7f0a: 51           ld   d,c
7f0b: 51           ld   d,c
7f0c: 51           ld   d,c
7f0d: 51           ld   d,c
7f0e: 51           ld   d,c
7f0f: 51           ld   d,c
7f10: 51           ld   d,c
7f11: 51           ld   d,c
7f12: cc 52 52     call z,$5252
7f15: 52           ld   d,d
7f16: 52           ld   d,d
7f17: 52           ld   d,d
7f18: 52           ld   d,d
7f19: 52           ld   d,d
7f1a: 52           ld   d,d
7f1b: 52           ld   d,d
7f1c: 52           ld   d,d
7f1d: 52           ld   d,d
7f1e: 52           ld   d,d
7f1f: 52           ld   d,d
7f20: 52           ld   d,d
7f21: 52           ld   d,d
7f22: 52           ld   d,d
7f23: 52           ld   d,d
7f24: 52           ld   d,d
7f25: 52           ld   d,d
7f26: 52           ld   d,d
7f27: 52           ld   d,d
7f28: 52           ld   d,d
7f29: 52           ld   d,d
7f2a: 52           ld   d,d
7f2b: 52           ld   d,d
7f2c: 52           ld   d,d
7f2d: 52           ld   d,d
7f2e: 52           ld   d,d
7f2f: 52           ld   d,d
7f30: 52           ld   d,d
7f31: 8f           adc  a,a
7f32: 64           ld   h,h
7f33: 64           ld   h,h
7f34: 64           ld   h,h
7f35: 64           ld   h,h
7f36: 64           ld   h,h
7f37: 64           ld   h,h
7f38: 64           ld   h,h
7f39: 64           ld   h,h
7f3a: 64           ld   h,h
7f3b: 64           ld   h,h
7f3c: 64           ld   h,h
7f3d: 64           ld   h,h
7f3e: 64           ld   h,h
7f3f: 64           ld   h,h
7f40: 64           ld   h,h
7f41: 64           ld   h,h
7f42: 64           ld   h,h
7f43: 64           ld   h,h
7f44: 64           ld   h,h
7f45: 64           ld   h,h
7f46: 64           ld   h,h
7f47: 64           ld   h,h
7f48: 64           ld   h,h
7f49: 64           ld   h,h
7f4a: 68           ld   l,b
7f4b: 69           ld   l,c
7f4c: 69           ld   l,c
7f4d: 69           ld   l,c
7f4e: 69           ld   l,c
7f4f: 69           ld   l,c
7f50: 9c           sbc  a,h
7f51: 66           ld   h,(hl)
7f52: 67           ld   h,a
7f53: 66           ld   h,(hl)
7f54: 67           ld   h,a
7f55: 66           ld   h,(hl)
7f56: 67           ld   h,a
7f57: 66           ld   h,(hl)
7f58: 67           ld   h,a
7f59: 66           ld   h,(hl)
7f5a: 67           ld   h,a
7f5b: 66           ld   h,(hl)
7f5c: 67           ld   h,a
7f5d: 66           ld   h,(hl)
7f5e: 67           ld   h,a
7f5f: 66           ld   h,(hl)
7f60: 67           ld   h,a
7f61: 66           ld   h,(hl)
7f62: 67           ld   h,a
7f63: 03           inc  bc
7f64: 03           inc  bc
7f65: 03           inc  bc
7f66: 03           inc  bc
7f67: 03           inc  bc
7f68: 03           inc  bc
7f69: 03           inc  bc
7f6a: 03           inc  bc
7f6b: 03           inc  bc
7f6c: 03           inc  bc
7f6d: 03           inc  bc
7f6e: 03           inc  bc
7f6f: 9c           sbc  a,h
7f70: 67           ld   h,a
7f71: 66           ld   h,(hl)
7f72: 67           ld   h,a
7f73: 66           ld   h,(hl)
7f74: 67           ld   h,a
7f75: 66           ld   h,(hl)
7f76: 67           ld   h,a
7f77: 66           ld   h,(hl)
7f78: 67           ld   h,a
7f79: 66           ld   h,(hl)
7f7a: 67           ld   h,a
7f7b: 66           ld   h,(hl)
7f7c: 67           ld   h,a
7f7d: 66           ld   h,(hl)
7f7e: 67           ld   h,a
7f7f: 66           ld   h,(hl)
7f80: 67           ld   h,a
7f81: 66           ld   h,(hl)
7f82: 03           inc  bc
7f83: 03           inc  bc
7f84: 03           inc  bc
7f85: 03           inc  bc
7f86: 03           inc  bc
7f87: 03           inc  bc
7f88: 03           inc  bc
7f89: 03           inc  bc
7f8a: 03           inc  bc
7f8b: 03           inc  bc
7f8c: 03           inc  bc
7f8d: 03           inc  bc
7f8e: 1f           rra
7f8f: 95           sub  l
7f90: 95           sub  l
7f91: 95           sub  l
7f92: 95           sub  l
7f93: 95           sub  l
7f94: 95           sub  l
7f95: 95           sub  l
7f96: 95           sub  l
7f97: 95           sub  l
7f98: 95           sub  l
7f99: 95           sub  l
7f9a: 95           sub  l
7f9b: 95           sub  l
7f9c: 95           sub  l
7f9d: 95           sub  l
7f9e: 95           sub  l
7f9f: 95           sub  l
7fa0: 95           sub  l
7fa1: 94           sub  h
7fa2: 95           sub  l
7fa3: 95           sub  l
7fa4: 95           sub  l
7fa5: 95           sub  l
7fa6: 95           sub  l
7fa7: 95           sub  l
7fa8: 95           sub  l
7fa9: 95           sub  l
7faa: 95           sub  l
7fab: 95           sub  l
7fac: 95           sub  l
7fad: 1f           rra
7fae: 61           ld   h,c
7faf: 61           ld   h,c
7fb0: 61           ld   h,c
7fb1: 61           ld   h,c
7fb2: 61           ld   h,c
7fb3: 61           ld   h,c
7fb4: 61           ld   h,c
7fb5: 61           ld   h,c
7fb6: 95           sub  l
7fb7: 95           sub  l
7fb8: 95           sub  l
7fb9: 95           sub  l
7fba: 95           sub  l
7fbb: 95           sub  l
7fbc: 95           sub  l
7fbd: 95           sub  l
7fbe: 95           sub  l
7fbf: 95           sub  l
7fc0: 97           sub  a
7fc1: 61           ld   h,c
7fc2: 61           ld   h,c
7fc3: 61           ld   h,c
7fc4: 61           ld   h,c
7fc5: 61           ld   h,c
7fc6: 61           ld   h,c
7fc7: 61           ld   h,c
7fc8: 61           ld   h,c
7fc9: 61           ld   h,c
7fca: 61           ld   h,c
7fcb: 61           ld   h,c
7fcc: 1f           rra
7fcd: 61           ld   h,c
7fce: 61           ld   h,c
7fcf: 61           ld   h,c
7fd0: 61           ld   h,c
7fd1: 61           ld   h,c
7fd2: 61           ld   h,c
7fd3: 61           ld   h,c
7fd4: 61           ld   h,c
7fd5: 61           ld   h,c
7fd6: 61           ld   h,c
7fd7: 61           ld   h,c
7fd8: 61           ld   h,c
7fd9: 61           ld   h,c
7fda: 61           ld   h,c
7fdb: 61           ld   h,c
7fdc: 61           ld   h,c
7fdd: 61           ld   h,c
7fde: 61           ld   h,c
7fdf: 61           ld   h,c
7fe0: 61           ld   h,c
7fe1: 64           ld   h,h
7fe2: 64           ld   h,h
7fe3: 64           ld   h,h
7fe4: 64           ld   h,h
7fe5: 64           ld   h,h
7fe6: 64           ld   h,h
7fe7: 64           ld   h,h
7fe8: 64           ld   h,h
7fe9: 64           ld   h,h
7fea: 64           ld   h,h
7feb: 1f           rra
7fec: 61           ld   h,c
7fed: 61           ld   h,c
7fee: 61           ld   h,c
7fef: 61           ld   h,c
7ff0: 61           ld   h,c
7ff1: 61           ld   h,c
7ff2: 61           ld   h,c
7ff3: 61           ld   h,c
7ff4: 61           ld   h,c
7ff5: 61           ld   h,c
7ff6: 61           ld   h,c
7ff7: 61           ld   h,c
7ff8: 61           ld   h,c
7ff9: 61           ld   h,c
7ffa: 61           ld   h,c
7ffb: 61           ld   h,c
7ffc: 61           ld   h,c
7ffd: 61           ld   h,c
7ffe: 61           ld   h,c
7fff: 61           ld   h,c
8000: 64           ld   h,h
8001: 70           ld   (hl),b
8002: 71           ld   (hl),c
8003: 74           ld   (hl),h
8004: 75           ld   (hl),l
8005: 78           ld   a,b
8006: 79           ld   a,c
8007: 79           ld   a,c
8008: 79           ld   a,c
8009: 79           ld   a,c
800a: 1f           rra
800b: 64           ld   h,h
800c: 64           ld   h,h
800d: 64           ld   h,h
800e: 64           ld   h,h
800f: 64           ld   h,h
8010: 64           ld   h,h
8011: 64           ld   h,h
8012: 64           ld   h,h
8013: 64           ld   h,h
8014: 64           ld   h,h
8015: 64           ld   h,h
8016: 64           ld   h,h
8017: 64           ld   h,h
8018: 64           ld   h,h
8019: 64           ld   h,h
801a: 64           ld   h,h
801b: 64           ld   h,h
801c: 64           ld   h,h
801d: 64           ld   h,h
801e: 64           ld   h,h
801f: 64           ld   h,h
8020: 72           ld   (hl),d
8021: 73           ld   (hl),e
8022: 76           halt
8023: 77           ld   (hl),a
8024: 7a           ld   a,d
8025: 7b           ld   a,e
8026: 61           ld   h,c
8027: 61           ld   h,c
8028: 61           ld   h,c
8029: 1f           rra
802a: 64           ld   h,h
802b: 64           ld   h,h
802c: 64           ld   h,h
802d: 64           ld   h,h
802e: 64           ld   h,h
802f: 64           ld   h,h
8030: 64           ld   h,h
8031: 64           ld   h,h
8032: 64           ld   h,h
8033: 64           ld   h,h
8034: 64           ld   h,h
8035: 64           ld   h,h
8036: 64           ld   h,h
8037: 64           ld   h,h
8038: 64           ld   h,h
8039: 64           ld   h,h
803a: 64           ld   h,h
803b: 64           ld   h,h
803c: 64           ld   h,h
803d: 64           ld   h,h
803e: 64           ld   h,h
803f: 7c           ld   a,h
8040: 7d           ld   a,l
8041: 80           add  a,b
8042: 81           add  a,c
8043: 84           add  a,h
8044: 85           add  a,l
8045: 61           ld   h,c
8046: 61           ld   h,c
8047: 61           ld   h,c
8048: 1f           rra
8049: 61           ld   h,c
804a: 61           ld   h,c
804b: 61           ld   h,c
804c: 61           ld   h,c
804d: 61           ld   h,c
804e: 61           ld   h,c
804f: 61           ld   h,c
8050: 61           ld   h,c
8051: 61           ld   h,c
8052: 61           ld   h,c
8053: 61           ld   h,c
8054: 61           ld   h,c
8055: 61           ld   h,c
8056: 61           ld   h,c
8057: 61           ld   h,c
8058: 64           ld   h,h
8059: 64           ld   h,h
805a: 61           ld   h,c
805b: 61           ld   h,c
805c: 61           ld   h,c
805d: 64           ld   h,h
805e: 7e           ld   a,(hl)
805f: 7f           ld   a,a
8060: 82           add  a,d
8061: 83           add  a,e
8062: 86           add  a,(hl)
8063: 87           add  a,a
8064: 61           ld   h,c
8065: 61           ld   h,c
8066: 61           ld   h,c
8067: 1f           rra
8068: 98           sbc  a,b
8069: 98           sbc  a,b
806a: 98           sbc  a,b
806b: 98           sbc  a,b
806c: 98           sbc  a,b
806d: 98           sbc  a,b
806e: 98           sbc  a,b
806f: 98           sbc  a,b
8070: 61           ld   h,c
8071: 61           ld   h,c
8072: 61           ld   h,c
8073: 61           ld   h,c
8074: 61           ld   h,c
8075: 61           ld   h,c
8076: 61           ld   h,c
8077: 64           ld   h,h
8078: 64           ld   h,h
8079: 61           ld   h,c
807a: 61           ld   h,c
807b: 61           ld   h,c
807c: 64           ld   h,h
807d: 88           adc  a,b
807e: 89           adc  a,c
807f: 8c           adc  a,h
8080: 8c           adc  a,h
8081: 8c           adc  a,h
8082: 8c           adc  a,h
8083: 8e           adc  a,(hl)
8084: 61           ld   h,c
8085: 61           ld   h,c
8086: 1f           rra
8087: 98           sbc  a,b
8088: 98           sbc  a,b
8089: 98           sbc  a,b
808a: 98           sbc  a,b
808b: 98           sbc  a,b
808c: 98           sbc  a,b
808d: 98           sbc  a,b
808e: 98           sbc  a,b
808f: 98           sbc  a,b
8090: 98           sbc  a,b
8091: 98           sbc  a,b
8092: 98           sbc  a,b
8093: 99           sbc  a,c
8094: 61           ld   h,c
8095: 61           ld   h,c
8096: 64           ld   h,h
8097: 64           ld   h,h
8098: 61           ld   h,c
8099: 61           ld   h,c
809a: 61           ld   h,c
809b: 64           ld   h,h
809c: 8a           adc  a,d
809d: 8b           adc  a,e
809e: 60           ld   h,b
809f: 60           ld   h,b
80a0: 60           ld   h,b
80a1: 60           ld   h,b
80a2: 60           ld   h,b
80a3: 91           sub  c
80a4: 61           ld   h,c
80a5: 1f           rra
80a6: 96           sub  (hl)
80a7: 96           sub  (hl)
80a8: 96           sub  (hl)
80a9: 96           sub  (hl)
80aa: 96           sub  (hl)
80ab: 96           sub  (hl)
80ac: 96           sub  (hl)
80ad: 96           sub  (hl)
80ae: 96           sub  (hl)
80af: 96           sub  (hl)
80b0: 96           sub  (hl)
80b1: 96           sub  (hl)
80b2: 96           sub  (hl)
80b3: 61           ld   h,c
80b4: 61           ld   h,c
80b5: 64           ld   h,h
80b6: 64           ld   h,h
80b7: 61           ld   h,c
80b8: 61           ld   h,c
80b9: 61           ld   h,c
80ba: 61           ld   h,c
80bb: 61           ld   h,c
80bc: 61           ld   h,c
80bd: 8f           adc  a,a
80be: 5f           ld   e,a
80bf: 5f           ld   e,a
80c0: 60           ld   h,b
80c1: 60           ld   h,b
80c2: 91           sub  c
80c3: 61           ld   h,c
80c4: 1f           rra
80c5: 95           sub  l
80c6: 95           sub  l
80c7: 95           sub  l
80c8: 95           sub  l
80c9: 95           sub  l
80ca: 95           sub  l
80cb: 95           sub  l
80cc: 95           sub  l
80cd: 95           sub  l
80ce: 95           sub  l
80cf: 95           sub  l
80d0: 95           sub  l
80d1: 97           sub  a
80d2: 61           ld   h,c
80d3: 61           ld   h,c
80d4: 64           ld   h,h
80d5: 64           ld   h,h
80d6: 61           ld   h,c
80d7: 61           ld   h,c
80d8: 61           ld   h,c
80d9: 61           ld   h,c
80da: 61           ld   h,c
80db: 61           ld   h,c
80dc: 61           ld   h,c
80dd: 61           ld   h,c
80de: 61           ld   h,c
80df: 64           ld   h,h
80e0: 64           ld   h,h
80e1: 91           sub  c
80e2: 61           ld   h,c
80e3: 1f           rra
80e4: a2           and  d
80e5: a2           and  d
80e6: a2           and  d
80e7: a2           and  d
80e8: a2           and  d
80e9: a2           and  d
80ea: a2           and  d
80eb: a2           and  d
80ec: a2           and  d
80ed: a2           and  d
80ee: a2           and  d
80ef: a2           and  d
80f0: a2           and  d
80f1: a2           and  d
80f2: a2           and  d
80f3: a2           and  d
80f4: a2           and  d
80f5: a2           and  d
80f6: a2           and  d
80f7: a2           and  d
80f8: a2           and  d
80f9: a2           and  d
80fa: a2           and  d
80fb: a2           and  d
80fc: a4           and  h
80fd: 61           ld   h,c
80fe: 64           ld   h,h
80ff: 64           ld   h,h
8100: 91           sub  c
8101: 61           ld   h,c
8102: 1f           rra
8103: 61           ld   h,c
8104: 61           ld   h,c
8105: 61           ld   h,c
8106: 61           ld   h,c
8107: 61           ld   h,c
8108: 61           ld   h,c
8109: 61           ld   h,c
810a: 61           ld   h,c
810b: 61           ld   h,c
810c: 61           ld   h,c
810d: 61           ld   h,c
810e: 61           ld   h,c
810f: 61           ld   h,c
8110: 61           ld   h,c
8111: 61           ld   h,c
8112: 61           ld   h,c
8113: 61           ld   h,c
8114: 61           ld   h,c
8115: 61           ld   h,c
8116: 61           ld   h,c
8117: 61           ld   h,c
8118: 61           ld   h,c
8119: 61           ld   h,c
811a: 61           ld   h,c
811b: a5           and  l
811c: 61           ld   h,c
811d: 64           ld   h,h
811e: 64           ld   h,h
811f: 91           sub  c
8120: 61           ld   h,c
8121: 1f           rra
8122: 93           sub  e
8123: 93           sub  e
8124: 93           sub  e
8125: 93           sub  e
8126: 93           sub  e
8127: 93           sub  e
8128: 93           sub  e
8129: 93           sub  e
812a: 93           sub  e
812b: 93           sub  e
812c: 93           sub  e
812d: 93           sub  e
812e: 93           sub  e
812f: 93           sub  e
8130: 93           sub  e
8131: 93           sub  e
8132: 93           sub  e
8133: 93           sub  e
8134: 93           sub  e
8135: 93           sub  e
8136: 93           sub  e
8137: 93           sub  e
8138: 93           sub  e
8139: 93           sub  e
813a: 61           ld   h,c
813b: 61           ld   h,c
813c: 64           ld   h,h
813d: 64           ld   h,h
813e: 91           sub  c
813f: 61           ld   h,c
8140: 1f           rra
8141: 61           ld   h,c
8142: 61           ld   h,c
8143: 61           ld   h,c
8144: 61           ld   h,c
8145: 61           ld   h,c
8146: 61           ld   h,c
8147: 61           ld   h,c
8148: 61           ld   h,c
8149: 61           ld   h,c
814a: 61           ld   h,c
814b: 61           ld   h,c
814c: 61           ld   h,c
814d: 61           ld   h,c
814e: 61           ld   h,c
814f: 61           ld   h,c
8150: 61           ld   h,c
8151: 61           ld   h,c
8152: 61           ld   h,c
8153: 61           ld   h,c
8154: 61           ld   h,c
8155: 61           ld   h,c
8156: 61           ld   h,c
8157: 61           ld   h,c
8158: 61           ld   h,c
8159: 61           ld   h,c
815a: 61           ld   h,c
815b: 64           ld   h,h
815c: 64           ld   h,h
815d: 90           sub  b
815e: 60           ld   h,b
815f: 1f           rra
8160: 93           sub  e
8161: 93           sub  e
8162: 93           sub  e
8163: 93           sub  e
8164: 93           sub  e
8165: 93           sub  e
8166: 93           sub  e
8167: 93           sub  e
8168: 93           sub  e
8169: 93           sub  e
816a: 93           sub  e
816b: 93           sub  e
816c: 61           ld   h,c
816d: 61           ld   h,c
816e: 61           ld   h,c
816f: 61           ld   h,c
8170: 61           ld   h,c
8171: 61           ld   h,c
8172: 61           ld   h,c
8173: 61           ld   h,c
8174: 61           ld   h,c
8175: 61           ld   h,c
8176: 61           ld   h,c
8177: 61           ld   h,c
8178: 61           ld   h,c
8179: 61           ld   h,c
817a: 64           ld   h,h
817b: 64           ld   h,h
817c: 64           ld   h,h
817d: 90           sub  b
817e: 1f           rra
817f: 61           ld   h,c
8180: 61           ld   h,c
8181: 61           ld   h,c
8182: 61           ld   h,c
8183: 61           ld   h,c
8184: 61           ld   h,c
8185: 61           ld   h,c
8186: 61           ld   h,c
8187: 61           ld   h,c
8188: 61           ld   h,c
8189: 61           ld   h,c
818a: 61           ld   h,c
818b: a4           and  h
818c: 61           ld   h,c
818d: 9b           sbc  a,e
818e: 9c           sbc  a,h
818f: 9c           sbc  a,h
8190: 9e           sbc  a,(hl)
8191: 61           ld   h,c
8192: 61           ld   h,c
8193: 9b           sbc  a,e
8194: 9c           sbc  a,h
8195: 9c           sbc  a,h
8196: 9e           sbc  a,(hl)
8197: 61           ld   h,c
8198: 61           ld   h,c
8199: 64           ld   h,h
819a: 64           ld   h,h
819b: 64           ld   h,h
819c: 64           ld   h,h
819d: 1f           rra
819e: a3           and  e
819f: a3           and  e
81a0: a3           and  e
81a1: a3           and  e
81a2: a3           and  e
81a3: a3           and  e
81a4: a3           and  e
81a5: a3           and  e
81a6: a3           and  e
81a7: a3           and  e
81a8: a3           and  e
81a9: a3           and  e
81aa: a5           and  l
81ab: 61           ld   h,c
81ac: 9d           sbc  a,l
81ad: 61           ld   h,c
81ae: 61           ld   h,c
81af: 9f           sbc  a,a
81b0: 61           ld   h,c
81b1: 61           ld   h,c
81b2: 9d           sbc  a,l
81b3: 61           ld   h,c
81b4: 61           ld   h,c
81b5: 9f           sbc  a,a
81b6: 61           ld   h,c
81b7: 61           ld   h,c
81b8: 61           ld   h,c
81b9: 61           ld   h,c
81ba: 61           ld   h,c
81bb: 61           ld   h,c
81bc: 1f           rra
81bd: 98           sbc  a,b
81be: 98           sbc  a,b
81bf: 98           sbc  a,b
81c0: 98           sbc  a,b
81c1: 98           sbc  a,b
81c2: 98           sbc  a,b
81c3: 98           sbc  a,b
81c4: 98           sbc  a,b
81c5: 98           sbc  a,b
81c6: 98           sbc  a,b
81c7: 98           sbc  a,b
81c8: 98           sbc  a,b
81c9: 99           sbc  a,c
81ca: 61           ld   h,c
81cb: 9d           sbc  a,l
81cc: 61           ld   h,c
81cd: 61           ld   h,c
81ce: 9f           sbc  a,a
81cf: 61           ld   h,c
81d0: 61           ld   h,c
81d1: 9d           sbc  a,l
81d2: 61           ld   h,c
81d3: 61           ld   h,c
81d4: 9f           sbc  a,a
81d5: 61           ld   h,c
81d6: 61           ld   h,c
81d7: 61           ld   h,c
81d8: 61           ld   h,c
81d9: 61           ld   h,c
81da: 61           ld   h,c
81db: 1f           rra
81dc: 98           sbc  a,b
81dd: 98           sbc  a,b
81de: 98           sbc  a,b
81df: 98           sbc  a,b
81e0: 98           sbc  a,b
81e1: 98           sbc  a,b
81e2: 98           sbc  a,b
81e3: 98           sbc  a,b
81e4: 98           sbc  a,b
81e5: 98           sbc  a,b
81e6: 98           sbc  a,b
81e7: 98           sbc  a,b
81e8: 9a           sbc  a,d
81e9: 98           sbc  a,b
81ea: a0           and  b
81eb: 98           sbc  a,b
81ec: 98           sbc  a,b
81ed: a1           and  c
81ee: 98           sbc  a,b
81ef: 98           sbc  a,b
81f0: a0           and  b
81f1: 98           sbc  a,b
81f2: 98           sbc  a,b
81f3: a1           and  c
81f4: 98           sbc  a,b
81f5: 98           sbc  a,b
81f6: 98           sbc  a,b
81f7: 98           sbc  a,b
81f8: 98           sbc  a,b
81f9: 98           sbc  a,b
81fa: eb           ex   de,hl
81fb: 1c           inc  e
81fc: 1d           dec  e
81fd: 20 21        jr   nz,$8220
81ff: 24           inc  h
8200: 25           dec  h
8201: 28 29        jr   z,$822C
8203: 2c           inc  l
8204: 2d           dec  l
8205: 30 31        jr   nc,$8238
8207: 34           inc  (hl)
8208: 35           dec  (hl)
8209: 38 39        jr   c,$8244
820b: f8           ret  m
820c: f9           ld   sp,hl
820d: 00           nop
820e: 01 04 05     ld   bc,$0504
8211: 08           ex   af,af'
8212: 09           add  hl,bc
8213: 0c           inc  c
8214: 0d           dec  c
8215: 10 11        djnz $8228
8217: 14           inc  d
8218: 15           dec  d
8219: eb           ex   de,hl
821a: 1e 1f        ld   e,$1F
821c: 22 23 26     ld   ($2623),hl
821f: 27           daa
8220: 2a 2b 2e     ld   hl,($2E2B)
8223: 2f           cpl
8224: 32 33 36     ld   ($3633),a
8227: 37           scf
8228: 3a 3b fa     ld   a,($FA3B)
822b: fb           ei
822c: 02           ld   (bc),a
822d: 03           inc  bc
822e: 06 07        ld   b,$07
8230: 0a           ld   a,(bc)
8231: 0b           dec  bc
8232: 0e 0f        ld   c,$0F
8234: 12           ld   (de),a
8235: 13           inc  de
8236: 16 17        ld   d,$17
8238: e9           jp   (hl)
8239: 14           inc  d
823a: 15           dec  d
823b: 18 19        jr   $8256
823d: 1c           inc  e
823e: 1d           dec  e
823f: 20 21        jr   nz,$8262
8241: 24           inc  h
8242: 25           dec  h
8243: 28 29        jr   z,$826E
8245: 2c           inc  l
8246: 2d           dec  l
8247: 30 31        jr   nc,$827A
8249: 34           inc  (hl)
824a: 35           dec  (hl)
824b: 38 39        jr   c,$8286
824d: 3c           inc  a
824e: 3d           dec  a
824f: 00           nop
8250: 01 04 05     ld   bc,$0504
8253: 08           ex   af,af'
8254: 09           add  hl,bc
8255: 0c           inc  c
8256: 0d           dec  c
8257: e9           jp   (hl)
8258: 16 17        ld   d,$17
825a: 1a           ld   a,(de)
825b: 1b           dec  de
825c: 1e 1f        ld   e,$1F
825e: 22 23 26     ld   ($2623),hl
8261: 27           daa
8262: 2a 2b 2e     ld   hl,($2E2B)
8265: 2f           cpl
8266: 32 33 36     ld   ($3633),a
8269: 37           scf
826a: 3a 3b 3e     ld   a,($3E3B)
826d: 3f           ccf
826e: 02           ld   (bc),a
826f: 03           inc  bc
8270: 06 07        ld   b,$07
8272: 0a           ld   a,(bc)
8273: 0b           dec  bc
8274: 0e 0f        ld   c,$0F
8276: c9           ret
8277: 94           sub  h
8278: 94           sub  h
8279: 94           sub  h
827a: a5           and  l
827b: 94           sub  h
827c: 95           sub  l
827d: 94           sub  h
827e: 94           sub  h
827f: 94           sub  h
8280: 94           sub  h
8281: 95           sub  l
8282: 94           sub  h
8283: a0           and  b
8284: a1           and  c
8285: 92           sub  d
8286: 93           sub  e
8287: 94           sub  h
8288: 94           sub  h
8289: 94           sub  h
828a: 94           sub  h
828b: 95           sub  l
828c: 94           sub  h
828d: a5           and  l
828e: 94           sub  h
828f: 94           sub  h
8290: 95           sub  l
8291: 94           sub  h
8292: 94           sub  h
8293: 94           sub  h
8294: 94           sub  h
8295: c9           ret
8296: 96           sub  (hl)
8297: 97           sub  a
8298: 96           sub  (hl)
8299: 97           sub  a
829a: 96           sub  (hl)
829b: 97           sub  a
829c: 96           sub  (hl)
829d: 97           sub  a
829e: 96           sub  (hl)
829f: 97           sub  a
82a0: 96           sub  (hl)
82a1: 97           sub  a
82a2: a2           and  d
82a3: a3           and  e
82a4: 90           sub  b
82a5: 91           sub  c
82a6: 96           sub  (hl)
82a7: 97           sub  a
82a8: 96           sub  (hl)
82a9: 97           sub  a
82aa: 96           sub  (hl)
82ab: 97           sub  a
82ac: 96           sub  (hl)
82ad: 97           sub  a
82ae: 96           sub  (hl)
82af: 97           sub  a
82b0: 96           sub  (hl)
82b1: 97           sub  a
82b2: 96           sub  (hl)
82b3: 97           sub  a
82b4: c9           ret
82b5: 92           sub  d
82b6: 93           sub  e
82b7: 92           sub  d
82b8: 93           sub  e
82b9: 91           sub  c
82ba: a6           and  (hl)
82bb: a7           and  a
82bc: 90           sub  b
82bd: 92           sub  d
82be: 93           sub  e
82bf: 92           sub  d
82c0: 93           sub  e
82c1: 91           sub  c
82c2: 90           sub  b
82c3: 92           sub  d
82c4: 93           sub  e
82c5: 92           sub  d
82c6: 93           sub  e
82c7: 91           sub  c
82c8: 90           sub  b
82c9: 92           sub  d
82ca: 93           sub  e
82cb: 92           sub  d
82cc: 93           sub  e
82cd: 91           sub  c
82ce: a6           and  (hl)
82cf: a7           and  a
82d0: 93           sub  e
82d1: 92           sub  d
82d2: a6           and  (hl)
82d3: c9           ret
82d4: 90           sub  b
82d5: 91           sub  c
82d6: 93           sub  e
82d7: 92           sub  d
82d8: 90           sub  b
82d9: 92           sub  d
82da: 93           sub  e
82db: 91           sub  c
82dc: 90           sub  b
82dd: 91           sub  c
82de: 90           sub  b
82df: 92           sub  d
82e0: 93           sub  e
82e1: 91           sub  c
82e2: 90           sub  b
82e3: 92           sub  d
82e4: 90           sub  b
82e5: 91           sub  c
82e6: a6           and  (hl)
82e7: a7           and  a
82e8: 90           sub  b
82e9: 91           sub  c
82ea: 93           sub  e
82eb: 91           sub  c
82ec: 93           sub  e
82ed: 92           sub  d
82ee: 90           sub  b
82ef: 91           sub  c
82f0: 90           sub  b
82f1: 92           sub  d
82f2: c9           ret
82f3: 92           sub  d
82f4: 93           sub  e
82f5: 91           sub  c
82f6: 90           sub  b
82f7: 91           sub  c
82f8: 93           sub  e
82f9: 92           sub  d
82fa: 90           sub  b
82fb: 92           sub  d
82fc: 93           sub  e
82fd: 92           sub  d
82fe: 90           sub  b
82ff: 91           sub  c
8300: 93           sub  e
8301: 92           sub  d
8302: 90           sub  b
8303: 91           sub  c
8304: 93           sub  e
8305: 91           sub  c
8306: 93           sub  e
8307: 92           sub  d
8308: 93           sub  e
8309: 92           sub  d
830a: 93           sub  e
830b: 91           sub  c
830c: 90           sub  b
830d: 92           sub  d
830e: 90           sub  b
830f: 92           sub  d
8310: 93           sub  e
8311: c9           ret
8312: 94           sub  h
8313: 94           sub  h
8314: 94           sub  h
8315: a5           and  l
8316: a5           and  l
8317: 94           sub  h
8318: 94           sub  h
8319: 95           sub  l
831a: 94           sub  h
831b: 94           sub  h
831c: 95           sub  l
831d: 94           sub  h
831e: a4           and  h
831f: 92           sub  d
8320: 93           sub  e
8321: 91           sub  c
8322: 94           sub  h
8323: 94           sub  h
8324: 95           sub  l
8325: 94           sub  h
8326: 94           sub  h
8327: 94           sub  h
8328: 94           sub  h
8329: 94           sub  h
832a: 94           sub  h
832b: 94           sub  h
832c: 94           sub  h
832d: 95           sub  l
832e: 94           sub  h
832f: 94           sub  h
8330: c9           ret
8331: ac           xor  h
8332: ad           xor  l
8333: ac           xor  h
8334: ad           xor  l
8335: ac           xor  h
8336: ad           xor  l
8337: ac           xor  h
8338: ad           xor  l
8339: ac           xor  h
833a: ad           xor  l
833b: ac           xor  h
833c: ad           xor  l
833d: ae           xor  (hl)
833e: af           xor  a
833f: ac           xor  h
8340: ad           xor  l
8341: ac           xor  h
8342: ad           xor  l
8343: ac           xor  h
8344: ad           xor  l
8345: ac           xor  h
8346: ad           xor  l
8347: ac           xor  h
8348: ad           xor  l
8349: ac           xor  h
834a: ad           xor  l
834b: ac           xor  h
834c: ad           xor  l
834d: ac           xor  h
834e: ad           xor  l
834f: c9           ret
8350: b0           or   b
8351: b1           or   c
8352: b2           or   d
8353: b3           or   e
8354: b0           or   b
8355: b1           or   c
8356: b3           or   e
8357: b2           or   d
8358: b3           or   e
8359: b0           or   b
835a: b1           or   c
835b: b1           or   c
835c: b2           or   d
835d: b1           or   c
835e: b3           or   e
835f: b0           or   b
8360: b1           or   c
8361: b2           or   d
8362: b3           or   e
8363: b2           or   d
8364: b3           or   e
8365: b2           or   d
8366: b1           or   c
8367: b0           or   b
8368: b1           or   c
8369: b2           or   d
836a: b3           or   e
836b: b0           or   b
836c: b1           or   c
836d: b0           or   b
836e: c9           ret
836f: 98           sbc  a,b
8370: 99           sbc  a,c
8371: 9c           sbc  a,h
8372: 9d           sbc  a,l
8373: 9e           sbc  a,(hl)
8374: 9f           sbc  a,a
8375: 98           sbc  a,b
8376: 99           sbc  a,c
8377: 9a           sbc  a,d
8378: 9b           sbc  a,e
8379: 9e           sbc  a,(hl)
837a: 9f           sbc  a,a
837b: 9c           sbc  a,h
837c: 9d           sbc  a,l
837d: 98           sbc  a,b
837e: 99           sbc  a,c
837f: 9c           sbc  a,h
8380: 9d           sbc  a,l
8381: 98           sbc  a,b
8382: 99           sbc  a,c
8383: 9c           sbc  a,h
8384: 9d           sbc  a,l
8385: 98           sbc  a,b
8386: 99           sbc  a,c
8387: 9a           sbc  a,d
8388: 9b           sbc  a,e
8389: 98           sbc  a,b
838a: 99           sbc  a,c
838b: 9c           sbc  a,h
838c: 9d           sbc  a,l
838d: c9           ret
838e: 9a           sbc  a,d
838f: 9b           sbc  a,e
8390: 9e           sbc  a,(hl)
8391: 9f           sbc  a,a
8392: 9c           sbc  a,h
8393: 9d           sbc  a,l
8394: 9a           sbc  a,d
8395: 9b           sbc  a,e
8396: 98           sbc  a,b
8397: 99           sbc  a,c
8398: 9c           sbc  a,h
8399: 9d           sbc  a,l
839a: 9e           sbc  a,(hl)
839b: 9f           sbc  a,a
839c: 9a           sbc  a,d
839d: 9b           sbc  a,e
839e: 9e           sbc  a,(hl)
839f: 9f           sbc  a,a
83a0: 9a           sbc  a,d
83a1: 9b           sbc  a,e
83a2: 9e           sbc  a,(hl)
83a3: 9f           sbc  a,a
83a4: 9a           sbc  a,d
83a5: 9b           sbc  a,e
83a6: 98           sbc  a,b
83a7: 99           sbc  a,c
83a8: 9a           sbc  a,d
83a9: 9b           sbc  a,e
83aa: 9e           sbc  a,(hl)
83ab: 9f           sbc  a,a
83ac: e8           ret  pe
83ad: f0           ret  p
83ae: f1           pop  af
83af: f2 f3 f4     jp   p,$F4F3
83b2: f5           push af
83b3: f6 f7        or   $F7
83b5: f0           ret  p
83b6: f1           pop  af
83b7: f2 f3 f4     jp   p,$F4F3
83ba: f5           push af
83bb: f6 f7        or   $F7
83bd: f0           ret  p
83be: f1           pop  af
83bf: f2 f3 f4     jp   p,$F4F3
83c2: f5           push af
83c3: f6 f7        or   $F7
83c5: f0           ret  p
83c6: f1           pop  af
83c7: f2 f3 f4     jp   p,$F4F3
83ca: f5           push af
83cb: c9           ret
83cc: 8c           adc  a,h
83cd: 8d           adc  a,l
83ce: ba           cp   d
83cf: 89           adc  a,c
83d0: 8c           adc  a,h
83d1: 8d           adc  a,l
83d2: ba           cp   d
83d3: 89           adc  a,c
83d4: 8c           adc  a,h
83d5: 8d           adc  a,l
83d6: ba           cp   d
83d7: 89           adc  a,c
83d8: 8c           adc  a,h
83d9: 8d           adc  a,l
83da: ba           cp   d
83db: 89           adc  a,c
83dc: 8c           adc  a,h
83dd: 8d           adc  a,l
83de: ba           cp   d
83df: 89           adc  a,c
83e0: 8c           adc  a,h
83e1: 8d           adc  a,l
83e2: ba           cp   d
83e3: 89           adc  a,c
83e4: 8c           adc  a,h
83e5: 8d           adc  a,l
83e6: ba           cp   d
83e7: 89           adc  a,c
83e8: 8c           adc  a,h
83e9: 8d           adc  a,l
83ea: c9           ret
83eb: 8e           adc  a,(hl)
83ec: 8f           adc  a,a
83ed: 8a           adc  a,d
83ee: 8b           adc  a,e
83ef: 8e           adc  a,(hl)
83f0: 8f           adc  a,a
83f1: 8a           adc  a,d
83f2: 8b           adc  a,e
83f3: 8e           adc  a,(hl)
83f4: 8f           adc  a,a
83f5: 8a           adc  a,d
83f6: 8b           adc  a,e
83f7: 8e           adc  a,(hl)
83f8: 8f           adc  a,a
83f9: 8a           adc  a,d
83fa: 8b           adc  a,e
83fb: 8e           adc  a,(hl)
83fc: 8f           adc  a,a
83fd: 8a           adc  a,d
83fe: 8b           adc  a,e
83ff: 8e           adc  a,(hl)
8400: 8f           adc  a,a
8401: 8a           adc  a,d
8402: 8b           adc  a,e
8403: 8e           adc  a,(hl)
8404: 8f           adc  a,a
8405: 8a           adc  a,d
8406: 8b           adc  a,e
8407: 8e           adc  a,(hl)
8408: 8f           adc  a,a
8409: b8           cp   b
840a: 0a           ld   a,(bc)
840b: 10 11        djnz $841E
840d: 12           ld   (de),a
840e: 13           inc  de
840f: 1a           ld   a,(de)
8410: 0a           ld   a,(bc)
8411: 1b           dec  de
8412: 1c           inc  e
8413: 0a           ld   a,(bc)
8414: 0a           ld   a,(bc)
8415: 23           inc  hl
8416: 24           inc  h
8417: 27           daa
8418: 28 0a        jr   z,$8424
841a: 0a           ld   a,(bc)
841b: 0a           ld   a,(bc)
841c: 2b           dec  hl
841d: 27           daa
841e: 28 31        jr   z,$8451
8420: 34           inc  (hl)
8421: 35           dec  (hl)
8422: 36 27        ld   (hl),$27
8424: 28 39        jr   z,$845F
8426: 3a 3d b9     ld   a,($B93D)
8429: d0           ret  nc
842a: ff           rst  $38
842b: d3 ff        out  ($FF),a
842d: ff           rst  $38
842e: ff           rst  $38
842f: ff           rst  $38
8430: ff           rst  $38
8431: d7           rst  $10
8432: d8           ret  c
8433: db dc        in   a,($DC)
8435: dd           db   $dd
8436: de e0        sbc  a,$E0
8438: ff           rst  $38
8439: ff           rst  $38
843a: e7           rst  $20
843b: e8           ret  pe
843c: eb           ex   de,hl
843d: ec ff f0     call pe,$F0FF
8440: f1           pop  af
8441: f2 f5 f6     jp   p,$F6F5
8444: ff           rst  $38
8445: ff           rst  $38
8446: f9           ld   sp,hl
8447: ab           xor  e
8448: 30 31        jr   nc,$847B
844a: 34           inc  (hl)
844b: 35           dec  (hl)
844c: 38 39        jr   c,$8487
844e: f8           ret  m
844f: f9           ld   sp,hl
8450: 00           nop
8451: 01 04 05     ld   bc,$0504
8454: 58           ld   e,b
8455: 59           ld   e,c
8456: f0           ret  p
8457: f0           ret  p
8458: f0           ret  p
8459: f0           ret  p
845a: 14           inc  d
845b: 15           dec  d
845c: 18 19        jr   $8477
845e: 1c           inc  e
845f: 1d           dec  e
8460: 20 21        jr   nz,$8483
8462: 24           inc  h
8463: 25           dec  h
8464: 28 29        jr   z,$848F
8466: ab           xor  e
8467: 32 33 36     ld   ($3633),a
846a: 37           scf
846b: 3a 3b fa     ld   a,($FA3B)
846e: fb           ei
846f: 02           ld   (bc),a
8470: 03           inc  bc
8471: 06 07        ld   b,$07
8473: 5a           ld   e,d
8474: 5b           ld   e,e
8475: f0           ret  p
8476: f0           ret  p
8477: f0           ret  p
8478: f0           ret  p
8479: 16 17        ld   d,$17
847b: 1a           ld   a,(de)
847c: 1b           dec  de
847d: 1e 1f        ld   e,$1F
847f: 22 23 26     ld   ($2623),hl
8482: 27           daa
8483: 2a 2b ab     ld   hl,($AB2B)
8486: 2c           inc  l
8487: 2d           dec  l
8488: 30 31        jr   nc,$84BB
848a: 34           inc  (hl)
848b: 35           dec  (hl)
848c: 38 39        jr   c,$84C7
848e: f8           ret  m
848f: f9           ld   sp,hl
8490: 00           nop
8491: 01 5c 5d     ld   bc,$5D5C
8494: f0           ret  p
8495: f0           ret  p
8496: f0           ret  p
8497: f0           ret  p
8498: 10 11        djnz $84AB
849a: 14           inc  d
849b: 15           dec  d
849c: 18 19        jr   $84B7
849e: 1c           inc  e
849f: 1d           dec  e
84a0: 20 21        jr   nz,$84C3
84a2: 24           inc  h
84a3: 25           dec  h
84a4: ab           xor  e
84a5: 2e 2f        ld   l,$2F
84a7: 32 33 36     ld   ($3633),a
84aa: 37           scf
84ab: 3a 3b fa     ld   a,($FA3B)
84ae: fb           ei
84af: 02           ld   (bc),a
84b0: 03           inc  bc
84b1: 5e           ld   e,(hl)
84b2: 5f           ld   e,a
84b3: f0           ret  p
84b4: f0           ret  p
84b5: f0           ret  p
84b6: f0           ret  p
84b7: 12           ld   (de),a
84b8: 13           inc  de
84b9: 16 17        ld   d,$17
84bb: 1a           ld   a,(de)
84bc: 1b           dec  de
84bd: 1e 1f        ld   e,$1F
84bf: 22 23 26     ld   ($2623),hl
84c2: 27           daa
84c3: de dc        sbc  a,$DC
84c5: dd           db   $dd
84c6: de df        sbc  a,$DF
84c8: dc dd de     call c,$DEDD
84cb: df           rst  $18
84cc: dc dd de     call c,$DEDD
84cf: df           rst  $18
84d0: dc dd de     call c,$DEDD
84d3: df           rst  $18
84d4: dc dd de     call c,$DEDD
84d7: df           rst  $18
84d8: dc dd de     call c,$DEDD
84db: df           rst  $18
84dc: dc dd de     call c,$DEDD
84df: df           rst  $18
84e0: dc dd 88     call c,$88DD
84e3: aa           xor  d
84e4: ab           xor  e
84e5: aa           xor  d
84e6: ab           xor  e
84e7: aa           xor  d
84e8: ab           xor  e
84e9: aa           xor  d
84ea: ab           xor  e
84eb: b4           or   h
84ec: b5           or   l
84ed: aa           xor  d
84ee: ab           xor  e
84ef: aa           xor  d
84f0: ab           xor  e
84f1: aa           xor  d
84f2: ab           xor  e
84f3: aa           xor  d
84f4: ab           xor  e
84f5: aa           xor  d
84f6: ab           xor  e
84f7: aa           xor  d
84f8: ab           xor  e
84f9: aa           xor  d
84fa: ab           xor  e
84fb: aa           xor  d
84fc: ab           xor  e
84fd: aa           xor  d
84fe: ab           xor  e
84ff: b4           or   h
8500: b5           or   l
8501: 88           adc  a,b
8502: aa           xor  d
8503: ab           xor  e
8504: aa           xor  d
8505: ab           xor  e
8506: aa           xor  d
8507: ab           xor  e
8508: aa           xor  d
8509: ab           xor  e
850a: b6           or   (hl)
850b: b7           or   a
850c: aa           xor  d
850d: ab           xor  e
850e: aa           xor  d
850f: ab           xor  e
8510: aa           xor  d
8511: ab           xor  e
8512: aa           xor  d
8513: ab           xor  e
8514: aa           xor  d
8515: ab           xor  e
8516: aa           xor  d
8517: ab           xor  e
8518: aa           xor  d
8519: ab           xor  e
851a: aa           xor  d
851b: ab           xor  e
851c: aa           xor  d
851d: ab           xor  e
851e: b6           or   (hl)
851f: b7           or   a
8520: cd 43 43     call $4343
8523: 43           ld   b,e
8524: 43           ld   b,e
8525: 43           ld   b,e
8526: 43           ld   b,e
8527: 43           ld   b,e
8528: 43           ld   b,e
8529: 43           ld   b,e
852a: 43           ld   b,e
852b: 43           ld   b,e
852c: 43           ld   b,e
852d: 43           ld   b,e
852e: 43           ld   b,e
852f: 43           ld   b,e
8530: 43           ld   b,e
8531: 43           ld   b,e
8532: 43           ld   b,e
8533: 43           ld   b,e
8534: 43           ld   b,e
8535: 43           ld   b,e
8536: 43           ld   b,e
8537: 43           ld   b,e
8538: 43           ld   b,e
8539: 43           ld   b,e
853a: 43           ld   b,e
853b: 43           ld   b,e
853c: 43           ld   b,e
853d: 43           ld   b,e
853e: 43           ld   b,e
853f: cd 44 44     call $4444
8542: 44           ld   b,h
8543: 44           ld   b,h
8544: 44           ld   b,h
8545: 44           ld   b,h
8546: 44           ld   b,h
8547: 44           ld   b,h
8548: 44           ld   b,h
8549: 44           ld   b,h
854a: 44           ld   b,h
854b: 44           ld   b,h
854c: 44           ld   b,h
854d: 44           ld   b,h
854e: 44           ld   b,h
854f: 44           ld   b,h
8550: 44           ld   b,h
8551: 44           ld   b,h
8552: 44           ld   b,h
8553: 44           ld   b,h
8554: 44           ld   b,h
8555: 44           ld   b,h
8556: 44           ld   b,h
8557: 44           ld   b,h
8558: 44           ld   b,h
8559: 44           ld   b,h
855a: 44           ld   b,h
855b: 44           ld   b,h
855c: 44           ld   b,h
855d: 44           ld   b,h
855e: 1e fb        ld   e,$FB
8560: fb           ei
8561: fb           ei
8562: fb           ei
8563: fb           ei
8564: fb           ei
8565: fb           ei
8566: fb           ei
8567: fb           ei
8568: fb           ei
8569: fb           ei
856a: fb           ei
856b: fb           ei
856c: 17           rla
856d: 17           rla
856e: 17           rla
856f: 17           rla
8570: 17           rla
8571: 17           rla
8572: 17           rla
8573: 17           rla
8574: 17           rla
8575: 17           rla
8576: 16 16        ld   d,$16
8578: 16 16        ld   d,$16
857a: 16 16        ld   d,$16
857c: 16 18        ld   d,$18
857e: 00           nop
857f: 00           nop
8580: 00           nop
8581: 00           nop
8582: 00           nop
8583: 00           nop
8584: 00           nop
8585: 00           nop
8586: 00           nop
8587: 00           nop
8588: 00           nop
8589: 00           nop
858a: 00           nop
858b: 00           nop
858c: 00           nop
858d: 00           nop
858e: 00           nop
858f: 00           nop
8590: 00           nop
8591: 00           nop
8592: 00           nop
8593: 00           nop
8594: 00           nop
8595: 04           inc  b
8596: 04           inc  b
8597: 04           inc  b
8598: 04           inc  b
8599: 04           inc  b
859a: 04           inc  b
859b: 04           inc  b
859c: ef           rst  $28
859d: 64           ld   h,h
859e: 64           ld   h,h
859f: 64           ld   h,h
85a0: 64           ld   h,h
85a1: 64           ld   h,h
85a2: 64           ld   h,h
85a3: 64           ld   h,h
85a4: 64           ld   h,h
85a5: 64           ld   h,h
85a6: 64           ld   h,h
85a7: 64           ld   h,h
85a8: 64           ld   h,h
85a9: 64           ld   h,h
85aa: 64           ld   h,h
85ab: fb           ei
85ac: ef           rst  $28
85ad: ef           rst  $28
85ae: ef           rst  $28
85af: ef           rst  $28
85b0: ef           rst  $28
85b1: fc ef ef     call m,$EFEF
85b4: ef           rst  $28
85b5: ef           rst  $28
85b6: ef           rst  $28
85b7: fd 64        ld   iyh,iyh
85b9: 64           ld   h,h
85ba: 64           ld   h,h
85bb: ef           rst  $28
85bc: 64           ld   h,h
85bd: 64           ld   h,h
85be: 64           ld   h,h
85bf: 64           ld   h,h
85c0: 64           ld   h,h
85c1: 64           ld   h,h
85c2: 64           ld   h,h
85c3: 64           ld   h,h
85c4: 64           ld   h,h
85c5: 64           ld   h,h
85c6: 64           ld   h,h
85c7: 64           ld   h,h
85c8: 64           ld   h,h
85c9: 64           ld   h,h
85ca: fe ee        cp   $EE
85cc: ee ee        xor  $EE
85ce: ee ee        xor  $EE
85d0: ea ee ee     jp   pe,$EEEE
85d3: ee ee        xor  $EE
85d5: ee ff        xor  $FF
85d7: 64           ld   h,h
85d8: 64           ld   h,h
85d9: 64           ld   h,h
85da: 88           adc  a,b
85db: aa           xor  d
85dc: ab           xor  e
85dd: aa           xor  d
85de: ab           xor  e
85df: aa           xor  d
85e0: ab           xor  e
85e1: aa           xor  d
85e2: ab           xor  e
85e3: b0           or   b
85e4: b1           or   c
85e5: ac           xor  h
85e6: ad           xor  l
85e7: ac           xor  h
85e8: ad           xor  l
85e9: ac           xor  h
85ea: ad           xor  l
85eb: ac           xor  h
85ec: ad           xor  l
85ed: ac           xor  h
85ee: ad           xor  l
85ef: ac           xor  h
85f0: ad           xor  l
85f1: ac           xor  h
85f2: ad           xor  l
85f3: ac           xor  h
85f4: ad           xor  l
85f5: ac           xor  h
85f6: ad           xor  l
85f7: b8           cp   b
85f8: b9           cp   c
85f9: 88           adc  a,b
85fa: aa           xor  d
85fb: ab           xor  e
85fc: aa           xor  d
85fd: ab           xor  e
85fe: aa           xor  d
85ff: ab           xor  e
8600: aa           xor  d
8601: ab           xor  e
8602: b2           or   d
8603: b3           or   e
8604: ae           xor  (hl)
8605: af           xor  a
8606: ae           xor  (hl)
8607: af           xor  a
8608: ae           xor  (hl)
8609: af           xor  a
860a: ae           xor  (hl)
860b: af           xor  a
860c: ae           xor  (hl)
860d: af           xor  a
860e: ae           xor  (hl)
860f: af           xor  a
8610: ae           xor  (hl)
8611: af           xor  a
8612: ae           xor  (hl)
8613: af           xor  a
8614: ae           xor  (hl)
8615: af           xor  a
8616: ba           cp   d
8617: bb           cp   e
8618: 88           adc  a,b
8619: aa           xor  d
861a: ab           xor  e
861b: aa           xor  d
861c: ab           xor  e
861d: aa           xor  d
861e: ab           xor  e
861f: aa           xor  d
8620: ab           xor  e
8621: bc           cp   h
8622: bd           cp   l
8623: ac           xor  h
8624: ad           xor  l
8625: ac           xor  h
8626: ad           xor  l
8627: ac           xor  h
8628: ad           xor  l
8629: ac           xor  h
862a: ad           xor  l
862b: ac           xor  h
862c: ad           xor  l
862d: ac           xor  h
862e: ad           xor  l
862f: ac           xor  h
8630: ad           xor  l
8631: ac           xor  h
8632: ad           xor  l
8633: ac           xor  h
8634: ad           xor  l
8635: c0           ret  nz
8636: c1           pop  bc
8637: 88           adc  a,b
8638: aa           xor  d
8639: ab           xor  e
863a: aa           xor  d
863b: ab           xor  e
863c: aa           xor  d
863d: ab           xor  e
863e: aa           xor  d
863f: ab           xor  e
8640: be           cp   (hl)
8641: bf           cp   a
8642: ae           xor  (hl)
8643: af           xor  a
8644: ae           xor  (hl)
8645: af           xor  a
8646: ae           xor  (hl)
8647: af           xor  a
8648: ae           xor  (hl)
8649: af           xor  a
864a: ae           xor  (hl)
864b: af           xor  a
864c: ae           xor  (hl)
864d: af           xor  a
864e: ae           xor  (hl)
864f: af           xor  a
8650: ae           xor  (hl)
8651: af           xor  a
8652: ae           xor  (hl)
8653: af           xor  a
8654: c2 c3 ae     jp   nz,$AEC3
8657: 17           rla
8658: 17           rla
8659: 17           rla
865a: 7c           ld   a,h
865b: 7d           ld   a,l
865c: 7a           ld   a,d
865d: 7b           ld   a,e
865e: 17           rla
865f: 17           rla
8660: 17           rla
8661: 17           rla
8662: 17           rla
8663: 17           rla
8664: 17           rla
8665: 17           rla
8666: 17           rla
8667: 17           rla
8668: 17           rla
8669: 17           rla
866a: 17           rla
866b: 17           rla
866c: 17           rla
866d: 17           rla
866e: 17           rla
866f: 17           rla
8670: 17           rla
8671: 17           rla
8672: 17           rla
8673: 17           rla
8674: 17           rla
8675: ae           xor  (hl)
8676: 17           rla
8677: 17           rla
8678: 7e           ld   a,(hl)
8679: 1e 1e        ld   e,$1E
867b: 2a 2b 77     ld   hl,($772B)
867e: 17           rla
867f: 17           rla
8680: 17           rla
8681: 17           rla
8682: 17           rla
8683: 17           rla
8684: 17           rla
8685: 17           rla
8686: 17           rla
8687: 17           rla
8688: 17           rla
8689: 17           rla
868a: 17           rla
868b: 17           rla
868c: 17           rla
868d: 17           rla
868e: 17           rla
868f: 17           rla
8690: 17           rla
8691: 17           rla
8692: 17           rla
8693: 17           rla
8694: ae           xor  (hl)
8695: 17           rla
8696: 7f           ld   a,a
8697: 21 24 25     ld   hl,$2524
869a: 30 31        jr   nc,$86CD
869c: 34           inc  (hl)
869d: 76           halt
869e: 17           rla
869f: 17           rla
86a0: 17           rla
86a1: 17           rla
86a2: 17           rla
86a3: 17           rla
86a4: 17           rla
86a5: 17           rla
86a6: 17           rla
86a7: 17           rla
86a8: 17           rla
86a9: 17           rla
86aa: 17           rla
86ab: 17           rla
86ac: 17           rla
86ad: 17           rla
86ae: 17           rla
86af: 17           rla
86b0: 17           rla
86b1: 17           rla
86b2: 17           rla
86b3: ae           xor  (hl)
86b4: 17           rla
86b5: 80           add  a,b
86b6: 23           inc  hl
86b7: 26 27        ld   h,$27
86b9: 32 33 36     ld   ($3633),a
86bc: 78           ld   a,b
86bd: 79           ld   a,c
86be: 17           rla
86bf: 17           rla
86c0: 17           rla
86c1: 17           rla
86c2: 17           rla
86c3: 17           rla
86c4: 17           rla
86c5: 17           rla
86c6: 17           rla
86c7: 17           rla
86c8: 17           rla
86c9: 17           rla
86ca: 17           rla
86cb: 17           rla
86cc: 17           rla
86cd: 17           rla
86ce: 17           rla
86cf: 17           rla
86d0: 17           rla
86d1: 17           rla
86d2: ae           xor  (hl)
86d3: 17           rla
86d4: 68           ld   l,b
86d5: 19           add  hl,de
86d6: 1c           inc  e
86d7: 1d           dec  e
86d8: 28 29        jr   z,$8703
86da: 2c           inc  l
86db: 6c           ld   l,h
86dc: 6d           ld   l,l
86dd: 17           rla
86de: 17           rla
86df: 17           rla
86e0: 17           rla
86e1: 17           rla
86e2: 17           rla
86e3: 17           rla
86e4: 17           rla
86e5: 17           rla
86e6: 17           rla
86e7: 17           rla
86e8: 17           rla
86e9: 17           rla
86ea: 17           rla
86eb: 17           rla
86ec: 17           rla
86ed: 17           rla
86ee: 17           rla
86ef: 17           rla
86f0: 17           rla
86f1: ae           xor  (hl)
86f2: 17           rla
86f3: 69           ld   l,c
86f4: 1b           dec  de
86f5: 1e 1f        ld   e,$1F
86f7: 2a 2b 2e     ld   hl,($2E2B)
86fa: 6e           ld   l,(hl)
86fb: 6f           ld   l,a
86fc: 17           rla
86fd: 17           rla
86fe: 17           rla
86ff: 17           rla
8700: 17           rla
8701: 17           rla
8702: 17           rla
8703: 17           rla
8704: 17           rla
8705: 17           rla
8706: 17           rla
8707: 17           rla
8708: 17           rla
8709: 17           rla
870a: 17           rla
870b: 17           rla
870c: 17           rla
870d: 17           rla
870e: 17           rla
870f: 17           rla
8710: ae           xor  (hl)
8711: 17           rla
8712: 17           rla
8713: 6a           ld   l,d
8714: 24           inc  h
8715: 25           dec  h
8716: 30 31        jr   nc,$8749
8718: 70           ld   (hl),b
8719: 71           ld   (hl),c
871a: 17           rla
871b: 17           rla
871c: 17           rla
871d: 17           rla
871e: 17           rla
871f: 17           rla
8720: 17           rla
8721: 17           rla
8722: 17           rla
8723: 17           rla
8724: 17           rla
8725: 17           rla
8726: 17           rla
8727: 17           rla
8728: 17           rla
8729: 17           rla
872a: 17           rla
872b: 17           rla
872c: 17           rla
872d: 17           rla
872e: 17           rla
872f: ae           xor  (hl)
8730: 17           rla
8731: 17           rla
8732: 17           rla
8733: 6b           ld   l,e
8734: 74           ld   (hl),h
8735: 75           ld   (hl),l
8736: 72           ld   (hl),d
8737: 73           ld   (hl),e
8738: 17           rla
8739: 17           rla
873a: 17           rla
873b: 17           rla
873c: 17           rla
873d: 17           rla
873e: 17           rla
873f: 17           rla
8740: 17           rla
8741: 17           rla
8742: 17           rla
8743: 17           rla
8744: 17           rla
8745: 17           rla
8746: 17           rla
8747: 17           rla
8748: 17           rla
8749: 17           rla
874a: 17           rla
874b: 17           rla
874c: 17           rla
874d: 17           rla
874e: 8e           adc  a,(hl)
874f: 87           add  a,a
8750: c2 87 23     jp   nz,$2387
8753: 88           adc  a,b
8754: 94           sub  h
8755: 88           adc  a,b
8756: a9           xor  c
8757: 88           adc  a,b
8758: be           cp   (hl)
8759: 88           adc  a,b
875a: d3 88        out  ($88),a
875c: d8           ret  c
875d: 88           adc  a,b
875e: ed           db   $ed
875f: 88           adc  a,b
8760: 3a 89 3f     ld   a,($3F89)
8763: 89           adc  a,c
8764: 7c           ld   a,h
8765: 89           adc  a,c
8766: 95           sub  l
8767: 89           adc  a,c
8768: 96           sub  (hl)
8769: 89           adc  a,c
876a: b3           or   e
876b: 89           adc  a,c
876c: c4 89 e1     call nz,$E189
876f: 89           adc  a,c
8770: 26 8a        ld   h,$8A
8772: 5f           ld   e,a
8773: 8a           adc  a,d
8774: 9c           sbc  a,h
8775: 8a           adc  a,d
8776: cd 8a ee     call $EE8A
8779: 8a           adc  a,d
877a: 1b           dec  de
877b: 8b           adc  a,e
877c: 48           ld   c,b
877d: 8b           adc  a,e
877e: 69           ld   l,c
877f: 8b           adc  a,e
8780: aa           xor  d
8781: 8b           adc  a,e
8782: ef           rst  $28
8783: 8b           adc  a,e
8784: 24           inc  h
8785: 8c           adc  a,h
8786: 39           add  hl,sp
8787: 8c           adc  a,h
8788: 6e           ld   l,(hl)
8789: 8c           adc  a,h
878a: 7b           ld   a,e
878b: 8c           adc  a,h
878c: a8           xor  b
878d: 8c           adc  a,h
878e: 00           nop
878f: 11 71 a7     ld   de,$A771
8792: 0a           ld   a,(bc)
8793: 0c           inc  c
8794: 33           inc  sp
8795: a7           and  a
8796: 0b           dec  bc
8797: 0c           inc  c
8798: 91           sub  c
8799: a6           and  (hl)
879a: 0d           dec  c
879b: 12           ld   (de),a
879c: 8d           adc  a,l
879d: 93           sub  e
879e: 0f           rrca
879f: 0c           inc  c
87a0: 91           sub  c
87a1: a6           and  (hl)
87a2: 14           inc  d
87a3: 1a           ld   a,(de)
87a4: 41           ld   b,c
87a5: a7           and  a
87a6: 15           dec  d
87a7: 19           add  hl,de
87a8: 91           sub  c
87a9: a6           and  (hl)
87aa: 19           add  hl,de
87ab: 19           add  hl,de
87ac: 91           sub  c
87ad: a6           and  (hl)
87ae: 21 19 c3     ld   hl,$C319
87b1: a6           and  (hl)
87b2: 22 11 d5     ld   ($D511),hl
87b5: a5           and  l
87b6: 23           inc  hl
87b7: 0b           dec  bc
87b8: 91           sub  c
87b9: a6           and  (hl)
87ba: 27           daa
87bb: 0b           dec  bc
87bc: 91           sub  c
87bd: a6           and  (hl)
87be: 2f           cpl
87bf: 19           add  hl,de
87c0: c3 a6 09     jp   $09A6
87c3: 02           ld   (bc),a
87c4: 6b           ld   l,e
87c5: 95           sub  l
87c6: 0a           ld   a,(bc)
87c7: 11 77 94     ld   de,$9477
87ca: 0b           dec  bc
87cb: 1a           ld   a,(de)
87cc: 83           add  a,e
87cd: 91           sub  c
87ce: 0d           dec  c
87cf: 17           rla
87d0: 61           ld   h,c
87d1: 95           sub  l
87d2: 0e 00        ld   c,$00
87d4: 61           ld   h,c
87d5: 95           sub  l
87d6: 18 0d        jr   $87E5
87d8: 4b           ld   c,e
87d9: a7           and  a
87da: 1e 07        ld   e,$07
87dc: b5           or   l
87dd: 91           sub  c
87de: 1f           rra
87df: 03           inc  bc
87e0: 83           add  a,e
87e1: 91           sub  c
87e2: 21 1b b5     ld   hl,$B51B
87e5: 91           sub  c
87e6: 22 17 83     ld   ($8317),hl
87e9: 91           sub  c
87ea: 26 01        ld   h,$01
87ec: af           xor  a
87ed: 98           sbc  a,b
87ee: 28 01        jr   z,$87F1
87f0: 49           ld   c,c
87f1: 98           sbc  a,b
87f2: 2a 0b 61     ld   hl,($610B)
87f5: 95           sub  l
87f6: 2b           dec  hl
87f7: 18 b5        jr   $87AE
87f9: 91           sub  c
87fa: 2c           inc  l
87fb: 14           inc  d
87fc: 83           add  a,e
87fd: 91           sub  c
87fe: 2d           dec  l
87ff: 01 49 98     ld   bc,$9849
8802: 2e 0b        ld   l,$0B
8804: 61           ld   h,c
8805: 95           sub  l
8806: 32 01 49     ld   ($4901),a
8809: 98           sbc  a,b
880a: 33           inc  sp
880b: 0b           dec  bc
880c: 61           ld   h,c
880d: 95           sub  l
880e: 35           dec  (hl)
880f: 1b           dec  de
8810: 61           ld   h,c
8811: 95           sub  l
8812: 36 16        ld   (hl),$16
8814: 61           ld   h,c
8815: 95           sub  l
8816: 37           scf
8817: 0d           dec  c
8818: cb 91        res  2,c
881a: 38 09        jr   c,$8825
881c: 83           add  a,e
881d: 91           sub  c
881e: 39           add  hl,sp
881f: 15           dec  d
8820: dd           db   $dd
8821: 93           sub  e
8822: ff           rst  $38
8823: 00           nop
8824: 15           dec  d
8825: 3d           dec  a
8826: 92           sub  d
8827: 01 05 b5     ld   bc,$B505
882a: 91           sub  c
882b: 02           ld   (bc),a
882c: 01 83 91     ld   bc,$9183
882f: 04           inc  b
8830: 13           inc  de
8831: 5d           ld   e,l
8832: 94           sub  h
8833: 06 0a        ld   b,$0A
8835: 61           ld   h,c
8836: 95           sub  l
8837: 07           rlca
8838: 15           dec  d
8839: e1           pop  hl
883a: 91           sub  c
883b: 08           ex   af,af'
883c: 02           ld   (bc),a
883d: 77           ld   (hl),a
883e: 94           sub  h
883f: 09           add  hl,bc
8840: 08           ex   af,af'
8841: c1           pop  bc
8842: 94           sub  h
8843: 0b           dec  bc
8844: 13           inc  de
8845: 61           ld   h,c
8846: 95           sub  l
8847: 0c           inc  c
8848: 1b           dec  de
8849: 61           ld   h,c
884a: 95           sub  l
884b: 0d           dec  c
884c: 16 61        ld   d,$61
884e: 95           sub  l
884f: 14           inc  d
8850: 06 e7        ld   b,$E7
8852: 94           sub  h
8853: 15           dec  d
8854: 15           dec  d
8855: cb 96        res  2,(hl)
8857: 17           rla
8858: 00           nop
8859: 61           ld   h,c
885a: 95           sub  l
885b: 19           add  hl,de
885c: 15           dec  d
885d: 51           ld   d,c
885e: 96           sub  (hl)
885f: 1a           ld   a,(de)
8860: 13           inc  de
8861: 6b           ld   l,e
8862: 93           sub  e
8863: 1b           dec  de
8864: 00           nop
8865: 61           ld   h,c
8866: 95           sub  l
8867: 1e 00        ld   e,$00
8869: 61           ld   h,c
886a: 95           sub  l
886b: 20 17        jr   nz,$8884
886d: 6b           ld   l,e
886e: 95           sub  l
886f: 23           inc  hl
8870: 12           ld   (de),a
8871: b5           or   l
8872: 95           sub  l
8873: 2d           dec  l
8874: 05           dec  b
8875: 61           ld   h,c
8876: 95           sub  l
8877: 2f           cpl
8878: 00           nop
8879: 77           ld   (hl),a
887a: 94           sub  h
887b: 30 06        jr   nc,$8883
887d: c1           pop  bc
887e: 95           sub  l
887f: 31 0f 23     ld   sp,$230F
8882: 93           sub  e
8883: 35           dec  (hl)
8884: 0d           dec  c
8885: 6b           ld   l,e
8886: 93           sub  e
8887: 36 0f        ld   (hl),$0F
8889: bd           cp   l
888a: 92           sub  d
888b: 39           add  hl,sp
888c: 07           rlca
888d: cb 91        res  2,c
888f: 3a 03 83     ld   a,($8303)
8892: 91           sub  c
8893: ff           rst  $38
8894: 0f           rrca
8895: 03           inc  bc
8896: cf           rst  $08
8897: 95           sub  l
8898: 2b           dec  hl
8899: 04           inc  b
889a: 23           inc  hl
889b: 8d           adc  a,l
889c: 2e 03        ld   l,$03
889e: 1f           rra
889f: 8d           adc  a,l
88a0: 2f           cpl
88a1: 01 bd 8c     ld   bc,$8CBD
88a4: 38 1b        jr   c,$88C1
88a6: e5           push hl
88a7: 98           sbc  a,b
88a8: ff           rst  $38
88a9: 00           nop
88aa: 1b           dec  de
88ab: e5           push hl
88ac: 98           sbc  a,b
88ad: 0b           dec  bc
88ae: 1b           dec  de
88af: e5           push hl
88b0: 98           sbc  a,b
88b1: 18 1b        jr   $88CE
88b3: e5           push hl
88b4: 98           sbc  a,b
88b5: 20 1b        jr   nz,$88D2
88b7: e5           push hl
88b8: 98           sbc  a,b
88b9: 2b           dec  hl
88ba: 15           dec  d
88bb: 59           ld   e,c
88bc: 9c           sbc  a,h
88bd: ff           rst  $38
88be: 0b           dec  bc
88bf: 0c           inc  c
88c0: 0f           rrca
88c1: 98           sbc  a,b
88c2: 0c           inc  c
88c3: 00           nop
88c4: f5           push af
88c5: 97           sub  a
88c6: 16 00        ld   d,$00
88c8: c3 97 18     jp   $1897
88cb: 03           inc  bc
88cc: 7b           ld   a,e
88cd: 97           sub  a
88ce: 1f           rra
88cf: 03           inc  bc
88d0: 5b           ld   e,e
88d1: 97           sub  a
88d2: ff           rst  $38
88d3: 0e 00        ld   c,$00
88d5: ff           rst  $38
88d6: 8d           adc  a,l
88d7: ff           rst  $38
88d8: 06 06        ld   b,$06
88da: 73           ld   (hl),e
88db: a0           and  b
88dc: 2a 09 4b     ld   hl,($4B09)
88df: 9b           sbc  a,e
88e0: 2d           dec  l
88e1: 16 b5        ld   d,$B5
88e3: 9b           sbc  a,e
88e4: 2e 09        ld   l,$09
88e6: e1           pop  hl
88e7: 9a           sbc  a,d
88e8: 32 09 91     ld   ($9109),a
88eb: 9a           sbc  a,d
88ec: ff           rst  $38
88ed: 0b           dec  bc
88ee: 0c           inc  c
88ef: 49           ld   c,c
88f0: 8e           adc  a,(hl)
88f1: 11 14 bb     ld   de,$BB14
88f4: 8e           adc  a,(hl)
88f5: 12           ld   (de),a
88f6: 0b           dec  bc
88f7: bf           cp   a
88f8: 8e           adc  a,(hl)
88f9: 17           rla
88fa: 0a           ld   a,(bc)
88fb: 25           dec  h
88fc: 8f           adc  a,a
88fd: 1c           inc  e
88fe: 0a           ld   a,(bc)
88ff: 95           sub  l
8900: 8f           adc  a,a
8901: 21 0a 05     ld   hl,$050A
8904: 90           sub  b
8905: 26 0a        ld   h,$0A
8907: 75           ld   (hl),l
8908: 90           sub  b
8909: 29           add  hl,hl
890a: 0a           ld   a,(bc)
890b: b9           cp   c
890c: 90           sub  b
890d: 2a 0a b9     ld   hl,($B90A)
8910: 90           sub  b
8911: 2b           dec  hl
8912: 0a           ld   a,(bc)
8913: d1           pop  de
8914: 90           sub  b
8915: 2c           inc  l
8916: 0a           ld   a,(bc)
8917: b9           cp   c
8918: 90           sub  b
8919: 2d           dec  l
891a: 0a           ld   a,(bc)
891b: b9           cp   c
891c: 90           sub  b
891d: 2e 0a        ld   l,$0A
891f: e9           jp   (hl)
8920: 90           sub  b
8921: 30 0a        jr   nc,$892D
8923: b9           cp   c
8924: 90           sub  b
8925: 31 0a d1     ld   sp,$D10A
8928: 90           sub  b
8929: 32 0a b9     ld   ($B90A),a
892c: 90           sub  b
892d: 33           inc  sp
892e: 0a           ld   a,(bc)
892f: b9           cp   c
8930: 90           sub  b
8931: 34           inc  (hl)
8932: 0a           ld   a,(bc)
8933: 17           rla
8934: 91           sub  c
8935: 38 0d        jr   c,$8944
8937: 71           ld   (hl),c
8938: 91           sub  c
8939: ff           rst  $38
893a: 22 00 59     ld   ($5900),hl
893d: 9c           sbc  a,h
893e: ff           rst  $38
893f: 0a           ld   a,(bc)
8940: 0b           dec  bc
8941: ab           xor  e
8942: 9c           sbc  a,h
8943: 0b           dec  bc
8944: 12           ld   (de),a
8945: ab           xor  e
8946: 9c           sbc  a,h
8947: 0c           inc  c
8948: 07           rlca
8949: ab           xor  e
894a: 9c           sbc  a,h
894b: 0d           dec  c
894c: 18 ab        jr   $88F9
894e: 9c           sbc  a,h
894f: 20 1a        jr   nz,$896B
8951: 19           add  hl,de
8952: 9d           sbc  a,l
8953: 24           inc  h
8954: 15           dec  d
8955: ab           xor  e
8956: 9c           sbc  a,h
8957: 28 16        jr   z,$896F
8959: 19           add  hl,de
895a: 9d           sbc  a,l
895b: 2c           inc  l
895c: 00           nop
895d: ef           rst  $28
895e: 9c           sbc  a,h
895f: 2e 04        ld   l,$04
8961: ab           xor  e
8962: 9c           sbc  a,h
8963: 2f           cpl
8964: 00           nop
8965: d3 9f        out  ($9F),a
8967: 30 16        jr   nc,$897F
8969: dd           db   $dd
896a: 9f           sbc  a,a
896b: 31 00 ab     ld   sp,$AB00
896e: 9c           sbc  a,h
896f: 34           inc  (hl)
8970: 1a           ld   a,(de)
8971: cd 9c 35     call $359C
8974: 15           dec  d
8975: ab           xor  e
8976: 9c           sbc  a,h
8977: 38 19        jr   c,$8992
8979: ab           xor  e
897a: 9c           sbc  a,h
897b: ff           rst  $38
897c: 04           inc  b
897d: 0d           dec  c
897e: 3b           dec  sp
897f: 9d           sbc  a,l
8980: 08           ex   af,af'
8981: 11 3b 9d     ld   de,$9D3B
8984: 0c           inc  c
8985: 05           dec  b
8986: cd 9c 10     call $109C
8989: 09           add  hl,bc
898a: 9d           sbc  a,l
898b: 9f           sbc  a,a
898c: 29           add  hl,hl
898d: 15           dec  d
898e: 43           ld   b,e
898f: a2           and  d
8990: 35           dec  (hl)
8991: 03           inc  bc
8992: 43           ld   b,e
8993: a2           and  d
8994: ff           rst  $38
8995: ff           rst  $38
8996: 00           nop
8997: 03           inc  bc
8998: 23           inc  hl
8999: 8d           adc  a,l
899a: 03           inc  bc
899b: 02           ld   (bc),a
899c: 1f           rra
899d: 8d           adc  a,l
899e: 04           inc  b
899f: 00           nop
89a0: bd           cp   l
89a1: 8c           adc  a,h
89a2: 37           scf
89a3: 00           nop
89a4: ab           xor  e
89a5: 9c           sbc  a,h
89a6: 38 04        jr   c,$89AC
89a8: ab           xor  e
89a9: 9c           sbc  a,h
89aa: 39           add  hl,sp
89ab: 16 ab        ld   d,$AB
89ad: 9c           sbc  a,h
89ae: 3a 1a ab     ld   a,($AB1A)
89b1: 9c           sbc  a,h
89b2: ff           rst  $38
89b3: 1b           dec  de
89b4: 16 ab        ld   d,$AB
89b6: 9c           sbc  a,h
89b7: 1c           inc  e
89b8: 00           nop
89b9: 1d           dec  e
89ba: 97           sub  a
89bb: 1d           dec  e
89bc: 09           add  hl,bc
89bd: ab           xor  e
89be: 9c           sbc  a,h
89bf: 1e 11        ld   e,$11
89c1: ab           xor  e
89c2: 9c           sbc  a,h
89c3: ff           rst  $38
89c4: 03           inc  bc
89c5: 03           inc  bc
89c6: 43           ld   b,e
89c7: a2           and  d
89c8: 09           add  hl,bc
89c9: 15           dec  d
89ca: 43           ld   b,e
89cb: a2           and  d
89cc: 15           dec  d
89cd: 0f           rrca
89ce: 43           ld   b,e
89cf: a2           and  d
89d0: 2b           dec  hl
89d1: 09           add  hl,bc
89d2: 4b           ld   c,e
89d3: 9b           sbc  a,e
89d4: 2e 16        ld   l,$16
89d6: b5           or   l
89d7: 9b           sbc  a,e
89d8: 2f           cpl
89d9: 09           add  hl,bc
89da: e1           pop  hl
89db: 9a           sbc  a,d
89dc: 33           inc  sp
89dd: 09           add  hl,bc
89de: 91           sub  c
89df: 9a           sbc  a,d
89e0: ff           rst  $38
89e1: 00           nop
89e2: 18 8d        jr   $8971
89e4: a2           and  d
89e5: 01 0c 11     ld   bc,$110C
89e8: a2           and  d
89e9: 03           inc  bc
89ea: 0c           inc  c
89eb: af           xor  a
89ec: a1           and  c
89ed: 05           dec  b
89ee: 03           inc  bc
89ef: 43           ld   b,e
89f0: a2           and  d
89f1: 07           rlca
89f2: 0c           inc  c
89f3: af           xor  a
89f4: a1           and  c
89f5: 0b           dec  bc
89f6: 0c           inc  c
89f7: af           xor  a
89f8: a1           and  c
89f9: 0c           inc  c
89fa: 19           add  hl,de
89fb: 43           ld   b,e
89fc: a2           and  d
89fd: 0f           rrca
89fe: 0c           inc  c
89ff: af           xor  a
8a00: a1           and  c
8a01: 13           inc  de
8a02: 0c           inc  c
8a03: af           xor  a
8a04: a1           and  c
8a05: 14           inc  d
8a06: 03           inc  bc
8a07: 43           ld   b,e
8a08: a2           and  d
8a09: 17           rla
8a0a: 0c           inc  c
8a0b: af           xor  a
8a0c: a1           and  c
8a0d: 1b           dec  de
8a0e: 0c           inc  c
8a0f: 4d           ld   c,l
8a10: a1           and  c
8a11: 1c           inc  e
8a12: 18 c7        jr   $89DB
8a14: a2           and  d
8a15: 1d           dec  e
8a16: 00           nop
8a17: f5           push af
8a18: 97           sub  a
8a19: 20 1a        jr   nz,$8A35
8a1b: 59           ld   e,c
8a1c: a3           and  e
8a1d: 25           dec  h
8a1e: 1a           ld   a,(de)
8a1f: 59           ld   e,c
8a20: a3           and  e
8a21: 2a 1a 59     ld   hl,($591A)
8a24: a3           and  e
8a25: ff           rst  $38
8a26: 16 00        ld   d,$00
8a28: 67           ld   h,a
8a29: 9a           sbc  a,d
8a2a: 17           rla
8a2b: 16 67        ld   d,$67
8a2d: 99           sbc  a,c
8a2e: 19           add  hl,de
8a2f: 09           add  hl,bc
8a30: 11 9a 1c     ld   de,$1C9A
8a33: 13           inc  de
8a34: c9           ret
8a35: 99           sbc  a,c
8a36: 22 02 c9     ld   ($C902),hl
8a39: 99           sbc  a,c
8a3a: 23           inc  hl
8a3b: 0c           inc  c
8a3c: 67           ld   h,a
8a3d: 99           sbc  a,c
8a3e: 2a 1a 67     ld   hl,($671A)
8a41: 9a           sbc  a,d
8a42: 2c           inc  l
8a43: 00           nop
8a44: 11 9a 2d     ld   de,$2D9A
8a47: 07           rlca
8a48: c9           ret
8a49: 99           sbc  a,c
8a4a: 32 11 11     ld   ($1111),a
8a4d: 9a           sbc  a,d
8a4e: 33           inc  sp
8a4f: 18 67        jr   $8AB8
8a51: 9a           sbc  a,d
8a52: 35           dec  (hl)
8a53: 03           inc  bc
8a54: 11 9a 3a     ld   de,$3A9A
8a57: 0f           rrca
8a58: 67           ld   h,a
8a59: 99           sbc  a,c
8a5a: 3b           dec  sp
8a5b: 16 67        ld   d,$67
8a5d: 9a           sbc  a,d
8a5e: ff           rst  $38
8a5f: 06 02        ld   b,$02
8a61: 67           ld   h,a
8a62: 9a           sbc  a,d
8a63: 08           ex   af,af'
8a64: 16 c9        ld   d,$C9
8a66: 99           sbc  a,c
8a67: 09           add  hl,bc
8a68: 0f           rrca
8a69: 67           ld   h,a
8a6a: 9a           sbc  a,d
8a6b: 10 00        djnz $8A6D
8a6d: 67           ld   h,a
8a6e: 9a           sbc  a,d
8a6f: 11 1a 67     ld   de,$671A
8a72: 9a           sbc  a,d
8a73: 12           ld   (de),a
8a74: 0c           inc  c
8a75: c9           ret
8a76: 99           sbc  a,c
8a77: 13           inc  de
8a78: 17           rla
8a79: 11 9a 19     ld   de,$199A
8a7c: 04           inc  b
8a7d: 67           ld   h,a
8a7e: 9a           sbc  a,d
8a7f: 1a           ld   a,(de)
8a80: 08           ex   af,af'
8a81: 11 9a 1c     ld   de,$1C9A
8a84: 16 c9        ld   d,$C9
8a86: 99           sbc  a,c
8a87: 1d           dec  e
8a88: 0f           rrca
8a89: 67           ld   h,a
8a8a: 9a           sbc  a,d
8a8b: 1e 04        ld   e,$04
8a8d: 67           ld   h,a
8a8e: 9a           sbc  a,d
8a8f: 36 0b        ld   (hl),$0B
8a91: d7           rst  $10
8a92: 9d           sbc  a,l
8a93: 38 0a        jr   c,$8A9F
8a95: 65           ld   h,l
8a96: 9d           sbc  a,l
8a97: 3c           inc  a
8a98: 0a           ld   a,(bc)
8a99: 0d           dec  c
8a9a: 9e           sbc  a,(hl)
8a9b: ff           rst  $38
8a9c: 00           nop
8a9d: 0b           dec  bc
8a9e: 7f           ld   a,a
8a9f: 9e           sbc  a,(hl)
8aa0: 03           inc  bc
8aa1: 18 ed        jr   $8A90
8aa3: 9e           sbc  a,(hl)
8aa4: 04           inc  b
8aa5: 02           ld   (bc),a
8aa6: ef           rst  $28
8aa7: 9c           sbc  a,h
8aa8: 06 0b        ld   b,$0B
8aaa: ab           xor  e
8aab: 9c           sbc  a,h
8aac: 08           ex   af,af'
8aad: 14           inc  d
8aae: 19           add  hl,de
8aaf: 9d           sbc  a,l
8ab0: 0c           inc  c
8ab1: 02           ld   (bc),a
8ab2: 3b           dec  sp
8ab3: 9d           sbc  a,l
8ab4: 14           inc  d
8ab5: 00           nop
8ab6: 2b           dec  hl
8ab7: 9f           sbc  a,a
8ab8: 18 14        jr   $8ACE
8aba: cd 9c 1c     call $1C9C
8abd: 18 cd        jr   $8A8C
8abf: 9c           sbc  a,h
8ac0: 1d           dec  e
8ac1: 14           inc  d
8ac2: ab           xor  e
8ac3: 9c           sbc  a,h
8ac4: 22 18 ab     ld   ($AB18),hl
8ac7: 9c           sbc  a,h
8ac8: 25           dec  h
8ac9: 01 ab 9c     ld   bc,$9CAB
8acc: ff           rst  $38
8acd: 0c           inc  c
8ace: 18 73        jr   $8B43
8ad0: a0           and  b
8ad1: 25           dec  h
8ad2: 00           nop
8ad3: ab           xor  e
8ad4: 9c           sbc  a,h
8ad5: 2a 12 ab     ld   hl,($AB12)
8ad8: 9c           sbc  a,h
8ad9: 2b           dec  hl
8ada: 05           dec  b
8adb: 19           add  hl,de
8adc: 9d           sbc  a,l
8add: 2f           cpl
8ade: 11 3b 9d     ld   de,$9D3B
8ae1: 37           scf
8ae2: 11 ef 9c     ld   de,$9CEF
8ae5: 3b           dec  sp
8ae6: 05           dec  b
8ae7: cd 9c 3c     call $3C9C
8aea: 12           ld   (de),a
8aeb: ab           xor  e
8aec: 9c           sbc  a,h
8aed: ff           rst  $38
8aee: 03           inc  bc
8aef: 00           nop
8af0: ab           xor  e
8af1: 9c           sbc  a,h
8af2: 04           inc  b
8af3: 1a           ld   a,(de)
8af4: ab           xor  e
8af5: 9c           sbc  a,h
8af6: 27           daa
8af7: 00           nop
8af8: ab           xor  e
8af9: 9c           sbc  a,h
8afa: 2f           cpl
8afb: 04           inc  b
8afc: d7           rst  $10
8afd: 9d           sbc  a,l
8afe: 31 03 65     ld   sp,$6503
8b01: 9d           sbc  a,l
8b02: 32 18 3d     ld   ($3D18),a
8b05: a0           and  b
8b06: 34           inc  (hl)
8b07: 14           inc  d
8b08: 19           add  hl,de
8b09: 9d           sbc  a,l
8b0a: 35           dec  (hl)
8b0b: 03           inc  bc
8b0c: 0d           dec  c
8b0d: 9e           sbc  a,(hl)
8b0e: 38 10        jr   c,$8B20
8b10: 19           add  hl,de
8b11: 9d           sbc  a,l
8b12: 39           add  hl,sp
8b13: 04           inc  b
8b14: 7f           ld   a,a
8b15: 9e           sbc  a,(hl)
8b16: 3c           inc  a
8b17: 18 ef        jr   $8B08
8b19: 9c           sbc  a,h
8b1a: ff           rst  $38
8b1b: 00           nop
8b1c: 18 3b        jr   $8B59
8b1e: 9d           sbc  a,l
8b1f: 04           inc  b
8b20: 10 9d        djnz $8ABF
8b22: 9f           sbc  a,a
8b23: 0d           dec  c
8b24: 0b           dec  bc
8b25: 7b           ld   a,e
8b26: a3           and  e
8b27: 18 19        jr   $8B42
8b29: d5           push de
8b2a: a2           and  d
8b2b: 19           add  hl,de
8b2c: 01 d5 a2     ld   bc,$A2D5
8b2f: 24           inc  h
8b30: 0a           ld   a,(bc)
8b31: f7           rst  $30
8b32: a2           and  d
8b33: 2b           dec  hl
8b34: 11 39 a3     ld   de,$A339
8b37: 2f           cpl
8b38: 11 53 a0     ld   de,$A053
8b3b: 35           dec  (hl)
8b3c: 02           ld   (bc),a
8b3d: f7           rst  $30
8b3e: a2           and  d
8b3f: 38 18        jr   c,$8B59
8b41: d5           push de
8b42: a2           and  d
8b43: 3d           dec  a
8b44: 0f           rrca
8b45: 07           rlca
8b46: a5           and  l
8b47: ff           rst  $38
8b48: 00           nop
8b49: 0f           rrca
8b4a: e9           jp   (hl)
8b4b: a3           and  e
8b4c: 05           dec  b
8b4d: 04           inc  b
8b4e: f7           rst  $30
8b4f: a2           and  d
8b50: 06 00        ld   b,$00
8b52: 19           add  hl,de
8b53: a1           and  c
8b54: 0b           dec  bc
8b55: 00           nop
8b56: bd           cp   l
8b57: a0           and  b
8b58: 2c           inc  l
8b59: 09           add  hl,bc
8b5a: 4b           ld   c,e
8b5b: 9b           sbc  a,e
8b5c: 2f           cpl
8b5d: 16 b5        ld   d,$B5
8b5f: 9b           sbc  a,e
8b60: 30 09        jr   nc,$8B6B
8b62: e1           pop  hl
8b63: 9a           sbc  a,d
8b64: 34           inc  (hl)
8b65: 09           add  hl,bc
8b66: 91           sub  c
8b67: 9a           sbc  a,d
8b68: ff           rst  $38
8b69: 0e 18        ld   c,$18
8b6b: cb a5        res  4,l
8b6d: 0f           rrca
8b6e: 02           ld   (bc),a
8b6f: cb a5        res  4,l
8b71: 11 0a cb     ld   de,$CB0A
8b74: a5           and  l
8b75: 14           inc  d
8b76: 08           ex   af,af'
8b77: 81           add  a,c
8b78: a5           and  l
8b79: 1a           ld   a,(de)
8b7a: 08           ex   af,af'
8b7b: 81           add  a,c
8b7c: a5           and  l
8b7d: 20 16        jr   nz,$8B95
8b7f: 1b           dec  de
8b80: a6           and  (hl)
8b81: 21 06 cb     ld   hl,$CB06
8b84: a5           and  l
8b85: 27           daa
8b86: 16 f9        ld   d,$F9
8b88: a5           and  l
8b89: 29           add  hl,hl
8b8a: 16 f9        ld   d,$F9
8b8c: a5           and  l
8b8d: 2b           dec  hl
8b8e: 16 f9        ld   d,$F9
8b90: a5           and  l
8b91: 35           dec  (hl)
8b92: 11 1f a0     ld   de,$A01F
8b95: 36 0b        ld   (hl),$0B
8b97: 91           sub  c
8b98: a6           and  (hl)
8b99: 38 08        jr   c,$8BA3
8b9b: cb a5        res  4,l
8b9d: 39           add  hl,sp
8b9e: 02           ld   (bc),a
8b9f: cb a5        res  4,l
8ba1: 3a 0b 91     ld   a,($910B)
8ba4: a6           and  (hl)
8ba5: 3b           dec  sp
8ba6: 16 cb        ld   d,$CB
8ba8: a5           and  l
8ba9: ff           rst  $38
8baa: 03           inc  bc
8bab: 19           add  hl,de
8bac: c3 a6 04     jp   $04A6
8baf: 0f           rrca
8bb0: e7           rst  $20
8bb1: a5           and  l
8bb2: 05           dec  b
8bb3: 09           add  hl,bc
8bb4: 91           sub  c
8bb5: a6           and  (hl)
8bb6: 09           add  hl,bc
8bb7: 09           add  hl,bc
8bb8: 91           sub  c
8bb9: a6           and  (hl)
8bba: 12           ld   (de),a
8bbb: 09           add  hl,bc
8bbc: d5           push de
8bbd: a5           and  l
8bbe: 13           inc  de
8bbf: 03           inc  bc
8bc0: 91           sub  c
8bc1: a6           and  (hl)
8bc2: 17           rla
8bc3: 03           inc  bc
8bc4: 91           sub  c
8bc5: a6           and  (hl)
8bc6: 23           inc  hl
8bc7: 11 ab 9c     ld   de,$9CAB
8bca: 24           inc  h
8bcb: 0b           dec  bc
8bcc: ab           xor  e
8bcd: 9c           sbc  a,h
8bce: 2b           dec  hl
8bcf: 1a           ld   a,(de)
8bd0: 8d           adc  a,l
8bd1: a3           and  e
8bd2: 2f           cpl
8bd3: 15           dec  d
8bd4: ab           xor  e
8bd5: 9c           sbc  a,h
8bd6: 30 05        jr   nc,$8BDD
8bd8: ab           xor  e
8bd9: 9c           sbc  a,h
8bda: 33           inc  sp
8bdb: 16 8d        ld   d,$8D
8bdd: a3           and  e
8bde: 34           inc  (hl)
8bdf: 04           inc  b
8be0: 3b           dec  sp
8be1: 9d           sbc  a,l
8be2: 37           scf
8be3: 12           ld   (de),a
8be4: 8d           adc  a,l
8be5: a3           and  e
8be6: 3b           dec  sp
8be7: 0e 8d        ld   c,$8D
8be9: a3           and  e
8bea: 3c           inc  a
8beb: 04           inc  b
8bec: ef           rst  $28
8bed: 9c           sbc  a,h
8bee: ff           rst  $38
8bef: 00           nop
8bf0: 00           nop
8bf1: ef           rst  $28
8bf2: 9c           sbc  a,h
8bf3: 03           inc  bc
8bf4: 00           nop
8bf5: b7           or   a
8bf6: a3           and  e
8bf7: 04           inc  b
8bf8: 0e cd        ld   c,$CD
8bfa: 9c           sbc  a,h
8bfb: 08           ex   af,af'
8bfc: 12           ld   (de),a
8bfd: cd 9c 09     call $099C
8c00: 0e ab        ld   c,$AB
8c02: 9c           sbc  a,h
8c03: 0d           dec  c
8c04: 11 ab 9c     ld   de,$9CAB
8c07: 10 16        djnz $8C1F
8c09: cd 9c 14     call $149C
8c0c: 1a           ld   a,(de)
8c0d: cd 9c 15     call $159C
8c10: 16 ab        ld   d,$AB
8c12: 9c           sbc  a,h
8c13: 18 1a        jr   $8C2F
8c15: ab           xor  e
8c16: 9c           sbc  a,h
8c17: 20 00        jr   nz,$8C19
8c19: f7           rst  $30
8c1a: a2           and  d
8c1b: 2e 00        ld   l,$00
8c1d: f7           rst  $30
8c1e: a2           and  d
8c1f: 32 06 f7     ld   ($F706),a
8c22: a2           and  d
8c23: ff           rst  $38
8c24: 00           nop
8c25: 09           add  hl,bc
8c26: 85           add  a,l
8c27: a4           and  h
8c28: 02           ld   (bc),a
8c29: 16 85        ld   d,$85
8c2b: a4           and  h
8c2c: 11 08 15     ld   de,$1508
8c2f: a4           and  h
8c30: 24           inc  h
8c31: 02           ld   (bc),a
8c32: 15           dec  d
8c33: a4           and  h
8c34: 30 16        jr   nc,$8C4C
8c36: 85           add  a,l
8c37: a4           and  h
8c38: ff           rst  $38
8c39: 0d           dec  c
8c3a: 01 ab 9c     ld   bc,$9CAB
8c3d: 0e 19        ld   c,$19
8c3f: ab           xor  e
8c40: 9c           sbc  a,h
8c41: 0f           rrca
8c42: 11 ab 9c     ld   de,$9CAB
8c45: 10 08        djnz $8C4F
8c47: ab           xor  e
8c48: 9c           sbc  a,h
8c49: 23           inc  hl
8c4a: 14           inc  d
8c4b: 5f           ld   e,a
8c4c: a5           and  l
8c4d: 2a 1a 19     ld   hl,($191A)
8c50: 9d           sbc  a,l
8c51: 2d           dec  l
8c52: 00           nop
8c53: 7d           ld   a,l
8c54: a6           and  (hl)
8c55: 33           inc  sp
8c56: 02           ld   (bc),a
8c57: 33           inc  sp
8c58: a5           and  l
8c59: 36 1a        ld   (hl),$1A
8c5b: cd 9c 37     call $379C
8c5e: 00           nop
8c5f: ab           xor  e
8c60: 9c           sbc  a,h
8c61: 39           add  hl,sp
8c62: 13           inc  de
8c63: 55           ld   d,l
8c64: a5           and  l
8c65: 3a 19 ab     ld   a,($AB19)
8c68: 9c           sbc  a,h
8c69: 3c           inc  a
8c6a: 06 ab        ld   b,$AB
8c6c: 9c           sbc  a,h
8c6d: ff           rst  $38
8c6e: 1f           rra
8c6f: 08           ex   af,af'
8c70: ab           xor  e
8c71: 9c           sbc  a,h
8c72: 23           inc  hl
8c73: 11 f7 a2     ld   de,$A2F7
8c76: 26 01        ld   h,$01
8c78: d5           push de
8c79: a2           and  d
8c7a: ff           rst  $38
8c7b: 03           inc  bc
8c7c: 19           add  hl,de
8c7d: c3 a6 04     jp   $04A6
8c80: 09           add  hl,bc
8c81: e7           rst  $20
8c82: a5           and  l
8c83: 05           dec  b
8c84: 03           inc  bc
8c85: 91           sub  c
8c86: a6           and  (hl)
8c87: 09           add  hl,bc
8c88: 03           inc  bc
8c89: 91           sub  c
8c8a: a6           and  (hl)
8c8b: 12           ld   (de),a
8c8c: 13           inc  de
8c8d: d5           push de
8c8e: a5           and  l
8c8f: 13           inc  de
8c90: 0d           dec  c
8c91: 91           sub  c
8c92: a6           and  (hl)
8c93: 17           rla
8c94: 0d           dec  c
8c95: 91           sub  c
8c96: a6           and  (hl)
8c97: 1f           rra
8c98: 19           add  hl,de
8c99: c3 a6 20     jp   $20A6
8c9c: 0f           rrca
8c9d: e7           rst  $20
8c9e: a5           and  l
8c9f: 21 09 91     ld   hl,$9109
8ca2: a6           and  (hl)
8ca3: 25           dec  h
8ca4: 09           add  hl,bc
8ca5: 91           sub  c
8ca6: a6           and  (hl)
8ca7: ff           rst  $38
8ca8: 01 00 ff     ld   bc,$FF00
8cab: 8d           adc  a,l
8cac: 2a 09 4b     ld   hl,($4B09)
8caf: 9b           sbc  a,e
8cb0: 2d           dec  l
8cb1: 16 b5        ld   d,$B5
8cb3: 9b           sbc  a,e
8cb4: 2e 09        ld   l,$09
8cb6: e1           pop  hl
8cb7: 9a           sbc  a,d
8cb8: 32 09 91     ld   ($9109),a
8cbb: 9a           sbc  a,d
8cbc: ff           rst  $38
8cbd: 04           inc  b
8cbe: 0c           inc  c
8cbf: 03           inc  bc
8cc0: f8           ret  m
8cc1: 03           inc  bc
8cc2: f8           ret  m
8cc3: 0c           inc  c
8cc4: fa 0d fa     jp   m,$FA0D
8cc7: 0e fa        ld   c,$FA
8cc9: 0f           rrca
8cca: fa 27 fa     jp   m,$FA27
8ccd: 28 fa        jr   z,$8CC9
8ccf: 29           add  hl,hl
8cd0: fa 03 f8     jp   m,$F803
8cd3: 03           inc  bc
8cd4: f8           ret  m
8cd5: 03           inc  bc
8cd6: f8           ret  m
8cd7: 1a           ld   a,(de)
8cd8: fa 1b fa     jp   m,$FA1B
8cdb: 02           ld   (bc),a
8cdc: fa 03 fa     jp   m,$FA03
8cdf: 06 fa        ld   b,$FA
8ce1: 07           rlca
8ce2: fa 12 fa     jp   m,$FA12
8ce5: 13           inc  de
8ce6: fa 16 fa     jp   m,$FA16
8ce9: 17           rla
8cea: fa 1e fa     jp   m,$FA1E
8ced: 1f           rra
8cee: fa 18 fa     jp   m,$FA18
8cf1: 19           add  hl,de
8cf2: fa 00 fa     jp   m,$FA00
8cf5: 01 fa 04     ld   bc,$04FA
8cf8: fa 05 fa     jp   m,$FA05
8cfb: 10 fa        djnz $8CF7
8cfd: 11 fa 14     ld   de,$14FA
8d00: fa 15 fa     jp   m,$FA15
8d03: 1c           inc  e
8d04: fa 1d fa     jp   m,$FA1D
8d07: 03           inc  bc
8d08: f8           ret  m
8d09: 03           inc  bc
8d0a: f8           ret  m
8d0b: 08           ex   af,af'
8d0c: fa 09 fa     jp   m,$FA09
8d0f: 0a           ld   a,(bc)
8d10: fa 0b fa     jp   m,$FA0B
8d13: 20 fa        jr   nz,$8D0F
8d15: 03           inc  bc
8d16: f8           ret  m
8d17: 03           inc  bc
8d18: f8           ret  m
8d19: 03           inc  bc
8d1a: f8           ret  m
8d1b: 03           inc  bc
8d1c: f8           ret  m
8d1d: 03           inc  bc
8d1e: f8           ret  m
8d1f: 01 01 21     ld   bc,$2101
8d22: fa 04 0d     jp   m,$0D04
8d25: 3d           dec  a
8d26: fa 3e fa     jp   m,$FA3E
8d29: 3f           ccf
8d2a: fa 3f fa     jp   m,$FA3F
8d2d: 40           ld   b,b
8d2e: fa 3c fa     jp   m,$FA3C
8d31: 34           inc  (hl)
8d32: fa 35 fa     jp   m,$FA35
8d35: 35           dec  (hl)
8d36: fa 35 fa     jp   m,$FA35
8d39: 39           add  hl,sp
8d3a: fa 35 fa     jp   m,$FA35
8d3d: 3b           dec  sp
8d3e: fa 26 fa     jp   m,$FA26
8d41: 07           rlca
8d42: f8           ret  m
8d43: 07           rlca
8d44: f8           ret  m
8d45: 07           rlca
8d46: f8           ret  m
8d47: 07           rlca
8d48: f8           ret  m
8d49: 07           rlca
8d4a: f8           ret  m
8d4b: 32 fa 33     ld   ($33FA),a
8d4e: fa 36 fa     jp   m,$FA36
8d51: 36 fa        ld   (hl),$FA
8d53: 37           scf
8d54: fa 38 fa     jp   m,$FA38
8d57: 3a fa 24     ld   a,($24FA)
8d5a: fa 07 f8     jp   m,$F807
8d5d: 07           rlca
8d5e: f8           ret  m
8d5f: 07           rlca
8d60: f8           ret  m
8d61: 07           rlca
8d62: f8           ret  m
8d63: 07           rlca
8d64: f8           ret  m
8d65: 2c           inc  l
8d66: fa 2d fa     jp   m,$FA2D
8d69: 30 fa        jr   nc,$8D65
8d6b: 30 fa        jr   nc,$8D67
8d6d: 2e fa        ld   l,$FA
8d6f: 2f           cpl
8d70: fa 31 fa     jp   m,$FA31
8d73: 22 fa 23     ld   ($23FA),hl
8d76: fa 25 fa     jp   m,$FA25
8d79: 07           rlca
8d7a: f8           ret  m
8d7b: 07           rlca
8d7c: f8           ret  m
8d7d: 07           rlca
8d7e: f8           ret  m
8d7f: 2a fa 2b     ld   hl,($2BFA)
8d82: fa 03 f8     jp   m,$F803
8d85: 03           inc  bc
8d86: f8           ret  m
8d87: 03           inc  bc
8d88: f8           ret  m
8d89: 03           inc  bc
8d8a: f8           ret  m
8d8b: 03           inc  bc
8d8c: f8           ret  m
8d8d: 02           ld   (bc),a
8d8e: 06 0c        ld   b,$0C
8d90: be           cp   (hl)
8d91: 08           ex   af,af'
8d92: be           cp   (hl)
8d93: 01 b8 01     ld   bc,$01B8
8d96: b8           cp   b
8d97: 01 b8 0d     ld   bc,$0DB8
8d9a: be           cp   (hl)
8d9b: 0a           ld   a,(bc)
8d9c: be           cp   (hl)
8d9d: 0e be        ld   c,$BE
8d9f: 0f           rrca
8da0: be           cp   (hl)
8da1: 10 be        djnz $8D61
8da3: 11 be 0b     ld   de,$0BBE
8da6: be           cp   (hl)
8da7: 03           inc  bc
8da8: 06 cb        ld   b,$CB
8daa: a9           xor  c
8dab: cc a9 00     call z,$00A9
8dae: a8           xor  b
8daf: 00           nop
8db0: a8           xor  b
8db1: 00           nop
8db2: a8           xor  b
8db3: cd a9 02     call $02A9
8db6: be           cp   (hl)
8db7: 09           add  hl,bc
8db8: be           cp   (hl)
8db9: 12           ld   (de),a
8dba: be           cp   (hl)
8dbb: 13           inc  de
8dbc: be           cp   (hl)
8dbd: 14           inc  d
8dbe: be           cp   (hl)
8dbf: 03           inc  bc
8dc0: be           cp   (hl)
8dc1: 00           nop
8dc2: be           cp   (hl)
8dc3: 08           ex   af,af'
8dc4: be           cp   (hl)
8dc5: 01 b8 01     ld   bc,$01B8
8dc8: b8           cp   b
8dc9: 01 b8 01     ld   bc,$01B8
8dcc: be           cp   (hl)
8dcd: 04           inc  b
8dce: 06 06        ld   b,$06
8dd0: be           cp   (hl)
8dd1: 08           ex   af,af'
8dd2: be           cp   (hl)
8dd3: 01 b8 01     ld   bc,$01B8
8dd6: b8           cp   b
8dd7: 01 b8 07     ld   bc,$07B8
8dda: be           cp   (hl)
8ddb: 04           inc  b
8ddc: be           cp   (hl)
8ddd: 08           ex   af,af'
8dde: be           cp   (hl)
8ddf: 01 b8 01     ld   bc,$01B8
8de2: b8           cp   b
8de3: 01 b8 05     ld   bc,$05B8
8de6: be           cp   (hl)
8de7: 06 be        ld   b,$BE
8de9: 08           ex   af,af'
8dea: be           cp   (hl)
8deb: 01 b8 01     ld   bc,$01B8
8dee: b8           cp   b
8def: 01 b8 07     ld   bc,$07B8
8df2: be           cp   (hl)
8df3: 04           inc  b
8df4: be           cp   (hl)
8df5: 08           ex   af,af'
8df6: be           cp   (hl)
8df7: 01 b8 01     ld   bc,$01B8
8dfa: b8           cp   b
8dfb: 01 b8 05     ld   bc,$05B8
8dfe: be           cp   (hl)
8dff: 04           inc  b
8e00: 09           add  hl,bc
8e01: 16 dd        ld   d,$DD
8e03: 17           rla
8e04: dd           db   $dd
8e05: 1a           ld   a,(de)
8e06: dd           db   $dd
8e07: 1b           dec  de
8e08: dd           db   $dd
8e09: 1e dd        ld   e,$DD
8e0b: 3e dd        ld   a,$DD
8e0d: fe dd        cp   $DD
8e0f: ff           rst  $38
8e10: dd           db   $dd
8e11: fe dd        cp   $DD
8e13: 14           inc  d
8e14: dd           db   $dd
8e15: 15           dec  d
8e16: dd           db   $dd
8e17: 18 dd        jr   $8DF6
8e19: 19           add  hl,de
8e1a: dd           db   $dd
8e1b: 1c           inc  e
8e1c: dd           db   $dd
8e1d: 3d           dec  a
8e1e: dd           db   $dd
8e1f: 3a dd 3b     ld   a,($3BDD)
8e22: dd           db   $dd
8e23: fe dd        cp   $DD
8e25: 02           ld   (bc),a
8e26: dd           db   $dd
8e27: 03           inc  bc
8e28: dd           db   $dd
8e29: 06 dd        ld   b,$DD
8e2b: 07           rlca
8e2c: dd           db   $dd
8e2d: 0a           ld   a,(bc)
8e2e: dd           db   $dd
8e2f: 0b           dec  bc
8e30: dd 39        add  ix,sp
8e32: dd           db   $dd
8e33: 37           scf
8e34: dd           db   $dd
8e35: 38 dd        jr   c,$8E14
8e37: 00           nop
8e38: dd           db   $dd
8e39: 01 dd 04     ld   bc,$04DD
8e3c: dd           db   $dd
8e3d: 05           dec  b
8e3e: dd           db   $dd
8e3f: 08           ex   af,af'
8e40: dd 09        add  ix,bc
8e42: dd           db   $dd
8e43: 0c           inc  c
8e44: dd 35 dd     dec  (ix-$23)
8e47: 36 dd        ld   (hl),$DD
8e49: 07           rlca
8e4a: 08           ex   af,af'
8e4b: 0a           ld   a,(bc)
8e4c: f8           ret  m
8e4d: 0a           ld   a,(bc)
8e4e: f8           ret  m
8e4f: 0a           ld   a,(bc)
8e50: f8           ret  m
8e51: 0a           ld   a,(bc)
8e52: f8           ret  m
8e53: 0a           ld   a,(bc)
8e54: f8           ret  m
8e55: ee fa        xor  $FA
8e57: ef           rst  $28
8e58: fa 0a f8     jp   m,$F80A
8e5b: 0a           ld   a,(bc)
8e5c: f8           ret  m
8e5d: 84           add  a,h
8e5e: fa 87 fa     jp   m,$FA87
8e61: 88           adc  a,b
8e62: fa 8a fa     jp   m,$FA8A
8e65: ed           db   $ed
8e66: fa 00 f8     jp   m,$F800
8e69: f0           ret  p
8e6a: fa 82 fa     jp   m,$FA82
8e6d: 83           add  a,e
8e6e: fa 85 fa     jp   m,$FA85
8e71: 86           add  a,(hl)
8e72: fa 89 fa     jp   m,$FA89
8e75: 8b           adc  a,e
8e76: fa 00 f8     jp   m,$F800
8e79: f1           pop  af
8e7a: fa 8e fa     jp   m,$FA8E
8e7d: 8f           adc  a,a
8e7e: fa 92 fa     jp   m,$FA92
8e81: 93           sub  e
8e82: fa 96 fa     jp   m,$FA96
8e85: 97           sub  a
8e86: fa 00 f8     jp   m,$F800
8e89: f2 fa 8c     jp   p,$8CFA
8e8c: fa 8d fa     jp   m,$FA8D
8e8f: 90           sub  b
8e90: fa 91 fa     jp   m,$FA91
8e93: 94           sub  h
8e94: fa 95 fa     jp   m,$FA95
8e97: 00           nop
8e98: f8           ret  m
8e99: f3           di
8e9a: fa 99 fa     jp   m,$FA99
8e9d: 9a           sbc  a,d
8e9e: fa 9d fa     jp   m,$FA9D
8ea1: 9e           sbc  a,(hl)
8ea2: fa a1 fa     jp   m,$FAA1
8ea5: a2           and  d
8ea6: fa 00 f8     jp   m,$F800
8ea9: 00           nop
8eaa: f8           ret  m
8eab: 98           sbc  a,b
8eac: fa 03 f8     jp   m,$F803
8eaf: 9b           sbc  a,e
8eb0: fa 9c fa     jp   m,$FA9C
8eb3: 9f           sbc  a,a
8eb4: fa a0 fa     jp   m,$FAA0
8eb7: 00           nop
8eb8: f8           ret  m
8eb9: 00           nop
8eba: f8           ret  m
8ebb: 01 01 f4     ld   bc,$F401
8ebe: fa 05 0a     jp   m,$0A05
8ec1: a5           and  l
8ec2: fa a6 fa     jp   m,$FAA6
8ec5: 03           inc  bc
8ec6: f8           ret  m
8ec7: 03           inc  bc
8ec8: f8           ret  m
8ec9: 03           inc  bc
8eca: f8           ret  m
8ecb: 03           inc  bc
8ecc: f8           ret  m
8ecd: a9           xor  c
8ece: fa aa fa     jp   m,$FAAA
8ed1: 00           nop
8ed2: f8           ret  m
8ed3: f5           push af
8ed4: fa a3 fa     jp   m,$FAA3
8ed7: a4           and  h
8ed8: fa 03 f8     jp   m,$F803
8edb: b3           or   e
8edc: fa b4 fa     jp   m,$FAB4
8edf: 03           inc  bc
8ee0: f8           ret  m
8ee1: a7           and  a
8ee2: fa a8 fa     jp   m,$FAA8
8ee5: 00           nop
8ee6: f8           ret  m
8ee7: f6 fa        or   $FA
8ee9: 8c           adc  a,h
8eea: fa af fa     jp   m,$FAAF
8eed: 03           inc  bc
8eee: f8           ret  m
8eef: b2           or   d
8ef0: fa a7 fa     jp   m,$FAA7
8ef3: fe 48        cp   $48
8ef5: ff           rst  $38
8ef6: 48           ld   c,b
8ef7: b7           or   a
8ef8: fa 00 f8     jp   m,$F800
8efb: f7           rst  $30
8efc: fa ad fa     jp   m,$FAAD
8eff: ae           xor  (hl)
8f00: fa 03 f8     jp   m,$F803
8f03: b5           or   l
8f04: fa 03 f8     jp   m,$F803
8f07: fc 48 fd     call m,$FD48
8f0a: 48           ld   c,b
8f0b: b6           or   (hl)
8f0c: fa 00 f8     jp   m,$F800
8f0f: f8           ret  m
8f10: fa ab fa     jp   m,$FAAB
8f13: ac           xor  h
8f14: fa be fa     jp   m,$FABE
8f17: bf           cp   a
8f18: fa bf fa     jp   m,$FABF
8f1b: bf           cp   a
8f1c: fa bf fa     jp   m,$FABF
8f1f: c8           ret  z
8f20: fa 00 f8     jp   m,$F800
8f23: f9           ld   sp,hl
8f24: fa 05 0b     jp   m,$0B05
8f27: a5           and  l
8f28: fa b0 fa     jp   m,$FAB0
8f2b: b1           or   c
8f2c: fa bd fa     jp   m,$FABD
8f2f: c0           ret  nz
8f30: fa c0 fa     jp   m,$FAC0
8f33: c0           ret  nz
8f34: fa c0 fa     jp   m,$FAC0
8f37: c6 fa        add  a,$FA
8f39: c7           rst  $00
8f3a: fa fa fa     jp   m,$FAFA
8f3d: a3           and  e
8f3e: fa ba fa     jp   m,$FABA
8f41: bb           cp   e
8f42: fa bc fa     jp   m,$FABC
8f45: c1           pop  bc
8f46: fa bc fa     jp   m,$FABC
8f49: c4 fa c4     call nz,$C4FA
8f4c: fa c5 fa     jp   m,$FAC5
8f4f: ca fa fb     jp   z,$FBFA
8f52: fa b8 fa     jp   m,$FAB8
8f55: b9           cp   c
8f56: fa 03 f8     jp   m,$F803
8f59: ce fa        adc  a,$FA
8f5b: cf           rst  $08
8f5c: fa cf fa     jp   m,$FACF
8f5f: d5           push de
8f60: fa c2 fa     jp   m,$FAC2
8f63: c3 fa c9     jp   $C9FA
8f66: fa fd fa     jp   m,$FAFD
8f69: e0           ret  po
8f6a: fa cb fa     jp   m,$FACB
8f6d: cd fa b9     call $B9FA
8f70: fa d0 fa     jp   m,$FAD0
8f73: d3 fa        out  ($FA),a
8f75: d4 fa d6     call nc,$D6FA
8f78: fa d7 fa     jp   m,$FAD7
8f7b: dc fa 00     call c,$00FA
8f7e: f8           ret  m
8f7f: da fa b9     jp   c,$B9FA
8f82: fa 03 f8     jp   m,$F803
8f85: cb fa        set  7,d
8f87: d1           pop  de
8f88: fa d1 fa     jp   m,$FAD1
8f8b: d2 fa d9     jp   nc,$D9FA
8f8e: fa d8 fa     jp   m,$FAD8
8f91: dd           db   $dd
8f92: fa 00 f8     jp   m,$F800
8f95: 05           dec  b
8f96: 0b           dec  bc
8f97: db fa        in   a,($FA)
8f99: b9           cp   c
8f9a: fa 03 f8     jp   m,$F803
8f9d: 03           inc  bc
8f9e: f8           ret  m
8f9f: b9           cp   c
8fa0: fa d8 fa     jp   m,$FAD8
8fa3: 07           rlca
8fa4: f8           ret  m
8fa5: 03           inc  bc
8fa6: f8           ret  m
8fa7: d8           ret  c
8fa8: fa de fa     jp   m,$FADE
8fab: 00           nop
8fac: f8           ret  m
8fad: db fa        in   a,($FA)
8faf: b9           cp   c
8fb0: fa 03 f8     jp   m,$F803
8fb3: 03           inc  bc
8fb4: f8           ret  m
8fb5: cb fa        set  7,d
8fb7: d7           rst  $10
8fb8: fa d9 fa     jp   m,$FAD9
8fbb: 03           inc  bc
8fbc: f8           ret  m
8fbd: d8           ret  c
8fbe: fa de fa     jp   m,$FADE
8fc1: 00           nop
8fc2: f8           ret  m
8fc3: db fa        in   a,($FA)
8fc5: b9           cp   c
8fc6: fa 03 f8     jp   m,$F803
8fc9: 03           inc  bc
8fca: f8           ret  m
8fcb: 03           inc  bc
8fcc: f8           ret  m
8fcd: e9           jp   (hl)
8fce: fa ea fa     jp   m,$FAEA
8fd1: eb           ex   de,hl
8fd2: fa ec fa     jp   m,$FAEC
8fd5: de fa        sbc  a,$FA
8fd7: 00           nop
8fd8: f8           ret  m
8fd9: db fa        in   a,($FA)
8fdb: b9           cp   c
8fdc: fa 03 f8     jp   m,$F803
8fdf: 03           inc  bc
8fe0: f8           ret  m
8fe1: e3           ex   (sp),hl
8fe2: fa e4 fa     jp   m,$FAE4
8fe5: e8           ret  pe
8fe6: fa 03 f8     jp   m,$F803
8fe9: d8           ret  c
8fea: fa de fa     jp   m,$FADE
8fed: ff           rst  $38
8fee: fa db fa     jp   m,$FADB
8ff1: b9           cp   c
8ff2: fa e5 fa     jp   m,$FAE5
8ff5: e6 fa        and  $FA
8ff7: e1           pop  hl
8ff8: fa e2 fa     jp   m,$FAE2
8ffb: e6 fa        and  $FA
8ffd: e7           rst  $20
8ffe: fa d8 fa     jp   m,$FAD8
9001: de fa        sbc  a,$FA
9003: 00           nop
9004: f8           ret  m
9005: 05           dec  b
9006: 0b           dec  bc
9007: db fa        in   a,($FA)
9009: fe 48        cp   $48
900b: ff           rst  $38
900c: 48           ld   c,b
900d: 03           inc  bc
900e: f8           ret  m
900f: 03           inc  bc
9010: f8           ret  m
9011: 03           inc  bc
9012: f8           ret  m
9013: 03           inc  bc
9014: f8           ret  m
9015: fe 48        cp   $48
9017: ff           rst  $38
9018: 48           ld   c,b
9019: de fa        sbc  a,$FA
901b: 00           nop
901c: f8           ret  m
901d: db fa        in   a,($FA)
901f: fc 48 fd     call m,$FD48
9022: 48           ld   c,b
9023: 03           inc  bc
9024: f8           ret  m
9025: 03           inc  bc
9026: f8           ret  m
9027: 03           inc  bc
9028: f8           ret  m
9029: 03           inc  bc
902a: f8           ret  m
902b: fc 48 fd     call m,$FD48
902e: 48           ld   c,b
902f: de fa        sbc  a,$FA
9031: fd           db   $fd
9032: fa db fa     jp   m,$FADB
9035: cb fa        set  7,d
9037: fc fa fc     call m,$FCFA
903a: fa fc fa     jp   m,$FAFC
903d: fc fa fc     call m,$FCFA
9040: fa fc fa     jp   m,$FAFC
9043: d7           rst  $10
9044: fa de fa     jp   m,$FADE
9047: 00           nop
9048: f8           ret  m
9049: 03           inc  bc
904a: f8           ret  m
904b: 03           inc  bc
904c: f8           ret  m
904d: 03           inc  bc
904e: f8           ret  m
904f: 03           inc  bc
9050: f8           ret  m
9051: 03           inc  bc
9052: f8           ret  m
9053: 03           inc  bc
9054: f8           ret  m
9055: 03           inc  bc
9056: f8           ret  m
9057: 79           ld   a,c
9058: fa 07 f8     jp   m,$F807
905b: 07           rlca
905c: f8           ret  m
905d: 00           nop
905e: f8           ret  m
905f: 03           inc  bc
9060: f8           ret  m
9061: 03           inc  bc
9062: f8           ret  m
9063: 03           inc  bc
9064: f8           ret  m
9065: 03           inc  bc
9066: f8           ret  m
9067: 03           inc  bc
9068: f8           ret  m
9069: 03           inc  bc
906a: f8           ret  m
906b: 03           inc  bc
906c: f8           ret  m
906d: 76           halt
906e: fa 77 fa     jp   m,$FA77
9071: 07           rlca
9072: f8           ret  m
9073: fe fa        cp   $FA
9075: 03           inc  bc
9076: 0b           dec  bc
9077: 03           inc  bc
9078: f8           ret  m
9079: 03           inc  bc
907a: f8           ret  m
907b: 03           inc  bc
907c: f8           ret  m
907d: 03           inc  bc
907e: f8           ret  m
907f: 03           inc  bc
9080: f8           ret  m
9081: 03           inc  bc
9082: f8           ret  m
9083: 03           inc  bc
9084: f8           ret  m
9085: 74           ld   (hl),h
9086: fa 75 fa     jp   m,$FA75
9089: de fa        sbc  a,$FA
908b: 00           nop
908c: f8           ret  m
908d: 03           inc  bc
908e: f8           ret  m
908f: 03           inc  bc
9090: f8           ret  m
9091: 03           inc  bc
9092: f8           ret  m
9093: 03           inc  bc
9094: f8           ret  m
9095: 03           inc  bc
9096: f8           ret  m
9097: 03           inc  bc
9098: f8           ret  m
9099: 03           inc  bc
909a: f8           ret  m
909b: 72           ld   (hl),d
909c: fa 73 fa     jp   m,$FA73
909f: de fa        sbc  a,$FA
90a1: 00           nop
90a2: f8           ret  m
90a3: 03           inc  bc
90a4: f8           ret  m
90a5: 03           inc  bc
90a6: f8           ret  m
90a7: 03           inc  bc
90a8: f8           ret  m
90a9: 03           inc  bc
90aa: f8           ret  m
90ab: 03           inc  bc
90ac: f8           ret  m
90ad: 03           inc  bc
90ae: f8           ret  m
90af: 03           inc  bc
90b0: f8           ret  m
90b1: 70           ld   (hl),b
90b2: fa 71 fa     jp   m,$FA71
90b5: 78           ld   a,b
90b6: fa 00 f8     jp   m,$F800
90b9: 01 0b 03     ld   bc,$030B
90bc: f8           ret  m
90bd: 03           inc  bc
90be: f8           ret  m
90bf: 03           inc  bc
90c0: f8           ret  m
90c1: 03           inc  bc
90c2: f8           ret  m
90c3: 03           inc  bc
90c4: f8           ret  m
90c5: 03           inc  bc
90c6: f8           ret  m
90c7: 03           inc  bc
90c8: f8           ret  m
90c9: 03           inc  bc
90ca: f8           ret  m
90cb: 03           inc  bc
90cc: f8           ret  m
90cd: 03           inc  bc
90ce: f8           ret  m
90cf: 00           nop
90d0: f8           ret  m
90d1: 01 0b 03     ld   bc,$030B
90d4: f8           ret  m
90d5: 03           inc  bc
90d6: f8           ret  m
90d7: 7e           ld   a,(hl)
90d8: fa 7e fa     jp   m,$FA7E
90db: 7e           ld   a,(hl)
90dc: fa 7e fa     jp   m,$FA7E
90df: 7e           ld   a,(hl)
90e0: fa 7e fa     jp   m,$FA7E
90e3: 03           inc  bc
90e4: f8           ret  m
90e5: 03           inc  bc
90e6: f8           ret  m
90e7: fd           db   $fd
90e8: fa 02 0b     jp   m,$0B02
90eb: 03           inc  bc
90ec: f8           ret  m
90ed: 03           inc  bc
90ee: f8           ret  m
90ef: 03           inc  bc
90f0: f8           ret  m
90f1: 03           inc  bc
90f2: f8           ret  m
90f3: 7f           ld   a,a
90f4: fa 7f fa     jp   m,$FA7F
90f7: 03           inc  bc
90f8: f8           ret  m
90f9: 03           inc  bc
90fa: f8           ret  m
90fb: 03           inc  bc
90fc: f8           ret  m
90fd: 03           inc  bc
90fe: f8           ret  m
90ff: 00           nop
9100: f8           ret  m
9101: 03           inc  bc
9102: f8           ret  m
9103: 03           inc  bc
9104: f8           ret  m
9105: 03           inc  bc
9106: f8           ret  m
9107: 7e           ld   a,(hl)
9108: fa 7e fa     jp   m,$FA7E
910b: 7e           ld   a,(hl)
910c: fa 7e fa     jp   m,$FA7E
910f: 03           inc  bc
9110: f8           ret  m
9111: 03           inc  bc
9112: f8           ret  m
9113: 03           inc  bc
9114: f8           ret  m
9115: 00           nop
9116: f8           ret  m
9117: 04           inc  b
9118: 0b           dec  bc
9119: 03           inc  bc
911a: f8           ret  m
911b: 03           inc  bc
911c: f8           ret  m
911d: 03           inc  bc
911e: f8           ret  m
911f: 03           inc  bc
9120: f8           ret  m
9121: 03           inc  bc
9122: f8           ret  m
9123: 03           inc  bc
9124: f8           ret  m
9125: 03           inc  bc
9126: f8           ret  m
9127: 03           inc  bc
9128: f8           ret  m
9129: 03           inc  bc
912a: f8           ret  m
912b: 03           inc  bc
912c: f8           ret  m
912d: fd           db   $fd
912e: fa 03 f8     jp   m,$F803
9131: 03           inc  bc
9132: f8           ret  m
9133: 03           inc  bc
9134: f8           ret  m
9135: 03           inc  bc
9136: f8           ret  m
9137: 03           inc  bc
9138: f8           ret  m
9139: 03           inc  bc
913a: f8           ret  m
913b: 03           inc  bc
913c: f8           ret  m
913d: 03           inc  bc
913e: f8           ret  m
913f: 03           inc  bc
9140: f8           ret  m
9141: 03           inc  bc
9142: f8           ret  m
9143: 7c           ld   a,h
9144: fa 7d fa     jp   m,$FA7D
9147: fe 48        cp   $48
9149: ff           rst  $38
914a: 48           ld   c,b
914b: 03           inc  bc
914c: f8           ret  m
914d: 03           inc  bc
914e: f8           ret  m
914f: 03           inc  bc
9150: f8           ret  m
9151: 03           inc  bc
9152: f8           ret  m
9153: fe 48        cp   $48
9155: ff           rst  $38
9156: 48           ld   c,b
9157: 7a           ld   a,d
9158: fa 7b fa     jp   m,$FA7B
915b: 0a           ld   a,(bc)
915c: f8           ret  m
915d: fc 48 fd     call m,$FD48
9160: 48           ld   c,b
9161: 03           inc  bc
9162: f8           ret  m
9163: 03           inc  bc
9164: f8           ret  m
9165: 03           inc  bc
9166: f8           ret  m
9167: 03           inc  bc
9168: f8           ret  m
9169: fc 48 fd     call m,$FD48
916c: 48           ld   c,b
916d: 2e e8        ld   l,$E8
916f: 2f           cpl
9170: e8           ret  pe
9171: 02           ld   (bc),a
9172: 04           inc  b
9173: 6a           ld   l,d
9174: fa 6b fa     jp   m,$FA6B
9177: 6e           ld   l,(hl)
9178: fa 6f fa     jp   m,$FA6F
917b: 68           ld   l,b
917c: fa 69 fa     jp   m,$FA69
917f: 6c           ld   l,h
9180: fa 6d fa     jp   m,$FA6D
9183: 06 04        ld   b,$04
9185: 00           nop
9186: e8           ret  pe
9187: 00           nop
9188: e8           ret  pe
9189: e6 ec        and  $EC
918b: e7           rst  $20
918c: ec 00 e8     call pe,$E800
918f: 00           nop
9190: e8           ret  pe
9191: e4 ec e5     call po,$E5EC
9194: ec da ec     call pe,$ECDA
9197: db ec        in   a,($EC)
9199: de ec        sbc  a,$EC
919b: df           rst  $18
919c: ec d8 ec     call pe,$ECD8
919f: d9           exx
91a0: ec dc ec     call pe,$ECDC
91a3: dd           db   $dd
91a4: ec d2 ec     call pe,$ECD2
91a7: d3 ec        out  ($EC),a
91a9: d6 ec        sub  $EC
91ab: d7           rst  $10
91ac: ec d0 ec     call pe,$ECD0
91af: d1           pop  de
91b0: ec d4 ec     call pe,$ECD4
91b3: d5           push de
91b4: ec 05 02     call pe,$0205
91b7: 00           nop
91b8: e8           ret  pe
91b9: 00           nop
91ba: e8           ret  pe
91bb: ea ec eb     jp   pe,$EBEC
91be: ec e8 ec     call pe,$ECE8
91c1: e9           jp   (hl)
91c2: ec e2 ec     call pe,$ECE2
91c5: e3           ex   (sp),hl
91c6: ec e0 ec     call pe,$ECE0
91c9: e1           pop  hl
91ca: ec 05 02     call pe,$0205
91cd: 54           ld   d,h
91ce: cc 03 cc     call z,$CC03
91d1: f2 cc f3     jp   p,$F3CC
91d4: cc f0 cc     call z,$CCF0
91d7: f1           pop  af
91d8: cc ee cc     call z,$CCEE
91db: ef           rst  $28
91dc: cc ec cc     call z,$CCEC
91df: ed           db   $ed
91e0: cc 05 09     call z,$0905
91e3: 98           sbc  a,b
91e4: 9c           sbc  a,h
91e5: 0a           ld   a,(bc)
91e6: 9c           sbc  a,h
91e7: 7c           ld   a,h
91e8: cc 92 cc     call z,$CC92
91eb: 91           sub  c
91ec: cc 93 cc     call z,$CC93
91ef: 92           sub  d
91f0: cc 7e cc     call z,$CC7E
91f3: 0b           dec  bc
91f4: 9c           sbc  a,h
91f5: 98           sbc  a,b
91f6: 9c           sbc  a,h
91f7: 0a           ld   a,(bc)
91f8: 9c           sbc  a,h
91f9: 7c           ld   a,h
91fa: cc 93 cc     call z,$CC93
91fd: 93           sub  e
91fe: cc 92 cc     call z,$CC92
9201: 91           sub  c
9202: cc 7e cc     call z,$CC7E
9205: 0b           dec  bc
9206: 9c           sbc  a,h
9207: 98           sbc  a,b
9208: 9c           sbc  a,h
9209: 0a           ld   a,(bc)
920a: 9c           sbc  a,h
920b: 7a           ld   a,d
920c: cc 7b cc     call z,$CC7B
920f: 7b           ld   a,e
9210: cc 7b cc     call z,$CC7B
9213: 7b           ld   a,e
9214: cc 81 cc     call z,$CC81
9217: 94           sub  h
9218: 9c           sbc  a,h
9219: 98           sbc  a,b
921a: 9c           sbc  a,h
921b: 0a           ld   a,(bc)
921c: 9c           sbc  a,h
921d: 0a           ld   a,(bc)
921e: 9c           sbc  a,h
921f: 0a           ld   a,(bc)
9220: 9c           sbc  a,h
9221: 0a           ld   a,(bc)
9222: 9c           sbc  a,h
9223: 0a           ld   a,(bc)
9224: 9c           sbc  a,h
9225: 0a           ld   a,(bc)
9226: 9c           sbc  a,h
9227: 0a           ld   a,(bc)
9228: 9c           sbc  a,h
9229: 0a           ld   a,(bc)
922a: 9c           sbc  a,h
922b: 96           sub  (hl)
922c: 9c           sbc  a,h
922d: 97           sub  a
922e: 9c           sbc  a,h
922f: 97           sub  a
9230: 9c           sbc  a,h
9231: 97           sub  a
9232: 9c           sbc  a,h
9233: 97           sub  a
9234: 9c           sbc  a,h
9235: 97           sub  a
9236: 9c           sbc  a,h
9237: 97           sub  a
9238: 9c           sbc  a,h
9239: 97           sub  a
923a: 9c           sbc  a,h
923b: 97           sub  a
923c: 9c           sbc  a,h
923d: 07           rlca
923e: 09           add  hl,bc
923f: 98           sbc  a,b
9240: 9c           sbc  a,h
9241: 0a           ld   a,(bc)
9242: 9c           sbc  a,h
9243: 7c           ld   a,h
9244: cc 91 cc     call z,$CC91
9247: 93           sub  e
9248: cc 92 cc     call z,$CC92
924b: 93           sub  e
924c: cc 7e cc     call z,$CC7E
924f: 0b           dec  bc
9250: 9c           sbc  a,h
9251: 98           sbc  a,b
9252: 9c           sbc  a,h
9253: 0a           ld   a,(bc)
9254: 9c           sbc  a,h
9255: 7c           ld   a,h
9256: cc 8d cc     call z,$CC8D
9259: 8e           adc  a,(hl)
925a: cc 8f cc     call z,$CC8F
925d: 92           sub  d
925e: cc 7e cc     call z,$CC7E
9261: 0b           dec  bc
9262: 9c           sbc  a,h
9263: 98           sbc  a,b
9264: 9c           sbc  a,h
9265: 0a           ld   a,(bc)
9266: 9c           sbc  a,h
9267: 7c           ld   a,h
9268: cc 92 cc     call z,$CC92
926b: 91           sub  c
926c: cc 90 cc     call z,$CC90
926f: 91           sub  c
9270: cc 7e cc     call z,$CC7E
9273: 0b           dec  bc
9274: 9c           sbc  a,h
9275: 98           sbc  a,b
9276: 9c           sbc  a,h
9277: 0a           ld   a,(bc)
9278: 9c           sbc  a,h
9279: 7c           ld   a,h
927a: cc 93 cc     call z,$CC93
927d: 92           sub  d
927e: cc 90 cc     call z,$CC90
9281: 93           sub  e
9282: cc 7e cc     call z,$CC7E
9285: 0b           dec  bc
9286: 9c           sbc  a,h
9287: 98           sbc  a,b
9288: 9c           sbc  a,h
9289: 0a           ld   a,(bc)
928a: 9c           sbc  a,h
928b: 7c           ld   a,h
928c: cc 92 cc     call z,$CC92
928f: 91           sub  c
9290: cc 90 cc     call z,$CC90
9293: 92           sub  d
9294: cc 7e cc     call z,$CC7E
9297: 0b           dec  bc
9298: 9c           sbc  a,h
9299: 98           sbc  a,b
929a: 9c           sbc  a,h
929b: 0a           ld   a,(bc)
929c: 9c           sbc  a,h
929d: 7c           ld   a,h
929e: cc 91 cc     call z,$CC91
92a1: 93           sub  e
92a2: cc 8c cc     call z,$CC8C
92a5: 92           sub  d
92a6: cc 7e cc     call z,$CC7E
92a9: 0b           dec  bc
92aa: 9c           sbc  a,h
92ab: 98           sbc  a,b
92ac: 9c           sbc  a,h
92ad: 0a           ld   a,(bc)
92ae: 9c           sbc  a,h
92af: 7c           ld   a,h
92b0: cc 93 cc     call z,$CC93
92b3: 91           sub  c
92b4: cc 92 cc     call z,$CC92
92b7: 91           sub  c
92b8: cc 7e cc     call z,$CC7E
92bb: 0b           dec  bc
92bc: 9c           sbc  a,h
92bd: 05           dec  b
92be: 0a           ld   a,(bc)
92bf: 0e cc        ld   c,$CC
92c1: 0e cc        ld   c,$CC
92c3: 0c           inc  c
92c4: cc 0c cc     call z,$CC0C
92c7: 06 cc        ld   b,$CC
92c9: 06 cc        ld   b,$CC
92cb: 06 cc        ld   b,$CC
92cd: 06 cc        ld   b,$CC
92cf: 06 cc        ld   b,$CC
92d1: 06 cc        ld   b,$CC
92d3: 0e cc        ld   c,$CC
92d5: 0e cc        ld   c,$CC
92d7: 0c           inc  c
92d8: cc bf cc     call z,$CCBF
92db: 0f           rrca
92dc: cc c6 cc     call z,$CCC6
92df: c7           rst  $00
92e0: cc 0f cc     call z,$CC0F
92e3: 0f           rrca
92e4: cc 06 cc     call z,$CC06
92e7: 0e cc        ld   c,$CC
92e9: 0e cc        ld   c,$CC
92eb: bf           cp   a
92ec: cc 0f cc     call z,$CC0F
92ef: 0f           rrca
92f0: cc c4 cc     call z,$CCC4
92f3: c5           push bc
92f4: cc 0f cc     call z,$CC0F
92f7: 0f           rrca
92f8: cc 06 cc     call z,$CC06
92fb: 0e cc        ld   c,$CC
92fd: be           cp   (hl)
92fe: cc 0b cc     call z,$CC0B
9301: 0b           dec  bc
9302: cc 0b cc     call z,$CC0B
9305: 0b           dec  bc
9306: cc 0b cc     call z,$CC0B
9309: 0b           dec  bc
930a: cc 0b cc     call z,$CC0B
930d: 06 cc        ld   b,$CC
930f: be           cp   (hl)
9310: cc 0b cc     call z,$CC0B
9313: 0b           dec  bc
9314: cc 0b cc     call z,$CC0B
9317: 0b           dec  bc
9318: cc 0b cc     call z,$CC0B
931b: 0b           dec  bc
931c: cc 0b cc     call z,$CC0B
931f: 0b           dec  bc
9320: cc 00 cc     call z,$CC00
9323: 05           dec  b
9324: 07           rlca
9325: 00           nop
9326: cc 06 cc     call z,$CC06
9329: 06 cc        ld   b,$CC
932b: 06 cc        ld   b,$CC
932d: 06 cc        ld   b,$CC
932f: 06 cc        ld   b,$CC
9331: 00           nop
9332: cc 0e cc     call z,$CC0E
9335: 0e cc        ld   c,$CC
9337: 0c           inc  c
9338: cc 0f cc     call z,$CC0F
933b: 0f           rrca
933c: cc c2 cc     call z,$CCC2
933f: c3 cc 0e     jp   $0ECC
9342: cc 0e cc     call z,$CC0E
9345: 0c           inc  c
9346: cc 0b cc     call z,$CC0B
9349: 0b           dec  bc
934a: cc c0 cc     call z,$CCC0
934d: c1           pop  bc
934e: cc 0e cc     call z,$CC0E
9351: 0e cc        ld   c,$CC
9353: 0c           inc  c
9354: cc 0c cc     call z,$CC0C
9357: 06 cc        ld   b,$CC
9359: 00           nop
935a: cc 00 cc     call z,$CC00
935d: 0e cc        ld   c,$CC
935f: 0e cc        ld   c,$CC
9361: 0c           inc  c
9362: cc 0c cc     call z,$CC0C
9365: 06 cc        ld   b,$CC
9367: 00           nop
9368: cc 00 cc     call z,$CC00
936b: 03           inc  bc
936c: 02           ld   (bc),a
936d: 9e           sbc  a,(hl)
936e: cc 9f cc     call z,$CC9F
9371: 9d           sbc  a,l
9372: 9c           sbc  a,h
9373: 9d           sbc  a,l
9374: 9c           sbc  a,h
9375: 9c           sbc  a,h
9376: 9c           sbc  a,h
9377: 9c           sbc  a,h
9378: 9c           sbc  a,h
9379: 03           inc  bc
937a: 03           inc  bc
937b: ff           rst  $38
937c: b9           cp   c
937d: ff           rst  $38
937e: b9           cp   c
937f: df           rst  $18
9380: b9           cp   c
9381: ff           rst  $38
9382: b9           cp   c
9383: ff           rst  $38
9384: b9           cp   c
9385: d9           exx
9386: b9           cp   c
9387: ff           rst  $38
9388: b9           cp   c
9389: ff           rst  $38
938a: b9           cp   c
938b: d7           rst  $10
938c: b9           cp   c
938d: 05           dec  b
938e: 01 c9 e9     ld   bc,$E9C9
9391: e6 b9        and  $B9
9393: ff           rst  $38
9394: b9           cp   c
9395: ff           rst  $38
9396: b9           cp   c
9397: ff           rst  $38
9398: b9           cp   c
9399: 0b           dec  bc
939a: 03           inc  bc
939b: c9           ret
939c: e9           jp   (hl)
939d: 29           add  hl,hl
939e: e9           jp   (hl)
939f: 2c           inc  l
93a0: e9           jp   (hl)
93a1: 74           ld   (hl),h
93a2: b9           cp   c
93a3: c7           rst  $00
93a4: e9           jp   (hl)
93a5: c8           ret  z
93a6: e9           jp   (hl)
93a7: ff           rst  $38
93a8: b9           cp   c
93a9: ff           rst  $38
93aa: b9           cp   c
93ab: f7           rst  $30
93ac: b9           cp   c
93ad: f2 b9 f5     jp   p,$F5B9
93b0: b9           cp   c
93b1: f6 b9        or   $B9
93b3: ff           rst  $38
93b4: b9           cp   c
93b5: f3           di
93b6: b9           cp   c
93b7: f4 b9 26     call p,$26B9
93ba: b8           cp   b
93bb: 29           add  hl,hl
93bc: b8           cp   b
93bd: 2a b8 0a     ld   hl,($0AB8)
93c0: b8           cp   b
93c1: 0a           ld   a,(bc)
93c2: b8           cp   b
93c3: 0a           ld   a,(bc)
93c4: b8           cp   b
93c5: 0a           ld   a,(bc)
93c6: b8           cp   b
93c7: 0a           ld   a,(bc)
93c8: b8           cp   b
93c9: 0a           ld   a,(bc)
93ca: b8           cp   b
93cb: 24           inc  h
93cc: b8           cp   b
93cd: 27           daa
93ce: b8           cp   b
93cf: 28 b8        jr   z,$9389
93d1: c9           ret
93d2: bd           cp   l
93d3: e5           push hl
93d4: bd           cp   l
93d5: e6 bd        and  $BD
93d7: e3           ex   (sp),hl
93d8: bd           cp   l
93d9: e4 bd c9     call po,$C9BD
93dc: bd           cp   l
93dd: 07           rlca
93de: 09           add  hl,bc
93df: c8           ret  z
93e0: cc 06 cc     call z,$CC06
93e3: 06 cc        ld   b,$CC
93e5: 06 cc        ld   b,$CC
93e7: 06 cc        ld   b,$CC
93e9: c9           ret
93ea: cc 0d cc     call z,$CC0D
93ed: 0d           dec  c
93ee: cc 0d cc     call z,$CC0D
93f1: 9a           sbc  a,d
93f2: 9c           sbc  a,h
93f3: 9b           sbc  a,e
93f4: 9c           sbc  a,h
93f5: 9b           sbc  a,e
93f6: 9c           sbc  a,h
93f7: 99           sbc  a,c
93f8: 9c           sbc  a,h
93f9: 0b           dec  bc
93fa: 9c           sbc  a,h
93fb: 0b           dec  bc
93fc: 9c           sbc  a,h
93fd: 0b           dec  bc
93fe: 9c           sbc  a,h
93ff: 0b           dec  bc
9400: 9c           sbc  a,h
9401: 0b           dec  bc
9402: 9c           sbc  a,h
9403: 98           sbc  a,b
9404: 9c           sbc  a,h
9405: 0a           ld   a,(bc)
9406: 9c           sbc  a,h
9407: 95           sub  l
9408: 9c           sbc  a,h
9409: 0b           dec  bc
940a: 9c           sbc  a,h
940b: 0b           dec  bc
940c: 9c           sbc  a,h
940d: 0b           dec  bc
940e: 9c           sbc  a,h
940f: 0b           dec  bc
9410: 9c           sbc  a,h
9411: 0b           dec  bc
9412: 9c           sbc  a,h
9413: 0b           dec  bc
9414: 9c           sbc  a,h
9415: 98           sbc  a,b
9416: 9c           sbc  a,h
9417: 0a           ld   a,(bc)
9418: 9c           sbc  a,h
9419: 80           add  a,b
941a: cc 7f cc     call z,$CC7F
941d: 7f           ld   a,a
941e: cc 7f cc     call z,$CC7F
9421: 7f           ld   a,a
9422: cc 7d cc     call z,$CC7D
9425: 0b           dec  bc
9426: 9c           sbc  a,h
9427: 98           sbc  a,b
9428: 9c           sbc  a,h
9429: 0a           ld   a,(bc)
942a: 9c           sbc  a,h
942b: 7c           ld   a,h
942c: cc 92 cc     call z,$CC92
942f: 93           sub  e
9430: cc 92 cc     call z,$CC92
9433: 91           sub  c
9434: cc 7e cc     call z,$CC7E
9437: 0b           dec  bc
9438: 9c           sbc  a,h
9439: 98           sbc  a,b
943a: 9c           sbc  a,h
943b: 0a           ld   a,(bc)
943c: 9c           sbc  a,h
943d: 7c           ld   a,h
943e: cc 91 cc     call z,$CC91
9441: 92           sub  d
9442: cc 93 cc     call z,$CC93
9445: 92           sub  d
9446: cc 7e cc     call z,$CC7E
9449: 0b           dec  bc
944a: 9c           sbc  a,h
944b: 98           sbc  a,b
944c: 9c           sbc  a,h
944d: 0a           ld   a,(bc)
944e: 9c           sbc  a,h
944f: 7c           ld   a,h
9450: cc 93 cc     call z,$CC93
9453: 92           sub  d
9454: cc 91 cc     call z,$CC91
9457: 91           sub  c
9458: cc 7e cc     call z,$CC7E
945b: 0b           dec  bc
945c: 9c           sbc  a,h
945d: 06 02        ld   b,$02
945f: 9e           sbc  a,(hl)
9460: cc 9f cc     call z,$CC9F
9463: 9d           sbc  a,l
9464: 9c           sbc  a,h
9465: 9d           sbc  a,l
9466: 9c           sbc  a,h
9467: 9d           sbc  a,l
9468: 9c           sbc  a,h
9469: 9d           sbc  a,l
946a: 9c           sbc  a,h
946b: 9d           sbc  a,l
946c: 9c           sbc  a,h
946d: 9d           sbc  a,l
946e: 9c           sbc  a,h
946f: 9d           sbc  a,l
9470: 9c           sbc  a,h
9471: 9d           sbc  a,l
9472: 9c           sbc  a,h
9473: 9c           sbc  a,h
9474: 9c           sbc  a,h
9475: 9c           sbc  a,h
9476: 9c           sbc  a,h
9477: 06 06        ld   b,$06
9479: 00           nop
947a: cc 06 cc     call z,$CC06
947d: 06 cc        ld   b,$CC
947f: 06 cc        ld   b,$CC
9481: 06 cc        ld   b,$CC
9483: 06 cc        ld   b,$CC
9485: ab           xor  e
9486: 9c           sbc  a,h
9487: ac           xor  h
9488: 9c           sbc  a,h
9489: 0f           rrca
948a: 9c           sbc  a,h
948b: b4           or   h
948c: 9c           sbc  a,h
948d: b5           or   l
948e: 9c           sbc  a,h
948f: 06 cc        ld   b,$CC
9491: 0d           dec  c
9492: 9c           sbc  a,h
9493: aa           xor  d
9494: 9c           sbc  a,h
9495: b2           or   d
9496: 9c           sbc  a,h
9497: b3           or   e
9498: 9c           sbc  a,h
9499: 0e 9c        ld   c,$9C
949b: 0f           rrca
949c: 9c           sbc  a,h
949d: a8           xor  b
949e: 9c           sbc  a,h
949f: a9           xor  c
94a0: 9c           sbc  a,h
94a1: b1           or   c
94a2: 9c           sbc  a,h
94a3: 0e 9c        ld   c,$9C
94a5: 0e 9c        ld   c,$9C
94a7: 0d           dec  c
94a8: 9c           sbc  a,h
94a9: a6           and  (hl)
94aa: 9c           sbc  a,h
94ab: a7           and  a
94ac: 9c           sbc  a,h
94ad: ae           xor  (hl)
94ae: 9c           sbc  a,h
94af: af           xor  a
94b0: 9c           sbc  a,h
94b1: 0e 9c        ld   c,$9C
94b3: 06 cc        ld   b,$CC
94b5: a4           and  h
94b6: 9c           sbc  a,h
94b7: a5           and  l
94b8: 9c           sbc  a,h
94b9: 0c           inc  c
94ba: 9c           sbc  a,h
94bb: ad           xor  l
94bc: 9c           sbc  a,h
94bd: b0           or   b
94be: 9c           sbc  a,h
94bf: 00           nop
94c0: cc 03 06     call z,$0603
94c3: b8           cp   b
94c4: cc 00 cc     call z,$CC00
94c7: 00           nop
94c8: cc 00 cc     call z,$CC00
94cb: 00           nop
94cc: cc 54 cc     call z,$CC54
94cf: 04           inc  b
94d0: cc b9 cc     call z,$CCB9
94d3: b9           cp   c
94d4: cc b9 cc     call z,$CCB9
94d7: b9           cp   c
94d8: cc 03 cc     call z,$CC03
94db: b6           or   (hl)
94dc: cc b7 cc     call z,$CCB7
94df: b7           or   a
94e0: cc b7 cc     call z,$CCB7
94e3: b7           or   a
94e4: cc 03 cc     call z,$CC03
94e7: 0a           ld   a,(bc)
94e8: 06 51        ld   b,$51
94ea: cc 51 cc     call z,$CC51
94ed: ce cc        adc  a,$CC
94ef: 51           ld   d,c
94f0: cc 51 cc     call z,$CC51
94f3: 51           ld   d,c
94f4: cc 02 ef     call z,$EF02
94f7: 03           inc  bc
94f8: ef           rst  $28
94f9: 09           add  hl,bc
94fa: cc 02 ef     call z,$EF02
94fd: 03           inc  bc
94fe: ef           rst  $28
94ff: 00           nop
9500: cc 00 ef     call z,$EF00
9503: 01 ef 09     ld   bc,$09EF
9506: cc 00 ef     call z,$EF00
9509: 01 ef 00     ld   bc,$00EF
950c: cc 00 cc     call z,$CC00
950f: 06 cc        ld   b,$CC
9511: 04           inc  b
9512: cc 06 cc     call z,$CC06
9515: 06 cc        ld   b,$CC
9517: 06 cc        ld   b,$CC
9519: 0b           dec  bc
951a: cc 0b cc     call z,$CC0B
951d: 0c           inc  c
951e: cc 0c cc     call z,$CC0C
9521: 0c           inc  c
9522: cc 06 cc     call z,$CC06
9525: 0b           dec  bc
9526: cc 0b cc     call z,$CC0B
9529: 0c           inc  c
952a: cc 0c cc     call z,$CC0C
952d: 0c           inc  c
952e: cc 06 cc     call z,$CC06
9531: 0b           dec  bc
9532: cc 0b cc     call z,$CC0B
9535: 0c           inc  c
9536: cc cc cc     call z,$CCCC
9539: cd cc 06     call $06CC
953c: cc 0b cc     call z,$CC0B
953f: 0b           dec  bc
9540: cc 0c cc     call z,$CC0C
9543: ca cc cb     jp   z,$CBCC
9546: cc 06 cc     call z,$CC06
9549: 0b           dec  bc
954a: cc 0b cc     call z,$CC0B
954d: 0c           inc  c
954e: cc 0c cc     call z,$CC0C
9551: 0c           inc  c
9552: cc 06 cc     call z,$CC06
9555: 0b           dec  bc
9556: cc 0b cc     call z,$CC0B
9559: 0c           inc  c
955a: cc 0c cc     call z,$CC0C
955d: 0c           inc  c
955e: cc 00 cc     call z,$CC00
9561: 02           ld   (bc),a
9562: 02           ld   (bc),a
9563: 02           ld   (bc),a
9564: ef           rst  $28
9565: 03           inc  bc
9566: ef           rst  $28
9567: 00           nop
9568: ef           rst  $28
9569: 01 ef 06     ld   bc,$06EF
956c: 06 00        ld   b,$00
956e: cc 06 cc     call z,$CC06
9571: 06 cc        ld   b,$CC
9573: 06 cc        ld   b,$CC
9575: 06 cc        ld   b,$CC
9577: 06 cc        ld   b,$CC
9579: 02           ld   (bc),a
957a: ec 02 ec     call pe,$EC02
957d: 02           ld   (bc),a
957e: ec 02 ec     call pe,$EC02
9581: 02           ld   (bc),a
9582: ec 06 cc     call pe,$CC06
9585: 02           ld   (bc),a
9586: ec 02 ec     call pe,$EC02
9589: 02           ld   (bc),a
958a: ec 02 ec     call pe,$EC02
958d: 02           ld   (bc),a
958e: ec 06 cc     call pe,$CC06
9591: cf           rst  $08
9592: ec cf ec     call pe,$ECCF
9595: cf           rst  $08
9596: ec cf ec     call pe,$ECCF
9599: cf           rst  $08
959a: ec 06 cc     call pe,$CC06
959d: 09           add  hl,bc
959e: ec 09 ec     call pe,$EC09
95a1: 09           add  hl,bc
95a2: ec 09 ec     call pe,$EC09
95a5: 09           add  hl,bc
95a6: ec 06 cc     call pe,$CC06
95a9: 09           add  hl,bc
95aa: ec 09 ec     call pe,$EC09
95ad: 09           add  hl,bc
95ae: ec 09 ec     call pe,$EC09
95b1: 09           add  hl,bc
95b2: ec 00 cc     call pe,$CC00
95b5: 01 05 f4     ld   bc,$F405
95b8: cc 09 cc     call z,$CC09
95bb: 09           add  hl,bc
95bc: cc 09 cc     call z,$CC09
95bf: 09           add  hl,bc
95c0: cc 03 02     call z,$0203
95c3: b8           cp   b
95c4: cc 03 cc     call z,$CC03
95c7: 05           dec  b
95c8: cc 03 cc     call z,$CC03
95cb: b6           or   (hl)
95cc: cc 03 cc     call z,$CC03
95cf: 08           ex   af,af'
95d0: 08           ex   af,af'
95d1: 03           inc  bc
95d2: f8           ret  m
95d3: 03           inc  bc
95d4: f8           ret  m
95d5: 03           inc  bc
95d6: f8           ret  m
95d7: 43           ld   b,e
95d8: fa 42 fa     jp   m,$FA42
95db: 42           ld   b,d
95dc: fa 42 fa     jp   m,$FA42
95df: 41           ld   b,c
95e0: fa 63 fa     jp   m,$FA63
95e3: 64           ld   h,h
95e4: fa 65 fa     jp   m,$FA65
95e7: 07           rlca
95e8: f8           ret  m
95e9: 07           rlca
95ea: f8           ret  m
95eb: 07           rlca
95ec: f8           ret  m
95ed: 07           rlca
95ee: f8           ret  m
95ef: 67           ld   h,a
95f0: fa 56 fa     jp   m,$FA56
95f3: 57           ld   d,a
95f4: fa 5a fa     jp   m,$FA5A
95f7: 5b           ld   e,e
95f8: fa 5e fa     jp   m,$FA5E
95fb: 5f           ld   e,a
95fc: fa 07 f8     jp   m,$F807
95ff: 67           ld   h,a
9600: fa 54 fa     jp   m,$FA54
9603: 55           ld   d,l
9604: fa 58 fa     jp   m,$FA58
9607: 59           ld   e,c
9608: fa 5c fa     jp   m,$FA5C
960b: 5d           ld   e,l
960c: fa 07 f8     jp   m,$F807
960f: 67           ld   h,a
9610: fa 4e fa     jp   m,$FA4E
9613: 4f           ld   c,a
9614: fa 08 f8     jp   m,$F808
9617: 08           ex   af,af'
9618: f8           ret  m
9619: 52           ld   d,d
961a: fa 53 fa     jp   m,$FA53
961d: 07           rlca
961e: f8           ret  m
961f: 66           ld   h,(hl)
9620: fa 4e fa     jp   m,$FA4E
9623: 4f           ld   c,a
9624: fa 08 f8     jp   m,$F808
9627: 08           ex   af,af'
9628: f8           ret  m
9629: 50           ld   d,b
962a: fa 51 fa     jp   m,$FA51
962d: 62           ld   h,d
962e: fa 03 f8     jp   m,$F803
9631: 46           ld   b,(hl)
9632: fa 47 fa     jp   m,$FA47
9635: 49           ld   c,c
9636: fa 49 fa     jp   m,$FA49
9639: 4c           ld   c,h
963a: fa 4d fa     jp   m,$FA4D
963d: 61           ld   h,c
963e: fa 03 f8     jp   m,$F803
9641: 44           ld   b,h
9642: fa 45 fa     jp   m,$FA45
9645: 48           ld   c,b
9646: fa 48 fa     jp   m,$FA48
9649: 4a           ld   c,d
964a: fa 4b fa     jp   m,$FA4B
964d: 60           ld   h,b
964e: fa 03 f8     jp   m,$F803
9651: 06 0a        ld   b,$0A
9653: fb           ei
9654: cc fa cc     call z,$CCFA
9657: fa cc fa     jp   m,$FACC
965a: cc fa cc     call z,$CCFA
965d: f8           ret  m
965e: cc 06 cc     call z,$CC06
9661: 06 cc        ld   b,$CC
9663: 06 cc        ld   b,$CC
9665: 06 cc        ld   b,$CC
9667: f7           rst  $30
9668: cc 09 cc     call z,$CC09
966b: 09           add  hl,bc
966c: cc 07 cf     call z,$CF07
966f: 08           ex   af,af'
9670: cf           rst  $08
9671: 04           inc  b
9672: cf           rst  $08
9673: 06 cc        ld   b,$CC
9675: 06 cc        ld   b,$CC
9677: 06 cc        ld   b,$CC
9679: 06 cc        ld   b,$CC
967b: f7           rst  $30
967c: cc 09 cc     call z,$CC09
967f: 09           add  hl,bc
9680: cc 05 cf     call z,$CF05
9683: 06 cf        ld   b,$CF
9685: 04           inc  b
9686: cf           rst  $08
9687: 06 cc        ld   b,$CC
9689: 06 cc        ld   b,$CC
968b: 06 cc        ld   b,$CC
968d: 09           add  hl,bc
968e: cf           rst  $08
968f: f7           rst  $30
9690: cc 09 cc     call z,$CC09
9693: 09           add  hl,bc
9694: cc 09 cc     call z,$CC09
9697: 09           add  hl,bc
9698: cc 04 cf     call z,$CF04
969b: 06 cc        ld   b,$CC
969d: 06 cc        ld   b,$CC
969f: 09           add  hl,bc
96a0: cf           rst  $08
96a1: 00           nop
96a2: cc f7 cc     call z,$CCF7
96a5: 09           add  hl,bc
96a6: cc 09 cc     call z,$CC09
96a9: 09           add  hl,bc
96aa: cc 09 cc     call z,$CC09
96ad: 04           inc  b
96ae: cf           rst  $08
96af: 06 cc        ld   b,$CC
96b1: 09           add  hl,bc
96b2: cf           rst  $08
96b3: 00           nop
96b4: cc 00 cc     call z,$CC00
96b7: f5           push af
96b8: cc f6 cc     call z,$CCF6
96bb: f6 cc        or   $CC
96bd: 0b           dec  bc
96be: cf           rst  $08
96bf: f6 cc        or   $CC
96c1: f9           ld   sp,hl
96c2: cc 09 cf     call z,$CF09
96c5: 00           nop
96c6: cc 00 cc     call z,$CC00
96c9: 00           nop
96ca: cc 04 0a     call z,$0A04
96cd: 00           nop
96ce: cc 00 cc     call z,$CC00
96d1: 00           nop
96d2: cc 0a cf     call z,$CF0A
96d5: 06 cc        ld   b,$CC
96d7: 06 cc        ld   b,$CC
96d9: 06 cc        ld   b,$CC
96db: 06 cc        ld   b,$CC
96dd: 06 cc        ld   b,$CC
96df: 06 cc        ld   b,$CC
96e1: 00           nop
96e2: cc 00 cc     call z,$CC00
96e5: 0a           ld   a,(bc)
96e6: cf           rst  $08
96e7: 06 cc        ld   b,$CC
96e9: 06 cc        ld   b,$CC
96eb: 06 cc        ld   b,$CC
96ed: 06 cc        ld   b,$CC
96ef: 06 cc        ld   b,$CC
96f1: 06 cc        ld   b,$CC
96f3: 06 cc        ld   b,$CC
96f5: 00           nop
96f6: cc 0a cf     call z,$CF0A
96f9: 06 cc        ld   b,$CC
96fb: 06 cc        ld   b,$CC
96fd: 06 cc        ld   b,$CC
96ff: 06 cc        ld   b,$CC
9701: 06 cc        ld   b,$CC
9703: 06 cc        ld   b,$CC
9705: 06 cc        ld   b,$CC
9707: 06 cc        ld   b,$CC
9709: 0a           ld   a,(bc)
970a: cf           rst  $08
970b: 06 cc        ld   b,$CC
970d: 06 cc        ld   b,$CC
970f: 06 cc        ld   b,$CC
9711: 06 cc        ld   b,$CC
9713: 06 cc        ld   b,$CC
9715: 06 cc        ld   b,$CC
9717: 06 cc        ld   b,$CC
9719: 06 cc        ld   b,$CC
971b: 06 cc        ld   b,$CC
971d: 05           dec  b
971e: 06 92        ld   b,$92
9720: ab           xor  e
9721: 93           sub  e
9722: ab           xor  e
9723: 00           nop
9724: a8           xor  b
9725: 00           nop
9726: a8           xor  b
9727: 00           nop
9728: a8           xor  b
9729: 00           nop
972a: a8           xor  b
972b: a0           and  b
972c: ab           xor  e
972d: a1           and  c
972e: ab           xor  e
972f: a3           and  e
9730: ab           xor  e
9731: 00           nop
9732: a8           xor  b
9733: 00           nop
9734: a8           xor  b
9735: 00           nop
9736: a8           xor  b
9737: 27           daa
9738: ab           xor  e
9739: a2           and  d
973a: ab           xor  e
973b: 9e           sbc  a,(hl)
973c: ab           xor  e
973d: 9f           sbc  a,a
973e: ab           xor  e
973f: 00           nop
9740: a8           xor  b
9741: 00           nop
9742: a8           xor  b
9743: 25           dec  h
9744: ab           xor  e
9745: 28 ab        jr   z,$96F2
9747: 9a           sbc  a,d
9748: ab           xor  e
9749: 9b           sbc  a,e
974a: ab           xor  e
974b: 9c           sbc  a,h
974c: ab           xor  e
974d: 9d           sbc  a,l
974e: ab           xor  e
974f: 2f           cpl
9750: ab           xor  e
9751: 32 ab 33     ld   ($33AB),a
9754: ab           xor  e
9755: 36 ab        ld   (hl),$AB
9757: 94           sub  h
9758: ab           xor  e
9759: 95           sub  l
975a: ab           xor  e
975b: 01 0f ff     ld   bc,$FF0F
975e: e9           jp   (hl)
975f: ff           rst  $38
9760: e9           jp   (hl)
9761: ff           rst  $38
9762: e9           jp   (hl)
9763: ff           rst  $38
9764: e9           jp   (hl)
9765: ff           rst  $38
9766: e9           jp   (hl)
9767: d7           rst  $10
9768: e9           jp   (hl)
9769: d8           ret  c
976a: e9           jp   (hl)
976b: db e9        in   a,($E9)
976d: dc e9 dd     call c,$DDE9
9770: e9           jp   (hl)
9771: de e9        sbc  a,$E9
9773: e0           ret  po
9774: e9           jp   (hl)
9775: ff           rst  $38
9776: e9           jp   (hl)
9777: ff           rst  $38
9778: e9           jp   (hl)
9779: e7           rst  $20
977a: e9           jp   (hl)
977b: 07           rlca
977c: 05           dec  b
977d: 0a           ld   a,(bc)
977e: b8           cp   b
977f: 40           ld   b,b
9780: e8           ret  pe
9781: 0a           ld   a,(bc)
9782: e8           ret  pe
9783: 0a           ld   a,(bc)
9784: e8           ret  pe
9785: 0a           ld   a,(bc)
9786: e8           ret  pe
9787: 0a           ld   a,(bc)
9788: b8           cp   b
9789: 3b           dec  sp
978a: e8           ret  pe
978b: 3c           inc  a
978c: e8           ret  pe
978d: 3e e8        ld   a,$E8
978f: 14           inc  d
9790: e8           ret  pe
9791: 0a           ld   a,(bc)
9792: b8           cp   b
9793: 39           add  hl,sp
9794: e8           ret  pe
9795: 3a e8 3d     ld   a,($3DE8)
9798: e8           ret  pe
9799: 0a           ld   a,(bc)
979a: e8           ret  pe
979b: 0a           ld   a,(bc)
979c: b8           cp   b
979d: 0a           ld   a,(bc)
979e: e8           ret  pe
979f: 0a           ld   a,(bc)
97a0: e8           ret  pe
97a1: 2d           dec  l
97a2: e8           ret  pe
97a3: 24           inc  h
97a4: e8           ret  pe
97a5: 0a           ld   a,(bc)
97a6: b8           cp   b
97a7: 0a           ld   a,(bc)
97a8: e8           ret  pe
97a9: 0a           ld   a,(bc)
97aa: e8           ret  pe
97ab: 0a           ld   a,(bc)
97ac: e8           ret  pe
97ad: 2c           inc  l
97ae: e8           ret  pe
97af: 0a           ld   a,(bc)
97b0: b8           cp   b
97b1: 0a           ld   a,(bc)
97b2: e8           ret  pe
97b3: 0a           ld   a,(bc)
97b4: e8           ret  pe
97b5: 0a           ld   a,(bc)
97b6: e8           ret  pe
97b7: 2b           dec  hl
97b8: e8           ret  pe
97b9: ff           rst  $38
97ba: b9           cp   c
97bb: ff           rst  $38
97bc: e9           jp   (hl)
97bd: ff           rst  $38
97be: e9           jp   (hl)
97bf: ff           rst  $38
97c0: e9           jp   (hl)
97c1: ff           rst  $38
97c2: e9           jp   (hl)
97c3: 02           ld   (bc),a
97c4: 0c           inc  c
97c5: dd e9        jp   (ix)
97c7: de e9        sbc  a,$E9
97c9: e0           ret  po
97ca: e9           jp   (hl)
97cb: ff           rst  $38
97cc: e9           jp   (hl)
97cd: ff           rst  $38
97ce: e9           jp   (hl)
97cf: e7           rst  $20
97d0: e9           jp   (hl)
97d1: e8           ret  pe
97d2: e9           jp   (hl)
97d3: eb           ex   de,hl
97d4: e9           jp   (hl)
97d5: ec e9 ff     call pe,$FFE9
97d8: b9           cp   c
97d9: f0           ret  p
97da: b9           cp   c
97db: f1           pop  af
97dc: b9           cp   c
97dd: ff           rst  $38
97de: b9           cp   c
97df: ff           rst  $38
97e0: b9           cp   c
97e1: df           rst  $18
97e2: b9           cp   c
97e3: ff           rst  $38
97e4: b9           cp   c
97e5: ff           rst  $38
97e6: e9           jp   (hl)
97e7: e5           push hl
97e8: e9           jp   (hl)
97e9: e6 e9        and  $E9
97eb: e9           jp   (hl)
97ec: e9           jp   (hl)
97ed: 98           sbc  a,b
97ee: 1f           rra
97ef: 98           sbc  a,b
97f0: 1f           rra
97f1: 98           sbc  a,b
97f2: 1f           rra
97f3: 98           sbc  a,b
97f4: 1f           rra
97f5: 01 0c ff     ld   bc,$FF0C
97f8: b9           cp   c
97f9: ff           rst  $38
97fa: b9           cp   c
97fb: d4 b9 ff     call nc,$FFB9
97fe: b9           cp   c
97ff: ff           rst  $38
9800: b9           cp   c
9801: ff           rst  $38
9802: b9           cp   c
9803: ff           rst  $38
9804: b9           cp   c
9805: ff           rst  $38
9806: b9           cp   c
9807: d9           exx
9808: b9           cp   c
9809: da b9 ff     jp   c,$FFB9
980c: b9           cp   c
980d: ff           rst  $38
980e: b9           cp   c
980f: 01 12 c9     ld   bc,$C912
9812: bd           cp   l
9813: e1           pop  hl
9814: bd           cp   l
9815: e2 bd e7     jp   po,$E7BD
9818: bd           cp   l
9819: c9           ret
981a: bd           cp   l
981b: c9           ret
981c: bd           cp   l
981d: c9           ret
981e: bd           cp   l
981f: ed           db   $ed
9820: bd           cp   l
9821: ee bd        xor  $BD
9823: c9           ret
9824: bd           cp   l
9825: c9           ret
9826: bd           cp   l
9827: f8           ret  m
9828: bd           cp   l
9829: f9           ld   sp,hl
982a: bd           cp   l
982b: fa bd cb     jp   m,$CBBD
982e: bd           cp   l
982f: c9           ret
9830: bd           cp   l
9831: c9           ret
9832: bd           cp   l
9833: c9           ret
9834: bd           cp   l
9835: 03           inc  bc
9836: 03           inc  bc
9837: 24           inc  h
9838: b8           cp   b
9839: 27           daa
983a: b8           cp   b
983b: 28 b8        jr   z,$97F5
983d: c9           ret
983e: bd           cp   l
983f: e5           push hl
9840: bd           cp   l
9841: e6 bd        and  $BD
9843: e3           ex   (sp),hl
9844: bd           cp   l
9845: e4 bd c9     call po,$C9BD
9848: bd           cp   l
9849: 05           dec  b
984a: 0a           ld   a,(bc)
984b: aa           xor  d
984c: 9f           sbc  a,a
984d: 02           ld   (bc),a
984e: 98           sbc  a,b
984f: 02           ld   (bc),a
9850: 98           sbc  a,b
9851: ac           xor  h
9852: 9f           sbc  a,a
9853: b0           or   b
9854: 9f           sbc  a,a
9855: 02           ld   (bc),a
9856: 98           sbc  a,b
9857: aa           xor  d
9858: 9f           sbc  a,a
9859: 02           ld   (bc),a
985a: 98           sbc  a,b
985b: 02           ld   (bc),a
985c: 98           sbc  a,b
985d: ac           xor  h
985e: 9f           sbc  a,a
985f: aa           xor  d
9860: 9f           sbc  a,a
9861: 02           ld   (bc),a
9862: 98           sbc  a,b
9863: 02           ld   (bc),a
9864: 98           sbc  a,b
9865: ac           xor  h
9866: 9f           sbc  a,a
9867: b0           or   b
9868: 9f           sbc  a,a
9869: 02           ld   (bc),a
986a: 98           sbc  a,b
986b: aa           xor  d
986c: 9f           sbc  a,a
986d: 02           ld   (bc),a
986e: 98           sbc  a,b
986f: 02           ld   (bc),a
9870: 98           sbc  a,b
9871: ac           xor  h
9872: 9f           sbc  a,a
9873: a8           xor  b
9874: 9f           sbc  a,a
9875: a9           xor  c
9876: 9f           sbc  a,a
9877: a9           xor  c
9878: 9f           sbc  a,a
9879: ad           xor  l
987a: 9f           sbc  a,a
987b: b0           or   b
987c: 9f           sbc  a,a
987d: 02           ld   (bc),a
987e: 98           sbc  a,b
987f: a8           xor  b
9880: 9f           sbc  a,a
9881: a9           xor  c
9882: 9f           sbc  a,a
9883: a9           xor  c
9884: 9f           sbc  a,a
9885: ad           xor  l
9886: 9f           sbc  a,a
9887: aa           xor  d
9888: 9f           sbc  a,a
9889: 02           ld   (bc),a
988a: 98           sbc  a,b
988b: 02           ld   (bc),a
988c: 98           sbc  a,b
988d: ac           xor  h
988e: 9f           sbc  a,a
988f: b0           or   b
9890: 9f           sbc  a,a
9891: 02           ld   (bc),a
9892: 98           sbc  a,b
9893: aa           xor  d
9894: 9f           sbc  a,a
9895: 02           ld   (bc),a
9896: 98           sbc  a,b
9897: 02           ld   (bc),a
9898: 98           sbc  a,b
9899: ac           xor  h
989a: 9f           sbc  a,a
989b: a6           and  (hl)
989c: 9f           sbc  a,a
989d: a7           and  a
989e: 9f           sbc  a,a
989f: a7           and  a
98a0: 9f           sbc  a,a
98a1: ab           xor  e
98a2: 9f           sbc  a,a
98a3: b0           or   b
98a4: 9f           sbc  a,a
98a5: 02           ld   (bc),a
98a6: 98           sbc  a,b
98a7: a6           and  (hl)
98a8: 9f           sbc  a,a
98a9: a7           and  a
98aa: 9f           sbc  a,a
98ab: a7           and  a
98ac: 9f           sbc  a,a
98ad: ab           xor  e
98ae: 9f           sbc  a,a
98af: 02           ld   (bc),a
98b0: 0d           dec  c
98b1: 02           ld   (bc),a
98b2: 98           sbc  a,b
98b3: 02           ld   (bc),a
98b4: 98           sbc  a,b
98b5: 02           ld   (bc),a
98b6: 98           sbc  a,b
98b7: 02           ld   (bc),a
98b8: 98           sbc  a,b
98b9: 02           ld   (bc),a
98ba: 98           sbc  a,b
98bb: 02           ld   (bc),a
98bc: 98           sbc  a,b
98bd: 02           ld   (bc),a
98be: 98           sbc  a,b
98bf: 02           ld   (bc),a
98c0: 98           sbc  a,b
98c1: 02           ld   (bc),a
98c2: 98           sbc  a,b
98c3: 02           ld   (bc),a
98c4: 98           sbc  a,b
98c5: 02           ld   (bc),a
98c6: 98           sbc  a,b
98c7: 02           ld   (bc),a
98c8: 98           sbc  a,b
98c9: 03           inc  bc
98ca: f8           ret  m
98cb: ae           xor  (hl)
98cc: 9f           sbc  a,a
98cd: ae           xor  (hl)
98ce: 9f           sbc  a,a
98cf: ae           xor  (hl)
98d0: 9f           sbc  a,a
98d1: ae           xor  (hl)
98d2: 9f           sbc  a,a
98d3: b0           or   b
98d4: 9f           sbc  a,a
98d5: b1           or   c
98d6: 9f           sbc  a,a
98d7: b2           or   d
98d8: 9f           sbc  a,a
98d9: b2           or   d
98da: 9f           sbc  a,a
98db: b2           or   d
98dc: 9f           sbc  a,a
98dd: b2           or   d
98de: 9f           sbc  a,a
98df: b1           or   c
98e0: 9f           sbc  a,a
98e1: b1           or   c
98e2: 9f           sbc  a,a
98e3: 03           inc  bc
98e4: f8           ret  m
98e5: 08           ex   af,af'
98e6: 03           inc  bc
98e7: c2 2f c3     jp   nz,$C32F
98ea: 2f           cpl
98eb: c3 2f c0     jp   $C02F
98ee: 2f           cpl
98ef: c1           pop  bc
98f0: 2f           cpl
98f1: c1           pop  bc
98f2: 2f           cpl
98f3: be           cp   (hl)
98f4: 2f           cpl
98f5: bf           cp   a
98f6: 2f           cpl
98f7: bf           cp   a
98f8: 2f           cpl
98f9: bc           cp   h
98fa: 2f           cpl
98fb: bd           cp   l
98fc: 2f           cpl
98fd: bd           cp   l
98fe: 2f           cpl
98ff: ba           cp   d
9900: 2f           cpl
9901: bb           cp   e
9902: 2f           cpl
9903: bb           cp   e
9904: 2f           cpl
9905: b8           cp   b
9906: 2f           cpl
9907: b9           cp   c
9908: 2f           cpl
9909: b9           cp   c
990a: 2f           cpl
990b: b6           or   (hl)
990c: 2f           cpl
990d: b7           or   a
990e: 2f           cpl
990f: b7           or   a
9910: 2f           cpl
9911: b4           or   h
9912: 2f           cpl
9913: b5           or   l
9914: 2f           cpl
9915: b5           or   l
9916: 2f           cpl
9917: 06 04        ld   b,$04
9919: 00           nop
991a: a8           xor  b
991b: 00           nop
991c: a8           xor  b
991d: e6 ac        and  $AC
991f: e7           rst  $20
9920: ac           xor  h
9921: 00           nop
9922: a8           xor  b
9923: 00           nop
9924: a8           xor  b
9925: e4 ac e5     call po,$E5AC
9928: ac           xor  h
9929: da ac db     jp   c,$DBAC
992c: ac           xor  h
992d: de ac        sbc  a,$AC
992f: df           rst  $18
9930: ac           xor  h
9931: d8           ret  c
9932: ac           xor  h
9933: d9           exx
9934: ac           xor  h
9935: dc ac dd     call c,$DDAC
9938: ac           xor  h
9939: d2 ac d3     jp   nc,$D3AC
993c: ac           xor  h
993d: d6 ac        sub  $AC
993f: d7           rst  $10
9940: ac           xor  h
9941: d0           ret  nc
9942: ac           xor  h
9943: d1           pop  de
9944: ac           xor  h
9945: d4 ac d5     call nc,$D5AC
9948: ac           xor  h
9949: 05           dec  b
994a: 02           ld   (bc),a
994b: 00           nop
994c: a8           xor  b
994d: 00           nop
994e: a8           xor  b
994f: ea ac eb     jp   pe,$EBAC
9952: ac           xor  h
9953: e8           ret  pe
9954: ac           xor  h
9955: e9           jp   (hl)
9956: ac           xor  h
9957: e2 ac e3     jp   po,$E3AC
995a: ac           xor  h
995b: e0           ret  po
995c: ac           xor  h
995d: e1           pop  hl
995e: ac           xor  h
995f: 01 03 96     ld   bc,$9603
9962: ab           xor  e
9963: 97           sub  a
9964: ab           xor  e
9965: 98           sbc  a,b
9966: ab           xor  e
9967: 06 08        ld   b,$08
9969: ee ef        xor  $EF
996b: d4 ef d0     call nc,$D0EF
996e: ef           rst  $28
996f: d0           ret  nc
9970: ef           rst  $28
9971: d0           ret  nc
9972: ef           rst  $28
9973: d0           ret  nc
9974: ef           rst  $28
9975: d0           ret  nc
9976: ef           rst  $28
9977: cf           rst  $08
9978: ef           rst  $28
9979: d2 ef d3     jp   nc,$D3EF
997c: ef           rst  $28
997d: d1           pop  de
997e: ef           rst  $28
997f: d1           pop  de
9980: ef           rst  $28
9981: d1           pop  de
9982: ef           rst  $28
9983: d1           pop  de
9984: ef           rst  $28
9985: d8           ret  c
9986: ef           rst  $28
9987: ce ef        adc  a,$EF
9989: c9           ret
998a: ef           rst  $28
998b: ca ef ca     jp   z,$CAEF
998e: ef           rst  $28
998f: ca ef ca     jp   z,$CAEF
9992: ef           rst  $28
9993: cb ef        set  5,a
9995: d8           ret  c
9996: ef           rst  $28
9997: ce ef        adc  a,$EF
9999: c4 ef c8     call nz,$C8EF
999c: ef           rst  $28
999d: da ef da     jp   c,$DAEF
99a0: ef           rst  $28
99a1: da ef c7     jp   c,$C7EF
99a4: ef           rst  $28
99a5: d8           ret  c
99a6: ef           rst  $28
99a7: ce ef        adc  a,$EF
99a9: ee ef        xor  $EF
99ab: c4 ef c8     call nz,$C8EF
99ae: ef           rst  $28
99af: da ef da     jp   c,$DAEF
99b2: ef           rst  $28
99b3: c7           rst  $00
99b4: ef           rst  $28
99b5: cd ef cc     call $CCEF
99b8: ef           rst  $28
99b9: ee ef        xor  $EF
99bb: ee ef        xor  $EF
99bd: c4 ef c5     call nz,$C5EF
99c0: ef           rst  $28
99c1: c5           push bc
99c2: ef           rst  $28
99c3: c6 ef        add  a,$EF
99c5: cc ef ee     call z,$EEEF
99c8: ef           rst  $28
99c9: 05           dec  b
99ca: 07           rlca
99cb: d2 ef d0     jp   nc,$D0EF
99ce: ef           rst  $28
99cf: d0           ret  nc
99d0: ef           rst  $28
99d1: d0           ret  nc
99d2: ef           rst  $28
99d3: d0           ret  nc
99d4: ef           rst  $28
99d5: d0           ret  nc
99d6: ef           rst  $28
99d7: d9           exx
99d8: ef           rst  $28
99d9: d8           ret  c
99da: ef           rst  $28
99db: db ef        in   a,($EF)
99dd: db ef        in   a,($EF)
99df: db ef        in   a,($EF)
99e1: db ef        in   a,($EF)
99e3: d7           rst  $10
99e4: ef           rst  $28
99e5: cc ef d8     call z,$D8EF
99e8: ef           rst  $28
99e9: db ef        in   a,($EF)
99eb: db ef        in   a,($EF)
99ed: db ef        in   a,($EF)
99ef: d7           rst  $10
99f0: ef           rst  $28
99f1: cc ef ee     call z,$EEEF
99f4: ef           rst  $28
99f5: d8           ret  c
99f6: ef           rst  $28
99f7: db ef        in   a,($EF)
99f9: db ef        in   a,($EF)
99fb: d7           rst  $10
99fc: ef           rst  $28
99fd: cc ef ee     call z,$EEEF
9a00: ef           rst  $28
9a01: ee ef        xor  $EF
9a03: d5           push de
9a04: ef           rst  $28
9a05: d6 ef        sub  $EF
9a07: d6 ef        sub  $EF
9a09: cc ef ee     call z,$EEEF
9a0c: ef           rst  $28
9a0d: ee ef        xor  $EF
9a0f: ee ef        xor  $EF
9a11: 06 07        ld   b,$07
9a13: df           rst  $18
9a14: ef           rst  $28
9a15: d0           ret  nc
9a16: ef           rst  $28
9a17: e3           ex   (sp),hl
9a18: ef           rst  $28
9a19: ca ef ca     jp   z,$CAEF
9a1c: ef           rst  $28
9a1d: ca ef cb     jp   z,$CBEF
9a20: ef           rst  $28
9a21: d8           ret  c
9a22: ef           rst  $28
9a23: db ef        in   a,($EF)
9a25: e2 ef da     jp   po,$DAEF
9a28: ef           rst  $28
9a29: da ef da     jp   c,$DAEF
9a2c: ef           rst  $28
9a2d: c7           rst  $00
9a2e: ef           rst  $28
9a2f: d8           ret  c
9a30: ef           rst  $28
9a31: db ef        in   a,($EF)
9a33: e2 ef da     jp   po,$DAEF
9a36: ef           rst  $28
9a37: da ef da     jp   c,$DAEF
9a3a: ef           rst  $28
9a3b: c7           rst  $00
9a3c: ef           rst  $28
9a3d: d8           ret  c
9a3e: ef           rst  $28
9a3f: db ef        in   a,($EF)
9a41: e0           ret  po
9a42: ef           rst  $28
9a43: e1           pop  hl
9a44: ef           rst  $28
9a45: e1           pop  hl
9a46: ef           rst  $28
9a47: e1           pop  hl
9a48: ef           rst  $28
9a49: e5           push hl
9a4a: ef           rst  $28
9a4b: d8           ret  c
9a4c: ef           rst  $28
9a4d: db ef        in   a,($EF)
9a4f: db ef        in   a,($EF)
9a51: db ef        in   a,($EF)
9a53: db ef        in   a,($EF)
9a55: db ef        in   a,($EF)
9a57: ce ef        adc  a,$EF
9a59: de ef        sbc  a,$EF
9a5b: d6 ef        sub  $EF
9a5d: d6 ef        sub  $EF
9a5f: d6 ef        sub  $EF
9a61: d6 ef        sub  $EF
9a63: d6 ef        sub  $EF
9a65: e4 ef 05     call po,$05EF
9a68: 04           inc  b
9a69: df           rst  $18
9a6a: ef           rst  $28
9a6b: d0           ret  nc
9a6c: ef           rst  $28
9a6d: d0           ret  nc
9a6e: ef           rst  $28
9a6f: cf           rst  $08
9a70: ef           rst  $28
9a71: d8           ret  c
9a72: ef           rst  $28
9a73: db ef        in   a,($EF)
9a75: db ef        in   a,($EF)
9a77: ce ef        adc  a,$EF
9a79: d8           ret  c
9a7a: ef           rst  $28
9a7b: db ef        in   a,($EF)
9a7d: db ef        in   a,($EF)
9a7f: ce ef        adc  a,$EF
9a81: d8           ret  c
9a82: ef           rst  $28
9a83: db ef        in   a,($EF)
9a85: db ef        in   a,($EF)
9a87: ce ef        adc  a,$EF
9a89: de ef        sbc  a,$EF
9a8b: d6 ef        sub  $EF
9a8d: d6 ef        sub  $EF
9a8f: e4 ef 03     call po,$03EF
9a92: 0d           dec  c
9a93: 6e           ld   l,(hl)
9a94: 5d           ld   e,l
9a95: 03           inc  bc
9a96: 58           ld   e,b
9a97: 03           inc  bc
9a98: 58           ld   e,b
9a99: 03           inc  bc
9a9a: 58           ld   e,b
9a9b: 03           inc  bc
9a9c: 58           ld   e,b
9a9d: 03           inc  bc
9a9e: 58           ld   e,b
9a9f: 03           inc  bc
9aa0: 58           ld   e,b
9aa1: 03           inc  bc
9aa2: 58           ld   e,b
9aa3: 03           inc  bc
9aa4: 58           ld   e,b
9aa5: 03           inc  bc
9aa6: 58           ld   e,b
9aa7: 03           inc  bc
9aa8: 58           ld   e,b
9aa9: 71           ld   (hl),c
9aaa: 5d           ld   e,l
9aab: 32 b8 6e     ld   ($6EB8),a
9aae: 5d           ld   e,l
9aaf: 03           inc  bc
9ab0: 58           ld   e,b
9ab1: 03           inc  bc
9ab2: 58           ld   e,b
9ab3: 03           inc  bc
9ab4: 58           ld   e,b
9ab5: 03           inc  bc
9ab6: 58           ld   e,b
9ab7: 03           inc  bc
9ab8: 58           ld   e,b
9ab9: 03           inc  bc
9aba: 58           ld   e,b
9abb: 03           inc  bc
9abc: 58           ld   e,b
9abd: 03           inc  bc
9abe: 58           ld   e,b
9abf: 03           inc  bc
9ac0: 58           ld   e,b
9ac1: 03           inc  bc
9ac2: 58           ld   e,b
9ac3: 71           ld   (hl),c
9ac4: 5d           ld   e,l
9ac5: 30 b8        jr   nc,$9A7F
9ac7: 6c           ld   l,h
9ac8: 5d           ld   e,l
9ac9: 6d           ld   l,l
9aca: 5d           ld   e,l
9acb: 6d           ld   l,l
9acc: 5d           ld   e,l
9acd: 6d           ld   l,l
9ace: 5d           ld   e,l
9acf: 6d           ld   l,l
9ad0: 5d           ld   e,l
9ad1: 6d           ld   l,l
9ad2: 5d           ld   e,l
9ad3: 6d           ld   l,l
9ad4: 5d           ld   e,l
9ad5: 6d           ld   l,l
9ad6: 5d           ld   e,l
9ad7: 6d           ld   l,l
9ad8: 5d           ld   e,l
9ad9: 6d           ld   l,l
9ada: 5d           ld   e,l
9adb: 6d           ld   l,l
9adc: 5d           ld   e,l
9add: 6f           ld   l,a
9ade: 5d           ld   e,l
9adf: 31 e8 04     ld   sp,$04E8
9ae2: 0d           dec  c
9ae3: 6e           ld   l,(hl)
9ae4: 5d           ld   e,l
9ae5: 03           inc  bc
9ae6: 58           ld   e,b
9ae7: 03           inc  bc
9ae8: 58           ld   e,b
9ae9: 03           inc  bc
9aea: 58           ld   e,b
9aeb: 82           add  a,d
9aec: 5d           ld   e,l
9aed: 83           add  a,e
9aee: 5d           ld   e,l
9aef: 86           add  a,(hl)
9af0: 5d           ld   e,l
9af1: 87           add  a,a
9af2: 5d           ld   e,l
9af3: 03           inc  bc
9af4: 58           ld   e,b
9af5: 03           inc  bc
9af6: 58           ld   e,b
9af7: 03           inc  bc
9af8: 58           ld   e,b
9af9: 75           ld   (hl),l
9afa: 5d           ld   e,l
9afb: 72           ld   (hl),d
9afc: 5d           ld   e,l
9afd: 6e           ld   l,(hl)
9afe: 5d           ld   e,l
9aff: 03           inc  bc
9b00: 58           ld   e,b
9b01: 03           inc  bc
9b02: 58           ld   e,b
9b03: 03           inc  bc
9b04: 58           ld   e,b
9b05: 80           add  a,b
9b06: 5d           ld   e,l
9b07: 81           add  a,c
9b08: 5d           ld   e,l
9b09: 84           add  a,h
9b0a: 5d           ld   e,l
9b0b: 85           add  a,l
9b0c: 5d           ld   e,l
9b0d: 03           inc  bc
9b0e: 58           ld   e,b
9b0f: 03           inc  bc
9b10: 58           ld   e,b
9b11: 03           inc  bc
9b12: 58           ld   e,b
9b13: 03           inc  bc
9b14: 58           ld   e,b
9b15: 0a           ld   a,(bc)
9b16: 58           ld   e,b
9b17: 6e           ld   l,(hl)
9b18: 5d           ld   e,l
9b19: 03           inc  bc
9b1a: 58           ld   e,b
9b1b: 03           inc  bc
9b1c: 58           ld   e,b
9b1d: 03           inc  bc
9b1e: 58           ld   e,b
9b1f: 7a           ld   a,d
9b20: 5d           ld   e,l
9b21: 7b           ld   a,e
9b22: 5d           ld   e,l
9b23: 7e           ld   a,(hl)
9b24: 5d           ld   e,l
9b25: 7f           ld   a,a
9b26: 5d           ld   e,l
9b27: 03           inc  bc
9b28: 58           ld   e,b
9b29: 03           inc  bc
9b2a: 58           ld   e,b
9b2b: 03           inc  bc
9b2c: 58           ld   e,b
9b2d: 77           ld   (hl),a
9b2e: 5d           ld   e,l
9b2f: 6d           ld   l,l
9b30: 5d           ld   e,l
9b31: 6e           ld   l,(hl)
9b32: 5d           ld   e,l
9b33: 03           inc  bc
9b34: 58           ld   e,b
9b35: 03           inc  bc
9b36: 58           ld   e,b
9b37: 03           inc  bc
9b38: 58           ld   e,b
9b39: 78           ld   a,b
9b3a: 5d           ld   e,l
9b3b: 79           ld   a,c
9b3c: 5d           ld   e,l
9b3d: 7c           ld   a,h
9b3e: 5d           ld   e,l
9b3f: 7d           ld   a,l
9b40: 5d           ld   e,l
9b41: 03           inc  bc
9b42: 58           ld   e,b
9b43: 03           inc  bc
9b44: 58           ld   e,b
9b45: 03           inc  bc
9b46: 58           ld   e,b
9b47: 71           ld   (hl),c
9b48: 5d           ld   e,l
9b49: d6 b9        sub  $B9
9b4b: 04           inc  b
9b4c: 0d           dec  c
9b4d: 20 e8        jr   nz,$9B37
9b4f: 1d           dec  e
9b50: b8           cp   b
9b51: 25           dec  h
9b52: b8           cp   b
9b53: 0a           ld   a,(bc)
9b54: b8           cp   b
9b55: 0a           ld   a,(bc)
9b56: b8           cp   b
9b57: 0a           ld   a,(bc)
9b58: b8           cp   b
9b59: 0a           ld   a,(bc)
9b5a: b8           cp   b
9b5b: 0a           ld   a,(bc)
9b5c: b8           cp   b
9b5d: 0a           ld   a,(bc)
9b5e: b8           cp   b
9b5f: 2c           inc  l
9b60: b8           cp   b
9b61: 17           rla
9b62: b8           cp   b
9b63: 0a           ld   a,(bc)
9b64: b8           cp   b
9b65: 30 b8        jr   nc,$9B1F
9b67: 70           ld   (hl),b
9b68: 5d           ld   e,l
9b69: 72           ld   (hl),d
9b6a: 5d           ld   e,l
9b6b: 72           ld   (hl),d
9b6c: 5d           ld   e,l
9b6d: 72           ld   (hl),d
9b6e: 5d           ld   e,l
9b6f: 72           ld   (hl),d
9b70: 5d           ld   e,l
9b71: 72           ld   (hl),d
9b72: 5d           ld   e,l
9b73: 72           ld   (hl),d
9b74: 5d           ld   e,l
9b75: 72           ld   (hl),d
9b76: 5d           ld   e,l
9b77: 72           ld   (hl),d
9b78: 5d           ld   e,l
9b79: 72           ld   (hl),d
9b7a: 5d           ld   e,l
9b7b: 72           ld   (hl),d
9b7c: 5d           ld   e,l
9b7d: 73           ld   (hl),e
9b7e: 5d           ld   e,l
9b7f: 31 b8 6e     ld   sp,$6EB8
9b82: 5d           ld   e,l
9b83: 03           inc  bc
9b84: 58           ld   e,b
9b85: 03           inc  bc
9b86: 58           ld   e,b
9b87: 03           inc  bc
9b88: 58           ld   e,b
9b89: 03           inc  bc
9b8a: 58           ld   e,b
9b8b: 03           inc  bc
9b8c: 58           ld   e,b
9b8d: 03           inc  bc
9b8e: 58           ld   e,b
9b8f: 03           inc  bc
9b90: 58           ld   e,b
9b91: 03           inc  bc
9b92: 58           ld   e,b
9b93: 03           inc  bc
9b94: 58           ld   e,b
9b95: 03           inc  bc
9b96: 58           ld   e,b
9b97: 71           ld   (hl),c
9b98: 5d           ld   e,l
9b99: ff           rst  $38
9b9a: b9           cp   c
9b9b: 6e           ld   l,(hl)
9b9c: 5d           ld   e,l
9b9d: 03           inc  bc
9b9e: 58           ld   e,b
9b9f: 03           inc  bc
9ba0: 58           ld   e,b
9ba1: 03           inc  bc
9ba2: 58           ld   e,b
9ba3: 03           inc  bc
9ba4: 58           ld   e,b
9ba5: 03           inc  bc
9ba6: 58           ld   e,b
9ba7: 03           inc  bc
9ba8: 58           ld   e,b
9ba9: 03           inc  bc
9baa: 58           ld   e,b
9bab: 03           inc  bc
9bac: 58           ld   e,b
9bad: 03           inc  bc
9bae: 58           ld   e,b
9baf: 03           inc  bc
9bb0: 58           ld   e,b
9bb1: 71           ld   (hl),c
9bb2: 5d           ld   e,l
9bb3: e0           ret  po
9bb4: bd           cp   l
9bb5: 04           inc  b
9bb6: 08           ex   af,af'
9bb7: c9           ret
9bb8: bd           cp   l
9bb9: c9           ret
9bba: bd           cp   l
9bbb: e3           ex   (sp),hl
9bbc: bd           cp   l
9bbd: e4 bd c9     call po,$C9BD
9bc0: bd           cp   l
9bc1: e8           ret  pe
9bc2: bd           cp   l
9bc3: e9           jp   (hl)
9bc4: bd           cp   l
9bc5: c9           ret
9bc6: bd           cp   l
9bc7: 72           ld   (hl),d
9bc8: 5d           ld   e,l
9bc9: 72           ld   (hl),d
9bca: 5d           ld   e,l
9bcb: 72           ld   (hl),d
9bcc: 5d           ld   e,l
9bcd: 72           ld   (hl),d
9bce: 5d           ld   e,l
9bcf: 72           ld   (hl),d
9bd0: 5d           ld   e,l
9bd1: 72           ld   (hl),d
9bd2: 5d           ld   e,l
9bd3: 72           ld   (hl),d
9bd4: 5d           ld   e,l
9bd5: 72           ld   (hl),d
9bd6: 5d           ld   e,l
9bd7: 0a           ld   a,(bc)
9bd8: 58           ld   e,b
9bd9: 0a           ld   a,(bc)
9bda: 58           ld   e,b
9bdb: 0a           ld   a,(bc)
9bdc: 58           ld   e,b
9bdd: 0a           ld   a,(bc)
9bde: 58           ld   e,b
9bdf: 0a           ld   a,(bc)
9be0: 58           ld   e,b
9be1: 0a           ld   a,(bc)
9be2: 58           ld   e,b
9be3: 0a           ld   a,(bc)
9be4: 58           ld   e,b
9be5: 0a           ld   a,(bc)
9be6: 58           ld   e,b
9be7: 6d           ld   l,l
9be8: 5d           ld   e,l
9be9: 6d           ld   l,l
9bea: 5d           ld   e,l
9beb: 6d           ld   l,l
9bec: 5d           ld   e,l
9bed: 6d           ld   l,l
9bee: 5d           ld   e,l
9bef: 6d           ld   l,l
9bf0: 5d           ld   e,l
9bf1: 6d           ld   l,l
9bf2: 5d           ld   e,l
9bf3: 6d           ld   l,l
9bf4: 5d           ld   e,l
9bf5: 6d           ld   l,l
9bf6: 5d           ld   e,l
9bf7: 05           dec  b
9bf8: 04           inc  b
9bf9: 00           nop
9bfa: 28 f6        jr   z,$9BF2
9bfc: 2f           cpl
9bfd: f7           rst  $30
9bfe: 2f           cpl
9bff: b3           or   e
9c00: 2f           cpl
9c01: f8           ret  m
9c02: 2f           cpl
9c03: f4 2f f5     call p,$F52F
9c06: 2f           cpl
9c07: f9           ld   sp,hl
9c08: 2f           cpl
9c09: 00           nop
9c0a: 28 f2        jr   z,$9BFE
9c0c: 2f           cpl
9c0d: f3           di
9c0e: 2f           cpl
9c0f: fa 2f 00     jp   m,$002F
9c12: 28 f0        jr   z,$9C04
9c14: 2f           cpl
9c15: f1           pop  af
9c16: 2f           cpl
9c17: 00           nop
9c18: 28 00        jr   z,$9C1A
9c1a: 28 f0        jr   z,$9C0C
9c1c: 2f           cpl
9c1d: f1           pop  af
9c1e: 2f           cpl
9c1f: 00           nop
9c20: 28 03        jr   z,$9C25
9c22: 09           add  hl,bc
9c23: ac           xor  h
9c24: ae           xor  (hl)
9c25: 62           ld   h,d
9c26: ae           xor  (hl)
9c27: 63           ld   h,e
9c28: ae           xor  (hl)
9c29: 66           ld   h,(hl)
9c2a: ae           xor  (hl)
9c2b: 67           ld   h,a
9c2c: ae           xor  (hl)
9c2d: 68           ld   l,b
9c2e: ae           xor  (hl)
9c2f: 69           ld   l,c
9c30: ae           xor  (hl)
9c31: 6c           ld   l,h
9c32: ae           xor  (hl)
9c33: 6d           ld   l,l
9c34: ae           xor  (hl)
9c35: 60           ld   h,b
9c36: ae           xor  (hl)
9c37: 60           ld   h,b
9c38: ae           xor  (hl)
9c39: 60           ld   h,b
9c3a: ae           xor  (hl)
9c3b: 60           ld   h,b
9c3c: ae           xor  (hl)
9c3d: 65           ld   h,l
9c3e: ae           xor  (hl)
9c3f: 62           ld   h,d
9c40: ae           xor  (hl)
9c41: 63           ld   h,e
9c42: ae           xor  (hl)
9c43: 66           ld   h,(hl)
9c44: ae           xor  (hl)
9c45: 67           ld   h,a
9c46: ae           xor  (hl)
9c47: 60           ld   h,b
9c48: ae           xor  (hl)
9c49: 60           ld   h,b
9c4a: ae           xor  (hl)
9c4b: 60           ld   h,b
9c4c: ae           xor  (hl)
9c4d: 60           ld   h,b
9c4e: ae           xor  (hl)
9c4f: 60           ld   h,b
9c50: ae           xor  (hl)
9c51: 60           ld   h,b
9c52: ae           xor  (hl)
9c53: 60           ld   h,b
9c54: ae           xor  (hl)
9c55: 60           ld   h,b
9c56: ae           xor  (hl)
9c57: 65           ld   h,l
9c58: ae           xor  (hl)
9c59: 05           dec  b
9c5a: 08           ex   af,af'
9c5b: 00           nop
9c5c: 28 f6        jr   z,$9C54
9c5e: 2f           cpl
9c5f: f7           rst  $30
9c60: 2f           cpl
9c61: b3           or   e
9c62: 2f           cpl
9c63: 00           nop
9c64: 28 f6        jr   z,$9C5C
9c66: 2f           cpl
9c67: f7           rst  $30
9c68: 2f           cpl
9c69: b3           or   e
9c6a: 2f           cpl
9c6b: f8           ret  m
9c6c: 2f           cpl
9c6d: f4 2f f5     call p,$F52F
9c70: 2f           cpl
9c71: f9           ld   sp,hl
9c72: 2f           cpl
9c73: f8           ret  m
9c74: 2f           cpl
9c75: f4 2f f5     call p,$F52F
9c78: 2f           cpl
9c79: f9           ld   sp,hl
9c7a: 2f           cpl
9c7b: 00           nop
9c7c: 28 f2        jr   z,$9C70
9c7e: 2f           cpl
9c7f: f3           di
9c80: 2f           cpl
9c81: fa 2f 00     jp   m,$002F
9c84: 28 f2        jr   z,$9C78
9c86: 2f           cpl
9c87: f3           di
9c88: 2f           cpl
9c89: fa 2f 00     jp   m,$002F
9c8c: 28 f0        jr   z,$9C7E
9c8e: 2f           cpl
9c8f: f1           pop  af
9c90: 2f           cpl
9c91: 00           nop
9c92: 28 00        jr   z,$9C94
9c94: 28 f0        jr   z,$9C86
9c96: 2f           cpl
9c97: f1           pop  af
9c98: 2f           cpl
9c99: 00           nop
9c9a: 28 00        jr   z,$9C9C
9c9c: 28 f0        jr   z,$9C8E
9c9e: 2f           cpl
9c9f: f1           pop  af
9ca0: 2f           cpl
9ca1: 00           nop
9ca2: 28 00        jr   z,$9CA4
9ca4: 28 f0        jr   z,$9C96
9ca6: 2f           cpl
9ca7: f1           pop  af
9ca8: 2f           cpl
9ca9: 00           nop
9caa: 28 04        jr   z,$9CB0
9cac: 04           inc  b
9cad: 0f           rrca
9cae: b8           cp   b
9caf: 4a           ld   c,d
9cb0: b8           cp   b
9cb1: 4b           ld   c,e
9cb2: b8           cp   b
9cb3: 4f           ld   c,a
9cb4: b8           cp   b
9cb5: 4c           ld   c,h
9cb6: b8           cp   b
9cb7: 48           ld   c,b
9cb8: b8           cp   b
9cb9: 49           ld   c,c
9cba: b8           cp   b
9cbb: 4d           ld   c,l
9cbc: b8           cp   b
9cbd: 0f           rrca
9cbe: b8           cp   b
9cbf: 46           ld   b,(hl)
9cc0: b8           cp   b
9cc1: 47           ld   b,a
9cc2: b8           cp   b
9cc3: 4e           ld   c,(hl)
9cc4: b8           cp   b
9cc5: 0f           rrca
9cc6: b8           cp   b
9cc7: 44           ld   b,h
9cc8: b8           cp   b
9cc9: 45           ld   b,l
9cca: b8           cp   b
9ccb: 0f           rrca
9ccc: b8           cp   b
9ccd: 04           inc  b
9cce: 04           inc  b
9ccf: 67           ld   h,a
9cd0: ae           xor  (hl)
9cd1: 43           ld   b,e
9cd2: ae           xor  (hl)
9cd3: 46           ld   b,(hl)
9cd4: ae           xor  (hl)
9cd5: 47           ld   b,a
9cd6: ae           xor  (hl)
9cd7: 17           rla
9cd8: ae           xor  (hl)
9cd9: 66           ld   h,(hl)
9cda: ae           xor  (hl)
9cdb: 44           ld   b,h
9cdc: ae           xor  (hl)
9cdd: 45           ld   b,l
9cde: ae           xor  (hl)
9cdf: 17           rla
9ce0: ae           xor  (hl)
9ce1: 17           rla
9ce2: ae           xor  (hl)
9ce3: 65           ld   h,l
9ce4: ae           xor  (hl)
9ce5: 3f           ccf
9ce6: ae           xor  (hl)
9ce7: 17           rla
9ce8: ae           xor  (hl)
9ce9: 17           rla
9cea: ae           xor  (hl)
9ceb: 17           rla
9cec: ae           xor  (hl)
9ced: 64           ld   h,h
9cee: ae           xor  (hl)
9cef: 04           inc  b
9cf0: 05           dec  b
9cf1: 22 ae 23     ld   ($23AE),hl
9cf4: ae           xor  (hl)
9cf5: 26 ae        ld   h,$AE
9cf7: 62           ld   h,d
9cf8: ae           xor  (hl)
9cf9: 63           ld   h,e
9cfa: ae           xor  (hl)
9cfb: 20 ae        jr   nz,$9CAB
9cfd: 21 ae 60     ld   hl,$60AE
9d00: ae           xor  (hl)
9d01: 61           ld   h,c
9d02: ae           xor  (hl)
9d03: 17           rla
9d04: ae           xor  (hl)
9d05: 1a           ld   a,(de)
9d06: ae           xor  (hl)
9d07: 5e           ld   e,(hl)
9d08: ae           xor  (hl)
9d09: 5f           ld   e,a
9d0a: ae           xor  (hl)
9d0b: 17           rla
9d0c: ae           xor  (hl)
9d0d: 17           rla
9d0e: ae           xor  (hl)
9d0f: 5c           ld   e,h
9d10: ae           xor  (hl)
9d11: 5d           ld   e,l
9d12: ae           xor  (hl)
9d13: 17           rla
9d14: ae           xor  (hl)
9d15: 17           rla
9d16: ae           xor  (hl)
9d17: 17           rla
9d18: ae           xor  (hl)
9d19: 04           inc  b
9d1a: 04           inc  b
9d1b: 17           rla
9d1c: ae           xor  (hl)
9d1d: 17           rla
9d1e: ae           xor  (hl)
9d1f: 17           rla
9d20: ae           xor  (hl)
9d21: 5b           ld   e,e
9d22: ae           xor  (hl)
9d23: 17           rla
9d24: ae           xor  (hl)
9d25: 17           rla
9d26: ae           xor  (hl)
9d27: 5a           ld   e,d
9d28: ae           xor  (hl)
9d29: 35           dec  (hl)
9d2a: ae           xor  (hl)
9d2b: 17           rla
9d2c: ae           xor  (hl)
9d2d: 59           ld   e,c
9d2e: ae           xor  (hl)
9d2f: 2e ae        ld   l,$AE
9d31: 2f           cpl
9d32: ae           xor  (hl)
9d33: 58           ld   e,b
9d34: ae           xor  (hl)
9d35: 29           add  hl,hl
9d36: ae           xor  (hl)
9d37: 2c           inc  l
9d38: ae           xor  (hl)
9d39: 2d           dec  l
9d3a: ae           xor  (hl)
9d3b: 04           inc  b
9d3c: 05           dec  b
9d3d: 56           ld   d,(hl)
9d3e: ae           xor  (hl)
9d3f: 57           ld   d,a
9d40: ae           xor  (hl)
9d41: 17           rla
9d42: ae           xor  (hl)
9d43: 17           rla
9d44: ae           xor  (hl)
9d45: 17           rla
9d46: ae           xor  (hl)
9d47: 20 ae        jr   nz,$9CF7
9d49: 54           ld   d,h
9d4a: ae           xor  (hl)
9d4b: 55           ld   d,l
9d4c: ae           xor  (hl)
9d4d: 17           rla
9d4e: ae           xor  (hl)
9d4f: 17           rla
9d50: ae           xor  (hl)
9d51: 1a           ld   a,(de)
9d52: ae           xor  (hl)
9d53: 1b           dec  de
9d54: ae           xor  (hl)
9d55: 52           ld   d,d
9d56: ae           xor  (hl)
9d57: 53           ld   d,e
9d58: ae           xor  (hl)
9d59: 17           rla
9d5a: ae           xor  (hl)
9d5b: 18 ae        jr   $9D0B
9d5d: 19           add  hl,de
9d5e: ae           xor  (hl)
9d5f: 1c           inc  e
9d60: ae           xor  (hl)
9d61: 50           ld   d,b
9d62: ae           xor  (hl)
9d63: 51           ld   d,c
9d64: ae           xor  (hl)
9d65: 04           inc  b
9d66: 0e 4b        ld   c,$4B
9d68: ae           xor  (hl)
9d69: 32 ae 33     ld   ($33AE),a
9d6c: ae           xor  (hl)
9d6d: 36 ae        ld   (hl),$AE
9d6f: 37           scf
9d70: ae           xor  (hl)
9d71: 42           ld   b,d
9d72: ae           xor  (hl)
9d73: 43           ld   b,e
9d74: ae           xor  (hl)
9d75: 46           ld   b,(hl)
9d76: ae           xor  (hl)
9d77: 47           ld   b,a
9d78: ae           xor  (hl)
9d79: 22 ae 23     ld   ($23AE),hl
9d7c: ae           xor  (hl)
9d7d: 26 ae        ld   h,$AE
9d7f: 27           daa
9d80: ae           xor  (hl)
9d81: 4f           ld   c,a
9d82: ae           xor  (hl)
9d83: 49           ld   c,c
9d84: ae           xor  (hl)
9d85: 30 ae        jr   nc,$9D35
9d87: 31 ae 34     ld   sp,$34AE
9d8a: ae           xor  (hl)
9d8b: 35           dec  (hl)
9d8c: ae           xor  (hl)
9d8d: 40           ld   b,b
9d8e: ae           xor  (hl)
9d8f: 41           ld   b,c
9d90: ae           xor  (hl)
9d91: 44           ld   b,h
9d92: ae           xor  (hl)
9d93: 45           ld   b,l
9d94: ae           xor  (hl)
9d95: 20 ae        jr   nz,$9D45
9d97: 21 ae 24     ld   hl,$24AE
9d9a: ae           xor  (hl)
9d9b: 25           dec  h
9d9c: ae           xor  (hl)
9d9d: 4d           ld   c,l
9d9e: ae           xor  (hl)
9d9f: 4a           ld   c,d
9da0: ae           xor  (hl)
9da1: 2a ae 2b     ld   hl,($2BAE)
9da4: ae           xor  (hl)
9da5: 2e ae        ld   l,$AE
9da7: 2f           cpl
9da8: ae           xor  (hl)
9da9: 3a ae 3b     ld   a,($3BAE)
9dac: ae           xor  (hl)
9dad: 3e ae        ld   a,$AE
9daf: 3f           ccf
9db0: ae           xor  (hl)
9db1: 1a           ld   a,(de)
9db2: ae           xor  (hl)
9db3: 1b           dec  de
9db4: ae           xor  (hl)
9db5: 1e ae        ld   e,$AE
9db7: 1f           rra
9db8: ae           xor  (hl)
9db9: 4e           ld   c,(hl)
9dba: ae           xor  (hl)
9dbb: 48           ld   c,b
9dbc: ae           xor  (hl)
9dbd: 28 ae        jr   z,$9D6D
9dbf: 29           add  hl,hl
9dc0: ae           xor  (hl)
9dc1: 2c           inc  l
9dc2: ae           xor  (hl)
9dc3: 2d           dec  l
9dc4: ae           xor  (hl)
9dc5: 38 ae        jr   c,$9D75
9dc7: 39           add  hl,sp
9dc8: ae           xor  (hl)
9dc9: 3c           inc  a
9dca: ae           xor  (hl)
9dcb: 3d           dec  a
9dcc: ae           xor  (hl)
9dcd: 18 ae        jr   $9D7D
9dcf: 19           add  hl,de
9dd0: ae           xor  (hl)
9dd1: 1c           inc  e
9dd2: ae           xor  (hl)
9dd3: 1d           dec  e
9dd4: ae           xor  (hl)
9dd5: 4c           ld   c,h
9dd6: ae           xor  (hl)
9dd7: 02           ld   (bc),a
9dd8: 0d           dec  c
9dd9: 17           rla
9dda: ae           xor  (hl)
9ddb: a9           xor  c
9ddc: ae           xor  (hl)
9ddd: 9e           sbc  a,(hl)
9dde: ae           xor  (hl)
9ddf: 9f           sbc  a,a
9de0: ae           xor  (hl)
9de1: a0           and  b
9de2: ae           xor  (hl)
9de3: a1           and  c
9de4: ae           xor  (hl)
9de5: a2           and  d
9de6: ae           xor  (hl)
9de7: a3           and  e
9de8: ae           xor  (hl)
9de9: a4           and  h
9dea: ae           xor  (hl)
9deb: a5           and  l
9dec: ae           xor  (hl)
9ded: aa           xor  d
9dee: ae           xor  (hl)
9def: 17           rla
9df0: ae           xor  (hl)
9df1: 17           rla
9df2: ae           xor  (hl)
9df3: 9c           sbc  a,h
9df4: ae           xor  (hl)
9df5: 9d           sbc  a,l
9df6: ae           xor  (hl)
9df7: 1c           inc  e
9df8: ae           xor  (hl)
9df9: 1d           dec  e
9dfa: ae           xor  (hl)
9dfb: 28 ae        jr   z,$9DAB
9dfd: 29           add  hl,hl
9dfe: ae           xor  (hl)
9dff: 2c           inc  l
9e00: ae           xor  (hl)
9e01: 2d           dec  l
9e02: ae           xor  (hl)
9e03: 38 ae        jr   c,$9DB3
9e05: 39           add  hl,sp
9e06: ae           xor  (hl)
9e07: a6           and  (hl)
9e08: ae           xor  (hl)
9e09: a7           and  a
9e0a: ae           xor  (hl)
9e0b: a8           xor  b
9e0c: ae           xor  (hl)
9e0d: 04           inc  b
9e0e: 0e 4b        ld   c,$4B
9e10: ae           xor  (hl)
9e11: 22 ae 23     ld   ($23AE),hl
9e14: ae           xor  (hl)
9e15: 26 ae        ld   h,$AE
9e17: 27           daa
9e18: ae           xor  (hl)
9e19: 32 ae 33     ld   ($33AE),a
9e1c: ae           xor  (hl)
9e1d: 36 ae        ld   (hl),$AE
9e1f: 37           scf
9e20: ae           xor  (hl)
9e21: 22 ae 23     ld   ($23AE),hl
9e24: ae           xor  (hl)
9e25: 26 ae        ld   h,$AE
9e27: 62           ld   h,d
9e28: ae           xor  (hl)
9e29: 63           ld   h,e
9e2a: ae           xor  (hl)
9e2b: 49           ld   c,c
9e2c: ae           xor  (hl)
9e2d: 20 ae        jr   nz,$9DDD
9e2f: 21 ae 24     ld   hl,$24AE
9e32: ae           xor  (hl)
9e33: 25           dec  h
9e34: ae           xor  (hl)
9e35: 30 ae        jr   nc,$9DE5
9e37: 31 ae 34     ld   sp,$34AE
9e3a: ae           xor  (hl)
9e3b: 35           dec  (hl)
9e3c: ae           xor  (hl)
9e3d: 20 ae        jr   nz,$9DED
9e3f: 21 ae 60     ld   hl,$60AE
9e42: ae           xor  (hl)
9e43: 61           ld   h,c
9e44: ae           xor  (hl)
9e45: 17           rla
9e46: ae           xor  (hl)
9e47: 4a           ld   c,d
9e48: ae           xor  (hl)
9e49: 1a           ld   a,(de)
9e4a: ae           xor  (hl)
9e4b: 1b           dec  de
9e4c: ae           xor  (hl)
9e4d: 1e ae        ld   e,$AE
9e4f: 1f           rra
9e50: ae           xor  (hl)
9e51: 2a ae 2b     ld   hl,($2BAE)
9e54: ae           xor  (hl)
9e55: 2e ae        ld   l,$AE
9e57: 2f           cpl
9e58: ae           xor  (hl)
9e59: 1a           ld   a,(de)
9e5a: ae           xor  (hl)
9e5b: 5e           ld   e,(hl)
9e5c: ae           xor  (hl)
9e5d: 5f           ld   e,a
9e5e: ae           xor  (hl)
9e5f: 17           rla
9e60: ae           xor  (hl)
9e61: 17           rla
9e62: ae           xor  (hl)
9e63: 48           ld   c,b
9e64: ae           xor  (hl)
9e65: 18 ae        jr   $9E15
9e67: 19           add  hl,de
9e68: ae           xor  (hl)
9e69: 1c           inc  e
9e6a: ae           xor  (hl)
9e6b: 1d           dec  e
9e6c: ae           xor  (hl)
9e6d: 28 ae        jr   z,$9E1D
9e6f: 29           add  hl,hl
9e70: ae           xor  (hl)
9e71: 2c           inc  l
9e72: ae           xor  (hl)
9e73: 2d           dec  l
9e74: ae           xor  (hl)
9e75: 5c           ld   e,h
9e76: ae           xor  (hl)
9e77: 5d           ld   e,l
9e78: ae           xor  (hl)
9e79: 17           rla
9e7a: ae           xor  (hl)
9e7b: 17           rla
9e7c: ae           xor  (hl)
9e7d: 17           rla
9e7e: ae           xor  (hl)
9e7f: 06 09        ld   b,$09
9e81: 67           ld   h,a
9e82: ae           xor  (hl)
9e83: 43           ld   b,e
9e84: ae           xor  (hl)
9e85: 46           ld   b,(hl)
9e86: ae           xor  (hl)
9e87: 47           ld   b,a
9e88: ae           xor  (hl)
9e89: 22 ae 23     ld   ($23AE),hl
9e8c: ae           xor  (hl)
9e8d: 26 ae        ld   h,$AE
9e8f: 27           daa
9e90: ae           xor  (hl)
9e91: 4f           ld   c,a
9e92: ae           xor  (hl)
9e93: 17           rla
9e94: ae           xor  (hl)
9e95: 66           ld   h,(hl)
9e96: ae           xor  (hl)
9e97: 44           ld   b,h
9e98: ae           xor  (hl)
9e99: 45           ld   b,l
9e9a: ae           xor  (hl)
9e9b: 20 ae        jr   nz,$9E4B
9e9d: 21 ae 24     ld   hl,$24AE
9ea0: ae           xor  (hl)
9ea1: 25           dec  h
9ea2: ae           xor  (hl)
9ea3: 4d           ld   c,l
9ea4: ae           xor  (hl)
9ea5: 17           rla
9ea6: ae           xor  (hl)
9ea7: 17           rla
9ea8: ae           xor  (hl)
9ea9: 65           ld   h,l
9eaa: ae           xor  (hl)
9eab: 3f           ccf
9eac: ae           xor  (hl)
9ead: 1a           ld   a,(de)
9eae: ae           xor  (hl)
9eaf: 1b           dec  de
9eb0: ae           xor  (hl)
9eb1: 1e ae        ld   e,$AE
9eb3: 1f           rra
9eb4: ae           xor  (hl)
9eb5: 4e           ld   c,(hl)
9eb6: ae           xor  (hl)
9eb7: 17           rla
9eb8: ae           xor  (hl)
9eb9: 17           rla
9eba: ae           xor  (hl)
9ebb: 17           rla
9ebc: ae           xor  (hl)
9ebd: 64           ld   h,h
9ebe: ae           xor  (hl)
9ebf: 18 ae        jr   $9E6F
9ec1: 19           add  hl,de
9ec2: ae           xor  (hl)
9ec3: 1c           inc  e
9ec4: ae           xor  (hl)
9ec5: 1d           dec  e
9ec6: ae           xor  (hl)
9ec7: 4c           ld   c,h
9ec8: ae           xor  (hl)
9ec9: 17           rla
9eca: ae           xor  (hl)
9ecb: 17           rla
9ecc: ae           xor  (hl)
9ecd: 17           rla
9ece: ae           xor  (hl)
9ecf: 17           rla
9ed0: ae           xor  (hl)
9ed1: 83           add  a,e
9ed2: ae           xor  (hl)
9ed3: 23           inc  hl
9ed4: ae           xor  (hl)
9ed5: 26 ae        ld   h,$AE
9ed7: 87           add  a,a
9ed8: ae           xor  (hl)
9ed9: 86           add  a,(hl)
9eda: ae           xor  (hl)
9edb: 17           rla
9edc: ae           xor  (hl)
9edd: 17           rla
9ede: ae           xor  (hl)
9edf: 17           rla
9ee0: ae           xor  (hl)
9ee1: 17           rla
9ee2: ae           xor  (hl)
9ee3: 81           add  a,c
9ee4: ae           xor  (hl)
9ee5: 82           add  a,d
9ee6: ae           xor  (hl)
9ee7: 84           add  a,h
9ee8: ae           xor  (hl)
9ee9: 85           add  a,l
9eea: ae           xor  (hl)
9eeb: 17           rla
9eec: ae           xor  (hl)
9eed: 05           dec  b
9eee: 06 17        ld   b,$17
9ef0: ae           xor  (hl)
9ef1: 17           rla
9ef2: ae           xor  (hl)
9ef3: 17           rla
9ef4: ae           xor  (hl)
9ef5: 48           ld   c,b
9ef6: ae           xor  (hl)
9ef7: 18 ae        jr   $9EA7
9ef9: 19           add  hl,de
9efa: ae           xor  (hl)
9efb: 17           rla
9efc: ae           xor  (hl)
9efd: 17           rla
9efe: ae           xor  (hl)
9eff: 17           rla
9f00: ae           xor  (hl)
9f01: 5b           ld   e,e
9f02: ae           xor  (hl)
9f03: 22 ae 23     ld   ($23AE),hl
9f06: ae           xor  (hl)
9f07: 17           rla
9f08: ae           xor  (hl)
9f09: 17           rla
9f0a: ae           xor  (hl)
9f0b: 5a           ld   e,d
9f0c: ae           xor  (hl)
9f0d: 35           dec  (hl)
9f0e: ae           xor  (hl)
9f0f: 20 ae        jr   nz,$9EBF
9f11: 21 ae 17     ld   hl,$17AE
9f14: ae           xor  (hl)
9f15: 59           ld   e,c
9f16: ae           xor  (hl)
9f17: 2e ae        ld   l,$AE
9f19: 2f           cpl
9f1a: ae           xor  (hl)
9f1b: 1a           ld   a,(de)
9f1c: ae           xor  (hl)
9f1d: 1b           dec  de
9f1e: ae           xor  (hl)
9f1f: 58           ld   e,b
9f20: ae           xor  (hl)
9f21: 29           add  hl,hl
9f22: ae           xor  (hl)
9f23: 2c           inc  l
9f24: ae           xor  (hl)
9f25: 2d           dec  l
9f26: ae           xor  (hl)
9f27: 18 ae        jr   $9ED7
9f29: 19           add  hl,de
9f2a: ae           xor  (hl)
9f2b: 08           ex   af,af'
9f2c: 07           rlca
9f2d: 36 ae        ld   (hl),$AE
9f2f: 37           scf
9f30: ae           xor  (hl)
9f31: 42           ld   b,d
9f32: ae           xor  (hl)
9f33: 43           ld   b,e
9f34: ae           xor  (hl)
9f35: 99           sbc  a,c
9f36: ae           xor  (hl)
9f37: 9a           sbc  a,d
9f38: ae           xor  (hl)
9f39: 9b           sbc  a,e
9f3a: ae           xor  (hl)
9f3b: 95           sub  l
9f3c: ae           xor  (hl)
9f3d: 96           sub  (hl)
9f3e: ae           xor  (hl)
9f3f: 97           sub  a
9f40: ae           xor  (hl)
9f41: 98           sbc  a,b
9f42: ae           xor  (hl)
9f43: 17           rla
9f44: ae           xor  (hl)
9f45: 17           rla
9f46: ae           xor  (hl)
9f47: 17           rla
9f48: ae           xor  (hl)
9f49: 17           rla
9f4a: ae           xor  (hl)
9f4b: 17           rla
9f4c: ae           xor  (hl)
9f4d: 17           rla
9f4e: ae           xor  (hl)
9f4f: 17           rla
9f50: ae           xor  (hl)
9f51: 17           rla
9f52: ae           xor  (hl)
9f53: 17           rla
9f54: ae           xor  (hl)
9f55: 17           rla
9f56: ae           xor  (hl)
9f57: 17           rla
9f58: ae           xor  (hl)
9f59: 17           rla
9f5a: ae           xor  (hl)
9f5b: 17           rla
9f5c: ae           xor  (hl)
9f5d: 17           rla
9f5e: ae           xor  (hl)
9f5f: 17           rla
9f60: ae           xor  (hl)
9f61: 17           rla
9f62: ae           xor  (hl)
9f63: 17           rla
9f64: ae           xor  (hl)
9f65: 17           rla
9f66: ae           xor  (hl)
9f67: 17           rla
9f68: ae           xor  (hl)
9f69: 17           rla
9f6a: ae           xor  (hl)
9f6b: 17           rla
9f6c: ae           xor  (hl)
9f6d: 17           rla
9f6e: ae           xor  (hl)
9f6f: 17           rla
9f70: ae           xor  (hl)
9f71: 17           rla
9f72: ae           xor  (hl)
9f73: 17           rla
9f74: ae           xor  (hl)
9f75: 17           rla
9f76: ae           xor  (hl)
9f77: 17           rla
9f78: ae           xor  (hl)
9f79: 17           rla
9f7a: ae           xor  (hl)
9f7b: 17           rla
9f7c: ae           xor  (hl)
9f7d: 17           rla
9f7e: ae           xor  (hl)
9f7f: 17           rla
9f80: ae           xor  (hl)
9f81: a2           and  d
9f82: ae           xor  (hl)
9f83: a3           and  e
9f84: ae           xor  (hl)
9f85: a4           and  h
9f86: ae           xor  (hl)
9f87: a5           and  l
9f88: ae           xor  (hl)
9f89: aa           xor  d
9f8a: ae           xor  (hl)
9f8b: 17           rla
9f8c: ae           xor  (hl)
9f8d: 17           rla
9f8e: ae           xor  (hl)
9f8f: 2c           inc  l
9f90: ae           xor  (hl)
9f91: 2d           dec  l
9f92: ae           xor  (hl)
9f93: 38 ae        jr   c,$9F43
9f95: 39           add  hl,sp
9f96: ae           xor  (hl)
9f97: a6           and  (hl)
9f98: ae           xor  (hl)
9f99: a7           and  a
9f9a: ae           xor  (hl)
9f9b: a8           xor  b
9f9c: ae           xor  (hl)
9f9d: 02           ld   (bc),a
9f9e: 0d           dec  c
9f9f: 8f           adc  a,a
9fa0: ae           xor  (hl)
9fa1: 90           sub  b
9fa2: ae           xor  (hl)
9fa3: 26 ae        ld   h,$AE
9fa5: 27           daa
9fa6: ae           xor  (hl)
9fa7: 32 ae 33     ld   ($33AE),a
9faa: ae           xor  (hl)
9fab: 36 ae        ld   (hl),$AE
9fad: 37           scf
9fae: ae           xor  (hl)
9faf: 42           ld   b,d
9fb0: ae           xor  (hl)
9fb1: 43           ld   b,e
9fb2: ae           xor  (hl)
9fb3: 99           sbc  a,c
9fb4: ae           xor  (hl)
9fb5: 9a           sbc  a,d
9fb6: ae           xor  (hl)
9fb7: 9b           sbc  a,e
9fb8: ae           xor  (hl)
9fb9: 17           rla
9fba: ae           xor  (hl)
9fbb: 17           rla
9fbc: ae           xor  (hl)
9fbd: 91           sub  c
9fbe: ae           xor  (hl)
9fbf: 92           sub  d
9fc0: ae           xor  (hl)
9fc1: 93           sub  e
9fc2: ae           xor  (hl)
9fc3: 94           sub  h
9fc4: ae           xor  (hl)
9fc5: 95           sub  l
9fc6: ae           xor  (hl)
9fc7: 96           sub  (hl)
9fc8: ae           xor  (hl)
9fc9: 97           sub  a
9fca: ae           xor  (hl)
9fcb: 98           sbc  a,b
9fcc: ae           xor  (hl)
9fcd: 17           rla
9fce: ae           xor  (hl)
9fcf: 17           rla
9fd0: ae           xor  (hl)
9fd1: 17           rla
9fd2: ae           xor  (hl)
9fd3: 02           ld   (bc),a
9fd4: 02           ld   (bc),a
9fd5: 5c           ld   e,h
9fd6: ae           xor  (hl)
9fd7: 5d           ld   e,l
9fd8: ae           xor  (hl)
9fd9: 63           ld   h,e
9fda: ae           xor  (hl)
9fdb: 17           rla
9fdc: ae           xor  (hl)
9fdd: 04           inc  b
9fde: 08           ex   af,af'
9fdf: 67           ld   h,a
9fe0: ae           xor  (hl)
9fe1: 43           ld   b,e
9fe2: ae           xor  (hl)
9fe3: 46           ld   b,(hl)
9fe4: ae           xor  (hl)
9fe5: 47           ld   b,a
9fe6: ae           xor  (hl)
9fe7: 22 ae 23     ld   ($23AE),hl
9fea: ae           xor  (hl)
9feb: 26 ae        ld   h,$AE
9fed: 27           daa
9fee: ae           xor  (hl)
9fef: 17           rla
9ff0: ae           xor  (hl)
9ff1: 66           ld   h,(hl)
9ff2: ae           xor  (hl)
9ff3: 44           ld   b,h
9ff4: ae           xor  (hl)
9ff5: 45           ld   b,l
9ff6: ae           xor  (hl)
9ff7: 20 ae        jr   nz,$9FA7
9ff9: 21 ae 24     ld   hl,$24AE
9ffc: ae           xor  (hl)
9ffd: 25           dec  h
9ffe: ae           xor  (hl)
9fff: 17           rla
a000: ae           xor  (hl)
a001: 17           rla
a002: ae           xor  (hl)
a003: 65           ld   h,l
a004: ae           xor  (hl)
a005: 3f           ccf
a006: ae           xor  (hl)
a007: 1a           ld   a,(de)
a008: ae           xor  (hl)
a009: 1b           dec  de
a00a: ae           xor  (hl)
a00b: 1e ae        ld   e,$AE
a00d: 1f           rra
a00e: ae           xor  (hl)
a00f: 17           rla
a010: ae           xor  (hl)
a011: 17           rla
a012: ae           xor  (hl)
a013: 17           rla
a014: ae           xor  (hl)
a015: 64           ld   h,h
a016: ae           xor  (hl)
a017: 18 ae        jr   $9FC7
a019: 19           add  hl,de
a01a: ae           xor  (hl)
a01b: 1c           inc  e
a01c: ae           xor  (hl)
a01d: 1d           dec  e
a01e: ae           xor  (hl)
a01f: 07           rlca
a020: 02           ld   (bc),a
a021: 94           sub  h
a022: c9           ret
a023: 94           sub  h
a024: c9           ret
a025: aa           xor  d
a026: c9           ret
a027: ab           xor  e
a028: c9           ret
a029: a8           xor  b
a02a: c9           ret
a02b: a9           xor  c
a02c: c9           ret
a02d: aa           xor  d
a02e: c9           ret
a02f: ab           xor  e
a030: c9           ret
a031: a8           xor  b
a032: c9           ret
a033: a9           xor  c
a034: c9           ret
a035: aa           xor  d
a036: c9           ret
a037: ab           xor  e
a038: c9           ret
a039: a8           xor  b
a03a: c9           ret
a03b: a9           xor  c
a03c: c9           ret
a03d: 02           ld   (bc),a
a03e: 05           dec  b
a03f: 8d           adc  a,l
a040: ae           xor  (hl)
a041: 88           adc  a,b
a042: ae           xor  (hl)
a043: 89           adc  a,c
a044: ae           xor  (hl)
a045: 8c           adc  a,h
a046: ae           xor  (hl)
a047: 17           rla
a048: ae           xor  (hl)
a049: 8a           adc  a,d
a04a: ae           xor  (hl)
a04b: 19           add  hl,de
a04c: ae           xor  (hl)
a04d: 1c           inc  e
a04e: ae           xor  (hl)
a04f: 8b           adc  a,e
a050: ae           xor  (hl)
a051: 8e           adc  a,(hl)
a052: ae           xor  (hl)
a053: 03           inc  bc
a054: 05           dec  b
a055: 01 f8 03     ld   bc,$03F8
a058: f8           ret  m
a059: 03           inc  bc
a05a: f8           ret  m
a05b: 57           ld   d,a
a05c: ff           rst  $38
a05d: 58           ld   e,b
a05e: ff           rst  $38
a05f: 01 f8 53     ld   bc,$53F8
a062: ff           rst  $38
a063: 54           ld   d,h
a064: ff           rst  $38
a065: 55           ld   d,l
a066: ff           rst  $38
a067: 56           ld   d,(hl)
a068: ff           rst  $38
a069: 01 f8 51     ld   bc,$51F8
a06c: ff           rst  $38
a06d: 52           ld   d,d
a06e: ff           rst  $38
a06f: 03           inc  bc
a070: f8           ret  m
a071: 03           inc  bc
a072: f8           ret  m
a073: 06 06        ld   b,$06
a075: 1a           ld   a,(de)
a076: ab           xor  e
a077: ce ae        adc  a,$AE
a079: cf           rst  $08
a07a: ae           xor  (hl)
a07b: d0           ret  nc
a07c: ae           xor  (hl)
a07d: d1           pop  de
a07e: ae           xor  (hl)
a07f: 23           inc  hl
a080: ab           xor  e
a081: c9           ret
a082: ae           xor  (hl)
a083: 0f           rrca
a084: b8           cp   b
a085: 4a           ld   c,d
a086: b8           cp   b
a087: 4b           ld   c,e
a088: b8           cp   b
a089: 4f           ld   c,a
a08a: b8           cp   b
a08b: cd ae c8     call $C8AE
a08e: ae           xor  (hl)
a08f: 4c           ld   c,h
a090: b8           cp   b
a091: 48           ld   c,b
a092: b8           cp   b
a093: 49           ld   c,c
a094: b8           cp   b
a095: 4d           ld   c,l
a096: b8           cp   b
a097: cb ae        res  5,(hl)
a099: c7           rst  $00
a09a: ae           xor  (hl)
a09b: 0f           rrca
a09c: b8           cp   b
a09d: 46           ld   b,(hl)
a09e: b8           cp   b
a09f: 47           ld   b,a
a0a0: b8           cp   b
a0a1: 4e           ld   c,(hl)
a0a2: b8           cp   b
a0a3: cc ae c5     call z,$C5AE
a0a6: ae           xor  (hl)
a0a7: c6 ae        add  a,$AE
a0a9: 44           ld   b,h
a0aa: b8           cp   b
a0ab: 45           ld   b,l
a0ac: b8           cp   b
a0ad: 0f           rrca
a0ae: b8           cp   b
a0af: ca ae 30     jp   z,$30AE
a0b2: ab           xor  e
a0b3: c1           pop  bc
a0b4: ae           xor  (hl)
a0b5: c2 ae c3     jp   nz,$C3AE
a0b8: ae           xor  (hl)
a0b9: c4 ae 39     call nz,$39AE
a0bc: ab           xor  e
a0bd: 09           add  hl,bc
a0be: 05           dec  b
a0bf: 32 ee 33     ld   ($33EE),a
a0c2: ee 36        xor  $36
a0c4: ee 37        xor  $37
a0c6: ee 4f        xor  $4F
a0c8: ee 30        xor  $30
a0ca: ee 31        xor  $31
a0cc: ee 34        xor  $34
a0ce: ee 35        xor  $35
a0d0: ee 4e        xor  $4E
a0d2: ee 2a        xor  $2A
a0d4: ee 2b        xor  $2B
a0d6: ee 2e        xor  $2E
a0d8: ee 2f        xor  $2F
a0da: ee 4d        xor  $4D
a0dc: ee 28        xor  $28
a0de: ee 29        xor  $29
a0e0: ee 2c        xor  $2C
a0e2: ee 2d        xor  $2D
a0e4: ee 4c        xor  $4C
a0e6: ee 22        xor  $22
a0e8: ee 23        xor  $23
a0ea: ee 26        xor  $26
a0ec: ee 62        xor  $62
a0ee: ee 63        xor  $63
a0f0: ee 20        xor  $20
a0f2: ee 21        xor  $21
a0f4: ee 60        xor  $60
a0f6: ee 61        xor  $61
a0f8: ee 17        xor  $17
a0fa: ee 1a        xor  $1A
a0fc: ee 5e        xor  $5E
a0fe: ee 5f        xor  $5F
a100: ee 17        xor  $17
a102: ee 17        xor  $17
a104: ee 5c        xor  $5C
a106: ee 5d        xor  $5D
a108: ee 17        xor  $17
a10a: ee 17        xor  $17
a10c: ee 17        xor  $17
a10e: ee 63        xor  $63
a110: ee 17        xor  $17
a112: ee 17        xor  $17
a114: ee 17        xor  $17
a116: ee 17        xor  $17
a118: ee 05        xor  $05
a11a: 05           dec  b
a11b: 51           ld   d,c
a11c: ee 17        xor  $17
a11e: ee 17        xor  $17
a120: ee 17        xor  $17
a122: ee 17        xor  $17
a124: ee 56        xor  $56
a126: ee 57        xor  $57
a128: ee 17        xor  $17
a12a: ee 17        xor  $17
a12c: ee 17        xor  $17
a12e: ee 20        xor  $20
a130: ee 54        xor  $54
a132: ee 55        xor  $55
a134: ee 17        xor  $17
a136: ee 17        xor  $17
a138: ee 1a        xor  $1A
a13a: ee 1b        xor  $1B
a13c: ee 52        xor  $52
a13e: ee 53        xor  $53
a140: ee 17        xor  $17
a142: ee 18        xor  $18
a144: ee 19        xor  $19
a146: ee 1c        xor  $1C
a148: ee 50        xor  $50
a14a: ee 51        xor  $51
a14c: ee 04        xor  $04
a14e: 0c           inc  c
a14f: 96           sub  (hl)
a150: 1f           rra
a151: 04           inc  b
a152: 18 f2        jr   $A146
a154: 1e f3        ld   e,$F3
a156: 1e 04        ld   e,$04
a158: 18 04        jr   $A15E
a15a: 18 04        jr   $A160
a15c: 18 04        jr   $A162
a15e: 18 f2        jr   $A152
a160: 1e f3        ld   e,$F3
a162: 1e 04        ld   e,$04
a164: 18 f6        jr   $A15C
a166: 1e 96        ld   e,$96
a168: 1f           rra
a169: 00           nop
a16a: 18 00        jr   $A16C
a16c: 18 00        jr   $A16E
a16e: 18 00        jr   $A170
a170: 18 00        jr   $A172
a172: 18 00        jr   $A174
a174: 18 00        jr   $A176
a176: 18 00        jr   $A178
a178: 18 00        jr   $A17A
a17a: 18 00        jr   $A17C
a17c: 18 f6        jr   $A174
a17e: 1e 96        ld   e,$96
a180: 1f           rra
a181: 00           nop
a182: 18 00        jr   $A184
a184: 18 00        jr   $A186
a186: 18 00        jr   $A188
a188: 18 00        jr   $A18A
a18a: 18 00        jr   $A18C
a18c: 18 00        jr   $A18E
a18e: 18 00        jr   $A190
a190: 18 00        jr   $A192
a192: 18 00        jr   $A194
a194: 18 f7        jr   $A18D
a196: 1e 99        ld   e,$99
a198: 1f           rra
a199: 00           nop
a19a: 18 00        jr   $A19C
a19c: 18 00        jr   $A19E
a19e: 18 00        jr   $A1A0
a1a0: 18 00        jr   $A1A2
a1a2: 18 00        jr   $A1A4
a1a4: 18 00        jr   $A1A6
a1a6: 18 00        jr   $A1A8
a1a8: 18 00        jr   $A1AA
a1aa: 18 00        jr   $A1AC
a1ac: 18 04        jr   $A1B2
a1ae: 18 04        jr   $A1B4
a1b0: 0c           inc  c
a1b1: 96           sub  (hl)
a1b2: 1f           rra
a1b3: 04           inc  b
a1b4: 18 f1        jr   $A1A7
a1b6: 1e 04        ld   e,$04
a1b8: 18 f0        jr   $A1AA
a1ba: 1e 04        ld   e,$04
a1bc: 18 04        jr   $A1C2
a1be: 18 f0        jr   $A1B0
a1c0: 1e 04        ld   e,$04
a1c2: 18 f4        jr   $A1B8
a1c4: 1e 04        ld   e,$04
a1c6: 18 f6        jr   $A1BE
a1c8: 1e 96        ld   e,$96
a1ca: 1f           rra
a1cb: 04           inc  b
a1cc: 18 f1        jr   $A1BF
a1ce: 1e 04        ld   e,$04
a1d0: 18 f0        jr   $A1C2
a1d2: 1e 04        ld   e,$04
a1d4: 18 04        jr   $A1DA
a1d6: 18 f0        jr   $A1C8
a1d8: 1e 04        ld   e,$04
a1da: 18 f4        jr   $A1D0
a1dc: 1e 04        ld   e,$04
a1de: 18 f6        jr   $A1D6
a1e0: 1e 96        ld   e,$96
a1e2: 1f           rra
a1e3: 04           inc  b
a1e4: 18 f1        jr   $A1D7
a1e6: 1e 04        ld   e,$04
a1e8: 18 f0        jr   $A1DA
a1ea: 1e 04        ld   e,$04
a1ec: 18 04        jr   $A1F2
a1ee: 18 f0        jr   $A1E0
a1f0: 1e 04        ld   e,$04
a1f2: 18 f4        jr   $A1E8
a1f4: 1e 04        ld   e,$04
a1f6: 18 f6        jr   $A1EE
a1f8: 1e 96        ld   e,$96
a1fa: 1f           rra
a1fb: 04           inc  b
a1fc: 18 f1        jr   $A1EF
a1fe: 1e 04        ld   e,$04
a200: 18 f0        jr   $A1F2
a202: 1e 04        ld   e,$04
a204: 18 04        jr   $A20A
a206: 18 f0        jr   $A1F8
a208: 1e 04        ld   e,$04
a20a: 18 f4        jr   $A200
a20c: 1e 04        ld   e,$04
a20e: 18 f6        jr   $A206
a210: 1e 02        ld   e,$02
a212: 0c           inc  c
a213: 24           inc  h
a214: e8           ret  pe
a215: 27           daa
a216: b8           cp   b
a217: 28 b8        jr   z,$A1D1
a219: 0a           ld   a,(bc)
a21a: b8           cp   b
a21b: 0a           ld   a,(bc)
a21c: b8           cp   b
a21d: 0a           ld   a,(bc)
a21e: b8           cp   b
a21f: 2b           dec  hl
a220: b8           cp   b
a221: 27           daa
a222: b8           cp   b
a223: 28 b8        jr   z,$A1DD
a225: 31 b8 34     ld   sp,$34B8
a228: b8           cp   b
a229: 35           dec  (hl)
a22a: b8           cp   b
a22b: 9a           sbc  a,d
a22c: 1f           rra
a22d: 98           sbc  a,b
a22e: 1f           rra
a22f: 98           sbc  a,b
a230: 1f           rra
a231: 98           sbc  a,b
a232: 1f           rra
a233: 98           sbc  a,b
a234: 1f           rra
a235: 98           sbc  a,b
a236: 1f           rra
a237: 98           sbc  a,b
a238: 1f           rra
a239: 98           sbc  a,b
a23a: 1f           rra
a23b: 98           sbc  a,b
a23c: 1f           rra
a23d: 98           sbc  a,b
a23e: 1f           rra
a23f: 98           sbc  a,b
a240: 1f           rra
a241: f5           push af
a242: 1e 06        ld   e,$06
a244: 06 ff        ld   b,$FF
a246: e9           jp   (hl)
a247: ff           rst  $38
a248: b9           cp   c
a249: ff           rst  $38
a24a: b9           cp   c
a24b: ff           rst  $38
a24c: b9           cp   c
a24d: ff           rst  $38
a24e: b9           cp   c
a24f: d9           exx
a250: b9           cp   c
a251: 9a           sbc  a,d
a252: 1f           rra
a253: 98           sbc  a,b
a254: 1f           rra
a255: 98           sbc  a,b
a256: 1f           rra
a257: 98           sbc  a,b
a258: 1f           rra
a259: f5           push af
a25a: 1e d7        ld   e,$D7
a25c: b9           cp   c
a25d: 96           sub  (hl)
a25e: 1f           rra
a25f: 98           sbc  a,b
a260: 1d           dec  e
a261: 99           sbc  a,c
a262: 1d           dec  e
a263: 9c           sbc  a,h
a264: 1d           dec  e
a265: f6 1e        or   $1E
a267: d5           push de
a268: b9           cp   c
a269: 96           sub  (hl)
a26a: 1f           rra
a26b: 95           sub  l
a26c: 1d           dec  e
a26d: 97           sub  a
a26e: 1d           dec  e
a26f: 9b           sbc  a,e
a270: 1d           dec  e
a271: f6 1e        or   $1E
a273: 21 b8 96     ld   hl,$96B8
a276: 1f           rra
a277: 93           sub  e
a278: 1d           dec  e
a279: 94           sub  h
a27a: 1d           dec  e
a27b: 9a           sbc  a,d
a27c: 1d           dec  e
a27d: f6 1e        or   $1E
a27f: 1f           rra
a280: b8           cp   b
a281: 94           sub  h
a282: 1f           rra
a283: 95           sub  l
a284: 1f           rra
a285: 95           sub  l
a286: 1f           rra
a287: 95           sub  l
a288: 1f           rra
a289: f8           ret  m
a28a: 1e 1c        ld   e,$1C
a28c: e8           ret  pe
a28d: 1c           inc  e
a28e: 01 38 a8     ld   bc,$A838
a291: 36 b8        ld   (hl),$B8
a293: fc bd c9     call m,$C9BD
a296: bd           cp   l
a297: f9           ld   sp,hl
a298: bd           cp   l
a299: ff           rst  $38
a29a: b9           cp   c
a29b: f2 b9 ff     jp   p,$FFB9
a29e: b9           cp   c
a29f: 0a           ld   a,(bc)
a2a0: b8           cp   b
a2a1: 38 b8        jr   c,$A25B
a2a3: 36 b8        ld   (hl),$B8
a2a5: ff           rst  $38
a2a6: b9           cp   c
a2a7: f2 b9 ff     jp   p,$FFB9
a2aa: b9           cp   c
a2ab: 0a           ld   a,(bc)
a2ac: b8           cp   b
a2ad: 38 b8        jr   c,$A267
a2af: 36 b8        ld   (hl),$B8
a2b1: fc bd c9     call m,$C9BD
a2b4: bd           cp   l
a2b5: f9           ld   sp,hl
a2b6: bd           cp   l
a2b7: ff           rst  $38
a2b8: b9           cp   c
a2b9: f2 b9 ff     jp   p,$FFB9
a2bc: b9           cp   c
a2bd: 0a           ld   a,(bc)
a2be: b8           cp   b
a2bf: 38 b8        jr   c,$A279
a2c1: 36 b8        ld   (hl),$B8
a2c3: fc bd c9     call m,$C9BD
a2c6: bd           cp   l
a2c7: 01 06 ff     ld   bc,$FF06
a2ca: b9           cp   c
a2cb: ff           rst  $38
a2cc: b9           cp   c
a2cd: f7           rst  $30
a2ce: b9           cp   c
a2cf: f8           ret  m
a2d0: b9           cp   c
a2d1: fa b9 fb     jp   m,$FBB9
a2d4: b9           cp   c
a2d5: 04           inc  b
a2d6: 04           inc  b
a2d7: 00           nop
a2d8: c8           ret  z
a2d9: 8e           adc  a,(hl)
a2da: cd 8f cd     call $CD8F
a2dd: 00           nop
a2de: c8           ret  z
a2df: 90           sub  b
a2e0: cd 8c cd     call $CD8C
a2e3: 8d           adc  a,l
a2e4: cd 91 cd     call $CD91
a2e7: 00           nop
a2e8: c8           ret  z
a2e9: 8a           adc  a,d
a2ea: cd 8b cd     call $CD8B
a2ed: 92           sub  d
a2ee: cd 00 c8     call $C800
a2f1: 88           adc  a,b
a2f2: cd 89 cd     call $CD89
a2f5: 00           nop
a2f6: c8           ret  z
a2f7: 04           inc  b
a2f8: 08           ex   af,af'
a2f9: 00           nop
a2fa: c8           ret  z
a2fb: 8e           adc  a,(hl)
a2fc: cd 8f cd     call $CD8F
a2ff: 00           nop
a300: c8           ret  z
a301: 00           nop
a302: c8           ret  z
a303: 8e           adc  a,(hl)
a304: cd 8f cd     call $CD8F
a307: 00           nop
a308: c8           ret  z
a309: 90           sub  b
a30a: cd 8c cd     call $CD8C
a30d: 8d           adc  a,l
a30e: cd 91 cd     call $CD91
a311: 90           sub  b
a312: cd 8c cd     call $CD8C
a315: 8d           adc  a,l
a316: cd 91 cd     call $CD91
a319: 00           nop
a31a: c8           ret  z
a31b: 8a           adc  a,d
a31c: cd 8b cd     call $CD8B
a31f: 92           sub  d
a320: cd 00 c8     call $C800
a323: 8a           adc  a,d
a324: cd 8b cd     call $CD8B
a327: 92           sub  d
a328: cd 00 c8     call $C800
a32b: 88           adc  a,b
a32c: cd 89 cd     call $CD89
a32f: 00           nop
a330: c8           ret  z
a331: 00           nop
a332: c8           ret  z
a333: 88           adc  a,b
a334: cd 89 cd     call $CD89
a337: 00           nop
a338: c8           ret  z
a339: 03           inc  bc
a33a: 05           dec  b
a33b: 01 f8 01     ld   bc,$01F8
a33e: f8           ret  m
a33f: 01 f8 03     ld   bc,$03F8
a342: f8           ret  m
a343: 01 f8 01     ld   bc,$01F8
a346: f8           ret  m
a347: 03           inc  bc
a348: f8           ret  m
a349: 01 f8 03     ld   bc,$03F8
a34c: f8           ret  m
a34d: 01 f8 01     ld   bc,$01F8
a350: f8           ret  m
a351: 6b           ld   l,e
a352: fc 9d fd     call m,$FD9D
a355: 01 f8 9e     ld   bc,$9EF8
a358: fd           db   $fd
a359: 04           inc  b
a35a: 04           inc  b
a35b: ea 1e eb     jp   pe,$EB1E
a35e: 1e eb        ld   e,$EB
a360: 1e eb        ld   e,$EB
a362: 1e ec        ld   e,$EC
a364: 1e 16        ld   e,$16
a366: 1e 16        ld   e,$16
a368: 1e 16        ld   e,$16
a36a: 1e ec        ld   e,$EC
a36c: 1e 16        ld   e,$16
a36e: 1e 16        ld   e,$16
a370: 1e 16        ld   e,$16
a372: 1e e8        ld   e,$E8
a374: 1e e9        ld   e,$E9
a376: 1e e9        ld   e,$E9
a378: 1e e9        ld   e,$E9
a37a: 1e 02        ld   e,$02
a37c: 04           inc  b
a37d: 47           ld   b,a
a37e: ad           xor  l
a37f: 48           ld   c,b
a380: ad           xor  l
a381: 4b           ld   c,e
a382: ad           xor  l
a383: 4c           ld   c,h
a384: ad           xor  l
a385: 45           ld   b,l
a386: ad           xor  l
a387: 46           ld   b,(hl)
a388: ad           xor  l
a389: 49           ld   c,c
a38a: ad           xor  l
a38b: 4a           ld   c,d
a38c: ad           xor  l
a38d: 05           dec  b
a38e: 04           inc  b
a38f: 17           rla
a390: ae           xor  (hl)
a391: 17           rla
a392: ae           xor  (hl)
a393: 17           rla
a394: ae           xor  (hl)
a395: 17           rla
a396: ae           xor  (hl)
a397: 17           rla
a398: ae           xor  (hl)
a399: 17           rla
a39a: ae           xor  (hl)
a39b: 17           rla
a39c: ae           xor  (hl)
a39d: 5b           ld   e,e
a39e: ae           xor  (hl)
a39f: 17           rla
a3a0: ae           xor  (hl)
a3a1: 17           rla
a3a2: ae           xor  (hl)
a3a3: 5a           ld   e,d
a3a4: ae           xor  (hl)
a3a5: 35           dec  (hl)
a3a6: ae           xor  (hl)
a3a7: 17           rla
a3a8: ae           xor  (hl)
a3a9: 59           ld   e,c
a3aa: ae           xor  (hl)
a3ab: 2e ae        ld   l,$AE
a3ad: 2f           cpl
a3ae: ae           xor  (hl)
a3af: 58           ld   e,b
a3b0: ae           xor  (hl)
a3b1: 29           add  hl,hl
a3b2: ae           xor  (hl)
a3b3: 2c           inc  l
a3b4: ae           xor  (hl)
a3b5: 2d           dec  l
a3b6: ae           xor  (hl)
a3b7: 18 01        jr   $A3BA
a3b9: 5c           ld   e,h
a3ba: ae           xor  (hl)
a3bb: 63           ld   h,e
a3bc: ae           xor  (hl)
a3bd: 17           rla
a3be: ae           xor  (hl)
a3bf: 17           rla
a3c0: ae           xor  (hl)
a3c1: 17           rla
a3c2: ae           xor  (hl)
a3c3: 17           rla
a3c4: ae           xor  (hl)
a3c5: 17           rla
a3c6: ae           xor  (hl)
a3c7: 17           rla
a3c8: ae           xor  (hl)
a3c9: 17           rla
a3ca: ae           xor  (hl)
a3cb: 17           rla
a3cc: ae           xor  (hl)
a3cd: 17           rla
a3ce: ae           xor  (hl)
a3cf: 17           rla
a3d0: ae           xor  (hl)
a3d1: 17           rla
a3d2: ae           xor  (hl)
a3d3: 17           rla
a3d4: ae           xor  (hl)
a3d5: 17           rla
a3d6: ae           xor  (hl)
a3d7: 17           rla
a3d8: ae           xor  (hl)
a3d9: 17           rla
a3da: ae           xor  (hl)
a3db: 17           rla
a3dc: ae           xor  (hl)
a3dd: 17           rla
a3de: ae           xor  (hl)
a3df: 17           rla
a3e0: ae           xor  (hl)
a3e1: 17           rla
a3e2: ae           xor  (hl)
a3e3: 17           rla
a3e4: ae           xor  (hl)
a3e5: 17           rla
a3e6: ae           xor  (hl)
a3e7: 17           rla
a3e8: ae           xor  (hl)
a3e9: 03           inc  bc
a3ea: 07           rlca
a3eb: 03           inc  bc
a3ec: c8           ret  z
a3ed: 03           inc  bc
a3ee: c8           ret  z
a3ef: 03           inc  bc
a3f0: c8           ret  z
a3f1: 03           inc  bc
a3f2: c8           ret  z
a3f3: 51           ld   d,c
a3f4: cd 50 cd     call $CD50
a3f7: 52           ld   d,d
a3f8: cd 03 c8     call $C803
a3fb: 03           inc  bc
a3fc: c8           ret  z
a3fd: 03           inc  bc
a3fe: c8           ret  z
a3ff: 51           ld   d,c
a400: cd 50 cd     call $CD50
a403: 4f           ld   c,a
a404: cd 00 c8     call $C800
a407: 43           ld   b,e
a408: cd 43 cd     call $CD43
a40b: 43           ld   b,e
a40c: cd 43 cd     call $CD43
a40f: 4f           ld   c,a
a410: cd 00 c8     call $C800
a413: 00           nop
a414: c8           ret  z
a415: 05           dec  b
a416: 0b           dec  bc
a417: c4 88 c5     call nz,$C588
a41a: 88           adc  a,b
a41b: c5           push bc
a41c: 88           adc  a,b
a41d: c5           push bc
a41e: 88           adc  a,b
a41f: c5           push bc
a420: 88           adc  a,b
a421: c5           push bc
a422: 88           adc  a,b
a423: c5           push bc
a424: 88           adc  a,b
a425: c5           push bc
a426: 88           adc  a,b
a427: c5           push bc
a428: 88           adc  a,b
a429: c5           push bc
a42a: 88           adc  a,b
a42b: c7           rst  $00
a42c: 88           adc  a,b
a42d: c8           ret  z
a42e: 88           adc  a,b
a42f: ab           xor  e
a430: 88           adc  a,b
a431: ec 88 ed     call pe,$ED88
a434: 88           adc  a,b
a435: aa           xor  d
a436: 88           adc  a,b
a437: c8           ret  z
a438: 88           adc  a,b
a439: aa           xor  d
a43a: 88           adc  a,b
a43b: ec 88 ed     call pe,$ED88
a43e: 88           adc  a,b
a43f: aa           xor  d
a440: 88           adc  a,b
a441: c8           ret  z
a442: 88           adc  a,b
a443: c8           ret  z
a444: 88           adc  a,b
a445: ee 88        xor  $88
a447: ea 88 eb     jp   pe,$EB88
a44a: 88           adc  a,b
a44b: ef           rst  $28
a44c: 88           adc  a,b
a44d: c8           ret  z
a44e: 88           adc  a,b
a44f: ee 88        xor  $88
a451: ea 88 eb     jp   pe,$EB88
a454: 88           adc  a,b
a455: ef           rst  $28
a456: 88           adc  a,b
a457: c8           ret  z
a458: 88           adc  a,b
a459: c6 88        add  a,$88
a45b: ab           xor  e
a45c: 88           adc  a,b
a45d: e8           ret  pe
a45e: 88           adc  a,b
a45f: e9           jp   (hl)
a460: 88           adc  a,b
a461: f8           ret  m
a462: 88           adc  a,b
a463: c6 88        add  a,$88
a465: aa           xor  d
a466: 88           adc  a,b
a467: e8           ret  pe
a468: 88           adc  a,b
a469: e9           jp   (hl)
a46a: 88           adc  a,b
a46b: f8           ret  m
a46c: 88           adc  a,b
a46d: c6 88        add  a,$88
a46f: aa           xor  d
a470: 88           adc  a,b
a471: ab           xor  e
a472: 88           adc  a,b
a473: e6 88        and  $88
a475: e7           rst  $20
a476: 88           adc  a,b
a477: aa           xor  d
a478: 88           adc  a,b
a479: ab           xor  e
a47a: 88           adc  a,b
a47b: aa           xor  d
a47c: 88           adc  a,b
a47d: e6 88        and  $88
a47f: e7           rst  $20
a480: 88           adc  a,b
a481: aa           xor  d
a482: 88           adc  a,b
a483: ab           xor  e
a484: 88           adc  a,b
a485: 08           ex   af,af'
a486: 08           ex   af,af'
a487: be           cp   (hl)
a488: 88           adc  a,b
a489: bf           cp   a
a48a: 88           adc  a,b
a48b: ae           xor  (hl)
a48c: 88           adc  a,b
a48d: af           xor  a
a48e: 88           adc  a,b
a48f: ae           xor  (hl)
a490: 88           adc  a,b
a491: af           xor  a
a492: 88           adc  a,b
a493: c2 88 c3     jp   nz,$C388
a496: 88           adc  a,b
a497: bc           cp   h
a498: 88           adc  a,b
a499: bd           cp   l
a49a: 88           adc  a,b
a49b: ac           xor  h
a49c: 88           adc  a,b
a49d: ad           xor  l
a49e: 88           adc  a,b
a49f: ac           xor  h
a4a0: 88           adc  a,b
a4a1: ad           xor  l
a4a2: 88           adc  a,b
a4a3: c0           ret  nz
a4a4: 88           adc  a,b
a4a5: c1           pop  bc
a4a6: 88           adc  a,b
a4a7: b6           or   (hl)
a4a8: 88           adc  a,b
a4a9: b7           or   a
a4aa: 88           adc  a,b
a4ab: ab           xor  e
a4ac: 88           adc  a,b
a4ad: ec 88 ed     call pe,$ED88
a4b0: 88           adc  a,b
a4b1: aa           xor  d
a4b2: 88           adc  a,b
a4b3: b6           or   (hl)
a4b4: 88           adc  a,b
a4b5: b7           or   a
a4b6: 88           adc  a,b
a4b7: b4           or   h
a4b8: 88           adc  a,b
a4b9: b5           or   l
a4ba: 88           adc  a,b
a4bb: ee 88        xor  $88
a4bd: ea 88 eb     jp   pe,$EB88
a4c0: 88           adc  a,b
a4c1: ef           rst  $28
a4c2: 88           adc  a,b
a4c3: b4           or   h
a4c4: 88           adc  a,b
a4c5: b5           or   l
a4c6: 88           adc  a,b
a4c7: b6           or   (hl)
a4c8: 88           adc  a,b
a4c9: b7           or   a
a4ca: 88           adc  a,b
a4cb: ab           xor  e
a4cc: 88           adc  a,b
a4cd: e8           ret  pe
a4ce: 88           adc  a,b
a4cf: e9           jp   (hl)
a4d0: 88           adc  a,b
a4d1: f8           ret  m
a4d2: 88           adc  a,b
a4d3: b6           or   (hl)
a4d4: 88           adc  a,b
a4d5: b7           or   a
a4d6: 88           adc  a,b
a4d7: b4           or   h
a4d8: 88           adc  a,b
a4d9: b5           or   l
a4da: 88           adc  a,b
a4db: ab           xor  e
a4dc: 88           adc  a,b
a4dd: e6 88        and  $88
a4df: e7           rst  $20
a4e0: 88           adc  a,b
a4e1: aa           xor  d
a4e2: 88           adc  a,b
a4e3: b4           or   h
a4e4: 88           adc  a,b
a4e5: b5           or   l
a4e6: 88           adc  a,b
a4e7: b2           or   d
a4e8: 88           adc  a,b
a4e9: b3           or   e
a4ea: 88           adc  a,b
a4eb: ae           xor  (hl)
a4ec: 88           adc  a,b
a4ed: af           xor  a
a4ee: 88           adc  a,b
a4ef: ae           xor  (hl)
a4f0: 88           adc  a,b
a4f1: af           xor  a
a4f2: 88           adc  a,b
a4f3: ba           cp   d
a4f4: 88           adc  a,b
a4f5: bb           cp   e
a4f6: 88           adc  a,b
a4f7: b0           or   b
a4f8: 88           adc  a,b
a4f9: b1           or   c
a4fa: 88           adc  a,b
a4fb: ac           xor  h
a4fc: 88           adc  a,b
a4fd: ad           xor  l
a4fe: 88           adc  a,b
a4ff: ac           xor  h
a500: 88           adc  a,b
a501: ad           xor  l
a502: 88           adc  a,b
a503: b8           cp   b
a504: 88           adc  a,b
a505: b9           cp   c
a506: 88           adc  a,b
a507: 03           inc  bc
a508: 07           rlca
a509: 4d           ld   c,l
a50a: cd 4e cd     call $CD4E
a50d: 03           inc  bc
a50e: c8           ret  z
a50f: 03           inc  bc
a510: c8           ret  z
a511: 03           inc  bc
a512: c8           ret  z
a513: 03           inc  bc
a514: c8           ret  z
a515: 42           ld   b,d
a516: cd 03 c8     call $C803
a519: 03           inc  bc
a51a: c8           ret  z
a51b: 03           inc  bc
a51c: c8           ret  z
a51d: 03           inc  bc
a51e: c8           ret  z
a51f: 03           inc  bc
a520: c8           ret  z
a521: 03           inc  bc
a522: c8           ret  z
a523: 42           ld   b,d
a524: cd 03 c8     call $C803
a527: 03           inc  bc
a528: c8           ret  z
a529: 03           inc  bc
a52a: c8           ret  z
a52b: 03           inc  bc
a52c: c8           ret  z
a52d: 03           inc  bc
a52e: c8           ret  z
a52f: 51           ld   d,c
a530: cd 53 cd     call $CD53
a533: 04           inc  b
a534: 04           inc  b
a535: 5e           ld   e,(hl)
a536: ad           xor  l
a537: 5f           ld   e,a
a538: ad           xor  l
a539: d4 ae d5     call nc,$D5AE
a53c: ae           xor  (hl)
a53d: 5c           ld   e,h
a53e: ad           xor  l
a53f: 5d           ld   e,l
a540: ad           xor  l
a541: d2 ae d3     jp   nc,$D3AE
a544: ae           xor  (hl)
a545: 56           ld   d,(hl)
a546: ad           xor  l
a547: 57           ld   d,a
a548: ad           xor  l
a549: 5a           ld   e,d
a54a: ad           xor  l
a54b: 5b           ld   e,e
a54c: ad           xor  l
a54d: 54           ld   d,h
a54e: ad           xor  l
a54f: 55           ld   d,l
a550: ad           xor  l
a551: 58           ld   e,b
a552: ad           xor  l
a553: 59           ld   e,c
a554: ad           xor  l
a555: 02           ld   (bc),a
a556: 02           ld   (bc),a
a557: d8           ret  c
a558: ae           xor  (hl)
a559: d9           exx
a55a: ae           xor  (hl)
a55b: d6 ae        sub  $AE
a55d: d7           rst  $10
a55e: ae           xor  (hl)
a55f: 04           inc  b
a560: 04           inc  b
a561: 5e           ld   e,(hl)
a562: ed 5f        ld   a,r
a564: ed           db   $ed
a565: d4 ee d5     call nc,$D5EE
a568: ee 5c        xor  $5C
a56a: ed 5d        reti
a56c: ed           db   $ed
a56d: d2 ee d3     jp   nc,$D3EE
a570: ee 56        xor  $56
a572: ed 57        ld   a,i
a574: ed 5a        adc  hl,de
a576: ed 5b ed 54  ld   de,($54ED)
a57a: ed 55        retn
a57c: ed 58        in   e,(c)
a57e: ed 59        out  (c),e
a580: ed           db   $ed
a581: 06 06        ld   b,$06
a583: 9c           sbc  a,h
a584: c9           ret
a585: 9d           sbc  a,l
a586: c9           ret
a587: b4           or   h
a588: c9           ret
a589: b5           or   l
a58a: c9           ret
a58b: b6           or   (hl)
a58c: c9           ret
a58d: b7           or   a
a58e: c9           ret
a58f: 9e           sbc  a,(hl)
a590: c9           ret
a591: 9f           sbc  a,a
a592: c9           ret
a593: b6           or   (hl)
a594: c9           ret
a595: b7           or   a
a596: c9           ret
a597: b4           or   h
a598: c9           ret
a599: b5           or   l
a59a: c9           ret
a59b: 9a           sbc  a,d
a59c: c9           ret
a59d: 9b           sbc  a,e
a59e: c9           ret
a59f: 9e           sbc  a,(hl)
a5a0: c9           ret
a5a1: 9f           sbc  a,a
a5a2: c9           ret
a5a3: b6           or   (hl)
a5a4: c9           ret
a5a5: b7           or   a
a5a6: c9           ret
a5a7: 98           sbc  a,b
a5a8: c9           ret
a5a9: 99           sbc  a,c
a5aa: c9           ret
a5ab: 9c           sbc  a,h
a5ac: c9           ret
a5ad: 9d           sbc  a,l
a5ae: c9           ret
a5af: b4           or   h
a5b0: c9           ret
a5b1: b5           or   l
a5b2: c9           ret
a5b3: b6           or   (hl)
a5b4: c9           ret
a5b5: b7           or   a
a5b6: c9           ret
a5b7: b4           or   h
a5b8: c9           ret
a5b9: b5           or   l
a5ba: c9           ret
a5bb: 9a           sbc  a,d
a5bc: c9           ret
a5bd: 9b           sbc  a,e
a5be: c9           ret
a5bf: b4           or   h
a5c0: c9           ret
a5c1: b5           or   l
a5c2: c9           ret
a5c3: b6           or   (hl)
a5c4: c9           ret
a5c5: b7           or   a
a5c6: c9           ret
a5c7: 98           sbc  a,b
a5c8: c9           ret
a5c9: 99           sbc  a,c
a5ca: c9           ret
a5cb: 02           ld   (bc),a
a5cc: 02           ld   (bc),a
a5cd: b2           or   d
a5ce: c9           ret
a5cf: b3           or   e
a5d0: c9           ret
a5d1: b0           or   b
a5d2: c9           ret
a5d3: b1           or   c
a5d4: c9           ret
a5d5: 08           ex   af,af'
a5d6: 01 94 c9     ld   bc,$C994
a5d9: e0           ret  po
a5da: bd           cp   l
a5db: ca bd da     jp   z,$DABD
a5de: b9           cp   c
a5df: d8           ret  c
a5e0: b9           cp   c
a5e1: d6 b9        sub  $B9
a5e3: 22 b8 20     ld   ($20B8),hl
a5e6: b8           cp   b
a5e7: 08           ex   af,af'
a5e8: 01 94 c9     ld   bc,$C994
a5eb: 0a           ld   a,(bc)
a5ec: b8           cp   b
a5ed: 0a           ld   a,(bc)
a5ee: b8           cp   b
a5ef: 0a           ld   a,(bc)
a5f0: b8           cp   b
a5f1: c9           ret
a5f2: bd           cp   l
a5f3: e8           ret  pe
a5f4: bd           cp   l
a5f5: e7           rst  $20
a5f6: bd           cp   l
a5f7: e2 b9 02     jp   po,$02B9
a5fa: 08           ex   af,af'
a5fb: bb           cp   e
a5fc: c9           ret
a5fd: 93           sub  e
a5fe: c9           ret
a5ff: 92           sub  d
a600: c9           ret
a601: 93           sub  e
a602: c9           ret
a603: 92           sub  d
a604: c9           ret
a605: 93           sub  e
a606: c9           ret
a607: 92           sub  d
a608: c9           ret
a609: 93           sub  e
a60a: c9           ret
a60b: 90           sub  b
a60c: c9           ret
a60d: 91           sub  c
a60e: c9           ret
a60f: 90           sub  b
a610: c9           ret
a611: 91           sub  c
a612: c9           ret
a613: 90           sub  b
a614: c9           ret
a615: 91           sub  c
a616: c9           ret
a617: 90           sub  b
a618: c9           ret
a619: 91           sub  c
a61a: c9           ret
a61b: 06 08        ld   b,$08
a61d: b9           cp   c
a61e: c9           ret
a61f: ae           xor  (hl)
a620: c9           ret
a621: af           xor  a
a622: c9           ret
a623: ac           xor  h
a624: c9           ret
a625: ad           xor  l
a626: c9           ret
a627: ac           xor  h
a628: c9           ret
a629: ad           xor  l
a62a: c9           ret
a62b: ac           xor  h
a62c: c9           ret
a62d: b8           cp   b
a62e: c9           ret
a62f: ad           xor  l
a630: c9           ret
a631: ac           xor  h
a632: c9           ret
a633: ad           xor  l
a634: c9           ret
a635: ac           xor  h
a636: c9           ret
a637: ad           xor  l
a638: c9           ret
a639: ae           xor  (hl)
a63a: c9           ret
a63b: af           xor  a
a63c: c9           ret
a63d: b9           cp   c
a63e: c9           ret
a63f: ac           xor  h
a640: c9           ret
a641: ad           xor  l
a642: c9           ret
a643: ac           xor  h
a644: c9           ret
a645: ad           xor  l
a646: c9           ret
a647: ac           xor  h
a648: c9           ret
a649: ad           xor  l
a64a: c9           ret
a64b: ac           xor  h
a64c: c9           ret
a64d: b8           cp   b
a64e: c9           ret
a64f: ad           xor  l
a650: c9           ret
a651: ac           xor  h
a652: c9           ret
a653: ad           xor  l
a654: c9           ret
a655: ac           xor  h
a656: c9           ret
a657: ad           xor  l
a658: c9           ret
a659: ac           xor  h
a65a: c9           ret
a65b: ad           xor  l
a65c: c9           ret
a65d: b9           cp   c
a65e: c9           ret
a65f: ac           xor  h
a660: c9           ret
a661: ad           xor  l
a662: c9           ret
a663: ae           xor  (hl)
a664: c9           ret
a665: af           xor  a
a666: c9           ret
a667: ac           xor  h
a668: c9           ret
a669: ad           xor  l
a66a: c9           ret
a66b: ac           xor  h
a66c: c9           ret
a66d: b8           cp   b
a66e: c9           ret
a66f: ad           xor  l
a670: c9           ret
a671: ac           xor  h
a672: c9           ret
a673: ad           xor  l
a674: c9           ret
a675: ac           xor  h
a676: c9           ret
a677: ad           xor  l
a678: c9           ret
a679: ac           xor  h
a67a: c9           ret
a67b: ad           xor  l
a67c: c9           ret
a67d: 09           add  hl,bc
a67e: 01 00 a8     ld   bc,$A800
a681: 00           nop
a682: a8           xor  b
a683: 00           nop
a684: a8           xor  b
a685: 00           nop
a686: a8           xor  b
a687: 00           nop
a688: a8           xor  b
a689: 00           nop
a68a: a8           xor  b
a68b: 00           nop
a68c: a8           xor  b
a68d: 00           nop
a68e: a8           xor  b
a68f: 00           nop
a690: a8           xor  b
a691: 04           inc  b
a692: 06 94        ld   b,$94
a694: c9           ret
a695: a4           and  h
a696: c9           ret
a697: 92           sub  d
a698: c9           ret
a699: 93           sub  e
a69a: c9           ret
a69b: 91           sub  c
a69c: c9           ret
a69d: a5           and  l
a69e: c9           ret
a69f: 95           sub  l
a6a0: c9           ret
a6a1: a0           and  b
a6a2: c9           ret
a6a3: 90           sub  b
a6a4: c9           ret
a6a5: 91           sub  c
a6a6: c9           ret
a6a7: 93           sub  e
a6a8: c9           ret
a6a9: a5           and  l
a6aa: c9           ret
a6ab: 94           sub  h
a6ac: c9           ret
a6ad: a4           and  h
a6ae: c9           ret
a6af: 92           sub  d
a6b0: c9           ret
a6b1: 93           sub  e
a6b2: c9           ret
a6b3: 92           sub  d
a6b4: c9           ret
a6b5: a5           and  l
a6b6: c9           ret
a6b7: 94           sub  h
a6b8: c9           ret
a6b9: a0           and  b
a6ba: c9           ret
a6bb: 90           sub  b
a6bc: c9           ret
a6bd: 91           sub  c
a6be: c9           ret
a6bf: 90           sub  b
a6c0: c9           ret
a6c1: 95           sub  l
a6c2: c9           ret
a6c3: 0b           dec  bc
a6c4: 05           dec  b
a6c5: 97           sub  a
a6c6: c9           ret
a6c7: a2           and  d
a6c8: c9           ret
a6c9: a3           and  e
a6ca: c9           ret
a6cb: 90           sub  b
a6cc: c9           ret
a6cd: 91           sub  c
a6ce: c9           ret
a6cf: 94           sub  h
a6d0: c9           ret
a6d1: a0           and  b
a6d2: c9           ret
a6d3: a1           and  c
a6d4: c9           ret
a6d5: 92           sub  d
a6d6: c9           ret
a6d7: 93           sub  e
a6d8: c9           ret
a6d9: 94           sub  h
a6da: c9           ret
a6db: a4           and  h
a6dc: c9           ret
a6dd: 92           sub  d
a6de: c9           ret
a6df: 93           sub  e
a6e0: c9           ret
a6e1: 91           sub  c
a6e2: c9           ret
a6e3: 94           sub  h
a6e4: c9           ret
a6e5: a0           and  b
a6e6: c9           ret
a6e7: a6           and  (hl)
a6e8: c9           ret
a6e9: a7           and  a
a6ea: c9           ret
a6eb: 93           sub  e
a6ec: c9           ret
a6ed: 94           sub  h
a6ee: c9           ret
a6ef: a4           and  h
a6f0: c9           ret
a6f1: 92           sub  d
a6f2: c9           ret
a6f3: 93           sub  e
a6f4: c9           ret
a6f5: 92           sub  d
a6f6: c9           ret
a6f7: 94           sub  h
a6f8: c9           ret
a6f9: a0           and  b
a6fa: c9           ret
a6fb: 90           sub  b
a6fc: c9           ret
a6fd: 91           sub  c
a6fe: c9           ret
a6ff: 90           sub  b
a700: c9           ret
a701: 95           sub  l
a702: c9           ret
a703: a4           and  h
a704: c9           ret
a705: 92           sub  d
a706: c9           ret
a707: 93           sub  e
a708: c9           ret
a709: a6           and  (hl)
a70a: c9           ret
a70b: 94           sub  h
a70c: c9           ret
a70d: a0           and  b
a70e: c9           ret
a70f: 90           sub  b
a710: c9           ret
a711: 91           sub  c
a712: c9           ret
a713: 93           sub  e
a714: c9           ret
a715: 94           sub  h
a716: c9           ret
a717: a4           and  h
a718: c9           ret
a719: 92           sub  d
a71a: c9           ret
a71b: 93           sub  e
a71c: c9           ret
a71d: 92           sub  d
a71e: c9           ret
a71f: 94           sub  h
a720: c9           ret
a721: a0           and  b
a722: c9           ret
a723: 90           sub  b
a724: c9           ret
a725: 91           sub  c
a726: c9           ret
a727: 90           sub  b
a728: c9           ret
a729: 94           sub  h
a72a: c9           ret
a72b: a4           and  h
a72c: c9           ret
a72d: 92           sub  d
a72e: c9           ret
a72f: 93           sub  e
a730: c9           ret
a731: 91           sub  c
a732: c9           ret
a733: 01 06 cb     ld   bc,$CB06
a736: a9           xor  c
a737: cc a9 00     call z,$00A9
a73a: a8           xor  b
a73b: 00           nop
a73c: a8           xor  b
a73d: 00           nop
a73e: a8           xor  b
a73f: cd a9 01     call $01A9
a742: 04           inc  b
a743: cb bd        res  7,l
a745: c9           ret
a746: bd           cp   l
a747: c9           ret
a748: bd           cp   l
a749: c9           ret
a74a: bd           cp   l
a74b: 03           inc  bc
a74c: 06 e5        ld   b,$E5
a74e: ce e5        adc  a,$E5
a750: ce e5        adc  a,$E5
a752: ce e5        adc  a,$E5
a754: ce e5        adc  a,$E5
a756: ce e5        adc  a,$E5
a758: ce e6        adc  a,$E6
a75a: ce e6        adc  a,$E6
a75c: ce e6        adc  a,$E6
a75e: ce e6        adc  a,$E6
a760: ce e6        adc  a,$E6
a762: ce e6        adc  a,$E6
a764: ce e4        adc  a,$E4
a766: ce e4        adc  a,$E4
a768: ce e4        adc  a,$E4
a76a: ce e4        adc  a,$E4
a76c: ce e4        adc  a,$E4
a76e: ce e4        adc  a,$E4
a770: ce 0a        adc  a,$0A
a772: 01 cd a8     ld   bc,$A8CD
a775: cc a8 cf     call z,$CFA8
a778: a8           xor  b
a779: ce a8        adc  a,$A8
a77b: cd a8 cc     call $CCA8
a77e: a8           xor  b
a77f: cf           rst  $08
a780: a8           xor  b
a781: ce a8        adc  a,$A8
a783: cd a8 cc     call $CCA8
a786: a8           xor  b
a787: d3 00        out  ($00),a
a789: d3 01        out  ($01),a
a78b: d3 0e        out  ($0E),a
a78d: d3 0f        out  ($0F),a
a78f: d3 04        out  ($04),a
a791: d3 03        out  ($03),a
a793: 01 00 10     ld   bc,$1000
a796: 21 00 c0     ld   hl,$C000
a799: 3e ff        ld   a,$FF
a79b: 77           ld   (hl),a
a79c: 96           sub  (hl)
a79d: 20 11        jr   nz,$A7B0
a79f: 77           ld   (hl),a
a7a0: 96           sub  (hl)
a7a1: 20 0d        jr   nz,$A7B0
a7a3: 23           inc  hl
a7a4: 0b           dec  bc
a7a5: 79           ld   a,c
a7a6: b0           or   b
a7a7: 20 f0        jr   nz,$A799
a7a9: 21 01 c8     ld   hl,$C801
a7ac: 36 aa        ld   (hl),$AA
a7ae: 18 76        jr   $A826
a7b0: eb           ex   de,hl
a7b1: fd 21 63 a8  ld   iy,$A863
a7b5: 21 10 f2     ld   hl,$F210
a7b8: dd 21 be a7  ld   ix,$A7BE
a7bc: 18 25        jr   $A7E3
a7be: 21 50 f5     ld   hl,$F550
a7c1: 01 c0 ff     ld   bc,$FFC0
a7c4: 7b           ld   a,e
a7c5: e6 0f        and  $0F
a7c7: 77           ld   (hl),a
a7c8: 09           add  hl,bc
a7c9: 7b           ld   a,e
a7ca: 0f           rrca
a7cb: 0f           rrca
a7cc: 0f           rrca
a7cd: 0f           rrca
a7ce: e6 0f        and  $0F
a7d0: 77           ld   (hl),a
a7d1: 09           add  hl,bc
a7d2: 7a           ld   a,d
a7d3: e6 0f        and  $0F
a7d5: 77           ld   (hl),a
a7d6: 09           add  hl,bc
a7d7: 7a           ld   a,d
a7d8: 0f           rrca
a7d9: 0f           rrca
a7da: 0f           rrca
a7db: 0f           rrca
a7dc: e6 0f        and  $0F
a7de: 77           ld   (hl),a
a7df: d3 05        out  ($05),a
a7e1: 18 fe        jr   $A7E1
a7e3: d9           exx
a7e4: 21 00 d0     ld   hl,$D000
a7e7: 11 01 d0     ld   de,$D001
a7ea: 01 ff 07     ld   bc,$07FF
a7ed: 36 00        ld   (hl),$00
a7ef: ed b0        ldir
a7f1: 23           inc  hl
a7f2: 13           inc  de
a7f3: 01 ff 07     ld   bc,$07FF
a7f6: 36 08        ld   (hl),$08
a7f8: ed b0        ldir
a7fa: 21 00 f0     ld   hl,$F000
a7fd: 11 01 f0     ld   de,$F001
a800: 01 ff 07     ld   bc,$07FF
a803: 36 2d        ld   (hl),$2D
a805: ed b0        ldir
a807: 23           inc  hl
a808: 13           inc  de
a809: 11 01 f8     ld   de,$F801
a80c: 01 ff 07     ld   bc,$07FF
a80f: 36 60        ld   (hl),$60
a811: ed b0        ldir
a813: d9           exx
a814: 01 40 00     ld   bc,$0040
a817: fd 7e 00     ld   a,(iy+$00)
a81a: fe ff        cp   $FF
a81c: 28 06        jr   z,$A824
a81e: 77           ld   (hl),a
a81f: 09           add  hl,bc
a820: fd 23        inc  iy
a822: 18 f3        jr   $A817
a824: dd e9        jp   (ix)
a826: af           xor  a
a827: 6f           ld   l,a
a828: 67           ld   h,a
a829: 11 77 a8     ld   de,$A877
a82c: 06 03        ld   b,$03
a82e: 86           add  a,(hl)
a82f: 23           inc  hl
a830: 4f           ld   c,a
a831: 7c           ld   a,h
a832: e6 3f        and  $3F
a834: b5           or   l
a835: 79           ld   a,c
a836: 20 f6        jr   nz,$A82E
a838: 1a           ld   a,(de)
a839: b9           cp   c
a83a: 20 0d        jr   nz,$A849
a83c: 13           inc  de
a83d: 10 ef        djnz $A82E
a83f: 3a 00 c8     ld   a,($C800)
a842: fe ff        cp   $FF
a844: ca 40 02     jp   z,$0240
a847: 18 03        jr   $A84C
a849: 3e 03        ld   a,$03
a84b: 90           sub  b
a84c: 57           ld   d,a
a84d: fd 21 6d a8  ld   iy,$A86D
a851: 21 50 f2     ld   hl,$F250
a854: dd 21 5b a8  ld   ix,$A85B
a858: c3 e3 a7     jp   $A7E3
a85b: 21 d0 f4     ld   hl,$F4D0
a85e: 72           ld   (hl),d
a85f: d3 05        out  ($05),a
a861: 18 fe        jr   $A861
a863: 1b           dec  de
a864: 0a           ld   a,(bc)
a865: 16 2d        ld   d,$2D
a867: 0c           inc  c
a868: 11 0e 0c     ld   de,$0C0E
a86b: 14           inc  d
a86c: ff           rst  $38
a86d: 1b           dec  de
a86e: 18 16        jr   $A886
a870: 2d           dec  l
a871: 0c           inc  c
a872: 11 0e 0c     ld   de,$0C0E
a875: 14           inc  d
a876: ff           rst  $38
a877: 58           ld   e,b
a878: d7           rst  $10
a879: b8           cp   b
a87a: 48           ld   c,b
a87b: 49           ld   c,c
a87c: 81           add  a,c
a87d: 70           ld   (hl),b
a87e: 80           add  a,b
a87f: 93           sub  e
a880: 6b           ld   l,e
a881: 8b           adc  a,e
a882: 3f           ccf
a883: ef           rst  $28
a884: 2f           cpl
a885: bd           cp   l
a886: 7f           ld   a,a
a887: f5           push af
a888: 09           add  hl,bc
a889: 30 21        jr   nc,$A8AC
a88b: 10 63        djnz $A8F0
a88d: a3           and  e
a88e: 2c           inc  l
a88f: 88           adc  a,b
a890: bd           cp   l
a891: ee ff        xor  $FF
a893: f7           rst  $30
a894: 5e           ld   e,(hl)
a895: f6 7f        or   $7F
a897: bd           cp   l
a898: 38 b8        jr   c,$A852
a89a: 06 00        ld   b,$00
a89c: 50           ld   d,b
a89d: 80           add  a,b
a89e: 22 80 6b     ld   ($6B80),hl
a8a1: fb           ei
a8a2: bd           cp   l
a8a3: 3e fd        ld   a,$FD
a8a5: e5           push hl
a8a6: fd           db   $fd
a8a7: ff           rst  $38
a8a8: 99           sbc  a,c
a8a9: c9           ret
a8aa: 00           nop
a8ab: c8           ret  z
a8ac: 20 10        jr   nz,$A8BE
a8ae: 09           add  hl,bc
a8af: a0           and  b
a8b0: 5f           ld   e,a
a8b1: ad           xor  l
a8b2: fd           db   $fd
a8b3: ff           rst  $38
a8b4: ff           rst  $38
a8b5: 7d           ld   a,l
a8b6: 7f           ld   a,a
a8b7: 77           ld   (hl),a
a8b8: 4e           ld   c,(hl)
a8b9: 00           nop
a8ba: 08           ex   af,af'
a8bb: 84           add  a,h
a8bc: 02           ld   (bc),a
a8bd: b0           or   b
a8be: 00           nop
a8bf: 11 9e bf     ld   de,$BF9E
a8c2: df           rst  $18
a8c3: fe eb        cp   $EB
a8c5: fd           db   $fd
a8c6: f6 ff        or   $FF
a8c8: 45           ld   b,l
a8c9: 59           ld   e,c
a8ca: 82           add  a,d
a8cb: 2e 81        ld   l,$81
a8cd: 1c           inc  e
a8ce: 12           ld   (de),a
a8cf: 04           inc  b
a8d0: ff           rst  $38
a8d1: da cb fd     jp   c,$FDCB
a8d4: cf           rst  $08
a8d5: fe 2d        cp   $2D
a8d7: fd           db   $fd
a8d8: 06 01        ld   b,$01
a8da: 04           inc  b
a8db: 60           ld   h,b
a8dc: 04           inc  b
a8dd: 20 00        jr   nz,$A8DF
a8df: 19           add  hl,de
a8e0: b7           or   a
a8e1: 77           ld   (hl),a
a8e2: 3f           ccf
a8e3: 3f           ccf
a8e4: 7f           ld   a,a
a8e5: b9           cp   c
a8e6: 3f           ccf
a8e7: 7b           ld   a,e
a8e8: 00           nop
a8e9: 09           add  hl,bc
a8ea: 09           add  hl,bc
a8eb: 00           nop
a8ec: 01 c1 00     ld   bc,$00C1
a8ef: 10 ff        djnz $A8F0
a8f1: df           rst  $18
a8f2: bd           cp   l
a8f3: e7           rst  $20
a8f4: bb           cp   e
a8f5: bd           cp   l
a8f6: e5           push hl
a8f7: 7f           ld   a,a
a8f8: 20 34        jr   nz,$A92E
a8fa: a0           and  b
a8fb: 8c           adc  a,h
a8fc: b4           or   h
a8fd: b0           or   b
a8fe: 10 0d        djnz $A90D
a900: 24           inc  h
a901: 81           add  a,c
a902: 81           add  a,c
a903: 72           ld   (hl),d
a904: 1c           inc  e
a905: 16 c4        ld   d,$C4
a907: 56           ld   d,(hl)
a908: 6f           ld   l,a
a909: ed           db   $ed
a90a: e7           rst  $20
a90b: de de        sbc  a,$DE
a90d: 3f           ccf
a90e: fe ef        cp   $EF
a910: 0a           ld   a,(bc)
a911: 44           ld   b,h
a912: 09           add  hl,bc
a913: 12           ld   (de),a
a914: 42           ld   b,d
a915: 21 82 10     ld   hl,$1082
a918: fa ff 77     jp   m,$77FF
a91b: be           cp   (hl)
a91c: 6b           ld   l,e
a91d: bd           cp   l
a91e: d9           exx
a91f: ff           rst  $38
a920: 10 28        djnz $A94A
a922: 02           ld   (bc),a
a923: 40           ld   b,b
a924: 45           ld   b,l
a925: 8c           adc  a,h
a926: 62           ld   h,d
a927: 1d           dec  e
a928: ff           rst  $38
a929: ef           rst  $28
a92a: 7f           ld   a,a
a92b: de f7        sbc  a,$F7
a92d: e9           jp   (hl)
a92e: 5b           ld   e,e
a92f: bf           cp   a
a930: 04           inc  b
a931: 91           sub  c
a932: 15           dec  d
a933: 50           ld   d,b
a934: 01 42 bb     ld   bc,$BB42
a937: 54           ld   d,h
a938: 37           scf
a939: fb           ei
a93a: bc           cp   h
a93b: df           rst  $18
a93c: 77           ld   (hl),a
a93d: f5           push af
a93e: 8a           adc  a,d
a93f: af           xor  a
a940: 10 31        djnz $A973
a942: 00           nop
a943: 0a           ld   a,(bc)
a944: 03           inc  bc
a945: 58           ld   e,b
a946: 0e 8d        ld   c,$8D
a948: 5b           ld   e,e
a949: ff           rst  $38
a94a: 1f           rra
a94b: ff           rst  $38
a94c: 5d           ld   e,l
a94d: 75           ld   (hl),l
a94e: 3e ee        ld   a,$EE
a950: 0d           dec  c
a951: 68           ld   l,b
a952: 00           nop
a953: 20 0b        jr   nz,$A960
a955: 40           ld   b,b
a956: 00           nop
a957: 01 1f ff     ld   bc,$FF1F
a95a: df           rst  $18
a95b: 77           ld   (hl),a
a95c: 4f           ld   c,a
a95d: ff           rst  $38
a95e: b7           or   a
a95f: fe 0c        cp   $0C
a961: 08           ex   af,af'
a962: 2a 5a 40     ld   hl,($405A)
a965: 80           add  a,b
a966: 08           ex   af,af'
a967: 0c           inc  c
a968: 1f           rra
a969: db 3f        in   a,($3F)
a96b: fb           ei
a96c: bf           cp   a
a96d: 5b           ld   e,e
a96e: de ff        sbc  a,$FF
a970: 00           nop
a971: 90           sub  b
a972: 0a           ld   a,(bc)
a973: 10 85        djnz $A8FA
a975: 01 81 13     ld   bc,$1381
a978: ff           rst  $38
a979: 6f           ld   l,a
a97a: af           xor  a
a97b: af           xor  a
a97c: 6f           ld   l,a
a97d: df           rst  $18
a97e: b7           or   a
a97f: ef           rst  $28
a980: 25           dec  h
a981: b0           or   b
a982: 6a           ld   l,d
a983: 84           add  a,h
a984: a0           and  b
a985: 20 6e        jr   nz,$A9F5
a987: 41           ld   b,c
a988: de b7        sbc  a,$B7
a98a: 63           ld   h,e
a98b: f3           di
a98c: df           rst  $18
a98d: f8           ret  m
a98e: f3           di
a98f: df           rst  $18
a990: 08           ex   af,af'
a991: 20 02        jr   nz,$A995
a993: 01 61 d0     ld   bc,$D061
a996: 1a           ld   a,(de)
a997: 00           nop
a998: d3 fb        out  ($FB),a
a99a: ef           rst  $28
a99b: fb           ei
a99c: 96           sub  (hl)
a99d: 7e           ld   a,(hl)
a99e: a0           and  b
a99f: d7           rst  $10
a9a0: dd           db   $dd
a9a1: 81           add  a,c
a9a2: 00           nop
a9a3: 04           inc  b
a9a4: 07           rlca
a9a5: 30 04        jr   nc,$A9AB
a9a7: 03           inc  bc
a9a8: d7           rst  $10
a9a9: f5           push af
a9aa: a9           xor  c
a9ab: df           rst  $18
a9ac: cf           rst  $08
a9ad: 52           ld   d,d
a9ae: f6 ff        or   $FF
a9b0: 05           dec  b
a9b1: 06 41        ld   b,$41
a9b3: 42           ld   b,d
a9b4: 08           ex   af,af'
a9b5: 04           inc  b
a9b6: 20 84        jr   nz,$A93C
a9b8: ff           rst  $38
a9b9: eb           ex   de,hl
a9ba: dd           db   $dd
a9bb: f7           rst  $30
a9bc: df           rst  $18
a9bd: 6e           ld   l,(hl)
a9be: f6 ff        or   $FF
a9c0: 8d           adc  a,l
a9c1: 01 04 c0     ld   bc,$C004
a9c4: 44           ld   b,h
a9c5: 01 00 93     ld   bc,$9300
a9c8: 7f           ld   a,a
a9c9: ff           rst  $38
a9ca: fd           db   $fd
a9cb: ff           rst  $38
a9cc: d7           rst  $10
a9cd: 7d           ld   a,l
a9ce: ef           rst  $28
a9cf: ed           db   $ed
a9d0: 08           ex   af,af'
a9d1: a4           and  h
a9d2: 01 a2 00     ld   bc,$00A2
a9d5: 06 28        ld   b,$28
a9d7: 28 be        jr   z,$A997
a9d9: be           cp   (hl)
a9da: 9f           sbc  a,a
a9db: fd           db   $fd
a9dc: bf           cp   a
a9dd: f3           di
a9de: fe ff        cp   $FF
a9e0: 57           ld   d,a
a9e1: 85           add  a,l
a9e2: 41           ld   b,c
a9e3: 02           ld   (bc),a
a9e4: 02           ld   (bc),a
a9e5: 55           ld   d,l
a9e6: 01 10 f9     ld   bc,$F910
a9e9: b1           or   c
a9ea: 5f           ld   e,a
a9eb: de fb        sbc  a,$FB
a9ed: bf           cp   a
a9ee: bf           cp   a
a9ef: af           xor  a
a9f0: 13           inc  de
a9f1: 06 00        ld   b,$00
a9f3: 30 04        jr   nc,$A9F9
a9f5: 5d           ld   e,l
a9f6: 05           dec  b
a9f7: 00           nop
a9f8: 7b           ld   a,e
a9f9: 38 fb        jr   c,$A9F6
a9fb: f7           rst  $30
a9fc: ff           rst  $38
a9fd: dd           db   $dd
a9fe: ef           rst  $28
a9ff: ef           rst  $28
aa00: bf           cp   a
aa01: eb           ex   de,hl
aa02: eb           ex   de,hl
aa03: ff           rst  $38
aa04: 9f           sbc  a,a
aa05: f5           push af
aa06: bf           cp   a
aa07: ef           rst  $28
aa08: 01 84 08     ld   bc,$0884
aa0b: 09           add  hl,bc
aa0c: 11 c0 41     ld   de,$41C0
aa0f: e0           ret  po
aa10: fe 34        cp   $34
aa12: 37           scf
aa13: fd           db   $fd
aa14: 7f           ld   a,a
aa15: f9           ld   sp,hl
aa16: bf           cp   a
aa17: ff           rst  $38
aa18: 88           adc  a,b
aa19: 07           rlca
aa1a: 02           ld   (bc),a
aa1b: 30 02        jr   nc,$AA1F
aa1d: 80           add  a,b
aa1e: 14           inc  d
aa1f: 80           add  a,b
aa20: de ff        sbc  a,$FF
aa22: ff           rst  $38
aa23: fe e7        cp   $E7
aa25: db ef        in   a,($EF)
aa27: ff           rst  $38
aa28: 0d           dec  c
aa29: e5           push hl
aa2a: c8           ret  z
aa2b: 20 2b        jr   nz,$AA58
aa2d: c0           ret  nz
aa2e: 08           ex   af,af'
aa2f: 06 7f        ld   b,$7F
aa31: fe 64        cp   $64
aa33: ff           rst  $38
aa34: af           xor  a
aa35: af           xor  a
aa36: df           rst  $18
aa37: ff           rst  $38
aa38: 08           ex   af,af'
aa39: 42           ld   b,d
aa3a: 02           ld   (bc),a
aa3b: 02           ld   (bc),a
aa3c: 4c           ld   c,h
aa3d: 03           inc  bc
aa3e: 4d           ld   c,l
aa3f: 80           add  a,b
aa40: 9b           sbc  a,e
aa41: 79           ld   a,c
aa42: 9d           sbc  a,l
aa43: ff           rst  $38
aa44: 3b           dec  sp
aa45: ff           rst  $38
aa46: 6d           ld   l,l
aa47: ff           rst  $38
aa48: 0d           dec  c
aa49: b8           cp   b
aa4a: 00           nop
aa4b: 11 0e 20     ld   de,$200E
aa4e: 0a           ld   a,(bc)
aa4f: 98           sbc  a,b
aa50: ff           rst  $38
aa51: ff           rst  $38
aa52: 82           add  a,d
aa53: 7f           ld   a,a
aa54: ef           rst  $28
aa55: f2 7d ef     jp   p,$EF7D
aa58: 01 6c 59     ld   bc,$596C
aa5b: 80           add  a,b
aa5c: 04           inc  b
aa5d: a0           and  b
aa5e: 3c           inc  a
aa5f: 22 37 f7     ld   ($F737),hl
aa62: 7f           ld   a,a
aa63: ff           rst  $38
aa64: bf           cp   a
aa65: ff           rst  $38
aa66: d7           rst  $10
aa67: d2 48 80     jp   nc,$8048
aa6a: 44           ld   b,h
aa6b: 88           adc  a,b
aa6c: 0d           dec  c
aa6d: 80           add  a,b
aa6e: 28 28        jr   z,$AA98
aa70: 7f           ld   a,a
aa71: ec bb fa     call pe,$FABB
aa74: 7f           ld   a,a
aa75: fe e7        cp   $E7
aa77: ff           rst  $38
aa78: 13           inc  de
aa79: 10 13        djnz $AA8E
aa7b: 80           add  a,b
aa7c: 8a           adc  a,d
aa7d: 40           ld   b,b
aa7e: 00           nop
aa7f: 22 ef fc     ld   ($FCEF),hl
aa82: fd           db   $fd
aa83: fe 6e        cp   $6E
aa85: d7           rst  $10
aa86: 2a 5e 0c     ld   hl,($0C5E)
aa89: d0           ret  nc
aa8a: 08           ex   af,af'
aa8b: 20 10        jr   nz,$AA9D
aa8d: 10 01        djnz $AA90
aa8f: 00           nop
aa90: ff           rst  $38
aa91: df           rst  $18
aa92: ff           rst  $38
aa93: 77           ld   (hl),a
aa94: 7f           ld   a,a
aa95: 5b           ld   e,e
aa96: 7d           ld   a,l
aa97: ff           rst  $38
aa98: 07           rlca
aa99: 69           ld   l,c
aa9a: 07           rlca
aa9b: 40           ld   b,b
aa9c: 86           add  a,(hl)
aa9d: c0           ret  nz
aa9e: 80           add  a,b
aa9f: 68           ld   l,b
aaa0: bf           cp   a
aaa1: ff           rst  $38
aaa2: fb           ei
aaa3: fe fe        cp   $FE
aaa5: e3           ex   (sp),hl
aaa6: ff           rst  $38
aaa7: 77           ld   (hl),a
aaa8: 2d           dec  l
aaa9: 20 02        jr   nz,$AAAD
aaab: c0           ret  nz
aaac: 08           ex   af,af'
aaad: 40           ld   b,b
aaae: 0a           ld   a,(bc)
aaaf: 08           ex   af,af'
aab0: fb           ei
aab1: f7           rst  $30
aab2: df           rst  $18
aab3: d7           rst  $10
aab4: fb           ei
aab5: 43           ld   b,e
aab6: 75           ld   (hl),l
aab7: f7           rst  $30
aab8: 15           dec  d
aab9: 70           ld   (hl),b
aaba: 44           ld   b,h
aabb: 00           nop
aabc: 00           nop
aabd: 90           sub  b
aabe: 0a           ld   a,(bc)
aabf: 10 6f        djnz $AB30
aac1: f8           ret  m
aac2: bf           cp   a
aac3: fd           db   $fd
aac4: ff           rst  $38
aac5: fa 5e f9     jp   m,$F95E
aac8: 4c           ld   c,h
aac9: c0           ret  nz
aaca: 26 60        ld   h,$60
aacc: b5           or   l
aacd: c6 03        add  a,$03
aacf: 2a 7f a9     ld   hl,($A97F)
aad2: ff           rst  $38
aad3: ef           rst  $28
aad4: 5c           ld   e,h
aad5: fe 57        cp   $57
aad7: 9b           sbc  a,e
aad8: 19           add  hl,de
aad9: a4           and  h
aada: 81           add  a,c
aadb: 98           sbc  a,b
aadc: 82           add  a,d
aadd: 00           nop
aade: 01 60 af     ld   bc,$AF60
aae1: 7f           ld   a,a
aae2: eb           ex   de,hl
aae3: f6 cf        or   $CF
aae5: ff           rst  $38
aae6: 4f           ld   c,a
aae7: f3           di
aae8: 01 20 04     ld   bc,$0420
aaeb: 01 44 e0     ld   bc,$E044
aaee: 44           ld   b,h
aaef: 20 fc        jr   nz,$AAED
aaf1: f1           pop  af
aaf2: dc ff fb     call c,$FBFF
aaf5: b3           or   e
aaf6: fd           db   $fd
aaf7: f2 01 11     jp   p,$1101
aafa: 01 64 08     ld   bc,$0864
aafd: e0           ret  po
aafe: 00           nop
aaff: 32 81 40     ld   ($4081),a
ab02: 00           nop
ab03: d2 10 88     jp   nc,$8810
ab06: 0c           inc  c
ab07: 10 9f        djnz $AAA8
ab09: dd           db   $dd
ab0a: fb           ei
ab0b: f9           ld   sp,hl
ab0c: 1f           rra
ab0d: f5           push af
ab0e: ef           rst  $28
ab0f: de 08        sbc  a,$08
ab11: 34           inc  (hl)
ab12: 00           nop
ab13: a8           xor  b
ab14: 20 f2        jr   nz,$AB08
ab16: 14           inc  d
ab17: 00           nop
ab18: 3b           dec  sp
ab19: 69           ld   l,c
ab1a: ae           xor  (hl)
ab1b: 77           ld   (hl),a
ab1c: df           rst  $18
ab1d: c9           ret
ab1e: 69           ld   l,c
ab1f: eb           ex   de,hl
ab20: 0a           ld   a,(bc)
ab21: 58           ld   e,b
ab22: d3 90        out  ($90),a
ab24: 08           ex   af,af'
ab25: c0           ret  nz
ab26: 01 00 cf     ld   bc,$CF00
ab29: fd           db   $fd
ab2a: bf           cp   a
ab2b: fb           ei
ab2c: 7f           ld   a,a
ab2d: f6 5f        or   $5F
ab2f: ff           rst  $38
ab30: 23           inc  hl
ab31: 00           nop
ab32: 48           ld   c,b
ab33: 00           nop
ab34: 00           nop
ab35: 00           nop
ab36: 06 75        ld   b,$75
ab38: df           rst  $18
ab39: 79           ld   a,c
ab3a: ff           rst  $38
ab3b: 7d           ld   a,l
ab3c: af           xor  a
ab3d: 79           ld   a,c
ab3e: 7a           ld   a,d
ab3f: df           rst  $18
ab40: 89           adc  a,c
ab41: 67           ld   h,a
ab42: 01 d0 46     ld   bc,$46D0
ab45: e3           ex   (sp),hl
ab46: 0c           inc  c
ab47: 42           ld   b,d
ab48: 7f           ld   a,a
ab49: 75           ld   (hl),l
ab4a: df           rst  $18
ab4b: d9           exx
ab4c: 9f           sbc  a,a
ab4d: f8           ret  m
ab4e: 4f           ld   c,a
ab4f: f7           rst  $30
ab50: 10 30        djnz $AB82
ab52: 42           ld   b,d
ab53: 4f           ld   c,a
ab54: 01 c1 05     ld   bc,$05C1
ab57: 90           sub  b
ab58: 6b           ld   l,e
ab59: fb           ei
ab5a: 4f           ld   c,a
ab5b: fe f8        cp   $F8
ab5d: ad           xor  l
ab5e: b7           or   a
ab5f: af           xor  a
ab60: 18 50        jr   $ABB2
ab62: 04           inc  b
ab63: 02           ld   (bc),a
ab64: 11 00 00     ld   de,$0000
ab67: 47           ld   b,a
ab68: 6f           ld   l,a
ab69: ef           rst  $28
ab6a: ef           rst  $28
ab6b: de 6f        sbc  a,$6F
ab6d: 67           ld   h,a
ab6e: d5           push de
ab6f: f7           rst  $30
ab70: 48           ld   c,b
ab71: c0           ret  nz
ab72: 00           nop
ab73: 40           ld   b,b
ab74: 44           ld   b,h
ab75: a8           xor  b
ab76: 04           inc  b
ab77: 80           add  a,b
ab78: 7b           ld   a,e
ab79: fa da ff     jp   m,$FFDA
ab7c: 2f           cpl
ab7d: 69           ld   l,c
ab7e: ff           rst  $38
ab7f: ff           rst  $38
ab80: 49           ld   c,c
ab81: 34           inc  (hl)
ab82: 44           ld   b,h
ab83: 30 01        jr   nc,$AB86
ab85: 04           inc  b
ab86: 04           inc  b
ab87: 11 ef 7d     ld   de,$7DEF
ab8a: 4f           ld   c,a
ab8b: bf           cp   a
ab8c: 6f           ld   l,a
ab8d: 5e           ld   e,(hl)
ab8e: 8f           adc  a,a
ab8f: eb           ex   de,hl
ab90: dd           db   $dd
ab91: c0           ret  nz
ab92: 0c           inc  c
ab93: 82           add  a,d
ab94: 27           daa
ab95: 00           nop
ab96: 00           nop
ab97: 10 cf        djnz $AB68
ab99: 7f           ld   a,a
ab9a: af           xor  a
ab9b: ea c6 e5     jp   pe,$E5C6
ab9e: cf           rst  $08
ab9f: ff           rst  $38
aba0: 02           ld   (bc),a
aba1: a0           and  b
aba2: 1a           ld   a,(de)
aba3: a0           and  b
aba4: 0d           dec  c
aba5: a0           and  b
aba6: 02           ld   (bc),a
aba7: c8           ret  z
aba8: df           rst  $18
aba9: f9           ld   sp,hl
abaa: de fe        sbc  a,$FE
abac: ef           rst  $28
abad: ff           rst  $38
abae: fb           ei
abaf: 72           ld   (hl),d
abb0: 0b           dec  bc
abb1: c4 0f 20     call nz,$200F
abb4: 00           nop
abb5: 00           nop
abb6: 47           ld   b,a
abb7: 16 df        ld   d,$DF
abb9: be           cp   (hl)
abba: ed           db   $ed
abbb: d7           rst  $10
abbc: ff           rst  $38
abbd: f3           di
abbe: dd           db   $dd
abbf: ff           rst  $38
abc0: 10 aa        djnz $AB6C
abc2: 11 38 02     ld   de,$0238
abc5: e1           pop  hl
abc6: 18 4a        jr   $AC12
abc8: fd 6d        ld   iyl,iyl
abca: 3c           inc  a
abcb: df           rst  $18
abcc: bf           cp   a
abcd: f3           di
abce: 7e           ld   a,(hl)
abcf: f9           ld   sp,hl
abd0: 9c           sbc  a,h
abd1: 3c           inc  a
abd2: 02           ld   (bc),a
abd3: 40           ld   b,b
abd4: 07           rlca
abd5: 10 09        djnz $ABE0
abd7: 60           ld   h,b
abd8: 7f           ld   a,a
abd9: c1           pop  bc
abda: fe 2c        cp   $2C
abdc: ca 7b 7f     jp   z,$7F7B
abdf: ef           rst  $28
abe0: 39           add  hl,sp
abe1: 20 01        jr   nz,$ABE4
abe3: 71           ld   (hl),c
abe4: 03           inc  bc
abe5: 60           ld   h,b
abe6: 04           inc  b
abe7: 80           add  a,b
abe8: 7d           ld   a,l
abe9: fb           ei
abea: c7           rst  $00
abeb: f7           rst  $30
abec: 7f           ld   a,a
abed: b4           or   h
abee: de f5        sbc  a,$F5
abf0: 42           ld   b,d
abf1: 90           sub  b
abf2: 00           nop
abf3: 00           nop
abf4: 85           add  a,l
abf5: c0           ret  nz
abf6: 46           ld   b,(hl)
abf7: 82           add  a,d
abf8: bf           cp   a
abf9: ff           rst  $38
abfa: df           rst  $18
abfb: b5           or   l
abfc: df           rst  $18
abfd: 7c           ld   a,h
abfe: 1f           rra
abff: e3           ex   (sp),hl
ac00: ff           rst  $38
ac01: 7f           ld   a,a
ac02: af           xor  a
ac03: f4 ff fb     call p,$FBFF
ac06: bd           cp   l
ac07: ff           rst  $38
ac08: 04           inc  b
ac09: 50           ld   d,b
ac0a: 10 c2        djnz $ABCE
ac0c: 01 6c 08     ld   bc,$086C
ac0f: c1           pop  bc
ac10: ef           rst  $28
ac11: fe 5f        cp   $5F
ac13: d4 ff fd     call nc,$FDFF
ac16: 5e           ld   e,(hl)
ac17: ff           rst  $38
ac18: 10 90        djnz $ABAA
ac1a: 08           ex   af,af'
ac1b: 24           inc  h
ac1c: 10 05        djnz $AC23
ac1e: 18 c1        jr   $ABE1
ac20: df           rst  $18
ac21: e3           ex   (sp),hl
ac22: 47           ld   b,a
ac23: ff           rst  $38
ac24: bf           cp   a
ac25: fe f3        cp   $F3
ac27: ed 41        out  (c),b
ac29: 80           add  a,b
ac2a: 10 c4        djnz $ABF0
ac2c: 40           ld   b,b
ac2d: 00           nop
ac2e: 2c           inc  l
ac2f: 89           adc  a,c
ac30: 6c           ld   l,h
ac31: df           rst  $18
ac32: 74           ld   (hl),h
ac33: ff           rst  $38
ac34: 7f           ld   a,a
ac35: ef           rst  $28
ac36: f7           rst  $30
ac37: ff           rst  $38
ac38: 08           ex   af,af'
ac39: 20 06        jr   nz,$AC41
ac3b: 42           ld   b,d
ac3c: 00           nop
ac3d: 00           nop
ac3e: 21 80 bf     ld   hl,$BF80
ac41: aa           xor  d
ac42: a8           xor  b
ac43: 7b           ld   a,e
ac44: fd           db   $fd
ac45: bf           cp   a
ac46: 7b           ld   a,e
ac47: ff           rst  $38
ac48: 0a           ld   a,(bc)
ac49: 10 02        djnz $AC4D
ac4b: 43           ld   b,e
ac4c: 2c           inc  l
ac4d: 10 00        djnz $AC4F
ac4f: b1           or   c
ac50: ff           rst  $38
ac51: 7b           ld   a,e
ac52: 5e           ld   e,(hl)
ac53: ff           rst  $38
ac54: fd           db   $fd
ac55: aa           xor  d
ac56: cb fc        set  7,h
ac58: 02           ld   (bc),a
ac59: 3a 03 49     ld   a,($4903)
ac5c: 32 30 2c     ld   ($2C30),a
ac5f: 88           adc  a,b
ac60: bf           cp   a
ac61: ff           rst  $38
ac62: d7           rst  $10
ac63: ff           rst  $38
ac64: ef           rst  $28
ac65: bd           cp   l
ac66: df           rst  $18
ac67: 7f           ld   a,a
ac68: 20 24        jr   nz,$AC8E
ac6a: 22 de ec     ld   ($ECDE),hl
ac6d: 30 9b        jr   nc,$AC0A
ac6f: d5           push de
ac70: eb           ex   de,hl
ac71: 1b           dec  de
ac72: dd           db   $dd
ac73: bf           cp   a
ac74: e6 bf        and  $BF
ac76: bf           cp   a
ac77: b7           or   a
ac78: 20 70        jr   nz,$ACEA
ac7a: 0d           dec  c
ac7b: 80           add  a,b
ac7c: 14           inc  d
ac7d: 3c           inc  a
ac7e: 05           dec  b
ac7f: cb ff        set  7,a
ac81: f9           ld   sp,hl
ac82: ff           rst  $38
ac83: bf           cp   a
ac84: fe f9        cp   $F9
ac86: 5e           ld   e,(hl)
ac87: c9           ret
ac88: 01 ac 07     ld   bc,$07AC
ac8b: 50           ld   d,b
ac8c: 12           ld   (de),a
ac8d: e0           ret  po
ac8e: 00           nop
ac8f: af           xor  a
ac90: b9           cp   c
ac91: f5           push af
ac92: dd           db   $dd
ac93: 9f           sbc  a,a
ac94: df           rst  $18
ac95: bc           cp   h
ac96: 74           ld   (hl),h
ac97: bf           cp   a
ac98: 2c           inc  l
ac99: 05           dec  b
ac9a: 08           ex   af,af'
ac9b: d0           ret  nc
ac9c: 18 e4        jr   $AC82
ac9e: 24           inc  h
ac9f: c9           ret
aca0: bf           cp   a
aca1: ed bb        otdr
aca3: db ff        in   a,($FF)
aca5: df           rst  $18
aca6: 9b           sbc  a,e
aca7: 76           halt
aca8: a9           xor  c
aca9: 20 08        jr   nz,$ACB3
acab: 80           add  a,b
acac: 02           ld   (bc),a
acad: 60           ld   h,b
acae: 00           nop
acaf: c1           pop  bc
acb0: ff           rst  $38
acb1: ff           rst  $38
acb2: 53           ld   d,e
acb3: af           xor  a
acb4: b7           or   a
acb5: f2 d7 fb     jp   p,$FBD7
acb8: 02           ld   (bc),a
acb9: e0           ret  po
acba: 28 50        jr   z,$AD0C
acbc: 80           add  a,b
acbd: 40           ld   b,b
acbe: 04           inc  b
acbf: 05           dec  b
acc0: 7f           ld   a,a
acc1: eb           ex   de,hl
acc2: 79           ld   a,c
acc3: ff           rst  $38
acc4: fd           db   $fd
acc5: df           rst  $18
acc6: ee ef        xor  $EF
acc8: 04           inc  b
acc9: 2a 09 31     ld   hl,($3109)
accc: 00           nop
accd: 54           ld   d,h
acce: 08           ex   af,af'
accf: f6 fe        or   $FE
acd1: ba           cp   d
acd2: bf           cp   a
acd3: ff           rst  $38
acd4: ed           db   $ed
acd5: ff           rst  $38
acd6: 59           ld   e,c
acd7: ef           rst  $28
acd8: 80           add  a,b
acd9: b9           cp   c
acda: 80           add  a,b
acdb: 02           ld   (bc),a
acdc: 10 00        djnz $ACDE
acde: 02           ld   (bc),a
acdf: 83           add  a,e
ace0: 9f           sbc  a,a
ace1: f3           di
ace2: 5f           ld   e,a
ace3: ff           rst  $38
ace4: ff           rst  $38
ace5: b2           or   d
ace6: e7           rst  $20
ace7: df           rst  $18
ace8: 00           nop
ace9: 40           ld   b,b
acea: 02           ld   (bc),a
aceb: 2b           dec  hl
acec: 20 30        jr   nz,$AD1E
acee: 04           inc  b
acef: 9d           sbc  a,l
acf0: bc           cp   h
acf1: fd           db   $fd
acf2: 3f           ccf
acf3: fe ff        cp   $FF
acf5: 59           ld   e,c
acf6: aa           xor  d
acf7: fb           ei
acf8: 87           add  a,a
acf9: 30 88        jr   nc,$AC83
acfb: 45           ld   b,l
acfc: 40           ld   b,b
acfd: 89           adc  a,c
acfe: 0c           inc  c
acff: 01 08 f2     ld   bc,$F208
ad02: 02           ld   (bc),a
ad03: 28 18        jr   z,$AD1D
ad05: 08           ex   af,af'
ad06: 00           nop
ad07: e2 ef a4     jp   po,$A4EF
ad0a: 96           sub  (hl)
ad0b: f3           di
ad0c: fe ff        cp   $FF
ad0e: e9           jp   (hl)
ad0f: fe 38        cp   $38
ad11: 54           ld   d,h
ad12: 02           ld   (bc),a
ad13: 5e           ld   e,(hl)
ad14: b0           or   b
ad15: 18 8f        jr   $ACA6
ad17: 80           add  a,b
ad18: dd           db   $dd
ad19: ee 6f        xor  $6F
ad1b: ff           rst  $38
ad1c: df           rst  $18
ad1d: 5c           ld   e,h
ad1e: f6 bf        or   $BF
ad20: 46           ld   b,(hl)
ad21: 4e           ld   c,(hl)
ad22: 00           nop
ad23: a6           and  (hl)
ad24: 40           ld   b,b
ad25: 71           ld   (hl),c
ad26: 51           ld   d,c
ad27: 87           add  a,a
ad28: fe ae        cp   $AE
ad2a: 4b           ld   c,e
ad2b: fe ff        cp   $FF
ad2d: f7           rst  $30
ad2e: 7f           ld   a,a
ad2f: fd           db   $fd
ad30: c1           pop  bc
ad31: 60           ld   h,b
ad32: 40           ld   b,b
ad33: 20 42        jr   nz,$AD77
ad35: 00           nop
ad36: 04           inc  b
ad37: 16 fe        ld   d,$FE
ad39: ff           rst  $38
ad3a: fa ff ff     jp   m,$FFFF
ad3d: e1           pop  hl
ad3e: fe ff        cp   $FF
ad40: 00           nop
ad41: 02           ld   (bc),a
ad42: 08           ex   af,af'
ad43: 12           ld   (de),a
ad44: 00           nop
ad45: 8a           adc  a,d
ad46: 40           ld   b,b
ad47: 09           add  hl,bc
ad48: d7           rst  $10
ad49: 73           ld   (hl),e
ad4a: ff           rst  $38
ad4b: fe fb        cp   $FB
ad4d: f9           ld   sp,hl
ad4e: fe bd        cp   $BD
ad50: 4e           ld   c,(hl)
ad51: 04           inc  b
ad52: 41           ld   b,c
ad53: 44           ld   b,h
ad54: 30 81        jr   nc,$ACD7
ad56: 08           ex   af,af'
ad57: 24           inc  h
ad58: fa 3f de     jp   m,$DE3F
ad5b: 7f           ld   a,a
ad5c: 0f           rrca
ad5d: d2 4d 73     jp   nc,$734D
ad60: 00           nop
ad61: 29           add  hl,hl
ad62: 03           inc  bc
ad63: 01 e0 1a     ld   bc,$1AE0
ad66: 20 8d        jr   nz,$ACF5
ad68: c5           push bc
ad69: 74           ld   (hl),h
ad6a: 30 ef        jr   nc,$AD5B
ad6c: ee 7f        xor  $7F
ad6e: ad           xor  l
ad6f: fe 08        cp   $08
ad71: e9           jp   (hl)
ad72: 88           adc  a,b
ad73: 20 43        jr   nz,$ADB8
ad75: 13           inc  de
ad76: 12           ld   (de),a
ad77: 1b           dec  de
ad78: f3           di
ad79: ff           rst  $38
ad7a: f5           push af
ad7b: ff           rst  $38
ad7c: b7           or   a
ad7d: fb           ei
ad7e: d7           rst  $10
ad7f: f5           push af
ad80: 05           dec  b
ad81: 10 20        djnz $ADA3
ad83: 06 58        ld   b,$58
ad85: a8           xor  b
ad86: 0c           inc  c
ad87: e6 1f        and  $1F
ad89: fb           ei
ad8a: 9e           sbc  a,(hl)
ad8b: f7           rst  $30
ad8c: fd           db   $fd
ad8d: f1           pop  af
ad8e: cc 93 45     call z,$4593
ad91: a0           and  b
ad92: 40           ld   b,b
ad93: 08           ex   af,af'
ad94: 10 a0        djnz $AD36
ad96: 18 c0        jr   $AD58
ad98: ff           rst  $38
ad99: f2 f7 fd     jp   p,$FDF7
ad9c: 95           sub  l
ad9d: a5           and  l
ad9e: df           rst  $18
ad9f: ef           rst  $28
ada0: 0c           inc  c
ada1: 50           ld   d,b
ada2: 00           nop
ada3: 60           ld   h,b
ada4: 10 d2        djnz $AD78
ada6: 10 4c        djnz $ADF4
ada8: ff           rst  $38
ada9: fe ab        cp   $AB
adab: f9           ld   sp,hl
adac: 7e           ld   a,(hl)
adad: 7f           ld   a,a
adae: ff           rst  $38
adaf: ff           rst  $38
adb0: 08           ex   af,af'
adb1: 06 08        ld   b,$08
adb3: 00           nop
adb4: 23           inc  hl
adb5: 23           inc  hl
adb6: 01 8d 5f     ld   bc,$5F8D
adb9: f7           rst  $30
adba: 6b           ld   l,e
adbb: b5           or   l
adbc: ff           rst  $38
adbd: fc 4f f7     call m,$F74F
adc0: 20 b0        jr   nz,$AD72
adc2: 48           ld   c,b
adc3: 12           ld   (de),a
adc4: a6           and  (hl)
adc5: ea 1c 0b     jp   pe,$0B1C
adc8: f8           ret  m
adc9: fe 1f        cp   $1F
adcb: ff           rst  $38
adcc: ff           rst  $38
adcd: d4 0f fb     call nc,$FB0F
add0: 60           ld   h,b
add1: d0           ret  nc
add2: a4           and  h
add3: 8a           adc  a,d
add4: 40           ld   b,b
add5: 18 02        jr   $ADD9
add7: e1           pop  hl
add8: ff           rst  $38
add9: fb           ei
adda: 6f           ld   l,a
addb: fb           ei
addc: ef           rst  $28
addd: b7           or   a
adde: 75           ld   (hl),l
addf: e7           rst  $20
ade0: 11 80 08     ld   de,$0880
ade3: a8           xor  b
ade4: 0a           ld   a,(bc)
ade5: 00           nop
ade6: 2a 35 8e     ld   hl,($8E35)
ade9: 3d           dec  a
adea: bb           cp   e
adeb: ff           rst  $38
adec: aa           xor  d
aded: ff           rst  $38
adee: bf           cp   a
adef: ff           rst  $38
adf0: 08           ex   af,af'
adf1: 10 98        djnz $AD8B
adf3: 4a           ld   c,d
adf4: 00           nop
adf5: 90           sub  b
adf6: 00           nop
adf7: 0a           ld   a,(bc)
adf8: 1d           dec  e
adf9: a6           and  (hl)
adfa: 9f           sbc  a,a
adfb: ff           rst  $38
adfc: f3           di
adfd: ff           rst  $38
adfe: f7           rst  $30
adff: df           rst  $18
ae00: ff           rst  $38
ae01: eb           ex   de,hl
ae02: 37           scf
ae03: ff           rst  $38
ae04: ff           rst  $38
ae05: 6b           ld   l,e
ae06: 3e bf        ld   a,$BF
ae08: 00           nop
ae09: 90           sub  b
ae0a: 81           add  a,c
ae0b: 8c           adc  a,h
ae0c: 00           nop
ae0d: 74           ld   (hl),h
ae0e: 09           add  hl,bc
ae0f: 0a           ld   a,(bc)
ae10: f7           rst  $30
ae11: 79           ld   a,c
ae12: 5a           ld   e,d
ae13: f5           push af
ae14: df           rst  $18
ae15: e2 ff e8     jp   po,$E8FF
ae18: 80           add  a,b
ae19: 40           ld   b,b
ae1a: 41           ld   b,c
ae1b: b0           or   b
ae1c: 52           ld   d,d
ae1d: 50           ld   d,b
ae1e: a2           and  d
ae1f: d0           ret  nc
ae20: 3f           ccf
ae21: e2 cf b6     jp   po,$B6CF
ae24: bf           cp   a
ae25: c5           push bc
ae26: 56           ld   d,(hl)
ae27: f7           rst  $30
ae28: 21 00 81     ld   hl,$8100
ae2b: 34           inc  (hl)
ae2c: 51           ld   d,c
ae2d: 80           add  a,b
ae2e: 0a           ld   a,(bc)
ae2f: 93           sub  e
ae30: 3b           dec  sp
ae31: e8           ret  pe
ae32: 74           ld   (hl),h
ae33: fd           db   $fd
ae34: ff           rst  $38
ae35: f9           ld   sp,hl
ae36: 6f           ld   l,a
ae37: fd           db   $fd
ae38: 07           rlca
ae39: c0           ret  nz
ae3a: 0d           dec  c
ae3b: 41           ld   b,c
ae3c: 0d           dec  c
ae3d: 30 0e        jr   nc,$AE4D
ae3f: 08           ex   af,af'
ae40: ff           rst  $38
ae41: 3d           dec  a
ae42: 7e           ld   a,(hl)
ae43: 6f           ld   l,a
ae44: bf           cp   a
ae45: fb           ei
ae46: db 3f        in   a,($3F)
ae48: 4e           ld   c,(hl)
ae49: a0           and  b
ae4a: 88           adc  a,b
ae4b: 29           add  hl,hl
ae4c: 04           inc  b
ae4d: e0           ret  po
ae4e: 00           nop
ae4f: 02           ld   (bc),a
ae50: 2f           cpl
ae51: e8           ret  pe
ae52: 0f           rrca
ae53: ee dd        xor  $DD
ae55: ff           rst  $38
ae56: c7           rst  $00
ae57: 3f           ccf
ae58: 16 61        ld   d,$61
ae5a: 04           inc  b
ae5b: 00           nop
ae5c: 8c           adc  a,h
ae5d: 60           ld   h,b
ae5e: 0c           inc  c
ae5f: 98           sbc  a,b
ae60: 7b           ld   a,e
ae61: 78           ld   a,b
ae62: 7f           ld   a,a
ae63: ff           rst  $38
ae64: ef           rst  $28
ae65: de 1b        sbc  a,$1B
ae67: ff           rst  $38
ae68: 84           add  a,h
ae69: c0           ret  nz
ae6a: c1           pop  bc
ae6b: 20 04        jr   nz,$AE71
ae6d: 20 0d        jr   nz,$AE7C
ae6f: 20 f7        jr   nz,$AE68
ae71: b9           cp   c
ae72: 5f           ld   e,a
ae73: bf           cp   a
ae74: bf           cp   a
ae75: 7f           ld   a,a
ae76: bc           cp   h
ae77: fe 49        cp   $49
ae79: 70           ld   (hl),b
ae7a: 80           add  a,b
ae7b: 10 00        djnz $AE7D
ae7d: 14           inc  d
ae7e: 03           inc  bc
ae7f: 10 6f        djnz $AEF0
ae81: df           rst  $18
ae82: 9f           sbc  a,a
ae83: 9f           sbc  a,a
ae84: 27           daa
ae85: b7           or   a
ae86: ff           rst  $38
ae87: ff           rst  $38
ae88: 00           nop
ae89: 45           ld   b,l
ae8a: 89           adc  a,c
ae8b: 29           add  hl,hl
ae8c: 38 40        jr   c,$AECE
ae8e: 2c           inc  l
ae8f: 4a           ld   c,d
ae90: ff           rst  $38
ae91: d2 1d e8     jp   nc,$E81D
ae94: 7f           ld   a,a
ae95: 7f           ld   a,a
ae96: 8f           adc  a,a
ae97: bf           cp   a
ae98: c0           ret  nz
ae99: b3           or   e
ae9a: 20 e4        jr   nz,$AE80
ae9c: c1           pop  bc
ae9d: d0           ret  nc
ae9e: 0e 00        ld   c,$00
aea0: 77           ld   (hl),a
aea1: f3           di
aea2: be           cp   (hl)
aea3: 5f           ld   e,a
aea4: bf           cp   a
aea5: ff           rst  $38
aea6: eb           ex   de,hl
aea7: d9           exx
aea8: 10 20        djnz $AECA
aeaa: 00           nop
aeab: 00           nop
aeac: 00           nop
aead: 01 00 01     ld   bc,$0100
aeb0: 1d           dec  e
aeb1: ce c7        adc  a,$C7
aeb3: f9           ld   sp,hl
aeb4: 5f           ld   e,a
aeb5: 72           ld   (hl),d
aeb6: df           rst  $18
aeb7: 5f           ld   e,a
aeb8: 00           nop
aeb9: 56           ld   d,(hl)
aeba: c0           ret  nz
aebb: b0           or   b
aebc: 00           nop
aebd: 00           nop
aebe: 44           ld   b,h
aebf: 61           ld   h,c
aec0: ef           rst  $28
aec1: f9           ld   sp,hl
aec2: af           xor  a
aec3: f3           di
aec4: ef           rst  $28
aec5: f8           ret  m
aec6: fd           db   $fd
aec7: 7f           ld   a,a
aec8: 54           ld   d,h
aec9: d0           ret  nc
aeca: 8d           adc  a,l
aecb: 04           inc  b
aecc: 8c           adc  a,h
aecd: 40           ld   b,b
aece: 08           ex   af,af'
aecf: 10 bf        djnz $AE90
aed1: 57           ld   d,a
aed2: ff           rst  $38
aed3: 79           ld   a,c
aed4: bd           cp   l
aed5: f7           rst  $30
aed6: e9           jp   (hl)
aed7: 9e           sbc  a,(hl)
aed8: 69           ld   l,c
aed9: 02           ld   (bc),a
aeda: 04           inc  b
aedb: c7           rst  $00
aedc: 24           inc  h
aedd: 92           sub  d
aede: 10 c1        djnz $AEA1
aee0: de fb        sbc  a,$FB
aee2: ff           rst  $38
aee3: fb           ei
aee4: 97           sub  a
aee5: ef           rst  $28
aee6: 7f           ld   a,a
aee7: 7e           ld   a,(hl)
aee8: 20 d0        jr   nz,$AEBA
aeea: 14           inc  d
aeeb: 02           ld   (bc),a
aeec: 20 e0        jr   nz,$AECE
aeee: 03           inc  bc
aeef: 10 c7        djnz $AEB8
aef1: 65           ld   h,l
aef2: 45           ld   b,l
aef3: ff           rst  $38
aef4: ff           rst  $38
aef5: f7           rst  $30
aef6: 5a           ld   e,d
aef7: f5           push af
aef8: 04           inc  b
aef9: 83           add  a,e
aefa: 44           ld   b,h
aefb: 04           inc  b
aefc: 08           ex   af,af'
aefd: 10 6e        djnz $AF6D
aeff: 81           add  a,c
af00: 03           inc  bc
af01: 40           ld   b,b
af02: 08           ex   af,af'
af03: 28 0c        jr   z,$AF11
af05: 50           ld   d,b
af06: 00           nop
af07: 24           inc  h
af08: ff           rst  $38
af09: fd 7c        ld   a,iyh
af0b: fc ef e9     call m,$E9EF
af0e: f6 97        or   $97
af10: 01 98 0c     ld   bc,$0C98
af13: 04           inc  b
af14: 4b           ld   c,e
af15: c4 26 08     call nz,$0826
af18: ff           rst  $38
af19: de 4b        sbc  a,$4B
af1b: ff           rst  $38
af1c: d9           exx
af1d: b9           cp   c
af1e: 5f           ld   e,a
af1f: b7           or   a
af20: 0a           ld   a,(bc)
af21: 60           ld   h,b
af22: 83           add  a,e
af23: b8           cp   b
af24: 69           ld   l,c
af25: b0           or   b
af26: 0c           inc  c
af27: 30 3f        jr   nc,$AF68
af29: fd           db   $fd
af2a: fb           ei
af2b: b6           or   (hl)
af2c: 3f           ccf
af2d: fd           db   $fd
af2e: ff           rst  $38
af2f: ff           rst  $38
af30: 00           nop
af31: 40           ld   b,b
af32: 29           add  hl,hl
af33: 90           sub  b
af34: 50           ld   d,b
af35: 61           ld   h,c
af36: 3a c4 f6     ld   a,($F6C4)
af39: fb           ei
af3a: de 7b        sbc  a,$7B
af3c: e7           rst  $20
af3d: 7c           ld   a,h
af3e: cf           rst  $08
af3f: bf           cp   a
af40: 14           inc  d
af41: 30 00        jr   nc,$AF43
af43: 20 00        jr   nz,$AF45
af45: 21 0c 80     ld   hl,$800C
af48: ff           rst  $38
af49: 79           ld   a,c
af4a: 7f           ld   a,a
af4b: fb           ei
af4c: bf           cp   a
af4d: 5c           ld   e,h
af4e: de fb        sbc  a,$FB
af50: 00           nop
af51: 44           ld   b,h
af52: 09           add  hl,bc
af53: 40           ld   b,b
af54: 33           inc  sp
af55: c0           ret  nz
af56: 92           sub  d
af57: 31 fc ee     ld   sp,$EEFC
af5a: 2d           dec  l
af5b: ff           rst  $38
af5c: 5f           ld   e,a
af5d: f7           rst  $30
af5e: 8f           adc  a,a
af5f: 77           ld   (hl),a
af60: 14           inc  d
af61: 58           ld   e,b
af62: a4           and  h
af63: 04           inc  b
af64: 0e e8        ld   c,$E8
af66: 08           ex   af,af'
af67: 80           add  a,b
af68: ef           rst  $28
af69: bc           cp   h
af6a: 15           dec  d
af6b: f7           rst  $30
af6c: 55           ld   d,l
af6d: de ff        sbc  a,$FF
af6f: bf           cp   a
af70: 0b           dec  bc
af71: 82           add  a,d
af72: a2           and  d
af73: 04           inc  b
af74: 24           inc  h
af75: 0e 41        ld   c,$41
af77: 84           add  a,h
af78: 37           scf
af79: fa 5b f7     jp   m,$F75B
af7c: 6f           ld   l,a
af7d: fe ef        cp   $EF
af7f: ff           rst  $38
af80: 80           add  a,b
af81: 00           nop
af82: 8c           adc  a,h
af83: 94           sub  h
af84: 00           nop
af85: 20 05        jr   nz,$AF8C
af87: 21 fd 54     ld   hl,$54FD
af8a: 1f           rra
af8b: be           cp   (hl)
af8c: bd           cp   l
af8d: 73           ld   (hl),e
af8e: 0f           rrca
af8f: f7           rst  $30
af90: 08           ex   af,af'
af91: 80           add  a,b
af92: 83           add  a,e
af93: 00           nop
af94: 07           rlca
af95: 04           inc  b
af96: 00           nop
af97: 80           add  a,b
af98: ff           rst  $38
af99: ec 1d 7f     call pe,$7F1D
af9c: bf           cp   a
af9d: e2 bf 7f     jp   po,$7FBF
afa0: 80           add  a,b
afa1: 00           nop
afa2: a5           and  l
afa3: c8           ret  z
afa4: 62           ld   h,d
afa5: a8           xor  b
afa6: 41           ld   b,c
afa7: a0           and  b
afa8: cf           rst  $08
afa9: ee 5f        xor  $5F
afab: 77           ld   (hl),a
afac: be           cp   (hl)
afad: f3           di
afae: 7b           ld   a,e
afaf: df           rst  $18
afb0: a4           and  h
afb1: 10 06        djnz $AFB9
afb3: 10 18        djnz $AFCD
afb5: 90           sub  b
afb6: 02           ld   (bc),a
afb7: 1d           dec  e
afb8: ef           rst  $28
afb9: 77           ld   (hl),a
afba: 57           ld   d,a
afbb: fd           db   $fd
afbc: df           rst  $18
afbd: fe a3        cp   $A3
afbf: ff           rst  $38
afc0: 84           add  a,h
afc1: b8           cp   b
afc2: 80           add  a,b
afc3: 6a           ld   l,d
afc4: 28 0c        jr   z,$AFD2
afc6: 0a           ld   a,(bc)
afc7: 88           adc  a,b
afc8: 37           scf
afc9: 79           ld   a,c
afca: d7           rst  $10
afcb: 97           sub  a
afcc: 9e           sbc  a,(hl)
afcd: fb           ei
afce: 06 ff        ld   b,$FF
afd0: 14           inc  d
afd1: 49           ld   c,c
afd2: 80           add  a,b
afd3: 04           inc  b
afd4: 3c           inc  a
afd5: c0           ret  nz
afd6: 08           ex   af,af'
afd7: 97           sub  a
afd8: fe ff        cp   $FF
afda: 3f           ccf
afdb: ff           rst  $38
afdc: 73           ld   (hl),e
afdd: fd           db   $fd
afde: fd           db   $fd
afdf: bf           cp   a
afe0: 16 70        ld   d,$70
afe2: 1c           inc  e
afe3: 00           nop
afe4: 90           sub  b
afe5: 24           inc  h
afe6: 84           add  a,h
afe7: 04           inc  b
afe8: 6f           ld   l,a
afe9: 3b           dec  sp
afea: ff           rst  $38
afeb: ff           rst  $38
afec: f7           rst  $30
afed: d7           rst  $10
afee: d7           rst  $10
afef: fc 40 80     call m,$8040
aff2: 41           ld   b,c
aff3: 68           ld   l,b
aff4: 02           ld   (bc),a
aff5: 30 82        jr   nc,$AF79
aff7: c1           pop  bc
aff8: fb           ei
aff9: 51           ld   d,c
affa: cf           rst  $08
affb: d9           exx
affc: fd           db   $fd
affd: fc cf ff     call m,$FFCF
b000: bb           cp   e
b001: ba           cp   d
b002: f3           di
b003: ff           rst  $38
b004: bb           cp   e
b005: fd 85        add  a,iyl
b007: f7           rst  $30
b008: 22 10 10     ld   ($1010),hl
b00b: 52           ld   d,d
b00c: 4c           ld   c,h
b00d: 34           inc  (hl)
b00e: 16 00        ld   d,$00
b010: df           rst  $18
b011: f9           ld   sp,hl
b012: ce df        adc  a,$DF
b014: fb           ei
b015: c3 cf fe     jp   $FECF
b018: a6           and  (hl)
b019: 26 0f        ld   h,$0F
b01b: dd a5        and  ixl
b01d: 11 22 05     ld   de,$0522
b020: de af        sbc  a,$AF
b022: db ff        in   a,($FF)
b024: df           rst  $18
b025: f8           ret  m
b026: f7           rst  $30
b027: f3           di
b028: 54           ld   d,h
b029: 84           add  a,h
b02a: 00           nop
b02b: 46           ld   b,(hl)
b02c: 42           ld   b,d
b02d: 55           ld   d,l
b02e: 08           ex   af,af'
b02f: 20 d9        jr   nz,$B00A
b031: fe 7f        cp   $7F
b033: ff           rst  $38
b034: 6d           ld   l,l
b035: fe af        cp   $AF
b037: be           cp   (hl)
b038: 1c           inc  e
b039: 02           ld   (bc),a
b03a: 08           ex   af,af'
b03b: 00           nop
b03c: 15           dec  d
b03d: b2           or   d
b03e: 02           ld   (bc),a
b03f: 20 ff        jr   nz,$B040
b041: fa bf ff     jp   m,$FFBF
b044: fe b5        cp   $B5
b046: e2 f7 30     jp   po,$30F7
b049: 82           add  a,d
b04a: 10 00        djnz $B04C
b04c: 0a           ld   a,(bc)
b04d: 00           nop
b04e: 0b           dec  bc
b04f: 02           ld   (bc),a
b050: 7b           ld   a,e
b051: cb eb        set  5,e
b053: 5f           ld   e,a
b054: 2b           dec  hl
b055: de e5        sbc  a,$E5
b057: fb           ei
b058: 19           add  hl,de
b059: 40           ld   b,b
b05a: 14           inc  d
b05b: 48           ld   c,b
b05c: 1c           inc  e
b05d: 51           ld   d,c
b05e: 09           add  hl,bc
b05f: 48           ld   c,b
b060: b3           or   e
b061: f9           ld   sp,hl
b062: df           rst  $18
b063: fe 77        cp   $77
b065: ff           rst  $38
b066: 7f           ld   a,a
b067: ff           rst  $38
b068: 40           ld   b,b
b069: 00           nop
b06a: 42           ld   b,d
b06b: 0a           ld   a,(bc)
b06c: 21 f0 00     ld   hl,$00F0
b06f: 92           sub  d
b070: ff           rst  $38
b071: 6e           ld   l,(hl)
b072: 3f           ccf
b073: 5b           ld   e,e
b074: f7           rst  $30
b075: f7           rst  $30
b076: 7d           ld   a,l
b077: ef           rst  $28
b078: 95           sub  l
b079: 81           add  a,c
b07a: 08           ex   af,af'
b07b: 60           ld   h,b
b07c: 56           ld   d,(hl)
b07d: 40           ld   b,b
b07e: a9           xor  c
b07f: 0c           inc  c
b080: 9d           sbc  a,l
b081: fb           ei
b082: 7f           ld   a,a
b083: f3           di
b084: ef           rst  $28
b085: f9           ld   sp,hl
b086: 7a           ld   a,d
b087: fb           ei
b088: 0c           inc  c
b089: 10 1a        djnz $B0A5
b08b: 88           adc  a,b
b08c: 00           nop
b08d: 20 06        jr   nz,$B095
b08f: d1           pop  de
b090: 9d           sbc  a,l
b091: fe fb        cp   $FB
b093: ff           rst  $38
b094: ff           rst  $38
b095: ff           rst  $38
b096: f7           rst  $30
b097: fb           ei
b098: 10 40        djnz $B0DA
b09a: 04           inc  b
b09b: 02           ld   (bc),a
b09c: 40           ld   b,b
b09d: 20 1c        jr   nz,$B0BB
b09f: 00           nop
b0a0: 6f           ld   l,a
b0a1: f9           ld   sp,hl
b0a2: ff           rst  $38
b0a3: ff           rst  $38
b0a4: ff           rst  $38
b0a5: fb           ei
b0a6: bb           cp   e
b0a7: ff           rst  $38
b0a8: 02           ld   (bc),a
b0a9: 40           ld   b,b
b0aa: 24           inc  h
b0ab: 01 1c 80     ld   bc,$801C
b0ae: 87           add  a,a
b0af: 0b           dec  bc
b0b0: 9f           sbc  a,a
b0b1: 6d           ld   l,l
b0b2: ff           rst  $38
b0b3: f7           rst  $30
b0b4: db 5f        in   a,($5F)
b0b6: 1f           rra
b0b7: ef           rst  $28
b0b8: 56           ld   d,(hl)
b0b9: c2 40 00     jp   nz,$0040
b0bc: 05           dec  b
b0bd: 03           inc  bc
b0be: 20 26        jr   nz,$B0E6
b0c0: ff           rst  $38
b0c1: fe ff        cp   $FF
b0c3: f7           rst  $30
b0c4: ff           rst  $38
b0c5: f7           rst  $30
b0c6: 5f           ld   e,a
b0c7: ef           rst  $28
b0c8: 04           inc  b
b0c9: 02           ld   (bc),a
b0ca: e1           pop  hl
b0cb: 82           add  a,d
b0cc: 00           nop
b0cd: c0           ret  nz
b0ce: 80           add  a,b
b0cf: 59           ld   e,c
b0d0: 5f           ld   e,a
b0d1: ff           rst  $38
b0d2: bf           cp   a
b0d3: fb           ei
b0d4: ff           rst  $38
b0d5: a6           and  (hl)
b0d6: af           xor  a
b0d7: ff           rst  $38
b0d8: 01 d8 0a     ld   bc,$0AD8
b0db: 10 09        djnz $B0E6
b0dd: 00           nop
b0de: 02           ld   (bc),a
b0df: a8           xor  b
b0e0: fd           db   $fd
b0e1: 7b           ld   a,e
b0e2: 7f           ld   a,a
b0e3: de ef        sbc  a,$EF
b0e5: f7           rst  $30
b0e6: fd           db   $fd
b0e7: ff           rst  $38
b0e8: 83           add  a,e
b0e9: a8           xor  b
b0ea: 11 0a 0a     ld   de,$0A0A
b0ed: 82           add  a,d
b0ee: 46           ld   b,(hl)
b0ef: 09           add  hl,bc
b0f0: fd ad        xor  iyl
b0f2: d7           rst  $10
b0f3: fb           ei
b0f4: ff           rst  $38
b0f5: f7           rst  $30
b0f6: ff           rst  $38
b0f7: f7           rst  $30
b0f8: 7a           ld   a,d
b0f9: 02           ld   (bc),a
b0fa: 00           nop
b0fb: 50           ld   d,b
b0fc: 05           dec  b
b0fd: 08           ex   af,af'
b0fe: 24           inc  h
b0ff: 48           ld   c,b
b100: 18 89        jr   $B08B
b102: 14           inc  d
b103: 00           nop
b104: 14           inc  d
b105: 81           add  a,c
b106: 09           add  hl,bc
b107: 58           ld   e,b
b108: ff           rst  $38
b109: bf           cp   a
b10a: 72           ld   (hl),d
b10b: 5b           ld   e,e
b10c: 9e           sbc  a,(hl)
b10d: ff           rst  $38
b10e: 2e e3        ld   l,$E3
b110: 10 20        djnz $B132
b112: 01 2a 08     ld   bc,$082A
b115: 98           sbc  a,b
b116: 57           ld   d,a
b117: 05           dec  b
b118: bf           cp   a
b119: ed           db   $ed
b11a: ed 7e        im   2
b11c: fb           ei
b11d: 7f           ld   a,a
b11e: fe ff        cp   $FF
b120: 01 30 04     ld   bc,$0430
b123: 2c           inc  l
b124: 01 30 78     ld   bc,$7830
b127: 18 3b        jr   $B164
b129: ef           rst  $28
b12a: ff           rst  $38
b12b: 7e           ld   a,(hl)
b12c: fa ff 2d     jp   m,$2DFF
b12f: d7           rst  $10
b130: 02           ld   (bc),a
b131: 00           nop
b132: 01 5c 02     ld   bc,$025C
b135: 90           sub  b
b136: 08           ex   af,af'
b137: a0           and  b
b138: 3d           dec  a
b139: cf           rst  $08
b13a: f9           ld   sp,hl
b13b: ff           rst  $38
b13c: df           rst  $18
b13d: fe bf        cp   $BF
b13f: ff           rst  $38
b140: 10 38        djnz $B17A
b142: a4           and  h
b143: 01 00 84     ld   bc,$8400
b146: 41           ld   b,c
b147: 01 ff ff     ld   bc,$FFFF
b14a: 9b           sbc  a,e
b14b: df           rst  $18
b14c: fb           ei
b14d: f0           ret  p
b14e: ef           rst  $28
b14f: f7           rst  $30
b150: 68           ld   l,b
b151: 49           ld   c,c
b152: 02           ld   (bc),a
b153: c0           ret  nz
b154: 07           rlca
b155: b0           or   b
b156: 05           dec  b
b157: 21 ff cf     ld   hl,$CFFF
b15a: ee fb        xor  $FB
b15c: df           rst  $18
b15d: f7           rst  $30
b15e: fa ff 00     jp   m,$00FF
b161: 80           add  a,b
b162: 04           inc  b
b163: 4c           ld   c,h
b164: 16 10        ld   d,$10
b166: 02           ld   (bc),a
b167: 46           ld   b,(hl)
b168: fd           db   $fd
b169: f7           rst  $30
b16a: 6f           ld   l,a
b16b: 3f           ccf
b16c: df           rst  $18
b16d: bf           cp   a
b16e: cb fb        set  7,e
b170: 92           sub  d
b171: 21 08 48     ld   hl,$4808
b174: 04           inc  b
b175: 28 07        jr   z,$B17E
b177: 00           nop
b178: fb           ei
b179: d7           rst  $10
b17a: a2           and  d
b17b: 7f           ld   a,a
b17c: df           rst  $18
b17d: d7           rst  $10
b17e: d3 ff        out  ($FF),a
b180: 1a           ld   a,(de)
b181: a3           and  e
b182: a6           and  (hl)
b183: 04           inc  b
b184: 01 42 00     ld   bc,$0042
b187: 80           add  a,b
b188: cd af de     call $DEAF
b18b: cd ff fb     call $FBFF
b18e: ff           rst  $38
b18f: ff           rst  $38
b190: 11 41 13     ld   de,$1341
b193: 41           ld   b,c
b194: 27           daa
b195: 00           nop
b196: 40           ld   b,b
b197: e9           jp   (hl)
b198: fb           ei
b199: d2 fe f9     jp   nc,$F9FE
b19c: bf           cp   a
b19d: d5           push de
b19e: 3b           dec  sp
b19f: ff           rst  $38
b1a0: 38 80        jr   c,$B122
b1a2: 01 10 45     ld   bc,$4510
b1a5: f1           pop  af
b1a6: 00           nop
b1a7: 10 fe        djnz $B1A7
b1a9: ed bb        otdr
b1ab: fb           ei
b1ac: df           rst  $18
b1ad: ef           rst  $28
b1ae: f7           rst  $30
b1af: ff           rst  $38
b1b0: 2e e0        ld   l,$E0
b1b2: 88           adc  a,b
b1b3: 02           ld   (bc),a
b1b4: 04           inc  b
b1b5: 42           ld   b,d
b1b6: 02           ld   (bc),a
b1b7: 4a           ld   c,d
b1b8: ff           rst  $38
b1b9: ef           rst  $28
b1ba: 6c           ld   l,h
b1bb: 3f           ccf
b1bc: 6e           ld   l,(hl)
b1bd: 9f           sbc  a,a
b1be: cd ff 04     call $04FF
b1c1: 40           ld   b,b
b1c2: 21 48 49     ld   hl,$4948
b1c5: 40           ld   b,b
b1c6: 09           add  hl,bc
b1c7: 05           dec  b
b1c8: 7d           ld   a,l
b1c9: ff           rst  $38
b1ca: 2f           cpl
b1cb: ff           rst  $38
b1cc: ff           rst  $38
b1cd: fb           ei
b1ce: f9           ld   sp,hl
b1cf: ff           rst  $38
b1d0: 0a           ld   a,(bc)
b1d1: 81           add  a,c
b1d2: 00           nop
b1d3: 1a           ld   a,(de)
b1d4: 80           add  a,b
b1d5: 40           ld   b,b
b1d6: 02           ld   (bc),a
b1d7: 85           add  a,l
b1d8: 9f           sbc  a,a
b1d9: 78           ld   a,b
b1da: 7f           ld   a,a
b1db: 7f           ld   a,a
b1dc: f6 f5        or   $F5
b1de: fa 7f 80     jp   m,$807F
b1e1: c9           ret
b1e2: 00           nop
b1e3: 10 00        djnz $B1E5
b1e5: 50           ld   d,b
b1e6: 49           ld   c,c
b1e7: 05           dec  b
b1e8: dd           db   $dd
b1e9: ff           rst  $38
b1ea: fa de 7f     jp   m,$7FDE
b1ed: f3           di
b1ee: 6f           ld   l,a
b1ef: df           rst  $18
b1f0: d0           ret  nc
b1f1: f2 02 80     jp   p,$8002
b1f4: 42           ld   b,d
b1f5: 22 06 14     ld   ($1406),hl
b1f8: ff           rst  $38
b1f9: c7           rst  $00
b1fa: f7           rst  $30
b1fb: ef           rst  $28
b1fc: bf           cp   a
b1fd: ef           rst  $28
b1fe: cf           rst  $08
b1ff: ef           rst  $28
b200: 5b           ld   e,e
b201: fd ad        xor  iyl
b203: cf           rst  $08
b204: 7f           ld   a,a
b205: fe 7e        cp   $7E
b207: e5           push hl
b208: c2 f0 10     jp   nz,$10F0
b20b: 42           ld   b,d
b20c: 82           add  a,d
b20d: c4 0c a8     call nz,$A80C
b210: fb           ei
b211: f4 7d fb     call p,$FB7D
b214: f6 77        or   $77
b216: fe fe        cp   $FE
b218: 42           ld   b,d
b219: 50           ld   d,b
b21a: 40           ld   b,b
b21b: 28 23        jr   z,$B240
b21d: 29           add  hl,hl
b21e: 86           add  a,(hl)
b21f: ba           cp   d
b220: fd           db   $fd
b221: fe 9d        cp   $9D
b223: fe 3e        cp   $3E
b225: ff           rst  $38
b226: 1f           rra
b227: f3           di
b228: 04           inc  b
b229: 60           ld   h,b
b22a: 1b           dec  de
b22b: 00           nop
b22c: 90           sub  b
b22d: 50           ld   d,b
b22e: 0a           ld   a,(bc)
b22f: 00           nop
b230: df           rst  $18
b231: ff           rst  $38
b232: bf           cp   a
b233: f6 df        or   $DF
b235: be           cp   (hl)
b236: 3f           ccf
b237: ff           rst  $38
b238: 8a           adc  a,d
b239: c1           pop  bc
b23a: 44           ld   b,h
b23b: 18 84        jr   $B1C1
b23d: 60           ld   h,b
b23e: 49           ld   c,c
b23f: 81           add  a,c
b240: ff           rst  $38
b241: 39           add  hl,sp
b242: 7f           ld   a,a
b243: f9           ld   sp,hl
b244: 7f           ld   a,a
b245: ff           rst  $38
b246: d3 f5        out  ($F5),a
b248: 08           ex   af,af'
b249: 70           ld   (hl),b
b24a: 02           ld   (bc),a
b24b: 80           add  a,b
b24c: 7d           ld   a,l
b24d: 10 0a        djnz $B259
b24f: 88           adc  a,b
b250: 9f           sbc  a,a
b251: fe 5f        cp   $5F
b253: ff           rst  $38
b254: ba           cp   d
b255: b5           or   l
b256: c9           ret
b257: ff           rst  $38
b258: cd 00 81     call $8100
b25b: 1a           ld   a,(de)
b25c: 0b           dec  bc
b25d: 58           ld   e,b
b25e: 1a           ld   a,(de)
b25f: 01 7f f9     ld   bc,$F97F
b262: f6 fe        or   $FE
b264: fe 7f        cp   $7F
b266: 65           ld   h,l
b267: ff           rst  $38
b268: 19           add  hl,de
b269: 60           ld   h,b
b26a: 8c           adc  a,h
b26b: 81           add  a,c
b26c: 47           ld   b,a
b26d: 4a           ld   c,d
b26e: 48           ld   c,b
b26f: 01 ff da     ld   bc,$DAFF
b272: bf           cp   a
b273: f7           rst  $30
b274: 3f           ccf
b275: b9           cp   c
b276: ff           rst  $38
b277: ff           rst  $38
b278: b9           cp   c
b279: 00           nop
b27a: 89           adc  a,c
b27b: 81           add  a,c
b27c: 25           dec  h
b27d: 04           inc  b
b27e: 03           inc  bc
b27f: 81           add  a,c
b280: fb           ei
b281: fa dd fb     jp   m,$FBDD
b284: fb           ei
b285: f4 7f 7c     call p,$7C7F
b288: da a1 4d     jp   c,$4DA1
b28b: 62           ld   h,d
b28c: c6 f0        add  a,$F0
b28e: 48           ld   c,b
b28f: 89           adc  a,c
b290: ff           rst  $38
b291: ff           rst  $38
b292: 9f           sbc  a,a
b293: eb           ex   de,hl
b294: fa fb 3d     jp   m,$3DFB
b297: f7           rst  $30
b298: 94           sub  h
b299: a4           and  h
b29a: 01 80 02     ld   bc,$0280
b29d: 40           ld   b,b
b29e: 01 00 dd     ld   bc,$DD00
b2a1: fe ec        cp   $EC
b2a3: fd           db   $fd
b2a4: 7f           ld   a,a
b2a5: 1f           rra
b2a6: 2f           cpl
b2a7: bf           cp   a
b2a8: 04           inc  b
b2a9: c0           ret  nz
b2aa: 02           ld   (bc),a
b2ab: 98           sbc  a,b
b2ac: 8a           adc  a,d
b2ad: 00           nop
b2ae: 80           add  a,b
b2af: 20 9b        jr   nz,$B24C
b2b1: 69           ld   l,c
b2b2: ad           xor  l
b2b3: fa 7b e9     jp   m,$E97B
b2b6: 3f           ccf
b2b7: f9           ld   sp,hl
b2b8: e4 00 02     call po,$0200
b2bb: 30 04        jr   nc,$B2C1
b2bd: 60           ld   h,b
b2be: 5c           ld   e,h
b2bf: 48           ld   c,b
b2c0: db f9        in   a,($F9)
b2c2: 27           daa
b2c3: fb           ei
b2c4: 5e           ld   e,(hl)
b2c5: 1a           ld   a,(de)
b2c6: dd           db   $dd
b2c7: f7           rst  $30
b2c8: 1b           dec  de
b2c9: 00           nop
b2ca: a2           and  d
b2cb: 82           add  a,d
b2cc: 42           ld   b,d
b2cd: 40           ld   b,b
b2ce: 65           ld   h,l
b2cf: b0           or   b
b2d0: df           rst  $18
b2d1: b9           cp   c
b2d2: 1b           dec  de
b2d3: 7b           ld   a,e
b2d4: ef           rst  $28
b2d5: 74           ld   (hl),h
b2d6: ae           xor  (hl)
b2d7: 4f           ld   c,a
b2d8: c6 50        add  a,$50
b2da: 5c           ld   e,h
b2db: 40           ld   b,b
b2dc: 00           nop
b2dd: 20 16        jr   nz,$B2F5
b2df: 40           ld   b,b
b2e0: df           rst  $18
b2e1: bd           cp   l
b2e2: ef           rst  $28
b2e3: ff           rst  $38
b2e4: af           xor  a
b2e5: ef           rst  $28
b2e6: df           rst  $18
b2e7: df           rst  $18
b2e8: 19           add  hl,de
b2e9: d4 29 32     call nc,$3229
b2ec: 0f           rrca
b2ed: c0           ret  nz
b2ee: 48           ld   c,b
b2ef: 39           add  hl,sp
b2f0: 8f           adc  a,a
b2f1: 38 7f        jr   c,$B372
b2f3: ff           rst  $38
b2f4: df           rst  $18
b2f5: bd           cp   l
b2f6: ef           rst  $28
b2f7: fd           db   $fd
b2f8: 80           add  a,b
b2f9: 20 0a        jr   nz,$B305
b2fb: 40           ld   b,b
b2fc: 4d           ld   c,l
b2fd: e0           ret  po
b2fe: 98           sbc  a,b
b2ff: 20 28        jr   nz,$B329
b301: 0c           inc  c
b302: 00           nop
b303: 60           ld   h,b
b304: 1d           dec  e
b305: 50           ld   d,b
b306: 04           inc  b
b307: 11 5a bd     ld   de,$BD5A
b30a: cf           rst  $08
b30b: ff           rst  $38
b30c: 7f           ld   a,a
b30d: f8           ret  m
b30e: 7d           ld   a,l
b30f: f7           rst  $30
b310: 80           add  a,b
b311: 8c           adc  a,h
b312: 08           ex   af,af'
b313: 56           ld   d,(hl)
b314: 9d           sbc  a,l
b315: 40           ld   b,b
b316: a4           and  h
b317: 0a           ld   a,(bc)
b318: fe b4        cp   $B4
b31a: 2e ff        ld   l,$FF
b31c: fe e3        cp   $E3
b31e: 7f           ld   a,a
b31f: f7           rst  $30
b320: 2d           dec  l
b321: 08           ex   af,af'
b322: 31 68 01     ld   sp,$0168
b325: 80           add  a,b
b326: 8b           adc  a,e
b327: 60           ld   h,b
b328: df           rst  $18
b329: fd           db   $fd
b32a: af           xor  a
b32b: b6           or   (hl)
b32c: 5f           ld   e,a
b32d: e0           ret  po
b32e: 35           dec  (hl)
b32f: ff           rst  $38
b330: 8d           adc  a,l
b331: a4           and  h
b332: 90           sub  b
b333: 51           ld   d,c
b334: a8           xor  b
b335: 50           ld   d,b
b336: 8a           adc  a,d
b337: c0           ret  nz
b338: 7f           ld   a,a
b339: f3           di
b33a: ff           rst  $38
b33b: 7f           ld   a,a
b33c: 5c           ld   e,h
b33d: f9           ld   sp,hl
b33e: fe fe        cp   $FE
b340: 48           ld   c,b
b341: 38 8b        jr   c,$B2CE
b343: 08           ex   af,af'
b344: 24           inc  h
b345: 82           add  a,d
b346: 05           dec  b
b347: 40           ld   b,b
b348: cb fc        set  7,h
b34a: fd be bb     cp   (iy-$45)
b34d: e7           rst  $20
b34e: df           rst  $18
b34f: ff           rst  $38
b350: 0a           ld   a,(bc)
b351: 00           nop
b352: 88           adc  a,b
b353: 06 84        ld   b,$84
b355: 90           sub  b
b356: 9e           sbc  a,(hl)
b357: 8c           adc  a,h
b358: 9f           sbc  a,a
b359: ed           db   $ed
b35a: ff           rst  $38
b35b: f4 ff fb     call p,$FBFF
b35e: 5f           ld   e,a
b35f: fd           db   $fd
b360: 80           add  a,b
b361: 81           add  a,c
b362: 59           ld   e,c
b363: 00           nop
b364: 4e           ld   c,(hl)
b365: 61           ld   h,c
b366: a0           and  b
b367: 00           nop
b368: df           rst  $18
b369: f7           rst  $30
b36a: 7f           ld   a,a
b36b: f6 ff        or   $FF
b36d: f9           ld   sp,hl
b36e: 2f           cpl
b36f: f6 10        or   $10
b371: c2 c8 82     jp   nz,$82C8
b374: 48           ld   c,b
b375: a1           and  c
b376: 20 00        jr   nz,$B378
b378: ff           rst  $38
b379: bd           cp   l
b37a: ff           rst  $38
b37b: 7c           ld   a,h
b37c: cf           rst  $08
b37d: fc f7 f7     call m,$F7F7
b380: 39           add  hl,sp
b381: c0           ret  nz
b382: 02           ld   (bc),a
b383: 01 18 52     ld   bc,$5218
b386: 22 00 bf     ld   ($BF00),hl
b389: b6           or   (hl)
b38a: ff           rst  $38
b38b: 5d           ld   e,l
b38c: 7f           ld   a,a
b38d: f4 7e fb     call p,$FB7E
b390: 00           nop
b391: 80           add  a,b
b392: 42           ld   b,d
b393: 41           ld   b,c
b394: 02           ld   (bc),a
b395: 00           nop
b396: 90           sub  b
b397: 01 df 21     ld   bc,$21DF
b39a: df           rst  $18
b39b: fe df        cp   $DF
b39d: bf           cp   a
b39e: bf           cp   a
b39f: ff           rst  $38
b3a0: 08           ex   af,af'
b3a1: 48           ld   c,b
b3a2: 40           ld   b,b
b3a3: a2           and  d
b3a4: 01 78 0b     ld   bc,$0B78
b3a7: 90           sub  b
b3a8: 2e d5        ld   l,$D5
b3aa: a7           and  a
b3ab: ee fe        xor  $FE
b3ad: df           rst  $18
b3ae: a6           and  (hl)
b3af: fd           db   $fd
b3b0: 5a           ld   e,d
b3b1: 80           add  a,b
b3b2: 05           dec  b
b3b3: 10 46        djnz $B3FB
b3b5: c0           ret  nz
b3b6: 81           add  a,c
b3b7: 02           ld   (bc),a
b3b8: 3d           dec  a
b3b9: fa fd df     jp   m,$DFFD
b3bc: ff           rst  $38
b3bd: ff           rst  $38
b3be: 6f           ld   l,a
b3bf: ff           rst  $38
b3c0: 08           ex   af,af'
b3c1: 12           ld   (de),a
b3c2: 80           add  a,b
b3c3: 08           ex   af,af'
b3c4: c2 20 10     jp   nz,$1020
b3c7: 4e           ld   c,(hl)
b3c8: ef           rst  $28
b3c9: dc bd fb     call c,$FBBD
b3cc: ff           rst  $38
b3cd: fa be f7     jp   m,$F7BE
b3d0: 01 01 40     ld   bc,$4001
b3d3: 10 a0        djnz $B375
b3d5: 80           add  a,b
b3d6: 16 40        ld   d,$40
b3d8: ff           rst  $38
b3d9: 7b           ld   a,e
b3da: eb           ex   de,hl
b3db: b3           or   e
b3dc: df           rst  $18
b3dd: bd           cp   l
b3de: 6e           ld   l,(hl)
b3df: fe 89        cp   $89
b3e1: 62           ld   h,d
b3e2: c0           ret  nz
b3e3: d2 2c 62     jp   nc,$622C
b3e6: 85           add  a,l
b3e7: 40           ld   b,b
b3e8: 5f           ld   e,a
b3e9: 97           sub  a
b3ea: 7f           ld   a,a
b3eb: f4 ff fe     call p,$FEFF
b3ee: 2f           cpl
b3ef: fd           db   $fd
b3f0: c4 b8 48     call nz,$48B8
b3f3: 08           ex   af,af'
b3f4: 05           dec  b
b3f5: d0           ret  nc
b3f6: 60           ld   h,b
b3f7: 1b           dec  de
b3f8: 5b           ld   e,e
b3f9: f1           pop  af
b3fa: ff           rst  $38
b3fb: ff           rst  $38
b3fc: ff           rst  $38
b3fd: d3 fa        out  ($FA),a
b3ff: d7           rst  $10
b400: f7           rst  $30
b401: b9           cp   c
b402: bf           cp   a
b403: bb           cp   e
b404: ec f7 17     call pe,$17F7
b407: f6 52        or   $52
b409: 51           ld   d,c
b40a: 88           adc  a,b
b40b: cf           rst  $08
b40c: 47           ld   b,a
b40d: 40           ld   b,b
b40e: 20 b8        jr   nz,$B3C8
b410: fd           db   $fd
b411: f3           di
b412: 2f           cpl
b413: ff           rst  $38
b414: 7f           ld   a,a
b415: bb           cp   e
b416: 76           halt
b417: fe a6        cp   $A6
b419: 95           sub  l
b41a: 0e 62        ld   c,$62
b41c: 80           add  a,b
b41d: 50           ld   d,b
b41e: 10 15        djnz $B435
b420: fe fe        cp   $FE
b422: cf           rst  $08
b423: 57           ld   d,a
b424: 6f           ld   l,a
b425: 75           ld   (hl),l
b426: ff           rst  $38
b427: ed           db   $ed
b428: 10 10        djnz $B43A
b42a: 39           add  hl,sp
b42b: 11 00 a4     ld   de,$A400
b42e: 42           ld   b,d
b42f: a0           and  b
b430: ff           rst  $38
b431: ff           rst  $38
b432: 2e ff        ld   l,$FF
b434: dc f3 bf     call c,$BFF3
b437: ff           rst  $38
b438: 2e 00        ld   l,$00
b43a: 08           ex   af,af'
b43b: c8           ret  z
b43c: ec e0 0a     call pe,$0AE0
b43f: 05           dec  b
b440: ef           rst  $28
b441: d5           push de
b442: 7f           ld   a,a
b443: ff           rst  $38
b444: e3           ex   (sp),hl
b445: b3           or   e
b446: fe ff        cp   $FF
b448: 44           ld   b,h
b449: 40           ld   b,b
b44a: 01 84 84     ld   bc,$8484
b44d: 41           ld   b,c
b44e: 06 81        ld   b,$81
b450: 77           ld   (hl),a
b451: b7           or   a
b452: 7f           ld   a,a
b453: df           rst  $18
b454: df           rst  $18
b455: cc 2e fb     call z,$FB2E
b458: 0a           ld   a,(bc)
b459: a1           and  c
b45a: 02           ld   (bc),a
b45b: 25           dec  h
b45c: 85           add  a,l
b45d: 40           ld   b,b
b45e: 41           ld   b,c
b45f: 05           dec  b
b460: ff           rst  $38
b461: fd           db   $fd
b462: af           xor  a
b463: fd           db   $fd
b464: ff           rst  $38
b465: fe fd        cp   $FD
b467: 9f           sbc  a,a
b468: 4c           ld   c,h
b469: 19           add  hl,de
b46a: 5b           ld   e,e
b46b: a1           and  c
b46c: 24           inc  h
b46d: 80           add  a,b
b46e: 1f           rra
b46f: 83           add  a,e
b470: df           rst  $18
b471: d2 d7 df     jp   nc,$DFD7
b474: fe 6f        cp   $6F
b476: dd           db   $dd
b477: ff           rst  $38
b478: 74           ld   (hl),h
b479: 76           halt
b47a: 02           ld   (bc),a
b47b: 25           dec  h
b47c: 00           nop
b47d: 90           sub  b
b47e: 20 04        jr   nz,$B484
b480: 3d           dec  a
b481: bb           cp   e
b482: 3e ae        ld   a,$AE
b484: bf           cp   a
b485: 18 ef        jr   $B476
b487: fe 04        cp   $04
b489: 80           add  a,b
b48a: 0a           ld   a,(bc)
b48b: 05           dec  b
b48c: 28 80        jr   z,$B40E
b48e: 89           adc  a,c
b48f: 89           adc  a,c
b490: 6a           ld   l,d
b491: ef           rst  $28
b492: ef           rst  $28
b493: ff           rst  $38
b494: 7b           ld   a,e
b495: bf           cp   a
b496: 9c           sbc  a,h
b497: 6f           ld   l,a
b498: a0           and  b
b499: 20 0c        jr   nz,$B4A7
b49b: 00           nop
b49c: 40           ld   b,b
b49d: 70           ld   (hl),b
b49e: 59           ld   e,c
b49f: 00           nop
b4a0: ff           rst  $38
b4a1: 78           ld   a,b
b4a2: 3e ff        ld   a,$FF
b4a4: ff           rst  $38
b4a5: f1           pop  af
b4a6: 3f           ccf
b4a7: ff           rst  $38
b4a8: 34           inc  (hl)
b4a9: 06 40        ld   b,$40
b4ab: 40           ld   b,b
b4ac: 1d           dec  e
b4ad: 10 02        djnz $B4B1
b4af: 81           add  a,c
b4b0: be           cp   (hl)
b4b1: 7f           ld   a,a
b4b2: b4           or   h
b4b3: ff           rst  $38
b4b4: ee d9        xor  $D9
b4b6: 6d           ld   l,l
b4b7: fe b2        cp   $B2
b4b9: 00           nop
b4ba: 1c           inc  e
b4bb: e4 01 f0     call po,$F001
b4be: 04           inc  b
b4bf: b8           cp   b
b4c0: ff           rst  $38
b4c1: f6 7f        or   $7F
b4c3: 5e           ld   e,(hl)
b4c4: f3           di
b4c5: eb           ex   de,hl
b4c6: 77           ld   (hl),a
b4c7: df           rst  $18
b4c8: 0a           ld   a,(bc)
b4c9: 10 08        djnz $B4D3
b4cb: 29           add  hl,hl
b4cc: 04           inc  b
b4cd: 00           nop
b4ce: 48           ld   c,b
b4cf: 09           add  hl,bc
b4d0: 67           ld   h,a
b4d1: f4 cf fe     call p,$FECF
b4d4: ff           rst  $38
b4d5: fd           db   $fd
b4d6: 3d           dec  a
b4d7: ff           rst  $38
b4d8: 08           ex   af,af'
b4d9: 41           ld   b,c
b4da: 04           inc  b
b4db: 14           inc  d
b4dc: 01 40 02     ld   bc,$0240
b4df: 8b           adc  a,e
b4e0: e9           jp   (hl)
b4e1: f5           push af
b4e2: 1a           ld   a,(de)
b4e3: 7f           ld   a,a
b4e4: fb           ei
b4e5: bd           cp   l
b4e6: e9           jp   (hl)
b4e7: fb           ei
b4e8: 40           ld   b,b
b4e9: 10 21        djnz $B50C
b4eb: 90           sub  b
b4ec: 11 c0 06     ld   de,$06C0
b4ef: 06 3b        ld   b,$3B
b4f1: bd           cp   l
b4f2: fa ff ef     jp   m,$EFFF
b4f5: bc           cp   h
b4f6: cf           rst  $08
b4f7: ff           rst  $38
b4f8: 20 ba        jr   nz,$B4B4
b4fa: 16 d2        ld   d,$D2
b4fc: 8a           adc  a,d
b4fd: 61           ld   h,c
b4fe: 86           add  a,(hl)
b4ff: 81           add  a,c
b500: 02           ld   (bc),a
b501: 02           ld   (bc),a
b502: 09           add  hl,bc
b503: 92           sub  d
b504: 43           ld   b,e
b505: 62           ld   h,d
b506: 82           add  a,d
b507: a8           xor  b
b508: ef           rst  $28
b509: 57           ld   d,a
b50a: ba           cp   d
b50b: f7           rst  $30
b50c: 9f           sbc  a,a
b50d: ed           db   $ed
b50e: 9c           sbc  a,h
b50f: ff           rst  $38
b510: 22 a0 07     ld   ($07A0),hl
b513: 02           ld   (bc),a
b514: 04           inc  b
b515: 10 00        djnz $B517
b517: 8b           adc  a,e
b518: f3           di
b519: df           rst  $18
b51a: ab           xor  e
b51b: ff           rst  $38
b51c: bf           cp   a
b51d: fd 6d        ld   iyl,iyl
b51f: 69           ld   l,c
b520: 58           ld   e,b
b521: 88           adc  a,b
b522: 20 e3        jr   nz,$B507
b524: 00           nop
b525: a2           and  d
b526: 48           ld   c,b
b527: 92           sub  d
b528: fd           db   $fd
b529: fd           db   $fd
b52a: bf           cp   a
b52b: ff           rst  $38
b52c: f7           rst  $30
b52d: fb           ei
b52e: 7f           ld   a,a
b52f: ff           rst  $38
b530: 04           inc  b
b531: 94           sub  h
b532: 61           ld   h,c
b533: 90           sub  b
b534: 32 35 5f     ld   ($5F35),a
b537: 02           ld   (bc),a
b538: 7f           ld   a,a
b539: 78           ld   a,b
b53a: fd           db   $fd
b53b: 7f           ld   a,a
b53c: ab           xor  e
b53d: de 5c        sbc  a,$5C
b53f: fb           ei
b540: e0           ret  po
b541: a8           xor  b
b542: 48           ld   c,b
b543: 84           add  a,h
b544: 84           add  a,h
b545: a0           and  b
b546: 00           nop
b547: 84           add  a,h
b548: db ea        in   a,($EA)
b54a: 7f           ld   a,a
b54b: fa ff 65     jp   m,$65FF
b54e: 5f           ld   e,a
b54f: fd           db   $fd
b550: 13           inc  de
b551: 82           add  a,d
b552: 05           dec  b
b553: c8           ret  z
b554: 40           ld   b,b
b555: e8           ret  pe
b556: 00           nop
b557: e0           ret  po
b558: f7           rst  $30
b559: 95           sub  l
b55a: fe ff        cp   $FF
b55c: f7           rst  $30
b55d: ff           rst  $38
b55e: 79           ld   a,c
b55f: cd 64 90     call $9064
b562: 03           inc  bc
b563: 49           ld   c,c
b564: 22 31 08     ld   ($0831),hl
b567: 1b           dec  de
b568: 6a           ld   l,d
b569: f9           ld   sp,hl
b56a: a8           xor  b
b56b: ff           rst  $38
b56c: fd           db   $fd
b56d: fd 65        ld   iyh,iyl
b56f: f7           rst  $30
b570: 00           nop
b571: 00           nop
b572: 02           ld   (bc),a
b573: 1f           rra
b574: 01 40 08     ld   bc,$0840
b577: 89           adc  a,c
b578: df           rst  $18
b579: 7d           ld   a,l
b57a: fe fe        cp   $FE
b57c: df           rst  $18
b57d: ff           rst  $38
b57e: 77           ld   (hl),a
b57f: fe 08        cp   $08
b581: 55           ld   d,l
b582: 0a           ld   a,(bc)
b583: 80           add  a,b
b584: 00           nop
b585: 12           ld   (de),a
b586: 18 40        jr   $B5C8
b588: 6e           ld   l,(hl)
b589: fc db bf     call m,$BFDB
b58c: ee 06        xor  $06
b58e: 2d           dec  l
b58f: bd           cp   l
b590: 26 80        ld   h,$80
b592: 06 30        ld   b,$30
b594: 81           add  a,c
b595: 40           ld   b,b
b596: 00           nop
b597: 81           add  a,c
b598: ff           rst  $38
b599: e8           ret  pe
b59a: 37           scf
b59b: ff           rst  $38
b59c: 5f           ld   e,a
b59d: f9           ld   sp,hl
b59e: 9f           sbc  a,a
b59f: ef           rst  $28
b5a0: 03           inc  bc
b5a1: 00           nop
b5a2: 00           nop
b5a3: 00           nop
b5a4: 3a b0 2d     ld   a,($2DB0)
b5a7: 84           add  a,h
b5a8: ff           rst  $38
b5a9: 51           ld   d,c
b5aa: 3f           ccf
b5ab: fe fb        cp   $FB
b5ad: bb           cp   e
b5ae: fc df c1     call m,$C1DF
b5b1: 50           ld   d,b
b5b2: 14           inc  d
b5b3: 68           ld   l,b
b5b4: 10 48        djnz $B5FE
b5b6: 15           dec  d
b5b7: ab           xor  e
b5b8: ef           rst  $28
b5b9: ed           db   $ed
b5ba: e7           rst  $20
b5bb: 7d           ld   a,l
b5bc: fe 2b        cp   $2B
b5be: fa ef 02     jp   m,$02EF
b5c1: 10 00        djnz $B5C3
b5c3: 14           inc  d
b5c4: 24           inc  h
b5c5: 40           ld   b,b
b5c6: 04           inc  b
b5c7: 84           add  a,h
b5c8: bf           cp   a
b5c9: bc           cp   h
b5ca: 9f           sbc  a,a
b5cb: bf           cp   a
b5cc: bb           cp   e
b5cd: ff           rst  $38
b5ce: 9f           sbc  a,a
b5cf: df           rst  $18
b5d0: 00           nop
b5d1: 04           inc  b
b5d2: 01 30 02     ld   bc,$0230
b5d5: 96           sub  (hl)
b5d6: 4f           ld   c,a
b5d7: 88           adc  a,b
b5d8: fe f9        cp   $F9
b5da: af           xor  a
b5db: f2 fd 37     jp   p,$37FD
b5de: ff           rst  $38
b5df: db 0b        in   a,($0B)
b5e1: 20 2c        jr   nz,$B60F
b5e3: 04           inc  b
b5e4: 98           sbc  a,b
b5e5: 60           ld   h,b
b5e6: 29           add  hl,hl
b5e7: a1           and  c
b5e8: 7f           ld   a,a
b5e9: a6           and  (hl)
b5ea: 1c           inc  e
b5eb: df           rst  $18
b5ec: 7f           ld   a,a
b5ed: e6 7b        and  $7B
b5ef: 7e           ld   a,(hl)
b5f0: 23           inc  hl
b5f1: 31 05 60     ld   sp,$6005
b5f4: 2e 90        ld   l,$90
b5f6: 8c           adc  a,h
b5f7: c2 ff bf     jp   nz,$BFFF
b5fa: 7e           ld   a,(hl)
b5fb: ff           rst  $38
b5fc: 5f           ld   e,a
b5fd: be           cp   (hl)
b5fe: 3f           ccf
b5ff: 8f           adc  a,a
b600: f6 f7        or   $F7
b602: 5f           ld   e,a
b603: f9           ld   sp,hl
b604: 7f           ld   a,a
b605: e7           rst  $20
b606: ff           rst  $38
b607: fd           db   $fd
b608: 01 88 03     ld   bc,$0388
b60b: 88           adc  a,b
b60c: ce 85        adc  a,$85
b60e: 80           add  a,b
b60f: 81           add  a,c
b610: 3f           ccf
b611: ef           rst  $28
b612: 39           add  hl,sp
b613: ab           xor  e
b614: 7f           ld   a,a
b615: bf           cp   a
b616: 6b           ld   l,e
b617: 7f           ld   a,a
b618: 40           ld   b,b
b619: a4           and  h
b61a: 89           adc  a,c
b61b: 04           inc  b
b61c: 00           nop
b61d: 00           nop
b61e: 08           ex   af,af'
b61f: 87           add  a,a
b620: ff           rst  $38
b621: bf           cp   a
b622: 7f           ld   a,a
b623: da 4d fa     jp   c,$FA4D
b626: 3f           ccf
b627: 7f           ld   a,a
b628: 00           nop
b629: 80           add  a,b
b62a: b0           or   b
b62b: 10 82        djnz $B5AF
b62d: 83           add  a,e
b62e: 03           inc  bc
b62f: 21 6f f4     ld   hl,$F46F
b632: 77           ld   (hl),a
b633: ff           rst  $38
b634: df           rst  $18
b635: 73           ld   (hl),e
b636: ff           rst  $38
b637: ff           rst  $38
b638: 06 40        ld   b,$40
b63a: 84           add  a,h
b63b: 20 08        jr   nz,$B645
b63d: d0           ret  nc
b63e: 02           ld   (bc),a
b63f: c3 f5 ff     jp   $FFF5
b642: 7e           ld   a,(hl)
b643: ff           rst  $38
b644: fe fb        cp   $FB
b646: 3f           ccf
b647: 7d           ld   a,l
b648: 23           inc  hl
b649: 00           nop
b64a: 8d           adc  a,l
b64b: 24           inc  h
b64c: 0e 58        ld   c,$58
b64e: 00           nop
b64f: 01 5f ff     ld   bc,$FF5F
b652: 4f           ld   c,a
b653: 5f           ld   e,a
b654: fb           ei
b655: fb           ei
b656: 6e           ld   l,(hl)
b657: ff           rst  $38
b658: 14           inc  d
b659: 55           ld   d,l
b65a: a4           and  h
b65b: 08           ex   af,af'
b65c: 00           nop
b65d: 88           adc  a,b
b65e: 00           nop
b65f: a7           and  a
b660: ff           rst  $38
b661: ad           xor  l
b662: 9b           sbc  a,e
b663: f7           rst  $30
b664: bf           cp   a
b665: f8           ret  m
b666: 1f           rra
b667: 6b           ld   l,e
b668: 98           sbc  a,b
b669: 24           inc  h
b66a: a1           and  c
b66b: 05           dec  b
b66c: 01 15 00     ld   bc,$0015
b66f: 44           ld   b,h
b670: ef           rst  $28
b671: fa 7f e7     jp   m,$E77F
b674: 7e           ld   a,(hl)
b675: f7           rst  $30
b676: 2f           cpl
b677: db 04        in   a,($04)
b679: 61           ld   h,c
b67a: 85           add  a,l
b67b: 10 08        djnz $B685
b67d: 95           sub  l
b67e: 1d           dec  e
b67f: 84           add  a,h
b680: cf           rst  $08
b681: bd           cp   l
b682: 5f           ld   e,a
b683: 7b           ld   a,e
b684: ff           rst  $38
b685: fe f7        cp   $F7
b687: 6b           ld   l,e
b688: 10 b0        djnz $B63A
b68a: 91           sub  c
b68b: 2e 5a        ld   l,$5A
b68d: 11 06 a2     ld   de,$A206
b690: ff           rst  $38
b691: f7           rst  $30
b692: 1f           rra
b693: df           rst  $18
b694: 7f           ld   a,a
b695: e5           push hl
b696: f6 e7        or   $E7
b698: 59           ld   e,c
b699: 50           ld   d,b
b69a: 80           add  a,b
b69b: 82           add  a,d
b69c: 20 90        jr   nz,$B62E
b69e: c8           ret  z
b69f: b3           or   e
b6a0: 6f           ld   l,a
b6a1: f5           push af
b6a2: 7f           ld   a,a
b6a3: 5b           ld   e,e
b6a4: 6f           ld   l,a
b6a5: ff           rst  $38
b6a6: eb           ex   de,hl
b6a7: 7f           ld   a,a
b6a8: 06 e0        ld   b,$E0
b6aa: 90           sub  b
b6ab: 00           nop
b6ac: 1d           dec  e
b6ad: 58           ld   e,b
b6ae: 21 03 1f     ld   hl,$1F03
b6b1: e4 3e 7f     call po,$7F3E
b6b4: ff           rst  $38
b6b5: fd 5e f7     ld   e,(iy-$09)
b6b8: 31 60 00     ld   sp,$0060
b6bb: 1a           ld   a,(de)
b6bc: 08           ex   af,af'
b6bd: 0a           ld   a,(bc)
b6be: 00           nop
b6bf: 29           add  hl,hl
b6c0: ef           rst  $28
b6c1: fe 5e        cp   $5E
b6c3: be           cp   (hl)
b6c4: ef           rst  $28
b6c5: dc e9 ff     call c,$FFE9
b6c8: 0d           dec  c
b6c9: b8           cp   b
b6ca: 00           nop
b6cb: 68           ld   l,b
b6cc: 03           inc  bc
b6cd: 60           ld   h,b
b6ce: 3f           ccf
b6cf: 4b           ld   c,e
b6d0: 7d           ld   a,l
b6d1: f3           di
b6d2: f7           rst  $30
b6d3: be           cp   (hl)
b6d4: df           rst  $18
b6d5: b1           or   c
b6d6: 3f           ccf
b6d7: ff           rst  $38
b6d8: 08           ex   af,af'
b6d9: 98           sbc  a,b
b6da: 8a           adc  a,d
b6db: 40           ld   b,b
b6dc: 08           ex   af,af'
b6dd: 01 03 01     ld   bc,$0103
b6e0: bd           cp   l
b6e1: e5           push hl
b6e2: ff           rst  $38
b6e3: b4           or   h
b6e4: dd           db   $dd
b6e5: de ef        sbc  a,$EF
b6e7: f5           push af
b6e8: 8c           adc  a,h
b6e9: f6 c0        or   $C0
b6eb: 22 12 ce     ld   ($CE12),hl
b6ee: 15           dec  d
b6ef: d4 bd fe     call nc,$FEBD
b6f2: df           rst  $18
b6f3: d5           push de
b6f4: 6f           ld   l,a
b6f5: df           rst  $18
b6f6: 43           ld   b,e
b6f7: f6 50        or   $50
b6f9: 58           ld   e,b
b6fa: 8c           adc  a,h
b6fb: 2c           inc  l
b6fc: 1c           inc  e
b6fd: 28 08        jr   z,$B707
b6ff: 92           sub  d
b700: 90           sub  b
b701: 40           ld   b,b
b702: 0a           ld   a,(bc)
b703: 05           dec  b
b704: 01 d2 8f     ld   bc,$8FD2
b707: 03           inc  bc
b708: ef           rst  $28
b709: ff           rst  $38
b70a: 6b           ld   l,e
b70b: 7f           ld   a,a
b70c: 7f           ld   a,a
b70d: fd           db   $fd
b70e: 0e ff        ld   c,$FF
b710: 21 22 83     ld   hl,$8322
b713: 20 04        jr   nz,$B719
b715: 40           ld   b,b
b716: ac           xor  h
b717: 0c           inc  c
b718: f7           rst  $30
b719: df           rst  $18
b71a: 2f           cpl
b71b: ff           rst  $38
b71c: 3b           dec  sp
b71d: e7           rst  $20
b71e: f7           rst  $30
b71f: ee 80        xor  $80
b721: 0b           dec  bc
b722: 0d           dec  c
b723: 00           nop
b724: 53           ld   d,e
b725: 91           sub  c
b726: 02           ld   (bc),a
b727: 80           add  a,b
b728: 2d           dec  l
b729: ff           rst  $38
b72a: 4f           ld   c,a
b72b: 74           ld   (hl),h
b72c: f6 bd        or   $BD
b72e: 7f           ld   a,a
b72f: ee 02        xor  $02
b731: b0           or   b
b732: 08           ex   af,af'
b733: 02           ld   (bc),a
b734: 10 60        djnz $B796
b736: 1b           dec  de
b737: 42           ld   b,d
b738: bf           cp   a
b739: fe fe        cp   $FE
b73b: bb           cp   e
b73c: ec bf ff     call pe,$FFBF
b73f: 7f           ld   a,a
b740: 96           sub  (hl)
b741: b4           or   h
b742: 38 40        jr   c,$B784
b744: 30 08        jr   nc,$B74E
b746: 0a           ld   a,(bc)
b747: 81           add  a,c
b748: 6f           ld   l,a
b749: 73           ld   (hl),e
b74a: d6 fb        sub  $FB
b74c: 7f           ld   a,a
b74d: 5b           ld   e,e
b74e: 39           add  hl,sp
b74f: 7f           ld   a,a
b750: 04           inc  b
b751: 90           sub  b
b752: 04           inc  b
b753: 18 40        jr   $B795
b755: 10 40        djnz $B797
b757: 01 ff fb     ld   bc,$FBFF
b75a: 77           ld   (hl),a
b75b: fb           ei
b75c: ff           rst  $38
b75d: f5           push af
b75e: 2f           cpl
b75f: bf           cp   a
b760: 40           ld   b,b
b761: 00           nop
b762: 02           ld   (bc),a
b763: 0c           inc  c
b764: 02           ld   (bc),a
b765: 81           add  a,c
b766: 00           nop
b767: 81           add  a,c
b768: 6f           ld   l,a
b769: f9           ld   sp,hl
b76a: 5f           ld   e,a
b76b: ff           rst  $38
b76c: de bf        sbc  a,$BF
b76e: 77           ld   (hl),a
b76f: 97           sub  a
b770: 42           ld   b,d
b771: 70           ld   (hl),b
b772: 22 01 01     ld   ($0101),hl
b775: b1           or   c
b776: 46           ld   b,(hl)
b777: 4f           ld   c,a
b778: ef           rst  $28
b779: ff           rst  $38
b77a: ff           rst  $38
b77b: ff           rst  $38
b77c: ff           rst  $38
b77d: f4 7f ff     call p,$FF7F
b780: 08           ex   af,af'
b781: e1           pop  hl
b782: 08           ex   af,af'
b783: 09           add  hl,bc
b784: 0a           ld   a,(bc)
b785: 41           ld   b,c
b786: 18 d5        jr   $B75D
b788: ff           rst  $38
b789: db 7f        in   a,($7F)
b78b: fe ff        cp   $FF
b78d: 76           halt
b78e: 6b           ld   l,e
b78f: bf           cp   a
b790: 10 a0        djnz $B732
b792: 01 88 08     ld   bc,$0888
b795: 40           ld   b,b
b796: 00           nop
b797: d4 6f 87     call nc,$876F
b79a: 4f           ld   c,a
b79b: 58           ld   e,b
b79c: 7f           ld   a,a
b79d: 57           ld   d,a
b79e: df           rst  $18
b79f: 7f           ld   a,a
b7a0: aa           xor  d
b7a1: a8           xor  b
b7a2: 80           add  a,b
b7a3: 46           ld   b,(hl)
b7a4: 49           ld   c,c
b7a5: 90           sub  b
b7a6: 01 10 7f     ld   bc,$7F10
b7a9: fb           ei
b7aa: 27           daa
b7ab: 5b           ld   e,e
b7ac: 7f           ld   a,a
b7ad: df           rst  $18
b7ae: df           rst  $18
b7af: 37           scf
b7b0: 34           inc  (hl)
b7b1: 90           sub  b
b7b2: cc c9 81     call z,$81C9
b7b5: 02           ld   (bc),a
b7b6: 82           add  a,d
b7b7: 80           add  a,b
b7b8: e7           rst  $20
b7b9: fb           ei
b7ba: 3f           ccf
b7bb: fb           ei
b7bc: ff           rst  $38
b7bd: ef           rst  $28
b7be: df           rst  $18
b7bf: f9           ld   sp,hl
b7c0: 16 d0        ld   d,$D0
b7c2: 88           adc  a,b
b7c3: 20 08        jr   nz,$B7CD
b7c5: a8           xor  b
b7c6: 00           nop
b7c7: 80           add  a,b
b7c8: ff           rst  $38
b7c9: f9           ld   sp,hl
b7ca: a7           and  a
b7cb: fd           db   $fd
b7cc: ef           rst  $28
b7cd: ef           rst  $28
b7ce: bf           cp   a
b7cf: fd           db   $fd
b7d0: 00           nop
b7d1: f0           ret  p
b7d2: e5           push hl
b7d3: 20 03        jr   nz,$B7D8
b7d5: 08           ex   af,af'
b7d6: 81           add  a,c
b7d7: 70           ld   (hl),b
b7d8: 57           ld   d,a
b7d9: ee 0f        xor  $0F
b7db: 6b           ld   l,e
b7dc: ff           rst  $38
b7dd: f4 6f be     call p,$BE6F
b7e0: 04           inc  b
b7e1: 20 8a        jr   nz,$B76D
b7e3: 81           add  a,c
b7e4: 0c           inc  c
b7e5: d0           ret  nc
b7e6: 32 11 9a     ld   ($9A11),a
b7e9: fd 5e f6     ld   e,(iy-$0a)
b7ec: df           rst  $18
b7ed: fa 57 f7     jp   m,$F757
b7f0: b0           or   b
b7f1: 20 4b        jr   nz,$B83E
b7f3: 04           inc  b
b7f4: 20 80        jr   nz,$B776
b7f6: 04           inc  b
b7f7: 08           ex   af,af'
b7f8: 7f           ld   a,a
b7f9: f4 6e ff     call p,$FF6E
b7fc: 2f           cpl
b7fd: 6f           ld   l,a
b7fe: dc cf 00     call c,$00CF
b801: f7           rst  $30
b802: ee 6f        xor  $6F
b804: ec 62 7f     call pe,$7F62
b807: ff           rst  $38
b808: 00           nop
b809: 60           ld   h,b
b80a: 08           ex   af,af'
b80b: 00           nop
b80c: 04           inc  b
b80d: 69           ld   l,c
b80e: 00           nop
b80f: 40           ld   b,b
b810: 7f           ld   a,a
b811: da 7b 6d     jp   c,$6D7B
b814: 3e f8        ld   a,$F8
b816: ff           rst  $38
b817: bf           cp   a
b818: 18 10        jr   $B82A
b81a: 08           ex   af,af'
b81b: 11 12 61     ld   de,$6112
b81e: a4           and  h
b81f: 01 ee 5f     ld   bc,$5FEE
b822: 9d           sbc  a,l
b823: 1f           rra
b824: fd           db   $fd
b825: f6 e9        or   $E9
b827: eb           ex   de,hl
b828: 04           inc  b
b829: c5           push bc
b82a: 00           nop
b82b: 00           nop
b82c: a1           and  c
b82d: a1           and  c
b82e: e0           ret  po
b82f: 84           add  a,h
b830: ff           rst  $38
b831: ff           rst  $38
b832: a3           and  e
b833: 7b           ld   a,e
b834: db 76        in   a,($76)
b836: 2f           cpl
b837: ff           rst  $38
b838: 2f           cpl
b839: 2e 50        ld   l,$50
b83b: 48           ld   c,b
b83c: 00           nop
b83d: 50           ld   d,b
b83e: 00           nop
b83f: 9a           sbc  a,d
b840: fb           ei
b841: 6f           ld   l,a
b842: ee 5b        xor  $5B
b844: ff           rst  $38
b845: eb           ex   de,hl
b846: cb f7        set  6,a
b848: 94           sub  h
b849: 38 00        jr   c,$B84B
b84b: 03           inc  bc
b84c: 04           inc  b
b84d: 34           inc  (hl)
b84e: 10 ba        djnz $B80A
b850: ff           rst  $38
b851: 75           ld   (hl),l
b852: 7f           ld   a,a
b853: fe ef        cp   $EF
b855: ff           rst  $38
b856: de df        sbc  a,$DF
b858: 28 d5        jr   z,$B82F
b85a: 00           nop
b85b: 01 14 fe     ld   bc,$FE14
b85e: 94           sub  h
b85f: 10 df        djnz $B840
b861: b2           or   d
b862: ed           db   $ed
b863: df           rst  $18
b864: ff           rst  $38
b865: de 6f        sbc  a,$6F
b867: bc           cp   h
b868: 08           ex   af,af'
b869: 80           add  a,b
b86a: 0c           inc  c
b86b: 98           sbc  a,b
b86c: 8d           adc  a,l
b86d: 81           add  a,c
b86e: 8c           adc  a,h
b86f: 00           nop
b870: 38 db        jr   c,$B84D
b872: fd           db   $fd
b873: fd           db   $fd
b874: 3e e6        ld   a,$E6
b876: fb           ei
b877: fd 70 a7     ld   (iy-$59),b
b87a: 0a           ld   a,(bc)
b87b: 89           adc  a,c
b87c: 01 52 00     ld   bc,$0052
b87f: 42           ld   b,d
b880: 4f           ld   c,a
b881: b5           or   l
b882: 3f           ccf
b883: b6           or   (hl)
b884: fa ae ef     jp   m,$EFAE
b887: bb           cp   e
b888: 00           nop
b889: d0           ret  nc
b88a: 48           ld   c,b
b88b: 45           ld   b,l
b88c: 10 c8        djnz $B856
b88e: 0a           ld   a,(bc)
b88f: 00           nop
b890: fd           db   $fd
b891: d5           push de
b892: ee 3f        xor  $3F
b894: fe af        cp   $AF
b896: b6           or   (hl)
b897: bb           cp   e
b898: 05           dec  b
b899: 28 42        jr   z,$B8DD
b89b: 98           sbc  a,b
b89c: 05           dec  b
b89d: a5           and  l
b89e: 6d           ld   l,l
b89f: 2e b3        ld   l,$B3
b8a1: df           rst  $18
b8a2: ff           rst  $38
b8a3: b5           or   l
b8a4: cb e7        set  4,a
b8a6: 3b           dec  sp
b8a7: fb           ei
b8a8: 98           sbc  a,b
b8a9: 63           ld   h,e
b8aa: 00           nop
b8ab: 81           add  a,c
b8ac: 20 c5        jr   nz,$B873
b8ae: af           xor  a
b8af: 80           add  a,b
b8b0: bf           cp   a
b8b1: f4 fe 3a     call p,$3AFE
b8b4: ea 6e dc     jp   pe,$DC6E
b8b7: fb           ei
b8b8: 02           ld   (bc),a
b8b9: 10 81        djnz $B83C
b8bb: 80           add  a,b
b8bc: c4 9c 00     call nz,$009C
b8bf: b2           or   d
b8c0: 36 ca        ld   (hl),$CA
b8c2: e9           jp   (hl)
b8c3: b7           or   a
b8c4: d2 de bf     jp   nc,$BFDE
b8c7: fe 00        cp   $00
b8c9: 90           sub  b
b8ca: 02           ld   (bc),a
b8cb: 8c           adc  a,h
b8cc: 01 a0 83     ld   bc,$83A0
b8cf: 85           add  a,l
b8d0: 17           rla
b8d1: 13           inc  de
b8d2: ff           rst  $38
b8d3: fe f8        cp   $F8
b8d5: 3d           dec  a
b8d6: f3           di
b8d7: da 20 a4     jp   c,$A420
b8da: 83           add  a,e
b8db: 21 86 91     ld   hl,$9186
b8de: 0c           inc  c
b8df: 02           ld   (bc),a
b8e0: fc af 8d     call m,$8DAF
b8e3: ff           rst  $38
b8e4: 35           dec  (hl)
b8e5: 9a           sbc  a,d
b8e6: bc           cp   h
b8e7: 17           rla
b8e8: 21 10 41     ld   hl,$4110
b8eb: 42           ld   b,d
b8ec: 51           ld   d,c
b8ed: 8d           adc  a,l
b8ee: 8d           adc  a,l
b8ef: 02           ld   (bc),a
b8f0: f8           ret  m
b8f1: fd           db   $fd
b8f2: af           xor  a
b8f3: fb           ei
b8f4: ff           rst  $38
b8f5: 1f           rra
b8f6: f2 77 a1     jp   p,$A177
b8f9: 47           ld   b,a
b8fa: ca 40 90     jp   z,$9040
b8fd: 15           dec  d
b8fe: 19           add  hl,de
b8ff: 88           adc  a,b
b900: 00           nop
b901: 01 22 10     ld   bc,$1022
b904: 08           ex   af,af'
b905: 90           sub  b
b906: 80           add  a,b
b907: 40           ld   b,b
b908: fd           db   $fd
b909: d7           rst  $10
b90a: cd 7e 9f     call $9F7E
b90d: ed           db   $ed
b90e: cf           rst  $08
b90f: ff           rst  $38
b910: 11 03 8b     ld   de,$8B03
b913: 09           add  hl,bc
b914: 18 22        jr   $B938
b916: 2a 0c db     ld   hl,($DB0C)
b919: 75           ld   (hl),l
b91a: eb           ex   de,hl
b91b: fe ff        cp   $FF
b91d: fd           db   $fd
b91e: fe 7f        cp   $7F
b920: 18 41        jr   $B963
b922: 12           ld   (de),a
b923: 05           dec  b
b924: 81           add  a,c
b925: 20 80        jr   nz,$B8A7
b927: 01 ea bf     ld   bc,$BFEA
b92a: 3f           ccf
b92b: 5f           ld   e,a
b92c: b2           or   d
b92d: ff           rst  $38
b92e: fe f5        cp   $F5
b930: 14           inc  d
b931: 8f           adc  a,a
b932: 10 b0        djnz $B8E4
b934: 03           inc  bc
b935: a1           and  c
b936: 82           add  a,d
b937: 20 e9        jr   nz,$B922
b939: a4           and  h
b93a: b9           cp   c
b93b: ef           rst  $28
b93c: 93           sub  e
b93d: d5           push de
b93e: 0c           inc  c
b93f: ff           rst  $38
b940: 17           rla
b941: b1           or   c
b942: 28 50        jr   z,$B994
b944: 47           ld   b,a
b945: 4b           ld   c,e
b946: b9           cp   c
b947: 1a           ld   a,(de)
b948: af           xor  a
b949: ff           rst  $38
b94a: 76           halt
b94b: ef           rst  $28
b94c: fe bf        cp   $BF
b94e: fe ff        cp   $FF
b950: 18 80        jr   $B8D2
b952: 26 33        ld   h,$33
b954: 46           ld   b,(hl)
b955: 08           ex   af,af'
b956: 40           ld   b,b
b957: 70           ld   (hl),b
b958: 8b           adc  a,e
b959: f7           rst  $30
b95a: f7           rst  $30
b95b: be           cp   (hl)
b95c: ff           rst  $38
b95d: a7           and  a
b95e: 39           add  hl,sp
b95f: fc 09 28     call m,$2809
b962: 03           inc  bc
b963: 80           add  a,b
b964: b0           or   b
b965: 16 d1        ld   d,$D1
b967: 24           inc  h
b968: fc ff b9     call m,$B9FF
b96b: ff           rst  $38
b96c: b5           or   l
b96d: fe b4        cp   $B4
b96f: de 1c        sbc  a,$1C
b971: 82           add  a,d
b972: 40           ld   b,b
b973: 58           ld   e,b
b974: 20 4d        jr   nz,$B9C3
b976: 30 80        jr   nc,$B8F8
b978: dd           db   $dd
b979: fe ee        cp   $EE
b97b: 7d           ld   a,l
b97c: 9c           sbc  a,h
b97d: f2 fe fe     jp   p,$FEFE
b980: 39           add  hl,sp
b981: 00           nop
b982: e2 2e 00     jp   po,$002E
b985: c8           ret  z
b986: 43           ld   b,e
b987: 60           ld   h,b
b988: c6 cd        add  a,$CD
b98a: 9b           sbc  a,e
b98b: f7           rst  $30
b98c: e5           push hl
b98d: b3           or   e
b98e: ff           rst  $38
b98f: fd ac        xor  iyh
b991: 00           nop
b992: 2f           cpl
b993: 10 01        djnz $B996
b995: e1           pop  hl
b996: 02           ld   (bc),a
b997: 02           ld   (bc),a
b998: bf           cp   a
b999: a5           and  l
b99a: 9f           sbc  a,a
b99b: fd           db   $fd
b99c: d8           ret  c
b99d: 7f           ld   a,a
b99e: e9           jp   (hl)
b99f: 3f           ccf
b9a0: 11 21 01     ld   de,$0121
b9a3: 10 00        djnz $B9A5
b9a5: 55           ld   d,l
b9a6: 29           add  hl,hl
b9a7: 24           inc  h
b9a8: e5           push hl
b9a9: f8           ret  m
b9aa: fd           db   $fd
b9ab: fb           ei
b9ac: df           rst  $18
b9ad: 5f           ld   e,a
b9ae: af           xor  a
b9af: 56           ld   d,(hl)
b9b0: 04           inc  b
b9b1: 42           ld   b,d
b9b2: 46           ld   b,(hl)
b9b3: 2d           dec  l
b9b4: a0           and  b
b9b5: 60           ld   h,b
b9b6: 91           sub  c
b9b7: 81           add  a,c
b9b8: 31 6f ef     ld   sp,$EF6F
b9bb: ff           rst  $38
b9bc: db 74        in   a,($74)
b9be: b6           or   (hl)
b9bf: 9f           sbc  a,a
b9c0: 68           ld   l,b
b9c1: b9           cp   c
b9c2: 00           nop
b9c3: 04           inc  b
b9c4: 20 d0        jr   nz,$B996
b9c6: 01 82 ed     ld   bc,$ED82
b9c9: ed 6d        reti
b9cb: 0e ff        ld   c,$FF
b9cd: 7d           ld   a,l
b9ce: 76           halt
b9cf: af           xor  a
b9d0: a9           xor  c
b9d1: 21 44 00     ld   hl,$0044
b9d4: 20 90        jr   nz,$B966
b9d6: 0b           dec  bc
b9d7: 00           nop
b9d8: ba           cp   d
b9d9: ce d9        adc  a,$D9
b9db: ef           rst  $28
b9dc: eb           ex   de,hl
b9dd: bb           cp   e
b9de: f1           pop  af
b9df: af           xor  a
b9e0: 1d           dec  e
b9e1: 12           ld   (de),a
b9e2: 0c           inc  c
b9e3: 02           ld   (bc),a
b9e4: 2c           inc  l
b9e5: 83           add  a,e
b9e6: a0           and  b
b9e7: 08           ex   af,af'
b9e8: f9           ld   sp,hl
b9e9: eb           ex   de,hl
b9ea: f5           push af
b9eb: fb           ei
b9ec: 3f           ccf
b9ed: f7           rst  $30
b9ee: fa af b8     jp   m,$B8AF
b9f1: 94           sub  h
b9f2: 02           ld   (bc),a
b9f3: 4d           ld   c,l
b9f4: 94           sub  h
b9f5: 92           sub  d
b9f6: 08           ex   af,af'
b9f7: 03           inc  bc
b9f8: fb           ei
b9f9: ef           rst  $28
b9fa: ff           rst  $38
b9fb: fd 74 5d     ld   (iy+$5d),h
b9fe: f0           ret  p
b9ff: ef           rst  $28
ba00: f9           ld   sp,hl
ba01: 51           ld   d,c
ba02: db fd        in   a,($FD)
ba04: 82           add  a,d
ba05: ef           rst  $28
ba06: 17           rla
ba07: f3           di
ba08: 15           dec  d
ba09: 4a           ld   c,d
ba0a: 08           ex   af,af'
ba0b: 92           sub  d
ba0c: 46           ld   b,(hl)
ba0d: 30 08        jr   nc,$BA17
ba0f: 16 fb        ld   d,$FB
ba11: 79           ld   a,c
ba12: e3           ex   (sp),hl
ba13: d7           rst  $10
ba14: 3e 67        ld   a,$67
ba16: 7b           ld   a,e
ba17: f7           rst  $30
ba18: 98           sbc  a,b
ba19: 28 0c        jr   z,$BA27
ba1b: 5a           ld   e,d
ba1c: 05           dec  b
ba1d: 90           sub  b
ba1e: 07           rlca
ba1f: e1           pop  hl
ba20: df           rst  $18
ba21: ca db d3     jp   z,$D3DB
ba24: 7f           ld   a,a
ba25: b8           cp   b
ba26: fb           ei
ba27: ff           rst  $38
ba28: 0d           dec  c
ba29: 40           ld   b,b
ba2a: 03           inc  bc
ba2b: 20 03        jr   nz,$BA30
ba2d: b2           or   d
ba2e: 26 07        ld   h,$07
ba30: cf           rst  $08
ba31: b5           or   l
ba32: ef           rst  $28
ba33: ff           rst  $38
ba34: 8f           adc  a,a
ba35: a3           and  e
ba36: 3d           dec  a
ba37: fb           ei
ba38: 1b           dec  de
ba39: 31 0e 82     ld   sp,$820E
ba3c: 00           nop
ba3d: 40           ld   b,b
ba3e: c2 42 fb     jp   nz,$FB42
ba41: cd ff fd     call $FDFF
ba44: 37           scf
ba45: bb           cp   e
ba46: ef           rst  $28
ba47: 7c           ld   a,h
ba48: 08           ex   af,af'
ba49: 28 04        jr   z,$BA4F
ba4b: 11 15 90     ld   de,$9015
ba4e: 22 41 7b     ld   ($7B41),hl
ba51: f1           pop  af
ba52: ff           rst  $38
ba53: f9           ld   sp,hl
ba54: 79           ld   a,c
ba55: b1           or   c
ba56: 4f           ld   c,a
ba57: ff           rst  $38
ba58: b8           cp   b
ba59: c0           ret  nz
ba5a: 08           ex   af,af'
ba5b: 88           adc  a,b
ba5c: 04           inc  b
ba5d: 48           ld   c,b
ba5e: 02           ld   (bc),a
ba5f: 92           sub  d
ba60: 7d           ld   a,l
ba61: f6 fb        or   $FB
ba63: f3           di
ba64: 9f           sbc  a,a
ba65: b7           or   a
ba66: 77           ld   (hl),a
ba67: f3           di
ba68: 81           add  a,c
ba69: 70           ld   (hl),b
ba6a: 40           ld   b,b
ba6b: 08           ex   af,af'
ba6c: 07           rlca
ba6d: 40           ld   b,b
ba6e: 06 50        ld   b,$50
ba70: bf           cp   a
ba71: de f7        sbc  a,$F7
ba73: 7b           ld   a,e
ba74: 3f           ccf
ba75: bf           cp   a
ba76: 95           sub  l
ba77: ff           rst  $38
ba78: 8a           adc  a,d
ba79: 30 00        jr   nc,$BA7B
ba7b: 90           sub  b
ba7c: 29           add  hl,hl
ba7d: 60           ld   h,b
ba7e: cf           rst  $08
ba7f: 03           inc  bc
ba80: 9f           sbc  a,a
ba81: fa 0f fa     jp   m,$FA0F
ba84: fb           ei
ba85: 2d           dec  l
ba86: 57           ld   d,a
ba87: f9           ld   sp,hl
ba88: 08           ex   af,af'
ba89: 90           sub  b
ba8a: 00           nop
ba8b: 88           adc  a,b
ba8c: 00           nop
ba8d: 40           ld   b,b
ba8e: 1c           inc  e
ba8f: 04           inc  b
ba90: 6a           ld   l,d
ba91: ee 27        xor  $27
ba93: c5           push bc
ba94: bf           cp   a
ba95: db c7        in   a,($C7)
ba97: f3           di
ba98: 80           add  a,b
ba99: 80           add  a,b
ba9a: 02           ld   (bc),a
ba9b: 94           sub  h
ba9c: c0           ret  nz
ba9d: 04           inc  b
ba9e: 81           add  a,c
ba9f: 12           ld   (de),a
baa0: fe ed        cp   $ED
baa2: c7           rst  $00
baa3: ff           rst  $38
baa4: 3f           ccf
baa5: ed b3        otir
baa7: dd           db   $dd
baa8: 20 60        jr   nz,$BB0A
baaa: 84           add  a,h
baab: 00           nop
baac: 20 4f        jr   nz,$BAFD
baae: 03           inc  bc
baaf: 21 9f 7b     ld   hl,$7B9F
bab2: df           rst  $18
bab3: f5           push af
bab4: fb           ei
bab5: e7           rst  $20
bab6: ec 77 00     call pe,$0077
bab9: 04           inc  b
baba: 13           inc  de
babb: 00           nop
babc: 01 e0 c4     ld   bc,$C4E0
babf: 08           ex   af,af'
bac0: ff           rst  $38
bac1: de df        sbc  a,$DF
bac3: 3f           ccf
bac4: df           rst  $18
bac5: f3           di
bac6: 7f           ld   a,a
bac7: f4 81 05     call p,$0581
baca: 09           add  hl,bc
bacb: 20 10        jr   nz,$BADD
bacd: 20 14        jr   nz,$BAE3
bacf: 20 fa        jr   nz,$BACB
bad1: a3           and  e
bad2: b7           or   a
bad3: 7e           ld   a,(hl)
bad4: ff           rst  $38
bad5: 67           ld   h,a
bad6: ea f6 6a     jp   pe,$6AF6
bad9: d0           ret  nc
bada: 03           inc  bc
badb: 02           ld   (bc),a
badc: 0b           dec  bc
badd: 82           add  a,d
bade: 52           ld   d,d
badf: 96           sub  (hl)
bae0: dc 86 ef     call c,$EF86
bae3: b7           or   a
bae4: 7e           ld   a,(hl)
bae5: b6           or   (hl)
bae6: 3f           ccf
bae7: fb           ei
bae8: 94           sub  h
bae9: f0           ret  p
baea: 09           add  hl,bc
baeb: 01 25 a0     ld   bc,$A025
baee: 26 00        ld   h,$00
baf0: ff           rst  $38
baf1: fe 8d        cp   $8D
baf3: bd           cp   l
baf4: f8           ret  m
baf5: ff           rst  $38
baf6: 3a fd 2b     ld   a,($2BFD)
baf9: 00           nop
bafa: 10 14        djnz $BB10
bafc: 81           add  a,c
bafd: 32 02 80     ld   ($8002),a
bb00: 58           ld   e,b
bb01: 01 0c 00     ld   bc,$000C
bb04: 96           sub  (hl)
bb05: a1           and  c
bb06: 05           dec  b
bb07: 4c           ld   c,h
bb08: 1c           inc  e
bb09: e7           rst  $20
bb0a: c5           push bc
bb0b: db d7        in   a,($D7)
bb0d: d6 0d        sub  $0D
bb0f: fb           ei
bb10: 10 10        djnz $BB22
bb12: 40           ld   b,b
bb13: 20 00        jr   nz,$BB15
bb15: 80           add  a,b
bb16: 06 22        ld   b,$22
bb18: fe da        cp   $DA
bb1a: df           rst  $18
bb1b: ff           rst  $38
bb1c: f6 e6        or   $E6
bb1e: be           cp   (hl)
bb1f: df           rst  $18
bb20: 18 22        jr   $BB44
bb22: 04           inc  b
bb23: 0b           dec  bc
bb24: 49           ld   c,c
bb25: 24           inc  h
bb26: 5a           ld   e,d
bb27: 41           ld   b,c
bb28: f9           ld   sp,hl
bb29: f7           rst  $30
bb2a: ca ff 9d     jp   z,$9DFF
bb2d: fd           db   $fd
bb2e: 9f           sbc  a,a
bb2f: fc 40 90     call m,$9040
bb32: 00           nop
bb33: c8           ret  z
bb34: 15           dec  d
bb35: 40           ld   b,b
bb36: 02           ld   (bc),a
bb37: 20 ff        jr   nz,$BB38
bb39: fb           ei
bb3a: ff           rst  $38
bb3b: e7           rst  $20
bb3c: 7f           ld   a,a
bb3d: 7f           ld   a,a
bb3e: a4           and  h
bb3f: dd           db   $dd
bb40: 99           sbc  a,c
bb41: 24           inc  h
bb42: 03           inc  bc
bb43: e8           ret  pe
bb44: 80           add  a,b
bb45: 60           ld   h,b
bb46: 18 10        jr   $BB58
bb48: db 78        in   a,($78)
bb4a: af           xor  a
bb4b: fc 7f 73     call m,$737F
bb4e: c8           ret  z
bb4f: 7f           ld   a,a
bb50: 44           ld   b,h
bb51: 50           ld   d,b
bb52: 00           nop
bb53: 00           nop
bb54: 91           sub  c
bb55: 00           nop
bb56: 10 80        djnz $BAD8
bb58: af           xor  a
bb59: ed           db   $ed
bb5a: be           cp   (hl)
bb5b: db ff        in   a,($FF)
bb5d: fa 2f fb     jp   m,$FB2F
bb60: 3b           dec  sp
bb61: aa           xor  d
bb62: 0a           ld   a,(bc)
bb63: 23           inc  hl
bb64: 44           ld   b,h
bb65: 10 c1        djnz $BB28
bb67: 10 df        djnz $BB48
bb69: 47           ld   b,a
bb6a: 5b           ld   e,e
bb6b: ff           rst  $38
bb6c: 9f           sbc  a,a
bb6d: fd           db   $fd
bb6e: dd           db   $dd
bb6f: ea 53 44     jp   pe,$4453
bb72: 07           rlca
bb73: e0           ret  po
bb74: 04           inc  b
bb75: 80           add  a,b
bb76: 02           ld   (bc),a
bb77: dc ff fb     call c,$FBFF
bb7a: 9e           sbc  a,(hl)
bb7b: 77           ld   (hl),a
bb7c: bd           cp   l
bb7d: fb           ei
bb7e: 1f           rra
bb7f: ff           rst  $38
bb80: 10 80        djnz $BB02
bb82: 04           inc  b
bb83: 70           ld   (hl),b
bb84: 04           inc  b
bb85: 40           ld   b,b
bb86: 20 25        jr   nz,$BBAD
bb88: 2d           dec  l
bb89: fd           db   $fd
bb8a: 4f           ld   c,a
bb8b: be           cp   (hl)
bb8c: dd           db   $dd
bb8d: 7f           ld   a,a
bb8e: ee b7        xor  $B7
bb90: 00           nop
bb91: c3 43 a0     jp   $A043
bb94: 40           ld   b,b
bb95: 68           ld   l,b
bb96: 1d           dec  e
bb97: 00           nop
bb98: 9f           sbc  a,a
bb99: fb           ei
bb9a: e9           jp   (hl)
bb9b: 7f           ld   a,a
bb9c: ff           rst  $38
bb9d: 7e           ld   a,(hl)
bb9e: de f9        sbc  a,$F9
bba0: 1a           ld   a,(de)
bba1: 92           sub  d
bba2: 00           nop
bba3: 20 25        jr   nz,$BBCA
bba5: 02           ld   (bc),a
bba6: 04           inc  b
bba7: 80           add  a,b
bba8: d5           push de
bba9: 75           ld   (hl),l
bbaa: db ff        in   a,($FF)
bbac: 9f           sbc  a,a
bbad: f7           rst  $30
bbae: a6           and  (hl)
bbaf: fe 41        cp   $41
bbb1: ae           xor  (hl)
bbb2: 08           ex   af,af'
bbb3: 30 00        jr   nc,$BBB5
bbb5: 60           ld   h,b
bbb6: 85           add  a,l
bbb7: c4 df 72     call nz,$72DF
bbba: 8b           adc  a,e
bbbb: 7f           ld   a,a
bbbc: ff           rst  $38
bbbd: 8d           adc  a,l
bbbe: bf           cp   a
bbbf: f8           ret  m
bbc0: 18 c1        jr   $BB83
bbc2: 40           ld   b,b
bbc3: 20 01        jr   nz,$BBC6
bbc5: 12           ld   (de),a
bbc6: 8a           adc  a,d
bbc7: 40           ld   b,b
bbc8: e9           jp   (hl)
bbc9: b8           cp   b
bbca: fd           db   $fd
bbcb: f7           rst  $30
bbcc: db f2        in   a,($F2)
bbce: ef           rst  $28
bbcf: 7b           ld   a,e
bbd0: 20 84        jr   nz,$BB56
bbd2: 2c           inc  l
bbd3: 00           nop
bbd4: 00           nop
bbd5: 04           inc  b
bbd6: 09           add  hl,bc
bbd7: 90           sub  b
bbd8: de fc        sbc  a,$FC
bbda: 67           ld   h,a
bbdb: fa af f3     jp   m,$F3AF
bbde: 4d           ld   c,l
bbdf: cd 00 80     call $8000
bbe2: 0a           ld   a,(bc)
bbe3: 60           ld   h,b
bbe4: 8c           adc  a,h
bbe5: 40           ld   b,b
bbe6: 02           ld   (bc),a
bbe7: 80           add  a,b
bbe8: 7e           ld   a,(hl)
bbe9: ec ff ef     call pe,$EFFF
bbec: fe 7a        cp   $7A
bbee: e7           rst  $20
bbef: ff           rst  $38
bbf0: 04           inc  b
bbf1: 50           ld   d,b
bbf2: 10 14        djnz $BC08
bbf4: 04           inc  b
bbf5: f4 4c 96     call p,$964C
bbf8: bf           cp   a
bbf9: ff           rst  $38
bbfa: 53           ld   d,e
bbfb: 5d           ld   e,l
bbfc: af           xor  a
bbfd: b7           or   a
bbfe: 7f           ld   a,a
bbff: ed           db   $ed
bc00: ff           rst  $38
bc01: bb           cp   e
bc02: cd fb ff     call $FFFB
bc05: fb           ei
bc06: 3f           ccf
bc07: b9           cp   c
bc08: 04           inc  b
bc09: 80           add  a,b
bc0a: 6a           ld   l,d
bc0b: 54           ld   d,h
bc0c: 40           ld   b,b
bc0d: d4 50 86     call nc,$8650
bc10: ff           rst  $38
bc11: e7           rst  $20
bc12: dd           db   $dd
bc13: ff           rst  $38
bc14: ef           rst  $28
bc15: ff           rst  $38
bc16: 9f           sbc  a,a
bc17: b5           or   l
bc18: 08           ex   af,af'
bc19: 10 4a        djnz $BC65
bc1b: 03           inc  bc
bc1c: 54           ld   d,h
bc1d: 52           ld   d,d
bc1e: 08           ex   af,af'
bc1f: 3e ff        ld   a,$FF
bc21: fb           ei
bc22: ee fe        xor  $FE
bc24: ab           xor  e
bc25: bb           cp   e
bc26: 79           ld   a,c
bc27: df           rst  $18
bc28: 44           ld   b,h
bc29: 88           adc  a,b
bc2a: 80           add  a,b
bc2b: 00           nop
bc2c: 80           add  a,b
bc2d: 61           ld   h,c
bc2e: 00           nop
bc2f: 11 ff f6     ld   de,$F6FF
bc32: fe bf        cp   $BF
bc34: be           cp   (hl)
bc35: ec 7e ee     call pe,$EE7E
bc38: 06 1b        ld   b,$1B
bc3a: 10 89        djnz $BBC5
bc3c: 01 a2 40     ld   bc,$40A2
bc3f: 24           inc  h
bc40: ef           rst  $28
bc41: e3           ex   (sp),hl
bc42: c9           ret
bc43: fe 7f        cp   $7F
bc45: d5           push de
bc46: 6e           ld   l,(hl)
bc47: ff           rst  $38
bc48: 42           ld   b,d
bc49: 82           add  a,d
bc4a: 05           dec  b
bc4b: 21 62 19     ld   hl,$1962
bc4e: 4d           ld   c,l
bc4f: 88           adc  a,b
bc50: ff           rst  $38
bc51: ba           cp   d
bc52: ef           rst  $28
bc53: f3           di
bc54: de f6        sbc  a,$F6
bc56: ff           rst  $38
bc57: ae           xor  (hl)
bc58: 60           ld   h,b
bc59: 68           ld   l,b
bc5a: 12           ld   (de),a
bc5b: 00           nop
bc5c: 40           ld   b,b
bc5d: 93           sub  e
bc5e: 10 04        djnz $BC64
bc60: 9e           sbc  a,(hl)
bc61: b1           or   c
bc62: 7d           ld   a,l
bc63: f7           rst  $30
bc64: fc 5d 2d     call m,$2D5D
bc67: 9a           sbc  a,d
bc68: 42           ld   b,d
bc69: 60           ld   h,b
bc6a: 05           dec  b
bc6b: 02           ld   (bc),a
bc6c: c0           ret  nz
bc6d: 0a           ld   a,(bc)
bc6e: 02           ld   (bc),a
bc6f: 10 e7        djnz $BC58
bc71: d3 cf        out  ($CF),a
bc73: fe 4e        cp   $4E
bc75: df           rst  $18
bc76: 65           ld   h,l
bc77: fd           db   $fd
bc78: 28 03        jr   z,$BC7D
bc7a: 0a           ld   a,(bc)
bc7b: 6a           ld   l,d
bc7c: 42           ld   b,d
bc7d: ac           xor  h
bc7e: 00           nop
bc7f: 01 ff af     ld   bc,$AFFF
bc82: eb           ex   de,hl
bc83: de 3e        sbc  a,$3E
bc85: 7b           ld   a,e
bc86: 45           ld   b,l
bc87: 7f           ld   a,a
bc88: 58           ld   e,b
bc89: 04           inc  b
bc8a: 0d           dec  c
bc8b: 21 00 83     ld   hl,$8300
bc8e: 82           add  a,d
bc8f: 00           nop
bc90: 27           daa
bc91: 7b           ld   a,e
bc92: be           cp   (hl)
bc93: 7f           ld   a,a
bc94: fe fe        cp   $FE
bc96: 6d           ld   l,l
bc97: ff           rst  $38
bc98: 80           add  a,b
bc99: 00           nop
bc9a: dd           db   $dd
bc9b: 28 14        jr   z,$BCB1
bc9d: 80           add  a,b
bc9e: 81           add  a,c
bc9f: 82           add  a,d
bca0: a7           and  a
bca1: f6 ce        or   $CE
bca3: f7           rst  $30
bca4: 2e db        ld   l,$DB
bca6: aa           xor  d
bca7: e7           rst  $20
bca8: 00           nop
bca9: c0           ret  nz
bcaa: 24           inc  h
bcab: 0b           dec  bc
bcac: 40           ld   b,b
bcad: 49           ld   c,c
bcae: bb           cp   e
bcaf: 09           add  hl,bc
bcb0: fe af        cp   $AF
bcb2: ba           cp   d
bcb3: b7           or   a
bcb4: 79           ld   a,c
bcb5: 1b           dec  de
bcb6: fc be 20     call m,$20BE
bcb9: c0           ret  nz
bcba: 14           inc  d
bcbb: 08           ex   af,af'
bcbc: 08           ex   af,af'
bcbd: 65           ld   h,l
bcbe: 0c           inc  c
bcbf: 41           ld   b,c
bcc0: fa 7a 76     jp   m,$767A
bcc3: 5f           ld   e,a
bcc4: fa bf 65     jp   m,$65BF
bcc7: de 09        sbc  a,$09
bcc9: 90           sub  b
bcca: 13           inc  de
bccb: 00           nop
bccc: a8           xor  b
bccd: 00           nop
bcce: 10 87        djnz $BC57
bcd0: f6 7f        or   $7F
bcd2: 33           inc  sp
bcd3: e6 be        and  $BE
bcd5: 4d           ld   c,l
bcd6: f4 ff e1     call p,$E1FF
bcd9: 10 81        djnz $BC5C
bcdb: 48           ld   c,b
bcdc: 80           add  a,b
bcdd: c8           ret  z
bcde: 41           ld   b,c
bcdf: 42           ld   b,d
bce0: ff           rst  $38
bce1: 14           inc  d
bce2: 3d           dec  a
bce3: fe 78        cp   $78
bce5: 97           sub  a
bce6: f8           ret  m
bce7: ff           rst  $38
bce8: a0           and  b
bce9: 0d           dec  c
bcea: a1           and  c
bceb: 00           nop
bcec: 80           add  a,b
bced: 43           ld   b,e
bcee: 0a           ld   a,(bc)
bcef: 02           ld   (bc),a
bcf0: d7           rst  $10
bcf1: 4f           ld   c,a
bcf2: 99           sbc  a,c
bcf3: db e9        in   a,($E9)
bcf5: 4b           ld   c,e
bcf6: 6e           ld   l,(hl)
bcf7: cf           rst  $08
bcf8: 40           ld   b,b
bcf9: 50           ld   d,b
bcfa: 03           inc  bc
bcfb: 00           nop
bcfc: 02           ld   (bc),a
bcfd: a5           and  l
bcfe: 00           nop
bcff: 03           inc  bc
bd00: 60           ld   h,b
bd01: 00           nop
bd02: 83           add  a,e
bd03: 01 35 04     ld   bc,$0435
bd06: 62           ld   h,d
bd07: a1           and  c
bd08: bb           cp   e
bd09: 7f           ld   a,a
bd0a: ad           xor  l
bd0b: ff           rst  $38
bd0c: dc 97 8e     call c,$8E97
bd0f: d7           rst  $10
bd10: 42           ld   b,d
bd11: 10 60        djnz $BD73
bd13: c4 03 21     call nz,$2103
bd16: 44           ld   b,h
bd17: 80           add  a,b
bd18: f7           rst  $30
bd19: bf           cp   a
bd1a: b5           or   l
bd1b: 7f           ld   a,a
bd1c: 8d           adc  a,l
bd1d: ed           db   $ed
bd1e: cf           rst  $08
bd1f: c7           rst  $00
bd20: 50           ld   d,b
bd21: 40           ld   b,b
bd22: 13           inc  de
bd23: 82           add  a,d
bd24: 01 b7 02     ld   bc,$02B7
bd27: 06 bd        ld   b,$BD
bd29: ab           xor  e
bd2a: 1d           dec  e
bd2b: f7           rst  $30
bd2c: f9           ld   sp,hl
bd2d: af           xor  a
bd2e: 9f           sbc  a,a
bd2f: bf           cp   a
bd30: 06 4c        ld   b,$4C
bd32: 19           add  hl,de
bd33: 90           sub  b
bd34: 02           ld   (bc),a
bd35: 08           ex   af,af'
bd36: 09           add  hl,bc
bd37: 83           add  a,e
bd38: fe b7        cp   $B7
bd3a: 1d           dec  e
bd3b: fe ef        cp   $EF
bd3d: 76           halt
bd3e: ea ef 20     jp   pe,$20EF
bd41: 25           dec  h
bd42: 4c           ld   c,h
bd43: 34           inc  (hl)
bd44: 03           inc  bc
bd45: 18 72        jr   $BDB9
bd47: c0           ret  nz
bd48: ff           rst  $38
bd49: de 0b        sbc  a,$0B
bd4b: bf           cp   a
bd4c: df           rst  $18
bd4d: b9           cp   c
bd4e: ff           rst  $38
bd4f: df           rst  $18
bd50: 44           ld   b,h
bd51: 01 0d 15     ld   bc,$150D
bd54: 50           ld   d,b
bd55: 4d           ld   c,l
bd56: 10 00        djnz $BD58
bd58: 7c           ld   a,h
bd59: ef           rst  $28
bd5a: e4 f7 f3     call po,$F3F7
bd5d: de ee        sbc  a,$EE
bd5f: f7           rst  $30
bd60: 00           nop
bd61: 61           ld   h,c
bd62: 1c           inc  e
bd63: 11 01 28     ld   de,$2801
bd66: 24           inc  h
bd67: 80           add  a,b
bd68: de f9        sbc  a,$F9
bd6a: 7f           ld   a,a
bd6b: f7           rst  $30
bd6c: ef           rst  $28
bd6d: f9           ld   sp,hl
bd6e: 56           ld   d,(hl)
bd6f: ff           rst  $38
bd70: 00           nop
bd71: 45           ld   b,l
bd72: 86           add  a,(hl)
bd73: 94           sub  h
bd74: 00           nop
bd75: 46           ld   b,(hl)
bd76: 0b           dec  bc
bd77: 80           add  a,b
bd78: 7e           ld   a,(hl)
bd79: ee f3        xor  $F3
bd7b: ee db        xor  $DB
bd7d: df           rst  $18
bd7e: 6e           ld   l,(hl)
bd7f: 17           rla
bd80: 11 95 ba     ld   de,$BA95
bd83: 84           add  a,h
bd84: 34           inc  (hl)
bd85: 15           dec  d
bd86: 40           ld   b,b
bd87: 00           nop
bd88: 5d           ld   e,l
bd89: da cf ff     jp   c,$FFCF
bd8c: ff           rst  $38
bd8d: ff           rst  $38
bd8e: ed           db   $ed
bd8f: bf           cp   a
bd90: 02           ld   (bc),a
bd91: 10 0a        djnz $BD9D
bd93: 22 88 82     ld   ($8288),hl
bd96: 35           dec  (hl)
bd97: 80           add  a,b
bd98: ff           rst  $38
bd99: 58           ld   e,b
bd9a: 79           ld   a,c
bd9b: f2 e0 3e     jp   p,$3EE0
bd9e: b6           or   (hl)
bd9f: 7e           ld   a,(hl)
bda0: 41           ld   b,c
bda1: 00           nop
bda2: 0c           inc  c
bda3: 80           add  a,b
bda4: 20 48        jr   nz,$BDEE
bda6: c0           ret  nz
bda7: a1           and  c
bda8: 5c           ld   e,h
bda9: ef           rst  $28
bdaa: f5           push af
bdab: 36 68        ld   (hl),$68
bdad: fd           db   $fd
bdae: fe 8f        cp   $8F
bdb0: 09           add  hl,bc
bdb1: 80           add  a,b
bdb2: d0           ret  nc
bdb3: 00           nop
bdb4: 06 13        ld   b,$13
bdb6: 20 81        jr   nz,$BD39
bdb8: 6f           ld   l,a
bdb9: c3 9f 2f     jp   $2F9F
bdbc: 30 50        jr   nc,$BE0E
bdbe: 98           sbc  a,b
bdbf: ff           rst  $38
bdc0: 28 40        jr   z,$BE02
bdc2: 10 00        djnz $BDC4
bdc4: 00           nop
bdc5: 42           ld   b,d
bdc6: 2c           inc  l
bdc7: 84           add  a,h
bdc8: 9f           sbc  a,a
bdc9: fe ee        cp   $EE
bdcb: bf           cp   a
bdcc: f7           rst  $30
bdcd: 3e de        ld   a,$DE
bdcf: 93           sub  e
bdd0: 40           ld   b,b
bdd1: f4 51 00     call p,$0051
bdd4: 08           ex   af,af'
bdd5: 34           inc  (hl)
bdd6: 04           inc  b
bdd7: c1           pop  bc
bdd8: ea d9 e0     jp   pe,$E0D9
bddb: bf           cp   a
bddc: 7a           ld   a,d
bddd: a7           and  a
bdde: ea bf 51     jp   pe,$51BF
bde1: 13           inc  de
bde2: 30 18        jr   nc,$BDFC
bde4: 08           ex   af,af'
bde5: 19           add  hl,de
bde6: c2 89 39     jp   nz,$3989
bde9: 62           ld   h,d
bdea: 38 0e        jr   c,$BDFA
bdec: 4b           ld   c,e
bded: 3c           inc  a
bdee: 2d           dec  l
bdef: af           xor  a
bdf0: 40           ld   b,b
bdf1: 45           ld   b,l
bdf2: 10 b1        djnz $BDA5
bdf4: 00           nop
bdf5: 2b           dec  hl
bdf6: 06 20        ld   b,$20
bdf8: f5           push af
bdf9: bd           cp   l
bdfa: b5           or   l
bdfb: f8           ret  m
bdfc: af           xor  a
bdfd: a1           and  c
bdfe: 3a 97 ef     ld   a,($EF97)
be01: ff           rst  $38
be02: 07           rlca
be03: ff           rst  $38
be04: 8f           adc  a,a
be05: 62           ld   h,d
be06: 3b           dec  sp
be07: ef           rst  $28
be08: 90           sub  b
be09: 01 81 1c     ld   bc,$1C81
be0c: 04           inc  b
be0d: 20 09        jr   nz,$BE18
be0f: 91           sub  c
be10: 5f           ld   e,a
be11: ed           db   $ed
be12: 7f           ld   a,a
be13: df           rst  $18
be14: 6f           ld   l,a
be15: fc bf fb     call m,$FBBF
be18: 10 42        djnz $BE5C
be1a: a4           and  h
be1b: 81           add  a,c
be1c: 80           add  a,b
be1d: 00           nop
be1e: 05           dec  b
be1f: 01 5d ff     ld   bc,$FF5D
be22: 2d           dec  l
be23: fb           ei
be24: ef           rst  $28
be25: 7f           ld   a,a
be26: bf           cp   a
be27: ff           rst  $38
be28: 18 84        jr   $BDAE
be2a: 9d           sbc  a,l
be2b: 60           ld   h,b
be2c: 01 11 00     ld   bc,$0011
be2f: d0           ret  nc
be30: ef           rst  $28
be31: 9f           sbc  a,a
be32: 5d           ld   e,l
be33: e7           rst  $20
be34: ee fa        xor  $FA
be36: ff           rst  $38
be37: ff           rst  $38
be38: 08           ex   af,af'
be39: 01 89 06     ld   bc,$0689
be3c: 08           ex   af,af'
be3d: 32 48 01     ld   ($0148),a
be40: ff           rst  $38
be41: fa 0f ff     jp   m,$FF0F
be44: 7f           ld   a,a
be45: f5           push af
be46: 07           rlca
be47: 79           ld   a,c
be48: 08           ex   af,af'
be49: 41           ld   b,c
be4a: 0c           inc  c
be4b: 34           inc  (hl)
be4c: 02           ld   (bc),a
be4d: 42           ld   b,d
be4e: 0a           ld   a,(bc)
be4f: 00           nop
be50: df           rst  $18
be51: f7           rst  $30
be52: 3f           ccf
be53: fb           ei
be54: df           rst  $18
be55: be           cp   (hl)
be56: d9           exx
be57: f5           push af
be58: 44           ld   b,h
be59: 90           sub  b
be5a: 04           inc  b
be5b: 80           add  a,b
be5c: 60           ld   h,b
be5d: c1           pop  bc
be5e: 4d           ld   c,l
be5f: 05           dec  b
be60: 7f           ld   a,a
be61: fb           ei
be62: 57           ld   d,a
be63: ff           rst  $38
be64: 5f           ld   e,a
be65: 7f           ld   a,a
be66: 9a           sbc  a,d
be67: ff           rst  $38
be68: 86           add  a,(hl)
be69: b0           or   b
be6a: 86           add  a,(hl)
be6b: 04           inc  b
be6c: 10 c0        djnz $BE2E
be6e: 88           adc  a,b
be6f: 00           nop
be70: 5f           ld   e,a
be71: f5           push af
be72: 1b           dec  de
be73: 4e           ld   c,(hl)
be74: 5f           ld   e,a
be75: dc 82 dd     call c,$DD82
be78: 01 e3 84     ld   bc,$84E3
be7b: 30 40        jr   nc,$BEBD
be7d: 89           adc  a,c
be7e: 03           inc  bc
be7f: 02           ld   (bc),a
be80: ff           rst  $38
be81: dd           db   $dd
be82: 27           daa
be83: bc           cp   h
be84: f5           push af
be85: f4 dc fb     call p,$FBDC
be88: 02           ld   (bc),a
be89: a2           and  d
be8a: 80           add  a,b
be8b: 0c           inc  c
be8c: 03           inc  bc
be8d: 1a           ld   a,(de)
be8e: 69           ld   l,c
be8f: 01 b9 3d     ld   bc,$3DB9
be92: 53           ld   d,e
be93: fe 7f        cp   $7F
be95: 8c           adc  a,h
be96: 7e           ld   a,(hl)
be97: cc 44 40     call z,$4044
be9a: 8a           adc  a,d
be9b: 10 22        djnz $BEBF
be9d: a0           and  b
be9e: 0b           dec  bc
be9f: 85           add  a,l
bea0: ee bb        xor  $BB
bea2: 6b           ld   l,e
bea3: ff           rst  $38
bea4: fd           db   $fd
bea5: f7           rst  $30
bea6: 3f           ccf
bea7: a9           xor  c
bea8: 08           ex   af,af'
bea9: c0           ret  nz
beaa: 97           sub  a
beab: 80           add  a,b
beac: 20 43        jr   nz,$BEF1
beae: 10 40        djnz $BEF0
beb0: 7d           ld   a,l
beb1: b2           or   d
beb2: cd ee 9d     call $9DEE
beb5: fe 7f        cp   $7F
beb7: dd           db   $dd
beb8: 08           ex   af,af'
beb9: 40           ld   b,b
beba: 8a           adc  a,d
bebb: 04           inc  b
bebc: 01 42 0a     ld   bc,$0A42
bebf: 00           nop
bec0: a3           and  e
bec1: 6f           ld   l,a
bec2: 37           scf
bec3: ff           rst  $38
bec4: ab           xor  e
bec5: f9           ld   sp,hl
bec6: 7d           ld   a,l
bec7: fe 00        cp   $00
bec9: 00           nop
beca: 80           add  a,b
becb: b0           or   b
becc: 00           nop
becd: 72           ld   (hl),d
bece: 00           nop
becf: 81           add  a,c
bed0: af           xor  a
bed1: e4 7f f9     call po,$F97F
bed4: 47           ld   b,a
bed5: fe 9b        cp   $9B
bed7: 6d           ld   l,l
bed8: 10 68        djnz $BF42
beda: 8d           adc  a,l
bedb: 00           nop
bedc: 56           ld   d,(hl)
bedd: c0           ret  nz
bede: 98           sbc  a,b
bedf: 00           nop
bee0: 4e           ld   c,(hl)
bee1: 57           ld   d,a
bee2: aa           xor  d
bee3: fb           ei
bee4: 6d           ld   l,l
bee5: fa 5e 7f     jp   m,$7F5E
bee8: 00           nop
bee9: 06 82        ld   b,$82
beeb: 84           add  a,h
beec: cb 27        sla  a
beee: 84           add  a,h
beef: 00           nop
bef0: ed           db   $ed
bef1: b6           or   (hl)
bef2: 53           ld   d,e
bef3: fd f9        ld   sp,iy
bef5: 7f           ld   a,a
bef6: 2e eb        ld   l,$EB
bef8: 08           ex   af,af'
bef9: c0           ret  nz
befa: 00           nop
befb: 0c           inc  c
befc: 02           ld   (bc),a
befd: d0           ret  nc
befe: 05           dec  b
beff: 80           add  a,b
bf00: 00           nop
bf01: f0           ret  p
bf02: a2           and  d
bf03: 40           ld   b,b
bf04: a8           xor  b
bf05: 48           ld   c,b
bf06: 02           ld   (bc),a
bf07: 01 fb ff     ld   bc,$FFFB
bf0a: 38 d8        jr   c,$BEE4
bf0c: ff           rst  $38
bf0d: fd           db   $fd
bf0e: e6 bb        and  $BB
bf10: 22 38 87     ld   ($8738),hl
bf13: 10 0b        djnz $BF20
bf15: 88           adc  a,b
bf16: 09           add  hl,bc
bf17: 40           ld   b,b
bf18: ff           rst  $38
bf19: f6 5f        or   $5F
bf1b: fd           db   $fd
bf1c: 4f           ld   c,a
bf1d: f6 af        or   $AF
bf1f: fd           db   $fd
bf20: 0c           inc  c
bf21: 50           ld   d,b
bf22: 20 21        jr   nz,$BF45
bf24: 02           ld   (bc),a
bf25: 40           ld   b,b
bf26: 0c           inc  c
bf27: 0a           ld   a,(bc)
bf28: ce b7        adc  a,$B7
bf2a: 7f           ld   a,a
bf2b: f7           rst  $30
bf2c: eb           ex   de,hl
bf2d: fa cf 73     jp   m,$73CF
bf30: 20 60        jr   nz,$BF92
bf32: 81           add  a,c
bf33: 00           nop
bf34: 02           ld   (bc),a
bf35: 50           ld   d,b
bf36: 83           add  a,e
bf37: 51           ld   d,c
bf38: fe 62        cp   $62
bf3a: 9a           sbc  a,d
bf3b: c7           rst  $00
bf3c: df           rst  $18
bf3d: fd           db   $fd
bf3e: 9f           sbc  a,a
bf3f: f5           push af
bf40: 00           nop
bf41: 90           sub  b
bf42: 01 00 02     ld   bc,$0200
bf45: d1           pop  de
bf46: 09           add  hl,bc
bf47: 00           nop
bf48: ff           rst  $38
bf49: fb           ei
bf4a: 2f           cpl
bf4b: f5           push af
bf4c: 79           ld   a,c
bf4d: fe bf        cp   $BF
bf4f: 7f           ld   a,a
bf50: 8a           adc  a,d
bf51: 84           add  a,h
bf52: a2           and  d
bf53: a2           and  d
bf54: 08           ex   af,af'
bf55: b0           or   b
bf56: 02           ld   (bc),a
bf57: 01 fd f9     ld   bc,$F9FD
bf5a: 1d           dec  e
bf5b: fc 8f f9     call m,$F98F
bf5e: 7e           ld   a,(hl)
bf5f: fb           ei
bf60: 00           nop
bf61: 11 c8 80     ld   de,$80C8
bf64: 0c           inc  c
bf65: 80           add  a,b
bf66: 09           add  hl,bc
bf67: 86           add  a,(hl)
bf68: d6 eb        sub  $EB
bf6a: 0f           rrca
bf6b: d3 4d        out  ($4D),a
bf6d: 4b           ld   c,e
bf6e: be           cp   (hl)
bf6f: af           xor  a
bf70: 09           add  hl,bc
bf71: 5c           ld   e,h
bf72: 18 01        jr   $BF75
bf74: 40           ld   b,b
bf75: 88           adc  a,b
bf76: 45           ld   b,l
bf77: a2           and  d
bf78: dd           db   $dd
bf79: 00           nop
bf7a: 33           inc  sp
bf7b: fe fc        cp   $FC
bf7d: 36 ce        ld   (hl),$CE
bf7f: f5           push af
bf80: 12           ld   (de),a
bf81: 10 94        djnz $BF17
bf83: 24           inc  h
bf84: 00           nop
bf85: 8a           adc  a,d
bf86: 15           dec  d
bf87: 85           add  a,l
bf88: bf           cp   a
bf89: fd           db   $fd
bf8a: 5b           ld   e,e
bf8b: 7f           ld   a,a
bf8c: ef           rst  $28
bf8d: d9           exx
bf8e: ce df        adc  a,$DF
bf90: 0a           ld   a,(bc)
bf91: e8           ret  pe
bf92: 96           sub  (hl)
bf93: 20 00        jr   nz,$BF95
bf95: 10 00        djnz $BF97
bf97: 86           add  a,(hl)
bf98: bb           cp   e
bf99: 3d           dec  a
bf9a: 1e fa        ld   e,$FA
bf9c: d6 ff        sub  $FF
bf9e: bf           cp   a
bf9f: f1           pop  af
bfa0: 00           nop
bfa1: 68           ld   l,b
bfa2: 00           nop
bfa3: 10 d0        djnz $BF75
bfa5: 6a           ld   l,d
bfa6: c9           ret
bfa7: c7           rst  $00
bfa8: d9           exx
bfa9: ef           rst  $28
bfaa: 7f           ld   a,a
bfab: fe f9        cp   $F9
bfad: d7           rst  $10
bfae: c5           push bc
bfaf: ff           rst  $38
bfb0: 00           nop
bfb1: 80           add  a,b
bfb2: c8           ret  z
bfb3: 01 08 30     ld   bc,$3008
bfb6: 0b           dec  bc
bfb7: a3           and  e
bfb8: 7d           ld   a,l
bfb9: d8           ret  c
bfba: 9a           sbc  a,d
bfbb: f3           di
bfbc: ef           rst  $28
bfbd: 73           ld   (hl),e
bfbe: 0f           rrca
bfbf: ff           rst  $38
bfc0: 3a 68 81     ld   a,($8168)
bfc3: 80           add  a,b
bfc4: 80           add  a,b
bfc5: 61           ld   h,c
bfc6: 19           add  hl,de
bfc7: 04           inc  b
bfc8: 9f           sbc  a,a
bfc9: f8           ret  m
bfca: 7c           ld   a,h
bfcb: 7e           ld   a,(hl)
bfcc: ae           xor  (hl)
bfcd: f2 1e ff     jp   p,$FF1E
bfd0: 85           add  a,l
bfd1: 96           sub  (hl)
bfd2: 99           sbc  a,c
bfd3: 2a 98 a2     ld   hl,($A298)
bfd6: 02           ld   (bc),a
bfd7: 10 5f        djnz $C038
bfd9: cb 3f        srl  a
bfdb: ff           rst  $38
bfdc: bb           cp   e
bfdd: 97           sub  a
bfde: 35           dec  (hl)
bfdf: f6 20        or   $20
bfe1: 89           adc  a,c
bfe2: 1d           dec  e
bfe3: 10 10        djnz $BFF5
bfe5: 10 61        djnz $C048
bfe7: 80           add  a,b
bfe8: 93           sub  e
bfe9: 30 5e        jr   nc,$C049
bfeb: f7           rst  $30
bfec: 7d           ld   a,l
bfed: ff           rst  $38
bfee: eb           ex   de,hl
bfef: d7           rst  $10
bff0: 20 22        jr   nz,$C014
bff2: 83           add  a,e
bff3: 04           inc  b
bff4: 00           nop
bff5: 88           adc  a,b
bff6: 81           add  a,c
bff7: 01 3f 5f     ld   bc,$5F3F
bffa: b3           or   e
bffb: cf           rst  $08
bffc: ae           xor  (hl)
bffd: 7f           ld   a,a
bffe: dc b7 00     call c,$00B7
