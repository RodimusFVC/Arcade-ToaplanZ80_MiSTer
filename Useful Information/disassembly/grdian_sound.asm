0000: 21 01 c8     ld   hl,$C801
0003: 36 00        ld   (hl),$00
0005: c3 ea 19     jp   $19EA
0008: d7           rst  $10
0009: 1a           ld   a,(de)
000a: 77           ld   (hl),a
000b: 23           inc  hl
000c: 13           inc  de
000d: 1a           ld   a,(de)
000e: 77           ld   (hl),a
000f: 37           scf
0010: dd 34 07     inc  (ix+$07)
0013: c0           ret  nz
0014: dd 34 08     inc  (ix+$08)
0017: c9           ret
0018: dd 7e 00     ld   a,(ix+$00)
001b: e6 07        and  $07
001d: fe 03        cp   $03
001f: 21 1c c8     ld   hl,$C81C
0022: 38 09        jr   c,$002D
0024: 21 2a c8     ld   hl,$C82A
0027: d6 03        sub  $03
0029: b7           or   a
002a: 20 01        jr   nz,$002D
002c: 37           scf
002d: 17           rla
002e: 4f           ld   c,a
002f: 17           rla
0030: 17           rla
0031: 17           rla
0032: c9           ret
0033: ff           rst  $38
0034: ff           rst  $38
0035: ff           rst  $38
0036: ff           rst  $38
0037: ff           rst  $38
0038: dd 7e 00     ld   a,(ix+$00)
003b: e6 07        and  $07
003d: fe 03        cp   $03
003f: 21 1d c8     ld   hl,$C81D
0042: 38 03        jr   c,$0047
0044: 21 28 c8     ld   hl,$C828
0047: 4f           ld   c,a
0048: 09           add  hl,bc
0049: 7e           ld   a,(hl)
004a: e6 10        and  $10
004c: 4f           ld   c,a
004d: c9           ret
004e: ff           rst  $38
004f: ff           rst  $38
0050: ff           rst  $38
0051: ff           rst  $38
0052: ff           rst  $38
0053: ff           rst  $38
0054: ff           rst  $38
0055: ff           rst  $38
0056: ff           rst  $38
0057: ff           rst  $38
0058: ff           rst  $38
0059: ff           rst  $38
005a: ff           rst  $38
005b: ff           rst  $38
005c: ff           rst  $38
005d: ff           rst  $38
005e: ff           rst  $38
005f: ff           rst  $38
0060: ff           rst  $38
0061: ff           rst  $38
0062: ff           rst  $38
0063: ff           rst  $38
0064: a6           and  (hl)
0065: ff           rst  $38
0066: f5           push af
0067: 08           ex   af,af'
0068: f5           push af
0069: c5           push bc
006a: d5           push de
006b: e5           push hl
006c: dd e5        push ix
006e: d9           exx
006f: c5           push bc
0070: d5           push de
0071: e5           push hl
0072: cd 2e 01     call $012E
0075: 21 04 c8     ld   hl,$C804
0078: 7e           ld   a,(hl)
0079: 36 01        ld   (hl),$01
007b: b7           or   a
007c: 20 06        jr   nz,$0084
007e: cd ef 02     call $02EF
0081: cd 78 04     call $0478
0084: 21 05 c8     ld   hl,$C805
0087: 34           inc  (hl)
0088: cb 46        bit  0,(hl)
008a: 20 06        jr   nz,$0092
008c: cd 6e 01     call $016E
008f: c3 98 00     jp   $0098
0092: cd a6 00     call $00A6
0095: cd f0 00     call $00F0
0098: e1           pop  hl
0099: d1           pop  de
009a: c1           pop  bc
009b: d9           exx
009c: dd e1        pop  ix
009e: e1           pop  hl
009f: d1           pop  de
00a0: c1           pop  bc
00a1: f1           pop  af
00a2: 08           ex   af,af'
00a3: f1           pop  af
00a4: ed 45        retn
00a6: 3e 0e        ld   a,$0E
00a8: 32 80 a0     ld   ($A080),a
00ab: 3a 81 a0     ld   a,($A081)
00ae: 2f           cpl
00af: 47           ld   b,a
00b0: e6 f0        and  $F0
00b2: 4f           ld   c,a
00b3: 78           ld   a,b
00b4: 07           rlca
00b5: 07           rlca
00b6: 07           rlca
00b7: 07           rlca
00b8: e6 f0        and  $F0
00ba: 47           ld   b,a
00bb: 3e 0f        ld   a,$0F
00bd: 32 80 a0     ld   ($A080),a
00c0: 3a 81 a0     ld   a,($A081)
00c3: 2f           cpl
00c4: 32 0b c8     ld   ($C80B),a
00c7: 5f           ld   e,a
00c8: e6 03        and  $03
00ca: b0           or   b
00cb: 32 07 c8     ld   ($C807),a
00ce: 7b           ld   a,e
00cf: 0f           rrca
00d0: 0f           rrca
00d1: e6 03        and  $03
00d3: b1           or   c
00d4: 32 08 c8     ld   ($C808),a
00d7: 3e 0e        ld   a,$0E
00d9: 32 90 a0     ld   ($A090),a
00dc: 3a 91 a0     ld   a,($A091)
00df: 2f           cpl
00e0: 32 09 c8     ld   ($C809),a
00e3: 3e 0f        ld   a,$0F
00e5: 32 90 a0     ld   ($A090),a
00e8: 3a 91 a0     ld   a,($A091)
00eb: 2f           cpl
00ec: 32 0a c8     ld   ($C80A),a
00ef: c9           ret
00f0: 21 02 c8     ld   hl,$C802
00f3: 36 01        ld   (hl),$01
00f5: 11 0f c8     ld   de,$C80F
00f8: 21 0c c8     ld   hl,$C80C
00fb: 7e           ld   a,(hl)
00fc: b7           or   a
00fd: 20 07        jr   nz,$0106
00ff: 3e 63        ld   a,$63
0101: 32 03 c8     ld   ($C803),a
0104: 18 22        jr   $0128
0106: 3e 02        ld   a,$02
0108: 08           ex   af,af'
0109: 23           inc  hl
010a: 3a 03 c8     ld   a,($C803)
010d: 86           add  a,(hl)
010e: 2b           dec  hl
010f: fe 64        cp   $64
0111: 30 0a        jr   nc,$011D
0113: 4f           ld   c,a
0114: 1a           ld   a,(de)
0115: 96           sub  (hl)
0116: 38 05        jr   c,$011D
0118: 12           ld   (de),a
0119: 79           ld   a,c
011a: 32 03 c8     ld   ($C803),a
011d: 01 04 00     ld   bc,$0004
0120: 09           add  hl,bc
0121: eb           ex   de,hl
0122: 09           add  hl,bc
0123: eb           ex   de,hl
0124: 08           ex   af,af'
0125: 3d           dec  a
0126: 20 e0        jr   nz,$0108
0128: 21 02 c8     ld   hl,$C802
012b: 36 00        ld   (hl),$00
012d: c9           ret
012e: 3a 0c c8     ld   a,($C80C)
0131: b7           or   a
0132: c8           ret  z
0133: 21 12 c8     ld   hl,$C812
0136: 3a 0b c8     ld   a,($C80B)
0139: 4f           ld   c,a
013a: 11 fc ff     ld   de,$FFFC
013d: 06 02        ld   b,$02
013f: cd 46 01     call $0146
0142: 19           add  hl,de
0143: 10 fa        djnz $013F
0145: c9           ret
0146: 7e           ld   a,(hl)
0147: cb 11        rl   c
0149: 38 0a        jr   c,$0155
014b: b7           or   a
014c: c8           ret  z
014d: 3d           dec  a
014e: fe 80        cp   $80
0150: 20 01        jr   nz,$0153
0152: af           xor  a
0153: 77           ld   (hl),a
0154: c9           ret
0155: fe 84        cp   $84
0157: c8           ret  z
0158: 3c           inc  a
0159: fe 04        cp   $04
015b: 20 f6        jr   nz,$0153
015d: cb ff        set  7,a
015f: 77           ld   (hl),a
0160: 23           inc  hl
0161: 34           inc  (hl)
0162: 20 03        jr   nz,$0167
0164: 35           dec  (hl)
0165: 18 05        jr   $016C
0167: 3e 26        ld   a,$26
0169: 32 00 c8     ld   ($C800),a
016c: 2b           dec  hl
016d: c9           ret
016e: 3a 00 c8     ld   a,($C800)
0171: fe ff        cp   $FF
0173: c8           ret  z
0174: 4f           ld   c,a
0175: 06 00        ld   b,$00
0177: fe fe        cp   $FE
0179: 20 05        jr   nz,$0180
017b: cd db 01     call $01DB
017e: 18 13        jr   $0193
0180: e6 3f        and  $3F
0182: 28 0f        jr   z,$0193
0184: fe 29        cp   $29
0186: 30 0b        jr   nc,$0193
0188: 5f           ld   e,a
0189: 79           ld   a,c
018a: e6 c0        and  $C0
018c: 21 cd c8     ld   hl,$C8CD
018f: 20 08        jr   nz,$0199
0191: 09           add  hl,bc
0192: 73           ld   (hl),e
0193: 3e ff        ld   a,$FF
0195: 32 00 c8     ld   ($C800),a
0198: c9           ret
0199: 4b           ld   c,e
019a: 09           add  hl,bc
019b: 70           ld   (hl),b
019c: cb 03        rlc  e
019e: 4b           ld   c,e
019f: 21 9a 07     ld   hl,$079A
01a2: 09           add  hl,bc
01a3: 4e           ld   c,(hl)
01a4: 23           inc  hl
01a5: 08           ex   af,af'
01a6: 7e           ld   a,(hl)
01a7: dd 21 31 c8  ld   ix,$C831
01ab: 06 06        ld   b,$06
01ad: dd be 19     cp   (ix+$19)
01b0: 20 1c        jr   nz,$01CE
01b2: dd cb 00 7e  bit  7,(ix+$00)
01b6: 28 16        jr   z,$01CE
01b8: 08           ex   af,af'
01b9: cb 7f        bit  7,a
01bb: 20 0c        jr   nz,$01C9
01bd: 5f           ld   e,a
01be: 3e 10        ld   a,$10
01c0: dd ae 00     xor  (ix+$00)
01c3: dd 77 00     ld   (ix+$00),a
01c6: 7b           ld   a,e
01c7: 18 04        jr   $01CD
01c9: dd cb 00 ee  set  5,(ix+$00)
01cd: 08           ex   af,af'
01ce: 11 1a 00     ld   de,$001A
01d1: dd 19        add  ix,de
01d3: 10 d8        djnz $01AD
01d5: 3c           inc  a
01d6: 0d           dec  c
01d7: 20 ce        jr   nz,$01A7
01d9: 18 b8        jr   $0193
01db: 21 14 c8     ld   hl,$C814
01de: 11 15 c8     ld   de,$C815
01e1: 01 ee 00     ld   bc,$00EE
01e4: 36 00        ld   (hl),$00
01e6: ed b0        ldir
01e8: 3e 38        ld   a,$38
01ea: 32 1c c8     ld   ($C81C),a
01ed: 32 2a c8     ld   ($C82A),a
01f0: c9           ret
01f1: 3a 0b c8     ld   a,($C80B)
01f4: 21 12 c8     ld   hl,$C812
01f7: 06 02        ld   b,$02
01f9: 11 fc ff     ld   de,$FFFC
01fc: 17           rla
01fd: 30 02        jr   nc,$0201
01ff: 36 84        ld   (hl),$84
0201: 19           add  hl,de
0202: 10 f8        djnz $01FC
0204: c9           ret
0205: 3a 09 c8     ld   a,($C809)
0208: 11 0c c8     ld   de,$C80C
020b: 21 26 02     ld   hl,$0226
020e: cd 1a 02     call $021A
0211: 3a 09 c8     ld   a,($C809)
0214: 11 10 c8     ld   de,$C810
0217: 21 36 02     ld   hl,$0236
021a: e6 07        and  $07
021c: 87           add  a,a
021d: 4f           ld   c,a
021e: 06 00        ld   b,$00
0220: 09           add  hl,bc
0221: ed a0        ldi
0223: ed a0        ldi
0225: c9           ret
0226: 01 01 01     ld   bc,$0101
0229: 02           ld   (bc),a
022a: 01 03 02     ld   bc,$0203
022d: 01 02 03     ld   bc,$0302
0230: 03           inc  bc
0231: 01 03 01     ld   bc,$0103
0234: 00           nop
0235: 00           nop
0236: 01 01 01     ld   bc,$0101
0239: 02           ld   (bc),a
023a: 01 03 02     ld   bc,$0203
023d: 01 02 03     ld   bc,$0302
0240: 03           inc  bc
0241: 01 03 01     ld   bc,$0103
0244: 00           nop
0245: 00           nop
0246: 3e ff        ld   a,$FF
0248: 32 00 c8     ld   ($C800),a
024b: 31 00 d0     ld   sp,$D000
024e: cd db 01     call $01DB
0251: cd 78 04     call $0478
0254: cd a6 00     call $00A6
0257: cd f1 01     call $01F1
025a: cd 05 02     call $0205
025d: 32 f0 a0     ld   ($A0F0),a
0260: 32 e0 a0     ld   ($A0E0),a
0263: af           xor  a
0264: 32 06 c8     ld   ($C806),a
0267: 21 04 c8     ld   hl,$C804
026a: 36 00        ld   (hl),$00
026c: cb 46        bit  0,(hl)
026e: 28 fc        jr   z,$026C
0270: 21 ce c8     ld   hl,$C8CE
0273: 06 28        ld   b,$28
0275: 7e           ld   a,(hl)
0276: b7           or   a
0277: 28 25        jr   z,$029E
0279: c5           push bc
027a: eb           ex   de,hl
027b: 87           add  a,a
027c: 4f           ld   c,a
027d: 06 00        ld   b,$00
027f: 21 9a 07     ld   hl,$079A
0282: 09           add  hl,bc
0283: 3a 14 c8     ld   a,($C814)
0286: 46           ld   b,(hl)
0287: 80           add  a,b
0288: fe 07        cp   $07
028a: eb           ex   de,hl
028b: 30 16        jr   nc,$02A3
028d: 36 00        ld   (hl),$00
028f: 32 14 c8     ld   ($C814),a
0292: 13           inc  de
0293: 1a           ld   a,(de)
0294: 80           add  a,b
0295: 3d           dec  a
0296: d9           exx
0297: cd ae 02     call $02AE
029a: d9           exx
029b: 10 f6        djnz $0293
029d: c1           pop  bc
029e: 23           inc  hl
029f: 10 d4        djnz $0275
02a1: 18 c0        jr   $0263
02a3: c1           pop  bc
02a4: 05           dec  b
02a5: 28 bc        jr   z,$0263
02a7: af           xor  a
02a8: 23           inc  hl
02a9: 77           ld   (hl),a
02aa: 10 fc        djnz $02A8
02ac: 18 b5        jr   $0263
02ae: dd 21 31 c8  ld   ix,$C831
02b2: 11 1a 00     ld   de,$001A
02b5: 06 06        ld   b,$06
02b7: 4f           ld   c,a
02b8: af           xor  a
02b9: dd be 00     cp   (ix+$00)
02bc: 28 06        jr   z,$02C4
02be: dd 19        add  ix,de
02c0: 10 f7        djnz $02B9
02c2: 37           scf
02c3: c9           ret
02c4: dd 71 19     ld   (ix+$19),c
02c7: 69           ld   l,c
02c8: 67           ld   h,a
02c9: 29           add  hl,hl
02ca: 11 eb 07     ld   de,$07EB
02cd: 19           add  hl,de
02ce: cb 7e        bit  7,(hl)
02d0: 28 02        jr   z,$02D4
02d2: cb f0        set  6,b
02d4: 05           dec  b
02d5: cb f8        set  7,b
02d7: dd 70 00     ld   (ix+$00),b
02da: 06 08        ld   b,$08
02dc: dd 23        inc  ix
02de: dd 77 00     ld   (ix+$00),a
02e1: 10 f9        djnz $02DC
02e3: 7e           ld   a,(hl)
02e4: e6 7f        and  $7F
02e6: dd 77 02     ld   (ix+$02),a
02e9: 2b           dec  hl
02ea: 7e           ld   a,(hl)
02eb: dd 77 01     ld   (ix+$01),a
02ee: c9           ret
02ef: 21 31 c8     ld   hl,$C831
02f2: 06 06        ld   b,$06
02f4: c5           push bc
02f5: cb 7e        bit  7,(hl)
02f7: e5           push hl
02f8: c4 04 03     call nz,$0304
02fb: e1           pop  hl
02fc: 11 1a 00     ld   de,$001A
02ff: 19           add  hl,de
0300: c1           pop  bc
0301: 10 f1        djnz $02F4
0303: c9           ret
0304: e5           push hl
0305: dd e1        pop  ix
0307: cb 6e        bit  5,(hl)
0309: c2 10 04     jp   nz,$0410
030c: 06 00        ld   b,$00
030e: cb 66        bit  4,(hl)
0310: c2 10 06     jp   nz,$0610
0313: 23           inc  hl
0314: 4e           ld   c,(hl)
0315: 23           inc  hl
0316: cb 09        rrc  c
0318: dd 7e 0d     ld   a,(ix+$0d)
031b: 38 09        jr   c,$0326
031d: cb 09        rrc  c
031f: 30 19        jr   nc,$033A
0321: 5f           ld   e,a
0322: a6           and  (hl)
0323: 20 15        jr   nz,$033A
0325: 7b           ld   a,e
0326: 3c           inc  a
0327: a6           and  (hl)
0328: 50           ld   d,b
0329: dd 5e 0c     ld   e,(ix+$0c)
032c: 20 07        jr   nz,$0335
032e: 7b           ld   a,e
032f: 2f           cpl
0330: 5f           ld   e,a
0331: 78           ld   a,b
0332: 2f           cpl
0333: 57           ld   d,a
0334: 13           inc  de
0335: e5           push hl
0336: cd 52 04     call $0452
0339: e1           pop  hl
033a: cb 09        rrc  c
033c: 30 1d        jr   nc,$035B
033e: cb 09        rrc  c
0340: 38 19        jr   c,$035B
0342: 7e           ld   a,(hl)
0343: e6 03        and  $03
0345: 20 14        jr   nz,$035B
0347: e5           push hl
0348: ff           rst  $38
0349: eb           ex   de,hl
034a: e1           pop  hl
034b: dd 46 06     ld   b,(ix+$06)
034e: 1a           ld   a,(de)
034f: dd 86 13     add  a,(ix+$13)
0352: b8           cp   b
0353: 38 05        jr   c,$035A
0355: 78           ld   a,b
0356: dd cb 01 de  set  3,(ix+$01)
035a: 12           ld   (de),a
035b: 7e           ld   a,(hl)
035c: b7           or   a
035d: 28 02        jr   z,$0361
035f: 35           dec  (hl)
0360: c9           ret
0361: dd 7e 05     ld   a,(ix+$05)
0364: 77           ld   (hl),a
0365: 23           inc  hl
0366: 4e           ld   c,(hl)
0367: 23           inc  hl
0368: cb 41        bit  0,c
036a: 28 13        jr   z,$037F
036c: dd 46 0f     ld   b,(ix+$0f)
036f: cb 99        res  3,c
0371: cb 46        bit  0,(hl)
0373: 20 02        jr   nz,$0377
0375: cb d9        set  3,c
0377: e5           push hl
0378: cd 9a 03     call $039A
037b: e1           pop  hl
037c: dd 4e 03     ld   c,(ix+$03)
037f: 7e           ld   a,(hl)
0380: b7           or   a
0381: 28 59        jr   z,$03DC
0383: 35           dec  (hl)
0384: cb 49        bit  1,c
0386: 28 0c        jr   z,$0394
0388: dd 7e 10     ld   a,(ix+$10)
038b: 2f           cpl
038c: 5f           ld   e,a
038d: 1c           inc  e
038e: 07           rlca
038f: 9f           sbc  a,a
0390: 57           ld   d,a
0391: cd 52 04     call $0452
0394: cb 51        bit  2,c
0396: c8           ret  z
0397: dd 46 11     ld   b,(ix+$11)
039a: cb 69        bit  5,c
039c: dd 7e 01     ld   a,(ix+$01)
039f: e6 0c        and  $0C
03a1: fe 08        cp   $08
03a3: c8           ret  z
03a4: dd 7e 00     ld   a,(ix+$00)
03a7: e6 07        and  $07
03a9: 21 1d c8     ld   hl,$C81D
03ac: fe 03        cp   $03
03ae: 38 03        jr   c,$03B3
03b0: 21 28 c8     ld   hl,$C828
03b3: 16 00        ld   d,$00
03b5: 5f           ld   e,a
03b6: 19           add  hl,de
03b7: 7e           ld   a,(hl)
03b8: e6 0f        and  $0F
03ba: cb 59        bit  3,c
03bc: 20 11        jr   nz,$03CF
03be: cb 61        bit  4,c
03c0: 28 07        jr   z,$03C9
03c2: dd be 12     cp   (ix+$12)
03c5: 28 0f        jr   z,$03D6
03c7: 38 0d        jr   c,$03D6
03c9: 90           sub  b
03ca: 30 0e        jr   nc,$03DA
03cc: af           xor  a
03cd: 18 07        jr   $03D6
03cf: 80           add  a,b
03d0: fe 10        cp   $10
03d2: 38 06        jr   c,$03DA
03d4: 3e 0f        ld   a,$0F
03d6: dd cb 03 ee  set  5,(ix+$03)
03da: 77           ld   (hl),a
03db: c9           ret
03dc: dd cb 01 56  bit  2,(ix+$01)
03e0: 28 09        jr   z,$03EB
03e2: dd cb 01 9e  res  3,(ix+$01)
03e6: ff           rst  $38
03e7: dd 7e 14     ld   a,(ix+$14)
03ea: 77           ld   (hl),a
03eb: dd cb 03 ae  res  5,(ix+$03)
03ef: dd 6e 09     ld   l,(ix+$09)
03f2: dd 66 0a     ld   h,(ix+$0a)
03f5: dd 5e 07     ld   e,(ix+$07)
03f8: dd 56 08     ld   d,(ix+$08)
03fb: 19           add  hl,de
03fc: 7e           ld   a,(hl)
03fd: fe ff        cp   $FF
03ff: 20 24        jr   nz,$0425
0401: dd cb 00 76  bit  6,(ix+$00)
0405: 28 09        jr   z,$0410
0407: af           xor  a
0408: dd 77 07     ld   (ix+$07),a
040b: dd 77 08     ld   (ix+$08),a
040e: 18 df        jr   $03EF
0410: cd 9e 06     call $069E
0413: 06 00        ld   b,$00
0415: ff           rst  $38
0416: 70           ld   (hl),b
0417: dd 70 00     ld   (ix+$00),b
041a: dd 70 01     ld   (ix+$01),b
041d: dd 70 03     ld   (ix+$03),b
0420: 21 14 c8     ld   hl,$C814
0423: 35           dec  (hl)
0424: c9           ret
0425: 01 4f 04     ld   bc,$044F
0428: c5           push bc
0429: b7           or   a
042a: 28 16        jr   z,$0442
042c: 0f           rrca
042d: 0f           rrca
042e: 0f           rrca
042f: 0f           rrca
0430: 4f           ld   c,a
0431: e6 f0        and  $F0
0433: 79           ld   a,c
0434: 20 04        jr   nz,$043A
0436: c6 0f        add  a,$0F
0438: 18 08        jr   $0442
043a: e6 0f        and  $0F
043c: dd 77 04     ld   (ix+$04),a
043f: 7e           ld   a,(hl)
0440: e6 0f        and  $0F
0442: 07           rlca
0443: 07           rlca
0444: eb           ex   de,hl
0445: 21 99 04     ld   hl,$0499
0448: 06 00        ld   b,$00
044a: 4f           ld   c,a
044b: 09           add  hl,bc
044c: 13           inc  de
044d: d7           rst  $10
044e: e9           jp   (hl)
044f: 38 9e        jr   c,$03EF
0451: c9           ret
0452: c5           push bc
0453: 42           ld   b,d
0454: 4b           ld   c,e
0455: cd 5f 04     call $045F
0458: 09           add  hl,bc
0459: eb           ex   de,hl
045a: 72           ld   (hl),d
045b: 2b           dec  hl
045c: 73           ld   (hl),e
045d: c1           pop  bc
045e: c9           ret
045f: dd 7e 00     ld   a,(ix+$00)
0462: e6 07        and  $07
0464: 21 15 c8     ld   hl,$C815
0467: fe 03        cp   $03
0469: 38 03        jr   c,$046E
046b: 21 1d c8     ld   hl,$C81D
046e: 07           rlca
046f: 5f           ld   e,a
0470: 16 00        ld   d,$00
0472: 19           add  hl,de
0473: 5e           ld   e,(hl)
0474: 23           inc  hl
0475: 56           ld   d,(hl)
0476: eb           ex   de,hl
0477: c9           ret
0478: 21 15 c8     ld   hl,$C815
047b: 11 82 a0     ld   de,$A082
047e: dd 21 80 a0  ld   ix,$A080
0482: cd 8c 04     call $048C
0485: 11 92 a0     ld   de,$A092
0488: dd 21 90 a0  ld   ix,$A090
048c: 01 00 0e     ld   bc,$0E00
048f: dd 71 00     ld   (ix+$00),c
0492: 0c           inc  c
0493: 7e           ld   a,(hl)
0494: 12           ld   (de),a
0495: 23           inc  hl
0496: 10 f7        djnz $048F
0498: c9           ret
0499: c3 e6 05     jp   $05E6
049c: c7           rst  $00
049d: c3 e8 05     jp   $05E8
04a0: c7           rst  $00
04a1: c3 01 06     jp   $0601
04a4: c7           rst  $00
04a5: c3 10 06     jp   $0610
04a8: c7           rst  $00
04a9: c3 13 06     jp   $0613
04ac: c7           rst  $00
04ad: c3 1d 06     jp   $061D
04b0: c7           rst  $00
04b1: c3 2a 06     jp   $062A
04b4: c7           rst  $00
04b5: c3 7a 06     jp   $067A
04b8: c7           rst  $00
04b9: c3 7f 06     jp   $067F
04bc: c7           rst  $00
04bd: c3 93 06     jp   $0693
04c0: c7           rst  $00
04c1: c3 a7 06     jp   $06A7
04c4: c7           rst  $00
04c5: c3 c0 06     jp   $06C0
04c8: c7           rst  $00
04c9: c3 c6 06     jp   $06C6
04cc: c7           rst  $00
04cd: c3 d6 06     jp   $06D6
04d0: c7           rst  $00
04d1: c3 e4 06     jp   $06E4
04d4: c7           rst  $00
04d5: c3 ef 06     jp   $06EF
04d8: c7           rst  $00
04d9: c3 f5 06     jp   $06F5
04dc: c7           rst  $00
04dd: c3 fc 06     jp   $06FC
04e0: c7           rst  $00
04e1: c3 14 07     jp   $0714
04e4: c7           rst  $00
04e5: c3 29 07     jp   $0729
04e8: c7           rst  $00
04e9: c3 2f 07     jp   $072F
04ec: c7           rst  $00
04ed: c3 40 07     jp   $0740
04f0: c7           rst  $00
04f1: c3 4a 07     jp   $074A
04f4: c7           rst  $00
04f5: c3 5d 07     jp   $075D
04f8: c7           rst  $00
04f9: c3 63 07     jp   $0763
04fc: c7           rst  $00
04fd: c3 6e 07     jp   $076E
0500: c7           rst  $00
0501: c3 74 07     jp   $0774
0504: c7           rst  $00
0505: c3 7f 07     jp   $077F
0508: c7           rst  $00
0509: c3 85 07     jp   $0785
050c: c7           rst  $00
050d: c3 90 07     jp   $0790
0510: c7           rst  $00
0511: c3 96 07     jp   $0796
0514: 80           add  a,b
0515: 16 a8        ld   d,$A8
0517: 15           dec  d
0518: 08           ex   af,af'
0519: 14           inc  d
051a: e8           ret  pe
051b: 12           ld   (de),a
051c: d8           ret  c
051d: 11 e0 10     ld   de,$10E0
0520: e8           ret  pe
0521: 0f           rrca
0522: 08           ex   af,af'
0523: 0f           rrca
0524: 30 0e        jr   nc,$0534
0526: 60           ld   h,b
0527: 0d           dec  c
0528: a0           and  b
0529: 0c           inc  c
052a: e8           ret  pe
052b: 0b           dec  bc
052c: 40           ld   b,b
052d: 0b           dec  bc
052e: a0           and  b
052f: 0a           ld   a,(bc)
0530: 04           inc  b
0531: 0a           ld   a,(bc)
0532: 74           ld   (hl),h
0533: 09           add  hl,bc
0534: ec 08 70     call pe,$7008
0537: 08           ex   af,af'
0538: f4 07 84     call p,$8407
053b: 07           rlca
053c: 18 07        jr   $0545
053e: b0           or   b
053f: 06 50        ld   b,$50
0541: 06 f4        ld   b,$F4
0543: 05           dec  b
0544: a0           and  b
0545: 05           dec  b
0546: 50           ld   d,b
0547: 05           dec  b
0548: 02           ld   (bc),a
0549: 05           dec  b
054a: ba           cp   d
054b: 04           inc  b
054c: 76           halt
054d: 04           inc  b
054e: 38 04        jr   c,$0554
0550: fa 03 c2     jp   m,$C203
0553: 03           inc  bc
0554: 8c           adc  a,h
0555: 03           inc  bc
0556: 58           ld   e,b
0557: 03           inc  bc
0558: 28 03        jr   z,$055D
055a: fa 02 d0     jp   m,$D002
055d: 02           ld   (bc),a
055e: a8           xor  b
055f: 02           ld   (bc),a
0560: 81           add  a,c
0561: 02           ld   (bc),a
0562: 5d           ld   e,l
0563: 02           ld   (bc),a
0564: 3b           dec  sp
0565: 02           ld   (bc),a
0566: 1c           inc  e
0567: 02           ld   (bc),a
0568: fd           db   $fd
0569: 01 e1 01     ld   bc,$01E1
056c: c6 01        add  a,$01
056e: ac           xor  h
056f: 01 94 01     ld   bc,$0194
0572: 7d           ld   a,l
0573: 01 68 01     ld   bc,$0168
0576: 54           ld   d,h
0577: 01 41 01     ld   bc,$0141
057a: 2f           cpl
057b: 01 1e 01     ld   bc,$011E
057e: 0e 01        ld   c,$01
0580: ff           rst  $38
0581: 00           nop
0582: f0           ret  p
0583: 00           nop
0584: e3           ex   (sp),hl
0585: 00           nop
0586: d6 00        sub  $00
0588: ca 00 bf     jp   z,$BF00
058b: 00           nop
058c: b4           or   h
058d: 00           nop
058e: aa           xor  d
058f: 00           nop
0590: a0           and  b
0591: 00           nop
0592: 97           sub  a
0593: 00           nop
0594: 8f           adc  a,a
0595: 00           nop
0596: 87           add  a,a
0597: 00           nop
0598: 7f           ld   a,a
0599: 00           nop
059a: 78           ld   a,b
059b: 00           nop
059c: 71           ld   (hl),c
059d: 00           nop
059e: 6b           ld   l,e
059f: 00           nop
05a0: 65           ld   h,l
05a1: 00           nop
05a2: 5f           ld   e,a
05a3: 00           nop
05a4: 5a           ld   e,d
05a5: 00           nop
05a6: 55           ld   d,l
05a7: 00           nop
05a8: 50           ld   d,b
05a9: 00           nop
05aa: 4c           ld   c,h
05ab: 00           nop
05ac: 47           ld   b,a
05ad: 00           nop
05ae: 43           ld   b,e
05af: 00           nop
05b0: 40           ld   b,b
05b1: 00           nop
05b2: 3c           inc  a
05b3: 00           nop
05b4: 39           add  hl,sp
05b5: 00           nop
05b6: 36 00        ld   (hl),$00
05b8: 33           inc  sp
05b9: 00           nop
05ba: 30 00        jr   nc,$05BC
05bc: 2d           dec  l
05bd: 00           nop
05be: 2a 00 28     ld   hl,($2800)
05c1: 00           nop
05c2: 26 00        ld   h,$00
05c4: 23           inc  hl
05c5: 00           nop
05c6: 21 00 20     ld   hl,$2000
05c9: 00           nop
05ca: 1e 00        ld   e,$00
05cc: 1c           inc  e
05cd: 00           nop
05ce: 1b           dec  de
05cf: 00           nop
05d0: 19           add  hl,de
05d1: 00           nop
05d2: 18 00        jr   $05D4
05d4: 17           rla
05d5: 00           nop
05d6: 15           dec  d
05d7: 00           nop
05d8: 14           inc  d
05d9: 00           nop
05da: 13           inc  de
05db: 00           nop
05dc: 12           ld   (de),a
05dd: 00           nop
05de: 11 00 10     ld   de,$1000
05e1: 00           nop
05e2: 0f           rrca
05e3: 00           nop
05e4: 0e 00        ld   c,$00
05e6: 37           scf
05e7: c9           ret
05e8: cd ee 05     call $05EE
05eb: cf           rst  $08
05ec: 18 2f        jr   $061D
05ee: dd 7e 00     ld   a,(ix+$00)
05f1: e6 07        and  $07
05f3: 21 15 c8     ld   hl,$C815
05f6: fe 03        cp   $03
05f8: 38 03        jr   c,$05FD
05fa: 21 1d c8     ld   hl,$C81D
05fd: 07           rlca
05fe: 4f           ld   c,a
05ff: 09           add  hl,bc
0600: c9           ret
0601: ff           rst  $38
0602: 1a           ld   a,(de)
0603: dd 77 06     ld   (ix+$06),a
0606: dd cb 01 56  bit  2,(ix+$01)
060a: 20 01        jr   nz,$060D
060c: 77           ld   (hl),a
060d: d7           rst  $10
060e: 37           scf
060f: c9           ret
0610: ff           rst  $38
0611: 71           ld   (hl),c
0612: c9           ret
0613: 1a           ld   a,(de)
0614: dd 77 02     ld   (ix+$02),a
0617: dd 77 05     ld   (ix+$05),a
061a: d7           rst  $10
061b: 37           scf
061c: c9           ret
061d: b7           or   a
061e: dd cb 01 56  bit  2,(ix+$01)
0622: c0           ret  nz
0623: ff           rst  $38
0624: dd 7e 06     ld   a,(ix+$06)
0627: b1           or   c
0628: 77           ld   (hl),a
0629: c9           ret
062a: 1a           ld   a,(de)
062b: 4f           ld   c,a
062c: 21 2c 05     ld   hl,$052C
062f: 09           add  hl,bc
0630: dd cb 00 5e  bit  3,(ix+$00)
0634: 28 36        jr   z,$066C
0636: 5e           ld   e,(hl)
0637: 23           inc  hl
0638: 56           ld   d,(hl)
0639: 23           inc  hl
063a: dd 7e 0b     ld   a,(ix+$0b)
063d: b7           or   a
063e: 28 2c        jr   z,$066C
0640: 4f           ld   c,a
0641: e6 0f        and  $0F
0643: 47           ld   b,a
0644: 79           ld   a,c
0645: e6 f0        and  $F0
0647: 0f           rrca
0648: 0f           rrca
0649: 0f           rrca
064a: 0f           rrca
064b: 4f           ld   c,a
064c: 7e           ld   a,(hl)
064d: 23           inc  hl
064e: 66           ld   h,(hl)
064f: 6f           ld   l,a
0650: d5           push de
0651: eb           ex   de,hl
0652: ed 52        sbc  hl,de
0654: cb 3c        srl  h
0656: cb 1d        rr   l
0658: 10 fa        djnz $0654
065a: 54           ld   d,h
065b: 5d           ld   e,l
065c: ed 5a        adc  hl,de
065e: 0d           dec  c
065f: 20 fb        jr   nz,$065C
0661: 7c           ld   a,h
0662: b5           or   l
0663: 20 01        jr   nz,$0666
0665: 2c           inc  l
0666: eb           ex   de,hl
0667: e1           pop  hl
0668: ed 52        sbc  hl,de
066a: 18 04        jr   $0670
066c: 7e           ld   a,(hl)
066d: 23           inc  hl
066e: 66           ld   h,(hl)
066f: 6f           ld   l,a
0670: eb           ex   de,hl
0671: cd ee 05     call $05EE
0674: 73           ld   (hl),e
0675: 23           inc  hl
0676: 72           ld   (hl),d
0677: d7           rst  $10
0678: 18 a3        jr   $061D
067a: df           rst  $18
067b: ae           xor  (hl)
067c: 77           ld   (hl),a
067d: 37           scf
067e: c9           ret
067f: 21 1b c8     ld   hl,$C81B
0682: dd 7e 00     ld   a,(ix+$00)
0685: e6 07        and  $07
0687: fe 03        cp   $03
0689: 38 03        jr   c,$068E
068b: 21 29 c8     ld   hl,$C829
068e: 1a           ld   a,(de)
068f: 77           ld   (hl),a
0690: d7           rst  $10
0691: 37           scf
0692: c9           ret
0693: dd cb 01 e6  set  4,(ix+$01)
0697: 1a           ld   a,(de)
0698: dd 77 16     ld   (ix+$16),a
069b: d7           rst  $10
069c: 37           scf
069d: c9           ret
069e: df           rst  $18
069f: b6           or   (hl)
06a0: 47           ld   b,a
06a1: 79           ld   a,c
06a2: 2f           cpl
06a3: a0           and  b
06a4: 77           ld   (hl),a
06a5: 37           scf
06a6: c9           ret
06a7: 1a           ld   a,(de)
06a8: e6 10        and  $10
06aa: 0f           rrca
06ab: f6 04        or   $04
06ad: 47           ld   b,a
06ae: dd 7e 03     ld   a,(ix+$03)
06b1: e6 f3        and  $F3
06b3: b0           or   b
06b4: dd 77 03     ld   (ix+$03),a
06b7: 1a           ld   a,(de)
06b8: e6 0f        and  $0F
06ba: dd 77 11     ld   (ix+$11),a
06bd: d7           rst  $10
06be: 37           scf
06bf: c9           ret
06c0: dd cb 03 96  res  2,(ix+$03)
06c4: 37           scf
06c5: c9           ret
06c6: d7           rst  $10
06c7: d7           rst  $10
06c8: dd 7e 07     ld   a,(ix+$07)
06cb: dd 77 17     ld   (ix+$17),a
06ce: dd 7e 08     ld   a,(ix+$08)
06d1: dd 77 18     ld   (ix+$18),a
06d4: 18 3e        jr   $0714
06d6: dd 7e 17     ld   a,(ix+$17)
06d9: dd 77 07     ld   (ix+$07),a
06dc: dd 7e 18     ld   a,(ix+$18)
06df: dd 77 08     ld   (ix+$08),a
06e2: 37           scf
06e3: c9           ret
06e4: dd cb 03 ce  set  1,(ix+$03)
06e8: 1a           ld   a,(de)
06e9: dd 77 10     ld   (ix+$10),a
06ec: d7           rst  $10
06ed: 37           scf
06ee: c9           ret
06ef: dd cb 03 8e  res  1,(ix+$03)
06f3: 37           scf
06f4: c9           ret
06f5: 1a           ld   a,(de)
06f6: dd 77 15     ld   (ix+$15),a
06f9: d7           rst  $10
06fa: 37           scf
06fb: c9           ret
06fc: dd cb 01 66  bit  4,(ix+$01)
0700: 28 05        jr   z,$0707
0702: dd 35 16     dec  (ix+$16)
0705: 18 03        jr   $070A
0707: dd 35 15     dec  (ix+$15)
070a: 28 04        jr   z,$0710
070c: d7           rst  $10
070d: d7           rst  $10
070e: 37           scf
070f: c9           ret
0710: dd cb 01 a6  res  4,(ix+$01)
0714: 1a           ld   a,(de)
0715: 6f           ld   l,a
0716: 13           inc  de
0717: 1a           ld   a,(de)
0718: 67           ld   h,a
0719: dd 5e 09     ld   e,(ix+$09)
071c: dd 56 0a     ld   d,(ix+$0a)
071f: ed 52        sbc  hl,de
0721: dd 75 07     ld   (ix+$07),l
0724: dd 74 08     ld   (ix+$08),h
0727: 37           scf
0728: c9           ret
0729: df           rst  $18
072a: 79           ld   a,c
072b: ae           xor  (hl)
072c: 77           ld   (hl),a
072d: 37           scf
072e: c9           ret
072f: dd cb 01 c6  set  0,(ix+$01)
0733: 1a           ld   a,(de)
0734: dd 77 0c     ld   (ix+$0c),a
0737: 13           inc  de
0738: 1a           ld   a,(de)
0739: dd 77 0d     ld   (ix+$0d),a
073c: d7           rst  $10
073d: d7           rst  $10
073e: 37           scf
073f: c9           ret
0740: dd cb 01 86  res  0,(ix+$01)
0744: dd cb 01 8e  res  1,(ix+$01)
0748: 37           scf
0749: c9           ret
074a: dd cb 01 d6  set  2,(ix+$01)
074e: 1a           ld   a,(de)
074f: dd 77 13     ld   (ix+$13),a
0752: 13           inc  de
0753: ff           rst  $38
0754: 1a           ld   a,(de)
0755: 77           ld   (hl),a
0756: dd 77 14     ld   (ix+$14),a
0759: d7           rst  $10
075a: d7           rst  $10
075b: 37           scf
075c: c9           ret
075d: dd cb 01 96  res  2,(ix+$01)
0761: 37           scf
0762: c9           ret
0763: dd cb 03 c6  set  0,(ix+$03)
0767: 1a           ld   a,(de)
0768: dd 77 0f     ld   (ix+$0f),a
076b: d7           rst  $10
076c: 37           scf
076d: c9           ret
076e: dd cb 03 86  res  0,(ix+$03)
0772: 37           scf
0773: c9           ret
0774: dd cb 00 de  set  3,(ix+$00)
0778: 1a           ld   a,(de)
0779: dd 77 0b     ld   (ix+$0b),a
077c: d7           rst  $10
077d: 37           scf
077e: c9           ret
077f: dd cb 00 9e  res  3,(ix+$00)
0783: 37           scf
0784: c9           ret
0785: dd cb 03 e6  set  4,(ix+$03)
0789: 1a           ld   a,(de)
078a: dd 77 12     ld   (ix+$12),a
078d: d7           rst  $10
078e: 37           scf
078f: c9           ret
0790: dd cb 03 a6  res  4,(ix+$03)
0794: 37           scf
0795: c9           ret
0796: dd cb 01 ce  set  1,(ix+$01)
079a: 18 97        jr   $0733
079c: 03           inc  bc
079d: 01 03 04     ld   bc,$0403
07a0: 01 08 01     ld   bc,$0108
07a3: 09           add  hl,bc
07a4: 01 0a 01     ld   bc,$010A
07a7: 0b           dec  bc
07a8: 01 07 03     ld   bc,$0307
07ab: 0c           inc  c
07ac: 01 0f 01     ld   bc,$010F
07af: 10 01        djnz $07B2
07b1: 11 01 12     ld   de,$1201
07b4: 01 13 01     ld   bc,$0113
07b7: 14           inc  d
07b8: 01 15 01     ld   bc,$0115
07bb: 16 01        ld   d,$01
07bd: 17           rla
07be: 01 18 01     ld   bc,$0118
07c1: 19           add  hl,de
07c2: 01 1a 01     ld   bc,$011A
07c5: 1b           dec  de
07c6: 01 1c 01     ld   bc,$011C
07c9: 1d           dec  e
07ca: 01 1e 01     ld   bc,$011E
07cd: 1f           rra
07ce: 01 20 01     ld   bc,$0120
07d1: 43           ld   b,e
07d2: 01 22 01     ld   bc,$0122
07d5: 23           inc  hl
07d6: 01 24 06     ld   bc,$0624
07d9: 25           dec  h
07da: 03           inc  bc
07db: 2b           dec  hl
07dc: 06 2e        ld   b,$2E
07de: 06 34        ld   b,$34
07e0: 05           dec  b
07e1: 3a 05 44     ld   a,($4405)
07e4: 01 3f 03     ld   bc,$033F
07e7: 40           ld   b,b
07e8: 01 21 01     ld   bc,$0121
07eb: 41           ld   b,c
07ec: 2d           dec  l
07ed: 0b           dec  bc
07ee: 42           ld   b,d
07ef: 0c           inc  c
07f0: 43           ld   b,e
07f1: 0d           dec  c
07f2: 52           ld   d,d
07f3: 12           ld   (de),a
07f4: 3e 13        ld   a,$13
07f6: 25           dec  h
07f7: 14           inc  d
07f8: 3a 0e 7c     ld   a,($7C0E)
07fb: 08           ex   af,af'
07fc: 5c           ld   e,h
07fd: 0e f6        ld   c,$F6
07ff: 14           inc  d
0800: 24           inc  h
0801: 15           dec  d
0802: 6d           ld   l,l
0803: 0e bf        ld   c,$BF
0805: 0e d2        ld   c,$D2
0807: 0e 40        ld   c,$40
0809: 15           dec  d
080a: e5           push hl
080b: 0e 07        ld   c,$07
080d: 0f           rrca
080e: 70           ld   (hl),b
080f: 0f           rrca
0810: 77           ld   (hl),a
0811: 15           dec  d
0812: 85           add  a,l
0813: 15           dec  d
0814: 85           add  a,l
0815: 0f           rrca
0816: ec 0f 14     call pe,$140F
0819: 10 55        djnz $0870
081b: 10 dd        djnz $07FA
081d: 15           dec  d
081e: 34           inc  (hl)
081f: 16 9a        ld   d,$9A
0821: 16 ae        ld   d,$AE
0823: 16 92        ld   d,$92
0825: 10 a1        djnz $07C8
0827: 10 bd        djnz $07E6
0829: 10 d5        djnz $0800
082b: 10 ee        djnz $081B
082d: 10 4f        djnz $087E
082f: 16 b8        ld   d,$B8
0831: 0f           rrca
0832: f5           push af
0833: 11 09 11     ld   de,$1109
0836: 0b           dec  bc
0837: 11 3b 11     ld   de,$113B
083a: 5f           ld   e,a
083b: 11 61 11     ld   de,$1161
083e: 86           add  a,(hl)
083f: 11 c1 16     ld   de,$16C1
0842: c3 16 ed     jp   $ED16
0845: 16 34        ld   d,$34
0847: 09           add  hl,bc
0848: 5f           ld   e,a
0849: 09           add  hl,bc
084a: 8e           adc  a,(hl)
084b: 09           add  hl,bc
084c: e3           ex   (sp),hl
084d: 09           add  hl,bc
084e: f4 09 03     call p,$0309
0851: 0a           ld   a,(bc)
0852: 18 17        jr   $086B
0854: 1a           ld   a,(de)
0855: 17           rla
0856: 35           dec  (hl)
0857: 17           rla
0858: 51           ld   d,c
0859: 17           rla
085a: 6d           ld   l,l
085b: 17           rla
085c: 85           add  a,l
085d: 17           rla
085e: 9f           sbc  a,a
085f: 17           rla
0860: f8           ret  m
0861: 17           rla
0862: 4f           ld   c,a
0863: 18 75        jr   $08DA
0865: 18 99        jr   $0800
0867: 18 ae        jr   $0817
0869: 18 96        jr   $0801
086b: 08           ex   af,af'
086c: 9f           sbc  a,a
086d: 08           ex   af,af'
086e: a8           xor  b
086f: 08           ex   af,af'
0870: 18 12        jr   $0884
0872: d3 18        out  ($18),a
0874: 00           nop
0875: 19           add  hl,de
0876: 2d           dec  l
0877: 19           add  hl,de
0878: 71           ld   (hl),c
0879: 19           add  hl,de
087a: bd           cp   l
087b: 19           add  hl,de
087c: 04           inc  b
087d: 04           inc  b
087e: 02           ld   (bc),a
087f: 0c           inc  c
0880: 10 02        djnz $0884
0882: 0a           ld   a,(bc)
0883: 11 0e 20     ld   de,$200E
0886: 36 66        ld   (hl),$66
0888: 0e 15        ld   c,$15
088a: 36 72        ld   (hl),$72
088c: 0e 10        ld   c,$10
088e: 36 7e        ld   (hl),$7E
0890: 20 33        jr   nz,$08C5
0892: 09           add  hl,bc
0893: 30 82        jr   nc,$0817
0895: 08           ex   af,af'
0896: 0c           inc  c
0897: b4           or   h
0898: 08           ex   af,af'
0899: f0           ret  p
089a: 01 01 f6     ld   bc,$F601
089d: 90           sub  b
089e: ff           rst  $38
089f: b0           or   b
08a0: 12           ld   (de),a
08a1: 0c           inc  c
08a2: b4           or   h
08a3: 08           ex   af,af'
08a4: c0           ret  nz
08a5: f6 a8        or   $A8
08a7: ff           rst  $38
08a8: b0           or   b
08a9: 00           nop
08aa: 0c           inc  c
08ab: b4           or   h
08ac: 08           ex   af,af'
08ad: c0           ret  nz
08ae: f0           ret  p
08af: 01 03 f6     ld   bc,$F603
08b2: 98           sbc  a,b
08b3: ff           rst  $38
08b4: 04           inc  b
08b5: 00           nop
08b6: 02           ld   (bc),a
08b7: 0f           rrca
08b8: 06 18        ld   b,$18
08ba: 06 1a        ld   b,$1A
08bc: 06 18        ld   b,$18
08be: 06 1c        ld   b,$1C
08c0: 06 1e        ld   b,$1E
08c2: 06 1c        ld   b,$1C
08c4: 06 20        ld   b,$20
08c6: 06 22        ld   b,$22
08c8: 06 20        ld   b,$20
08ca: 06 22        ld   b,$22
08cc: 06 24        ld   b,$24
08ce: 06 22        ld   b,$22
08d0: 06 26        ld   b,$26
08d2: 06 28        ld   b,$28
08d4: 06 26        ld   b,$26
08d6: 06 2a        ld   b,$2A
08d8: 06 2c        ld   b,$2C
08da: 06 2a        ld   b,$2A
08dc: 06 2e        ld   b,$2E
08de: 06 30        ld   b,$30
08e0: 06 2e        ld   b,$2E
08e2: 06 30        ld   b,$30
08e4: 06 32        ld   b,$32
08e6: 06 34        ld   b,$34
08e8: 06 36        ld   b,$36
08ea: 06 38        ld   b,$38
08ec: 06 3a        ld   b,$3A
08ee: 06 3c        ld   b,$3C
08f0: 06 3e        ld   b,$3E
08f2: 06 40        ld   b,$40
08f4: 06 42        ld   b,$42
08f6: 06 44        ld   b,$44
08f8: 06 46        ld   b,$46
08fa: 06 48        ld   b,$48
08fc: 06 4a        ld   b,$4A
08fe: 06 4c        ld   b,$4C
0900: 06 4e        ld   b,$4E
0902: 06 50        ld   b,$50
0904: 06 52        ld   b,$52
0906: 06 54        ld   b,$54
0908: 06 56        ld   b,$56
090a: 06 58        ld   b,$58
090c: 06 5a        ld   b,$5A
090e: 06 5c        ld   b,$5C
0910: 06 5e        ld   b,$5E
0912: 06 60        ld   b,$60
0914: 06 64        ld   b,$64
0916: 06 68        ld   b,$68
0918: 06 6a        ld   b,$6A
091a: 06 6e        ld   b,$6E
091c: 06 72        ld   b,$72
091e: 06 76        ld   b,$76
0920: 06 78        ld   b,$78
0922: 06 7c        ld   b,$7C
0924: 06 80        ld   b,$80
0926: 06 82        ld   b,$82
0928: 06 86        ld   b,$86
092a: 06 8a        ld   b,$8A
092c: 06 8e        ld   b,$8E
092e: 0a           ld   a,(bc)
092f: 01 04 07     ld   bc,$0704
0932: 0d           dec  c
0933: ff           rst  $38
0934: 0c           inc  c
0935: 63           ld   h,e
0936: 0a           ld   a,(bc)
0937: 02           ld   (bc),a
0938: 0f           rrca
0939: 0a           ld   a,(bc)
093a: 01 d0 08     ld   bc,$08D0
093d: 04           inc  b
093e: 07           rlca
093f: f6 78        or   $78
0941: 13           inc  de
0942: f6 74        or   $74
0944: f6 72        or   $72
0946: f6 70        or   $70
0948: 0a           ld   a,(bc)
0949: 03           inc  bc
094a: 33           inc  sp
094b: 36 3e        ld   (hl),$3E
094d: 76           halt
094e: 6e           ld   l,(hl)
094f: 36 3e        ld   (hl),$3E
0951: 76           halt
0952: 6e           ld   l,(hl)
0953: 36 3e        ld   (hl),$3E
0955: 76           halt
0956: 6e           ld   l,(hl)
0957: 36 3e        ld   (hl),$3E
0959: 0a           ld   a,(bc)
095a: 01 e0 f6     ld   bc,$F6E0
095d: 6e           ld   l,(hl)
095e: ff           rst  $38
095f: b0           or   b
0960: 14           inc  d
0961: 0c           inc  c
0962: 63           ld   h,e
0963: 0a           ld   a,(bc)
0964: c0           ret  nz
0965: 02           ld   (bc),a
0966: 0f           rrca
0967: 0a           ld   a,(bc)
0968: 01 d0 08     ld   bc,$08D0
096b: 04           inc  b
096c: 07           rlca
096d: f6 6e        or   $6E
096f: 13           inc  de
0970: f5           push af
0971: f6 6a        or   $6A
0973: f5           push af
0974: 0a           ld   a,(bc)
0975: 03           inc  bc
0976: 33           inc  sp
0977: b0           or   b
0978: 14           inc  d
0979: 36 3e        ld   (hl),$3E
097b: 76           halt
097c: 64           ld   h,h
097d: 36 3e        ld   (hl),$3E
097f: 76           halt
0980: 64           ld   h,h
0981: 36 3e        ld   (hl),$3E
0983: 76           halt
0984: 64           ld   h,h
0985: 36 3e        ld   (hl),$3E
0987: c0           ret  nz
0988: 0a           ld   a,(bc)
0989: 01 e0 f6     ld   bc,$F6E0
098c: 64           ld   h,h
098d: ff           rst  $38
098e: 04           inc  b
098f: 03           inc  bc
0990: b0           or   b
0991: 13           inc  de
0992: 0c           inc  c
0993: 63           ld   h,e
0994: 0a           ld   a,(bc)
0995: c0           ret  nz
0996: 02           ld   (bc),a
0997: 0f           rrca
0998: 0a           ld   a,(bc)
0999: 01 d0 08     ld   bc,$08D0
099c: 04           inc  b
099d: 07           rlca
099e: f6 66        or   $66
09a0: 13           inc  de
09a1: 75           ld   (hl),l
09a2: 0b           dec  bc
09a3: 02           ld   (bc),a
09a4: 0d           dec  c
09a5: 16 48        ld   d,$48
09a7: 16 56        ld   d,$56
09a9: 50           ld   d,b
09aa: 01 03 36     ld   bc,$3603
09ad: 5c           ld   e,h
09ae: 60           ld   h,b
09af: 02           ld   (bc),a
09b0: 0f           rrca
09b1: 0a           ld   a,(bc)
09b2: 01 76 60     ld   bc,$6076
09b5: 0b           dec  bc
09b6: 02           ld   (bc),a
09b7: 0d           dec  c
09b8: 06 4e        ld   b,$4E
09ba: 06 52        ld   b,$52
09bc: 16 4e        ld   d,$4E
09be: 50           ld   d,b
09bf: 01 03 36     ld   bc,$3603
09c2: 48           ld   c,b
09c3: 60           ld   h,b
09c4: 02           ld   (bc),a
09c5: 0f           rrca
09c6: 0a           ld   a,(bc)
09c7: 01 f6 62     ld   bc,$62F6
09ca: 73           ld   (hl),e
09cb: b6           or   (hl)
09cc: 5e           ld   e,(hl)
09cd: b5           or   l
09ce: b5           or   l
09cf: 35           dec  (hl)
09d0: 0b           dec  bc
09d1: 02           ld   (bc),a
09d2: 0d           dec  c
09d3: 16 56        ld   d,$56
09d5: 16 52        ld   d,$52
09d7: 16 4e        ld   d,$4E
09d9: 16 4c        ld   d,$4C
09db: 16 56        ld   d,$56
09dd: 50           ld   d,b
09de: 01 03 56     ld   bc,$5603
09e1: 5e           ld   e,(hl)
09e2: ff           rst  $38
09e3: b0           or   b
09e4: 12           ld   (de),a
09e5: 0c           inc  c
09e6: 63           ld   h,e
09e7: 0a           ld   a,(bc)
09e8: 33           inc  sp
09e9: b0           or   b
09ea: 13           inc  de
09eb: 02           ld   (bc),a
09ec: 0c           inc  c
09ed: 0c           inc  c
09ee: ca 0a c0     jp   z,$C00A
09f1: 30 4e        jr   nc,$0A41
09f3: 0b           dec  bc
09f4: b0           or   b
09f5: 54           ld   d,h
09f6: 0c           inc  c
09f7: 63           ld   h,e
09f8: 0a           ld   a,(bc)
09f9: c0           ret  nz
09fa: 33           inc  sp
09fb: 02           ld   (bc),a
09fc: 0d           dec  c
09fd: 0c           inc  c
09fe: ca 0a 30     jp   z,$300A
0a01: 55           ld   d,l
0a02: 0c           inc  c
0a03: b0           or   b
0a04: 33           inc  sp
0a05: 0c           inc  c
0a06: 63           ld   h,e
0a07: 0a           ld   a,(bc)
0a08: c0           ret  nz
0a09: 33           inc  sp
0a0a: 02           ld   (bc),a
0a0b: 0f           rrca
0a0c: 0a           ld   a,(bc)
0a0d: 04           inc  b
0a0e: 40           ld   b,b
0a0f: 07           rlca
0a10: 08           ex   af,af'
0a11: 00           nop
0a12: 75           ld   (hl),l
0a13: 75           ld   (hl),l
0a14: 75           ld   (hl),l
0a15: 75           ld   (hl),l
0a16: 75           ld   (hl),l
0a17: 75           ld   (hl),l
0a18: 08           ex   af,af'
0a19: 03           inc  bc
0a1a: 0a           ld   a,(bc)
0a1b: 07           rlca
0a1c: 35           dec  (hl)
0a1d: 35           dec  (hl)
0a1e: 0a           ld   a,(bc)
0a1f: 04           inc  b
0a20: 08           ex   af,af'
0a21: 00           nop
0a22: 75           ld   (hl),l
0a23: 75           ld   (hl),l
0a24: 75           ld   (hl),l
0a25: 0a           ld   a,(bc)
0a26: 07           rlca
0a27: 35           dec  (hl)
0a28: 35           dec  (hl)
0a29: 0a           ld   a,(bc)
0a2a: 04           inc  b
0a2b: 75           ld   (hl),l
0a2c: 75           ld   (hl),l
0a2d: 75           ld   (hl),l
0a2e: 75           ld   (hl),l
0a2f: 75           ld   (hl),l
0a30: 75           ld   (hl),l
0a31: 75           ld   (hl),l
0a32: 08           ex   af,af'
0a33: 05           dec  b
0a34: 75           ld   (hl),l
0a35: 08           ex   af,af'
0a36: 00           nop
0a37: 75           ld   (hl),l
0a38: 75           ld   (hl),l
0a39: 75           ld   (hl),l
0a3a: 08           ex   af,af'
0a3b: 05           dec  b
0a3c: 75           ld   (hl),l
0a3d: 08           ex   af,af'
0a3e: 00           nop
0a3f: 75           ld   (hl),l
0a40: 75           ld   (hl),l
0a41: 75           ld   (hl),l
0a42: 08           ex   af,af'
0a43: 05           dec  b
0a44: 75           ld   (hl),l
0a45: 08           ex   af,af'
0a46: 00           nop
0a47: 75           ld   (hl),l
0a48: 0a           ld   a,(bc)
0a49: 07           rlca
0a4a: 35           dec  (hl)
0a4b: 35           dec  (hl)
0a4c: 35           dec  (hl)
0a4d: 35           dec  (hl)
0a4e: 35           dec  (hl)
0a4f: 35           dec  (hl)
0a50: 35           dec  (hl)
0a51: 35           dec  (hl)
0a52: 0a           ld   a,(bc)
0a53: 01 07 40     ld   bc,$4007
0a56: 10 10        djnz $0A68
0a58: 76           halt
0a59: 18 20        jr   $0A7B
0a5b: 60           ld   h,b
0a5c: 0a           ld   a,(bc)
0a5d: 30 58        jr   nc,$0AB7
0a5f: 0a           ld   a,(bc)
0a60: 30 53        jr   nc,$0AB5
0a62: 0d           dec  c
0a63: 04           inc  b
0a64: 03           inc  bc
0a65: 02           ld   (bc),a
0a66: 0c           inc  c
0a67: 06 0e        ld   b,$0E
0a69: 06 10        ld   b,$10
0a6b: 06 12        ld   b,$12
0a6d: 06 14        ld   b,$14
0a6f: 06 16        ld   b,$16
0a71: 06 18        ld   b,$18
0a73: 06 1a        ld   b,$1A
0a75: 06 1c        ld   b,$1C
0a77: 06 1e        ld   b,$1E
0a79: 06 20        ld   b,$20
0a7b: 06 22        ld   b,$22
0a7d: 06 24        ld   b,$24
0a7f: 06 26        ld   b,$26
0a81: 06 28        ld   b,$28
0a83: 06 2a        ld   b,$2A
0a85: 06 2c        ld   b,$2C
0a87: 06 2e        ld   b,$2E
0a89: 06 30        ld   b,$30
0a8b: 06 32        ld   b,$32
0a8d: 06 34        ld   b,$34
0a8f: 06 36        ld   b,$36
0a91: 06 38        ld   b,$38
0a93: 06 3a        ld   b,$3A
0a95: 06 3c        ld   b,$3C
0a97: 06 3e        ld   b,$3E
0a99: 06 40        ld   b,$40
0a9b: 06 42        ld   b,$42
0a9d: 06 44        ld   b,$44
0a9f: 06 46        ld   b,$46
0aa1: 06 48        ld   b,$48
0aa3: 06 4a        ld   b,$4A
0aa5: 06 4c        ld   b,$4C
0aa7: 06 4e        ld   b,$4E
0aa9: 06 50        ld   b,$50
0aab: 06 52        ld   b,$52
0aad: 06 54        ld   b,$54
0aaf: 06 56        ld   b,$56
0ab1: 06 58        ld   b,$58
0ab3: 06 5a        ld   b,$5A
0ab5: 06 5c        ld   b,$5C
0ab7: 06 5e        ld   b,$5E
0ab9: 06 60        ld   b,$60
0abb: 06 62        ld   b,$62
0abd: 06 64        ld   b,$64
0abf: 06 66        ld   b,$66
0ac1: 06 68        ld   b,$68
0ac3: 06 6a        ld   b,$6A
0ac5: 06 6c        ld   b,$6C
0ac7: 06 6e        ld   b,$6E
0ac9: 0d           dec  c
0aca: 0a           ld   a,(bc)
0acb: 02           ld   (bc),a
0acc: 76           halt
0acd: 30 75        jr   nc,$0B44
0acf: 75           ld   (hl),l
0ad0: 75           ld   (hl),l
0ad1: 75           ld   (hl),l
0ad2: 75           ld   (hl),l
0ad3: 0b           dec  bc
0ad4: 35           dec  (hl)
0ad5: 36 3e        ld   (hl),$3E
0ad7: 50           ld   d,b
0ad8: 03           inc  bc
0ad9: 01 76 44     ld   bc,$4476
0adc: 60           ld   h,b
0add: 0a           ld   a,(bc)
0ade: 02           ld   (bc),a
0adf: 76           halt
0ae0: 3a 75 0b     ld   a,($0B75)
0ae3: 06 36        ld   b,$36
0ae5: 26 3a        ld   h,$3A
0ae7: 36 36        ld   (hl),$36
0ae9: 76           halt
0aea: 30 36        jr   nc,$0B22
0aec: 32 36 3a     ld   ($3A36),a
0aef: 36 32        ld   (hl),$32
0af1: 36 3a        ld   (hl),$3A
0af3: 50           ld   d,b
0af4: 03           inc  bc
0af5: 01 f6 40     ld   bc,$40F6
0af8: 60           ld   h,b
0af9: 0a           ld   a,(bc)
0afa: 02           ld   (bc),a
0afb: 76           halt
0afc: 26 75        ld   h,$75
0afe: 76           halt
0aff: 3e 76        ld   a,$76
0b01: 26 75        ld   h,$75
0b03: 76           halt
0b04: 3e 76        ld   a,$76
0b06: 26 75        ld   h,$75
0b08: 76           halt
0b09: 3e 76        ld   a,$76
0b0b: 26 75        ld   h,$75
0b0d: 76           halt
0b0e: 3e 0b        ld   a,$0B
0b10: 36 3e        ld   (hl),$3E
0b12: 36 3a        ld   (hl),$3A
0b14: 36 36        ld   (hl),$36
0b16: 36 34        ld   (hl),$34
0b18: 36 3e        ld   (hl),$3E
0b1a: 50           ld   d,b
0b1b: 03           inc  bc
0b1c: 01 b6 46     ld   bc,$46B6
0b1f: 60           ld   h,b
0b20: 0a           ld   a,(bc)
0b21: 01 10 10     ld   bc,$1010
0b24: 76           halt
0b25: 30 20        jr   nc,$0B47
0b27: 2c           inc  l
0b28: 0b           dec  bc
0b29: 30 24        jr   nc,$0B4F
0b2b: 0b           dec  bc
0b2c: 0d           dec  c
0b2d: 04           inc  b
0b2e: 03           inc  bc
0b2f: 02           ld   (bc),a
0b30: 0f           rrca
0b31: 0a           ld   a,(bc)
0b32: 01 10 10     ld   bc,$1010
0b35: 76           halt
0b36: 48           ld   c,b
0b37: 20 3d        jr   nz,$0B76
0b39: 0b           dec  bc
0b3a: 30 35        jr   nc,$0B71
0b3c: 0b           dec  bc
0b3d: 75           ld   (hl),l
0b3e: 75           ld   (hl),l
0b3f: 75           ld   (hl),l
0b40: 75           ld   (hl),l
0b41: 75           ld   (hl),l
0b42: 75           ld   (hl),l
0b43: 75           ld   (hl),l
0b44: 75           ld   (hl),l
0b45: 76           halt
0b46: 60           ld   h,b
0b47: 75           ld   (hl),l
0b48: 75           ld   (hl),l
0b49: 75           ld   (hl),l
0b4a: 75           ld   (hl),l
0b4b: 75           ld   (hl),l
0b4c: 75           ld   (hl),l
0b4d: 75           ld   (hl),l
0b4e: 04           inc  b
0b4f: 07           rlca
0b50: 02           ld   (bc),a
0b51: 0a           ld   a,(bc)
0b52: 0a           ld   a,(bc)
0b53: 02           ld   (bc),a
0b54: 10 02        djnz $0B58
0b56: 09           add  hl,bc
0b57: 02           ld   (bc),a
0b58: 36 72        ld   (hl),$72
0b5a: 35           dec  (hl)
0b5b: 35           dec  (hl)
0b5c: 35           dec  (hl)
0b5d: 35           dec  (hl)
0b5e: 36 6e        ld   (hl),$6E
0b60: 35           dec  (hl)
0b61: 35           dec  (hl)
0b62: 35           dec  (hl)
0b63: 36 74        ld   (hl),$74
0b65: 35           dec  (hl)
0b66: 35           dec  (hl)
0b67: 35           dec  (hl)
0b68: 36 72        ld   (hl),$72
0b6a: 35           dec  (hl)
0b6b: 35           dec  (hl)
0b6c: 20 72        jr   nz,$0BE0
0b6e: 0b           dec  bc
0b6f: 30 58        jr   nc,$0BC9
0b71: 0b           dec  bc
0b72: 36 6a        ld   (hl),$6A
0b74: 35           dec  (hl)
0b75: 35           dec  (hl)
0b76: 35           dec  (hl)
0b77: 35           dec  (hl)
0b78: 36 68        ld   (hl),$68
0b7a: 36 6a        ld   (hl),$6A
0b7c: 36 6e        ld   (hl),$6E
0b7e: 36 6a        ld   (hl),$6A
0b80: 35           dec  (hl)
0b81: 35           dec  (hl)
0b82: 36 68        ld   (hl),$68
0b84: 36 6a        ld   (hl),$6A
0b86: 36 68        ld   (hl),$68
0b88: 36 6a        ld   (hl),$6A
0b8a: 36 6e        ld   (hl),$6E
0b8c: 36 68        ld   (hl),$68
0b8e: 35           dec  (hl)
0b8f: 35           dec  (hl)
0b90: 36 6a        ld   (hl),$6A
0b92: 36 68        ld   (hl),$68
0b94: 36 64        ld   (hl),$64
0b96: 36 68        ld   (hl),$68
0b98: 36 6a        ld   (hl),$6A
0b9a: 36 68        ld   (hl),$68
0b9c: 36 64        ld   (hl),$64
0b9e: 36 68        ld   (hl),$68
0ba0: 36 6a        ld   (hl),$6A
0ba2: 36 68        ld   (hl),$68
0ba4: 36 64        ld   (hl),$64
0ba6: 36 68        ld   (hl),$68
0ba8: 20 b0        jr   nz,$0B5A
0baa: 0b           dec  bc
0bab: 36 6e        ld   (hl),$6E
0bad: 30 56        jr   nc,$0C05
0baf: 0b           dec  bc
0bb0: 36 6a        ld   (hl),$6A
0bb2: 76           halt
0bb3: 72           ld   (hl),d
0bb4: 76           halt
0bb5: 74           ld   (hl),h
0bb6: 33           inc  sp
0bb7: 76           halt
0bb8: 78           ld   a,b
0bb9: 36 7c        ld   (hl),$7C
0bbb: 0b           dec  bc
0bbc: f6 7e        or   $7E
0bbe: f6 7c        or   $7C
0bc0: 04           inc  b
0bc1: 0f           rrca
0bc2: f6 78        or   $78
0bc4: 0a           ld   a,(bc)
0bc5: 02           ld   (bc),a
0bc6: f5           push af
0bc7: 04           inc  b
0bc8: 07           rlca
0bc9: 10 02        djnz $0BCD
0bcb: 09           add  hl,bc
0bcc: 02           ld   (bc),a
0bcd: 36 7c        ld   (hl),$7C
0bcf: 35           dec  (hl)
0bd0: 35           dec  (hl)
0bd1: 35           dec  (hl)
0bd2: 35           dec  (hl)
0bd3: 36 78        ld   (hl),$78
0bd5: 35           dec  (hl)
0bd6: 35           dec  (hl)
0bd7: 35           dec  (hl)
0bd8: 36 7e        ld   (hl),$7E
0bda: 35           dec  (hl)
0bdb: 35           dec  (hl)
0bdc: 35           dec  (hl)
0bdd: 36 7c        ld   (hl),$7C
0bdf: 35           dec  (hl)
0be0: 35           dec  (hl)
0be1: 20 e7        jr   nz,$0BCA
0be3: 0b           dec  bc
0be4: 30 cd        jr   nc,$0BB3
0be6: 0b           dec  bc
0be7: 36 74        ld   (hl),$74
0be9: 35           dec  (hl)
0bea: 35           dec  (hl)
0beb: 35           dec  (hl)
0bec: 35           dec  (hl)
0bed: 36 72        ld   (hl),$72
0bef: 36 74        ld   (hl),$74
0bf1: 36 78        ld   (hl),$78
0bf3: 36 74        ld   (hl),$74
0bf5: 35           dec  (hl)
0bf6: 35           dec  (hl)
0bf7: 36 72        ld   (hl),$72
0bf9: 36 74        ld   (hl),$74
0bfb: 36 72        ld   (hl),$72
0bfd: 36 74        ld   (hl),$74
0bff: 36 78        ld   (hl),$78
0c01: 36 72        ld   (hl),$72
0c03: 35           dec  (hl)
0c04: 35           dec  (hl)
0c05: 36 74        ld   (hl),$74
0c07: 36 72        ld   (hl),$72
0c09: 36 6e        ld   (hl),$6E
0c0b: 36 72        ld   (hl),$72
0c0d: 36 74        ld   (hl),$74
0c0f: 36 72        ld   (hl),$72
0c11: 36 6e        ld   (hl),$6E
0c13: 36 72        ld   (hl),$72
0c15: 36 74        ld   (hl),$74
0c17: 36 72        ld   (hl),$72
0c19: 36 6e        ld   (hl),$6E
0c1b: 36 72        ld   (hl),$72
0c1d: 20 25        jr   nz,$0C44
0c1f: 0c           inc  c
0c20: 36 78        ld   (hl),$78
0c22: 30 cb        jr   nc,$0BEF
0c24: 0b           dec  bc
0c25: 36 74        ld   (hl),$74
0c27: 10 02        djnz $0C2B
0c29: b6           or   (hl)
0c2a: 7c           ld   a,h
0c2b: 76           halt
0c2c: 78           ld   a,b
0c2d: 76           halt
0c2e: 7e           ld   a,(hl)
0c2f: 36 7c        ld   (hl),$7C
0c31: 20 37        jr   nz,$0C6A
0c33: 0c           inc  c
0c34: 30 29        jr   nc,$0C5F
0c36: 0c           inc  c
0c37: 0b           dec  bc
0c38: 04           inc  b
0c39: 0f           rrca
0c3a: f5           push af
0c3b: 0a           ld   a,(bc)
0c3c: 02           ld   (bc),a
0c3d: f6 78        or   $78
0c3f: 30 4e        jr   nc,$0C8F
0c41: 0b           dec  bc
0c42: 04           inc  b
0c43: 03           inc  bc
0c44: 02           ld   (bc),a
0c45: 0f           rrca
0c46: 0a           ld   a,(bc)
0c47: 01 b0 14     ld   bc,$14B0
0c4a: 10 20        djnz $0C6C
0c4c: 76           halt
0c4d: 30 20        jr   nc,$0C6F
0c4f: 54           ld   d,h
0c50: 0c           inc  c
0c51: 30 4c        jr   nc,$0C9F
0c53: 0c           inc  c
0c54: c0           ret  nz
0c55: 04           inc  b
0c56: 07           rlca
0c57: 02           ld   (bc),a
0c58: 0a           ld   a,(bc)
0c59: 0a           ld   a,(bc)
0c5a: 02           ld   (bc),a
0c5b: 10 02        djnz $0C5F
0c5d: 09           add  hl,bc
0c5e: 02           ld   (bc),a
0c5f: 36 6a        ld   (hl),$6A
0c61: 35           dec  (hl)
0c62: 35           dec  (hl)
0c63: 35           dec  (hl)
0c64: 35           dec  (hl)
0c65: 36 68        ld   (hl),$68
0c67: 35           dec  (hl)
0c68: 35           dec  (hl)
0c69: 35           dec  (hl)
0c6a: 36 6e        ld   (hl),$6E
0c6c: 35           dec  (hl)
0c6d: 35           dec  (hl)
0c6e: 35           dec  (hl)
0c6f: 36 6a        ld   (hl),$6A
0c71: 35           dec  (hl)
0c72: 35           dec  (hl)
0c73: 20 79        jr   nz,$0CEE
0c75: 0c           inc  c
0c76: 30 5f        jr   nc,$0CD7
0c78: 0c           inc  c
0c79: 36 64        ld   (hl),$64
0c7b: 35           dec  (hl)
0c7c: 35           dec  (hl)
0c7d: 35           dec  (hl)
0c7e: 35           dec  (hl)
0c7f: 36 60        ld   (hl),$60
0c81: 36 64        ld   (hl),$64
0c83: 36 68        ld   (hl),$68
0c85: 36 64        ld   (hl),$64
0c87: 35           dec  (hl)
0c88: 35           dec  (hl)
0c89: 36 60        ld   (hl),$60
0c8b: 36 64        ld   (hl),$64
0c8d: 36 60        ld   (hl),$60
0c8f: 36 64        ld   (hl),$64
0c91: 36 68        ld   (hl),$68
0c93: 36 60        ld   (hl),$60
0c95: 35           dec  (hl)
0c96: 35           dec  (hl)
0c97: 36 64        ld   (hl),$64
0c99: 36 60        ld   (hl),$60
0c9b: 35           dec  (hl)
0c9c: 35           dec  (hl)
0c9d: 36 64        ld   (hl),$64
0c9f: 36 60        ld   (hl),$60
0ca1: 35           dec  (hl)
0ca2: 35           dec  (hl)
0ca3: 36 64        ld   (hl),$64
0ca5: 36 60        ld   (hl),$60
0ca7: 35           dec  (hl)
0ca8: 35           dec  (hl)
0ca9: 20 b1        jr   nz,$0C5C
0cab: 0c           inc  c
0cac: 36 68        ld   (hl),$68
0cae: 30 5d        jr   nc,$0D0D
0cb0: 0c           inc  c
0cb1: 36 64        ld   (hl),$64
0cb3: 76           halt
0cb4: 6a           ld   l,d
0cb5: 76           halt
0cb6: 6e           ld   l,(hl)
0cb7: 33           inc  sp
0cb8: 76           halt
0cb9: 72           ld   (hl),d
0cba: 36 74        ld   (hl),$74
0cbc: 0b           dec  bc
0cbd: f6 78        or   $78
0cbf: f6 74        or   $74
0cc1: 04           inc  b
0cc2: 0f           rrca
0cc3: f6 72        or   $72
0cc5: 0a           ld   a,(bc)
0cc6: 02           ld   (bc),a
0cc7: f5           push af
0cc8: 04           inc  b
0cc9: 07           rlca
0cca: 10 02        djnz $0CCE
0ccc: 09           add  hl,bc
0ccd: 02           ld   (bc),a
0cce: 36 74        ld   (hl),$74
0cd0: 35           dec  (hl)
0cd1: 35           dec  (hl)
0cd2: 35           dec  (hl)
0cd3: 35           dec  (hl)
0cd4: 36 72        ld   (hl),$72
0cd6: 35           dec  (hl)
0cd7: 35           dec  (hl)
0cd8: 35           dec  (hl)
0cd9: 36 78        ld   (hl),$78
0cdb: 35           dec  (hl)
0cdc: 35           dec  (hl)
0cdd: 35           dec  (hl)
0cde: 36 74        ld   (hl),$74
0ce0: 35           dec  (hl)
0ce1: 35           dec  (hl)
0ce2: 20 e8        jr   nz,$0CCC
0ce4: 0c           inc  c
0ce5: 30 ce        jr   nc,$0CB5
0ce7: 0c           inc  c
0ce8: 36 6e        ld   (hl),$6E
0cea: 35           dec  (hl)
0ceb: 35           dec  (hl)
0cec: 35           dec  (hl)
0ced: 35           dec  (hl)
0cee: 36 6c        ld   (hl),$6C
0cf0: 36 6e        ld   (hl),$6E
0cf2: 36 70        ld   (hl),$70
0cf4: 36 6e        ld   (hl),$6E
0cf6: 35           dec  (hl)
0cf7: 35           dec  (hl)
0cf8: 36 6c        ld   (hl),$6C
0cfa: 36 6e        ld   (hl),$6E
0cfc: 36 6c        ld   (hl),$6C
0cfe: 36 6e        ld   (hl),$6E
0d00: 36 70        ld   (hl),$70
0d02: 36 6a        ld   (hl),$6A
0d04: 35           dec  (hl)
0d05: 35           dec  (hl)
0d06: 36 6e        ld   (hl),$6E
0d08: 36 6a        ld   (hl),$6A
0d0a: 36 68        ld   (hl),$68
0d0c: 36 6a        ld   (hl),$6A
0d0e: 36 6e        ld   (hl),$6E
0d10: 36 6a        ld   (hl),$6A
0d12: 36 68        ld   (hl),$68
0d14: 36 6a        ld   (hl),$6A
0d16: 36 6e        ld   (hl),$6E
0d18: 36 6a        ld   (hl),$6A
0d1a: 36 68        ld   (hl),$68
0d1c: 36 6a        ld   (hl),$6A
0d1e: 20 26        jr   nz,$0D46
0d20: 0d           dec  c
0d21: 36 72        ld   (hl),$72
0d23: 30 cc        jr   nc,$0CF1
0d25: 0c           inc  c
0d26: 36 6e        ld   (hl),$6E
0d28: 10 02        djnz $0D2C
0d2a: b6           or   (hl)
0d2b: 74           ld   (hl),h
0d2c: 76           halt
0d2d: 72           ld   (hl),d
0d2e: 76           halt
0d2f: 78           ld   a,b
0d30: 36 74        ld   (hl),$74
0d32: 20 38        jr   nz,$0D6C
0d34: 0d           dec  c
0d35: 30 2a        jr   nc,$0D61
0d37: 0d           dec  c
0d38: 0b           dec  bc
0d39: 04           inc  b
0d3a: 0f           rrca
0d3b: f5           push af
0d3c: 0a           ld   a,(bc)
0d3d: 02           ld   (bc),a
0d3e: f6 72        or   $72
0d40: 30 55        jr   nc,$0D97
0d42: 0c           inc  c
0d43: 04           inc  b
0d44: 07           rlca
0d45: 02           ld   (bc),a
0d46: 0f           rrca
0d47: 0a           ld   a,(bc)
0d48: 01 10 20     ld   bc,$2010
0d4b: 36 30        ld   (hl),$30
0d4d: 20 53        jr   nz,$0DA2
0d4f: 0d           dec  c
0d50: 30 4b        jr   nc,$0D9D
0d52: 0d           dec  c
0d53: 02           ld   (bc),a
0d54: 0d           dec  c
0d55: 04           inc  b
0d56: 07           rlca
0d57: 0a           ld   a,(bc)
0d58: 02           ld   (bc),a
0d59: 10 02        djnz $0D5D
0d5b: 09           add  hl,bc
0d5c: 20 36        jr   nz,$0D94
0d5e: 3a 20 65     ld   a,($6520)
0d61: 0d           dec  c
0d62: 30 5d        jr   nc,$0DC1
0d64: 0d           dec  c
0d65: 09           add  hl,bc
0d66: 10 36        djnz $0D9E
0d68: 2c           inc  l
0d69: 20 6f        jr   nz,$0DDA
0d6b: 0d           dec  c
0d6c: 30 67        jr   nc,$0DD5
0d6e: 0d           dec  c
0d6f: 09           add  hl,bc
0d70: 10 36        djnz $0DA8
0d72: 30 20        jr   nc,$0D94
0d74: 79           ld   a,c
0d75: 0d           dec  c
0d76: 30 71        jr   nc,$0DE9
0d78: 0d           dec  c
0d79: 20 7f        jr   nz,$0DFA
0d7b: 0d           dec  c
0d7c: 30 5b        jr   nc,$0DD9
0d7e: 0d           dec  c
0d7f: 10 09        djnz $0D8A
0d81: 36 3a        ld   (hl),$3A
0d83: 20 89        jr   nz,$0D0E
0d85: 0d           dec  c
0d86: 30 81        jr   nc,$0D09
0d88: 0d           dec  c
0d89: 36 30        ld   (hl),$30
0d8b: 36 3a        ld   (hl),$3A
0d8d: 36 30        ld   (hl),$30
0d8f: 36 44        ld   (hl),$44
0d91: 36 3a        ld   (hl),$3A
0d93: 36 44        ld   (hl),$44
0d95: 36 3a        ld   (hl),$3A
0d97: 35           dec  (hl)
0d98: 36 30        ld   (hl),$30
0d9a: 36 3a        ld   (hl),$3A
0d9c: 36 30        ld   (hl),$30
0d9e: 36 3a        ld   (hl),$3A
0da0: 36 30        ld   (hl),$30
0da2: 36 3a        ld   (hl),$3A
0da4: 36 30        ld   (hl),$30
0da6: 0b           dec  bc
0da7: 16 20        ld   d,$20
0da9: 16 22        ld   d,$22
0dab: 16 2a        ld   d,$2A
0dad: 16 30        ld   d,$30
0daf: 16 38        ld   d,$38
0db1: 16 3a        ld   d,$3A
0db3: 16 42        ld   d,$42
0db5: 16 48        ld   d,$48
0db7: 16 38        ld   d,$38
0db9: 16 3a        ld   d,$3A
0dbb: 16 42        ld   d,$42
0dbd: 16 48        ld   d,$48
0dbf: 16 50        ld   d,$50
0dc1: 16 52        ld   d,$52
0dc3: 16 5a        ld   d,$5A
0dc5: 16 60        ld   d,$60
0dc7: 0a           ld   a,(bc)
0dc8: 02           ld   (bc),a
0dc9: 10 02        djnz $0DCD
0dcb: 09           add  hl,bc
0dcc: 20 36        jr   nz,$0E04
0dce: 2c           inc  l
0dcf: 20 d5        jr   nz,$0DA6
0dd1: 0d           dec  c
0dd2: 30 cd        jr   nc,$0DA1
0dd4: 0d           dec  c
0dd5: 09           add  hl,bc
0dd6: 10 36        djnz $0E0E
0dd8: 36 20        ld   (hl),$20
0dda: df           rst  $18
0ddb: 0d           dec  c
0ddc: 30 d7        jr   nc,$0DB5
0dde: 0d           dec  c
0ddf: 09           add  hl,bc
0de0: 10 36        djnz $0E18
0de2: 3a 20 e9     ld   a,($E920)
0de5: 0d           dec  c
0de6: 30 e1        jr   nc,$0DC9
0de8: 0d           dec  c
0de9: 20 ef        jr   nz,$0DDA
0deb: 0d           dec  c
0dec: 30 cb        jr   nc,$0DB9
0dee: 0d           dec  c
0def: 10 02        djnz $0DF3
0df1: 36 3a        ld   (hl),$3A
0df3: 36 30        ld   (hl),$30
0df5: 36 3a        ld   (hl),$3A
0df7: 36 30        ld   (hl),$30
0df9: 36 44        ld   (hl),$44
0dfb: 36 3a        ld   (hl),$3A
0dfd: 36 44        ld   (hl),$44
0dff: 36 3a        ld   (hl),$3A
0e01: 20 07        jr   nz,$0E0A
0e03: 0e 30        ld   c,$30
0e05: f1           pop  af
0e06: 0d           dec  c
0e07: 35           dec  (hl)
0e08: 36 30        ld   (hl),$30
0e0a: 36 3a        ld   (hl),$3A
0e0c: 36 30        ld   (hl),$30
0e0e: 36 3a        ld   (hl),$3A
0e10: 36 30        ld   (hl),$30
0e12: 36 3a        ld   (hl),$3A
0e14: 36 30        ld   (hl),$30
0e16: 0b           dec  bc
0e17: 16 22        ld   d,$22
0e19: 16 26        ld   d,$26
0e1b: 16 2a        ld   d,$2A
0e1d: 16 2c        ld   d,$2C
0e1f: 16 30        ld   d,$30
0e21: 16 38        ld   d,$38
0e23: 16 3a        ld   d,$3A
0e25: 16 3e        ld   d,$3E
0e27: 16 3a        ld   d,$3A
0e29: 16 3e        ld   d,$3E
0e2b: 16 42        ld   d,$42
0e2d: 16 44        ld   d,$44
0e2f: 16 48        ld   d,$48
0e31: 16 50        ld   d,$50
0e33: 16 52        ld   d,$52
0e35: 16 56        ld   d,$56
0e37: 30 53        jr   nc,$0E8C
0e39: 0d           dec  c
0e3a: 04           inc  b
0e3b: 00           nop
0e3c: 02           ld   (bc),a
0e3d: 0f           rrca
0e3e: 07           rlca
0e3f: 40           ld   b,b
0e40: 08           ex   af,af'
0e41: 07           rlca
0e42: 05           dec  b
0e43: 08           ex   af,af'
0e44: 0a           ld   a,(bc)
0e45: 05           dec  b
0e46: 08           ex   af,af'
0e47: 0d           dec  c
0e48: 05           dec  b
0e49: 08           ex   af,af'
0e4a: 08           ex   af,af'
0e4b: 05           dec  b
0e4c: 08           ex   af,af'
0e4d: 03           inc  bc
0e4e: 05           dec  b
0e4f: 08           ex   af,af'
0e50: 00           nop
0e51: 05           dec  b
0e52: 08           ex   af,af'
0e53: 00           nop
0e54: 05           dec  b
0e55: 08           ex   af,af'
0e56: 00           nop
0e57: 05           dec  b
0e58: 08           ex   af,af'
0e59: 00           nop
0e5a: 05           dec  b
0e5b: ff           rst  $38
0e5c: 04           inc  b
0e5d: 02           ld   (bc),a
0e5e: 02           ld   (bc),a
0e5f: 0f           rrca
0e60: 0a           ld   a,(bc)
0e61: 01 36 92     ld   bc,$9236
0e64: 36 9a        ld   (hl),$9A
0e66: 36 92        ld   (hl),$92
0e68: 04           inc  b
0e69: 0b           dec  bc
0e6a: f6 a0        or   $A0
0e6c: ff           rst  $38
0e6d: 04           inc  b
0e6e: 01 02 0f     ld   bc,$0F02
0e71: 07           rlca
0e72: 08           ex   af,af'
0e73: 00           nop
0e74: 0e fd        ld   c,$FD
0e76: f6 9a        or   $9A
0e78: 07           rlca
0e79: 04           inc  b
0e7a: 00           nop
0e7b: 26 26        ld   h,$26
0e7d: 26 18        ld   h,$18
0e7f: 07           rlca
0e80: 08           ex   af,af'
0e81: 19           add  hl,de
0e82: 26 26        ld   h,$26
0e84: 07           rlca
0e85: 26 30        ld   h,$30
0e87: 26 3e        ld   h,$3E
0e89: 04           inc  b
0e8a: 07           rlca
0e8b: 0b           dec  bc
0e8c: 40           ld   b,b
0e8d: 07           rlca
0e8e: 08           ex   af,af'
0e8f: 1a           ld   a,(de)
0e90: 05           dec  b
0e91: 08           ex   af,af'
0e92: 1a           ld   a,(de)
0e93: 05           dec  b
0e94: 08           ex   af,af'
0e95: 1a           ld   a,(de)
0e96: 05           dec  b
0e97: 08           ex   af,af'
0e98: 1a           ld   a,(de)
0e99: 05           dec  b
0e9a: 02           ld   (bc),a
0e9b: 0d           dec  c
0e9c: 08           ex   af,af'
0e9d: 19           add  hl,de
0e9e: 05           dec  b
0e9f: 02           ld   (bc),a
0ea0: 0b           dec  bc
0ea1: 08           ex   af,af'
0ea2: 19           add  hl,de
0ea3: 05           dec  b
0ea4: 02           ld   (bc),a
0ea5: 09           add  hl,bc
0ea6: 08           ex   af,af'
0ea7: 19           add  hl,de
0ea8: 05           dec  b
0ea9: 02           ld   (bc),a
0eaa: 07           rlca
0eab: 08           ex   af,af'
0eac: 19           add  hl,de
0ead: 05           dec  b
0eae: 02           ld   (bc),a
0eaf: 05           dec  b
0eb0: 08           ex   af,af'
0eb1: 18 05        jr   $0EB8
0eb3: 02           ld   (bc),a
0eb4: 03           inc  bc
0eb5: 08           ex   af,af'
0eb6: 18 05        jr   $0EBD
0eb8: 08           ex   af,af'
0eb9: 18 05        jr   $0EC0
0ebb: 08           ex   af,af'
0ebc: 18 05        jr   $0EC3
0ebe: ff           rst  $38
0ebf: 04           inc  b
0ec0: 01 02 0f     ld   bc,$0F02
0ec3: 0e fb        ld   c,$FB
0ec5: f6 7c        or   $7C
0ec7: 04           inc  b
0ec8: 00           nop
0ec9: 26 3a        ld   h,$3A
0ecb: 26 2e        ld   h,$2E
0ecd: 26 3a        ld   h,$3A
0ecf: 26 52        ld   h,$52
0ed1: ff           rst  $38
0ed2: 04           inc  b
0ed3: 01 02 0f     ld   bc,$0F02
0ed6: 0e fb        ld   c,$FB
0ed8: f6 60        or   $60
0eda: 04           inc  b
0edb: 00           nop
0edc: 26 50        ld   h,$50
0ede: 26 42        ld   h,$42
0ee0: 26 50        ld   h,$50
0ee2: 26 68        ld   h,$68
0ee4: ff           rst  $38
0ee5: 04           inc  b
0ee6: 01 02 0f     ld   bc,$0F02
0ee9: f0           ret  p
0eea: 05           dec  b
0eeb: 00           nop
0eec: 06 64        ld   b,$64
0eee: 06 72        ld   b,$72
0ef0: 06 64        ld   b,$64
0ef2: 06 5a        ld   b,$5A
0ef4: 06 4c        ld   b,$4C
0ef6: 06 42        ld   b,$42
0ef8: 06 3a        ld   b,$3A
0efa: 06 36        ld   b,$36
0efc: 06 30        ld   b,$30
0efe: 06 2a        ld   b,$2A
0f00: 06 22        ld   b,$22
0f02: 06 1e        ld   b,$1E
0f04: 06 18        ld   b,$18
0f06: ff           rst  $38
0f07: 04           inc  b
0f08: 00           nop
0f09: 02           ld   (bc),a
0f0a: 0d           dec  c
0f0b: 06 7e        ld   b,$7E
0f0d: 06 80        ld   b,$80
0f0f: 06 82        ld   b,$82
0f11: 06 7e        ld   b,$7E
0f13: 06 80        ld   b,$80
0f15: 06 82        ld   b,$82
0f17: 06 7e        ld   b,$7E
0f19: 06 80        ld   b,$80
0f1b: 06 82        ld   b,$82
0f1d: 06 7e        ld   b,$7E
0f1f: 06 80        ld   b,$80
0f21: 06 82        ld   b,$82
0f23: 06 7e        ld   b,$7E
0f25: 06 80        ld   b,$80
0f27: 06 82        ld   b,$82
0f29: 06 7e        ld   b,$7E
0f2b: 06 80        ld   b,$80
0f2d: 06 82        ld   b,$82
0f2f: 06 7e        ld   b,$7E
0f31: 06 80        ld   b,$80
0f33: 06 82        ld   b,$82
0f35: 06 7e        ld   b,$7E
0f37: 06 80        ld   b,$80
0f39: 06 82        ld   b,$82
0f3b: 06 7e        ld   b,$7E
0f3d: 06 80        ld   b,$80
0f3f: 06 82        ld   b,$82
0f41: 06 7e        ld   b,$7E
0f43: 06 80        ld   b,$80
0f45: 06 82        ld   b,$82
0f47: 06 7e        ld   b,$7E
0f49: 06 80        ld   b,$80
0f4b: 06 82        ld   b,$82
0f4d: 06 7e        ld   b,$7E
0f4f: 06 80        ld   b,$80
0f51: 06 82        ld   b,$82
0f53: 06 7e        ld   b,$7E
0f55: 06 80        ld   b,$80
0f57: 06 82        ld   b,$82
0f59: 06 7e        ld   b,$7E
0f5b: 06 80        ld   b,$80
0f5d: 06 82        ld   b,$82
0f5f: 06 7e        ld   b,$7E
0f61: 06 80        ld   b,$80
0f63: 06 82        ld   b,$82
0f65: 06 7e        ld   b,$7E
0f67: 06 80        ld   b,$80
0f69: 06 82        ld   b,$82
0f6b: 06 7e        ld   b,$7E
0f6d: 06 80        ld   b,$80
0f6f: ff           rst  $38
0f70: 04           inc  b
0f71: 00           nop
0f72: 02           ld   (bc),a
0f73: 08           ex   af,af'
0f74: 0a           ld   a,(bc)
0f75: 12           ld   (de),a
0f76: 36 78        ld   (hl),$78
0f78: 36 80        ld   (hl),$80
0f7a: 36 86        ld   (hl),$86
0f7c: 36 90        ld   (hl),$90
0f7e: 36 98        ld   (hl),$98
0f80: 36 9e        ld   (hl),$9E
0f82: 36 a8        ld   (hl),$A8
0f84: ff           rst  $38
0f85: 04           inc  b
0f86: 00           nop
0f87: 02           ld   (bc),a
0f88: 0f           rrca
0f89: 07           rlca
0f8a: 08           ex   af,af'
0f8b: 0a           ld   a,(bc)
0f8c: 06 7c        ld   b,$7C
0f8e: 08           ex   af,af'
0f8f: 05           dec  b
0f90: 06 7a        ld   b,$7A
0f92: 08           ex   af,af'
0f93: 00           nop
0f94: 06 78        ld   b,$78
0f96: 07           rlca
0f97: 06 76        ld   b,$76
0f99: 06 56        ld   b,$56
0f9b: 06 52        ld   b,$52
0f9d: 06 50        ld   b,$50
0f9f: 06 4c        ld   b,$4C
0fa1: 06 48        ld   b,$48
0fa3: 06 46        ld   b,$46
0fa5: 06 42        ld   b,$42
0fa7: 06 3e        ld   b,$3E
0fa9: 06 3a        ld   b,$3A
0fab: 06 38        ld   b,$38
0fad: 06 34        ld   b,$34
0faf: 06 30        ld   b,$30
0fb1: 06 2e        ld   b,$2E
0fb3: 06 2a        ld   b,$2A
0fb5: 06 26        ld   b,$26
0fb7: ff           rst  $38
0fb8: 04           inc  b
0fb9: 02           ld   (bc),a
0fba: 02           ld   (bc),a
0fbb: 0f           rrca
0fbc: 07           rlca
0fbd: 08           ex   af,af'
0fbe: 05           dec  b
0fbf: 06 26        ld   b,$26
0fc1: 08           ex   af,af'
0fc2: 04           inc  b
0fc3: 06 28        ld   b,$28
0fc5: 08           ex   af,af'
0fc6: 03           inc  bc
0fc7: 06 22        ld   b,$22
0fc9: 08           ex   af,af'
0fca: 02           ld   (bc),a
0fcb: 06 28        ld   b,$28
0fcd: 08           ex   af,af'
0fce: 01 06 22     ld   bc,$2206
0fd1: 08           ex   af,af'
0fd2: 00           nop
0fd3: 06 24        ld   b,$24
0fd5: 08           ex   af,af'
0fd6: 00           nop
0fd7: 02           ld   (bc),a
0fd8: 0c           inc  c
0fd9: 08           ex   af,af'
0fda: 00           nop
0fdb: 05           dec  b
0fdc: 02           ld   (bc),a
0fdd: 09           add  hl,bc
0fde: 08           ex   af,af'
0fdf: 00           nop
0fe0: 05           dec  b
0fe1: 02           ld   (bc),a
0fe2: 06 08        ld   b,$08
0fe4: 00           nop
0fe5: 05           dec  b
0fe6: 02           ld   (bc),a
0fe7: 03           inc  bc
0fe8: 08           ex   af,af'
0fe9: 00           nop
0fea: 05           dec  b
0feb: ff           rst  $38
0fec: 04           inc  b
0fed: 01 02 0d     ld   bc,$0D02
0ff0: 0a           ld   a,(bc)
0ff1: 05           dec  b
0ff2: 10 03        djnz $0FF7
0ff4: 26 78        ld   h,$78
0ff6: 26 7a        ld   h,$7A
0ff8: 26 7c        ld   h,$7C
0ffa: 26 7e        ld   h,$7E
0ffc: 26 80        ld   h,$80
0ffe: 26 82        ld   h,$82
1000: 26 84        ld   h,$84
1002: 26 86        ld   h,$86
1004: 26 88        ld   h,$88
1006: 26 8a        ld   h,$8A
1008: 26 8c        ld   h,$8C
100a: 26 8e        ld   h,$8E
100c: 26 90        ld   h,$90
100e: 20 33        jr   nz,$1043
1010: 09           add  hl,bc
1011: 30 f4        jr   nc,$1007
1013: 0f           rrca
1014: 04           inc  b
1015: 00           nop
1016: 02           ld   (bc),a
1017: 0e 10        ld   c,$10
1019: 02           ld   (bc),a
101a: f0           ret  p
101b: 03           inc  bc
101c: 01 07 08     ld   bc,$0807
101f: 00           nop
1020: 06 38        ld   b,$38
1022: 06 3a        ld   b,$3A
1024: 06 3e        ld   b,$3E
1026: 06 42        ld   b,$42
1028: 06 46        ld   b,$46
102a: 06 48        ld   b,$48
102c: 06 4c        ld   b,$4C
102e: 06 50        ld   b,$50
1030: 07           rlca
1031: 06 52        ld   b,$52
1033: 06 56        ld   b,$56
1035: 06 5a        ld   b,$5A
1037: 06 5e        ld   b,$5E
1039: 06 60        ld   b,$60
103b: 06 64        ld   b,$64
103d: 06 7c        ld   b,$7C
103f: 06 80        ld   b,$80
1041: 06 82        ld   b,$82
1043: 06 86        ld   b,$86
1045: 06 8a        ld   b,$8A
1047: 06 8e        ld   b,$8E
1049: 06 90        ld   b,$90
104b: 06 94        ld   b,$94
104d: 06 98        ld   b,$98
104f: 20 33        jr   nz,$1084
1051: 09           add  hl,bc
1052: 30 1a        jr   nc,$106E
1054: 10 04        djnz $105A
1056: 00           nop
1057: 02           ld   (bc),a
1058: 0e 07        ld   c,$07
105a: 08           ex   af,af'
105b: 1e 06        ld   e,$06
105d: 7c           ld   a,h
105e: 08           ex   af,af'
105f: 14           inc  d
1060: 06 7a        ld   b,$7A
1062: 08           ex   af,af'
1063: 0a           ld   a,(bc)
1064: 06 78        ld   b,$78
1066: 08           ex   af,af'
1067: 00           nop
1068: 06 76        ld   b,$76
106a: 07           rlca
106b: 06 72        ld   b,$72
106d: 06 6e        ld   b,$6E
106f: 06 6a        ld   b,$6A
1071: 06 68        ld   b,$68
1073: 06 64        ld   b,$64
1075: 06 60        ld   b,$60
1077: 06 5e        ld   b,$5E
1079: 06 5a        ld   b,$5A
107b: 06 56        ld   b,$56
107d: 06 52        ld   b,$52
107f: 06 50        ld   b,$50
1081: 06 4c        ld   b,$4C
1083: 06 48        ld   b,$48
1085: 06 46        ld   b,$46
1087: 06 42        ld   b,$42
1089: 06 3e        ld   b,$3E
108b: 06 3a        ld   b,$3A
108d: 06 38        ld   b,$38
108f: 06 34        ld   b,$34
1091: ff           rst  $38
1092: 04           inc  b
1093: 01 02 0d     ld   bc,$0D02
1096: f0           ret  p
1097: 01 00 06     ld   bc,$0600
109a: 86           add  a,(hl)
109b: 03           inc  bc
109c: 06 90        ld   b,$90
109e: 06 9e        ld   b,$9E
10a0: ff           rst  $38
10a1: 04           inc  b
10a2: 01 02 0f     ld   bc,$0F02
10a5: 07           rlca
10a6: 40           ld   b,b
10a7: 08           ex   af,af'
10a8: 07           rlca
10a9: 05           dec  b
10aa: 08           ex   af,af'
10ab: 0a           ld   a,(bc)
10ac: 05           dec  b
10ad: 08           ex   af,af'
10ae: 0f           rrca
10af: 15           dec  d
10b0: 08           ex   af,af'
10b1: 0a           ld   a,(bc)
10b2: 15           dec  d
10b3: 08           ex   af,af'
10b4: 05           dec  b
10b5: 05           dec  b
10b6: 08           ex   af,af'
10b7: 03           inc  bc
10b8: 05           dec  b
10b9: 08           ex   af,af'
10ba: 00           nop
10bb: 35           dec  (hl)
10bc: ff           rst  $38
10bd: 04           inc  b
10be: 00           nop
10bf: 02           ld   (bc),a
10c0: 0f           rrca
10c1: 07           rlca
10c2: 08           ex   af,af'
10c3: 1e 06        ld   e,$06
10c5: 94           sub  h
10c6: 06 4c        ld   b,$4C
10c8: 06 96        ld   b,$96
10ca: 06 4e        ld   b,$4E
10cc: 06 94        ld   b,$94
10ce: 04           inc  b
10cf: 05           dec  b
10d0: 0a           ld   a,(bc)
10d1: 01 76 96     ld   bc,$9676
10d4: ff           rst  $38
10d5: 04           inc  b
10d6: 00           nop
10d7: 02           ld   (bc),a
10d8: 0f           rrca
10d9: 07           rlca
10da: 08           ex   af,af'
10db: 0a           ld   a,(bc)
10dc: 06 18        ld   b,$18
10de: 06 20        ld   b,$20
10e0: 06 18        ld   b,$18
10e2: 06 20        ld   b,$20
10e4: 73           ld   (hl),e
10e5: 04           inc  b
10e6: 03           inc  bc
10e7: 0a           ld   a,(bc)
10e8: 01 08 1e     ld   bc,$1E08
10eb: 76           halt
10ec: 8a           adc  a,d
10ed: ff           rst  $38
10ee: 04           inc  b
10ef: 01 02 0e     ld   bc,$0E02
10f2: 0e 08        ld   c,$08
10f4: 07           rlca
10f5: 08           ex   af,af'
10f6: 05           dec  b
10f7: 06 8a        ld   b,$8A
10f9: 08           ex   af,af'
10fa: 04           inc  b
10fb: 15           dec  d
10fc: 08           ex   af,af'
10fd: 03           inc  bc
10fe: 15           dec  d
10ff: 08           ex   af,af'
1100: 02           ld   (bc),a
1101: 05           dec  b
1102: 08           ex   af,af'
1103: 01 05 08     ld   bc,$0805
1106: 00           nop
1107: 05           dec  b
1108: ff           rst  $38
1109: b0           or   b
110a: 13           inc  de
110b: 04           inc  b
110c: 01 02 0f     ld   bc,$0F02
110f: 06 90        ld   b,$90
1111: 06 8e        ld   b,$8E
1113: 06 8c        ld   b,$8C
1115: 06 8a        ld   b,$8A
1117: 06 88        ld   b,$88
1119: 06 86        ld   b,$86
111b: 06 84        ld   b,$84
111d: 06 82        ld   b,$82
111f: 06 80        ld   b,$80
1121: 06 7e        ld   b,$7E
1123: 06 7c        ld   b,$7C
1125: 06 7a        ld   b,$7A
1127: 06 78        ld   b,$78
1129: 0c           inc  c
112a: aa           xor  d
112b: 11 01 00     ld   de,$0001
112e: 00           nop
112f: 40           ld   b,b
1130: 07           rlca
1131: 08           ex   af,af'
1132: 03           inc  bc
1133: 02           ld   (bc),a
1134: 0b           dec  bc
1135: 04           inc  b
1136: 0f           rrca
1137: 0a           ld   a,(bc)
1138: 01 b5 ff     ld   bc,$FFB5
113b: b0           or   b
113c: 12           ld   (de),a
113d: 10 04        djnz $1143
113f: 06 60        ld   b,$60
1141: 06 5e        ld   b,$5E
1143: 06 5c        ld   b,$5C
1145: 06 5a        ld   b,$5A
1147: 06 58        ld   b,$58
1149: 06 56        ld   b,$56
114b: 06 54        ld   b,$54
114d: 06 52        ld   b,$52
114f: 06 50        ld   b,$50
1151: 06 4e        ld   b,$4E
1153: 06 4c        ld   b,$4C
1155: 06 4a        ld   b,$4A
1157: 06 48        ld   b,$48
1159: 20 33        jr   nz,$118E
115b: 09           add  hl,bc
115c: 30 3f        jr   nc,$119D
115e: 11 b0 13     ld   de,$13B0
1161: 04           inc  b
1162: 01 02 0f     ld   bc,$0F02
1165: 0c           inc  c
1166: aa           xor  d
1167: 11 06 30     ld   de,$3006
116a: 06 2e        ld   b,$2E
116c: 06 2c        ld   b,$2C
116e: 06 2a        ld   b,$2A
1170: 06 28        ld   b,$28
1172: 06 26        ld   b,$26
1174: 06 24        ld   b,$24
1176: 06 22        ld   b,$22
1178: 06 20        ld   b,$20
117a: 06 1e        ld   b,$1E
117c: 06 1c        ld   b,$1C
117e: 06 1a        ld   b,$1A
1180: 06 18        ld   b,$18
1182: 40           ld   b,b
1183: 30 2c        jr   nc,$11B1
1185: 11 b0 12     ld   de,$12B0
1188: 10 04        djnz $118E
118a: 06 48        ld   b,$48
118c: 06 46        ld   b,$46
118e: 06 44        ld   b,$44
1190: 06 42        ld   b,$42
1192: 06 40        ld   b,$40
1194: 06 3e        ld   b,$3E
1196: 06 3c        ld   b,$3C
1198: 06 3a        ld   b,$3A
119a: 06 38        ld   b,$38
119c: 06 36        ld   b,$36
119e: 06 34        ld   b,$34
11a0: 06 32        ld   b,$32
11a2: 06 30        ld   b,$30
11a4: 20 33        jr   nz,$11D9
11a6: 09           add  hl,bc
11a7: 30 8a        jr   nc,$1133
11a9: 11 06 78     ld   de,$7806
11ac: 06 76        ld   b,$76
11ae: 06 74        ld   b,$74
11b0: 06 72        ld   b,$72
11b2: 06 70        ld   b,$70
11b4: 06 6e        ld   b,$6E
11b6: 06 6c        ld   b,$6C
11b8: 06 6a        ld   b,$6A
11ba: 06 68        ld   b,$68
11bc: 06 66        ld   b,$66
11be: 06 64        ld   b,$64
11c0: 06 62        ld   b,$62
11c2: 16 60        ld   d,$60
11c4: 06 5e        ld   b,$5E
11c6: 06 5c        ld   b,$5C
11c8: 06 5a        ld   b,$5A
11ca: 06 58        ld   b,$58
11cc: 06 56        ld   b,$56
11ce: 06 54        ld   b,$54
11d0: 06 52        ld   b,$52
11d2: 06 50        ld   b,$50
11d4: 06 4e        ld   b,$4E
11d6: 06 4c        ld   b,$4C
11d8: 06 4a        ld   b,$4A
11da: 16 48        ld   d,$48
11dc: 06 46        ld   b,$46
11de: 06 44        ld   b,$44
11e0: 06 42        ld   b,$42
11e2: 06 40        ld   b,$40
11e4: 06 3e        ld   b,$3E
11e6: 06 3c        ld   b,$3C
11e8: 06 3a        ld   b,$3A
11ea: 06 38        ld   b,$38
11ec: 06 36        ld   b,$36
11ee: 06 34        ld   b,$34
11f0: 06 32        ld   b,$32
11f2: 06 30        ld   b,$30
11f4: 0d           dec  c
11f5: 04           inc  b
11f6: 00           nop
11f7: 02           ld   (bc),a
11f8: 0f           rrca
11f9: 07           rlca
11fa: 08           ex   af,af'
11fb: 1e 06        ld   e,$06
11fd: a8           xor  b
11fe: 06 b0        ld   b,$B0
1200: 06 a8        ld   b,$A8
1202: b3           or   e
1203: 06 aa        ld   b,$AA
1205: 06 b2        ld   b,$B2
1207: 33           inc  sp
1208: 06 aa        ld   b,$AA
120a: 06 b2        ld   b,$B2
120c: 33           inc  sp
120d: 06 aa        ld   b,$AA
120f: 06 b2        ld   b,$B2
1211: 33           inc  sp
1212: 06 aa        ld   b,$AA
1214: 06 b2        ld   b,$B2
1216: 33           inc  sp
1217: ff           rst  $38
1218: 04           inc  b
1219: 00           nop
121a: 02           ld   (bc),a
121b: 0f           rrca
121c: 07           rlca
121d: 08           ex   af,af'
121e: 14           inc  d
121f: 06 84        ld   b,$84
1221: 08           ex   af,af'
1222: 0f           rrca
1223: 06 86        ld   b,$86
1225: 08           ex   af,af'
1226: 0a           ld   a,(bc)
1227: 06 88        ld   b,$88
1229: 08           ex   af,af'
122a: 0a           ld   a,(bc)
122b: 06 8a        ld   b,$8A
122d: 08           ex   af,af'
122e: 0a           ld   a,(bc)
122f: 06 8c        ld   b,$8C
1231: 08           ex   af,af'
1232: 0a           ld   a,(bc)
1233: 06 8e        ld   b,$8E
1235: 08           ex   af,af'
1236: 0a           ld   a,(bc)
1237: 06 90        ld   b,$90
1239: 08           ex   af,af'
123a: 0a           ld   a,(bc)
123b: 06 92        ld   b,$92
123d: 08           ex   af,af'
123e: 0a           ld   a,(bc)
123f: 06 94        ld   b,$94
1241: 08           ex   af,af'
1242: 0a           ld   a,(bc)
1243: 06 96        ld   b,$96
1245: 08           ex   af,af'
1246: 0a           ld   a,(bc)
1247: 06 98        ld   b,$98
1249: 08           ex   af,af'
124a: 0a           ld   a,(bc)
124b: 06 9a        ld   b,$9A
124d: 08           ex   af,af'
124e: 0a           ld   a,(bc)
124f: 06 9c        ld   b,$9C
1251: ff           rst  $38
1252: 02           ld   (bc),a
1253: 0b           dec  bc
1254: 04           inc  b
1255: 05           dec  b
1256: 0a           ld   a,(bc)
1257: 01 10 02     ld   bc,$0210
125a: 56           ld   d,(hl)
125b: 64           ld   h,h
125c: 56           ld   d,(hl)
125d: 68           ld   l,b
125e: 56           ld   d,(hl)
125f: 6a           ld   l,d
1260: 56           ld   d,(hl)
1261: 64           ld   h,h
1262: 56           ld   d,(hl)
1263: 6e           ld   l,(hl)
1264: 56           ld   d,(hl)
1265: 68           ld   l,b
1266: 56           ld   d,(hl)
1267: 6a           ld   l,d
1268: 0b           dec  bc
1269: 56           ld   d,(hl)
126a: 64           ld   h,h
126b: 0a           ld   a,(bc)
126c: 01 56 64     ld   bc,$6456
126f: 56           ld   d,(hl)
1270: 68           ld   l,b
1271: 56           ld   d,(hl)
1272: 6a           ld   l,d
1273: 56           ld   d,(hl)
1274: 64           ld   h,h
1275: 56           ld   d,(hl)
1276: 6e           ld   l,(hl)
1277: 56           ld   d,(hl)
1278: 68           ld   l,b
1279: 56           ld   d,(hl)
127a: 6a           ld   l,d
127b: 0b           dec  bc
127c: 56           ld   d,(hl)
127d: 64           ld   h,h
127e: 0a           ld   a,(bc)
127f: 01 56 64     ld   bc,$6456
1282: 56           ld   d,(hl)
1283: 68           ld   l,b
1284: 56           ld   d,(hl)
1285: 6a           ld   l,d
1286: 56           ld   d,(hl)
1287: 64           ld   h,h
1288: 56           ld   d,(hl)
1289: 6e           ld   l,(hl)
128a: 56           ld   d,(hl)
128b: 68           ld   l,b
128c: 56           ld   d,(hl)
128d: 6a           ld   l,d
128e: 0b           dec  bc
128f: 56           ld   d,(hl)
1290: 64           ld   h,h
1291: 0a           ld   a,(bc)
1292: 01 56 64     ld   bc,$6456
1295: 56           ld   d,(hl)
1296: 68           ld   l,b
1297: 56           ld   d,(hl)
1298: 6a           ld   l,d
1299: 56           ld   d,(hl)
129a: 64           ld   h,h
129b: 56           ld   d,(hl)
129c: 6e           ld   l,(hl)
129d: 56           ld   d,(hl)
129e: 68           ld   l,b
129f: 56           ld   d,(hl)
12a0: 6a           ld   l,d
12a1: 0b           dec  bc
12a2: 56           ld   d,(hl)
12a3: 60           ld   h,b
12a4: 0a           ld   a,(bc)
12a5: 01 56 60     ld   bc,$6056
12a8: 56           ld   d,(hl)
12a9: 64           ld   h,h
12aa: 56           ld   d,(hl)
12ab: 68           ld   l,b
12ac: 56           ld   d,(hl)
12ad: 60           ld   h,b
12ae: 56           ld   d,(hl)
12af: 6a           ld   l,d
12b0: 56           ld   d,(hl)
12b1: 64           ld   h,h
12b2: 56           ld   d,(hl)
12b3: 68           ld   l,b
12b4: 0b           dec  bc
12b5: 56           ld   d,(hl)
12b6: 60           ld   h,b
12b7: 0a           ld   a,(bc)
12b8: 01 56 60     ld   bc,$6056
12bb: 56           ld   d,(hl)
12bc: 64           ld   h,h
12bd: 56           ld   d,(hl)
12be: 68           ld   l,b
12bf: 56           ld   d,(hl)
12c0: 60           ld   h,b
12c1: 56           ld   d,(hl)
12c2: 6a           ld   l,d
12c3: 56           ld   d,(hl)
12c4: 68           ld   l,b
12c5: 56           ld   d,(hl)
12c6: 64           ld   h,h
12c7: 0b           dec  bc
12c8: 56           ld   d,(hl)
12c9: 60           ld   h,b
12ca: 0a           ld   a,(bc)
12cb: 01 56 5a     ld   bc,$5A56
12ce: 04           inc  b
12cf: 0b           dec  bc
12d0: 56           ld   d,(hl)
12d1: 5c           ld   e,h
12d2: 56           ld   d,(hl)
12d3: 60           ld   h,b
12d4: 04           inc  b
12d5: 05           dec  b
12d6: 04           inc  b
12d7: 05           dec  b
12d8: 56           ld   d,(hl)
12d9: 5a           ld   e,d
12da: 56           ld   d,(hl)
12db: 5c           ld   e,h
12dc: 56           ld   d,(hl)
12dd: 60           ld   h,b
12de: 56           ld   d,(hl)
12df: 6a           ld   l,d
12e0: 04           inc  b
12e1: 0b           dec  bc
12e2: 56           ld   d,(hl)
12e3: 68           ld   l,b
12e4: 56           ld   d,(hl)
12e5: 64           ld   h,h
12e6: 04           inc  b
12e7: 05           dec  b
12e8: 56           ld   d,(hl)
12e9: 5c           ld   e,h
12ea: 04           inc  b
12eb: 0b           dec  bc
12ec: 56           ld   d,(hl)
12ed: 60           ld   h,b
12ee: 04           inc  b
12ef: 05           dec  b
12f0: 20 f6        jr   nz,$12E8
12f2: 12           ld   (de),a
12f3: 30 5a        jr   nc,$134F
12f5: 12           ld   (de),a
12f6: 56           ld   d,(hl)
12f7: 5c           ld   e,h
12f8: 56           ld   d,(hl)
12f9: 60           ld   h,b
12fa: 56           ld   d,(hl)
12fb: 64           ld   h,h
12fc: 04           inc  b
12fd: 0b           dec  bc
12fe: 56           ld   d,(hl)
12ff: 5c           ld   e,h
1300: 04           inc  b
1301: 05           dec  b
1302: 56           ld   d,(hl)
1303: 60           ld   h,b
1304: 56           ld   d,(hl)
1305: 64           ld   h,h
1306: 56           ld   d,(hl)
1307: 5c           ld   e,h
1308: 56           ld   d,(hl)
1309: 60           ld   h,b
130a: 56           ld   d,(hl)
130b: 64           ld   h,h
130c: 56           ld   d,(hl)
130d: 68           ld   l,b
130e: 04           inc  b
130f: 0b           dec  bc
1310: 56           ld   d,(hl)
1311: 60           ld   h,b
1312: 04           inc  b
1313: 05           dec  b
1314: 56           ld   d,(hl)
1315: 64           ld   h,h
1316: 56           ld   d,(hl)
1317: 68           ld   l,b
1318: 56           ld   d,(hl)
1319: 60           ld   h,b
131a: 56           ld   d,(hl)
131b: 64           ld   h,h
131c: 56           ld   d,(hl)
131d: 68           ld   l,b
131e: 56           ld   d,(hl)
131f: 6a           ld   l,d
1320: 04           inc  b
1321: 0b           dec  bc
1322: 56           ld   d,(hl)
1323: 64           ld   h,h
1324: 04           inc  b
1325: 05           dec  b
1326: 56           ld   d,(hl)
1327: 68           ld   l,b
1328: 56           ld   d,(hl)
1329: 6a           ld   l,d
132a: 56           ld   d,(hl)
132b: 64           ld   h,h
132c: 56           ld   d,(hl)
132d: 68           ld   l,b
132e: 56           ld   d,(hl)
132f: 68           ld   l,b
1330: 56           ld   d,(hl)
1331: 6a           ld   l,d
1332: 56           ld   d,(hl)
1333: 6e           ld   l,(hl)
1334: 53           ld   d,e
1335: 56           ld   d,(hl)
1336: 68           ld   l,b
1337: 56           ld   d,(hl)
1338: 78           ld   a,b
1339: 56           ld   d,(hl)
133a: 78           ld   a,b
133b: 30 52        jr   nc,$138F
133d: 12           ld   (de),a
133e: 02           ld   (bc),a
133f: 0b           dec  bc
1340: 04           inc  b
1341: 05           dec  b
1342: 0a           ld   a,(bc)
1343: 01 10 02     ld   bc,$0210
1346: 56           ld   d,(hl)
1347: 5a           ld   e,d
1348: 56           ld   d,(hl)
1349: 60           ld   h,b
134a: 56           ld   d,(hl)
134b: 64           ld   h,h
134c: 56           ld   d,(hl)
134d: 5a           ld   e,d
134e: 56           ld   d,(hl)
134f: 64           ld   h,h
1350: 56           ld   d,(hl)
1351: 60           ld   h,b
1352: 56           ld   d,(hl)
1353: 64           ld   h,h
1354: 0b           dec  bc
1355: 56           ld   d,(hl)
1356: 5a           ld   e,d
1357: 0a           ld   a,(bc)
1358: 01 56 5a     ld   bc,$5A56
135b: 56           ld   d,(hl)
135c: 60           ld   h,b
135d: 56           ld   d,(hl)
135e: 64           ld   h,h
135f: 56           ld   d,(hl)
1360: 5a           ld   e,d
1361: 56           ld   d,(hl)
1362: 64           ld   h,h
1363: 56           ld   d,(hl)
1364: 60           ld   h,b
1365: 56           ld   d,(hl)
1366: 64           ld   h,h
1367: 0b           dec  bc
1368: 56           ld   d,(hl)
1369: 5c           ld   e,h
136a: 0a           ld   a,(bc)
136b: 01 56 5c     ld   bc,$5C56
136e: 56           ld   d,(hl)
136f: 60           ld   h,b
1370: 56           ld   d,(hl)
1371: 64           ld   h,h
1372: 56           ld   d,(hl)
1373: 5c           ld   e,h
1374: 56           ld   d,(hl)
1375: 64           ld   h,h
1376: 56           ld   d,(hl)
1377: 60           ld   h,b
1378: 56           ld   d,(hl)
1379: 64           ld   h,h
137a: 0b           dec  bc
137b: 56           ld   d,(hl)
137c: 5c           ld   e,h
137d: 0a           ld   a,(bc)
137e: 01 56 5c     ld   bc,$5C56
1381: 56           ld   d,(hl)
1382: 60           ld   h,b
1383: 56           ld   d,(hl)
1384: 64           ld   h,h
1385: 56           ld   d,(hl)
1386: 5c           ld   e,h
1387: 56           ld   d,(hl)
1388: 64           ld   h,h
1389: 56           ld   d,(hl)
138a: 60           ld   h,b
138b: 56           ld   d,(hl)
138c: 64           ld   h,h
138d: 0b           dec  bc
138e: 56           ld   d,(hl)
138f: 56           ld   d,(hl)
1390: 0a           ld   a,(bc)
1391: 01 56 56     ld   bc,$5656
1394: 56           ld   d,(hl)
1395: 5e           ld   e,(hl)
1396: 56           ld   d,(hl)
1397: 48           ld   c,b
1398: 56           ld   d,(hl)
1399: 56           ld   d,(hl)
139a: 56           ld   d,(hl)
139b: 60           ld   h,b
139c: 56           ld   d,(hl)
139d: 5e           ld   e,(hl)
139e: 56           ld   d,(hl)
139f: 60           ld   h,b
13a0: 0b           dec  bc
13a1: 56           ld   d,(hl)
13a2: 56           ld   d,(hl)
13a3: 0a           ld   a,(bc)
13a4: 01 56 56     ld   bc,$5656
13a7: 56           ld   d,(hl)
13a8: 5e           ld   e,(hl)
13a9: 56           ld   d,(hl)
13aa: 48           ld   c,b
13ab: 56           ld   d,(hl)
13ac: 56           ld   d,(hl)
13ad: 56           ld   d,(hl)
13ae: 60           ld   h,b
13af: 56           ld   d,(hl)
13b0: 60           ld   h,b
13b1: 56           ld   d,(hl)
13b2: 5e           ld   e,(hl)
13b3: 56           ld   d,(hl)
13b4: 56           ld   d,(hl)
13b5: 56           ld   d,(hl)
13b6: 52           ld   d,d
13b7: 04           inc  b
13b8: 0b           dec  bc
13b9: 56           ld   d,(hl)
13ba: 56           ld   d,(hl)
13bb: 56           ld   d,(hl)
13bc: 5a           ld   e,d
13bd: 04           inc  b
13be: 05           dec  b
13bf: 56           ld   d,(hl)
13c0: 52           ld   d,d
13c1: 56           ld   d,(hl)
13c2: 56           ld   d,(hl)
13c3: 56           ld   d,(hl)
13c4: 5a           ld   e,d
13c5: 56           ld   d,(hl)
13c6: 60           ld   h,b
13c7: 04           inc  b
13c8: 0b           dec  bc
13c9: 56           ld   d,(hl)
13ca: 60           ld   h,b
13cb: 56           ld   d,(hl)
13cc: 5c           ld   e,h
13cd: 04           inc  b
13ce: 05           dec  b
13cf: 56           ld   d,(hl)
13d0: 56           ld   d,(hl)
13d1: 04           inc  b
13d2: 0b           dec  bc
13d3: 56           ld   d,(hl)
13d4: 5a           ld   e,d
13d5: 04           inc  b
13d6: 05           dec  b
13d7: 20 dd        jr   nz,$13B6
13d9: 13           inc  de
13da: 30 46        jr   nc,$1422
13dc: 13           inc  de
13dd: 56           ld   d,(hl)
13de: 56           ld   d,(hl)
13df: 56           ld   d,(hl)
13e0: 5a           ld   e,d
13e1: 56           ld   d,(hl)
13e2: 5c           ld   e,h
13e3: 04           inc  b
13e4: 0b           dec  bc
13e5: 56           ld   d,(hl)
13e6: 56           ld   d,(hl)
13e7: 04           inc  b
13e8: 05           dec  b
13e9: 56           ld   d,(hl)
13ea: 5a           ld   e,d
13eb: 56           ld   d,(hl)
13ec: 5c           ld   e,h
13ed: 56           ld   d,(hl)
13ee: 56           ld   d,(hl)
13ef: 56           ld   d,(hl)
13f0: 5a           ld   e,d
13f1: 56           ld   d,(hl)
13f2: 5c           ld   e,h
13f3: 56           ld   d,(hl)
13f4: 60           ld   h,b
13f5: 04           inc  b
13f6: 0b           dec  bc
13f7: 56           ld   d,(hl)
13f8: 5a           ld   e,d
13f9: 04           inc  b
13fa: 05           dec  b
13fb: 56           ld   d,(hl)
13fc: 5c           ld   e,h
13fd: 56           ld   d,(hl)
13fe: 60           ld   h,b
13ff: 56           ld   d,(hl)
1400: 5a           ld   e,d
1401: 56           ld   d,(hl)
1402: 5c           ld   e,h
1403: 56           ld   d,(hl)
1404: 60           ld   h,b
1405: 56           ld   d,(hl)
1406: 64           ld   h,h
1407: 04           inc  b
1408: 0b           dec  bc
1409: 56           ld   d,(hl)
140a: 5c           ld   e,h
140b: 04           inc  b
140c: 05           dec  b
140d: 56           ld   d,(hl)
140e: 60           ld   h,b
140f: 56           ld   d,(hl)
1410: 64           ld   h,h
1411: 56           ld   d,(hl)
1412: 5c           ld   e,h
1413: 56           ld   d,(hl)
1414: 60           ld   h,b
1415: 56           ld   d,(hl)
1416: 60           ld   h,b
1417: 56           ld   d,(hl)
1418: 64           ld   h,h
1419: 56           ld   d,(hl)
141a: 68           ld   l,b
141b: 53           ld   d,e
141c: 56           ld   d,(hl)
141d: 60           ld   h,b
141e: 56           ld   d,(hl)
141f: 6e           ld   l,(hl)
1420: 56           ld   d,(hl)
1421: 6e           ld   l,(hl)
1422: 30 3e        jr   nc,$1462
1424: 13           inc  de
1425: 02           ld   (bc),a
1426: 0b           dec  bc
1427: 04           inc  b
1428: 05           dec  b
1429: 0a           ld   a,(bc)
142a: 01 10 02     ld   bc,$0210
142d: 56           ld   d,(hl)
142e: 34           inc  (hl)
142f: 56           ld   d,(hl)
1430: 4c           ld   c,h
1431: 56           ld   d,(hl)
1432: 34           inc  (hl)
1433: 56           ld   d,(hl)
1434: 4c           ld   c,h
1435: 56           ld   d,(hl)
1436: 34           inc  (hl)
1437: 56           ld   d,(hl)
1438: 4c           ld   c,h
1439: 56           ld   d,(hl)
143a: 34           inc  (hl)
143b: 56           ld   d,(hl)
143c: 4c           ld   c,h
143d: 56           ld   d,(hl)
143e: 34           inc  (hl)
143f: 56           ld   d,(hl)
1440: 4c           ld   c,h
1441: 56           ld   d,(hl)
1442: 34           inc  (hl)
1443: 56           ld   d,(hl)
1444: 4c           ld   c,h
1445: 56           ld   d,(hl)
1446: 34           inc  (hl)
1447: 56           ld   d,(hl)
1448: 4c           ld   c,h
1449: 56           ld   d,(hl)
144a: 34           inc  (hl)
144b: 56           ld   d,(hl)
144c: 44           ld   b,h
144d: 56           ld   d,(hl)
144e: 2c           inc  l
144f: 56           ld   d,(hl)
1450: 44           ld   b,h
1451: 56           ld   d,(hl)
1452: 2c           inc  l
1453: 56           ld   d,(hl)
1454: 44           ld   b,h
1455: 56           ld   d,(hl)
1456: 2c           inc  l
1457: 56           ld   d,(hl)
1458: 44           ld   b,h
1459: 56           ld   d,(hl)
145a: 2c           inc  l
145b: 56           ld   d,(hl)
145c: 44           ld   b,h
145d: 56           ld   d,(hl)
145e: 2c           inc  l
145f: 56           ld   d,(hl)
1460: 44           ld   b,h
1461: 56           ld   d,(hl)
1462: 2c           inc  l
1463: 56           ld   d,(hl)
1464: 44           ld   b,h
1465: 56           ld   d,(hl)
1466: 2c           inc  l
1467: 56           ld   d,(hl)
1468: 44           ld   b,h
1469: 56           ld   d,(hl)
146a: 2c           inc  l
146b: 56           ld   d,(hl)
146c: 48           ld   c,b
146d: 56           ld   d,(hl)
146e: 30 56        jr   nc,$14C6
1470: 48           ld   c,b
1471: 56           ld   d,(hl)
1472: 30 56        jr   nc,$14CA
1474: 48           ld   c,b
1475: 56           ld   d,(hl)
1476: 30 56        jr   nc,$14CE
1478: 48           ld   c,b
1479: 56           ld   d,(hl)
147a: 30 56        jr   nc,$14D2
147c: 48           ld   c,b
147d: 56           ld   d,(hl)
147e: 30 56        jr   nc,$14D6
1480: 48           ld   c,b
1481: 56           ld   d,(hl)
1482: 30 56        jr   nc,$14DA
1484: 48           ld   c,b
1485: 56           ld   d,(hl)
1486: 30 56        jr   nc,$14DE
1488: 48           ld   c,b
1489: 56           ld   d,(hl)
148a: 30 56        jr   nc,$14E2
148c: 48           ld   c,b
148d: 56           ld   d,(hl)
148e: 22 56 3a     ld   ($3A56),hl
1491: 56           ld   d,(hl)
1492: 22 56 3a     ld   ($3A56),hl
1495: 56           ld   d,(hl)
1496: 22 56 3a     ld   ($3A56),hl
1499: 56           ld   d,(hl)
149a: 22 56 3a     ld   ($3A56),hl
149d: 56           ld   d,(hl)
149e: 22 56 3a     ld   ($3A56),hl
14a1: 56           ld   d,(hl)
14a2: 22 56 3a     ld   ($3A56),hl
14a5: 56           ld   d,(hl)
14a6: 22 56 3a     ld   ($3A56),hl
14a9: 56           ld   d,(hl)
14aa: 22 56 3a     ld   ($3A56),hl
14ad: 20 b3        jr   nz,$1462
14af: 14           inc  d
14b0: 30 2d        jr   nc,$14DF
14b2: 14           inc  d
14b3: 56           ld   d,(hl)
14b4: 26 56        ld   h,$56
14b6: 3e 56        ld   a,$56
14b8: 26 56        ld   h,$56
14ba: 3e 56        ld   a,$56
14bc: 26 56        ld   h,$56
14be: 3e 56        ld   a,$56
14c0: 26 56        ld   h,$56
14c2: 3e 56        ld   a,$56
14c4: 2a 56 42     ld   hl,($4256)
14c7: 56           ld   d,(hl)
14c8: 2a 56 42     ld   hl,($4256)
14cb: 56           ld   d,(hl)
14cc: 2a 56 42     ld   hl,($4256)
14cf: 56           ld   d,(hl)
14d0: 2a 56 42     ld   hl,($4256)
14d3: 56           ld   d,(hl)
14d4: 2c           inc  l
14d5: 56           ld   d,(hl)
14d6: 44           ld   b,h
14d7: 56           ld   d,(hl)
14d8: 2c           inc  l
14d9: 56           ld   d,(hl)
14da: 44           ld   b,h
14db: 56           ld   d,(hl)
14dc: 2c           inc  l
14dd: 56           ld   d,(hl)
14de: 44           ld   b,h
14df: 56           ld   d,(hl)
14e0: 2c           inc  l
14e1: 56           ld   d,(hl)
14e2: 44           ld   b,h
14e3: 56           ld   d,(hl)
14e4: 30 56        jr   nc,$153C
14e6: 48           ld   c,b
14e7: 56           ld   d,(hl)
14e8: 30 56        jr   nc,$1540
14ea: 48           ld   c,b
14eb: 56           ld   d,(hl)
14ec: 30 56        jr   nc,$1544
14ee: 48           ld   c,b
14ef: 56           ld   d,(hl)
14f0: 30 56        jr   nc,$1548
14f2: 48           ld   c,b
14f3: 30 25        jr   nc,$151A
14f5: 14           inc  d
14f6: 02           ld   (bc),a
14f7: 0f           rrca
14f8: 10 02        djnz $14FC
14fa: 0a           ld   a,(bc)
14fb: 01 90 0a     ld   bc,$0A90
14fe: 04           inc  b
14ff: 01 76 78     ld   bc,$7876
1502: 76           halt
1503: 86           add  a,(hl)
1504: 04           inc  b
1505: 00           nop
1506: 06 90        ld   b,$90
1508: 06 98        ld   b,$98
150a: 06 9e        ld   b,$9E
150c: 06 a2        ld   b,$A2
150e: 06 a6        ld   b,$A6
1510: 06 a8        ld   b,$A8
1512: 06 a6        ld   b,$A6
1514: 06 a2        ld   b,$A2
1516: 06 9e        ld   b,$9E
1518: 06 98        ld   b,$98
151a: 06 90        ld   b,$90
151c: 06 60        ld   b,$60
151e: 20 33        jr   nz,$1553
1520: 09           add  hl,bc
1521: 30 fe        jr   nc,$1521
1523: 14           inc  d
1524: 02           ld   (bc),a
1525: 0f           rrca
1526: 04           inc  b
1527: 02           ld   (bc),a
1528: 10 04        djnz $152E
152a: 0a           ld   a,(bc)
152b: 01 46 60     ld   bc,$6046
152e: 46           ld   b,(hl)
152f: 68           ld   l,b
1530: 46           ld   b,(hl)
1531: 6e           ld   l,(hl)
1532: 46           ld   b,(hl)
1533: 78           ld   a,b
1534: 04           inc  b
1535: 03           inc  bc
1536: 86           add  a,(hl)
1537: 80           add  a,b
1538: 04           inc  b
1539: 02           ld   (bc),a
153a: 20 33        jr   nz,$156F
153c: 09           add  hl,bc
153d: 30 2c        jr   nc,$156B
153f: 15           dec  d
1540: 02           ld   (bc),a
1541: 0d           dec  c
1542: 04           inc  b
1543: 00           nop
1544: 06 a8        ld   b,$A8
1546: 06 1c        ld   b,$1C
1548: 06 a2        ld   b,$A2
154a: 06 26        ld   b,$26
154c: 06 98        ld   b,$98
154e: 06 2e        ld   b,$2E
1550: 06 90        ld   b,$90
1552: 06 34        ld   b,$34
1554: 06 8a        ld   b,$8A
1556: 06 3e        ld   b,$3E
1558: 06 80        ld   b,$80
155a: 06 46        ld   b,$46
155c: 06 78        ld   b,$78
155e: 06 4c        ld   b,$4C
1560: 06 72        ld   b,$72
1562: 06 56        ld   b,$56
1564: 06 68        ld   b,$68
1566: 06 5e        ld   b,$5E
1568: 06 60        ld   b,$60
156a: 06 64        ld   b,$64
156c: 0e f6        ld   c,$F6
156e: f5           push af
156f: 0e 14        ld   c,$14
1571: f6 48        or   $48
1573: 0a           ld   a,(bc)
1574: 01 35 ff     ld   bc,$FF35
1577: 02           ld   (bc),a
1578: 0f           rrca
1579: 04           inc  b
157a: 00           nop
157b: 0e e0        ld   c,$E0
157d: 07           rlca
157e: 08           ex   af,af'
157f: 0a           ld   a,(bc)
1580: f6 90        or   $90
1582: 07           rlca
1583: 75           ld   (hl),l
1584: ff           rst  $38
1585: 02           ld   (bc),a
1586: 0e 04        ld   c,$04
1588: 00           nop
1589: 07           rlca
158a: 08           ex   af,af'
158b: 10 06        djnz $1593
158d: 30 06        jr   nc,$1595
158f: 48           ld   c,b
1590: 06 3e        ld   b,$3E
1592: 06 3a        ld   b,$3A
1594: 06 38        ld   b,$38
1596: 06 34        ld   b,$34
1598: 06 30        ld   b,$30
159a: 06 26        ld   b,$26
159c: 73           ld   (hl),e
159d: 04           inc  b
159e: 01 08 0f     ld   bc,$0F08
15a1: 15           dec  d
15a2: 08           ex   af,af'
15a3: 0e 15        ld   c,$15
15a5: 02           ld   (bc),a
15a6: 0e 08        ld   c,$08
15a8: 0d           dec  c
15a9: 15           dec  d
15aa: 08           ex   af,af'
15ab: 0c           inc  c
15ac: 15           dec  d
15ad: 02           ld   (bc),a
15ae: 0d           dec  c
15af: 08           ex   af,af'
15b0: 0b           dec  bc
15b1: 15           dec  d
15b2: 08           ex   af,af'
15b3: 0a           ld   a,(bc)
15b4: 15           dec  d
15b5: 02           ld   (bc),a
15b6: 0c           inc  c
15b7: 08           ex   af,af'
15b8: 09           add  hl,bc
15b9: 15           dec  d
15ba: 08           ex   af,af'
15bb: 08           ex   af,af'
15bc: 15           dec  d
15bd: 02           ld   (bc),a
15be: 0b           dec  bc
15bf: 08           ex   af,af'
15c0: 07           rlca
15c1: 15           dec  d
15c2: 08           ex   af,af'
15c3: 06 15        ld   b,$15
15c5: 02           ld   (bc),a
15c6: 0a           ld   a,(bc)
15c7: 08           ex   af,af'
15c8: 05           dec  b
15c9: 15           dec  d
15ca: 08           ex   af,af'
15cb: 04           inc  b
15cc: 15           dec  d
15cd: 02           ld   (bc),a
15ce: 09           add  hl,bc
15cf: 08           ex   af,af'
15d0: 03           inc  bc
15d1: 15           dec  d
15d2: 08           ex   af,af'
15d3: 02           ld   (bc),a
15d4: 15           dec  d
15d5: 02           ld   (bc),a
15d6: 08           ex   af,af'
15d7: 0a           ld   a,(bc)
15d8: 01 08 01     ld   bc,$0108
15db: 75           ld   (hl),l
15dc: ff           rst  $38
15dd: 02           ld   (bc),a
15de: 0e 04        ld   c,$04
15e0: 01 06 18     ld   bc,$1806
15e3: 06 4c        ld   b,$4C
15e5: 06 22        ld   b,$22
15e7: 06 2c        ld   b,$2C
15e9: 06 5e        ld   b,$5E
15eb: 06 38        ld   b,$38
15ed: 04           inc  b
15ee: 00           nop
15ef: 06 a8        ld   b,$A8
15f1: 06 80        ld   b,$80
15f3: 06 6e        ld   b,$6E
15f5: 06 18        ld   b,$18
15f7: 06 56        ld   b,$56
15f9: 06 38        ld   b,$38
15fb: 02           ld   (bc),a
15fc: 0b           dec  bc
15fd: 06 a8        ld   b,$A8
15ff: 06 80        ld   b,$80
1601: 06 6e        ld   b,$6E
1603: 06 18        ld   b,$18
1605: 06 56        ld   b,$56
1607: 06 38        ld   b,$38
1609: 02           ld   (bc),a
160a: 08           ex   af,af'
160b: 06 a8        ld   b,$A8
160d: 06 80        ld   b,$80
160f: 06 6e        ld   b,$6E
1611: 06 18        ld   b,$18
1613: 06 56        ld   b,$56
1615: 06 38        ld   b,$38
1617: 02           ld   (bc),a
1618: 05           dec  b
1619: 06 a8        ld   b,$A8
161b: 06 80        ld   b,$80
161d: 06 6e        ld   b,$6E
161f: 06 18        ld   b,$18
1621: 06 56        ld   b,$56
1623: 06 38        ld   b,$38
1625: 02           ld   (bc),a
1626: 02           ld   (bc),a
1627: 06 a8        ld   b,$A8
1629: 06 80        ld   b,$80
162b: 06 6e        ld   b,$6E
162d: 06 18        ld   b,$18
162f: 06 56        ld   b,$56
1631: 06 38        ld   b,$38
1633: ff           rst  $38
1634: 02           ld   (bc),a
1635: 0d           dec  c
1636: 04           inc  b
1637: 00           nop
1638: 07           rlca
1639: 08           ex   af,af'
163a: 07           rlca
163b: 0e fb        ld   c,$FB
163d: b6           or   (hl)
163e: 60           ld   h,b
163f: 08           ex   af,af'
1640: 05           dec  b
1641: 0e 07        ld   c,$07
1643: b5           or   l
1644: 08           ex   af,af'
1645: 03           inc  bc
1646: 0e fb        ld   c,$FB
1648: b5           or   l
1649: 08           ex   af,af'
164a: 00           nop
164b: 0e 07        ld   c,$07
164d: b5           or   l
164e: ff           rst  $38
164f: 02           ld   (bc),a
1650: 0f           rrca
1651: 04           inc  b
1652: 00           nop
1653: 06 48        ld   b,$48
1655: 06 58        ld   b,$58
1657: 06 4e        ld   b,$4E
1659: 06 5e        ld   b,$5E
165b: 06 50        ld   b,$50
165d: 06 5c        ld   b,$5C
165f: 06 4a        ld   b,$4A
1661: 06 56        ld   b,$56
1663: 02           ld   (bc),a
1664: 0c           inc  c
1665: 06 48        ld   b,$48
1667: 06 58        ld   b,$58
1669: 06 4e        ld   b,$4E
166b: 06 5e        ld   b,$5E
166d: 06 50        ld   b,$50
166f: 06 5c        ld   b,$5C
1671: 06 4a        ld   b,$4A
1673: 06 56        ld   b,$56
1675: 02           ld   (bc),a
1676: 09           add  hl,bc
1677: 06 48        ld   b,$48
1679: 06 58        ld   b,$58
167b: 06 4e        ld   b,$4E
167d: 06 5e        ld   b,$5E
167f: 06 50        ld   b,$50
1681: 06 5c        ld   b,$5C
1683: 06 4a        ld   b,$4A
1685: 06 56        ld   b,$56
1687: 02           ld   (bc),a
1688: 06 06        ld   b,$06
168a: 48           ld   c,b
168b: 06 58        ld   b,$58
168d: 06 4e        ld   b,$4E
168f: 06 5e        ld   b,$5E
1691: 06 50        ld   b,$50
1693: 06 5c        ld   b,$5C
1695: 06 4a        ld   b,$4A
1697: 06 56        ld   b,$56
1699: ff           rst  $38
169a: 02           ld   (bc),a
169b: 0f           rrca
169c: 04           inc  b
169d: 01 07 08     ld   bc,$0807
16a0: 18 0e        jr   $16B0
16a2: 14           inc  d
16a3: 56           ld   d,(hl)
16a4: 48           ld   c,b
16a5: 0e ec        ld   c,$EC
16a7: 55           ld   d,l
16a8: 0e 14        ld   c,$14
16aa: 55           ld   d,l
16ab: 30 a5        jr   nc,$1652
16ad: 16 02        ld   d,$02
16af: 0f           rrca
16b0: 04           inc  b
16b1: 00           nop
16b2: f0           ret  p
16b3: 05           dec  b
16b4: 00           nop
16b5: 0e ec        ld   c,$EC
16b7: 56           ld   d,(hl)
16b8: 3e 0e        ld   a,$0E
16ba: 28 56        jr   z,$1712
16bc: 48           ld   c,b
16bd: 0a           ld   a,(bc)
16be: 01 95 ff     ld   bc,$FF95
16c1: b0           or   b
16c2: 14           inc  d
16c3: 02           ld   (bc),a
16c4: 0d           dec  c
16c5: 04           inc  b
16c6: 01 0a 01     ld   bc,$010A
16c9: d0           ret  nc
16ca: 0b           dec  bc
16cb: 96           sub  (hl)
16cc: 30 96        jr   nc,$1664
16ce: 3a 96 48     ld   a,($4896)
16d1: 96           sub  (hl)
16d2: 52           ld   d,d
16d3: 96           sub  (hl)
16d4: 60           ld   h,b
16d5: 96           sub  (hl)
16d6: 6a           ld   l,d
16d7: 96           sub  (hl)
16d8: 78           ld   a,b
16d9: 96           sub  (hl)
16da: 82           add  a,d
16db: 96           sub  (hl)
16dc: 48           ld   c,b
16dd: 96           sub  (hl)
16de: 52           ld   d,d
16df: 96           sub  (hl)
16e0: 60           ld   h,b
16e1: 96           sub  (hl)
16e2: 6a           ld   l,d
16e3: 96           sub  (hl)
16e4: 78           ld   a,b
16e5: 96           sub  (hl)
16e6: 82           add  a,d
16e7: 96           sub  (hl)
16e8: 90           sub  b
16e9: e0           ret  po
16ea: 96           sub  (hl)
16eb: 9e           sbc  a,(hl)
16ec: ff           rst  $38
16ed: 04           inc  b
16ee: 01 02 0f     ld   bc,$0F02
16f1: 0a           ld   a,(bc)
16f2: 01 d0 0d     ld   bc,$0DD0
16f5: 43           ld   b,e
16f6: 96           sub  (hl)
16f7: 34           inc  (hl)
16f8: 96           sub  (hl)
16f9: 3e 96        ld   a,$96
16fb: 50           ld   d,b
16fc: 96           sub  (hl)
16fd: 56           ld   d,(hl)
16fe: 96           sub  (hl)
16ff: 64           ld   h,h
1700: 96           sub  (hl)
1701: 6e           ld   l,(hl)
1702: 96           sub  (hl)
1703: 80           add  a,b
1704: 96           sub  (hl)
1705: 86           add  a,(hl)
1706: 96           sub  (hl)
1707: 50           ld   d,b
1708: 96           sub  (hl)
1709: 56           ld   d,(hl)
170a: 96           sub  (hl)
170b: 64           ld   h,h
170c: 96           sub  (hl)
170d: 6e           ld   l,(hl)
170e: 96           sub  (hl)
170f: 80           add  a,b
1710: 96           sub  (hl)
1711: 86           add  a,(hl)
1712: 96           sub  (hl)
1713: 94           sub  h
1714: e0           ret  po
1715: 46           ld   b,(hl)
1716: 9e           sbc  a,(hl)
1717: ff           rst  $38
1718: b0           or   b
1719: 14           inc  d
171a: 0a           ld   a,(bc)
171b: 02           ld   (bc),a
171c: 02           ld   (bc),a
171d: 0f           rrca
171e: 04           inc  b
171f: 05           dec  b
1720: 56           ld   d,(hl)
1721: 78           ld   a,b
1722: 56           ld   d,(hl)
1723: 72           ld   (hl),d
1724: 36 80        ld   (hl),$80
1726: 36 7c        ld   (hl),$7C
1728: 36 78        ld   (hl),$78
172a: 55           ld   d,l
172b: 53           ld   d,e
172c: 56           ld   d,(hl)
172d: 7e           ld   a,(hl)
172e: 56           ld   d,(hl)
172f: 7c           ld   a,h
1730: 56           ld   d,(hl)
1731: 78           ld   a,b
1732: 56           ld   d,(hl)
1733: 72           ld   (hl),d
1734: ff           rst  $38
1735: 02           ld   (bc),a
1736: 0f           rrca
1737: 04           inc  b
1738: 05           dec  b
1739: 36 2a        ld   (hl),$2A
173b: 36 38        ld   (hl),$38
173d: 36 36        ld   (hl),$36
173f: 56           ld   d,(hl)
1740: 50           ld   d,b
1741: 53           ld   d,e
1742: 36 2e        ld   (hl),$2E
1744: 36 3e        ld   (hl),$3E
1746: 36 36        ld   (hl),$36
1748: 56           ld   d,(hl)
1749: 36 56        ld   (hl),$56
174b: 34           inc  (hl)
174c: 56           ld   d,(hl)
174d: 30 56        jr   nc,$17A5
174f: 2a ff 02     ld   hl,($02FF)
1752: 0f           rrca
1753: 04           inc  b
1754: 05           dec  b
1755: 36 42        ld   (hl),$42
1757: 36 38        ld   (hl),$38
1759: 36 36        ld   (hl),$36
175b: 56           ld   d,(hl)
175c: 38 53        jr   c,$17B1
175e: 36 46        ld   (hl),$46
1760: 36 56        ld   (hl),$56
1762: 36 4e        ld   (hl),$4E
1764: 56           ld   d,(hl)
1765: 4e           ld   c,(hl)
1766: 56           ld   d,(hl)
1767: 4c           ld   c,h
1768: 56           ld   d,(hl)
1769: 48           ld   c,b
176a: 56           ld   d,(hl)
176b: 42           ld   b,d
176c: ff           rst  $38
176d: 0a           ld   a,(bc)
176e: 02           ld   (bc),a
176f: 02           ld   (bc),a
1770: 0f           rrca
1771: 04           inc  b
1772: 05           dec  b
1773: 56           ld   d,(hl)
1774: 8a           adc  a,d
1775: 56           ld   d,(hl)
1776: 8a           adc  a,d
1777: 56           ld   d,(hl)
1778: 8a           adc  a,d
1779: 55           ld   d,l
177a: 56           ld   d,(hl)
177b: 86           add  a,(hl)
177c: 55           ld   d,l
177d: 56           ld   d,(hl)
177e: 84           add  a,h
177f: 55           ld   d,l
1780: 56           ld   d,(hl)
1781: 80           add  a,b
1782: 56           ld   d,(hl)
1783: 72           ld   (hl),d
1784: ff           rst  $38
1785: 0a           ld   a,(bc)
1786: 02           ld   (bc),a
1787: 02           ld   (bc),a
1788: 0d           dec  c
1789: 04           inc  b
178a: 05           dec  b
178b: 26 5a        ld   h,$5A
178d: 25           dec  h
178e: 25           dec  h
178f: 23           inc  hl
1790: 55           ld   d,l
1791: 55           ld   d,l
1792: 25           dec  h
1793: 25           dec  h
1794: 23           inc  hl
1795: 25           dec  h
1796: 23           inc  hl
1797: 25           dec  h
1798: 23           inc  hl
1799: 25           dec  h
179a: 25           dec  h
179b: 25           dec  h
179c: 25           dec  h
179d: 23           inc  hl
179e: ff           rst  $38
179f: 04           inc  b
17a0: 03           inc  bc
17a1: 02           ld   (bc),a
17a2: 0c           inc  c
17a3: 0a           ld   a,(bc)
17a4: 05           dec  b
17a5: d0           ret  nc
17a6: 07           rlca
17a7: 10 02        djnz $17AB
17a9: 76           halt
17aa: 68           ld   l,b
17ab: 75           ld   (hl),l
17ac: 75           ld   (hl),l
17ad: 75           ld   (hl),l
17ae: 75           ld   (hl),l
17af: 76           halt
17b0: 64           ld   h,h
17b1: 75           ld   (hl),l
17b2: 75           ld   (hl),l
17b3: 75           ld   (hl),l
17b4: 76           halt
17b5: 6a           ld   l,d
17b6: 75           ld   (hl),l
17b7: 75           ld   (hl),l
17b8: 75           ld   (hl),l
17b9: 76           halt
17ba: 68           ld   l,b
17bb: 75           ld   (hl),l
17bc: 75           ld   (hl),l
17bd: 20 c3        jr   nz,$1782
17bf: 17           rla
17c0: 30 a9        jr   nc,$176B
17c2: 17           rla
17c3: 76           halt
17c4: 60           ld   h,b
17c5: 75           ld   (hl),l
17c6: 75           ld   (hl),l
17c7: 75           ld   (hl),l
17c8: 75           ld   (hl),l
17c9: 76           halt
17ca: 5e           ld   e,(hl)
17cb: 76           halt
17cc: 60           ld   h,b
17cd: 76           halt
17ce: 64           ld   h,h
17cf: 76           halt
17d0: 60           ld   h,b
17d1: 75           ld   (hl),l
17d2: 75           ld   (hl),l
17d3: 76           halt
17d4: 5e           ld   e,(hl)
17d5: 76           halt
17d6: 60           ld   h,b
17d7: 76           halt
17d8: 5e           ld   e,(hl)
17d9: 76           halt
17da: 60           ld   h,b
17db: 76           halt
17dc: 64           ld   h,h
17dd: 76           halt
17de: 5e           ld   e,(hl)
17df: 75           ld   (hl),l
17e0: 75           ld   (hl),l
17e1: 76           halt
17e2: 60           ld   h,b
17e3: 10 03        djnz $17E8
17e5: 76           halt
17e6: 5e           ld   e,(hl)
17e7: 76           halt
17e8: 5a           ld   e,d
17e9: 76           halt
17ea: 5e           ld   e,(hl)
17eb: 20 f3        jr   nz,$17E0
17ed: 17           rla
17ee: 76           halt
17ef: 60           ld   h,b
17f0: 30 e5        jr   nc,$17D7
17f2: 17           rla
17f3: 76           halt
17f4: 64           ld   h,h
17f5: 30 9f        jr   nc,$1796
17f7: 17           rla
17f8: 04           inc  b
17f9: 03           inc  bc
17fa: 02           ld   (bc),a
17fb: 0c           inc  c
17fc: 0a           ld   a,(bc)
17fd: 05           dec  b
17fe: d0           ret  nc
17ff: 07           rlca
1800: 10 02        djnz $1804
1802: 76           halt
1803: 60           ld   h,b
1804: 75           ld   (hl),l
1805: 75           ld   (hl),l
1806: 75           ld   (hl),l
1807: 75           ld   (hl),l
1808: 76           halt
1809: 5e           ld   e,(hl)
180a: 75           ld   (hl),l
180b: 75           ld   (hl),l
180c: 75           ld   (hl),l
180d: 76           halt
180e: 64           ld   h,h
180f: 75           ld   (hl),l
1810: 75           ld   (hl),l
1811: 75           ld   (hl),l
1812: 76           halt
1813: 60           ld   h,b
1814: 75           ld   (hl),l
1815: 75           ld   (hl),l
1816: 20 1c        jr   nz,$1834
1818: 18 30        jr   $184A
181a: 02           ld   (bc),a
181b: 18 76        jr   $1893
181d: 5a           ld   e,d
181e: 75           ld   (hl),l
181f: 75           ld   (hl),l
1820: 75           ld   (hl),l
1821: 75           ld   (hl),l
1822: 76           halt
1823: 56           ld   d,(hl)
1824: 76           halt
1825: 5a           ld   e,d
1826: 76           halt
1827: 5e           ld   e,(hl)
1828: 76           halt
1829: 5a           ld   e,d
182a: 75           ld   (hl),l
182b: 75           ld   (hl),l
182c: 76           halt
182d: 56           ld   d,(hl)
182e: 76           halt
182f: 5a           ld   e,d
1830: 76           halt
1831: 56           ld   d,(hl)
1832: 76           halt
1833: 5a           ld   e,d
1834: 76           halt
1835: 5e           ld   e,(hl)
1836: 76           halt
1837: 56           ld   d,(hl)
1838: 75           ld   (hl),l
1839: 75           ld   (hl),l
183a: 76           halt
183b: 5a           ld   e,d
183c: 10 03        djnz $1841
183e: 76           halt
183f: 56           ld   d,(hl)
1840: 75           ld   (hl),l
1841: 75           ld   (hl),l
1842: 20 4a        jr   nz,$188E
1844: 18 76        jr   $18BC
1846: 5a           ld   e,d
1847: 30 3e        jr   nc,$1887
1849: 18 76        jr   $18C1
184b: 5e           ld   e,(hl)
184c: 30 f8        jr   nc,$1846
184e: 17           rla
184f: 04           inc  b
1850: 03           inc  bc
1851: 02           ld   (bc),a
1852: 0c           inc  c
1853: 0a           ld   a,(bc)
1854: 05           dec  b
1855: d0           ret  nc
1856: 07           rlca
1857: 10 20        djnz $1879
1859: 76           halt
185a: 56           ld   d,(hl)
185b: 20 61        jr   nz,$18BE
185d: 18 30        jr   $188F
185f: 59           ld   e,c
1860: 18 10        jr   $1872
1862: 10 76        djnz $18DA
1864: 52           ld   d,d
1865: 20 6b        jr   nz,$18D2
1867: 18 30        jr   $1899
1869: 63           ld   h,e
186a: 18 10        jr   $187C
186c: 10 76        djnz $18E4
186e: 4c           ld   c,h
186f: 20 4f        jr   nz,$18C0
1871: 18 30        jr   $18A3
1873: 6d           ld   l,l
1874: 18 04        jr   $187A
1876: 07           rlca
1877: 02           ld   (bc),a
1878: 0d           dec  c
1879: 0a           ld   a,(bc)
187a: 02           ld   (bc),a
187b: 10 20        djnz $189D
187d: 36 30        ld   (hl),$30
187f: 20 85        jr   nz,$1806
1881: 18 30        jr   $18B3
1883: 7d           ld   a,l
1884: 18 10        jr   $1896
1886: 10 36        djnz $18BE
1888: 22 20 8f     ld   ($8F20),hl
188b: 18 30        jr   $18BD
188d: 87           add  a,a
188e: 18 10        jr   $18A0
1890: 10 36        djnz $18C8
1892: 26 20        ld   h,$20
1894: 75           ld   (hl),l
1895: 18 30        jr   $18C7
1897: 91           sub  c
1898: 18 04        jr   $189E
189a: 03           inc  bc
189b: 02           ld   (bc),a
189c: 0f           rrca
189d: 0a           ld   a,(bc)
189e: 02           ld   (bc),a
189f: 40           ld   b,b
18a0: 07           rlca
18a1: 08           ex   af,af'
18a2: 00           nop
18a3: 75           ld   (hl),l
18a4: 75           ld   (hl),l
18a5: 08           ex   af,af'
18a6: 05           dec  b
18a7: 75           ld   (hl),l
18a8: 08           ex   af,af'
18a9: 00           nop
18aa: 75           ld   (hl),l
18ab: 30 a3        jr   nc,$1850
18ad: 18 04        jr   $18B3
18af: 00           nop
18b0: 02           ld   (bc),a
18b1: 0f           rrca
18b2: f0           ret  p
18b3: 01 00 10     ld   bc,$1000
18b6: 03           inc  bc
18b7: 06 82        ld   b,$82
18b9: 06 86        ld   b,$86
18bb: 06 8a        ld   b,$8A
18bd: 06 8e        ld   b,$8E
18bf: 06 90        ld   b,$90
18c1: 06 94        ld   b,$94
18c3: 06 98        ld   b,$98
18c5: 20 cb        jr   nz,$1892
18c7: 18 30        jr   $18F9
18c9: b7           or   a
18ca: 18 60        jr   $192C
18cc: 0a           ld   a,(bc)
18cd: 01 04 07     ld   bc,$0704
18d0: f6 98        or   $98
18d2: ff           rst  $38
18d3: 04           inc  b
18d4: 04           inc  b
18d5: 02           ld   (bc),a
18d6: 0f           rrca
18d7: 0a           ld   a,(bc)
18d8: 01 10 07     ld   bc,$0710
18db: 56           ld   d,(hl)
18dc: 38 55        jr   c,$1933
18de: 56           ld   d,(hl)
18df: 3e 56        ld   a,$56
18e1: 38 56        jr   c,$1939
18e3: 42           ld   b,d
18e4: 56           ld   d,(hl)
18e5: 38 56        jr   c,$193D
18e7: 46           ld   b,(hl)
18e8: 56           ld   d,(hl)
18e9: 42           ld   b,d
18ea: 20 f0        jr   nz,$18DC
18ec: 18 30        jr   $191E
18ee: db 18        in   a,($18)
18f0: 56           ld   d,(hl)
18f1: 50           ld   d,b
18f2: 55           ld   d,l
18f3: 56           ld   d,(hl)
18f4: 46           ld   b,(hl)
18f5: 55           ld   d,l
18f6: 56           ld   d,(hl)
18f7: 42           ld   b,d
18f8: 55           ld   d,l
18f9: 56           ld   d,(hl)
18fa: 3e 56        ld   a,$56
18fc: 4c           ld   c,h
18fd: 30 d3        jr   nc,$18D2
18ff: 18 04        jr   $1905
1901: 04           inc  b
1902: 02           ld   (bc),a
1903: 0f           rrca
1904: 0a           ld   a,(bc)
1905: 01 10 07     ld   bc,$0710
1908: 56           ld   d,(hl)
1909: 20 55        jr   nz,$1960
190b: 56           ld   d,(hl)
190c: 26 56        ld   h,$56
190e: 20 56        jr   nz,$1966
1910: 2a 56 20     ld   hl,($2056)
1913: 56           ld   d,(hl)
1914: 2e 56        ld   l,$56
1916: 2a 20 1d     ld   hl,($1D20)
1919: 19           add  hl,de
191a: 30 08        jr   nc,$1924
191c: 19           add  hl,de
191d: 56           ld   d,(hl)
191e: 38 55        jr   c,$1975
1920: 56           ld   d,(hl)
1921: 2e 55        ld   l,$55
1923: 56           ld   d,(hl)
1924: 2a 55 56     ld   hl,($5655)
1927: 26 56        ld   h,$56
1929: 34           inc  (hl)
192a: 30 00        jr   nc,$192C
192c: 19           add  hl,de
192d: 04           inc  b
192e: 4f           ld   c,a
192f: 02           ld   (bc),a
1930: 0e 0a        ld   c,$0A
1932: 01 b3 04     ld   bc,$04B3
1935: 04           inc  b
1936: 36 9e        ld   (hl),$9E
1938: 36 9c        ld   (hl),$9C
193a: 36 98        ld   (hl),$98
193c: 36 94        ld   (hl),$94
193e: 36 92        ld   (hl),$92
1940: 36 8e        ld   (hl),$8E
1942: 36 8a        ld   (hl),$8A
1944: 36 86        ld   (hl),$86
1946: 36 80        ld   (hl),$80
1948: b6           or   (hl)
1949: 86           add  a,(hl)
194a: b6           or   (hl)
194b: 80           add  a,b
194c: b5           or   l
194d: b5           or   l
194e: 35           dec  (hl)
194f: 36 86        ld   (hl),$86
1951: 36 8a        ld   (hl),$8A
1953: b6           or   (hl)
1954: 8e           adc  a,(hl)
1955: 26 8a        ld   h,$8A
1957: 23           inc  hl
1958: b6           or   (hl)
1959: 92           sub  d
195a: 26 8e        ld   h,$8E
195c: 23           inc  hl
195d: 26 98        ld   h,$98
195f: 25           dec  h
1960: 53           ld   d,e
1961: 56           ld   d,(hl)
1962: 80           add  a,b
1963: 55           ld   d,l
1964: 56           ld   d,(hl)
1965: 76           halt
1966: 55           ld   d,l
1967: 56           ld   d,(hl)
1968: 72           ld   (hl),d
1969: 55           ld   d,l
196a: 56           ld   d,(hl)
196b: 6e           ld   l,(hl)
196c: 56           ld   d,(hl)
196d: 7c           ld   a,h
196e: 30 2d        jr   nc,$199D
1970: 19           add  hl,de
1971: 04           inc  b
1972: 27           daa
1973: 02           ld   (bc),a
1974: 0d           dec  c
1975: 0a           ld   a,(bc)
1976: 01 53 04     ld   bc,$0453
1979: 04           inc  b
197a: 10 06        djnz $1982
197c: 26 3c        ld   h,$3C
197e: 23           inc  hl
197f: 26 54        ld   h,$54
1981: 26 54        ld   h,$54
1983: 26 46        ld   h,$46
1985: 23           inc  hl
1986: 26 54        ld   h,$54
1988: 26 54        ld   h,$54
198a: 26 4a        ld   h,$4A
198c: 23           inc  hl
198d: 26 54        ld   h,$54
198f: 26 54        ld   h,$54
1991: 26 4c        ld   h,$4C
1993: 23           inc  hl
1994: 26 4a        ld   h,$4A
1996: 26 4a        ld   h,$4A
1998: 20 9e        jr   nz,$1938
199a: 19           add  hl,de
199b: 30 7c        jr   nc,$1A19
199d: 19           add  hl,de
199e: 26 54        ld   h,$54
19a0: 23           inc  hl
19a1: 26 6c        ld   h,$6C
19a3: 26 6c        ld   h,$6C
19a5: 26 4e        ld   h,$4E
19a7: 23           inc  hl
19a8: 26 66        ld   h,$66
19aa: 26 66        ld   h,$66
19ac: 26 4a        ld   h,$4A
19ae: 23           inc  hl
19af: 26 62        ld   h,$62
19b1: 26 62        ld   h,$62
19b3: 26 46        ld   h,$46
19b5: 23           inc  hl
19b6: 26 54        ld   h,$54
19b8: 26 54        ld   h,$54
19ba: 30 71        jr   nc,$1A2D
19bc: 19           add  hl,de
19bd: 04           inc  b
19be: 27           daa
19bf: 02           ld   (bc),a
19c0: 0d           dec  c
19c1: 0a           ld   a,(bc)
19c2: 01 b3 04     ld   bc,$04B3
19c5: 04           inc  b
19c6: 10 06        djnz $19CE
19c8: 26 8e        ld   h,$8E
19ca: 26 80        ld   h,$80
19cc: 23           inc  hl
19cd: 26 7c        ld   h,$7C
19cf: 26 8e        ld   h,$8E
19d1: 26 80        ld   h,$80
19d3: 23           inc  hl
19d4: 26 7c        ld   h,$7C
19d6: 26 8e        ld   h,$8E
19d8: 26 80        ld   h,$80
19da: 23           inc  hl
19db: 26 7c        ld   h,$7C
19dd: 26 8e        ld   h,$8E
19df: 26 80        ld   h,$80
19e1: 23           inc  hl
19e2: 26 7c        ld   h,$7C
19e4: 20 bd        jr   nz,$19A3
19e6: 19           add  hl,de
19e7: 30 c8        jr   nc,$19B1
19e9: 19           add  hl,de
19ea: 3a 01 c8     ld   a,($C801)
19ed: d6 aa        sub  $AA
19ef: 20 f9        jr   nz,$19EA
19f1: 21 00 20     ld   hl,$2000
19f4: 2b           dec  hl
19f5: 86           add  a,(hl)
19f6: 4f           ld   c,a
19f7: 7c           ld   a,h
19f8: b5           or   l
19f9: 79           ld   a,c
19fa: 20 f8        jr   nz,$19F4
19fc: b7           or   a
19fd: ca 46 02     jp   z,$0246
1a00: 3e 03        ld   a,$03
1a02: 32 00 c8     ld   ($C800),a
1a05: 18 fe        jr   $1A05
1a07: ff           rst  $38
1a08: ff           rst  $38
1a09: ff           rst  $38
1a0a: ff           rst  $38
1a0b: ff           rst  $38
1a0c: ff           rst  $38
1a0d: ff           rst  $38
1a0e: ff           rst  $38
1a0f: ff           rst  $38
1a10: ff           rst  $38
1a11: ff           rst  $38
1a12: ff           rst  $38
1a13: ff           rst  $38
1a14: ff           rst  $38
1a15: ff           rst  $38
1a16: ff           rst  $38
1a17: ff           rst  $38
1a18: ff           rst  $38
1a19: ff           rst  $38
1a1a: ff           rst  $38
1a1b: ff           rst  $38
1a1c: ff           rst  $38
1a1d: ff           rst  $38
1a1e: ff           rst  $38
1a1f: ff           rst  $38
1a20: ff           rst  $38
1a21: ff           rst  $38
1a22: ff           rst  $38
1a23: ff           rst  $38
1a24: ff           rst  $38
1a25: ff           rst  $38
1a26: ff           rst  $38
1a27: ff           rst  $38
1a28: ff           rst  $38
1a29: ff           rst  $38
1a2a: ff           rst  $38
1a2b: ff           rst  $38
1a2c: ff           rst  $38
1a2d: ff           rst  $38
1a2e: ff           rst  $38
1a2f: ff           rst  $38
1a30: ff           rst  $38
1a31: ff           rst  $38
1a32: ff           rst  $38
1a33: ff           rst  $38
1a34: ff           rst  $38
1a35: ff           rst  $38
1a36: ff           rst  $38
1a37: ff           rst  $38
1a38: ff           rst  $38
1a39: ff           rst  $38
1a3a: ff           rst  $38
1a3b: ff           rst  $38
1a3c: ff           rst  $38
1a3d: ff           rst  $38
1a3e: ff           rst  $38
1a3f: ff           rst  $38
1a40: ff           rst  $38
1a41: ff           rst  $38
1a42: ff           rst  $38
1a43: ff           rst  $38
1a44: ff           rst  $38
1a45: ff           rst  $38
1a46: ff           rst  $38
1a47: ff           rst  $38
1a48: ff           rst  $38
1a49: ff           rst  $38
1a4a: ff           rst  $38
1a4b: ff           rst  $38
1a4c: ff           rst  $38
1a4d: ff           rst  $38
1a4e: ff           rst  $38
1a4f: ff           rst  $38
1a50: ff           rst  $38
1a51: ff           rst  $38
1a52: ff           rst  $38
1a53: ff           rst  $38
1a54: ff           rst  $38
1a55: ff           rst  $38
1a56: ff           rst  $38
1a57: ff           rst  $38
1a58: ff           rst  $38
1a59: ff           rst  $38
1a5a: ff           rst  $38
1a5b: ff           rst  $38
1a5c: ff           rst  $38
1a5d: ff           rst  $38
1a5e: ff           rst  $38
1a5f: ff           rst  $38
1a60: ff           rst  $38
1a61: ff           rst  $38
1a62: ff           rst  $38
1a63: ff           rst  $38
1a64: ff           rst  $38
1a65: ff           rst  $38
1a66: ff           rst  $38
1a67: ff           rst  $38
1a68: ff           rst  $38
1a69: ff           rst  $38
1a6a: ff           rst  $38
1a6b: ff           rst  $38
1a6c: ff           rst  $38
1a6d: ff           rst  $38
1a6e: ff           rst  $38
1a6f: ff           rst  $38
1a70: ff           rst  $38
1a71: ff           rst  $38
1a72: ff           rst  $38
1a73: ff           rst  $38
1a74: ff           rst  $38
1a75: ff           rst  $38
1a76: ff           rst  $38
1a77: ff           rst  $38
1a78: ff           rst  $38
1a79: ff           rst  $38
1a7a: ff           rst  $38
1a7b: ff           rst  $38
1a7c: ff           rst  $38
1a7d: ff           rst  $38
1a7e: ff           rst  $38
1a7f: ff           rst  $38
1a80: ff           rst  $38
1a81: ff           rst  $38
1a82: ff           rst  $38
1a83: ff           rst  $38
1a84: ff           rst  $38
1a85: ff           rst  $38
1a86: ff           rst  $38
1a87: ff           rst  $38
1a88: ff           rst  $38
1a89: ff           rst  $38
1a8a: ff           rst  $38
1a8b: ff           rst  $38
1a8c: ff           rst  $38
1a8d: ff           rst  $38
1a8e: ff           rst  $38
1a8f: ff           rst  $38
1a90: ff           rst  $38
1a91: ff           rst  $38
1a92: ff           rst  $38
1a93: ff           rst  $38
1a94: ff           rst  $38
1a95: ff           rst  $38
1a96: ff           rst  $38
1a97: ff           rst  $38
1a98: ff           rst  $38
1a99: ff           rst  $38
1a9a: ff           rst  $38
1a9b: ff           rst  $38
1a9c: ff           rst  $38
1a9d: ff           rst  $38
1a9e: ff           rst  $38
1a9f: ff           rst  $38
1aa0: ff           rst  $38
1aa1: ff           rst  $38
1aa2: ff           rst  $38
1aa3: ff           rst  $38
1aa4: ff           rst  $38
1aa5: ff           rst  $38
1aa6: ff           rst  $38
1aa7: ff           rst  $38
1aa8: ff           rst  $38
1aa9: ff           rst  $38
1aaa: ff           rst  $38
1aab: ff           rst  $38
1aac: ff           rst  $38
1aad: ff           rst  $38
1aae: ff           rst  $38
1aaf: ff           rst  $38
1ab0: ff           rst  $38
1ab1: ff           rst  $38
1ab2: ff           rst  $38
1ab3: ff           rst  $38
1ab4: ff           rst  $38
1ab5: ff           rst  $38
1ab6: ff           rst  $38
1ab7: ff           rst  $38
1ab8: ff           rst  $38
1ab9: ff           rst  $38
1aba: ff           rst  $38
1abb: ff           rst  $38
1abc: ff           rst  $38
1abd: ff           rst  $38
1abe: ff           rst  $38
1abf: ff           rst  $38
1ac0: ff           rst  $38
1ac1: ff           rst  $38
1ac2: ff           rst  $38
1ac3: ff           rst  $38
1ac4: ff           rst  $38
1ac5: ff           rst  $38
1ac6: ff           rst  $38
1ac7: ff           rst  $38
1ac8: ff           rst  $38
1ac9: ff           rst  $38
1aca: ff           rst  $38
1acb: ff           rst  $38
1acc: ff           rst  $38
1acd: ff           rst  $38
1ace: ff           rst  $38
1acf: ff           rst  $38
1ad0: ff           rst  $38
1ad1: ff           rst  $38
1ad2: ff           rst  $38
1ad3: ff           rst  $38
1ad4: ff           rst  $38
1ad5: ff           rst  $38
1ad6: ff           rst  $38
1ad7: ff           rst  $38
1ad8: ff           rst  $38
1ad9: ff           rst  $38
1ada: ff           rst  $38
1adb: ff           rst  $38
1adc: ff           rst  $38
1add: ff           rst  $38
1ade: ff           rst  $38
1adf: ff           rst  $38
1ae0: ff           rst  $38
1ae1: ff           rst  $38
1ae2: ff           rst  $38
1ae3: ff           rst  $38
1ae4: ff           rst  $38
1ae5: ff           rst  $38
1ae6: ff           rst  $38
1ae7: ff           rst  $38
1ae8: ff           rst  $38
1ae9: ff           rst  $38
1aea: ff           rst  $38
1aeb: ff           rst  $38
1aec: ff           rst  $38
1aed: ff           rst  $38
1aee: ff           rst  $38
1aef: ff           rst  $38
1af0: ff           rst  $38
1af1: ff           rst  $38
1af2: ff           rst  $38
1af3: ff           rst  $38
1af4: ff           rst  $38
1af5: ff           rst  $38
1af6: ff           rst  $38
1af7: ff           rst  $38
1af8: ff           rst  $38
1af9: ff           rst  $38
1afa: ff           rst  $38
1afb: ff           rst  $38
1afc: ff           rst  $38
1afd: ff           rst  $38
1afe: ff           rst  $38
1aff: ff           rst  $38
1b00: ff           rst  $38
1b01: ff           rst  $38
1b02: ff           rst  $38
1b03: ff           rst  $38
1b04: ff           rst  $38
1b05: ff           rst  $38
1b06: ff           rst  $38
1b07: ff           rst  $38
1b08: ff           rst  $38
1b09: ff           rst  $38
1b0a: ff           rst  $38
1b0b: ff           rst  $38
1b0c: ff           rst  $38
1b0d: ff           rst  $38
1b0e: ff           rst  $38
1b0f: ff           rst  $38
1b10: ff           rst  $38
1b11: ff           rst  $38
1b12: ff           rst  $38
1b13: ff           rst  $38
1b14: ff           rst  $38
1b15: ff           rst  $38
1b16: ff           rst  $38
1b17: ff           rst  $38
1b18: ff           rst  $38
1b19: ff           rst  $38
1b1a: ff           rst  $38
1b1b: ff           rst  $38
1b1c: ff           rst  $38
1b1d: ff           rst  $38
1b1e: ff           rst  $38
1b1f: ff           rst  $38
1b20: ff           rst  $38
1b21: ff           rst  $38
1b22: ff           rst  $38
1b23: ff           rst  $38
1b24: ff           rst  $38
1b25: ff           rst  $38
1b26: ff           rst  $38
1b27: ff           rst  $38
1b28: ff           rst  $38
1b29: ff           rst  $38
1b2a: ff           rst  $38
1b2b: ff           rst  $38
1b2c: ff           rst  $38
1b2d: ff           rst  $38
1b2e: ff           rst  $38
1b2f: ff           rst  $38
1b30: ff           rst  $38
1b31: ff           rst  $38
1b32: ff           rst  $38
1b33: ff           rst  $38
1b34: ff           rst  $38
1b35: ff           rst  $38
1b36: ff           rst  $38
1b37: ff           rst  $38
1b38: ff           rst  $38
1b39: ff           rst  $38
1b3a: ff           rst  $38
1b3b: ff           rst  $38
1b3c: ff           rst  $38
1b3d: ff           rst  $38
1b3e: ff           rst  $38
1b3f: ff           rst  $38
1b40: ff           rst  $38
1b41: ff           rst  $38
1b42: ff           rst  $38
1b43: ff           rst  $38
1b44: ff           rst  $38
1b45: ff           rst  $38
1b46: ff           rst  $38
1b47: ff           rst  $38
1b48: ff           rst  $38
1b49: ff           rst  $38
1b4a: ff           rst  $38
1b4b: ff           rst  $38
1b4c: ff           rst  $38
1b4d: ff           rst  $38
1b4e: ff           rst  $38
1b4f: ff           rst  $38
1b50: ff           rst  $38
1b51: ff           rst  $38
1b52: ff           rst  $38
1b53: ff           rst  $38
1b54: ff           rst  $38
1b55: ff           rst  $38
1b56: ff           rst  $38
1b57: ff           rst  $38
1b58: ff           rst  $38
1b59: ff           rst  $38
1b5a: ff           rst  $38
1b5b: ff           rst  $38
1b5c: ff           rst  $38
1b5d: ff           rst  $38
1b5e: ff           rst  $38
1b5f: ff           rst  $38
1b60: ff           rst  $38
1b61: ff           rst  $38
1b62: ff           rst  $38
1b63: ff           rst  $38
1b64: ff           rst  $38
1b65: ff           rst  $38
1b66: ff           rst  $38
1b67: ff           rst  $38
1b68: ff           rst  $38
1b69: ff           rst  $38
1b6a: ff           rst  $38
1b6b: ff           rst  $38
1b6c: ff           rst  $38
1b6d: ff           rst  $38
1b6e: ff           rst  $38
1b6f: ff           rst  $38
1b70: ff           rst  $38
1b71: ff           rst  $38
1b72: ff           rst  $38
1b73: ff           rst  $38
1b74: ff           rst  $38
1b75: ff           rst  $38
1b76: ff           rst  $38
1b77: ff           rst  $38
1b78: ff           rst  $38
1b79: ff           rst  $38
1b7a: ff           rst  $38
1b7b: ff           rst  $38
1b7c: ff           rst  $38
1b7d: ff           rst  $38
1b7e: ff           rst  $38
1b7f: ff           rst  $38
1b80: ff           rst  $38
1b81: ff           rst  $38
1b82: ff           rst  $38
1b83: ff           rst  $38
1b84: ff           rst  $38
1b85: ff           rst  $38
1b86: ff           rst  $38
1b87: ff           rst  $38
1b88: ff           rst  $38
1b89: ff           rst  $38
1b8a: ff           rst  $38
1b8b: ff           rst  $38
1b8c: ff           rst  $38
1b8d: ff           rst  $38
1b8e: ff           rst  $38
1b8f: ff           rst  $38
1b90: ff           rst  $38
1b91: ff           rst  $38
1b92: ff           rst  $38
1b93: ff           rst  $38
1b94: ff           rst  $38
1b95: ff           rst  $38
1b96: ff           rst  $38
1b97: ff           rst  $38
1b98: ff           rst  $38
1b99: ff           rst  $38
1b9a: ff           rst  $38
1b9b: ff           rst  $38
1b9c: ff           rst  $38
1b9d: ff           rst  $38
1b9e: ff           rst  $38
1b9f: ff           rst  $38
1ba0: ff           rst  $38
1ba1: ff           rst  $38
1ba2: ff           rst  $38
1ba3: ff           rst  $38
1ba4: ff           rst  $38
1ba5: ff           rst  $38
1ba6: ff           rst  $38
1ba7: ff           rst  $38
1ba8: ff           rst  $38
1ba9: ff           rst  $38
1baa: ff           rst  $38
1bab: ff           rst  $38
1bac: ff           rst  $38
1bad: ff           rst  $38
1bae: ff           rst  $38
1baf: ff           rst  $38
1bb0: ff           rst  $38
1bb1: ff           rst  $38
1bb2: ff           rst  $38
1bb3: ff           rst  $38
1bb4: ff           rst  $38
1bb5: ff           rst  $38
1bb6: ff           rst  $38
1bb7: ff           rst  $38
1bb8: ff           rst  $38
1bb9: ff           rst  $38
1bba: ff           rst  $38
1bbb: ff           rst  $38
1bbc: ff           rst  $38
1bbd: ff           rst  $38
1bbe: ff           rst  $38
1bbf: ff           rst  $38
1bc0: ff           rst  $38
1bc1: ff           rst  $38
1bc2: ff           rst  $38
1bc3: ff           rst  $38
1bc4: ff           rst  $38
1bc5: ff           rst  $38
1bc6: ff           rst  $38
1bc7: ff           rst  $38
1bc8: ff           rst  $38
1bc9: ff           rst  $38
1bca: ff           rst  $38
1bcb: ff           rst  $38
1bcc: ff           rst  $38
1bcd: ff           rst  $38
1bce: ff           rst  $38
1bcf: ff           rst  $38
1bd0: ff           rst  $38
1bd1: ff           rst  $38
1bd2: ff           rst  $38
1bd3: ff           rst  $38
1bd4: ff           rst  $38
1bd5: ff           rst  $38
1bd6: ff           rst  $38
1bd7: ff           rst  $38
1bd8: ff           rst  $38
1bd9: ff           rst  $38
1bda: ff           rst  $38
1bdb: ff           rst  $38
1bdc: ff           rst  $38
1bdd: ff           rst  $38
1bde: ff           rst  $38
1bdf: ff           rst  $38
1be0: ff           rst  $38
1be1: ff           rst  $38
1be2: ff           rst  $38
1be3: ff           rst  $38
1be4: ff           rst  $38
1be5: ff           rst  $38
1be6: ff           rst  $38
1be7: ff           rst  $38
1be8: ff           rst  $38
1be9: ff           rst  $38
1bea: ff           rst  $38
1beb: ff           rst  $38
1bec: ff           rst  $38
1bed: ff           rst  $38
1bee: ff           rst  $38
1bef: ff           rst  $38
1bf0: ff           rst  $38
1bf1: ff           rst  $38
1bf2: ff           rst  $38
1bf3: ff           rst  $38
1bf4: ff           rst  $38
1bf5: ff           rst  $38
1bf6: ff           rst  $38
1bf7: ff           rst  $38
1bf8: ff           rst  $38
1bf9: ff           rst  $38
1bfa: ff           rst  $38
1bfb: ff           rst  $38
1bfc: ff           rst  $38
1bfd: ff           rst  $38
1bfe: ff           rst  $38
1bff: ff           rst  $38
1c00: ff           rst  $38
1c01: ff           rst  $38
1c02: ff           rst  $38
1c03: ff           rst  $38
1c04: ff           rst  $38
1c05: ff           rst  $38
1c06: ff           rst  $38
1c07: ff           rst  $38
1c08: ff           rst  $38
1c09: ff           rst  $38
1c0a: ff           rst  $38
1c0b: ff           rst  $38
1c0c: ff           rst  $38
1c0d: ff           rst  $38
1c0e: ff           rst  $38
1c0f: ff           rst  $38
1c10: ff           rst  $38
1c11: ff           rst  $38
1c12: ff           rst  $38
1c13: ff           rst  $38
1c14: ff           rst  $38
1c15: ff           rst  $38
1c16: ff           rst  $38
1c17: ff           rst  $38
1c18: ff           rst  $38
1c19: ff           rst  $38
1c1a: ff           rst  $38
1c1b: ff           rst  $38
1c1c: ff           rst  $38
1c1d: ff           rst  $38
1c1e: ff           rst  $38
1c1f: ff           rst  $38
1c20: ff           rst  $38
1c21: ff           rst  $38
1c22: ff           rst  $38
1c23: ff           rst  $38
1c24: ff           rst  $38
1c25: ff           rst  $38
1c26: ff           rst  $38
1c27: ff           rst  $38
1c28: ff           rst  $38
1c29: ff           rst  $38
1c2a: ff           rst  $38
1c2b: ff           rst  $38
1c2c: ff           rst  $38
1c2d: ff           rst  $38
1c2e: ff           rst  $38
1c2f: ff           rst  $38
1c30: ff           rst  $38
1c31: ff           rst  $38
1c32: ff           rst  $38
1c33: ff           rst  $38
1c34: ff           rst  $38
1c35: ff           rst  $38
1c36: ff           rst  $38
1c37: ff           rst  $38
1c38: ff           rst  $38
1c39: ff           rst  $38
1c3a: ff           rst  $38
1c3b: ff           rst  $38
1c3c: ff           rst  $38
1c3d: ff           rst  $38
1c3e: ff           rst  $38
1c3f: ff           rst  $38
1c40: ff           rst  $38
1c41: ff           rst  $38
1c42: ff           rst  $38
1c43: ff           rst  $38
1c44: ff           rst  $38
1c45: ff           rst  $38
1c46: ff           rst  $38
1c47: ff           rst  $38
1c48: ff           rst  $38
1c49: ff           rst  $38
1c4a: ff           rst  $38
1c4b: ff           rst  $38
1c4c: ff           rst  $38
1c4d: ff           rst  $38
1c4e: ff           rst  $38
1c4f: ff           rst  $38
1c50: ff           rst  $38
1c51: ff           rst  $38
1c52: ff           rst  $38
1c53: ff           rst  $38
1c54: ff           rst  $38
1c55: ff           rst  $38
1c56: ff           rst  $38
1c57: ff           rst  $38
1c58: ff           rst  $38
1c59: ff           rst  $38
1c5a: ff           rst  $38
1c5b: ff           rst  $38
1c5c: ff           rst  $38
1c5d: ff           rst  $38
1c5e: ff           rst  $38
1c5f: ff           rst  $38
1c60: ff           rst  $38
1c61: ff           rst  $38
1c62: ff           rst  $38
1c63: ff           rst  $38
1c64: ff           rst  $38
1c65: ff           rst  $38
1c66: ff           rst  $38
1c67: ff           rst  $38
1c68: ff           rst  $38
1c69: ff           rst  $38
1c6a: ff           rst  $38
1c6b: ff           rst  $38
1c6c: ff           rst  $38
1c6d: ff           rst  $38
1c6e: ff           rst  $38
1c6f: ff           rst  $38
1c70: ff           rst  $38
1c71: ff           rst  $38
1c72: ff           rst  $38
1c73: ff           rst  $38
1c74: ff           rst  $38
1c75: ff           rst  $38
1c76: ff           rst  $38
1c77: ff           rst  $38
1c78: ff           rst  $38
1c79: ff           rst  $38
1c7a: ff           rst  $38
1c7b: ff           rst  $38
1c7c: ff           rst  $38
1c7d: ff           rst  $38
1c7e: ff           rst  $38
1c7f: ff           rst  $38
1c80: ff           rst  $38
1c81: ff           rst  $38
1c82: ff           rst  $38
1c83: ff           rst  $38
1c84: ff           rst  $38
1c85: ff           rst  $38
1c86: ff           rst  $38
1c87: ff           rst  $38
1c88: ff           rst  $38
1c89: ff           rst  $38
1c8a: ff           rst  $38
1c8b: ff           rst  $38
1c8c: ff           rst  $38
1c8d: ff           rst  $38
1c8e: ff           rst  $38
1c8f: ff           rst  $38
1c90: ff           rst  $38
1c91: ff           rst  $38
1c92: ff           rst  $38
1c93: ff           rst  $38
1c94: ff           rst  $38
1c95: ff           rst  $38
1c96: ff           rst  $38
1c97: ff           rst  $38
1c98: ff           rst  $38
1c99: ff           rst  $38
1c9a: ff           rst  $38
1c9b: ff           rst  $38
1c9c: ff           rst  $38
1c9d: ff           rst  $38
1c9e: ff           rst  $38
1c9f: ff           rst  $38
1ca0: ff           rst  $38
1ca1: ff           rst  $38
1ca2: ff           rst  $38
1ca3: ff           rst  $38
1ca4: ff           rst  $38
1ca5: ff           rst  $38
1ca6: ff           rst  $38
1ca7: ff           rst  $38
1ca8: ff           rst  $38
1ca9: ff           rst  $38
1caa: ff           rst  $38
1cab: ff           rst  $38
1cac: ff           rst  $38
1cad: ff           rst  $38
1cae: ff           rst  $38
1caf: ff           rst  $38
1cb0: ff           rst  $38
1cb1: ff           rst  $38
1cb2: ff           rst  $38
1cb3: ff           rst  $38
1cb4: ff           rst  $38
1cb5: ff           rst  $38
1cb6: ff           rst  $38
1cb7: ff           rst  $38
1cb8: ff           rst  $38
1cb9: ff           rst  $38
1cba: ff           rst  $38
1cbb: ff           rst  $38
1cbc: ff           rst  $38
1cbd: ff           rst  $38
1cbe: ff           rst  $38
1cbf: ff           rst  $38
1cc0: ff           rst  $38
1cc1: ff           rst  $38
1cc2: ff           rst  $38
1cc3: ff           rst  $38
1cc4: ff           rst  $38
1cc5: ff           rst  $38
1cc6: ff           rst  $38
1cc7: ff           rst  $38
1cc8: ff           rst  $38
1cc9: ff           rst  $38
1cca: ff           rst  $38
1ccb: ff           rst  $38
1ccc: ff           rst  $38
1ccd: ff           rst  $38
1cce: ff           rst  $38
1ccf: ff           rst  $38
1cd0: ff           rst  $38
1cd1: ff           rst  $38
1cd2: ff           rst  $38
1cd3: ff           rst  $38
1cd4: ff           rst  $38
1cd5: ff           rst  $38
1cd6: ff           rst  $38
1cd7: ff           rst  $38
1cd8: ff           rst  $38
1cd9: ff           rst  $38
1cda: ff           rst  $38
1cdb: ff           rst  $38
1cdc: ff           rst  $38
1cdd: ff           rst  $38
1cde: ff           rst  $38
1cdf: ff           rst  $38
1ce0: ff           rst  $38
1ce1: ff           rst  $38
1ce2: ff           rst  $38
1ce3: ff           rst  $38
1ce4: ff           rst  $38
1ce5: ff           rst  $38
1ce6: ff           rst  $38
1ce7: ff           rst  $38
1ce8: ff           rst  $38
1ce9: ff           rst  $38
1cea: ff           rst  $38
1ceb: ff           rst  $38
1cec: ff           rst  $38
1ced: ff           rst  $38
1cee: ff           rst  $38
1cef: ff           rst  $38
1cf0: ff           rst  $38
1cf1: ff           rst  $38
1cf2: ff           rst  $38
1cf3: ff           rst  $38
1cf4: ff           rst  $38
1cf5: ff           rst  $38
1cf6: ff           rst  $38
1cf7: ff           rst  $38
1cf8: ff           rst  $38
1cf9: ff           rst  $38
1cfa: ff           rst  $38
1cfb: ff           rst  $38
1cfc: ff           rst  $38
1cfd: ff           rst  $38
1cfe: ff           rst  $38
1cff: ff           rst  $38
1d00: ff           rst  $38
1d01: ff           rst  $38
1d02: ff           rst  $38
1d03: ff           rst  $38
1d04: ff           rst  $38
1d05: ff           rst  $38
1d06: ff           rst  $38
1d07: ff           rst  $38
1d08: ff           rst  $38
1d09: ff           rst  $38
1d0a: ff           rst  $38
1d0b: ff           rst  $38
1d0c: ff           rst  $38
1d0d: ff           rst  $38
1d0e: ff           rst  $38
1d0f: ff           rst  $38
1d10: ff           rst  $38
1d11: ff           rst  $38
1d12: ff           rst  $38
1d13: ff           rst  $38
1d14: ff           rst  $38
1d15: ff           rst  $38
1d16: ff           rst  $38
1d17: ff           rst  $38
1d18: ff           rst  $38
1d19: ff           rst  $38
1d1a: ff           rst  $38
1d1b: ff           rst  $38
1d1c: ff           rst  $38
1d1d: ff           rst  $38
1d1e: ff           rst  $38
1d1f: ff           rst  $38
1d20: ff           rst  $38
1d21: ff           rst  $38
1d22: ff           rst  $38
1d23: ff           rst  $38
1d24: ff           rst  $38
1d25: ff           rst  $38
1d26: ff           rst  $38
1d27: ff           rst  $38
1d28: ff           rst  $38
1d29: ff           rst  $38
1d2a: ff           rst  $38
1d2b: ff           rst  $38
1d2c: ff           rst  $38
1d2d: ff           rst  $38
1d2e: ff           rst  $38
1d2f: ff           rst  $38
1d30: ff           rst  $38
1d31: ff           rst  $38
1d32: ff           rst  $38
1d33: ff           rst  $38
1d34: ff           rst  $38
1d35: ff           rst  $38
1d36: ff           rst  $38
1d37: ff           rst  $38
1d38: ff           rst  $38
1d39: ff           rst  $38
1d3a: ff           rst  $38
1d3b: ff           rst  $38
1d3c: ff           rst  $38
1d3d: ff           rst  $38
1d3e: ff           rst  $38
1d3f: ff           rst  $38
1d40: ff           rst  $38
1d41: ff           rst  $38
1d42: ff           rst  $38
1d43: ff           rst  $38
1d44: ff           rst  $38
1d45: ff           rst  $38
1d46: ff           rst  $38
1d47: ff           rst  $38
1d48: ff           rst  $38
1d49: ff           rst  $38
1d4a: ff           rst  $38
1d4b: ff           rst  $38
1d4c: ff           rst  $38
1d4d: ff           rst  $38
1d4e: ff           rst  $38
1d4f: ff           rst  $38
1d50: ff           rst  $38
1d51: ff           rst  $38
1d52: ff           rst  $38
1d53: ff           rst  $38
1d54: ff           rst  $38
1d55: ff           rst  $38
1d56: ff           rst  $38
1d57: ff           rst  $38
1d58: ff           rst  $38
1d59: ff           rst  $38
1d5a: ff           rst  $38
1d5b: ff           rst  $38
1d5c: ff           rst  $38
1d5d: ff           rst  $38
1d5e: ff           rst  $38
1d5f: ff           rst  $38
1d60: ff           rst  $38
1d61: ff           rst  $38
1d62: ff           rst  $38
1d63: ff           rst  $38
1d64: ff           rst  $38
1d65: ff           rst  $38
1d66: ff           rst  $38
1d67: ff           rst  $38
1d68: ff           rst  $38
1d69: ff           rst  $38
1d6a: ff           rst  $38
1d6b: ff           rst  $38
1d6c: ff           rst  $38
1d6d: ff           rst  $38
1d6e: ff           rst  $38
1d6f: ff           rst  $38
1d70: ff           rst  $38
1d71: ff           rst  $38
1d72: ff           rst  $38
1d73: ff           rst  $38
1d74: ff           rst  $38
1d75: ff           rst  $38
1d76: ff           rst  $38
1d77: ff           rst  $38
1d78: ff           rst  $38
1d79: ff           rst  $38
1d7a: ff           rst  $38
1d7b: ff           rst  $38
1d7c: ff           rst  $38
1d7d: ff           rst  $38
1d7e: ff           rst  $38
1d7f: ff           rst  $38
1d80: ff           rst  $38
1d81: ff           rst  $38
1d82: ff           rst  $38
1d83: ff           rst  $38
1d84: ff           rst  $38
1d85: ff           rst  $38
1d86: ff           rst  $38
1d87: ff           rst  $38
1d88: ff           rst  $38
1d89: ff           rst  $38
1d8a: ff           rst  $38
1d8b: ff           rst  $38
1d8c: ff           rst  $38
1d8d: ff           rst  $38
1d8e: ff           rst  $38
1d8f: ff           rst  $38
1d90: ff           rst  $38
1d91: ff           rst  $38
1d92: ff           rst  $38
1d93: ff           rst  $38
1d94: ff           rst  $38
1d95: ff           rst  $38
1d96: ff           rst  $38
1d97: ff           rst  $38
1d98: ff           rst  $38
1d99: ff           rst  $38
1d9a: ff           rst  $38
1d9b: ff           rst  $38
1d9c: ff           rst  $38
1d9d: ff           rst  $38
1d9e: ff           rst  $38
1d9f: ff           rst  $38
1da0: ff           rst  $38
1da1: ff           rst  $38
1da2: ff           rst  $38
1da3: ff           rst  $38
1da4: ff           rst  $38
1da5: ff           rst  $38
1da6: ff           rst  $38
1da7: ff           rst  $38
1da8: ff           rst  $38
1da9: ff           rst  $38
1daa: ff           rst  $38
1dab: ff           rst  $38
1dac: ff           rst  $38
1dad: ff           rst  $38
1dae: ff           rst  $38
1daf: ff           rst  $38
1db0: ff           rst  $38
1db1: ff           rst  $38
1db2: ff           rst  $38
1db3: ff           rst  $38
1db4: ff           rst  $38
1db5: ff           rst  $38
1db6: ff           rst  $38
1db7: ff           rst  $38
1db8: ff           rst  $38
1db9: ff           rst  $38
1dba: ff           rst  $38
1dbb: ff           rst  $38
1dbc: ff           rst  $38
1dbd: ff           rst  $38
1dbe: ff           rst  $38
1dbf: ff           rst  $38
1dc0: ff           rst  $38
1dc1: ff           rst  $38
1dc2: ff           rst  $38
1dc3: ff           rst  $38
1dc4: ff           rst  $38
1dc5: ff           rst  $38
1dc6: ff           rst  $38
1dc7: ff           rst  $38
1dc8: ff           rst  $38
1dc9: ff           rst  $38
1dca: ff           rst  $38
1dcb: ff           rst  $38
1dcc: ff           rst  $38
1dcd: ff           rst  $38
1dce: ff           rst  $38
1dcf: ff           rst  $38
1dd0: ff           rst  $38
1dd1: ff           rst  $38
1dd2: ff           rst  $38
1dd3: ff           rst  $38
1dd4: ff           rst  $38
1dd5: ff           rst  $38
1dd6: ff           rst  $38
1dd7: ff           rst  $38
1dd8: ff           rst  $38
1dd9: ff           rst  $38
1dda: ff           rst  $38
1ddb: ff           rst  $38
1ddc: ff           rst  $38
1ddd: ff           rst  $38
1dde: ff           rst  $38
1ddf: ff           rst  $38
1de0: ff           rst  $38
1de1: ff           rst  $38
1de2: ff           rst  $38
1de3: ff           rst  $38
1de4: ff           rst  $38
1de5: ff           rst  $38
1de6: ff           rst  $38
1de7: ff           rst  $38
1de8: ff           rst  $38
1de9: ff           rst  $38
1dea: ff           rst  $38
1deb: ff           rst  $38
1dec: ff           rst  $38
1ded: ff           rst  $38
1dee: ff           rst  $38
1def: ff           rst  $38
1df0: ff           rst  $38
1df1: ff           rst  $38
1df2: ff           rst  $38
1df3: ff           rst  $38
1df4: ff           rst  $38
1df5: ff           rst  $38
1df6: ff           rst  $38
1df7: ff           rst  $38
1df8: ff           rst  $38
1df9: ff           rst  $38
1dfa: ff           rst  $38
1dfb: ff           rst  $38
1dfc: ff           rst  $38
1dfd: ff           rst  $38
1dfe: ff           rst  $38
1dff: ff           rst  $38
1e00: ff           rst  $38
1e01: ff           rst  $38
1e02: ff           rst  $38
1e03: ff           rst  $38
1e04: ff           rst  $38
1e05: ff           rst  $38
1e06: ff           rst  $38
1e07: ff           rst  $38
1e08: ff           rst  $38
1e09: ff           rst  $38
1e0a: ff           rst  $38
1e0b: ff           rst  $38
1e0c: ff           rst  $38
1e0d: ff           rst  $38
1e0e: ff           rst  $38
1e0f: ff           rst  $38
1e10: ff           rst  $38
1e11: ff           rst  $38
1e12: ff           rst  $38
1e13: ff           rst  $38
1e14: ff           rst  $38
1e15: ff           rst  $38
1e16: ff           rst  $38
1e17: ff           rst  $38
1e18: ff           rst  $38
1e19: ff           rst  $38
1e1a: ff           rst  $38
1e1b: ff           rst  $38
1e1c: ff           rst  $38
1e1d: ff           rst  $38
1e1e: ff           rst  $38
1e1f: ff           rst  $38
1e20: ff           rst  $38
1e21: ff           rst  $38
1e22: ff           rst  $38
1e23: ff           rst  $38
1e24: ff           rst  $38
1e25: ff           rst  $38
1e26: ff           rst  $38
1e27: ff           rst  $38
1e28: ff           rst  $38
1e29: ff           rst  $38
1e2a: ff           rst  $38
1e2b: ff           rst  $38
1e2c: ff           rst  $38
1e2d: ff           rst  $38
1e2e: ff           rst  $38
1e2f: ff           rst  $38
1e30: ff           rst  $38
1e31: ff           rst  $38
1e32: ff           rst  $38
1e33: ff           rst  $38
1e34: ff           rst  $38
1e35: ff           rst  $38
1e36: ff           rst  $38
1e37: ff           rst  $38
1e38: ff           rst  $38
1e39: ff           rst  $38
1e3a: ff           rst  $38
1e3b: ff           rst  $38
1e3c: ff           rst  $38
1e3d: ff           rst  $38
1e3e: ff           rst  $38
1e3f: ff           rst  $38
1e40: ff           rst  $38
1e41: ff           rst  $38
1e42: ff           rst  $38
1e43: ff           rst  $38
1e44: ff           rst  $38
1e45: ff           rst  $38
1e46: ff           rst  $38
1e47: ff           rst  $38
1e48: ff           rst  $38
1e49: ff           rst  $38
1e4a: ff           rst  $38
1e4b: ff           rst  $38
1e4c: ff           rst  $38
1e4d: ff           rst  $38
1e4e: ff           rst  $38
1e4f: ff           rst  $38
1e50: ff           rst  $38
1e51: ff           rst  $38
1e52: ff           rst  $38
1e53: ff           rst  $38
1e54: ff           rst  $38
1e55: ff           rst  $38
1e56: ff           rst  $38
1e57: ff           rst  $38
1e58: ff           rst  $38
1e59: ff           rst  $38
1e5a: ff           rst  $38
1e5b: ff           rst  $38
1e5c: ff           rst  $38
1e5d: ff           rst  $38
1e5e: ff           rst  $38
1e5f: ff           rst  $38
1e60: ff           rst  $38
1e61: ff           rst  $38
1e62: ff           rst  $38
1e63: ff           rst  $38
1e64: ff           rst  $38
1e65: ff           rst  $38
1e66: ff           rst  $38
1e67: ff           rst  $38
1e68: ff           rst  $38
1e69: ff           rst  $38
1e6a: ff           rst  $38
1e6b: ff           rst  $38
1e6c: ff           rst  $38
1e6d: ff           rst  $38
1e6e: ff           rst  $38
1e6f: ff           rst  $38
1e70: ff           rst  $38
1e71: ff           rst  $38
1e72: ff           rst  $38
1e73: ff           rst  $38
1e74: ff           rst  $38
1e75: ff           rst  $38
1e76: ff           rst  $38
1e77: ff           rst  $38
1e78: ff           rst  $38
1e79: ff           rst  $38
1e7a: ff           rst  $38
1e7b: ff           rst  $38
1e7c: ff           rst  $38
1e7d: ff           rst  $38
1e7e: ff           rst  $38
1e7f: ff           rst  $38
1e80: ff           rst  $38
1e81: ff           rst  $38
1e82: ff           rst  $38
1e83: ff           rst  $38
1e84: ff           rst  $38
1e85: ff           rst  $38
1e86: ff           rst  $38
1e87: ff           rst  $38
1e88: ff           rst  $38
1e89: ff           rst  $38
1e8a: ff           rst  $38
1e8b: ff           rst  $38
1e8c: ff           rst  $38
1e8d: ff           rst  $38
1e8e: ff           rst  $38
1e8f: ff           rst  $38
1e90: ff           rst  $38
1e91: ff           rst  $38
1e92: ff           rst  $38
1e93: ff           rst  $38
1e94: ff           rst  $38
1e95: ff           rst  $38
1e96: ff           rst  $38
1e97: ff           rst  $38
1e98: ff           rst  $38
1e99: ff           rst  $38
1e9a: ff           rst  $38
1e9b: ff           rst  $38
1e9c: ff           rst  $38
1e9d: ff           rst  $38
1e9e: ff           rst  $38
1e9f: ff           rst  $38
1ea0: ff           rst  $38
1ea1: ff           rst  $38
1ea2: ff           rst  $38
1ea3: ff           rst  $38
1ea4: ff           rst  $38
1ea5: ff           rst  $38
1ea6: ff           rst  $38
1ea7: ff           rst  $38
1ea8: ff           rst  $38
1ea9: ff           rst  $38
1eaa: ff           rst  $38
1eab: ff           rst  $38
1eac: ff           rst  $38
1ead: ff           rst  $38
1eae: ff           rst  $38
1eaf: ff           rst  $38
1eb0: ff           rst  $38
1eb1: ff           rst  $38
1eb2: ff           rst  $38
1eb3: ff           rst  $38
1eb4: ff           rst  $38
1eb5: ff           rst  $38
1eb6: ff           rst  $38
1eb7: ff           rst  $38
1eb8: ff           rst  $38
1eb9: ff           rst  $38
1eba: ff           rst  $38
1ebb: ff           rst  $38
1ebc: ff           rst  $38
1ebd: ff           rst  $38
1ebe: ff           rst  $38
1ebf: ff           rst  $38
1ec0: ff           rst  $38
1ec1: ff           rst  $38
1ec2: ff           rst  $38
1ec3: ff           rst  $38
1ec4: ff           rst  $38
1ec5: ff           rst  $38
1ec6: ff           rst  $38
1ec7: ff           rst  $38
1ec8: ff           rst  $38
1ec9: ff           rst  $38
1eca: ff           rst  $38
1ecb: ff           rst  $38
1ecc: ff           rst  $38
1ecd: ff           rst  $38
1ece: ff           rst  $38
1ecf: ff           rst  $38
1ed0: ff           rst  $38
1ed1: ff           rst  $38
1ed2: ff           rst  $38
1ed3: ff           rst  $38
1ed4: ff           rst  $38
1ed5: ff           rst  $38
1ed6: ff           rst  $38
1ed7: ff           rst  $38
1ed8: ff           rst  $38
1ed9: ff           rst  $38
1eda: ff           rst  $38
1edb: ff           rst  $38
1edc: ff           rst  $38
1edd: ff           rst  $38
1ede: ff           rst  $38
1edf: ff           rst  $38
1ee0: ff           rst  $38
1ee1: ff           rst  $38
1ee2: ff           rst  $38
1ee3: ff           rst  $38
1ee4: ff           rst  $38
1ee5: ff           rst  $38
1ee6: ff           rst  $38
1ee7: ff           rst  $38
1ee8: ff           rst  $38
1ee9: ff           rst  $38
1eea: ff           rst  $38
1eeb: ff           rst  $38
1eec: ff           rst  $38
1eed: ff           rst  $38
1eee: ff           rst  $38
1eef: ff           rst  $38
1ef0: ff           rst  $38
1ef1: ff           rst  $38
1ef2: ff           rst  $38
1ef3: ff           rst  $38
1ef4: ff           rst  $38
1ef5: ff           rst  $38
1ef6: ff           rst  $38
1ef7: ff           rst  $38
1ef8: ff           rst  $38
1ef9: ff           rst  $38
1efa: ff           rst  $38
1efb: ff           rst  $38
1efc: ff           rst  $38
1efd: ff           rst  $38
1efe: ff           rst  $38
1eff: ff           rst  $38
1f00: ff           rst  $38
1f01: ff           rst  $38
1f02: ff           rst  $38
1f03: ff           rst  $38
1f04: ff           rst  $38
1f05: ff           rst  $38
1f06: ff           rst  $38
1f07: ff           rst  $38
1f08: ff           rst  $38
1f09: ff           rst  $38
1f0a: ff           rst  $38
1f0b: ff           rst  $38
1f0c: ff           rst  $38
1f0d: ff           rst  $38
1f0e: ff           rst  $38
1f0f: ff           rst  $38
1f10: ff           rst  $38
1f11: ff           rst  $38
1f12: ff           rst  $38
1f13: ff           rst  $38
1f14: ff           rst  $38
1f15: ff           rst  $38
1f16: ff           rst  $38
1f17: ff           rst  $38
1f18: ff           rst  $38
1f19: ff           rst  $38
1f1a: ff           rst  $38
1f1b: ff           rst  $38
1f1c: ff           rst  $38
1f1d: ff           rst  $38
1f1e: ff           rst  $38
1f1f: ff           rst  $38
1f20: ff           rst  $38
1f21: ff           rst  $38
1f22: ff           rst  $38
1f23: ff           rst  $38
1f24: ff           rst  $38
1f25: ff           rst  $38
1f26: ff           rst  $38
1f27: ff           rst  $38
1f28: ff           rst  $38
1f29: ff           rst  $38
1f2a: ff           rst  $38
1f2b: ff           rst  $38
1f2c: ff           rst  $38
1f2d: ff           rst  $38
1f2e: ff           rst  $38
1f2f: ff           rst  $38
1f30: ff           rst  $38
1f31: ff           rst  $38
1f32: ff           rst  $38
1f33: ff           rst  $38
1f34: ff           rst  $38
1f35: ff           rst  $38
1f36: ff           rst  $38
1f37: ff           rst  $38
1f38: ff           rst  $38
1f39: ff           rst  $38
1f3a: ff           rst  $38
1f3b: ff           rst  $38
1f3c: ff           rst  $38
1f3d: ff           rst  $38
1f3e: ff           rst  $38
1f3f: ff           rst  $38
1f40: ff           rst  $38
1f41: ff           rst  $38
1f42: ff           rst  $38
1f43: ff           rst  $38
1f44: ff           rst  $38
1f45: ff           rst  $38
1f46: ff           rst  $38
1f47: ff           rst  $38
1f48: ff           rst  $38
1f49: ff           rst  $38
1f4a: ff           rst  $38
1f4b: ff           rst  $38
1f4c: ff           rst  $38
1f4d: ff           rst  $38
1f4e: ff           rst  $38
1f4f: ff           rst  $38
1f50: ff           rst  $38
1f51: ff           rst  $38
1f52: ff           rst  $38
1f53: ff           rst  $38
1f54: ff           rst  $38
1f55: ff           rst  $38
1f56: ff           rst  $38
1f57: ff           rst  $38
1f58: ff           rst  $38
1f59: ff           rst  $38
1f5a: ff           rst  $38
1f5b: ff           rst  $38
1f5c: ff           rst  $38
1f5d: ff           rst  $38
1f5e: ff           rst  $38
1f5f: ff           rst  $38
1f60: ff           rst  $38
1f61: ff           rst  $38
1f62: ff           rst  $38
1f63: ff           rst  $38
1f64: ff           rst  $38
1f65: ff           rst  $38
1f66: ff           rst  $38
1f67: ff           rst  $38
1f68: ff           rst  $38
1f69: ff           rst  $38
1f6a: ff           rst  $38
1f6b: ff           rst  $38
1f6c: ff           rst  $38
1f6d: ff           rst  $38
1f6e: ff           rst  $38
1f6f: ff           rst  $38
1f70: ff           rst  $38
1f71: ff           rst  $38
1f72: ff           rst  $38
1f73: ff           rst  $38
1f74: ff           rst  $38
1f75: ff           rst  $38
1f76: ff           rst  $38
1f77: ff           rst  $38
1f78: ff           rst  $38
1f79: ff           rst  $38
1f7a: ff           rst  $38
1f7b: ff           rst  $38
1f7c: ff           rst  $38
1f7d: ff           rst  $38
1f7e: ff           rst  $38
1f7f: ff           rst  $38
1f80: ff           rst  $38
1f81: ff           rst  $38
1f82: ff           rst  $38
1f83: ff           rst  $38
1f84: ff           rst  $38
1f85: ff           rst  $38
1f86: ff           rst  $38
1f87: ff           rst  $38
1f88: ff           rst  $38
1f89: ff           rst  $38
1f8a: ff           rst  $38
1f8b: ff           rst  $38
1f8c: ff           rst  $38
1f8d: ff           rst  $38
1f8e: ff           rst  $38
1f8f: ff           rst  $38
1f90: ff           rst  $38
1f91: ff           rst  $38
1f92: ff           rst  $38
1f93: ff           rst  $38
1f94: ff           rst  $38
1f95: ff           rst  $38
1f96: ff           rst  $38
1f97: ff           rst  $38
1f98: ff           rst  $38
1f99: ff           rst  $38
1f9a: ff           rst  $38
1f9b: ff           rst  $38
1f9c: ff           rst  $38
1f9d: ff           rst  $38
1f9e: ff           rst  $38
1f9f: ff           rst  $38
1fa0: ff           rst  $38
1fa1: ff           rst  $38
1fa2: ff           rst  $38
1fa3: ff           rst  $38
1fa4: ff           rst  $38
1fa5: ff           rst  $38
1fa6: ff           rst  $38
1fa7: ff           rst  $38
1fa8: ff           rst  $38
1fa9: ff           rst  $38
1faa: ff           rst  $38
1fab: ff           rst  $38
1fac: ff           rst  $38
1fad: ff           rst  $38
1fae: ff           rst  $38
1faf: ff           rst  $38
1fb0: ff           rst  $38
1fb1: ff           rst  $38
1fb2: ff           rst  $38
1fb3: ff           rst  $38
1fb4: ff           rst  $38
1fb5: ff           rst  $38
1fb6: ff           rst  $38
1fb7: ff           rst  $38
1fb8: ff           rst  $38
1fb9: ff           rst  $38
1fba: ff           rst  $38
1fbb: ff           rst  $38
1fbc: ff           rst  $38
1fbd: ff           rst  $38
1fbe: ff           rst  $38
1fbf: ff           rst  $38
1fc0: ff           rst  $38
1fc1: ff           rst  $38
1fc2: ff           rst  $38
1fc3: ff           rst  $38
1fc4: ff           rst  $38
1fc5: ff           rst  $38
1fc6: ff           rst  $38
1fc7: ff           rst  $38
1fc8: ff           rst  $38
1fc9: ff           rst  $38
1fca: ff           rst  $38
1fcb: ff           rst  $38
1fcc: ff           rst  $38
1fcd: ff           rst  $38
1fce: ff           rst  $38
1fcf: ff           rst  $38
1fd0: ff           rst  $38
1fd1: ff           rst  $38
1fd2: ff           rst  $38
1fd3: ff           rst  $38
1fd4: ff           rst  $38
1fd5: ff           rst  $38
1fd6: ff           rst  $38
1fd7: ff           rst  $38
1fd8: ff           rst  $38
1fd9: ff           rst  $38
1fda: ff           rst  $38
1fdb: ff           rst  $38
1fdc: ff           rst  $38
1fdd: ff           rst  $38
1fde: ff           rst  $38
1fdf: ff           rst  $38
1fe0: ff           rst  $38
1fe1: ff           rst  $38
1fe2: ff           rst  $38
1fe3: ff           rst  $38
1fe4: ff           rst  $38
1fe5: ff           rst  $38
1fe6: ff           rst  $38
1fe7: ff           rst  $38
1fe8: ff           rst  $38
1fe9: ff           rst  $38
1fea: ff           rst  $38
1feb: ff           rst  $38
1fec: ff           rst  $38
1fed: ff           rst  $38
1fee: ff           rst  $38
1fef: ff           rst  $38
1ff0: ff           rst  $38
1ff1: ff           rst  $38
1ff2: ff           rst  $38
1ff3: ff           rst  $38
1ff4: ff           rst  $38
1ff5: ff           rst  $38
1ff6: ff           rst  $38
1ff7: ff           rst  $38
1ff8: ff           rst  $38
1ff9: ff           rst  $38
1ffa: ff           rst  $38
1ffb: ff           rst  $38
1ffc: ff           rst  $38
1ffd: ff           rst  $38
1ffe: ff           rst  $38
1fff: ff           rst  $38
