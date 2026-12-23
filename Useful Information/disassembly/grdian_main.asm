0000: d3 06        out  ($06),a
0002: ed 56        im   1
0004: fb           ei
0005: c3 c3 6b     jp   $6BC3
0008: e5           push hl
0009: 2a e0 c1     ld   hl,($C1E0)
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
0023: 2a e6 c1     ld   hl,($C1E6)
0026: 09           add  hl,bc
0027: 29           add  hl,hl
0028: 7c           ld   a,h
0029: ed 44        neg
002b: 12           ld   (de),a
002c: c9           ret
002d: 0b           dec  bc
002e: 21 bf 04     ld   hl,$04BF
0031: 11 86 13     ld   de,$1386
0034: 06 03        ld   b,$03
0036: cd a9 d3     call $D3A9
0039: 06 f5        ld   b,$F5
003b: 2a 2b c1     ld   hl,($C12B)
003e: 7c           ld   a,h
003f: b7           or   a
0040: 28 12        jr   z,$0054
0042: 11 00 c0     ld   de,$C000
0045: cd 95 06     call $0695
0048: 2a 2b c1     ld   hl,($C12B)
004b: cb dc        set  3,h
004d: cd 95 06     call $0695
0050: af           xor  a
0051: 32 2c c1     ld   ($C12C),a
0054: 21 2f c1     ld   hl,$C12F
0057: 7e           ld   a,(hl)
0058: b7           or   a
0059: 28 2b        jr   z,$0086
005b: d3 09        out  ($09),a
005d: 36 00        ld   (hl),$00
005f: 47           ld   b,a
0060: 23           inc  hl
0061: 4e           ld   c,(hl)
0062: 2a 2d c1     ld   hl,($C12D)
0065: ed 5b 31 c1  ld   de,($C131)
0069: c5           push bc
006a: e5           push hl
006b: 1a           ld   a,(de)
006c: 77           ld   (hl),a
006d: 13           inc  de
006e: cb dc        set  3,h
0070: 1a           ld   a,(de)
0071: 77           ld   (hl),a
0072: cb 9c        res  3,h
0074: 13           inc  de
0075: 3e 40        ld   a,$40
0077: 85           add  a,l
0078: 6f           ld   l,a
0079: 30 01        jr   nc,$007C
007b: 24           inc  h
007c: 0d           dec  c
007d: 20 ec        jr   nz,$006B
007f: e1           pop  hl
0080: 23           inc  hl
0081: c1           pop  bc
0082: 10 e5        djnz $0069
0084: d3 08        out  ($08),a
0086: 2a 29 c1     ld   hl,($C129)
0089: 22 00 e8     ld   ($E800),hl
008c: 3a 38 c1     ld   a,($C138)
008f: b7           or   a
0090: 28 11        jr   z,$00A3
0092: 2a 39 c1     ld   hl,($C139)
0095: 3a 3b c1     ld   a,($C13B)
0098: 77           ld   (hl),a
0099: 23           inc  hl
009a: 3a 3c c1     ld   a,($C13C)
009d: 77           ld   (hl),a
009e: 23           inc  hl
009f: 3a 3d c1     ld   a,($C13D)
00a2: 77           ld   (hl),a
00a3: 97           sub  a
00a4: f6 10        or   $10
00a6: 47           ld   b,a
00a7: 3a 42 c2     ld   a,($C242)
00aa: e6 01        and  $01
00ac: c6 03        add  a,$03
00ae: 80           add  a,b
00af: f6 08        or   $08
00b1: f5           push af
00b2: db 00        in   a,($00)
00b4: cb 4f        bit  1,a
00b6: 28 fa        jr   z,$00B2
00b8: f1           pop  af
00b9: cd 8d 10     call $108D
00bc: 32 03 e8     ld   ($E803),a
00bf: 11 42 c1     ld   de,$C142
00c2: 1a           ld   a,(de)
00c3: b7           or   a
00c4: 28 1b        jr   z,$00E1
00c6: 47           ld   b,a
00c7: 21 00 c8     ld   hl,$C800
00ca: 7e           ld   a,(hl)
00cb: 3c           inc  a
00cc: 20 13        jr   nz,$00E1
00ce: 70           ld   (hl),b
00cf: 21 43 c1     ld   hl,$C143
00d2: ed a0        ldi
00d4: ed a0        ldi
00d6: ed a0        ldi
00d8: ed a0        ldi
00da: ed a0        ldi
00dc: ed a0        ldi
00de: ed a0        ldi
00e0: 12           ld   (de),a
00e1: 3e 01        ld   a,$01
00e3: 32 c9 c0     ld   ($C0C9),a
00e6: 2a ca c0     ld   hl,($C0CA)
00e9: 23           inc  hl
00ea: 22 ca c0     ld   ($C0CA),hl
00ed: 21 06 c8     ld   hl,$C806
00f0: 7e           ld   a,(hl)
00f1: 36 ff        ld   (hl),$FF
00f3: b7           or   a
00f4: c2 00 00     jp   nz,$0000
00f7: db 00        in   a,($00)
00f9: 0f           rrca
00fa: 38 fb        jr   c,$00F7
00fc: f1           pop  af
00fd: fb           ei
00fe: c9           ret
00ff: 31 00 c8     ld   sp,$C800
0102: cd 47 07     call $0747
0105: cd 58 10     call $1058
0108: 3a 40 c0     ld   a,($C040)
010b: 87           add  a,a
010c: 87           add  a,a
010d: 5f           ld   e,a
010e: 21 45 c0     ld   hl,$C045
0111: 4f           ld   c,a
0112: 06 00        ld   b,$00
0114: 09           add  hl,bc
0115: 7e           ld   a,(hl)
0116: 07           rlca
0117: 30 25        jr   nc,$013E
0119: e5           push hl
011a: 7b           ld   a,e
011b: 11 41 c0     ld   de,$C041
011e: ed a0        ldi
0120: ed a0        ldi
0122: ed a0        ldi
0124: ed a0        ldi
0126: 21 00 02     ld   hl,$0200
0129: 4f           ld   c,a
012a: 06 00        ld   b,$00
012c: 09           add  hl,bc
012d: 11 32 01     ld   de,$0132
0130: d5           push de
0131: e9           jp   (hl)
0132: d1           pop  de
0133: 21 41 c0     ld   hl,$C041
0136: ed a0        ldi
0138: ed a0        ldi
013a: ed a0        ldi
013c: ed a0        ldi
013e: 21 40 c0     ld   hl,$C040
0141: 34           inc  (hl)
0142: 7e           ld   a,(hl)
0143: fe 20        cp   $20
0145: c2 0b 01     jp   nz,$010B
0148: cd e9 09     call $09E9
014b: af           xor  a
014c: 32 40 c0     ld   ($C040),a
014f: cd 3e 1a     call $1A3E
0152: 3a 25 c1     ld   a,($C125)
0155: 2a 26 c1     ld   hl,($C126)
0158: 06 02        ld   b,$02
015a: 85           add  a,l
015b: 86           add  a,(hl)
015c: 0f           rrca
015d: 23           inc  hl
015e: 10 fa        djnz $015A
0160: 32 25 c1     ld   ($C125),a
0163: 22 26 c1     ld   ($C126),hl
0166: 11 00 40     ld   de,$4000
0169: 19           add  hl,de
016a: 30 20        jr   nc,$018C
016c: 22 26 c1     ld   ($C126),hl
016f: d3 09        out  ($09),a
0171: 21 fd bf     ld   hl,$BFFD
0174: 96           sub  (hl)
0175: d3 08        out  ($08),a
0177: 32 25 c1     ld   ($C125),a
017a: 28 10        jr   z,$018C
017c: 21 8d c0     ld   hl,$C08D
017f: 16 00        ld   d,$00
0181: 1e 9b        ld   e,$9B
0183: 19           add  hl,de
0184: 3a 1d c2     ld   a,($C21D)
0187: 83           add  a,e
0188: 20 01        jr   nz,$018B
018a: 83           add  a,e
018b: 77           ld   (hl),a
018c: 3a 12 c2     ld   a,($C212)
018f: e6 04        and  $04
0191: 28 14        jr   z,$01A7
0193: 3a 1c c2     ld   a,($C21C)
0196: 4f           ld   c,a
0197: 3a ca c0     ld   a,($C0CA)
019a: e6 3f        and  $3F
019c: 28 05        jr   z,$01A3
019e: ee 20        xor  $20
01a0: 20 05        jr   nz,$01A7
01a2: 0c           inc  c
01a3: 79           ld   a,c
01a4: cd 07 06     call $0607
01a7: 3e 01        ld   a,$01
01a9: cd a3 04     call $04A3
01ac: c3 08 01     jp   $0108
01af: 01 01 01     ld   bc,$0101
01b2: 01 01 01     ld   bc,$0101
01b5: 01 01 01     ld   bc,$0101
01b8: 01 01 03     ld   bc,$0301
01bb: 65           ld   h,l
01bc: 72           ld   (hl),d
01bd: 08           ex   af,af'
01be: 6e           ld   l,(hl)
01bf: 63           ld   h,e
01c0: 65           ld   h,l
01c1: 20 74        jr   nz,$0237
01c3: 6f           ld   l,a
01c4: 20 01        jr   nz,$01C7
01c6: 06 73        ld   b,$73
01c8: 74           ld   (hl),h
01c9: 69           ld   l,c
01ca: 6e           ld   l,(hl)
01cb: 67           ld   h,a
01cc: 01 01 01     ld   bc,$0101
01cf: 6c           ld   l,h
01d0: 65           ld   h,l
01d1: 0d           dec  c
01d2: 0a           ld   a,(bc)
01d3: 20 59        jr   nz,$022E
01d5: 20 20        jr   nz,$01F7
01d7: 20 20        jr   nz,$01F9
01d9: 20 20        jr   nz,$01FB
01db: 20 20        jr   nz,$01FD
01dd: 3a 20 43     ld   a,($4320)
01e0: 72           ld   (hl),d
01e1: 65           ld   h,l
01e2: 61           ld   h,c
01e3: 74           ld   (hl),h
01e4: 65           ld   h,l
01e5: 20 73        jr   nz,$025A
01e7: 79           ld   a,c
01e8: 6d           ld   l,l
01e9: 62           ld   h,d
01ea: 6f           ld   l,a
01eb: 6c           ld   l,h
01ec: 20 66        jr   nz,$0254
01ee: 69           ld   l,c
01ef: 6c           ld   l,h
01f0: 65           ld   h,l
01f1: 0d           dec  c
01f2: 0a           ld   a,(bc)
01f3: 7b           ld   a,e
01f4: 64           ld   h,h
01f5: 65           ld   h,l
01f6: 66           ld   h,(hl)
01f7: 61           ld   h,c
01f8: 75           ld   (hl),l
01f9: 6c           ld   l,h
01fa: 74           ld   (hl),h
01fb: 7d           ld   a,l
01fc: 20 3a        jr   nz,$0238
01fe: 20 43        jr   nz,$0243
0200: c3 ec 10     jp   $10EC
0203: 00           nop
0204: c3 cd 14     jp   $14CD
0207: 00           nop
0208: c3 67 18     jp   $1867
020b: 00           nop
020c: c3 26 1b     jp   $1B26
020f: 00           nop
0210: c3 0e 29     jp   $290E
0213: 00           nop
0214: c3 c3 2f     jp   $2FC3
0217: 00           nop
0218: c3 26 41     jp   $4126
021b: 00           nop
021c: c3 f8 56     jp   $56F8
021f: 00           nop
0220: c3 fd 4f     jp   $4FFD
0223: 00           nop
0224: c3 90 27     jp   $2790
0227: 00           nop
0228: c3 63 49     jp   $4963
022b: 00           nop
022c: c3 50 44     jp   $4450
022f: 00           nop
0230: c3 50 44     jp   $4450
0233: 00           nop
0234: c3 50 44     jp   $4450
0237: 00           nop
0238: c3 44 62     jp   $6244
023b: 00           nop
023c: c3 44 62     jp   $6244
023f: 00           nop
0240: c3 44 62     jp   $6244
0243: 00           nop
0244: c3 44 62     jp   $6244
0247: 00           nop
0248: c3 44 62     jp   $6244
024b: 00           nop
024c: c3 44 62     jp   $6244
024f: 00           nop
0250: c3 b3 17     jp   $17B3
0253: 00           nop
0254: c3 cd 4e     jp   $4ECD
0257: 00           nop
0258: c3 06 79     jp   $7906
025b: 00           nop
025c: c3 fb 62     jp   $62FB
025f: 00           nop
0260: c3 fb 62     jp   $62FB
0263: 00           nop
0264: c3 fb 62     jp   $62FB
0267: 00           nop
0268: c3 fb 62     jp   $62FB
026b: 00           nop
026c: c3 fb 62     jp   $62FB
026f: 00           nop
0270: c3 fb 62     jp   $62FB
0273: 00           nop
0274: c3 e0 25     jp   $25E0
0277: 00           nop
0278: c3 58 78     jp   $7858
027b: 00           nop
027c: c3 1c 0d     jp   $0D1C
027f: 00           nop
0280: 00           nop
0281: 00           nop
0282: 00           nop
0283: 00           nop
0284: 00           nop
0285: 00           nop
0286: 00           nop
0287: 00           nop
0288: 00           nop
0289: 00           nop
028a: 00           nop
028b: 00           nop
028c: 00           nop
028d: 00           nop
028e: 00           nop
028f: 00           nop
0290: df           rst  $18
0291: 2c           inc  l
0292: ac           xor  h
0293: 51           ld   d,c
0294: ef           rst  $28
0295: 6e           ld   l,(hl)
0296: 76           halt
0297: 73           ld   (hl),e
0298: e1           pop  hl
0299: 2e ef        ld   l,$EF
029b: 6e           ld   l,(hl)
029c: a2           and  d
029d: 52           ld   d,d
029e: 07           rlca
029f: 54           ld   d,h
02a0: 6c           ld   l,h
02a1: 4c           ld   c,h
02a2: 7a           ld   a,d
02a3: 76           halt
02a4: 85           add  a,l
02a5: 77           ld   (hl),a
02a6: f1           pop  af
02a7: 24           inc  h
02a8: 8b           adc  a,e
02a9: 25           dec  h
02aa: bf           cp   a
02ab: 7b           ld   a,e
02ac: b7           or   a
02ad: 7c           ld   a,h
02ae: bf           cp   a
02af: 7b           ld   a,e
02b0: 7c           ld   a,h
02b1: 72           ld   (hl),d
02b2: 12           ld   (de),a
02b3: 2d           dec  l
02b4: fe 51        cp   $51
02b6: d2 6c c8     jp   nc,$C86C
02b9: 73           ld   (hl),e
02ba: 08           ex   af,af'
02bb: 2f           cpl
02bc: d2 6c d3     jp   nc,$D36C
02bf: 52           ld   d,d
02c0: 39           add  hl,sp
02c1: 54           ld   d,h
02c2: c5           push bc
02c3: 4c           ld   c,h
02c4: 91           sub  c
02c5: 76           halt
02c6: a6           and  (hl)
02c7: 77           ld   (hl),a
02c8: 7d           ld   a,l
02c9: 22 9e 25     ld   ($259E),hl
02cc: db 7b        in   a,($7B)
02ce: d0           ret  nc
02cf: 7c           ld   a,h
02d0: d3 7b        out  ($7B),a
02d2: 2d           dec  l
02d3: 71           ld   (hl),c
02d4: 21 cd c4     ld   hl,$C4CD
02d7: 7b           ld   a,e
02d8: 86           add  a,(hl)
02d9: 27           daa
02da: 77           ld   (hl),a
02db: 23           inc  hl
02dc: 7a           ld   a,d
02dd: 8e           adc  a,(hl)
02de: 27           daa
02df: 77           ld   (hl),a
02e0: c9           ret
02e1: dd 4e 01     ld   c,(ix+$01)
02e4: dd 46 02     ld   b,(ix+$02)
02e7: 2a e2 c1     ld   hl,($C1E2)
02ea: 09           add  hl,bc
02eb: 29           add  hl,hl
02ec: 5c           ld   e,h
02ed: 16 00        ld   d,$00
02ef: cb 12        rl   d
02f1: dd 4e 04     ld   c,(ix+$04)
02f4: dd 46 05     ld   b,(ix+$05)
02f7: 2a e8 c1     ld   hl,($C1E8)
02fa: 09           add  hl,bc
02fb: 29           add  hl,hl
02fc: 7c           ld   a,h
02fd: ed 44        neg
02ff: 01 00 e0     ld   bc,$E000
0302: 61           ld   h,c
0303: dd 6e 0f     ld   l,(ix+$0f)
0306: 29           add  hl,hl
0307: 29           add  hl,hl
0308: 09           add  hl,bc
0309: 47           ld   b,a
030a: dd 4e 00     ld   c,(ix+$00)
030d: 0c           inc  c
030e: 71           ld   (hl),c
030f: 23           inc  hl
0310: 73           ld   (hl),e
0311: dd 7e 03     ld   a,(ix+$03)
0314: b2           or   d
0315: 23           inc  hl
0316: 77           ld   (hl),a
0317: 23           inc  hl
0318: 70           ld   (hl),b
0319: 0c           inc  c
031a: 0c           inc  c
031b: 23           inc  hl
031c: 71           ld   (hl),c
031d: 23           inc  hl
031e: 73           ld   (hl),e
031f: 23           inc  hl
0320: 77           ld   (hl),a
0321: 78           ld   a,b
0322: c6 10        add  a,$10
0324: 23           inc  hl
0325: 77           ld   (hl),a
0326: 0d           dec  c
0327: 0d           dec  c
0328: 0d           dec  c
0329: 23           inc  hl
032a: 71           ld   (hl),c
032b: 7b           ld   a,e
032c: d6 10        sub  $10
032e: 5f           ld   e,a
032f: 30 01        jr   nc,$0332
0331: 15           dec  d
0332: 23           inc  hl
0333: 73           ld   (hl),e
0334: dd 7e 03     ld   a,(ix+$03)
0337: b2           or   d
0338: 23           inc  hl
0339: 77           ld   (hl),a
033a: 23           inc  hl
033b: 70           ld   (hl),b
033c: 0c           inc  c
033d: 0c           inc  c
033e: 23           inc  hl
033f: 71           ld   (hl),c
0340: 23           inc  hl
0341: 73           ld   (hl),e
0342: 23           inc  hl
0343: 77           ld   (hl),a
0344: 78           ld   a,b
0345: c6 10        add  a,$10
0347: 23           inc  hl
0348: 77           ld   (hl),a
0349: c9           ret
034a: 11 00 e0     ld   de,$E000
034d: 63           ld   h,e
034e: dd 6e 0f     ld   l,(ix+$0f)
0351: 29           add  hl,hl
0352: 29           add  hl,hl
0353: 19           add  hl,de
0354: eb           ex   de,hl
0355: dd e5        push ix
0357: e1           pop  hl
0358: ed a0        ldi
035a: 4e           ld   c,(hl)
035b: 23           inc  hl
035c: 46           ld   b,(hl)
035d: e5           push hl
035e: 2a e0 c1     ld   hl,($C1E0)
0361: 09           add  hl,bc
0362: 29           add  hl,hl
0363: 7c           ld   a,h
0364: 12           ld   (de),a
0365: e1           pop  hl
0366: 23           inc  hl
0367: 7e           ld   a,(hl)
0368: ce 00        adc  a,$00
036a: 13           inc  de
036b: 12           ld   (de),a
036c: 23           inc  hl
036d: 4e           ld   c,(hl)
036e: 23           inc  hl
036f: 46           ld   b,(hl)
0370: 2a e6 c1     ld   hl,($C1E6)
0373: 09           add  hl,bc
0374: 29           add  hl,hl
0375: 7c           ld   a,h
0376: ed 44        neg
0378: 13           inc  de
0379: 12           ld   (de),a
037a: c9           ret
037b: d9           exx
037c: dd 6e 01     ld   l,(ix+$01)
037f: dd 66 02     ld   h,(ix+$02)
0382: ed 5b e0 c1  ld   de,($C1E0)
0386: 19           add  hl,de
0387: eb           ex   de,hl
0388: dd 6e 04     ld   l,(ix+$04)
038b: dd 66 05     ld   h,(ix+$05)
038e: ed 4b e6 c1  ld   bc,($C1E6)
0392: 09           add  hl,bc
0393: d9           exx
0394: dd 6e 0f     ld   l,(ix+$0f)
0397: 26 00        ld   h,$00
0399: 29           add  hl,hl
039a: 29           add  hl,hl
039b: 01 00 e0     ld   bc,$E000
039e: 09           add  hl,bc
039f: dd 4e 03     ld   c,(ix+$03)
03a2: 1a           ld   a,(de)
03a3: e6 f0        and  $F0
03a5: fe 80        cp   $80
03a7: 1a           ld   a,(de)
03a8: 28 32        jr   z,$03DC
03aa: d9           exx
03ab: 82           add  a,d
03ac: 4b           ld   c,e
03ad: cb 11        rl   c
03af: 17           rla
03b0: 4f           ld   c,a
03b1: d9           exx
03b2: 3e 00        ld   a,$00
03b4: 89           adc  a,c
03b5: 4f           ld   c,a
03b6: 13           inc  de
03b7: 1a           ld   a,(de)
03b8: d9           exx
03b9: 84           add  a,h
03ba: 45           ld   b,l
03bb: cb 10        rl   b
03bd: 17           rla
03be: d9           exx
03bf: ed 44        neg
03c1: 13           inc  de
03c2: eb           ex   de,hl
03c3: 46           ld   b,(hl)
03c4: eb           ex   de,hl
03c5: 13           inc  de
03c6: 08           ex   af,af'
03c7: 1a           ld   a,(de)
03c8: 77           ld   (hl),a
03c9: 13           inc  de
03ca: 23           inc  hl
03cb: d9           exx
03cc: 79           ld   a,c
03cd: d9           exx
03ce: 77           ld   (hl),a
03cf: 23           inc  hl
03d0: 71           ld   (hl),c
03d1: 23           inc  hl
03d2: 08           ex   af,af'
03d3: 77           ld   (hl),a
03d4: c6 10        add  a,$10
03d6: 23           inc  hl
03d7: 10 ed        djnz $03C6
03d9: c3 9f 03     jp   $039F
03dc: e6 0f        and  $0F
03de: 20 08        jr   nz,$03E8
03e0: c9           ret
03e1: 01 00 e0     ld   bc,$E000
03e4: 61           ld   h,c
03e5: 29           add  hl,hl
03e6: 29           add  hl,hl
03e7: 09           add  hl,bc
03e8: ed 4b ec c1  ld   bc,($C1EC)
03ec: 11 80 01     ld   de,$0180
03ef: 70           ld   (hl),b
03f0: 23           inc  hl
03f1: 73           ld   (hl),e
03f2: 23           inc  hl
03f3: 72           ld   (hl),d
03f4: 23           inc  hl
03f5: 71           ld   (hl),c
03f6: 3d           dec  a
03f7: c8           ret  z
03f8: 23           inc  hl
03f9: 18 f4        jr   $03EF
03fb: 01 00 e0     ld   bc,$E000
03fe: 61           ld   h,c
03ff: dd 6e 0f     ld   l,(ix+$0f)
0402: 29           add  hl,hl
0403: 29           add  hl,hl
0404: 09           add  hl,bc
0405: ed 4b ec c1  ld   bc,($C1EC)
0409: 11 80 01     ld   de,$0180
040c: 3e 04        ld   a,$04
040e: 70           ld   (hl),b
040f: 23           inc  hl
0410: 73           ld   (hl),e
0411: 23           inc  hl
0412: 72           ld   (hl),d
0413: 23           inc  hl
0414: 71           ld   (hl),c
0415: 23           inc  hl
0416: 3d           dec  a
0417: 20 f5        jr   nz,$040E
0419: c9           ret
041a: 11 00 e0     ld   de,$E000
041d: 63           ld   h,e
041e: dd 6e 0f     ld   l,(ix+$0f)
0421: 29           add  hl,hl
0422: 29           add  hl,hl
0423: 19           add  hl,de
0424: ed 5b ec c1  ld   de,($C1EC)
0428: 72           ld   (hl),d
0429: 23           inc  hl
042a: 36 80        ld   (hl),$80
042c: 23           inc  hl
042d: 36 01        ld   (hl),$01
042f: 23           inc  hl
0430: 73           ld   (hl),e
0431: c9           ret
0432: 11 00 e0     ld   de,$E000
0435: 63           ld   h,e
0436: 6f           ld   l,a
0437: 29           add  hl,hl
0438: 29           add  hl,hl
0439: 19           add  hl,de
043a: ed 5b ec c1  ld   de,($C1EC)
043e: 72           ld   (hl),d
043f: 23           inc  hl
0440: 36 80        ld   (hl),$80
0442: 23           inc  hl
0443: 36 01        ld   (hl),$01
0445: 23           inc  hl
0446: 73           ld   (hl),e
0447: c9           ret
0448: 3e 01        ld   a,$01
044a: cd a3 04     call $04A3
044d: af           xor  a
044e: cd 32 04     call $0432
0451: 21 00 e0     ld   hl,$E000
0454: 11 04 e0     ld   de,$E004
0457: 01 fc 07     ld   bc,$07FC
045a: ed b0        ldir
045c: c9           ret
045d: 01 00 00     ld   bc,$0000
0460: c5           push bc
0461: 4f           ld   c,a
0462: 21 af 01     ld   hl,$01AF
0465: 06 00        ld   b,$00
0467: 09           add  hl,bc
0468: 46           ld   b,(hl)
0469: 79           ld   a,c
046a: 87           add  a,a
046b: 87           add  a,a
046c: 21 45 c0     ld   hl,$C045
046f: 5f           ld   e,a
0470: 16 00        ld   d,$00
0472: 19           add  hl,de
0473: 7e           ld   a,(hl)
0474: 07           rlca
0475: 30 06        jr   nc,$047D
0477: 0c           inc  c
0478: 10 ef        djnz $0469
047a: c1           pop  bc
047b: 37           scf
047c: c9           ret
047d: 79           ld   a,c
047e: f6 80        or   $80
0480: 77           ld   (hl),a
0481: 23           inc  hl
0482: 36 00        ld   (hl),$00
0484: c1           pop  bc
0485: 23           inc  hl
0486: 71           ld   (hl),c
0487: 23           inc  hl
0488: 70           ld   (hl),b
0489: c9           ret
048a: c5           push bc
048b: e6 7f        and  $7F
048d: 21 40 c0     ld   hl,$C040
0490: be           cp   (hl)
0491: 23           inc  hl
0492: 28 0b        jr   z,$049F
0494: 5f           ld   e,a
0495: 87           add  a,a
0496: 87           add  a,a
0497: 21 45 c0     ld   hl,$C045
049a: 4f           ld   c,a
049b: 06 00        ld   b,$00
049d: 09           add  hl,bc
049e: 7b           ld   a,e
049f: 36 00        ld   (hl),$00
04a1: c1           pop  bc
04a2: c9           ret
04a3: f5           push af
04a4: d3 07        out  ($07),a
04a6: 3a c9 c0     ld   a,($C0C9)
04a9: 3d           dec  a
04aa: 20 fa        jr   nz,$04A6
04ac: 32 c9 c0     ld   ($C0C9),a
04af: f1           pop  af
04b0: 3d           dec  a
04b1: 20 f0        jr   nz,$04A3
04b3: c9           ret
04b4: 3a 12 c2     ld   a,($C212)
04b7: 07           rlca
04b8: d8           ret  c
04b9: 3e dc        ld   a,$DC
04bb: 01 14 03     ld   bc,$0314
04be: 11 c1 fe     ld   de,$FEC1
04c1: 2a f0 c1     ld   hl,($C1F0)
04c4: 19           add  hl,de
04c5: e5           push hl
04c6: cd a3 05     call $05A3
04c9: e1           pop  hl
04ca: 3a 1b c2     ld   a,($C21B)
04cd: b7           or   a
04ce: c8           ret  z
04cf: fe 0b        cp   $0B
04d1: 38 02        jr   c,$04D5
04d3: 3e 0a        ld   a,$0A
04d5: 4f           ld   c,a
04d6: cb 9c        res  3,h
04d8: 3e 94        ld   a,$94
04da: 11 3f 00     ld   de,$003F
04dd: 06 03        ld   b,$03
04df: 77           ld   (hl),a
04e0: 3c           inc  a
04e1: 23           inc  hl
04e2: 77           ld   (hl),a
04e3: 3c           inc  a
04e4: 19           add  hl,de
04e5: 10 f8        djnz $04DF
04e7: 11 42 ff     ld   de,$FF42
04ea: 19           add  hl,de
04eb: 0d           dec  c
04ec: 20 ea        jr   nz,$04D8
04ee: c9           ret
04ef: 06 0d        ld   b,$0D
04f1: 21 16 c2     ld   hl,$C216
04f4: 11 23 c2     ld   de,$C223
04f7: 4e           ld   c,(hl)
04f8: 1a           ld   a,(de)
04f9: 77           ld   (hl),a
04fa: 79           ld   a,c
04fb: 12           ld   (de),a
04fc: 23           inc  hl
04fd: 13           inc  de
04fe: 10 f7        djnz $04F7
0500: c9           ret
0501: 3a 12 c2     ld   a,($C212)
0504: 07           rlca
0505: 38 7b        jr   c,$0582
0507: 3a da c1     ld   a,($C1DA)
050a: 2a db c1     ld   hl,($C1DB)
050d: 95           sub  l
050e: 86           add  a,(hl)
050f: 32 da c1     ld   ($C1DA),a
0512: 23           inc  hl
0513: 22 db c1     ld   ($C1DB),hl
0516: 01 00 40     ld   bc,$4000
0519: 09           add  hl,bc
051a: 30 20        jr   nc,$053C
051c: 22 db c1     ld   ($C1DB),hl
051f: d3 09        out  ($09),a
0521: 21 fa bf     ld   hl,$BFFA
0524: 96           sub  (hl)
0525: d3 08        out  ($08),a
0527: 32 da c1     ld   ($C1DA),a
052a: 28 10        jr   z,$053C
052c: 21 c6 c1     ld   hl,$C1C6
052f: 06 00        ld   b,$00
0531: 0e 17        ld   c,$17
0533: 09           add  hl,bc
0534: 3a 3f c2     ld   a,($C23F)
0537: 81           add  a,c
0538: 20 01        jr   nz,$053B
053a: 81           add  a,c
053b: 77           ld   (hl),a
053c: 3a 09 c8     ld   a,($C809)
053f: e6 10        and  $10
0541: 21 07 c8     ld   hl,$C807
0544: 20 52        jr   nz,$0598
0546: 3a 14 c2     ld   a,($C214)
0549: e6 40        and  $40
054b: 28 03        jr   z,$0550
054d: 21 08 c8     ld   hl,$C808
0550: 7e           ld   a,(hl)
0551: f5           push af
0552: db 00        in   a,($00)
0554: cb 4f        bit  1,a
0556: 28 fa        jr   z,$0552
0558: 3e 25        ld   a,$25
055a: cd 8d 10     call $108D
055d: 32 03 e8     ld   ($E803),a
0560: db 00        in   a,($00)
0562: cb 4f        bit  1,a
0564: 28 fa        jr   z,$0560
0566: f1           pop  af
0567: cd 8d 10     call $108D
056a: 32 03 e8     ld   ($E803),a
056d: db 00        in   a,($00)
056f: cb 57        bit  2,a
0571: 20 fa        jr   nz,$056D
0573: 00           nop
0574: 00           nop
0575: 00           nop
0576: 00           nop
0577: 00           nop
0578: 00           nop
0579: 00           nop
057a: 00           nop
057b: 3a 03 e8     ld   a,($E803)
057e: 32 30 c2     ld   ($C230),a
0581: c9           ret
0582: 2a cc c0     ld   hl,($C0CC)
0585: 11 ce c0     ld   de,$C0CE
0588: 1a           ld   a,(de)
0589: b7           or   a
058a: 20 06        jr   nz,$0592
058c: 23           inc  hl
058d: 7e           ld   a,(hl)
058e: 23           inc  hl
058f: 22 cc c0     ld   ($C0CC),hl
0592: 3d           dec  a
0593: 12           ld   (de),a
0594: 7e           ld   a,(hl)
0595: c3 7e 05     jp   $057E
0598: 7e           ld   a,(hl)
0599: 23           inc  hl
059a: b6           or   (hl)
059b: c3 51 05     jp   $0551
059e: ed 5b f0 c1  ld   de,($C1F0)
05a2: 19           add  hl,de
05a3: c5           push bc
05a4: e5           push hl
05a5: 77           ld   (hl),a
05a6: 23           inc  hl
05a7: 0d           dec  c
05a8: 20 fb        jr   nz,$05A5
05aa: e1           pop  hl
05ab: 01 40 00     ld   bc,$0040
05ae: 09           add  hl,bc
05af: c1           pop  bc
05b0: 10 f1        djnz $05A3
05b2: c9           ret
05b3: 21 00 d0     ld   hl,$D000
05b6: 11 40 00     ld   de,$0040
05b9: 01 40 20     ld   bc,$2040
05bc: 3e 00        ld   a,$00
05be: 08           ex   af,af'
05bf: 3e 00        ld   a,$00
05c1: cd e2 05     call $05E2
05c4: cd a6 06     call $06A6
05c7: 21 01 f0     ld   hl,$F001
05ca: 11 40 00     ld   de,$0040
05cd: 01 23 20     ld   bc,$2023
05d0: 3e 28        ld   a,$28
05d2: 08           ex   af,af'
05d3: 3e 2d        ld   a,$2D
05d5: cd e2 05     call $05E2
05d8: cd df 06     call $06DF
05db: 21 00 00     ld   hl,$0000
05de: 22 29 c1     ld   ($C129),hl
05e1: c9           ret
05e2: e5           push hl
05e3: c5           push bc
05e4: 77           ld   (hl),a
05e5: cb dc        set  3,h
05e7: 08           ex   af,af'
05e8: 77           ld   (hl),a
05e9: 08           ex   af,af'
05ea: cb 9c        res  3,h
05ec: 23           inc  hl
05ed: 0d           dec  c
05ee: 20 f4        jr   nz,$05E4
05f0: c1           pop  bc
05f1: e1           pop  hl
05f2: 19           add  hl,de
05f3: 10 ed        djnz $05E2
05f5: c9           ret
05f6: 21 01 f0     ld   hl,$F001
05f9: 01 23 20     ld   bc,$2023
05fc: 11 40 00     ld   de,$0040
05ff: 3e bc        ld   a,$BC
0601: 08           ex   af,af'
0602: 3e 60        ld   a,$60
0604: c3 e2 05     jp   $05E2
0607: f5           push af
0608: 3a cf c0     ld   a,($C0CF)
060b: 2a d0 c0     ld   hl,($C0D0)
060e: 86           add  a,(hl)
060f: 23           inc  hl
0610: 95           sub  l
0611: 23           inc  hl
0612: 86           add  a,(hl)
0613: 23           inc  hl
0614: 85           add  a,l
0615: 23           inc  hl
0616: 32 cf c0     ld   ($C0CF),a
0619: 22 d0 c0     ld   ($C0D0),hl
061c: 01 00 40     ld   bc,$4000
061f: 09           add  hl,bc
0620: 30 20        jr   nc,$0642
0622: 22 d0 c0     ld   ($C0D0),hl
0625: d3 09        out  ($09),a
0627: 21 fe bf     ld   hl,$BFFE
062a: 96           sub  (hl)
062b: d3 08        out  ($08),a
062d: 32 cf c0     ld   ($C0CF),a
0630: 28 10        jr   z,$0642
0632: 21 43 c0     ld   hl,$C043
0635: 0e e5        ld   c,$E5
0637: 06 00        ld   b,$00
0639: 09           add  hl,bc
063a: 3a 1b c2     ld   a,($C21B)
063d: 81           add  a,c
063e: 20 01        jr   nz,$0641
0640: 81           add  a,c
0641: 77           ld   (hl),a
0642: f1           pop  af
0643: 6f           ld   l,a
0644: 26 00        ld   h,$00
0646: 5f           ld   e,a
0647: 54           ld   d,h
0648: 29           add  hl,hl
0649: 29           add  hl,hl
064a: 19           add  hl,de
064b: 11 19 65     ld   de,$6519
064e: 19           add  hl,de
064f: 7e           ld   a,(hl)
0650: 23           inc  hl
0651: 4e           ld   c,(hl)
0652: 23           inc  hl
0653: 46           ld   b,(hl)
0654: 23           inc  hl
0655: 5e           ld   e,(hl)
0656: 23           inc  hl
0657: 56           ld   d,(hl)
0658: 2a f0 c1     ld   hl,($C1F0)
065b: 09           add  hl,bc
065c: 08           ex   af,af'
065d: 1a           ld   a,(de)
065e: fe ff        cp   $FF
0660: c8           ret  z
0661: 77           ld   (hl),a
0662: 08           ex   af,af'
0663: cb dc        set  3,h
0665: 77           ld   (hl),a
0666: cb 9c        res  3,h
0668: 23           inc  hl
0669: 13           inc  de
066a: 18 f0        jr   $065C
066c: 3e 14        ld   a,$14
066e: cd 07 06     call $0607
0671: 2a f0 c1     ld   hl,($C1F0)
0674: 11 56 f7     ld   de,$F756
0677: 19           add  hl,de
0678: 3a 03 c8     ld   a,($C803)
067b: 06 00        ld   b,$00
067d: 04           inc  b
067e: d6 0a        sub  $0A
0680: 30 fb        jr   nc,$067D
0682: 05           dec  b
0683: 20 02        jr   nz,$0687
0685: 06 2d        ld   b,$2D
0687: 70           ld   (hl),b
0688: cb dc        set  3,h
068a: 36 74        ld   (hl),$74
068c: 23           inc  hl
068d: 36 74        ld   (hl),$74
068f: cb 9c        res  3,h
0691: c6 0a        add  a,$0A
0693: 77           ld   (hl),a
0694: c9           ret
0695: d9           exx
0696: 06 1e        ld   b,$1E
0698: d9           exx
0699: 01 40 00     ld   bc,$0040
069c: 1a           ld   a,(de)
069d: 77           ld   (hl),a
069e: 1c           inc  e
069f: 09           add  hl,bc
06a0: d9           exx
06a1: 05           dec  b
06a2: d9           exx
06a3: 20 f7        jr   nz,$069C
06a5: c9           ret
06a6: 3e 01        ld   a,$01
06a8: 32 4d c1     ld   ($C14D),a
06ab: 11 4e c1     ld   de,$C14E
06ae: ed 4b f0 c1  ld   bc,($C1F0)
06b2: c5           push bc
06b3: 21 41 f8     ld   hl,$F841
06b6: 09           add  hl,bc
06b7: e5           push hl
06b8: 0e 28        ld   c,$28
06ba: cd d5 06     call $06D5
06bd: e1           pop  hl
06be: cb 9c        res  3,h
06c0: 0e 2d        ld   c,$2D
06c2: cd d5 06     call $06D5
06c5: c1           pop  bc
06c6: 21 81 f8     ld   hl,$F881
06c9: 09           add  hl,bc
06ca: e5           push hl
06cb: 0e 28        ld   c,$28
06cd: cd d5 06     call $06D5
06d0: e1           pop  hl
06d1: cb 9c        res  3,h
06d3: 0e 2d        ld   c,$2D
06d5: 06 23        ld   b,$23
06d7: 7e           ld   a,(hl)
06d8: 71           ld   (hl),c
06d9: 12           ld   (de),a
06da: 13           inc  de
06db: 23           inc  hl
06dc: 10 f9        djnz $06D7
06de: c9           ret
06df: af           xor  a
06e0: 32 4d c1     ld   ($C14D),a
06e3: 11 4e c1     ld   de,$C14E
06e6: ed 4b f0 c1  ld   bc,($C1F0)
06ea: c5           push bc
06eb: 21 41 f8     ld   hl,$F841
06ee: 09           add  hl,bc
06ef: e5           push hl
06f0: cd 05 07     call $0705
06f3: e1           pop  hl
06f4: cb 9c        res  3,h
06f6: cd 05 07     call $0705
06f9: c1           pop  bc
06fa: 21 81 f8     ld   hl,$F881
06fd: 09           add  hl,bc
06fe: e5           push hl
06ff: cd 05 07     call $0705
0702: e1           pop  hl
0703: cb 9c        res  3,h
0705: 06 23        ld   b,$23
0707: 1a           ld   a,(de)
0708: 77           ld   (hl),a
0709: 13           inc  de
070a: 23           inc  hl
070b: 10 fa        djnz $0707
070d: c9           ret
070e: 3e 28        ld   a,$28
0710: ed 5b f0 c1  ld   de,($C1F0)
0714: 19           add  hl,de
0715: 77           ld   (hl),a
0716: 23           inc  hl
0717: 10 fc        djnz $0715
0719: c9           ret
071a: 3e 12        ld   a,$12
071c: cd 07 06     call $0607
071f: 3e 13        ld   a,$13
0721: cd 07 06     call $0607
0724: 2a f0 c1     ld   hl,($C1F0)
0727: 11 84 f1     ld   de,$F184
072a: 19           add  hl,de
072b: 11 00 55     ld   de,$5500
072e: 01 1e 08     ld   bc,$081E
0731: c5           push bc
0732: e5           push hl
0733: 73           ld   (hl),e
0734: cb dc        set  3,h
0736: 72           ld   (hl),d
0737: cb 9c        res  3,h
0739: 13           inc  de
073a: 23           inc  hl
073b: 0d           dec  c
073c: 20 f5        jr   nz,$0733
073e: e1           pop  hl
073f: 01 40 00     ld   bc,$0040
0742: 09           add  hl,bc
0743: c1           pop  bc
0744: 10 eb        djnz $0731
0746: c9           ret
0747: 21 00 d0     ld   hl,$D000
074a: 11 01 d0     ld   de,$D001
074d: 01 ff 07     ld   bc,$07FF
0750: 36 00        ld   (hl),$00
0752: ed b0        ldir
0754: 21 00 d8     ld   hl,$D800
0757: 11 01 d8     ld   de,$D801
075a: 01 ff 07     ld   bc,$07FF
075d: 36 00        ld   (hl),$00
075f: ed b0        ldir
0761: 21 00 f0     ld   hl,$F000
0764: 11 01 f0     ld   de,$F001
0767: 01 ff 07     ld   bc,$07FF
076a: 36 2d        ld   (hl),$2D
076c: ed b0        ldir
076e: 21 00 f8     ld   hl,$F800
0771: 11 01 f8     ld   de,$F801
0774: 01 ff 07     ld   bc,$07FF
0777: 36 28        ld   (hl),$28
0779: ed b0        ldir
077b: 3e bc        ld   a,$BC
077d: 21 00 f8     ld   hl,$F800
0780: 01 01 20     ld   bc,$2001
0783: cd a3 05     call $05A3
0786: 21 24 f8     ld   hl,$F824
0789: 01 01 20     ld   bc,$2001
078c: cd a3 05     call $05A3
078f: 3e 60        ld   a,$60
0791: 21 00 f0     ld   hl,$F000
0794: 01 01 20     ld   bc,$2001
0797: cd a3 05     call $05A3
079a: 01 01 20     ld   bc,$2001
079d: 21 24 f0     ld   hl,$F024
07a0: c3 a3 05     jp   $05A3
07a3: 4f           ld   c,a
07a4: 3a 09 c8     ld   a,($C809)
07a7: e6 08        and  $08
07a9: 20 07        jr   nz,$07B2
07ab: 79           ld   a,c
07ac: e6 3f        and  $3F
07ae: fe 20        cp   $20
07b0: 28 05        jr   z,$07B7
07b2: 3a 12 c2     ld   a,($C212)
07b5: 07           rlca
07b6: d8           ret  c
07b7: 79           ld   a,c
07b8: 21 42 c1     ld   hl,$C142
07bb: fe fe        cp   $FE
07bd: 28 27        jr   z,$07E6
07bf: 07           rlca
07c0: 30 0e        jr   nc,$07D0
07c2: cb 3f        srl  a
07c4: 06 08        ld   b,$08
07c6: e5           push hl
07c7: be           cp   (hl)
07c8: 20 02        jr   nz,$07CC
07ca: 36 00        ld   (hl),$00
07cc: 23           inc  hl
07cd: 10 f8        djnz $07C7
07cf: e1           pop  hl
07d0: 06 06        ld   b,$06
07d2: fe 01        cp   $01
07d4: 28 04        jr   z,$07DA
07d6: fe 02        cp   $02
07d8: 20 02        jr   nz,$07DC
07da: 06 08        ld   b,$08
07dc: 7e           ld   a,(hl)
07dd: b7           or   a
07de: 20 02        jr   nz,$07E2
07e0: 71           ld   (hl),c
07e1: c9           ret
07e2: 23           inc  hl
07e3: 10 f7        djnz $07DC
07e5: c9           ret
07e6: 71           ld   (hl),c
07e7: 23           inc  hl
07e8: 36 00        ld   (hl),$00
07ea: 21 00 00     ld   hl,$0000
07ed: 22 44 c1     ld   ($C144),hl
07f0: 22 46 c1     ld   ($C146),hl
07f3: 22 48 c1     ld   ($C148),hl
07f6: c9           ret
07f7: dd e5        push ix
07f9: 3e 17        ld   a,$17
07fb: cd 07 06     call $0607
07fe: 01 18 0a     ld   bc,$0A18
0801: 11 0c f2     ld   de,$F20C
0804: 2a f0 c1     ld   hl,($C1F0)
0807: 19           add  hl,de
0808: eb           ex   de,hl
0809: 21 d7 c0     ld   hl,$C0D7
080c: dd 21 11 c1  ld   ix,$C111
0810: fd 21 f3 c0  ld   iy,$C0F3
0814: c5           push bc
0815: 79           ld   a,c
0816: d9           exx
0817: cd 07 06     call $0607
081a: d9           exx
081b: 79           ld   a,c
081c: c6 0a        add  a,$0A
081e: d9           exx
081f: cd 07 06     call $0607
0822: d9           exx
0823: cd 5b 11     call $115B
0826: 01 06 00     ld   bc,$0006
0829: 09           add  hl,bc
082a: eb           ex   de,hl
082b: 0e 04        ld   c,$04
082d: 09           add  hl,bc
082e: eb           ex   de,hl
082f: dd 7e 00     ld   a,(ix+$00)
0832: e6 38        and  $38
0834: 0f           rrca
0835: 4f           ld   c,a
0836: 0f           rrca
0837: 0f           rrca
0838: 81           add  a,c
0839: 4f           ld   c,a
083a: 06 00        ld   b,$00
083c: e5           push hl
083d: 21 65 08     ld   hl,$0865
0840: 09           add  hl,bc
0841: 01 05 00     ld   bc,$0005
0844: ed b0        ldir
0846: e1           pop  hl
0847: 01 02 00     ld   bc,$0002
084a: eb           ex   de,hl
084b: 09           add  hl,bc
084c: dd 23        inc  ix
084e: 06 03        ld   b,$03
0850: fd 7e 00     ld   a,(iy+$00)
0853: 77           ld   (hl),a
0854: fd 23        inc  iy
0856: 23           inc  hl
0857: 10 f7        djnz $0850
0859: 01 6c 00     ld   bc,$006C
085c: 09           add  hl,bc
085d: eb           ex   de,hl
085e: c1           pop  bc
085f: 0c           inc  c
0860: 10 b2        djnz $0814
0862: dd e1        pop  ix
0864: c9           ret
0865: 17           rla
0866: 12           ld   (de),a
0867: 10 11        djnz $087A
0869: 1d           dec  e
086a: 12           ld   (de),a
086b: 0c           inc  c
086c: 0e 2d        ld   c,$2D
086e: 2d           dec  l
086f: 10 1b        djnz $088C
0871: 0e 0e        ld   c,$0E
0873: 17           rla
0874: 1c           inc  e
0875: 0a           ld   a,(bc)
0876: 17           rla
0877: 0d           dec  c
0878: 2d           dec  l
0879: 17           rla
087a: 0e 21        ld   c,$21
087c: 1d           dec  e
087d: 2d           dec  l
087e: 0b           dec  bc
087f: 0a           ld   a,(bc)
0880: 1c           inc  e
0881: 0e 2d        ld   c,$2D
0883: 0b           dec  bc
0884: 0a           ld   a,(bc)
0885: 1c           inc  e
0886: 0e 2d        ld   c,$2D
0888: 0b           dec  bc
0889: 0a           ld   a,(bc)
088a: 1c           inc  e
088b: 0e 2d        ld   c,$2D
088d: 3e 0b        ld   a,$0B
088f: cd 07 06     call $0607
0892: 3e 40        ld   a,$40
0894: 18 12        jr   $08A8
0896: 4f           ld   c,a
0897: 3a 36 c2     ld   a,($C236)
089a: 91           sub  c
089b: f5           push af
089c: cd a5 08     call $08A5
089f: f1           pop  af
08a0: 38 01        jr   c,$08A3
08a2: c0           ret  nz
08a3: 37           scf
08a4: c9           ret
08a5: 30 01        jr   nc,$08A8
08a7: af           xor  a
08a8: cd f1 08     call $08F1
08ab: 32 36 c2     ld   ($C236),a
08ae: 2a f0 c1     ld   hl,($C1F0)
08b1: 11 12 f1     ld   de,$F112
08b4: 19           add  hl,de
08b5: 11 f0 22     ld   de,$22F0
08b8: 01 30 00     ld   bc,$0030
08bb: 04           inc  b
08bc: d6 04        sub  $04
08be: 30 fb        jr   nc,$08BB
08c0: c6 04        add  a,$04
08c2: 05           dec  b
08c3: 28 06        jr   z,$08CB
08c5: 71           ld   (hl),c
08c6: cd ea 08     call $08EA
08c9: 18 f7        jr   $08C2
08cb: b7           or   a
08cc: 28 0f        jr   z,$08DD
08ce: 0c           inc  c
08cf: fe 03        cp   $03
08d1: 28 06        jr   z,$08D9
08d3: 0c           inc  c
08d4: fe 02        cp   $02
08d6: 28 01        jr   z,$08D9
08d8: 0c           inc  c
08d9: 71           ld   (hl),c
08da: cd ea 08     call $08EA
08dd: 0e 2d        ld   c,$2D
08df: 7d           ld   a,l
08e0: e6 3f        and  $3F
08e2: ba           cp   d
08e3: d0           ret  nc
08e4: 71           ld   (hl),c
08e5: cd ea 08     call $08EA
08e8: 18 f5        jr   $08DF
08ea: cb dc        set  3,h
08ec: 73           ld   (hl),e
08ed: cb 9c        res  3,h
08ef: 23           inc  hl
08f0: c9           ret
08f1: fe 40        cp   $40
08f3: d8           ret  c
08f4: 3e 40        ld   a,$40
08f6: c9           ret
08f7: 2a f0 c1     ld   hl,($C1F0)
08fa: 11 d2 f0     ld   de,$F0D2
08fd: 19           add  hl,de
08fe: 32 35 c2     ld   ($C235),a
0901: 1e 74        ld   e,$74
0903: b7           or   a
0904: 28 07        jr   z,$090D
0906: 4f           ld   c,a
0907: cd 1b 09     call $091B
090a: 0d           dec  c
090b: 20 fa        jr   nz,$0907
090d: 0e 2d        ld   c,$2D
090f: 7d           ld   a,l
0910: e6 3f        and  $3F
0912: fe 22        cp   $22
0914: d0           ret  nc
0915: 71           ld   (hl),c
0916: cd 27 09     call $0927
0919: 18 f4        jr   $090F
091b: 06 04        ld   b,$04
091d: 3e 48        ld   a,$48
091f: 77           ld   (hl),a
0920: cd 27 09     call $0927
0923: 3c           inc  a
0924: 10 f9        djnz $091F
0926: c9           ret
0927: cb dc        set  3,h
0929: 73           ld   (hl),e
092a: cb 9c        res  3,h
092c: 23           inc  hl
092d: c9           ret
092e: 07           rlca
092f: 30 19        jr   nc,$094A
0931: f5           push af
0932: 3a 4e c2     ld   a,($C24E)
0935: 07           rlca
0936: 4f           ld   c,a
0937: 06 00        ld   b,$00
0939: 21 6e 09     ld   hl,$096E
093c: 09           add  hl,bc
093d: 46           ld   b,(hl)
093e: 23           inc  hl
093f: 4e           ld   c,(hl)
0940: 21 00 05     ld   hl,$0500
0943: 11 00 5c     ld   de,$5C00
0946: 3e ff        ld   a,$FF
0948: cf           rst  $08
0949: f1           pop  af
094a: cb 3f        srl  a
094c: 2a f0 c1     ld   hl,($C1F0)
094f: 11 1a f7     ld   de,$F71A
0952: 19           add  hl,de
0953: fe 20        cp   $20
0955: 38 02        jr   c,$0959
0957: 3e 20        ld   a,$20
0959: 32 37 c2     ld   ($C237),a
095c: 11 74 22     ld   de,$2274
095f: 01 44 00     ld   bc,$0044
0962: cd bb 08     call $08BB
0965: 3a 37 c2     ld   a,($C237)
0968: e6 7f        and  $7F
096a: c0           ret  nz
096b: 3e ff        ld   a,$FF
096d: c3 32 04     jp   $0432
0970: 0e db        ld   c,$DB
0972: 0e dc        ld   c,$DC
0974: 04           inc  b
0975: c6 21        add  a,$21
0977: 1b           dec  de
0978: c1           pop  bc
0979: 34           inc  (hl)
097a: 21 d3 0c     ld   hl,$0CD3
097d: 11 d2 c0     ld   de,$C0D2
0980: 01 49 00     ld   bc,$0049
0983: ed b0        ldir
0985: cd ee 0b     call $0BEE
0988: cd b3 05     call $05B3
098b: cd a6 06     call $06A6
098e: cd 20 0c     call $0C20
0991: 3a ef c1     ld   a,($C1EF)
0994: 32 02 e8     ld   ($E802),a
0997: 3a ee c1     ld   a,($C1EE)
099a: 4f           ld   c,a
099b: ed 79        out  (c),a
099d: cd df 06     call $06DF
09a0: cd 48 04     call $0448
09a3: 3e 00        ld   a,$00
09a5: cd 5d 04     call $045D
09a8: 21 80 40     ld   hl,$4080
09ab: 22 12 c2     ld   ($C212),hl
09ae: 3e 1f        ld   a,$1F
09b0: c3 5d 04     jp   $045D
09b3: cb 5f        bit  3,a
09b5: 28 13        jr   z,$09CA
09b7: 0e 11        ld   c,$11
09b9: 3a ca c0     ld   a,($C0CA)
09bc: e6 3f        and  $3F
09be: 28 06        jr   z,$09C6
09c0: ee 20        xor  $20
09c2: 20 06        jr   nz,$09CA
09c4: 0e 40        ld   c,$40
09c6: 79           ld   a,c
09c7: cd 07 06     call $0607
09ca: 3a 09 c8     ld   a,($C809)
09cd: e6 40        and  $40
09cf: c2 24 69     jp   nz,$6924
09d2: 3a 03 c8     ld   a,($C803)
09d5: b7           or   a
09d6: 3a 12 c2     ld   a,($C212)
09d9: ca f6 09     jp   z,$09F6
09dc: 3e a0        ld   a,$A0
09de: cd a3 07     call $07A3
09e1: cd d4 0b     call $0BD4
09e4: 21 00 46     ld   hl,$4600
09e7: 18 c2        jr   $09AB
09e9: 3a 1b c1     ld   a,($C11B)
09ec: 0f           rrca
09ed: 30 87        jr   nc,$0976
09ef: 3a 12 c2     ld   a,($C212)
09f2: cb 7f        bit  7,a
09f4: 20 bd        jr   nz,$09B3
09f6: e6 61        and  $61
09f8: c8           ret  z
09f9: f5           push af
09fa: 3e 21        ld   a,$21
09fc: f5           push af
09fd: db 00        in   a,($00)
09ff: cb 4f        bit  1,a
0a01: 28 fa        jr   z,$09FD
0a03: f1           pop  af
0a04: cd 8d 10     call $108D
0a07: 32 03 e8     ld   ($E803),a
0a0a: db 00        in   a,($00)
0a0c: cb 4f        bit  1,a
0a0e: 28 fa        jr   z,$0A0A
0a10: f1           pop  af
0a11: cd 8d 10     call $108D
0a14: 32 03 e8     ld   ($E803),a
0a17: db 00        in   a,($00)
0a19: cb 57        bit  2,a
0a1b: 20 fa        jr   nz,$0A17
0a1d: 00           nop
0a1e: 00           nop
0a1f: 00           nop
0a20: 00           nop
0a21: 00           nop
0a22: 00           nop
0a23: 00           nop
0a24: 00           nop
0a25: 3a 03 e8     ld   a,($E803)
0a28: cb 4f        bit  1,a
0a2a: c2 c7 0a     jp   nz,$0AC7
0a2d: 3a 1c c2     ld   a,($C21C)
0a30: cd 07 06     call $0607
0a33: cd d4 0b     call $0BD4
0a36: 21 12 c2     ld   hl,$C212
0a39: cb 7e        bit  7,(hl)
0a3b: c2 a8 09     jp   nz,$09A8
0a3e: 7e           ld   a,(hl)
0a3f: e5           push hl
0a40: f5           push af
0a41: 3e 29        ld   a,$29
0a43: f5           push af
0a44: db 00        in   a,($00)
0a46: cb 4f        bit  1,a
0a48: 28 fa        jr   z,$0A44
0a4a: f1           pop  af
0a4b: cd 8d 10     call $108D
0a4e: 32 03 e8     ld   ($E803),a
0a51: db 00        in   a,($00)
0a53: cb 4f        bit  1,a
0a55: 28 fa        jr   z,$0A51
0a57: f1           pop  af
0a58: cd 8d 10     call $108D
0a5b: 32 03 e8     ld   ($E803),a
0a5e: db 00        in   a,($00)
0a60: cb 57        bit  2,a
0a62: 20 fa        jr   nz,$0A5E
0a64: 00           nop
0a65: 00           nop
0a66: 00           nop
0a67: 00           nop
0a68: 00           nop
0a69: 00           nop
0a6a: 00           nop
0a6b: 00           nop
0a6c: 3a 03 e8     ld   a,($E803)
0a6f: e1           pop  hl
0a70: 77           ld   (hl),a
0a71: 3e fe        ld   a,$FE
0a73: cd a3 07     call $07A3
0a76: dd 21 a9 01  ld   ix,$01A9
0a7a: fd 21 8b 7e  ld   iy,$7E8B
0a7e: 06 1a        ld   b,$1A
0a80: 0e e3        ld   c,$E3
0a82: 79           ld   a,c
0a83: dd 86 b7     add  a,(ix-$49)
0a86: fd be 49     cp   (iy+$49)
0a89: 20 08        jr   nz,$0A93
0a8b: dd 23        inc  ix
0a8d: fd 23        inc  iy
0a8f: 10 f1        djnz $0A82
0a91: 18 0d        jr   $0AA0
0a93: 0e 3a        ld   c,$3A
0a95: 06 00        ld   b,$00
0a97: dd 21 ab c0  ld   ix,$C0AB
0a9b: dd 09        add  ix,bc
0a9d: dd 71 e3     ld   (ix-$1d),c
0aa0: ed 4b 1e c2  ld   bc,($C21E)
0aa4: 21 1c c1     ld   hl,$C11C
0aa7: 71           ld   (hl),c
0aa8: 3a 1b c2     ld   a,($C21B)
0aab: b7           or   a
0aac: c2 0d 0b     jp   nz,$0B0D
0aaf: 21 15 c2     ld   hl,$C215
0ab2: cb c6        set  0,(hl)
0ab4: 2b           dec  hl
0ab5: 7e           ld   a,(hl)
0ab6: b0           or   b
0ab7: 77           ld   (hl),a
0ab8: 3e 11        ld   a,$11
0aba: cd 07 06     call $0607
0abd: 3e 22        ld   a,$22
0abf: cd a3 07     call $07A3
0ac2: 3e 80        ld   a,$80
0ac4: c3 a3 04     jp   $04A3
0ac7: 21 12 c2     ld   hl,$C212
0aca: cb 86        res  0,(hl)
0acc: 23           inc  hl
0acd: 23           inc  hl
0ace: 7e           ld   a,(hl)
0acf: 23           inc  hl
0ad0: cb 86        res  0,(hl)
0ad2: f5           push af
0ad3: 3e 20        ld   a,$20
0ad5: f5           push af
0ad6: db 00        in   a,($00)
0ad8: cb 4f        bit  1,a
0ada: 28 fa        jr   z,$0AD6
0adc: f1           pop  af
0add: cd 8d 10     call $108D
0ae0: 32 03 e8     ld   ($E803),a
0ae3: db 00        in   a,($00)
0ae5: cb 4f        bit  1,a
0ae7: 28 fa        jr   z,$0AE3
0ae9: f1           pop  af
0aea: cd 8d 10     call $108D
0aed: 32 03 e8     ld   ($E803),a
0af0: db 00        in   a,($00)
0af2: cb 57        bit  2,a
0af4: 20 fa        jr   nz,$0AF0
0af6: 00           nop
0af7: 00           nop
0af8: 00           nop
0af9: 00           nop
0afa: 00           nop
0afb: 00           nop
0afc: 00           nop
0afd: 00           nop
0afe: 3a 03 e8     ld   a,($E803)
0b01: cb 6f        bit  5,a
0b03: 28 08        jr   z,$0B0D
0b05: 3e 00        ld   a,$00
0b07: cd 8a 04     call $048A
0b0a: c3 88 09     jp   $0988
0b0d: 0e 00        ld   c,$00
0b0f: 21 5f c1     ld   hl,$C15F
0b12: 1e 7e        ld   e,$7E
0b14: 51           ld   d,c
0b15: 42           ld   b,d
0b16: 04           inc  b
0b17: 19           add  hl,de
0b18: 7e           ld   a,(hl)
0b19: 90           sub  b
0b1a: 38 01        jr   c,$0B1D
0b1c: 48           ld   c,b
0b1d: eb           ex   de,hl
0b1e: 2e 69        ld   l,$69
0b20: 11 d6 bf     ld   de,$BFD6
0b23: 19           add  hl,de
0b24: 7e           ld   a,(hl)
0b25: 90           sub  b
0b26: 38 01        jr   c,$0B29
0b28: 0c           inc  c
0b29: 78           ld   a,b
0b2a: 90           sub  b
0b2b: 57           ld   d,a
0b2c: f6 01        or   $01
0b2e: 21 18 c1     ld   hl,$C118
0b31: 1e 50        ld   e,$50
0b33: ed 52        sbc  hl,de
0b35: 5f           ld   e,a
0b36: 7e           ld   a,(hl)
0b37: 93           sub  e
0b38: 38 03        jr   c,$0B3D
0b3a: 79           ld   a,c
0b3b: 83           add  a,e
0b3c: 4f           ld   c,a
0b3d: 21 8e c1     ld   hl,$C18E
0b40: 7a           ld   a,d
0b41: 93           sub  e
0b42: 57           ld   d,a
0b43: 1e 9a        ld   e,$9A
0b45: 19           add  hl,de
0b46: 7e           ld   a,(hl)
0b47: 90           sub  b
0b48: 38 01        jr   c,$0B4B
0b4a: 0c           inc  c
0b4b: 14           inc  d
0b4c: 14           inc  d
0b4d: 79           ld   a,c
0b4e: 92           sub  d
0b4f: 38 11        jr   c,$0B62
0b51: db 00        in   a,($00)
0b53: cb 4f        bit  1,a
0b55: 28 fa        jr   z,$0B51
0b57: 06 ff        ld   b,$FF
0b59: 78           ld   a,b
0b5a: e6 1f        and  $1F
0b5c: cd 8d 10     call $108D
0b5f: 32 03 e8     ld   ($E803),a
0b62: cd b3 05     call $05B3
0b65: 3a 1c c1     ld   a,($C11C)
0b68: 21 14 c2     ld   hl,$C214
0b6b: a6           and  (hl)
0b6c: 20 60        jr   nz,$0BCE
0b6e: 3a 09 c8     ld   a,($C809)
0b71: e6 10        and  $10
0b73: 20 20        jr   nz,$0B95
0b75: cd a6 06     call $06A6
0b78: 06 19        ld   b,$19
0b7a: 21 e0 c1     ld   hl,$C1E0
0b7d: 11 f9 c1     ld   de,$C1F9
0b80: cd f7 04     call $04F7
0b83: 3a ef c1     ld   a,($C1EF)
0b86: 32 02 e8     ld   ($E802),a
0b89: 3a ee c1     ld   a,($C1EE)
0b8c: 4f           ld   c,a
0b8d: ed 79        out  (c),a
0b8f: cd df 06     call $06DF
0b92: cd 48 04     call $0448
0b95: 21 14 c2     ld   hl,$C214
0b98: 7e           ld   a,(hl)
0b99: e5           push hl
0b9a: f5           push af
0b9b: 3e 2a        ld   a,$2A
0b9d: f5           push af
0b9e: db 00        in   a,($00)
0ba0: cb 4f        bit  1,a
0ba2: 28 fa        jr   z,$0B9E
0ba4: f1           pop  af
0ba5: cd 8d 10     call $108D
0ba8: 32 03 e8     ld   ($E803),a
0bab: db 00        in   a,($00)
0bad: cb 4f        bit  1,a
0baf: 28 fa        jr   z,$0BAB
0bb1: f1           pop  af
0bb2: cd 8d 10     call $108D
0bb5: 32 03 e8     ld   ($E803),a
0bb8: db 00        in   a,($00)
0bba: cb 57        bit  2,a
0bbc: 20 fa        jr   nz,$0BB8
0bbe: 00           nop
0bbf: 00           nop
0bc0: 00           nop
0bc1: 00           nop
0bc2: 00           nop
0bc3: 00           nop
0bc4: 00           nop
0bc5: 00           nop
0bc6: 3a 03 e8     ld   a,($E803)
0bc9: e1           pop  hl
0bca: 77           ld   (hl),a
0bcb: cd ef 04     call $04EF
0bce: 21 00 95     ld   hl,$9500
0bd1: c3 ab 09     jp   $09AB
0bd4: 21 30 c2     ld   hl,$C230
0bd7: 11 31 c2     ld   de,$C231
0bda: 36 00        ld   (hl),$00
0bdc: 01 a4 02     ld   bc,$02A4
0bdf: ed b0        ldir
0be1: 06 1f        ld   b,$1F
0be3: 3e 01        ld   a,$01
0be5: cd 8a 04     call $048A
0be8: 3c           inc  a
0be9: 10 fa        djnz $0BE5
0beb: c3 48 04     jp   $0448
0bee: cd 20 0c     call $0C20
0bf1: 3e 01        ld   a,$01
0bf3: cd 07 06     call $0607
0bf6: 3e 03        ld   a,$03
0bf8: cd 07 06     call $0607
0bfb: 3e 07        ld   a,$07
0bfd: cd 07 06     call $0607
0c00: 3e 08        ld   a,$08
0c02: cd 07 06     call $0607
0c05: 2a f0 c1     ld   hl,($C1F0)
0c08: e5           push hl
0c09: 11 84 f0     ld   de,$F084
0c0c: 19           add  hl,de
0c0d: eb           ex   de,hl
0c0e: 21 da c0     ld   hl,$C0DA
0c11: cd 5b 11     call $115B
0c14: e1           pop  hl
0c15: 11 8f f0     ld   de,$F08F
0c18: 19           add  hl,de
0c19: eb           ex   de,hl
0c1a: 21 d4 c0     ld   hl,$C0D4
0c1d: c3 5b 11     jp   $115B
0c20: 3a 09 c8     ld   a,($C809)
0c23: e6 20        and  $20
0c25: 21 80 06     ld   hl,$0680
0c28: 11 80 08     ld   de,$0880
0c2b: 28 01        jr   z,$0C2E
0c2d: eb           ex   de,hl
0c2e: 22 e0 c1     ld   ($C1E0),hl
0c31: ed 53 f9 c1  ld   ($C1F9),de
0c35: 21 80 0a     ld   hl,$0A80
0c38: 11 80 0c     ld   de,$0C80
0c3b: 28 01        jr   z,$0C3E
0c3d: eb           ex   de,hl
0c3e: 22 e2 c1     ld   ($C1E2),hl
0c41: ed 53 fb c1  ld   ($C1FB),de
0c45: 21 80 02     ld   hl,$0280
0c48: 11 80 04     ld   de,$0480
0c4b: 28 01        jr   z,$0C4E
0c4d: eb           ex   de,hl
0c4e: 22 e4 c1     ld   ($C1E4),hl
0c51: ed 53 fd c1  ld   ($C1FD),de
0c55: 21 00 04     ld   hl,$0400
0c58: 11 00 0c     ld   de,$0C00
0c5b: 28 01        jr   z,$0C5E
0c5d: eb           ex   de,hl
0c5e: 22 e6 c1     ld   ($C1E6),hl
0c61: ed 53 ff c1  ld   ($C1FF),de
0c65: 21 00 08     ld   hl,$0800
0c68: 11 00 10     ld   de,$1000
0c6b: 28 01        jr   z,$0C6E
0c6d: eb           ex   de,hl
0c6e: 22 e8 c1     ld   ($C1E8),hl
0c71: ed 53 01 c2  ld   ($C201),de
0c75: 21 00 00     ld   hl,$0000
0c78: 11 00 08     ld   de,$0800
0c7b: 28 01        jr   z,$0C7E
0c7d: eb           ex   de,hl
0c7e: 22 ea c1     ld   ($C1EA),hl
0c81: ed 53 03 c2  ld   ($C203),de
0c85: 21 01 80     ld   hl,$8001
0c88: 11 ef 80     ld   de,$80EF
0c8b: 28 01        jr   z,$0C8E
0c8d: eb           ex   de,hl
0c8e: 22 ec c1     ld   ($C1EC),hl
0c91: ed 53 05 c2  ld   ($C205),de
0c95: 3e 03        ld   a,$03
0c97: 06 02        ld   b,$02
0c99: 11 ee c1     ld   de,$C1EE
0c9c: 21 07 c2     ld   hl,$C207
0c9f: 28 01        jr   z,$0CA2
0ca1: eb           ex   de,hl
0ca2: 12           ld   (de),a
0ca3: 70           ld   (hl),b
0ca4: 3e f1        ld   a,$F1
0ca6: 06 ff        ld   b,$FF
0ca8: 11 ef c1     ld   de,$C1EF
0cab: 21 08 c2     ld   hl,$C208
0cae: 28 01        jr   z,$0CB1
0cb0: eb           ex   de,hl
0cb1: 12           ld   (de),a
0cb2: 70           ld   (hl),b
0cb3: 21 80 00     ld   hl,$0080
0cb6: 11 00 00     ld   de,$0000
0cb9: 28 01        jr   z,$0CBC
0cbb: eb           ex   de,hl
0cbc: 22 f0 c1     ld   ($C1F0),hl
0cbf: ed 53 09 c2  ld   ($C209),de
0cc3: 3e 0d        ld   a,$0D
0cc5: 06 0e        ld   b,$0E
0cc7: 11 f2 c1     ld   de,$C1F2
0cca: 21 0b c2     ld   hl,$C20B
0ccd: 28 01        jr   z,$0CD0
0ccf: eb           ex   de,hl
0cd0: 12           ld   (de),a
0cd1: 70           ld   (hl),b
0cd2: c9           ret
0cd3: 00           nop
0cd4: 20 00        jr   nz,$0CD6
0cd6: 00           nop
0cd7: 20 00        jr   nz,$0CD9
0cd9: 00           nop
0cda: 18 00        jr   $0CDC
0cdc: 00           nop
0cdd: 16 00        ld   d,$00
0cdf: 00           nop
0ce0: 14           inc  d
0ce1: 00           nop
0ce2: 00           nop
0ce3: 12           ld   (de),a
0ce4: 00           nop
0ce5: 00           nop
0ce6: 10 00        djnz $0CE8
0ce8: 00           nop
0ce9: 08           ex   af,af'
0cea: 00           nop
0ceb: 00           nop
0cec: 06 00        ld   b,$00
0cee: 00           nop
0cef: 04           inc  b
0cf0: 00           nop
0cf1: 00           nop
0cf2: 02           ld   (bc),a
0cf3: 00           nop
0cf4: 1c           inc  e
0cf5: 11 12 17     ld   de,$1712
0cf8: 13           inc  de
0cf9: 1e 14        ld   e,$14
0cfb: 1e 14        ld   e,$14
0cfd: 1e 1c        ld   e,$1C
0cff: 11 12 17     ld   de,$1712
0d02: 13           inc  de
0d03: 1e 14        ld   e,$14
0d05: 1e 1c        ld   e,$1C
0d07: 0a           ld   a,(bc)
0d08: 17           rla
0d09: 0c           inc  c
0d0a: 11 18 1e     ld   de,$1E18
0d0d: 16 0e        ld   d,$0E
0d0f: 1d           dec  e
0d10: 18 0a        jr   $0D1C
0d12: 00           nop
0d13: 00           nop
0d14: 00           nop
0d15: 00           nop
0d16: 00           nop
0d17: 00           nop
0d18: 00           nop
0d19: 00           nop
0d1a: 00           nop
0d1b: 00           nop
0d1c: 21 44 c0     ld   hl,$C044
0d1f: 7e           ld   a,(hl)
0d20: b7           or   a
0d21: 28 02        jr   z,$0D25
0d23: 35           dec  (hl)
0d24: c9           ret
0d25: 3a 13 c2     ld   a,($C213)
0d28: f5           push af
0d29: db 00        in   a,($00)
0d2b: cb 4f        bit  1,a
0d2d: 28 fa        jr   z,$0D29
0d2f: 3e 24        ld   a,$24
0d31: cd 8d 10     call $108D
0d34: 32 03 e8     ld   ($E803),a
0d37: db 00        in   a,($00)
0d39: cb 4f        bit  1,a
0d3b: 28 fa        jr   z,$0D37
0d3d: f1           pop  af
0d3e: cd 8d 10     call $108D
0d41: 32 03 e8     ld   ($E803),a
0d44: db 00        in   a,($00)
0d46: cb 57        bit  2,a
0d48: 20 fa        jr   nz,$0D44
0d4a: 00           nop
0d4b: 00           nop
0d4c: 00           nop
0d4d: 00           nop
0d4e: 00           nop
0d4f: 00           nop
0d50: 00           nop
0d51: 00           nop
0d52: 3a 03 e8     ld   a,($E803)
0d55: b7           or   a
0d56: c2 ff 0d     jp   nz,$0DFF
0d59: 3e 85        ld   a,$85
0d5b: 32 13 c2     ld   ($C213),a
0d5e: 21 14 c2     ld   hl,$C214
0d61: 11 15 c2     ld   de,$C215
0d64: 01 1b 00     ld   bc,$001B
0d67: 36 00        ld   (hl),$00
0d69: ed b0        ldir
0d6b: db 00        in   a,($00)
0d6d: cb 4f        bit  1,a
0d6f: 28 fa        jr   z,$0D6B
0d71: 3e 23        ld   a,$23
0d73: cd 8d 10     call $108D
0d76: 32 03 e8     ld   ($E803),a
0d79: db 00        in   a,($00)
0d7b: cb 4f        bit  1,a
0d7d: 28 fa        jr   z,$0D79
0d7f: 3a 0a c8     ld   a,($C80A)
0d82: e6 03        and  $03
0d84: cd 8d 10     call $108D
0d87: 32 03 e8     ld   ($E803),a
0d8a: db 00        in   a,($00)
0d8c: cb 57        bit  2,a
0d8e: 20 fa        jr   nz,$0D8A
0d90: 00           nop
0d91: 00           nop
0d92: 00           nop
0d93: 00           nop
0d94: 00           nop
0d95: 00           nop
0d96: 00           nop
0d97: 00           nop
0d98: 3a 03 e8     ld   a,($E803)
0d9b: 32 1b c2     ld   ($C21B),a
0d9e: 32 28 c2     ld   ($C228),a
0da1: 3e 03        ld   a,$03
0da3: 32 1d c2     ld   ($C21D),a
0da6: 32 2a c2     ld   ($C22A),a
0da9: 3e 00        ld   a,$00
0dab: 32 20 c2     ld   ($C220),a
0dae: 32 2d c2     ld   ($C22D),a
0db1: 3e 22        ld   a,$22
0db3: f5           push af
0db4: db 00        in   a,($00)
0db6: cb 4f        bit  1,a
0db8: 28 fa        jr   z,$0DB4
0dba: f1           pop  af
0dbb: cd 8d 10     call $108D
0dbe: 32 03 e8     ld   ($E803),a
0dc1: db 00        in   a,($00)
0dc3: cb 4f        bit  1,a
0dc5: 28 fa        jr   z,$0DC1
0dc7: 3a 0a c8     ld   a,($C80A)
0dca: cd 8d 10     call $108D
0dcd: 32 03 e8     ld   ($E803),a
0dd0: db 00        in   a,($00)
0dd2: cb 57        bit  2,a
0dd4: 20 fa        jr   nz,$0DD0
0dd6: 00           nop
0dd7: 00           nop
0dd8: 00           nop
0dd9: 00           nop
0dda: 00           nop
0ddb: 00           nop
0ddc: 00           nop
0ddd: 00           nop
0dde: 3a 03 e8     ld   a,($E803)
0de1: 3d           dec  a
0de2: 32 21 c2     ld   ($C221),a
0de5: 32 2e c2     ld   ($C22E),a
0de8: 3e 01        ld   a,$01
0dea: 32 1c c2     ld   ($C21C),a
0ded: 3e 04        ld   a,$04
0def: 32 29 c2     ld   ($C229),a
0df2: 21 10 20     ld   hl,$2010
0df5: 22 1e c2     ld   ($C21E),hl
0df8: 21 20 10     ld   hl,$1020
0dfb: 22 2b c2     ld   ($C22B),hl
0dfe: c9           ret
0dff: fe 01        cp   $01
0e01: 21 43 c0     ld   hl,$C043
0e04: c2 34 0e     jp   nz,$0E34
0e07: cb 46        bit  0,(hl)
0e09: 20 14        jr   nz,$0E1F
0e0b: 34           inc  (hl)
0e0c: 23           inc  hl
0e0d: 36 ff        ld   (hl),$FF
0e0f: cd b3 05     call $05B3
0e12: 3e 40        ld   a,$40
0e14: cd a3 04     call $04A3
0e17: c3 1a 07     jp   $071A
0e1a: 3e 12        ld   a,$12
0e1c: c3 07 06     jp   $0607
0e1f: 36 00        ld   (hl),$00
0e21: 23           inc  hl
0e22: 36 c8        ld   (hl),$C8
0e24: 21 13 c2     ld   hl,$C213
0e27: 36 89        ld   (hl),$89
0e29: cd b3 05     call $05B3
0e2c: 3e 41        ld   a,$41
0e2e: cd 07 06     call $0607
0e31: c3 f7 07     jp   $07F7
0e34: fe 02        cp   $02
0e36: 20 08        jr   nz,$0E40
0e38: 21 13 c2     ld   hl,$C213
0e3b: 36 ea        ld   (hl),$EA
0e3d: c3 b3 05     jp   $05B3
0e40: fe 03        cp   $03
0e42: c2 e7 0e     jp   nz,$0EE7
0e45: cb 46        bit  0,(hl)
0e47: 20 31        jr   nz,$0E7A
0e49: 34           inc  (hl)
0e4a: cd 5e 0d     call $0D5E
0e4d: 3a 4d c1     ld   a,($C14D)
0e50: b7           or   a
0e51: c4 df 06     call nz,$06DF
0e54: cd b3 05     call $05B3
0e57: 3e 0d        ld   a,$0D
0e59: cd 07 06     call $0607
0e5c: 3e 0e        ld   a,$0E
0e5e: cd 07 06     call $0607
0e61: 3e 53        ld   a,$53
0e63: cd 07 06     call $0607
0e66: 3a 0a c8     ld   a,($C80A)
0e69: e6 30        and  $30
0e6b: 1f           rra
0e6c: 1f           rra
0e6d: 1f           rra
0e6e: 1f           rra
0e6f: 4f           ld   c,a
0e70: 06 00        ld   b,$00
0e72: 21 f1 0e     ld   hl,$0EF1
0e75: 09           add  hl,bc
0e76: 7e           ld   a,(hl)
0e77: c3 07 06     jp   $0607
0e7a: cd 6c 06     call $066C
0e7d: 3a 03 c8     ld   a,($C803)
0e80: fe 02        cp   $02
0e82: 30 10        jr   nc,$0E94
0e84: 3e 0f        ld   a,$0F
0e86: cd 07 06     call $0607
0e89: 3a 0b c8     ld   a,($C80B)
0e8c: e6 10        and  $10
0e8e: c8           ret  z
0e8f: 01 10 01     ld   bc,$0110
0e92: 18 12        jr   $0EA6
0e94: 3e 10        ld   a,$10
0e96: cd 07 06     call $0607
0e99: 3a 0b c8     ld   a,($C80B)
0e9c: cb 67        bit  4,a
0e9e: 20 ef        jr   nz,$0E8F
0ea0: e6 20        and  $20
0ea2: c8           ret  z
0ea3: 01 80 02     ld   bc,$0280
0ea6: 21 02 c8     ld   hl,$C802
0ea9: cb 46        bit  0,(hl)
0eab: 20 f9        jr   nz,$0EA6
0ead: 21 03 c8     ld   hl,$C803
0eb0: 7e           ld   a,(hl)
0eb1: 90           sub  b
0eb2: 77           ld   (hl),a
0eb3: 21 13 c2     ld   hl,$C213
0eb6: 36 95        ld   (hl),$95
0eb8: 23           inc  hl
0eb9: 71           ld   (hl),c
0eba: cd b3 05     call $05B3
0ebd: dd 21 02 01  ld   ix,$0102
0ec1: fd 21 8f 7e  ld   iy,$7E8F
0ec5: 06 1c        ld   b,$1C
0ec7: 0e e3        ld   c,$E3
0ec9: 79           ld   a,c
0eca: dd 86 a1     add  a,(ix-$5f)
0ecd: fd be 5f     cp   (iy+$5f)
0ed0: 20 07        jr   nz,$0ED9
0ed2: dd 23        inc  ix
0ed4: fd 23        inc  iy
0ed6: 10 f1        djnz $0EC9
0ed8: c9           ret
0ed9: 0e 4a        ld   c,$4A
0edb: 06 00        ld   b,$00
0edd: dd 21 03 c1  ld   ix,$C103
0ee1: dd 09        add  ix,bc
0ee3: dd 71 db     ld   (ix-$25),c
0ee6: c9           ret
0ee7: 3e 1f        ld   a,$1F
0ee9: cd 8a 04     call $048A
0eec: 3e 01        ld   a,$01
0eee: c3 5d 04     jp   $045D
0ef1: 54           ld   d,h
0ef2: 55           ld   d,l
0ef3: 56           ld   d,(hl)
0ef4: 57           ld   d,a
0ef5: 21 21 c2     ld   hl,$C221
0ef8: cb 7e        bit  7,(hl)
0efa: c2 44 10     jp   nz,$1044
0efd: 21 42 c0     ld   hl,$C042
0f00: cb 66        bit  4,(hl)
0f02: 20 3c        jr   nz,$0F40
0f04: cb e6        set  4,(hl)
0f06: 3a 03 c8     ld   a,($C803)
0f09: 32 1e c1     ld   ($C11E),a
0f0c: 3e 24        ld   a,$24
0f0e: cd a3 07     call $07A3
0f11: cd d4 0b     call $0BD4
0f14: cd b3 05     call $05B3
0f17: 3e 12        ld   a,$12
0f19: cd 07 06     call $0607
0f1c: 3e 13        ld   a,$13
0f1e: cd 07 06     call $0607
0f21: 3e 42        ld   a,$42
0f23: 06 05        ld   b,$05
0f25: d9           exx
0f26: f5           push af
0f27: cd 07 06     call $0607
0f2a: f1           pop  af
0f2b: 3c           inc  a
0f2c: d9           exx
0f2d: 10 f6        djnz $0F25
0f2f: 3a 03 c8     ld   a,($C803)
0f32: b7           or   a
0f33: 3e 51        ld   a,$51
0f35: 28 06        jr   z,$0F3D
0f37: 3c           inc  a
0f38: 21 42 c0     ld   hl,$C042
0f3b: cb de        set  3,(hl)
0f3d: cd 07 06     call $0607
0f40: 3a 03 c8     ld   a,($C803)
0f43: 21 1e c1     ld   hl,$C11E
0f46: be           cp   (hl)
0f47: 28 0b        jr   z,$0F54
0f49: 77           ld   (hl),a
0f4a: 3e a6        ld   a,$A6
0f4c: cd a3 07     call $07A3
0f4f: 3e 28        ld   a,$28
0f51: cd a3 07     call $07A3
0f54: cd 6c 06     call $066C
0f57: 3e 03        ld   a,$03
0f59: cd a3 04     call $04A3
0f5c: 3a 1d c1     ld   a,($C11D)
0f5f: 3c           inc  a
0f60: 32 1d c1     ld   ($C11D),a
0f63: fe b0        cp   $B0
0f65: d2 44 10     jp   nc,$1044
0f68: 4f           ld   c,a
0f69: e6 0f        and  $0F
0f6b: 20 0c        jr   nz,$0F79
0f6d: 79           ld   a,c
0f6e: e6 f0        and  $F0
0f70: 0f           rrca
0f71: 0f           rrca
0f72: 0f           rrca
0f73: 0f           rrca
0f74: c6 46        add  a,$46
0f76: cd 07 06     call $0607
0f79: 21 42 c0     ld   hl,$C042
0f7c: cb 5e        bit  3,(hl)
0f7e: 20 1b        jr   nz,$0F9B
0f80: 3a 03 c8     ld   a,($C803)
0f83: b7           or   a
0f84: 20 09        jr   nz,$0F8F
0f86: 3a 0b c8     ld   a,($C80B)
0f89: e6 30        and  $30
0f8b: c8           ret  z
0f8c: c3 44 10     jp   $1044
0f8f: cb de        set  3,(hl)
0f91: 3e 52        ld   a,$52
0f93: cd 07 06     call $0607
0f96: 3e 45        ld   a,$45
0f98: cd 07 06     call $0607
0f9b: 3a 0b c8     ld   a,($C80B)
0f9e: e6 30        and  $30
0fa0: c8           ret  z
0fa1: 3a 14 c2     ld   a,($C214)
0fa4: e6 40        and  $40
0fa6: 20 0a        jr   nz,$0FB2
0fa8: cd 01 05     call $0501
0fab: e6 30        and  $30
0fad: ca 44 10     jp   z,$1044
0fb0: 18 0c        jr   $0FBE
0fb2: 3a 07 c8     ld   a,($C807)
0fb5: 21 08 c8     ld   hl,$C808
0fb8: b6           or   (hl)
0fb9: e6 03        and  $03
0fbb: ca 44 10     jp   z,$1044
0fbe: 21 03 c8     ld   hl,$C803
0fc1: 35           dec  (hl)
0fc2: af           xor  a
0fc3: 32 22 c2     ld   ($C222),a
0fc6: 3a 0a c8     ld   a,($C80A)
0fc9: 21 9d 11     ld   hl,$119D
0fcc: e6 30        and  $30
0fce: 1f           rra
0fcf: 1f           rra
0fd0: 1f           rra
0fd1: 5f           ld   e,a
0fd2: 16 00        ld   d,$00
0fd4: 19           add  hl,de
0fd5: 7e           ld   a,(hl)
0fd6: 23           inc  hl
0fd7: 66           ld   h,(hl)
0fd8: 6f           ld   l,a
0fd9: 22 19 c2     ld   ($C219),hl
0fdc: cd 51 14     call $1451
0fdf: 3a 14 c2     ld   a,($C214)
0fe2: e6 40        and  $40
0fe4: 3e 03        ld   a,$03
0fe6: 28 02        jr   z,$0FEA
0fe8: 3e 06        ld   a,$06
0fea: cd 07 06     call $0607
0fed: 3a 14 c2     ld   a,($C214)
0ff0: e6 40        and  $40
0ff2: 3e 03        ld   a,$03
0ff4: 28 02        jr   z,$0FF8
0ff6: 3e 06        ld   a,$06
0ff8: cd 07 06     call $0607
0ffb: 3a 0a c8     ld   a,($C80A)
0ffe: e6 03        and  $03
1000: f5           push af
1001: 3e 23        ld   a,$23
1003: f5           push af
1004: db 00        in   a,($00)
1006: cb 4f        bit  1,a
1008: 28 fa        jr   z,$1004
100a: f1           pop  af
100b: cd 8d 10     call $108D
100e: 32 03 e8     ld   ($E803),a
1011: db 00        in   a,($00)
1013: cb 4f        bit  1,a
1015: 28 fa        jr   z,$1011
1017: f1           pop  af
1018: cd 8d 10     call $108D
101b: 32 03 e8     ld   ($E803),a
101e: db 00        in   a,($00)
1020: cb 57        bit  2,a
1022: 20 fa        jr   nz,$101E
1024: 00           nop
1025: 00           nop
1026: 00           nop
1027: 00           nop
1028: 00           nop
1029: 00           nop
102a: 00           nop
102b: 00           nop
102c: 3a 03 e8     ld   a,($E803)
102f: 32 1b c2     ld   ($C21B),a
1032: 21 15 c2     ld   hl,$C215
1035: cb 86        res  0,(hl)
1037: 2b           dec  hl
1038: 7e           ld   a,(hl)
1039: cb 77        bit  6,a
103b: 20 04        jr   nz,$1041
103d: cb af        res  5,a
103f: 18 02        jr   $1043
1041: cb a7        res  4,a
1043: 77           ld   (hl),a
1044: 21 12 c2     ld   hl,$C212
1047: 34           inc  (hl)
1048: af           xor  a
1049: 32 15 c2     ld   ($C215),a
104c: 32 1d c1     ld   ($C11D),a
104f: 3c           inc  a
1050: 32 42 c0     ld   ($C042),a
1053: 3e a4        ld   a,$A4
1055: c3 a3 07     jp   $07A3
1058: f6 73        or   $73
105a: cd 6f 10     call $106F
105d: cd 7b 10     call $107B
1060: fe 76        cp   $76
1062: c8           ret  z
1063: 3e 15        ld   a,$15
1065: cd 07 06     call $0607
1068: 3e 01        ld   a,$01
106a: cd a3 04     call $04A3
106d: 18 fe        jr   $106D
106f: f5           push af
1070: db 00        in   a,($00)
1072: cb 4f        bit  1,a
1074: 28 fa        jr   z,$1070
1076: f1           pop  af
1077: 32 03 e8     ld   ($E803),a
107a: c9           ret
107b: db 00        in   a,($00)
107d: cb 57        bit  2,a
107f: 20 fa        jr   nz,$107B
1081: 00           nop
1082: 00           nop
1083: 00           nop
1084: 00           nop
1085: 00           nop
1086: 00           nop
1087: 00           nop
1088: 00           nop
1089: 3a 03 e8     ld   a,($E803)
108c: c9           ret
108d: 4f           ld   c,a
108e: 3a de c1     ld   a,($C1DE)
1091: 6f           ld   l,a
1092: 3c           inc  a
1093: e6 0f        and  $0F
1095: 32 de c1     ld   ($C1DE),a
1098: 26 00        ld   h,$00
109a: 11 a1 10     ld   de,$10A1
109d: 19           add  hl,de
109e: 7e           ld   a,(hl)
109f: a9           xor  c
10a0: c9           ret
10a1: 01 09 08     ld   bc,$0809
10a4: 06 ff        ld   b,$FF
10a6: 58           ld   e,b
10a7: 60           ld   h,b
10a8: 44           ld   b,h
10a9: 72           ld   (hl),d
10aa: 03           inc  bc
10ab: b2           or   d
10ac: 21 a0 72     ld   hl,$72A0
10af: 64           ld   h,h
10b0: d0           ret  nc
10b1: 3a 13 c2     ld   a,($C213)
10b4: e5           push hl
10b5: f5           push af
10b6: 3e 24        ld   a,$24
10b8: f5           push af
10b9: db 00        in   a,($00)
10bb: cb 4f        bit  1,a
10bd: 28 fa        jr   z,$10B9
10bf: f1           pop  af
10c0: cd 8d 10     call $108D
10c3: 32 03 e8     ld   ($E803),a
10c6: db 00        in   a,($00)
10c8: cb 4f        bit  1,a
10ca: 28 fa        jr   z,$10C6
10cc: f1           pop  af
10cd: cd 8d 10     call $108D
10d0: 32 03 e8     ld   ($E803),a
10d3: db 00        in   a,($00)
10d5: cb 57        bit  2,a
10d7: 20 fa        jr   nz,$10D3
10d9: 00           nop
10da: 00           nop
10db: 00           nop
10dc: 00           nop
10dd: 00           nop
10de: 00           nop
10df: 00           nop
10e0: 00           nop
10e1: 3a 03 e8     ld   a,($E803)
10e4: fe 05        cp   $05
10e6: e1           pop  hl
10e7: c0           ret  nz
10e8: 34           inc  (hl)
10e9: c3 ef 13     jp   $13EF
10ec: 3a 12 c2     ld   a,($C212)
10ef: 07           rlca
10f0: d8           ret  c
10f1: 21 42 c0     ld   hl,$C042
10f4: cb 46        bit  0,(hl)
10f6: 28 b9        jr   z,$10B1
10f8: 3a 15 c2     ld   a,($C215)
10fb: 0f           rrca
10fc: da a5 11     jp   c,$11A5
10ff: 2a cd c4     ld   hl,($C4CD)
1102: 7c           ld   a,h
1103: b5           or   l
1104: c8           ret  z
1105: 11 16 c2     ld   de,$C216
1108: 1a           ld   a,(de)
1109: 85           add  a,l
110a: 27           daa
110b: 12           ld   (de),a
110c: 13           inc  de
110d: 1a           ld   a,(de)
110e: 8c           adc  a,h
110f: 27           daa
1110: 12           ld   (de),a
1111: 13           inc  de
1112: 1a           ld   a,(de)
1113: ce 00        adc  a,$00
1115: 27           daa
1116: 12           ld   (de),a
1117: 21 00 00     ld   hl,$0000
111a: 22 cd c4     ld   ($C4CD),hl
111d: dc 45 14     call c,$1445
1120: cd 7d 11     call $117D
1123: 3a 14 c2     ld   a,($C214)
1126: e6 40        and  $40
1128: 2a f0 c1     ld   hl,($C1F0)
112b: 11 84 f0     ld   de,$F084
112e: 28 03        jr   z,$1133
1130: 11 9a f0     ld   de,$F09A
1133: 19           add  hl,de
1134: eb           ex   de,hl
1135: 21 18 c2     ld   hl,$C218
1138: cd 5b 11     call $115B
113b: 21 18 c2     ld   hl,$C218
113e: 11 d4 c0     ld   de,$C0D4
1141: cd 56 14     call $1456
1144: d0           ret  nc
1145: 21 16 c2     ld   hl,$C216
1148: 11 d2 c0     ld   de,$C0D2
114b: ed a0        ldi
114d: ed a0        ldi
114f: ed a0        ldi
1151: 2b           dec  hl
1152: eb           ex   de,hl
1153: 2a f0 c1     ld   hl,($C1F0)
1156: 01 8f f0     ld   bc,$F08F
1159: 09           add  hl,bc
115a: eb           ex   de,hl
115b: af           xor  a
115c: cd 62 11     call $1162
115f: cd 62 11     call $1162
1162: 06 02        ld   b,$02
1164: ed 6f        rld  (hl)
1166: 38 0d        jr   c,$1175
1168: 28 04        jr   z,$116E
116a: 37           scf
116b: c3 75 11     jp   $1175
116e: eb           ex   de,hl
116f: 36 2d        ld   (hl),$2D
1171: eb           ex   de,hl
1172: c3 76 11     jp   $1176
1175: 12           ld   (de),a
1176: 13           inc  de
1177: 10 eb        djnz $1164
1179: ed 6f        rld  (hl)
117b: 2b           dec  hl
117c: c9           ret
117d: 21 1a c2     ld   hl,$C21A
1180: 7e           ld   a,(hl)
1181: 3c           inc  a
1182: c8           ret  z
1183: 11 18 c2     ld   de,$C218
1186: 06 02        ld   b,$02
1188: cd 58 14     call $1458
118b: d8           ret  c
118c: 21 1a c2     ld   hl,$C21A
118f: 36 ff        ld   (hl),$FF
1191: 21 1b c2     ld   hl,$C21B
1194: 34           inc  (hl)
1195: cd b4 04     call $04B4
1198: 3e 03        ld   a,$03
119a: c3 a3 07     jp   $07A3
119d: 50           ld   d,b
119e: 00           nop
119f: 00           nop
11a0: 01 50 01     ld   bc,$0150
11a3: 00           nop
11a4: 02           ld   (bc),a
11a5: 0f           rrca
11a6: da f5 0e     jp   c,$0EF5
11a9: dd 21 3d c2  ld   ix,$C23D
11ad: cb 7e        bit  7,(hl)
11af: 20 5c        jr   nz,$120D
11b1: cb fe        set  7,(hl)
11b3: cd b3 05     call $05B3
11b6: cd 89 13     call $1389
11b9: f5           push af
11ba: 3e 16        ld   a,$16
11bc: cd 07 06     call $0607
11bf: cd f7 07     call $07F7
11c2: cd 67 14     call $1467
11c5: 3e f0        ld   a,$F0
11c7: 06 1c        ld   b,$1C
11c9: cd 10 07     call $0710
11cc: 21 5c 0d     ld   hl,$0D5C
11cf: 22 22 c1     ld   ($C122),hl
11d2: 3e 0a        ld   a,$0A
11d4: 32 1e c1     ld   ($C11E),a
11d7: 21 c6 14     ld   hl,$14C6
11da: 11 3b c1     ld   de,$C13B
11dd: 01 07 00     ld   bc,$0007
11e0: ed b0        ldir
11e2: 21 1d f2     ld   hl,$F21D
11e5: cd 6a 14     call $146A
11e8: ed 5b f0 c1  ld   de,($C1F0)
11ec: 19           add  hl,de
11ed: 22 39 c1     ld   ($C139),hl
11f0: 21 38 c1     ld   hl,$C138
11f3: 34           inc  (hl)
11f4: 3a 03 c8     ld   a,($C803)
11f7: 32 43 c0     ld   ($C043),a
11fa: 3e fe        ld   a,$FE
11fc: cd a3 07     call $07A3
11ff: 3e 23        ld   a,$23
1201: cd a3 07     call $07A3
1204: 3e 01        ld   a,$01
1206: cd a3 04     call $04A3
1209: f1           pop  af
120a: c3 64 13     jp   $1364
120d: cb 76        bit  6,(hl)
120f: c2 24 13     jp   nz,$1324
1212: 3a 03 c8     ld   a,($C803)
1215: b7           or   a
1216: 28 1a        jr   z,$1232
1218: 23           inc  hl
1219: be           cp   (hl)
121a: 28 0d        jr   z,$1229
121c: 3e a6        ld   a,$A6
121e: cd a3 07     call $07A3
1221: 3e 28        ld   a,$28
1223: cd a3 07     call $07A3
1226: c3 f0 12     jp   $12F0
1229: 3a 0b c8     ld   a,($C80B)
122c: e6 30        and  $30
122e: c2 f0 12     jp   nz,$12F0
1231: 2b           dec  hl
1232: cb 6e        bit  5,(hl)
1234: c2 f0 12     jp   nz,$12F0
1237: 3a ca c0     ld   a,($C0CA)
123a: f5           push af
123b: 4f           ld   c,a
123c: e6 03        and  $03
123e: 20 0d        jr   nz,$124D
1240: 79           ld   a,c
1241: e6 04        and  $04
1243: 20 05        jr   nz,$124A
1245: cd 4a 03     call $034A
1248: 18 03        jr   $124D
124a: cd 1a 04     call $041A
124d: cd 8b 14     call $148B
1250: f1           pop  af
1251: 4f           ld   c,a
1252: e6 07        and  $07
1254: 20 13        jr   nz,$1269
1256: 3a 1d c1     ld   a,($C11D)
1259: cb 59        bit  3,c
125b: 20 07        jr   nz,$1264
125d: c6 36        add  a,$36
125f: cd 07 06     call $0607
1262: 18 05        jr   $1269
1264: c6 2c        add  a,$2C
1266: cd 07 06     call $0607
1269: cd 01 05     call $0501
126c: 21 20 c1     ld   hl,$C120
126f: 4e           ld   c,(hl)
1270: 77           ld   (hl),a
1271: 47           ld   b,a
1272: 23           inc  hl
1273: e6 0a        and  $0A
1275: 28 2c        jr   z,$12A3
1277: 3e 0c        ld   a,$0C
1279: 96           sub  (hl)
127a: 28 03        jr   z,$127F
127c: 34           inc  (hl)
127d: 18 29        jr   $12A8
127f: 77           ld   (hl),a
1280: 21 1e c1     ld   hl,$C11E
1283: cb 58        bit  3,b
1285: 20 0b        jr   nz,$1292
1287: 34           inc  (hl)
1288: 7e           ld   a,(hl)
1289: fe 2e        cp   $2E
128b: 20 0e        jr   nz,$129B
128d: 3e 0a        ld   a,$0A
128f: 77           ld   (hl),a
1290: 18 09        jr   $129B
1292: 35           dec  (hl)
1293: 7e           ld   a,(hl)
1294: fe 09        cp   $09
1296: 20 03        jr   nz,$129B
1298: 3e 2d        ld   a,$2D
129a: 77           ld   (hl),a
129b: 08           ex   af,af'
129c: cd 78 14     call $1478
129f: 08           ex   af,af'
12a0: 77           ld   (hl),a
12a1: 18 05        jr   $12A8
12a3: 3e 0c        ld   a,$0C
12a5: 32 21 c1     ld   ($C121),a
12a8: 78           ld   a,b
12a9: e6 30        and  $30
12ab: c8           ret  z
12ac: 79           ld   a,c
12ad: e6 30        and  $30
12af: c0           ret  nz
12b0: 21 1e c1     ld   hl,$C11E
12b3: 7e           ld   a,(hl)
12b4: 23           inc  hl
12b5: fe 2c        cp   $2C
12b7: 28 37        jr   z,$12F0
12b9: fe 2b        cp   $2B
12bb: 7e           ld   a,(hl)
12bc: 20 0f        jr   nz,$12CD
12be: b7           or   a
12bf: c8           ret  z
12c0: cd 83 14     call $1483
12c3: 35           dec  (hl)
12c4: 3a 24 c1     ld   a,($C124)
12c7: 2b           dec  hl
12c8: 77           ld   (hl),a
12c9: 06 fc        ld   b,$FC
12cb: 18 1b        jr   $12E8
12cd: fe 02        cp   $02
12cf: 08           ex   af,af'
12d0: e5           push hl
12d1: 3e 25        ld   a,$25
12d3: cd a3 07     call $07A3
12d6: e1           pop  hl
12d7: 08           ex   af,af'
12d8: 28 16        jr   z,$12F0
12da: 34           inc  (hl)
12db: 2b           dec  hl
12dc: 7e           ld   a,(hl)
12dd: 32 24 c1     ld   ($C124),a
12e0: 08           ex   af,af'
12e1: cd 78 14     call $1478
12e4: 08           ex   af,af'
12e5: 77           ld   (hl),a
12e6: 06 04        ld   b,$04
12e8: dd 7e 02     ld   a,(ix+$02)
12eb: 80           add  a,b
12ec: dd 77 02     ld   (ix+$02),a
12ef: c9           ret
12f0: af           xor  a
12f1: 32 38 c1     ld   ($C138),a
12f4: 32 23 c1     ld   ($C123),a
12f7: 3a 1d c1     ld   a,($C11D)
12fa: f5           push af
12fb: c6 36        add  a,$36
12fd: cd 07 06     call $0607
1300: f1           pop  af
1301: 4f           ld   c,a
1302: 87           add  a,a
1303: 81           add  a,c
1304: 4f           ld   c,a
1305: 06 00        ld   b,$00
1307: 21 f3 c0     ld   hl,$C0F3
130a: 09           add  hl,bc
130b: 11 3b c1     ld   de,$C13B
130e: 06 03        ld   b,$03
1310: 1a           ld   a,(de)
1311: fe 2b        cp   $2B
1313: 38 02        jr   c,$1317
1315: 3e 2d        ld   a,$2D
1317: 77           ld   (hl),a
1318: 13           inc  de
1319: 23           inc  hl
131a: 10 f4        djnz $1310
131c: cd 48 04     call $0448
131f: 21 42 c0     ld   hl,$C042
1322: cb f6        set  6,(hl)
1324: 21 23 c1     ld   hl,$C123
1327: 7e           ld   a,(hl)
1328: 34           inc  (hl)
1329: fe 30        cp   $30
132b: 30 16        jr   nc,$1343
132d: 4f           ld   c,a
132e: e6 03        and  $03
1330: c0           ret  nz
1331: cb 51        bit  2,c
1333: 3e 74        ld   a,$74
1335: 28 02        jr   z,$1339
1337: 3e f0        ld   a,$F0
1339: f5           push af
133a: cd 67 14     call $1467
133d: f1           pop  af
133e: 06 1c        ld   b,$1C
1340: c3 10 07     jp   $0710
1343: 3e 60        ld   a,$60
1345: cd a3 04     call $04A3
1348: 21 1d c1     ld   hl,$C11D
134b: af           xor  a
134c: 06 08        ld   b,$08
134e: 77           ld   (hl),a
134f: 23           inc  hl
1350: 10 fc        djnz $134E
1352: cd 48 04     call $0448
1355: 3e 01        ld   a,$01
1357: 32 42 c0     ld   ($C042),a
135a: 21 15 c2     ld   hl,$C215
135d: cb ce        set  1,(hl)
135f: 3e fe        ld   a,$FE
1361: c3 a3 07     jp   $07A3
1364: 07           rlca
1365: 07           rlca
1366: 07           rlca
1367: 47           ld   b,a
1368: 3a f2 c1     ld   a,($C1F2)
136b: 80           add  a,b
136c: dd 77 05     ld   (ix+$05),a
136f: dd 36 04 80  ld   (ix+$04),$80
1373: 3e e5        ld   a,$E5
1375: b7           or   a
1376: 1f           rra
1377: dd 77 02     ld   (ix+$02),a
137a: dd cb 01 1e  rr   (ix+$01)
137e: dd 36 00 07  ld   (ix+$00),$07
1382: dd 36 03 0e  ld   (ix+$03),$0E
1386: c3 4a 03     jp   $034A
1389: 21 18 c2     ld   hl,$C218
138c: 11 f2 c0     ld   de,$C0F2
138f: 0e 0a        ld   c,$0A
1391: e5           push hl
1392: d5           push de
1393: cd 56 14     call $1456
1396: d1           pop  de
1397: e1           pop  hl
1398: 30 06        jr   nc,$13A0
139a: 1b           dec  de
139b: 1b           dec  de
139c: 1b           dec  de
139d: 0d           dec  c
139e: 20 f1        jr   nz,$1391
13a0: 79           ld   a,c
13a1: 32 1d c1     ld   ($C11D),a
13a4: 3e 0a        ld   a,$0A
13a6: 91           sub  c
13a7: c8           ret  z
13a8: 3d           dec  a
13a9: 4f           ld   c,a
13aa: 87           add  a,a
13ab: 06 00        ld   b,$00
13ad: 11 f2 c0     ld   de,$C0F2
13b0: f5           push af
13b1: 28 07        jr   z,$13BA
13b3: 81           add  a,c
13b4: 4f           ld   c,a
13b5: 21 ef c0     ld   hl,$C0EF
13b8: ed b8        lddr
13ba: 0e 03        ld   c,$03
13bc: 21 18 c2     ld   hl,$C218
13bf: ed b8        lddr
13c1: 11 10 c1     ld   de,$C110
13c4: f1           pop  af
13c5: f5           push af
13c6: 28 09        jr   z,$13D1
13c8: 4f           ld   c,a
13c9: 0f           rrca
13ca: 81           add  a,c
13cb: 4f           ld   c,a
13cc: 21 0d c1     ld   hl,$C10D
13cf: ed b8        lddr
13d1: 3e 2d        ld   a,$2D
13d3: 12           ld   (de),a
13d4: 1b           dec  de
13d5: 12           ld   (de),a
13d6: 1b           dec  de
13d7: eb           ex   de,hl
13d8: 36 0a        ld   (hl),$0A
13da: 11 1a c1     ld   de,$C11A
13dd: f1           pop  af
13de: 0f           rrca
13df: 28 06        jr   z,$13E7
13e1: 4f           ld   c,a
13e2: 21 19 c1     ld   hl,$C119
13e5: ed b8        lddr
13e7: f5           push af
13e8: 3a 1d c2     ld   a,($C21D)
13eb: 12           ld   (de),a
13ec: f1           pop  af
13ed: 37           scf
13ee: c9           ret
13ef: 3a 0a c8     ld   a,($C80A)
13f2: 21 9d 11     ld   hl,$119D
13f5: e6 30        and  $30
13f7: 1f           rra
13f8: 1f           rra
13f9: 1f           rra
13fa: 5f           ld   e,a
13fb: 16 00        ld   d,$00
13fd: 19           add  hl,de
13fe: 7e           ld   a,(hl)
13ff: 23           inc  hl
1400: 66           ld   h,(hl)
1401: 6f           ld   l,a
1402: 22 19 c2     ld   ($C219),hl
1405: 22 26 c2     ld   ($C226),hl
1408: cd 51 14     call $1451
140b: cd ef 04     call $04EF
140e: cd 51 14     call $1451
1411: cd ef 04     call $04EF
1414: 21 1d c1     ld   hl,$C11D
1417: 06 08        ld   b,$08
1419: cd 61 14     call $1461
141c: 21 00 00     ld   hl,$0000
141f: 22 cd c4     ld   ($C4CD),hl
1422: 3e 01        ld   a,$01
1424: cd 07 06     call $0607
1427: 3e 03        ld   a,$03
1429: cd 07 06     call $0607
142c: 3e 05        ld   a,$05
142e: cd 07 06     call $0607
1431: 3e 09        ld   a,$09
1433: cd 07 06     call $0607
1436: 3a 14 c2     ld   a,($C214)
1439: 07           rlca
143a: d0           ret  nc
143b: 3e 04        ld   a,$04
143d: cd 07 06     call $0607
1440: 3e 06        ld   a,$06
1442: c3 07 06     jp   $0607
1445: 06 03        ld   b,$03
1447: 3e 99        ld   a,$99
1449: 21 16 c2     ld   hl,$C216
144c: 77           ld   (hl),a
144d: 23           inc  hl
144e: 10 fc        djnz $144C
1450: c9           ret
1451: 06 03        ld   b,$03
1453: af           xor  a
1454: 18 f3        jr   $1449
1456: 06 03        ld   b,$03
1458: b7           or   a
1459: 1a           ld   a,(de)
145a: be           cp   (hl)
145b: c0           ret  nz
145c: 1b           dec  de
145d: 2b           dec  hl
145e: 10 f9        djnz $1459
1460: c9           ret
1461: 36 00        ld   (hl),$00
1463: 23           inc  hl
1464: 10 fb        djnz $1461
1466: c9           ret
1467: 21 05 fa     ld   hl,$FA05
146a: 3a 1d c1     ld   a,($C11D)
146d: b7           or   a
146e: c8           ret  z
146f: 87           add  a,a
1470: 11 40 00     ld   de,$0040
1473: 19           add  hl,de
1474: 3d           dec  a
1475: 20 fc        jr   nz,$1473
1477: c9           ret
1478: 3a 1f c1     ld   a,($C11F)
147b: 5f           ld   e,a
147c: 16 00        ld   d,$00
147e: 21 3b c1     ld   hl,$C13B
1481: 19           add  hl,de
1482: c9           ret
1483: e5           push hl
1484: cd 78 14     call $1478
1487: 36 2d        ld   (hl),$2D
1489: e1           pop  hl
148a: c9           ret
148b: 2a 22 c1     ld   hl,($C122)
148e: 2b           dec  hl
148f: 22 22 c1     ld   ($C122),hl
1492: e5           push hl
1493: af           xor  a
1494: 4f           ld   c,a
1495: 11 39 00     ld   de,$0039
1498: 3c           inc  a
1499: ed 52        sbc  hl,de
149b: 30 fb        jr   nc,$1498
149d: 3f           ccf
149e: ed 5a        adc  hl,de
14a0: e1           pop  hl
14a1: c0           ret  nz
14a2: 3d           dec  a
14a3: 20 07        jr   nz,$14AC
14a5: eb           ex   de,hl
14a6: 21 42 c0     ld   hl,$C042
14a9: cb ee        set  5,(hl)
14ab: eb           ex   de,hl
14ac: d6 0a        sub  $0A
14ae: 0c           inc  c
14af: 30 fb        jr   nc,$14AC
14b1: c6 22        add  a,$22
14b3: 0d           dec  c
14b4: 87           add  a,a
14b5: 21 3e c1     ld   hl,$C13E
14b8: 77           ld   (hl),a
14b9: 23           inc  hl
14ba: 3c           inc  a
14bb: 77           ld   (hl),a
14bc: 23           inc  hl
14bd: 79           ld   a,c
14be: 87           add  a,a
14bf: c6 30        add  a,$30
14c1: 77           ld   (hl),a
14c2: 23           inc  hl
14c3: 3c           inc  a
14c4: 77           ld   (hl),a
14c5: c9           ret
14c6: 0a           ld   a,(bc)
14c7: 2d           dec  l
14c8: 2d           dec  l
14c9: 30 31        jr   nc,$14FC
14cb: 3c           inc  a
14cc: 3d           dec  a
14cd: 21 42 c0     ld   hl,$C042
14d0: 34           inc  (hl)
14d1: 20 10        jr   nz,$14E3
14d3: 3e 01        ld   a,$01
14d5: 32 ca c0     ld   ($C0CA),a
14d8: 3e 02        ld   a,$02
14da: cd 5d 04     call $045D
14dd: 3a 41 c0     ld   a,($C041)
14e0: c3 8a 04     jp   $048A
14e3: 7e           ld   a,(hl)
14e4: fe 01        cp   $01
14e6: 28 11        jr   z,$14F9
14e8: e6 08        and  $08
14ea: 3e f2        ld   a,$F2
14ec: 28 02        jr   z,$14F0
14ee: 3e 76        ld   a,$76
14f0: 2a 43 c0     ld   hl,($C043)
14f3: 01 08 02     ld   bc,$0208
14f6: c3 9e 05     jp   $059E
14f9: 3e 09        ld   a,$09
14fb: 32 9c c2     ld   ($C29C),a
14fe: c6 0c        add  a,$0C
1500: 32 bc c2     ld   ($C2BC),a
1503: c6 0c        add  a,$0C
1505: 21 7b c4     ld   hl,$C47B
1508: 11 0f 00     ld   de,$000F
150b: 4f           ld   c,a
150c: 06 06        ld   b,$06
150e: af           xor  a
150f: 77           ld   (hl),a
1510: 23           inc  hl
1511: 71           ld   (hl),c
1512: 19           add  hl,de
1513: c6 18        add  a,$18
1515: 0c           inc  c
1516: 10 f7        djnz $150F
1518: 79           ld   a,c
1519: dd 21 ed c3  ld   ix,$C3ED
151d: 1c           inc  e
151e: 06 08        ld   b,$08
1520: dd 72 06     ld   (ix+$06),d
1523: dd 77 0f     ld   (ix+$0f),a
1526: c6 02        add  a,$02
1528: dd 19        add  ix,de
152a: 10 f4        djnz $1520
152c: dd 21 cd c2  ld   ix,$C2CD
1530: 1e 20        ld   e,$20
1532: 06 09        ld   b,$09
1534: dd 72 06     ld   (ix+$06),d
1537: dd 77 0f     ld   (ix+$0f),a
153a: c6 0c        add  a,$0C
153c: dd 19        add  ix,de
153e: 10 f4        djnz $1534
1540: c6 0c        add  a,$0C
1542: 32 7c c2     ld   ($C27C),a
1545: 3c           inc  a
1546: 32 4c c2     ld   ($C24C),a
1549: c6 10        add  a,$10
154b: 32 8c c2     ld   ($C28C),a
154e: 3a 12 c2     ld   a,($C212)
1551: 07           rlca
1552: 30 26        jr   nc,$157A
1554: 21 df c1     ld   hl,$C1DF
1557: 34           inc  (hl)
1558: 7e           ld   a,(hl)
1559: e6 03        and  $03
155b: 32 20 c2     ld   ($C220),a
155e: 5f           ld   e,a
155f: 16 00        ld   d,$00
1561: 21 59 16     ld   hl,$1659
1564: 19           add  hl,de
1565: 7e           ld   a,(hl)
1566: 32 1d c2     ld   ($C21D),a
1569: cb 03        rlc  e
156b: 21 5d 16     ld   hl,$165D
156e: 19           add  hl,de
156f: 5e           ld   e,(hl)
1570: 23           inc  hl
1571: 56           ld   d,(hl)
1572: ed 53 cc c0  ld   ($C0CC),de
1576: af           xor  a
1577: 32 ce c0     ld   ($C0CE),a
157a: 3a 20 c2     ld   a,($C220)
157d: 07           rlca
157e: 5f           ld   e,a
157f: 16 00        ld   d,$00
1581: 21 4d 16     ld   hl,$164D
1584: 19           add  hl,de
1585: 5e           ld   e,(hl)
1586: 23           inc  hl
1587: 56           ld   d,(hl)
1588: eb           ex   de,hl
1589: 22 43 c0     ld   ($C043),hl
158c: 21 85 f3     ld   hl,$F385
158f: ed 5b f0 c1  ld   de,($C1F0)
1593: 19           add  hl,de
1594: 11 00 f2     ld   de,$F200
1597: 01 08 02     ld   bc,$0208
159a: cd 31 07     call $0731
159d: 21 84 d1     ld   hl,$D184
15a0: 11 40 ce     ld   de,$CE40
15a3: 01 08 08     ld   bc,$0808
15a6: cd 31 07     call $0731
15a9: 21 10 f3     ld   hl,$F310
15ac: ed 5b f0 c1  ld   de,($C1F0)
15b0: 19           add  hl,de
15b1: 11 10 f2     ld   de,$F210
15b4: 01 08 02     ld   bc,$0208
15b7: cd 31 07     call $0731
15ba: 21 0f d1     ld   hl,$D10F
15bd: 11 00 9e     ld   de,$9E00
15c0: 01 08 08     ld   bc,$0808
15c3: cd 31 07     call $0731
15c6: 21 da f3     ld   hl,$F3DA
15c9: ed 5b f0 c1  ld   de,($C1F0)
15cd: 19           add  hl,de
15ce: 11 20 f2     ld   de,$F220
15d1: 01 08 02     ld   bc,$0208
15d4: cd 31 07     call $0731
15d7: 21 da d1     ld   hl,$D1DA
15da: 11 80 9e     ld   de,$9E80
15dd: 01 08 08     ld   bc,$0808
15e0: cd 31 07     call $0731
15e3: 21 83 f6     ld   hl,$F683
15e6: ed 5b f0 c1  ld   de,($C1F0)
15ea: 19           add  hl,de
15eb: 11 30 f2     ld   de,$F230
15ee: 01 08 02     ld   bc,$0208
15f1: cd 31 07     call $0731
15f4: 21 83 d4     ld   hl,$D483
15f7: 11 c0 de     ld   de,$DEC0
15fa: 01 08 08     ld   bc,$0808
15fd: cd 31 07     call $0731
1600: 21 0f f6     ld   hl,$F60F
1603: ed 5b f0 c1  ld   de,($C1F0)
1607: 19           add  hl,de
1608: 11 40 f2     ld   de,$F240
160b: 01 08 02     ld   bc,$0208
160e: cd 31 07     call $0731
1611: 21 0e d4     ld   hl,$D40E
1614: 11 00 ef     ld   de,$EF00
1617: 01 08 08     ld   bc,$0808
161a: cd 31 07     call $0731
161d: 21 d9 f6     ld   hl,$F6D9
1620: ed 5b f0 c1  ld   de,($C1F0)
1624: 19           add  hl,de
1625: 11 50 f2     ld   de,$F250
1628: 01 08 02     ld   bc,$0208
162b: cd 31 07     call $0731
162e: 21 d9 d4     ld   hl,$D4D9
1631: 11 40 6f     ld   de,$6F40
1634: 01 08 08     ld   bc,$0808
1637: cd 31 07     call $0731
163a: 3e fe        ld   a,$FE
163c: cd a3 07     call $07A3
163f: 3a 22 c2     ld   a,($C222)
1642: b7           or   a
1643: 3e 21        ld   a,$21
1645: ca a3 07     jp   z,$07A3
1648: 3e 01        ld   a,$01
164a: c3 a3 07     jp   $07A3
164d: 85           add  a,l
164e: fb           ei
164f: 10 fb        djnz $164C
1651: da fb 83     jp   c,$83FB
1654: fe 0f        cp   $0F
1656: fe d9        cp   $D9
1658: fe 03        cp   $03
165a: 0c           inc  c
165b: 14           inc  d
165c: 1f           rra
165d: 64           ld   h,h
165e: 16 ac        ld   d,$AC
1660: 16 34        ld   d,$34
1662: 17           rla
1663: 5a           ld   e,d
1664: 17           rla
1665: 80           add  a,b
1666: 00           nop
1667: 20 03        jr   nz,$166C
1669: 40           ld   b,b
166a: 20 20        jr   nz,$168C
166c: 09           add  hl,bc
166d: 18 02        jr   $1671
166f: 30 10        jr   nc,$1681
1671: 30 04        jr   nc,$1677
1673: 30 24        jr   nc,$1699
1675: 20 02        jr   nz,$1679
1677: 30 00        jr   nc,$1679
1679: 10 10        djnz $168B
167b: 50           ld   d,b
167c: 20 40        jr   nz,$16BE
167e: 08           ex   af,af'
167f: 0c           inc  c
1680: 12           ld   (de),a
1681: 08           ex   af,af'
1682: 02           ld   (bc),a
1683: 0c           inc  c
1684: 12           ld   (de),a
1685: 10 02        djnz $1689
1687: 20 03        jr   nz,$168C
1689: 01 00 20     ld   bc,$2000
168c: 03           inc  bc
168d: 50           ld   d,b
168e: 00           nop
168f: 30 20        jr   nc,$16B1
1691: 10 02        djnz $1695
1693: 30 00        jr   nc,$1695
1695: 20 09        jr   nz,$16A0
1697: 18 02        jr   $169B
1699: 30 04        jr   nc,$169F
169b: 30 14        jr   nc,$16B1
169d: 30 24        jr   nc,$16C3
169f: 01 00 20     ld   bc,$2000
16a2: 23           inc  hl
16a3: 60           ld   h,b
16a4: 00           nop
16a5: 30 10        jr   nc,$16B7
16a7: 40           ld   b,b
16a8: 00           nop
16a9: 20 03        jr   nz,$16AE
16ab: ff           rst  $38
16ac: 00           nop
16ad: 90           sub  b
16ae: 00           nop
16af: 20 03        jr   nz,$16B4
16b1: 10 08        djnz $16BB
16b3: 20 04        jr   nz,$16B9
16b5: 30 24        jr   nc,$16DB
16b7: 20 08        jr   nz,$16C1
16b9: 20 00        jr   nz,$16BB
16bb: 08           ex   af,af'
16bc: 02           ld   (bc),a
16bd: 20 03        jr   nz,$16C2
16bf: 04           inc  b
16c0: 08           ex   af,af'
16c1: 20 10        jr   nz,$16D3
16c3: 10 20        djnz $16E5
16c5: 02           ld   (bc),a
16c6: 04           inc  b
16c7: 20 24        jr   nz,$16ED
16c9: 30 02        jr   nc,$16CD
16cb: 20 20        jr   nz,$16ED
16cd: 20 09        jr   nz,$16D8
16cf: 08           ex   af,af'
16d0: 04           inc  b
16d1: 80           add  a,b
16d2: 14           inc  d
16d3: 20 02        jr   nz,$16D7
16d5: 08           ex   af,af'
16d6: 04           inc  b
16d7: 10 14        djnz $16ED
16d9: 08           ex   af,af'
16da: 04           inc  b
16db: 20 14        jr   nz,$16F1
16dd: 10 02        djnz $16E1
16df: 10 20        djnz $1701
16e1: 02           ld   (bc),a
16e2: 00           nop
16e3: 0c           inc  c
16e4: 20 20        jr   nz,$1706
16e6: 04           inc  b
16e7: 06 02        ld   b,$02
16e9: 1c           inc  e
16ea: 18 20        jr   $170C
16ec: 01 50 20     ld   bc,$2050
16ef: 20 03        jr   nz,$16F4
16f1: 08           ex   af,af'
16f2: 02           ld   (bc),a
16f3: 10 24        djnz $1719
16f5: 10 00        djnz $16F7
16f7: 10 20        djnz $1719
16f9: 10 08        djnz $1703
16fb: 10 20        djnz $171D
16fd: 20 03        jr   nz,$1702
16ff: 20 00        jr   nz,$1701
1701: 20 09        jr   nz,$170C
1703: 18 02        jr   $1707
1705: 10 20        djnz $1727
1707: 02           ld   (bc),a
1708: 08           ex   af,af'
1709: 10 20        djnz $172B
170b: 08           ex   af,af'
170c: 02           ld   (bc),a
170d: 18 08        jr   $1717
170f: 80           add  a,b
1710: 00           nop
1711: 20 03        jr   nz,$1716
1713: 0c           inc  c
1714: 00           nop
1715: 20 03        jr   nz,$171A
1717: 20 12        jr   nz,$172B
1719: 40           ld   b,b
171a: 20 20        jr   nz,$173C
171c: 08           ex   af,af'
171d: 20 03        jr   nz,$1722
171f: 10 02        djnz $1723
1721: 20 03        jr   nz,$1726
1723: ff           rst  $38
1724: 00           nop
1725: 30 18        jr   nc,$173F
1727: 80           add  a,b
1728: 20 28        jr   nz,$1752
172a: 12           ld   (de),a
172b: 10 20        djnz $174D
172d: 18 18        jr   $1747
172f: 20 20        jr   nz,$1751
1731: 20 03        jr   nz,$1736
1733: ff           rst  $38
1734: 00           nop
1735: 80           add  a,b
1736: 00           nop
1737: 10 20        djnz $1759
1739: 08           ex   af,af'
173a: 04           inc  b
173b: 10 24        djnz $1761
173d: 04           inc  b
173e: 00           nop
173f: 20 03        jr   nz,$1744
1741: 18 08        jr   $174B
1743: 20 03        jr   nz,$1748
1745: 30 00        jr   nc,$1747
1747: 20 03        jr   nz,$174C
1749: 08           ex   af,af'
174a: 02           ld   (bc),a
174b: 10 20        djnz $176D
174d: 08           ex   af,af'
174e: 04           inc  b
174f: 20 24        jr   nz,$1775
1751: 60           ld   h,b
1752: 00           nop
1753: 30 08        jr   nc,$175D
1755: 10 00        djnz $1757
1757: 40           ld   b,b
1758: 04           inc  b
1759: ff           rst  $38
175a: 00           nop
175b: f0           ret  p
175c: 00           nop
175d: 10 02        djnz $1761
175f: 24           inc  h
1760: 20 20        jr   nz,$1782
1762: 09           add  hl,bc
1763: 10 02        djnz $1767
1765: 30 04        jr   nc,$176B
1767: 30 24        jr   nc,$178D
1769: 10 04        djnz $176F
176b: 30 10        jr   nc,$177D
176d: 20 08        jr   nz,$1777
176f: 50           ld   d,b
1770: 04           inc  b
1771: 20 02        jr   nz,$1775
1773: 20 03        jr   nz,$1778
1775: 10 04        djnz $177B
1777: 10 24        djnz $179D
1779: 18 08        jr   $1783
177b: 30 00        jr   nc,$177D
177d: 10 02        djnz $1781
177f: 20 04        jr   nz,$1785
1781: 04           inc  b
1782: 02           ld   (bc),a
1783: 20 14        jr   nz,$1799
1785: 04           inc  b
1786: 00           nop
1787: 10 22        djnz $17AB
1789: 10 04        djnz $178F
178b: 10 24        djnz $17B1
178d: 02           ld   (bc),a
178e: 00           nop
178f: 18 08        jr   $1799
1791: 20 03        jr   nz,$1796
1793: 20 04        jr   nz,$1799
1795: 02           ld   (bc),a
1796: 00           nop
1797: 20 01        jr   nz,$179A
1799: 08           ex   af,af'
179a: 00           nop
179b: 10 10        djnz $17AD
179d: 08           ex   af,af'
179e: 02           ld   (bc),a
179f: 10 20        djnz $17C1
17a1: 20 04        jr   nz,$17A7
17a3: 04           inc  b
17a4: 00           nop
17a5: 10 20        djnz $17C7
17a7: 20 09        jr   nz,$17B2
17a9: 20 12        jr   nz,$17BD
17ab: 20 00        jr   nz,$17AD
17ad: 20 02        jr   nz,$17B1
17af: 10 10        djnz $17C1
17b1: ff           rst  $38
17b2: 00           nop
17b3: 21 42 c0     ld   hl,$C042
17b6: cb 46        bit  0,(hl)
17b8: 20 1c        jr   nz,$17D6
17ba: 34           inc  (hl)
17bb: cd 6b 5d     call $5D6B
17be: da 2a 62     jp   c,$622A
17c1: 3a 43 c0     ld   a,($C043)
17c4: dd 77 1f     ld   (ix+$1f),a
17c7: 3a 44 c0     ld   a,($C044)
17ca: dd 77 1e     ld   (ix+$1e),a
17cd: dd 22 43 c0  ld   ($C043),ix
17d1: 21 90 02     ld   hl,$0290
17d4: 18 03        jr   $17D9
17d6: 21 b2 02     ld   hl,$02B2
17d9: dd 2a 43 c0  ld   ix,($C043)
17dd: dd 4e 1f     ld   c,(ix+$1f)
17e0: cb 21        sla  c
17e2: 06 00        ld   b,$00
17e4: 09           add  hl,bc
17e5: 7e           ld   a,(hl)
17e6: 23           inc  hl
17e7: 66           ld   h,(hl)
17e8: 6f           ld   l,a
17e9: e9           jp   (hl)
17ea: b7           or   a
17eb: 20 33        jr   nz,$1820
17ed: 3c           inc  a
17ee: 32 42 c0     ld   ($C042),a
17f1: 3a 1d c2     ld   a,($C21D)
17f4: 5f           ld   e,a
17f5: 16 00        ld   d,$00
17f7: 21 00 95     ld   hl,$9500
17fa: 19           add  hl,de
17fb: 66           ld   h,(hl)
17fc: 6a           ld   l,d
17fd: cb 3c        srl  h
17ff: cb 1d        rr   l
1801: cb 3c        srl  h
1803: cb 1d        rr   l
1805: 01 00 80     ld   bc,$8000
1808: 09           add  hl,bc
1809: 22 43 c0     ld   ($C043),hl
180c: 21 3d 1a     ld   hl,$1A3D
180f: 22 33 c1     ld   ($C133),hl
1812: 22 35 c1     ld   ($C135),hl
1815: 3e 08        ld   a,$08
1817: 32 33 c2     ld   ($C233),a
181a: cd a6 06     call $06A6
181d: c3 f6 05     jp   $05F6
1820: 2a 43 c0     ld   hl,($C043)
1823: cd e6 18     call $18E6
1826: 2a 29 c1     ld   hl,($C129)
1829: 11 08 00     ld   de,$0008
182c: 19           add  hl,de
182d: 22 29 c1     ld   ($C129),hl
1830: cb 0c        rrc  h
1832: d8           ret  c
1833: 7d           ld   a,l
1834: b7           or   a
1835: c0           ret  nz
1836: 3e 02        ld   a,$02
1838: 32 42 c0     ld   ($C042),a
183b: 01 34 09     ld   bc,$0934
183e: c5           push bc
183f: 79           ld   a,c
1840: 21 01 f0     ld   hl,$F001
1843: 01 23 1e     ld   bc,$1E23
1846: cd 9e 05     call $059E
1849: 3e 04        ld   a,$04
184b: cd a3 04     call $04A3
184e: c1           pop  bc
184f: 0c           inc  c
1850: 10 ec        djnz $183E
1852: cd df 06     call $06DF
1855: 3e 03        ld   a,$03
1857: cd 5d 04     call $045D
185a: 21 12 c2     ld   hl,$C212
185d: cb de        set  3,(hl)
185f: cb 7e        bit  7,(hl)
1861: c2 1a 07     jp   nz,$071A
1864: 36 04        ld   (hl),$04
1866: c9           ret
1867: 3a 42 c0     ld   a,($C042)
186a: fe 02        cp   $02
186c: da ea 17     jp   c,$17EA
186f: cd e8 5a     call $5AE8
1872: 3a 31 c2     ld   a,($C231)
1875: b7           or   a
1876: c0           ret  nz
1877: 3a c5 c0     ld   a,($C0C5)
187a: 2a c6 c0     ld   hl,($C0C6)
187d: 95           sub  l
187e: 86           add  a,(hl)
187f: 07           rlca
1880: 32 c5 c0     ld   ($C0C5),a
1883: 23           inc  hl
1884: 22 c6 c0     ld   ($C0C6),hl
1887: 11 00 40     ld   de,$4000
188a: 19           add  hl,de
188b: 30 20        jr   nc,$18AD
188d: 22 c6 c0     ld   ($C0C6),hl
1890: d3 09        out  ($09),a
1892: 21 fc bf     ld   hl,$BFFC
1895: 96           sub  (hl)
1896: d3 08        out  ($08),a
1898: 32 c5 c0     ld   ($C0C5),a
189b: 28 10        jr   z,$18AD
189d: 21 96 c0     ld   hl,$C096
18a0: 1e 32        ld   e,$32
18a2: 16 00        ld   d,$00
18a4: 19           add  hl,de
18a5: 3a 1d c2     ld   a,($C21D)
18a8: 83           add  a,e
18a9: 20 01        jr   nz,$18AC
18ab: 83           add  a,e
18ac: 77           ld   (hl),a
18ad: 3a 33 c2     ld   a,($C233)
18b0: b7           or   a
18b1: c8           ret  z
18b2: ed 5b 29 c1  ld   de,($C129)
18b6: 7b           ld   a,e
18b7: b7           or   a
18b8: 20 24        jr   nz,$18DE
18ba: cb 42        bit  0,d
18bc: 20 20        jr   nz,$18DE
18be: 21 1d c2     ld   hl,$C21D
18c1: 34           inc  (hl)
18c2: 20 02        jr   nz,$18C6
18c4: 36 c0        ld   (hl),$C0
18c6: 5e           ld   e,(hl)
18c7: 16 00        ld   d,$00
18c9: 21 00 95     ld   hl,$9500
18cc: 19           add  hl,de
18cd: 66           ld   h,(hl)
18ce: 6a           ld   l,d
18cf: cb 3c        srl  h
18d1: cb 1d        rr   l
18d3: cb 3c        srl  h
18d5: cb 1d        rr   l
18d7: 01 00 80     ld   bc,$8000
18da: 09           add  hl,bc
18db: c3 e6 18     jp   $18E6
18de: e6 07        and  $07
18e0: c2 33 1a     jp   nz,$1A33
18e3: 2a 43 c0     ld   hl,($C043)
18e6: 46           ld   b,(hl)
18e7: 23           inc  hl
18e8: 22 43 c0     ld   ($C043),hl
18eb: 3a 2a c1     ld   a,($C12A)
18ee: 0f           rrca
18ef: 3a 29 c1     ld   a,($C129)
18f2: 1f           rra
18f3: 0f           rrca
18f4: 0f           rrca
18f5: e6 3f        and  $3F
18f7: 5f           ld   e,a
18f8: 16 00        ld   d,$00
18fa: 21 00 d0     ld   hl,$D000
18fd: 19           add  hl,de
18fe: 22 2b c1     ld   ($C12B),hl
1901: c5           push bc
1902: db 00        in   a,($00)
1904: cb 4f        bit  1,a
1906: 28 fa        jr   z,$1902
1908: 3e 26        ld   a,$26
190a: cd 8d 10     call $108D
190d: 32 03 e8     ld   ($E803),a
1910: db 00        in   a,($00)
1912: cb 4f        bit  1,a
1914: 28 fa        jr   z,$1910
1916: f1           pop  af
1917: cd 8d 10     call $108D
191a: 32 03 e8     ld   ($E803),a
191d: db 00        in   a,($00)
191f: cb 57        bit  2,a
1921: 20 fa        jr   nz,$191D
1923: 00           nop
1924: 00           nop
1925: 00           nop
1926: 00           nop
1927: 00           nop
1928: 00           nop
1929: 00           nop
192a: 00           nop
192b: 3a 03 e8     ld   a,($E803)
192e: 6f           ld   l,a
192f: db 00        in   a,($00)
1931: cb 57        bit  2,a
1933: 20 fa        jr   nz,$192F
1935: 00           nop
1936: 00           nop
1937: 00           nop
1938: 00           nop
1939: 00           nop
193a: 00           nop
193b: 00           nop
193c: 00           nop
193d: 3a 03 e8     ld   a,($E803)
1940: 67           ld   h,a
1941: 11 1e c0     ld   de,$C01E
1944: 7e           ld   a,(hl)
1945: 23           inc  hl
1946: 06 1e        ld   b,$1E
1948: 12           ld   (de),a
1949: 13           inc  de
194a: 10 fc        djnz $1948
194c: 11 00 c0     ld   de,$C000
194f: 01 1e 00     ld   bc,$001E
1952: ed b0        ldir
1954: 3a 2a c1     ld   a,($C12A)
1957: 0f           rrca
1958: 38 2a        jr   c,$1984
195a: 3a 29 c1     ld   a,($C129)
195d: fe d8        cp   $D8
195f: 20 23        jr   nz,$1984
1961: 3a 1d c2     ld   a,($C21D)
1964: e6 3f        and  $3F
1966: 07           rlca
1967: 4f           ld   c,a
1968: 06 00        ld   b,$00
196a: 21 40 95     ld   hl,$9540
196d: 09           add  hl,bc
196e: 5e           ld   e,(hl)
196f: 23           inc  hl
1970: 56           ld   d,(hl)
1971: ed 53 33 c1  ld   ($C133),de
1975: d3 09        out  ($09),a
1977: 21 00 80     ld   hl,$8000
197a: 09           add  hl,bc
197b: 5e           ld   e,(hl)
197c: 23           inc  hl
197d: 56           ld   d,(hl)
197e: ed 53 35 c1  ld   ($C135),de
1982: d3 08        out  ($08),a
1984: 3a 2a c1     ld   a,($C12A)
1987: 0f           rrca
1988: 3a 29 c1     ld   a,($C129)
198b: 1f           rra
198c: 0f           rrca
198d: 0f           rrca
198e: c6 25        add  a,$25
1990: e6 3f        and  $3F
1992: 2a 33 c1     ld   hl,($C133)
1995: be           cp   (hl)
1996: 20 20        jr   nz,$19B8
1998: f5           push af
1999: 23           inc  hl
199a: 7e           ld   a,(hl)
199b: 23           inc  hl
199c: 01 00 00     ld   bc,$0000
199f: cb 7f        bit  7,a
19a1: 28 06        jr   z,$19A9
19a3: e6 7f        and  $7F
19a5: 4e           ld   c,(hl)
19a6: 23           inc  hl
19a7: 46           ld   b,(hl)
19a8: 23           inc  hl
19a9: 22 33 c1     ld   ($C133),hl
19ac: 21 33 c2     ld   hl,$C233
19af: cb 5e        bit  3,(hl)
19b1: cc 60 04     call z,$0460
19b4: f1           pop  af
19b5: c3 92 19     jp   $1992
19b8: d3 09        out  ($09),a
19ba: 2a 35 c1     ld   hl,($C135)
19bd: be           cp   (hl)
19be: 20 6b        jr   nz,$1A2B
19c0: 23           inc  hl
19c1: 5e           ld   e,(hl)
19c2: 23           inc  hl
19c3: e5           push hl
19c4: 57           ld   d,a
19c5: db 00        in   a,($00)
19c7: cb 4f        bit  1,a
19c9: 28 fa        jr   z,$19C5
19cb: 3e 37        ld   a,$37
19cd: d5           push de
19ce: cd 8d 10     call $108D
19d1: d1           pop  de
19d2: 32 03 e8     ld   ($E803),a
19d5: db 00        in   a,($00)
19d7: cb 4f        bit  1,a
19d9: 28 fa        jr   z,$19D5
19db: 7b           ld   a,e
19dc: d5           push de
19dd: cd 8d 10     call $108D
19e0: d1           pop  de
19e1: 32 03 e8     ld   ($E803),a
19e4: db 00        in   a,($00)
19e6: cb 4f        bit  1,a
19e8: 28 fa        jr   z,$19E4
19ea: 7a           ld   a,d
19eb: cd 8d 10     call $108D
19ee: 32 03 e8     ld   ($E803),a
19f1: db 00        in   a,($00)
19f3: cb 57        bit  2,a
19f5: 20 fa        jr   nz,$19F1
19f7: 00           nop
19f8: 00           nop
19f9: 00           nop
19fa: 00           nop
19fb: 00           nop
19fc: 00           nop
19fd: 00           nop
19fe: 00           nop
19ff: 3a 03 e8     ld   a,($E803)
1a02: 6f           ld   l,a
1a03: db 00        in   a,($00)
1a05: cb 57        bit  2,a
1a07: 20 fa        jr   nz,$1A03
1a09: 00           nop
1a0a: 00           nop
1a0b: 00           nop
1a0c: 00           nop
1a0d: 00           nop
1a0e: 00           nop
1a0f: 00           nop
1a10: 00           nop
1a11: 3a 03 e8     ld   a,($E803)
1a14: 67           ld   h,a
1a15: 22 2d c1     ld   ($C12D),hl
1a18: e1           pop  hl
1a19: 5e           ld   e,(hl)
1a1a: 23           inc  hl
1a1b: 56           ld   d,(hl)
1a1c: 23           inc  hl
1a1d: 22 35 c1     ld   ($C135),hl
1a20: eb           ex   de,hl
1a21: 11 2f c1     ld   de,$C12F
1a24: ed a0        ldi
1a26: ed a0        ldi
1a28: 22 31 c1     ld   ($C131),hl
1a2b: d3 08        out  ($08),a
1a2d: 3a 42 c0     ld   a,($C042)
1a30: fe 02        cp   $02
1a32: d8           ret  c
1a33: ed 5b 29 c1  ld   de,($C129)
1a37: 13           inc  de
1a38: ed 53 29 c1  ld   ($C129),de
1a3c: c9           ret
1a3d: ff           rst  $38
1a3e: 3a 43 c2     ld   a,($C243)
1a41: 07           rlca
1a42: 30 2d        jr   nc,$1A71
1a44: dd 21 3d c2  ld   ix,$C23D
1a48: fd 21 ed c3  ld   iy,$C3ED
1a4c: 11 10 00     ld   de,$0010
1a4f: 06 08        ld   b,$08
1a51: cd aa 1a     call $1AAA
1a54: 78           ld   a,b
1a55: b7           or   a
1a56: 20 19        jr   nz,$1A71
1a58: fd 21 cd c2  ld   iy,$C2CD
1a5c: 11 20 00     ld   de,$0020
1a5f: 06 09        ld   b,$09
1a61: cd d2 1a     call $1AD2
1a64: 78           ld   a,b
1a65: b7           or   a
1a66: 20 09        jr   nz,$1A71
1a68: fd 21 7d c2  ld   iy,$C27D
1a6c: 06 01        ld   b,$01
1a6e: cd d2 1a     call $1AD2
1a71: dd 21 5d c2  ld   ix,$C25D
1a75: 0e 02        ld   c,$02
1a77: fd 21 8d c2  ld   iy,$C28D
1a7b: 06 0b        ld   b,$0B
1a7d: 11 20 00     ld   de,$0020
1a80: dd 7e 06     ld   a,(ix+$06)
1a83: e6 c0        and  $C0
1a85: fe 80        cp   $80
1a87: cc aa 1a     call z,$1AAA
1a8a: 0d           dec  c
1a8b: 28 08        jr   z,$1A95
1a8d: 11 10 00     ld   de,$0010
1a90: dd 19        add  ix,de
1a92: c3 77 1a     jp   $1A77
1a95: 3a 83 c2     ld   a,($C283)
1a98: e6 c0        and  $C0
1a9a: fe 80        cp   $80
1a9c: c0           ret  nz
1a9d: dd 21 7d c2  ld   ix,$C27D
1aa1: fd 21 5d c2  ld   iy,$C25D
1aa5: 06 02        ld   b,$02
1aa7: 11 10 00     ld   de,$0010
1aaa: d9           exx
1aab: dd 7e 02     ld   a,(ix+$02)
1aae: 4f           ld   c,a
1aaf: dd 86 0b     add  a,(ix+$0b)
1ab2: 30 01        jr   nc,$1AB5
1ab4: 9f           sbc  a,a
1ab5: 5f           ld   e,a
1ab6: 79           ld   a,c
1ab7: dd 96 0c     sub  (ix+$0c)
1aba: 30 01        jr   nc,$1ABD
1abc: af           xor  a
1abd: 57           ld   d,a
1abe: dd 7e 05     ld   a,(ix+$05)
1ac1: 47           ld   b,a
1ac2: dd 86 0d     add  a,(ix+$0d)
1ac5: 30 01        jr   nc,$1AC8
1ac7: 9f           sbc  a,a
1ac8: 4f           ld   c,a
1ac9: 78           ld   a,b
1aca: dd 96 0e     sub  (ix+$0e)
1acd: 30 01        jr   nc,$1AD0
1acf: af           xor  a
1ad0: 47           ld   b,a
1ad1: d9           exx
1ad2: d9           exx
1ad3: fd 7e 06     ld   a,(iy+$06)
1ad6: e6 c0        and  $C0
1ad8: fe 80        cp   $80
1ada: 20 44        jr   nz,$1B20
1adc: fd 7e 02     ld   a,(iy+$02)
1adf: 6f           ld   l,a
1ae0: fd 86 0b     add  a,(iy+$0b)
1ae3: 30 01        jr   nc,$1AE6
1ae5: 9f           sbc  a,a
1ae6: ba           cp   d
1ae7: 38 37        jr   c,$1B20
1ae9: 7d           ld   a,l
1aea: fd 96 0c     sub  (iy+$0c)
1aed: 30 01        jr   nc,$1AF0
1aef: af           xor  a
1af0: bb           cp   e
1af1: 30 2d        jr   nc,$1B20
1af3: fd 7e 05     ld   a,(iy+$05)
1af6: 6f           ld   l,a
1af7: fd 86 0d     add  a,(iy+$0d)
1afa: 30 01        jr   nc,$1AFD
1afc: 9f           sbc  a,a
1afd: b8           cp   b
1afe: 38 20        jr   c,$1B20
1b00: 7d           ld   a,l
1b01: fd 96 0e     sub  (iy+$0e)
1b04: 30 01        jr   nc,$1B07
1b06: af           xor  a
1b07: b9           cp   c
1b08: 30 16        jr   nc,$1B20
1b0a: dd cb 06 f6  set  6,(ix+$06)
1b0e: fd cb 06 f6  set  6,(iy+$06)
1b12: dd 7e 07     ld   a,(ix+$07)
1b15: fd 6e 07     ld   l,(iy+$07)
1b18: dd 75 07     ld   (ix+$07),l
1b1b: fd 77 07     ld   (iy+$07),a
1b1e: d9           exx
1b1f: c9           ret
1b20: d9           exx
1b21: fd 19        add  iy,de
1b23: 10 ad        djnz $1AD2
1b25: c9           ret
1b26: cd 01 05     call $0501
1b29: af           xor  a
1b2a: 32 33 c2     ld   ($C233),a
1b2d: dd 21 3d c2  ld   ix,$C23D
1b31: 21 43 c0     ld   hl,$C043
1b34: 34           inc  (hl)
1b35: 2b           dec  hl
1b36: cb 46        bit  0,(hl)
1b38: ca 58 1f     jp   z,$1F58
1b3b: 3a 56 c2     ld   a,($C256)
1b3e: b7           or   a
1b3f: 28 08        jr   z,$1B49
1b41: dd 35 19     dec  (ix+$19)
1b44: 3e c9        ld   a,$C9
1b46: cc 32 04     call z,$0432
1b49: dd cb 06 6e  bit  5,(ix+$06)
1b4d: c2 04 4f     jp   nz,$4F04
1b50: 3a 31 c2     ld   a,($C231)
1b53: e6 7f        and  $7F
1b55: c2 3a 20     jp   nz,$203A
1b58: dd cb 06 76  bit  6,(ix+$06)
1b5c: ca ca 1b     jp   z,$1BCA
1b5f: dd cb 06 e6  set  4,(ix+$06)
1b63: cd e7 20     call $20E7
1b66: 3a 44 c2     ld   a,($C244)
1b69: dd 36 07 00  ld   (ix+$07),$00
1b6d: e6 7f        and  $7F
1b6f: 28 59        jr   z,$1BCA
1b71: dd cb 06 46  bit  0,(ix+$06)
1b75: 28 09        jr   z,$1B80
1b77: 11 01 00     ld   de,$0001
1b7a: cd d4 02     call $02D4
1b7d: c3 ca 1b     jp   $1BCA
1b80: 3a 53 c2     ld   a,($C253)
1b83: b7           or   a
1b84: 20 0a        jr   nz,$1B90
1b86: 3a 35 c2     ld   a,($C235)
1b89: 3d           dec  a
1b8a: ca 3f 21     jp   z,$213F
1b8d: cd f7 08     call $08F7
1b90: dd cb 06 b6  res  6,(ix+$06)
1b94: dd 36 16 06  ld   (ix+$16),$06
1b98: dd 36 0d 0f  ld   (ix+$0d),$0F
1b9c: 3a 42 c0     ld   a,($C042)
1b9f: e6 83        and  $83
1ba1: 32 42 c0     ld   ($C042),a
1ba4: dd 36 26 00  ld   (ix+$26),$00
1ba8: 07           rlca
1ba9: 38 1f        jr   c,$1BCA
1bab: dd 35 16     dec  (ix+$16)
1bae: 21 6c a0     ld   hl,$A06C
1bb1: 5e           ld   e,(hl)
1bb2: 23           inc  hl
1bb3: 56           ld   d,(hl)
1bb4: c2 1c 1e     jp   nz,$1E1C
1bb7: dd 36 0d 0f  ld   (ix+$0d),$0F
1bbb: 3a 42 c0     ld   a,($C042)
1bbe: e6 02        and  $02
1bc0: ca 1c 1e     jp   z,$1E1C
1bc3: dd 36 0d 04  ld   (ix+$0d),$04
1bc7: c3 1c 1e     jp   $1E1C
1bca: cd 13 21     call $2113
1bcd: 3a 43 c2     ld   a,($C243)
1bd0: e6 9e        and  $9E
1bd2: 32 43 c2     ld   ($C243),a
1bd5: 21 42 c0     ld   hl,$C042
1bd8: cb 7e        bit  7,(hl)
1bda: 28 38        jr   z,$1C14
1bdc: 3e 02        ld   a,$02
1bde: 32 32 c2     ld   ($C232),a
1be1: cb 56        bit  2,(hl)
1be3: 28 08        jr   z,$1BED
1be5: 3a 30 c2     ld   a,($C230)
1be8: 0f           rrca
1be9: 38 02        jr   c,$1BED
1beb: cb 96        res  2,(hl)
1bed: 23           inc  hl
1bee: 7e           ld   a,(hl)
1bef: fe 1f        cp   $1F
1bf1: 38 11        jr   c,$1C04
1bf3: af           xor  a
1bf4: 32 32 c2     ld   ($C232),a
1bf7: 77           ld   (hl),a
1bf8: 23           inc  hl
1bf9: 77           ld   (hl),a
1bfa: 2b           dec  hl
1bfb: 2b           dec  hl
1bfc: cb be        res  7,(hl)
1bfe: dd 36 0e 0f  ld   (ix+$0e),$0F
1c02: 3e 1f        ld   a,$1F
1c04: cd fa 20     call $20FA
1c07: 3a 53 c2     ld   a,($C253)
1c0a: b7           or   a
1c0b: c2 ab 1b     jp   nz,$1BAB
1c0e: cd 53 1e     call $1E53
1c11: c3 5d 1c     jp   $1C5D
1c14: 3a 53 c2     ld   a,($C253)
1c17: b7           or   a
1c18: c2 ab 1b     jp   nz,$1BAB
1c1b: 3a 30 c2     ld   a,($C230)
1c1e: 0f           rrca
1c1f: 30 1b        jr   nc,$1C3C
1c21: cb 4e        bit  1,(hl)
1c23: 28 05        jr   z,$1C2A
1c25: cb d6        set  2,(hl)
1c27: c3 50 1c     jp   $1C50
1c2a: cb 56        bit  2,(hl)
1c2c: 20 22        jr   nz,$1C50
1c2e: cb d6        set  2,(hl)
1c30: cb fe        set  7,(hl)
1c32: 23           inc  hl
1c33: 36 00        ld   (hl),$00
1c35: dd 36 0e 07  ld   (ix+$0e),$07
1c39: c3 ee 1b     jp   $1BEE
1c3c: cb 96        res  2,(hl)
1c3e: e6 02        and  $02
1c40: 28 0e        jr   z,$1C50
1c42: cb ce        set  1,(hl)
1c44: dd 36 0d 04  ld   (ix+$0d),$04
1c48: 3e 01        ld   a,$01
1c4a: 32 32 c2     ld   ($C232),a
1c4d: c3 5d 1c     jp   $1C5D
1c50: cb 8e        res  1,(hl)
1c52: af           xor  a
1c53: 32 32 c2     ld   ($C232),a
1c56: dd 36 0d 0f  ld   (ix+$0d),$0F
1c5a: cd 53 1e     call $1E53
1c5d: 21 42 c0     ld   hl,$C042
1c60: cb 66        bit  4,(hl)
1c62: ca a4 1c     jp   z,$1CA4
1c65: cd b4 1e     call $1EB4
1c68: 21 42 c0     ld   hl,$C042
1c6b: cd e2 1e     call $1EE2
1c6e: 0e 08        ld   c,$08
1c70: dd cb 06 5e  bit  3,(ix+$06)
1c74: 20 02        jr   nz,$1C78
1c76: 0e 10        ld   c,$10
1c78: 3a 4d c2     ld   a,($C24D)
1c7b: b9           cp   c
1c7c: 38 40        jr   c,$1CBE
1c7e: cb a6        res  4,(hl)
1c80: dd 36 26 00  ld   (ix+$26),$00
1c84: dd cb 06 56  bit  2,(ix+$06)
1c88: 28 02        jr   z,$1C8C
1c8a: cb 9e        res  3,(hl)
1c8c: fe 08        cp   $08
1c8e: 30 2e        jr   nc,$1CBE
1c90: dd cb 06 5e  bit  3,(ix+$06)
1c94: 28 28        jr   z,$1CBE
1c96: dd cb 26 76  bit  6,(ix+$26)
1c9a: 28 22        jr   z,$1CBE
1c9c: 3e 08        ld   a,$08
1c9e: 32 4d c2     ld   ($C24D),a
1ca1: c3 be 1c     jp   $1CBE
1ca4: cb 76        bit  6,(hl)
1ca6: 28 16        jr   z,$1CBE
1ca8: cd e2 1e     call $1EE2
1cab: 3a 4d c2     ld   a,($C24D)
1cae: fe 0c        cp   $0C
1cb0: 38 09        jr   c,$1CBB
1cb2: cb b6        res  6,(hl)
1cb4: dd 36 26 00  ld   (ix+$26),$00
1cb8: c3 be 1c     jp   $1CBE
1cbb: cd c2 1e     call $1EC2
1cbe: cd 95 1d     call $1D95
1cc1: 21 42 c0     ld   hl,$C042
1cc4: 7e           ld   a,(hl)
1cc5: e6 50        and  $50
1cc7: 20 71        jr   nz,$1D3A
1cc9: 3a 4e c2     ld   a,($C24E)
1ccc: fe 02        cp   $02
1cce: 28 42        jr   z,$1D12
1cd0: 3a 30 c2     ld   a,($C230)
1cd3: e6 10        and  $10
1cd5: 28 2f        jr   z,$1D06
1cd7: cb 5e        bit  3,(hl)
1cd9: 20 37        jr   nz,$1D12
1cdb: cb e6        set  4,(hl)
1cdd: cb de        set  3,(hl)
1cdf: dd 36 10 00  ld   (ix+$10),$00
1ce3: 3a 43 c2     ld   a,($C243)
1ce6: e6 06        and  $06
1ce8: 07           rlca
1ce9: c6 03        add  a,$03
1ceb: 32 64 c2     ld   ($C264),a
1cee: dd 36 26 80  ld   (ix+$26),$80
1cf2: dd cb 06 5e  bit  3,(ix+$06)
1cf6: 28 03        jr   z,$1CFB
1cf8: dd 34 18     inc  (ix+$18)
1cfb: cd b4 1e     call $1EB4
1cfe: 3e 07        ld   a,$07
1d00: cd a3 07     call $07A3
1d03: c3 3a 1d     jp   $1D3A
1d06: dd cb 06 5e  bit  3,(ix+$06)
1d0a: 20 04        jr   nz,$1D10
1d0c: cb 66        bit  4,(hl)
1d0e: 20 02        jr   nz,$1D12
1d10: cb 9e        res  3,(hl)
1d12: 3a 30 c2     ld   a,($C230)
1d15: e6 20        and  $20
1d17: 28 1f        jr   z,$1D38
1d19: cb 6e        bit  5,(hl)
1d1b: 20 1d        jr   nz,$1D3A
1d1d: cb ee        set  5,(hl)
1d1f: cb f6        set  6,(hl)
1d21: dd 36 10 00  ld   (ix+$10),$00
1d25: dd 36 26 80  ld   (ix+$26),$80
1d29: dd 36 27 05  ld   (ix+$27),$05
1d2d: cd c2 1e     call $1EC2
1d30: 3e 07        ld   a,$07
1d32: cd a3 07     call $07A3
1d35: c3 3a 1d     jp   $1D3A
1d38: cb ae        res  5,(hl)
1d3a: 3a 4e c2     ld   a,($C24E)
1d3d: b7           or   a
1d3e: c8           ret  z
1d3f: 47           ld   b,a
1d40: 10 45        djnz $1D87
1d42: dd 34 13     inc  (ix+$13)
1d45: 3a 50 c2     ld   a,($C250)
1d48: e6 0f        and  $0F
1d4a: 20 17        jr   nz,$1D63
1d4c: 3a 37 c2     ld   a,($C237)
1d4f: 3d           dec  a
1d50: 20 09        jr   nz,$1D5B
1d52: 32 37 c2     ld   ($C237),a
1d55: 32 4e c2     ld   ($C24E),a
1d58: c3 2e 09     jp   $092E
1d5b: cd 2e 09     call $092E
1d5e: 3e 0c        ld   a,$0C
1d60: cd a3 07     call $07A3
1d63: dd cb 06 c6  set  0,(ix+$06)
1d67: 3a ca c0     ld   a,($C0CA)
1d6a: 0f           rrca
1d6b: d8           ret  c
1d6c: 3a 4c c2     ld   a,($C24C)
1d6f: 06 0f        ld   b,$0F
1d71: 6f           ld   l,a
1d72: 26 00        ld   h,$00
1d74: 29           add  hl,hl
1d75: 29           add  hl,hl
1d76: 11 02 e0     ld   de,$E002
1d79: 19           add  hl,de
1d7a: 11 04 00     ld   de,$0004
1d7d: 7e           ld   a,(hl)
1d7e: e6 e1        and  $E1
1d80: f6 1e        or   $1E
1d82: 77           ld   (hl),a
1d83: 19           add  hl,de
1d84: 10 f7        djnz $1D7D
1d86: c9           ret
1d87: 3a 30 c2     ld   a,($C230)
1d8a: 10 08        djnz $1D94
1d8c: e6 10        and  $10
1d8e: c8           ret  z
1d8f: 3e 1d        ld   a,$1D
1d91: c3 5d 04     jp   $045D
1d94: c9           ret
1d95: 21 42 c0     ld   hl,$C042
1d98: 11 18 a0     ld   de,$A018
1d9b: cb 4e        bit  1,(hl)
1d9d: 20 17        jr   nz,$1DB6
1d9f: 11 22 a0     ld   de,$A022
1da2: cb 7e        bit  7,(hl)
1da4: 20 10        jr   nz,$1DB6
1da6: 11 2c a0     ld   de,$A02C
1da9: 3a 31 c2     ld   a,($C231)
1dac: 07           rlca
1dad: 30 35        jr   nc,$1DE4
1daf: 3a 30 c2     ld   a,($C230)
1db2: e6 0a        and  $0A
1db4: 20 2e        jr   nz,$1DE4
1db6: 3a 4d c2     ld   a,($C24D)
1db9: cb 76        bit  6,(hl)
1dbb: 28 09        jr   z,$1DC6
1dbd: fe 08        cp   $08
1dbf: 30 4c        jr   nc,$1E0D
1dc1: 13           inc  de
1dc2: 13           inc  de
1dc3: c3 0d 1e     jp   $1E0D
1dc6: 13           inc  de
1dc7: 13           inc  de
1dc8: 13           inc  de
1dc9: 13           inc  de
1dca: cb 66        bit  4,(hl)
1dcc: 28 0f        jr   z,$1DDD
1dce: fe 08        cp   $08
1dd0: 30 0b        jr   nc,$1DDD
1dd2: dd cb 18 46  bit  0,(ix+$18)
1dd6: 28 35        jr   z,$1E0D
1dd8: 13           inc  de
1dd9: 13           inc  de
1dda: c3 0d 1e     jp   $1E0D
1ddd: 13           inc  de
1dde: 13           inc  de
1ddf: 13           inc  de
1de0: 13           inc  de
1de1: c3 0d 1e     jp   $1E0D
1de4: 3a 4d c2     ld   a,($C24D)
1de7: cb 76        bit  6,(hl)
1de9: 20 d2        jr   nz,$1DBD
1deb: 11 00 a0     ld   de,$A000
1dee: cb 66        bit  4,(hl)
1df0: 28 10        jr   z,$1E02
1df2: fe 08        cp   $08
1df4: 30 0c        jr   nc,$1E02
1df6: 11 08 a0     ld   de,$A008
1df9: dd cb 18 46  bit  0,(ix+$18)
1dfd: 28 03        jr   z,$1E02
1dff: 11 10 a0     ld   de,$A010
1e02: 3a ca c0     ld   a,($C0CA)
1e05: e6 0c        and  $0C
1e07: 0f           rrca
1e08: 6f           ld   l,a
1e09: 26 00        ld   h,$00
1e0b: 19           add  hl,de
1e0c: eb           ex   de,hl
1e0d: eb           ex   de,hl
1e0e: 3a 4e c2     ld   a,($C24E)
1e11: fe 02        cp   $02
1e13: 20 04        jr   nz,$1E19
1e15: 11 36 00     ld   de,$0036
1e18: 19           add  hl,de
1e19: 5e           ld   e,(hl)
1e1a: 23           inc  hl
1e1b: 56           ld   d,(hl)
1e1c: 1a           ld   a,(de)
1e1d: 32 4f c2     ld   ($C24F),a
1e20: 13           inc  de
1e21: 3a 43 c2     ld   a,($C243)
1e24: e6 06        and  $06
1e26: ca 7b 03     jp   z,$037B
1e29: d5           push de
1e2a: 21 a0 21     ld   hl,$21A0
1e2d: cd 40 1f     call $1F40
1e30: 3a ca c0     ld   a,($C0CA)
1e33: e6 03        and  $03
1e35: dd cb 06 4e  bit  1,(ix+$06)
1e39: 20 07        jr   nz,$1E42
1e3b: c6 ac        add  a,$AC
1e3d: 06 0e        ld   b,$0E
1e3f: c3 46 1e     jp   $1E46
1e42: c6 c0        add  a,$C0
1e44: 06 02        ld   b,$02
1e46: 4f           ld   c,a
1e47: 3a 4c c2     ld   a,($C24C)
1e4a: c6 0f        add  a,$0F
1e4c: cd 08 00     call $0008
1e4f: d1           pop  de
1e50: c3 7b 03     jp   $037B
1e53: 3a 42 c0     ld   a,($C042)
1e56: e6 02        and  $02
1e58: c0           ret  nz
1e59: 3a 30 c2     ld   a,($C230)
1e5c: e6 0a        and  $0A
1e5e: 20 0b        jr   nz,$1E6B
1e60: 3a 31 c2     ld   a,($C231)
1e63: 07           rlca
1e64: d8           ret  c
1e65: 3e 01        ld   a,$01
1e67: 32 33 c2     ld   ($C233),a
1e6a: c9           ret
1e6b: dd 36 08 18  ld   (ix+$08),$18
1e6f: e6 08        and  $08
1e71: 20 04        jr   nz,$1E77
1e73: dd 36 08 08  ld   (ix+$08),$08
1e77: 11 fb 5f     ld   de,$5FFB
1e7a: 3a 31 c2     ld   a,($C231)
1e7d: 07           rlca
1e7e: 38 0e        jr   c,$1E8E
1e80: 3e 01        ld   a,$01
1e82: 32 33 c2     ld   ($C233),a
1e85: dd cb 08 66  bit  4,(ix+$08)
1e89: 20 03        jr   nz,$1E8E
1e8b: 11 5b 5f     ld   de,$5F5B
1e8e: ed 53 46 c2  ld   ($C246),de
1e92: 3a 3f c2     ld   a,($C23F)
1e95: dd cb 08 66  bit  4,(ix+$08)
1e99: 20 0f        jr   nz,$1EAA
1e9b: dd cb 06 66  bit  4,(ix+$06)
1e9f: dd cb 06 a6  res  4,(ix+$06)
1ea3: c0           ret  nz
1ea4: fe 70        cp   $70
1ea6: da dc 21     jp   c,$21DC
1ea9: c9           ret
1eaa: dd cb 06 a6  res  4,(ix+$06)
1eae: fe 0c        cp   $0C
1eb0: d2 dc 21     jp   nc,$21DC
1eb3: c9           ret
1eb4: 21 a0 21     ld   hl,$21A0
1eb7: cd 40 1f     call $1F40
1eba: ed 53 5e c2  ld   ($C25E),de
1ebe: 22 61 c2     ld   ($C261),hl
1ec1: c9           ret
1ec2: ed 5b 3e c2  ld   de,($C23E)
1ec6: 21 00 12     ld   hl,$1200
1ec9: 19           add  hl,de
1eca: 22 5e c2     ld   ($C25E),hl
1ecd: 2a 41 c2     ld   hl,($C241)
1ed0: 11 00 08     ld   de,$0800
1ed3: 3a 42 c0     ld   a,($C042)
1ed6: e6 02        and  $02
1ed8: 28 03        jr   z,$1EDD
1eda: 11 00 f8     ld   de,$F800
1edd: 19           add  hl,de
1ede: 22 61 c2     ld   ($C261),hl
1ee1: c9           ret
1ee2: dd 34 10     inc  (ix+$10)
1ee5: 3a 32 c2     ld   a,($C232)
1ee8: f6 80        or   $80
1eea: 32 32 c2     ld   ($C232),a
1eed: dd cb 26 76  bit  6,(ix+$26)
1ef1: c8           ret  z
1ef2: dd cb 26 6e  bit  5,(ix+$26)
1ef6: c0           ret  nz
1ef7: dd cb 26 ee  set  5,(ix+$26)
1efb: 3a 64 c2     ld   a,($C264)
1efe: b7           or   a
1eff: c0           ret  nz
1f00: dd 36 19 04  ld   (ix+$19),$04
1f04: cb 76        bit  6,(hl)
1f06: 20 12        jr   nz,$1F1A
1f08: 21 a0 21     ld   hl,$21A0
1f0b: cd 40 1f     call $1F40
1f0e: eb           ex   de,hl
1f0f: 01 00 0e     ld   bc,$0E00
1f12: 2a 3e c2     ld   hl,($C23E)
1f15: 09           add  hl,bc
1f16: eb           ex   de,hl
1f17: c3 34 1f     jp   $1F34
1f1a: ed 5b 3e c2  ld   de,($C23E)
1f1e: 21 00 12     ld   hl,$1200
1f21: 19           add  hl,de
1f22: eb           ex   de,hl
1f23: 2a 41 c2     ld   hl,($C241)
1f26: 01 00 08     ld   bc,$0800
1f29: 3a 42 c0     ld   a,($C042)
1f2c: e6 02        and  $02
1f2e: 28 03        jr   z,$1F33
1f30: 01 00 f8     ld   bc,$F800
1f33: 09           add  hl,bc
1f34: 01 a1 5e     ld   bc,$5EA1
1f37: 3e c9        ld   a,$C9
1f39: cd 08 00     call $0008
1f3c: 21 42 c0     ld   hl,$C042
1f3f: c9           ret
1f40: 3a 4f c2     ld   a,($C24F)
1f43: 4f           ld   c,a
1f44: 06 00        ld   b,$00
1f46: 09           add  hl,bc
1f47: 5e           ld   e,(hl)
1f48: 23           inc  hl
1f49: 56           ld   d,(hl)
1f4a: 23           inc  hl
1f4b: 4e           ld   c,(hl)
1f4c: 23           inc  hl
1f4d: 46           ld   b,(hl)
1f4e: 2a 3e c2     ld   hl,($C23E)
1f51: 19           add  hl,de
1f52: eb           ex   de,hl
1f53: 2a 41 c2     ld   hl,($C241)
1f56: 09           add  hl,bc
1f57: c9           ret
1f58: 34           inc  (hl)
1f59: 32 73 c2     ld   ($C273),a
1f5c: 32 3e c2     ld   ($C23E),a
1f5f: dd 36 02 fc  ld   (ix+$02),$FC
1f63: 32 40 c2     ld   ($C240),a
1f66: 32 41 c2     ld   ($C241),a
1f69: dd 36 05 58  ld   (ix+$05),$58
1f6d: 32 44 c2     ld   ($C244),a
1f70: dd 36 0b 04  ld   (ix+$0b),$04
1f74: dd 36 0c 03  ld   (ix+$0c),$03
1f78: dd 36 0d 0f  ld   (ix+$0d),$0F
1f7c: dd 36 0e 0f  ld   (ix+$0e),$0F
1f80: 32 5c c2     ld   ($C25C),a
1f83: 3a 54 c2     ld   a,($C254)
1f86: f6 80        or   $80
1f88: 32 43 c2     ld   ($C243),a
1f8b: 32 22 c2     ld   ($C222),a
1f8e: 3e 03        ld   a,$03
1f90: 32 68 c2     ld   ($C268),a
1f93: dd 36 2c 06  ld   (ix+$2c),$06
1f97: 32 6a c2     ld   ($C26A),a
1f9a: 32 6b c2     ld   ($C26B),a
1f9d: af           xor  a
1f9e: 32 4e c2     ld   ($C24E),a
1fa1: 32 51 c2     ld   ($C251),a
1fa4: 32 53 c2     ld   ($C253),a
1fa7: 32 57 c2     ld   ($C257),a
1faa: ed 5f        ld   a,r
1fac: 32 59 c2     ld   ($C259),a
1faf: 3e 20        ld   a,$20
1fb1: cd a3 04     call $04A3
1fb4: 3e 20        ld   a,$20
1fb6: cd a3 07     call $07A3
1fb9: dd 36 0f 00  ld   (ix+$0f),$00
1fbd: 21 6e a0     ld   hl,$A06E
1fc0: 5e           ld   e,(hl)
1fc1: 23           inc  hl
1fc2: 56           ld   d,(hl)
1fc3: cd 7b 03     call $037B
1fc6: 3e 03        ld   a,$03
1fc8: cd a3 04     call $04A3
1fcb: 3a 4c c2     ld   a,($C24C)
1fce: c6 10        add  a,$10
1fd0: 32 4c c2     ld   ($C24C),a
1fd3: 28 13        jr   z,$1FE8
1fd5: 3a 3f c2     ld   a,($C23F)
1fd8: c6 04        add  a,$04
1fda: 32 3f c2     ld   ($C23F),a
1fdd: 3a 42 c2     ld   a,($C242)
1fe0: d6 04        sub  $04
1fe2: 32 42 c2     ld   ($C242),a
1fe5: c3 bd 1f     jp   $1FBD
1fe8: 3a 4c c2     ld   a,($C24C)
1feb: cd 32 04     call $0432
1fee: 3c           inc  a
1fef: 32 4c c2     ld   ($C24C),a
1ff2: 28 0c        jr   z,$2000
1ff4: e6 0f        and  $0F
1ff6: 20 f0        jr   nz,$1FE8
1ff8: 3e 03        ld   a,$03
1ffa: cd a3 04     call $04A3
1ffd: c3 e8 1f     jp   $1FE8
2000: dd 36 0f b0  ld   (ix+$0f),$B0
2004: 21 02 a0     ld   hl,$A002
2007: 5e           ld   e,(hl)
2008: 23           inc  hl
2009: 56           ld   d,(hl)
200a: cd 1c 1e     call $1E1C
200d: 3a 38 c2     ld   a,($C238)
2010: cd c5 79     call $79C5
2013: 3a 21 c2     ld   a,($C221)
2016: e6 7f        and  $7F
2018: 47           ld   b,a
2019: 3e 04        ld   a,$04
201b: 90           sub  b
201c: cd f7 08     call $08F7
201f: 3e 0a        ld   a,$0A
2021: cd 07 06     call $0607
2024: 21 1b c2     ld   hl,$C21B
2027: 35           dec  (hl)
2028: cd b4 04     call $04B4
202b: 3e 1e        ld   a,$1E
202d: cd 5d 04     call $045D
2030: 3e 01        ld   a,$01
2032: 32 33 c2     ld   ($C233),a
2035: 3e 10        ld   a,$10
2037: c3 a3 04     jp   $04A3
203a: af           xor  a
203b: 32 30 c2     ld   ($C230),a
203e: cb 7e        bit  7,(hl)
2040: c2 ca 1b     jp   nz,$1BCA
2043: 21 31 c2     ld   hl,$C231
2046: 11 02 a0     ld   de,$A002
2049: 35           dec  (hl)
204a: c2 0d 1e     jp   nz,$1E0D
204d: cd e1 0b     call $0BE1
2050: 3a 1c c2     ld   a,($C21C)
2053: cd 07 06     call $0607
2056: 3e 01        ld   a,$01
2058: cd a3 04     call $04A3
205b: 3e 20        ld   a,$20
205d: cd a3 07     call $07A3
2060: 3a 3f c2     ld   a,($C23F)
2063: c6 04        add  a,$04
2065: 32 3f c2     ld   ($C23F),a
2068: dd 36 0f f0  ld   (ix+$0f),$F0
206c: 21 6e a0     ld   hl,$A06E
206f: 5e           ld   e,(hl)
2070: 23           inc  hl
2071: 56           ld   d,(hl)
2072: cd 7b 03     call $037B
2075: 3e 03        ld   a,$03
2077: cd a3 04     call $04A3
207a: 3a 4c c2     ld   a,($C24C)
207d: d6 10        sub  $10
207f: 32 4c c2     ld   ($C24C),a
2082: 38 13        jr   c,$2097
2084: 3a 3f c2     ld   a,($C23F)
2087: c6 04        add  a,$04
2089: 32 3f c2     ld   ($C23F),a
208c: 3a 42 c2     ld   a,($C242)
208f: c6 05        add  a,$05
2091: 32 42 c2     ld   ($C242),a
2094: c3 6c 20     jp   $206C
2097: 3a 4c c2     ld   a,($C24C)
209a: cd 32 04     call $0432
209d: 3c           inc  a
209e: 32 4c c2     ld   ($C24C),a
20a1: e6 0f        and  $0F
20a3: 20 f2        jr   nz,$2097
20a5: 3e 03        ld   a,$03
20a7: cd a3 04     call $04A3
20aa: 3a 4c c2     ld   a,($C24C)
20ad: d6 20        sub  $20
20af: 32 4c c2     ld   ($C24C),a
20b2: 20 e3        jr   nz,$2097
20b4: cd 32 04     call $0432
20b7: 3c           inc  a
20b8: e6 0f        and  $0F
20ba: 20 f8        jr   nz,$20B4
20bc: 21 d3 c2     ld   hl,$C2D3
20bf: 11 20 00     ld   de,$0020
20c2: 06 08        ld   b,$08
20c4: 77           ld   (hl),a
20c5: 19           add  hl,de
20c6: 10 fc        djnz $20C4
20c8: 32 22 c2     ld   ($C222),a
20cb: 32 63 c2     ld   ($C263),a
20ce: 3a 43 c2     ld   a,($C243)
20d1: e6 0e        and  $0E
20d3: 32 54 c2     ld   ($C254),a
20d6: 21 12 c2     ld   hl,$C212
20d9: cb 96        res  2,(hl)
20db: cd b3 05     call $05B3
20de: 21 1b c2     ld   hl,$C21B
20e1: 34           inc  (hl)
20e2: 3e 01        ld   a,$01
20e4: c3 5d 04     jp   $045D
20e7: 2a 3e c2     ld   hl,($C23E)
20ea: 11 80 fd     ld   de,$FD80
20ed: 19           add  hl,de
20ee: 22 3e c2     ld   ($C23E),hl
20f1: 7c           ld   a,h
20f2: fe 0c        cp   $0C
20f4: d0           ret  nc
20f5: dd 36 02 0c  ld   (ix+$02),$0C
20f9: c9           ret
20fa: 07           rlca
20fb: 5f           ld   e,a
20fc: 16 00        ld   d,$00
20fe: 21 60 21     ld   hl,$2160
2101: 19           add  hl,de
2102: 5e           ld   e,(hl)
2103: 23           inc  hl
2104: 56           ld   d,(hl)
2105: dd 6e 04     ld   l,(ix+$04)
2108: dd 66 05     ld   h,(ix+$05)
210b: 19           add  hl,de
210c: dd 75 04     ld   (ix+$04),l
210f: dd 74 05     ld   (ix+$05),h
2112: c9           ret
2113: 3a 31 c2     ld   a,($C231)
2116: b7           or   a
2117: c0           ret  nz
2118: dd 34 1a     inc  (ix+$1a)
211b: c0           ret  nz
211c: 3a 2a c1     ld   a,($C12A)
211f: 0f           rrca
2120: 3a 29 c1     ld   a,($C129)
2123: 1f           rra
2124: e6 fc        and  $FC
2126: dd be 1b     cp   (ix+$1b)
2129: 32 58 c2     ld   ($C258),a
212c: c0           ret  nz
212d: 3a 59 c2     ld   a,($C259)
2130: c6 02        add  a,$02
2132: e6 1e        and  $1E
2134: 32 59 c2     ld   ($C259),a
2137: 47           ld   b,a
2138: 0e 02        ld   c,$02
213a: 3e 0e        ld   a,$0E
213c: c3 60 04     jp   $0460
213f: 3a 31 c2     ld   a,($C231)
2142: e6 7f        and  $7F
2144: c2 3a 20     jp   nz,$203A
2147: af           xor  a
2148: cd f7 08     call $08F7
214b: dd 36 06 20  ld   (ix+$06),$20
214f: dd 36 26 00  ld   (ix+$26),$00
2153: dd 36 03 c0  ld   (ix+$03),$C0
2157: 21 00 01     ld   hl,$0100
215a: 22 5b c2     ld   ($C25B),hl
215d: c3 04 4f     jp   $4F04
2160: 80           add  a,b
2161: 03           inc  bc
2162: 80           add  a,b
2163: 03           inc  bc
2164: 80           add  a,b
2165: 03           inc  bc
2166: 00           nop
2167: 03           inc  bc
2168: 00           nop
2169: 03           inc  bc
216a: 00           nop
216b: 03           inc  bc
216c: 80           add  a,b
216d: 02           ld   (bc),a
216e: 80           add  a,b
216f: 02           ld   (bc),a
2170: 80           add  a,b
2171: 02           ld   (bc),a
2172: 00           nop
2173: 02           ld   (bc),a
2174: 00           nop
2175: 02           ld   (bc),a
2176: 80           add  a,b
2177: 01 80 01     ld   bc,$0180
217a: 00           nop
217b: 01 00 01     ld   bc,$0100
217e: 80           add  a,b
217f: 00           nop
2180: 80           add  a,b
2181: ff           rst  $38
2182: 00           nop
2183: ff           rst  $38
2184: 00           nop
2185: ff           rst  $38
2186: 80           add  a,b
2187: fe 80        cp   $80
2189: fe 00        cp   $00
218b: fe 00        cp   $00
218d: fe 80        cp   $80
218f: fd           db   $fd
2190: 80           add  a,b
2191: fd           db   $fd
2192: 80           add  a,b
2193: fd           db   $fd
2194: 00           nop
2195: fd           db   $fd
2196: 00           nop
2197: fd           db   $fd
2198: 00           nop
2199: fd           db   $fd
219a: 80           add  a,b
219b: fc 80 fc     call m,$FC80
219e: 80           add  a,b
219f: fc 80 00     call m,$0080
21a2: 80           add  a,b
21a3: 08           ex   af,af'
21a4: 00           nop
21a5: 0e 00        ld   c,$00
21a7: 0a           ld   a,(bc)
21a8: 80           add  a,b
21a9: 0c           inc  c
21aa: 00           nop
21ab: 0d           dec  c
21ac: 80           add  a,b
21ad: 00           nop
21ae: 80           add  a,b
21af: 00           nop
21b0: 00           nop
21b1: 0e 00        ld   c,$00
21b3: 02           ld   (bc),a
21b4: 80           add  a,b
21b5: 0c           inc  c
21b6: 00           nop
21b7: 05           dec  b
21b8: 00           nop
21b9: 0b           dec  bc
21ba: 00           nop
21bb: 04           inc  b
21bc: 00           nop
21bd: 03           inc  bc
21be: 00           nop
21bf: 08           ex   af,af'
21c0: 00           nop
21c1: 0e 00        ld   c,$00
21c3: 0a           ld   a,(bc)
21c4: 00           nop
21c5: 0b           dec  bc
21c6: 00           nop
21c7: 0c           inc  c
21c8: 00           nop
21c9: 04           inc  b
21ca: 00           nop
21cb: 03           inc  bc
21cc: 00           nop
21cd: 04           inc  b
21ce: 00           nop
21cf: 06 00        ld   b,$00
21d1: 04           inc  b
21d2: 00           nop
21d3: fe 00        cp   $00
21d5: 0c           inc  c
21d6: 00           nop
21d7: fe 00        cp   $00
21d9: 0c           inc  c
21da: 00           nop
21db: 06 dd        ld   b,$DD
21dd: 6e           ld   l,(hl)
21de: 09           add  hl,bc
21df: dd 66 0a     ld   h,(ix+$0a)
21e2: dd 7e 08     ld   a,(ix+$08)
21e5: e6 1f        and  $1F
21e7: 4f           ld   c,a
21e8: e6 07        and  $07
21ea: 07           rlca
21eb: 07           rlca
21ec: 5f           ld   e,a
21ed: 16 00        ld   d,$00
21ef: 19           add  hl,de
21f0: 5e           ld   e,(hl)
21f1: 23           inc  hl
21f2: 56           ld   d,(hl)
21f3: 23           inc  hl
21f4: 7e           ld   a,(hl)
21f5: 23           inc  hl
21f6: 66           ld   h,(hl)
21f7: 6f           ld   l,a
21f8: 79           ld   a,c
21f9: e6 18        and  $18
21fb: 0f           rrca
21fc: 0f           rrca
21fd: cb 0f        rrc  a
21ff: 20 1b        jr   nz,$221C
2201: dd 4e 01     ld   c,(ix+$01)
2204: dd 46 02     ld   b,(ix+$02)
2207: 09           add  hl,bc
2208: dd 75 01     ld   (ix+$01),l
220b: dd 74 02     ld   (ix+$02),h
220e: dd 6e 04     ld   l,(ix+$04)
2211: dd 66 05     ld   h,(ix+$05)
2214: 19           add  hl,de
2215: dd 75 04     ld   (ix+$04),l
2218: dd 74 05     ld   (ix+$05),h
221b: c9           ret
221c: 47           ld   b,a
221d: 10 1e        djnz $223D
221f: eb           ex   de,hl
2220: dd 4e 01     ld   c,(ix+$01)
2223: dd 46 02     ld   b,(ix+$02)
2226: 09           add  hl,bc
2227: dd 75 01     ld   (ix+$01),l
222a: dd 74 02     ld   (ix+$02),h
222d: dd 6e 04     ld   l,(ix+$04)
2230: dd 66 05     ld   h,(ix+$05)
2233: b7           or   a
2234: ed 52        sbc  hl,de
2236: dd 75 04     ld   (ix+$04),l
2239: dd 74 05     ld   (ix+$05),h
223c: c9           ret
223d: 10 21        djnz $2260
223f: 4d           ld   c,l
2240: 44           ld   b,h
2241: dd 6e 01     ld   l,(ix+$01)
2244: dd 66 02     ld   h,(ix+$02)
2247: b7           or   a
2248: ed 42        sbc  hl,bc
224a: dd 75 01     ld   (ix+$01),l
224d: dd 74 02     ld   (ix+$02),h
2250: dd 6e 04     ld   l,(ix+$04)
2253: dd 66 05     ld   h,(ix+$05)
2256: b7           or   a
2257: ed 52        sbc  hl,de
2259: dd 75 04     ld   (ix+$04),l
225c: dd 74 05     ld   (ix+$05),h
225f: c9           ret
2260: dd 4e 04     ld   c,(ix+$04)
2263: dd 46 05     ld   b,(ix+$05)
2266: 09           add  hl,bc
2267: dd 75 04     ld   (ix+$04),l
226a: dd 74 05     ld   (ix+$05),h
226d: dd 6e 01     ld   l,(ix+$01)
2270: dd 66 02     ld   h,(ix+$02)
2273: b7           or   a
2274: ed 52        sbc  hl,de
2276: dd 75 01     ld   (ix+$01),l
2279: dd 74 02     ld   (ix+$02),h
227c: c9           ret
227d: 3e 08        ld   a,$08
227f: cd ea 23     call $23EA
2282: fd cb 06 6e  bit  5,(iy+$06)
2286: 20 34        jr   nz,$22BC
2288: fd cb 06 76  bit  6,(iy+$06)
228c: 28 2e        jr   z,$22BC
228e: fd cb 06 ee  set  5,(iy+$06)
2292: 01 19 5e     ld   bc,$5E19
2295: fd 7e 07     ld   a,(iy+$07)
2298: b7           or   a
2299: 20 03        jr   nz,$229E
229b: 01 0f 4e     ld   bc,$4E0F
229e: c5           push bc
229f: 79           ld   a,c
22a0: cd a3 07     call $07A3
22a3: c1           pop  bc
22a4: 0e a1        ld   c,$A1
22a6: fd 5e 01     ld   e,(iy+$01)
22a9: fd 56 02     ld   d,(iy+$02)
22ac: fd 6e 04     ld   l,(iy+$04)
22af: fd 66 05     ld   h,(iy+$05)
22b2: 3e c9        ld   a,$C9
22b4: cd 08 00     call $0008
22b7: 3e 06        ld   a,$06
22b9: 32 56 c2     ld   ($C256),a
22bc: 21 42 c0     ld   hl,$C042
22bf: dd 34 10     inc  (ix+$10)
22c2: fd 36 07 10  ld   (iy+$07),$10
22c6: 7e           ld   a,(hl)
22c7: e6 f2        and  $F2
22c9: c2 54 23     jp   nz,$2354
22cc: cb 56        bit  2,(hl)
22ce: 20 6c        jr   nz,$233C
22d0: 3a 3f c2     ld   a,($C23F)
22d3: dd 96 02     sub  (ix+$02)
22d6: 38 05        jr   c,$22DD
22d8: cb d6        set  2,(hl)
22da: c3 3c 23     jp   $233C
22dd: ed 44        neg
22df: fe 0f        cp   $0F
22e1: 30 13        jr   nc,$22F6
22e3: dd cb 13 46  bit  0,(ix+$13)
22e7: 20 11        jr   nz,$22FA
22e9: cb fe        set  7,(hl)
22eb: dd 36 08 08  ld   (ix+$08),$08
22ef: af           xor  a
22f0: dd 77 10     ld   (ix+$10),a
22f3: c3 74 23     jp   $2374
22f6: fe 24        cp   $24
22f8: 30 14        jr   nc,$230E
22fa: dd 34 13     inc  (ix+$13)
22fd: dd 7e 13     ld   a,(ix+$13)
2300: e6 01        and  $01
2302: 07           rlca
2303: 4f           ld   c,a
2304: 3a 32 c2     ld   a,($C232)
2307: 07           rlca
2308: 07           rlca
2309: 07           rlca
230a: 81           add  a,c
230b: c3 1e 23     jp   $231E
230e: fe 40        cp   $40
2310: 30 2a        jr   nc,$233C
2312: 4f           ld   c,a
2313: ed 5f        ld   a,r
2315: 81           add  a,c
2316: 4f           ld   c,a
2317: e6 03        and  $03
2319: 20 21        jr   nz,$233C
231b: 79           ld   a,c
231c: e6 1e        and  $1E
231e: 5f           ld   e,a
231f: 16 00        ld   d,$00
2321: 21 35 24     ld   hl,$2435
2324: 19           add  hl,de
2325: 3a 42 c0     ld   a,($C042)
2328: b6           or   (hl)
2329: 32 42 c0     ld   ($C042),a
232c: 23           inc  hl
232d: 7e           ld   a,(hl)
232e: dd 77 08     ld   (ix+$08),a
2331: 21 42 c0     ld   hl,$C042
2334: 7e           ld   a,(hl)
2335: dd 36 10 00  ld   (ix+$10),$00
2339: c3 54 23     jp   $2354
233c: dd 36 08 18  ld   (ix+$08),$18
2340: cd da 5d     call $5DDA
2343: 11 6f 24     ld   de,$246F
2346: 3a ca c0     ld   a,($C0CA)
2349: e6 04        and  $04
234b: ca 7b 03     jp   z,$037B
234e: 11 7e 24     ld   de,$247E
2351: c3 7b 03     jp   $037B
2354: cb 4f        bit  1,a
2356: 28 10        jr   z,$2368
2358: 11 6f 24     ld   de,$246F
235b: dd 7e 10     ld   a,(ix+$10)
235e: fe 30        cp   $30
2360: da 7b 03     jp   c,$037B
2363: cb 8e        res  1,(hl)
2365: c3 7b 03     jp   $037B
2368: 07           rlca
2369: 30 19        jr   nc,$2384
236b: dd 7e 10     ld   a,(ix+$10)
236e: fe 1f        cp   $1F
2370: 38 02        jr   c,$2374
2372: cb be        res  7,(hl)
2374: cd fa 20     call $20FA
2377: dd 7e 08     ld   a,(ix+$08)
237a: b7           or   a
237b: c4 da 5d     call nz,$5DDA
237e: 11 e4 24     ld   de,$24E4
2381: c3 7b 03     jp   $037B
2384: 11 5d 24     ld   de,$245D
2387: 0e 42        ld   c,$42
2389: 07           rlca
238a: 38 0d        jr   c,$2399
238c: 11 63 24     ld   de,$2463
238f: 0e 22        ld   c,$22
2391: 07           rlca
2392: 38 05        jr   c,$2399
2394: 11 69 24     ld   de,$2469
2397: 0e 12        ld   c,$12
2399: 21 04 00     ld   hl,$0004
239c: 19           add  hl,de
239d: dd 7e 02     ld   a,(ix+$02)
23a0: 86           add  a,(hl)
23a1: fd 77 02     ld   (iy+$02),a
23a4: 23           inc  hl
23a5: dd 7e 05     ld   a,(ix+$05)
23a8: 86           add  a,(hl)
23a9: fd 77 05     ld   (iy+$05),a
23ac: 21 42 c0     ld   hl,$C042
23af: dd 7e 10     ld   a,(ix+$10)
23b2: fe 18        cp   $18
23b4: 38 08        jr   c,$23BE
23b6: 79           ld   a,c
23b7: ae           xor  (hl)
23b8: 77           ld   (hl),a
23b9: 3e 17        ld   a,$17
23bb: c3 d1 23     jp   $23D1
23be: fe 08        cp   $08
23c0: 20 07        jr   nz,$23C9
23c2: fd 36 06 80  ld   (iy+$06),$80
23c6: c3 d1 23     jp   $23D1
23c9: fe 10        cp   $10
23cb: 20 04        jr   nz,$23D1
23cd: fd 36 06 e0  ld   (iy+$06),$E0
23d1: d6 08        sub  $08
23d3: fe 08        cp   $08
23d5: 30 02        jr   nc,$23D9
23d7: 13           inc  de
23d8: 13           inc  de
23d9: eb           ex   de,hl
23da: 5e           ld   e,(hl)
23db: 23           inc  hl
23dc: 56           ld   d,(hl)
23dd: cd 7b 03     call $037B
23e0: dd 7e 10     ld   a,(ix+$10)
23e3: b7           or   a
23e4: c0           ret  nz
23e5: 3e 07        ld   a,$07
23e7: c3 a3 07     jp   $07A3
23ea: dd 6e 11     ld   l,(ix+$11)
23ed: dd 66 12     ld   h,(ix+$12)
23f0: e5           push hl
23f1: fd e1        pop  iy
23f3: dd cb 06 6e  bit  5,(ix+$06)
23f7: 20 38        jr   nz,$2431
23f9: 11 70 00     ld   de,$0070
23fc: 21 42 c0     ld   hl,$C042
23ff: cd 5e 4c     call $4C5E
2402: 30 0c        jr   nc,$2410
2404: dd cb 06 ee  set  5,(ix+$06)
2408: fd 36 06 00  ld   (iy+$06),$00
240c: d1           pop  de
240d: c3 90 4f     jp   $4F90
2410: dd 7e 02     ld   a,(ix+$02)
2413: dd cb 06 76  bit  6,(ix+$06)
2417: 28 09        jr   z,$2422
2419: dd cb 06 b6  res  6,(ix+$06)
241d: c6 03        add  a,$03
241f: dd 77 02     ld   (ix+$02),a
2422: c6 08        add  a,$08
2424: fe 9d        cp   $9D
2426: da bf 5d     jp   c,$5DBF
2429: d1           pop  de
242a: fd 36 06 00  ld   (iy+$06),$00
242e: c3 da 6e     jp   $6EDA
2431: d1           pop  de
2432: c3 c9 6e     jp   $6EC9
2435: 20 18        jr   nz,$244F
2437: 40           ld   b,b
2438: 18 40        jr   $247A
243a: 18 10        jr   $244C
243c: 18 10        jr   $244E
243e: 18 40        jr   $2480
2440: 18 10        jr   $2452
2442: 18 80        jr   $23C4
2444: 00           nop
2445: 02           ld   (bc),a
2446: 18 40        jr   $2488
2448: 18 40        jr   $248A
244a: 18 20        jr   $246C
244c: 18 20        jr   $246E
244e: 18 10        jr   $2460
2450: 18 10        jr   $2462
2452: 18 20        jr   $2474
2454: 18 80        jr   $23D6
2456: 00           nop
2457: 80           add  a,b
2458: 18 40        jr   $249A
245a: 18 20        jr   $247C
245c: 18 7e        jr   $24DC
245e: 24           inc  h
245f: 8d           adc  a,l
2460: 24           inc  h
2461: ed           db   $ed
2462: 09           add  hl,bc
2463: c2 24 d1     jp   nz,$D124
2466: 24           inc  h
2467: ed           db   $ed
2468: 09           add  hl,bc
2469: a0           and  b
246a: 24           inc  h
246b: af           xor  a
246c: 24           inc  h
246d: ed           db   $ed
246e: ff           rst  $38
246f: fc 0c 04     call m,$040C
2472: 68           ld   l,b
2473: 6a           ld   l,d
2474: 6c           ld   l,h
2475: 6e           ld   l,(hl)
2476: 04           inc  b
2477: 0c           inc  c
2478: 04           inc  b
2479: 69           ld   l,c
247a: 6b           ld   l,e
247b: 6d           ld   l,l
247c: 6f           ld   l,a
247d: 81           add  a,c
247e: fc 0c 04     call m,$040C
2481: 68           ld   l,b
2482: 6a           ld   l,d
2483: 70           ld   (hl),b
2484: 72           ld   (hl),d
2485: 04           inc  b
2486: 0c           inc  c
2487: 04           inc  b
2488: 69           ld   l,c
2489: 6b           ld   l,e
248a: 71           ld   (hl),c
248b: 73           ld   (hl),e
248c: 81           add  a,c
248d: f0           ret  p
248e: 08           ex   af,af'
248f: 01 86 f8     ld   bc,$F886
2492: 0c           inc  c
2493: 04           inc  b
2494: 82           add  a,d
2495: 84           add  a,h
2496: 6c           ld   l,h
2497: 6e           ld   l,(hl)
2498: 00           nop
2499: 0c           inc  c
249a: 04           inc  b
249b: 83           add  a,e
249c: 85           add  a,l
249d: 6d           ld   l,l
249e: 6f           ld   l,a
249f: 80           add  a,b
24a0: f8           ret  m
24a1: 0c           inc  c
24a2: 04           inc  b
24a3: 68           ld   l,b
24a4: 78           ld   a,b
24a5: 74           ld   (hl),h
24a6: 76           halt
24a7: 00           nop
24a8: 0c           inc  c
24a9: 04           inc  b
24aa: 69           ld   l,c
24ab: 79           ld   a,c
24ac: 75           ld   (hl),l
24ad: 77           ld   (hl),a
24ae: 81           add  a,c
24af: f0           ret  p
24b0: 00           nop
24b1: 01 7a f8     ld   bc,$F87A
24b4: 0c           inc  c
24b5: 04           inc  b
24b6: 68           ld   l,b
24b7: 7b           ld   a,e
24b8: 81           add  a,c
24b9: 76           halt
24ba: 00           nop
24bb: 0c           inc  c
24bc: 04           inc  b
24bd: 69           ld   l,c
24be: 6b           ld   l,e
24bf: 75           ld   (hl),l
24c0: 77           ld   (hl),a
24c1: 80           add  a,b
24c2: f8           ret  m
24c3: 0c           inc  c
24c4: 04           inc  b
24c5: 87           add  a,a
24c6: 89           adc  a,c
24c7: 8b           adc  a,e
24c8: 8d           adc  a,l
24c9: 00           nop
24ca: 0c           inc  c
24cb: 04           inc  b
24cc: 88           adc  a,b
24cd: 8a           adc  a,d
24ce: 8c           adc  a,h
24cf: 8e           adc  a,(hl)
24d0: 81           add  a,c
24d1: f0           ret  p
24d2: 08           ex   af,af'
24d3: 01 91 f8     ld   bc,$F891
24d6: 0c           inc  c
24d7: 04           inc  b
24d8: 87           add  a,a
24d9: 8f           adc  a,a
24da: 90           sub  b
24db: 8d           adc  a,l
24dc: 00           nop
24dd: 0c           inc  c
24de: 04           inc  b
24df: 88           adc  a,b
24e0: 8a           adc  a,d
24e1: 8c           adc  a,h
24e2: 8e           adc  a,(hl)
24e3: 80           add  a,b
24e4: fc 0c 03     call m,$030C
24e7: 87           add  a,a
24e8: 89           adc  a,c
24e9: 92           sub  d
24ea: 04           inc  b
24eb: 0c           inc  c
24ec: 03           inc  bc
24ed: 88           adc  a,b
24ee: 8a           adc  a,d
24ef: 93           sub  e
24f0: 83           add  a,e
24f1: cd 4d 25     call $254D
24f4: cd 6b 5d     call $5D6B
24f7: 38 46        jr   c,$253F
24f9: dd 36 01 00  ld   (ix+$01),$00
24fd: dd 36 04 00  ld   (ix+$04),$00
2501: dd 36 06 e0  ld   (ix+$06),$E0
2505: 3e 03        ld   a,$03
2507: dd 36 0b 08  ld   (ix+$0b),$08
250b: dd 77 0c     ld   (ix+$0c),a
250e: dd 77 0d     ld   (ix+$0d),a
2511: dd 77 0e     ld   (ix+$0e),a
2514: dd e5        push ix
2516: d1           pop  de
2517: dd 2a 43 c0  ld   ix,($C043)
251b: 21 42 c0     ld   hl,$C042
251e: 3a 3f c2     ld   a,($C23F)
2521: fe 58        cp   $58
2523: 3e 10        ld   a,$10
2525: 30 0b        jr   nc,$2532
2527: 3a ca c0     ld   a,($C0CA)
252a: e6 03        and  $03
252c: 3e 10        ld   a,$10
252e: 20 02        jr   nz,$2532
2530: 3e 80        ld   a,$80
2532: b6           or   (hl)
2533: 77           ld   (hl),a
2534: dd 36 10 ff  ld   (ix+$10),$FF
2538: dd 73 11     ld   (ix+$11),e
253b: dd 72 12     ld   (ix+$12),d
253e: c9           ret
253f: dd 2a 43 c0  ld   ix,($C043)
2543: dd 36 06 00  ld   (ix+$06),$00
2547: 3a 41 c0     ld   a,($C041)
254a: c3 8a 04     jp   $048A
254d: dd 36 01 00  ld   (ix+$01),$00
2551: dd 36 02 94  ld   (ix+$02),$94
2555: dd 36 03 08  ld   (ix+$03),$08
2559: dd 36 04 00  ld   (ix+$04),$00
255d: dd 36 05 1c  ld   (ix+$05),$1C
2561: dd 36 06 80  ld   (ix+$06),$80
2565: dd 36 07 00  ld   (ix+$07),$00
2569: dd 36 08 18  ld   (ix+$08),$18
256d: 11 9b 5f     ld   de,$5F9B
2570: dd 73 09     ld   (ix+$09),e
2573: dd 72 0a     ld   (ix+$0a),d
2576: dd 36 0b 05  ld   (ix+$0b),$05
257a: dd 36 0c 06  ld   (ix+$0c),$06
257e: dd 36 0d 0f  ld   (ix+$0d),$0F
2582: dd 36 0e 0f  ld   (ix+$0e),$0F
2586: dd 36 1a 0b  ld   (ix+$1a),$0B
258a: c9           ret
258b: cd 4d 25     call $254D
258e: dd 36 03 88  ld   (ix+$03),$88
2592: dd 36 05 20  ld   (ix+$05),$20
2596: dd 36 1c 80  ld   (ix+$1c),$80
259a: dd 36 1d 00  ld   (ix+$1d),$00
259e: cd 9b 61     call $619B
25a1: 11 a7 25     ld   de,$25A7
25a4: c3 7b 03     jp   $037B
25a7: fc 0c 04     call m,$040C
25aa: 04           inc  b
25ab: 06 08        ld   b,$08
25ad: 0a           ld   a,(bc)
25ae: 04           inc  b
25af: 0c           inc  c
25b0: 04           inc  b
25b1: 05           dec  b
25b2: 07           rlca
25b3: 09           add  hl,bc
25b4: 0b           dec  bc
25b5: 80           add  a,b
25b6: 3a 73 c2     ld   a,($C273)
25b9: b7           or   a
25ba: 28 06        jr   z,$25C2
25bc: 3a 41 c0     ld   a,($C041)
25bf: c3 8a 04     jp   $048A
25c2: 32 34 c2     ld   ($C234),a
25c5: 3c           inc  a
25c6: 32 42 c0     ld   ($C042),a
25c9: 32 75 c2     ld   ($C275),a
25cc: dd 36 0c 00  ld   (ix+$0c),$00
25d0: dd 36 0d 02  ld   (ix+$0d),$02
25d4: dd 36 0e 02  ld   (ix+$0e),$02
25d8: 3e 0b        ld   a,$0B
25da: cd a3 07     call $07A3
25dd: c3 92 26     jp   $2692
25e0: dd 21 6d c2  ld   ix,$C26D
25e4: 3a 42 c0     ld   a,($C042)
25e7: b7           or   a
25e8: 28 cc        jr   z,$25B6
25ea: 2a 43 c0     ld   hl,($C043)
25ed: dd 46 08     ld   b,(ix+$08)
25f0: 48           ld   c,b
25f1: 3e 2d        ld   a,$2D
25f3: 2b           dec  hl
25f4: 77           ld   (hl),a
25f5: 23           inc  hl
25f6: 77           ld   (hl),a
25f7: 23           inc  hl
25f8: 10 fc        djnz $25F6
25fa: 41           ld   b,c
25fb: 3e 28        ld   a,$28
25fd: 2a 43 c0     ld   hl,($C043)
2600: cb dc        set  3,h
2602: 77           ld   (hl),a
2603: 23           inc  hl
2604: 10 fc        djnz $2602
2606: 3a 42 c0     ld   a,($C042)
2609: fe 01        cp   $01
260b: 20 4f        jr   nz,$265C
260d: 3a 4e c2     ld   a,($C24E)
2610: fe 02        cp   $02
2612: 20 43        jr   nz,$2657
2614: 3a 30 c2     ld   a,($C230)
2617: e6 10        and  $10
2619: 28 3c        jr   z,$2657
261b: dd 34 09     inc  (ix+$09)
261e: 3a 76 c2     ld   a,($C276)
2621: e6 07        and  $07
2623: 20 1e        jr   nz,$2643
2625: 3a 37 c2     ld   a,($C237)
2628: 3d           dec  a
2629: cd 2e 09     call $092E
262c: 3a 76 c2     ld   a,($C276)
262f: e6 0f        and  $0F
2631: 3e 0b        ld   a,$0B
2633: cc a3 07     call z,$07A3
2636: 3a 37 c2     ld   a,($C237)
2639: e6 7f        and  $7F
263b: 20 06        jr   nz,$2643
263d: 32 4e c2     ld   ($C24E),a
2640: c3 57 26     jp   $2657
2643: 3a ca c0     ld   a,($C0CA)
2646: e6 03        and  $03
2648: cc 6c 1d     call z,$1D6C
264b: dd cb 06 76  bit  6,(ix+$06)
264f: 20 41        jr   nz,$2692
2651: dd 34 08     inc  (ix+$08)
2654: c3 92 26     jp   $2692
2657: 3e 02        ld   a,$02
2659: 32 42 c0     ld   ($C042),a
265c: 3a 6f c2     ld   a,($C26F)
265f: c6 04        add  a,$04
2661: 32 6f c2     ld   ($C26F),a
2664: 2a 43 c0     ld   hl,($C043)
2667: 23           inc  hl
2668: 22 43 c0     ld   ($C043),hl
266b: 3a 42 c0     ld   a,($C042)
266e: fe 02        cp   $02
2670: 20 10        jr   nz,$2682
2672: 7d           ld   a,l
2673: e6 3f        and  $3F
2675: dd 86 08     add  a,(ix+$08)
2678: fe 25        cp   $25
267a: da 09 27     jp   c,$2709
267d: 3e 03        ld   a,$03
267f: 32 42 c0     ld   ($C042),a
2682: dd 35 08     dec  (ix+$08)
2685: c2 09 27     jp   nz,$2709
2688: dd 36 06 00  ld   (ix+$06),$00
268c: 3a 41 c0     ld   a,($C041)
268f: c3 8a 04     jp   $048A
2692: 21 a0 21     ld   hl,$21A0
2695: cd 40 1f     call $1F40
2698: dd 72 02     ld   (ix+$02),d
269b: dd 74 05     ld   (ix+$05),h
269e: 5c           ld   e,h
269f: db 00        in   a,($00)
26a1: cb 4f        bit  1,a
26a3: 28 fa        jr   z,$269F
26a5: 3e 38        ld   a,$38
26a7: d5           push de
26a8: cd 8d 10     call $108D
26ab: d1           pop  de
26ac: 32 03 e8     ld   ($E803),a
26af: db 00        in   a,($00)
26b1: cb 4f        bit  1,a
26b3: 28 fa        jr   z,$26AF
26b5: 7b           ld   a,e
26b6: d5           push de
26b7: cd 8d 10     call $108D
26ba: d1           pop  de
26bb: 32 03 e8     ld   ($E803),a
26be: db 00        in   a,($00)
26c0: cb 4f        bit  1,a
26c2: 28 fa        jr   z,$26BE
26c4: 7a           ld   a,d
26c5: cd 8d 10     call $108D
26c8: 32 03 e8     ld   ($E803),a
26cb: db 00        in   a,($00)
26cd: cb 57        bit  2,a
26cf: 20 fa        jr   nz,$26CB
26d1: 00           nop
26d2: 00           nop
26d3: 00           nop
26d4: 00           nop
26d5: 00           nop
26d6: 00           nop
26d7: 00           nop
26d8: 00           nop
26d9: 3a 03 e8     ld   a,($E803)
26dc: 6f           ld   l,a
26dd: db 00        in   a,($00)
26df: cb 57        bit  2,a
26e1: 20 fa        jr   nz,$26DD
26e3: 00           nop
26e4: 00           nop
26e5: 00           nop
26e6: 00           nop
26e7: 00           nop
26e8: 00           nop
26e9: 00           nop
26ea: 00           nop
26eb: 3a 03 e8     ld   a,($E803)
26ee: 67           ld   h,a
26ef: ed 5b f0 c1  ld   de,($C1F0)
26f3: 19           add  hl,de
26f4: 22 43 c0     ld   ($C043),hl
26f7: 7d           ld   a,l
26f8: e6 3f        and  $3F
26fa: dd 86 08     add  a,(ix+$08)
26fd: d6 24        sub  $24
26ff: 38 08        jr   c,$2709
2701: 4f           ld   c,a
2702: 3a 75 c2     ld   a,($C275)
2705: 91           sub  c
2706: 32 75 c2     ld   ($C275),a
2709: 3a 34 c2     ld   a,($C234)
270c: b7           or   a
270d: 28 1c        jr   z,$272B
270f: c6 04        add  a,$04
2711: e6 fc        and  $FC
2713: 0f           rrca
2714: 0f           rrca
2715: 4f           ld   c,a
2716: 7d           ld   a,l
2717: e6 3f        and  $3F
2719: dd 86 08     add  a,(ix+$08)
271c: 91           sub  c
271d: 38 0c        jr   c,$272B
271f: 4f           ld   c,a
2720: 3a 75 c2     ld   a,($C275)
2723: 91           sub  c
2724: 32 75 c2     ld   ($C275),a
2727: 38 43        jr   c,$276C
2729: 28 41        jr   z,$276C
272b: af           xor  a
272c: 32 34 c2     ld   ($C234),a
272f: dd 36 06 80  ld   (ix+$06),$80
2733: dd 34 0a     inc  (ix+$0a)
2736: 3a 77 c2     ld   a,($C277)
2739: e6 03        and  $03
273b: 3e 80        ld   a,$80
273d: 20 01        jr   nz,$2740
273f: 3c           inc  a
2740: 32 74 c2     ld   ($C274),a
2743: 3a 75 c2     ld   a,($C275)
2746: 47           ld   b,a
2747: 07           rlca
2748: 07           rlca
2749: 32 78 c2     ld   ($C278),a
274c: cb dc        set  3,h
274e: 48           ld   c,b
274f: 3e 84        ld   a,$84
2751: 77           ld   (hl),a
2752: 23           inc  hl
2753: 10 fc        djnz $2751
2755: 2a 43 c0     ld   hl,($C043)
2758: 41           ld   b,c
2759: 11 41 40     ld   de,$4041
275c: 3a ca c0     ld   a,($C0CA)
275f: 4f           ld   c,a
2760: 72           ld   (hl),d
2761: 79           ld   a,c
2762: e6 03        and  $03
2764: 20 01        jr   nz,$2767
2766: 73           ld   (hl),e
2767: 23           inc  hl
2768: 0d           dec  c
2769: 10 f5        djnz $2760
276b: c9           ret
276c: dd 36 06 00  ld   (ix+$06),$00
2770: 3a 41 c0     ld   a,($C041)
2773: c3 8a 04     jp   $048A
2776: 21 35 28     ld   hl,$2835
2779: 11 7d c2     ld   de,$C27D
277c: 01 0f 00     ld   bc,$000F
277f: ed b0        ldir
2781: ed 5f        ld   a,r
2783: e6 01        and  $01
2785: f6 80        or   $80
2787: 32 83 c2     ld   ($C283),a
278a: 11 4a 28     ld   de,$284A
278d: c3 b6 27     jp   $27B6
2790: dd 21 7d c2  ld   ix,$C27D
2794: 3a 83 c2     ld   a,($C283)
2797: b7           or   a
2798: 28 dc        jr   z,$2776
279a: dd cb 06 76  bit  6,(ix+$06)
279e: 20 54        jr   nz,$27F4
27a0: 3a 7f c2     ld   a,($C27F)
27a3: c6 08        add  a,$08
27a5: fe 9c        cp   $9C
27a7: 30 7f        jr   nc,$2828
27a9: cd bf 5d     call $5DBF
27ac: 21 42 c0     ld   hl,$C042
27af: 35           dec  (hl)
27b0: 20 12        jr   nz,$27C4
27b2: ed 5b 43 c0  ld   de,($C043)
27b6: 1a           ld   a,(de)
27b7: 32 85 c2     ld   ($C285),a
27ba: 13           inc  de
27bb: 1a           ld   a,(de)
27bc: 32 42 c0     ld   ($C042),a
27bf: 13           inc  de
27c0: ed 53 43 c0  ld   ($C043),de
27c4: 3a ca c0     ld   a,($C0CA)
27c7: 4f           ld   c,a
27c8: e6 3f        and  $3F
27ca: 3a 83 c2     ld   a,($C283)
27cd: 20 07        jr   nz,$27D6
27cf: 3c           inc  a
27d0: fe 83        cp   $83
27d2: 38 02        jr   c,$27D6
27d4: 3e 80        ld   a,$80
27d6: 32 83 c2     ld   ($C283),a
27d9: e6 03        and  $03
27db: 07           rlca
27dc: 6f           ld   l,a
27dd: 79           ld   a,c
27de: e6 04        and  $04
27e0: 0f           rrca
27e1: 0f           rrca
27e2: 85           add  a,l
27e3: 6f           ld   l,a
27e4: 26 00        ld   h,$00
27e6: 11 44 28     ld   de,$2844
27e9: 19           add  hl,de
27ea: 7e           ld   a,(hl)
27eb: 32 7d c2     ld   ($C27D),a
27ee: cd da 5d     call $5DDA
27f1: c3 4a 03     jp   $034A
27f4: 3a 83 c2     ld   a,($C283)
27f7: e6 03        and  $03
27f9: 3c           inc  a
27fa: fe 03        cp   $03
27fc: 38 17        jr   c,$2815
27fe: 3a 35 c2     ld   a,($C235)
2801: fe 04        cp   $04
2803: 30 07        jr   nc,$280C
2805: 3c           inc  a
2806: cd f7 08     call $08F7
2809: c3 1d 28     jp   $281D
280c: 11 00 03     ld   de,$0300
280f: cd d4 02     call $02D4
2812: c3 1d 28     jp   $281D
2815: 32 4e c2     ld   ($C24E),a
2818: 3e a0        ld   a,$A0
281a: cd 2e 09     call $092E
281d: 3e 04        ld   a,$04
281f: cd a3 07     call $07A3
2822: 11 17 00     ld   de,$0017
2825: cd d4 02     call $02D4
2828: dd 36 06 00  ld   (ix+$06),$00
282c: 3a 41 c0     ld   a,($C041)
282f: cd 8a 04     call $048A
2832: c3 1a 04     jp   $041A
2835: 00           nop
2836: 00           nop
2837: 90           sub  b
2838: 0e 00        ld   c,$00
283a: 40           ld   b,b
283b: 80           add  a,b
283c: 00           nop
283d: 00           nop
283e: fb           ei
283f: 5e           ld   e,(hl)
2840: 04           inc  b
2841: 04           inc  b
2842: 04           inc  b
2843: 04           inc  b
2844: ce cf        adc  a,$CF
2846: cc cd c8     call z,$C8CD
2849: c9           ret
284a: 18 30        jr   $287C
284c: 17           rla
284d: 04           inc  b
284e: 16 04        ld   d,$04
2850: 15           dec  d
2851: 04           inc  b
2852: 14           inc  d
2853: 04           inc  b
2854: 13           inc  de
2855: 04           inc  b
2856: 12           ld   (de),a
2857: 04           inc  b
2858: 11 04 10     ld   de,$1004
285b: 04           inc  b
285c: 0f           rrca
285d: 04           inc  b
285e: 0e 04        ld   c,$04
2860: 0d           dec  c
2861: 04           inc  b
2862: 0c           inc  c
2863: 04           inc  b
2864: 0b           dec  bc
2865: 04           inc  b
2866: 0a           ld   a,(bc)
2867: 04           inc  b
2868: 09           add  hl,bc
2869: 04           inc  b
286a: 08           ex   af,af'
286b: 04           inc  b
286c: 07           rlca
286d: 04           inc  b
286e: 06 04        ld   b,$04
2870: 05           dec  b
2871: 04           inc  b
2872: 04           inc  b
2873: 04           inc  b
2874: 03           inc  bc
2875: 04           inc  b
2876: 02           ld   (bc),a
2877: 04           inc  b
2878: 01 04 00     ld   bc,$0004
287b: 04           inc  b
287c: 1f           rra
287d: 04           inc  b
287e: 1e 04        ld   e,$04
2880: 1d           dec  e
2881: 04           inc  b
2882: 1c           inc  e
2883: 04           inc  b
2884: 1b           dec  de
2885: 04           inc  b
2886: 1a           ld   a,(de)
2887: 04           inc  b
2888: 19           add  hl,de
2889: 04           inc  b
288a: 18 40        jr   $28CC
288c: 17           rla
288d: 04           inc  b
288e: 16 04        ld   d,$04
2890: 15           dec  d
2891: 04           inc  b
2892: 14           inc  d
2893: 04           inc  b
2894: 13           inc  de
2895: 04           inc  b
2896: 12           ld   (de),a
2897: 04           inc  b
2898: 11 04 10     ld   de,$1004
289b: 04           inc  b
289c: 0f           rrca
289d: 04           inc  b
289e: 0e 04        ld   c,$04
28a0: 0d           dec  c
28a1: 04           inc  b
28a2: 0c           inc  c
28a3: 04           inc  b
28a4: 0b           dec  bc
28a5: 04           inc  b
28a6: 0a           ld   a,(bc)
28a7: 04           inc  b
28a8: 09           add  hl,bc
28a9: 04           inc  b
28aa: 08           ex   af,af'
28ab: 04           inc  b
28ac: 07           rlca
28ad: 04           inc  b
28ae: 06 04        ld   b,$04
28b0: 05           dec  b
28b1: 04           inc  b
28b2: 04           inc  b
28b3: 04           inc  b
28b4: 03           inc  bc
28b5: 04           inc  b
28b6: 02           ld   (bc),a
28b7: 04           inc  b
28b8: 01 04 00     ld   bc,$0004
28bb: 04           inc  b
28bc: 1f           rra
28bd: 04           inc  b
28be: 1e 04        ld   e,$04
28c0: 1d           dec  e
28c1: 04           inc  b
28c2: 1c           inc  e
28c3: 04           inc  b
28c4: 1b           dec  de
28c5: 04           inc  b
28c6: 1a           ld   a,(de)
28c7: 04           inc  b
28c8: 19           add  hl,de
28c9: 04           inc  b
28ca: 18 ff        jr   $28CB
28cc: 18 ff        jr   $28CD
28ce: 34           inc  (hl)
28cf: 21 8e 2b     ld   hl,$2B8E
28d2: cd 72 2b     call $2B72
28d5: 21 83 2c     ld   hl,$2C83
28d8: cd 5d 2b     call $2B5D
28db: 21 00 00     ld   hl,$0000
28de: 22 3a c2     ld   ($C23A),hl
28e1: cd b4 2f     call $2FB4
28e4: dd 21 67 0b  ld   ix,$0B67
28e8: fd 21 1f 7e  ld   iy,$7E1F
28ec: 06 11        ld   b,$11
28ee: 0e e3        ld   c,$E3
28f0: 79           ld   a,c
28f1: dd 86 89     add  a,(ix-$77)
28f4: fd be 77     cp   (iy+$77)
28f7: 20 07        jr   nz,$2900
28f9: dd 23        inc  ix
28fb: fd 23        inc  iy
28fd: 10 f1        djnz $28F0
28ff: c9           ret
2900: 0e 64        ld   c,$64
2902: 06 00        ld   b,$00
2904: dd 21 ab c1  ld   ix,$C1AB
2908: dd 09        add  ix,bc
290a: dd 71 ce     ld   (ix-$32),c
290d: c9           ret
290e: dd 21 cd c3  ld   ix,$C3CD
2912: 21 42 c0     ld   hl,$C042
2915: cb 5e        bit  3,(hl)
2917: fd 21 cd c3  ld   iy,$C3CD
291b: 28 04        jr   z,$2921
291d: fd 21 d5 c3  ld   iy,$C3D5
2921: cb 46        bit  0,(hl)
2923: 28 a9        jr   z,$28CE
2925: cb 6e        bit  5,(hl)
2927: c2 04 4f     jp   nz,$4F04
292a: cd 08 2a     call $2A08
292d: 30 0d        jr   nc,$293C
292f: 11 00 05     ld   de,$0500
2932: cd d4 02     call $02D4
2935: 3e 09        ld   a,$09
2937: 06 01        ld   b,$01
2939: c3 f1 29     jp   $29F1
293c: cd 56 2a     call $2A56
293f: 3a d5 c3     ld   a,($C3D5)
2942: fe 02        cp   $02
2944: 21 42 c0     ld   hl,$C042
2947: 38 0e        jr   c,$2957
2949: cb 5e        bit  3,(hl)
294b: 20 0a        jr   nz,$2957
294d: 7e           ld   a,(hl)
294e: e6 c0        and  $C0
2950: 28 11        jr   z,$2963
2952: 23           inc  hl
2953: 36 02        ld   (hl),$02
2955: 18 0c        jr   $2963
2957: b7           or   a
2958: 20 09        jr   nz,$2963
295a: 3a ca c0     ld   a,($C0CA)
295d: b7           or   a
295e: 20 03        jr   nz,$2963
2960: 23           inc  hl
2961: 36 01        ld   (hl),$01
2963: 2a 3a c2     ld   hl,($C23A)
2966: 7c           ld   a,h
2967: e6 03        and  $03
2969: 67           ld   h,a
296a: 01 01 fc     ld   bc,$FC01
296d: 09           add  hl,bc
296e: 30 05        jr   nc,$2975
2970: 21 43 c0     ld   hl,$C043
2973: 36 02        ld   (hl),$02
2975: 2a 3a c2     ld   hl,($C23A)
2978: cb 64        bit  4,h
297a: 28 07        jr   z,$2983
297c: 21 43 c0     ld   hl,$C043
297f: 36 03        ld   (hl),$03
2981: 18 04        jr   $2987
2983: 23           inc  hl
2984: 22 3a c2     ld   ($C23A),hl
2987: fd 7e 14     ld   a,(iy+$14)
298a: b7           or   a
298b: cc 93 2a     call z,$2A93
298e: 3e 7e        ld   a,$7E
2990: 08           ex   af,af'
2991: 21 da a0     ld   hl,$A0DA
2994: d9           exx
2995: 06 28        ld   b,$28
2997: 21 42 c0     ld   hl,$C042
299a: cb 4e        bit  1,(hl)
299c: 28 09        jr   z,$29A7
299e: 7e           ld   a,(hl)
299f: e6 c0        and  $C0
29a1: 28 04        jr   z,$29A7
29a3: 3e 02        ld   a,$02
29a5: 18 03        jr   $29AA
29a7: fd 7e 16     ld   a,(iy+$16)
29aa: cb 2f        sra  a
29ac: 67           ld   h,a
29ad: 2e 00        ld   l,$00
29af: cb 1d        rr   l
29b1: ed 5b ce c3  ld   de,($C3CE)
29b5: 19           add  hl,de
29b6: 08           ex   af,af'
29b7: bc           cp   h
29b8: 3a 42 c0     ld   a,($C042)
29bb: 30 06        jr   nc,$29C3
29bd: e6 02        and  $02
29bf: 20 0e        jr   nz,$29CF
29c1: 18 09        jr   $29CC
29c3: f6 02        or   $02
29c5: 32 42 c0     ld   ($C042),a
29c8: 7c           ld   a,h
29c9: b8           cp   b
29ca: 38 03        jr   c,$29CF
29cc: 22 ce c3     ld   ($C3CE),hl
29cf: fd 7e 15     ld   a,(iy+$15)
29d2: cb 2f        sra  a
29d4: 67           ld   h,a
29d5: 2e 00        ld   l,$00
29d7: cb 1d        rr   l
29d9: ed 5b d1 c3  ld   de,($C3D1)
29dd: 19           add  hl,de
29de: 22 d1 c3     ld   ($C3D1),hl
29e1: fd 35 14     dec  (iy+$14)
29e4: d9           exx
29e5: fd 5e 17     ld   e,(iy+$17)
29e8: 16 00        ld   d,$00
29ea: 19           add  hl,de
29eb: 5e           ld   e,(hl)
29ec: 23           inc  hl
29ed: 56           ld   d,(hl)
29ee: c3 7b 03     jp   $037B
29f1: 32 1d c2     ld   ($C21D),a
29f4: 78           ld   a,b
29f5: 32 20 c2     ld   ($C220),a
29f8: 21 00 00     ld   hl,$0000
29fb: 22 eb c3     ld   ($C3EB),hl
29fe: dd 36 03 c4  ld   (ix+$03),$C4
2a02: 21 42 c0     ld   hl,$C042
2a05: cb ee        set  5,(hl)
2a07: c9           ret
2a08: 21 d3 c3     ld   hl,$C3D3
2a0b: 7e           ld   a,(hl)
2a0c: e6 40        and  $40
2a0e: 20 0a        jr   nz,$2A1A
2a10: 21 42 c0     ld   hl,$C042
2a13: cb a6        res  4,(hl)
2a15: cb be        res  7,(hl)
2a17: cb b6        res  6,(hl)
2a19: c9           ret
2a1a: cb b6        res  6,(hl)
2a1c: 23           inc  hl
2a1d: 46           ld   b,(hl)
2a1e: 36 00        ld   (hl),$00
2a20: cb 78        bit  7,b
2a22: cb b8        res  7,b
2a24: 21 42 c0     ld   hl,$C042
2a27: 20 15        jr   nz,$2A3E
2a29: 78           ld   a,b
2a2a: b7           or   a
2a2b: 20 07        jr   nz,$2A34
2a2d: cb f6        set  6,(hl)
2a2f: cb be        res  7,(hl)
2a31: cb a6        res  4,(hl)
2a33: c9           ret
2a34: cb fe        set  7,(hl)
2a36: cb b6        res  6,(hl)
2a38: cb a6        res  4,(hl)
2a3a: 3e 0a        ld   a,$0A
2a3c: 18 10        jr   $2A4E
2a3e: cb e6        set  4,(hl)
2a40: cb be        res  7,(hl)
2a42: cb b6        res  6,(hl)
2a44: 3a cf c3     ld   a,($C3CF)
2a47: c6 fa        add  a,$FA
2a49: 32 34 c2     ld   ($C234),a
2a4c: 3e 17        ld   a,$17
2a4e: c5           push bc
2a4f: cd a3 07     call $07A3
2a52: f1           pop  af
2a53: c3 96 08     jp   $0896
2a56: 3a 42 c0     ld   a,($C042)
2a59: e6 10        and  $10
2a5b: c8           ret  z
2a5c: 3a ca c0     ld   a,($C0CA)
2a5f: 0f           rrca
2a60: d0           ret  nc
2a61: e1           pop  hl
2a62: 3a dc c3     ld   a,($C3DC)
2a65: 06 18        ld   b,$18
2a67: c3 71 1d     jp   $1D71
2a6a: 21 43 c0     ld   hl,$C043
2a6d: 7e           ld   a,(hl)
2a6e: b7           or   a
2a6f: c8           ret  z
2a70: 36 00        ld   (hl),$00
2a72: 4f           ld   c,a
2a73: 3a 41 c0     ld   a,($C041)
2a76: e6 7f        and  $7F
2a78: d6 04        sub  $04
2a7a: 21 6c 51     ld   hl,$516C
2a7d: 20 03        jr   nz,$2A82
2a7f: 21 a7 2c     ld   hl,$2CA7
2a82: 79           ld   a,c
2a83: 3d           dec  a
2a84: 87           add  a,a
2a85: 5f           ld   e,a
2a86: 16 00        ld   d,$00
2a88: 19           add  hl,de
2a89: 5e           ld   e,(hl)
2a8a: 23           inc  hl
2a8b: 56           ld   d,(hl)
2a8c: 21 42 c0     ld   hl,$C042
2a8f: cb de        set  3,(hl)
2a91: eb           ex   de,hl
2a92: c9           ret
2a93: fd 5e 12     ld   e,(iy+$12)
2a96: fd 56 13     ld   d,(iy+$13)
2a99: 1a           ld   a,(de)
2a9a: fe 80        cp   $80
2a9c: ca c3 2a     jp   z,$2AC3
2a9f: fe 83        cp   $83
2aa1: ca 52 2b     jp   z,$2B52
2aa4: fe 81        cp   $81
2aa6: ca 36 2b     jp   z,$2B36
2aa9: fe 82        cp   $82
2aab: ca 0f 2b     jp   z,$2B0F
2aae: fd 77 14     ld   (iy+$14),a
2ab1: 13           inc  de
2ab2: 1a           ld   a,(de)
2ab3: fd 77 15     ld   (iy+$15),a
2ab6: 13           inc  de
2ab7: 1a           ld   a,(de)
2ab8: fd 77 16     ld   (iy+$16),a
2abb: 13           inc  de
2abc: fd 73 12     ld   (iy+$12),e
2abf: fd 72 13     ld   (iy+$13),d
2ac2: c9           ret
2ac3: 3a 42 c0     ld   a,($C042)
2ac6: e6 08        and  $08
2ac8: 20 14        jr   nz,$2ADE
2aca: cd 6a 2a     call $2A6A
2acd: 3a 42 c0     ld   a,($C042)
2ad0: e6 08        and  $08
2ad2: 28 0a        jr   z,$2ADE
2ad4: fd 21 d5 c3  ld   iy,$C3D5
2ad8: cd 5d 2b     call $2B5D
2adb: c3 93 2a     jp   $2A93
2ade: fd 6e 10     ld   l,(iy+$10)
2ae1: fd 66 11     ld   h,(iy+$11)
2ae4: 5e           ld   e,(hl)
2ae5: 23           inc  hl
2ae6: 56           ld   d,(hl)
2ae7: 7a           ld   a,d
2ae8: b3           or   e
2ae9: 20 1a        jr   nz,$2B05
2aeb: eb           ex   de,hl
2aec: 21 42 c0     ld   hl,$C042
2aef: cb 5e        bit  3,(hl)
2af1: 28 09        jr   z,$2AFC
2af3: cb 9e        res  3,(hl)
2af5: fd 21 cd c3  ld   iy,$C3CD
2af9: c3 de 2a     jp   $2ADE
2afc: eb           ex   de,hl
2afd: 23           inc  hl
2afe: 7e           ld   a,(hl)
2aff: 23           inc  hl
2b00: 66           ld   h,(hl)
2b01: 6f           ld   l,a
2b02: 5e           ld   e,(hl)
2b03: 23           inc  hl
2b04: 56           ld   d,(hl)
2b05: 23           inc  hl
2b06: fd 75 10     ld   (iy+$10),l
2b09: fd 74 11     ld   (iy+$11),h
2b0c: c3 99 2a     jp   $2A99
2b0f: 13           inc  de
2b10: 1a           ld   a,(de)
2b11: fd 77 17     ld   (iy+$17),a
2b14: 87           add  a,a
2b15: 4f           ld   c,a
2b16: 06 00        ld   b,$00
2b18: fd 6e 09     ld   l,(iy+$09)
2b1b: fd 66 0a     ld   h,(iy+$0a)
2b1e: 09           add  hl,bc
2b1f: 7e           ld   a,(hl)
2b20: fd 77 0b     ld   (iy+$0b),a
2b23: 23           inc  hl
2b24: 7e           ld   a,(hl)
2b25: fd 77 0c     ld   (iy+$0c),a
2b28: 23           inc  hl
2b29: 7e           ld   a,(hl)
2b2a: fd 77 0d     ld   (iy+$0d),a
2b2d: 23           inc  hl
2b2e: 7e           ld   a,(hl)
2b2f: fd 77 0e     ld   (iy+$0e),a
2b32: 13           inc  de
2b33: c3 99 2a     jp   $2A99
2b36: 13           inc  de
2b37: 1a           ld   a,(de)
2b38: 6f           ld   l,a
2b39: 13           inc  de
2b3a: 1a           ld   a,(de)
2b3b: 67           ld   h,a
2b3c: 13           inc  de
2b3d: 1a           ld   a,(de)
2b3e: 47           ld   b,a
2b3f: c5           push bc
2b40: e5           push hl
2b41: d5           push de
2b42: 4d           ld   c,l
2b43: 44           ld   b,h
2b44: 3e 0e        ld   a,$0E
2b46: cd 60 04     call $0460
2b49: d1           pop  de
2b4a: e1           pop  hl
2b4b: c1           pop  bc
2b4c: 10 f1        djnz $2B3F
2b4e: 13           inc  de
2b4f: c3 99 2a     jp   $2A99
2b52: 13           inc  de
2b53: 1a           ld   a,(de)
2b54: d5           push de
2b55: cd a3 07     call $07A3
2b58: d1           pop  de
2b59: 13           inc  de
2b5a: c3 99 2a     jp   $2A99
2b5d: 5e           ld   e,(hl)
2b5e: 23           inc  hl
2b5f: 56           ld   d,(hl)
2b60: 23           inc  hl
2b61: fd 75 10     ld   (iy+$10),l
2b64: fd 74 11     ld   (iy+$11),h
2b67: fd 73 12     ld   (iy+$12),e
2b6a: fd 72 13     ld   (iy+$13),d
2b6d: fd 36 14 00  ld   (iy+$14),$00
2b71: c9           ret
2b72: 11 cd c3     ld   de,$C3CD
2b75: 01 0f 00     ld   bc,$000F
2b78: ed b0        ldir
2b7a: 21 dd c3     ld   hl,$C3DD
2b7d: 36 00        ld   (hl),$00
2b7f: 11 de c3     ld   de,$C3DE
2b82: 0e 0f        ld   c,$0F
2b84: ed b0        ldir
2b86: 21 31 c2     ld   hl,$C231
2b89: cb fe        set  7,(hl)
2b8b: c3 8d 08     jp   $088D
2b8e: 00           nop
2b8f: 00           nop
2b90: 98           sbc  a,b
2b91: 42           ld   b,d
2b92: 00           nop
2b93: 1c           inc  e
2b94: 80           add  a,b
2b95: 00           nop
2b96: 00           nop
2b97: 9d           sbc  a,l
2b98: 2b           dec  hl
2b99: 00           nop
2b9a: 00           nop
2b9b: 00           nop
2b9c: 00           nop
2b9d: 12           ld   (de),a
2b9e: 04           inc  b
2b9f: 10 10        djnz $2BB1
2ba1: 12           ld   (de),a
2ba2: 04           inc  b
2ba3: 10 10        djnz $2BB5
2ba5: 12           ld   (de),a
2ba6: 04           inc  b
2ba7: 10 10        djnz $2BB9
2ba9: 12           ld   (de),a
2baa: 04           inc  b
2bab: 10 10        djnz $2BBD
2bad: 83           add  a,e
2bae: 13           inc  de
2baf: 82           add  a,d
2bb0: 00           nop
2bb1: 08           ex   af,af'
2bb2: 00           nop
2bb3: 00           nop
2bb4: 82           add  a,d
2bb5: 06 03        ld   b,$03
2bb7: 06 00        ld   b,$00
2bb9: 03           inc  bc
2bba: 05           dec  b
2bbb: 00           nop
2bbc: 03           inc  bc
2bbd: 04           inc  b
2bbe: 00           nop
2bbf: 03           inc  bc
2bc0: 03           inc  bc
2bc1: 00           nop
2bc2: 03           inc  bc
2bc3: 02           ld   (bc),a
2bc4: 00           nop
2bc5: 03           inc  bc
2bc6: 01 00 03     ld   bc,$0300
2bc9: 00           nop
2bca: 00           nop
2bcb: 81           add  a,c
2bcc: 00           nop
2bcd: 00           nop
2bce: 04           inc  b
2bcf: 03           inc  bc
2bd0: ff           rst  $38
2bd1: 00           nop
2bd2: 03           inc  bc
2bd3: fe 00        cp   $00
2bd5: 03           inc  bc
2bd6: fd           db   $fd
2bd7: 00           nop
2bd8: 03           inc  bc
2bd9: fc 00 03     call m,$0300
2bdc: fb           ei
2bdd: 00           nop
2bde: 03           inc  bc
2bdf: fa 00 80     jp   m,$8000
2be2: 82           add  a,d
2be3: 00           nop
2be4: 08           ex   af,af'
2be5: 00           nop
2be6: 00           nop
2be7: 82           add  a,d
2be8: 02           ld   (bc),a
2be9: 08           ex   af,af'
2bea: 00           nop
2beb: 00           nop
2bec: 82           add  a,d
2bed: 00           nop
2bee: 08           ex   af,af'
2bef: 00           nop
2bf0: 00           nop
2bf1: 82           add  a,d
2bf2: 04           inc  b
2bf3: 08           ex   af,af'
2bf4: 00           nop
2bf5: 00           nop
2bf6: 80           add  a,b
2bf7: 82           add  a,d
2bf8: 00           nop
2bf9: 02           ld   (bc),a
2bfa: 00           nop
2bfb: 00           nop
2bfc: 82           add  a,d
2bfd: 02           ld   (bc),a
2bfe: 02           ld   (bc),a
2bff: 00           nop
2c00: 00           nop
2c01: 82           add  a,d
2c02: 00           nop
2c03: 02           ld   (bc),a
2c04: 00           nop
2c05: 00           nop
2c06: 82           add  a,d
2c07: 04           inc  b
2c08: 02           ld   (bc),a
2c09: 00           nop
2c0a: 00           nop
2c0b: 80           add  a,b
2c0c: 82           add  a,d
2c0d: 00           nop
2c0e: 08           ex   af,af'
2c0f: 00           nop
2c10: ff           rst  $38
2c11: 82           add  a,d
2c12: 02           ld   (bc),a
2c13: 08           ex   af,af'
2c14: 00           nop
2c15: ff           rst  $38
2c16: 82           add  a,d
2c17: 00           nop
2c18: 08           ex   af,af'
2c19: 00           nop
2c1a: ff           rst  $38
2c1b: 82           add  a,d
2c1c: 04           inc  b
2c1d: 08           ex   af,af'
2c1e: 00           nop
2c1f: ff           rst  $38
2c20: 80           add  a,b
2c21: 82           add  a,d
2c22: 00           nop
2c23: 02           ld   (bc),a
2c24: 04           inc  b
2c25: 00           nop
2c26: 02           ld   (bc),a
2c27: 03           inc  bc
2c28: 00           nop
2c29: 02           ld   (bc),a
2c2a: 02           ld   (bc),a
2c2b: 00           nop
2c2c: 02           ld   (bc),a
2c2d: 01 00 02     ld   bc,$0200
2c30: 00           nop
2c31: 00           nop
2c32: 02           ld   (bc),a
2c33: ff           rst  $38
2c34: 00           nop
2c35: 02           ld   (bc),a
2c36: fe 00        cp   $00
2c38: 02           ld   (bc),a
2c39: fd           db   $fd
2c3a: 00           nop
2c3b: 02           ld   (bc),a
2c3c: fc 00 82     call m,$8200
2c3f: 02           ld   (bc),a
2c40: 08           ex   af,af'
2c41: 00           nop
2c42: 00           nop
2c43: 82           add  a,d
2c44: 00           nop
2c45: 08           ex   af,af'
2c46: 00           nop
2c47: 00           nop
2c48: 82           add  a,d
2c49: 04           inc  b
2c4a: 20 00        jr   nz,$2C4C
2c4c: 00           nop
2c4d: 80           add  a,b
2c4e: 81           add  a,c
2c4f: 04           inc  b
2c50: 00           nop
2c51: 01 10 00     ld   bc,$0010
2c54: 00           nop
2c55: 80           add  a,b
2c56: 81           add  a,c
2c57: 04           inc  b
2c58: 00           nop
2c59: 01 0a 00     ld   bc,$000A
2c5c: 00           nop
2c5d: 81           add  a,c
2c5e: 04           inc  b
2c5f: 00           nop
2c60: 01 10 00     ld   bc,$0010
2c63: 00           nop
2c64: 80           add  a,b
2c65: 81           add  a,c
2c66: 04           inc  b
2c67: 00           nop
2c68: 01 0a 00     ld   bc,$000A
2c6b: 00           nop
2c6c: 81           add  a,c
2c6d: 04           inc  b
2c6e: 00           nop
2c6f: 01 0a 00     ld   bc,$000A
2c72: 00           nop
2c73: 81           add  a,c
2c74: 04           inc  b
2c75: 00           nop
2c76: 01 10 00     ld   bc,$0010
2c79: 00           nop
2c7a: 80           add  a,b
2c7b: 81           add  a,c
2c7c: 01 86 01     ld   bc,$0186
2c7f: 30 00        jr   nc,$2C81
2c81: 00           nop
2c82: 80           add  a,b
2c83: 0c           inc  c
2c84: 2c           inc  l
2c85: 0c           inc  c
2c86: 2c           inc  l
2c87: 0c           inc  c
2c88: 2c           inc  l
2c89: 7b           ld   a,e
2c8a: 2c           inc  l
2c8b: 0c           inc  c
2c8c: 2c           inc  l
2c8d: 7b           ld   a,e
2c8e: 2c           inc  l
2c8f: e2 2b e2     jp   po,$E22B
2c92: 2b           dec  hl
2c93: e2 2b e2     jp   po,$E22B
2c96: 2b           dec  hl
2c97: 21 2c 4e     ld   hl,$4E2C
2c9a: 2c           inc  l
2c9b: 21 2c 56     ld   hl,$562C
2c9e: 2c           inc  l
2c9f: 21 2c 65     ld   hl,$652C
2ca2: 2c           inc  l
2ca3: 00           nop
2ca4: 00           nop
2ca5: 8f           adc  a,a
2ca6: 2c           inc  l
2ca7: ad           xor  l
2ca8: 2c           inc  l
2ca9: b1           or   c
2caa: 2c           inc  l
2cab: c5           push bc
2cac: 2c           inc  l
2cad: ad           xor  l
2cae: 2b           dec  hl
2caf: 00           nop
2cb0: 00           nop
2cb1: f7           rst  $30
2cb2: 2b           dec  hl
2cb3: f7           rst  $30
2cb4: 2b           dec  hl
2cb5: f7           rst  $30
2cb6: 2b           dec  hl
2cb7: f7           rst  $30
2cb8: 2b           dec  hl
2cb9: f7           rst  $30
2cba: 2b           dec  hl
2cbb: f7           rst  $30
2cbc: 2b           dec  hl
2cbd: f7           rst  $30
2cbe: 2b           dec  hl
2cbf: f7           rst  $30
2cc0: 2b           dec  hl
2cc1: 7b           ld   a,e
2cc2: 2c           inc  l
2cc3: 00           nop
2cc4: 00           nop
2cc5: ad           xor  l
2cc6: 2b           dec  hl
2cc7: 0c           inc  c
2cc8: 2c           inc  l
2cc9: f7           rst  $30
2cca: 2b           dec  hl
2ccb: f7           rst  $30
2ccc: 2b           dec  hl
2ccd: f7           rst  $30
2cce: 2b           dec  hl
2ccf: f7           rst  $30
2cd0: 2b           dec  hl
2cd1: f7           rst  $30
2cd2: 2b           dec  hl
2cd3: f7           rst  $30
2cd4: 2b           dec  hl
2cd5: f7           rst  $30
2cd6: 2b           dec  hl
2cd7: f7           rst  $30
2cd8: 2b           dec  hl
2cd9: 4e           ld   c,(hl)
2cda: 2c           inc  l
2cdb: 7b           ld   a,e
2cdc: 2c           inc  l
2cdd: 00           nop
2cde: 00           nop
2cdf: cd e1 2e     call $2EE1
2ce2: 3a 41 c0     ld   a,($C041)
2ce5: e6 7f        and  $7F
2ce7: d6 0e        sub  $0E
2ce9: fe 04        cp   $04
2ceb: d2 e9 2d     jp   nc,$2DE9
2cee: 87           add  a,a
2cef: 5f           ld   e,a
2cf0: 16 00        ld   d,$00
2cf2: 21 d9 2e     ld   hl,$2ED9
2cf5: 19           add  hl,de
2cf6: 7e           ld   a,(hl)
2cf7: dd 77 14     ld   (ix+$14),a
2cfa: 23           inc  hl
2cfb: 7e           ld   a,(hl)
2cfc: dd 77 15     ld   (ix+$15),a
2cff: cd 34 2e     call $2E34
2d02: dd 7e 0f     ld   a,(ix+$0f)
2d05: dd 77 17     ld   (ix+$17),a
2d08: c6 0a        add  a,$0A
2d0a: dd 77 0f     ld   (ix+$0f),a
2d0d: 21 d5 c3     ld   hl,$C3D5
2d10: 34           inc  (hl)
2d11: c9           ret
2d12: 21 42 c0     ld   hl,$C042
2d15: cb 66        bit  4,(hl)
2d17: c2 db 2d     jp   nz,$2DDB
2d1a: dd cb 06 76  bit  6,(ix+$06)
2d1e: 28 21        jr   z,$2D41
2d20: dd 7e 07     ld   a,(ix+$07)
2d23: b7           or   a
2d24: c2 c9 2d     jp   nz,$2DC9
2d27: cd f3 2d     call $2DF3
2d2a: cd e1 2d     call $2DE1
2d2d: dd 5e 01     ld   e,(ix+$01)
2d30: dd 56 02     ld   d,(ix+$02)
2d33: dd 6e 04     ld   l,(ix+$04)
2d36: dd 66 05     ld   h,(ix+$05)
2d39: cd 36 62     call $6236
2d3c: 3e 0f        ld   a,$0F
2d3e: c3 a3 07     jp   $07A3
2d41: 3a 31 c2     ld   a,($C231)
2d44: 07           rlca
2d45: d2 c9 2d     jp   nc,$2DC9
2d48: cb 6e        bit  5,(hl)
2d4a: 20 27        jr   nz,$2D73
2d4c: dd 6e 14     ld   l,(ix+$14)
2d4f: dd 66 15     ld   h,(ix+$15)
2d52: cd a0 2e     call $2EA0
2d55: 38 0c        jr   c,$2D63
2d57: cd ea 5c     call $5CEA
2d5a: dd 77 08     ld   (ix+$08),a
2d5d: cd da 5d     call $5DDA
2d60: c3 51 2f     jp   $2F51
2d63: dd 75 05     ld   (ix+$05),l
2d66: dd 74 02     ld   (ix+$02),h
2d69: 21 42 c0     ld   hl,$C042
2d6c: cb ee        set  5,(hl)
2d6e: cd 64 2e     call $2E64
2d71: 18 12        jr   $2D85
2d73: cb 7e        bit  7,(hl)
2d75: 20 15        jr   nz,$2D8C
2d77: cd cc 2e     call $2ECC
2d7a: e6 7f        and  $7F
2d7c: 20 07        jr   nz,$2D85
2d7e: cb fe        set  7,(hl)
2d80: 3e 14        ld   a,$14
2d82: c3 a3 07     jp   $07A3
2d85: dd 36 00 2d  ld   (ix+$00),$2D
2d89: c3 4a 03     jp   $034A
2d8c: cd 03 2e     call $2E03
2d8f: 21 42 c0     ld   hl,$C042
2d92: cb 76        bit  6,(hl)
2d94: 20 12        jr   nz,$2DA8
2d96: dd 7e 05     ld   a,(ix+$05)
2d99: fe 2a        cp   $2A
2d9b: 30 03        jr   nc,$2DA0
2d9d: cb f6        set  6,(hl)
2d9f: c9           ret
2da0: 21 80 ff     ld   hl,$FF80
2da3: dd 35 11     dec  (ix+$11)
2da6: 18 11        jr   $2DB9
2da8: dd 7e 11     ld   a,(ix+$11)
2dab: b7           or   a
2dac: 20 05        jr   nz,$2DB3
2dae: 7e           ld   a,(hl)
2daf: e6 3f        and  $3F
2db1: 77           ld   (hl),a
2db2: c9           ret
2db3: 21 80 00     ld   hl,$0080
2db6: dd 34 11     inc  (ix+$11)
2db9: dd 5e 04     ld   e,(ix+$04)
2dbc: dd 56 05     ld   d,(ix+$05)
2dbf: 19           add  hl,de
2dc0: dd 75 04     ld   (ix+$04),l
2dc3: dd 74 05     ld   (ix+$05),h
2dc6: c3 51 2f     jp   $2F51
2dc9: cd f3 2d     call $2DF3
2dcc: dd 36 1e 00  ld   (ix+$1e),$00
2dd0: 21 42 c0     ld   hl,$C042
2dd3: cb e6        set  4,(hl)
2dd5: 11 15 00     ld   de,$0015
2dd8: c3 d4 02     jp   $02D4
2ddb: cd 90 4f     call $4F90
2dde: d0           ret  nc
2ddf: 18 08        jr   $2DE9
2de1: dd 6e 0f     ld   l,(ix+$0f)
2de4: 3e 0b        ld   a,$0B
2de6: cd e1 03     call $03E1
2de9: dd 36 06 00  ld   (ix+$06),$00
2ded: 3a 41 c0     ld   a,($C041)
2df0: c3 8a 04     jp   $048A
2df3: 21 d5 c3     ld   hl,$C3D5
2df6: 35           dec  (hl)
2df7: dd 7e 0f     ld   a,(ix+$0f)
2dfa: d6 0a        sub  $0A
2dfc: dd 77 0f     ld   (ix+$0f),a
2dff: cd 86 2e     call $2E86
2e02: c9           ret
2e03: dd 7e 11     ld   a,(ix+$11)
2e06: 4f           ld   c,a
2e07: e6 0f        and  $0F
2e09: c0           ret  nz
2e0a: 21 42 c0     ld   hl,$C042
2e0d: cb 76        bit  6,(hl)
2e0f: 20 1a        jr   nz,$2E2B
2e11: 61           ld   h,c
2e12: cb 2c        sra  h
2e14: 6f           ld   l,a
2e15: cb 1d        rr   l
2e17: 5f           ld   e,a
2e18: dd 56 14     ld   d,(ix+$14)
2e1b: 19           add  hl,de
2e1c: dd 56 15     ld   d,(ix+$15)
2e1f: 06 4e        ld   b,$4E
2e21: 0e 8b        ld   c,$8B
2e23: dd 34 17     inc  (ix+$17)
2e26: dd 7e 17     ld   a,(ix+$17)
2e29: cf           rst  $08
2e2a: c9           ret
2e2b: dd 7e 17     ld   a,(ix+$17)
2e2e: dd 35 17     dec  (ix+$17)
2e31: c3 32 04     jp   $0432
2e34: 2a f0 c1     ld   hl,($C1F0)
2e37: 11 00 f0     ld   de,$F000
2e3a: 19           add  hl,de
2e3b: dd 7e 15     ld   a,(ix+$15)
2e3e: cb 3f        srl  a
2e40: cb 3f        srl  a
2e42: d6 02        sub  $02
2e44: 5f           ld   e,a
2e45: 16 00        ld   d,$00
2e47: 19           add  hl,de
2e48: dd 7e 14     ld   a,(ix+$14)
2e4b: 2f           cpl
2e4c: e6 7c        and  $7C
2e4e: 0f           rrca
2e4f: 0f           rrca
2e50: d6 04        sub  $04
2e52: 5a           ld   e,d
2e53: 57           ld   d,a
2e54: cb 3a        srl  d
2e56: cb 1b        rr   e
2e58: cb 3a        srl  d
2e5a: cb 1b        rr   e
2e5c: 19           add  hl,de
2e5d: dd 75 12     ld   (ix+$12),l
2e60: dd 74 13     ld   (ix+$13),h
2e63: c9           ret
2e64: dd 6e 12     ld   l,(ix+$12)
2e67: dd 66 13     ld   h,(ix+$13)
2e6a: 01 06 06     ld   bc,$0606
2e6d: 3e 70        ld   a,$70
2e6f: c5           push bc
2e70: e5           push hl
2e71: 77           ld   (hl),a
2e72: cb dc        set  3,h
2e74: 36 70        ld   (hl),$70
2e76: cb 9c        res  3,h
2e78: 23           inc  hl
2e79: 3c           inc  a
2e7a: 0d           dec  c
2e7b: 20 f4        jr   nz,$2E71
2e7d: e1           pop  hl
2e7e: 01 40 00     ld   bc,$0040
2e81: 09           add  hl,bc
2e82: c1           pop  bc
2e83: 10 ea        djnz $2E6F
2e85: c9           ret
2e86: 3e 2d        ld   a,$2D
2e88: 01 06 06     ld   bc,$0606
2e8b: dd 6e 12     ld   l,(ix+$12)
2e8e: dd 66 13     ld   h,(ix+$13)
2e91: e5           push hl
2e92: cd a3 05     call $05A3
2e95: e1           pop  hl
2e96: cb dc        set  3,h
2e98: 3e 28        ld   a,$28
2e9a: 01 06 06     ld   bc,$0606
2e9d: c3 a3 05     jp   $05A3
2ea0: 7d           ld   a,l
2ea1: dd 96 05     sub  (ix+$05)
2ea4: 30 02        jr   nc,$2EA8
2ea6: ed 44        neg
2ea8: d6 08        sub  $08
2eaa: d0           ret  nc
2eab: 7c           ld   a,h
2eac: dd 96 02     sub  (ix+$02)
2eaf: 30 02        jr   nc,$2EB3
2eb1: ed 44        neg
2eb3: d6 08        sub  $08
2eb5: c9           ret
2eb6: e3           ex   (sp),hl
2eb7: dd e5        push ix
2eb9: d1           pop  de
2eba: 01 0f 00     ld   bc,$000F
2ebd: ed b0        ldir
2ebf: e3           ex   (sp),hl
2ec0: 13           inc  de
2ec1: eb           ex   de,hl
2ec2: 36 00        ld   (hl),$00
2ec4: 5d           ld   e,l
2ec5: 54           ld   d,h
2ec6: 13           inc  de
2ec7: 0e 0d        ld   c,$0D
2ec9: ed b0        ldir
2ecb: c9           ret
2ecc: 3a ca c0     ld   a,($C0CA)
2ecf: 47           ld   b,a
2ed0: 3a 41 c0     ld   a,($C041)
2ed3: 4f           ld   c,a
2ed4: ed 5f        ld   a,r
2ed6: 80           add  a,b
2ed7: 81           add  a,c
2ed8: c9           ret
2ed9: 40           ld   b,b
2eda: 14           inc  d
2edb: 58           ld   e,b
2edc: 34           inc  (hl)
2edd: 48           ld   c,b
2ede: 54           ld   d,h
2edf: 50           ld   d,b
2ee0: 74           ld   (hl),h
2ee1: cd b6 2e     call $2EB6
2ee4: 00           nop
2ee5: 00           nop
2ee6: 00           nop
2ee7: 42           ld   b,d
2ee8: 00           nop
2ee9: 00           nop
2eea: 80           add  a,b
2eeb: 05           dec  b
2eec: 00           nop
2eed: 3b           dec  sp
2eee: 60           ld   h,b
2eef: 03           inc  bc
2ef0: 03           inc  bc
2ef1: 03           inc  bc
2ef2: 03           inc  bc
2ef3: 3a cf c3     ld   a,($C3CF)
2ef6: dd 77 02     ld   (ix+$02),a
2ef9: 3a d2 c3     ld   a,($C3D2)
2efc: dd 77 05     ld   (ix+$05),a
2eff: dd 36 16 08  ld   (ix+$16),$08
2f03: 3e 1c        ld   a,$1C
2f05: c3 a3 07     jp   $07A3
2f08: 3a 31 c2     ld   a,($C231)
2f0b: 07           rlca
2f0c: 38 04        jr   c,$2F12
2f0e: dd cb 06 f6  set  6,(ix+$06)
2f12: 21 42 c0     ld   hl,$C042
2f15: cb 66        bit  4,(hl)
2f17: c2 db 2d     jp   nz,$2DDB
2f1a: dd cb 06 76  bit  6,(ix+$06)
2f1e: 28 0a        jr   z,$2F2A
2f20: dd 7e 07     ld   a,(ix+$07)
2f23: b7           or   a
2f24: c2 cc 2d     jp   nz,$2DCC
2f27: c3 2a 2d     jp   $2D2A
2f2a: dd 7e 02     ld   a,(ix+$02)
2f2d: c6 08        add  a,$08
2f2f: fe f8        cp   $F8
2f31: d2 e1 2d     jp   nc,$2DE1
2f34: 21 42 c0     ld   hl,$C042
2f37: cb 4e        bit  1,(hl)
2f39: 20 13        jr   nz,$2F4E
2f3b: dd 7e 05     ld   a,(ix+$05)
2f3e: fe 10        cp   $10
2f40: 30 07        jr   nc,$2F49
2f42: cb ce        set  1,(hl)
2f44: dd 36 05 10  ld   (ix+$05),$10
2f48: c9           ret
2f49: 06 01        ld   b,$01
2f4b: cd 60 2f     call $2F60
2f4e: dd 35 02     dec  (ix+$02)
2f51: 3a ca c0     ld   a,($C0CA)
2f54: 0f           rrca
2f55: 0f           rrca
2f56: e6 01        and  $01
2f58: c6 2d        add  a,$2D
2f5a: dd 77 00     ld   (ix+$00),a
2f5d: c3 4a 03     jp   $034A
2f60: dd 66 16     ld   h,(ix+$16)
2f63: dd 7e 19     ld   a,(ix+$19)
2f66: dd 34 19     inc  (ix+$19)
2f69: a0           and  b
2f6a: 20 03        jr   nz,$2F6F
2f6c: dd 35 16     dec  (ix+$16)
2f6f: cb 2c        sra  h
2f71: 2e 00        ld   l,$00
2f73: cb 1d        rr   l
2f75: dd 5e 04     ld   e,(ix+$04)
2f78: dd 56 05     ld   d,(ix+$05)
2f7b: 19           add  hl,de
2f7c: dd 75 04     ld   (ix+$04),l
2f7f: dd 74 05     ld   (ix+$05),h
2f82: c9           ret
2f83: 34           inc  (hl)
2f84: 3a 28 c1     ld   a,($C128)
2f87: b7           or   a
2f88: 28 12        jr   z,$2F9C
2f8a: cd ef 04     call $04EF
2f8d: 3a ee c1     ld   a,($C1EE)
2f90: 4f           ld   c,a
2f91: ed 79        out  (c),a
2f93: 11 91 f5     ld   de,$F591
2f96: 21 00 00     ld   hl,$0000
2f99: c3 5b 11     jp   $115B
2f9c: 21 47 36     ld   hl,$3647
2f9f: 11 cd c3     ld   de,$C3CD
2fa2: 01 0f 00     ld   bc,$000F
2fa5: ed b0        ldir
2fa7: 13           inc  de
2fa8: 0e 10        ld   c,$10
2faa: ed b0        ldir
2fac: 3e 80        ld   a,$80
2fae: 32 31 c2     ld   ($C231),a
2fb1: cd 8d 08     call $088D
2fb4: 3e a1        ld   a,$A1
2fb6: cd a3 07     call $07A3
2fb9: 3e 81        ld   a,$81
2fbb: cd a3 07     call $07A3
2fbe: 3e 02        ld   a,$02
2fc0: c3 a3 07     jp   $07A3
2fc3: 21 44 c0     ld   hl,$C044
2fc6: 7e           ld   a,(hl)
2fc7: 0f           rrca
2fc8: 30 b9        jr   nc,$2F83
2fca: dd 21 cd c3  ld   ix,$C3CD
2fce: 3a ec c3     ld   a,($C3EC)
2fd1: 0f           rrca
2fd2: da 04 4f     jp   c,$4F04
2fd5: dd 36 03 44  ld   (ix+$03),$44
2fd9: e5           push hl
2fda: cd c9 5c     call $5CC9
2fdd: 38 0f        jr   c,$2FEE
2fdf: cb 76        bit  6,(hl)
2fe1: 28 0b        jr   z,$2FEE
2fe3: cb b6        res  6,(hl)
2fe5: 23           inc  hl
2fe6: 36 00        ld   (hl),$00
2fe8: 11 05 00     ld   de,$0005
2feb: 19           add  hl,de
2fec: 36 40        ld   (hl),$40
2fee: e1           pop  hl
2fef: cd 46 32     call $3246
2ff2: dd cb 06 76  bit  6,(ix+$06)
2ff6: 28 68        jr   z,$3060
2ff8: 3a d4 c3     ld   a,($C3D4)
2ffb: b7           or   a
2ffc: 28 62        jr   z,$3060
2ffe: cb 5e        bit  3,(hl)
3000: 20 06        jr   nz,$3008
3002: cb de        set  3,(hl)
3004: dd 36 18 09  ld   (ix+$18),$09
3008: cb 66        bit  4,(hl)
300a: 20 49        jr   nz,$3055
300c: dd cb 1f 6e  bit  5,(ix+$1f)
3010: 20 43        jr   nz,$3055
3012: 3a d2 c3     ld   a,($C3D2)
3015: fe 20        cp   $20
3017: 20 3c        jr   nz,$3055
3019: 0e 07        ld   c,$07
301b: 3a 4e c2     ld   a,($C24E)
301e: b7           or   a
301f: ca 31 30     jp   z,$3031
3022: 0e 01        ld   c,$01
3024: 3a 3f c2     ld   a,($C23F)
3027: 3a cf c3     ld   a,($C3CF)
302a: 90           sub  b
302b: fe 30        cp   $30
302d: 38 02        jr   c,$3031
302f: 0e 3f        ld   c,$3F
3031: 3a ca c0     ld   a,($C0CA)
3034: 47           ld   b,a
3035: a1           and  c
3036: 20 1d        jr   nz,$3055
3038: 3a 3f c2     ld   a,($C23F)
303b: fe 30        cp   $30
303d: 38 05        jr   c,$3044
303f: cd e3 31     call $31E3
3042: 30 11        jr   nc,$3055
3044: 3a 4e c2     ld   a,($C24E)
3047: b7           or   a
3048: 20 05        jr   nz,$304F
304a: cd be 30     call $30BE
304d: 18 06        jr   $3055
304f: 11 71 38     ld   de,$3871
3052: cd c1 30     call $30C1
3055: cd 63 32     call $3263
3058: dd 36 07 00  ld   (ix+$07),$00
305c: d8           ret  c
305d: 21 44 c0     ld   hl,$C044
3060: dd 5e 06     ld   e,(ix+$06)
3063: dd cb 06 b6  res  6,(ix+$06)
3067: 06 00        ld   b,$00
3069: dd 4e 1f     ld   c,(ix+$1f)
306c: cb 69        bit  5,c
306e: c2 e7 32     jp   nz,$32E7
3071: 79           ld   a,c
3072: e6 1c        and  $1C
3074: c2 7a 31     jp   nz,$317A
3077: cb 66        bit  4,(hl)
3079: c2 e7 32     jp   nz,$32E7
307c: cb 49        bit  1,c
307e: c2 ee 30     jp   nz,$30EE
3081: cb 73        bit  6,e
3083: 28 56        jr   z,$30DB
3085: 3a d5 c3     ld   a,($C3D5)
3088: e6 10        and  $10
308a: 28 4f        jr   z,$30DB
308c: 3a d2 c3     ld   a,($C3D2)
308f: fe 20        cp   $20
3091: 28 06        jr   z,$3099
3093: cb 71        bit  6,c
3095: 20 27        jr   nz,$30BE
3097: 18 42        jr   $30DB
3099: 3a ca c0     ld   a,($C0CA)
309c: 0f           rrca
309d: 38 3c        jr   c,$30DB
309f: 0f           rrca
30a0: 38 09        jr   c,$30AB
30a2: dd cb 1f ee  set  5,(ix+$1f)
30a6: 11 d0 38     ld   de,$38D0
30a9: 18 27        jr   $30D2
30ab: 47           ld   b,a
30ac: 11 71 38     ld   de,$3871
30af: 3a 4e c2     ld   a,($C24E)
30b2: b7           or   a
30b3: 20 0c        jr   nz,$30C1
30b5: cb 40        bit  0,b
30b7: 20 05        jr   nz,$30BE
30b9: cd e3 31     call $31E3
30bc: 18 1d        jr   $30DB
30be: 11 c8 38     ld   de,$38C8
30c1: 21 44 c0     ld   hl,$C044
30c4: cb e6        set  4,(hl)
30c6: cb 8e        res  1,(hl)
30c8: 3a ec c3     ld   a,($C3EC)
30cb: e6 9f        and  $9F
30cd: f6 02        or   $02
30cf: 32 ec c3     ld   ($C3EC),a
30d2: ed 53 dd c3  ld   ($C3DD),de
30d6: dd 36 12 00  ld   (ix+$12),$00
30da: c9           ret
30db: 3a 3f c2     ld   a,($C23F)
30de: d6 08        sub  $08
30e0: dd 4e 02     ld   c,(ix+$02)
30e3: b9           cp   c
30e4: 30 d8        jr   nc,$30BE
30e6: 79           ld   a,c
30e7: fe 0c        cp   $0C
30e9: 38 d3        jr   c,$30BE
30eb: c3 e7 32     jp   $32E7
30ee: 4b           ld   c,e
30ef: 11 20 74     ld   de,$7420
30f2: 3a cf c3     ld   a,($C3CF)
30f5: e6 fc        and  $FC
30f7: 67           ld   h,a
30f8: 3a d2 c3     ld   a,($C3D2)
30fb: e6 fc        and  $FC
30fd: 6f           ld   l,a
30fe: fe 20        cp   $20
3100: 20 0d        jr   nz,$310F
3102: 3a 44 c0     ld   a,($C044)
3105: e6 bf        and  $BF
3107: 32 44 c0     ld   ($C044),a
310a: e5           push hl
310b: cd 6d 31     call $316D
310e: e1           pop  hl
310f: ed 52        sbc  hl,de
3111: 20 2e        jr   nz,$3141
3113: dd 70 01     ld   (ix+$01),b
3116: dd 70 04     ld   (ix+$04),b
3119: dd 73 05     ld   (ix+$05),e
311c: dd 70 12     ld   (ix+$12),b
311f: 2a 5e 36     ld   hl,($365E)
3122: 22 dd c3     ld   ($C3DD),hl
3125: cb 71        bit  6,c
3127: 28 08        jr   z,$3131
3129: 3a d2 c3     ld   a,($C3D2)
312c: fe 20        cp   $20
312e: 28 08        jr   z,$3138
3130: c9           ret
3131: dd cb 1f 8e  res  1,(ix+$1f)
3135: cd 6d 31     call $316D
3138: 3a ec c3     ld   a,($C3EC)
313b: f6 1c        or   $1C
313d: 32 ec c3     ld   ($C3EC),a
3140: c9           ret
3141: eb           ex   de,hl
3142: cd ea 5c     call $5CEA
3145: 32 d5 c3     ld   ($C3D5),a
3148: cd da 5d     call $5DDA
314b: cd 53 33     call $3353
314e: 3a ce c3     ld   a,($C3CE)
3151: e6 80        and  $80
3153: c0           ret  nz
3154: 3a cf c3     ld   a,($C3CF)
3157: e6 1f        and  $1F
3159: fe 10        cp   $10
315b: c0           ret  nz
315c: 3a d2 c3     ld   a,($C3D2)
315f: fe 20        cp   $20
3161: c2 9f 34     jp   nz,$349F
3164: dd cb 1f e6  set  4,(ix+$1f)
3168: dd cb 1f d6  set  2,(ix+$1f)
316c: c9           ret
316d: 2a 50 36     ld   hl,($3650)
3170: 22 d6 c3     ld   ($C3D6),hl
3173: 2a 59 36     ld   hl,($3659)
3176: 22 e0 c3     ld   ($C3E0),hl
3179: c9           ret
317a: dd 34 1e     inc  (ix+$1e)
317d: 3a eb c3     ld   a,($C3EB)
3180: fe 3a        cp   $3A
3182: 38 0a        jr   c,$318E
3184: dd 70 1e     ld   (ix+$1e),b
3187: 79           ld   a,c
3188: e6 e3        and  $E3
318a: 32 ec c3     ld   ($C3EC),a
318d: c9           ret
318e: 3a e8 c3     ld   a,($C3E8)
3191: fe 04        cp   $04
3193: 30 0e        jr   nc,$31A3
3195: 3a 4e c2     ld   a,($C24E)
3198: fe 02        cp   $02
319a: 30 07        jr   nc,$31A3
319c: cd 27 32     call $3227
319f: 79           ld   a,c
31a0: b7           or   a
31a1: 20 36        jr   nz,$31D9
31a3: 3a eb c3     ld   a,($C3EB)
31a6: dd cb 1f 66  bit  4,(ix+$1f)
31aa: 28 0b        jr   z,$31B7
31ac: 21 7a 36     ld   hl,$367A
31af: 01 0e 18     ld   bc,$180E
31b2: fe 18        cp   $18
31b4: cc f3 31     call z,$31F3
31b7: dd cb 1f 5e  bit  3,(ix+$1f)
31bb: 28 0b        jr   z,$31C8
31bd: 21 7a 36     ld   hl,$367A
31c0: 01 0e 18     ld   bc,$180E
31c3: fe 20        cp   $20
31c5: cc f3 31     call z,$31F3
31c8: dd cb 1f 56  bit  2,(ix+$1f)
31cc: 28 0b        jr   z,$31D9
31ce: 21 70 36     ld   hl,$3670
31d1: 01 0e 18     ld   bc,$180E
31d4: fe 38        cp   $38
31d6: cc f3 31     call z,$31F3
31d9: 3a eb c3     ld   a,($C3EB)
31dc: e6 30        and  $30
31de: 0f           rrca
31df: 0f           rrca
31e0: c3 74 33     jp   $3374
31e3: cd 27 32     call $3227
31e6: d8           ret  c
31e7: 3a 30 c2     ld   a,($C230)
31ea: e6 04        and  $04
31ec: 20 27        jr   nz,$3215
31ee: 21 a2 36     ld   hl,$36A2
31f1: 18 27        jr   $321A
31f3: f5           push af
31f4: c5           push bc
31f5: e5           push hl
31f6: 79           ld   a,c
31f7: cd a3 07     call $07A3
31fa: e1           pop  hl
31fb: 01 fb 60     ld   bc,$60FB
31fe: 3a e8 c3     ld   a,($C3E8)
3201: fe 03        cp   $03
3203: 30 06        jr   nc,$320B
3205: 3a 4e c2     ld   a,($C24E)
3208: b7           or   a
3209: 28 03        jr   z,$320E
320b: 01 1b 61     ld   bc,$611B
320e: d1           pop  de
320f: 7a           ld   a,d
3210: cd 6a 5c     call $5C6A
3213: f1           pop  af
3214: c9           ret
3215: 21 98 36     ld   hl,$3698
3218: 3e 10        ld   a,$10
321a: 01 fb 5e     ld   bc,$5EFB
321d: cd 6a 5c     call $5C6A
3220: 3e 10        ld   a,$10
3222: cd a3 07     call $07A3
3225: b7           or   a
3226: c9           ret
3227: 21 f3 c3     ld   hl,$C3F3
322a: 11 10 00     ld   de,$0010
322d: 01 00 08     ld   bc,$0800
3230: cb 6e        bit  5,(hl)
3232: 28 0e        jr   z,$3242
3234: 0c           inc  c
3235: e5           push hl
3236: fd e1        pop  iy
3238: 3a cf c3     ld   a,($C3CF)
323b: fd 96 fc     sub  (iy-$04)
323e: d8           ret  c
323f: fe 30        cp   $30
3241: d8           ret  c
3242: 19           add  hl,de
3243: 10 eb        djnz $3230
3245: c9           ret
3246: cb 5e        bit  3,(hl)
3248: c8           ret  z
3249: dd 35 18     dec  (ix+$18)
324c: 20 03        jr   nz,$3251
324e: cb 9e        res  3,(hl)
3250: c9           ret
3251: dd 7e 18     ld   a,(ix+$18)
3254: fe 07        cp   $07
3256: 3e 03        ld   a,$03
3258: 30 02        jr   nc,$325C
325a: 3e ff        ld   a,$FF
325c: dd 86 02     add  a,(ix+$02)
325f: dd 77 02     ld   (ix+$02),a
3262: c9           ret
3263: 3a d4 c3     ld   a,($C3D4)
3266: e6 7f        and  $7F
3268: 28 4f        jr   z,$32B9
326a: f5           push af
326b: 5f           ld   e,a
326c: 16 00        ld   d,$00
326e: cd d4 02     call $02D4
3271: f1           pop  af
3272: cd 96 08     call $0896
3275: 30 42        jr   nc,$32B9
3277: 21 ca a0     ld   hl,$A0CA
327a: 22 e0 c3     ld   ($C3E0),hl
327d: 21 00 01     ld   hl,$0100
3280: 22 eb c3     ld   ($C3EB),hl
3283: dd 36 03 c4  ld   (ix+$03),$C4
3287: 11 00 10     ld   de,$1000
328a: 3a 41 c0     ld   a,($C041)
328d: fe 86        cp   $86
328f: 3e 12        ld   a,$12
3291: 06 02        ld   b,$02
3293: 28 06        jr   z,$329B
3295: 16 20        ld   d,$20
3297: 3e 22        ld   a,$22
3299: 06 04        ld   b,$04
329b: 32 1d c2     ld   ($C21D),a
329e: 78           ld   a,b
329f: 32 20 c2     ld   ($C220),a
32a2: cd d4 02     call $02D4
32a5: cd 5f 35     call $355F
32a8: cd a1 35     call $35A1
32ab: dd cb 0f 76  bit  6,(ix+$0f)
32af: c4 69 35     call nz,$3569
32b2: 3e ff        ld   a,$FF
32b4: cd 32 04     call $0432
32b7: 37           scf
32b8: c9           ret
32b9: dd cb 06 b6  res  6,(ix+$06)
32bd: 3a d4 c3     ld   a,($C3D4)
32c0: 07           rlca
32c1: 3e 0a        ld   a,$0A
32c3: 30 1d        jr   nc,$32E2
32c5: 3a 34 c2     ld   a,($C234)
32c8: b7           or   a
32c9: 20 06        jr   nz,$32D1
32cb: 3a cf c3     ld   a,($C3CF)
32ce: 32 34 c2     ld   ($C234),a
32d1: 3a ca c0     ld   a,($C0CA)
32d4: 0f           rrca
32d5: d0           ret  nc
32d6: 3a d0 c3     ld   a,($C3D0)
32d9: e6 e1        and  $E1
32db: f6 1e        or   $1E
32dd: 32 d0 c3     ld   ($C3D0),a
32e0: 3e 17        ld   a,$17
32e2: cd a3 07     call $07A3
32e5: af           xor  a
32e6: c9           ret
32e7: 21 df c3     ld   hl,$C3DF
32ea: 7e           ld   a,(hl)
32eb: b7           or   a
32ec: 20 5c        jr   nz,$334A
32ee: 3a 44 c0     ld   a,($C044)
32f1: e6 02        and  $02
32f3: 20 10        jr   nz,$3305
32f5: 3a ce c3     ld   a,($C3CE)
32f8: e6 80        and  $80
32fa: 32 ce c3     ld   ($C3CE),a
32fd: 3a d1 c3     ld   a,($C3D1)
3300: e6 80        and  $80
3302: 32 d1 c3     ld   ($C3D1),a
3305: 2b           dec  hl
3306: 56           ld   d,(hl)
3307: 2b           dec  hl
3308: 5e           ld   e,(hl)
3309: 1a           ld   a,(de)
330a: 13           inc  de
330b: fe c0        cp   $C0
330d: 28 fa        jr   z,$3309
330f: 38 12        jr   c,$3323
3311: 01 09 33     ld   bc,$3309
3314: c5           push bc
3315: 21 9b 33     ld   hl,$339B
3318: 2f           cpl
3319: 87           add  a,a
331a: 4f           ld   c,a
331b: 06 00        ld   b,$00
331d: 09           add  hl,bc
331e: 7e           ld   a,(hl)
331f: 23           inc  hl
3320: 66           ld   h,(hl)
3321: 6f           ld   l,a
3322: e9           jp   (hl)
3323: 21 dd c3     ld   hl,$C3DD
3326: 4f           ld   c,a
3327: 1a           ld   a,(de)
3328: 13           inc  de
3329: 73           ld   (hl),e
332a: 23           inc  hl
332b: 72           ld   (hl),d
332c: 23           inc  hl
332d: 77           ld   (hl),a
332e: 79           ld   a,c
332f: e6 1f        and  $1F
3331: 32 d5 c3     ld   ($C3D5),a
3334: 3a 44 c0     ld   a,($C044)
3337: e6 1f        and  $1F
3339: 47           ld   b,a
333a: 79           ld   a,c
333b: e6 e0        and  $E0
333d: b0           or   b
333e: 32 44 c0     ld   ($C044),a
3341: 3a ec c3     ld   a,($C3EC)
3344: e6 1c        and  $1C
3346: c0           ret  nz
3347: 7e           ld   a,(hl)
3348: b7           or   a
3349: c8           ret  z
334a: 35           dec  (hl)
334b: 3a 44 c0     ld   a,($C044)
334e: e6 20        and  $20
3350: cc da 5d     call z,$5DDA
3353: 21 44 c0     ld   hl,$C044
3356: cb 76        bit  6,(hl)
3358: 20 03        jr   nz,$335D
335a: dd 34 15     inc  (ix+$15)
335d: 3a e2 c3     ld   a,($C3E2)
3360: dd cb 00 7e  bit  7,(ix+$00)
3364: 28 09        jr   z,$336F
3366: cb 66        bit  4,(hl)
3368: 20 01        jr   nz,$336B
336a: 0f           rrca
336b: e6 1c        and  $1C
336d: 18 07        jr   $3376
336f: cb 7e        bit  7,(hl)
3371: 20 01        jr   nz,$3374
3373: 0f           rrca
3374: e6 0c        and  $0C
3376: 5f           ld   e,a
3377: 0f           rrca
3378: 83           add  a,e
3379: 5f           ld   e,a
337a: 16 00        ld   d,$00
337c: 2a e0 c3     ld   hl,($C3E0)
337f: 3a ec c3     ld   a,($C3EC)
3382: e6 1c        and  $1C
3384: 28 03        jr   z,$3389
3386: 2a e9 c3     ld   hl,($C3E9)
3389: 19           add  hl,de
338a: 5e           ld   e,(hl)
338b: 23           inc  hl
338c: 56           ld   d,(hl)
338d: d5           push de
338e: 23           inc  hl
338f: 11 d8 c3     ld   de,$C3D8
3392: 01 04 00     ld   bc,$0004
3395: ed b0        ldir
3397: d1           pop  de
3398: c3 7b 03     jp   $037B
339b: f1           pop  af
339c: 33           inc  sp
339d: f6 33        or   $33
339f: fd           db   $fd
33a0: 33           inc  sp
33a1: 08           ex   af,af'
33a2: 34           inc  (hl)
33a3: 0f           rrca
33a4: 34           inc  (hl)
33a5: 1f           rra
33a6: 34           inc  (hl)
33a7: 1f           rra
33a8: 34           inc  (hl)
33a9: 28 34        jr   z,$33DF
33ab: 31 34 39     ld   sp,$3934
33ae: 34           inc  (hl)
33af: 41           ld   b,c
33b0: 34           inc  (hl)
33b1: 46           ld   b,(hl)
33b2: 34           inc  (hl)
33b3: 4b           ld   c,e
33b4: 34           inc  (hl)
33b5: 50           ld   d,b
33b6: 34           inc  (hl)
33b7: 62           ld   h,d
33b8: 34           inc  (hl)
33b9: 8f           adc  a,a
33ba: 34           inc  (hl)
33bb: 98           sbc  a,b
33bc: 34           inc  (hl)
33bd: 9f           sbc  a,a
33be: 34           inc  (hl)
33bf: b0           or   b
33c0: 34           inc  (hl)
33c1: c7           rst  $00
33c2: 34           inc  (hl)
33c3: d8           ret  c
33c4: 34           inc  (hl)
33c5: e1           pop  hl
33c6: 34           inc  (hl)
33c7: e7           rst  $20
33c8: 34           inc  (hl)
33c9: f0           ret  p
33ca: 34           inc  (hl)
33cb: 01 35 0a     ld   bc,$0A35
33ce: 35           dec  (hl)
33cf: 18 35        jr   $3406
33d1: 27           daa
33d2: 35           dec  (hl)
33d3: 48           ld   c,b
33d4: 35           dec  (hl)
33d5: 5f           ld   e,a
33d6: 35           dec  (hl)
33d7: 69           ld   l,c
33d8: 35           dec  (hl)
33d9: 7c           ld   a,h
33da: 35           dec  (hl)
33db: a1           and  c
33dc: 35           dec  (hl)
33dd: ae           xor  (hl)
33de: 35           dec  (hl)
33df: b5           or   l
33e0: 35           dec  (hl)
33e1: b9           cp   c
33e2: 35           dec  (hl)
33e3: bf           cp   a
33e4: 35           dec  (hl)
33e5: dc 35 e4     call c,$E435
33e8: 35           dec  (hl)
33e9: e9           jp   (hl)
33ea: 35           dec  (hl)
33eb: fb           ei
33ec: 35           dec  (hl)
33ed: 27           daa
33ee: 36 40        ld   (hl),$40
33f0: 36 dd        ld   (hl),$DD
33f2: cb 1f        rr   a
33f4: e6 c9        and  $C9
33f6: 1a           ld   a,(de)
33f7: 13           inc  de
33f8: 6f           ld   l,a
33f9: 1a           ld   a,(de)
33fa: 67           ld   h,a
33fb: eb           ex   de,hl
33fc: c9           ret
33fd: cd f6 33     call $33F6
3400: 23           inc  hl
3401: dd 75 16     ld   (ix+$16),l
3404: dd 74 17     ld   (ix+$17),h
3407: c9           ret
3408: dd 5e 16     ld   e,(ix+$16)
340b: dd 56 17     ld   d,(ix+$17)
340e: c9           ret
340f: dd 70 15     ld   (ix+$15),b
3412: dd e5        push ix
3414: e1           pop  hl
3415: 0e 13        ld   c,$13
3417: 09           add  hl,bc
3418: eb           ex   de,hl
3419: ed a0        ldi
341b: ed a0        ldi
341d: eb           ex   de,hl
341e: c9           ret
341f: dd 70 01     ld   (ix+$01),b
3422: 1a           ld   a,(de)
3423: dd 77 02     ld   (ix+$02),a
3426: 13           inc  de
3427: c9           ret
3428: dd 70 04     ld   (ix+$04),b
342b: 1a           ld   a,(de)
342c: dd 77 05     ld   (ix+$05),a
342f: 13           inc  de
3430: c9           ret
3431: dd e5        push ix
3433: e1           pop  hl
3434: 0e 09        ld   c,$09
3436: 09           add  hl,bc
3437: 18 df        jr   $3418
3439: 1a           ld   a,(de)
343a: d5           push de
343b: cd a3 07     call $07A3
343e: d1           pop  de
343f: 13           inc  de
3440: c9           ret
3441: dd cb 1f d6  set  2,(ix+$1f)
3445: c9           ret
3446: dd cb 1f de  set  3,(ix+$1f)
344a: c9           ret
344b: dd cb 1f ce  set  1,(ix+$1f)
344f: c9           ret
3450: 3e 18        ld   a,$18
3452: 21 30 c2     ld   hl,$C230
3455: cb 56        bit  2,(hl)
3457: 20 02        jr   nz,$345B
3459: 3e 14        ld   a,$14
345b: dd b6 1f     or   (ix+$1f)
345e: 32 ec c3     ld   ($C3EC),a
3461: c9           ret
3462: 3a 32 c2     ld   a,($C232)
3465: 4f           ld   c,a
3466: e6 3f        and  $3F
3468: fe 02        cp   $02
346a: 20 02        jr   nz,$346E
346c: 13           inc  de
346d: 13           inc  de
346e: cb 79        bit  7,c
3470: 28 02        jr   z,$3474
3472: 13           inc  de
3473: 13           inc  de
3474: 3a e8 c3     ld   a,($C3E8)
3477: fe 04        cp   $04
3479: 30 0f        jr   nc,$348A
347b: 3a 4e c2     ld   a,($C24E)
347e: b7           or   a
347f: ca f6 33     jp   z,$33F6
3482: 3a 30 c2     ld   a,($C230)
3485: e6 20        and  $20
3487: ca f6 33     jp   z,$33F6
348a: 13           inc  de
348b: 13           inc  de
348c: c3 f6 33     jp   $33F6
348f: 3a ec c3     ld   a,($C3EC)
3492: ee 40        xor  $40
3494: 32 ec c3     ld   ($C3EC),a
3497: c9           ret
3498: 21 44 c0     ld   hl,$C044
349b: cb a6        res  4,(hl)
349d: c1           pop  bc
349e: c9           ret
349f: d5           push de
34a0: cd 27 32     call $3227
34a3: 38 09        jr   c,$34AE
34a5: 21 70 36     ld   hl,$3670
34a8: 01 0e 18     ld   bc,$180E
34ab: cd f3 31     call $31F3
34ae: d1           pop  de
34af: c9           ret
34b0: 06 03        ld   b,$03
34b2: 3a e8 c3     ld   a,($C3E8)
34b5: fe 06        cp   $06
34b7: 3a 4e c2     ld   a,($C24E)
34ba: 38 02        jr   c,$34BE
34bc: 3e 02        ld   a,$02
34be: 3d           dec  a
34bf: ca f6 33     jp   z,$33F6
34c2: 13           inc  de
34c3: 13           inc  de
34c4: 10 f8        djnz $34BE
34c6: c9           ret
34c7: d5           push de
34c8: cd 27 32     call $3227
34cb: 38 09        jr   c,$34D6
34cd: 21 8e 36     ld   hl,$368E
34d0: 01 0e 14     ld   bc,$140E
34d3: cd f3 31     call $31F3
34d6: d1           pop  de
34d7: c9           ret
34d8: 3a 44 c0     ld   a,($C044)
34db: ee 02        xor  $02
34dd: 32 44 c0     ld   ($C044),a
34e0: c9           ret
34e1: 21 44 c0     ld   hl,$C044
34e4: cb e6        set  4,(hl)
34e6: c9           ret
34e7: d5           push de
34e8: cd 27 32     call $3227
34eb: d4 15 32     call nc,$3215
34ee: d1           pop  de
34ef: c9           ret
34f0: 21 44 c0     ld   hl,$C044
34f3: cb e6        set  4,(hl)
34f5: dd cb 1f ce  set  1,(ix+$1f)
34f9: 21 71 38     ld   hl,$3871
34fc: 22 dd c3     ld   ($C3DD),hl
34ff: c1           pop  bc
3500: c9           ret
3501: 3a 4e c2     ld   a,($C24E)
3504: b7           or   a
3505: c4 9f 34     call nz,$349F
3508: 18 bd        jr   $34C7
350a: d5           push de
350b: cd 27 32     call $3227
350e: 21 a2 36     ld   hl,$36A2
3511: 3e 00        ld   a,$00
3513: d4 1a 32     call nc,$321A
3516: d1           pop  de
3517: c9           ret
3518: 3a 44 c0     ld   a,($C044)
351b: e6 10        and  $10
351d: c0           ret  nz
351e: 3a ec c3     ld   a,($C3EC)
3521: ee 20        xor  $20
3523: 32 ec c3     ld   ($C3EC),a
3526: c9           ret
3527: d5           push de
3528: cd b9 5c     call $5CB9
352b: 38 17        jr   c,$3544
352d: 11 fb ff     ld   de,$FFFB
3530: 19           add  hl,de
3531: eb           ex   de,hl
3532: 21 ce c3     ld   hl,$C3CE
3535: 01 05 00     ld   bc,$0005
3538: ed b0        ldir
353a: e1           pop  hl
353b: e5           push hl
353c: 7e           ld   a,(hl)
353d: 23           inc  hl
353e: 66           ld   h,(hl)
353f: 6f           ld   l,a
3540: 0e 09        ld   c,$09
3542: ed b0        ldir
3544: d1           pop  de
3545: 13           inc  de
3546: 13           inc  de
3547: c9           ret
3548: d5           push de
3549: cd c9 5c     call $5CC9
354c: 38 0b        jr   c,$3559
354e: 11 05 00     ld   de,$0005
3551: 19           add  hl,de
3552: d1           pop  de
3553: cd 18 34     call $3418
3556: c3 18 34     jp   $3418
3559: d1           pop  de
355a: 13           inc  de
355b: 13           inc  de
355c: 13           inc  de
355d: 13           inc  de
355e: c9           ret
355f: d5           push de
3560: cd c9 5c     call $5CC9
3563: 38 02        jr   c,$3567
3565: 36 00        ld   (hl),$00
3567: d1           pop  de
3568: c9           ret
3569: d5           push de
356a: dd 6e 0f     ld   l,(ix+$0f)
356d: 3e 18        ld   a,$18
356f: cd e1 03     call $03E1
3572: 3a dc c3     ld   a,($C3DC)
3575: ee 71        xor  $71
3577: 32 dc c3     ld   ($C3DC),a
357a: d1           pop  de
357b: c9           ret
357c: dd e5        push ix
357e: d5           push de
357f: cd 6b 5d     call $5D6B
3582: 38 17        jr   c,$359B
3584: dd e5        push ix
3586: d1           pop  de
3587: 13           inc  de
3588: 21 ce c3     ld   hl,$C3CE
358b: 01 05 00     ld   bc,$0005
358e: ed b0        ldir
3590: e1           pop  hl
3591: e5           push hl
3592: 7e           ld   a,(hl)
3593: 23           inc  hl
3594: 66           ld   h,(hl)
3595: 6f           ld   l,a
3596: 0e 09        ld   c,$09
3598: ed b0        ldir
359a: eb           ex   de,hl
359b: d1           pop  de
359c: 13           inc  de
359d: 13           inc  de
359e: dd e1        pop  ix
35a0: c9           ret
35a1: d5           push de
35a2: cd 0c 44     call $440C
35a5: 38 05        jr   c,$35AC
35a7: af           xor  a
35a8: 77           ld   (hl),a
35a9: 23           inc  hl
35aa: 23           inc  hl
35ab: 77           ld   (hl),a
35ac: d1           pop  de
35ad: c9           ret
35ae: d5           push de
35af: cd 0c 44     call $440C
35b2: c3 4c 35     jp   $354C
35b5: dd 34 1b     inc  (ix+$1b)
35b8: c9           ret
35b9: 21 44 c0     ld   hl,$C044
35bc: cb a6        res  4,(hl)
35be: c9           ret
35bf: 3a cf c3     ld   a,($C3CF)
35c2: 21 3f c2     ld   hl,$C23F
35c5: 96           sub  (hl)
35c6: 38 11        jr   c,$35D9
35c8: fe 38        cp   $38
35ca: 38 0d        jr   c,$35D9
35cc: dd cb 1f ee  set  5,(ix+$1f)
35d0: 3a cf c3     ld   a,($C3CF)
35d3: 32 e6 c3     ld   ($C3E6),a
35d6: c3 fd 33     jp   $33FD
35d9: 13           inc  de
35da: 13           inc  de
35db: c9           ret
35dc: 21 ec c3     ld   hl,$C3EC
35df: cb ae        res  5,(hl)
35e1: cb f6        set  6,(hl)
35e3: c9           ret
35e4: dd cb 1f b6  res  6,(ix+$1f)
35e8: c9           ret
35e9: dd cb 1f ae  res  5,(ix+$1f)
35ed: 21 22 3c     ld   hl,$3C22
35f0: dd 75 10     ld   (ix+$10),l
35f3: dd 74 11     ld   (ix+$11),h
35f6: dd 70 1b     ld   (ix+$1b),b
35f9: e1           pop  hl
35fa: c9           ret
35fb: 3a 3f c2     ld   a,($C23F)
35fe: dd 96 02     sub  (ix+$02)
3601: 30 02        jr   nc,$3605
3603: ed 44        neg
3605: fe 30        cp   $30
3607: d8           ret  c
3608: dd 7e 08     ld   a,(ix+$08)
360b: e6 0c        and  $0C
360d: c8           ret  z
360e: d5           push de
360f: e6 04        and  $04
3611: 3e 08        ld   a,$08
3613: 20 02        jr   nz,$3617
3615: 3e 18        ld   a,$18
3617: 21 aa 3e     ld   hl,$3EAA
361a: 01 db 60     ld   bc,$60DB
361d: cd 6a 5c     call $5C6A
3620: 3e 12        ld   a,$12
3622: cd a3 07     call $07A3
3625: d1           pop  de
3626: c9           ret
3627: d5           push de
3628: 3a 3f c2     ld   a,($C23F)
362b: dd be 02     cp   (ix+$02)
362e: 30 02        jr   nc,$3632
3630: 13           inc  de
3631: 13           inc  de
3632: cd f6 33     call $33F6
3635: e1           pop  hl
3636: 0e 04        ld   c,$04
3638: 09           add  hl,bc
3639: dd 75 16     ld   (ix+$16),l
363c: dd 74 17     ld   (ix+$17),h
363f: c9           ret
3640: 21 44 c0     ld   hl,$C044
3643: cb 8e        res  1,(hl)
3645: e1           pop  hl
3646: c9           ret
3647: 00           nop
3648: 00           nop
3649: 97           sub  a
364a: 44           ld   b,h
364b: 00           nop
364c: 20 80        jr   nz,$35CE
364e: 00           nop
364f: 00           nop
3650: 3b           dec  sp
3651: 5f           ld   e,a
3652: 12           ld   (de),a
3653: 12           ld   (de),a
3654: 0c           inc  c
3655: 0c           inc  c
3656: b5           or   l
3657: 36 00        ld   (hl),$00
3659: 70           ld   (hl),b
365a: a0           and  b
365b: 00           nop
365c: 00           nop
365d: 00           nop
365e: b7           or   a
365f: 36 00        ld   (hl),$00
3661: 00           nop
3662: 88           adc  a,b
3663: a0           and  b
3664: 00           nop
3665: 00           nop
3666: 84           add  a,h
3667: fa 50 04     jp   m,$0450
366a: 84           add  a,h
366b: 10 02        djnz $366F
366d: 02           ld   (bc),a
366e: 01 01 84     ld   bc,$8401
3671: fc 50 f6     call m,$F650
3674: 84           add  a,h
3675: 10 02        djnz $3679
3677: 02           ld   (bc),a
3678: 01 01 84     ld   bc,$8401
367b: 00           nop
367c: 50           ld   d,b
367d: 0a           ld   a,(bc)
367e: 84           add  a,h
367f: 10 02        djnz $3683
3681: 02           ld   (bc),a
3682: 01 01 84     ld   bc,$8401
3685: fa 50 00     jp   m,$0050
3688: 84           add  a,h
3689: 10 02        djnz $368D
368b: 02           ld   (bc),a
368c: 01 01 86     ld   bc,$8601
368f: fb           ei
3690: 50           ld   d,b
3691: f6 84        or   $84
3693: 10 03        djnz $3698
3695: 03           inc  bc
3696: 02           ld   (bc),a
3697: 03           inc  bc
3698: 88           adc  a,b
3699: 00           nop
369a: 4e           ld   c,(hl)
369b: 00           nop
369c: a4           and  h
369d: 00           nop
369e: 02           ld   (bc),a
369f: 04           inc  b
36a0: 03           inc  bc
36a1: 03           inc  bc
36a2: 88           adc  a,b
36a3: 00           nop
36a4: 4e           ld   c,(hl)
36a5: 00           nop
36a6: a4           and  h
36a7: 00           nop
36a8: 02           ld   (bc),a
36a9: 04           inc  b
36aa: 03           inc  bc
36ab: 03           inc  bc
36ac: 90           sub  b
36ad: 00           nop
36ae: 00           nop
36af: 00           nop
36b0: 00           nop
36b1: 04           inc  b
36b2: 16 04        ld   d,$04
36b4: 04           inc  b
36b5: 18 2e        jr   $36E5
36b7: ff           rst  $38
36b8: f4 f5 fd     call p,$FDF5
36bb: b1           or   c
36bc: 38 fd        jr   c,$36BB
36be: 83           add  a,e
36bf: 37           scf
36c0: ff           rst  $38
36c1: f4 f5 18     call p,$18F5
36c4: 23           inc  hl
36c5: ff           rst  $38
36c6: fd           db   $fd
36c7: 83           add  a,e
36c8: 37           scf
36c9: ff           rst  $38
36ca: f4 f5 18     call p,$18F5
36cd: 23           inc  hl
36ce: e9           jp   (hl)
36cf: fd           db   $fd
36d0: 83           add  a,e
36d1: 37           scf
36d2: fd           db   $fd
36d3: b1           or   c
36d4: 38 dd        jr   c,$36B3
36d6: fb           ei
36d7: 70           ld   (hl),b
36d8: a0           and  b
36d9: 18 0f        jr   $36EA
36db: ff           rst  $38
36dc: f4 f5 fd     call p,$FDF5
36df: c1           pop  bc
36e0: 37           scf
36e1: fd           db   $fd
36e2: b1           or   c
36e3: 38 fd        jr   c,$36E2
36e5: 0f           rrca
36e6: 38 fd        jr   c,$36E5
36e8: b1           or   c
36e9: 38 fd        jr   c,$36E8
36eb: 0f           rrca
36ec: 38 fd        jr   c,$36EB
36ee: b1           or   c
36ef: 38 fb        jr   c,$36EC
36f1: 70           ld   (hl),b
36f2: a0           and  b
36f3: 18 06        jr   $36FB
36f5: f1           pop  af
36f6: fe 36        cp   $36
36f8: 70           ld   (hl),b
36f9: 37           scf
36fa: 75           ld   (hl),l
36fb: 37           scf
36fc: 75           ld   (hl),l
36fd: 37           scf
36fe: 08           ex   af,af'
36ff: 04           inc  b
3700: fd           db   $fd
3701: b1           or   c
3702: 38 fd        jr   c,$3701
3704: c1           pop  bc
3705: 37           scf
3706: dd           db   $dd
3707: ff           rst  $38
3708: f5           push af
3709: fd           db   $fd
370a: 3b           dec  sp
370b: 38 fd        jr   c,$370A
370d: b1           or   c
370e: 38 fb        jr   c,$370B
3710: 70           ld   (hl),b
3711: a0           and  b
3712: ff           rst  $38
3713: f4 18 30     call p,$3018
3716: ff           rst  $38
3717: f4 e9 08     call p,$08E9
371a: 10 f2        djnz $370E
371c: 08           ex   af,af'
371d: 20 18        jr   nz,$3737
371f: 30 ff        jr   nc,$3720
3721: f4 e9 08     call p,$08E9
3724: 50           ld   d,b
3725: ff           rst  $38
3726: f4 fd 3b     call p,$3BFD
3729: 38 fd        jr   c,$3728
372b: b1           or   c
372c: 38 fb        jr   c,$3729
372e: 70           ld   (hl),b
372f: a0           and  b
3730: ff           rst  $38
3731: f4 18 10     call p,$1018
3734: ff           rst  $38
3735: f4 e6 08     call p,$08E6
3738: 18 18        jr   $3752
373a: 28 ff        jr   z,$373B
373c: f4 f5 e9     call p,$E9F5
373f: fd           db   $fd
3740: 3b           dec  sp
3741: 38 ff        jr   c,$3742
3743: f5           push af
3744: 08           ex   af,af'
3745: 10 ff        djnz $3746
3747: f5           push af
3748: fd           db   $fd
3749: c1           pop  bc
374a: 37           scf
374b: fd           db   $fd
374c: b1           or   c
374d: 38 fb        jr   c,$374A
374f: 70           ld   (hl),b
3750: a0           and  b
3751: 18 30        jr   $3783
3753: ff           rst  $38
3754: f4 f5 18     call p,$18F5
3757: 35           dec  (hl)
3758: dd           db   $dd
3759: fd           db   $fd
375a: d7           rst  $10
375b: 38 08        jr   c,$3765
375d: 20 ff        jr   nz,$375E
375f: f4 f5 18     call p,$18F5
3762: 20 fd        jr   nz,$3761
3764: d7           rst  $10
3765: 38 08        jr   c,$376F
3767: 35           dec  (hl)
3768: ff           rst  $38
3769: f4 f5 08     call p,$08F5
376c: 30 f3        jr   nc,$3761
376e: 60           ld   h,b
376f: 01 ff f5     ld   bc,$F5FF
3772: fe fe        cp   $FE
3774: 36 e8        ld   (hl),$E8
3776: fe fe        cp   $FE
3778: 36 ec        ld   (hl),$EC
377a: ee fe        xor  $FE
377c: d1           pop  de
377d: 37           scf
377e: ec ee fe     call pe,$FEEE
3781: 00           nop
3782: 38 eb        jr   c,$376F
3784: fb           ei
3785: a0           and  b
3786: a0           and  b
3787: f7           rst  $30
3788: 1b           dec  de
3789: 61           ld   h,c
378a: 40           ld   b,b
378b: 03           inc  bc
378c: f7           rst  $30
378d: 9b           sbc  a,e
378e: 60           ld   h,b
378f: 40           ld   b,b
3790: 03           inc  bc
3791: f7           rst  $30
3792: 5b           ld   e,e
3793: 60           ld   h,b
3794: 40           ld   b,b
3795: 03           inc  bc
3796: f7           rst  $30
3797: 1b           dec  de
3798: 60           ld   h,b
3799: 40           ld   b,b
379a: 03           inc  bc
379b: f7           rst  $30
379c: db 5f        in   a,($5F)
379e: 40           ld   b,b
379f: 03           inc  bc
37a0: ec 50 03     call pe,$0350
37a3: f7           rst  $30
37a4: 1b           dec  de
37a5: 60           ld   h,b
37a6: 50           ld   d,b
37a7: 03           inc  bc
37a8: f7           rst  $30
37a9: 5b           ld   e,e
37aa: 60           ld   h,b
37ab: 50           ld   d,b
37ac: 03           inc  bc
37ad: f7           rst  $30
37ae: 9b           sbc  a,e
37af: 60           ld   h,b
37b0: 50           ld   d,b
37b1: 03           inc  bc
37b2: f7           rst  $30
37b3: 1b           dec  de
37b4: 61           ld   h,c
37b5: 50           ld   d,b
37b6: 03           inc  bc
37b7: fb           ei
37b8: 70           ld   (hl),b
37b9: a0           and  b
37ba: f7           rst  $30
37bb: 3b           dec  sp
37bc: 5f           ld   e,a
37bd: eb           ex   de,hl
37be: f8           ret  m
37bf: 20 fc        jr   nz,$37BD
37c1: eb           ex   de,hl
37c2: fb           ei
37c3: a0           and  b
37c4: a0           and  b
37c5: f7           rst  $30
37c6: 1b           dec  de
37c7: 61           ld   h,c
37c8: 42           ld   b,d
37c9: 0a           ld   a,(bc)
37ca: ed 7a        adc  hl,sp
37cc: 37           scf
37cd: 79           ld   a,c
37ce: 37           scf
37cf: 7a           ld   a,d
37d0: 37           scf
37d1: f7           rst  $30
37d2: db 60        in   a,($60)
37d4: 43           ld   b,e
37d5: 06 44        ld   b,$44
37d7: 03           inc  bc
37d8: f7           rst  $30
37d9: 3b           dec  sp
37da: 60           ld   h,b
37db: 45           ld   b,l
37dc: 03           inc  bc
37dd: f7           rst  $30
37de: fb           ei
37df: 5f           ld   e,a
37e0: 46           ld   b,(hl)
37e1: 03           inc  bc
37e2: f7           rst  $30
37e3: 9b           sbc  a,e
37e4: 5f           ld   e,a
37e5: 87           add  a,a
37e6: 04           inc  b
37e7: ec 09 04     call pe,$0409
37ea: f7           rst  $30
37eb: fb           ei
37ec: 5f           ld   e,a
37ed: 4a           ld   c,d
37ee: 03           inc  bc
37ef: f7           rst  $30
37f0: 3b           dec  sp
37f1: 60           ld   h,b
37f2: 4b           ld   c,e
37f3: 03           inc  bc
37f4: f7           rst  $30
37f5: db 60        in   a,($60)
37f7: 4c           ld   c,h
37f8: 06 ed        ld   b,$ED
37fa: 7f           ld   a,a
37fb: 37           scf
37fc: 7e           ld   a,(hl)
37fd: 37           scf
37fe: 7f           ld   a,a
37ff: 37           scf
3800: f7           rst  $30
3801: 1b           dec  de
3802: 61           ld   h,c
3803: 4e           ld   c,(hl)
3804: 0a           ld   a,(bc)
3805: f8           ret  m
3806: 20 fb        jr   nz,$3803
3808: 70           ld   (hl),b
3809: a0           and  b
380a: f7           rst  $30
380b: 3b           dec  sp
380c: 5f           ld   e,a
380d: eb           ex   de,hl
380e: fc fb a0     call m,$A0FB
3811: a0           and  b
3812: f7           rst  $30
3813: 1b           dec  de
3814: 61           ld   h,c
3815: 5e           ld   e,(hl)
3816: 03           inc  bc
3817: f7           rst  $30
3818: db 60        in   a,($60)
381a: 5d           ld   e,l
381b: 03           inc  bc
381c: f7           rst  $30
381d: 3b           dec  sp
381e: 60           ld   h,b
381f: 5c           ld   e,h
3820: 06 40        ld   b,$40
3822: 02           ld   (bc),a
3823: ee 50        xor  $50
3825: 02           ld   (bc),a
3826: 54           ld   d,h
3827: 06 f7        ld   b,$F7
3829: db 60        in   a,($60)
382b: 53           ld   d,e
382c: 03           inc  bc
382d: f7           rst  $30
382e: 1b           dec  de
382f: 61           ld   h,c
3830: 52           ld   d,d
3831: 03           inc  bc
3832: f7           rst  $30
3833: 3b           dec  sp
3834: 5f           ld   e,a
3835: fb           ei
3836: 70           ld   (hl),b
3837: a0           and  b
3838: f8           ret  m
3839: 20 fc        jr   nz,$3837
383b: f0           ret  p
383c: eb           ex   de,hl
383d: fb           ei
383e: a0           and  b
383f: a0           and  b
3840: f7           rst  $30
3841: 1b           dec  de
3842: 61           ld   h,c
3843: 5f           ld   e,a
3844: 06 f7        ld   b,$F7
3846: db 60        in   a,($60)
3848: 5e           ld   e,(hl)
3849: 06 f7        ld   b,$F7
384b: 3b           dec  sp
384c: 60           ld   h,b
384d: 5d           ld   e,l
384e: 06 f7        ld   b,$F7
3850: 9b           sbc  a,e
3851: 5f           ld   e,a
3852: 5c           ld   e,h
3853: 06 ee        ld   b,$EE
3855: 53           ld   d,e
3856: 06 f7        ld   b,$F7
3858: 3b           dec  sp
3859: 60           ld   h,b
385a: 52           ld   d,d
385b: 06 f7        ld   b,$F7
385d: db 60        in   a,($60)
385f: 51           ld   d,c
3860: 06 f7        ld   b,$F7
3862: 1b           dec  de
3863: 61           ld   h,c
3864: 50           ld   d,b
3865: 06 f7        ld   b,$F7
3867: 3b           dec  sp
3868: 5f           ld   e,a
3869: fb           ei
386a: 70           ld   (hl),b
386b: a0           and  b
386c: f8           ret  m
386d: 20 eb        jr   nz,$385A
386f: f0           ret  p
3870: fc f7 1b     call m,$1BF7
3873: 61           ld   h,c
3874: 88           adc  a,b
3875: 02           ld   (bc),a
3876: ed 7d        reti
3878: 38 c4        jr   c,$383E
387a: 38 7d        jr   c,$38F9
387c: 38 fd        jr   c,$387B
387e: b1           or   c
387f: 38 f7        jr   c,$3878
3881: 1b           dec  de
3882: 61           ld   h,c
3883: fb           ei
3884: a0           and  b
3885: a0           and  b
3886: eb           ex   de,hl
3887: 80           add  a,b
3888: 08           ex   af,af'
3889: f7           rst  $30
388a: db 60        in   a,($60)
388c: 40           ld   b,b
388d: 04           inc  b
388e: f7           rst  $30
388f: 3b           dec  sp
3890: 60           ld   h,b
3891: 40           ld   b,b
3892: 06 50        ld   b,$50
3894: 06 f7        ld   b,$F7
3896: db 60        in   a,($60)
3898: 50           ld   d,b
3899: 04           inc  b
389a: ee f7        xor  $F7
389c: 1b           dec  de
389d: 61           ld   h,c
389e: 50           ld   d,b
389f: 08           ex   af,af'
38a0: eb           ex   de,hl
38a1: f8           ret  m
38a2: 20 fd        jr   nz,$38A1
38a4: b1           or   c
38a5: 38 f7        jr   c,$389E
38a7: 1b           dec  de
38a8: 61           ld   h,c
38a9: fb           ei
38aa: 70           ld   (hl),b
38ab: a0           and  b
38ac: f7           rst  $30
38ad: 3b           dec  sp
38ae: 5f           ld   e,a
38af: f3           di
38b0: ef           rst  $28
38b1: fb           ei
38b2: 88           adc  a,b
38b3: a0           and  b
38b4: 60           ld   h,b
38b5: 04           inc  b
38b6: fb           ei
38b7: 8e           adc  a,(hl)
38b8: a0           and  b
38b9: 60           ld   h,b
38ba: 08           ex   af,af'
38bb: fb           ei
38bc: 88           adc  a,b
38bd: a0           and  b
38be: 60           ld   h,b
38bf: 04           inc  b
38c0: f7           rst  $30
38c1: 3b           dec  sp
38c2: 5f           ld   e,a
38c3: fc ee fe     call m,$FEEE
38c6: 7d           ld   a,l
38c7: 38 f7        jr   c,$38C0
38c9: 7b           ld   a,e
38ca: 60           ld   h,b
38cb: 48           ld   c,b
38cc: 04           inc  b
38cd: 58           ld   e,b
38ce: 04           inc  b
38cf: ef           rst  $28
38d0: e5           push hl
38d1: fd           db   $fd
38d2: d7           rst  $10
38d3: 38 f3        jr   c,$38C8
38d5: 60           ld   h,b
38d6: 01 e5 fb     ld   bc,$FBE5
38d9: 88           adc  a,b
38da: a0           and  b
38db: 68           ld   l,b
38dc: 08           ex   af,af'
38dd: f6 1a        or   $1A
38df: fb           ei
38e0: b8           cp   b
38e1: a0           and  b
38e2: 68           ld   l,b
38e3: 20 fb        jr   nz,$38E0
38e5: 88           adc  a,b
38e6: a0           and  b
38e7: 68           ld   l,b
38e8: 01 fb be     ld   bc,$BEFB
38eb: a0           and  b
38ec: 68           ld   l,b
38ed: 01 f6 1a     ld   bc,$1AF6
38f0: e4 ac 36     call po,$36AC
38f3: fb           ei
38f4: c4 a0 68     call nz,$68A0
38f7: 10 e2        djnz $38DB
38f9: fb           ei
38fa: be           cp   (hl)
38fb: a0           and  b
38fc: 68           ld   l,b
38fd: 01 fb 88     ld   bc,$88FB
3900: a0           and  b
3901: 68           ld   l,b
3902: 20 fb        jr   nz,$38FF
3904: 70           ld   (hl),b
3905: a0           and  b
3906: e5           push hl
3907: fc 00 00     call m,$0000
390a: 9c           sbc  a,h
390b: 86           add  a,(hl)
390c: 00           nop
390d: 22 80 00     ld   ($0080),hl
3910: 00           nop
3911: 5b           ld   e,e
3912: 5f           ld   e,a
3913: 12           ld   (de),a
3914: 12           ld   (de),a
3915: 0c           inc  c
3916: 0c           inc  c
3917: 3a 39 00     ld   a,($0039)
391a: fa a0 00     jp   m,$00A0
391d: 00           nop
391e: 00           nop
391f: 47           ld   b,a
3920: 39           add  hl,sp
3921: 00           nop
3922: 00           nop
3923: 12           ld   (de),a
3924: a1           and  c
3925: 00           nop
3926: 00           nop
3927: 29           add  hl,hl
3928: 39           add  hl,sp
3929: 80           add  a,b
392a: 00           nop
392b: 80           add  a,b
392c: 00           nop
392d: 00           nop
392e: 00           nop
392f: 14           inc  d
3930: 02           ld   (bc),a
3931: 02           ld   (bc),a
3932: 00           nop
3933: 1c           inc  e
3934: 00           nop
3935: 05           dec  b
3936: 04           inc  b
3937: 0c           inc  c
3938: 0c           inc  c
3939: 04           inc  b
393a: 18 1e        jr   $395A
393c: f5           push af
393d: f5           push af
393e: 18 0a        jr   $394A
3940: f5           push af
3941: 18 14        jr   $3957
3943: f4 18 0e     call p,$0E18
3946: ff           rst  $38
3947: 18 0a        jr   $3953
3949: ff           rst  $38
394a: 08           ex   af,af'
394b: 14           inc  d
394c: ff           rst  $38
394d: 18 0a        jr   $3959
394f: f4 18 0a     call p,$0A18
3952: f5           push af
3953: 18 1e        jr   $3973
3955: 08           ex   af,af'
3956: 1e db        ld   e,$DB
3958: b1           or   c
3959: 39           add  hl,sp
395a: 18 1e        jr   $397A
395c: ea fd 32     jp   pe,$32FD
395f: 3a dc 08     ld   a,($08DC)
3962: 28 ff        jr   z,$3963
3964: db b1        in   a,($B1)
3966: 39           add  hl,sp
3967: 18 14        jr   $397D
3969: ff           rst  $38
396a: 18 14        jr   $3980
396c: f4 08 14     call p,$1408
396f: f5           push af
3970: db b1        in   a,($B1)
3972: 39           add  hl,sp
3973: 08           ex   af,af'
3974: 14           inc  d
3975: f4 db b1     call p,$B1DB
3978: 39           add  hl,sp
3979: 18 14        jr   $398F
397b: ff           rst  $38
397c: 18 0a        jr   $3988
397e: f4 18 0a     call p,$0A18
3981: f4 08 14     call p,$1408
3984: db b1        in   a,($B1)
3986: 39           add  hl,sp
3987: 18 1e        jr   $39A7
3989: f4 08 14     call p,$1408
398c: db b1        in   a,($B1)
398e: 39           add  hl,sp
398f: 18 14        jr   $39A5
3991: f4 08 14     call p,$1408
3994: db b1        in   a,($B1)
3996: 39           add  hl,sp
3997: 18 14        jr   $39AD
3999: f4 08 14     call p,$1408
399c: db b1        in   a,($B1)
399e: 39           add  hl,sp
399f: 18 1e        jr   $39BF
39a1: ff           rst  $38
39a2: 18 0a        jr   $39AE
39a4: ff           rst  $38
39a5: 18 12        jr   $39B9
39a7: f4 08 50     call p,$5008
39aa: f4 db b1     call p,$B1DB
39ad: 39           add  hl,sp
39ae: fe 47        cp   $47
39b0: 39           add  hl,sp
39b1: f7           rst  $30
39b2: db 5f        in   a,($5F)
39b4: fb           ei
39b5: 72           ld   (hl),d
39b6: a1           and  c
39b7: 98           sbc  a,b
39b8: 32 f4 98     ld   ($98F4),a
39bb: 0c           inc  c
39bc: da fb fa     jp   c,$FAFB
39bf: a0           and  b
39c0: f4 f7 5b     call p,$5BF7
39c3: 5f           ld   e,a
39c4: 08           ex   af,af'
39c5: 1e f4        ld   e,$F4
39c7: 08           ex   af,af'
39c8: 1e ff        ld   e,$FF
39ca: 08           ex   af,af'
39cb: 19           add  hl,de
39cc: f4 08 08     call p,$0808
39cf: d9           exx
39d0: fc df da     call m,$DADF
39d3: d9           exx
39d4: fb           ei
39d5: fa a0 fd     jp   m,$FDA0
39d8: f2 39 60     jp   p,$6039
39db: 04           inc  b
39dc: fd           db   $fd
39dd: f2 39 60     jp   p,$6039
39e0: 04           inc  b
39e1: fd           db   $fd
39e2: f2 39 60     jp   p,$6039
39e5: 04           inc  b
39e6: fd           db   $fd
39e7: f2 39 60     jp   p,$6039
39ea: 04           inc  b
39eb: fd           db   $fd
39ec: f2 39 60     jp   p,$6039
39ef: 04           inc  b
39f0: f3           di
39f1: ef           rst  $28
39f2: f7           rst  $30
39f3: fb           ei
39f4: 60           ld   h,b
39f5: ed           db   $ed
39f6: fc 39 1c     call m,$1C39
39f9: 3a fc 39     ld   a,($39FC)
39fc: 82           add  a,d
39fd: 02           ld   (bc),a
39fe: 83           add  a,e
39ff: 02           ld   (bc),a
3a00: f7           rst  $30
3a01: 3b           dec  sp
3a02: 60           ld   h,b
3a03: 84           add  a,h
3a04: 02           ld   (bc),a
3a05: 86           add  a,(hl)
3a06: 02           ld   (bc),a
3a07: 8a           adc  a,d
3a08: 02           ld   (bc),a
3a09: 8c           adc  a,h
3a0a: 02           ld   (bc),a
3a0b: f7           rst  $30
3a0c: fb           ei
3a0d: 60           ld   h,b
3a0e: 8d           adc  a,l
3a0f: 02           ld   (bc),a
3a10: 8e           adc  a,(hl)
3a11: 02           ld   (bc),a
3a12: fb           ei
3a13: fa a0 f7     jp   m,$F7A0
3a16: 5b           ld   e,e
3a17: 5f           ld   e,a
3a18: df           rst  $18
3a19: f8           ret  m
3a1a: 22 fc e0     ld   ($E0FC),hl
3a1d: 29           add  hl,hl
3a1e: 39           add  hl,sp
3a1f: de 00        sbc  a,$00
3a21: 12           ld   (de),a
3a22: 14           inc  d
3a23: 04           inc  b
3a24: fb           ei
3a25: 5a           ld   e,d
3a26: a1           and  c
3a27: fe fc        cp   $FC
3a29: 39           add  hl,sp
3a2a: df           rst  $18
3a2b: da d9 fd     jp   c,$FDD9
3a2e: 32 3a ff     ld   ($FF3A),a
3a31: ef           rst  $28
3a32: fb           ei
3a33: 54           ld   d,h
3a34: a1           and  c
3a35: 60           ld   h,b
3a36: 01 fb 30     ld   bc,$30FB
3a39: a1           and  c
3a3a: 60           ld   h,b
3a3b: 01 e0 29     ld   bc,$29E0
3a3e: 39           add  hl,sp
3a3f: fb           ei
3a40: 4e           ld   c,(hl)
3a41: a1           and  c
3a42: 60           ld   h,b
3a43: 01 de 00     ld   bc,$00DE
3a46: 12           ld   (de),a
3a47: 14           inc  d
3a48: 04           inc  b
3a49: fb           ei
3a4a: 5a           ld   e,d
3a4b: a1           and  c
3a4c: 60           ld   h,b
3a4d: 30 f7        jr   nc,$3A46
3a4f: fb           ei
3a50: 60           ld   h,b
3a51: 82           add  a,d
3a52: 02           ld   (bc),a
3a53: 83           add  a,e
3a54: 02           ld   (bc),a
3a55: f7           rst  $30
3a56: 3b           dec  sp
3a57: 60           ld   h,b
3a58: 84           add  a,h
3a59: 02           ld   (bc),a
3a5a: 86           add  a,(hl)
3a5b: 02           ld   (bc),a
3a5c: 8a           adc  a,d
3a5d: 02           ld   (bc),a
3a5e: 8c           adc  a,h
3a5f: 02           ld   (bc),a
3a60: f7           rst  $30
3a61: fb           ei
3a62: 60           ld   h,b
3a63: 8d           adc  a,l
3a64: 02           ld   (bc),a
3a65: 8e           adc  a,(hl)
3a66: 02           ld   (bc),a
3a67: f8           ret  m
3a68: 22 f7 5b     ld   ($5BF7),hl
3a6b: 5f           ld   e,a
3a6c: de 00        sbc  a,$00
3a6e: 14           inc  d
3a6f: 02           ld   (bc),a
3a70: 02           ld   (bc),a
3a71: fb           ei
3a72: 4e           ld   c,(hl)
3a73: a1           and  c
3a74: 60           ld   h,b
3a75: 01 df fb     ld   bc,$FBDF
3a78: 30 a1        jr   nc,$3A1B
3a7a: 60           ld   h,b
3a7b: 01 fb 54     ld   bc,$54FB
3a7e: a1           and  c
3a7f: 60           ld   h,b
3a80: 01 fb fa     ld   bc,$FAFB
3a83: a0           and  b
3a84: fc df da     call m,$DADF
3a87: d9           exx
3a88: fb           ei
3a89: 54           ld   d,h
3a8a: a1           and  c
3a8b: 60           ld   h,b
3a8c: 01 fb 30     ld   bc,$30FB
3a8f: a1           and  c
3a90: 60           ld   h,b
3a91: 01 e0 29     ld   bc,$29E0
3a94: 39           add  hl,sp
3a95: fb           ei
3a96: 4e           ld   c,(hl)
3a97: a1           and  c
3a98: 60           ld   h,b
3a99: 01 de 00     ld   bc,$00DE
3a9c: 14           inc  d
3a9d: 14           inc  d
3a9e: 04           inc  b
3a9f: fb           ei
3aa0: 5a           ld   e,d
3aa1: a1           and  c
3aa2: 60           ld   h,b
3aa3: 30 de        jr   nc,$3A83
3aa5: 00           nop
3aa6: 14           inc  d
3aa7: 02           ld   (bc),a
3aa8: 02           ld   (bc),a
3aa9: fb           ei
3aaa: 4e           ld   c,(hl)
3aab: a1           and  c
3aac: 60           ld   h,b
3aad: 01 df fb     ld   bc,$FBDF
3ab0: 30 a1        jr   nc,$3A53
3ab2: 60           ld   h,b
3ab3: 01 fb 54     ld   bc,$54FB
3ab6: a1           and  c
3ab7: 60           ld   h,b
3ab8: 01 fb fa     ld   bc,$FAFB
3abb: a0           and  b
3abc: 18 02        jr   $3AC0
3abe: ef           rst  $28
3abf: 00           nop
3ac0: 00           nop
3ac1: 9c           sbc  a,h
3ac2: c6 00        add  a,$00
3ac4: 18 80        jr   $3A46
3ac6: 00           nop
3ac7: 18 db        jr   $3AA4
3ac9: 5e           ld   e,(hl)
3aca: 03           inc  bc
3acb: 06 0b        ld   b,$0B
3acd: 0b           dec  bc
3ace: 22 3c 00     ld   ($003C),hl
3ad1: f0           ret  p
3ad2: 3a 00 00     ld   a,($0000)
3ad5: 00           nop
3ad6: 00           nop
3ad7: 00           nop
3ad8: 06 00        ld   b,$00
3ada: 00           nop
3adb: 00           nop
3adc: 00           nop
3add: 00           nop
3ade: 80           add  a,b
3adf: 04           inc  b
3ae0: 18 3b        jr   $3B1D
3ae2: 60           ld   h,b
3ae3: 06 01        ld   b,$01
3ae5: 03           inc  bc
3ae6: 03           inc  bc
3ae7: 81           add  a,c
3ae8: 04           inc  b
3ae9: 18 3b        jr   $3B26
3aeb: 60           ld   h,b
3aec: 06 01        ld   b,$01
3aee: 03           inc  bc
3aef: 03           inc  bc
3af0: 10 3b        djnz $3B2D
3af2: 1d           dec  e
3af3: 3b           dec  sp
3af4: 10 3b        djnz $3B31
3af6: 2a 3b 37     ld   hl,($373B)
3af9: 3b           dec  sp
3afa: 46           ld   b,(hl)
3afb: 3b           dec  sp
3afc: 53           ld   d,e
3afd: 3b           dec  sp
3afe: 53           ld   d,e
3aff: 3b           dec  sp
3b00: 53           ld   d,e
3b01: 3b           dec  sp
3b02: 46           ld   b,(hl)
3b03: 3b           dec  sp
3b04: 37           scf
3b05: 3b           dec  sp
3b06: 37           scf
3b07: 3b           dec  sp
3b08: 64           ld   h,h
3b09: 3b           dec  sp
3b0a: 91           sub  c
3b0b: 3b           dec  sp
3b0c: b6           or   (hl)
3b0d: 3b           dec  sp
3b0e: d3 3b        out  ($3B),a
3b10: fc 08 03     call m,$0308
3b13: c0           ret  nz
3b14: c2 c4 04     jp   nz,$04C4
3b17: 08           ex   af,af'
3b18: 03           inc  bc
3b19: c1           pop  bc
3b1a: c3 c5 82     jp   $82C5
3b1d: fc 09 03     call m,$0309
3b20: c0           ret  nz
3b21: c7           rst  $00
3b22: c9           ret
3b23: 04           inc  b
3b24: 09           add  hl,bc
3b25: 03           inc  bc
3b26: c6 c8        add  a,$C8
3b28: ca 82 fc     jp   z,$FC82
3b2b: 08           ex   af,af'
3b2c: 03           inc  bc
3b2d: c0           ret  nz
3b2e: cc ce 04     call z,$04CE
3b31: 08           ex   af,af'
3b32: 03           inc  bc
3b33: cb cd        set  1,l
3b35: cf           rst  $08
3b36: 82           add  a,d
3b37: fc 10 04     call m,$0410
3b3a: d0           ret  nc
3b3b: d2 d4 d6     jp   nc,$D6D4
3b3e: 04           inc  b
3b3f: 10 04        djnz $3B45
3b41: d1           pop  de
3b42: d3 d5        out  ($D5),a
3b44: d7           rst  $10
3b45: 80           add  a,b
3b46: fc 08 03     call m,$0308
3b49: dd           db   $dd
3b4a: df           rst  $18
3b4b: e1           pop  hl
3b4c: 04           inc  b
3b4d: 08           ex   af,af'
3b4e: 03           inc  bc
3b4f: de e0        sbc  a,$E0
3b51: e2 82 fc     jp   po,$FC82
3b54: 08           ex   af,af'
3b55: 03           inc  bc
3b56: c0           ret  nz
3b57: d8           ret  c
3b58: da 04 08     jp   c,$0804
3b5b: 03           inc  bc
3b5c: f7           rst  $30
3b5d: d9           exx
3b5e: db 0c        in   a,($0C)
3b60: 00           nop
3b61: 01 dc 81     ld   bc,$81DC
3b64: fa 08 01     jp   m,$0108
3b67: e7           rst  $20
3b68: 06 08        ld   b,$08
3b6a: 01 e7 06     ld   bc,$06E7
3b6d: f8           ret  m
3b6e: 01 e7 fa     ld   bc,$FAE7
3b71: f8           ret  m
3b72: 01 e7 00     ld   bc,$00E7
3b75: 0a           ld   a,(bc)
3b76: 01 e6 08     ld   bc,$08E6
3b79: 00           nop
3b7a: 01 e6 00     ld   bc,$00E6
3b7d: f6 01        or   $01
3b7f: e6 f8        and  $F8
3b81: 00           nop
3b82: 01 e6 00     ld   bc,$00E6
3b85: 06 01        ld   b,$01
3b87: e5           push hl
3b88: 00           nop
3b89: fa 01 e5     jp   m,$E501
3b8c: 00           nop
3b8d: 00           nop
3b8e: 01 e5 80     ld   bc,$80E5
3b91: fb           ei
3b92: 05           dec  b
3b93: 01 e7 05     ld   bc,$05E7
3b96: 05           dec  b
3b97: 01 e7 fb     ld   bc,$FBE7
3b9a: fb           ei
3b9b: 01 e7 05     ld   bc,$05E7
3b9e: fb           ei
3b9f: 01 e6 00     ld   bc,$00E6
3ba2: 00           nop
3ba3: 01 e6 00     ld   bc,$00E6
3ba6: 08           ex   af,af'
3ba7: 01 e6 08     ld   bc,$08E6
3baa: 00           nop
3bab: 01 e5 00     ld   bc,$00E5
3bae: f8           ret  m
3baf: 01 e5 f8     ld   bc,$F8E5
3bb2: 00           nop
3bb3: 01 e5 82     ld   bc,$82E5
3bb6: fd           db   $fd
3bb7: 05           dec  b
3bb8: 01 e7 03     ld   bc,$03E7
3bbb: 05           dec  b
3bbc: 01 e7 fd     ld   bc,$FDE7
3bbf: fb           ei
3bc0: 01 e7 03     ld   bc,$03E7
3bc3: fb           ei
3bc4: 01 e7 00     ld   bc,$00E7
3bc7: 0a           ld   a,(bc)
3bc8: 01 e6 00     ld   bc,$00E6
3bcb: f6 01        or   $01
3bcd: e6 00        and  $00
3bcf: 00           nop
3bd0: 01 e5 82     ld   bc,$82E5
3bd3: fe 02        cp   $02
3bd5: 01 e6 02     ld   bc,$02E6
3bd8: 02           ld   (bc),a
3bd9: 01 e6 fe     ld   bc,$FEE6
3bdc: fe 01        cp   $01
3bde: e6 02        and  $02
3be0: fe 01        cp   $01
3be2: e6 83        and  $83
3be4: 00           nop
3be5: 01 01 02     ld   bc,$0201
3be8: 01 01 02     ld   bc,$0201
3beb: 01 01 00     ld   bc,$0001
3bee: 02           ld   (bc),a
3bef: ff           rst  $38
3bf0: 01 ff 01     ld   bc,$01FF
3bf3: fe 00        cp   $00
3bf5: ff           rst  $38
3bf6: ff           rst  $38
3bf7: fe ff        cp   $FF
3bf9: ff           rst  $38
3bfa: fe ff        cp   $FF
3bfc: ff           rst  $38
3bfd: 00           nop
3bfe: fe 01        cp   $01
3c00: ff           rst  $38
3c01: 01 ff 02     ld   bc,$02FF
3c04: 16 01        ld   d,$01
3c06: 14           inc  d
3c07: 04           inc  b
3c08: 12           ld   (de),a
3c09: 02           ld   (bc),a
3c0a: 10 06        djnz $3C12
3c0c: 0e 02        ld   c,$02
3c0e: 0c           inc  c
3c0f: 04           inc  b
3c10: 1a           ld   a,(de)
3c11: 01 ff 1a     ld   bc,$1AFF
3c14: 01 1c 04     ld   bc,$041C
3c17: 1e 02        ld   e,$02
3c19: 00           nop
3c1a: 06 02        ld   b,$02
3c1c: 02           ld   (bc),a
3c1d: 04           inc  b
3c1e: 04           inc  b
3c1f: 06 01        ld   b,$01
3c21: ff           rst  $38
3c22: f7           rst  $30
3c23: 1b           dec  de
3c24: 61           ld   h,c
3c25: f6 13        or   $13
3c27: 02           ld   (bc),a
3c28: 03           inc  bc
3c29: 04           inc  b
3c2a: 03           inc  bc
3c2b: 0c           inc  c
3c2c: 03           inc  bc
3c2d: 0e 03        ld   c,$03
3c2f: f8           ret  m
3c30: 18 f6        jr   $3C28
3c32: 13           inc  de
3c33: 02           ld   (bc),a
3c34: 03           inc  bc
3c35: 04           inc  b
3c36: 03           inc  bc
3c37: 0c           inc  c
3c38: 03           inc  bc
3c39: 0e 03        ld   c,$03
3c3b: f8           ret  m
3c3c: 18 f6        jr   $3C34
3c3e: 13           inc  de
3c3f: 02           ld   (bc),a
3c40: 03           inc  bc
3c41: 04           inc  b
3c42: 03           inc  bc
3c43: 0c           inc  c
3c44: 03           inc  bc
3c45: 0e 03        ld   c,$03
3c47: f7           rst  $30
3c48: db 5e        in   a,($5E)
3c4a: f8           ret  m
3c4b: 18 d8        jr   $3C25
3c4d: 00           nop
3c4e: 9c           sbc  a,h
3c4f: 86           add  a,(hl)
3c50: 00           nop
3c51: 2c           inc  l
3c52: 00           nop
3c53: 00           nop
3c54: 9a           sbc  a,d
3c55: 02           ld   (bc),a
3c56: 00           nop
3c57: 48           ld   c,b
3c58: 80           add  a,b
3c59: 80           add  a,b
3c5a: 00           nop
3c5b: 00           nop
3c5c: 00           nop
3c5d: 07           rlca
3c5e: 07           rlca
3c5f: 03           inc  bc
3c60: 03           inc  bc
3c61: 00           nop
3c62: 00           nop
3c63: e3           ex   (sp),hl
3c64: 0c           inc  c
3c65: 00           nop
3c66: 00           nop
3c67: 84           add  a,h
3c68: 04           inc  b
3c69: 03           inc  bc
3c6a: 03           inc  bc
3c6b: 03           inc  bc
3c6c: 03           inc  bc
3c6d: 00           nop
3c6e: 00           nop
3c6f: 00           nop
3c70: 00           nop
3c71: c0           ret  nz
3c72: c4 c8 cc     call nz,$CCC8
3c75: d0           ret  nc
3c76: d2 cc dc     jp   nc,$DCCC
3c79: d2 d4 d6     jp   nc,$D6D4
3c7c: d6 d6        sub  $D6
3c7e: d6 d6        sub  $D6
3c80: d6 d6        sub  $D6
3c82: d6 d6        sub  $D6
3c84: d6 d6        sub  $D6
3c86: d6 d4        sub  $D4
3c88: d2 cc cc     jp   nc,$CCCC
3c8b: cc e0 e0     call z,$E0E0
3c8e: cc e0 cc     call z,$CCE0
3c91: cc e0 e0     call z,$E0E0
3c94: cc e0 cc     call z,$CCE0
3c97: e0           ret  po
3c98: cc e0 e0     call z,$E0E0
3c9b: cc cc e0     call z,$E0CC
3c9e: cc e0 e0     call z,$E0E0
3ca1: cc cc e0     call z,$E0CC
3ca4: cc cc e0     call z,$E0CC
3ca7: cc cc f9     call z,$F9CC
3caa: 14           inc  d
3cab: 06 c9        ld   b,$C9
3cad: cb cd        set  1,l
3caf: cf           rst  $08
3cb0: d1           pop  de
3cb1: d3 01        out  ($01),a
3cb3: 14           inc  d
3cb4: 06 ca        ld   b,$CA
3cb6: cc ce d0     call z,$D0CE
3cb9: d2 d4 80     jp   nc,$80D4
3cbc: f9           ld   sp,hl
3cbd: 14           inc  d
3cbe: 06 9b        ld   b,$9B
3cc0: 9d           sbc  a,l
3cc1: cd cf d1     call $D1CF
3cc4: d3 01        out  ($01),a
3cc6: 14           inc  d
3cc7: 06 ca        ld   b,$CA
3cc9: cc ce d0     call z,$D0CE
3ccc: d2 d4 80     jp   nc,$80D4
3ccf: 00           nop
3cd0: 00           nop
3cd1: 96           sub  (hl)
3cd2: cc 00 1c     call z,$1C00
3cd5: 80           add  a,b
3cd6: 00           nop
3cd7: 18 7b        jr   $3D54
3cd9: 5e           ld   e,(hl)
3cda: 06 04        ld   b,$04
3cdc: 0d           dec  c
3cdd: 0d           dec  c
3cde: 00           nop
3cdf: 00           nop
3ce0: 00           nop
3ce1: f6 3c        or   $3C
3ce3: 00           nop
3ce4: 00           nop
3ce5: 00           nop
3ce6: 00           nop
3ce7: 00           nop
3ce8: 03           inc  bc
3ce9: 00           nop
3cea: fe 3c        cp   $3C
3cec: 00           nop
3ced: 20 08        jr   nz,$3CF7
3cef: 00           nop
3cf0: 00           nop
3cf1: 00           nop
3cf2: 00           nop
3cf3: 10 00        djnz $3CF5
3cf5: f8           ret  m
3cf6: 1a           ld   a,(de)
3cf7: 3d           dec  a
3cf8: 31 3d 48     ld   sp,$483D
3cfb: 3d           dec  a
3cfc: 5f           ld   e,a
3cfd: 3d           dec  a
3cfe: ea 3d 01     jp   pe,$013D
3d01: 3e ea        ld   a,$EA
3d03: 3d           dec  a
3d04: 01 3e ea     ld   bc,$EA3E
3d07: 3d           dec  a
3d08: 1a           ld   a,(de)
3d09: 3d           dec  a
3d0a: 31 3d 76     ld   sp,$763D
3d0d: 3d           dec  a
3d0e: 91           sub  c
3d0f: 3d           dec  a
3d10: b0           or   b
3d11: 3d           dec  a
3d12: 91           sub  c
3d13: 3d           dec  a
3d14: b0           or   b
3d15: 3d           dec  a
3d16: cf           rst  $08
3d17: 3d           dec  a
3d18: 76           halt
3d19: 3d           dec  a
3d1a: fc 0c 04     call m,$040C
3d1d: 74           ld   (hl),h
3d1e: 76           halt
3d1f: 78           ld   a,b
3d20: 7a           ld   a,d
3d21: 04           inc  b
3d22: 0c           inc  c
3d23: 04           inc  b
3d24: 75           ld   (hl),l
3d25: 77           ld   (hl),a
3d26: 79           ld   a,c
3d27: 7b           ld   a,e
3d28: 0c           inc  c
3d29: f4 01 7c     call p,$7C01
3d2c: 14           inc  d
3d2d: f4 01 7d     call p,$7D01
3d30: 81           add  a,c
3d31: fd           db   $fd
3d32: 0c           inc  c
3d33: 04           inc  b
3d34: 8b           adc  a,e
3d35: 8c           adc  a,h
3d36: 78           ld   a,b
3d37: 86           add  a,(hl)
3d38: 05           dec  b
3d39: 0c           inc  c
3d3a: 04           inc  b
3d3b: 75           ld   (hl),l
3d3c: 77           ld   (hl),a
3d3d: 79           ld   a,c
3d3e: 87           add  a,a
3d3f: 0d           dec  c
3d40: f4 01 7e     call p,$7E01
3d43: 15           dec  d
3d44: f4 01 7f     call p,$7F01
3d47: 81           add  a,c
3d48: fc 0c 04     call m,$040C
3d4b: 74           ld   (hl),h
3d4c: 76           halt
3d4d: 78           ld   a,b
3d4e: 88           adc  a,b
3d4f: 04           inc  b
3d50: 0c           inc  c
3d51: 04           inc  b
3d52: 75           ld   (hl),l
3d53: 77           ld   (hl),a
3d54: 79           ld   a,c
3d55: 89           adc  a,c
3d56: 0c           inc  c
3d57: f4 01 7c     call p,$7C01
3d5a: 14           inc  d
3d5b: f4 01 7d     call p,$7D01
3d5e: 81           add  a,c
3d5f: fc 0c 04     call m,$040C
3d62: 74           ld   (hl),h
3d63: 76           halt
3d64: 78           ld   a,b
3d65: 7a           ld   a,d
3d66: 04           inc  b
3d67: 0c           inc  c
3d68: 04           inc  b
3d69: 75           ld   (hl),l
3d6a: 77           ld   (hl),a
3d6b: 79           ld   a,c
3d6c: 7b           ld   a,e
3d6d: 0c           inc  c
3d6e: f4 01 7e     call p,$7E01
3d71: 14           inc  d
3d72: f4 01 7f     call p,$7F01
3d75: 81           add  a,c
3d76: fc 0c 04     call m,$040C
3d79: 74           ld   (hl),h
3d7a: 76           halt
3d7b: 81           add  a,c
3d7c: 7a           ld   a,d
3d7d: 04           inc  b
3d7e: 0c           inc  c
3d7f: 04           inc  b
3d80: 75           ld   (hl),l
3d81: 77           ld   (hl),a
3d82: 82           add  a,d
3d83: 7b           ld   a,e
3d84: f4 fc 01     call p,$01FC
3d87: 80           add  a,b
3d88: 0c           inc  c
3d89: f4 01 7c     call p,$7C01
3d8c: 14           inc  d
3d8d: f4 01 7d     call p,$7D01
3d90: 81           add  a,c
3d91: fd           db   $fd
3d92: 0c           inc  c
3d93: 04           inc  b
3d94: 8b           adc  a,e
3d95: 8c           adc  a,h
3d96: 84           add  a,h
3d97: 86           add  a,(hl)
3d98: 05           dec  b
3d99: 0c           inc  c
3d9a: 04           inc  b
3d9b: 75           ld   (hl),l
3d9c: 77           ld   (hl),a
3d9d: 85           add  a,l
3d9e: 87           add  a,a
3d9f: f5           push af
3da0: fc 01 83     call m,$8301
3da3: ed           db   $ed
3da4: fc 01 8a     call m,$8A01
3da7: 0d           dec  c
3da8: f4 01 7e     call p,$7E01
3dab: 15           dec  d
3dac: f4 01 7f     call p,$7F01
3daf: 80           add  a,b
3db0: fc 0c 04     call m,$040C
3db3: 74           ld   (hl),h
3db4: 76           halt
3db5: 84           add  a,h
3db6: 88           adc  a,b
3db7: 04           inc  b
3db8: 0c           inc  c
3db9: 04           inc  b
3dba: 75           ld   (hl),l
3dbb: 77           ld   (hl),a
3dbc: 85           add  a,l
3dbd: 89           adc  a,c
3dbe: f4 fc 01     call p,$01FC
3dc1: 83           add  a,e
3dc2: ec fc 01     call pe,$01FC
3dc5: 8a           adc  a,d
3dc6: 0c           inc  c
3dc7: f4 01 7c     call p,$7C01
3dca: 14           inc  d
3dcb: f4 01 7d     call p,$7D01
3dce: 80           add  a,b
3dcf: fd           db   $fd
3dd0: 0c           inc  c
3dd1: 04           inc  b
3dd2: 8b           adc  a,e
3dd3: 8c           adc  a,h
3dd4: 81           add  a,c
3dd5: 86           add  a,(hl)
3dd6: 05           dec  b
3dd7: 0c           inc  c
3dd8: 04           inc  b
3dd9: 75           ld   (hl),l
3dda: 77           ld   (hl),a
3ddb: 82           add  a,d
3ddc: 87           add  a,a
3ddd: f5           push af
3dde: fc 01 80     call m,$8001
3de1: 0d           dec  c
3de2: f4 01 7e     call p,$7E01
3de5: 15           dec  d
3de6: f4 01 7f     call p,$7F01
3de9: 81           add  a,c
3dea: fd           db   $fd
3deb: 0c           inc  c
3dec: 04           inc  b
3ded: 8b           adc  a,e
3dee: 8c           adc  a,h
3def: e8           ret  pe
3df0: 86           add  a,(hl)
3df1: 05           dec  b
3df2: 0c           inc  c
3df3: 04           inc  b
3df4: 75           ld   (hl),l
3df5: 77           ld   (hl),a
3df6: e9           jp   (hl)
3df7: 87           add  a,a
3df8: 0d           dec  c
3df9: f4 01 7e     call p,$7E01
3dfc: 15           dec  d
3dfd: f4 01 7f     call p,$7F01
3e00: 81           add  a,c
3e01: fc 0c 04     call m,$040C
3e04: 74           ld   (hl),h
3e05: 76           halt
3e06: e8           ret  pe
3e07: 7a           ld   a,d
3e08: 04           inc  b
3e09: 0c           inc  c
3e0a: 04           inc  b
3e0b: 75           ld   (hl),l
3e0c: 77           ld   (hl),a
3e0d: e9           jp   (hl)
3e0e: 7b           ld   a,e
3e0f: 0c           inc  c
3e10: f4 01 7c     call p,$7C01
3e13: 14           inc  d
3e14: f4 01 7d     call p,$7D01
3e17: 81           add  a,c
3e18: f0           ret  p
3e19: 00           nop
3e1a: 90           sub  b
3e1b: c8           ret  z
3e1c: 00           nop
3e1d: 01 a0 00     ld   bc,$00A0
3e20: 00           nop
3e21: 00           nop
3e22: 00           nop
3e23: 04           inc  b
3e24: 04           inc  b
3e25: 04           inc  b
3e26: 04           inc  b
3e27: b4           or   h
3e28: 3e 00        ld   a,$00
3e2a: f2 f4 00     jp   p,$00F4
3e2d: 00           nop
3e2e: 00           nop
3e2f: 00           nop
3e30: 00           nop
3e31: 00           nop
3e32: 20 35        jr   nz,$3E69
3e34: 00           nop
3e35: 00           nop
3e36: f8           ret  m
3e37: f8           ret  m
3e38: f8           ret  m
3e39: f8           ret  m
3e3a: ff           rst  $38
3e3b: fe fd        cp   $FD
3e3d: fc ff fe     call m,$FEFF
3e40: fd           db   $fd
3e41: fc ff fe     call m,$FEFF
3e44: fd           db   $fd
3e45: fc fe fd     call m,$FDFE
3e48: fc fb fe     call m,$FEFB
3e4b: fd           db   $fd
3e4c: fb           ei
3e4d: f9           ld   sp,hl
3e4e: fe fc        cp   $FC
3e50: fa f8 fd     jp   m,$FDF8
3e53: fc f9 f6     call m,$F6F9
3e56: fd           db   $fd
3e57: fb           ei
3e58: f8           ret  m
3e59: f5           push af
3e5a: fd           db   $fd
3e5b: fa f7 f4     jp   m,$F4F7
3e5e: fc f9 f6     call m,$F6F9
3e61: f3           di
3e62: fc f9 f5     call m,$F5F9
3e65: f1           pop  af
3e66: fc f8 f4     call m,$F4F8
3e69: f0           ret  p
3e6a: fb           ei
3e6b: f7           rst  $30
3e6c: f3           di
3e6d: ef           rst  $28
3e6e: fb           ei
3e6f: f7           rst  $30
3e70: f2 ee fb     jp   p,$FBEE
3e73: f6 f1        or   $F1
3e75: ed           db   $ed
3e76: fb           ei
3e77: f6 f0        or   $F0
3e79: ec fa f5     call pe,$F5FA
3e7c: ef           rst  $28
3e7d: eb           ex   de,hl
3e7e: fa f5 ee     jp   m,$EEF5
3e81: ea fa f4     jp   pe,$F4FA
3e84: ed           db   $ed
3e85: e9           jp   (hl)
3e86: fa f4 ec     jp   m,$ECF4
3e89: e8           ret  pe
3e8a: f9           ld   sp,hl
3e8b: f3           di
3e8c: eb           ex   de,hl
3e8d: e7           rst  $20
3e8e: f9           ld   sp,hl
3e8f: f3           di
3e90: eb           ex   de,hl
3e91: e6 f9        and  $F9
3e93: f2 ea e5     jp   p,$E5EA
3e96: f9           ld   sp,hl
3e97: f2 ea e4     jp   p,$E4EA
3e9a: f8           ret  m
3e9b: f1           pop  af
3e9c: e9           jp   (hl)
3e9d: e3           ex   (sp),hl
3e9e: f8           ret  m
3e9f: f1           pop  af
3ea0: e9           jp   (hl)
3ea1: e2 f8 f0     jp   po,$F0F8
3ea4: e8           ret  pe
3ea5: e1           pop  hl
3ea6: f8           ret  m
3ea7: f0           ret  p
3ea8: e8           ret  pe
3ea9: e0           ret  po
3eaa: e2 00 0e     jp   po,$0E00
3ead: 01 84 08     ld   bc,$0884
3eb0: 01 06 01     ld   bc,$0106
3eb3: 01 00 08     ld   bc,$0800
3eb6: a1           and  c
3eb7: 12           ld   (de),a
3eb8: 00           nop
3eb9: 08           ex   af,af'
3eba: 04           inc  b
3ebb: 08           ex   af,af'
3ebc: 00           nop
3ebd: 04           inc  b
3ebe: 08           ex   af,af'
3ebf: 08           ex   af,af'
3ec0: 00           nop
3ec1: 10 d6        djnz $3E99
3ec3: 22 3f 28     ld   ($283F),hl
3ec6: 3f           ccf
3ec7: 92           sub  d
3ec8: 14           inc  d
3ec9: d6 22        sub  $22
3ecb: 3f           ccf
3ecc: 28 3f        jr   z,$3F0D
3ece: 00           nop
3ecf: 08           ex   af,af'
3ed0: 81           add  a,c
3ed1: 14           inc  d
3ed2: 08           ex   af,af'
3ed3: 04           inc  b
3ed4: 00           nop
3ed5: 02           ld   (bc),a
3ed6: 04           inc  b
3ed7: 04           inc  b
3ed8: 00           nop
3ed9: 08           ex   af,af'
3eda: a2           and  d
3edb: 0e a2        ld   c,$A2
3edd: 04           inc  b
3ede: 00           nop
3edf: 18 a1        jr   $3E82
3ee1: 12           ld   (de),a
3ee2: 00           nop
3ee3: 10 a2        djnz $3E87
3ee5: 09           add  hl,bc
3ee6: a2           and  d
3ee7: 09           add  hl,bc
3ee8: 00           nop
3ee9: 08           ex   af,af'
3eea: a1           and  c
3eeb: 09           add  hl,bc
3eec: d6 22        sub  $22
3eee: 3f           ccf
3eef: 28 3f        jr   z,$3F30
3ef1: 00           nop
3ef2: 08           ex   af,af'
3ef3: 04           inc  b
3ef4: 03           inc  bc
3ef5: 00           nop
3ef6: 05           dec  b
3ef7: 08           ex   af,af'
3ef8: 03           inc  bc
3ef9: 00           nop
3efa: 05           dec  b
3efb: 04           inc  b
3efc: 03           inc  bc
3efd: 00           nop
3efe: 05           dec  b
3eff: 08           ex   af,af'
3f00: 03           inc  bc
3f01: 00           nop
3f02: 05           dec  b
3f03: 04           inc  b
3f04: 03           inc  bc
3f05: 00           nop
3f06: 05           dec  b
3f07: 08           ex   af,af'
3f08: 03           inc  bc
3f09: 00           nop
3f0a: 05           dec  b
3f0b: 04           inc  b
3f0c: 03           inc  bc
3f0d: 00           nop
3f0e: 05           dec  b
3f0f: 08           ex   af,af'
3f10: 03           inc  bc
3f11: 00           nop
3f12: 05           dec  b
3f13: 04           inc  b
3f14: 03           inc  bc
3f15: 00           nop
3f16: 05           dec  b
3f17: 08           ex   af,af'
3f18: 03           inc  bc
3f19: 00           nop
3f1a: 10 a2        djnz $3EBE
3f1c: 09           add  hl,bc
3f1d: 00           nop
3f1e: 20 fe        jr   nz,$3F1E
3f20: b6           or   (hl)
3f21: 3e 04        ld   a,$04
3f23: 10 d7        djnz $3EFC
3f25: 04           inc  b
3f26: 18 fc        jr   $3F24
3f28: 08           ex   af,af'
3f29: 10 d7        djnz $3F02
3f2b: 08           ex   af,af'
3f2c: 18 fc        jr   $3F2A
3f2e: 00           nop
3f2f: 08           ex   af,af'
3f30: a1           and  c
3f31: 12           ld   (de),a
3f32: d6 22        sub  $22
3f34: 3f           ccf
3f35: 28 3f        jr   z,$3F76
3f37: b2           or   d
3f38: 0a           ld   a,(bc)
3f39: d6 22        sub  $22
3f3b: 3f           ccf
3f3c: 28 3f        jr   z,$3F7D
3f3e: b1           or   c
3f3f: 0a           ld   a,(bc)
3f40: d6 22        sub  $22
3f42: 3f           ccf
3f43: 28 3f        jr   z,$3F84
3f45: b2           or   d
3f46: 0a           ld   a,(bc)
3f47: d6 22        sub  $22
3f49: 3f           ccf
3f4a: 28 3f        jr   z,$3F8B
3f4c: 00           nop
3f4d: 10 81        djnz $3ED0
3f4f: 14           inc  d
3f50: 08           ex   af,af'
3f51: 04           inc  b
3f52: 00           nop
3f53: 04           inc  b
3f54: 04           inc  b
3f55: 04           inc  b
3f56: 00           nop
3f57: 08           ex   af,af'
3f58: a2           and  d
3f59: 0e a2        ld   c,$A2
3f5b: 04           inc  b
3f5c: 00           nop
3f5d: 08           ex   af,af'
3f5e: a1           and  c
3f5f: 12           ld   (de),a
3f60: 00           nop
3f61: 08           ex   af,af'
3f62: a2           and  d
3f63: 09           add  hl,bc
3f64: a2           and  d
3f65: 09           add  hl,bc
3f66: 00           nop
3f67: 08           ex   af,af'
3f68: a1           and  c
3f69: 12           ld   (de),a
3f6a: d6 22        sub  $22
3f6c: 3f           ccf
3f6d: 28 3f        jr   z,$3FAE
3f6f: 00           nop
3f70: 08           ex   af,af'
3f71: 04           inc  b
3f72: 03           inc  bc
3f73: 00           nop
3f74: 06 08        ld   b,$08
3f76: 03           inc  bc
3f77: 00           nop
3f78: 06 04        ld   b,$04
3f7a: 03           inc  bc
3f7b: 00           nop
3f7c: 06 08        ld   b,$08
3f7e: 03           inc  bc
3f7f: 00           nop
3f80: 10 a2        djnz $3F24
3f82: 12           ld   (de),a
3f83: 00           nop
3f84: 18 fe        jr   $3F84
3f86: 30 3f        jr   nc,$3FC7
3f88: 00           nop
3f89: 00           nop
3f8a: 90           sub  b
3f8b: 08           ex   af,af'
3f8c: 00           nop
3f8d: 15           dec  d
3f8e: 80           add  a,b
3f8f: 00           nop
3f90: 00           nop
3f91: 3b           dec  sp
3f92: 5f           ld   e,a
3f93: 07           rlca
3f94: 07           rlca
3f95: 0e 0b        ld   c,$0B
3f97: 63           ld   h,e
3f98: 40           ld   b,b
3f99: 00           nop
3f9a: c1           pop  bc
3f9b: 3f           ccf
3f9c: 00           nop
3f9d: 00           nop
3f9e: 00           nop
3f9f: 00           nop
3fa0: 00           nop
3fa1: 06 00        ld   b,$00
3fa3: c9           ret
3fa4: 3f           ccf
3fa5: 00           nop
3fa6: 20 a2        jr   nz,$3F4A
3fa8: f8           ret  m
3fa9: 08           ex   af,af'
3faa: 04           inc  b
3fab: 88           adc  a,b
3fac: 08           ex   af,af'
3fad: 01 05 01     ld   bc,$0105
3fb0: 01 63 40     ld   bc,$4063
3fb3: c1           pop  bc
3fb4: 3f           ccf
3fb5: ab           xor  e
3fb6: 40           ld   b,b
3fb7: c9           ret
3fb8: 3f           ccf
3fb9: e3           ex   (sp),hl
3fba: 40           ld   b,b
3fbb: d5           push de
3fbc: 3f           ccf
3fbd: b1           or   c
3fbe: 40           ld   b,b
3fbf: d5           push de
3fc0: 3f           ccf
3fc1: e3           ex   (sp),hl
3fc2: 3f           ccf
3fc3: f4 3f e3     call p,$E33F
3fc6: 3f           ccf
3fc7: f4 3f 05     call p,$053F
3fca: 40           ld   b,b
3fcb: 16 40        ld   d,$40
3fcd: 27           daa
3fce: 40           ld   b,b
3fcf: 34           inc  (hl)
3fd0: 40           ld   b,b
3fd1: 41           ld   b,c
3fd2: 40           ld   b,b
3fd3: e3           ex   (sp),hl
3fd4: 3f           ccf
3fd5: 52           ld   d,d
3fd6: 40           ld   b,b
3fd7: 16 40        ld   d,$40
3fd9: 27           daa
3fda: 40           ld   b,b
3fdb: 34           inc  (hl)
3fdc: 40           ld   b,b
3fdd: 41           ld   b,c
3fde: 40           ld   b,b
3fdf: e3           ex   (sp),hl
3fe0: 3f           ccf
3fe1: 52           ld   d,d
3fe2: 40           ld   b,b
3fe3: f4 04 01     call p,$0104
3fe6: 9a           sbc  a,d
3fe7: fc 08 03     call m,$0308
3fea: 94           sub  h
3feb: 96           sub  (hl)
3fec: 98           sbc  a,b
3fed: 04           inc  b
3fee: 08           ex   af,af'
3fef: 03           inc  bc
3ff0: 95           sub  l
3ff1: 97           sub  a
3ff2: 99           sbc  a,c
3ff3: 80           add  a,b
3ff4: f4 07 01     call p,$0107
3ff7: 9a           sbc  a,d
3ff8: fc 0b 03     call m,$030B
3ffb: 94           sub  h
3ffc: 9b           sbc  a,e
3ffd: 9c           sbc  a,h
3ffe: 04           inc  b
3fff: 0b           dec  bc
4000: 03           inc  bc
4001: 95           sub  l
4002: 97           sub  a
4003: 9d           sbc  a,l
4004: 80           add  a,b
4005: fc 08 03     call m,$0308
4008: b0           or   b
4009: b2           or   d
400a: b4           or   h
400b: 04           inc  b
400c: 08           ex   af,af'
400d: 03           inc  bc
400e: b1           or   c
400f: b3           or   e
4010: b5           or   l
4011: 0c           inc  c
4012: 04           inc  b
4013: 01 b6 80     ld   bc,$80B6
4016: f4 04 01     call p,$0104
4019: b7           or   a
401a: fc 08 03     call m,$0308
401d: b8           cp   b
401e: ba           cp   d
401f: b4           or   h
4020: 04           inc  b
4021: 08           ex   af,af'
4022: 03           inc  bc
4023: b9           cp   c
4024: bb           cp   e
4025: b5           or   l
4026: 80           add  a,b
4027: fc 08 03     call m,$0308
402a: bc           cp   h
402b: be           cp   (hl)
402c: 98           sbc  a,b
402d: 04           inc  b
402e: 08           ex   af,af'
402f: 03           inc  bc
4030: bd           cp   l
4031: bf           cp   a
4032: 99           sbc  a,c
4033: 81           add  a,c
4034: fc 08 03     call m,$0308
4037: a0           and  b
4038: be           cp   (hl)
4039: 98           sbc  a,b
403a: 04           inc  b
403b: 08           ex   af,af'
403c: 03           inc  bc
403d: a1           and  c
403e: bf           cp   a
403f: 99           sbc  a,c
4040: 80           add  a,b
4041: f4 08 01     call p,$0108
4044: a4           and  h
4045: fc 08 03     call m,$0308
4048: a5           and  l
4049: be           cp   (hl)
404a: 98           sbc  a,b
404b: 04           inc  b
404c: 08           ex   af,af'
404d: 03           inc  bc
404e: a1           and  c
404f: bf           cp   a
4050: 99           sbc  a,c
4051: 80           add  a,b
4052: fc 08 03     call m,$0308
4055: b0           or   b
4056: b2           or   d
4057: 9e           sbc  a,(hl)
4058: 04           inc  b
4059: 08           ex   af,af'
405a: 03           inc  bc
405b: b1           or   c
405c: b3           or   e
405d: 9f           sbc  a,a
405e: 0c           inc  c
405f: 04           inc  b
4060: 01 b6 80     ld   bc,$80B6
4063: fd 71 40     ld   (iy+$40),c
4066: 98           sbc  a,b
4067: 04           inc  b
4068: fd 71 40     ld   (iy+$40),c
406b: f7           rst  $30
406c: 3b           dec  sp
406d: 5f           ld   e,a
406e: 18 02        jr   $4072
4070: d5           push de
4071: f6 13        or   $13
4073: fb           ei
4074: e1           pop  hl
4075: 3f           ccf
4076: f7           rst  $30
4077: 5b           ld   e,e
4078: 61           ld   h,c
4079: 41           ld   b,c
407a: 04           inc  b
407b: f7           rst  $30
407c: 1b           dec  de
407d: 61           ld   h,c
407e: 42           ld   b,d
407f: 04           inc  b
4080: f7           rst  $30
4081: db 60        in   a,($60)
4083: 43           ld   b,e
4084: 04           inc  b
4085: f7           rst  $30
4086: 3b           dec  sp
4087: 60           ld   h,b
4088: 44           ld   b,h
4089: 04           inc  b
408a: f7           rst  $30
408b: 9b           sbc  a,e
408c: 5f           ld   e,a
408d: 45           ld   b,l
408e: 04           inc  b
408f: 4b           ld   c,e
4090: 04           inc  b
4091: f7           rst  $30
4092: 3b           dec  sp
4093: 60           ld   h,b
4094: 4c           ld   c,h
4095: 04           inc  b
4096: f7           rst  $30
4097: db 60        in   a,($60)
4099: 4d           ld   c,l
409a: 04           inc  b
409b: f7           rst  $30
409c: 1b           dec  de
409d: 61           ld   h,c
409e: 4e           ld   c,(hl)
409f: 04           inc  b
40a0: f7           rst  $30
40a1: 5b           ld   e,e
40a2: 61           ld   h,c
40a3: 4f           ld   c,a
40a4: 04           inc  b
40a5: fb           ei
40a6: c1           pop  bc
40a7: 3f           ccf
40a8: f8           ret  m
40a9: 15           dec  d
40aa: fc ff 80     call m,$80FF
40ad: c0           ret  nz
40ae: 18 02        jr   $40B2
40b0: d5           push de
40b1: f6 13        or   $13
40b3: ff           rst  $38
40b4: f7           rst  $30
40b5: 1b           dec  de
40b6: 61           ld   h,c
40b7: 00           nop
40b8: 08           ex   af,af'
40b9: f7           rst  $30
40ba: db 60        in   a,($60)
40bc: 00           nop
40bd: 07           rlca
40be: f7           rst  $30
40bf: 3b           dec  sp
40c0: 60           ld   h,b
40c1: 00           nop
40c2: 05           dec  b
40c3: f7           rst  $30
40c4: 9b           sbc  a,e
40c5: 5f           ld   e,a
40c6: 00           nop
40c7: 05           dec  b
40c8: 10 05        djnz $40CF
40ca: f7           rst  $30
40cb: 3b           dec  sp
40cc: 60           ld   h,b
40cd: 10 05        djnz $40D4
40cf: f7           rst  $30
40d0: db 60        in   a,($60)
40d2: 10 07        djnz $40DB
40d4: f7           rst  $30
40d5: 1b           dec  de
40d6: 61           ld   h,c
40d7: 10 08        djnz $40E1
40d9: f8           ret  m
40da: 15           dec  d
40db: 80           add  a,b
40dc: 8e           adc  a,(hl)
40dd: f7           rst  $30
40de: 3b           dec  sp
40df: 5f           ld   e,a
40e0: 18 02        jr   $40E4
40e2: d5           push de
40e3: f6 13        or   $13
40e5: ff           rst  $38
40e6: f7           rst  $30
40e7: 1b           dec  de
40e8: 61           ld   h,c
40e9: 00           nop
40ea: 05           dec  b
40eb: f7           rst  $30
40ec: fb           ei
40ed: 60           ld   h,b
40ee: 00           nop
40ef: 04           inc  b
40f0: f7           rst  $30
40f1: db 60        in   a,($60)
40f3: 00           nop
40f4: 05           dec  b
40f5: f7           rst  $30
40f6: 3b           dec  sp
40f7: 60           ld   h,b
40f8: 00           nop
40f9: 05           dec  b
40fa: 10 05        djnz $4101
40fc: f7           rst  $30
40fd: db 60        in   a,($60)
40ff: 10 05        djnz $4106
4101: f7           rst  $30
4102: fb           ei
4103: 60           ld   h,b
4104: 10 04        djnz $410A
4106: f7           rst  $30
4107: 1b           dec  de
4108: 61           ld   h,c
4109: 10 05        djnz $4110
410b: f8           ret  m
410c: 15           dec  d
410d: 80           add  a,b
410e: 9a           sbc  a,d
410f: f7           rst  $30
4110: 3b           dec  sp
4111: 5f           ld   e,a
4112: 18 02        jr   $4116
4114: d5           push de
4115: 34           inc  (hl)
4116: 21 08 39     ld   hl,$3908
4119: cd 9f 2f     call $2F9F
411c: 3a dd c1     ld   a,($C1DD)
411f: b7           or   a
4120: c8           ret  z
4121: d3 00        out  ($00),a
4123: d3 01        out  ($01),a
4125: c9           ret
4126: 21 44 c0     ld   hl,$C044
4129: 7e           ld   a,(hl)
412a: 0f           rrca
412b: 30 e8        jr   nc,$4115
412d: dd 21 cd c3  ld   ix,$C3CD
4131: 3a ec c3     ld   a,($C3EC)
4134: 0f           rrca
4135: da 04 4f     jp   c,$4F04
4138: dd 36 03 86  ld   (ix+$03),$86
413c: e5           push hl
413d: cd 0c 44     call $440C
4140: da d6 41     jp   c,$41D6
4143: eb           ex   de,hl
4144: 21 d2 c3     ld   hl,$C3D2
4147: d5           push de
4148: 1b           dec  de
4149: 7e           ld   a,(hl)
414a: c6 fc        add  a,$FC
414c: 12           ld   (de),a
414d: 1b           dec  de
414e: 2b           dec  hl
414f: ed a8        ldd
4151: ed a8        ldd
4153: ed a8        ldd
4155: ed a8        ldd
4157: e1           pop  hl
4158: cb 76        bit  6,(hl)
415a: 28 7a        jr   z,$41D6
415c: cb b6        res  6,(hl)
415e: 23           inc  hl
415f: 4e           ld   c,(hl)
4160: 3a ec c3     ld   a,($C3EC)
4163: e6 1c        and  $1C
4165: 20 0a        jr   nz,$4171
4167: 77           ld   (hl),a
4168: 79           ld   a,c
4169: b7           or   a
416a: 28 6a        jr   z,$41D6
416c: 07           rlca
416d: 3e 19        ld   a,$19
416f: 30 62        jr   nc,$41D3
4171: cb 79        bit  7,c
4173: 28 33        jr   z,$41A8
4175: e1           pop  hl
4176: e5           push hl
4177: 7e           ld   a,(hl)
4178: e6 30        and  $30
417a: fe 30        cp   $30
417c: 20 03        jr   nz,$4181
417e: dd 34 12     inc  (ix+$12)
4181: 3a ca c0     ld   a,($C0CA)
4184: e6 02        and  $02
4186: 0f           rrca
4187: f6 a0        or   $A0
4189: 4f           ld   c,a
418a: 3a cf c3     ld   a,($C3CF)
418d: d6 0f        sub  $0F
418f: 32 34 c2     ld   ($C234),a
4192: 57           ld   d,a
4193: dd 5e 01     ld   e,(ix+$01)
4196: 2a 71 c2     ld   hl,($C271)
4199: 06 5e        ld   b,$5E
419b: 3e fe        ld   a,$FE
419d: 32 e8 c3     ld   ($C3E8),a
41a0: cf           rst  $08
41a1: 3e 17        ld   a,$17
41a3: cd a3 07     call $07A3
41a6: 18 3b        jr   $41E3
41a8: 79           ld   a,c
41a9: b7           or   a
41aa: 28 17        jr   z,$41C3
41ac: 3a cf c3     ld   a,($C3CF)
41af: c6 ec        add  a,$EC
41b1: 57           ld   d,a
41b2: 26 1c        ld   h,$1C
41b4: 01 a1 5e     ld   bc,$5EA1
41b7: 3e c9        ld   a,$C9
41b9: cf           rst  $08
41ba: 3e 04        ld   a,$04
41bc: 32 56 c2     ld   ($C256),a
41bf: 3e 19        ld   a,$19
41c1: 18 10        jr   $41D3
41c3: 3a 3f c2     ld   a,($C23F)
41c6: c6 03        add  a,$03
41c8: 57           ld   d,a
41c9: 1e 00        ld   e,$00
41cb: 21 00 1c     ld   hl,$1C00
41ce: cd 36 62     call $6236
41d1: 3e 0f        ld   a,$0F
41d3: cd a3 07     call $07A3
41d6: 3a e8 c3     ld   a,($C3E8)
41d9: b7           or   a
41da: 28 07        jr   z,$41E3
41dc: cd 32 04     call $0432
41df: dd 36 1b 00  ld   (ix+$1b),$00
41e3: e1           pop  hl
41e4: cd 46 32     call $3246
41e7: dd cb 06 76  bit  6,(ix+$06)
41eb: 28 7f        jr   z,$426C
41ed: 3a d4 c3     ld   a,($C3D4)
41f0: b7           or   a
41f1: 28 79        jr   z,$426C
41f3: cb 5e        bit  3,(hl)
41f5: 20 06        jr   nz,$41FD
41f7: cb de        set  3,(hl)
41f9: dd 36 18 09  ld   (ix+$18),$09
41fd: dd 34 1a     inc  (ix+$1a)
4200: 3a ec c3     ld   a,($C3EC)
4203: 4f           ld   c,a
4204: e6 1c        and  $1C
4206: 20 5c        jr   nz,$4264
4208: cb 66        bit  4,(hl)
420a: 20 58        jr   nz,$4264
420c: 3a ca c0     ld   a,($C0CA)
420f: e6 03        and  $03
4211: 28 51        jr   z,$4264
4213: dd cb 07 7e  bit  7,(ix+$07)
4217: 20 07        jr   nz,$4220
4219: dd 7e 02     ld   a,(ix+$02)
421c: fe 7a        cp   $7A
421e: 30 44        jr   nc,$4264
4220: cb e6        set  4,(hl)
4222: cb 49        bit  1,c
4224: 28 19        jr   z,$423F
4226: dd cb 07 7e  bit  7,(ix+$07)
422a: 20 0e        jr   nz,$423A
422c: 3a ca c0     ld   a,($C0CA)
422f: 0f           rrca
4230: 30 08        jr   nc,$423A
4232: cb a6        res  4,(hl)
4234: dd cb 1f e6  set  4,(ix+$1f)
4238: 18 2a        jr   $4264
423a: 21 85 3a     ld   hl,$3A85
423d: 18 0d        jr   $424C
423f: 21 2a 3a     ld   hl,$3A2A
4242: 3a e7 c3     ld   a,($C3E7)
4245: e6 07        and  $07
4247: 20 03        jr   nz,$424C
4249: 21 d1 39     ld   hl,$39D1
424c: 22 dd c3     ld   ($C3DD),hl
424f: 3a ec c3     ld   a,($C3EC)
4252: e6 9f        and  $9F
4254: f6 02        or   $02
4256: 32 ec c3     ld   ($C3EC),a
4259: dd 36 12 00  ld   (ix+$12),$00
425d: cd a1 35     call $35A1
4260: dd 36 0f 97  ld   (ix+$0f),$97
4264: cd 63 32     call $3263
4267: dd 36 07 00  ld   (ix+$07),$00
426b: d8           ret  c
426c: 21 44 c0     ld   hl,$C044
426f: dd 36 07 00  ld   (ix+$07),$00
4273: dd 5e 06     ld   e,(ix+$06)
4276: dd cb 06 b6  res  6,(ix+$06)
427a: 06 00        ld   b,$00
427c: dd 4e 1f     ld   c,(ix+$1f)
427f: 79           ld   a,c
4280: e6 1c        and  $1C
4282: c2 49 43     jp   nz,$4349
4285: cb 66        bit  4,(hl)
4287: 28 20        jr   z,$42A9
4289: 3a d2 c3     ld   a,($C3D2)
428c: fe 22        cp   $22
428e: c2 e7 32     jp   nz,$32E7
4291: 3a cf c3     ld   a,($C3CF)
4294: fe 78        cp   $78
4296: da e7 32     jp   c,$32E7
4299: dd cb 1f ce  set  1,(ix+$1f)
429d: 7e           ld   a,(hl)
429e: e6 0f        and  $0F
42a0: 77           ld   (hl),a
42a1: cd a1 35     call $35A1
42a4: cd 3c 43     call $433C
42a7: 18 37        jr   $42E0
42a9: cb 49        bit  1,c
42ab: 20 33        jr   nz,$42E0
42ad: cb 73        bit  6,e
42af: 28 06        jr   z,$42B7
42b1: 3a ca c0     ld   a,($C0CA)
42b4: 0f           rrca
42b5: 30 73        jr   nc,$432A
42b7: 3a cf c3     ld   a,($C3CF)
42ba: cb 69        bit  5,c
42bc: 28 0a        jr   z,$42C8
42be: fe 24        cp   $24
42c0: 21 bc 39     ld   hl,$39BC
42c3: 38 11        jr   c,$42D6
42c5: c3 e7 32     jp   $32E7
42c8: cb 71        bit  6,c
42ca: ca e7 32     jp   z,$32E7
42cd: dd be 19     cp   (ix+$19)
42d0: da e7 32     jp   c,$32E7
42d3: 21 cf 39     ld   hl,$39CF
42d6: 22 dd c3     ld   ($C3DD),hl
42d9: dd 36 12 00  ld   (ix+$12),$00
42dd: c3 e7 32     jp   $32E7
42e0: 4b           ld   c,e
42e1: 11 22 60     ld   de,$6022
42e4: 3a cf c3     ld   a,($C3CF)
42e7: e6 fc        and  $FC
42e9: 67           ld   h,a
42ea: 3a d2 c3     ld   a,($C3D2)
42ed: e6 fe        and  $FE
42ef: 6f           ld   l,a
42f0: fe 22        cp   $22
42f2: 20 0d        jr   nz,$4301
42f4: 3a 44 c0     ld   a,($C044)
42f7: e6 bf        and  $BF
42f9: 32 44 c0     ld   ($C044),a
42fc: e5           push hl
42fd: cd 3c 43     call $433C
4300: e1           pop  hl
4301: ed 52        sbc  hl,de
4303: 20 2a        jr   nz,$432F
4305: dd 70 01     ld   (ix+$01),b
4308: dd 70 04     ld   (ix+$04),b
430b: dd 73 05     ld   (ix+$05),e
430e: dd 70 12     ld   (ix+$12),b
4311: 2a 1f 39     ld   hl,($391F)
4314: 22 dd c3     ld   ($C3DD),hl
4317: cb 71        bit  6,c
4319: 28 08        jr   z,$4323
431b: 3a d2 c3     ld   a,($C3D2)
431e: fe 22        cp   $22
4320: 28 08        jr   z,$432A
4322: c9           ret
4323: dd cb 1f 8e  res  1,(ix+$1f)
4327: cd 3c 43     call $433C
432a: dd cb 1f d6  set  2,(ix+$1f)
432e: c9           ret
432f: eb           ex   de,hl
4330: cd ea 5c     call $5CEA
4333: 32 d5 c3     ld   ($C3D5),a
4336: cd da 5d     call $5DDA
4339: c3 53 33     jp   $3353
433c: 2a 11 39     ld   hl,($3911)
433f: 22 d6 c3     ld   ($C3D6),hl
4342: 2a 1a 39     ld   hl,($391A)
4345: 22 e0 c3     ld   ($C3E0),hl
4348: c9           ret
4349: 3a eb c3     ld   a,($C3EB)
434c: fe 16        cp   $16
434e: 38 0f        jr   c,$435F
4350: dd 70 1e     ld   (ix+$1e),b
4353: dd cb 1f a6  res  4,(ix+$1f)
4357: cd 69 35     call $3569
435a: cd a1 35     call $35A1
435d: 18 08        jr   $4367
435f: 21 42 c0     ld   hl,$C042
4362: 7e           ld   a,(hl)
4363: b7           or   a
4364: 28 0a        jr   z,$4370
4366: 35           dec  (hl)
4367: 3a eb c3     ld   a,($C3EB)
436a: e6 1e        and  $1E
436c: 07           rlca
436d: c3 76 33     jp   $3376
4370: cb 79        bit  7,c
4372: 28 2e        jr   z,$43A2
4374: 23           inc  hl
4375: 7e           ld   a,(hl)
4376: 34           inc  (hl)
4377: fe 08        cp   $08
4379: 38 11        jr   c,$438C
437b: 36 00        ld   (hl),$00
437d: dd cb 1f be  res  7,(ix+$1f)
4381: 2b           dec  hl
4382: 3a 53 c2     ld   a,($C253)
4385: b7           or   a
4386: 28 1a        jr   z,$43A2
4388: 36 08        ld   (hl),$08
438a: 18 16        jr   $43A2
438c: fe 02        cp   $02
438e: 20 08        jr   nz,$4398
4390: f5           push af
4391: cd 69 35     call $3569
4394: cd a1 35     call $35A1
4397: f1           pop  af
4398: e6 06        and  $06
439a: ed 44        neg
439c: c6 0c        add  a,$0C
439e: 07           rlca
439f: c3 76 33     jp   $3376
43a2: 3a eb c3     ld   a,($C3EB)
43a5: f5           push af
43a6: dd 34 1e     inc  (ix+$1e)
43a9: fe 06        cp   $06
43ab: 20 09        jr   nz,$43B6
43ad: 3a ec c3     ld   a,($C3EC)
43b0: 2f           cpl
43b1: e6 18        and  $18
43b3: 77           ld   (hl),a
43b4: 18 4f        jr   $4405
43b6: fe 08        cp   $08
43b8: 20 07        jr   nz,$43C1
43ba: f5           push af
43bb: 3e 18        ld   a,$18
43bd: cd a3 07     call $07A3
43c0: f1           pop  af
43c1: fe 0c        cp   $0C
43c3: 20 11        jr   nz,$43D6
43c5: 11 27 39     ld   de,$3927
43c8: cd 7c 35     call $357C
43cb: 11 f8 ff     ld   de,$FFF8
43ce: 19           add  hl,de
43cf: 36 02        ld   (hl),$02
43d1: cd 69 35     call $3569
43d4: 18 2f        jr   $4405
43d6: fe 0e        cp   $0E
43d8: 20 08        jr   nz,$43E2
43da: 11 32 39     ld   de,$3932
43dd: cd ae 35     call $35AE
43e0: 18 23        jr   $4405
43e2: dd 4e 1f     ld   c,(ix+$1f)
43e5: cb 61        bit  4,c
43e7: 20 1c        jr   nz,$4405
43e9: fe 10        cp   $10
43eb: 20 18        jr   nz,$4405
43ed: cb f9        set  7,c
43ef: 79           ld   a,c
43f0: e6 0c        and  $0C
43f2: 07           rlca
43f3: 47           ld   b,a
43f4: 79           ld   a,c
43f5: e6 e3        and  $E3
43f7: b0           or   b
43f8: 32 ec c3     ld   ($C3EC),a
43fb: dd 36 1e 08  ld   (ix+$1e),$08
43ff: 11 2e 39     ld   de,$392E
4402: cd ae 35     call $35AE
4405: f1           pop  af
4406: e6 1e        and  $1E
4408: 07           rlca
4409: c3 76 33     jp   $3376
440c: 21 d5 c2     ld   hl,$C2D5
440f: 11 20 00     ld   de,$0020
4412: 06 08        ld   b,$08
4414: b7           or   a
4415: cb 7e        bit  7,(hl)
4417: 28 07        jr   z,$4420
4419: 2b           dec  hl
441a: 2b           dec  hl
441b: cb 7e        bit  7,(hl)
441d: c0           ret  nz
441e: 23           inc  hl
441f: 23           inc  hl
4420: 19           add  hl,de
4421: 10 f2        djnz $4415
4423: 37           scf
4424: c9           ret
4425: 34           inc  (hl)
4426: cd 6b 5d     call $5D6B
4429: 38 66        jr   c,$4491
442b: dd e5        push ix
442d: d1           pop  de
442e: ed 53 42 c0  ld   ($C042),de
4432: 01 0f 00     ld   bc,$000F
4435: cb 76        bit  6,(hl)
4437: c2 12 4b     jp   nz,$4B12
443a: cb 6e        bit  5,(hl)
443c: c2 bf 4d     jp   nz,$4DBF
443f: 21 bf 3a     ld   hl,$3ABF
4442: ed b0        ldir
4444: 1a           ld   a,(de)
4445: c6 0b        add  a,$0B
4447: 13           inc  de
4448: 0e 10        ld   c,$10
444a: ed b0        ldir
444c: dd 77 19     ld   (ix+$19),a
444f: c9           ret
4450: 21 44 c0     ld   hl,$C044
4453: 7e           ld   a,(hl)
4454: 0f           rrca
4455: 30 ce        jr   nc,$4425
4457: dd 2a 42 c0  ld   ix,($C042)
445b: cb 76        bit  6,(hl)
445d: c2 3e 4b     jp   nz,$4B3E
4460: cb 6e        bit  5,(hl)
4462: c2 ca 4d     jp   nz,$4DCA
4465: dd cb 1f 66  bit  4,(ix+$1f)
4469: 28 0d        jr   z,$4478
446b: dd cb 06 76  bit  6,(ix+$06)
446f: 28 07        jr   z,$4478
4471: dd 7e 02     ld   a,(ix+$02)
4474: fe 20        cp   $20
4476: 38 03        jr   c,$447B
4478: cd bf 5d     call $5DBF
447b: dd 4e 1f     ld   c,(ix+$1f)
447e: cb 49        bit  1,c
4480: 28 15        jr   z,$4497
4482: cb 61        bit  4,c
4484: c2 64 47     jp   nz,$4764
4487: dd 36 06 00  ld   (ix+$06),$00
448b: dd 7e 19     ld   a,(ix+$19)
448e: cd 32 04     call $0432
4491: 3a 41 c0     ld   a,($C041)
4494: c3 8a 04     jp   $048A
4497: cb 61        bit  4,c
4499: c5           push bc
449a: c4 64 47     call nz,$4764
449d: c1           pop  bc
449e: cb 41        bit  0,c
44a0: c2 cb 48     jp   nz,$48CB
44a3: 21 44 c0     ld   hl,$C044
44a6: 06 c6        ld   b,$C6
44a8: cb 7e        bit  7,(hl)
44aa: 28 02        jr   z,$44AE
44ac: 06 c4        ld   b,$C4
44ae: dd 70 03     ld   (ix+$03),b
44b1: cd 46 32     call $3246
44b4: dd cb 06 76  bit  6,(ix+$06)
44b8: ca 18 45     jp   z,$4518
44bb: dd 7e 07     ld   a,(ix+$07)
44be: b7           or   a
44bf: 20 0e        jr   nz,$44CF
44c1: dd cb 06 b6  res  6,(ix+$06)
44c5: dd 7e 02     ld   a,(ix+$02)
44c8: fe 30        cp   $30
44ca: 38 4c        jr   c,$4518
44cc: c3 eb 45     jp   $45EB
44cf: 11 40 00     ld   de,$0040
44d2: cd 11 47     call $4711
44d5: 30 41        jr   nc,$4518
44d7: dd cb 1f c6  set  0,(ix+$1f)
44db: dd cb 1f 66  bit  4,(ix+$1f)
44df: ca cb 48     jp   z,$48CB
44e2: dd cb 1f a6  res  4,(ix+$1f)
44e6: dd 6e 16     ld   l,(ix+$16)
44e9: dd 66 17     ld   h,(ix+$17)
44ec: 23           inc  hl
44ed: 5e           ld   e,(hl)
44ee: 23           inc  hl
44ef: 56           ld   d,(hl)
44f0: 23           inc  hl
44f1: 23           inc  hl
44f2: 4e           ld   c,(hl)
44f3: 23           inc  hl
44f4: 46           ld   b,(hl)
44f5: 23           inc  hl
44f6: 36 00        ld   (hl),$00
44f8: e5           push hl
44f9: 60           ld   h,b
44fa: 69           ld   l,c
44fb: 01 e5 c0     ld   bc,$C0E5
44fe: 3e c9        ld   a,$C9
4500: cf           rst  $08
4501: 3e 05        ld   a,$05
4503: 32 56 c2     ld   ($C256),a
4506: e1           pop  hl
4507: 11 17 00     ld   de,$0017
450a: 19           add  hl,de
450b: 7e           ld   a,(hl)
450c: cd 32 04     call $0432
450f: dd 7e 19     ld   a,(ix+$19)
4512: cd 32 04     call $0432
4515: c3 cb 48     jp   $48CB
4518: dd 7e 02     ld   a,(ix+$02)
451b: c6 08        add  a,$08
451d: fe e0        cp   $E0
451f: 38 29        jr   c,$454A
4521: dd 6e 0f     ld   l,(ix+$0f)
4524: 3e 08        ld   a,$08
4526: cd e1 03     call $03E1
4529: dd cb 1f 66  bit  4,(ix+$1f)
452d: ca 87 44     jp   z,$4487
4530: dd 6e 16     ld   l,(ix+$16)
4533: dd 66 17     ld   h,(ix+$17)
4536: 23           inc  hl
4537: 23           inc  hl
4538: 7e           ld   a,(hl)
4539: fe 90        cp   $90
453b: 38 08        jr   c,$4545
453d: 11 04 00     ld   de,$0004
4540: 19           add  hl,de
4541: 72           ld   (hl),d
4542: c3 87 44     jp   $4487
4545: dd cb 1f ce  set  1,(ix+$1f)
4549: c9           ret
454a: dd 4e 1f     ld   c,(ix+$1f)
454d: cb 69        bit  5,c
454f: c2 f1 48     jp   nz,$48F1
4552: cb 61        bit  4,c
4554: c2 d7 46     jp   nz,$46D7
4557: 79           ld   a,c
4558: e6 0c        and  $0C
455a: c2 20 46     jp   nz,$4620
455d: 3a 3f c2     ld   a,($C23F)
4560: 47           ld   b,a
4561: dd 7e 02     ld   a,(ix+$02)
4564: 4f           ld   c,a
4565: 21 9b 5f     ld   hl,$5F9B
4568: fe d0        cp   $D0
456a: 30 6b        jr   nc,$45D7
456c: 90           sub  b
456d: 38 68        jr   c,$45D7
456f: 5f           ld   e,a
4570: 3a 31 c2     ld   a,($C231)
4573: b7           or   a
4574: 20 17        jr   nz,$458D
4576: 78           ld   a,b
4577: fe 38        cp   $38
4579: 79           ld   a,c
457a: 38 04        jr   c,$4580
457c: fe 8f        cp   $8F
457e: 28 6b        jr   z,$45EB
4580: fe 28        cp   $28
4582: 38 09        jr   c,$458D
4584: fe 40        cp   $40
4586: 7b           ld   a,e
4587: 30 0f        jr   nc,$4598
4589: e6 3f        and  $3F
458b: 20 0b        jr   nz,$4598
458d: dd cb 1f ee  set  5,(ix+$1f)
4591: dd 36 15 00  ld   (ix+$15),$00
4595: c3 f1 48     jp   $48F1
4598: e6 0f        and  $0F
459a: 28 0b        jr   z,$45A7
459c: 21 44 c0     ld   hl,$C044
459f: cb 7e        bit  7,(hl)
45a1: 28 1b        jr   z,$45BE
45a3: e6 03        and  $03
45a5: 20 17        jr   nz,$45BE
45a7: 79           ld   a,c
45a8: fe 8c        cp   $8C
45aa: 30 12        jr   nc,$45BE
45ac: 3a ca c0     ld   a,($C0CA)
45af: 4f           ld   c,a
45b0: 3a 41 c0     ld   a,($C041)
45b3: e6 7f        and  $7F
45b5: 07           rlca
45b6: 07           rlca
45b7: 07           rlca
45b8: 07           rlca
45b9: 81           add  a,c
45ba: e6 0f        and  $0F
45bc: 28 2d        jr   z,$45EB
45be: 0e 08        ld   c,$08
45c0: 21 fb 5f     ld   hl,$5FFB
45c3: dd 7e 1b     ld   a,(ix+$1b)
45c6: 07           rlca
45c7: 30 0b        jr   nc,$45D4
45c9: dd 7e 02     ld   a,(ix+$02)
45cc: fe 80        cp   $80
45ce: 38 09        jr   c,$45D9
45d0: dd 36 1b 00  ld   (ix+$1b),$00
45d4: 21 db 5e     ld   hl,$5EDB
45d7: 0e 18        ld   c,$18
45d9: dd 71 08     ld   (ix+$08),c
45dc: dd 75 09     ld   (ix+$09),l
45df: dd 74 0a     ld   (ix+$0a),h
45e2: dd 34 1b     inc  (ix+$1b)
45e5: cd da 5d     call $5DDA
45e8: c3 d7 46     jp   $46D7
45eb: dd 4e 1f     ld   c,(ix+$1f)
45ee: cb 69        bit  5,c
45f0: c2 f1 48     jp   nz,$48F1
45f3: cb 61        bit  4,c
45f5: c2 d7 46     jp   nz,$46D7
45f8: 79           ld   a,c
45f9: e6 0c        and  $0C
45fb: 20 23        jr   nz,$4620
45fd: dd 36 1b 00  ld   (ix+$1b),$00
4601: 21 f8 3a     ld   hl,$3AF8
4604: 06 04        ld   b,$04
4606: 3a 44 c0     ld   a,($C044)
4609: 07           rlca
460a: 38 05        jr   c,$4611
460c: 21 00 3b     ld   hl,$3B00
460f: 06 08        ld   b,$08
4611: 79           ld   a,c
4612: b0           or   b
4613: dd 77 1f     ld   (ix+$1f),a
4616: dd 36 1e 00  ld   (ix+$1e),$00
461a: dd 74 1d     ld   (ix+$1d),h
461d: dd 75 1c     ld   (ix+$1c),l
4620: dd 34 1e     inc  (ix+$1e)
4623: dd 7e 1e     ld   a,(ix+$1e)
4626: fe 40        cp   $40
4628: 38 09        jr   c,$4633
462a: 79           ld   a,c
462b: e6 e3        and  $E3
462d: dd 77 1f     ld   (ix+$1f),a
4630: c3 d7 46     jp   $46D7
4633: fe 10        cp   $10
4635: 28 0e        jr   z,$4645
4637: fe 21        cp   $21
4639: c2 d7 46     jp   nz,$46D7
463c: dd 7e 19     ld   a,(ix+$19)
463f: cd 32 04     call $0432
4642: c3 d7 46     jp   $46D7
4645: cd d4 48     call $48D4
4648: e5           push hl
4649: 08           ex   af,af'
464a: dd 6e 04     ld   l,(ix+$04)
464d: dd 66 05     ld   h,(ix+$05)
4650: 11 00 10     ld   de,$1000
4653: cb 51        bit  2,c
4655: 20 03        jr   nz,$465A
4657: 11 00 f8     ld   de,$F800
465a: 19           add  hl,de
465b: dd 7e 02     ld   a,(ix+$02)
465e: 57           ld   d,a
465f: dd 5e 01     ld   e,(ix+$01)
4662: dd 46 19     ld   b,(ix+$19)
4665: 08           ex   af,af'
4666: 30 2b        jr   nc,$4693
4668: 3a ca c0     ld   a,($C0CA)
466b: e6 06        and  $06
466d: 0f           rrca
466e: 4f           ld   c,a
466f: 78           ld   a,b
4670: 06 c6        ld   b,$C6
4672: cf           rst  $08
4673: e1           pop  hl
4674: dd 4e 1f     ld   c,(ix+$1f)
4677: 21 00 3b     ld   hl,$3B00
467a: cb 51        bit  2,c
467c: 20 03        jr   nz,$4681
467e: 21 f8 3a     ld   hl,$3AF8
4681: 79           ld   a,c
4682: ee 0c        xor  $0C
4684: dd 77 1f     ld   (ix+$1f),a
4687: dd 36 1e 20  ld   (ix+$1e),$20
468b: dd 74 1d     ld   (ix+$1d),h
468e: dd 75 1c     ld   (ix+$1c),l
4691: 18 44        jr   $46D7
4693: 78           ld   a,b
4694: dd cb 1f e6  set  4,(ix+$1f)
4698: 4d           ld   c,l
4699: 44           ld   b,h
469a: e1           pop  hl
469b: 23           inc  hl
469c: 73           ld   (hl),e
469d: 23           inc  hl
469e: 72           ld   (hl),d
469f: 23           inc  hl
46a0: 23           inc  hl
46a1: 71           ld   (hl),c
46a2: 23           inc  hl
46a3: 70           ld   (hl),b
46a4: 23           inc  hl
46a5: eb           ex   de,hl
46a6: 21 44 c0     ld   hl,$C044
46a9: cb 7e        bit  7,(hl)
46ab: 21 de 3a     ld   hl,$3ADE
46ae: 28 03        jr   z,$46B3
46b0: 21 e7 3a     ld   hl,$3AE7
46b3: 01 09 00     ld   bc,$0009
46b6: ed b0        ldir
46b8: 21 0a 00     ld   hl,$000A
46bb: 19           add  hl,de
46bc: 77           ld   (hl),a
46bd: 23           inc  hl
46be: 70           ld   (hl),b
46bf: 23           inc  hl
46c0: 70           ld   (hl),b
46c1: 23           inc  hl
46c2: 23           inc  hl
46c3: 3a 41 c0     ld   a,($C041)
46c6: c6 40        add  a,$40
46c8: 77           ld   (hl),a
46c9: 23           inc  hl
46ca: 23           inc  hl
46cb: dd 7e 1f     ld   a,(ix+$1f)
46ce: 77           ld   (hl),a
46cf: cd 64 47     call $4764
46d2: 3e 1b        ld   a,$1B
46d4: cd a3 07     call $07A3
46d7: dd 7e 1f     ld   a,(ix+$1f)
46da: e6 0c        and  $0C
46dc: 28 0e        jr   z,$46EC
46de: dd 7e 1e     ld   a,(ix+$1e)
46e1: 0f           rrca
46e2: 0f           rrca
46e3: 0f           rrca
46e4: dd 6e 1c     ld   l,(ix+$1c)
46e7: dd 66 1d     ld   h,(ix+$1d)
46ea: 18 19        jr   $4705
46ec: dd 6e 13     ld   l,(ix+$13)
46ef: dd 66 14     ld   h,(ix+$14)
46f2: dd 34 15     inc  (ix+$15)
46f5: dd 7e 15     ld   a,(ix+$15)
46f8: dd cb 08 66  bit  4,(ix+$08)
46fc: 28 07        jr   z,$4705
46fe: dd cb 1f 6e  bit  5,(ix+$1f)
4702: 20 01        jr   nz,$4705
4704: 0f           rrca
4705: e6 06        and  $06
4707: 5f           ld   e,a
4708: 16 00        ld   d,$00
470a: 19           add  hl,de
470b: 5e           ld   e,(hl)
470c: 23           inc  hl
470d: 56           ld   d,(hl)
470e: c3 7b 03     jp   $037B
4711: dd 36 07 00  ld   (ix+$07),$00
4715: 4f           ld   c,a
4716: e6 7f        and  $7F
4718: cb 79        bit  7,c
471a: 28 01        jr   z,$471D
471c: 87           add  a,a
471d: dd 96 1a     sub  (ix+$1a)
4720: 38 0b        jr   c,$472D
4722: dd 36 1e 00  ld   (ix+$1e),$00
4726: e5           push hl
4727: cd d4 02     call $02D4
472a: e1           pop  hl
472b: 37           scf
472c: c9           ret
472d: ed 44        neg
472f: dd 77 1a     ld   (ix+$1a),a
4732: cb 5e        bit  3,(hl)
4734: 20 06        jr   nz,$473C
4736: cb de        set  3,(hl)
4738: dd 36 18 09  ld   (ix+$18),$09
473c: dd cb 06 b6  res  6,(ix+$06)
4740: 3e 0a        ld   a,$0A
4742: cb 79        bit  7,c
4744: 28 19        jr   z,$475F
4746: dd 7e 02     ld   a,(ix+$02)
4749: c6 04        add  a,$04
474b: 32 34 c2     ld   ($C234),a
474e: 3a ca c0     ld   a,($C0CA)
4751: 0f           rrca
4752: d0           ret  nc
4753: dd 7e 03     ld   a,(ix+$03)
4756: e6 c1        and  $C1
4758: f6 1e        or   $1E
475a: dd 77 03     ld   (ix+$03),a
475d: 3e 17        ld   a,$17
475f: cd a3 07     call $07A3
4762: b7           or   a
4763: c9           ret
4764: dd e5        push ix
4766: dd 6e 16     ld   l,(ix+$16)
4769: dd 66 17     ld   h,(ix+$17)
476c: e5           push hl
476d: dd e1        pop  ix
476f: cd bf 5d     call $5DBF
4772: dd 4e 02     ld   c,(ix+$02)
4775: dd 46 1a     ld   b,(ix+$1a)
4778: cb 40        bit  0,b
477a: c2 50 48     jp   nz,$4850
477d: dd cb 06 76  bit  6,(ix+$06)
4781: 28 4d        jr   z,$47D0
4783: dd cb 06 6e  bit  5,(ix+$06)
4787: 20 34        jr   nz,$47BD
4789: dd 7e 07     ld   a,(ix+$07)
478c: b7           or   a
478d: 28 0a        jr   z,$4799
478f: dd cb 06 b6  res  6,(ix+$06)
4793: dd 36 07 03  ld   (ix+$07),$03
4797: 18 37        jr   $47D0
4799: c5           push bc
479a: dd cb 06 ee  set  5,(ix+$06)
479e: 3e 0f        ld   a,$0F
47a0: cd a3 07     call $07A3
47a3: dd 5e 01     ld   e,(ix+$01)
47a6: dd 56 02     ld   d,(ix+$02)
47a9: dd 6e 04     ld   l,(ix+$04)
47ac: dd 66 05     ld   h,(ix+$05)
47af: dd 7e 1d     ld   a,(ix+$1d)
47b2: 01 a1 4e     ld   bc,$4EA1
47b5: cf           rst  $08
47b6: dd 36 1c 04  ld   (ix+$1c),$04
47ba: c1           pop  bc
47bb: 18 13        jr   $47D0
47bd: dd 7e 1c     ld   a,(ix+$1c)
47c0: b7           or   a
47c1: 28 05        jr   z,$47C8
47c3: dd 35 1c     dec  (ix+$1c)
47c6: 18 08        jr   $47D0
47c8: c5           push bc
47c9: dd 7e 1d     ld   a,(ix+$1d)
47cc: cd 32 04     call $0432
47cf: c1           pop  bc
47d0: cb 48        bit  1,b
47d2: 20 38        jr   nz,$480C
47d4: 79           ld   a,c
47d5: c6 18        add  a,$18
47d7: 4f           ld   c,a
47d8: e6 c0        and  $C0
47da: fe c0        cp   $C0
47dc: 28 0f        jr   z,$47ED
47de: 3a 3f c2     ld   a,($C23F)
47e1: b9           cp   c
47e2: 38 67        jr   c,$484B
47e4: fd e1        pop  iy
47e6: fd e5        push iy
47e8: fd be 02     cp   (iy+$02)
47eb: 30 5e        jr   nc,$484B
47ed: 21 04 3c     ld   hl,$3C04
47f0: dd cb 1f 56  bit  2,(ix+$1f)
47f4: 20 03        jr   nz,$47F9
47f6: 21 13 3c     ld   hl,$3C13
47f9: dd 75 10     ld   (ix+$10),l
47fc: dd 74 11     ld   (ix+$11),h
47ff: dd 34 1a     inc  (ix+$1a)
4802: dd cb 06 ae  res  5,(ix+$06)
4806: dd cb 06 b6  res  6,(ix+$06)
480a: 18 44        jr   $4850
480c: 79           ld   a,c
480d: fd e1        pop  iy
480f: fd e5        push iy
4811: fd cb 1f 46  bit  0,(iy+$1f)
4815: 28 10        jr   z,$4827
4817: fe 98        cp   $98
4819: 38 30        jr   c,$484B
481b: fe b0        cp   $B0
481d: 30 2c        jr   nc,$484B
481f: dd 7e 19     ld   a,(ix+$19)
4822: cd 32 04     call $0432
4825: 18 0f        jr   $4836
4827: fd e1        pop  iy
4829: fd e5        push iy
482b: fd 96 02     sub  (iy+$02)
482e: 30 02        jr   nc,$4832
4830: ed 44        neg
4832: fe 04        cp   $04
4834: 30 15        jr   nc,$484B
4836: dd 36 06 00  ld   (ix+$06),$00
483a: dd 7e 1d     ld   a,(ix+$1d)
483d: cd 32 04     call $0432
4840: dd e1        pop  ix
4842: dd cb 1f a6  res  4,(ix+$1f)
4846: dd 36 1e 20  ld   (ix+$1e),$20
484a: c9           ret
484b: cd da 5d     call $5DDA
484e: 18 5f        jr   $48AF
4850: dd cb 06 b6  res  6,(ix+$06)
4854: dd 36 07 00  ld   (ix+$07),$00
4858: 3a ca c0     ld   a,($C0CA)
485b: 0f           rrca
485c: 38 51        jr   c,$48AF
485e: dd 7e 1b     ld   a,(ix+$1b)
4861: b7           or   a
4862: 20 1a        jr   nz,$487E
4864: dd 6e 10     ld   l,(ix+$10)
4867: dd 66 11     ld   h,(ix+$11)
486a: 7e           ld   a,(hl)
486b: fe ff        cp   $FF
486d: 28 2c        jr   z,$489B
486f: dd 77 08     ld   (ix+$08),a
4872: 23           inc  hl
4873: 7e           ld   a,(hl)
4874: dd 77 1b     ld   (ix+$1b),a
4877: 23           inc  hl
4878: dd 75 10     ld   (ix+$10),l
487b: dd 74 11     ld   (ix+$11),h
487e: dd 35 1b     dec  (ix+$1b)
4881: dd 5e 08     ld   e,(ix+$08)
4884: 16 00        ld   d,$00
4886: 21 e4 3b     ld   hl,$3BE4
4889: 19           add  hl,de
488a: dd 7e 02     ld   a,(ix+$02)
488d: 86           add  a,(hl)
488e: dd 77 02     ld   (ix+$02),a
4891: 23           inc  hl
4892: dd 7e 05     ld   a,(ix+$05)
4895: 86           add  a,(hl)
4896: dd 77 05     ld   (ix+$05),a
4899: 18 14        jr   $48AF
489b: dd 36 07 03  ld   (ix+$07),$03
489f: dd 36 08 08  ld   (ix+$08),$08
48a3: 21 db 60     ld   hl,$60DB
48a6: dd 75 09     ld   (ix+$09),l
48a9: dd 74 0a     ld   (ix+$0a),h
48ac: dd 34 1a     inc  (ix+$1a)
48af: dd 5e 01     ld   e,(ix+$01)
48b2: dd 56 02     ld   d,(ix+$02)
48b5: dd 6e 04     ld   l,(ix+$04)
48b8: dd 66 05     ld   h,(ix+$05)
48bb: 3a ca c0     ld   a,($C0CA)
48be: e6 03        and  $03
48c0: 4f           ld   c,a
48c1: 06 c6        ld   b,$C6
48c3: dd 7e 19     ld   a,(ix+$19)
48c6: dd e1        pop  ix
48c8: c3 08 00     jp   $0008
48cb: cd 90 4f     call $4F90
48ce: d0           ret  nc
48cf: dd cb 1f ce  set  1,(ix+$1f)
48d3: c9           ret
48d4: 21 d3 c2     ld   hl,$C2D3
48d7: 11 20 00     ld   de,$0020
48da: 06 08        ld   b,$08
48dc: 7e           ld   a,(hl)
48dd: b7           or   a
48de: 28 05        jr   z,$48E5
48e0: 19           add  hl,de
48e1: 10 f9        djnz $48DC
48e3: 37           scf
48e4: c9           ret
48e5: 11 06 00     ld   de,$0006
48e8: ed 52        sbc  hl,de
48ea: dd 75 16     ld   (ix+$16),l
48ed: dd 74 17     ld   (ix+$17),h
48f0: c9           ret
48f1: cd fa 48     call $48FA
48f4: cd da 5d     call $5DDA
48f7: c3 d7 46     jp   $46D7
48fa: dd 7e 12     ld   a,(ix+$12)
48fd: b7           or   a
48fe: 20 30        jr   nz,$4930
4900: dd 5e 10     ld   e,(ix+$10)
4903: dd 56 11     ld   d,(ix+$11)
4906: 1a           ld   a,(de)
4907: 13           inc  de
4908: fe c0        cp   $C0
490a: 38 05        jr   c,$4911
490c: cd 15 33     call $3315
490f: 18 f5        jr   $4906
4911: dd cb 06 6e  bit  5,(ix+$06)
4915: 28 0b        jr   z,$4922
4917: cb 67        bit  4,a
4919: 28 07        jr   z,$4922
491b: 4f           ld   c,a
491c: dd 7e 08     ld   a,(ix+$08)
491f: e6 0c        and  $0C
4921: b1           or   c
4922: dd 77 08     ld   (ix+$08),a
4925: 1a           ld   a,(de)
4926: dd 77 12     ld   (ix+$12),a
4929: 13           inc  de
492a: dd 73 10     ld   (ix+$10),e
492d: dd 72 11     ld   (ix+$11),d
4930: dd 35 12     dec  (ix+$12)
4933: c9           ret
4934: 34           inc  (hl)
4935: cd 6b 5d     call $5D6B
4938: 38 24        jr   c,$495E
493a: dd e5        push ix
493c: d1           pop  de
493d: ed 53 dd c3  ld   ($C3DD),de
4941: 21 52 3c     ld   hl,$3C52
4944: 01 0f 00     ld   bc,$000F
4947: ed b0        ldir
4949: 13           inc  de
494a: 0e 10        ld   c,$10
494c: ed b0        ldir
494e: cd 8d 08     call $088D
4951: cd b4 2f     call $2FB4
4954: 3a 3f c0     ld   a,($C03F)
4957: b7           or   a
4958: c8           ret  z
4959: 3e 03        ld   a,$03
495b: c3 8a 04     jp   $048A
495e: 21 44 c0     ld   hl,$C044
4961: 35           dec  (hl)
4962: c9           ret
4963: 3a 35 c2     ld   a,($C235)
4966: b7           or   a
4967: c8           ret  z
4968: 21 44 c0     ld   hl,$C044
496b: 7e           ld   a,(hl)
496c: 0f           rrca
496d: 30 c5        jr   nc,$4934
496f: dd 2a dd c3  ld   ix,($C3DD)
4973: 0f           rrca
4974: 30 26        jr   nc,$499C
4976: 2b           dec  hl
4977: 7e           ld   a,(hl)
4978: b7           or   a
4979: 28 02        jr   z,$497D
497b: 35           dec  (hl)
497c: c9           ret
497d: 23           inc  hl
497e: e5           push hl
497f: cd 90 4f     call $4F90
4982: e1           pop  hl
4983: d0           ret  nc
4984: cb 6e        bit  5,(hl)
4986: 20 06        jr   nz,$498E
4988: 11 00 25     ld   de,$2500
498b: cd d4 02     call $02D4
498e: 3e 0c        ld   a,$0C
4990: cd 07 06     call $0607
4993: 3e 05        ld   a,$05
4995: 32 44 c0     ld   ($C044),a
4998: dd 36 1c 60  ld   (ix+$1c),$60
499c: 0f           rrca
499d: 30 0d        jr   nc,$49AC
499f: dd 35 1c     dec  (ix+$1c)
49a2: c0           ret  nz
49a3: dd 36 06 00  ld   (ix+$06),$00
49a7: 3e 0a        ld   a,$0A
49a9: c3 8a 04     jp   $048A
49ac: dd cb 06 76  bit  6,(ix+$06)
49b0: 28 56        jr   z,$4A08
49b2: dd 7e 07     ld   a,(ix+$07)
49b5: b7           or   a
49b6: dd 36 07 80  ld   (ix+$07),$80
49ba: 28 4c        jr   z,$4A08
49bc: cb 76        bit  6,(hl)
49be: 28 26        jr   z,$49E6
49c0: cb ce        set  1,(hl)
49c2: 2b           dec  hl
49c3: 36 08        ld   (hl),$08
49c5: dd 36 03 c4  ld   (ix+$03),$C4
49c9: dd 36 1e 01  ld   (ix+$1e),$01
49cd: 3e 3f        ld   a,$3F
49cf: 32 31 c2     ld   ($C231),a
49d2: 3e 28        ld   a,$28
49d4: 32 1d c2     ld   ($C21D),a
49d7: 3e 05        ld   a,$05
49d9: 32 20 c2     ld   ($C220),a
49dc: 3e fe        ld   a,$FE
49de: cd a3 07     call $07A3
49e1: 3e 08        ld   a,$08
49e3: c3 a3 07     jp   $07A3
49e6: 3a ca c0     ld   a,($C0CA)
49e9: e6 02        and  $02
49eb: 0f           rrca
49ec: c6 a1        add  a,$A1
49ee: 4f           ld   c,a
49ef: dd 5e 01     ld   e,(ix+$01)
49f2: dd 56 02     ld   d,(ix+$02)
49f5: dd 6e 04     ld   l,(ix+$04)
49f8: dd 66 05     ld   h,(ix+$05)
49fb: 06 5e        ld   b,$5E
49fd: 3e fe        ld   a,$FE
49ff: dd 77 1d     ld   (ix+$1d),a
4a02: cf           rst  $08
4a03: 3e 19        ld   a,$19
4a05: cd a3 07     call $07A3
4a08: dd cb 06 b6  res  6,(ix+$06)
4a0c: dd 7e 1d     ld   a,(ix+$1d)
4a0f: b7           or   a
4a10: 28 0f        jr   z,$4A21
4a12: 4f           ld   c,a
4a13: 3a ca c0     ld   a,($C0CA)
4a16: e6 03        and  $03
4a18: 20 07        jr   nz,$4A21
4a1a: dd 77 1d     ld   (ix+$1d),a
4a1d: 79           ld   a,c
4a1e: cd 32 04     call $0432
4a21: 21 31 c2     ld   hl,$C231
4a24: cb 7e        bit  7,(hl)
4a26: 20 16        jr   nz,$4A3E
4a28: e5           push hl
4a29: cd bf 5d     call $5DBF
4a2c: e1           pop  hl
4a2d: dd 7e 02     ld   a,(ix+$02)
4a30: 32 34 c2     ld   ($C234),a
4a33: dd 34 1e     inc  (ix+$1e)
4a36: fe 74        cp   $74
4a38: 20 5b        jr   nz,$4A95
4a3a: 36 80        ld   (hl),$80
4a3c: 18 57        jr   $4A95
4a3e: 3e 76        ld   a,$76
4a40: 32 34 c2     ld   ($C234),a
4a43: 21 44 c0     ld   hl,$C044
4a46: cb 5e        bit  3,(hl)
4a48: 28 32        jr   z,$4A7C
4a4a: dd 34 1e     inc  (ix+$1e)
4a4d: dd 7e 1e     ld   a,(ix+$1e)
4a50: fe 1a        cp   $1A
4a52: 30 11        jr   nc,$4A65
4a54: 4f           ld   c,a
4a55: 3a 32 c2     ld   a,($C232)
4a58: e6 7f        and  $7F
4a5a: fe 02        cp   $02
4a5c: 79           ld   a,c
4a5d: 20 06        jr   nz,$4A65
4a5f: cb f6        set  6,(hl)
4a61: dd 36 1e 1a  ld   (ix+$1e),$1A
4a65: fe 02        cp   $02
4a67: 28 04        jr   z,$4A6D
4a69: fe 1c        cp   $1C
4a6b: 20 06        jr   nz,$4A73
4a6d: 7e           ld   a,(hl)
4a6e: ee 40        xor  $40
4a70: 77           ld   (hl),a
4a71: 18 22        jr   $4A95
4a73: d6 20        sub  $20
4a75: 20 1e        jr   nz,$4A95
4a77: dd 77 1e     ld   (ix+$1e),a
4a7a: cb 9e        res  3,(hl)
4a7c: 3a 73 c2     ld   a,($C273)
4a7f: 07           rlca
4a80: da f1 4a     jp   c,$4AF1
4a83: 3a 3f c2     ld   a,($C23F)
4a86: 4f           ld   c,a
4a87: 3a ca c0     ld   a,($C0CA)
4a8a: 81           add  a,c
4a8b: e6 1f        and  $1F
4a8d: c2 f1 4a     jp   nz,$4AF1
4a90: dd 77 1e     ld   (ix+$1e),a
4a93: cb de        set  3,(hl)
4a95: 06 0f        ld   b,$0F
4a97: dd 7e 1f     ld   a,(ix+$1f)
4a9a: cb 66        bit  4,(hl)
4a9c: 20 08        jr   nz,$4AA6
4a9e: fe 28        cp   $28
4aa0: 38 02        jr   c,$4AA4
4aa2: cb e6        set  4,(hl)
4aa4: 06 1f        ld   b,$1F
4aa6: 4f           ld   c,a
4aa7: dd 7e 1e     ld   a,(ix+$1e)
4aaa: a0           and  b
4aab: 20 44        jr   nz,$4AF1
4aad: 47           ld   b,a
4aae: 79           ld   a,c
4aaf: dd 34 1f     inc  (ix+$1f)
4ab2: e6 1f        and  $1F
4ab4: 4f           ld   c,a
4ab5: 21 89 3c     ld   hl,$3C89
4ab8: 09           add  hl,bc
4ab9: 7e           ld   a,(hl)
4aba: dd 77 15     ld   (ix+$15),a
4abd: ed 5f        ld   a,r
4abf: e6 07        and  $07
4ac1: 4f           ld   c,a
4ac2: 21 71 3c     ld   hl,$3C71
4ac5: 09           add  hl,bc
4ac6: 7e           ld   a,(hl)
4ac7: dd 77 14     ld   (ix+$14),a
4aca: dd e5        push ix
4acc: e1           pop  hl
4acd: 0e 12        ld   c,$12
4acf: 09           add  hl,bc
4ad0: 01 9b 60     ld   bc,$609B
4ad3: 3e 18        ld   a,$18
4ad5: cd 6a 5c     call $5C6A
4ad8: 3e 11        ld   a,$11
4ada: cd a3 07     call $07A3
4add: 3e 01        ld   a,$01
4adf: cd 96 08     call $0896
4ae2: 30 0d        jr   nc,$4AF1
4ae4: dd 36 06 c0  ld   (ix+$06),$C0
4ae8: dd 36 07 01  ld   (ix+$07),$01
4aec: 3e 69        ld   a,$69
4aee: 32 44 c0     ld   ($C044),a
4af1: 0e d0        ld   c,$D0
4af3: 3a 44 c0     ld   a,($C044)
4af6: e6 08        and  $08
4af8: 28 0e        jr   z,$4B08
4afa: dd 7e 1e     ld   a,(ix+$1e)
4afd: 0f           rrca
4afe: e6 0f        and  $0F
4b00: 4f           ld   c,a
4b01: 06 00        ld   b,$00
4b03: 21 79 3c     ld   hl,$3C79
4b06: 09           add  hl,bc
4b07: 4e           ld   c,(hl)
4b08: 06 0c        ld   b,$0C
4b0a: 2e 00        ld   l,$00
4b0c: dd 66 05     ld   h,(ix+$05)
4b0f: c3 8f 4d     jp   $4D8F
4b12: 21 cf 3c     ld   hl,$3CCF
4b15: ed b0        ldir
4b17: 13           inc  de
4b18: 0e 0f        ld   c,$0F
4b1a: ed b0        ldir
4b1c: cd d4 48     call $48D4
4b1f: 38 17        jr   c,$4B38
4b21: 19           add  hl,de
4b22: eb           ex   de,hl
4b23: 21 ed 3c     ld   hl,$3CED
4b26: 01 09 00     ld   bc,$0009
4b29: ed b0        ldir
4b2b: 3a 35 c2     ld   a,($C235)
4b2e: 47           ld   b,a
4b2f: 3a 29 c1     ld   a,($C129)
4b32: 0f           rrca
4b33: 80           add  a,b
4b34: dd 77 1b     ld   (ix+$1b),a
4b37: c9           ret
4b38: 3e 40        ld   a,$40
4b3a: 32 44 c0     ld   ($C044),a
4b3d: c9           ret
4b3e: cd bf 5d     call $5DBF
4b41: dd 6e 16     ld   l,(ix+$16)
4b44: dd 66 17     ld   h,(ix+$17)
4b47: e5           push hl
4b48: fd e1        pop  iy
4b4a: dd e5        push ix
4b4c: e1           pop  hl
4b4d: 11 19 00     ld   de,$0019
4b50: 19           add  hl,de
4b51: cb 46        bit  0,(hl)
4b53: c2 45 4c     jp   nz,$4C45
4b56: 3e cc        ld   a,$CC
4b58: 11 30 00     ld   de,$0030
4b5b: cd 5e 4c     call $4C5E
4b5e: 30 14        jr   nc,$4B74
4b60: 34           inc  (hl)
4b61: fd 36 06 20  ld   (iy+$06),$20
4b65: dd 36 1e 00  ld   (ix+$1e),$00
4b69: dd 7e 0f     ld   a,(ix+$0f)
4b6c: c6 0b        add  a,$0B
4b6e: cd 32 04     call $0432
4b71: c3 45 4c     jp   $4C45
4b74: dd 7e 02     ld   a,(ix+$02)
4b77: c6 18        add  a,$18
4b79: fe f8        cp   $F8
4b7b: d2 49 4c     jp   nc,$4C49
4b7e: fe 30        cp   $30
4b80: 30 09        jr   nc,$4B8B
4b82: 21 3b 60     ld   hl,$603B
4b85: dd 75 09     ld   (ix+$09),l
4b88: dd 74 0a     ld   (ix+$0a),h
4b8b: cd da 5d     call $5DDA
4b8e: fd 7e 06     ld   a,(iy+$06)
4b91: fe e0        cp   $E0
4b93: 20 28        jr   nz,$4BBD
4b95: fd 7e 07     ld   a,(iy+$07)
4b98: b7           or   a
4b99: 28 0a        jr   z,$4BA5
4b9b: fd cb 06 b6  res  6,(iy+$06)
4b9f: fd 36 07 08  ld   (iy+$07),$08
4ba3: 18 18        jr   $4BBD
4ba5: fd 36 06 20  ld   (iy+$06),$20
4ba9: 3e 0f        ld   a,$0F
4bab: cd a3 07     call $07A3
4bae: 3a 3f c2     ld   a,($C23F)
4bb1: c6 03        add  a,$03
4bb3: 57           ld   d,a
4bb4: 1e 00        ld   e,$00
4bb6: 6b           ld   l,e
4bb7: fd 66 05     ld   h,(iy+$05)
4bba: cd 36 62     call $6236
4bbd: dd cb 06 b6  res  6,(ix+$06)
4bc1: dd cb 19 4e  bit  1,(ix+$19)
4bc5: 20 2c        jr   nz,$4BF3
4bc7: dd 7e 02     ld   a,(ix+$02)
4bca: fe 31        cp   $31
4bcc: 28 14        jr   z,$4BE2
4bce: 0e 7f        ld   c,$7F
4bd0: 3a 1d c2     ld   a,($C21D)
4bd3: fe 06        cp   $06
4bd5: 38 02        jr   c,$4BD9
4bd7: 0e 3f        ld   c,$3F
4bd9: dd 7e 1b     ld   a,(ix+$1b)
4bdc: dd 34 1b     inc  (ix+$1b)
4bdf: a1           and  c
4be0: 20 52        jr   nz,$4C34
4be2: dd cb 19 ce  set  1,(ix+$19)
4be6: dd 36 1e 00  ld   (ix+$1e),$00
4bea: fd 36 07 08  ld   (iy+$07),$08
4bee: 3e 18        ld   a,$18
4bf0: cd a3 07     call $07A3
4bf3: dd 7e 02     ld   a,(ix+$02)
4bf6: fd 77 02     ld   (iy+$02),a
4bf9: dd 7e 05     ld   a,(ix+$05)
4bfc: c6 fc        add  a,$FC
4bfe: fd 77 05     ld   (iy+$05),a
4c01: dd 7e 1e     ld   a,(ix+$1e)
4c04: dd 34 1e     inc  (ix+$1e)
4c07: fe 1c        cp   $1C
4c09: 38 06        jr   c,$4C11
4c0b: dd cb 19 8e  res  1,(ix+$19)
4c0f: 18 23        jr   $4C34
4c11: fe 11        cp   $11
4c13: 20 04        jr   nz,$4C19
4c15: fd 36 06 a0  ld   (iy+$06),$A0
4c19: fe 15        cp   $15
4c1b: 20 04        jr   nz,$4C21
4c1d: fd 36 0c 18  ld   (iy+$0c),$18
4c21: fe 17        cp   $17
4c23: 20 04        jr   nz,$4C29
4c25: fd 36 06 20  ld   (iy+$06),$20
4c29: e6 1e        and  $1E
4c2b: dd 6e 1c     ld   l,(ix+$1c)
4c2e: dd 66 1d     ld   h,(ix+$1d)
4c31: c3 07 47     jp   $4707
4c34: dd 7e 15     ld   a,(ix+$15)
4c37: dd 34 15     inc  (ix+$15)
4c3a: 0f           rrca
4c3b: 0f           rrca
4c3c: dd 6e 13     ld   l,(ix+$13)
4c3f: dd 66 14     ld   h,(ix+$14)
4c42: c3 05 47     jp   $4705
4c45: cd 90 4f     call $4F90
4c48: d0           ret  nc
4c49: af           xor  a
4c4a: fd 77 06     ld   (iy+$06),a
4c4d: dd 77 06     ld   (ix+$06),a
4c50: 3e 0c        ld   a,$0C
4c52: dd 6e 0f     ld   l,(ix+$0f)
4c55: cd e1 03     call $03E1
4c58: 3a 41 c0     ld   a,($C041)
4c5b: c3 8a 04     jp   $048A
4c5e: dd 77 03     ld   (ix+$03),a
4c61: cd 46 32     call $3246
4c64: dd 7e 07     ld   a,(ix+$07)
4c67: b7           or   a
4c68: c4 11 47     call nz,$4711
4c6b: c9           ret
4c6c: dd e5        push ix
4c6e: d1           pop  de
4c6f: 21 18 3e     ld   hl,$3E18
4c72: 01 0f 00     ld   bc,$000F
4c75: ed b0        ldir
4c77: e5           push hl
4c78: 21 3c c2     ld   hl,$C23C
4c7b: 7e           ld   a,(hl)
4c7c: 01 01 03     ld   bc,$0301
4c7f: 0f           rrca
4c80: 30 0e        jr   nc,$4C90
4c82: cb 01        rlc  c
4c84: 10 f9        djnz $4C7F
4c86: e1           pop  hl
4c87: dd 70 06     ld   (ix+$06),b
4c8a: 3a 41 c0     ld   a,($C041)
4c8d: c3 8a 04     jp   $048A
4c90: 79           ld   a,c
4c91: b6           or   (hl)
4c92: 77           ld   (hl),a
4c93: dd 71 0a     ld   (ix+$0a),c
4c96: 79           ld   a,c
4c97: e6 06        and  $06
4c99: 07           rlca
4c9a: 4f           ld   c,a
4c9b: 07           rlca
4c9c: 81           add  a,c
4c9d: c6 db        add  a,$DB
4c9f: 4f           ld   c,a
4ca0: 1a           ld   a,(de)
4ca1: dd 77 09     ld   (ix+$09),a
4ca4: 79           ld   a,c
4ca5: 12           ld   (de),a
4ca6: e1           pop  hl
4ca7: 13           inc  de
4ca8: 01 0e 00     ld   bc,$000E
4cab: ed b0        ldir
4cad: 3a 3f c2     ld   a,($C23F)
4cb0: 4f           ld   c,a
4cb1: 1f           rra
4cb2: 81           add  a,c
4cb3: dd 77 12     ld   (ix+$12),a
4cb6: dd cb 1e 7e  bit  7,(ix+$1e)
4cba: c8           ret  z
4cbb: 21 2e 3f     ld   hl,$3F2E
4cbe: dd 75 10     ld   (ix+$10),l
4cc1: dd 74 11     ld   (ix+$11),h
4cc4: c9           ret
4cc5: cd 9b 61     call $619B
4cc8: cd fa 48     call $48FA
4ccb: dd 7e 08     ld   a,(ix+$08)
4cce: 0f           rrca
4ccf: 30 0a        jr   nc,$4CDB
4cd1: dd 34 05     inc  (ix+$05)
4cd4: cb 67        bit  4,a
4cd6: 28 03        jr   z,$4CDB
4cd8: dd 34 05     inc  (ix+$05)
4cdb: 0f           rrca
4cdc: 30 0a        jr   nc,$4CE8
4cde: dd 35 05     dec  (ix+$05)
4ce1: cb 5f        bit  3,a
4ce3: 28 03        jr   z,$4CE8
4ce5: dd 35 05     dec  (ix+$05)
4ce8: e6 20        and  $20
4cea: 28 08        jr   z,$4CF4
4cec: dd cb 08 be  res  7,(ix+$08)
4cf0: dd 36 1b 08  ld   (ix+$1b),$08
4cf4: dd 7e 05     ld   a,(ix+$05)
4cf7: d6 09        sub  $09
4cf9: 30 0d        jr   nc,$4D08
4cfb: dd 7e 0f     ld   a,(ix+$0f)
4cfe: c6 04        add  a,$04
4d00: 6f           ld   l,a
4d01: 3e 04        ld   a,$04
4d03: cd e1 03     call $03E1
4d06: 18 43        jr   $4D4B
4d08: f5           push af
4d09: 07           rlca
4d0a: 07           rlca
4d0b: 4f           ld   c,a
4d0c: 06 00        ld   b,$00
4d0e: 21 36 3e     ld   hl,$3E36
4d11: 09           add  hl,bc
4d12: dd 5e 01     ld   e,(ix+$01)
4d15: dd 56 02     ld   d,(ix+$02)
4d18: 01 f6 04     ld   bc,$04F6
4d1b: dd cb 1e 7e  bit  7,(ix+$1e)
4d1f: 28 02        jr   z,$4D23
4d21: 0e f6        ld   c,$F6
4d23: c5           push bc
4d24: e5           push hl
4d25: d5           push de
4d26: dd 7e 05     ld   a,(ix+$05)
4d29: 86           add  a,(hl)
4d2a: 67           ld   h,a
4d2b: 2e 00        ld   l,$00
4d2d: dd 7e 0f     ld   a,(ix+$0f)
4d30: c6 03        add  a,$03
4d32: 80           add  a,b
4d33: 06 c8        ld   b,$C8
4d35: dd cb 1e 7e  bit  7,(ix+$1e)
4d39: 28 02        jr   z,$4D3D
4d3b: 06 c4        ld   b,$C4
4d3d: cf           rst  $08
4d3e: d1           pop  de
4d3f: e1           pop  hl
4d40: 23           inc  hl
4d41: c1           pop  bc
4d42: 10 df        djnz $4D23
4d44: f1           pop  af
4d45: dd 86 0e     add  a,(ix+$0e)
4d48: dd 77 0e     ld   (ix+$0e),a
4d4b: 21 0a 02     ld   hl,$020A
4d4e: 01 a0 d0     ld   bc,$D0A0
4d51: dd cb 1e 7e  bit  7,(ix+$1e)
4d55: 28 03        jr   z,$4D5A
4d57: 01 78 54     ld   bc,$5478
4d5a: dd 7e 1b     ld   a,(ix+$1b)
4d5d: fe 20        cp   $20
4d5f: 30 0b        jr   nc,$4D6C
4d61: dd 34 1b     inc  (ix+$1b)
4d64: 26 04        ld   h,$04
4d66: 0f           rrca
4d67: 0f           rrca
4d68: e6 06        and  $06
4d6a: 81           add  a,c
4d6b: 4f           ld   c,a
4d6c: cd 8f 4d     call $4D8F
4d6f: 2e 08        ld   l,$08
4d71: dd 66 05     ld   h,(ix+$05)
4d74: 01 f0 c8     ld   bc,$C8F0
4d77: dd cb 1e 7e  bit  7,(ix+$1e)
4d7b: 28 03        jr   z,$4D80
4d7d: 01 f0 c4     ld   bc,$C4F0
4d80: dd 7e 08     ld   a,(ix+$08)
4d83: e6 0c        and  $0C
4d85: 28 08        jr   z,$4D8F
4d87: 0c           inc  c
4d88: 0c           inc  c
4d89: e6 04        and  $04
4d8b: 20 02        jr   nz,$4D8F
4d8d: 0c           inc  c
4d8e: 0c           inc  c
4d8f: dd 5e 01     ld   e,(ix+$01)
4d92: dd 7e 02     ld   a,(ix+$02)
4d95: c6 fc        add  a,$FC
4d97: 57           ld   d,a
4d98: dd 7e 0f     ld   a,(ix+$0f)
4d9b: 85           add  a,l
4d9c: 2e 00        ld   l,$00
4d9e: f5           push af
4d9f: c5           push bc
4da0: d5           push de
4da1: e5           push hl
4da2: cf           rst  $08
4da3: e1           pop  hl
4da4: d1           pop  de
4da5: c1           pop  bc
4da6: 7a           ld   a,d
4da7: c6 08        add  a,$08
4da9: 57           ld   d,a
4daa: 0c           inc  c
4dab: f1           pop  af
4dac: 3c           inc  a
4dad: c3 08 00     jp   $0008
4db0: dd 7e 09     ld   a,(ix+$09)
4db3: dd 77 0f     ld   (ix+$0f),a
4db6: 21 3c c2     ld   hl,$C23C
4db9: dd 7e 0a     ld   a,(ix+$0a)
4dbc: ae           xor  (hl)
4dbd: 77           ld   (hl),a
4dbe: c9           ret
4dbf: 21 88 3f     ld   hl,$3F88
4dc2: ed b0        ldir
4dc4: 13           inc  de
4dc5: 0e 10        ld   c,$10
4dc7: ed b0        ldir
4dc9: c9           ret
4dca: cd bf 5d     call $5DBF
4dcd: 21 44 c0     ld   hl,$C044
4dd0: cb 56        bit  2,(hl)
4dd2: 28 16        jr   z,$4DEA
4dd4: cd 90 4f     call $4F90
4dd7: d0           ret  nc
4dd8: 3e 0c        ld   a,$0C
4dda: dd 6e 0f     ld   l,(ix+$0f)
4ddd: cd e1 03     call $03E1
4de0: dd 36 06 00  ld   (ix+$06),$00
4de4: 3a 41 c0     ld   a,($C041)
4de7: c3 8a 04     jp   $048A
4dea: 11 50 00     ld   de,$0050
4ded: 3e 08        ld   a,$08
4def: cd 5e 4c     call $4C5E
4df2: 30 03        jr   nc,$4DF7
4df4: cb d6        set  2,(hl)
4df6: c9           ret
4df7: dd cb 06 b6  res  6,(ix+$06)
4dfb: dd 7e 02     ld   a,(ix+$02)
4dfe: 47           ld   b,a
4dff: c6 18        add  a,$18
4e01: fe f8        cp   $F8
4e03: 30 d3        jr   nc,$4DD8
4e05: 21 44 c0     ld   hl,$C044
4e08: cb 4e        bit  1,(hl)
4e0a: 20 63        jr   nz,$4E6F
4e0c: 3a 3f c2     ld   a,($C23F)
4e0f: 4f           ld   c,a
4e10: fe 40        cp   $40
4e12: 38 06        jr   c,$4E1A
4e14: 78           ld   a,b
4e15: d6 8f        sub  $8F
4e17: 28 25        jr   z,$4E3E
4e19: 79           ld   a,c
4e1a: 90           sub  b
4e1b: 30 0e        jr   nc,$4E2B
4e1d: 4f           ld   c,a
4e1e: 3a 41 c0     ld   a,($C041)
4e21: d6 8b        sub  $8B
4e23: 87           add  a,a
4e24: 87           add  a,a
4e25: 87           add  a,a
4e26: 81           add  a,c
4e27: e6 1f        and  $1F
4e29: 28 13        jr   z,$4E3E
4e2b: dd 36 08 18  ld   (ix+$08),$18
4e2f: cd da 5d     call $5DDA
4e32: 3a ca c0     ld   a,($C0CA)
4e35: e6 0f        and  $0F
4e37: 3e 16        ld   a,$16
4e39: cc a3 07     call z,$07A3
4e3c: 18 3b        jr   $4E79
4e3e: 47           ld   b,a
4e3f: 3a ca c0     ld   a,($C0CA)
4e42: e6 03        and  $03
4e44: 20 0a        jr   nz,$4E50
4e46: dd 7e 02     ld   a,(ix+$02)
4e49: fe 40        cp   $40
4e4b: 30 de        jr   nc,$4E2B
4e4d: 48           ld   c,b
4e4e: 18 03        jr   $4E53
4e50: 07           rlca
4e51: 07           rlca
4e52: 4f           ld   c,a
4e53: cb ce        set  1,(hl)
4e55: 21 b1 3f     ld   hl,$3FB1
4e58: 09           add  hl,bc
4e59: 7e           ld   a,(hl)
4e5a: dd 77 10     ld   (ix+$10),a
4e5d: 23           inc  hl
4e5e: 7e           ld   a,(hl)
4e5f: dd 77 11     ld   (ix+$11),a
4e62: 23           inc  hl
4e63: 7e           ld   a,(hl)
4e64: dd 77 1c     ld   (ix+$1c),a
4e67: 23           inc  hl
4e68: 7e           ld   a,(hl)
4e69: dd 77 1d     ld   (ix+$1d),a
4e6c: dd 70 1e     ld   (ix+$1e),b
4e6f: cd fa 48     call $48FA
4e72: dd cb 08 7e  bit  7,(ix+$08)
4e76: cc da 5d     call z,$5DDA
4e79: dd cb 1f 66  bit  4,(ix+$1f)
4e7d: 28 35        jr   z,$4EB4
4e7f: dd 7e 1e     ld   a,(ix+$1e)
4e82: fe c0        cp   $C0
4e84: 38 06        jr   c,$4E8C
4e86: dd cb 1f a6  res  4,(ix+$1f)
4e8a: 18 28        jr   $4EB4
4e8c: dd 34 1e     inc  (ix+$1e)
4e8f: fe 20        cp   $20
4e91: 20 12        jr   nz,$4EA5
4e93: f5           push af
4e94: 3e 18        ld   a,$18
4e96: 21 a7 3f     ld   hl,$3FA7
4e99: 01 fb 60     ld   bc,$60FB
4e9c: cd 6a 5c     call $5C6A
4e9f: 3e 1b        ld   a,$1B
4ea1: cd a3 07     call $07A3
4ea4: f1           pop  af
4ea5: 0f           rrca
4ea6: 0f           rrca
4ea7: 0f           rrca
4ea8: 0f           rrca
4ea9: e6 0e        and  $0E
4eab: dd 6e 1c     ld   l,(ix+$1c)
4eae: dd 66 1d     ld   h,(ix+$1d)
4eb1: c3 07 47     jp   $4707
4eb4: dd 6e 13     ld   l,(ix+$13)
4eb7: dd 66 14     ld   h,(ix+$14)
4eba: dd 7e 08     ld   a,(ix+$08)
4ebd: e6 c0        and  $C0
4ebf: c2 0b 47     jp   nz,$470B
4ec2: dd 34 15     inc  (ix+$15)
4ec5: dd 7e 15     ld   a,(ix+$15)
4ec8: 0f           rrca
4ec9: 0f           rrca
4eca: c3 05 47     jp   $4705
4ecd: 21 42 c0     ld   hl,$C042
4ed0: cb 46        bit  0,(hl)
4ed2: 20 1c        jr   nz,$4EF0
4ed4: 34           inc  (hl)
4ed5: cd 6b 5d     call $5D6B
4ed8: da 2a 62     jp   c,$622A
4edb: 3a 43 c0     ld   a,($C043)
4ede: dd 77 1f     ld   (ix+$1f),a
4ee1: 3a 44 c0     ld   a,($C044)
4ee4: dd 77 1e     ld   (ix+$1e),a
4ee7: dd 22 43 c0  ld   ($C043),ix
4eeb: 21 90 02     ld   hl,$0290
4eee: 18 03        jr   $4EF3
4ef0: 21 b2 02     ld   hl,$02B2
4ef3: dd 2a 43 c0  ld   ix,($C043)
4ef7: dd 4e 1f     ld   c,(ix+$1f)
4efa: cb 21        sla  c
4efc: 06 00        ld   b,$00
4efe: 09           add  hl,bc
4eff: 7e           ld   a,(hl)
4f00: 23           inc  hl
4f01: 66           ld   h,(hl)
4f02: 6f           ld   l,a
4f03: e9           jp   (hl)
4f04: dd 34 1e     inc  (ix+$1e)
4f07: dd 7e 1e     ld   a,(ix+$1e)
4f0a: fe 20        cp   $20
4f0c: 30 3e        jr   nc,$4F4C
4f0e: fe 01        cp   $01
4f10: 20 1a        jr   nz,$4F2C
4f12: f5           push af
4f13: 3e fe        ld   a,$FE
4f15: cd a3 07     call $07A3
4f18: dd 7e 03     ld   a,(ix+$03)
4f1b: fe c0        cp   $C0
4f1d: 3e 1f        ld   a,$1F
4f1f: 28 07        jr   z,$4F28
4f21: 3e 3f        ld   a,$3F
4f23: 32 31 c2     ld   ($C231),a
4f26: 3e 08        ld   a,$08
4f28: cd a3 07     call $07A3
4f2b: f1           pop  af
4f2c: e6 06        and  $06
4f2e: 5f           ld   e,a
4f2f: 16 00        ld   d,$00
4f31: 21 ca a0     ld   hl,$A0CA
4f34: dd 7e 03     ld   a,(ix+$03)
4f37: d6 c0        sub  $C0
4f39: 20 03        jr   nz,$4F3E
4f3b: 21 d2 a0     ld   hl,$A0D2
4f3e: f5           push af
4f3f: 19           add  hl,de
4f40: 5e           ld   e,(hl)
4f41: 23           inc  hl
4f42: 56           ld   d,(hl)
4f43: cd 7b 03     call $037B
4f46: f1           pop  af
4f47: c0           ret  nz
4f48: 32 30 c2     ld   ($C230),a
4f4b: c9           ret
4f4c: dd cb 1f 4e  bit  1,(ix+$1f)
4f50: 20 22        jr   nz,$4F74
4f52: 3e 18        ld   a,$18
4f54: dd 6e 0f     ld   l,(ix+$0f)
4f57: cd e1 03     call $03E1
4f5a: dd 7e 03     ld   a,(ix+$03)
4f5d: fe c0        cp   $C0
4f5f: 28 0f        jr   z,$4F70
4f61: dd 36 06 00  ld   (ix+$06),$00
4f65: 3a 41 c0     ld   a,($C041)
4f68: cd 8a 04     call $048A
4f6b: 3e 0c        ld   a,$0C
4f6d: c3 07 06     jp   $0607
4f70: dd cb 1f ce  set  1,(ix+$1f)
4f74: af           xor  a
4f75: 32 30 c2     ld   ($C230),a
4f78: dd 7e 1e     ld   a,(ix+$1e)
4f7b: fe 50        cp   $50
4f7d: d8           ret  c
4f7e: 21 12 c2     ld   hl,$C212
4f81: cb f6        set  6,(hl)
4f83: 21 1d c2     ld   hl,$C21D
4f86: 7e           ld   a,(hl)
4f87: fe 18        cp   $18
4f89: 30 03        jr   nc,$4F8E
4f8b: e6 07        and  $07
4f8d: c0           ret  nz
4f8e: 35           dec  (hl)
4f8f: c9           ret
4f90: dd 7e 1e     ld   a,(ix+$1e)
4f93: dd 34 1e     inc  (ix+$1e)
4f96: b7           or   a
4f97: 20 0b        jr   nz,$4FA4
4f99: dd 36 03 c4  ld   (ix+$03),$C4
4f9d: f5           push af
4f9e: 3e 09        ld   a,$09
4fa0: cd a3 07     call $07A3
4fa3: f1           pop  af
4fa4: fe 10        cp   $10
4fa6: 30 11        jr   nc,$4FB9
4fa8: e6 06        and  $06
4faa: 5f           ld   e,a
4fab: 16 00        ld   d,$00
4fad: 21 08 3b     ld   hl,$3B08
4fb0: 19           add  hl,de
4fb1: 5e           ld   e,(hl)
4fb2: 23           inc  hl
4fb3: 56           ld   d,(hl)
4fb4: cd 7b 03     call $037B
4fb7: b7           or   a
4fb8: c9           ret
4fb9: 3e 0b        ld   a,$0B
4fbb: dd 6e 0f     ld   l,(ix+$0f)
4fbe: cd e1 03     call $03E1
4fc1: 37           scf
4fc2: c9           ret
4fc3: 34           inc  (hl)
4fc4: 21 85 50     ld   hl,$5085
4fc7: cd 72 2b     call $2B72
4fca: 21 4c 51     ld   hl,$514C
4fcd: cd 5d 2b     call $2B5D
4fd0: cd b4 2f     call $2FB4
4fd3: dd 21 8a 0d  ld   ix,$0D8A
4fd7: fd 21 45 7e  ld   iy,$7E45
4fdb: 06 2d        ld   b,$2D
4fdd: 0e e3        ld   c,$E3
4fdf: 79           ld   a,c
4fe0: dd 86 9e     add  a,(ix-$62)
4fe3: fd be 62     cp   (iy+$62)
4fe6: 20 07        jr   nz,$4FEF
4fe8: dd 23        inc  ix
4fea: fd 23        inc  iy
4fec: 10 f1        djnz $4FDF
4fee: c9           ret
4fef: 0e 16        ld   c,$16
4ff1: 06 00        ld   b,$00
4ff3: dd 21 34 c0  ld   ix,$C034
4ff7: dd 09        add  ix,bc
4ff9: dd 71 f5     ld   (ix-$0b),c
4ffc: c9           ret
4ffd: dd 21 cd c3  ld   ix,$C3CD
5001: 21 42 c0     ld   hl,$C042
5004: cb 5e        bit  3,(hl)
5006: fd 21 cd c3  ld   iy,$C3CD
500a: 28 04        jr   z,$5010
500c: fd 21 d5 c3  ld   iy,$C3D5
5010: cb 46        bit  0,(hl)
5012: 28 af        jr   z,$4FC3
5014: cb 6e        bit  5,(hl)
5016: c2 04 4f     jp   nz,$4F04
5019: cd 08 2a     call $2A08
501c: 30 0d        jr   nc,$502B
501e: 11 00 15     ld   de,$1500
5021: cd d4 02     call $02D4
5024: 3e 1a        ld   a,$1A
5026: 06 03        ld   b,$03
5028: c3 f1 29     jp   $29F1
502b: 3a cf c3     ld   a,($C3CF)
502e: fe 50        cp   $50
5030: 30 26        jr   nc,$5058
5032: 3a c8 c0     ld   a,($C0C8)
5035: b7           or   a
5036: 28 0b        jr   z,$5043
5038: ed 5f        ld   a,r
503a: 47           ld   b,a
503b: 21 e0 c1     ld   hl,$C1E0
503e: 78           ld   a,b
503f: ae           xor  (hl)
5040: 77           ld   (hl),a
5041: 10 fb        djnz $503E
5043: 3a 42 c0     ld   a,($C042)
5046: e6 c0        and  $C0
5048: 28 0e        jr   z,$5058
504a: 21 44 c0     ld   hl,$C044
504d: 34           inc  (hl)
504e: 7e           ld   a,(hl)
504f: fe 04        cp   $04
5051: 38 05        jr   c,$5058
5053: 36 00        ld   (hl),$00
5055: 2b           dec  hl
5056: 36 01        ld   (hl),$01
5058: 21 42 c0     ld   hl,$C042
505b: cb 66        bit  4,(hl)
505d: 28 03        jr   z,$5062
505f: 23           inc  hl
5060: 36 02        ld   (hl),$02
5062: cd 56 2a     call $2A56
5065: 21 39 c2     ld   hl,$C239
5068: cb 46        bit  0,(hl)
506a: 28 06        jr   z,$5072
506c: 21 e2 a0     ld   hl,$A0E2
506f: c3 e5 29     jp   $29E5
5072: fd 7e 14     ld   a,(iy+$14)
5075: b7           or   a
5076: cc 93 2a     call z,$2A93
5079: 3e 74        ld   a,$74
507b: 08           ex   af,af'
507c: 21 e2 a0     ld   hl,$A0E2
507f: d9           exx
5080: 06 3c        ld   b,$3C
5082: c3 a7 29     jp   $29A7
5085: 00           nop
5086: 00           nop
5087: a4           and  h
5088: c8           ret  z
5089: 00           nop
508a: 1c           inc  e
508b: 80           add  a,b
508c: 00           nop
508d: 00           nop
508e: 7c           ld   a,h
508f: 51           ld   d,c
5090: 00           nop
5091: 00           nop
5092: 00           nop
5093: 00           nop
5094: 82           add  a,d
5095: 00           nop
5096: 02           ld   (bc),a
5097: 00           nop
5098: fc 82 02     call m,$0282
509b: 02           ld   (bc),a
509c: 00           nop
509d: fc 82 06     call m,$0682
50a0: 01 01 fc     ld   bc,$FC01
50a3: 01 00 fc     ld   bc,$FC00
50a6: 82           add  a,d
50a7: 02           ld   (bc),a
50a8: 01 01 fc     ld   bc,$FC01
50ab: 01 00 fc     ld   bc,$FC00
50ae: 82           add  a,d
50af: 00           nop
50b0: 01 01 fc     ld   bc,$FC01
50b3: 01 00 fc     ld   bc,$FC00
50b6: 82           add  a,d
50b7: 04           inc  b
50b8: 01 02 fc     ld   bc,$FC02
50bb: 0f           rrca
50bc: 00           nop
50bd: fc 01 fb     call m,$FB01
50c0: 00           nop
50c1: 80           add  a,b
50c2: 82           add  a,d
50c3: 00           nop
50c4: 08           ex   af,af'
50c5: 00           nop
50c6: 00           nop
50c7: 82           add  a,d
50c8: 08           ex   af,af'
50c9: 08           ex   af,af'
50ca: 00           nop
50cb: 00           nop
50cc: 83           add  a,e
50cd: 13           inc  de
50ce: 82           add  a,d
50cf: 0a           ld   a,(bc)
50d0: 04           inc  b
50d1: 03           inc  bc
50d2: 04           inc  b
50d3: 04           inc  b
50d4: 02           ld   (bc),a
50d5: 04           inc  b
50d6: 04           inc  b
50d7: 01 04 04     ld   bc,$0404
50da: 00           nop
50db: 04           inc  b
50dc: 04           inc  b
50dd: ff           rst  $38
50de: 04           inc  b
50df: 04           inc  b
50e0: fe 04        cp   $04
50e2: 04           inc  b
50e3: fd           db   $fd
50e4: 04           inc  b
50e5: 82           add  a,d
50e6: 08           ex   af,af'
50e7: 08           ex   af,af'
50e8: 00           nop
50e9: 00           nop
50ea: 80           add  a,b
50eb: 82           add  a,d
50ec: 00           nop
50ed: 08           ex   af,af'
50ee: 00           nop
50ef: 00           nop
50f0: 82           add  a,d
50f1: 0e 08        ld   c,$08
50f3: 00           nop
50f4: 00           nop
50f5: 82           add  a,d
50f6: 10 08        djnz $5100
50f8: 00           nop
50f9: 00           nop
50fa: 82           add  a,d
50fb: 0e 08        ld   c,$08
50fd: 00           nop
50fe: 00           nop
50ff: 80           add  a,b
5100: 82           add  a,d
5101: 00           nop
5102: 08           ex   af,af'
5103: 00           nop
5104: 00           nop
5105: 82           add  a,d
5106: 0c           inc  c
5107: 60           ld   h,b
5108: 00           nop
5109: 00           nop
510a: 80           add  a,b
510b: 81           add  a,c
510c: 01 00 01     ld   bc,$0100
510f: 82           add  a,d
5110: 12           ld   (de),a
5111: 30 00        jr   nc,$5113
5113: 00           nop
5114: 80           add  a,b
5115: 82           add  a,d
5116: 00           nop
5117: 08           ex   af,af'
5118: 00           nop
5119: 00           nop
511a: 82           add  a,d
511b: 08           ex   af,af'
511c: 08           ex   af,af'
511d: 00           nop
511e: 00           nop
511f: 81           add  a,c
5120: 01 02 01     ld   bc,$0102
5123: 82           add  a,d
5124: 16 30        ld   d,$30
5126: 00           nop
5127: 00           nop
5128: 82           add  a,d
5129: 08           ex   af,af'
512a: 08           ex   af,af'
512b: 00           nop
512c: 00           nop
512d: 80           add  a,b
512e: 82           add  a,d
512f: 00           nop
5130: 08           ex   af,af'
5131: 00           nop
5132: 00           nop
5133: 81           add  a,c
5134: 01 04 01     ld   bc,$0104
5137: 82           add  a,d
5138: 14           inc  d
5139: 30 00        jr   nc,$513B
513b: 00           nop
513c: 80           add  a,b
513d: 82           add  a,d
513e: 00           nop
513f: 08           ex   af,af'
5140: 00           nop
5141: 00           nop
5142: 81           add  a,c
5143: 06 00        ld   b,$00
5145: 01 82 14     ld   bc,$1482
5148: 30 00        jr   nc,$514A
514a: 00           nop
514b: 80           add  a,b
514c: 94           sub  h
514d: 50           ld   d,b
514e: 94           sub  h
514f: 50           ld   d,b
5150: eb           ex   de,hl
5151: 50           ld   d,b
5152: 0b           dec  bc
5153: 51           ld   d,c
5154: eb           ex   de,hl
5155: 50           ld   d,b
5156: 15           dec  d
5157: 51           ld   d,c
5158: eb           ex   de,hl
5159: 50           ld   d,b
515a: 2e 51        ld   l,$51
515c: c2 50 eb     jp   nz,$EB50
515f: 50           ld   d,b
5160: eb           ex   de,hl
5161: 50           ld   d,b
5162: 00           nop
5163: 51           ld   d,c
5164: eb           ex   de,hl
5165: 50           ld   d,b
5166: 00           nop
5167: 51           ld   d,c
5168: 00           nop
5169: 00           nop
516a: 4e           ld   c,(hl)
516b: 51           ld   d,c
516c: 70           ld   (hl),b
516d: 51           ld   d,c
516e: 78           ld   a,b
516f: 51           ld   d,c
5170: c2 50 0b     jp   nz,$0B50
5173: 51           ld   d,c
5174: 94           sub  h
5175: 50           ld   d,b
5176: 00           nop
5177: 00           nop
5178: 3d           dec  a
5179: 51           ld   d,c
517a: 00           nop
517b: 00           nop
517c: 15           dec  d
517d: 16 0e        ld   d,$0E
517f: 0e 15        ld   c,$15
5181: 16 0e        ld   d,$0E
5183: 0e 21        ld   c,$21
5185: 16 0e        ld   d,$0E
5187: 0e 15        ld   c,$15
5189: 16 0e        ld   d,$0E
518b: 0e 18        ld   c,$18
518d: 0e 16        ld   c,$16
518f: 0e 15        ld   c,$15
5191: 0e 1e        ld   c,$1E
5193: 0e 15        ld   c,$15
5195: 16 0a        ld   d,$0A
5197: 0e 15        ld   c,$15
5199: 16 0e        ld   d,$0E
519b: 0e 15        ld   c,$15
519d: 16 0e        ld   d,$0E
519f: 0e 15        ld   c,$15
51a1: 16 0e        ld   d,$0E
51a3: 0e 15        ld   c,$15
51a5: 16 0a        ld   d,$0A
51a7: 0e 15        ld   c,$15
51a9: 0e 1e        ld   c,$1E
51ab: 0e cd        ld   c,$CD
51ad: b6           or   (hl)
51ae: 2e 00        ld   l,$00
51b0: 00           nop
51b1: 00           nop
51b2: 00           nop
51b3: 00           nop
51b4: 00           nop
51b5: 80           add  a,b
51b6: 00           nop
51b7: 00           nop
51b8: 00           nop
51b9: 00           nop
51ba: 03           inc  bc
51bb: 00           nop
51bc: 02           ld   (bc),a
51bd: 02           ld   (bc),a
51be: dd 7e 1e     ld   a,(ix+$1e)
51c1: e6 7f        and  $7F
51c3: 5f           ld   e,a
51c4: 16 00        ld   d,$00
51c6: 21 9a 52     ld   hl,$529A
51c9: 19           add  hl,de
51ca: 3a cf c3     ld   a,($C3CF)
51cd: 86           add  a,(hl)
51ce: dd 77 02     ld   (ix+$02),a
51d1: 23           inc  hl
51d2: 3a d2 c3     ld   a,($C3D2)
51d5: 86           add  a,(hl)
51d6: dd 77 05     ld   (ix+$05),a
51d9: dd cb 1e 7e  bit  7,(ix+$1e)
51dd: 21 86 52     ld   hl,$5286
51e0: 3e ce        ld   a,$CE
51e2: 06 05        ld   b,$05
51e4: 28 07        jr   z,$51ED
51e6: 21 8a 52     ld   hl,$528A
51e9: 3e 44        ld   a,$44
51eb: 06 85        ld   b,$85
51ed: dd 70 07     ld   (ix+$07),b
51f0: dd 75 13     ld   (ix+$13),l
51f3: dd 74 14     ld   (ix+$14),h
51f6: dd 77 15     ld   (ix+$15),a
51f9: 3e 15        ld   a,$15
51fb: c3 a3 07     jp   $07A3
51fe: dd cb 06 76  bit  6,(ix+$06)
5202: 28 11        jr   z,$5215
5204: dd cb 06 b6  res  6,(ix+$06)
5208: dd cb 1e 7e  bit  7,(ix+$1e)
520c: 3e 05        ld   a,$05
520e: 28 02        jr   z,$5212
5210: 3e 85        ld   a,$85
5212: dd 77 07     ld   (ix+$07),a
5215: dd 36 12 00  ld   (ix+$12),$00
5219: dd 7e 11     ld   a,(ix+$11)
521c: e6 0e        and  $0E
521e: 0f           rrca
521f: 5f           ld   e,a
5220: 16 00        ld   d,$00
5222: 21 94 52     ld   hl,$5294
5225: 19           add  hl,de
5226: 46           ld   b,(hl)
5227: dd 70 0c     ld   (ix+$0c),b
522a: 47           ld   b,a
522b: 04           inc  b
522c: c5           push bc
522d: dd 6e 13     ld   l,(ix+$13)
5230: dd 66 14     ld   h,(ix+$14)
5233: 05           dec  b
5234: 20 02        jr   nz,$5238
5236: 23           inc  hl
5237: 23           inc  hl
5238: dd 7e 10     ld   a,(ix+$10)
523b: e6 02        and  $02
523d: 47           ld   b,a
523e: dd 7e 12     ld   a,(ix+$12)
5241: e6 01        and  $01
5243: b0           or   b
5244: ea 48 52     jp   pe,$5248
5247: 23           inc  hl
5248: 4e           ld   c,(hl)
5249: dd 5e 12     ld   e,(ix+$12)
524c: 16 00        ld   d,$00
524e: 21 8e 52     ld   hl,$528E
5251: 19           add  hl,de
5252: dd 7e 02     ld   a,(ix+$02)
5255: 86           add  a,(hl)
5256: 5a           ld   e,d
5257: 57           ld   d,a
5258: 6b           ld   l,e
5259: dd 66 05     ld   h,(ix+$05)
525c: dd 7e 0f     ld   a,(ix+$0f)
525f: dd 46 12     ld   b,(ix+$12)
5262: 80           add  a,b
5263: dd 46 15     ld   b,(ix+$15)
5266: cf           rst  $08
5267: dd 34 12     inc  (ix+$12)
526a: c1           pop  bc
526b: 10 bf        djnz $522C
526d: dd 34 10     inc  (ix+$10)
5270: dd 7e 10     ld   a,(ix+$10)
5273: fe 0c        cp   $0C
5275: 30 04        jr   nc,$527B
5277: dd 34 11     inc  (ix+$11)
527a: c9           ret
527b: fe 14        cp   $14
527d: d8           ret  c
527e: 3e 95        ld   a,$95
5280: cd a3 07     call $07A3
5283: c3 e1 2d     jp   $2DE1
5286: 04           inc  b
5287: 05           dec  b
5288: 06 07        ld   b,$07
528a: 2f           cpl
528b: 9f           sbc  a,a
528c: b4           or   h
528d: b5           or   l
528e: 00           nop
528f: f8           ret  m
5290: f0           ret  p
5291: e8           ret  pe
5292: e0           ret  po
5293: d8           ret  c
5294: 00           nop
5295: 04           inc  b
5296: 0c           inc  c
5297: 14           inc  d
5298: 1c           inc  e
5299: 24           inc  h
529a: f0           ret  p
529b: 05           dec  b
529c: f8           ret  m
529d: 15           dec  d
529e: f0           ret  p
529f: fd           db   $fd
52a0: fc 04 21     call m,$2104
52a3: 39           add  hl,sp
52a4: c2 cb 4e     jp   nz,$4ECB
52a7: c2 e1 2d     jp   nz,$2DE1
52aa: cb ce        set  1,(hl)
52ac: cd b6 2e     call $2EB6
52af: 00           nop
52b0: 00           nop
52b1: 00           nop
52b2: ce 00        adc  a,$00
52b4: 00           nop
52b5: 80           add  a,b
52b6: 01 00 00     ld   bc,$0000
52b9: 00           nop
52ba: 04           inc  b
52bb: 0e 00        ld   c,$00
52bd: 0a           ld   a,(bc)
52be: 3a cf c3     ld   a,($C3CF)
52c1: c6 f0        add  a,$F0
52c3: dd 77 02     ld   (ix+$02),a
52c6: 3a d2 c3     ld   a,($C3D2)
52c9: c6 fc        add  a,$FC
52cb: dd 77 05     ld   (ix+$05),a
52ce: 3e 15        ld   a,$15
52d0: c3 a3 07     jp   $07A3
52d3: dd cb 06 76  bit  6,(ix+$06)
52d7: 21 42 c0     ld   hl,$C042
52da: 28 1a        jr   z,$52F6
52dc: dd cb 06 b6  res  6,(ix+$06)
52e0: dd cb 07 7e  bit  7,(ix+$07)
52e4: dd 36 07 00  ld   (ix+$07),$00
52e8: 28 0c        jr   z,$52F6
52ea: cb ce        set  1,(hl)
52ec: dd 7e 02     ld   a,(ix+$02)
52ef: c6 f8        add  a,$F8
52f1: 32 34 c2     ld   ($C234),a
52f4: 18 02        jr   $52F8
52f6: cb 8e        res  1,(hl)
52f8: dd 7e 11     ld   a,(ix+$11)
52fb: e6 0c        and  $0C
52fd: 0f           rrca
52fe: 0f           rrca
52ff: 5f           ld   e,a
5300: 16 00        ld   d,$00
5302: 21 57 53     ld   hl,$5357
5305: 19           add  hl,de
5306: 7e           ld   a,(hl)
5307: dd 77 0d     ld   (ix+$0d),a
530a: cb 23        sla  e
530c: cb 23        sla  e
530e: 21 5b 53     ld   hl,$535B
5311: 19           add  hl,de
5312: dd 7e 10     ld   a,(ix+$10)
5315: e6 02        and  $02
5317: 28 02        jr   z,$531B
5319: 23           inc  hl
531a: 23           inc  hl
531b: 5e           ld   e,(hl)
531c: 23           inc  hl
531d: 56           ld   d,(hl)
531e: cd 7b 03     call $037B
5321: dd 34 10     inc  (ix+$10)
5324: dd 7e 10     ld   a,(ix+$10)
5327: fe 10        cp   $10
5329: 30 0a        jr   nc,$5335
532b: dd 7e 12     ld   a,(ix+$12)
532e: b7           or   a
532f: 20 04        jr   nz,$5335
5331: dd 34 11     inc  (ix+$11)
5334: c9           ret
5335: dd 7e 12     ld   a,(ix+$12)
5338: fe 18        cp   $18
533a: 30 04        jr   nc,$5340
533c: dd 34 12     inc  (ix+$12)
533f: c9           ret
5340: 21 42 c0     ld   hl,$C042
5343: cb 4e        bit  1,(hl)
5345: 21 39 c2     ld   hl,$C239
5348: 28 03        jr   z,$534D
534a: cb c6        set  0,(hl)
534c: c9           ret
534d: 36 00        ld   (hl),$00
534f: 3e 95        ld   a,$95
5351: cd a3 07     call $07A3
5354: c3 e1 2d     jp   $2DE1
5357: 02           ld   (bc),a
5358: 0a           ld   a,(bc)
5359: 0c           inc  c
535a: 1a           ld   a,(de)
535b: 6b           ld   l,e
535c: 53           ld   d,e
535d: 7d           ld   a,l
535e: 53           ld   d,e
535f: 8f           adc  a,a
5360: 53           ld   d,e
5361: a2           and  d
5362: 53           ld   d,e
5363: b5           or   l
5364: 53           ld   d,e
5365: c9           ret
5366: 53           ld   d,e
5367: dd           db   $dd
5368: 53           ld   d,e
5369: f2 53 00     jp   p,$0053
536c: 00           nop
536d: 01 91 fc     ld   bc,$FC91
5370: fc 01 92     call m,$9201
5373: f8           ret  m
5374: f8           ret  m
5375: 01 91 f4     ld   bc,$F491
5378: 00           nop
5379: 02           ld   (bc),a
537a: 8d           adc  a,l
537b: 8f           adc  a,a
537c: 83           add  a,e
537d: 00           nop
537e: 00           nop
537f: 01 92 fc     ld   bc,$FC92
5382: fc 01 91     call m,$9101
5385: f8           ret  m
5386: f8           ret  m
5387: 01 92 f4     ld   bc,$F492
538a: 00           nop
538b: 02           ld   (bc),a
538c: 8e           adc  a,(hl)
538d: 90           sub  b
538e: 83           add  a,e
538f: 00           nop
5390: 00           nop
5391: 01 91 fc     ld   bc,$FC91
5394: fc 01 92     call m,$9201
5397: f8           ret  m
5398: f8           ret  m
5399: 01 91 f4     ld   bc,$F491
539c: 08           ex   af,af'
539d: 03           inc  bc
539e: 8d           adc  a,l
539f: 8f           adc  a,a
53a0: 90           sub  b
53a1: 82           add  a,d
53a2: 00           nop
53a3: 00           nop
53a4: 01 92 fc     ld   bc,$FC92
53a7: fc 01 91     call m,$9101
53aa: f8           ret  m
53ab: f8           ret  m
53ac: 01 92 f4     ld   bc,$F492
53af: 08           ex   af,af'
53b0: 03           inc  bc
53b1: 8e           adc  a,(hl)
53b2: 90           sub  b
53b3: 8f           adc  a,a
53b4: 82           add  a,d
53b5: 00           nop
53b6: 00           nop
53b7: 01 91 fc     ld   bc,$FC91
53ba: fc 01 92     call m,$9201
53bd: f8           ret  m
53be: f8           ret  m
53bf: 01 91 f4     ld   bc,$F491
53c2: 10 04        djnz $53C8
53c4: 8d           adc  a,l
53c5: 8f           adc  a,a
53c6: 90           sub  b
53c7: 8f           adc  a,a
53c8: 81           add  a,c
53c9: 00           nop
53ca: 00           nop
53cb: 01 92 fc     ld   bc,$FC92
53ce: fc 01 91     call m,$9101
53d1: f8           ret  m
53d2: f8           ret  m
53d3: 01 92 f4     ld   bc,$F492
53d6: 10 04        djnz $53DC
53d8: 8e           adc  a,(hl)
53d9: 90           sub  b
53da: 8f           adc  a,a
53db: 90           sub  b
53dc: 81           add  a,c
53dd: 00           nop
53de: 00           nop
53df: 01 91 fc     ld   bc,$FC91
53e2: fc 01 92     call m,$9201
53e5: f8           ret  m
53e6: f8           ret  m
53e7: 01 91 f4     ld   bc,$F491
53ea: 18 05        jr   $53F1
53ec: 8d           adc  a,l
53ed: 8f           adc  a,a
53ee: 90           sub  b
53ef: 8f           adc  a,a
53f0: 90           sub  b
53f1: 80           add  a,b
53f2: 00           nop
53f3: 00           nop
53f4: 01 92 fc     ld   bc,$FC92
53f7: fc 01 91     call m,$9101
53fa: f8           ret  m
53fb: f8           ret  m
53fc: 01 92 f4     ld   bc,$F492
53ff: 18 05        jr   $5406
5401: 8e           adc  a,(hl)
5402: 90           sub  b
5403: 8f           adc  a,a
5404: 90           sub  b
5405: 8f           adc  a,a
5406: 80           add  a,b
5407: cd b6 2e     call $2EB6
540a: 98           sbc  a,b
540b: 00           nop
540c: 00           nop
540d: c0           ret  nz
540e: 00           nop
540f: 00           nop
5410: 80           add  a,b
5411: 00           nop
5412: 00           nop
5413: 00           nop
5414: 00           nop
5415: 06 06        ld   b,$06
5417: 04           inc  b
5418: 06 21        ld   b,$21
541a: 00           nop
541b: 9a           sbc  a,d
541c: dd 75 12     ld   (ix+$12),l
541f: dd 74 13     ld   (ix+$13),h
5422: dd 7e 1e     ld   a,(ix+$1e)
5425: dd 77 15     ld   (ix+$15),a
5428: dd 7e 0f     ld   a,(ix+$0f)
542b: dd 77 11     ld   (ix+$11),a
542e: c6 03        add  a,$03
5430: dd 77 16     ld   (ix+$16),a
5433: c6 05        add  a,$05
5435: dd 77 0f     ld   (ix+$0f),a
5438: c9           ret
5439: 21 42 c0     ld   hl,$C042
543c: cb 5e        bit  3,(hl)
543e: 28 06        jr   z,$5446
5440: cd bf 5d     call $5DBF
5443: c3 db 2d     jp   $2DDB
5446: dd e5        push ix
5448: 11 11 00     ld   de,$0011
544b: dd 19        add  ix,de
544d: cd bf 5d     call $5DBF
5450: dd e1        pop  ix
5452: dd 7e 13     ld   a,(ix+$13)
5455: c6 08        add  a,$08
5457: fe f8        cp   $F8
5459: d2 24 56     jp   nc,$5624
545c: dd cb 06 76  bit  6,(ix+$06)
5460: 28 27        jr   z,$5489
5462: dd cb 06 b6  res  6,(ix+$06)
5466: dd 7e 07     ld   a,(ix+$07)
5469: dd 36 07 00  ld   (ix+$07),$00
546d: b7           or   a
546e: 28 19        jr   z,$5489
5470: dd 36 00 9c  ld   (ix+$00),$9C
5474: 3e 0f        ld   a,$0F
5476: cd a3 07     call $07A3
5479: 11 20 00     ld   de,$0020
547c: cd d4 02     call $02D4
547f: 21 42 c0     ld   hl,$C042
5482: cb 4e        bit  1,(hl)
5484: c2 2a 56     jp   nz,$562A
5487: cb ce        set  1,(hl)
5489: dd 7e 13     ld   a,(ix+$13)
548c: fe 84        cp   $84
548e: 30 34        jr   nc,$54C4
5490: 21 42 c0     ld   hl,$C042
5493: cb 4e        bit  1,(hl)
5495: dd 7e 10     ld   a,(ix+$10)
5498: 28 09        jr   z,$54A3
549a: b7           or   a
549b: 28 27        jr   z,$54C4
549d: c6 02        add  a,$02
549f: 38 23        jr   c,$54C4
54a1: 18 06        jr   $54A9
54a3: d6 02        sub  $02
54a5: fe c1        cp   $C1
54a7: 38 05        jr   c,$54AE
54a9: dd 77 10     ld   (ix+$10),a
54ac: 18 16        jr   $54C4
54ae: cb 56        bit  2,(hl)
54b0: 20 12        jr   nz,$54C4
54b2: dd 36 00 ec  ld   (ix+$00),$EC
54b6: dd 7e 17     ld   a,(ix+$17)
54b9: dd 34 17     inc  (ix+$17)
54bc: fe 10        cp   $10
54be: 38 04        jr   c,$54C4
54c0: cb d6        set  2,(hl)
54c2: cb fe        set  7,(hl)
54c4: dd 6e 12     ld   l,(ix+$12)
54c7: dd 66 13     ld   h,(ix+$13)
54ca: 11 00 fc     ld   de,$FC00
54cd: 19           add  hl,de
54ce: dd 75 01     ld   (ix+$01),l
54d1: dd 74 02     ld   (ix+$02),h
54d4: dd 6e 14     ld   l,(ix+$14)
54d7: dd 66 15     ld   h,(ix+$15)
54da: 11 00 f4     ld   de,$F400
54dd: 19           add  hl,de
54de: dd 56 10     ld   d,(ix+$10)
54e1: cb 2a        sra  d
54e3: 1e 00        ld   e,$00
54e5: cb 1b        rr   e
54e7: 19           add  hl,de
54e8: dd 75 04     ld   (ix+$04),l
54eb: dd 74 05     ld   (ix+$05),h
54ee: cd e1 02     call $02E1
54f1: cd 3e 56     call $563E
54f4: 3c           inc  a
54f5: f5           push af
54f6: 47           ld   b,a
54f7: c5           push bc
54f8: cd 4a 56     call $564A
54fb: dd 6e 14     ld   l,(ix+$14)
54fe: dd 66 15     ld   h,(ix+$15)
5501: 19           add  hl,de
5502: dd 5e 12     ld   e,(ix+$12)
5505: dd 56 13     ld   d,(ix+$13)
5508: 78           ld   a,b
5509: b7           or   a
550a: 0e 95        ld   c,$95
550c: 20 02        jr   nz,$5510
550e: 0e 94        ld   c,$94
5510: dd 7e 16     ld   a,(ix+$16)
5513: 80           add  a,b
5514: 06 c0        ld   b,$C0
5516: cf           rst  $08
5517: c1           pop  bc
5518: 10 dd        djnz $54F7
551a: dd 7e 10     ld   a,(ix+$10)
551d: e6 0f        and  $0F
551f: d1           pop  de
5520: 20 07        jr   nz,$5529
5522: dd 7e 16     ld   a,(ix+$16)
5525: 82           add  a,d
5526: cd 32 04     call $0432
5529: 21 42 c0     ld   hl,$C042
552c: cb 7e        bit  7,(hl)
552e: c8           ret  z
552f: cb 76        bit  6,(hl)
5531: fd 2a 43 c0  ld   iy,($C043)
5535: 20 27        jr   nz,$555E
5537: cd 6b 5d     call $5D6B
553a: da 15 56     jp   c,$5615
553d: cd b6 2e     call $2EB6
5540: 00           nop
5541: 00           nop
5542: 00           nop
5543: 00           nop
5544: 00           nop
5545: 00           nop
5546: 80           add  a,b
5547: 05           dec  b
5548: 00           nop
5549: 00           nop
554a: 00           nop
554b: 04           inc  b
554c: 00           nop
554d: 02           ld   (bc),a
554e: 02           ld   (bc),a
554f: dd e5        push ix
5551: e1           pop  hl
5552: fd 75 18     ld   (iy+$18),l
5555: fd 74 19     ld   (iy+$19),h
5558: 21 42 c0     ld   hl,$C042
555b: cb f6        set  6,(hl)
555d: c9           ret
555e: fd 6e 18     ld   l,(iy+$18)
5561: fd 66 19     ld   h,(iy+$19)
5564: e5           push hl
5565: dd e1        pop  ix
5567: fd 6e 01     ld   l,(iy+$01)
556a: fd 66 02     ld   h,(iy+$02)
556d: 11 00 fc     ld   de,$FC00
5570: 19           add  hl,de
5571: dd 75 01     ld   (ix+$01),l
5574: dd 74 02     ld   (ix+$02),h
5577: fd 6e 04     ld   l,(iy+$04)
557a: fd 66 05     ld   h,(iy+$05)
557d: 11 80 fc     ld   de,$FC80
5580: 19           add  hl,de
5581: dd 75 04     ld   (ix+$04),l
5584: dd 74 05     ld   (ix+$05),h
5587: 21 42 c0     ld   hl,$C042
558a: cb 6e        bit  5,(hl)
558c: dd 7e 10     ld   a,(ix+$10)
558f: 20 0a        jr   nz,$559B
5591: d6 04        sub  $04
5593: fe e1        cp   $E1
5595: 30 09        jr   nc,$55A0
5597: cb ee        set  5,(hl)
5599: 18 08        jr   $55A3
559b: c6 04        add  a,$04
559d: da 09 56     jp   c,$5609
55a0: dd 77 10     ld   (ix+$10),a
55a3: dd cb 06 76  bit  6,(ix+$06)
55a7: 28 10        jr   z,$55B9
55a9: dd 7e 07     ld   a,(ix+$07)
55ac: b7           or   a
55ad: 20 0a        jr   nz,$55B9
55af: dd 36 07 01  ld   (ix+$07),$01
55b3: cd 5a 56     call $565A
55b6: cd 33 2d     call $2D33
55b9: dd 7e 10     ld   a,(ix+$10)
55bc: ed 44        neg
55be: cb 3f        srl  a
55c0: c6 02        add  a,$02
55c2: dd 77 0c     ld   (ix+$0c),a
55c5: cd 5a 56     call $565A
55c8: dd 6e 04     ld   l,(ix+$04)
55cb: dd 66 05     ld   h,(ix+$05)
55ce: 0e 96        ld   c,$96
55d0: 06 c0        ld   b,$C0
55d2: fd 7e 11     ld   a,(iy+$11)
55d5: c6 02        add  a,$02
55d7: cf           rst  $08
55d8: cd 3e 56     call $563E
55db: f5           push af
55dc: 47           ld   b,a
55dd: c5           push bc
55de: cd 4a 56     call $564A
55e1: dd 6e 01     ld   l,(ix+$01)
55e4: dd 66 02     ld   h,(ix+$02)
55e7: 19           add  hl,de
55e8: eb           ex   de,hl
55e9: dd 6e 04     ld   l,(ix+$04)
55ec: dd 66 05     ld   h,(ix+$05)
55ef: 0e 97        ld   c,$97
55f1: fd 7e 11     ld   a,(iy+$11)
55f4: 80           add  a,b
55f5: 06 c0        ld   b,$C0
55f7: cf           rst  $08
55f8: c1           pop  bc
55f9: 10 e2        djnz $55DD
55fb: dd 7e 10     ld   a,(ix+$10)
55fe: e6 0f        and  $0F
5600: d1           pop  de
5601: c0           ret  nz
5602: fd 7e 11     ld   a,(iy+$11)
5605: 82           add  a,d
5606: c3 32 04     jp   $0432
5609: fd 6e 11     ld   l,(iy+$11)
560c: 3e 03        ld   a,$03
560e: cd e1 03     call $03E1
5611: dd 36 06 00  ld   (ix+$06),$00
5615: 21 42 c0     ld   hl,$C042
5618: 7e           ld   a,(hl)
5619: e6 0f        and  $0F
561b: 77           ld   (hl),a
561c: cb 4e        bit  1,(hl)
561e: c0           ret  nz
561f: fd 36 00 98  ld   (iy+$00),$98
5623: c9           ret
5624: cd 30 56     call $5630
5627: c3 e9 2d     jp   $2DE9
562a: cb de        set  3,(hl)
562c: dd 36 1e 00  ld   (ix+$1e),$00
5630: dd 7e 0f     ld   a,(ix+$0f)
5633: d6 08        sub  $08
5635: dd 77 0f     ld   (ix+$0f),a
5638: 6f           ld   l,a
5639: 3e 0c        ld   a,$0C
563b: c3 e1 03     jp   $03E1
563e: dd 7e 10     ld   a,(ix+$10)
5641: 0f           rrca
5642: 0f           rrca
5643: 0f           rrca
5644: 0f           rrca
5645: ed 44        neg
5647: e6 0f        and  $0F
5649: c9           ret
564a: 05           dec  b
564b: 78           ld   a,b
564c: 87           add  a,a
564d: 87           add  a,a
564e: 87           add  a,a
564f: 87           add  a,a
5650: ed 44        neg
5652: 57           ld   d,a
5653: cb 2a        sra  d
5655: 1e 00        ld   e,$00
5657: cb 1b        rr   e
5659: c9           ret
565a: dd 66 10     ld   h,(ix+$10)
565d: cb 2c        sra  h
565f: 2e 00        ld   l,$00
5661: cb 1d        rr   l
5663: dd 5e 01     ld   e,(ix+$01)
5666: dd 56 02     ld   d,(ix+$02)
5669: 19           add  hl,de
566a: eb           ex   de,hl
566b: c9           ret
566c: 3e 80        ld   a,$80
566e: 32 31 c2     ld   ($C231),a
5671: 21 d3 c2     ld   hl,$C2D3
5674: 11 20 00     ld   de,$0020
5677: 06 08        ld   b,$08
5679: 7e           ld   a,(hl)
567a: b7           or   a
567b: c0           ret  nz
567c: 19           add  hl,de
567d: 10 fa        djnz $5679
567f: 3c           inc  a
5680: 32 42 c0     ld   ($C042),a
5683: cd 8d 08     call $088D
5686: cd b4 2f     call $2FB4
5689: 21 cf c2     ld   hl,$C2CF
568c: af           xor  a
568d: 36 94        ld   (hl),$94
568f: 23           inc  hl
5690: 77           ld   (hl),a
5691: 23           inc  hl
5692: 77           ld   (hl),a
5693: 23           inc  hl
5694: 36 24        ld   (hl),$24
5696: 23           inc  hl
5697: 36 80        ld   (hl),$80
5699: 23           inc  hl
569a: 36 00        ld   (hl),$00
569c: 23           inc  hl
569d: 36 18        ld   (hl),$18
569f: 23           inc  hl
56a0: 11 9b 5e     ld   de,$5E9B
56a3: 73           ld   (hl),e
56a4: 23           inc  hl
56a5: 72           ld   (hl),d
56a6: 23           inc  hl
56a7: 36 06        ld   (hl),$06
56a9: 23           inc  hl
56aa: 36 06        ld   (hl),$06
56ac: 23           inc  hl
56ad: 36 06        ld   (hl),$06
56af: 23           inc  hl
56b0: 36 18        ld   (hl),$18
56b2: 23           inc  hl
56b3: 23           inc  hl
56b4: 23           inc  hl
56b5: 23           inc  hl
56b6: 23           inc  hl
56b7: 36 00        ld   (hl),$00
56b9: 23           inc  hl
56ba: 36 00        ld   (hl),$00
56bc: 21 ed c2     ld   hl,$C2ED
56bf: 06 06        ld   b,$06
56c1: 36 fc        ld   (hl),$FC
56c3: 23           inc  hl
56c4: 23           inc  hl
56c5: 23           inc  hl
56c6: 77           ld   (hl),a
56c7: 23           inc  hl
56c8: 23           inc  hl
56c9: 23           inc  hl
56ca: 36 80        ld   (hl),$80
56cc: 23           inc  hl
56cd: 36 00        ld   (hl),$00
56cf: 23           inc  hl
56d0: 77           ld   (hl),a
56d1: 23           inc  hl
56d2: 11 7b 61     ld   de,$617B
56d5: 73           ld   (hl),e
56d6: 23           inc  hl
56d7: 72           ld   (hl),d
56d8: 23           inc  hl
56d9: 36 06        ld   (hl),$06
56db: 23           inc  hl
56dc: 36 06        ld   (hl),$06
56de: 23           inc  hl
56df: 36 06        ld   (hl),$06
56e1: 23           inc  hl
56e2: 36 06        ld   (hl),$06
56e4: 23           inc  hl
56e5: 23           inc  hl
56e6: 77           ld   (hl),a
56e7: 11 10 00     ld   de,$0010
56ea: 19           add  hl,de
56eb: 10 d4        djnz $56C1
56ed: 32 de c2     ld   ($C2DE),a
56f0: 3e f8        ld   a,$F8
56f2: 32 6d c3     ld   ($C36D),a
56f5: c3 44 59     jp   $5944
56f8: 21 42 c0     ld   hl,$C042
56fb: 7e           ld   a,(hl)
56fc: b7           or   a
56fd: ca 6c 56     jp   z,$566C
5700: ed 5b e0 c2  ld   de,($C2E0)
5704: 13           inc  de
5705: ed 53 e0 c2  ld   ($C2E0),de
5709: dd 21 cd c2  ld   ix,$C2CD
570d: 11 20 00     ld   de,$0020
5710: 06 07        ld   b,$07
5712: dd cb 06 76  bit  6,(ix+$06)
5716: 28 28        jr   z,$5740
5718: dd cb 06 b6  res  6,(ix+$06)
571c: dd 7e 07     ld   a,(ix+$07)
571f: cb 7f        bit  7,a
5721: 28 0b        jr   z,$572E
5723: dd 7e 02     ld   a,(ix+$02)
5726: d6 04        sub  $04
5728: 32 34 c2     ld   ($C234),a
572b: dd 7e 07     ld   a,(ix+$07)
572e: dd 36 07 00  ld   (ix+$07),$00
5732: e6 7f        and  $7F
5734: 28 0a        jr   z,$5740
5736: dd cb 06 c6  set  0,(ix+$06)
573a: dd 86 10     add  a,(ix+$10)
573d: dd 77 10     ld   (ix+$10),a
5740: dd 19        add  ix,de
5742: 10 ce        djnz $5712
5744: 3a 7d c3     ld   a,($C37D)
5747: 4f           ld   c,a
5748: 3a 9d c3     ld   a,($C39D)
574b: 81           add  a,c
574c: 28 4c        jr   z,$579A
574e: 4f           ld   c,a
574f: af           xor  a
5750: 32 7d c3     ld   ($C37D),a
5753: 32 9d c3     ld   ($C39D),a
5756: 3a 36 c2     ld   a,($C236)
5759: 91           sub  c
575a: 30 38        jr   nc,$5794
575c: 3e 3f        ld   a,$3F
575e: 32 31 c2     ld   ($C231),a
5761: 36 07        ld   (hl),$07
5763: 3e 08        ld   a,$08
5765: 32 d5 c2     ld   ($C2D5),a
5768: 11 3b 60     ld   de,$603B
576b: ed 53 d6 c2  ld   ($C2D6),de
576f: 3e fe        ld   a,$FE
5771: cd a3 07     call $07A3
5774: 11 00 30     ld   de,$3000
5777: cd d4 02     call $02D4
577a: 21 f3 c2     ld   hl,$C2F3
577d: 06 06        ld   b,$06
577f: 11 18 00     ld   de,$0018
5782: af           xor  a
5783: 77           ld   (hl),a
5784: 19           add  hl,de
5785: 36 00        ld   (hl),$00
5787: 23           inc  hl
5788: 23           inc  hl
5789: 23           inc  hl
578a: 23           inc  hl
578b: 23           inc  hl
578c: 23           inc  hl
578d: 23           inc  hl
578e: 23           inc  hl
578f: 10 f2        djnz $5783
5791: 32 43 c0     ld   ($C043),a
5794: cd a8 08     call $08A8
5797: 21 42 c0     ld   hl,$C042
579a: 7e           ld   a,(hl)
579b: fe 01        cp   $01
579d: c2 4a 58     jp   nz,$584A
57a0: 34           inc  (hl)
57a1: 23           inc  hl
57a2: 36 01        ld   (hl),$01
57a4: 3e 1e        ld   a,$1E
57a6: cd a3 07     call $07A3
57a9: dd 21 8d c3  ld   ix,$C38D
57ad: cd e2 5c     call $5CE2
57b0: 4f           ld   c,a
57b1: fe 0f        cp   $0F
57b3: 30 07        jr   nc,$57BC
57b5: ed 5f        ld   a,r
57b7: f6 10        or   $10
57b9: e6 1f        and  $1F
57bb: 4f           ld   c,a
57bc: 3a 44 c0     ld   a,($C044)
57bf: b9           cp   c
57c0: 20 01        jr   nz,$57C3
57c2: 0c           inc  c
57c3: 79           ld   a,c
57c4: fe 13        cp   $13
57c6: 3a cf c2     ld   a,($C2CF)
57c9: 30 0a        jr   nc,$57D5
57cb: fe 70        cp   $70
57cd: 3e 08        ld   a,$08
57cf: 38 0c        jr   c,$57DD
57d1: 3e 18        ld   a,$18
57d3: 18 08        jr   $57DD
57d5: fe 4c        cp   $4C
57d7: 3e 18        ld   a,$18
57d9: 30 02        jr   nc,$57DD
57db: 3e 08        ld   a,$08
57dd: 32 d5 c2     ld   ($C2D5),a
57e0: 79           ld   a,c
57e1: 32 44 c0     ld   ($C044),a
57e4: 3a e1 c2     ld   a,($C2E1)
57e7: e6 f0        and  $F0
57e9: 79           ld   a,c
57ea: 28 0b        jr   z,$57F7
57ec: d6 13        sub  $13
57ee: fe 03        cp   $03
57f0: 79           ld   a,c
57f1: 30 26        jr   nc,$5819
57f3: 79           ld   a,c
57f4: c3 04 58     jp   $5804
57f7: fe 14        cp   $14
57f9: 20 1e        jr   nz,$5819
57fb: 3a ca c0     ld   a,($C0CA)
57fe: e6 03        and  $03
5800: 3e 14        ld   a,$14
5802: 20 15        jr   nz,$5819
5804: 01 3b 60     ld   bc,$603B
5807: 21 ca 5a     ld   hl,$5ACA
580a: dd 21 6d c3  ld   ix,$C36D
580e: cd 6a 5c     call $5C6A
5811: 3e 12        ld   a,$12
5813: cd a3 07     call $07A3
5816: 3a 44 c0     ld   a,($C044)
5819: d6 0f        sub  $0F
581b: 30 01        jr   nc,$581E
581d: af           xor  a
581e: fe 09        cp   $09
5820: 38 02        jr   c,$5824
5822: 3e 09        ld   a,$09
5824: 5f           ld   e,a
5825: 07           rlca
5826: 07           rlca
5827: 83           add  a,e
5828: 5f           ld   e,a
5829: 16 00        ld   d,$00
582b: 21 98 5a     ld   hl,$5A98
582e: 19           add  hl,de
582f: dd 21 ed c2  ld   ix,$C2ED
5833: 06 05        ld   b,$05
5835: 11 20 00     ld   de,$0020
5838: dd cb 06 7e  bit  7,(ix+$06)
583c: 28 05        jr   z,$5843
583e: 7e           ld   a,(hl)
583f: dd 77 12     ld   (ix+$12),a
5842: 23           inc  hl
5843: dd 19        add  ix,de
5845: 10 f1        djnz $5838
5847: c3 44 59     jp   $5944
584a: fe 07        cp   $07
584c: d2 d7 58     jp   nc,$58D7
584f: 23           inc  hl
5850: dd 21 cd c2  ld   ix,$C2CD
5854: 35           dec  (hl)
5855: c2 44 59     jp   nz,$5944
5858: 2b           dec  hl
5859: 34           inc  (hl)
585a: fe 06        cp   $06
585c: 38 02        jr   c,$5860
585e: 36 02        ld   (hl),$02
5860: 3d           dec  a
5861: e6 07        and  $07
5863: 0f           rrca
5864: 0f           rrca
5865: 0f           rrca
5866: 5f           ld   e,a
5867: 16 00        ld   d,$00
5869: dd 19        add  ix,de
586b: 7e           ld   a,(hl)
586c: 23           inc  hl
586d: 36 01        ld   (hl),$01
586f: fe 02        cp   $02
5871: 28 2f        jr   z,$58A2
5873: dd cb 06 7e  bit  7,(ix+$06)
5877: ca 44 59     jp   z,$5944
587a: dd 7e 10     ld   a,(ix+$10)
587d: fe 14        cp   $14
587f: 38 21        jr   c,$58A2
5881: dd 36 06 20  ld   (ix+$06),$20
5885: 11 fb 60     ld   de,$60FB
5888: dd 73 09     ld   (ix+$09),e
588b: dd 72 0a     ld   (ix+$0a),d
588e: dd 36 08 08  ld   (ix+$08),$08
5892: 3a de c2     ld   a,($C2DE)
5895: 3c           inc  a
5896: 32 de c2     ld   ($C2DE),a
5899: 11 50 01     ld   de,$0150
589c: cd d4 02     call $02D4
589f: c3 44 59     jp   $5944
58a2: dd 7e 12     ld   a,(ix+$12)
58a5: dd 4e 08     ld   c,(ix+$08)
58a8: b9           cp   c
58a9: 28 08        jr   z,$58B3
58ab: 36 03        ld   (hl),$03
58ad: cd 44 5d     call $5D44
58b0: dd 77 08     ld   (ix+$08),a
58b3: dd 21 ed c2  ld   ix,$C2ED
58b7: 06 05        ld   b,$05
58b9: 11 20 00     ld   de,$0020
58bc: dd cb 06 7e  bit  7,(ix+$06)
58c0: 28 09        jr   z,$58CB
58c2: dd 7e 08     ld   a,(ix+$08)
58c5: dd be 12     cp   (ix+$12)
58c8: c2 44 59     jp   nz,$5944
58cb: dd 19        add  ix,de
58cd: 10 ed        djnz $58BC
58cf: 3e 01        ld   a,$01
58d1: 32 42 c0     ld   ($C042),a
58d4: c3 44 59     jp   $5944
58d7: 20 1e        jr   nz,$58F7
58d9: dd 21 ed c2  ld   ix,$C2ED
58dd: 06 05        ld   b,$05
58df: 11 20 00     ld   de,$0020
58e2: c5           push bc
58e3: d5           push de
58e4: cd 90 4f     call $4F90
58e7: d1           pop  de
58e8: c1           pop  bc
58e9: dd 19        add  ix,de
58eb: 10 f5        djnz $58E2
58ed: cd 90 4f     call $4F90
58f0: 30 4a        jr   nc,$593C
58f2: 3e 08        ld   a,$08
58f4: 32 42 c0     ld   ($C042),a
58f7: 3a cf c2     ld   a,($C2CF)
58fa: fe 98        cp   $98
58fc: 38 3e        jr   c,$593C
58fe: 06 08        ld   b,$08
5900: 3a dc c2     ld   a,($C2DC)
5903: d9           exx
5904: cd 32 04     call $0432
5907: d9           exx
5908: 3c           inc  a
5909: 10 f8        djnz $5903
590b: 3e 09        ld   a,$09
590d: 32 1d c2     ld   ($C21D),a
5910: af           xor  a
5911: 32 d3 c2     ld   ($C2D3),a
5914: 32 43 c2     ld   ($C243),a
5917: 32 55 c2     ld   ($C255),a
591a: 32 38 c2     ld   ($C238),a
591d: 3c           inc  a
591e: 32 20 c2     ld   ($C220),a
5921: 3a 4c c2     ld   a,($C24C)
5924: c6 0f        add  a,$0F
5926: cd 32 04     call $0432
5929: 21 21 c2     ld   hl,$C221
592c: 34           inc  (hl)
592d: 7e           ld   a,(hl)
592e: e6 03        and  $03
5930: 20 02        jr   nz,$5934
5932: 36 03        ld   (hl),$03
5934: cb fe        set  7,(hl)
5936: 3a 41 c0     ld   a,($C041)
5939: c3 8a 04     jp   $048A
593c: 3a ca c0     ld   a,($C0CA)
593f: 07           rlca
5940: 07           rlca
5941: c3 2c 5a     jp   $5A2C
5944: 3a ca c0     ld   a,($C0CA)
5947: cd 2c 5a     call $5A2C
594a: dd cb 06 46  bit  0,(ix+$06)
594e: 28 09        jr   z,$5959
5950: dd cb 06 86  res  0,(ix+$06)
5954: 3e 19        ld   a,$19
5956: cd a3 07     call $07A3
5959: 3a e1 c2     ld   a,($C2E1)
595c: 0e 0f        ld   c,$0F
595e: e6 f0        and  $F0
5960: 20 0b        jr   nz,$596D
5962: 3a de c2     ld   a,($C2DE)
5965: 0e 7f        ld   c,$7F
5967: e6 fe        and  $FE
5969: 28 02        jr   z,$596D
596b: 0e 3f        ld   c,$3F
596d: 3a ca c0     ld   a,($C0CA)
5970: a1           and  c
5971: 20 1b        jr   nz,$598E
5973: 21 e2 c2     ld   hl,$C2E2
5976: 34           inc  (hl)
5977: cb 46        bit  0,(hl)
5979: 21 d4 5a     ld   hl,$5AD4
597c: 28 03        jr   z,$5981
597e: 21 de 5a     ld   hl,$5ADE
5981: 3e 18        ld   a,$18
5983: 01 3b 60     ld   bc,$603B
5986: cd 6a 5c     call $5C6A
5989: 3e 12        ld   a,$12
598b: cd a3 07     call $07A3
598e: dd 21 ed c2  ld   ix,$C2ED
5992: 11 20 00     ld   de,$0020
5995: 06 05        ld   b,$05
5997: 21 cd c2     ld   hl,$C2CD
599a: dd cb 06 7e  bit  7,(ix+$06)
599e: 20 1c        jr   nz,$59BC
59a0: dd cb 06 6e  bit  5,(ix+$06)
59a4: 28 4d        jr   z,$59F3
59a6: d9           exx
59a7: cd da 5d     call $5DDA
59aa: cd e1 02     call $02E1
59ad: d9           exx
59ae: dd 7e 02     ld   a,(ix+$02)
59b1: fe 98        cp   $98
59b3: 38 3e        jr   c,$59F3
59b5: dd 36 06 00  ld   (ix+$06),$00
59b9: c3 f3 59     jp   $59F3
59bc: 23           inc  hl
59bd: 7e           ld   a,(hl)
59be: dd 77 01     ld   (ix+$01),a
59c1: 23           inc  hl
59c2: 7e           ld   a,(hl)
59c3: dd 77 02     ld   (ix+$02),a
59c6: 23           inc  hl
59c7: 23           inc  hl
59c8: 7e           ld   a,(hl)
59c9: dd 77 04     ld   (ix+$04),a
59cc: 23           inc  hl
59cd: 7e           ld   a,(hl)
59ce: dd 77 05     ld   (ix+$05),a
59d1: dd e5        push ix
59d3: e1           pop  hl
59d4: d9           exx
59d5: cd da 5d     call $5DDA
59d8: cd e1 02     call $02E1
59db: dd cb 06 46  bit  0,(ix+$06)
59df: 28 11        jr   z,$59F2
59e1: dd cb 06 86  res  0,(ix+$06)
59e5: dd 7e 0f     ld   a,(ix+$0f)
59e8: 06 04        ld   b,$04
59ea: cd 71 1d     call $1D71
59ed: 3e 0a        ld   a,$0A
59ef: cd a3 07     call $07A3
59f2: d9           exx
59f3: dd 19        add  ix,de
59f5: 10 a3        djnz $599A
59f7: dd 21 8d c3  ld   ix,$C38D
59fb: dd 36 00 f4  ld   (ix+$00),$F4
59ff: 2a 6e c3     ld   hl,($C36E)
5a02: 11 00 fc     ld   de,$FC00
5a05: 19           add  hl,de
5a06: 22 8e c3     ld   ($C38E),hl
5a09: 2a 71 c3     ld   hl,($C371)
5a0c: 11 00 0c     ld   de,$0C00
5a0f: 19           add  hl,de
5a10: 22 91 c3     ld   ($C391),hl
5a13: cd e1 02     call $02E1
5a16: dd cb 06 46  bit  0,(ix+$06)
5a1a: c8           ret  z
5a1b: dd cb 06 86  res  0,(ix+$06)
5a1f: 06 04        ld   b,$04
5a21: 3a 9c c3     ld   a,($C39C)
5a24: cd 71 1d     call $1D71
5a27: 3e 0a        ld   a,$0A
5a29: c3 a3 07     jp   $07A3
5a2c: dd 21 cd c2  ld   ix,$C2CD
5a30: 08           ex   af,af'
5a31: cd da 5d     call $5DDA
5a34: 08           ex   af,af'
5a35: dd 36 05 14  ld   (ix+$05),$14
5a39: dd 36 00 f0  ld   (ix+$00),$F0
5a3d: e6 08        and  $08
5a3f: 20 0a        jr   nz,$5A4B
5a41: cd e1 02     call $02E1
5a44: dd 36 00 ec  ld   (ix+$00),$EC
5a48: c3 56 5a     jp   $5A56
5a4b: dd 36 00 e8  ld   (ix+$00),$E8
5a4f: cd e1 02     call $02E1
5a52: dd 36 00 e4  ld   (ix+$00),$E4
5a56: dd 36 05 24  ld   (ix+$05),$24
5a5a: 3a dc c2     ld   a,($C2DC)
5a5d: c6 04        add  a,$04
5a5f: 32 dc c2     ld   ($C2DC),a
5a62: cd e1 02     call $02E1
5a65: 3a dc c2     ld   a,($C2DC)
5a68: d6 04        sub  $04
5a6a: 32 dc c2     ld   ($C2DC),a
5a6d: c9           ret
5a6e: dd 7e 02     ld   a,(ix+$02)
5a71: fe 84        cp   $84
5a73: 38 07        jr   c,$5A7C
5a75: dd 36 02 84  ld   (ix+$02),$84
5a79: c3 84 5a     jp   $5A84
5a7c: fe 08        cp   $08
5a7e: 30 04        jr   nc,$5A84
5a80: dd 36 02 08  ld   (ix+$02),$08
5a84: dd 7e 05     ld   a,(ix+$05)
5a87: fe 68        cp   $68
5a89: 38 05        jr   c,$5A90
5a8b: dd 36 05 68  ld   (ix+$05),$68
5a8f: c9           ret
5a90: fe 14        cp   $14
5a92: d0           ret  nc
5a93: dd 36 05 14  ld   (ix+$05),$14
5a97: c9           ret
5a98: 1f           rra
5a99: 19           add  hl,de
5a9a: 19           add  hl,de
5a9b: 19           add  hl,de
5a9c: 1f           rra
5a9d: 00           nop
5a9e: 02           ld   (bc),a
5a9f: 04           inc  b
5aa0: 06 02        ld   b,$02
5aa2: 00           nop
5aa3: 1c           inc  e
5aa4: 1e 00        ld   e,$00
5aa6: 02           ld   (bc),a
5aa7: 00           nop
5aa8: 1e 1c        ld   e,$1C
5aaa: 1a           ld   a,(de)
5aab: 19           add  hl,de
5aac: 1f           rra
5aad: 03           inc  bc
5aae: 1d           dec  e
5aaf: 03           inc  bc
5ab0: 1d           dec  e
5ab1: 01 1d 03     ld   bc,$031D
5ab4: 1d           dec  e
5ab5: 03           inc  bc
5ab6: 1f           rra
5ab7: 19           add  hl,de
5ab8: 1f           rra
5ab9: 19           add  hl,de
5aba: 1f           rra
5abb: 01 1e 1b     ld   bc,$1B1E
5abe: 19           add  hl,de
5abf: 1e 01        ld   e,$01
5ac1: 07           rlca
5ac2: 04           inc  b
5ac3: 01 1f 00     ld   bc,$001F
5ac6: 00           nop
5ac7: 00           nop
5ac8: 00           nop
5ac9: 00           nop
5aca: e0           ret  po
5acb: 00           nop
5acc: 0e fc        ld   c,$FC
5ace: 84           add  a,h
5acf: 09           add  hl,bc
5ad0: 02           ld   (bc),a
5ad1: 02           ld   (bc),a
5ad2: 02           ld   (bc),a
5ad3: 02           ld   (bc),a
5ad4: e2 fc 0e     jp   po,$0EFC
5ad7: 02           ld   (bc),a
5ad8: 84           add  a,h
5ad9: 09           add  hl,bc
5ada: 01 06 01     ld   bc,$0106
5add: 01 e2 fc     ld   bc,$FCE2
5ae0: 0e f0        ld   c,$F0
5ae2: 84           add  a,h
5ae3: 09           add  hl,bc
5ae4: 01 06 01     ld   bc,$0106
5ae7: 01 dd 21     ld   bc,$21DD
5aea: ed           db   $ed
5aeb: c3 11 10     jp   $1011
5aee: 00           nop
5aef: 06 08        ld   b,$08
5af1: dd 7e 06     ld   a,(ix+$06)
5af4: e6 90        and  $90
5af6: fe 80        cp   $80
5af8: d9           exx
5af9: cc 02 5b     call z,$5B02
5afc: d9           exx
5afd: dd 19        add  ix,de
5aff: 10 f0        djnz $5AF1
5b01: c9           ret
5b02: dd 4e 06     ld   c,(ix+$06)
5b05: dd cb 0b 7e  bit  7,(ix+$0b)
5b09: c2 0e 5c     jp   nz,$5C0E
5b0c: cb 69        bit  5,c
5b0e: 28 3f        jr   z,$5B4F
5b10: cb 71        bit  6,c
5b12: 28 0e        jr   z,$5B22
5b14: dd cb 06 b6  res  6,(ix+$06)
5b18: dd 36 07 00  ld   (ix+$07),$00
5b1c: cb 49        bit  1,c
5b1e: 28 06        jr   z,$5B26
5b20: 18 22        jr   $5B44
5b22: cb 49        bit  1,c
5b24: 20 35        jr   nz,$5B5B
5b26: dd 7e 05     ld   a,(ix+$05)
5b29: fe 12        cp   $12
5b2b: 38 04        jr   c,$5B31
5b2d: fe 2a        cp   $2A
5b2f: 38 2a        jr   c,$5B5B
5b31: dd cb 06 ce  set  1,(ix+$06)
5b35: 21 9b 5f     ld   hl,$5F9B
5b38: dd 75 09     ld   (ix+$09),l
5b3b: dd 74 0a     ld   (ix+$0a),h
5b3e: dd 36 08 18  ld   (ix+$08),$18
5b42: 18 17        jr   $5B5B
5b44: 21 fb 60     ld   hl,$60FB
5b47: dd 75 09     ld   (ix+$09),l
5b4a: dd 74 0a     ld   (ix+$0a),h
5b4d: 18 0c        jr   $5B5B
5b4f: cb 71        bit  6,c
5b51: 28 08        jr   z,$5B5B
5b53: 3e 0f        ld   a,$0F
5b55: cd a3 07     call $07A3
5b58: c3 ea 5b     jp   $5BEA
5b5b: dd 7e 02     ld   a,(ix+$02)
5b5e: fe a8        cp   $A8
5b60: d2 3d 5c     jp   nc,$5C3D
5b63: dd 7e 05     ld   a,(ix+$05)
5b66: fe 7c        cp   $7C
5b68: d2 3d 5c     jp   nc,$5C3D
5b6b: fe 0d        cp   $0D
5b6d: 30 10        jr   nc,$5B7F
5b6f: dd cb 06 f6  set  6,(ix+$06)
5b73: dd cb 0b f6  set  6,(ix+$0b)
5b77: 3e 1d        ld   a,$1D
5b79: cd a3 07     call $07A3
5b7c: c3 ea 5b     jp   $5BEA
5b7f: c5           push bc
5b80: cd da 5d     call $5DDA
5b83: c1           pop  bc
5b84: cb 51        bit  2,c
5b86: 28 2e        jr   z,$5BB6
5b88: dd 7e 03     ld   a,(ix+$03)
5b8b: fe c0        cp   $C0
5b8d: 3a ca c0     ld   a,($C0CA)
5b90: 38 04        jr   c,$5B96
5b92: e6 07        and  $07
5b94: 20 20        jr   nz,$5BB6
5b96: 0f           rrca
5b97: 38 1d        jr   c,$5BB6
5b99: 06 02        ld   b,$02
5b9b: cb 59        bit  3,c
5b9d: 28 02        jr   z,$5BA1
5b9f: 06 04        ld   b,$04
5ba1: dd 7e 06     ld   a,(ix+$06)
5ba4: ee 01        xor  $01
5ba6: dd 77 06     ld   (ix+$06),a
5ba9: 0f           rrca
5baa: dd 7e 00     ld   a,(ix+$00)
5bad: 38 01        jr   c,$5BB0
5baf: 90           sub  b
5bb0: cb 38        srl  b
5bb2: 80           add  a,b
5bb3: dd 77 00     ld   (ix+$00),a
5bb6: c5           push bc
5bb7: cd bf 5d     call $5DBF
5bba: c1           pop  bc
5bbb: cb 59        bit  3,c
5bbd: ca 4a 03     jp   z,$034A
5bc0: 06 02        ld   b,$02
5bc2: c5           push bc
5bc3: 21 00 fc     ld   hl,$FC00
5bc6: dd 7e 0f     ld   a,(ix+$0f)
5bc9: dd 4e 00     ld   c,(ix+$00)
5bcc: cb 40        bit  0,b
5bce: 28 04        jr   z,$5BD4
5bd0: 3c           inc  a
5bd1: 0c           inc  c
5bd2: 26 04        ld   h,$04
5bd4: dd 46 03     ld   b,(ix+$03)
5bd7: dd 5e 01     ld   e,(ix+$01)
5bda: dd 56 02     ld   d,(ix+$02)
5bdd: 19           add  hl,de
5bde: eb           ex   de,hl
5bdf: dd 6e 04     ld   l,(ix+$04)
5be2: dd 66 05     ld   h,(ix+$05)
5be5: cf           rst  $08
5be6: c1           pop  bc
5be7: 10 d9        djnz $5BC2
5be9: c9           ret
5bea: dd cb 0b fe  set  7,(ix+$0b)
5bee: dd 36 08 00  ld   (ix+$08),$00
5bf2: dd 36 03 4e  ld   (ix+$03),$4E
5bf6: dd 6e 0f     ld   l,(ix+$0f)
5bf9: 3e 02        ld   a,$02
5bfb: e5           push hl
5bfc: cd e1 03     call $03E1
5bff: e1           pop  hl
5c00: 7d           ld   a,l
5c01: fe 37        cp   $37
5c03: 30 09        jr   nc,$5C0E
5c05: c6 a7        add  a,$A7
5c07: dd 77 0f     ld   (ix+$0f),a
5c0a: dd cb 06 9e  res  3,(ix+$06)
5c0e: dd 4e 06     ld   c,(ix+$06)
5c11: dd 7e 08     ld   a,(ix+$08)
5c14: 06 10        ld   b,$10
5c16: dd cb 0b 76  bit  6,(ix+$0b)
5c1a: 28 02        jr   z,$5C1E
5c1c: 06 04        ld   b,$04
5c1e: b8           cp   b
5c1f: 30 1c        jr   nc,$5C3D
5c21: dd 34 08     inc  (ix+$08)
5c24: 21 da 5c     ld   hl,$5CDA
5c27: cb 59        bit  3,c
5c29: 28 03        jr   z,$5C2E
5c2b: 21 de 5c     ld   hl,$5CDE
5c2e: 0f           rrca
5c2f: 0f           rrca
5c30: e6 03        and  $03
5c32: 5f           ld   e,a
5c33: 16 00        ld   d,$00
5c35: 19           add  hl,de
5c36: 7e           ld   a,(hl)
5c37: dd 77 00     ld   (ix+$00),a
5c3a: c3 b6 5b     jp   $5BB6
5c3d: dd cb 06 f6  set  6,(ix+$06)
5c41: cd 1a 04     call $041A
5c44: dd 7e 0f     ld   a,(ix+$0f)
5c47: f5           push af
5c48: 3c           inc  a
5c49: cd 32 04     call $0432
5c4c: f1           pop  af
5c4d: fe ce        cp   $CE
5c4f: 38 05        jr   c,$5C56
5c51: d6 a7        sub  $A7
5c53: dd 77 0f     ld   (ix+$0f),a
5c56: dd cb 06 6e  bit  5,(ix+$06)
5c5a: 28 09        jr   z,$5C65
5c5c: dd 34 08     inc  (ix+$08)
5c5f: dd 7e 08     ld   a,(ix+$08)
5c62: fe 18        cp   $18
5c64: d8           ret  c
5c65: dd 36 06 00  ld   (ix+$06),$00
5c69: c9           ret
5c6a: 08           ex   af,af'
5c6b: d9           exx
5c6c: cd b9 5c     call $5CB9
5c6f: d8           ret  c
5c70: 11 fa ff     ld   de,$FFFA
5c73: 19           add  hl,de
5c74: e5           push hl
5c75: d9           exx
5c76: d1           pop  de
5c77: c5           push bc
5c78: ed a0        ldi
5c7a: dd 7e 01     ld   a,(ix+$01)
5c7d: 12           ld   (de),a
5c7e: 13           inc  de
5c7f: dd 7e 02     ld   a,(ix+$02)
5c82: 86           add  a,(hl)
5c83: 12           ld   (de),a
5c84: 13           inc  de
5c85: 23           inc  hl
5c86: ed a0        ldi
5c88: dd 7e 04     ld   a,(ix+$04)
5c8b: 12           ld   (de),a
5c8c: 13           inc  de
5c8d: dd 7e 05     ld   a,(ix+$05)
5c90: 86           add  a,(hl)
5c91: 12           ld   (de),a
5c92: 13           inc  de
5c93: 23           inc  hl
5c94: ed a0        ldi
5c96: ed a0        ldi
5c98: 08           ex   af,af'
5c99: 12           ld   (de),a
5c9a: 13           inc  de
5c9b: c1           pop  bc
5c9c: 79           ld   a,c
5c9d: 12           ld   (de),a
5c9e: 13           inc  de
5c9f: 78           ld   a,b
5ca0: 12           ld   (de),a
5ca1: 13           inc  de
5ca2: ed a0        ldi
5ca4: ed a0        ldi
5ca6: ed a0        ldi
5ca8: ed a0        ldi
5caa: d5           push de
5cab: 21 f4 ff     ld   hl,$FFF4
5cae: 19           add  hl,de
5caf: 7e           ld   a,(hl)
5cb0: fe c0        cp   $C0
5cb2: d1           pop  de
5cb3: d8           ret  c
5cb4: 1a           ld   a,(de)
5cb5: c6 a7        add  a,$A7
5cb7: 12           ld   (de),a
5cb8: c9           ret
5cb9: 21 f3 c3     ld   hl,$C3F3
5cbc: 11 10 00     ld   de,$0010
5cbf: 06 08        ld   b,$08
5cc1: 7e           ld   a,(hl)
5cc2: b7           or   a
5cc3: c8           ret  z
5cc4: 19           add  hl,de
5cc5: 10 fa        djnz $5CC1
5cc7: 37           scf
5cc8: c9           ret
5cc9: 21 f3 c3     ld   hl,$C3F3
5ccc: 11 10 00     ld   de,$0010
5ccf: 06 08        ld   b,$08
5cd1: 7e           ld   a,(hl)
5cd2: e6 10        and  $10
5cd4: c0           ret  nz
5cd5: 19           add  hl,de
5cd6: 10 f9        djnz $5CD1
5cd8: 37           scf
5cd9: c9           ret
5cda: a0           and  b
5cdb: a1           and  c
5cdc: a2           and  d
5cdd: a3           and  e
5cde: a0           and  b
5cdf: a1           and  c
5ce0: a2           and  d
5ce1: a2           and  d
5ce2: 3a 3f c2     ld   a,($C23F)
5ce5: 67           ld   h,a
5ce6: 3a 42 c2     ld   a,($C242)
5ce9: 6f           ld   l,a
5cea: 7d           ld   a,l
5ceb: dd 5e 05     ld   e,(ix+$05)
5cee: dd 56 02     ld   d,(ix+$02)
5cf1: 93           sub  e
5cf2: 01 04 01     ld   bc,$0104
5cf5: 1e 1c        ld   e,$1C
5cf7: 30 07        jr   nc,$5D00
5cf9: ed 44        neg
5cfb: 01 0c 02     ld   bc,$020C
5cfe: 1e 14        ld   e,$14
5d00: 6f           ld   l,a
5d01: 7c           ld   a,h
5d02: 92           sub  d
5d03: 30 04        jr   nc,$5D09
5d05: ed 44        neg
5d07: 04           inc  b
5d08: 4b           ld   c,e
5d09: 5f           ld   e,a
5d0a: eb           ex   de,hl
5d0b: 10 fd        djnz $5D0A
5d0d: 7d           ld   a,l
5d0e: bb           cp   e
5d0f: 30 03        jr   nc,$5D14
5d11: 06 80        ld   b,$80
5d13: eb           ex   de,hl
5d14: 7d           ld   a,l
5d15: 93           sub  e
5d16: 93           sub  e
5d17: 30 0d        jr   nc,$5D26
5d19: 83           add  a,e
5d1a: 87           add  a,a
5d1b: 38 1b        jr   c,$5D38
5d1d: 87           add  a,a
5d1e: 38 18        jr   c,$5D38
5d20: bb           cp   e
5d21: 30 15        jr   nc,$5D38
5d23: c3 39 5d     jp   $5D39
5d26: 04           inc  b
5d27: 6f           ld   l,a
5d28: 7b           ld   a,e
5d29: bd           cp   l
5d2a: 30 0c        jr   nc,$5D38
5d2c: 04           inc  b
5d2d: fe 20        cp   $20
5d2f: 30 07        jr   nc,$5D38
5d31: 87           add  a,a
5d32: 87           add  a,a
5d33: 87           add  a,a
5d34: bd           cp   l
5d35: 30 01        jr   nc,$5D38
5d37: 04           inc  b
5d38: 04           inc  b
5d39: 78           ld   a,b
5d3a: b7           or   a
5d3b: f2 40 5d     jp   p,$5D40
5d3e: ed 44        neg
5d40: 81           add  a,c
5d41: e6 1f        and  $1F
5d43: c9           ret
5d44: b9           cp   c
5d45: c8           ret  z
5d46: 47           ld   b,a
5d47: a9           xor  c
5d48: e6 10        and  $10
5d4a: 78           ld   a,b
5d4b: 20 04        jr   nz,$5D51
5d4d: 91           sub  c
5d4e: c3 60 5d     jp   $5D60
5d51: b9           cp   c
5d52: 38 07        jr   c,$5D5B
5d54: 91           sub  c
5d55: fe 10        cp   $10
5d57: 3f           ccf
5d58: c3 60 5d     jp   $5D60
5d5b: 91           sub  c
5d5c: ed 44        neg
5d5e: fe 10        cp   $10
5d60: 79           ld   a,c
5d61: 38 04        jr   c,$5D67
5d63: 3c           inc  a
5d64: e6 1f        and  $1F
5d66: c9           ret
5d67: 3d           dec  a
5d68: e6 1f        and  $1F
5d6a: c9           ret
5d6b: f5           push af
5d6c: c5           push bc
5d6d: e5           push hl
5d6e: 3a 4a c1     ld   a,($C14A)
5d71: 2a 4b c1     ld   hl,($C14B)
5d74: 85           add  a,l
5d75: 23           inc  hl
5d76: 86           add  a,(hl)
5d77: 23           inc  hl
5d78: 95           sub  l
5d79: 23           inc  hl
5d7a: 86           add  a,(hl)
5d7b: 23           inc  hl
5d7c: 32 4a c1     ld   ($C14A),a
5d7f: 22 4b c1     ld   ($C14B),hl
5d82: 11 00 40     ld   de,$4000
5d85: 19           add  hl,de
5d86: 30 20        jr   nc,$5DA8
5d88: 22 4b c1     ld   ($C14B),hl
5d8b: d3 09        out  ($09),a
5d8d: 21 ff bf     ld   hl,$BFFF
5d90: 96           sub  (hl)
5d91: d3 08        out  ($08),a
5d93: 32 4a c1     ld   ($C14A),a
5d96: 28 10        jr   z,$5DA8
5d98: 21 ab c1     ld   hl,$C1AB
5d9b: 1e 32        ld   e,$32
5d9d: 16 00        ld   d,$00
5d9f: 19           add  hl,de
5da0: 3a 1d c2     ld   a,($C21D)
5da3: 83           add  a,e
5da4: 20 01        jr   nz,$5DA7
5da6: 83           add  a,e
5da7: 77           ld   (hl),a
5da8: e1           pop  hl
5da9: c1           pop  bc
5daa: f1           pop  af
5dab: dd 21 cd c2  ld   ix,$C2CD
5daf: 11 20 00     ld   de,$0020
5db2: 06 08        ld   b,$08
5db4: dd 7e 06     ld   a,(ix+$06)
5db7: b7           or   a
5db8: c8           ret  z
5db9: dd 19        add  ix,de
5dbb: 10 f7        djnz $5DB4
5dbd: 37           scf
5dbe: c9           ret
5dbf: 3a 33 c2     ld   a,($C233)
5dc2: b7           or   a
5dc3: c8           ret  z
5dc4: dd 6e 01     ld   l,(ix+$01)
5dc7: dd 66 02     ld   h,(ix+$02)
5dca: 1e 00        ld   e,$00
5dcc: cb 3f        srl  a
5dce: cb 1b        rr   e
5dd0: 57           ld   d,a
5dd1: ed 52        sbc  hl,de
5dd3: dd 75 01     ld   (ix+$01),l
5dd6: dd 74 02     ld   (ix+$02),h
5dd9: c9           ret
5dda: dd 6e 09     ld   l,(ix+$09)
5ddd: dd 66 0a     ld   h,(ix+$0a)
5de0: dd 7e 08     ld   a,(ix+$08)
5de3: e6 1f        and  $1F
5de5: 4f           ld   c,a
5de6: e6 07        and  $07
5de8: 07           rlca
5de9: 07           rlca
5dea: 5f           ld   e,a
5deb: 16 00        ld   d,$00
5ded: 19           add  hl,de
5dee: 5e           ld   e,(hl)
5def: 23           inc  hl
5df0: 56           ld   d,(hl)
5df1: 23           inc  hl
5df2: 7e           ld   a,(hl)
5df3: 23           inc  hl
5df4: 66           ld   h,(hl)
5df5: 6f           ld   l,a
5df6: 79           ld   a,c
5df7: e6 18        and  $18
5df9: 0f           rrca
5dfa: 0f           rrca
5dfb: cb 0f        rrc  a
5dfd: 20 1b        jr   nz,$5E1A
5dff: dd 4e 01     ld   c,(ix+$01)
5e02: dd 46 02     ld   b,(ix+$02)
5e05: 09           add  hl,bc
5e06: dd 75 01     ld   (ix+$01),l
5e09: dd 74 02     ld   (ix+$02),h
5e0c: dd 6e 04     ld   l,(ix+$04)
5e0f: dd 66 05     ld   h,(ix+$05)
5e12: 19           add  hl,de
5e13: dd 75 04     ld   (ix+$04),l
5e16: dd 74 05     ld   (ix+$05),h
5e19: c9           ret
5e1a: 47           ld   b,a
5e1b: 10 1e        djnz $5E3B
5e1d: eb           ex   de,hl
5e1e: dd 4e 01     ld   c,(ix+$01)
5e21: dd 46 02     ld   b,(ix+$02)
5e24: 09           add  hl,bc
5e25: dd 75 01     ld   (ix+$01),l
5e28: dd 74 02     ld   (ix+$02),h
5e2b: dd 6e 04     ld   l,(ix+$04)
5e2e: dd 66 05     ld   h,(ix+$05)
5e31: b7           or   a
5e32: ed 52        sbc  hl,de
5e34: dd 75 04     ld   (ix+$04),l
5e37: dd 74 05     ld   (ix+$05),h
5e3a: c9           ret
5e3b: 10 21        djnz $5E5E
5e3d: 4d           ld   c,l
5e3e: 44           ld   b,h
5e3f: dd 6e 01     ld   l,(ix+$01)
5e42: dd 66 02     ld   h,(ix+$02)
5e45: b7           or   a
5e46: ed 42        sbc  hl,bc
5e48: dd 75 01     ld   (ix+$01),l
5e4b: dd 74 02     ld   (ix+$02),h
5e4e: dd 6e 04     ld   l,(ix+$04)
5e51: dd 66 05     ld   h,(ix+$05)
5e54: b7           or   a
5e55: ed 52        sbc  hl,de
5e57: dd 75 04     ld   (ix+$04),l
5e5a: dd 74 05     ld   (ix+$05),h
5e5d: c9           ret
5e5e: dd 4e 04     ld   c,(ix+$04)
5e61: dd 46 05     ld   b,(ix+$05)
5e64: 09           add  hl,bc
5e65: dd 75 04     ld   (ix+$04),l
5e68: dd 74 05     ld   (ix+$05),h
5e6b: dd 6e 01     ld   l,(ix+$01)
5e6e: dd 66 02     ld   h,(ix+$02)
5e71: b7           or   a
5e72: ed 52        sbc  hl,de
5e74: dd 75 01     ld   (ix+$01),l
5e77: dd 74 02     ld   (ix+$02),h
5e7a: c9           ret
5e7b: 1a           ld   a,(de)
5e7c: 00           nop
5e7d: 00           nop
5e7e: 00           nop
5e7f: 18 00        jr   $5E81
5e81: 04           inc  b
5e82: 00           nop
5e83: 16 00        ld   d,$00
5e85: 09           add  hl,bc
5e86: 00           nop
5e87: 14           inc  d
5e88: 00           nop
5e89: 0d           dec  c
5e8a: 00           nop
5e8b: 12           ld   (de),a
5e8c: 00           nop
5e8d: 12           ld   (de),a
5e8e: 00           nop
5e8f: 0d           dec  c
5e90: 00           nop
5e91: 14           inc  d
5e92: 00           nop
5e93: 09           add  hl,bc
5e94: 00           nop
5e95: 16 00        ld   d,$00
5e97: 04           inc  b
5e98: 00           nop
5e99: 18 00        jr   $5E9B
5e9b: 34           inc  (hl)
5e9c: 00           nop
5e9d: 00           nop
5e9e: 00           nop
5e9f: 30 00        jr   nc,$5EA1
5ea1: 09           add  hl,bc
5ea2: 00           nop
5ea3: 2c           inc  l
5ea4: 00           nop
5ea5: 12           ld   (de),a
5ea6: 00           nop
5ea7: 28 00        jr   z,$5EA9
5ea9: 1b           dec  de
5eaa: 00           nop
5eab: 24           inc  h
5eac: 00           nop
5ead: 24           inc  h
5eae: 00           nop
5eaf: 1b           dec  de
5eb0: 00           nop
5eb1: 28 00        jr   z,$5EB3
5eb3: 12           ld   (de),a
5eb4: 00           nop
5eb5: 2c           inc  l
5eb6: 00           nop
5eb7: 09           add  hl,bc
5eb8: 00           nop
5eb9: 30 00        jr   nc,$5EBB
5ebb: 4d           ld   c,l
5ebc: 00           nop
5ebd: 00           nop
5ebe: 00           nop
5ebf: 47           ld   b,a
5ec0: 00           nop
5ec1: 0e 00        ld   c,$00
5ec3: 41           ld   b,c
5ec4: 00           nop
5ec5: 1b           dec  de
5ec6: 00           nop
5ec7: 3b           dec  sp
5ec8: 00           nop
5ec9: 28 00        jr   z,$5ECB
5ecb: 35           dec  (hl)
5ecc: 00           nop
5ecd: 35           dec  (hl)
5ece: 00           nop
5ecf: 28 00        jr   z,$5ED1
5ed1: 3b           dec  sp
5ed2: 00           nop
5ed3: 1b           dec  de
5ed4: 00           nop
5ed5: 41           ld   b,c
5ed6: 00           nop
5ed7: 0e 00        ld   c,$00
5ed9: 47           ld   b,a
5eda: 00           nop
5edb: 66           ld   h,(hl)
5edc: 00           nop
5edd: 00           nop
5ede: 00           nop
5edf: 5e           ld   e,(hl)
5ee0: 00           nop
5ee1: 12           ld   (de),a
5ee2: 00           nop
5ee3: 56           ld   d,(hl)
5ee4: 00           nop
5ee5: 23           inc  hl
5ee6: 00           nop
5ee7: 4e           ld   c,(hl)
5ee8: 00           nop
5ee9: 35           dec  (hl)
5eea: 00           nop
5eeb: 46           ld   b,(hl)
5eec: 00           nop
5eed: 46           ld   b,(hl)
5eee: 00           nop
5eef: 35           dec  (hl)
5ef0: 00           nop
5ef1: 4e           ld   c,(hl)
5ef2: 00           nop
5ef3: 23           inc  hl
5ef4: 00           nop
5ef5: 56           ld   d,(hl)
5ef6: 00           nop
5ef7: 12           ld   (de),a
5ef8: 00           nop
5ef9: 5e           ld   e,(hl)
5efa: 00           nop
5efb: 80           add  a,b
5efc: 00           nop
5efd: 00           nop
5efe: 00           nop
5eff: 76           halt
5f00: 00           nop
5f01: 16 00        ld   d,$00
5f03: 6c           ld   l,h
5f04: 00           nop
5f05: 2c           inc  l
5f06: 00           nop
5f07: 62           ld   h,d
5f08: 00           nop
5f09: 42           ld   b,d
5f0a: 00           nop
5f0b: 58           ld   e,b
5f0c: 00           nop
5f0d: 58           ld   e,b
5f0e: 00           nop
5f0f: 42           ld   b,d
5f10: 00           nop
5f11: 62           ld   h,d
5f12: 00           nop
5f13: 2c           inc  l
5f14: 00           nop
5f15: 6c           ld   l,h
5f16: 00           nop
5f17: 16 00        ld   d,$00
5f19: 76           halt
5f1a: 00           nop
5f1b: 9a           sbc  a,d
5f1c: 00           nop
5f1d: 00           nop
5f1e: 00           nop
5f1f: 8e           adc  a,(hl)
5f20: 00           nop
5f21: 1a           ld   a,(de)
5f22: 00           nop
5f23: 82           add  a,d
5f24: 00           nop
5f25: 35           dec  (hl)
5f26: 00           nop
5f27: 76           halt
5f28: 00           nop
5f29: 50           ld   d,b
5f2a: 00           nop
5f2b: 6a           ld   l,d
5f2c: 00           nop
5f2d: 6a           ld   l,d
5f2e: 00           nop
5f2f: 50           ld   d,b
5f30: 00           nop
5f31: 76           halt
5f32: 00           nop
5f33: 35           dec  (hl)
5f34: 00           nop
5f35: 82           add  a,d
5f36: 00           nop
5f37: 1a           ld   a,(de)
5f38: 00           nop
5f39: 8e           adc  a,(hl)
5f3a: 00           nop
5f3b: b4           or   h
5f3c: 00           nop
5f3d: 00           nop
5f3e: 00           nop
5f3f: a6           and  (hl)
5f40: 00           nop
5f41: 1f           rra
5f42: 00           nop
5f43: 98           sbc  a,b
5f44: 00           nop
5f45: 3e 00        ld   a,$00
5f47: 8a           adc  a,d
5f48: 00           nop
5f49: 5d           ld   e,l
5f4a: 00           nop
5f4b: 7c           ld   a,h
5f4c: 00           nop
5f4d: 7c           ld   a,h
5f4e: 00           nop
5f4f: 5d           ld   e,l
5f50: 00           nop
5f51: 8a           adc  a,d
5f52: 00           nop
5f53: 3e 00        ld   a,$00
5f55: 98           sbc  a,b
5f56: 00           nop
5f57: 1f           rra
5f58: 00           nop
5f59: a6           and  (hl)
5f5a: 00           nop
5f5b: cd 00 00     call $0000
5f5e: 00           nop
5f5f: bd           cp   l
5f60: 00           nop
5f61: 24           inc  h
5f62: 00           nop
5f63: ad           xor  l
5f64: 00           nop
5f65: 47           ld   b,a
5f66: 00           nop
5f67: 9d           sbc  a,l
5f68: 00           nop
5f69: 6a           ld   l,d
5f6a: 00           nop
5f6b: 8d           adc  a,l
5f6c: 00           nop
5f6d: 8d           adc  a,l
5f6e: 00           nop
5f6f: 6a           ld   l,d
5f70: 00           nop
5f71: 9d           sbc  a,l
5f72: 00           nop
5f73: 47           ld   b,a
5f74: 00           nop
5f75: ad           xor  l
5f76: 00           nop
5f77: 24           inc  h
5f78: 00           nop
5f79: bd           cp   l
5f7a: 00           nop
5f7b: e6 00        and  $00
5f7d: 00           nop
5f7e: 00           nop
5f7f: d4 00 27     call nc,$2700
5f82: 00           nop
5f83: c2 00 4f     jp   nz,$4F00
5f86: 00           nop
5f87: b0           or   b
5f88: 00           nop
5f89: 77           ld   (hl),a
5f8a: 00           nop
5f8b: 9e           sbc  a,(hl)
5f8c: 00           nop
5f8d: 9e           sbc  a,(hl)
5f8e: 00           nop
5f8f: 77           ld   (hl),a
5f90: 00           nop
5f91: b0           or   b
5f92: 00           nop
5f93: 4f           ld   c,a
5f94: 00           nop
5f95: c2 00 27     jp   nz,$2700
5f98: 00           nop
5f99: d4 00 00     call nc,$0000
5f9c: 01 00 00     ld   bc,$0000
5f9f: ec 00 2c     call pe,$2C00
5fa2: 00           nop
5fa3: d8           ret  c
5fa4: 00           nop
5fa5: 58           ld   e,b
5fa6: 00           nop
5fa7: c4 00 84     call nz,$8400
5faa: 00           nop
5fab: b0           or   b
5fac: 00           nop
5fad: b0           or   b
5fae: 00           nop
5faf: 84           add  a,h
5fb0: 00           nop
5fb1: c4 00 58     call nz,$5800
5fb4: 00           nop
5fb5: d8           ret  c
5fb6: 00           nop
5fb7: 2c           inc  l
5fb8: 00           nop
5fb9: ec 00 1a     call pe,$1A00
5fbc: 01 00 00     ld   bc,$0000
5fbf: 04           inc  b
5fc0: 01 31 00     ld   bc,$0031
5fc3: ee 00        xor  $00
5fc5: 61           ld   h,c
5fc6: 00           nop
5fc7: d8           ret  c
5fc8: 00           nop
5fc9: 92           sub  d
5fca: 00           nop
5fcb: c2 00 c2     jp   nz,$C200
5fce: 00           nop
5fcf: 92           sub  d
5fd0: 00           nop
5fd1: d8           ret  c
5fd2: 00           nop
5fd3: 61           ld   h,c
5fd4: 00           nop
5fd5: ee 00        xor  $00
5fd7: 31 00 04     ld   sp,$0400
5fda: 01 34 01     ld   bc,$0134
5fdd: 00           nop
5fde: 00           nop
5fdf: 1c           inc  e
5fe0: 01 35 00     ld   bc,$0035
5fe3: 04           inc  b
5fe4: 01 6a 00     ld   bc,$006A
5fe7: ec 00 9f     call pe,$9F00
5fea: 00           nop
5feb: d4 00 d4     call nc,$D400
5fee: 00           nop
5fef: 9f           sbc  a,a
5ff0: 00           nop
5ff1: ec 00 6a     call pe,$6A00
5ff4: 00           nop
5ff5: 04           inc  b
5ff6: 01 35 00     ld   bc,$0035
5ff9: 1c           inc  e
5ffa: 01 4d 01     ld   bc,$014D
5ffd: 00           nop
5ffe: 00           nop
5fff: 33           inc  sp
6000: 01 3a 00     ld   bc,$003A
6003: 19           add  hl,de
6004: 01 73 00     ld   bc,$0073
6007: ff           rst  $38
6008: 00           nop
6009: ac           xor  h
600a: 00           nop
600b: e5           push hl
600c: 00           nop
600d: e5           push hl
600e: 00           nop
600f: ac           xor  h
6010: 00           nop
6011: e1           pop  hl
6012: 00           nop
6013: 73           ld   (hl),e
6014: 00           nop
6015: 19           add  hl,de
6016: 01 3a 00     ld   bc,$003A
6019: 33           inc  sp
601a: 01 66 01     ld   bc,$0166
601d: 00           nop
601e: 00           nop
601f: 4a           ld   c,d
6020: 01 3e 00     ld   bc,$003E
6023: 2e 01        ld   l,$01
6025: 7b           ld   a,e
6026: 00           nop
6027: 12           ld   (de),a
6028: 01 b9 00     ld   bc,$00B9
602b: f6 00        or   $00
602d: f6 00        or   $00
602f: b9           cp   c
6030: 00           nop
6031: 12           ld   (de),a
6032: 01 7b 00     ld   bc,$007B
6035: 2e 01        ld   l,$01
6037: 3e 00        ld   a,$00
6039: 4a           ld   c,d
603a: 01 80 01     ld   bc,$0180
603d: 00           nop
603e: 00           nop
603f: 62           ld   h,d
6040: 01 42 00     ld   bc,$0042
6043: 44           ld   b,h
6044: 01 84 00     ld   bc,$0084
6047: 26 01        ld   h,$01
6049: c6 00        add  a,$00
604b: 08           ex   af,af'
604c: 01 08 01     ld   bc,$0108
604f: c6 00        add  a,$00
6051: 26 01        ld   h,$01
6053: 84           add  a,h
6054: 00           nop
6055: 44           ld   b,h
6056: 01 42 00     ld   bc,$0042
6059: 62           ld   h,d
605a: 01 9a 01     ld   bc,$019A
605d: 00           nop
605e: 00           nop
605f: 7a           ld   a,d
6060: 01 46 00     ld   bc,$0046
6063: 5a           ld   e,d
6064: 01 8d 00     ld   bc,$008D
6067: 3a 01 d3     ld   a,($D301)
606a: 00           nop
606b: 1a           ld   a,(de)
606c: 01 1a 01     ld   bc,$011A
606f: d3 00        out  ($00),a
6071: 3a 01 8d     ld   a,($8D01)
6074: 00           nop
6075: 5a           ld   e,d
6076: 01 46 00     ld   bc,$0046
6079: 7a           ld   a,d
607a: 01 b4 01     ld   bc,$01B4
607d: 00           nop
607e: 00           nop
607f: 92           sub  d
6080: 01 4b 00     ld   bc,$004B
6083: 70           ld   (hl),b
6084: 01 96 00     ld   bc,$0096
6087: 4e           ld   c,(hl)
6088: 01 e1 00     ld   bc,$00E1
608b: 2c           inc  l
608c: 01 2c 01     ld   bc,$012C
608f: e1           pop  hl
6090: 00           nop
6091: 4e           ld   c,(hl)
6092: 01 96 00     ld   bc,$0096
6095: 70           ld   (hl),b
6096: 01 4b 00     ld   bc,$004B
6099: 92           sub  d
609a: 01 cd 01     ld   bc,$01CD
609d: 00           nop
609e: 00           nop
609f: a9           xor  c
60a0: 01 50 00     ld   bc,$0050
60a3: 85           add  a,l
60a4: 01 9f 00     ld   bc,$009F
60a7: 61           ld   h,c
60a8: 01 ee 00     ld   bc,$00EE
60ab: 3d           dec  a
60ac: 01 3d 01     ld   bc,$013D
60af: ee 00        xor  $00
60b1: 61           ld   h,c
60b2: 01 9f 00     ld   bc,$009F
60b5: 85           add  a,l
60b6: 01 50 00     ld   bc,$0050
60b9: a9           xor  c
60ba: 01 e6 01     ld   bc,$01E6
60bd: 00           nop
60be: 00           nop
60bf: c0           ret  nz
60c0: 01 54 00     ld   bc,$0054
60c3: 9a           sbc  a,d
60c4: 01 a7 00     ld   bc,$00A7
60c7: 74           ld   (hl),h
60c8: 01 fb 00     ld   bc,$00FB
60cb: 4e           ld   c,(hl)
60cc: 01 4e 01     ld   bc,$014E
60cf: fb           ei
60d0: 00           nop
60d1: 74           ld   (hl),h
60d2: 01 a7 00     ld   bc,$00A7
60d5: 9a           sbc  a,d
60d6: 01 54 00     ld   bc,$0054
60d9: c0           ret  nz
60da: 01 00 02     ld   bc,$0200
60dd: 00           nop
60de: 00           nop
60df: d8           ret  c
60e0: 01 58 00     ld   bc,$0058
60e3: b0           or   b
60e4: 01 b0 00     ld   bc,$00B0
60e7: 88           adc  a,b
60e8: 01 08 01     ld   bc,$0108
60eb: 60           ld   h,b
60ec: 01 60 01     ld   bc,$0160
60ef: 08           ex   af,af'
60f0: 01 88 01     ld   bc,$0188
60f3: b0           or   b
60f4: 00           nop
60f5: b0           or   b
60f6: 01 58 00     ld   bc,$0058
60f9: d8           ret  c
60fa: 01 80 02     ld   bc,$0280
60fd: 00           nop
60fe: 00           nop
60ff: 4e           ld   c,(hl)
6100: 02           ld   (bc),a
6101: 6e           ld   l,(hl)
6102: 00           nop
6103: 1c           inc  e
6104: 02           ld   (bc),a
6105: dc 00 ea     call c,$EA00
6108: 01 4a 01     ld   bc,$014A
610b: b8           cp   b
610c: 01 b8 01     ld   bc,$01B8
610f: 4a           ld   c,d
6110: 01 ea 01     ld   bc,$01EA
6113: dc 00 1c     call c,$1C00
6116: 02           ld   (bc),a
6117: 6e           ld   l,(hl)
6118: 00           nop
6119: 4e           ld   c,(hl)
611a: 02           ld   (bc),a
611b: 00           nop
611c: 03           inc  bc
611d: 00           nop
611e: 00           nop
611f: c4 02 84     call nz,$8402
6122: 00           nop
6123: 88           adc  a,b
6124: 02           ld   (bc),a
6125: 08           ex   af,af'
6126: 01 4c 02     ld   bc,$024C
6129: 8c           adc  a,h
612a: 01 10 02     ld   bc,$0210
612d: 10 02        djnz $6131
612f: 8c           adc  a,h
6130: 01 4c 02     ld   bc,$024C
6133: 08           ex   af,af'
6134: 01 88 02     ld   bc,$0288
6137: 84           add  a,h
6138: 00           nop
6139: c4 02 80     call nz,$8002
613c: 03           inc  bc
613d: 00           nop
613e: 00           nop
613f: 3a 03 9a     ld   a,($9A03)
6142: 00           nop
6143: f4 02 34     call p,$3402
6146: 01 ae 02     ld   bc,$02AE
6149: ce 01        adc  a,$01
614b: 68           ld   l,b
614c: 02           ld   (bc),a
614d: 68           ld   l,b
614e: 02           ld   (bc),a
614f: ce 01        adc  a,$01
6151: ae           xor  (hl)
6152: 02           ld   (bc),a
6153: 34           inc  (hl)
6154: 01 f4 02     ld   bc,$02F4
6157: 9a           sbc  a,d
6158: 00           nop
6159: 3a 03 00     ld   a,($0003)
615c: 04           inc  b
615d: 00           nop
615e: 00           nop
615f: b0           or   b
6160: 03           inc  bc
6161: b0           or   b
6162: 00           nop
6163: 60           ld   h,b
6164: 03           inc  bc
6165: 60           ld   h,b
6166: 01 10 03     ld   bc,$0310
6169: 10 02        djnz $616D
616b: c0           ret  nz
616c: 02           ld   (bc),a
616d: c0           ret  nz
616e: 02           ld   (bc),a
616f: 10 02        djnz $6173
6171: 10 03        djnz $6176
6173: 60           ld   h,b
6174: 01 60 03     ld   bc,$0360
6177: b0           or   b
6178: 00           nop
6179: b0           or   b
617a: 03           inc  bc
617b: 00           nop
617c: 0c           inc  c
617d: 00           nop
617e: 00           nop
617f: 10 0b        djnz $618C
6181: 10 02        djnz $6185
6183: 20 0a        jr   nz,$618F
6185: 20 04        jr   nz,$618B
6187: 30 09        jr   nc,$6192
6189: 30 06        jr   nc,$6191
618b: 40           ld   b,b
618c: 08           ex   af,af'
618d: 40           ld   b,b
618e: 08           ex   af,af'
618f: 30 06        jr   nc,$6197
6191: 30 09        jr   nc,$619C
6193: 20 04        jr   nz,$6199
6195: 20 0a        jr   nz,$61A1
6197: 10 02        djnz $619B
6199: 10 0b        djnz $61A6
619b: 3a 33 c2     ld   a,($C233)
619e: b7           or   a
619f: 28 15        jr   z,$61B6
61a1: dd 6e 01     ld   l,(ix+$01)
61a4: dd 66 02     ld   h,(ix+$02)
61a7: 1e 00        ld   e,$00
61a9: cb 3f        srl  a
61ab: cb 1b        rr   e
61ad: 57           ld   d,a
61ae: ed 52        sbc  hl,de
61b0: dd 75 01     ld   (ix+$01),l
61b3: dd 74 02     ld   (ix+$02),h
61b6: dd 7e 06     ld   a,(ix+$06)
61b9: 0f           rrca
61ba: 38 3a        jr   c,$61F6
61bc: 0f           rrca
61bd: 38 4f        jr   c,$620E
61bf: dd 7e 02     ld   a,(ix+$02)
61c2: c6 08        add  a,$08
61c4: fe f0        cp   $F0
61c6: 30 4d        jr   nc,$6215
61c8: dd cb 06 76  bit  6,(ix+$06)
61cc: c8           ret  z
61cd: dd 7e 07     ld   a,(ix+$07)
61d0: b7           or   a
61d1: 28 5d        jr   z,$6230
61d3: 07           rlca
61d4: 38 27        jr   c,$61FD
61d6: dd 36 06 c1  ld   (ix+$06),$C1
61da: dd 56 1d     ld   d,(ix+$1d)
61dd: dd 5e 1c     ld   e,(ix+$1c)
61e0: cd d4 02     call $02D4
61e3: dd 36 1e 00  ld   (ix+$1e),$00
61e7: dd 7e 1f     ld   a,(ix+$1f)
61ea: fe 08        cp   $08
61ec: 20 08        jr   nz,$61F6
61ee: dd 7e 0f     ld   a,(ix+$0f)
61f1: c6 0b        add  a,$0B
61f3: cd 32 04     call $0432
61f6: cd 90 4f     call $4F90
61f9: 38 1a        jr   c,$6215
61fb: e1           pop  hl
61fc: c9           ret
61fd: dd 36 06 c2  ld   (ix+$06),$C2
6201: dd 36 1b 06  ld   (ix+$1b),$06
6205: dd 7e 0f     ld   a,(ix+$0f)
6208: 06 0a        ld   b,$0A
620a: e1           pop  hl
620b: c3 71 1d     jp   $1D71
620e: dd 35 1b     dec  (ix+$1b)
6211: 28 c3        jr   z,$61D6
6213: e1           pop  hl
6214: c9           ret
6215: dd 6e 0f     ld   l,(ix+$0f)
6218: 3e 0c        ld   a,$0C
621a: cd e1 03     call $03E1
621d: dd 7e 1f     ld   a,(ix+$1f)
6220: fe 08        cp   $08
6222: cc b0 4d     call z,$4DB0
6225: e1           pop  hl
6226: dd 36 06 00  ld   (ix+$06),$00
622a: 3a 41 c0     ld   a,($C041)
622d: c3 8a 04     jp   $048A
6230: dd cb 06 b6  res  6,(ix+$06)
6234: b7           or   a
6235: c9           ret
6236: 01 a1 4e     ld   bc,$4EA1
6239: 3e c9        ld   a,$C9
623b: cd 08 00     call $0008
623e: 3e 06        ld   a,$06
6240: 32 56 c2     ld   ($C256),a
6243: c9           ret
6244: 3a 3c c0     ld   a,($C03C)
6247: 2a 3d c0     ld   hl,($C03D)
624a: 85           add  a,l
624b: 86           add  a,(hl)
624c: 32 3c c0     ld   ($C03C),a
624f: 23           inc  hl
6250: 22 3d c0     ld   ($C03D),hl
6253: 01 00 40     ld   bc,$4000
6256: 09           add  hl,bc
6257: 30 20        jr   nc,$6279
6259: 22 3d c0     ld   ($C03D),hl
625c: d3 09        out  ($09),a
625e: 21 fb bf     ld   hl,$BFFB
6261: 96           sub  (hl)
6262: d3 08        out  ($08),a
6264: 32 3c c0     ld   ($C03C),a
6267: 28 10        jr   z,$6279
6269: 21 5a bf     ld   hl,$BF5A
626c: 06 00        ld   b,$00
626e: 0e e5        ld   c,$E5
6270: 09           add  hl,bc
6271: 3a 3f c2     ld   a,($C23F)
6274: 81           add  a,c
6275: 20 01        jr   nz,$6278
6277: 81           add  a,c
6278: 77           ld   (hl),a
6279: 21 42 c0     ld   hl,$C042
627c: cb 46        bit  0,(hl)
627e: 20 1b        jr   nz,$629B
6280: 34           inc  (hl)
6281: cd 6b 5d     call $5D6B
6284: 38 a4        jr   c,$622A
6286: 3a 43 c0     ld   a,($C043)
6289: dd 77 1f     ld   (ix+$1f),a
628c: 3a 44 c0     ld   a,($C044)
628f: dd 77 1e     ld   (ix+$1e),a
6292: dd 22 43 c0  ld   ($C043),ix
6296: 21 90 02     ld   hl,$0290
6299: 18 03        jr   $629E
629b: 21 b2 02     ld   hl,$02B2
629e: dd 2a 43 c0  ld   ix,($C043)
62a2: dd 4e 1f     ld   c,(ix+$1f)
62a5: cb 21        sla  c
62a7: 06 00        ld   b,$00
62a9: 09           add  hl,bc
62aa: 7e           ld   a,(hl)
62ab: 23           inc  hl
62ac: 66           ld   h,(hl)
62ad: 6f           ld   l,a
62ae: e9           jp   (hl)
62af: 34           inc  (hl)
62b0: 3a 43 c0     ld   a,($C043)
62b3: 4f           ld   c,a
62b4: cb 27        sla  a
62b6: da c3 63     jp   c,$63C3
62b9: cb 27        sla  a
62bb: da 6d 63     jp   c,$636D
62be: cd ea 62     call $62EA
62c1: e5           push hl
62c2: 23           inc  hl
62c3: 72           ld   (hl),d
62c4: 23           inc  hl
62c5: 36 94        ld   (hl),$94
62c7: 23           inc  hl
62c8: 36 0e        ld   (hl),$0E
62ca: 23           inc  hl
62cb: 72           ld   (hl),d
62cc: 23           inc  hl
62cd: 3a 44 c0     ld   a,($C044)
62d0: 77           ld   (hl),a
62d1: 23           inc  hl
62d2: 71           ld   (hl),c
62d3: 79           ld   a,c
62d4: 07           rlca
62d5: 07           rlca
62d6: 4f           ld   c,a
62d7: 42           ld   b,d
62d8: 7b           ld   a,e
62d9: 23           inc  hl
62da: eb           ex   de,hl
62db: 21 44 63     ld   hl,$6344
62de: 09           add  hl,bc
62df: eb           ex   de,hl
62e0: 73           ld   (hl),e
62e1: 23           inc  hl
62e2: 72           ld   (hl),d
62e3: 23           inc  hl
62e4: 77           ld   (hl),a
62e5: e1           pop  hl
62e6: 22 43 c0     ld   ($C043),hl
62e9: c9           ret
62ea: 3a 41 c0     ld   a,($C041)
62ed: d6 97        sub  $97
62ef: 07           rlca
62f0: 07           rlca
62f1: 07           rlca
62f2: 07           rlca
62f3: 5f           ld   e,a
62f4: 16 00        ld   d,$00
62f6: 21 6d c4     ld   hl,$C46D
62f9: 19           add  hl,de
62fa: c9           ret
62fb: 21 42 c0     ld   hl,$C042
62fe: cb 46        bit  0,(hl)
6300: 28 ad        jr   z,$62AF
6302: dd 2a 43 c0  ld   ix,($C043)
6306: cb 7e        bit  7,(hl)
6308: c2 46 64     jp   nz,$6446
630b: cb 76        bit  6,(hl)
630d: c2 ae 63     jp   nz,$63AE
6310: cd bf 5d     call $5DBF
6313: dd 7e 02     ld   a,(ix+$02)
6316: c6 08        add  a,$08
6318: fe fc        cp   $FC
631a: 38 09        jr   c,$6325
631c: cd 1a 04     call $041A
631f: 3a 41 c0     ld   a,($C041)
6322: c3 8a 04     jp   $048A
6325: 3a ca c0     ld   a,($C0CA)
6328: dd 96 09     sub  (ix+$09)
632b: e6 7f        and  $7F
632d: fe 08        cp   $08
632f: d0           ret  nc
6330: e6 06        and  $06
6332: 0f           rrca
6333: 4f           ld   c,a
6334: 06 00        ld   b,$00
6336: dd 6e 07     ld   l,(ix+$07)
6339: dd 66 08     ld   h,(ix+$08)
633c: 09           add  hl,bc
633d: 7e           ld   a,(hl)
633e: dd 77 00     ld   (ix+$00),a
6341: c3 4a 03     jp   $034A
6344: a6           and  (hl)
6345: a7           and  a
6346: a8           xor  b
6347: c3 a9 aa     jp   $AAA9
634a: ab           xor  e
634b: c3 02 03     jp   $0302
634e: 02           ld   (bc),a
634f: c3 04 05     jp   $0504
6352: 04           inc  b
6353: c3 06 00     jp   $0006
6356: 94           sub  h
6357: 06 00        ld   b,$00
6359: 42           ld   b,d
635a: 80           add  a,b
635b: 00           nop
635c: 00           nop
635d: 00           nop
635e: 00           nop
635f: 04           inc  b
6360: 04           inc  b
6361: 04           inc  b
6362: 04           inc  b
6363: e0           ret  po
6364: fe 0e        cp   $0E
6366: fc 84 0b     call m,$0B84
6369: 02           ld   (bc),a
636a: 02           ld   (bc),a
636b: 02           ld   (bc),a
636c: 02           ld   (bc),a
636d: cb f6        set  6,(hl)
636f: 21 93 c2     ld   hl,$C293
6372: cb 7e        bit  7,(hl)
6374: 28 0d        jr   z,$6383
6376: 21 b3 c2     ld   hl,$C2B3
6379: cb 7e        bit  7,(hl)
637b: 28 06        jr   z,$6383
637d: 3a 41 c0     ld   a,($C041)
6380: c3 8a 04     jp   $048A
6383: 11 fa ff     ld   de,$FFFA
6386: 19           add  hl,de
6387: 22 43 c0     ld   ($C043),hl
638a: eb           ex   de,hl
638b: 21 54 63     ld   hl,$6354
638e: 01 0f 00     ld   bc,$000F
6391: ed b0        ldir
6393: dd 2a 43 c0  ld   ix,($C043)
6397: dd 36 1c 00  ld   (ix+$1c),$00
639b: dd 36 1d 01  ld   (ix+$1d),$01
639f: 3a ca c0     ld   a,($C0CA)
63a2: 4f           ld   c,a
63a3: ed 5f        ld   a,r
63a5: 81           add  a,c
63a6: e6 3f        and  $3F
63a8: dd 77 0a     ld   (ix+$0a),a
63ab: c3 bf 5d     jp   $5DBF
63ae: cd 9b 61     call $619B
63b1: cd 4a 03     call $034A
63b4: dd 35 0a     dec  (ix+$0a)
63b7: c0           ret  nz
63b8: 3e 14        ld   a,$14
63ba: 01 3b 60     ld   bc,$603B
63bd: 21 63 63     ld   hl,$6363
63c0: c3 6a 5c     jp   $5C6A
63c3: cb fe        set  7,(hl)
63c5: cb 7f        bit  7,a
63c7: 28 02        jr   z,$63CB
63c9: cb ee        set  5,(hl)
63cb: 4f           ld   c,a
63cc: 3a 33 c2     ld   a,($C233)
63cf: e6 fe        and  $FE
63d1: c2 f0 64     jp   nz,$64F0
63d4: cd ea 62     call $62EA
63d7: 3a 44 c0     ld   a,($C044)
63da: 22 43 c0     ld   ($C043),hl
63dd: dd 2a 43 c0  ld   ix,($C043)
63e1: cb 79        bit  7,c
63e3: 20 13        jr   nz,$63F8
63e5: dd 36 00 f8  ld   (ix+$00),$F8
63e9: dd 36 01 00  ld   (ix+$01),$00
63ed: dd 36 03 48  ld   (ix+$03),$48
63f1: dd 36 04 00  ld   (ix+$04),$00
63f5: dd 77 05     ld   (ix+$05),a
63f8: dd 7e 0f     ld   a,(ix+$0f)
63fb: dd 77 06     ld   (ix+$06),a
63fe: dd 7e 05     ld   a,(ix+$05)
6401: fe 10        cp   $10
6403: 30 0a        jr   nc,$640F
6405: 3a 41 c0     ld   a,($C041)
6408: d6 97        sub  $97
640a: c6 c3        add  a,$C3
640c: dd 77 0f     ld   (ix+$0f),a
640f: 21 5b 5f     ld   hl,$5F5B
6412: dd 75 09     ld   (ix+$09),l
6415: dd 74 0a     ld   (ix+$0a),h
6418: dd 36 0e 00  ld   (ix+$0e),$00
641c: cb 79        bit  7,c
641e: 20 21        jr   nz,$6441
6420: 06 00        ld   b,$00
6422: 21 06 65     ld   hl,$6506
6425: 09           add  hl,bc
6426: 7e           ld   a,(hl)
6427: dd 77 02     ld   (ix+$02),a
642a: 23           inc  hl
642b: 7e           ld   a,(hl)
642c: dd 77 0b     ld   (ix+$0b),a
642f: cb 27        sla  a
6431: d8           ret  c
6432: 4f           ld   c,a
6433: 21 0c 65     ld   hl,$650C
6436: 09           add  hl,bc
6437: 7e           ld   a,(hl)
6438: dd 77 0c     ld   (ix+$0c),a
643b: 23           inc  hl
643c: 7e           ld   a,(hl)
643d: dd 77 0d     ld   (ix+$0d),a
6440: c9           ret
6441: dd 36 08 10  ld   (ix+$08),$10
6445: c9           ret
6446: cd bf 5d     call $5DBF
6449: dd 7e 02     ld   a,(ix+$02)
644c: c6 10        add  a,$10
644e: fe b0        cp   $B0
6450: d2 e7 64     jp   nc,$64E7
6453: 21 42 c0     ld   hl,$C042
6456: cb 6e        bit  5,(hl)
6458: 20 67        jr   nz,$64C1
645a: dd cb 0b 7e  bit  7,(ix+$0b)
645e: 20 46        jr   nz,$64A6
6460: dd 7e 0e     ld   a,(ix+$0e)
6463: b7           or   a
6464: 20 16        jr   nz,$647C
6466: dd 6e 0c     ld   l,(ix+$0c)
6469: dd 66 0d     ld   h,(ix+$0d)
646c: 7e           ld   a,(hl)
646d: dd 77 08     ld   (ix+$08),a
6470: 23           inc  hl
6471: 7e           ld   a,(hl)
6472: dd 77 0e     ld   (ix+$0e),a
6475: 23           inc  hl
6476: dd 75 0c     ld   (ix+$0c),l
6479: dd 74 0d     ld   (ix+$0d),h
647c: dd 35 0e     dec  (ix+$0e)
647f: dd cb 08 7e  bit  7,(ix+$08)
6483: c2 4a 03     jp   nz,$034A
6486: dd 7e 08     ld   a,(ix+$08)
6489: e6 18        and  $18
648b: 0f           rrca
648c: 4f           ld   c,a
648d: 06 00        ld   b,$00
648f: 21 f6 64     ld   hl,$64F6
6492: 09           add  hl,bc
6493: 3a ca c0     ld   a,($C0CA)
6496: e6 0c        and  $0C
6498: 0f           rrca
6499: 0f           rrca
649a: 4f           ld   c,a
649b: 09           add  hl,bc
649c: 7e           ld   a,(hl)
649d: dd 77 00     ld   (ix+$00),a
64a0: cd da 5d     call $5DDA
64a3: c3 4a 03     jp   $034A
64a6: dd cb 0b 46  bit  0,(ix+$0b)
64aa: 20 da        jr   nz,$6486
64ac: 3a 3f c2     ld   a,($C23F)
64af: c6 18        add  a,$18
64b1: dd be 02     cp   (ix+$02)
64b4: da 4a 03     jp   c,$034A
64b7: dd 36 08 08  ld   (ix+$08),$08
64bb: dd cb 0b c6  set  0,(ix+$0b)
64bf: 18 c5        jr   $6486
64c1: dd cb 0e 46  bit  0,(ix+$0e)
64c5: 20 bf        jr   nz,$6486
64c7: dd 7e 05     ld   a,(ix+$05)
64ca: fe 14        cp   $14
64cc: 38 06        jr   c,$64D4
64ce: cd da 5d     call $5DDA
64d1: c3 4a 03     jp   $034A
64d4: dd cb 0e c6  set  0,(ix+$0e)
64d8: dd 7e 02     ld   a,(ix+$02)
64db: fe 46        cp   $46
64dd: 3e 08        ld   a,$08
64df: 30 02        jr   nc,$64E3
64e1: 3e 18        ld   a,$18
64e3: dd 77 08     ld   (ix+$08),a
64e6: c9           ret
64e7: cd 1a 04     call $041A
64ea: dd 7e 06     ld   a,(ix+$06)
64ed: dd 77 0f     ld   (ix+$0f),a
64f0: 3a 41 c0     ld   a,($C041)
64f3: c3 8a 04     jp   $048A
64f6: fe ff        cp   $FF
64f8: fe ff        cp   $FF
64fa: fb           ei
64fb: fc fb fd     call m,$FDFB
64fe: fe ff        cp   $FF
6500: fe ff        cp   $FF
6502: f8           ret  m
6503: f9           ld   sp,hl
6504: f8           ret  m
6505: fa 94 80     jp   m,$8094
6508: 94           sub  h
6509: 00           nop
650a: fc 01 10     call m,$1001
650d: 65           ld   h,l
650e: 14           inc  d
650f: 65           ld   h,l
6510: 18 ff        jr   $6511
6512: 18 ff        jr   $6513
6514: 08           ex   af,af'
6515: ff           rst  $38
6516: 08           ex   af,af'
6517: ff           rst  $38
6518: 08           ex   af,af'
6519: ff           rst  $38
651a: 08           ex   af,af'
651b: ff           rst  $38
651c: 08           ex   af,af'
651d: ff           rst  $38
651e: 28 46        jr   z,$6566
6520: f0           ret  p
6521: 12           ld   (de),a
6522: 68           ld   l,b
6523: 28 46        jr   z,$656B
6525: f0           ret  p
6526: 2a 68 28     ld   hl,($2868)
6529: 84           add  a,h
652a: f0           ret  p
652b: 22 68 28     ld   ($2868),hl
652e: 5c           ld   e,h
652f: f0           ret  p
6530: 16 68        ld   d,$68
6532: 28 5c        jr   z,$6590
6534: f0           ret  p
6535: 2a 68 28     ld   hl,($2868)
6538: 9a           sbc  a,d
6539: f0           ret  p
653a: 22 68 28     ld   ($2868),hl
653d: 4e           ld   c,(hl)
653e: f0           ret  p
653f: e5           push hl
6540: 66           ld   h,(hl)
6541: 28 8f        jr   z,$64D2
6543: f0           ret  p
6544: 22 68 28     ld   ($2868),hl
6547: 9a           sbc  a,d
6548: f0           ret  p
6549: 1a           ld   a,(de)
654a: 68           ld   l,b
654b: 74           ld   (hl),h
654c: cb f0        set  6,b
654e: 54           ld   d,h
654f: 67           ld   h,a
6550: f0           ret  p
6551: 0b           dec  bc
6552: f1           pop  af
6553: 5b           ld   e,e
6554: 67           ld   h,a
6555: 28 0b        jr   z,$6562
6557: f1           pop  af
6558: 61           ld   h,c
6559: 67           ld   h,a
655a: f0           ret  p
655b: 50           ld   d,b
655c: f2 f7 66     jp   p,$66F7
655f: f0           ret  p
6560: cc f3 fc     call z,$FCF3
6563: 66           ld   h,(hl)
6564: f0           ret  p
6565: 0b           dec  bc
6566: f3           di
6567: 7a           ld   a,d
6568: 67           ld   h,a
6569: f0           ret  p
656a: 0a           ld   a,(bc)
656b: f3           di
656c: fb           ei
656d: 67           ld   h,a
656e: 74           ld   (hl),h
656f: 4e           ld   c,(hl)
6570: f4 09 67     call p,$6709
6573: 08           ex   af,af'
6574: 83           add  a,e
6575: f6 13        or   $13
6577: 67           ld   h,a
6578: 08           ex   af,af'
6579: c6 f6        add  a,$F6
657b: 34           inc  (hl)
657c: 67           ld   h,a
657d: 74           ld   (hl),h
657e: 4e           ld   c,(hl)
657f: f7           rst  $30
6580: 4d           ld   c,l
6581: 67           ld   h,a
6582: 28 90        jr   z,$6514
6584: f3           di
6585: f0           ret  p
6586: 66           ld   h,(hl)
6587: f0           ret  p
6588: 09           add  hl,bc
6589: f1           pop  af
658a: 8a           adc  a,d
658b: 67           ld   h,a
658c: 74           ld   (hl),h
658d: 84           add  a,h
658e: f1           pop  af
658f: 9e           sbc  a,(hl)
6590: 67           ld   h,a
6591: 28 06        jr   z,$6599
6593: f2 bc 67     jp   p,$67BC
6596: 28 86        jr   z,$651E
6598: f2 c0 67     jp   p,$67C0
659b: 28 06        jr   z,$65A3
659d: f3           di
659e: c4 67 28     call nz,$2867
65a1: 86           add  a,(hl)
65a2: f3           di
65a3: c8           ret  z
65a4: 67           ld   h,a
65a5: 28 06        jr   z,$65AD
65a7: f4 cc 67     call p,$67CC
65aa: 28 86        jr   z,$6532
65ac: f4 d0 67     call p,$67D0
65af: 28 06        jr   z,$65B7
65b1: f5           push af
65b2: d4 67 28     call nc,$2867
65b5: 86           add  a,(hl)
65b6: f5           push af
65b7: d8           ret  c
65b8: 67           ld   h,a
65b9: 28 06        jr   z,$65C1
65bb: f6 dc        or   $DC
65bd: 67           ld   h,a
65be: 28 85        jr   z,$6545
65c0: f6 e0        or   $E0
65c2: 67           ld   h,a
65c3: 28 12        jr   z,$65D7
65c5: f2 f9 67     jp   p,$67F9
65c8: 28 92        jr   z,$655C
65ca: f2 f9 67     jp   p,$67F9
65cd: 28 12        jr   z,$65E1
65cf: f3           di
65d0: f9           ld   sp,hl
65d1: 67           ld   h,a
65d2: 28 92        jr   z,$6566
65d4: f3           di
65d5: f9           ld   sp,hl
65d6: 67           ld   h,a
65d7: 28 12        jr   z,$65EB
65d9: f4 f9 67     call p,$67F9
65dc: 28 92        jr   z,$6570
65de: f4 f9 67     call p,$67F9
65e1: 28 12        jr   z,$65F5
65e3: f5           push af
65e4: f9           ld   sp,hl
65e5: 67           ld   h,a
65e6: 28 92        jr   z,$657A
65e8: f5           push af
65e9: f9           ld   sp,hl
65ea: 67           ld   h,a
65eb: 28 12        jr   z,$65FF
65ed: f6 f9        or   $F9
65ef: 67           ld   h,a
65f0: 28 92        jr   z,$6584
65f2: f6 f9        or   $F9
65f4: 67           ld   h,a
65f5: 28 06        jr   z,$65FD
65f7: f2 0d 68     jp   p,$680D
65fa: 28 86        jr   z,$6582
65fc: f2 0d 68     jp   p,$680D
65ff: 28 06        jr   z,$6607
6601: f3           di
6602: 0d           dec  c
6603: 68           ld   l,b
6604: 28 86        jr   z,$658C
6606: f3           di
6607: 0d           dec  c
6608: 68           ld   l,b
6609: 28 06        jr   z,$6611
660b: f4 0d 68     call p,$680D
660e: 28 86        jr   z,$6596
6610: f4 0d 68     call p,$680D
6613: 28 06        jr   z,$661B
6615: f5           push af
6616: 0d           dec  c
6617: 68           ld   l,b
6618: 28 86        jr   z,$65A0
661a: f5           push af
661b: 0d           dec  c
661c: 68           ld   l,b
661d: 28 06        jr   z,$6625
661f: f6 0d        or   $0D
6621: 68           ld   l,b
6622: 28 85        jr   z,$65A9
6624: f6 0d        or   $0D
6626: 68           ld   l,b
6627: 74           ld   (hl),h
6628: 06 f2        ld   b,$F2
662a: bc           cp   h
662b: 67           ld   h,a
662c: 74           ld   (hl),h
662d: 86           add  a,(hl)
662e: f2 c0 67     jp   p,$67C0
6631: 74           ld   (hl),h
6632: 06 f3        ld   b,$F3
6634: c4 67 74     call nz,$7467
6637: 86           add  a,(hl)
6638: f3           di
6639: c8           ret  z
663a: 67           ld   h,a
663b: 74           ld   (hl),h
663c: 06 f4        ld   b,$F4
663e: cc 67 74     call z,$7467
6641: 86           add  a,(hl)
6642: f4 d0 67     call p,$67D0
6645: 74           ld   (hl),h
6646: 06 f5        ld   b,$F5
6648: d4 67 74     call nc,$7467
664b: 86           add  a,(hl)
664c: f5           push af
664d: d8           ret  c
664e: 67           ld   h,a
664f: 74           ld   (hl),h
6650: 06 f6        ld   b,$F6
6652: dc 67 74     call c,$7467
6655: 85           add  a,l
6656: f6 e0        or   $E0
6658: 67           ld   h,a
6659: 28 4c        jr   z,$66A7
665b: f4 2e 68     call p,$682E
665e: 74           ld   (hl),h
665f: 09           add  hl,bc
6660: f1           pop  af
6661: 41           ld   b,c
6662: 68           ld   l,b
6663: 28 0b        jr   z,$6670
6665: f2 69 68     jp   p,$6869
6668: 74           ld   (hl),h
6669: 85           add  a,l
666a: f3           di
666b: 79           ld   a,c
666c: 68           ld   l,b
666d: 08           ex   af,af'
666e: c5           push bc
666f: f4 80 68     call p,$6880
6672: 08           ex   af,af'
6673: 47           ld   b,a
6674: f5           push af
6675: d2 68 28     jp   nc,$2868
6678: 91           sub  c
6679: f2 87 68     jp   p,$6887
667c: 28 91        jr   z,$660F
667e: f2 8a 68     jp   p,$688A
6681: 28 91        jr   z,$6614
6683: f2 8d 68     jp   p,$688D
6686: 28 91        jr   z,$6619
6688: f2 90 68     jp   p,$6890
668b: 28 91        jr   z,$661E
668d: f2 93 68     jp   p,$6893
6690: 28 91        jr   z,$6623
6692: f2 96 68     jp   p,$6896
6695: 28 91        jr   z,$6628
6697: f2 99 68     jp   p,$6899
669a: 28 91        jr   z,$662D
669c: f2 9c 68     jp   p,$689C
669f: 28 91        jr   z,$6632
66a1: f2 9f 68     jp   p,$689F
66a4: 28 91        jr   z,$6637
66a6: f2 a2 68     jp   p,$68A2
66a9: 28 91        jr   z,$663C
66ab: f2 a5 68     jp   p,$68A5
66ae: f0           ret  p
66af: 07           rlca
66b0: f4 a8 68     call p,$68A8
66b3: f0           ret  p
66b4: 07           rlca
66b5: f4 b8 68     call p,$68B8
66b8: 08           ex   af,af'
66b9: 0d           dec  c
66ba: f5           push af
66bb: e9           jp   (hl)
66bc: 68           ld   l,b
66bd: 08           ex   af,af'
66be: 8e           adc  a,(hl)
66bf: f5           push af
66c0: f5           push af
66c1: 68           ld   l,b
66c2: 08           ex   af,af'
66c3: 8d           adc  a,l
66c4: f5           push af
66c5: 00           nop
66c6: 69           ld   l,c
66c7: 08           ex   af,af'
66c8: 8d           adc  a,l
66c9: f5           push af
66ca: 0c           inc  c
66cb: 69           ld   l,c
66cc: 08           ex   af,af'
66cd: 8d           adc  a,l
66ce: f5           push af
66cf: 18 69        jr   $673A
66d1: 50           ld   d,b
66d2: 52           ld   d,d
66d3: 53           ld   d,e
66d4: 60           ld   h,b
66d5: 54           ld   d,h
66d6: 55           ld   d,l
66d7: 56           ld   d,(hl)
66d8: 57           ld   d,a
66d9: 58           ld   e,b
66da: ff           rst  $38
66db: 51           ld   d,c
66dc: 52           ld   d,d
66dd: 53           ld   d,e
66de: 60           ld   h,b
66df: 54           ld   d,h
66e0: 55           ld   d,l
66e1: 56           ld   d,(hl)
66e2: 57           ld   d,a
66e3: 58           ld   e,b
66e4: ff           rst  $38
66e5: 11 12 10     ld   de,$1012
66e8: 11 2d 1c     ld   de,$1C2D
66eb: 0c           inc  c
66ec: 18 1b        jr   $6709
66ee: 0e ff        ld   c,$FF
66f0: 0b           dec  bc
66f1: 0a           ld   a,(bc)
66f2: 0d           dec  c
66f3: 2d           dec  l
66f4: 11 20 ff     ld   de,$FF20
66f7: 19           add  hl,de
66f8: 1e 1c        ld   e,$1C
66fa: 11 ff 1c     ld   de,$1CFF
66fd: 1d           dec  e
66fe: 0a           ld   a,(bc)
66ff: 1b           dec  de
6700: 1d           dec  e
6701: 2d           dec  l
6702: 0b           dec  bc
6703: 1e 1d        ld   e,$1D
6705: 1d           dec  e
6706: 18 17        jr   $671F
6708: ff           rst  $38
6709: 10 0a        djnz $6715
670b: 16 0e        ld   d,$0E
670d: 2d           dec  l
670e: 18 1f        jr   $672F
6710: 0e 1b        ld   c,$1B
6712: ff           rst  $38
6713: 2e 2d        ld   l,$2D
6715: 01 09 08     ld   bc,$0809
6718: 06 2d        ld   b,$2D
671a: 1d           dec  e
671b: 0a           ld   a,(bc)
671c: 12           ld   (de),a
671d: 1d           dec  e
671e: 18 2d        jr   $674D
6720: 0a           ld   a,(bc)
6721: 16 0e        ld   d,$0E
6723: 1b           dec  de
6724: 12           ld   (de),a
6725: 0c           inc  c
6726: 0a           ld   a,(bc)
6727: 2d           dec  l
6728: 0c           inc  c
6729: 18 1b        jr   $6746
672b: 19           add  hl,de
672c: 18 1b        jr   $6749
672e: 0a           ld   a,(bc)
672f: 1d           dec  e
6730: 12           ld   (de),a
6731: 18 17        jr   $674A
6733: ff           rst  $38
6734: 15           dec  d
6735: 12           ld   (de),a
6736: 0c           inc  c
6737: 0e 17        ld   c,$17
6739: 1c           inc  e
673a: 0e 0d        ld   c,$0D
673c: 2d           dec  l
673d: 1d           dec  e
673e: 18 2d        jr   $676D
6740: 14           inc  d
6741: 12           ld   (de),a
6742: 1d           dec  e
6743: 14           inc  d
6744: 18 1b        jr   $6761
6746: 19           add  hl,de
6747: 25           dec  h
6748: 12           ld   (de),a
6749: 17           rla
674a: 0c           inc  c
674b: 26 ff        ld   h,$FF
674d: 0c           inc  c
674e: 1b           dec  de
674f: 0e 0d        ld   c,$0D
6751: 12           ld   (de),a
6752: 1d           dec  e
6753: ff           rst  $38
6754: 0e 17        ld   c,$17
6756: 0e 1b        ld   c,$1B
6758: 10 22        djnz $677C
675a: ff           rst  $38
675b: 0e 17        ld   c,$17
675d: 0e 16        ld   c,$16
675f: 22 ff 2d     ld   ($2DFF),hl
6762: 2d           dec  l
6763: 2d           dec  l
6764: 2d           dec  l
6765: 2d           dec  l
6766: 2d           dec  l
6767: 2d           dec  l
6768: 2d           dec  l
6769: 2d           dec  l
676a: 2d           dec  l
676b: 2d           dec  l
676c: 2d           dec  l
676d: 2d           dec  l
676e: 2d           dec  l
676f: 2d           dec  l
6770: 2d           dec  l
6771: 2d           dec  l
6772: 2d           dec  l
6773: 2d           dec  l
6774: 2d           dec  l
6775: 2d           dec  l
6776: 2d           dec  l
6777: 2d           dec  l
6778: 2d           dec  l
6779: ff           rst  $38
677a: 18 17        jr   $6793
677c: 15           dec  d
677d: 22 2d 18     ld   ($182D),hl
6780: 17           rla
6781: 0e 2d        ld   c,$2D
6783: 19           add  hl,de
6784: 15           dec  d
6785: 0a           ld   a,(bc)
6786: 22 0e 1b     ld   ($1B0E),hl
6789: ff           rst  $38
678a: 1b           dec  de
678b: 0e 1c        ld   c,$1C
678d: 0e 1b        ld   c,$1B
678f: 1f           rra
6790: 0e 2d        ld   c,$2D
6792: 22 18 1e     ld   ($1E18),hl
6795: 1b           dec  de
6796: 2d           dec  l
6797: 17           rla
6798: 0a           ld   a,(bc)
6799: 16 0e        ld   d,$0E
679b: 2d           dec  l
679c: 24           inc  h
679d: ff           rst  $38
679e: 1b           dec  de
679f: 0a           ld   a,(bc)
67a0: 17           rla
67a1: 14           inc  d
67a2: 12           ld   (de),a
67a3: 17           rla
67a4: 10 2d        djnz $67D3
67a6: 2d           dec  l
67a7: 2d           dec  l
67a8: 1c           inc  e
67a9: 0c           inc  c
67aa: 18 1b        jr   $67C7
67ac: 0e 2d        ld   c,$2D
67ae: 2d           dec  l
67af: 2d           dec  l
67b0: 0a           ld   a,(bc)
67b1: 1b           dec  de
67b2: 0e 0a        ld   c,$0A
67b4: 2d           dec  l
67b5: 2d           dec  l
67b6: 2d           dec  l
67b7: 17           rla
67b8: 0a           ld   a,(bc)
67b9: 16 0e        ld   d,$0E
67bb: ff           rst  $38
67bc: 01 1c 1d     ld   bc,$1D1C
67bf: ff           rst  $38
67c0: 02           ld   (bc),a
67c1: 17           rla
67c2: 0d           dec  c
67c3: ff           rst  $38
67c4: 03           inc  bc
67c5: 1b           dec  de
67c6: 0d           dec  c
67c7: ff           rst  $38
67c8: 04           inc  b
67c9: 1d           dec  e
67ca: 11 ff 05     ld   de,$05FF
67cd: 1d           dec  e
67ce: 11 ff 06     ld   de,$06FF
67d1: 1d           dec  e
67d2: 11 ff 07     ld   de,$07FF
67d5: 1d           dec  e
67d6: 11 ff 08     ld   de,$08FF
67d9: 1d           dec  e
67da: 11 ff 09     ld   de,$09FF
67dd: 1d           dec  e
67de: 11 ff 01     ld   de,$01FF
67e1: 00           nop
67e2: 1d           dec  e
67e3: 11 ff 44     ld   de,$44FF
67e6: 45           ld   b,l
67e7: 48           ld   c,b
67e8: 49           ld   c,c
67e9: 4c           ld   c,h
67ea: 4d           ld   c,l
67eb: 2d           dec  l
67ec: 3c           inc  a
67ed: 30 ff        jr   nc,$67EE
67ef: 46           ld   b,(hl)
67f0: 47           ld   b,a
67f1: 4a           ld   c,d
67f2: 4b           ld   c,e
67f3: 4e           ld   c,(hl)
67f4: 4f           ld   c,a
67f5: 2d           dec  l
67f6: 3d           dec  a
67f7: 31 ff 00     ld   sp,$00FF
67fa: ff           rst  $38
67fb: 18 17        jr   $6814
67fd: 0e 2d        ld   c,$2D
67ff: 18 1b        jr   $681C
6801: 2d           dec  l
6802: 1d           dec  e
6803: 20 18        jr   nz,$681D
6805: 2d           dec  l
6806: 19           add  hl,de
6807: 15           dec  d
6808: 0a           ld   a,(bc)
6809: 22 0e 1b     ld   ($1B0E),hl
680c: ff           rst  $38
680d: 2d           dec  l
680e: 2d           dec  l
680f: 2d           dec  l
6810: 2d           dec  l
6811: ff           rst  $38
6812: 01 1e 19     ld   bc,$191E
6815: ff           rst  $38
6816: 02           ld   (bc),a
6817: 1e 19        ld   e,$19
6819: ff           rst  $38
681a: 2d           dec  l
681b: 2d           dec  l
681c: 2d           dec  l
681d: 2d           dec  l
681e: 2d           dec  l
681f: 2d           dec  l
6820: 2d           dec  l
6821: ff           rst  $38
6822: 2d           dec  l
6823: 2d           dec  l
6824: 2d           dec  l
6825: 2d           dec  l
6826: 2d           dec  l
6827: 2d           dec  l
6828: 00           nop
6829: ff           rst  $38
682a: 2d           dec  l
682b: 2d           dec  l
682c: 2d           dec  l
682d: ff           rst  $38
682e: 2d           dec  l
682f: 2d           dec  l
6830: 2d           dec  l
6831: 2d           dec  l
6832: 2d           dec  l
6833: 2d           dec  l
6834: 2d           dec  l
6835: 2d           dec  l
6836: 2d           dec  l
6837: 2d           dec  l
6838: 2d           dec  l
6839: 2d           dec  l
683a: 2d           dec  l
683b: 2d           dec  l
683c: 2d           dec  l
683d: 2d           dec  l
683e: 2d           dec  l
683f: 2d           dec  l
6840: ff           rst  $38
6841: 0e 21        ld   c,$21
6843: 0c           inc  c
6844: 0e 15        ld   c,$15
6846: 15           dec  d
6847: 0e 17        ld   c,$17
6849: 1d           dec  e
684a: 2d           dec  l
684b: 19           add  hl,de
684c: 15           dec  d
684d: 0a           ld   a,(bc)
684e: 22 0e 1b     ld   ($1B0E),hl
6851: 1c           inc  e
6852: ff           rst  $38
6853: 1c           inc  e
6854: 11 12 0e     ld   de,$0E12
6857: 15           dec  d
6858: 0d           dec  c
6859: ff           rst  $38
685a: 15           dec  d
685b: 0a           ld   a,(bc)
685c: 1c           inc  e
685d: 0e 1b        ld   c,$1B
685f: 2d           dec  l
6860: ff           rst  $38
6861: 16 12        ld   d,$12
6863: 1c           inc  e
6864: 1c           inc  e
6865: 12           ld   (de),a
6866: 15           dec  d
6867: 0e ff        ld   c,$FF
6869: 0c           inc  c
686a: 18 17        jr   $6883
686c: 1d           dec  e
686d: 12           ld   (de),a
686e: 17           rla
686f: 1e 0e        ld   e,$0E
6871: 2d           dec  l
6872: 19           add  hl,de
6873: 15           dec  d
6874: 0a           ld   a,(bc)
6875: 22 2d 2a     ld   ($2A2D),hl
6878: ff           rst  $38
6879: 22 0e 1c     ld   ($1C0E),hl
687c: 26 26        ld   h,$26
687e: 26 ff        ld   h,$FF
6880: 17           rla
6881: 18 2d        jr   $68B0
6883: 26 26        ld   h,$26
6885: 26 ff        ld   h,$FF
6887: 01 00 ff     ld   bc,$FF00
688a: 00           nop
688b: 09           add  hl,bc
688c: ff           rst  $38
688d: 00           nop
688e: 08           ex   af,af'
688f: ff           rst  $38
6890: 00           nop
6891: 07           rlca
6892: ff           rst  $38
6893: 00           nop
6894: 06 ff        ld   b,$FF
6896: 00           nop
6897: 05           dec  b
6898: ff           rst  $38
6899: 00           nop
689a: 04           inc  b
689b: ff           rst  $38
689c: 00           nop
689d: 03           inc  bc
689e: ff           rst  $38
689f: 00           nop
68a0: 02           ld   (bc),a
68a1: ff           rst  $38
68a2: 00           nop
68a3: 01 ff 00     ld   bc,$00FF
68a6: 00           nop
68a7: ff           rst  $38
68a8: 12           ld   (de),a
68a9: 17           rla
68aa: 1c           inc  e
68ab: 0e 1b        ld   c,$1B
68ad: 1d           dec  e
68ae: 2d           dec  l
68af: 0c           inc  c
68b0: 18 12        jr   $68C4
68b2: 17           rla
68b3: 2d           dec  l
68b4: 24           inc  h
68b5: 24           inc  h
68b6: 24           inc  h
68b7: ff           rst  $38
68b8: 19           add  hl,de
68b9: 1e 1c        ld   e,$1C
68bb: 11 2d 1c     ld   de,$1C2D
68be: 11 18 18     ld   de,$1818
68c1: 1d           dec  e
68c2: 2d           dec  l
68c3: 29           add  hl,hl
68c4: 2d           dec  l
68c5: 1c           inc  e
68c6: 1d           dec  e
68c7: 0a           ld   a,(bc)
68c8: 1b           dec  de
68c9: 1d           dec  e
68ca: 2d           dec  l
68cb: 0b           dec  bc
68cc: 1e 1d        ld   e,$1D
68ce: 1d           dec  e
68cf: 18 17        jr   $68E8
68d1: ff           rst  $38
68d2: 19           add  hl,de
68d3: 1e 1c        ld   e,$1C
68d5: 11 2d 1c     ld   de,$1C2D
68d8: 1d           dec  e
68d9: 0a           ld   a,(bc)
68da: 1b           dec  de
68db: 1d           dec  e
68dc: 2d           dec  l
68dd: 0b           dec  bc
68de: 1e 1d        ld   e,$1D
68e0: 1d           dec  e
68e1: 18 17        jr   $68FA
68e3: 2d           dec  l
68e4: 18 17        jr   $68FD
68e6: 15           dec  d
68e7: 22 ff 0e     ld   ($0EFF),hl
68ea: 21 1d 0e     ld   hl,$0E1D
68ed: 17           rla
68ee: 0d           dec  c
68ef: 2d           dec  l
68f0: 19           add  hl,de
68f1: 15           dec  d
68f2: 0a           ld   a,(bc)
68f3: 22 ff 05     ld   ($05FF),hl
68f6: 00           nop
68f7: 00           nop
68f8: 00           nop
68f9: 00           nop
68fa: 2d           dec  l
68fb: 19           add  hl,de
68fc: 1d           dec  e
68fd: 1c           inc  e
68fe: 26 ff        ld   h,$FF
6900: 01 00 00     ld   bc,$0000
6903: 00           nop
6904: 00           nop
6905: 00           nop
6906: 2d           dec  l
6907: 19           add  hl,de
6908: 1d           dec  e
6909: 1c           inc  e
690a: 26 ff        ld   h,$FF
690c: 01 05 00     ld   bc,$0005
690f: 00           nop
6910: 00           nop
6911: 00           nop
6912: 2d           dec  l
6913: 19           add  hl,de
6914: 1d           dec  e
6915: 1c           inc  e
6916: 26 ff        ld   h,$FF
6918: 02           ld   (bc),a
6919: 00           nop
691a: 00           nop
691b: 00           nop
691c: 00           nop
691d: 00           nop
691e: 2d           dec  l
691f: 19           add  hl,de
6920: 1d           dec  e
6921: 1c           inc  e
6922: 26 ff        ld   h,$FF
6924: cd 48 04     call $0448
6927: cd b3 05     call $05B3
692a: 11 c5 f1     ld   de,$F1C5
692d: cd 5c 6a     call $6A5C
6930: 11 c5 f4     ld   de,$F4C5
6933: cd 5c 6a     call $6A5C
6936: 21 b4 6a     ld   hl,$6AB4
6939: cd 8c 6a     call $6A8C
693c: 21 c3 6a     ld   hl,$6AC3
693f: cd 8c 6a     call $6A8C
6942: 21 d2 6a     ld   hl,$6AD2
6945: cd 8c 6a     call $6A8C
6948: 21 db 6a     ld   hl,$6ADB
694b: cd 8c 6a     call $6A8C
694e: 21 f6 6a     ld   hl,$6AF6
6951: cd 8c 6a     call $6A8C
6954: 21 e4 6a     ld   hl,$6AE4
6957: cd 8c 6a     call $6A8C
695a: 21 ff 6a     ld   hl,$6AFF
695d: cd 8c 6a     call $6A8C
6960: 21 22 6b     ld   hl,$6B22
6963: cd 8c 6a     call $6A8C
6966: 21 2b 6b     ld   hl,$6B2B
6969: cd 8c 6a     call $6A8C
696c: 21 3d 6b     ld   hl,$6B3D
696f: cd 8c 6a     call $6A8C
6972: 3e 01        ld   a,$01
6974: cd a3 04     call $04A3
6977: 3a 09 c8     ld   a,($C809)
697a: 11 c7 f1     ld   de,$F1C7
697d: cd 6d 6a     call $6A6D
6980: 3a 0a c8     ld   a,($C80A)
6983: 11 c7 f4     ld   de,$F4C7
6986: cd 6d 6a     call $6A6D
6989: 3a 09 c8     ld   a,($C809)
698c: cb 6f        bit  5,a
698e: 21 60 6b     ld   hl,$6B60
6991: 20 03        jr   nz,$6996
6993: 21 50 6b     ld   hl,$6B50
6996: cd 8c 6a     call $6A8C
6999: 3a 09 c8     ld   a,($C809)
699c: cb 67        bit  4,a
699e: 21 70 6b     ld   hl,$6B70
69a1: 20 03        jr   nz,$69A6
69a3: 21 7a 6b     ld   hl,$6B7A
69a6: cd 8c 6a     call $6A8C
69a9: 3a 09 c8     ld   a,($C809)
69ac: cb 5f        bit  3,a
69ae: 21 8a 6b     ld   hl,$6B8A
69b1: 20 03        jr   nz,$69B6
69b3: 21 84 6b     ld   hl,$6B84
69b6: cd 8c 6a     call $6A8C
69b9: 3a 09 c8     ld   a,($C809)
69bc: e6 07        and  $07
69be: fe 07        cp   $07
69c0: 20 08        jr   nz,$69CA
69c2: 21 90 6b     ld   hl,$6B90
69c5: cd 8c 6a     call $6A8C
69c8: 18 2a        jr   $69F4
69ca: 21 11 6b     ld   hl,$6B11
69cd: cd 8c 6a     call $6A8C
69d0: 21 19 6b     ld   hl,$6B19
69d3: cd 8c 6a     call $6A8C
69d6: 3a 09 c8     ld   a,($C809)
69d9: e6 07        and  $07
69db: 87           add  a,a
69dc: 5f           ld   e,a
69dd: 16 00        ld   d,$00
69df: 21 9e 6a     ld   hl,$6A9E
69e2: 19           add  hl,de
69e3: eb           ex   de,hl
69e4: 2a f0 c1     ld   hl,($C1F0)
69e7: 01 0b f3     ld   bc,$F30B
69ea: 09           add  hl,bc
69eb: 1a           ld   a,(de)
69ec: 77           ld   (hl),a
69ed: 13           inc  de
69ee: 01 06 00     ld   bc,$0006
69f1: 09           add  hl,bc
69f2: 1a           ld   a,(de)
69f3: 77           ld   (hl),a
69f4: 3a 0a c8     ld   a,($C80A)
69f7: e6 30        and  $30
69f9: 1f           rra
69fa: 1f           rra
69fb: 1f           rra
69fc: 21 ac 6a     ld   hl,$6AAC
69ff: 4f           ld   c,a
6a00: 06 00        ld   b,$00
6a02: 09           add  hl,bc
6a03: 7e           ld   a,(hl)
6a04: 23           inc  hl
6a05: 66           ld   h,(hl)
6a06: 6f           ld   l,a
6a07: cd 8c 6a     call $6A8C
6a0a: 3a 0a c8     ld   a,($C80A)
6a0d: 0f           rrca
6a0e: 0f           rrca
6a0f: e6 03        and  $03
6a11: 2a f0 c1     ld   hl,($C1F0)
6a14: 11 de f5     ld   de,$F5DE
6a17: 19           add  hl,de
6a18: 77           ld   (hl),a
6a19: db 00        in   a,($00)
6a1b: cb 4f        bit  1,a
6a1d: 28 fa        jr   z,$6A19
6a1f: 3e 23        ld   a,$23
6a21: cd 8d 10     call $108D
6a24: 32 03 e8     ld   ($E803),a
6a27: db 00        in   a,($00)
6a29: cb 4f        bit  1,a
6a2b: 28 fa        jr   z,$6A27
6a2d: 3a 0a c8     ld   a,($C80A)
6a30: e6 03        and  $03
6a32: cd 8d 10     call $108D
6a35: 32 03 e8     ld   ($E803),a
6a38: db 00        in   a,($00)
6a3a: cb 57        bit  2,a
6a3c: 20 fa        jr   nz,$6A38
6a3e: 00           nop
6a3f: 00           nop
6a40: 00           nop
6a41: 00           nop
6a42: 00           nop
6a43: 00           nop
6a44: 00           nop
6a45: 00           nop
6a46: 3a 03 e8     ld   a,($E803)
6a49: 2a f0 c1     ld   hl,($C1F0)
6a4c: 11 5e f6     ld   de,$F65E
6a4f: 19           add  hl,de
6a50: 77           ld   (hl),a
6a51: 3a 09 c8     ld   a,($C809)
6a54: e6 40        and  $40
6a56: c2 72 69     jp   nz,$6972
6a59: c3 00 00     jp   $0000
6a5c: 2a f0 c1     ld   hl,($C1F0)
6a5f: 19           add  hl,de
6a60: 11 40 00     ld   de,$0040
6a63: 3e 01        ld   a,$01
6a65: 06 08        ld   b,$08
6a67: 77           ld   (hl),a
6a68: 3c           inc  a
6a69: 19           add  hl,de
6a6a: 10 fb        djnz $6A67
6a6c: c9           ret
6a6d: 2a f0 c1     ld   hl,($C1F0)
6a70: 19           add  hl,de
6a71: 4f           ld   c,a
6a72: 06 08        ld   b,$08
6a74: cb 01        rlc  c
6a76: 11 85 6b     ld   de,$6B85
6a79: 38 03        jr   c,$6A7E
6a7b: 11 8b 6b     ld   de,$6B8B
6a7e: e5           push hl
6a7f: cd 95 6a     call $6A95
6a82: e1           pop  hl
6a83: d5           push de
6a84: 11 40 00     ld   de,$0040
6a87: 19           add  hl,de
6a88: d1           pop  de
6a89: 10 e9        djnz $6A74
6a8b: c9           ret
6a8c: 5e           ld   e,(hl)
6a8d: 23           inc  hl
6a8e: 56           ld   d,(hl)
6a8f: eb           ex   de,hl
6a90: ed 4b f0 c1  ld   bc,($C1F0)
6a94: 09           add  hl,bc
6a95: 13           inc  de
6a96: 1a           ld   a,(de)
6a97: fe ff        cp   $FF
6a99: c8           ret  z
6a9a: 77           ld   (hl),a
6a9b: 23           inc  hl
6a9c: 18 f7        jr   $6A95
6a9e: 01 01 01     ld   bc,$0101
6aa1: 02           ld   (bc),a
6aa2: 01 03 02     ld   bc,$0203
6aa5: 01 02 03     ld   bc,$0302
6aa8: 03           inc  bc
6aa9: 01 03 01     ld   bc,$0103
6aac: a0           and  b
6aad: 6b           ld   l,e
6aae: a8           xor  b
6aaf: 6b           ld   l,e
6ab0: b1           or   c
6ab1: 6b           ld   l,e
6ab2: ba           cp   d
6ab3: 6b           ld   l,e
6ab4: 4b           ld   c,e
6ab5: f1           pop  af
6ab6: 0d           dec  c
6ab7: 12           ld   (de),a
6ab8: 19           add  hl,de
6ab9: 2d           dec  l
6aba: 1c           inc  e
6abb: 20 12        jr   nz,$6ACF
6abd: 1d           dec  e
6abe: 0c           inc  c
6abf: 11 2d 01     ld   de,$012D
6ac2: ff           rst  $38
6ac3: 4b           ld   c,e
6ac4: f4 0d 12     call p,$120D
6ac7: 19           add  hl,de
6ac8: 2d           dec  l
6ac9: 1c           inc  e
6aca: 20 12        jr   nz,$6ADE
6acc: 1d           dec  e
6acd: 0c           inc  c
6ace: 11 2d 02     ld   de,$022D
6ad1: ff           rst  $38
6ad2: cb f4        set  6,h
6ad4: 1e 17        ld   e,$17
6ad6: 1e 1c        ld   e,$1C
6ad8: 0e 0d        ld   c,$0D
6ada: ff           rst  $38
6adb: 0b           dec  bc
6adc: f5           push af
6add: 1e 17        ld   e,$17
6adf: 1e 1c        ld   e,$1C
6ae1: 0e 0d        ld   c,$0D
6ae3: ff           rst  $38
6ae4: 0b           dec  bc
6ae5: f2 0d 12     jp   p,$120D
6ae8: 19           add  hl,de
6ae9: 2d           dec  l
6aea: 1c           inc  e
6aeb: 20 12        jr   nz,$6AFF
6aed: 1d           dec  e
6aee: 0c           inc  c
6aef: 11 2d 1d     ld   de,$1D2D
6af2: 0e 1c        ld   c,$1C
6af4: 1d           dec  e
6af5: ff           rst  $38
6af6: cb f1        set  6,c
6af8: 1e 17        ld   e,$17
6afa: 1e 1c        ld   e,$1C
6afc: 0e 0d        ld   c,$0D
6afe: ff           rst  $38
6aff: cb f2        set  6,d
6b01: 0a           ld   a,(bc)
6b02: 0d           dec  c
6b03: 1f           rra
6b04: 0e 1b        ld   c,$1B
6b06: 1d           dec  e
6b07: 12           ld   (de),a
6b08: 1c           inc  e
6b09: 0e 2d        ld   c,$2D
6b0b: 1c           inc  e
6b0c: 18 1e        jr   $6B2C
6b0e: 17           rla
6b0f: 0d           dec  c
6b10: ff           rst  $38
6b11: 0c           inc  c
6b12: f3           di
6b13: 0c           inc  c
6b14: 18 12        jr   $6B28
6b16: 17           rla
6b17: 2d           dec  l
6b18: ff           rst  $38
6b19: 12           ld   (de),a
6b1a: f3           di
6b1b: 0c           inc  c
6b1c: 1b           dec  de
6b1d: 0e 0d        ld   c,$0D
6b1f: 12           ld   (de),a
6b20: 1d           dec  e
6b21: ff           rst  $38
6b22: 4b           ld   c,e
6b23: f5           push af
6b24: 0e 21        ld   c,$21
6b26: 0c           inc  c
6b27: 0e 17        ld   c,$17
6b29: 1d           dec  e
6b2a: ff           rst  $38
6b2b: cb f5        set  6,l
6b2d: 10 0a        djnz $6B39
6b2f: 16 0e        ld   d,$0E
6b31: 2d           dec  l
6b32: 0d           dec  c
6b33: 12           ld   (de),a
6b34: 0f           rrca
6b35: 0f           rrca
6b36: 12           ld   (de),a
6b37: 0c           inc  c
6b38: 1e 15        ld   e,$15
6b3a: 1d           dec  e
6b3b: 22 ff 4b     ld   ($4BFF),hl
6b3e: f6 17        or   $17
6b40: 1e 16        ld   e,$16
6b42: 0b           dec  bc
6b43: 0e 1b        ld   c,$1B
6b45: 2d           dec  l
6b46: 18 0f        jr   $6B57
6b48: 2d           dec  l
6b49: 11 0e 1b     ld   de,$1B0E
6b4c: 18 0e        jr   $6B5C
6b4e: 1c           inc  e
6b4f: ff           rst  $38
6b50: 4b           ld   c,e
6b51: f2 17 18     jp   p,$1817
6b54: 1b           dec  de
6b55: 16 0a        ld   d,$0A
6b57: 15           dec  d
6b58: 2d           dec  l
6b59: 1c           inc  e
6b5a: 0c           inc  c
6b5b: 1b           dec  de
6b5c: 0e 0e        ld   c,$0E
6b5e: 17           rla
6b5f: ff           rst  $38
6b60: 4b           ld   c,e
6b61: f2 12 17     jp   p,$1712
6b64: 1f           rra
6b65: 0e 1b        ld   c,$1B
6b67: 1d           dec  e
6b68: 2d           dec  l
6b69: 1c           inc  e
6b6a: 0c           inc  c
6b6b: 1b           dec  de
6b6c: 0e 0e        ld   c,$0E
6b6e: 17           rla
6b6f: ff           rst  $38
6b70: 8b           adc  a,e
6b71: f2 1e 19     jp   p,$191E
6b74: 1b           dec  de
6b75: 12           ld   (de),a
6b76: 10 11        djnz $6B89
6b78: 1d           dec  e
6b79: ff           rst  $38
6b7a: 8b           adc  a,e
6b7b: f2 1d 0a     jp   p,$0A1D
6b7e: 0b           dec  bc
6b7f: 15           dec  d
6b80: 0e 2d        ld   c,$2D
6b82: 2d           dec  l
6b83: ff           rst  $38
6b84: dd           db   $dd
6b85: f2 18 17     jp   p,$1718
6b88: 2d           dec  l
6b89: ff           rst  $38
6b8a: dd           db   $dd
6b8b: f2 18 0f     jp   p,$0F18
6b8e: 0f           rrca
6b8f: ff           rst  $38
6b90: 0b           dec  bc
6b91: f3           di
6b92: 0f           rrca
6b93: 1b           dec  de
6b94: 0e 0e        ld   c,$0E
6b96: 2d           dec  l
6b97: 19           add  hl,de
6b98: 15           dec  d
6b99: 0a           ld   a,(bc)
6b9a: 22 2d 2d     ld   ($2D2D),hl
6b9d: 2d           dec  l
6b9e: 2d           dec  l
6b9f: ff           rst  $38
6ba0: 52           ld   d,d
6ba1: f5           push af
6ba2: 05           dec  b
6ba3: 00           nop
6ba4: 00           nop
6ba5: 00           nop
6ba6: 00           nop
6ba7: ff           rst  $38
6ba8: 52           ld   d,d
6ba9: f5           push af
6baa: 01 00 00     ld   bc,$0000
6bad: 00           nop
6bae: 00           nop
6baf: 00           nop
6bb0: ff           rst  $38
6bb1: 52           ld   d,d
6bb2: f5           push af
6bb3: 01 05 00     ld   bc,$0005
6bb6: 00           nop
6bb7: 00           nop
6bb8: 00           nop
6bb9: ff           rst  $38
6bba: 52           ld   d,d
6bbb: f5           push af
6bbc: 02           ld   (bc),a
6bbd: 00           nop
6bbe: 00           nop
6bbf: 00           nop
6bc0: 00           nop
6bc1: 00           nop
6bc2: ff           rst  $38
6bc3: d3 00        out  ($00),a
6bc5: d3 01        out  ($01),a
6bc7: d3 0e        out  ($0E),a
6bc9: d3 0f        out  ($0F),a
6bcb: d3 03        out  ($03),a
6bcd: d3 05        out  ($05),a
6bcf: d3 08        out  ($08),a
6bd1: 01 00 10     ld   bc,$1000
6bd4: 21 00 c0     ld   hl,$C000
6bd7: 3e ff        ld   a,$FF
6bd9: 77           ld   (hl),a
6bda: 96           sub  (hl)
6bdb: 20 11        jr   nz,$6BEE
6bdd: 77           ld   (hl),a
6bde: 96           sub  (hl)
6bdf: 20 0d        jr   nz,$6BEE
6be1: 23           inc  hl
6be2: 0b           dec  bc
6be3: 79           ld   a,c
6be4: b0           or   b
6be5: 20 f0        jr   nz,$6BD7
6be7: 21 01 c8     ld   hl,$C801
6bea: 36 aa        ld   (hl),$AA
6bec: 18 6e        jr   $6C5C
6bee: eb           ex   de,hl
6bef: fd 21 ba 6c  ld   iy,$6CBA
6bf3: 21 0b f3     ld   hl,$F30B
6bf6: dd 21 fc 6b  ld   ix,$6BFC
6bfa: 18 20        jr   $6C1C
6bfc: 21 18 f3     ld   hl,$F318
6bff: 7b           ld   a,e
6c00: e6 0f        and  $0F
6c02: 77           ld   (hl),a
6c03: 2b           dec  hl
6c04: 7b           ld   a,e
6c05: 0f           rrca
6c06: 0f           rrca
6c07: 0f           rrca
6c08: 0f           rrca
6c09: e6 0f        and  $0F
6c0b: 77           ld   (hl),a
6c0c: 2b           dec  hl
6c0d: 7a           ld   a,d
6c0e: e6 0f        and  $0F
6c10: 77           ld   (hl),a
6c11: 2b           dec  hl
6c12: 7a           ld   a,d
6c13: 0f           rrca
6c14: 0f           rrca
6c15: 0f           rrca
6c16: 0f           rrca
6c17: e6 0f        and  $0F
6c19: 77           ld   (hl),a
6c1a: 18 fe        jr   $6C1A
6c1c: d9           exx
6c1d: 21 00 d0     ld   hl,$D000
6c20: 11 01 d0     ld   de,$D001
6c23: 01 ff 07     ld   bc,$07FF
6c26: 36 00        ld   (hl),$00
6c28: ed b0        ldir
6c2a: 23           inc  hl
6c2b: 13           inc  de
6c2c: 01 ff 07     ld   bc,$07FF
6c2f: 36 00        ld   (hl),$00
6c31: ed b0        ldir
6c33: 21 00 f0     ld   hl,$F000
6c36: 11 01 f0     ld   de,$F001
6c39: 01 ff 07     ld   bc,$07FF
6c3c: 36 2d        ld   (hl),$2D
6c3e: ed b0        ldir
6c40: 23           inc  hl
6c41: 13           inc  de
6c42: 11 01 f8     ld   de,$F801
6c45: 01 ff 07     ld   bc,$07FF
6c48: 36 28        ld   (hl),$28
6c4a: ed b0        ldir
6c4c: d9           exx
6c4d: fd 7e 00     ld   a,(iy+$00)
6c50: fe ff        cp   $FF
6c52: 28 06        jr   z,$6C5A
6c54: 77           ld   (hl),a
6c55: 23           inc  hl
6c56: fd 23        inc  iy
6c58: 18 f3        jr   $6C4D
6c5a: dd e9        jp   (ix)
6c5c: af           xor  a
6c5d: 6f           ld   l,a
6c5e: 67           ld   h,a
6c5f: 11 ce 6c     ld   de,$6CCE
6c62: 06 03        ld   b,$03
6c64: 86           add  a,(hl)
6c65: 23           inc  hl
6c66: 4f           ld   c,a
6c67: cb 78        bit  7,b
6c69: 28 0c        jr   z,$6C77
6c6b: 7d           ld   a,l
6c6c: fe fa        cp   $FA
6c6e: 20 0b        jr   nz,$6C7B
6c70: 7c           ld   a,h
6c71: fe bf        cp   $BF
6c73: 28 16        jr   z,$6C8B
6c75: 18 04        jr   $6C7B
6c77: 7c           ld   a,h
6c78: e6 3f        and  $3F
6c7a: b5           or   l
6c7b: 79           ld   a,c
6c7c: 20 e6        jr   nz,$6C64
6c7e: 78           ld   a,b
6c7f: 3d           dec  a
6c80: 20 09        jr   nz,$6C8B
6c82: cb f8        set  7,b
6c84: d3 09        out  ($09),a
6c86: 26 80        ld   h,$80
6c88: 79           ld   a,c
6c89: 18 d9        jr   $6C64
6c8b: 1a           ld   a,(de)
6c8c: b9           cp   c
6c8d: 20 11        jr   nz,$6CA0
6c8f: 13           inc  de
6c90: cb b8        res  7,b
6c92: 10 d0        djnz $6C64
6c94: d3 08        out  ($08),a
6c96: 3a 00 c8     ld   a,($C800)
6c99: fe ff        cp   $FF
6c9b: ca ff 00     jp   z,$00FF
6c9e: 18 05        jr   $6CA5
6ca0: 3e 03        ld   a,$03
6ca2: cb b8        res  7,b
6ca4: 90           sub  b
6ca5: 57           ld   d,a
6ca6: fd 21 c4 6c  ld   iy,$6CC4
6caa: 21 0d f3     ld   hl,$F30D
6cad: dd 21 b4 6c  ld   ix,$6CB4
6cb1: c3 1c 6c     jp   $6C1C
6cb4: 21 17 f3     ld   hl,$F317
6cb7: 72           ld   (hl),d
6cb8: 18 fe        jr   $6CB8
6cba: 1b           dec  de
6cbb: 0a           ld   a,(bc)
6cbc: 16 2d        ld   d,$2D
6cbe: 0c           inc  c
6cbf: 11 0e 0c     ld   de,$0C0E
6cc2: 14           inc  d
6cc3: ff           rst  $38
6cc4: 1b           dec  de
6cc5: 18 16        jr   $6CDD
6cc7: 2d           dec  l
6cc8: 0c           inc  c
6cc9: 11 0e 0c     ld   de,$0C0E
6ccc: 14           inc  d
6ccd: ff           rst  $38
6cce: 6f           ld   l,a
6ccf: 6d           ld   l,l
6cd0: 6d           ld   l,l
6cd1: b7           or   a
6cd2: cd bf 5d     call $5DBF
6cd5: 21 42 c0     ld   hl,$C042
6cd8: cb 7e        bit  7,(hl)
6cda: c2 c9 6e     jp   nz,$6EC9
6cdd: dd 7e 02     ld   a,(ix+$02)
6ce0: c6 08        add  a,$08
6ce2: fe 9d        cp   $9D
6ce4: d2 d7 6e     jp   nc,$6ED7
6ce7: 11 80 00     ld   de,$0080
6cea: 3e 88        ld   a,$88
6cec: 21 42 c0     ld   hl,$C042
6cef: cd 5e 4c     call $4C5E
6cf2: da 9a 6e     jp   c,$6E9A
6cf5: dd cb 06 76  bit  6,(ix+$06)
6cf9: 28 11        jr   z,$6D0C
6cfb: dd cb 06 b6  res  6,(ix+$06)
6cff: dd 7e 02     ld   a,(ix+$02)
6d02: c6 03        add  a,$03
6d04: dd 77 02     ld   (ix+$02),a
6d07: 21 42 c0     ld   hl,$C042
6d0a: cb 96        res  2,(hl)
6d0c: dd 35 11     dec  (ix+$11)
6d0f: 20 1f        jr   nz,$6D30
6d11: dd 6e 12     ld   l,(ix+$12)
6d14: dd 66 13     ld   h,(ix+$13)
6d17: cb 7e        bit  7,(hl)
6d19: 28 05        jr   z,$6D20
6d1b: 23           inc  hl
6d1c: 5e           ld   e,(hl)
6d1d: 23           inc  hl
6d1e: 56           ld   d,(hl)
6d1f: eb           ex   de,hl
6d20: 7e           ld   a,(hl)
6d21: dd 77 10     ld   (ix+$10),a
6d24: 23           inc  hl
6d25: 7e           ld   a,(hl)
6d26: dd 77 11     ld   (ix+$11),a
6d29: 23           inc  hl
6d2a: dd 75 12     ld   (ix+$12),l
6d2d: dd 74 13     ld   (ix+$13),h
6d30: 21 42 c0     ld   hl,$C042
6d33: cb 56        bit  2,(hl)
6d35: 28 23        jr   z,$6D5A
6d37: dd 34 15     inc  (ix+$15)
6d3a: dd 7e 15     ld   a,(ix+$15)
6d3d: fe 04        cp   $04
6d3f: 20 13        jr   nz,$6D54
6d41: 3e 18        ld   a,$18
6d43: 21 d7 6f     ld   hl,$6FD7
6d46: 01 fb 60     ld   bc,$60FB
6d49: cd 6a 5c     call $5C6A
6d4c: 3e 12        ld   a,$12
6d4e: cd a3 07     call $07A3
6d51: c3 97 6d     jp   $6D97
6d54: fe 08        cp   $08
6d56: 38 3f        jr   c,$6D97
6d58: cb 96        res  2,(hl)
6d5a: dd cb 10 6e  bit  5,(ix+$10)
6d5e: 28 1c        jr   z,$6D7C
6d60: dd 7e 11     ld   a,(ix+$11)
6d63: e6 0f        and  $0F
6d65: fe 08        cp   $08
6d67: 20 6b        jr   nz,$6DD4
6d69: 3e 18        ld   a,$18
6d6b: 01 fb 60     ld   bc,$60FB
6d6e: 21 e1 6f     ld   hl,$6FE1
6d71: cd 6a 5c     call $5C6A
6d74: 3e 12        ld   a,$12
6d76: cd a3 07     call $07A3
6d79: c3 d4 6d     jp   $6DD4
6d7c: dd cb 1e 46  bit  0,(ix+$1e)
6d80: 20 05        jr   nz,$6D87
6d82: dd 34 15     inc  (ix+$15)
6d85: 28 0a        jr   z,$6D91
6d87: dd cb 10 76  bit  6,(ix+$10)
6d8b: 28 0a        jr   z,$6D97
6d8d: dd cb 10 b6  res  6,(ix+$10)
6d91: dd 36 15 00  ld   (ix+$15),$00
6d95: cb d6        set  2,(hl)
6d97: dd 7e 10     ld   a,(ix+$10)
6d9a: e6 1f        and  $1F
6d9c: dd 77 08     ld   (ix+$08),a
6d9f: d6 09        sub  $09
6da1: 38 20        jr   c,$6DC3
6da3: fe 0f        cp   $0F
6da5: 30 1c        jr   nc,$6DC3
6da7: 3e 1d        ld   a,$1D
6da9: dd be 05     cp   (ix+$05)
6dac: 38 15        jr   c,$6DC3
6dae: dd cb 04 be  res  7,(ix+$04)
6db2: dd 77 05     ld   (ix+$05),a
6db5: dd 36 11 01  ld   (ix+$11),$01
6db9: dd 7e 0f     ld   a,(ix+$0f)
6dbc: 3d           dec  a
6dbd: cd 32 04     call $0432
6dc0: c3 d4 6d     jp   $6DD4
6dc3: 3a 42 c0     ld   a,($C042)
6dc6: e6 04        and  $04
6dc8: 28 07        jr   z,$6DD1
6dca: dd 7e 05     ld   a,(ix+$05)
6dcd: fe 1d        cp   $1D
6dcf: 28 03        jr   z,$6DD4
6dd1: cd da 5d     call $5DDA
6dd4: 11 c5 6f     ld   de,$6FC5
6dd7: dd cb 10 6e  bit  5,(ix+$10)
6ddb: 20 44        jr   nz,$6E21
6ddd: 3a 42 c0     ld   a,($C042)
6de0: e6 04        and  $04
6de2: dd 7e 05     ld   a,(ix+$05)
6de5: 28 0d        jr   z,$6DF4
6de7: 11 72 6f     ld   de,$6F72
6dea: fe 1d        cp   $1D
6dec: 28 33        jr   z,$6E21
6dee: 11 b2 6f     ld   de,$6FB2
6df1: c3 21 6e     jp   $6E21
6df4: fe 1d        cp   $1D
6df6: 28 19        jr   z,$6E11
6df8: dd 7e 08     ld   a,(ix+$08)
6dfb: 11 85 6f     ld   de,$6F85
6dfe: e6 0f        and  $0F
6e00: 28 1f        jr   z,$6E21
6e02: 11 94 6f     ld   de,$6F94
6e05: dd cb 08 66  bit  4,(ix+$08)
6e09: 20 16        jr   nz,$6E21
6e0b: 11 a3 6f     ld   de,$6FA3
6e0e: c3 21 6e     jp   $6E21
6e11: 21 3d 6f     ld   hl,$6F3D
6e14: 3a ca c0     ld   a,($C0CA)
6e17: e6 0c        and  $0C
6e19: 0f           rrca
6e1a: 5f           ld   e,a
6e1b: 16 00        ld   d,$00
6e1d: 19           add  hl,de
6e1e: 5e           ld   e,(hl)
6e1f: 23           inc  hl
6e20: 56           ld   d,(hl)
6e21: 21 42 c0     ld   hl,$C042
6e24: cb 4e        bit  1,(hl)
6e26: cb 8e        res  1,(hl)
6e28: 28 04        jr   z,$6E2E
6e2a: dd 36 03 9e  ld   (ix+$03),$9E
6e2e: cd 7b 03     call $037B
6e31: dd 36 03 88  ld   (ix+$03),$88
6e35: dd 6e 01     ld   l,(ix+$01)
6e38: dd 66 02     ld   h,(ix+$02)
6e3b: 11 00 fc     ld   de,$FC00
6e3e: 19           add  hl,de
6e3f: eb           ex   de,hl
6e40: dd 6e 04     ld   l,(ix+$04)
6e43: dd 66 05     ld   h,(ix+$05)
6e46: 01 00 04     ld   bc,$0400
6e49: dd 36 0d 0e  ld   (ix+$0d),$0E
6e4d: dd cb 10 6e  bit  5,(ix+$10)
6e51: 28 07        jr   z,$6E5A
6e53: 01 00 fc     ld   bc,$FC00
6e56: dd 36 0d 06  ld   (ix+$0d),$06
6e5a: 09           add  hl,bc
6e5b: dd 7e 1e     ld   a,(ix+$1e)
6e5e: e6 03        and  $03
6e60: c6 3a        add  a,$3A
6e62: 4f           ld   c,a
6e63: 06 8e        ld   b,$8E
6e65: dd 7e 0f     ld   a,(ix+$0f)
6e68: c6 09        add  a,$09
6e6a: cd 08 00     call $0008
6e6d: dd 7e 05     ld   a,(ix+$05)
6e70: fe 1d        cp   $1D
6e72: c8           ret  z
6e73: dd 6e 01     ld   l,(ix+$01)
6e76: dd 66 02     ld   h,(ix+$02)
6e79: 11 00 06     ld   de,$0600
6e7c: 19           add  hl,de
6e7d: eb           ex   de,hl
6e7e: dd 6e 04     ld   l,(ix+$04)
6e81: dd 66 05     ld   h,(ix+$05)
6e84: 01 00 04     ld   bc,$0400
6e87: 09           add  hl,bc
6e88: 3a ca c0     ld   a,($C0CA)
6e8b: e6 02        and  $02
6e8d: 0f           rrca
6e8e: c6 0e        add  a,$0E
6e90: 4f           ld   c,a
6e91: 06 8e        ld   b,$8E
6e93: dd 7e 0f     ld   a,(ix+$0f)
6e96: 3d           dec  a
6e97: c3 08 00     jp   $0008
6e9a: cb fe        set  7,(hl)
6e9c: dd 35 0f     dec  (ix+$0f)
6e9f: 3e 17        ld   a,$17
6ea1: 01 c0 00     ld   bc,$00C0
6ea4: cd 60 04     call $0460
6ea7: 38 20        jr   c,$6EC9
6ea9: e6 3f        and  $3F
6eab: d6 17        sub  $17
6ead: 07           rlca
6eae: 07           rlca
6eaf: 07           rlca
6eb0: 07           rlca
6eb1: 6f           ld   l,a
6eb2: 26 00        ld   h,$00
6eb4: 11 6d c4     ld   de,$C46D
6eb7: 19           add  hl,de
6eb8: 36 8a        ld   (hl),$8A
6eba: 23           inc  hl
6ebb: 23           inc  hl
6ebc: dd 7e 02     ld   a,(ix+$02)
6ebf: 77           ld   (hl),a
6ec0: 23           inc  hl
6ec1: 36 48        ld   (hl),$48
6ec3: 23           inc  hl
6ec4: 23           inc  hl
6ec5: dd 7e 05     ld   a,(ix+$05)
6ec8: 77           ld   (hl),a
6ec9: cd 90 4f     call $4F90
6ecc: d0           ret  nc
6ecd: dd 36 06 00  ld   (ix+$06),$00
6ed1: 3a 41 c0     ld   a,($C041)
6ed4: c3 8a 04     jp   $048A
6ed7: dd 35 0f     dec  (ix+$0f)
6eda: dd 7e 0f     ld   a,(ix+$0f)
6edd: 06 0c        ld   b,$0C
6edf: cd 32 04     call $0432
6ee2: 3c           inc  a
6ee3: 10 fa        djnz $6EDF
6ee5: dd 36 06 00  ld   (ix+$06),$00
6ee9: 3a 41 c0     ld   a,($C041)
6eec: c3 8a 04     jp   $048A
6eef: dd 7e 1e     ld   a,(ix+$1e)
6ef2: e6 fc        and  $FC
6ef4: 0f           rrca
6ef5: 5f           ld   e,a
6ef6: 16 00        ld   d,$00
6ef8: 21 eb 6f     ld   hl,$6FEB
6efb: 19           add  hl,de
6efc: 5e           ld   e,(hl)
6efd: 23           inc  hl
6efe: 56           ld   d,(hl)
6eff: eb           ex   de,hl
6f00: 7e           ld   a,(hl)
6f01: dd 36 01 00  ld   (ix+$01),$00
6f05: dd 77 02     ld   (ix+$02),a
6f08: 23           inc  hl
6f09: 7e           ld   a,(hl)
6f0a: dd 36 04 00  ld   (ix+$04),$00
6f0e: dd 77 05     ld   (ix+$05),a
6f11: dd 36 06 80  ld   (ix+$06),$80
6f15: dd 36 07 00  ld   (ix+$07),$00
6f19: 11 9b 5f     ld   de,$5F9B
6f1c: dd 73 09     ld   (ix+$09),e
6f1f: dd 72 0a     ld   (ix+$0a),d
6f22: dd 36 0b 04  ld   (ix+$0b),$04
6f26: dd 36 0c 04  ld   (ix+$0c),$04
6f2a: dd 36 0d 0e  ld   (ix+$0d),$0E
6f2e: dd 36 0e 0e  ld   (ix+$0e),$0E
6f32: dd 34 0f     inc  (ix+$0f)
6f35: dd 36 1a 06  ld   (ix+$1a),$06
6f39: 23           inc  hl
6f3a: c3 17 6d     jp   $6D17
6f3d: 45           ld   b,l
6f3e: 6f           ld   l,a
6f3f: 54           ld   d,h
6f40: 6f           ld   l,a
6f41: 45           ld   b,l
6f42: 6f           ld   l,a
6f43: 63           ld   h,e
6f44: 6f           ld   l,a
6f45: fc 0c 04     call m,$040C
6f48: 10 12        djnz $6F5C
6f4a: 14           inc  d
6f4b: 16 04        ld   d,$04
6f4d: 0c           inc  c
6f4e: 04           inc  b
6f4f: 11 13 15     ld   de,$1513
6f52: 17           rla
6f53: 81           add  a,c
6f54: fc 0c 04     call m,$040C
6f57: 10 18        djnz $6F71
6f59: 1a           ld   a,(de)
6f5a: 1c           inc  e
6f5b: 04           inc  b
6f5c: 0c           inc  c
6f5d: 04           inc  b
6f5e: 11 19 1b     ld   de,$1B19
6f61: 1d           dec  e
6f62: 81           add  a,c
6f63: fc 0c 04     call m,$040C
6f66: 10 1e        djnz $6F86
6f68: 20 22        jr   nz,$6F8C
6f6a: 04           inc  b
6f6b: 0c           inc  c
6f6c: 04           inc  b
6f6d: 11 1f 21     ld   de,$211F
6f70: 23           inc  hl
6f71: 81           add  a,c
6f72: f4 04 01     call p,$0104
6f75: 28 fc        jr   z,$6F73
6f77: 0c           inc  c
6f78: 04           inc  b
6f79: 10 24        djnz $6F9F
6f7b: 26 22        ld   h,$22
6f7d: 04           inc  b
6f7e: 0c           inc  c
6f7f: 04           inc  b
6f80: 11 25 27     ld   de,$2725
6f83: 23           inc  hl
6f84: 80           add  a,b
6f85: fc 0c 04     call m,$040C
6f88: 10 12        djnz $6F9C
6f8a: 14           inc  d
6f8b: 2b           dec  hl
6f8c: 04           inc  b
6f8d: 0c           inc  c
6f8e: 04           inc  b
6f8f: 11 13 15     ld   de,$1513
6f92: 2c           inc  l
6f93: 81           add  a,c
6f94: fc 0c 04     call m,$040C
6f97: 10 1e        djnz $6FB7
6f99: 30 32        jr   nc,$6FCD
6f9b: 04           inc  b
6f9c: 0c           inc  c
6f9d: 04           inc  b
6f9e: 11 1f 31     ld   de,$311F
6fa1: 33           inc  sp
6fa2: 81           add  a,c
6fa3: fc 0c 04     call m,$040C
6fa6: 10 18        djnz $6FC0
6fa8: 1a           ld   a,(de)
6fa9: 2e 04        ld   l,$04
6fab: 0c           inc  c
6fac: 04           inc  b
6fad: 11 19 2d     ld   de,$2D19
6fb0: 2f           cpl
6fb1: 81           add  a,c
6fb2: f4 04 01     call p,$0104
6fb5: 28 fc        jr   z,$6FB3
6fb7: 0c           inc  c
6fb8: 04           inc  b
6fb9: 10 24        djnz $6FDF
6fbb: 29           add  hl,hl
6fbc: 2b           dec  hl
6fbd: 04           inc  b
6fbe: 0c           inc  c
6fbf: 04           inc  b
6fc0: 11 25 2a     ld   de,$2A25
6fc3: 2c           inc  l
6fc4: 80           add  a,b
6fc5: f4 fc 02     call p,$02FC
6fc8: 38 39        jr   c,$7003
6fca: fc 04 03     call m,$0304
6fcd: 10 34        djnz $7003
6fcf: 36 04        ld   (hl),$04
6fd1: 04           inc  b
6fd2: 03           inc  bc
6fd3: 11 35 37     ld   de,$3735
6fd6: 81           add  a,c
6fd7: 7c           ld   a,h
6fd8: f8           ret  m
6fd9: 0e 03        ld   c,$03
6fdb: 8c           adc  a,h
6fdc: 09           add  hl,bc
6fdd: 05           dec  b
6fde: 02           ld   (bc),a
6fdf: 02           ld   (bc),a
6fe0: 02           ld   (bc),a
6fe1: 7c           ld   a,h
6fe2: f8           ret  m
6fe3: 0e fb        ld   c,$FB
6fe5: 8c           adc  a,h
6fe6: 09           add  hl,bc
6fe7: 05           dec  b
6fe8: 02           ld   (bc),a
6fe9: 02           ld   (bc),a
6fea: 02           ld   (bc),a
6feb: 0b           dec  bc
6fec: 70           ld   (hl),b
6fed: 1e 70        ld   e,$70
6fef: 2b           dec  hl
6ff0: 70           ld   (hl),b
6ff1: 3e 70        ld   a,$70
6ff3: 4b           ld   c,e
6ff4: 70           ld   (hl),b
6ff5: 5e           ld   e,(hl)
6ff6: 70           ld   (hl),b
6ff7: 6d           ld   l,l
6ff8: 70           ld   (hl),b
6ff9: 7a           ld   a,d
6ffa: 70           ld   (hl),b
6ffb: 8b           adc  a,e
6ffc: 70           ld   (hl),b
6ffd: 9e           sbc  a,(hl)
6ffe: 70           ld   (hl),b
6fff: bb           cp   e
7000: 70           ld   (hl),b
7001: ce 70        adc  a,$70
7003: e1           pop  hl
7004: 70           ld   (hl),b
7005: ec 70 03     call pe,$0370
7008: 71           ld   (hl),c
7009: 14           inc  d
700a: 71           ld   (hl),c
700b: 94           sub  h
700c: 1d           dec  e
700d: 18 08        jr   $7017
700f: 58           ld   e,b
7010: 10 1c        djnz $702E
7012: 20 54        jr   nz,$7068
7014: 00           nop
7015: 08           ex   af,af'
7016: 40           ld   b,b
7017: 20 10        jr   nz,$7029
7019: 04           inc  b
701a: 40           ld   b,b
701b: 80           add  a,b
701c: 21 71 94     ld   hl,$9471
701f: 30 18        jr   nc,$7039
7021: 08           ex   af,af'
7022: 54           ld   d,h
7023: 00           nop
7024: 20 10        jr   nz,$7036
7026: 18 10        jr   $7038
7028: 80           add  a,b
7029: 21 71 94     ld   hl,$9471
702c: 1d           dec  e
702d: 18 10        jr   $703F
702f: 00           nop
7030: 10 5c        djnz $708E
7032: 10 14        djnz $7048
7034: 00           nop
7035: 20 10        jr   nz,$7047
7037: 08           ex   af,af'
7038: 50           ld   d,b
7039: 20 10        jr   nz,$704B
703b: 80           add  a,b
703c: 2d           dec  l
703d: 70           ld   (hl),b
703e: 94           sub  h
703f: 50           ld   d,b
7040: 14           inc  d
7041: 00           nop
7042: 20 10        jr   nz,$7054
7044: 08           ex   af,af'
7045: 50           ld   d,b
7046: 20 10        jr   nz,$7058
7048: 80           add  a,b
7049: 21 71 94     ld   hl,$9471
704c: 1d           dec  e
704d: 18 20        jr   $706F
704f: 5c           ld   e,h
7050: 10 00        djnz $7052
7052: 10 04        djnz $7058
7054: 10 08        djnz $705E
7056: 10 0c        djnz $7064
7058: 00           nop
7059: 20 10        jr   nz,$706B
705b: 80           add  a,b
705c: 4d           ld   c,l
705d: 70           ld   (hl),b
705e: 94           sub  h
705f: 30 18        jr   nc,$7079
7061: 20 4c        jr   nz,$70AF
7063: 00           nop
7064: 18 10        jr   $7076
7066: 20 10        jr   nz,$7078
7068: 00           nop
7069: 30 80        jr   nc,$6FEB
706b: 62           ld   h,d
706c: 70           ld   (hl),b
706d: 94           sub  h
706e: 1d           dec  e
706f: 18 08        jr   $7079
7071: 20 10        jr   nz,$7083
7073: 18 20        jr   $7095
7075: 08           ex   af,af'
7076: 30 80        jr   nc,$6FF8
7078: 6f           ld   l,a
7079: 70           ld   (hl),b
707a: 94           sub  h
707b: 30 18        jr   nc,$7095
707d: 08           ex   af,af'
707e: 58           ld   e,b
707f: 18 54        jr   $70D5
7081: 00           nop
7082: 20 10        jr   nz,$7094
7084: 00           nop
7085: 30 04        jr   nc,$708B
7087: 10 80        djnz $7009
7089: 21 71 94     ld   hl,$9471
708c: 1d           dec  e
708d: 18 10        jr   $709F
708f: 20 17        jr   nz,$70A8
7091: 00           nop
7092: 20 04        jr   nz,$7098
7094: 18 08        jr   $709E
7096: 38 0c        jr   c,$70A4
7098: 18 10        jr   $70AA
709a: 00           nop
709b: 80           add  a,b
709c: 8d           adc  a,l
709d: 70           ld   (hl),b
709e: 94           sub  h
709f: 48           ld   c,b
70a0: 18 08        jr   $70AA
70a2: 14           inc  d
70a3: 20 50        jr   nz,$70F5
70a5: 00           nop
70a6: 08           ex   af,af'
70a7: 30 00        jr   nc,$70A9
70a9: 18 1c        jr   $70C7
70ab: 08           ex   af,af'
70ac: 18 08        jr   $70B6
70ae: 12           ld   (de),a
70af: 00           nop
70b0: 20 10        jr   nz,$70C2
70b2: 00           nop
70b3: 28 1c        jr   z,$70D1
70b5: 20 18        jr   nz,$70CF
70b7: 00           nop
70b8: 80           add  a,b
70b9: 21 71 94     ld   hl,$9471
70bc: 30 18        jr   nc,$70D6
70be: 18 14        jr   $70D4
70c0: 10 10        djnz $70D2
70c2: 00           nop
70c3: 20 10        jr   nz,$70D5
70c5: 00           nop
70c6: 30 1c        jr   nc,$70E4
70c8: 20 18        jr   nz,$70E2
70ca: 00           nop
70cb: 80           add  a,b
70cc: 21 71 94     ld   hl,$9471
70cf: 1d           dec  e
70d0: 18 08        jr   $70DA
70d2: 20 10        jr   nz,$70E4
70d4: 00           nop
70d5: 20 1c        jr   nz,$70F3
70d7: 08           ex   af,af'
70d8: 18 08        jr   $70E2
70da: 14           inc  d
70db: 08           ex   af,af'
70dc: 10 00        djnz $70DE
70de: 80           add  a,b
70df: d0           ret  nc
70e0: 70           ld   (hl),b
70e1: 94           sub  h
70e2: 48           ld   c,b
70e3: 18 20        jr   $7105
70e5: 12           ld   (de),a
70e6: 00           nop
70e7: 20 10        jr   nz,$70F9
70e9: 80           add  a,b
70ea: 21 71 94     ld   hl,$9471
70ed: 28 58        jr   z,$7147
70ef: 10 14        djnz $7105
70f1: 00           nop
70f2: 20 10        jr   nz,$7104
70f4: 00           nop
70f5: 20 1c        jr   nz,$7113
70f7: 10 14        djnz $710D
70f9: 10 50        djnz $714B
70fb: 00           nop
70fc: 20 10        jr   nz,$710E
70fe: 18 00        jr   $7100
7100: 80           add  a,b
7101: 21 71 94     ld   hl,$9471
7104: 1d           dec  e
7105: 18 40        jr   $7147
7107: 20 10        jr   nz,$7119
7109: 02           ld   (bc),a
710a: 30 08        jr   nc,$7114
710c: 30 0c        jr   nc,$711A
710e: 00           nop
710f: 20 10        jr   nz,$7121
7111: 80           add  a,b
7112: 21 71 94     ld   hl,$9471
7115: 30 18        jr   nc,$712F
7117: 20 58        jr   nz,$7171
7119: 28 00        jr   z,$711B
711b: 20 04        jr   nz,$7121
711d: 08           ex   af,af'
711e: 80           add  a,b
711f: 21 71 08     ld   hl,$0871
7122: ff           rst  $38
7123: 08           ex   af,af'
7124: ff           rst  $38
7125: 08           ex   af,af'
7126: ff           rst  $38
7127: 08           ex   af,af'
7128: ff           rst  $38
7129: 08           ex   af,af'
712a: ff           rst  $38
712b: 08           ex   af,af'
712c: ff           rst  $38
712d: 3e c8        ld   a,$C8
712f: cd ea 23     call $23EA
7132: fd cb 06 6e  bit  5,(iy+$06)
7136: 20 2b        jr   nz,$7163
7138: fd cb 06 76  bit  6,(iy+$06)
713c: 28 25        jr   z,$7163
713e: fd 7e 07     ld   a,(iy+$07)
7141: b7           or   a
7142: 28 07        jr   z,$714B
7144: fd cb 06 b6  res  6,(iy+$06)
7148: c3 63 71     jp   $7163
714b: fd cb 06 ee  set  5,(iy+$06)
714f: 3e 0f        ld   a,$0F
7151: cd a3 07     call $07A3
7154: fd 5e 01     ld   e,(iy+$01)
7157: fd 56 02     ld   d,(iy+$02)
715a: fd 6e 04     ld   l,(iy+$04)
715d: fd 66 05     ld   h,(iy+$05)
7160: cd 36 62     call $6236
7163: fd 36 07 10  ld   (iy+$07),$10
7167: 21 42 c0     ld   hl,$C042
716a: dd 34 10     inc  (ix+$10)
716d: 7e           ld   a,(hl)
716e: e6 70        and  $70
7170: 20 66        jr   nz,$71D8
7172: cb 7e        bit  7,(hl)
7174: 20 4e        jr   nz,$71C4
7176: 3a 3f c2     ld   a,($C23F)
7179: dd 96 02     sub  (ix+$02)
717c: 38 05        jr   c,$7183
717e: cb fe        set  7,(hl)
7180: c3 c4 71     jp   $71C4
7183: ed 44        neg
7185: fe 40        cp   $40
7187: 30 3b        jr   nc,$71C4
7189: fe 24        cp   $24
718b: 38 0b        jr   c,$7198
718d: ed 5f        ld   a,r
718f: 4f           ld   c,a
7190: 3a ca c0     ld   a,($C0CA)
7193: 81           add  a,c
7194: e6 03        and  $03
7196: 20 2c        jr   nz,$71C4
7198: dd 34 13     inc  (ix+$13)
719b: dd 7e 13     ld   a,(ix+$13)
719e: e6 03        and  $03
71a0: 5f           ld   e,a
71a1: 16 00        ld   d,$00
71a3: 21 a9 72     ld   hl,$72A9
71a6: 19           add  hl,de
71a7: 7e           ld   a,(hl)
71a8: 21 42 c0     ld   hl,$C042
71ab: b6           or   (hl)
71ac: 77           ld   (hl),a
71ad: dd 36 10 00  ld   (ix+$10),$00
71b1: cb 67        bit  4,a
71b3: 20 23        jr   nz,$71D8
71b5: fd 36 06 80  ld   (iy+$06),$80
71b9: cb 6f        bit  5,a
71bb: 28 2f        jr   z,$71EC
71bd: dd 36 0d 07  ld   (ix+$0d),$07
71c1: c3 ec 71     jp   $71EC
71c4: cd da 5d     call $5DDA
71c7: 11 ad 72     ld   de,$72AD
71ca: 3a ca c0     ld   a,($C0CA)
71cd: e6 04        and  $04
71cf: ca 7b 03     jp   z,$037B
71d2: 11 bc 72     ld   de,$72BC
71d5: c3 7b 03     jp   $037B
71d8: cb 67        bit  4,a
71da: 28 10        jr   z,$71EC
71dc: 11 bc 72     ld   de,$72BC
71df: dd 7e 10     ld   a,(ix+$10)
71e2: fe 30        cp   $30
71e4: da 7b 03     jp   c,$037B
71e7: cb a6        res  4,(hl)
71e9: c3 7b 03     jp   $037B
71ec: 11 cb 72     ld   de,$72CB
71ef: 0e 30        ld   c,$30
71f1: e6 20        and  $20
71f3: 20 05        jr   nz,$71FA
71f5: 11 d5 72     ld   de,$72D5
71f8: 0e 50        ld   c,$50
71fa: dd 7e 10     ld   a,(ix+$10)
71fd: fe 28        cp   $28
71ff: 38 19        jr   c,$721A
7201: 79           ld   a,c
7202: ae           xor  (hl)
7203: 77           ld   (hl),a
7204: dd 36 0d 0f  ld   (ix+$0d),$0F
7208: fd 36 06 e0  ld   (iy+$06),$E0
720c: dd 7e 0f     ld   a,(ix+$0f)
720f: c6 09        add  a,$09
7211: cd 32 04     call $0432
7214: 11 bc 72     ld   de,$72BC
7217: c3 7b 03     jp   $037B
721a: e6 38        and  $38
721c: 0f           rrca
721d: 0f           rrca
721e: 6f           ld   l,a
721f: 26 00        ld   h,$00
7221: 19           add  hl,de
7222: 5e           ld   e,(hl)
7223: 23           inc  hl
7224: 56           ld   d,(hl)
7225: eb           ex   de,hl
7226: 4e           ld   c,(hl)
7227: 23           inc  hl
7228: 46           ld   b,(hl)
7229: 23           inc  hl
722a: e5           push hl
722b: dd 7e 02     ld   a,(ix+$02)
722e: 81           add  a,c
722f: 57           ld   d,a
7230: fd 77 02     ld   (iy+$02),a
7233: dd 7e 05     ld   a,(ix+$05)
7236: 80           add  a,b
7237: 67           ld   h,a
7238: fd 77 05     ld   (iy+$05),a
723b: cd 66 72     call $7266
723e: d1           pop  de
723f: cd 7b 03     call $037B
7242: dd 7e 10     ld   a,(ix+$10)
7245: d6 18        sub  $18
7247: d8           ret  c
7248: 20 05        jr   nz,$724F
724a: 3e 1b        ld   a,$1B
724c: c3 a3 07     jp   $07A3
724f: fe 08        cp   $08
7251: 38 05        jr   c,$7258
7253: d6 08        sub  $08
7255: 2f           cpl
7256: e6 07        and  $07
7258: 07           rlca
7259: 07           rlca
725a: ed 44        neg
725c: fd 86 02     add  a,(iy+$02)
725f: fd 77 02     ld   (iy+$02),a
7262: 57           ld   d,a
7263: fd 66 05     ld   h,(iy+$05)
7266: 2e 00        ld   l,$00
7268: 5d           ld   e,l
7269: 06 4e        ld   b,$4E
726b: 3a ca c0     ld   a,($C0CA)
726e: e6 02        and  $02
7270: 0f           rrca
7271: c6 fe        add  a,$FE
7273: 4f           ld   c,a
7274: dd 7e 0f     ld   a,(ix+$0f)
7277: c6 09        add  a,$09
7279: c3 08 00     jp   $0008
727c: cd 4d 25     call $254D
727f: dd 36 03 c8  ld   (ix+$03),$C8
7283: cd 6b 5d     call $5D6B
7286: da 3f 25     jp   c,$253F
7289: dd 36 06 e0  ld   (ix+$06),$E0
728d: 3e 03        ld   a,$03
728f: dd 77 0b     ld   (ix+$0b),a
7292: dd 77 0c     ld   (ix+$0c),a
7295: dd 77 0d     ld   (ix+$0d),a
7298: dd 77 0e     ld   (ix+$0e),a
729b: dd e5        push ix
729d: d1           pop  de
729e: dd 2a 43 c0  ld   ix,($C043)
72a2: dd 73 11     ld   (ix+$11),e
72a5: dd 72 12     ld   (ix+$12),d
72a8: c9           ret
72a9: 40           ld   b,b
72aa: 20 40        jr   nz,$72EC
72ac: 10 fc        djnz $72AA
72ae: 0c           inc  c
72af: 04           inc  b
72b0: a8           xor  b
72b1: aa           xor  d
72b2: ac           xor  h
72b3: ae           xor  (hl)
72b4: 04           inc  b
72b5: 0c           inc  c
72b6: 04           inc  b
72b7: a9           xor  c
72b8: ab           xor  e
72b9: ad           xor  l
72ba: af           xor  a
72bb: 81           add  a,c
72bc: fc 0c 04     call m,$040C
72bf: a8           xor  b
72c0: aa           xor  d
72c1: b0           or   b
72c2: b2           or   d
72c3: 04           inc  b
72c4: 0c           inc  c
72c5: 04           inc  b
72c6: a9           xor  c
72c7: ab           xor  e
72c8: b1           or   c
72c9: b3           or   e
72ca: 81           add  a,c
72cb: df           rst  $18
72cc: 72           ld   (hl),d
72cd: f2 72 01     jp   p,$0172
72d0: 73           ld   (hl),e
72d1: 01 73 01     ld   bc,$0173
72d4: 73           ld   (hl),e
72d5: 14           inc  d
72d6: 73           ld   (hl),e
72d7: 29           add  hl,hl
72d8: 73           ld   (hl),e
72d9: 3a 73 3a     ld   a,($3A73)
72dc: 73           ld   (hl),e
72dd: 3a 73 0c     ld   a,($0C73)
72e0: 01 fc 04     ld   bc,$04FC
72e3: 03           inc  bc
72e4: a8           xor  b
72e5: fc fe 04     call m,$04FE
72e8: 04           inc  b
72e9: 03           inc  bc
72ea: b4           or   h
72eb: b5           or   l
72ec: ea 0c 04     jp   pe,$040C
72ef: 01 b6 82     ld   bc,$82B6
72f2: 00           nop
72f3: 01 fc 04     ld   bc,$04FC
72f6: 03           inc  bc
72f7: b8           cp   b
72f8: fc fe 04     call m,$04FE
72fb: 04           inc  b
72fc: 03           inc  bc
72fd: b9           cp   c
72fe: fd           db   $fd
72ff: ff           rst  $38
7300: 83           add  a,e
7301: f4 01 f4     call p,$F401
7304: 04           inc  b
7305: 01 fa fc     ld   bc,$FCFA
7308: 04           inc  b
7309: 03           inc  bc
730a: f8           ret  m
730b: fc fe 04     call m,$04FE
730e: 04           inc  b
730f: 03           inc  bc
7310: f9           ld   sp,hl
7311: fd           db   $fd
7312: ff           rst  $38
7313: 82           add  a,d
7314: 0c           inc  c
7315: 09           add  hl,bc
7316: fc 0c 04     call m,$040C
7319: a8           xor  b
731a: aa           xor  d
731b: b0           or   b
731c: b2           or   d
731d: 04           inc  b
731e: 0c           inc  c
731f: 04           inc  b
7320: b4           or   h
7321: b5           or   l
7322: b7           or   a
7323: b3           or   e
7324: 0c           inc  c
7325: 0c           inc  c
7326: 01 b6 80     ld   bc,$80B6
7329: 00           nop
732a: 09           add  hl,bc
732b: fc 0c 04     call m,$040C
732e: b8           cp   b
732f: ba           cp   d
7330: bc           cp   h
7331: be           cp   (hl)
7332: 04           inc  b
7333: 0c           inc  c
7334: 04           inc  b
7335: b9           cp   c
7336: bb           cp   e
7337: bd           cp   l
7338: bf           cp   a
7339: 81           add  a,c
733a: f4 09 f4     call p,$F409
733d: 0c           inc  c
733e: 01 fa fc     ld   bc,$FCFA
7341: 0c           inc  c
7342: 04           inc  b
7343: f8           ret  m
7344: ba           cp   d
7345: bc           cp   h
7346: be           cp   (hl)
7347: 04           inc  b
7348: 0c           inc  c
7349: 04           inc  b
734a: f9           ld   sp,hl
734b: bb           cp   e
734c: bd           cp   l
734d: bf           cp   a
734e: 80           add  a,b
734f: 00           nop
7350: 18 c0        jr   $7312
7352: 00           nop
7353: 04           inc  b
7354: 5b           ld   e,e
7355: 61           ld   h,c
7356: 08           ex   af,af'
7357: 08           ex   af,af'
7358: 08           ex   af,af'
7359: 08           ex   af,af'
735a: 7c           ld   a,h
735b: 08           ex   af,af'
735c: 0e 08        ld   c,$08
735e: 8c           adc  a,h
735f: 01 05 02     ld   bc,$0205
7362: 02           ld   (bc),a
7363: 02           ld   (bc),a
7364: 7c           ld   a,h
7365: f8           ret  m
7366: 0e 08        ld   c,$08
7368: 8c           adc  a,h
7369: 01 02 05     ld   bc,$0502
736c: 02           ld   (bc),a
736d: 02           ld   (bc),a
736e: 18 24        jr   $7394
7370: 30 3c        jr   nc,$73AE
7372: 84           add  a,h
7373: 90           sub  b
7374: 9c           sbc  a,h
7375: a8           xor  b
7376: ed 5b 43 c0  ld   de,($C043)
737a: 13           inc  de
737b: af           xor  a
737c: 12           ld   (de),a
737d: 13           inc  de
737e: 3a ca c0     ld   a,($C0CA)
7381: 4f           ld   c,a
7382: ed 5f        ld   a,r
7384: 47           ld   b,a
7385: 3a 3f c2     ld   a,($C23F)
7388: 80           add  a,b
7389: 81           add  a,c
738a: e6 07        and  $07
738c: 4f           ld   c,a
738d: 06 00        ld   b,$00
738f: 21 6e 73     ld   hl,$736E
7392: 09           add  hl,bc
7393: 7e           ld   a,(hl)
7394: 12           ld   (de),a
7395: 13           inc  de
7396: 13           inc  de
7397: 21 4f 73     ld   hl,$734F
739a: 01 0b 00     ld   bc,$000B
739d: ed b0        ldir
739f: 13           inc  de
73a0: 12           ld   (de),a
73a1: 13           inc  de
73a2: af           xor  a
73a3: 12           ld   (de),a
73a4: 13           inc  de
73a5: 12           ld   (de),a
73a6: 13           inc  de
73a7: 12           ld   (de),a
73a8: 13           inc  de
73a9: 3e 08        ld   a,$08
73ab: 12           ld   (de),a
73ac: 13           inc  de
73ad: 3e 10        ld   a,$10
73af: 12           ld   (de),a
73b0: dd 36 1c 60  ld   (ix+$1c),$60
73b4: dd 36 1d 00  ld   (ix+$1d),$00
73b8: dd 7e 10     ld   a,(ix+$10)
73bb: fe 48        cp   $48
73bd: d8           ret  c
73be: dd 36 08 1c  ld   (ix+$08),$1C
73c2: 21 42 c0     ld   hl,$C042
73c5: cb fe        set  7,(hl)
73c7: c9           ret
73c8: 21 42 c0     ld   hl,$C042
73cb: cb 4e        bit  1,(hl)
73cd: c2 72 74     jp   nz,$7472
73d0: dd 7e 12     ld   a,(ix+$12)
73d3: fe 40        cp   $40
73d5: d2 62 74     jp   nc,$7462
73d8: fe 10        cp   $10
73da: 20 0e        jr   nz,$73EA
73dc: cb d6        set  2,(hl)
73de: dd 4e 11     ld   c,(ix+$11)
73e1: dd 71 01     ld   (ix+$01),c
73e4: dd 4e 10     ld   c,(ix+$10)
73e7: dd 71 02     ld   (ix+$02),c
73ea: dd 4e 01     ld   c,(ix+$01)
73ed: dd 46 02     ld   b,(ix+$02)
73f0: dd 5e 04     ld   e,(ix+$04)
73f3: dd 56 05     ld   d,(ix+$05)
73f6: dd 6e 00     ld   l,(ix+$00)
73f9: dd 66 03     ld   h,(ix+$03)
73fc: e5           push hl
73fd: c5           push bc
73fe: d5           push de
73ff: dd 7e 11     ld   a,(ix+$11)
7402: dd 77 01     ld   (ix+$01),a
7405: dd 7e 10     ld   a,(ix+$10)
7408: dd 77 02     ld   (ix+$02),a
740b: dd 36 04 00  ld   (ix+$04),$00
740f: dd 36 05 18  ld   (ix+$05),$18
7413: cd bf 5d     call $5DBF
7416: dd 7e 01     ld   a,(ix+$01)
7419: dd 77 11     ld   (ix+$11),a
741c: dd 7e 02     ld   a,(ix+$02)
741f: dd 77 10     ld   (ix+$10),a
7422: dd 7e 12     ld   a,(ix+$12)
7425: dd 34 12     inc  (ix+$12)
7428: e6 30        and  $30
742a: 0f           rrca
742b: 0f           rrca
742c: c6 c0        add  a,$C0
742e: dd 77 00     ld   (ix+$00),a
7431: dd 36 03 56  ld   (ix+$03),$56
7435: dd 7e 0f     ld   a,(ix+$0f)
7438: c6 04        add  a,$04
743a: dd 77 0f     ld   (ix+$0f),a
743d: cd e1 02     call $02E1
7440: d1           pop  de
7441: c1           pop  bc
7442: e1           pop  hl
7443: dd 71 01     ld   (ix+$01),c
7446: dd 70 02     ld   (ix+$02),b
7449: dd 73 04     ld   (ix+$04),e
744c: dd 72 05     ld   (ix+$05),d
744f: dd 74 03     ld   (ix+$03),h
7452: dd 75 00     ld   (ix+$00),l
7455: dd 7e 0f     ld   a,(ix+$0f)
7458: d6 04        sub  $04
745a: dd 77 0f     ld   (ix+$0f),a
745d: 21 42 c0     ld   hl,$C042
7460: 18 10        jr   $7472
7462: dd 7e 0f     ld   a,(ix+$0f)
7465: c6 04        add  a,$04
7467: 6f           ld   l,a
7468: 3e 04        ld   a,$04
746a: cd e1 03     call $03E1
746d: 21 42 c0     ld   hl,$C042
7470: cb ce        set  1,(hl)
7472: cb 56        bit  2,(hl)
7474: c8           ret  z
7475: cb 5e        bit  3,(hl)
7477: c2 d6 74     jp   nz,$74D6
747a: dd 7e 05     ld   a,(ix+$05)
747d: fe 60        cp   $60
747f: 30 47        jr   nc,$74C8
7481: cd da 5d     call $5DDA
7484: 3a ca c0     ld   a,($C0CA)
7487: dd 6e 04     ld   l,(ix+$04)
748a: dd 66 05     ld   h,(ix+$05)
748d: 0f           rrca
748e: 3e 02        ld   a,$02
7490: 38 02        jr   c,$7494
7492: ed 44        neg
7494: 84           add  a,h
7495: 67           ld   h,a
7496: e5           push hl
7497: dd 5e 01     ld   e,(ix+$01)
749a: dd 56 02     ld   d,(ix+$02)
749d: 3a ca c0     ld   a,($C0CA)
74a0: 21 42 c0     ld   hl,$C042
74a3: 0f           rrca
74a4: 3e 02        ld   a,$02
74a6: 38 08        jr   c,$74B0
74a8: cb 7e        bit  7,(hl)
74aa: 20 0a        jr   nz,$74B6
74ac: ed 44        neg
74ae: 18 06        jr   $74B6
74b0: cb 7e        bit  7,(hl)
74b2: 28 02        jr   z,$74B6
74b4: ed 44        neg
74b6: 82           add  a,d
74b7: 57           ld   d,a
74b8: 0e b6        ld   c,$B6
74ba: cb 7e        bit  7,(hl)
74bc: 28 01        jr   z,$74BF
74be: 0c           inc  c
74bf: e1           pop  hl
74c0: 06 48        ld   b,$48
74c2: dd 7e 0f     ld   a,(ix+$0f)
74c5: c3 08 00     jp   $0008
74c8: cb de        set  3,(hl)
74ca: dd 36 00 d0  ld   (ix+$00),$D0
74ce: dd 36 03 48  ld   (ix+$03),$48
74d2: dd cb 06 b6  res  6,(ix+$06)
74d6: cd b6 61     call $61B6
74d9: 21 42 c0     ld   hl,$C042
74dc: cb 66        bit  4,(hl)
74de: 20 15        jr   nz,$74F5
74e0: dd 35 14     dec  (ix+$14)
74e3: c2 e1 02     jp   nz,$02E1
74e6: cb e6        set  4,(hl)
74e8: 21 3b 60     ld   hl,$603B
74eb: dd 75 09     ld   (ix+$09),l
74ee: dd 74 0a     ld   (ix+$0a),h
74f1: dd 36 08 10  ld   (ix+$08),$10
74f5: dd cb 13 46  bit  0,(ix+$13)
74f9: 28 46        jr   z,$7541
74fb: dd cb 13 4e  bit  1,(ix+$13)
74ff: 20 40        jr   nz,$7541
7501: 3e 48        ld   a,$48
7503: dd cb 15 4e  bit  1,(ix+$15)
7507: 28 02        jr   z,$750B
7509: 3e 5e        ld   a,$5E
750b: dd 77 03     ld   (ix+$03),a
750e: dd 35 15     dec  (ix+$15)
7511: 20 2e        jr   nz,$7541
7513: dd cb 13 ce  set  1,(ix+$13)
7517: 3a 3f c2     ld   a,($C23F)
751a: dd 96 02     sub  (ix+$02)
751d: 30 02        jr   nc,$7521
751f: ed 44        neg
7521: fe 18        cp   $18
7523: 38 1c        jr   c,$7541
7525: dd 7e 00     ld   a,(ix+$00)
7528: fe d8        cp   $D8
752a: 3e 08        ld   a,$08
752c: 21 5a 73     ld   hl,$735A
752f: 28 05        jr   z,$7536
7531: 3e 18        ld   a,$18
7533: 21 64 73     ld   hl,$7364
7536: 01 db 60     ld   bc,$60DB
7539: cd 6a 5c     call $5C6A
753c: 3e 12        ld   a,$12
753e: cd a3 07     call $07A3
7541: 21 42 c0     ld   hl,$C042
7544: cb 6e        bit  5,(hl)
7546: 20 6f        jr   nz,$75B7
7548: dd 7e 05     ld   a,(ix+$05)
754b: dd cb 13 46  bit  0,(ix+$13)
754f: 20 17        jr   nz,$7568
7551: fe 20        cp   $20
7553: 30 13        jr   nc,$7568
7555: dd cb 13 c6  set  0,(ix+$13)
7559: 3a 3f c2     ld   a,($C23F)
755c: dd be 02     cp   (ix+$02)
755f: 3e d0        ld   a,$D0
7561: 38 02        jr   c,$7565
7563: 3e d8        ld   a,$D8
7565: dd 77 00     ld   (ix+$00),a
7568: fe 15        cp   $15
756a: 38 3a        jr   c,$75A6
756c: cd da 5d     call $5DDA
756f: cd e1 02     call $02E1
7572: 3a ca c0     ld   a,($C0CA)
7575: 4f           ld   c,a
7576: dd 7e 0f     ld   a,(ix+$0f)
7579: c6 08        add  a,$08
757b: cb 51        bit  2,c
757d: ca 32 04     jp   z,$0432
7580: 08           ex   af,af'
7581: dd 5e 01     ld   e,(ix+$01)
7584: dd 56 02     ld   d,(ix+$02)
7587: dd 7e 00     ld   a,(ix+$00)
758a: fe d0        cp   $D0
758c: 3e fc        ld   a,$FC
758e: 28 02        jr   z,$7592
7590: ed 44        neg
7592: 82           add  a,d
7593: 57           ld   d,a
7594: dd 6e 04     ld   l,(ix+$04)
7597: dd 66 05     ld   h,(ix+$05)
759a: 3e f4        ld   a,$F4
759c: 84           add  a,h
759d: 67           ld   h,a
759e: 0e 00        ld   c,$00
75a0: 06 4e        ld   b,$4E
75a2: 08           ex   af,af'
75a3: c3 08 00     jp   $0008
75a6: cb ee        set  5,(hl)
75a8: dd 36 14 20  ld   (ix+$14),$20
75ac: dd 7e 0f     ld   a,(ix+$0f)
75af: c6 08        add  a,$08
75b1: cd 32 04     call $0432
75b4: 21 42 c0     ld   hl,$C042
75b7: cb 76        bit  6,(hl)
75b9: 20 3c        jr   nz,$75F7
75bb: cd bf 5d     call $5DBF
75be: dd 35 14     dec  (ix+$14)
75c1: 28 12        jr   z,$75D5
75c3: 0e 82        ld   c,$82
75c5: 06 56        ld   b,$56
75c7: 2e 04        ld   l,$04
75c9: dd 7e 05     ld   a,(ix+$05)
75cc: d6 07        sub  $07
75ce: 67           ld   h,a
75cf: cd 8f 4d     call $4D8F
75d2: c3 e1 02     jp   $02E1
75d5: dd 7e 0f     ld   a,(ix+$0f)
75d8: c6 04        add  a,$04
75da: cd 32 04     call $0432
75dd: 3c           inc  a
75de: cd 32 04     call $0432
75e1: 21 42 c0     ld   hl,$C042
75e4: cb f6        set  6,(hl)
75e6: 21 fb 60     ld   hl,$60FB
75e9: dd 75 09     ld   (ix+$09),l
75ec: dd 74 0a     ld   (ix+$0a),h
75ef: dd 36 08 1a  ld   (ix+$08),$1A
75f3: dd 36 00 d4  ld   (ix+$00),$D4
75f7: dd 7e 05     ld   a,(ix+$05)
75fa: fe 60        cp   $60
75fc: 30 06        jr   nc,$7604
75fe: cd da 5d     call $5DDA
7601: c3 e1 02     jp   $02E1
7604: 3e 0f        ld   a,$0F
7606: 32 42 c0     ld   ($C042),a
7609: dd 36 14 20  ld   (ix+$14),$20
760d: c3 c8 74     jp   $74C8
7610: e0           ret  po
7611: 00           nop
7612: 9c           sbc  a,h
7613: 44           ld   b,h
7614: 00           nop
7615: 23           inc  hl
7616: 80           add  a,b
7617: 00           nop
7618: 18 7b        jr   $7695
761a: 5e           ld   e,(hl)
761b: 06 08        ld   b,$08
761d: 06 18        ld   b,$18
761f: 32 76 3f     ld   ($3F76),a
7622: 76           halt
7623: 4c           ld   c,h
7624: 76           halt
7625: f4 f4 01     call p,$01F4
7628: e8           ret  pe
7629: fc f4 01     call m,$01F4
762c: e4 04 f4     call po,$F404
762f: 01 e5 80     ld   bc,$80E5
7632: f8           ret  m
7633: ec 01 e9     call pe,$E901
7636: 00           nop
7637: ec 01 e6     call pe,$E601
763a: 08           ex   af,af'
763b: ec 01 e7     call pe,$E701
763e: 80           add  a,b
763f: f8           ret  m
7640: ec 01 ea     call pe,$EA01
7643: 00           nop
7644: ec 01 eb     call pe,$EB01
7647: 08           ex   af,af'
7648: ec 01 ec     call pe,$EC01
764b: 80           add  a,b
764c: f8           ret  m
764d: ed           db   $ed
764e: 01 ed 00     ld   bc,$00ED
7651: ed           db   $ed
7652: 01 ee 08     ld   bc,$08EE
7655: ed           db   $ed
7656: 01 ef 80     ld   bc,$80EF
7659: fc 04 02     call m,$0204
765c: e0           ret  po
765d: e2 04 04     jp   po,$0404
7660: 02           ld   (bc),a
7661: e1           pop  hl
7662: e3           ex   (sp),hl
7663: 80           add  a,b
7664: fc 04 02     call m,$0204
7667: f0           ret  p
7668: f2 04 04     jp   p,$0404
766b: 02           ld   (bc),a
766c: f1           pop  af
766d: f3           di
766e: 80           add  a,b
766f: fc 04 02     call m,$0204
7672: f4 f6 04     call p,$04F6
7675: 04           inc  b
7676: 02           ld   (bc),a
7677: f5           push af
7678: f7           rst  $30
7679: 80           add  a,b
767a: ed 5b 43 c0  ld   de,($C043)
767e: 21 10 76     ld   hl,$7610
7681: 01 0f 00     ld   bc,$000F
7684: ed b0        ldir
7686: 3e 2c        ld   a,$2C
7688: 13           inc  de
7689: 12           ld   (de),a
768a: dd 36 1a 06  ld   (ix+$1a),$06
768e: c3 5e 77     jp   $775E
7691: 21 42 c0     ld   hl,$C042
7694: cb 7e        bit  7,(hl)
7696: c4 f6 61     call nz,$61F6
7699: 3e 44        ld   a,$44
769b: 11 50 00     ld   de,$0050
769e: cd 5e 4c     call $4C5E
76a1: da 59 77     jp   c,$7759
76a4: dd cb 06 b6  res  6,(ix+$06)
76a8: cd bf 5d     call $5DBF
76ab: cd da 5d     call $5DDA
76ae: dd 7e 02     ld   a,(ix+$02)
76b1: c6 08        add  a,$08
76b3: fe f0        cp   $F0
76b5: d4 15 62     call nc,$6215
76b8: dd 35 10     dec  (ix+$10)
76bb: 20 16        jr   nz,$76D3
76bd: dd 36 10 2c  ld   (ix+$10),$2C
76c1: cd 5e 77     call $775E
76c4: dd 34 02     inc  (ix+$02)
76c7: dd 34 02     inc  (ix+$02)
76ca: 21 42 c0     ld   hl,$C042
76cd: cb ce        set  1,(hl)
76cf: dd 36 12 10  ld   (ix+$12),$10
76d3: 21 42 c0     ld   hl,$C042
76d6: cb 4e        bit  1,(hl)
76d8: 11 59 76     ld   de,$7659
76db: 28 3a        jr   z,$7717
76dd: dd 7e 0f     ld   a,(ix+$0f)
76e0: c6 0a        add  a,$0A
76e2: cd 32 04     call $0432
76e5: dd 35 12     dec  (ix+$12)
76e8: 20 05        jr   nz,$76EF
76ea: 21 42 c0     ld   hl,$C042
76ed: cb 8e        res  1,(hl)
76ef: dd 7e 12     ld   a,(ix+$12)
76f2: e6 08        and  $08
76f4: 11 6f 76     ld   de,$766F
76f7: 28 1e        jr   z,$7717
76f9: dd 5e 01     ld   e,(ix+$01)
76fc: dd 7e 02     ld   a,(ix+$02)
76ff: c6 f8        add  a,$F8
7701: 57           ld   d,a
7702: dd 6e 04     ld   l,(ix+$04)
7705: dd 7e 05     ld   a,(ix+$05)
7708: c6 08        add  a,$08
770a: 67           ld   h,a
770b: 01 81 44     ld   bc,$4481
770e: dd 7e 0f     ld   a,(ix+$0f)
7711: c6 0a        add  a,$0A
7713: cf           rst  $08
7714: 11 64 76     ld   de,$7664
7717: cd 7b 03     call $037B
771a: dd 7e 0f     ld   a,(ix+$0f)
771d: c6 04        add  a,$04
771f: dd 77 0f     ld   (ix+$0f),a
7722: 11 25 76     ld   de,$7625
7725: cd 7b 03     call $037B
7728: dd 7e 0f     ld   a,(ix+$0f)
772b: c6 03        add  a,$03
772d: dd 77 0f     ld   (ix+$0f),a
7730: dd 7e 13     ld   a,(ix+$13)
7733: 3c           inc  a
7734: 4f           ld   c,a
7735: e6 0c        and  $0C
7737: 20 06        jr   nz,$773F
7739: 3e 04        ld   a,$04
773b: 81           add  a,c
773c: 4f           ld   c,a
773d: 3e 04        ld   a,$04
773f: dd 71 13     ld   (ix+$13),c
7742: 0f           rrca
7743: 4f           ld   c,a
7744: 06 00        ld   b,$00
7746: 21 1d 76     ld   hl,$761D
7749: 09           add  hl,bc
774a: 5e           ld   e,(hl)
774b: 23           inc  hl
774c: 56           ld   d,(hl)
774d: cd 7b 03     call $037B
7750: dd 7e 0f     ld   a,(ix+$0f)
7753: d6 07        sub  $07
7755: dd 77 0f     ld   (ix+$0f),a
7758: c9           ret
7759: cb fe        set  7,(hl)
775b: c3 90 4f     jp   $4F90
775e: 0e 0a        ld   c,$0A
7760: dd 7e 02     ld   a,(ix+$02)
7763: d6 09        sub  $09
7765: 47           ld   b,a
7766: 3e 0e        ld   a,$0E
7768: cd 60 04     call $0460
776b: 3e 0e        ld   a,$0E
776d: c3 a3 07     jp   $07A3
7770: fe 00        cp   $00
7772: 00           nop
7773: 4e           ld   c,(hl)
7774: 00           nop
7775: 30 80        jr   nc,$76F7
7777: 09           add  hl,bc
7778: 00           nop
7779: 00           nop
777a: 00           nop
777b: 02           ld   (bc),a
777c: 02           ld   (bc),a
777d: 02           ld   (bc),a
777e: 02           ld   (bc),a
777f: 40           ld   b,b
7780: 01 e0 ff     ld   bc,$FFE0
7783: a0           and  b
7784: 01 ed 5b     ld   bc,$5BED
7787: 43           ld   b,e
7788: c0           ret  nz
7789: 21 70 77     ld   hl,$7770
778c: 01 0f 00     ld   bc,$000F
778f: ed b0        ldir
7791: 13           inc  de
7792: 01 06 00     ld   bc,$0006
7795: ed b0        ldir
7797: dd 36 1c 00  ld   (ix+$1c),$00
779b: dd 36 1d 00  ld   (ix+$1d),$00
779f: dd 7e 1e     ld   a,(ix+$1e)
77a2: dd 77 02     ld   (ix+$02),a
77a5: c9           ret
77a6: cd bf 5d     call $5DBF
77a9: dd cb 0b 7e  bit  7,(ix+$0b)
77ad: 28 0e        jr   z,$77BD
77af: cd 0e 5c     call $5C0E
77b2: dd cb 06 7e  bit  7,(ix+$06)
77b6: c0           ret  nz
77b7: 3a 41 c0     ld   a,($C041)
77ba: c3 8a 04     jp   $048A
77bd: dd 7e 02     ld   a,(ix+$02)
77c0: c6 08        add  a,$08
77c2: fe f0        cp   $F0
77c4: d4 15 62     call nc,$6215
77c7: dd 7e 05     ld   a,(ix+$05)
77ca: fe 10        cp   $10
77cc: 30 19        jr   nc,$77E7
77ce: dd 6e 12     ld   l,(ix+$12)
77d1: dd 66 13     ld   h,(ix+$13)
77d4: dd 5e 14     ld   e,(ix+$14)
77d7: dd 56 15     ld   d,(ix+$15)
77da: 19           add  hl,de
77db: dd 75 10     ld   (ix+$10),l
77de: dd 74 11     ld   (ix+$11),h
77e1: dd 75 14     ld   (ix+$14),l
77e4: dd 74 15     ld   (ix+$15),h
77e7: dd cb 06 76  bit  6,(ix+$06)
77eb: 28 0e        jr   z,$77FB
77ed: dd 7e 07     ld   a,(ix+$07)
77f0: b7           or   a
77f1: 28 3b        jr   z,$782E
77f3: dd cb 06 b6  res  6,(ix+$06)
77f7: dd 36 07 09  ld   (ix+$07),$09
77fb: 3a ca c0     ld   a,($C0CA)
77fe: e6 02        and  $02
7800: 0f           rrca
7801: c6 fe        add  a,$FE
7803: dd 77 00     ld   (ix+$00),a
7806: cd 4a 03     call $034A
7809: dd 6e 04     ld   l,(ix+$04)
780c: dd 66 05     ld   h,(ix+$05)
780f: dd 5e 10     ld   e,(ix+$10)
7812: dd 56 11     ld   d,(ix+$11)
7815: 19           add  hl,de
7816: dd 75 04     ld   (ix+$04),l
7819: dd 74 05     ld   (ix+$05),h
781c: eb           ex   de,hl
781d: dd 5e 12     ld   e,(ix+$12)
7820: dd 56 13     ld   d,(ix+$13)
7823: 19           add  hl,de
7824: dd 75 10     ld   (ix+$10),l
7827: dd 74 11     ld   (ix+$11),h
782a: dd 35 02     dec  (ix+$02)
782d: c9           ret
782e: 3e 0f        ld   a,$0F
7830: cd a3 07     call $07A3
7833: c3 ea 5b     jp   $5BEA
7836: 3a 1d c2     ld   a,($C21D)
7839: b7           or   a
783a: c8           ret  z
783b: 3d           dec  a
783c: fe 28        cp   $28
783e: d8           ret  c
783f: 34           inc  (hl)
7840: 32 f8 c1     ld   ($C1F8),a
7843: d6 28        sub  $28
7845: 07           rlca
7846: 4f           ld   c,a
7847: 06 00        ld   b,$00
7849: 21 8a a1     ld   hl,$A18A
784c: 09           add  hl,bc
784d: 7e           ld   a,(hl)
784e: 23           inc  hl
784f: 66           ld   h,(hl)
7850: 6f           ld   l,a
7851: 22 f3 c1     ld   ($C1F3),hl
7854: 22 f5 c1     ld   ($C1F5),hl
7857: c9           ret
7858: 3a 31 c2     ld   a,($C231)
785b: b7           or   a
785c: c0           ret  nz
785d: 21 42 c0     ld   hl,$C042
7860: cb 46        bit  0,(hl)
7862: 28 d2        jr   z,$7836
7864: cb 4e        bit  1,(hl)
7866: 28 38        jr   z,$78A0
7868: 23           inc  hl
7869: 35           dec  (hl)
786a: 20 03        jr   nz,$786F
786c: 2b           dec  hl
786d: cb 8e        res  1,(hl)
786f: 3a f8 c1     ld   a,($C1F8)
7872: 4f           ld   c,a
7873: 3a 1d c2     ld   a,($C21D)
7876: 3d           dec  a
7877: b9           cp   c
7878: 20 1e        jr   nz,$7898
787a: 2a 29 c1     ld   hl,($C129)
787d: 2b           dec  hl
787e: 7c           ld   a,h
787f: e6 01        and  $01
7881: 21 44 c0     ld   hl,$C044
7884: be           cp   (hl)
7885: c8           ret  z
7886: 77           ld   (hl),a
7887: 3e ff        ld   a,$FF
7889: 2a f3 c1     ld   hl,($C1F3)
788c: 01 ff ff     ld   bc,$FFFF
788f: ed b1        cpir
7891: 22 f3 c1     ld   ($C1F3),hl
7894: 22 f5 c1     ld   ($C1F5),hl
7897: c9           ret
7898: cd 40 78     call $7840
789b: af           xor  a
789c: 32 44 c0     ld   ($C044),a
789f: c9           ret
78a0: 2a f5 c1     ld   hl,($C1F5)
78a3: 7e           ld   a,(hl)
78a4: cb 7f        bit  7,a
78a6: 20 22        jr   nz,$78CA
78a8: cb 77        bit  6,a
78aa: 20 38        jr   nz,$78E4
78ac: 4f           ld   c,a
78ad: fe 02        cp   $02
78af: 28 04        jr   z,$78B5
78b1: 23           inc  hl
78b2: 46           ld   b,(hl)
78b3: 18 0b        jr   $78C0
78b5: 3a f7 c1     ld   a,($C1F7)
78b8: c6 02        add  a,$02
78ba: 32 f7 c1     ld   ($C1F7),a
78bd: e6 1f        and  $1F
78bf: 47           ld   b,a
78c0: 3e 0e        ld   a,$0E
78c2: e5           push hl
78c3: cd 60 04     call $0460
78c6: e1           pop  hl
78c7: 23           inc  hl
78c8: 18 d9        jr   $78A3
78ca: fe ff        cp   $FF
78cc: 28 0e        jr   z,$78DC
78ce: 23           inc  hl
78cf: 22 f5 c1     ld   ($C1F5),hl
78d2: e6 7f        and  $7F
78d4: 21 43 c0     ld   hl,$C043
78d7: 77           ld   (hl),a
78d8: 2b           dec  hl
78d9: cb ce        set  1,(hl)
78db: c9           ret
78dc: 2a f3 c1     ld   hl,($C1F3)
78df: 22 f5 c1     ld   ($C1F5),hl
78e2: 18 8b        jr   $786F
78e4: 4f           ld   c,a
78e5: cd f3 78     call $78F3
78e8: 20 85        jr   nz,$786F
78ea: cb 69        bit  5,c
78ec: 28 b5        jr   z,$78A3
78ee: 22 f3 c1     ld   ($C1F3),hl
78f1: 18 b0        jr   $78A3
78f3: d9           exx
78f4: 21 d3 c2     ld   hl,$C2D3
78f7: 11 20 00     ld   de,$0020
78fa: 06 08        ld   b,$08
78fc: cb 7e        bit  7,(hl)
78fe: c0           ret  nz
78ff: 19           add  hl,de
7900: 10 fa        djnz $78FC
7902: d9           exx
7903: 23           inc  hl
7904: af           xor  a
7905: c9           ret
7906: 21 42 c0     ld   hl,$C042
7909: cb 56        bit  2,(hl)
790b: c2 26 7a     jp   nz,$7A26
790e: cb 46        bit  0,(hl)
7910: 20 23        jr   nz,$7935
7912: 3a 38 c2     ld   a,($C238)
7915: fe 0e        cp   $0E
7917: 30 2e        jr   nc,$7947
7919: 34           inc  (hl)
791a: 21 aa 7a     ld   hl,$7AAA
791d: 11 7d c2     ld   de,$C27D
7920: 01 0e 00     ld   bc,$000E
7923: ed b0        ldir
7925: 0e 40        ld   c,$40
7927: 3a 3f c2     ld   a,($C23F)
792a: fe 48        cp   $48
792c: 38 02        jr   c,$7930
792e: 0e f0        ld   c,$F0
7930: 81           add  a,c
7931: 32 7f c2     ld   ($C27F),a
7934: c9           ret
7935: dd 21 7d c2  ld   ix,$C27D
7939: 3a 82 c2     ld   a,($C282)
793c: fe 78        cp   $78
793e: 38 0d        jr   c,$794D
7940: af           xor  a
7941: 32 83 c2     ld   ($C283),a
7944: cd 1a 04     call $041A
7947: 3a 41 c0     ld   a,($C041)
794a: c3 8a 04     jp   $048A
794d: 3a 83 c2     ld   a,($C283)
7950: e6 40        and  $40
7952: 20 43        jr   nz,$7997
7954: cd bf 5d     call $5DBF
7957: 21 43 c0     ld   hl,$C043
795a: 34           inc  (hl)
795b: 7e           ld   a,(hl)
795c: 2b           dec  hl
795d: cb 4e        bit  1,(hl)
795f: 20 20        jr   nz,$7981
7961: fe 1f        cp   $1F
7963: 38 02        jr   c,$7967
7965: cb ce        set  1,(hl)
7967: 4f           ld   c,a
7968: e6 03        and  $03
796a: c2 4a 03     jp   nz,$034A
796d: 79           ld   a,c
796e: e6 18        and  $18
7970: 0f           rrca
7971: 0f           rrca
7972: 0f           rrca
7973: 4f           ld   c,a
7974: 06 00        ld   b,$00
7976: 21 b9 7a     ld   hl,$7AB9
7979: 09           add  hl,bc
797a: 7e           ld   a,(hl)
797b: 32 7d c2     ld   ($C27D),a
797e: c3 4a 03     jp   $034A
7981: e6 08        and  $08
7983: 0f           rrca
7984: 0f           rrca
7985: 0f           rrca
7986: 4f           ld   c,a
7987: 06 00        ld   b,$00
7989: 21 bd 7a     ld   hl,$7ABD
798c: 09           add  hl,bc
798d: 7e           ld   a,(hl)
798e: 32 7d c2     ld   ($C27D),a
7991: cd da 5d     call $5DDA
7994: c3 4a 03     jp   $034A
7997: 3e 05        ld   a,$05
7999: cd a3 07     call $07A3
799c: 11 23 00     ld   de,$0023
799f: cd d4 02     call $02D4
79a2: af           xor  a
79a3: 32 83 c2     ld   ($C283),a
79a6: cd 1a 04     call $041A
79a9: 3a 38 c2     ld   a,($C238)
79ac: 3c           inc  a
79ad: 32 38 c2     ld   ($C238),a
79b0: fe 02        cp   $02
79b2: 28 67        jr   z,$7A1B
79b4: fe 06        cp   $06
79b6: 28 63        jr   z,$7A1B
79b8: fe 0e        cp   $0E
79ba: 28 5f        jr   z,$7A1B
79bc: cd c5 79     call $79C5
79bf: 3a 41 c0     ld   a,($C041)
79c2: c3 8a 04     jp   $048A
79c5: 07           rlca
79c6: 07           rlca
79c7: 07           rlca
79c8: dd 21 df 7a  ld   ix,$7ADF
79cc: cd 79 7a     call $7A79
79cf: 11 00 fc     ld   de,$FC00
79d2: 3a 38 c2     ld   a,($C238)
79d5: fe 02        cp   $02
79d7: 38 06        jr   c,$79DF
79d9: 19           add  hl,de
79da: fe 06        cp   $06
79dc: 38 01        jr   c,$79DF
79de: 19           add  hl,de
79df: cd 8b 7a     call $7A8B
79e2: 3a 38 c2     ld   a,($C238)
79e5: fe 02        cp   $02
79e7: 30 06        jr   nc,$79EF
79e9: 21 57 7b     ld   hl,$7B57
79ec: c3 4f 06     jp   $064F
79ef: 21 66 7b     ld   hl,$7B66
79f2: cd 4f 06     call $064F
79f5: 3a 38 c2     ld   a,($C238)
79f8: fe 06        cp   $06
79fa: 30 06        jr   nc,$7A02
79fc: 21 5c 7b     ld   hl,$7B5C
79ff: c3 4f 06     jp   $064F
7a02: 21 6b 7b     ld   hl,$7B6B
7a05: cd 4f 06     call $064F
7a08: 3a 38 c2     ld   a,($C238)
7a0b: fe 0e        cp   $0E
7a0d: 30 06        jr   nc,$7A15
7a0f: 21 61 7b     ld   hl,$7B61
7a12: c3 4f 06     jp   $064F
7a15: 21 70 7b     ld   hl,$7B70
7a18: c3 4f 06     jp   $064F
7a1b: 21 42 c0     ld   hl,$C042
7a1e: cb d6        set  2,(hl)
7a20: 3e 06        ld   a,$06
7a22: cd a3 07     call $07A3
7a25: c9           ret
7a26: 23           inc  hl
7a27: 23           inc  hl
7a28: 34           inc  (hl)
7a29: 7e           ld   a,(hl)
7a2a: fe 40        cp   $40
7a2c: 28 26        jr   z,$7A54
7a2e: 4f           ld   c,a
7a2f: e6 03        and  $03
7a31: c0           ret  nz
7a32: cd 6c 1d     call $1D6C
7a35: 79           ld   a,c
7a36: e6 0c        and  $0C
7a38: 07           rlca
7a39: dd 21 bf 7a  ld   ix,$7ABF
7a3d: cd 79 7a     call $7A79
7a40: 11 00 fc     ld   de,$FC00
7a43: 3a 38 c2     ld   a,($C238)
7a46: fe 02        cp   $02
7a48: 28 06        jr   z,$7A50
7a4a: 19           add  hl,de
7a4b: fe 06        cp   $06
7a4d: 28 01        jr   z,$7A50
7a4f: 19           add  hl,de
7a50: cd 8b 7a     call $7A8B
7a53: c9           ret
7a54: 3a 38 c2     ld   a,($C238)
7a57: cd c5 79     call $79C5
7a5a: 3a 38 c2     ld   a,($C238)
7a5d: 21 43 c2     ld   hl,$C243
7a60: fe 0e        cp   $0E
7a62: 20 07        jr   nz,$7A6B
7a64: 3e 06        ld   a,$06
7a66: ae           xor  (hl)
7a67: 77           ld   (hl),a
7a68: c3 47 79     jp   $7947
7a6b: fe 02        cp   $02
7a6d: 20 05        jr   nz,$7A74
7a6f: cb de        set  3,(hl)
7a71: c3 47 79     jp   $7947
7a74: cb ce        set  1,(hl)
7a76: c3 47 79     jp   $7947
7a79: 5f           ld   e,a
7a7a: 16 00        ld   d,$00
7a7c: dd 19        add  ix,de
7a7e: 06 08        ld   b,$08
7a80: 0e 0e        ld   c,$0E
7a82: 2e 80        ld   l,$80
7a84: 3a f2 c1     ld   a,($C1F2)
7a87: c6 5a        add  a,$5A
7a89: 67           ld   h,a
7a8a: c9           ret
7a8b: 11 00 08     ld   de,$0800
7a8e: 3e 01        ld   a,$01
7a90: f5           push af
7a91: c5           push bc
7a92: e5           push hl
7a93: d5           push de
7a94: 41           ld   b,c
7a95: dd 4e 00     ld   c,(ix+$00)
7a98: cd 08 00     call $0008
7a9b: e1           pop  hl
7a9c: 11 00 04     ld   de,$0400
7a9f: 19           add  hl,de
7aa0: eb           ex   de,hl
7aa1: e1           pop  hl
7aa2: c1           pop  bc
7aa3: f1           pop  af
7aa4: 3c           inc  a
7aa5: dd 23        inc  ix
7aa7: 10 e7        djnz $7A90
7aa9: c9           ret
7aaa: c4 00 80     call nz,$8000
7aad: 0e 00        ld   c,$00
7aaf: 10 80        djnz $7A31
7ab1: 00           nop
7ab2: 00           nop
7ab3: 1b           dec  de
7ab4: 5f           ld   e,a
7ab5: 04           inc  b
7ab6: 04           inc  b
7ab7: 04           inc  b
7ab8: 04           inc  b
7ab9: c4 c5 dd     call nz,$DDC5
7abc: de df        sbc  a,$DF
7abe: 00           nop
7abf: d8           ret  c
7ac0: d8           ret  c
7ac1: d8           ret  c
7ac2: d8           ret  c
7ac3: d8           ret  c
7ac4: d8           ret  c
7ac5: d8           ret  c
7ac6: d8           ret  c
7ac7: d9           exx
7ac8: d9           exx
7ac9: d9           exx
7aca: d9           exx
7acb: d9           exx
7acc: d9           exx
7acd: d9           exx
7ace: d9           exx
7acf: da da da     jp   c,$DADA
7ad2: da da da     jp   c,$DADA
7ad5: da da 01     jp   c,$01DA
7ad8: 01 01 01     ld   bc,$0101
7adb: 01 01 01     ld   bc,$0101
7ade: 01 01 01     ld   bc,$0101
7ae1: 01 01 01     ld   bc,$0101
7ae4: 01 01 01     ld   bc,$0101
7ae7: d9           exx
7ae8: d9           exx
7ae9: d9           exx
7aea: d9           exx
7aeb: 01 01 01     ld   bc,$0101
7aee: 01 01 01     ld   bc,$0101
7af1: 01 01 01     ld   bc,$0101
7af4: 01 01 01     ld   bc,$0101
7af7: d9           exx
7af8: d9           exx
7af9: 01 01 01     ld   bc,$0101
7afc: 01 01 01     ld   bc,$0101
7aff: d9           exx
7b00: d9           exx
7b01: d9           exx
7b02: d9           exx
7b03: 01 01 01     ld   bc,$0101
7b06: 01 d9 d9     ld   bc,$D9D9
7b09: d9           exx
7b0a: d9           exx
7b0b: d9           exx
7b0c: d9           exx
7b0d: 01 01 01     ld   bc,$0101
7b10: 01 01 01     ld   bc,$0101
7b13: 01 01 01     ld   bc,$0101
7b16: 01 d9 01     ld   bc,$01D9
7b19: 01 01 01     ld   bc,$0101
7b1c: 01 01 01     ld   bc,$0101
7b1f: d9           exx
7b20: d9           exx
7b21: 01 01 01     ld   bc,$0101
7b24: 01 01 01     ld   bc,$0101
7b27: d9           exx
7b28: d9           exx
7b29: d9           exx
7b2a: 01 01 01     ld   bc,$0101
7b2d: 01 01 d9     ld   bc,$D901
7b30: d9           exx
7b31: d9           exx
7b32: d9           exx
7b33: 01 01 01     ld   bc,$0101
7b36: 01 d9 d9     ld   bc,$D9D9
7b39: d9           exx
7b3a: d9           exx
7b3b: d9           exx
7b3c: 01 01 01     ld   bc,$0101
7b3f: d9           exx
7b40: d9           exx
7b41: d9           exx
7b42: d9           exx
7b43: d9           exx
7b44: d9           exx
7b45: 01 01 d9     ld   bc,$D901
7b48: d9           exx
7b49: d9           exx
7b4a: d9           exx
7b4b: d9           exx
7b4c: d9           exx
7b4d: d9           exx
7b4e: 01 d9 d9     ld   bc,$D9D9
7b51: d9           exx
7b52: d9           exx
7b53: d9           exx
7b54: d9           exx
7b55: d9           exx
7b56: d9           exx
7b57: 28 c2        jr   z,$7B1B
7b59: f0           ret  p
7b5a: 75           ld   (hl),l
7b5b: 7b           ld   a,e
7b5c: 28 02        jr   z,$7B60
7b5e: f1           pop  af
7b5f: 7e           ld   a,(hl)
7b60: 7b           ld   a,e
7b61: 28 42        jr   z,$7BA5
7b63: f1           pop  af
7b64: 87           add  a,a
7b65: 7b           ld   a,e
7b66: 5c           ld   e,h
7b67: c2 f0 90     jp   nz,$90F0
7b6a: 7b           ld   a,e
7b6b: 5c           ld   e,h
7b6c: 02           ld   (bc),a
7b6d: f1           pop  af
7b6e: 99           sbc  a,c
7b6f: 7b           ld   a,e
7b70: 5c           ld   e,h
7b71: 42           ld   b,d
7b72: f1           pop  af
7b73: a2           and  d
7b74: 7b           ld   a,e
7b75: 50           ld   d,b
7b76: 51           ld   d,c
7b77: 52           ld   d,d
7b78: 53           ld   d,e
7b79: 54           ld   d,h
7b7a: 55           ld   d,l
7b7b: 56           ld   d,(hl)
7b7c: 57           ld   d,a
7b7d: ff           rst  $38
7b7e: 58           ld   e,b
7b7f: 59           ld   e,c
7b80: 5a           ld   e,d
7b81: 5b           ld   e,e
7b82: 54           ld   d,h
7b83: 55           ld   d,l
7b84: 56           ld   d,(hl)
7b85: 57           ld   d,a
7b86: ff           rst  $38
7b87: 5c           ld   e,h
7b88: 5d           ld   e,l
7b89: 5e           ld   e,(hl)
7b8a: 5f           ld   e,a
7b8b: 54           ld   d,h
7b8c: 55           ld   d,l
7b8d: 56           ld   d,(hl)
7b8e: 57           ld   d,a
7b8f: ff           rst  $38
7b90: d0           ret  nc
7b91: d1           pop  de
7b92: d2 d3 d4     jp   nc,$D4D3
7b95: d5           push de
7b96: d6 d7        sub  $D7
7b98: ff           rst  $38
7b99: d8           ret  c
7b9a: d9           exx
7b9b: da db d4     jp   c,$D4DB
7b9e: d5           push de
7b9f: d6 d7        sub  $D7
7ba1: ff           rst  $38
7ba2: dc dd de     call c,$DEDD
7ba5: df           rst  $18
7ba6: d4 d5 d6     call nc,$D6D5
7ba9: d7           rst  $10
7baa: ff           rst  $38
7bab: 01 00 80     ld   bc,$8000
7bae: 86           add  a,(hl)
7baf: 00           nop
7bb0: 30 c0        jr   nc,$7B72
7bb2: 00           nop
7bb3: 00           nop
7bb4: 00           nop
7bb5: 00           nop
7bb6: 04           inc  b
7bb7: 04           inc  b
7bb8: 04           inc  b
7bb9: 02           ld   (bc),a
7bba: 01 02 03     ld   bc,$0302
7bbd: 02           ld   (bc),a
7bbe: 01 ed 5b     ld   bc,$5BED
7bc1: 43           ld   b,e
7bc2: c0           ret  nz
7bc3: 21 ab 7b     ld   hl,$7BAB
7bc6: 01 0f 00     ld   bc,$000F
7bc9: ed b0        ldir
7bcb: af           xor  a
7bcc: 13           inc  de
7bcd: 12           ld   (de),a
7bce: 13           inc  de
7bcf: 12           ld   (de),a
7bd0: 13           inc  de
7bd1: 12           ld   (de),a
7bd2: c9           ret
7bd3: 3a 42 c0     ld   a,($C042)
7bd6: cb f7        set  6,a
7bd8: 32 42 c0     ld   ($C042),a
7bdb: 3a 42 c0     ld   a,($C042)
7bde: 07           rlca
7bdf: da a6 7c     jp   c,$7CA6
7be2: cd bf 5d     call $5DBF
7be5: dd 7e 02     ld   a,(ix+$02)
7be8: fe 94        cp   $94
7bea: d2 aa 7c     jp   nc,$7CAA
7bed: dd 7e 10     ld   a,(ix+$10)
7bf0: cb 57        bit  2,a
7bf2: c2 32 7c     jp   nz,$7C32
7bf5: cb 7f        bit  7,a
7bf7: 20 0f        jr   nz,$7C08
7bf9: 21 32 c2     ld   hl,$C232
7bfc: cb 4e        bit  1,(hl)
7bfe: 28 21        jr   z,$7C21
7c00: f6 80        or   $80
7c02: dd 36 12 00  ld   (ix+$12),$00
7c06: 18 09        jr   $7C11
7c08: 21 32 c2     ld   hl,$C232
7c0b: cb 4e        bit  1,(hl)
7c0d: c0           ret  nz
7c0e: e6 7f        and  $7F
7c10: 3c           inc  a
7c11: dd 77 10     ld   (ix+$10),a
7c14: fe 03        cp   $03
7c16: c0           ret  nz
7c17: dd 34 10     inc  (ix+$10)
7c1a: dd cb 06 b6  res  6,(ix+$06)
7c1e: c3 4a 03     jp   $034A
7c21: dd 34 12     inc  (ix+$12)
7c24: dd 7e 12     ld   a,(ix+$12)
7c27: fe 20        cp   $20
7c29: c0           ret  nz
7c2a: af           xor  a
7c2b: dd 77 12     ld   (ix+$12),a
7c2e: dd 77 10     ld   (ix+$10),a
7c31: c9           ret
7c32: dd cb 06 76  bit  6,(ix+$06)
7c36: 28 0b        jr   z,$7C43
7c38: dd 7e 07     ld   a,(ix+$07)
7c3b: a7           and  a
7c3c: c2 9b 7c     jp   nz,$7C9B
7c3f: dd cb 06 b6  res  6,(ix+$06)
7c43: 3a 42 c0     ld   a,($C042)
7c46: cb 77        bit  6,a
7c48: c2 5c 7c     jp   nz,$7C5C
7c4b: dd 7e 11     ld   a,(ix+$11)
7c4e: fe 20        cp   $20
7c50: ca 4a 03     jp   z,$034A
7c53: 3c           inc  a
7c54: dd 77 11     ld   (ix+$11),a
7c57: e6 30        and  $30
7c59: 0f           rrca
7c5a: 18 2e        jr   $7C8A
7c5c: dd 7e 11     ld   a,(ix+$11)
7c5f: 3c           inc  a
7c60: fe 40        cp   $40
7c62: 28 0e        jr   z,$7C72
7c64: fe 28        cp   $28
7c66: 38 1d        jr   c,$7C85
7c68: dd 77 11     ld   (ix+$11),a
7c6b: dd cb 06 f6  set  6,(ix+$06)
7c6f: c3 1a 04     jp   $041A
7c72: ed 5f        ld   a,r
7c74: e6 03        and  $03
7c76: 47           ld   b,a
7c77: 3e 24        ld   a,$24
7c79: c6 0c        add  a,$0C
7c7b: 10 fc        djnz $7C79
7c7d: dd 77 05     ld   (ix+$05),a
7c80: dd cb 06 b6  res  6,(ix+$06)
7c84: af           xor  a
7c85: dd 77 11     ld   (ix+$11),a
7c88: e6 38        and  $38
7c8a: 0f           rrca
7c8b: 0f           rrca
7c8c: 0f           rrca
7c8d: 21 ba 7b     ld   hl,$7BBA
7c90: 16 00        ld   d,$00
7c92: 5f           ld   e,a
7c93: 19           add  hl,de
7c94: 7e           ld   a,(hl)
7c95: dd 77 00     ld   (ix+$00),a
7c98: c3 4a 03     jp   $034A
7c9b: 11 00 10     ld   de,$1000
7c9e: cd d4 02     call $02D4
7ca1: 21 42 c0     ld   hl,$C042
7ca4: cb fe        set  7,(hl)
7ca6: cd 90 4f     call $4F90
7ca9: d0           ret  nc
7caa: cd 1a 04     call $041A
7cad: dd 36 06 00  ld   (ix+$06),$00
7cb1: 3a 41 c0     ld   a,($C041)
7cb4: c3 8a 04     jp   $048A
7cb7: ed 5b 43 c0  ld   de,($C043)
7cbb: 13           inc  de
7cbc: 21 c9 7c     ld   hl,$7CC9
7cbf: 01 07 00     ld   bc,$0007
7cc2: ed b0        ldir
7cc4: dd 36 10 00  ld   (ix+$10),$00
7cc8: c9           ret
7cc9: 00           nop
7cca: 94           sub  h
7ccb: 48           ld   c,b
7ccc: 00           nop
7ccd: 14           inc  d
7cce: 80           add  a,b
7ccf: 00           nop
7cd0: 3a 42 c0     ld   a,($C042)
7cd3: 07           rlca
7cd4: 38 29        jr   c,$7CFF
7cd6: 07           rlca
7cd7: 38 03        jr   c,$7CDC
7cd9: cd bf 5d     call $5DBF
7cdc: dd 7e 02     ld   a,(ix+$02)
7cdf: c6 08        add  a,$08
7ce1: fe a5        cp   $A5
7ce3: 30 1e        jr   nc,$7D03
7ce5: dd cb 06 76  bit  6,(ix+$06)
7ce9: 28 2b        jr   z,$7D16
7ceb: dd 7e 07     ld   a,(ix+$07)
7cee: a7           and  a
7cef: 28 25        jr   z,$7D16
7cf1: 11 35 00     ld   de,$0035
7cf4: cd d4 02     call $02D4
7cf7: 3a 42 c0     ld   a,($C042)
7cfa: cb ff        set  7,a
7cfc: 32 42 c0     ld   ($C042),a
7cff: cd 90 4f     call $4F90
7d02: d0           ret  nc
7d03: dd 36 06 00  ld   (ix+$06),$00
7d07: dd 6e 0f     ld   l,(ix+$0f)
7d0a: 3e 07        ld   a,$07
7d0c: cd e1 03     call $03E1
7d0f: 3a 41 c0     ld   a,($C041)
7d12: cd 8a 04     call $048A
7d15: c9           ret
7d16: dd cb 06 b6  res  6,(ix+$06)
7d1a: dd 7e 10     ld   a,(ix+$10)
7d1d: 3c           inc  a
7d1e: dd 77 10     ld   (ix+$10),a
7d21: e6 f8        and  $F8
7d23: 0f           rrca
7d24: 0f           rrca
7d25: 4f           ld   c,a
7d26: 06 00        ld   b,$00
7d28: 21 56 7e     ld   hl,$7E56
7d2b: 09           add  hl,bc
7d2c: 5e           ld   e,(hl)
7d2d: 23           inc  hl
7d2e: 56           ld   d,(hl)
7d2f: cd 7b 03     call $037B
7d32: dd 7e 10     ld   a,(ix+$10)
7d35: dd 36 0c 08  ld   (ix+$0c),$08
7d39: dd 36 0d 10  ld   (ix+$0d),$10
7d3d: dd 36 0e 00  ld   (ix+$0e),$00
7d41: fe 08        cp   $08
7d43: d8           ret  c
7d44: fe 28        cp   $28
7d46: 38 24        jr   c,$7D6C
7d48: fe 50        cp   $50
7d4a: da eb 7d     jp   c,$7DEB
7d4d: fe 60        cp   $60
7d4f: 38 4e        jr   c,$7D9F
7d51: ca fd 7d     jp   z,$7DFD
7d54: fe 68        cp   $68
7d56: 28 35        jr   z,$7D8D
7d58: fe 90        cp   $90
7d5a: 38 50        jr   c,$7DAC
7d5c: fe 98        cp   $98
7d5e: 38 73        jr   c,$7DD3
7d60: fe ff        cp   $FF
7d62: da e3 7d     jp   c,$7DE3
7d65: dd 36 10 e0  ld   (ix+$10),$E0
7d69: c3 02 7e     jp   $7E02
7d6c: 01 3b 5f     ld   bc,$5F3B
7d6f: dd 71 09     ld   (ix+$09),c
7d72: dd 70 0a     ld   (ix+$0a),b
7d75: cb 5f        bit  3,a
7d77: 28 0c        jr   z,$7D85
7d79: dd 36 08 1c  ld   (ix+$08),$1C
7d7d: e6 07        and  $07
7d7f: c2 02 7e     jp   nz,$7E02
7d82: c3 fd 7d     jp   $7DFD
7d85: dd 36 08 14  ld   (ix+$08),$14
7d89: ee 10        xor  $10
7d8b: 20 75        jr   nz,$7E02
7d8d: 01 7b 60     ld   bc,$607B
7d90: 21 0c 7e     ld   hl,$7E0C
7d93: 3e 18        ld   a,$18
7d95: cd 6a 5c     call $5C6A
7d98: 3e 0e        ld   a,$0E
7d9a: cd a3 07     call $07A3
7d9d: 18 63        jr   $7E02
7d9f: dd 36 0c 08  ld   (ix+$0c),$08
7da3: dd 36 0d 10  ld   (ix+$0d),$10
7da7: dd 36 0e 00  ld   (ix+$0e),$00
7dab: c9           ret
7dac: 5f           ld   e,a
7dad: 3a 42 c0     ld   a,($C042)
7db0: cb f7        set  6,a
7db2: 32 42 c0     ld   ($C042),a
7db5: 01 7b 60     ld   bc,$607B
7db8: dd 71 09     ld   (ix+$09),c
7dbb: dd 70 0a     ld   (ix+$0a),b
7dbe: 7b           ld   a,e
7dbf: e6 38        and  $38
7dc1: ee 20        xor  $20
7dc3: 0f           rrca
7dc4: 0f           rrca
7dc5: 0f           rrca
7dc6: 4f           ld   c,a
7dc7: 06 00        ld   b,$00
7dc9: 21 06 7e     ld   hl,$7E06
7dcc: 09           add  hl,bc
7dcd: 56           ld   d,(hl)
7dce: dd 72 08     ld   (ix+$08),d
7dd1: 18 2f        jr   $7E02
7dd3: cb 57        bit  2,a
7dd5: 20 06        jr   nz,$7DDD
7dd7: dd 36 08 04  ld   (ix+$08),$04
7ddb: 18 25        jr   $7E02
7ddd: dd 36 08 0c  ld   (ix+$08),$0C
7de1: 18 1f        jr   $7E02
7de3: 3a 42 c0     ld   a,($C042)
7de6: cb b7        res  6,a
7de8: 32 42 c0     ld   ($C042),a
7deb: dd 36 0c 10  ld   (ix+$0c),$10
7def: dd 36 0d 08  ld   (ix+$0d),$08
7df3: dd 36 0e 08  ld   (ix+$0e),$08
7df7: dd 36 08 18  ld   (ix+$08),$18
7dfb: 18 05        jr   $7E02
7dfd: 3e 13        ld   a,$13
7dff: cd a3 07     call $07A3
7e02: cd da 5d     call $5DDA
7e05: c9           ret
7e06: 04           inc  b
7e07: 04           inc  b
7e08: 06 0a        ld   b,$0A
7e0a: 0c           inc  c
7e0b: 0c           inc  c
7e0c: a4           and  h
7e0d: fa 58 0a     jp   m,$0A58
7e10: 84           add  a,h
7e11: 07           rlca
7e12: 00           nop
7e13: 04           inc  b
7e14: 02           ld   (bc),a
7e15: 02           ld   (bc),a
7e16: f4 04 01     call p,$0104
7e19: b3           or   e
7e1a: fc 04 02     call m,$0204
7e1d: bf           cp   a
7e1e: a7           and  a
7e1f: 04           inc  b
7e20: 04           inc  b
7e21: 02           ld   (bc),a
7e22: a6           and  (hl)
7e23: a8           xor  b
7e24: 82           add  a,d
7e25: f4 04 02     call p,$0204
7e28: b3           or   e
7e29: a9           xor  c
7e2a: fc 04 02     call m,$0204
7e2d: bf           cp   a
7e2e: aa           xor  d
7e2f: 04           inc  b
7e30: 04           inc  b
7e31: 02           ld   (bc),a
7e32: a6           and  (hl)
7e33: ab           xor  e
7e34: 0c           inc  c
7e35: fc 01 ac     call m,$AC01
7e38: 80           add  a,b
7e39: f4 04 02     call p,$0204
7e3c: b3           or   e
7e3d: b8           cp   b
7e3e: fc 04 02     call m,$0204
7e41: bf           cp   a
7e42: b9           cp   c
7e43: 04           inc  b
7e44: 04           inc  b
7e45: 02           ld   (bc),a
7e46: a6           and  (hl)
7e47: ba           cp   d
7e48: 81           add  a,c
7e49: fc 0c 02     call m,$020C
7e4c: ad           xor  l
7e4d: af           xor  a
7e4e: 04           inc  b
7e4f: 0c           inc  c
7e50: 04           inc  b
7e51: ae           xor  (hl)
7e52: b0           or   b
7e53: b1           or   c
7e54: b2           or   d
7e55: 81           add  a,c
7e56: 49           ld   c,c
7e57: 7e           ld   a,(hl)
7e58: 49           ld   c,c
7e59: 7e           ld   a,(hl)
7e5a: 49           ld   c,c
7e5b: 7e           ld   a,(hl)
7e5c: 49           ld   c,c
7e5d: 7e           ld   a,(hl)
7e5e: 49           ld   c,c
7e5f: 7e           ld   a,(hl)
7e60: 16 7e        ld   d,$7E
7e62: 25           dec  h
7e63: 7e           ld   a,(hl)
7e64: 25           dec  h
7e65: 7e           ld   a,(hl)
7e66: 39           add  hl,sp
7e67: 7e           ld   a,(hl)
7e68: 16 7e        ld   d,$7E
7e6a: 49           ld   c,c
7e6b: 7e           ld   a,(hl)
7e6c: 49           ld   c,c
7e6d: 7e           ld   a,(hl)
7e6e: 49           ld   c,c
7e6f: 7e           ld   a,(hl)
7e70: 49           ld   c,c
7e71: 7e           ld   a,(hl)
7e72: 49           ld   c,c
7e73: 7e           ld   a,(hl)
7e74: 49           ld   c,c
7e75: 7e           ld   a,(hl)
7e76: 49           ld   c,c
7e77: 7e           ld   a,(hl)
7e78: 49           ld   c,c
7e79: 7e           ld   a,(hl)
7e7a: 49           ld   c,c
7e7b: 7e           ld   a,(hl)
7e7c: 16 7e        ld   d,$7E
7e7e: 25           dec  h
7e7f: 7e           ld   a,(hl)
7e80: 25           dec  h
7e81: 7e           ld   a,(hl)
7e82: 39           add  hl,sp
7e83: 7e           ld   a,(hl)
7e84: 16 7e        ld   d,$7E
7e86: 25           dec  h
7e87: 7e           ld   a,(hl)
7e88: 25           dec  h
7e89: 7e           ld   a,(hl)
7e8a: 39           add  hl,sp
7e8b: 7e           ld   a,(hl)
7e8c: 16 7e        ld   d,$7E
7e8e: 25           dec  h
7e8f: 7e           ld   a,(hl)
7e90: 25           dec  h
7e91: 7e           ld   a,(hl)
7e92: 39           add  hl,sp
7e93: 7e           ld   a,(hl)
7e94: 16 7e        ld   d,$7E
7e96: be           cp   (hl)
7e97: e3           ex   (sp),hl
7e98: ae           xor  (hl)
7e99: 3a 03 dd     ld   a,($DD03)
7e9c: e3           ex   (sp),hl
7e9d: e3           ex   (sp),hl
7e9e: e3           ex   (sp),hl
7e9f: e3           ex   (sp),hl
7ea0: e3           ex   (sp),hl
7ea1: e3           ex   (sp),hl
7ea2: e3           ex   (sp),hl
7ea3: e3           ex   (sp),hl
7ea4: 1d           dec  e
7ea5: e6 cb        and  $CB
7ea7: d8           ret  c
7ea8: be           cp   (hl)
7ea9: e3           ex   (sp),hl
7eaa: ae           xor  (hl)
7eab: 32 0b dd     ld   ($DD0B),a
7eae: 21 07 b0     ld   hl,$B007
7eb1: 70           ld   (hl),b
7eb2: f3           di
7eb3: 15           dec  d
7eb4: e6 cb        and  $CB
7eb6: be           cp   (hl)
7eb7: e3           ex   (sp),hl
7eb8: ae           xor  (hl)
7eb9: 32 0b dd     ld   ($DD0B),a
7ebc: d4 b0 70     call nc,$70B0
7ebf: f3           di
7ec0: 15           dec  d
7ec1: e6 cb        and  $CB
7ec3: be           cp   (hl)
7ec4: e3           ex   (sp),hl
7ec5: ae           xor  (hl)
7ec6: 3a 03 dd     ld   a,($DD03)
7ec9: e3           ex   (sp),hl
7eca: e3           ex   (sp),hl
7ecb: e3           ex   (sp),hl
7ecc: e3           ex   (sp),hl
7ecd: e3           ex   (sp),hl
7ece: e3           ex   (sp),hl
7ecf: e3           ex   (sp),hl
7ed0: e3           ex   (sp),hl
7ed1: 1d           dec  e
7ed2: e6 cb        and  $CB
7ed4: 15           dec  d
7ed5: 08           ex   af,af'
7ed6: a4           and  h
7ed7: 05           dec  b
7ed8: 09           add  hl,bc
7ed9: a4           and  h
7eda: f4 e3 23     call p,$23E3
7edd: fc 13 03     call m,$0313
7ee0: 05           dec  b
7ee1: 09           add  hl,bc
7ee2: a4           and  h
7ee3: b6           or   (hl)
7ee4: ec 04 e0     call pe,$E004
7ee7: a2           and  d
7ee8: 79           ld   a,c
7ee9: b6           or   (hl)
7eea: eb           ex   de,hl
7eeb: 15           dec  d
7eec: 08           ex   af,af'
7eed: a4           and  h
7eee: 7a           ld   a,d
7eef: d9           exx
7ef0: f3           di
7ef1: 2a 1d 25     ld   hl,($251D)
7ef4: a5           and  l
7ef5: c9           ret
7ef6: e4 a9 e6     call po,$E6A9
7ef9: 63           ld   h,e
7efa: d9           exx
7efb: eb           ex   de,hl
7efc: d8           ret  c
7efd: be           cp   (hl)
7efe: e3           ex   (sp),hl
7eff: ae           xor  (hl)
7f00: 32 0b dd     ld   ($DD0B),a
7f03: d4 b0 70     call nc,$70B0
7f06: f3           di
7f07: 15           dec  d
7f08: e6 cb        and  $CB
7f0a: 11 37 be     ld   de,$BE37
7f0d: 21 5f 7a     ld   hl,$7A5F
7f10: 06 28        ld   b,$28
7f12: 7e           ld   a,(hl)
7f13: c6 6c        add  a,$6C
7f15: 12           ld   (de),a
7f16: 23           inc  hl
7f17: 13           inc  de
7f18: 10 f8        djnz $7F12
7f1a: 21 84 ce     ld   hl,$CE84
7f1d: 06 7f        ld   b,$7F
7f1f: 7e           ld   a,(hl)
7f20: c6 37        add  a,$37
7f22: 12           ld   (de),a
7f23: 23           inc  hl
7f24: 13           inc  de
7f25: 10 f8        djnz $7F1F
7f27: 21 8b 4d     ld   hl,$4D8B
7f2a: 06 49        ld   b,$49
7f2c: 7e           ld   a,(hl)
7f2d: c6 6a        add  a,$6A
7f2f: 12           ld   (de),a
7f30: 23           inc  hl
7f31: 13           inc  de
7f32: 10 f8        djnz $7F2C
7f34: 21 3f 8d     ld   hl,$8D3F
7f37: 06 9b        ld   b,$9B
7f39: 7e           ld   a,(hl)
7f3a: c6 3f        add  a,$3F
7f3c: 12           ld   (de),a
7f3d: 23           inc  hl
7f3e: 13           inc  de
7f3f: 10 f8        djnz $7F39
7f41: 7f           ld   a,a
7f42: 0d           dec  c
7f43: 06 2d        ld   b,$2D
7f45: 7e           ld   a,(hl)
7f46: c6 e3        add  a,$E3
7f48: 12           ld   (de),a
7f49: 23           inc  hl
7f4a: 13           inc  de
7f4b: 10 f8        djnz $7F45
7f4d: 21 60 01     ld   hl,$0160
7f50: 06 1a        ld   b,$1A
7f52: 7e           ld   a,(hl)
7f53: c6 e3        add  a,$E3
7f55: 12           ld   (de),a
7f56: 23           inc  hl
7f57: 13           inc  de
7f58: 10 f8        djnz $7F52
7f5a: 21 a3 00     ld   hl,$00A3
7f5d: 06 1c        ld   b,$1C
7f5f: 7e           ld   a,(hl)
7f60: c6 e3        add  a,$E3
7f62: 12           ld   (de),a
7f63: 23           inc  hl
7f64: 13           inc  de
7f65: 10 f8        djnz $7F5F
7f67: 7f           ld   a,a
7f68: ff           rst  $38
7f69: ff           rst  $38
7f6a: 7f           ld   a,a
7f6b: ff           rst  $38
7f6c: ff           rst  $38
7f6d: b7           or   a
7f6e: bf           cp   a
7f6f: ff           rst  $38
7f70: 40           ld   b,b
7f71: 00           nop
7f72: 80           add  a,b
7f73: 00           nop
7f74: 00           nop
7f75: 00           nop
7f76: 00           nop
7f77: 00           nop
7f78: ff           rst  $38
7f79: ff           rst  $38
7f7a: 3f           ccf
7f7b: ff           rst  $38
7f7c: ff           rst  $38
7f7d: ff           rst  $38
7f7e: ff           rst  $38
7f7f: ff           rst  $38
7f80: 08           ex   af,af'
7f81: 00           nop
7f82: 80           add  a,b
7f83: 40           ld   b,b
7f84: 03           inc  bc
7f85: 08           ex   af,af'
7f86: 05           dec  b
7f87: 18 ff        jr   $7F88
7f89: ff           rst  $38
7f8a: 7f           ld   a,a
7f8b: ff           rst  $38
7f8c: ff           rst  $38
7f8d: ff           rst  $38
7f8e: ff           rst  $38
7f8f: ff           rst  $38
7f90: 28 00        jr   z,$7F92
7f92: 80           add  a,b
7f93: c2 0c 00     jp   nz,$000C
7f96: 10 85        djnz $7F1D
7f98: ff           rst  $38
7f99: df           rst  $18
7f9a: 7f           ld   a,a
7f9b: ff           rst  $38
7f9c: ff           rst  $38
7f9d: 77           ld   (hl),a
7f9e: ff           rst  $38
7f9f: ff           rst  $38
7fa0: 00           nop
7fa1: 10 80        djnz $7F23
7fa3: 00           nop
7fa4: 00           nop
7fa5: 00           nop
7fa6: 00           nop
7fa7: 08           ex   af,af'
7fa8: ff           rst  $38
7fa9: ff           rst  $38
7faa: 6f           ld   l,a
7fab: ff           rst  $38
7fac: ff           rst  $38
7fad: ff           rst  $38
7fae: 7f           ld   a,a
7faf: ff           rst  $38
7fb0: 00           nop
7fb1: 00           nop
7fb2: 80           add  a,b
7fb3: 09           add  hl,bc
7fb4: 04           inc  b
7fb5: 00           nop
7fb6: 00           nop
7fb7: 00           nop
7fb8: fe ff        cp   $FF
7fba: 7f           ld   a,a
7fbb: ff           rst  $38
7fbc: ff           rst  $38
7fbd: ff           rst  $38
7fbe: ff           rst  $38
7fbf: ff           rst  $38
7fc0: 00           nop
7fc1: 01 80 08     ld   bc,$0880
7fc4: 00           nop
7fc5: 00           nop
7fc6: 00           nop
7fc7: 00           nop
7fc8: fe ff        cp   $FF
7fca: 7f           ld   a,a
7fcb: ff           rst  $38
7fcc: ff           rst  $38
7fcd: ff           rst  $38
7fce: ff           rst  $38
7fcf: ff           rst  $38
7fd0: 04           inc  b
7fd1: 00           nop
7fd2: 80           add  a,b
7fd3: 00           nop
7fd4: 00           nop
7fd5: 00           nop
7fd6: 00           nop
7fd7: 00           nop
7fd8: fb           ei
7fd9: fb           ei
7fda: 3f           ccf
7fdb: ff           rst  $38
7fdc: 7f           ld   a,a
7fdd: f6 f7        or   $F7
7fdf: fe 00        cp   $00
7fe1: 00           nop
7fe2: 80           add  a,b
7fe3: 08           ex   af,af'
7fe4: 00           nop
7fe5: 00           nop
7fe6: 00           nop
7fe7: 01 ff ff     ld   bc,$FFFF
7fea: 7f           ld   a,a
7feb: fe fe        cp   $FE
7fed: ff           rst  $38
7fee: bf           cp   a
7fef: ff           rst  $38
7ff0: 00           nop
7ff1: 00           nop
7ff2: 80           add  a,b
7ff3: 00           nop
7ff4: 00           nop
7ff5: 00           nop
7ff6: 04           inc  b
7ff7: 00           nop
7ff8: 7f           ld   a,a
7ff9: fd           db   $fd
7ffa: 1f           rra
7ffb: ff           rst  $38
7ffc: df           rst  $18
7ffd: f5           push af
7ffe: fe ff        cp   $FF
