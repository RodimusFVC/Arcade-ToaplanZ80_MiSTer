0000: 97           sub  a
0001: 4a           ld   c,d
0002: 00           nop
0003: 06 05        ld   b,$05
0005: 05           dec  b
0006: 05           dec  b
0007: 10 00        djnz $0009
0009: ff           rst  $38
000a: 34           inc  (hl)
000b: 97           sub  a
000c: 4a           ld   c,d
000d: 00           nop
000e: 06 05        ld   b,$05
0010: 05           dec  b
0011: 05           dec  b
0012: 10 00        djnz $0014
0014: ff           rst  $38
0015: 38 97        jr   c,$FFAE
0017: 4a           ld   c,d
0018: 00           nop
0019: 06 05        ld   b,$05
001b: 05           dec  b
001c: 05           dec  b
001d: 10 00        djnz $001F
001f: ff           rst  $38
0020: 3c           inc  a
0021: 97           sub  a
0022: 4a           ld   c,d
0023: 00           nop
0024: 06 05        ld   b,$05
0026: 05           dec  b
0027: 05           dec  b
0028: 10 00        djnz $002A
002a: ff           rst  $38
002b: 52           ld   d,d
002c: 94           sub  h
002d: 4e           ld   c,(hl)
002e: 01 04 04     ld   bc,$0404
0031: 04           inc  b
0032: 04           inc  b
0033: 05           dec  b
0034: 00           nop
0035: 00           nop
0036: 53           ld   d,e
0037: 94           sub  h
0038: 4e           ld   c,(hl)
0039: 01 04 04     ld   bc,$0404
003c: 04           inc  b
003d: 04           inc  b
003e: 05           dec  b
003f: 00           nop
0040: 00           nop
0041: 80           add  a,b
0042: 93           sub  e
0043: 04           inc  b
0044: 03           inc  bc
0045: 04           inc  b
0046: 03           inc  bc
0047: 05           dec  b
0048: 05           dec  b
0049: 10 00        djnz $004B
004b: ff           rst  $38
004c: 82           add  a,d
004d: 93           sub  e
004e: 04           inc  b
004f: 03           inc  bc
0050: 04           inc  b
0051: 03           inc  bc
0052: 05           dec  b
0053: 05           dec  b
0054: 10 00        djnz $0056
0056: ff           rst  $38
0057: 84           add  a,h
0058: 97           sub  a
0059: 04           inc  b
005a: 02           ld   (bc),a
005b: 06 05        ld   b,$05
005d: 03           inc  bc
005e: 03           inc  bc
005f: 10 00        djnz $0061
0061: ff           rst  $38
0062: 86           add  a,(hl)
0063: 97           sub  a
0064: 04           inc  b
0065: 02           ld   (bc),a
0066: 06 05        ld   b,$05
0068: 03           inc  bc
0069: 03           inc  bc
006a: 10 00        djnz $006C
006c: ff           rst  $38
006d: 54           ld   d,h
006e: 93           sub  e
006f: 46           ld   b,(hl)
0070: 03           inc  bc
0071: 04           inc  b
0072: 03           inc  bc
0073: 05           dec  b
0074: 05           dec  b
0075: 10 00        djnz $0077
0077: ff           rst  $38
0078: 56           ld   d,(hl)
0079: 93           sub  e
007a: 48           ld   c,b
007b: 03           inc  bc
007c: 04           inc  b
007d: 03           inc  bc
007e: 05           dec  b
007f: 05           dec  b
0080: 10 00        djnz $0082
0082: ff           rst  $38
0083: 5a           ld   e,d
0084: 97           sub  a
0085: 46           ld   b,(hl)
0086: 02           ld   (bc),a
0087: 06 05        ld   b,$05
0089: 03           inc  bc
008a: 03           inc  bc
008b: 10 00        djnz $008D
008d: ff           rst  $38
008e: 58           ld   e,b
008f: 97           sub  a
0090: 48           ld   c,b
0091: 02           ld   (bc),a
0092: 06 05        ld   b,$05
0094: 03           inc  bc
0095: 03           inc  bc
0096: 10 00        djnz $0098
0098: ff           rst  $38
0099: 87           add  a,a
009a: 94           sub  h
009b: 58           ld   e,b
009c: 01 02 03     ld   bc,$0302
009f: 02           ld   (bc),a
00a0: 02           ld   (bc),a
00a1: 05           dec  b
00a2: 00           nop
00a3: 00           nop
00a4: 5c           ld   e,h
00a5: 94           sub  h
00a6: 4e           ld   c,(hl)
00a7: 03           inc  bc
00a8: 04           inc  b
00a9: 02           ld   (bc),a
00aa: 08           ex   af,af'
00ab: 08           ex   af,af'
00ac: 05           dec  b
00ad: 00           nop
00ae: 00           nop
00af: 5e           ld   e,(hl)
00b0: 94           sub  h
00b1: 4e           ld   c,(hl)
00b2: 03           inc  bc
00b3: 04           inc  b
00b4: 02           ld   (bc),a
00b5: 08           ex   af,af'
00b6: 08           ex   af,af'
00b7: 05           dec  b
00b8: 00           nop
00b9: 00           nop
00ba: 88           adc  a,b
00bb: 97           sub  a
00bc: 44           ld   b,h
00bd: 00           nop
00be: 05           dec  b
00bf: 05           dec  b
00c0: 05           dec  b
00c1: 05           dec  b
00c2: 10 00        djnz $00C4
00c4: ff           rst  $38
00c5: 8c           adc  a,h
00c6: 97           sub  a
00c7: 44           ld   b,h
00c8: 00           nop
00c9: 05           dec  b
00ca: 05           dec  b
00cb: 05           dec  b
00cc: 05           dec  b
00cd: 10 00        djnz $00CF
00cf: ff           rst  $38
00d0: 08           ex   af,af'
00d1: 98           sbc  a,b
00d2: 5e           ld   e,(hl)
00d3: 00           nop
00d4: 05           dec  b
00d5: 02           ld   (bc),a
00d6: 05           dec  b
00d7: 05           dec  b
00d8: 10 00        djnz $00DA
00da: ff           rst  $38
00db: 0c           inc  c
00dc: 98           sbc  a,b
00dd: 5e           ld   e,(hl)
00de: 00           nop
00df: 05           dec  b
00e0: 02           ld   (bc),a
00e1: 05           dec  b
00e2: 05           dec  b
00e3: 10 00        djnz $00E5
00e5: ff           rst  $38
00e6: 14           inc  d
00e7: 94           sub  h
00e8: 4e           ld   c,(hl)
00e9: 03           inc  bc
00ea: 03           inc  bc
00eb: 02           ld   (bc),a
00ec: 04           inc  b
00ed: 04           inc  b
00ee: 05           dec  b
00ef: 00           nop
00f0: 00           nop
00f1: 16 94        ld   d,$94
00f3: 46           ld   b,(hl)
00f4: 01 02 03     ld   bc,$0302
00f7: 02           ld   (bc),a
00f8: 02           ld   (bc),a
00f9: 05           dec  b
00fa: 00           nop
00fb: 00           nop
00fc: dd 22 3f c0  ld   ($C03F),ix
0100: 2a 3f c0     ld   hl,($C03F)
0103: 36 a4        ld   (hl),$A4
0105: af           xor  a
0106: 23           inc  hl
0107: 77           ld   (hl),a
0108: 23           inc  hl
0109: 36 97        ld   (hl),$97
010b: 23           inc  hl
010c: 36 4e        ld   (hl),$4E
010e: 23           inc  hl
010f: 77           ld   (hl),a
0110: 23           inc  hl
0111: 23           inc  hl
0112: 36 80        ld   (hl),$80
0114: 23           inc  hl
0115: 23           inc  hl
0116: 77           ld   (hl),a
0117: 23           inc  hl
0118: 77           ld   (hl),a
0119: 23           inc  hl
011a: 23           inc  hl
011b: 36 08        ld   (hl),$08
011d: 23           inc  hl
011e: 36 08        ld   (hl),$08
0120: 23           inc  hl
0121: 36 08        ld   (hl),$08
0123: 23           inc  hl
0124: 36 08        ld   (hl),$08
0126: 23           inc  hl
0127: 7e           ld   a,(hl)
0128: c6 04        add  a,$04
012a: 23           inc  hl
012b: 36 bc        ld   (hl),$BC
012d: 23           inc  hl
012e: 77           ld   (hl),a
012f: cd 9b 33     call $339B
0132: c9           ret
0133: dd 2a 3f c0  ld   ix,($C03F)
0137: cd 9b 33     call $339B
013a: dd 7e 02     ld   a,(ix+$02)
013d: c6 10        add  a,$10
013f: fe f8        cp   $F8
0141: d2 88 3e     jp   nc,$3E88
0144: dd 7e 06     ld   a,(ix+$06)
0147: 07           rlca
0148: 07           rlca
0149: d0           ret  nc
014a: 07           rlca
014b: d4 ee 41     call nc,$41EE
014e: dd 7e 08     ld   a,(ix+$08)
0151: 3c           inc  a
0152: dd 77 08     ld   (ix+$08),a
0155: 21 3e c0     ld   hl,$C03E
0158: cb 6e        bit  5,(hl)
015a: 20 22        jr   nz,$017E
015c: fe 40        cp   $40
015e: 38 14        jr   c,$0174
0160: dd 36 00 b4  ld   (ix+$00),$B4
0164: cb ee        set  5,(hl)
0166: cb e6        set  4,(hl)
0168: dd 7e 02     ld   a,(ix+$02)
016b: dd 77 15     ld   (ix+$15),a
016e: af           xor  a
016f: dd 77 14     ld   (ix+$14),a
0172: 18 16        jr   $018A
0174: e6 18        and  $18
0176: 0f           rrca
0177: c6 a4        add  a,$A4
0179: dd 77 00     ld   (ix+$00),a
017c: 18 0c        jr   $018A
017e: e6 07        and  $07
0180: 20 08        jr   nz,$018A
0182: dd 7e 00     ld   a,(ix+$00)
0185: ee 0c        xor  $0C
0187: dd 77 00     ld   (ix+$00),a
018a: cd a0 03     call $03A0
018d: 21 3e c0     ld   hl,$C03E
0190: cb 66        bit  4,(hl)
0192: c8           ret  z
0193: dd 7e 09     ld   a,(ix+$09)
0196: 3c           inc  a
0197: dd 77 09     ld   (ix+$09),a
019a: cb 5e        bit  3,(hl)
019c: 20 1f        jr   nz,$01BD
019e: fe 20        cp   $20
01a0: 38 12        jr   c,$01B4
01a2: dd 36 10 be  ld   (ix+$10),$BE
01a6: cb de        set  3,(hl)
01a8: dd 7e 02     ld   a,(ix+$02)
01ab: dd 77 17     ld   (ix+$17),a
01ae: af           xor  a
01af: dd 77 16     ld   (ix+$16),a
01b2: 18 15        jr   $01C9
01b4: e6 0f        and  $0F
01b6: 20 11        jr   nz,$01C9
01b8: dd 34 10     inc  (ix+$10)
01bb: 18 0c        jr   $01C9
01bd: e6 0f        and  $0F
01bf: 20 08        jr   nz,$01C9
01c1: dd 7e 10     ld   a,(ix+$10)
01c4: ee 01        xor  $01
01c6: dd 77 10     ld   (ix+$10),a
01c9: dd 6e 14     ld   l,(ix+$14)
01cc: dd 66 15     ld   h,(ix+$15)
01cf: 01 c0 ff     ld   bc,$FFC0
01d2: 09           add  hl,bc
01d3: dd 75 14     ld   (ix+$14),l
01d6: dd 74 15     ld   (ix+$15),h
01d9: eb           ex   de,hl
01da: dd 6e 04     ld   l,(ix+$04)
01dd: dd 66 05     ld   h,(ix+$05)
01e0: 24           inc  h
01e1: 24           inc  h
01e2: dd 4e 10     ld   c,(ix+$10)
01e5: dd 46 03     ld   b,(ix+$03)
01e8: dd 7e 11     ld   a,(ix+$11)
01eb: c3 08 00     jp   $0008
01ee: 11 10 00     ld   de,$0010
01f1: cd 93 03     call $0393
01f4: dd cb 06 ee  set  5,(ix+$06)
01f8: 3e 09        ld   a,$09
01fa: cd 15 08     call $0815
01fd: c9           ret
01fe: dd 22 3f c0  ld   ($C03F),ix
0202: af           xor  a
0203: dd 77 01     ld   (ix+$01),a
0206: dd 36 02 97  ld   (ix+$02),$97
020a: dd 36 03 58  ld   (ix+$03),$58
020e: dd 77 04     ld   (ix+$04),a
0211: dd 36 06 80  ld   (ix+$06),$80
0215: dd 77 08     ld   (ix+$08),a
0218: dd 77 09     ld   (ix+$09),a
021b: dd 36 0b 08  ld   (ix+$0b),$08
021f: dd 36 0c 08  ld   (ix+$0c),$08
0223: dd 36 0d 04  ld   (ix+$0d),$04
0227: dd 36 0e 04  ld   (ix+$0e),$04
022b: c3 9b 33     jp   $339B
022e: dd 2a 3f c0  ld   ix,($C03F)
0232: cd 9b 33     call $339B
0235: dd 7e 02     ld   a,(ix+$02)
0238: c6 10        add  a,$10
023a: fe f8        cp   $F8
023c: d2 88 3e     jp   nc,$3E88
023f: 21 3e c0     ld   hl,$C03E
0242: cb 6e        bit  5,(hl)
0244: 20 20        jr   nz,$0266
0246: dd cb 06 76  bit  6,(ix+$06)
024a: 28 3c        jr   z,$0288
024c: dd 7e 08     ld   a,(ix+$08)
024f: 3c           inc  a
0250: dd 77 08     ld   (ix+$08),a
0253: fe 32        cp   $32
0255: 38 31        jr   c,$0288
0257: cb ee        set  5,(hl)
0259: e5           push hl
025a: 11 00 10     ld   de,$1000
025d: cd 93 03     call $0393
0260: 3e 06        ld   a,$06
0262: cd 15 08     call $0815
0265: e1           pop  hl
0266: dd 7e 09     ld   a,(ix+$09)
0269: 3c           inc  a
026a: dd 77 09     ld   (ix+$09),a
026d: cb 66        bit  4,(hl)
026f: 20 10        jr   nz,$0281
0271: fe 10        cp   $10
0273: 30 0c        jr   nc,$0281
0275: fe 0f        cp   $0F
0277: 20 02        jr   nz,$027B
0279: cb e6        set  4,(hl)
027b: e6 18        and  $18
027d: 06 22        ld   b,$22
027f: 18 04        jr   $0285
0281: e6 08        and  $08
0283: 06 28        ld   b,$28
0285: 0f           rrca
0286: 0f           rrca
0287: 80           add  a,b
0288: cb 6e        bit  5,(hl)
028a: 20 02        jr   nz,$028E
028c: 3e 20        ld   a,$20
028e: 21 f7 2c     ld   hl,$2CF7
0291: cd a1 2c     call $2CA1
0294: dd cb 06 76  bit  6,(ix+$06)
0298: c8           ret  z
0299: dd cb 06 b6  res  6,(ix+$06)
029d: 11 01 00     ld   de,$0001
02a0: cd 93 03     call $0393
02a3: 3e 0a        ld   a,$0A
02a5: c3 15 08     jp   $0815
02a8: af           xor  a
02a9: dd 77 01     ld   (ix+$01),a
02ac: dd 36 02 94  ld   (ix+$02),$94
02b0: dd 36 03 46  ld   (ix+$03),$46
02b4: dd 77 04     ld   (ix+$04),a
02b7: dd 36 06 80  ld   (ix+$06),$80
02bb: 3e 04        ld   a,$04
02bd: dd 77 0b     ld   (ix+$0b),a
02c0: dd 77 0c     ld   (ix+$0c),a
02c3: dd 77 0d     ld   (ix+$0d),a
02c6: dd 77 0e     ld   (ix+$0e),a
02c9: af           xor  a
02ca: 21 3f c0     ld   hl,$C03F
02cd: 77           ld   (hl),a
02ce: 23           inc  hl
02cf: 77           ld   (hl),a
02d0: c9           ret
02d1: dd cb 06 76  bit  6,(ix+$06)
02d5: c2 ae 43     jp   nz,$43AE
02d8: dd 7e 02     ld   a,(ix+$02)
02db: c6 04        add  a,$04
02dd: fe f8        cp   $F8
02df: d2 88 3e     jp   nc,$3E88
02e2: 3a d6 c0     ld   a,($C0D6)
02e5: e6 02        and  $02
02e7: 0f           rrca
02e8: c6 a0        add  a,$A0
02ea: dd 77 00     ld   (ix+$00),a
02ed: cd 02 04     call $0402
02f0: 21 3f c0     ld   hl,$C03F
02f3: 7e           ld   a,(hl)
02f4: e6 03        and  $03
02f6: 20 1e        jr   nz,$0316
02f8: 23           inc  hl
02f9: 7e           ld   a,(hl)
02fa: b7           or   a
02fb: cc 5b 43     call z,$435B
02fe: 35           dec  (hl)
02ff: 28 12        jr   z,$0313
0301: 01 cf ff     ld   bc,$FFCF
0304: 11 76 00     ld   de,$0076
0307: cd 6b 43     call $436B
030a: 7c           ld   a,h
030b: fe 58        cp   $58
030d: d8           ret  c
030e: 21 40 c0     ld   hl,$C040
0311: 36 00        ld   (hl),$00
0313: 2b           dec  hl
0314: 34           inc  (hl)
0315: c9           ret
0316: 3d           dec  a
0317: 20 22        jr   nz,$033B
0319: 11 86 43     ld   de,$4386
031c: 23           inc  hl
031d: 7e           ld   a,(hl)
031e: 3c           inc  a
031f: fe 50        cp   $50
0321: 38 05        jr   c,$0328
0323: af           xor  a
0324: 77           ld   (hl),a
0325: 2b           dec  hl
0326: 34           inc  (hl)
0327: c9           ret
0328: 77           ld   (hl),a
0329: e6 70        and  $70
032b: 0f           rrca
032c: 0f           rrca
032d: eb           ex   de,hl
032e: 5f           ld   e,a
032f: 16 00        ld   d,$00
0331: 19           add  hl,de
0332: 4e           ld   c,(hl)
0333: 23           inc  hl
0334: 46           ld   b,(hl)
0335: 23           inc  hl
0336: 5e           ld   e,(hl)
0337: 23           inc  hl
0338: 56           ld   d,(hl)
0339: 18 30        jr   $036B
033b: 3d           dec  a
033c: 20 18        jr   nz,$0356
033e: 23           inc  hl
033f: 7e           ld   a,(hl)
0340: b7           or   a
0341: cc 5b 43     call z,$435B
0344: 35           dec  (hl)
0345: 28 cc        jr   z,$0313
0347: 01 cf ff     ld   bc,$FFCF
034a: 11 8a ff     ld   de,$FF8A
034d: cd 6b 43     call $436B
0350: 7c           ld   a,h
0351: fe 20        cp   $20
0353: 38 b9        jr   c,$030E
0355: c9           ret
0356: 11 9a 43     ld   de,$439A
0359: 18 c1        jr   $031C
035b: 3a 4f c2     ld   a,($C24F)
035e: ed 44        neg
0360: 47           ld   b,a
0361: 3a 52 c2     ld   a,($C252)
0364: 80           add  a,b
0365: e6 1f        and  $1F
0367: c6 20        add  a,$20
0369: 77           ld   (hl),a
036a: c9           ret
036b: dd 6e 01     ld   l,(ix+$01)
036e: dd 66 02     ld   h,(ix+$02)
0371: 09           add  hl,bc
0372: dd 75 01     ld   (ix+$01),l
0375: dd 74 02     ld   (ix+$02),h
0378: dd 6e 04     ld   l,(ix+$04)
037b: dd 66 05     ld   h,(ix+$05)
037e: 19           add  hl,de
037f: dd 75 04     ld   (ix+$04),l
0382: dd 74 05     ld   (ix+$05),h
0385: c9           ret
0386: a6           and  (hl)
0387: ff           rst  $38
0388: 5a           ld   e,d
0389: 00           nop
038a: 8a           adc  a,d
038b: ff           rst  $38
038c: 31 00 80     ld   sp,$8000
038f: ff           rst  $38
0390: 00           nop
0391: 00           nop
0392: 8a           adc  a,d
0393: ff           rst  $38
0394: cf           rst  $08
0395: ff           rst  $38
0396: a6           and  (hl)
0397: ff           rst  $38
0398: a6           and  (hl)
0399: ff           rst  $38
039a: a6           and  (hl)
039b: ff           rst  $38
039c: a6           and  (hl)
039d: ff           rst  $38
039e: 8a           adc  a,d
039f: ff           rst  $38
03a0: cf           rst  $08
03a1: ff           rst  $38
03a2: 80           add  a,b
03a3: ff           rst  $38
03a4: 00           nop
03a5: 00           nop
03a6: 8a           adc  a,d
03a7: ff           rst  $38
03a8: 31 00 a6     ld   sp,$A600
03ab: ff           rst  $38
03ac: 5a           ld   e,d
03ad: 00           nop
03ae: 3a 53 c2     ld   a,($C253)
03b1: 47           ld   b,a
03b2: e6 30        and  $30
03b4: 20 0e        jr   nz,$03C4
03b6: 11 00 03     ld   de,$0300
03b9: cd 93 03     call $0393
03bc: 3e 06        ld   a,$06
03be: cd 15 08     call $0815
03c1: c3 88 3e     jp   $3E88
03c4: 3e 20        ld   a,$20
03c6: cb 68        bit  5,b
03c8: 20 01        jr   nz,$03CB
03ca: 0f           rrca
03cb: a8           xor  b
03cc: 32 53 c2     ld   ($C253),a
03cf: e6 30        and  $30
03d1: 32 6a c2     ld   ($C26A),a
03d4: 21 21 c2     ld   hl,$C221
03d7: 34           inc  (hl)
03d8: 3e 07        ld   a,$07
03da: cd 15 08     call $0815
03dd: c3 88 3e     jp   $3E88
03e0: 3a 2f c2     ld   a,($C22F)
03e3: e6 0f        and  $0F
03e5: 3a 3d c0     ld   a,($C03D)
03e8: c2 cf 04     jp   nz,$04CF
03eb: 3a 44 c2     ld   a,($C244)
03ee: e6 08        and  $08
03f0: 3a 3d c0     ld   a,($C03D)
03f3: c2 cf 04     jp   nz,$04CF
03f6: af           xor  a
03f7: 32 2f c2     ld   ($C22F),a
03fa: dd 36 00 9d  ld   (ix+$00),$9D
03fe: dd 36 01 00  ld   (ix+$01),$00
0402: dd 36 02 3e  ld   (ix+$02),$3E
0406: dd 36 03 48  ld   (ix+$03),$48
040a: dd cb 06 fe  set  7,(ix+$06)
040e: dd 36 0b 04  ld   (ix+$0b),$04
0412: dd 36 0c 04  ld   (ix+$0c),$04
0416: dd 36 0d 04  ld   (ix+$0d),$04
041a: dd 36 0e 04  ld   (ix+$0e),$04
041e: dd 36 17 00  ld   (ix+$17),$00
0422: dd 36 1c ff  ld   (ix+$1c),$FF
0426: dd 36 1d 00  ld   (ix+$1d),$00
042a: dd 36 1e 10  ld   (ix+$1e),$10
042e: dd 22 3f c0  ld   ($C03F),ix
0432: c3 02 04     jp   $0402
0435: cd e2 2a     call $2AE2
0438: dd 6e 04     ld   l,(ix+$04)
043b: dd 66 05     ld   h,(ix+$05)
043e: 11 80 ff     ld   de,$FF80
0441: 19           add  hl,de
0442: dd 75 04     ld   (ix+$04),l
0445: dd 74 05     ld   (ix+$05),h
0448: 7c           ld   a,h
0449: fe fc        cp   $FC
044b: c2 02 04     jp   nz,$0402
044e: cd 62 04     call $0462
0451: dd 36 06 00  ld   (ix+$06),$00
0455: 3a 3d c0     ld   a,($C03D)
0458: cd cf 04     call $04CF
045b: 3a 2f c2     ld   a,($C22F)
045e: fe 03        cp   $03
0460: c0           ret  nz
0461: 21 2a c2     ld   hl,$C22A
0464: 7e           ld   a,(hl)
0465: fe 05        cp   $05
0467: d0           ret  nc
0468: 34           inc  (hl)
0469: 3e 05        ld   a,$05
046b: cd 15 08     call $0815
046e: c3 f5 04     jp   $04F5
0471: dd 22 3f c0  ld   ($C03F),ix
0475: af           xor  a
0476: dd 77 01     ld   (ix+$01),a
0479: dd 36 02 94  ld   (ix+$02),$94
047d: dd 77 04     ld   (ix+$04),a
0480: dd 36 06 80  ld   (ix+$06),$80
0484: dd 77 0a     ld   (ix+$0a),a
0487: 3e 04        ld   a,$04
0489: dd 77 0b     ld   (ix+$0b),a
048c: dd 77 0c     ld   (ix+$0c),a
048f: dd 77 0d     ld   (ix+$0d),a
0492: dd 77 0e     ld   (ix+$0e),a
0495: dd 36 1c ff  ld   (ix+$1c),$FF
0499: dd 36 1d 10  ld   (ix+$1d),$10
049d: dd 36 1e 00  ld   (ix+$1e),$00
04a1: c3 9b 33     jp   $339B
04a4: dd 2a 3f c0  ld   ix,($C03F)
04a8: cd 9b 33     call $339B
04ab: dd 7e 02     ld   a,(ix+$02)
04ae: c6 08        add  a,$08
04b0: fe f8        cp   $F8
04b2: d2 88 3e     jp   nc,$3E88
04b5: dd cb 06 76  bit  6,(ix+$06)
04b9: dd 7e 0a     ld   a,(ix+$0a)
04bc: 20 2a        jr   nz,$04E8
04be: 3c           inc  a
04bf: fe c0        cp   $C0
04c1: 38 01        jr   c,$04C4
04c3: af           xor  a
04c4: dd 77 0a     ld   (ix+$0a),a
04c7: 4f           ld   c,a
04c8: 21 24 45     ld   hl,$4524
04cb: e6 c0        and  $C0
04cd: 07           rlca
04ce: 07           rlca
04cf: 07           rlca
04d0: 07           rlca
04d1: 5f           ld   e,a
04d2: 16 00        ld   d,$00
04d4: 19           add  hl,de
04d5: 79           ld   a,c
04d6: e6 08        and  $08
04d8: 0f           rrca
04d9: 0f           rrca
04da: 5f           ld   e,a
04db: 19           add  hl,de
04dc: 7e           ld   a,(hl)
04dd: 23           inc  hl
04de: dd 77 00     ld   (ix+$00),a
04e1: 7e           ld   a,(hl)
04e2: dd 77 03     ld   (ix+$03),a
04e5: c3 02 04     jp   $0402
04e8: f5           push af
04e9: 3a 3d c0     ld   a,($C03D)
04ec: cd cf 04     call $04CF
04ef: f1           pop  af
04f0: 07           rlca
04f1: 38 1a        jr   c,$050D
04f3: 07           rlca
04f4: 38 0d        jr   c,$0503
04f6: 3e 03        ld   a,$03
04f8: 01 01 00     ld   bc,$0001
04fb: cd a9 04     call $04A9
04fe: dc 1e 45     call c,$451E
0501: 18 12        jr   $0515
0503: 3e 03        ld   a,$03
0505: cd a6 04     call $04A6
0508: dc 1e 45     call c,$451E
050b: 18 08        jr   $0515
050d: 3e 1c        ld   a,$1C
050f: 01 81 3c     ld   bc,$3C81
0512: cd a9 04     call $04A9
0515: dd 36 06 08  ld   (ix+$06),$08
0519: 3e 06        ld   a,$06
051b: c3 15 08     jp   $0815
051e: 11 00 03     ld   de,$0300
0521: c3 93 03     jp   $0393
0524: f8           ret  m
0525: 46           ld   b,(hl)
0526: f9           ld   sp,hl
0527: 46           ld   b,(hl)
0528: fe 42        cp   $42
052a: ff           rst  $38
052b: 42           ld   b,d
052c: fa 48 fb     jp   m,$FB48
052f: 48           ld   c,b
0530: cd 71 44     call $4471
0533: dd 36 09 00  ld   (ix+$09),$00
0537: dd 36 03 4e  ld   (ix+$03),$4E
053b: c9           ret
053c: dd 2a 3f c0  ld   ix,($C03F)
0540: cd 9b 33     call $339B
0543: dd 4e 0a     ld   c,(ix+$0a)
0546: 0c           inc  c
0547: dd 71 0a     ld   (ix+$0a),c
054a: dd 7e 09     ld   a,(ix+$09)
054d: e6 03        and  $03
054f: 28 5d        jr   z,$05AE
0551: dd cb 06 76  bit  6,(ix+$06)
0555: 20 67        jr   nz,$05BE
0557: 3d           dec  a
0558: 20 18        jr   nz,$0572
055a: 79           ld   a,c
055b: fe 0f        cp   $0F
055d: 38 07        jr   c,$0566
055f: dd 34 09     inc  (ix+$09)
0562: dd 36 0a 00  ld   (ix+$0a),$00
0566: e6 0c        and  $0C
0568: 0f           rrca
0569: 0f           rrca
056a: c6 ce        add  a,$CE
056c: dd 77 00     ld   (ix+$00),a
056f: c3 02 04     jp   $0402
0572: 3d           dec  a
0573: 20 14        jr   nz,$0589
0575: 79           ld   a,c
0576: fe 60        cp   $60
0578: 38 07        jr   c,$0581
057a: dd 34 09     inc  (ix+$09)
057d: dd 36 0a 00  ld   (ix+$0a),$00
0581: e6 04        and  $04
0583: 0f           rrca
0584: 0f           rrca
0585: c6 d2        add  a,$D2
0587: 18 e3        jr   $056C
0589: 79           ld   a,c
058a: fe 0f        cp   $0F
058c: 38 16        jr   c,$05A4
058e: dd 7e 02     ld   a,(ix+$02)
0591: fe 40        cp   $40
0593: da 88 3e     jp   c,$3E88
0596: dd cb 06 f6  set  6,(ix+$06)
059a: dd 34 09     inc  (ix+$09)
059d: dd 36 0a 00  ld   (ix+$0a),$00
05a1: c3 62 04     jp   $0462
05a4: e6 0c        and  $0C
05a6: 0f           rrca
05a7: 0f           rrca
05a8: ed 44        neg
05aa: c6 d1        add  a,$D1
05ac: 18 be        jr   $056C
05ae: 79           ld   a,c
05af: fe 40        cp   $40
05b1: d8           ret  c
05b2: dd 34 09     inc  (ix+$09)
05b5: dd 36 0a 00  ld   (ix+$0a),$00
05b9: dd cb 06 b6  res  6,(ix+$06)
05bd: c9           ret
05be: 3a 30 c2     ld   a,($C230)
05c1: 3c           inc  a
05c2: fe 0a        cp   $0A
05c4: 38 0f        jr   c,$05D5
05c6: 21 2a c2     ld   hl,$C22A
05c9: 34           inc  (hl)
05ca: cd f5 04     call $04F5
05cd: 3e 05        ld   a,$05
05cf: cd 15 08     call $0815
05d2: af           xor  a
05d3: 18 07        jr   $05DC
05d5: f5           push af
05d6: 3e 06        ld   a,$06
05d8: cd 15 08     call $0815
05db: f1           pop  af
05dc: 32 30 c2     ld   ($C230),a
05df: 21 4a c2     ld   hl,$C24A
05e2: cb ce        set  1,(hl)
05e4: dd 36 06 08  ld   (ix+$06),$08
05e8: 3a 3d c0     ld   a,($C03D)
05eb: c3 cf 04     jp   $04CF
05ee: 4e           ld   c,(hl)
05ef: 47           ld   b,a
05f0: 53           ld   d,e
05f1: 47           ld   b,a
05f2: 58           ld   e,b
05f3: 47           ld   b,a
05f4: 61           ld   h,c
05f5: 47           ld   b,a
05f6: 75           ld   (hl),l
05f7: 47           ld   b,a
05f8: 81           add  a,c
05f9: 47           ld   b,a
05fa: 8f           adc  a,a
05fb: 47           ld   b,a
05fc: 96           sub  (hl)
05fd: 47           ld   b,a
05fe: a8           xor  b
05ff: 47           ld   b,a
0600: b5           or   l
0601: 47           ld   b,a
0602: c2 47 c4     jp   nz,$C447
0605: 47           ld   b,a
0606: cd 47 d4     call $D447
0609: 47           ld   b,a
060a: db 47        in   a,($47)
060c: e4 47 f7     call po,$F747
060f: 47           ld   b,a
0610: 02           ld   (bc),a
0611: 48           ld   c,b
0612: 11 48 1f     ld   de,$1F48
0615: 48           ld   c,b
0616: 26 48        ld   h,$48
0618: 2f           cpl
0619: 48           ld   c,b
061a: 44           ld   b,h
061b: 48           ld   c,b
061c: 5b           ld   e,e
061d: 48           ld   c,b
061e: 6e           ld   l,(hl)
061f: 48           ld   c,b
0620: 81           add  a,c
0621: 48           ld   c,b
0622: 8d           adc  a,l
0623: 48           ld   c,b
0624: 96           sub  (hl)
0625: 48           ld   c,b
0626: a2           and  d
0627: 48           ld   c,b
0628: ab           xor  e
0629: 48           ld   c,b
062a: b4           or   h
062b: 48           ld   c,b
062c: bb           cp   e
062d: 48           ld   c,b
062e: c6 48        add  a,$48
0630: dd           db   $dd
0631: 48           ld   c,b
0632: f4 48 fd     call p,$FD48
0635: 48           ld   c,b
0636: 04           inc  b
0637: 49           ld   c,c
0638: 09           add  hl,bc
0639: 49           ld   c,c
063a: 0e 49        ld   c,$49
063c: 10 49        djnz $0687
063e: 15           dec  d
063f: 49           ld   c,c
0640: 17           rla
0641: 49           ld   c,c
0642: 1c           inc  e
0643: 49           ld   c,c
0644: 23           inc  hl
0645: 49           ld   c,c
0646: 2a 49 33     ld   hl,($3349)
0649: 49           ld   c,c
064a: 3a 49 41     ld   a,($4149)
064d: 49           ld   c,c
064e: 4e           ld   c,(hl)
064f: 49           ld   c,c
0650: 59           ld   e,c
0651: 49           ld   c,c
0652: 5e           ld   e,(hl)
0653: 49           ld   c,c
0654: 67           ld   h,a
0655: 49           ld   c,c
0656: 6e           ld   l,(hl)
0657: 49           ld   c,c
0658: 75           ld   (hl),l
0659: 49           ld   c,c
065a: 7c           ld   a,h
065b: 49           ld   c,c
065c: 83           add  a,e
065d: 49           ld   c,c
065e: 8a           adc  a,d
065f: 49           ld   c,c
0660: 91           sub  c
0661: 49           ld   c,c
0662: 98           sbc  a,b
0663: 49           ld   c,c
0664: 9f           sbc  a,a
0665: 49           ld   c,c
0666: a6           and  (hl)
0667: 49           ld   c,c
0668: ad           xor  l
0669: 49           ld   c,c
066a: b4           or   h
066b: 49           ld   c,c
066c: bf           cp   a
066d: 49           ld   c,c
066e: c8           ret  z
066f: 49           ld   c,c
0670: d1           pop  de
0671: 49           ld   c,c
0672: da 49 e1     jp   c,$E149
0675: 49           ld   c,c
0676: e8           ret  pe
0677: 49           ld   c,c
0678: ef           rst  $28
0679: 49           ld   c,c
067a: fa 49 01     jp   m,$0149
067d: 4a           ld   c,d
067e: 08           ex   af,af'
067f: 4a           ld   c,d
0680: 0f           rrca
0681: 4a           ld   c,d
0682: 16 4a        ld   d,$4A
0684: 1f           rra
0685: 4a           ld   c,d
0686: 28 4a        jr   z,$06D2
0688: 33           inc  sp
0689: 4a           ld   c,d
068a: 38 4a        jr   c,$06D6
068c: 3d           dec  a
068d: 4a           ld   c,d
068e: 3f           ccf
068f: 4a           ld   c,d
0690: 43           ld   b,e
0691: 4a           ld   c,d
0692: 45           ld   b,l
0693: 4a           ld   c,d
0694: 52           ld   d,d
0695: 4a           ld   c,d
0696: 59           ld   e,c
0697: 4a           ld   c,d
0698: 60           ld   h,b
0699: 4a           ld   c,d
069a: 67           ld   h,a
069b: 4a           ld   c,d
069c: 6e           ld   l,(hl)
069d: 4a           ld   c,d
069e: 79           ld   a,c
069f: 4a           ld   c,d
06a0: 84           add  a,h
06a1: 4a           ld   c,d
06a2: 91           sub  c
06a3: 4a           ld   c,d
06a4: a4           and  h
06a5: 4a           ld   c,d
06a6: b1           or   c
06a7: 4a           ld   c,d
06a8: c4 4a cf     call nz,$CF4A
06ab: 4a           ld   c,d
06ac: de 4a        sbc  a,$4A
06ae: f9           ld   sp,hl
06af: 4a           ld   c,d
06b0: 02           ld   (bc),a
06b1: 4b           ld   c,e
06b2: 07           rlca
06b3: 4b           ld   c,e
06b4: 12           ld   (de),a
06b5: 4b           ld   c,e
06b6: 1d           dec  e
06b7: 4b           ld   c,e
06b8: 28 4b        jr   z,$0705
06ba: 2f           cpl
06bb: 4b           ld   c,e
06bc: 36 4b        ld   (hl),$4B
06be: 3d           dec  a
06bf: 4b           ld   c,e
06c0: 44           ld   b,h
06c1: 4b           ld   c,e
06c2: 53           ld   d,e
06c3: 4b           ld   c,e
06c4: 62           ld   h,d
06c5: 4b           ld   c,e
06c6: 71           ld   (hl),c
06c7: 4b           ld   c,e
06c8: 78           ld   a,b
06c9: 4b           ld   c,e
06ca: 7f           ld   a,a
06cb: 4b           ld   c,e
06cc: 83           add  a,e
06cd: 4b           ld   c,e
06ce: 92           sub  d
06cf: 4b           ld   c,e
06d0: 9e           sbc  a,(hl)
06d1: 4b           ld   c,e
06d2: a5           and  l
06d3: 4b           ld   c,e
06d4: ac           xor  h
06d5: 4b           ld   c,e
06d6: b9           cp   c
06d7: 4b           ld   c,e
06d8: c4 4b cd     call nz,$CD4B
06db: 4b           ld   c,e
06dc: d4 4b df     call nc,$DF4B
06df: 4b           ld   c,e
06e0: e6 4b        and  $4B
06e2: eb           ex   de,hl
06e3: 4b           ld   c,e
06e4: f2 4b fd     jp   p,$FD4B
06e7: 4b           ld   c,e
06e8: 04           inc  b
06e9: 4c           ld   c,h
06ea: 13           inc  de
06eb: 4c           ld   c,h
06ec: 1a           ld   a,(de)
06ed: 4c           ld   c,h
06ee: 1c           inc  e
06ef: 4c           ld   c,h
06f0: 21 4c 26     ld   hl,$264C
06f3: 4c           ld   c,h
06f4: 28 4c        jr   z,$0742
06f6: 2d           dec  l
06f7: 4c           ld   c,h
06f8: 34           inc  (hl)
06f9: 4c           ld   c,h
06fa: 3b           dec  sp
06fb: 4c           ld   c,h
06fc: 40           ld   b,b
06fd: 4c           ld   c,h
06fe: 42           ld   b,d
06ff: 4c           ld   c,h
0700: 47           ld   b,a
0701: 4c           ld   c,h
0702: 4c           ld   c,h
0703: 4c           ld   c,h
0704: 4e           ld   c,(hl)
0705: 4c           ld   c,h
0706: 53           ld   d,e
0707: 4c           ld   c,h
0708: 5a           ld   e,d
0709: 4c           ld   c,h
070a: 61           ld   h,c
070b: 4c           ld   c,h
070c: 68           ld   l,b
070d: 4c           ld   c,h
070e: 6f           ld   l,a
070f: 4c           ld   c,h
0710: 76           halt
0711: 4c           ld   c,h
0712: 7d           ld   a,l
0713: 4c           ld   c,h
0714: 84           add  a,h
0715: 4c           ld   c,h
0716: 8b           adc  a,e
0717: 4c           ld   c,h
0718: 96           sub  (hl)
0719: 4c           ld   c,h
071a: 9d           sbc  a,l
071b: 4c           ld   c,h
071c: a4           and  h
071d: 4c           ld   c,h
071e: ab           xor  e
071f: 4c           ld   c,h
0720: c2 4c d3     jp   nz,$D34C
0723: 4c           ld   c,h
0724: e4 4c f9     call po,$F94C
0727: 4c           ld   c,h
0728: 08           ex   af,af'
0729: 4d           ld   c,l
072a: 0f           rrca
072b: 4d           ld   c,l
072c: 16 4d        ld   d,$4D
072e: 1d           dec  e
072f: 4d           ld   c,l
0730: 24           inc  h
0731: 4d           ld   c,l
0732: 2f           cpl
0733: 4d           ld   c,l
0734: 36 4d        ld   (hl),$4D
0736: 36 4d        ld   (hl),$4D
0738: 36 4d        ld   (hl),$4D
073a: 36 4d        ld   (hl),$4D
073c: 36 4d        ld   (hl),$4D
073e: 36 4d        ld   (hl),$4D
0740: 36 4d        ld   (hl),$4D
0742: 36 4d        ld   (hl),$4D
0744: 36 4d        ld   (hl),$4D
0746: 36 4d        ld   (hl),$4D
0748: 36 4d        ld   (hl),$4D
074a: 36 4d        ld   (hl),$4D
074c: 36 4d        ld   (hl),$4D
074e: 97           sub  a
074f: 10 80        djnz $06D1
0751: 54           ld   d,h
0752: 4d           ld   c,l
0753: 97           sub  a
0754: 10 80        djnz $06D6
0756: 38 4d        jr   c,$07A5
0758: f9           ld   sp,hl
0759: 00           nop
075a: 01 00 01     ld   bc,$0100
075d: 30 80        jr   nc,$06DF
075f: 36 4d        ld   (hl),$4D
0761: 97           sub  a
0762: 08           ex   af,af'
0763: 00           nop
0764: a0           and  b
0765: 21 90 c0     ld   hl,$C090
0768: 3c           inc  a
0769: 4d           ld   c,l
076a: 21 a6 00     ld   hl,$00A6
076d: 10 61        djnz $07D0
076f: bb           cp   e
0770: 21 36 80     ld   hl,$8036
0773: 4d           ld   c,l
0774: 4d           ld   c,l
0775: 4e           ld   c,(hl)
0776: 18 61        jr   $07D9
0778: c7           rst  $00
0779: c0           ret  nz
077a: 46           ld   b,(hl)
077b: 4d           ld   c,l
077c: 61           ld   h,c
077d: 60           ld   h,b
077e: 80           add  a,b
077f: 54           ld   d,h
0780: 4d           ld   c,l
0781: 97           sub  a
0782: 10 41        djnz $07C5
0784: d3 23        out  ($23),a
0786: 00           nop
0787: 21 85 c0     ld   hl,$C085
078a: 8f           adc  a,a
078b: 47           ld   b,a
078c: 80           add  a,b
078d: 3c           inc  a
078e: 4d           ld   c,l
078f: 21 23 03     ld   hl,$0323
0792: 00           nop
0793: 80           add  a,b
0794: 36 4d        ld   (hl),$4D
0796: f9           ld   sp,hl
0797: 00           nop
0798: 01 e7 c0     ld   bc,$C0E7
079b: a8           xor  b
079c: 47           ld   b,a
079d: 22 00 21     ld   ($2100),hl
07a0: 74           ld   (hl),h
07a1: 03           inc  bc
07a2: 00           nop
07a3: 01 00 80     ld   bc,$8000
07a6: 36 4d        ld   (hl),$4D
07a8: 01 1d 63     ld   bc,$631D
07ab: 00           nop
07ac: 61           ld   h,c
07ad: 40           ld   b,b
07ae: 02           ld   (bc),a
07af: 00           nop
07b0: 01 50 80     ld   bc,$8050
07b3: 36 4d        ld   (hl),$4D
07b5: 97           sub  a
07b6: 10 41        djnz $07F9
07b8: 47           ld   b,a
07b9: 62           ld   h,d
07ba: 00           nop
07bb: 61           ld   h,c
07bc: 00           nop
07bd: 61           ld   h,c
07be: 33           inc  sp
07bf: 80           add  a,b
07c0: 41           ld   b,c
07c1: 4d           ld   c,l
07c2: 97           sub  a
07c3: 10 41        djnz $0806
07c5: 57           ld   d,a
07c6: 62           ld   h,d
07c7: 00           nop
07c8: 61           ld   h,c
07c9: 33           inc  sp
07ca: 80           add  a,b
07cb: 41           ld   b,c
07cc: 4d           ld   c,l
07cd: 97           sub  a
07ce: 10 41        djnz $0811
07d0: 95           sub  l
07d1: 80           add  a,b
07d2: c4 47 97     call nz,$9747
07d5: 10 00        djnz $07D7
07d7: 00           nop
07d8: 80           add  a,b
07d9: 38 4d        jr   c,$0828
07db: f9           ld   sp,hl
07dc: 00           nop
07dd: 01 00 01     ld   bc,$0100
07e0: 00           nop
07e1: 80           add  a,b
07e2: 54           ld   d,h
07e3: 4d           ld   c,l
07e4: f9           ld   sp,hl
07e5: 00           nop
07e6: 01 00 01     ld   bc,$0100
07e9: 0b           dec  bc
07ea: 73           ld   (hl),e
07eb: 00           nop
07ec: 71           ld   (hl),c
07ed: 44           ld   b,h
07ee: 02           ld   (bc),a
07ef: 00           nop
07f0: 01 bb 00     ld   bc,$00BB
07f3: 00           nop
07f4: 80           add  a,b
07f5: 38 4d        jr   c,$0844
07f7: 97           sub  a
07f8: 10 41        djnz $083B
07fa: 29           add  hl,hl
07fb: 00           nop
07fc: 00           nop
07fd: 01 e3 80     ld   bc,$80E3
0800: 38 4d        jr   c,$084F
0802: 97           sub  a
0803: 10 41        djnz $0846
0805: 1b           dec  de
0806: 23           inc  hl
0807: 00           nop
0808: 21 36 42     ld   hl,$4236
080b: 00           nop
080c: 41           ld   b,c
080d: 29           add  hl,hl
080e: 80           add  a,b
080f: 54           ld   d,h
0810: 4d           ld   c,l
0811: 97           sub  a
0812: 10 00        djnz $0814
0814: 00           nop
0815: 00           nop
0816: 00           nop
0817: 01 43 c0     ld   bc,$C043
081a: 38 4d        jr   c,$0869
081c: 80           add  a,b
081d: 54           ld   d,h
081e: 4d           ld   c,l
081f: 97           sub  a
0820: 10 41        djnz $0863
0822: 6a           ld   l,d
0823: 80           add  a,b
0824: 54           ld   d,h
0825: 4d           ld   c,l
0826: 97           sub  a
0827: 08           ex   af,af'
0828: 00           nop
0829: 20 21        jr   nz,$084C
082b: 5e           ld   e,(hl)
082c: 80           add  a,b
082d: 54           ld   d,h
082e: 4d           ld   c,l
082f: 97           sub  a
0830: 00           nop
0831: 00           nop
0832: 00           nop
0833: 01 4c 73     ld   bc,$734C
0836: 00           nop
0837: 71           ld   (hl),c
0838: 6a           ld   l,d
0839: 02           ld   (bc),a
083a: 00           nop
083b: 01 5e 63     ld   bc,$635E
083e: 00           nop
083f: 61           ld   h,c
0840: 50           ld   d,b
0841: 80           add  a,b
0842: 54           ld   d,h
0843: 4d           ld   c,l
0844: 5e           ld   e,(hl)
0845: 08           ex   af,af'
0846: 21 c4 03     ld   hl,$03C4
0849: 00           nop
084a: 01 86 73     ld   bc,$7386
084d: 00           nop
084e: 71           ld   (hl),c
084f: 6a           ld   l,d
0850: 02           ld   (bc),a
0851: 00           nop
0852: 01 50 63     ld   bc,$6350
0855: 00           nop
0856: 61           ld   h,c
0857: 18 80        jr   $07D9
0859: 54           ld   d,h
085a: 4d           ld   c,l
085b: 4e           ld   c,(hl)
085c: 08           ex   af,af'
085d: 21 c4 03     ld   hl,$03C4
0860: 00           nop
0861: 01 86 73     ld   bc,$7386
0864: 00           nop
0865: 71           ld   (hl),c
0866: 6a           ld   l,d
0867: 02           ld   (bc),a
0868: 00           nop
0869: 01 28 80     ld   bc,$8028
086c: 54           ld   d,h
086d: 4d           ld   c,l
086e: 3e 08        ld   a,$08
0870: 21 c4 03     ld   hl,$03C4
0873: 00           nop
0874: 01 86 73     ld   bc,$7386
0877: 00           nop
0878: 71           ld   (hl),c
0879: 58           ld   e,b
087a: 31 50 71     ld   sp,$7150
087d: 58           ld   e,b
087e: 80           add  a,b
087f: 54           ld   d,h
0880: 4d           ld   c,l
0881: 97           sub  a
0882: 18 c0        jr   $0844
0884: 41           ld   b,c
0885: 4d           ld   c,l
0886: 00           nop
0887: 60           ld   h,b
0888: 21 86 80     ld   hl,$8086
088b: 54           ld   d,h
088c: 4d           ld   c,l
088d: 97           sub  a
088e: 10 00        djnz $0890
0890: 30 41        jr   nc,$08D3
0892: 78           ld   a,b
0893: 80           add  a,b
0894: 54           ld   d,h
0895: 4d           ld   c,l
0896: 97           sub  a
0897: 08           ex   af,af'
0898: 00           nop
0899: 70           ld   (hl),b
089a: 21 a4 c0     ld   hl,$C0A4
089d: 3c           inc  a
089e: 4d           ld   c,l
089f: 80           add  a,b
08a0: 54           ld   d,h
08a1: 4d           ld   c,l
08a2: 97           sub  a
08a3: 08           ex   af,af'
08a4: 00           nop
08a5: 30 21        jr   nc,$08C8
08a7: 20 80        jr   nz,$0829
08a9: 3c           inc  a
08aa: 4d           ld   c,l
08ab: 97           sub  a
08ac: 08           ex   af,af'
08ad: 00           nop
08ae: 58           ld   e,b
08af: 21 60 80     ld   hl,$8060
08b2: 3c           inc  a
08b3: 4d           ld   c,l
08b4: 58           ld   e,b
08b5: 08           ex   af,af'
08b6: 21 83 80     ld   hl,$8083
08b9: 54           ld   d,h
08ba: 4d           ld   c,l
08bb: 2e 08        ld   l,$08
08bd: 21 c4 03     ld   hl,$03C4
08c0: 00           nop
08c1: 01 60 80     ld   bc,$8060
08c4: 54           ld   d,h
08c5: 4d           ld   c,l
08c6: f9           ld   sp,hl
08c7: 00           nop
08c8: 01 00 01     ld   bc,$0100
08cb: 0b           dec  bc
08cc: 73           ld   (hl),e
08cd: 00           nop
08ce: 71           ld   (hl),c
08cf: 86           add  a,(hl)
08d0: 02           ld   (bc),a
08d1: 00           nop
08d2: 01 55 22     ld   bc,$2255
08d5: 00           nop
08d6: 21 ca 42     ld   hl,$42CA
08d9: 00           nop
08da: 80           add  a,b
08db: 38 4d        jr   c,$092A
08dd: f9           ld   sp,hl
08de: 00           nop
08df: 01 00 01     ld   bc,$0100
08e2: 0b           dec  bc
08e3: 73           ld   (hl),e
08e4: 00           nop
08e5: 71           ld   (hl),c
08e6: c8           ret  z
08e7: 02           ld   (bc),a
08e8: 00           nop
08e9: 01 20 22     ld   bc,$2220
08ec: 00           nop
08ed: 21 f0 03     ld   hl,$03F0
08f0: 00           nop
08f1: 80           add  a,b
08f2: 36 4d        ld   (hl),$4D
08f4: f9           ld   sp,hl
08f5: 00           nop
08f6: 01 00 01     ld   bc,$0100
08f9: 00           nop
08fa: 80           add  a,b
08fb: 54           ld   d,h
08fc: 4d           ld   c,l
08fd: 97           sub  a
08fe: 10 41        djnz $0941
0900: 6a           ld   l,d
0901: 80           add  a,b
0902: 54           ld   d,h
0903: 4d           ld   c,l
0904: 97           sub  a
0905: 08           ex   af,af'
0906: 80           add  a,b
0907: 10 49        djnz $0952
0909: 84           add  a,h
090a: 18 80        jr   $088C
090c: 17           rla
090d: 49           ld   c,c
090e: 70           ld   (hl),b
090f: 08           ex   af,af'
0910: 21 c8 80     ld   hl,$80C8
0913: 3c           inc  a
0914: 4d           ld   c,l
0915: 5c           ld   e,h
0916: 18 61        jr   $0979
0918: c8           ret  z
0919: 80           add  a,b
091a: 41           ld   b,c
091b: 4d           ld   c,l
091c: 48           ld   c,b
091d: 08           ex   af,af'
091e: 21 ae 80     ld   hl,$80AE
0921: 54           ld   d,h
0922: 4d           ld   c,l
0923: 34           inc  (hl)
0924: 18 61        jr   $0987
0926: ae           xor  (hl)
0927: 80           add  a,b
0928: 54           ld   d,h
0929: 4d           ld   c,l
092a: 97           sub  a
092b: 18 61        jr   $098E
092d: 00           nop
092e: 61           ld   h,c
092f: 5b           ld   e,e
0930: 80           add  a,b
0931: 54           ld   d,h
0932: 4d           ld   c,l
0933: 97           sub  a
0934: 08           ex   af,af'
0935: 21 93 80     ld   hl,$8093
0938: 54           ld   d,h
0939: 4d           ld   c,l
093a: 97           sub  a
093b: 18 61        jr   $099E
093d: 93           sub  e
093e: 80           add  a,b
093f: 54           ld   d,h
0940: 4d           ld   c,l
0941: 7f           ld   a,a
0942: 18 61        jr   $09A5
0944: 00           nop
0945: 61           ld   h,c
0946: 26 02        ld   h,$02
0948: 00           nop
0949: 01 78 80     ld   bc,$8078
094c: 54           ld   d,h
094d: 4d           ld   c,l
094e: 97           sub  a
094f: 14           inc  d
0950: 51           ld   d,c
0951: 11 43 00     ld   de,$0043
0954: 41           ld   b,c
0955: 43           ld   b,e
0956: 80           add  a,b
0957: 54           ld   d,h
0958: 4d           ld   c,l
0959: 97           sub  a
095a: 08           ex   af,af'
095b: 80           add  a,b
095c: 54           ld   d,h
095d: 4d           ld   c,l
095e: 97           sub  a
095f: 08           ex   af,af'
0960: 00           nop
0961: 40           ld   b,b
0962: 21 86 80     ld   hl,$8086
0965: 54           ld   d,h
0966: 4d           ld   c,l
0967: 48           ld   c,b
0968: 08           ex   af,af'
0969: 21 bb 80     ld   hl,$80BB
096c: 54           ld   d,h
096d: 4d           ld   c,l
096e: 38 08        jr   c,$0978
0970: 21 78 80     ld   hl,$8078
0973: 54           ld   d,h
0974: 4d           ld   c,l
0975: 97           sub  a
0976: 0c           inc  c
0977: 31 44 80     ld   sp,$8044
097a: 54           ld   d,h
097b: 4d           ld   c,l
097c: 97           sub  a
097d: 14           inc  d
097e: 51           ld   d,c
097f: 44           ld   b,h
0980: 80           add  a,b
0981: 54           ld   d,h
0982: 4d           ld   c,l
0983: 48           ld   c,b
0984: 18 61        jr   $09E7
0986: 93           sub  e
0987: 80           add  a,b
0988: 54           ld   d,h
0989: 4d           ld   c,l
098a: 28 04        jr   z,$0990
098c: 11 d9 80     ld   de,$80D9
098f: 54           ld   d,h
0990: 4d           ld   c,l
0991: 38 04        jr   c,$0997
0993: 11 d9 80     ld   de,$80D9
0996: 54           ld   d,h
0997: 4d           ld   c,l
0998: 28 1c        jr   z,$09B6
099a: 71           ld   (hl),c
099b: d9           exx
099c: 80           add  a,b
099d: 54           ld   d,h
099e: 4d           ld   c,l
099f: 38 1c        jr   c,$09BD
09a1: 71           ld   (hl),c
09a2: d9           exx
09a3: 80           add  a,b
09a4: 54           ld   d,h
09a5: 4d           ld   c,l
09a6: 70           ld   (hl),b
09a7: 08           ex   af,af'
09a8: 21 29 80     ld   hl,$8029
09ab: 54           ld   d,h
09ac: 4d           ld   c,l
09ad: 70           ld   (hl),b
09ae: 18 61        jr   $0A11
09b0: 29           add  hl,hl
09b1: 80           add  a,b
09b2: 54           ld   d,h
09b3: 4d           ld   c,l
09b4: 6b           ld   l,e
09b5: 18 61        jr   $0A18
09b7: 5e           ld   e,(hl)
09b8: 02           ld   (bc),a
09b9: 00           nop
09ba: 01 78 80     ld   bc,$8078
09bd: 54           ld   d,h
09be: 4d           ld   c,l
09bf: 57           ld   d,a
09c0: 18 61        jr   $0A23
09c2: 00           nop
09c3: 61           ld   h,c
09c4: 18 80        jr   $0946
09c6: 54           ld   d,h
09c7: 4d           ld   c,l
09c8: 97           sub  a
09c9: 08           ex   af,af'
09ca: 21 00 21     ld   hl,$2100
09cd: 5b           ld   e,e
09ce: 80           add  a,b
09cf: 54           ld   d,h
09d0: 4d           ld   c,l
09d1: 73           ld   (hl),e
09d2: 18 61        jr   $0A35
09d4: 00           nop
09d5: 61           ld   h,c
09d6: 18 80        jr   $0958
09d8: 54           ld   d,h
09d9: 4d           ld   c,l
09da: 43           ld   b,e
09db: 08           ex   af,af'
09dc: 21 51 80     ld   hl,$8051
09df: 54           ld   d,h
09e0: 4d           ld   c,l
09e1: 43           ld   b,e
09e2: 18 61        jr   $0A45
09e4: 51           ld   d,c
09e5: 80           add  a,b
09e6: 54           ld   d,h
09e7: 4d           ld   c,l
09e8: 5c           ld   e,h
09e9: 18 61        jr   $0A4C
09eb: c8           ret  z
09ec: 80           add  a,b
09ed: 54           ld   d,h
09ee: 4d           ld   c,l
09ef: 4c           ld   c,h
09f0: 18 61        jr   $0A53
09f2: 5e           ld   e,(hl)
09f3: 43           ld   b,e
09f4: 00           nop
09f5: 41           ld   b,c
09f6: 5e           ld   e,(hl)
09f7: 80           add  a,b
09f8: 54           ld   d,h
09f9: 4d           ld   c,l
09fa: 3c           inc  a
09fb: 18 61        jr   $0A5E
09fd: 86           add  a,(hl)
09fe: 80           add  a,b
09ff: 54           ld   d,h
0a00: 4d           ld   c,l
0a01: 2c           inc  l
0a02: 18 61        jr   $0A65
0a04: 43           ld   b,e
0a05: 80           add  a,b
0a06: 54           ld   d,h
0a07: 4d           ld   c,l
0a08: 3c           inc  a
0a09: 08           ex   af,af'
0a0a: 21 36 80     ld   hl,$8036
0a0d: 54           ld   d,h
0a0e: 4d           ld   c,l
0a0f: 97           sub  a
0a10: 00           nop
0a11: 00           nop
0a12: c0           ret  nz
0a13: 80           add  a,b
0a14: 45           ld   b,l
0a15: 4a           ld   c,d
0a16: 97           sub  a
0a17: 18 00        jr   $0A19
0a19: c0           ret  nz
0a1a: 61           ld   h,c
0a1b: 5e           ld   e,(hl)
0a1c: 80           add  a,b
0a1d: 43           ld   b,e
0a1e: 4a           ld   c,d
0a1f: 97           sub  a
0a20: 18 00        jr   $0A22
0a22: c0           ret  nz
0a23: 61           ld   h,c
0a24: f0           ret  p
0a25: 80           add  a,b
0a26: 43           ld   b,e
0a27: 4a           ld   c,d
0a28: 97           sub  a
0a29: 18 00        jr   $0A2B
0a2b: c0           ret  nz
0a2c: 61           ld   h,c
0a2d: 00           nop
0a2e: 61           ld   h,c
0a2f: 4e           ld   c,(hl)
0a30: 80           add  a,b
0a31: 43           ld   b,e
0a32: 4a           ld   c,d
0a33: 68           ld   l,b
0a34: 18 80        jr   $09B6
0a36: 3f           ccf
0a37: 4a           ld   c,d
0a38: 58           ld   e,b
0a39: 18 80        jr   $09BB
0a3b: 3f           ccf
0a3c: 4a           ld   c,d
0a3d: 48           ld   c,b
0a3e: 18 61        jr   $0AA1
0a40: 00           nop
0a41: 61           ld   h,c
0a42: 6c           ld   l,h
0a43: 02           ld   (bc),a
0a44: 00           nop
0a45: 01 c8 12     ld   bc,$12C8
0a48: 00           nop
0a49: 11 76 22     ld   de,$2276
0a4c: 00           nop
0a4d: 21 f0 80     ld   hl,$80F0
0a50: 3c           inc  a
0a51: 4d           ld   c,l
0a52: 97           sub  a
0a53: 08           ex   af,af'
0a54: 21 43 80     ld   hl,$8043
0a57: 3c           inc  a
0a58: 4d           ld   c,l
0a59: 64           ld   h,h
0a5a: 08           ex   af,af'
0a5b: 21 a0 80     ld   hl,$80A0
0a5e: 54           ld   d,h
0a5f: 4d           ld   c,l
0a60: 54           ld   d,h
0a61: 08           ex   af,af'
0a62: 21 5e 80     ld   hl,$805E
0a65: 54           ld   d,h
0a66: 4d           ld   c,l
0a67: 64           ld   h,h
0a68: 18 61        jr   $0ACB
0a6a: 5e           ld   e,(hl)
0a6b: 80           add  a,b
0a6c: 54           ld   d,h
0a6d: 4d           ld   c,l
0a6e: 97           sub  a
0a6f: 10 41        djnz $0AB2
0a71: 93           sub  e
0a72: 23           inc  hl
0a73: 00           nop
0a74: 21 36 80     ld   hl,$8036
0a77: 54           ld   d,h
0a78: 4d           ld   c,l
0a79: 97           sub  a
0a7a: 10 41        djnz $0ABD
0a7c: 93           sub  e
0a7d: 62           ld   h,d
0a7e: 00           nop
0a7f: 61           ld   h,c
0a80: 36 80        ld   (hl),$80
0a82: 54           ld   d,h
0a83: 4d           ld   c,l
0a84: 34           inc  (hl)
0a85: 08           ex   af,af'
0a86: 21 6a 03     ld   hl,$036A
0a89: 00           nop
0a8a: 01 00 01     ld   bc,$0100
0a8d: 83           add  a,e
0a8e: 80           add  a,b
0a8f: 54           ld   d,h
0a90: 4d           ld   c,l
0a91: 34           inc  (hl)
0a92: 18 61        jr   $0AF5
0a94: 38 02        jr   c,$0A98
0a96: 00           nop
0a97: 01 b0 73     ld   bc,$73B0
0a9a: 00           nop
0a9b: 71           ld   (hl),c
0a9c: 90           sub  b
0a9d: 02           ld   (bc),a
0a9e: 00           nop
0a9f: 01 6a 80     ld   bc,$806A
0aa2: 54           ld   d,h
0aa3: 4d           ld   c,l
0aa4: 24           inc  h
0aa5: 08           ex   af,af'
0aa6: 21 6a 03     ld   hl,$036A
0aa9: 00           nop
0aaa: 01 00 01     ld   bc,$0100
0aad: 40           ld   b,b
0aae: 80           add  a,b
0aaf: 54           ld   d,h
0ab0: 4d           ld   c,l
0ab1: 24           inc  h
0ab2: 18 61        jr   $0B15
0ab4: 38 02        jr   c,$0AB8
0ab6: 00           nop
0ab7: 01 b0 73     ld   bc,$73B0
0aba: 00           nop
0abb: 71           ld   (hl),c
0abc: 90           sub  b
0abd: 02           ld   (bc),a
0abe: 00           nop
0abf: 01 29 80     ld   bc,$8029
0ac2: 54           ld   d,h
0ac3: 4d           ld   c,l
0ac4: 14           inc  d
0ac5: 08           ex   af,af'
0ac6: 21 6a 03     ld   hl,$036A
0ac9: 00           nop
0aca: 01 00 80     ld   bc,$8000
0acd: 54           ld   d,h
0ace: 4d           ld   c,l
0acf: 14           inc  d
0ad0: 18 61        jr   $0B33
0ad2: 38 02        jr   c,$0AD6
0ad4: 00           nop
0ad5: 01 b0 73     ld   bc,$73B0
0ad8: 00           nop
0ad9: 71           ld   (hl),c
0ada: 54           ld   d,h
0adb: 80           add  a,b
0adc: 54           ld   d,h
0add: 4d           ld   c,l
0ade: f9           ld   sp,hl
0adf: 00           nop
0ae0: 01 93 63     ld   bc,$6393
0ae3: 00           nop
0ae4: 61           ld   h,c
0ae5: 51           ld   d,c
0ae6: 72           ld   (hl),d
0ae7: 00           nop
0ae8: 71           ld   (hl),c
0ae9: 76           halt
0aea: 02           ld   (bc),a
0aeb: 00           nop
0aec: 01 f8 12     ld   bc,$12F8
0aef: 00           nop
0af0: 11 65 22     ld   de,$2265
0af3: 00           nop
0af4: 21 d6 80     ld   hl,$80D6
0af7: 3c           inc  a
0af8: 4d           ld   c,l
0af9: 97           sub  a
0afa: 08           ex   af,af'
0afb: 00           nop
0afc: 10 21        djnz $0B1F
0afe: 90           sub  b
0aff: 80           add  a,b
0b00: 54           ld   d,h
0b01: 4d           ld   c,l
0b02: 97           sub  a
0b03: 0c           inc  c
0b04: 80           add  a,b
0b05: 54           ld   d,h
0b06: 4d           ld   c,l
0b07: 97           sub  a
0b08: 10 41        djnz $0B4B
0b0a: 5e           ld   e,(hl)
0b0b: 23           inc  hl
0b0c: 00           nop
0b0d: 21 c8 80     ld   hl,$80C8
0b10: 54           ld   d,h
0b11: 4d           ld   c,l
0b12: 97           sub  a
0b13: 10 41        djnz $0B56
0b15: 93           sub  e
0b16: 23           inc  hl
0b17: 00           nop
0b18: 21 86 80     ld   hl,$8086
0b1b: 54           ld   d,h
0b1c: 4d           ld   c,l
0b1d: 97           sub  a
0b1e: 10 41        djnz $0B61
0b20: c8           ret  z
0b21: 23           inc  hl
0b22: 00           nop
0b23: 21 43 80     ld   hl,$8043
0b26: 54           ld   d,h
0b27: 4d           ld   c,l
0b28: 97           sub  a
0b29: 10 41        djnz $0B6C
0b2b: a0           and  b
0b2c: 80           add  a,b
0b2d: 54           ld   d,h
0b2e: 4d           ld   c,l
0b2f: 68           ld   l,b
0b30: 18 61        jr   $0B93
0b32: f0           ret  p
0b33: 80           add  a,b
0b34: 54           ld   d,h
0b35: 4d           ld   c,l
0b36: 58           ld   e,b
0b37: 18 61        jr   $0B9A
0b39: ae           xor  (hl)
0b3a: 80           add  a,b
0b3b: 54           ld   d,h
0b3c: 4d           ld   c,l
0b3d: 48           ld   c,b
0b3e: 18 61        jr   $0BA1
0b40: 6a           ld   l,d
0b41: 80           add  a,b
0b42: 54           ld   d,h
0b43: 4d           ld   c,l
0b44: 68           ld   l,b
0b45: 08           ex   af,af'
0b46: 21 36 32     ld   hl,$3236
0b49: 00           nop
0b4a: 31 65 23     ld   sp,$2365
0b4d: 00           nop
0b4e: 21 f0 80     ld   hl,$80F0
0b51: 54           ld   d,h
0b52: 4d           ld   c,l
0b53: 58           ld   e,b
0b54: 08           ex   af,af'
0b55: 21 36 32     ld   hl,$3236
0b58: 00           nop
0b59: 31 65 23     ld   sp,$2365
0b5c: 00           nop
0b5d: 21 ae 80     ld   hl,$80AE
0b60: 54           ld   d,h
0b61: 4d           ld   c,l
0b62: 48           ld   c,b
0b63: 08           ex   af,af'
0b64: 21 36 32     ld   hl,$3236
0b67: 00           nop
0b68: 31 65 23     ld   sp,$2365
0b6b: 00           nop
0b6c: 21 6a 80     ld   hl,$806A
0b6f: 54           ld   d,h
0b70: 4d           ld   c,l
0b71: 68           ld   l,b
0b72: 18 61        jr   $0BD5
0b74: bb           cp   e
0b75: 80           add  a,b
0b76: 54           ld   d,h
0b77: 4d           ld   c,l
0b78: 97           sub  a
0b79: 10 41        djnz $0BBC
0b7b: 4e           ld   c,(hl)
0b7c: 80           add  a,b
0b7d: 83           add  a,e
0b7e: 4b           ld   c,e
0b7f: 97           sub  a
0b80: 10 41        djnz $0BC3
0b82: 82           add  a,d
0b83: 52           ld   d,d
0b84: 00           nop
0b85: 51           ld   d,c
0b86: 22 43 00     ld   ($0043),hl
0b89: 41           ld   b,c
0b8a: 34           inc  (hl)
0b8b: 52           ld   d,d
0b8c: 00           nop
0b8d: 51           ld   d,c
0b8e: 44           ld   b,h
0b8f: 80           add  a,b
0b90: 41           ld   b,c
0b91: 4d           ld   c,l
0b92: 30 08        jr   nc,$0B9C
0b94: 21 78 03     ld   hl,$0378
0b97: 00           nop
0b98: 01 51 00     ld   bc,$0051
0b9b: 14           inc  d
0b9c: 41           ld   b,c
0b9d: 00           nop
0b9e: 70           ld   (hl),b
0b9f: 18 61        jr   $0C02
0ba1: 51           ld   d,c
0ba2: 80           add  a,b
0ba3: 54           ld   d,h
0ba4: 4d           ld   c,l
0ba5: 70           ld   (hl),b
0ba6: 08           ex   af,af'
0ba7: 21 36 80     ld   hl,$8036
0baa: 54           ld   d,h
0bab: 4d           ld   c,l
0bac: 48           ld   c,b
0bad: 18 61        jr   $0C10
0baf: 00           nop
0bb0: 61           ld   h,c
0bb1: 26 02        ld   h,$02
0bb3: 00           nop
0bb4: 01 6a 80     ld   bc,$806A
0bb7: 54           ld   d,h
0bb8: 4d           ld   c,l
0bb9: 50           ld   d,b
0bba: 18 61        jr   $0C1D
0bbc: 86           add  a,(hl)
0bbd: 02           ld   (bc),a
0bbe: 00           nop
0bbf: 01 36 80     ld   bc,$8036
0bc2: 54           ld   d,h
0bc3: 4d           ld   c,l
0bc4: 50           ld   d,b
0bc5: 08           ex   af,af'
0bc6: 21 00 21     ld   hl,$2100
0bc9: 76           halt
0bca: 80           add  a,b
0bcb: 54           ld   d,h
0bcc: 4d           ld   c,l
0bcd: 58           ld   e,b
0bce: 18 61        jr   $0C31
0bd0: 3c           inc  a
0bd1: 80           add  a,b
0bd2: 54           ld   d,h
0bd3: 4d           ld   c,l
0bd4: 6c           ld   l,h
0bd5: 08           ex   af,af'
0bd6: 21 ae 42     ld   hl,$42AE
0bd9: 00           nop
0bda: 41           ld   b,c
0bdb: 36 80        ld   (hl),$80
0bdd: 54           ld   d,h
0bde: 4d           ld   c,l
0bdf: 70           ld   (hl),b
0be0: 18 61        jr   $0C43
0be2: 3c           inc  a
0be3: 80           add  a,b
0be4: 54           ld   d,h
0be5: 4d           ld   c,l
0be6: 58           ld   e,b
0be7: 08           ex   af,af'
0be8: 80           add  a,b
0be9: 1c           inc  e
0bea: 4c           ld   c,h
0beb: 58           ld   e,b
0bec: 18 61        jr   $0C4F
0bee: 93           sub  e
0bef: 80           add  a,b
0bf0: 54           ld   d,h
0bf1: 4d           ld   c,l
0bf2: 97           sub  a
0bf3: 10 41        djnz $0C36
0bf5: bb           cp   e
0bf6: 23           inc  hl
0bf7: 00           nop
0bf8: 21 29 80     ld   hl,$8029
0bfb: 54           ld   d,h
0bfc: 4d           ld   c,l
0bfd: 48           ld   c,b
0bfe: 18 61        jr   $0C61
0c00: 51           ld   d,c
0c01: 80           add  a,b
0c02: 54           ld   d,h
0c03: 4d           ld   c,l
0c04: 28 08        jr   z,$0C0E
0c06: 21 51 13     ld   hl,$1351
0c09: 00           nop
0c0a: 11 76 03     ld   de,$0376
0c0d: 00           nop
0c0e: 01 29 80     ld   bc,$8029
0c11: 54           ld   d,h
0c12: 4d           ld   c,l
0c13: 38 08        jr   c,$0C1D
0c15: 21 98 80     ld   hl,$8098
0c18: 3c           inc  a
0c19: 4d           ld   c,l
0c1a: 38 08        jr   c,$0C24
0c1c: 21 bb 80     ld   hl,$80BB
0c1f: 54           ld   d,h
0c20: 4d           ld   c,l
0c21: 58           ld   e,b
0c22: 08           ex   af,af'
0c23: 80           add  a,b
0c24: 28 4c        jr   z,$0C72
0c26: 38 08        jr   c,$0C30
0c28: 21 78 80     ld   hl,$8078
0c2b: 4d           ld   c,l
0c2c: 4d           ld   c,l
0c2d: 50           ld   d,b
0c2e: 08           ex   af,af'
0c2f: 21 6a 80     ld   hl,$806A
0c32: 54           ld   d,h
0c33: 4d           ld   c,l
0c34: 50           ld   d,b
0c35: 18 61        jr   $0C98
0c37: 6a           ld   l,d
0c38: 80           add  a,b
0c39: 54           ld   d,h
0c3a: 4d           ld   c,l
0c3b: 34           inc  (hl)
0c3c: 08           ex   af,af'
0c3d: 80           add  a,b
0c3e: 42           ld   b,d
0c3f: 4c           ld   c,h
0c40: 80           add  a,b
0c41: 08           ex   af,af'
0c42: 21 36 80     ld   hl,$8036
0c45: 54           ld   d,h
0c46: 4d           ld   c,l
0c47: 34           inc  (hl)
0c48: 18 80        jr   $0BCA
0c4a: 4e           ld   c,(hl)
0c4b: 4c           ld   c,h
0c4c: 80           add  a,b
0c4d: 18 61        jr   $0CB0
0c4f: 36 80        ld   (hl),$80
0c51: 54           ld   d,h
0c52: 4d           ld   c,l
0c53: 50           ld   d,b
0c54: 08           ex   af,af'
0c55: 21 f6 80     ld   hl,$80F6
0c58: 54           ld   d,h
0c59: 4d           ld   c,l
0c5a: 90           sub  b
0c5b: 18 61        jr   $0CBE
0c5d: f6 80        or   $80
0c5f: 54           ld   d,h
0c60: 4d           ld   c,l
0c61: 44           ld   b,h
0c62: 08           ex   af,af'
0c63: 21 b3 80     ld   hl,$80B3
0c66: 54           ld   d,h
0c67: 4d           ld   c,l
0c68: 84           add  a,h
0c69: 18 61        jr   $0CCC
0c6b: b3           or   e
0c6c: 80           add  a,b
0c6d: 54           ld   d,h
0c6e: 4d           ld   c,l
0c6f: 38 08        jr   c,$0C79
0c71: 21 71 80     ld   hl,$8071
0c74: 54           ld   d,h
0c75: 4d           ld   c,l
0c76: 78           ld   a,b
0c77: 18 61        jr   $0CDA
0c79: 71           ld   (hl),c
0c7a: 80           add  a,b
0c7b: 54           ld   d,h
0c7c: 4d           ld   c,l
0c7d: 2c           inc  l
0c7e: 08           ex   af,af'
0c7f: 21 2d 80     ld   hl,$802D
0c82: 54           ld   d,h
0c83: 4d           ld   c,l
0c84: 6c           ld   l,h
0c85: 08           ex   af,af'
0c86: 61           ld   h,c
0c87: 2d           dec  l
0c88: 80           add  a,b
0c89: 54           ld   d,h
0c8a: 4d           ld   c,l
0c8b: 97           sub  a
0c8c: 10 41        djnz $0CCF
0c8e: 50           ld   d,b
0c8f: 23           inc  hl
0c90: 00           nop
0c91: 21 78 80     ld   hl,$8078
0c94: 54           ld   d,h
0c95: 4d           ld   c,l
0c96: 97           sub  a
0c97: 10 41        djnz $0CDA
0c99: 68           ld   l,b
0c9a: 80           add  a,b
0c9b: 54           ld   d,h
0c9c: 4d           ld   c,l
0c9d: 44           ld   b,h
0c9e: 08           ex   af,af'
0c9f: 21 40 80     ld   hl,$8040
0ca2: 54           ld   d,h
0ca3: 4d           ld   c,l
0ca4: 97           sub  a
0ca5: 08           ex   af,af'
0ca6: 21 93 80     ld   hl,$8093
0ca9: 54           ld   d,h
0caa: 4d           ld   c,l
0cab: 24           inc  h
0cac: 08           ex   af,af'
0cad: 21 9c 03     ld   hl,$039C
0cb0: 00           nop
0cb1: 01 bb 63     ld   bc,$63BB
0cb4: 00           nop
0cb5: 61           ld   h,c
0cb6: 46           ld   b,(hl)
0cb7: 02           ld   (bc),a
0cb8: 00           nop
0cb9: 01 ae 22     ld   bc,$22AE
0cbc: 00           nop
0cbd: 21 43 80     ld   hl,$8043
0cc0: 54           ld   d,h
0cc1: 4d           ld   c,l
0cc2: 60           ld   h,b
0cc3: 08           ex   af,af'
0cc4: 21 4c 03     ld   hl,$034C
0cc7: 00           nop
0cc8: 01 ae 22     ld   bc,$22AE
0ccb: 00           nop
0ccc: 21 00 21     ld   hl,$2100
0ccf: 10 80        djnz $0C51
0cd1: 54           ld   d,h
0cd2: 4d           ld   c,l
0cd3: 60           ld   h,b
0cd4: 18 61        jr   $0D37
0cd6: 00           nop
0cd7: 61           ld   h,c
0cd8: 3e 02        ld   a,$02
0cda: 00           nop
0cdb: 01 ae 22     ld   bc,$22AE
0cde: 00           nop
0cdf: 21 93 80     ld   hl,$8093
0ce2: 54           ld   d,h
0ce3: 4d           ld   c,l
0ce4: 24           inc  h
0ce5: 18 61        jr   $0D48
0ce7: 1b           dec  de
0ce8: 02           ld   (bc),a
0ce9: 00           nop
0cea: 01 bb 63     ld   bc,$63BB
0ced: 00           nop
0cee: 61           ld   h,c
0cef: 00           nop
0cf0: 61           ld   h,c
0cf1: 10 02        djnz $0CF5
0cf3: 00           nop
0cf4: 01 c8 80     ld   bc,$80C8
0cf7: 54           ld   d,h
0cf8: 4d           ld   c,l
0cf9: 50           ld   d,b
0cfa: 08           ex   af,af'
0cfb: 21 4c 03     ld   hl,$034C
0cfe: 00           nop
0cff: 01 ae 22     ld   bc,$22AE
0d02: 00           nop
0d03: 21 cc 80     ld   hl,$80CC
0d06: 54           ld   d,h
0d07: 4d           ld   c,l
0d08: 97           sub  a
0d09: 18 61        jr   $0D6C
0d0b: bb           cp   e
0d0c: 80           add  a,b
0d0d: 41           ld   b,c
0d0e: 4d           ld   c,l
0d0f: 48           ld   c,b
0d10: 08           ex   af,af'
0d11: 21 43 80     ld   hl,$8043
0d14: 54           ld   d,h
0d15: 4d           ld   c,l
0d16: 48           ld   c,b
0d17: 18 61        jr   $0D7A
0d19: 43           ld   b,e
0d1a: 80           add  a,b
0d1b: 54           ld   d,h
0d1c: 4d           ld   c,l
0d1d: 48           ld   c,b
0d1e: 08           ex   af,af'
0d1f: 21 00 80     ld   hl,$8000
0d22: 54           ld   d,h
0d23: 4d           ld   c,l
0d24: 97           sub  a
0d25: 10 41        djnz $0D68
0d27: 67           ld   h,a
0d28: 62           ld   h,d
0d29: 00           nop
0d2a: 61           ld   h,c
0d2b: f8           ret  m
0d2c: 80           add  a,b
0d2d: 54           ld   d,h
0d2e: 4d           ld   c,l
0d2f: 97           sub  a
0d30: 10 00        djnz $0D32
0d32: 70           ld   (hl),b
0d33: 80           add  a,b
0d34: 38 4d        jr   c,$0D83
0d36: 01 d6 41     ld   bc,$41D6
0d39: 00           nop
0d3a: 41           ld   b,c
0d3b: 00           nop
0d3c: 42           ld   b,d
0d3d: 00           nop
0d3e: 80           add  a,b
0d3f: 38 4d        jr   c,$0D8E
0d41: 43           ld   b,e
0d42: 00           nop
0d43: 80           add  a,b
0d44: 38 4d        jr   c,$0D93
0d46: 02           ld   (bc),a
0d47: 00           nop
0d48: 01 6a 80     ld   bc,$806A
0d4b: 38 4d        jr   c,$0D9A
0d4d: 03           inc  bc
0d4e: 00           nop
0d4f: 01 6a 80     ld   bc,$806A
0d52: 38 4d        jr   c,$0DA1
0d54: 00           nop
0d55: 00           nop
0d56: 00           nop
0d57: 00           nop
0d58: 00           nop
0d59: 00           nop
0d5a: 00           nop
0d5b: 00           nop
0d5c: e8           ret  pe
0d5d: 00           nop
0d5e: e7           rst  $20
0d5f: 00           nop
0d60: ea 00 e9     jp   pe,$E900
0d63: 00           nop
0d64: e8           ret  pe
0d65: 00           nop
0d66: e7           rst  $20
0d67: 00           nop
0d68: ea 00 e9     jp   pe,$E900
0d6b: 00           nop
0d6c: e8           ret  pe
0d6d: 00           nop
0d6e: e7           rst  $20
0d6f: 00           nop
0d70: 21 00 20     ld   hl,$2000
0d73: 00           nop
0d74: 1f           rra
0d75: 00           nop
0d76: 1e 00        ld   e,$00
0d78: 03           inc  bc
0d79: 00           nop
0d7a: 02           ld   (bc),a
0d7b: 12           ld   (de),a
0d7c: 01 12 00     ld   bc,$0012
0d7f: 12           ld   (de),a
0d80: 47           ld   b,a
0d81: 00           nop
0d82: 46           ld   b,(hl)
0d83: 00           nop
0d84: 45           ld   b,l
0d85: 00           nop
0d86: 05           dec  b
0d87: 0c           inc  c
0d88: 04           inc  b
0d89: 0c           inc  c
0d8a: 03           inc  bc
0d8b: 0c           inc  c
0d8c: 02           ld   (bc),a
0d8d: 00           nop
0d8e: 01 00 00     ld   bc,$0000
0d91: 00           nop
0d92: 05           dec  b
0d93: 00           nop
0d94: e6 00        and  $00
0d96: dd           db   $dd
0d97: 10 dc        djnz $0D75
0d99: 00           nop
0d9a: db 00        in   a,($00)
0d9c: da 00 d9     jp   c,$D900
0d9f: 00           nop
0da0: d8           ret  c
0da1: 00           nop
0da2: 46           ld   b,(hl)
0da3: 16 45        ld   d,$45
0da5: 16 05        ld   d,$05
0da7: 16 04        ld   d,$04
0da9: 16 03        ld   d,$03
0dab: 16 02        ld   d,$02
0dad: 16 01        ld   d,$01
0daf: 16 e5        ld   d,$E5
0db1: 16 dd        ld   d,$DD
0db3: 00           nop
0db4: dc 00 db     call c,$DB00
0db7: 00           nop
0db8: da 00 d9     jp   c,$D900
0dbb: 00           nop
0dbc: d8           ret  c
0dbd: 00           nop
0dbe: 46           ld   b,(hl)
0dbf: 00           nop
0dc0: 45           ld   b,l
0dc1: 00           nop
0dc2: 05           dec  b
0dc3: 00           nop
0dc4: 04           inc  b
0dc5: 00           nop
0dc6: 03           inc  bc
0dc7: 00           nop
0dc8: 02           ld   (bc),a
0dc9: 00           nop
0dca: 01 00 00     ld   bc,$0000
0dcd: 00           nop
0dce: 05           dec  b
0dcf: 00           nop
0dd0: 04           inc  b
0dd1: 00           nop
0dd2: 1d           dec  e
0dd3: 00           nop
0dd4: 1c           inc  e
0dd5: 00           nop
0dd6: 1b           dec  de
0dd7: 00           nop
0dd8: 1a           ld   a,(de)
0dd9: 00           nop
0dda: 09           add  hl,bc
0ddb: 00           nop
0ddc: 08           ex   af,af'
0ddd: 00           nop
0dde: d5           push de
0ddf: 00           nop
0de0: d4 00 07     call nc,$0700
0de3: 00           nop
0de4: 06 00        ld   b,$00
0de6: 44           ld   b,h
0de7: 00           nop
0de8: 43           ld   b,e
0de9: 00           nop
0dea: 0e 00        ld   c,$00
0dec: 0e 00        ld   c,$00
0dee: 0e 00        ld   c,$00
0df0: 0e 00        ld   c,$00
0df2: 0e 00        ld   c,$00
0df4: 0e 00        ld   c,$00
0df6: 0e 00        ld   c,$00
0df8: 0e 00        ld   c,$00
0dfa: 0e 00        ld   c,$00
0dfc: 0e 00        ld   c,$00
0dfe: bc           cp   h
0dff: 00           nop
0e00: 0f           rrca
0e01: 00           nop
0e02: 0f           rrca
0e03: 00           nop
0e04: aa           xor  d
0e05: 00           nop
0e06: 0f           rrca
0e07: 00           nop
0e08: bb           cp   e
0e09: 00           nop
0e0a: a5           and  l
0e0b: 00           nop
0e0c: ae           xor  (hl)
0e0d: 00           nop
0e0e: ad           xor  l
0e0f: 00           nop
0e10: ac           xor  h
0e11: 00           nop
0e12: a5           and  l
0e13: 00           nop
0e14: a5           and  l
0e15: 00           nop
0e16: a6           and  (hl)
0e17: 00           nop
0e18: a6           and  (hl)
0e19: 00           nop
0e1a: a5           and  l
0e1b: 00           nop
0e1c: a5           and  l
0e1d: 00           nop
0e1e: a6           and  (hl)
0e1f: 00           nop
0e20: a6           and  (hl)
0e21: 00           nop
0e22: a5           and  l
0e23: 00           nop
0e24: a5           and  l
0e25: 00           nop
0e26: a6           and  (hl)
0e27: 00           nop
0e28: a6           and  (hl)
0e29: 00           nop
0e2a: a5           and  l
0e2b: 00           nop
0e2c: a5           and  l
0e2d: 00           nop
0e2e: a6           and  (hl)
0e2f: 00           nop
0e30: a6           and  (hl)
0e31: 00           nop
0e32: a5           and  l
0e33: 00           nop
0e34: a5           and  l
0e35: 00           nop
0e36: a6           and  (hl)
0e37: 00           nop
0e38: a6           and  (hl)
0e39: 00           nop
0e3a: a5           and  l
0e3b: 00           nop
0e3c: a5           and  l
0e3d: 00           nop
0e3e: a6           and  (hl)
0e3f: 00           nop
0e40: a6           and  (hl)
0e41: 00           nop
0e42: a5           and  l
0e43: 00           nop
0e44: a5           and  l
0e45: 00           nop
0e46: a6           and  (hl)
0e47: 00           nop
0e48: a6           and  (hl)
0e49: 00           nop
0e4a: a5           and  l
0e4b: 00           nop
0e4c: a5           and  l
0e4d: 00           nop
0e4e: a6           and  (hl)
0e4f: 00           nop
0e50: a6           and  (hl)
0e51: 00           nop
0e52: a5           and  l
0e53: 00           nop
0e54: a5           and  l
0e55: 00           nop
0e56: a6           and  (hl)
0e57: 00           nop
0e58: a6           and  (hl)
0e59: 00           nop
0e5a: a5           and  l
0e5b: 00           nop
0e5c: a5           and  l
0e5d: 00           nop
0e5e: a6           and  (hl)
0e5f: 00           nop
0e60: a6           and  (hl)
0e61: 00           nop
0e62: a5           and  l
0e63: 00           nop
0e64: a5           and  l
0e65: 00           nop
0e66: a6           and  (hl)
0e67: 00           nop
0e68: a6           and  (hl)
0e69: 00           nop
0e6a: a5           and  l
0e6b: 00           nop
0e6c: a5           and  l
0e6d: 00           nop
0e6e: a6           and  (hl)
0e6f: 00           nop
0e70: a6           and  (hl)
0e71: 00           nop
0e72: a5           and  l
0e73: 00           nop
0e74: a5           and  l
0e75: 00           nop
0e76: a6           and  (hl)
0e77: 00           nop
0e78: a6           and  (hl)
0e79: 00           nop
0e7a: ab           xor  e
0e7b: 00           nop
0e7c: 0f           rrca
0e7d: 00           nop
0e7e: 0f           rrca
0e7f: 00           nop
0e80: aa           xor  d
0e81: 00           nop
0e82: 0f           rrca
0e83: 00           nop
0e84: a9           xor  c
0e85: 00           nop
0e86: a8           xor  b
0e87: 00           nop
0e88: a8           xor  b
0e89: 00           nop
0e8a: a7           and  a
0e8b: 00           nop
0e8c: a7           and  a
0e8d: 00           nop
0e8e: a8           xor  b
0e8f: 00           nop
0e90: a8           xor  b
0e91: 00           nop
0e92: a7           and  a
0e93: 00           nop
0e94: a7           and  a
0e95: 00           nop
0e96: a8           xor  b
0e97: 00           nop
0e98: a8           xor  b
0e99: 00           nop
0e9a: a7           and  a
0e9b: 00           nop
0e9c: a7           and  a
0e9d: 00           nop
0e9e: a8           xor  b
0e9f: 00           nop
0ea0: a8           xor  b
0ea1: 00           nop
0ea2: a7           and  a
0ea3: 00           nop
0ea4: a7           and  a
0ea5: 00           nop
0ea6: a8           xor  b
0ea7: 00           nop
0ea8: a8           xor  b
0ea9: 00           nop
0eaa: ab           xor  e
0eab: 00           nop
0eac: 0f           rrca
0ead: 00           nop
0eae: 0f           rrca
0eaf: 00           nop
0eb0: aa           xor  d
0eb1: 00           nop
0eb2: 0f           rrca
0eb3: 00           nop
0eb4: a9           xor  c
0eb5: 06 a8        ld   b,$A8
0eb7: 06 a8        ld   b,$A8
0eb9: 06 a7        ld   b,$A7
0ebb: 06 a7        ld   b,$A7
0ebd: 06 a8        ld   b,$A8
0ebf: 06 a8        ld   b,$A8
0ec1: 06 a7        ld   b,$A7
0ec3: 06 a7        ld   b,$A7
0ec5: 06 a8        ld   b,$A8
0ec7: 06 a8        ld   b,$A8
0ec9: 06 a7        ld   b,$A7
0ecb: 06 a7        ld   b,$A7
0ecd: 06 a8        ld   b,$A8
0ecf: 06 a8        ld   b,$A8
0ed1: 06 a7        ld   b,$A7
0ed3: 06 a7        ld   b,$A7
0ed5: 06 a8        ld   b,$A8
0ed7: 06 a8        ld   b,$A8
0ed9: 06 a7        ld   b,$A7
0edb: 06 a7        ld   b,$A7
0edd: 06 a8        ld   b,$A8
0edf: 06 a8        ld   b,$A8
0ee1: 06 ab        ld   b,$AB
0ee3: 06 0f        ld   b,$0F
0ee5: 00           nop
0ee6: 0f           rrca
0ee7: 00           nop
0ee8: 0f           rrca
0ee9: 00           nop
0eea: bf           cp   a
0eeb: 18 be        jr   $0EAB
0eed: 18 bf        jr   $0EAE
0eef: 18 be        jr   $0EAF
0ef1: 18 bf        jr   $0EB2
0ef3: 18 be        jr   $0EB3
0ef5: 18 0f        jr   $0F06
0ef7: 00           nop
0ef8: 0f           rrca
0ef9: 00           nop
0efa: 0f           rrca
0efb: 00           nop
0efc: 0f           rrca
0efd: 00           nop
0efe: 0f           rrca
0eff: 00           nop
0f00: 0f           rrca
0f01: 00           nop
0f02: 0f           rrca
0f03: 00           nop
0f04: 0f           rrca
0f05: 00           nop
0f06: 0f           rrca
0f07: 00           nop
0f08: 0f           rrca
0f09: 00           nop
0f0a: 0f           rrca
0f0b: 00           nop
0f0c: 0f           rrca
0f0d: 00           nop
0f0e: 0f           rrca
0f0f: 00           nop
0f10: 0f           rrca
0f11: 00           nop
0f12: 0f           rrca
0f13: 00           nop
0f14: 0f           rrca
0f15: 00           nop
0f16: 0f           rrca
0f17: 00           nop
0f18: 0f           rrca
0f19: 00           nop
0f1a: 0f           rrca
0f1b: 00           nop
0f1c: 0f           rrca
0f1d: 00           nop
0f1e: 0f           rrca
0f1f: 00           nop
0f20: 0f           rrca
0f21: 00           nop
0f22: 0f           rrca
0f23: 00           nop
0f24: 0f           rrca
0f25: 00           nop
0f26: 0f           rrca
0f27: 00           nop
0f28: 0f           rrca
0f29: 00           nop
0f2a: 0f           rrca
0f2b: 00           nop
0f2c: 0f           rrca
0f2d: 00           nop
0f2e: 0f           rrca
0f2f: 00           nop
0f30: 0f           rrca
0f31: 00           nop
0f32: 0f           rrca
0f33: 00           nop
0f34: 0f           rrca
0f35: 00           nop
0f36: 0f           rrca
0f37: 00           nop
0f38: 0f           rrca
0f39: 00           nop
0f3a: 0f           rrca
0f3b: 00           nop
0f3c: 0f           rrca
0f3d: 00           nop
0f3e: 0f           rrca
0f3f: 00           nop
0f40: 0f           rrca
0f41: 00           nop
0f42: be           cp   (hl)
0f43: 00           nop
0f44: 92           sub  d
0f45: 00           nop
0f46: 91           sub  c
0f47: 00           nop
0f48: 90           sub  b
0f49: 00           nop
0f4a: 8f           adc  a,a
0f4b: 00           nop
0f4c: 8e           adc  a,(hl)
0f4d: 00           nop
0f4e: 8d           adc  a,l
0f4f: 00           nop
0f50: 8c           adc  a,h
0f51: 00           nop
0f52: 91           sub  c
0f53: 00           nop
0f54: 90           sub  b
0f55: 00           nop
0f56: 8f           adc  a,a
0f57: 00           nop
0f58: 2a 00 29     ld   hl,($2900)
0f5b: 00           nop
0f5c: 28 00        jr   z,$0F5E
0f5e: 91           sub  c
0f5f: 00           nop
0f60: 90           sub  b
0f61: 00           nop
0f62: 8f           adc  a,a
0f63: 00           nop
0f64: 91           sub  c
0f65: 00           nop
0f66: 90           sub  b
0f67: 00           nop
0f68: 8f           adc  a,a
0f69: 00           nop
0f6a: 2a 00 29     ld   hl,($2900)
0f6d: 00           nop
0f6e: 28 00        jr   z,$0F70
0f70: 8e           adc  a,(hl)
0f71: 00           nop
0f72: 8d           adc  a,l
0f73: 00           nop
0f74: 8c           adc  a,h
0f75: 00           nop
0f76: 91           sub  c
0f77: 00           nop
0f78: 90           sub  b
0f79: 00           nop
0f7a: 8f           adc  a,a
0f7b: 00           nop
0f7c: 2a 00 29     ld   hl,($2900)
0f7f: 00           nop
0f80: 28 00        jr   z,$0F82
0f82: 2a 00 29     ld   hl,($2900)
0f85: 00           nop
0f86: 28 00        jr   z,$0F88
0f88: 8e           adc  a,(hl)
0f89: 00           nop
0f8a: 8d           adc  a,l
0f8b: 00           nop
0f8c: 8c           adc  a,h
0f8d: 00           nop
0f8e: 91           sub  c
0f8f: 00           nop
0f90: 90           sub  b
0f91: 00           nop
0f92: 8f           adc  a,a
0f93: 00           nop
0f94: 2a 00 29     ld   hl,($2900)
0f97: 00           nop
0f98: 28 00        jr   z,$0F9A
0f9a: 2a 00 29     ld   hl,($2900)
0f9d: 00           nop
0f9e: 28 00        jr   z,$0FA0
0fa0: 8e           adc  a,(hl)
0fa1: 00           nop
0fa2: 8d           adc  a,l
0fa3: 00           nop
0fa4: 8c           adc  a,h
0fa5: 00           nop
0fa6: 91           sub  c
0fa7: 00           nop
0fa8: 90           sub  b
0fa9: 00           nop
0faa: 8f           adc  a,a
0fab: 00           nop
0fac: 2a 00 29     ld   hl,($2900)
0faf: 00           nop
0fb0: 28 00        jr   z,$0FB2
0fb2: 91           sub  c
0fb3: 00           nop
0fb4: 90           sub  b
0fb5: 00           nop
0fb6: 8f           adc  a,a
0fb7: 00           nop
0fb8: 8e           adc  a,(hl)
0fb9: 00           nop
0fba: 8d           adc  a,l
0fbb: 00           nop
0fbc: 8b           adc  a,e
0fbd: 00           nop
0fbe: 05           dec  b
0fbf: 00           nop
0fc0: 04           inc  b
0fc1: 00           nop
0fc2: 03           inc  bc
0fc3: 00           nop
0fc4: 02           ld   (bc),a
0fc5: 00           nop
0fc6: 01 00 00     ld   bc,$0000
0fc9: 00           nop
0fca: 47           ld   b,a
0fcb: 00           nop
0fcc: 46           ld   b,(hl)
0fcd: 00           nop
0fce: 45           ld   b,l
0fcf: 00           nop
0fd0: 05           dec  b
0fd1: 0c           inc  c
0fd2: 04           inc  b
0fd3: 0c           inc  c
0fd4: 03           inc  bc
0fd5: 0c           inc  c
0fd6: 02           ld   (bc),a
0fd7: 18 01        jr   $0FDA
0fd9: 18 00        jr   $0FDB
0fdb: 18 47        jr   $1024
0fdd: 18 46        jr   $1025
0fdf: 18 45        jr   $1026
0fe1: 18 05        jr   $0FE8
0fe3: 12           ld   (de),a
0fe4: 04           inc  b
0fe5: 12           ld   (de),a
0fe6: 03           inc  bc
0fe7: 12           ld   (de),a
0fe8: 02           ld   (bc),a
0fe9: 06 01        ld   b,$01
0feb: 06 00        ld   b,$00
0fed: 06 47        ld   b,$47
0fef: 00           nop
0ff0: 46           ld   b,(hl)
0ff1: 00           nop
0ff2: 45           ld   b,l
0ff3: 00           nop
0ff4: d3 00        out  ($00),a
0ff6: d2 00 d1     jp   nc,$D100
0ff9: 00           nop
0ffa: d0           ret  nc
0ffb: 00           nop
0ffc: cf           rst  $08
0ffd: 00           nop
0ffe: ce 00        adc  a,$00
1000: cd 00 cc     call $CC00
1003: 00           nop
1004: cb 00        rlc  b
1006: ca 00 c9     jp   z,$C900
1009: 00           nop
100a: c8           ret  z
100b: 00           nop
100c: c7           rst  $00
100d: 00           nop
100e: c6 00        add  a,$00
1010: c5           push bc
1011: 00           nop
1012: c4 00 c3     call nz,$C300
1015: 00           nop
1016: c2 00 c1     jp   nz,$C100
1019: 00           nop
101a: c0           ret  nz
101b: 00           nop
101c: 03           inc  bc
101d: 00           nop
101e: 02           ld   (bc),a
101f: 06 01        ld   b,$01
1021: 06 00        ld   b,$00
1023: 06 47        ld   b,$47
1025: 06 46        ld   b,$46
1027: 06 45        ld   b,$45
1029: 06 05        ld   b,$05
102b: 0c           inc  c
102c: 04           inc  b
102d: 0c           inc  c
102e: 03           inc  bc
102f: 0c           inc  c
1030: 02           ld   (bc),a
1031: 0c           inc  c
1032: 01 0c 00     ld   bc,$000C
1035: 0c           inc  c
1036: 47           ld   b,a
1037: 18 46        jr   $107F
1039: 18 45        jr   $1080
103b: 18 05        jr   $1042
103d: 06 04        ld   b,$04
103f: 06 03        ld   b,$03
1041: 06 02        ld   b,$02
1043: 00           nop
1044: 01 00 00     ld   bc,$0000
1047: 00           nop
1048: 59           ld   e,c
1049: 00           nop
104a: 58           ld   e,b
104b: 00           nop
104c: 0c           inc  c
104d: 00           nop
104e: 0c           inc  c
104f: 08           ex   af,af'
1050: 0c           inc  c
1051: 18 57        jr   $10AA
1053: 00           nop
1054: 56           ld   d,(hl)
1055: 00           nop
1056: 55           ld   d,l
1057: 00           nop
1058: 54           ld   d,h
1059: 00           nop
105a: 22 00 22     ld   ($2200),hl
105d: 00           nop
105e: 22 00 22     ld   ($2200),hl
1061: 00           nop
1062: 22 00 22     ld   ($2200),hl
1065: 00           nop
1066: 22 00 22     ld   ($2200),hl
1069: 00           nop
106a: 22 00 22     ld   ($2200),hl
106d: 00           nop
106e: 22 00 22     ld   ($2200),hl
1071: 00           nop
1072: 22 00 22     ld   ($2200),hl
1075: 00           nop
1076: 22 00 22     ld   ($2200),hl
1079: 00           nop
107a: 22 00 22     ld   ($2200),hl
107d: 00           nop
107e: 22 00 4d     ld   ($4D00),hl
1081: 00           nop
1082: 4c           ld   c,h
1083: 00           nop
1084: 4b           ld   c,e
1085: 00           nop
1086: 4a           ld   c,d
1087: 00           nop
1088: 4d           ld   c,l
1089: 00           nop
108a: 4c           ld   c,h
108b: 00           nop
108c: 4b           ld   c,e
108d: 00           nop
108e: 4a           ld   c,d
108f: 00           nop
1090: 49           ld   c,c
1091: 00           nop
1092: 48           ld   c,b
1093: 00           nop
1094: 09           add  hl,bc
1095: 00           nop
1096: 08           ex   af,af'
1097: 00           nop
1098: d7           rst  $10
1099: 00           nop
109a: d6 00        sub  $00
109c: 07           rlca
109d: 00           nop
109e: 06 00        ld   b,$00
10a0: d5           push de
10a1: 00           nop
10a2: d4 00 83     call nc,$8300
10a5: 02           ld   (bc),a
10a6: 82           add  a,d
10a7: 02           ld   (bc),a
10a8: 0d           dec  c
10a9: 00           nop
10aa: 0d           dec  c
10ab: 00           nop
10ac: 0d           dec  c
10ad: 00           nop
10ae: 96           sub  (hl)
10af: 00           nop
10b0: 95           sub  l
10b1: 00           nop
10b2: 94           sub  h
10b3: 00           nop
10b4: 93           sub  e
10b5: 00           nop
10b6: 13           inc  de
10b7: 00           nop
10b8: 12           ld   (de),a
10b9: 00           nop
10ba: 11 00 10     ld   de,$1000
10bd: 00           nop
10be: 7e           ld   a,(hl)
10bf: 00           nop
10c0: 7d           ld   a,l
10c1: 00           nop
10c2: 7c           ld   a,h
10c3: 00           nop
10c4: 7b           ld   a,e
10c5: 00           nop
10c6: 7c           ld   a,h
10c7: 02           ld   (bc),a
10c8: 7b           ld   a,e
10c9: 02           ld   (bc),a
10ca: 7a           ld   a,d
10cb: 02           ld   (bc),a
10cc: 79           ld   a,c
10cd: 02           ld   (bc),a
10ce: 11 06 10     ld   de,$1006
10d1: 06 3f        ld   b,$3F
10d3: 06 3e        ld   b,$3E
10d5: 06 3d        ld   b,$3D
10d7: 06 0d        ld   b,$0D
10d9: 00           nop
10da: 0d           dec  c
10db: 00           nop
10dc: 0d           dec  c
10dd: 00           nop
10de: 0d           dec  c
10df: 00           nop
10e0: 0d           dec  c
10e1: 00           nop
10e2: 0d           dec  c
10e3: 00           nop
10e4: 96           sub  (hl)
10e5: 18 95        jr   $107C
10e7: 18 94        jr   $107D
10e9: 18 93        jr   $107E
10eb: 18 13        jr   $1100
10ed: 18 12        jr   $1101
10ef: 18 78        jr   $1169
10f1: 14           inc  d
10f2: 77           ld   (hl),a
10f3: 14           inc  d
10f4: 74           ld   (hl),h
10f5: 16 73        ld   d,$73
10f7: 16 13        ld   d,$13
10f9: 16 12        ld   d,$12
10fb: 16 11        ld   d,$11
10fd: 16 10        ld   d,$10
10ff: 16 3f        ld   d,$3F
1101: 16 3e        ld   d,$3E
1103: 16 3d        ld   d,$3D
1105: 16 0d        ld   d,$0D
1107: 00           nop
1108: 0d           dec  c
1109: 00           nop
110a: 0d           dec  c
110b: 00           nop
110c: 0d           dec  c
110d: 00           nop
110e: 81           add  a,c
110f: 00           nop
1110: 80           add  a,b
1111: 00           nop
1112: 7f           ld   a,a
1113: 00           nop
1114: 07           rlca
1115: 00           nop
1116: 06 00        ld   b,$00
1118: 21 00 20     ld   hl,$2000
111b: 00           nop
111c: 1f           rra
111d: 00           nop
111e: 1e 00        ld   e,$00
1120: 03           inc  bc
1121: 00           nop
1122: 47           ld   b,a
1123: 06 46        ld   b,$46
1125: 06 45        ld   b,$45
1127: 06 05        ld   b,$05
1129: 00           nop
112a: 04           inc  b
112b: 00           nop
112c: 03           inc  bc
112d: 00           nop
112e: 02           ld   (bc),a
112f: 00           nop
1130: 01 00 00     ld   bc,$0000
1133: 00           nop
1134: 47           ld   b,a
1135: 12           ld   (de),a
1136: 46           ld   b,(hl)
1137: 12           ld   (de),a
1138: 45           ld   b,l
1139: 12           ld   (de),a
113a: 05           dec  b
113b: 12           ld   (de),a
113c: 04           inc  b
113d: 12           ld   (de),a
113e: 03           inc  bc
113f: 12           ld   (de),a
1140: 02           ld   (bc),a
1141: 00           nop
1142: 01 00 00     ld   bc,$0000
1145: 00           nop
1146: 47           ld   b,a
1147: 0c           inc  c
1148: 46           ld   b,(hl)
1149: 0c           inc  c
114a: 45           ld   b,l
114b: 0c           inc  c
114c: 05           dec  b
114d: 06 04        ld   b,$04
114f: 06 03        ld   b,$03
1151: 06 02        ld   b,$02
1153: 18 01        jr   $1156
1155: 18 00        jr   $1157
1157: 18 47        jr   $11A0
1159: 00           nop
115a: 46           ld   b,(hl)
115b: 00           nop
115c: 45           ld   b,l
115d: 00           nop
115e: 05           dec  b
115f: 18 04        jr   $1165
1161: 18 03        jr   $1166
1163: 18 02        jr   $1167
1165: 18 01        jr   $1168
1167: 18 00        jr   $1169
1169: 18 47        jr   $11B2
116b: 0c           inc  c
116c: 46           ld   b,(hl)
116d: 0c           inc  c
116e: 45           ld   b,l
116f: 0c           inc  c
1170: 05           dec  b
1171: 0c           inc  c
1172: 04           inc  b
1173: 0c           inc  c
1174: 03           inc  bc
1175: 0c           inc  c
1176: 02           ld   (bc),a
1177: 00           nop
1178: 01 00 00     ld   bc,$0000
117b: 00           nop
117c: 47           ld   b,a
117d: 00           nop
117e: 46           ld   b,(hl)
117f: 00           nop
1180: 45           ld   b,l
1181: 00           nop
1182: 05           dec  b
1183: 06 04        ld   b,$04
1185: 06 03        ld   b,$03
1187: 06 02        ld   b,$02
1189: 00           nop
118a: 01 00 00     ld   bc,$0000
118d: 00           nop
118e: 47           ld   b,a
118f: 06 46        ld   b,$46
1191: 06 45        ld   b,$45
1193: 06 05        ld   b,$05
1195: 0c           inc  c
1196: 04           inc  b
1197: 0c           inc  c
1198: 03           inc  bc
1199: 0c           inc  c
119a: 02           ld   (bc),a
119b: 00           nop
119c: 01 00 00     ld   bc,$0000
119f: 00           nop
11a0: 47           ld   b,a
11a1: 0c           inc  c
11a2: 46           ld   b,(hl)
11a3: 0c           inc  c
11a4: 45           ld   b,l
11a5: 0c           inc  c
11a6: 05           dec  b
11a7: 0c           inc  c
11a8: 04           inc  b
11a9: 0c           inc  c
11aa: 03           inc  bc
11ab: 0c           inc  c
11ac: 02           ld   (bc),a
11ad: 06 01        ld   b,$01
11af: 06 00        ld   b,$00
11b1: 06 47        ld   b,$47
11b3: 06 46        ld   b,$46
11b5: 06 45        ld   b,$45
11b7: 06 05        ld   b,$05
11b9: 00           nop
11ba: 04           inc  b
11bb: 00           nop
11bc: 03           inc  bc
11bd: 00           nop
11be: 02           ld   (bc),a
11bf: 18 01        jr   $11C2
11c1: 18 00        jr   $11C3
11c3: 18 47        jr   $120C
11c5: 00           nop
11c6: 46           ld   b,(hl)
11c7: 00           nop
11c8: 45           ld   b,l
11c9: 00           nop
11ca: 02           ld   (bc),a
11cb: 00           nop
11cc: 01 00 99     ld   bc,$9900
11cf: 00           nop
11d0: 9e           sbc  a,(hl)
11d1: 00           nop
11d2: 9d           sbc  a,l
11d3: 00           nop
11d4: 9b           sbc  a,e
11d5: 00           nop
11d6: 9e           sbc  a,(hl)
11d7: 00           nop
11d8: 9d           sbc  a,l
11d9: 00           nop
11da: 9c           sbc  a,h
11db: 00           nop
11dc: 47           ld   b,a
11dd: 00           nop
11de: 46           ld   b,(hl)
11df: 00           nop
11e0: 45           ld   b,l
11e1: 00           nop
11e2: 05           dec  b
11e3: 00           nop
11e4: 04           inc  b
11e5: 00           nop
11e6: 03           inc  bc
11e7: 00           nop
11e8: 02           ld   (bc),a
11e9: 00           nop
11ea: 01 00 99     ld   bc,$9900
11ed: 00           nop
11ee: 9e           sbc  a,(hl)
11ef: 00           nop
11f0: 9d           sbc  a,l
11f1: 00           nop
11f2: 9b           sbc  a,e
11f3: 00           nop
11f4: 9e           sbc  a,(hl)
11f5: 00           nop
11f6: 9d           sbc  a,l
11f7: 00           nop
11f8: 9c           sbc  a,h
11f9: 00           nop
11fa: 02           ld   (bc),a
11fb: 00           nop
11fc: 01 00 00     ld   bc,$0000
11ff: 00           nop
1200: 47           ld   b,a
1201: 06 46        ld   b,$46
1203: 06 45        ld   b,$45
1205: 06 05        ld   b,$05
1207: 00           nop
1208: 04           inc  b
1209: 00           nop
120a: 03           inc  bc
120b: 00           nop
120c: 02           ld   (bc),a
120d: 06 01        ld   b,$01
120f: 06 00        ld   b,$00
1211: 06 47        ld   b,$47
1213: 00           nop
1214: 46           ld   b,(hl)
1215: 00           nop
1216: 45           ld   b,l
1217: 00           nop
1218: 02           ld   (bc),a
1219: 00           nop
121a: 01 00 99     ld   bc,$9900
121d: 00           nop
121e: 9e           sbc  a,(hl)
121f: 00           nop
1220: 9d           sbc  a,l
1221: 00           nop
1222: 9b           sbc  a,e
1223: 00           nop
1224: 9a           sbc  a,d
1225: 00           nop
1226: 0f           rrca
1227: 00           nop
1228: bf           cp   a
1229: 12           ld   (de),a
122a: be           cp   (hl)
122b: 12           ld   (de),a
122c: bf           cp   a
122d: 12           ld   (de),a
122e: be           cp   (hl)
122f: 12           ld   (de),a
1230: ae           xor  (hl)
1231: 00           nop
1232: ad           xor  l
1233: 00           nop
1234: ac           xor  h
1235: 00           nop
1236: ae           xor  (hl)
1237: 00           nop
1238: ad           xor  l
1239: 00           nop
123a: ac           xor  h
123b: 00           nop
123c: ae           xor  (hl)
123d: 00           nop
123e: ad           xor  l
123f: 00           nop
1240: ac           xor  h
1241: 00           nop
1242: bf           cp   a
1243: 08           ex   af,af'
1244: be           cp   (hl)
1245: 08           ex   af,af'
1246: bf           cp   a
1247: 08           ex   af,af'
1248: be           cp   (hl)
1249: 08           ex   af,af'
124a: bf           cp   a
124b: 08           ex   af,af'
124c: be           cp   (hl)
124d: 08           ex   af,af'
124e: b8           cp   b
124f: 00           nop
1250: b8           cp   b
1251: 00           nop
1252: b8           cp   b
1253: 00           nop
1254: 0e 00        ld   c,$00
1256: 0e 00        ld   c,$00
1258: 0e 00        ld   c,$00
125a: 0e 00        ld   c,$00
125c: 30 00        jr   nc,$125E
125e: 2f           cpl
125f: 00           nop
1260: 2e 00        ld   l,$00
1262: 2d           dec  l
1263: 00           nop
1264: 2c           inc  l
1265: 00           nop
1266: 2b           dec  hl
1267: 00           nop
1268: 0d           dec  c
1269: 00           nop
126a: 0d           dec  c
126b: 00           nop
126c: 0d           dec  c
126d: 00           nop
126e: 0d           dec  c
126f: 00           nop
1270: 0d           dec  c
1271: 00           nop
1272: 0d           dec  c
1273: 00           nop
1274: 0d           dec  c
1275: 00           nop
1276: 0d           dec  c
1277: 00           nop
1278: 0d           dec  c
1279: 00           nop
127a: 0d           dec  c
127b: 00           nop
127c: 0d           dec  c
127d: 00           nop
127e: 0d           dec  c
127f: 00           nop
1280: 0d           dec  c
1281: 00           nop
1282: 0d           dec  c
1283: 00           nop
1284: 0d           dec  c
1285: 00           nop
1286: 0d           dec  c
1287: 00           nop
1288: 0d           dec  c
1289: 00           nop
128a: 0d           dec  c
128b: 00           nop
128c: 0d           dec  c
128d: 00           nop
128e: 0d           dec  c
128f: 00           nop
1290: 0d           dec  c
1291: 00           nop
1292: 0d           dec  c
1293: 00           nop
1294: 0d           dec  c
1295: 00           nop
1296: 0d           dec  c
1297: 00           nop
1298: 0d           dec  c
1299: 00           nop
129a: 0d           dec  c
129b: 00           nop
129c: ff           rst  $38
129d: 05           dec  b
129e: fe 05        cp   $05
12a0: fd           db   $fd
12a1: 05           dec  b
12a2: fc 05 6d     call m,$6D05
12a5: 05           dec  b
12a6: 6c           ld   l,h
12a7: 05           dec  b
12a8: 6b           ld   l,e
12a9: 05           dec  b
12aa: 6a           ld   l,d
12ab: 05           dec  b
12ac: 6d           ld   l,l
12ad: 05           dec  b
12ae: 6c           ld   l,h
12af: 05           dec  b
12b0: 6b           ld   l,e
12b1: 05           dec  b
12b2: 6a           ld   l,d
12b3: 05           dec  b
12b4: 6d           ld   l,l
12b5: 09           add  hl,bc
12b6: 6c           ld   l,h
12b7: 09           add  hl,bc
12b8: 6b           ld   l,e
12b9: 09           add  hl,bc
12ba: 6a           ld   l,d
12bb: 09           add  hl,bc
12bc: 0d           dec  c
12bd: 00           nop
12be: 0d           dec  c
12bf: 00           nop
12c0: 0d           dec  c
12c1: 00           nop
12c2: 0d           dec  c
12c3: 00           nop
12c4: 0d           dec  c
12c5: 00           nop
12c6: 0d           dec  c
12c7: 00           nop
12c8: 0d           dec  c
12c9: 00           nop
12ca: 0d           dec  c
12cb: 00           nop
12cc: 0d           dec  c
12cd: 00           nop
12ce: 0d           dec  c
12cf: 00           nop
12d0: 0d           dec  c
12d1: 00           nop
12d2: 0d           dec  c
12d3: 00           nop
12d4: 0d           dec  c
12d5: 00           nop
12d6: 0d           dec  c
12d7: 00           nop
12d8: 0d           dec  c
12d9: 00           nop
12da: 0d           dec  c
12db: 00           nop
12dc: ff           rst  $38
12dd: 1a           ld   a,(de)
12de: fe 1a        cp   $1A
12e0: fd           db   $fd
12e1: 1a           ld   a,(de)
12e2: fc 1a 6d     call m,$6D1A
12e5: 1a           ld   a,(de)
12e6: 6c           ld   l,h
12e7: 1a           ld   a,(de)
12e8: 6b           ld   l,e
12e9: 1a           ld   a,(de)
12ea: 6a           ld   l,d
12eb: 1a           ld   a,(de)
12ec: 69           ld   l,c
12ed: 1a           ld   a,(de)
12ee: 68           ld   l,b
12ef: 1a           ld   a,(de)
12f0: 67           ld   h,a
12f1: 1a           ld   a,(de)
12f2: 66           ld   h,(hl)
12f3: 1a           ld   a,(de)
12f4: 65           ld   h,l
12f5: 16 64        ld   d,$64
12f7: 16 63        ld   d,$63
12f9: 16 62        ld   d,$62
12fb: 16 0d        ld   d,$0D
12fd: 00           nop
12fe: 0d           dec  c
12ff: 00           nop
1300: 0d           dec  c
1301: 00           nop
1302: 0d           dec  c
1303: 00           nop
1304: 0d           dec  c
1305: 00           nop
1306: 81           add  a,c
1307: 00           nop
1308: 80           add  a,b
1309: 00           nop
130a: 7f           ld   a,a
130b: 00           nop
130c: 09           add  hl,bc
130d: 00           nop
130e: 08           ex   af,af'
130f: 00           nop
1310: d5           push de
1311: 00           nop
1312: d4 00 07     call nc,$0700
1315: 00           nop
1316: 06 00        ld   b,$00
1318: 21 00 20     ld   hl,$2000
131b: 00           nop
131c: 1f           rra
131d: 00           nop
131e: 1e 00        ld   e,$00
1320: 03           inc  bc
1321: 00           nop
1322: 47           ld   b,a
1323: 0c           inc  c
1324: 46           ld   b,(hl)
1325: 0c           inc  c
1326: 45           ld   b,l
1327: 0c           inc  c
1328: 05           dec  b
1329: 00           nop
132a: 04           inc  b
132b: 00           nop
132c: 03           inc  bc
132d: 00           nop
132e: 05           dec  b
132f: 0c           inc  c
1330: 04           inc  b
1331: 0c           inc  c
1332: 03           inc  bc
1333: 0c           inc  c
1334: 02           ld   (bc),a
1335: 0c           inc  c
1336: 01 0c 00     ld   bc,$000C
1339: 0c           inc  c
133a: 05           dec  b
133b: 18 04        jr   $1341
133d: 18 03        jr   $1342
133f: 18 02        jr   $1343
1341: 06 01        ld   b,$01
1343: 06 00        ld   b,$00
1345: 06 05        ld   b,$05
1347: 00           nop
1348: 04           inc  b
1349: 00           nop
134a: 03           inc  bc
134b: 00           nop
134c: 02           ld   (bc),a
134d: 00           nop
134e: 01 00 00     ld   bc,$0000
1351: 00           nop
1352: 05           dec  b
1353: 00           nop
1354: 04           inc  b
1355: 00           nop
1356: 03           inc  bc
1357: 00           nop
1358: 02           ld   (bc),a
1359: 00           nop
135a: 01 00 00     ld   bc,$0000
135d: 00           nop
135e: 47           ld   b,a
135f: 06 46        ld   b,$46
1361: 06 45        ld   b,$45
1363: 06 02        ld   b,$02
1365: 00           nop
1366: 01 00 00     ld   bc,$0000
1369: 00           nop
136a: 05           dec  b
136b: 0c           inc  c
136c: 04           inc  b
136d: 0c           inc  c
136e: 03           inc  bc
136f: 0c           inc  c
1370: 02           ld   (bc),a
1371: 0c           inc  c
1372: 01 0c 00     ld   bc,$000C
1375: 0c           inc  c
1376: 47           ld   b,a
1377: 00           nop
1378: 46           ld   b,(hl)
1379: 00           nop
137a: 45           ld   b,l
137b: 00           nop
137c: 05           dec  b
137d: 12           ld   (de),a
137e: 04           inc  b
137f: 12           ld   (de),a
1380: 03           inc  bc
1381: 12           ld   (de),a
1382: a4           and  h
1383: 00           nop
1384: a3           and  e
1385: 00           nop
1386: a2           and  d
1387: 00           nop
1388: a1           and  c
1389: 00           nop
138a: a0           and  b
138b: 00           nop
138c: 9f           sbc  a,a
138d: 00           nop
138e: 9e           sbc  a,(hl)
138f: 00           nop
1390: 9d           sbc  a,l
1391: 00           nop
1392: 9c           sbc  a,h
1393: 00           nop
1394: a4           and  h
1395: 00           nop
1396: a3           and  e
1397: 00           nop
1398: a2           and  d
1399: 00           nop
139a: a1           and  c
139b: 00           nop
139c: a0           and  b
139d: 00           nop
139e: 9f           sbc  a,a
139f: 00           nop
13a0: 9e           sbc  a,(hl)
13a1: 00           nop
13a2: 9d           sbc  a,l
13a3: 00           nop
13a4: 9c           sbc  a,h
13a5: 00           nop
13a6: a4           and  h
13a7: 00           nop
13a8: a3           and  e
13a9: 00           nop
13aa: a2           and  d
13ab: 00           nop
13ac: a1           and  c
13ad: 00           nop
13ae: a0           and  b
13af: 00           nop
13b0: 9f           sbc  a,a
13b1: 00           nop
13b2: 9e           sbc  a,(hl)
13b3: 00           nop
13b4: 9d           sbc  a,l
13b5: 00           nop
13b6: 9c           sbc  a,h
13b7: 00           nop
13b8: 47           ld   b,a
13b9: 00           nop
13ba: 46           ld   b,(hl)
13bb: 00           nop
13bc: 45           ld   b,l
13bd: 00           nop
13be: 02           ld   (bc),a
13bf: 00           nop
13c0: 01 00 99     ld   bc,$9900
13c3: 00           nop
13c4: 9e           sbc  a,(hl)
13c5: 00           nop
13c6: 9d           sbc  a,l
13c7: 00           nop
13c8: 9c           sbc  a,h
13c9: 00           nop
13ca: a4           and  h
13cb: 00           nop
13cc: a3           and  e
13cd: 00           nop
13ce: a2           and  d
13cf: 00           nop
13d0: a1           and  c
13d1: 00           nop
13d2: a0           and  b
13d3: 00           nop
13d4: 9f           sbc  a,a
13d5: 00           nop
13d6: 9e           sbc  a,(hl)
13d7: 00           nop
13d8: 9d           sbc  a,l
13d9: 00           nop
13da: 9b           sbc  a,e
13db: 00           nop
13dc: 9a           sbc  a,d
13dd: 00           nop
13de: 0f           rrca
13df: 00           nop
13e0: 0f           rrca
13e1: 00           nop
13e2: 0f           rrca
13e3: 00           nop
13e4: 0f           rrca
13e5: 00           nop
13e6: 0f           rrca
13e7: 00           nop
13e8: 0f           rrca
13e9: 00           nop
13ea: 0f           rrca
13eb: 00           nop
13ec: 0f           rrca
13ed: 00           nop
13ee: 0f           rrca
13ef: 00           nop
13f0: 0f           rrca
13f1: 00           nop
13f2: bf           cp   a
13f3: 12           ld   (de),a
13f4: be           cp   (hl)
13f5: 12           ld   (de),a
13f6: bf           cp   a
13f7: 12           ld   (de),a
13f8: be           cp   (hl)
13f9: 12           ld   (de),a
13fa: bf           cp   a
13fb: 12           ld   (de),a
13fc: be           cp   (hl)
13fd: 12           ld   (de),a
13fe: bf           cp   a
13ff: 12           ld   (de),a
1400: be           cp   (hl)
1401: 12           ld   (de),a
1402: af           xor  a
1403: 00           nop
1404: 0f           rrca
1405: 00           nop
1406: af           xor  a
1407: 00           nop
1408: 0f           rrca
1409: 00           nop
140a: af           xor  a
140b: 00           nop
140c: 0f           rrca
140d: 00           nop
140e: 0f           rrca
140f: 00           nop
1410: 0f           rrca
1411: 00           nop
1412: 0f           rrca
1413: 00           nop
1414: 0f           rrca
1415: 00           nop
1416: 0f           rrca
1417: 00           nop
1418: 0f           rrca
1419: 00           nop
141a: 0f           rrca
141b: 00           nop
141c: ae           xor  (hl)
141d: 00           nop
141e: ad           xor  l
141f: 00           nop
1420: ac           xor  h
1421: 00           nop
1422: 0e 00        ld   c,$00
1424: 0e 00        ld   c,$00
1426: 42           ld   b,d
1427: 00           nop
1428: 41           ld   b,c
1429: 00           nop
142a: 40           ld   b,b
142b: 00           nop
142c: 0b           dec  bc
142d: 00           nop
142e: 0a           ld   a,(bc)
142f: 00           nop
1430: d7           rst  $10
1431: 00           nop
1432: d6 00        sub  $00
1434: 09           add  hl,bc
1435: 00           nop
1436: 08           ex   af,af'
1437: 00           nop
1438: d5           push de
1439: 00           nop
143a: d4 00 07     call nc,$0700
143d: 00           nop
143e: 06 00        ld   b,$00
1440: d7           rst  $10
1441: 00           nop
1442: d6 00        sub  $00
1444: 09           add  hl,bc
1445: 00           nop
1446: 08           ex   af,af'
1447: 00           nop
1448: 83           add  a,e
1449: 00           nop
144a: 82           add  a,d
144b: 00           nop
144c: 0d           dec  c
144d: 00           nop
144e: 0d           dec  c
144f: 00           nop
1450: 0d           dec  c
1451: 00           nop
1452: 0d           dec  c
1453: 00           nop
1454: 0d           dec  c
1455: 00           nop
1456: 0d           dec  c
1457: 00           nop
1458: 0d           dec  c
1459: 00           nop
145a: 0d           dec  c
145b: 00           nop
145c: 0d           dec  c
145d: 00           nop
145e: 0d           dec  c
145f: 00           nop
1460: 0d           dec  c
1461: 00           nop
1462: 0d           dec  c
1463: 00           nop
1464: 0d           dec  c
1465: 00           nop
1466: 0d           dec  c
1467: 00           nop
1468: 0d           dec  c
1469: 00           nop
146a: 0d           dec  c
146b: 00           nop
146c: 0d           dec  c
146d: 00           nop
146e: 0d           dec  c
146f: 00           nop
1470: 0d           dec  c
1471: 00           nop
1472: 0d           dec  c
1473: 00           nop
1474: 0d           dec  c
1475: 00           nop
1476: 0d           dec  c
1477: 00           nop
1478: 0d           dec  c
1479: 00           nop
147a: 0d           dec  c
147b: 00           nop
147c: 0d           dec  c
147d: 00           nop
147e: 0d           dec  c
147f: 00           nop
1480: 0d           dec  c
1481: 00           nop
1482: 0d           dec  c
1483: 00           nop
1484: 0d           dec  c
1485: 00           nop
1486: 0d           dec  c
1487: 00           nop
1488: 0d           dec  c
1489: 00           nop
148a: 0d           dec  c
148b: 00           nop
148c: 0d           dec  c
148d: 00           nop
148e: 0d           dec  c
148f: 00           nop
1490: 0d           dec  c
1491: 00           nop
1492: 0d           dec  c
1493: 00           nop
1494: 0d           dec  c
1495: 00           nop
1496: 0d           dec  c
1497: 00           nop
1498: 0d           dec  c
1499: 00           nop
149a: 0d           dec  c
149b: 00           nop
149c: 0d           dec  c
149d: 00           nop
149e: 3c           inc  a
149f: 00           nop
14a0: 3b           dec  sp
14a1: 00           nop
14a2: 3a 00 39     ld   a,($3900)
14a5: 00           nop
14a6: 38 00        jr   c,$14A8
14a8: 37           scf
14a9: 00           nop
14aa: 36 00        ld   (hl),$00
14ac: 35           dec  (hl)
14ad: 00           nop
14ae: 34           inc  (hl)
14af: 00           nop
14b0: 33           inc  sp
14b1: 00           nop
14b2: 32 00 3f     ld   ($3F00),a
14b5: 00           nop
14b6: 3e 00        ld   a,$00
14b8: 3d           dec  a
14b9: 00           nop
14ba: 0d           dec  c
14bb: 00           nop
14bc: 0d           dec  c
14bd: 00           nop
14be: 0d           dec  c
14bf: 00           nop
14c0: 81           add  a,c
14c1: 00           nop
14c2: 80           add  a,b
14c3: 00           nop
14c4: 7f           ld   a,a
14c5: 00           nop
14c6: 0b           dec  bc
14c7: 00           nop
14c8: 0a           ld   a,(bc)
14c9: 00           nop
14ca: d7           rst  $10
14cb: 00           nop
14cc: d6 00        sub  $00
14ce: 07           rlca
14cf: 00           nop
14d0: 06 00        ld   b,$00
14d2: 21 00 20     ld   hl,$2000
14d5: 00           nop
14d6: 1f           rra
14d7: 00           nop
14d8: 1e 00        ld   e,$00
14da: 03           inc  bc
14db: 00           nop
14dc: 47           ld   b,a
14dd: 12           ld   (de),a
14de: 46           ld   b,(hl)
14df: 12           ld   (de),a
14e0: 45           ld   b,l
14e1: 12           ld   (de),a
14e2: 05           dec  b
14e3: 00           nop
14e4: 04           inc  b
14e5: 00           nop
14e6: 03           inc  bc
14e7: 00           nop
14e8: 02           ld   (bc),a
14e9: 00           nop
14ea: 01 00 00     ld   bc,$0000
14ed: 00           nop
14ee: 05           dec  b
14ef: 0c           inc  c
14f0: 04           inc  b
14f1: 0c           inc  c
14f2: 03           inc  bc
14f3: 0c           inc  c
14f4: 02           ld   (bc),a
14f5: 0c           inc  c
14f6: 01 0c 00     ld   bc,$000C
14f9: 0c           inc  c
14fa: 47           ld   b,a
14fb: 00           nop
14fc: 46           ld   b,(hl)
14fd: 00           nop
14fe: 45           ld   b,l
14ff: 00           nop
1500: 02           ld   (bc),a
1501: 06 01        ld   b,$01
1503: 06 00        ld   b,$00
1505: 06 05        ld   b,$05
1507: 12           ld   (de),a
1508: 04           inc  b
1509: 12           ld   (de),a
150a: 03           inc  bc
150b: 12           ld   (de),a
150c: 02           ld   (bc),a
150d: 12           ld   (de),a
150e: 01 12 00     ld   bc,$0012
1511: 12           ld   (de),a
1512: 47           ld   b,a
1513: 12           ld   (de),a
1514: 46           ld   b,(hl)
1515: 12           ld   (de),a
1516: 45           ld   b,l
1517: 12           ld   (de),a
1518: 05           dec  b
1519: 00           nop
151a: 04           inc  b
151b: 00           nop
151c: 03           inc  bc
151d: 00           nop
151e: 02           ld   (bc),a
151f: 00           nop
1520: 01 00 00     ld   bc,$0000
1523: 00           nop
1524: 47           ld   b,a
1525: 06 46        ld   b,$46
1527: 06 45        ld   b,$45
1529: 06 05        ld   b,$05
152b: 12           ld   (de),a
152c: 04           inc  b
152d: 12           ld   (de),a
152e: 03           inc  bc
152f: 12           ld   (de),a
1530: 02           ld   (bc),a
1531: 00           nop
1532: 01 00 00     ld   bc,$0000
1535: 00           nop
1536: 47           ld   b,a
1537: 12           ld   (de),a
1538: 46           ld   b,(hl)
1539: 12           ld   (de),a
153a: 45           ld   b,l
153b: 12           ld   (de),a
153c: 05           dec  b
153d: 12           ld   (de),a
153e: 04           inc  b
153f: 12           ld   (de),a
1540: 03           inc  bc
1541: 12           ld   (de),a
1542: 02           ld   (bc),a
1543: 00           nop
1544: 01 00 00     ld   bc,$0000
1547: 00           nop
1548: 02           ld   (bc),a
1549: 00           nop
154a: 01 00 00     ld   bc,$0000
154d: 00           nop
154e: 47           ld   b,a
154f: 06 46        ld   b,$46
1551: 06 45        ld   b,$45
1553: 06 05        ld   b,$05
1555: 06 04        ld   b,$04
1557: 06 03        ld   b,$03
1559: 06 02        ld   b,$02
155b: 00           nop
155c: 01 00 00     ld   bc,$0000
155f: 00           nop
1560: 47           ld   b,a
1561: 00           nop
1562: 46           ld   b,(hl)
1563: 00           nop
1564: 45           ld   b,l
1565: 00           nop
1566: 05           dec  b
1567: 00           nop
1568: 04           inc  b
1569: 00           nop
156a: 03           inc  bc
156b: 00           nop
156c: 02           ld   (bc),a
156d: 00           nop
156e: 01 00 00     ld   bc,$0000
1571: 00           nop
1572: 05           dec  b
1573: 00           nop
1574: 04           inc  b
1575: 00           nop
1576: 03           inc  bc
1577: 00           nop
1578: 02           ld   (bc),a
1579: 00           nop
157a: 01 00 00     ld   bc,$0000
157d: 00           nop
157e: 47           ld   b,a
157f: 00           nop
1580: 46           ld   b,(hl)
1581: 00           nop
1582: 45           ld   b,l
1583: 00           nop
1584: 05           dec  b
1585: 00           nop
1586: 04           inc  b
1587: 00           nop
1588: 03           inc  bc
1589: 00           nop
158a: 02           ld   (bc),a
158b: 00           nop
158c: 01 00 00     ld   bc,$0000
158f: 00           nop
1590: 47           ld   b,a
1591: 00           nop
1592: 46           ld   b,(hl)
1593: 00           nop
1594: 45           ld   b,l
1595: 00           nop
1596: d3 00        out  ($00),a
1598: d2 00 c2     jp   nc,$C200
159b: 07           rlca
159c: f0           ret  p
159d: 00           nop
159e: c2 07 c2     jp   nz,$C207
15a1: 07           rlca
15a2: c2 07 f0     jp   nz,$F007
15a5: 00           nop
15a6: c2 07 c2     jp   nz,$C207
15a9: 07           rlca
15aa: c2 07 f0     jp   nz,$F007
15ad: 00           nop
15ae: c2 07 c2     jp   nz,$C207
15b1: 07           rlca
15b2: c2 07 f1     jp   nz,$F107
15b5: 00           nop
15b6: f1           pop  af
15b7: 00           nop
15b8: f1           pop  af
15b9: 00           nop
15ba: f1           pop  af
15bb: 00           nop
15bc: c2 07 c2     jp   nz,$C207
15bf: 07           rlca
15c0: ba           cp   d
15c1: 00           nop
15c2: b9           cp   c
15c3: 00           nop
15c4: 0d           dec  c
15c5: 00           nop
15c6: 0d           dec  c
15c7: 00           nop
15c8: 0d           dec  c
15c9: 00           nop
15ca: 0d           dec  c
15cb: 00           nop
15cc: 0d           dec  c
15cd: 00           nop
15ce: 0d           dec  c
15cf: 00           nop
15d0: 0d           dec  c
15d1: 00           nop
15d2: 0d           dec  c
15d3: 00           nop
15d4: 0d           dec  c
15d5: 00           nop
15d6: 0d           dec  c
15d7: 00           nop
15d8: 0d           dec  c
15d9: 00           nop
15da: 0d           dec  c
15db: 00           nop
15dc: 81           add  a,c
15dd: 00           nop
15de: 80           add  a,b
15df: 00           nop
15e0: 7f           ld   a,a
15e1: 00           nop
15e2: 0b           dec  bc
15e3: 00           nop
15e4: 0a           ld   a,(bc)
15e5: 00           nop
15e6: d7           rst  $10
15e7: 00           nop
15e8: d6 00        sub  $00
15ea: 07           rlca
15eb: 00           nop
15ec: 06 00        ld   b,$00
15ee: d5           push de
15ef: 00           nop
15f0: d4 00 09     call nc,$0900
15f3: 00           nop
15f4: 08           ex   af,af'
15f5: 00           nop
15f6: d7           rst  $10
15f7: 00           nop
15f8: d6 00        sub  $00
15fa: 0b           dec  bc
15fb: 00           nop
15fc: 0a           ld   a,(bc)
15fd: 00           nop
15fe: d5           push de
15ff: 00           nop
1600: d4 00 07     call nc,$0700
1603: 00           nop
1604: 06 00        ld   b,$00
1606: 44           ld   b,h
1607: 00           nop
1608: 43           ld   b,e
1609: 00           nop
160a: f3           di
160b: 00           nop
160c: f3           di
160d: 00           nop
160e: f3           di
160f: 00           nop
1610: 97           sub  a
1611: 00           nop
1612: 98           sbc  a,b
1613: 00           nop
1614: 98           sbc  a,b
1615: 06 97        ld   b,$97
1617: 00           nop
1618: 97           sub  a
1619: 00           nop
161a: 98           sbc  a,b
161b: 12           ld   (de),a
161c: 8a           adc  a,d
161d: 09           add  hl,bc
161e: 89           adc  a,c
161f: 09           add  hl,bc
1620: 88           adc  a,b
1621: 09           add  hl,bc
1622: 97           sub  a
1623: 03           inc  bc
1624: 98           sbc  a,b
1625: 03           inc  bc
1626: 97           sub  a
1627: 03           inc  bc
1628: 98           sbc  a,b
1629: 15           dec  d
162a: 97           sub  a
162b: 03           inc  bc
162c: 87           add  a,a
162d: 03           inc  bc
162e: 86           add  a,(hl)
162f: 03           inc  bc
1630: 85           add  a,l
1631: 03           inc  bc
1632: 84           add  a,h
1633: 03           inc  bc
1634: 97           sub  a
1635: 00           nop
1636: 97           sub  a
1637: 00           nop
1638: 98           sbc  a,b
1639: 06 97        ld   b,$97
163b: 00           nop
163c: 87           add  a,a
163d: 06 86        ld   b,$86
163f: 06 85        ld   b,$85
1641: 06 84        ld   b,$84
1643: 06 98        ld   b,$98
1645: 0f           rrca
1646: 97           sub  a
1647: 09           add  hl,bc
1648: 98           sbc  a,b
1649: 09           add  hl,bc
164a: 97           sub  a
164b: 09           add  hl,bc
164c: 87           add  a,a
164d: 09           add  hl,bc
164e: 86           add  a,(hl)
164f: 09           add  hl,bc
1650: 85           add  a,l
1651: 09           add  hl,bc
1652: 84           add  a,h
1653: 09           add  hl,bc
1654: 97           sub  a
1655: 00           nop
1656: 97           sub  a
1657: 00           nop
1658: 98           sbc  a,b
1659: 0c           inc  c
165a: 97           sub  a
165b: 00           nop
165c: 98           sbc  a,b
165d: 00           nop
165e: 97           sub  a
165f: 00           nop
1660: 87           add  a,a
1661: 00           nop
1662: 86           add  a,(hl)
1663: 00           nop
1664: 85           add  a,l
1665: 00           nop
1666: 84           add  a,h
1667: 00           nop
1668: 97           sub  a
1669: 03           inc  bc
166a: 97           sub  a
166b: 03           inc  bc
166c: 98           sbc  a,b
166d: 0f           rrca
166e: 98           sbc  a,b
166f: 09           add  hl,bc
1670: 97           sub  a
1671: 03           inc  bc
1672: 97           sub  a
1673: 03           inc  bc
1674: 97           sub  a
1675: 03           inc  bc
1676: 87           add  a,a
1677: 15           dec  d
1678: 86           add  a,(hl)
1679: 15           dec  d
167a: 85           add  a,l
167b: 15           dec  d
167c: 84           add  a,h
167d: 15           dec  d
167e: 97           sub  a
167f: 00           nop
1680: 97           sub  a
1681: 00           nop
1682: 97           sub  a
1683: 00           nop
1684: 98           sbc  a,b
1685: 00           nop
1686: 97           sub  a
1687: 00           nop
1688: 98           sbc  a,b
1689: 12           ld   (de),a
168a: 8a           adc  a,d
168b: 03           inc  bc
168c: 89           adc  a,c
168d: 03           inc  bc
168e: 88           adc  a,b
168f: 03           inc  bc
1690: 97           sub  a
1691: 03           inc  bc
1692: 97           sub  a
1693: 03           inc  bc
1694: 98           sbc  a,b
1695: 03           inc  bc
1696: 98           sbc  a,b
1697: 0f           rrca
1698: 97           sub  a
1699: 03           inc  bc
169a: 98           sbc  a,b
169b: 1b           dec  de
169c: f3           di
169d: 03           inc  bc
169e: f3           di
169f: 03           inc  bc
16a0: f2 03 42     jp   p,$4203
16a3: 00           nop
16a4: 41           ld   b,c
16a5: 00           nop
16a6: 40           ld   b,b
16a7: 00           nop
16a8: 0b           dec  bc
16a9: 00           nop
16aa: 0a           ld   a,(bc)
16ab: 00           nop
16ac: d7           rst  $10
16ad: 00           nop
16ae: d6 00        sub  $00
16b0: 09           add  hl,bc
16b1: 00           nop
16b2: 08           ex   af,af'
16b3: 00           nop
16b4: d5           push de
16b5: 00           nop
16b6: d4 00 07     call nc,$0700
16b9: 00           nop
16ba: 06 00        ld   b,$00
16bc: 83           add  a,e
16bd: 00           nop
16be: 82           add  a,d
16bf: 00           nop
16c0: 0d           dec  c
16c1: 00           nop
16c2: 0d           dec  c
16c3: 00           nop
16c4: 0d           dec  c
16c5: 00           nop
16c6: 0d           dec  c
16c7: 00           nop
16c8: 0d           dec  c
16c9: 00           nop
16ca: 0d           dec  c
16cb: 00           nop
16cc: ff           rst  $38
16cd: 03           inc  bc
16ce: fe 03        cp   $03
16d0: fd           db   $fd
16d1: 03           inc  bc
16d2: fc 03 6d     call m,$6D03
16d5: 03           inc  bc
16d6: 6c           ld   l,h
16d7: 03           inc  bc
16d8: 6b           ld   l,e
16d9: 03           inc  bc
16da: 6a           ld   l,d
16db: 03           inc  bc
16dc: 6d           ld   l,l
16dd: 03           inc  bc
16de: 6c           ld   l,h
16df: 03           inc  bc
16e0: 6b           ld   l,e
16e1: 03           inc  bc
16e2: 6a           ld   l,d
16e3: 03           inc  bc
16e4: 5d           ld   e,l
16e5: 03           inc  bc
16e6: 5c           ld   e,h
16e7: 03           inc  bc
16e8: 5b           ld   e,e
16e9: 03           inc  bc
16ea: 5a           ld   e,d
16eb: 03           inc  bc
16ec: 6d           ld   l,l
16ed: 07           rlca
16ee: 6c           ld   l,h
16ef: 07           rlca
16f0: 6b           ld   l,e
16f1: 07           rlca
16f2: 6a           ld   l,d
16f3: 07           rlca
16f4: 69           ld   l,c
16f5: 0b           dec  bc
16f6: 68           ld   l,b
16f7: 0b           dec  bc
16f8: 67           ld   h,a
16f9: 0b           dec  bc
16fa: 66           ld   h,(hl)
16fb: 0b           dec  bc
16fc: 61           ld   h,c
16fd: 0b           dec  bc
16fe: 60           ld   h,b
16ff: 0b           dec  bc
1700: 5f           ld   e,a
1701: 0b           dec  bc
1702: 5e           ld   e,(hl)
1703: 0b           dec  bc
1704: 61           ld   h,c
1705: 0b           dec  bc
1706: 60           ld   h,b
1707: 0b           dec  bc
1708: 5f           ld   e,a
1709: 0b           dec  bc
170a: 5e           ld   e,(hl)
170b: 0b           dec  bc
170c: 65           ld   h,l
170d: 07           rlca
170e: 64           ld   h,h
170f: 07           rlca
1710: 63           ld   h,e
1711: 07           rlca
1712: 62           ld   h,d
1713: 07           rlca
1714: 6d           ld   l,l
1715: 03           inc  bc
1716: 6c           ld   l,h
1717: 03           inc  bc
1718: 6b           ld   l,e
1719: 03           inc  bc
171a: 6a           ld   l,d
171b: 03           inc  bc
171c: fb           ei
171d: 03           inc  bc
171e: fa 03 f9     jp   m,$F903
1721: 03           inc  bc
1722: f8           ret  m
1723: 03           inc  bc
1724: 0d           dec  c
1725: 00           nop
1726: 0d           dec  c
1727: 00           nop
1728: 0d           dec  c
1729: 00           nop
172a: 0d           dec  c
172b: 00           nop
172c: 0d           dec  c
172d: 00           nop
172e: 0d           dec  c
172f: 00           nop
1730: 0d           dec  c
1731: 00           nop
1732: 0d           dec  c
1733: 00           nop
1734: 0d           dec  c
1735: 00           nop
1736: 0d           dec  c
1737: 00           nop
1738: 72           ld   (hl),d
1739: 15           dec  d
173a: 71           ld   (hl),c
173b: 15           dec  d
173c: 70           ld   (hl),b
173d: 15           dec  d
173e: 6f           ld   l,a
173f: 15           dec  d
1740: 6e           ld   l,(hl)
1741: 15           dec  d
1742: 0e 00        ld   c,$00
1744: 0e 00        ld   c,$00
1746: 0e 00        ld   c,$00
1748: 0e 00        ld   c,$00
174a: 0e 00        ld   c,$00
174c: 30 00        jr   nc,$174E
174e: 2f           cpl
174f: 00           nop
1750: 2e 00        ld   l,$00
1752: 2d           dec  l
1753: 00           nop
1754: 2c           inc  l
1755: 00           nop
1756: 2b           dec  hl
1757: 00           nop
1758: 0d           dec  c
1759: 00           nop
175a: 0d           dec  c
175b: 00           nop
175c: 0d           dec  c
175d: 00           nop
175e: 0d           dec  c
175f: 00           nop
1760: 0d           dec  c
1761: 00           nop
1762: 0d           dec  c
1763: 00           nop
1764: 0d           dec  c
1765: 00           nop
1766: 0d           dec  c
1767: 00           nop
1768: 0d           dec  c
1769: 00           nop
176a: 0d           dec  c
176b: 00           nop
176c: 0d           dec  c
176d: 06 0d        ld   b,$0D
176f: 06 96        ld   b,$96
1771: 06 95        ld   b,$95
1773: 06 94        ld   b,$94
1775: 06 93        ld   b,$93
1777: 06 13        ld   b,$13
1779: 06 12        ld   b,$12
177b: 06 78        ld   b,$78
177d: 02           ld   (bc),a
177e: 77           ld   (hl),a
177f: 02           ld   (bc),a
1780: 76           halt
1781: 02           ld   (bc),a
1782: 75           ld   (hl),l
1783: 02           ld   (bc),a
1784: 74           ld   (hl),h
1785: 02           ld   (bc),a
1786: 73           ld   (hl),e
1787: 02           ld   (bc),a
1788: 13           inc  de
1789: 02           ld   (bc),a
178a: 12           ld   (de),a
178b: 02           ld   (bc),a
178c: 78           ld   a,b
178d: 1c           inc  e
178e: 77           ld   (hl),a
178f: 1c           inc  e
1790: 74           ld   (hl),h
1791: 00           nop
1792: 73           ld   (hl),e
1793: 00           nop
1794: 13           inc  de
1795: 00           nop
1796: 12           ld   (de),a
1797: 00           nop
1798: 11 00 10     ld   de,$1000
179b: 00           nop
179c: 3f           ccf
179d: 00           nop
179e: 3e 00        ld   a,$00
17a0: 3d           dec  a
17a1: 00           nop
17a2: 0d           dec  c
17a3: 00           nop
17a4: 0d           dec  c
17a5: 00           nop
17a6: 0d           dec  c
17a7: 00           nop
17a8: 0d           dec  c
17a9: 00           nop
17aa: ff           rst  $38
17ab: 16 fe        ld   d,$FE
17ad: 16 fd        ld   d,$FD
17af: 16 fc        ld   d,$FC
17b1: 16 6d        ld   d,$6D
17b3: 16 6c        ld   d,$6C
17b5: 16 6b        ld   d,$6B
17b7: 16 6a        ld   d,$6A
17b9: 16 69        ld   d,$69
17bb: 1a           ld   a,(de)
17bc: 68           ld   l,b
17bd: 1a           ld   a,(de)
17be: 67           ld   h,a
17bf: 1a           ld   a,(de)
17c0: 66           ld   h,(hl)
17c1: 1a           ld   a,(de)
17c2: 61           ld   h,c
17c3: 1a           ld   a,(de)
17c4: 60           ld   h,b
17c5: 1a           ld   a,(de)
17c6: 5f           ld   e,a
17c7: 1a           ld   a,(de)
17c8: 5e           ld   e,(hl)
17c9: 1a           ld   a,(de)
17ca: 65           ld   h,l
17cb: 1a           ld   a,(de)
17cc: 64           ld   h,h
17cd: 1a           ld   a,(de)
17ce: 63           ld   h,e
17cf: 1a           ld   a,(de)
17d0: 62           ld   h,d
17d1: 1a           ld   a,(de)
17d2: 6d           ld   l,l
17d3: 16 6c        ld   d,$6C
17d5: 16 6b        ld   d,$6B
17d7: 16 6a        ld   d,$6A
17d9: 16 fb        ld   d,$FB
17db: 16 fa        ld   d,$FA
17dd: 16 f9        ld   d,$F9
17df: 16 f8        ld   d,$F8
17e1: 16 0d        ld   d,$0D
17e3: 00           nop
17e4: 0d           dec  c
17e5: 00           nop
17e6: 0d           dec  c
17e7: 00           nop
17e8: 0d           dec  c
17e9: 00           nop
17ea: 81           add  a,c
17eb: 00           nop
17ec: 80           add  a,b
17ed: 00           nop
17ee: 7f           ld   a,a
17ef: 00           nop
17f0: 0b           dec  bc
17f1: 00           nop
17f2: 0a           ld   a,(bc)
17f3: 00           nop
17f4: d5           push de
17f5: 00           nop
17f6: d4 00 09     call nc,$0900
17f9: 00           nop
17fa: 08           ex   af,af'
17fb: 00           nop
17fc: d7           rst  $10
17fd: 00           nop
17fe: d6 00        sub  $00
1800: 07           rlca
1801: 00           nop
1802: 06 00        ld   b,$00
1804: d5           push de
1805: 00           nop
1806: d4 00 0b     call nc,$0B00
1809: 00           nop
180a: 0a           ld   a,(bc)
180b: 00           nop
180c: 21 00 20     ld   hl,$2000
180f: 00           nop
1810: 1f           rra
1811: 00           nop
1812: 1e 00        ld   e,$00
1814: 1d           dec  e
1815: 00           nop
1816: 1c           inc  e
1817: 00           nop
1818: 1b           dec  de
1819: 00           nop
181a: 1a           ld   a,(de)
181b: 00           nop
181c: 0b           dec  bc
181d: 00           nop
181e: 0a           ld   a,(bc)
181f: 00           nop
1820: d5           push de
1821: 00           nop
1822: d4 00 09     call nc,$0900
1825: 00           nop
1826: 08           ex   af,af'
1827: 00           nop
1828: 83           add  a,e
1829: 00           nop
182a: 82           add  a,d
182b: 00           nop
182c: 0d           dec  c
182d: 00           nop
182e: 0d           dec  c
182f: 00           nop
1830: 0d           dec  c
1831: 00           nop
1832: 0d           dec  c
1833: 00           nop
1834: 0d           dec  c
1835: 00           nop
1836: 0d           dec  c
1837: 00           nop
1838: 0d           dec  c
1839: 00           nop
183a: 0d           dec  c
183b: 00           nop
183c: 0d           dec  c
183d: 00           nop
183e: 0d           dec  c
183f: 00           nop
1840: 0d           dec  c
1841: 00           nop
1842: 0d           dec  c
1843: 00           nop
1844: 5d           ld   e,l
1845: 07           rlca
1846: 5c           ld   e,h
1847: 07           rlca
1848: 5b           ld   e,e
1849: 07           rlca
184a: 5a           ld   e,d
184b: 07           rlca
184c: 6d           ld   l,l
184d: 0b           dec  bc
184e: 6c           ld   l,h
184f: 0b           dec  bc
1850: 6b           ld   l,e
1851: 0b           dec  bc
1852: 6a           ld   l,d
1853: 0b           dec  bc
1854: 6d           ld   l,l
1855: 0f           rrca
1856: 6c           ld   l,h
1857: 0f           rrca
1858: 6b           ld   l,e
1859: 0f           rrca
185a: 6a           ld   l,d
185b: 0f           rrca
185c: 6d           ld   l,l
185d: 0f           rrca
185e: 6c           ld   l,h
185f: 0f           rrca
1860: 6b           ld   l,e
1861: 0f           rrca
1862: 6a           ld   l,d
1863: 0f           rrca
1864: 0d           dec  c
1865: 00           nop
1866: 0d           dec  c
1867: 00           nop
1868: 0d           dec  c
1869: 00           nop
186a: 0d           dec  c
186b: 00           nop
186c: 0d           dec  c
186d: 00           nop
186e: 0d           dec  c
186f: 00           nop
1870: 0d           dec  c
1871: 00           nop
1872: 0d           dec  c
1873: 00           nop
1874: 0d           dec  c
1875: 00           nop
1876: 31 00 0d     ld   sp,$0D00
1879: 00           nop
187a: 0d           dec  c
187b: 00           nop
187c: 0d           dec  c
187d: 00           nop
187e: 72           ld   (hl),d
187f: 00           nop
1880: 71           ld   (hl),c
1881: 00           nop
1882: 70           ld   (hl),b
1883: 00           nop
1884: 6f           ld   l,a
1885: 00           nop
1886: 6e           ld   l,(hl)
1887: 00           nop
1888: 0e 00        ld   c,$00
188a: 0e 00        ld   c,$00
188c: 0e 00        ld   c,$00
188e: 0e 00        ld   c,$00
1890: 0e 00        ld   c,$00
1892: 0e 00        ld   c,$00
1894: 0e 00        ld   c,$00
1896: 0e 00        ld   c,$00
1898: 0e 00        ld   c,$00
189a: 0e 00        ld   c,$00
189c: 0e 00        ld   c,$00
189e: 0e 00        ld   c,$00
18a0: 0e 00        ld   c,$00
18a2: 0e 00        ld   c,$00
18a4: 0e 00        ld   c,$00
18a6: 0e 00        ld   c,$00
18a8: 0e 00        ld   c,$00
18aa: 0e 00        ld   c,$00
18ac: af           xor  a
18ad: 00           nop
18ae: 0f           rrca
18af: 00           nop
18b0: b6           or   (hl)
18b1: 00           nop
18b2: b6           or   (hl)
18b3: 00           nop
18b4: b6           or   (hl)
18b5: 00           nop
18b6: b5           or   l
18b7: 00           nop
18b8: b4           or   h
18b9: 00           nop
18ba: b6           or   (hl)
18bb: 00           nop
18bc: b6           or   (hl)
18bd: 00           nop
18be: b6           or   (hl)
18bf: 00           nop
18c0: 0f           rrca
18c1: 00           nop
18c2: b3           or   e
18c3: 00           nop
18c4: b7           or   a
18c5: 00           nop
18c6: b7           or   a
18c7: 00           nop
18c8: b7           or   a
18c9: 00           nop
18ca: b7           or   a
18cb: 00           nop
18cc: b7           or   a
18cd: 00           nop
18ce: b7           or   a
18cf: 00           nop
18d0: b7           or   a
18d1: 00           nop
18d2: b7           or   a
18d3: 00           nop
18d4: b7           or   a
18d5: 00           nop
18d6: 27           daa
18d7: 00           nop
18d8: b8           cp   b
18d9: 00           nop
18da: b8           cp   b
18db: 00           nop
18dc: b8           cp   b
18dd: 00           nop
18de: b8           cp   b
18df: 00           nop
18e0: 26 00        ld   h,$00
18e2: 0e 00        ld   c,$00
18e4: 0e 00        ld   c,$00
18e6: 0e 00        ld   c,$00
18e8: 0e 00        ld   c,$00
18ea: 0e 00        ld   c,$00
18ec: 0e 00        ld   c,$00
18ee: 0e 00        ld   c,$00
18f0: 0e 00        ld   c,$00
18f2: 0e 00        ld   c,$00
18f4: 0e 00        ld   c,$00
18f6: 0e 00        ld   c,$00
18f8: 0e 00        ld   c,$00
18fa: 0e 00        ld   c,$00
18fc: 0e 00        ld   c,$00
18fe: 0e 00        ld   c,$00
1900: 0e 00        ld   c,$00
1902: 0e 00        ld   c,$00
1904: 0e 00        ld   c,$00
1906: 0e 00        ld   c,$00
1908: 0e 00        ld   c,$00
190a: 0e 00        ld   c,$00
190c: 0e 00        ld   c,$00
190e: 42           ld   b,d
190f: 00           nop
1910: 41           ld   b,c
1911: 00           nop
1912: 40           ld   b,b
1913: 00           nop
1914: 0b           dec  bc
1915: 00           nop
1916: 0a           ld   a,(bc)
1917: 00           nop
1918: d7           rst  $10
1919: 00           nop
191a: d6 00        sub  $00
191c: 09           add  hl,bc
191d: 00           nop
191e: 08           ex   af,af'
191f: 00           nop
1920: d5           push de
1921: 00           nop
1922: d4 00 07     call nc,$0700
1925: 00           nop
1926: 06 00        ld   b,$00
1928: 21 00 20     ld   hl,$2000
192b: 00           nop
192c: 1f           rra
192d: 00           nop
192e: 1e 00        ld   e,$00
1930: 03           inc  bc
1931: 00           nop
1932: 02           ld   (bc),a
1933: 00           nop
1934: 01 00 00     ld   bc,$0000
1937: 00           nop
1938: 47           ld   b,a
1939: 12           ld   (de),a
193a: 46           ld   b,(hl)
193b: 12           ld   (de),a
193c: 45           ld   b,l
193d: 12           ld   (de),a
193e: 05           dec  b
193f: 12           ld   (de),a
1940: 04           inc  b
1941: 12           ld   (de),a
1942: 03           inc  bc
1943: 12           ld   (de),a
1944: 02           ld   (bc),a
1945: 00           nop
1946: 01 00 00     ld   bc,$0000
1949: 00           nop
194a: 05           dec  b
194b: 00           nop
194c: 04           inc  b
194d: 00           nop
194e: 1d           dec  e
194f: 00           nop
1950: 1c           inc  e
1951: 00           nop
1952: 1b           dec  de
1953: 00           nop
1954: 1a           ld   a,(de)
1955: 00           nop
1956: 0b           dec  bc
1957: 00           nop
1958: 0a           ld   a,(bc)
1959: 00           nop
195a: d5           push de
195b: 00           nop
195c: d4 00 09     call nc,$0900
195f: 00           nop
1960: 08           ex   af,af'
1961: 00           nop
1962: d7           rst  $10
1963: 00           nop
1964: d6 00        sub  $00
1966: 09           add  hl,bc
1967: 00           nop
1968: 08           ex   af,af'
1969: 00           nop
196a: d5           push de
196b: 00           nop
196c: d4 00 07     call nc,$0700
196f: 00           nop
1970: 06 00        ld   b,$00
1972: e2 00 df     jp   po,$DF00
1975: 04           inc  b
1976: df           rst  $18
1977: 0a           ld   a,(bc)
1978: e1           pop  hl
1979: 00           nop
197a: e0           ret  po
197b: 00           nop
197c: e1           pop  hl
197d: 00           nop
197e: e0           ret  po
197f: 00           nop
1980: e1           pop  hl
1981: 00           nop
1982: e0           ret  po
1983: 02           ld   (bc),a
1984: df           rst  $18
1985: 1b           dec  de
1986: df           rst  $18
1987: 0b           dec  bc
1988: df           rst  $18
1989: 02           ld   (bc),a
198a: df           rst  $18
198b: 0f           rrca
198c: df           rst  $18
198d: 00           nop
198e: df           rst  $18
198f: 08           ex   af,af'
1990: df           rst  $18
1991: 00           nop
1992: df           rst  $18
1993: 04           inc  b
1994: df           rst  $18
1995: 18 df        jr   $1976
1997: 11 e1 00     ld   de,$00E1
199a: e0           ret  po
199b: 00           nop
199c: e1           pop  hl
199d: 00           nop
199e: e0           ret  po
199f: 00           nop
19a0: e1           pop  hl
19a1: 00           nop
19a2: e0           ret  po
19a3: 00           nop
19a4: e1           pop  hl
19a5: 00           nop
19a6: e0           ret  po
19a7: 00           nop
19a8: de 00        sbc  a,$00
19aa: de 07        sbc  a,$07
19ac: de 0a        sbc  a,$0A
19ae: de 01        sbc  a,$01
19b0: de 04        sbc  a,$04
19b2: de 0d        sbc  a,$0D
19b4: de 18        sbc  a,$18
19b6: dc 00 db     call c,$DB00
19b9: 00           nop
19ba: da 00 dc     jp   c,$DC00
19bd: 01 dc 00     ld   bc,$00DC
19c0: db 00        in   a,($00)
19c2: da 00 d9     jp   c,$D900
19c5: 00           nop
19c6: d8           ret  c
19c7: 00           nop
19c8: e1           pop  hl
19c9: 00           nop
19ca: e0           ret  po
19cb: 00           nop
19cc: e1           pop  hl
19cd: 00           nop
19ce: e0           ret  po
19cf: 00           nop
19d0: e1           pop  hl
19d1: 00           nop
19d2: e0           ret  po
19d3: 00           nop
19d4: e4 00 e3     call po,$E300
19d7: 00           nop
19d8: dd           db   $dd
19d9: 00           nop
19da: dc 01 dc     call c,$DC01
19dd: 00           nop
19de: db 00        in   a,($00)
19e0: da 00 d9     jp   c,$D900
19e3: 02           ld   (bc),a
19e4: d8           ret  c
19e5: 02           ld   (bc),a
19e6: 02           ld   (bc),a
19e7: 00           nop
19e8: 01 00 00     ld   bc,$0000
19eb: 00           nop
19ec: 47           ld   b,a
19ed: 00           nop
19ee: 46           ld   b,(hl)
19ef: 00           nop
19f0: 45           ld   b,l
19f1: 00           nop
19f2: 05           dec  b
19f3: 00           nop
19f4: e6 00        and  $00
19f6: dd           db   $dd
19f7: 02           ld   (bc),a
19f8: dc 00 db     call c,$DB00
19fb: 00           nop
19fc: da 00 d9     jp   c,$D900
19ff: 08           ex   af,af'
1a00: d8           ret  c
1a01: 08           ex   af,af'
1a02: 46           ld   b,(hl)
1a03: 00           nop
1a04: 45           ld   b,l
1a05: 00           nop
1a06: 05           dec  b
1a07: 00           nop
1a08: 04           inc  b
1a09: 00           nop
1a0a: 03           inc  bc
1a0b: 00           nop
1a0c: 02           ld   (bc),a
1a0d: 00           nop
1a0e: 01 00 e5     ld   bc,$E500
1a11: 00           nop
1a12: dd           db   $dd
1a13: 08           ex   af,af'
1a14: 0e 00        ld   c,$00
1a16: 0e 00        ld   c,$00
1a18: 0e 00        ld   c,$00
1a1a: 0e 00        ld   c,$00
1a1c: 0e 00        ld   c,$00
1a1e: 0e 00        ld   c,$00
1a20: 30 00        jr   nc,$1A22
1a22: 2f           cpl
1a23: 00           nop
1a24: 2e 00        ld   l,$00
1a26: 2d           dec  l
1a27: 00           nop
1a28: 2c           inc  l
1a29: 00           nop
1a2a: 2b           dec  hl
1a2b: 00           nop
1a2c: 0d           dec  c
1a2d: 00           nop
1a2e: 0d           dec  c
1a2f: 00           nop
1a30: 0d           dec  c
1a31: 00           nop
1a32: 0d           dec  c
1a33: 00           nop
1a34: ff           rst  $38
1a35: 05           dec  b
1a36: fe 05        cp   $05
1a38: fd           db   $fd
1a39: 05           dec  b
1a3a: fc 05 6d     call m,$6D05
1a3d: 05           dec  b
1a3e: 6c           ld   l,h
1a3f: 05           dec  b
1a40: 6b           ld   l,e
1a41: 05           dec  b
1a42: 6a           ld   l,d
1a43: 05           dec  b
1a44: 6d           ld   l,l
1a45: 05           dec  b
1a46: 6c           ld   l,h
1a47: 05           dec  b
1a48: 6b           ld   l,e
1a49: 05           dec  b
1a4a: 6a           ld   l,d
1a4b: 05           dec  b
1a4c: 61           ld   h,c
1a4d: 09           add  hl,bc
1a4e: 60           ld   h,b
1a4f: 09           add  hl,bc
1a50: 5f           ld   e,a
1a51: 09           add  hl,bc
1a52: 5e           ld   e,(hl)
1a53: 09           add  hl,bc
1a54: 61           ld   h,c
1a55: 0d           dec  c
1a56: 60           ld   h,b
1a57: 0d           dec  c
1a58: 5f           ld   e,a
1a59: 0d           dec  c
1a5a: 5e           ld   e,(hl)
1a5b: 0d           dec  c
1a5c: 61           ld   h,c
1a5d: 11 60 11     ld   de,$1160
1a60: 5f           ld   e,a
1a61: 11 5e 11     ld   de,$115E
1a64: 65           ld   h,l
1a65: 0d           dec  c
1a66: 64           ld   h,h
1a67: 0d           dec  c
1a68: 63           ld   h,e
1a69: 0d           dec  c
1a6a: 62           ld   h,d
1a6b: 0d           dec  c
1a6c: 6d           ld   l,l
1a6d: 09           add  hl,bc
1a6e: 6c           ld   l,h
1a6f: 09           add  hl,bc
1a70: 6b           ld   l,e
1a71: 09           add  hl,bc
1a72: 6a           ld   l,d
1a73: 09           add  hl,bc
1a74: 6d           ld   l,l
1a75: 09           add  hl,bc
1a76: 6c           ld   l,h
1a77: 09           add  hl,bc
1a78: 6b           ld   l,e
1a79: 09           add  hl,bc
1a7a: 6a           ld   l,d
1a7b: 09           add  hl,bc
1a7c: 5d           ld   e,l
1a7d: 05           dec  b
1a7e: 5c           ld   e,h
1a7f: 05           dec  b
1a80: 5b           ld   e,e
1a81: 05           dec  b
1a82: 5a           ld   e,d
1a83: 05           dec  b
1a84: 0d           dec  c
1a85: 00           nop
1a86: 0d           dec  c
1a87: 00           nop
1a88: 0d           dec  c
1a89: 00           nop
1a8a: 0d           dec  c
1a8b: 00           nop
1a8c: 0d           dec  c
1a8d: 00           nop
1a8e: 0d           dec  c
1a8f: 00           nop
1a90: 0d           dec  c
1a91: 00           nop
1a92: 72           ld   (hl),d
1a93: 00           nop
1a94: 71           ld   (hl),c
1a95: 00           nop
1a96: 70           ld   (hl),b
1a97: 00           nop
1a98: 6f           ld   l,a
1a99: 00           nop
1a9a: 6e           ld   l,(hl)
1a9b: 00           nop
1a9c: 0e 00        ld   c,$00
1a9e: 0e 00        ld   c,$00
1aa0: 0e 00        ld   c,$00
1aa2: 0e 00        ld   c,$00
1aa4: af           xor  a
1aa5: 00           nop
1aa6: 0f           rrca
1aa7: 00           nop
1aa8: b0           or   b
1aa9: 00           nop
1aaa: 0f           rrca
1aab: 00           nop
1aac: b2           or   d
1aad: 00           nop
1aae: b1           or   c
1aaf: 00           nop
1ab0: 0f           rrca
1ab1: 00           nop
1ab2: b0           or   b
1ab3: 00           nop
1ab4: 0f           rrca
1ab5: 00           nop
1ab6: af           xor  a
1ab7: 00           nop
1ab8: 0e 00        ld   c,$00
1aba: 0e 00        ld   c,$00
1abc: 24           inc  h
1abd: 10 24        djnz $1AE3
1abf: 10 24        djnz $1AE5
1ac1: 10 24        djnz $1AE7
1ac3: 10 24        djnz $1AE9
1ac5: 10 0e        djnz $1AD5
1ac7: 00           nop
1ac8: 0e 00        ld   c,$00
1aca: ef           rst  $28
1acb: 00           nop
1acc: 0f           rrca
1acd: 00           nop
1ace: 0f           rrca
1acf: 00           nop
1ad0: 0f           rrca
1ad1: 00           nop
1ad2: 0f           rrca
1ad3: 00           nop
1ad4: ee 00        xor  $00
1ad6: 0e 00        ld   c,$00
1ad8: 0e 00        ld   c,$00
1ada: 0e 00        ld   c,$00
1adc: 23           inc  hl
1add: 00           nop
1ade: 23           inc  hl
1adf: 00           nop
1ae0: 23           inc  hl
1ae1: 00           nop
1ae2: 23           inc  hl
1ae3: 00           nop
1ae4: 23           inc  hl
1ae5: 00           nop
1ae6: 23           inc  hl
1ae7: 00           nop
1ae8: 23           inc  hl
1ae9: 00           nop
1aea: 23           inc  hl
1aeb: 00           nop
1aec: 23           inc  hl
1aed: 00           nop
1aee: 23           inc  hl
1aef: 00           nop
1af0: 23           inc  hl
1af1: 00           nop
1af2: 23           inc  hl
1af3: 00           nop
1af4: 23           inc  hl
1af5: 00           nop
1af6: 23           inc  hl
1af7: 00           nop
1af8: f7           rst  $30
1af9: 04           inc  b
1afa: f6 04        or   $04
1afc: ed           db   $ed
1afd: 04           inc  b
1afe: ec 04 ed     call pe,$ED04
1b01: 04           inc  b
1b02: ec 04 ed     call pe,$ED04
1b05: 04           inc  b
1b06: ec 04 ed     call pe,$ED04
1b09: 04           inc  b
1b0a: ec 04 f5     call pe,$F504
1b0d: 04           inc  b
1b0e: f4 04 23     call p,$2304
1b11: 00           nop
1b12: 23           inc  hl
1b13: 00           nop
1b14: 23           inc  hl
1b15: 00           nop
1b16: 23           inc  hl
1b17: 00           nop
1b18: 23           inc  hl
1b19: 00           nop
1b1a: 23           inc  hl
1b1b: 00           nop
1b1c: f7           rst  $30
1b1d: 0e f6        ld   c,$F6
1b1f: 0e ed        ld   c,$ED
1b21: 0e ec        ld   c,$EC
1b23: 0e ed        ld   c,$ED
1b25: 0e ec        ld   c,$EC
1b27: 0e ed        ld   c,$ED
1b29: 0e ec        ld   c,$EC
1b2b: 0e ed        ld   c,$ED
1b2d: 0e ec        ld   c,$EC
1b2f: 0e f5        ld   c,$F5
1b31: 0e f4        ld   c,$F4
1b33: 0e 23        ld   c,$23
1b35: 00           nop
1b36: 23           inc  hl
1b37: 00           nop
1b38: 23           inc  hl
1b39: 00           nop
1b3a: 23           inc  hl
1b3b: 00           nop
1b3c: 23           inc  hl
1b3d: 00           nop
1b3e: 23           inc  hl
1b3f: 00           nop
1b40: 23           inc  hl
1b41: 00           nop
1b42: 23           inc  hl
1b43: 00           nop
1b44: 23           inc  hl
1b45: 00           nop
1b46: 23           inc  hl
1b47: 00           nop
1b48: 23           inc  hl
1b49: 00           nop
1b4a: 23           inc  hl
1b4b: 00           nop
1b4c: 23           inc  hl
1b4d: 00           nop
1b4e: ab           xor  e
1b4f: 00           nop
1b50: 0f           rrca
1b51: 00           nop
1b52: 0f           rrca
1b53: 00           nop
1b54: aa           xor  d
1b55: 00           nop
1b56: 0f           rrca
1b57: 00           nop
1b58: a9           xor  c
1b59: 00           nop
1b5a: b8           cp   b
1b5b: 00           nop
1b5c: b8           cp   b
1b5d: 00           nop
1b5e: b8           cp   b
1b5f: 00           nop
1b60: b8           cp   b
1b61: 00           nop
1b62: 0e 00        ld   c,$00
1b64: 0e 00        ld   c,$00
1b66: 30 00        jr   nc,$1B68
1b68: 2f           cpl
1b69: 00           nop
1b6a: 2e 00        ld   l,$00
1b6c: 2d           dec  l
1b6d: 00           nop
1b6e: 2c           inc  l
1b6f: 00           nop
1b70: 2b           dec  hl
1b71: 00           nop
1b72: 0d           dec  c
1b73: 00           nop
1b74: 31 00 0d     ld   sp,$0D00
1b77: 00           nop
1b78: 0d           dec  c
1b79: 00           nop
1b7a: 0d           dec  c
1b7b: 00           nop
1b7c: 0d           dec  c
1b7d: 00           nop
1b7e: 0d           dec  c
1b7f: 00           nop
1b80: 0d           dec  c
1b81: 00           nop
1b82: 0d           dec  c
1b83: 00           nop
1b84: 0d           dec  c
1b85: 00           nop
1b86: 0d           dec  c
1b87: 00           nop
1b88: 0d           dec  c
1b89: 00           nop
1b8a: 0d           dec  c
1b8b: 00           nop
1b8c: 0d           dec  c
1b8d: 00           nop
1b8e: 0d           dec  c
1b8f: 00           nop
1b90: 0d           dec  c
1b91: 00           nop
1b92: 0d           dec  c
1b93: 00           nop
1b94: 0d           dec  c
1b95: 00           nop
1b96: 0d           dec  c
1b97: 00           nop
1b98: 0d           dec  c
1b99: 00           nop
1b9a: 0d           dec  c
1b9b: 00           nop
1b9c: 72           ld   (hl),d
1b9d: 00           nop
1b9e: 71           ld   (hl),c
1b9f: 00           nop
1ba0: 70           ld   (hl),b
1ba1: 00           nop
1ba2: 6f           ld   l,a
1ba3: 00           nop
1ba4: 6e           ld   l,(hl)
1ba5: 00           nop
1ba6: 0e 00        ld   c,$00
1ba8: 0e 00        ld   c,$00
1baa: 30 15        jr   nc,$1BC1
1bac: 2f           cpl
1bad: 15           dec  d
1bae: 2e 15        ld   l,$15
1bb0: 2d           dec  l
1bb1: 15           dec  d
1bb2: 2c           inc  l
1bb3: 15           dec  d
1bb4: 2b           dec  hl
1bb5: 15           dec  d
1bb6: 0d           dec  c
1bb7: 00           nop
1bb8: 5d           ld   e,l
1bb9: 05           dec  b
1bba: 5c           ld   e,h
1bbb: 05           dec  b
1bbc: 5b           ld   e,e
1bbd: 05           dec  b
1bbe: 5a           ld   e,d
1bbf: 05           dec  b
1bc0: 5d           ld   e,l
1bc1: 05           dec  b
1bc2: 5c           ld   e,h
1bc3: 05           dec  b
1bc4: 5b           ld   e,e
1bc5: 05           dec  b
1bc6: 5a           ld   e,d
1bc7: 05           dec  b
1bc8: 0d           dec  c
1bc9: 00           nop
1bca: 0d           dec  c
1bcb: 00           nop
1bcc: 0d           dec  c
1bcd: 00           nop
1bce: 0d           dec  c
1bcf: 00           nop
1bd0: 0d           dec  c
1bd1: 00           nop
1bd2: 0d           dec  c
1bd3: 00           nop
1bd4: 0d           dec  c
1bd5: 00           nop
1bd6: 0d           dec  c
1bd7: 00           nop
1bd8: 0d           dec  c
1bd9: 00           nop
1bda: 0d           dec  c
1bdb: 00           nop
1bdc: 96           sub  (hl)
1bdd: 00           nop
1bde: 95           sub  l
1bdf: 00           nop
1be0: 94           sub  h
1be1: 00           nop
1be2: 93           sub  e
1be3: 00           nop
1be4: 13           inc  de
1be5: 00           nop
1be6: 12           ld   (de),a
1be7: 00           nop
1be8: 11 00 10     ld   de,$1000
1beb: 00           nop
1bec: 13           inc  de
1bed: 00           nop
1bee: 12           ld   (de),a
1bef: 00           nop
1bf0: 11 00 10     ld   de,$1000
1bf3: 00           nop
1bf4: 3f           ccf
1bf5: 00           nop
1bf6: 3e 00        ld   a,$00
1bf8: 3d           dec  a
1bf9: 00           nop
1bfa: 0d           dec  c
1bfb: 00           nop
1bfc: 96           sub  (hl)
1bfd: 00           nop
1bfe: 95           sub  l
1bff: 00           nop
1c00: 94           sub  h
1c01: 00           nop
1c02: 93           sub  e
1c03: 00           nop
1c04: 13           inc  de
1c05: 00           nop
1c06: 12           ld   (de),a
1c07: 00           nop
1c08: 11 00 10     ld   de,$1000
1c0b: 00           nop
1c0c: 13           inc  de
1c0d: 00           nop
1c0e: 12           ld   (de),a
1c0f: 00           nop
1c10: 11 00 10     ld   de,$1000
1c13: 00           nop
1c14: 3f           ccf
1c15: 00           nop
1c16: 3e 00        ld   a,$00
1c18: 3d           dec  a
1c19: 00           nop
1c1a: 0d           dec  c
1c1b: 00           nop
1c1c: 72           ld   (hl),d
1c1d: 00           nop
1c1e: 71           ld   (hl),c
1c1f: 00           nop
1c20: 70           ld   (hl),b
1c21: 00           nop
1c22: 6f           ld   l,a
1c23: 00           nop
1c24: 6e           ld   l,(hl)
1c25: 00           nop
1c26: 0e 00        ld   c,$00
1c28: 0e 00        ld   c,$00
1c2a: 0e 00        ld   c,$00
1c2c: 0e 00        ld   c,$00
1c2e: 0e 00        ld   c,$00
1c30: e1           pop  hl
1c31: 00           nop
1c32: e0           ret  po
1c33: 00           nop
1c34: e1           pop  hl
1c35: 00           nop
1c36: e0           ret  po
1c37: 00           nop
1c38: e1           pop  hl
1c39: 00           nop
1c3a: e0           ret  po
1c3b: 00           nop
1c3c: e1           pop  hl
1c3d: 00           nop
1c3e: e0           ret  po
1c3f: 00           nop
1c40: de 07        sbc  a,$07
1c42: de 0a        sbc  a,$0A
1c44: de 01        sbc  a,$01
1c46: de 04        sbc  a,$04
1c48: de 0d        sbc  a,$0D
1c4a: dc 00 db     call c,$DB00
1c4d: 00           nop
1c4e: da 00 dc     jp   c,$DC00
1c51: 01 dc 00     ld   bc,$00DC
1c54: db 00        in   a,($00)
1c56: da 00 d9     jp   c,$D900
1c59: 00           nop
1c5a: d8           ret  c
1c5b: 00           nop
1c5c: dc 08 db     call c,$DB08
1c5f: 08           ex   af,af'
1c60: da 08 d9     jp   c,$D908
1c63: 08           ex   af,af'
1c64: d8           ret  c
1c65: 08           ex   af,af'
1c66: 02           ld   (bc),a
1c67: 06 01        ld   b,$01
1c69: 06 00        ld   b,$00
1c6b: 06 47        ld   b,$47
1c6d: 06 46        ld   b,$46
1c6f: 06 45        ld   b,$45
1c71: 06 05        ld   b,$05
1c73: 06 e6        ld   b,$E6
1c75: 06 dd        ld   b,$DD
1c77: 08           ex   af,af'
1c78: dc 00 db     call c,$DB00
1c7b: 00           nop
1c7c: da 00 d9     jp   c,$D900
1c7f: 1c           inc  e
1c80: d8           ret  c
1c81: 1c           inc  e
1c82: 46           ld   b,(hl)
1c83: 14           inc  d
1c84: 45           ld   b,l
1c85: 14           inc  d
1c86: 05           dec  b
1c87: 14           inc  d
1c88: 04           inc  b
1c89: 14           inc  d
1c8a: 03           inc  bc
1c8b: 14           inc  d
1c8c: 02           ld   (bc),a
1c8d: 14           inc  d
1c8e: 01 14 e5     ld   bc,$E514
1c91: 14           inc  d
1c92: dd           db   $dd
1c93: 1c           inc  e
1c94: dc 00 db     call c,$DB00
1c97: 00           nop
1c98: da 00 d9     jp   c,$D900
1c9b: 02           ld   (bc),a
1c9c: d8           ret  c
1c9d: 02           ld   (bc),a
1c9e: 02           ld   (bc),a
1c9f: 00           nop
1ca0: 01 00 00     ld   bc,$0000
1ca3: 00           nop
1ca4: 47           ld   b,a
1ca5: 00           nop
1ca6: 46           ld   b,(hl)
1ca7: 00           nop
1ca8: 45           ld   b,l
1ca9: 00           nop
1caa: 05           dec  b
1cab: 00           nop
1cac: e6 00        and  $00
1cae: dd           db   $dd
1caf: 02           ld   (bc),a
1cb0: 22 00 22     ld   ($2200),hl
1cb3: 00           nop
1cb4: 22 00 22     ld   ($2200),hl
1cb7: 00           nop
1cb8: 22 00 22     ld   ($2200),hl
1cbb: 00           nop
1cbc: 22 00 22     ld   ($2200),hl
1cbf: 00           nop
1cc0: 22 00 22     ld   ($2200),hl
1cc3: 00           nop
1cc4: 22 00 22     ld   ($2200),hl
1cc7: 00           nop
1cc8: 22 00 22     ld   ($2200),hl
1ccb: 00           nop
1ccc: 22 00 22     ld   ($2200),hl
1ccf: 00           nop
1cd0: 22 00 22     ld   ($2200),hl
1cd3: 00           nop
1cd4: 22 00 22     ld   ($2200),hl
1cd7: 00           nop
1cd8: 22 00 22     ld   ($2200),hl
1cdb: 00           nop
1cdc: 22 00 22     ld   ($2200),hl
1cdf: 00           nop
1ce0: 22 00 22     ld   ($2200),hl
1ce3: 00           nop
1ce4: 22 00 4d     ld   ($4D00),hl
1ce7: 00           nop
1ce8: 4c           ld   c,h
1ce9: 00           nop
1cea: 4b           ld   c,e
1ceb: 00           nop
1cec: 4a           ld   c,d
1ced: 00           nop
1cee: 4d           ld   c,l
1cef: 00           nop
1cf0: 4c           ld   c,h
1cf1: 00           nop
1cf2: 4b           ld   c,e
1cf3: 00           nop
1cf4: 4a           ld   c,d
1cf5: 00           nop
1cf6: 49           ld   c,c
1cf7: 00           nop
1cf8: 48           ld   c,b
1cf9: 00           nop
1cfa: 09           add  hl,bc
1cfb: 00           nop
1cfc: 08           ex   af,af'
1cfd: 00           nop
1cfe: d5           push de
1cff: 00           nop
1d00: d4 00 07     call nc,$0700
1d03: 00           nop
1d04: 06 00        ld   b,$00
1d06: 21 00 20     ld   hl,$2000
1d09: 00           nop
1d0a: 1f           rra
1d0b: 00           nop
1d0c: 1e 00        ld   e,$00
1d0e: 03           inc  bc
1d0f: 00           nop
1d10: 02           ld   (bc),a
1d11: 18 01        jr   $1D14
1d13: 18 00        jr   $1D15
1d15: 18 05        jr   $1D1C
1d17: 0c           inc  c
1d18: 04           inc  b
1d19: 0c           inc  c
1d1a: 03           inc  bc
1d1b: 0c           inc  c
1d1c: 47           ld   b,a
1d1d: 00           nop
1d1e: 46           ld   b,(hl)
1d1f: 00           nop
1d20: 45           ld   b,l
1d21: 00           nop
1d22: 02           ld   (bc),a
1d23: 0c           inc  c
1d24: 01 0c 00     ld   bc,$000C
1d27: 0c           inc  c
1d28: 05           dec  b
1d29: 00           nop
1d2a: 04           inc  b
1d2b: 00           nop
1d2c: 03           inc  bc
1d2d: 00           nop
1d2e: 02           ld   (bc),a
1d2f: 00           nop
1d30: 01 00 00     ld   bc,$0000
1d33: 00           nop
1d34: 47           ld   b,a
1d35: 12           ld   (de),a
1d36: 46           ld   b,(hl)
1d37: 12           ld   (de),a
1d38: 45           ld   b,l
1d39: 12           ld   (de),a
1d3a: 05           dec  b
1d3b: 12           ld   (de),a
1d3c: 04           inc  b
1d3d: 12           ld   (de),a
1d3e: 03           inc  bc
1d3f: 12           ld   (de),a
1d40: 02           ld   (bc),a
1d41: 00           nop
1d42: 01 00 00     ld   bc,$0000
1d45: 00           nop
1d46: 47           ld   b,a
1d47: 12           ld   (de),a
1d48: 46           ld   b,(hl)
1d49: 12           ld   (de),a
1d4a: 45           ld   b,l
1d4b: 12           ld   (de),a
1d4c: 05           dec  b
1d4d: 00           nop
1d4e: 04           inc  b
1d4f: 00           nop
1d50: 03           inc  bc
1d51: 00           nop
1d52: 02           ld   (bc),a
1d53: 18 01        jr   $1D56
1d55: 18 00        jr   $1D57
1d57: 18 47        jr   $1DA0
1d59: 00           nop
1d5a: 46           ld   b,(hl)
1d5b: 00           nop
1d5c: 9c           sbc  a,h
1d5d: 5d           ld   e,l
1d5e: bd           cp   l
1d5f: 5d           ld   e,l
1d60: fe 5d        cp   $5D
1d62: 57           ld   d,a
1d63: 5e           ld   e,(hl)
1d64: a0           and  b
1d65: 5e           ld   e,(hl)
1d66: dd 5e 12     ld   e,(ix+$12)
1d69: 5f           ld   e,a
1d6a: 6b           ld   l,e
1d6b: 5f           ld   e,a
1d6c: a0           and  b
1d6d: 5f           ld   e,a
1d6e: db 5f        in   a,($5F)
1d70: 20 60        jr   nz,$1DD2
1d72: 8d           adc  a,l
1d73: 60           ld   h,b
1d74: ba           cp   d
1d75: 60           ld   h,b
1d76: 23           inc  hl
1d77: 61           ld   h,c
1d78: 8c           adc  a,h
1d79: 61           ld   h,c
1d7a: 09           add  hl,bc
1d7b: 62           ld   h,d
1d7c: 4a           ld   c,d
1d7d: 62           ld   h,d
1d7e: a1           and  c
1d7f: 62           ld   h,d
1d80: f2 62 47     jp   p,$4762
1d83: 63           ld   h,e
1d84: 88           adc  a,b
1d85: 63           ld   h,e
1d86: b1           or   c
1d87: 63           ld   h,e
1d88: 0e 64        ld   c,$64
1d8a: 83           add  a,e
1d8b: 64           ld   h,h
1d8c: c4 64 0b     call nz,$0B64
1d8f: 65           ld   h,l
1d90: 60           ld   h,b
1d91: 65           ld   h,l
1d92: f5           push af
1d93: 65           ld   h,l
1d94: 7a           ld   a,d
1d95: 66           ld   h,(hl)
1d96: 07           rlca
1d97: 67           ld   h,a
1d98: 68           ld   l,b
1d99: 67           ld   h,a
1d9a: c1           pop  bc
1d9b: 67           ld   h,a
1d9c: 10 3c        djnz $1DDA
1d9e: 1c           inc  e
1d9f: 15           dec  d
1da0: 16 70        ld   d,$70
1da2: 1c           inc  e
1da3: 15           dec  d
1da4: 26 38        ld   h,$38
1da6: 05           dec  b
1da7: 00           nop
1da8: 26 70        ld   h,$70
1daa: 05           dec  b
1dab: 00           nop
1dac: 2c           inc  l
1dad: 0c           inc  c
1dae: 05           dec  b
1daf: 31 2f 38     ld   sp,$382F
1db2: 1c           inc  e
1db3: 15           dec  d
1db4: 35           dec  (hl)
1db5: 70           ld   (hl),b
1db6: 05           dec  b
1db7: a1           and  c
1db8: 37           scf
1db9: 70           ld   (hl),b
1dba: 1c           inc  e
1dbb: 15           dec  d
1dbc: ff           rst  $38
1dbd: 0a           ld   a,(bc)
1dbe: 24           inc  h
1dbf: 1c           inc  e
1dc0: 0d           dec  c
1dc1: 0b           dec  bc
1dc2: 14           inc  d
1dc3: 1c           inc  e
1dc4: 80           add  a,b
1dc5: 0c           inc  c
1dc6: 50           ld   d,b
1dc7: 1c           inc  e
1dc8: 80           add  a,b
1dc9: 12           ld   (de),a
1dca: 04           inc  b
1dcb: 05           dec  b
1dcc: 2d           dec  l
1dcd: 14           inc  d
1dce: 70           ld   (hl),b
1dcf: 05           dec  b
1dd0: 2e 14        ld   l,$14
1dd2: 08           ex   af,af'
1dd3: 05           dec  b
1dd4: 31 16 48     ld   sp,$4816
1dd7: 1c           inc  e
1dd8: 10 1b        djnz $1DF5
1dda: 38 1c        jr   c,$1DF8
1ddc: 0f           rrca
1ddd: 2b           dec  hl
1dde: 0c           inc  c
1ddf: 1c           inc  e
1de0: 0b           dec  bc
1de1: 2b           dec  hl
1de2: 24           inc  h
1de3: 1c           inc  e
1de4: 0a           ld   a,(bc)
1de5: 2e 7b        ld   l,$7B
1de7: 1c           inc  e
1de8: 84           add  a,h
1de9: 2f           cpl
1dea: 24           inc  h
1deb: 05           dec  b
1dec: 31 30 0c     ld   sp,$0C30
1def: 1c           inc  e
1df0: 07           rlca
1df1: 34           inc  (hl)
1df2: 0c           inc  c
1df3: 05           dec  b
1df4: 31 35 24     ld   sp,$2435
1df7: 1c           inc  e
1df8: 06 37        ld   b,$37
1dfa: 3a 05 01     ld   a,($0105)
1dfd: ff           rst  $38
1dfe: 00           nop
1dff: 3a 05 01     ld   a,($0105)
1e02: 02           ld   (bc),a
1e03: 64           ld   h,h
1e04: 1c           inc  e
1e05: 82           add  a,d
1e06: 0a           ld   a,(bc)
1e07: 14           inc  d
1e08: 1c           inc  e
1e09: 80           add  a,b
1e0a: 0d           dec  c
1e0b: 45           ld   b,l
1e0c: 05           dec  b
1e0d: 02           ld   (bc),a
1e0e: 0d           dec  c
1e0f: 3a 05 01     ld   a,($0105)
1e12: 0f           rrca
1e13: 0c           inc  c
1e14: 05           dec  b
1e15: 03           inc  bc
1e16: 19           add  hl,de
1e17: 24           inc  h
1e18: 1c           inc  e
1e19: 80           add  a,b
1e1a: 1a           ld   a,(de)
1e1b: 66           ld   h,(hl)
1e1c: 1c           inc  e
1e1d: 80           add  a,b
1e1e: 20 0d        jr   nz,$1E2D
1e20: 05           dec  b
1e21: 05           dec  b
1e22: 22 68 1c     ld   ($1C68),hl
1e25: 80           add  a,b
1e26: 24           inc  h
1e27: 0d           dec  c
1e28: 05           dec  b
1e29: a2           and  d
1e2a: 24           inc  h
1e2b: 3a 05 0d     ld   a,($0D05)
1e2e: 24           inc  h
1e2f: 7a           ld   a,d
1e30: 05           dec  b
1e31: 04           inc  b
1e32: 30 6e        jr   nc,$1EA2
1e34: 05           dec  b
1e35: 09           add  hl,bc
1e36: 31 22 05     ld   sp,$0522
1e39: 0a           ld   a,(bc)
1e3a: 31 38 1c     ld   sp,$1C38
1e3d: 0c           inc  c
1e3e: 31 0c 1c     ld   sp,$1C0C
1e41: 80           add  a,b
1e42: 33           inc  sp
1e43: 44           ld   b,h
1e44: 1c           inc  e
1e45: 80           add  a,b
1e46: 36 10        ld   (hl),$10
1e48: 1c           inc  e
1e49: 0a           ld   a,(bc)
1e4a: 37           scf
1e4b: 50           ld   d,b
1e4c: 1c           inc  e
1e4d: 80           add  a,b
1e4e: 3c           inc  a
1e4f: 22 05 0c     ld   ($0C05),hl
1e52: 3d           dec  a
1e53: 45           ld   b,l
1e54: 05           dec  b
1e55: 07           rlca
1e56: ff           rst  $38
1e57: 05           dec  b
1e58: 0c           inc  c
1e59: 05           dec  b
1e5a: 31 0a 0c     ld   sp,$0C0A
1e5d: 05           dec  b
1e5e: 31 17 1c     ld   sp,$1C17
1e61: 1c           inc  e
1e62: 08           ex   af,af'
1e63: 17           rla
1e64: 24           inc  h
1e65: 1c           inc  e
1e66: 08           ex   af,af'
1e67: 18 0c        jr   $1E75
1e69: 1c           inc  e
1e6a: 12           ld   (de),a
1e6b: 1d           dec  e
1e6c: 0c           inc  c
1e6d: 1c           inc  e
1e6e: 12           ld   (de),a
1e6f: 28 08        jr   z,$1E79
1e71: 05           dec  b
1e72: 31 28 1c     ld   sp,$1C28
1e75: 05           dec  b
1e76: 31 29 30     ld   sp,$3029
1e79: 1c           inc  e
1e7a: 85           add  a,l
1e7b: 2a 3c 05     ld   hl,($053C)
1e7e: 21 2a 4c     ld   hl,$4C2A
1e81: 05           dec  b
1e82: 20 2a        jr   nz,$1EAE
1e84: 5c           ld   e,h
1e85: 05           dec  b
1e86: 0f           rrca
1e87: 2a 6c 05     ld   hl,($056C)
1e8a: 0e 2e        ld   c,$2E
1e8c: 6c           ld   l,h
1e8d: 1c           inc  e
1e8e: 12           ld   (de),a
1e8f: 30 3c        jr   nc,$1ECD
1e91: 05           dec  b
1e92: 31 30 4c     ld   sp,$4C30
1e95: 05           dec  b
1e96: 31 30 08     ld   sp,$0830
1e99: 1c           inc  e
1e9a: 0e 33        ld   c,$33
1e9c: 6c           ld   l,h
1e9d: 1c           inc  e
1e9e: 12           ld   (de),a
1e9f: ff           rst  $38
1ea0: 0d           dec  c
1ea1: 5c           ld   e,h
1ea2: 05           dec  b
1ea3: 01 13 5c     ld   bc,$5C13
1ea6: 05           dec  b
1ea7: 01 14 70     ld   bc,$7014
1eaa: 05           dec  b
1eab: 31 19 5c     ld   sp,$5C19
1eae: 05           dec  b
1eaf: 01 20 5c     ld   bc,$5C20
1eb2: 05           dec  b
1eb3: 01 20 0c     ld   bc,$0C20
1eb6: 0d           dec  c
1eb7: 00           nop
1eb8: 24           inc  h
1eb9: 60           ld   h,b
1eba: 1c           inc  e
1ebb: 83           add  a,e
1ebc: 26 1c        ld   h,$1C
1ebe: 0d           dec  c
1ebf: 00           nop
1ec0: 28 34        jr   z,$1EF6
1ec2: 0d           dec  c
1ec3: 00           nop
1ec4: 2c           inc  l
1ec5: 5c           ld   e,h
1ec6: 11 80 2c     ld   de,$2C80
1ec9: 6c           ld   l,h
1eca: 11 80 30     ld   de,$3080
1ecd: 28 0d        jr   z,$1EDC
1ecf: 00           nop
1ed0: 35           dec  (hl)
1ed1: 3c           inc  a
1ed2: 0d           dec  c
1ed3: 00           nop
1ed4: 36 0c        ld   (hl),$0C
1ed6: 0d           dec  c
1ed7: 00           nop
1ed8: 39           add  hl,sp
1ed9: 20 0d        jr   nz,$1EE8
1edb: 00           nop
1edc: ff           rst  $38
1edd: 00           nop
1ede: 34           inc  (hl)
1edf: 0d           dec  c
1ee0: 00           nop
1ee1: 02           ld   (bc),a
1ee2: 14           inc  d
1ee3: 0d           dec  c
1ee4: 00           nop
1ee5: 02           ld   (bc),a
1ee6: 44           ld   b,h
1ee7: 0d           dec  c
1ee8: 00           nop
1ee9: 0d           dec  c
1eea: 40           ld   b,b
1eeb: 1c           inc  e
1eec: 01 0d 58     ld   bc,$580D
1eef: 1c           inc  e
1ef0: 01 0d 28     ld   bc,$280D
1ef3: 1c           inc  e
1ef4: 00           nop
1ef5: 10 3c        djnz $1F33
1ef7: 1c           inc  e
1ef8: 04           inc  b
1ef9: 10 54        djnz $1F4F
1efb: 1c           inc  e
1efc: 04           inc  b
1efd: 12           ld   (de),a
1efe: 58           ld   e,b
1eff: 18 02        jr   $1F03
1f01: 1c           inc  e
1f02: 30 1c        jr   nc,$1F20
1f04: 05           dec  b
1f05: 1c           inc  e
1f06: 38 1c        jr   c,$1F24
1f08: 05           dec  b
1f09: 1d           dec  e
1f0a: 08           ex   af,af'
1f0b: 1c           inc  e
1f0c: 85           add  a,l
1f0d: 3e 08        ld   a,$08
1f0f: 05           dec  b
1f10: 00           nop
1f11: ff           rst  $38
1f12: 02           ld   (bc),a
1f13: 40           ld   b,b
1f14: 05           dec  b
1f15: 10 06        djnz $1F1D
1f17: 58           ld   e,b
1f18: 05           dec  b
1f19: 11 0a 68     ld   de,$680A
1f1c: 05           dec  b
1f1d: 12           ld   (de),a
1f1e: 0c           inc  c
1f1f: 14           inc  d
1f20: 05           dec  b
1f21: 13           inc  de
1f22: 0c           inc  c
1f23: 0c           inc  c
1f24: 1c           inc  e
1f25: 83           add  a,e
1f26: 0d           dec  c
1f27: 58           ld   e,b
1f28: 05           dec  b
1f29: 13           inc  de
1f2a: 0e 28        ld   c,$28
1f2c: 05           dec  b
1f2d: 13           inc  de
1f2e: 10 7b        djnz $1FAB
1f30: 1c           inc  e
1f31: 84           add  a,h
1f32: 12           ld   (de),a
1f33: 58           ld   e,b
1f34: 05           dec  b
1f35: 00           nop
1f36: 12           ld   (de),a
1f37: 30 1c        jr   nc,$1F55
1f39: 07           rlca
1f3a: 15           dec  d
1f3b: 30 1c        jr   nc,$1F59
1f3d: 11 17 44     ld   de,$4417
1f40: 05           dec  b
1f41: 19           add  hl,de
1f42: 26 3c        ld   h,$3C
1f44: 05           dec  b
1f45: 14           inc  d
1f46: 26 50        ld   h,$50
1f48: 05           dec  b
1f49: 14           inc  d
1f4a: 29           add  hl,hl
1f4b: 28 05        jr   z,$1F52
1f4d: 31 2a 3c     ld   sp,$3C2A
1f50: 05           dec  b
1f51: 15           dec  d
1f52: 34           inc  (hl)
1f53: fe 05        cp   $05
1f55: 16 38        ld   d,$38
1f57: fe 05        cp   $05
1f59: 17           rla
1f5a: 3c           inc  a
1f5b: fe 05        cp   $05
1f5d: 18 3e        jr   $1F9D
1f5f: 34           inc  (hl)
1f60: 05           dec  b
1f61: 31 3e 44     ld   sp,$443E
1f64: 05           dec  b
1f65: 31 3e 50     ld   sp,$503E
1f68: 05           dec  b
1f69: 14           inc  d
1f6a: ff           rst  $38
1f6b: 00           nop
1f6c: fe 05        cp   $05
1f6e: 1f           rra
1f6f: 02           ld   (bc),a
1f70: 64           ld   h,h
1f71: 05           dec  b
1f72: 31 03 40     ld   sp,$4003
1f75: 05           dec  b
1f76: 31 07 54     ld   sp,$5407
1f79: 05           dec  b
1f7a: 23           inc  hl
1f7b: 08           ex   af,af'
1f7c: 24           inc  h
1f7d: 11 80 0a     ld   de,$0A80
1f80: 58           ld   e,b
1f81: 05           dec  b
1f82: 30 15        jr   nc,$1F99
1f84: 08           ex   af,af'
1f85: 05           dec  b
1f86: 14           inc  d
1f87: 19           add  hl,de
1f88: 48           ld   c,b
1f89: 1c           inc  e
1f8a: 85           add  a,l
1f8b: 24           inc  h
1f8c: 7a           ld   a,d
1f8d: 05           dec  b
1f8e: 44           ld   b,h
1f8f: 28 7a        jr   z,$200B
1f91: 05           dec  b
1f92: 45           ld   b,l
1f93: 2c           inc  l
1f94: 7a           ld   a,d
1f95: 05           dec  b
1f96: 46           ld   b,(hl)
1f97: 2c           inc  l
1f98: fe 05        cp   $05
1f9a: 48           ld   c,b
1f9b: 30 7a        jr   nc,$2017
1f9d: 05           dec  b
1f9e: 47           ld   b,a
1f9f: ff           rst  $38
1fa0: 00           nop
1fa1: ff           rst  $38
1fa2: 14           inc  d
1fa3: 44           ld   b,h
1fa4: 11 00 20     ld   de,$2000
1fa7: 68           ld   l,b
1fa8: 0d           dec  c
1fa9: 01 21 30     ld   bc,$3021
1fac: 11 00 21     ld   de,$2100
1faf: 48           ld   c,b
1fb0: 11 00 26     ld   de,$2600
1fb3: 5c           ld   e,h
1fb4: 0d           dec  c
1fb5: 01 28 70     ld   bc,$7028
1fb8: 0d           dec  c
1fb9: 01 2e 64     ld   bc,$642E
1fbc: 0d           dec  c
1fbd: 01 2e 2e     ld   bc,$2E2E
1fc0: 05           dec  b
1fc1: 1a           ld   a,(de)
1fc2: 33           inc  sp
1fc3: 49           ld   c,c
1fc4: 05           dec  b
1fc5: 1a           ld   a,(de)
1fc6: 36 30        ld   (hl),$30
1fc8: 11 00 36     ld   de,$3600
1fcb: 48           ld   c,b
1fcc: 11 00 3b     ld   de,$3B00
1fcf: 08           ex   af,af'
1fd0: 05           dec  b
1fd1: 1b           dec  de
1fd2: 3b           dec  sp
1fd3: 1c           inc  e
1fd4: 05           dec  b
1fd5: 1d           dec  e
1fd6: 3b           dec  sp
1fd7: 30 05        jr   nc,$1FDE
1fd9: 1c           inc  e
1fda: ff           rst  $38
1fdb: 0a           ld   a,(bc)
1fdc: 0c           inc  c
1fdd: 05           dec  b
1fde: 31 0a 20     ld   sp,$200A
1fe1: 05           dec  b
1fe2: 31 0a 34     ld   sp,$340A
1fe5: 05           dec  b
1fe6: 31 0b 44     ld   sp,$440B
1fe9: 1c           inc  e
1fea: 85           add  a,l
1feb: 0b           dec  bc
1fec: fe 05        cp   $05
1fee: 1e 23        ld   e,$23
1ff0: 08           ex   af,af'
1ff1: 11 80 23     ld   de,$2380
1ff4: 18 11        jr   $2007
1ff6: 80           add  a,b
1ff7: 2f           cpl
1ff8: 74           ld   (hl),h
1ff9: 1c           inc  e
1ffa: 13           inc  de
1ffb: 2f           cpl
1ffc: 64           ld   h,h
1ffd: 1c           inc  e
1ffe: 14           inc  d
1fff: 2f           cpl
2000: 54           ld   d,h
2001: 1c           inc  e
2002: 14           inc  d
2003: 2f           cpl
2004: 44           ld   b,h
2005: 1c           inc  e
2006: 14           inc  d
2007: 2f           cpl
2008: 34           inc  (hl)
2009: 1c           inc  e
200a: 13           inc  de
200b: 2f           cpl
200c: 24           inc  h
200d: 1c           inc  e
200e: 13           inc  de
200f: 34           inc  (hl)
2010: 6c           ld   l,h
2011: 18 04        jr   $2017
2013: 36 30        ld   (hl),$30
2015: 1c           inc  e
2016: 83           add  a,e
2017: 38 68        jr   c,$2081
2019: 18 04        jr   $201F
201b: 3d           dec  a
201c: 7b           ld   a,e
201d: 1c           inc  e
201e: 84           add  a,h
201f: ff           rst  $38
2020: 0b           dec  bc
2021: 34           inc  (hl)
2022: 11 80 0c     ld   de,$0C80
2025: 50           ld   d,b
2026: 11 80 0d     ld   de,$0D80
2029: 24           inc  h
202a: 11 80 0e     ld   de,$0E80
202d: 68           ld   l,b
202e: 11 80 11     ld   de,$1180
2031: 14           inc  d
2032: 05           dec  b
2033: 14           inc  d
2034: 12           ld   (de),a
2035: 60           ld   h,b
2036: 05           dec  b
2037: 31 12 4c     ld   sp,$4C12
203a: 05           dec  b
203b: 31 16 0c     ld   sp,$0C16
203e: 05           dec  b
203f: 14           inc  d
2040: 16 70        ld   d,$70
2042: 1c           inc  e
2043: 11 17 58     ld   de,$5817
2046: 1c           inc  e
2047: 06 19        ld   b,$19
2049: 5c           ld   e,h
204a: 1c           inc  e
204b: 06 1b        ld   b,$1B
204d: 70           ld   (hl),b
204e: 1c           inc  e
204f: 11 1c 5c     ld   de,$5C1C
2052: 1c           inc  e
2053: 11 1d 08     ld   de,$081D
2056: 1c           inc  e
2057: 83           add  a,e
2058: 25           dec  h
2059: 5c           ld   e,h
205a: 11 80 2c     ld   de,$2C80
205d: 3c           inc  a
205e: 15           dec  d
205f: 00           nop
2060: 2f           cpl
2061: 18 11        jr   $2074
2063: 80           add  a,b
2064: 32 08 11     ld   ($1108),a
2067: 80           add  a,b
2068: 36 5c        ld   (hl),$5C
206a: 11 80 38     ld   de,$3880
206d: 08           ex   af,af'
206e: 1c           inc  e
206f: 85           add  a,l
2070: 38 14        jr   c,$2086
2072: 1c           inc  e
2073: 85           add  a,l
2074: 38 20        jr   c,$2096
2076: 1c           inc  e
2077: 85           add  a,l
2078: 39           add  hl,sp
2079: 6c           ld   l,h
207a: 11 80 3c     ld   de,$3C80
207d: 08           ex   af,af'
207e: 05           dec  b
207f: 49           ld   c,c
2080: 3c           inc  a
2081: 28 05        jr   z,$2088
2083: 4a           ld   c,d
2084: 3c           inc  a
2085: 54           ld   d,h
2086: 05           dec  b
2087: 4b           ld   c,e
2088: 3c           inc  a
2089: 70           ld   (hl),b
208a: 05           dec  b
208b: 4c           ld   c,h
208c: ff           rst  $38
208d: 03           inc  bc
208e: 54           ld   d,h
208f: 05           dec  b
2090: 00           nop
2091: 08           ex   af,af'
2092: 7a           ld   a,d
2093: 05           dec  b
2094: 4d           ld   c,l
2095: 0c           inc  c
2096: 7a           ld   a,d
2097: 05           dec  b
2098: 4e           ld   c,(hl)
2099: 10 7a        djnz $2115
209b: 05           dec  b
209c: 4f           ld   c,a
209d: 10 6c        djnz $210B
209f: 05           dec  b
20a0: 01 12 58     ld   bc,$5812
20a3: 05           dec  b
20a4: 53           ld   d,e
20a5: 13           inc  de
20a6: 08           ex   af,af'
20a7: 1c           inc  e
20a8: 83           add  a,e
20a9: 2c           inc  l
20aa: 5c           ld   e,h
20ab: 11 80 38     ld   de,$3880
20ae: 14           inc  d
20af: 11 80 3c     ld   de,$3C80
20b2: 30 0d        jr   nc,$20C1
20b4: 00           nop
20b5: 3d           dec  a
20b6: 4c           ld   c,h
20b7: 0d           dec  c
20b8: 00           nop
20b9: ff           rst  $38
20ba: 02           ld   (bc),a
20bb: 2c           inc  l
20bc: 0d           dec  c
20bd: 00           nop
20be: 03           inc  bc
20bf: 50           ld   d,b
20c0: 0d           dec  c
20c1: 00           nop
20c2: 04           inc  b
20c3: 3c           inc  a
20c4: 0d           dec  c
20c5: 00           nop
20c6: 08           ex   af,af'
20c7: 2c           inc  l
20c8: 0d           dec  c
20c9: 00           nop
20ca: 0a           ld   a,(bc)
20cb: 48           ld   c,b
20cc: 0d           dec  c
20cd: 00           nop
20ce: 0c           inc  c
20cf: 34           inc  (hl)
20d0: 0d           dec  c
20d1: 00           nop
20d2: 0e 68        ld   c,$68
20d4: 0d           dec  c
20d5: 00           nop
20d6: 14           inc  d
20d7: 70           ld   (hl),b
20d8: 0d           dec  c
20d9: 00           nop
20da: 15           dec  d
20db: 40           ld   b,b
20dc: 11 00 19     ld   de,$1900
20df: 44           ld   b,h
20e0: 05           dec  b
20e1: 31 1c 70     ld   sp,$701C
20e4: 0d           dec  c
20e5: 00           nop
20e6: 1e 40        ld   e,$40
20e8: 11 00 22     ld   de,$2200
20eb: 08           ex   af,af'
20ec: 05           dec  b
20ed: 31 22 1c     ld   sp,$1C22
20f0: 05           dec  b
20f1: 31 22 30     ld   sp,$3022
20f4: 05           dec  b
20f5: 31 22 44     ld   sp,$4422
20f8: 1c           inc  e
20f9: 85           add  a,l
20fa: 24           inc  h
20fb: 70           ld   (hl),b
20fc: 0d           dec  c
20fd: 00           nop
20fe: 27           daa
20ff: 40           ld   b,b
2100: 11 00 2b     ld   de,$2B00
2103: 08           ex   af,af'
2104: 05           dec  b
2105: 32 2b 1c     ld   ($1C2B),a
2108: 05           dec  b
2109: 32 2c 70     ld   ($702C),a
210c: 0d           dec  c
210d: 00           nop
210e: 2d           dec  l
210f: fe 05        cp   $05
2111: 33           inc  sp
2112: 31 fe 05     ld   sp,$05FE
2115: 34           inc  (hl)
2116: 34           inc  (hl)
2117: 70           ld   (hl),b
2118: 0d           dec  c
2119: 00           nop
211a: 39           add  hl,sp
211b: 40           ld   b,b
211c: 11 00 3d     ld   de,$3D00
211f: 08           ex   af,af'
2120: 05           dec  b
2121: 32 ff 05     ld   ($05FF),a
2124: 04           inc  b
2125: 1c           inc  e
2126: 0e 07        ld   c,$07
2128: 78           ld   a,b
2129: 05           dec  b
212a: 36 0b        ld   (hl),$0B
212c: 68           ld   l,b
212d: 05           dec  b
212e: 36 0c        ld   (hl),$0C
2130: fe 05        cp   $05
2132: 34           inc  (hl)
2133: 0e 00        ld   c,$00
2135: 05           dec  b
2136: 35           dec  (hl)
2137: 0f           rrca
2138: 78           ld   a,b
2139: 05           dec  b
213a: 36 10        ld   (hl),$10
213c: 3c           inc  a
213d: 1c           inc  e
213e: 85           add  a,l
213f: 12           ld   (de),a
2140: 10 05        djnz $2147
2142: 35           dec  (hl)
2143: 13           inc  de
2144: 68           ld   l,b
2145: 05           dec  b
2146: 36 16        ld   (hl),$16
2148: 00           nop
2149: 05           dec  b
214a: 35           dec  (hl)
214b: 23           inc  hl
214c: 5c           ld   e,h
214d: 1c           inc  e
214e: 83           add  a,e
214f: 28 74        jr   z,$21C5
2151: 18 05        jr   $2158
2153: 2c           inc  l
2154: 64           ld   h,h
2155: 18 05        jr   $215C
2157: 2f           cpl
2158: 7a           ld   a,d
2159: 05           dec  b
215a: 37           scf
215b: 2f           cpl
215c: fe 05        cp   $05
215e: 34           inc  (hl)
215f: 30 fe        jr   nc,$215F
2161: 05           dec  b
2162: 33           inc  sp
2163: 30 54        jr   nc,$21B9
2165: 18 05        jr   $216C
2167: 36 7b        ld   (hl),$7B
2169: 1c           inc  e
216a: 84           add  a,h
216b: 38 08        jr   c,$2175
216d: 11 80 38     ld   de,$3880
2170: 34           inc  (hl)
2171: 18 05        jr   $2178
2173: 39           add  hl,sp
2174: 18 11        jr   $2187
2176: 80           add  a,b
2177: 3a 60 11     ld   a,($1160)
217a: 80           add  a,b
217b: 3b           dec  sp
217c: 30 05        jr   nc,$2183
217e: 00           nop
217f: 3b           dec  sp
2180: 48           ld   c,b
2181: 05           dec  b
2182: 00           nop
2183: 3b           dec  sp
2184: 70           ld   (hl),b
2185: 11 80 3c     ld   de,$3C80
2188: 24           inc  h
2189: 18 05        jr   $2190
218b: ff           rst  $38
218c: 00           nop
218d: 24           inc  h
218e: 05           dec  b
218f: 00           nop
2190: 00           nop
2191: 54           ld   d,h
2192: 05           dec  b
2193: 00           nop
2194: 01 3c 05     ld   bc,$053C
2197: 00           nop
2198: 05           dec  b
2199: 2c           inc  l
219a: 05           dec  b
219b: 00           nop
219c: 05           dec  b
219d: 4c           ld   c,h
219e: 05           dec  b
219f: 00           nop
21a0: 09           add  hl,bc
21a1: fe 05        cp   $05
21a3: 3c           inc  a
21a4: 09           add  hl,bc
21a5: 7a           ld   a,d
21a6: 05           dec  b
21a7: 3d           dec  a
21a8: 0a           ld   a,(bc)
21a9: 30 05        jr   nc,$21B0
21ab: 00           nop
21ac: 0a           ld   a,(bc)
21ad: 48           ld   c,b
21ae: 05           dec  b
21af: 00           nop
21b0: 0d           dec  c
21b1: 3c           inc  a
21b2: 1c           inc  e
21b3: 83           add  a,e
21b4: 0e fe        ld   c,$FE
21b6: 05           dec  b
21b7: 3c           inc  a
21b8: 0e 7a        ld   c,$7A
21ba: 05           dec  b
21bb: 3d           dec  a
21bc: 1a           ld   a,(de)
21bd: 00           nop
21be: 05           dec  b
21bf: 35           dec  (hl)
21c0: 1a           ld   a,(de)
21c1: 78           ld   a,b
21c2: 05           dec  b
21c3: 36 1b        ld   (hl),$1B
21c5: 18 05        jr   $21CC
21c7: 00           nop
21c8: 1c           inc  e
21c9: 60           ld   h,b
21ca: 11 80 1c     ld   de,$1C80
21cd: fe 05        cp   $05
21cf: 3c           inc  a
21d0: 1c           inc  e
21d1: 7a           ld   a,d
21d2: 05           dec  b
21d3: 3d           dec  a
21d4: 1e 2c        ld   e,$2C
21d6: 11 80 1f     ld   de,$1F80
21d9: 4c           ld   c,h
21da: 11 80 21     ld   de,$2180
21dd: fe 05        cp   $05
21df: 39           add  hl,sp
21e0: 21 7a 05     ld   hl,$057A
21e3: 3b           dec  sp
21e4: 21 fe 05     ld   hl,$05FE
21e7: 38 21        jr   c,$220A
21e9: 7a           ld   a,d
21ea: 05           dec  b
21eb: 3a 27 28     ld   a,($2827)
21ee: 05           dec  b
21ef: 31 27 14     ld   sp,$1427
21f2: 05           dec  b
21f3: 31 2f 3c     ld   sp,$3C2F
21f6: 05           dec  b
21f7: 01 2f fe     ld   bc,$FE2F
21fa: 05           dec  b
21fb: 24           inc  h
21fc: 34           inc  (hl)
21fd: 7a           ld   a,d
21fe: 05           dec  b
21ff: 25           dec  h
2200: 39           add  hl,sp
2201: fe 05        cp   $05
2203: 26 3e        ld   h,$3E
2205: 7a           ld   a,d
2206: 05           dec  b
2207: 28 ff        jr   z,$2208
2209: 03           inc  bc
220a: fe 05        cp   $05
220c: 2a 06 14     ld   hl,($1406)
220f: 11 80 08     ld   de,$0880
2212: 7a           ld   a,d
2213: 05           dec  b
2214: 2b           dec  hl
2215: 0c           inc  c
2216: 5c           ld   e,h
2217: 11 80 18     ld   de,$1880
221a: 44           ld   b,h
221b: 11 80 18     ld   de,$1880
221e: 08           ex   af,af'
221f: 0d           dec  c
2220: 00           nop
2221: 19           add  hl,de
2222: 2c           inc  l
2223: 0d           dec  c
2224: 00           nop
2225: 1c           inc  e
2226: 34           inc  (hl)
2227: 0d           dec  c
2228: 00           nop
2229: 1e 28        ld   e,$28
222b: 0d           dec  c
222c: 00           nop
222d: 20 0c        jr   nz,$223B
222f: 0d           dec  c
2230: 00           nop
2231: 22 34 0d     ld   ($0D34),hl
2234: 00           nop
2235: 24           inc  h
2236: 1c           inc  e
2237: 0d           dec  c
2238: 00           nop
2239: 26 10        ld   h,$10
223b: 0d           dec  c
223c: 00           nop
223d: 29           add  hl,hl
223e: 08           ex   af,af'
223f: 0d           dec  c
2240: 00           nop
2241: 2b           dec  hl
2242: 18 0d        jr   $2251
2244: 00           nop
2245: 2e 0c        ld   l,$0C
2247: 0d           dec  c
2248: 00           nop
2249: ff           rst  $38
224a: 01 ff 08     ld   bc,$08FF
224d: 14           inc  d
224e: 11 80 0f     ld   de,$0F80
2251: 6c           ld   l,h
2252: 11 80 10     ld   de,$1080
2255: 3c           inc  a
2256: 18 06        jr   $225E
2258: 17           rla
2259: 14           inc  d
225a: 11 80 17     ld   de,$1780
225d: 54           ld   d,h
225e: 1c           inc  e
225f: 03           inc  bc
2260: 20 70        jr   nz,$22D2
2262: 1c           inc  e
2263: 00           nop
2264: 25           dec  h
2265: 70           ld   (hl),b
2266: 1c           inc  e
2267: 00           nop
2268: 2d           dec  l
2269: 14           inc  d
226a: 1c           inc  e
226b: 01 2d 24     ld   bc,$242D
226e: 1c           inc  e
226f: 01 2d 34     ld   bc,$342D
2272: 1c           inc  e
2273: 01 2d 44     ld   bc,$442D
2276: 1c           inc  e
2277: 01 2e 58     ld   bc,$582E
227a: 1c           inc  e
227b: 83           add  a,e
227c: 34           inc  (hl)
227d: 74           ld   (hl),h
227e: 05           dec  b
227f: 2c           inc  l
2280: 38 04        jr   c,$2286
2282: 05           dec  b
2283: 2d           dec  l
2284: 38 34        jr   c,$22BA
2286: 18 01        jr   $2289
2288: 38 74        jr   c,$22FE
228a: 05           dec  b
228b: 2e 3a        ld   l,$3A
228d: 7a           ld   a,d
228e: 05           dec  b
228f: 2f           cpl
2290: 3c           inc  a
2291: 04           inc  b
2292: 05           dec  b
2293: 2d           dec  l
2294: 3c           inc  a
2295: 74           ld   (hl),h
2296: 05           dec  b
2297: 2e 3c        ld   l,$3C
2299: 34           inc  (hl)
229a: 18 01        jr   $229D
229c: 3f           ccf
229d: 7a           ld   a,d
229e: 05           dec  b
229f: 3e ff        ld   a,$FF
22a1: 00           nop
22a2: 34           inc  (hl)
22a3: 18 01        jr   $22A6
22a5: 04           inc  b
22a6: 7a           ld   a,d
22a7: 05           dec  b
22a8: 3f           ccf
22a9: 18 70        jr   $231B
22ab: 05           dec  b
22ac: 2c           inc  l
22ad: 1c           inc  e
22ae: 08           ex   af,af'
22af: 05           dec  b
22b0: 40           ld   b,b
22b1: 20 7a        jr   nz,$232D
22b3: 05           dec  b
22b4: 41           ld   b,c
22b5: 23           inc  hl
22b6: 04           inc  b
22b7: 05           dec  b
22b8: 2d           dec  l
22b9: 23           inc  hl
22ba: 74           ld   (hl),h
22bb: 05           dec  b
22bc: 2e 28        ld   l,$28
22be: 10 1c        djnz $22DC
22c0: 07           rlca
22c1: 2d           dec  l
22c2: 2c           inc  l
22c3: 05           dec  b
22c4: 00           nop
22c5: 2d           dec  l
22c6: 3c           inc  a
22c7: 05           dec  b
22c8: 00           nop
22c9: 2d           dec  l
22ca: 4c           ld   c,h
22cb: 05           dec  b
22cc: 00           nop
22cd: 32 54 1c     ld   ($1C54),a
22d0: 83           add  a,e
22d1: 32 48 1c     ld   ($1C48),a
22d4: 85           add  a,l
22d5: 35           dec  (hl)
22d6: 04           inc  b
22d7: 05           dec  b
22d8: 2d           dec  l
22d9: 35           dec  (hl)
22da: 74           ld   (hl),h
22db: 05           dec  b
22dc: 2e 38        ld   l,$38
22de: fe 05        cp   $05
22e0: 42           ld   b,d
22e1: 38 7a        jr   c,$235D
22e3: 05           dec  b
22e4: 43           ld   b,e
22e5: 3b           dec  sp
22e6: 30 05        jr   nc,$22ED
22e8: 31 3b 44     ld   sp,$443B
22eb: 05           dec  b
22ec: 31 3c 58     ld   sp,$583C
22ef: 1c           inc  e
22f0: 06 ff        ld   b,$FF
22f2: 02           ld   (bc),a
22f3: fe 05        cp   $05
22f5: 42           ld   b,d
22f6: 02           ld   (bc),a
22f7: 7a           ld   a,d
22f8: 05           dec  b
22f9: 43           ld   b,e
22fa: 06 70        ld   b,$70
22fc: 05           dec  b
22fd: 31 09 08     ld   sp,$0809
2300: 05           dec  b
2301: 31 0e 20     ld   sp,$200E
2304: 05           dec  b
2305: 00           nop
2306: 10 10        djnz $2318
2308: 1c           inc  e
2309: 83           add  a,e
230a: 11 48 05     ld   de,$0548
230d: 31 12 fe     ld   sp,$FE12
2310: 05           dec  b
2311: 54           ld   d,h
2312: 14           inc  d
2313: 7b           ld   a,e
2314: 1c           inc  e
2315: 84           add  a,h
2316: 16 fe        ld   d,$FE
2318: 05           dec  b
2319: 55           ld   d,l
231a: 18 7a        jr   $2396
231c: 05           dec  b
231d: 56           ld   d,(hl)
231e: 1a           ld   a,(de)
231f: 08           ex   af,af'
2320: 05           dec  b
2321: 31 1b 70     ld   sp,$701B
2324: 05           dec  b
2325: 31 1c 48     ld   sp,$481C
2328: 05           dec  b
2329: 31 1f fe     ld   sp,$FE1F
232c: 05           dec  b
232d: 54           ld   d,h
232e: 1f           rra
232f: 7a           ld   a,d
2330: 05           dec  b
2331: 56           ld   d,(hl)
2332: 20 38        jr   nz,$236C
2334: 05           dec  b
2335: 31 2d 7a     ld   sp,$7A2D
2338: 05           dec  b
2339: 56           ld   d,(hl)
233a: 31 fe 05     ld   sp,$05FE
233d: 55           ld   d,l
233e: 3f           ccf
233f: 20 05        jr   nz,$2346
2341: 57           ld   d,a
2342: 3f           ccf
2343: 64           ld   h,h
2344: 05           dec  b
2345: 58           ld   e,b
2346: ff           rst  $38
2347: 07           rlca
2348: 34           inc  (hl)
2349: 11 80 08     ld   de,$0880
234c: 14           inc  d
234d: 05           dec  b
234e: 00           nop
234f: 0c           inc  c
2350: fe 05        cp   $05
2352: 59           ld   e,c
2353: 0c           inc  c
2354: 7a           ld   a,d
2355: 05           dec  b
2356: 5a           ld   e,d
2357: 10 fe        djnz $2357
2359: 05           dec  b
235a: 5b           ld   e,e
235b: 10 7a        djnz $23D7
235d: 05           dec  b
235e: 5c           ld   e,h
235f: 14           inc  d
2360: fe 05        cp   $05
2362: 5d           ld   e,l
2363: 14           inc  d
2364: 7a           ld   a,d
2365: 05           dec  b
2366: 5e           ld   e,(hl)
2367: 1a           ld   a,(de)
2368: 4c           ld   c,h
2369: 1c           inc  e
236a: 85           add  a,l
236b: 1e 58        ld   e,$58
236d: 11 80 23     ld   de,$2380
2370: 34           inc  (hl)
2371: 05           dec  b
2372: 01 23 68     ld   bc,$6823
2375: 11 80 26     ld   de,$2680
2378: 0c           inc  c
2379: 11 80 27     ld   de,$2780
237c: fe 05        cp   $05
237e: 55           ld   d,l
237f: 2c           inc  l
2380: 24           inc  h
2381: 15           dec  d
2382: 01 30 54     ld   bc,$5430
2385: 15           dec  d
2386: 02           ld   (bc),a
2387: ff           rst  $38
2388: 07           rlca
2389: 38 1c        jr   c,$23A7
238b: 83           add  a,e
238c: 0e 6c        ld   c,$6C
238e: 11 80 19     ld   de,$1980
2391: 7b           ld   a,e
2392: 1c           inc  e
2393: 84           add  a,h
2394: 20 3c        jr   nz,$23D2
2396: 05           dec  b
2397: 6d           ld   l,l
2398: 20 fe        jr   nz,$2398
239a: 05           dec  b
239b: 70           ld   (hl),b
239c: 24           inc  h
239d: 3c           inc  a
239e: 05           dec  b
239f: 6e           ld   l,(hl)
23a0: 25           dec  h
23a1: 50           ld   d,b
23a2: 05           dec  b
23a3: 31 26 08     ld   sp,$0826
23a6: 11 80 2b     ld   de,$2B80
23a9: 50           ld   d,b
23aa: 11 80 3d     ld   de,$3D80
23ad: 50           ld   d,b
23ae: 11 80 ff     ld   de,$FF80
23b1: 00           nop
23b2: 3c           inc  a
23b3: 05           dec  b
23b4: 5f           ld   e,a
23b5: 01 60 05     ld   bc,$0560
23b8: 01 02 70     ld   bc,$7002
23bb: 05           dec  b
23bc: 01 03 60     ld   bc,$6003
23bf: 05           dec  b
23c0: 01 04 08     ld   bc,$0804
23c3: 11 80 04     ld   de,$0480
23c6: 70           ld   (hl),b
23c7: 05           dec  b
23c8: 01 05 70     ld   bc,$7005
23cb: 11 80 06     ld   de,$0680
23ce: 30 05        jr   nc,$23D5
23d0: 31 06 40     ld   sp,$4006
23d3: 05           dec  b
23d4: 31 06 50     ld   sp,$5006
23d7: 05           dec  b
23d8: 31 28 08     ld   sp,$0828
23db: 11 80 28     ld   de,$2880
23de: 30 05        jr   nc,$23E5
23e0: 60           ld   h,b
23e1: 28 44        jr   z,$2427
23e3: 05           dec  b
23e4: 60           ld   h,b
23e5: 28 1c        jr   z,$2403
23e7: 1c           inc  e
23e8: 85           add  a,l
23e9: 2c           inc  l
23ea: 44           ld   b,h
23eb: 05           dec  b
23ec: 60           ld   h,b
23ed: 30 5c        jr   nc,$244B
23ef: 05           dec  b
23f0: 61           ld   h,c
23f1: 34           inc  (hl)
23f2: 4c           ld   c,h
23f3: 05           dec  b
23f4: 61           ld   h,c
23f5: 34           inc  (hl)
23f6: 08           ex   af,af'
23f7: 05           dec  b
23f8: 62           ld   h,d
23f9: 38 3c        jr   c,$2437
23fb: 05           dec  b
23fc: 61           ld   h,c
23fd: 38 08        jr   c,$2407
23ff: 05           dec  b
2400: 63           ld   h,e
2401: 3c           inc  a
2402: 08           ex   af,af'
2403: 05           dec  b
2404: 64           ld   h,h
2405: 3e 70        ld   a,$70
2407: 05           dec  b
2408: 31 3f 34     ld   sp,$343F
240b: 05           dec  b
240c: 00           nop
240d: ff           rst  $38
240e: 00           nop
240f: 08           ex   af,af'
2410: 05           dec  b
2411: 65           ld   h,l
2412: 01 20 05     ld   bc,$0520
2415: 00           nop
2416: 01 0c 1c     ld   bc,$1C0C
2419: 07           rlca
241a: 04           inc  b
241b: 0c           inc  c
241c: 1c           inc  e
241d: 12           ld   (de),a
241e: 06 20        ld   b,$20
2420: 1c           inc  e
2421: 06 07        ld   b,$07
2423: 70           ld   (hl),b
2424: 05           dec  b
2425: 31 08 48     ld   sp,$4808
2428: 05           dec  b
2429: 31 08 5c     ld   sp,$5C08
242c: 05           dec  b
242d: 31 09 0c     ld   sp,$0C09
2430: 1c           inc  e
2431: 12           ld   (de),a
2432: 09           add  hl,bc
2433: 20 1c        jr   nz,$2451
2435: 12           ld   (de),a
2436: 09           add  hl,bc
2437: 34           inc  (hl)
2438: 1c           inc  e
2439: 83           add  a,e
243a: 0d           dec  c
243b: 30 1c        jr   nc,$2459
243d: 16 19        ld   d,$19
243f: 6c           ld   l,h
2440: 11 80 1a     ld   de,$1A80
2443: 0c           inc  c
2444: 11 80 25     ld   de,$2580
2447: 30 11        jr   nc,$245A
2449: 80           add  a,b
244a: 25           dec  h
244b: 40           ld   b,b
244c: 11 80 26     ld   de,$2680
244f: 58           ld   e,b
2450: 18 07        jr   $2459
2452: 28 7b        jr   z,$24CF
2454: 1c           inc  e
2455: 84           add  a,h
2456: 2a 58 1c     ld   hl,($1C58)
2459: 00           nop
245a: 2a 6c 1c     ld   hl,($1C6C)
245d: 00           nop
245e: 2e 58        ld   l,$58
2460: 1c           inc  e
2461: 00           nop
2462: 2e 6c        ld   l,$6C
2464: 1c           inc  e
2465: 00           nop
2466: 2e 7a        ld   l,$7A
2468: 05           dec  b
2469: 71           ld   (hl),c
246a: 2e fe        ld   l,$FE
246c: 05           dec  b
246d: 72           ld   (hl),d
246e: 30 7a        jr   nc,$24EA
2470: 05           dec  b
2471: 73           ld   (hl),e
2472: 32 7a 05     ld   ($057A),a
2475: 74           ld   (hl),h
2476: 32 fe 05     ld   ($05FE),a
2479: 75           ld   (hl),l
247a: 36 10        ld   (hl),$10
247c: 11 80 36     ld   de,$3680
247f: 20 11        jr   nz,$2492
2481: 80           add  a,b
2482: ff           rst  $38
2483: 00           nop
2484: 4c           ld   c,h
2485: 18 03        jr   $248A
2487: 04           inc  b
2488: 7a           ld   a,d
2489: 05           dec  b
248a: 76           halt
248b: 04           inc  b
248c: fe 05        cp   $05
248e: 77           ld   (hl),a
248f: 05           dec  b
2490: 48           ld   c,b
2491: 05           dec  b
2492: 31 06 7a     ld   sp,$7A06
2495: 05           dec  b
2496: 78           ld   a,b
2497: 06 18        ld   b,$18
2499: 11 80 06     ld   de,$0680
249c: 28 11        jr   z,$24AF
249e: 80           add  a,b
249f: 0c           inc  c
24a0: 60           ld   h,b
24a1: 18 01        jr   $24A4
24a3: 14           inc  d
24a4: 7a           ld   a,d
24a5: 05           dec  b
24a6: 6c           ld   l,h
24a7: 16 20        ld   d,$20
24a9: 1c           inc  e
24aa: 85           add  a,l
24ab: 20 7a        jr   nz,$2527
24ad: 05           dec  b
24ae: 66           ld   h,(hl)
24af: 20 fe        jr   nz,$24AF
24b1: 05           dec  b
24b2: 69           ld   l,c
24b3: 24           inc  h
24b4: 7a           ld   a,d
24b5: 05           dec  b
24b6: 67           ld   h,a
24b7: 24           inc  h
24b8: fe 05        cp   $05
24ba: 6a           ld   l,d
24bb: 28 7a        jr   z,$2537
24bd: 05           dec  b
24be: 68           ld   l,b
24bf: 28 fe        jr   z,$24BF
24c1: 05           dec  b
24c2: 6b           ld   l,e
24c3: ff           rst  $38
24c4: 02           ld   (bc),a
24c5: ff           rst  $38
24c6: 0f           rrca
24c7: 70           ld   (hl),b
24c8: 05           dec  b
24c9: 31 15 24     ld   sp,$2415
24cc: 05           dec  b
24cd: 94           sub  h
24ce: 15           dec  d
24cf: 34           inc  (hl)
24d0: 05           dec  b
24d1: 94           sub  h
24d2: 19           add  hl,de
24d3: 24           inc  h
24d4: 05           dec  b
24d5: 95           sub  l
24d6: 19           add  hl,de
24d7: 34           inc  (hl)
24d8: 05           dec  b
24d9: 95           sub  l
24da: 1d           dec  e
24db: 24           inc  h
24dc: 05           dec  b
24dd: 95           sub  l
24de: 1d           dec  e
24df: 34           inc  (hl)
24e0: 05           dec  b
24e1: 95           sub  l
24e2: 20 08        jr   nz,$24EC
24e4: 05           dec  b
24e5: 31 20 1c     ld   sp,$1C20
24e8: 05           dec  b
24e9: 31 20 4c     ld   sp,$4C20
24ec: 05           dec  b
24ed: 31 22 7b     ld   sp,$7B22
24f0: 1c           inc  e
24f1: 84           add  a,h
24f2: 24           inc  h
24f3: fe 05        cp   $05
24f5: 96           sub  (hl)
24f6: 2f           cpl
24f7: 44           ld   b,h
24f8: 05           dec  b
24f9: 97           sub  a
24fa: 2f           cpl
24fb: 70           ld   (hl),b
24fc: 05           dec  b
24fd: 95           sub  l
24fe: 2f           cpl
24ff: 60           ld   h,b
2500: 05           dec  b
2501: 95           sub  l
2502: 2f           cpl
2503: 26 05        ld   h,$05
2505: 31 34 38     ld   sp,$3834
2508: 05           dec  b
2509: 94           sub  h
250a: ff           rst  $38
250b: 00           nop
250c: 44           ld   b,h
250d: 05           dec  b
250e: 31 00 58     ld   sp,$5800
2511: 05           dec  b
2512: 31 04 fe     ld   sp,$FE04
2515: 05           dec  b
2516: 96           sub  (hl)
2517: 1c           inc  e
2518: fe 05        cp   $05
251a: 98           sbc  a,b
251b: 1c           inc  e
251c: fe 05        cp   $05
251e: 99           sbc  a,c
251f: 1c           inc  e
2520: 7a           ld   a,d
2521: 05           dec  b
2522: 9a           sbc  a,d
2523: 1c           inc  e
2524: 7a           ld   a,d
2525: 05           dec  b
2526: 9b           sbc  a,e
2527: 1d           dec  e
2528: 08           ex   af,af'
2529: 1c           inc  e
252a: 83           add  a,e
252b: 20 fe        jr   nz,$252B
252d: 05           dec  b
252e: 9c           sbc  a,h
252f: 23           inc  hl
2530: 08           ex   af,af'
2531: 05           dec  b
2532: 00           nop
2533: 23           inc  hl
2534: 6c           ld   l,h
2535: 05           dec  b
2536: 00           nop
2537: 24           inc  h
2538: 4c           ld   c,h
2539: 11 80 25     ld   de,$2580
253c: 34           inc  (hl)
253d: 11 80 30     ld   de,$3080
2540: 5c           ld   e,h
2541: 11 80 31     ld   de,$3180
2544: 1c           inc  e
2545: 11 80 34     ld   de,$3480
2548: 54           ld   d,h
2549: 05           dec  b
254a: 61           ld   h,c
254b: 38 44        jr   c,$2591
254d: 05           dec  b
254e: 61           ld   h,c
254f: 38 fe        jr   c,$254F
2551: 05           dec  b
2552: 79           ld   a,c
2553: 38 7a        jr   c,$25CF
2555: 05           dec  b
2556: 7a           ld   a,d
2557: 3c           inc  a
2558: 30 05        jr   nc,$255F
255a: 7b           ld   a,e
255b: 3c           inc  a
255c: 7a           ld   a,d
255d: 05           dec  b
255e: 7c           ld   a,h
255f: ff           rst  $38
2560: 01 30 05     ld   bc,$0530
2563: 7b           ld   a,e
2564: 01 10 05     ld   bc,$0510
2567: 61           ld   h,c
2568: 04           inc  b
2569: fe 05        cp   $05
256b: 7d           ld   a,l
256c: 04           inc  b
256d: 28 05        jr   z,$2574
256f: 7b           ld   a,e
2570: 0a           ld   a,(bc)
2571: 40           ld   b,b
2572: 11 80 0e     ld   de,$0E80
2575: 4c           ld   c,h
2576: 11 80 11     ld   de,$1180
2579: 48           ld   c,b
257a: 05           dec  b
257b: 31 15 28     ld   sp,$2815
257e: 05           dec  b
257f: 01 16 4c     ld   bc,$4C16
2582: 05           dec  b
2583: 31 16 60     ld   sp,$6016
2586: 11 80 19     ld   de,$1980
2589: 70           ld   (hl),b
258a: 11 80 20     ld   de,$2080
258d: fe 05        cp   $05
258f: 7e           ld   a,(hl)
2590: 21 08 11     ld   hl,$1108
2593: 80           add  a,b
2594: 21 18 11     ld   hl,$1118
2597: 80           add  a,b
2598: 24           inc  h
2599: fe 05        cp   $05
259b: 79           ld   a,c
259c: 24           inc  h
259d: fe 05        cp   $05
259f: 7f           ld   a,a
25a0: 25           dec  h
25a1: 04           inc  b
25a2: 05           dec  b
25a3: 2d           dec  l
25a4: 25           dec  h
25a5: 74           ld   (hl),h
25a6: 05           dec  b
25a7: 2e 28        ld   l,$28
25a9: fe 05        cp   $05
25ab: 81           add  a,c
25ac: 28 fe        jr   z,$25AC
25ae: 05           dec  b
25af: 82           add  a,d
25b0: 2a 04 05     ld   hl,($0504)
25b3: 2d           dec  l
25b4: 2a 74 05     ld   hl,($0574)
25b7: 2e 2f        ld   l,$2F
25b9: 08           ex   af,af'
25ba: 11 80 2f     ld   de,$2F80
25bd: 18 11        jr   $25D0
25bf: 80           add  a,b
25c0: 31 44 05     ld   sp,$0544
25c3: 31 31 58     ld   sp,$5831
25c6: 05           dec  b
25c7: 31 31 6c     ld   sp,$6C31
25ca: 05           dec  b
25cb: 31 33 20     ld   sp,$2033
25ce: 11 80 33     ld   de,$3380
25d1: 30 11        jr   nc,$25E4
25d3: 80           add  a,b
25d4: 38 04        jr   c,$25DA
25d6: 05           dec  b
25d7: 2d           dec  l
25d8: 38 74        jr   c,$264E
25da: 05           dec  b
25db: 2e 3c        ld   l,$3C
25dd: fe 05        cp   $05
25df: 84           add  a,h
25e0: 3c           inc  a
25e1: 7a           ld   a,d
25e2: 05           dec  b
25e3: 85           add  a,l
25e4: 3e fe        ld   a,$FE
25e6: 05           dec  b
25e7: 86           add  a,(hl)
25e8: 3e 7a        ld   a,$7A
25ea: 05           dec  b
25eb: 89           adc  a,c
25ec: 3e 7a        ld   a,$7A
25ee: 05           dec  b
25ef: 8a           adc  a,d
25f0: 3e fe        ld   a,$FE
25f2: 05           dec  b
25f3: 87           add  a,a
25f4: ff           rst  $38
25f5: 01 10 05     ld   bc,$0510
25f8: 31 03 34     ld   sp,$3403
25fb: 1c           inc  e
25fc: 83           add  a,e
25fd: 05           dec  b
25fe: 68           ld   l,b
25ff: 11 80 0b     ld   de,$0B80
2602: 70           ld   (hl),b
2603: 05           dec  b
2604: 31 0b 5c     ld   sp,$5C0B
2607: 05           dec  b
2608: 31 11 08     ld   sp,$0811
260b: 05           dec  b
260c: 00           nop
260d: 13           inc  de
260e: 2c           inc  l
260f: 11 80 13     ld   de,$1380
2612: 40           ld   b,b
2613: 11 80 13     ld   de,$1380
2616: 7b           ld   a,e
2617: 1c           inc  e
2618: 84           add  a,h
2619: 15           dec  d
261a: 70           ld   (hl),b
261b: 05           dec  b
261c: 00           nop
261d: 1a           ld   a,(de)
261e: 08           ex   af,af'
261f: 05           dec  b
2620: 00           nop
2621: 1a           ld   a,(de)
2622: 1c           inc  e
2623: 05           dec  b
2624: 31 1c fe     ld   sp,$FE1C
2627: 05           dec  b
2628: 8c           adc  a,h
2629: 1c           inc  e
262a: 7a           ld   a,d
262b: 05           dec  b
262c: 8d           adc  a,l
262d: 1f           rra
262e: fe 05        cp   $05
2630: 8e           adc  a,(hl)
2631: 1f           rra
2632: 7a           ld   a,d
2633: 05           dec  b
2634: 8f           adc  a,a
2635: 22 fe 05     ld   ($05FE),hl
2638: 90           sub  b
2639: 22 7a 05     ld   ($057A),hl
263c: 91           sub  c
263d: 25           dec  h
263e: fe 05        cp   $05
2640: 92           sub  d
2641: 25           dec  h
2642: 7a           ld   a,d
2643: 05           dec  b
2644: 93           sub  e
2645: 26 14        ld   h,$14
2647: 11 80 26     ld   de,$2680
264a: 28 11        jr   z,$265D
264c: 80           add  a,b
264d: 27           daa
264e: 4c           ld   c,h
264f: 05           dec  b
2650: 00           nop
2651: 2c           inc  l
2652: 58           ld   e,b
2653: 05           dec  b
2654: 31 2c 6c     ld   sp,$6C2C
2657: 05           dec  b
2658: 31 2d 44     ld   sp,$442D
265b: 05           dec  b
265c: 31 2d 30     ld   sp,$302D
265f: 05           dec  b
2660: 31 2d 1c     ld   sp,$1C2D
2663: 05           dec  b
2664: 31 2d 08     ld   sp,$082D
2667: 05           dec  b
2668: 31 31 38     ld   sp,$3831
266b: 05           dec  b
266c: 31 31 4c     ld   sp,$4C31
266f: 05           dec  b
2670: 31 3a 04     ld   sp,$043A
2673: 05           dec  b
2674: 2d           dec  l
2675: 3a 74 05     ld   a,($0574)
2678: 2e ff        ld   l,$FF
267a: 00           nop
267b: 08           ex   af,af'
267c: 1c           inc  e
267d: 11 00 1c     ld   de,$1C00
2680: 1c           inc  e
2681: 11 00 44     ld   de,$4400
2684: 1c           inc  e
2685: 09           add  hl,bc
2686: 01 2c 1c     ld   bc,$1C2C
2689: 08           ex   af,af'
268a: 01 38 1c     ld   bc,$1C38
268d: 09           add  hl,bc
268e: 01 5c 1c     ld   bc,$1C5C
2691: 11 03 70     ld   de,$7003
2694: 1c           inc  e
2695: 11 05 08     ld   de,$0805
2698: 1c           inc  e
2699: 11 06 24     ld   de,$2406
269c: 1c           inc  e
269d: 06 07        ld   b,$07
269f: fe 05        cp   $05
26a1: 8c           adc  a,h
26a2: 08           ex   af,af'
26a3: 40           ld   b,b
26a4: 05           dec  b
26a5: 31 08 54     ld   sp,$5408
26a8: 05           dec  b
26a9: 31 08 68     ld   sp,$6808
26ac: 05           dec  b
26ad: 31 0a fe     ld   sp,$FE0A
26b0: 05           dec  b
26b1: 8e           adc  a,(hl)
26b2: 0d           dec  c
26b3: fe 05        cp   $05
26b5: 90           sub  b
26b6: 0e 0c        ld   c,$0C
26b8: 11 80 0f     ld   de,$0F80
26bb: 6c           ld   l,h
26bc: 11 80 10     ld   de,$1080
26bf: 4c           ld   c,h
26c0: 11 80 10     ld   de,$1080
26c3: fe 05        cp   $05
26c5: 92           sub  d
26c6: 11 28 11     ld   de,$1128
26c9: 80           add  a,b
26ca: 13           inc  de
26cb: 0c           inc  c
26cc: 05           dec  b
26cd: 00           nop
26ce: 13           inc  de
26cf: 6c           ld   l,h
26d0: 05           dec  b
26d1: 00           nop
26d2: 14           inc  d
26d3: 3c           inc  a
26d4: 05           dec  b
26d5: 00           nop
26d6: 26 20        ld   h,$20
26d8: 15           dec  d
26d9: 02           ld   (bc),a
26da: 26 54        ld   h,$54
26dc: 15           dec  d
26dd: 01 26 70     ld   bc,$7026
26e0: 05           dec  b
26e1: 00           nop
26e2: 2b           dec  hl
26e3: 08           ex   af,af'
26e4: 05           dec  b
26e5: 01 2e 3c     ld   bc,$3C2E
26e8: 05           dec  b
26e9: 01 2f 08     ld   bc,$082F
26ec: 05           dec  b
26ed: 00           nop
26ee: 31 3c 05     ld   sp,$053C
26f1: 01 38 08     ld   bc,$0838
26f4: 11 80 3a     ld   de,$3A80
26f7: 3c           inc  a
26f8: 05           dec  b
26f9: 31 3b 0c     ld   sp,$0C3B
26fc: 05           dec  b
26fd: 31 3b 6c     ld   sp,$6C3B
2700: 11 80 3d     ld   de,$3D80
2703: 20 11        jr   nz,$2716
2705: 80           add  a,b
2706: ff           rst  $38
2707: 00           nop
2708: 48           ld   c,b
2709: 1c           inc  e
270a: 85           add  a,l
270b: 15           dec  d
270c: 3c           inc  a
270d: 05           dec  b
270e: 01 19 3c     ld   bc,$3C19
2711: 05           dec  b
2712: 01 1f 74     ld   bc,$741F
2715: 05           dec  b
2716: 9d           sbc  a,l
2717: 20 0c        jr   nz,$2725
2719: 05           dec  b
271a: 31 20 28     ld   sp,$2820
271d: 11 80 22     ld   de,$2280
2720: 70           ld   (hl),b
2721: 1c           inc  e
2722: 83           add  a,e
2723: 24           inc  h
2724: 4c           ld   c,h
2725: 11 80 24     ld   de,$2480
2728: 5c           ld   e,h
2729: 11 80 24     ld   de,$2480
272c: 7b           ld   a,e
272d: 1c           inc  e
272e: 84           add  a,h
272f: 25           dec  h
2730: 24           inc  h
2731: 05           dec  b
2732: 31 27 0c     ld   sp,$0C27
2735: 11 80 29     ld   de,$2980
2738: 54           ld   d,h
2739: 1c           inc  e
273a: 06 2a        ld   b,$2A
273c: 34           inc  (hl)
273d: 05           dec  b
273e: 31 2c 0c     ld   sp,$0C2C
2741: 05           dec  b
2742: 31 2c 48     ld   sp,$482C
2745: 1c           inc  e
2746: 08           ex   af,af'
2747: 2c           inc  l
2748: 58           ld   e,b
2749: 1c           inc  e
274a: 11 2d 6c     ld   de,$6C2D
274d: 1c           inc  e
274e: 11 38 20     ld   de,$2038
2751: 05           dec  b
2752: 31 38 48     ld   sp,$4838
2755: 05           dec  b
2756: 31 38 70     ld   sp,$7038
2759: 05           dec  b
275a: 31 39 0c     ld   sp,$0C39
275d: 05           dec  b
275e: 31 39 34     ld   sp,$3439
2761: 05           dec  b
2762: 31 39 5c     ld   sp,$5C39
2765: 05           dec  b
2766: 31 ff 00     ld   sp,$00FF
2769: 04           inc  b
276a: 05           dec  b
276b: 2d           dec  l
276c: 00           nop
276d: 74           ld   (hl),h
276e: 05           dec  b
276f: 2e 05        ld   l,$05
2771: 70           ld   (hl),b
2772: 05           dec  b
2773: 00           nop
2774: 07           rlca
2775: 18 05        jr   $277C
2777: 00           nop
2778: 0a           ld   a,(bc)
2779: 70           ld   (hl),b
277a: 05           dec  b
277b: 00           nop
277c: 0e 28        ld   c,$28
277e: 05           dec  b
277f: 31 0e 3c     ld   sp,$3C0E
2782: 05           dec  b
2783: 31 0e 50     ld   sp,$500E
2786: 05           dec  b
2787: 31 14 fe     ld   sp,$FE14
278a: 05           dec  b
278b: 9e           sbc  a,(hl)
278c: 14           inc  d
278d: 7a           ld   a,d
278e: 05           dec  b
278f: 9f           sbc  a,a
2790: 15           dec  d
2791: 40           ld   b,b
2792: 05           dec  b
2793: 00           nop
2794: 1c           inc  e
2795: 28 05        jr   z,$279C
2797: 31 1c 50     ld   sp,$501C
279a: 05           dec  b
279b: 31 22 fe     ld   sp,$FE22
279e: 05           dec  b
279f: 9e           sbc  a,(hl)
27a0: 22 7a 05     ld   ($057A),hl
27a3: 9f           sbc  a,a
27a4: 24           inc  h
27a5: 70           ld   (hl),b
27a6: 05           dec  b
27a7: 00           nop
27a8: 2a 60 05     ld   hl,($0560)
27ab: 31 30 fe     ld   sp,$FE30
27ae: 05           dec  b
27af: 9e           sbc  a,(hl)
27b0: 30 7a        jr   nc,$282C
27b2: 05           dec  b
27b3: 9f           sbc  a,a
27b4: 38 30        jr   c,$27E6
27b6: 05           dec  b
27b7: 01 3b 60     ld   bc,$603B
27ba: 15           dec  d
27bb: 02           ld   (bc),a
27bc: 3c           inc  a
27bd: 38 15        jr   c,$27D4
27bf: 00           nop
27c0: ff           rst  $38
27c1: 00           nop
27c2: fe 05        cp   $05
27c4: a0           and  b
27c5: 02           ld   (bc),a
27c6: 4c           ld   c,h
27c7: 1c           inc  e
27c8: 83           add  a,e
27c9: 04           inc  b
27ca: fe 05        cp   $05
27cc: 9e           sbc  a,(hl)
27cd: 06 4c        ld   b,$4C
27cf: 1c           inc  e
27d0: 83           add  a,e
27d1: 08           ex   af,af'
27d2: fe 05        cp   $05
27d4: 9e           sbc  a,(hl)
27d5: 0b           dec  bc
27d6: 28 1c        jr   z,$27F4
27d8: 85           add  a,l
27d9: 0c           inc  c
27da: fe 05        cp   $05
27dc: 9e           sbc  a,(hl)
27dd: 27           daa
27de: 0c           inc  c
27df: 18 07        jr   $27E8
27e1: 28 21        jr   z,$2804
27e3: 18 07        jr   $27EC
27e5: 29           add  hl,hl
27e6: 54           ld   d,h
27e7: 18 07        jr   $27F0
27e9: 2a 3c 18     ld   hl,($183C)
27ec: 07           rlca
27ed: 2b           dec  hl
27ee: 6c           ld   l,h
27ef: 18 07        jr   $27F8
27f1: 2c           inc  l
27f2: 10 18        djnz $280C
27f4: 07           rlca
27f5: 2d           dec  l
27f6: 2c           inc  l
27f7: 18 07        jr   $2800
27f9: 2e 44        ld   l,$44
27fb: 18 07        jr   $2804
27fd: 2f           cpl
27fe: 68           ld   l,b
27ff: 18 07        jr   $2808
2801: 30 1c        jr   nc,$281F
2803: 18 07        jr   $280C
2805: 31 0c 18     ld   sp,$180C
2808: 07           rlca
2809: 32 34 18     ld   ($1834),a
280c: 07           rlca
280d: 33           inc  sp
280e: 4c           ld   c,h
280f: 18 07        jr   $2818
2811: 34           inc  (hl)
2812: 6c           ld   l,h
2813: 18 07        jr   $281C
2815: 35           dec  (hl)
2816: 3c           inc  a
2817: 18 07        jr   $2820
2819: 36 24        ld   (hl),$24
281b: 18 07        jr   $2824
281d: 37           scf
281e: 54           ld   d,h
281f: 18 07        jr   $2828
2821: 38 10        jr   c,$2833
2823: 18 07        jr   $282C
2825: 39           add  hl,sp
2826: 68           ld   l,b
2827: 18 07        jr   $2830
2829: 3a 38 18     ld   a,($1838)
282c: 07           rlca
282d: 3b           dec  sp
282e: 24           inc  h
282f: 18 07        jr   $2838
2831: 3c           inc  a
2832: 4c           ld   c,h
2833: 18 07        jr   $283C
2835: 3f           ccf
2836: 0c           inc  c
2837: 18 07        jr   $2840
2839: 3f           ccf
283a: 6c           ld   l,h
283b: 18 07        jr   $2844
283d: ff           rst  $38
283e: e8           ret  pe
283f: 0a           ld   a,(bc)
2840: 10 11        djnz $2853
2842: 12           ld   (de),a
2843: 13           inc  de
2844: 1a           ld   a,(de)
2845: 0a           ld   a,(bc)
2846: 1b           dec  de
2847: 1c           inc  e
2848: 0a           ld   a,(bc)
2849: 0a           ld   a,(bc)
284a: 23           inc  hl
284b: 24           inc  h
284c: 27           daa
284d: 28 0a        jr   z,$2859
284f: 0a           ld   a,(bc)
2850: 0a           ld   a,(bc)
2851: 2b           dec  hl
2852: 27           daa
2853: 28 31        jr   z,$2886
2855: 34           inc  (hl)
2856: 35           dec  (hl)
2857: 36 27        ld   (hl),$27
2859: 28 39        jr   z,$2894
285b: 3a 3d e8     ld   a,($E83D)
285e: 14           inc  d
285f: 15           dec  d
2860: 16 17        ld   d,$17
2862: 0a           ld   a,(bc)
2863: 0a           ld   a,(bc)
2864: 0a           ld   a,(bc)
2865: 1e 1f        ld   e,$1F
2867: 20 1d        jr   nz,$2886
2869: 25           dec  h
286a: 0a           ld   a,(bc)
286b: 0a           ld   a,(bc)
286c: 0a           ld   a,(bc)
286d: 0a           ld   a,(bc)
286e: 0a           ld   a,(bc)
286f: 0a           ld   a,(bc)
2870: 2c           inc  l
2871: 17           rla
2872: 0a           ld   a,(bc)
2873: 30 0a        jr   nc,$287F
2875: 37           scf
2876: 38 1f        jr   c,$2897
2878: 0a           ld   a,(bc)
2879: 3b           dec  sp
287a: 3c           inc  a
287b: 3e e8        ld   a,$E8
287d: 0a           ld   a,(bc)
287e: 18 19        jr   $2899
2880: 0a           ld   a,(bc)
2881: 0a           ld   a,(bc)
2882: 0a           ld   a,(bc)
2883: 0a           ld   a,(bc)
2884: 0a           ld   a,(bc)
2885: 21 22 0a     ld   hl,$0A22
2888: 0a           ld   a,(bc)
2889: 26 29        ld   h,$29
288b: 2a 0a 0a     ld   hl,($0A0A)
288e: 2d           dec  l
288f: 24           inc  h
2890: 2e 2f        ld   l,$2F
2892: 32 33 41     ld   ($4133),a
2895: 0a           ld   a,(bc)
2896: 0a           ld   a,(bc)
2897: 3f           ccf
2898: 40           ld   b,b
2899: 0a           ld   a,(bc)
289a: 0a           ld   a,(bc)
289b: e9           jp   (hl)
289c: ff           rst  $38
289d: d1           pop  de
289e: d2 ff ff     jp   nc,$FFFF
28a1: ff           rst  $38
28a2: ff           rst  $38
28a3: ff           rst  $38
28a4: d5           push de
28a5: d6 ff        sub  $FF
28a7: ff           rst  $38
28a8: ff           rst  $38
28a9: ff           rst  $38
28aa: df           rst  $18
28ab: ff           rst  $38
28ac: ff           rst  $38
28ad: e5           push hl
28ae: e6 e9        and  $E9
28b0: ea ee ef     jp   pe,$EFEE
28b3: ff           rst  $38
28b4: ff           rst  $38
28b5: f3           di
28b6: f4 ff ff     call p,$FFFF
28b9: ff           rst  $38
28ba: e9           jp   (hl)
28bb: d0           ret  nc
28bc: ff           rst  $38
28bd: d3 ff        out  ($FF),a
28bf: ff           rst  $38
28c0: ff           rst  $38
28c1: ff           rst  $38
28c2: ff           rst  $38
28c3: d7           rst  $10
28c4: d8           ret  c
28c5: db dc        in   a,($DC)
28c7: dd           db   $dd
28c8: de e0        sbc  a,$E0
28ca: ff           rst  $38
28cb: ff           rst  $38
28cc: e7           rst  $20
28cd: e8           ret  pe
28ce: eb           ex   de,hl
28cf: ec ff f0     call pe,$F0FF
28d2: f1           pop  af
28d3: f2 f5 f6     jp   p,$F6F5
28d6: ff           rst  $38
28d7: ff           rst  $38
28d8: f9           ld   sp,hl
28d9: e9           jp   (hl)
28da: ff           rst  $38
28db: ff           rst  $38
28dc: d4 ff ff     call nc,$FFFF
28df: ff           rst  $38
28e0: ff           rst  $38
28e1: ff           rst  $38
28e2: d9           exx
28e3: da ff ff     jp   c,$FFFF
28e6: ff           rst  $38
28e7: ff           rst  $38
28e8: e1           pop  hl
28e9: e2 e3 e4     jp   po,$E4E3
28ec: ff           rst  $38
28ed: ff           rst  $38
28ee: ed           db   $ed
28ef: ff           rst  $38
28f0: ff           rst  $38
28f1: ff           rst  $38
28f2: ff           rst  $38
28f3: ff           rst  $38
28f4: f7           rst  $30
28f5: f8           ret  m
28f6: fa fb e9     jp   m,$E9FB
28f9: 00           nop
28fa: 01 04 05     ld   bc,$0504
28fd: 08           ex   af,af'
28fe: 09           add  hl,bc
28ff: 0c           inc  c
2900: 0d           dec  c
2901: 10 11        djnz $2914
2903: 14           inc  d
2904: 15           dec  d
2905: 18 19        jr   $2920
2907: 1c           inc  e
2908: 1d           dec  e
2909: 20 21        jr   nz,$292C
290b: 24           inc  h
290c: 25           dec  h
290d: 28 29        jr   z,$2938
290f: 2c           inc  l
2910: 2d           dec  l
2911: 30 31        jr   nc,$2944
2913: 34           inc  (hl)
2914: 35           dec  (hl)
2915: 38 39        jr   c,$2950
2917: e9           jp   (hl)
2918: 02           ld   (bc),a
2919: 03           inc  bc
291a: 06 07        ld   b,$07
291c: 0a           ld   a,(bc)
291d: 0b           dec  bc
291e: 0e 0f        ld   c,$0F
2920: 12           ld   (de),a
2921: 13           inc  de
2922: 16 17        ld   d,$17
2924: 1a           ld   a,(de)
2925: 1b           dec  de
2926: 1e 1f        ld   e,$1F
2928: 22 23 26     ld   ($2623),hl
292b: 27           daa
292c: 2a 2b 2e     ld   hl,($2E2B)
292f: 2f           cpl
2930: 32 33 36     ld   ($3633),a
2933: 37           scf
2934: 3a 3b eb     ld   a,($EB3B)
2937: 00           nop
2938: 01 04 05     ld   bc,$0504
293b: 08           ex   af,af'
293c: 09           add  hl,bc
293d: 0c           inc  c
293e: 0d           dec  c
293f: 10 11        djnz $2952
2941: 14           inc  d
2942: 15           dec  d
2943: 18 19        jr   $295E
2945: 1c           inc  e
2946: 1d           dec  e
2947: 20 21        jr   nz,$296A
2949: 24           inc  h
294a: 25           dec  h
294b: 28 29        jr   z,$2976
294d: 2c           inc  l
294e: 2d           dec  l
294f: 30 31        jr   nc,$2982
2951: 34           inc  (hl)
2952: 35           dec  (hl)
2953: 38 39        jr   c,$298E
2955: eb           ex   de,hl
2956: 02           ld   (bc),a
2957: 03           inc  bc
2958: 06 07        ld   b,$07
295a: 0a           ld   a,(bc)
295b: 0b           dec  bc
295c: 0e 0f        ld   c,$0F
295e: 12           ld   (de),a
295f: 13           inc  de
2960: 16 17        ld   d,$17
2962: 1a           ld   a,(de)
2963: 1b           dec  de
2964: 1e 1f        ld   e,$1F
2966: 22 23 26     ld   ($2623),hl
2969: 27           daa
296a: 2a 2b 2e     ld   hl,($2E2B)
296d: 2f           cpl
296e: 32 33 36     ld   ($3633),a
2971: 37           scf
2972: 3a 3b dd     ld   a,($DD3B)
2975: 00           nop
2976: 01 04 05     ld   bc,$0504
2979: 08           ex   af,af'
297a: 09           add  hl,bc
297b: 0c           inc  c
297c: 0d           dec  c
297d: 00           nop
297e: 01 04 05     ld   bc,$0504
2981: 08           ex   af,af'
2982: 09           add  hl,bc
2983: 0c           inc  c
2984: 0d           dec  c
2985: 00           nop
2986: 01 04 05     ld   bc,$0504
2989: 08           ex   af,af'
298a: 09           add  hl,bc
298b: 0c           inc  c
298c: 0d           dec  c
298d: 00           nop
298e: 01 04 05     ld   bc,$0504
2991: 08           ex   af,af'
2992: 09           add  hl,bc
2993: dd           db   $dd
2994: 02           ld   (bc),a
2995: 03           inc  bc
2996: 06 07        ld   b,$07
2998: 0a           ld   a,(bc)
2999: 0b           dec  bc
299a: 0e 0f        ld   c,$0F
299c: 02           ld   (bc),a
299d: 03           inc  bc
299e: 06 07        ld   b,$07
29a0: 0a           ld   a,(bc)
29a1: 0b           dec  bc
29a2: 0e 0f        ld   c,$0F
29a4: 02           ld   (bc),a
29a5: 03           inc  bc
29a6: 06 07        ld   b,$07
29a8: 0a           ld   a,(bc)
29a9: 0b           dec  bc
29aa: 0e 0f        ld   c,$0F
29ac: 02           ld   (bc),a
29ad: 03           inc  bc
29ae: 06 07        ld   b,$07
29b0: 0a           ld   a,(bc)
29b1: 0b           dec  bc
29b2: dc 09 09     call c,$0909
29b5: 09           add  hl,bc
29b6: 09           add  hl,bc
29b7: 09           add  hl,bc
29b8: 09           add  hl,bc
29b9: 09           add  hl,bc
29ba: 35           dec  (hl)
29bb: 36 37        ld   (hl),$37
29bd: 38 39        jr   c,$29F8
29bf: 09           add  hl,bc
29c0: 09           add  hl,bc
29c1: 09           add  hl,bc
29c2: 09           add  hl,bc
29c3: 09           add  hl,bc
29c4: 09           add  hl,bc
29c5: 09           add  hl,bc
29c6: 09           add  hl,bc
29c7: 09           add  hl,bc
29c8: 09           add  hl,bc
29c9: 09           add  hl,bc
29ca: 09           add  hl,bc
29cb: 09           add  hl,bc
29cc: 32 33 34     ld   ($3433),a
29cf: 09           add  hl,bc
29d0: 09           add  hl,bc
29d1: a8           xor  b
29d2: 00           nop
29d3: 00           nop
29d4: 00           nop
29d5: 00           nop
29d6: 00           nop
29d7: 00           nop
29d8: 00           nop
29d9: 00           nop
29da: 00           nop
29db: 00           nop
29dc: 00           nop
29dd: 00           nop
29de: 00           nop
29df: 00           nop
29e0: 00           nop
29e1: 00           nop
29e2: 00           nop
29e3: 00           nop
29e4: 00           nop
29e5: 00           nop
29e6: 00           nop
29e7: 00           nop
29e8: 00           nop
29e9: 00           nop
29ea: 00           nop
29eb: 00           nop
29ec: 00           nop
29ed: 00           nop
29ee: 00           nop
29ef: 00           nop
29f0: cc 00 00     call z,$0000
29f3: 00           nop
29f4: 00           nop
29f5: 00           nop
29f6: 00           nop
29f7: 00           nop
29f8: 00           nop
29f9: 00           nop
29fa: 00           nop
29fb: 00           nop
29fc: 00           nop
29fd: 00           nop
29fe: 00           nop
29ff: 00           nop
2a00: 00           nop
2a01: 00           nop
2a02: 00           nop
2a03: 00           nop
2a04: 00           nop
2a05: 00           nop
2a06: 00           nop
2a07: 00           nop
2a08: 00           nop
2a09: 00           nop
2a0a: 00           nop
2a0b: 00           nop
2a0c: 00           nop
2a0d: 00           nop
2a0e: 00           nop
2a0f: cc 03 03     call z,$0303
2a12: 03           inc  bc
2a13: 03           inc  bc
2a14: 03           inc  bc
2a15: 03           inc  bc
2a16: 03           inc  bc
2a17: 03           inc  bc
2a18: 03           inc  bc
2a19: 03           inc  bc
2a1a: 03           inc  bc
2a1b: 03           inc  bc
2a1c: 03           inc  bc
2a1d: 03           inc  bc
2a1e: 03           inc  bc
2a1f: 03           inc  bc
2a20: 03           inc  bc
2a21: 03           inc  bc
2a22: 03           inc  bc
2a23: 03           inc  bc
2a24: 03           inc  bc
2a25: 03           inc  bc
2a26: 03           inc  bc
2a27: 03           inc  bc
2a28: 03           inc  bc
2a29: 03           inc  bc
2a2a: 03           inc  bc
2a2b: 03           inc  bc
2a2c: 03           inc  bc
2a2d: 03           inc  bc
2a2e: ab           xor  e
2a2f: 30 31        jr   nc,$2A62
2a31: 34           inc  (hl)
2a32: 35           dec  (hl)
2a33: 38 39        jr   c,$2A6E
2a35: f8           ret  m
2a36: f9           ld   sp,hl
2a37: 00           nop
2a38: 01 04 05     ld   bc,$0504
2a3b: 58           ld   e,b
2a3c: 59           ld   e,c
2a3d: f0           ret  p
2a3e: f0           ret  p
2a3f: f0           ret  p
2a40: 68           ld   l,b
2a41: 18 19        jr   $2A5C
2a43: 1c           inc  e
2a44: 1d           dec  e
2a45: 20 21        jr   nz,$2A68
2a47: 24           inc  h
2a48: 25           dec  h
2a49: 28 29        jr   z,$2A74
2a4b: 2c           inc  l
2a4c: 2d           dec  l
2a4d: ab           xor  e
2a4e: 32 33 36     ld   ($3633),a
2a51: 37           scf
2a52: 3a 3b fa     ld   a,($FA3B)
2a55: fb           ei
2a56: 02           ld   (bc),a
2a57: 03           inc  bc
2a58: 06 07        ld   b,$07
2a5a: 5a           ld   e,d
2a5b: 5b           ld   e,e
2a5c: f0           ret  p
2a5d: f0           ret  p
2a5e: f0           ret  p
2a5f: 69           ld   l,c
2a60: 1a           ld   a,(de)
2a61: 1b           dec  de
2a62: 1e 1f        ld   e,$1F
2a64: 22 23 26     ld   ($2623),hl
2a67: 27           daa
2a68: 2a 2b 2e     ld   hl,($2E2B)
2a6b: 2f           cpl
2a6c: ab           xor  e
2a6d: 2c           inc  l
2a6e: 2d           dec  l
2a6f: 30 31        jr   nc,$2AA2
2a71: 34           inc  (hl)
2a72: 35           dec  (hl)
2a73: 38 39        jr   c,$2AAE
2a75: f8           ret  m
2a76: f9           ld   sp,hl
2a77: 00           nop
2a78: 01 5c 5d     ld   bc,$5D5C
2a7b: f0           ret  p
2a7c: f0           ret  p
2a7d: f0           ret  p
2a7e: 6a           ld   l,d
2a7f: 14           inc  d
2a80: 15           dec  d
2a81: 18 19        jr   $2A9C
2a83: 1c           inc  e
2a84: 1d           dec  e
2a85: 20 21        jr   nz,$2AA8
2a87: 24           inc  h
2a88: 25           dec  h
2a89: 28 29        jr   z,$2AB4
2a8b: ab           xor  e
2a8c: 2e 2f        ld   l,$2F
2a8e: 32 33 36     ld   ($3633),a
2a91: 37           scf
2a92: 3a 3b fa     ld   a,($FA3B)
2a95: fb           ei
2a96: 02           ld   (bc),a
2a97: 03           inc  bc
2a98: 5e           ld   e,(hl)
2a99: 5f           ld   e,a
2a9a: f0           ret  p
2a9b: f0           ret  p
2a9c: f0           ret  p
2a9d: 6b           ld   l,e
2a9e: 16 17        ld   d,$17
2aa0: 1a           ld   a,(de)
2aa1: 1b           dec  de
2aa2: 1e 1f        ld   e,$1F
2aa4: 22 23 26     ld   ($2623),hl
2aa7: 27           daa
2aa8: 2a 2b ab     ld   hl,($AB2B)
2aab: 34           inc  (hl)
2aac: 35           dec  (hl)
2aad: 38 39        jr   c,$2AE8
2aaf: 3c           inc  a
2ab0: 3d           dec  a
2ab1: 3e 3f        ld   a,$3F
2ab3: 40           ld   b,b
2ab4: 41           ld   b,c
2ab5: 42           ld   b,d
2ab6: 43           ld   b,e
2ab7: 44           ld   b,h
2ab8: 45           ld   b,l
2ab9: 46           ld   b,(hl)
2aba: 47           ld   b,a
2abb: 48           ld   c,b
2abc: 49           ld   c,c
2abd: 4a           ld   c,d
2abe: 4b           ld   c,e
2abf: 4c           ld   c,h
2ac0: 4d           ld   c,l
2ac1: 4e           ld   c,(hl)
2ac2: 4f           ld   c,a
2ac3: 50           ld   d,b
2ac4: 51           ld   d,c
2ac5: 52           ld   d,d
2ac6: 53           ld   d,e
2ac7: 54           ld   d,h
2ac8: 55           ld   d,l
2ac9: ab           xor  e
2aca: 36 37        ld   (hl),$37
2acc: 3a 3b 56     ld   a,($563B)
2acf: 57           ld   d,a
2ad0: 60           ld   h,b
2ad1: 61           ld   h,c
2ad2: 60           ld   h,b
2ad3: 61           ld   h,c
2ad4: 62           ld   h,d
2ad5: 63           ld   h,e
2ad6: 62           ld   h,d
2ad7: 63           ld   h,e
2ad8: 60           ld   h,b
2ad9: 61           ld   h,c
2ada: 62           ld   h,d
2adb: 63           ld   h,e
2adc: 60           ld   h,b
2add: 61           ld   h,c
2ade: 60           ld   h,b
2adf: 61           ld   h,c
2ae0: 62           ld   h,d
2ae1: 63           ld   h,e
2ae2: 60           ld   h,b
2ae3: 61           ld   h,c
2ae4: 60           ld   h,b
2ae5: 61           ld   h,c
2ae6: 62           ld   h,d
2ae7: 63           ld   h,e
2ae8: ab           xor  e
2ae9: 28 29        jr   z,$2B14
2aeb: 2c           inc  l
2aec: 2d           dec  l
2aed: 58           ld   e,b
2aee: 59           ld   e,c
2aef: f0           ret  p
2af0: f0           ret  p
2af1: f0           ret  p
2af2: f0           ret  p
2af3: f0           ret  p
2af4: f0           ret  p
2af5: f0           ret  p
2af6: f0           ret  p
2af7: f0           ret  p
2af8: f0           ret  p
2af9: f0           ret  p
2afa: f0           ret  p
2afb: f0           ret  p
2afc: f0           ret  p
2afd: f0           ret  p
2afe: f0           ret  p
2aff: f0           ret  p
2b00: f0           ret  p
2b01: f0           ret  p
2b02: f0           ret  p
2b03: f0           ret  p
2b04: f0           ret  p
2b05: f0           ret  p
2b06: f0           ret  p
2b07: ab           xor  e
2b08: 2a 2b 2e     ld   hl,($2E2B)
2b0b: 2f           cpl
2b0c: 5a           ld   e,d
2b0d: 5b           ld   e,e
2b0e: f0           ret  p
2b0f: f0           ret  p
2b10: f0           ret  p
2b11: f0           ret  p
2b12: f0           ret  p
2b13: f0           ret  p
2b14: f0           ret  p
2b15: f0           ret  p
2b16: f0           ret  p
2b17: f0           ret  p
2b18: f0           ret  p
2b19: f0           ret  p
2b1a: f0           ret  p
2b1b: f0           ret  p
2b1c: f0           ret  p
2b1d: f0           ret  p
2b1e: f0           ret  p
2b1f: f0           ret  p
2b20: f0           ret  p
2b21: f0           ret  p
2b22: f0           ret  p
2b23: f0           ret  p
2b24: f0           ret  p
2b25: f0           ret  p
2b26: ab           xor  e
2b27: 0c           inc  c
2b28: 0d           dec  c
2b29: 10 11        djnz $2B3C
2b2b: 5c           ld   e,h
2b2c: 5d           ld   e,l
2b2d: f0           ret  p
2b2e: f0           ret  p
2b2f: f0           ret  p
2b30: f0           ret  p
2b31: f0           ret  p
2b32: f0           ret  p
2b33: f0           ret  p
2b34: f0           ret  p
2b35: f0           ret  p
2b36: f0           ret  p
2b37: f0           ret  p
2b38: f0           ret  p
2b39: f0           ret  p
2b3a: f0           ret  p
2b3b: f0           ret  p
2b3c: f0           ret  p
2b3d: f0           ret  p
2b3e: f0           ret  p
2b3f: f0           ret  p
2b40: f0           ret  p
2b41: f0           ret  p
2b42: f0           ret  p
2b43: f0           ret  p
2b44: f0           ret  p
2b45: ab           xor  e
2b46: 0e 0f        ld   c,$0F
2b48: 12           ld   (de),a
2b49: 13           inc  de
2b4a: 5e           ld   e,(hl)
2b4b: 5f           ld   e,a
2b4c: f0           ret  p
2b4d: f0           ret  p
2b4e: f0           ret  p
2b4f: f0           ret  p
2b50: f0           ret  p
2b51: f0           ret  p
2b52: f0           ret  p
2b53: f0           ret  p
2b54: f0           ret  p
2b55: f0           ret  p
2b56: f0           ret  p
2b57: f0           ret  p
2b58: f0           ret  p
2b59: f0           ret  p
2b5a: f0           ret  p
2b5b: f0           ret  p
2b5c: f0           ret  p
2b5d: f0           ret  p
2b5e: f0           ret  p
2b5f: f0           ret  p
2b60: f0           ret  p
2b61: f0           ret  p
2b62: f0           ret  p
2b63: f0           ret  p
2b64: e9           jp   (hl)
2b65: 0c           inc  c
2b66: 0d           dec  c
2b67: 10 11        djnz $2B7A
2b69: 14           inc  d
2b6a: 15           dec  d
2b6b: 4a           ld   c,d
2b6c: 4b           ld   c,e
2b6d: 4c           ld   c,h
2b6e: 4d           ld   c,l
2b6f: 4e           ld   c,(hl)
2b70: 4f           ld   c,a
2b71: 50           ld   d,b
2b72: 51           ld   d,c
2b73: 52           ld   d,d
2b74: 53           ld   d,e
2b75: 54           ld   d,h
2b76: 55           ld   d,l
2b77: 56           ld   d,(hl)
2b78: 57           ld   d,a
2b79: 58           ld   e,b
2b7a: 59           ld   e,c
2b7b: 5a           ld   e,d
2b7c: 5b           ld   e,e
2b7d: 04           inc  b
2b7e: 05           dec  b
2b7f: 08           ex   af,af'
2b80: 09           add  hl,bc
2b81: 0c           inc  c
2b82: 0d           dec  c
2b83: e9           jp   (hl)
2b84: 0e 0f        ld   c,$0F
2b86: 45           ld   b,l
2b87: 46           ld   b,(hl)
2b88: 47           ld   b,a
2b89: 48           ld   c,b
2b8a: 49           ld   c,c
2b8b: be           cp   (hl)
2b8c: bf           cp   a
2b8d: ff           rst  $38
2b8e: ff           rst  $38
2b8f: ff           rst  $38
2b90: ff           rst  $38
2b91: ff           rst  $38
2b92: d7           rst  $10
2b93: d8           ret  c
2b94: db dc        in   a,($DC)
2b96: dd           db   $dd
2b97: de e0        sbc  a,$E0
2b99: ff           rst  $38
2b9a: ff           rst  $38
2b9b: 5c           ld   e,h
2b9c: 5d           ld   e,l
2b9d: 5e           ld   e,(hl)
2b9e: 5f           ld   e,a
2b9f: 60           ld   h,b
2ba0: 61           ld   h,c
2ba1: 0f           rrca
2ba2: e9           jp   (hl)
2ba3: 10 42        djnz $2BE7
2ba5: 43           ld   b,e
2ba6: bd           cp   l
2ba7: fa fb ff     jp   m,$FFFB
2baa: ff           rst  $38
2bab: d4 ff ff     call nc,$FFFF
2bae: ff           rst  $38
2baf: ff           rst  $38
2bb0: ff           rst  $38
2bb1: d9           exx
2bb2: da ff ff     jp   c,$FFFF
2bb5: ff           rst  $38
2bb6: ff           rst  $38
2bb7: e1           pop  hl
2bb8: e2 e3 e4     jp   po,$E4E3
2bbb: ff           rst  $38
2bbc: ff           rst  $38
2bbd: ed           db   $ed
2bbe: ff           rst  $38
2bbf: 62           ld   h,d
2bc0: 63           ld   h,e
2bc1: e9           jp   (hl)
2bc2: 40           ld   b,b
2bc3: 41           ld   b,c
2bc4: fd           db   $fd
2bc5: ff           rst  $38
2bc6: ff           rst  $38
2bc7: ff           rst  $38
2bc8: ff           rst  $38
2bc9: ff           rst  $38
2bca: d5           push de
2bcb: d6 ff        sub  $FF
2bcd: ff           rst  $38
2bce: ff           rst  $38
2bcf: ff           rst  $38
2bd0: df           rst  $18
2bd1: ff           rst  $38
2bd2: ff           rst  $38
2bd3: e5           push hl
2bd4: e6 e9        and  $E9
2bd6: ea ee ef     jp   pe,$EFEE
2bd9: ff           rst  $38
2bda: ff           rst  $38
2bdb: f3           di
2bdc: f4 ff ff     call p,$FFFF
2bdf: 64           ld   h,h
2be0: e9           jp   (hl)
2be1: d0           ret  nc
2be2: fc d3 ff     call m,$FFD3
2be5: ff           rst  $38
2be6: ff           rst  $38
2be7: ff           rst  $38
2be8: ff           rst  $38
2be9: d7           rst  $10
2bea: d8           ret  c
2beb: db dc        in   a,($DC)
2bed: 74           ld   (hl),h
2bee: 75           ld   (hl),l
2bef: 76           halt
2bf0: 77           ld   (hl),a
2bf1: 78           ld   a,b
2bf2: 79           ld   a,c
2bf3: 7a           ld   a,d
2bf4: 7b           ld   a,e
2bf5: 7c           ld   a,h
2bf6: 7d           ld   a,l
2bf7: 7e           ld   a,(hl)
2bf8: f1           pop  af
2bf9: f2 f5 f6     jp   p,$F6F5
2bfc: ff           rst  $38
2bfd: ff           rst  $38
2bfe: f9           ld   sp,hl
2bff: e9           jp   (hl)
2c00: ff           rst  $38
2c01: ff           rst  $38
2c02: d4 ff ff     call nc,$FFFF
2c05: ff           rst  $38
2c06: ff           rst  $38
2c07: 6e           ld   l,(hl)
2c08: 6f           ld   l,a
2c09: 70           ld   (hl),b
2c0a: 71           ld   (hl),c
2c0b: 72           ld   (hl),d
2c0c: 73           ld   (hl),e
2c0d: 03           inc  bc
2c0e: 06 07        ld   b,$07
2c10: 0a           ld   a,(bc)
2c11: 0b           dec  bc
2c12: 0e 0f        ld   c,$0F
2c14: 12           ld   (de),a
2c15: 13           inc  de
2c16: 7f           ld   a,a
2c17: 80           add  a,b
2c18: 81           add  a,c
2c19: 82           add  a,d
2c1a: f7           rst  $30
2c1b: f8           ret  m
2c1c: fa fb e9     jp   m,$E9FB
2c1f: ff           rst  $38
2c20: ff           rst  $38
2c21: d5           push de
2c22: 69           ld   l,c
2c23: 6a           ld   l,d
2c24: 6b           ld   l,e
2c25: 6c           ld   l,h
2c26: 6d           ld   l,l
2c27: 14           inc  d
2c28: 15           dec  d
2c29: 18 19        jr   $2C44
2c2b: 1c           inc  e
2c2c: 1d           dec  e
2c2d: 20 21        jr   nz,$2C50
2c2f: 24           inc  h
2c30: 25           dec  h
2c31: 28 29        jr   z,$2C5C
2c33: 2c           inc  l
2c34: 2d           dec  l
2c35: 30 31        jr   nc,$2C68
2c37: 34           inc  (hl)
2c38: 83           add  a,e
2c39: 84           add  a,h
2c3a: 85           add  a,l
2c3b: ff           rst  $38
2c3c: ff           rst  $38
2c3d: e9           jp   (hl)
2c3e: 65           ld   h,l
2c3f: 66           ld   h,(hl)
2c40: 67           ld   h,a
2c41: 68           ld   l,b
2c42: 0e 0f        ld   c,$0F
2c44: 12           ld   (de),a
2c45: 13           inc  de
2c46: 16 17        ld   d,$17
2c48: 1a           ld   a,(de)
2c49: 1b           dec  de
2c4a: 1e 1f        ld   e,$1F
2c4c: 22 23 26     ld   ($2623),hl
2c4f: 27           daa
2c50: 2a 2b 2e     ld   hl,($2E2B)
2c53: 2f           cpl
2c54: 32 33 36     ld   ($3633),a
2c57: 37           scf
2c58: 3a 86 87     ld   a,($8786)
2c5b: 88           adc  a,b
2c5c: dd           db   $dd
2c5d: fe ff        cp   $FF
2c5f: fe ff        cp   $FF
2c61: fe ff        cp   $FF
2c63: fe ff        cp   $FF
2c65: fe ff        cp   $FF
2c67: fe ff        cp   $FF
2c69: fe ff        cp   $FF
2c6b: fe ff        cp   $FF
2c6d: fe ff        cp   $FF
2c6f: fe ff        cp   $FF
2c71: fe ff        cp   $FF
2c73: fe ff        cp   $FF
2c75: fe ff        cp   $FF
2c77: fe ff        cp   $FF
2c79: fe ff        cp   $FF
2c7b: 88           adc  a,b
2c7c: aa           xor  d
2c7d: ab           xor  e
2c7e: aa           xor  d
2c7f: ab           xor  e
2c80: aa           xor  d
2c81: ab           xor  e
2c82: aa           xor  d
2c83: ab           xor  e
2c84: aa           xor  d
2c85: ab           xor  e
2c86: aa           xor  d
2c87: ab           xor  e
2c88: aa           xor  d
2c89: ab           xor  e
2c8a: aa           xor  d
2c8b: ab           xor  e
2c8c: aa           xor  d
2c8d: ab           xor  e
2c8e: aa           xor  d
2c8f: ab           xor  e
2c90: aa           xor  d
2c91: ab           xor  e
2c92: aa           xor  d
2c93: ab           xor  e
2c94: aa           xor  d
2c95: ab           xor  e
2c96: aa           xor  d
2c97: ab           xor  e
2c98: aa           xor  d
2c99: ab           xor  e
2c9a: 88           adc  a,b
2c9b: 0a           ld   a,(bc)
2c9c: 0a           ld   a,(bc)
2c9d: 0a           ld   a,(bc)
2c9e: 0a           ld   a,(bc)
2c9f: 0a           ld   a,(bc)
2ca0: 0a           ld   a,(bc)
2ca1: 0a           ld   a,(bc)
2ca2: 0a           ld   a,(bc)
2ca3: 0a           ld   a,(bc)
2ca4: 0a           ld   a,(bc)
2ca5: 0a           ld   a,(bc)
2ca6: 0a           ld   a,(bc)
2ca7: 0a           ld   a,(bc)
2ca8: 0a           ld   a,(bc)
2ca9: 0a           ld   a,(bc)
2caa: 0a           ld   a,(bc)
2cab: 08           ex   af,af'
2cac: 08           ex   af,af'
2cad: 08           ex   af,af'
2cae: 08           ex   af,af'
2caf: 08           ex   af,af'
2cb0: 08           ex   af,af'
2cb1: 08           ex   af,af'
2cb2: 08           ex   af,af'
2cb3: 08           ex   af,af'
2cb4: 08           ex   af,af'
2cb5: 08           ex   af,af'
2cb6: 08           ex   af,af'
2cb7: 08           ex   af,af'
2cb8: 08           ex   af,af'
2cb9: 88           adc  a,b
2cba: 08           ex   af,af'
2cbb: 08           ex   af,af'
2cbc: 08           ex   af,af'
2cbd: 08           ex   af,af'
2cbe: 08           ex   af,af'
2cbf: 08           ex   af,af'
2cc0: 08           ex   af,af'
2cc1: 08           ex   af,af'
2cc2: 0a           ld   a,(bc)
2cc3: 0a           ld   a,(bc)
2cc4: 0a           ld   a,(bc)
2cc5: 0a           ld   a,(bc)
2cc6: 0a           ld   a,(bc)
2cc7: 0a           ld   a,(bc)
2cc8: 0a           ld   a,(bc)
2cc9: 0a           ld   a,(bc)
2cca: 08           ex   af,af'
2ccb: 08           ex   af,af'
2ccc: 08           ex   af,af'
2ccd: 08           ex   af,af'
2cce: 08           ex   af,af'
2ccf: 08           ex   af,af'
2cd0: 08           ex   af,af'
2cd1: 08           ex   af,af'
2cd2: 08           ex   af,af'
2cd3: 08           ex   af,af'
2cd4: 08           ex   af,af'
2cd5: 08           ex   af,af'
2cd6: 08           ex   af,af'
2cd7: 08           ex   af,af'
2cd8: cd 43 43     call $4343
2cdb: 43           ld   b,e
2cdc: 43           ld   b,e
2cdd: 43           ld   b,e
2cde: 43           ld   b,e
2cdf: 43           ld   b,e
2ce0: 43           ld   b,e
2ce1: 43           ld   b,e
2ce2: 43           ld   b,e
2ce3: 43           ld   b,e
2ce4: 43           ld   b,e
2ce5: 43           ld   b,e
2ce6: 43           ld   b,e
2ce7: 43           ld   b,e
2ce8: 43           ld   b,e
2ce9: 43           ld   b,e
2cea: 43           ld   b,e
2ceb: 43           ld   b,e
2cec: 43           ld   b,e
2ced: 43           ld   b,e
2cee: 43           ld   b,e
2cef: 3f           ccf
2cf0: 3f           ccf
2cf1: 3f           ccf
2cf2: 3f           ccf
2cf3: 3f           ccf
2cf4: 3f           ccf
2cf5: 3f           ccf
2cf6: 3f           ccf
2cf7: cd 44 44     call $4444
2cfa: 44           ld   b,h
2cfb: 44           ld   b,h
2cfc: 44           ld   b,h
2cfd: 44           ld   b,h
2cfe: 44           ld   b,h
2cff: 44           ld   b,h
2d00: 44           ld   b,h
2d01: 44           ld   b,h
2d02: 44           ld   b,h
2d03: 44           ld   b,h
2d04: 44           ld   b,h
2d05: 44           ld   b,h
2d06: 44           ld   b,h
2d07: 44           ld   b,h
2d08: 44           ld   b,h
2d09: 40           ld   b,b
2d0a: 40           ld   b,b
2d0b: 40           ld   b,b
2d0c: 40           ld   b,b
2d0d: 42           ld   b,d
2d0e: 3f           ccf
2d0f: 3f           ccf
2d10: 3f           ccf
2d11: 3f           ccf
2d12: 3f           ccf
2d13: 3f           ccf
2d14: 3f           ccf
2d15: 3f           ccf
2d16: f8           ret  m
2d17: 0a           ld   a,(bc)
2d18: 10 11        djnz $2D2B
2d1a: 12           ld   (de),a
2d1b: 13           inc  de
2d1c: 1a           ld   a,(de)
2d1d: 0a           ld   a,(bc)
2d1e: 1b           dec  de
2d1f: 1c           inc  e
2d20: 0a           ld   a,(bc)
2d21: 0a           ld   a,(bc)
2d22: 23           inc  hl
2d23: 24           inc  h
2d24: 27           daa
2d25: 28 0a        jr   z,$2D31
2d27: 0a           ld   a,(bc)
2d28: 0a           ld   a,(bc)
2d29: 0a           ld   a,(bc)
2d2a: 0a           ld   a,(bc)
2d2b: fb           ei
2d2c: 03           inc  bc
2d2d: 03           inc  bc
2d2e: 03           inc  bc
2d2f: 03           inc  bc
2d30: 03           inc  bc
2d31: 03           inc  bc
2d32: 03           inc  bc
2d33: 03           inc  bc
2d34: 03           inc  bc
2d35: f8           ret  m
2d36: 14           inc  d
2d37: 15           dec  d
2d38: 16 17        ld   d,$17
2d3a: 0a           ld   a,(bc)
2d3b: 0a           ld   a,(bc)
2d3c: 0a           ld   a,(bc)
2d3d: 1e 1f        ld   e,$1F
2d3f: 20 1d        jr   nz,$2D5E
2d41: 25           dec  h
2d42: 0a           ld   a,(bc)
2d43: 0a           ld   a,(bc)
2d44: 0a           ld   a,(bc)
2d45: 0a           ld   a,(bc)
2d46: 0a           ld   a,(bc)
2d47: 0a           ld   a,(bc)
2d48: 0a           ld   a,(bc)
2d49: 0a           ld   a,(bc)
2d4a: fb           ei
2d4b: 03           inc  bc
2d4c: 03           inc  bc
2d4d: 03           inc  bc
2d4e: 03           inc  bc
2d4f: 03           inc  bc
2d50: 03           inc  bc
2d51: 03           inc  bc
2d52: 03           inc  bc
2d53: 03           inc  bc
2d54: f8           ret  m
2d55: 0a           ld   a,(bc)
2d56: 18 19        jr   $2D71
2d58: 0a           ld   a,(bc)
2d59: 0a           ld   a,(bc)
2d5a: 0a           ld   a,(bc)
2d5b: 0a           ld   a,(bc)
2d5c: 0a           ld   a,(bc)
2d5d: 21 22 0a     ld   hl,$0A22
2d60: 0a           ld   a,(bc)
2d61: 26 29        ld   h,$29
2d63: 2a 0a 0a     ld   hl,($0A0A)
2d66: 0a           ld   a,(bc)
2d67: 0a           ld   a,(bc)
2d68: 0a           ld   a,(bc)
2d69: fb           ei
2d6a: 03           inc  bc
2d6b: 03           inc  bc
2d6c: 03           inc  bc
2d6d: 03           inc  bc
2d6e: 03           inc  bc
2d6f: 03           inc  bc
2d70: 03           inc  bc
2d71: 03           inc  bc
2d72: 03           inc  bc
2d73: 9d           sbc  a,l
2d74: a0           and  b
2d75: a1           and  c
2d76: a2           and  d
2d77: a3           and  e
2d78: 9f           sbc  a,a
2d79: 9f           sbc  a,a
2d7a: 9f           sbc  a,a
2d7b: 9f           sbc  a,a
2d7c: 9f           sbc  a,a
2d7d: 9f           sbc  a,a
2d7e: 9f           sbc  a,a
2d7f: 9f           sbc  a,a
2d80: 9f           sbc  a,a
2d81: 9f           sbc  a,a
2d82: 9f           sbc  a,a
2d83: 9f           sbc  a,a
2d84: 9f           sbc  a,a
2d85: 9f           sbc  a,a
2d86: 9f           sbc  a,a
2d87: 9f           sbc  a,a
2d88: 9f           sbc  a,a
2d89: 9f           sbc  a,a
2d8a: 9f           sbc  a,a
2d8b: 9f           sbc  a,a
2d8c: 9f           sbc  a,a
2d8d: 9f           sbc  a,a
2d8e: 9f           sbc  a,a
2d8f: 9f           sbc  a,a
2d90: af           xor  a
2d91: 3f           ccf
2d92: 9d           sbc  a,l
2d93: 3f           ccf
2d94: 3f           ccf
2d95: 3f           ccf
2d96: 3f           ccf
2d97: a4           and  h
2d98: 9f           sbc  a,a
2d99: 9f           sbc  a,a
2d9a: 9f           sbc  a,a
2d9b: 9f           sbc  a,a
2d9c: 9f           sbc  a,a
2d9d: 9f           sbc  a,a
2d9e: 9f           sbc  a,a
2d9f: 9f           sbc  a,a
2da0: 9f           sbc  a,a
2da1: 9f           sbc  a,a
2da2: 9f           sbc  a,a
2da3: 9f           sbc  a,a
2da4: 9f           sbc  a,a
2da5: 9f           sbc  a,a
2da6: 9f           sbc  a,a
2da7: 9f           sbc  a,a
2da8: 9f           sbc  a,a
2da9: 9f           sbc  a,a
2daa: 9f           sbc  a,a
2dab: 9f           sbc  a,a
2dac: 9f           sbc  a,a
2dad: 9f           sbc  a,a
2dae: aa           xor  d
2daf: 3f           ccf
2db0: 3f           ccf
2db1: 9d           sbc  a,l
2db2: 3f           ccf
2db3: 3f           ccf
2db4: 3f           ccf
2db5: 3f           ccf
2db6: 3f           ccf
2db7: a5           and  l
2db8: 9f           sbc  a,a
2db9: 9f           sbc  a,a
2dba: 9f           sbc  a,a
2dbb: 9f           sbc  a,a
2dbc: 9f           sbc  a,a
2dbd: 9f           sbc  a,a
2dbe: 9f           sbc  a,a
2dbf: 9f           sbc  a,a
2dc0: 9f           sbc  a,a
2dc1: 9f           sbc  a,a
2dc2: 9f           sbc  a,a
2dc3: 9f           sbc  a,a
2dc4: 9f           sbc  a,a
2dc5: 9f           sbc  a,a
2dc6: 9f           sbc  a,a
2dc7: 9f           sbc  a,a
2dc8: 9f           sbc  a,a
2dc9: 9f           sbc  a,a
2dca: 9f           sbc  a,a
2dcb: 9f           sbc  a,a
2dcc: af           xor  a
2dcd: 3f           ccf
2dce: 3f           ccf
2dcf: 3f           ccf
2dd0: 9d           sbc  a,l
2dd1: 3f           ccf
2dd2: 3f           ccf
2dd3: 3f           ccf
2dd4: 3f           ccf
2dd5: 3f           ccf
2dd6: 3f           ccf
2dd7: a6           and  (hl)
2dd8: a7           and  a
2dd9: 9f           sbc  a,a
2dda: 9f           sbc  a,a
2ddb: 9f           sbc  a,a
2ddc: 9f           sbc  a,a
2ddd: 9f           sbc  a,a
2dde: 9f           sbc  a,a
2ddf: 9f           sbc  a,a
2de0: 9f           sbc  a,a
2de1: 9f           sbc  a,a
2de2: 9f           sbc  a,a
2de3: 9f           sbc  a,a
2de4: 9f           sbc  a,a
2de5: 9f           sbc  a,a
2de6: 9f           sbc  a,a
2de7: ab           xor  e
2de8: ac           xor  h
2de9: ad           xor  l
2dea: ae           xor  (hl)
2deb: 3f           ccf
2dec: 3f           ccf
2ded: 3f           ccf
2dee: 3f           ccf
2def: 9d           sbc  a,l
2df0: 3f           ccf
2df1: 3f           ccf
2df2: 3f           ccf
2df3: 3f           ccf
2df4: 3f           ccf
2df5: 3f           ccf
2df6: 3f           ccf
2df7: 3f           ccf
2df8: a0           and  b
2df9: a1           and  c
2dfa: a2           and  d
2dfb: a3           and  e
2dfc: a8           xor  b
2dfd: a9           xor  c
2dfe: a8           xor  b
2dff: a9           xor  c
2e00: 9f           sbc  a,a
2e01: 9f           sbc  a,a
2e02: 9f           sbc  a,a
2e03: 9f           sbc  a,a
2e04: 9f           sbc  a,a
2e05: af           xor  a
2e06: 3f           ccf
2e07: 3f           ccf
2e08: 3f           ccf
2e09: 3f           ccf
2e0a: 3f           ccf
2e0b: 3f           ccf
2e0c: 3f           ccf
2e0d: 3f           ccf
2e0e: 9d           sbc  a,l
2e0f: 3f           ccf
2e10: 3f           ccf
2e11: 3f           ccf
2e12: 3f           ccf
2e13: 3f           ccf
2e14: 3f           ccf
2e15: 3f           ccf
2e16: 3f           ccf
2e17: 3f           ccf
2e18: 3f           ccf
2e19: 3f           ccf
2e1a: 3f           ccf
2e1b: 3f           ccf
2e1c: 3f           ccf
2e1d: 3f           ccf
2e1e: 3f           ccf
2e1f: a6           and  (hl)
2e20: a7           and  a
2e21: a8           xor  b
2e22: a9           xor  c
2e23: aa           xor  d
2e24: 3f           ccf
2e25: 3f           ccf
2e26: 3f           ccf
2e27: 3f           ccf
2e28: 3f           ccf
2e29: 3f           ccf
2e2a: 3f           ccf
2e2b: 3f           ccf
2e2c: 3f           ccf
2e2d: ad           xor  l
2e2e: b0           or   b
2e2f: b0           or   b
2e30: b0           or   b
2e31: b0           or   b
2e32: b0           or   b
2e33: b0           or   b
2e34: b0           or   b
2e35: b0           or   b
2e36: b0           or   b
2e37: b0           or   b
2e38: b0           or   b
2e39: b0           or   b
2e3a: b0           or   b
2e3b: b0           or   b
2e3c: b0           or   b
2e3d: b0           or   b
2e3e: b0           or   b
2e3f: b0           or   b
2e40: b0           or   b
2e41: b0           or   b
2e42: b0           or   b
2e43: b0           or   b
2e44: b0           or   b
2e45: b0           or   b
2e46: b0           or   b
2e47: b0           or   b
2e48: b0           or   b
2e49: b0           or   b
2e4a: b0           or   b
2e4b: b0           or   b
2e4c: ab           xor  e
2e4d: 18 19        jr   $2E68
2e4f: 3e 3f        ld   a,$3F
2e51: 40           ld   b,b
2e52: 41           ld   b,c
2e53: 42           ld   b,d
2e54: 43           ld   b,e
2e55: 44           ld   b,h
2e56: 45           ld   b,l
2e57: 46           ld   b,(hl)
2e58: 47           ld   b,a
2e59: 7d           ld   a,l
2e5a: 7e           ld   a,(hl)
2e5b: f0           ret  p
2e5c: f0           ret  p
2e5d: f0           ret  p
2e5e: 64           ld   h,h
2e5f: 66           ld   h,(hl)
2e60: 01 04 05     ld   bc,$0504
2e63: 08           ex   af,af'
2e64: 09           add  hl,bc
2e65: 0c           inc  c
2e66: 0d           dec  c
2e67: 10 11        djnz $2E7A
2e69: 14           inc  d
2e6a: 15           dec  d
2e6b: ab           xor  e
2e6c: 56           ld   d,(hl)
2e6d: 57           ld   d,a
2e6e: 60           ld   h,b
2e6f: 61           ld   h,c
2e70: 62           ld   h,d
2e71: 63           ld   h,e
2e72: 62           ld   h,d
2e73: 63           ld   h,e
2e74: 60           ld   h,b
2e75: 61           ld   h,c
2e76: 62           ld   h,d
2e77: 61           ld   h,c
2e78: 77           ld   (hl),a
2e79: f0           ret  p
2e7a: f0           ret  p
2e7b: f0           ret  p
2e7c: f0           ret  p
2e7d: 65           ld   h,l
2e7e: 67           ld   h,a
2e7f: 03           inc  bc
2e80: 06 07        ld   b,$07
2e82: 0a           ld   a,(bc)
2e83: 0b           dec  bc
2e84: 0e 0f        ld   c,$0F
2e86: 12           ld   (de),a
2e87: 13           inc  de
2e88: 16 17        ld   d,$17
2e8a: ab           xor  e
2e8b: 58           ld   e,b
2e8c: 59           ld   e,c
2e8d: f0           ret  p
2e8e: f0           ret  p
2e8f: f0           ret  p
2e90: f0           ret  p
2e91: f0           ret  p
2e92: f0           ret  p
2e93: f0           ret  p
2e94: f0           ret  p
2e95: f0           ret  p
2e96: f0           ret  p
2e97: f0           ret  p
2e98: f0           ret  p
2e99: f0           ret  p
2e9a: f0           ret  p
2e9b: f0           ret  p
2e9c: f0           ret  p
2e9d: 68           ld   l,b
2e9e: 0d           dec  c
2e9f: 10 11        djnz $2EB2
2ea1: 14           inc  d
2ea2: 15           dec  d
2ea3: 18 19        jr   $2EBE
2ea5: 1c           inc  e
2ea6: 1d           dec  e
2ea7: 20 21        jr   nz,$2ECA
2ea9: ab           xor  e
2eaa: 5a           ld   e,d
2eab: 5b           ld   e,e
2eac: f0           ret  p
2ead: f0           ret  p
2eae: f0           ret  p
2eaf: f0           ret  p
2eb0: f0           ret  p
2eb1: f0           ret  p
2eb2: f0           ret  p
2eb3: f0           ret  p
2eb4: f0           ret  p
2eb5: f0           ret  p
2eb6: f0           ret  p
2eb7: f0           ret  p
2eb8: f0           ret  p
2eb9: f0           ret  p
2eba: f0           ret  p
2ebb: f0           ret  p
2ebc: 69           ld   l,c
2ebd: 0f           rrca
2ebe: 12           ld   (de),a
2ebf: 13           inc  de
2ec0: 16 17        ld   d,$17
2ec2: 1a           ld   a,(de)
2ec3: 1b           dec  de
2ec4: 1e 1f        ld   e,$1F
2ec6: 22 23 ab     ld   ($AB23),hl
2ec9: 5c           ld   e,h
2eca: 5d           ld   e,l
2ecb: f0           ret  p
2ecc: f0           ret  p
2ecd: f0           ret  p
2ece: f0           ret  p
2ecf: f0           ret  p
2ed0: f0           ret  p
2ed1: f0           ret  p
2ed2: f0           ret  p
2ed3: f0           ret  p
2ed4: f0           ret  p
2ed5: f0           ret  p
2ed6: f0           ret  p
2ed7: f0           ret  p
2ed8: f0           ret  p
2ed9: f0           ret  p
2eda: f0           ret  p
2edb: 6a           ld   l,d
2edc: 21 24 25     ld   hl,$2524
2edf: 28 29        jr   z,$2F0A
2ee1: 2c           inc  l
2ee2: 2d           dec  l
2ee3: 00           nop
2ee4: 01 04 05     ld   bc,$0504
2ee7: ab           xor  e
2ee8: 5e           ld   e,(hl)
2ee9: 5f           ld   e,a
2eea: f0           ret  p
2eeb: f0           ret  p
2eec: f0           ret  p
2eed: f0           ret  p
2eee: f0           ret  p
2eef: f0           ret  p
2ef0: f0           ret  p
2ef1: f0           ret  p
2ef2: f0           ret  p
2ef3: f0           ret  p
2ef4: f0           ret  p
2ef5: f0           ret  p
2ef6: f0           ret  p
2ef7: f0           ret  p
2ef8: f0           ret  p
2ef9: f0           ret  p
2efa: 6b           ld   l,e
2efb: 23           inc  hl
2efc: 26 27        ld   h,$27
2efe: 2a 2b 2e     ld   hl,($2E2B)
2f01: 2f           cpl
2f02: 02           ld   (bc),a
2f03: 03           inc  bc
2f04: 06 07        ld   b,$07
2f06: ab           xor  e
2f07: 08           ex   af,af'
2f08: 7f           ld   a,a
2f09: 80           add  a,b
2f0a: 81           add  a,c
2f0b: 82           add  a,d
2f0c: 83           add  a,e
2f0d: 84           add  a,h
2f0e: 85           add  a,l
2f0f: 86           add  a,(hl)
2f10: 87           add  a,a
2f11: f0           ret  p
2f12: f0           ret  p
2f13: f0           ret  p
2f14: f0           ret  p
2f15: f0           ret  p
2f16: f0           ret  p
2f17: f0           ret  p
2f18: f0           ret  p
2f19: 6c           ld   l,h
2f1a: 05           dec  b
2f1b: 08           ex   af,af'
2f1c: 09           add  hl,bc
2f1d: 0c           inc  c
2f1e: 0d           dec  c
2f1f: 10 11        djnz $2F32
2f21: 14           inc  d
2f22: 15           dec  d
2f23: 18 19        jr   $2F3E
2f25: ab           xor  e
2f26: 0a           ld   a,(bc)
2f27: 0b           dec  bc
2f28: 0e 0f        ld   c,$0F
2f2a: 12           ld   (de),a
2f2b: 13           inc  de
2f2c: 16 17        ld   d,$17
2f2e: 1a           ld   a,(de)
2f2f: 1b           dec  de
2f30: 88           adc  a,b
2f31: 89           adc  a,c
2f32: f0           ret  p
2f33: f0           ret  p
2f34: f0           ret  p
2f35: f0           ret  p
2f36: f0           ret  p
2f37: f0           ret  p
2f38: 6d           ld   l,l
2f39: 07           rlca
2f3a: 0a           ld   a,(bc)
2f3b: 0b           dec  bc
2f3c: 0e 0f        ld   c,$0F
2f3e: 12           ld   (de),a
2f3f: 13           inc  de
2f40: 16 17        ld   d,$17
2f42: 1a           ld   a,(de)
2f43: 1b           dec  de
2f44: ab           xor  e
2f45: 04           inc  b
2f46: 05           dec  b
2f47: 08           ex   af,af'
2f48: 09           add  hl,bc
2f49: 0c           inc  c
2f4a: 0d           dec  c
2f4b: 10 11        djnz $2F5E
2f4d: 14           inc  d
2f4e: 15           dec  d
2f4f: 18 8a        jr   $2EDB
2f51: 8b           adc  a,e
2f52: f0           ret  p
2f53: f0           ret  p
2f54: f0           ret  p
2f55: f0           ret  p
2f56: f0           ret  p
2f57: f0           ret  p
2f58: 6e           ld   l,(hl)
2f59: f4 6f 70     call p,$706F
2f5c: 71           ld   (hl),c
2f5d: 24           inc  h
2f5e: 25           dec  h
2f5f: 28 29        jr   z,$2F8A
2f61: 2c           inc  l
2f62: 2d           dec  l
2f63: ab           xor  e
2f64: 06 07        ld   b,$07
2f66: 0a           ld   a,(bc)
2f67: 0b           dec  bc
2f68: 0e 0f        ld   c,$0F
2f6a: 12           ld   (de),a
2f6b: 13           inc  de
2f6c: 8c           adc  a,h
2f6d: 8d           adc  a,l
2f6e: 8e           adc  a,(hl)
2f6f: 8f           adc  a,a
2f70: f0           ret  p
2f71: f0           ret  p
2f72: f0           ret  p
2f73: f0           ret  p
2f74: f0           ret  p
2f75: f0           ret  p
2f76: f0           ret  p
2f77: f0           ret  p
2f78: f0           ret  p
2f79: 72           ld   (hl),d
2f7a: 73           ld   (hl),e
2f7b: 74           ld   (hl),h
2f7c: 75           ld   (hl),l
2f7d: 76           halt
2f7e: 78           ld   a,b
2f7f: 79           ld   a,c
2f80: 2e 2f        ld   l,$2F
2f82: ab           xor  e
2f83: 30 31        jr   nc,$2FB6
2f85: 34           inc  (hl)
2f86: 35           dec  (hl)
2f87: 38 39        jr   c,$2FC2
2f89: 90           sub  b
2f8a: 91           sub  c
2f8b: 92           sub  d
2f8c: 93           sub  e
2f8d: f0           ret  p
2f8e: f0           ret  p
2f8f: f0           ret  p
2f90: f0           ret  p
2f91: f0           ret  p
2f92: f0           ret  p
2f93: f0           ret  p
2f94: f0           ret  p
2f95: f0           ret  p
2f96: f0           ret  p
2f97: f0           ret  p
2f98: f0           ret  p
2f99: f0           ret  p
2f9a: f0           ret  p
2f9b: f0           ret  p
2f9c: f0           ret  p
2f9d: f0           ret  p
2f9e: 7a           ld   a,d
2f9f: 7b           ld   a,e
2fa0: f5           push af
2fa1: ab           xor  e
2fa2: c6 c7        add  a,$C7
2fa4: c8           ret  z
2fa5: c9           ret
2fa6: ca cb cc     jp   z,$CCCB
2fa9: cd f0 f0     call $F0F0
2fac: f0           ret  p
2fad: f0           ret  p
2fae: f0           ret  p
2faf: f0           ret  p
2fb0: f0           ret  p
2fb1: f0           ret  p
2fb2: f0           ret  p
2fb3: f0           ret  p
2fb4: f0           ret  p
2fb5: f0           ret  p
2fb6: b0           or   b
2fb7: b1           or   c
2fb8: b2           or   d
2fb9: b3           or   e
2fba: b4           or   h
2fbb: b1           or   c
2fbc: b2           or   d
2fbd: b3           or   e
2fbe: b4           or   h
2fbf: b5           or   l
2fc0: ab           xor  e
2fc1: 1c           inc  e
2fc2: 1d           dec  e
2fc3: 20 21        jr   nz,$2FE6
2fc5: 24           inc  h
2fc6: 25           dec  h
2fc7: 28 29        jr   z,$2FF2
2fc9: c0           ret  nz
2fca: c1           pop  bc
2fcb: c2 cd f0     jp   nz,$F0CD
2fce: f0           ret  p
2fcf: f0           ret  p
2fd0: f0           ret  p
2fd1: f0           ret  p
2fd2: f0           ret  p
2fd3: b0           or   b
2fd4: f6 08        or   $08
2fd6: 09           add  hl,bc
2fd7: 0c           inc  c
2fd8: 0d           dec  c
2fd9: 10 11        djnz $2FEC
2fdb: 14           inc  d
2fdc: 15           dec  d
2fdd: 18 19        jr   $2FF8
2fdf: ab           xor  e
2fe0: 1e 1f        ld   e,$1F
2fe2: 22 23 26     ld   ($2623),hl
2fe5: 27           daa
2fe6: 2a 2b 2e     ld   hl,($2E2B)
2fe9: 2f           cpl
2fea: 32 33 ce     ld   ($CE33),a
2fed: cf           rst  $08
2fee: f0           ret  p
2fef: f0           ret  p
2ff0: f0           ret  p
2ff1: d0           ret  nc
2ff2: 06 07        ld   b,$07
2ff4: 0a           ld   a,(bc)
2ff5: 0b           dec  bc
2ff6: 0e 0f        ld   c,$0F
2ff8: 12           ld   (de),a
2ff9: 13           inc  de
2ffa: 16 17        ld   d,$17
2ffc: 1a           ld   a,(de)
2ffd: 1b           dec  de
2ffe: eb           ex   de,hl
2fff: f8           ret  m
3000: fb           ei
3001: 00           nop
3002: 01 3c 3d     ld   bc,$3D3C
3005: 3e 3f        ld   a,$3F
3007: 40           ld   b,b
3008: 41           ld   b,c
3009: 42           ld   b,d
300a: 43           ld   b,e
300b: 44           ld   b,h
300c: 45           ld   b,l
300d: 46           ld   b,(hl)
300e: 47           ld   b,a
300f: 48           ld   c,b
3010: 49           ld   c,c
3011: 4a           ld   c,d
3012: 4b           ld   c,e
3013: 4c           ld   c,h
3014: 4d           ld   c,l
3015: 4e           ld   c,(hl)
3016: 4f           ld   c,a
3017: 50           ld   d,b
3018: 51           ld   d,c
3019: 52           ld   d,d
301a: 53           ld   d,e
301b: 54           ld   d,h
301c: 55           ld   d,l
301d: eb           ex   de,hl
301e: a4           and  h
301f: a5           and  l
3020: a8           xor  b
3021: a9           xor  c
3022: ac           xor  h
3023: ad           xor  l
3024: 60           ld   h,b
3025: 61           ld   h,c
3026: 60           ld   h,b
3027: 61           ld   h,c
3028: 62           ld   h,d
3029: 63           ld   h,e
302a: 62           ld   h,d
302b: 63           ld   h,e
302c: 60           ld   h,b
302d: 61           ld   h,c
302e: 62           ld   h,d
302f: 63           ld   h,e
3030: 60           ld   h,b
3031: 61           ld   h,c
3032: 60           ld   h,b
3033: 61           ld   h,c
3034: 62           ld   h,d
3035: 63           ld   h,e
3036: 60           ld   h,b
3037: 61           ld   h,c
3038: 60           ld   h,b
3039: 61           ld   h,c
303a: 62           ld   h,d
303b: 63           ld   h,e
303c: eb           ex   de,hl
303d: a6           and  (hl)
303e: a7           and  a
303f: aa           xor  d
3040: ab           xor  e
3041: ae           xor  (hl)
3042: af           xor  a
3043: f0           ret  p
3044: f0           ret  p
3045: f0           ret  p
3046: f0           ret  p
3047: f0           ret  p
3048: f0           ret  p
3049: f0           ret  p
304a: f0           ret  p
304b: f0           ret  p
304c: f0           ret  p
304d: f0           ret  p
304e: f0           ret  p
304f: f0           ret  p
3050: f0           ret  p
3051: f0           ret  p
3052: f0           ret  p
3053: f0           ret  p
3054: f0           ret  p
3055: f0           ret  p
3056: f0           ret  p
3057: f0           ret  p
3058: f0           ret  p
3059: f0           ret  p
305a: f0           ret  p
305b: eb           ex   de,hl
305c: f0           ret  p
305d: f0           ret  p
305e: f0           ret  p
305f: f0           ret  p
3060: f0           ret  p
3061: f0           ret  p
3062: f0           ret  p
3063: b7           or   a
3064: b8           cp   b
3065: b9           cp   c
3066: ba           cp   d
3067: bb           cp   e
3068: bc           cp   h
3069: bd           cp   l
306a: be           cp   (hl)
306b: bf           cp   a
306c: c0           ret  nz
306d: c1           pop  bc
306e: c2 c3 c4     jp   nz,$C4C3
3071: f0           ret  p
3072: f0           ret  p
3073: f0           ret  p
3074: f0           ret  p
3075: f0           ret  p
3076: f0           ret  p
3077: f0           ret  p
3078: f0           ret  p
3079: f0           ret  p
307a: eb           ex   de,hl
307b: b0           or   b
307c: b1           or   c
307d: b2           or   d
307e: b3           or   e
307f: b4           or   h
3080: b5           or   l
3081: b6           or   (hl)
3082: 13           inc  de
3083: 16 17        ld   d,$17
3085: 1a           ld   a,(de)
3086: 1b           dec  de
3087: 1e 1f        ld   e,$1F
3089: 22 23 26     ld   ($2623),hl
308c: 27           daa
308d: 2a 2b 2e     ld   hl,($2E2B)
3090: c5           push bc
3091: c6 c7        add  a,$C7
3093: c8           ret  z
3094: c9           ret
3095: ca cb cc     jp   z,$CCCB
3098: cd ed c9     call $C9ED
309b: d1           pop  de
309c: d2 d4 c9     jp   nc,$C9D4
309f: c9           ret
30a0: c9           ret
30a1: c9           ret
30a2: df           rst  $18
30a3: ca c9 c9     jp   z,$C9C9
30a6: c9           ret
30a7: e1           pop  hl
30a8: e2 e7 c9     jp   po,$C9E7
30ab: c9           ret
30ac: c9           ret
30ad: ed           db   $ed
30ae: ee c9        xor  $C9
30b0: c9           ret
30b1: f8           ret  m
30b2: f9           ld   sp,hl
30b3: fa cb c9     jp   m,$C9CB
30b6: c9           ret
30b7: c9           ret
30b8: ed           db   $ed
30b9: d0           ret  nc
30ba: d3 c9        out  ($C9),a
30bc: d5           push de
30bd: d8           ret  c
30be: d9           exx
30bf: da db dc     jp   c,$DCDB
30c2: e0           ret  po
30c3: c9           ret
30c4: c9           ret
30c5: e3           ex   (sp),hl
30c6: e4 c9 e8     call po,$E8C9
30c9: e9           jp   (hl)
30ca: c9           ret
30cb: c9           ret
30cc: ef           rst  $28
30cd: c9           ret
30ce: f1           pop  af
30cf: f4 f5 c9     call p,$C9F5
30d2: fb           ei
30d3: c9           ret
30d4: c9           ret
30d5: c9           ret
30d6: cf           rst  $08
30d7: ed           db   $ed
30d8: c9           ret
30d9: c9           ret
30da: d7           rst  $10
30db: d6 c9        sub  $C9
30dd: c9           ret
30de: c9           ret
30df: dd           db   $dd
30e0: de c9        sbc  a,$C9
30e2: c9           ret
30e3: c9           ret
30e4: c9           ret
30e5: e5           push hl
30e6: e6 c9        and  $C9
30e8: ea eb ec     jp   pe,$ECEB
30eb: f0           ret  p
30ec: f2 f3 f6     jp   p,$F6F3
30ef: f7           rst  $30
30f0: fc fd cc     call m,$CCFD
30f3: cd ce c9     call $C9CE
30f6: dd           db   $dd
30f7: 10 11        djnz $310A
30f9: 00           nop
30fa: 01 04 05     ld   bc,$0504
30fd: 08           ex   af,af'
30fe: 09           add  hl,bc
30ff: 28 29        jr   z,$312A
3101: 14           inc  d
3102: 15           dec  d
3103: 18 19        jr   $311E
3105: 1c           inc  e
3106: 1d           dec  e
3107: 20 21        jr   nz,$312A
3109: 1c           inc  e
310a: 1d           dec  e
310b: 20 21        jr   nz,$312E
310d: 1c           inc  e
310e: 1d           dec  e
310f: 20 21        jr   nz,$3132
3111: 1c           inc  e
3112: 1d           dec  e
3113: 20 21        jr   nz,$3136
3115: dd           db   $dd
3116: 12           ld   (de),a
3117: 13           inc  de
3118: 02           ld   (bc),a
3119: 03           inc  bc
311a: 06 07        ld   b,$07
311c: 0a           ld   a,(bc)
311d: 2c           inc  l
311e: 2a 2b 16     ld   hl,($162B)
3121: 17           rla
3122: 1a           ld   a,(de)
3123: 1b           dec  de
3124: 1e 1f        ld   e,$1F
3126: 22 23 1e     ld   ($1E23),hl
3129: 1f           rra
312a: 22 23 1e     ld   ($1E23),hl
312d: 1f           rra
312e: 22 23 1e     ld   ($1E23),hl
3131: 1f           rra
3132: 22 23 dd     ld   ($DD23),hl
3135: 08           ex   af,af'
3136: 09           add  hl,bc
3137: 0c           inc  c
3138: 0d           dec  c
3139: 10 11        djnz $314C
313b: 00           nop
313c: 2d           dec  l
313d: 2e ff        ld   l,$FF
313f: fe ff        cp   $FF
3141: fe ff        cp   $FF
3143: fe ff        cp   $FF
3145: fe ff        cp   $FF
3147: fe ff        cp   $FF
3149: fe ff        cp   $FF
314b: fe ff        cp   $FF
314d: fe ff        cp   $FF
314f: fe ff        cp   $FF
3151: fe ff        cp   $FF
3153: dd           db   $dd
3154: 0a           ld   a,(bc)
3155: 0b           dec  bc
3156: 0e 0f        ld   c,$0F
3158: 12           ld   (de),a
3159: 13           inc  de
315a: 02           ld   (bc),a
315b: 2f           cpl
315c: 30 ff        jr   nc,$315D
315e: fe ff        cp   $FF
3160: fe ff        cp   $FF
3162: fe ff        cp   $FF
3164: fe ff        cp   $FF
3166: fe ff        cp   $FF
3168: fe ff        cp   $FF
316a: fe ff        cp   $FF
316c: fe ff        cp   $FF
316e: fe ff        cp   $FF
3170: fe ff        cp   $FF
3172: dd           db   $dd
3173: 04           inc  b
3174: 05           dec  b
3175: 08           ex   af,af'
3176: 09           add  hl,bc
3177: 0c           inc  c
3178: 0d           dec  c
3179: 10 31        djnz $31AC
317b: 32 ff fe     ld   ($FEFF),a
317e: ff           rst  $38
317f: fe ff        cp   $FF
3181: fe ff        cp   $FF
3183: fe ff        cp   $FF
3185: fe ff        cp   $FF
3187: fe ff        cp   $FF
3189: fe ff        cp   $FF
318b: fe ff        cp   $FF
318d: fe ff        cp   $FF
318f: fe ff        cp   $FF
3191: dd           db   $dd
3192: 06 07        ld   b,$07
3194: 0a           ld   a,(bc)
3195: 0b           dec  bc
3196: 0e 0f        ld   c,$0F
3198: 12           ld   (de),a
3199: 33           inc  sp
319a: 34           inc  (hl)
319b: ff           rst  $38
319c: fe ff        cp   $FF
319e: fe ff        cp   $FF
31a0: fe ff        cp   $FF
31a2: fe ff        cp   $FF
31a4: fe ff        cp   $FF
31a6: fe ff        cp   $FF
31a8: fe ff        cp   $FF
31aa: fe ff        cp   $FF
31ac: fe ff        cp   $FF
31ae: fe ff        cp   $FF
31b0: ed           db   $ed
31b1: 00           nop
31b2: 01 04 05     ld   bc,$0504
31b5: 08           ex   af,af'
31b6: 09           add  hl,bc
31b7: 0c           inc  c
31b8: 0d           dec  c
31b9: 40           ld   b,b
31ba: 4b           ld   c,e
31bb: c9           ret
31bc: c9           ret
31bd: c9           ret
31be: e1           pop  hl
31bf: e2 e7 c9     jp   po,$C9E7
31c2: 3f           ccf
31c3: 04           inc  b
31c4: 05           dec  b
31c5: 08           ex   af,af'
31c6: 09           add  hl,bc
31c7: 0c           inc  c
31c8: 0d           dec  c
31c9: 10 11        djnz $31DC
31cb: 14           inc  d
31cc: 15           dec  d
31cd: 18 19        jr   $31E8
31cf: ed           db   $ed
31d0: 02           ld   (bc),a
31d1: 03           inc  bc
31d2: 06 07        ld   b,$07
31d4: 0a           ld   a,(bc)
31d5: 0b           dec  bc
31d6: 0e 0f        ld   c,$0F
31d8: 41           ld   b,c
31d9: 4c           ld   c,h
31da: c9           ret
31db: c9           ret
31dc: e3           ex   (sp),hl
31dd: e4 c9 e8     call po,$E8C9
31e0: e9           jp   (hl)
31e1: 44           ld   b,h
31e2: 06 07        ld   b,$07
31e4: 0a           ld   a,(bc)
31e5: 0b           dec  bc
31e6: 0e 0f        ld   c,$0F
31e8: 12           ld   (de),a
31e9: 13           inc  de
31ea: 16 17        ld   d,$17
31ec: 1a           ld   a,(de)
31ed: 1b           dec  de
31ee: ed           db   $ed
31ef: 04           inc  b
31f0: 05           dec  b
31f1: 08           ex   af,af'
31f2: 09           add  hl,bc
31f3: 0c           inc  c
31f4: 0d           dec  c
31f5: 10 11        djnz $3208
31f7: 42           ld   b,d
31f8: 4d           ld   c,l
31f9: c9           ret
31fa: c9           ret
31fb: c9           ret
31fc: e5           push hl
31fd: e6 c9        and  $C9
31ff: ea 47 08     jp   pe,$0847
3202: 09           add  hl,bc
3203: 0c           inc  c
3204: 0d           dec  c
3205: 10 11        djnz $3218
3207: 00           nop
3208: 01 04 05     ld   bc,$0504
320b: 08           ex   af,af'
320c: 09           add  hl,bc
320d: ed           db   $ed
320e: 06 07        ld   b,$07
3210: 0a           ld   a,(bc)
3211: 0b           dec  bc
3212: 0e 0f        ld   c,$0F
3214: 12           ld   (de),a
3215: 13           inc  de
3216: 43           ld   b,e
3217: 4e           ld   c,(hl)
3218: c9           ret
3219: f8           ret  m
321a: f9           ld   sp,hl
321b: fa cb c9     jp   m,$C9CB
321e: c9           ret
321f: 48           ld   c,b
3220: 0a           ld   a,(bc)
3221: 0b           dec  bc
3222: 0e 0f        ld   c,$0F
3224: 12           ld   (de),a
3225: 13           inc  de
3226: 02           ld   (bc),a
3227: 03           inc  bc
3228: 06 07        ld   b,$07
322a: 0a           ld   a,(bc)
322b: 0b           dec  bc
322c: ed           db   $ed
322d: 10 11        djnz $3240
322f: 00           nop
3230: 01 04 05     ld   bc,$0504
3233: 08           ex   af,af'
3234: 09           add  hl,bc
3235: 45           ld   b,l
3236: 4f           ld   c,a
3237: f4 f5 c9     call p,$C9F5
323a: fb           ei
323b: c9           ret
323c: c9           ret
323d: c9           ret
323e: 49           ld   c,c
323f: 00           nop
3240: 01 04 05     ld   bc,$0504
3243: 08           ex   af,af'
3244: 09           add  hl,bc
3245: 0c           inc  c
3246: 0d           dec  c
3247: 10 11        djnz $325A
3249: 00           nop
324a: 01 ed 12     ld   bc,$12ED
324d: 13           inc  de
324e: 02           ld   (bc),a
324f: 03           inc  bc
3250: 06 07        ld   b,$07
3252: 0a           ld   a,(bc)
3253: 0b           dec  bc
3254: 46           ld   b,(hl)
3255: 50           ld   d,b
3256: f6 f7        or   $F7
3258: fc fd cc     call m,$CCFD
325b: cd ce 4a     call $4ACE
325e: 02           ld   (bc),a
325f: 03           inc  bc
3260: 06 07        ld   b,$07
3262: 0a           ld   a,(bc)
3263: 0b           dec  bc
3264: 0e 0f        ld   c,$0F
3266: 12           ld   (de),a
3267: 13           inc  de
3268: 02           ld   (bc),a
3269: 03           inc  bc
326a: dc 10 11     call c,$1110
326d: 10 11        djnz $3280
326f: 10 11        djnz $3282
3271: 10 11        djnz $3284
3273: 10 11        djnz $3286
3275: 10 11        djnz $3288
3277: 10 11        djnz $328A
3279: 10 11        djnz $328C
327b: 10 11        djnz $328E
327d: 10 11        djnz $3290
327f: 3c           inc  a
3280: 3d           dec  a
3281: 40           ld   b,b
3282: 41           ld   b,c
3283: 43           ld   b,e
3284: 44           ld   b,h
3285: 45           ld   b,l
3286: 46           ld   b,(hl)
3287: 46           ld   b,(hl)
3288: 47           ld   b,a
3289: dc 10 11     call c,$1110
328c: 10 11        djnz $329F
328e: 10 11        djnz $32A1
3290: 10 11        djnz $32A3
3292: 10 11        djnz $32A5
3294: 10 48        djnz $32DE
3296: 49           ld   c,c
3297: 4c           ld   c,h
3298: 4d           ld   c,l
3299: 4f           ld   c,a
329a: 70           ld   (hl),b
329b: 71           ld   (hl),c
329c: 72           ld   (hl),d
329d: 73           ld   (hl),e
329e: 3e 3f        ld   a,$3F
32a0: 42           ld   b,d
32a1: 09           add  hl,bc
32a2: 09           add  hl,bc
32a3: 09           add  hl,bc
32a4: 09           add  hl,bc
32a5: 09           add  hl,bc
32a6: 09           add  hl,bc
32a7: 09           add  hl,bc
32a8: dc 10 11     call c,$1110
32ab: 3c           inc  a
32ac: 3d           dec  a
32ad: 40           ld   b,b
32ae: 41           ld   b,c
32af: 43           ld   b,e
32b0: 44           ld   b,h
32b1: 45           ld   b,l
32b2: 46           ld   b,(hl)
32b3: 47           ld   b,a
32b4: 4a           ld   c,d
32b5: 4b           ld   c,e
32b6: 4e           ld   c,(hl)
32b7: 09           add  hl,bc
32b8: 09           add  hl,bc
32b9: 09           add  hl,bc
32ba: 09           add  hl,bc
32bb: 09           add  hl,bc
32bc: 09           add  hl,bc
32bd: 09           add  hl,bc
32be: 09           add  hl,bc
32bf: 09           add  hl,bc
32c0: 09           add  hl,bc
32c1: 32 33 34     ld   ($3433),a
32c4: 09           add  hl,bc
32c5: 09           add  hl,bc
32c6: 09           add  hl,bc
32c7: dc 3a 3b     call c,$3B3A
32ca: 3e 3f        ld   a,$3F
32cc: 42           ld   b,d
32cd: 09           add  hl,bc
32ce: 09           add  hl,bc
32cf: 09           add  hl,bc
32d0: 09           add  hl,bc
32d1: 09           add  hl,bc
32d2: 09           add  hl,bc
32d3: 09           add  hl,bc
32d4: 09           add  hl,bc
32d5: 09           add  hl,bc
32d6: 09           add  hl,bc
32d7: 35           dec  (hl)
32d8: 36 37        ld   (hl),$37
32da: 38 39        jr   c,$3315
32dc: 09           add  hl,bc
32dd: 09           add  hl,bc
32de: 09           add  hl,bc
32df: 09           add  hl,bc
32e0: 09           add  hl,bc
32e1: 09           add  hl,bc
32e2: 09           add  hl,bc
32e3: 09           add  hl,bc
32e4: 09           add  hl,bc
32e5: 09           add  hl,bc
32e6: dc 09 17     call c,$1709
32e9: 12           ld   (de),a
32ea: 13           inc  de
32eb: 18 19        jr   $3306
32ed: 09           add  hl,bc
32ee: 09           add  hl,bc
32ef: 09           add  hl,bc
32f0: 1e 1f        ld   e,$1F
32f2: 21 22 23     ld   hl,$2322
32f5: 24           inc  h
32f6: 27           daa
32f7: 28 18        jr   z,$3311
32f9: 19           add  hl,de
32fa: 2a 2b 2e     ld   hl,($2E2B)
32fd: 2f           cpl
32fe: 2e 22        ld   l,$22
3300: 23           inc  hl
3301: 74           ld   (hl),h
3302: 75           ld   (hl),l
3303: 78           ld   a,b
3304: 79           ld   a,c
3305: dc 16 0a     call c,$0A16
3308: 14           inc  d
3309: 15           dec  d
330a: 0a           ld   a,(bc)
330b: 0a           ld   a,(bc)
330c: 1a           ld   a,(de)
330d: 1b           dec  de
330e: 1c           inc  e
330f: 1d           dec  e
3310: 20 0a        jr   nz,$331C
3312: 0a           ld   a,(bc)
3313: 25           dec  h
3314: 26 29        ld   h,$29
3316: 16 0a        ld   d,$0A
3318: 0a           ld   a,(bc)
3319: 2c           inc  l
331a: 2d           dec  l
331b: 30 31        jr   nc,$334E
331d: 0a           ld   a,(bc)
331e: 0a           ld   a,(bc)
331f: 25           dec  h
3320: 76           halt
3321: 77           ld   (hl),a
3322: 0a           ld   a,(bc)
3323: 0a           ld   a,(bc)
3324: ae           xor  (hl)
3325: 48           ld   c,b
3326: 18 19        jr   $3341
3328: 1c           inc  e
3329: 1d           dec  e
332a: 4c           ld   c,h
332b: 17           rla
332c: 17           rla
332d: 17           rla
332e: 17           rla
332f: 17           rla
3330: 17           rla
3331: 17           rla
3332: 17           rla
3333: 17           rla
3334: 17           rla
3335: 17           rla
3336: 17           rla
3337: 17           rla
3338: 17           rla
3339: 17           rla
333a: 17           rla
333b: 17           rla
333c: 17           rla
333d: 17           rla
333e: 17           rla
333f: 17           rla
3340: 17           rla
3341: 17           rla
3342: 17           rla
3343: ae           xor  (hl)
3344: 4a           ld   c,d
3345: 1a           ld   a,(de)
3346: 1b           dec  de
3347: 1e 1f        ld   e,$1F
3349: 4e           ld   c,(hl)
334a: 17           rla
334b: 17           rla
334c: 17           rla
334d: 17           rla
334e: 17           rla
334f: 17           rla
3350: 17           rla
3351: 17           rla
3352: 17           rla
3353: 17           rla
3354: 17           rla
3355: 17           rla
3356: 17           rla
3357: 17           rla
3358: 17           rla
3359: 17           rla
335a: 17           rla
335b: 17           rla
335c: 17           rla
335d: 17           rla
335e: 17           rla
335f: 17           rla
3360: 17           rla
3361: 17           rla
3362: ae           xor  (hl)
3363: 49           ld   c,c
3364: 20 21        jr   nz,$3387
3366: 24           inc  h
3367: 25           dec  h
3368: 4d           ld   c,l
3369: 17           rla
336a: 17           rla
336b: 17           rla
336c: 17           rla
336d: 17           rla
336e: 17           rla
336f: 17           rla
3370: 17           rla
3371: 17           rla
3372: 17           rla
3373: 17           rla
3374: 17           rla
3375: 17           rla
3376: 17           rla
3377: 17           rla
3378: 17           rla
3379: 17           rla
337a: 17           rla
337b: 17           rla
337c: 17           rla
337d: 17           rla
337e: 17           rla
337f: 17           rla
3380: 17           rla
3381: ae           xor  (hl)
3382: 4b           ld   c,e
3383: 22 23 26     ld   ($2623),hl
3386: 27           daa
3387: 4f           ld   c,a
3388: 17           rla
3389: 17           rla
338a: 17           rla
338b: 17           rla
338c: 17           rla
338d: 17           rla
338e: 17           rla
338f: 17           rla
3390: 17           rla
3391: 17           rla
3392: 17           rla
3393: 17           rla
3394: 17           rla
3395: 17           rla
3396: 17           rla
3397: 17           rla
3398: 17           rla
3399: 17           rla
339a: 17           rla
339b: 17           rla
339c: 17           rla
339d: 17           rla
339e: 17           rla
339f: 17           rla
33a0: ae           xor  (hl)
33a1: 48           ld   c,b
33a2: 38 39        jr   c,$33DD
33a4: 3c           inc  a
33a5: 3d           dec  a
33a6: 18 19        jr   $33C1
33a8: 1c           inc  e
33a9: 1d           dec  e
33aa: 28 29        jr   z,$33D5
33ac: 2c           inc  l
33ad: 2d           dec  l
33ae: 38 39        jr   c,$33E9
33b0: 3c           inc  a
33b1: 3d           dec  a
33b2: 4c           ld   c,h
33b3: 17           rla
33b4: 17           rla
33b5: 17           rla
33b6: 17           rla
33b7: 17           rla
33b8: 17           rla
33b9: 17           rla
33ba: 17           rla
33bb: 17           rla
33bc: 17           rla
33bd: 17           rla
33be: 17           rla
33bf: ae           xor  (hl)
33c0: 4a           ld   c,d
33c1: 3a 3b 3e     ld   a,($3E3B)
33c4: 3f           ccf
33c5: 1a           ld   a,(de)
33c6: 1b           dec  de
33c7: 1e 1f        ld   e,$1F
33c9: 2a 2b 2e     ld   hl,($2E2B)
33cc: 2f           cpl
33cd: 3a 3b 3e     ld   a,($3E3B)
33d0: 3f           ccf
33d1: 4d           ld   c,l
33d2: 17           rla
33d3: 17           rla
33d4: 17           rla
33d5: 17           rla
33d6: 17           rla
33d7: 17           rla
33d8: 17           rla
33d9: 17           rla
33da: 17           rla
33db: 17           rla
33dc: 17           rla
33dd: 17           rla
33de: ae           xor  (hl)
33df: 49           ld   c,c
33e0: 40           ld   b,b
33e1: 41           ld   b,c
33e2: 44           ld   b,h
33e3: 45           ld   b,l
33e4: 20 21        jr   nz,$3407
33e6: 24           inc  h
33e7: 25           dec  h
33e8: 30 31        jr   nc,$341B
33ea: 34           inc  (hl)
33eb: 35           dec  (hl)
33ec: 40           ld   b,b
33ed: 41           ld   b,c
33ee: 44           ld   b,h
33ef: 45           ld   b,l
33f0: 4d           ld   c,l
33f1: 17           rla
33f2: 17           rla
33f3: 17           rla
33f4: 17           rla
33f5: 17           rla
33f6: 17           rla
33f7: 17           rla
33f8: 17           rla
33f9: 17           rla
33fa: 17           rla
33fb: 17           rla
33fc: 17           rla
33fd: ae           xor  (hl)
33fe: 4b           ld   c,e
33ff: 42           ld   b,d
3400: 43           ld   b,e
3401: 46           ld   b,(hl)
3402: 47           ld   b,a
3403: 42           ld   b,d
3404: 23           inc  hl
3405: 26 27        ld   h,$27
3407: 32 33 36     ld   ($3633),a
340a: 37           scf
340b: 42           ld   b,d
340c: 43           ld   b,e
340d: 46           ld   b,(hl)
340e: 47           ld   b,a
340f: 4f           ld   c,a
3410: 17           rla
3411: 17           rla
3412: 17           rla
3413: 17           rla
3414: 17           rla
3415: 17           rla
3416: 17           rla
3417: 17           rla
3418: 17           rla
3419: 17           rla
341a: 17           rla
341b: 17           rla
341c: ae           xor  (hl)
341d: 48           ld   c,b
341e: 28 29        jr   z,$3449
3420: 2c           inc  l
3421: 2d           dec  l
3422: 38 39        jr   c,$345D
3424: 3c           inc  a
3425: 3d           dec  a
3426: 18 19        jr   $3441
3428: 1c           inc  e
3429: 1d           dec  e
342a: 4c           ld   c,h
342b: 17           rla
342c: 17           rla
342d: 17           rla
342e: 17           rla
342f: 17           rla
3430: 17           rla
3431: 17           rla
3432: 17           rla
3433: 17           rla
3434: 17           rla
3435: 17           rla
3436: 17           rla
3437: 17           rla
3438: 17           rla
3439: 17           rla
343a: 17           rla
343b: ae           xor  (hl)
343c: 4a           ld   c,d
343d: 2a 2b 2e     ld   hl,($2E2B)
3440: 2f           cpl
3441: 3a 3b 3e     ld   a,($3E3B)
3444: 3f           ccf
3445: 1a           ld   a,(de)
3446: 1b           dec  de
3447: 1e 1f        ld   e,$1F
3449: 4e           ld   c,(hl)
344a: 17           rla
344b: 17           rla
344c: 17           rla
344d: 17           rla
344e: 17           rla
344f: 17           rla
3450: 17           rla
3451: 17           rla
3452: 17           rla
3453: 17           rla
3454: 17           rla
3455: 17           rla
3456: 17           rla
3457: 17           rla
3458: 17           rla
3459: 17           rla
345a: ae           xor  (hl)
345b: 49           ld   c,c
345c: 30 31        jr   nc,$348F
345e: 34           inc  (hl)
345f: 35           dec  (hl)
3460: 40           ld   b,b
3461: 41           ld   b,c
3462: 44           ld   b,h
3463: 45           ld   b,l
3464: 20 21        jr   nz,$3487
3466: 24           inc  h
3467: 25           dec  h
3468: 4d           ld   c,l
3469: 17           rla
346a: 17           rla
346b: 17           rla
346c: 17           rla
346d: 17           rla
346e: 17           rla
346f: 17           rla
3470: 17           rla
3471: 17           rla
3472: 17           rla
3473: 17           rla
3474: 17           rla
3475: 17           rla
3476: 17           rla
3477: 17           rla
3478: 17           rla
3479: ae           xor  (hl)
347a: 4b           ld   c,e
347b: 32 33 36     ld   ($3633),a
347e: 37           scf
347f: 42           ld   b,d
3480: 43           ld   b,e
3481: 46           ld   b,(hl)
3482: 47           ld   b,a
3483: 22 23 26     ld   ($2623),hl
3486: 27           daa
3487: 4f           ld   c,a
3488: 17           rla
3489: 17           rla
348a: 17           rla
348b: 17           rla
348c: 17           rla
348d: 17           rla
348e: 17           rla
348f: 17           rla
3490: 17           rla
3491: 17           rla
3492: 17           rla
3493: 17           rla
3494: 17           rla
3495: 17           rla
3496: 17           rla
3497: 17           rla
3498: ae           xor  (hl)
3499: 48           ld   c,b
349a: 18 19        jr   $34B5
349c: 1c           inc  e
349d: 1d           dec  e
349e: 28 29        jr   z,$34C9
34a0: 2c           inc  l
34a1: 2d           dec  l
34a2: 38 39        jr   c,$34DD
34a4: 3c           inc  a
34a5: 3d           dec  a
34a6: 4c           ld   c,h
34a7: 17           rla
34a8: 17           rla
34a9: 17           rla
34aa: 17           rla
34ab: 17           rla
34ac: 17           rla
34ad: 17           rla
34ae: 17           rla
34af: 17           rla
34b0: 17           rla
34b1: 17           rla
34b2: 17           rla
34b3: 17           rla
34b4: 17           rla
34b5: 17           rla
34b6: 17           rla
34b7: ae           xor  (hl)
34b8: 4a           ld   c,d
34b9: 1a           ld   a,(de)
34ba: 1b           dec  de
34bb: 1e 1f        ld   e,$1F
34bd: 2a 2b 2e     ld   hl,($2E2B)
34c0: 2f           cpl
34c1: 3a 3b 3e     ld   a,($3E3B)
34c4: 3f           ccf
34c5: 4e           ld   c,(hl)
34c6: 17           rla
34c7: 17           rla
34c8: 17           rla
34c9: 17           rla
34ca: 17           rla
34cb: 17           rla
34cc: 17           rla
34cd: 17           rla
34ce: 17           rla
34cf: 17           rla
34d0: 17           rla
34d1: 17           rla
34d2: 17           rla
34d3: 17           rla
34d4: 17           rla
34d5: 17           rla
34d6: ae           xor  (hl)
34d7: 49           ld   c,c
34d8: 20 21        jr   nz,$34FB
34da: 24           inc  h
34db: 25           dec  h
34dc: 30 31        jr   nc,$350F
34de: 34           inc  (hl)
34df: 35           dec  (hl)
34e0: 40           ld   b,b
34e1: 41           ld   b,c
34e2: 44           ld   b,h
34e3: 45           ld   b,l
34e4: 4d           ld   c,l
34e5: 17           rla
34e6: 17           rla
34e7: 17           rla
34e8: 17           rla
34e9: 17           rla
34ea: 17           rla
34eb: 17           rla
34ec: 17           rla
34ed: 17           rla
34ee: 17           rla
34ef: 17           rla
34f0: 17           rla
34f1: 17           rla
34f2: 17           rla
34f3: 17           rla
34f4: 17           rla
34f5: ae           xor  (hl)
34f6: 4b           ld   c,e
34f7: 22 23 26     ld   ($2623),hl
34fa: 27           daa
34fb: 32 33 36     ld   ($3633),a
34fe: 37           scf
34ff: 42           ld   b,d
3500: 43           ld   b,e
3501: 46           ld   b,(hl)
3502: 47           ld   b,a
3503: 4f           ld   c,a
3504: 17           rla
3505: 17           rla
3506: 17           rla
3507: 17           rla
3508: 17           rla
3509: 17           rla
350a: 17           rla
350b: 17           rla
350c: 17           rla
350d: 17           rla
350e: 17           rla
350f: 17           rla
3510: 17           rla
3511: 17           rla
3512: 17           rla
3513: 17           rla
3514: ae           xor  (hl)
3515: 48           ld   c,b
3516: 18 19        jr   $3531
3518: 1c           inc  e
3519: 1d           dec  e
351a: 28 29        jr   z,$3545
351c: 2c           inc  l
351d: 2d           dec  l
351e: 4c           ld   c,h
351f: 17           rla
3520: 17           rla
3521: 17           rla
3522: 17           rla
3523: 17           rla
3524: 17           rla
3525: 17           rla
3526: 17           rla
3527: 17           rla
3528: 17           rla
3529: 17           rla
352a: 17           rla
352b: 17           rla
352c: 17           rla
352d: 17           rla
352e: 17           rla
352f: 17           rla
3530: 17           rla
3531: 17           rla
3532: 17           rla
3533: ae           xor  (hl)
3534: 4a           ld   c,d
3535: 1a           ld   a,(de)
3536: 1b           dec  de
3537: 1e 1f        ld   e,$1F
3539: 2a 2b 2e     ld   hl,($2E2B)
353c: 2f           cpl
353d: 4e           ld   c,(hl)
353e: 17           rla
353f: 17           rla
3540: 17           rla
3541: 17           rla
3542: 17           rla
3543: 17           rla
3544: 17           rla
3545: 17           rla
3546: 17           rla
3547: 17           rla
3548: 17           rla
3549: 17           rla
354a: 17           rla
354b: 17           rla
354c: 17           rla
354d: 17           rla
354e: 17           rla
354f: 17           rla
3550: 17           rla
3551: 17           rla
3552: ae           xor  (hl)
3553: 49           ld   c,c
3554: 20 21        jr   nz,$3577
3556: 24           inc  h
3557: 25           dec  h
3558: 30 31        jr   nc,$358B
355a: 34           inc  (hl)
355b: 35           dec  (hl)
355c: 4d           ld   c,l
355d: 17           rla
355e: 17           rla
355f: 17           rla
3560: 17           rla
3561: 17           rla
3562: 17           rla
3563: 17           rla
3564: 17           rla
3565: 17           rla
3566: 17           rla
3567: 17           rla
3568: 17           rla
3569: 17           rla
356a: 17           rla
356b: 17           rla
356c: 17           rla
356d: 17           rla
356e: 17           rla
356f: 17           rla
3570: 17           rla
3571: ae           xor  (hl)
3572: 4b           ld   c,e
3573: 22 23 26     ld   ($2623),hl
3576: 27           daa
3577: 32 33 36     ld   ($3633),a
357a: 37           scf
357b: 4f           ld   c,a
357c: 17           rla
357d: 17           rla
357e: 17           rla
357f: 17           rla
3580: 17           rla
3581: 17           rla
3582: 17           rla
3583: 17           rla
3584: 17           rla
3585: 17           rla
3586: 17           rla
3587: 17           rla
3588: 17           rla
3589: 17           rla
358a: 17           rla
358b: 17           rla
358c: 17           rla
358d: 17           rla
358e: 17           rla
358f: 17           rla
3590: 9d           sbc  a,l
3591: c0           ret  nz
3592: b1           or   c
3593: c0           ret  nz
3594: b2           or   d
3595: 3f           ccf
3596: 3f           ccf
3597: 3f           ccf
3598: 3f           ccf
3599: 3f           ccf
359a: 3f           ccf
359b: 3f           ccf
359c: 3f           ccf
359d: 3f           ccf
359e: 3f           ccf
359f: 3f           ccf
35a0: 3f           ccf
35a1: 3f           ccf
35a2: 3f           ccf
35a3: 3f           ccf
35a4: 3f           ccf
35a5: 3f           ccf
35a6: 3f           ccf
35a7: 3f           ccf
35a8: 3f           ccf
35a9: 3f           ccf
35aa: 3f           ccf
35ab: 3f           ccf
35ac: 3f           ccf
35ad: 3f           ccf
35ae: c3 9d 9f     jp   $9F9D
35b1: 9f           sbc  a,a
35b2: 9f           sbc  a,a
35b3: 9f           sbc  a,a
35b4: b3           or   e
35b5: 3f           ccf
35b6: 3f           ccf
35b7: b4           or   h
35b8: b5           or   l
35b9: b6           or   (hl)
35ba: b7           or   a
35bb: c0           ret  nz
35bc: b1           or   c
35bd: b2           or   d
35be: 3f           ccf
35bf: 3f           ccf
35c0: 3f           ccf
35c1: 3f           ccf
35c2: 3f           ccf
35c3: 3f           ccf
35c4: 3f           ccf
35c5: 3f           ccf
35c6: 3f           ccf
35c7: 3f           ccf
35c8: 3f           ccf
35c9: 3f           ccf
35ca: 3f           ccf
35cb: c5           push bc
35cc: c6 9f        add  a,$9F
35ce: 9d           sbc  a,l
35cf: 9f           sbc  a,a
35d0: 9f           sbc  a,a
35d1: 9f           sbc  a,a
35d2: 9f           sbc  a,a
35d3: 9f           sbc  a,a
35d4: c0           ret  nz
35d5: b1           or   c
35d6: 9f           sbc  a,a
35d7: 9f           sbc  a,a
35d8: 9f           sbc  a,a
35d9: 9f           sbc  a,a
35da: 9f           sbc  a,a
35db: 9f           sbc  a,a
35dc: 9f           sbc  a,a
35dd: b3           or   e
35de: 3f           ccf
35df: 3f           ccf
35e0: 3f           ccf
35e1: 3f           ccf
35e2: 3f           ccf
35e3: 3f           ccf
35e4: 3f           ccf
35e5: 3f           ccf
35e6: 3f           ccf
35e7: 3f           ccf
35e8: 3f           ccf
35e9: c4 9f 9f     call nz,$9F9F
35ec: 9f           sbc  a,a
35ed: 9d           sbc  a,l
35ee: 9f           sbc  a,a
35ef: 9f           sbc  a,a
35f0: 9f           sbc  a,a
35f1: 9f           sbc  a,a
35f2: 9f           sbc  a,a
35f3: 9f           sbc  a,a
35f4: 9f           sbc  a,a
35f5: 9f           sbc  a,a
35f6: 9f           sbc  a,a
35f7: 9f           sbc  a,a
35f8: 9f           sbc  a,a
35f9: 9f           sbc  a,a
35fa: 9f           sbc  a,a
35fb: 9f           sbc  a,a
35fc: 9f           sbc  a,a
35fd: b8           cp   b
35fe: b9           cp   c
35ff: c1           pop  bc
3600: c2 3f 3f     jp   nz,$3F3F
3603: 3f           ccf
3604: 3f           ccf
3605: 3f           ccf
3606: 3f           ccf
3607: c3 9f 9f     jp   $9F9F
360a: 9f           sbc  a,a
360b: 9f           sbc  a,a
360c: 9d           sbc  a,l
360d: 9f           sbc  a,a
360e: 9f           sbc  a,a
360f: 9f           sbc  a,a
3610: 9f           sbc  a,a
3611: 9f           sbc  a,a
3612: 9f           sbc  a,a
3613: 9f           sbc  a,a
3614: 9f           sbc  a,a
3615: 9f           sbc  a,a
3616: 9f           sbc  a,a
3617: 9f           sbc  a,a
3618: 9f           sbc  a,a
3619: 9f           sbc  a,a
361a: 9f           sbc  a,a
361b: 9f           sbc  a,a
361c: 9f           sbc  a,a
361d: 9f           sbc  a,a
361e: 9f           sbc  a,a
361f: 9f           sbc  a,a
3620: b2           or   d
3621: 3f           ccf
3622: b4           or   h
3623: b5           or   l
3624: b6           or   (hl)
3625: b7           or   a
3626: 9f           sbc  a,a
3627: 9f           sbc  a,a
3628: 9f           sbc  a,a
3629: 9f           sbc  a,a
362a: 9f           sbc  a,a
362b: ab           xor  e
362c: 28 29        jr   z,$3657
362e: 2c           inc  l
362f: 2d           dec  l
3630: 30 31        jr   nc,$3663
3632: 34           inc  (hl)
3633: 35           dec  (hl)
3634: 38 39        jr   c,$366F
3636: d1           pop  de
3637: d7           rst  $10
3638: d3 d4        out  ($D4),a
363a: f0           ret  p
363b: f0           ret  p
363c: f0           ret  p
363d: d9           exx
363e: 10 11        djnz $3651
3640: 14           inc  d
3641: 15           dec  d
3642: 18 19        jr   $365D
3644: 1c           inc  e
3645: 1d           dec  e
3646: 20 21        jr   nz,$3669
3648: 24           inc  h
3649: 25           dec  h
364a: ab           xor  e
364b: 2a 2b 2e     ld   hl,($2E2B)
364e: 2f           cpl
364f: 32 33 36     ld   ($3633),a
3652: 37           scf
3653: 3a 3b d2     ld   a,($D23B)
3656: d8           ret  c
3657: d5           push de
3658: d6 f0        sub  $F0
365a: f0           ret  p
365b: f0           ret  p
365c: da 12 13     jp   c,$1312
365f: 16 17        ld   d,$17
3661: 1a           ld   a,(de)
3662: 1b           dec  de
3663: 1e 1f        ld   e,$1F
3665: 22 23 26     ld   ($2623),hl
3668: 27           daa
3669: ab           xor  e
366a: 2c           inc  l
366b: 2d           dec  l
366c: 30 31        jr   nc,$369F
366e: 34           inc  (hl)
366f: 35           dec  (hl)
3670: 38 39        jr   c,$36AB
3672: d1           pop  de
3673: d7           rst  $10
3674: d3 d4        out  ($D4),a
3676: f0           ret  p
3677: f0           ret  p
3678: f0           ret  p
3679: f0           ret  p
367a: dd           db   $dd
367b: 11 14 15     ld   de,$1514
367e: 18 19        jr   $3699
3680: 1c           inc  e
3681: 1d           dec  e
3682: 20 21        jr   nz,$36A5
3684: 24           inc  h
3685: 25           dec  h
3686: 28 29        jr   z,$36B1
3688: ab           xor  e
3689: 2e 2f        ld   l,$2F
368b: 32 33 36     ld   ($3633),a
368e: 37           scf
368f: 3a 3b d2     ld   a,($D23B)
3692: d8           ret  c
3693: d5           push de
3694: d6 f0        sub  $F0
3696: f0           ret  p
3697: f0           ret  p
3698: dc db 13     call c,$13DB
369b: 16 17        ld   d,$17
369d: 1a           ld   a,(de)
369e: 1b           dec  de
369f: 1e 1f        ld   e,$1F
36a1: 22 23 26     ld   ($2623),hl
36a4: 27           daa
36a5: 2a 2b ab     ld   hl,($AB2B)
36a8: 18 19        jr   $36C3
36aa: 1c           inc  e
36ab: 1d           dec  e
36ac: 20 21        jr   nz,$36CF
36ae: 24           inc  h
36af: 25           dec  h
36b0: 28 df        jr   z,$3691
36b2: e0           ret  po
36b3: f0           ret  p
36b4: f0           ret  p
36b5: f0           ret  p
36b6: f7           rst  $30
36b7: 39           add  hl,sp
36b8: f8           ret  m
36b9: f9           ld   sp,hl
36ba: 00           nop
36bb: 01 04 05     ld   bc,$0504
36be: 08           ex   af,af'
36bf: 09           add  hl,bc
36c0: 0c           inc  c
36c1: 0d           dec  c
36c2: 10 11        djnz $36D5
36c4: 14           inc  d
36c5: 15           dec  d
36c6: ab           xor  e
36c7: 1a           ld   a,(de)
36c8: 1b           dec  de
36c9: 1e 1f        ld   e,$1F
36cb: 22 23 26     ld   ($2623),hl
36ce: 27           daa
36cf: 2a e1 e2     ld   hl,($E2E1)
36d2: f0           ret  p
36d3: f0           ret  p
36d4: de db        sbc  a,$DB
36d6: 3b           dec  sp
36d7: fa fb 02     jp   m,$02FB
36da: 03           inc  bc
36db: 06 07        ld   b,$07
36dd: 0a           ld   a,(bc)
36de: 0b           dec  bc
36df: 0e 0f        ld   c,$0F
36e1: 12           ld   (de),a
36e2: 13           inc  de
36e3: 16 17        ld   d,$17
36e5: ab           xor  e
36e6: 1c           inc  e
36e7: 1d           dec  e
36e8: 20 21        jr   nz,$370B
36ea: 24           inc  h
36eb: 25           dec  h
36ec: 28 29        jr   z,$3717
36ee: ee ef        xor  $EF
36f0: f0           ret  p
36f1: f0           ret  p
36f2: f0           ret  p
36f3: f3           di
36f4: e9           jp   (hl)
36f5: f9           ld   sp,hl
36f6: 00           nop
36f7: 01 04 05     ld   bc,$0504
36fa: 08           ex   af,af'
36fb: 09           add  hl,bc
36fc: 0c           inc  c
36fd: 0d           dec  c
36fe: 10 11        djnz $3711
3700: 14           inc  d
3701: 15           dec  d
3702: 18 19        jr   $371D
3704: ab           xor  e
3705: 1e 1f        ld   e,$1F
3707: 22 23 26     ld   ($2623),hl
370a: 27           daa
370b: 2a 2b f1     ld   hl,($F12B)
370e: f2 f0 f0     jp   p,$F0F0
3711: f0           ret  p
3712: ea eb fb     jp   pe,$FBEB
3715: 02           ld   (bc),a
3716: 03           inc  bc
3717: 06 07        ld   b,$07
3719: 0a           ld   a,(bc)
371a: 0b           dec  bc
371b: 0e 0f        ld   c,$0F
371d: 12           ld   (de),a
371e: 13           inc  de
371f: 16 17        ld   d,$17
3721: 1a           ld   a,(de)
3722: 1b           dec  de
3723: ab           xor  e
3724: 00           nop
3725: 01 04 05     ld   bc,$0504
3728: 08           ex   af,af'
3729: 09           add  hl,bc
372a: 0c           inc  c
372b: 0d           dec  c
372c: 10 e4        djnz $3712
372e: e3           ex   (sp),hl
372f: f0           ret  p
3730: f0           ret  p
3731: f0           ret  p
3732: ed           db   $ed
3733: e8           ret  pe
3734: e9           jp   (hl)
3735: 25           dec  h
3736: 28 29        jr   z,$3761
3738: 2c           inc  l
3739: 2d           dec  l
373a: 30 31        jr   nc,$376D
373c: 34           inc  (hl)
373d: 35           dec  (hl)
373e: 38 39        jr   c,$3779
3740: f8           ret  m
3741: f9           ld   sp,hl
3742: ab           xor  e
3743: 02           ld   (bc),a
3744: 03           inc  bc
3745: 06 07        ld   b,$07
3747: 0a           ld   a,(bc)
3748: 0b           dec  bc
3749: 0e 0f        ld   c,$0F
374b: 12           ld   (de),a
374c: 13           inc  de
374d: e5           push hl
374e: e6 f0        and  $F0
3750: f0           ret  p
3751: f0           ret  p
3752: ea eb 27     jp   pe,$27EB
3755: 2a 2b 2e     ld   hl,($2E2B)
3758: 2f           cpl
3759: 32 33 36     ld   ($3633),a
375c: 37           scf
375d: 3a 3b fa     ld   a,($FA3B)
3760: fb           ei
3761: ab           xor  e
3762: f8           ret  m
3763: f9           ld   sp,hl
3764: 00           nop
3765: 01 04 05     ld   bc,$0504
3768: 08           ex   af,af'
3769: 09           add  hl,bc
376a: 0c           inc  c
376b: 0d           dec  c
376c: 10 e4        djnz $3752
376e: e3           ex   (sp),hl
376f: f0           ret  p
3770: f0           ret  p
3771: f0           ret  p
3772: ed           db   $ed
3773: ec 24 25     call pe,$2524
3776: 28 29        jr   z,$37A1
3778: 2c           inc  l
3779: 2d           dec  l
377a: 30 31        jr   nc,$37AD
377c: 34           inc  (hl)
377d: 35           dec  (hl)
377e: 38 39        jr   c,$37B9
3780: ab           xor  e
3781: fa fb 02     jp   m,$02FB
3784: 03           inc  bc
3785: 06 07        ld   b,$07
3787: 0a           ld   a,(bc)
3788: 0b           dec  bc
3789: 0e 0f        ld   c,$0F
378b: 12           ld   (de),a
378c: 13           inc  de
378d: e5           push hl
378e: e6 f0        and  $F0
3790: f0           ret  p
3791: f0           ret  p
3792: e7           rst  $20
3793: 26 27        ld   h,$27
3795: 2a 2b 2e     ld   hl,($2E2B)
3798: 2f           cpl
3799: 32 33 36     ld   ($3633),a
379c: 37           scf
379d: 3a 3b ab     ld   a,($AB3B)
37a0: f8           ret  m
37a1: fb           ei
37a2: 00           nop
37a3: 01 3c 3d     ld   bc,$3D3C
37a6: 3e 3f        ld   a,$3F
37a8: 40           ld   b,b
37a9: 41           ld   b,c
37aa: 42           ld   b,d
37ab: 43           ld   b,e
37ac: 44           ld   b,h
37ad: 45           ld   b,l
37ae: 46           ld   b,(hl)
37af: 47           ld   b,a
37b0: 48           ld   c,b
37b1: 49           ld   c,c
37b2: 4a           ld   c,d
37b3: 4b           ld   c,e
37b4: 4c           ld   c,h
37b5: 4d           ld   c,l
37b6: 4e           ld   c,(hl)
37b7: 4f           ld   c,a
37b8: 50           ld   d,b
37b9: 51           ld   d,c
37ba: 52           ld   d,d
37bb: 53           ld   d,e
37bc: 54           ld   d,h
37bd: 55           ld   d,l
37be: ab           xor  e
37bf: a4           and  h
37c0: a5           and  l
37c1: a8           xor  b
37c2: a9           xor  c
37c3: ac           xor  h
37c4: ad           xor  l
37c5: 60           ld   h,b
37c6: 61           ld   h,c
37c7: 60           ld   h,b
37c8: 61           ld   h,c
37c9: 62           ld   h,d
37ca: 63           ld   h,e
37cb: 62           ld   h,d
37cc: 63           ld   h,e
37cd: 60           ld   h,b
37ce: 61           ld   h,c
37cf: 62           ld   h,d
37d0: 63           ld   h,e
37d1: 60           ld   h,b
37d2: 61           ld   h,c
37d3: 60           ld   h,b
37d4: 61           ld   h,c
37d5: 62           ld   h,d
37d6: 63           ld   h,e
37d7: 60           ld   h,b
37d8: 61           ld   h,c
37d9: 60           ld   h,b
37da: 61           ld   h,c
37db: 62           ld   h,d
37dc: 63           ld   h,e
37dd: ab           xor  e
37de: a6           and  (hl)
37df: a7           and  a
37e0: aa           xor  d
37e1: ab           xor  e
37e2: ae           xor  (hl)
37e3: af           xor  a
37e4: f0           ret  p
37e5: f0           ret  p
37e6: f0           ret  p
37e7: f0           ret  p
37e8: f0           ret  p
37e9: f0           ret  p
37ea: f0           ret  p
37eb: f0           ret  p
37ec: f0           ret  p
37ed: f0           ret  p
37ee: f0           ret  p
37ef: f0           ret  p
37f0: f0           ret  p
37f1: f0           ret  p
37f2: f0           ret  p
37f3: f0           ret  p
37f4: f0           ret  p
37f5: f0           ret  p
37f6: f0           ret  p
37f7: f0           ret  p
37f8: f0           ret  p
37f9: f0           ret  p
37fa: f0           ret  p
37fb: f0           ret  p
37fc: ab           xor  e
37fd: f0           ret  p
37fe: f0           ret  p
37ff: f0           ret  p
3800: f0           ret  p
3801: f0           ret  p
3802: f0           ret  p
3803: f0           ret  p
3804: b7           or   a
3805: b8           cp   b
3806: b9           cp   c
3807: ba           cp   d
3808: bb           cp   e
3809: bc           cp   h
380a: bd           cp   l
380b: be           cp   (hl)
380c: bf           cp   a
380d: c0           ret  nz
380e: c1           pop  bc
380f: c2 c3 c4     jp   nz,$C4C3
3812: f0           ret  p
3813: f0           ret  p
3814: f0           ret  p
3815: f0           ret  p
3816: f0           ret  p
3817: f0           ret  p
3818: f0           ret  p
3819: f0           ret  p
381a: f0           ret  p
381b: ab           xor  e
381c: b0           or   b
381d: b1           or   c
381e: b2           or   d
381f: b3           or   e
3820: b4           or   h
3821: b5           or   l
3822: b6           or   (hl)
3823: 13           inc  de
3824: 16 17        ld   d,$17
3826: 1a           ld   a,(de)
3827: 1b           dec  de
3828: 1e 1f        ld   e,$1F
382a: 22 23 26     ld   ($2623),hl
382d: 27           daa
382e: 2a 2b 2e     ld   hl,($2E2B)
3831: c5           push bc
3832: c6 c7        add  a,$C7
3834: c8           ret  z
3835: c9           ret
3836: ca cb cc     jp   z,$CCCB
3839: cd ef ee     call $EEEF
383c: ee ee        xor  $EE
383e: ee ee        xor  $EE
3840: ea 1c 1d     jp   pe,$1D1C
3843: 1e 21        ld   e,$21
3845: 22 23 24     ld   ($2423),hl
3848: 23           inc  hl
3849: 24           inc  h
384a: 25           dec  h
384b: 26 27        ld   h,$27
384d: 28 2b        jr   z,$387A
384f: 2c           inc  l
3850: ee ee        xor  $EE
3852: ea ee ee     jp   pe,$EEEE
3855: ee ee        xor  $EE
3857: ee ea        xor  $EA
3859: ef           rst  $28
385a: ee ee        xor  $EE
385c: ee ee        xor  $EE
385e: 1b           dec  de
385f: 18 19        jr   $387A
3861: 1f           rra
3862: 20 ee        jr   nz,$3852
3864: ee ee        xor  $EE
3866: ee ee        xor  $EE
3868: ea ee ee     jp   pe,$EEEE
386b: 29           add  hl,hl
386c: 2a 2d 2e     ld   hl,($2E2D)
386f: 2f           cpl
3870: 30 31        jr   nc,$38A3
3872: ee ee        xor  $EE
3874: ee ee        xor  $EE
3876: ee ea        xor  $EA
3878: ef           rst  $28
3879: ee ee        xor  $EE
387b: 12           ld   (de),a
387c: 13           inc  de
387d: 16 1a        ld   d,$1A
387f: ee ee        xor  $EE
3881: ea ee ee     jp   pe,$EEEE
3884: ee ee        xor  $EE
3886: ee ea        xor  $EA
3888: ee ee        xor  $EE
388a: ee ee        xor  $EE
388c: ee ea        xor  $EA
388e: ee 32        xor  $32
3890: 33           inc  sp
3891: 34           inc  (hl)
3892: 35           dec  (hl)
3893: ee ee        xor  $EE
3895: ee ea        xor  $EA
3897: ef           rst  $28
3898: 10 11        djnz $38AB
389a: 14           inc  d
389b: 15           dec  d
389c: 17           rla
389d: ee ee        xor  $EE
389f: ee ea        xor  $EA
38a1: ee ee        xor  $EE
38a3: ee ee        xor  $EE
38a5: ee ea        xor  $EA
38a7: ee ee        xor  $EE
38a9: ee ee        xor  $EE
38ab: ee ea        xor  $EA
38ad: ee ee        xor  $EE
38af: ee ee        xor  $EE
38b1: 36 37        ld   (hl),$37
38b3: 38 39        jr   c,$38EE
38b5: 3a ef 25     ld   a,($25EF)
38b8: 26 27        ld   h,$27
38ba: 28 2b        jr   z,$38E7
38bc: 2c           inc  l
38bd: ee ee        xor  $EE
38bf: ea ee ee     jp   pe,$EEEE
38c2: ee ee        xor  $EE
38c4: ee ea        xor  $EA
38c6: ee ee        xor  $EE
38c8: 4d           ld   c,l
38c9: 4e           ld   c,(hl)
38ca: 4f           ld   c,a
38cb: 21 22 23     ld   hl,$2322
38ce: 24           inc  h
38cf: 21 22 23     ld   hl,$2322
38d2: 24           inc  h
38d3: 21 22 ef     ld   hl,$EF22
38d6: 4a           ld   c,d
38d7: 4b           ld   c,e
38d8: 29           add  hl,hl
38d9: 2a 2d 2e     ld   hl,($2E2D)
38dc: 3b           dec  sp
38dd: 3c           inc  a
38de: 3d           dec  a
38df: 3e 41        ld   a,$41
38e1: ee ee        xor  $EE
38e3: ee 46        xor  $46
38e5: 47           ld   b,a
38e6: 4c           ld   c,h
38e7: 14           inc  d
38e8: 15           dec  d
38e9: 50           ld   d,b
38ea: ee ee        xor  $EE
38ec: ee ea        xor  $EA
38ee: ee ee        xor  $EE
38f0: ee ee        xor  $EE
38f2: ee ea        xor  $EA
38f4: ef           rst  $28
38f5: ee ee        xor  $EE
38f7: ee ee        xor  $EE
38f9: ee ea        xor  $EA
38fb: ee ee        xor  $EE
38fd: 3f           ccf
38fe: 40           ld   b,b
38ff: 43           ld   b,e
3900: 44           ld   b,h
3901: 42           ld   b,d
3902: 45           ld   b,l
3903: 48           ld   c,b
3904: 49           ld   c,c
3905: 4b           ld   c,e
3906: ea ee ee     jp   pe,$EEEE
3909: ee ee        xor  $EE
390b: ee ea        xor  $EA
390d: ee ee        xor  $EE
390f: ee ee        xor  $EE
3911: ee ea        xor  $EA
3913: fd           db   $fd
3914: c9           ret
3915: c9           ret
3916: df           rst  $18
3917: ca c9 c9     jp   z,$C9C9
391a: c9           ret
391b: e1           pop  hl
391c: e2 e7 c9     jp   po,$C9E7
391f: c9           ret
3920: c9           ret
3921: ed           db   $ed
3922: ee c9        xor  $C9
3924: c9           ret
3925: f8           ret  m
3926: f9           ld   sp,hl
3927: fa bd bb     jp   m,$BBBD
392a: bb           cp   e
392b: bb           cp   e
392c: bb           cp   e
392d: bb           cp   e
392e: bb           cp   e
392f: bb           cp   e
3930: bb           cp   e
3931: bb           cp   e
3932: fd           db   $fd
3933: c9           ret
3934: c9           ret
3935: df           rst  $18
3936: ca c9 c9     jp   z,$C9C9
3939: c9           ret
393a: e1           pop  hl
393b: e2 e7 c9     jp   po,$C9E7
393e: c9           ret
393f: c9           ret
3940: ed           db   $ed
3941: ee c9        xor  $C9
3943: c9           ret
3944: f8           ret  m
3945: f9           ld   sp,hl
3946: fa bc ba     jp   m,$BABC
3949: ba           cp   d
394a: ba           cp   d
394b: ba           cp   d
394c: ba           cp   d
394d: ba           cp   d
394e: ba           cp   d
394f: ba           cp   d
3950: ba           cp   d
3951: fd           db   $fd
3952: da db dc     jp   c,$DCDB
3955: e0           ret  po
3956: c9           ret
3957: c9           ret
3958: e3           ex   (sp),hl
3959: e4 c9 e8     call po,$E8C9
395c: e9           jp   (hl)
395d: c9           ret
395e: c9           ret
395f: ef           rst  $28
3960: c9           ret
3961: f1           pop  af
3962: f4 f5 c9     call p,$C9F5
3965: fb           ei
3966: bc           cp   h
3967: ba           cp   d
3968: ba           cp   d
3969: ba           cp   d
396a: ba           cp   d
396b: ba           cp   d
396c: ba           cp   d
396d: ba           cp   d
396e: ba           cp   d
396f: ba           cp   d
3970: fd           db   $fd
3971: c9           ret
3972: dd           db   $dd
3973: de c9        sbc  a,$C9
3975: c9           ret
3976: c9           ret
3977: c9           ret
3978: e5           push hl
3979: e6 c9        and  $C9
397b: ea eb ec     jp   pe,$ECEB
397e: f0           ret  p
397f: f2 f3 f6     jp   p,$F6F3
3982: f7           rst  $30
3983: fc fd bc     call m,$BCFD
3986: ba           cp   d
3987: ba           cp   d
3988: ba           cp   d
3989: ba           cp   d
398a: ba           cp   d
398b: ba           cp   d
398c: ba           cp   d
398d: ba           cp   d
398e: ba           cp   d
398f: fd           db   $fd
3990: c9           ret
3991: d1           pop  de
3992: d2 d4 c9     jp   nc,$C9D4
3995: c9           ret
3996: c9           ret
3997: c9           ret
3998: df           rst  $18
3999: ca c9 c9     jp   z,$C9C9
399c: c9           ret
399d: e1           pop  hl
399e: e2 e7 c9     jp   po,$C9E7
39a1: c9           ret
39a2: c9           ret
39a3: ed           db   $ed
39a4: bc           cp   h
39a5: ba           cp   d
39a6: ba           cp   d
39a7: ba           cp   d
39a8: ba           cp   d
39a9: ba           cp   d
39aa: ba           cp   d
39ab: ba           cp   d
39ac: ba           cp   d
39ad: ba           cp   d
39ae: fd           db   $fd
39af: d0           ret  nc
39b0: d3 c9        out  ($C9),a
39b2: d5           push de
39b3: d8           ret  c
39b4: d9           exx
39b5: da db dc     jp   c,$DCDB
39b8: e0           ret  po
39b9: c9           ret
39ba: c9           ret
39bb: e3           ex   (sp),hl
39bc: e4 c9 e8     call po,$E8C9
39bf: e9           jp   (hl)
39c0: c9           ret
39c1: c9           ret
39c2: ef           rst  $28
39c3: bc           cp   h
39c4: ba           cp   d
39c5: ba           cp   d
39c6: ba           cp   d
39c7: ba           cp   d
39c8: ba           cp   d
39c9: ba           cp   d
39ca: ba           cp   d
39cb: ba           cp   d
39cc: ba           cp   d
39cd: fd           db   $fd
39ce: c9           ret
39cf: c9           ret
39d0: d7           rst  $10
39d1: d6 c9        sub  $C9
39d3: c9           ret
39d4: c9           ret
39d5: dd           db   $dd
39d6: de c9        sbc  a,$C9
39d8: c9           ret
39d9: c9           ret
39da: c9           ret
39db: e5           push hl
39dc: e6 c9        and  $C9
39de: ea eb ec     jp   pe,$ECEB
39e1: f0           ret  p
39e2: bc           cp   h
39e3: ba           cp   d
39e4: ba           cp   d
39e5: ba           cp   d
39e6: ba           cp   d
39e7: ba           cp   d
39e8: ba           cp   d
39e9: ba           cp   d
39ea: ba           cp   d
39eb: ba           cp   d
39ec: fc 63 5e     call m,$5E63
39ef: 5f           ld   e,a
39f0: 63           ld   h,e
39f1: 63           ld   h,e
39f2: 5e           ld   e,(hl)
39f3: 5f           ld   e,a
39f4: 63           ld   h,e
39f5: 63           ld   h,e
39f6: 5e           ld   e,(hl)
39f7: 5f           ld   e,a
39f8: 63           ld   h,e
39f9: 63           ld   h,e
39fa: 5e           ld   e,(hl)
39fb: 5f           ld   e,a
39fc: 63           ld   h,e
39fd: 63           ld   h,e
39fe: 5e           ld   e,(hl)
39ff: 5f           ld   e,a
3a00: 63           ld   h,e
3a01: 03           inc  bc
3a02: 03           inc  bc
3a03: 03           inc  bc
3a04: 03           inc  bc
3a05: 03           inc  bc
3a06: 03           inc  bc
3a07: 03           inc  bc
3a08: 03           inc  bc
3a09: 03           inc  bc
3a0a: 03           inc  bc
3a0b: ab           xor  e
3a0c: 18 19        jr   $3A27
3a0e: 1c           inc  e
3a0f: 1d           dec  e
3a10: 20 21        jr   nz,$3A33
3a12: fc fd 46     call m,$46FD
3a15: 47           ld   b,a
3a16: 48           ld   c,b
3a17: 49           ld   c,c
3a18: 7d           ld   a,l
3a19: 7e           ld   a,(hl)
3a1a: f0           ret  p
3a1b: f0           ret  p
3a1c: f0           ret  p
3a1d: 64           ld   h,h
3a1e: 66           ld   h,(hl)
3a1f: 01 04 05     ld   bc,$0504
3a22: 08           ex   af,af'
3a23: 09           add  hl,bc
3a24: 0c           inc  c
3a25: 0d           dec  c
3a26: 10 11        djnz $3A39
3a28: 14           inc  d
3a29: 15           dec  d
3a2a: ab           xor  e
3a2b: 1a           ld   a,(de)
3a2c: 1b           dec  de
3a2d: 1e 1f        ld   e,$1F
3a2f: 22 23 fe     ld   ($FE23),hl
3a32: ff           rst  $38
3a33: 60           ld   h,b
3a34: 61           ld   h,c
3a35: 62           ld   h,d
3a36: 61           ld   h,c
3a37: 7e           ld   a,(hl)
3a38: f0           ret  p
3a39: f0           ret  p
3a3a: f0           ret  p
3a3b: f0           ret  p
3a3c: 65           ld   h,l
3a3d: 67           ld   h,a
3a3e: 03           inc  bc
3a3f: 06 07        ld   b,$07
3a41: 0a           ld   a,(bc)
3a42: 0b           dec  bc
3a43: 0e 0f        ld   c,$0F
3a45: 12           ld   (de),a
3a46: 13           inc  de
3a47: 16 17        ld   d,$17
3a49: ab           xor  e
3a4a: 40           ld   b,b
3a4b: 41           ld   b,c
3a4c: 42           ld   b,d
3a4d: 43           ld   b,e
3a4e: 44           ld   b,h
3a4f: 45           ld   b,l
3a50: 7d           ld   a,l
3a51: 7e           ld   a,(hl)
3a52: f0           ret  p
3a53: f0           ret  p
3a54: f0           ret  p
3a55: f0           ret  p
3a56: f0           ret  p
3a57: f0           ret  p
3a58: f0           ret  p
3a59: f0           ret  p
3a5a: f0           ret  p
3a5b: f0           ret  p
3a5c: 99           sbc  a,c
3a5d: 3f           ccf
3a5e: 45           ld   b,l
3a5f: 46           ld   b,(hl)
3a60: 47           ld   b,a
3a61: 48           ld   c,b
3a62: 49           ld   c,c
3a63: 4a           ld   c,d
3a64: 4b           ld   c,e
3a65: 4c           ld   c,h
3a66: 4d           ld   c,l
3a67: 4e           ld   c,(hl)
3a68: ab           xor  e
3a69: 62           ld   h,d
3a6a: 63           ld   h,e
3a6b: 60           ld   h,b
3a6c: 61           ld   h,c
3a6d: 62           ld   h,d
3a6e: 61           ld   h,c
3a6f: 7e           ld   a,(hl)
3a70: f0           ret  p
3a71: f0           ret  p
3a72: f0           ret  p
3a73: f0           ret  p
3a74: f0           ret  p
3a75: f0           ret  p
3a76: f0           ret  p
3a77: f0           ret  p
3a78: f0           ret  p
3a79: f0           ret  p
3a7a: f0           ret  p
3a7b: f0           ret  p
3a7c: 72           ld   (hl),d
3a7d: 61           ld   h,c
3a7e: 60           ld   h,b
3a7f: 61           ld   h,c
3a80: 62           ld   h,d
3a81: 63           ld   h,e
3a82: 60           ld   h,b
3a83: 61           ld   h,c
3a84: 62           ld   h,d
3a85: 61           ld   h,c
3a86: 62           ld   h,d
3a87: ef           rst  $28
3a88: ee ee        xor  $EE
3a8a: ea ee ee     jp   pe,$EEEE
3a8d: ee ee        xor  $EE
3a8f: ee ea        xor  $EA
3a91: ee ee        xor  $EE
3a93: ee ee        xor  $EE
3a95: ee ea        xor  $EA
3a97: ee ee        xor  $EE
3a99: ee ee        xor  $EE
3a9b: ee ea        xor  $EA
3a9d: ee ee        xor  $EE
3a9f: ee ee        xor  $EE
3aa1: ee ea        xor  $EA
3aa3: ee ee        xor  $EE
3aa5: ee ef        xor  $EF
3aa7: ee ee        xor  $EE
3aa9: ed           db   $ed
3aaa: eb           ex   de,hl
3aab: eb           ex   de,hl
3aac: eb           ex   de,hl
3aad: eb           ex   de,hl
3aae: eb           ex   de,hl
3aaf: ec ee ee     call pe,$EEEE
3ab2: ee ee        xor  $EE
3ab4: ee ed        xor  $ED
3ab6: eb           ex   de,hl
3ab7: eb           ex   de,hl
3ab8: eb           ex   de,hl
3ab9: eb           ex   de,hl
3aba: eb           ex   de,hl
3abb: ec ee ee     call pe,$EEEE
3abe: ee ee        xor  $EE
3ac0: ee ea        xor  $EA
3ac2: ee ee        xor  $EE
3ac4: ee f8        xor  $F8
3ac6: da db dc     jp   c,$DCDB
3ac9: dd           db   $dd
3aca: da da da     jp   c,$DADA
3acd: de df        sbc  a,$DF
3acf: da da e0     jp   c,$E0DA
3ad2: da da da     jp   c,$DADA
3ad5: da da da     jp   c,$DADA
3ad8: e1           pop  hl
3ad9: e2 28 31     jp   po,$3128
3adc: 34           inc  (hl)
3add: 35           dec  (hl)
3ade: 36 27        ld   (hl),$27
3ae0: 28 39        jr   z,$3B1B
3ae2: 3a 3d f8     ld   a,($F83D)
3ae5: 03           inc  bc
3ae6: 03           inc  bc
3ae7: 03           inc  bc
3ae8: 03           inc  bc
3ae9: 03           inc  bc
3aea: 03           inc  bc
3aeb: 03           inc  bc
3aec: 03           inc  bc
3aed: 03           inc  bc
3aee: 03           inc  bc
3aef: 03           inc  bc
3af0: 03           inc  bc
3af1: 03           inc  bc
3af2: 03           inc  bc
3af3: 03           inc  bc
3af4: 03           inc  bc
3af5: 03           inc  bc
3af6: 03           inc  bc
3af7: d5           push de
3af8: da e4 da     jp   c,$DAE4
3afb: da da da     jp   c,$DADA
3afe: da e5 da     jp   c,$DAE5
3b01: da da f8     jp   c,$F8DA
3b04: 03           inc  bc
3b05: 03           inc  bc
3b06: 03           inc  bc
3b07: 03           inc  bc
3b08: 03           inc  bc
3b09: 03           inc  bc
3b0a: 03           inc  bc
3b0b: 03           inc  bc
3b0c: 03           inc  bc
3b0d: 03           inc  bc
3b0e: 03           inc  bc
3b0f: 03           inc  bc
3b10: 03           inc  bc
3b11: 03           inc  bc
3b12: 03           inc  bc
3b13: 03           inc  bc
3b14: 03           inc  bc
3b15: 03           inc  bc
3b16: d5           push de
3b17: e3           ex   (sp),hl
3b18: 28 31        jr   z,$3B4B
3b1a: 34           inc  (hl)
3b1b: 35           dec  (hl)
3b1c: 36 27        ld   (hl),$27
3b1e: 28 39        jr   z,$3B59
3b20: 3a 3d f8     ld   a,($F83D)
3b23: d3 d3        out  ($D3),a
3b25: d3 d3        out  ($D3),a
3b27: d3 d3        out  ($D3),a
3b29: d3 d3        out  ($D3),a
3b2b: d3 d3        out  ($D3),a
3b2d: d3 d3        out  ($D3),a
3b2f: d3 d3        out  ($D3),a
3b31: d3 d3        out  ($D3),a
3b33: d3 d3        out  ($D3),a
3b35: d4 d8 28     call nc,$28D8
3b38: 31 34 35     ld   sp,$3534
3b3b: 36 27        ld   (hl),$27
3b3d: 28 39        jr   z,$3B78
3b3f: 3a 3b f8     ld   a,($F83B)
3b42: 03           inc  bc
3b43: 03           inc  bc
3b44: 03           inc  bc
3b45: 03           inc  bc
3b46: 03           inc  bc
3b47: 03           inc  bc
3b48: 03           inc  bc
3b49: 03           inc  bc
3b4a: 03           inc  bc
3b4b: 03           inc  bc
3b4c: 03           inc  bc
3b4d: 03           inc  bc
3b4e: 03           inc  bc
3b4f: 03           inc  bc
3b50: 03           inc  bc
3b51: 03           inc  bc
3b52: 03           inc  bc
3b53: 03           inc  bc
3b54: d5           push de
3b55: 00           nop
3b56: 0a           ld   a,(bc)
3b57: 30 0a        jr   nc,$3B63
3b59: 37           scf
3b5a: 38 1f        jr   c,$3B7B
3b5c: 0a           ld   a,(bc)
3b5d: 3b           dec  sp
3b5e: 3c           inc  a
3b5f: 3e f8        ld   a,$F8
3b61: 03           inc  bc
3b62: 03           inc  bc
3b63: 03           inc  bc
3b64: 03           inc  bc
3b65: 03           inc  bc
3b66: 03           inc  bc
3b67: 03           inc  bc
3b68: 03           inc  bc
3b69: 03           inc  bc
3b6a: 03           inc  bc
3b6b: 03           inc  bc
3b6c: 03           inc  bc
3b6d: 03           inc  bc
3b6e: 03           inc  bc
3b6f: 03           inc  bc
3b70: 03           inc  bc
3b71: 03           inc  bc
3b72: 03           inc  bc
3b73: d6 d9        sub  $D9
3b75: 2f           cpl
3b76: 32 33 41     ld   ($4133),a
3b79: 0a           ld   a,(bc)
3b7a: 0a           ld   a,(bc)
3b7b: 3f           ccf
3b7c: 40           ld   b,b
3b7d: 0a           ld   a,(bc)
3b7e: 0a           ld   a,(bc)
3b7f: f8           ret  m
3b80: d2 d2 d2     jp   nc,$D2D2
3b83: d2 d2 d2     jp   nc,$D2D2
3b86: d2 d2 d2     jp   nc,$D2D2
3b89: d2 d2 d2     jp   nc,$D2D2
3b8c: d2 d2 d2     jp   nc,$D2D2
3b8f: d2 d2 d2     jp   nc,$D2D2
3b92: d7           rst  $10
3b93: a6           and  (hl)
3b94: 1c           inc  e
3b95: 0a           ld   a,(bc)
3b96: 0a           ld   a,(bc)
3b97: 23           inc  hl
3b98: 24           inc  h
3b99: 27           daa
3b9a: 28 0a        jr   z,$3BA6
3b9c: 0a           ld   a,(bc)
3b9d: 0a           ld   a,(bc)
3b9e: f8           ret  m
3b9f: 76           halt
3ba0: 76           halt
3ba1: 76           halt
3ba2: 76           halt
3ba3: 76           halt
3ba4: 76           halt
3ba5: 76           halt
3ba6: 76           halt
3ba7: 89           adc  a,c
3ba8: 76           halt
3ba9: 76           halt
3baa: 7d           ld   a,l
3bab: 77           ld   (hl),a
3bac: 6c           ld   l,h
3bad: 6c           ld   l,h
3bae: 68           ld   l,b
3baf: 69           ld   l,c
3bb0: 64           ld   h,h
3bb1: 60           ld   h,b
3bb2: 61           ld   h,c
3bb3: 58           ld   e,b
3bb4: 59           ld   e,c
3bb5: 1d           dec  e
3bb6: 25           dec  h
3bb7: 0a           ld   a,(bc)
3bb8: 0a           ld   a,(bc)
3bb9: 0a           ld   a,(bc)
3bba: 0a           ld   a,(bc)
3bbb: 0a           ld   a,(bc)
3bbc: 0a           ld   a,(bc)
3bbd: f8           ret  m
3bbe: 94           sub  h
3bbf: 94           sub  h
3bc0: 95           sub  l
3bc1: 8c           adc  a,h
3bc2: 8d           adc  a,l
3bc3: 85           add  a,l
3bc4: 86           add  a,(hl)
3bc5: 81           add  a,c
3bc6: 82           add  a,d
3bc7: 7f           ld   a,a
3bc8: 79           ld   a,c
3bc9: 7a           ld   a,d
3bca: 70           ld   (hl),b
3bcb: 71           ld   (hl),c
3bcc: 6d           ld   l,l
3bcd: 03           inc  bc
3bce: 03           inc  bc
3bcf: 65           ld   h,l
3bd0: 03           inc  bc
3bd1: 03           inc  bc
3bd2: 5a           ld   e,d
3bd3: 5b           ld   e,e
3bd4: 54           ld   d,h
3bd5: 55           ld   d,l
3bd6: 50           ld   d,b
3bd7: 51           ld   d,c
3bd8: 2a 0a 0a     ld   hl,($0A0A)
3bdb: 0a           ld   a,(bc)
3bdc: f8           ret  m
3bdd: 96           sub  (hl)
3bde: 96           sub  (hl)
3bdf: 97           sub  a
3be0: 8e           adc  a,(hl)
3be1: 8f           adc  a,a
3be2: 87           add  a,a
3be3: 88           adc  a,b
3be4: 83           add  a,e
3be5: 84           add  a,h
3be6: 80           add  a,b
3be7: 7b           ld   a,e
3be8: 7c           ld   a,h
3be9: 72           ld   (hl),d
3bea: 73           ld   (hl),e
3beb: 6e           ld   l,(hl)
3bec: 03           inc  bc
3bed: 03           inc  bc
3bee: 66           ld   h,(hl)
3bef: 03           inc  bc
3bf0: 03           inc  bc
3bf1: 5c           ld   e,h
3bf2: 5d           ld   e,l
3bf3: 56           ld   d,(hl)
3bf4: 57           ld   d,a
3bf5: 52           ld   d,d
3bf6: 53           ld   d,e
3bf7: 28 39        jr   z,$3C32
3bf9: 3a 3d f8     ld   a,($F83D)
3bfc: 98           sbc  a,b
3bfd: 98           sbc  a,b
3bfe: 99           sbc  a,c
3bff: 92           sub  d
3c00: 93           sub  e
3c01: 90           sub  b
3c02: 90           sub  b
3c03: 91           sub  c
3c04: 8a           adc  a,d
3c05: 8b           adc  a,e
3c06: 78           ld   a,b
3c07: 7e           ld   a,(hl)
3c08: 74           ld   (hl),h
3c09: 75           ld   (hl),l
3c0a: 6f           ld   l,a
3c0b: 6a           ld   l,d
3c0c: 6b           ld   l,e
3c0d: 67           ld   h,a
3c0e: 62           ld   h,d
3c0f: 63           ld   h,e
3c10: 5e           ld   e,(hl)
3c11: 5f           ld   e,a
3c12: 00           nop
3c13: 00           nop
3c14: 9a           sbc  a,d
3c15: 9b           sbc  a,e
3c16: 9c           sbc  a,h
3c17: 3b           dec  sp
3c18: 3c           inc  a
3c19: 3e f8        ld   a,$F8
3c1b: a7           and  a
3c1c: a7           and  a
3c1d: a8           xor  b
3c1e: a7           and  a
3c1f: a7           and  a
3c20: a7           and  a
3c21: a7           and  a
3c22: a7           and  a
3c23: a8           xor  b
3c24: a9           xor  c
3c25: a7           and  a
3c26: a7           and  a
3c27: a7           and  a
3c28: a4           and  h
3c29: a5           and  l
3c2a: a4           and  h
3c2b: a4           and  h
3c2c: a3           and  e
3c2d: a1           and  c
3c2e: a2           and  d
3c2f: 9d           sbc  a,l
3c30: 9e           sbc  a,(hl)
3c31: 9f           sbc  a,a
3c32: a0           and  b
3c33: 0a           ld   a,(bc)
3c34: 0a           ld   a,(bc)
3c35: 3f           ccf
3c36: 40           ld   b,b
3c37: 0a           ld   a,(bc)
3c38: 0a           ld   a,(bc)
3c39: cc 00 00     call z,$0000
3c3c: 00           nop
3c3d: 00           nop
3c3e: 00           nop
3c3f: 00           nop
3c40: 00           nop
3c41: 00           nop
3c42: 00           nop
3c43: 00           nop
3c44: 00           nop
3c45: 00           nop
3c46: 00           nop
3c47: 54           ld   d,h
3c48: 03           inc  bc
3c49: 53           ld   d,e
3c4a: 03           inc  bc
3c4b: 03           inc  bc
3c4c: 55           ld   d,l
3c4d: 00           nop
3c4e: 00           nop
3c4f: 00           nop
3c50: 00           nop
3c51: 00           nop
3c52: 00           nop
3c53: 00           nop
3c54: 00           nop
3c55: 00           nop
3c56: 00           nop
3c57: 00           nop
3c58: cc 00 00     call z,$0000
3c5b: 00           nop
3c5c: 00           nop
3c5d: 00           nop
3c5e: 00           nop
3c5f: 00           nop
3c60: 00           nop
3c61: 00           nop
3c62: 00           nop
3c63: 00           nop
3c64: 00           nop
3c65: 00           nop
3c66: 54           ld   d,h
3c67: 03           inc  bc
3c68: 03           inc  bc
3c69: 03           inc  bc
3c6a: 03           inc  bc
3c6b: 55           ld   d,l
3c6c: 00           nop
3c6d: 00           nop
3c6e: 00           nop
3c6f: 00           nop
3c70: 00           nop
3c71: 00           nop
3c72: 00           nop
3c73: 00           nop
3c74: 00           nop
3c75: 00           nop
3c76: 00           nop
3c77: cc 00 00     call z,$0000
3c7a: 58           ld   e,b
3c7b: 03           inc  bc
3c7c: 59           ld   e,c
3c7d: 00           nop
3c7e: 00           nop
3c7f: 00           nop
3c80: 00           nop
3c81: 00           nop
3c82: 00           nop
3c83: 00           nop
3c84: 00           nop
3c85: 54           ld   d,h
3c86: 03           inc  bc
3c87: 53           ld   d,e
3c88: 03           inc  bc
3c89: 03           inc  bc
3c8a: 55           ld   d,l
3c8b: 00           nop
3c8c: 00           nop
3c8d: 00           nop
3c8e: 00           nop
3c8f: 00           nop
3c90: 00           nop
3c91: 00           nop
3c92: 00           nop
3c93: 00           nop
3c94: 00           nop
3c95: 00           nop
3c96: cc 00 00     call z,$0000
3c99: 58           ld   e,b
3c9a: 03           inc  bc
3c9b: 59           ld   e,c
3c9c: 00           nop
3c9d: 00           nop
3c9e: 00           nop
3c9f: 00           nop
3ca0: 00           nop
3ca1: 00           nop
3ca2: 00           nop
3ca3: 00           nop
3ca4: 54           ld   d,h
3ca5: 03           inc  bc
3ca6: 03           inc  bc
3ca7: 03           inc  bc
3ca8: 03           inc  bc
3ca9: 55           ld   d,l
3caa: 00           nop
3cab: 00           nop
3cac: 00           nop
3cad: 00           nop
3cae: 00           nop
3caf: 00           nop
3cb0: 00           nop
3cb1: 00           nop
3cb2: 00           nop
3cb3: 00           nop
3cb4: 00           nop
3cb5: cc 51 51     call z,$5151
3cb8: 5a           ld   e,d
3cb9: 03           inc  bc
3cba: 5b           ld   e,e
3cbb: 51           ld   d,c
3cbc: 51           ld   d,c
3cbd: 51           ld   d,c
3cbe: 51           ld   d,c
3cbf: 51           ld   d,c
3cc0: 51           ld   d,c
3cc1: 51           ld   d,c
3cc2: 56           ld   d,(hl)
3cc3: 5a           ld   e,d
3cc4: 03           inc  bc
3cc5: 03           inc  bc
3cc6: 03           inc  bc
3cc7: 03           inc  bc
3cc8: 5b           ld   e,e
3cc9: 56           ld   d,(hl)
3cca: 51           ld   d,c
3ccb: 51           ld   d,c
3ccc: 51           ld   d,c
3ccd: 51           ld   d,c
3cce: 51           ld   d,c
3ccf: 51           ld   d,c
3cd0: 51           ld   d,c
3cd1: 51           ld   d,c
3cd2: 51           ld   d,c
3cd3: 51           ld   d,c
3cd4: cc 50 03     call z,$0350
3cd7: 03           inc  bc
3cd8: 50           ld   d,b
3cd9: 50           ld   d,b
3cda: 03           inc  bc
3cdb: 03           inc  bc
3cdc: 50           ld   d,b
3cdd: 50           ld   d,b
3cde: 03           inc  bc
3cdf: 03           inc  bc
3ce0: 50           ld   d,b
3ce1: 50           ld   d,b
3ce2: 03           inc  bc
3ce3: 03           inc  bc
3ce4: 03           inc  bc
3ce5: 03           inc  bc
3ce6: 03           inc  bc
3ce7: 03           inc  bc
3ce8: 50           ld   d,b
3ce9: 50           ld   d,b
3cea: 03           inc  bc
3ceb: 03           inc  bc
3cec: 50           ld   d,b
3ced: 50           ld   d,b
3cee: 03           inc  bc
3cef: 03           inc  bc
3cf0: 50           ld   d,b
3cf1: 50           ld   d,b
3cf2: 03           inc  bc
3cf3: cc 52 52     call z,$5252
3cf6: 5c           ld   e,h
3cf7: 03           inc  bc
3cf8: 5d           ld   e,l
3cf9: 52           ld   d,d
3cfa: 52           ld   d,d
3cfb: 52           ld   d,d
3cfc: 52           ld   d,d
3cfd: 52           ld   d,d
3cfe: 52           ld   d,d
3cff: 52           ld   d,d
3d00: 57           ld   d,a
3d01: 5c           ld   e,h
3d02: 03           inc  bc
3d03: 03           inc  bc
3d04: 03           inc  bc
3d05: 03           inc  bc
3d06: 5d           ld   e,l
3d07: 57           ld   d,a
3d08: 52           ld   d,d
3d09: 52           ld   d,d
3d0a: 52           ld   d,d
3d0b: 52           ld   d,d
3d0c: 52           ld   d,d
3d0d: 52           ld   d,d
3d0e: 52           ld   d,d
3d0f: 52           ld   d,d
3d10: 52           ld   d,d
3d11: 52           ld   d,d
3d12: cc 60 60     call z,$6060
3d15: 60           ld   h,b
3d16: 60           ld   h,b
3d17: 60           ld   h,b
3d18: 60           ld   h,b
3d19: 60           ld   h,b
3d1a: 60           ld   h,b
3d1b: 60           ld   h,b
3d1c: 60           ld   h,b
3d1d: 60           ld   h,b
3d1e: 60           ld   h,b
3d1f: 60           ld   h,b
3d20: 60           ld   h,b
3d21: 60           ld   h,b
3d22: 60           ld   h,b
3d23: 60           ld   h,b
3d24: 60           ld   h,b
3d25: 60           ld   h,b
3d26: 60           ld   h,b
3d27: 60           ld   h,b
3d28: 60           ld   h,b
3d29: 60           ld   h,b
3d2a: 60           ld   h,b
3d2b: 60           ld   h,b
3d2c: 60           ld   h,b
3d2d: 60           ld   h,b
3d2e: 60           ld   h,b
3d2f: 60           ld   h,b
3d30: 60           ld   h,b
3d31: cc 62 62     call z,$6262
3d34: 62           ld   h,d
3d35: 62           ld   h,d
3d36: 62           ld   h,d
3d37: 62           ld   h,d
3d38: 62           ld   h,d
3d39: 62           ld   h,d
3d3a: 62           ld   h,d
3d3b: 62           ld   h,d
3d3c: 62           ld   h,d
3d3d: 62           ld   h,d
3d3e: 62           ld   h,d
3d3f: 62           ld   h,d
3d40: 62           ld   h,d
3d41: 62           ld   h,d
3d42: 62           ld   h,d
3d43: 62           ld   h,d
3d44: 62           ld   h,d
3d45: 62           ld   h,d
3d46: 62           ld   h,d
3d47: 62           ld   h,d
3d48: 62           ld   h,d
3d49: 62           ld   h,d
3d4a: 62           ld   h,d
3d4b: 62           ld   h,d
3d4c: 62           ld   h,d
3d4d: 62           ld   h,d
3d4e: 62           ld   h,d
3d4f: 62           ld   h,d
3d50: cc 61 61     call z,$6161
3d53: 61           ld   h,c
3d54: 61           ld   h,c
3d55: 61           ld   h,c
3d56: 61           ld   h,c
3d57: 61           ld   h,c
3d58: 61           ld   h,c
3d59: 61           ld   h,c
3d5a: 61           ld   h,c
3d5b: 61           ld   h,c
3d5c: 61           ld   h,c
3d5d: 61           ld   h,c
3d5e: 61           ld   h,c
3d5f: 61           ld   h,c
3d60: 61           ld   h,c
3d61: 61           ld   h,c
3d62: 61           ld   h,c
3d63: 61           ld   h,c
3d64: 61           ld   h,c
3d65: 61           ld   h,c
3d66: 61           ld   h,c
3d67: 61           ld   h,c
3d68: 61           ld   h,c
3d69: 61           ld   h,c
3d6a: 61           ld   h,c
3d6b: 61           ld   h,c
3d6c: 61           ld   h,c
3d6d: 61           ld   h,c
3d6e: 61           ld   h,c
3d6f: cc 64 64     call z,$6464
3d72: 64           ld   h,h
3d73: 64           ld   h,h
3d74: 64           ld   h,h
3d75: 64           ld   h,h
3d76: 64           ld   h,h
3d77: 64           ld   h,h
3d78: 64           ld   h,h
3d79: 64           ld   h,h
3d7a: 64           ld   h,h
3d7b: 64           ld   h,h
3d7c: 64           ld   h,h
3d7d: 64           ld   h,h
3d7e: 64           ld   h,h
3d7f: 64           ld   h,h
3d80: 64           ld   h,h
3d81: 64           ld   h,h
3d82: 64           ld   h,h
3d83: 64           ld   h,h
3d84: 64           ld   h,h
3d85: 64           ld   h,h
3d86: 64           ld   h,h
3d87: 64           ld   h,h
3d88: 64           ld   h,h
3d89: 64           ld   h,h
3d8a: 64           ld   h,h
3d8b: 64           ld   h,h
3d8c: 64           ld   h,h
3d8d: 64           ld   h,h
3d8e: cc 03 03     call z,$0303
3d91: 03           inc  bc
3d92: 03           inc  bc
3d93: 01 01 01     ld   bc,$0101
3d96: 01 01 01     ld   bc,$0101
3d99: 01 01 01     ld   bc,$0101
3d9c: 03           inc  bc
3d9d: 03           inc  bc
3d9e: 03           inc  bc
3d9f: 03           inc  bc
3da0: 03           inc  bc
3da1: 03           inc  bc
3da2: 03           inc  bc
3da3: 03           inc  bc
3da4: 03           inc  bc
3da5: 03           inc  bc
3da6: 03           inc  bc
3da7: 03           inc  bc
3da8: 03           inc  bc
3da9: 03           inc  bc
3daa: 03           inc  bc
3dab: 03           inc  bc
3dac: 03           inc  bc
3dad: cc 69 69     call z,$6969
3db0: 6a           ld   l,d
3db1: 6a           ld   l,d
3db2: 6a           ld   l,d
3db3: 6a           ld   l,d
3db4: 69           ld   l,c
3db5: 69           ld   l,c
3db6: 6a           ld   l,d
3db7: 6a           ld   l,d
3db8: 6a           ld   l,d
3db9: 6a           ld   l,d
3dba: 69           ld   l,c
3dbb: 69           ld   l,c
3dbc: 6a           ld   l,d
3dbd: 6a           ld   l,d
3dbe: 6a           ld   l,d
3dbf: 6a           ld   l,d
3dc0: 69           ld   l,c
3dc1: 69           ld   l,c
3dc2: 6a           ld   l,d
3dc3: 6a           ld   l,d
3dc4: 6a           ld   l,d
3dc5: 6a           ld   l,d
3dc6: 69           ld   l,c
3dc7: 69           ld   l,c
3dc8: 6a           ld   l,d
3dc9: 6a           ld   l,d
3dca: 6a           ld   l,d
3dcb: 6a           ld   l,d
3dcc: cc 6b 6b     call z,$6B6B
3dcf: 6c           ld   l,h
3dd0: 6c           ld   l,h
3dd1: 6c           ld   l,h
3dd2: 6c           ld   l,h
3dd3: 6b           ld   l,e
3dd4: 6b           ld   l,e
3dd5: 6c           ld   l,h
3dd6: 6c           ld   l,h
3dd7: 6c           ld   l,h
3dd8: 6c           ld   l,h
3dd9: 6b           ld   l,e
3dda: 6b           ld   l,e
3ddb: 6c           ld   l,h
3ddc: 6c           ld   l,h
3ddd: 6c           ld   l,h
3dde: 6c           ld   l,h
3ddf: 6b           ld   l,e
3de0: 6b           ld   l,e
3de1: 6c           ld   l,h
3de2: 6c           ld   l,h
3de3: 6c           ld   l,h
3de4: 6c           ld   l,h
3de5: 6b           ld   l,e
3de6: 6b           ld   l,e
3de7: 6c           ld   l,h
3de8: 6c           ld   l,h
3de9: 6c           ld   l,h
3dea: 6c           ld   l,h
3deb: cc 64 64     call z,$6464
3dee: 64           ld   h,h
3def: 64           ld   h,h
3df0: 64           ld   h,h
3df1: 64           ld   h,h
3df2: 64           ld   h,h
3df3: 64           ld   h,h
3df4: 64           ld   h,h
3df5: 64           ld   h,h
3df6: 64           ld   h,h
3df7: 64           ld   h,h
3df8: 64           ld   h,h
3df9: 64           ld   h,h
3dfa: 64           ld   h,h
3dfb: 64           ld   h,h
3dfc: 03           inc  bc
3dfd: 03           inc  bc
3dfe: 03           inc  bc
3dff: 03           inc  bc
3e00: 03           inc  bc
3e01: 03           inc  bc
3e02: 64           ld   h,h
3e03: 64           ld   h,h
3e04: 64           ld   h,h
3e05: 64           ld   h,h
3e06: 64           ld   h,h
3e07: 64           ld   h,h
3e08: 64           ld   h,h
3e09: 64           ld   h,h
3e0a: cc 6a 6a     call z,$6A6A
3e0d: 6a           ld   l,d
3e0e: 6a           ld   l,d
3e0f: 69           ld   l,c
3e10: 69           ld   l,c
3e11: 6a           ld   l,d
3e12: 6a           ld   l,d
3e13: 6a           ld   l,d
3e14: 6a           ld   l,d
3e15: 69           ld   l,c
3e16: 69           ld   l,c
3e17: 6a           ld   l,d
3e18: 6a           ld   l,d
3e19: 6a           ld   l,d
3e1a: 6a           ld   l,d
3e1b: 69           ld   l,c
3e1c: 69           ld   l,c
3e1d: 69           ld   l,c
3e1e: 69           ld   l,c
3e1f: 69           ld   l,c
3e20: 69           ld   l,c
3e21: 69           ld   l,c
3e22: 69           ld   l,c
3e23: 69           ld   l,c
3e24: 69           ld   l,c
3e25: 69           ld   l,c
3e26: 69           ld   l,c
3e27: 69           ld   l,c
3e28: 69           ld   l,c
3e29: cc 6c 6c     call z,$6C6C
3e2c: 6c           ld   l,h
3e2d: 6c           ld   l,h
3e2e: 6b           ld   l,e
3e2f: 6b           ld   l,e
3e30: 6c           ld   l,h
3e31: 6c           ld   l,h
3e32: 6c           ld   l,h
3e33: 6c           ld   l,h
3e34: 6b           ld   l,e
3e35: 6b           ld   l,e
3e36: 6c           ld   l,h
3e37: 6c           ld   l,h
3e38: 6c           ld   l,h
3e39: 6c           ld   l,h
3e3a: 6b           ld   l,e
3e3b: 6b           ld   l,e
3e3c: 6b           ld   l,e
3e3d: 6b           ld   l,e
3e3e: 6b           ld   l,e
3e3f: 6b           ld   l,e
3e40: 6b           ld   l,e
3e41: 6b           ld   l,e
3e42: 6b           ld   l,e
3e43: 6b           ld   l,e
3e44: 6b           ld   l,e
3e45: 6b           ld   l,e
3e46: 6b           ld   l,e
3e47: 6b           ld   l,e
3e48: cc 03 03     call z,$0303
3e4b: 03           inc  bc
3e4c: 03           inc  bc
3e4d: 03           inc  bc
3e4e: 03           inc  bc
3e4f: 03           inc  bc
3e50: 03           inc  bc
3e51: 03           inc  bc
3e52: 03           inc  bc
3e53: 03           inc  bc
3e54: 03           inc  bc
3e55: 03           inc  bc
3e56: 03           inc  bc
3e57: 03           inc  bc
3e58: 03           inc  bc
3e59: 03           inc  bc
3e5a: 03           inc  bc
3e5b: 03           inc  bc
3e5c: 03           inc  bc
3e5d: 03           inc  bc
3e5e: 03           inc  bc
3e5f: 64           ld   h,h
3e60: 64           ld   h,h
3e61: 64           ld   h,h
3e62: 64           ld   h,h
3e63: 64           ld   h,h
3e64: 64           ld   h,h
3e65: 64           ld   h,h
3e66: 64           ld   h,h
3e67: cc 00 00     call z,$0000
3e6a: 00           nop
3e6b: 00           nop
3e6c: 00           nop
3e6d: 00           nop
3e6e: 00           nop
3e6f: 00           nop
3e70: 00           nop
3e71: 00           nop
3e72: 00           nop
3e73: 00           nop
3e74: 00           nop
3e75: 00           nop
3e76: 00           nop
3e77: 00           nop
3e78: 6d           ld   l,l
3e79: 03           inc  bc
3e7a: 03           inc  bc
3e7b: 03           inc  bc
3e7c: 03           inc  bc
3e7d: 6e           ld   l,(hl)
3e7e: 00           nop
3e7f: 00           nop
3e80: 00           nop
3e81: 00           nop
3e82: 00           nop
3e83: 00           nop
3e84: 00           nop
3e85: 00           nop
3e86: cc 03 03     call z,$0303
3e89: 03           inc  bc
3e8a: 03           inc  bc
3e8b: 03           inc  bc
3e8c: 03           inc  bc
3e8d: 03           inc  bc
3e8e: 03           inc  bc
3e8f: 03           inc  bc
3e90: 03           inc  bc
3e91: 03           inc  bc
3e92: 03           inc  bc
3e93: 03           inc  bc
3e94: 03           inc  bc
3e95: 03           inc  bc
3e96: 03           inc  bc
3e97: 03           inc  bc
3e98: 03           inc  bc
3e99: 03           inc  bc
3e9a: 03           inc  bc
3e9b: 03           inc  bc
3e9c: 03           inc  bc
3e9d: 00           nop
3e9e: 00           nop
3e9f: 00           nop
3ea0: 00           nop
3ea1: 00           nop
3ea2: 00           nop
3ea3: 00           nop
3ea4: 00           nop
3ea5: 1f           rra
3ea6: 67           ld   h,a
3ea7: 68           ld   l,b
3ea8: 6c           ld   l,h
3ea9: 6c           ld   l,h
3eaa: 6c           ld   l,h
3eab: 67           ld   h,a
3eac: 68           ld   l,b
3ead: 67           ld   h,a
3eae: 6c           ld   l,h
3eaf: 6c           ld   l,h
3eb0: 6c           ld   l,h
3eb1: 6c           ld   l,h
3eb2: 68           ld   l,b
3eb3: 6c           ld   l,h
3eb4: 6c           ld   l,h
3eb5: 67           ld   h,a
3eb6: 68           ld   l,b
3eb7: 6a           ld   l,d
3eb8: 6e           ld   l,(hl)
3eb9: 6e           ld   l,(hl)
3eba: 6e           ld   l,(hl)
3ebb: 6e           ld   l,(hl)
3ebc: 66           ld   h,(hl)
3ebd: 6c           ld   l,h
3ebe: 6c           ld   l,h
3ebf: 67           ld   h,a
3ec0: 68           ld   l,b
3ec1: 67           ld   h,a
3ec2: 6c           ld   l,h
3ec3: 6c           ld   l,h
3ec4: 1f           rra
3ec5: 69           ld   l,c
3ec6: 69           ld   l,c
3ec7: 69           ld   l,c
3ec8: 69           ld   l,c
3ec9: 69           ld   l,c
3eca: 69           ld   l,c
3ecb: 69           ld   l,c
3ecc: 69           ld   l,c
3ecd: 69           ld   l,c
3ece: 69           ld   l,c
3ecf: 69           ld   l,c
3ed0: 69           ld   l,c
3ed1: 69           ld   l,c
3ed2: 69           ld   l,c
3ed3: 69           ld   l,c
3ed4: 69           ld   l,c
3ed5: 69           ld   l,c
3ed6: 6b           ld   l,e
3ed7: 61           ld   h,c
3ed8: 61           ld   h,c
3ed9: 61           ld   h,c
3eda: 61           ld   h,c
3edb: 6d           ld   l,l
3edc: 69           ld   l,c
3edd: 69           ld   l,c
3ede: 69           ld   l,c
3edf: 69           ld   l,c
3ee0: 69           ld   l,c
3ee1: 69           ld   l,c
3ee2: 69           ld   l,c
3ee3: cc 51 51     call z,$5151
3ee6: 51           ld   d,c
3ee7: 51           ld   d,c
3ee8: 51           ld   d,c
3ee9: 51           ld   d,c
3eea: 51           ld   d,c
3eeb: 51           ld   d,c
3eec: 51           ld   d,c
3eed: 51           ld   d,c
3eee: 51           ld   d,c
3eef: 51           ld   d,c
3ef0: 56           ld   d,(hl)
3ef1: 5a           ld   e,d
3ef2: 03           inc  bc
3ef3: 03           inc  bc
3ef4: 03           inc  bc
3ef5: 03           inc  bc
3ef6: 5b           ld   e,e
3ef7: 56           ld   d,(hl)
3ef8: 51           ld   d,c
3ef9: 51           ld   d,c
3efa: 51           ld   d,c
3efb: 51           ld   d,c
3efc: 51           ld   d,c
3efd: 51           ld   d,c
3efe: 51           ld   d,c
3eff: 51           ld   d,c
3f00: 51           ld   d,c
3f01: 51           ld   d,c
3f02: cc 52 52     call z,$5252
3f05: 52           ld   d,d
3f06: 52           ld   d,d
3f07: 52           ld   d,d
3f08: 52           ld   d,d
3f09: 52           ld   d,d
3f0a: 52           ld   d,d
3f0b: 52           ld   d,d
3f0c: 52           ld   d,d
3f0d: 52           ld   d,d
3f0e: 52           ld   d,d
3f0f: 52           ld   d,d
3f10: 52           ld   d,d
3f11: 52           ld   d,d
3f12: 52           ld   d,d
3f13: 52           ld   d,d
3f14: 52           ld   d,d
3f15: 52           ld   d,d
3f16: 52           ld   d,d
3f17: 52           ld   d,d
3f18: 52           ld   d,d
3f19: 52           ld   d,d
3f1a: 52           ld   d,d
3f1b: 52           ld   d,d
3f1c: 52           ld   d,d
3f1d: 52           ld   d,d
3f1e: 52           ld   d,d
3f1f: 52           ld   d,d
3f20: 52           ld   d,d
3f21: 8f           adc  a,a
3f22: 64           ld   h,h
3f23: 64           ld   h,h
3f24: 64           ld   h,h
3f25: 64           ld   h,h
3f26: 64           ld   h,h
3f27: 64           ld   h,h
3f28: 64           ld   h,h
3f29: 64           ld   h,h
3f2a: 64           ld   h,h
3f2b: 64           ld   h,h
3f2c: 64           ld   h,h
3f2d: 64           ld   h,h
3f2e: 64           ld   h,h
3f2f: 64           ld   h,h
3f30: 64           ld   h,h
3f31: 64           ld   h,h
3f32: 64           ld   h,h
3f33: 64           ld   h,h
3f34: 64           ld   h,h
3f35: 64           ld   h,h
3f36: 64           ld   h,h
3f37: 64           ld   h,h
3f38: 64           ld   h,h
3f39: 64           ld   h,h
3f3a: 68           ld   l,b
3f3b: 69           ld   l,c
3f3c: 69           ld   l,c
3f3d: 69           ld   l,c
3f3e: 69           ld   l,c
3f3f: 69           ld   l,c
3f40: 9c           sbc  a,h
3f41: 66           ld   h,(hl)
3f42: 67           ld   h,a
3f43: 66           ld   h,(hl)
3f44: 67           ld   h,a
3f45: 66           ld   h,(hl)
3f46: 67           ld   h,a
3f47: 66           ld   h,(hl)
3f48: 67           ld   h,a
3f49: 66           ld   h,(hl)
3f4a: 67           ld   h,a
3f4b: 66           ld   h,(hl)
3f4c: 67           ld   h,a
3f4d: 66           ld   h,(hl)
3f4e: 67           ld   h,a
3f4f: 66           ld   h,(hl)
3f50: 67           ld   h,a
3f51: 66           ld   h,(hl)
3f52: 67           ld   h,a
3f53: 03           inc  bc
3f54: 03           inc  bc
3f55: 03           inc  bc
3f56: 03           inc  bc
3f57: 03           inc  bc
3f58: 03           inc  bc
3f59: 03           inc  bc
3f5a: 03           inc  bc
3f5b: 03           inc  bc
3f5c: 03           inc  bc
3f5d: 03           inc  bc
3f5e: 03           inc  bc
3f5f: 9c           sbc  a,h
3f60: 67           ld   h,a
3f61: 66           ld   h,(hl)
3f62: 67           ld   h,a
3f63: 66           ld   h,(hl)
3f64: 67           ld   h,a
3f65: 66           ld   h,(hl)
3f66: 67           ld   h,a
3f67: 66           ld   h,(hl)
3f68: 67           ld   h,a
3f69: 66           ld   h,(hl)
3f6a: 67           ld   h,a
3f6b: 66           ld   h,(hl)
3f6c: 67           ld   h,a
3f6d: 66           ld   h,(hl)
3f6e: 67           ld   h,a
3f6f: 66           ld   h,(hl)
3f70: 67           ld   h,a
3f71: 66           ld   h,(hl)
3f72: 03           inc  bc
3f73: 03           inc  bc
3f74: 03           inc  bc
3f75: 03           inc  bc
3f76: 03           inc  bc
3f77: 03           inc  bc
3f78: 03           inc  bc
3f79: 03           inc  bc
3f7a: 03           inc  bc
3f7b: 03           inc  bc
3f7c: 03           inc  bc
3f7d: 03           inc  bc
3f7e: 1f           rra
3f7f: 95           sub  l
3f80: 95           sub  l
3f81: 95           sub  l
3f82: 95           sub  l
3f83: 95           sub  l
3f84: 95           sub  l
3f85: 95           sub  l
3f86: 95           sub  l
3f87: 95           sub  l
3f88: 95           sub  l
3f89: 95           sub  l
3f8a: 95           sub  l
3f8b: 95           sub  l
3f8c: 95           sub  l
3f8d: 95           sub  l
3f8e: 95           sub  l
3f8f: 95           sub  l
3f90: 95           sub  l
3f91: 94           sub  h
3f92: 95           sub  l
3f93: 95           sub  l
3f94: 95           sub  l
3f95: 95           sub  l
3f96: 95           sub  l
3f97: 95           sub  l
3f98: 95           sub  l
3f99: 95           sub  l
3f9a: 95           sub  l
3f9b: 95           sub  l
3f9c: 95           sub  l
3f9d: 1f           rra
3f9e: 61           ld   h,c
3f9f: 61           ld   h,c
3fa0: 61           ld   h,c
3fa1: 61           ld   h,c
3fa2: 61           ld   h,c
3fa3: 61           ld   h,c
3fa4: 61           ld   h,c
3fa5: 61           ld   h,c
3fa6: 95           sub  l
3fa7: 95           sub  l
3fa8: 95           sub  l
3fa9: 95           sub  l
3faa: 95           sub  l
3fab: 95           sub  l
3fac: 95           sub  l
3fad: 95           sub  l
3fae: 95           sub  l
3faf: 95           sub  l
3fb0: 97           sub  a
3fb1: 61           ld   h,c
3fb2: 61           ld   h,c
3fb3: 61           ld   h,c
3fb4: 61           ld   h,c
3fb5: 61           ld   h,c
3fb6: 61           ld   h,c
3fb7: 61           ld   h,c
3fb8: 61           ld   h,c
3fb9: 61           ld   h,c
3fba: 61           ld   h,c
3fbb: 61           ld   h,c
3fbc: 1f           rra
3fbd: 61           ld   h,c
3fbe: 61           ld   h,c
3fbf: 61           ld   h,c
3fc0: 61           ld   h,c
3fc1: 61           ld   h,c
3fc2: 61           ld   h,c
3fc3: 61           ld   h,c
3fc4: 61           ld   h,c
3fc5: 61           ld   h,c
3fc6: 61           ld   h,c
3fc7: 61           ld   h,c
3fc8: 61           ld   h,c
3fc9: 61           ld   h,c
3fca: 61           ld   h,c
3fcb: 61           ld   h,c
3fcc: 61           ld   h,c
3fcd: 61           ld   h,c
3fce: 61           ld   h,c
3fcf: 61           ld   h,c
3fd0: 61           ld   h,c
3fd1: 64           ld   h,h
3fd2: 64           ld   h,h
3fd3: 64           ld   h,h
3fd4: 64           ld   h,h
3fd5: 64           ld   h,h
3fd6: 64           ld   h,h
3fd7: 64           ld   h,h
3fd8: 64           ld   h,h
3fd9: 64           ld   h,h
3fda: 64           ld   h,h
3fdb: 1f           rra
3fdc: 61           ld   h,c
3fdd: 61           ld   h,c
3fde: 61           ld   h,c
3fdf: 61           ld   h,c
3fe0: 61           ld   h,c
3fe1: 61           ld   h,c
3fe2: 61           ld   h,c
3fe3: 61           ld   h,c
3fe4: 61           ld   h,c
3fe5: 61           ld   h,c
3fe6: 61           ld   h,c
3fe7: 61           ld   h,c
3fe8: 61           ld   h,c
3fe9: 61           ld   h,c
3fea: 61           ld   h,c
3feb: 61           ld   h,c
3fec: 61           ld   h,c
3fed: 61           ld   h,c
3fee: 61           ld   h,c
3fef: 61           ld   h,c
3ff0: 64           ld   h,h
3ff1: 70           ld   (hl),b
3ff2: 71           ld   (hl),c
3ff3: 74           ld   (hl),h
3ff4: 75           ld   (hl),l
3ff5: 78           ld   a,b
3ff6: 79           ld   a,c
3ff7: 79           ld   a,c
3ff8: 79           ld   a,c
3ff9: 79           ld   a,c
3ffa: 1f           rra
3ffb: 64           ld   h,h
3ffc: 64           ld   h,h
3ffd: 64           ld   h,h
3ffe: 64           ld   h,h
3fff: 64           ld   h,h
4000: 64           ld   h,h
4001: 64           ld   h,h
4002: 64           ld   h,h
4003: 64           ld   h,h
4004: 64           ld   h,h
4005: 64           ld   h,h
4006: 64           ld   h,h
4007: 64           ld   h,h
4008: 64           ld   h,h
4009: 64           ld   h,h
400a: 64           ld   h,h
400b: 64           ld   h,h
400c: 64           ld   h,h
400d: 64           ld   h,h
400e: 64           ld   h,h
400f: 64           ld   h,h
4010: 72           ld   (hl),d
4011: 73           ld   (hl),e
4012: 76           halt
4013: 77           ld   (hl),a
4014: 7a           ld   a,d
4015: 7b           ld   a,e
4016: 61           ld   h,c
4017: 61           ld   h,c
4018: 61           ld   h,c
4019: 1f           rra
401a: 64           ld   h,h
401b: 64           ld   h,h
401c: 64           ld   h,h
401d: 64           ld   h,h
401e: 64           ld   h,h
401f: 64           ld   h,h
4020: 64           ld   h,h
4021: 64           ld   h,h
4022: 64           ld   h,h
4023: 64           ld   h,h
4024: 64           ld   h,h
4025: 64           ld   h,h
4026: 64           ld   h,h
4027: 64           ld   h,h
4028: 64           ld   h,h
4029: 64           ld   h,h
402a: 64           ld   h,h
402b: 64           ld   h,h
402c: 64           ld   h,h
402d: 64           ld   h,h
402e: 64           ld   h,h
402f: 7c           ld   a,h
4030: 7d           ld   a,l
4031: 80           add  a,b
4032: 81           add  a,c
4033: 84           add  a,h
4034: 85           add  a,l
4035: 61           ld   h,c
4036: 61           ld   h,c
4037: 61           ld   h,c
4038: 1f           rra
4039: 61           ld   h,c
403a: 61           ld   h,c
403b: 61           ld   h,c
403c: 61           ld   h,c
403d: 61           ld   h,c
403e: 61           ld   h,c
403f: 61           ld   h,c
4040: 61           ld   h,c
4041: 61           ld   h,c
4042: 61           ld   h,c
4043: 61           ld   h,c
4044: 61           ld   h,c
4045: 61           ld   h,c
4046: 61           ld   h,c
4047: 61           ld   h,c
4048: 64           ld   h,h
4049: 64           ld   h,h
404a: 61           ld   h,c
404b: 61           ld   h,c
404c: 61           ld   h,c
404d: 64           ld   h,h
404e: 7e           ld   a,(hl)
404f: 7f           ld   a,a
4050: 82           add  a,d
4051: 83           add  a,e
4052: 86           add  a,(hl)
4053: 87           add  a,a
4054: 61           ld   h,c
4055: 61           ld   h,c
4056: 61           ld   h,c
4057: 1f           rra
4058: 98           sbc  a,b
4059: 98           sbc  a,b
405a: 98           sbc  a,b
405b: 98           sbc  a,b
405c: 98           sbc  a,b
405d: 98           sbc  a,b
405e: 98           sbc  a,b
405f: 98           sbc  a,b
4060: 61           ld   h,c
4061: 61           ld   h,c
4062: 61           ld   h,c
4063: 61           ld   h,c
4064: 61           ld   h,c
4065: 61           ld   h,c
4066: 61           ld   h,c
4067: 64           ld   h,h
4068: 64           ld   h,h
4069: 61           ld   h,c
406a: 61           ld   h,c
406b: 61           ld   h,c
406c: 64           ld   h,h
406d: 88           adc  a,b
406e: 89           adc  a,c
406f: 8c           adc  a,h
4070: 8c           adc  a,h
4071: 8c           adc  a,h
4072: 8c           adc  a,h
4073: 8e           adc  a,(hl)
4074: 61           ld   h,c
4075: 61           ld   h,c
4076: 1f           rra
4077: 98           sbc  a,b
4078: 98           sbc  a,b
4079: 98           sbc  a,b
407a: 98           sbc  a,b
407b: 98           sbc  a,b
407c: 98           sbc  a,b
407d: 98           sbc  a,b
407e: 98           sbc  a,b
407f: 98           sbc  a,b
4080: 98           sbc  a,b
4081: 98           sbc  a,b
4082: 98           sbc  a,b
4083: 99           sbc  a,c
4084: 61           ld   h,c
4085: 61           ld   h,c
4086: 64           ld   h,h
4087: 64           ld   h,h
4088: 61           ld   h,c
4089: 61           ld   h,c
408a: 61           ld   h,c
408b: 64           ld   h,h
408c: 8a           adc  a,d
408d: 8b           adc  a,e
408e: 60           ld   h,b
408f: 60           ld   h,b
4090: 60           ld   h,b
4091: 60           ld   h,b
4092: 60           ld   h,b
4093: 91           sub  c
4094: 61           ld   h,c
4095: 1f           rra
4096: 96           sub  (hl)
4097: 96           sub  (hl)
4098: 96           sub  (hl)
4099: 96           sub  (hl)
409a: 96           sub  (hl)
409b: 96           sub  (hl)
409c: 96           sub  (hl)
409d: 96           sub  (hl)
409e: 96           sub  (hl)
409f: 96           sub  (hl)
40a0: 96           sub  (hl)
40a1: 96           sub  (hl)
40a2: 96           sub  (hl)
40a3: 61           ld   h,c
40a4: 61           ld   h,c
40a5: 64           ld   h,h
40a6: 64           ld   h,h
40a7: 61           ld   h,c
40a8: 61           ld   h,c
40a9: 61           ld   h,c
40aa: 61           ld   h,c
40ab: 61           ld   h,c
40ac: 61           ld   h,c
40ad: 8f           adc  a,a
40ae: 5f           ld   e,a
40af: 5f           ld   e,a
40b0: 60           ld   h,b
40b1: 60           ld   h,b
40b2: 91           sub  c
40b3: 61           ld   h,c
40b4: 1f           rra
40b5: 95           sub  l
40b6: 95           sub  l
40b7: 95           sub  l
40b8: 95           sub  l
40b9: 95           sub  l
40ba: 95           sub  l
40bb: 95           sub  l
40bc: 95           sub  l
40bd: 95           sub  l
40be: 95           sub  l
40bf: 95           sub  l
40c0: 95           sub  l
40c1: 97           sub  a
40c2: 61           ld   h,c
40c3: 61           ld   h,c
40c4: 64           ld   h,h
40c5: 64           ld   h,h
40c6: 61           ld   h,c
40c7: 61           ld   h,c
40c8: 61           ld   h,c
40c9: 61           ld   h,c
40ca: 61           ld   h,c
40cb: 61           ld   h,c
40cc: 61           ld   h,c
40cd: 61           ld   h,c
40ce: 61           ld   h,c
40cf: 64           ld   h,h
40d0: 64           ld   h,h
40d1: 91           sub  c
40d2: 61           ld   h,c
40d3: 1f           rra
40d4: a2           and  d
40d5: a2           and  d
40d6: a2           and  d
40d7: a2           and  d
40d8: a2           and  d
40d9: a2           and  d
40da: a2           and  d
40db: a2           and  d
40dc: a2           and  d
40dd: a2           and  d
40de: a2           and  d
40df: a2           and  d
40e0: a2           and  d
40e1: a2           and  d
40e2: a2           and  d
40e3: a2           and  d
40e4: a2           and  d
40e5: a2           and  d
40e6: a2           and  d
40e7: a2           and  d
40e8: a2           and  d
40e9: a2           and  d
40ea: a2           and  d
40eb: a2           and  d
40ec: a4           and  h
40ed: 61           ld   h,c
40ee: 64           ld   h,h
40ef: 64           ld   h,h
40f0: 91           sub  c
40f1: 61           ld   h,c
40f2: 1f           rra
40f3: 61           ld   h,c
40f4: 61           ld   h,c
40f5: 61           ld   h,c
40f6: 61           ld   h,c
40f7: 61           ld   h,c
40f8: 61           ld   h,c
40f9: 61           ld   h,c
40fa: 61           ld   h,c
40fb: 61           ld   h,c
40fc: 61           ld   h,c
40fd: 61           ld   h,c
40fe: 61           ld   h,c
40ff: 61           ld   h,c
4100: 61           ld   h,c
4101: 61           ld   h,c
4102: 61           ld   h,c
4103: 61           ld   h,c
4104: 61           ld   h,c
4105: 61           ld   h,c
4106: 61           ld   h,c
4107: 61           ld   h,c
4108: 61           ld   h,c
4109: 61           ld   h,c
410a: 61           ld   h,c
410b: a5           and  l
410c: 61           ld   h,c
410d: 64           ld   h,h
410e: 64           ld   h,h
410f: 91           sub  c
4110: 61           ld   h,c
4111: 1f           rra
4112: 93           sub  e
4113: 93           sub  e
4114: 93           sub  e
4115: 93           sub  e
4116: 93           sub  e
4117: 93           sub  e
4118: 93           sub  e
4119: 93           sub  e
411a: 93           sub  e
411b: 93           sub  e
411c: 93           sub  e
411d: 93           sub  e
411e: 93           sub  e
411f: 93           sub  e
4120: 93           sub  e
4121: 93           sub  e
4122: 93           sub  e
4123: 93           sub  e
4124: 93           sub  e
4125: 93           sub  e
4126: 93           sub  e
4127: 93           sub  e
4128: 93           sub  e
4129: 93           sub  e
412a: 61           ld   h,c
412b: 61           ld   h,c
412c: 64           ld   h,h
412d: 64           ld   h,h
412e: 91           sub  c
412f: 61           ld   h,c
4130: 1f           rra
4131: 61           ld   h,c
4132: 61           ld   h,c
4133: 61           ld   h,c
4134: 61           ld   h,c
4135: 61           ld   h,c
4136: 61           ld   h,c
4137: 61           ld   h,c
4138: 61           ld   h,c
4139: 61           ld   h,c
413a: 61           ld   h,c
413b: 61           ld   h,c
413c: 61           ld   h,c
413d: 61           ld   h,c
413e: 61           ld   h,c
413f: 61           ld   h,c
4140: 61           ld   h,c
4141: 61           ld   h,c
4142: 61           ld   h,c
4143: 61           ld   h,c
4144: 61           ld   h,c
4145: 61           ld   h,c
4146: 61           ld   h,c
4147: 61           ld   h,c
4148: 61           ld   h,c
4149: 61           ld   h,c
414a: 61           ld   h,c
414b: 64           ld   h,h
414c: 64           ld   h,h
414d: 90           sub  b
414e: 60           ld   h,b
414f: 1f           rra
4150: 93           sub  e
4151: 93           sub  e
4152: 93           sub  e
4153: 93           sub  e
4154: 93           sub  e
4155: 93           sub  e
4156: 93           sub  e
4157: 93           sub  e
4158: 93           sub  e
4159: 93           sub  e
415a: 93           sub  e
415b: 93           sub  e
415c: 61           ld   h,c
415d: 61           ld   h,c
415e: 61           ld   h,c
415f: 61           ld   h,c
4160: 61           ld   h,c
4161: 61           ld   h,c
4162: 61           ld   h,c
4163: 61           ld   h,c
4164: 61           ld   h,c
4165: 61           ld   h,c
4166: 61           ld   h,c
4167: 61           ld   h,c
4168: 61           ld   h,c
4169: 61           ld   h,c
416a: 64           ld   h,h
416b: 64           ld   h,h
416c: 64           ld   h,h
416d: 90           sub  b
416e: 1f           rra
416f: 61           ld   h,c
4170: 61           ld   h,c
4171: 61           ld   h,c
4172: 61           ld   h,c
4173: 61           ld   h,c
4174: 61           ld   h,c
4175: 61           ld   h,c
4176: 61           ld   h,c
4177: 61           ld   h,c
4178: 61           ld   h,c
4179: 61           ld   h,c
417a: 61           ld   h,c
417b: a4           and  h
417c: 61           ld   h,c
417d: 9b           sbc  a,e
417e: 9c           sbc  a,h
417f: 9c           sbc  a,h
4180: 9e           sbc  a,(hl)
4181: 61           ld   h,c
4182: 61           ld   h,c
4183: 9b           sbc  a,e
4184: 9c           sbc  a,h
4185: 9c           sbc  a,h
4186: 9e           sbc  a,(hl)
4187: 61           ld   h,c
4188: 61           ld   h,c
4189: 64           ld   h,h
418a: 64           ld   h,h
418b: 64           ld   h,h
418c: 64           ld   h,h
418d: 1f           rra
418e: a3           and  e
418f: a3           and  e
4190: a3           and  e
4191: a3           and  e
4192: a3           and  e
4193: a3           and  e
4194: a3           and  e
4195: a3           and  e
4196: a3           and  e
4197: a3           and  e
4198: a3           and  e
4199: a3           and  e
419a: a5           and  l
419b: 61           ld   h,c
419c: 9d           sbc  a,l
419d: 61           ld   h,c
419e: 61           ld   h,c
419f: 9f           sbc  a,a
41a0: 61           ld   h,c
41a1: 61           ld   h,c
41a2: 9d           sbc  a,l
41a3: 61           ld   h,c
41a4: 61           ld   h,c
41a5: 9f           sbc  a,a
41a6: 61           ld   h,c
41a7: 61           ld   h,c
41a8: 61           ld   h,c
41a9: 61           ld   h,c
41aa: 61           ld   h,c
41ab: 61           ld   h,c
41ac: 1f           rra
41ad: 98           sbc  a,b
41ae: 98           sbc  a,b
41af: 98           sbc  a,b
41b0: 98           sbc  a,b
41b1: 98           sbc  a,b
41b2: 98           sbc  a,b
41b3: 98           sbc  a,b
41b4: 98           sbc  a,b
41b5: 98           sbc  a,b
41b6: 98           sbc  a,b
41b7: 98           sbc  a,b
41b8: 98           sbc  a,b
41b9: 99           sbc  a,c
41ba: 61           ld   h,c
41bb: 9d           sbc  a,l
41bc: 61           ld   h,c
41bd: 61           ld   h,c
41be: 9f           sbc  a,a
41bf: 61           ld   h,c
41c0: 61           ld   h,c
41c1: 9d           sbc  a,l
41c2: 61           ld   h,c
41c3: 61           ld   h,c
41c4: 9f           sbc  a,a
41c5: 61           ld   h,c
41c6: 61           ld   h,c
41c7: 61           ld   h,c
41c8: 61           ld   h,c
41c9: 61           ld   h,c
41ca: 61           ld   h,c
41cb: 1f           rra
41cc: 98           sbc  a,b
41cd: 98           sbc  a,b
41ce: 98           sbc  a,b
41cf: 98           sbc  a,b
41d0: 98           sbc  a,b
41d1: 98           sbc  a,b
41d2: 98           sbc  a,b
41d3: 98           sbc  a,b
41d4: 98           sbc  a,b
41d5: 98           sbc  a,b
41d6: 98           sbc  a,b
41d7: 98           sbc  a,b
41d8: 9a           sbc  a,d
41d9: 98           sbc  a,b
41da: a0           and  b
41db: 98           sbc  a,b
41dc: 98           sbc  a,b
41dd: a1           and  c
41de: 98           sbc  a,b
41df: 98           sbc  a,b
41e0: a0           and  b
41e1: 98           sbc  a,b
41e2: 98           sbc  a,b
41e3: a1           and  c
41e4: 98           sbc  a,b
41e5: 98           sbc  a,b
41e6: 98           sbc  a,b
41e7: 98           sbc  a,b
41e8: 98           sbc  a,b
41e9: 98           sbc  a,b
41ea: eb           ex   de,hl
41eb: 1c           inc  e
41ec: 1d           dec  e
41ed: 20 21        jr   nz,$4210
41ef: 24           inc  h
41f0: 25           dec  h
41f1: 28 29        jr   z,$421C
41f3: 2c           inc  l
41f4: 2d           dec  l
41f5: 30 31        jr   nc,$4228
41f7: 34           inc  (hl)
41f8: 35           dec  (hl)
41f9: 38 39        jr   c,$4234
41fb: f8           ret  m
41fc: f9           ld   sp,hl
41fd: 00           nop
41fe: 01 04 05     ld   bc,$0504
4201: 08           ex   af,af'
4202: 09           add  hl,bc
4203: 0c           inc  c
4204: 0d           dec  c
4205: 10 11        djnz $4218
4207: 14           inc  d
4208: 15           dec  d
4209: eb           ex   de,hl
420a: 1e 1f        ld   e,$1F
420c: 22 23 26     ld   ($2623),hl
420f: 27           daa
4210: 2a 2b 2e     ld   hl,($2E2B)
4213: 2f           cpl
4214: 32 33 36     ld   ($3633),a
4217: 37           scf
4218: 3a 3b fa     ld   a,($FA3B)
421b: fb           ei
421c: 02           ld   (bc),a
421d: 03           inc  bc
421e: 06 07        ld   b,$07
4220: 0a           ld   a,(bc)
4221: 0b           dec  bc
4222: 0e 0f        ld   c,$0F
4224: 12           ld   (de),a
4225: 13           inc  de
4226: 16 17        ld   d,$17
4228: e9           jp   (hl)
4229: 14           inc  d
422a: 15           dec  d
422b: 18 19        jr   $4246
422d: 1c           inc  e
422e: 1d           dec  e
422f: 20 21        jr   nz,$4252
4231: 24           inc  h
4232: 25           dec  h
4233: 28 29        jr   z,$425E
4235: 2c           inc  l
4236: 2d           dec  l
4237: 30 31        jr   nc,$426A
4239: 34           inc  (hl)
423a: 35           dec  (hl)
423b: 38 39        jr   c,$4276
423d: 3c           inc  a
423e: 3d           dec  a
423f: 00           nop
4240: 01 04 05     ld   bc,$0504
4243: 08           ex   af,af'
4244: 09           add  hl,bc
4245: 0c           inc  c
4246: 0d           dec  c
4247: e9           jp   (hl)
4248: 16 17        ld   d,$17
424a: 1a           ld   a,(de)
424b: 1b           dec  de
424c: 1e 1f        ld   e,$1F
424e: 22 23 26     ld   ($2623),hl
4251: 27           daa
4252: 2a 2b 2e     ld   hl,($2E2B)
4255: 2f           cpl
4256: 32 33 36     ld   ($3633),a
4259: 37           scf
425a: 3a 3b 3e     ld   a,($3E3B)
425d: 3f           ccf
425e: 02           ld   (bc),a
425f: 03           inc  bc
4260: 06 07        ld   b,$07
4262: 0a           ld   a,(bc)
4263: 0b           dec  bc
4264: 0e 0f        ld   c,$0F
4266: c9           ret
4267: 94           sub  h
4268: 94           sub  h
4269: 94           sub  h
426a: a5           and  l
426b: 94           sub  h
426c: 95           sub  l
426d: 94           sub  h
426e: 94           sub  h
426f: 94           sub  h
4270: 94           sub  h
4271: 95           sub  l
4272: 94           sub  h
4273: a0           and  b
4274: a1           and  c
4275: 92           sub  d
4276: 93           sub  e
4277: 94           sub  h
4278: 94           sub  h
4279: 94           sub  h
427a: 94           sub  h
427b: 95           sub  l
427c: 94           sub  h
427d: a5           and  l
427e: 94           sub  h
427f: 94           sub  h
4280: 95           sub  l
4281: 94           sub  h
4282: 94           sub  h
4283: 94           sub  h
4284: 94           sub  h
4285: c9           ret
4286: 96           sub  (hl)
4287: 97           sub  a
4288: 96           sub  (hl)
4289: 97           sub  a
428a: 96           sub  (hl)
428b: 97           sub  a
428c: 96           sub  (hl)
428d: 97           sub  a
428e: 96           sub  (hl)
428f: 97           sub  a
4290: 96           sub  (hl)
4291: 97           sub  a
4292: a2           and  d
4293: a3           and  e
4294: 90           sub  b
4295: 91           sub  c
4296: 96           sub  (hl)
4297: 97           sub  a
4298: 96           sub  (hl)
4299: 97           sub  a
429a: 96           sub  (hl)
429b: 97           sub  a
429c: 96           sub  (hl)
429d: 97           sub  a
429e: 96           sub  (hl)
429f: 97           sub  a
42a0: 96           sub  (hl)
42a1: 97           sub  a
42a2: 96           sub  (hl)
42a3: 97           sub  a
42a4: c9           ret
42a5: 92           sub  d
42a6: 93           sub  e
42a7: 92           sub  d
42a8: 93           sub  e
42a9: 91           sub  c
42aa: a6           and  (hl)
42ab: a7           and  a
42ac: 90           sub  b
42ad: 92           sub  d
42ae: 93           sub  e
42af: 92           sub  d
42b0: 93           sub  e
42b1: 91           sub  c
42b2: 90           sub  b
42b3: 92           sub  d
42b4: 93           sub  e
42b5: 92           sub  d
42b6: 93           sub  e
42b7: 91           sub  c
42b8: 90           sub  b
42b9: 92           sub  d
42ba: 93           sub  e
42bb: 92           sub  d
42bc: 93           sub  e
42bd: 91           sub  c
42be: a6           and  (hl)
42bf: a7           and  a
42c0: 93           sub  e
42c1: 92           sub  d
42c2: a6           and  (hl)
42c3: c9           ret
42c4: 90           sub  b
42c5: 91           sub  c
42c6: 93           sub  e
42c7: 92           sub  d
42c8: 90           sub  b
42c9: 92           sub  d
42ca: 93           sub  e
42cb: 91           sub  c
42cc: 90           sub  b
42cd: 91           sub  c
42ce: 90           sub  b
42cf: 92           sub  d
42d0: 93           sub  e
42d1: 91           sub  c
42d2: 90           sub  b
42d3: 92           sub  d
42d4: 90           sub  b
42d5: 91           sub  c
42d6: a6           and  (hl)
42d7: a7           and  a
42d8: 90           sub  b
42d9: 91           sub  c
42da: 93           sub  e
42db: 91           sub  c
42dc: 93           sub  e
42dd: 92           sub  d
42de: 90           sub  b
42df: 91           sub  c
42e0: 90           sub  b
42e1: 92           sub  d
42e2: c9           ret
42e3: 92           sub  d
42e4: 93           sub  e
42e5: 91           sub  c
42e6: 90           sub  b
42e7: 91           sub  c
42e8: 93           sub  e
42e9: 92           sub  d
42ea: 90           sub  b
42eb: 92           sub  d
42ec: 93           sub  e
42ed: 92           sub  d
42ee: 90           sub  b
42ef: 91           sub  c
42f0: 93           sub  e
42f1: 92           sub  d
42f2: 90           sub  b
42f3: 91           sub  c
42f4: 93           sub  e
42f5: 91           sub  c
42f6: 93           sub  e
42f7: 92           sub  d
42f8: 93           sub  e
42f9: 92           sub  d
42fa: 93           sub  e
42fb: 91           sub  c
42fc: 90           sub  b
42fd: 92           sub  d
42fe: 90           sub  b
42ff: 92           sub  d
4300: 93           sub  e
4301: c9           ret
4302: 94           sub  h
4303: 94           sub  h
4304: 94           sub  h
4305: a5           and  l
4306: a5           and  l
4307: 94           sub  h
4308: 94           sub  h
4309: 95           sub  l
430a: 94           sub  h
430b: 94           sub  h
430c: 95           sub  l
430d: 94           sub  h
430e: a4           and  h
430f: 92           sub  d
4310: 93           sub  e
4311: 91           sub  c
4312: 94           sub  h
4313: 94           sub  h
4314: 95           sub  l
4315: 94           sub  h
4316: 94           sub  h
4317: 94           sub  h
4318: 94           sub  h
4319: 94           sub  h
431a: 94           sub  h
431b: 94           sub  h
431c: 94           sub  h
431d: 95           sub  l
431e: 94           sub  h
431f: 94           sub  h
4320: c9           ret
4321: ac           xor  h
4322: ad           xor  l
4323: ac           xor  h
4324: ad           xor  l
4325: ac           xor  h
4326: ad           xor  l
4327: ac           xor  h
4328: ad           xor  l
4329: ac           xor  h
432a: ad           xor  l
432b: ac           xor  h
432c: ad           xor  l
432d: ae           xor  (hl)
432e: af           xor  a
432f: ac           xor  h
4330: ad           xor  l
4331: ac           xor  h
4332: ad           xor  l
4333: ac           xor  h
4334: ad           xor  l
4335: ac           xor  h
4336: ad           xor  l
4337: ac           xor  h
4338: ad           xor  l
4339: ac           xor  h
433a: ad           xor  l
433b: ac           xor  h
433c: ad           xor  l
433d: ac           xor  h
433e: ad           xor  l
433f: c9           ret
4340: b0           or   b
4341: b1           or   c
4342: b2           or   d
4343: b3           or   e
4344: b0           or   b
4345: b1           or   c
4346: b3           or   e
4347: b2           or   d
4348: b3           or   e
4349: b0           or   b
434a: b1           or   c
434b: b1           or   c
434c: b2           or   d
434d: b1           or   c
434e: b3           or   e
434f: b0           or   b
4350: b1           or   c
4351: b2           or   d
4352: b3           or   e
4353: b2           or   d
4354: b3           or   e
4355: b2           or   d
4356: b1           or   c
4357: b0           or   b
4358: b1           or   c
4359: b2           or   d
435a: b3           or   e
435b: b0           or   b
435c: b1           or   c
435d: b0           or   b
435e: c9           ret
435f: 98           sbc  a,b
4360: 99           sbc  a,c
4361: 9c           sbc  a,h
4362: 9d           sbc  a,l
4363: 9e           sbc  a,(hl)
4364: 9f           sbc  a,a
4365: 98           sbc  a,b
4366: 99           sbc  a,c
4367: 9a           sbc  a,d
4368: 9b           sbc  a,e
4369: 9e           sbc  a,(hl)
436a: 9f           sbc  a,a
436b: 9c           sbc  a,h
436c: 9d           sbc  a,l
436d: 98           sbc  a,b
436e: 99           sbc  a,c
436f: 9c           sbc  a,h
4370: 9d           sbc  a,l
4371: 98           sbc  a,b
4372: 99           sbc  a,c
4373: 9c           sbc  a,h
4374: 9d           sbc  a,l
4375: 98           sbc  a,b
4376: 99           sbc  a,c
4377: 9a           sbc  a,d
4378: 9b           sbc  a,e
4379: 98           sbc  a,b
437a: 99           sbc  a,c
437b: 9c           sbc  a,h
437c: 9d           sbc  a,l
437d: c9           ret
437e: 9a           sbc  a,d
437f: 9b           sbc  a,e
4380: 9e           sbc  a,(hl)
4381: 9f           sbc  a,a
4382: 9c           sbc  a,h
4383: 9d           sbc  a,l
4384: 9a           sbc  a,d
4385: 9b           sbc  a,e
4386: 98           sbc  a,b
4387: 99           sbc  a,c
4388: 9c           sbc  a,h
4389: 9d           sbc  a,l
438a: 9e           sbc  a,(hl)
438b: 9f           sbc  a,a
438c: 9a           sbc  a,d
438d: 9b           sbc  a,e
438e: 9e           sbc  a,(hl)
438f: 9f           sbc  a,a
4390: 9a           sbc  a,d
4391: 9b           sbc  a,e
4392: 9e           sbc  a,(hl)
4393: 9f           sbc  a,a
4394: 9a           sbc  a,d
4395: 9b           sbc  a,e
4396: 98           sbc  a,b
4397: 99           sbc  a,c
4398: 9a           sbc  a,d
4399: 9b           sbc  a,e
439a: 9e           sbc  a,(hl)
439b: 9f           sbc  a,a
439c: e8           ret  pe
439d: f0           ret  p
439e: f1           pop  af
439f: f2 f3 f4     jp   p,$F4F3
43a2: f5           push af
43a3: f6 f7        or   $F7
43a5: f0           ret  p
43a6: f1           pop  af
43a7: f2 f3 f4     jp   p,$F4F3
43aa: f5           push af
43ab: f6 f7        or   $F7
43ad: f0           ret  p
43ae: f1           pop  af
43af: f2 f3 f4     jp   p,$F4F3
43b2: f5           push af
43b3: f6 f7        or   $F7
43b5: f0           ret  p
43b6: f1           pop  af
43b7: f2 f3 f4     jp   p,$F4F3
43ba: f5           push af
43bb: c9           ret
43bc: 8c           adc  a,h
43bd: 8d           adc  a,l
43be: ba           cp   d
43bf: 89           adc  a,c
43c0: 8c           adc  a,h
43c1: 8d           adc  a,l
43c2: ba           cp   d
43c3: 89           adc  a,c
43c4: 8c           adc  a,h
43c5: 8d           adc  a,l
43c6: ba           cp   d
43c7: 89           adc  a,c
43c8: 8c           adc  a,h
43c9: 8d           adc  a,l
43ca: ba           cp   d
43cb: 89           adc  a,c
43cc: 8c           adc  a,h
43cd: 8d           adc  a,l
43ce: ba           cp   d
43cf: 89           adc  a,c
43d0: 8c           adc  a,h
43d1: 8d           adc  a,l
43d2: ba           cp   d
43d3: 89           adc  a,c
43d4: 8c           adc  a,h
43d5: 8d           adc  a,l
43d6: ba           cp   d
43d7: 89           adc  a,c
43d8: 8c           adc  a,h
43d9: 8d           adc  a,l
43da: c9           ret
43db: 8e           adc  a,(hl)
43dc: 8f           adc  a,a
43dd: 8a           adc  a,d
43de: 8b           adc  a,e
43df: 8e           adc  a,(hl)
43e0: 8f           adc  a,a
43e1: 8a           adc  a,d
43e2: 8b           adc  a,e
43e3: 8e           adc  a,(hl)
43e4: 8f           adc  a,a
43e5: 8a           adc  a,d
43e6: 8b           adc  a,e
43e7: 8e           adc  a,(hl)
43e8: 8f           adc  a,a
43e9: 8a           adc  a,d
43ea: 8b           adc  a,e
43eb: 8e           adc  a,(hl)
43ec: 8f           adc  a,a
43ed: 8a           adc  a,d
43ee: 8b           adc  a,e
43ef: 8e           adc  a,(hl)
43f0: 8f           adc  a,a
43f1: 8a           adc  a,d
43f2: 8b           adc  a,e
43f3: 8e           adc  a,(hl)
43f4: 8f           adc  a,a
43f5: 8a           adc  a,d
43f6: 8b           adc  a,e
43f7: 8e           adc  a,(hl)
43f8: 8f           adc  a,a
43f9: b8           cp   b
43fa: 0a           ld   a,(bc)
43fb: 10 11        djnz $440E
43fd: 12           ld   (de),a
43fe: 13           inc  de
43ff: 1a           ld   a,(de)
4400: 0a           ld   a,(bc)
4401: 1b           dec  de
4402: 1c           inc  e
4403: 0a           ld   a,(bc)
4404: 0a           ld   a,(bc)
4405: 23           inc  hl
4406: 24           inc  h
4407: 27           daa
4408: 28 0a        jr   z,$4414
440a: 0a           ld   a,(bc)
440b: 0a           ld   a,(bc)
440c: 2b           dec  hl
440d: 27           daa
440e: 28 31        jr   z,$4441
4410: 34           inc  (hl)
4411: 35           dec  (hl)
4412: 36 27        ld   (hl),$27
4414: 28 39        jr   z,$444F
4416: 3a 3d b9     ld   a,($B93D)
4419: d0           ret  nc
441a: ff           rst  $38
441b: d3 ff        out  ($FF),a
441d: ff           rst  $38
441e: ff           rst  $38
441f: ff           rst  $38
4420: ff           rst  $38
4421: d7           rst  $10
4422: d8           ret  c
4423: db dc        in   a,($DC)
4425: dd           db   $dd
4426: de e0        sbc  a,$E0
4428: ff           rst  $38
4429: ff           rst  $38
442a: e7           rst  $20
442b: e8           ret  pe
442c: eb           ex   de,hl
442d: ec ff f0     call pe,$F0FF
4430: f1           pop  af
4431: f2 f5 f6     jp   p,$F6F5
4434: ff           rst  $38
4435: ff           rst  $38
4436: f9           ld   sp,hl
4437: ab           xor  e
4438: 30 31        jr   nc,$446B
443a: 34           inc  (hl)
443b: 35           dec  (hl)
443c: 38 39        jr   c,$4477
443e: f8           ret  m
443f: f9           ld   sp,hl
4440: 00           nop
4441: 01 04 05     ld   bc,$0504
4444: 58           ld   e,b
4445: 59           ld   e,c
4446: f0           ret  p
4447: f0           ret  p
4448: f0           ret  p
4449: f0           ret  p
444a: 14           inc  d
444b: 15           dec  d
444c: 18 19        jr   $4467
444e: 1c           inc  e
444f: 1d           dec  e
4450: 20 21        jr   nz,$4473
4452: 24           inc  h
4453: 25           dec  h
4454: 28 29        jr   z,$447F
4456: ab           xor  e
4457: 32 33 36     ld   ($3633),a
445a: 37           scf
445b: 3a 3b fa     ld   a,($FA3B)
445e: fb           ei
445f: 02           ld   (bc),a
4460: 03           inc  bc
4461: 06 07        ld   b,$07
4463: 5a           ld   e,d
4464: 5b           ld   e,e
4465: f0           ret  p
4466: f0           ret  p
4467: f0           ret  p
4468: f0           ret  p
4469: 16 17        ld   d,$17
446b: 1a           ld   a,(de)
446c: 1b           dec  de
446d: 1e 1f        ld   e,$1F
446f: 22 23 26     ld   ($2623),hl
4472: 27           daa
4473: 2a 2b ab     ld   hl,($AB2B)
4476: 2c           inc  l
4477: 2d           dec  l
4478: 30 31        jr   nc,$44AB
447a: 34           inc  (hl)
447b: 35           dec  (hl)
447c: 38 39        jr   c,$44B7
447e: f8           ret  m
447f: f9           ld   sp,hl
4480: 00           nop
4481: 01 5c 5d     ld   bc,$5D5C
4484: f0           ret  p
4485: f0           ret  p
4486: f0           ret  p
4487: f0           ret  p
4488: 10 11        djnz $449B
448a: 14           inc  d
448b: 15           dec  d
448c: 18 19        jr   $44A7
448e: 1c           inc  e
448f: 1d           dec  e
4490: 20 21        jr   nz,$44B3
4492: 24           inc  h
4493: 25           dec  h
4494: ab           xor  e
4495: 2e 2f        ld   l,$2F
4497: 32 33 36     ld   ($3633),a
449a: 37           scf
449b: 3a 3b fa     ld   a,($FA3B)
449e: fb           ei
449f: 02           ld   (bc),a
44a0: 03           inc  bc
44a1: 5e           ld   e,(hl)
44a2: 5f           ld   e,a
44a3: f0           ret  p
44a4: f0           ret  p
44a5: f0           ret  p
44a6: f0           ret  p
44a7: 12           ld   (de),a
44a8: 13           inc  de
44a9: 16 17        ld   d,$17
44ab: 1a           ld   a,(de)
44ac: 1b           dec  de
44ad: 1e 1f        ld   e,$1F
44af: 22 23 26     ld   ($2623),hl
44b2: 27           daa
44b3: de dc        sbc  a,$DC
44b5: dd           db   $dd
44b6: de df        sbc  a,$DF
44b8: dc dd de     call c,$DEDD
44bb: df           rst  $18
44bc: dc dd de     call c,$DEDD
44bf: df           rst  $18
44c0: dc dd de     call c,$DEDD
44c3: df           rst  $18
44c4: dc dd de     call c,$DEDD
44c7: df           rst  $18
44c8: dc dd de     call c,$DEDD
44cb: df           rst  $18
44cc: dc dd de     call c,$DEDD
44cf: df           rst  $18
44d0: dc dd 88     call c,$88DD
44d3: aa           xor  d
44d4: ab           xor  e
44d5: aa           xor  d
44d6: ab           xor  e
44d7: aa           xor  d
44d8: ab           xor  e
44d9: aa           xor  d
44da: ab           xor  e
44db: b4           or   h
44dc: b5           or   l
44dd: aa           xor  d
44de: ab           xor  e
44df: aa           xor  d
44e0: ab           xor  e
44e1: aa           xor  d
44e2: ab           xor  e
44e3: aa           xor  d
44e4: ab           xor  e
44e5: aa           xor  d
44e6: ab           xor  e
44e7: aa           xor  d
44e8: ab           xor  e
44e9: aa           xor  d
44ea: ab           xor  e
44eb: aa           xor  d
44ec: ab           xor  e
44ed: aa           xor  d
44ee: ab           xor  e
44ef: b4           or   h
44f0: b5           or   l
44f1: 88           adc  a,b
44f2: aa           xor  d
44f3: ab           xor  e
44f4: aa           xor  d
44f5: ab           xor  e
44f6: aa           xor  d
44f7: ab           xor  e
44f8: aa           xor  d
44f9: ab           xor  e
44fa: b6           or   (hl)
44fb: b7           or   a
44fc: aa           xor  d
44fd: ab           xor  e
44fe: aa           xor  d
44ff: ab           xor  e
4500: aa           xor  d
4501: ab           xor  e
4502: aa           xor  d
4503: ab           xor  e
4504: aa           xor  d
4505: ab           xor  e
4506: aa           xor  d
4507: ab           xor  e
4508: aa           xor  d
4509: ab           xor  e
450a: aa           xor  d
450b: ab           xor  e
450c: aa           xor  d
450d: ab           xor  e
450e: b6           or   (hl)
450f: b7           or   a
4510: cd 43 43     call $4343
4513: 43           ld   b,e
4514: 43           ld   b,e
4515: 43           ld   b,e
4516: 43           ld   b,e
4517: 43           ld   b,e
4518: 43           ld   b,e
4519: 43           ld   b,e
451a: 43           ld   b,e
451b: 43           ld   b,e
451c: 43           ld   b,e
451d: 43           ld   b,e
451e: 43           ld   b,e
451f: 43           ld   b,e
4520: 43           ld   b,e
4521: 43           ld   b,e
4522: 43           ld   b,e
4523: 43           ld   b,e
4524: 43           ld   b,e
4525: 43           ld   b,e
4526: 43           ld   b,e
4527: 43           ld   b,e
4528: 43           ld   b,e
4529: 43           ld   b,e
452a: 43           ld   b,e
452b: 43           ld   b,e
452c: 43           ld   b,e
452d: 43           ld   b,e
452e: 43           ld   b,e
452f: cd 44 44     call $4444
4532: 44           ld   b,h
4533: 44           ld   b,h
4534: 44           ld   b,h
4535: 44           ld   b,h
4536: 44           ld   b,h
4537: 44           ld   b,h
4538: 44           ld   b,h
4539: 44           ld   b,h
453a: 44           ld   b,h
453b: 44           ld   b,h
453c: 44           ld   b,h
453d: 44           ld   b,h
453e: 44           ld   b,h
453f: 44           ld   b,h
4540: 44           ld   b,h
4541: 44           ld   b,h
4542: 44           ld   b,h
4543: 44           ld   b,h
4544: 44           ld   b,h
4545: 44           ld   b,h
4546: 44           ld   b,h
4547: 44           ld   b,h
4548: 44           ld   b,h
4549: 44           ld   b,h
454a: 44           ld   b,h
454b: 44           ld   b,h
454c: 44           ld   b,h
454d: 44           ld   b,h
454e: 1e fb        ld   e,$FB
4550: fb           ei
4551: fb           ei
4552: fb           ei
4553: fb           ei
4554: fb           ei
4555: fb           ei
4556: fb           ei
4557: fb           ei
4558: fb           ei
4559: fb           ei
455a: fb           ei
455b: fb           ei
455c: 17           rla
455d: 17           rla
455e: 17           rla
455f: 17           rla
4560: 17           rla
4561: 17           rla
4562: 17           rla
4563: 17           rla
4564: 17           rla
4565: 17           rla
4566: 16 16        ld   d,$16
4568: 16 16        ld   d,$16
456a: 16 16        ld   d,$16
456c: 16 18        ld   d,$18
456e: 00           nop
456f: 00           nop
4570: 00           nop
4571: 00           nop
4572: 00           nop
4573: 00           nop
4574: 00           nop
4575: 00           nop
4576: 00           nop
4577: 00           nop
4578: 00           nop
4579: 00           nop
457a: 00           nop
457b: 00           nop
457c: 00           nop
457d: 00           nop
457e: 00           nop
457f: 00           nop
4580: 00           nop
4581: 00           nop
4582: 00           nop
4583: 00           nop
4584: 00           nop
4585: 04           inc  b
4586: 04           inc  b
4587: 04           inc  b
4588: 04           inc  b
4589: 04           inc  b
458a: 04           inc  b
458b: 04           inc  b
458c: ef           rst  $28
458d: 64           ld   h,h
458e: 64           ld   h,h
458f: 64           ld   h,h
4590: 64           ld   h,h
4591: 64           ld   h,h
4592: 64           ld   h,h
4593: 64           ld   h,h
4594: 64           ld   h,h
4595: 64           ld   h,h
4596: 64           ld   h,h
4597: 64           ld   h,h
4598: 64           ld   h,h
4599: 64           ld   h,h
459a: 64           ld   h,h
459b: fb           ei
459c: ef           rst  $28
459d: ef           rst  $28
459e: ef           rst  $28
459f: ef           rst  $28
45a0: ef           rst  $28
45a1: fc ef ef     call m,$EFEF
45a4: ef           rst  $28
45a5: ef           rst  $28
45a6: ef           rst  $28
45a7: fd 64        ld   iyh,iyh
45a9: 64           ld   h,h
45aa: 64           ld   h,h
45ab: ef           rst  $28
45ac: 64           ld   h,h
45ad: 64           ld   h,h
45ae: 64           ld   h,h
45af: 64           ld   h,h
45b0: 64           ld   h,h
45b1: 64           ld   h,h
45b2: 64           ld   h,h
45b3: 64           ld   h,h
45b4: 64           ld   h,h
45b5: 64           ld   h,h
45b6: 64           ld   h,h
45b7: 64           ld   h,h
45b8: 64           ld   h,h
45b9: 64           ld   h,h
45ba: fe ee        cp   $EE
45bc: ee ee        xor  $EE
45be: ee ee        xor  $EE
45c0: ea ee ee     jp   pe,$EEEE
45c3: ee ee        xor  $EE
45c5: ee ff        xor  $FF
45c7: 64           ld   h,h
45c8: 64           ld   h,h
45c9: 64           ld   h,h
45ca: 88           adc  a,b
45cb: aa           xor  d
45cc: ab           xor  e
45cd: aa           xor  d
45ce: ab           xor  e
45cf: aa           xor  d
45d0: ab           xor  e
45d1: aa           xor  d
45d2: ab           xor  e
45d3: b0           or   b
45d4: b1           or   c
45d5: ac           xor  h
45d6: ad           xor  l
45d7: ac           xor  h
45d8: ad           xor  l
45d9: ac           xor  h
45da: ad           xor  l
45db: ac           xor  h
45dc: ad           xor  l
45dd: ac           xor  h
45de: ad           xor  l
45df: ac           xor  h
45e0: ad           xor  l
45e1: ac           xor  h
45e2: ad           xor  l
45e3: ac           xor  h
45e4: ad           xor  l
45e5: ac           xor  h
45e6: ad           xor  l
45e7: b8           cp   b
45e8: b9           cp   c
45e9: 88           adc  a,b
45ea: aa           xor  d
45eb: ab           xor  e
45ec: aa           xor  d
45ed: ab           xor  e
45ee: aa           xor  d
45ef: ab           xor  e
45f0: aa           xor  d
45f1: ab           xor  e
45f2: b2           or   d
45f3: b3           or   e
45f4: ae           xor  (hl)
45f5: af           xor  a
45f6: ae           xor  (hl)
45f7: af           xor  a
45f8: ae           xor  (hl)
45f9: af           xor  a
45fa: ae           xor  (hl)
45fb: af           xor  a
45fc: ae           xor  (hl)
45fd: af           xor  a
45fe: ae           xor  (hl)
45ff: af           xor  a
4600: ae           xor  (hl)
4601: af           xor  a
4602: ae           xor  (hl)
4603: af           xor  a
4604: ae           xor  (hl)
4605: af           xor  a
4606: ba           cp   d
4607: bb           cp   e
4608: 88           adc  a,b
4609: aa           xor  d
460a: ab           xor  e
460b: aa           xor  d
460c: ab           xor  e
460d: aa           xor  d
460e: ab           xor  e
460f: aa           xor  d
4610: ab           xor  e
4611: bc           cp   h
4612: bd           cp   l
4613: ac           xor  h
4614: ad           xor  l
4615: ac           xor  h
4616: ad           xor  l
4617: ac           xor  h
4618: ad           xor  l
4619: ac           xor  h
461a: ad           xor  l
461b: ac           xor  h
461c: ad           xor  l
461d: ac           xor  h
461e: ad           xor  l
461f: ac           xor  h
4620: ad           xor  l
4621: ac           xor  h
4622: ad           xor  l
4623: ac           xor  h
4624: ad           xor  l
4625: c0           ret  nz
4626: c1           pop  bc
4627: 88           adc  a,b
4628: aa           xor  d
4629: ab           xor  e
462a: aa           xor  d
462b: ab           xor  e
462c: aa           xor  d
462d: ab           xor  e
462e: aa           xor  d
462f: ab           xor  e
4630: be           cp   (hl)
4631: bf           cp   a
4632: ae           xor  (hl)
4633: af           xor  a
4634: ae           xor  (hl)
4635: af           xor  a
4636: ae           xor  (hl)
4637: af           xor  a
4638: ae           xor  (hl)
4639: af           xor  a
463a: ae           xor  (hl)
463b: af           xor  a
463c: ae           xor  (hl)
463d: af           xor  a
463e: ae           xor  (hl)
463f: af           xor  a
4640: ae           xor  (hl)
4641: af           xor  a
4642: ae           xor  (hl)
4643: af           xor  a
4644: c2 c3 ae     jp   nz,$AEC3
4647: 17           rla
4648: 17           rla
4649: 17           rla
464a: 7c           ld   a,h
464b: 7d           ld   a,l
464c: 7a           ld   a,d
464d: 7b           ld   a,e
464e: 17           rla
464f: 17           rla
4650: 17           rla
4651: 17           rla
4652: 17           rla
4653: 17           rla
4654: 17           rla
4655: 17           rla
4656: 17           rla
4657: 17           rla
4658: 17           rla
4659: 17           rla
465a: 17           rla
465b: 17           rla
465c: 17           rla
465d: 17           rla
465e: 17           rla
465f: 17           rla
4660: 17           rla
4661: 17           rla
4662: 17           rla
4663: 17           rla
4664: 17           rla
4665: ae           xor  (hl)
4666: 17           rla
4667: 17           rla
4668: 7e           ld   a,(hl)
4669: 1e 1e        ld   e,$1E
466b: 2a 2b 77     ld   hl,($772B)
466e: 17           rla
466f: 17           rla
4670: 17           rla
4671: 17           rla
4672: 17           rla
4673: 17           rla
4674: 17           rla
4675: 17           rla
4676: 17           rla
4677: 17           rla
4678: 17           rla
4679: 17           rla
467a: 17           rla
467b: 17           rla
467c: 17           rla
467d: 17           rla
467e: 17           rla
467f: 17           rla
4680: 17           rla
4681: 17           rla
4682: 17           rla
4683: 17           rla
4684: ae           xor  (hl)
4685: 17           rla
4686: 7f           ld   a,a
4687: 21 24 25     ld   hl,$2524
468a: 30 31        jr   nc,$46BD
468c: 34           inc  (hl)
468d: 76           halt
468e: 17           rla
468f: 17           rla
4690: 17           rla
4691: 17           rla
4692: 17           rla
4693: 17           rla
4694: 17           rla
4695: 17           rla
4696: 17           rla
4697: 17           rla
4698: 17           rla
4699: 17           rla
469a: 17           rla
469b: 17           rla
469c: 17           rla
469d: 17           rla
469e: 17           rla
469f: 17           rla
46a0: 17           rla
46a1: 17           rla
46a2: 17           rla
46a3: ae           xor  (hl)
46a4: 17           rla
46a5: 80           add  a,b
46a6: 23           inc  hl
46a7: 26 27        ld   h,$27
46a9: 32 33 36     ld   ($3633),a
46ac: 78           ld   a,b
46ad: 79           ld   a,c
46ae: 17           rla
46af: 17           rla
46b0: 17           rla
46b1: 17           rla
46b2: 17           rla
46b3: 17           rla
46b4: 17           rla
46b5: 17           rla
46b6: 17           rla
46b7: 17           rla
46b8: 17           rla
46b9: 17           rla
46ba: 17           rla
46bb: 17           rla
46bc: 17           rla
46bd: 17           rla
46be: 17           rla
46bf: 17           rla
46c0: 17           rla
46c1: 17           rla
46c2: ae           xor  (hl)
46c3: 17           rla
46c4: 68           ld   l,b
46c5: 19           add  hl,de
46c6: 1c           inc  e
46c7: 1d           dec  e
46c8: 28 29        jr   z,$46F3
46ca: 2c           inc  l
46cb: 6c           ld   l,h
46cc: 6d           ld   l,l
46cd: 17           rla
46ce: 17           rla
46cf: 17           rla
46d0: 17           rla
46d1: 17           rla
46d2: 17           rla
46d3: 17           rla
46d4: 17           rla
46d5: 17           rla
46d6: 17           rla
46d7: 17           rla
46d8: 17           rla
46d9: 17           rla
46da: 17           rla
46db: 17           rla
46dc: 17           rla
46dd: 17           rla
46de: 17           rla
46df: 17           rla
46e0: 17           rla
46e1: ae           xor  (hl)
46e2: 17           rla
46e3: 69           ld   l,c
46e4: 1b           dec  de
46e5: 1e 1f        ld   e,$1F
46e7: 2a 2b 2e     ld   hl,($2E2B)
46ea: 6e           ld   l,(hl)
46eb: 6f           ld   l,a
46ec: 17           rla
46ed: 17           rla
46ee: 17           rla
46ef: 17           rla
46f0: 17           rla
46f1: 17           rla
46f2: 17           rla
46f3: 17           rla
46f4: 17           rla
46f5: 17           rla
46f6: 17           rla
46f7: 17           rla
46f8: 17           rla
46f9: 17           rla
46fa: 17           rla
46fb: 17           rla
46fc: 17           rla
46fd: 17           rla
46fe: 17           rla
46ff: 17           rla
4700: ae           xor  (hl)
4701: 17           rla
4702: 17           rla
4703: 6a           ld   l,d
4704: 24           inc  h
4705: 25           dec  h
4706: 30 31        jr   nc,$4739
4708: 70           ld   (hl),b
4709: 71           ld   (hl),c
470a: 17           rla
470b: 17           rla
470c: 17           rla
470d: 17           rla
470e: 17           rla
470f: 17           rla
4710: 17           rla
4711: 17           rla
4712: 17           rla
4713: 17           rla
4714: 17           rla
4715: 17           rla
4716: 17           rla
4717: 17           rla
4718: 17           rla
4719: 17           rla
471a: 17           rla
471b: 17           rla
471c: 17           rla
471d: 17           rla
471e: 17           rla
471f: ae           xor  (hl)
4720: 17           rla
4721: 17           rla
4722: 17           rla
4723: 6b           ld   l,e
4724: 74           ld   (hl),h
4725: 75           ld   (hl),l
4726: 72           ld   (hl),d
4727: 73           ld   (hl),e
4728: 17           rla
4729: 17           rla
472a: 17           rla
472b: 17           rla
472c: 17           rla
472d: 17           rla
472e: 17           rla
472f: 17           rla
4730: 17           rla
4731: 17           rla
4732: 17           rla
4733: 17           rla
4734: 17           rla
4735: 17           rla
4736: 17           rla
4737: 17           rla
4738: 17           rla
4739: 17           rla
473a: 17           rla
473b: 17           rla
473c: 17           rla
473d: 17           rla
473e: 7e           ld   a,(hl)
473f: 87           add  a,a
4740: b2           or   d
4741: 87           add  a,a
4742: 13           inc  de
4743: 88           adc  a,b
4744: 84           add  a,h
4745: 88           adc  a,b
4746: 99           sbc  a,c
4747: 88           adc  a,b
4748: ae           xor  (hl)
4749: 88           adc  a,b
474a: c3 88 c8     jp   $C888
474d: 88           adc  a,b
474e: dd           db   $dd
474f: 88           adc  a,b
4750: 2a 89 2f     ld   hl,($2F89)
4753: 89           adc  a,c
4754: 6c           ld   l,h
4755: 89           adc  a,c
4756: 85           add  a,l
4757: 89           adc  a,c
4758: 86           add  a,(hl)
4759: 89           adc  a,c
475a: a3           and  e
475b: 89           adc  a,c
475c: b4           or   h
475d: 89           adc  a,c
475e: d1           pop  de
475f: 89           adc  a,c
4760: 16 8a        ld   d,$8A
4762: 4f           ld   c,a
4763: 8a           adc  a,d
4764: 8c           adc  a,h
4765: 8a           adc  a,d
4766: bd           cp   l
4767: 8a           adc  a,d
4768: de 8a        sbc  a,$8A
476a: 0b           dec  bc
476b: 8b           adc  a,e
476c: 38 8b        jr   c,$46F9
476e: 59           ld   e,c
476f: 8b           adc  a,e
4770: 9a           sbc  a,d
4771: 8b           adc  a,e
4772: df           rst  $18
4773: 8b           adc  a,e
4774: 14           inc  d
4775: 8c           adc  a,h
4776: 29           add  hl,hl
4777: 8c           adc  a,h
4778: 5e           ld   e,(hl)
4779: 8c           adc  a,h
477a: 6b           ld   l,e
477b: 8c           adc  a,h
477c: 98           sbc  a,b
477d: 8c           adc  a,h
477e: 00           nop
477f: 11 61 a7     ld   de,$A761
4782: 0a           ld   a,(bc)
4783: 0c           inc  c
4784: 23           inc  hl
4785: a7           and  a
4786: 0b           dec  bc
4787: 0c           inc  c
4788: 81           add  a,c
4789: a6           and  (hl)
478a: 0d           dec  c
478b: 12           ld   (de),a
478c: 7d           ld   a,l
478d: 93           sub  e
478e: 0f           rrca
478f: 0c           inc  c
4790: 81           add  a,c
4791: a6           and  (hl)
4792: 14           inc  d
4793: 1a           ld   a,(de)
4794: 31 a7 15     ld   sp,$15A7
4797: 19           add  hl,de
4798: 81           add  a,c
4799: a6           and  (hl)
479a: 19           add  hl,de
479b: 19           add  hl,de
479c: 81           add  a,c
479d: a6           and  (hl)
479e: 21 19 b3     ld   hl,$B319
47a1: a6           and  (hl)
47a2: 22 11 c5     ld   ($C511),hl
47a5: a5           and  l
47a6: 23           inc  hl
47a7: 0b           dec  bc
47a8: 81           add  a,c
47a9: a6           and  (hl)
47aa: 27           daa
47ab: 0b           dec  bc
47ac: 81           add  a,c
47ad: a6           and  (hl)
47ae: 2f           cpl
47af: 19           add  hl,de
47b0: b3           or   e
47b1: a6           and  (hl)
47b2: 09           add  hl,bc
47b3: 02           ld   (bc),a
47b4: 5b           ld   e,e
47b5: 95           sub  l
47b6: 0a           ld   a,(bc)
47b7: 11 67 94     ld   de,$9467
47ba: 0b           dec  bc
47bb: 1a           ld   a,(de)
47bc: 73           ld   (hl),e
47bd: 91           sub  c
47be: 0d           dec  c
47bf: 17           rla
47c0: 51           ld   d,c
47c1: 95           sub  l
47c2: 0e 00        ld   c,$00
47c4: 51           ld   d,c
47c5: 95           sub  l
47c6: 18 0d        jr   $47D5
47c8: 3b           dec  sp
47c9: a7           and  a
47ca: 1e 07        ld   e,$07
47cc: a5           and  l
47cd: 91           sub  c
47ce: 1f           rra
47cf: 03           inc  bc
47d0: 73           ld   (hl),e
47d1: 91           sub  c
47d2: 21 1b a5     ld   hl,$A51B
47d5: 91           sub  c
47d6: 22 17 73     ld   ($7317),hl
47d9: 91           sub  c
47da: 26 01        ld   h,$01
47dc: 9f           sbc  a,a
47dd: 98           sbc  a,b
47de: 28 01        jr   z,$47E1
47e0: 39           add  hl,sp
47e1: 98           sbc  a,b
47e2: 2a 0b 51     ld   hl,($510B)
47e5: 95           sub  l
47e6: 2b           dec  hl
47e7: 18 a5        jr   $478E
47e9: 91           sub  c
47ea: 2c           inc  l
47eb: 14           inc  d
47ec: 73           ld   (hl),e
47ed: 91           sub  c
47ee: 2d           dec  l
47ef: 01 39 98     ld   bc,$9839
47f2: 2e 0b        ld   l,$0B
47f4: 51           ld   d,c
47f5: 95           sub  l
47f6: 32 01 39     ld   ($3901),a
47f9: 98           sbc  a,b
47fa: 33           inc  sp
47fb: 0b           dec  bc
47fc: 51           ld   d,c
47fd: 95           sub  l
47fe: 35           dec  (hl)
47ff: 1b           dec  de
4800: 51           ld   d,c
4801: 95           sub  l
4802: 36 16        ld   (hl),$16
4804: 51           ld   d,c
4805: 95           sub  l
4806: 37           scf
4807: 0d           dec  c
4808: bb           cp   e
4809: 91           sub  c
480a: 38 09        jr   c,$4815
480c: 73           ld   (hl),e
480d: 91           sub  c
480e: 39           add  hl,sp
480f: 15           dec  d
4810: cd 93 ff     call $FF93
4813: 00           nop
4814: 15           dec  d
4815: 2d           dec  l
4816: 92           sub  d
4817: 01 05 a5     ld   bc,$A505
481a: 91           sub  c
481b: 02           ld   (bc),a
481c: 01 73 91     ld   bc,$9173
481f: 04           inc  b
4820: 13           inc  de
4821: 4d           ld   c,l
4822: 94           sub  h
4823: 06 0a        ld   b,$0A
4825: 51           ld   d,c
4826: 95           sub  l
4827: 07           rlca
4828: 15           dec  d
4829: d1           pop  de
482a: 91           sub  c
482b: 08           ex   af,af'
482c: 02           ld   (bc),a
482d: 67           ld   h,a
482e: 94           sub  h
482f: 09           add  hl,bc
4830: 08           ex   af,af'
4831: b1           or   c
4832: 94           sub  h
4833: 0b           dec  bc
4834: 13           inc  de
4835: 51           ld   d,c
4836: 95           sub  l
4837: 0c           inc  c
4838: 1b           dec  de
4839: 51           ld   d,c
483a: 95           sub  l
483b: 0d           dec  c
483c: 16 51        ld   d,$51
483e: 95           sub  l
483f: 14           inc  d
4840: 06 d7        ld   b,$D7
4842: 94           sub  h
4843: 15           dec  d
4844: 15           dec  d
4845: bb           cp   e
4846: 96           sub  (hl)
4847: 17           rla
4848: 00           nop
4849: 51           ld   d,c
484a: 95           sub  l
484b: 19           add  hl,de
484c: 15           dec  d
484d: 41           ld   b,c
484e: 96           sub  (hl)
484f: 1a           ld   a,(de)
4850: 13           inc  de
4851: 5b           ld   e,e
4852: 93           sub  e
4853: 1b           dec  de
4854: 00           nop
4855: 51           ld   d,c
4856: 95           sub  l
4857: 1e 00        ld   e,$00
4859: 51           ld   d,c
485a: 95           sub  l
485b: 20 17        jr   nz,$4874
485d: 5b           ld   e,e
485e: 95           sub  l
485f: 23           inc  hl
4860: 12           ld   (de),a
4861: a5           and  l
4862: 95           sub  l
4863: 2d           dec  l
4864: 05           dec  b
4865: 51           ld   d,c
4866: 95           sub  l
4867: 2f           cpl
4868: 00           nop
4869: 67           ld   h,a
486a: 94           sub  h
486b: 30 06        jr   nc,$4873
486d: b1           or   c
486e: 95           sub  l
486f: 31 0f 13     ld   sp,$130F
4872: 93           sub  e
4873: 35           dec  (hl)
4874: 0d           dec  c
4875: 5b           ld   e,e
4876: 93           sub  e
4877: 36 0f        ld   (hl),$0F
4879: ad           xor  l
487a: 92           sub  d
487b: 39           add  hl,sp
487c: 07           rlca
487d: bb           cp   e
487e: 91           sub  c
487f: 3a 03 73     ld   a,($7303)
4882: 91           sub  c
4883: ff           rst  $38
4884: 0f           rrca
4885: 03           inc  bc
4886: bf           cp   a
4887: 95           sub  l
4888: 2b           dec  hl
4889: 04           inc  b
488a: 13           inc  de
488b: 8d           adc  a,l
488c: 2e 03        ld   l,$03
488e: 0f           rrca
488f: 8d           adc  a,l
4890: 2f           cpl
4891: 01 ad 8c     ld   bc,$8CAD
4894: 38 1b        jr   c,$48B1
4896: d5           push de
4897: 98           sbc  a,b
4898: ff           rst  $38
4899: 00           nop
489a: 1b           dec  de
489b: d5           push de
489c: 98           sbc  a,b
489d: 0b           dec  bc
489e: 1b           dec  de
489f: d5           push de
48a0: 98           sbc  a,b
48a1: 18 1b        jr   $48BE
48a3: d5           push de
48a4: 98           sbc  a,b
48a5: 20 1b        jr   nz,$48C2
48a7: d5           push de
48a8: 98           sbc  a,b
48a9: 2b           dec  hl
48aa: 15           dec  d
48ab: 49           ld   c,c
48ac: 9c           sbc  a,h
48ad: ff           rst  $38
48ae: 0b           dec  bc
48af: 0c           inc  c
48b0: ff           rst  $38
48b1: 97           sub  a
48b2: 0c           inc  c
48b3: 00           nop
48b4: e5           push hl
48b5: 97           sub  a
48b6: 16 00        ld   d,$00
48b8: b3           or   e
48b9: 97           sub  a
48ba: 18 03        jr   $48BF
48bc: 6b           ld   l,e
48bd: 97           sub  a
48be: 1f           rra
48bf: 03           inc  bc
48c0: 4b           ld   c,e
48c1: 97           sub  a
48c2: ff           rst  $38
48c3: 0e 00        ld   c,$00
48c5: ef           rst  $28
48c6: 8d           adc  a,l
48c7: ff           rst  $38
48c8: 06 06        ld   b,$06
48ca: 63           ld   h,e
48cb: a0           and  b
48cc: 2a 09 3b     ld   hl,($3B09)
48cf: 9b           sbc  a,e
48d0: 2d           dec  l
48d1: 16 a5        ld   d,$A5
48d3: 9b           sbc  a,e
48d4: 2e 09        ld   l,$09
48d6: d1           pop  de
48d7: 9a           sbc  a,d
48d8: 32 09 81     ld   ($8109),a
48db: 9a           sbc  a,d
48dc: ff           rst  $38
48dd: 0b           dec  bc
48de: 0c           inc  c
48df: 39           add  hl,sp
48e0: 8e           adc  a,(hl)
48e1: 11 14 ab     ld   de,$AB14
48e4: 8e           adc  a,(hl)
48e5: 12           ld   (de),a
48e6: 0b           dec  bc
48e7: af           xor  a
48e8: 8e           adc  a,(hl)
48e9: 17           rla
48ea: 0a           ld   a,(bc)
48eb: 15           dec  d
48ec: 8f           adc  a,a
48ed: 1c           inc  e
48ee: 0a           ld   a,(bc)
48ef: 85           add  a,l
48f0: 8f           adc  a,a
48f1: 21 0a f5     ld   hl,$F50A
48f4: 8f           adc  a,a
48f5: 26 0a        ld   h,$0A
48f7: 65           ld   h,l
48f8: 90           sub  b
48f9: 29           add  hl,hl
48fa: 0a           ld   a,(bc)
48fb: a9           xor  c
48fc: 90           sub  b
48fd: 2a 0a a9     ld   hl,($A90A)
4900: 90           sub  b
4901: 2b           dec  hl
4902: 0a           ld   a,(bc)
4903: c1           pop  bc
4904: 90           sub  b
4905: 2c           inc  l
4906: 0a           ld   a,(bc)
4907: a9           xor  c
4908: 90           sub  b
4909: 2d           dec  l
490a: 0a           ld   a,(bc)
490b: a9           xor  c
490c: 90           sub  b
490d: 2e 0a        ld   l,$0A
490f: d9           exx
4910: 90           sub  b
4911: 30 0a        jr   nc,$491D
4913: a9           xor  c
4914: 90           sub  b
4915: 31 0a c1     ld   sp,$C10A
4918: 90           sub  b
4919: 32 0a a9     ld   ($A90A),a
491c: 90           sub  b
491d: 33           inc  sp
491e: 0a           ld   a,(bc)
491f: a9           xor  c
4920: 90           sub  b
4921: 34           inc  (hl)
4922: 0a           ld   a,(bc)
4923: 07           rlca
4924: 91           sub  c
4925: 38 0d        jr   c,$4934
4927: 61           ld   h,c
4928: 91           sub  c
4929: ff           rst  $38
492a: 22 00 49     ld   ($4900),hl
492d: 9c           sbc  a,h
492e: ff           rst  $38
492f: 0a           ld   a,(bc)
4930: 0b           dec  bc
4931: 9b           sbc  a,e
4932: 9c           sbc  a,h
4933: 0b           dec  bc
4934: 12           ld   (de),a
4935: 9b           sbc  a,e
4936: 9c           sbc  a,h
4937: 0c           inc  c
4938: 07           rlca
4939: 9b           sbc  a,e
493a: 9c           sbc  a,h
493b: 0d           dec  c
493c: 18 9b        jr   $48D9
493e: 9c           sbc  a,h
493f: 20 1a        jr   nz,$495B
4941: 09           add  hl,bc
4942: 9d           sbc  a,l
4943: 24           inc  h
4944: 15           dec  d
4945: 9b           sbc  a,e
4946: 9c           sbc  a,h
4947: 28 16        jr   z,$495F
4949: 09           add  hl,bc
494a: 9d           sbc  a,l
494b: 2c           inc  l
494c: 00           nop
494d: df           rst  $18
494e: 9c           sbc  a,h
494f: 2e 04        ld   l,$04
4951: 9b           sbc  a,e
4952: 9c           sbc  a,h
4953: 2f           cpl
4954: 00           nop
4955: c3 9f 30     jp   $309F
4958: 16 cd        ld   d,$CD
495a: 9f           sbc  a,a
495b: 31 00 9b     ld   sp,$9B00
495e: 9c           sbc  a,h
495f: 34           inc  (hl)
4960: 1a           ld   a,(de)
4961: bd           cp   l
4962: 9c           sbc  a,h
4963: 35           dec  (hl)
4964: 15           dec  d
4965: 9b           sbc  a,e
4966: 9c           sbc  a,h
4967: 38 19        jr   c,$4982
4969: 9b           sbc  a,e
496a: 9c           sbc  a,h
496b: ff           rst  $38
496c: 04           inc  b
496d: 0d           dec  c
496e: 2b           dec  hl
496f: 9d           sbc  a,l
4970: 08           ex   af,af'
4971: 11 2b 9d     ld   de,$9D2B
4974: 0c           inc  c
4975: 05           dec  b
4976: bd           cp   l
4977: 9c           sbc  a,h
4978: 10 09        djnz $4983
497a: 8d           adc  a,l
497b: 9f           sbc  a,a
497c: 29           add  hl,hl
497d: 15           dec  d
497e: 33           inc  sp
497f: a2           and  d
4980: 35           dec  (hl)
4981: 03           inc  bc
4982: 33           inc  sp
4983: a2           and  d
4984: ff           rst  $38
4985: ff           rst  $38
4986: 00           nop
4987: 03           inc  bc
4988: 13           inc  de
4989: 8d           adc  a,l
498a: 03           inc  bc
498b: 02           ld   (bc),a
498c: 0f           rrca
498d: 8d           adc  a,l
498e: 04           inc  b
498f: 00           nop
4990: ad           xor  l
4991: 8c           adc  a,h
4992: 37           scf
4993: 00           nop
4994: 9b           sbc  a,e
4995: 9c           sbc  a,h
4996: 38 04        jr   c,$499C
4998: 9b           sbc  a,e
4999: 9c           sbc  a,h
499a: 39           add  hl,sp
499b: 16 9b        ld   d,$9B
499d: 9c           sbc  a,h
499e: 3a 1a 9b     ld   a,($9B1A)
49a1: 9c           sbc  a,h
49a2: ff           rst  $38
49a3: 1b           dec  de
49a4: 16 9b        ld   d,$9B
49a6: 9c           sbc  a,h
49a7: 1c           inc  e
49a8: 00           nop
49a9: 0d           dec  c
49aa: 97           sub  a
49ab: 1d           dec  e
49ac: 09           add  hl,bc
49ad: 9b           sbc  a,e
49ae: 9c           sbc  a,h
49af: 1e 11        ld   e,$11
49b1: 9b           sbc  a,e
49b2: 9c           sbc  a,h
49b3: ff           rst  $38
49b4: 03           inc  bc
49b5: 03           inc  bc
49b6: 33           inc  sp
49b7: a2           and  d
49b8: 09           add  hl,bc
49b9: 15           dec  d
49ba: 33           inc  sp
49bb: a2           and  d
49bc: 15           dec  d
49bd: 0f           rrca
49be: 33           inc  sp
49bf: a2           and  d
49c0: 2b           dec  hl
49c1: 09           add  hl,bc
49c2: 3b           dec  sp
49c3: 9b           sbc  a,e
49c4: 2e 16        ld   l,$16
49c6: a5           and  l
49c7: 9b           sbc  a,e
49c8: 2f           cpl
49c9: 09           add  hl,bc
49ca: d1           pop  de
49cb: 9a           sbc  a,d
49cc: 33           inc  sp
49cd: 09           add  hl,bc
49ce: 81           add  a,c
49cf: 9a           sbc  a,d
49d0: ff           rst  $38
49d1: 00           nop
49d2: 18 7d        jr   $4A51
49d4: a2           and  d
49d5: 01 0c 01     ld   bc,$010C
49d8: a2           and  d
49d9: 03           inc  bc
49da: 0c           inc  c
49db: 9f           sbc  a,a
49dc: a1           and  c
49dd: 05           dec  b
49de: 03           inc  bc
49df: 33           inc  sp
49e0: a2           and  d
49e1: 07           rlca
49e2: 0c           inc  c
49e3: 9f           sbc  a,a
49e4: a1           and  c
49e5: 0b           dec  bc
49e6: 0c           inc  c
49e7: 9f           sbc  a,a
49e8: a1           and  c
49e9: 0c           inc  c
49ea: 19           add  hl,de
49eb: 33           inc  sp
49ec: a2           and  d
49ed: 0f           rrca
49ee: 0c           inc  c
49ef: 9f           sbc  a,a
49f0: a1           and  c
49f1: 13           inc  de
49f2: 0c           inc  c
49f3: 9f           sbc  a,a
49f4: a1           and  c
49f5: 14           inc  d
49f6: 03           inc  bc
49f7: 33           inc  sp
49f8: a2           and  d
49f9: 17           rla
49fa: 0c           inc  c
49fb: 9f           sbc  a,a
49fc: a1           and  c
49fd: 1b           dec  de
49fe: 0c           inc  c
49ff: 3d           dec  a
4a00: a1           and  c
4a01: 1c           inc  e
4a02: 18 b7        jr   $49BB
4a04: a2           and  d
4a05: 1d           dec  e
4a06: 00           nop
4a07: e5           push hl
4a08: 97           sub  a
4a09: 20 1a        jr   nz,$4A25
4a0b: 49           ld   c,c
4a0c: a3           and  e
4a0d: 25           dec  h
4a0e: 1a           ld   a,(de)
4a0f: 49           ld   c,c
4a10: a3           and  e
4a11: 2a 1a 49     ld   hl,($491A)
4a14: a3           and  e
4a15: ff           rst  $38
4a16: 16 00        ld   d,$00
4a18: 57           ld   d,a
4a19: 9a           sbc  a,d
4a1a: 17           rla
4a1b: 16 57        ld   d,$57
4a1d: 99           sbc  a,c
4a1e: 19           add  hl,de
4a1f: 09           add  hl,bc
4a20: 01 9a 1c     ld   bc,$1C9A
4a23: 13           inc  de
4a24: b9           cp   c
4a25: 99           sbc  a,c
4a26: 22 02 b9     ld   ($B902),hl
4a29: 99           sbc  a,c
4a2a: 23           inc  hl
4a2b: 0c           inc  c
4a2c: 57           ld   d,a
4a2d: 99           sbc  a,c
4a2e: 2a 1a 57     ld   hl,($571A)
4a31: 9a           sbc  a,d
4a32: 2c           inc  l
4a33: 00           nop
4a34: 01 9a 2d     ld   bc,$2D9A
4a37: 07           rlca
4a38: b9           cp   c
4a39: 99           sbc  a,c
4a3a: 32 11 01     ld   ($0111),a
4a3d: 9a           sbc  a,d
4a3e: 33           inc  sp
4a3f: 18 57        jr   $4A98
4a41: 9a           sbc  a,d
4a42: 35           dec  (hl)
4a43: 03           inc  bc
4a44: 01 9a 3a     ld   bc,$3A9A
4a47: 0f           rrca
4a48: 57           ld   d,a
4a49: 99           sbc  a,c
4a4a: 3b           dec  sp
4a4b: 16 57        ld   d,$57
4a4d: 9a           sbc  a,d
4a4e: ff           rst  $38
4a4f: 06 02        ld   b,$02
4a51: 57           ld   d,a
4a52: 9a           sbc  a,d
4a53: 08           ex   af,af'
4a54: 16 b9        ld   d,$B9
4a56: 99           sbc  a,c
4a57: 09           add  hl,bc
4a58: 0f           rrca
4a59: 57           ld   d,a
4a5a: 9a           sbc  a,d
4a5b: 10 00        djnz $4A5D
4a5d: 57           ld   d,a
4a5e: 9a           sbc  a,d
4a5f: 11 1a 57     ld   de,$571A
4a62: 9a           sbc  a,d
4a63: 12           ld   (de),a
4a64: 0c           inc  c
4a65: b9           cp   c
4a66: 99           sbc  a,c
4a67: 13           inc  de
4a68: 17           rla
4a69: 01 9a 19     ld   bc,$199A
4a6c: 04           inc  b
4a6d: 57           ld   d,a
4a6e: 9a           sbc  a,d
4a6f: 1a           ld   a,(de)
4a70: 08           ex   af,af'
4a71: 01 9a 1c     ld   bc,$1C9A
4a74: 16 b9        ld   d,$B9
4a76: 99           sbc  a,c
4a77: 1d           dec  e
4a78: 0f           rrca
4a79: 57           ld   d,a
4a7a: 9a           sbc  a,d
4a7b: 1e 04        ld   e,$04
4a7d: 57           ld   d,a
4a7e: 9a           sbc  a,d
4a7f: 36 0b        ld   (hl),$0B
4a81: c7           rst  $00
4a82: 9d           sbc  a,l
4a83: 38 0a        jr   c,$4A8F
4a85: 55           ld   d,l
4a86: 9d           sbc  a,l
4a87: 3c           inc  a
4a88: 0a           ld   a,(bc)
4a89: fd 9d        sbc  a,iyl
4a8b: ff           rst  $38
4a8c: 00           nop
4a8d: 0b           dec  bc
4a8e: 6f           ld   l,a
4a8f: 9e           sbc  a,(hl)
4a90: 03           inc  bc
4a91: 18 dd        jr   $4A70
4a93: 9e           sbc  a,(hl)
4a94: 04           inc  b
4a95: 02           ld   (bc),a
4a96: df           rst  $18
4a97: 9c           sbc  a,h
4a98: 06 0b        ld   b,$0B
4a9a: 9b           sbc  a,e
4a9b: 9c           sbc  a,h
4a9c: 08           ex   af,af'
4a9d: 14           inc  d
4a9e: 09           add  hl,bc
4a9f: 9d           sbc  a,l
4aa0: 0c           inc  c
4aa1: 02           ld   (bc),a
4aa2: 2b           dec  hl
4aa3: 9d           sbc  a,l
4aa4: 14           inc  d
4aa5: 00           nop
4aa6: 1b           dec  de
4aa7: 9f           sbc  a,a
4aa8: 18 14        jr   $4ABE
4aaa: bd           cp   l
4aab: 9c           sbc  a,h
4aac: 1c           inc  e
4aad: 18 bd        jr   $4A6C
4aaf: 9c           sbc  a,h
4ab0: 1d           dec  e
4ab1: 14           inc  d
4ab2: 9b           sbc  a,e
4ab3: 9c           sbc  a,h
4ab4: 22 18 9b     ld   ($9B18),hl
4ab7: 9c           sbc  a,h
4ab8: 25           dec  h
4ab9: 01 9b 9c     ld   bc,$9C9B
4abc: ff           rst  $38
4abd: 0c           inc  c
4abe: 18 63        jr   $4B23
4ac0: a0           and  b
4ac1: 25           dec  h
4ac2: 00           nop
4ac3: 9b           sbc  a,e
4ac4: 9c           sbc  a,h
4ac5: 2a 12 9b     ld   hl,($9B12)
4ac8: 9c           sbc  a,h
4ac9: 2b           dec  hl
4aca: 05           dec  b
4acb: 09           add  hl,bc
4acc: 9d           sbc  a,l
4acd: 2f           cpl
4ace: 11 2b 9d     ld   de,$9D2B
4ad1: 37           scf
4ad2: 11 df 9c     ld   de,$9CDF
4ad5: 3b           dec  sp
4ad6: 05           dec  b
4ad7: bd           cp   l
4ad8: 9c           sbc  a,h
4ad9: 3c           inc  a
4ada: 12           ld   (de),a
4adb: 9b           sbc  a,e
4adc: 9c           sbc  a,h
4add: ff           rst  $38
4ade: 03           inc  bc
4adf: 00           nop
4ae0: 9b           sbc  a,e
4ae1: 9c           sbc  a,h
4ae2: 04           inc  b
4ae3: 1a           ld   a,(de)
4ae4: 9b           sbc  a,e
4ae5: 9c           sbc  a,h
4ae6: 27           daa
4ae7: 00           nop
4ae8: 9b           sbc  a,e
4ae9: 9c           sbc  a,h
4aea: 2f           cpl
4aeb: 04           inc  b
4aec: c7           rst  $00
4aed: 9d           sbc  a,l
4aee: 31 03 55     ld   sp,$5503
4af1: 9d           sbc  a,l
4af2: 32 18 2d     ld   ($2D18),a
4af5: a0           and  b
4af6: 34           inc  (hl)
4af7: 14           inc  d
4af8: 09           add  hl,bc
4af9: 9d           sbc  a,l
4afa: 35           dec  (hl)
4afb: 03           inc  bc
4afc: fd 9d        sbc  a,iyl
4afe: 38 10        jr   c,$4B10
4b00: 09           add  hl,bc
4b01: 9d           sbc  a,l
4b02: 39           add  hl,sp
4b03: 04           inc  b
4b04: 6f           ld   l,a
4b05: 9e           sbc  a,(hl)
4b06: 3c           inc  a
4b07: 18 df        jr   $4AE8
4b09: 9c           sbc  a,h
4b0a: ff           rst  $38
4b0b: 00           nop
4b0c: 18 2b        jr   $4B39
4b0e: 9d           sbc  a,l
4b0f: 04           inc  b
4b10: 10 8d        djnz $4A9F
4b12: 9f           sbc  a,a
4b13: 0d           dec  c
4b14: 0b           dec  bc
4b15: 6b           ld   l,e
4b16: a3           and  e
4b17: 18 19        jr   $4B32
4b19: c5           push bc
4b1a: a2           and  d
4b1b: 19           add  hl,de
4b1c: 01 c5 a2     ld   bc,$A2C5
4b1f: 24           inc  h
4b20: 0a           ld   a,(bc)
4b21: e7           rst  $20
4b22: a2           and  d
4b23: 2b           dec  hl
4b24: 11 29 a3     ld   de,$A329
4b27: 2f           cpl
4b28: 11 43 a0     ld   de,$A043
4b2b: 35           dec  (hl)
4b2c: 02           ld   (bc),a
4b2d: e7           rst  $20
4b2e: a2           and  d
4b2f: 38 18        jr   c,$4B49
4b31: c5           push bc
4b32: a2           and  d
4b33: 3d           dec  a
4b34: 0f           rrca
4b35: f7           rst  $30
4b36: a4           and  h
4b37: ff           rst  $38
4b38: 00           nop
4b39: 0f           rrca
4b3a: d9           exx
4b3b: a3           and  e
4b3c: 05           dec  b
4b3d: 04           inc  b
4b3e: e7           rst  $20
4b3f: a2           and  d
4b40: 06 00        ld   b,$00
4b42: 09           add  hl,bc
4b43: a1           and  c
4b44: 0b           dec  bc
4b45: 00           nop
4b46: ad           xor  l
4b47: a0           and  b
4b48: 2c           inc  l
4b49: 09           add  hl,bc
4b4a: 3b           dec  sp
4b4b: 9b           sbc  a,e
4b4c: 2f           cpl
4b4d: 16 a5        ld   d,$A5
4b4f: 9b           sbc  a,e
4b50: 30 09        jr   nc,$4B5B
4b52: d1           pop  de
4b53: 9a           sbc  a,d
4b54: 34           inc  (hl)
4b55: 09           add  hl,bc
4b56: 81           add  a,c
4b57: 9a           sbc  a,d
4b58: ff           rst  $38
4b59: 0e 18        ld   c,$18
4b5b: bb           cp   e
4b5c: a5           and  l
4b5d: 0f           rrca
4b5e: 02           ld   (bc),a
4b5f: bb           cp   e
4b60: a5           and  l
4b61: 11 0a bb     ld   de,$BB0A
4b64: a5           and  l
4b65: 14           inc  d
4b66: 08           ex   af,af'
4b67: 71           ld   (hl),c
4b68: a5           and  l
4b69: 1a           ld   a,(de)
4b6a: 08           ex   af,af'
4b6b: 71           ld   (hl),c
4b6c: a5           and  l
4b6d: 20 16        jr   nz,$4B85
4b6f: 0b           dec  bc
4b70: a6           and  (hl)
4b71: 21 06 bb     ld   hl,$BB06
4b74: a5           and  l
4b75: 27           daa
4b76: 16 e9        ld   d,$E9
4b78: a5           and  l
4b79: 29           add  hl,hl
4b7a: 16 e9        ld   d,$E9
4b7c: a5           and  l
4b7d: 2b           dec  hl
4b7e: 16 e9        ld   d,$E9
4b80: a5           and  l
4b81: 35           dec  (hl)
4b82: 11 0f a0     ld   de,$A00F
4b85: 36 0b        ld   (hl),$0B
4b87: 81           add  a,c
4b88: a6           and  (hl)
4b89: 38 08        jr   c,$4B93
4b8b: bb           cp   e
4b8c: a5           and  l
4b8d: 39           add  hl,sp
4b8e: 02           ld   (bc),a
4b8f: bb           cp   e
4b90: a5           and  l
4b91: 3a 0b 81     ld   a,($810B)
4b94: a6           and  (hl)
4b95: 3b           dec  sp
4b96: 16 bb        ld   d,$BB
4b98: a5           and  l
4b99: ff           rst  $38
4b9a: 03           inc  bc
4b9b: 19           add  hl,de
4b9c: b3           or   e
4b9d: a6           and  (hl)
4b9e: 04           inc  b
4b9f: 0f           rrca
4ba0: d7           rst  $10
4ba1: a5           and  l
4ba2: 05           dec  b
4ba3: 09           add  hl,bc
4ba4: 81           add  a,c
4ba5: a6           and  (hl)
4ba6: 09           add  hl,bc
4ba7: 09           add  hl,bc
4ba8: 81           add  a,c
4ba9: a6           and  (hl)
4baa: 12           ld   (de),a
4bab: 09           add  hl,bc
4bac: c5           push bc
4bad: a5           and  l
4bae: 13           inc  de
4baf: 03           inc  bc
4bb0: 81           add  a,c
4bb1: a6           and  (hl)
4bb2: 17           rla
4bb3: 03           inc  bc
4bb4: 81           add  a,c
4bb5: a6           and  (hl)
4bb6: 23           inc  hl
4bb7: 11 9b 9c     ld   de,$9C9B
4bba: 24           inc  h
4bbb: 0b           dec  bc
4bbc: 9b           sbc  a,e
4bbd: 9c           sbc  a,h
4bbe: 2b           dec  hl
4bbf: 1a           ld   a,(de)
4bc0: 7d           ld   a,l
4bc1: a3           and  e
4bc2: 2f           cpl
4bc3: 15           dec  d
4bc4: 9b           sbc  a,e
4bc5: 9c           sbc  a,h
4bc6: 30 05        jr   nc,$4BCD
4bc8: 9b           sbc  a,e
4bc9: 9c           sbc  a,h
4bca: 33           inc  sp
4bcb: 16 7d        ld   d,$7D
4bcd: a3           and  e
4bce: 34           inc  (hl)
4bcf: 04           inc  b
4bd0: 2b           dec  hl
4bd1: 9d           sbc  a,l
4bd2: 37           scf
4bd3: 12           ld   (de),a
4bd4: 7d           ld   a,l
4bd5: a3           and  e
4bd6: 3b           dec  sp
4bd7: 0e 7d        ld   c,$7D
4bd9: a3           and  e
4bda: 3c           inc  a
4bdb: 04           inc  b
4bdc: df           rst  $18
4bdd: 9c           sbc  a,h
4bde: ff           rst  $38
4bdf: 00           nop
4be0: 00           nop
4be1: df           rst  $18
4be2: 9c           sbc  a,h
4be3: 03           inc  bc
4be4: 00           nop
4be5: a7           and  a
4be6: a3           and  e
4be7: 04           inc  b
4be8: 0e bd        ld   c,$BD
4bea: 9c           sbc  a,h
4beb: 08           ex   af,af'
4bec: 12           ld   (de),a
4bed: bd           cp   l
4bee: 9c           sbc  a,h
4bef: 09           add  hl,bc
4bf0: 0e 9b        ld   c,$9B
4bf2: 9c           sbc  a,h
4bf3: 0d           dec  c
4bf4: 11 9b 9c     ld   de,$9C9B
4bf7: 10 16        djnz $4C0F
4bf9: bd           cp   l
4bfa: 9c           sbc  a,h
4bfb: 14           inc  d
4bfc: 1a           ld   a,(de)
4bfd: bd           cp   l
4bfe: 9c           sbc  a,h
4bff: 15           dec  d
4c00: 16 9b        ld   d,$9B
4c02: 9c           sbc  a,h
4c03: 18 1a        jr   $4C1F
4c05: 9b           sbc  a,e
4c06: 9c           sbc  a,h
4c07: 20 00        jr   nz,$4C09
4c09: e7           rst  $20
4c0a: a2           and  d
4c0b: 2e 00        ld   l,$00
4c0d: e7           rst  $20
4c0e: a2           and  d
4c0f: 32 06 e7     ld   ($E706),a
4c12: a2           and  d
4c13: ff           rst  $38
4c14: 00           nop
4c15: 09           add  hl,bc
4c16: 75           ld   (hl),l
4c17: a4           and  h
4c18: 02           ld   (bc),a
4c19: 16 75        ld   d,$75
4c1b: a4           and  h
4c1c: 11 08 05     ld   de,$0508
4c1f: a4           and  h
4c20: 24           inc  h
4c21: 02           ld   (bc),a
4c22: 05           dec  b
4c23: a4           and  h
4c24: 30 16        jr   nc,$4C3C
4c26: 75           ld   (hl),l
4c27: a4           and  h
4c28: ff           rst  $38
4c29: 0d           dec  c
4c2a: 01 9b 9c     ld   bc,$9C9B
4c2d: 0e 19        ld   c,$19
4c2f: 9b           sbc  a,e
4c30: 9c           sbc  a,h
4c31: 0f           rrca
4c32: 11 9b 9c     ld   de,$9C9B
4c35: 10 08        djnz $4C3F
4c37: 9b           sbc  a,e
4c38: 9c           sbc  a,h
4c39: 23           inc  hl
4c3a: 14           inc  d
4c3b: 4f           ld   c,a
4c3c: a5           and  l
4c3d: 2a 1a 09     ld   hl,($091A)
4c40: 9d           sbc  a,l
4c41: 2d           dec  l
4c42: 00           nop
4c43: 6d           ld   l,l
4c44: a6           and  (hl)
4c45: 33           inc  sp
4c46: 02           ld   (bc),a
4c47: 23           inc  hl
4c48: a5           and  l
4c49: 36 1a        ld   (hl),$1A
4c4b: bd           cp   l
4c4c: 9c           sbc  a,h
4c4d: 37           scf
4c4e: 00           nop
4c4f: 9b           sbc  a,e
4c50: 9c           sbc  a,h
4c51: 39           add  hl,sp
4c52: 13           inc  de
4c53: 45           ld   b,l
4c54: a5           and  l
4c55: 3a 19 9b     ld   a,($9B19)
4c58: 9c           sbc  a,h
4c59: 3c           inc  a
4c5a: 06 9b        ld   b,$9B
4c5c: 9c           sbc  a,h
4c5d: ff           rst  $38
4c5e: 1f           rra
4c5f: 08           ex   af,af'
4c60: 9b           sbc  a,e
4c61: 9c           sbc  a,h
4c62: 23           inc  hl
4c63: 11 e7 a2     ld   de,$A2E7
4c66: 26 01        ld   h,$01
4c68: c5           push bc
4c69: a2           and  d
4c6a: ff           rst  $38
4c6b: 03           inc  bc
4c6c: 19           add  hl,de
4c6d: b3           or   e
4c6e: a6           and  (hl)
4c6f: 04           inc  b
4c70: 09           add  hl,bc
4c71: d7           rst  $10
4c72: a5           and  l
4c73: 05           dec  b
4c74: 03           inc  bc
4c75: 81           add  a,c
4c76: a6           and  (hl)
4c77: 09           add  hl,bc
4c78: 03           inc  bc
4c79: 81           add  a,c
4c7a: a6           and  (hl)
4c7b: 12           ld   (de),a
4c7c: 13           inc  de
4c7d: c5           push bc
4c7e: a5           and  l
4c7f: 13           inc  de
4c80: 0d           dec  c
4c81: 81           add  a,c
4c82: a6           and  (hl)
4c83: 17           rla
4c84: 0d           dec  c
4c85: 81           add  a,c
4c86: a6           and  (hl)
4c87: 1f           rra
4c88: 19           add  hl,de
4c89: b3           or   e
4c8a: a6           and  (hl)
4c8b: 20 0f        jr   nz,$4C9C
4c8d: d7           rst  $10
4c8e: a5           and  l
4c8f: 21 09 81     ld   hl,$8109
4c92: a6           and  (hl)
4c93: 25           dec  h
4c94: 09           add  hl,bc
4c95: 81           add  a,c
4c96: a6           and  (hl)
4c97: ff           rst  $38
4c98: 01 00 ef     ld   bc,$EF00
4c9b: 8d           adc  a,l
4c9c: 2a 09 3b     ld   hl,($3B09)
4c9f: 9b           sbc  a,e
4ca0: 2d           dec  l
4ca1: 16 a5        ld   d,$A5
4ca3: 9b           sbc  a,e
4ca4: 2e 09        ld   l,$09
4ca6: d1           pop  de
4ca7: 9a           sbc  a,d
4ca8: 32 09 81     ld   ($8109),a
4cab: 9a           sbc  a,d
4cac: ff           rst  $38
4cad: 04           inc  b
4cae: 0c           inc  c
4caf: 03           inc  bc
4cb0: f8           ret  m
4cb1: 03           inc  bc
4cb2: f8           ret  m
4cb3: 0c           inc  c
4cb4: fa 0d fa     jp   m,$FA0D
4cb7: 0e fa        ld   c,$FA
4cb9: 0f           rrca
4cba: fa 27 fa     jp   m,$FA27
4cbd: 28 fa        jr   z,$4CB9
4cbf: 29           add  hl,hl
4cc0: fa 03 f8     jp   m,$F803
4cc3: 03           inc  bc
4cc4: f8           ret  m
4cc5: 03           inc  bc
4cc6: f8           ret  m
4cc7: 1a           ld   a,(de)
4cc8: fa 1b fa     jp   m,$FA1B
4ccb: 02           ld   (bc),a
4ccc: fa 03 fa     jp   m,$FA03
4ccf: 06 fa        ld   b,$FA
4cd1: 07           rlca
4cd2: fa 12 fa     jp   m,$FA12
4cd5: 13           inc  de
4cd6: fa 16 fa     jp   m,$FA16
4cd9: 17           rla
4cda: fa 1e fa     jp   m,$FA1E
4cdd: 1f           rra
4cde: fa 18 fa     jp   m,$FA18
4ce1: 19           add  hl,de
4ce2: fa 00 fa     jp   m,$FA00
4ce5: 01 fa 04     ld   bc,$04FA
4ce8: fa 05 fa     jp   m,$FA05
4ceb: 10 fa        djnz $4CE7
4ced: 11 fa 14     ld   de,$14FA
4cf0: fa 15 fa     jp   m,$FA15
4cf3: 1c           inc  e
4cf4: fa 1d fa     jp   m,$FA1D
4cf7: 03           inc  bc
4cf8: f8           ret  m
4cf9: 03           inc  bc
4cfa: f8           ret  m
4cfb: 08           ex   af,af'
4cfc: fa 09 fa     jp   m,$FA09
4cff: 0a           ld   a,(bc)
4d00: fa 0b fa     jp   m,$FA0B
4d03: 20 fa        jr   nz,$4CFF
4d05: 03           inc  bc
4d06: f8           ret  m
4d07: 03           inc  bc
4d08: f8           ret  m
4d09: 03           inc  bc
4d0a: f8           ret  m
4d0b: 03           inc  bc
4d0c: f8           ret  m
4d0d: 03           inc  bc
4d0e: f8           ret  m
4d0f: 01 01 21     ld   bc,$2101
4d12: fa 04 0d     jp   m,$0D04
4d15: 3d           dec  a
4d16: fa 3e fa     jp   m,$FA3E
4d19: 3f           ccf
4d1a: fa 3f fa     jp   m,$FA3F
4d1d: 40           ld   b,b
4d1e: fa 3c fa     jp   m,$FA3C
4d21: 34           inc  (hl)
4d22: fa 35 fa     jp   m,$FA35
4d25: 35           dec  (hl)
4d26: fa 35 fa     jp   m,$FA35
4d29: 39           add  hl,sp
4d2a: fa 35 fa     jp   m,$FA35
4d2d: 3b           dec  sp
4d2e: fa 26 fa     jp   m,$FA26
4d31: 07           rlca
4d32: f8           ret  m
4d33: 07           rlca
4d34: f8           ret  m
4d35: 07           rlca
4d36: f8           ret  m
4d37: 07           rlca
4d38: f8           ret  m
4d39: 07           rlca
4d3a: f8           ret  m
4d3b: 32 fa 33     ld   ($33FA),a
4d3e: fa 36 fa     jp   m,$FA36
4d41: 36 fa        ld   (hl),$FA
4d43: 37           scf
4d44: fa 38 fa     jp   m,$FA38
4d47: 3a fa 24     ld   a,($24FA)
4d4a: fa 07 f8     jp   m,$F807
4d4d: 07           rlca
4d4e: f8           ret  m
4d4f: 07           rlca
4d50: f8           ret  m
4d51: 07           rlca
4d52: f8           ret  m
4d53: 07           rlca
4d54: f8           ret  m
4d55: 2c           inc  l
4d56: fa 2d fa     jp   m,$FA2D
4d59: 30 fa        jr   nc,$4D55
4d5b: 30 fa        jr   nc,$4D57
4d5d: 2e fa        ld   l,$FA
4d5f: 2f           cpl
4d60: fa 31 fa     jp   m,$FA31
4d63: 22 fa 23     ld   ($23FA),hl
4d66: fa 25 fa     jp   m,$FA25
4d69: 07           rlca
4d6a: f8           ret  m
4d6b: 07           rlca
4d6c: f8           ret  m
4d6d: 07           rlca
4d6e: f8           ret  m
4d6f: 2a fa 2b     ld   hl,($2BFA)
4d72: fa 03 f8     jp   m,$F803
4d75: 03           inc  bc
4d76: f8           ret  m
4d77: 03           inc  bc
4d78: f8           ret  m
4d79: 03           inc  bc
4d7a: f8           ret  m
4d7b: 03           inc  bc
4d7c: f8           ret  m
4d7d: 02           ld   (bc),a
4d7e: 06 0c        ld   b,$0C
4d80: be           cp   (hl)
4d81: 08           ex   af,af'
4d82: be           cp   (hl)
4d83: 01 b8 01     ld   bc,$01B8
4d86: b8           cp   b
4d87: 01 b8 0d     ld   bc,$0DB8
4d8a: be           cp   (hl)
4d8b: 0a           ld   a,(bc)
4d8c: be           cp   (hl)
4d8d: 0e be        ld   c,$BE
4d8f: 0f           rrca
4d90: be           cp   (hl)
4d91: 10 be        djnz $4D51
4d93: 11 be 0b     ld   de,$0BBE
4d96: be           cp   (hl)
4d97: 03           inc  bc
4d98: 06 cb        ld   b,$CB
4d9a: a9           xor  c
4d9b: cc a9 00     call z,$00A9
4d9e: a8           xor  b
4d9f: 00           nop
4da0: a8           xor  b
4da1: 00           nop
4da2: a8           xor  b
4da3: cd a9 02     call $02A9
4da6: be           cp   (hl)
4da7: 09           add  hl,bc
4da8: be           cp   (hl)
4da9: 12           ld   (de),a
4daa: be           cp   (hl)
4dab: 13           inc  de
4dac: be           cp   (hl)
4dad: 14           inc  d
4dae: be           cp   (hl)
4daf: 03           inc  bc
4db0: be           cp   (hl)
4db1: 00           nop
4db2: be           cp   (hl)
4db3: 08           ex   af,af'
4db4: be           cp   (hl)
4db5: 01 b8 01     ld   bc,$01B8
4db8: b8           cp   b
4db9: 01 b8 01     ld   bc,$01B8
4dbc: be           cp   (hl)
4dbd: 04           inc  b
4dbe: 06 06        ld   b,$06
4dc0: be           cp   (hl)
4dc1: 08           ex   af,af'
4dc2: be           cp   (hl)
4dc3: 01 b8 01     ld   bc,$01B8
4dc6: b8           cp   b
4dc7: 01 b8 07     ld   bc,$07B8
4dca: be           cp   (hl)
4dcb: 04           inc  b
4dcc: be           cp   (hl)
4dcd: 08           ex   af,af'
4dce: be           cp   (hl)
4dcf: 01 b8 01     ld   bc,$01B8
4dd2: b8           cp   b
4dd3: 01 b8 05     ld   bc,$05B8
4dd6: be           cp   (hl)
4dd7: 06 be        ld   b,$BE
4dd9: 08           ex   af,af'
4dda: be           cp   (hl)
4ddb: 01 b8 01     ld   bc,$01B8
4dde: b8           cp   b
4ddf: 01 b8 07     ld   bc,$07B8
4de2: be           cp   (hl)
4de3: 04           inc  b
4de4: be           cp   (hl)
4de5: 08           ex   af,af'
4de6: be           cp   (hl)
4de7: 01 b8 01     ld   bc,$01B8
4dea: b8           cp   b
4deb: 01 b8 05     ld   bc,$05B8
4dee: be           cp   (hl)
4def: 04           inc  b
4df0: 09           add  hl,bc
4df1: 16 dd        ld   d,$DD
4df3: 17           rla
4df4: dd           db   $dd
4df5: 1a           ld   a,(de)
4df6: dd           db   $dd
4df7: 1b           dec  de
4df8: dd           db   $dd
4df9: 1e dd        ld   e,$DD
4dfb: 3e dd        ld   a,$DD
4dfd: fe dd        cp   $DD
4dff: ff           rst  $38
4e00: dd           db   $dd
4e01: fe dd        cp   $DD
4e03: 14           inc  d
4e04: dd           db   $dd
4e05: 15           dec  d
4e06: dd           db   $dd
4e07: 18 dd        jr   $4DE6
4e09: 19           add  hl,de
4e0a: dd           db   $dd
4e0b: 1c           inc  e
4e0c: dd           db   $dd
4e0d: 3d           dec  a
4e0e: dd           db   $dd
4e0f: 3a dd 3b     ld   a,($3BDD)
4e12: dd           db   $dd
4e13: fe dd        cp   $DD
4e15: 02           ld   (bc),a
4e16: dd           db   $dd
4e17: 03           inc  bc
4e18: dd           db   $dd
4e19: 06 dd        ld   b,$DD
4e1b: 07           rlca
4e1c: dd           db   $dd
4e1d: 0a           ld   a,(bc)
4e1e: dd           db   $dd
4e1f: 0b           dec  bc
4e20: dd 39        add  ix,sp
4e22: dd           db   $dd
4e23: 37           scf
4e24: dd           db   $dd
4e25: 38 dd        jr   c,$4E04
4e27: 00           nop
4e28: dd           db   $dd
4e29: 01 dd 04     ld   bc,$04DD
4e2c: dd           db   $dd
4e2d: 05           dec  b
4e2e: dd           db   $dd
4e2f: 08           ex   af,af'
4e30: dd 09        add  ix,bc
4e32: dd           db   $dd
4e33: 0c           inc  c
4e34: dd 35 dd     dec  (ix-$23)
4e37: 36 dd        ld   (hl),$DD
4e39: 07           rlca
4e3a: 08           ex   af,af'
4e3b: 0a           ld   a,(bc)
4e3c: f8           ret  m
4e3d: 0a           ld   a,(bc)
4e3e: f8           ret  m
4e3f: 0a           ld   a,(bc)
4e40: f8           ret  m
4e41: 0a           ld   a,(bc)
4e42: f8           ret  m
4e43: 0a           ld   a,(bc)
4e44: f8           ret  m
4e45: ee fa        xor  $FA
4e47: ef           rst  $28
4e48: fa 0a f8     jp   m,$F80A
4e4b: 0a           ld   a,(bc)
4e4c: f8           ret  m
4e4d: 84           add  a,h
4e4e: fa 87 fa     jp   m,$FA87
4e51: 88           adc  a,b
4e52: fa 8a fa     jp   m,$FA8A
4e55: ed           db   $ed
4e56: fa 00 f8     jp   m,$F800
4e59: f0           ret  p
4e5a: fa 82 fa     jp   m,$FA82
4e5d: 83           add  a,e
4e5e: fa 85 fa     jp   m,$FA85
4e61: 86           add  a,(hl)
4e62: fa 89 fa     jp   m,$FA89
4e65: 8b           adc  a,e
4e66: fa 00 f8     jp   m,$F800
4e69: f1           pop  af
4e6a: fa 8e fa     jp   m,$FA8E
4e6d: 8f           adc  a,a
4e6e: fa 92 fa     jp   m,$FA92
4e71: 93           sub  e
4e72: fa 96 fa     jp   m,$FA96
4e75: 97           sub  a
4e76: fa 00 f8     jp   m,$F800
4e79: f2 fa 8c     jp   p,$8CFA
4e7c: fa 8d fa     jp   m,$FA8D
4e7f: 90           sub  b
4e80: fa 91 fa     jp   m,$FA91
4e83: 94           sub  h
4e84: fa 95 fa     jp   m,$FA95
4e87: 00           nop
4e88: f8           ret  m
4e89: f3           di
4e8a: fa 99 fa     jp   m,$FA99
4e8d: 9a           sbc  a,d
4e8e: fa 9d fa     jp   m,$FA9D
4e91: 9e           sbc  a,(hl)
4e92: fa a1 fa     jp   m,$FAA1
4e95: a2           and  d
4e96: fa 00 f8     jp   m,$F800
4e99: 00           nop
4e9a: f8           ret  m
4e9b: 98           sbc  a,b
4e9c: fa 03 f8     jp   m,$F803
4e9f: 9b           sbc  a,e
4ea0: fa 9c fa     jp   m,$FA9C
4ea3: 9f           sbc  a,a
4ea4: fa a0 fa     jp   m,$FAA0
4ea7: 00           nop
4ea8: f8           ret  m
4ea9: 00           nop
4eaa: f8           ret  m
4eab: 01 01 f4     ld   bc,$F401
4eae: fa 05 0a     jp   m,$0A05
4eb1: a5           and  l
4eb2: fa a6 fa     jp   m,$FAA6
4eb5: 03           inc  bc
4eb6: f8           ret  m
4eb7: 03           inc  bc
4eb8: f8           ret  m
4eb9: 03           inc  bc
4eba: f8           ret  m
4ebb: 03           inc  bc
4ebc: f8           ret  m
4ebd: a9           xor  c
4ebe: fa aa fa     jp   m,$FAAA
4ec1: 00           nop
4ec2: f8           ret  m
4ec3: f5           push af
4ec4: fa a3 fa     jp   m,$FAA3
4ec7: a4           and  h
4ec8: fa 03 f8     jp   m,$F803
4ecb: b3           or   e
4ecc: fa b4 fa     jp   m,$FAB4
4ecf: 03           inc  bc
4ed0: f8           ret  m
4ed1: a7           and  a
4ed2: fa a8 fa     jp   m,$FAA8
4ed5: 00           nop
4ed6: f8           ret  m
4ed7: f6 fa        or   $FA
4ed9: 8c           adc  a,h
4eda: fa af fa     jp   m,$FAAF
4edd: 03           inc  bc
4ede: f8           ret  m
4edf: b2           or   d
4ee0: fa a7 fa     jp   m,$FAA7
4ee3: fe 48        cp   $48
4ee5: ff           rst  $38
4ee6: 48           ld   c,b
4ee7: b7           or   a
4ee8: fa 00 f8     jp   m,$F800
4eeb: f7           rst  $30
4eec: fa ad fa     jp   m,$FAAD
4eef: ae           xor  (hl)
4ef0: fa 03 f8     jp   m,$F803
4ef3: b5           or   l
4ef4: fa 03 f8     jp   m,$F803
4ef7: fc 48 fd     call m,$FD48
4efa: 48           ld   c,b
4efb: b6           or   (hl)
4efc: fa 00 f8     jp   m,$F800
4eff: f8           ret  m
4f00: fa ab fa     jp   m,$FAAB
4f03: ac           xor  h
4f04: fa be fa     jp   m,$FABE
4f07: bf           cp   a
4f08: fa bf fa     jp   m,$FABF
4f0b: bf           cp   a
4f0c: fa bf fa     jp   m,$FABF
4f0f: c8           ret  z
4f10: fa 00 f8     jp   m,$F800
4f13: f9           ld   sp,hl
4f14: fa 05 0b     jp   m,$0B05
4f17: a5           and  l
4f18: fa b0 fa     jp   m,$FAB0
4f1b: b1           or   c
4f1c: fa bd fa     jp   m,$FABD
4f1f: c0           ret  nz
4f20: fa c0 fa     jp   m,$FAC0
4f23: c0           ret  nz
4f24: fa c0 fa     jp   m,$FAC0
4f27: c6 fa        add  a,$FA
4f29: c7           rst  $00
4f2a: fa fa fa     jp   m,$FAFA
4f2d: a3           and  e
4f2e: fa ba fa     jp   m,$FABA
4f31: bb           cp   e
4f32: fa bc fa     jp   m,$FABC
4f35: c1           pop  bc
4f36: fa bc fa     jp   m,$FABC
4f39: c4 fa c4     call nz,$C4FA
4f3c: fa c5 fa     jp   m,$FAC5
4f3f: ca fa fb     jp   z,$FBFA
4f42: fa b8 fa     jp   m,$FAB8
4f45: b9           cp   c
4f46: fa 03 f8     jp   m,$F803
4f49: ce fa        adc  a,$FA
4f4b: cf           rst  $08
4f4c: fa cf fa     jp   m,$FACF
4f4f: d5           push de
4f50: fa c2 fa     jp   m,$FAC2
4f53: c3 fa c9     jp   $C9FA
4f56: fa fd fa     jp   m,$FAFD
4f59: e0           ret  po
4f5a: fa cb fa     jp   m,$FACB
4f5d: cd fa b9     call $B9FA
4f60: fa d0 fa     jp   m,$FAD0
4f63: d3 fa        out  ($FA),a
4f65: d4 fa d6     call nc,$D6FA
4f68: fa d7 fa     jp   m,$FAD7
4f6b: dc fa 00     call c,$00FA
4f6e: f8           ret  m
4f6f: da fa b9     jp   c,$B9FA
4f72: fa 03 f8     jp   m,$F803
4f75: cb fa        set  7,d
4f77: d1           pop  de
4f78: fa d1 fa     jp   m,$FAD1
4f7b: d2 fa d9     jp   nc,$D9FA
4f7e: fa d8 fa     jp   m,$FAD8
4f81: dd           db   $dd
4f82: fa 00 f8     jp   m,$F800
4f85: 05           dec  b
4f86: 0b           dec  bc
4f87: db fa        in   a,($FA)
4f89: b9           cp   c
4f8a: fa 03 f8     jp   m,$F803
4f8d: 03           inc  bc
4f8e: f8           ret  m
4f8f: b9           cp   c
4f90: fa d8 fa     jp   m,$FAD8
4f93: 07           rlca
4f94: f8           ret  m
4f95: 03           inc  bc
4f96: f8           ret  m
4f97: d8           ret  c
4f98: fa de fa     jp   m,$FADE
4f9b: 00           nop
4f9c: f8           ret  m
4f9d: db fa        in   a,($FA)
4f9f: b9           cp   c
4fa0: fa 03 f8     jp   m,$F803
4fa3: 03           inc  bc
4fa4: f8           ret  m
4fa5: cb fa        set  7,d
4fa7: d7           rst  $10
4fa8: fa d9 fa     jp   m,$FAD9
4fab: 03           inc  bc
4fac: f8           ret  m
4fad: d8           ret  c
4fae: fa de fa     jp   m,$FADE
4fb1: 00           nop
4fb2: f8           ret  m
4fb3: db fa        in   a,($FA)
4fb5: b9           cp   c
4fb6: fa 03 f8     jp   m,$F803
4fb9: 03           inc  bc
4fba: f8           ret  m
4fbb: 03           inc  bc
4fbc: f8           ret  m
4fbd: e9           jp   (hl)
4fbe: fa ea fa     jp   m,$FAEA
4fc1: eb           ex   de,hl
4fc2: fa ec fa     jp   m,$FAEC
4fc5: de fa        sbc  a,$FA
4fc7: 00           nop
4fc8: f8           ret  m
4fc9: db fa        in   a,($FA)
4fcb: b9           cp   c
4fcc: fa 03 f8     jp   m,$F803
4fcf: 03           inc  bc
4fd0: f8           ret  m
4fd1: e3           ex   (sp),hl
4fd2: fa e4 fa     jp   m,$FAE4
4fd5: e8           ret  pe
4fd6: fa 03 f8     jp   m,$F803
4fd9: d8           ret  c
4fda: fa de fa     jp   m,$FADE
4fdd: ff           rst  $38
4fde: fa db fa     jp   m,$FADB
4fe1: b9           cp   c
4fe2: fa e5 fa     jp   m,$FAE5
4fe5: e6 fa        and  $FA
4fe7: e1           pop  hl
4fe8: fa e2 fa     jp   m,$FAE2
4feb: e6 fa        and  $FA
4fed: e7           rst  $20
4fee: fa d8 fa     jp   m,$FAD8
4ff1: de fa        sbc  a,$FA
4ff3: 00           nop
4ff4: f8           ret  m
4ff5: 05           dec  b
4ff6: 0b           dec  bc
4ff7: db fa        in   a,($FA)
4ff9: fe 48        cp   $48
4ffb: ff           rst  $38
4ffc: 48           ld   c,b
4ffd: 03           inc  bc
4ffe: f8           ret  m
4fff: 03           inc  bc
5000: f8           ret  m
5001: 03           inc  bc
5002: f8           ret  m
5003: 03           inc  bc
5004: f8           ret  m
5005: fe 48        cp   $48
5007: ff           rst  $38
5008: 48           ld   c,b
5009: de fa        sbc  a,$FA
500b: 00           nop
500c: f8           ret  m
500d: db fa        in   a,($FA)
500f: fc 48 fd     call m,$FD48
5012: 48           ld   c,b
5013: 03           inc  bc
5014: f8           ret  m
5015: 03           inc  bc
5016: f8           ret  m
5017: 03           inc  bc
5018: f8           ret  m
5019: 03           inc  bc
501a: f8           ret  m
501b: fc 48 fd     call m,$FD48
501e: 48           ld   c,b
501f: de fa        sbc  a,$FA
5021: fd           db   $fd
5022: fa db fa     jp   m,$FADB
5025: cb fa        set  7,d
5027: fc fa fc     call m,$FCFA
502a: fa fc fa     jp   m,$FAFC
502d: fc fa fc     call m,$FCFA
5030: fa fc fa     jp   m,$FAFC
5033: d7           rst  $10
5034: fa de fa     jp   m,$FADE
5037: 00           nop
5038: f8           ret  m
5039: 03           inc  bc
503a: f8           ret  m
503b: 03           inc  bc
503c: f8           ret  m
503d: 03           inc  bc
503e: f8           ret  m
503f: 03           inc  bc
5040: f8           ret  m
5041: 03           inc  bc
5042: f8           ret  m
5043: 03           inc  bc
5044: f8           ret  m
5045: 03           inc  bc
5046: f8           ret  m
5047: 79           ld   a,c
5048: fa 07 f8     jp   m,$F807
504b: 07           rlca
504c: f8           ret  m
504d: 00           nop
504e: f8           ret  m
504f: 03           inc  bc
5050: f8           ret  m
5051: 03           inc  bc
5052: f8           ret  m
5053: 03           inc  bc
5054: f8           ret  m
5055: 03           inc  bc
5056: f8           ret  m
5057: 03           inc  bc
5058: f8           ret  m
5059: 03           inc  bc
505a: f8           ret  m
505b: 03           inc  bc
505c: f8           ret  m
505d: 76           halt
505e: fa 77 fa     jp   m,$FA77
5061: 07           rlca
5062: f8           ret  m
5063: fe fa        cp   $FA
5065: 03           inc  bc
5066: 0b           dec  bc
5067: 03           inc  bc
5068: f8           ret  m
5069: 03           inc  bc
506a: f8           ret  m
506b: 03           inc  bc
506c: f8           ret  m
506d: 03           inc  bc
506e: f8           ret  m
506f: 03           inc  bc
5070: f8           ret  m
5071: 03           inc  bc
5072: f8           ret  m
5073: 03           inc  bc
5074: f8           ret  m
5075: 74           ld   (hl),h
5076: fa 75 fa     jp   m,$FA75
5079: de fa        sbc  a,$FA
507b: 00           nop
507c: f8           ret  m
507d: 03           inc  bc
507e: f8           ret  m
507f: 03           inc  bc
5080: f8           ret  m
5081: 03           inc  bc
5082: f8           ret  m
5083: 03           inc  bc
5084: f8           ret  m
5085: 03           inc  bc
5086: f8           ret  m
5087: 03           inc  bc
5088: f8           ret  m
5089: 03           inc  bc
508a: f8           ret  m
508b: 72           ld   (hl),d
508c: fa 73 fa     jp   m,$FA73
508f: de fa        sbc  a,$FA
5091: 00           nop
5092: f8           ret  m
5093: 03           inc  bc
5094: f8           ret  m
5095: 03           inc  bc
5096: f8           ret  m
5097: 03           inc  bc
5098: f8           ret  m
5099: 03           inc  bc
509a: f8           ret  m
509b: 03           inc  bc
509c: f8           ret  m
509d: 03           inc  bc
509e: f8           ret  m
509f: 03           inc  bc
50a0: f8           ret  m
50a1: 70           ld   (hl),b
50a2: fa 71 fa     jp   m,$FA71
50a5: 78           ld   a,b
50a6: fa 00 f8     jp   m,$F800
50a9: 01 0b 03     ld   bc,$030B
50ac: f8           ret  m
50ad: 03           inc  bc
50ae: f8           ret  m
50af: 03           inc  bc
50b0: f8           ret  m
50b1: 03           inc  bc
50b2: f8           ret  m
50b3: 03           inc  bc
50b4: f8           ret  m
50b5: 03           inc  bc
50b6: f8           ret  m
50b7: 03           inc  bc
50b8: f8           ret  m
50b9: 03           inc  bc
50ba: f8           ret  m
50bb: 03           inc  bc
50bc: f8           ret  m
50bd: 03           inc  bc
50be: f8           ret  m
50bf: 00           nop
50c0: f8           ret  m
50c1: 01 0b 03     ld   bc,$030B
50c4: f8           ret  m
50c5: 03           inc  bc
50c6: f8           ret  m
50c7: 7e           ld   a,(hl)
50c8: fa 7e fa     jp   m,$FA7E
50cb: 7e           ld   a,(hl)
50cc: fa 7e fa     jp   m,$FA7E
50cf: 7e           ld   a,(hl)
50d0: fa 7e fa     jp   m,$FA7E
50d3: 03           inc  bc
50d4: f8           ret  m
50d5: 03           inc  bc
50d6: f8           ret  m
50d7: fd           db   $fd
50d8: fa 02 0b     jp   m,$0B02
50db: 03           inc  bc
50dc: f8           ret  m
50dd: 03           inc  bc
50de: f8           ret  m
50df: 03           inc  bc
50e0: f8           ret  m
50e1: 03           inc  bc
50e2: f8           ret  m
50e3: 7f           ld   a,a
50e4: fa 7f fa     jp   m,$FA7F
50e7: 03           inc  bc
50e8: f8           ret  m
50e9: 03           inc  bc
50ea: f8           ret  m
50eb: 03           inc  bc
50ec: f8           ret  m
50ed: 03           inc  bc
50ee: f8           ret  m
50ef: 00           nop
50f0: f8           ret  m
50f1: 03           inc  bc
50f2: f8           ret  m
50f3: 03           inc  bc
50f4: f8           ret  m
50f5: 03           inc  bc
50f6: f8           ret  m
50f7: 7e           ld   a,(hl)
50f8: fa 7e fa     jp   m,$FA7E
50fb: 7e           ld   a,(hl)
50fc: fa 7e fa     jp   m,$FA7E
50ff: 03           inc  bc
5100: f8           ret  m
5101: 03           inc  bc
5102: f8           ret  m
5103: 03           inc  bc
5104: f8           ret  m
5105: 00           nop
5106: f8           ret  m
5107: 04           inc  b
5108: 0b           dec  bc
5109: 03           inc  bc
510a: f8           ret  m
510b: 03           inc  bc
510c: f8           ret  m
510d: 03           inc  bc
510e: f8           ret  m
510f: 03           inc  bc
5110: f8           ret  m
5111: 03           inc  bc
5112: f8           ret  m
5113: 03           inc  bc
5114: f8           ret  m
5115: 03           inc  bc
5116: f8           ret  m
5117: 03           inc  bc
5118: f8           ret  m
5119: 03           inc  bc
511a: f8           ret  m
511b: 03           inc  bc
511c: f8           ret  m
511d: fd           db   $fd
511e: fa 03 f8     jp   m,$F803
5121: 03           inc  bc
5122: f8           ret  m
5123: 03           inc  bc
5124: f8           ret  m
5125: 03           inc  bc
5126: f8           ret  m
5127: 03           inc  bc
5128: f8           ret  m
5129: 03           inc  bc
512a: f8           ret  m
512b: 03           inc  bc
512c: f8           ret  m
512d: 03           inc  bc
512e: f8           ret  m
512f: 03           inc  bc
5130: f8           ret  m
5131: 03           inc  bc
5132: f8           ret  m
5133: 7c           ld   a,h
5134: fa 7d fa     jp   m,$FA7D
5137: fe 48        cp   $48
5139: ff           rst  $38
513a: 48           ld   c,b
513b: 03           inc  bc
513c: f8           ret  m
513d: 03           inc  bc
513e: f8           ret  m
513f: 03           inc  bc
5140: f8           ret  m
5141: 03           inc  bc
5142: f8           ret  m
5143: fe 48        cp   $48
5145: ff           rst  $38
5146: 48           ld   c,b
5147: 7a           ld   a,d
5148: fa 7b fa     jp   m,$FA7B
514b: 0a           ld   a,(bc)
514c: f8           ret  m
514d: fc 48 fd     call m,$FD48
5150: 48           ld   c,b
5151: 03           inc  bc
5152: f8           ret  m
5153: 03           inc  bc
5154: f8           ret  m
5155: 03           inc  bc
5156: f8           ret  m
5157: 03           inc  bc
5158: f8           ret  m
5159: fc 48 fd     call m,$FD48
515c: 48           ld   c,b
515d: 2e e8        ld   l,$E8
515f: 2f           cpl
5160: e8           ret  pe
5161: 02           ld   (bc),a
5162: 04           inc  b
5163: 6a           ld   l,d
5164: fa 6b fa     jp   m,$FA6B
5167: 6e           ld   l,(hl)
5168: fa 6f fa     jp   m,$FA6F
516b: 68           ld   l,b
516c: fa 69 fa     jp   m,$FA69
516f: 6c           ld   l,h
5170: fa 6d fa     jp   m,$FA6D
5173: 06 04        ld   b,$04
5175: 00           nop
5176: e8           ret  pe
5177: 00           nop
5178: e8           ret  pe
5179: e6 ec        and  $EC
517b: e7           rst  $20
517c: ec 00 e8     call pe,$E800
517f: 00           nop
5180: e8           ret  pe
5181: e4 ec e5     call po,$E5EC
5184: ec da ec     call pe,$ECDA
5187: db ec        in   a,($EC)
5189: de ec        sbc  a,$EC
518b: df           rst  $18
518c: ec d8 ec     call pe,$ECD8
518f: d9           exx
5190: ec dc ec     call pe,$ECDC
5193: dd           db   $dd
5194: ec d2 ec     call pe,$ECD2
5197: d3 ec        out  ($EC),a
5199: d6 ec        sub  $EC
519b: d7           rst  $10
519c: ec d0 ec     call pe,$ECD0
519f: d1           pop  de
51a0: ec d4 ec     call pe,$ECD4
51a3: d5           push de
51a4: ec 05 02     call pe,$0205
51a7: 00           nop
51a8: e8           ret  pe
51a9: 00           nop
51aa: e8           ret  pe
51ab: ea ec eb     jp   pe,$EBEC
51ae: ec e8 ec     call pe,$ECE8
51b1: e9           jp   (hl)
51b2: ec e2 ec     call pe,$ECE2
51b5: e3           ex   (sp),hl
51b6: ec e0 ec     call pe,$ECE0
51b9: e1           pop  hl
51ba: ec 05 02     call pe,$0205
51bd: 54           ld   d,h
51be: cc 03 cc     call z,$CC03
51c1: f2 cc f3     jp   p,$F3CC
51c4: cc f0 cc     call z,$CCF0
51c7: f1           pop  af
51c8: cc ee cc     call z,$CCEE
51cb: ef           rst  $28
51cc: cc ec cc     call z,$CCEC
51cf: ed           db   $ed
51d0: cc 05 09     call z,$0905
51d3: 98           sbc  a,b
51d4: 9c           sbc  a,h
51d5: 0a           ld   a,(bc)
51d6: 9c           sbc  a,h
51d7: 7c           ld   a,h
51d8: cc 92 cc     call z,$CC92
51db: 91           sub  c
51dc: cc 93 cc     call z,$CC93
51df: 92           sub  d
51e0: cc 7e cc     call z,$CC7E
51e3: 0b           dec  bc
51e4: 9c           sbc  a,h
51e5: 98           sbc  a,b
51e6: 9c           sbc  a,h
51e7: 0a           ld   a,(bc)
51e8: 9c           sbc  a,h
51e9: 7c           ld   a,h
51ea: cc 93 cc     call z,$CC93
51ed: 93           sub  e
51ee: cc 92 cc     call z,$CC92
51f1: 91           sub  c
51f2: cc 7e cc     call z,$CC7E
51f5: 0b           dec  bc
51f6: 9c           sbc  a,h
51f7: 98           sbc  a,b
51f8: 9c           sbc  a,h
51f9: 0a           ld   a,(bc)
51fa: 9c           sbc  a,h
51fb: 7a           ld   a,d
51fc: cc 7b cc     call z,$CC7B
51ff: 7b           ld   a,e
5200: cc 7b cc     call z,$CC7B
5203: 7b           ld   a,e
5204: cc 81 cc     call z,$CC81
5207: 94           sub  h
5208: 9c           sbc  a,h
5209: 98           sbc  a,b
520a: 9c           sbc  a,h
520b: 0a           ld   a,(bc)
520c: 9c           sbc  a,h
520d: 0a           ld   a,(bc)
520e: 9c           sbc  a,h
520f: 0a           ld   a,(bc)
5210: 9c           sbc  a,h
5211: 0a           ld   a,(bc)
5212: 9c           sbc  a,h
5213: 0a           ld   a,(bc)
5214: 9c           sbc  a,h
5215: 0a           ld   a,(bc)
5216: 9c           sbc  a,h
5217: 0a           ld   a,(bc)
5218: 9c           sbc  a,h
5219: 0a           ld   a,(bc)
521a: 9c           sbc  a,h
521b: 96           sub  (hl)
521c: 9c           sbc  a,h
521d: 97           sub  a
521e: 9c           sbc  a,h
521f: 97           sub  a
5220: 9c           sbc  a,h
5221: 97           sub  a
5222: 9c           sbc  a,h
5223: 97           sub  a
5224: 9c           sbc  a,h
5225: 97           sub  a
5226: 9c           sbc  a,h
5227: 97           sub  a
5228: 9c           sbc  a,h
5229: 97           sub  a
522a: 9c           sbc  a,h
522b: 97           sub  a
522c: 9c           sbc  a,h
522d: 07           rlca
522e: 09           add  hl,bc
522f: 98           sbc  a,b
5230: 9c           sbc  a,h
5231: 0a           ld   a,(bc)
5232: 9c           sbc  a,h
5233: 7c           ld   a,h
5234: cc 91 cc     call z,$CC91
5237: 93           sub  e
5238: cc 92 cc     call z,$CC92
523b: 93           sub  e
523c: cc 7e cc     call z,$CC7E
523f: 0b           dec  bc
5240: 9c           sbc  a,h
5241: 98           sbc  a,b
5242: 9c           sbc  a,h
5243: 0a           ld   a,(bc)
5244: 9c           sbc  a,h
5245: 7c           ld   a,h
5246: cc 8d cc     call z,$CC8D
5249: 8e           adc  a,(hl)
524a: cc 8f cc     call z,$CC8F
524d: 92           sub  d
524e: cc 7e cc     call z,$CC7E
5251: 0b           dec  bc
5252: 9c           sbc  a,h
5253: 98           sbc  a,b
5254: 9c           sbc  a,h
5255: 0a           ld   a,(bc)
5256: 9c           sbc  a,h
5257: 7c           ld   a,h
5258: cc 92 cc     call z,$CC92
525b: 91           sub  c
525c: cc 90 cc     call z,$CC90
525f: 91           sub  c
5260: cc 7e cc     call z,$CC7E
5263: 0b           dec  bc
5264: 9c           sbc  a,h
5265: 98           sbc  a,b
5266: 9c           sbc  a,h
5267: 0a           ld   a,(bc)
5268: 9c           sbc  a,h
5269: 7c           ld   a,h
526a: cc 93 cc     call z,$CC93
526d: 92           sub  d
526e: cc 90 cc     call z,$CC90
5271: 93           sub  e
5272: cc 7e cc     call z,$CC7E
5275: 0b           dec  bc
5276: 9c           sbc  a,h
5277: 98           sbc  a,b
5278: 9c           sbc  a,h
5279: 0a           ld   a,(bc)
527a: 9c           sbc  a,h
527b: 7c           ld   a,h
527c: cc 92 cc     call z,$CC92
527f: 91           sub  c
5280: cc 90 cc     call z,$CC90
5283: 92           sub  d
5284: cc 7e cc     call z,$CC7E
5287: 0b           dec  bc
5288: 9c           sbc  a,h
5289: 98           sbc  a,b
528a: 9c           sbc  a,h
528b: 0a           ld   a,(bc)
528c: 9c           sbc  a,h
528d: 7c           ld   a,h
528e: cc 91 cc     call z,$CC91
5291: 93           sub  e
5292: cc 8c cc     call z,$CC8C
5295: 92           sub  d
5296: cc 7e cc     call z,$CC7E
5299: 0b           dec  bc
529a: 9c           sbc  a,h
529b: 98           sbc  a,b
529c: 9c           sbc  a,h
529d: 0a           ld   a,(bc)
529e: 9c           sbc  a,h
529f: 7c           ld   a,h
52a0: cc 93 cc     call z,$CC93
52a3: 91           sub  c
52a4: cc 92 cc     call z,$CC92
52a7: 91           sub  c
52a8: cc 7e cc     call z,$CC7E
52ab: 0b           dec  bc
52ac: 9c           sbc  a,h
52ad: 05           dec  b
52ae: 0a           ld   a,(bc)
52af: 0e cc        ld   c,$CC
52b1: 0e cc        ld   c,$CC
52b3: 0c           inc  c
52b4: cc 0c cc     call z,$CC0C
52b7: 06 cc        ld   b,$CC
52b9: 06 cc        ld   b,$CC
52bb: 06 cc        ld   b,$CC
52bd: 06 cc        ld   b,$CC
52bf: 06 cc        ld   b,$CC
52c1: 06 cc        ld   b,$CC
52c3: 0e cc        ld   c,$CC
52c5: 0e cc        ld   c,$CC
52c7: 0c           inc  c
52c8: cc bf cc     call z,$CCBF
52cb: 0f           rrca
52cc: cc c6 cc     call z,$CCC6
52cf: c7           rst  $00
52d0: cc 0f cc     call z,$CC0F
52d3: 0f           rrca
52d4: cc 06 cc     call z,$CC06
52d7: 0e cc        ld   c,$CC
52d9: 0e cc        ld   c,$CC
52db: bf           cp   a
52dc: cc 0f cc     call z,$CC0F
52df: 0f           rrca
52e0: cc c4 cc     call z,$CCC4
52e3: c5           push bc
52e4: cc 0f cc     call z,$CC0F
52e7: 0f           rrca
52e8: cc 06 cc     call z,$CC06
52eb: 0e cc        ld   c,$CC
52ed: be           cp   (hl)
52ee: cc 0b cc     call z,$CC0B
52f1: 0b           dec  bc
52f2: cc 0b cc     call z,$CC0B
52f5: 0b           dec  bc
52f6: cc 0b cc     call z,$CC0B
52f9: 0b           dec  bc
52fa: cc 0b cc     call z,$CC0B
52fd: 06 cc        ld   b,$CC
52ff: be           cp   (hl)
5300: cc 0b cc     call z,$CC0B
5303: 0b           dec  bc
5304: cc 0b cc     call z,$CC0B
5307: 0b           dec  bc
5308: cc 0b cc     call z,$CC0B
530b: 0b           dec  bc
530c: cc 0b cc     call z,$CC0B
530f: 0b           dec  bc
5310: cc 00 cc     call z,$CC00
5313: 05           dec  b
5314: 07           rlca
5315: 00           nop
5316: cc 06 cc     call z,$CC06
5319: 06 cc        ld   b,$CC
531b: 06 cc        ld   b,$CC
531d: 06 cc        ld   b,$CC
531f: 06 cc        ld   b,$CC
5321: 00           nop
5322: cc 0e cc     call z,$CC0E
5325: 0e cc        ld   c,$CC
5327: 0c           inc  c
5328: cc 0f cc     call z,$CC0F
532b: 0f           rrca
532c: cc c2 cc     call z,$CCC2
532f: c3 cc 0e     jp   $0ECC
5332: cc 0e cc     call z,$CC0E
5335: 0c           inc  c
5336: cc 0b cc     call z,$CC0B
5339: 0b           dec  bc
533a: cc c0 cc     call z,$CCC0
533d: c1           pop  bc
533e: cc 0e cc     call z,$CC0E
5341: 0e cc        ld   c,$CC
5343: 0c           inc  c
5344: cc 0c cc     call z,$CC0C
5347: 06 cc        ld   b,$CC
5349: 00           nop
534a: cc 00 cc     call z,$CC00
534d: 0e cc        ld   c,$CC
534f: 0e cc        ld   c,$CC
5351: 0c           inc  c
5352: cc 0c cc     call z,$CC0C
5355: 06 cc        ld   b,$CC
5357: 00           nop
5358: cc 00 cc     call z,$CC00
535b: 03           inc  bc
535c: 02           ld   (bc),a
535d: 9e           sbc  a,(hl)
535e: cc 9f cc     call z,$CC9F
5361: 9d           sbc  a,l
5362: 9c           sbc  a,h
5363: 9d           sbc  a,l
5364: 9c           sbc  a,h
5365: 9c           sbc  a,h
5366: 9c           sbc  a,h
5367: 9c           sbc  a,h
5368: 9c           sbc  a,h
5369: 03           inc  bc
536a: 03           inc  bc
536b: ff           rst  $38
536c: b9           cp   c
536d: ff           rst  $38
536e: b9           cp   c
536f: df           rst  $18
5370: b9           cp   c
5371: ff           rst  $38
5372: b9           cp   c
5373: ff           rst  $38
5374: b9           cp   c
5375: d9           exx
5376: b9           cp   c
5377: ff           rst  $38
5378: b9           cp   c
5379: ff           rst  $38
537a: b9           cp   c
537b: d7           rst  $10
537c: b9           cp   c
537d: 05           dec  b
537e: 01 c9 e9     ld   bc,$E9C9
5381: e6 b9        and  $B9
5383: ff           rst  $38
5384: b9           cp   c
5385: ff           rst  $38
5386: b9           cp   c
5387: ff           rst  $38
5388: b9           cp   c
5389: 0b           dec  bc
538a: 03           inc  bc
538b: c9           ret
538c: e9           jp   (hl)
538d: 29           add  hl,hl
538e: e9           jp   (hl)
538f: 2c           inc  l
5390: e9           jp   (hl)
5391: 74           ld   (hl),h
5392: b9           cp   c
5393: c7           rst  $00
5394: e9           jp   (hl)
5395: c8           ret  z
5396: e9           jp   (hl)
5397: ff           rst  $38
5398: b9           cp   c
5399: ff           rst  $38
539a: b9           cp   c
539b: f7           rst  $30
539c: b9           cp   c
539d: f2 b9 f5     jp   p,$F5B9
53a0: b9           cp   c
53a1: f6 b9        or   $B9
53a3: ff           rst  $38
53a4: b9           cp   c
53a5: f3           di
53a6: b9           cp   c
53a7: f4 b9 26     call p,$26B9
53aa: b8           cp   b
53ab: 29           add  hl,hl
53ac: b8           cp   b
53ad: 2a b8 0a     ld   hl,($0AB8)
53b0: b8           cp   b
53b1: 0a           ld   a,(bc)
53b2: b8           cp   b
53b3: 0a           ld   a,(bc)
53b4: b8           cp   b
53b5: 0a           ld   a,(bc)
53b6: b8           cp   b
53b7: 0a           ld   a,(bc)
53b8: b8           cp   b
53b9: 0a           ld   a,(bc)
53ba: b8           cp   b
53bb: 24           inc  h
53bc: b8           cp   b
53bd: 27           daa
53be: b8           cp   b
53bf: 28 b8        jr   z,$5379
53c1: c9           ret
53c2: bd           cp   l
53c3: e5           push hl
53c4: bd           cp   l
53c5: e6 bd        and  $BD
53c7: e3           ex   (sp),hl
53c8: bd           cp   l
53c9: e4 bd c9     call po,$C9BD
53cc: bd           cp   l
53cd: 07           rlca
53ce: 09           add  hl,bc
53cf: c8           ret  z
53d0: cc 06 cc     call z,$CC06
53d3: 06 cc        ld   b,$CC
53d5: 06 cc        ld   b,$CC
53d7: 06 cc        ld   b,$CC
53d9: c9           ret
53da: cc 0d cc     call z,$CC0D
53dd: 0d           dec  c
53de: cc 0d cc     call z,$CC0D
53e1: 9a           sbc  a,d
53e2: 9c           sbc  a,h
53e3: 9b           sbc  a,e
53e4: 9c           sbc  a,h
53e5: 9b           sbc  a,e
53e6: 9c           sbc  a,h
53e7: 99           sbc  a,c
53e8: 9c           sbc  a,h
53e9: 0b           dec  bc
53ea: 9c           sbc  a,h
53eb: 0b           dec  bc
53ec: 9c           sbc  a,h
53ed: 0b           dec  bc
53ee: 9c           sbc  a,h
53ef: 0b           dec  bc
53f0: 9c           sbc  a,h
53f1: 0b           dec  bc
53f2: 9c           sbc  a,h
53f3: 98           sbc  a,b
53f4: 9c           sbc  a,h
53f5: 0a           ld   a,(bc)
53f6: 9c           sbc  a,h
53f7: 95           sub  l
53f8: 9c           sbc  a,h
53f9: 0b           dec  bc
53fa: 9c           sbc  a,h
53fb: 0b           dec  bc
53fc: 9c           sbc  a,h
53fd: 0b           dec  bc
53fe: 9c           sbc  a,h
53ff: 0b           dec  bc
5400: 9c           sbc  a,h
5401: 0b           dec  bc
5402: 9c           sbc  a,h
5403: 0b           dec  bc
5404: 9c           sbc  a,h
5405: 98           sbc  a,b
5406: 9c           sbc  a,h
5407: 0a           ld   a,(bc)
5408: 9c           sbc  a,h
5409: 80           add  a,b
540a: cc 7f cc     call z,$CC7F
540d: 7f           ld   a,a
540e: cc 7f cc     call z,$CC7F
5411: 7f           ld   a,a
5412: cc 7d cc     call z,$CC7D
5415: 0b           dec  bc
5416: 9c           sbc  a,h
5417: 98           sbc  a,b
5418: 9c           sbc  a,h
5419: 0a           ld   a,(bc)
541a: 9c           sbc  a,h
541b: 7c           ld   a,h
541c: cc 92 cc     call z,$CC92
541f: 93           sub  e
5420: cc 92 cc     call z,$CC92
5423: 91           sub  c
5424: cc 7e cc     call z,$CC7E
5427: 0b           dec  bc
5428: 9c           sbc  a,h
5429: 98           sbc  a,b
542a: 9c           sbc  a,h
542b: 0a           ld   a,(bc)
542c: 9c           sbc  a,h
542d: 7c           ld   a,h
542e: cc 91 cc     call z,$CC91
5431: 92           sub  d
5432: cc 93 cc     call z,$CC93
5435: 92           sub  d
5436: cc 7e cc     call z,$CC7E
5439: 0b           dec  bc
543a: 9c           sbc  a,h
543b: 98           sbc  a,b
543c: 9c           sbc  a,h
543d: 0a           ld   a,(bc)
543e: 9c           sbc  a,h
543f: 7c           ld   a,h
5440: cc 93 cc     call z,$CC93
5443: 92           sub  d
5444: cc 91 cc     call z,$CC91
5447: 91           sub  c
5448: cc 7e cc     call z,$CC7E
544b: 0b           dec  bc
544c: 9c           sbc  a,h
544d: 06 02        ld   b,$02
544f: 9e           sbc  a,(hl)
5450: cc 9f cc     call z,$CC9F
5453: 9d           sbc  a,l
5454: 9c           sbc  a,h
5455: 9d           sbc  a,l
5456: 9c           sbc  a,h
5457: 9d           sbc  a,l
5458: 9c           sbc  a,h
5459: 9d           sbc  a,l
545a: 9c           sbc  a,h
545b: 9d           sbc  a,l
545c: 9c           sbc  a,h
545d: 9d           sbc  a,l
545e: 9c           sbc  a,h
545f: 9d           sbc  a,l
5460: 9c           sbc  a,h
5461: 9d           sbc  a,l
5462: 9c           sbc  a,h
5463: 9c           sbc  a,h
5464: 9c           sbc  a,h
5465: 9c           sbc  a,h
5466: 9c           sbc  a,h
5467: 06 06        ld   b,$06
5469: 00           nop
546a: cc 06 cc     call z,$CC06
546d: 06 cc        ld   b,$CC
546f: 06 cc        ld   b,$CC
5471: 06 cc        ld   b,$CC
5473: 06 cc        ld   b,$CC
5475: ab           xor  e
5476: 9c           sbc  a,h
5477: ac           xor  h
5478: 9c           sbc  a,h
5479: 0f           rrca
547a: 9c           sbc  a,h
547b: b4           or   h
547c: 9c           sbc  a,h
547d: b5           or   l
547e: 9c           sbc  a,h
547f: 06 cc        ld   b,$CC
5481: 0d           dec  c
5482: 9c           sbc  a,h
5483: aa           xor  d
5484: 9c           sbc  a,h
5485: b2           or   d
5486: 9c           sbc  a,h
5487: b3           or   e
5488: 9c           sbc  a,h
5489: 0e 9c        ld   c,$9C
548b: 0f           rrca
548c: 9c           sbc  a,h
548d: a8           xor  b
548e: 9c           sbc  a,h
548f: a9           xor  c
5490: 9c           sbc  a,h
5491: b1           or   c
5492: 9c           sbc  a,h
5493: 0e 9c        ld   c,$9C
5495: 0e 9c        ld   c,$9C
5497: 0d           dec  c
5498: 9c           sbc  a,h
5499: a6           and  (hl)
549a: 9c           sbc  a,h
549b: a7           and  a
549c: 9c           sbc  a,h
549d: ae           xor  (hl)
549e: 9c           sbc  a,h
549f: af           xor  a
54a0: 9c           sbc  a,h
54a1: 0e 9c        ld   c,$9C
54a3: 06 cc        ld   b,$CC
54a5: a4           and  h
54a6: 9c           sbc  a,h
54a7: a5           and  l
54a8: 9c           sbc  a,h
54a9: 0c           inc  c
54aa: 9c           sbc  a,h
54ab: ad           xor  l
54ac: 9c           sbc  a,h
54ad: b0           or   b
54ae: 9c           sbc  a,h
54af: 00           nop
54b0: cc 03 06     call z,$0603
54b3: b8           cp   b
54b4: cc 00 cc     call z,$CC00
54b7: 00           nop
54b8: cc 00 cc     call z,$CC00
54bb: 00           nop
54bc: cc 54 cc     call z,$CC54
54bf: 04           inc  b
54c0: cc b9 cc     call z,$CCB9
54c3: b9           cp   c
54c4: cc b9 cc     call z,$CCB9
54c7: b9           cp   c
54c8: cc 03 cc     call z,$CC03
54cb: b6           or   (hl)
54cc: cc b7 cc     call z,$CCB7
54cf: b7           or   a
54d0: cc b7 cc     call z,$CCB7
54d3: b7           or   a
54d4: cc 03 cc     call z,$CC03
54d7: 0a           ld   a,(bc)
54d8: 06 51        ld   b,$51
54da: cc 51 cc     call z,$CC51
54dd: ce cc        adc  a,$CC
54df: 51           ld   d,c
54e0: cc 51 cc     call z,$CC51
54e3: 51           ld   d,c
54e4: cc 02 ef     call z,$EF02
54e7: 03           inc  bc
54e8: ef           rst  $28
54e9: 09           add  hl,bc
54ea: cc 02 ef     call z,$EF02
54ed: 03           inc  bc
54ee: ef           rst  $28
54ef: 00           nop
54f0: cc 00 ef     call z,$EF00
54f3: 01 ef 09     ld   bc,$09EF
54f6: cc 00 ef     call z,$EF00
54f9: 01 ef 00     ld   bc,$00EF
54fc: cc 00 cc     call z,$CC00
54ff: 06 cc        ld   b,$CC
5501: 04           inc  b
5502: cc 06 cc     call z,$CC06
5505: 06 cc        ld   b,$CC
5507: 06 cc        ld   b,$CC
5509: 0b           dec  bc
550a: cc 0b cc     call z,$CC0B
550d: 0c           inc  c
550e: cc 0c cc     call z,$CC0C
5511: 0c           inc  c
5512: cc 06 cc     call z,$CC06
5515: 0b           dec  bc
5516: cc 0b cc     call z,$CC0B
5519: 0c           inc  c
551a: cc 0c cc     call z,$CC0C
551d: 0c           inc  c
551e: cc 06 cc     call z,$CC06
5521: 0b           dec  bc
5522: cc 0b cc     call z,$CC0B
5525: 0c           inc  c
5526: cc cc cc     call z,$CCCC
5529: cd cc 06     call $06CC
552c: cc 0b cc     call z,$CC0B
552f: 0b           dec  bc
5530: cc 0c cc     call z,$CC0C
5533: ca cc cb     jp   z,$CBCC
5536: cc 06 cc     call z,$CC06
5539: 0b           dec  bc
553a: cc 0b cc     call z,$CC0B
553d: 0c           inc  c
553e: cc 0c cc     call z,$CC0C
5541: 0c           inc  c
5542: cc 06 cc     call z,$CC06
5545: 0b           dec  bc
5546: cc 0b cc     call z,$CC0B
5549: 0c           inc  c
554a: cc 0c cc     call z,$CC0C
554d: 0c           inc  c
554e: cc 00 cc     call z,$CC00
5551: 02           ld   (bc),a
5552: 02           ld   (bc),a
5553: 02           ld   (bc),a
5554: ef           rst  $28
5555: 03           inc  bc
5556: ef           rst  $28
5557: 00           nop
5558: ef           rst  $28
5559: 01 ef 06     ld   bc,$06EF
555c: 06 00        ld   b,$00
555e: cc 06 cc     call z,$CC06
5561: 06 cc        ld   b,$CC
5563: 06 cc        ld   b,$CC
5565: 06 cc        ld   b,$CC
5567: 06 cc        ld   b,$CC
5569: 02           ld   (bc),a
556a: ec 02 ec     call pe,$EC02
556d: 02           ld   (bc),a
556e: ec 02 ec     call pe,$EC02
5571: 02           ld   (bc),a
5572: ec 06 cc     call pe,$CC06
5575: 02           ld   (bc),a
5576: ec 02 ec     call pe,$EC02
5579: 02           ld   (bc),a
557a: ec 02 ec     call pe,$EC02
557d: 02           ld   (bc),a
557e: ec 06 cc     call pe,$CC06
5581: cf           rst  $08
5582: ec cf ec     call pe,$ECCF
5585: cf           rst  $08
5586: ec cf ec     call pe,$ECCF
5589: cf           rst  $08
558a: ec 06 cc     call pe,$CC06
558d: 09           add  hl,bc
558e: ec 09 ec     call pe,$EC09
5591: 09           add  hl,bc
5592: ec 09 ec     call pe,$EC09
5595: 09           add  hl,bc
5596: ec 06 cc     call pe,$CC06
5599: 09           add  hl,bc
559a: ec 09 ec     call pe,$EC09
559d: 09           add  hl,bc
559e: ec 09 ec     call pe,$EC09
55a1: 09           add  hl,bc
55a2: ec 00 cc     call pe,$CC00
55a5: 01 05 f4     ld   bc,$F405
55a8: cc 09 cc     call z,$CC09
55ab: 09           add  hl,bc
55ac: cc 09 cc     call z,$CC09
55af: 09           add  hl,bc
55b0: cc 03 02     call z,$0203
55b3: b8           cp   b
55b4: cc 03 cc     call z,$CC03
55b7: 05           dec  b
55b8: cc 03 cc     call z,$CC03
55bb: b6           or   (hl)
55bc: cc 03 cc     call z,$CC03
55bf: 08           ex   af,af'
55c0: 08           ex   af,af'
55c1: 03           inc  bc
55c2: f8           ret  m
55c3: 03           inc  bc
55c4: f8           ret  m
55c5: 03           inc  bc
55c6: f8           ret  m
55c7: 43           ld   b,e
55c8: fa 42 fa     jp   m,$FA42
55cb: 42           ld   b,d
55cc: fa 42 fa     jp   m,$FA42
55cf: 41           ld   b,c
55d0: fa 63 fa     jp   m,$FA63
55d3: 64           ld   h,h
55d4: fa 65 fa     jp   m,$FA65
55d7: 07           rlca
55d8: f8           ret  m
55d9: 07           rlca
55da: f8           ret  m
55db: 07           rlca
55dc: f8           ret  m
55dd: 07           rlca
55de: f8           ret  m
55df: 67           ld   h,a
55e0: fa 56 fa     jp   m,$FA56
55e3: 57           ld   d,a
55e4: fa 5a fa     jp   m,$FA5A
55e7: 5b           ld   e,e
55e8: fa 5e fa     jp   m,$FA5E
55eb: 5f           ld   e,a
55ec: fa 07 f8     jp   m,$F807
55ef: 67           ld   h,a
55f0: fa 54 fa     jp   m,$FA54
55f3: 55           ld   d,l
55f4: fa 58 fa     jp   m,$FA58
55f7: 59           ld   e,c
55f8: fa 5c fa     jp   m,$FA5C
55fb: 5d           ld   e,l
55fc: fa 07 f8     jp   m,$F807
55ff: 67           ld   h,a
5600: fa 4e fa     jp   m,$FA4E
5603: 4f           ld   c,a
5604: fa 08 f8     jp   m,$F808
5607: 08           ex   af,af'
5608: f8           ret  m
5609: 52           ld   d,d
560a: fa 53 fa     jp   m,$FA53
560d: 07           rlca
560e: f8           ret  m
560f: 66           ld   h,(hl)
5610: fa 4e fa     jp   m,$FA4E
5613: 4f           ld   c,a
5614: fa 08 f8     jp   m,$F808
5617: 08           ex   af,af'
5618: f8           ret  m
5619: 50           ld   d,b
561a: fa 51 fa     jp   m,$FA51
561d: 62           ld   h,d
561e: fa 03 f8     jp   m,$F803
5621: 46           ld   b,(hl)
5622: fa 47 fa     jp   m,$FA47
5625: 49           ld   c,c
5626: fa 49 fa     jp   m,$FA49
5629: 4c           ld   c,h
562a: fa 4d fa     jp   m,$FA4D
562d: 61           ld   h,c
562e: fa 03 f8     jp   m,$F803
5631: 44           ld   b,h
5632: fa 45 fa     jp   m,$FA45
5635: 48           ld   c,b
5636: fa 48 fa     jp   m,$FA48
5639: 4a           ld   c,d
563a: fa 4b fa     jp   m,$FA4B
563d: 60           ld   h,b
563e: fa 03 f8     jp   m,$F803
5641: 06 0a        ld   b,$0A
5643: fb           ei
5644: cc fa cc     call z,$CCFA
5647: fa cc fa     jp   m,$FACC
564a: cc fa cc     call z,$CCFA
564d: f8           ret  m
564e: cc 06 cc     call z,$CC06
5651: 06 cc        ld   b,$CC
5653: 06 cc        ld   b,$CC
5655: 06 cc        ld   b,$CC
5657: f7           rst  $30
5658: cc 09 cc     call z,$CC09
565b: 09           add  hl,bc
565c: cc 07 cf     call z,$CF07
565f: 08           ex   af,af'
5660: cf           rst  $08
5661: 04           inc  b
5662: cf           rst  $08
5663: 06 cc        ld   b,$CC
5665: 06 cc        ld   b,$CC
5667: 06 cc        ld   b,$CC
5669: 06 cc        ld   b,$CC
566b: f7           rst  $30
566c: cc 09 cc     call z,$CC09
566f: 09           add  hl,bc
5670: cc 05 cf     call z,$CF05
5673: 06 cf        ld   b,$CF
5675: 04           inc  b
5676: cf           rst  $08
5677: 06 cc        ld   b,$CC
5679: 06 cc        ld   b,$CC
567b: 06 cc        ld   b,$CC
567d: 09           add  hl,bc
567e: cf           rst  $08
567f: f7           rst  $30
5680: cc 09 cc     call z,$CC09
5683: 09           add  hl,bc
5684: cc 09 cc     call z,$CC09
5687: 09           add  hl,bc
5688: cc 04 cf     call z,$CF04
568b: 06 cc        ld   b,$CC
568d: 06 cc        ld   b,$CC
568f: 09           add  hl,bc
5690: cf           rst  $08
5691: 00           nop
5692: cc f7 cc     call z,$CCF7
5695: 09           add  hl,bc
5696: cc 09 cc     call z,$CC09
5699: 09           add  hl,bc
569a: cc 09 cc     call z,$CC09
569d: 04           inc  b
569e: cf           rst  $08
569f: 06 cc        ld   b,$CC
56a1: 09           add  hl,bc
56a2: cf           rst  $08
56a3: 00           nop
56a4: cc 00 cc     call z,$CC00
56a7: f5           push af
56a8: cc f6 cc     call z,$CCF6
56ab: f6 cc        or   $CC
56ad: 0b           dec  bc
56ae: cf           rst  $08
56af: f6 cc        or   $CC
56b1: f9           ld   sp,hl
56b2: cc 09 cf     call z,$CF09
56b5: 00           nop
56b6: cc 00 cc     call z,$CC00
56b9: 00           nop
56ba: cc 04 0a     call z,$0A04
56bd: 00           nop
56be: cc 00 cc     call z,$CC00
56c1: 00           nop
56c2: cc 0a cf     call z,$CF0A
56c5: 06 cc        ld   b,$CC
56c7: 06 cc        ld   b,$CC
56c9: 06 cc        ld   b,$CC
56cb: 06 cc        ld   b,$CC
56cd: 06 cc        ld   b,$CC
56cf: 06 cc        ld   b,$CC
56d1: 00           nop
56d2: cc 00 cc     call z,$CC00
56d5: 0a           ld   a,(bc)
56d6: cf           rst  $08
56d7: 06 cc        ld   b,$CC
56d9: 06 cc        ld   b,$CC
56db: 06 cc        ld   b,$CC
56dd: 06 cc        ld   b,$CC
56df: 06 cc        ld   b,$CC
56e1: 06 cc        ld   b,$CC
56e3: 06 cc        ld   b,$CC
56e5: 00           nop
56e6: cc 0a cf     call z,$CF0A
56e9: 06 cc        ld   b,$CC
56eb: 06 cc        ld   b,$CC
56ed: 06 cc        ld   b,$CC
56ef: 06 cc        ld   b,$CC
56f1: 06 cc        ld   b,$CC
56f3: 06 cc        ld   b,$CC
56f5: 06 cc        ld   b,$CC
56f7: 06 cc        ld   b,$CC
56f9: 0a           ld   a,(bc)
56fa: cf           rst  $08
56fb: 06 cc        ld   b,$CC
56fd: 06 cc        ld   b,$CC
56ff: 06 cc        ld   b,$CC
5701: 06 cc        ld   b,$CC
5703: 06 cc        ld   b,$CC
5705: 06 cc        ld   b,$CC
5707: 06 cc        ld   b,$CC
5709: 06 cc        ld   b,$CC
570b: 06 cc        ld   b,$CC
570d: 05           dec  b
570e: 06 92        ld   b,$92
5710: ab           xor  e
5711: 93           sub  e
5712: ab           xor  e
5713: 00           nop
5714: a8           xor  b
5715: 00           nop
5716: a8           xor  b
5717: 00           nop
5718: a8           xor  b
5719: 00           nop
571a: a8           xor  b
571b: a0           and  b
571c: ab           xor  e
571d: a1           and  c
571e: ab           xor  e
571f: a3           and  e
5720: ab           xor  e
5721: 00           nop
5722: a8           xor  b
5723: 00           nop
5724: a8           xor  b
5725: 00           nop
5726: a8           xor  b
5727: 27           daa
5728: ab           xor  e
5729: a2           and  d
572a: ab           xor  e
572b: 9e           sbc  a,(hl)
572c: ab           xor  e
572d: 9f           sbc  a,a
572e: ab           xor  e
572f: 00           nop
5730: a8           xor  b
5731: 00           nop
5732: a8           xor  b
5733: 25           dec  h
5734: ab           xor  e
5735: 28 ab        jr   z,$56E2
5737: 9a           sbc  a,d
5738: ab           xor  e
5739: 9b           sbc  a,e
573a: ab           xor  e
573b: 9c           sbc  a,h
573c: ab           xor  e
573d: 9d           sbc  a,l
573e: ab           xor  e
573f: 2f           cpl
5740: ab           xor  e
5741: 32 ab 33     ld   ($33AB),a
5744: ab           xor  e
5745: 36 ab        ld   (hl),$AB
5747: 94           sub  h
5748: ab           xor  e
5749: 95           sub  l
574a: ab           xor  e
574b: 01 0f ff     ld   bc,$FF0F
574e: e9           jp   (hl)
574f: ff           rst  $38
5750: e9           jp   (hl)
5751: ff           rst  $38
5752: e9           jp   (hl)
5753: ff           rst  $38
5754: e9           jp   (hl)
5755: ff           rst  $38
5756: e9           jp   (hl)
5757: d7           rst  $10
5758: e9           jp   (hl)
5759: d8           ret  c
575a: e9           jp   (hl)
575b: db e9        in   a,($E9)
575d: dc e9 dd     call c,$DDE9
5760: e9           jp   (hl)
5761: de e9        sbc  a,$E9
5763: e0           ret  po
5764: e9           jp   (hl)
5765: ff           rst  $38
5766: e9           jp   (hl)
5767: ff           rst  $38
5768: e9           jp   (hl)
5769: e7           rst  $20
576a: e9           jp   (hl)
576b: 07           rlca
576c: 05           dec  b
576d: 0a           ld   a,(bc)
576e: b8           cp   b
576f: 40           ld   b,b
5770: e8           ret  pe
5771: 0a           ld   a,(bc)
5772: e8           ret  pe
5773: 0a           ld   a,(bc)
5774: e8           ret  pe
5775: 0a           ld   a,(bc)
5776: e8           ret  pe
5777: 0a           ld   a,(bc)
5778: b8           cp   b
5779: 3b           dec  sp
577a: e8           ret  pe
577b: 3c           inc  a
577c: e8           ret  pe
577d: 3e e8        ld   a,$E8
577f: 14           inc  d
5780: e8           ret  pe
5781: 0a           ld   a,(bc)
5782: b8           cp   b
5783: 39           add  hl,sp
5784: e8           ret  pe
5785: 3a e8 3d     ld   a,($3DE8)
5788: e8           ret  pe
5789: 0a           ld   a,(bc)
578a: e8           ret  pe
578b: 0a           ld   a,(bc)
578c: b8           cp   b
578d: 0a           ld   a,(bc)
578e: e8           ret  pe
578f: 0a           ld   a,(bc)
5790: e8           ret  pe
5791: 2d           dec  l
5792: e8           ret  pe
5793: 24           inc  h
5794: e8           ret  pe
5795: 0a           ld   a,(bc)
5796: b8           cp   b
5797: 0a           ld   a,(bc)
5798: e8           ret  pe
5799: 0a           ld   a,(bc)
579a: e8           ret  pe
579b: 0a           ld   a,(bc)
579c: e8           ret  pe
579d: 2c           inc  l
579e: e8           ret  pe
579f: 0a           ld   a,(bc)
57a0: b8           cp   b
57a1: 0a           ld   a,(bc)
57a2: e8           ret  pe
57a3: 0a           ld   a,(bc)
57a4: e8           ret  pe
57a5: 0a           ld   a,(bc)
57a6: e8           ret  pe
57a7: 2b           dec  hl
57a8: e8           ret  pe
57a9: ff           rst  $38
57aa: b9           cp   c
57ab: ff           rst  $38
57ac: e9           jp   (hl)
57ad: ff           rst  $38
57ae: e9           jp   (hl)
57af: ff           rst  $38
57b0: e9           jp   (hl)
57b1: ff           rst  $38
57b2: e9           jp   (hl)
57b3: 02           ld   (bc),a
57b4: 0c           inc  c
57b5: dd e9        jp   (ix)
57b7: de e9        sbc  a,$E9
57b9: e0           ret  po
57ba: e9           jp   (hl)
57bb: ff           rst  $38
57bc: e9           jp   (hl)
57bd: ff           rst  $38
57be: e9           jp   (hl)
57bf: e7           rst  $20
57c0: e9           jp   (hl)
57c1: e8           ret  pe
57c2: e9           jp   (hl)
57c3: eb           ex   de,hl
57c4: e9           jp   (hl)
57c5: ec e9 ff     call pe,$FFE9
57c8: b9           cp   c
57c9: f0           ret  p
57ca: b9           cp   c
57cb: f1           pop  af
57cc: b9           cp   c
57cd: ff           rst  $38
57ce: b9           cp   c
57cf: ff           rst  $38
57d0: b9           cp   c
57d1: df           rst  $18
57d2: b9           cp   c
57d3: ff           rst  $38
57d4: b9           cp   c
57d5: ff           rst  $38
57d6: e9           jp   (hl)
57d7: e5           push hl
57d8: e9           jp   (hl)
57d9: e6 e9        and  $E9
57db: e9           jp   (hl)
57dc: e9           jp   (hl)
57dd: 98           sbc  a,b
57de: 1f           rra
57df: 98           sbc  a,b
57e0: 1f           rra
57e1: 98           sbc  a,b
57e2: 1f           rra
57e3: 98           sbc  a,b
57e4: 1f           rra
57e5: 01 0c ff     ld   bc,$FF0C
57e8: b9           cp   c
57e9: ff           rst  $38
57ea: b9           cp   c
57eb: d4 b9 ff     call nc,$FFB9
57ee: b9           cp   c
57ef: ff           rst  $38
57f0: b9           cp   c
57f1: ff           rst  $38
57f2: b9           cp   c
57f3: ff           rst  $38
57f4: b9           cp   c
57f5: ff           rst  $38
57f6: b9           cp   c
57f7: d9           exx
57f8: b9           cp   c
57f9: da b9 ff     jp   c,$FFB9
57fc: b9           cp   c
57fd: ff           rst  $38
57fe: b9           cp   c
57ff: 01 12 c9     ld   bc,$C912
5802: bd           cp   l
5803: e1           pop  hl
5804: bd           cp   l
5805: e2 bd e7     jp   po,$E7BD
5808: bd           cp   l
5809: c9           ret
580a: bd           cp   l
580b: c9           ret
580c: bd           cp   l
580d: c9           ret
580e: bd           cp   l
580f: ed           db   $ed
5810: bd           cp   l
5811: ee bd        xor  $BD
5813: c9           ret
5814: bd           cp   l
5815: c9           ret
5816: bd           cp   l
5817: f8           ret  m
5818: bd           cp   l
5819: f9           ld   sp,hl
581a: bd           cp   l
581b: fa bd cb     jp   m,$CBBD
581e: bd           cp   l
581f: c9           ret
5820: bd           cp   l
5821: c9           ret
5822: bd           cp   l
5823: c9           ret
5824: bd           cp   l
5825: 03           inc  bc
5826: 03           inc  bc
5827: 24           inc  h
5828: b8           cp   b
5829: 27           daa
582a: b8           cp   b
582b: 28 b8        jr   z,$57E5
582d: c9           ret
582e: bd           cp   l
582f: e5           push hl
5830: bd           cp   l
5831: e6 bd        and  $BD
5833: e3           ex   (sp),hl
5834: bd           cp   l
5835: e4 bd c9     call po,$C9BD
5838: bd           cp   l
5839: 05           dec  b
583a: 0a           ld   a,(bc)
583b: aa           xor  d
583c: 9f           sbc  a,a
583d: 02           ld   (bc),a
583e: 98           sbc  a,b
583f: 02           ld   (bc),a
5840: 98           sbc  a,b
5841: ac           xor  h
5842: 9f           sbc  a,a
5843: b0           or   b
5844: 9f           sbc  a,a
5845: 02           ld   (bc),a
5846: 98           sbc  a,b
5847: aa           xor  d
5848: 9f           sbc  a,a
5849: 02           ld   (bc),a
584a: 98           sbc  a,b
584b: 02           ld   (bc),a
584c: 98           sbc  a,b
584d: ac           xor  h
584e: 9f           sbc  a,a
584f: aa           xor  d
5850: 9f           sbc  a,a
5851: 02           ld   (bc),a
5852: 98           sbc  a,b
5853: 02           ld   (bc),a
5854: 98           sbc  a,b
5855: ac           xor  h
5856: 9f           sbc  a,a
5857: b0           or   b
5858: 9f           sbc  a,a
5859: 02           ld   (bc),a
585a: 98           sbc  a,b
585b: aa           xor  d
585c: 9f           sbc  a,a
585d: 02           ld   (bc),a
585e: 98           sbc  a,b
585f: 02           ld   (bc),a
5860: 98           sbc  a,b
5861: ac           xor  h
5862: 9f           sbc  a,a
5863: a8           xor  b
5864: 9f           sbc  a,a
5865: a9           xor  c
5866: 9f           sbc  a,a
5867: a9           xor  c
5868: 9f           sbc  a,a
5869: ad           xor  l
586a: 9f           sbc  a,a
586b: b0           or   b
586c: 9f           sbc  a,a
586d: 02           ld   (bc),a
586e: 98           sbc  a,b
586f: a8           xor  b
5870: 9f           sbc  a,a
5871: a9           xor  c
5872: 9f           sbc  a,a
5873: a9           xor  c
5874: 9f           sbc  a,a
5875: ad           xor  l
5876: 9f           sbc  a,a
5877: aa           xor  d
5878: 9f           sbc  a,a
5879: 02           ld   (bc),a
587a: 98           sbc  a,b
587b: 02           ld   (bc),a
587c: 98           sbc  a,b
587d: ac           xor  h
587e: 9f           sbc  a,a
587f: b0           or   b
5880: 9f           sbc  a,a
5881: 02           ld   (bc),a
5882: 98           sbc  a,b
5883: aa           xor  d
5884: 9f           sbc  a,a
5885: 02           ld   (bc),a
5886: 98           sbc  a,b
5887: 02           ld   (bc),a
5888: 98           sbc  a,b
5889: ac           xor  h
588a: 9f           sbc  a,a
588b: a6           and  (hl)
588c: 9f           sbc  a,a
588d: a7           and  a
588e: 9f           sbc  a,a
588f: a7           and  a
5890: 9f           sbc  a,a
5891: ab           xor  e
5892: 9f           sbc  a,a
5893: b0           or   b
5894: 9f           sbc  a,a
5895: 02           ld   (bc),a
5896: 98           sbc  a,b
5897: a6           and  (hl)
5898: 9f           sbc  a,a
5899: a7           and  a
589a: 9f           sbc  a,a
589b: a7           and  a
589c: 9f           sbc  a,a
589d: ab           xor  e
589e: 9f           sbc  a,a
589f: 02           ld   (bc),a
58a0: 0d           dec  c
58a1: 02           ld   (bc),a
58a2: 98           sbc  a,b
58a3: 02           ld   (bc),a
58a4: 98           sbc  a,b
58a5: 02           ld   (bc),a
58a6: 98           sbc  a,b
58a7: 02           ld   (bc),a
58a8: 98           sbc  a,b
58a9: 02           ld   (bc),a
58aa: 98           sbc  a,b
58ab: 02           ld   (bc),a
58ac: 98           sbc  a,b
58ad: 02           ld   (bc),a
58ae: 98           sbc  a,b
58af: 02           ld   (bc),a
58b0: 98           sbc  a,b
58b1: 02           ld   (bc),a
58b2: 98           sbc  a,b
58b3: 02           ld   (bc),a
58b4: 98           sbc  a,b
58b5: 02           ld   (bc),a
58b6: 98           sbc  a,b
58b7: 02           ld   (bc),a
58b8: 98           sbc  a,b
58b9: 03           inc  bc
58ba: f8           ret  m
58bb: ae           xor  (hl)
58bc: 9f           sbc  a,a
58bd: ae           xor  (hl)
58be: 9f           sbc  a,a
58bf: ae           xor  (hl)
58c0: 9f           sbc  a,a
58c1: ae           xor  (hl)
58c2: 9f           sbc  a,a
58c3: b0           or   b
58c4: 9f           sbc  a,a
58c5: b1           or   c
58c6: 9f           sbc  a,a
58c7: b2           or   d
58c8: 9f           sbc  a,a
58c9: b2           or   d
58ca: 9f           sbc  a,a
58cb: b2           or   d
58cc: 9f           sbc  a,a
58cd: b2           or   d
58ce: 9f           sbc  a,a
58cf: b1           or   c
58d0: 9f           sbc  a,a
58d1: b1           or   c
58d2: 9f           sbc  a,a
58d3: 03           inc  bc
58d4: f8           ret  m
58d5: 08           ex   af,af'
58d6: 03           inc  bc
58d7: c2 2f c3     jp   nz,$C32F
58da: 2f           cpl
58db: c3 2f c0     jp   $C02F
58de: 2f           cpl
58df: c1           pop  bc
58e0: 2f           cpl
58e1: c1           pop  bc
58e2: 2f           cpl
58e3: be           cp   (hl)
58e4: 2f           cpl
58e5: bf           cp   a
58e6: 2f           cpl
58e7: bf           cp   a
58e8: 2f           cpl
58e9: bc           cp   h
58ea: 2f           cpl
58eb: bd           cp   l
58ec: 2f           cpl
58ed: bd           cp   l
58ee: 2f           cpl
58ef: ba           cp   d
58f0: 2f           cpl
58f1: bb           cp   e
58f2: 2f           cpl
58f3: bb           cp   e
58f4: 2f           cpl
58f5: b8           cp   b
58f6: 2f           cpl
58f7: b9           cp   c
58f8: 2f           cpl
58f9: b9           cp   c
58fa: 2f           cpl
58fb: b6           or   (hl)
58fc: 2f           cpl
58fd: b7           or   a
58fe: 2f           cpl
58ff: b7           or   a
5900: 2f           cpl
5901: b4           or   h
5902: 2f           cpl
5903: b5           or   l
5904: 2f           cpl
5905: b5           or   l
5906: 2f           cpl
5907: 06 04        ld   b,$04
5909: 00           nop
590a: a8           xor  b
590b: 00           nop
590c: a8           xor  b
590d: e6 ac        and  $AC
590f: e7           rst  $20
5910: ac           xor  h
5911: 00           nop
5912: a8           xor  b
5913: 00           nop
5914: a8           xor  b
5915: e4 ac e5     call po,$E5AC
5918: ac           xor  h
5919: da ac db     jp   c,$DBAC
591c: ac           xor  h
591d: de ac        sbc  a,$AC
591f: df           rst  $18
5920: ac           xor  h
5921: d8           ret  c
5922: ac           xor  h
5923: d9           exx
5924: ac           xor  h
5925: dc ac dd     call c,$DDAC
5928: ac           xor  h
5929: d2 ac d3     jp   nc,$D3AC
592c: ac           xor  h
592d: d6 ac        sub  $AC
592f: d7           rst  $10
5930: ac           xor  h
5931: d0           ret  nc
5932: ac           xor  h
5933: d1           pop  de
5934: ac           xor  h
5935: d4 ac d5     call nc,$D5AC
5938: ac           xor  h
5939: 05           dec  b
593a: 02           ld   (bc),a
593b: 00           nop
593c: a8           xor  b
593d: 00           nop
593e: a8           xor  b
593f: ea ac eb     jp   pe,$EBAC
5942: ac           xor  h
5943: e8           ret  pe
5944: ac           xor  h
5945: e9           jp   (hl)
5946: ac           xor  h
5947: e2 ac e3     jp   po,$E3AC
594a: ac           xor  h
594b: e0           ret  po
594c: ac           xor  h
594d: e1           pop  hl
594e: ac           xor  h
594f: 01 03 96     ld   bc,$9603
5952: ab           xor  e
5953: 97           sub  a
5954: ab           xor  e
5955: 98           sbc  a,b
5956: ab           xor  e
5957: 06 08        ld   b,$08
5959: ee ef        xor  $EF
595b: d4 ef d0     call nc,$D0EF
595e: ef           rst  $28
595f: d0           ret  nc
5960: ef           rst  $28
5961: d0           ret  nc
5962: ef           rst  $28
5963: d0           ret  nc
5964: ef           rst  $28
5965: d0           ret  nc
5966: ef           rst  $28
5967: cf           rst  $08
5968: ef           rst  $28
5969: d2 ef d3     jp   nc,$D3EF
596c: ef           rst  $28
596d: d1           pop  de
596e: ef           rst  $28
596f: d1           pop  de
5970: ef           rst  $28
5971: d1           pop  de
5972: ef           rst  $28
5973: d1           pop  de
5974: ef           rst  $28
5975: d8           ret  c
5976: ef           rst  $28
5977: ce ef        adc  a,$EF
5979: c9           ret
597a: ef           rst  $28
597b: ca ef ca     jp   z,$CAEF
597e: ef           rst  $28
597f: ca ef ca     jp   z,$CAEF
5982: ef           rst  $28
5983: cb ef        set  5,a
5985: d8           ret  c
5986: ef           rst  $28
5987: ce ef        adc  a,$EF
5989: c4 ef c8     call nz,$C8EF
598c: ef           rst  $28
598d: da ef da     jp   c,$DAEF
5990: ef           rst  $28
5991: da ef c7     jp   c,$C7EF
5994: ef           rst  $28
5995: d8           ret  c
5996: ef           rst  $28
5997: ce ef        adc  a,$EF
5999: ee ef        xor  $EF
599b: c4 ef c8     call nz,$C8EF
599e: ef           rst  $28
599f: da ef da     jp   c,$DAEF
59a2: ef           rst  $28
59a3: c7           rst  $00
59a4: ef           rst  $28
59a5: cd ef cc     call $CCEF
59a8: ef           rst  $28
59a9: ee ef        xor  $EF
59ab: ee ef        xor  $EF
59ad: c4 ef c5     call nz,$C5EF
59b0: ef           rst  $28
59b1: c5           push bc
59b2: ef           rst  $28
59b3: c6 ef        add  a,$EF
59b5: cc ef ee     call z,$EEEF
59b8: ef           rst  $28
59b9: 05           dec  b
59ba: 07           rlca
59bb: d2 ef d0     jp   nc,$D0EF
59be: ef           rst  $28
59bf: d0           ret  nc
59c0: ef           rst  $28
59c1: d0           ret  nc
59c2: ef           rst  $28
59c3: d0           ret  nc
59c4: ef           rst  $28
59c5: d0           ret  nc
59c6: ef           rst  $28
59c7: d9           exx
59c8: ef           rst  $28
59c9: d8           ret  c
59ca: ef           rst  $28
59cb: db ef        in   a,($EF)
59cd: db ef        in   a,($EF)
59cf: db ef        in   a,($EF)
59d1: db ef        in   a,($EF)
59d3: d7           rst  $10
59d4: ef           rst  $28
59d5: cc ef d8     call z,$D8EF
59d8: ef           rst  $28
59d9: db ef        in   a,($EF)
59db: db ef        in   a,($EF)
59dd: db ef        in   a,($EF)
59df: d7           rst  $10
59e0: ef           rst  $28
59e1: cc ef ee     call z,$EEEF
59e4: ef           rst  $28
59e5: d8           ret  c
59e6: ef           rst  $28
59e7: db ef        in   a,($EF)
59e9: db ef        in   a,($EF)
59eb: d7           rst  $10
59ec: ef           rst  $28
59ed: cc ef ee     call z,$EEEF
59f0: ef           rst  $28
59f1: ee ef        xor  $EF
59f3: d5           push de
59f4: ef           rst  $28
59f5: d6 ef        sub  $EF
59f7: d6 ef        sub  $EF
59f9: cc ef ee     call z,$EEEF
59fc: ef           rst  $28
59fd: ee ef        xor  $EF
59ff: ee ef        xor  $EF
5a01: 06 07        ld   b,$07
5a03: df           rst  $18
5a04: ef           rst  $28
5a05: d0           ret  nc
5a06: ef           rst  $28
5a07: e3           ex   (sp),hl
5a08: ef           rst  $28
5a09: ca ef ca     jp   z,$CAEF
5a0c: ef           rst  $28
5a0d: ca ef cb     jp   z,$CBEF
5a10: ef           rst  $28
5a11: d8           ret  c
5a12: ef           rst  $28
5a13: db ef        in   a,($EF)
5a15: e2 ef da     jp   po,$DAEF
5a18: ef           rst  $28
5a19: da ef da     jp   c,$DAEF
5a1c: ef           rst  $28
5a1d: c7           rst  $00
5a1e: ef           rst  $28
5a1f: d8           ret  c
5a20: ef           rst  $28
5a21: db ef        in   a,($EF)
5a23: e2 ef da     jp   po,$DAEF
5a26: ef           rst  $28
5a27: da ef da     jp   c,$DAEF
5a2a: ef           rst  $28
5a2b: c7           rst  $00
5a2c: ef           rst  $28
5a2d: d8           ret  c
5a2e: ef           rst  $28
5a2f: db ef        in   a,($EF)
5a31: e0           ret  po
5a32: ef           rst  $28
5a33: e1           pop  hl
5a34: ef           rst  $28
5a35: e1           pop  hl
5a36: ef           rst  $28
5a37: e1           pop  hl
5a38: ef           rst  $28
5a39: e5           push hl
5a3a: ef           rst  $28
5a3b: d8           ret  c
5a3c: ef           rst  $28
5a3d: db ef        in   a,($EF)
5a3f: db ef        in   a,($EF)
5a41: db ef        in   a,($EF)
5a43: db ef        in   a,($EF)
5a45: db ef        in   a,($EF)
5a47: ce ef        adc  a,$EF
5a49: de ef        sbc  a,$EF
5a4b: d6 ef        sub  $EF
5a4d: d6 ef        sub  $EF
5a4f: d6 ef        sub  $EF
5a51: d6 ef        sub  $EF
5a53: d6 ef        sub  $EF
5a55: e4 ef 05     call po,$05EF
5a58: 04           inc  b
5a59: df           rst  $18
5a5a: ef           rst  $28
5a5b: d0           ret  nc
5a5c: ef           rst  $28
5a5d: d0           ret  nc
5a5e: ef           rst  $28
5a5f: cf           rst  $08
5a60: ef           rst  $28
5a61: d8           ret  c
5a62: ef           rst  $28
5a63: db ef        in   a,($EF)
5a65: db ef        in   a,($EF)
5a67: ce ef        adc  a,$EF
5a69: d8           ret  c
5a6a: ef           rst  $28
5a6b: db ef        in   a,($EF)
5a6d: db ef        in   a,($EF)
5a6f: ce ef        adc  a,$EF
5a71: d8           ret  c
5a72: ef           rst  $28
5a73: db ef        in   a,($EF)
5a75: db ef        in   a,($EF)
5a77: ce ef        adc  a,$EF
5a79: de ef        sbc  a,$EF
5a7b: d6 ef        sub  $EF
5a7d: d6 ef        sub  $EF
5a7f: e4 ef 03     call po,$03EF
5a82: 0d           dec  c
5a83: 6e           ld   l,(hl)
5a84: 5d           ld   e,l
5a85: 03           inc  bc
5a86: 58           ld   e,b
5a87: 03           inc  bc
5a88: 58           ld   e,b
5a89: 03           inc  bc
5a8a: 58           ld   e,b
5a8b: 03           inc  bc
5a8c: 58           ld   e,b
5a8d: 03           inc  bc
5a8e: 58           ld   e,b
5a8f: 03           inc  bc
5a90: 58           ld   e,b
5a91: 03           inc  bc
5a92: 58           ld   e,b
5a93: 03           inc  bc
5a94: 58           ld   e,b
5a95: 03           inc  bc
5a96: 58           ld   e,b
5a97: 03           inc  bc
5a98: 58           ld   e,b
5a99: 71           ld   (hl),c
5a9a: 5d           ld   e,l
5a9b: 32 b8 6e     ld   ($6EB8),a
5a9e: 5d           ld   e,l
5a9f: 03           inc  bc
5aa0: 58           ld   e,b
5aa1: 03           inc  bc
5aa2: 58           ld   e,b
5aa3: 03           inc  bc
5aa4: 58           ld   e,b
5aa5: 03           inc  bc
5aa6: 58           ld   e,b
5aa7: 03           inc  bc
5aa8: 58           ld   e,b
5aa9: 03           inc  bc
5aaa: 58           ld   e,b
5aab: 03           inc  bc
5aac: 58           ld   e,b
5aad: 03           inc  bc
5aae: 58           ld   e,b
5aaf: 03           inc  bc
5ab0: 58           ld   e,b
5ab1: 03           inc  bc
5ab2: 58           ld   e,b
5ab3: 71           ld   (hl),c
5ab4: 5d           ld   e,l
5ab5: 30 b8        jr   nc,$5A6F
5ab7: 6c           ld   l,h
5ab8: 5d           ld   e,l
5ab9: 6d           ld   l,l
5aba: 5d           ld   e,l
5abb: 6d           ld   l,l
5abc: 5d           ld   e,l
5abd: 6d           ld   l,l
5abe: 5d           ld   e,l
5abf: 6d           ld   l,l
5ac0: 5d           ld   e,l
5ac1: 6d           ld   l,l
5ac2: 5d           ld   e,l
5ac3: 6d           ld   l,l
5ac4: 5d           ld   e,l
5ac5: 6d           ld   l,l
5ac6: 5d           ld   e,l
5ac7: 6d           ld   l,l
5ac8: 5d           ld   e,l
5ac9: 6d           ld   l,l
5aca: 5d           ld   e,l
5acb: 6d           ld   l,l
5acc: 5d           ld   e,l
5acd: 6f           ld   l,a
5ace: 5d           ld   e,l
5acf: 31 e8 04     ld   sp,$04E8
5ad2: 0d           dec  c
5ad3: 6e           ld   l,(hl)
5ad4: 5d           ld   e,l
5ad5: 03           inc  bc
5ad6: 58           ld   e,b
5ad7: 03           inc  bc
5ad8: 58           ld   e,b
5ad9: 03           inc  bc
5ada: 58           ld   e,b
5adb: 82           add  a,d
5adc: 5d           ld   e,l
5add: 83           add  a,e
5ade: 5d           ld   e,l
5adf: 86           add  a,(hl)
5ae0: 5d           ld   e,l
5ae1: 87           add  a,a
5ae2: 5d           ld   e,l
5ae3: 03           inc  bc
5ae4: 58           ld   e,b
5ae5: 03           inc  bc
5ae6: 58           ld   e,b
5ae7: 03           inc  bc
5ae8: 58           ld   e,b
5ae9: 75           ld   (hl),l
5aea: 5d           ld   e,l
5aeb: 72           ld   (hl),d
5aec: 5d           ld   e,l
5aed: 6e           ld   l,(hl)
5aee: 5d           ld   e,l
5aef: 03           inc  bc
5af0: 58           ld   e,b
5af1: 03           inc  bc
5af2: 58           ld   e,b
5af3: 03           inc  bc
5af4: 58           ld   e,b
5af5: 80           add  a,b
5af6: 5d           ld   e,l
5af7: 81           add  a,c
5af8: 5d           ld   e,l
5af9: 84           add  a,h
5afa: 5d           ld   e,l
5afb: 85           add  a,l
5afc: 5d           ld   e,l
5afd: 03           inc  bc
5afe: 58           ld   e,b
5aff: 03           inc  bc
5b00: 58           ld   e,b
5b01: 03           inc  bc
5b02: 58           ld   e,b
5b03: 03           inc  bc
5b04: 58           ld   e,b
5b05: 0a           ld   a,(bc)
5b06: 58           ld   e,b
5b07: 6e           ld   l,(hl)
5b08: 5d           ld   e,l
5b09: 03           inc  bc
5b0a: 58           ld   e,b
5b0b: 03           inc  bc
5b0c: 58           ld   e,b
5b0d: 03           inc  bc
5b0e: 58           ld   e,b
5b0f: 7a           ld   a,d
5b10: 5d           ld   e,l
5b11: 7b           ld   a,e
5b12: 5d           ld   e,l
5b13: 7e           ld   a,(hl)
5b14: 5d           ld   e,l
5b15: 7f           ld   a,a
5b16: 5d           ld   e,l
5b17: 03           inc  bc
5b18: 58           ld   e,b
5b19: 03           inc  bc
5b1a: 58           ld   e,b
5b1b: 03           inc  bc
5b1c: 58           ld   e,b
5b1d: 77           ld   (hl),a
5b1e: 5d           ld   e,l
5b1f: 6d           ld   l,l
5b20: 5d           ld   e,l
5b21: 6e           ld   l,(hl)
5b22: 5d           ld   e,l
5b23: 03           inc  bc
5b24: 58           ld   e,b
5b25: 03           inc  bc
5b26: 58           ld   e,b
5b27: 03           inc  bc
5b28: 58           ld   e,b
5b29: 78           ld   a,b
5b2a: 5d           ld   e,l
5b2b: 79           ld   a,c
5b2c: 5d           ld   e,l
5b2d: 7c           ld   a,h
5b2e: 5d           ld   e,l
5b2f: 7d           ld   a,l
5b30: 5d           ld   e,l
5b31: 03           inc  bc
5b32: 58           ld   e,b
5b33: 03           inc  bc
5b34: 58           ld   e,b
5b35: 03           inc  bc
5b36: 58           ld   e,b
5b37: 71           ld   (hl),c
5b38: 5d           ld   e,l
5b39: d6 b9        sub  $B9
5b3b: 04           inc  b
5b3c: 0d           dec  c
5b3d: 20 e8        jr   nz,$5B27
5b3f: 1d           dec  e
5b40: b8           cp   b
5b41: 25           dec  h
5b42: b8           cp   b
5b43: 0a           ld   a,(bc)
5b44: b8           cp   b
5b45: 0a           ld   a,(bc)
5b46: b8           cp   b
5b47: 0a           ld   a,(bc)
5b48: b8           cp   b
5b49: 0a           ld   a,(bc)
5b4a: b8           cp   b
5b4b: 0a           ld   a,(bc)
5b4c: b8           cp   b
5b4d: 0a           ld   a,(bc)
5b4e: b8           cp   b
5b4f: 2c           inc  l
5b50: b8           cp   b
5b51: 17           rla
5b52: b8           cp   b
5b53: 0a           ld   a,(bc)
5b54: b8           cp   b
5b55: 30 b8        jr   nc,$5B0F
5b57: 70           ld   (hl),b
5b58: 5d           ld   e,l
5b59: 72           ld   (hl),d
5b5a: 5d           ld   e,l
5b5b: 72           ld   (hl),d
5b5c: 5d           ld   e,l
5b5d: 72           ld   (hl),d
5b5e: 5d           ld   e,l
5b5f: 72           ld   (hl),d
5b60: 5d           ld   e,l
5b61: 72           ld   (hl),d
5b62: 5d           ld   e,l
5b63: 72           ld   (hl),d
5b64: 5d           ld   e,l
5b65: 72           ld   (hl),d
5b66: 5d           ld   e,l
5b67: 72           ld   (hl),d
5b68: 5d           ld   e,l
5b69: 72           ld   (hl),d
5b6a: 5d           ld   e,l
5b6b: 72           ld   (hl),d
5b6c: 5d           ld   e,l
5b6d: 73           ld   (hl),e
5b6e: 5d           ld   e,l
5b6f: 31 b8 6e     ld   sp,$6EB8
5b72: 5d           ld   e,l
5b73: 03           inc  bc
5b74: 58           ld   e,b
5b75: 03           inc  bc
5b76: 58           ld   e,b
5b77: 03           inc  bc
5b78: 58           ld   e,b
5b79: 03           inc  bc
5b7a: 58           ld   e,b
5b7b: 03           inc  bc
5b7c: 58           ld   e,b
5b7d: 03           inc  bc
5b7e: 58           ld   e,b
5b7f: 03           inc  bc
5b80: 58           ld   e,b
5b81: 03           inc  bc
5b82: 58           ld   e,b
5b83: 03           inc  bc
5b84: 58           ld   e,b
5b85: 03           inc  bc
5b86: 58           ld   e,b
5b87: 71           ld   (hl),c
5b88: 5d           ld   e,l
5b89: ff           rst  $38
5b8a: b9           cp   c
5b8b: 6e           ld   l,(hl)
5b8c: 5d           ld   e,l
5b8d: 03           inc  bc
5b8e: 58           ld   e,b
5b8f: 03           inc  bc
5b90: 58           ld   e,b
5b91: 03           inc  bc
5b92: 58           ld   e,b
5b93: 03           inc  bc
5b94: 58           ld   e,b
5b95: 03           inc  bc
5b96: 58           ld   e,b
5b97: 03           inc  bc
5b98: 58           ld   e,b
5b99: 03           inc  bc
5b9a: 58           ld   e,b
5b9b: 03           inc  bc
5b9c: 58           ld   e,b
5b9d: 03           inc  bc
5b9e: 58           ld   e,b
5b9f: 03           inc  bc
5ba0: 58           ld   e,b
5ba1: 71           ld   (hl),c
5ba2: 5d           ld   e,l
5ba3: e0           ret  po
5ba4: bd           cp   l
5ba5: 04           inc  b
5ba6: 08           ex   af,af'
5ba7: c9           ret
5ba8: bd           cp   l
5ba9: c9           ret
5baa: bd           cp   l
5bab: e3           ex   (sp),hl
5bac: bd           cp   l
5bad: e4 bd c9     call po,$C9BD
5bb0: bd           cp   l
5bb1: e8           ret  pe
5bb2: bd           cp   l
5bb3: e9           jp   (hl)
5bb4: bd           cp   l
5bb5: c9           ret
5bb6: bd           cp   l
5bb7: 72           ld   (hl),d
5bb8: 5d           ld   e,l
5bb9: 72           ld   (hl),d
5bba: 5d           ld   e,l
5bbb: 72           ld   (hl),d
5bbc: 5d           ld   e,l
5bbd: 72           ld   (hl),d
5bbe: 5d           ld   e,l
5bbf: 72           ld   (hl),d
5bc0: 5d           ld   e,l
5bc1: 72           ld   (hl),d
5bc2: 5d           ld   e,l
5bc3: 72           ld   (hl),d
5bc4: 5d           ld   e,l
5bc5: 72           ld   (hl),d
5bc6: 5d           ld   e,l
5bc7: 0a           ld   a,(bc)
5bc8: 58           ld   e,b
5bc9: 0a           ld   a,(bc)
5bca: 58           ld   e,b
5bcb: 0a           ld   a,(bc)
5bcc: 58           ld   e,b
5bcd: 0a           ld   a,(bc)
5bce: 58           ld   e,b
5bcf: 0a           ld   a,(bc)
5bd0: 58           ld   e,b
5bd1: 0a           ld   a,(bc)
5bd2: 58           ld   e,b
5bd3: 0a           ld   a,(bc)
5bd4: 58           ld   e,b
5bd5: 0a           ld   a,(bc)
5bd6: 58           ld   e,b
5bd7: 6d           ld   l,l
5bd8: 5d           ld   e,l
5bd9: 6d           ld   l,l
5bda: 5d           ld   e,l
5bdb: 6d           ld   l,l
5bdc: 5d           ld   e,l
5bdd: 6d           ld   l,l
5bde: 5d           ld   e,l
5bdf: 6d           ld   l,l
5be0: 5d           ld   e,l
5be1: 6d           ld   l,l
5be2: 5d           ld   e,l
5be3: 6d           ld   l,l
5be4: 5d           ld   e,l
5be5: 6d           ld   l,l
5be6: 5d           ld   e,l
5be7: 05           dec  b
5be8: 04           inc  b
5be9: 00           nop
5bea: 28 f6        jr   z,$5BE2
5bec: 2f           cpl
5bed: f7           rst  $30
5bee: 2f           cpl
5bef: b3           or   e
5bf0: 2f           cpl
5bf1: f8           ret  m
5bf2: 2f           cpl
5bf3: f4 2f f5     call p,$F52F
5bf6: 2f           cpl
5bf7: f9           ld   sp,hl
5bf8: 2f           cpl
5bf9: 00           nop
5bfa: 28 f2        jr   z,$5BEE
5bfc: 2f           cpl
5bfd: f3           di
5bfe: 2f           cpl
5bff: fa 2f 00     jp   m,$002F
5c02: 28 f0        jr   z,$5BF4
5c04: 2f           cpl
5c05: f1           pop  af
5c06: 2f           cpl
5c07: 00           nop
5c08: 28 00        jr   z,$5C0A
5c0a: 28 f0        jr   z,$5BFC
5c0c: 2f           cpl
5c0d: f1           pop  af
5c0e: 2f           cpl
5c0f: 00           nop
5c10: 28 03        jr   z,$5C15
5c12: 09           add  hl,bc
5c13: ac           xor  h
5c14: ae           xor  (hl)
5c15: 62           ld   h,d
5c16: ae           xor  (hl)
5c17: 63           ld   h,e
5c18: ae           xor  (hl)
5c19: 66           ld   h,(hl)
5c1a: ae           xor  (hl)
5c1b: 67           ld   h,a
5c1c: ae           xor  (hl)
5c1d: 68           ld   l,b
5c1e: ae           xor  (hl)
5c1f: 69           ld   l,c
5c20: ae           xor  (hl)
5c21: 6c           ld   l,h
5c22: ae           xor  (hl)
5c23: 6d           ld   l,l
5c24: ae           xor  (hl)
5c25: 60           ld   h,b
5c26: ae           xor  (hl)
5c27: 60           ld   h,b
5c28: ae           xor  (hl)
5c29: 60           ld   h,b
5c2a: ae           xor  (hl)
5c2b: 60           ld   h,b
5c2c: ae           xor  (hl)
5c2d: 65           ld   h,l
5c2e: ae           xor  (hl)
5c2f: 62           ld   h,d
5c30: ae           xor  (hl)
5c31: 63           ld   h,e
5c32: ae           xor  (hl)
5c33: 66           ld   h,(hl)
5c34: ae           xor  (hl)
5c35: 67           ld   h,a
5c36: ae           xor  (hl)
5c37: 60           ld   h,b
5c38: ae           xor  (hl)
5c39: 60           ld   h,b
5c3a: ae           xor  (hl)
5c3b: 60           ld   h,b
5c3c: ae           xor  (hl)
5c3d: 60           ld   h,b
5c3e: ae           xor  (hl)
5c3f: 60           ld   h,b
5c40: ae           xor  (hl)
5c41: 60           ld   h,b
5c42: ae           xor  (hl)
5c43: 60           ld   h,b
5c44: ae           xor  (hl)
5c45: 60           ld   h,b
5c46: ae           xor  (hl)
5c47: 65           ld   h,l
5c48: ae           xor  (hl)
5c49: 05           dec  b
5c4a: 08           ex   af,af'
5c4b: 00           nop
5c4c: 28 f6        jr   z,$5C44
5c4e: 2f           cpl
5c4f: f7           rst  $30
5c50: 2f           cpl
5c51: b3           or   e
5c52: 2f           cpl
5c53: 00           nop
5c54: 28 f6        jr   z,$5C4C
5c56: 2f           cpl
5c57: f7           rst  $30
5c58: 2f           cpl
5c59: b3           or   e
5c5a: 2f           cpl
5c5b: f8           ret  m
5c5c: 2f           cpl
5c5d: f4 2f f5     call p,$F52F
5c60: 2f           cpl
5c61: f9           ld   sp,hl
5c62: 2f           cpl
5c63: f8           ret  m
5c64: 2f           cpl
5c65: f4 2f f5     call p,$F52F
5c68: 2f           cpl
5c69: f9           ld   sp,hl
5c6a: 2f           cpl
5c6b: 00           nop
5c6c: 28 f2        jr   z,$5C60
5c6e: 2f           cpl
5c6f: f3           di
5c70: 2f           cpl
5c71: fa 2f 00     jp   m,$002F
5c74: 28 f2        jr   z,$5C68
5c76: 2f           cpl
5c77: f3           di
5c78: 2f           cpl
5c79: fa 2f 00     jp   m,$002F
5c7c: 28 f0        jr   z,$5C6E
5c7e: 2f           cpl
5c7f: f1           pop  af
5c80: 2f           cpl
5c81: 00           nop
5c82: 28 00        jr   z,$5C84
5c84: 28 f0        jr   z,$5C76
5c86: 2f           cpl
5c87: f1           pop  af
5c88: 2f           cpl
5c89: 00           nop
5c8a: 28 00        jr   z,$5C8C
5c8c: 28 f0        jr   z,$5C7E
5c8e: 2f           cpl
5c8f: f1           pop  af
5c90: 2f           cpl
5c91: 00           nop
5c92: 28 00        jr   z,$5C94
5c94: 28 f0        jr   z,$5C86
5c96: 2f           cpl
5c97: f1           pop  af
5c98: 2f           cpl
5c99: 00           nop
5c9a: 28 04        jr   z,$5CA0
5c9c: 04           inc  b
5c9d: 0f           rrca
5c9e: b8           cp   b
5c9f: 4a           ld   c,d
5ca0: b8           cp   b
5ca1: 4b           ld   c,e
5ca2: b8           cp   b
5ca3: 4f           ld   c,a
5ca4: b8           cp   b
5ca5: 4c           ld   c,h
5ca6: b8           cp   b
5ca7: 48           ld   c,b
5ca8: b8           cp   b
5ca9: 49           ld   c,c
5caa: b8           cp   b
5cab: 4d           ld   c,l
5cac: b8           cp   b
5cad: 0f           rrca
5cae: b8           cp   b
5caf: 46           ld   b,(hl)
5cb0: b8           cp   b
5cb1: 47           ld   b,a
5cb2: b8           cp   b
5cb3: 4e           ld   c,(hl)
5cb4: b8           cp   b
5cb5: 0f           rrca
5cb6: b8           cp   b
5cb7: 44           ld   b,h
5cb8: b8           cp   b
5cb9: 45           ld   b,l
5cba: b8           cp   b
5cbb: 0f           rrca
5cbc: b8           cp   b
5cbd: 04           inc  b
5cbe: 04           inc  b
5cbf: 67           ld   h,a
5cc0: ae           xor  (hl)
5cc1: 43           ld   b,e
5cc2: ae           xor  (hl)
5cc3: 46           ld   b,(hl)
5cc4: ae           xor  (hl)
5cc5: 47           ld   b,a
5cc6: ae           xor  (hl)
5cc7: 17           rla
5cc8: ae           xor  (hl)
5cc9: 66           ld   h,(hl)
5cca: ae           xor  (hl)
5ccb: 44           ld   b,h
5ccc: ae           xor  (hl)
5ccd: 45           ld   b,l
5cce: ae           xor  (hl)
5ccf: 17           rla
5cd0: ae           xor  (hl)
5cd1: 17           rla
5cd2: ae           xor  (hl)
5cd3: 65           ld   h,l
5cd4: ae           xor  (hl)
5cd5: 3f           ccf
5cd6: ae           xor  (hl)
5cd7: 17           rla
5cd8: ae           xor  (hl)
5cd9: 17           rla
5cda: ae           xor  (hl)
5cdb: 17           rla
5cdc: ae           xor  (hl)
5cdd: 64           ld   h,h
5cde: ae           xor  (hl)
5cdf: 04           inc  b
5ce0: 05           dec  b
5ce1: 22 ae 23     ld   ($23AE),hl
5ce4: ae           xor  (hl)
5ce5: 26 ae        ld   h,$AE
5ce7: 62           ld   h,d
5ce8: ae           xor  (hl)
5ce9: 63           ld   h,e
5cea: ae           xor  (hl)
5ceb: 20 ae        jr   nz,$5C9B
5ced: 21 ae 60     ld   hl,$60AE
5cf0: ae           xor  (hl)
5cf1: 61           ld   h,c
5cf2: ae           xor  (hl)
5cf3: 17           rla
5cf4: ae           xor  (hl)
5cf5: 1a           ld   a,(de)
5cf6: ae           xor  (hl)
5cf7: 5e           ld   e,(hl)
5cf8: ae           xor  (hl)
5cf9: 5f           ld   e,a
5cfa: ae           xor  (hl)
5cfb: 17           rla
5cfc: ae           xor  (hl)
5cfd: 17           rla
5cfe: ae           xor  (hl)
5cff: 5c           ld   e,h
5d00: ae           xor  (hl)
5d01: 5d           ld   e,l
5d02: ae           xor  (hl)
5d03: 17           rla
5d04: ae           xor  (hl)
5d05: 17           rla
5d06: ae           xor  (hl)
5d07: 17           rla
5d08: ae           xor  (hl)
5d09: 04           inc  b
5d0a: 04           inc  b
5d0b: 17           rla
5d0c: ae           xor  (hl)
5d0d: 17           rla
5d0e: ae           xor  (hl)
5d0f: 17           rla
5d10: ae           xor  (hl)
5d11: 5b           ld   e,e
5d12: ae           xor  (hl)
5d13: 17           rla
5d14: ae           xor  (hl)
5d15: 17           rla
5d16: ae           xor  (hl)
5d17: 5a           ld   e,d
5d18: ae           xor  (hl)
5d19: 35           dec  (hl)
5d1a: ae           xor  (hl)
5d1b: 17           rla
5d1c: ae           xor  (hl)
5d1d: 59           ld   e,c
5d1e: ae           xor  (hl)
5d1f: 2e ae        ld   l,$AE
5d21: 2f           cpl
5d22: ae           xor  (hl)
5d23: 58           ld   e,b
5d24: ae           xor  (hl)
5d25: 29           add  hl,hl
5d26: ae           xor  (hl)
5d27: 2c           inc  l
5d28: ae           xor  (hl)
5d29: 2d           dec  l
5d2a: ae           xor  (hl)
5d2b: 04           inc  b
5d2c: 05           dec  b
5d2d: 56           ld   d,(hl)
5d2e: ae           xor  (hl)
5d2f: 57           ld   d,a
5d30: ae           xor  (hl)
5d31: 17           rla
5d32: ae           xor  (hl)
5d33: 17           rla
5d34: ae           xor  (hl)
5d35: 17           rla
5d36: ae           xor  (hl)
5d37: 20 ae        jr   nz,$5CE7
5d39: 54           ld   d,h
5d3a: ae           xor  (hl)
5d3b: 55           ld   d,l
5d3c: ae           xor  (hl)
5d3d: 17           rla
5d3e: ae           xor  (hl)
5d3f: 17           rla
5d40: ae           xor  (hl)
5d41: 1a           ld   a,(de)
5d42: ae           xor  (hl)
5d43: 1b           dec  de
5d44: ae           xor  (hl)
5d45: 52           ld   d,d
5d46: ae           xor  (hl)
5d47: 53           ld   d,e
5d48: ae           xor  (hl)
5d49: 17           rla
5d4a: ae           xor  (hl)
5d4b: 18 ae        jr   $5CFB
5d4d: 19           add  hl,de
5d4e: ae           xor  (hl)
5d4f: 1c           inc  e
5d50: ae           xor  (hl)
5d51: 50           ld   d,b
5d52: ae           xor  (hl)
5d53: 51           ld   d,c
5d54: ae           xor  (hl)
5d55: 04           inc  b
5d56: 0e 4b        ld   c,$4B
5d58: ae           xor  (hl)
5d59: 32 ae 33     ld   ($33AE),a
5d5c: ae           xor  (hl)
5d5d: 36 ae        ld   (hl),$AE
5d5f: 37           scf
5d60: ae           xor  (hl)
5d61: 42           ld   b,d
5d62: ae           xor  (hl)
5d63: 43           ld   b,e
5d64: ae           xor  (hl)
5d65: 46           ld   b,(hl)
5d66: ae           xor  (hl)
5d67: 47           ld   b,a
5d68: ae           xor  (hl)
5d69: 22 ae 23     ld   ($23AE),hl
5d6c: ae           xor  (hl)
5d6d: 26 ae        ld   h,$AE
5d6f: 27           daa
5d70: ae           xor  (hl)
5d71: 4f           ld   c,a
5d72: ae           xor  (hl)
5d73: 49           ld   c,c
5d74: ae           xor  (hl)
5d75: 30 ae        jr   nc,$5D25
5d77: 31 ae 34     ld   sp,$34AE
5d7a: ae           xor  (hl)
5d7b: 35           dec  (hl)
5d7c: ae           xor  (hl)
5d7d: 40           ld   b,b
5d7e: ae           xor  (hl)
5d7f: 41           ld   b,c
5d80: ae           xor  (hl)
5d81: 44           ld   b,h
5d82: ae           xor  (hl)
5d83: 45           ld   b,l
5d84: ae           xor  (hl)
5d85: 20 ae        jr   nz,$5D35
5d87: 21 ae 24     ld   hl,$24AE
5d8a: ae           xor  (hl)
5d8b: 25           dec  h
5d8c: ae           xor  (hl)
5d8d: 4d           ld   c,l
5d8e: ae           xor  (hl)
5d8f: 4a           ld   c,d
5d90: ae           xor  (hl)
5d91: 2a ae 2b     ld   hl,($2BAE)
5d94: ae           xor  (hl)
5d95: 2e ae        ld   l,$AE
5d97: 2f           cpl
5d98: ae           xor  (hl)
5d99: 3a ae 3b     ld   a,($3BAE)
5d9c: ae           xor  (hl)
5d9d: 3e ae        ld   a,$AE
5d9f: 3f           ccf
5da0: ae           xor  (hl)
5da1: 1a           ld   a,(de)
5da2: ae           xor  (hl)
5da3: 1b           dec  de
5da4: ae           xor  (hl)
5da5: 1e ae        ld   e,$AE
5da7: 1f           rra
5da8: ae           xor  (hl)
5da9: 4e           ld   c,(hl)
5daa: ae           xor  (hl)
5dab: 48           ld   c,b
5dac: ae           xor  (hl)
5dad: 28 ae        jr   z,$5D5D
5daf: 29           add  hl,hl
5db0: ae           xor  (hl)
5db1: 2c           inc  l
5db2: ae           xor  (hl)
5db3: 2d           dec  l
5db4: ae           xor  (hl)
5db5: 38 ae        jr   c,$5D65
5db7: 39           add  hl,sp
5db8: ae           xor  (hl)
5db9: 3c           inc  a
5dba: ae           xor  (hl)
5dbb: 3d           dec  a
5dbc: ae           xor  (hl)
5dbd: 18 ae        jr   $5D6D
5dbf: 19           add  hl,de
5dc0: ae           xor  (hl)
5dc1: 1c           inc  e
5dc2: ae           xor  (hl)
5dc3: 1d           dec  e
5dc4: ae           xor  (hl)
5dc5: 4c           ld   c,h
5dc6: ae           xor  (hl)
5dc7: 02           ld   (bc),a
5dc8: 0d           dec  c
5dc9: 17           rla
5dca: ae           xor  (hl)
5dcb: a9           xor  c
5dcc: ae           xor  (hl)
5dcd: 9e           sbc  a,(hl)
5dce: ae           xor  (hl)
5dcf: 9f           sbc  a,a
5dd0: ae           xor  (hl)
5dd1: a0           and  b
5dd2: ae           xor  (hl)
5dd3: a1           and  c
5dd4: ae           xor  (hl)
5dd5: a2           and  d
5dd6: ae           xor  (hl)
5dd7: a3           and  e
5dd8: ae           xor  (hl)
5dd9: a4           and  h
5dda: ae           xor  (hl)
5ddb: a5           and  l
5ddc: ae           xor  (hl)
5ddd: aa           xor  d
5dde: ae           xor  (hl)
5ddf: 17           rla
5de0: ae           xor  (hl)
5de1: 17           rla
5de2: ae           xor  (hl)
5de3: 9c           sbc  a,h
5de4: ae           xor  (hl)
5de5: 9d           sbc  a,l
5de6: ae           xor  (hl)
5de7: 1c           inc  e
5de8: ae           xor  (hl)
5de9: 1d           dec  e
5dea: ae           xor  (hl)
5deb: 28 ae        jr   z,$5D9B
5ded: 29           add  hl,hl
5dee: ae           xor  (hl)
5def: 2c           inc  l
5df0: ae           xor  (hl)
5df1: 2d           dec  l
5df2: ae           xor  (hl)
5df3: 38 ae        jr   c,$5DA3
5df5: 39           add  hl,sp
5df6: ae           xor  (hl)
5df7: a6           and  (hl)
5df8: ae           xor  (hl)
5df9: a7           and  a
5dfa: ae           xor  (hl)
5dfb: a8           xor  b
5dfc: ae           xor  (hl)
5dfd: 04           inc  b
5dfe: 0e 4b        ld   c,$4B
5e00: ae           xor  (hl)
5e01: 22 ae 23     ld   ($23AE),hl
5e04: ae           xor  (hl)
5e05: 26 ae        ld   h,$AE
5e07: 27           daa
5e08: ae           xor  (hl)
5e09: 32 ae 33     ld   ($33AE),a
5e0c: ae           xor  (hl)
5e0d: 36 ae        ld   (hl),$AE
5e0f: 37           scf
5e10: ae           xor  (hl)
5e11: 22 ae 23     ld   ($23AE),hl
5e14: ae           xor  (hl)
5e15: 26 ae        ld   h,$AE
5e17: 62           ld   h,d
5e18: ae           xor  (hl)
5e19: 63           ld   h,e
5e1a: ae           xor  (hl)
5e1b: 49           ld   c,c
5e1c: ae           xor  (hl)
5e1d: 20 ae        jr   nz,$5DCD
5e1f: 21 ae 24     ld   hl,$24AE
5e22: ae           xor  (hl)
5e23: 25           dec  h
5e24: ae           xor  (hl)
5e25: 30 ae        jr   nc,$5DD5
5e27: 31 ae 34     ld   sp,$34AE
5e2a: ae           xor  (hl)
5e2b: 35           dec  (hl)
5e2c: ae           xor  (hl)
5e2d: 20 ae        jr   nz,$5DDD
5e2f: 21 ae 60     ld   hl,$60AE
5e32: ae           xor  (hl)
5e33: 61           ld   h,c
5e34: ae           xor  (hl)
5e35: 17           rla
5e36: ae           xor  (hl)
5e37: 4a           ld   c,d
5e38: ae           xor  (hl)
5e39: 1a           ld   a,(de)
5e3a: ae           xor  (hl)
5e3b: 1b           dec  de
5e3c: ae           xor  (hl)
5e3d: 1e ae        ld   e,$AE
5e3f: 1f           rra
5e40: ae           xor  (hl)
5e41: 2a ae 2b     ld   hl,($2BAE)
5e44: ae           xor  (hl)
5e45: 2e ae        ld   l,$AE
5e47: 2f           cpl
5e48: ae           xor  (hl)
5e49: 1a           ld   a,(de)
5e4a: ae           xor  (hl)
5e4b: 5e           ld   e,(hl)
5e4c: ae           xor  (hl)
5e4d: 5f           ld   e,a
5e4e: ae           xor  (hl)
5e4f: 17           rla
5e50: ae           xor  (hl)
5e51: 17           rla
5e52: ae           xor  (hl)
5e53: 48           ld   c,b
5e54: ae           xor  (hl)
5e55: 18 ae        jr   $5E05
5e57: 19           add  hl,de
5e58: ae           xor  (hl)
5e59: 1c           inc  e
5e5a: ae           xor  (hl)
5e5b: 1d           dec  e
5e5c: ae           xor  (hl)
5e5d: 28 ae        jr   z,$5E0D
5e5f: 29           add  hl,hl
5e60: ae           xor  (hl)
5e61: 2c           inc  l
5e62: ae           xor  (hl)
5e63: 2d           dec  l
5e64: ae           xor  (hl)
5e65: 5c           ld   e,h
5e66: ae           xor  (hl)
5e67: 5d           ld   e,l
5e68: ae           xor  (hl)
5e69: 17           rla
5e6a: ae           xor  (hl)
5e6b: 17           rla
5e6c: ae           xor  (hl)
5e6d: 17           rla
5e6e: ae           xor  (hl)
5e6f: 06 09        ld   b,$09
5e71: 67           ld   h,a
5e72: ae           xor  (hl)
5e73: 43           ld   b,e
5e74: ae           xor  (hl)
5e75: 46           ld   b,(hl)
5e76: ae           xor  (hl)
5e77: 47           ld   b,a
5e78: ae           xor  (hl)
5e79: 22 ae 23     ld   ($23AE),hl
5e7c: ae           xor  (hl)
5e7d: 26 ae        ld   h,$AE
5e7f: 27           daa
5e80: ae           xor  (hl)
5e81: 4f           ld   c,a
5e82: ae           xor  (hl)
5e83: 17           rla
5e84: ae           xor  (hl)
5e85: 66           ld   h,(hl)
5e86: ae           xor  (hl)
5e87: 44           ld   b,h
5e88: ae           xor  (hl)
5e89: 45           ld   b,l
5e8a: ae           xor  (hl)
5e8b: 20 ae        jr   nz,$5E3B
5e8d: 21 ae 24     ld   hl,$24AE
5e90: ae           xor  (hl)
5e91: 25           dec  h
5e92: ae           xor  (hl)
5e93: 4d           ld   c,l
5e94: ae           xor  (hl)
5e95: 17           rla
5e96: ae           xor  (hl)
5e97: 17           rla
5e98: ae           xor  (hl)
5e99: 65           ld   h,l
5e9a: ae           xor  (hl)
5e9b: 3f           ccf
5e9c: ae           xor  (hl)
5e9d: 1a           ld   a,(de)
5e9e: ae           xor  (hl)
5e9f: 1b           dec  de
5ea0: ae           xor  (hl)
5ea1: 1e ae        ld   e,$AE
5ea3: 1f           rra
5ea4: ae           xor  (hl)
5ea5: 4e           ld   c,(hl)
5ea6: ae           xor  (hl)
5ea7: 17           rla
5ea8: ae           xor  (hl)
5ea9: 17           rla
5eaa: ae           xor  (hl)
5eab: 17           rla
5eac: ae           xor  (hl)
5ead: 64           ld   h,h
5eae: ae           xor  (hl)
5eaf: 18 ae        jr   $5E5F
5eb1: 19           add  hl,de
5eb2: ae           xor  (hl)
5eb3: 1c           inc  e
5eb4: ae           xor  (hl)
5eb5: 1d           dec  e
5eb6: ae           xor  (hl)
5eb7: 4c           ld   c,h
5eb8: ae           xor  (hl)
5eb9: 17           rla
5eba: ae           xor  (hl)
5ebb: 17           rla
5ebc: ae           xor  (hl)
5ebd: 17           rla
5ebe: ae           xor  (hl)
5ebf: 17           rla
5ec0: ae           xor  (hl)
5ec1: 83           add  a,e
5ec2: ae           xor  (hl)
5ec3: 23           inc  hl
5ec4: ae           xor  (hl)
5ec5: 26 ae        ld   h,$AE
5ec7: 87           add  a,a
5ec8: ae           xor  (hl)
5ec9: 86           add  a,(hl)
5eca: ae           xor  (hl)
5ecb: 17           rla
5ecc: ae           xor  (hl)
5ecd: 17           rla
5ece: ae           xor  (hl)
5ecf: 17           rla
5ed0: ae           xor  (hl)
5ed1: 17           rla
5ed2: ae           xor  (hl)
5ed3: 81           add  a,c
5ed4: ae           xor  (hl)
5ed5: 82           add  a,d
5ed6: ae           xor  (hl)
5ed7: 84           add  a,h
5ed8: ae           xor  (hl)
5ed9: 85           add  a,l
5eda: ae           xor  (hl)
5edb: 17           rla
5edc: ae           xor  (hl)
5edd: 05           dec  b
5ede: 06 17        ld   b,$17
5ee0: ae           xor  (hl)
5ee1: 17           rla
5ee2: ae           xor  (hl)
5ee3: 17           rla
5ee4: ae           xor  (hl)
5ee5: 48           ld   c,b
5ee6: ae           xor  (hl)
5ee7: 18 ae        jr   $5E97
5ee9: 19           add  hl,de
5eea: ae           xor  (hl)
5eeb: 17           rla
5eec: ae           xor  (hl)
5eed: 17           rla
5eee: ae           xor  (hl)
5eef: 17           rla
5ef0: ae           xor  (hl)
5ef1: 5b           ld   e,e
5ef2: ae           xor  (hl)
5ef3: 22 ae 23     ld   ($23AE),hl
5ef6: ae           xor  (hl)
5ef7: 17           rla
5ef8: ae           xor  (hl)
5ef9: 17           rla
5efa: ae           xor  (hl)
5efb: 5a           ld   e,d
5efc: ae           xor  (hl)
5efd: 35           dec  (hl)
5efe: ae           xor  (hl)
5eff: 20 ae        jr   nz,$5EAF
5f01: 21 ae 17     ld   hl,$17AE
5f04: ae           xor  (hl)
5f05: 59           ld   e,c
5f06: ae           xor  (hl)
5f07: 2e ae        ld   l,$AE
5f09: 2f           cpl
5f0a: ae           xor  (hl)
5f0b: 1a           ld   a,(de)
5f0c: ae           xor  (hl)
5f0d: 1b           dec  de
5f0e: ae           xor  (hl)
5f0f: 58           ld   e,b
5f10: ae           xor  (hl)
5f11: 29           add  hl,hl
5f12: ae           xor  (hl)
5f13: 2c           inc  l
5f14: ae           xor  (hl)
5f15: 2d           dec  l
5f16: ae           xor  (hl)
5f17: 18 ae        jr   $5EC7
5f19: 19           add  hl,de
5f1a: ae           xor  (hl)
5f1b: 08           ex   af,af'
5f1c: 07           rlca
5f1d: 36 ae        ld   (hl),$AE
5f1f: 37           scf
5f20: ae           xor  (hl)
5f21: 42           ld   b,d
5f22: ae           xor  (hl)
5f23: 43           ld   b,e
5f24: ae           xor  (hl)
5f25: 99           sbc  a,c
5f26: ae           xor  (hl)
5f27: 9a           sbc  a,d
5f28: ae           xor  (hl)
5f29: 9b           sbc  a,e
5f2a: ae           xor  (hl)
5f2b: 95           sub  l
5f2c: ae           xor  (hl)
5f2d: 96           sub  (hl)
5f2e: ae           xor  (hl)
5f2f: 97           sub  a
5f30: ae           xor  (hl)
5f31: 98           sbc  a,b
5f32: ae           xor  (hl)
5f33: 17           rla
5f34: ae           xor  (hl)
5f35: 17           rla
5f36: ae           xor  (hl)
5f37: 17           rla
5f38: ae           xor  (hl)
5f39: 17           rla
5f3a: ae           xor  (hl)
5f3b: 17           rla
5f3c: ae           xor  (hl)
5f3d: 17           rla
5f3e: ae           xor  (hl)
5f3f: 17           rla
5f40: ae           xor  (hl)
5f41: 17           rla
5f42: ae           xor  (hl)
5f43: 17           rla
5f44: ae           xor  (hl)
5f45: 17           rla
5f46: ae           xor  (hl)
5f47: 17           rla
5f48: ae           xor  (hl)
5f49: 17           rla
5f4a: ae           xor  (hl)
5f4b: 17           rla
5f4c: ae           xor  (hl)
5f4d: 17           rla
5f4e: ae           xor  (hl)
5f4f: 17           rla
5f50: ae           xor  (hl)
5f51: 17           rla
5f52: ae           xor  (hl)
5f53: 17           rla
5f54: ae           xor  (hl)
5f55: 17           rla
5f56: ae           xor  (hl)
5f57: 17           rla
5f58: ae           xor  (hl)
5f59: 17           rla
5f5a: ae           xor  (hl)
5f5b: 17           rla
5f5c: ae           xor  (hl)
5f5d: 17           rla
5f5e: ae           xor  (hl)
5f5f: 17           rla
5f60: ae           xor  (hl)
5f61: 17           rla
5f62: ae           xor  (hl)
5f63: 17           rla
5f64: ae           xor  (hl)
5f65: 17           rla
5f66: ae           xor  (hl)
5f67: 17           rla
5f68: ae           xor  (hl)
5f69: 17           rla
5f6a: ae           xor  (hl)
5f6b: 17           rla
5f6c: ae           xor  (hl)
5f6d: 17           rla
5f6e: ae           xor  (hl)
5f6f: 17           rla
5f70: ae           xor  (hl)
5f71: a2           and  d
5f72: ae           xor  (hl)
5f73: a3           and  e
5f74: ae           xor  (hl)
5f75: a4           and  h
5f76: ae           xor  (hl)
5f77: a5           and  l
5f78: ae           xor  (hl)
5f79: aa           xor  d
5f7a: ae           xor  (hl)
5f7b: 17           rla
5f7c: ae           xor  (hl)
5f7d: 17           rla
5f7e: ae           xor  (hl)
5f7f: 2c           inc  l
5f80: ae           xor  (hl)
5f81: 2d           dec  l
5f82: ae           xor  (hl)
5f83: 38 ae        jr   c,$5F33
5f85: 39           add  hl,sp
5f86: ae           xor  (hl)
5f87: a6           and  (hl)
5f88: ae           xor  (hl)
5f89: a7           and  a
5f8a: ae           xor  (hl)
5f8b: a8           xor  b
5f8c: ae           xor  (hl)
5f8d: 02           ld   (bc),a
5f8e: 0d           dec  c
5f8f: 8f           adc  a,a
5f90: ae           xor  (hl)
5f91: 90           sub  b
5f92: ae           xor  (hl)
5f93: 26 ae        ld   h,$AE
5f95: 27           daa
5f96: ae           xor  (hl)
5f97: 32 ae 33     ld   ($33AE),a
5f9a: ae           xor  (hl)
5f9b: 36 ae        ld   (hl),$AE
5f9d: 37           scf
5f9e: ae           xor  (hl)
5f9f: 42           ld   b,d
5fa0: ae           xor  (hl)
5fa1: 43           ld   b,e
5fa2: ae           xor  (hl)
5fa3: 99           sbc  a,c
5fa4: ae           xor  (hl)
5fa5: 9a           sbc  a,d
5fa6: ae           xor  (hl)
5fa7: 9b           sbc  a,e
5fa8: ae           xor  (hl)
5fa9: 17           rla
5faa: ae           xor  (hl)
5fab: 17           rla
5fac: ae           xor  (hl)
5fad: 91           sub  c
5fae: ae           xor  (hl)
5faf: 92           sub  d
5fb0: ae           xor  (hl)
5fb1: 93           sub  e
5fb2: ae           xor  (hl)
5fb3: 94           sub  h
5fb4: ae           xor  (hl)
5fb5: 95           sub  l
5fb6: ae           xor  (hl)
5fb7: 96           sub  (hl)
5fb8: ae           xor  (hl)
5fb9: 97           sub  a
5fba: ae           xor  (hl)
5fbb: 98           sbc  a,b
5fbc: ae           xor  (hl)
5fbd: 17           rla
5fbe: ae           xor  (hl)
5fbf: 17           rla
5fc0: ae           xor  (hl)
5fc1: 17           rla
5fc2: ae           xor  (hl)
5fc3: 02           ld   (bc),a
5fc4: 02           ld   (bc),a
5fc5: 5c           ld   e,h
5fc6: ae           xor  (hl)
5fc7: 5d           ld   e,l
5fc8: ae           xor  (hl)
5fc9: 63           ld   h,e
5fca: ae           xor  (hl)
5fcb: 17           rla
5fcc: ae           xor  (hl)
5fcd: 04           inc  b
5fce: 08           ex   af,af'
5fcf: 67           ld   h,a
5fd0: ae           xor  (hl)
5fd1: 43           ld   b,e
5fd2: ae           xor  (hl)
5fd3: 46           ld   b,(hl)
5fd4: ae           xor  (hl)
5fd5: 47           ld   b,a
5fd6: ae           xor  (hl)
5fd7: 22 ae 23     ld   ($23AE),hl
5fda: ae           xor  (hl)
5fdb: 26 ae        ld   h,$AE
5fdd: 27           daa
5fde: ae           xor  (hl)
5fdf: 17           rla
5fe0: ae           xor  (hl)
5fe1: 66           ld   h,(hl)
5fe2: ae           xor  (hl)
5fe3: 44           ld   b,h
5fe4: ae           xor  (hl)
5fe5: 45           ld   b,l
5fe6: ae           xor  (hl)
5fe7: 20 ae        jr   nz,$5F97
5fe9: 21 ae 24     ld   hl,$24AE
5fec: ae           xor  (hl)
5fed: 25           dec  h
5fee: ae           xor  (hl)
5fef: 17           rla
5ff0: ae           xor  (hl)
5ff1: 17           rla
5ff2: ae           xor  (hl)
5ff3: 65           ld   h,l
5ff4: ae           xor  (hl)
5ff5: 3f           ccf
5ff6: ae           xor  (hl)
5ff7: 1a           ld   a,(de)
5ff8: ae           xor  (hl)
5ff9: 1b           dec  de
5ffa: ae           xor  (hl)
5ffb: 1e ae        ld   e,$AE
5ffd: 1f           rra
5ffe: ae           xor  (hl)
5fff: 17           rla
6000: ae           xor  (hl)
6001: 17           rla
6002: ae           xor  (hl)
6003: 17           rla
6004: ae           xor  (hl)
6005: 64           ld   h,h
6006: ae           xor  (hl)
6007: 18 ae        jr   $5FB7
6009: 19           add  hl,de
600a: ae           xor  (hl)
600b: 1c           inc  e
600c: ae           xor  (hl)
600d: 1d           dec  e
600e: ae           xor  (hl)
600f: 07           rlca
6010: 02           ld   (bc),a
6011: 94           sub  h
6012: c9           ret
6013: 94           sub  h
6014: c9           ret
6015: aa           xor  d
6016: c9           ret
6017: ab           xor  e
6018: c9           ret
6019: a8           xor  b
601a: c9           ret
601b: a9           xor  c
601c: c9           ret
601d: aa           xor  d
601e: c9           ret
601f: ab           xor  e
6020: c9           ret
6021: a8           xor  b
6022: c9           ret
6023: a9           xor  c
6024: c9           ret
6025: aa           xor  d
6026: c9           ret
6027: ab           xor  e
6028: c9           ret
6029: a8           xor  b
602a: c9           ret
602b: a9           xor  c
602c: c9           ret
602d: 02           ld   (bc),a
602e: 05           dec  b
602f: 8d           adc  a,l
6030: ae           xor  (hl)
6031: 88           adc  a,b
6032: ae           xor  (hl)
6033: 89           adc  a,c
6034: ae           xor  (hl)
6035: 8c           adc  a,h
6036: ae           xor  (hl)
6037: 17           rla
6038: ae           xor  (hl)
6039: 8a           adc  a,d
603a: ae           xor  (hl)
603b: 19           add  hl,de
603c: ae           xor  (hl)
603d: 1c           inc  e
603e: ae           xor  (hl)
603f: 8b           adc  a,e
6040: ae           xor  (hl)
6041: 8e           adc  a,(hl)
6042: ae           xor  (hl)
6043: 03           inc  bc
6044: 05           dec  b
6045: 01 f8 03     ld   bc,$03F8
6048: f8           ret  m
6049: 03           inc  bc
604a: f8           ret  m
604b: 57           ld   d,a
604c: ff           rst  $38
604d: 58           ld   e,b
604e: ff           rst  $38
604f: 01 f8 53     ld   bc,$53F8
6052: ff           rst  $38
6053: 54           ld   d,h
6054: ff           rst  $38
6055: 55           ld   d,l
6056: ff           rst  $38
6057: 56           ld   d,(hl)
6058: ff           rst  $38
6059: 01 f8 51     ld   bc,$51F8
605c: ff           rst  $38
605d: 52           ld   d,d
605e: ff           rst  $38
605f: 03           inc  bc
6060: f8           ret  m
6061: 03           inc  bc
6062: f8           ret  m
6063: 06 06        ld   b,$06
6065: 1a           ld   a,(de)
6066: ab           xor  e
6067: ce ae        adc  a,$AE
6069: cf           rst  $08
606a: ae           xor  (hl)
606b: d0           ret  nc
606c: ae           xor  (hl)
606d: d1           pop  de
606e: ae           xor  (hl)
606f: 23           inc  hl
6070: ab           xor  e
6071: c9           ret
6072: ae           xor  (hl)
6073: 0f           rrca
6074: b8           cp   b
6075: 4a           ld   c,d
6076: b8           cp   b
6077: 4b           ld   c,e
6078: b8           cp   b
6079: 4f           ld   c,a
607a: b8           cp   b
607b: cd ae c8     call $C8AE
607e: ae           xor  (hl)
607f: 4c           ld   c,h
6080: b8           cp   b
6081: 48           ld   c,b
6082: b8           cp   b
6083: 49           ld   c,c
6084: b8           cp   b
6085: 4d           ld   c,l
6086: b8           cp   b
6087: cb ae        res  5,(hl)
6089: c7           rst  $00
608a: ae           xor  (hl)
608b: 0f           rrca
608c: b8           cp   b
608d: 46           ld   b,(hl)
608e: b8           cp   b
608f: 47           ld   b,a
6090: b8           cp   b
6091: 4e           ld   c,(hl)
6092: b8           cp   b
6093: cc ae c5     call z,$C5AE
6096: ae           xor  (hl)
6097: c6 ae        add  a,$AE
6099: 44           ld   b,h
609a: b8           cp   b
609b: 45           ld   b,l
609c: b8           cp   b
609d: 0f           rrca
609e: b8           cp   b
609f: ca ae 30     jp   z,$30AE
60a2: ab           xor  e
60a3: c1           pop  bc
60a4: ae           xor  (hl)
60a5: c2 ae c3     jp   nz,$C3AE
60a8: ae           xor  (hl)
60a9: c4 ae 39     call nz,$39AE
60ac: ab           xor  e
60ad: 09           add  hl,bc
60ae: 05           dec  b
60af: 32 ee 33     ld   ($33EE),a
60b2: ee 36        xor  $36
60b4: ee 37        xor  $37
60b6: ee 4f        xor  $4F
60b8: ee 30        xor  $30
60ba: ee 31        xor  $31
60bc: ee 34        xor  $34
60be: ee 35        xor  $35
60c0: ee 4e        xor  $4E
60c2: ee 2a        xor  $2A
60c4: ee 2b        xor  $2B
60c6: ee 2e        xor  $2E
60c8: ee 2f        xor  $2F
60ca: ee 4d        xor  $4D
60cc: ee 28        xor  $28
60ce: ee 29        xor  $29
60d0: ee 2c        xor  $2C
60d2: ee 2d        xor  $2D
60d4: ee 4c        xor  $4C
60d6: ee 22        xor  $22
60d8: ee 23        xor  $23
60da: ee 26        xor  $26
60dc: ee 62        xor  $62
60de: ee 63        xor  $63
60e0: ee 20        xor  $20
60e2: ee 21        xor  $21
60e4: ee 60        xor  $60
60e6: ee 61        xor  $61
60e8: ee 17        xor  $17
60ea: ee 1a        xor  $1A
60ec: ee 5e        xor  $5E
60ee: ee 5f        xor  $5F
60f0: ee 17        xor  $17
60f2: ee 17        xor  $17
60f4: ee 5c        xor  $5C
60f6: ee 5d        xor  $5D
60f8: ee 17        xor  $17
60fa: ee 17        xor  $17
60fc: ee 17        xor  $17
60fe: ee 63        xor  $63
6100: ee 17        xor  $17
6102: ee 17        xor  $17
6104: ee 17        xor  $17
6106: ee 17        xor  $17
6108: ee 05        xor  $05
610a: 05           dec  b
610b: 51           ld   d,c
610c: ee 17        xor  $17
610e: ee 17        xor  $17
6110: ee 17        xor  $17
6112: ee 17        xor  $17
6114: ee 56        xor  $56
6116: ee 57        xor  $57
6118: ee 17        xor  $17
611a: ee 17        xor  $17
611c: ee 17        xor  $17
611e: ee 20        xor  $20
6120: ee 54        xor  $54
6122: ee 55        xor  $55
6124: ee 17        xor  $17
6126: ee 17        xor  $17
6128: ee 1a        xor  $1A
612a: ee 1b        xor  $1B
612c: ee 52        xor  $52
612e: ee 53        xor  $53
6130: ee 17        xor  $17
6132: ee 18        xor  $18
6134: ee 19        xor  $19
6136: ee 1c        xor  $1C
6138: ee 50        xor  $50
613a: ee 51        xor  $51
613c: ee 04        xor  $04
613e: 0c           inc  c
613f: 96           sub  (hl)
6140: 1f           rra
6141: 04           inc  b
6142: 18 f2        jr   $6136
6144: 1e f3        ld   e,$F3
6146: 1e 04        ld   e,$04
6148: 18 04        jr   $614E
614a: 18 04        jr   $6150
614c: 18 04        jr   $6152
614e: 18 f2        jr   $6142
6150: 1e f3        ld   e,$F3
6152: 1e 04        ld   e,$04
6154: 18 f6        jr   $614C
6156: 1e 96        ld   e,$96
6158: 1f           rra
6159: 00           nop
615a: 18 00        jr   $615C
615c: 18 00        jr   $615E
615e: 18 00        jr   $6160
6160: 18 00        jr   $6162
6162: 18 00        jr   $6164
6164: 18 00        jr   $6166
6166: 18 00        jr   $6168
6168: 18 00        jr   $616A
616a: 18 00        jr   $616C
616c: 18 f6        jr   $6164
616e: 1e 96        ld   e,$96
6170: 1f           rra
6171: 00           nop
6172: 18 00        jr   $6174
6174: 18 00        jr   $6176
6176: 18 00        jr   $6178
6178: 18 00        jr   $617A
617a: 18 00        jr   $617C
617c: 18 00        jr   $617E
617e: 18 00        jr   $6180
6180: 18 00        jr   $6182
6182: 18 00        jr   $6184
6184: 18 f7        jr   $617D
6186: 1e 99        ld   e,$99
6188: 1f           rra
6189: 00           nop
618a: 18 00        jr   $618C
618c: 18 00        jr   $618E
618e: 18 00        jr   $6190
6190: 18 00        jr   $6192
6192: 18 00        jr   $6194
6194: 18 00        jr   $6196
6196: 18 00        jr   $6198
6198: 18 00        jr   $619A
619a: 18 00        jr   $619C
619c: 18 04        jr   $61A2
619e: 18 04        jr   $61A4
61a0: 0c           inc  c
61a1: 96           sub  (hl)
61a2: 1f           rra
61a3: 04           inc  b
61a4: 18 f1        jr   $6197
61a6: 1e 04        ld   e,$04
61a8: 18 f0        jr   $619A
61aa: 1e 04        ld   e,$04
61ac: 18 04        jr   $61B2
61ae: 18 f0        jr   $61A0
61b0: 1e 04        ld   e,$04
61b2: 18 f4        jr   $61A8
61b4: 1e 04        ld   e,$04
61b6: 18 f6        jr   $61AE
61b8: 1e 96        ld   e,$96
61ba: 1f           rra
61bb: 04           inc  b
61bc: 18 f1        jr   $61AF
61be: 1e 04        ld   e,$04
61c0: 18 f0        jr   $61B2
61c2: 1e 04        ld   e,$04
61c4: 18 04        jr   $61CA
61c6: 18 f0        jr   $61B8
61c8: 1e 04        ld   e,$04
61ca: 18 f4        jr   $61C0
61cc: 1e 04        ld   e,$04
61ce: 18 f6        jr   $61C6
61d0: 1e 96        ld   e,$96
61d2: 1f           rra
61d3: 04           inc  b
61d4: 18 f1        jr   $61C7
61d6: 1e 04        ld   e,$04
61d8: 18 f0        jr   $61CA
61da: 1e 04        ld   e,$04
61dc: 18 04        jr   $61E2
61de: 18 f0        jr   $61D0
61e0: 1e 04        ld   e,$04
61e2: 18 f4        jr   $61D8
61e4: 1e 04        ld   e,$04
61e6: 18 f6        jr   $61DE
61e8: 1e 96        ld   e,$96
61ea: 1f           rra
61eb: 04           inc  b
61ec: 18 f1        jr   $61DF
61ee: 1e 04        ld   e,$04
61f0: 18 f0        jr   $61E2
61f2: 1e 04        ld   e,$04
61f4: 18 04        jr   $61FA
61f6: 18 f0        jr   $61E8
61f8: 1e 04        ld   e,$04
61fa: 18 f4        jr   $61F0
61fc: 1e 04        ld   e,$04
61fe: 18 f6        jr   $61F6
6200: 1e 02        ld   e,$02
6202: 0c           inc  c
6203: 24           inc  h
6204: e8           ret  pe
6205: 27           daa
6206: b8           cp   b
6207: 28 b8        jr   z,$61C1
6209: 0a           ld   a,(bc)
620a: b8           cp   b
620b: 0a           ld   a,(bc)
620c: b8           cp   b
620d: 0a           ld   a,(bc)
620e: b8           cp   b
620f: 2b           dec  hl
6210: b8           cp   b
6211: 27           daa
6212: b8           cp   b
6213: 28 b8        jr   z,$61CD
6215: 31 b8 34     ld   sp,$34B8
6218: b8           cp   b
6219: 35           dec  (hl)
621a: b8           cp   b
621b: 9a           sbc  a,d
621c: 1f           rra
621d: 98           sbc  a,b
621e: 1f           rra
621f: 98           sbc  a,b
6220: 1f           rra
6221: 98           sbc  a,b
6222: 1f           rra
6223: 98           sbc  a,b
6224: 1f           rra
6225: 98           sbc  a,b
6226: 1f           rra
6227: 98           sbc  a,b
6228: 1f           rra
6229: 98           sbc  a,b
622a: 1f           rra
622b: 98           sbc  a,b
622c: 1f           rra
622d: 98           sbc  a,b
622e: 1f           rra
622f: 98           sbc  a,b
6230: 1f           rra
6231: f5           push af
6232: 1e 06        ld   e,$06
6234: 06 ff        ld   b,$FF
6236: e9           jp   (hl)
6237: ff           rst  $38
6238: b9           cp   c
6239: ff           rst  $38
623a: b9           cp   c
623b: ff           rst  $38
623c: b9           cp   c
623d: ff           rst  $38
623e: b9           cp   c
623f: d9           exx
6240: b9           cp   c
6241: 9a           sbc  a,d
6242: 1f           rra
6243: 98           sbc  a,b
6244: 1f           rra
6245: 98           sbc  a,b
6246: 1f           rra
6247: 98           sbc  a,b
6248: 1f           rra
6249: f5           push af
624a: 1e d7        ld   e,$D7
624c: b9           cp   c
624d: 96           sub  (hl)
624e: 1f           rra
624f: 98           sbc  a,b
6250: 1d           dec  e
6251: 99           sbc  a,c
6252: 1d           dec  e
6253: 9c           sbc  a,h
6254: 1d           dec  e
6255: f6 1e        or   $1E
6257: d5           push de
6258: b9           cp   c
6259: 96           sub  (hl)
625a: 1f           rra
625b: 95           sub  l
625c: 1d           dec  e
625d: 97           sub  a
625e: 1d           dec  e
625f: 9b           sbc  a,e
6260: 1d           dec  e
6261: f6 1e        or   $1E
6263: 21 b8 96     ld   hl,$96B8
6266: 1f           rra
6267: 93           sub  e
6268: 1d           dec  e
6269: 94           sub  h
626a: 1d           dec  e
626b: 9a           sbc  a,d
626c: 1d           dec  e
626d: f6 1e        or   $1E
626f: 1f           rra
6270: b8           cp   b
6271: 94           sub  h
6272: 1f           rra
6273: 95           sub  l
6274: 1f           rra
6275: 95           sub  l
6276: 1f           rra
6277: 95           sub  l
6278: 1f           rra
6279: f8           ret  m
627a: 1e 1c        ld   e,$1C
627c: e8           ret  pe
627d: 1c           inc  e
627e: 01 38 a8     ld   bc,$A838
6281: 36 b8        ld   (hl),$B8
6283: fc bd c9     call m,$C9BD
6286: bd           cp   l
6287: f9           ld   sp,hl
6288: bd           cp   l
6289: ff           rst  $38
628a: b9           cp   c
628b: f2 b9 ff     jp   p,$FFB9
628e: b9           cp   c
628f: 0a           ld   a,(bc)
6290: b8           cp   b
6291: 38 b8        jr   c,$624B
6293: 36 b8        ld   (hl),$B8
6295: ff           rst  $38
6296: b9           cp   c
6297: f2 b9 ff     jp   p,$FFB9
629a: b9           cp   c
629b: 0a           ld   a,(bc)
629c: b8           cp   b
629d: 38 b8        jr   c,$6257
629f: 36 b8        ld   (hl),$B8
62a1: fc bd c9     call m,$C9BD
62a4: bd           cp   l
62a5: f9           ld   sp,hl
62a6: bd           cp   l
62a7: ff           rst  $38
62a8: b9           cp   c
62a9: f2 b9 ff     jp   p,$FFB9
62ac: b9           cp   c
62ad: 0a           ld   a,(bc)
62ae: b8           cp   b
62af: 38 b8        jr   c,$6269
62b1: 36 b8        ld   (hl),$B8
62b3: fc bd c9     call m,$C9BD
62b6: bd           cp   l
62b7: 01 06 ff     ld   bc,$FF06
62ba: b9           cp   c
62bb: ff           rst  $38
62bc: b9           cp   c
62bd: f7           rst  $30
62be: b9           cp   c
62bf: f8           ret  m
62c0: b9           cp   c
62c1: fa b9 fb     jp   m,$FBB9
62c4: b9           cp   c
62c5: 04           inc  b
62c6: 04           inc  b
62c7: 00           nop
62c8: c8           ret  z
62c9: 8e           adc  a,(hl)
62ca: cd 8f cd     call $CD8F
62cd: 00           nop
62ce: c8           ret  z
62cf: 90           sub  b
62d0: cd 8c cd     call $CD8C
62d3: 8d           adc  a,l
62d4: cd 91 cd     call $CD91
62d7: 00           nop
62d8: c8           ret  z
62d9: 8a           adc  a,d
62da: cd 8b cd     call $CD8B
62dd: 92           sub  d
62de: cd 00 c8     call $C800
62e1: 88           adc  a,b
62e2: cd 89 cd     call $CD89
62e5: 00           nop
62e6: c8           ret  z
62e7: 04           inc  b
62e8: 08           ex   af,af'
62e9: 00           nop
62ea: c8           ret  z
62eb: 8e           adc  a,(hl)
62ec: cd 8f cd     call $CD8F
62ef: 00           nop
62f0: c8           ret  z
62f1: 00           nop
62f2: c8           ret  z
62f3: 8e           adc  a,(hl)
62f4: cd 8f cd     call $CD8F
62f7: 00           nop
62f8: c8           ret  z
62f9: 90           sub  b
62fa: cd 8c cd     call $CD8C
62fd: 8d           adc  a,l
62fe: cd 91 cd     call $CD91
6301: 90           sub  b
6302: cd 8c cd     call $CD8C
6305: 8d           adc  a,l
6306: cd 91 cd     call $CD91
6309: 00           nop
630a: c8           ret  z
630b: 8a           adc  a,d
630c: cd 8b cd     call $CD8B
630f: 92           sub  d
6310: cd 00 c8     call $C800
6313: 8a           adc  a,d
6314: cd 8b cd     call $CD8B
6317: 92           sub  d
6318: cd 00 c8     call $C800
631b: 88           adc  a,b
631c: cd 89 cd     call $CD89
631f: 00           nop
6320: c8           ret  z
6321: 00           nop
6322: c8           ret  z
6323: 88           adc  a,b
6324: cd 89 cd     call $CD89
6327: 00           nop
6328: c8           ret  z
6329: 03           inc  bc
632a: 05           dec  b
632b: 01 f8 01     ld   bc,$01F8
632e: f8           ret  m
632f: 01 f8 03     ld   bc,$03F8
6332: f8           ret  m
6333: 01 f8 01     ld   bc,$01F8
6336: f8           ret  m
6337: 03           inc  bc
6338: f8           ret  m
6339: 01 f8 03     ld   bc,$03F8
633c: f8           ret  m
633d: 01 f8 01     ld   bc,$01F8
6340: f8           ret  m
6341: 6b           ld   l,e
6342: fc 9d fd     call m,$FD9D
6345: 01 f8 9e     ld   bc,$9EF8
6348: fd           db   $fd
6349: 04           inc  b
634a: 04           inc  b
634b: ea 1e eb     jp   pe,$EB1E
634e: 1e eb        ld   e,$EB
6350: 1e eb        ld   e,$EB
6352: 1e ec        ld   e,$EC
6354: 1e 16        ld   e,$16
6356: 1e 16        ld   e,$16
6358: 1e 16        ld   e,$16
635a: 1e ec        ld   e,$EC
635c: 1e 16        ld   e,$16
635e: 1e 16        ld   e,$16
6360: 1e 16        ld   e,$16
6362: 1e e8        ld   e,$E8
6364: 1e e9        ld   e,$E9
6366: 1e e9        ld   e,$E9
6368: 1e e9        ld   e,$E9
636a: 1e 02        ld   e,$02
636c: 04           inc  b
636d: 47           ld   b,a
636e: ad           xor  l
636f: 48           ld   c,b
6370: ad           xor  l
6371: 4b           ld   c,e
6372: ad           xor  l
6373: 4c           ld   c,h
6374: ad           xor  l
6375: 45           ld   b,l
6376: ad           xor  l
6377: 46           ld   b,(hl)
6378: ad           xor  l
6379: 49           ld   c,c
637a: ad           xor  l
637b: 4a           ld   c,d
637c: ad           xor  l
637d: 05           dec  b
637e: 04           inc  b
637f: 17           rla
6380: ae           xor  (hl)
6381: 17           rla
6382: ae           xor  (hl)
6383: 17           rla
6384: ae           xor  (hl)
6385: 17           rla
6386: ae           xor  (hl)
6387: 17           rla
6388: ae           xor  (hl)
6389: 17           rla
638a: ae           xor  (hl)
638b: 17           rla
638c: ae           xor  (hl)
638d: 5b           ld   e,e
638e: ae           xor  (hl)
638f: 17           rla
6390: ae           xor  (hl)
6391: 17           rla
6392: ae           xor  (hl)
6393: 5a           ld   e,d
6394: ae           xor  (hl)
6395: 35           dec  (hl)
6396: ae           xor  (hl)
6397: 17           rla
6398: ae           xor  (hl)
6399: 59           ld   e,c
639a: ae           xor  (hl)
639b: 2e ae        ld   l,$AE
639d: 2f           cpl
639e: ae           xor  (hl)
639f: 58           ld   e,b
63a0: ae           xor  (hl)
63a1: 29           add  hl,hl
63a2: ae           xor  (hl)
63a3: 2c           inc  l
63a4: ae           xor  (hl)
63a5: 2d           dec  l
63a6: ae           xor  (hl)
63a7: 18 01        jr   $63AA
63a9: 5c           ld   e,h
63aa: ae           xor  (hl)
63ab: 63           ld   h,e
63ac: ae           xor  (hl)
63ad: 17           rla
63ae: ae           xor  (hl)
63af: 17           rla
63b0: ae           xor  (hl)
63b1: 17           rla
63b2: ae           xor  (hl)
63b3: 17           rla
63b4: ae           xor  (hl)
63b5: 17           rla
63b6: ae           xor  (hl)
63b7: 17           rla
63b8: ae           xor  (hl)
63b9: 17           rla
63ba: ae           xor  (hl)
63bb: 17           rla
63bc: ae           xor  (hl)
63bd: 17           rla
63be: ae           xor  (hl)
63bf: 17           rla
63c0: ae           xor  (hl)
63c1: 17           rla
63c2: ae           xor  (hl)
63c3: 17           rla
63c4: ae           xor  (hl)
63c5: 17           rla
63c6: ae           xor  (hl)
63c7: 17           rla
63c8: ae           xor  (hl)
63c9: 17           rla
63ca: ae           xor  (hl)
63cb: 17           rla
63cc: ae           xor  (hl)
63cd: 17           rla
63ce: ae           xor  (hl)
63cf: 17           rla
63d0: ae           xor  (hl)
63d1: 17           rla
63d2: ae           xor  (hl)
63d3: 17           rla
63d4: ae           xor  (hl)
63d5: 17           rla
63d6: ae           xor  (hl)
63d7: 17           rla
63d8: ae           xor  (hl)
63d9: 03           inc  bc
63da: 07           rlca
63db: 03           inc  bc
63dc: c8           ret  z
63dd: 03           inc  bc
63de: c8           ret  z
63df: 03           inc  bc
63e0: c8           ret  z
63e1: 03           inc  bc
63e2: c8           ret  z
63e3: 51           ld   d,c
63e4: cd 50 cd     call $CD50
63e7: 52           ld   d,d
63e8: cd 03 c8     call $C803
63eb: 03           inc  bc
63ec: c8           ret  z
63ed: 03           inc  bc
63ee: c8           ret  z
63ef: 51           ld   d,c
63f0: cd 50 cd     call $CD50
63f3: 4f           ld   c,a
63f4: cd 00 c8     call $C800
63f7: 43           ld   b,e
63f8: cd 43 cd     call $CD43
63fb: 43           ld   b,e
63fc: cd 43 cd     call $CD43
63ff: 4f           ld   c,a
6400: cd 00 c8     call $C800
6403: 00           nop
6404: c8           ret  z
6405: 05           dec  b
6406: 0b           dec  bc
6407: c4 88 c5     call nz,$C588
640a: 88           adc  a,b
640b: c5           push bc
640c: 88           adc  a,b
640d: c5           push bc
640e: 88           adc  a,b
640f: c5           push bc
6410: 88           adc  a,b
6411: c5           push bc
6412: 88           adc  a,b
6413: c5           push bc
6414: 88           adc  a,b
6415: c5           push bc
6416: 88           adc  a,b
6417: c5           push bc
6418: 88           adc  a,b
6419: c5           push bc
641a: 88           adc  a,b
641b: c7           rst  $00
641c: 88           adc  a,b
641d: c8           ret  z
641e: 88           adc  a,b
641f: ab           xor  e
6420: 88           adc  a,b
6421: ec 88 ed     call pe,$ED88
6424: 88           adc  a,b
6425: aa           xor  d
6426: 88           adc  a,b
6427: c8           ret  z
6428: 88           adc  a,b
6429: aa           xor  d
642a: 88           adc  a,b
642b: ec 88 ed     call pe,$ED88
642e: 88           adc  a,b
642f: aa           xor  d
6430: 88           adc  a,b
6431: c8           ret  z
6432: 88           adc  a,b
6433: c8           ret  z
6434: 88           adc  a,b
6435: ee 88        xor  $88
6437: ea 88 eb     jp   pe,$EB88
643a: 88           adc  a,b
643b: ef           rst  $28
643c: 88           adc  a,b
643d: c8           ret  z
643e: 88           adc  a,b
643f: ee 88        xor  $88
6441: ea 88 eb     jp   pe,$EB88
6444: 88           adc  a,b
6445: ef           rst  $28
6446: 88           adc  a,b
6447: c8           ret  z
6448: 88           adc  a,b
6449: c6 88        add  a,$88
644b: ab           xor  e
644c: 88           adc  a,b
644d: e8           ret  pe
644e: 88           adc  a,b
644f: e9           jp   (hl)
6450: 88           adc  a,b
6451: f8           ret  m
6452: 88           adc  a,b
6453: c6 88        add  a,$88
6455: aa           xor  d
6456: 88           adc  a,b
6457: e8           ret  pe
6458: 88           adc  a,b
6459: e9           jp   (hl)
645a: 88           adc  a,b
645b: f8           ret  m
645c: 88           adc  a,b
645d: c6 88        add  a,$88
645f: aa           xor  d
6460: 88           adc  a,b
6461: ab           xor  e
6462: 88           adc  a,b
6463: e6 88        and  $88
6465: e7           rst  $20
6466: 88           adc  a,b
6467: aa           xor  d
6468: 88           adc  a,b
6469: ab           xor  e
646a: 88           adc  a,b
646b: aa           xor  d
646c: 88           adc  a,b
646d: e6 88        and  $88
646f: e7           rst  $20
6470: 88           adc  a,b
6471: aa           xor  d
6472: 88           adc  a,b
6473: ab           xor  e
6474: 88           adc  a,b
6475: 08           ex   af,af'
6476: 08           ex   af,af'
6477: be           cp   (hl)
6478: 88           adc  a,b
6479: bf           cp   a
647a: 88           adc  a,b
647b: ae           xor  (hl)
647c: 88           adc  a,b
647d: af           xor  a
647e: 88           adc  a,b
647f: ae           xor  (hl)
6480: 88           adc  a,b
6481: af           xor  a
6482: 88           adc  a,b
6483: c2 88 c3     jp   nz,$C388
6486: 88           adc  a,b
6487: bc           cp   h
6488: 88           adc  a,b
6489: bd           cp   l
648a: 88           adc  a,b
648b: ac           xor  h
648c: 88           adc  a,b
648d: ad           xor  l
648e: 88           adc  a,b
648f: ac           xor  h
6490: 88           adc  a,b
6491: ad           xor  l
6492: 88           adc  a,b
6493: c0           ret  nz
6494: 88           adc  a,b
6495: c1           pop  bc
6496: 88           adc  a,b
6497: b6           or   (hl)
6498: 88           adc  a,b
6499: b7           or   a
649a: 88           adc  a,b
649b: ab           xor  e
649c: 88           adc  a,b
649d: ec 88 ed     call pe,$ED88
64a0: 88           adc  a,b
64a1: aa           xor  d
64a2: 88           adc  a,b
64a3: b6           or   (hl)
64a4: 88           adc  a,b
64a5: b7           or   a
64a6: 88           adc  a,b
64a7: b4           or   h
64a8: 88           adc  a,b
64a9: b5           or   l
64aa: 88           adc  a,b
64ab: ee 88        xor  $88
64ad: ea 88 eb     jp   pe,$EB88
64b0: 88           adc  a,b
64b1: ef           rst  $28
64b2: 88           adc  a,b
64b3: b4           or   h
64b4: 88           adc  a,b
64b5: b5           or   l
64b6: 88           adc  a,b
64b7: b6           or   (hl)
64b8: 88           adc  a,b
64b9: b7           or   a
64ba: 88           adc  a,b
64bb: ab           xor  e
64bc: 88           adc  a,b
64bd: e8           ret  pe
64be: 88           adc  a,b
64bf: e9           jp   (hl)
64c0: 88           adc  a,b
64c1: f8           ret  m
64c2: 88           adc  a,b
64c3: b6           or   (hl)
64c4: 88           adc  a,b
64c5: b7           or   a
64c6: 88           adc  a,b
64c7: b4           or   h
64c8: 88           adc  a,b
64c9: b5           or   l
64ca: 88           adc  a,b
64cb: ab           xor  e
64cc: 88           adc  a,b
64cd: e6 88        and  $88
64cf: e7           rst  $20
64d0: 88           adc  a,b
64d1: aa           xor  d
64d2: 88           adc  a,b
64d3: b4           or   h
64d4: 88           adc  a,b
64d5: b5           or   l
64d6: 88           adc  a,b
64d7: b2           or   d
64d8: 88           adc  a,b
64d9: b3           or   e
64da: 88           adc  a,b
64db: ae           xor  (hl)
64dc: 88           adc  a,b
64dd: af           xor  a
64de: 88           adc  a,b
64df: ae           xor  (hl)
64e0: 88           adc  a,b
64e1: af           xor  a
64e2: 88           adc  a,b
64e3: ba           cp   d
64e4: 88           adc  a,b
64e5: bb           cp   e
64e6: 88           adc  a,b
64e7: b0           or   b
64e8: 88           adc  a,b
64e9: b1           or   c
64ea: 88           adc  a,b
64eb: ac           xor  h
64ec: 88           adc  a,b
64ed: ad           xor  l
64ee: 88           adc  a,b
64ef: ac           xor  h
64f0: 88           adc  a,b
64f1: ad           xor  l
64f2: 88           adc  a,b
64f3: b8           cp   b
64f4: 88           adc  a,b
64f5: b9           cp   c
64f6: 88           adc  a,b
64f7: 03           inc  bc
64f8: 07           rlca
64f9: 4d           ld   c,l
64fa: cd 4e cd     call $CD4E
64fd: 03           inc  bc
64fe: c8           ret  z
64ff: 03           inc  bc
6500: c8           ret  z
6501: 03           inc  bc
6502: c8           ret  z
6503: 03           inc  bc
6504: c8           ret  z
6505: 42           ld   b,d
6506: cd 03 c8     call $C803
6509: 03           inc  bc
650a: c8           ret  z
650b: 03           inc  bc
650c: c8           ret  z
650d: 03           inc  bc
650e: c8           ret  z
650f: 03           inc  bc
6510: c8           ret  z
6511: 03           inc  bc
6512: c8           ret  z
6513: 42           ld   b,d
6514: cd 03 c8     call $C803
6517: 03           inc  bc
6518: c8           ret  z
6519: 03           inc  bc
651a: c8           ret  z
651b: 03           inc  bc
651c: c8           ret  z
651d: 03           inc  bc
651e: c8           ret  z
651f: 51           ld   d,c
6520: cd 53 cd     call $CD53
6523: 04           inc  b
6524: 04           inc  b
6525: 5e           ld   e,(hl)
6526: ad           xor  l
6527: 5f           ld   e,a
6528: ad           xor  l
6529: d4 ae d5     call nc,$D5AE
652c: ae           xor  (hl)
652d: 5c           ld   e,h
652e: ad           xor  l
652f: 5d           ld   e,l
6530: ad           xor  l
6531: d2 ae d3     jp   nc,$D3AE
6534: ae           xor  (hl)
6535: 56           ld   d,(hl)
6536: ad           xor  l
6537: 57           ld   d,a
6538: ad           xor  l
6539: 5a           ld   e,d
653a: ad           xor  l
653b: 5b           ld   e,e
653c: ad           xor  l
653d: 54           ld   d,h
653e: ad           xor  l
653f: 55           ld   d,l
6540: ad           xor  l
6541: 58           ld   e,b
6542: ad           xor  l
6543: 59           ld   e,c
6544: ad           xor  l
6545: 02           ld   (bc),a
6546: 02           ld   (bc),a
6547: d8           ret  c
6548: ae           xor  (hl)
6549: d9           exx
654a: ae           xor  (hl)
654b: d6 ae        sub  $AE
654d: d7           rst  $10
654e: ae           xor  (hl)
654f: 04           inc  b
6550: 04           inc  b
6551: 5e           ld   e,(hl)
6552: ed 5f        ld   a,r
6554: ed           db   $ed
6555: d4 ee d5     call nc,$D5EE
6558: ee 5c        xor  $5C
655a: ed 5d        reti
655c: ed           db   $ed
655d: d2 ee d3     jp   nc,$D3EE
6560: ee 56        xor  $56
6562: ed 57        ld   a,i
6564: ed 5a        adc  hl,de
6566: ed 5b ed 54  ld   de,($54ED)
656a: ed 55        retn
656c: ed 58        in   e,(c)
656e: ed 59        out  (c),e
6570: ed           db   $ed
6571: 06 06        ld   b,$06
6573: 9c           sbc  a,h
6574: c9           ret
6575: 9d           sbc  a,l
6576: c9           ret
6577: b4           or   h
6578: c9           ret
6579: b5           or   l
657a: c9           ret
657b: b6           or   (hl)
657c: c9           ret
657d: b7           or   a
657e: c9           ret
657f: 9e           sbc  a,(hl)
6580: c9           ret
6581: 9f           sbc  a,a
6582: c9           ret
6583: b6           or   (hl)
6584: c9           ret
6585: b7           or   a
6586: c9           ret
6587: b4           or   h
6588: c9           ret
6589: b5           or   l
658a: c9           ret
658b: 9a           sbc  a,d
658c: c9           ret
658d: 9b           sbc  a,e
658e: c9           ret
658f: 9e           sbc  a,(hl)
6590: c9           ret
6591: 9f           sbc  a,a
6592: c9           ret
6593: b6           or   (hl)
6594: c9           ret
6595: b7           or   a
6596: c9           ret
6597: 98           sbc  a,b
6598: c9           ret
6599: 99           sbc  a,c
659a: c9           ret
659b: 9c           sbc  a,h
659c: c9           ret
659d: 9d           sbc  a,l
659e: c9           ret
659f: b4           or   h
65a0: c9           ret
65a1: b5           or   l
65a2: c9           ret
65a3: b6           or   (hl)
65a4: c9           ret
65a5: b7           or   a
65a6: c9           ret
65a7: b4           or   h
65a8: c9           ret
65a9: b5           or   l
65aa: c9           ret
65ab: 9a           sbc  a,d
65ac: c9           ret
65ad: 9b           sbc  a,e
65ae: c9           ret
65af: b4           or   h
65b0: c9           ret
65b1: b5           or   l
65b2: c9           ret
65b3: b6           or   (hl)
65b4: c9           ret
65b5: b7           or   a
65b6: c9           ret
65b7: 98           sbc  a,b
65b8: c9           ret
65b9: 99           sbc  a,c
65ba: c9           ret
65bb: 02           ld   (bc),a
65bc: 02           ld   (bc),a
65bd: b2           or   d
65be: c9           ret
65bf: b3           or   e
65c0: c9           ret
65c1: b0           or   b
65c2: c9           ret
65c3: b1           or   c
65c4: c9           ret
65c5: 08           ex   af,af'
65c6: 01 94 c9     ld   bc,$C994
65c9: e0           ret  po
65ca: bd           cp   l
65cb: ca bd da     jp   z,$DABD
65ce: b9           cp   c
65cf: d8           ret  c
65d0: b9           cp   c
65d1: d6 b9        sub  $B9
65d3: 22 b8 20     ld   ($20B8),hl
65d6: b8           cp   b
65d7: 08           ex   af,af'
65d8: 01 94 c9     ld   bc,$C994
65db: 0a           ld   a,(bc)
65dc: b8           cp   b
65dd: 0a           ld   a,(bc)
65de: b8           cp   b
65df: 0a           ld   a,(bc)
65e0: b8           cp   b
65e1: c9           ret
65e2: bd           cp   l
65e3: e8           ret  pe
65e4: bd           cp   l
65e5: e7           rst  $20
65e6: bd           cp   l
65e7: e2 b9 02     jp   po,$02B9
65ea: 08           ex   af,af'
65eb: bb           cp   e
65ec: c9           ret
65ed: 93           sub  e
65ee: c9           ret
65ef: 92           sub  d
65f0: c9           ret
65f1: 93           sub  e
65f2: c9           ret
65f3: 92           sub  d
65f4: c9           ret
65f5: 93           sub  e
65f6: c9           ret
65f7: 92           sub  d
65f8: c9           ret
65f9: 93           sub  e
65fa: c9           ret
65fb: 90           sub  b
65fc: c9           ret
65fd: 91           sub  c
65fe: c9           ret
65ff: 90           sub  b
6600: c9           ret
6601: 91           sub  c
6602: c9           ret
6603: 90           sub  b
6604: c9           ret
6605: 91           sub  c
6606: c9           ret
6607: 90           sub  b
6608: c9           ret
6609: 91           sub  c
660a: c9           ret
660b: 06 08        ld   b,$08
660d: b9           cp   c
660e: c9           ret
660f: ae           xor  (hl)
6610: c9           ret
6611: af           xor  a
6612: c9           ret
6613: ac           xor  h
6614: c9           ret
6615: ad           xor  l
6616: c9           ret
6617: ac           xor  h
6618: c9           ret
6619: ad           xor  l
661a: c9           ret
661b: ac           xor  h
661c: c9           ret
661d: b8           cp   b
661e: c9           ret
661f: ad           xor  l
6620: c9           ret
6621: ac           xor  h
6622: c9           ret
6623: ad           xor  l
6624: c9           ret
6625: ac           xor  h
6626: c9           ret
6627: ad           xor  l
6628: c9           ret
6629: ae           xor  (hl)
662a: c9           ret
662b: af           xor  a
662c: c9           ret
662d: b9           cp   c
662e: c9           ret
662f: ac           xor  h
6630: c9           ret
6631: ad           xor  l
6632: c9           ret
6633: ac           xor  h
6634: c9           ret
6635: ad           xor  l
6636: c9           ret
6637: ac           xor  h
6638: c9           ret
6639: ad           xor  l
663a: c9           ret
663b: ac           xor  h
663c: c9           ret
663d: b8           cp   b
663e: c9           ret
663f: ad           xor  l
6640: c9           ret
6641: ac           xor  h
6642: c9           ret
6643: ad           xor  l
6644: c9           ret
6645: ac           xor  h
6646: c9           ret
6647: ad           xor  l
6648: c9           ret
6649: ac           xor  h
664a: c9           ret
664b: ad           xor  l
664c: c9           ret
664d: b9           cp   c
664e: c9           ret
664f: ac           xor  h
6650: c9           ret
6651: ad           xor  l
6652: c9           ret
6653: ae           xor  (hl)
6654: c9           ret
6655: af           xor  a
6656: c9           ret
6657: ac           xor  h
6658: c9           ret
6659: ad           xor  l
665a: c9           ret
665b: ac           xor  h
665c: c9           ret
665d: b8           cp   b
665e: c9           ret
665f: ad           xor  l
6660: c9           ret
6661: ac           xor  h
6662: c9           ret
6663: ad           xor  l
6664: c9           ret
6665: ac           xor  h
6666: c9           ret
6667: ad           xor  l
6668: c9           ret
6669: ac           xor  h
666a: c9           ret
666b: ad           xor  l
666c: c9           ret
666d: 09           add  hl,bc
666e: 01 00 a8     ld   bc,$A800
6671: 00           nop
6672: a8           xor  b
6673: 00           nop
6674: a8           xor  b
6675: 00           nop
6676: a8           xor  b
6677: 00           nop
6678: a8           xor  b
6679: 00           nop
667a: a8           xor  b
667b: 00           nop
667c: a8           xor  b
667d: 00           nop
667e: a8           xor  b
667f: 00           nop
6680: a8           xor  b
6681: 04           inc  b
6682: 06 94        ld   b,$94
6684: c9           ret
6685: a4           and  h
6686: c9           ret
6687: 92           sub  d
6688: c9           ret
6689: 93           sub  e
668a: c9           ret
668b: 91           sub  c
668c: c9           ret
668d: a5           and  l
668e: c9           ret
668f: 95           sub  l
6690: c9           ret
6691: a0           and  b
6692: c9           ret
6693: 90           sub  b
6694: c9           ret
6695: 91           sub  c
6696: c9           ret
6697: 93           sub  e
6698: c9           ret
6699: a5           and  l
669a: c9           ret
669b: 94           sub  h
669c: c9           ret
669d: a4           and  h
669e: c9           ret
669f: 92           sub  d
66a0: c9           ret
66a1: 93           sub  e
66a2: c9           ret
66a3: 92           sub  d
66a4: c9           ret
66a5: a5           and  l
66a6: c9           ret
66a7: 94           sub  h
66a8: c9           ret
66a9: a0           and  b
66aa: c9           ret
66ab: 90           sub  b
66ac: c9           ret
66ad: 91           sub  c
66ae: c9           ret
66af: 90           sub  b
66b0: c9           ret
66b1: 95           sub  l
66b2: c9           ret
66b3: 0b           dec  bc
66b4: 05           dec  b
66b5: 97           sub  a
66b6: c9           ret
66b7: a2           and  d
66b8: c9           ret
66b9: a3           and  e
66ba: c9           ret
66bb: 90           sub  b
66bc: c9           ret
66bd: 91           sub  c
66be: c9           ret
66bf: 94           sub  h
66c0: c9           ret
66c1: a0           and  b
66c2: c9           ret
66c3: a1           and  c
66c4: c9           ret
66c5: 92           sub  d
66c6: c9           ret
66c7: 93           sub  e
66c8: c9           ret
66c9: 94           sub  h
66ca: c9           ret
66cb: a4           and  h
66cc: c9           ret
66cd: 92           sub  d
66ce: c9           ret
66cf: 93           sub  e
66d0: c9           ret
66d1: 91           sub  c
66d2: c9           ret
66d3: 94           sub  h
66d4: c9           ret
66d5: a0           and  b
66d6: c9           ret
66d7: a6           and  (hl)
66d8: c9           ret
66d9: a7           and  a
66da: c9           ret
66db: 93           sub  e
66dc: c9           ret
66dd: 94           sub  h
66de: c9           ret
66df: a4           and  h
66e0: c9           ret
66e1: 92           sub  d
66e2: c9           ret
66e3: 93           sub  e
66e4: c9           ret
66e5: 92           sub  d
66e6: c9           ret
66e7: 94           sub  h
66e8: c9           ret
66e9: a0           and  b
66ea: c9           ret
66eb: 90           sub  b
66ec: c9           ret
66ed: 91           sub  c
66ee: c9           ret
66ef: 90           sub  b
66f0: c9           ret
66f1: 95           sub  l
66f2: c9           ret
66f3: a4           and  h
66f4: c9           ret
66f5: 92           sub  d
66f6: c9           ret
66f7: 93           sub  e
66f8: c9           ret
66f9: a6           and  (hl)
66fa: c9           ret
66fb: 94           sub  h
66fc: c9           ret
66fd: a0           and  b
66fe: c9           ret
66ff: 90           sub  b
6700: c9           ret
6701: 91           sub  c
6702: c9           ret
6703: 93           sub  e
6704: c9           ret
6705: 94           sub  h
6706: c9           ret
6707: a4           and  h
6708: c9           ret
6709: 92           sub  d
670a: c9           ret
670b: 93           sub  e
670c: c9           ret
670d: 92           sub  d
670e: c9           ret
670f: 94           sub  h
6710: c9           ret
6711: a0           and  b
6712: c9           ret
6713: 90           sub  b
6714: c9           ret
6715: 91           sub  c
6716: c9           ret
6717: 90           sub  b
6718: c9           ret
6719: 94           sub  h
671a: c9           ret
671b: a4           and  h
671c: c9           ret
671d: 92           sub  d
671e: c9           ret
671f: 93           sub  e
6720: c9           ret
6721: 91           sub  c
6722: c9           ret
6723: 01 06 cb     ld   bc,$CB06
6726: a9           xor  c
6727: cc a9 00     call z,$00A9
672a: a8           xor  b
672b: 00           nop
672c: a8           xor  b
672d: 00           nop
672e: a8           xor  b
672f: cd a9 01     call $01A9
6732: 04           inc  b
6733: cb bd        res  7,l
6735: c9           ret
6736: bd           cp   l
6737: c9           ret
6738: bd           cp   l
6739: c9           ret
673a: bd           cp   l
673b: 03           inc  bc
673c: 06 e5        ld   b,$E5
673e: ce e5        adc  a,$E5
6740: ce e5        adc  a,$E5
6742: ce e5        adc  a,$E5
6744: ce e5        adc  a,$E5
6746: ce e5        adc  a,$E5
6748: ce e6        adc  a,$E6
674a: ce e6        adc  a,$E6
674c: ce e6        adc  a,$E6
674e: ce e6        adc  a,$E6
6750: ce e6        adc  a,$E6
6752: ce e6        adc  a,$E6
6754: ce e4        adc  a,$E4
6756: ce e4        adc  a,$E4
6758: ce e4        adc  a,$E4
675a: ce e4        adc  a,$E4
675c: ce e4        adc  a,$E4
675e: ce e4        adc  a,$E4
6760: ce 0a        adc  a,$0A
6762: 01 cd a8     ld   bc,$A8CD
6765: cc a8 cf     call z,$CFA8
6768: a8           xor  b
6769: ce a8        adc  a,$A8
676b: cd a8 cc     call $CCA8
676e: a8           xor  b
676f: cf           rst  $08
6770: a8           xor  b
6771: ce a8        adc  a,$A8
6773: cd a8 cc     call $CCA8
6776: a8           xor  b
6777: d3 00        out  ($00),a
6779: d3 01        out  ($01),a
677b: d3 0e        out  ($0E),a
677d: d3 0f        out  ($0F),a
677f: d3 04        out  ($04),a
6781: d3 03        out  ($03),a
6783: 01 00 10     ld   bc,$1000
6786: 21 00 c0     ld   hl,$C000
6789: 3e ff        ld   a,$FF
678b: 77           ld   (hl),a
678c: 96           sub  (hl)
678d: 00           nop
678e: 00           nop
678f: 77           ld   (hl),a
6790: 96           sub  (hl)
6791: 00           nop
6792: 00           nop
6793: 23           inc  hl
6794: 0b           dec  bc
6795: 79           ld   a,c
6796: b0           or   b
6797: 20 f0        jr   nz,$6789
6799: 21 01 c8     ld   hl,$C801
679c: 36 aa        ld   (hl),$AA
679e: 18 76        jr   $6816
67a0: eb           ex   de,hl
67a1: fd 21 53 a8  ld   iy,$A853
67a5: 21 10 f2     ld   hl,$F210
67a8: dd 21 ae a7  ld   ix,$A7AE
67ac: 18 25        jr   $67D3
67ae: 21 50 f5     ld   hl,$F550
67b1: 01 c0 ff     ld   bc,$FFC0
67b4: 7b           ld   a,e
67b5: e6 0f        and  $0F
67b7: 77           ld   (hl),a
67b8: 09           add  hl,bc
67b9: 7b           ld   a,e
67ba: 0f           rrca
67bb: 0f           rrca
67bc: 0f           rrca
67bd: 0f           rrca
67be: e6 0f        and  $0F
67c0: 77           ld   (hl),a
67c1: 09           add  hl,bc
67c2: 7a           ld   a,d
67c3: e6 0f        and  $0F
67c5: 77           ld   (hl),a
67c6: 09           add  hl,bc
67c7: 7a           ld   a,d
67c8: 0f           rrca
67c9: 0f           rrca
67ca: 0f           rrca
67cb: 0f           rrca
67cc: e6 0f        and  $0F
67ce: 77           ld   (hl),a
67cf: d3 05        out  ($05),a
67d1: 18 fe        jr   $67D1
67d3: d9           exx
67d4: 21 00 d0     ld   hl,$D000
67d7: 11 01 d0     ld   de,$D001
67da: 01 ff 07     ld   bc,$07FF
67dd: 36 00        ld   (hl),$00
67df: ed b0        ldir
67e1: 23           inc  hl
67e2: 13           inc  de
67e3: 01 ff 07     ld   bc,$07FF
67e6: 36 08        ld   (hl),$08
67e8: ed b0        ldir
67ea: 21 00 f0     ld   hl,$F000
67ed: 11 01 f0     ld   de,$F001
67f0: 01 ff 07     ld   bc,$07FF
67f3: 36 2d        ld   (hl),$2D
67f5: ed b0        ldir
67f7: 23           inc  hl
67f8: 13           inc  de
67f9: 11 01 f8     ld   de,$F801
67fc: 01 ff 07     ld   bc,$07FF
67ff: 36 60        ld   (hl),$60
6801: ed b0        ldir
6803: d9           exx
6804: 01 40 00     ld   bc,$0040
6807: fd 7e 00     ld   a,(iy+$00)
680a: fe ff        cp   $FF
680c: 28 06        jr   z,$6814
680e: 77           ld   (hl),a
680f: 09           add  hl,bc
6810: fd 23        inc  iy
6812: 18 f3        jr   $6807
6814: dd e9        jp   (ix)
6816: af           xor  a
6817: 6f           ld   l,a
6818: 67           ld   h,a
6819: 11 67 a8     ld   de,$A867
681c: 06 03        ld   b,$03
681e: 86           add  a,(hl)
681f: 23           inc  hl
6820: 4f           ld   c,a
6821: 7c           ld   a,h
6822: e6 3f        and  $3F
6824: b5           or   l
6825: 79           ld   a,c
6826: 20 f6        jr   nz,$681E
6828: 1a           ld   a,(de)
6829: b9           cp   c
682a: 00           nop
682b: 00           nop
682c: 13           inc  de
682d: 10 ef        djnz $681E
682f: 3a 00 c8     ld   a,($C800)
6832: fe ff        cp   $FF
6834: c3 40 02     jp   $0240
6837: 18 03        jr   $683C
6839: 3e 03        ld   a,$03
683b: 90           sub  b
683c: 57           ld   d,a
683d: fd 21 5d a8  ld   iy,$A85D
6841: 21 50 f2     ld   hl,$F250
6844: dd 21 4b a8  ld   ix,$A84B
6848: c3 d3 a7     jp   $A7D3
684b: 21 d0 f4     ld   hl,$F4D0
684e: 72           ld   (hl),d
684f: d3 05        out  ($05),a
6851: 18 fe        jr   $6851
6853: 1b           dec  de
6854: 0a           ld   a,(bc)
6855: 16 2d        ld   d,$2D
6857: 0c           inc  c
6858: 11 0e 0c     ld   de,$0C0E
685b: 14           inc  d
685c: ff           rst  $38
685d: 1b           dec  de
685e: 18 16        jr   $6876
6860: 2d           dec  l
6861: 0c           inc  c
6862: 11 0e 0c     ld   de,$0C0E
6865: 14           inc  d
6866: ff           rst  $38
6867: 95           sub  l
6868: 25           dec  h
6869: d0           ret  nc
686a: 30 31        jr   nc,$689D
686c: 05           dec  b
686d: 98           sbc  a,b
686e: 44           ld   b,h
686f: 60           ld   h,b
6870: df           rst  $18
6871: d9           exx
6872: df           rst  $18
6873: fa cd 7f     jp   m,$7FCD
6876: bd           cp   l
6877: ff           rst  $38
6878: 98           sbc  a,b
6879: 30 61        jr   nc,$68DC
687b: 01 83 70     ld   bc,$7083
687e: 80           add  a,b
687f: 93           sub  e
6880: 6b           ld   l,e
6881: 8b           adc  a,e
6882: 3f           ccf
6883: ef           rst  $28
6884: 2f           cpl
6885: bd           cp   l
6886: 7f           ld   a,a
6887: f5           push af
6888: 09           add  hl,bc
6889: 30 21        jr   nc,$68AC
688b: 10 63        djnz $68F0
688d: a3           and  e
688e: 2c           inc  l
688f: 88           adc  a,b
6890: bd           cp   l
6891: ee fb        xor  $FB
6893: f7           rst  $30
6894: 5e           ld   e,(hl)
6895: f6 ff        or   $FF
6897: bd           cp   l
6898: 38 b8        jr   c,$6852
689a: 06 00        ld   b,$00
689c: 70           ld   (hl),b
689d: 80           add  a,b
689e: 22 80 6b     ld   ($6B80),hl
68a1: fb           ei
68a2: 9d           sbc  a,l
68a3: 7e           ld   a,(hl)
68a4: fd e5        push iy
68a6: fd           db   $fd
68a7: ff           rst  $38
68a8: 99           sbc  a,c
68a9: c9           ret
68aa: 00           nop
68ab: 48           ld   c,b
68ac: 20 10        jr   nz,$68BE
68ae: 09           add  hl,bc
68af: a0           and  b
68b0: df           rst  $18
68b1: ed           db   $ed
68b2: ff           rst  $38
68b3: ff           rst  $38
68b4: ff           rst  $38
68b5: 7d           ld   a,l
68b6: 7f           ld   a,a
68b7: 77           ld   (hl),a
68b8: 4e           ld   c,(hl)
68b9: 00           nop
68ba: 08           ex   af,af'
68bb: 84           add  a,h
68bc: 02           ld   (bc),a
68bd: b0           or   b
68be: 00           nop
68bf: 11 9e bf     ld   de,$BF9E
68c2: df           rst  $18
68c3: fe eb        cp   $EB
68c5: fd           db   $fd
68c6: 76           halt
68c7: ff           rst  $38
68c8: 45           ld   b,l
68c9: 51           ld   d,c
68ca: 82           add  a,d
68cb: 2e 81        ld   l,$81
68cd: 1c           inc  e
68ce: 12           ld   (de),a
68cf: 04           inc  b
68d0: ff           rst  $38
68d1: da cb fd     jp   c,$FDCB
68d4: cf           rst  $08
68d5: fe 2d        cp   $2D
68d7: fd           db   $fd
68d8: 06 01        ld   b,$01
68da: 04           inc  b
68db: 60           ld   h,b
68dc: 06 20        ld   b,$20
68de: 00           nop
68df: 59           ld   e,c
68e0: f7           rst  $30
68e1: 77           ld   (hl),a
68e2: 3f           ccf
68e3: 3f           ccf
68e4: 7f           ld   a,a
68e5: b9           cp   c
68e6: 3f           ccf
68e7: 7f           ld   a,a
68e8: 00           nop
68e9: 09           add  hl,bc
68ea: 0b           dec  bc
68eb: 00           nop
68ec: 01 c1 00     ld   bc,$00C1
68ef: 10 ff        djnz $68F0
68f1: df           rst  $18
68f2: b9           cp   c
68f3: e7           rst  $20
68f4: bb           cp   e
68f5: bc           cp   h
68f6: e5           push hl
68f7: 7f           ld   a,a
68f8: 28 34        jr   z,$692E
68fa: a0           and  b
68fb: 8c           adc  a,h
68fc: b4           or   h
68fd: f0           ret  p
68fe: 10 0d        djnz $690D
6900: 2c           inc  l
6901: 81           add  a,c
6902: 81           add  a,c
6903: 72           ld   (hl),d
6904: 18 16        jr   $691C
6906: c4 56 6f     call nz,$6F56
6909: ed           db   $ed
690a: e7           rst  $20
690b: de de        sbc  a,$DE
690d: 3f           ccf
690e: fe ef        cp   $EF
6910: 0a           ld   a,(bc)
6911: 44           ld   b,h
6912: 09           add  hl,bc
6913: 12           ld   (de),a
6914: 42           ld   b,d
6915: 01 82 10     ld   bc,$1082
6918: fa ff 77     jp   m,$77FF
691b: be           cp   (hl)
691c: 6b           ld   l,e
691d: bd           cp   l
691e: d9           exx
691f: ff           rst  $38
6920: 18 28        jr   $694A
6922: 02           ld   (bc),a
6923: 40           ld   b,b
6924: 45           ld   b,l
6925: 8c           adc  a,h
6926: 62           ld   h,d
6927: 5d           ld   e,l
6928: ff           rst  $38
6929: ef           rst  $28
692a: 7f           ld   a,a
692b: de f7        sbc  a,$F7
692d: e9           jp   (hl)
692e: 5b           ld   e,e
692f: bf           cp   a
6930: 04           inc  b
6931: 91           sub  c
6932: 15           dec  d
6933: 50           ld   d,b
6934: 01 42 9b     ld   bc,$9B42
6937: 54           ld   d,h
6938: 37           scf
6939: fb           ei
693a: bc           cp   h
693b: df           rst  $18
693c: 77           ld   (hl),a
693d: f5           push af
693e: 8a           adc  a,d
693f: af           xor  a
6940: 10 31        djnz $6973
6942: 00           nop
6943: 0a           ld   a,(bc)
6944: 03           inc  bc
6945: d8           ret  c
6946: 0e 8d        ld   c,$8D
6948: 5b           ld   e,e
6949: ff           rst  $38
694a: 1f           rra
694b: ff           rst  $38
694c: dd 75 3e     ld   (ix+$3e),l
694f: ee 0d        xor  $0D
6951: 68           ld   l,b
6952: 00           nop
6953: 20 0b        jr   nz,$6960
6955: 40           ld   b,b
6956: 00           nop
6957: 05           dec  b
6958: 1f           rra
6959: ff           rst  $38
695a: df           rst  $18
695b: 77           ld   (hl),a
695c: 4f           ld   c,a
695d: ff           rst  $38
695e: b7           or   a
695f: fe 0c        cp   $0C
6961: 08           ex   af,af'
6962: 28 5a        jr   z,$69BE
6964: 40           ld   b,b
6965: 80           add  a,b
6966: 08           ex   af,af'
6967: 0c           inc  c
6968: 1f           rra
6969: db 3f        in   a,($3F)
696b: fb           ei
696c: bf           cp   a
696d: 5b           ld   e,e
696e: ce ff        adc  a,$FF
6970: 00           nop
6971: 90           sub  b
6972: 0a           ld   a,(bc)
6973: 10 85        djnz $68FA
6975: 01 81 53     ld   bc,$5381
6978: ff           rst  $38
6979: 6f           ld   l,a
697a: af           xor  a
697b: af           xor  a
697c: 6f           ld   l,a
697d: df           rst  $18
697e: b7           or   a
697f: ef           rst  $28
6980: 25           dec  h
6981: b1           or   c
6982: 6a           ld   l,d
6983: 84           add  a,h
6984: a0           and  b
6985: 20 6e        jr   nz,$69F5
6987: 41           ld   b,c
6988: de b7        sbc  a,$B7
698a: 63           ld   h,e
698b: f3           di
698c: df           rst  $18
698d: f8           ret  m
698e: f3           di
698f: df           rst  $18
6990: 08           ex   af,af'
6991: 00           nop
6992: 02           ld   (bc),a
6993: 01 61 d0     ld   bc,$D061
6996: 1a           ld   a,(de)
6997: 00           nop
6998: d3 fb        out  ($FB),a
699a: ef           rst  $28
699b: fb           ei
699c: 96           sub  (hl)
699d: 7e           ld   a,(hl)
699e: a0           and  b
699f: d7           rst  $10
69a0: dd           db   $dd
69a1: 81           add  a,c
69a2: 00           nop
69a3: 04           inc  b
69a4: 07           rlca
69a5: 20 04        jr   nz,$69AB
69a7: 03           inc  bc
69a8: d7           rst  $10
69a9: f5           push af
69aa: a9           xor  c
69ab: df           rst  $18
69ac: cf           rst  $08
69ad: 52           ld   d,d
69ae: f6 ff        or   $FF
69b0: 05           dec  b
69b1: 06 41        ld   b,$41
69b3: 42           ld   b,d
69b4: 08           ex   af,af'
69b5: 84           add  a,h
69b6: 20 84        jr   nz,$693C
69b8: ff           rst  $38
69b9: eb           ex   de,hl
69ba: dd 77 df     ld   (ix-$21),a
69bd: 6e           ld   l,(hl)
69be: f6 ff        or   $FF
69c0: 0d           dec  c
69c1: 01 04 c0     ld   bc,$C004
69c4: 44           ld   b,h
69c5: 01 00 93     ld   bc,$9300
69c8: 7f           ld   a,a
69c9: ff           rst  $38
69ca: fd           db   $fd
69cb: ff           rst  $38
69cc: d7           rst  $10
69cd: 7d           ld   a,l
69ce: ef           rst  $28
69cf: ed           db   $ed
69d0: 08           ex   af,af'
69d1: a4           and  h
69d2: 01 22 00     ld   bc,$0022
69d5: 06 28        ld   b,$28
69d7: 28 be        jr   z,$6997
69d9: be           cp   (hl)
69da: 1f           rra
69db: fd           db   $fd
69dc: bf           cp   a
69dd: f3           di
69de: fe ff        cp   $FF
69e0: 57           ld   d,a
69e1: 85           add  a,l
69e2: 01 02 02     ld   bc,$0202
69e5: 55           ld   d,l
69e6: 01 10 f9     ld   bc,$F910
69e9: b1           or   c
69ea: 5f           ld   e,a
69eb: de fb        sbc  a,$FB
69ed: bf           cp   a
69ee: bf           cp   a
69ef: bf           cp   a
69f0: 13           inc  de
69f1: 06 00        ld   b,$00
69f3: 30 04        jr   nc,$69F9
69f5: 5d           ld   e,l
69f6: 05           dec  b
69f7: 02           ld   (bc),a
69f8: 7b           ld   a,e
69f9: 38 fb        jr   c,$69F6
69fb: f7           rst  $30
69fc: ff           rst  $38
69fd: d9           exx
69fe: ef           rst  $28
69ff: ef           rst  $28
6a00: bf           cp   a
6a01: eb           ex   de,hl
6a02: eb           ex   de,hl
6a03: ff           rst  $38
6a04: 9f           sbc  a,a
6a05: f5           push af
6a06: bf           cp   a
6a07: ef           rst  $28
6a08: 09           add  hl,bc
6a09: 84           add  a,h
6a0a: 08           ex   af,af'
6a0b: 09           add  hl,bc
6a0c: 11 c0 41     ld   de,$41C0
6a0f: e0           ret  po
6a10: fe 34        cp   $34
6a12: 37           scf
6a13: fd           db   $fd
6a14: 7f           ld   a,a
6a15: f9           ld   sp,hl
6a16: bf           cp   a
6a17: ff           rst  $38
6a18: 88           adc  a,b
6a19: 07           rlca
6a1a: 02           ld   (bc),a
6a1b: 30 02        jr   nc,$6A1F
6a1d: 80           add  a,b
6a1e: 14           inc  d
6a1f: 80           add  a,b
6a20: de df        sbc  a,$DF
6a22: ff           rst  $38
6a23: fe f7        cp   $F7
6a25: db ef        in   a,($EF)
6a27: ff           rst  $38
6a28: 0d           dec  c
6a29: e5           push hl
6a2a: c8           ret  z
6a2b: 30 2b        jr   nc,$6A58
6a2d: c0           ret  nz
6a2e: 08           ex   af,af'
6a2f: 06 7f        ld   b,$7F
6a31: fe 64        cp   $64
6a33: ff           rst  $38
6a34: af           xor  a
6a35: af           xor  a
6a36: df           rst  $18
6a37: ff           rst  $38
6a38: 08           ex   af,af'
6a39: 42           ld   b,d
6a3a: 02           ld   (bc),a
6a3b: 02           ld   (bc),a
6a3c: 4c           ld   c,h
6a3d: 03           inc  bc
6a3e: 4d           ld   c,l
6a3f: 81           add  a,c
6a40: 9b           sbc  a,e
6a41: 79           ld   a,c
6a42: dd           db   $dd
6a43: ff           rst  $38
6a44: 3b           dec  sp
6a45: ff           rst  $38
6a46: 6d           ld   l,l
6a47: ff           rst  $38
6a48: 1d           dec  e
6a49: b8           cp   b
6a4a: 00           nop
6a4b: 11 4e 20     ld   de,$204E
6a4e: 0a           ld   a,(bc)
6a4f: 98           sbc  a,b
6a50: ff           rst  $38
6a51: ff           rst  $38
6a52: 82           add  a,d
6a53: 7f           ld   a,a
6a54: ef           rst  $28
6a55: f2 7d ef     jp   p,$EF7D
6a58: 01 6c 59     ld   bc,$596C
6a5b: 80           add  a,b
6a5c: 04           inc  b
6a5d: a0           and  b
6a5e: 3c           inc  a
6a5f: 22 77 f7     ld   ($F777),hl
6a62: 7f           ld   a,a
6a63: ff           rst  $38
6a64: ff           rst  $38
6a65: ff           rst  $38
6a66: d7           rst  $10
6a67: d2 58 80     jp   nc,$8058
6a6a: 44           ld   b,h
6a6b: 88           adc  a,b
6a6c: 0d           dec  c
6a6d: 80           add  a,b
6a6e: 28 28        jr   z,$6A98
6a70: 7b           ld   a,e
6a71: ec fb fa     call pe,$FAFB
6a74: 7f           ld   a,a
6a75: fe e7        cp   $E7
6a77: ff           rst  $38
6a78: 13           inc  de
6a79: 10 13        djnz $6A8E
6a7b: 80           add  a,b
6a7c: 8a           adc  a,d
6a7d: 40           ld   b,b
6a7e: 00           nop
6a7f: 22 ef fc     ld   ($FCEF),hl
6a82: fd           db   $fd
6a83: fe 6e        cp   $6E
6a85: d7           rst  $10
6a86: 2a 5e 0c     ld   hl,($0C5E)
6a89: d0           ret  nc
6a8a: 08           ex   af,af'
6a8b: 20 10        jr   nz,$6A9D
6a8d: 10 01        djnz $6A90
6a8f: 00           nop
6a90: ff           rst  $38
6a91: df           rst  $18
6a92: ff           rst  $38
6a93: 77           ld   (hl),a
6a94: 7f           ld   a,a
6a95: 5b           ld   e,e
6a96: 7d           ld   a,l
6a97: ff           rst  $38
6a98: 07           rlca
6a99: 68           ld   l,b
6a9a: 07           rlca
6a9b: 40           ld   b,b
6a9c: 86           add  a,(hl)
6a9d: c0           ret  nz
6a9e: 80           add  a,b
6a9f: 68           ld   l,b
6aa0: bf           cp   a
6aa1: ef           rst  $28
6aa2: fb           ei
6aa3: fe fe        cp   $FE
6aa5: e3           ex   (sp),hl
6aa6: ff           rst  $38
6aa7: 77           ld   (hl),a
6aa8: 2d           dec  l
6aa9: 20 02        jr   nz,$6AAD
6aab: c0           ret  nz
6aac: 08           ex   af,af'
6aad: 40           ld   b,b
6aae: 0a           ld   a,(bc)
6aaf: 08           ex   af,af'
6ab0: fb           ei
6ab1: f7           rst  $30
6ab2: df           rst  $18
6ab3: d7           rst  $10
6ab4: fb           ei
6ab5: 43           ld   b,e
6ab6: 75           ld   (hl),l
6ab7: f7           rst  $30
6ab8: 15           dec  d
6ab9: 70           ld   (hl),b
6aba: 44           ld   b,h
6abb: 00           nop
6abc: 00           nop
6abd: 90           sub  b
6abe: 0b           dec  bc
6abf: 12           ld   (de),a
6ac0: 6f           ld   l,a
6ac1: f8           ret  m
6ac2: bf           cp   a
6ac3: fd           db   $fd
6ac4: ff           rst  $38
6ac5: ba           cp   d
6ac6: 7e           ld   a,(hl)
6ac7: f9           ld   sp,hl
6ac8: 48           ld   c,b
6ac9: c0           ret  nz
6aca: 26 60        ld   h,$60
6acc: bd           cp   l
6acd: c6 03        add  a,$03
6acf: 2a 7f a9     ld   hl,($A97F)
6ad2: fe ef        cp   $EF
6ad4: 7d           ld   a,l
6ad5: ff           rst  $38
6ad6: 57           ld   d,a
6ad7: 9b           sbc  a,e
6ad8: 19           add  hl,de
6ad9: a4           and  h
6ada: 81           add  a,c
6adb: 98           sbc  a,b
6adc: 82           add  a,d
6add: 00           nop
6ade: 01 60 af     ld   bc,$AF60
6ae1: 7f           ld   a,a
6ae2: cb f6        set  6,(hl)
6ae4: cf           rst  $08
6ae5: ff           rst  $38
6ae6: 4f           ld   c,a
6ae7: f7           rst  $30
6ae8: 09           add  hl,bc
6ae9: 20 04        jr   nz,$6AEF
6aeb: 01 44 e0     ld   bc,$E044
6aee: 44           ld   b,h
6aef: 20 fc        jr   nz,$6AED
6af1: f1           pop  af
6af2: dc fe fb     call c,$FBFE
6af5: b3           or   e
6af6: fd           db   $fd
6af7: f2 01 11     jp   p,$1101
6afa: 01 6c 48     ld   bc,$486C
6afd: e0           ret  po
6afe: 00           nop
6aff: 32 81 40     ld   ($4081),a
6b02: 00           nop
6b03: d2 10 88     jp   nc,$8810
6b06: 0c           inc  c
6b07: 10 9f        djnz $6AA8
6b09: fd           db   $fd
6b0a: fb           ei
6b0b: fb           ei
6b0c: 0f           rrca
6b0d: f5           push af
6b0e: ef           rst  $28
6b0f: df           rst  $18
6b10: 08           ex   af,af'
6b11: 34           inc  (hl)
6b12: 00           nop
6b13: aa           xor  d
6b14: 20 f2        jr   nz,$6B08
6b16: 14           inc  d
6b17: 40           ld   b,b
6b18: 3b           dec  sp
6b19: 69           ld   l,c
6b1a: ae           xor  (hl)
6b1b: 77           ld   (hl),a
6b1c: df           rst  $18
6b1d: c9           ret
6b1e: 69           ld   l,c
6b1f: eb           ex   de,hl
6b20: 0a           ld   a,(bc)
6b21: 58           ld   e,b
6b22: d3 90        out  ($90),a
6b24: 08           ex   af,af'
6b25: c0           ret  nz
6b26: 01 00 cf     ld   bc,$CF00
6b29: fd           db   $fd
6b2a: bf           cp   a
6b2b: fb           ei
6b2c: 7f           ld   a,a
6b2d: f6 5f        or   $5F
6b2f: ff           rst  $38
6b30: 23           inc  hl
6b31: 00           nop
6b32: 48           ld   c,b
6b33: 00           nop
6b34: 00           nop
6b35: 00           nop
6b36: 06 75        ld   b,$75
6b38: df           rst  $18
6b39: 79           ld   a,c
6b3a: bf           cp   a
6b3b: 7d           ld   a,l
6b3c: af           xor  a
6b3d: f9           ld   sp,hl
6b3e: 7a           ld   a,d
6b3f: df           rst  $18
6b40: 89           adc  a,c
6b41: 67           ld   h,a
6b42: 01 d0 46     ld   bc,$46D0
6b45: e3           ex   (sp),hl
6b46: 0c           inc  c
6b47: 42           ld   b,d
6b48: 7f           ld   a,a
6b49: 75           ld   (hl),l
6b4a: df           rst  $18
6b4b: d9           exx
6b4c: 9f           sbc  a,a
6b4d: d8           ret  c
6b4e: 4f           ld   c,a
6b4f: f7           rst  $30
6b50: 10 30        djnz $6B82
6b52: 42           ld   b,d
6b53: 4f           ld   c,a
6b54: 00           nop
6b55: c1           pop  bc
6b56: 05           dec  b
6b57: 90           sub  b
6b58: 6b           ld   l,e
6b59: ff           rst  $38
6b5a: 4f           ld   c,a
6b5b: fe f8        cp   $F8
6b5d: ad           xor  l
6b5e: b7           or   a
6b5f: ef           rst  $28
6b60: 18 50        jr   $6BB2
6b62: 04           inc  b
6b63: 02           ld   (bc),a
6b64: 11 00 00     ld   de,$0000
6b67: 47           ld   b,a
6b68: 7f           ld   a,a
6b69: ef           rst  $28
6b6a: ef           rst  $28
6b6b: de 6f        sbc  a,$6F
6b6d: 67           ld   h,a
6b6e: d5           push de
6b6f: f7           rst  $30
6b70: 48           ld   c,b
6b71: c0           ret  nz
6b72: 00           nop
6b73: 40           ld   b,b
6b74: 44           ld   b,h
6b75: a8           xor  b
6b76: 04           inc  b
6b77: 80           add  a,b
6b78: 7b           ld   a,e
6b79: fa db ff     jp   m,$FFDB
6b7c: 2f           cpl
6b7d: 69           ld   l,c
6b7e: ff           rst  $38
6b7f: ff           rst  $38
6b80: 49           ld   c,c
6b81: 34           inc  (hl)
6b82: 44           ld   b,h
6b83: 30 01        jr   nc,$6B86
6b85: 04           inc  b
6b86: 04           inc  b
6b87: 11 ef 7d     ld   de,$7DEF
6b8a: 4f           ld   c,a
6b8b: bf           cp   a
6b8c: 6f           ld   l,a
6b8d: 5e           ld   e,(hl)
6b8e: 8f           adc  a,a
6b8f: eb           ex   de,hl
6b90: dd           db   $dd
6b91: c0           ret  nz
6b92: 0c           inc  c
6b93: 82           add  a,d
6b94: 27           daa
6b95: 00           nop
6b96: 00           nop
6b97: 10 cf        djnz $6B68
6b99: 7f           ld   a,a
6b9a: af           xor  a
6b9b: ea c6 e5     jp   pe,$E5C6
6b9e: cf           rst  $08
6b9f: ff           rst  $38
6ba0: 02           ld   (bc),a
6ba1: a0           and  b
6ba2: 1a           ld   a,(de)
6ba3: 22 0d a0     ld   ($A00D),hl
6ba6: 02           ld   (bc),a
6ba7: c8           ret  z
6ba8: df           rst  $18
6ba9: f9           ld   sp,hl
6baa: de fe        sbc  a,$FE
6bac: ef           rst  $28
6bad: ff           rst  $38
6bae: fb           ei
6baf: 72           ld   (hl),d
6bb0: 0b           dec  bc
6bb1: c4 0f 30     call nz,$300F
6bb4: 00           nop
6bb5: 00           nop
6bb6: 47           ld   b,a
6bb7: 16 df        ld   d,$DF
6bb9: be           cp   (hl)
6bba: ed           db   $ed
6bbb: f7           rst  $30
6bbc: ff           rst  $38
6bbd: fb           ei
6bbe: dd           db   $dd
6bbf: ff           rst  $38
6bc0: 10 ea        djnz $6BAC
6bc2: 10 38        djnz $6BFC
6bc4: 02           ld   (bc),a
6bc5: e1           pop  hl
6bc6: 18 4a        jr   $6C12
6bc8: ff           rst  $38
6bc9: 6d           ld   l,l
6bca: 3c           inc  a
6bcb: df           rst  $18
6bcc: ff           rst  $38
6bcd: f3           di
6bce: 7e           ld   a,(hl)
6bcf: f9           ld   sp,hl
6bd0: 9c           sbc  a,h
6bd1: 3c           inc  a
6bd2: 02           ld   (bc),a
6bd3: 40           ld   b,b
6bd4: 07           rlca
6bd5: 00           nop
6bd6: 09           add  hl,bc
6bd7: 60           ld   h,b
6bd8: 7f           ld   a,a
6bd9: c1           pop  bc
6bda: fe 2c        cp   $2C
6bdc: ca 7b 7f     jp   z,$7F7B
6bdf: ef           rst  $28
6be0: 3b           dec  sp
6be1: 20 01        jr   nz,$6BE4
6be3: 71           ld   (hl),c
6be4: 03           inc  bc
6be5: 60           ld   h,b
6be6: 04           inc  b
6be7: 80           add  a,b
6be8: 7d           ld   a,l
6be9: bb           cp   e
6bea: c7           rst  $00
6beb: f7           rst  $30
6bec: 7f           ld   a,a
6bed: b4           or   h
6bee: de f7        sbc  a,$F7
6bf0: 52           ld   d,d
6bf1: 90           sub  b
6bf2: 00           nop
6bf3: 00           nop
6bf4: 85           add  a,l
6bf5: c0           ret  nz
6bf6: 46           ld   b,(hl)
6bf7: 82           add  a,d
6bf8: bf           cp   a
6bf9: ff           rst  $38
6bfa: df           rst  $18
6bfb: b5           or   l
6bfc: df           rst  $18
6bfd: 7c           ld   a,h
6bfe: 1f           rra
6bff: e3           ex   (sp),hl
6c00: ff           rst  $38
6c01: ff           rst  $38
6c02: bf           cp   a
6c03: f4 ff ff     call p,$FFFF
6c06: b5           or   l
6c07: ff           rst  $38
6c08: 04           inc  b
6c09: 10 10        djnz $6C1B
6c0b: c2 01 6c     jp   nz,$6C01
6c0e: 08           ex   af,af'
6c0f: c1           pop  bc
6c10: ef           rst  $28
6c11: fe 5f        cp   $5F
6c13: d4 ff fd     call nc,$FDFF
6c16: 5e           ld   e,(hl)
6c17: ff           rst  $38
6c18: 50           ld   d,b
6c19: 90           sub  b
6c1a: 08           ex   af,af'
6c1b: 24           inc  h
6c1c: 12           ld   (de),a
6c1d: 05           dec  b
6c1e: 18 81        jr   $6BA1
6c20: df           rst  $18
6c21: e3           ex   (sp),hl
6c22: 47           ld   b,a
6c23: ff           rst  $38
6c24: bf           cp   a
6c25: fe f3        cp   $F3
6c27: ef           rst  $28
6c28: 41           ld   b,c
6c29: 80           add  a,b
6c2a: 10 c4        djnz $6BF0
6c2c: 40           ld   b,b
6c2d: 00           nop
6c2e: 2c           inc  l
6c2f: 89           adc  a,c
6c30: 6c           ld   l,h
6c31: df           rst  $18
6c32: 74           ld   (hl),h
6c33: ff           rst  $38
6c34: 7f           ld   a,a
6c35: ef           rst  $28
6c36: f7           rst  $30
6c37: ff           rst  $38
6c38: 08           ex   af,af'
6c39: 20 06        jr   nz,$6C41
6c3b: c2 00 00     jp   nz,$0000
6c3e: 21 80 bf     ld   hl,$BF80
6c41: aa           xor  d
6c42: a8           xor  b
6c43: 7b           ld   a,e
6c44: fd           db   $fd
6c45: bf           cp   a
6c46: 7b           ld   a,e
6c47: ff           rst  $38
6c48: 0a           ld   a,(bc)
6c49: 10 02        djnz $6C4D
6c4b: 43           ld   b,e
6c4c: 2c           inc  l
6c4d: 10 00        djnz $6C4F
6c4f: b1           or   c
6c50: ff           rst  $38
6c51: 7b           ld   a,e
6c52: 5e           ld   e,(hl)
6c53: ff           rst  $38
6c54: fd           db   $fd
6c55: aa           xor  d
6c56: cb fc        set  7,h
6c58: 02           ld   (bc),a
6c59: 3a 03 49     ld   a,($4903)
6c5c: 32 30 2c     ld   ($2C30),a
6c5f: 88           adc  a,b
6c60: bf           cp   a
6c61: ff           rst  $38
6c62: d7           rst  $10
6c63: ff           rst  $38
6c64: ef           rst  $28
6c65: bd           cp   l
6c66: df           rst  $18
6c67: 7f           ld   a,a
6c68: 20 24        jr   nz,$6C8E
6c6a: 22 de ec     ld   ($ECDE),hl
6c6d: 30 9b        jr   nc,$6C0A
6c6f: d5           push de
6c70: eb           ex   de,hl
6c71: 1b           dec  de
6c72: d5           push de
6c73: bf           cp   a
6c74: e6 bf        and  $BF
6c76: bf           cp   a
6c77: b7           or   a
6c78: 20 70        jr   nz,$6CEA
6c7a: 0d           dec  c
6c7b: a0           and  b
6c7c: 14           inc  d
6c7d: 3c           inc  a
6c7e: 05           dec  b
6c7f: cb ff        set  7,a
6c81: f9           ld   sp,hl
6c82: ff           rst  $38
6c83: bf           cp   a
6c84: fe f9        cp   $F9
6c86: 5e           ld   e,(hl)
6c87: e9           jp   (hl)
6c88: 01 ac 07     ld   bc,$07AC
6c8b: 58           ld   e,b
6c8c: 12           ld   (de),a
6c8d: e0           ret  po
6c8e: 00           nop
6c8f: af           xor  a
6c90: b9           cp   c
6c91: f5           push af
6c92: dd           db   $dd
6c93: df           rst  $18
6c94: df           rst  $18
6c95: 3c           inc  a
6c96: 74           ld   (hl),h
6c97: bf           cp   a
6c98: 2c           inc  l
6c99: 05           dec  b
6c9a: 08           ex   af,af'
6c9b: d0           ret  nc
6c9c: 18 e4        jr   $6C82
6c9e: 24           inc  h
6c9f: c9           ret
6ca0: bf           cp   a
6ca1: ed bb        otdr
6ca3: db ff        in   a,($FF)
6ca5: df           rst  $18
6ca6: 9b           sbc  a,e
6ca7: 76           halt
6ca8: a9           xor  c
6ca9: 20 08        jr   nz,$6CB3
6cab: 80           add  a,b
6cac: 12           ld   (de),a
6cad: 60           ld   h,b
6cae: 00           nop
6caf: c1           pop  bc
6cb0: ff           rst  $38
6cb1: ff           rst  $38
6cb2: 53           ld   d,e
6cb3: af           xor  a
6cb4: b7           or   a
6cb5: f2 d7 fb     jp   p,$FBD7
6cb8: 02           ld   (bc),a
6cb9: e0           ret  po
6cba: 28 50        jr   z,$6D0C
6cbc: 82           add  a,d
6cbd: 40           ld   b,b
6cbe: 04           inc  b
6cbf: 05           dec  b
6cc0: 7f           ld   a,a
6cc1: eb           ex   de,hl
6cc2: 79           ld   a,c
6cc3: ff           rst  $38
6cc4: fd           db   $fd
6cc5: df           rst  $18
6cc6: ee ef        xor  $EF
6cc8: 04           inc  b
6cc9: 2a 09 31     ld   hl,($3109)
6ccc: 80           add  a,b
6ccd: 55           ld   d,l
6cce: 08           ex   af,af'
6ccf: f6 fe        or   $FE
6cd1: ba           cp   d
6cd2: bf           cp   a
6cd3: ff           rst  $38
6cd4: fd           db   $fd
6cd5: ff           rst  $38
6cd6: 59           ld   e,c
6cd7: ff           rst  $38
6cd8: 80           add  a,b
6cd9: b9           cp   c
6cda: 80           add  a,b
6cdb: 02           ld   (bc),a
6cdc: 10 00        djnz $6CDE
6cde: 02           ld   (bc),a
6cdf: a3           and  e
6ce0: df           rst  $18
6ce1: f3           di
6ce2: 5f           ld   e,a
6ce3: ff           rst  $38
6ce4: ff           rst  $38
6ce5: b2           or   d
6ce6: e7           rst  $20
6ce7: df           rst  $18
6ce8: 00           nop
6ce9: 40           ld   b,b
6cea: 42           ld   b,d
6ceb: 2b           dec  hl
6cec: 20 10        jr   nz,$6CFE
6cee: 04           inc  b
6cef: 9d           sbc  a,l
6cf0: bc           cp   h
6cf1: ed           db   $ed
6cf2: 3f           ccf
6cf3: fe ff        cp   $FF
6cf5: 59           ld   e,c
6cf6: aa           xor  d
6cf7: fb           ei
6cf8: 87           add  a,a
6cf9: 30 88        jr   nc,$6C83
6cfb: 45           ld   b,l
6cfc: 40           ld   b,b
6cfd: 89           adc  a,c
6cfe: 0c           inc  c
6cff: 01 08 f3     ld   bc,$F308
6d02: 02           ld   (bc),a
6d03: 68           ld   l,b
6d04: 18 08        jr   $6D0E
6d06: 00           nop
6d07: e2 ef a4     jp   po,$A4EF
6d0a: 9e           sbc  a,(hl)
6d0b: f3           di
6d0c: fe ff        cp   $FF
6d0e: e9           jp   (hl)
6d0f: fe 38        cp   $38
6d11: 44           ld   b,h
6d12: 02           ld   (bc),a
6d13: 5e           ld   e,(hl)
6d14: b0           or   b
6d15: 18 8f        jr   $6CA6
6d17: a2           and  d
6d18: dd           db   $dd
6d19: ee 6f        xor  $6F
6d1b: ff           rst  $38
6d1c: df           rst  $18
6d1d: 58           ld   e,b
6d1e: f6 bf        or   $BF
6d20: 46           ld   b,(hl)
6d21: 4e           ld   c,(hl)
6d22: 00           nop
6d23: a6           and  (hl)
6d24: 40           ld   b,b
6d25: 71           ld   (hl),c
6d26: 51           ld   d,c
6d27: 87           add  a,a
6d28: fe ae        cp   $AE
6d2a: 5b           ld   e,e
6d2b: fe ff        cp   $FF
6d2d: f7           rst  $30
6d2e: 7f           ld   a,a
6d2f: fd           db   $fd
6d30: c1           pop  bc
6d31: 60           ld   h,b
6d32: 40           ld   b,b
6d33: 20 42        jr   nz,$6D77
6d35: 00           nop
6d36: 0c           inc  c
6d37: 16 fe        ld   d,$FE
6d39: ff           rst  $38
6d3a: fa ff ff     jp   m,$FFFF
6d3d: c1           pop  bc
6d3e: fe ff        cp   $FF
6d40: 00           nop
6d41: 02           ld   (bc),a
6d42: 08           ex   af,af'
6d43: 32 04 8a     ld   ($8A04),a
6d46: 40           ld   b,b
6d47: 49           ld   c,c
6d48: f7           rst  $30
6d49: 73           ld   (hl),e
6d4a: ff           rst  $38
6d4b: fe fb        cp   $FB
6d4d: f9           ld   sp,hl
6d4e: fe bd        cp   $BD
6d50: 4e           ld   c,(hl)
6d51: 04           inc  b
6d52: 49           ld   c,c
6d53: 46           ld   b,(hl)
6d54: 30 81        jr   nc,$6CD7
6d56: 08           ex   af,af'
6d57: 24           inc  h
6d58: fa 3f de     jp   m,$DE3F
6d5b: 7f           ld   a,a
6d5c: 2f           cpl
6d5d: d2 4d f3     jp   nc,$F34D
6d60: 00           nop
6d61: 29           add  hl,hl
6d62: 03           inc  bc
6d63: 01 e0 1a     ld   bc,$1AE0
6d66: 20 8d        jr   nz,$6CF5
6d68: c5           push bc
6d69: 74           ld   (hl),h
6d6a: 30 ef        jr   nc,$6D5B
6d6c: ee 7f        xor  $7F
6d6e: ad           xor  l
6d6f: fe 08        cp   $08
6d71: e9           jp   (hl)
6d72: 88           adc  a,b
6d73: 20 43        jr   nz,$6DB8
6d75: 13           inc  de
6d76: 12           ld   (de),a
6d77: 1b           dec  de
6d78: f7           rst  $30
6d79: ff           rst  $38
6d7a: f5           push af
6d7b: ff           rst  $38
6d7c: b7           or   a
6d7d: fb           ei
6d7e: d7           rst  $10
6d7f: f5           push af
6d80: 05           dec  b
6d81: 10 20        djnz $6DA3
6d83: 06 58        ld   b,$58
6d85: a8           xor  b
6d86: 0c           inc  c
6d87: e6 5f        and  $5F
6d89: f3           di
6d8a: ce f7        adc  a,$F7
6d8c: fd           db   $fd
6d8d: f1           pop  af
6d8e: cc 93 45     call z,$4593
6d91: a0           and  b
6d92: 40           ld   b,b
6d93: 09           add  hl,bc
6d94: 10 a0        djnz $6D36
6d96: 1c           inc  e
6d97: c0           ret  nz
6d98: ff           rst  $38
6d99: f2 b7 fd     jp   p,$FDB7
6d9c: 9d           sbc  a,l
6d9d: a5           and  l
6d9e: df           rst  $18
6d9f: ef           rst  $28
6da0: 0c           inc  c
6da1: 50           ld   d,b
6da2: 00           nop
6da3: 60           ld   h,b
6da4: 10 d2        djnz $6D78
6da6: 10 4c        djnz $6DF4
6da8: ff           rst  $38
6da9: fe ab        cp   $AB
6dab: f9           ld   sp,hl
6dac: 7e           ld   a,(hl)
6dad: 7f           ld   a,a
6dae: bf           cp   a
6daf: ff           rst  $38
6db0: 08           ex   af,af'
6db1: 06 08        ld   b,$08
6db3: 00           nop
6db4: 23           inc  hl
6db5: 23           inc  hl
6db6: 01 8d 5f     ld   bc,$5F8D
6db9: f7           rst  $30
6dba: 6b           ld   l,e
6dbb: b7           or   a
6dbc: ff           rst  $38
6dbd: fc 4f f7     call m,$F74F
6dc0: 20 b0        jr   nz,$6D72
6dc2: 48           ld   c,b
6dc3: 12           ld   (de),a
6dc4: a6           and  (hl)
6dc5: ea 1c 0b     jp   pe,$0B1C
6dc8: f8           ret  m
6dc9: fe 1f        cp   $1F
6dcb: ff           rst  $38
6dcc: ff           rst  $38
6dcd: d5           push de
6dce: 0f           rrca
6dcf: fb           ei
6dd0: 60           ld   h,b
6dd1: d0           ret  nc
6dd2: a4           and  h
6dd3: 8a           adc  a,d
6dd4: 40           ld   b,b
6dd5: 18 02        jr   $6DD9
6dd7: e1           pop  hl
6dd8: ff           rst  $38
6dd9: fb           ei
6dda: 6f           ld   l,a
6ddb: fb           ei
6ddc: ef           rst  $28
6ddd: b7           or   a
6dde: 75           ld   (hl),l
6ddf: f7           rst  $30
6de0: 19           add  hl,de
6de1: c8           ret  z
6de2: 08           ex   af,af'
6de3: e8           ret  pe
6de4: 0a           ld   a,(bc)
6de5: 00           nop
6de6: 2a 35 8e     ld   hl,($8E35)
6de9: 3d           dec  a
6dea: bb           cp   e
6deb: ff           rst  $38
6dec: aa           xor  d
6ded: ff           rst  $38
6dee: bf           cp   a
6def: ff           rst  $38
6df0: 08           ex   af,af'
6df1: 10 98        djnz $6D8B
6df3: 4a           ld   c,d
6df4: 00           nop
6df5: 90           sub  b
6df6: 00           nop
6df7: 0a           ld   a,(bc)
6df8: 1d           dec  e
6df9: a6           and  (hl)
6dfa: 9f           sbc  a,a
6dfb: ff           rst  $38
6dfc: f3           di
6dfd: ff           rst  $38
6dfe: f7           rst  $30
6dff: df           rst  $18
6e00: ff           rst  $38
6e01: eb           ex   de,hl
6e02: 37           scf
6e03: ff           rst  $38
6e04: ff           rst  $38
6e05: 6f           ld   l,a
6e06: 3e bf        ld   a,$BF
6e08: 00           nop
6e09: 90           sub  b
6e0a: 81           add  a,c
6e0b: 8c           adc  a,h
6e0c: 00           nop
6e0d: 74           ld   (hl),h
6e0e: 09           add  hl,bc
6e0f: 1a           ld   a,(de)
6e10: f7           rst  $30
6e11: 79           ld   a,c
6e12: 5a           ld   e,d
6e13: f5           push af
6e14: df           rst  $18
6e15: e2 ff e8     jp   po,$E8FF
6e18: 80           add  a,b
6e19: 40           ld   b,b
6e1a: 41           ld   b,c
6e1b: b0           or   b
6e1c: 52           ld   d,d
6e1d: 50           ld   d,b
6e1e: a2           and  d
6e1f: d0           ret  nc
6e20: 3f           ccf
6e21: e2 cf b6     jp   po,$B6CF
6e24: bf           cp   a
6e25: c7           rst  $00
6e26: 56           ld   d,(hl)
6e27: f7           rst  $30
6e28: 61           ld   h,c
6e29: 00           nop
6e2a: 81           add  a,c
6e2b: 34           inc  (hl)
6e2c: 51           ld   d,c
6e2d: 80           add  a,b
6e2e: 02           ld   (bc),a
6e2f: 93           sub  e
6e30: 3b           dec  sp
6e31: e8           ret  pe
6e32: 74           ld   (hl),h
6e33: fd           db   $fd
6e34: ff           rst  $38
6e35: f9           ld   sp,hl
6e36: 7f           ld   a,a
6e37: fd           db   $fd
6e38: 07           rlca
6e39: c0           ret  nz
6e3a: 0d           dec  c
6e3b: 41           ld   b,c
6e3c: 4d           ld   c,l
6e3d: 30 0e        jr   nc,$6E4D
6e3f: 08           ex   af,af'
6e40: ff           rst  $38
6e41: 3d           dec  a
6e42: 7e           ld   a,(hl)
6e43: ef           rst  $28
6e44: bf           cp   a
6e45: fb           ei
6e46: db 3f        in   a,($3F)
6e48: 4e           ld   c,(hl)
6e49: 20 88        jr   nz,$6DD3
6e4b: 29           add  hl,hl
6e4c: 04           inc  b
6e4d: e0           ret  po
6e4e: 00           nop
6e4f: 02           ld   (bc),a
6e50: 2f           cpl
6e51: e8           ret  pe
6e52: 0f           rrca
6e53: ee dd        xor  $DD
6e55: ff           rst  $38
6e56: c7           rst  $00
6e57: 3f           ccf
6e58: 16 61        ld   d,$61
6e5a: 04           inc  b
6e5b: 00           nop
6e5c: 8c           adc  a,h
6e5d: 60           ld   h,b
6e5e: 0c           inc  c
6e5f: 98           sbc  a,b
6e60: 7b           ld   a,e
6e61: 78           ld   a,b
6e62: 7f           ld   a,a
6e63: ff           rst  $38
6e64: ef           rst  $28
6e65: de 1b        sbc  a,$1B
6e67: ff           rst  $38
6e68: 84           add  a,h
6e69: c4 c1 20     call nz,$20C1
6e6c: 04           inc  b
6e6d: 20 0d        jr   nz,$6E7C
6e6f: 20 f7        jr   nz,$6E68
6e71: b9           cp   c
6e72: 5f           ld   e,a
6e73: bf           cp   a
6e74: bf           cp   a
6e75: 7f           ld   a,a
6e76: bc           cp   h
6e77: fe 49        cp   $49
6e79: 70           ld   (hl),b
6e7a: 80           add  a,b
6e7b: 18 00        jr   $6E7D
6e7d: 34           inc  (hl)
6e7e: 01 10 6f     ld   bc,$6F10
6e81: df           rst  $18
6e82: 1f           rra
6e83: 9f           sbc  a,a
6e84: 27           daa
6e85: b7           or   a
6e86: ff           rst  $38
6e87: ff           rst  $38
6e88: 02           ld   (bc),a
6e89: 45           ld   b,l
6e8a: 89           adc  a,c
6e8b: 29           add  hl,hl
6e8c: 78           ld   a,b
6e8d: 40           ld   b,b
6e8e: 24           inc  h
6e8f: 4a           ld   c,d
6e90: ff           rst  $38
6e91: d2 1d e8     jp   nc,$E81D
6e94: 7f           ld   a,a
6e95: 7f           ld   a,a
6e96: 8f           adc  a,a
6e97: ff           rst  $38
6e98: c0           ret  nz
6e99: b3           or   e
6e9a: 20 e4        jr   nz,$6E80
6e9c: c1           pop  bc
6e9d: d0           ret  nc
6e9e: 0e 00        ld   c,$00
6ea0: 77           ld   (hl),a
6ea1: f3           di
6ea2: be           cp   (hl)
6ea3: 5f           ld   e,a
6ea4: bf           cp   a
6ea5: ff           rst  $38
6ea6: 6b           ld   l,e
6ea7: d9           exx
6ea8: 10 20        djnz $6ECA
6eaa: 00           nop
6eab: 00           nop
6eac: 00           nop
6ead: 01 00 01     ld   bc,$0100
6eb0: 9d           sbc  a,l
6eb1: ce c7        adc  a,$C7
6eb3: f9           ld   sp,hl
6eb4: 5f           ld   e,a
6eb5: 72           ld   (hl),d
6eb6: df           rst  $18
6eb7: 5f           ld   e,a
6eb8: 00           nop
6eb9: 56           ld   d,(hl)
6eba: c0           ret  nz
6ebb: b2           or   d
6ebc: 00           nop
6ebd: 00           nop
6ebe: 44           ld   b,h
6ebf: 61           ld   h,c
6ec0: ef           rst  $28
6ec1: f9           ld   sp,hl
6ec2: af           xor  a
6ec3: f3           di
6ec4: ef           rst  $28
6ec5: f8           ret  m
6ec6: fd           db   $fd
6ec7: 7f           ld   a,a
6ec8: 54           ld   d,h
6ec9: d0           ret  nc
6eca: 0d           dec  c
6ecb: 04           inc  b
6ecc: 8c           adc  a,h
6ecd: 40           ld   b,b
6ece: 08           ex   af,af'
6ecf: 10 bf        djnz $6E90
6ed1: 77           ld   (hl),a
6ed2: ff           rst  $38
6ed3: 79           ld   a,c
6ed4: bd           cp   l
6ed5: f7           rst  $30
6ed6: e9           jp   (hl)
6ed7: de 69        sbc  a,$69
6ed9: 02           ld   (bc),a
6eda: 04           inc  b
6edb: c7           rst  $00
6edc: 24           inc  h
6edd: 92           sub  d
6ede: 10 c1        djnz $6EA1
6ee0: fe fb        cp   $FB
6ee2: ff           rst  $38
6ee3: fb           ei
6ee4: 97           sub  a
6ee5: ef           rst  $28
6ee6: 7f           ld   a,a
6ee7: 7e           ld   a,(hl)
6ee8: 20 d0        jr   nz,$6EBA
6eea: 14           inc  d
6eeb: 02           ld   (bc),a
6eec: 20 e0        jr   nz,$6ECE
6eee: 03           inc  bc
6eef: 10 c7        djnz $6EB8
6ef1: 65           ld   h,l
6ef2: 45           ld   b,l
6ef3: ff           rst  $38
6ef4: ff           rst  $38
6ef5: f7           rst  $30
6ef6: 5a           ld   e,d
6ef7: f5           push af
6ef8: 04           inc  b
6ef9: 83           add  a,e
6efa: 44           ld   b,h
6efb: 04           inc  b
6efc: 08           ex   af,af'
6efd: 00           nop
6efe: 6e           ld   l,(hl)
6eff: 81           add  a,c
6f00: 03           inc  bc
6f01: 40           ld   b,b
6f02: 08           ex   af,af'
6f03: 28 0c        jr   z,$6F11
6f05: 50           ld   d,b
6f06: 00           nop
6f07: 24           inc  h
6f08: ff           rst  $38
6f09: fd 7c        ld   a,iyh
6f0b: fe ef        cp   $EF
6f0d: f9           ld   sp,hl
6f0e: f6 97        or   $97
6f10: 01 98 0c     ld   bc,$0C98
6f13: 04           inc  b
6f14: 4b           ld   c,e
6f15: c4 26 08     call nz,$0826
6f18: ff           rst  $38
6f19: fe 4b        cp   $4B
6f1b: ff           rst  $38
6f1c: f9           ld   sp,hl
6f1d: b9           cp   c
6f1e: 5f           ld   e,a
6f1f: b7           or   a
6f20: 0a           ld   a,(bc)
6f21: 60           ld   h,b
6f22: 83           add  a,e
6f23: b8           cp   b
6f24: 6d           ld   l,l
6f25: b0           or   b
6f26: 04           inc  b
6f27: 30 3f        jr   nc,$6F68
6f29: fd           db   $fd
6f2a: fb           ei
6f2b: b6           or   (hl)
6f2c: 3f           ccf
6f2d: ff           rst  $38
6f2e: ff           rst  $38
6f2f: ff           rst  $38
6f30: 00           nop
6f31: 40           ld   b,b
6f32: 21 90 50     ld   hl,$5090
6f35: 61           ld   h,c
6f36: 3a c4 f6     ld   a,($F6C4)
6f39: fb           ei
6f3a: de 7f        sbc  a,$7F
6f3c: e7           rst  $20
6f3d: 7c           ld   a,h
6f3e: cf           rst  $08
6f3f: bf           cp   a
6f40: 14           inc  d
6f41: 30 00        jr   nc,$6F43
6f43: 20 00        jr   nz,$6F45
6f45: 21 0c 80     ld   hl,$800C
6f48: ff           rst  $38
6f49: 79           ld   a,c
6f4a: 7f           ld   a,a
6f4b: fb           ei
6f4c: bf           cp   a
6f4d: 5c           ld   e,h
6f4e: de fb        sbc  a,$FB
6f50: 21 44 09     ld   hl,$0944
6f53: c0           ret  nz
6f54: 3b           dec  sp
6f55: c0           ret  nz
6f56: 92           sub  d
6f57: 33           inc  sp
6f58: fc ee 2d     call m,$2DEE
6f5b: ff           rst  $38
6f5c: 5f           ld   e,a
6f5d: f7           rst  $30
6f5e: cf           rst  $08
6f5f: 77           ld   (hl),a
6f60: 14           inc  d
6f61: 58           ld   e,b
6f62: a4           and  h
6f63: 04           inc  b
6f64: 0e e8        ld   c,$E8
6f66: 08           ex   af,af'
6f67: 80           add  a,b
6f68: ef           rst  $28
6f69: bc           cp   h
6f6a: 15           dec  d
6f6b: f7           rst  $30
6f6c: 57           ld   d,a
6f6d: de ff        sbc  a,$FF
6f6f: bf           cp   a
6f70: 0b           dec  bc
6f71: 82           add  a,d
6f72: a2           and  d
6f73: 04           inc  b
6f74: 24           inc  h
6f75: 0e 41        ld   c,$41
6f77: 84           add  a,h
6f78: 37           scf
6f79: fa 5b f7     jp   m,$F75B
6f7c: 6f           ld   l,a
6f7d: fe ef        cp   $EF
6f7f: ff           rst  $38
6f80: 80           add  a,b
6f81: 00           nop
6f82: 84           add  a,h
6f83: 94           sub  h
6f84: 00           nop
6f85: 20 05        jr   nz,$6F8C
6f87: 25           dec  h
6f88: fd 54        ld   d,iyh
6f8a: 1f           rra
6f8b: be           cp   (hl)
6f8c: bd           cp   l
6f8d: 73           ld   (hl),e
6f8e: 0f           rrca
6f8f: f7           rst  $30
6f90: 08           ex   af,af'
6f91: 80           add  a,b
6f92: 8b           adc  a,e
6f93: 00           nop
6f94: 27           daa
6f95: 04           inc  b
6f96: 00           nop
6f97: 80           add  a,b
6f98: ff           rst  $38
6f99: ec 1d 7f     call pe,$7F1D
6f9c: bf           cp   a
6f9d: e2 bf 7f     jp   po,$7FBF
6fa0: 80           add  a,b
6fa1: 00           nop
6fa2: a5           and  l
6fa3: c8           ret  z
6fa4: 60           ld   h,b
6fa5: a8           xor  b
6fa6: 49           ld   c,c
6fa7: a0           and  b
6fa8: cf           rst  $08
6fa9: ee 5f        xor  $5F
6fab: 77           ld   (hl),a
6fac: be           cp   (hl)
6fad: f3           di
6fae: 7f           ld   a,a
6faf: df           rst  $18
6fb0: b4           or   h
6fb1: 10 04        djnz $6FB7
6fb3: 50           ld   d,b
6fb4: 18 90        jr   $6F46
6fb6: 02           ld   (bc),a
6fb7: 1d           dec  e
6fb8: ef           rst  $28
6fb9: 77           ld   (hl),a
6fba: 57           ld   d,a
6fbb: fd           db   $fd
6fbc: df           rst  $18
6fbd: fe a3        cp   $A3
6fbf: ff           rst  $38
6fc0: 84           add  a,h
6fc1: b8           cp   b
6fc2: 80           add  a,b
6fc3: 6a           ld   l,d
6fc4: 28 00        jr   z,$6FC6
6fc6: 0a           ld   a,(bc)
6fc7: 88           adc  a,b
6fc8: 37           scf
6fc9: 79           ld   a,c
6fca: df           rst  $18
6fcb: 97           sub  a
6fcc: 9e           sbc  a,(hl)
6fcd: fb           ei
6fce: 06 ff        ld   b,$FF
6fd0: 14           inc  d
6fd1: 49           ld   c,c
6fd2: 84           add  a,h
6fd3: 05           dec  b
6fd4: 3c           inc  a
6fd5: c0           ret  nz
6fd6: 08           ex   af,af'
6fd7: 97           sub  a
6fd8: fe ff        cp   $FF
6fda: 3f           ccf
6fdb: ff           rst  $38
6fdc: 73           ld   (hl),e
6fdd: fd           db   $fd
6fde: fd           db   $fd
6fdf: bf           cp   a
6fe0: 16 70        ld   d,$70
6fe2: 1c           inc  e
6fe3: 00           nop
6fe4: 9a           sbc  a,d
6fe5: 24           inc  h
6fe6: 84           add  a,h
6fe7: 05           dec  b
6fe8: ef           rst  $28
6fe9: 3b           dec  sp
6fea: ff           rst  $38
6feb: ff           rst  $38
6fec: f7           rst  $30
6fed: d7           rst  $10
6fee: d7           rst  $10
6fef: fc 40 80     call m,$8040
6ff2: 41           ld   b,c
6ff3: 68           ld   l,b
6ff4: 02           ld   (bc),a
6ff5: 10 82        djnz $6F79
6ff7: c3 fb 51     jp   $51FB
6ffa: cf           rst  $08
6ffb: d9           exx
6ffc: fd           db   $fd
6ffd: fc cf ff     call m,$FFCF
7000: bb           cp   e
7001: ba           cp   d
7002: f3           di
7003: ff           rst  $38
7004: bb           cp   e
7005: fd 85        add  a,iyl
7007: f7           rst  $30
7008: 22 12 10     ld   ($1012),hl
700b: 52           ld   d,d
700c: 4e           ld   c,(hl)
700d: 34           inc  (hl)
700e: 16 00        ld   d,$00
7010: df           rst  $18
7011: fb           ei
7012: de df        sbc  a,$DF
7014: fb           ei
7015: cb cf        set  1,a
7017: fe a6        cp   $A6
7019: 26 0f        ld   h,$0F
701b: dd a5        and  ixl
701d: 11 22 05     ld   de,$0522
7020: de a7        sbc  a,$A7
7022: db ff        in   a,($FF)
7024: df           rst  $18
7025: f8           ret  m
7026: f7           rst  $30
7027: f3           di
7028: 54           ld   d,h
7029: 84           add  a,h
702a: 00           nop
702b: 46           ld   b,(hl)
702c: 42           ld   b,d
702d: 55           ld   d,l
702e: 08           ex   af,af'
702f: 20 d9        jr   nz,$700A
7031: fe 7f        cp   $7F
7033: ff           rst  $38
7034: 6d           ld   l,l
7035: fe af        cp   $AF
7037: be           cp   (hl)
7038: 1c           inc  e
7039: 02           ld   (bc),a
703a: 08           ex   af,af'
703b: 00           nop
703c: 15           dec  d
703d: b2           or   d
703e: 02           ld   (bc),a
703f: 20 ff        jr   nz,$7040
7041: fa bf ff     jp   m,$FFBF
7044: fe b5        cp   $B5
7046: e2 f7 30     jp   po,$30F7
7049: 82           add  a,d
704a: 10 00        djnz $704C
704c: 0a           ld   a,(bc)
704d: 00           nop
704e: 0b           dec  bc
704f: 82           add  a,d
7050: 7b           ld   a,e
7051: cb eb        set  5,e
7053: 5f           ld   e,a
7054: 2b           dec  hl
7055: de e5        sbc  a,$E5
7057: fb           ei
7058: 19           add  hl,de
7059: 40           ld   b,b
705a: 14           inc  d
705b: 48           ld   c,b
705c: 1c           inc  e
705d: 51           ld   d,c
705e: 09           add  hl,bc
705f: 48           ld   c,b
7060: bb           cp   e
7061: f9           ld   sp,hl
7062: db fe        in   a,($FE)
7064: 77           ld   (hl),a
7065: ff           rst  $38
7066: 7f           ld   a,a
7067: ff           rst  $38
7068: 48           ld   c,b
7069: 00           nop
706a: 42           ld   b,d
706b: 0a           ld   a,(bc)
706c: 21 f0 04     ld   hl,$04F0
706f: 92           sub  d
7070: ff           rst  $38
7071: 7e           ld   a,(hl)
7072: 2f           cpl
7073: 5b           ld   e,e
7074: f7           rst  $30
7075: f7           rst  $30
7076: 7d           ld   a,l
7077: ff           rst  $38
7078: 95           sub  l
7079: 81           add  a,c
707a: 08           ex   af,af'
707b: 60           ld   h,b
707c: 5e           ld   e,(hl)
707d: 40           ld   b,b
707e: a9           xor  c
707f: 0c           inc  c
7080: 9d           sbc  a,l
7081: fb           ei
7082: 7f           ld   a,a
7083: f3           di
7084: ef           rst  $28
7085: f9           ld   sp,hl
7086: 7a           ld   a,d
7087: fb           ei
7088: 0e 10        ld   c,$10
708a: 12           ld   (de),a
708b: 88           adc  a,b
708c: 00           nop
708d: 20 06        jr   nz,$7095
708f: d1           pop  de
7090: 9d           sbc  a,l
7091: fe fb        cp   $FB
7093: ff           rst  $38
7094: ff           rst  $38
7095: ff           rst  $38
7096: f7           rst  $30
7097: fb           ei
7098: 10 40        djnz $70DA
709a: 04           inc  b
709b: 02           ld   (bc),a
709c: 40           ld   b,b
709d: 20 1c        jr   nz,$70BB
709f: 00           nop
70a0: 6f           ld   l,a
70a1: fd           db   $fd
70a2: ff           rst  $38
70a3: ff           rst  $38
70a4: ff           rst  $38
70a5: fb           ei
70a6: bb           cp   e
70a7: ff           rst  $38
70a8: 02           ld   (bc),a
70a9: 40           ld   b,b
70aa: 44           ld   b,h
70ab: 01 1c 80     ld   bc,$801C
70ae: 87           add  a,a
70af: 0b           dec  bc
70b0: 9f           sbc  a,a
70b1: 6d           ld   l,l
70b2: ff           rst  $38
70b3: f7           rst  $30
70b4: db 5f        in   a,($5F)
70b6: 1f           rra
70b7: ef           rst  $28
70b8: 56           ld   d,(hl)
70b9: c2 40 50     jp   nz,$5040
70bc: 05           dec  b
70bd: 03           inc  bc
70be: 20 26        jr   nz,$70E6
70c0: ff           rst  $38
70c1: fe ff        cp   $FF
70c3: ff           rst  $38
70c4: ff           rst  $38
70c5: f7           rst  $30
70c6: 5f           ld   e,a
70c7: ef           rst  $28
70c8: 0c           inc  c
70c9: 02           ld   (bc),a
70ca: e1           pop  hl
70cb: 82           add  a,d
70cc: 00           nop
70cd: c0           ret  nz
70ce: 80           add  a,b
70cf: 59           ld   e,c
70d0: 5f           ld   e,a
70d1: ff           rst  $38
70d2: bf           cp   a
70d3: fb           ei
70d4: ff           rst  $38
70d5: a6           and  (hl)
70d6: af           xor  a
70d7: ff           rst  $38
70d8: 01 d8 0a     ld   bc,$0AD8
70db: 18 09        jr   $70E6
70dd: 00           nop
70de: 02           ld   (bc),a
70df: a8           xor  b
70e0: fd           db   $fd
70e1: 7b           ld   a,e
70e2: 7f           ld   a,a
70e3: de ef        sbc  a,$EF
70e5: f7           rst  $30
70e6: fd           db   $fd
70e7: ff           rst  $38
70e8: 83           add  a,e
70e9: a8           xor  b
70ea: 11 0a 0a     ld   de,$0A0A
70ed: 82           add  a,d
70ee: 46           ld   b,(hl)
70ef: 09           add  hl,bc
70f0: fd ad        xor  iyl
70f2: d7           rst  $10
70f3: db ff        in   a,($FF)
70f5: f7           rst  $30
70f6: ff           rst  $38
70f7: f7           rst  $30
70f8: 7a           ld   a,d
70f9: 02           ld   (bc),a
70fa: 00           nop
70fb: 50           ld   d,b
70fc: 05           dec  b
70fd: 08           ex   af,af'
70fe: 24           inc  h
70ff: 48           ld   c,b
7100: 18 89        jr   $708B
7102: 14           inc  d
7103: 00           nop
7104: 14           inc  d
7105: 81           add  a,c
7106: 09           add  hl,bc
7107: 78           ld   a,b
7108: ff           rst  $38
7109: bf           cp   a
710a: 72           ld   (hl),d
710b: 5b           ld   e,e
710c: 9e           sbc  a,(hl)
710d: ff           rst  $38
710e: 2e e3        ld   l,$E3
7110: 10 20        djnz $7132
7112: 01 2a 08     ld   bc,$082A
7115: 98           sbc  a,b
7116: 57           ld   d,a
7117: 05           dec  b
7118: bf           cp   a
7119: ed           db   $ed
711a: e5           push hl
711b: 7e           ld   a,(hl)
711c: fb           ei
711d: 7f           ld   a,a
711e: fe ff        cp   $FF
7120: 01 70 04     ld   bc,$0470
7123: 2c           inc  l
7124: 21 30 78     ld   hl,$7830
7127: 18 3b        jr   $7164
7129: ef           rst  $28
712a: ff           rst  $38
712b: 7e           ld   a,(hl)
712c: fa ff 2d     jp   m,$2DFF
712f: f3           di
7130: 02           ld   (bc),a
7131: 00           nop
7132: 01 5c 02     ld   bc,$025C
7135: 90           sub  b
7136: 08           ex   af,af'
7137: a0           and  b
7138: 3d           dec  a
7139: cf           rst  $08
713a: f9           ld   sp,hl
713b: ff           rst  $38
713c: df           rst  $18
713d: fe bf        cp   $BF
713f: ff           rst  $38
7140: 18 38        jr   $717A
7142: a4           and  h
7143: 01 00 04     ld   bc,$0400
7146: 41           ld   b,c
7147: 01 ff ff     ld   bc,$FFFF
714a: 9b           sbc  a,e
714b: df           rst  $18
714c: fb           ei
714d: f0           ret  p
714e: ef           rst  $28
714f: ff           rst  $38
7150: 68           ld   l,b
7151: 49           ld   c,c
7152: 02           ld   (bc),a
7153: c0           ret  nz
7154: 07           rlca
7155: b0           or   b
7156: 15           dec  d
7157: 21 7f cf     ld   hl,$CF7F
715a: fe fa        cp   $FA
715c: df           rst  $18
715d: f7           rst  $30
715e: ba           cp   d
715f: ff           rst  $38
7160: 00           nop
7161: 80           add  a,b
7162: 04           inc  b
7163: 5c           ld   e,h
7164: 16 10        ld   d,$10
7166: 02           ld   (bc),a
7167: ce fd        adc  a,$FD
7169: d7           rst  $10
716a: 6f           ld   l,a
716b: 7f           ld   a,a
716c: ff           rst  $38
716d: bf           cp   a
716e: cb fb        set  7,e
7170: 92           sub  d
7171: 23           inc  hl
7172: 08           ex   af,af'
7173: 48           ld   c,b
7174: 04           inc  b
7175: 2a 07 00     ld   hl,($0007)
7178: fb           ei
7179: d7           rst  $10
717a: a2           and  d
717b: 7f           ld   a,a
717c: df           rst  $18
717d: d7           rst  $10
717e: d3 ff        out  ($FF),a
7180: 1a           ld   a,(de)
7181: a3           and  e
7182: a6           and  (hl)
7183: 04           inc  b
7184: 01 42 00     ld   bc,$0042
7187: 80           add  a,b
7188: cd ef ce     call $CEEF
718b: c9           ret
718c: ff           rst  $38
718d: fb           ei
718e: ff           rst  $38
718f: ff           rst  $38
7190: 11 41 13     ld   de,$1341
7193: 41           ld   b,c
7194: 27           daa
7195: 00           nop
7196: 40           ld   b,b
7197: e9           jp   (hl)
7198: fb           ei
7199: d2 be f9     jp   nc,$F9BE
719c: bf           cp   a
719d: d5           push de
719e: 3b           dec  sp
719f: ff           rst  $38
71a0: 38 80        jr   c,$7122
71a2: 01 50 44     ld   bc,$4450
71a5: f1           pop  af
71a6: 04           inc  b
71a7: 10 fe        djnz $71A7
71a9: ed bb        otdr
71ab: fb           ei
71ac: df           rst  $18
71ad: ef           rst  $28
71ae: f7           rst  $30
71af: ff           rst  $38
71b0: 2e e0        ld   l,$E0
71b2: 88           adc  a,b
71b3: 02           ld   (bc),a
71b4: 04           inc  b
71b5: 42           ld   b,d
71b6: 02           ld   (bc),a
71b7: 4a           ld   c,d
71b8: ff           rst  $38
71b9: ef           rst  $28
71ba: 6c           ld   l,h
71bb: 3f           ccf
71bc: 6e           ld   l,(hl)
71bd: 9f           sbc  a,a
71be: cd ff 04     call $04FF
71c1: c0           ret  nz
71c2: 21 48 49     ld   hl,$4948
71c5: 40           ld   b,b
71c6: 09           add  hl,bc
71c7: 05           dec  b
71c8: 7d           ld   a,l
71c9: ff           rst  $38
71ca: 2f           cpl
71cb: ff           rst  $38
71cc: ff           rst  $38
71cd: fb           ei
71ce: f9           ld   sp,hl
71cf: ff           rst  $38
71d0: 0a           ld   a,(bc)
71d1: 81           add  a,c
71d2: 00           nop
71d3: 1a           ld   a,(de)
71d4: 80           add  a,b
71d5: 40           ld   b,b
71d6: 06 85        ld   b,$85
71d8: 9f           sbc  a,a
71d9: 78           ld   a,b
71da: 7f           ld   a,a
71db: 7f           ld   a,a
71dc: f6 f5        or   $F5
71de: fa 7f 80     jp   m,$807F
71e1: c9           ret
71e2: 00           nop
71e3: 10 00        djnz $71E5
71e5: 50           ld   d,b
71e6: 49           ld   c,c
71e7: 05           dec  b
71e8: dd           db   $dd
71e9: ff           rst  $38
71ea: fa de 7f     jp   m,$7FDE
71ed: f3           di
71ee: 6f           ld   l,a
71ef: df           rst  $18
71f0: 50           ld   d,b
71f1: f2 02 80     jp   p,$8002
71f4: 42           ld   b,d
71f5: 22 06 14     ld   ($1406),hl
71f8: ff           rst  $38
71f9: c7           rst  $00
71fa: ff           rst  $38
71fb: ef           rst  $28
71fc: bf           cp   a
71fd: ef           rst  $28
71fe: c7           rst  $00
71ff: ef           rst  $28
7200: 5b           ld   e,e
7201: fd 2d        dec  iyl
7203: cf           rst  $08
7204: 7f           ld   a,a
7205: fe 7e        cp   $7E
7207: e5           push hl
7208: c2 f0 10     jp   nz,$10F0
720b: 42           ld   b,d
720c: 82           add  a,d
720d: c4 0c a8     call nz,$A80C
7210: fb           ei
7211: f4 7d fb     call p,$FB7D
7214: fe 77        cp   $77
7216: fe fe        cp   $FE
7218: 42           ld   b,d
7219: 50           ld   d,b
721a: 40           ld   b,b
721b: 28 23        jr   z,$7240
721d: 29           add  hl,hl
721e: 86           add  a,(hl)
721f: ba           cp   d
7220: fd           db   $fd
7221: fe 9d        cp   $9D
7223: fe 3e        cp   $3E
7225: ff           rst  $38
7226: 1f           rra
7227: f3           di
7228: 04           inc  b
7229: 60           ld   h,b
722a: 1b           dec  de
722b: 00           nop
722c: 90           sub  b
722d: 50           ld   d,b
722e: 0a           ld   a,(bc)
722f: 00           nop
7230: df           rst  $18
7231: ff           rst  $38
7232: bf           cp   a
7233: f6 df        or   $DF
7235: be           cp   (hl)
7236: 3f           ccf
7237: ff           rst  $38
7238: 8a           adc  a,d
7239: c1           pop  bc
723a: 44           ld   b,h
723b: 18 84        jr   $71C1
723d: 60           ld   h,b
723e: 49           ld   c,c
723f: 81           add  a,c
7240: ff           rst  $38
7241: 39           add  hl,sp
7242: 7f           ld   a,a
7243: f9           ld   sp,hl
7244: 7f           ld   a,a
7245: ff           rst  $38
7246: d3 f5        out  ($F5),a
7248: 08           ex   af,af'
7249: 70           ld   (hl),b
724a: 00           nop
724b: 80           add  a,b
724c: 7d           ld   a,l
724d: 10 0a        djnz $7259
724f: 88           adc  a,b
7250: bf           cp   a
7251: fe 5f        cp   $5F
7253: ff           rst  $38
7254: 9a           sbc  a,d
7255: b7           or   a
7256: c9           ret
7257: ff           rst  $38
7258: cd 00 81     call $8100
725b: 1a           ld   a,(de)
725c: 0b           dec  bc
725d: 58           ld   e,b
725e: 1a           ld   a,(de)
725f: 01 7f f9     ld   bc,$F97F
7262: d6 fe        sub  $FE
7264: fe 7f        cp   $7F
7266: 65           ld   h,l
7267: ff           rst  $38
7268: 19           add  hl,de
7269: 60           ld   h,b
726a: 8c           adc  a,h
726b: 81           add  a,c
726c: 47           ld   b,a
726d: 4a           ld   c,d
726e: 48           ld   c,b
726f: 01 ff f3     ld   bc,$F3FF
7272: bf           cp   a
7273: f3           di
7274: 37           scf
7275: b9           cp   c
7276: ff           rst  $38
7277: ff           rst  $38
7278: b9           cp   c
7279: 00           nop
727a: 89           adc  a,c
727b: 81           add  a,c
727c: 25           dec  h
727d: 04           inc  b
727e: 03           inc  bc
727f: 91           sub  c
7280: fb           ei
7281: fa dd fb     jp   m,$FBDD
7284: ff           rst  $38
7285: f4 7f 7c     call p,$7C7F
7288: da a1 48     jp   c,$48A1
728b: 62           ld   h,d
728c: ce f0        adc  a,$F0
728e: 48           ld   c,b
728f: 89           adc  a,c
7290: ff           rst  $38
7291: ff           rst  $38
7292: 9f           sbc  a,a
7293: eb           ex   de,hl
7294: fa fb 3d     jp   m,$3DFB
7297: f7           rst  $30
7298: 94           sub  h
7299: a4           and  h
729a: 01 80 02     ld   bc,$0280
729d: 42           ld   b,d
729e: 01 40 df     ld   bc,$DF40
72a1: fe ec        cp   $EC
72a3: fd           db   $fd
72a4: 7f           ld   a,a
72a5: 1f           rra
72a6: 2f           cpl
72a7: bf           cp   a
72a8: 44           ld   b,h
72a9: c4 02 98     call nz,$9802
72ac: 8a           adc  a,d
72ad: 00           nop
72ae: 80           add  a,b
72af: 30 db        jr   nc,$728C
72b1: 69           ld   l,c
72b2: 89           adc  a,c
72b3: fa 7b f9     jp   m,$F97B
72b6: 3f           ccf
72b7: f9           ld   sp,hl
72b8: e4 00 02     call po,$0200
72bb: 30 04        jr   nc,$72C1
72bd: 60           ld   h,b
72be: 5c           ld   e,h
72bf: 48           ld   c,b
72c0: db f9        in   a,($F9)
72c2: 27           daa
72c3: fb           ei
72c4: 5e           ld   e,(hl)
72c5: 1a           ld   a,(de)
72c6: dd           db   $dd
72c7: f7           rst  $30
72c8: 1b           dec  de
72c9: 00           nop
72ca: a2           and  d
72cb: 82           add  a,d
72cc: 52           ld   d,d
72cd: 00           nop
72ce: 65           ld   h,l
72cf: b0           or   b
72d0: df           rst  $18
72d1: b9           cp   c
72d2: 1b           dec  de
72d3: 7b           ld   a,e
72d4: ef           rst  $28
72d5: 76           halt
72d6: ae           xor  (hl)
72d7: 4f           ld   c,a
72d8: c6 50        add  a,$50
72da: 58           ld   e,b
72db: 40           ld   b,b
72dc: 00           nop
72dd: 20 16        jr   nz,$72F5
72df: 40           ld   b,b
72e0: df           rst  $18
72e1: bd           cp   l
72e2: ef           rst  $28
72e3: ff           rst  $38
72e4: af           xor  a
72e5: ff           rst  $38
72e6: df           rst  $18
72e7: df           rst  $18
72e8: 19           add  hl,de
72e9: d4 29 32     call nc,$3229
72ec: 0f           rrca
72ed: c0           ret  nz
72ee: 48           ld   c,b
72ef: 39           add  hl,sp
72f0: 8f           adc  a,a
72f1: 38 7f        jr   c,$7372
72f3: ff           rst  $38
72f4: df           rst  $18
72f5: bd           cp   l
72f6: ef           rst  $28
72f7: fd           db   $fd
72f8: 80           add  a,b
72f9: 20 0a        jr   nz,$7305
72fb: 40           ld   b,b
72fc: cd e0 98     call $98E0
72ff: 20 28        jr   nz,$7329
7301: 0c           inc  c
7302: 00           nop
7303: 60           ld   h,b
7304: 1d           dec  e
7305: 50           ld   d,b
7306: 04           inc  b
7307: 11 7e bd     ld   de,$BD7E
730a: cf           rst  $08
730b: ff           rst  $38
730c: 7f           ld   a,a
730d: f8           ret  m
730e: 7d           ld   a,l
730f: f7           rst  $30
7310: 80           add  a,b
7311: 8c           adc  a,h
7312: 08           ex   af,af'
7313: 56           ld   d,(hl)
7314: 9d           sbc  a,l
7315: 40           ld   b,b
7316: 24           inc  h
7317: 0a           ld   a,(bc)
7318: fe b4        cp   $B4
731a: 3e ff        ld   a,$FF
731c: fe e3        cp   $E3
731e: 7f           ld   a,a
731f: f7           rst  $30
7320: 2d           dec  l
7321: 08           ex   af,af'
7322: 31 68 01     ld   sp,$0168
7325: 80           add  a,b
7326: 8b           adc  a,e
7327: 60           ld   h,b
7328: df           rst  $18
7329: fd           db   $fd
732a: 8f           adc  a,a
732b: b6           or   (hl)
732c: 7f           ld   a,a
732d: e0           ret  po
732e: 35           dec  (hl)
732f: ff           rst  $38
7330: 9d           sbc  a,l
7331: a4           and  h
7332: 90           sub  b
7333: 51           ld   d,c
7334: a8           xor  b
7335: 50           ld   d,b
7336: 8a           adc  a,d
7337: c0           ret  nz
7338: 7f           ld   a,a
7339: f3           di
733a: ff           rst  $38
733b: 7e           ld   a,(hl)
733c: 7c           ld   a,h
733d: f9           ld   sp,hl
733e: fe fe        cp   $FE
7340: 48           ld   c,b
7341: 38 8b        jr   c,$72CE
7343: 08           ex   af,af'
7344: 24           inc  h
7345: 82           add  a,d
7346: 05           dec  b
7347: 40           ld   b,b
7348: cb fc        set  7,h
734a: 79           ld   a,c
734b: be           cp   (hl)
734c: bb           cp   e
734d: e7           rst  $20
734e: df           rst  $18
734f: ff           rst  $38
7350: 4a           ld   c,d
7351: 04           inc  b
7352: 88           adc  a,b
7353: 06 84        ld   b,$84
7355: 90           sub  b
7356: 9e           sbc  a,(hl)
7357: dc 9f ed     call c,$ED9F
735a: ff           rst  $38
735b: f4 ff fb     call p,$FBFF
735e: 5d           ld   e,l
735f: fd           db   $fd
7360: 80           add  a,b
7361: 81           add  a,c
7362: 59           ld   e,c
7363: 00           nop
7364: 4e           ld   c,(hl)
7365: 61           ld   h,c
7366: a0           and  b
7367: 00           nop
7368: df           rst  $18
7369: f7           rst  $30
736a: 7f           ld   a,a
736b: f6 ff        or   $FF
736d: 79           ld   a,c
736e: 2f           cpl
736f: f6 10        or   $10
7371: c2 48 82     jp   nz,$8248
7374: 48           ld   c,b
7375: a1           and  c
7376: 20 00        jr   nz,$7378
7378: ff           rst  $38
7379: bd           cp   l
737a: ff           rst  $38
737b: 7c           ld   a,h
737c: cf           rst  $08
737d: fc f7 f7     call m,$F7F7
7380: 39           add  hl,sp
7381: c0           ret  nz
7382: 02           ld   (bc),a
7383: 01 18 52     ld   bc,$5218
7386: 22 00 bf     ld   ($BF00),hl
7389: b6           or   (hl)
738a: ff           rst  $38
738b: 5d           ld   e,l
738c: 7f           ld   a,a
738d: f5           push af
738e: 7e           ld   a,(hl)
738f: fb           ei
7390: 00           nop
7391: 80           add  a,b
7392: 42           ld   b,d
7393: 41           ld   b,c
7394: 02           ld   (bc),a
7395: 00           nop
7396: 90           sub  b
7397: 01 df 21     ld   bc,$21DF
739a: df           rst  $18
739b: fe df        cp   $DF
739d: bf           cp   a
739e: bf           cp   a
739f: ff           rst  $38
73a0: 08           ex   af,af'
73a1: 68           ld   l,b
73a2: 40           ld   b,b
73a3: 82           add  a,d
73a4: 09           add  hl,bc
73a5: 78           ld   a,b
73a6: 09           add  hl,bc
73a7: 90           sub  b
73a8: 2e d5        ld   l,$D5
73aa: e7           rst  $20
73ab: fe fe        cp   $FE
73ad: df           rst  $18
73ae: b6           or   (hl)
73af: fd           db   $fd
73b0: 5a           ld   e,d
73b1: 80           add  a,b
73b2: 05           dec  b
73b3: 10 46        djnz $73FB
73b5: c0           ret  nz
73b6: 81           add  a,c
73b7: 02           ld   (bc),a
73b8: 3d           dec  a
73b9: fa fd de     jp   m,$DEFD
73bc: ff           rst  $38
73bd: ff           rst  $38
73be: 6f           ld   l,a
73bf: ff           rst  $38
73c0: 08           ex   af,af'
73c1: 12           ld   (de),a
73c2: 80           add  a,b
73c3: 08           ex   af,af'
73c4: c2 20 18     jp   nz,$1820
73c7: 4e           ld   c,(hl)
73c8: ef           rst  $28
73c9: dd bd        cp   ixl
73cb: fb           ei
73cc: ff           rst  $38
73cd: 7e           ld   a,(hl)
73ce: be           cp   (hl)
73cf: ff           rst  $38
73d0: 01 01 40     ld   bc,$4001
73d3: 10 a0        djnz $7375
73d5: 80           add  a,b
73d6: 16 40        ld   d,$40
73d8: ff           rst  $38
73d9: 7b           ld   a,e
73da: eb           ex   de,hl
73db: b3           or   e
73dc: df           rst  $18
73dd: bd           cp   l
73de: 6e           ld   l,(hl)
73df: fe 89        cp   $89
73e1: 62           ld   h,d
73e2: c0           ret  nz
73e3: d2 2c 62     jp   nc,$622C
73e6: 85           add  a,l
73e7: 40           ld   b,b
73e8: 5f           ld   e,a
73e9: 97           sub  a
73ea: 5f           ld   e,a
73eb: f4 ff fe     call p,$FEFF
73ee: 2f           cpl
73ef: fd           db   $fd
73f0: c4 b8 48     call nz,$48B8
73f3: 08           ex   af,af'
73f4: 05           dec  b
73f5: d1           pop  de
73f6: 60           ld   h,b
73f7: 3b           dec  sp
73f8: db f1        in   a,($F1)
73fa: ff           rst  $38
73fb: ff           rst  $38
73fc: ff           rst  $38
73fd: d3 fa        out  ($FA),a
73ff: d7           rst  $10
7400: f7           rst  $30
7401: b9           cp   c
7402: bf           cp   a
7403: bb           cp   e
7404: ec f7 17     call pe,$17F7
7407: f6 52        or   $52
7409: 51           ld   d,c
740a: 08           ex   af,af'
740b: cf           rst  $08
740c: 4f           ld   c,a
740d: 40           ld   b,b
740e: 22 b8 fd     ld   ($FDB8),hl
7411: f3           di
7412: 2f           cpl
7413: ff           rst  $38
7414: 7f           ld   a,a
7415: bb           cp   e
7416: 76           halt
7417: fe a6        cp   $A6
7419: 95           sub  l
741a: 0e 62        ld   c,$62
741c: 80           add  a,b
741d: 50           ld   d,b
741e: 10 15        djnz $7435
7420: fe fe        cp   $FE
7422: cf           rst  $08
7423: 57           ld   d,a
7424: 6f           ld   l,a
7425: 75           ld   (hl),l
7426: ff           rst  $38
7427: ed           db   $ed
7428: 10 10        djnz $743A
742a: 39           add  hl,sp
742b: 1d           dec  e
742c: 00           nop
742d: a4           and  h
742e: 42           ld   b,d
742f: a0           and  b
7430: ff           rst  $38
7431: ff           rst  $38
7432: 2e ff        ld   l,$FF
7434: dc f3 bf     call c,$BFF3
7437: ff           rst  $38
7438: 2e 00        ld   l,$00
743a: 08           ex   af,af'
743b: c8           ret  z
743c: fc e0 0a     call m,$0AE0
743f: 05           dec  b
7440: ef           rst  $28
7441: d1           pop  de
7442: 7f           ld   a,a
7443: ff           rst  $38
7444: e3           ex   (sp),hl
7445: b3           or   e
7446: fe ff        cp   $FF
7448: 44           ld   b,h
7449: 40           ld   b,b
744a: 01 84 84     ld   bc,$8484
744d: 45           ld   b,l
744e: 06 c1        ld   b,$C1
7450: 77           ld   (hl),a
7451: b7           or   a
7452: 7f           ld   a,a
7453: ff           rst  $38
7454: df           rst  $18
7455: cc 2e fb     call z,$FB2E
7458: 0a           ld   a,(bc)
7459: a1           and  c
745a: 02           ld   (bc),a
745b: 25           dec  h
745c: 85           add  a,l
745d: 40           ld   b,b
745e: 41           ld   b,c
745f: 05           dec  b
7460: ff           rst  $38
7461: fd           db   $fd
7462: af           xor  a
7463: fd           db   $fd
7464: ff           rst  $38
7465: fe fd        cp   $FD
7467: 9f           sbc  a,a
7468: 4d           ld   c,l
7469: 19           add  hl,de
746a: 5b           ld   e,e
746b: b1           or   c
746c: 24           inc  h
746d: 80           add  a,b
746e: 0f           rrca
746f: 83           add  a,e
7470: df           rst  $18
7471: d2 d7 df     jp   nc,$DFD7
7474: fe 6f        cp   $6F
7476: dd           db   $dd
7477: ff           rst  $38
7478: 74           ld   (hl),h
7479: 76           halt
747a: 02           ld   (bc),a
747b: 25           dec  h
747c: 00           nop
747d: 90           sub  b
747e: 20 44        jr   nz,$74C4
7480: 3d           dec  a
7481: bb           cp   e
7482: 3e ae        ld   a,$AE
7484: bf           cp   a
7485: 18 ef        jr   $7476
7487: fe 44        cp   $44
7489: 80           add  a,b
748a: 0a           ld   a,(bc)
748b: 05           dec  b
748c: 28 80        jr   z,$740E
748e: 89           adc  a,c
748f: 89           adc  a,c
7490: 6a           ld   l,d
7491: ef           rst  $28
7492: ef           rst  $28
7493: ff           rst  $38
7494: 7f           ld   a,a
7495: bf           cp   a
7496: 98           sbc  a,b
7497: 6f           ld   l,a
7498: a0           and  b
7499: 20 0c        jr   nz,$74A7
749b: 00           nop
749c: 40           ld   b,b
749d: 70           ld   (hl),b
749e: d9           exx
749f: 00           nop
74a0: ff           rst  $38
74a1: 78           ld   a,b
74a2: 3e ff        ld   a,$FF
74a4: ff           rst  $38
74a5: f1           pop  af
74a6: 3f           ccf
74a7: ff           rst  $38
74a8: 34           inc  (hl)
74a9: 06 40        ld   b,$40
74ab: 40           ld   b,b
74ac: 1d           dec  e
74ad: 10 02        djnz $74B1
74af: 81           add  a,c
74b0: be           cp   (hl)
74b1: 7f           ld   a,a
74b2: b4           or   h
74b3: ff           rst  $38
74b4: ee d9        xor  $D9
74b6: 6c           ld   l,h
74b7: fe b2        cp   $B2
74b9: 00           nop
74ba: 1c           inc  e
74bb: e4 03 f0     call po,$F003
74be: 04           inc  b
74bf: b8           cp   b
74c0: ff           rst  $38
74c1: f6 7f        or   $7F
74c3: 5e           ld   e,(hl)
74c4: f3           di
74c5: eb           ex   de,hl
74c6: 77           ld   (hl),a
74c7: df           rst  $18
74c8: 0a           ld   a,(bc)
74c9: 10 08        djnz $74D3
74cb: 29           add  hl,hl
74cc: 06 00        ld   b,$00
74ce: 48           ld   c,b
74cf: 09           add  hl,bc
74d0: 67           ld   h,a
74d1: f4 cf fe     call p,$FECF
74d4: ff           rst  $38
74d5: fd           db   $fd
74d6: 3d           dec  a
74d7: ff           rst  $38
74d8: 08           ex   af,af'
74d9: 41           ld   b,c
74da: 04           inc  b
74db: 14           inc  d
74dc: 01 40 02     ld   bc,$0240
74df: 8b           adc  a,e
74e0: e9           jp   (hl)
74e1: f5           push af
74e2: 1a           ld   a,(de)
74e3: 7f           ld   a,a
74e4: fb           ei
74e5: bd           cp   l
74e6: e9           jp   (hl)
74e7: fb           ei
74e8: 42           ld   b,d
74e9: 10 21        djnz $750C
74eb: 90           sub  b
74ec: 11 c0 06     ld   de,$06C0
74ef: 06 3b        ld   b,$3B
74f1: bd           cp   l
74f2: fa ff ef     jp   m,$EFFF
74f5: bc           cp   h
74f6: cf           rst  $08
74f7: ff           rst  $38
74f8: 20 ba        jr   nz,$74B4
74fa: 1e d2        ld   e,$D2
74fc: 8a           adc  a,d
74fd: 61           ld   h,c
74fe: 86           add  a,(hl)
74ff: 81           add  a,c
7500: 02           ld   (bc),a
7501: 02           ld   (bc),a
7502: 09           add  hl,bc
7503: 92           sub  d
7504: 43           ld   b,e
7505: 62           ld   h,d
7506: 82           add  a,d
7507: a8           xor  b
7508: ef           rst  $28
7509: 57           ld   d,a
750a: ba           cp   d
750b: f7           rst  $30
750c: 9f           sbc  a,a
750d: ed           db   $ed
750e: 9c           sbc  a,h
750f: ff           rst  $38
7510: 22 a0 05     ld   ($05A0),hl
7513: 02           ld   (bc),a
7514: 06 10        ld   b,$10
7516: 00           nop
7517: cb f3        set  6,e
7519: df           rst  $18
751a: ab           xor  e
751b: ff           rst  $38
751c: bf           cp   a
751d: fd 6d        ld   iyl,iyl
751f: 69           ld   l,c
7520: 58           ld   e,b
7521: 88           adc  a,b
7522: 60           ld   h,b
7523: eb           ex   de,hl
7524: 00           nop
7525: a2           and  d
7526: 08           ex   af,af'
7527: 93           sub  e
7528: fd           db   $fd
7529: fd           db   $fd
752a: bf           cp   a
752b: ff           rst  $38
752c: f7           rst  $30
752d: fb           ei
752e: 7f           ld   a,a
752f: ff           rst  $38
7530: 04           inc  b
7531: 94           sub  h
7532: 61           ld   h,c
7533: 90           sub  b
7534: 32 35 5f     ld   ($5F35),a
7537: 02           ld   (bc),a
7538: 7f           ld   a,a
7539: 78           ld   a,b
753a: fd           db   $fd
753b: 7f           ld   a,a
753c: ab           xor  e
753d: de 7c        sbc  a,$7C
753f: fb           ei
7540: e2 a8 48     jp   po,$48A8
7543: 84           add  a,h
7544: 84           add  a,h
7545: a0           and  b
7546: 00           nop
7547: 84           add  a,h
7548: df           rst  $18
7549: ea 7b fa     jp   pe,$FA7B
754c: ff           rst  $38
754d: 65           ld   h,l
754e: 5f           ld   e,a
754f: fd           db   $fd
7550: 13           inc  de
7551: 82           add  a,d
7552: 05           dec  b
7553: c8           ret  z
7554: 48           ld   c,b
7555: e8           ret  pe
7556: 08           ex   af,af'
7557: e2 f7 95     jp   po,$95F7
755a: fe ff        cp   $FF
755c: f7           rst  $30
755d: ff           rst  $38
755e: 79           ld   a,c
755f: cf           rst  $08
7560: 64           ld   h,h
7561: 90           sub  b
7562: 03           inc  bc
7563: 49           ld   c,c
7564: 22 31 08     ld   ($0831),hl
7567: 5b           ld   e,e
7568: 6a           ld   l,d
7569: f9           ld   sp,hl
756a: a8           xor  b
756b: ff           rst  $38
756c: fd           db   $fd
756d: fd 65        ld   iyh,iyl
756f: f7           rst  $30
7570: 00           nop
7571: 00           nop
7572: 02           ld   (bc),a
7573: 1f           rra
7574: 01 40 08     ld   bc,$0840
7577: 89           adc  a,c
7578: df           rst  $18
7579: 7d           ld   a,l
757a: fe fe        cp   $FE
757c: df           rst  $18
757d: ff           rst  $38
757e: 77           ld   (hl),a
757f: fe 08        cp   $08
7581: 55           ld   d,l
7582: 0a           ld   a,(bc)
7583: 80           add  a,b
7584: 00           nop
7585: 12           ld   (de),a
7586: 18 60        jr   $75E8
7588: 6e           ld   l,(hl)
7589: fc db bf     call m,$BFDB
758c: ef           rst  $28
758d: 06 2d        ld   b,$2D
758f: fd 26 80     ld   iyh,$80
7592: 06 30        ld   b,$30
7594: 81           add  a,c
7595: 40           ld   b,b
7596: 00           nop
7597: 81           add  a,c
7598: ff           rst  $38
7599: e8           ret  pe
759a: 37           scf
759b: ff           rst  $38
759c: 5f           ld   e,a
759d: f9           ld   sp,hl
759e: 9f           sbc  a,a
759f: ef           rst  $28
75a0: 03           inc  bc
75a1: 00           nop
75a2: 00           nop
75a3: 08           ex   af,af'
75a4: 3a b0 2d     ld   a,($2DB0)
75a7: 84           add  a,h
75a8: ff           rst  $38
75a9: 51           ld   d,c
75aa: bf           cp   a
75ab: fe fb        cp   $FB
75ad: bb           cp   e
75ae: fe df        cp   $DF
75b0: c1           pop  bc
75b1: 50           ld   d,b
75b2: 14           inc  d
75b3: 68           ld   l,b
75b4: 10 48        djnz $75FE
75b6: 15           dec  d
75b7: ab           xor  e
75b8: ef           rst  $28
75b9: ed           db   $ed
75ba: e7           rst  $20
75bb: 7d           ld   a,l
75bc: fe 2b        cp   $2B
75be: fa ef 02     jp   m,$02EF
75c1: 10 00        djnz $75C3
75c3: 15           dec  d
75c4: 24           inc  h
75c5: 40           ld   b,b
75c6: 04           inc  b
75c7: 84           add  a,h
75c8: bf           cp   a
75c9: bc           cp   h
75ca: df           rst  $18
75cb: ff           rst  $38
75cc: bb           cp   e
75cd: ff           rst  $38
75ce: 9d           sbc  a,l
75cf: ff           rst  $38
75d0: 00           nop
75d1: 04           inc  b
75d2: 01 30 02     ld   bc,$0230
75d5: 96           sub  (hl)
75d6: 4f           ld   c,a
75d7: 88           adc  a,b
75d8: fe f9        cp   $F9
75da: af           xor  a
75db: f2 ff 37     jp   p,$37FF
75de: ff           rst  $38
75df: db 0b        in   a,($0B)
75e1: 20 2c        jr   nz,$760F
75e3: 04           inc  b
75e4: 9c           sbc  a,h
75e5: 64           ld   h,h
75e6: 29           add  hl,hl
75e7: a1           and  c
75e8: 7f           ld   a,a
75e9: a6           and  (hl)
75ea: 1c           inc  e
75eb: df           rst  $18
75ec: 7f           ld   a,a
75ed: e6 fb        and  $FB
75ef: 7e           ld   a,(hl)
75f0: 23           inc  hl
75f1: 71           ld   (hl),c
75f2: 05           dec  b
75f3: 60           ld   h,b
75f4: 2e 90        ld   l,$90
75f6: 8c           adc  a,h
75f7: e2 ff bf     jp   po,$BFFF
75fa: 7e           ld   a,(hl)
75fb: ff           rst  $38
75fc: ff           rst  $38
75fd: be           cp   (hl)
75fe: 3f           ccf
75ff: 8f           adc  a,a
7600: f6 f7        or   $F7
7602: 57           ld   d,a
7603: f9           ld   sp,hl
7604: 7f           ld   a,a
7605: e7           rst  $20
7606: ff           rst  $38
7607: fd           db   $fd
7608: 01 88 02     ld   bc,$0288
760b: 88           adc  a,b
760c: ce 85        adc  a,$85
760e: 80           add  a,b
760f: 81           add  a,c
7610: 3f           ccf
7611: ef           rst  $28
7612: 39           add  hl,sp
7613: ab           xor  e
7614: 7f           ld   a,a
7615: bf           cp   a
7616: 6b           ld   l,e
7617: 7f           ld   a,a
7618: 40           ld   b,b
7619: a4           and  h
761a: 89           adc  a,c
761b: 04           inc  b
761c: 00           nop
761d: 00           nop
761e: 08           ex   af,af'
761f: 87           add  a,a
7620: ff           rst  $38
7621: bf           cp   a
7622: 3f           ccf
7623: da 4d fa     jp   c,$FA4D
7626: 3f           ccf
7627: 7f           ld   a,a
7628: 02           ld   (bc),a
7629: 80           add  a,b
762a: a0           and  b
762b: 10 82        djnz $75AF
762d: 82           add  a,d
762e: 03           inc  bc
762f: 21 6f f4     ld   hl,$F46F
7632: 77           ld   (hl),a
7633: ff           rst  $38
7634: df           rst  $18
7635: 73           ld   (hl),e
7636: ff           rst  $38
7637: ff           rst  $38
7638: 06 40        ld   b,$40
763a: 84           add  a,h
763b: 20 08        jr   nz,$7645
763d: d0           ret  nc
763e: 02           ld   (bc),a
763f: c3 f5 ff     jp   $FFF5
7642: 7e           ld   a,(hl)
7643: ff           rst  $38
7644: fe fb        cp   $FB
7646: 3f           ccf
7647: 7d           ld   a,l
7648: 23           inc  hl
7649: 10 8d        djnz $75D8
764b: 24           inc  h
764c: 0e 58        ld   c,$58
764e: 00           nop
764f: 01 5f ff     ld   bc,$FF5F
7652: 4f           ld   c,a
7653: 5f           ld   e,a
7654: fb           ei
7655: fb           ei
7656: 6e           ld   l,(hl)
7657: ff           rst  $38
7658: 14           inc  d
7659: 51           ld   d,c
765a: a4           and  h
765b: 08           ex   af,af'
765c: 20 08        jr   nz,$7666
765e: 00           nop
765f: a7           and  a
7660: ff           rst  $38
7661: bd           cp   l
7662: 9b           sbc  a,e
7663: ff           rst  $38
7664: bf           cp   a
7665: f8           ret  m
7666: 1f           rra
7667: 6b           ld   l,e
7668: 98           sbc  a,b
7669: 24           inc  h
766a: a1           and  c
766b: 95           sub  l
766c: 81           add  a,c
766d: 15           dec  d
766e: 00           nop
766f: 64           ld   h,h
7670: ef           rst  $28
7671: fa 7f e7     jp   m,$E77F
7674: 7e           ld   a,(hl)
7675: f7           rst  $30
7676: 2f           cpl
7677: db 04        in   a,($04)
7679: 61           ld   h,c
767a: 85           add  a,l
767b: 10 0a        djnz $7687
767d: 91           sub  c
767e: 1d           dec  e
767f: e4 cf bd     call po,$BDCF
7682: 5f           ld   e,a
7683: 7b           ld   a,e
7684: ff           rst  $38
7685: fe f7        cp   $F7
7687: 6b           ld   l,e
7688: 10 b0        djnz $763A
768a: 91           sub  c
768b: 2e 5a        ld   l,$5A
768d: 11 06 a2     ld   de,$A206
7690: ff           rst  $38
7691: f7           rst  $30
7692: 1f           rra
7693: df           rst  $18
7694: 7f           ld   a,a
7695: e5           push hl
7696: f6 e7        or   $E7
7698: 59           ld   e,c
7699: 50           ld   d,b
769a: c0           ret  nz
769b: 82           add  a,d
769c: 20 90        jr   nz,$762E
769e: c8           ret  z
769f: f3           di
76a0: 6f           ld   l,a
76a1: f5           push af
76a2: 7f           ld   a,a
76a3: 5b           ld   e,e
76a4: 6f           ld   l,a
76a5: ff           rst  $38
76a6: eb           ex   de,hl
76a7: 7f           ld   a,a
76a8: 06 a0        ld   b,$A0
76aa: 90           sub  b
76ab: 00           nop
76ac: 1d           dec  e
76ad: 58           ld   e,b
76ae: 21 03 1f     ld   hl,$1F03
76b1: e4 3e 7f     call po,$7F3E
76b4: ff           rst  $38
76b5: fd 5e f7     ld   e,(iy-$09)
76b8: 31 60 00     ld   sp,$0060
76bb: 1a           ld   a,(de)
76bc: 08           ex   af,af'
76bd: 0a           ld   a,(bc)
76be: 00           nop
76bf: 69           ld   l,c
76c0: ef           rst  $28
76c1: fe 5e        cp   $5E
76c3: be           cp   (hl)
76c4: ef           rst  $28
76c5: de e9        sbc  a,$E9
76c7: ff           rst  $38
76c8: 0d           dec  c
76c9: b8           cp   b
76ca: 00           nop
76cb: 68           ld   l,b
76cc: 0b           dec  bc
76cd: 60           ld   h,b
76ce: 35           dec  (hl)
76cf: 4b           ld   c,e
76d0: 7d           ld   a,l
76d1: f3           di
76d2: f7           rst  $30
76d3: be           cp   (hl)
76d4: df           rst  $18
76d5: b1           or   c
76d6: 3f           ccf
76d7: ff           rst  $38
76d8: 08           ex   af,af'
76d9: 18 8a        jr   $7665
76db: 48           ld   c,b
76dc: 08           ex   af,af'
76dd: 01 03 03     ld   bc,$0303
76e0: bd           cp   l
76e1: e5           push hl
76e2: ff           rst  $38
76e3: b4           or   h
76e4: dd           db   $dd
76e5: de ef        sbc  a,$EF
76e7: f5           push af
76e8: 8c           adc  a,h
76e9: f6 c0        or   $C0
76eb: 22 13 ce     ld   ($CE13),hl
76ee: 15           dec  d
76ef: d4 bd fe     call nc,$FEBD
76f2: df           rst  $18
76f3: d7           rst  $10
76f4: 6f           ld   l,a
76f5: df           rst  $18
76f6: 43           ld   b,e
76f7: f6 50        or   $50
76f9: 58           ld   e,b
76fa: 8c           adc  a,h
76fb: 0c           inc  c
76fc: 1c           inc  e
76fd: 28 08        jr   z,$7707
76ff: 92           sub  d
7700: 90           sub  b
7701: 40           ld   b,b
7702: 0a           ld   a,(bc)
7703: 05           dec  b
7704: 01 d2 8d     ld   bc,$8DD2
7707: 23           inc  hl
7708: ef           rst  $28
7709: ff           rst  $38
770a: 6b           ld   l,e
770b: 7f           ld   a,a
770c: 7f           ld   a,a
770d: fd           db   $fd
770e: 0e ff        ld   c,$FF
7710: 21 22 83     ld   hl,$8322
7713: 20 14        jr   nz,$7729
7715: 40           ld   b,b
7716: ac           xor  h
7717: 0c           inc  c
7718: f7           rst  $30
7719: df           rst  $18
771a: 3f           ccf
771b: ff           rst  $38
771c: 3b           dec  sp
771d: e7           rst  $20
771e: f7           rst  $30
771f: fe 80        cp   $80
7721: 0b           dec  bc
7722: 0d           dec  c
7723: 00           nop
7724: 53           ld   d,e
7725: 91           sub  c
7726: 02           ld   (bc),a
7727: 80           add  a,b
7728: 2d           dec  l
7729: ff           rst  $38
772a: 4f           ld   c,a
772b: f4 f7 bd     call p,$BDF7
772e: 7f           ld   a,a
772f: ee 02        xor  $02
7731: b0           or   b
7732: 08           ex   af,af'
7733: 22 10 e0     ld   ($E010),hl
7736: 1b           dec  de
7737: c2 bf fe     jp   nz,$FEBF
773a: fe bb        cp   $BB
773c: ec bf ff     call pe,$FFBF
773f: 7f           ld   a,a
7740: 96           sub  (hl)
7741: b4           or   h
7742: b8           cp   b
7743: 40           ld   b,b
7744: 30 08        jr   nc,$774E
7746: 0a           ld   a,(bc)
7747: 81           add  a,c
7748: 6f           ld   l,a
7749: 73           ld   (hl),e
774a: d6 fb        sub  $FB
774c: 7f           ld   a,a
774d: 5b           ld   e,e
774e: 39           add  hl,sp
774f: 7f           ld   a,a
7750: 04           inc  b
7751: 80           add  a,b
7752: 04           inc  b
7753: 18 40        jr   $7795
7755: 10 40        djnz $7797
7757: 01 ff fb     ld   bc,$FBFF
775a: 77           ld   (hl),a
775b: fb           ei
775c: ff           rst  $38
775d: f5           push af
775e: 2f           cpl
775f: bf           cp   a
7760: 40           ld   b,b
7761: 00           nop
7762: 02           ld   (bc),a
7763: 0c           inc  c
7764: 02           ld   (bc),a
7765: 03           inc  bc
7766: 00           nop
7767: 81           add  a,c
7768: 6f           ld   l,a
7769: f8           ret  m
776a: 5f           ld   e,a
776b: ff           rst  $38
776c: de bf        sbc  a,$BF
776e: 77           ld   (hl),a
776f: 97           sub  a
7770: 42           ld   b,d
7771: 70           ld   (hl),b
7772: 22 11 01     ld   ($0111),hl
7775: b1           or   c
7776: 46           ld   b,(hl)
7777: cf           rst  $08
7778: ef           rst  $28
7779: ff           rst  $38
777a: ff           rst  $38
777b: ff           rst  $38
777c: ff           rst  $38
777d: f4 7f ff     call p,$FF7F
7780: 08           ex   af,af'
7781: e1           pop  hl
7782: 08           ex   af,af'
7783: 49           ld   c,c
7784: 0a           ld   a,(bc)
7785: 41           ld   b,c
7786: 18 d5        jr   $775D
7788: ff           rst  $38
7789: db 7f        in   a,($7F)
778b: fe ff        cp   $FF
778d: 76           halt
778e: eb           ex   de,hl
778f: bf           cp   a
7790: 11 a0 81     ld   de,$81A0
7793: 88           adc  a,b
7794: 49           ld   c,c
7795: 40           ld   b,b
7796: 00           nop
7797: d4 6f 87     call nc,$876F
779a: 4f           ld   c,a
779b: 58           ld   e,b
779c: 7f           ld   a,a
779d: 57           ld   d,a
779e: df           rst  $18
779f: 7f           ld   a,a
77a0: aa           xor  d
77a1: a8           xor  b
77a2: 80           add  a,b
77a3: 46           ld   b,(hl)
77a4: 49           ld   c,c
77a5: 80           add  a,b
77a6: 41           ld   b,c
77a7: 10 7f        djnz $7828
77a9: fb           ei
77aa: 27           daa
77ab: 5b           ld   e,e
77ac: 7f           ld   a,a
77ad: dd           db   $dd
77ae: df           rst  $18
77af: 37           scf
77b0: 34           inc  (hl)
77b1: 90           sub  b
77b2: cc c9 81     call z,$81C9
77b5: 02           ld   (bc),a
77b6: 82           add  a,d
77b7: 80           add  a,b
77b8: e7           rst  $20
77b9: fb           ei
77ba: 3f           ccf
77bb: fb           ei
77bc: ff           rst  $38
77bd: ef           rst  $28
77be: df           rst  $18
77bf: f9           ld   sp,hl
77c0: 17           rla
77c1: 90           sub  b
77c2: 88           adc  a,b
77c3: 20 08        jr   nz,$77CD
77c5: a8           xor  b
77c6: 00           nop
77c7: 80           add  a,b
77c8: ff           rst  $38
77c9: f9           ld   sp,hl
77ca: a7           and  a
77cb: fd           db   $fd
77cc: ff           rst  $38
77cd: ef           rst  $28
77ce: bf           cp   a
77cf: fd           db   $fd
77d0: 00           nop
77d1: f0           ret  p
77d2: e5           push hl
77d3: 20 13        jr   nz,$77E8
77d5: 08           ex   af,af'
77d6: 81           add  a,c
77d7: 78           ld   a,b
77d8: 57           ld   d,a
77d9: ee 2f        xor  $2F
77db: 6b           ld   l,e
77dc: ff           rst  $38
77dd: f4 6f be     call p,$BE6F
77e0: 04           inc  b
77e1: 20 8a        jr   nz,$776D
77e3: 81           add  a,c
77e4: 0e d0        ld   c,$D0
77e6: 32 11 9a     ld   ($9A11),a
77e9: ff           rst  $38
77ea: 5e           ld   e,(hl)
77eb: f6 df        or   $DF
77ed: fa 57 f7     jp   m,$F757
77f0: b0           or   b
77f1: 20 4b        jr   nz,$783E
77f3: 04           inc  b
77f4: 20 80        jr   nz,$7776
77f6: 04           inc  b
77f7: 28 7f        jr   z,$7878
77f9: f0           ret  p
77fa: 6e           ld   l,(hl)
77fb: ff           rst  $38
77fc: 2f           cpl
77fd: 6f           ld   l,a
77fe: dc cf 00     call c,$00CF
7801: ff           rst  $38
7802: fe 6f        cp   $6F
7804: fd           db   $fd
7805: 76           halt
7806: 7f           ld   a,a
7807: ff           rst  $38
7808: 00           nop
7809: 60           ld   h,b
780a: 08           ex   af,af'
780b: 00           nop
780c: 04           inc  b
780d: 69           ld   l,c
780e: 00           nop
780f: 40           ld   b,b
7810: 7f           ld   a,a
7811: da 5b 6d     jp   c,$6D5B
7814: 3e f8        ld   a,$F8
7816: ff           rst  $38
7817: bf           cp   a
7818: 18 10        jr   $782A
781a: 08           ex   af,af'
781b: 11 12 61     ld   de,$6112
781e: a4           and  h
781f: 01 ee 7f     ld   bc,$7FEE
7822: 9d           sbc  a,l
7823: 1f           rra
7824: fd           db   $fd
7825: f6 e9        or   $E9
7827: ef           rst  $28
7828: 06 c5        ld   b,$C5
782a: 00           nop
782b: 00           nop
782c: b1           or   c
782d: a1           and  c
782e: e0           ret  po
782f: 84           add  a,h
7830: ff           rst  $38
7831: ff           rst  $38
7832: a3           and  e
7833: 7b           ld   a,e
7834: db 76        in   a,($76)
7836: 2f           cpl
7837: ff           rst  $38
7838: 2f           cpl
7839: 2e 40        ld   l,$40
783b: 48           ld   c,b
783c: 00           nop
783d: 50           ld   d,b
783e: 00           nop
783f: 9a           sbc  a,d
7840: fb           ei
7841: 6f           ld   l,a
7842: ee 5b        xor  $5B
7844: ff           rst  $38
7845: eb           ex   de,hl
7846: cb f7        set  6,a
7848: 94           sub  h
7849: 38 00        jr   c,$784B
784b: 03           inc  bc
784c: 04           inc  b
784d: 34           inc  (hl)
784e: 10 bb        djnz $780B
7850: ff           rst  $38
7851: 75           ld   (hl),l
7852: 7f           ld   a,a
7853: fe ef        cp   $EF
7855: ff           rst  $38
7856: de df        sbc  a,$DF
7858: 28 d5        jr   z,$782F
785a: 00           nop
785b: 01 14 fe     ld   bc,$FE14
785e: 94           sub  h
785f: 10 df        djnz $7840
7861: b2           or   d
7862: ed           db   $ed
7863: df           rst  $18
7864: ff           rst  $38
7865: de 6f        sbc  a,$6F
7867: bc           cp   h
7868: 08           ex   af,af'
7869: 80           add  a,b
786a: 0c           inc  c
786b: 98           sbc  a,b
786c: 8d           adc  a,l
786d: 81           add  a,c
786e: 9c           sbc  a,h
786f: 00           nop
7870: 38 df        jr   c,$7851
7872: fd           db   $fd
7873: fd           db   $fd
7874: 3e e6        ld   a,$E6
7876: fb           ei
7877: fd 70 a7     ld   (iy-$59),b
787a: 0a           ld   a,(bc)
787b: 89           adc  a,c
787c: 09           add  hl,bc
787d: 52           ld   d,d
787e: 00           nop
787f: c2 4f b5     jp   nz,$B54F
7882: 7b           ld   a,e
7883: b6           or   (hl)
7884: fa ae ef     jp   m,$EFAE
7887: bb           cp   e
7888: 00           nop
7889: d0           ret  nc
788a: 08           ex   af,af'
788b: 45           ld   b,l
788c: 10 c8        djnz $7856
788e: 0a           ld   a,(bc)
788f: 00           nop
7890: fd           db   $fd
7891: d5           push de
7892: ee 7f        xor  $7F
7894: fe af        cp   $AF
7896: b6           or   (hl)
7897: bb           cp   e
7898: 05           dec  b
7899: 28 42        jr   z,$78DD
789b: 98           sbc  a,b
789c: 05           dec  b
789d: a5           and  l
789e: 6d           ld   l,l
789f: 2e bb        ld   l,$BB
78a1: df           rst  $18
78a2: ff           rst  $38
78a3: f5           push af
78a4: cb e7        set  4,a
78a6: 3b           dec  sp
78a7: fb           ei
78a8: 98           sbc  a,b
78a9: 63           ld   h,e
78aa: 00           nop
78ab: 80           add  a,b
78ac: 20 c5        jr   nz,$7873
78ae: af           xor  a
78af: 80           add  a,b
78b0: bf           cp   a
78b1: f4 fe 3a     call p,$3AFE
78b4: fa 6e dc     jp   m,$DC6E
78b7: fb           ei
78b8: 02           ld   (bc),a
78b9: 10 81        djnz $783C
78bb: 80           add  a,b
78bc: c4 9c 00     call nz,$009C
78bf: b2           or   d
78c0: 3e ca        ld   a,$CA
78c2: e9           jp   (hl)
78c3: b7           or   a
78c4: d2 de bf     jp   nc,$BFDE
78c7: fe 00        cp   $00
78c9: 90           sub  b
78ca: 02           ld   (bc),a
78cb: 8c           adc  a,h
78cc: 01 a0 83     ld   bc,$83A0
78cf: 85           add  a,l
78d0: 1f           rra
78d1: 17           rla
78d2: ff           rst  $38
78d3: fe f8        cp   $F8
78d5: 3d           dec  a
78d6: f3           di
78d7: da 20 84     jp   c,$8420
78da: 03           inc  bc
78db: 23           inc  hl
78dc: 86           add  a,(hl)
78dd: 91           sub  c
78de: 0c           inc  c
78df: 02           ld   (bc),a
78e0: fc af 8d     call m,$8DAF
78e3: ff           rst  $38
78e4: 3d           dec  a
78e5: 9a           sbc  a,d
78e6: bc           cp   h
78e7: 57           ld   d,a
78e8: 29           add  hl,hl
78e9: 10 41        djnz $792C
78eb: 52           ld   d,d
78ec: 51           ld   d,c
78ed: 8d           adc  a,l
78ee: 8d           adc  a,l
78ef: 22 fe f9     ld   ($F9FE),hl
78f2: af           xor  a
78f3: fb           ei
78f4: ff           rst  $38
78f5: 1f           rra
78f6: f2 77 a1     jp   p,$A177
78f9: 47           ld   b,a
78fa: ca 40 90     jp   z,$9040
78fd: 05           dec  b
78fe: 19           add  hl,de
78ff: 88           adc  a,b
7900: 14           inc  d
7901: 41           ld   b,c
7902: a2           and  d
7903: 10 0e        djnz $7913
7905: b0           or   b
7906: 20 40        jr   nz,$7948
7908: fd           db   $fd
7909: d7           rst  $10
790a: cd 7e 9f     call $9F7E
790d: ed           db   $ed
790e: cf           rst  $08
790f: ff           rst  $38
7910: 11 03 8b     ld   de,$8B03
7913: 09           add  hl,bc
7914: 18 22        jr   $7938
7916: 2a 0e fb     ld   hl,($FB0E)
7919: 75           ld   (hl),l
791a: eb           ex   de,hl
791b: fe ff        cp   $FF
791d: fd           db   $fd
791e: fe 7f        cp   $7F
7920: 18 41        jr   $7963
7922: 12           ld   (de),a
7923: 05           dec  b
7924: 81           add  a,c
7925: 20 80        jr   nz,$78A7
7927: 01 ea bf     ld   bc,$BFEA
792a: 3f           ccf
792b: 5f           ld   e,a
792c: b2           or   d
792d: ff           rst  $38
792e: fe fd        cp   $FD
7930: 14           inc  d
7931: 8f           adc  a,a
7932: 10 b0        djnz $78E4
7934: 03           inc  bc
7935: a1           and  c
7936: 82           add  a,d
7937: 20 e9        jr   nz,$7922
7939: a4           and  h
793a: f9           ld   sp,hl
793b: ef           rst  $28
793c: 93           sub  e
793d: d5           push de
793e: 0c           inc  c
793f: ff           rst  $38
7940: 17           rla
7941: b1           or   c
7942: 28 50        jr   z,$7994
7944: 4f           ld   c,a
7945: 4b           ld   c,e
7946: b9           cp   c
7947: 3a bf ff     ld   a,($FFBF)
794a: 36 ef        ld   (hl),$EF
794c: fe bf        cp   $BF
794e: ff           rst  $38
794f: ff           rst  $38
7950: 18 80        jr   $78D2
7952: 26 13        ld   h,$13
7954: 46           ld   b,(hl)
7955: 08           ex   af,af'
7956: 40           ld   b,b
7957: 70           ld   (hl),b
7958: 8b           adc  a,e
7959: f7           rst  $30
795a: f7           rst  $30
795b: be           cp   (hl)
795c: ff           rst  $38
795d: a7           and  a
795e: 39           add  hl,sp
795f: fc 0d 28     call m,$280D
7962: 03           inc  bc
7963: 80           add  a,b
7964: b0           or   b
7965: 16 d1        ld   d,$D1
7967: 25           dec  h
7968: fc ff b9     call m,$B9FF
796b: ff           rst  $38
796c: bd           cp   l
796d: fe b4        cp   $B4
796f: de 1c        sbc  a,$1C
7971: 82           add  a,d
7972: 40           ld   b,b
7973: 58           ld   e,b
7974: 20 4d        jr   nz,$79C3
7976: 10 82        djnz $78FA
7978: dd           db   $dd
7979: fe ea        cp   $EA
797b: 7d           ld   a,l
797c: bc           cp   h
797d: f2 fe fe     jp   p,$FEFE
7980: 39           add  hl,sp
7981: 18 62        jr   $79E5
7983: 2e 00        ld   l,$00
7985: c8           ret  z
7986: 43           ld   b,e
7987: 60           ld   h,b
7988: d6 cd        sub  $CD
798a: 9b           sbc  a,e
798b: f7           rst  $30
798c: e5           push hl
798d: b3           or   e
798e: ff           rst  $38
798f: fd ac        xor  iyh
7991: 00           nop
7992: 27           daa
7993: 50           ld   d,b
7994: 01 e1 03     ld   bc,$03E1
7997: 02           ld   (bc),a
7998: bf           cp   a
7999: a5           and  l
799a: 9f           sbc  a,a
799b: ff           rst  $38
799c: d8           ret  c
799d: 7f           ld   a,a
799e: e9           jp   (hl)
799f: 3f           ccf
79a0: 11 21 01     ld   de,$0121
79a3: 10 00        djnz $79A5
79a5: 55           ld   d,l
79a6: 29           add  hl,hl
79a7: 34           inc  (hl)
79a8: ff           rst  $38
79a9: f8           ret  m
79aa: fd           db   $fd
79ab: fb           ei
79ac: df           rst  $18
79ad: 5f           ld   e,a
79ae: af           xor  a
79af: 56           ld   d,(hl)
79b0: 04           inc  b
79b1: 42           ld   b,d
79b2: 46           ld   b,(hl)
79b3: 2d           dec  l
79b4: a0           and  b
79b5: 60           ld   h,b
79b6: 91           sub  c
79b7: 81           add  a,c
79b8: 31 6f ef     ld   sp,$EF6F
79bb: ff           rst  $38
79bc: db 74        in   a,($74)
79be: b6           or   (hl)
79bf: 9f           sbc  a,a
79c0: 68           ld   l,b
79c1: b9           cp   c
79c2: 00           nop
79c3: 04           inc  b
79c4: 20 d0        jr   nz,$7996
79c6: 01 82 ed     ld   bc,$ED82
79c9: ed 4f        ld   r,a
79cb: 0e ff        ld   c,$FF
79cd: 7d           ld   a,l
79ce: 76           halt
79cf: af           xor  a
79d0: a9           xor  c
79d1: 21 44 00     ld   hl,$0044
79d4: 20 90        jr   nz,$7966
79d6: 0b           dec  bc
79d7: 00           nop
79d8: fa ce d9     jp   m,$D9CE
79db: ef           rst  $28
79dc: eb           ex   de,hl
79dd: bb           cp   e
79de: f1           pop  af
79df: ef           rst  $28
79e0: 1d           dec  e
79e1: 12           ld   (de),a
79e2: 0c           inc  c
79e3: 12           ld   (de),a
79e4: 2c           inc  l
79e5: 83           add  a,e
79e6: a0           and  b
79e7: 08           ex   af,af'
79e8: f9           ld   sp,hl
79e9: eb           ex   de,hl
79ea: f5           push af
79eb: fb           ei
79ec: 1f           rra
79ed: f7           rst  $30
79ee: fa af b8     jp   m,$B8AF
79f1: 94           sub  h
79f2: 02           ld   (bc),a
79f3: 4d           ld   c,l
79f4: 94           sub  h
79f5: 9a           sbc  a,d
79f6: 08           ex   af,af'
79f7: 03           inc  bc
79f8: fb           ei
79f9: ef           rst  $28
79fa: ff           rst  $38
79fb: fd 74 5d     ld   (iy+$5d),h
79fe: f0           ret  p
79ff: ef           rst  $28
7a00: f9           ld   sp,hl
7a01: 51           ld   d,c
7a02: db fd        in   a,($FD)
7a04: 82           add  a,d
7a05: ef           rst  $28
7a06: 17           rla
7a07: f3           di
7a08: 15           dec  d
7a09: 4a           ld   c,d
7a0a: 08           ex   af,af'
7a0b: 92           sub  d
7a0c: 46           ld   b,(hl)
7a0d: 30 08        jr   nc,$7A17
7a0f: 16 ff        ld   d,$FF
7a11: 79           ld   a,c
7a12: e3           ex   (sp),hl
7a13: d7           rst  $10
7a14: 3e 67        ld   a,$67
7a16: 7b           ld   a,e
7a17: f7           rst  $30
7a18: 98           sbc  a,b
7a19: 28 0c        jr   z,$7A27
7a1b: 5a           ld   e,d
7a1c: 05           dec  b
7a1d: 90           sub  b
7a1e: 07           rlca
7a1f: e1           pop  hl
7a20: df           rst  $18
7a21: ce db        adc  a,$DB
7a23: d3 7f        out  ($7F),a
7a25: b8           cp   b
7a26: fb           ei
7a27: ff           rst  $38
7a28: 0d           dec  c
7a29: 60           ld   h,b
7a2a: 03           inc  bc
7a2b: 20 0b        jr   nz,$7A38
7a2d: b2           or   d
7a2e: 26 07        ld   h,$07
7a30: cf           rst  $08
7a31: b5           or   l
7a32: ef           rst  $28
7a33: ff           rst  $38
7a34: 8f           adc  a,a
7a35: a3           and  e
7a36: 3d           dec  a
7a37: fb           ei
7a38: 1b           dec  de
7a39: 31 0e 82     ld   sp,$820E
7a3c: 00           nop
7a3d: 40           ld   b,b
7a3e: 02           ld   (bc),a
7a3f: 42           ld   b,d
7a40: fb           ei
7a41: cd ff fd     call $FDFF
7a44: 37           scf
7a45: bb           cp   e
7a46: ef           rst  $28
7a47: 7c           ld   a,h
7a48: 18 2c        jr   $7A76
7a4a: 04           inc  b
7a4b: 11 17 90     ld   de,$9017
7a4e: 22 41 7b     ld   ($7B41),hl
7a51: f5           push af
7a52: ff           rst  $38
7a53: f9           ld   sp,hl
7a54: fd           db   $fd
7a55: b1           or   c
7a56: 4f           ld   c,a
7a57: ff           rst  $38
7a58: b8           cp   b
7a59: c0           ret  nz
7a5a: 08           ex   af,af'
7a5b: 88           adc  a,b
7a5c: 04           inc  b
7a5d: 48           ld   c,b
7a5e: 02           ld   (bc),a
7a5f: 92           sub  d
7a60: 7d           ld   a,l
7a61: fe fb        cp   $FB
7a63: d3 9f        out  ($9F),a
7a65: b5           or   l
7a66: 77           ld   (hl),a
7a67: f3           di
7a68: 81           add  a,c
7a69: 70           ld   (hl),b
7a6a: 00           nop
7a6b: 08           ex   af,af'
7a6c: 07           rlca
7a6d: 40           ld   b,b
7a6e: 06 50        ld   b,$50
7a70: bf           cp   a
7a71: de f7        sbc  a,$F7
7a73: 7b           ld   a,e
7a74: 3f           ccf
7a75: bf           cp   a
7a76: 95           sub  l
7a77: ff           rst  $38
7a78: 8a           adc  a,d
7a79: 30 00        jr   nc,$7A7B
7a7b: 90           sub  b
7a7c: 2b           dec  hl
7a7d: 60           ld   h,b
7a7e: cf           rst  $08
7a7f: 03           inc  bc
7a80: 9e           sbc  a,(hl)
7a81: fa 0f fa     jp   m,$FA0F
7a84: fb           ei
7a85: 2d           dec  l
7a86: 57           ld   d,a
7a87: fb           ei
7a88: 08           ex   af,af'
7a89: 90           sub  b
7a8a: 00           nop
7a8b: 88           adc  a,b
7a8c: 00           nop
7a8d: 40           ld   b,b
7a8e: 1c           inc  e
7a8f: 04           inc  b
7a90: 6a           ld   l,d
7a91: ee 27        xor  $27
7a93: c5           push bc
7a94: bf           cp   a
7a95: db f7        in   a,($F7)
7a97: f3           di
7a98: 81           add  a,c
7a99: 80           add  a,b
7a9a: 00           nop
7a9b: 94           sub  h
7a9c: c0           ret  nz
7a9d: 04           inc  b
7a9e: 81           add  a,c
7a9f: 12           ld   (de),a
7aa0: fe ed        cp   $ED
7aa2: c7           rst  $00
7aa3: ff           rst  $38
7aa4: 3f           ccf
7aa5: ed b3        otir
7aa7: dd           db   $dd
7aa8: 20 60        jr   nz,$7B0A
7aaa: 84           add  a,h
7aab: 00           nop
7aac: 20 4e        jr   nz,$7AFC
7aae: 03           inc  bc
7aaf: 21 9f 7b     ld   hl,$7B9F
7ab2: df           rst  $18
7ab3: f5           push af
7ab4: fb           ei
7ab5: e7           rst  $20
7ab6: ec f7 00     call pe,$00F7
7ab9: 24           inc  h
7aba: 11 00 01     ld   de,$0100
7abd: e0           ret  po
7abe: c4 08 ff     call nz,$FF08
7ac1: de df        sbc  a,$DF
7ac3: 3f           ccf
7ac4: df           rst  $18
7ac5: f3           di
7ac6: 7f           ld   a,a
7ac7: f5           push af
7ac8: 81           add  a,c
7ac9: 05           dec  b
7aca: 09           add  hl,bc
7acb: 20 10        jr   nz,$7ADD
7acd: 20 16        jr   nz,$7AE5
7acf: 31 fa e3     ld   sp,$E3FA
7ad2: b7           or   a
7ad3: 7e           ld   a,(hl)
7ad4: ff           rst  $38
7ad5: e7           rst  $20
7ad6: ea f6 6a     jp   pe,$6AF6
7ad9: d0           ret  nc
7ada: 03           inc  bc
7adb: 02           ld   (bc),a
7adc: 0b           dec  bc
7add: 82           add  a,d
7ade: 50           ld   d,b
7adf: 94           sub  h
7ae0: dc 86 ef     call c,$EF86
7ae3: b7           or   a
7ae4: 7e           ld   a,(hl)
7ae5: b6           or   (hl)
7ae6: 3f           ccf
7ae7: fb           ei
7ae8: 94           sub  h
7ae9: f0           ret  p
7aea: 09           add  hl,bc
7aeb: 01 2d a0     ld   bc,$A02D
7aee: 26 40        ld   h,$40
7af0: ff           rst  $38
7af1: fe 8d        cp   $8D
7af3: fd           db   $fd
7af4: f8           ret  m
7af5: ff           rst  $38
7af6: 3a ff 2b     ld   a,($2BFF)
7af9: 00           nop
7afa: 10 14        djnz $7B10
7afc: 81           add  a,c
7afd: 32 03 81     ld   ($8103),a
7b00: 58           ld   e,b
7b01: 01 0c 00     ld   bc,$000C
7b04: 96           sub  (hl)
7b05: a1           and  c
7b06: 01 4c 1c     ld   bc,$1C4C
7b09: e7           rst  $20
7b0a: c5           push bc
7b0b: 5b           ld   e,e
7b0c: d7           rst  $10
7b0d: d6 0d        sub  $0D
7b0f: fb           ei
7b10: 10 10        djnz $7B22
7b12: 40           ld   b,b
7b13: 00           nop
7b14: 00           nop
7b15: 80           add  a,b
7b16: 06 22        ld   b,$22
7b18: fe ca        cp   $CA
7b1a: df           rst  $18
7b1b: ff           rst  $38
7b1c: fe e6        cp   $E6
7b1e: be           cp   (hl)
7b1f: ff           rst  $38
7b20: 18 22        jr   $7B44
7b22: 04           inc  b
7b23: 0b           dec  bc
7b24: 49           ld   c,c
7b25: 24           inc  h
7b26: 5a           ld   e,d
7b27: 41           ld   b,c
7b28: f9           ld   sp,hl
7b29: f7           rst  $30
7b2a: ca ff 9d     jp   z,$9DFF
7b2d: fd           db   $fd
7b2e: 9f           sbc  a,a
7b2f: fc 40 90     call m,$9040
7b32: 00           nop
7b33: 48           ld   c,b
7b34: 15           dec  d
7b35: 40           ld   b,b
7b36: 12           ld   (de),a
7b37: 20 ff        jr   nz,$7B38
7b39: fb           ei
7b3a: ff           rst  $38
7b3b: e7           rst  $20
7b3c: 7f           ld   a,a
7b3d: 7f           ld   a,a
7b3e: a4           and  h
7b3f: dd           db   $dd
7b40: 99           sbc  a,c
7b41: 24           inc  h
7b42: 03           inc  bc
7b43: e8           ret  pe
7b44: 80           add  a,b
7b45: 60           ld   h,b
7b46: 18 10        jr   $7B58
7b48: db 78        in   a,($78)
7b4a: af           xor  a
7b4b: fc 7f 73     call m,$737F
7b4e: c8           ret  z
7b4f: 7f           ld   a,a
7b50: 44           ld   b,h
7b51: 50           ld   d,b
7b52: 00           nop
7b53: 00           nop
7b54: 91           sub  c
7b55: 00           nop
7b56: 10 80        djnz $7AD8
7b58: af           xor  a
7b59: ed           db   $ed
7b5a: be           cp   (hl)
7b5b: db ff        in   a,($FF)
7b5d: fa 2f fb     jp   m,$FB2F
7b60: 3b           dec  sp
7b61: aa           xor  d
7b62: 02           ld   (bc),a
7b63: 23           inc  hl
7b64: 44           ld   b,h
7b65: 10 c1        djnz $7B28
7b67: 10 df        djnz $7B48
7b69: 47           ld   b,a
7b6a: 5b           ld   e,e
7b6b: ff           rst  $38
7b6c: 9f           sbc  a,a
7b6d: fd           db   $fd
7b6e: dd           db   $dd
7b6f: ea 53 44     jp   pe,$4453
7b72: 07           rlca
7b73: e0           ret  po
7b74: 04           inc  b
7b75: 80           add  a,b
7b76: 92           sub  d
7b77: dc ff fb     call c,$FBFF
7b7a: 9e           sbc  a,(hl)
7b7b: 77           ld   (hl),a
7b7c: bd           cp   l
7b7d: fb           ei
7b7e: 1f           rra
7b7f: ff           rst  $38
7b80: 10 80        djnz $7B02
7b82: 04           inc  b
7b83: 70           ld   (hl),b
7b84: 04           inc  b
7b85: 40           ld   b,b
7b86: 20 25        jr   nz,$7BAD
7b88: 2d           dec  l
7b89: fd           db   $fd
7b8a: 4f           ld   c,a
7b8b: be           cp   (hl)
7b8c: dd 6f        ld   ixl,a
7b8e: ee b7        xor  $B7
7b90: 00           nop
7b91: c3 43 a0     jp   $A043
7b94: 40           ld   b,b
7b95: 68           ld   l,b
7b96: 1d           dec  e
7b97: 00           nop
7b98: 9f           sbc  a,a
7b99: f9           ld   sp,hl
7b9a: e9           jp   (hl)
7b9b: 7f           ld   a,a
7b9c: ff           rst  $38
7b9d: 7e           ld   a,(hl)
7b9e: de f9        sbc  a,$F9
7ba0: 1a           ld   a,(de)
7ba1: d2 00 22     jp   nc,$2200
7ba4: 25           dec  h
7ba5: 02           ld   (bc),a
7ba6: 04           inc  b
7ba7: 80           add  a,b
7ba8: d5           push de
7ba9: 75           ld   (hl),l
7baa: db ff        in   a,($FF)
7bac: 9f           sbc  a,a
7bad: f7           rst  $30
7bae: a6           and  (hl)
7baf: fe 49        cp   $49
7bb1: ae           xor  (hl)
7bb2: 08           ex   af,af'
7bb3: 30 00        jr   nc,$7BB5
7bb5: 60           ld   h,b
7bb6: 85           add  a,l
7bb7: e4 df 72     call po,$72DF
7bba: 8b           adc  a,e
7bbb: 7f           ld   a,a
7bbc: ff           rst  $38
7bbd: dd           db   $dd
7bbe: bf           cp   a
7bbf: f8           ret  m
7bc0: 18 c1        jr   $7B83
7bc2: 40           ld   b,b
7bc3: 20 01        jr   nz,$7BC6
7bc5: 12           ld   (de),a
7bc6: 8a           adc  a,d
7bc7: 40           ld   b,b
7bc8: ed b8        lddr
7bca: fd           db   $fd
7bcb: f7           rst  $30
7bcc: db f2        in   a,($F2)
7bce: e7           rst  $20
7bcf: 7b           ld   a,e
7bd0: 20 84        jr   nz,$7B56
7bd2: 2c           inc  l
7bd3: 00           nop
7bd4: 00           nop
7bd5: 04           inc  b
7bd6: 09           add  hl,bc
7bd7: 90           sub  b
7bd8: de fc        sbc  a,$FC
7bda: 67           ld   h,a
7bdb: fa af f3     jp   m,$F3AF
7bde: 4d           ld   c,l
7bdf: cd 00 80     call $8000
7be2: 0a           ld   a,(bc)
7be3: 60           ld   h,b
7be4: 8c           adc  a,h
7be5: 40           ld   b,b
7be6: 02           ld   (bc),a
7be7: 80           add  a,b
7be8: 7e           ld   a,(hl)
7be9: ec ff ef     call pe,$EFFF
7bec: fe 7a        cp   $7A
7bee: e7           rst  $20
7bef: ff           rst  $38
7bf0: 04           inc  b
7bf1: 10 10        djnz $7C03
7bf3: 14           inc  d
7bf4: 04           inc  b
7bf5: f4 4c 96     call p,$964C
7bf8: bf           cp   a
7bf9: ff           rst  $38
7bfa: 53           ld   d,e
7bfb: 59           ld   e,c
7bfc: cf           rst  $08
7bfd: f7           rst  $30
7bfe: 5b           ld   e,e
7bff: ef           rst  $28
7c00: ff           rst  $38
7c01: bb           cp   e
7c02: fd           db   $fd
7c03: fb           ei
7c04: ff           rst  $38
7c05: f3           di
7c06: 7f           ld   a,a
7c07: bb           cp   e
7c08: 04           inc  b
7c09: 80           add  a,b
7c0a: 6a           ld   l,d
7c0b: 54           ld   d,h
7c0c: 40           ld   b,b
7c0d: d4 50 86     call nc,$8650
7c10: ff           rst  $38
7c11: e7           rst  $20
7c12: dd           db   $dd
7c13: ff           rst  $38
7c14: ef           rst  $28
7c15: ff           rst  $38
7c16: 9f           sbc  a,a
7c17: b5           or   l
7c18: 08           ex   af,af'
7c19: 10 4a        djnz $7C65
7c1b: 03           inc  bc
7c1c: 54           ld   d,h
7c1d: 52           ld   d,d
7c1e: 08           ex   af,af'
7c1f: be           cp   (hl)
7c20: ff           rst  $38
7c21: f3           di
7c22: ee fe        xor  $FE
7c24: ab           xor  e
7c25: bb           cp   e
7c26: 79           ld   a,c
7c27: ff           rst  $38
7c28: 44           ld   b,h
7c29: 88           adc  a,b
7c2a: a0           and  b
7c2b: 00           nop
7c2c: 80           add  a,b
7c2d: 61           ld   h,c
7c2e: 00           nop
7c2f: 11 ff f6     ld   de,$F6FF
7c32: fe bf        cp   $BF
7c34: bf           cp   a
7c35: e8           ret  pe
7c36: fe ee        cp   $EE
7c38: 86           add  a,(hl)
7c39: 1b           dec  de
7c3a: 10 89        djnz $7BC5
7c3c: 01 a2 40     ld   bc,$40A2
7c3f: 24           inc  h
7c40: ef           rst  $28
7c41: e3           ex   (sp),hl
7c42: c9           ret
7c43: fe 7f        cp   $7F
7c45: d5           push de
7c46: 6e           ld   l,(hl)
7c47: ff           rst  $38
7c48: 46           ld   b,(hl)
7c49: 82           add  a,d
7c4a: 05           dec  b
7c4b: 21 62 19     ld   hl,$1962
7c4e: 4d           ld   c,l
7c4f: 88           adc  a,b
7c50: ff           rst  $38
7c51: ba           cp   d
7c52: ef           rst  $28
7c53: f3           di
7c54: de f6        sbc  a,$F6
7c56: ff           rst  $38
7c57: af           xor  a
7c58: 60           ld   h,b
7c59: 68           ld   l,b
7c5a: 12           ld   (de),a
7c5b: 00           nop
7c5c: 41           ld   b,c
7c5d: 13           inc  de
7c5e: 10 04        djnz $7C64
7c60: 9e           sbc  a,(hl)
7c61: b1           or   c
7c62: 7d           ld   a,l
7c63: f7           rst  $30
7c64: fc 5d 2d     call m,$2D5D
7c67: 9a           sbc  a,d
7c68: 42           ld   b,d
7c69: 60           ld   h,b
7c6a: 05           dec  b
7c6b: 02           ld   (bc),a
7c6c: c0           ret  nz
7c6d: 0a           ld   a,(bc)
7c6e: 02           ld   (bc),a
7c6f: 10 e7        djnz $7C58
7c71: d3 cf        out  ($CF),a
7c73: fe 4e        cp   $4E
7c75: df           rst  $18
7c76: 65           ld   h,l
7c77: fd           db   $fd
7c78: 28 03        jr   z,$7C7D
7c7a: 0a           ld   a,(bc)
7c7b: 6a           ld   l,d
7c7c: 52           ld   d,d
7c7d: ac           xor  h
7c7e: 00           nop
7c7f: 01 ff 8f     ld   bc,$8FFF
7c82: eb           ex   de,hl
7c83: de 7e        sbc  a,$7E
7c85: 7b           ld   a,e
7c86: 45           ld   b,l
7c87: 7f           ld   a,a
7c88: 59           ld   e,c
7c89: 04           inc  b
7c8a: 0d           dec  c
7c8b: a1           and  c
7c8c: 00           nop
7c8d: 83           add  a,e
7c8e: 82           add  a,d
7c8f: 00           nop
7c90: 27           daa
7c91: 7b           ld   a,e
7c92: be           cp   (hl)
7c93: 7f           ld   a,a
7c94: fe fe        cp   $FE
7c96: 6d           ld   l,l
7c97: ff           rst  $38
7c98: 80           add  a,b
7c99: 00           nop
7c9a: dd           db   $dd
7c9b: 38 14        jr   c,$7CB1
7c9d: 80           add  a,b
7c9e: 85           add  a,l
7c9f: a2           and  d
7ca0: a7           and  a
7ca1: f6 ce        or   $CE
7ca3: f7           rst  $30
7ca4: 6e           ld   l,(hl)
7ca5: db a8        in   a,($A8)
7ca7: f7           rst  $30
7ca8: 04           inc  b
7ca9: c0           ret  nz
7caa: 24           inc  h
7cab: 0b           dec  bc
7cac: 40           ld   b,b
7cad: 41           ld   b,c
7cae: bb           cp   e
7caf: 09           add  hl,bc
7cb0: fe af        cp   $AF
7cb2: ba           cp   d
7cb3: b7           or   a
7cb4: 79           ld   a,c
7cb5: 1b           dec  de
7cb6: fc be 20     call m,$20BE
7cb9: c0           ret  nz
7cba: 14           inc  d
7cbb: 08           ex   af,af'
7cbc: 08           ex   af,af'
7cbd: 65           ld   h,l
7cbe: 0c           inc  c
7cbf: 41           ld   b,c
7cc0: fe 7a        cp   $7A
7cc2: 76           halt
7cc3: df           rst  $18
7cc4: fa bf 65     jp   m,$65BF
7cc7: de 09        sbc  a,$09
7cc9: 90           sub  b
7cca: 13           inc  de
7ccb: 00           nop
7ccc: a8           xor  b
7ccd: 00           nop
7cce: 10 87        djnz $7C57
7cd0: f6 7f        or   $7F
7cd2: 33           inc  sp
7cd3: e6 be        and  $BE
7cd5: 4d           ld   c,l
7cd6: f4 ff e1     call p,$E1FF
7cd9: 10 83        djnz $7C5E
7cdb: 48           ld   c,b
7cdc: 80           add  a,b
7cdd: c8           ret  z
7cde: 41           ld   b,c
7cdf: 42           ld   b,d
7ce0: ff           rst  $38
7ce1: 14           inc  d
7ce2: 3d           dec  a
7ce3: fe 78        cp   $78
7ce5: b7           or   a
7ce6: f8           ret  m
7ce7: ff           rst  $38
7ce8: a0           and  b
7ce9: 0d           dec  c
7cea: a1           and  c
7ceb: 00           nop
7cec: 88           adc  a,b
7ced: 41           ld   b,c
7cee: 0a           ld   a,(bc)
7cef: 02           ld   (bc),a
7cf0: d7           rst  $10
7cf1: 4f           ld   c,a
7cf2: 99           sbc  a,c
7cf3: db e9        in   a,($E9)
7cf5: 4b           ld   c,e
7cf6: 6e           ld   l,(hl)
7cf7: cf           rst  $08
7cf8: 48           ld   c,b
7cf9: 50           ld   d,b
7cfa: 03           inc  bc
7cfb: 00           nop
7cfc: 02           ld   (bc),a
7cfd: 25           dec  h
7cfe: 00           nop
7cff: 03           inc  bc
7d00: 62           ld   h,d
7d01: 20 97        jr   nz,$7C9A
7d03: 01 34 04     ld   bc,$0434
7d06: 62           ld   h,d
7d07: 81           add  a,c
7d08: bb           cp   e
7d09: 7f           ld   a,a
7d0a: ad           xor  l
7d0b: ff           rst  $38
7d0c: dc d7 8e     call c,$8ED7
7d0f: f7           rst  $30
7d10: 42           ld   b,d
7d11: 10 60        djnz $7D73
7d13: c4 03 21     call nz,$2103
7d16: 44           ld   b,h
7d17: 80           add  a,b
7d18: f7           rst  $30
7d19: bf           cp   a
7d1a: b5           or   l
7d1b: 7f           ld   a,a
7d1c: 8d           adc  a,l
7d1d: ed           db   $ed
7d1e: c7           rst  $00
7d1f: c7           rst  $00
7d20: 50           ld   d,b
7d21: 40           ld   b,b
7d22: 03           inc  bc
7d23: 82           add  a,d
7d24: 09           add  hl,bc
7d25: b7           or   a
7d26: 02           ld   (bc),a
7d27: 06 bd        ld   b,$BD
7d29: ab           xor  e
7d2a: 1d           dec  e
7d2b: f7           rst  $30
7d2c: f9           ld   sp,hl
7d2d: af           xor  a
7d2e: 9f           sbc  a,a
7d2f: bf           cp   a
7d30: 07           rlca
7d31: 4c           ld   c,h
7d32: 19           add  hl,de
7d33: 90           sub  b
7d34: 02           ld   (bc),a
7d35: 00           nop
7d36: 09           add  hl,bc
7d37: 83           add  a,e
7d38: fe b7        cp   $B7
7d3a: 1d           dec  e
7d3b: fe ef        cp   $EF
7d3d: f6 ea        or   $EA
7d3f: ef           rst  $28
7d40: 20 25        jr   nz,$7D67
7d42: 4c           ld   c,h
7d43: 34           inc  (hl)
7d44: 03           inc  bc
7d45: 18 72        jr   $7DB9
7d47: c0           ret  nz
7d48: ff           rst  $38
7d49: de 0f        sbc  a,$0F
7d4b: bf           cp   a
7d4c: df           rst  $18
7d4d: b9           cp   c
7d4e: ff           rst  $38
7d4f: df           rst  $18
7d50: 44           ld   b,h
7d51: 01 0d 15     ld   bc,$150D
7d54: 50           ld   d,b
7d55: 4d           ld   c,l
7d56: 10 02        djnz $7D5A
7d58: 7f           ld   a,a
7d59: ef           rst  $28
7d5a: e4 f7 f3     call po,$F3F7
7d5d: de ee        sbc  a,$EE
7d5f: f7           rst  $30
7d60: 00           nop
7d61: 61           ld   h,c
7d62: 1c           inc  e
7d63: 11 01 08     ld   de,$0801
7d66: 24           inc  h
7d67: c0           ret  nz
7d68: de fb        sbc  a,$FB
7d6a: 7f           ld   a,a
7d6b: f7           rst  $30
7d6c: ef           rst  $28
7d6d: f9           ld   sp,hl
7d6e: d6 ff        sub  $FF
7d70: 00           nop
7d71: 45           ld   b,l
7d72: 86           add  a,(hl)
7d73: b4           or   h
7d74: 01 02 0b     ld   bc,$0B02
7d77: 80           add  a,b
7d78: 7e           ld   a,(hl)
7d79: ee f3        xor  $F3
7d7b: ee db        xor  $DB
7d7d: df           rst  $18
7d7e: 6e           ld   l,(hl)
7d7f: 17           rla
7d80: 15           dec  d
7d81: 95           sub  l
7d82: ba           cp   d
7d83: 84           add  a,h
7d84: 34           inc  (hl)
7d85: 04           inc  b
7d86: 40           ld   b,b
7d87: 04           inc  b
7d88: 5d           ld   e,l
7d89: da ef ff     jp   c,$FFEF
7d8c: ff           rst  $38
7d8d: ff           rst  $38
7d8e: ed           db   $ed
7d8f: bf           cp   a
7d90: 02           ld   (bc),a
7d91: 14           inc  d
7d92: 0a           ld   a,(bc)
7d93: 22 88 82     ld   ($8288),hl
7d96: 35           dec  (hl)
7d97: 80           add  a,b
7d98: ff           rst  $38
7d99: 58           ld   e,b
7d9a: 79           ld   a,c
7d9b: f2 e0 1e     jp   p,$1EE0
7d9e: b6           or   (hl)
7d9f: 7e           ld   a,(hl)
7da0: 49           ld   c,c
7da1: 00           nop
7da2: 0c           inc  c
7da3: 80           add  a,b
7da4: 28 48        jr   z,$7DEE
7da6: c0           ret  nz
7da7: a1           and  c
7da8: 5c           ld   e,h
7da9: ef           rst  $28
7daa: f5           push af
7dab: 36 68        ld   (hl),$68
7dad: fd           db   $fd
7dae: fe 9f        cp   $9F
7db0: 4b           ld   c,e
7db1: 80           add  a,b
7db2: 90           sub  b
7db3: 00           nop
7db4: 06 13        ld   b,$13
7db6: 20 81        jr   nz,$7D39
7db8: 7f           ld   a,a
7db9: c3 9f 2f     jp   $2F9F
7dbc: 38 d1        jr   c,$7D8F
7dbe: 98           sbc  a,b
7dbf: ff           rst  $38
7dc0: 28 40        jr   z,$7E02
7dc2: 10 00        djnz $7DC4
7dc4: 00           nop
7dc5: 42           ld   b,d
7dc6: 2c           inc  l
7dc7: 84           add  a,h
7dc8: 9f           sbc  a,a
7dc9: fe ee        cp   $EE
7dcb: bf           cp   a
7dcc: f7           rst  $30
7dcd: 7e           ld   a,(hl)
7dce: de b3        sbc  a,$B3
7dd0: 40           ld   b,b
7dd1: f4 51 00     call p,$0051
7dd4: 08           ex   af,af'
7dd5: 34           inc  (hl)
7dd6: 04           inc  b
7dd7: c1           pop  bc
7dd8: ea d9 e0     jp   pe,$E0D9
7ddb: bf           cp   a
7ddc: 7a           ld   a,d
7ddd: a7           and  a
7dde: ea bf 51     jp   pe,$51BF
7de1: 13           inc  de
7de2: 30 18        jr   nc,$7DFC
7de4: 18 19        jr   $7DFF
7de6: c2 89 bb     jp   nz,$BB89
7de9: 72           ld   (hl),d
7dea: 38 0e        jr   c,$7DFA
7dec: 4b           ld   c,e
7ded: 3c           inc  a
7dee: 2d           dec  l
7def: af           xor  a
7df0: 40           ld   b,b
7df1: 45           ld   b,l
7df2: 10 b1        djnz $7DA5
7df4: 00           nop
7df5: 23           inc  hl
7df6: 06 20        ld   b,$20
7df8: f5           push af
7df9: bd           cp   l
7dfa: b5           or   l
7dfb: f8           ret  m
7dfc: af           xor  a
7dfd: a1           and  c
7dfe: ba           cp   d
7dff: f7           rst  $30
7e00: ef           rst  $28
7e01: ff           rst  $38
7e02: 07           rlca
7e03: ff           rst  $38
7e04: 8f           adc  a,a
7e05: 62           ld   h,d
7e06: 3b           dec  sp
7e07: ef           rst  $28
7e08: 91           sub  c
7e09: 01 81 1c     ld   bc,$1C81
7e0c: 04           inc  b
7e0d: 20 09        jr   nz,$7E18
7e0f: 99           sbc  a,c
7e10: 5f           ld   e,a
7e11: ed           db   $ed
7e12: 7f           ld   a,a
7e13: ff           rst  $38
7e14: 6f           ld   l,a
7e15: fc bf fb     call m,$FBBF
7e18: 10 42        djnz $7E5C
7e1a: a4           and  h
7e1b: 81           add  a,c
7e1c: 80           add  a,b
7e1d: 00           nop
7e1e: 05           dec  b
7e1f: 81           add  a,c
7e20: 5d           ld   e,l
7e21: ff           rst  $38
7e22: 2d           dec  l
7e23: fb           ei
7e24: ef           rst  $28
7e25: 7f           ld   a,a
7e26: bf           cp   a
7e27: ff           rst  $38
7e28: 18 84        jr   $7DAE
7e2a: 9d           sbc  a,l
7e2b: 60           ld   h,b
7e2c: 01 11 00     ld   bc,$0011
7e2f: d0           ret  nc
7e30: ef           rst  $28
7e31: 9f           sbc  a,a
7e32: 5d           ld   e,l
7e33: e7           rst  $20
7e34: ee fa        xor  $FA
7e36: ff           rst  $38
7e37: ff           rst  $38
7e38: 08           ex   af,af'
7e39: 01 89 06     ld   bc,$0689
7e3c: 09           add  hl,bc
7e3d: 32 48 01     ld   ($0148),a
7e40: ff           rst  $38
7e41: fa 0f ff     jp   m,$FF0F
7e44: 7f           ld   a,a
7e45: f5           push af
7e46: 07           rlca
7e47: 79           ld   a,c
7e48: 88           adc  a,b
7e49: 41           ld   b,c
7e4a: 0c           inc  c
7e4b: 30 02        jr   nc,$7E4F
7e4d: 42           ld   b,d
7e4e: 0a           ld   a,(bc)
7e4f: 00           nop
7e50: df           rst  $18
7e51: f7           rst  $30
7e52: 3f           ccf
7e53: fb           ei
7e54: df           rst  $18
7e55: be           cp   (hl)
7e56: d9           exx
7e57: f5           push af
7e58: 44           ld   b,h
7e59: 90           sub  b
7e5a: 04           inc  b
7e5b: 80           add  a,b
7e5c: 68           ld   l,b
7e5d: c1           pop  bc
7e5e: 4d           ld   c,l
7e5f: 05           dec  b
7e60: ff           rst  $38
7e61: fb           ei
7e62: 57           ld   d,a
7e63: ff           rst  $38
7e64: 5f           ld   e,a
7e65: 7f           ld   a,a
7e66: 9a           sbc  a,d
7e67: ff           rst  $38
7e68: 86           add  a,(hl)
7e69: b0           or   b
7e6a: 84           add  a,h
7e6b: 04           inc  b
7e6c: 10 c0        djnz $7E2E
7e6e: 88           adc  a,b
7e6f: 00           nop
7e70: 7f           ld   a,a
7e71: f5           push af
7e72: 1b           dec  de
7e73: 4e           ld   c,(hl)
7e74: 5f           ld   e,a
7e75: dc 82 dd     call c,$DD82
7e78: 01 e3 84     ld   bc,$84E3
7e7b: 30 40        jr   nc,$7EBD
7e7d: 81           add  a,c
7e7e: 03           inc  bc
7e7f: 02           ld   (bc),a
7e80: ff           rst  $38
7e81: dd           db   $dd
7e82: 27           daa
7e83: bc           cp   h
7e84: fd b4        or   iyh
7e86: dc fb 06     call c,$06FB
7e89: a2           and  d
7e8a: 80           add  a,b
7e8b: 0c           inc  c
7e8c: 03           inc  bc
7e8d: 18 69        jr   $7EF8
7e8f: 01 b9 3d     ld   bc,$3DB9
7e92: 53           ld   d,e
7e93: fe 7f        cp   $7F
7e95: 8c           adc  a,h
7e96: 7f           ld   a,a
7e97: cc 44 40     call z,$4044
7e9a: 8a           adc  a,d
7e9b: 10 22        djnz $7EBF
7e9d: a0           and  b
7e9e: 0b           dec  bc
7e9f: 85           add  a,l
7ea0: ee bb        xor  $BB
7ea2: 6b           ld   l,e
7ea3: ff           rst  $38
7ea4: ff           rst  $38
7ea5: f7           rst  $30
7ea6: 3f           ccf
7ea7: a9           xor  c
7ea8: 88           adc  a,b
7ea9: c0           ret  nz
7eaa: 97           sub  a
7eab: 80           add  a,b
7eac: 20 43        jr   nz,$7EF1
7eae: 00           nop
7eaf: 40           ld   b,b
7eb0: 7d           ld   a,l
7eb1: b2           or   d
7eb2: cd ee 9d     call $9DEE
7eb5: fe 7f        cp   $7F
7eb7: dd           db   $dd
7eb8: 08           ex   af,af'
7eb9: 40           ld   b,b
7eba: 8a           adc  a,d
7ebb: 06 01        ld   b,$01
7ebd: 42           ld   b,d
7ebe: 0a           ld   a,(bc)
7ebf: 00           nop
7ec0: a3           and  e
7ec1: 6f           ld   l,a
7ec2: 37           scf
7ec3: ff           rst  $38
7ec4: ab           xor  e
7ec5: f9           ld   sp,hl
7ec6: 7d           ld   a,l
7ec7: fe 00        cp   $00
7ec9: 00           nop
7eca: 80           add  a,b
7ecb: f0           ret  p
7ecc: 00           nop
7ecd: 72           ld   (hl),d
7ece: 00           nop
7ecf: 81           add  a,c
7ed0: af           xor  a
7ed1: e4 7f f9     call po,$F97F
7ed4: 47           ld   b,a
7ed5: fe 9b        cp   $9B
7ed7: 6d           ld   l,l
7ed8: 10 68        djnz $7F42
7eda: 8d           adc  a,l
7edb: 00           nop
7edc: 56           ld   d,(hl)
7edd: c0           ret  nz
7ede: 98           sbc  a,b
7edf: 00           nop
7ee0: 4e           ld   c,(hl)
7ee1: 57           ld   d,a
7ee2: af           xor  a
7ee3: fb           ei
7ee4: 6d           ld   l,l
7ee5: fa 5e 7f     jp   m,$7F5E
7ee8: 00           nop
7ee9: 06 82        ld   b,$82
7eeb: 84           add  a,h
7eec: cb 27        sla  a
7eee: c4 20 ed     call nz,$ED20
7ef1: b6           or   (hl)
7ef2: 53           ld   d,e
7ef3: fd f9        ld   sp,iy
7ef5: 7f           ld   a,a
7ef6: 2e eb        ld   l,$EB
7ef8: 08           ex   af,af'
7ef9: c0           ret  nz
7efa: 00           nop
7efb: 0c           inc  c
7efc: 12           ld   (de),a
7efd: d0           ret  nc
7efe: 05           dec  b
7eff: 80           add  a,b
7f00: 00           nop
7f01: f0           ret  p
7f02: a2           and  d
7f03: 40           ld   b,b
7f04: a8           xor  b
7f05: 48           ld   c,b
7f06: 02           ld   (bc),a
7f07: 41           ld   b,c
7f08: fb           ei
7f09: ff           rst  $38
7f0a: 38 da        jr   c,$7EE6
7f0c: ff           rst  $38
7f0d: fd           db   $fd
7f0e: e6 bb        and  $BB
7f10: 22 38 87     ld   ($8738),hl
7f13: 10 0b        djnz $7F20
7f15: 88           adc  a,b
7f16: 0d           dec  c
7f17: 40           ld   b,b
7f18: ff           rst  $38
7f19: f6 5f        or   $5F
7f1b: fd           db   $fd
7f1c: 4f           ld   c,a
7f1d: f6 ae        or   $AE
7f1f: fd           db   $fd
7f20: 0c           inc  c
7f21: 50           ld   d,b
7f22: 20 21        jr   nz,$7F45
7f24: 02           ld   (bc),a
7f25: 40           ld   b,b
7f26: 0c           inc  c
7f27: 0a           ld   a,(bc)
7f28: ee b7        xor  $B7
7f2a: 7f           ld   a,a
7f2b: f7           rst  $30
7f2c: eb           ex   de,hl
7f2d: fe c7        cp   $C7
7f2f: 73           ld   (hl),e
7f30: 24           inc  h
7f31: 60           ld   h,b
7f32: 81           add  a,c
7f33: 00           nop
7f34: 02           ld   (bc),a
7f35: 50           ld   d,b
7f36: 83           add  a,e
7f37: 51           ld   d,c
7f38: fe 62        cp   $62
7f3a: 9a           sbc  a,d
7f3b: d7           rst  $10
7f3c: df           rst  $18
7f3d: fd           db   $fd
7f3e: 9f           sbc  a,a
7f3f: f5           push af
7f40: 00           nop
7f41: 90           sub  b
7f42: 01 00 02     ld   bc,$0200
7f45: 51           ld   d,c
7f46: 09           add  hl,bc
7f47: 00           nop
7f48: ff           rst  $38
7f49: fb           ei
7f4a: 2f           cpl
7f4b: f5           push af
7f4c: 79           ld   a,c
7f4d: fe bf        cp   $BF
7f4f: 7f           ld   a,a
7f50: 8a           adc  a,d
7f51: 84           add  a,h
7f52: a2           and  d
7f53: a2           and  d
7f54: 0c           inc  c
7f55: 90           sub  b
7f56: 02           ld   (bc),a
7f57: 81           add  a,c
7f58: ff           rst  $38
7f59: f9           ld   sp,hl
7f5a: 1d           dec  e
7f5b: fc 8f f9     call m,$F98F
7f5e: 7e           ld   a,(hl)
7f5f: fb           ei
7f60: 00           nop
7f61: 11 c8 80     ld   de,$80C8
7f64: 2c           inc  l
7f65: 80           add  a,b
7f66: 09           add  hl,bc
7f67: 86           add  a,(hl)
7f68: d6 eb        sub  $EB
7f6a: 1f           rra
7f6b: d3 4d        out  ($4D),a
7f6d: 4b           ld   c,e
7f6e: be           cp   (hl)
7f6f: af           xor  a
7f70: 09           add  hl,bc
7f71: 5c           ld   e,h
7f72: 18 01        jr   $7F75
7f74: 40           ld   b,b
7f75: 88           adc  a,b
7f76: 05           dec  b
7f77: a2           and  d
7f78: dd           db   $dd
7f79: 00           nop
7f7a: 33           inc  sp
7f7b: fe fd        cp   $FD
7f7d: 76           halt
7f7e: ce f5        adc  a,$F5
7f80: 12           ld   (de),a
7f81: 10 94        djnz $7F17
7f83: 24           inc  h
7f84: 00           nop
7f85: 8a           adc  a,d
7f86: 15           dec  d
7f87: 85           add  a,l
7f88: bf           cp   a
7f89: fd           db   $fd
7f8a: 5b           ld   e,e
7f8b: 7f           ld   a,a
7f8c: ef           rst  $28
7f8d: d9           exx
7f8e: ce df        adc  a,$DF
7f90: 0a           ld   a,(bc)
7f91: e8           ret  pe
7f92: 96           sub  (hl)
7f93: 20 00        jr   nz,$7F95
7f95: 10 00        djnz $7F97
7f97: 86           add  a,(hl)
7f98: bf           cp   a
7f99: 3d           dec  a
7f9a: 0e fa        ld   c,$FA
7f9c: d6 ff        sub  $FF
7f9e: bf           cp   a
7f9f: f1           pop  af
7fa0: 00           nop
7fa1: 68           ld   l,b
7fa2: 00           nop
7fa3: 10 d0        djnz $7F75
7fa5: 62           ld   h,d
7fa6: c9           ret
7fa7: c7           rst  $00
7fa8: d9           exx
7fa9: ef           rst  $28
7faa: 7f           ld   a,a
7fab: fe fb        cp   $FB
7fad: d7           rst  $10
7fae: c5           push bc
7faf: ff           rst  $38
7fb0: 00           nop
7fb1: 80           add  a,b
7fb2: c8           ret  z
7fb3: 03           inc  bc
7fb4: 08           ex   af,af'
7fb5: 30 0b        jr   nc,$7FC2
7fb7: a3           and  e
7fb8: 7d           ld   a,l
7fb9: d8           ret  c
7fba: 9a           sbc  a,d
7fbb: f3           di
7fbc: ef           rst  $28
7fbd: 71           ld   (hl),c
7fbe: 0f           rrca
7fbf: ff           rst  $38
7fc0: 7a           ld   a,d
7fc1: 68           ld   l,b
7fc2: 81           add  a,c
7fc3: 88           adc  a,b
7fc4: 80           add  a,b
7fc5: 61           ld   h,c
7fc6: 19           add  hl,de
7fc7: 04           inc  b
7fc8: df           rst  $18
7fc9: f8           ret  m
7fca: 7c           ld   a,h
7fcb: 7e           ld   a,(hl)
7fcc: ae           xor  (hl)
7fcd: f2 1e ff     jp   p,$FF1E
7fd0: 85           add  a,l
7fd1: 96           sub  (hl)
7fd2: 99           sbc  a,c
7fd3: 2a 98 a2     ld   hl,($A298)
7fd6: 02           ld   (bc),a
7fd7: 10 5f        djnz $8038
7fd9: cb 3f        srl  a
7fdb: ff           rst  $38
7fdc: bb           cp   e
7fdd: 97           sub  a
7fde: 35           dec  (hl)
7fdf: f6 20        or   $20
7fe1: 89           adc  a,c
7fe2: 1d           dec  e
7fe3: 11 10 10     ld   de,$1010
7fe6: 60           ld   h,b
7fe7: 80           add  a,b
7fe8: 93           sub  e
7fe9: 74           ld   (hl),h
7fea: 5e           ld   e,(hl)
7feb: f7           rst  $30
7fec: 7f           ld   a,a
7fed: ff           rst  $38
7fee: fb           ei
7fef: d7           rst  $10
7ff0: 20 22        jr   nz,$8014
7ff2: 83           add  a,e
7ff3: 04           inc  b
7ff4: 08           ex   af,af'
7ff5: 88           adc  a,b
7ff6: 81           add  a,c
7ff7: 01 3f 5f     ld   bc,$5F3F
7ffa: b3           or   e
7ffb: cf           rst  $08
7ffc: af           xor  a
7ffd: 7f           ld   a,a
7ffe: cd cf d3     call $D3CF
8001: 06 ed        ld   b,$ED
8003: 56           ld   d,(hl)
8004: fb           ei
8005: c3 77 a7     jp   $A777
8008: e5           push hl
8009: 2a f5 c1     ld   hl,($C1F5)
800c: 19           add  hl,de
800d: 29           add  hl,hl
800e: eb           ex   de,hl
800f: 59           ld   e,c
8010: 6f           ld   l,a
8011: 78           ld   a,b
8012: 26 00        ld   h,$00
8014: 8c           adc  a,h
8015: 29           add  hl,hl
8016: 29           add  hl,hl
8017: 01 00 e0     ld   bc,$E000
801a: 09           add  hl,bc
801b: 73           ld   (hl),e
801c: 23           inc  hl
801d: 72           ld   (hl),d
801e: 23           inc  hl
801f: 77           ld   (hl),a
8020: 23           inc  hl
8021: eb           ex   de,hl
8022: c1           pop  bc
8023: 2a fb c1     ld   hl,($C1FB)
8026: 09           add  hl,bc
8027: 29           add  hl,hl
8028: eb           ex   de,hl
8029: 72           ld   (hl),d
802a: c9           ret
802b: f5           push af
802c: db 00        in   a,($00)
802e: 0f           rrca
802f: 38 fb        jr   c,$802C
8031: db 00        in   a,($00)
8033: 0f           rrca
8034: 30 fb        jr   nc,$8031
8036: f1           pop  af
8037: c9           ret
8038: d3 06        out  ($06),a
803a: f5           push af
803b: 21 a7 c7     ld   hl,$C7A7
803e: 06 06        ld   b,$06
8040: 7e           ld   a,(hl)
8041: b7           or   a
8042: 28 36        jr   z,$807A
8044: c5           push bc
8045: e5           push hl
8046: 6f           ld   l,a
8047: 26 00        ld   h,$00
8049: 5f           ld   e,a
804a: 54           ld   d,h
804b: 29           add  hl,hl
804c: 29           add  hl,hl
804d: 19           add  hl,de
804e: 11 f0 36     ld   de,$36F0
8051: 19           add  hl,de
8052: 7e           ld   a,(hl)
8053: 23           inc  hl
8054: 4e           ld   c,(hl)
8055: 23           inc  hl
8056: 46           ld   b,(hl)
8057: 23           inc  hl
8058: 5e           ld   e,(hl)
8059: 23           inc  hl
805a: 56           ld   d,(hl)
805b: 2a 05 c2     ld   hl,($C205)
805e: 09           add  hl,bc
805f: 01 40 00     ld   bc,$0040
8062: 08           ex   af,af'
8063: 1a           ld   a,(de)
8064: fe ff        cp   $FF
8066: 28 0c        jr   z,$8074
8068: 77           ld   (hl),a
8069: 08           ex   af,af'
806a: cb dc        set  3,h
806c: 77           ld   (hl),a
806d: cb 9c        res  3,h
806f: 09           add  hl,bc
8070: 13           inc  de
8071: c3 62 00     jp   $0062
8074: e1           pop  hl
8075: 70           ld   (hl),b
8076: 23           inc  hl
8077: c1           pop  bc
8078: 10 c6        djnz $8040
807a: 2a 35 c1     ld   hl,($C135)
807d: 7c           ld   a,h
807e: b7           or   a
807f: 28 12        jr   z,$8093
8081: 11 00 c0     ld   de,$C000
8084: cd 9d 06     call $069D
8087: 2a 35 c1     ld   hl,($C135)
808a: cb dc        set  3,h
808c: cd 9d 06     call $069D
808f: af           xor  a
8090: 32 36 c1     ld   ($C136),a
8093: 21 39 c1     ld   hl,$C139
8096: 7e           ld   a,(hl)
8097: b7           or   a
8098: 28 27        jr   z,$80C1
809a: 36 00        ld   (hl),$00
809c: 47           ld   b,a
809d: 23           inc  hl
809e: 4e           ld   c,(hl)
809f: 2a 37 c1     ld   hl,($C137)
80a2: ed 5b 3b c1  ld   de,($C13B)
80a6: c5           push bc
80a7: e5           push hl
80a8: 1a           ld   a,(de)
80a9: 77           ld   (hl),a
80aa: 13           inc  de
80ab: cb dc        set  3,h
80ad: 1a           ld   a,(de)
80ae: 77           ld   (hl),a
80af: cb 9c        res  3,h
80b1: 13           inc  de
80b2: 3e 40        ld   a,$40
80b4: 85           add  a,l
80b5: 6f           ld   l,a
80b6: 30 01        jr   nc,$80B9
80b8: 24           inc  h
80b9: 0d           dec  c
80ba: 20 ec        jr   nz,$80A8
80bc: e1           pop  hl
80bd: 23           inc  hl
80be: c1           pop  bc
80bf: 10 e5        djnz $80A6
80c1: 2a 32 c1     ld   hl,($C132)
80c4: 22 00 e8     ld   ($E800),hl
80c7: 3a 34 c1     ld   a,($C134)
80ca: 32 02 e8     ld   ($E802),a
80cd: 3a 1b c2     ld   a,($C21B)
80d0: e6 02        and  $02
80d2: c2 46 01     jp   nz,$0146
80d5: 01 40 00     ld   bc,$0040
80d8: 3a 1d c2     ld   a,($C21D)
80db: e6 40        and  $40
80dd: 20 20        jr   nz,$80FF
80df: 2a 05 c2     ld   hl,($C205)
80e2: 11 62 f0     ld   de,$F062
80e5: 19           add  hl,de
80e6: 11 54 c1     ld   de,$C154
80e9: 1a           ld   a,(de)
80ea: 77           ld   (hl),a
80eb: 1c           inc  e
80ec: 09           add  hl,bc
80ed: 1a           ld   a,(de)
80ee: 77           ld   (hl),a
80ef: 1c           inc  e
80f0: 09           add  hl,bc
80f1: 1a           ld   a,(de)
80f2: 77           ld   (hl),a
80f3: 1c           inc  e
80f4: 09           add  hl,bc
80f5: 1a           ld   a,(de)
80f6: 77           ld   (hl),a
80f7: 1c           inc  e
80f8: 09           add  hl,bc
80f9: 1a           ld   a,(de)
80fa: 77           ld   (hl),a
80fb: 1c           inc  e
80fc: 09           add  hl,bc
80fd: 1a           ld   a,(de)
80fe: 77           ld   (hl),a
80ff: 2a 05 c2     ld   hl,($C205)
8102: 11 22 f3     ld   de,$F322
8105: 19           add  hl,de
8106: 11 5a c1     ld   de,$C15A
8109: 1a           ld   a,(de)
810a: 77           ld   (hl),a
810b: 1c           inc  e
810c: 09           add  hl,bc
810d: 1a           ld   a,(de)
810e: 77           ld   (hl),a
810f: 1c           inc  e
8110: 09           add  hl,bc
8111: 1a           ld   a,(de)
8112: 77           ld   (hl),a
8113: 1c           inc  e
8114: 09           add  hl,bc
8115: 1a           ld   a,(de)
8116: 77           ld   (hl),a
8117: 1c           inc  e
8118: 09           add  hl,bc
8119: 1a           ld   a,(de)
811a: 77           ld   (hl),a
811b: 1c           inc  e
811c: 09           add  hl,bc
811d: 1a           ld   a,(de)
811e: 77           ld   (hl),a
811f: 3a 1d c2     ld   a,($C21D)
8122: e6 40        and  $40
8124: 28 20        jr   z,$8146
8126: 2a 05 c2     ld   hl,($C205)
8129: 11 a2 f5     ld   de,$F5A2
812c: 19           add  hl,de
812d: 11 60 c1     ld   de,$C160
8130: 1a           ld   a,(de)
8131: 77           ld   (hl),a
8132: 1c           inc  e
8133: 09           add  hl,bc
8134: 1a           ld   a,(de)
8135: 77           ld   (hl),a
8136: 1c           inc  e
8137: 09           add  hl,bc
8138: 1a           ld   a,(de)
8139: 77           ld   (hl),a
813a: 1c           inc  e
813b: 09           add  hl,bc
813c: 1a           ld   a,(de)
813d: 77           ld   (hl),a
813e: 1c           inc  e
813f: 09           add  hl,bc
8140: 1a           ld   a,(de)
8141: 77           ld   (hl),a
8142: 1c           inc  e
8143: 09           add  hl,bc
8144: 1a           ld   a,(de)
8145: 77           ld   (hl),a
8146: 3a 42 c1     ld   a,($C142)
8149: b7           or   a
814a: 28 31        jr   z,$817D
814c: 2a 43 c1     ld   hl,($C143)
814f: 3a 45 c1     ld   a,($C145)
8152: 77           ld   (hl),a
8153: 11 40 00     ld   de,$0040
8156: 19           add  hl,de
8157: 3a 46 c1     ld   a,($C146)
815a: 77           ld   (hl),a
815b: 19           add  hl,de
815c: 3a 47 c1     ld   a,($C147)
815f: 77           ld   (hl),a
8160: 01 45 f4     ld   bc,$F445
8163: 2a 05 c2     ld   hl,($C205)
8166: 09           add  hl,bc
8167: 3a 48 c1     ld   a,($C148)
816a: 77           ld   (hl),a
816b: 2b           dec  hl
816c: 3a 49 c1     ld   a,($C149)
816f: 77           ld   (hl),a
8170: 11 c1 ff     ld   de,$FFC1
8173: 19           add  hl,de
8174: 3a 4a c1     ld   a,($C14A)
8177: 77           ld   (hl),a
8178: 2b           dec  hl
8179: 3a 4b c1     ld   a,($C14B)
817c: 77           ld   (hl),a
817d: 21 24 c1     ld   hl,$C124
8180: 7e           ld   a,(hl)
8181: 23           inc  hl
8182: be           cp   (hl)
8183: 28 2c        jr   z,$81B1
8185: 34           inc  (hl)
8186: 2a 26 c1     ld   hl,($C126)
8189: 3e 18        ld   a,$18
818b: 36 52        ld   (hl),$52
818d: cb dc        set  3,h
818f: 77           ld   (hl),a
8190: cb 9c        res  3,h
8192: 23           inc  hl
8193: 36 50        ld   (hl),$50
8195: cb dc        set  3,h
8197: 77           ld   (hl),a
8198: cb 9c        res  3,h
819a: 11 3f 00     ld   de,$003F
819d: 19           add  hl,de
819e: 36 53        ld   (hl),$53
81a0: cb dc        set  3,h
81a2: 77           ld   (hl),a
81a3: cb 9c        res  3,h
81a5: 23           inc  hl
81a6: 36 51        ld   (hl),$51
81a8: cb dc        set  3,h
81aa: 77           ld   (hl),a
81ab: cb 9c        res  3,h
81ad: 19           add  hl,de
81ae: 22 26 c1     ld   ($C126),hl
81b1: 21 4a c2     ld   hl,$C24A
81b4: 7e           ld   a,(hl)
81b5: fe 03        cp   $03
81b7: 20 2e        jr   nz,$81E7
81b9: 36 01        ld   (hl),$01
81bb: 2a 05 c2     ld   hl,($C205)
81be: 11 81 f6     ld   de,$F681
81c1: 19           add  hl,de
81c2: 0e 98        ld   c,$98
81c4: 36 6e        ld   (hl),$6E
81c6: cb dc        set  3,h
81c8: 71           ld   (hl),c
81c9: 23           inc  hl
81ca: 71           ld   (hl),c
81cb: cb 9c        res  3,h
81cd: 36 6c        ld   (hl),$6C
81cf: 11 3f 00     ld   de,$003F
81d2: 19           add  hl,de
81d3: 36 6f        ld   (hl),$6F
81d5: cb dc        set  3,h
81d7: 71           ld   (hl),c
81d8: 23           inc  hl
81d9: 71           ld   (hl),c
81da: cb 9c        res  3,h
81dc: 36 6d        ld   (hl),$6D
81de: 19           add  hl,de
81df: 3a 30 c2     ld   a,($C230)
81e2: 77           ld   (hl),a
81e3: cb dc        set  3,h
81e5: 36 64        ld   (hl),$64
81e7: 3a 4b c2     ld   a,($C24B)
81ea: b7           or   a
81eb: 28 0c        jr   z,$81F9
81ed: 3a 4c c2     ld   a,($C24C)
81f0: 21 0b f1     ld   hl,$F10B
81f3: 01 06 16     ld   bc,$1606
81f6: cd a1 05     call $05A1
81f9: 11 4c c1     ld   de,$C14C
81fc: 1a           ld   a,(de)
81fd: b7           or   a
81fe: 28 1b        jr   z,$821B
8200: 47           ld   b,a
8201: 21 00 c8     ld   hl,$C800
8204: 7e           ld   a,(hl)
8205: 3c           inc  a
8206: 20 13        jr   nz,$821B
8208: 70           ld   (hl),b
8209: 21 4d c1     ld   hl,$C14D
820c: ed a0        ldi
820e: ed a0        ldi
8210: ed a0        ldi
8212: ed a0        ldi
8214: ed a0        ldi
8216: ed a0        ldi
8218: ed a0        ldi
821a: 12           ld   (de),a
821b: 3e 01        ld   a,$01
821d: 32 d5 c0     ld   ($C0D5),a
8220: 2a d6 c0     ld   hl,($C0D6)
8223: 23           inc  hl
8224: 22 d6 c0     ld   ($C0D6),hl
8227: 21 06 c8     ld   hl,$C806
822a: 7e           ld   a,(hl)
822b: 36 ff        ld   (hl),$FF
822d: b7           or   a
822e: ca 38 02     jp   z,$0238
8231: 3a df c1     ld   a,($C1DF)
8234: b7           or   a
8235: ca 00 00     jp   z,$0000
8238: db 00        in   a,($00)
823a: 0f           rrca
823b: 38 fb        jr   c,$8238
823d: f1           pop  af
823e: fb           ei
823f: c9           ret
8240: 31 00 c8     ld   sp,$C800
8243: cd cd 07     call $07CD
8246: cd 31 05     call $0531
8249: cd 9d 10     call $109D
824c: cd f3 0d     call $0DF3
824f: cd 01 0e     call $0E01
8252: 3a 3c c0     ld   a,($C03C)
8255: 87           add  a,a
8256: 87           add  a,a
8257: 5f           ld   e,a
8258: 21 41 c0     ld   hl,$C041
825b: 85           add  a,l
825c: 6f           ld   l,a
825d: 7e           ld   a,(hl)
825e: 07           rlca
825f: 30 23        jr   nc,$8284
8261: e5           push hl
8262: 7b           ld   a,e
8263: 11 3d c0     ld   de,$C03D
8266: ed a0        ldi
8268: ed a0        ldi
826a: ed a0        ldi
826c: ed a0        ldi
826e: 21 00 03     ld   hl,$0300
8271: 85           add  a,l
8272: 6f           ld   l,a
8273: 11 78 02     ld   de,$0278
8276: d5           push de
8277: e9           jp   (hl)
8278: d1           pop  de
8279: 21 3d c0     ld   hl,$C03D
827c: ed a0        ldi
827e: ed a0        ldi
8280: ed a0        ldi
8282: ed a0        ldi
8284: 21 3c c0     ld   hl,$C03C
8287: 34           inc  (hl)
8288: 7e           ld   a,(hl)
8289: fe 25        cp   $25
828b: c2 55 02     jp   nz,$0255
828e: cd 2d 0a     call $0A2D
8291: af           xor  a
8292: 32 3c c0     ld   ($C03C),a
8295: cd e0 17     call $17E0
8298: 3a 1b c2     ld   a,($C21B)
829b: e6 04        and  $04
829d: 28 14        jr   z,$82B3
829f: 3a 2b c2     ld   a,($C22B)
82a2: 4f           ld   c,a
82a3: 3a d6 c0     ld   a,($C0D6)
82a6: e6 3f        and  $3F
82a8: 28 05        jr   z,$82AF
82aa: ee 20        xor  $20
82ac: 20 05        jr   nz,$82B3
82ae: 0c           inc  c
82af: 79           ld   a,c
82b0: cd 5e 06     call $065E
82b3: 3e 01        ld   a,$01
82b5: cd e4 04     call $04E4
82b8: c3 52 02     jp   $0252
82bb: 01 01 01     ld   bc,$0101
82be: 02           ld   (bc),a
82bf: ff           rst  $38
82c0: 08           ex   af,af'
82c1: ff           rst  $38
82c2: ff           rst  $38
82c3: ff           rst  $38
82c4: ff           rst  $38
82c5: ff           rst  $38
82c6: ff           rst  $38
82c7: ff           rst  $38
82c8: 04           inc  b
82c9: ff           rst  $38
82ca: ff           rst  $38
82cb: ff           rst  $38
82cc: 04           inc  b
82cd: ff           rst  $38
82ce: ff           rst  $38
82cf: ff           rst  $38
82d0: 02           ld   (bc),a
82d1: ff           rst  $38
82d2: 01 04 ff     ld   bc,$FF04
82d5: ff           rst  $38
82d6: ff           rst  $38
82d7: 08           ex   af,af'
82d8: ff           rst  $38
82d9: ff           rst  $38
82da: ff           rst  $38
82db: ff           rst  $38
82dc: ff           rst  $38
82dd: ff           rst  $38
82de: ff           rst  $38
82df: 01 ff ff     ld   bc,$FFFF
82e2: ff           rst  $38
82e3: ff           rst  $38
82e4: ff           rst  $38
82e5: ff           rst  $38
82e6: ff           rst  $38
82e7: ff           rst  $38
82e8: ff           rst  $38
82e9: ff           rst  $38
82ea: ff           rst  $38
82eb: ff           rst  $38
82ec: ff           rst  $38
82ed: ff           rst  $38
82ee: ff           rst  $38
82ef: ff           rst  $38
82f0: ff           rst  $38
82f1: ff           rst  $38
82f2: ff           rst  $38
82f3: ff           rst  $38
82f4: ff           rst  $38
82f5: ff           rst  $38
82f6: ff           rst  $38
82f7: ff           rst  $38
82f8: ff           rst  $38
82f9: ff           rst  $38
82fa: ff           rst  $38
82fb: ff           rst  $38
82fc: ff           rst  $38
82fd: ff           rst  $38
82fe: ff           rst  $38
82ff: ff           rst  $38
8300: c3 17 11     jp   $1117
8303: 00           nop
8304: c3 c8 15     jp   $15C8
8307: 00           nop
8308: c3 04 1a     jp   $1A04
830b: 00           nop
830c: c3 56 27     jp   $2756
830f: 00           nop
8310: c3 56 27     jp   $2756
8313: 00           nop
8314: c3 4c 29     jp   $294C
8317: 00           nop
8318: c3 4c 29     jp   $294C
831b: 00           nop
831c: c3 4c 29     jp   $294C
831f: 00           nop
8320: c3 4c 29     jp   $294C
8323: 00           nop
8324: c3 4c 29     jp   $294C
8327: 00           nop
8328: c3 4c 29     jp   $294C
832b: 00           nop
832c: c3 4c 29     jp   $294C
832f: 00           nop
8330: c3 4c 29     jp   $294C
8333: 00           nop
8334: c3 de 2b     jp   $2BDE
8337: 00           nop
8338: c3 de 2b     jp   $2BDE
833b: 00           nop
833c: c3 de 2b     jp   $2BDE
833f: 00           nop
8340: c3 de 2b     jp   $2BDE
8343: 00           nop
8344: c3 91 2d     jp   $2D91
8347: 00           nop
8348: c3 91 2d     jp   $2D91
834b: 00           nop
834c: c3 91 2d     jp   $2D91
834f: 00           nop
8350: c3 91 2d     jp   $2D91
8353: 00           nop
8354: c3 52 2f     jp   $2F52
8357: 00           nop
8358: c3 52 2f     jp   $2F52
835b: 00           nop
835c: c3 40 32     jp   $3240
835f: 00           nop
8360: c3 25 3d     jp   $3D25
8363: 00           nop
8364: c3 25 3d     jp   $3D25
8367: 00           nop
8368: c3 25 3d     jp   $3D25
836b: 00           nop
836c: c3 25 3d     jp   $3D25
836f: 00           nop
8370: c3 1d 3f     jp   $3F1D
8373: 00           nop
8374: c3 1d 3f     jp   $3F1D
8377: 00           nop
8378: c3 1d 3f     jp   $3F1D
837b: 00           nop
837c: c3 1d 3f     jp   $3F1D
837f: 00           nop
8380: c3 1d 3f     jp   $3F1D
8383: 00           nop
8384: c3 1d 3f     jp   $3F1D
8387: 00           nop
8388: c3 1d 3f     jp   $3F1D
838b: 00           nop
838c: c3 1d 3f     jp   $3F1D
838f: 00           nop
8390: c3 52 0c     jp   $0C52
8393: 21 a5 c7     ld   hl,$C7A5
8396: 7b           ld   a,e
8397: 86           add  a,(hl)
8398: 27           daa
8399: 77           ld   (hl),a
839a: 23           inc  hl
839b: 7a           ld   a,d
839c: 8e           adc  a,(hl)
839d: 27           daa
839e: 77           ld   (hl),a
839f: c9           ret
83a0: dd 4e 01     ld   c,(ix+$01)
83a3: dd 46 02     ld   b,(ix+$02)
83a6: 2a f7 c1     ld   hl,($C1F7)
83a9: 09           add  hl,bc
83aa: 29           add  hl,hl
83ab: 5c           ld   e,h
83ac: 16 00        ld   d,$00
83ae: cb 12        rl   d
83b0: dd 4e 04     ld   c,(ix+$04)
83b3: dd 46 05     ld   b,(ix+$05)
83b6: 2a ff c1     ld   hl,($C1FF)
83b9: 09           add  hl,bc
83ba: 29           add  hl,hl
83bb: 7c           ld   a,h
83bc: 01 00 e0     ld   bc,$E000
83bf: 61           ld   h,c
83c0: dd 6e 0f     ld   l,(ix+$0f)
83c3: 29           add  hl,hl
83c4: 29           add  hl,hl
83c5: 09           add  hl,bc
83c6: 47           ld   b,a
83c7: dd 4e 00     ld   c,(ix+$00)
83ca: 71           ld   (hl),c
83cb: 23           inc  hl
83cc: 73           ld   (hl),e
83cd: dd 7e 03     ld   a,(ix+$03)
83d0: b2           or   d
83d1: 23           inc  hl
83d2: 77           ld   (hl),a
83d3: 23           inc  hl
83d4: 70           ld   (hl),b
83d5: 0c           inc  c
83d6: 23           inc  hl
83d7: 71           ld   (hl),c
83d8: 23           inc  hl
83d9: 73           ld   (hl),e
83da: 23           inc  hl
83db: 77           ld   (hl),a
83dc: 78           ld   a,b
83dd: c6 10        add  a,$10
83df: 23           inc  hl
83e0: 77           ld   (hl),a
83e1: 0c           inc  c
83e2: 23           inc  hl
83e3: 71           ld   (hl),c
83e4: 7b           ld   a,e
83e5: d6 10        sub  $10
83e7: 5f           ld   e,a
83e8: 30 01        jr   nc,$83EB
83ea: 15           dec  d
83eb: 23           inc  hl
83ec: 73           ld   (hl),e
83ed: dd 7e 03     ld   a,(ix+$03)
83f0: b2           or   d
83f1: 23           inc  hl
83f2: 77           ld   (hl),a
83f3: 23           inc  hl
83f4: 70           ld   (hl),b
83f5: 0c           inc  c
83f6: 23           inc  hl
83f7: 71           ld   (hl),c
83f8: 23           inc  hl
83f9: 73           ld   (hl),e
83fa: 23           inc  hl
83fb: 77           ld   (hl),a
83fc: 78           ld   a,b
83fd: c6 10        add  a,$10
83ff: 23           inc  hl
8400: 77           ld   (hl),a
8401: c9           ret
8402: 11 00 e0     ld   de,$E000
8405: 63           ld   h,e
8406: dd 6e 0f     ld   l,(ix+$0f)
8409: 29           add  hl,hl
840a: 29           add  hl,hl
840b: 19           add  hl,de
840c: eb           ex   de,hl
840d: dd e5        push ix
840f: e1           pop  hl
8410: ed a0        ldi
8412: 4e           ld   c,(hl)
8413: 23           inc  hl
8414: 46           ld   b,(hl)
8415: e5           push hl
8416: 2a f5 c1     ld   hl,($C1F5)
8419: 09           add  hl,bc
841a: 29           add  hl,hl
841b: 7c           ld   a,h
841c: 12           ld   (de),a
841d: e1           pop  hl
841e: 23           inc  hl
841f: 7e           ld   a,(hl)
8420: ce 00        adc  a,$00
8422: 13           inc  de
8423: 12           ld   (de),a
8424: 23           inc  hl
8425: 4e           ld   c,(hl)
8426: 23           inc  hl
8427: 46           ld   b,(hl)
8428: 2a fb c1     ld   hl,($C1FB)
842b: 09           add  hl,bc
842c: 29           add  hl,hl
842d: 7c           ld   a,h
842e: 13           inc  de
842f: 12           ld   (de),a
8430: c9           ret
8431: 01 00 e0     ld   bc,$E000
8434: 61           ld   h,c
8435: dd 6e 0f     ld   l,(ix+$0f)
8438: 29           add  hl,hl
8439: 29           add  hl,hl
843a: 09           add  hl,bc
843b: ed 4b 01 c2  ld   bc,($C201)
843f: 11 80 01     ld   de,$0180
8442: 70           ld   (hl),b
8443: 23           inc  hl
8444: 73           ld   (hl),e
8445: 23           inc  hl
8446: 72           ld   (hl),d
8447: 23           inc  hl
8448: 71           ld   (hl),c
8449: 23           inc  hl
844a: 70           ld   (hl),b
844b: 23           inc  hl
844c: 73           ld   (hl),e
844d: 23           inc  hl
844e: 72           ld   (hl),d
844f: 23           inc  hl
8450: 71           ld   (hl),c
8451: 23           inc  hl
8452: 70           ld   (hl),b
8453: 23           inc  hl
8454: 73           ld   (hl),e
8455: 23           inc  hl
8456: 72           ld   (hl),d
8457: 23           inc  hl
8458: 71           ld   (hl),c
8459: 23           inc  hl
845a: 70           ld   (hl),b
845b: 23           inc  hl
845c: 73           ld   (hl),e
845d: 23           inc  hl
845e: 72           ld   (hl),d
845f: 23           inc  hl
8460: 71           ld   (hl),c
8461: c9           ret
8462: 11 00 e0     ld   de,$E000
8465: 63           ld   h,e
8466: dd 6e 0f     ld   l,(ix+$0f)
8469: 29           add  hl,hl
846a: 29           add  hl,hl
846b: 19           add  hl,de
846c: ed 5b 01 c2  ld   de,($C201)
8470: 72           ld   (hl),d
8471: 23           inc  hl
8472: 36 80        ld   (hl),$80
8474: 23           inc  hl
8475: 36 01        ld   (hl),$01
8477: 23           inc  hl
8478: 73           ld   (hl),e
8479: c9           ret
847a: 11 00 e0     ld   de,$E000
847d: 63           ld   h,e
847e: 6f           ld   l,a
847f: 29           add  hl,hl
8480: 29           add  hl,hl
8481: 19           add  hl,de
8482: ed 5b 01 c2  ld   de,($C201)
8486: 72           ld   (hl),d
8487: 23           inc  hl
8488: 36 80        ld   (hl),$80
848a: 23           inc  hl
848b: 36 01        ld   (hl),$01
848d: 23           inc  hl
848e: 73           ld   (hl),e
848f: 00           nop
8490: c9           ret
8491: 3e 01        ld   a,$01
8493: cd e4 04     call $04E4
8496: af           xor  a
8497: cd 7a 04     call $047A
849a: 21 00 e0     ld   hl,$E000
849d: 11 04 e0     ld   de,$E004
84a0: 01 fc 07     ld   bc,$07FC
84a3: ed b0        ldir
84a5: c9           ret
84a6: 01 00 00     ld   bc,$0000
84a9: c5           push bc
84aa: 4f           ld   c,a
84ab: 21 bb 02     ld   hl,$02BB
84ae: 85           add  a,l
84af: 6f           ld   l,a
84b0: 46           ld   b,(hl)
84b1: 79           ld   a,c
84b2: 87           add  a,a
84b3: 87           add  a,a
84b4: 21 41 c0     ld   hl,$C041
84b7: 85           add  a,l
84b8: 6f           ld   l,a
84b9: 7e           ld   a,(hl)
84ba: 07           rlca
84bb: 30 05        jr   nc,$84C2
84bd: 0c           inc  c
84be: 10 f1        djnz $84B1
84c0: c1           pop  bc
84c1: c9           ret
84c2: 79           ld   a,c
84c3: f6 80        or   $80
84c5: 77           ld   (hl),a
84c6: 23           inc  hl
84c7: 36 00        ld   (hl),$00
84c9: c1           pop  bc
84ca: 23           inc  hl
84cb: 71           ld   (hl),c
84cc: 23           inc  hl
84cd: 70           ld   (hl),b
84ce: c9           ret
84cf: e6 7f        and  $7F
84d1: 21 3c c0     ld   hl,$C03C
84d4: be           cp   (hl)
84d5: 23           inc  hl
84d6: 28 09        jr   z,$84E1
84d8: 5f           ld   e,a
84d9: 87           add  a,a
84da: 87           add  a,a
84db: 21 41 c0     ld   hl,$C041
84de: 85           add  a,l
84df: 6f           ld   l,a
84e0: 7b           ld   a,e
84e1: 36 00        ld   (hl),$00
84e3: c9           ret
84e4: f5           push af
84e5: d3 07        out  ($07),a
84e7: 3a d5 c0     ld   a,($C0D5)
84ea: 3d           dec  a
84eb: 20 fa        jr   nz,$84E7
84ed: 32 d5 c0     ld   ($C0D5),a
84f0: f1           pop  af
84f1: 3d           dec  a
84f2: 20 f0        jr   nz,$84E4
84f4: c9           ret
84f5: 3a 1b c2     ld   a,($C21B)
84f8: 07           rlca
84f9: d8           ret  c
84fa: 3a 2a c2     ld   a,($C22A)
84fd: fe 0d        cp   $0D
84ff: 38 02        jr   c,$8503
8501: 3e 0c        ld   a,$0C
8503: 6f           ld   l,a
8504: 26 00        ld   h,$00
8506: 22 24 c1     ld   ($C124),hl
8509: 11 01 f0     ld   de,$F001
850c: 2a 05 c2     ld   hl,($C205)
850f: 19           add  hl,de
8510: 22 26 c1     ld   ($C126),hl
8513: 3e 03        ld   a,$03
8515: 32 4a c2     ld   ($C24A),a
8518: c9           ret
8519: 06 12        ld   b,$12
851b: 21 1f c2     ld   hl,$C21F
851e: 11 31 c2     ld   de,$C231
8521: 4e           ld   c,(hl)
8522: 1a           ld   a,(de)
8523: 77           ld   (hl),a
8524: 79           ld   a,c
8525: 12           ld   (de),a
8526: 23           inc  hl
8527: 13           inc  de
8528: 10 f7        djnz $8521
852a: c9           ret
852b: cd 2b 00     call $002B
852e: d3 04        out  ($04),a
8530: c9           ret
8531: cd 2b 00     call $002B
8534: d3 05        out  ($05),a
8536: c9           ret
8537: 3a 1b c2     ld   a,($C21B)
853a: 07           rlca
853b: 38 47        jr   c,$8584
853d: cd 54 0e     call $0E54
8540: 3a 09 c8     ld   a,($C809)
8543: e6 10        and  $10
8545: 21 07 c8     ld   hl,$C807
8548: 20 50        jr   nz,$859A
854a: 3a 1d c2     ld   a,($C21D)
854d: e6 40        and  $40
854f: 28 03        jr   z,$8554
8551: 21 08 c8     ld   hl,$C808
8554: 46           ld   b,(hl)
8555: af           xor  a
8556: cb 40        bit  0,b
8558: ca 5d 05     jp   z,$055D
855b: f6 10        or   $10
855d: cb 48        bit  1,b
855f: ca 64 05     jp   z,$0564
8562: f6 20        or   $20
8564: cb 60        bit  4,b
8566: ca 6b 05     jp   z,$056B
8569: f6 01        or   $01
856b: cb 68        bit  5,b
856d: ca 72 05     jp   z,$0572
8570: f6 04        or   $04
8572: cb 70        bit  6,b
8574: ca 79 05     jp   z,$0579
8577: f6 02        or   $02
8579: cb 78        bit  7,b
857b: ca 80 05     jp   z,$0580
857e: f6 08        or   $08
8580: 32 43 c2     ld   ($C243),a
8583: c9           ret
8584: 2a d8 c0     ld   hl,($C0D8)
8587: 11 da c0     ld   de,$C0DA
858a: 1a           ld   a,(de)
858b: b7           or   a
858c: 20 06        jr   nz,$8594
858e: 23           inc  hl
858f: 7e           ld   a,(hl)
8590: 23           inc  hl
8591: 22 d8 c0     ld   ($C0D8),hl
8594: 3d           dec  a
8595: 12           ld   (de),a
8596: 7e           ld   a,(hl)
8597: c3 80 05     jp   $0580
859a: 7e           ld   a,(hl)
859b: 23           inc  hl
859c: b6           or   (hl)
859d: 47           ld   b,a
859e: c3 55 05     jp   $0555
85a1: ed 5b 05 c2  ld   de,($C205)
85a5: 19           add  hl,de
85a6: c5           push bc
85a7: e5           push hl
85a8: 77           ld   (hl),a
85a9: 23           inc  hl
85aa: 0d           dec  c
85ab: 20 fb        jr   nz,$85A8
85ad: e1           pop  hl
85ae: 01 40 00     ld   bc,$0040
85b1: 09           add  hl,bc
85b2: c1           pop  bc
85b3: 10 f1        djnz $85A6
85b5: c9           ret
85b6: 21 00 d0     ld   hl,$D000
85b9: 11 c0 d7     ld   de,$D7C0
85bc: 06 10        ld   b,$10
85be: c5           push bc
85bf: cd 06 06     call $0606
85c2: 01 40 00     ld   bc,$0040
85c5: 09           add  hl,bc
85c6: eb           ex   de,hl
85c7: 01 c0 ff     ld   bc,$FFC0
85ca: 09           add  hl,bc
85cb: eb           ex   de,hl
85cc: c1           pop  bc
85cd: 10 ef        djnz $85BE
85cf: 21 01 f0     ld   hl,$F001
85d2: 06 08        ld   b,$08
85d4: 3e 60        ld   a,$60
85d6: 08           ex   af,af'
85d7: 3e 2d        ld   a,$2D
85d9: c5           push bc
85da: e5           push hl
85db: 01 21 04     ld   bc,$0421
85de: cd 2b 00     call $002B
85e1: cd 14 06     call $0614
85e4: e1           pop  hl
85e5: 01 00 01     ld   bc,$0100
85e8: 09           add  hl,bc
85e9: c1           pop  bc
85ea: 10 ed        djnz $85D9
85ec: 21 00 00     ld   hl,$0000
85ef: 22 32 c1     ld   ($C132),hl
85f2: 3a 04 c2     ld   a,($C204)
85f5: 32 34 c1     ld   ($C134),a
85f8: 21 a7 c7     ld   hl,$C7A7
85fb: 11 a8 c7     ld   de,$C7A8
85fe: 01 05 00     ld   bc,$0005
8601: 36 00        ld   (hl),$00
8603: ed b0        ldir
8605: c9           ret
8606: 3e 08        ld   a,$08
8608: 08           ex   af,af'
8609: 3e 00        ld   a,$00
860b: 01 40 01     ld   bc,$0140
860e: cd 2b 00     call $002B
8611: cd 14 06     call $0614
8614: d5           push de
8615: e5           push hl
8616: c5           push bc
8617: cd a6 05     call $05A6
861a: 08           ex   af,af'
861b: c1           pop  bc
861c: e1           pop  hl
861d: e5           push hl
861e: cb dc        set  3,h
8620: c5           push bc
8621: cd a6 05     call $05A6
8624: 08           ex   af,af'
8625: c1           pop  bc
8626: d1           pop  de
8627: e1           pop  hl
8628: c9           ret
8629: 3e 60        ld   a,$60
862b: 21 15 f0     ld   hl,$F015
862e: 01 0a 10     ld   bc,$100A
8631: cd 2b 00     call $002B
8634: cd a6 05     call $05A6
8637: 21 15 f4     ld   hl,$F415
863a: 01 0a 10     ld   bc,$100A
863d: cd 2b 00     call $002B
8640: c3 a6 05     jp   $05A6
8643: 21 01 f0     ld   hl,$F001
8646: 06 04        ld   b,$04
8648: 3e 60        ld   a,$60
864a: c5           push bc
864b: e5           push hl
864c: 01 23 08     ld   bc,$0823
864f: cd 2b 00     call $002B
8652: cd a6 05     call $05A6
8655: e1           pop  hl
8656: 01 00 02     ld   bc,$0200
8659: 09           add  hl,bc
865a: c1           pop  bc
865b: 10 ed        djnz $864A
865d: c9           ret
865e: 4f           ld   c,a
865f: 21 a7 c7     ld   hl,$C7A7
8662: 06 06        ld   b,$06
8664: 7e           ld   a,(hl)
8665: b7           or   a
8666: 28 04        jr   z,$866C
8668: 23           inc  hl
8669: 10 f9        djnz $8664
866b: c9           ret
866c: 71           ld   (hl),c
866d: c9           ret
866e: 3e 10        ld   a,$10
8670: cd 5e 06     call $065E
8673: cd 2b 00     call $002B
8676: 2a 05 c2     ld   hl,($C205)
8679: 11 42 f4     ld   de,$F442
867c: 19           add  hl,de
867d: 3a 03 c8     ld   a,($C803)
8680: 06 00        ld   b,$00
8682: 04           inc  b
8683: d6 0a        sub  $0A
8685: 30 fb        jr   nc,$8682
8687: 05           dec  b
8688: 20 02        jr   nz,$868C
868a: 06 2d        ld   b,$2D
868c: 70           ld   (hl),b
868d: cb dc        set  3,h
868f: 36 64        ld   (hl),$64
8691: 11 40 00     ld   de,$0040
8694: 19           add  hl,de
8695: 36 64        ld   (hl),$64
8697: cb 9c        res  3,h
8699: c6 0a        add  a,$0A
869b: 77           ld   (hl),a
869c: c9           ret
869d: 01 40 00     ld   bc,$0040
86a0: 1a           ld   a,(de)
86a1: 77           ld   (hl),a
86a2: 1c           inc  e
86a3: 09           add  hl,bc
86a4: 1a           ld   a,(de)
86a5: 77           ld   (hl),a
86a6: 1c           inc  e
86a7: 09           add  hl,bc
86a8: 1a           ld   a,(de)
86a9: 77           ld   (hl),a
86aa: 1c           inc  e
86ab: 09           add  hl,bc
86ac: 1a           ld   a,(de)
86ad: 77           ld   (hl),a
86ae: 1c           inc  e
86af: 09           add  hl,bc
86b0: 1a           ld   a,(de)
86b1: 77           ld   (hl),a
86b2: 1c           inc  e
86b3: 09           add  hl,bc
86b4: 1a           ld   a,(de)
86b5: 77           ld   (hl),a
86b6: 1c           inc  e
86b7: 09           add  hl,bc
86b8: 1a           ld   a,(de)
86b9: 77           ld   (hl),a
86ba: 1c           inc  e
86bb: 09           add  hl,bc
86bc: 1a           ld   a,(de)
86bd: 77           ld   (hl),a
86be: 1c           inc  e
86bf: 09           add  hl,bc
86c0: 1a           ld   a,(de)
86c1: 77           ld   (hl),a
86c2: 1c           inc  e
86c3: 09           add  hl,bc
86c4: 1a           ld   a,(de)
86c5: 77           ld   (hl),a
86c6: 1c           inc  e
86c7: 09           add  hl,bc
86c8: 1a           ld   a,(de)
86c9: 77           ld   (hl),a
86ca: 1c           inc  e
86cb: 09           add  hl,bc
86cc: 1a           ld   a,(de)
86cd: 77           ld   (hl),a
86ce: 1c           inc  e
86cf: 09           add  hl,bc
86d0: 1a           ld   a,(de)
86d1: 77           ld   (hl),a
86d2: 1c           inc  e
86d3: 09           add  hl,bc
86d4: 1a           ld   a,(de)
86d5: 77           ld   (hl),a
86d6: 1c           inc  e
86d7: 09           add  hl,bc
86d8: 1a           ld   a,(de)
86d9: 77           ld   (hl),a
86da: 1c           inc  e
86db: 09           add  hl,bc
86dc: 1a           ld   a,(de)
86dd: 77           ld   (hl),a
86de: 1c           inc  e
86df: 09           add  hl,bc
86e0: 1a           ld   a,(de)
86e1: 77           ld   (hl),a
86e2: 1c           inc  e
86e3: 09           add  hl,bc
86e4: 1a           ld   a,(de)
86e5: 77           ld   (hl),a
86e6: 1c           inc  e
86e7: 09           add  hl,bc
86e8: 1a           ld   a,(de)
86e9: 77           ld   (hl),a
86ea: 1c           inc  e
86eb: 09           add  hl,bc
86ec: 1a           ld   a,(de)
86ed: 77           ld   (hl),a
86ee: 1c           inc  e
86ef: 09           add  hl,bc
86f0: 1a           ld   a,(de)
86f1: 77           ld   (hl),a
86f2: 1c           inc  e
86f3: 09           add  hl,bc
86f4: 1a           ld   a,(de)
86f5: 77           ld   (hl),a
86f6: 1c           inc  e
86f7: 09           add  hl,bc
86f8: 1a           ld   a,(de)
86f9: 77           ld   (hl),a
86fa: 1c           inc  e
86fb: 09           add  hl,bc
86fc: 1a           ld   a,(de)
86fd: 77           ld   (hl),a
86fe: 1c           inc  e
86ff: 09           add  hl,bc
8700: 1a           ld   a,(de)
8701: 77           ld   (hl),a
8702: 1c           inc  e
8703: 09           add  hl,bc
8704: 1a           ld   a,(de)
8705: 77           ld   (hl),a
8706: 1c           inc  e
8707: 09           add  hl,bc
8708: 1a           ld   a,(de)
8709: 77           ld   (hl),a
870a: 1c           inc  e
870b: 09           add  hl,bc
870c: 1a           ld   a,(de)
870d: 77           ld   (hl),a
870e: 1c           inc  e
870f: 09           add  hl,bc
8710: 1a           ld   a,(de)
8711: 77           ld   (hl),a
8712: 1c           inc  e
8713: 09           add  hl,bc
8714: 1a           ld   a,(de)
8715: 77           ld   (hl),a
8716: 1c           inc  e
8717: c9           ret
8718: 3e 01        ld   a,$01
871a: 32 66 c1     ld   ($C166),a
871d: 11 67 c1     ld   de,$C167
8720: ed 4b 05 c2  ld   bc,($C205)
8724: c5           push bc
8725: 21 22 f8     ld   hl,$F822
8728: 09           add  hl,bc
8729: e5           push hl
872a: cd 2b 00     call $002B
872d: cd 45 07     call $0745
8730: e1           pop  hl
8731: cb 9c        res  3,h
8733: cd 45 07     call $0745
8736: c1           pop  bc
8737: 21 23 f8     ld   hl,$F823
873a: 09           add  hl,bc
873b: e5           push hl
873c: cd 2b 00     call $002B
873f: cd 45 07     call $0745
8742: e1           pop  hl
8743: cb 9c        res  3,h
8745: 01 40 00     ld   bc,$0040
8748: 3e 1e        ld   a,$1E
874a: 08           ex   af,af'
874b: 7e           ld   a,(hl)
874c: 12           ld   (de),a
874d: 13           inc  de
874e: 09           add  hl,bc
874f: 08           ex   af,af'
8750: 3d           dec  a
8751: 20 f7        jr   nz,$874A
8753: c9           ret
8754: af           xor  a
8755: 32 66 c1     ld   ($C166),a
8758: 11 67 c1     ld   de,$C167
875b: ed 4b 05 c2  ld   bc,($C205)
875f: c5           push bc
8760: 21 22 f8     ld   hl,$F822
8763: 09           add  hl,bc
8764: e5           push hl
8765: cd 2b 00     call $002B
8768: cd 80 07     call $0780
876b: e1           pop  hl
876c: cb 9c        res  3,h
876e: cd 80 07     call $0780
8771: c1           pop  bc
8772: 21 23 f8     ld   hl,$F823
8775: 09           add  hl,bc
8776: e5           push hl
8777: cd 2b 00     call $002B
877a: cd 80 07     call $0780
877d: e1           pop  hl
877e: cb 9c        res  3,h
8780: 01 40 00     ld   bc,$0040
8783: 3e 1e        ld   a,$1E
8785: 08           ex   af,af'
8786: 1a           ld   a,(de)
8787: 77           ld   (hl),a
8788: 13           inc  de
8789: 09           add  hl,bc
878a: 08           ex   af,af'
878b: 3d           dec  a
878c: 20 f7        jr   nz,$8785
878e: c9           ret
878f: 3e 60        ld   a,$60
8791: cd 2b 00     call $002B
8794: ed 5b 05 c2  ld   de,($C205)
8798: 19           add  hl,de
8799: 11 40 00     ld   de,$0040
879c: 77           ld   (hl),a
879d: 19           add  hl,de
879e: 10 fc        djnz $879C
87a0: c9           ret
87a1: 2a 05 c2     ld   hl,($C205)
87a4: 11 1d f1     ld   de,$F11D
87a7: 19           add  hl,de
87a8: 11 70 68     ld   de,$6870
87ab: cd ae 07     call $07AE
87ae: 01 16 04     ld   bc,$0416
87b1: cd 2b 00     call $002B
87b4: c5           push bc
87b5: e5           push hl
87b6: 73           ld   (hl),e
87b7: cb dc        set  3,h
87b9: 72           ld   (hl),d
87ba: cb 9c        res  3,h
87bc: 13           inc  de
87bd: 3e 40        ld   a,$40
87bf: 85           add  a,l
87c0: 6f           ld   l,a
87c1: 30 01        jr   nc,$87C4
87c3: 24           inc  h
87c4: 0d           dec  c
87c5: 20 ef        jr   nz,$87B6
87c7: e1           pop  hl
87c8: 2b           dec  hl
87c9: c1           pop  bc
87ca: 10 e8        djnz $87B4
87cc: c9           ret
87cd: 21 00 d0     ld   hl,$D000
87d0: 11 01 d0     ld   de,$D001
87d3: 01 ff 07     ld   bc,$07FF
87d6: 36 00        ld   (hl),$00
87d8: ed b0        ldir
87da: 21 00 d8     ld   hl,$D800
87dd: 11 01 d8     ld   de,$D801
87e0: 01 ff 07     ld   bc,$07FF
87e3: 36 08        ld   (hl),$08
87e5: ed b0        ldir
87e7: 21 00 f0     ld   hl,$F000
87ea: 11 01 f0     ld   de,$F001
87ed: 01 ff 07     ld   bc,$07FF
87f0: 36 2d        ld   (hl),$2D
87f2: ed b0        ldir
87f4: 21 00 f8     ld   hl,$F800
87f7: 11 01 f8     ld   de,$F801
87fa: 01 ff 07     ld   bc,$07FF
87fd: 36 60        ld   (hl),$60
87ff: ed b0        ldir
8801: 3e 60        ld   a,$60
8803: 21 00 f0     ld   hl,$F000
8806: 01 01 20     ld   bc,$2001
8809: cd a6 05     call $05A6
880c: 01 01 20     ld   bc,$2001
880f: 21 24 f0     ld   hl,$F024
8812: c3 a6 05     jp   $05A6
8815: 4f           ld   c,a
8816: 3a 09 c8     ld   a,($C809)
8819: e6 08        and  $08
881b: 20 07        jr   nz,$8824
881d: 79           ld   a,c
881e: e6 3f        and  $3F
8820: fe 11        cp   $11
8822: 28 05        jr   z,$8829
8824: 3a 1b c2     ld   a,($C21B)
8827: 07           rlca
8828: d8           ret  c
8829: 79           ld   a,c
882a: 21 4c c1     ld   hl,$C14C
882d: fe fe        cp   $FE
882f: 28 2f        jr   z,$8860
8831: 07           rlca
8832: 30 0e        jr   nc,$8842
8834: cb 3f        srl  a
8836: 06 08        ld   b,$08
8838: e5           push hl
8839: be           cp   (hl)
883a: 20 02        jr   nz,$883E
883c: 36 00        ld   (hl),$00
883e: 23           inc  hl
883f: 10 f8        djnz $8839
8841: e1           pop  hl
8842: 06 06        ld   b,$06
8844: fe 03        cp   $03
8846: 28 0d        jr   z,$8855
8848: fe 04        cp   $04
884a: 28 09        jr   z,$8855
884c: fe 01        cp   $01
884e: 28 04        jr   z,$8854
8850: fe 02        cp   $02
8852: 20 02        jr   nz,$8856
8854: 04           inc  b
8855: 04           inc  b
8856: 7e           ld   a,(hl)
8857: b7           or   a
8858: 20 02        jr   nz,$885C
885a: 71           ld   (hl),c
885b: c9           ret
885c: 23           inc  hl
885d: 10 f7        djnz $8856
885f: c9           ret
8860: 71           ld   (hl),c
8861: 23           inc  hl
8862: 36 00        ld   (hl),$00
8864: 21 00 00     ld   hl,$0000
8867: 22 4e c1     ld   ($C14E),hl
886a: 22 50 c1     ld   ($C150),hl
886d: 22 52 c1     ld   ($C152),hl
8870: c9           ret
8871: dd e5        push ix
8873: 3e 13        ld   a,$13
8875: cd 5e 06     call $065E
8878: 01 14 0a     ld   bc,$0A14
887b: 11 59 f2     ld   de,$F259
887e: 2a 05 c2     ld   hl,($C205)
8881: 19           add  hl,de
8882: eb           ex   de,hl
8883: 21 e0 c0     ld   hl,$C0E0
8886: dd 21 1a c1  ld   ix,$C11A
888a: fd 21 fc c0  ld   iy,$C0FC
888e: c5           push bc
888f: 79           ld   a,c
8890: d9           exx
8891: cd 5e 06     call $065E
8894: d9           exx
8895: 79           ld   a,c
8896: c6 0c        add  a,$0C
8898: d9           exx
8899: cd 5e 06     call $065E
889c: d9           exx
889d: d5           push de
889e: e5           push hl
889f: dd e5        push ix
88a1: fd e5        push iy
88a3: 3e 01        ld   a,$01
88a5: cd e4 04     call $04E4
88a8: fd e1        pop  iy
88aa: dd e1        pop  ix
88ac: e1           pop  hl
88ad: d1           pop  de
88ae: 0e 01        ld   c,$01
88b0: cd 2b 00     call $002B
88b3: cd 7f 11     call $117F
88b6: 01 06 00     ld   bc,$0006
88b9: 09           add  hl,bc
88ba: 01 80 01     ld   bc,$0180
88bd: eb           ex   de,hl
88be: 09           add  hl,bc
88bf: eb           ex   de,hl
88c0: dd 7e 00     ld   a,(ix+$00)
88c3: 06 03        ld   b,$03
88c5: 0e ff        ld   c,$FF
88c7: d6 0a        sub  $0A
88c9: 0c           inc  c
88ca: 30 fb        jr   nc,$88C7
88cc: c6 0a        add  a,$0A
88ce: 20 06        jr   nz,$88D6
88d0: 0d           dec  c
88d1: 0c           inc  c
88d2: 20 02        jr   nz,$88D6
88d4: 3e 2d        ld   a,$2D
88d6: cd 2b 00     call $002B
88d9: 12           ld   (de),a
88da: 79           ld   a,c
88db: e5           push hl
88dc: 21 c0 ff     ld   hl,$FFC0
88df: 19           add  hl,de
88e0: eb           ex   de,hl
88e1: e1           pop  hl
88e2: 10 e1        djnz $88C5
88e4: 01 c0 01     ld   bc,$01C0
88e7: eb           ex   de,hl
88e8: 09           add  hl,bc
88e9: dd 23        inc  ix
88eb: 06 03        ld   b,$03
88ed: cd 2b 00     call $002B
88f0: fd 7e 00     ld   a,(iy+$00)
88f3: 77           ld   (hl),a
88f4: fd 23        inc  iy
88f6: d5           push de
88f7: 11 40 00     ld   de,$0040
88fa: 19           add  hl,de
88fb: d1           pop  de
88fc: 10 f2        djnz $88F0
88fe: 01 3e fb     ld   bc,$FB3E
8901: 09           add  hl,bc
8902: eb           ex   de,hl
8903: c1           pop  bc
8904: 0c           inc  c
8905: 10 87        djnz $888E
8907: dd e1        pop  ix
8909: c9           ret
890a: 3a 3f c0     ld   a,($C03F)
890d: 07           rlca
890e: 30 09        jr   nc,$8919
8910: 3a 34 c1     ld   a,($C134)
8913: c6 07        add  a,$07
8915: 32 34 c1     ld   ($C134),a
8918: c9           ret
8919: 21 3f c0     ld   hl,$C03F
891c: cb fe        set  7,(hl)
891e: 21 16 d0     ld   hl,$D016
8921: 11 80 09     ld   de,$0980
8924: 06 08        ld   b,$08
8926: c5           push bc
8927: e5           push hl
8928: 1a           ld   a,(de)
8929: 13           inc  de
892a: 01 08 01     ld   bc,$0108
892d: cd 2b 00     call $002B
8930: cd a6 05     call $05A6
8933: e1           pop  hl
8934: cb dc        set  3,h
8936: 1a           ld   a,(de)
8937: 13           inc  de
8938: 01 08 01     ld   bc,$0108
893b: cd a6 05     call $05A6
893e: e5           push hl
893f: cb 9c        res  3,h
8941: 1a           ld   a,(de)
8942: 13           inc  de
8943: 01 08 01     ld   bc,$0108
8946: cd a6 05     call $05A6
8949: e1           pop  hl
894a: 1a           ld   a,(de)
894b: 13           inc  de
894c: 01 08 01     ld   bc,$0108
894f: cd a6 05     call $05A6
8952: e5           push hl
8953: cb 9c        res  3,h
8955: 1a           ld   a,(de)
8956: 13           inc  de
8957: 01 08 01     ld   bc,$0108
895a: cd a6 05     call $05A6
895d: e1           pop  hl
895e: 1a           ld   a,(de)
895f: 13           inc  de
8960: 01 08 01     ld   bc,$0108
8963: cd a6 05     call $05A6
8966: e5           push hl
8967: cb 9c        res  3,h
8969: 1a           ld   a,(de)
896a: 13           inc  de
896b: 01 08 01     ld   bc,$0108
896e: cd a6 05     call $05A6
8971: e1           pop  hl
8972: 1a           ld   a,(de)
8973: 13           inc  de
8974: 01 08 01     ld   bc,$0108
8977: cd a6 05     call $05A6
897a: cb 9c        res  3,h
897c: c1           pop  bc
897d: 10 a7        djnz $8926
897f: c9           ret
8980: 00           nop
8981: 08           ex   af,af'
8982: 08           ex   af,af'
8983: 18 05        jr   $898A
8985: 88           adc  a,b
8986: 07           rlca
8987: 18 05        jr   $898E
8989: f8           ret  m
898a: 06 18        ld   b,$18
898c: 04           inc  b
898d: f8           ret  m
898e: 05           dec  b
898f: 18 03        jr   $8994
8991: f8           ret  m
8992: 04           inc  b
8993: 78           ld   a,b
8994: 0d           dec  c
8995: 68           ld   l,b
8996: 03           inc  bc
8997: 18 02        jr   $899B
8999: 78           ld   a,b
899a: 02           ld   (bc),a
899b: 18 05        jr   $89A2
899d: 68           ld   l,b
899e: 01 18 01     ld   bc,$0118
89a1: 18 05        jr   $89A8
89a3: 68           ld   l,b
89a4: 02           ld   (bc),a
89a5: 18 02        jr   $89A9
89a7: 78           ld   a,b
89a8: 03           inc  bc
89a9: 18 0d        jr   $89B8
89ab: 68           ld   l,b
89ac: 04           inc  b
89ad: 78           ld   a,b
89ae: 03           inc  bc
89af: f8           ret  m
89b0: 05           dec  b
89b1: 18 04        jr   $89B7
89b3: f8           ret  m
89b4: 06 18        ld   b,$18
89b6: 05           dec  b
89b7: f8           ret  m
89b8: 07           rlca
89b9: 18 05        jr   $89C0
89bb: 88           adc  a,b
89bc: 08           ex   af,af'
89bd: 18 00        jr   $89BF
89bf: 08           ex   af,af'
89c0: 21 28 c1     ld   hl,$C128
89c3: 34           inc  (hl)
89c4: 21 09 0c     ld   hl,$0C09
89c7: 11 db c0     ld   de,$C0DB
89ca: 01 49 00     ld   bc,$0049
89cd: ed b0        ldir
89cf: cd 26 0b     call $0B26
89d2: cd 18 07     call $0718
89d5: cd 56 0b     call $0B56
89d8: cd 91 04     call $0491
89db: cd b6 05     call $05B6
89de: 3e 00        ld   a,$00
89e0: cd a6 04     call $04A6
89e3: 3a 03 c2     ld   a,($C203)
89e6: 4f           ld   c,a
89e7: ed 79        out  (c),a
89e9: cd 54 07     call $0754
89ec: 21 80 00     ld   hl,$0080
89ef: 22 1b c2     ld   ($C21B),hl
89f2: 3e 24        ld   a,$24
89f4: c3 a6 04     jp   $04A6
89f7: cb 5f        bit  3,a
89f9: 28 13        jr   z,$8A0E
89fb: 0e 0e        ld   c,$0E
89fd: 3a d6 c0     ld   a,($C0D6)
8a00: e6 3f        and  $3F
8a02: 28 06        jr   z,$8A0A
8a04: ee 20        xor  $20
8a06: 20 06        jr   nz,$8A0E
8a08: 0e 54        ld   c,$54
8a0a: 79           ld   a,c
8a0b: cd 5e 06     call $065E
8a0e: 3a 09 c8     ld   a,($C809)
8a11: e6 40        and  $40
8a13: c2 87 3a     jp   nz,$3A87
8a16: 3a 03 c8     ld   a,($C803)
8a19: b7           or   a
8a1a: 3a 1b c2     ld   a,($C21B)
8a1d: ca 3a 0a     jp   z,$0A3A
8a20: 3e 91        ld   a,$91
8a22: cd 15 08     call $0815
8a25: cd 0c 0b     call $0B0C
8a28: 21 00 03     ld   hl,$0300
8a2b: 18 c2        jr   $89EF
8a2d: 3a 28 c1     ld   a,($C128)
8a30: 0f           rrca
8a31: 30 8d        jr   nc,$89C0
8a33: 3a 1b c2     ld   a,($C21B)
8a36: cb 7f        bit  7,a
8a38: 20 bd        jr   nz,$89F7
8a3a: e6 61        and  $61
8a3c: c8           ret  z
8a3d: 0f           rrca
8a3e: 38 47        jr   c,$8A87
8a40: 3a 2b c2     ld   a,($C22B)
8a43: cd 5e 06     call $065E
8a46: 3e 01        ld   a,$01
8a48: cd e4 04     call $04E4
8a4b: 21 1b c2     ld   hl,$C21B
8a4e: cb 7e        bit  7,(hl)
8a50: f5           push af
8a51: c4 0c 0b     call nz,$0B0C
8a54: f1           pop  af
8a55: c2 ec 09     jp   nz,$09EC
8a58: cb 96        res  2,(hl)
8a5a: cb b6        res  6,(hl)
8a5c: ed 4b 2d c2  ld   bc,($C22D)
8a60: 21 29 c1     ld   hl,$C129
8a63: 71           ld   (hl),c
8a64: 3a 2a c2     ld   a,($C22A)
8a67: b7           or   a
8a68: f5           push af
8a69: c4 0c 0b     call nz,$0B0C
8a6c: f1           pop  af
8a6d: 20 31        jr   nz,$8AA0
8a6f: 21 1e c2     ld   hl,$C21E
8a72: cb c6        set  0,(hl)
8a74: 2b           dec  hl
8a75: 7e           ld   a,(hl)
8a76: b0           or   b
8a77: 77           ld   (hl),a
8a78: 3e 0e        ld   a,$0E
8a7a: cd 5e 06     call $065E
8a7d: 3e 14        ld   a,$14
8a7f: cd 15 08     call $0815
8a82: 3e 80        ld   a,$80
8a84: c3 e4 04     jp   $04E4
8a87: 21 1b c2     ld   hl,$C21B
8a8a: cb 86        res  0,(hl)
8a8c: 23           inc  hl
8a8d: 23           inc  hl
8a8e: 7e           ld   a,(hl)
8a8f: 23           inc  hl
8a90: cb 86        res  0,(hl)
8a92: e6 30        and  $30
8a94: fe 30        cp   $30
8a96: 20 08        jr   nz,$8AA0
8a98: 3e 00        ld   a,$00
8a9a: cd cf 04     call $04CF
8a9d: c3 d2 09     jp   $09D2
8aa0: cd b6 05     call $05B6
8aa3: 3a 29 c1     ld   a,($C129)
8aa6: 21 1d c2     ld   hl,$C21D
8aa9: a6           and  (hl)
8aaa: 20 31        jr   nz,$8ADD
8aac: 3a 09 c8     ld   a,($C809)
8aaf: e6 10        and  $10
8ab1: 20 20        jr   nz,$8AD3
8ab3: cd 18 07     call $0718
8ab6: 06 13        ld   b,$13
8ab8: 21 f5 c1     ld   hl,$C1F5
8abb: 11 08 c2     ld   de,$C208
8abe: cd 21 05     call $0521
8ac1: 3a 04 c2     ld   a,($C204)
8ac4: 32 34 c1     ld   ($C134),a
8ac7: 3a 03 c2     ld   a,($C203)
8aca: 4f           ld   c,a
8acb: ed 79        out  (c),a
8acd: cd 54 07     call $0754
8ad0: cd 91 04     call $0491
8ad3: 21 1d c2     ld   hl,$C21D
8ad6: 7e           ld   a,(hl)
8ad7: ee 40        xor  $40
8ad9: 77           ld   (hl),a
8ada: cd 19 05     call $0519
8add: 3a d6 c0     ld   a,($C0D6)
8ae0: 6f           ld   l,a
8ae1: 26 00        ld   h,$00
8ae3: 11 9c 0f     ld   de,$0F9C
8ae6: 19           add  hl,de
8ae7: 7e           ld   a,(hl)
8ae8: 23           inc  hl
8ae9: e5           push hl
8aea: 06 30        ld   b,$30
8aec: cd b7 10     call $10B7
8aef: 3e 01        ld   a,$01
8af1: cd e4 04     call $04E4
8af4: 3e 01        ld   a,$01
8af6: cd cc 10     call $10CC
8af9: e1           pop  hl
8afa: be           cp   (hl)
8afb: 20 09        jr   nz,$8B06
8afd: 1e 47        ld   e,$47
8aff: 16 00        ld   d,$00
8b01: 21 98 c1     ld   hl,$C198
8b04: 19           add  hl,de
8b05: 73           ld   (hl),e
8b06: 21 00 05     ld   hl,$0500
8b09: c3 ef 09     jp   $09EF
8b0c: 06 24        ld   b,$24
8b0e: 3e 01        ld   a,$01
8b10: cd cf 04     call $04CF
8b13: 3c           inc  a
8b14: 10 fa        djnz $8B10
8b16: 21 43 c2     ld   hl,$C243
8b19: 11 44 c2     ld   de,$C244
8b1c: 36 00        ld   (hl),$00
8b1e: 01 69 05     ld   bc,$0569
8b21: ed b0        ldir
8b23: c3 91 04     jp   $0491
8b26: cd 56 0b     call $0B56
8b29: 0e 00        ld   c,$00
8b2b: 21 e3 c0     ld   hl,$C0E3
8b2e: 11 54 c1     ld   de,$C154
8b31: cd 7f 11     call $117F
8b34: 21 dd c0     ld   hl,$C0DD
8b37: 11 5a c1     ld   de,$C15A
8b3a: cd 7f 11     call $117F
8b3d: 3e 01        ld   a,$01
8b3f: cd 5e 06     call $065E
8b42: 3e 03        ld   a,$03
8b44: cd 5e 06     call $065E
8b47: 3e 07        ld   a,$07
8b49: cd 5e 06     call $065E
8b4c: 3e 08        ld   a,$08
8b4e: cd 5e 06     call $065E
8b51: 3e 01        ld   a,$01
8b53: c3 e4 04     jp   $04E4
8b56: 3a 09 c8     ld   a,($C809)
8b59: e6 20        and  $20
8b5b: 21 80 06     ld   hl,$0680
8b5e: 11 80 08     ld   de,$0880
8b61: 28 01        jr   z,$8B64
8b63: eb           ex   de,hl
8b64: 22 f5 c1     ld   ($C1F5),hl
8b67: ed 53 08 c2  ld   ($C208),de
8b6b: 21 80 0a     ld   hl,$0A80
8b6e: 11 80 0c     ld   de,$0C80
8b71: 28 01        jr   z,$8B74
8b73: eb           ex   de,hl
8b74: 22 f7 c1     ld   ($C1F7),hl
8b77: ed 53 0a c2  ld   ($C20A),de
8b7b: 21 80 02     ld   hl,$0280
8b7e: 11 80 04     ld   de,$0480
8b81: 28 01        jr   z,$8B84
8b83: eb           ex   de,hl
8b84: 22 f9 c1     ld   ($C1F9),hl
8b87: ed 53 0c c2  ld   ($C20C),de
8b8b: 21 00 04     ld   hl,$0400
8b8e: 11 00 fc     ld   de,$FC00
8b91: 28 01        jr   z,$8B94
8b93: eb           ex   de,hl
8b94: 22 fb c1     ld   ($C1FB),hl
8b97: ed 53 0e c2  ld   ($C20E),de
8b9b: 21 00 08     ld   hl,$0800
8b9e: 11 00 00     ld   de,$0000
8ba1: 28 01        jr   z,$8BA4
8ba3: eb           ex   de,hl
8ba4: 22 fd c1     ld   ($C1FD),hl
8ba7: ed 53 10 c2  ld   ($C210),de
8bab: 21 00 00     ld   hl,$0000
8bae: 11 00 f8     ld   de,$F800
8bb1: 28 01        jr   z,$8BB4
8bb3: eb           ex   de,hl
8bb4: 22 ff c1     ld   ($C1FF),hl
8bb7: ed 53 12 c2  ld   ($C212),de
8bbb: 21 01 3f     ld   hl,$3F01
8bbe: 11 ef 3f     ld   de,$3FEF
8bc1: 28 01        jr   z,$8BC4
8bc3: eb           ex   de,hl
8bc4: 22 01 c2     ld   ($C201),hl
8bc7: ed 53 14 c2  ld   ($C214),de
8bcb: 3e 03        ld   a,$03
8bcd: 06 02        ld   b,$02
8bcf: 11 03 c2     ld   de,$C203
8bd2: 21 16 c2     ld   hl,$C216
8bd5: 28 01        jr   z,$8BD8
8bd7: eb           ex   de,hl
8bd8: 12           ld   (de),a
8bd9: 70           ld   (hl),b
8bda: 3e f1        ld   a,$F1
8bdc: 06 ff        ld   b,$FF
8bde: 11 04 c2     ld   de,$C204
8be1: 21 17 c2     ld   hl,$C217
8be4: 28 01        jr   z,$8BE7
8be6: eb           ex   de,hl
8be7: 12           ld   (de),a
8be8: 70           ld   (hl),b
8be9: 21 80 00     ld   hl,$0080
8bec: 11 00 00     ld   de,$0000
8bef: 28 01        jr   z,$8BF2
8bf1: eb           ex   de,hl
8bf2: 22 05 c2     ld   ($C205),hl
8bf5: ed 53 18 c2  ld   ($C218),de
8bf9: 3e ce        ld   a,$CE
8bfb: 06 cc        ld   b,$CC
8bfd: 11 07 c2     ld   de,$C207
8c00: 21 1a c2     ld   hl,$C21A
8c03: 28 01        jr   z,$8C06
8c05: eb           ex   de,hl
8c06: 12           ld   (de),a
8c07: 70           ld   (hl),b
8c08: c9           ret
8c09: 00           nop
8c0a: 20 00        jr   nz,$8C0C
8c0c: 00           nop
8c0d: 20 00        jr   nz,$8C0F
8c0f: 00           nop
8c10: 18 00        jr   $8C12
8c12: 00           nop
8c13: 16 00        ld   d,$00
8c15: 00           nop
8c16: 14           inc  d
8c17: 00           nop
8c18: 00           nop
8c19: 12           ld   (de),a
8c1a: 00           nop
8c1b: 00           nop
8c1c: 10 00        djnz $8C1E
8c1e: 00           nop
8c1f: 08           ex   af,af'
8c20: 00           nop
8c21: 00           nop
8c22: 06 00        ld   b,$00
8c24: 00           nop
8c25: 04           inc  b
8c26: 00           nop
8c27: 00           nop
8c28: 02           ld   (bc),a
8c29: 00           nop
8c2a: 1c           inc  e
8c2b: 11 12 17     ld   de,$1712
8c2e: 13           inc  de
8c2f: 1e 14        ld   e,$14
8c31: 1e 14        ld   e,$14
8c33: 1e 1c        ld   e,$1C
8c35: 11 12 17     ld   de,$1712
8c38: 13           inc  de
8c39: 1e 14        ld   e,$14
8c3b: 1e 1c        ld   e,$1C
8c3d: 0a           ld   a,(bc)
8c3e: 17           rla
8c3f: 0c           inc  c
8c40: 11 18 1e     ld   de,$1E18
8c43: 16 0e        ld   d,$0E
8c45: 1d           dec  e
8c46: 18 0a        jr   $8C52
8c48: 05           dec  b
8c49: 05           dec  b
8c4a: 05           dec  b
8c4b: 04           inc  b
8c4c: 04           inc  b
8c4d: 04           inc  b
8c4e: 03           inc  bc
8c4f: 03           inc  bc
8c50: 02           ld   (bc),a
8c51: 02           ld   (bc),a
8c52: 21 40 c0     ld   hl,$C040
8c55: 7e           ld   a,(hl)
8c56: b7           or   a
8c57: 28 02        jr   z,$8C5B
8c59: 35           dec  (hl)
8c5a: c9           ret
8c5b: 21 1c c2     ld   hl,$C21C
8c5e: 7e           ld   a,(hl)
8c5f: b7           or   a
8c60: 20 2e        jr   nz,$8C90
8c62: 34           inc  (hl)
8c63: 21 1d c2     ld   hl,$C21D
8c66: 11 1e c2     ld   de,$C21E
8c69: 01 25 00     ld   bc,$0025
8c6c: 36 00        ld   (hl),$00
8c6e: ed b0        ldir
8c70: cd b0 0d     call $0DB0
8c73: 32 2a c2     ld   ($C22A),a
8c76: 32 3c c2     ld   ($C23C),a
8c79: 3e 01        ld   a,$01
8c7b: 32 2b c2     ld   ($C22B),a
8c7e: 3e 04        ld   a,$04
8c80: 32 3d c2     ld   ($C23D),a
8c83: 21 10 20     ld   hl,$2010
8c86: 22 2d c2     ld   ($C22D),hl
8c89: 21 20 10     ld   hl,$1020
8c8c: 22 3f c2     ld   ($C23F),hl
8c8f: c9           ret
8c90: fe 01        cp   $01
8c92: 21 3f c0     ld   hl,$C03F
8c95: c2 18 0d     jp   nz,$0D18
8c98: cb 46        bit  0,(hl)
8c9a: 20 21        jr   nz,$8CBD
8c9c: 34           inc  (hl)
8c9d: cd b6 05     call $05B6
8ca0: cd 29 06     call $0629
8ca3: cd a1 07     call $07A1
8ca6: 3e 01        ld   a,$01
8ca8: 32 4b c2     ld   ($C24B),a
8cab: 3e 60        ld   a,$60
8cad: 32 4c c2     ld   ($C24C),a
8cb0: 3e 0f        ld   a,$0F
8cb2: cd 5e 06     call $065E
8cb5: 3e 01        ld   a,$01
8cb7: cd e4 04     call $04E4
8cba: c3 12 0e     jp   $0E12
8cbd: cd 0a 09     call $090A
8cc0: 21 3f c0     ld   hl,$C03F
8cc3: cb 4e        bit  1,(hl)
8cc5: 20 07        jr   nz,$8CCE
8cc7: 2b           dec  hl
8cc8: 34           inc  (hl)
8cc9: c0           ret  nz
8cca: 23           inc  hl
8ccb: cb ce        set  1,(hl)
8ccd: c9           ret
8cce: cd fb 1e     call $1EFB
8cd1: 21 3e c0     ld   hl,$C03E
8cd4: 5e           ld   e,(hl)
8cd5: 34           inc  (hl)
8cd6: 23           inc  hl
8cd7: 20 1f        jr   nz,$8CF8
8cd9: cb 5e        bit  3,(hl)
8cdb: 20 03        jr   nz,$8CE0
8cdd: cb de        set  3,(hl)
8cdf: c9           ret
8ce0: 36 00        ld   (hl),$00
8ce2: 23           inc  hl
8ce3: 36 c8        ld   (hl),$C8
8ce5: cd 89 1f     call $1F89
8ce8: 21 1c c2     ld   hl,$C21C
8ceb: 36 02        ld   (hl),$02
8ced: cd b6 05     call $05B6
8cf0: 3e 55        ld   a,$55
8cf2: cd 5e 06     call $065E
8cf5: c3 71 08     jp   $0871
8cf8: cb 56        bit  2,(hl)
8cfa: c0           ret  nz
8cfb: cb 3b        srl  e
8cfd: cb 3b        srl  e
8cff: 16 00        ld   d,$00
8d01: 21 c2 0d     ld   hl,$0DC2
8d04: 19           add  hl,de
8d05: 7e           ld   a,(hl)
8d06: fe ff        cp   $FF
8d08: 20 0a        jr   nz,$8D14
8d0a: af           xor  a
8d0b: 32 4b c2     ld   ($C24B),a
8d0e: 21 3f c0     ld   hl,$C03F
8d11: cb d6        set  2,(hl)
8d13: c9           ret
8d14: 32 4c c2     ld   ($C24C),a
8d17: c9           ret
8d18: fe 02        cp   $02
8d1a: 20 08        jr   nz,$8D24
8d1c: 21 1c c2     ld   hl,$C21C
8d1f: 36 05        ld   (hl),$05
8d21: c3 b6 05     jp   $05B6
8d24: fe 03        cp   $03
8d26: 20 74        jr   nz,$8D9C
8d28: cb 46        bit  0,(hl)
8d2a: 20 1b        jr   nz,$8D47
8d2c: 34           inc  (hl)
8d2d: cd 63 0c     call $0C63
8d30: cd b6 05     call $05B6
8d33: 3a 66 c1     ld   a,($C166)
8d36: b7           or   a
8d37: c4 54 07     call nz,$0754
8d3a: 3e 0a        ld   a,$0A
8d3c: cd 5e 06     call $065E
8d3f: 3e 0b        ld   a,$0B
8d41: cd 5e 06     call $065E
8d44: c3 38 0e     jp   $0E38
8d47: cd 6e 06     call $066E
8d4a: 3a 03 c8     ld   a,($C803)
8d4d: fe 02        cp   $02
8d4f: 30 10        jr   nc,$8D61
8d51: 3e 0c        ld   a,$0C
8d53: cd 5e 06     call $065E
8d56: 3a 0b c8     ld   a,($C80B)
8d59: e6 10        and  $10
8d5b: c8           ret  z
8d5c: 01 10 01     ld   bc,$0110
8d5f: 18 12        jr   $8D73
8d61: 3e 0d        ld   a,$0D
8d63: cd 5e 06     call $065E
8d66: 3a 0b c8     ld   a,($C80B)
8d69: cb 67        bit  4,a
8d6b: 20 ef        jr   nz,$8D5C
8d6d: e6 20        and  $20
8d6f: c8           ret  z
8d70: 01 80 02     ld   bc,$0280
8d73: 21 02 c8     ld   hl,$C802
8d76: cb 46        bit  0,(hl)
8d78: 20 f9        jr   nz,$8D73
8d7a: 21 03 c8     ld   hl,$C803
8d7d: 7e           ld   a,(hl)
8d7e: 90           sub  b
8d7f: 77           ld   (hl),a
8d80: 21 1c c2     ld   hl,$C21C
8d83: 36 05        ld   (hl),$05
8d85: 23           inc  hl
8d86: 71           ld   (hl),c
8d87: cd f3 10     call $10F3
8d8a: cd 24 0f     call $0F24
8d8d: cd 6c 0f     call $0F6C
8d90: cd 82 0f     call $0F82
8d93: cd 88 0f     call $0F88
8d96: cd 00 11     call $1100
8d99: c3 b6 05     jp   $05B6
8d9c: 21 ca 0d     ld   hl,$0DCA
8d9f: 22 d8 c0     ld   ($C0D8),hl
8da2: af           xor  a
8da3: 32 da c0     ld   ($C0DA),a
8da6: 3e 24        ld   a,$24
8da8: cd cf 04     call $04CF
8dab: 3e 01        ld   a,$01
8dad: c3 a6 04     jp   $04A6
8db0: 3a 0a c8     ld   a,($C80A)
8db3: e6 03        and  $03
8db5: 5f           ld   e,a
8db6: 16 00        ld   d,$00
8db8: 21 be 0d     ld   hl,$0DBE
8dbb: 19           add  hl,de
8dbc: 7e           ld   a,(hl)
8dbd: c9           ret
8dbe: 03           inc  bc
8dbf: 05           dec  b
8dc0: 01 02 60     ld   bc,$6002
8dc3: 5a           ld   e,d
8dc4: 5b           ld   e,e
8dc5: 5c           ld   e,h
8dc6: 5d           ld   e,l
8dc7: 5e           ld   e,(hl)
8dc8: 5f           ld   e,a
8dc9: 2d           dec  l
8dca: ff           rst  $38
8dcb: 40           ld   b,b
8dcc: 13           inc  de
8dcd: 80           add  a,b
8dce: 18 80        jr   $8D50
8dd0: 12           ld   (de),a
8dd1: 60           ld   h,b
8dd2: 18 20        jr   $8DF4
8dd4: 11 40 1c     ld   de,$1C40
8dd7: 20 18        jr   nz,$8DF1
8dd9: 40           ld   b,b
8dda: 12           ld   (de),a
8ddb: 60           ld   h,b
8ddc: 18 20        jr   $8DFE
8dde: 11 20 16     ld   de,$1620
8de1: 40           ld   b,b
8de2: 12           ld   (de),a
8de3: 60           ld   h,b
8de4: 18 60        jr   $8E46
8de6: 12           ld   (de),a
8de7: 10 38        djnz $8E21
8de9: 60           ld   h,b
8dea: 12           ld   (de),a
8deb: 20 1c        jr   nz,$8E09
8ded: 20 18        jr   nz,$8E07
8def: 10 38        djnz $8E29
8df1: ff           rst  $38
8df2: 00           nop
8df3: af           xor  a
8df4: 32 df c1     ld   ($C1DF),a
8df7: 32 e7 c1     ld   ($C1E7),a
8dfa: 21 00 00     ld   hl,$0000
8dfd: 22 e5 c1     ld   ($C1E5),hl
8e00: c9           ret
8e01: 21 0d 0e     ld   hl,$0E0D
8e04: 11 e0 c1     ld   de,$C1E0
8e07: 01 05 00     ld   bc,$0005
8e0a: ed b0        ldir
8e0c: c9           ret
8e0d: 34           inc  (hl)
8e0e: 21 29 34     ld   hl,$3429
8e11: 2f           cpl
8e12: ed 5b 05 c2  ld   de,($C205)
8e16: dd 21 5b f2  ld   ix,$F25B
8e1a: dd 19        add  ix,de
8e1c: fd 21 c9 c1  ld   iy,$C1C9
8e20: 06 05        ld   b,$05
8e22: 0e 17        ld   c,$17
8e24: 11 40 00     ld   de,$0040
8e27: cd 2b 00     call $002B
8e2a: dd 7e e9     ld   a,(ix-$17)
8e2d: 81           add  a,c
8e2e: fd 77 17     ld   (iy+$17),a
8e31: dd 19        add  ix,de
8e33: fd 23        inc  iy
8e35: 10 f3        djnz $8E2A
8e37: c9           ret
8e38: 11 ff c0     ld   de,$C0FF
8e3b: 2e e5        ld   l,$E5
8e3d: 26 00        ld   h,$00
8e3f: 19           add  hl,de
8e40: 06 05        ld   b,$05
8e42: af           xor  a
8e43: 86           add  a,(hl)
8e44: 2b           dec  hl
8e45: 10 fc        djnz $8E43
8e47: fe e1        cp   $E1
8e49: c8           ret  z
8e4a: 1e 27        ld   e,$27
8e4c: 16 00        ld   d,$00
8e4e: 21 b8 c1     ld   hl,$C1B8
8e51: 19           add  hl,de
8e52: 73           ld   (hl),e
8e53: c9           ret
8e54: 3a e7 c1     ld   a,($C1E7)
8e57: 2a e5 c1     ld   hl,($C1E5)
8e5a: 95           sub  l
8e5b: 86           add  a,(hl)
8e5c: 32 e7 c1     ld   ($C1E7),a
8e5f: 23           inc  hl
8e60: 22 e5 c1     ld   ($C1E5),hl
8e63: 01 01 40     ld   bc,$4001
8e66: 09           add  hl,bc
8e67: d0           ret  nc
8e68: 22 e5 c1     ld   ($C1E5),hl
8e6b: 7d           ld   a,l
8e6c: 21 e7 c1     ld   hl,$C1E7
8e6f: ae           xor  (hl)
8e70: 77           ld   (hl),a
8e71: c8           ret  z
8e72: 21 a8 c1     ld   hl,$C1A8
8e75: 06 00        ld   b,$00
8e77: 0e 37        ld   c,$37
8e79: 09           add  hl,bc
8e7a: 71           ld   (hl),c
8e7b: c9           ret
8e7c: 1f           rra
8e7d: c5           push bc
8e7e: 7b           ld   a,e
8e7f: 48           ld   c,b
8e80: ec 78 03     call pe,$0378
8e83: 01 dd 2d     ld   bc,$2DDD
8e86: ff           rst  $38
8e87: dd           db   $dd
8e88: d7           rst  $10
8e89: 08           ex   af,af'
8e8a: e6 00        and  $00
8e8c: 85           add  a,l
8e8d: a5           and  l
8e8e: 53           ld   d,e
8e8f: 79           ld   a,c
8e90: ab           xor  e
8e91: c6 1c        add  a,$1C
8e93: 01 27 0c     ld   bc,$0C27
8e96: 51           ld   d,c
8e97: 91           sub  c
8e98: 5b           ld   e,e
8e99: 18 28        jr   $8EC3
8e9b: 00           nop
8e9c: d1           pop  de
8e9d: 60           ld   h,b
8e9e: 1c           inc  e
8e9f: ef           rst  $28
8ea0: 85           add  a,l
8ea1: f2 28 01     jp   p,$0128
8ea4: 9f           sbc  a,a
8ea5: f1           pop  af
8ea6: e0           ret  po
8ea7: 30 88        jr   nc,$8E31
8ea9: d0           ret  nc
8eaa: 73           ld   (hl),e
8eab: 01 99 81     ld   bc,$8199
8eae: 17           rla
8eaf: 32 47 4f     ld   ($4F47),a
8eb2: 4c           ld   c,h
8eb3: 00           nop
8eb4: 6f           ld   l,a
8eb5: 2d           dec  l
8eb6: e8           ret  pe
8eb7: 66           ld   h,(hl)
8eb8: d1           pop  de
8eb9: 9b           sbc  a,e
8eba: d8           ret  c
8ebb: 00           nop
8ebc: b9           cp   c
8ebd: 2b           dec  hl
8ebe: 1b           dec  de
8ebf: 7d           ld   a,l
8ec0: a9           xor  c
8ec1: 1d           dec  e
8ec2: b9           cp   c
8ec3: 00           nop
8ec4: d7           rst  $10
8ec5: 26 c0        ld   h,$C0
8ec7: 9f           sbc  a,a
8ec8: b1           or   c
8ec9: a4           and  h
8eca: 57           ld   d,a
8ecb: 01 db f2     ld   bc,$F2DB
8ece: 10 1c        djnz $8EEC
8ed0: 35           dec  (hl)
8ed1: 82           add  a,d
8ed2: 9f           sbc  a,a
8ed3: 00           nop
8ed4: cd ce 1f     call $1FCE
8ed7: 68           ld   l,b
8ed8: e1           pop  hl
8ed9: d4 50 00     call nc,$0050
8edc: d7           rst  $10
8edd: 7d           ld   a,l
8ede: ce 16        adc  a,$16
8ee0: ae           xor  (hl)
8ee1: c8           ret  z
8ee2: 42           ld   b,d
8ee3: 01 65 b4     ld   bc,$B465
8ee6: c6 fa        add  a,$FA
8ee8: 87           add  a,a
8ee9: 85           add  a,l
8eea: 58           ld   e,b
8eeb: 01 31 ad     ld   bc,$AD31
8eee: 48           ld   c,b
8eef: 17           rla
8ef0: db b4        in   a,($B4)
8ef2: 01 00 4f     ld   bc,$4F00
8ef5: f5           push af
8ef6: 02           ld   (bc),a
8ef7: da 55 53     jp   c,$5355
8efa: 66           ld   h,(hl)
8efb: 00           nop
8efc: d1           pop  de
8efd: a7           and  a
8efe: b6           or   (hl)
8eff: 5a           ld   e,d
8f00: 23           inc  hl
8f01: 25           dec  h
8f02: 32 01 eb     ld   ($EB01),a
8f05: 4d           ld   c,l
8f06: 59           ld   e,c
8f07: 0a           ld   a,(bc)
8f08: a3           and  e
8f09: b7           or   a
8f0a: d5           push de
8f0b: 00           nop
8f0c: 49           ld   c,c
8f0d: f3           di
8f0e: c4 30 50     call nz,$5030
8f11: 29           add  hl,hl
8f12: d6 00        sub  $00
8f14: 91           sub  c
8f15: ff           rst  $38
8f16: 54           ld   d,h
8f17: 45           ld   b,l
8f18: ce a6        adc  a,$A6
8f1a: 79           ld   a,c
8f1b: 01 01 02     ld   bc,$0201
8f1e: 04           inc  b
8f1f: 08           ex   af,af'
8f20: 10 20        djnz $8F42
8f22: 40           ld   b,b
8f23: 80           add  a,b
8f24: 21 e8 c1     ld   hl,$C1E8
8f27: 22 eb c1     ld   ($C1EB),hl
8f2a: 06 08        ld   b,$08
8f2c: 21 ed c1     ld   hl,$C1ED
8f2f: 36 00        ld   (hl),$00
8f31: 23           inc  hl
8f32: 10 fb        djnz $8F2F
8f34: 06 14        ld   b,$14
8f36: 78           ld   a,b
8f37: 3d           dec  a
8f38: 4f           ld   c,a
8f39: e6 07        and  $07
8f3b: 21 1c 0f     ld   hl,$0F1C
8f3e: 16 00        ld   d,$00
8f40: 5f           ld   e,a
8f41: 19           add  hl,de
8f42: 7e           ld   a,(hl)
8f43: 59           ld   e,c
8f44: cb 3b        srl  e
8f46: cb 3b        srl  e
8f48: cb 3b        srl  e
8f4a: 2a eb c1     ld   hl,($C1EB)
8f4d: 19           add  hl,de
8f4e: a6           and  (hl)
8f4f: 28 18        jr   z,$8F69
8f51: 59           ld   e,c
8f52: cb 23        sla  e
8f54: cb 23        sla  e
8f56: cb 23        sla  e
8f58: 21 7c 0e     ld   hl,$0E7C
8f5b: 19           add  hl,de
8f5c: 0e 08        ld   c,$08
8f5e: 11 ed c1     ld   de,$C1ED
8f61: 1a           ld   a,(de)
8f62: 8e           adc  a,(hl)
8f63: 12           ld   (de),a
8f64: 23           inc  hl
8f65: 13           inc  de
8f66: 0d           dec  c
8f67: 20 f8        jr   nz,$8F61
8f69: 10 cb        djnz $8F36
8f6b: c9           ret
8f6c: 11 ed c1     ld   de,$C1ED
8f6f: 21 40 00     ld   hl,$0040
8f72: 06 08        ld   b,$08
8f74: e5           push hl
8f75: c5           push bc
8f76: 45           ld   b,l
8f77: 1a           ld   a,(de)
8f78: cd b7 10     call $10B7
8f7b: c1           pop  bc
8f7c: e1           pop  hl
8f7d: 23           inc  hl
8f7e: 13           inc  de
8f7f: 10 f3        djnz $8F74
8f81: c9           ret
8f82: 3e 0e        ld   a,$0E
8f84: cd cc 10     call $10CC
8f87: c9           ret
8f88: 21 e8 c1     ld   hl,$C1E8
8f8b: 36 f1        ld   (hl),$F1
8f8d: 23           inc  hl
8f8e: 36 01        ld   (hl),$01
8f90: 23           inc  hl
8f91: 36 00        ld   (hl),$00
8f93: c9           ret
8f94: 10 e1        djnz $8F77
8f96: 12           ld   (de),a
8f97: 23           inc  hl
8f98: 13           inc  de
8f99: 10 f5        djnz $8F90
8f9b: c9           ret
8f9c: 00           nop
8f9d: 11 32 63     ld   de,$6332
8fa0: a4           and  h
8fa1: f5           push af
8fa2: 56           ld   d,(hl)
8fa3: c7           rst  $00
8fa4: 48           ld   c,b
8fa5: d9           exx
8fa6: 7a           ld   a,d
8fa7: 2b           dec  hl
8fa8: ec bd 9e     call pe,$9EBD
8fab: 8f           adc  a,a
8fac: 90           sub  b
8fad: a1           and  c
8fae: c2 f3 34     jp   nz,$34F3
8fb1: 85           add  a,l
8fb2: e6 57        and  $57
8fb4: d8           ret  c
8fb5: 69           ld   l,c
8fb6: 0a           ld   a,(bc)
8fb7: bb           cp   e
8fb8: 7c           ld   a,h
8fb9: 4d           ld   c,l
8fba: 2e 1f        ld   l,$1F
8fbc: 20 31        jr   nz,$8FEF
8fbe: 52           ld   d,d
8fbf: 83           add  a,e
8fc0: c4 15 76     call nz,$7615
8fc3: e7           rst  $20
8fc4: 68           ld   l,b
8fc5: f9           ld   sp,hl
8fc6: 9a           sbc  a,d
8fc7: 4b           ld   c,e
8fc8: 0c           inc  c
8fc9: dd be af     cp   (ix-$51)
8fcc: b0           or   b
8fcd: c1           pop  bc
8fce: e2 13 54     jp   po,$5413
8fd1: a5           and  l
8fd2: 06 77        ld   b,$77
8fd4: f8           ret  m
8fd5: 89           adc  a,c
8fd6: 2a db 9c     ld   hl,($9CDB)
8fd9: 6d           ld   l,l
8fda: 4e           ld   c,(hl)
8fdb: 3f           ccf
8fdc: 40           ld   b,b
8fdd: 51           ld   d,c
8fde: 72           ld   (hl),d
8fdf: a3           and  e
8fe0: e4 35 96     call po,$9635
8fe3: 07           rlca
8fe4: 88           adc  a,b
8fe5: 19           add  hl,de
8fe6: ba           cp   d
8fe7: 6b           ld   l,e
8fe8: 2c           inc  l
8fe9: fd           db   $fd
8fea: de cf        sbc  a,$CF
8fec: d0           ret  nc
8fed: e1           pop  hl
8fee: 02           ld   (bc),a
8fef: 33           inc  sp
8ff0: 74           ld   (hl),h
8ff1: c5           push bc
8ff2: 26 97        ld   h,$97
8ff4: 18 a9        jr   $8F9F
8ff6: 4a           ld   c,d
8ff7: fb           ei
8ff8: bc           cp   h
8ff9: 8d           adc  a,l
8ffa: 6e           ld   l,(hl)
8ffb: 5f           ld   e,a
8ffc: 60           ld   h,b
8ffd: 71           ld   (hl),c
8ffe: 92           sub  d
8fff: c3 04 55     jp   $5504
9002: b6           or   (hl)
9003: 27           daa
9004: a8           xor  b
9005: 39           add  hl,sp
9006: da 8b 4c     jp   c,$4C8B
9009: 1d           dec  e
900a: fe ef        cp   $EF
900c: f0           ret  p
900d: 01 22 53     ld   bc,$5322
9010: 94           sub  h
9011: e5           push hl
9012: 46           ld   b,(hl)
9013: b7           or   a
9014: 38 c9        jr   c,$8FDF
9016: 6a           ld   l,d
9017: 1b           dec  de
9018: dc ad 8e     call c,$8EAD
901b: 7f           ld   a,a
901c: 80           add  a,b
901d: 91           sub  c
901e: b2           or   d
901f: e3           ex   (sp),hl
9020: 24           inc  h
9021: 75           ld   (hl),l
9022: d6 47        sub  $47
9024: c8           ret  z
9025: 59           ld   e,c
9026: fa ab 6c     jp   m,$6CAB
9029: 3d           dec  a
902a: 1e 0f        ld   e,$0F
902c: 10 21        djnz $904F
902e: 42           ld   b,d
902f: 73           ld   (hl),e
9030: b4           or   h
9031: 05           dec  b
9032: 66           ld   h,(hl)
9033: d7           rst  $10
9034: 58           ld   e,b
9035: e9           jp   (hl)
9036: 8a           adc  a,d
9037: 3b           dec  sp
9038: fc cd ae     call m,$AECD
903b: 9f           sbc  a,a
903c: a0           and  b
903d: b1           or   c
903e: d2 03 44     jp   nc,$4403
9041: 95           sub  l
9042: f6 67        or   $67
9044: e8           ret  pe
9045: 79           ld   a,c
9046: 1a           ld   a,(de)
9047: cb 8c        res  1,h
9049: 5d           ld   e,l
904a: 3e 2f        ld   a,$2F
904c: 30 41        jr   nc,$908F
904e: 62           ld   h,d
904f: 93           sub  e
9050: d4 25 86     call nc,$8625
9053: f7           rst  $30
9054: 78           ld   a,b
9055: 09           add  hl,bc
9056: aa           xor  d
9057: 5b           ld   e,e
9058: 1c           inc  e
9059: ed           db   $ed
905a: ce bf        adc  a,$BF
905c: c0           ret  nz
905d: d1           pop  de
905e: f2 23 64     jp   p,$6423
9061: b5           or   l
9062: 16 87        ld   d,$87
9064: 08           ex   af,af'
9065: 99           sbc  a,c
9066: 3a eb ac     ld   a,($ACEB)
9069: 7d           ld   a,l
906a: 5e           ld   e,(hl)
906b: 4f           ld   c,a
906c: 50           ld   d,b
906d: 61           ld   h,c
906e: 82           add  a,d
906f: b3           or   e
9070: f4 45 a6     call p,$A645
9073: 17           rla
9074: 98           sbc  a,b
9075: 29           add  hl,hl
9076: ca 7b 3c     jp   z,$3C7B
9079: 0d           dec  c
907a: ee df        xor  $DF
907c: e0           ret  po
907d: f1           pop  af
907e: 12           ld   (de),a
907f: 43           ld   b,e
9080: 84           add  a,h
9081: d5           push de
9082: 36 a7        ld   (hl),$A7
9084: 28 b9        jr   z,$903F
9086: 5a           ld   e,d
9087: 0b           dec  bc
9088: cc 9d 7e     call z,$7E9D
908b: 6f           ld   l,a
908c: 70           ld   (hl),b
908d: 81           add  a,c
908e: a2           and  d
908f: d3 14        out  ($14),a
9091: 65           ld   h,l
9092: c6 37        add  a,$37
9094: b8           cp   b
9095: 49           ld   c,c
9096: ea 9b 5c     jp   pe,$5C9B
9099: 2d           dec  l
909a: 0e ff        ld   c,$FF
909c: 00           nop
909d: 3a 03 e8     ld   a,($E803)
90a0: f6 73        or   $73
90a2: cd d6 10     call $10D6
90a5: cd e2 10     call $10E2
90a8: fe 73        cp   $73
90aa: c8           ret  z
90ab: 3e 11        ld   a,$11
90ad: cd 5e 06     call $065E
90b0: 3e 01        ld   a,$01
90b2: cd e4 04     call $04E4
90b5: 18 fe        jr   $90B5
90b7: c9           ret
90b8: 78           ld   a,b
90b9: f6 80        or   $80
90bb: cd d5 10     call $10D5
90be: f1           pop  af
90bf: cd d5 10     call $10D5
90c2: c9           ret
90c3: c9           ret
90c4: 7f           ld   a,a
90c5: cd d5 10     call $10D5
90c8: cd e1 10     call $10E1
90cb: c9           ret
90cc: c9           ret
90cd: 0f           rrca
90ce: cd d5 10     call $10D5
90d1: cd e1 10     call $10E1
90d4: c9           ret
90d5: c9           ret
90d6: f5           push af
90d7: db 00        in   a,($00)
90d9: cb 4f        bit  1,a
90db: 28 fa        jr   z,$90D7
90dd: f1           pop  af
90de: 32 03 e8     ld   ($E803),a
90e1: c9           ret
90e2: db 00        in   a,($00)
90e4: cb 57        bit  2,a
90e6: 20 fa        jr   nz,$90E2
90e8: 00           nop
90e9: 00           nop
90ea: 00           nop
90eb: 00           nop
90ec: 3a 03 e8     ld   a,($E803)
90ef: 3a 03 e8     ld   a,($E803)
90f2: c9           ret
90f3: 3a 04 c2     ld   a,($C204)
90f6: 32 e8 c1     ld   ($C1E8),a
90f9: 3a 2b c2     ld   a,($C22B)
90fc: 32 e9 c1     ld   ($C1E9),a
90ff: c9           ret
9100: 3a e8 c1     ld   a,($C1E8)
9103: 32 04 c2     ld   ($C204),a
9106: 3a e9 c1     ld   a,($C1E9)
9109: 32 2b c2     ld   ($C22B),a
910c: c9           ret
910d: 3a 1c c2     ld   a,($C21C)
9110: fe 05        cp   $05
9112: c0           ret  nz
9113: 34           inc  (hl)
9114: c3 60 14     jp   $1460
9117: 3a 1b c2     ld   a,($C21B)
911a: 07           rlca
911b: d8           ret  c
911c: 21 3e c0     ld   hl,$C03E
911f: cb 46        bit  0,(hl)
9121: 28 ea        jr   z,$910D
9123: 3a 1e c2     ld   a,($C21E)
9126: 0f           rrca
9127: da f8 11     jp   c,$11F8
912a: 2a a5 c7     ld   hl,($C7A5)
912d: 7c           ld   a,h
912e: b5           or   l
912f: c8           ret  z
9130: 11 25 c2     ld   de,$C225
9133: 1a           ld   a,(de)
9134: 85           add  a,l
9135: 27           daa
9136: 12           ld   (de),a
9137: 13           inc  de
9138: 1a           ld   a,(de)
9139: 8c           adc  a,h
913a: 27           daa
913b: 12           ld   (de),a
913c: 13           inc  de
913d: 1a           ld   a,(de)
913e: ce 00        adc  a,$00
9140: 27           daa
9141: 12           ld   (de),a
9142: 21 00 00     ld   hl,$0000
9145: 22 a5 c7     ld   ($C7A5),hl
9148: dc d2 14     call c,$14D2
914b: cd b0 11     call $11B0
914e: 3a 1d c2     ld   a,($C21D)
9151: e6 40        and  $40
9153: 11 54 c1     ld   de,$C154
9156: 28 03        jr   z,$915B
9158: 11 60 c1     ld   de,$C160
915b: 21 27 c2     ld   hl,$C227
915e: 0e 00        ld   c,$00
9160: cd 7f 11     call $117F
9163: 21 27 c2     ld   hl,$C227
9166: 11 dd c0     ld   de,$C0DD
9169: cd e3 14     call $14E3
916c: d0           ret  nc
916d: 21 25 c2     ld   hl,$C225
9170: 11 db c0     ld   de,$C0DB
9173: ed a0        ldi
9175: ed a0        ldi
9177: ed a0        ldi
9179: 2b           dec  hl
917a: 11 5a c1     ld   de,$C15A
917d: 0e 00        ld   c,$00
917f: af           xor  a
9180: cd 86 11     call $1186
9183: cd 86 11     call $1186
9186: 06 02        ld   b,$02
9188: ed 6f        rld  (hl)
918a: 38 0d        jr   c,$9199
918c: 28 04        jr   z,$9192
918e: 37           scf
918f: c3 99 11     jp   $1199
9192: eb           ex   de,hl
9193: 36 2d        ld   (hl),$2D
9195: eb           ex   de,hl
9196: c3 9a 11     jp   $119A
9199: 12           ld   (de),a
919a: 08           ex   af,af'
919b: 79           ld   a,c
919c: b7           or   a
919d: 13           inc  de
919e: 20 07        jr   nz,$91A7
91a0: 08           ex   af,af'
91a1: 10 e5        djnz $9188
91a3: ed 6f        rld  (hl)
91a5: 2b           dec  hl
91a6: c9           ret
91a7: 3e 3f        ld   a,$3F
91a9: 83           add  a,e
91aa: 5f           ld   e,a
91ab: 30 f3        jr   nc,$91A0
91ad: 14           inc  d
91ae: 18 f0        jr   $91A0
91b0: 21 29 c2     ld   hl,$C229
91b3: 11 27 c2     ld   de,$C227
91b6: 06 02        ld   b,$02
91b8: cd e5 14     call $14E5
91bb: d8           ret  c
91bc: cd cb 11     call $11CB
91bf: 21 2a c2     ld   hl,$C22A
91c2: 34           inc  (hl)
91c3: cd f5 04     call $04F5
91c6: 3e 05        ld   a,$05
91c8: c3 15 08     jp   $0815
91cb: 3a 29 c2     ld   a,($C229)
91ce: 3c           inc  a
91cf: c8           ret  z
91d0: ed 5b 23 c2  ld   de,($C223)
91d4: 21 28 c2     ld   hl,$C228
91d7: 1a           ld   a,(de)
91d8: 86           add  a,(hl)
91d9: 27           daa
91da: 77           ld   (hl),a
91db: 13           inc  de
91dc: 23           inc  hl
91dd: 1a           ld   a,(de)
91de: 4f           ld   c,a
91df: cb bf        res  7,a
91e1: 8e           adc  a,(hl)
91e2: 27           daa
91e3: 30 01        jr   nc,$91E6
91e5: 9f           sbc  a,a
91e6: 77           ld   (hl),a
91e7: cb 79        bit  7,c
91e9: c0           ret  nz
91ea: 13           inc  de
91eb: ed 53 23 c2  ld   ($C223),de
91ef: c9           ret
91f0: 20 00        jr   nz,$91F2
91f2: 80           add  a,b
91f3: 80           add  a,b
91f4: 50           ld   d,b
91f5: 00           nop
91f6: 20 81        jr   nz,$9179
91f8: dd 21 4d c2  ld   ix,$C24D
91fc: cb 7e        bit  7,(hl)
91fe: 20 7e        jr   nz,$927E
9200: cb fe        set  7,(hl)
9202: cd f4 13     call $13F4
9205: d2 c2 13     jp   nc,$13C2
9208: f5           push af
9209: 3e 54        ld   a,$54
920b: cd 5e 06     call $065E
920e: 3e 12        ld   a,$12
9210: cd 5e 06     call $065E
9213: 3e 01        ld   a,$01
9215: cd e4 04     call $04E4
9218: cd 71 08     call $0871
921b: cd f4 14     call $14F4
921e: 3e 64        ld   a,$64
9220: 06 1a        ld   b,$1A
9222: cd 91 07     call $0791
9225: 21 5c 0d     ld   hl,$0D5C
9228: 22 2f c1     ld   ($C12F),hl
922b: 3e 1e        ld   a,$1E
922d: cd 5e 06     call $065E
9230: 3e 1f        ld   a,$1F
9232: cd 5e 06     call $065E
9235: 3e 0a        ld   a,$0A
9237: 32 2b c1     ld   ($C12B),a
923a: 21 4f 15     ld   hl,$154F
923d: 11 45 c1     ld   de,$C145
9240: 01 07 00     ld   bc,$0007
9243: ed b0        ldir
9245: 21 59 f6     ld   hl,$F659
9248: cd f7 14     call $14F7
924b: ed 5b 05 c2  ld   de,($C205)
924f: 19           add  hl,de
9250: 22 43 c1     ld   ($C143),hl
9253: 21 42 c1     ld   hl,$C142
9256: 34           inc  (hl)
9257: 3a 03 c8     ld   a,($C803)
925a: 32 3f c0     ld   ($C03F),a
925d: 3e fe        ld   a,$FE
925f: cd 15 08     call $0815
9262: 06 16        ld   b,$16
9264: 3a 2a c1     ld   a,($C12A)
9267: fe 03        cp   $03
9269: 30 02        jr   nc,$926D
926b: 06 15        ld   b,$15
926d: 78           ld   a,b
926e: cd 15 08     call $0815
9271: af           xor  a
9272: 32 2f c2     ld   ($C22F),a
9275: 3e 01        ld   a,$01
9277: cd e4 04     call $04E4
927a: f1           pop  af
927b: c3 d2 13     jp   $13D2
927e: cb 76        bit  6,(hl)
9280: c2 94 13     jp   nz,$1394
9283: 23           inc  hl
9284: 3a 03 c8     ld   a,($C803)
9287: b7           or   a
9288: 28 0c        jr   z,$9296
928a: be           cp   (hl)
928b: c2 51 13     jp   nz,$1351
928e: 3a 0b c8     ld   a,($C80B)
9291: e6 30        and  $30
9293: c2 51 13     jp   nz,$1351
9296: 2b           dec  hl
9297: cb 6e        bit  5,(hl)
9299: c2 51 13     jp   nz,$1351
929c: 3e 80        ld   a,$80
929e: 32 1f c2     ld   ($C21F),a
92a1: 3a d6 c0     ld   a,($C0D6)
92a4: f5           push af
92a5: 4f           ld   c,a
92a6: e6 03        and  $03
92a8: 20 0d        jr   nz,$92B7
92aa: 79           ld   a,c
92ab: e6 04        and  $04
92ad: 0f           rrca
92ae: 0f           rrca
92af: c6 3d        add  a,$3D
92b1: dd 77 00     ld   (ix+$00),a
92b4: cd 02 04     call $0402
92b7: cd 14 15     call $1514
92ba: f1           pop  af
92bb: 4f           ld   c,a
92bc: e6 07        and  $07
92be: 20 13        jr   nz,$92D3
92c0: 3a 2a c1     ld   a,($C12A)
92c3: cb 59        bit  3,c
92c5: 20 07        jr   nz,$92CE
92c7: c6 4a        add  a,$4A
92c9: cd 5e 06     call $065E
92cc: 18 05        jr   $92D3
92ce: c6 2a        add  a,$2A
92d0: cd 5e 06     call $065E
92d3: cd 37 05     call $0537
92d6: 21 2d c1     ld   hl,$C12D
92d9: 4e           ld   c,(hl)
92da: 77           ld   (hl),a
92db: 47           ld   b,a
92dc: 23           inc  hl
92dd: e6 0a        and  $0A
92df: 28 2c        jr   z,$930D
92e1: 3e 0c        ld   a,$0C
92e3: 96           sub  (hl)
92e4: 28 03        jr   z,$92E9
92e6: 34           inc  (hl)
92e7: 18 29        jr   $9312
92e9: 77           ld   (hl),a
92ea: 21 2b c1     ld   hl,$C12B
92ed: cb 58        bit  3,b
92ef: 20 0b        jr   nz,$92FC
92f1: 34           inc  (hl)
92f2: 7e           ld   a,(hl)
92f3: fe 2e        cp   $2E
92f5: 20 0e        jr   nz,$9305
92f7: 3e 0a        ld   a,$0A
92f9: 77           ld   (hl),a
92fa: 18 09        jr   $9305
92fc: 35           dec  (hl)
92fd: 7e           ld   a,(hl)
92fe: fe 09        cp   $09
9300: 20 03        jr   nz,$9305
9302: 3e 2d        ld   a,$2D
9304: 77           ld   (hl),a
9305: 08           ex   af,af'
9306: cd 01 15     call $1501
9309: 08           ex   af,af'
930a: 77           ld   (hl),a
930b: 18 05        jr   $9312
930d: 3e 0c        ld   a,$0C
930f: 32 2e c1     ld   ($C12E),a
9312: 78           ld   a,b
9313: e6 30        and  $30
9315: c8           ret  z
9316: 79           ld   a,c
9317: e6 30        and  $30
9319: c0           ret  nz
931a: 21 2b c1     ld   hl,$C12B
931d: 7e           ld   a,(hl)
931e: 23           inc  hl
931f: fe 2c        cp   $2C
9321: 28 2e        jr   z,$9351
9323: fe 2b        cp   $2B
9325: 7e           ld   a,(hl)
9326: 20 0f        jr   nz,$9337
9328: b7           or   a
9329: c8           ret  z
932a: cd 0c 15     call $150C
932d: 35           dec  (hl)
932e: 3a 31 c1     ld   a,($C131)
9331: 2b           dec  hl
9332: 77           ld   (hl),a
9333: 06 fc        ld   b,$FC
9335: 18 12        jr   $9349
9337: fe 02        cp   $02
9339: 28 16        jr   z,$9351
933b: 34           inc  (hl)
933c: 2b           dec  hl
933d: 7e           ld   a,(hl)
933e: 32 31 c1     ld   ($C131),a
9341: 08           ex   af,af'
9342: cd 01 15     call $1501
9345: 08           ex   af,af'
9346: 77           ld   (hl),a
9347: 06 04        ld   b,$04
9349: dd 7e 05     ld   a,(ix+$05)
934c: 80           add  a,b
934d: dd 77 05     ld   (ix+$05),a
9350: c9           ret
9351: af           xor  a
9352: 32 42 c1     ld   ($C142),a
9355: 32 30 c1     ld   ($C130),a
9358: 3a 2a c1     ld   a,($C12A)
935b: f5           push af
935c: c6 4a        add  a,$4A
935e: cd 5e 06     call $065E
9361: 3e 01        ld   a,$01
9363: cd e4 04     call $04E4
9366: f1           pop  af
9367: 4f           ld   c,a
9368: 87           add  a,a
9369: 81           add  a,c
936a: 4f           ld   c,a
936b: 06 00        ld   b,$00
936d: 21 fc c0     ld   hl,$C0FC
9370: 09           add  hl,bc
9371: 11 45 c1     ld   de,$C145
9374: 06 03        ld   b,$03
9376: 1a           ld   a,(de)
9377: fe 2b        cp   $2B
9379: 38 02        jr   c,$937D
937b: 3e 2d        ld   a,$2D
937d: 77           ld   (hl),a
937e: 13           inc  de
937f: 23           inc  hl
9380: 10 f4        djnz $9376
9382: cd 0c 0b     call $0B0C
9385: 21 3e c0     ld   hl,$C03E
9388: cb f6        set  6,(hl)
938a: 3e fe        ld   a,$FE
938c: cd 15 08     call $0815
938f: 3e 17        ld   a,$17
9391: c3 15 08     jp   $0815
9394: 21 30 c1     ld   hl,$C130
9397: 7e           ld   a,(hl)
9398: 34           inc  (hl)
9399: fe 30        cp   $30
939b: 30 16        jr   nc,$93B3
939d: 4f           ld   c,a
939e: e6 03        and  $03
93a0: c0           ret  nz
93a1: cb 51        bit  2,c
93a3: 3e b4        ld   a,$B4
93a5: 28 02        jr   z,$93A9
93a7: 3e 64        ld   a,$64
93a9: f5           push af
93aa: cd f4 14     call $14F4
93ad: f1           pop  af
93ae: 06 1a        ld   b,$1A
93b0: c3 91 07     jp   $0791
93b3: 3e 60        ld   a,$60
93b5: cd e4 04     call $04E4
93b8: 21 2a c1     ld   hl,$C12A
93bb: af           xor  a
93bc: 06 08        ld   b,$08
93be: 77           ld   (hl),a
93bf: 23           inc  hl
93c0: 10 fc        djnz $93BE
93c2: cd 0c 0b     call $0B0C
93c5: 21 3e c0     ld   hl,$C03E
93c8: 36 01        ld   (hl),$01
93ca: 23           inc  hl
93cb: 36 00        ld   (hl),$00
93cd: 21 1b c2     ld   hl,$C21B
93d0: 34           inc  (hl)
93d1: c9           ret
93d2: 07           rlca
93d3: 07           rlca
93d4: 07           rlca
93d5: c6 1a        add  a,$1A
93d7: dd 77 02     ld   (ix+$02),a
93da: dd 36 01 00  ld   (ix+$01),$00
93de: 3a 07 c2     ld   a,($C207)
93e1: 1f           rra
93e2: dd 77 05     ld   (ix+$05),a
93e5: dd cb 04 1e  rr   (ix+$04)
93e9: dd 36 00 3d  ld   (ix+$00),$3D
93ed: dd 36 03 0e  ld   (ix+$03),$0E
93f1: c3 02 04     jp   $0402
93f4: 21 27 c2     ld   hl,$C227
93f7: 11 fb c0     ld   de,$C0FB
93fa: 0e 0a        ld   c,$0A
93fc: e5           push hl
93fd: d5           push de
93fe: cd e3 14     call $14E3
9401: d1           pop  de
9402: e1           pop  hl
9403: 30 06        jr   nc,$940B
9405: 1b           dec  de
9406: 1b           dec  de
9407: 1b           dec  de
9408: 0d           dec  c
9409: 20 f1        jr   nz,$93FC
940b: 79           ld   a,c
940c: 32 2a c1     ld   ($C12A),a
940f: 3e 0a        ld   a,$0A
9411: 91           sub  c
9412: c8           ret  z
9413: 3d           dec  a
9414: 4f           ld   c,a
9415: 87           add  a,a
9416: 06 00        ld   b,$00
9418: 11 fb c0     ld   de,$C0FB
941b: f5           push af
941c: 28 07        jr   z,$9425
941e: 81           add  a,c
941f: 4f           ld   c,a
9420: 21 f8 c0     ld   hl,$C0F8
9423: ed b8        lddr
9425: 0e 03        ld   c,$03
9427: 21 27 c2     ld   hl,$C227
942a: ed b8        lddr
942c: 11 19 c1     ld   de,$C119
942f: f1           pop  af
9430: f5           push af
9431: 28 09        jr   z,$943C
9433: 4f           ld   c,a
9434: 0f           rrca
9435: 81           add  a,c
9436: 4f           ld   c,a
9437: 21 16 c1     ld   hl,$C116
943a: ed b8        lddr
943c: 3e 2d        ld   a,$2D
943e: 12           ld   (de),a
943f: 1b           dec  de
9440: 12           ld   (de),a
9441: 1b           dec  de
9442: eb           ex   de,hl
9443: 36 0a        ld   (hl),$0A
9445: 11 23 c1     ld   de,$C123
9448: f1           pop  af
9449: 0f           rrca
944a: 28 06        jr   z,$9452
944c: 4f           ld   c,a
944d: 21 22 c1     ld   hl,$C122
9450: ed b8        lddr
9452: f5           push af
9453: 3a 2c c2     ld   a,($C22C)
9456: fe 20        cp   $20
9458: 38 02        jr   c,$945C
945a: d6 08        sub  $08
945c: 12           ld   (de),a
945d: f1           pop  af
945e: 37           scf
945f: c9           ret
9460: 3a 0a c8     ld   a,($C80A)
9463: 21 f0 11     ld   hl,$11F0
9466: e6 10        and  $10
9468: 28 03        jr   z,$946D
946a: 21 f4 11     ld   hl,$11F4
946d: 22 23 c2     ld   ($C223),hl
9470: 22 35 c2     ld   ($C235),hl
9473: cd de 14     call $14DE
9476: 21 27 c2     ld   hl,$C227
9479: 11 54 c1     ld   de,$C154
947c: 0e 00        ld   c,$00
947e: cd 7f 11     call $117F
9481: cd cb 11     call $11CB
9484: cd 19 05     call $0519
9487: cd de 14     call $14DE
948a: 21 27 c2     ld   hl,$C227
948d: 11 60 c1     ld   de,$C160
9490: 0e 00        ld   c,$00
9492: cd 7f 11     call $117F
9495: cd cb 11     call $11CB
9498: cd 19 05     call $0519
949b: 21 2a c1     ld   hl,$C12A
949e: 06 08        ld   b,$08
94a0: cd ee 14     call $14EE
94a3: 21 00 00     ld   hl,$0000
94a6: 22 a5 c7     ld   ($C7A5),hl
94a9: 3e 01        ld   a,$01
94ab: cd 5e 06     call $065E
94ae: 3e 03        ld   a,$03
94b0: cd 5e 06     call $065E
94b3: 3e 05        ld   a,$05
94b5: cd 5e 06     call $065E
94b8: 3e 09        ld   a,$09
94ba: cd 5e 06     call $065E
94bd: 3a 1d c2     ld   a,($C21D)
94c0: 07           rlca
94c1: 30 0a        jr   nc,$94CD
94c3: 3e 04        ld   a,$04
94c5: cd 5e 06     call $065E
94c8: 3e 06        ld   a,$06
94ca: cd 5e 06     call $065E
94cd: 3e 01        ld   a,$01
94cf: c3 e4 04     jp   $04E4
94d2: 06 03        ld   b,$03
94d4: 3e 99        ld   a,$99
94d6: 21 25 c2     ld   hl,$C225
94d9: 77           ld   (hl),a
94da: 23           inc  hl
94db: 10 fc        djnz $94D9
94dd: c9           ret
94de: 06 05        ld   b,$05
94e0: af           xor  a
94e1: 18 f3        jr   $94D6
94e3: 06 03        ld   b,$03
94e5: b7           or   a
94e6: 1a           ld   a,(de)
94e7: be           cp   (hl)
94e8: c0           ret  nz
94e9: 1b           dec  de
94ea: 2b           dec  hl
94eb: 10 f9        djnz $94E6
94ed: c9           ret
94ee: 36 00        ld   (hl),$00
94f0: 23           inc  hl
94f1: 10 fb        djnz $94EE
94f3: c9           ret
94f4: 21 99 f8     ld   hl,$F899
94f7: 3a 2a c1     ld   a,($C12A)
94fa: 87           add  a,a
94fb: 5f           ld   e,a
94fc: 16 00        ld   d,$00
94fe: ed 52        sbc  hl,de
9500: c9           ret
9501: 3a 2c c1     ld   a,($C12C)
9504: 5f           ld   e,a
9505: 16 00        ld   d,$00
9507: 21 45 c1     ld   hl,$C145
950a: 19           add  hl,de
950b: c9           ret
950c: e5           push hl
950d: cd 01 15     call $1501
9510: 36 2d        ld   (hl),$2D
9512: e1           pop  hl
9513: c9           ret
9514: 2a 2f c1     ld   hl,($C12F)
9517: 2b           dec  hl
9518: 22 2f c1     ld   ($C12F),hl
951b: e5           push hl
951c: af           xor  a
951d: 4f           ld   c,a
951e: 11 39 00     ld   de,$0039
9521: 3c           inc  a
9522: ed 52        sbc  hl,de
9524: 30 fb        jr   nc,$9521
9526: 3f           ccf
9527: ed 5a        adc  hl,de
9529: e1           pop  hl
952a: c0           ret  nz
952b: 3d           dec  a
952c: 20 07        jr   nz,$9535
952e: eb           ex   de,hl
952f: 21 3e c0     ld   hl,$C03E
9532: cb ee        set  5,(hl)
9534: eb           ex   de,hl
9535: d6 0a        sub  $0A
9537: 0c           inc  c
9538: 30 fb        jr   nc,$9535
953a: c6 22        add  a,$22
953c: 0d           dec  c
953d: 87           add  a,a
953e: 21 48 c1     ld   hl,$C148
9541: 77           ld   (hl),a
9542: 23           inc  hl
9543: 3c           inc  a
9544: 77           ld   (hl),a
9545: 23           inc  hl
9546: 79           ld   a,c
9547: 87           add  a,a
9548: c6 30        add  a,$30
954a: 77           ld   (hl),a
954b: 23           inc  hl
954c: 3c           inc  a
954d: 77           ld   (hl),a
954e: c9           ret
954f: 0a           ld   a,(bc)
9550: 2d           dec  l
9551: 2d           dec  l
9552: 30 31        jr   nc,$9585
9554: 3c           inc  a
9555: 3d           dec  a
9556: b7           or   a
9557: 20 48        jr   nz,$95A1
9559: 34           inc  (hl)
955a: 21 1f c2     ld   hl,$C21F
955d: cb 8e        res  1,(hl)
955f: 21 41 c1     ld   hl,$C141
9562: 34           inc  (hl)
9563: 3a 1b c2     ld   a,($C21B)
9566: 07           rlca
9567: 30 16        jr   nc,$957F
9569: 7e           ld   a,(hl)
956a: e6 03        and  $03
956c: 5f           ld   e,a
956d: 21 1f c2     ld   hl,$C21F
9570: cb c6        set  0,(hl)
9572: 23           inc  hl
9573: 36 ff        ld   (hl),$FF
9575: 16 00        ld   d,$00
9577: 21 dc 17     ld   hl,$17DC
957a: 19           add  hl,de
957b: 7e           ld   a,(hl)
957c: 32 2c c2     ld   ($C22C),a
957f: cd 0b 16     call $160B
9582: 3e 08        ld   a,$08
9584: 32 44 c2     ld   ($C244),a
9587: 21 d7 17     ld   hl,$17D7
958a: 22 3d c1     ld   ($C13D),hl
958d: 22 3f c1     ld   ($C13F),hl
9590: 21 1b c2     ld   hl,$C21B
9593: cb ce        set  1,(hl)
9595: cd 18 07     call $0718
9598: cd 43 06     call $0643
959b: cd a6 1d     call $1DA6
959e: c3 b2 15     jp   $15B2
95a1: fe 01        cp   $01
95a3: c2 4e 17     jp   nz,$174E
95a6: 2a 3f c0     ld   hl,($C03F)
95a9: cd 1b 16     call $161B
95ac: cd a1 16     call $16A1
95af: cd 10 17     call $1710
95b2: 2a 32 c1     ld   hl,($C132)
95b5: 11 08 00     ld   de,$0008
95b8: 19           add  hl,de
95b9: 22 32 c1     ld   ($C132),hl
95bc: cb 0c        rrc  h
95be: d8           ret  c
95bf: 7d           ld   a,l
95c0: b7           or   a
95c1: c0           ret  nz
95c2: 3e 02        ld   a,$02
95c4: 32 3e c0     ld   ($C03E),a
95c7: c9           ret
95c8: 21 3e c0     ld   hl,$C03E
95cb: 7e           ld   a,(hl)
95cc: fe 03        cp   $03
95ce: da 56 15     jp   c,$1556
95d1: 3a 1f c2     ld   a,($C21F)
95d4: e6 02        and  $02
95d6: c0           ret  nz
95d7: 7e           ld   a,(hl)
95d8: fe 03        cp   $03
95da: c2 96 16     jp   nz,$1696
95dd: 34           inc  (hl)
95de: af           xor  a
95df: 32 44 c2     ld   ($C244),a
95e2: 3a 33 c1     ld   a,($C133)
95e5: 0f           rrca
95e6: 3a 32 c1     ld   a,($C132)
95e9: 38 03        jr   c,$95EE
95eb: b7           or   a
95ec: 28 09        jr   z,$95F7
95ee: e6 07        and  $07
95f0: c0           ret  nz
95f1: 2a 3f c0     ld   hl,($C03F)
95f4: c3 1b 16     jp   $161B
95f7: 21 2c c2     ld   hl,$C22C
95fa: 34           inc  (hl)
95fb: 28 0c        jr   z,$9609
95fd: 7e           ld   a,(hl)
95fe: e6 1f        and  $1F
9600: 20 09        jr   nz,$960B
9602: 7e           ld   a,(hl)
9603: c6 08        add  a,$08
9605: 77           ld   (hl),a
9606: c3 0b 16     jp   $160B
9609: 36 e8        ld   (hl),$E8
960b: 3a 2c c2     ld   a,($C22C)
960e: e6 1f        and  $1F
9610: 67           ld   h,a
9611: 2e 00        ld   l,$00
9613: cb 3c        srl  h
9615: cb 1d        rr   l
9617: 11 5c 4d     ld   de,$4D5C
961a: 19           add  hl,de
961b: 46           ld   b,(hl)
961c: 23           inc  hl
961d: 4e           ld   c,(hl)
961e: 23           inc  hl
961f: 22 3f c0     ld   ($C03F),hl
9622: 3a 33 c1     ld   a,($C133)
9625: 0f           rrca
9626: 3a 32 c1     ld   a,($C132)
9629: 1f           rra
962a: 0f           rrca
962b: 0f           rrca
962c: e6 3f        and  $3F
962e: 5f           ld   e,a
962f: 16 00        ld   d,$00
9631: 21 00 d0     ld   hl,$D000
9634: 19           add  hl,de
9635: 22 35 c1     ld   ($C135),hl
9638: 68           ld   l,b
9639: 58           ld   e,b
963a: 62           ld   h,d
963b: 29           add  hl,hl
963c: 29           add  hl,hl
963d: 29           add  hl,hl
963e: 29           add  hl,hl
963f: 29           add  hl,hl
9640: ed 52        sbc  hl,de
9642: 11 3e 68     ld   de,$683E
9645: 19           add  hl,de
9646: 11 1e c0     ld   de,$C01E
9649: 7e           ld   a,(hl)
964a: 23           inc  hl
964b: 06 1e        ld   b,$1E
964d: 12           ld   (de),a
964e: 13           inc  de
964f: 10 fc        djnz $964D
9651: e5           push hl
9652: fd e1        pop  iy
9654: 06 00        ld   b,$00
9656: 09           add  hl,bc
9657: 06 1e        ld   b,$1E
9659: 11 00 c0     ld   de,$C000
965c: 7e           ld   a,(hl)
965d: 12           ld   (de),a
965e: 23           inc  hl
965f: 13           inc  de
9660: 0c           inc  c
9661: 79           ld   a,c
9662: fe 1e        cp   $1E
9664: 20 03        jr   nz,$9669
9666: fd e5        push iy
9668: e1           pop  hl
9669: 10 f1        djnz $965C
966b: 3a 33 c1     ld   a,($C133)
966e: 0f           rrca
966f: d8           ret  c
9670: 3a 32 c1     ld   a,($C132)
9673: fe d8        cp   $D8
9675: c0           ret  nz
9676: 3a 2c c2     ld   a,($C22C)
9679: e6 1f        and  $1F
967b: 07           rlca
967c: 4f           ld   c,a
967d: 06 00        ld   b,$00
967f: 21 5c 5d     ld   hl,$5D5C
9682: 09           add  hl,bc
9683: 5e           ld   e,(hl)
9684: 23           inc  hl
9685: 56           ld   d,(hl)
9686: ed 53 3d c1  ld   ($C13D),de
968a: 21 3e 87     ld   hl,$873E
968d: 09           add  hl,bc
968e: 5e           ld   e,(hl)
968f: 23           inc  hl
9690: 56           ld   d,(hl)
9691: ed 53 3f c1  ld   ($C13F),de
9695: c9           ret
9696: fe 04        cp   $04
9698: 20 5d        jr   nz,$96F7
969a: 34           inc  (hl)
969b: 3a 32 c1     ld   a,($C132)
969e: e6 07        and  $07
96a0: c0           ret  nz
96a1: 3a 33 c1     ld   a,($C133)
96a4: 0f           rrca
96a5: 3a 32 c1     ld   a,($C132)
96a8: 1f           rra
96a9: 0f           rrca
96aa: 0f           rrca
96ab: c6 25        add  a,$25
96ad: e6 3f        and  $3F
96af: 2a 3d c1     ld   hl,($C13D)
96b2: be           cp   (hl)
96b3: c0           ret  nz
96b4: f5           push af
96b5: 23           inc  hl
96b6: 46           ld   b,(hl)
96b7: 23           inc  hl
96b8: 78           ld   a,b
96b9: 3c           inc  a
96ba: 28 29        jr   z,$96E5
96bc: 7e           ld   a,(hl)
96bd: 23           inc  hl
96be: 4e           ld   c,(hl)
96bf: 23           inc  hl
96c0: 22 3d c1     ld   ($C13D),hl
96c3: 21 44 c2     ld   hl,$C244
96c6: cb 5e        bit  3,(hl)
96c8: 20 07        jr   nz,$96D1
96ca: cd a9 04     call $04A9
96cd: f1           pop  af
96ce: c3 af 16     jp   $16AF
96d1: fe 1c        cp   $1C
96d3: 20 07        jr   nz,$96DC
96d5: cd a9 04     call $04A9
96d8: f1           pop  af
96d9: c3 af 16     jp   $16AF
96dc: fe 18        cp   $18
96de: cc a9 04     call z,$04A9
96e1: f1           pop  af
96e2: c3 af 16     jp   $16AF
96e5: f1           pop  af
96e6: 22 3d c1     ld   ($C13D),hl
96e9: 3a 44 c2     ld   a,($C244)
96ec: e6 08        and  $08
96ee: c0           ret  nz
96ef: 21 1f c2     ld   hl,$C21F
96f2: cb 86        res  0,(hl)
96f4: cb ce        set  1,(hl)
96f6: c9           ret
96f7: 36 03        ld   (hl),$03
96f9: 3e 01        ld   a,$01
96fb: 32 44 c2     ld   ($C244),a
96fe: 3a 32 c1     ld   a,($C132)
9701: e6 07        and  $07
9703: cc 10 17     call z,$1710
9706: 2a 32 c1     ld   hl,($C132)
9709: 23           inc  hl
970a: 22 32 c1     ld   ($C132),hl
970d: c3 b8 32     jp   $32B8
9710: 3a 33 c1     ld   a,($C133)
9713: 0f           rrca
9714: 3a 32 c1     ld   a,($C132)
9717: 1f           rra
9718: 0f           rrca
9719: 0f           rrca
971a: c6 25        add  a,$25
971c: e6 3f        and  $3F
971e: 2a 3f c1     ld   hl,($C13F)
9721: be           cp   (hl)
9722: c0           ret  nz
9723: 23           inc  hl
9724: 5e           ld   e,(hl)
9725: 16 00        ld   d,$00
9727: 23           inc  hl
9728: eb           ex   de,hl
9729: 29           add  hl,hl
972a: 29           add  hl,hl
972b: 29           add  hl,hl
972c: 29           add  hl,hl
972d: 29           add  hl,hl
972e: 29           add  hl,hl
972f: 4f           ld   c,a
9730: 06 00        ld   b,$00
9732: 09           add  hl,bc
9733: 01 00 d0     ld   bc,$D000
9736: 09           add  hl,bc
9737: 22 37 c1     ld   ($C137),hl
973a: eb           ex   de,hl
973b: 5e           ld   e,(hl)
973c: 23           inc  hl
973d: 56           ld   d,(hl)
973e: 23           inc  hl
973f: 22 3f c1     ld   ($C13F),hl
9742: eb           ex   de,hl
9743: 11 39 c1     ld   de,$C139
9746: ed a0        ldi
9748: ed a0        ldi
974a: 22 3b c1     ld   ($C13B),hl
974d: c9           ret
974e: cd 2b 00     call $002B
9751: 3a 48 c2     ld   a,($C248)
9754: b7           or   a
9755: 20 16        jr   nz,$976D
9757: 32 44 c2     ld   ($C244),a
975a: 3c           inc  a
975b: 32 48 c2     ld   ($C248),a
975e: 21 d2 f3     ld   hl,$F3D2
9761: 22 46 c2     ld   ($C246),hl
9764: af           xor  a
9765: 32 49 c2     ld   ($C249),a
9768: 3e 01        ld   a,$01
976a: c3 e4 04     jp   $04E4
976d: 21 48 c2     ld   hl,$C248
9770: 7e           ld   a,(hl)
9771: 3d           dec  a
9772: fe 46        cp   $46
9774: 28 3b        jr   z,$97B1
9776: 34           inc  (hl)
9777: e6 03        and  $03
9779: 21 49 c2     ld   hl,$C249
977c: cb 47        bit  0,a
977e: 20 01        jr   nz,$9781
9780: 34           inc  (hl)
9781: 5f           ld   e,a
9782: 16 00        ld   d,$00
9784: 7e           ld   a,(hl)
9785: 47           ld   b,a
9786: 21 d8 17     ld   hl,$17D8
9789: 19           add  hl,de
978a: 5e           ld   e,(hl)
978b: cb 7b        bit  7,e
978d: 28 01        jr   z,$9790
978f: 15           dec  d
9790: 2a 46 c2     ld   hl,($C246)
9793: 0e 2d        ld   c,$2D
9795: 7c           ld   a,h
9796: fe f0        cp   $F0
9798: 38 0b        jr   c,$97A5
979a: fe f8        cp   $F8
979c: 30 07        jr   nc,$97A5
979e: 71           ld   (hl),c
979f: cb dc        set  3,h
97a1: 36 60        ld   (hl),$60
97a3: cb 9c        res  3,h
97a5: 05           dec  b
97a6: 19           add  hl,de
97a7: 28 02        jr   z,$97AB
97a9: 18 ea        jr   $9795
97ab: 22 46 c2     ld   ($C246),hl
97ae: c3 4e 17     jp   $174E
97b1: 3e 03        ld   a,$03
97b3: 32 3e c0     ld   ($C03E),a
97b6: 21 1f c2     ld   hl,$C21F
97b9: cb 46        bit  0,(hl)
97bb: 20 02        jr   nz,$97BF
97bd: cb ce        set  1,(hl)
97bf: 3e 02        ld   a,$02
97c1: cd a6 04     call $04A6
97c4: cd 54 07     call $0754
97c7: 3e 01        ld   a,$01
97c9: cd e4 04     call $04E4
97cc: 21 1b c2     ld   hl,$C21B
97cf: cb de        set  3,(hl)
97d1: cb 7e        bit  7,(hl)
97d3: c0           ret  nz
97d4: 36 04        ld   (hl),$04
97d6: c9           ret
97d7: ff           rst  $38
97d8: c0           ret  nz
97d9: ff           rst  $38
97da: 40           ld   b,b
97db: 01 02 05     ld   bc,$0502
97de: 09           add  hl,bc
97df: 0c           inc  c
97e0: 3a d6 c0     ld   a,($C0D6)
97e3: 0f           rrca
97e4: 38 23        jr   c,$9809
97e6: dd 21 ad c2  ld   ix,$C2AD
97ea: 0e 09        ld   c,$09
97ec: fd 21 6d c4  ld   iy,$C46D
97f0: 06 0e        ld   b,$0E
97f2: 11 20 00     ld   de,$0020
97f5: dd 7e 06     ld   a,(ix+$06)
97f8: e6 c0        and  $C0
97fa: fe 80        cp   $80
97fc: cc 1d 19     call z,$191D
97ff: 0d           dec  c
9800: c8           ret  z
9801: 11 10 00     ld   de,$0010
9804: dd 19        add  ix,de
9806: c3 ec 17     jp   $17EC
9809: 3a 43 c3     ld   a,($C343)
980c: e6 c0        and  $C0
980e: fe 80        cp   $80
9810: 20 3d        jr   nz,$984F
9812: dd 21 3d c3  ld   ix,$C33D
9816: cd 1d 18     call $181D
9819: dd 21 4d c3  ld   ix,$C34D
981d: fd 21 6d c4  ld   iy,$C46D
9821: 06 0e        ld   b,$0E
9823: 11 20 00     ld   de,$0020
9826: cd 1d 19     call $191D
9829: dd cb 06 b6  res  6,(ix+$06)
982d: 78           ld   a,b
982e: b7           or   a
982f: 28 06        jr   z,$9837
9831: cd 45 19     call $1945
9834: c3 29 18     jp   $1829
9837: 06 10        ld   b,$10
9839: 11 10 00     ld   de,$0010
983c: 78           ld   a,b
983d: b7           or   a
983e: 28 0a        jr   z,$984A
9840: cd 45 19     call $1945
9843: dd cb 06 b6  res  6,(ix+$06)
9847: c3 3c 18     jp   $183C
984a: dd cb 06 f6  set  6,(ix+$06)
984e: c9           ret
984f: 3a 53 c2     ld   a,($C253)
9852: 4f           ld   c,a
9853: e6 c0        and  $C0
9855: fe 80        cp   $80
9857: c0           ret  nz
9858: dd 21 4d c2  ld   ix,$C24D
985c: 3a 4f c2     ld   a,($C24F)
985f: c6 05        add  a,$05
9861: 5f           ld   e,a
9862: d6 03        sub  $03
9864: 57           ld   d,a
9865: 79           ld   a,c
9866: cb 6f        bit  5,a
9868: 20 26        jr   nz,$9890
986a: 3a 52 c2     ld   a,($C252)
986d: d6 05        sub  $05
986f: 47           ld   b,a
9870: c6 02        add  a,$02
9872: 4f           ld   c,a
9873: d9           exx
9874: fd 21 2d c6  ld   iy,$C62D
9878: 06 10        ld   b,$10
987a: 11 10 00     ld   de,$0010
987d: cd 45 19     call $1945
9880: d9           exx
9881: 3a 53 c2     ld   a,($C253)
9884: 4f           ld   c,a
9885: e6 9f        and  $9F
9887: 47           ld   b,a
9888: 79           ld   a,c
9889: e6 40        and  $40
988b: 0f           rrca
988c: b0           or   b
988d: 32 53 c2     ld   ($C253),a
9890: e6 10        and  $10
9892: 20 24        jr   nz,$98B8
9894: 3a 52 c2     ld   a,($C252)
9897: c6 03        add  a,$03
9899: 47           ld   b,a
989a: c6 02        add  a,$02
989c: 4f           ld   c,a
989d: d9           exx
989e: fd 21 2d c6  ld   iy,$C62D
98a2: 06 10        ld   b,$10
98a4: 11 10 00     ld   de,$0010
98a7: cd 45 19     call $1945
98aa: 3a 53 c2     ld   a,($C253)
98ad: cb 77        bit  6,a
98af: 28 07        jr   z,$98B8
98b1: cb b7        res  6,a
98b3: cb e7        set  4,a
98b5: 32 53 c2     ld   ($C253),a
98b8: fd 21 6d c2  ld   iy,$C26D
98bc: 11 10 00     ld   de,$0010
98bf: 06 01        ld   b,$01
98c1: cd 1d 19     call $191D
98c4: 3a 83 c2     ld   a,($C283)
98c7: e6 e0        and  $E0
98c9: fe 80        cp   $80
98cb: 20 09        jr   nz,$98D6
98cd: fd 21 7d c2  ld   iy,$C27D
98d1: 06 01        ld   b,$01
98d3: cd 45 19     call $1945
98d6: 3a 93 c2     ld   a,($C293)
98d9: e6 e0        and  $E0
98db: fe 80        cp   $80
98dd: 20 09        jr   nz,$98E8
98df: fd 21 8d c2  ld   iy,$C28D
98e3: 06 01        ld   b,$01
98e5: cd 45 19     call $1945
98e8: fd 21 2d c6  ld   iy,$C62D
98ec: dd cb 06 b6  res  6,(ix+$06)
98f0: 06 10        ld   b,$10
98f2: cd 45 19     call $1945
98f5: 3a 83 c2     ld   a,($C283)
98f8: e6 e0        and  $E0
98fa: fe a0        cp   $A0
98fc: 20 0d        jr   nz,$990B
98fe: dd 21 7d c2  ld   ix,$C27D
9902: fd 21 2d c6  ld   iy,$C62D
9906: 06 10        ld   b,$10
9908: cd 1d 19     call $191D
990b: 3a 93 c2     ld   a,($C293)
990e: e6 e0        and  $E0
9910: fe a0        cp   $A0
9912: c0           ret  nz
9913: dd 21 8d c2  ld   ix,$C28D
9917: fd 21 2d c6  ld   iy,$C62D
991b: 06 10        ld   b,$10
991d: d9           exx
991e: dd 7e 02     ld   a,(ix+$02)
9921: 4f           ld   c,a
9922: dd 86 0b     add  a,(ix+$0b)
9925: 30 01        jr   nc,$9928
9927: 9f           sbc  a,a
9928: 5f           ld   e,a
9929: 79           ld   a,c
992a: dd 96 0c     sub  (ix+$0c)
992d: 30 01        jr   nc,$9930
992f: af           xor  a
9930: 57           ld   d,a
9931: dd 7e 05     ld   a,(ix+$05)
9934: 47           ld   b,a
9935: dd 86 0d     add  a,(ix+$0d)
9938: 30 01        jr   nc,$993B
993a: 9f           sbc  a,a
993b: 4f           ld   c,a
993c: 78           ld   a,b
993d: dd 96 0e     sub  (ix+$0e)
9940: 30 01        jr   nc,$9943
9942: af           xor  a
9943: 47           ld   b,a
9944: d9           exx
9945: d9           exx
9946: fd 7e 06     ld   a,(iy+$06)
9949: e6 c0        and  $C0
994b: fe 80        cp   $80
994d: 20 38        jr   nz,$9987
994f: fd 7e 02     ld   a,(iy+$02)
9952: 6f           ld   l,a
9953: fd 86 0b     add  a,(iy+$0b)
9956: 30 01        jr   nc,$9959
9958: 9f           sbc  a,a
9959: ba           cp   d
995a: 38 2b        jr   c,$9987
995c: 7d           ld   a,l
995d: fd 96 0c     sub  (iy+$0c)
9960: 30 01        jr   nc,$9963
9962: af           xor  a
9963: bb           cp   e
9964: 30 21        jr   nc,$9987
9966: fd 7e 05     ld   a,(iy+$05)
9969: 6f           ld   l,a
996a: fd 86 0d     add  a,(iy+$0d)
996d: 30 01        jr   nc,$9970
996f: 9f           sbc  a,a
9970: b8           cp   b
9971: 38 14        jr   c,$9987
9973: 7d           ld   a,l
9974: fd 96 0e     sub  (iy+$0e)
9977: 30 01        jr   nc,$997A
9979: af           xor  a
997a: b9           cp   c
997b: 30 0a        jr   nc,$9987
997d: dd cb 06 f6  set  6,(ix+$06)
9981: fd cb 06 f6  set  6,(iy+$06)
9985: d9           exx
9986: c9           ret
9987: d9           exx
9988: fd 19        add  iy,de
998a: 10 b9        djnz $9945
998c: c9           ret
998d: 34           inc  (hl)
998e: 21 2a c2     ld   hl,$C22A
9991: 35           dec  (hl)
9992: cd f5 04     call $04F5
9995: 11 4d c2     ld   de,$C24D
9998: 21 6f 1e     ld   hl,$1E6F
999b: 01 20 00     ld   bc,$0020
999e: ed b0        ldir
99a0: 3a 09 c8     ld   a,($C809)
99a3: 07           rlca
99a4: 30 06        jr   nc,$99AC
99a6: 21 55 35     ld   hl,$3555
99a9: 22 55 c2     ld   ($C255),hl
99ac: dd 21 ad c2  ld   ix,$C2AD
99b0: 11 10 00     ld   de,$0010
99b3: 21 b5 36     ld   hl,$36B5
99b6: 06 09        ld   b,$09
99b8: dd 36 03 00  ld   (ix+$03),$00
99bc: dd 75 08     ld   (ix+$08),l
99bf: dd 74 09     ld   (ix+$09),h
99c2: dd 36 0b 03  ld   (ix+$0b),$03
99c6: dd 36 0c 06  ld   (ix+$0c),$06
99ca: dd 36 0d 04  ld   (ix+$0d),$04
99ce: dd 36 0e 05  ld   (ix+$0e),$05
99d2: dd 19        add  ix,de
99d4: 10 e2        djnz $99B8
99d6: 06 0f        ld   b,$0F
99d8: 3a 1f c2     ld   a,($C21F)
99db: 0f           rrca
99dc: 38 17        jr   c,$99F5
99de: 21 40 c0     ld   hl,$C040
99e1: cb d6        set  2,(hl)
99e3: 21 d7 1e     ld   hl,$1ED7
99e6: 22 5d c2     ld   ($C25D),hl
99e9: 3e 40        ld   a,$40
99eb: 32 62 c2     ld   ($C262),a
99ee: dd 21 4d c2  ld   ix,$C24D
99f2: c3 06 1c     jp   $1C06
99f5: 3e 02        ld   a,$02
99f7: 32 21 c2     ld   ($C221),a
99fa: 3e 01        ld   a,$01
99fc: cd 15 08     call $0815
99ff: 3e 17        ld   a,$17
9a01: c3 a6 04     jp   $04A6
9a04: 3a 20 c2     ld   a,($C220)
9a07: 3c           inc  a
9a08: 28 14        jr   z,$9A1E
9a0a: fe 04        cp   $04
9a0c: 38 04        jr   c,$9A12
9a0e: 01 1e 1a     ld   bc,$1A1E
9a11: c5           push bc
9a12: 3d           dec  a
9a13: 4f           ld   c,a
9a14: 07           rlca
9a15: 81           add  a,c
9a16: 4f           ld   c,a
9a17: 06 00        ld   b,$00
9a19: 21 63 1e     ld   hl,$1E63
9a1c: 09           add  hl,bc
9a1d: e9           jp   (hl)
9a1e: 21 40 c0     ld   hl,$C040
9a21: cb 46        bit  0,(hl)
9a23: ca 8d 19     jp   z,$198D
9a26: cd 1a 25     call $251A
9a29: cd 8f 21     call $218F
9a2c: cd 54 24     call $2454
9a2f: dd 21 4d c2  ld   ix,$C24D
9a33: dd cb 06 5e  bit  3,(ix+$06)
9a37: c0           ret  nz
9a38: 3a 1f c2     ld   a,($C21F)
9a3b: 0f           rrca
9a3c: 38 0e        jr   c,$9A4C
9a3e: dd cb 06 be  res  7,(ix+$06)
9a42: 21 62 c2     ld   hl,$C262
9a45: 7e           ld   a,(hl)
9a46: fe 40        cp   $40
9a48: d2 06 1c     jp   nc,$1C06
9a4b: 34           inc  (hl)
9a4c: 21 53 c2     ld   hl,$C253
9a4f: 7e           ld   a,(hl)
9a50: cb 77        bit  6,a
9a52: 28 54        jr   z,$9AA8
9a54: 36 08        ld   (hl),$08
9a56: af           xor  a
9a57: 32 6a c2     ld   ($C26A),a
9a5a: 3e 0e        ld   a,$0E
9a5c: 32 50 c2     ld   ($C250),a
9a5f: 3e f3        ld   a,$F3
9a61: cd 7a 04     call $047A
9a64: 11 08 0e     ld   de,$0E08
9a67: dd 21 7d c2  ld   ix,$C27D
9a6b: dd cb 06 6e  bit  5,(ix+$06)
9a6f: 20 06        jr   nz,$9A77
9a71: dd cb 06 76  bit  6,(ix+$06)
9a75: 28 0d        jr   z,$9A84
9a77: dd 72 03     ld   (ix+$03),d
9a7a: dd 73 06     ld   (ix+$06),e
9a7d: d5           push de
9a7e: 3e 03        ld   a,$03
9a80: cd cf 04     call $04CF
9a83: d1           pop  de
9a84: dd cb 16 6e  bit  5,(ix+$16)
9a88: 20 06        jr   nz,$9A90
9a8a: dd cb 06 76  bit  6,(ix+$06)
9a8e: 28 0b        jr   z,$9A9B
9a90: dd 72 13     ld   (ix+$13),d
9a93: dd 73 16     ld   (ix+$16),e
9a96: 3e 04        ld   a,$04
9a98: cd cf 04     call $04CF
9a9b: 3e fe        ld   a,$FE
9a9d: cd 15 08     call $0815
9aa0: 3e 11        ld   a,$11
9aa2: cd 15 08     call $0815
9aa5: c3 36 23     jp   $2336
9aa8: 3a 6a c2     ld   a,($C26A)
9aab: 0f           rrca
9aac: 4f           ld   c,a
9aad: 0f           rrca
9aae: 81           add  a,c
9aaf: 16 00        ld   d,$00
9ab1: 5f           ld   e,a
9ab2: 21 8f 1e     ld   hl,$1E8F
9ab5: 19           add  hl,de
9ab6: 22 5d c2     ld   ($C25D),hl
9ab9: cd 37 05     call $0537
9abc: e6 3f        and  $3F
9abe: 4f           ld   c,a
9abf: 3e 18        ld   a,$18
9ac1: 21 63 c2     ld   hl,$C263
9ac4: cb 61        bit  4,c
9ac6: 28 09        jr   z,$9AD1
9ac8: 34           inc  (hl)
9ac9: be           cp   (hl)
9aca: 30 06        jr   nc,$9AD2
9acc: dd cb 1f c6  set  0,(ix+$1f)
9ad0: af           xor  a
9ad1: 77           ld   (hl),a
9ad2: cb 69        bit  5,c
9ad4: 28 13        jr   z,$9AE9
9ad6: 21 6c c2     ld   hl,$C26C
9ad9: cb 4e        bit  1,(hl)
9adb: 20 0c        jr   nz,$9AE9
9add: 3a 21 c2     ld   a,($C221)
9ae0: b7           or   a
9ae1: 28 06        jr   z,$9AE9
9ae3: cb ce        set  1,(hl)
9ae5: af           xor  a
9ae6: 32 47 c3     ld   ($C347),a
9ae9: 21 4e c2     ld   hl,$C24E
9aec: 7e           ld   a,(hl)
9aed: 17           rla
9aee: 23           inc  hl
9aef: 7e           ld   a,(hl)
9af0: 17           rla
9af1: 23           inc  hl
9af2: 23           inc  hl
9af3: fe f8        cp   $F8
9af5: 38 04        jr   c,$9AFB
9af7: cb 81        res  0,c
9af9: 18 06        jr   $9B01
9afb: fe 11        cp   $11
9afd: 30 02        jr   nc,$9B01
9aff: cb 91        res  2,c
9b01: 7e           ld   a,(hl)
9b02: 17           rla
9b03: 23           inc  hl
9b04: 7e           ld   a,(hl)
9b05: 17           rla
9b06: 06 e0        ld   b,$E0
9b08: 21 93 c2     ld   hl,$C293
9b0b: cb 6e        bit  5,(hl)
9b0d: 28 02        jr   z,$9B11
9b0f: 06 d0        ld   b,$D0
9b11: b8           cp   b
9b12: 38 04        jr   c,$9B18
9b14: cb 89        res  1,c
9b16: 18 10        jr   $9B28
9b18: 06 11        ld   b,$11
9b1a: 21 83 c2     ld   hl,$C283
9b1d: cb 6e        bit  5,(hl)
9b1f: 28 02        jr   z,$9B23
9b21: 06 21        ld   b,$21
9b23: b8           cp   b
9b24: 30 02        jr   nc,$9B28
9b26: cb 99        res  3,c
9b28: 79           ld   a,c
9b29: e6 0f        and  $0F
9b2b: 28 0e        jr   z,$9B3B
9b2d: 21 eb 1e     ld   hl,$1EEB
9b30: 5f           ld   e,a
9b31: 16 00        ld   d,$00
9b33: 19           add  hl,de
9b34: 7e           ld   a,(hl)
9b35: 32 54 c2     ld   ($C254),a
9b38: cd b6 33     call $33B6
9b3b: dd e5        push ix
9b3d: cd 19 23     call $2319
9b40: dd e1        pop  ix
9b42: 06 03        ld   b,$03
9b44: 3a 40 c0     ld   a,($C040)
9b47: e6 0c        and  $0C
9b49: 28 0e        jr   z,$9B59
9b4b: 3a 60 c2     ld   a,($C260)
9b4e: 04           inc  b
9b4f: fe 90        cp   $90
9b51: 30 06        jr   nc,$9B59
9b53: 05           dec  b
9b54: fe 60        cp   $60
9b56: 30 01        jr   nc,$9B59
9b58: 05           dec  b
9b59: 21 5f c2     ld   hl,$C25F
9b5c: 7e           ld   a,(hl)
9b5d: 34           inc  (hl)
9b5e: b8           cp   b
9b5f: 38 02        jr   c,$9B63
9b61: af           xor  a
9b62: 77           ld   (hl),a
9b63: 87           add  a,a
9b64: 87           add  a,a
9b65: 5f           ld   e,a
9b66: 16 00        ld   d,$00
9b68: fd 2a 5d c2  ld   iy,($C25D)
9b6c: fd 19        add  iy,de
9b6e: dd 7e 05     ld   a,(ix+$05)
9b71: fe 74        cp   $74
9b73: 30 29        jr   nc,$9B9E
9b75: 3a d6 c0     ld   a,($C0D6)
9b78: 0f           rrca
9b79: 30 07        jr   nc,$9B82
9b7b: 3e f3        ld   a,$F3
9b7d: cd 7a 04     call $047A
9b80: 18 1c        jr   $9B9E
9b82: 01 00 08     ld   bc,$0800
9b85: 3a 40 c0     ld   a,($C040)
9b88: e6 02        and  $02
9b8a: c4 0c 1e     call nz,$1E0C
9b8d: 2a 4e c2     ld   hl,($C24E)
9b90: ed 42        sbc  hl,bc
9b92: eb           ex   de,hl
9b93: 2a 51 c2     ld   hl,($C251)
9b96: 09           add  hl,bc
9b97: 06 00        ld   b,$00
9b99: 0e 3c        ld   c,$3C
9b9b: 3e f3        ld   a,$F3
9b9d: cf           rst  $08
9b9e: dd 4e 01     ld   c,(ix+$01)
9ba1: dd 46 02     ld   b,(ix+$02)
9ba4: 2a f7 c1     ld   hl,($C1F7)
9ba7: 09           add  hl,bc
9ba8: 29           add  hl,hl
9ba9: 5c           ld   e,h
9baa: 16 00        ld   d,$00
9bac: cb 12        rl   d
9bae: dd 4e 04     ld   c,(ix+$04)
9bb1: dd 46 05     ld   b,(ix+$05)
9bb4: 2a ff c1     ld   hl,($C1FF)
9bb7: 09           add  hl,bc
9bb8: 29           add  hl,hl
9bb9: 7c           ld   a,h
9bba: 01 00 e0     ld   bc,$E000
9bbd: 61           ld   h,c
9bbe: dd 6e 0f     ld   l,(ix+$0f)
9bc1: 29           add  hl,hl
9bc2: 29           add  hl,hl
9bc3: 09           add  hl,bc
9bc4: 47           ld   b,a
9bc5: fd 4e 00     ld   c,(iy+$00)
9bc8: 71           ld   (hl),c
9bc9: 23           inc  hl
9bca: 73           ld   (hl),e
9bcb: 23           inc  hl
9bcc: dd 7e 03     ld   a,(ix+$03)
9bcf: b2           or   d
9bd0: 77           ld   (hl),a
9bd1: 23           inc  hl
9bd2: 70           ld   (hl),b
9bd3: 23           inc  hl
9bd4: fd 4e 01     ld   c,(iy+$01)
9bd7: 71           ld   (hl),c
9bd8: 23           inc  hl
9bd9: 73           ld   (hl),e
9bda: 23           inc  hl
9bdb: 77           ld   (hl),a
9bdc: 23           inc  hl
9bdd: 78           ld   a,b
9bde: c6 10        add  a,$10
9be0: 77           ld   (hl),a
9be1: 23           inc  hl
9be2: fd 4e 02     ld   c,(iy+$02)
9be5: 71           ld   (hl),c
9be6: 23           inc  hl
9be7: 7b           ld   a,e
9be8: d6 10        sub  $10
9bea: 5f           ld   e,a
9beb: 30 01        jr   nc,$9BEE
9bed: 15           dec  d
9bee: 73           ld   (hl),e
9bef: 23           inc  hl
9bf0: dd 7e 03     ld   a,(ix+$03)
9bf3: b2           or   d
9bf4: 77           ld   (hl),a
9bf5: 23           inc  hl
9bf6: 70           ld   (hl),b
9bf7: 23           inc  hl
9bf8: fd 4e 03     ld   c,(iy+$03)
9bfb: 71           ld   (hl),c
9bfc: 23           inc  hl
9bfd: 73           ld   (hl),e
9bfe: 23           inc  hl
9bff: 77           ld   (hl),a
9c00: 23           inc  hl
9c01: 78           ld   a,b
9c02: c6 10        add  a,$10
9c04: 77           ld   (hl),a
9c05: c9           ret
9c06: 21 40 c0     ld   hl,$C040
9c09: cb 4e        bit  1,(hl)
9c0b: 20 22        jr   nz,$9C2F
9c0d: cb ce        set  1,(hl)
9c0f: dd cb 06 be  res  7,(ix+$06)
9c13: dd 36 13 c0  ld   (ix+$13),$C0
9c17: cb 56        bit  2,(hl)
9c19: 21 95 34     ld   hl,$3495
9c1c: 22 55 c2     ld   ($C255),hl
9c1f: c0           ret  nz
9c20: 21 bf 1e     ld   hl,$1EBF
9c23: 22 5d c2     ld   ($C25D),hl
9c26: 21 00 00     ld   hl,$0000
9c29: 22 60 c2     ld   ($C260),hl
9c2c: c3 36 23     jp   $2336
9c2f: cb 56        bit  2,(hl)
9c31: c2 44 1d     jp   nz,$1D44
9c34: 11 50 3b     ld   de,$3B50
9c37: cb 5e        bit  3,(hl)
9c39: 20 2a        jr   nz,$9C65
9c3b: 3a 4f c2     ld   a,($C24F)
9c3e: e6 7f        and  $7F
9c40: 93           sub  e
9c41: 30 02        jr   nc,$9C45
9c43: ed 44        neg
9c45: fe 24        cp   $24
9c47: 30 35        jr   nc,$9C7E
9c49: 3a 52 c2     ld   a,($C252)
9c4c: e6 7f        and  $7F
9c4e: 92           sub  d
9c4f: 30 02        jr   nc,$9C53
9c51: ed 44        neg
9c53: fe 24        cp   $24
9c55: 30 27        jr   nc,$9C7E
9c57: cb de        set  3,(hl)
9c59: d9           exx
9c5a: 3e fe        ld   a,$FE
9c5c: cd 15 08     call $0815
9c5f: 3e 0f        ld   a,$0F
9c61: cd 15 08     call $0815
9c64: d9           exx
9c65: cb 66        bit  4,(hl)
9c67: 20 21        jr   nz,$9C8A
9c69: e5           push hl
9c6a: dd 6e 02     ld   l,(ix+$02)
9c6d: dd 66 05     ld   h,(ix+$05)
9c70: b7           or   a
9c71: ed 52        sbc  hl,de
9c73: e1           pop  hl
9c74: 20 08        jr   nz,$9C7E
9c76: cb e6        set  4,(hl)
9c78: dd 36 04 80  ld   (ix+$04),$80
9c7c: 18 0c        jr   $9C8A
9c7e: e5           push hl
9c7f: eb           ex   de,hl
9c80: cd 06 33     call $3306
9c83: 32 54 c2     ld   ($C254),a
9c86: cd b6 33     call $33B6
9c89: e1           pop  hl
9c8a: cb 7e        bit  7,(hl)
9c8c: c2 19 1d     jp   nz,$1D19
9c8f: cb 76        bit  6,(hl)
9c91: 20 4f        jr   nz,$9CE2
9c93: cb 6e        bit  5,(hl)
9c95: 20 35        jr   nz,$9CCC
9c97: cb 5e        bit  3,(hl)
9c99: ca 42 1b     jp   z,$1B42
9c9c: dd 34 13     inc  (ix+$13)
9c9f: 3a 60 c2     ld   a,($C260)
9ca2: fe c0        cp   $C0
9ca4: c2 88 1d     jp   nz,$1D88
9ca7: cb ee        set  5,(hl)
9ca9: fd 21 e7 1e  ld   iy,$1EE7
9cad: cd 9e 1b     call $1B9E
9cb0: 3e f3        ld   a,$F3
9cb2: cd 7a 04     call $047A
9cb5: 3e fe        ld   a,$FE
9cb7: cd 15 08     call $0815
9cba: 3e 12        ld   a,$12
9cbc: cd 15 08     call $0815
9cbf: 3e 17        ld   a,$17
9cc1: cd cf 04     call $04CF
9cc4: 3e 17        ld   a,$17
9cc6: cd a6 04     call $04A6
9cc9: cd 1b 1e     call $1E1B
9ccc: dd 34 14     inc  (ix+$14)
9ccf: 3a 61 c2     ld   a,($C261)
9cd2: d6 ff        sub  $FF
9cd4: c0           ret  nz
9cd5: 32 65 c2     ld   ($C265),a
9cd8: 3e fe        ld   a,$FE
9cda: cd 15 08     call $0815
9cdd: 21 40 c0     ld   hl,$C040
9ce0: cb f6        set  6,(hl)
9ce2: 21 22 c2     ld   hl,$C222
9ce5: 7e           ld   a,(hl)
9ce6: b7           or   a
9ce7: 28 22        jr   z,$9D0B
9ce9: 11 07 00     ld   de,$0007
9cec: dd 34 18     inc  (ix+$18)
9cef: 3a 65 c2     ld   a,($C265)
9cf2: e6 01        and  $01
9cf4: c2 93 03     jp   nz,$0393
9cf7: 32 65 c2     ld   ($C265),a
9cfa: 35           dec  (hl)
9cfb: 1e 18        ld   e,$18
9cfd: cd 93 03     call $0393
9d00: 3a d6 c0     ld   a,($C0D6)
9d03: e6 02        and  $02
9d05: c0           ret  nz
9d06: 3e 10        ld   a,$10
9d08: c3 15 08     jp   $0815
9d0b: dd 34 18     inc  (ix+$18)
9d0e: 3a 65 c2     ld   a,($C265)
9d11: fe 60        cp   $60
9d13: d8           ret  c
9d14: 21 40 c0     ld   hl,$C040
9d17: cb fe        set  7,(hl)
9d19: af           xor  a
9d1a: 32 53 c2     ld   ($C253),a
9d1d: 32 6a c2     ld   ($C26A),a
9d20: cb d6        set  2,(hl)
9d22: 3e fe        ld   a,$FE
9d24: cd 15 08     call $0815
9d27: 3e 0e        ld   a,$0E
9d29: cd 15 08     call $0815
9d2c: 21 1f c2     ld   hl,$C21F
9d2f: cb 8e        res  1,(hl)
9d31: 3e 41        ld   a,$41
9d33: cd 5e 06     call $065E
9d36: 3e 42        ld   a,$42
9d38: cd 5e 06     call $065E
9d3b: 3e 43        ld   a,$43
9d3d: cd 5e 06     call $065E
9d40: af           xor  a
9d41: 32 2f c2     ld   ($C22F),a
9d44: 21 b3 1e     ld   hl,$1EB3
9d47: dd 35 13     dec  (ix+$13)
9d4a: 20 3f        jr   nz,$9D8B
9d4c: dd cb 06 fe  set  7,(ix+$06)
9d50: 06 01        ld   b,$01
9d52: 3a 6c c2     ld   a,($C26C)
9d55: e6 c0        and  $C0
9d57: 28 02        jr   z,$9D5B
9d59: 06 02        ld   b,$02
9d5b: 78           ld   a,b
9d5c: cd 15 08     call $0815
9d5f: 21 1f c2     ld   hl,$C21F
9d62: cb 8e        res  1,(hl)
9d64: 34           inc  (hl)
9d65: 23           inc  hl
9d66: 23           inc  hl
9d67: 36 02        ld   (hl),$02
9d69: 21 40 c0     ld   hl,$C040
9d6c: 36 01        ld   (hl),$01
9d6e: 21 8f 1e     ld   hl,$1E8F
9d71: 22 5d c2     ld   ($C25D),hl
9d74: 21 15 35     ld   hl,$3515
9d77: 3a 09 c8     ld   a,($C809)
9d7a: 07           rlca
9d7b: 30 03        jr   nc,$9D80
9d7d: 21 55 35     ld   hl,$3555
9d80: 22 55 c2     ld   ($C255),hl
9d83: dd 36 15 00  ld   (ix+$15),$00
9d87: c9           ret
9d88: 21 bf 1e     ld   hl,$1EBF
9d8b: dd 7e 13     ld   a,(ix+$13)
9d8e: 4f           ld   c,a
9d8f: e6 3f        and  $3F
9d91: c2 42 1b     jp   nz,$1B42
9d94: 57           ld   d,a
9d95: 79           ld   a,c
9d96: e6 c0        and  $C0
9d98: 0f           rrca
9d99: 0f           rrca
9d9a: 0f           rrca
9d9b: 5f           ld   e,a
9d9c: 0f           rrca
9d9d: 83           add  a,e
9d9e: 5f           ld   e,a
9d9f: 19           add  hl,de
9da0: 22 5d c2     ld   ($C25D),hl
9da3: c3 42 1b     jp   $1B42
9da6: 3e ff        ld   a,$FF
9da8: 06 08        ld   b,$08
9daa: 11 f0 ff     ld   de,$FFF0
9dad: 21 ac c6     ld   hl,$C6AC
9db0: cd 06 1e     call $1E06
9db3: 3e f4        ld   a,$F4
9db5: 32 5c c2     ld   ($C25C),a
9db8: 3e f2        ld   a,$F2
9dba: 06 08        ld   b,$08
9dbc: 21 2c c7     ld   hl,$C72C
9dbf: cd 06 1e     call $1E06
9dc2: 06 03        ld   b,$03
9dc4: 21 9c c2     ld   hl,$C29C
9dc7: cd 06 1e     call $1E06
9dca: 06 0a        ld   b,$0A
9dcc: 21 3c c3     ld   hl,$C33C
9dcf: cd 06 1e     call $1E06
9dd2: d6 03        sub  $03
9dd4: 32 4c c3     ld   ($C34C),a
9dd7: d6 08        sub  $08
9dd9: 01 05 0e     ld   bc,$0E05
9ddc: 1e e0        ld   e,$E0
9dde: 21 1c c6     ld   hl,$C61C
9de1: cd 00 1e     call $1E00
9de4: d6 20        sub  $20
9de6: 01 04 12     ld   bc,$1204
9de9: 1e f0        ld   e,$F0
9deb: 21 6c c4     ld   hl,$C46C
9dee: cd 00 1e     call $1E00
9df1: 3e 46        ld   a,$46
9df3: 21 30 c7     ld   hl,$C730
9df6: 11 06 00     ld   de,$0006
9df9: 06 14        ld   b,$14
9dfb: 77           ld   (hl),a
9dfc: 19           add  hl,de
9dfd: 10 fc        djnz $9DFB
9dff: c9           ret
9e00: 91           sub  c
9e01: 77           ld   (hl),a
9e02: 19           add  hl,de
9e03: 10 fb        djnz $9E00
9e05: c9           ret
9e06: 77           ld   (hl),a
9e07: 3d           dec  a
9e08: 19           add  hl,de
9e09: 10 fb        djnz $9E06
9e0b: c9           ret
9e0c: 3a 60 c2     ld   a,($C260)
9e0f: 2f           cpl
9e10: e6 f0        and  $F0
9e12: 0f           rrca
9e13: 0f           rrca
9e14: 0f           rrca
9e15: 0f           rrca
9e16: 1f           rra
9e17: cb 19        rr   c
9e19: 47           ld   b,a
9e1a: c9           ret
9e1b: 3e 34        ld   a,$34
9e1d: cd 5e 06     call $065E
9e20: 21 21 c2     ld   hl,$C221
9e23: 7e           ld   a,(hl)
9e24: e5           push hl
9e25: c6 36        add  a,$36
9e27: cd 5e 06     call $065E
9e2a: 0e 00        ld   c,$00
9e2c: 3e 39        ld   a,$39
9e2e: dd 46 1f     ld   b,(ix+$1f)
9e31: cb 78        bit  7,b
9e33: 28 02        jr   z,$9E37
9e35: 3c           inc  a
9e36: 0c           inc  c
9e37: cb 70        bit  6,b
9e39: 28 02        jr   z,$9E3D
9e3b: 3c           inc  a
9e3c: 0c           inc  c
9e3d: c5           push bc
9e3e: cd 5e 06     call $065E
9e41: c1           pop  bc
9e42: e1           pop  hl
9e43: 7e           ld   a,(hl)
9e44: 81           add  a,c
9e45: f5           push af
9e46: 07           rlca
9e47: 07           rlca
9e48: 4f           ld   c,a
9e49: 07           rlca
9e4a: 07           rlca
9e4b: 81           add  a,c
9e4c: 23           inc  hl
9e4d: 77           ld   (hl),a
9e4e: f1           pop  af
9e4f: b7           or   a
9e50: 28 0c        jr   z,$9E5E
9e52: c6 3b        add  a,$3B
9e54: f5           push af
9e55: 3e 35        ld   a,$35
9e57: cd 5e 06     call $065E
9e5a: f1           pop  af
9e5b: c3 5e 06     jp   $065E
9e5e: 3e 40        ld   a,$40
9e60: c3 5e 06     jp   $065E
9e63: c3 aa 1f     jp   $1FAA
9e66: c3 14 20     jp   $2014
9e69: c3 5b 20     jp   $205B
9e6c: c3 98 20     jp   $2098
9e6f: 00           nop
9e70: 00           nop
9e71: 21 00 00     ld   hl,$0000
9e74: 3c           inc  a
9e75: 80           add  a,b
9e76: 00           nop
9e77: 15           dec  d
9e78: 35           dec  (hl)
9e79: 00           nop
9e7a: 06 05        ld   b,$05
9e7c: 03           inc  bc
9e7d: 03           inc  bc
9e7e: f4 8f 1e     call p,$1E8F
9e81: 00           nop
9e82: 00           nop
9e83: 00           nop
9e84: 00           nop
9e85: 20 00        jr   nz,$9E87
9e87: 00           nop
9e88: 00           nop
9e89: 00           nop
9e8a: 00           nop
9e8b: 00           nop
9e8c: 00           nop
9e8d: 00           nop
9e8e: 00           nop
9e8f: 00           nop
9e90: 01 02 03     ld   bc,$0302
9e93: 04           inc  b
9e94: 05           dec  b
9e95: 06 07        ld   b,$07
9e97: 08           ex   af,af'
9e98: 09           add  hl,bc
9e99: 0a           ld   a,(bc)
9e9a: 0b           dec  bc
9e9b: 00           nop
9e9c: 2b           dec  hl
9e9d: 02           ld   (bc),a
9e9e: 03           inc  bc
9e9f: 04           inc  b
9ea0: 2c           inc  l
9ea1: 06 07        ld   b,$07
9ea3: 08           ex   af,af'
9ea4: 2d           dec  l
9ea5: 0a           ld   a,(bc)
9ea6: 0b           dec  bc
9ea7: 28 01        jr   z,$9EAA
9ea9: 02           ld   (bc),a
9eaa: 03           inc  bc
9eab: 29           add  hl,hl
9eac: 05           dec  b
9ead: 06 07        ld   b,$07
9eaf: 2a 09 0a     ld   hl,($0A09)
9eb2: 0b           dec  bc
9eb3: 28 2b        jr   z,$9EE0
9eb5: 02           ld   (bc),a
9eb6: 03           inc  bc
9eb7: 29           add  hl,hl
9eb8: 2c           inc  l
9eb9: 06 07        ld   b,$07
9ebb: 2a 2d 0a     ld   hl,($0A2D)
9ebe: 0b           dec  bc
9ebf: 0c           inc  c
9ec0: 0d           dec  c
9ec1: 0e 0f        ld   c,$0F
9ec3: 10 11        djnz $9ED6
9ec5: 12           ld   (de),a
9ec6: 13           inc  de
9ec7: 10 11        djnz $9EDA
9ec9: 12           ld   (de),a
9eca: 13           inc  de
9ecb: 14           inc  d
9ecc: 15           dec  d
9ecd: 16 17        ld   d,$17
9ecf: 18 19        jr   $9EEA
9ed1: 1a           ld   a,(de)
9ed2: 1b           dec  de
9ed3: 18 19        jr   $9EEE
9ed5: 1a           ld   a,(de)
9ed6: 1b           dec  de
9ed7: 1c           inc  e
9ed8: 1d           dec  e
9ed9: 1e 1f        ld   e,$1F
9edb: 20 21        jr   nz,$9EFE
9edd: 22 23 20     ld   ($2023),hl
9ee0: 21 22 23     ld   hl,$2322
9ee3: 1c           inc  e
9ee4: 1d           dec  e
9ee5: 1e 1f        ld   e,$1F
9ee7: 24           inc  h
9ee8: 25           dec  h
9ee9: 26 27        ld   h,$27
9eeb: 00           nop
9eec: 00           nop
9eed: 08           ex   af,af'
9eee: 04           inc  b
9eef: 10 00        djnz $9EF1
9ef1: 0c           inc  c
9ef2: 04           inc  b
9ef3: 18 1c        jr   $9F11
9ef5: 08           ex   af,af'
9ef6: 04           inc  b
9ef7: 14           inc  d
9ef8: 1c           inc  e
9ef9: 0c           inc  c
9efa: 04           inc  b
9efb: 11 00 3c     ld   de,$3C00
9efe: 21 4d c2     ld   hl,$C24D
9f01: cb 46        bit  0,(hl)
9f03: 20 30        jr   nz,$9F35
9f05: 34           inc  (hl)
9f06: 21 00 1c     ld   hl,$1C00
9f09: 01 d5 03     ld   bc,$03D5
9f0c: 3e 01        ld   a,$01
9f0e: c5           push bc
9f0f: e5           push hl
9f10: 06 0a        ld   b,$0A
9f12: f5           push af
9f13: c5           push bc
9f14: d5           push de
9f15: e5           push hl
9f16: 06 44        ld   b,$44
9f18: cf           rst  $08
9f19: e1           pop  hl
9f1a: 11 00 08     ld   de,$0800
9f1d: 19           add  hl,de
9f1e: d1           pop  de
9f1f: c1           pop  bc
9f20: 0c           inc  c
9f21: f1           pop  af
9f22: 3c           inc  a
9f23: 10 ed        djnz $9F12
9f25: 21 00 f8     ld   hl,$F800
9f28: 19           add  hl,de
9f29: eb           ex   de,hl
9f2a: e1           pop  hl
9f2b: c1           pop  bc
9f2c: 08           ex   af,af'
9f2d: 3e 0a        ld   a,$0A
9f2f: 81           add  a,c
9f30: 4f           ld   c,a
9f31: 08           ex   af,af'
9f32: 10 da        djnz $9F0E
9f34: c9           ret
9f35: dd 21 90 1f  ld   ix,$1F90
9f39: 3a d6 c0     ld   a,($C0D6)
9f3c: 0f           rrca
9f3d: 30 04        jr   nc,$9F43
9f3f: dd 21 9d 1f  ld   ix,$1F9D
9f43: 21 00 14     ld   hl,$1400
9f46: af           xor  a
9f47: 06 0b        ld   b,$0B
9f49: cd 71 1f     call $1F71
9f4c: 11 00 34     ld   de,$3400
9f4f: 21 00 5c     ld   hl,$5C00
9f52: 3e 13        ld   a,$13
9f54: 06 02        ld   b,$02
9f56: cd 71 1f     call $1F71
9f59: 3a d6 c0     ld   a,($C0D6)
9f5c: 0f           rrca
9f5d: d0           ret  nc
9f5e: af           xor  a
9f5f: cd 7a 04     call $047A
9f62: 3e 01        ld   a,$01
9f64: cd 7a 04     call $047A
9f67: 3e 07        ld   a,$07
9f69: cd 7a 04     call $047A
9f6c: 3e 08        ld   a,$08
9f6e: c3 7a 04     jp   $047A
9f71: f5           push af
9f72: c5           push bc
9f73: d5           push de
9f74: e5           push hl
9f75: 06 44        ld   b,$44
9f77: dd 4e 00     ld   c,(ix+$00)
9f7a: cf           rst  $08
9f7b: e1           pop  hl
9f7c: 11 00 08     ld   de,$0800
9f7f: 19           add  hl,de
9f80: d1           pop  de
9f81: c1           pop  bc
9f82: f1           pop  af
9f83: 3c           inc  a
9f84: dd 23        inc  ix
9f86: 10 e9        djnz $9F71
9f88: c9           ret
9f89: af           xor  a
9f8a: 32 4d c2     ld   ($C24D),a
9f8d: c3 91 04     jp   $0491
9f90: d4 d5 d6     call nc,$D6D5
9f93: d7           rst  $10
9f94: d8           ret  c
9f95: d9           exx
9f96: da db dc     jp   c,$DCDB
9f99: dd           db   $dd
9f9a: de e7        sbc  a,$E7
9f9c: e8           ret  pe
9f9d: d4 d5 d4     call nc,$D4D5
9fa0: d5           push de
9fa1: f3           di
9fa2: db dc        in   a,($DC)
9fa4: db dc        in   a,($DC)
9fa6: f4 f5 f6     call p,$F6F5
9fa9: f7           rst  $30
9faa: 3a f3 c5     ld   a,($C5F3)
9fad: 0f           rrca
9fae: 38 37        jr   c,$9FE7
9fb0: 3e 13        ld   a,$13
9fb2: cd 15 08     call $0815
9fb5: 21 4b 21     ld   hl,$214B
9fb8: 11 ed c5     ld   de,$C5ED
9fbb: 01 0a 00     ld   bc,$000A
9fbe: ed b0        ldir
9fc0: 11 0d c6     ld   de,$C60D
9fc3: 0e 0a        ld   c,$0A
9fc5: ed b0        ldir
9fc7: 11 2d c6     ld   de,$C62D
9fca: 06 04        ld   b,$04
9fcc: c5           push bc
9fcd: 01 0a 00     ld   bc,$000A
9fd0: ed b0        ldir
9fd2: 3e 06        ld   a,$06
9fd4: 83           add  a,e
9fd5: 5f           ld   e,a
9fd6: 7a           ld   a,d
9fd7: ce 00        adc  a,$00
9fd9: 57           ld   d,a
9fda: c1           pop  bc
9fdb: 10 ef        djnz $9FCC
9fdd: 11 4d c2     ld   de,$C24D
9fe0: 21 6f 1e     ld   hl,$1E6F
9fe3: 0e 08        ld   c,$08
9fe5: ed b0        ldir
9fe7: dd 21 ed c5  ld   ix,$C5ED
9feb: 3a ef c5     ld   a,($C5EF)
9fee: 07           rlca
9fef: 38 10        jr   c,$A001
9ff1: fe 50        cp   $50
9ff3: 38 0c        jr   c,$A001
9ff5: dd 34 0b     inc  (ix+$0b)
9ff8: dd 7e 0b     ld   a,(ix+$0b)
9ffb: fe 20        cp   $20
9ffd: d2 2f 21     jp   nc,$212F
a000: c9           ret
a001: cd b6 33     call $33B6
a004: dd 21 0d c6  ld   ix,$C60D
a008: cd b6 33     call $33B6
a00b: cd f3 20     call $20F3
a00e: cd 19 21     call $2119
a011: c3 06 21     jp   $2106
a014: dd 21 2d c6  ld   ix,$C62D
a018: 21 f3 c5     ld   hl,$C5F3
a01b: cb 4e        bit  1,(hl)
a01d: 20 2c        jr   nz,$A04B
a01f: cb ce        set  1,(hl)
a021: 3e 18        ld   a,$18
a023: 32 34 c6     ld   ($C634),a
a026: 32 44 c6     ld   ($C644),a
a029: 3e 08        ld   a,$08
a02b: 32 54 c6     ld   ($C654),a
a02e: 32 64 c6     ld   ($C664),a
a031: 21 55 34     ld   hl,$3455
a034: 22 35 c6     ld   ($C635),hl
a037: 22 45 c6     ld   ($C645),hl
a03a: 22 55 c6     ld   ($C655),hl
a03d: 22 65 c6     ld   ($C665),hl
a040: fd 21 e7 1e  ld   iy,$1EE7
a044: dd 21 4d c2  ld   ix,$C24D
a048: cd 9e 1b     call $1B9E
a04b: 21 f9 c5     ld   hl,$C5F9
a04e: 7e           ld   a,(hl)
a04f: fe 28        cp   $28
a051: d2 2f 21     jp   nc,$212F
a054: 34           inc  (hl)
a055: cd f3 20     call $20F3
a058: c3 06 21     jp   $2106
a05b: 21 f7 c5     ld   hl,$C5F7
a05e: 34           inc  (hl)
a05f: 7e           ld   a,(hl)
a060: fe 60        cp   $60
a062: 38 20        jr   c,$A084
a064: cd 2f 21     call $212F
a067: 21 2d c6     ld   hl,$C62D
a06a: 11 ad c6     ld   de,$C6AD
a06d: 06 04        ld   b,$04
a06f: c5           push bc
a070: 01 0f 00     ld   bc,$000F
a073: ed b0        ldir
a075: 23           inc  hl
a076: 13           inc  de
a077: c1           pop  bc
a078: 10 f5        djnz $A06F
a07a: cd 34 21     call $2134
a07d: dd 21 ad c6  ld   ix,$C6AD
a081: c3 0a 21     jp   $210A
a084: e6 1f        and  $1F
a086: c0           ret  nz
a087: 21 2d c6     ld   hl,$C62D
a08a: 11 10 00     ld   de,$0010
a08d: 06 04        ld   b,$04
a08f: 3e 04        ld   a,$04
a091: 86           add  a,(hl)
a092: 77           ld   (hl),a
a093: 19           add  hl,de
a094: 10 f9        djnz $A08F
a096: 18 6e        jr   $A106
a098: dd 21 ed c5  ld   ix,$C5ED
a09c: cd 9b 33     call $339B
a09f: dd 21 0d c6  ld   ix,$C60D
a0a3: cd 9b 33     call $339B
a0a6: dd 21 ad c6  ld   ix,$C6AD
a0aa: 06 04        ld   b,$04
a0ac: 11 10 00     ld   de,$0010
a0af: d9           exx
a0b0: cd 9b 33     call $339B
a0b3: d9           exx
a0b4: dd 19        add  ix,de
a0b6: 10 f7        djnz $A0AF
a0b8: 3a ef c5     ld   a,($C5EF)
a0bb: 07           rlca
a0bc: 30 2c        jr   nc,$A0EA
a0be: fe f0        cp   $F0
a0c0: 30 28        jr   nc,$A0EA
a0c2: dd 21 ed c5  ld   ix,$C5ED
a0c6: dd 36 06 00  ld   (ix+$06),$00
a0ca: cd 31 04     call $0431
a0cd: dd 21 0d c6  ld   ix,$C60D
a0d1: dd 36 06 00  ld   (ix+$06),$00
a0d5: cd 31 04     call $0431
a0d8: dd 21 ad c6  ld   ix,$C6AD
a0dc: cd 38 21     call $2138
a0df: 3e ff        ld   a,$FF
a0e1: 32 20 c2     ld   ($C220),a
a0e4: 3e 17        ld   a,$17
a0e6: cd a6 04     call $04A6
a0e9: c9           ret
a0ea: cd 19 21     call $2119
a0ed: dd 21 ad c6  ld   ix,$C6AD
a0f1: 18 17        jr   $A10A
a0f3: dd 21 2d c6  ld   ix,$C62D
a0f7: 06 04        ld   b,$04
a0f9: 11 10 00     ld   de,$0010
a0fc: d9           exx
a0fd: cd b6 33     call $33B6
a100: d9           exx
a101: dd 19        add  ix,de
a103: 10 f7        djnz $A0FC
a105: c9           ret
a106: dd 21 2d c6  ld   ix,$C62D
a10a: 06 04        ld   b,$04
a10c: 11 10 00     ld   de,$0010
a10f: d9           exx
a110: cd 02 04     call $0402
a113: d9           exx
a114: dd 19        add  ix,de
a116: 10 f7        djnz $A10F
a118: c9           ret
a119: dd 21 ed c5  ld   ix,$C5ED
a11d: fd 21 87 21  ld   iy,$2187
a121: cd 9e 1b     call $1B9E
a124: dd 21 0d c6  ld   ix,$C60D
a128: fd 21 8b 21  ld   iy,$218B
a12c: c3 9e 1b     jp   $1B9E
a12f: 21 20 c2     ld   hl,$C220
a132: 34           inc  (hl)
a133: c9           ret
a134: dd 21 2d c6  ld   ix,$C62D
a138: 11 10 00     ld   de,$0010
a13b: 01 00 04     ld   bc,$0400
a13e: d9           exx
a13f: cd 62 04     call $0462
a142: d9           exx
a143: dd 71 06     ld   (ix+$06),c
a146: dd 19        add  ix,de
a148: 10 f4        djnz $A13E
a14a: c9           ret
a14b: 00           nop
a14c: 00           nop
a14d: f8           ret  m
a14e: 44           ld   b,h
a14f: 00           nop
a150: 40           ld   b,b
a151: 01 00 b5     ld   bc,$B500
a154: 34           inc  (hl)
a155: 00           nop
a156: 00           nop
a157: f0           ret  p
a158: 44           ld   b,h
a159: 00           nop
a15a: 40           ld   b,b
a15b: 01 00 b5     ld   bc,$B500
a15e: 34           inc  (hl)
a15f: 46           ld   b,(hl)
a160: 00           nop
a161: f4 42 80     call p,$8042
a164: 38 01        jr   c,$A167
a166: 00           nop
a167: b5           or   l
a168: 34           inc  (hl)
a169: 47           ld   b,a
a16a: 00           nop
a16b: ec 42 80     call pe,$8042
a16e: 38 01        jr   c,$A171
a170: 00           nop
a171: b5           or   l
a172: 34           inc  (hl)
a173: 48           ld   c,b
a174: 00           nop
a175: f4 42 80     call p,$8042
a178: 40           ld   b,b
a179: 01 00 b5     ld   bc,$B500
a17c: 34           inc  (hl)
a17d: 49           ld   c,c
a17e: 00           nop
a17f: ec 42 80     call pe,$8042
a182: 40           ld   b,b
a183: 01 00 b5     ld   bc,$B500
a186: 34           inc  (hl)
a187: 40           ld   b,b
a188: 43           ld   b,e
a189: 41           ld   b,c
a18a: 44           ld   b,h
a18b: 41           ld   b,c
a18c: 44           ld   b,h
a18d: 42           ld   b,d
a18e: 45           ld   b,l
a18f: 3a 6c c2     ld   a,($C26C)
a192: 0f           rrca
a193: d2 2f 22     jp   nc,$222F
a196: 21 b3 c2     ld   hl,$C2B3
a199: 06 03        ld   b,$03
a19b: 11 10 00     ld   de,$0010
a19e: cb 46        bit  0,(hl)
a1a0: 20 06        jr   nz,$A1A8
a1a2: 19           add  hl,de
a1a3: 10 f9        djnz $A19E
a1a5: c3 2a 22     jp   $222A
a1a8: 34           inc  (hl)
a1a9: e5           push hl
a1aa: dd e1        pop  ix
a1ac: 21 69 c2     ld   hl,$C269
a1af: 3a 6c c2     ld   a,($C26C)
a1b2: 07           rlca
a1b3: 30 16        jr   nc,$A1CB
a1b5: dd 34 30     inc  (ix+$30)
a1b8: dd 72 34     ld   (ix+$34),d
a1bb: 01 30 00     ld   bc,$0030
a1be: cb 7e        bit  7,(hl)
a1c0: 28 03        jr   z,$A1C5
a1c2: 01 32 18     ld   bc,$1832
a1c5: dd 71 2a     ld   (ix+$2a),c
a1c8: dd 70 31     ld   (ix+$31),b
a1cb: 07           rlca
a1cc: 30 16        jr   nc,$A1E4
a1ce: dd 34 60     inc  (ix+$60)
a1d1: dd 72 64     ld   (ix+$64),d
a1d4: 01 30 00     ld   bc,$0030
a1d7: cb 76        bit  6,(hl)
a1d9: 28 03        jr   z,$A1DE
a1db: 01 33 08     ld   bc,$0833
a1de: dd 71 5a     ld   (ix+$5a),c
a1e1: dd 70 61     ld   (ix+$61),b
a1e4: dd 36 fa 30  ld   (ix-$06),$30
a1e8: dd 72 04     ld   (ix+$04),d
a1eb: 21 2f c2     ld   hl,$C22F
a1ee: 34           inc  (hl)
a1ef: 3e 0b        ld   a,$0B
a1f1: cd 15 08     call $0815
a1f4: 3a 6c c2     ld   a,($C26C)
a1f7: e6 c0        and  $C0
a1f9: 28 2f        jr   z,$A22A
a1fb: 11 fa ff     ld   de,$FFFA
a1fe: dd 19        add  ix,de
a200: dd e5        push ix
a202: e1           pop  hl
a203: 23           inc  hl
a204: 7e           ld   a,(hl)
a205: dd 77 31     ld   (ix+$31),a
a208: dd 77 61     ld   (ix+$61),a
a20b: 23           inc  hl
a20c: 7e           ld   a,(hl)
a20d: d6 03        sub  $03
a20f: dd 77 32     ld   (ix+$32),a
a212: dd 77 62     ld   (ix+$62),a
a215: 23           inc  hl
a216: 23           inc  hl
a217: 7e           ld   a,(hl)
a218: dd 77 34     ld   (ix+$34),a
a21b: dd 77 64     ld   (ix+$64),a
a21e: 23           inc  hl
a21f: 7e           ld   a,(hl)
a220: d6 0c        sub  $0C
a222: dd 77 35     ld   (ix+$35),a
a225: c6 18        add  a,$18
a227: dd 77 65     ld   (ix+$65),a
a22a: 21 6c c2     ld   hl,$C26C
a22d: cb 86        res  0,(hl)
a22f: 06 09        ld   b,$09
a231: dd 21 ad c2  ld   ix,$C2AD
a235: c5           push bc
a236: dd 7e 06     ld   a,(ix+$06)
a239: cb 5f        bit  3,a
a23b: 20 05        jr   nz,$A242
a23d: e6 c2        and  $C2
a23f: c4 a9 22     call nz,$22A9
a242: 11 10 00     ld   de,$0010
a245: dd 19        add  ix,de
a247: c1           pop  bc
a248: 10 eb        djnz $A235
a24a: 3a 53 c2     ld   a,($C253)
a24d: cb 7f        bit  7,a
a24f: c8           ret  z
a250: 4f           ld   c,a
a251: 21 b3 c2     ld   hl,$C2B3
a254: 11 10 00     ld   de,$0010
a257: 06 03        ld   b,$03
a259: cb 46        bit  0,(hl)
a25b: c0           ret  nz
a25c: 19           add  hl,de
a25d: 10 fa        djnz $A259
a25f: 06 03        ld   b,$03
a261: 1e 10        ld   e,$10
a263: ed 52        sbc  hl,de
a265: e5           push hl
a266: 7e           ld   a,(hl)
a267: b7           or   a
a268: 20 08        jr   nz,$A272
a26a: 1e 30        ld   e,$30
a26c: 19           add  hl,de
a26d: b6           or   (hl)
a26e: 20 02        jr   nz,$A272
a270: 19           add  hl,de
a271: b6           or   (hl)
a272: e1           pop  hl
a273: 28 03        jr   z,$A278
a275: 10 ea        djnz $A261
a277: c9           ret
a278: 34           inc  (hl)
a279: e5           push hl
a27a: dd e1        pop  ix
a27c: dd 36 fa 2e  ld   (ix-$06),$2E
a280: 3a 6c c2     ld   a,($C26C)
a283: 07           rlca
a284: 30 03        jr   nc,$A289
a286: dd 34 30     inc  (ix+$30)
a289: 07           rlca
a28a: d0           ret  nc
a28b: dd 34 60     inc  (ix+$60)
a28e: c9           ret
a28f: 21 4e c2     ld   hl,$C24E
a292: 7e           ld   a,(hl)
a293: dd 77 01     ld   (ix+$01),a
a296: 23           inc  hl
a297: 7e           ld   a,(hl)
a298: c6 04        add  a,$04
a29a: dd 77 02     ld   (ix+$02),a
a29d: 23           inc  hl
a29e: 23           inc  hl
a29f: 7e           ld   a,(hl)
a2a0: dd 77 04     ld   (ix+$04),a
a2a3: 23           inc  hl
a2a4: 7e           ld   a,(hl)
a2a5: dd 77 05     ld   (ix+$05),a
a2a8: c9           ret
a2a9: cb 77        bit  6,a
a2ab: 20 37        jr   nz,$A2E4
a2ad: e6 02        and  $02
a2af: 28 12        jr   z,$A2C3
a2b1: dd 7e 0a     ld   a,(ix+$0a)
a2b4: dd 34 0a     inc  (ix+$0a)
a2b7: fe 08        cp   $08
a2b9: 38 08        jr   c,$A2C3
a2bb: dd cb 06 fe  set  7,(ix+$06)
a2bf: dd cb 06 8e  res  1,(ix+$06)
a2c3: dd 7e 02     ld   a,(ix+$02)
a2c6: fe 8d        cp   $8D
a2c8: 30 1a        jr   nc,$A2E4
a2ca: dd 7e 05     ld   a,(ix+$05)
a2cd: fe 78        cp   $78
a2cf: 30 13        jr   nc,$A2E4
a2d1: 11 0a 00     ld   de,$000A
a2d4: dd 7e 0a     ld   a,(ix+$0a)
a2d7: fe 20        cp   $20
a2d9: 28 33        jr   z,$A30E
a2db: dd 34 0a     inc  (ix+$0a)
a2de: cd b6 33     call $33B6
a2e1: c3 02 04     jp   $0402
a2e4: dd 36 06 00  ld   (ix+$06),$00
a2e8: c3 62 04     jp   $0462
a2eb: 11 0a 00     ld   de,$000A
a2ee: dd cb 36 7e  bit  7,(ix+$36)
a2f2: 28 0a        jr   z,$A2FE
a2f4: dd 73 36     ld   (ix+$36),e
a2f7: dd 36 33 0e  ld   (ix+$33),$0E
a2fb: dd 72 3a     ld   (ix+$3a),d
a2fe: dd cb 66 7e  bit  7,(ix+$66)
a302: 28 0a        jr   z,$A30E
a304: dd 73 66     ld   (ix+$66),e
a307: dd 36 63 0e  ld   (ix+$63),$0E
a30b: dd 72 6a     ld   (ix+$6a),d
a30e: dd 73 06     ld   (ix+$06),e
a311: dd 36 03 0e  ld   (ix+$03),$0E
a315: dd 72 0a     ld   (ix+$0a),d
a318: c9           ret
a319: dd 21 ad c2  ld   ix,$C2AD
a31d: 06 03        ld   b,$03
a31f: c5           push bc
a320: dd 7e 06     ld   a,(ix+$06)
a323: 0f           rrca
a324: 30 07        jr   nc,$A32D
a326: c1           pop  bc
a327: cd 8f 22     call $228F
a32a: c3 02 04     jp   $0402
a32d: 11 10 00     ld   de,$0010
a330: dd 19        add  ix,de
a332: c1           pop  bc
a333: 10 ea        djnz $A31F
a335: c9           ret
a336: dd 21 ad c2  ld   ix,$C2AD
a33a: 11 10 00     ld   de,$0010
a33d: 06 03        ld   b,$03
a33f: dd cb 06 46  bit  0,(ix+$06)
a343: 28 0c        jr   z,$A351
a345: dd 72 06     ld   (ix+$06),d
a348: dd 72 36     ld   (ix+$36),d
a34b: dd 72 66     ld   (ix+$66),d
a34e: c3 62 04     jp   $0462
a351: dd 19        add  ix,de
a353: 10 ea        djnz $A33F
a355: c9           ret
a356: cb d6        set  2,(hl)
a358: 21 21 c2     ld   hl,$C221
a35b: 35           dec  (hl)
a35c: cd 8f 22     call $228F
a35f: 3a 47 c3     ld   a,($C347)
a362: b7           or   a
a363: 28 0b        jr   z,$A370
a365: 3e 04        ld   a,$04
a367: cd 15 08     call $0815
a36a: 21 6a c2     ld   hl,$C26A
a36d: af           xor  a
a36e: 18 16        jr   $A386
a370: 3e 03        ld   a,$03
a372: cd 15 08     call $0815
a375: 21 6a c2     ld   hl,$C26A
a378: 3e 06        ld   a,$06
a37a: cb 66        bit  4,(hl)
a37c: 20 04        jr   nz,$A382
a37e: cb e6        set  4,(hl)
a380: 18 04        jr   $A386
a382: cb ee        set  5,(hl)
a384: ed 44        neg
a386: dd 86 05     add  a,(ix+$05)
a389: dd 77 05     ld   (ix+$05),a
a38c: 3a 53 c2     ld   a,($C253)
a38f: e6 cf        and  $CF
a391: b6           or   (hl)
a392: 32 53 c2     ld   ($C253),a
a395: dd 36 03 40  ld   (ix+$03),$40
a399: 21 43 c3     ld   hl,$C343
a39c: 36 02        ld   (hl),$02
a39e: 23           inc  hl
a39f: af           xor  a
a3a0: 77           ld   (hl),a
a3a1: 23           inc  hl
a3a2: 11 d5 34     ld   de,$34D5
a3a5: 73           ld   (hl),e
a3a6: 23           inc  hl
a3a7: 72           ld   (hl),d
a3a8: 11 20 36     ld   de,$3620
a3ab: 23           inc  hl
a3ac: 23           inc  hl
a3ad: 73           ld   (hl),e
a3ae: 23           inc  hl
a3af: 73           ld   (hl),e
a3b0: 23           inc  hl
a3b1: 72           ld   (hl),d
a3b2: 23           inc  hl
a3b3: 72           ld   (hl),d
a3b4: 21 58 c3     ld   hl,$C358
a3b7: 36 08        ld   (hl),$08
a3b9: 23           inc  hl
a3ba: 36 58        ld   (hl),$58
a3bc: 23           inc  hl
a3bd: 73           ld   (hl),e
a3be: 23           inc  hl
a3bf: 73           ld   (hl),e
a3c0: c9           ret
a3c1: 3a 47 c3     ld   a,($C347)
a3c4: fe 0c        cp   $0C
a3c6: 28 18        jr   z,$A3E0
a3c8: 4f           ld   c,a
a3c9: 3c           inc  a
a3ca: 32 47 c3     ld   ($C347),a
a3cd: 79           ld   a,c
a3ce: e6 03        and  $03
a3d0: 20 08        jr   nz,$A3DA
a3d2: 79           ld   a,c
a3d3: 0f           rrca
a3d4: 0f           rrca
a3d5: c6 84        add  a,$84
a3d7: 32 3d c3     ld   ($C33D),a
a3da: cd b6 33     call $33B6
a3dd: c3 02 04     jp   $0402
a3e0: af           xor  a
a3e1: 32 47 c3     ld   ($C347),a
a3e4: cb de        set  3,(hl)
a3e6: 4f           ld   c,a
a3e7: dd 5e 02     ld   e,(ix+$02)
a3ea: dd 56 05     ld   d,(ix+$05)
a3ed: 21 f7 24     ld   hl,$24F7
a3f0: dd 36 00 80  ld   (ix+$00),$80
a3f4: dd 71 01     ld   (ix+$01),c
a3f7: dd 73 02     ld   (ix+$02),e
a3fa: dd 36 03 40  ld   (ix+$03),$40
a3fe: dd 71 04     ld   (ix+$04),c
a401: dd 72 05     ld   (ix+$05),d
a404: dd 36 06 02  ld   (ix+$06),$02
a408: 7e           ld   a,(hl)
a409: dd 77 07     ld   (ix+$07),a
a40c: e6 0f        and  $0F
a40e: 23           inc  hl
a40f: 78           ld   a,b
a410: d9           exx
a411: 21 b5 36     ld   hl,$36B5
a414: 28 0a        jr   z,$A420
a416: 21 d5 36     ld   hl,$36D5
a419: fe 07        cp   $07
a41b: 30 03        jr   nc,$A420
a41d: 21 d5 35     ld   hl,$35D5
a420: dd 75 08     ld   (ix+$08),l
a423: dd 74 09     ld   (ix+$09),h
a426: 11 10 00     ld   de,$0010
a429: dd 19        add  ix,de
a42b: d9           exx
a42c: 10 c2        djnz $A3F0
a42e: c9           ret
a42f: 32 47 c3     ld   ($C347),a
a432: cb e6        set  4,(hl)
a434: 57           ld   d,a
a435: 3e 82        ld   a,$82
a437: 32 43 c3     ld   ($C343),a
a43a: 32 53 c3     ld   ($C353),a
a43d: 78           ld   a,b
a43e: e6 03        and  $03
a440: 5f           ld   e,a
a441: 21 0a 25     ld   hl,$250A
a444: 19           add  hl,de
a445: 7e           ld   a,(hl)
a446: dd 77 00     ld   (ix+$00),a
a449: dd 36 03 0e  ld   (ix+$03),$0E
a44d: 1e 10        ld   e,$10
a44f: dd 19        add  ix,de
a451: 10 ea        djnz $A43D
a453: c9           ret
a454: 06 13        ld   b,$13
a456: dd 21 3d c3  ld   ix,$C33D
a45a: 21 6c c2     ld   hl,$C26C
a45d: cb 4e        bit  1,(hl)
a45f: c8           ret  z
a460: cb 56        bit  2,(hl)
a462: ca 56 23     jp   z,$2356
a465: cb 5e        bit  3,(hl)
a467: ca c1 23     jp   z,$23C1
a46a: cb 66        bit  4,(hl)
a46c: 20 41        jr   nz,$A4AF
a46e: 3a 47 c3     ld   a,($C347)
a471: d6 14        sub  $14
a473: 28 ba        jr   z,$A42F
a475: dd 34 0a     inc  (ix+$0a)
a478: c5           push bc
a479: dd 7e 06     ld   a,(ix+$06)
a47c: b7           or   a
a47d: 28 27        jr   z,$A4A6
a47f: 3a d6 c0     ld   a,($C0D6)
a482: 80           add  a,b
a483: 0f           rrca
a484: 30 05        jr   nc,$A48B
a486: e6 83        and  $83
a488: dd 77 00     ld   (ix+$00),a
a48b: 78           ld   a,b
a48c: fe 13        cp   $13
a48e: 28 13        jr   z,$A4A3
a490: cd b6 33     call $33B6
a493: dd 7e 05     ld   a,(ix+$05)
a496: fe 78        cp   $78
a498: 38 09        jr   c,$A4A3
a49a: dd 36 06 00  ld   (ix+$06),$00
a49e: cd 62 04     call $0462
a4a1: 18 03        jr   $A4A6
a4a3: cd 02 04     call $0402
a4a6: 11 10 00     ld   de,$0010
a4a9: dd 19        add  ix,de
a4ab: c1           pop  bc
a4ac: 10 ca        djnz $A478
a4ae: c9           ret
a4af: 3a 47 c3     ld   a,($C347)
a4b2: d6 10        sub  $10
a4b4: 28 27        jr   z,$A4DD
a4b6: dd 34 0a     inc  (ix+$0a)
a4b9: c5           push bc
a4ba: dd 7e 06     ld   a,(ix+$06)
a4bd: b7           or   a
a4be: 28 14        jr   z,$A4D4
a4c0: 3a 47 c3     ld   a,($C347)
a4c3: 80           add  a,b
a4c4: e6 0f        and  $0F
a4c6: 5f           ld   e,a
a4c7: 16 00        ld   d,$00
a4c9: 21 0a 25     ld   hl,$250A
a4cc: 19           add  hl,de
a4cd: 7e           ld   a,(hl)
a4ce: dd 77 00     ld   (ix+$00),a
a4d1: cd a0 03     call $03A0
a4d4: 11 10 00     ld   de,$0010
a4d7: dd 19        add  ix,de
a4d9: c1           pop  bc
a4da: 10 dd        djnz $A4B9
a4dc: c9           ret
a4dd: dd 77 06     ld   (ix+$06),a
a4e0: dd 77 0a     ld   (ix+$0a),a
a4e3: c5           push bc
a4e4: cd 31 04     call $0431
a4e7: c1           pop  bc
a4e8: 11 10 00     ld   de,$0010
a4eb: dd 19        add  ix,de
a4ed: 10 ee        djnz $A4DD
a4ef: 21 6c c2     ld   hl,$C26C
a4f2: 7e           ld   a,(hl)
a4f3: e6 e1        and  $E1
a4f5: 77           ld   (hl),a
a4f6: c9           ret
a4f7: 00           nop
a4f8: 00           nop
a4f9: 03           inc  bc
a4fa: 05           dec  b
a4fb: 08           ex   af,af'
a4fc: 0b           dec  bc
a4fd: 0d           dec  c
a4fe: 10 13        djnz $A513
a500: 15           dec  d
a501: 18 1b        jr   $A51E
a503: 1d           dec  e
a504: 03           inc  bc
a505: 08           ex   af,af'
a506: 0d           dec  c
a507: 13           inc  de
a508: 18 1d        jr   $A527
a50a: 88           adc  a,b
a50b: 8c           adc  a,h
a50c: 90           sub  b
a50d: 94           sub  h
a50e: 90           sub  b
a50f: 8c           adc  a,h
a510: 88           adc  a,b
a511: 8c           adc  a,h
a512: 90           sub  b
a513: 94           sub  h
a514: 90           sub  b
a515: 8c           adc  a,h
a516: 88           adc  a,b
a517: 8c           adc  a,h
a518: 90           sub  b
a519: 94           sub  h
a51a: dd 21 4d c2  ld   ix,$C24D
a51e: dd cb 06 5e  bit  3,(ix+$06)
a522: ca a2 25     jp   z,$25A2
a525: dd cb 06 56  bit  2,(ix+$06)
a529: 20 23        jr   nz,$A54E
a52b: 3a 6b c2     ld   a,($C26B)
a52e: fe 20        cp   $20
a530: 38 09        jr   c,$A53B
a532: dd cb 06 d6  set  2,(ix+$06)
a536: cd 31 04     call $0431
a539: 18 13        jr   $A54E
a53b: dd 34 1e     inc  (ix+$1e)
a53e: 4f           ld   c,a
a53f: e6 03        and  $03
a541: 20 5f        jr   nz,$A5A2
a543: 21 ea 26     ld   hl,$26EA
a546: cd de 26     call $26DE
a549: cd a0 03     call $03A0
a54c: 18 54        jr   $A5A2
a54e: 21 b3 c2     ld   hl,$C2B3
a551: 11 10 00     ld   de,$0010
a554: 06 16        ld   b,$16
a556: cb 4e        bit  1,(hl)
a558: 20 48        jr   nz,$A5A2
a55a: 19           add  hl,de
a55b: 10 f9        djnz $A556
a55d: 1e 20        ld   e,$20
a55f: 06 0e        ld   b,$0E
a561: cb 5e        bit  3,(hl)
a563: 20 3d        jr   nz,$A5A2
a565: 19           add  hl,de
a566: 10 f9        djnz $A561
a568: 21 64 c2     ld   hl,$C264
a56b: 34           inc  (hl)
a56c: 7e           ld   a,(hl)
a56d: d6 60        sub  $60
a56f: d8           ret  c
a570: 77           ld   (hl),a
a571: 3e 02        ld   a,$02
a573: cd cf 04     call $04CF
a576: 21 1b c2     ld   hl,$C21B
a579: cb f6        set  6,(hl)
a57b: 21 1f c2     ld   hl,$C21F
a57e: cb c6        set  0,(hl)
a580: 23           inc  hl
a581: 36 ff        ld   (hl),$FF
a583: 3a 2a c2     ld   a,($C22A)
a586: b7           or   a
a587: c8           ret  z
a588: 3a 2c c2     ld   a,($C22C)
a58b: fe 13        cp   $13
a58d: 30 0a        jr   nc,$A599
a58f: 2a 32 c1     ld   hl,($C132)
a592: cb 44        bit  0,h
a594: c0           ret  nz
a595: 7d           ld   a,l
a596: fe d0        cp   $D0
a598: d0           ret  nc
a599: 21 2c c2     ld   hl,$C22C
a59c: 7e           ld   a,(hl)
a59d: e6 07        and  $07
a59f: c8           ret  z
a5a0: 35           dec  (hl)
a5a1: c9           ret
a5a2: 3a 53 c2     ld   a,($C253)
a5a5: e6 30        and  $30
a5a7: 21 6a c2     ld   hl,$C26A
a5aa: 4f           ld   c,a
a5ab: 96           sub  (hl)
a5ac: 28 16        jr   z,$A5C4
a5ae: 71           ld   (hl),c
a5af: 23           inc  hl
a5b0: 23           inc  hl
a5b1: cb 4e        bit  1,(hl)
a5b3: 20 0b        jr   nz,$A5C0
a5b5: fe 30        cp   $30
a5b7: 3e 0c        ld   a,$0C
a5b9: 32 47 c3     ld   ($C347),a
a5bc: cb ce        set  1,(hl)
a5be: 20 04        jr   nz,$A5C4
a5c0: 21 21 c2     ld   hl,$C221
a5c3: 35           dec  (hl)
a5c4: dd 21 ad c2  ld   ix,$C2AD
a5c8: 11 10 00     ld   de,$0010
a5cb: 06 09        ld   b,$09
a5cd: d9           exx
a5ce: dd cb 06 5e  bit  3,(ix+$06)
a5d2: 28 45        jr   z,$A619
a5d4: dd 7e 0a     ld   a,(ix+$0a)
a5d7: b7           or   a
a5d8: 28 14        jr   z,$A5EE
a5da: fe 08        cp   $08
a5dc: 38 14        jr   c,$A5F2
a5de: af           xor  a
a5df: dd 77 06     ld   (ix+$06),a
a5e2: dd 77 0a     ld   (ix+$0a),a
a5e5: dd 36 03 00  ld   (ix+$03),$00
a5e9: cd 62 04     call $0462
a5ec: 18 2b        jr   $A619
a5ee: dd cb 06 be  res  7,(ix+$06)
a5f2: dd 34 0a     inc  (ix+$0a)
a5f5: 0f           rrca
a5f6: 38 1b        jr   c,$A613
a5f8: 5f           ld   e,a
a5f9: 16 00        ld   d,$00
a5fb: 21 f6 26     ld   hl,$26F6
a5fe: dd 7e 07     ld   a,(ix+$07)
a601: b7           or   a
a602: 28 0a        jr   z,$A60E
a604: 21 fa 26     ld   hl,$26FA
a607: fe 18        cp   $18
a609: 28 03        jr   z,$A60E
a60b: 21 fe 26     ld   hl,$26FE
a60e: 19           add  hl,de
a60f: 7e           ld   a,(hl)
a610: dd 77 00     ld   (ix+$00),a
a613: cd 9b 33     call $339B
a616: cd 02 04     call $0402
a619: d9           exx
a61a: dd 19        add  ix,de
a61c: 10 af        djnz $A5CD
a61e: 06 02        ld   b,$02
a620: dd 21 7d c2  ld   ix,$C27D
a624: 11 10 00     ld   de,$0010
a627: d9           exx
a628: dd cb 06 5e  bit  3,(ix+$06)
a62c: 28 28        jr   z,$A656
a62e: dd 7e 0a     ld   a,(ix+$0a)
a631: fe 10        cp   $10
a633: 38 10        jr   c,$A645
a635: af           xor  a
a636: dd 77 06     ld   (ix+$06),a
a639: dd 77 0a     ld   (ix+$0a),a
a63c: dd 36 03 40  ld   (ix+$03),$40
a640: cd 62 04     call $0462
a643: 18 11        jr   $A656
a645: 4f           ld   c,a
a646: dd 34 0a     inc  (ix+$0a)
a649: e6 03        and  $03
a64b: 20 06        jr   nz,$A653
a64d: 21 f2 26     ld   hl,$26F2
a650: cd de 26     call $26DE
a653: cd 02 04     call $0402
a656: d9           exx
a657: dd 19        add  ix,de
a659: 10 cc        djnz $A627
a65b: dd 21 6d c4  ld   ix,$C46D
a65f: 06 0e        ld   b,$0E
a661: 11 20 00     ld   de,$0020
a664: d9           exx
a665: dd cb 06 5e  bit  3,(ix+$06)
a669: 28 6d        jr   z,$A6D8
a66b: dd cb 06 56  bit  2,(ix+$06)
a66f: 20 40        jr   nz,$A6B1
a671: dd cb 06 d6  set  2,(ix+$06)
a675: dd 36 03 0e  ld   (ix+$03),$0E
a679: dd 36 09 00  ld   (ix+$09),$00
a67d: dd 5e 1d     ld   e,(ix+$1d)
a680: dd 56 1e     ld   d,(ix+$1e)
a683: cd 93 03     call $0393
a686: 3e 09        ld   a,$09
a688: cd 15 08     call $0815
a68b: dd 7e 1c     ld   a,(ix+$1c)
a68e: 3c           inc  a
a68f: 20 20        jr   nz,$A6B1
a691: 21 2d c7     ld   hl,$C72D
a694: 06 14        ld   b,$14
a696: 11 06 00     ld   de,$0006
a699: 7e           ld   a,(hl)
a69a: b7           or   a
a69b: 28 05        jr   z,$A6A2
a69d: 19           add  hl,de
a69e: 10 f9        djnz $A699
a6a0: 18 0f        jr   $A6B1
a6a2: 36 94        ld   (hl),$94
a6a4: 23           inc  hl
a6a5: 23           inc  hl
a6a6: dd 7e 02     ld   a,(ix+$02)
a6a9: 77           ld   (hl),a
a6aa: 23           inc  hl
a6ab: 23           inc  hl
a6ac: 23           inc  hl
a6ad: dd 7e 05     ld   a,(ix+$05)
a6b0: 77           ld   (hl),a
a6b1: dd 7e 09     ld   a,(ix+$09)
a6b4: fe 10        cp   $10
a6b6: 38 0d        jr   c,$A6C5
a6b8: dd 7e 06     ld   a,(ix+$06)
a6bb: e6 f1        and  $F1
a6bd: dd 77 06     ld   (ix+$06),a
a6c0: cd 31 04     call $0431
a6c3: 18 13        jr   $A6D8
a6c5: dd 34 09     inc  (ix+$09)
a6c8: 4f           ld   c,a
a6c9: 0f           rrca
a6ca: 38 06        jr   c,$A6D2
a6cc: 21 02 27     ld   hl,$2702
a6cf: cd e1 26     call $26E1
a6d2: cd 9b 33     call $339B
a6d5: cd a0 03     call $03A0
a6d8: d9           exx
a6d9: dd 19        add  ix,de
a6db: 10 87        djnz $A664
a6dd: c9           ret
a6de: 79           ld   a,c
a6df: 0f           rrca
a6e0: 0f           rrca
a6e1: 5f           ld   e,a
a6e2: 16 00        ld   d,$00
a6e4: 19           add  hl,de
a6e5: 7e           ld   a,(hl)
a6e6: dd 77 00     ld   (ix+$00),a
a6e9: c9           ret
a6ea: a8           xor  b
a6eb: ac           xor  h
a6ec: b0           or   b
a6ed: b4           or   h
a6ee: b8           cp   b
a6ef: bc           cp   h
a6f0: f8           ret  m
a6f1: fc f4 f5     call m,$F5F4
a6f4: f6 f7        or   $F7
a6f6: e8           ret  pe
a6f7: e9           jp   (hl)
a6f8: ea eb ec     jp   pe,$ECEB
a6fb: ed           db   $ed
a6fc: ee ef        xor  $EF
a6fe: f0           ret  p
a6ff: f1           pop  af
a700: f2 f3 a8     jp   p,$A8F3
a703: ac           xor  h
a704: b0           or   b
a705: b4           or   h
a706: b8           cp   b
a707: bc           cp   h
a708: f8           ret  m
a709: fc dd 21     call m,$21DD
a70c: 7d           ld   a,l
a70d: c2 3a 3d     jp   nz,$3D3A
a710: c0           ret  nz
a711: fe 83        cp   $83
a713: 28 04        jr   z,$A719
a715: dd 21 8d c2  ld   ix,$C28D
a719: 08           ex   af,af'
a71a: dd 7e 06     ld   a,(ix+$06)
a71d: b7           or   a
a71e: c2 dd 28     jp   nz,$28DD
a721: 34           inc  (hl)
a722: 23           inc  hl
a723: b6           or   (hl)
a724: dd 22 3f c0  ld   ($C03F),ix
a728: dd e5        push ix
a72a: d1           pop  de
a72b: 21 e3 28     ld   hl,$28E3
a72e: 01 0f 00     ld   bc,$000F
a731: ed b0        ldir
a733: 28 04        jr   z,$A739
a735: dd 36 03 56  ld   (ix+$03),$56
a739: 3a 1b c2     ld   a,($C21B)
a73c: 07           rlca
a73d: 38 02        jr   c,$A741
a73f: ed 5f        ld   a,r
a741: e6 3f        and  $3F
a743: c6 18        add  a,$18
a745: dd 77 05     ld   (ix+$05),a
a748: fe 3c        cp   $3C
a74a: 30 04        jr   nc,$A750
a74c: dd 36 07 0f  ld   (ix+$07),$0F
a750: 08           ex   af,af'
a751: c8           ret  z
a752: dd 34 06     inc  (ix+$06)
a755: c9           ret
a756: 21 3e c0     ld   hl,$C03E
a759: cb 46        bit  0,(hl)
a75b: 28 ad        jr   z,$A70A
a75d: dd 2a 3f c0  ld   ix,($C03F)
a761: cb 56        bit  2,(hl)
a763: c2 3d 28     jp   nz,$283D
a766: cb 4e        bit  1,(hl)
a768: 20 32        jr   nz,$A79C
a76a: dd cb 06 76  bit  6,(ix+$06)
a76e: 20 0e        jr   nz,$A77E
a770: dd 7e 02     ld   a,(ix+$02)
a773: fe fc        cp   $FC
a775: d2 d6 28     jp   nc,$28D6
a778: cd b6 33     call $33B6
a77b: c3 5e 28     jp   $285E
a77e: cb ce        set  1,(hl)
a780: dd cb 06 ee  set  5,(ix+$06)
a784: dd 36 0a 00  ld   (ix+$0a),$00
a788: 3e 08        ld   a,$08
a78a: cd 15 08     call $0815
a78d: 11 00 01     ld   de,$0100
a790: cd 93 03     call $0393
a793: 21 75 35     ld   hl,$3575
a796: dd 75 08     ld   (ix+$08),l
a799: dd 74 09     ld   (ix+$09),h
a79c: 3a 4f c2     ld   a,($C24F)
a79f: 6f           ld   l,a
a7a0: 3a 52 c2     ld   a,($C252)
a7a3: d6 0c        sub  $0C
a7a5: dd cb 06 46  bit  0,(ix+$06)
a7a9: 28 02        jr   z,$A7AD
a7ab: c6 18        add  a,$18
a7ad: 67           ld   h,a
a7ae: e5           push hl
a7af: cd 06 33     call $3306
a7b2: dd 77 07     ld   (ix+$07),a
a7b5: cd b6 33     call $33B6
a7b8: e1           pop  hl
a7b9: 3a 3e c0     ld   a,($C03E)
a7bc: e6 08        and  $08
a7be: 20 1b        jr   nz,$A7DB
a7c0: dd 7e 0a     ld   a,(ix+$0a)
a7c3: fe 07        cp   $07
a7c5: 30 0c        jr   nc,$A7D3
a7c7: dd 34 0a     inc  (ix+$0a)
a7ca: 5f           ld   e,a
a7cb: 16 00        ld   d,$00
a7cd: 21 f8 28     ld   hl,$28F8
a7d0: c3 85 28     jp   $2885
a7d3: 3a 3e c0     ld   a,($C03E)
a7d6: f6 08        or   $08
a7d8: 32 3e c0     ld   ($C03E),a
a7db: dd 5e 02     ld   e,(ix+$02)
a7de: dd 56 05     ld   d,(ix+$05)
a7e1: b7           or   a
a7e2: ed 52        sbc  hl,de
a7e4: 20 78        jr   nz,$A85E
a7e6: 3a 6c c2     ld   a,($C26C)
a7e9: e6 c0        and  $C0
a7eb: 20 0a        jr   nz,$A7F7
a7ed: 3e fe        ld   a,$FE
a7ef: cd 15 08     call $0815
a7f2: 3e 02        ld   a,$02
a7f4: cd 15 08     call $0815
a7f7: dd cb 06 b6  res  6,(ix+$06)
a7fb: dd 7e 06     ld   a,(ix+$06)
a7fe: 21 3e c0     ld   hl,$C03E
a801: cb d6        set  2,(hl)
a803: 21 b3 c2     ld   hl,$C2B3
a806: 11 10 00     ld   de,$0010
a809: 06 03        ld   b,$03
a80b: cb 46        bit  0,(hl)
a80d: 20 05        jr   nz,$A814
a80f: 19           add  hl,de
a810: 10 f9        djnz $A80B
a812: 18 0a        jr   $A81E
a814: 1e 30        ld   e,$30
a816: cb 47        bit  0,a
a818: 28 02        jr   z,$A81C
a81a: 1e 60        ld   e,$60
a81c: 19           add  hl,de
a81d: 34           inc  (hl)
a81e: 0f           rrca
a81f: 3e 80        ld   a,$80
a821: 30 01        jr   nc,$A824
a823: 0f           rrca
a824: 4f           ld   c,a
a825: 21 6c c2     ld   hl,$C26C
a828: b6           or   (hl)
a829: 77           ld   (hl),a
a82a: 21 69 c2     ld   hl,$C269
a82d: dd 7e 03     ld   a,(ix+$03)
a830: fe 40        cp   $40
a832: 79           ld   a,c
a833: 28 03        jr   z,$A838
a835: b6           or   (hl)
a836: 18 02        jr   $A83A
a838: 2f           cpl
a839: a6           and  (hl)
a83a: 77           ld   (hl),a
a83b: 18 21        jr   $A85E
a83d: dd cb 06 76  bit  6,(ix+$06)
a841: 20 4a        jr   nz,$A88D
a843: cd 8f 22     call $228F
a846: dd 7e 02     ld   a,(ix+$02)
a849: d6 04        sub  $04
a84b: dd 77 02     ld   (ix+$02),a
a84e: dd 7e 05     ld   a,(ix+$05)
a851: d6 0c        sub  $0C
a853: dd cb 06 46  bit  0,(ix+$06)
a857: 28 02        jr   z,$A85B
a859: c6 18        add  a,$18
a85b: dd 77 05     ld   (ix+$05),a
a85e: dd 7e 0a     ld   a,(ix+$0a)
a861: dd 34 0a     inc  (ix+$0a)
a864: fe 03        cp   $03
a866: 38 04        jr   c,$A86C
a868: af           xor  a
a869: dd 77 0a     ld   (ix+$0a),a
a86c: 5f           ld   e,a
a86d: 16 00        ld   d,$00
a86f: 21 f2 28     ld   hl,$28F2
a872: dd 7e 03     ld   a,(ix+$03)
a875: fe 40        cp   $40
a877: 28 03        jr   z,$A87C
a879: 21 ff 28     ld   hl,$28FF
a87c: dd cb 06 6e  bit  5,(ix+$06)
a880: 28 03        jr   z,$A885
a882: 23           inc  hl
a883: 23           inc  hl
a884: 23           inc  hl
a885: 19           add  hl,de
a886: 7e           ld   a,(hl)
a887: dd 77 00     ld   (ix+$00),a
a88a: c3 02 04     jp   $0402
a88d: 3e 09        ld   a,$09
a88f: cd 15 08     call $0815
a892: dd 7e 06     ld   a,(ix+$06)
a895: ee 88        xor  $88
a897: dd 77 06     ld   (ix+$06),a
a89a: dd 36 03 0e  ld   (ix+$03),$0E
a89e: dd 36 0a 00  ld   (ix+$0a),$00
a8a2: 11 e3 c2     ld   de,$C2E3
a8a5: 21 6c c2     ld   hl,$C26C
a8a8: 0f           rrca
a8a9: 3e 7f        ld   a,$7F
a8ab: 30 05        jr   nc,$A8B2
a8ad: 3e bf        ld   a,$BF
a8af: 11 13 c3     ld   de,$C313
a8b2: a6           and  (hl)
a8b3: 77           ld   (hl),a
a8b4: e6 c0        and  $C0
a8b6: 20 0c        jr   nz,$A8C4
a8b8: e5           push hl
a8b9: 3e fe        ld   a,$FE
a8bb: cd 15 08     call $0815
a8be: 3e 01        ld   a,$01
a8c0: cd 15 08     call $0815
a8c3: e1           pop  hl
a8c4: eb           ex   de,hl
a8c5: 11 10 00     ld   de,$0010
a8c8: 06 03        ld   b,$03
a8ca: cb 46        bit  0,(hl)
a8cc: 28 03        jr   z,$A8D1
a8ce: 72           ld   (hl),d
a8cf: 18 0c        jr   $A8DD
a8d1: 19           add  hl,de
a8d2: 10 f6        djnz $A8CA
a8d4: 18 07        jr   $A8DD
a8d6: dd 36 06 00  ld   (ix+$06),$00
a8da: cd 62 04     call $0462
a8dd: 3a 3d c0     ld   a,($C03D)
a8e0: c3 cf 04     jp   $04CF
a8e3: 00           nop
a8e4: 00           nop
a8e5: 94           sub  h
a8e6: 40           ld   b,b
a8e7: 00           nop
a8e8: 00           nop
a8e9: 80           add  a,b
a8ea: 11 b5 34     ld   de,$34B5
a8ed: 00           nop
a8ee: 04           inc  b
a8ef: 04           inc  b
a8f0: 04           inc  b
a8f1: 04           inc  b
a8f2: c3 c4 c5     jp   $C5C4
a8f5: c0           ret  nz
a8f6: c1           pop  bc
a8f7: c2 c6 c7     jp   nz,$C7C6
a8fa: c8           ret  z
a8fb: c9           ret
a8fc: ca cb cc     jp   z,$CCCB
a8ff: 91           sub  c
a900: 92           sub  d
a901: 93           sub  e
a902: 9e           sbc  a,(hl)
a903: 9f           sbc  a,a
a904: a2           and  d
a905: 11 ee 45     ld   de,$45EE
a908: cd a5 2a     call $2AA5
a90b: dd 36 03 0a  ld   (ix+$03),$0A
a90f: 11 95 34     ld   de,$3495
a912: dd 73 08     ld   (ix+$08),e
a915: dd 72 09     ld   (ix+$09),d
a918: dd 7e 07     ld   a,(ix+$07)
a91b: dd 77 14     ld   (ix+$14),a
a91e: dd 36 0b 06  ld   (ix+$0b),$06
a922: dd 36 0c 06  ld   (ix+$0c),$06
a926: dd 36 0d 05  ld   (ix+$0d),$05
a92a: dd 36 0e 05  ld   (ix+$0e),$05
a92e: 3a 3d c0     ld   a,($C03D)
a931: d6 05        sub  $05
a933: e6 07        and  $07
a935: dd 77 15     ld   (ix+$15),a
a938: c6 d2        add  a,$D2
a93a: dd 77 17     ld   (ix+$17),a
a93d: dd 36 1c ff  ld   (ix+$1c),$FF
a941: dd 36 1d 27  ld   (ix+$1d),$27
a945: dd 36 1e 00  ld   (ix+$1e),$00
a949: c3 d7 29     jp   $29D7
a94c: 21 3e c0     ld   hl,$C03E
a94f: cb 46        bit  0,(hl)
a951: 28 b2        jr   z,$A905
a953: cd e2 2a     call $2AE2
a956: dd 7e 12     ld   a,(ix+$12)
a959: e6 03        and  $03
a95b: 20 09        jr   nz,$A966
a95d: dd 35 13     dec  (ix+$13)
a960: ca d1 29     jp   z,$29D1
a963: c3 ff 29     jp   $29FF
a966: 3d           dec  a
a967: 20 1d        jr   nz,$A986
a969: dd 7e 07     ld   a,(ix+$07)
a96c: f5           push af
a96d: dd 7e 12     ld   a,(ix+$12)
a970: e6 70        and  $70
a972: 0f           rrca
a973: 0f           rrca
a974: dd 77 07     ld   (ix+$07),a
a977: cd b6 33     call $33B6
a97a: f1           pop  af
a97b: dd 77 07     ld   (ix+$07),a
a97e: dd 35 13     dec  (ix+$13)
a981: 28 4e        jr   z,$A9D1
a983: c3 ff 29     jp   $29FF
a986: cd b6 33     call $33B6
a989: dd 7e 12     ld   a,(ix+$12)
a98c: e6 70        and  $70
a98e: 0f           rrca
a98f: 0f           rrca
a990: dd be 07     cp   (ix+$07)
a993: 28 3c        jr   z,$A9D1
a995: 3a d6 c0     ld   a,($C0D6)
a998: e6 07        and  $07
a99a: 20 1a        jr   nz,$A9B6
a99c: 0e fc        ld   c,$FC
a99e: 06 fe        ld   b,$FE
a9a0: dd cb 12 46  bit  0,(ix+$12)
a9a4: 20 04        jr   nz,$A9AA
a9a6: 0e 04        ld   c,$04
a9a8: 06 02        ld   b,$02
a9aa: dd 7e 07     ld   a,(ix+$07)
a9ad: 81           add  a,c
a9ae: e6 1f        and  $1F
a9b0: dd 77 07     ld   (ix+$07),a
a9b3: c3 c5 29     jp   $29C5
a9b6: e6 03        and  $03
a9b8: c2 02 2a     jp   nz,$2A02
a9bb: 06 fe        ld   b,$FE
a9bd: dd cb 12 46  bit  0,(ix+$12)
a9c1: 20 02        jr   nz,$A9C5
a9c3: 06 02        ld   b,$02
a9c5: dd 7e 14     ld   a,(ix+$14)
a9c8: 80           add  a,b
a9c9: e6 1e        and  $1E
a9cb: dd 77 14     ld   (ix+$14),a
a9ce: c3 02 2a     jp   $2A02
a9d1: dd 6e 10     ld   l,(ix+$10)
a9d4: dd 66 11     ld   h,(ix+$11)
a9d7: 7e           ld   a,(hl)
a9d8: 07           rlca
a9d9: 30 14        jr   nc,$A9EF
a9db: 07           rlca
a9dc: 30 0c        jr   nc,$A9EA
a9de: 3a 41 c1     ld   a,($C141)
a9e1: 0f           rrca
a9e2: 38 06        jr   c,$A9EA
a9e4: 23           inc  hl
a9e5: 23           inc  hl
a9e6: 23           inc  hl
a9e7: c3 d7 29     jp   $29D7
a9ea: 23           inc  hl
a9eb: 7e           ld   a,(hl)
a9ec: 23           inc  hl
a9ed: 66           ld   h,(hl)
a9ee: 6f           ld   l,a
a9ef: 7e           ld   a,(hl)
a9f0: dd 77 12     ld   (ix+$12),a
a9f3: 23           inc  hl
a9f4: 7e           ld   a,(hl)
a9f5: dd 77 13     ld   (ix+$13),a
a9f8: 23           inc  hl
a9f9: dd 75 10     ld   (ix+$10),l
a9fc: dd 74 11     ld   (ix+$11),h
a9ff: cd 56 2a     call $2A56
aa02: dd 7e 07     ld   a,(ix+$07)
aa05: c6 40        add  a,$40
aa07: dd 77 00     ld   (ix+$00),a
aa0a: cd a0 03     call $03A0
aa0d: dd 7e 14     ld   a,(ix+$14)
aa10: c6 60        add  a,$60
aa12: dd 5e 01     ld   e,(ix+$01)
aa15: dd 56 02     ld   d,(ix+$02)
aa18: dd 6e 04     ld   l,(ix+$04)
aa1b: dd 66 05     ld   h,(ix+$05)
aa1e: 4f           ld   c,a
aa1f: dd 46 03     ld   b,(ix+$03)
aa22: 08           ex   af,af'
aa23: dd 7e 0f     ld   a,(ix+$0f)
aa26: c6 04        add  a,$04
aa28: cf           rst  $08
aa29: dd 7e 14     ld   a,(ix+$14)
aa2c: 07           rlca
aa2d: 5f           ld   e,a
aa2e: 16 00        ld   d,$00
aa30: 21 37 2b     ld   hl,$2B37
aa33: 19           add  hl,de
aa34: 08           ex   af,af'
aa35: 3c           inc  a
aa36: 5e           ld   e,(hl)
aa37: 23           inc  hl
aa38: 56           ld   d,(hl)
aa39: 23           inc  hl
aa3a: 4e           ld   c,(hl)
aa3b: 23           inc  hl
aa3c: 46           ld   b,(hl)
aa3d: dd 6e 01     ld   l,(ix+$01)
aa40: dd 66 02     ld   h,(ix+$02)
aa43: 19           add  hl,de
aa44: eb           ex   de,hl
aa45: dd 6e 04     ld   l,(ix+$04)
aa48: dd 66 05     ld   h,(ix+$05)
aa4b: 09           add  hl,bc
aa4c: 4f           ld   c,a
aa4d: dd 46 03     ld   b,(ix+$03)
aa50: dd 7e 17     ld   a,(ix+$17)
aa53: c3 08 00     jp   $0008
aa56: dd 7e 02     ld   a,(ix+$02)
aa59: fe 90        cp   $90
aa5b: d0           ret  nc
aa5c: dd 7e 15     ld   a,(ix+$15)
aa5f: b7           or   a
aa60: 28 04        jr   z,$AA66
aa62: dd 35 15     dec  (ix+$15)
aa65: c9           ret
aa66: cd fe 32     call $32FE
aa69: 4f           ld   c,a
aa6a: e6 1e        and  $1E
aa6c: dd be 14     cp   (ix+$14)
aa6f: 20 1c        jr   nz,$AA8D
aa71: 6f           ld   l,a
aa72: 26 00        ld   h,$00
aa74: 11 77 2b     ld   de,$2B77
aa77: 19           add  hl,de
aa78: dd 7e 02     ld   a,(ix+$02)
aa7b: 86           add  a,(hl)
aa7c: 5f           ld   e,a
aa7d: 23           inc  hl
aa7e: dd 7e 05     ld   a,(ix+$05)
aa81: 86           add  a,(hl)
aa82: 57           ld   d,a
aa83: cd 92 32     call $3292
aa86: cd 1c 2b     call $2B1C
aa89: dd 77 15     ld   (ix+$15),a
aa8c: c9           ret
aa8d: 3a d6 c0     ld   a,($C0D6)
aa90: e6 07        and  $07
aa92: c0           ret  nz
aa93: 79           ld   a,c
aa94: dd 4e 14     ld   c,(ix+$14)
aa97: cd 60 33     call $3360
aa9a: 4f           ld   c,a
aa9b: dd 96 14     sub  (ix+$14)
aa9e: 81           add  a,c
aa9f: e6 1e        and  $1E
aaa1: dd 77 14     ld   (ix+$14),a
aaa4: c9           ret
aaa5: 34           inc  (hl)
aaa6: d5           push de
aaa7: cd 87 33     call $3387
aaaa: d1           pop  de
aaab: 38 2e        jr   c,$AADB
aaad: 23           inc  hl
aaae: 4e           ld   c,(hl)
aaaf: 23           inc  hl
aab0: 7e           ld   a,(hl)
aab1: dd 77 05     ld   (ix+$05),a
aab4: dd 36 01 00  ld   (ix+$01),$00
aab8: dd 36 04 00  ld   (ix+$04),$00
aabc: dd cb 06 fe  set  7,(ix+$06)
aac0: dd 22 3f c0  ld   ($C03F),ix
aac4: 06 00        ld   b,$00
aac6: cb 21        sla  c
aac8: cb 10        rl   b
aaca: eb           ex   de,hl
aacb: 09           add  hl,bc
aacc: 5e           ld   e,(hl)
aacd: 23           inc  hl
aace: 56           ld   d,(hl)
aacf: eb           ex   de,hl
aad0: 7e           ld   a,(hl)
aad1: dd 77 02     ld   (ix+$02),a
aad4: 23           inc  hl
aad5: 7e           ld   a,(hl)
aad6: dd 77 07     ld   (ix+$07),a
aad9: 23           inc  hl
aada: c9           ret
aadb: e1           pop  hl
aadc: 3a 3d c0     ld   a,($C03D)
aadf: c3 cf 04     jp   $04CF
aae2: dd 2a 3f c0  ld   ix,($C03F)
aae6: cd 9b 33     call $339B
aae9: dd 7e 02     ld   a,(ix+$02)
aaec: d6 98        sub  $98
aaee: fe 60        cp   $60
aaf0: 30 0b        jr   nc,$AAFD
aaf2: e1           pop  hl
aaf3: dd 36 06 00  ld   (ix+$06),$00
aaf7: cd 31 04     call $0431
aafa: c3 07 2b     jp   $2B07
aafd: dd cb 06 76  bit  6,(ix+$06)
ab01: c8           ret  z
ab02: e1           pop  hl
ab03: dd 36 06 08  ld   (ix+$06),$08
ab07: dd 7e 0f     ld   a,(ix+$0f)
ab0a: c6 04        add  a,$04
ab0c: cd 7a 04     call $047A
ab0f: dd 7e 17     ld   a,(ix+$17)
ab12: b7           or   a
ab13: c4 7a 04     call nz,$047A
ab16: 3a 3d c0     ld   a,($C03D)
ab19: c3 cf 04     jp   $04CF
ab1c: 3a 0a c8     ld   a,($C80A)
ab1f: e6 0c        and  $0C
ab21: 07           rlca
ab22: 07           rlca
ab23: c6 24        add  a,$24
ab25: 47           ld   b,a
ab26: 3a 2c c2     ld   a,($C22C)
ab29: ed 44        neg
ab2b: e6 fe        and  $FE
ab2d: 0f           rrca
ab2e: 90           sub  b
ab2f: 38 03        jr   c,$AB34
ab31: fe 21        cp   $21
ab33: d0           ret  nc
ab34: 3e 20        ld   a,$20
ab36: c9           ret
ab37: 00           nop
ab38: 08           ex   af,af'
ab39: 00           nop
ab3a: 00           nop
ab3b: 00           nop
ab3c: 08           ex   af,af'
ab3d: 00           nop
ab3e: 04           inc  b
ab3f: 00           nop
ab40: 04           inc  b
ab41: 00           nop
ab42: 04           inc  b
ab43: 00           nop
ab44: 04           inc  b
ab45: 00           nop
ab46: 08           ex   af,af'
ab47: 00           nop
ab48: 00           nop
ab49: 00           nop
ab4a: 08           ex   af,af'
ab4b: 00           nop
ab4c: fc 00 08     call m,$0800
ab4f: 00           nop
ab50: fc 00 04     call m,$0400
ab53: 00           nop
ab54: f8           ret  m
ab55: 00           nop
ab56: 04           inc  b
ab57: 00           nop
ab58: f8           ret  m
ab59: 00           nop
ab5a: 00           nop
ab5b: 00           nop
ab5c: f8           ret  m
ab5d: 00           nop
ab5e: fc 00 fc     call m,$FC00
ab61: 00           nop
ab62: fc 00 fc     call m,$FC00
ab65: 00           nop
ab66: f8           ret  m
ab67: 00           nop
ab68: 00           nop
ab69: 00           nop
ab6a: f8           ret  m
ab6b: 00           nop
ab6c: 04           inc  b
ab6d: 00           nop
ab6e: f8           ret  m
ab6f: 00           nop
ab70: 04           inc  b
ab71: 00           nop
ab72: fc 00 08     call m,$0800
ab75: 00           nop
ab76: fc 09 00     call m,$0009
ab79: 08           ex   af,af'
ab7a: 04           inc  b
ab7b: 07           rlca
ab7c: 07           rlca
ab7d: 04           inc  b
ab7e: 08           ex   af,af'
ab7f: 00           nop
ab80: 09           add  hl,bc
ab81: fc 08 f9     call m,$F908
ab84: 07           rlca
ab85: f8           ret  m
ab86: 04           inc  b
ab87: f7           rst  $30
ab88: 00           nop
ab89: f8           ret  m
ab8a: fc f9 f9     call m,$F9F9
ab8d: fc f8 00     call m,$00F8
ab90: f7           rst  $30
ab91: 04           inc  b
ab92: f8           ret  m
ab93: 07           rlca
ab94: f9           ld   sp,hl
ab95: 08           ex   af,af'
ab96: fc 11 10     call m,$1011
ab99: 2d           dec  l
ab9a: cd a5 2a     call $2AA5
ab9d: dd 36 03 46  ld   (ix+$03),$46
aba1: 11 95 34     ld   de,$3495
aba4: dd 73 08     ld   (ix+$08),e
aba7: dd 72 09     ld   (ix+$09),d
abaa: dd 36 0b 04  ld   (ix+$0b),$04
abae: dd 36 0c 05  ld   (ix+$0c),$05
abb2: dd 36 0d 03  ld   (ix+$0d),$03
abb6: dd 36 0e 03  ld   (ix+$0e),$03
abba: 11 e6 2c     ld   de,$2CE6
abbd: dd 36 14 10  ld   (ix+$14),$10
abc1: dd 73 15     ld   (ix+$15),e
abc4: dd 72 16     ld   (ix+$16),d
abc7: dd 36 17 00  ld   (ix+$17),$00
abcb: dd 36 18 18  ld   (ix+$18),$18
abcf: dd 36 1c 00  ld   (ix+$1c),$00
abd3: dd 36 1d 19  ld   (ix+$1d),$19
abd7: dd 36 1e 00  ld   (ix+$1e),$00
abdb: c3 11 2c     jp   $2C11
abde: 21 3e c0     ld   hl,$C03E
abe1: cb 46        bit  0,(hl)
abe3: 28 b2        jr   z,$AB97
abe5: cd e2 2a     call $2AE2
abe8: dd 35 13     dec  (ix+$13)
abeb: 28 1e        jr   z,$AC0B
abed: dd 7e 12     ld   a,(ix+$12)
abf0: dd be 07     cp   (ix+$07)
abf3: 28 2c        jr   z,$AC21
abf5: 3a d6 c0     ld   a,($C0D6)
abf8: e6 03        and  $03
abfa: 20 25        jr   nz,$AC21
abfc: dd 4e 07     ld   c,(ix+$07)
abff: dd 7e 12     ld   a,(ix+$12)
ac02: cd 60 33     call $3360
ac05: dd 77 07     ld   (ix+$07),a
ac08: c3 21 2c     jp   $2C21
ac0b: dd 6e 10     ld   l,(ix+$10)
ac0e: dd 66 11     ld   h,(ix+$11)
ac11: 7e           ld   a,(hl)
ac12: dd 77 12     ld   (ix+$12),a
ac15: 23           inc  hl
ac16: 7e           ld   a,(hl)
ac17: dd 77 13     ld   (ix+$13),a
ac1a: 23           inc  hl
ac1b: dd 75 10     ld   (ix+$10),l
ac1e: dd 74 11     ld   (ix+$11),h
ac21: cd b6 33     call $33B6
ac24: dd 7e 18     ld   a,(ix+$18)
ac27: b7           or   a
ac28: 28 06        jr   z,$AC30
ac2a: dd 35 18     dec  (ix+$18)
ac2d: c3 65 2c     jp   $2C65
ac30: cd fe 32     call $32FE
ac33: 4f           ld   c,a
ac34: e6 1e        and  $1E
ac36: dd be 14     cp   (ix+$14)
ac39: 20 12        jr   nz,$AC4D
ac3b: dd 5e 02     ld   e,(ix+$02)
ac3e: dd 56 05     ld   d,(ix+$05)
ac41: cd 92 32     call $3292
ac44: cd 1c 2b     call $2B1C
ac47: dd 77 18     ld   (ix+$18),a
ac4a: c3 65 2c     jp   $2C65
ac4d: 3a d6 c0     ld   a,($C0D6)
ac50: e6 07        and  $07
ac52: 20 11        jr   nz,$AC65
ac54: 79           ld   a,c
ac55: dd 4e 14     ld   c,(ix+$14)
ac58: cd 60 33     call $3360
ac5b: 4f           ld   c,a
ac5c: dd 96 14     sub  (ix+$14)
ac5f: 81           add  a,c
ac60: e6 1e        and  $1E
ac62: dd 77 14     ld   (ix+$14),a
ac65: dd 5e 01     ld   e,(ix+$01)
ac68: dd 56 02     ld   d,(ix+$02)
ac6b: dd 6e 04     ld   l,(ix+$04)
ac6e: dd 66 05     ld   h,(ix+$05)
ac71: dd 7e 14     ld   a,(ix+$14)
ac74: 0f           rrca
ac75: c6 d8        add  a,$D8
ac77: 4f           ld   c,a
ac78: 06 02        ld   b,$02
ac7a: dd 7e 0f     ld   a,(ix+$0f)
ac7d: c6 04        add  a,$04
ac7f: cf           rst  $08
ac80: dd 7e 07     ld   a,(ix+$07)
ac83: e6 1c        and  $1C
ac85: 0f           rrca
ac86: 5f           ld   e,a
ac87: 16 00        ld   d,$00
ac89: dd 6e 15     ld   l,(ix+$15)
ac8c: dd 66 16     ld   h,(ix+$16)
ac8f: 19           add  hl,de
ac90: 5e           ld   e,(hl)
ac91: 23           inc  hl
ac92: 56           ld   d,(hl)
ac93: eb           ex   de,hl
ac94: 7e           ld   a,(hl)
ac95: 5f           ld   e,a
ac96: 3a d6 c0     ld   a,($C0D6)
ac99: e6 04        and  $04
ac9b: 7b           ld   a,e
ac9c: 28 02        jr   z,$ACA0
ac9e: c6 18        add  a,$18
aca0: 23           inc  hl
aca1: 5e           ld   e,(hl)
aca2: 23           inc  hl
aca3: 56           ld   d,(hl)
aca4: 23           inc  hl
aca5: 4e           ld   c,(hl)
aca6: 23           inc  hl
aca7: 46           ld   b,(hl)
aca8: e5           push hl
aca9: dd 6e 01     ld   l,(ix+$01)
acac: dd 66 02     ld   h,(ix+$02)
acaf: 19           add  hl,de
acb0: eb           ex   de,hl
acb1: dd 6e 04     ld   l,(ix+$04)
acb4: dd 66 05     ld   h,(ix+$05)
acb7: 09           add  hl,bc
acb8: 4f           ld   c,a
acb9: dd 46 03     ld   b,(ix+$03)
acbc: 08           ex   af,af'
acbd: dd 7e 0f     ld   a,(ix+$0f)
acc0: cf           rst  $08
acc1: e1           pop  hl
acc2: 08           ex   af,af'
acc3: 3c           inc  a
acc4: 23           inc  hl
acc5: 5e           ld   e,(hl)
acc6: 23           inc  hl
acc7: 56           ld   d,(hl)
acc8: 23           inc  hl
acc9: 4e           ld   c,(hl)
acca: 23           inc  hl
accb: 46           ld   b,(hl)
accc: dd 6e 01     ld   l,(ix+$01)
accf: dd 66 02     ld   h,(ix+$02)
acd2: 19           add  hl,de
acd3: eb           ex   de,hl
acd4: dd 6e 04     ld   l,(ix+$04)
acd7: dd 66 05     ld   h,(ix+$05)
acda: 09           add  hl,bc
acdb: 4f           ld   c,a
acdc: dd 46 03     ld   b,(ix+$03)
acdf: dd 7e 0f     ld   a,(ix+$0f)
ace2: 3c           inc  a
ace3: c3 08 00     jp   $0008
ace6: f6 2c        or   $2C
ace8: ff           rst  $38
ace9: 2c           inc  l
acea: ff           rst  $38
aceb: 2c           inc  l
acec: 07           rlca
aced: 2d           dec  l
acee: 07           rlca
acef: 2d           dec  l
acf0: 10 2d        djnz $AD1F
acf2: 10 2d        djnz $AD21
acf4: 10 2d        djnz $AD23
acf6: 00           nop
acf7: 00           nop
acf8: 04           inc  b
acf9: 00           nop
acfa: 00           nop
acfb: 00           nop
acfc: fc 00 00     call m,$0000
acff: 00           nop
ad00: 00           nop
ad01: 00           nop
ad02: fc 00 00     call m,$0000
ad05: 00           nop
ad06: 04           inc  b
ad07: 04           inc  b
ad08: 00           nop
ad09: 04           inc  b
ad0a: 00           nop
ad0b: 00           nop
ad0c: 00           nop
ad0d: fc 00 00     call m,$0000
ad10: 14           inc  d
ad11: 2d           dec  l
ad12: 1e 2d        ld   e,$2D
ad14: 97           sub  a
ad15: 10 10        djnz $AD27
ad17: 00           nop
ad18: 10 00        djnz $AD1A
ad1a: 10 00        djnz $AD1C
ad1c: 10 00        djnz $AD1E
ad1e: f9           ld   sp,hl
ad1f: 00           nop
ad20: 00           nop
ad21: 00           nop
ad22: 00           nop
ad23: 00           nop
ad24: 00           nop
ad25: 00           nop
ad26: 00           nop
ad27: 00           nop
ad28: 00           nop
ad29: 00           nop
ad2a: 00           nop
ad2b: 00           nop
ad2c: 00           nop
ad2d: 00           nop
ad2e: 00           nop
ad2f: 00           nop
ad30: 3a 3f c0     ld   a,($C03F)
ad33: f6 01        or   $01
ad35: 32 3e c0     ld   ($C03E),a
ad38: cd 87 33     call $3387
ad3b: 3a 3d c0     ld   a,($C03D)
ad3e: da cf 04     jp   c,$04CF
ad41: dd 36 1d 13  ld   (ix+$1d),$13
ad45: dd 36 1e 00  ld   (ix+$1e),$00
ad49: 3a 3e c0     ld   a,($C03E)
ad4c: 07           rlca
ad4d: da 41 2e     jp   c,$2E41
ad50: 3a 40 c0     ld   a,($C040)
ad53: dd 77 05     ld   (ix+$05),a
ad56: dd 36 02 94  ld   (ix+$02),$94
ad5a: dd 36 10 00  ld   (ix+$10),$00
ad5e: dd 36 01 00  ld   (ix+$01),$00
ad62: dd 36 04 00  ld   (ix+$04),$00
ad66: dd 36 03 08  ld   (ix+$03),$08
ad6a: dd cb 06 fe  set  7,(ix+$06)
ad6e: dd 36 07 00  ld   (ix+$07),$00
ad72: dd 36 0b 04  ld   (ix+$0b),$04
ad76: dd 36 0c 04  ld   (ix+$0c),$04
ad7a: dd 36 0d 04  ld   (ix+$0d),$04
ad7e: dd 36 0e 04  ld   (ix+$0e),$04
ad82: dd 36 00 31  ld   (ix+$00),$31
ad86: dd 36 1c ff  ld   (ix+$1c),$FF
ad8a: dd 22 3f c0  ld   ($C03F),ix
ad8e: c3 0f 2e     jp   $2E0F
ad91: 3a 3e c0     ld   a,($C03E)
ad94: b7           or   a
ad95: 28 99        jr   z,$AD30
ad97: 07           rlca
ad98: 30 19        jr   nc,$ADB3
ad9a: cd e2 2a     call $2AE2
ad9d: 3a d6 c0     ld   a,($C0D6)
ada0: e6 03        and  $03
ada2: 20 09        jr   nz,$ADAD
ada4: dd 7e 15     ld   a,(ix+$15)
ada7: b7           or   a
ada8: 28 03        jr   z,$ADAD
adaa: dd 35 15     dec  (ix+$15)
adad: cd 56 2a     call $2A56
adb0: c3 0d 2a     jp   $2A0D
adb3: cd e2 2a     call $2AE2
adb6: 3a d6 c0     ld   a,($C0D6)
adb9: 3c           inc  a
adba: e6 03        and  $03
adbc: 20 51        jr   nz,$AE0F
adbe: cd fe 32     call $32FE
adc1: 4f           ld   c,a
adc2: e6 1e        and  $1E
adc4: dd be 07     cp   (ix+$07)
adc7: 28 14        jr   z,$ADDD
adc9: 79           ld   a,c
adca: dd 4e 07     ld   c,(ix+$07)
adcd: cd 60 33     call $3360
add0: 4f           ld   c,a
add1: dd 96 07     sub  (ix+$07)
add4: 81           add  a,c
add5: e6 1e        and  $1E
add7: dd 77 07     ld   (ix+$07),a
adda: c3 0f 2e     jp   $2E0F
addd: dd 7e 10     ld   a,(ix+$10)
ade0: b7           or   a
ade1: 28 06        jr   z,$ADE9
ade3: dd 35 10     dec  (ix+$10)
ade6: c3 0f 2e     jp   $2E0F
ade9: dd 5e 07     ld   e,(ix+$07)
adec: 16 00        ld   d,$00
adee: 21 77 2b     ld   hl,$2B77
adf1: 19           add  hl,de
adf2: 5e           ld   e,(hl)
adf3: 23           inc  hl
adf4: 56           ld   d,(hl)
adf5: dd 7e 02     ld   a,(ix+$02)
adf8: 83           add  a,e
adf9: 5f           ld   e,a
adfa: dd 7e 05     ld   a,(ix+$05)
adfd: 82           add  a,d
adfe: 57           ld   d,a
adff: 79           ld   a,c
ae00: cd 92 32     call $3292
ae03: cd 1c 2b     call $2B1C
ae06: 0f           rrca
ae07: 0f           rrca
ae08: d6 02        sub  $02
ae0a: e6 3f        and  $3F
ae0c: dd 77 10     ld   (ix+$10),a
ae0f: cd 02 04     call $0402
ae12: dd 7e 07     ld   a,(ix+$07)
ae15: 5f           ld   e,a
ae16: 0f           rrca
ae17: c6 98        add  a,$98
ae19: cb 03        rlc  e
ae1b: 16 00        ld   d,$00
ae1d: 21 91 2e     ld   hl,$2E91
ae20: 19           add  hl,de
ae21: 5e           ld   e,(hl)
ae22: 23           inc  hl
ae23: 56           ld   d,(hl)
ae24: 23           inc  hl
ae25: 4e           ld   c,(hl)
ae26: 23           inc  hl
ae27: 46           ld   b,(hl)
ae28: dd 6e 01     ld   l,(ix+$01)
ae2b: dd 66 02     ld   h,(ix+$02)
ae2e: 19           add  hl,de
ae2f: eb           ex   de,hl
ae30: dd 6e 04     ld   l,(ix+$04)
ae33: dd 66 05     ld   h,(ix+$05)
ae36: 09           add  hl,bc
ae37: 4f           ld   c,a
ae38: 06 08        ld   b,$08
ae3a: dd 7e 0f     ld   a,(ix+$0f)
ae3d: 3c           inc  a
ae3e: c3 08 00     jp   $0008
ae41: dd 36 1c 00  ld   (ix+$1c),$00
ae45: 3a 40 c0     ld   a,($C040)
ae48: dd 77 05     ld   (ix+$05),a
ae4b: fe 3c        cp   $3C
ae4d: 3e 08        ld   a,$08
ae4f: 38 02        jr   c,$AE53
ae51: 3e 18        ld   a,$18
ae53: dd 77 14     ld   (ix+$14),a
ae56: dd 36 02 94  ld   (ix+$02),$94
ae5a: dd 36 01 00  ld   (ix+$01),$00
ae5e: dd 36 04 00  ld   (ix+$04),$00
ae62: dd 36 03 4a  ld   (ix+$03),$4A
ae66: dd cb 06 fe  set  7,(ix+$06)
ae6a: dd 36 0b 04  ld   (ix+$0b),$04
ae6e: dd 36 0c 06  ld   (ix+$0c),$06
ae72: dd 36 0d 04  ld   (ix+$0d),$04
ae76: dd 36 0e 04  ld   (ix+$0e),$04
ae7a: dd 7e 0f     ld   a,(ix+$0f)
ae7d: dd 77 17     ld   (ix+$17),a
ae80: dd 22 3f c0  ld   ($C03F),ix
ae84: 3a 3d c0     ld   a,($C03D)
ae87: e6 03        and  $03
ae89: 07           rlca
ae8a: 07           rlca
ae8b: 07           rlca
ae8c: 07           rlca
ae8d: dd 77 15     ld   (ix+$15),a
ae90: c9           ret
ae91: 00           nop
ae92: 05           dec  b
ae93: 00           nop
ae94: 00           nop
ae95: 00           nop
ae96: 04           inc  b
ae97: 80           add  a,b
ae98: 01 00 03     ld   bc,$0300
ae9b: 00           nop
ae9c: 03           inc  bc
ae9d: 80           add  a,b
ae9e: 01 00 04     ld   bc,$0400
aea1: 00           nop
aea2: 00           nop
aea3: 00           nop
aea4: 05           dec  b
aea5: 80           add  a,b
aea6: fe 00        cp   $00
aea8: 04           inc  b
aea9: 00           nop
aeaa: fd           db   $fd
aeab: 00           nop
aeac: 03           inc  bc
aead: 80           add  a,b
aeae: fc 00 02     call m,$0200
aeb1: 00           nop
aeb2: fb           ei
aeb3: 00           nop
aeb4: 00           nop
aeb5: 00           nop
aeb6: fc 00 fe     call m,$FE00
aeb9: 00           nop
aeba: fd           db   $fd
aebb: 00           nop
aebc: fd           db   $fd
aebd: 00           nop
aebe: fe 80        cp   $80
aec0: fb           ei
aec1: 00           nop
aec2: 00           nop
aec3: 80           add  a,b
aec4: fa 80 02     jp   m,$0280
aec7: 80           add  a,b
aec8: fb           ei
aec9: 00           nop
aeca: 03           inc  bc
aecb: 00           nop
aecc: fd           db   $fd
aecd: 00           nop
aece: 04           inc  b
aecf: 00           nop
aed0: fe 34        cp   $34
aed2: cd 87 33     call $3387
aed5: 3a 3d c0     ld   a,($C03D)
aed8: da cf 04     jp   c,$04CF
aedb: 11 47 00     ld   de,$0047
aede: 21 98 c1     ld   hl,$C198
aee1: 19           add  hl,de
aee2: 7e           ld   a,(hl)
aee3: b7           or   a
aee4: ca eb 2e     jp   z,$2EEB
aee7: af           xor  a
aee8: 00           nop
aee9: 00           nop
aeea: 00           nop
aeeb: dd e5        push ix
aeed: e1           pop  hl
aeee: 23           inc  hl
aeef: 36 00        ld   (hl),$00
aef1: 23           inc  hl
aef2: 36 a0        ld   (hl),$A0
aef4: 23           inc  hl
aef5: 36 02        ld   (hl),$02
aef7: 23           inc  hl
aef8: 36 00        ld   (hl),$00
aefa: 23           inc  hl
aefb: 3a 40 c0     ld   a,($C040)
aefe: 77           ld   (hl),a
aeff: 23           inc  hl
af00: cb fe        set  7,(hl)
af02: 23           inc  hl
af03: 23           inc  hl
af04: 11 95 34     ld   de,$3495
af07: 73           ld   (hl),e
af08: 23           inc  hl
af09: 72           ld   (hl),d
af0a: 23           inc  hl
af0b: 36 00        ld   (hl),$00
af0d: 23           inc  hl
af0e: 36 0c        ld   (hl),$0C
af10: 23           inc  hl
af11: 36 0c        ld   (hl),$0C
af13: 23           inc  hl
af14: 36 0a        ld   (hl),$0A
af16: 23           inc  hl
af17: 36 0c        ld   (hl),$0C
af19: 23           inc  hl
af1a: 23           inc  hl
af1b: 3a 3d c0     ld   a,($C03D)
af1e: e6 01        and  $01
af20: 07           rlca
af21: 07           rlca
af22: 07           rlca
af23: 07           rlca
af24: c6 6c        add  a,$6C
af26: 77           ld   (hl),a
af27: 23           inc  hl
af28: 36 00        ld   (hl),$00
af2a: 23           inc  hl
af2b: 36 00        ld   (hl),$00
af2d: 23           inc  hl
af2e: 36 00        ld   (hl),$00
af30: dd 36 1c 00  ld   (ix+$1c),$00
af34: dd 36 1d 00  ld   (ix+$1d),$00
af38: dd 36 1e 07  ld   (ix+$1e),$07
af3c: 3a 3f c0     ld   a,($C03F)
af3f: dd 22 3f c0  ld   ($C03F),ix
af43: 07           rlca
af44: 6f           ld   l,a
af45: 26 00        ld   h,$00
af47: 11 c9 31     ld   de,$31C9
af4a: 19           add  hl,de
af4b: 5e           ld   e,(hl)
af4c: 23           inc  hl
af4d: 56           ld   d,(hl)
af4e: eb           ex   de,hl
af4f: c3 ad 30     jp   $30AD
af52: 21 3e c0     ld   hl,$C03E
af55: cb 46        bit  0,(hl)
af57: ca d1 2e     jp   z,$2ED1
af5a: dd 2a 3f c0  ld   ix,($C03F)
af5e: cd 9b 33     call $339B
af61: dd cb 06 6e  bit  5,(ix+$06)
af65: c2 9a 2f     jp   nz,$2F9A
af68: dd cb 06 76  bit  6,(ix+$06)
af6c: 28 2c        jr   z,$AF9A
af6e: 3e 0c        ld   a,$0C
af70: cd 15 08     call $0815
af73: 11 17 00     ld   de,$0017
af76: cd 93 03     call $0393
af79: dd cb 06 b6  res  6,(ix+$06)
af7d: dd 36 03 0a  ld   (ix+$03),$0A
af81: dd 34 0a     inc  (ix+$0a)
af84: dd 7e 0a     ld   a,(ix+$0a)
af87: fe 14        cp   $14
af89: 38 0f        jr   c,$AF9A
af8b: dd cb 06 ee  set  5,(ix+$06)
af8f: dd 36 18 00  ld   (ix+$18),$00
af93: dd cb 06 de  set  3,(ix+$06)
af97: c3 c9 30     jp   $30C9
af9a: dd 7e 02     ld   a,(ix+$02)
af9d: c6 14        add  a,$14
af9f: fe fc        cp   $FC
afa1: 38 16        jr   c,$AFB9
afa3: 3a 3d c0     ld   a,($C03D)
afa6: cd cf 04     call $04CF
afa9: dd 36 06 00  ld   (ix+$06),$00
afad: dd 7e 10     ld   a,(ix+$10)
afb0: 06 10        ld   b,$10
afb2: cd 7a 04     call $047A
afb5: 3c           inc  a
afb6: 10 fa        djnz $AFB2
afb8: c9           ret
afb9: dd cb 06 6e  bit  5,(ix+$06)
afbd: c2 c9 30     jp   nz,$30C9
afc0: dd 7e 18     ld   a,(ix+$18)
afc3: b7           or   a
afc4: c4 b6 33     call nz,$33B6
afc7: cd fe 32     call $32FE
afca: 4f           ld   c,a
afcb: dd e5        push ix
afcd: e1           pop  hl
afce: 11 11 00     ld   de,$0011
afd1: 19           add  hl,de
afd2: 3a d6 c0     ld   a,($C0D6)
afd5: 57           ld   d,a
afd6: e6 06        and  $06
afd8: ca 52 30     jp   z,$3052
afdb: 0f           rrca
afdc: 47           ld   b,a
afdd: dd 7e 02     ld   a,(ix+$02)
afe0: d6 06        sub  $06
afe2: 5f           ld   e,a
afe3: 79           ld   a,c
afe4: 10 13        djnz $AFF9
afe6: e6 1e        and  $1E
afe8: be           cp   (hl)
afe9: 20 5a        jr   nz,$B045
afeb: 7a           ld   a,d
afec: e6 39        and  $39
afee: 20 62        jr   nz,$B052
aff0: dd 7e 05     ld   a,(ix+$05)
aff3: d6 01        sub  $01
aff5: 57           ld   d,a
aff6: c3 2c 30     jp   $302C
aff9: 23           inc  hl
affa: 10 19        djnz $B015
affc: 3d           dec  a
affd: e6 1f        and  $1F
afff: 4f           ld   c,a
b000: e6 1e        and  $1E
b002: be           cp   (hl)
b003: 20 40        jr   nz,$B045
b005: 7a           ld   a,d
b006: e6 79        and  $79
b008: fe 20        cp   $20
b00a: 20 46        jr   nz,$B052
b00c: dd 7e 05     ld   a,(ix+$05)
b00f: d6 06        sub  $06
b011: 57           ld   d,a
b012: c3 2c 30     jp   $302C
b015: 23           inc  hl
b016: 3c           inc  a
b017: e6 1f        and  $1F
b019: 4f           ld   c,a
b01a: e6 1e        and  $1E
b01c: be           cp   (hl)
b01d: 20 26        jr   nz,$B045
b01f: 7a           ld   a,d
b020: e6 79        and  $79
b022: fe 60        cp   $60
b024: 20 2c        jr   nz,$B052
b026: dd 7e 05     ld   a,(ix+$05)
b029: c6 05        add  a,$05
b02b: 57           ld   d,a
b02c: cd 92 32     call $3292
b02f: 38 21        jr   c,$B052
b031: 3a 43 c2     ld   a,($C243)
b034: 0f           rrca
b035: 0f           rrca
b036: 79           ld   a,c
b037: 3c           inc  a
b038: 30 02        jr   nc,$B03C
b03a: d6 02        sub  $02
b03c: e6 1f        and  $1F
b03e: 4f           ld   c,a
b03f: cd 92 32     call $3292
b042: c3 52 30     jp   $3052
b045: 79           ld   a,c
b046: 4e           ld   c,(hl)
b047: e5           push hl
b048: cd 60 33     call $3360
b04b: e1           pop  hl
b04c: 4f           ld   c,a
b04d: 96           sub  (hl)
b04e: 81           add  a,c
b04f: e6 1e        and  $1E
b051: 77           ld   (hl),a
b052: dd 7e 0f     ld   a,(ix+$0f)
b055: dd 6e 01     ld   l,(ix+$01)
b058: dd 66 02     ld   h,(ix+$02)
b05b: 11 00 fc     ld   de,$FC00
b05e: 19           add  hl,de
b05f: eb           ex   de,hl
b060: dd 6e 04     ld   l,(ix+$04)
b063: dd 66 05     ld   h,(ix+$05)
b066: 01 00 ff     ld   bc,$FF00
b069: 09           add  hl,bc
b06a: 47           ld   b,a
b06b: dd 7e 11     ld   a,(ix+$11)
b06e: 0f           rrca
b06f: c6 d8        add  a,$D8
b071: 4f           ld   c,a
b072: 78           ld   a,b
b073: 06 02        ld   b,$02
b075: f5           push af
b076: e5           push hl
b077: d5           push de
b078: cf           rst  $08
b079: d1           pop  de
b07a: e1           pop  hl
b07b: 01 00 fb     ld   bc,$FB00
b07e: 09           add  hl,bc
b07f: c1           pop  bc
b080: 04           inc  b
b081: dd 7e 12     ld   a,(ix+$12)
b084: 0f           rrca
b085: c6 d8        add  a,$D8
b087: 4f           ld   c,a
b088: 78           ld   a,b
b089: 06 02        ld   b,$02
b08b: f5           push af
b08c: e5           push hl
b08d: d5           push de
b08e: cf           rst  $08
b08f: d1           pop  de
b090: e1           pop  hl
b091: 01 00 0a     ld   bc,$0A00
b094: 09           add  hl,bc
b095: c1           pop  bc
b096: 04           inc  b
b097: dd 7e 13     ld   a,(ix+$13)
b09a: 0f           rrca
b09b: c6 d8        add  a,$D8
b09d: 4f           ld   c,a
b09e: 78           ld   a,b
b09f: 06 02        ld   b,$02
b0a1: cf           rst  $08
b0a2: dd 35 19     dec  (ix+$19)
b0a5: 20 22        jr   nz,$B0C9
b0a7: dd 6e 16     ld   l,(ix+$16)
b0aa: dd 66 17     ld   h,(ix+$17)
b0ad: 7e           ld   a,(hl)
b0ae: e6 03        and  $03
b0b0: dd 77 18     ld   (ix+$18),a
b0b3: e6 01        and  $01
b0b5: 07           rlca
b0b6: 07           rlca
b0b7: 07           rlca
b0b8: 07           rlca
b0b9: dd 77 07     ld   (ix+$07),a
b0bc: 7e           ld   a,(hl)
b0bd: e6 fc        and  $FC
b0bf: dd 77 19     ld   (ix+$19),a
b0c2: 23           inc  hl
b0c3: dd 75 16     ld   (ix+$16),l
b0c6: dd 74 17     ld   (ix+$17),h
b0c9: dd cb 06 5e  bit  3,(ix+$06)
b0cd: 28 04        jr   z,$B0D3
b0cf: dd 36 03 02  ld   (ix+$03),$02
b0d3: fd 21 a9 31  ld   iy,$31A9
b0d7: dd 7e 18     ld   a,(ix+$18)
b0da: b7           or   a
b0db: 28 0b        jr   z,$B0E8
b0dd: 3a d6 c0     ld   a,($C0D6)
b0e0: e6 04        and  $04
b0e2: 28 04        jr   z,$B0E8
b0e4: fd 21 b9 31  ld   iy,$31B9
b0e8: dd 6e 01     ld   l,(ix+$01)
b0eb: dd 66 02     ld   h,(ix+$02)
b0ee: e5           push hl
b0ef: 11 00 08     ld   de,$0800
b0f2: 19           add  hl,de
b0f3: dd 75 01     ld   (ix+$01),l
b0f6: dd 74 02     ld   (ix+$02),h
b0f9: dd 6e 04     ld   l,(ix+$04)
b0fc: dd 66 05     ld   h,(ix+$05)
b0ff: e5           push hl
b100: 11 00 f8     ld   de,$F800
b103: 19           add  hl,de
b104: dd 75 04     ld   (ix+$04),l
b107: dd 74 05     ld   (ix+$05),h
b10a: dd 7e 0f     ld   a,(ix+$0f)
b10d: f5           push af
b10e: dd 7e 10     ld   a,(ix+$10)
b111: dd 77 0f     ld   (ix+$0f),a
b114: cd 9e 1b     call $1B9E
b117: dd 6e 04     ld   l,(ix+$04)
b11a: dd 66 05     ld   h,(ix+$05)
b11d: 11 00 10     ld   de,$1000
b120: 19           add  hl,de
b121: dd 75 04     ld   (ix+$04),l
b124: dd 74 05     ld   (ix+$05),h
b127: 11 04 00     ld   de,$0004
b12a: fd 19        add  iy,de
b12c: dd 7e 0f     ld   a,(ix+$0f)
b12f: 83           add  a,e
b130: dd 77 0f     ld   (ix+$0f),a
b133: cd 9e 1b     call $1B9E
b136: dd 6e 01     ld   l,(ix+$01)
b139: dd 66 02     ld   h,(ix+$02)
b13c: 11 00 f0     ld   de,$F000
b13f: 19           add  hl,de
b140: dd 75 01     ld   (ix+$01),l
b143: dd 74 02     ld   (ix+$02),h
b146: dd 6e 04     ld   l,(ix+$04)
b149: dd 66 05     ld   h,(ix+$05)
b14c: 19           add  hl,de
b14d: dd 75 04     ld   (ix+$04),l
b150: dd 74 05     ld   (ix+$05),h
b153: 11 04 00     ld   de,$0004
b156: fd 19        add  iy,de
b158: dd 7e 0f     ld   a,(ix+$0f)
b15b: 83           add  a,e
b15c: dd 77 0f     ld   (ix+$0f),a
b15f: cd 9e 1b     call $1B9E
b162: dd 6e 04     ld   l,(ix+$04)
b165: dd 66 05     ld   h,(ix+$05)
b168: 11 00 10     ld   de,$1000
b16b: 19           add  hl,de
b16c: dd 75 04     ld   (ix+$04),l
b16f: dd 74 05     ld   (ix+$05),h
b172: 11 04 00     ld   de,$0004
b175: fd 19        add  iy,de
b177: dd 7e 0f     ld   a,(ix+$0f)
b17a: 83           add  a,e
b17b: dd 77 0f     ld   (ix+$0f),a
b17e: cd 9e 1b     call $1B9E
b181: f1           pop  af
b182: dd 77 0f     ld   (ix+$0f),a
b185: e1           pop  hl
b186: dd 75 04     ld   (ix+$04),l
b189: dd 74 05     ld   (ix+$05),h
b18c: e1           pop  hl
b18d: dd 75 01     ld   (ix+$01),l
b190: dd 74 02     ld   (ix+$02),h
b193: dd 36 03 02  ld   (ix+$03),$02
b197: dd 7e 06     ld   a,(ix+$06)
b19a: e6 28        and  $28
b19c: c8           ret  z
b19d: dd 36 03 08  ld   (ix+$03),$08
b1a1: e6 08        and  $08
b1a3: c8           ret  z
b1a4: dd 36 03 0e  ld   (ix+$03),$0E
b1a8: c9           ret
b1a9: c0           ret  nz
b1aa: c1           pop  bc
b1ab: c4 c5 c2     call nz,$C2C5
b1ae: c3 c6 c7     jp   $C7C6
b1b1: c8           ret  z
b1b2: c9           ret
b1b3: cc cd ca     call z,$CACD
b1b6: cb ce        set  1,(hl)
b1b8: cf           rst  $08
b1b9: d0           ret  nc
b1ba: c1           pop  bc
b1bb: d1           pop  de
b1bc: c5           push bc
b1bd: c2 d4 c6     jp   nz,$C6D4
b1c0: d5           push de
b1c1: d2 c9 d3     jp   nc,$D3C9
b1c4: cd ca d6     call $D6CA
b1c7: ce d7        adc  a,$D7
b1c9: d1           pop  de
b1ca: 31 dd 31     ld   sp,$31DD
b1cd: e9           jp   (hl)
b1ce: 31 f6 31     ld   sp,$31F6
b1d1: a1           and  c
b1d2: 20 52        jr   nz,$B226
b1d4: 20 51        jr   nz,$B227
b1d6: 92           sub  d
b1d7: 40           ld   b,b
b1d8: 72           ld   (hl),d
b1d9: 61           ld   h,c
b1da: 40           ld   b,b
b1db: f1           pop  af
b1dc: f1           pop  af
b1dd: 61           ld   h,c
b1de: 40           ld   b,b
b1df: 92           sub  d
b1e0: 31 52 40     ld   sp,$4052
b1e3: 41           ld   b,c
b1e4: 82           add  a,d
b1e5: 20 22        jr   nz,$B209
b1e7: f1           pop  af
b1e8: f1           pop  af
b1e9: 91           sub  c
b1ea: 20 92        jr   nz,$B17E
b1ec: 40           ld   b,b
b1ed: 22 21 10     ld   ($1021),hl
b1f0: 52           ld   d,d
b1f1: 20 32        jr   nz,$B225
b1f3: 80           add  a,b
b1f4: f1           pop  af
b1f5: f1           pop  af
b1f6: 3c           inc  a
b1f7: 32 3e c0     ld   ($C03E),a
b1fa: 3a 2c c2     ld   a,($C22C)
b1fd: e6 f0        and  $F0
b1ff: 0f           rrca
b200: 0f           rrca
b201: 0f           rrca
b202: 0f           rrca
b203: 4f           ld   c,a
b204: 3a 0a c8     ld   a,($C80A)
b207: e6 0c        and  $0C
b209: 0f           rrca
b20a: 0f           rrca
b20b: 81           add  a,c
b20c: 11 10 00     ld   de,$0010
b20f: 21 95 35     ld   hl,$3595
b212: fe 04        cp   $04
b214: 38 03        jr   c,$B219
b216: 21 b5 35     ld   hl,$35B5
b219: dd 36 00 00  ld   (ix+$00),$00
b21d: dd 36 03 0e  ld   (ix+$03),$0E
b221: dd 36 06 00  ld   (ix+$06),$00
b225: dd 75 08     ld   (ix+$08),l
b228: dd 74 09     ld   (ix+$09),h
b22b: dd 36 0b 00  ld   (ix+$0b),$00
b22f: dd 36 0c 01  ld   (ix+$0c),$01
b233: dd 36 0d 00  ld   (ix+$0d),$00
b237: dd 36 0e 01  ld   (ix+$0e),$01
b23b: dd 19        add  ix,de
b23d: 10 da        djnz $B219
b23f: c9           ret
b240: dd 21 2d c6  ld   ix,$C62D
b244: 11 10 00     ld   de,$0010
b247: 06 10        ld   b,$10
b249: 3a 3e c0     ld   a,($C03E)
b24c: b7           or   a
b24d: 28 a7        jr   z,$B1F6
b24f: dd 7e 06     ld   a,(ix+$06)
b252: b7           or   a
b253: d9           exx
b254: c4 5d 32     call nz,$325D
b257: d9           exx
b258: dd 19        add  ix,de
b25a: 10 f3        djnz $B24F
b25c: c9           ret
b25d: dd cb 06 76  bit  6,(ix+$06)
b261: 20 20        jr   nz,$B283
b263: dd 7e 02     ld   a,(ix+$02)
b266: fe 90        cp   $90
b268: 30 19        jr   nc,$B283
b26a: dd 7e 05     ld   a,(ix+$05)
b26d: fe 78        cp   $78
b26f: 30 12        jr   nc,$B283
b271: cd b6 33     call $33B6
b274: 3a d6 c0     ld   a,($C0D6)
b277: e6 0c        and  $0C
b279: 0f           rrca
b27a: 0f           rrca
b27b: c6 38        add  a,$38
b27d: dd 77 00     ld   (ix+$00),a
b280: c3 02 04     jp   $0402
b283: dd 36 06 00  ld   (ix+$06),$00
b287: dd 36 01 00  ld   (ix+$01),$00
b28b: dd 36 04 00  ld   (ix+$04),$00
b28f: c3 62 04     jp   $0462
b292: 3a 1f c2     ld   a,($C21F)
b295: e6 82        and  $82
b297: c0           ret  nz
b298: d5           push de
b299: 21 33 c6     ld   hl,$C633
b29c: 11 10 00     ld   de,$0010
b29f: 06 10        ld   b,$10
b2a1: 7e           ld   a,(hl)
b2a2: b7           or   a
b2a3: 28 06        jr   z,$B2AB
b2a5: 19           add  hl,de
b2a6: 10 f9        djnz $B2A1
b2a8: d1           pop  de
b2a9: 37           scf
b2aa: c9           ret
b2ab: d1           pop  de
b2ac: cb fe        set  7,(hl)
b2ae: 23           inc  hl
b2af: 71           ld   (hl),c
b2b0: 2b           dec  hl
b2b1: 2b           dec  hl
b2b2: 72           ld   (hl),d
b2b3: 2b           dec  hl
b2b4: 2b           dec  hl
b2b5: 2b           dec  hl
b2b6: 73           ld   (hl),e
b2b7: c9           ret
b2b8: 06 14        ld   b,$14
b2ba: 21 2d c7     ld   hl,$C72D
b2bd: 7e           ld   a,(hl)
b2be: b7           or   a
b2bf: 20 07        jr   nz,$B2C8
b2c1: 11 06 00     ld   de,$0006
b2c4: 19           add  hl,de
b2c5: 10 f6        djnz $B2BD
b2c7: c9           ret
b2c8: 3c           inc  a
b2c9: e6 f7        and  $F7
b2cb: f6 04        or   $04
b2cd: 77           ld   (hl),a
b2ce: 23           inc  hl
b2cf: 7e           ld   a,(hl)
b2d0: 07           rlca
b2d1: 30 0f        jr   nc,$B2E2
b2d3: 36 00        ld   (hl),$00
b2d5: 23           inc  hl
b2d6: 7e           ld   a,(hl)
b2d7: fe f7        cp   $F7
b2d9: 20 0b        jr   nz,$B2E6
b2db: 2b           dec  hl
b2dc: 2b           dec  hl
b2dd: 36 00        ld   (hl),$00
b2df: c3 c1 32     jp   $32C1
b2e2: 36 80        ld   (hl),$80
b2e4: 23           inc  hl
b2e5: 35           dec  (hl)
b2e6: 2b           dec  hl
b2e7: 2b           dec  hl
b2e8: e5           push hl
b2e9: c5           push bc
b2ea: eb           ex   de,hl
b2eb: 78           ld   a,b
b2ec: 3d           dec  a
b2ed: 07           rlca
b2ee: 07           rlca
b2ef: 6f           ld   l,a
b2f0: 01 00 e0     ld   bc,$E000
b2f3: 61           ld   h,c
b2f4: 09           add  hl,bc
b2f5: eb           ex   de,hl
b2f6: cd 10 04     call $0410
b2f9: c1           pop  bc
b2fa: e1           pop  hl
b2fb: c3 c1 32     jp   $32C1
b2fe: 3a 52 c2     ld   a,($C252)
b301: 67           ld   h,a
b302: 3a 4f c2     ld   a,($C24F)
b305: 6f           ld   l,a
b306: 7d           ld   a,l
b307: dd 5e 02     ld   e,(ix+$02)
b30a: dd 56 05     ld   d,(ix+$05)
b30d: 93           sub  e
b30e: 01 04 01     ld   bc,$0104
b311: 1e 1c        ld   e,$1C
b313: 30 07        jr   nc,$B31C
b315: ed 44        neg
b317: 01 0c 02     ld   bc,$020C
b31a: 1e 14        ld   e,$14
b31c: 6f           ld   l,a
b31d: 7c           ld   a,h
b31e: 92           sub  d
b31f: 30 04        jr   nc,$B325
b321: ed 44        neg
b323: 04           inc  b
b324: 4b           ld   c,e
b325: 5f           ld   e,a
b326: eb           ex   de,hl
b327: 10 fd        djnz $B326
b329: 7d           ld   a,l
b32a: bb           cp   e
b32b: 30 03        jr   nc,$B330
b32d: 06 80        ld   b,$80
b32f: eb           ex   de,hl
b330: 7d           ld   a,l
b331: 93           sub  e
b332: 93           sub  e
b333: 30 0d        jr   nc,$B342
b335: 83           add  a,e
b336: 87           add  a,a
b337: 38 1b        jr   c,$B354
b339: 87           add  a,a
b33a: 38 18        jr   c,$B354
b33c: bb           cp   e
b33d: 30 15        jr   nc,$B354
b33f: c3 55 33     jp   $3355
b342: 04           inc  b
b343: 6f           ld   l,a
b344: 7b           ld   a,e
b345: bd           cp   l
b346: 30 0c        jr   nc,$B354
b348: 04           inc  b
b349: fe 20        cp   $20
b34b: 30 07        jr   nc,$B354
b34d: 87           add  a,a
b34e: 87           add  a,a
b34f: 87           add  a,a
b350: bd           cp   l
b351: 30 01        jr   nc,$B354
b353: 04           inc  b
b354: 04           inc  b
b355: 78           ld   a,b
b356: b7           or   a
b357: f2 5c 33     jp   p,$335C
b35a: ed 44        neg
b35c: 81           add  a,c
b35d: e6 1f        and  $1F
b35f: c9           ret
b360: b9           cp   c
b361: c8           ret  z
b362: 47           ld   b,a
b363: a9           xor  c
b364: e6 10        and  $10
b366: 78           ld   a,b
b367: 20 04        jr   nz,$B36D
b369: 91           sub  c
b36a: c3 7c 33     jp   $337C
b36d: b9           cp   c
b36e: 38 07        jr   c,$B377
b370: 91           sub  c
b371: fe 10        cp   $10
b373: 3f           ccf
b374: c3 7c 33     jp   $337C
b377: 91           sub  c
b378: ed 44        neg
b37a: fe 10        cp   $10
b37c: 79           ld   a,c
b37d: 38 04        jr   c,$B383
b37f: 3c           inc  a
b380: e6 1f        and  $1F
b382: c9           ret
b383: 3d           dec  a
b384: e6 1f        and  $1F
b386: c9           ret
b387: dd 21 6d c4  ld   ix,$C46D
b38b: 11 20 00     ld   de,$0020
b38e: 06 0e        ld   b,$0E
b390: dd 7e 06     ld   a,(ix+$06)
b393: b7           or   a
b394: c8           ret  z
b395: dd 19        add  ix,de
b397: 10 f7        djnz $B390
b399: 37           scf
b39a: c9           ret
b39b: 3a 44 c2     ld   a,($C244)
b39e: b7           or   a
b39f: c8           ret  z
b3a0: dd 6e 01     ld   l,(ix+$01)
b3a3: dd 66 02     ld   h,(ix+$02)
b3a6: 1e 00        ld   e,$00
b3a8: cb 3f        srl  a
b3aa: cb 1b        rr   e
b3ac: 57           ld   d,a
b3ad: ed 52        sbc  hl,de
b3af: dd 75 01     ld   (ix+$01),l
b3b2: dd 74 02     ld   (ix+$02),h
b3b5: c9           ret
b3b6: dd 6e 08     ld   l,(ix+$08)
b3b9: dd 66 09     ld   h,(ix+$09)
b3bc: dd 7e 07     ld   a,(ix+$07)
b3bf: 4f           ld   c,a
b3c0: e6 07        and  $07
b3c2: 07           rlca
b3c3: 07           rlca
b3c4: 5f           ld   e,a
b3c5: 16 00        ld   d,$00
b3c7: 19           add  hl,de
b3c8: 5e           ld   e,(hl)
b3c9: 23           inc  hl
b3ca: 56           ld   d,(hl)
b3cb: 23           inc  hl
b3cc: 7e           ld   a,(hl)
b3cd: 23           inc  hl
b3ce: 66           ld   h,(hl)
b3cf: 6f           ld   l,a
b3d0: 79           ld   a,c
b3d1: e6 18        and  $18
b3d3: 0f           rrca
b3d4: 0f           rrca
b3d5: cb 0f        rrc  a
b3d7: 20 1b        jr   nz,$B3F4
b3d9: dd 4e 04     ld   c,(ix+$04)
b3dc: dd 46 05     ld   b,(ix+$05)
b3df: 09           add  hl,bc
b3e0: dd 75 04     ld   (ix+$04),l
b3e3: dd 74 05     ld   (ix+$05),h
b3e6: dd 6e 01     ld   l,(ix+$01)
b3e9: dd 66 02     ld   h,(ix+$02)
b3ec: 19           add  hl,de
b3ed: dd 75 01     ld   (ix+$01),l
b3f0: dd 74 02     ld   (ix+$02),h
b3f3: c9           ret
b3f4: 47           ld   b,a
b3f5: 10 1e        djnz $B415
b3f7: eb           ex   de,hl
b3f8: dd 4e 04     ld   c,(ix+$04)
b3fb: dd 46 05     ld   b,(ix+$05)
b3fe: 09           add  hl,bc
b3ff: dd 75 04     ld   (ix+$04),l
b402: dd 74 05     ld   (ix+$05),h
b405: dd 6e 01     ld   l,(ix+$01)
b408: dd 66 02     ld   h,(ix+$02)
b40b: b7           or   a
b40c: ed 52        sbc  hl,de
b40e: dd 75 01     ld   (ix+$01),l
b411: dd 74 02     ld   (ix+$02),h
b414: c9           ret
b415: 10 21        djnz $B438
b417: 4d           ld   c,l
b418: 44           ld   b,h
b419: dd 6e 04     ld   l,(ix+$04)
b41c: dd 66 05     ld   h,(ix+$05)
b41f: b7           or   a
b420: ed 42        sbc  hl,bc
b422: dd 75 04     ld   (ix+$04),l
b425: dd 74 05     ld   (ix+$05),h
b428: dd 6e 01     ld   l,(ix+$01)
b42b: dd 66 02     ld   h,(ix+$02)
b42e: b7           or   a
b42f: ed 52        sbc  hl,de
b431: dd 75 01     ld   (ix+$01),l
b434: dd 74 02     ld   (ix+$02),h
b437: c9           ret
b438: dd 4e 01     ld   c,(ix+$01)
b43b: dd 46 02     ld   b,(ix+$02)
b43e: 09           add  hl,bc
b43f: dd 75 01     ld   (ix+$01),l
b442: dd 74 02     ld   (ix+$02),h
b445: dd 6e 04     ld   l,(ix+$04)
b448: dd 66 05     ld   h,(ix+$05)
b44b: b7           or   a
b44c: ed 52        sbc  hl,de
b44e: dd 75 04     ld   (ix+$04),l
b451: dd 74 05     ld   (ix+$05),h
b454: c9           ret
b455: 1a           ld   a,(de)
b456: 00           nop
b457: 00           nop
b458: 00           nop
b459: 18 00        jr   $B45B
b45b: 04           inc  b
b45c: 00           nop
b45d: 16 00        ld   d,$00
b45f: 09           add  hl,bc
b460: 00           nop
b461: 14           inc  d
b462: 00           nop
b463: 0d           dec  c
b464: 00           nop
b465: 12           ld   (de),a
b466: 00           nop
b467: 12           ld   (de),a
b468: 00           nop
b469: 0d           dec  c
b46a: 00           nop
b46b: 14           inc  d
b46c: 00           nop
b46d: 09           add  hl,bc
b46e: 00           nop
b46f: 16 00        ld   d,$00
b471: 04           inc  b
b472: 00           nop
b473: 18 00        jr   $B475
b475: 34           inc  (hl)
b476: 00           nop
b477: 00           nop
b478: 00           nop
b479: 30 00        jr   nc,$B47B
b47b: 09           add  hl,bc
b47c: 00           nop
b47d: 2c           inc  l
b47e: 00           nop
b47f: 12           ld   (de),a
b480: 00           nop
b481: 28 00        jr   z,$B483
b483: 1b           dec  de
b484: 00           nop
b485: 24           inc  h
b486: 00           nop
b487: 24           inc  h
b488: 00           nop
b489: 1b           dec  de
b48a: 00           nop
b48b: 28 00        jr   z,$B48D
b48d: 12           ld   (de),a
b48e: 00           nop
b48f: 2c           inc  l
b490: 00           nop
b491: 09           add  hl,bc
b492: 00           nop
b493: 30 00        jr   nc,$B495
b495: 4d           ld   c,l
b496: 00           nop
b497: 00           nop
b498: 00           nop
b499: 47           ld   b,a
b49a: 00           nop
b49b: 0e 00        ld   c,$00
b49d: 41           ld   b,c
b49e: 00           nop
b49f: 1b           dec  de
b4a0: 00           nop
b4a1: 3b           dec  sp
b4a2: 00           nop
b4a3: 28 00        jr   z,$B4A5
b4a5: 35           dec  (hl)
b4a6: 00           nop
b4a7: 35           dec  (hl)
b4a8: 00           nop
b4a9: 28 00        jr   z,$B4AB
b4ab: 3b           dec  sp
b4ac: 00           nop
b4ad: 1b           dec  de
b4ae: 00           nop
b4af: 41           ld   b,c
b4b0: 00           nop
b4b1: 0e 00        ld   c,$00
b4b3: 47           ld   b,a
b4b4: 00           nop
b4b5: 66           ld   h,(hl)
b4b6: 00           nop
b4b7: 00           nop
b4b8: 00           nop
b4b9: 5e           ld   e,(hl)
b4ba: 00           nop
b4bb: 12           ld   (de),a
b4bc: 00           nop
b4bd: 56           ld   d,(hl)
b4be: 00           nop
b4bf: 23           inc  hl
b4c0: 00           nop
b4c1: 4e           ld   c,(hl)
b4c2: 00           nop
b4c3: 35           dec  (hl)
b4c4: 00           nop
b4c5: 46           ld   b,(hl)
b4c6: 00           nop
b4c7: 46           ld   b,(hl)
b4c8: 00           nop
b4c9: 35           dec  (hl)
b4ca: 00           nop
b4cb: 4e           ld   c,(hl)
b4cc: 00           nop
b4cd: 23           inc  hl
b4ce: 00           nop
b4cf: 56           ld   d,(hl)
b4d0: 00           nop
b4d1: 12           ld   (de),a
b4d2: 00           nop
b4d3: 5e           ld   e,(hl)
b4d4: 00           nop
b4d5: 80           add  a,b
b4d6: 00           nop
b4d7: 00           nop
b4d8: 00           nop
b4d9: 76           halt
b4da: 00           nop
b4db: 16 00        ld   d,$00
b4dd: 6c           ld   l,h
b4de: 00           nop
b4df: 2c           inc  l
b4e0: 00           nop
b4e1: 62           ld   h,d
b4e2: 00           nop
b4e3: 42           ld   b,d
b4e4: 00           nop
b4e5: 58           ld   e,b
b4e6: 00           nop
b4e7: 58           ld   e,b
b4e8: 00           nop
b4e9: 42           ld   b,d
b4ea: 00           nop
b4eb: 62           ld   h,d
b4ec: 00           nop
b4ed: 2c           inc  l
b4ee: 00           nop
b4ef: 6c           ld   l,h
b4f0: 00           nop
b4f1: 16 00        ld   d,$00
b4f3: 76           halt
b4f4: 00           nop
b4f5: 9a           sbc  a,d
b4f6: 00           nop
b4f7: 00           nop
b4f8: 00           nop
b4f9: 8e           adc  a,(hl)
b4fa: 00           nop
b4fb: 1a           ld   a,(de)
b4fc: 00           nop
b4fd: 82           add  a,d
b4fe: 00           nop
b4ff: 35           dec  (hl)
b500: 00           nop
b501: 76           halt
b502: 00           nop
b503: 50           ld   d,b
b504: 00           nop
b505: 6a           ld   l,d
b506: 00           nop
b507: 6a           ld   l,d
b508: 00           nop
b509: 50           ld   d,b
b50a: 00           nop
b50b: 76           halt
b50c: 00           nop
b50d: 35           dec  (hl)
b50e: 00           nop
b50f: 82           add  a,d
b510: 00           nop
b511: 1a           ld   a,(de)
b512: 00           nop
b513: 8e           adc  a,(hl)
b514: 00           nop
b515: b4           or   h
b516: 00           nop
b517: 00           nop
b518: 00           nop
b519: a6           and  (hl)
b51a: 00           nop
b51b: 1f           rra
b51c: 00           nop
b51d: 98           sbc  a,b
b51e: 00           nop
b51f: 3e 00        ld   a,$00
b521: 8a           adc  a,d
b522: 00           nop
b523: 5d           ld   e,l
b524: 00           nop
b525: 7c           ld   a,h
b526: 00           nop
b527: 7c           ld   a,h
b528: 00           nop
b529: 5d           ld   e,l
b52a: 00           nop
b52b: 8a           adc  a,d
b52c: 00           nop
b52d: 3e 00        ld   a,$00
b52f: 98           sbc  a,b
b530: 00           nop
b531: 1f           rra
b532: 00           nop
b533: a6           and  (hl)
b534: 00           nop
b535: cd 00 00     call $0000
b538: 00           nop
b539: bd           cp   l
b53a: 00           nop
b53b: 24           inc  h
b53c: 00           nop
b53d: ad           xor  l
b53e: 00           nop
b53f: 47           ld   b,a
b540: 00           nop
b541: 9d           sbc  a,l
b542: 00           nop
b543: 6a           ld   l,d
b544: 00           nop
b545: 8d           adc  a,l
b546: 00           nop
b547: 8d           adc  a,l
b548: 00           nop
b549: 6a           ld   l,d
b54a: 00           nop
b54b: 9d           sbc  a,l
b54c: 00           nop
b54d: 47           ld   b,a
b54e: 00           nop
b54f: ad           xor  l
b550: 00           nop
b551: 24           inc  h
b552: 00           nop
b553: bd           cp   l
b554: 00           nop
b555: e6 00        and  $00
b557: 00           nop
b558: 00           nop
b559: d4 00 27     call nc,$2700
b55c: 00           nop
b55d: c2 00 4f     jp   nz,$4F00
b560: 00           nop
b561: b0           or   b
b562: 00           nop
b563: 77           ld   (hl),a
b564: 00           nop
b565: 9e           sbc  a,(hl)
b566: 00           nop
b567: 9e           sbc  a,(hl)
b568: 00           nop
b569: 77           ld   (hl),a
b56a: 00           nop
b56b: b0           or   b
b56c: 00           nop
b56d: 4f           ld   c,a
b56e: 00           nop
b56f: c2 00 27     jp   nz,$2700
b572: 00           nop
b573: d4 00 00     call nc,$0000
b576: 01 00 00     ld   bc,$0000
b579: ec 00 2c     call pe,$2C00
b57c: 00           nop
b57d: d8           ret  c
b57e: 00           nop
b57f: 58           ld   e,b
b580: 00           nop
b581: c4 00 84     call nz,$8400
b584: 00           nop
b585: b0           or   b
b586: 00           nop
b587: b0           or   b
b588: 00           nop
b589: 84           add  a,h
b58a: 00           nop
b58b: c4 00 58     call nz,$5800
b58e: 00           nop
b58f: d8           ret  c
b590: 00           nop
b591: 2c           inc  l
b592: 00           nop
b593: ec 00 1a     call pe,$1A00
b596: 01 00 00     ld   bc,$0000
b599: 04           inc  b
b59a: 01 31 00     ld   bc,$0031
b59d: ee 00        xor  $00
b59f: 61           ld   h,c
b5a0: 00           nop
b5a1: d8           ret  c
b5a2: 00           nop
b5a3: 92           sub  d
b5a4: 00           nop
b5a5: c2 00 c2     jp   nz,$C200
b5a8: 00           nop
b5a9: 92           sub  d
b5aa: 00           nop
b5ab: d8           ret  c
b5ac: 00           nop
b5ad: 61           ld   h,c
b5ae: 00           nop
b5af: ee 00        xor  $00
b5b1: 31 00 04     ld   sp,$0400
b5b4: 01 34 01     ld   bc,$0134
b5b7: 00           nop
b5b8: 00           nop
b5b9: 1c           inc  e
b5ba: 01 35 00     ld   bc,$0035
b5bd: 04           inc  b
b5be: 01 6a 00     ld   bc,$006A
b5c1: ec 00 9f     call pe,$9F00
b5c4: 00           nop
b5c5: d4 00 d4     call nc,$D400
b5c8: 00           nop
b5c9: 9f           sbc  a,a
b5ca: 00           nop
b5cb: ec 00 6a     call pe,$6A00
b5ce: 00           nop
b5cf: 04           inc  b
b5d0: 01 35 00     ld   bc,$0035
b5d3: 1c           inc  e
b5d4: 01 4d 01     ld   bc,$014D
b5d7: 00           nop
b5d8: 00           nop
b5d9: 33           inc  sp
b5da: 01 3a 00     ld   bc,$003A
b5dd: 19           add  hl,de
b5de: 01 73 00     ld   bc,$0073
b5e1: ff           rst  $38
b5e2: 00           nop
b5e3: ac           xor  h
b5e4: 00           nop
b5e5: e5           push hl
b5e6: 00           nop
b5e7: e5           push hl
b5e8: 00           nop
b5e9: ac           xor  h
b5ea: 00           nop
b5eb: e1           pop  hl
b5ec: 00           nop
b5ed: 73           ld   (hl),e
b5ee: 00           nop
b5ef: 19           add  hl,de
b5f0: 01 3a 00     ld   bc,$003A
b5f3: 33           inc  sp
b5f4: 01 66 01     ld   bc,$0166
b5f7: 00           nop
b5f8: 00           nop
b5f9: 4a           ld   c,d
b5fa: 01 3e 00     ld   bc,$003E
b5fd: 2e 01        ld   l,$01
b5ff: 7b           ld   a,e
b600: 00           nop
b601: 12           ld   (de),a
b602: 01 b9 00     ld   bc,$00B9
b605: f6 00        or   $00
b607: f6 00        or   $00
b609: b9           cp   c
b60a: 00           nop
b60b: 12           ld   (de),a
b60c: 01 7b 00     ld   bc,$007B
b60f: 2e 01        ld   l,$01
b611: 3e 00        ld   a,$00
b613: 4a           ld   c,d
b614: 01 80 01     ld   bc,$0180
b617: 00           nop
b618: 00           nop
b619: 62           ld   h,d
b61a: 01 42 00     ld   bc,$0042
b61d: 44           ld   b,h
b61e: 01 84 00     ld   bc,$0084
b621: 26 01        ld   h,$01
b623: c6 00        add  a,$00
b625: 08           ex   af,af'
b626: 01 08 01     ld   bc,$0108
b629: c6 00        add  a,$00
b62b: 26 01        ld   h,$01
b62d: 84           add  a,h
b62e: 00           nop
b62f: 44           ld   b,h
b630: 01 42 00     ld   bc,$0042
b633: 62           ld   h,d
b634: 01 9a 01     ld   bc,$019A
b637: 00           nop
b638: 00           nop
b639: 7a           ld   a,d
b63a: 01 46 00     ld   bc,$0046
b63d: 5a           ld   e,d
b63e: 01 8d 00     ld   bc,$008D
b641: 3a 01 d3     ld   a,($D301)
b644: 00           nop
b645: 1a           ld   a,(de)
b646: 01 1a 01     ld   bc,$011A
b649: d3 00        out  ($00),a
b64b: 3a 01 8d     ld   a,($8D01)
b64e: 00           nop
b64f: 5a           ld   e,d
b650: 01 46 00     ld   bc,$0046
b653: 7a           ld   a,d
b654: 01 b4 01     ld   bc,$01B4
b657: 00           nop
b658: 00           nop
b659: 92           sub  d
b65a: 01 4b 00     ld   bc,$004B
b65d: 70           ld   (hl),b
b65e: 01 96 00     ld   bc,$0096
b661: 4e           ld   c,(hl)
b662: 01 e1 00     ld   bc,$00E1
b665: 2c           inc  l
b666: 01 2c 01     ld   bc,$012C
b669: e1           pop  hl
b66a: 00           nop
b66b: 4e           ld   c,(hl)
b66c: 01 96 00     ld   bc,$0096
b66f: 70           ld   (hl),b
b670: 01 4b 00     ld   bc,$004B
b673: 92           sub  d
b674: 01 cd 01     ld   bc,$01CD
b677: 00           nop
b678: 00           nop
b679: a9           xor  c
b67a: 01 50 00     ld   bc,$0050
b67d: 85           add  a,l
b67e: 01 9f 00     ld   bc,$009F
b681: 61           ld   h,c
b682: 01 ee 00     ld   bc,$00EE
b685: 3d           dec  a
b686: 01 3d 01     ld   bc,$013D
b689: ee 00        xor  $00
b68b: 61           ld   h,c
b68c: 01 9f 00     ld   bc,$009F
b68f: 85           add  a,l
b690: 01 50 00     ld   bc,$0050
b693: a9           xor  c
b694: 01 e6 01     ld   bc,$01E6
b697: 00           nop
b698: 00           nop
b699: c0           ret  nz
b69a: 01 54 00     ld   bc,$0054
b69d: 9a           sbc  a,d
b69e: 01 a7 00     ld   bc,$00A7
b6a1: 74           ld   (hl),h
b6a2: 01 fb 00     ld   bc,$00FB
b6a5: 4e           ld   c,(hl)
b6a6: 01 4e 01     ld   bc,$014E
b6a9: fb           ei
b6aa: 00           nop
b6ab: 74           ld   (hl),h
b6ac: 01 a7 00     ld   bc,$00A7
b6af: 9a           sbc  a,d
b6b0: 01 54 00     ld   bc,$0054
b6b3: c0           ret  nz
b6b4: 01 00 02     ld   bc,$0200
b6b7: 00           nop
b6b8: 00           nop
b6b9: d8           ret  c
b6ba: 01 58 00     ld   bc,$0058
b6bd: b0           or   b
b6be: 01 b0 00     ld   bc,$00B0
b6c1: 88           adc  a,b
b6c2: 01 08 01     ld   bc,$0108
b6c5: 60           ld   h,b
b6c6: 01 60 01     ld   bc,$0160
b6c9: 08           ex   af,af'
b6ca: 01 88 01     ld   bc,$0188
b6cd: b0           or   b
b6ce: 00           nop
b6cf: b0           or   b
b6d0: 01 58 00     ld   bc,$0058
b6d3: d8           ret  c
b6d4: 01 80 02     ld   bc,$0280
b6d7: 00           nop
b6d8: 00           nop
b6d9: 4e           ld   c,(hl)
b6da: 02           ld   (bc),a
b6db: 6e           ld   l,(hl)
b6dc: 00           nop
b6dd: 1c           inc  e
b6de: 02           ld   (bc),a
b6df: dc 00 ea     call c,$EA00
b6e2: 01 4a 01     ld   bc,$014A
b6e5: b8           cp   b
b6e6: 01 b8 01     ld   bc,$01B8
b6e9: 4a           ld   c,d
b6ea: 01 ea 01     ld   bc,$01EA
b6ed: dc 00 1c     call c,$1C00
b6f0: 02           ld   (bc),a
b6f1: 6e           ld   l,(hl)
b6f2: 00           nop
b6f3: 4e           ld   c,(hl)
b6f4: 02           ld   (bc),a
b6f5: 60           ld   h,b
b6f6: e3           ex   (sp),hl
b6f7: f0           ret  p
b6f8: a3           and  e
b6f9: 39           add  hl,sp
b6fa: 60           ld   h,b
b6fb: e3           ex   (sp),hl
b6fc: f0           ret  p
b6fd: bb           cp   e
b6fe: 39           add  hl,sp
b6ff: 60           ld   h,b
b700: 62           ld   h,d
b701: f0           ret  p
b702: b3           or   e
b703: 39           add  hl,sp
b704: 60           ld   h,b
b705: 23           inc  hl
b706: f6 a7        or   $A7
b708: 39           add  hl,sp
b709: 60           ld   h,b
b70a: 23           inc  hl
b70b: f6 bb        or   $BB
b70d: 39           add  hl,sp
b70e: 60           ld   h,b
b70f: a2           and  d
b710: f5           push af
b711: b3           or   e
b712: 39           add  hl,sp
b713: 60           ld   h,b
b714: a3           and  e
b715: f2 b2 38     jp   p,$38B2
b718: 60           ld   h,b
b719: 22 f3 b3     ld   ($B3F3),hl
b71c: 39           add  hl,sp
b71d: 60           ld   h,b
b71e: a2           and  d
b71f: f5           push af
b720: ab           xor  e
b721: 39           add  hl,sp
b722: 6c           ld   l,h
b723: 55           ld   d,l
b724: f3           di
b725: c4 38 6c     call nz,$6C38
b728: 51           ld   d,c
b729: f2 c9 38     jp   p,$38C9
b72c: 6c           ld   l,h
b72d: 13           inc  de
b72e: f2 0c 39     jp   p,$390C
b731: 6c           ld   l,h
b732: d3 f1        out  ($F1),a
b734: 8c           adc  a,h
b735: 39           add  hl,sp
b736: 64           ld   h,h
b737: 92           sub  d
b738: f2 d6 38     jp   p,$38D6
b73b: 94           sub  h
b73c: c4 f1 e7     call nz,$E7F1
b73f: 38 64        jr   c,$B7A5
b741: 82           add  a,d
b742: f2 05 39     jp   p,$3905
b745: 60           ld   h,b
b746: 10 f3        djnz $B73B
b748: bd           cp   l
b749: 38 8c        jr   c,$B6D7
b74b: de f1        sbc  a,$F1
b74d: 1c           inc  e
b74e: 39           add  hl,sp
b74f: 6c           ld   l,h
b750: 5b           ld   e,e
b751: f0           ret  p
b752: 30 39        jr   nc,$B78D
b754: 60           ld   h,b
b755: d9           exx
b756: f0           ret  p
b757: 4d           ld   c,l
b758: 39           add  hl,sp
b759: 60           ld   h,b
b75a: d7           rst  $10
b75b: f0           ret  p
b75c: 51           ld   d,c
b75d: 39           add  hl,sp
b75e: 60           ld   h,b
b75f: d5           push de
b760: f0           ret  p
b761: 55           ld   d,l
b762: 39           add  hl,sp
b763: 60           ld   h,b
b764: d3 f0        out  ($F0),a
b766: 59           ld   e,c
b767: 39           add  hl,sp
b768: 60           ld   h,b
b769: d1           pop  de
b76a: f0           ret  p
b76b: 5d           ld   e,l
b76c: 39           add  hl,sp
b76d: 60           ld   h,b
b76e: cf           rst  $08
b76f: f0           ret  p
b770: 61           ld   h,c
b771: 39           add  hl,sp
b772: 60           ld   h,b
b773: cd f0 65     call $65F0
b776: 39           add  hl,sp
b777: 60           ld   h,b
b778: cb f0        set  6,b
b77a: 69           ld   l,c
b77b: 39           add  hl,sp
b77c: 60           ld   h,b
b77d: c9           ret
b77e: f0           ret  p
b77f: 6d           ld   l,l
b780: 39           add  hl,sp
b781: 60           ld   h,b
b782: 87           add  a,a
b783: f0           ret  p
b784: 71           ld   (hl),c
b785: 39           add  hl,sp
b786: 94           sub  h
b787: 45           ld   b,l
b788: f2 76 39     jp   p,$3976
b78b: 94           sub  h
b78c: 44           ld   b,h
b78d: f2 80 39     jp   p,$3980
b790: 60           ld   h,b
b791: d9           exx
b792: f3           di
b793: 8a           adc  a,d
b794: 39           add  hl,sp
b795: 60           ld   h,b
b796: d7           rst  $10
b797: f3           di
b798: 8a           adc  a,d
b799: 39           add  hl,sp
b79a: 60           ld   h,b
b79b: d5           push de
b79c: f3           di
b79d: 8a           adc  a,d
b79e: 39           add  hl,sp
b79f: 60           ld   h,b
b7a0: d3 f3        out  ($F3),a
b7a2: 8a           adc  a,d
b7a3: 39           add  hl,sp
b7a4: 60           ld   h,b
b7a5: d1           pop  de
b7a6: f3           di
b7a7: 8a           adc  a,d
b7a8: 39           add  hl,sp
b7a9: 60           ld   h,b
b7aa: cf           rst  $08
b7ab: f3           di
b7ac: 8a           adc  a,d
b7ad: 39           add  hl,sp
b7ae: 60           ld   h,b
b7af: cd f3 8a     call $8AF3
b7b2: 39           add  hl,sp
b7b3: 60           ld   h,b
b7b4: cb f3        set  6,e
b7b6: 8a           adc  a,d
b7b7: 39           add  hl,sp
b7b8: 60           ld   h,b
b7b9: c9           ret
b7ba: f3           di
b7bb: 8a           adc  a,d
b7bc: 39           add  hl,sp
b7bd: 60           ld   h,b
b7be: c7           rst  $00
b7bf: f3           di
b7c0: 8a           adc  a,d
b7c1: 39           add  hl,sp
b7c2: 60           ld   h,b
b7c3: d9           exx
b7c4: f0           ret  p
b7c5: 9e           sbc  a,(hl)
b7c6: 39           add  hl,sp
b7c7: 60           ld   h,b
b7c8: d7           rst  $10
b7c9: f0           ret  p
b7ca: 9e           sbc  a,(hl)
b7cb: 39           add  hl,sp
b7cc: 60           ld   h,b
b7cd: d5           push de
b7ce: f0           ret  p
b7cf: 9e           sbc  a,(hl)
b7d0: 39           add  hl,sp
b7d1: 60           ld   h,b
b7d2: d3 f0        out  ($F0),a
b7d4: 9e           sbc  a,(hl)
b7d5: 39           add  hl,sp
b7d6: 60           ld   h,b
b7d7: d1           pop  de
b7d8: f0           ret  p
b7d9: 9e           sbc  a,(hl)
b7da: 39           add  hl,sp
b7db: 60           ld   h,b
b7dc: cf           rst  $08
b7dd: f0           ret  p
b7de: 9e           sbc  a,(hl)
b7df: 39           add  hl,sp
b7e0: 60           ld   h,b
b7e1: cd f0 9e     call $9EF0
b7e4: 39           add  hl,sp
b7e5: 60           ld   h,b
b7e6: cb f0        set  6,b
b7e8: 9e           sbc  a,(hl)
b7e9: 39           add  hl,sp
b7ea: 60           ld   h,b
b7eb: c9           ret
b7ec: f0           ret  p
b7ed: 9e           sbc  a,(hl)
b7ee: 39           add  hl,sp
b7ef: 60           ld   h,b
b7f0: 87           add  a,a
b7f1: f0           ret  p
b7f2: 9e           sbc  a,(hl)
b7f3: 39           add  hl,sp
b7f4: 6c           ld   l,h
b7f5: cd f1 bf     call $BFF1
b7f8: 39           add  hl,sp
b7f9: 64           ld   h,h
b7fa: c9           ret
b7fb: f1           pop  af
b7fc: c8           ret  z
b7fd: 39           add  hl,sp
b7fe: 6c           ld   l,h
b7ff: 0d           dec  c
b800: f4 db 39     call p,$39DB
b803: 6c           ld   l,h
b804: 0d           dec  c
b805: f4 e3 39     call p,$39E3
b808: 6c           ld   l,h
b809: 0d           dec  c
b80a: f4 ec 39     call p,$39EC
b80d: 6c           ld   l,h
b80e: cb f1        set  6,c
b810: f5           push af
b811: 39           add  hl,sp
b812: 6c           ld   l,h
b813: cb f1        set  6,c
b815: 08           ex   af,af'
b816: 3a 6c cb     ld   a,($CB6C)
b819: f1           pop  af
b81a: 1c           inc  e
b81b: 3a 64 89     ld   a,($8964)
b81e: f3           di
b81f: 30 3a        jr   nc,$B85B
b821: 64           ld   h,h
b822: 49           ld   c,c
b823: f3           di
b824: 32 3a 64     ld   ($643A),a
b827: 49           ld   c,c
b828: f3           di
b829: 35           dec  (hl)
b82a: 3a 64 49     ld   a,($4964)
b82d: f3           di
b82e: 38 3a        jr   c,$B86A
b830: 6c           ld   l,h
b831: c9           ret
b832: f1           pop  af
b833: 3b           dec  sp
b834: 3a 60 cd     ld   a,($CD60)
b837: f1           pop  af
b838: 44           ld   b,h
b839: 3a 60 cb     ld   a,($CB60)
b83c: f1           pop  af
b83d: 44           ld   b,h
b83e: 3a 60 c9     ld   a,($C960)
b841: f1           pop  af
b842: 44           ld   b,h
b843: 3a 60 00     ld   a,($0060)
b846: f6 59        or   $59
b848: 3a 60 c0     ld   a,($C060)
b84b: f5           push af
b84c: ab           xor  e
b84d: 39           add  hl,sp
b84e: 60           ld   h,b
b84f: 00           nop
b850: f6 60        or   $60
b852: 3a 60 00     ld   a,($0060)
b855: f6 63        or   $63
b857: 3a 60 9f     ld   a,($9F60)
b85a: f4 68 3a     call p,$3A68
b85d: 60           ld   h,b
b85e: 9d           sbc  a,l
b85f: f4 6e 3a     call p,$3A6E
b862: 64           ld   h,h
b863: d9           exx
b864: f0           ret  p
b865: 4d           ld   c,l
b866: 39           add  hl,sp
b867: 64           ld   h,h
b868: d7           rst  $10
b869: f0           ret  p
b86a: 51           ld   d,c
b86b: 39           add  hl,sp
b86c: 64           ld   h,h
b86d: d5           push de
b86e: f0           ret  p
b86f: 55           ld   d,l
b870: 39           add  hl,sp
b871: 64           ld   h,h
b872: d3 f0        out  ($F0),a
b874: 59           ld   e,c
b875: 39           add  hl,sp
b876: 64           ld   h,h
b877: d1           pop  de
b878: f0           ret  p
b879: 5d           ld   e,l
b87a: 39           add  hl,sp
b87b: 64           ld   h,h
b87c: cf           rst  $08
b87d: f0           ret  p
b87e: 61           ld   h,c
b87f: 39           add  hl,sp
b880: 64           ld   h,h
b881: cd f0 65     call $65F0
b884: 39           add  hl,sp
b885: 64           ld   h,h
b886: cb f0        set  6,b
b888: 69           ld   l,c
b889: 39           add  hl,sp
b88a: 64           ld   h,h
b88b: c9           ret
b88c: f0           ret  p
b88d: 6d           ld   l,l
b88e: 39           add  hl,sp
b88f: 64           ld   h,h
b890: 87           add  a,a
b891: f0           ret  p
b892: 71           ld   (hl),c
b893: 39           add  hl,sp
b894: 60           ld   h,b
b895: 12           ld   (de),a
b896: f2 44 3a     jp   p,$3A44
b899: 64           ld   h,h
b89a: de f1        sbc  a,$F1
b89c: 75           ld   (hl),l
b89d: 3a 50 52     ld   a,($5250)
b8a0: 53           ld   d,e
b8a1: 60           ld   h,b
b8a2: 54           ld   d,h
b8a3: 55           ld   d,l
b8a4: 56           ld   d,(hl)
b8a5: 57           ld   d,a
b8a6: 58           ld   e,b
b8a7: ff           rst  $38
b8a8: 51           ld   d,c
b8a9: 52           ld   d,d
b8aa: 53           ld   d,e
b8ab: 60           ld   h,b
b8ac: 54           ld   d,h
b8ad: 55           ld   d,l
b8ae: 56           ld   d,(hl)
b8af: 57           ld   d,a
b8b0: 58           ld   e,b
b8b1: ff           rst  $38
b8b2: 11 12 10     ld   de,$1012
b8b5: 11 2d 1c     ld   de,$1C2D
b8b8: 0c           inc  c
b8b9: 18 1b        jr   $B8D6
b8bb: 0e ff        ld   c,$FF
b8bd: 0b           dec  bc
b8be: 0a           ld   a,(bc)
b8bf: 0d           dec  c
b8c0: 2d           dec  l
b8c1: 11 20 ff     ld   de,$FF20
b8c4: 19           add  hl,de
b8c5: 1e 1c        ld   e,$1C
b8c7: 11 ff 1c     ld   de,$1CFF
b8ca: 1d           dec  e
b8cb: 0a           ld   a,(bc)
b8cc: 1b           dec  de
b8cd: 1d           dec  e
b8ce: 2d           dec  l
b8cf: 0b           dec  bc
b8d0: 1e 1d        ld   e,$1D
b8d2: 1d           dec  e
b8d3: 18 17        jr   $B8EC
b8d5: ff           rst  $38
b8d6: 10 0a        djnz $B8E2
b8d8: 16 0e        ld   d,$0E
b8da: 2d           dec  l
b8db: 18 1f        jr   $B8FC
b8dd: 0e 1b        ld   c,$1B
b8df: ff           rst  $38
b8e0: 2e 2d        ld   l,$2D
b8e2: 01 09 08     ld   bc,$0809
b8e5: 05           dec  b
b8e6: ff           rst  $38
b8e7: 2e 2d        ld   l,$2D
b8e9: 1d           dec  e
b8ea: 0a           ld   a,(bc)
b8eb: 12           ld   (de),a
b8ec: 1d           dec  e
b8ed: 18 2d        jr   $B91C
b8ef: 0c           inc  c
b8f0: 18 1b        jr   $B90D
b8f2: 19           add  hl,de
b8f3: 26 01        ld   h,$01
b8f5: 09           add  hl,bc
b8f6: 08           ex   af,af'
b8f7: 05           dec  b
b8f8: ff           rst  $38
b8f9: 0d           dec  c
b8fa: 1e 16        ld   e,$16
b8fc: 16 22        ld   d,$22
b8fe: ff           rst  $38
b8ff: 0d           dec  c
b900: 1e 16        ld   e,$16
b902: 16 22        ld   d,$22
b904: ff           rst  $38
b905: 0c           inc  c
b906: 1b           dec  de
b907: 0e 0d        ld   c,$0D
b909: 12           ld   (de),a
b90a: 1d           dec  e
b90b: ff           rst  $38
b90c: 18 17        jr   $B925
b90e: 15           dec  d
b90f: 22 2d 18     ld   ($182D),hl
b912: 17           rla
b913: 0e 2d        ld   c,$2D
b915: 19           add  hl,de
b916: 15           dec  d
b917: 0a           ld   a,(bc)
b918: 22 0e 1b     ld   ($1B0E),hl
b91b: ff           rst  $38
b91c: 1b           dec  de
b91d: 0e 1c        ld   c,$1C
b91f: 0e 1b        ld   c,$1B
b921: 1f           rra
b922: 0e 2d        ld   c,$2D
b924: 22 18 1e     ld   ($1E18),hl
b927: 1b           dec  de
b928: 2d           dec  l
b929: 17           rla
b92a: 0a           ld   a,(bc)
b92b: 16 0e        ld   d,$0E
b92d: 2d           dec  l
b92e: 24           inc  h
b92f: ff           rst  $38
b930: 1b           dec  de
b931: 0a           ld   a,(bc)
b932: 17           rla
b933: 14           inc  d
b934: 12           ld   (de),a
b935: 17           rla
b936: 10 2d        djnz $B965
b938: 2d           dec  l
b939: 2d           dec  l
b93a: 1c           inc  e
b93b: 0c           inc  c
b93c: 18 1b        jr   $B959
b93e: 0e 2d        ld   c,$2D
b940: 2d           dec  l
b941: 2d           dec  l
b942: 0a           ld   a,(bc)
b943: 1b           dec  de
b944: 0e 0a        ld   c,$0A
b946: 2d           dec  l
b947: 2d           dec  l
b948: 17           rla
b949: 0a           ld   a,(bc)
b94a: 16 0e        ld   d,$0E
b94c: ff           rst  $38
b94d: 01 1c 1d     ld   bc,$1D1C
b950: ff           rst  $38
b951: 02           ld   (bc),a
b952: 17           rla
b953: 0d           dec  c
b954: ff           rst  $38
b955: 03           inc  bc
b956: 1b           dec  de
b957: 0d           dec  c
b958: ff           rst  $38
b959: 04           inc  b
b95a: 1d           dec  e
b95b: 11 ff 05     ld   de,$05FF
b95e: 1d           dec  e
b95f: 11 ff 06     ld   de,$06FF
b962: 1d           dec  e
b963: 11 ff 07     ld   de,$07FF
b966: 1d           dec  e
b967: 11 ff 08     ld   de,$08FF
b96a: 1d           dec  e
b96b: 11 ff 09     ld   de,$09FF
b96e: 1d           dec  e
b96f: 11 ff 01     ld   de,$01FF
b972: 00           nop
b973: 1d           dec  e
b974: 11 ff 44     ld   de,$44FF
b977: 45           ld   b,l
b978: 48           ld   c,b
b979: 49           ld   c,c
b97a: 4c           ld   c,h
b97b: 4d           ld   c,l
b97c: 2d           dec  l
b97d: 3c           inc  a
b97e: 30 ff        jr   nc,$B97F
b980: 46           ld   b,(hl)
b981: 47           ld   b,a
b982: 4a           ld   c,d
b983: 4b           ld   c,e
b984: 4e           ld   c,(hl)
b985: 4f           ld   c,a
b986: 2d           dec  l
b987: 3d           dec  a
b988: 31 ff 00     ld   sp,$00FF
b98b: ff           rst  $38
b98c: 18 17        jr   $B9A5
b98e: 0e 2d        ld   c,$2D
b990: 18 1b        jr   $B9AD
b992: 2d           dec  l
b993: 1d           dec  e
b994: 20 18        jr   nz,$B9AE
b996: 2d           dec  l
b997: 19           add  hl,de
b998: 15           dec  d
b999: 0a           ld   a,(bc)
b99a: 22 0e 1b     ld   ($1B0E),hl
b99d: ff           rst  $38
b99e: 2d           dec  l
b99f: 2d           dec  l
b9a0: 2d           dec  l
b9a1: 2d           dec  l
b9a2: ff           rst  $38
b9a3: 01 1e 19     ld   bc,$191E
b9a6: ff           rst  $38
b9a7: 02           ld   (bc),a
b9a8: 1e 19        ld   e,$19
b9aa: ff           rst  $38
b9ab: 2d           dec  l
b9ac: 2d           dec  l
b9ad: 2d           dec  l
b9ae: 2d           dec  l
b9af: 2d           dec  l
b9b0: 2d           dec  l
b9b1: 2d           dec  l
b9b2: ff           rst  $38
b9b3: 2d           dec  l
b9b4: 2d           dec  l
b9b5: 2d           dec  l
b9b6: 2d           dec  l
b9b7: 2d           dec  l
b9b8: 2d           dec  l
b9b9: 00           nop
b9ba: ff           rst  $38
b9bb: 2d           dec  l
b9bc: 2d           dec  l
b9bd: 2d           dec  l
b9be: ff           rst  $38
b9bf: 22 18 1e     ld   ($1E18),hl
b9c2: 2d           dec  l
b9c3: 11 0a 1f     ld   de,$1F0A
b9c6: 0e ff        ld   c,$FF
b9c8: 0b           dec  bc
b9c9: 18 17        jr   $B9E2
b9cb: 1e 1c        ld   e,$1C
b9cd: 2d           dec  l
b9ce: 2d           dec  l
b9cf: 2d           dec  l
b9d0: 00           nop
b9d1: 00           nop
b9d2: 00           nop
b9d3: 2d           dec  l
b9d4: 19           add  hl,de
b9d5: 18 12        jr   $B9E9
b9d7: 17           rla
b9d8: 1d           dec  e
b9d9: 1c           inc  e
b9da: ff           rst  $38
b9db: 17           rla
b9dc: 18 2d        jr   $BA0B
b9de: 0b           dec  bc
b9df: 18 16        jr   $B9F7
b9e1: 0b           dec  bc
b9e2: ff           rst  $38
b9e3: 18 17        jr   $B9FC
b9e5: 0e 2d        ld   c,$2D
b9e7: 0b           dec  bc
b9e8: 18 16        jr   $BA00
b9ea: 0b           dec  bc
b9eb: ff           rst  $38
b9ec: 1d           dec  e
b9ed: 20 18        jr   nz,$BA07
b9ef: 2d           dec  l
b9f0: 0b           dec  bc
b9f1: 18 16        jr   $BA09
b9f3: 0b           dec  bc
b9f4: ff           rst  $38
b9f5: 0a           ld   a,(bc)
b9f6: 17           rla
b9f7: 0d           dec  c
b9f8: 2d           dec  l
b9f9: 17           rla
b9fa: 18 2d        jr   $BA29
b9fc: 15           dec  d
b9fd: 12           ld   (de),a
b9fe: 1d           dec  e
b9ff: 1d           dec  e
ba00: 15           dec  d
ba01: 0e 2d        ld   c,$2D
ba03: 11 0e 15     ld   de,$150E
ba06: 12           ld   (de),a
ba07: ff           rst  $38
ba08: 0a           ld   a,(bc)
ba09: 17           rla
ba0a: 0d           dec  c
ba0b: 2d           dec  l
ba0c: 18 17        jr   $BA25
ba0e: 0e 2d        ld   c,$2D
ba10: 15           dec  d
ba11: 12           ld   (de),a
ba12: 1d           dec  e
ba13: 1d           dec  e
ba14: 15           dec  d
ba15: 0e 2d        ld   c,$2D
ba17: 11 0e 15     ld   de,$150E
ba1a: 12           ld   (de),a
ba1b: ff           rst  $38
ba1c: 0a           ld   a,(bc)
ba1d: 17           rla
ba1e: 0d           dec  c
ba1f: 2d           dec  l
ba20: 1d           dec  e
ba21: 20 18        jr   nz,$BA3B
ba23: 2d           dec  l
ba24: 15           dec  d
ba25: 12           ld   (de),a
ba26: 1d           dec  e
ba27: 1d           dec  e
ba28: 15           dec  d
ba29: 0e 2d        ld   c,$2D
ba2b: 11 0e 15     ld   de,$150E
ba2e: 12           ld   (de),a
ba2f: ff           rst  $38
ba30: 05           dec  b
ba31: ff           rst  $38
ba32: 01 00 ff     ld   bc,$FF00
ba35: 01 05 ff     ld   bc,$FF05
ba38: 02           ld   (bc),a
ba39: 00           nop
ba3a: ff           rst  $38
ba3b: 17           rla
ba3c: 18 2d        jr   $BA6B
ba3e: 0b           dec  bc
ba3f: 18 17        jr   $BA58
ba41: 1e 1c        ld   e,$1C
ba43: ff           rst  $38
ba44: 2d           dec  l
ba45: 2d           dec  l
ba46: 2d           dec  l
ba47: 2d           dec  l
ba48: 2d           dec  l
ba49: 2d           dec  l
ba4a: 2d           dec  l
ba4b: 2d           dec  l
ba4c: 2d           dec  l
ba4d: 2d           dec  l
ba4e: 2d           dec  l
ba4f: 2d           dec  l
ba50: 2d           dec  l
ba51: 2d           dec  l
ba52: 2d           dec  l
ba53: 2d           dec  l
ba54: 2d           dec  l
ba55: 2d           dec  l
ba56: 2d           dec  l
ba57: 2d           dec  l
ba58: ff           rst  $38
ba59: 00           nop
ba5a: 00           nop
ba5b: 00           nop
ba5c: 00           nop
ba5d: 00           nop
ba5e: 00           nop
ba5f: ff           rst  $38
ba60: 00           nop
ba61: 00           nop
ba62: ff           rst  $38
ba63: 00           nop
ba64: 00           nop
ba65: 00           nop
ba66: 00           nop
ba67: ff           rst  $38
ba68: 00           nop
ba69: 00           nop
ba6a: 00           nop
ba6b: 00           nop
ba6c: 00           nop
ba6d: ff           rst  $38
ba6e: 00           nop
ba6f: 00           nop
ba70: 00           nop
ba71: 00           nop
ba72: 00           nop
ba73: 00           nop
ba74: ff           rst  $38
ba75: 0e 21        ld   c,$21
ba77: 0c           inc  c
ba78: 0e 15        ld   c,$15
ba7a: 15           dec  d
ba7b: 0e 17        ld   c,$17
ba7d: 1d           dec  e
ba7e: 2d           dec  l
ba7f: 19           add  hl,de
ba80: 15           dec  d
ba81: 0a           ld   a,(bc)
ba82: 22 0e 1b     ld   ($1B0E),hl
ba85: 1c           inc  e
ba86: ff           rst  $38
ba87: cd 91 04     call $0491
ba8a: cd b6 05     call $05B6
ba8d: cd 2b 05     call $052B
ba90: 11 9b f0     ld   de,$F09B
ba93: cd ac 3b     call $3BAC
ba96: 11 8c f0     ld   de,$F08C
ba99: cd ac 3b     call $3BAC
ba9c: 21 fa 3b     ld   hl,$3BFA
ba9f: cd d4 3b     call $3BD4
baa2: 21 09 3c     ld   hl,$3C09
baa5: cd d4 3b     call $3BD4
baa8: 21 2a 3c     ld   hl,$3C2A
baab: cd d4 3b     call $3BD4
baae: 21 33 3c     ld   hl,$3C33
bab1: cd d4 3b     call $3BD4
bab4: 21 3c 3c     ld   hl,$3C3C
bab7: cd d4 3b     call $3BD4
baba: 21 57 3c     ld   hl,$3C57
babd: cd d4 3b     call $3BD4
bac0: 21 45 3c     ld   hl,$3C45
bac3: cd d4 3b     call $3BD4
bac6: 21 64 3c     ld   hl,$3C64
bac9: cd d4 3b     call $3BD4
bacc: 21 85 3c     ld   hl,$3C85
bacf: cd d4 3b     call $3BD4
bad2: 21 8e 3c     ld   hl,$3C8E
bad5: cd d4 3b     call $3BD4
bad8: 21 a0 3c     ld   hl,$3CA0
badb: cd d4 3b     call $3BD4
bade: cd 31 05     call $0531
bae1: cd 2b 00     call $002B
bae4: 3a 09 c8     ld   a,($C809)
bae7: 11 1b f1     ld   de,$F11B
baea: cd ba 3b     call $3BBA
baed: 3a 0a c8     ld   a,($C80A)
baf0: 11 0c f1     ld   de,$F10C
baf3: cd ba 3b     call $3BBA
baf6: cd 2b 00     call $002B
baf9: 3a 09 c8     ld   a,($C809)
bafc: cb 7f        bit  7,a
bafe: 21 18 3c     ld   hl,$3C18
bb01: 20 03        jr   nz,$BB06
bb03: 21 21 3c     ld   hl,$3C21
bb06: cd d4 3b     call $3BD4
bb09: 3a 09 c8     ld   a,($C809)
bb0c: cb 6f        bit  5,a
bb0e: 21 c3 3c     ld   hl,$3CC3
bb11: 20 03        jr   nz,$BB16
bb13: 21 b3 3c     ld   hl,$3CB3
bb16: cd d4 3b     call $3BD4
bb19: 3a 09 c8     ld   a,($C809)
bb1c: cb 67        bit  4,a
bb1e: 21 d3 3c     ld   hl,$3CD3
bb21: 20 03        jr   nz,$BB26
bb23: 21 dd 3c     ld   hl,$3CDD
bb26: cd d4 3b     call $3BD4
bb29: 3a 09 c8     ld   a,($C809)
bb2c: cb 5f        bit  3,a
bb2e: 21 ed 3c     ld   hl,$3CED
bb31: 20 03        jr   nz,$BB36
bb33: 21 e7 3c     ld   hl,$3CE7
bb36: cd d4 3b     call $3BD4
bb39: cd 2b 00     call $002B
bb3c: 3a 09 c8     ld   a,($C809)
bb3f: e6 07        and  $07
bb41: fe 07        cp   $07
bb43: 20 08        jr   nz,$BB4D
bb45: 21 f3 3c     ld   hl,$3CF3
bb48: cd d4 3b     call $3BD4
bb4b: 18 24        jr   $BB71
bb4d: 21 76 3c     ld   hl,$3C76
bb50: cd d4 3b     call $3BD4
bb53: 3a 09 c8     ld   a,($C809)
bb56: e6 07        and  $07
bb58: 87           add  a,a
bb59: 5f           ld   e,a
bb5a: 16 00        ld   d,$00
bb5c: 21 ec 3b     ld   hl,$3BEC
bb5f: 19           add  hl,de
bb60: eb           ex   de,hl
bb61: 2a 05 c2     ld   hl,($C205)
bb64: 01 16 f2     ld   bc,$F216
bb67: 09           add  hl,bc
bb68: 1a           ld   a,(de)
bb69: 77           ld   (hl),a
bb6a: 13           inc  de
bb6b: 01 80 01     ld   bc,$0180
bb6e: 09           add  hl,bc
bb6f: 1a           ld   a,(de)
bb70: 77           ld   (hl),a
bb71: cd 2b 00     call $002B
bb74: 3a 0a c8     ld   a,($C80A)
bb77: cb 67        bit  4,a
bb79: 21 03 3d     ld   hl,$3D03
bb7c: 28 03        jr   z,$BB81
bb7e: 21 14 3d     ld   hl,$3D14
bb81: cd d4 3b     call $3BD4
bb84: cd 2b 00     call $002B
bb87: 3a 0a c8     ld   a,($C80A)
bb8a: 0f           rrca
bb8b: 0f           rrca
bb8c: e6 03        and  $03
bb8e: 2a 05 c2     ld   hl,($C205)
bb91: 11 c8 f6     ld   de,$F6C8
bb94: 19           add  hl,de
bb95: 77           ld   (hl),a
bb96: cd b0 0d     call $0DB0
bb99: 2a 05 c2     ld   hl,($C205)
bb9c: 11 c6 f6     ld   de,$F6C6
bb9f: 19           add  hl,de
bba0: 77           ld   (hl),a
bba1: 3a 09 c8     ld   a,($C809)
bba4: e6 40        and  $40
bba6: c2 e1 3a     jp   nz,$3AE1
bba9: c3 00 00     jp   $0000
bbac: 2a 05 c2     ld   hl,($C205)
bbaf: 19           add  hl,de
bbb0: 3e 01        ld   a,$01
bbb2: 06 08        ld   b,$08
bbb4: 77           ld   (hl),a
bbb5: 3c           inc  a
bbb6: 2b           dec  hl
bbb7: 10 fb        djnz $BBB4
bbb9: c9           ret
bbba: 2a 05 c2     ld   hl,($C205)
bbbd: 19           add  hl,de
bbbe: 4f           ld   c,a
bbbf: 06 08        ld   b,$08
bbc1: cb 01        rlc  c
bbc3: 11 e8 3c     ld   de,$3CE8
bbc6: 38 03        jr   c,$BBCB
bbc8: 11 ee 3c     ld   de,$3CEE
bbcb: e5           push hl
bbcc: cd dd 3b     call $3BDD
bbcf: e1           pop  hl
bbd0: 2b           dec  hl
bbd1: 10 ee        djnz $BBC1
bbd3: c9           ret
bbd4: 5e           ld   e,(hl)
bbd5: 23           inc  hl
bbd6: 56           ld   d,(hl)
bbd7: eb           ex   de,hl
bbd8: ed 4b 05 c2  ld   bc,($C205)
bbdc: 09           add  hl,bc
bbdd: 13           inc  de
bbde: 1a           ld   a,(de)
bbdf: fe ff        cp   $FF
bbe1: c8           ret  z
bbe2: 77           ld   (hl),a
bbe3: 3e 40        ld   a,$40
bbe5: 85           add  a,l
bbe6: 6f           ld   l,a
bbe7: 30 f4        jr   nc,$BBDD
bbe9: 24           inc  h
bbea: 18 f1        jr   $BBDD
bbec: 01 01 01     ld   bc,$0101
bbef: 02           ld   (bc),a
bbf0: 01 03 02     ld   bc,$0203
bbf3: 01 02 03     ld   bc,$0302
bbf6: 03           inc  bc
bbf7: 01 03 01     ld   bc,$0103
bbfa: 5d           ld   e,l
bbfb: f2 0d 12     jp   p,$120D
bbfe: 19           add  hl,de
bbff: 2d           dec  l
bc00: 1c           inc  e
bc01: 20 12        jr   nz,$BC15
bc03: 1d           dec  e
bc04: 0c           inc  c
bc05: 11 2d 01     ld   de,$012D
bc08: ff           rst  $38
bc09: 4e           ld   c,(hl)
bc0a: f2 0d 12     jp   p,$120D
bc0d: 19           add  hl,de
bc0e: 2d           dec  l
bc0f: 1c           inc  e
bc10: 20 12        jr   nz,$BC24
bc12: 1d           dec  e
bc13: 0c           inc  c
bc14: 11 2d 02     ld   de,$022D
bc17: ff           rst  $38
bc18: 9b           sbc  a,e
bc19: f5           push af
bc1a: 2d           dec  l
bc1b: 2d           dec  l
bc1c: 0f           rrca
bc1d: 0a           ld   a,(bc)
bc1e: 1c           inc  e
bc1f: 1d           dec  e
bc20: ff           rst  $38
bc21: 9b           sbc  a,e
bc22: f5           push af
bc23: 17           rla
bc24: 18 1b        jr   $BC41
bc26: 16 0a        ld   d,$0A
bc28: 15           dec  d
bc29: ff           rst  $38
bc2a: 0c           inc  c
bc2b: f2 1e 17     jp   p,$171E
bc2e: 1e 1c        ld   e,$1C
bc30: 0e 0d        ld   c,$0D
bc32: ff           rst  $38
bc33: 0b           dec  bc
bc34: f2 1e 17     jp   p,$171E
bc37: 1e 1c        ld   e,$1C
bc39: 0e 0d        ld   c,$0D
bc3b: ff           rst  $38
bc3c: 0a           ld   a,(bc)
bc3d: f2 1e 17     jp   p,$171E
bc40: 1e 1c        ld   e,$1C
bc42: 0e 0d        ld   c,$0D
bc44: ff           rst  $38
bc45: 1a           ld   a,(de)
bc46: f2 0d 12     jp   p,$120D
bc49: 19           add  hl,de
bc4a: 2d           dec  l
bc4b: 1c           inc  e
bc4c: 20 12        jr   nz,$BC60
bc4e: 1d           dec  e
bc4f: 0c           inc  c
bc50: 11 2d 1d     ld   de,$1D2D
bc53: 0e 1c        ld   c,$1C
bc55: 1d           dec  e
bc56: ff           rst  $38
bc57: 1b           dec  de
bc58: f2 11 0e     jp   p,$0E11
bc5b: 1b           dec  de
bc5c: 18 2d        jr   $BC8B
bc5e: 1c           inc  e
bc5f: 19           add  hl,de
bc60: 0e 0e        ld   c,$0E
bc62: 0d           dec  c
bc63: ff           rst  $38
bc64: 17           rla
bc65: f2 0a 0d     jp   p,$0D0A
bc68: 1f           rra
bc69: 0e 1b        ld   c,$1B
bc6b: 1d           dec  e
bc6c: 12           ld   (de),a
bc6d: 1c           inc  e
bc6e: 0e 2d        ld   c,$2D
bc70: 1c           inc  e
bc71: 18 1e        jr   $BC91
bc73: 17           rla
bc74: 0d           dec  c
bc75: ff           rst  $38
bc76: 56           ld   d,(hl)
bc77: f2 0c 18     jp   p,$180C
bc7a: 12           ld   (de),a
bc7b: 17           rla
bc7c: 2d           dec  l
bc7d: 2d           dec  l
bc7e: 0c           inc  c
bc7f: 1b           dec  de
bc80: 0e 0d        ld   c,$0D
bc82: 12           ld   (de),a
bc83: 1d           dec  e
bc84: ff           rst  $38
bc85: 09           add  hl,bc
bc86: f2 0e 21     jp   p,$210E
bc89: 0c           inc  c
bc8a: 0e 17        ld   c,$17
bc8c: 1d           dec  e
bc8d: ff           rst  $38
bc8e: 08           ex   af,af'
bc8f: f2 10 0a     jp   p,$0A10
bc92: 16 0e        ld   d,$0E
bc94: 2d           dec  l
bc95: 0d           dec  c
bc96: 12           ld   (de),a
bc97: 0f           rrca
bc98: 0f           rrca
bc99: 12           ld   (de),a
bc9a: 0c           inc  c
bc9b: 1e 15        ld   e,$15
bc9d: 1d           dec  e
bc9e: 22 ff 06     ld   ($06FF),hl
bca1: f2 17 1e     jp   p,$1E17
bca4: 16 0b        ld   d,$0B
bca6: 0e 1b        ld   c,$1B
bca8: 2d           dec  l
bca9: 18 0f        jr   $BCBA
bcab: 2d           dec  l
bcac: 11 0e 1b     ld   de,$1B0E
bcaf: 18 0e        jr   $BCBF
bcb1: 1c           inc  e
bcb2: ff           rst  $38
bcb3: 19           add  hl,de
bcb4: f2 17 18     jp   p,$1817
bcb7: 1b           dec  de
bcb8: 16 0a        ld   d,$0A
bcba: 15           dec  d
bcbb: 2d           dec  l
bcbc: 1c           inc  e
bcbd: 0c           inc  c
bcbe: 1b           dec  de
bcbf: 0e 0e        ld   c,$0E
bcc1: 17           rla
bcc2: ff           rst  $38
bcc3: 19           add  hl,de
bcc4: f2 12 17     jp   p,$1712
bcc7: 1f           rra
bcc8: 0e 1b        ld   c,$1B
bcca: 1d           dec  e
bccb: 2d           dec  l
bccc: 1c           inc  e
bccd: 0c           inc  c
bcce: 1b           dec  de
bccf: 0e 0e        ld   c,$0E
bcd1: 17           rla
bcd2: ff           rst  $38
bcd3: 18 f2        jr   $BCC7
bcd5: 1e 19        ld   e,$19
bcd7: 1b           dec  de
bcd8: 12           ld   (de),a
bcd9: 10 11        djnz $BCEC
bcdb: 1d           dec  e
bcdc: ff           rst  $38
bcdd: 18 f2        jr   $BCD1
bcdf: 1d           dec  e
bce0: 0a           ld   a,(bc)
bce1: 0b           dec  bc
bce2: 15           dec  d
bce3: 0e 2d        ld   c,$2D
bce5: 2d           dec  l
bce6: ff           rst  $38
bce7: 97           sub  a
bce8: f6 18        or   $18
bcea: 17           rla
bceb: 2d           dec  l
bcec: ff           rst  $38
bced: 97           sub  a
bcee: f6 18        or   $18
bcf0: 0f           rrca
bcf1: 0f           rrca
bcf2: ff           rst  $38
bcf3: 16 f2        ld   d,$F2
bcf5: 0f           rrca
bcf6: 1b           dec  de
bcf7: 0e 0e        ld   c,$0E
bcf9: 2d           dec  l
bcfa: 19           add  hl,de
bcfb: 15           dec  d
bcfc: 0a           ld   a,(bc)
bcfd: 22 2d 2d     ld   ($2D2D),hl
bd00: 2d           dec  l
bd01: 2d           dec  l
bd02: ff           rst  $38
bd03: c9           ret
bd04: f3           di
bd05: 02           ld   (bc),a
bd06: 00           nop
bd07: 00           nop
bd08: 00           nop
bd09: 00           nop
bd0a: 2d           dec  l
bd0b: 29           add  hl,hl
bd0c: 2d           dec  l
bd0d: 08           ex   af,af'
bd0e: 00           nop
bd0f: 00           nop
bd10: 00           nop
bd11: 00           nop
bd12: 2d           dec  l
bd13: ff           rst  $38
bd14: c9           ret
bd15: f3           di
bd16: 05           dec  b
bd17: 00           nop
bd18: 00           nop
bd19: 00           nop
bd1a: 00           nop
bd1b: 2d           dec  l
bd1c: 29           add  hl,hl
bd1d: 2d           dec  l
bd1e: 01 02 00     ld   bc,$0002
bd21: 00           nop
bd22: 00           nop
bd23: 00           nop
bd24: ff           rst  $38
bd25: 21 3e c0     ld   hl,$C03E
bd28: cb 7e        bit  7,(hl)
bd2a: 20 65        jr   nz,$BD91
bd2c: 3a 3f c0     ld   a,($C03F)
bd2f: fe 07        cp   $07
bd31: 20 0a        jr   nz,$BD3D
bd33: 3e 0d        ld   a,$0D
bd35: cd 15 08     call $0815
bd38: 21 3e c0     ld   hl,$C03E
bd3b: 3e 07        ld   a,$07
bd3d: 4f           ld   c,a
bd3e: f6 80        or   $80
bd40: 77           ld   (hl),a
bd41: cd 87 33     call $3387
bd44: da 8f 3e     jp   c,$3E8F
bd47: 3a 40 c0     ld   a,($C040)
bd4a: 08           ex   af,af'
bd4b: dd 22 3f c0  ld   ($C03F),ix
bd4f: 2a 3f c0     ld   hl,($C03F)
bd52: eb           ex   de,hl
bd53: 21 95 3e     ld   hl,$3E95
bd56: 79           ld   a,c
bd57: 07           rlca
bd58: 07           rlca
bd59: 07           rlca
bd5a: 07           rlca
bd5b: 81           add  a,c
bd5c: 4f           ld   c,a
bd5d: 06 00        ld   b,$00
bd5f: 09           add  hl,bc
bd60: 01 0f 00     ld   bc,$000F
bd63: ed b0        ldir
bd65: 7e           ld   a,(hl)
bd66: dd 77 1d     ld   (ix+$1d),a
bd69: 23           inc  hl
bd6a: 7e           ld   a,(hl)
bd6b: dd 77 1e     ld   (ix+$1e),a
bd6e: dd 36 17 00  ld   (ix+$17),$00
bd72: dd 36 1c ff  ld   (ix+$1c),$FF
bd76: 08           ex   af,af'
bd77: 4f           ld   c,a
bd78: 3a 3e c0     ld   a,($C03E)
bd7b: fe 86        cp   $86
bd7d: 30 0b        jr   nc,$BD8A
bd7f: e6 02        and  $02
bd81: 20 07        jr   nz,$BD8A
bd83: dd 71 02     ld   (ix+$02),c
bd86: cd 9b 33     call $339B
bd89: c9           ret
bd8a: dd 71 05     ld   (ix+$05),c
bd8d: cd 9b 33     call $339B
bd90: c9           ret
bd91: 7e           ld   a,(hl)
bd92: fe 80        cp   $80
bd94: 20 0f        jr   nz,$BDA5
bd96: dd 2a 3f c0  ld   ix,($C03F)
bd9a: dd cb 06 76  bit  6,(ix+$06)
bd9e: 28 05        jr   z,$BDA5
bda0: 3e 06        ld   a,$06
bda2: cd 15 08     call $0815
bda5: cd e2 2a     call $2AE2
bda8: 21 3e c0     ld   hl,$C03E
bdab: 7e           ld   a,(hl)
bdac: e6 07        and  $07
bdae: fe 07        cp   $07
bdb0: ca 4b 3e     jp   z,$3E4B
bdb3: fe 06        cp   $06
bdb5: ca 33 3e     jp   z,$3E33
bdb8: cb 57        bit  2,a
bdba: 20 5e        jr   nz,$BE1A
bdbc: 0f           rrca
bdbd: 38 5b        jr   c,$BE1A
bdbf: 0f           rrca
bdc0: 30 19        jr   nc,$BDDB
bdc2: dd 7e 08     ld   a,(ix+$08)
bdc5: b7           or   a
bdc6: 28 0e        jr   z,$BDD6
bdc8: 4f           ld   c,a
bdc9: 3a d6 c0     ld   a,($C0D6)
bdcc: 0f           rrca
bdcd: 38 01        jr   c,$BDD0
bdcf: 0d           dec  c
bdd0: dd 71 08     ld   (ix+$08),c
bdd3: c3 a0 03     jp   $03A0
bdd6: 21 3e c0     ld   hl,$C03E
bdd9: cb 8e        res  1,(hl)
bddb: dd 6e 04     ld   l,(ix+$04)
bdde: dd 66 05     ld   h,(ix+$05)
bde1: dd 5e 09     ld   e,(ix+$09)
bde4: dd 56 0a     ld   d,(ix+$0a)
bde7: 19           add  hl,de
bde8: dd 75 04     ld   (ix+$04),l
bdeb: dd 74 05     ld   (ix+$05),h
bdee: 7c           ld   a,h
bdef: 21 f0 ff     ld   hl,$FFF0
bdf2: 19           add  hl,de
bdf3: dd 75 09     ld   (ix+$09),l
bdf6: dd 74 0a     ld   (ix+$0a),h
bdf9: 08           ex   af,af'
bdfa: cd a0 03     call $03A0
bdfd: 08           ex   af,af'
bdfe: cb 27        sla  a
be00: 38 0f        jr   c,$BE11
be02: fe f0        cp   $F0
be04: d8           ret  c
be05: dd 7e 0f     ld   a,(ix+$0f)
be08: 3c           inc  a
be09: cd 7a 04     call $047A
be0c: c6 02        add  a,$02
be0e: c3 7a 04     jp   $047A
be11: fe f0        cp   $F0
be13: 38 73        jr   c,$BE88
be15: dd 7e 0f     ld   a,(ix+$0f)
be18: 18 ef        jr   $BE09
be1a: dd 7e 0a     ld   a,(ix+$0a)
be1d: b7           or   a
be1e: 28 0e        jr   z,$BE2E
be20: 4f           ld   c,a
be21: 3a d6 c0     ld   a,($C0D6)
be24: 0f           rrca
be25: 38 01        jr   c,$BE28
be27: 0d           dec  c
be28: dd 71 0a     ld   (ix+$0a),c
be2b: cd b6 33     call $33B6
be2e: dd 7e 05     ld   a,(ix+$05)
be31: 18 c6        jr   $BDF9
be33: cd 70 3e     call $3E70
be36: 3a d6 c0     ld   a,($C0D6)
be39: e6 03        and  $03
be3b: c2 a0 03     jp   nz,$03A0
be3e: 21 c0 ff     ld   hl,$FFC0
be41: 19           add  hl,de
be42: dd 75 09     ld   (ix+$09),l
be45: dd 74 0a     ld   (ix+$0a),h
be48: c3 a0 03     jp   $03A0
be4b: cd 70 3e     call $3E70
be4e: cd a0 03     call $03A0
be51: dd 7e 02     ld   a,(ix+$02)
be54: c6 f8        add  a,$F8
be56: 57           ld   d,a
be57: dd 5e 01     ld   e,(ix+$01)
be5a: dd 7e 05     ld   a,(ix+$05)
be5d: c6 08        add  a,$08
be5f: 67           ld   h,a
be60: dd 6e 04     ld   l,(ix+$04)
be63: 0e 9c        ld   c,$9C
be65: dd 46 03     ld   b,(ix+$03)
be68: dd 7e 0f     ld   a,(ix+$0f)
be6b: c6 04        add  a,$04
be6d: c3 08 00     jp   $0008
be70: dd 6e 01     ld   l,(ix+$01)
be73: dd 66 02     ld   h,(ix+$02)
be76: dd 5e 09     ld   e,(ix+$09)
be79: dd 56 0a     ld   d,(ix+$0a)
be7c: 19           add  hl,de
be7d: dd 75 01     ld   (ix+$01),l
be80: dd 74 02     ld   (ix+$02),h
be83: dd 36 1c 00  ld   (ix+$1c),$00
be87: c9           ret
be88: cd 31 04     call $0431
be8b: dd 36 06 00  ld   (ix+$06),$00
be8f: 3a 3d c0     ld   a,($C03D)
be92: c3 cf 04     jp   $04CF
be95: 30 00        jr   nc,$BE97
be97: 00           nop
be98: 4a           ld   c,d
be99: 80           add  a,b
be9a: 7f           ld   a,a
be9b: 80           add  a,b
be9c: 00           nop
be9d: 00           nop
be9e: 80           add  a,b
be9f: ff           rst  $38
bea0: 05           dec  b
bea1: 05           dec  b
bea2: 05           dec  b
bea3: 05           dec  b
bea4: 00           nop
bea5: 05           dec  b
bea6: 38 00        jr   c,$BEA8
bea8: 00           nop
bea9: 4a           ld   c,d
beaa: 80           add  a,b
beab: ff           rst  $38
beac: 80           add  a,b
bead: 08           ex   af,af'
beae: 75           ld   (hl),l
beaf: 34           inc  (hl)
beb0: a0           and  b
beb1: 05           dec  b
beb2: 05           dec  b
beb3: 05           dec  b
beb4: 05           dec  b
beb5: 15           dec  d
beb6: 00           nop
beb7: 30 00        jr   nc,$BEB9
beb9: 97           sub  a
beba: 4a           ld   c,d
bebb: 00           nop
bebc: 00           nop
bebd: 80           add  a,b
bebe: 00           nop
bebf: ff           rst  $38
bec0: 80           add  a,b
bec1: ff           rst  $38
bec2: 05           dec  b
bec3: 05           dec  b
bec4: 05           dec  b
bec5: 05           dec  b
bec6: 15           dec  d
bec7: 00           nop
bec8: 3c           inc  a
bec9: 00           nop
beca: 97           sub  a
becb: 4a           ld   c,d
becc: 00           nop
becd: 00           nop
bece: 80           add  a,b
becf: 10 75        djnz $BF46
bed1: 34           inc  (hl)
bed2: 60           ld   h,b
bed3: 05           dec  b
bed4: 05           dec  b
bed5: 05           dec  b
bed6: 05           dec  b
bed7: 15           dec  d
bed8: 00           nop
bed9: 10 00        djnz $BEDB
bedb: 00           nop
bedc: 4e           ld   c,(hl)
bedd: 80           add  a,b
bede: ff           rst  $38
bedf: 80           add  a,b
bee0: 08           ex   af,af'
bee1: b5           or   l
bee2: 34           inc  (hl)
bee3: ff           rst  $38
bee4: 06 02        ld   b,$02
bee6: 05           dec  b
bee7: 05           dec  b
bee8: 15           dec  d
bee9: 00           nop
beea: 08           ex   af,af'
beeb: 00           nop
beec: 00           nop
beed: 5e           ld   e,(hl)
beee: 80           add  a,b
beef: 7f           ld   a,a
bef0: 80           add  a,b
bef1: 18 b5        jr   $BEA8
bef3: 34           inc  (hl)
bef4: ff           rst  $38
bef5: 06 02        ld   b,$02
bef7: 05           dec  b
bef8: 05           dec  b
bef9: 15           dec  d
befa: 00           nop
befb: 3c           inc  a
befc: 00           nop
befd: 97           sub  a
befe: 4a           ld   c,d
beff: 00           nop
bf00: 00           nop
bf01: 80           add  a,b
bf02: 00           nop
bf03: 00           nop
bf04: 00           nop
bf05: 00           nop
bf06: 05           dec  b
bf07: 05           dec  b
bf08: 05           dec  b
bf09: 05           dec  b
bf0a: 05           dec  b
bf0b: 00           nop
bf0c: 98           sbc  a,b
bf0d: 00           nop
bf0e: 97           sub  a
bf0f: 4a           ld   c,d
bf10: 00           nop
bf11: 00           nop
bf12: 80           add  a,b
bf13: 00           nop
bf14: 00           nop
bf15: 80           add  a,b
bf16: fd           db   $fd
bf17: 05           dec  b
bf18: 05           dec  b
bf19: 05           dec  b
bf1a: 05           dec  b
bf1b: 02           ld   (bc),a
bf1c: 00           nop
bf1d: 21 3e c0     ld   hl,$C03E
bf20: cb 46        bit  0,(hl)
bf22: 20 75        jr   nz,$BF99
bf24: 34           inc  (hl)
bf25: 3a 3f c0     ld   a,($C03F)
bf28: fe 81        cp   $81
bf2a: 28 5d        jr   z,$BF89
bf2c: cd 87 33     call $3387
bf2f: da 8f 3e     jp   c,$3E8F
bf32: 3a 40 c0     ld   a,($C040)
bf35: dd 77 05     ld   (ix+$05),a
bf38: 3a 3f c0     ld   a,($C03F)
bf3b: 47           ld   b,a
bf3c: 17           rla
bf3d: da c0 3f     jp   c,$3FC0
bf40: 4f           ld   c,a
bf41: 07           rlca
bf42: 07           rlca
bf43: 81           add  a,c
bf44: 80           add  a,b
bf45: dd 22 3f c0  ld   ($C03F),ix
bf49: 2a 3f c0     ld   hl,($C03F)
bf4c: eb           ex   de,hl
bf4d: 21 ff 3f     ld   hl,$3FFF
bf50: 4f           ld   c,a
bf51: 06 00        ld   b,$00
bf53: 09           add  hl,bc
bf54: ed a0        ldi
bf56: af           xor  a
bf57: 12           ld   (de),a
bf58: 13           inc  de
bf59: ed a0        ldi
bf5b: ed a0        ldi
bf5d: eb           ex   de,hl
bf5e: 77           ld   (hl),a
bf5f: 23           inc  hl
bf60: 23           inc  hl
bf61: 36 80        ld   (hl),$80
bf63: 0e 04        ld   c,$04
bf65: 06 00        ld   b,$00
bf67: 09           add  hl,bc
bf68: eb           ex   de,hl
bf69: ed a0        ldi
bf6b: ed a0        ldi
bf6d: ed a0        ldi
bf6f: ed a0        ldi
bf71: ed a0        ldi
bf73: 7e           ld   a,(hl)
bf74: dd 77 1d     ld   (ix+$1d),a
bf77: 23           inc  hl
bf78: 7e           ld   a,(hl)
bf79: dd 77 1e     ld   (ix+$1e),a
bf7c: 23           inc  hl
bf7d: 7e           ld   a,(hl)
bf7e: dd 77 1c     ld   (ix+$1c),a
bf81: dd 36 17 00  ld   (ix+$17),$00
bf85: cd 9b 33     call $339B
bf88: c9           ret
bf89: dd 21 6d c2  ld   ix,$C26D
bf8d: dd cb 06 7e  bit  7,(ix+$06)
bf91: 28 02        jr   z,$BF95
bf93: 35           dec  (hl)
bf94: c9           ret
bf95: cb f6        set  6,(hl)
bf97: 18 99        jr   $BF32
bf99: cb 7e        bit  7,(hl)
bf9b: 20 34        jr   nz,$BFD1
bf9d: cd e2 2a     call $2AE2
bfa0: dd 7e 0a     ld   a,(ix+$0a)
bfa3: b7           or   a
bfa4: ca a0 03     jp   z,$03A0
bfa7: 08           ex   af,af'
bfa8: cd 02 04     call $0402
bfab: 08           ex   af,af'
bfac: 3d           dec  a
bfad: c8           ret  z
bfae: 3d           dec  a
bfaf: dd 7e 00     ld   a,(ix+$00)
bfb2: 28 06        jr   z,$BFBA
bfb4: 21 ff 2c     ld   hl,$2CFF
bfb7: c3 a1 2c     jp   $2CA1
bfba: 21 f7 2c     ld   hl,$2CF7
bfbd: c3 a1 2c     jp   $2CA1
bfc0: cb fe        set  7,(hl)
bfc2: dd 77 07     ld   (ix+$07),a
bfc5: 21 e7 3f     ld   hl,$3FE7
bfc8: 4f           ld   c,a
bfc9: 06 00        ld   b,$00
bfcb: 09           add  hl,bc
bfcc: 7e           ld   a,(hl)
bfcd: 23           inc  hl
bfce: 66           ld   h,(hl)
bfcf: 6f           ld   l,a
bfd0: e9           jp   (hl)
bfd1: cb 76        bit  6,(hl)
bfd3: 20 0c        jr   nz,$BFE1
bfd5: dd 2a 3f c0  ld   ix,($C03F)
bfd9: dd 4e 07     ld   c,(ix+$07)
bfdc: 21 f3 3f     ld   hl,$3FF3
bfdf: 18 e8        jr   $BFC9
bfe1: dd 21 6d c2  ld   ix,$C26D
bfe5: 18 f2        jr   $BFD9
bfe7: fc 40 a8     call m,$A840
bfea: 42           ld   b,d
bfeb: fe 41        cp   $41
bfed: 71           ld   (hl),c
bfee: 44           ld   b,h
bfef: e0           ret  po
bff0: 43           ld   b,e
bff1: 30 45        jr   nc,$C038
bff3: 33           inc  sp
bff4: 41           ld   b,c
bff5: d1           pop  de
bff6: 42           ld   b,d
bff7: 2e 42        ld   l,$42
bff9: a4           and  h
bffa: 44           ld   b,h
bffb: 35           dec  (hl)
bffc: 44           ld   b,h
bffd: 3c           inc  a
bffe: 45           ld   b,l
bfff: 30 00        jr   nc,$C001
