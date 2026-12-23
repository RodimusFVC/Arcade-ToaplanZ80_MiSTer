0000: 3e 04        ld   a,$04
0002: d3 5c        out  ($5C),a
0004: c3 57 6c     jp   $6C57
0007: 00           nop
0008: dd e5        push ix
000a: d1           pop  de
000b: e1           pop  hl
000c: 01 03 00     ld   bc,$0003
000f: ed b0        ldir
0011: eb           ex   de,hl
0012: 0e 06        ld   c,$06
0014: 09           add  hl,bc
0015: eb           ex   de,hl
0016: ed b0        ldir
0018: e9           jp   (hl)
0019: d8           ret  c
001a: dc e0 e4     call c,$E4E0
001d: 00           nop
001e: 00           nop
001f: 00           nop
0020: dd e5        push ix
0022: d1           pop  de
0023: e1           pop  hl
0024: cd e2 09     call $09E2
0027: e9           jp   (hl)
0028: 3e 07        ld   a,$07
002a: d3 70        out  ($70),a
002c: c9           ret
002d: 00           nop
002e: 00           nop
002f: 00           nop
0030: af           xor  a
0031: d3 70        out  ($70),a
0033: c9           ret
0034: 03           inc  bc
0035: 04           inc  b
0036: 05           dec  b
0037: 01 f5 3e     ld   bc,$3EF5
003a: 04           inc  b
003b: d3 5c        out  ($5C),a
003d: cd eb 02     call $02EB
0040: d5           push de
0041: 21 00 00     ld   hl,$0000
0044: 22 8a 71     ld   ($718A),hl
0047: ed 5b 9e 71  ld   de,($719E)
004b: 2a c0 71     ld   hl,($71C0)
004e: 19           add  hl,de
004f: 0e 31        ld   c,$31
0051: ed 61        out  (c),h
0053: 0d           dec  c
0054: ed 69        out  (c),l
0056: 2a c8 71     ld   hl,($71C8)
0059: 19           add  hl,de
005a: 0e 21        ld   c,$21
005c: ed 61        out  (c),h
005e: 0d           dec  c
005f: ed 69        out  (c),l
0061: c3 68 00     jp   $0068
0064: 00           nop
0065: 00           nop
0066: ed 45        retn
0068: 2a c2 71     ld   hl,($71C2)
006b: ed 5b a0 71  ld   de,($71A0)
006f: 19           add  hl,de
0070: d1           pop  de
0071: 19           add  hl,de
0072: 0e 33        ld   c,$33
0074: ed 61        out  (c),h
0076: 0d           dec  c
0077: ed 69        out  (c),l
0079: 0e 23        ld   c,$23
007b: ed 61        out  (c),h
007d: 0d           dec  c
007e: ed 69        out  (c),l
0080: 21 c0 72     ld   hl,$72C0
0083: 06 04        ld   b,$04
0085: 7e           ld   a,(hl)
0086: b7           or   a
0087: 28 1d        jr   z,$00A6
0089: 16 00        ld   d,$00
008b: 72           ld   (hl),d
008c: c5           push bc
008d: e5           push hl
008e: 87           add  a,a
008f: 87           add  a,a
0090: 5f           ld   e,a
0091: ef           rst  $28
0092: 2a 46 84     ld   hl,($8446)
0095: 19           add  hl,de
0096: 5e           ld   e,(hl)
0097: 23           inc  hl
0098: 56           ld   d,(hl)
0099: 23           inc  hl
009a: 7e           ld   a,(hl)
009b: 23           inc  hl
009c: 66           ld   h,(hl)
009d: 6f           ld   l,a
009e: cd 20 03     call $0320
00a1: e1           pop  hl
00a2: 23           inc  hl
00a3: c1           pop  bc
00a4: 10 df        djnz $0085
00a6: db 58        in   a,($58)
00a8: e6 02        and  $02
00aa: 28 30        jr   z,$00DC
00ac: cd 9b 05     call $059B
00af: cd c6 61     call $61C6
00b2: db 50        in   a,($50)
00b4: e6 04        and  $04
00b6: c2 15 6a     jp   nz,$6A15
00b9: 3e 0c        ld   a,$0C
00bb: d3 5a        out  ($5A),a
00bd: 3e 0e        ld   a,$0E
00bf: d3 5a        out  ($5A),a
00c1: 3e 1c        ld   a,$1C
00c3: cd 02 08     call $0802
00c6: 3e 04        ld   a,$04
00c8: f5           push af
00c9: 21 00 00     ld   hl,$0000
00cc: e3           ex   (sp),hl
00cd: e3           ex   (sp),hl
00ce: e3           ex   (sp),hl
00cf: e3           ex   (sp),hl
00d0: 23           inc  hl
00d1: 7c           ld   a,h
00d2: b5           or   l
00d3: 20 f7        jr   nz,$00CC
00d5: f1           pop  af
00d6: 3d           dec  a
00d7: 20 ef        jr   nz,$00C8
00d9: c3 00 00     jp   $0000
00dc: 3a 01 c0     ld   a,($C001)
00df: b7           or   a
00e0: 28 1e        jr   z,$0100
00e2: 3a 88 71     ld   a,($7188)
00e5: fe 10        cp   $10
00e7: 30 10        jr   nc,$00F9
00e9: 3c           inc  a
00ea: 32 88 71     ld   ($7188),a
00ed: fe 10        cp   $10
00ef: 38 16        jr   c,$0107
00f1: 3e 02        ld   a,$02
00f3: d3 5c        out  ($5C),a
00f5: 3e 03        ld   a,$03
00f7: d3 5c        out  ($5C),a
00f9: 3e aa        ld   a,$AA
00fb: 32 02 c0     ld   ($C002),a
00fe: 18 07        jr   $0107
0100: 32 88 71     ld   ($7188),a
0103: 3c           inc  a
0104: 32 01 c0     ld   ($C001),a
0107: 3a fd 70     ld   a,($70FD)
010a: fe 0a        cp   $0A
010c: d2 00 00     jp   nc,$0000
010f: cd 09 61     call $6109
0112: cd cb 60     call $60CB
0115: cd 5d 61     call $615D
0118: 11 80 71     ld   de,$7180
011b: 1a           ld   a,(de)
011c: b7           or   a
011d: 28 1b        jr   z,$013A
011f: 47           ld   b,a
0120: 21 00 c0     ld   hl,$C000
0123: 7e           ld   a,(hl)
0124: 3c           inc  a
0125: 20 13        jr   nz,$013A
0127: 70           ld   (hl),b
0128: 21 81 71     ld   hl,$7181
012b: ed a0        ldi
012d: ed a0        ldi
012f: ed a0        ldi
0131: ed a0        ldi
0133: ed a0        ldi
0135: ed a0        ldi
0137: ed a0        ldi
0139: 12           ld   (de),a
013a: 3e 01        ld   a,$01
013c: 32 10 71     ld   ($7110),a
013f: 2a 11 71     ld   hl,($7111)
0142: 23           inc  hl
0143: 22 11 71     ld   ($7111),hl
0146: db 58        in   a,($58)
0148: 07           rlca
0149: 38 fb        jr   c,$0146
014b: f1           pop  af
014c: fb           ei
014d: c9           ret
014e: cd cf 02     call $02CF
0151: db 50        in   a,($50)
0153: e6 04        and  $04
0155: c2 15 6a     jp   nz,$6A15
0158: 3a 28 70     ld   a,($7028)
015b: 87           add  a,a
015c: 87           add  a,a
015d: 5f           ld   e,a
015e: 21 2d 70     ld   hl,$702D
0161: 85           add  a,l
0162: 6f           ld   l,a
0163: 7e           ld   a,(hl)
0164: 07           rlca
0165: 30 1f        jr   nc,$0186
0167: e5           push hl
0168: 7b           ld   a,e
0169: 11 29 70     ld   de,$7029
016c: ed a0        ldi
016e: ed a0        ldi
0170: ed a0        ldi
0172: ed a0        ldi
0174: 21 00 02     ld   hl,$0200
0177: 85           add  a,l
0178: 6f           ld   l,a
0179: df           rst  $18
017a: d1           pop  de
017b: 21 29 70     ld   hl,$7029
017e: ed a0        ldi
0180: ed a0        ldi
0182: ed a0        ldi
0184: ed a0        ldi
0186: 21 28 70     ld   hl,$7028
0189: 34           inc  (hl)
018a: 7e           ld   a,(hl)
018b: fe 34        cp   $34
018d: c2 5b 01     jp   nz,$015B
0190: cd 2b 5e     call $5E2B
0193: af           xor  a
0194: 32 28 70     ld   ($7028),a
0197: cd d6 64     call $64D6
019a: 3a ad 71     ld   a,($71AD)
019d: e6 04        and  $04
019f: 28 14        jr   z,$01B5
01a1: 3a ce 71     ld   a,($71CE)
01a4: 4f           ld   c,a
01a5: 3a 11 71     ld   a,($7111)
01a8: e6 3f        and  $3F
01aa: 28 05        jr   z,$01B1
01ac: ee 20        xor  $20
01ae: 20 05        jr   nz,$01B5
01b0: 0c           inc  c
01b1: 79           ld   a,c
01b2: cd 02 08     call $0802
01b5: 3e 01        ld   a,$01
01b7: cd 35 06     call $0635
01ba: c3 58 01     jp   $0158
01bd: 01 01 01     ld   bc,$0101
01c0: 01 0b 00     ld   bc,$000B
01c3: 00           nop
01c4: 00           nop
01c5: 00           nop
01c6: 00           nop
01c7: 00           nop
01c8: 00           nop
01c9: 00           nop
01ca: 00           nop
01cb: 00           nop
01cc: 01 06 00     ld   bc,$0006
01cf: 00           nop
01d0: 00           nop
01d1: 00           nop
01d2: 00           nop
01d3: 15           dec  d
01d4: 00           nop
01d5: 00           nop
01d6: 00           nop
01d7: 00           nop
01d8: 00           nop
01d9: 00           nop
01da: 00           nop
01db: 00           nop
01dc: 00           nop
01dd: 00           nop
01de: 00           nop
01df: 00           nop
01e0: 00           nop
01e1: 00           nop
01e2: 00           nop
01e3: 00           nop
01e4: 00           nop
01e5: 00           nop
01e6: 00           nop
01e7: 00           nop
01e8: 05           dec  b
01e9: 00           nop
01ea: 00           nop
01eb: 00           nop
01ec: 00           nop
01ed: 03           inc  bc
01ee: 00           nop
01ef: 00           nop
01f0: 01 00 00     ld   bc,$0000
01f3: 00           nop
01f4: 00           nop
01f5: 00           nop
01f6: 00           nop
01f7: 00           nop
01f8: 00           nop
01f9: 00           nop
01fa: 00           nop
01fb: 00           nop
01fc: 00           nop
01fd: 00           nop
01fe: 00           nop
01ff: 00           nop
0200: c3 fc 12     jp   $12FC
0203: 00           nop
0204: c3 8b 1c     jp   $1C8B
0207: 00           nop
0208: c3 49 15     jp   $1549
020b: 00           nop
020c: c3 d2 23     jp   $23D2
020f: 00           nop
0210: c3 09 2a     jp   $2A09
0213: 00           nop
0214: c3 09 2a     jp   $2A09
0217: 00           nop
0218: c3 09 2a     jp   $2A09
021b: 00           nop
021c: c3 09 2a     jp   $2A09
021f: 00           nop
0220: c3 09 2a     jp   $2A09
0223: 00           nop
0224: c3 09 2a     jp   $2A09
0227: 00           nop
0228: c3 09 2a     jp   $2A09
022b: 00           nop
022c: c3 09 2a     jp   $2A09
022f: 00           nop
0230: c3 09 2a     jp   $2A09
0233: 00           nop
0234: c3 09 2a     jp   $2A09
0237: 00           nop
0238: c3 09 2a     jp   $2A09
023b: 00           nop
023c: c3 09 2a     jp   $2A09
023f: 00           nop
0240: c3 d1 39     jp   $39D1
0243: 00           nop
0244: c3 d1 39     jp   $39D1
0247: 00           nop
0248: c3 d1 39     jp   $39D1
024b: 00           nop
024c: c3 d1 39     jp   $39D1
024f: 00           nop
0250: c3 d1 39     jp   $39D1
0253: 00           nop
0254: c3 d1 39     jp   $39D1
0257: 00           nop
0258: c3 fc 30     jp   $30FC
025b: 00           nop
025c: c3 fc 30     jp   $30FC
025f: 00           nop
0260: c3 fc 30     jp   $30FC
0263: 00           nop
0264: c3 fc 30     jp   $30FC
0267: 00           nop
0268: c3 fc 30     jp   $30FC
026b: 00           nop
026c: c3 fc 30     jp   $30FC
026f: 00           nop
0270: c3 fc 30     jp   $30FC
0273: 00           nop
0274: c3 fc 30     jp   $30FC
0277: 00           nop
0278: c3 fc 30     jp   $30FC
027b: 00           nop
027c: c3 fc 30     jp   $30FC
027f: 00           nop
0280: c3 fc 30     jp   $30FC
0283: 00           nop
0284: c3 fc 30     jp   $30FC
0287: 00           nop
0288: c3 fc 30     jp   $30FC
028b: 00           nop
028c: c3 fc 30     jp   $30FC
028f: 00           nop
0290: c3 fc 30     jp   $30FC
0293: 00           nop
0294: c3 fc 30     jp   $30FC
0297: 00           nop
0298: c3 fc 30     jp   $30FC
029b: 00           nop
029c: c3 fc 30     jp   $30FC
029f: 00           nop
02a0: c3 fc 30     jp   $30FC
02a3: 00           nop
02a4: c3 fc 30     jp   $30FC
02a7: 00           nop
02a8: c3 fc 30     jp   $30FC
02ab: 00           nop
02ac: c3 6e 54     jp   $546E
02af: 00           nop
02b0: c3 6e 54     jp   $546E
02b3: 00           nop
02b4: c3 6e 54     jp   $546E
02b7: 00           nop
02b8: c3 6e 54     jp   $546E
02bb: 00           nop
02bc: c3 6e 54     jp   $546E
02bf: 00           nop
02c0: c3 2c 69     jp   $692C
02c3: 00           nop
02c4: c3 2c 69     jp   $692C
02c7: 00           nop
02c8: c3 2c 69     jp   $692C
02cb: 00           nop
02cc: c3 8a 11     jp   $118A
02cf: ed 56        im   1
02d1: fb           ei
02d2: cd e1 02     call $02E1
02d5: cd 85 61     call $6185
02d8: 3e 0d        ld   a,$0D
02da: d3 5a        out  ($5A),a
02dc: 3e 0f        ld   a,$0F
02de: d3 5a        out  ($5A),a
02e0: c9           ret
02e1: 3e f3        ld   a,$F3
02e3: d3 42        out  ($42),a
02e5: cd 83 5f     call $5F83
02e8: c3 d6 5f     jp   $5FD6
02eb: 11 00 00     ld   de,$0000
02ee: 21 98 71     ld   hl,$7198
02f1: 7e           ld   a,(hl)
02f2: 0f           rrca
02f3: d0           ret  nc
02f4: 0f           rrca
02f5: ef           rst  $28
02f6: 38 0a        jr   c,$0302
02f8: cb ce        set  1,(hl)
02fa: 2a 5e 84     ld   hl,($845E)
02fd: 22 99 71     ld   ($7199),hl
0300: f7           rst  $30
0301: c9           ret
0302: 2a 99 71     ld   hl,($7199)
0305: 7e           ld   a,(hl)
0306: b7           or   a
0307: 20 09        jr   nz,$0312
0309: 32 98 71     ld   ($7198),a
030c: 3e f3        ld   a,$F3
030e: d3 42        out  ($42),a
0310: f7           rst  $30
0311: c9           ret
0312: 5f           ld   e,a
0313: 23           inc  hl
0314: 56           ld   d,(hl)
0315: 23           inc  hl
0316: 22 99 71     ld   ($7199),hl
0319: 3e f3        ld   a,$F3
031b: 83           add  a,e
031c: d3 42        out  ($42),a
031e: f7           rst  $30
031f: c9           ret
0320: 06 20        ld   b,$20
0322: ef           rst  $28
0323: 7e           ld   a,(hl)
0324: 08           ex   af,af'
0325: f7           rst  $30
0326: 08           ex   af,af'
0327: 12           ld   (de),a
0328: 2b           dec  hl
0329: 1b           dec  de
032a: 10 f6        djnz $0322
032c: c9           ret
032d: db 58        in   a,($58)
032f: 07           rlca
0330: 38 fb        jr   c,$032D
0332: 21 02 70     ld   hl,$7002
0335: 34           inc  (hl)
0336: 23           inc  hl
0337: 23           inc  hl
0338: 36 04        ld   (hl),$04
033a: dd 6e 0f     ld   l,(ix+$0f)
033d: 26 00        ld   h,$00
033f: 29           add  hl,hl
0340: 22 06 70     ld   ($7006),hl
0343: dd 6e 00     ld   l,(ix+$00)
0346: dd 66 01     ld   h,(ix+$01)
0349: 22 08 70     ld   ($7008),hl
034c: dd 6e 02     ld   l,(ix+$02)
034f: dd 66 03     ld   h,(ix+$03)
0352: 22 0a 70     ld   ($700A),hl
0355: 21 00 00     ld   hl,$0000
0358: 11 00 10     ld   de,$1000
035b: 3a 9d 71     ld   a,($719D)
035e: 0f           rrca
035f: cb 1d        rr   l
0361: 19           add  hl,de
0362: dd 5e 04     ld   e,(ix+$04)
0365: dd 56 05     ld   d,(ix+$05)
0368: 19           add  hl,de
0369: 22 0c 70     ld   ($700C),hl
036c: dd 5e 06     ld   e,(ix+$06)
036f: dd 56 07     ld   d,(ix+$07)
0372: 21 00 08     ld   hl,$0800
0375: 19           add  hl,de
0376: 22 0e 70     ld   ($700E),hl
0379: 3a 9d 71     ld   a,($719D)
037c: e6 01        and  $01
037e: 32 10 70     ld   ($7010),a
0381: af           xor  a
0382: 21 11 70     ld   hl,$7011
0385: 11 12 70     ld   de,$7012
0388: 77           ld   (hl),a
0389: cd d0 09     call $09D0
038c: d3 5a        out  ($5A),a
038e: 3c           inc  a
038f: d3 5a        out  ($5A),a
0391: c9           ret
0392: db 58        in   a,($58)
0394: 07           rlca
0395: 38 fb        jr   c,$0392
0397: 3a 9d 71     ld   a,($719D)
039a: 0f           rrca
039b: da ac 03     jp   c,$03AC
039e: 21 00 7c     ld   hl,$7C00
03a1: ed 52        sbc  hl,de
03a3: eb           ex   de,hl
03a4: 21 00 0c     ld   hl,$0C00
03a7: 09           add  hl,bc
03a8: af           xor  a
03a9: c3 b9 03     jp   $03B9
03ac: 21 00 04     ld   hl,$0400
03af: 19           add  hl,de
03b0: eb           ex   de,hl
03b1: b7           or   a
03b2: 21 80 ab     ld   hl,$AB80
03b5: ed 42        sbc  hl,bc
03b7: 3e 03        ld   a,$03
03b9: d9           exx
03ba: aa           xor  d
03bb: 57           ld   d,a
03bc: d9           exx
03bd: 0f           rrca
03be: 30 04        jr   nc,$03C4
03c0: 01 80 07     ld   bc,$0780
03c3: 09           add  hl,bc
03c4: d9           exx
03c5: 23           inc  hl
03c6: 29           add  hl,hl
03c7: 29           add  hl,hl
03c8: 29           add  hl,hl
03c9: cb fc        set  7,h
03cb: 2b           dec  hl
03cc: d9           exx
03cd: 7a           ld   a,d
03ce: d9           exx
03cf: 77           ld   (hl),a
03d0: 2d           dec  l
03d1: d9           exx
03d2: 7b           ld   a,e
03d3: d9           exx
03d4: 77           ld   (hl),a
03d5: 2d           dec  l
03d6: d9           exx
03d7: 7c           ld   a,h
03d8: d9           exx
03d9: 77           ld   (hl),a
03da: 2d           dec  l
03db: d9           exx
03dc: 7d           ld   a,l
03dd: d9           exx
03de: 77           ld   (hl),a
03df: 2d           dec  l
03e0: 72           ld   (hl),d
03e1: 2d           dec  l
03e2: 73           ld   (hl),e
03e3: 2d           dec  l
03e4: 70           ld   (hl),b
03e5: 2d           dec  l
03e6: 71           ld   (hl),c
03e7: c9           ret
03e8: db 58        in   a,($58)
03ea: e6 80        and  $80
03ec: 20 fa        jr   nz,$03E8
03ee: 21 02 70     ld   hl,$7002
03f1: be           cp   (hl)
03f2: 20 fd        jr   nz,$03F1
03f4: 34           inc  (hl)
03f5: 23           inc  hl
03f6: 23           inc  hl
03f7: 36 04        ld   (hl),$04
03f9: 21 00 10     ld   hl,$1000
03fc: 09           add  hl,bc
03fd: 22 0c 70     ld   ($700C),hl
0400: 21 00 08     ld   hl,$0800
0403: 19           add  hl,de
0404: 22 0e 70     ld   ($700E),hl
0407: d9           exx
0408: 29           add  hl,hl
0409: 22 06 70     ld   ($7006),hl
040c: ed 43 08 70  ld   ($7008),bc
0410: ed 53 0a 70  ld   ($700A),de
0414: 3a 9d 71     ld   a,($719D)
0417: e6 01        and  $01
0419: 32 10 70     ld   ($7010),a
041c: 21 11 70     ld   hl,$7011
041f: 11 12 70     ld   de,$7012
0422: af           xor  a
0423: 77           ld   (hl),a
0424: cd d0 09     call $09D0
0427: d3 5a        out  ($5A),a
0429: 3c           inc  a
042a: d3 5a        out  ($5A),a
042c: c9           ret
042d: 21 80 7a     ld   hl,$7A80
0430: cd c0 05     call $05C0
0433: 11 80 7a     ld   de,$7A80
0436: 26 00        ld   h,$00
0438: dd 6e 0f     ld   l,(ix+$0f)
043b: 29           add  hl,hl
043c: d5           push de
043d: fd e1        pop  iy
043f: dd 7e 01     ld   a,(ix+$01)
0442: dd 5e 02     ld   e,(ix+$02)
0445: 23           inc  hl
0446: 29           add  hl,hl
0447: 29           add  hl,hl
0448: 29           add  hl,hl
0449: cb fc        set  7,h
044b: 2b           dec  hl
044c: dd 56 03     ld   d,(ix+$03)
044f: 47           ld   b,a
0450: fd 4e 03     ld   c,(iy+$03)
0453: d9           exx
0454: fd 7e 00     ld   a,(iy+$00)
0457: e6 e0        and  $E0
0459: fe 80        cp   $80
045b: 20 0b        jr   nz,$0468
045d: fd 7e 00     ld   a,(iy+$00)
0460: e6 1f        and  $1F
0462: c8           ret  z
0463: d9           exx
0464: 47           ld   b,a
0465: c3 8a 05     jp   $058A
0468: dd 4e 04     ld   c,(ix+$04)
046b: fd 7e 00     ld   a,(iy+$00)
046e: dd cb 03 46  bit  0,(ix+$03)
0472: 28 02        jr   z,$0476
0474: ed 44        neg
0476: dd 86 05     add  a,(ix+$05)
0479: 47           ld   b,a
047a: fd 7e 01     ld   a,(iy+$01)
047d: dd 6e 06     ld   l,(ix+$06)
0480: dd 86 07     add  a,(ix+$07)
0483: 67           ld   h,a
0484: fd 7e 02     ld   a,(iy+$02)
0487: 11 03 00     ld   de,$0003
048a: fd 19        add  iy,de
048c: eb           ex   de,hl
048d: f5           push af
048e: 3a 9d 71     ld   a,($719D)
0491: 0f           rrca
0492: da a3 04     jp   c,$04A3
0495: 21 00 7c     ld   hl,$7C00
0498: ed 52        sbc  hl,de
049a: eb           ex   de,hl
049b: 21 00 0c     ld   hl,$0C00
049e: 09           add  hl,bc
049f: af           xor  a
04a0: c3 b0 04     jp   $04B0
04a3: 21 00 04     ld   hl,$0400
04a6: 19           add  hl,de
04a7: eb           ex   de,hl
04a8: b7           or   a
04a9: 21 80 ab     ld   hl,$AB80
04ac: ed 42        sbc  hl,bc
04ae: 3e 03        ld   a,$03
04b0: d9           exx
04b1: aa           xor  d
04b2: 57           ld   d,a
04b3: d9           exx
04b4: 0f           rrca
04b5: 30 04        jr   nc,$04BB
04b7: 01 80 07     ld   bc,$0780
04ba: 09           add  hl,bc
04bb: 7a           ld   a,d
04bc: d9           exx
04bd: 77           ld   (hl),a
04be: 2d           dec  l
04bf: d9           exx
04c0: 7b           ld   a,e
04c1: d9           exx
04c2: 77           ld   (hl),a
04c3: 2d           dec  l
04c4: d9           exx
04c5: 7c           ld   a,h
04c6: d9           exx
04c7: 77           ld   (hl),a
04c8: 2d           dec  l
04c9: d9           exx
04ca: 7d           ld   a,l
04cb: d9           exx
04cc: 77           ld   (hl),a
04cd: 2d           dec  l
04ce: 72           ld   (hl),d
04cf: 2d           dec  l
04d0: 73           ld   (hl),e
04d1: 2d           dec  l
04d2: 70           ld   (hl),b
04d3: 2d           dec  l
04d4: 71           ld   (hl),c
04d5: 78           ld   a,b
04d6: 01 0f 00     ld   bc,$000F
04d9: 09           add  hl,bc
04da: fd 23        inc  iy
04dc: c1           pop  bc
04dd: 05           dec  b
04de: ca 4c 04     jp   z,$044C
04e1: c5           push bc
04e2: 47           ld   b,a
04e3: fd 4e 00     ld   c,(iy+$00)
04e6: cb 42        bit  0,d
04e8: d9           exx
04e9: c2 f3 04     jp   nz,$04F3
04ec: 01 00 08     ld   bc,$0800
04ef: 09           add  hl,bc
04f0: c3 bb 04     jp   $04BB
04f3: 01 00 f8     ld   bc,$F800
04f6: 09           add  hl,bc
04f7: c3 bb 04     jp   $04BB
04fa: db 58        in   a,($58)
04fc: 07           rlca
04fd: 38 fb        jr   c,$04FA
04ff: 01 07 80     ld   bc,$8007
0502: 26 00        ld   h,$00
0504: dd 6e 0f     ld   l,(ix+$0f)
0507: 29           add  hl,hl
0508: 29           add  hl,hl
0509: 29           add  hl,hl
050a: 29           add  hl,hl
050b: 09           add  hl,bc
050c: 4d           ld   c,l
050d: 44           ld   b,h
050e: dd 56 07     ld   d,(ix+$07)
0511: dd 5e 06     ld   e,(ix+$06)
0514: 21 00 7c     ld   hl,$7C00
0517: 3a 9d 71     ld   a,($719D)
051a: 0f           rrca
051b: 30 04        jr   nc,$0521
051d: 21 00 fc     ld   hl,$FC00
0520: eb           ex   de,hl
0521: 08           ex   af,af'
0522: b7           or   a
0523: ed 52        sbc  hl,de
0525: 7c           ld   a,h
0526: 02           ld   (bc),a
0527: 0d           dec  c
0528: 7d           ld   a,l
0529: 02           ld   (bc),a
052a: 0d           dec  c
052b: dd 56 05     ld   d,(ix+$05)
052e: dd 5e 04     ld   e,(ix+$04)
0531: 3a a2 71     ld   a,($71A2)
0534: dd ae 03     xor  (ix+$03)
0537: cb 47        bit  0,a
0539: 28 0c        jr   z,$0547
053b: 21 80 07     ld   hl,$0780
053e: 08           ex   af,af'
053f: 30 03        jr   nc,$0544
0541: 21 80 f8     ld   hl,$F880
0544: 08           ex   af,af'
0545: 19           add  hl,de
0546: eb           ex   de,hl
0547: 21 80 ab     ld   hl,$AB80
054a: 08           ex   af,af'
054b: 38 04        jr   c,$0551
054d: 21 00 f4     ld   hl,$F400
0550: eb           ex   de,hl
0551: b7           or   a
0552: ed 52        sbc  hl,de
0554: 7c           ld   a,h
0555: 02           ld   (bc),a
0556: 0d           dec  c
0557: 7d           ld   a,l
0558: 02           ld   (bc),a
0559: 0d           dec  c
055a: 08           ex   af,af'
055b: 02           ld   (bc),a
055c: 0d           dec  c
055d: dd 7e 02     ld   a,(ix+$02)
0560: 02           ld   (bc),a
0561: 0d           dec  c
0562: dd 7e 01     ld   a,(ix+$01)
0565: 02           ld   (bc),a
0566: 0d           dec  c
0567: dd 7e 00     ld   a,(ix+$00)
056a: 02           ld   (bc),a
056b: c9           ret
056c: 06 01        ld   b,$01
056e: eb           ex   de,hl
056f: c3 83 05     jp   $0583
0572: 06 04        ld   b,$04
0574: dd 7e 0f     ld   a,(ix+$0f)
0577: c3 7f 05     jp   $057F
057a: 06 01        ld   b,$01
057c: dd 7e 0f     ld   a,(ix+$0f)
057f: 6f           ld   l,a
0580: 26 00        ld   h,$00
0582: 29           add  hl,hl
0583: 29           add  hl,hl
0584: 29           add  hl,hl
0585: 29           add  hl,hl
0586: 11 07 80     ld   de,$8007
0589: 19           add  hl,de
058a: 36 80        ld   (hl),$80
058c: 2d           dec  l
058d: 36 00        ld   (hl),$00
058f: 2d           dec  l
0590: 36 d0        ld   (hl),$D0
0592: 2d           dec  l
0593: 36 00        ld   (hl),$00
0595: 11 0b 00     ld   de,$000B
0598: 10 ef        djnz $0589
059a: c9           ret
059b: db 58        in   a,($58)
059d: 07           rlca
059e: 30 fb        jr   nc,$059B
05a0: db 58        in   a,($58)
05a2: 07           rlca
05a3: 38 fb        jr   c,$05A0
05a5: 21 07 80     ld   hl,$8007
05a8: 11 0b 00     ld   de,$000B
05ab: 01 00 02     ld   bc,$0200
05ae: 36 80        ld   (hl),$80
05b0: 2d           dec  l
05b1: 36 00        ld   (hl),$00
05b3: 2d           dec  l
05b4: 36 d0        ld   (hl),$D0
05b6: 2d           dec  l
05b7: 36 00        ld   (hl),$00
05b9: 19           add  hl,de
05ba: 0b           dec  bc
05bb: 78           ld   a,b
05bc: b1           or   c
05bd: 20 ef        jr   nz,$05AE
05bf: c9           ret
05c0: e5           push hl
05c1: ef           rst  $28
05c2: 2a 3a 84     ld   hl,($843A)
05c5: 16 00        ld   d,$00
05c7: 19           add  hl,de
05c8: 19           add  hl,de
05c9: 5e           ld   e,(hl)
05ca: 23           inc  hl
05cb: 56           ld   d,(hl)
05cc: eb           ex   de,hl
05cd: d1           pop  de
05ce: 4e           ld   c,(hl)
05cf: 23           inc  hl
05d0: 06 00        ld   b,$00
05d2: ed b0        ldir
05d4: c3 30 00     jp   $0030
05d7: 21 be 71     ld   hl,$71BE
05da: cd ec 05     call $05EC
05dd: d2 51 0c     jp   nc,$0C51
05e0: 21 99 99     ld   hl,$9999
05e3: 22 be 71     ld   ($71BE),hl
05e6: c3 51 0c     jp   $0C51
05e9: 21 be 72     ld   hl,$72BE
05ec: 7b           ld   a,e
05ed: 86           add  a,(hl)
05ee: 27           daa
05ef: 77           ld   (hl),a
05f0: 23           inc  hl
05f1: 7a           ld   a,d
05f2: 8e           adc  a,(hl)
05f3: 27           daa
05f4: 77           ld   (hl),a
05f5: c9           ret
05f6: 01 00 00     ld   bc,$0000
05f9: c5           push bc
05fa: 4f           ld   c,a
05fb: 21 bd 01     ld   hl,$01BD
05fe: 85           add  a,l
05ff: 6f           ld   l,a
0600: 46           ld   b,(hl)
0601: 79           ld   a,c
0602: 87           add  a,a
0603: 87           add  a,a
0604: 21 2d 70     ld   hl,$702D
0607: 85           add  a,l
0608: 6f           ld   l,a
0609: 7e           ld   a,(hl)
060a: 07           rlca
060b: 30 06        jr   nc,$0613
060d: 0c           inc  c
060e: 10 f1        djnz $0601
0610: c1           pop  bc
0611: 37           scf
0612: c9           ret
0613: 79           ld   a,c
0614: f6 80        or   $80
0616: 77           ld   (hl),a
0617: c1           pop  bc
0618: 23           inc  hl
0619: 36 00        ld   (hl),$00
061b: 23           inc  hl
061c: 71           ld   (hl),c
061d: 23           inc  hl
061e: 70           ld   (hl),b
061f: c9           ret
0620: e6 7f        and  $7F
0622: 21 28 70     ld   hl,$7028
0625: be           cp   (hl)
0626: 23           inc  hl
0627: 28 09        jr   z,$0632
0629: 5f           ld   e,a
062a: 87           add  a,a
062b: 87           add  a,a
062c: 21 2d 70     ld   hl,$702D
062f: 85           add  a,l
0630: 6f           ld   l,a
0631: 7b           ld   a,e
0632: 36 00        ld   (hl),$00
0634: c9           ret
0635: f5           push af
0636: 3e 05        ld   a,$05
0638: d3 5c        out  ($5C),a
063a: 3a 10 71     ld   a,($7110)
063d: 3d           dec  a
063e: 20 fa        jr   nz,$063A
0640: 32 10 71     ld   ($7110),a
0643: f1           pop  af
0644: 3d           dec  a
0645: 20 ee        jr   nz,$0635
0647: c9           ret
0648: f5           push af
0649: 3a fd 70     ld   a,($70FD)
064c: 32 89 71     ld   ($7189),a
064f: f1           pop  af
0650: 0e 00        ld   c,$00
0652: f5           push af
0653: 3a fd 70     ld   a,($70FD)
0656: b7           or   a
0657: 28 17        jr   z,$0670
0659: db 58        in   a,($58)
065b: e6 60        and  $60
065d: 20 04        jr   nz,$0663
065f: cb c1        set  0,c
0661: 18 04        jr   $0667
0663: cb 41        bit  0,c
0665: 20 15        jr   nz,$067C
0667: 3a fd 70     ld   a,($70FD)
066a: 21 89 71     ld   hl,$7189
066d: be           cp   (hl)
066e: 20 0c        jr   nz,$067C
0670: c5           push bc
0671: 3e 01        ld   a,$01
0673: cd 35 06     call $0635
0676: c1           pop  bc
0677: f1           pop  af
0678: 3d           dec  a
0679: 20 d7        jr   nz,$0652
067b: c9           ret
067c: f1           pop  af
067d: c9           ret
067e: 06 7e        ld   b,$7E
0680: 21 b1 71     ld   hl,$71B1
0683: 11 2f 72     ld   de,$722F
0686: 4e           ld   c,(hl)
0687: 1a           ld   a,(de)
0688: 77           ld   (hl),a
0689: 79           ld   a,c
068a: 12           ld   (de),a
068b: 23           inc  hl
068c: 13           inc  de
068d: 10 f7        djnz $0686
068f: c9           ret
0690: 3a ad 71     ld   a,($71AD)
0693: 07           rlca
0694: 38 17        jr   c,$06AD
0696: db 50        in   a,($50)
0698: e6 01        and  $01
069a: 0e 54        ld   c,$54
069c: 20 09        jr   nz,$06A7
069e: 3a af 71     ld   a,($71AF)
06a1: e6 40        and  $40
06a3: 28 02        jr   z,$06A7
06a5: 0e 56        ld   c,$56
06a7: ed 78        in   a,(c)
06a9: 32 ad 72     ld   ($72AD),a
06ac: c9           ret
06ad: ef           rst  $28
06ae: 2a 13 71     ld   hl,($7113)
06b1: 11 15 71     ld   de,$7115
06b4: 1a           ld   a,(de)
06b5: b7           or   a
06b6: 20 06        jr   nz,$06BE
06b8: 23           inc  hl
06b9: 7e           ld   a,(hl)
06ba: 23           inc  hl
06bb: 22 13 71     ld   ($7113),hl
06be: 3d           dec  a
06bf: 12           ld   (de),a
06c0: 7e           ld   a,(hl)
06c1: 08           ex   af,af'
06c2: f7           rst  $30
06c3: 08           ex   af,af'
06c4: c3 a9 06     jp   $06A9
06c7: c5           push bc
06c8: e5           push hl
06c9: cd 64 09     call $0964
06cc: 2c           inc  l
06cd: 0d           dec  c
06ce: 20 f9        jr   nz,$06C9
06d0: e1           pop  hl
06d1: 24           inc  h
06d2: c1           pop  bc
06d3: 10 f2        djnz $06C7
06d5: c9           ret
06d6: cd 3f 07     call $073F
06d9: cd 54 07     call $0754
06dc: cd e8 06     call $06E8
06df: cd f2 06     call $06F2
06e2: cd 3f 07     call $073F
06e5: cd 59 07     call $0759
06e8: f5           push af
06e9: cd 49 07     call $0749
06ec: 3e 0d        ld   a,$0D
06ee: d3 5c        out  ($5C),a
06f0: f1           pop  af
06f1: c9           ret
06f2: 11 00 00     ld   de,$0000
06f5: 21 00 00     ld   hl,$0000
06f8: 06 04        ld   b,$04
06fa: c5           push bc
06fb: 01 40 10     ld   bc,$1040
06fe: c5           push bc
06ff: e5           push hl
0700: cd 4b 09     call $094B
0703: 2c           inc  l
0704: 0d           dec  c
0705: 20 f9        jr   nz,$0700
0707: e1           pop  hl
0708: 24           inc  h
0709: c1           pop  bc
070a: 10 f2        djnz $06FE
070c: e5           push hl
070d: d5           push de
070e: 3e 01        ld   a,$01
0710: cd 35 06     call $0635
0713: d1           pop  de
0714: e1           pop  hl
0715: c1           pop  bc
0716: 10 e2        djnz $06FA
0718: 11 0f f0     ld   de,$F00F
071b: 21 00 00     ld   hl,$0000
071e: 06 04        ld   b,$04
0720: c5           push bc
0721: 01 40 10     ld   bc,$1040
0724: c5           push bc
0725: e5           push hl
0726: cd 32 09     call $0932
0729: 2c           inc  l
072a: 0d           dec  c
072b: 20 f9        jr   nz,$0726
072d: e1           pop  hl
072e: 24           inc  h
072f: c1           pop  bc
0730: 10 f2        djnz $0724
0732: e5           push hl
0733: d5           push de
0734: 3e 01        ld   a,$01
0736: cd 35 06     call $0635
0739: d1           pop  de
073a: e1           pop  hl
073b: c1           pop  bc
073c: 10 e2        djnz $0720
073e: c9           ret
073f: f5           push af
0740: cd 49 07     call $0749
0743: 3e 0c        ld   a,$0C
0745: d3 5c        out  ($5C),a
0747: f1           pop  af
0748: c9           ret
0749: db 58        in   a,($58)
074b: 07           rlca
074c: 38 fb        jr   c,$0749
074e: db 58        in   a,($58)
0750: 07           rlca
0751: 30 fb        jr   nc,$074E
0753: c9           ret
0754: 11 30 00     ld   de,$0030
0757: 18 03        jr   $075C
0759: 11 2d 00     ld   de,$002D
075c: 21 00 00     ld   hl,$0000
075f: 01 40 20     ld   bc,$2040
0762: c3 c7 06     jp   $06C7
0765: 11 2d 00     ld   de,$002D
0768: 21 00 02     ld   hl,$0200
076b: 01 28 1e     ld   bc,$1E28
076e: c3 c7 06     jp   $06C7
0771: 11 30 00     ld   de,$0030
0774: 21 13 eb     ld   hl,$EB13
0777: 0e 20        ld   c,$20
0779: cd 9b 07     call $079B
077c: 24           inc  h
077d: 7c           ld   a,h
077e: fe 0f        cp   $0F
0780: 20 f7        jr   nz,$0779
0782: c3 64 09     jp   $0964
0785: 11 2d 00     ld   de,$002D
0788: 21 13 0f     ld   hl,$0F13
078b: 0e 1c        ld   c,$1C
078d: cd 64 09     call $0964
0790: 25           dec  h
0791: cd 9b 07     call $079B
0794: 25           dec  h
0795: 7c           ld   a,h
0796: fe ea        cp   $EA
0798: 20 f7        jr   nz,$0791
079a: c9           ret
079b: 7c           ld   a,h
079c: fe 0f        cp   $0F
079e: 28 10        jr   z,$07B0
07a0: b7           or   a
07a1: fa ac 07     jp   m,$07AC
07a4: 7d           ld   a,l
07a5: fe 28        cp   $28
07a7: 30 03        jr   nc,$07AC
07a9: cd 64 09     call $0964
07ac: 2c           inc  l
07ad: 24           inc  h
07ae: 18 eb        jr   $079B
07b0: 7d           ld   a,l
07b1: fe 13        cp   $13
07b3: 28 0f        jr   z,$07C4
07b5: fe 28        cp   $28
07b7: 30 07        jr   nc,$07C0
07b9: 7c           ld   a,h
07ba: b9           cp   c
07bb: 30 03        jr   nc,$07C0
07bd: cd 64 09     call $0964
07c0: 2d           dec  l
07c1: 24           inc  h
07c2: 18 ec        jr   $07B0
07c4: 7c           ld   a,h
07c5: fe 0f        cp   $0F
07c7: 28 0f        jr   z,$07D8
07c9: b9           cp   c
07ca: 30 08        jr   nc,$07D4
07cc: 7d           ld   a,l
07cd: b7           or   a
07ce: fa d4 07     jp   m,$07D4
07d1: cd 64 09     call $0964
07d4: 2d           dec  l
07d5: 25           dec  h
07d6: 18 ec        jr   $07C4
07d8: 7d           ld   a,l
07d9: fe 13        cp   $13
07db: 28 10        jr   z,$07ED
07dd: b7           or   a
07de: fa e9 07     jp   m,$07E9
07e1: 7c           ld   a,h
07e2: b7           or   a
07e3: fa e9 07     jp   m,$07E9
07e6: cd 64 09     call $0964
07e9: 2c           inc  l
07ea: 25           dec  h
07eb: 18 eb        jr   $07D8
07ed: e5           push hl
07ee: d5           push de
07ef: c5           push bc
07f0: 3e 01        ld   a,$01
07f2: cd 35 06     call $0635
07f5: c1           pop  bc
07f6: d1           pop  de
07f7: e1           pop  hl
07f8: c9           ret
07f9: f5           push af
07fa: ef           rst  $28
07fb: f1           pop  af
07fc: c3 14 08     jp   $0814
07ff: 32 9c 71     ld   ($719C),a
0802: 5f           ld   e,a
0803: 16 00        ld   d,$00
0805: ef           rst  $28
0806: 21 04 84     ld   hl,$8404
0809: 4e           ld   c,(hl)
080a: 23           inc  hl
080b: 46           ld   b,(hl)
080c: 6b           ld   l,e
080d: 62           ld   h,d
080e: 29           add  hl,hl
080f: 29           add  hl,hl
0810: 19           add  hl,de
0811: 09           add  hl,bc
0812: 7e           ld   a,(hl)
0813: 23           inc  hl
0814: 5e           ld   e,(hl)
0815: 23           inc  hl
0816: 56           ld   d,(hl)
0817: 23           inc  hl
0818: 4e           ld   c,(hl)
0819: 23           inc  hl
081a: 46           ld   b,(hl)
081b: eb           ex   de,hl
081c: 57           ld   d,a
081d: 0a           ld   a,(bc)
081e: fe ff        cp   $FF
0820: 28 20        jr   z,$0842
0822: 5f           ld   e,a
0823: cd 64 09     call $0964
0826: 2c           inc  l
0827: 03           inc  bc
0828: 3a 9c 71     ld   a,($719C)
082b: b7           or   a
082c: 28 ef        jr   z,$081D
082e: c5           push bc
082f: d5           push de
0830: e5           push hl
0831: f7           rst  $30
0832: 3e 08        ld   a,$08
0834: cd 35 06     call $0635
0837: 3e 27        ld   a,$27
0839: cd 27 0b     call $0B27
083c: ef           rst  $28
083d: e1           pop  hl
083e: d1           pop  de
083f: c1           pop  bc
0840: 18 db        jr   $081D
0842: f7           rst  $30
0843: 32 9c 71     ld   ($719C),a
0846: c9           ret
0847: 3e 1a        ld   a,$1A
0849: cd 02 08     call $0802
084c: 3a fd 70     ld   a,($70FD)
084f: fe 0a        cp   $0A
0851: 38 02        jr   c,$0855
0853: 3e 09        ld   a,$09
0855: 5f           ld   e,a
0856: 16 58        ld   d,$58
0858: 21 26 1b     ld   hl,$1B26
085b: c3 64 09     jp   $0964
085e: 21 00 00     ld   hl,$0000
0861: 06 08        ld   b,$08
0863: 0f           rrca
0864: 30 01        jr   nc,$0867
0866: 19           add  hl,de
0867: eb           ex   de,hl
0868: 29           add  hl,hl
0869: eb           ex   de,hl
086a: 10 f7        djnz $0863
086c: 7c           ld   a,h
086d: e6 3f        and  $3F
086f: 67           ld   h,a
0870: c9           ret
0871: af           xor  a
0872: 06 10        ld   b,$10
0874: 29           add  hl,hl
0875: 17           rla
0876: 38 03        jr   c,$087B
0878: b9           cp   c
0879: 38 02        jr   c,$087D
087b: 91           sub  c
087c: 2c           inc  l
087d: 10 f5        djnz $0874
087f: c9           ret
0880: dd e5        push ix
0882: 01 1d 0a     ld   bc,$0A1D
0885: 21 1b 71     ld   hl,$711B
0888: dd 21 69 71  ld   ix,$7169
088c: fd 21 37 71  ld   iy,$7137
0890: 11 0e 06     ld   de,$060E
0893: c5           push bc
0894: 79           ld   a,c
0895: d9           exx
0896: cd 02 08     call $0802
0899: d9           exx
089a: 79           ld   a,c
089b: c6 0a        add  a,$0A
089d: d9           exx
089e: cd 02 08     call $0802
08a1: d9           exx
08a2: cd 70 13     call $1370
08a5: 01 06 00     ld   bc,$0006
08a8: 09           add  hl,bc
08a9: eb           ex   de,hl
08aa: 09           add  hl,bc
08ab: d5           push de
08ac: dd 5e 00     ld   e,(ix+$00)
08af: 16 00        ld   d,$00
08b1: 1c           inc  e
08b2: cd 64 09     call $0964
08b5: 0e 05        ld   c,$05
08b7: 09           add  hl,bc
08b8: dd 23        inc  ix
08ba: 06 05        ld   b,$05
08bc: fd 5e 00     ld   e,(iy+$00)
08bf: 16 03        ld   d,$03
08c1: cd 64 09     call $0964
08c4: fd 23        inc  iy
08c6: 23           inc  hl
08c7: 10 f3        djnz $08BC
08c9: 01 ea 01     ld   bc,$01EA
08cc: 09           add  hl,bc
08cd: d1           pop  de
08ce: eb           ex   de,hl
08cf: c1           pop  bc
08d0: 0c           inc  c
08d1: 10 c0        djnz $0893
08d3: dd e1        pop  ix
08d5: c9           ret
08d6: 3a c1 71     ld   a,($71C1)
08d9: 4f           ld   c,a
08da: 3a c0 71     ld   a,($71C0)
08dd: cb 39        srl  c
08df: 1f           rra
08e0: 85           add  a,l
08e1: 1f           rra
08e2: 1f           rra
08e3: e6 3f        and  $3F
08e5: 6f           ld   l,a
08e6: 3a c3 71     ld   a,($71C3)
08e9: 4f           ld   c,a
08ea: 3a c2 71     ld   a,($71C2)
08ed: cb 39        srl  c
08ef: 1f           rra
08f0: 84           add  a,h
08f1: 1f           rra
08f2: 1f           rra
08f3: e6 3f        and  $3F
08f5: 67           ld   h,a
08f6: c9           ret
08f7: 3a c9 71     ld   a,($71C9)
08fa: 4f           ld   c,a
08fb: 3a c8 71     ld   a,($71C8)
08fe: cb 39        srl  c
0900: 1f           rra
0901: 85           add  a,l
0902: 1f           rra
0903: 1f           rra
0904: e6 3f        and  $3F
0906: 6f           ld   l,a
0907: 3a c3 71     ld   a,($71C3)
090a: 4f           ld   c,a
090b: 3a c2 71     ld   a,($71C2)
090e: cb 39        srl  c
0910: 1f           rra
0911: 84           add  a,h
0912: 1f           rra
0913: 1f           rra
0914: e6 3f        and  $3F
0916: 67           ld   h,a
0917: c9           ret
0918: db 10        in   a,($10)
091a: 4f           ld   c,a
091b: db 11        in   a,($11)
091d: 1f           rra
091e: cb 19        rr   c
0920: cb 19        rr   c
0922: cb 19        rr   c
0924: 85           add  a,l
0925: e6 3f        and  $3F
0927: 6f           ld   l,a
0928: db 12        in   a,($12)
092a: 1f           rra
092b: 1f           rra
092c: 1f           rra
092d: 84           add  a,h
092e: e6 1f        and  $1F
0930: 67           ld   h,a
0931: c9           ret
0932: e5           push hl
0933: cb 3c        srl  h
0935: 1f           rra
0936: cb 3c        srl  h
0938: 1f           rra
0939: e6 c0        and  $C0
093b: b5           or   l
093c: 6f           ld   l,a
093d: 7c           ld   a,h
093e: d3 25        out  ($25),a
0940: 7d           ld   a,l
0941: d3 24        out  ($24),a
0943: 7a           ld   a,d
0944: d3 63        out  ($63),a
0946: 7b           ld   a,e
0947: d3 62        out  ($62),a
0949: e1           pop  hl
094a: c9           ret
094b: e5           push hl
094c: cb 3c        srl  h
094e: 1f           rra
094f: cb 3c        srl  h
0951: 1f           rra
0952: e6 c0        and  $C0
0954: b5           or   l
0955: 6f           ld   l,a
0956: 7c           ld   a,h
0957: d3 35        out  ($35),a
0959: 7d           ld   a,l
095a: d3 34        out  ($34),a
095c: 7a           ld   a,d
095d: d3 65        out  ($65),a
095f: 7b           ld   a,e
0960: d3 64        out  ($64),a
0962: e1           pop  hl
0963: c9           ret
0964: e5           push hl
0965: 7c           ld   a,h
0966: 26 00        ld   h,$00
0968: 1f           rra
0969: cb 1c        rr   h
096b: 1f           rra
096c: cb 1c        rr   h
096e: d3 15        out  ($15),a
0970: 7d           ld   a,l
0971: b4           or   h
0972: d3 14        out  ($14),a
0974: 7a           ld   a,d
0975: d3 61        out  ($61),a
0977: 7b           ld   a,e
0978: d3 60        out  ($60),a
097a: e1           pop  hl
097b: c9           ret
097c: e5           push hl
097d: cb 3c        srl  h
097f: 1f           rra
0980: cb 3c        srl  h
0982: 1f           rra
0983: e6 c0        and  $C0
0985: b5           or   l
0986: 6f           ld   l,a
0987: cd a0 09     call $09A0
098a: 13           inc  de
098b: 2c           inc  l
098c: cd a0 09     call $09A0
098f: 13           inc  de
0990: 01 3f 00     ld   bc,$003F
0993: 09           add  hl,bc
0994: cd a0 09     call $09A0
0997: 2c           inc  l
0998: 13           inc  de
0999: cd a0 09     call $09A0
099c: e1           pop  hl
099d: 2c           inc  l
099e: 2c           inc  l
099f: c9           ret
09a0: 0e 15        ld   c,$15
09a2: ed 61        out  (c),h
09a4: 0d           dec  c
09a5: ed 69        out  (c),l
09a7: 0e 61        ld   c,$61
09a9: ed 51        out  (c),d
09ab: 0d           dec  c
09ac: ed 59        out  (c),e
09ae: c9           ret
09af: e5           push hl
09b0: cb 3c        srl  h
09b2: 1f           rra
09b3: cb 3c        srl  h
09b5: 1f           rra
09b6: e6 c0        and  $C0
09b8: b5           or   l
09b9: 6f           ld   l,a
09ba: 7c           ld   a,h
09bb: d3 15        out  ($15),a
09bd: 7d           ld   a,l
09be: d3 14        out  ($14),a
09c0: db 60        in   a,($60)
09c2: 5f           ld   e,a
09c3: db 61        in   a,($61)
09c5: 57           ld   d,a
09c6: e1           pop  hl
09c7: c9           ret
09c8: ed a0        ldi
09ca: ed a0        ldi
09cc: ed a0        ldi
09ce: ed a0        ldi
09d0: ed a0        ldi
09d2: ed a0        ldi
09d4: ed a0        ldi
09d6: ed a0        ldi
09d8: ed a0        ldi
09da: ed a0        ldi
09dc: ed a0        ldi
09de: ed a0        ldi
09e0: ed a0        ldi
09e2: ed a0        ldi
09e4: ed a0        ldi
09e6: ed a0        ldi
09e8: c9           ret
09e9: 21 02 70     ld   hl,$7002
09ec: af           xor  a
09ed: be           cp   (hl)
09ee: 20 fd        jr   nz,$09ED
09f0: 34           inc  (hl)
09f1: 23           inc  hl
09f2: 23           inc  hl
09f3: 36 05        ld   (hl),$05
09f5: 2a cd 72     ld   hl,($72CD)
09f8: 22 06 70     ld   ($7006),hl
09fb: dd 6e 04     ld   l,(ix+$04)
09fe: dd 66 05     ld   h,(ix+$05)
0a01: 22 08 70     ld   ($7008),hl
0a04: 2a cf 72     ld   hl,($72CF)
0a07: 22 0a 70     ld   ($700A),hl
0a0a: dd 6e 06     ld   l,(ix+$06)
0a0d: dd 66 07     ld   h,(ix+$07)
0a10: 22 0c 70     ld   ($700C),hl
0a13: d3 5a        out  ($5A),a
0a15: 3c           inc  a
0a16: d3 5a        out  ($5A),a
0a18: 3a 02 70     ld   a,($7002)
0a1b: b7           or   a
0a1c: 20 fa        jr   nz,$0A18
0a1e: 2a 1e 70     ld   hl,($701E)
0a21: 7d           ld   a,l
0a22: c9           ret
0a23: 21 02 70     ld   hl,$7002
0a26: af           xor  a
0a27: be           cp   (hl)
0a28: 20 fd        jr   nz,$0A27
0a2a: 34           inc  (hl)
0a2b: 23           inc  hl
0a2c: 23           inc  hl
0a2d: 36 0a        ld   (hl),$0A
0a2f: dd 6e 04     ld   l,(ix+$04)
0a32: dd 66 05     ld   h,(ix+$05)
0a35: 22 06 70     ld   ($7006),hl
0a38: dd 6e 06     ld   l,(ix+$06)
0a3b: dd 66 07     ld   h,(ix+$07)
0a3e: 22 08 70     ld   ($7008),hl
0a41: dd 6e 0a     ld   l,(ix+$0a)
0a44: 67           ld   h,a
0a45: 22 0a 70     ld   ($700A),hl
0a48: dd 6e 09     ld   l,(ix+$09)
0a4b: 22 0c 70     ld   ($700C),hl
0a4e: d3 5a        out  ($5A),a
0a50: 3c           inc  a
0a51: d3 5a        out  ($5A),a
0a53: 3a 02 70     ld   a,($7002)
0a56: b7           or   a
0a57: 20 fa        jr   nz,$0A53
0a59: 2a 1e 70     ld   hl,($701E)
0a5c: dd 75 04     ld   (ix+$04),l
0a5f: dd 74 05     ld   (ix+$05),h
0a62: 2a 20 70     ld   hl,($7020)
0a65: dd 75 06     ld   (ix+$06),l
0a68: dd 74 07     ld   (ix+$07),h
0a6b: c9           ret
0a6c: 3a ce 72     ld   a,($72CE)
0a6f: 67           ld   h,a
0a70: 3a d0 72     ld   a,($72D0)
0a73: 6f           ld   l,a
0a74: dd 5e 07     ld   e,(ix+$07)
0a77: dd 56 05     ld   d,(ix+$05)
0a7a: 93           sub  e
0a7b: 06 01        ld   b,$01
0a7d: 0e 04        ld   c,$04
0a7f: 1e 1c        ld   e,$1C
0a81: 30 07        jr   nc,$0A8A
0a83: ed 44        neg
0a85: 04           inc  b
0a86: 0e 0c        ld   c,$0C
0a88: 1e 14        ld   e,$14
0a8a: 6f           ld   l,a
0a8b: 7c           ld   a,h
0a8c: 92           sub  d
0a8d: 30 04        jr   nc,$0A93
0a8f: ed 44        neg
0a91: 04           inc  b
0a92: 4b           ld   c,e
0a93: 5f           ld   e,a
0a94: eb           ex   de,hl
0a95: 10 fd        djnz $0A94
0a97: 7d           ld   a,l
0a98: bb           cp   e
0a99: 30 03        jr   nc,$0A9E
0a9b: 06 80        ld   b,$80
0a9d: eb           ex   de,hl
0a9e: 7d           ld   a,l
0a9f: 93           sub  e
0aa0: 93           sub  e
0aa1: 30 0d        jr   nc,$0AB0
0aa3: 83           add  a,e
0aa4: 87           add  a,a
0aa5: 38 1b        jr   c,$0AC2
0aa7: 87           add  a,a
0aa8: 38 18        jr   c,$0AC2
0aaa: bb           cp   e
0aab: 30 15        jr   nc,$0AC2
0aad: c3 c3 0a     jp   $0AC3
0ab0: 04           inc  b
0ab1: 6f           ld   l,a
0ab2: 7b           ld   a,e
0ab3: bd           cp   l
0ab4: 30 0c        jr   nc,$0AC2
0ab6: 04           inc  b
0ab7: fe 20        cp   $20
0ab9: 30 07        jr   nc,$0AC2
0abb: 87           add  a,a
0abc: 87           add  a,a
0abd: 87           add  a,a
0abe: bd           cp   l
0abf: 30 01        jr   nc,$0AC2
0ac1: 04           inc  b
0ac2: 04           inc  b
0ac3: 78           ld   a,b
0ac4: b7           or   a
0ac5: f2 ca 0a     jp   p,$0ACA
0ac8: ed 44        neg
0aca: 81           add  a,c
0acb: 0f           rrca
0acc: e6 0f        and  $0F
0ace: c9           ret
0acf: b9           cp   c
0ad0: c8           ret  z
0ad1: 47           ld   b,a
0ad2: a9           xor  c
0ad3: e6 08        and  $08
0ad5: 78           ld   a,b
0ad6: 20 04        jr   nz,$0ADC
0ad8: 91           sub  c
0ad9: c3 eb 0a     jp   $0AEB
0adc: b9           cp   c
0add: 38 07        jr   c,$0AE6
0adf: 91           sub  c
0ae0: fe 08        cp   $08
0ae2: 3f           ccf
0ae3: c3 eb 0a     jp   $0AEB
0ae6: 91           sub  c
0ae7: ed 44        neg
0ae9: fe 08        cp   $08
0aeb: 79           ld   a,c
0aec: 38 04        jr   c,$0AF2
0aee: 3c           inc  a
0aef: e6 0f        and  $0F
0af1: c9           ret
0af2: 3d           dec  a
0af3: e6 0f        and  $0F
0af5: c9           ret
0af6: 3a 8a 71     ld   a,($718A)
0af9: ed 44        neg
0afb: 1e 00        ld   e,$00
0afd: cb 2f        sra  a
0aff: cb 1b        rr   e
0b01: 57           ld   d,a
0b02: dd 6e 04     ld   l,(ix+$04)
0b05: dd 66 05     ld   h,(ix+$05)
0b08: 19           add  hl,de
0b09: dd 75 04     ld   (ix+$04),l
0b0c: dd 74 05     ld   (ix+$05),h
0b0f: 3a 8b 71     ld   a,($718B)
0b12: 1e 00        ld   e,$00
0b14: cb 2f        sra  a
0b16: cb 1b        rr   e
0b18: 57           ld   d,a
0b19: dd 6e 06     ld   l,(ix+$06)
0b1c: dd 66 07     ld   h,(ix+$07)
0b1f: 19           add  hl,de
0b20: dd 75 06     ld   (ix+$06),l
0b23: dd 74 07     ld   (ix+$07),h
0b26: c9           ret
0b27: 4f           ld   c,a
0b28: fe fe        cp   $FE
0b2a: 28 13        jr   z,$0B3F
0b2c: 3a ad 71     ld   a,($71AD)
0b2f: 07           rlca
0b30: 79           ld   a,c
0b31: 30 0c        jr   nc,$0B3F
0b33: db 50        in   a,($50)
0b35: e6 08        and  $08
0b37: c0           ret  nz
0b38: 79           ld   a,c
0b39: fe 05        cp   $05
0b3b: d8           ret  c
0b3c: fe 0d        cp   $0D
0b3e: d0           ret  nc
0b3f: 21 80 71     ld   hl,$7180
0b42: fe fe        cp   $FE
0b44: 28 1d        jr   z,$0B63
0b46: 07           rlca
0b47: 30 0e        jr   nc,$0B57
0b49: cb 3f        srl  a
0b4b: 06 08        ld   b,$08
0b4d: e5           push hl
0b4e: be           cp   (hl)
0b4f: 20 02        jr   nz,$0B53
0b51: 36 00        ld   (hl),$00
0b53: 23           inc  hl
0b54: 10 f8        djnz $0B4E
0b56: e1           pop  hl
0b57: 06 08        ld   b,$08
0b59: 7e           ld   a,(hl)
0b5a: b7           or   a
0b5b: 28 04        jr   z,$0B61
0b5d: 23           inc  hl
0b5e: 10 f9        djnz $0B59
0b60: c9           ret
0b61: 71           ld   (hl),c
0b62: c9           ret
0b63: 71           ld   (hl),c
0b64: af           xor  a
0b65: 23           inc  hl
0b66: 77           ld   (hl),a
0b67: 23           inc  hl
0b68: 77           ld   (hl),a
0b69: 23           inc  hl
0b6a: 77           ld   (hl),a
0b6b: 23           inc  hl
0b6c: 77           ld   (hl),a
0b6d: 23           inc  hl
0b6e: 77           ld   (hl),a
0b6f: 23           inc  hl
0b70: 77           ld   (hl),a
0b71: 23           inc  hl
0b72: 77           ld   (hl),a
0b73: c9           ret
0b74: 4f           ld   c,a
0b75: 06 04        ld   b,$04
0b77: 21 c0 72     ld   hl,$72C0
0b7a: 7e           ld   a,(hl)
0b7b: b7           or   a
0b7c: 28 04        jr   z,$0B82
0b7e: 23           inc  hl
0b7f: 10 f9        djnz $0B7A
0b81: c9           ret
0b82: 71           ld   (hl),c
0b83: c9           ret
0b84: af           xor  a
0b85: 57           ld   d,a
0b86: dd 21 a7 0b  ld   ix,$0BA7
0b8a: 06 07        ld   b,$07
0b8c: dd 6e 00     ld   l,(ix+$00)
0b8f: dd 66 01     ld   h,(ix+$01)
0b92: dd 5e 02     ld   e,(ix+$02)
0b95: dd 4e 04     ld   c,(ix+$04)
0b98: 77           ld   (hl),a
0b99: dd 86 03     add  a,(ix+$03)
0b9c: 19           add  hl,de
0b9d: 0d           dec  c
0b9e: 20 f8        jr   nz,$0B98
0ba0: 1e 05        ld   e,$05
0ba2: dd 19        add  ix,de
0ba4: 10 e6        djnz $0B8C
0ba6: c9           ret
0ba7: 00           nop
0ba8: 76           halt
0ba9: 20 04        jr   nz,$0BAF
0bab: 15           dec  d
0bac: 40           ld   b,b
0bad: 75           ld   (hl),l
0bae: 20 02        jr   nz,$0BB2
0bb0: 06 a0        ld   b,$A0
0bb2: 78           ld   a,b
0bb3: 10 02        djnz $0BB7
0bb5: 05           dec  b
0bb6: f8           ret  m
0bb7: 72           ld   (hl),d
0bb8: 20 04        jr   nz,$0BBE
0bba: 0c           inc  c
0bbb: 78           ld   a,b
0bbc: 74           ld   (hl),h
0bbd: 14           inc  d
0bbe: 01 08 18     ld   bc,$1808
0bc1: 75           ld   (hl),l
0bc2: 14           inc  d
0bc3: 01 02 f0     ld   bc,$F002
0bc6: 78           ld   a,b
0bc7: 10 04        djnz $0BCD
0bc9: 03           inc  bc
0bca: 3e 0c        ld   a,$0C
0bcc: d3 5c        out  ($5C),a
0bce: 3a cb 71     ld   a,($71CB)
0bd1: f5           push af
0bd2: 21 ff 83     ld   hl,$83FF
0bd5: 11 ff ab     ld   de,$ABFF
0bd8: 01 00 04     ld   bc,$0400
0bdb: cd 04 0c     call $0C04
0bde: 3e 07        ld   a,$07
0be0: 32 cb 71     ld   ($71CB),a
0be3: 21 5f 8c     ld   hl,$8C5F
0be6: 11 ff a7     ld   de,$A7FF
0be9: 01 00 08     ld   bc,$0800
0bec: cd 04 0c     call $0C04
0bef: 21 5f 8e     ld   hl,$8E5F
0bf2: 11 ff ad     ld   de,$ADFF
0bf5: 01 00 02     ld   bc,$0200
0bf8: cd 04 0c     call $0C04
0bfb: f1           pop  af
0bfc: 32 cb 71     ld   ($71CB),a
0bff: 3e 0d        ld   a,$0D
0c01: d3 5c        out  ($5C),a
0c03: c9           ret
0c04: 3a cb 71     ld   a,($71CB)
0c07: d3 70        out  ($70),a
0c09: 7e           ld   a,(hl)
0c0a: 08           ex   af,af'
0c0b: f7           rst  $30
0c0c: 08           ex   af,af'
0c0d: 12           ld   (de),a
0c0e: 2b           dec  hl
0c0f: 1b           dec  de
0c10: 0b           dec  bc
0c11: 78           ld   a,b
0c12: b1           or   c
0c13: 20 ef        jr   nz,$0C04
0c15: c9           ret
0c16: 3a ad 71     ld   a,($71AD)
0c19: 07           rlca
0c1a: d8           ret  c
0c1b: 21 00 1c     ld   hl,$1C00
0c1e: 11 f0 6a     ld   de,$6AF0
0c21: cd 7c 09     call $097C
0c24: 3a b9 71     ld   a,($71B9)
0c27: fe 09        cp   $09
0c29: 38 02        jr   c,$0C2D
0c2b: 3e 09        ld   a,$09
0c2d: 87           add  a,a
0c2e: 87           add  a,a
0c2f: c6 a0        add  a,$A0
0c31: 5f           ld   e,a
0c32: 16 42        ld   d,$42
0c34: c3 7c 09     jp   $097C
0c37: 3e 0b        ld   a,$0B
0c39: cd 02 08     call $0802
0c3c: 3e 0c        ld   a,$0C
0c3e: cd 02 08     call $0802
0c41: 21 b9 71     ld   hl,$71B9
0c44: e5           push hl
0c45: 35           dec  (hl)
0c46: cd 16 0c     call $0C16
0c49: e1           pop  hl
0c4a: 34           inc  (hl)
0c4b: cd f8 0c     call $0CF8
0c4e: cd 0a 0d     call $0D0A
0c51: 0e 00        ld   c,$00
0c53: 16 cf        ld   d,$CF
0c55: 21 22 1d     ld   hl,$1D22
0c58: 3a bf 71     ld   a,($71BF)
0c5b: 47           ld   b,a
0c5c: cb 41        bit  0,c
0c5e: 20 07        jr   nz,$0C67
0c60: e6 f0        and  $F0
0c62: 1e 1a        ld   e,$1A
0c64: 28 0a        jr   z,$0C70
0c66: 0c           inc  c
0c67: 0f           rrca
0c68: 0f           rrca
0c69: 0f           rrca
0c6a: 0f           rrca
0c6b: e6 0f        and  $0F
0c6d: c6 27        add  a,$27
0c6f: 5f           ld   e,a
0c70: cd 64 09     call $0964
0c73: 2c           inc  l
0c74: 78           ld   a,b
0c75: cb 41        bit  0,c
0c77: 20 07        jr   nz,$0C80
0c79: e6 0f        and  $0F
0c7b: 1e 1a        ld   e,$1A
0c7d: 28 06        jr   z,$0C85
0c7f: 0c           inc  c
0c80: e6 0f        and  $0F
0c82: c6 27        add  a,$27
0c84: 5f           ld   e,a
0c85: cd 64 09     call $0964
0c88: 2c           inc  l
0c89: 3a be 71     ld   a,($71BE)
0c8c: cb 49        bit  1,c
0c8e: cb c9        set  1,c
0c90: 28 c9        jr   z,$0C5B
0c92: 1e 27        ld   e,$27
0c94: c3 64 09     jp   $0964
0c97: 3e 70        ld   a,$70
0c99: 32 ba 71     ld   ($71BA),a
0c9c: c3 b8 0c     jp   $0CB8
0c9f: 08           ex   af,af'
0ca0: 21 ba 71     ld   hl,$71BA
0ca3: 7e           ld   a,(hl)
0ca4: fe 70        cp   $70
0ca6: d0           ret  nc
0ca7: e6 70        and  $70
0ca9: 47           ld   b,a
0caa: 08           ex   af,af'
0cab: 86           add  a,(hl)
0cac: f8           ret  m
0cad: 77           ld   (hl),a
0cae: e6 70        and  $70
0cb0: b8           cp   b
0cb1: 20 05        jr   nz,$0CB8
0cb3: 3e 09        ld   a,$09
0cb5: c3 27 0b     jp   $0B27
0cb8: 3e 04        ld   a,$04
0cba: cd 27 0b     call $0B27
0cbd: cd 35 6b     call $6B35
0cc0: cd f8 0c     call $0CF8
0cc3: 3e 40        ld   a,$40
0cc5: 32 c8 72     ld   ($72C8),a
0cc8: c9           ret
0cc9: 3a c8 72     ld   a,($72C8)
0ccc: b7           or   a
0ccd: c8           ret  z
0cce: 3d           dec  a
0ccf: 32 c8 72     ld   ($72C8),a
0cd2: cb 4f        bit  1,a
0cd4: 16 cb        ld   d,$CB
0cd6: 28 02        jr   z,$0CDA
0cd8: 16 9b        ld   d,$9B
0cda: 3a bb 71     ld   a,($71BB)
0cdd: 87           add  a,a
0cde: 87           add  a,a
0cdf: 1e 80        ld   e,$80
0ce1: 83           add  a,e
0ce2: 5f           ld   e,a
0ce3: 21 06 1c     ld   hl,$1C06
0ce6: cd 7c 09     call $097C
0ce9: 3a ba 71     ld   a,($71BA)
0cec: e6 70        and  $70
0cee: 0f           rrca
0cef: 0f           rrca
0cf0: c6 c8        add  a,$C8
0cf2: 5f           ld   e,a
0cf3: cb 82        res  0,d
0cf5: c3 7c 09     jp   $097C
0cf8: 21 08 1c     ld   hl,$1C08
0cfb: 3a ba 71     ld   a,($71BA)
0cfe: e6 70        and  $70
0d00: 0f           rrca
0d01: 0f           rrca
0d02: c6 c8        add  a,$C8
0d04: 5f           ld   e,a
0d05: 16 ca        ld   d,$CA
0d07: c3 7c 09     jp   $097C
0d0a: 3a bb 71     ld   a,($71BB)
0d0d: 87           add  a,a
0d0e: 87           add  a,a
0d0f: 11 80 cb     ld   de,$CB80
0d12: 83           add  a,e
0d13: 5f           ld   e,a
0d14: 21 06 1c     ld   hl,$1C06
0d17: cd 7c 09     call $097C
0d1a: 21 0c 1c     ld   hl,$1C0C
0d1d: 3a bc 71     ld   a,($71BC)
0d20: cb 47        bit  0,a
0d22: 28 08        jr   z,$0D2C
0d24: 08           ex   af,af'
0d25: 11 9c 73     ld   de,$739C
0d28: cd 7c 09     call $097C
0d2b: 08           ex   af,af'
0d2c: cb 77        bit  6,a
0d2e: 28 08        jr   z,$0D38
0d30: 08           ex   af,af'
0d31: 11 74 a3     ld   de,$A374
0d34: cd 7c 09     call $097C
0d37: 08           ex   af,af'
0d38: cb 4f        bit  1,a
0d3a: 28 08        jr   z,$0D44
0d3c: 08           ex   af,af'
0d3d: 11 94 93     ld   de,$9394
0d40: cd 7c 09     call $097C
0d43: 08           ex   af,af'
0d44: cb 5f        bit  3,a
0d46: 28 08        jr   z,$0D50
0d48: 08           ex   af,af'
0d49: 11 78 43     ld   de,$4378
0d4c: cd 7c 09     call $097C
0d4f: 08           ex   af,af'
0d50: cb 67        bit  4,a
0d52: 28 06        jr   z,$0D5A
0d54: 11 90 8b     ld   de,$8B90
0d57: cd 7c 09     call $097C
0d5a: 3a bd 71     ld   a,($71BD)
0d5d: cb 67        bit  4,a
0d5f: 28 08        jr   z,$0D69
0d61: 08           ex   af,af'
0d62: 11 ac c3     ld   de,$C3AC
0d65: cd 7c 09     call $097C
0d68: 08           ex   af,af'
0d69: cb 6f        bit  5,a
0d6b: 28 06        jr   z,$0D73
0d6d: 11 a8 c3     ld   de,$C3A8
0d70: cd 7c 09     call $097C
0d73: 3e 1e        ld   a,$1E
0d75: 95           sub  l
0d76: c8           ret  z
0d77: 4f           ld   c,a
0d78: 06 02        ld   b,$02
0d7a: 11 30 00     ld   de,$0030
0d7d: c3 c7 06     jp   $06C7
0d80: 3a ad 71     ld   a,($71AD)
0d83: 07           rlca
0d84: da e1 0e     jp   c,$0EE1
0d87: 21 dc 71     ld   hl,$71DC
0d8a: 7e           ld   a,(hl)
0d8b: 0f           rrca
0d8c: d8           ret  c
0d8d: dd 21 c9 72  ld   ix,$72C9
0d91: 0f           rrca
0d92: da f3 0d     jp   c,$0DF3
0d95: cb ce        set  1,(hl)
0d97: 21 35 0c     ld   hl,$0C35
0d9a: 22 78 71     ld   ($7178),hl
0d9d: cd fa 1a     call $1AFA
0da0: 3e 97        ld   a,$97
0da2: cd 02 08     call $0802
0da5: 3e 98        ld   a,$98
0da7: cd 02 08     call $0802
0daa: 3e 99        ld   a,$99
0dac: cd 02 08     call $0802
0daf: 3e 9a        ld   a,$9A
0db1: cd 02 08     call $0802
0db4: 16 03        ld   d,$03
0db6: 2e 08        ld   l,$08
0db8: 26 0b        ld   h,$0B
0dba: 1e 20        ld   e,$20
0dbc: 06 1c        ld   b,$1C
0dbe: cd 64 09     call $0964
0dc1: 1c           inc  e
0dc2: 7c           ld   a,h
0dc3: fe 17        cp   $17
0dc5: 28 06        jr   z,$0DCD
0dc7: c6 04        add  a,$04
0dc9: 67           ld   h,a
0dca: c3 d3 0d     jp   $0DD3
0dcd: 26 0b        ld   h,$0B
0dcf: 7d           ld   a,l
0dd0: c6 04        add  a,$04
0dd2: 6f           ld   l,a
0dd3: 10 e9        djnz $0DBE
0dd5: 11 d8 71     ld   de,$71D8
0dd8: 21 d7 71     ld   hl,$71D7
0ddb: 36 3c        ld   (hl),$3C
0ddd: 01 04 00     ld   bc,$0004
0de0: ed b0        ldir
0de2: 11 c9 72     ld   de,$72C9
0de5: 21 e7 0e     ld   hl,$0EE7
0de8: cd d8 09     call $09D8
0deb: cd fa 04     call $04FA
0dee: 3e 1f        ld   a,$1F
0df0: c3 27 0b     jp   $0B27
0df3: 21 13 1a     ld   hl,$1A13
0df6: 16 03        ld   d,$03
0df8: cd 35 15     call $1535
0dfb: 2a 78 71     ld   hl,($7178)
0dfe: 2b           dec  hl
0dff: 7d           ld   a,l
0e00: b4           or   h
0e01: ca bb 0e     jp   z,$0EBB
0e04: 22 78 71     ld   ($7178),hl
0e07: 21 7e 71     ld   hl,$717E
0e0a: 7e           ld   a,(hl)
0e0b: fe 03        cp   $03
0e0d: ca bb 0e     jp   z,$0EBB
0e10: cd fa 04     call $04FA
0e13: cd 90 06     call $0690
0e16: 57           ld   d,a
0e17: 21 7b 71     ld   hl,$717B
0e1a: 5e           ld   e,(hl)
0e1b: 77           ld   (hl),a
0e1c: e6 70        and  $70
0e1e: ca 64 0e     jp   z,$0E64
0e21: 7b           ld   a,e
0e22: e6 70        and  $70
0e24: c2 64 0e     jp   nz,$0E64
0e27: 47           ld   b,a
0e28: 23           inc  hl
0e29: 7e           ld   a,(hl)
0e2a: 07           rlca
0e2b: 07           rlca
0e2c: 4f           ld   c,a
0e2d: 23           inc  hl
0e2e: 7e           ld   a,(hl)
0e2f: 81           add  a,c
0e30: c6 20        add  a,$20
0e32: fe 3b        cp   $3B
0e34: ca bb 0e     jp   z,$0EBB
0e37: 23           inc  hl
0e38: 4e           ld   c,(hl)
0e39: fe 37        cp   $37
0e3b: d5           push de
0e3c: 28 06        jr   z,$0E44
0e3e: 34           inc  (hl)
0e3f: 16 40        ld   d,$40
0e41: c3 4e 0e     jp   $0E4E
0e44: 16 58        ld   d,$58
0e46: 79           ld   a,c
0e47: b7           or   a
0e48: 3e 3c        ld   a,$3C
0e4a: 28 02        jr   z,$0E4E
0e4c: 0d           dec  c
0e4d: 35           dec  (hl)
0e4e: f5           push af
0e4f: 21 13 19     ld   hl,$1913
0e52: 09           add  hl,bc
0e53: 1e 24        ld   e,$24
0e55: cd 64 09     call $0964
0e58: f1           pop  af
0e59: 21 d7 71     ld   hl,$71D7
0e5c: 09           add  hl,bc
0e5d: 77           ld   (hl),a
0e5e: 3e 2b        ld   a,$2B
0e60: cd 27 0b     call $0B27
0e63: d1           pop  de
0e64: 7a           ld   a,d
0e65: e6 0f        and  $0F
0e67: 20 04        jr   nz,$0E6D
0e69: 32 7f 71     ld   ($717F),a
0e6c: c9           ret
0e6d: 21 7f 71     ld   hl,$717F
0e70: 34           inc  (hl)
0e71: 7e           ld   a,(hl)
0e72: fe 01        cp   $01
0e74: 28 05        jr   z,$0E7B
0e76: fe 18        cp   $18
0e78: d8           ret  c
0e79: 36 10        ld   (hl),$10
0e7b: 7a           ld   a,d
0e7c: 2e 03        ld   l,$03
0e7e: 0f           rrca
0e7f: 38 04        jr   c,$0E85
0e81: 2d           dec  l
0e82: c3 7e 0e     jp   $0E7E
0e85: 26 00        ld   h,$00
0e87: 54           ld   d,h
0e88: 5d           ld   e,l
0e89: 29           add  hl,hl
0e8a: 29           add  hl,hl
0e8b: 19           add  hl,de
0e8c: 01 ef 0e     ld   bc,$0EEF
0e8f: 09           add  hl,bc
0e90: cb 7e        bit  7,(hl)
0e92: 20 09        jr   nz,$0E9D
0e94: 01 ce 72     ld   bc,$72CE
0e97: 11 7c 71     ld   de,$717C
0e9a: c3 a3 0e     jp   $0EA3
0e9d: 01 d0 72     ld   bc,$72D0
0ea0: 11 7d 71     ld   de,$717D
0ea3: 7e           ld   a,(hl)
0ea4: cb bf        res  7,a
0ea6: eb           ex   de,hl
0ea7: be           cp   (hl)
0ea8: eb           ex   de,hl
0ea9: 20 02        jr   nz,$0EAD
0eab: 23           inc  hl
0eac: 23           inc  hl
0ead: 23           inc  hl
0eae: 1a           ld   a,(de)
0eaf: 86           add  a,(hl)
0eb0: 12           ld   (de),a
0eb1: 23           inc  hl
0eb2: 0a           ld   a,(bc)
0eb3: 86           add  a,(hl)
0eb4: 02           ld   (bc),a
0eb5: 0b           dec  bc
0eb6: 60           ld   h,b
0eb7: 69           ld   l,c
0eb8: cb be        res  7,(hl)
0eba: c9           ret
0ebb: cd 7a 05     call $057A
0ebe: 16 43        ld   d,$43
0ec0: 21 13 1a     ld   hl,$1A13
0ec3: cd 35 15     call $1535
0ec6: 3e 0f        ld   a,$0F
0ec8: cd 35 06     call $0635
0ecb: 3e fe        ld   a,$FE
0ecd: cd 27 0b     call $0B27
0ed0: cd 2c 15     call $152C
0ed3: 06 20        ld   b,$20
0ed5: dd 5e 0f     ld   e,(ix+$0f)
0ed8: 21 c9 72     ld   hl,$72C9
0edb: cd 08 15     call $1508
0ede: dd 73 0f     ld   (ix+$0f),e
0ee1: 21 dc 71     ld   hl,$71DC
0ee4: cb c6        set  0,(hl)
0ee6: c9           ret
0ee7: 17           rla
0ee8: 02           ld   (bc),a
0ee9: 07           rlca
0eea: 08           ex   af,af'
0eeb: 00           nop
0eec: 22 00 4a     ld   ($4A00),hl
0eef: 06 01        ld   b,$01
0ef1: 10 fa        djnz $0EED
0ef3: a0           and  b
0ef4: 00           nop
0ef5: ff           rst  $38
0ef6: f0           ret  p
0ef7: 06 60        ld   b,$60
0ef9: 83           add  a,e
0efa: 01 f0 fd     ld   bc,$FDF0
0efd: 30 80        jr   nc,$0E7F
0eff: ff           rst  $38
0f00: 10 03        djnz $0F05
0f02: d0           ret  nc
0f03: 3a 11 71     ld   a,($7111)
0f06: e6 03        and  $03
0f08: 37           scf
0f09: c0           ret  nz
0f0a: ef           rst  $28
0f0b: 2a c4 72     ld   hl,($72C4)
0f0e: 7e           ld   a,(hl)
0f0f: 23           inc  hl
0f10: 22 c4 72     ld   ($72C4),hl
0f13: fe 1b        cp   $1B
0f15: 20 0e        jr   nz,$0F25
0f17: 5e           ld   e,(hl)
0f18: 23           inc  hl
0f19: 56           ld   d,(hl)
0f1a: 23           inc  hl
0f1b: ed 53 c6 72  ld   ($72C6),de
0f1f: 22 c4 72     ld   ($72C4),hl
0f22: f7           rst  $30
0f23: 37           scf
0f24: c9           ret
0f25: fe ff        cp   $FF
0f27: ca 30 00     jp   z,$0030
0f2a: 5f           ld   e,a
0f2b: 2a c6 72     ld   hl,($72C6)
0f2e: 7d           ld   a,l
0f2f: 3c           inc  a
0f30: 32 c6 72     ld   ($72C6),a
0f33: 16 40        ld   d,$40
0f35: cd 64 09     call $0964
0f38: f7           rst  $30
0f39: 3e 24        ld   a,$24
0f3b: cd 27 0b     call $0B27
0f3e: 37           scf
0f3f: c9           ret
0f40: 11 2d 00     ld   de,$002D
0f43: 01 11 08     ld   bc,$0811
0f46: 21 0c 08     ld   hl,$080C
0f49: c3 c7 06     jp   $06C7
0f4c: ef           rst  $28
0f4d: 2a 44 84     ld   hl,($8444)
0f50: d9           exx
0f51: 21 04 04     ld   hl,$0404
0f54: 01 20 14     ld   bc,$1420
0f57: 11 10 04     ld   de,$0410
0f5a: c5           push bc
0f5b: e5           push hl
0f5c: d5           push de
0f5d: d9           exx
0f5e: 7e           ld   a,(hl)
0f5f: 23           inc  hl
0f60: d9           exx
0f61: b2           or   d
0f62: 57           ld   d,a
0f63: cd 64 09     call $0964
0f66: d1           pop  de
0f67: 13           inc  de
0f68: 2c           inc  l
0f69: 0d           dec  c
0f6a: 20 f0        jr   nz,$0F5C
0f6c: e1           pop  hl
0f6d: 24           inc  h
0f6e: c1           pop  bc
0f6f: 10 e9        djnz $0F5A
0f71: f7           rst  $30
0f72: c9           ret
0f73: 3a b1 71     ld   a,($71B1)
0f76: 47           ld   b,a
0f77: 87           add  a,a
0f78: 87           add  a,a
0f79: 80           add  a,b
0f7a: 5f           ld   e,a
0f7b: 16 00        ld   d,$00
0f7d: 21 60 5d     ld   hl,$5D60
0f80: 19           add  hl,de
0f81: 11 b7 72     ld   de,$72B7
0f84: ed a0        ldi
0f86: ed a0        ldi
0f88: 7e           ld   a,(hl)
0f89: d3 70        out  ($70),a
0f8b: ed a0        ldi
0f8d: 7e           ld   a,(hl)
0f8e: 23           inc  hl
0f8f: 66           ld   h,(hl)
0f90: 6f           ld   l,a
0f91: ed a0        ldi
0f93: ed a0        ldi
0f95: 3a cb 71     ld   a,($71CB)
0f98: d3 70        out  ($70),a
0f9a: c9           ret
0f9b: 21 95 0f     ld   hl,$0F95
0f9e: e5           push hl
0f9f: 3a b9 72     ld   a,($72B9)
0fa2: d3 70        out  ($70),a
0fa4: 2a c0 71     ld   hl,($71C0)
0fa7: 7d           ld   a,l
0fa8: e6 f8        and  $F8
0faa: 6f           ld   l,a
0fab: 3a 8a 71     ld   a,($718A)
0fae: b7           or   a
0faf: ca 74 10     jp   z,$1074
0fb2: 08           ex   af,af'
0fb3: eb           ex   de,hl
0fb4: 2a c2 71     ld   hl,($71C2)
0fb7: 01 40 00     ld   bc,$0040
0fba: 37           scf
0fbb: ed 42        sbc  hl,bc
0fbd: 30 03        jr   nc,$0FC2
0fbf: 21 00 00     ld   hl,$0000
0fc2: 22 b3 72     ld   ($72B3),hl
0fc5: 2a c2 71     ld   hl,($71C2)
0fc8: 01 30 01     ld   bc,$0130
0fcb: 09           add  hl,bc
0fcc: 22 b5 72     ld   ($72B5),hl
0fcf: 08           ex   af,af'
0fd0: eb           ex   de,hl
0fd1: f2 24 10     jp   p,$1024
0fd4: 3e 01        ld   a,$01
0fd6: 32 b2 72     ld   ($72B2),a
0fd9: 01 40 00     ld   bc,$0040
0fdc: ed 42        sbc  hl,bc
0fde: 30 03        jr   nc,$0FE3
0fe0: 21 00 00     ld   hl,$0000
0fe3: eb           ex   de,hl
0fe4: dd 2a ba 72  ld   ix,($72BA)
0fe8: c3 f7 0f     jp   $0FF7
0feb: da 74 10     jp   c,$1074
0fee: dd 22 ba 72  ld   ($72BA),ix
0ff2: 01 f8 ff     ld   bc,$FFF8
0ff5: dd 09        add  ix,bc
0ff7: dd 7e 00     ld   a,(ix+$00)
0ffa: fe ff        cp   $FF
0ffc: ca 74 10     jp   z,$1074
0fff: 6f           ld   l,a
1000: dd 66 01     ld   h,(ix+$01)
1003: b7           or   a
1004: ed 52        sbc  hl,de
1006: 20 e3        jr   nz,$0FEB
1008: dd 4e 02     ld   c,(ix+$02)
100b: dd 46 03     ld   b,(ix+$03)
100e: 2a b5 72     ld   hl,($72B5)
1011: b7           or   a
1012: ed 42        sbc  hl,bc
1014: 38 d8        jr   c,$0FEE
1016: 2a b3 72     ld   hl,($72B3)
1019: 37           scf
101a: ed 42        sbc  hl,bc
101c: 30 d0        jr   nc,$0FEE
101e: cd 19 11     call $1119
1021: c3 ee 0f     jp   $0FEE
1024: af           xor  a
1025: 32 b2 72     ld   ($72B2),a
1028: 01 80 01     ld   bc,$0180
102b: 09           add  hl,bc
102c: cb 7c        bit  7,h
102e: 28 03        jr   z,$1033
1030: 21 00 00     ld   hl,$0000
1033: eb           ex   de,hl
1034: dd 2a ba 72  ld   ix,($72BA)
1038: c3 47 10     jp   $1047
103b: d2 74 10     jp   nc,$1074
103e: dd 22 ba 72  ld   ($72BA),ix
1042: 01 08 00     ld   bc,$0008
1045: dd 09        add  ix,bc
1047: dd 7e 00     ld   a,(ix+$00)
104a: fe ff        cp   $FF
104c: ca 74 10     jp   z,$1074
104f: 6f           ld   l,a
1050: dd 66 01     ld   h,(ix+$01)
1053: b7           or   a
1054: ed 52        sbc  hl,de
1056: 20 e3        jr   nz,$103B
1058: dd 4e 02     ld   c,(ix+$02)
105b: dd 46 03     ld   b,(ix+$03)
105e: 2a b3 72     ld   hl,($72B3)
1061: 37           scf
1062: ed 42        sbc  hl,bc
1064: 30 dc        jr   nc,$1042
1066: 2a b5 72     ld   hl,($72B5)
1069: b7           or   a
106a: ed 42        sbc  hl,bc
106c: 38 06        jr   c,$1074
106e: cd 19 11     call $1119
1071: c3 42 10     jp   $1042
1074: 2a c2 71     ld   hl,($71C2)
1077: 7d           ld   a,l
1078: e6 f8        and  $F8
107a: 6f           ld   l,a
107b: 3a 8b 71     ld   a,($718B)
107e: b7           or   a
107f: c8           ret  z
1080: f2 8c 10     jp   p,$108C
1083: 01 40 00     ld   bc,$0040
1086: ed 42        sbc  hl,bc
1088: eb           ex   de,hl
1089: c3 91 10     jp   $1091
108c: 01 30 01     ld   bc,$0130
108f: 09           add  hl,bc
1090: eb           ex   de,hl
1091: 2a c0 71     ld   hl,($71C0)
1094: 01 40 00     ld   bc,$0040
1097: 37           scf
1098: ed 42        sbc  hl,bc
109a: 30 03        jr   nc,$109F
109c: 21 00 00     ld   hl,$0000
109f: 22 b3 72     ld   ($72B3),hl
10a2: 2a c0 71     ld   hl,($71C0)
10a5: 01 80 01     ld   bc,$0180
10a8: 09           add  hl,bc
10a9: 22 b5 72     ld   ($72B5),hl
10ac: dd 2a ba 72  ld   ix,($72BA)
10b0: 3a b2 72     ld   a,($72B2)
10b3: 0f           rrca
10b4: d2 ef 10     jp   nc,$10EF
10b7: c3 c0 10     jp   $10C0
10ba: d0           ret  nc
10bb: 01 08 00     ld   bc,$0008
10be: dd 09        add  ix,bc
10c0: dd 7e 00     ld   a,(ix+$00)
10c3: fe ff        cp   $FF
10c5: c8           ret  z
10c6: 4f           ld   c,a
10c7: dd 46 01     ld   b,(ix+$01)
10ca: 2a b3 72     ld   hl,($72B3)
10cd: b7           or   a
10ce: ed 42        sbc  hl,bc
10d0: 30 e9        jr   nc,$10BB
10d2: 2a b5 72     ld   hl,($72B5)
10d5: b7           or   a
10d6: ed 42        sbc  hl,bc
10d8: d8           ret  c
10d9: dd 6e 02     ld   l,(ix+$02)
10dc: dd 66 03     ld   h,(ix+$03)
10df: ed 52        sbc  hl,de
10e1: 20 d8        jr   nz,$10BB
10e3: cd 19 11     call $1119
10e6: c3 bb 10     jp   $10BB
10e9: d8           ret  c
10ea: 01 f8 ff     ld   bc,$FFF8
10ed: dd 09        add  ix,bc
10ef: dd 7e 00     ld   a,(ix+$00)
10f2: fe ff        cp   $FF
10f4: c8           ret  z
10f5: 4f           ld   c,a
10f6: dd 46 01     ld   b,(ix+$01)
10f9: 2a b5 72     ld   hl,($72B5)
10fc: b7           or   a
10fd: ed 42        sbc  hl,bc
10ff: 38 e9        jr   c,$10EA
1101: 2a b3 72     ld   hl,($72B3)
1104: b7           or   a
1105: ed 42        sbc  hl,bc
1107: d0           ret  nc
1108: dd 6e 02     ld   l,(ix+$02)
110b: dd 66 03     ld   h,(ix+$03)
110e: b7           or   a
110f: ed 52        sbc  hl,de
1111: 20 d7        jr   nz,$10EA
1113: cd 19 11     call $1119
1116: c3 ea 10     jp   $10EA
1119: dd 7e 04     ld   a,(ix+$04)
111c: 21 e1 71     ld   hl,$71E1
111f: 01 00 00     ld   bc,$0000
1122: fe 0f        cp   $0F
1124: 28 04        jr   z,$112A
1126: d6 04        sub  $04
1128: 87           add  a,a
1129: 4f           ld   c,a
112a: 09           add  hl,bc
112b: dd 4e 05     ld   c,(ix+$05)
112e: af           xor  a
112f: cb 19        rr   c
1131: 1f           rra
1132: cb 19        rr   c
1134: 1f           rra
1135: cb 19        rr   c
1137: 1f           rra
1138: 1f           rra
1139: 1f           rra
113a: 09           add  hl,bc
113b: 4f           ld   c,a
113c: fd 21 4a 11  ld   iy,$114A
1140: fd 09        add  iy,bc
1142: dd 7e 04     ld   a,(ix+$04)
1145: dd e5        push ix
1147: c1           pop  bc
1148: fd e9        jp   (iy)
114a: cb 46        bit  0,(hl)
114c: c0           ret  nz
114d: cb c6        set  0,(hl)
114f: c3 f9 05     jp   $05F9
1152: cb 4e        bit  1,(hl)
1154: c0           ret  nz
1155: cb ce        set  1,(hl)
1157: c3 f9 05     jp   $05F9
115a: cb 56        bit  2,(hl)
115c: c0           ret  nz
115d: cb d6        set  2,(hl)
115f: c3 f9 05     jp   $05F9
1162: cb 5e        bit  3,(hl)
1164: c0           ret  nz
1165: cb de        set  3,(hl)
1167: c3 f9 05     jp   $05F9
116a: cb 66        bit  4,(hl)
116c: c0           ret  nz
116d: cb e6        set  4,(hl)
116f: c3 f9 05     jp   $05F9
1172: cb 6e        bit  5,(hl)
1174: c0           ret  nz
1175: cb ee        set  5,(hl)
1177: c3 f9 05     jp   $05F9
117a: cb 76        bit  6,(hl)
117c: c0           ret  nz
117d: cb f6        set  6,(hl)
117f: c3 f9 05     jp   $05F9
1182: cb 7e        bit  7,(hl)
1184: c0           ret  nz
1185: cb fe        set  7,(hl)
1187: c3 f9 05     jp   $05F9
118a: 21 2c 70     ld   hl,$702C
118d: 7e           ld   a,(hl)
118e: b7           or   a
118f: 28 02        jr   z,$1193
1191: 35           dec  (hl)
1192: c9           ret
1193: 21 ae 71     ld   hl,$71AE
1196: 7e           ld   a,(hl)
1197: b7           or   a
1198: c2 fb 11     jp   nz,$11FB
119b: 34           inc  (hl)
119c: af           xor  a
119d: 21 b5 71     ld   hl,$71B5
11a0: 11 b6 71     ld   de,$71B6
11a3: 01 79 00     ld   bc,$0079
11a6: 77           ld   (hl),a
11a7: ed b0        ldir
11a9: 32 2f 72     ld   ($722F),a
11ac: 21 33 72     ld   hl,$7233
11af: 11 34 72     ld   de,$7234
11b2: 01 79 00     ld   bc,$0079
11b5: 77           ld   (hl),a
11b6: ed b0        ldir
11b8: cd e1 12     call $12E1
11bb: 32 b9 71     ld   ($71B9),a
11be: 32 37 72     ld   ($7237),a
11c1: 3e 01        ld   a,$01
11c3: 32 ce 71     ld   ($71CE),a
11c6: 3e 04        ld   a,$04
11c8: 32 4c 72     ld   ($724C),a
11cb: 21 10 20     ld   hl,$2010
11ce: 22 d1 71     ld   ($71D1),hl
11d1: 21 20 10     ld   hl,$1020
11d4: 22 4f 72     ld   ($724F),hl
11d7: 21 00 00     ld   hl,$0000
11da: 22 d3 71     ld   ($71D3),hl
11dd: 22 51 72     ld   ($7251),hl
11e0: 21 80 77     ld   hl,$7780
11e3: 22 d5 71     ld   ($71D5),hl
11e6: 22 53 72     ld   ($7253),hl
11e9: cd 4e 69     call $694E
11ec: cd 7e 06     call $067E
11ef: cd 4e 69     call $694E
11f2: cd 7e 06     call $067E
11f5: cd ca 0b     call $0BCA
11f8: c3 fa 1a     jp   $1AFA
11fb: fe 01        cp   $01
11fd: 20 23        jr   nz,$1222
11ff: 36 02        ld   (hl),$02
1201: 21 2c 70     ld   hl,$702C
1204: 36 40        ld   (hl),$40
1206: 3e 18        ld   a,$18
1208: cd 02 08     call $0802
120b: 3e 19        ld   a,$19
120d: cd 02 08     call $0802
1210: cd 47 08     call $0847
1213: 21 0f 14     ld   hl,$140F
1216: 01 0a 02     ld   bc,$020A
1219: 11 40 4f     ld   de,$4F40
121c: cd 1d 60     call $601D
121f: c3 8f 5d     jp   $5D8F
1222: fe 02        cp   $02
1224: 20 10        jr   nz,$1236
1226: 36 06        ld   (hl),$06
1228: 21 2c 70     ld   hl,$702C
122b: 36 ff        ld   (hl),$FF
122d: cd 65 07     call $0765
1230: cd 80 08     call $0880
1233: c3 47 08     jp   $0847
1236: fe 06        cp   $06
1238: 20 12        jr   nz,$124C
123a: 36 04        ld   (hl),$04
123c: 21 2c 70     ld   hl,$702C
123f: 36 80        ld   (hl),$80
1241: cd 65 07     call $0765
1244: 3e 10        ld   a,$10
1246: cd 02 08     call $0802
1249: c3 47 08     jp   $0847
124c: fe 04        cp   $04
124e: 20 05        jr   nz,$1255
1250: 36 05        ld   (hl),$05
1252: c3 59 07     jp   $0759
1255: fe 03        cp   $03
1257: 20 63        jr   nz,$12BC
1259: 21 2b 70     ld   hl,$702B
125c: cb 46        bit  0,(hl)
125e: 20 0d        jr   nz,$126D
1260: 34           inc  (hl)
1261: af           xor  a
1262: 32 b1 71     ld   ($71B1),a
1265: cd 9c 11     call $119C
1268: 3e 0d        ld   a,$0D
126a: cd 02 08     call $0802
126d: db 58        in   a,($58)
126f: e6 60        and  $60
1271: 20 05        jr   nz,$1278
1273: 21 2b 70     ld   hl,$702B
1276: cb ce        set  1,(hl)
1278: cd 47 08     call $0847
127b: 3a fd 70     ld   a,($70FD)
127e: fe 02        cp   $02
1280: 30 15        jr   nc,$1297
1282: 3e 0e        ld   a,$0E
1284: cd 02 08     call $0802
1287: 21 2b 70     ld   hl,$702B
128a: cb 4e        bit  1,(hl)
128c: c8           ret  z
128d: db 58        in   a,($58)
128f: e6 20        and  $20
1291: c8           ret  z
1292: 01 10 01     ld   bc,$0110
1295: 18 17        jr   $12AE
1297: 3e 0f        ld   a,$0F
1299: cd 02 08     call $0802
129c: 21 2b 70     ld   hl,$702B
129f: cb 4e        bit  1,(hl)
12a1: c8           ret  z
12a2: db 58        in   a,($58)
12a4: cb 6f        bit  5,a
12a6: 20 ea        jr   nz,$1292
12a8: e6 40        and  $40
12aa: c8           ret  z
12ab: 01 80 02     ld   bc,$0280
12ae: 21 fd 70     ld   hl,$70FD
12b1: 7e           ld   a,(hl)
12b2: 90           sub  b
12b3: 77           ld   (hl),a
12b4: 21 ae 71     ld   hl,$71AE
12b7: 36 04        ld   (hl),$04
12b9: 23           inc  hl
12ba: 71           ld   (hl),c
12bb: c9           ret
12bc: 3a b1 71     ld   a,($71B1)
12bf: 87           add  a,a
12c0: 5f           ld   e,a
12c1: 16 00        ld   d,$00
12c3: ef           rst  $28
12c4: 2a 58 84     ld   hl,($8458)
12c7: 19           add  hl,de
12c8: 5e           ld   e,(hl)
12c9: 23           inc  hl
12ca: 56           ld   d,(hl)
12cb: f7           rst  $30
12cc: ed 53 13 71  ld   ($7113),de
12d0: af           xor  a
12d1: 32 15 71     ld   ($7115),a
12d4: 3e 02        ld   a,$02
12d6: cd f6 05     call $05F6
12d9: 3e 33        ld   a,$33
12db: cd 20 06     call $0620
12de: c3 84 0b     jp   $0B84
12e1: db 52        in   a,($52)
12e3: 0f           rrca
12e4: 0f           rrca
12e5: 0f           rrca
12e6: 0f           rrca
12e7: e6 03        and  $03
12e9: 5f           ld   e,a
12ea: 16 00        ld   d,$00
12ec: 21 34 00     ld   hl,$0034
12ef: 19           add  hl,de
12f0: 7e           ld   a,(hl)
12f1: c9           ret
12f2: 3a ae 71     ld   a,($71AE)
12f5: fe 05        cp   $05
12f7: c0           ret  nz
12f8: 34           inc  (hl)
12f9: c3 d0 14     jp   $14D0
12fc: 3a ad 71     ld   a,($71AD)
12ff: 07           rlca
1300: d8           ret  c
1301: 21 2a 70     ld   hl,$702A
1304: cb 46        bit  0,(hl)
1306: 28 ea        jr   z,$12F2
1308: 3a b0 71     ld   a,($71B0)
130b: 0f           rrca
130c: da de 13     jp   c,$13DE
130f: 2a be 72     ld   hl,($72BE)
1312: 7c           ld   a,h
1313: b5           or   l
1314: c8           ret  z
1315: 11 b2 71     ld   de,$71B2
1318: 1a           ld   a,(de)
1319: 85           add  a,l
131a: 27           daa
131b: 12           ld   (de),a
131c: 13           inc  de
131d: 1a           ld   a,(de)
131e: 8c           adc  a,h
131f: 27           daa
1320: 12           ld   (de),a
1321: 13           inc  de
1322: 1a           ld   a,(de)
1323: ce 00        adc  a,$00
1325: 27           daa
1326: 12           ld   (de),a
1327: 21 00 00     ld   hl,$0000
132a: 22 be 72     ld   ($72BE),hl
132d: dc 01 15     call c,$1501
1330: 21 b6 71     ld   hl,$71B6
1333: 11 b4 71     ld   de,$71B4
1336: 06 02        ld   b,$02
1338: cd 15 15     call $1515
133b: 38 06        jr   c,$1343
133d: cd a4 13     call $13A4
1340: cd 98 13     call $1398
1343: 3a af 71     ld   a,($71AF)
1346: e6 40        and  $40
1348: 11 03 01     ld   de,$0103
134b: 28 03        jr   z,$1350
134d: 11 1f 01     ld   de,$011F
1350: 21 b4 71     ld   hl,$71B4
1353: cd 70 13     call $1370
1356: 21 b4 71     ld   hl,$71B4
1359: 11 18 71     ld   de,$7118
135c: cd 13 15     call $1513
135f: d0           ret  nc
1360: 21 b2 71     ld   hl,$71B2
1363: 11 16 71     ld   de,$7116
1366: ed a0        ldi
1368: ed a0        ldi
136a: ed a0        ldi
136c: 2b           dec  hl
136d: 11 11 01     ld   de,$0111
1370: af           xor  a
1371: cd 77 13     call $1377
1374: cd 77 13     call $1377
1377: 06 02        ld   b,$02
1379: ed 6f        rld  (hl)
137b: e5           push hl
137c: eb           ex   de,hl
137d: 5f           ld   e,a
137e: 16 40        ld   d,$40
1380: 38 08        jr   c,$138A
1382: 28 04        jr   z,$1388
1384: 37           scf
1385: c3 8a 13     jp   $138A
1388: 1e 2d        ld   e,$2D
138a: 08           ex   af,af'
138b: cd 64 09     call $0964
138e: eb           ex   de,hl
138f: 1c           inc  e
1390: 08           ex   af,af'
1391: e1           pop  hl
1392: 10 e5        djnz $1379
1394: ed 6f        rld  (hl)
1396: 2b           dec  hl
1397: c9           ret
1398: 21 b9 71     ld   hl,$71B9
139b: 34           inc  (hl)
139c: cd 16 0c     call $0C16
139f: 3e 03        ld   a,$03
13a1: c3 27 0b     jp   $0B27
13a4: 21 b6 71     ld   hl,$71B6
13a7: 7e           ld   a,(hl)
13a8: 3c           inc  a
13a9: c8           ret  z
13aa: ed 5b b7 71  ld   de,($71B7)
13ae: 1a           ld   a,(de)
13af: fe ff        cp   $FF
13b1: 20 02        jr   nz,$13B5
13b3: 77           ld   (hl),a
13b4: c9           ret
13b5: 2b           dec  hl
13b6: 86           add  a,(hl)
13b7: 27           daa
13b8: 77           ld   (hl),a
13b9: 23           inc  hl
13ba: 13           inc  de
13bb: 1a           ld   a,(de)
13bc: 4f           ld   c,a
13bd: cb bf        res  7,a
13bf: 8e           adc  a,(hl)
13c0: 27           daa
13c1: 30 01        jr   nc,$13C4
13c3: 9f           sbc  a,a
13c4: 77           ld   (hl),a
13c5: cb 79        bit  7,c
13c7: c0           ret  nz
13c8: 13           inc  de
13c9: ed 53 b7 71  ld   ($71B7),de
13cd: c9           ret
13ce: 30 00        jr   nc,$13D0
13d0: 50           ld   d,b
13d1: 80           add  a,b
13d2: 50           ld   d,b
13d3: 00           nop
13d4: 50           ld   d,b
13d5: 80           add  a,b
13d6: 30 00        jr   nc,$13D8
13d8: ff           rst  $38
13d9: 00           nop
13da: 50           ld   d,b
13db: 00           nop
13dc: ff           rst  $38
13dd: 00           nop
13de: 21 2a 70     ld   hl,$702A
13e1: 7e           ld   a,(hl)
13e2: 07           rlca
13e3: 38 24        jr   c,$1409
13e5: cb fe        set  7,(hl)
13e7: cd fa 1a     call $1AFA
13ea: cd 69 14     call $1469
13ed: d2 5a 14     jp   nc,$145A
13f0: 3a fd 70     ld   a,($70FD)
13f3: 32 2b 70     ld   ($702B),a
13f6: 21 c0 00     ld   hl,$00C0
13f9: 22 7e 71     ld   ($717E),hl
13fc: cd 80 08     call $0880
13ff: 21 05 06     ld   hl,$0605
1402: cd 1e 15     call $151E
1405: 22 79 71     ld   ($7179),hl
1408: c9           ret
1409: 3a fd 70     ld   a,($70FD)
140c: b7           or   a
140d: 28 0e        jr   z,$141D
140f: 21 2b 70     ld   hl,$702B
1412: be           cp   (hl)
1413: c2 4a 14     jp   nz,$144A
1416: db 58        in   a,($58)
1418: e6 60        and  $60
141a: c2 4a 14     jp   nz,$144A
141d: 2a 7e 71     ld   hl,($717E)
1420: 2b           dec  hl
1421: 7d           ld   a,l
1422: b4           or   h
1423: ca 4a 14     jp   z,$144A
1426: 22 7e 71     ld   ($717E),hl
1429: 3a 11 71     ld   a,($7111)
142c: e6 0f        and  $0F
142e: 28 05        jr   z,$1435
1430: ee 08        xor  $08
1432: c0           ret  nz
1433: 3e 58        ld   a,$58
1435: 4f           ld   c,a
1436: 06 1f        ld   b,$1F
1438: 2a 79 71     ld   hl,($7179)
143b: cd af 09     call $09AF
143e: 7a           ld   a,d
143f: e6 07        and  $07
1441: b1           or   c
1442: 57           ld   d,a
1443: cd 64 09     call $0964
1446: 23           inc  hl
1447: 10 f2        djnz $143B
1449: c9           ret
144a: 3e fe        ld   a,$FE
144c: cd 27 0b     call $0B27
144f: cd 2c 15     call $152C
1452: 06 20        ld   b,$20
1454: 21 c9 72     ld   hl,$72C9
1457: cd 08 15     call $1508
145a: 21 b0 71     ld   hl,$71B0
145d: cb 86        res  0,(hl)
145f: 21 ad 71     ld   hl,$71AD
1462: cb c6        set  0,(hl)
1464: 3c           inc  a
1465: 32 2a 70     ld   ($702A),a
1468: c9           ret
1469: 21 b4 71     ld   hl,$71B4
146c: 11 36 71     ld   de,$7136
146f: 0e 0a        ld   c,$0A
1471: e5           push hl
1472: d5           push de
1473: cd 13 15     call $1513
1476: d1           pop  de
1477: e1           pop  hl
1478: 30 06        jr   nc,$1480
147a: 1b           dec  de
147b: 1b           dec  de
147c: 1b           dec  de
147d: 0d           dec  c
147e: 20 f1        jr   nz,$1471
1480: 79           ld   a,c
1481: 32 78 71     ld   ($7178),a
1484: 3e 0a        ld   a,$0A
1486: 91           sub  c
1487: c8           ret  z
1488: 3d           dec  a
1489: 4f           ld   c,a
148a: 87           add  a,a
148b: 06 00        ld   b,$00
148d: 11 36 71     ld   de,$7136
1490: f5           push af
1491: 28 07        jr   z,$149A
1493: 81           add  a,c
1494: 4f           ld   c,a
1495: 21 33 71     ld   hl,$7133
1498: ed b8        lddr
149a: 0e 03        ld   c,$03
149c: 21 b4 71     ld   hl,$71B4
149f: ed b8        lddr
14a1: 11 68 71     ld   de,$7168
14a4: f1           pop  af
14a5: f5           push af
14a6: 28 0b        jr   z,$14B3
14a8: 0f           rrca
14a9: 4f           ld   c,a
14aa: 07           rlca
14ab: 07           rlca
14ac: 81           add  a,c
14ad: 4f           ld   c,a
14ae: 21 63 71     ld   hl,$7163
14b1: ed b8        lddr
14b3: 21 db 71     ld   hl,$71DB
14b6: 01 05 00     ld   bc,$0005
14b9: ed b8        lddr
14bb: 11 72 71     ld   de,$7172
14be: f1           pop  af
14bf: 0f           rrca
14c0: 28 06        jr   z,$14C8
14c2: 4f           ld   c,a
14c3: 21 71 71     ld   hl,$7171
14c6: ed b8        lddr
14c8: f5           push af
14c9: 3a b1 71     ld   a,($71B1)
14cc: 12           ld   (de),a
14cd: f1           pop  af
14ce: 37           scf
14cf: c9           ret
14d0: cd f5 14     call $14F5
14d3: 22 b7 71     ld   ($71B7),hl
14d6: 22 35 72     ld   ($7235),hl
14d9: cd 0d 15     call $150D
14dc: cd a4 13     call $13A4
14df: cd 7e 06     call $067E
14e2: cd 0d 15     call $150D
14e5: cd a4 13     call $13A4
14e8: cd 7e 06     call $067E
14eb: cd 2c 15     call $152C
14ee: 21 00 00     ld   hl,$0000
14f1: 22 be 72     ld   ($72BE),hl
14f4: c9           ret
14f5: db 52        in   a,($52)
14f7: 21 ce 13     ld   hl,$13CE
14fa: e6 0c        and  $0C
14fc: 5f           ld   e,a
14fd: 16 00        ld   d,$00
14ff: 19           add  hl,de
1500: c9           ret
1501: 06 03        ld   b,$03
1503: 3e 99        ld   a,$99
1505: 21 b2 71     ld   hl,$71B2
1508: 77           ld   (hl),a
1509: 23           inc  hl
150a: 10 fc        djnz $1508
150c: c9           ret
150d: 06 05        ld   b,$05
150f: af           xor  a
1510: c3 05 15     jp   $1505
1513: 06 03        ld   b,$03
1515: b7           or   a
1516: 1a           ld   a,(de)
1517: be           cp   (hl)
1518: c0           ret  nz
1519: 1b           dec  de
151a: 2b           dec  hl
151b: 10 f9        djnz $1516
151d: c9           ret
151e: 3a 78 71     ld   a,($7178)
1521: b7           or   a
1522: c8           ret  z
1523: 11 00 02     ld   de,$0200
1526: 19           add  hl,de
1527: 3d           dec  a
1528: c8           ret  z
1529: c3 26 15     jp   $1526
152c: 21 78 71     ld   hl,$7178
152f: 06 08        ld   b,$08
1531: af           xor  a
1532: c3 08 15     jp   $1508
1535: 3e 05        ld   a,$05
1537: f5           push af
1538: 01 d7 71     ld   bc,$71D7
153b: 0a           ld   a,(bc)
153c: 5f           ld   e,a
153d: cd 64 09     call $0964
1540: f1           pop  af
1541: 3d           dec  a
1542: c8           ret  z
1543: f5           push af
1544: 2c           inc  l
1545: 03           inc  bc
1546: c3 3b 15     jp   $153B
1549: 3a dc 71     ld   a,($71DC)
154c: 0f           rrca
154d: d2 80 0d     jp   nc,$0D80
1550: 3a dd 71     ld   a,($71DD)
1553: 0f           rrca
1554: d2 8c 55     jp   nc,$558C
1557: 3a cb 71     ld   a,($71CB)
155a: d3 70        out  ($70),a
155c: 21 2c 70     ld   hl,$702C
155f: cb 46        bit  0,(hl)
1561: c2 d3 15     jp   nz,$15D3
1564: 34           inc  (hl)
1565: cd da 16     call $16DA
1568: cd 3f 07     call $073F
156b: 21 00 00     ld   hl,$0000
156e: 01 28 20     ld   bc,$2028
1571: 11 30 00     ld   de,$0030
1574: cd c7 06     call $06C7
1577: cd 4c 0f     call $0F4C
157a: cd e8 06     call $06E8
157d: 3e 01        ld   a,$01
157f: cd 35 06     call $0635
1582: 3a ad 71     ld   a,($71AD)
1585: 07           rlca
1586: 38 25        jr   c,$15AD
1588: 3a af 71     ld   a,($71AF)
158b: 07           rlca
158c: 30 1f        jr   nc,$15AD
158e: 21 08 17     ld   hl,$1708
1591: 11 6a 74     ld   de,$746A
1594: 01 07 00     ld   bc,$0007
1597: ed b0        ldir
1599: 3a af 71     ld   a,($71AF)
159c: e6 40        and  $40
159e: 11 f8 16     ld   de,$16F8
15a1: 28 03        jr   z,$15A6
15a3: 11 00 17     ld   de,$1700
15a6: dd 21 69 74  ld   ix,$7469
15aa: cd 36 04     call $0436
15ad: dd 21 91 74  ld   ix,$7491
15b1: dd 36 01 04  ld   (ix+$01),$04
15b5: dd 36 02 00  ld   (ix+$02),$00
15b9: dd 36 03 0c  ld   (ix+$03),$0C
15bd: 3a b1 71     ld   a,($71B1)
15c0: 87           add  a,a
15c1: 5f           ld   e,a
15c2: 16 00        ld   d,$00
15c4: 21 0f 17     ld   hl,$170F
15c7: 19           add  hl,de
15c8: 7e           ld   a,(hl)
15c9: dd 77 05     ld   (ix+$05),a
15cc: 23           inc  hl
15cd: 7e           ld   a,(hl)
15ce: dd 77 07     ld   (ix+$07),a
15d1: f7           rst  $30
15d2: c9           ret
15d3: cb 4e        bit  1,(hl)
15d5: c2 14 16     jp   nz,$1614
15d8: cd 89 16     call $1689
15db: cd 9b 0f     call $0F9B
15de: cd ad 16     call $16AD
15e1: f7           rst  $30
15e2: cd 59 16     call $1659
15e5: 21 2b 70     ld   hl,$702B
15e8: 35           dec  (hl)
15e9: c0           ret  nz
15ea: 36 30        ld   (hl),$30
15ec: 23           inc  hl
15ed: cb ce        set  1,(hl)
15ef: 3a cb 71     ld   a,($71CB)
15f2: d3 70        out  ($70),a
15f4: 2a c0 71     ld   hl,($71C0)
15f7: 22 01 7b     ld   ($7B01),hl
15fa: 2a c2 71     ld   hl,($71C2)
15fd: 22 03 7b     ld   ($7B03),hl
1600: cd 56 18     call $1856
1603: 2a c8 71     ld   hl,($71C8)
1606: 22 01 7b     ld   ($7B01),hl
1609: 2a c2 71     ld   hl,($71C2)
160c: 22 03 7b     ld   ($7B03),hl
160f: cd 1d 19     call $191D
1612: f7           rst  $30
1613: c9           ret
1614: cb 56        bit  2,(hl)
1616: c2 26 16     jp   nz,$1626
1619: f7           rst  $30
161a: cd 59 16     call $1659
161d: 21 2b 70     ld   hl,$702B
1620: 35           dec  (hl)
1621: c0           ret  nz
1622: 23           inc  hl
1623: cb d6        set  2,(hl)
1625: c9           ret
1626: cb 5e        bit  3,(hl)
1628: c2 19 17     jp   nz,$1719
162b: f7           rst  $30
162c: cd c5 16     call $16C5
162f: 3a cb 71     ld   a,($71CB)
1632: d3 70        out  ($70),a
1634: cd 37 0c     call $0C37
1637: 21 2c 70     ld   hl,$702C
163a: cb de        set  3,(hl)
163c: 3e 01        ld   a,$01
163e: cd f6 05     call $05F6
1641: 21 ad 71     ld   hl,$71AD
1644: cb 7e        bit  7,(hl)
1646: 28 04        jr   z,$164C
1648: cb de        set  3,(hl)
164a: 18 08        jr   $1654
164c: 3a af 71     ld   a,($71AF)
164f: 07           rlca
1650: 30 02        jr   nc,$1654
1652: cb d6        set  2,(hl)
1654: f7           rst  $30
1655: 3c           inc  a
1656: c3 35 06     jp   $0635
1659: dd 21 91 74  ld   ix,$7491
165d: 3a 11 71     ld   a,($7111)
1660: 0f           rrca
1661: 0f           rrca
1662: e6 03        and  $03
1664: c6 e4        add  a,$E4
1666: dd 77 00     ld   (ix+$00),a
1669: c3 fa 04     jp   $04FA
166c: ed 5b c0 71  ld   de,($71C0)
1670: 21 20 fe     ld   hl,$FE20
1673: 19           add  hl,de
1674: 22 c0 71     ld   ($71C0),hl
1677: eb           ex   de,hl
1678: 3a ca 71     ld   a,($71CA)
167b: 4f           ld   c,a
167c: cd 71 08     call $0871
167f: 11 20 fe     ld   de,$FE20
1682: 19           add  hl,de
1683: 22 c8 71     ld   ($71C8),hl
1686: 3e 3c        ld   a,$3C
1688: c9           ret
1689: 21 08 00     ld   hl,$0008
168c: 22 8a 71     ld   ($718A),hl
168f: 2a c0 71     ld   hl,($71C0)
1692: 22 01 7b     ld   ($7B01),hl
1695: 2a c2 71     ld   hl,($71C2)
1698: 22 03 7b     ld   ($7B03),hl
169b: cd 56 18     call $1856
169e: 2a c8 71     ld   hl,($71C8)
16a1: 22 01 7b     ld   ($7B01),hl
16a4: 2a c2 71     ld   hl,($71C2)
16a7: 22 03 7b     ld   ($7B03),hl
16aa: c3 1d 19     jp   $191D
16ad: 11 08 00     ld   de,$0008
16b0: 2a c0 71     ld   hl,($71C0)
16b3: 19           add  hl,de
16b4: 22 c0 71     ld   ($71C0),hl
16b7: 22 92 71     ld   ($7192),hl
16ba: 2a c8 71     ld   hl,($71C8)
16bd: 19           add  hl,de
16be: 22 c8 71     ld   ($71C8),hl
16c1: 22 94 71     ld   ($7194),hl
16c4: c9           ret
16c5: 3a 78 74     ld   a,($7478)
16c8: 06 04        ld   b,$04
16ca: cd 7f 05     call $057F
16cd: dd 21 91 74  ld   ix,$7491
16d1: cd 72 05     call $0572
16d4: cd 85 07     call $0785
16d7: c3 fa 1a     jp   $1AFA
16da: cd 91 69     call $6991
16dd: 21 00 7b     ld   hl,$7B00
16e0: 11 01 7b     ld   de,$7B01
16e3: 01 3b 00     ld   bc,$003B
16e6: 36 00        ld   (hl),$00
16e8: ed b0        ldir
16ea: cd 6c 16     call $166C
16ed: 32 2b 70     ld   ($702B),a
16f0: cd 73 0f     call $0F73
16f3: cd 99 68     call $6899
16f6: f7           rst  $30
16f7: c9           ret
16f8: f4 00 04     call p,$0400
16fb: 58           ld   e,b
16fc: 59           ld   e,c
16fd: 5a           ld   e,d
16fe: 5b           ld   e,e
16ff: 80           add  a,b
1700: f4 00 04     call p,$0400
1703: 58           ld   e,b
1704: 59           ld   e,c
1705: 5a           ld   e,d
1706: 5c           ld   e,h
1707: 80           add  a,b
1708: 03           inc  bc
1709: 33           inc  sp
170a: 0c           inc  c
170b: 00           nop
170c: 50           ld   d,b
170d: 00           nop
170e: 40           ld   b,b
170f: 20 2d        jr   nz,$173E
1711: 3c           inc  a
1712: 2d           dec  l
1713: 5c           ld   e,h
1714: 2d           dec  l
1715: 7c           ld   a,h
1716: 2d           dec  l
1717: 7c           ld   a,h
1718: 2d           dec  l
1719: 3a 00 7b     ld   a,($7B00)
171c: 3d           dec  a
171d: 20 06        jr   nz,$1725
171f: cd 56 18     call $1856
1722: c3 61 17     jp   $1761
1725: 3d           dec  a
1726: 20 06        jr   nz,$172E
1728: cd 49 18     call $1849
172b: c3 61 17     jp   $1761
172e: 3d           dec  a
172f: 20 06        jr   nz,$1737
1731: cd a7 18     call $18A7
1734: c3 61 17     jp   $1761
1737: 3d           dec  a
1738: 20 06        jr   nz,$1740
173a: cd b4 18     call $18B4
173d: c3 61 17     jp   $1761
1740: 3d           dec  a
1741: 20 06        jr   nz,$1749
1743: cd 1d 19     call $191D
1746: c3 61 17     jp   $1761
1749: 3d           dec  a
174a: 20 06        jr   nz,$1752
174c: cd 10 19     call $1910
174f: c3 61 17     jp   $1761
1752: 3d           dec  a
1753: 20 06        jr   nz,$175B
1755: cd 6e 19     call $196E
1758: c3 61 17     jp   $1761
175b: 3d           dec  a
175c: 20 18        jr   nz,$1776
175e: cd 7b 19     call $197B
1761: 11 00 7b     ld   de,$7B00
1764: 21 05 7b     ld   hl,$7B05
1767: 01 37 00     ld   bc,$0037
176a: ed b0        ldir
176c: af           xor  a
176d: 12           ld   (de),a
176e: 13           inc  de
176f: 12           ld   (de),a
1770: 13           inc  de
1771: 12           ld   (de),a
1772: 13           inc  de
1773: 12           ld   (de),a
1774: 13           inc  de
1775: 12           ld   (de),a
1776: cd 9b 0f     call $0F9B
1779: f7           rst  $30
177a: c9           ret
177b: 2a 01 7b     ld   hl,($7B01)
177e: 09           add  hl,bc
177f: 7c           ld   a,h
1780: cb 15        rl   l
1782: 17           rla
1783: cb 15        rl   l
1785: 17           rla
1786: cb 15        rl   l
1788: 17           rla
1789: ed 5b cc 71  ld   de,($71CC)
178d: cd 5e 08     call $085E
1790: eb           ex   de,hl
1791: 2a 03 7b     ld   hl,($7B03)
1794: 01 00 01     ld   bc,$0100
1797: 09           add  hl,bc
1798: 7d           ld   a,l
1799: e6 e0        and  $E0
179b: cb 1c        rr   h
179d: 1f           rra
179e: cb 1c        rr   h
17a0: 1f           rra
17a1: cb 1c        rr   h
17a3: 1f           rra
17a4: cb 1c        rr   h
17a6: 1f           rra
17a7: 6f           ld   l,a
17a8: 19           add  hl,de
17a9: eb           ex   de,hl
17aa: 2a 96 71     ld   hl,($7196)
17ad: 7e           ld   a,(hl)
17ae: 23           inc  hl
17af: 66           ld   h,(hl)
17b0: 6f           ld   l,a
17b1: 19           add  hl,de
17b2: 22 90 71     ld   ($7190),hl
17b5: 5e           ld   e,(hl)
17b6: 23           inc  hl
17b7: 56           ld   d,(hl)
17b8: 3a 01 7b     ld   a,($7B01)
17bb: e6 18        and  $18
17bd: 32 8e 71     ld   ($718E),a
17c0: 4f           ld   c,a
17c1: 3a 03 7b     ld   a,($7B03)
17c4: 0f           rrca
17c5: 0f           rrca
17c6: 47           ld   b,a
17c7: 0f           rrca
17c8: e6 03        and  $03
17ca: 3c           inc  a
17cb: 32 8d 71     ld   ($718D),a
17ce: 78           ld   a,b
17cf: 2f           cpl
17d0: e6 06        and  $06
17d2: 81           add  a,c
17d3: 6f           ld   l,a
17d4: 26 00        ld   h,$00
17d6: 19           add  hl,de
17d7: 3e 25        ld   a,$25
17d9: 32 8c 71     ld   ($718C),a
17dc: c9           ret
17dd: c5           push bc
17de: 2a 01 7b     ld   hl,($7B01)
17e1: 01 e0 ff     ld   bc,$FFE0
17e4: 09           add  hl,bc
17e5: 7c           ld   a,h
17e6: cb 15        rl   l
17e8: 17           rla
17e9: cb 15        rl   l
17eb: 17           rla
17ec: cb 15        rl   l
17ee: 17           rla
17ef: f5           push af
17f0: ed 5b cc 71  ld   de,($71CC)
17f4: cd 5e 08     call $085E
17f7: f1           pop  af
17f8: d2 fd 17     jp   nc,$17FD
17fb: 26 ff        ld   h,$FF
17fd: eb           ex   de,hl
17fe: 2a 03 7b     ld   hl,($7B03)
1801: c1           pop  bc
1802: 09           add  hl,bc
1803: 7d           ld   a,l
1804: e6 e0        and  $E0
1806: cb 1c        rr   h
1808: 1f           rra
1809: cb 1c        rr   h
180b: 1f           rra
180c: cb 1c        rr   h
180e: 1f           rra
180f: cb 1c        rr   h
1811: 1f           rra
1812: 6f           ld   l,a
1813: 19           add  hl,de
1814: eb           ex   de,hl
1815: 2a 96 71     ld   hl,($7196)
1818: 7e           ld   a,(hl)
1819: 23           inc  hl
181a: 66           ld   h,(hl)
181b: 6f           ld   l,a
181c: 19           add  hl,de
181d: 22 90 71     ld   ($7190),hl
1820: 5e           ld   e,(hl)
1821: 23           inc  hl
1822: 56           ld   d,(hl)
1823: 3a 01 7b     ld   a,($7B01)
1826: e6 18        and  $18
1828: 4f           ld   c,a
1829: 0f           rrca
182a: 0f           rrca
182b: 0f           rrca
182c: 2f           cpl
182d: e6 03        and  $03
182f: 3c           inc  a
1830: 32 8d 71     ld   ($718D),a
1833: 3a 03 7b     ld   a,($7B03)
1836: 0f           rrca
1837: 0f           rrca
1838: 2f           cpl
1839: e6 06        and  $06
183b: 32 8e 71     ld   ($718E),a
183e: 81           add  a,c
183f: 6f           ld   l,a
1840: 26 00        ld   h,$00
1842: 19           add  hl,de
1843: 3e 31        ld   a,$31
1845: 32 8c 71     ld   ($718C),a
1848: c9           ret
1849: 21 f0 80     ld   hl,$80F0
184c: cd c1 1a     call $1AC1
184f: d9           exx
1850: 01 e0 ff     ld   bc,$FFE0
1853: c3 60 18     jp   $1860
1856: 21 b0 80     ld   hl,$80B0
1859: cd c1 1a     call $1AC1
185c: d9           exx
185d: 01 60 01     ld   bc,$0160
1860: 21 00 84     ld   hl,$8400
1863: 22 96 71     ld   ($7196),hl
1866: cd 7b 17     call $177B
1869: 0e 35        ld   c,$35
186b: eb           ex   de,hl
186c: d9           exx
186d: e5           push hl
186e: 25           dec  h
186f: d9           exx
1870: e1           pop  hl
1871: af           xor  a
1872: cb 3c        srl  h
1874: 1f           rra
1875: cb 3c        srl  h
1877: 1f           rra
1878: b5           or   l
1879: ed 61        out  (c),h
187b: 0d           dec  c
187c: ed 79        out  (c),a
187e: 0c           inc  c
187f: 1a           ld   a,(de)
1880: 6f           ld   l,a
1881: 13           inc  de
1882: 1a           ld   a,(de)
1883: d3 65        out  ($65),a
1885: 7d           ld   a,l
1886: d3 64        out  ($64),a
1888: 21 8c 71     ld   hl,$718C
188b: 35           dec  (hl)
188c: c8           ret  z
188d: 13           inc  de
188e: 2c           inc  l
188f: 35           dec  (hl)
1890: c2 6c 18     jp   nz,$186C
1893: 36 04        ld   (hl),$04
1895: 2a 90 71     ld   hl,($7190)
1898: 2b           dec  hl
1899: 2b           dec  hl
189a: 22 90 71     ld   ($7190),hl
189d: 5e           ld   e,(hl)
189e: 23           inc  hl
189f: 56           ld   d,(hl)
18a0: 2a 8e 71     ld   hl,($718E)
18a3: 19           add  hl,de
18a4: c3 6b 18     jp   $186B
18a7: 21 f0 f0     ld   hl,$F0F0
18aa: cd c1 1a     call $1AC1
18ad: d9           exx
18ae: 01 e0 ff     ld   bc,$FFE0
18b1: c3 be 18     jp   $18BE
18b4: 21 f0 80     ld   hl,$80F0
18b7: cd c1 1a     call $1AC1
18ba: d9           exx
18bb: 01 00 01     ld   bc,$0100
18be: 21 00 84     ld   hl,$8400
18c1: 22 96 71     ld   ($7196),hl
18c4: cd dd 17     call $17DD
18c7: 0e 35        ld   c,$35
18c9: eb           ex   de,hl
18ca: d9           exx
18cb: e5           push hl
18cc: 2c           inc  l
18cd: d9           exx
18ce: e1           pop  hl
18cf: 7d           ld   a,l
18d0: e6 3f        and  $3F
18d2: 6f           ld   l,a
18d3: af           xor  a
18d4: cb 3c        srl  h
18d6: 1f           rra
18d7: cb 3c        srl  h
18d9: 1f           rra
18da: b5           or   l
18db: ed 61        out  (c),h
18dd: 0d           dec  c
18de: ed 79        out  (c),a
18e0: 0c           inc  c
18e1: 1a           ld   a,(de)
18e2: 6f           ld   l,a
18e3: 13           inc  de
18e4: 1a           ld   a,(de)
18e5: d3 65        out  ($65),a
18e7: 7d           ld   a,l
18e8: d3 64        out  ($64),a
18ea: 21 07 00     ld   hl,$0007
18ed: 19           add  hl,de
18ee: eb           ex   de,hl
18ef: 21 8c 71     ld   hl,$718C
18f2: 35           dec  (hl)
18f3: c8           ret  z
18f4: 2c           inc  l
18f5: 35           dec  (hl)
18f6: c2 ca 18     jp   nz,$18CA
18f9: 36 04        ld   (hl),$04
18fb: 2a 90 71     ld   hl,($7190)
18fe: ed 5b cc 71  ld   de,($71CC)
1902: 19           add  hl,de
1903: 22 90 71     ld   ($7190),hl
1906: 5e           ld   e,(hl)
1907: 23           inc  hl
1908: 56           ld   d,(hl)
1909: 2a 8e 71     ld   hl,($718E)
190c: 19           add  hl,de
190d: c3 c9 18     jp   $18C9
1910: 21 f0 80     ld   hl,$80F0
1913: cd c1 1a     call $1AC1
1916: d9           exx
1917: 01 e0 ff     ld   bc,$FFE0
191a: c3 27 19     jp   $1927
191d: 21 b0 80     ld   hl,$80B0
1920: cd c1 1a     call $1AC1
1923: d9           exx
1924: 01 60 01     ld   bc,$0160
1927: 21 02 84     ld   hl,$8402
192a: 22 96 71     ld   ($7196),hl
192d: cd 7b 17     call $177B
1930: 0e 25        ld   c,$25
1932: eb           ex   de,hl
1933: d9           exx
1934: e5           push hl
1935: 25           dec  h
1936: d9           exx
1937: e1           pop  hl
1938: af           xor  a
1939: cb 3c        srl  h
193b: 1f           rra
193c: cb 3c        srl  h
193e: 1f           rra
193f: b5           or   l
1940: ed 61        out  (c),h
1942: 0d           dec  c
1943: ed 79        out  (c),a
1945: 0c           inc  c
1946: 1a           ld   a,(de)
1947: 6f           ld   l,a
1948: 13           inc  de
1949: 1a           ld   a,(de)
194a: d3 63        out  ($63),a
194c: 7d           ld   a,l
194d: d3 62        out  ($62),a
194f: 21 8c 71     ld   hl,$718C
1952: 35           dec  (hl)
1953: c8           ret  z
1954: 13           inc  de
1955: 2c           inc  l
1956: 35           dec  (hl)
1957: c2 33 19     jp   nz,$1933
195a: 36 04        ld   (hl),$04
195c: 2a 90 71     ld   hl,($7190)
195f: 2b           dec  hl
1960: 2b           dec  hl
1961: 22 90 71     ld   ($7190),hl
1964: 5e           ld   e,(hl)
1965: 23           inc  hl
1966: 56           ld   d,(hl)
1967: 2a 8e 71     ld   hl,($718E)
196a: 19           add  hl,de
196b: c3 32 19     jp   $1932
196e: 21 f0 f0     ld   hl,$F0F0
1971: cd c1 1a     call $1AC1
1974: d9           exx
1975: 01 e0 ff     ld   bc,$FFE0
1978: c3 85 19     jp   $1985
197b: 21 f0 80     ld   hl,$80F0
197e: cd c1 1a     call $1AC1
1981: d9           exx
1982: 01 00 01     ld   bc,$0100
1985: 21 02 84     ld   hl,$8402
1988: 22 96 71     ld   ($7196),hl
198b: cd dd 17     call $17DD
198e: 0e 25        ld   c,$25
1990: eb           ex   de,hl
1991: d9           exx
1992: e5           push hl
1993: 2c           inc  l
1994: d9           exx
1995: e1           pop  hl
1996: 7d           ld   a,l
1997: e6 3f        and  $3F
1999: 6f           ld   l,a
199a: af           xor  a
199b: cb 3c        srl  h
199d: 1f           rra
199e: cb 3c        srl  h
19a0: 1f           rra
19a1: b5           or   l
19a2: ed 61        out  (c),h
19a4: 0d           dec  c
19a5: ed 79        out  (c),a
19a7: 0c           inc  c
19a8: 1a           ld   a,(de)
19a9: 6f           ld   l,a
19aa: 13           inc  de
19ab: 1a           ld   a,(de)
19ac: d3 63        out  ($63),a
19ae: 7d           ld   a,l
19af: d3 62        out  ($62),a
19b1: 21 07 00     ld   hl,$0007
19b4: 19           add  hl,de
19b5: eb           ex   de,hl
19b6: 21 8c 71     ld   hl,$718C
19b9: 35           dec  (hl)
19ba: c8           ret  z
19bb: 2c           inc  l
19bc: 35           dec  (hl)
19bd: c2 91 19     jp   nz,$1991
19c0: 36 04        ld   (hl),$04
19c2: 2a 90 71     ld   hl,($7190)
19c5: ed 5b cc 71  ld   de,($71CC)
19c9: 19           add  hl,de
19ca: 22 90 71     ld   ($7190),hl
19cd: 5e           ld   e,(hl)
19ce: 23           inc  hl
19cf: 56           ld   d,(hl)
19d0: 2a 8e 71     ld   hl,($718E)
19d3: 19           add  hl,de
19d4: c3 90 19     jp   $1990
19d7: 01 00 00     ld   bc,$0000
19da: 3a 8b 71     ld   a,($718B)
19dd: b7           or   a
19de: 28 26        jr   z,$1A06
19e0: 6f           ld   l,a
19e1: 60           ld   h,b
19e2: f2 e6 19     jp   p,$19E6
19e5: 25           dec  h
19e6: ed 5b c2 71  ld   de,($71C2)
19ea: 19           add  hl,de
19eb: 22 c2 71     ld   ($71C2),hl
19ee: fa fd 19     jp   m,$19FD
19f1: cd e2 1a     call $1AE2
19f4: 38 10        jr   c,$1A06
19f6: 79           ld   a,c
19f7: f6 88        or   $88
19f9: 4f           ld   c,a
19fa: c3 06 1a     jp   $1A06
19fd: cd eb 1a     call $1AEB
1a00: 38 04        jr   c,$1A06
1a02: 79           ld   a,c
1a03: f6 44        or   $44
1a05: 4f           ld   c,a
1a06: 3a 8a 71     ld   a,($718A)
1a09: b7           or   a
1a0a: 28 71        jr   z,$1A7D
1a0c: 6f           ld   l,a
1a0d: 60           ld   h,b
1a0e: f2 12 1a     jp   p,$1A12
1a11: 25           dec  h
1a12: ed 5b c0 71  ld   de,($71C0)
1a16: 19           add  hl,de
1a17: 22 c0 71     ld   ($71C0),hl
1a1a: fa 27 1a     jp   m,$1A27
1a1d: cd e2 1a     call $1AE2
1a20: 38 0c        jr   c,$1A2E
1a22: cb c1        set  0,c
1a24: c3 2e 1a     jp   $1A2E
1a27: cd eb 1a     call $1AEB
1a2a: 38 02        jr   c,$1A2E
1a2c: cb c9        set  1,c
1a2e: 2a c0 71     ld   hl,($71C0)
1a31: ed 5b 92 71  ld   de,($7192)
1a35: b7           or   a
1a36: ed 52        sbc  hl,de
1a38: 30 08        jr   nc,$1A42
1a3a: 04           inc  b
1a3b: 7d           ld   a,l
1a3c: 2f           cpl
1a3d: 6f           ld   l,a
1a3e: 7c           ld   a,h
1a3f: 2f           cpl
1a40: 67           ld   h,a
1a41: 23           inc  hl
1a42: 3a ca 71     ld   a,($71CA)
1a45: c5           push bc
1a46: 4f           ld   c,a
1a47: cd 71 08     call $0871
1a4a: c1           pop  bc
1a4b: 05           dec  b
1a4c: 20 07        jr   nz,$1A55
1a4e: 7d           ld   a,l
1a4f: 2f           cpl
1a50: 6f           ld   l,a
1a51: 7c           ld   a,h
1a52: 2f           cpl
1a53: 67           ld   h,a
1a54: 23           inc  hl
1a55: ed 5b 94 71  ld   de,($7194)
1a59: 19           add  hl,de
1a5a: ed 5b c8 71  ld   de,($71C8)
1a5e: 22 c8 71     ld   ($71C8),hl
1a61: b7           or   a
1a62: ed 52        sbc  hl,de
1a64: 28 17        jr   z,$1A7D
1a66: 2a c8 71     ld   hl,($71C8)
1a69: fa 76 1a     jp   m,$1A76
1a6c: cd e2 1a     call $1AE2
1a6f: 38 0c        jr   c,$1A7D
1a71: cb e1        set  4,c
1a73: c3 7d 1a     jp   $1A7D
1a76: cd eb 1a     call $1AEB
1a79: 38 02        jr   c,$1A7D
1a7b: cb e9        set  5,c
1a7d: 1e 00        ld   e,$00
1a7f: 21 00 7b     ld   hl,$7B00
1a82: 06 04        ld   b,$04
1a84: 1c           inc  e
1a85: cb 09        rrc  c
1a87: c5           push bc
1a88: ed 4b c0 71  ld   bc,($71C0)
1a8c: dc a3 1a     call c,$1AA3
1a8f: c1           pop  bc
1a90: 10 f2        djnz $1A84
1a92: 06 04        ld   b,$04
1a94: 1c           inc  e
1a95: cb 09        rrc  c
1a97: c5           push bc
1a98: ed 4b c8 71  ld   bc,($71C8)
1a9c: dc a3 1a     call c,$1AA3
1a9f: c1           pop  bc
1aa0: 10 f2        djnz $1A94
1aa2: c9           ret
1aa3: 3e 3c        ld   a,$3C
1aa5: bd           cp   l
1aa6: c8           ret  z
1aa7: 7e           ld   a,(hl)
1aa8: b7           or   a
1aa9: 28 07        jr   z,$1AB2
1aab: 23           inc  hl
1aac: 23           inc  hl
1aad: 23           inc  hl
1aae: 23           inc  hl
1aaf: 23           inc  hl
1ab0: 18 f1        jr   $1AA3
1ab2: 73           ld   (hl),e
1ab3: 23           inc  hl
1ab4: 71           ld   (hl),c
1ab5: 23           inc  hl
1ab6: 70           ld   (hl),b
1ab7: ed 4b c2 71  ld   bc,($71C2)
1abb: 23           inc  hl
1abc: 71           ld   (hl),c
1abd: 23           inc  hl
1abe: 70           ld   (hl),b
1abf: 23           inc  hl
1ac0: c9           ret
1ac1: 3a 02 7b     ld   a,($7B02)
1ac4: 4f           ld   c,a
1ac5: 3a 01 7b     ld   a,($7B01)
1ac8: cb 39        srl  c
1aca: 1f           rra
1acb: 85           add  a,l
1acc: 1f           rra
1acd: 1f           rra
1ace: e6 3f        and  $3F
1ad0: 6f           ld   l,a
1ad1: 3a 04 7b     ld   a,($7B04)
1ad4: 4f           ld   c,a
1ad5: 3a 03 7b     ld   a,($7B03)
1ad8: cb 39        srl  c
1ada: 1f           rra
1adb: 84           add  a,h
1adc: 1f           rra
1add: 1f           rra
1ade: e6 3f        and  $3F
1ae0: 67           ld   h,a
1ae1: c9           ret
1ae2: 7d           ld   a,l
1ae3: e6 07        and  $07
1ae5: 6f           ld   l,a
1ae6: 7b           ld   a,e
1ae7: e6 07        and  $07
1ae9: bd           cp   l
1aea: c9           ret
1aeb: 7d           ld   a,l
1aec: e6 07        and  $07
1aee: 6f           ld   l,a
1aef: af           xor  a
1af0: bd           cp   l
1af1: 3f           ccf
1af2: d8           ret  c
1af3: 7b           ld   a,e
1af4: e6 07        and  $07
1af6: 5f           ld   e,a
1af7: 7d           ld   a,l
1af8: bb           cp   e
1af9: c9           ret
1afa: 3e 07        ld   a,$07
1afc: cd 02 08     call $0802
1aff: 3e 08        ld   a,$08
1b01: cd 02 08     call $0802
1b04: 21 18 71     ld   hl,$7118
1b07: 11 11 01     ld   de,$0111
1b0a: cd 70 13     call $1370
1b0d: 3e 01        ld   a,$01
1b0f: cd 02 08     call $0802
1b12: 3e 03        ld   a,$03
1b14: cd 02 08     call $0802
1b17: 3a af 71     ld   a,($71AF)
1b1a: e6 40        and  $40
1b1c: 21 b4 71     ld   hl,$71B4
1b1f: 11 03 01     ld   de,$0103
1b22: 28 03        jr   z,$1B27
1b24: 21 32 72     ld   hl,$7232
1b27: cd 70 13     call $1370
1b2a: 3a af 71     ld   a,($71AF)
1b2d: 07           rlca
1b2e: d0           ret  nc
1b2f: 3e 04        ld   a,$04
1b31: cd 02 08     call $0802
1b34: 3e 06        ld   a,$06
1b36: cd 02 08     call $0802
1b39: 3a af 71     ld   a,($71AF)
1b3c: e6 40        and  $40
1b3e: 21 32 72     ld   hl,$7232
1b41: 11 1f 01     ld   de,$011F
1b44: 28 03        jr   z,$1B49
1b46: 21 b4 71     ld   hl,$71B4
1b49: c3 70 13     jp   $1370
1b4c: 3a b1 71     ld   a,($71B1)
1b4f: 5f           ld   e,a
1b50: 16 00        ld   d,$00
1b52: 21 cd 23     ld   hl,$23CD
1b55: 19           add  hl,de
1b56: 66           ld   h,(hl)
1b57: 6a           ld   l,d
1b58: 22 bc 72     ld   ($72BC),hl
1b5b: 2a c6 71     ld   hl,($71C6)
1b5e: 22 e5 72     ld   ($72E5),hl
1b61: 21 b9 71     ld   hl,$71B9
1b64: 35           dec  (hl)
1b65: cd 16 0c     call $0C16
1b68: 3e cf        ld   a,$CF
1b6a: 32 e3 72     ld   ($72E3),a
1b6d: af           xor  a
1b6e: 32 d8 72     ld   ($72D8),a
1b71: 32 d9 72     ld   ($72D9),a
1b74: 32 c9 72     ld   ($72C9),a
1b77: 3a b7 72     ld   a,($72B7)
1b7a: 32 cc 72     ld   ($72CC),a
1b7d: 3e 81        ld   a,$81
1b7f: 32 d1 72     ld   ($72D1),a
1b82: 3e 01        ld   a,$01
1b84: 32 ae 72     ld   ($72AE),a
1b87: dd 36 0b 05  ld   (ix+$0b),$05
1b8b: dd 36 0c 05  ld   (ix+$0c),$05
1b8f: dd 36 0d 06  ld   (ix+$0d),$06
1b93: dd 36 0e 08  ld   (ix+$0e),$08
1b97: 3a b1 71     ld   a,($71B1)
1b9a: 5f           ld   e,a
1b9b: 16 00        ld   d,$00
1b9d: 21 c8 23     ld   hl,$23C8
1ba0: 19           add  hl,de
1ba1: 7e           ld   a,(hl)
1ba2: c3 27 0b     jp   $0B27
1ba5: 36 21        ld   (hl),$21
1ba7: 3a 2b 70     ld   a,($702B)
1baa: b7           or   a
1bab: c2 66 1c     jp   nz,$1C66
1bae: dd 36 11 28  ld   (ix+$11),$28
1bb2: 3a da 72     ld   a,($72DA)
1bb5: b7           or   a
1bb6: ca 18 1c     jp   z,$1C18
1bb9: 87           add  a,a
1bba: e6 04        and  $04
1bbc: c6 f4        add  a,$F4
1bbe: 4f           ld   c,a
1bbf: 06 04        ld   b,$04
1bc1: 1e 06        ld   e,$06
1bc3: 3a b7 72     ld   a,($72B7)
1bc6: 57           ld   d,a
1bc7: 21 b0 00     ld   hl,$00B0
1bca: d9           exx
1bcb: ed 5b cf 72  ld   de,($72CF)
1bcf: 3a da 72     ld   a,($72DA)
1bd2: 87           add  a,a
1bd3: dd 86 05     add  a,(ix+$05)
1bd6: 47           ld   b,a
1bd7: 0e 00        ld   c,$00
1bd9: cd e8 03     call $03E8
1bdc: 3a da 72     ld   a,($72DA)
1bdf: 87           add  a,a
1be0: e6 04        and  $04
1be2: c6 f4        add  a,$F4
1be4: 4f           ld   c,a
1be5: 06 04        ld   b,$04
1be7: 1e 06        ld   e,$06
1be9: 3a b7 72     ld   a,($72B7)
1bec: cb c7        set  0,a
1bee: 57           ld   d,a
1bef: 21 b2 00     ld   hl,$00B2
1bf2: d9           exx
1bf3: ed 5b cf 72  ld   de,($72CF)
1bf7: 3a da 72     ld   a,($72DA)
1bfa: 87           add  a,a
1bfb: ed 44        neg
1bfd: dd 86 05     add  a,(ix+$05)
1c00: 47           ld   b,a
1c01: 0e 00        ld   c,$00
1c03: cd e8 03     call $03E8
1c06: dd 35 11     dec  (ix+$11)
1c09: c0           ret  nz
1c0a: 3a 02 70     ld   a,($7002)
1c0d: b7           or   a
1c0e: 20 fa        jr   nz,$1C0A
1c10: 21 64 01     ld   hl,$0164
1c13: 06 04        ld   b,$04
1c15: cd 83 05     call $0583
1c18: 3a d9 72     ld   a,($72D9)
1c1b: dd 34 10     inc  (ix+$10)
1c1e: fe 10        cp   $10
1c20: 28 1c        jr   z,$1C3E
1c22: e6 0c        and  $0C
1c24: c6 e4        add  a,$E4
1c26: 4f           ld   c,a
1c27: 06 05        ld   b,$05
1c29: 1e 06        ld   e,$06
1c2b: 3a b7 72     ld   a,($72B7)
1c2e: 57           ld   d,a
1c2f: 21 b0 00     ld   hl,$00B0
1c32: d9           exx
1c33: ed 5b cf 72  ld   de,($72CF)
1c37: ed 4b cd 72  ld   bc,($72CD)
1c3b: c3 e8 03     jp   $03E8
1c3e: cd 4c 1b     call $1B4C
1c41: 2a cd 72     ld   hl,($72CD)
1c44: 22 0d 75     ld   ($750D),hl
1c47: 22 21 75     ld   ($7521),hl
1c4a: 2a cf 72     ld   hl,($72CF)
1c4d: 22 0f 75     ld   ($750F),hl
1c50: 22 23 75     ld   ($7523),hl
1c53: 21 bc 71     ld   hl,$71BC
1c56: cb 56        bit  2,(hl)
1c58: c8           ret  z
1c59: 3e 80        ld   a,$80
1c5b: 32 11 75     ld   ($7511),a
1c5e: 23           inc  hl
1c5f: cb 56        bit  2,(hl)
1c61: c8           ret  z
1c62: 32 25 75     ld   ($7525),a
1c65: c9           ret
1c66: dd 36 03 08  ld   (ix+$03),$08
1c6a: dd 36 05 1f  ld   (ix+$05),$1F
1c6e: dd 36 07 3c  ld   (ix+$07),$3C
1c72: dd 36 1a cf  ld   (ix+$1a),$CF
1c76: dd cb 08 c6  set  0,(ix+$08)
1c7a: 3e 11        ld   a,$11
1c7c: 32 ae 72     ld   ($72AE),a
1c7f: 21 60 00     ld   hl,$0060
1c82: 22 bc 72     ld   ($72BC),hl
1c85: 3e ff        ld   a,$FF
1c87: 32 ea 78     ld   ($78EA),a
1c8a: c9           ret
1c8b: dd 21 c9 72  ld   ix,$72C9
1c8f: 3a dd 71     ld   a,($71DD)
1c92: cb 47        bit  0,a
1c94: ca 8d 58     jp   z,$588D
1c97: af           xor  a
1c98: 32 ad 72     ld   ($72AD),a
1c9b: dd cb 0f 66  bit  4,(ix+$0f)
1c9f: cc 90 06     call z,$0690
1ca2: dd 34 1f     inc  (ix+$1f)
1ca5: dd 36 0d 06  ld   (ix+$0d),$06
1ca9: 21 ae 72     ld   hl,$72AE
1cac: 7e           ld   a,(hl)
1cad: 0f           rrca
1cae: d2 a5 1b     jp   nc,$1BA5
1cb1: 0f           rrca
1cb2: da f1 1f     jp   c,$1FF1
1cb5: 0f           rrca
1cb6: da 8d 22     jp   c,$228D
1cb9: 0f           rrca
1cba: da 7a 20     jp   c,$207A
1cbd: 0f           rrca
1cbe: da 42 23     jp   c,$2342
1cc1: 0f           rrca
1cc2: da b2 1b     jp   c,$1BB2
1cc5: 0f           rrca
1cc6: da 0d 59     jp   c,$590D
1cc9: 0f           rrca
1cca: da cc 22     jp   c,$22CC
1ccd: 3a e0 72     ld   a,($72E0)
1cd0: 2f           cpl
1cd1: f6 4f        or   $4F
1cd3: 21 ad 72     ld   hl,$72AD
1cd6: 46           ld   b,(hl)
1cd7: a0           and  b
1cd8: 77           ld   (hl),a
1cd9: dd 70 17     ld   (ix+$17),b
1cdc: db 58        in   a,($58)
1cde: 87           add  a,a
1cdf: 87           add  a,a
1ce0: 47           ld   b,a
1ce1: db 52        in   a,($52)
1ce3: b7           or   a
1ce4: da fa 22     jp   c,$22FA
1ce7: a0           and  b
1ce8: b7           or   a
1ce9: da fa 22     jp   c,$22FA
1cec: dd 7e 13     ld   a,(ix+$13)
1cef: b7           or   a
1cf0: cc f9 21     call z,$21F9
1cf3: da a6 1f     jp   c,$1FA6
1cf6: dd 35 13     dec  (ix+$13)
1cf9: dd cb 0f 7e  bit  7,(ix+$0f)
1cfd: 20 1c        jr   nz,$1D1B
1cff: dd cb 08 76  bit  6,(ix+$08)
1d03: c2 b5 1f     jp   nz,$1FB5
1d06: dd cb 08 6e  bit  5,(ix+$08)
1d0a: 28 0f        jr   z,$1D1B
1d0c: dd 5e 09     ld   e,(ix+$09)
1d0f: 16 00        ld   d,$00
1d11: 21 4c 26     ld   hl,$264C
1d14: 19           add  hl,de
1d15: 19           add  hl,de
1d16: 5e           ld   e,(hl)
1d17: 23           inc  hl
1d18: 56           ld   d,(hl)
1d19: eb           ex   de,hl
1d1a: e9           jp   (hl)
1d1b: af           xor  a
1d1c: 32 2b 70     ld   ($702B),a
1d1f: 3a d1 72     ld   a,($72D1)
1d22: e6 01        and  $01
1d24: 57           ld   d,a
1d25: dd a6 1e     and  (ix+$1e)
1d28: 3e 0e        ld   a,$0E
1d2a: c4 27 0b     call nz,$0B27
1d2d: 7a           ld   a,d
1d2e: 2f           cpl
1d2f: 32 e7 72     ld   ($72E7),a
1d32: 3a ad 72     ld   a,($72AD)
1d35: cb 67        bit  4,a
1d37: c4 9d 20     call nz,$209D
1d3a: dd 6e 0a     ld   l,(ix+$0a)
1d3d: 26 00        ld   h,$00
1d3f: 29           add  hl,hl
1d40: 29           add  hl,hl
1d41: 11 46 1d     ld   de,$1D46
1d44: 19           add  hl,de
1d45: e9           jp   (hl)
1d46: c3 56 1d     jp   $1D56
1d49: 00           nop
1d4a: c3 c7 1e     jp   $1EC7
1d4d: 00           nop
1d4e: c3 27 1e     jp   $1E27
1d51: 00           nop
1d52: c3 71 1e     jp   $1E71
1d55: 00           nop
1d56: 21 ad 72     ld   hl,$72AD
1d59: dd cb 08 46  bit  0,(ix+$08)
1d5d: ca 15 1e     jp   z,$1E15
1d60: 7e           ld   a,(hl)
1d61: dd cb 0f 7e  bit  7,(ix+$0f)
1d65: 20 05        jr   nz,$1D6C
1d67: cb 6f        bit  5,a
1d69: c2 87 1e     jp   nz,$1E87
1d6c: cb 4f        bit  1,a
1d6e: 20 05        jr   nz,$1D75
1d70: e6 0c        and  $0C
1d72: c2 98 1d     jp   nz,$1D98
1d75: af           xor  a
1d76: 32 c9 72     ld   ($72C9),a
1d79: 32 d3 72     ld   ($72D3),a
1d7c: 21 2b 70     ld   hl,$702B
1d7f: 77           ld   (hl),a
1d80: 23           inc  hl
1d81: 77           ld   (hl),a
1d82: 32 d9 72     ld   ($72D9),a
1d85: 3a ad 72     ld   a,($72AD)
1d88: cb 4f        bit  1,a
1d8a: ca b8 20     jp   z,$20B8
1d8d: dd 36 00 14  ld   (ix+$00),$14
1d91: dd 36 0d 00  ld   (ix+$0d),$00
1d95: c3 b8 20     jp   $20B8
1d98: 3e 08        ld   a,$08
1d9a: dd be 00     cp   (ix+$00)
1d9d: 28 2f        jr   z,$1DCE
1d9f: 32 c9 72     ld   ($72C9),a
1da2: af           xor  a
1da3: 32 d3 72     ld   ($72D3),a
1da6: 32 d9 72     ld   ($72D9),a
1da9: 32 da 72     ld   ($72DA),a
1dac: 21 2b 70     ld   hl,$702B
1daf: cb 4e        bit  1,(hl)
1db1: 20 1b        jr   nz,$1DCE
1db3: eb           ex   de,hl
1db4: 2a cf 72     ld   hl,($72CF)
1db7: 29           add  hl,hl
1db8: 3a c2 71     ld   a,($71C2)
1dbb: 94           sub  h
1dbc: e6 07        and  $07
1dbe: eb           ex   de,hl
1dbf: cb 56        bit  2,(hl)
1dc1: 28 06        jr   z,$1DC9
1dc3: cb 57        bit  2,a
1dc5: 28 02        jr   z,$1DC9
1dc7: f6 f8        or   $F8
1dc9: 21 b1 72     ld   hl,$72B1
1dcc: 86           add  a,(hl)
1dcd: 77           ld   (hl),a
1dce: dd 34 11     inc  (ix+$11)
1dd1: 21 ad 72     ld   hl,$72AD
1dd4: 3a da 72     ld   a,($72DA)
1dd7: 0f           rrca
1dd8: e6 0e        and  $0E
1dda: 32 2c 70     ld   ($702C),a
1ddd: cb 5e        bit  3,(hl)
1ddf: 20 1a        jr   nz,$1DFB
1de1: dd cb 12 c6  set  0,(ix+$12)
1de5: dd cb 08 5e  bit  3,(ix+$08)
1de9: c2 75 1d     jp   nz,$1D75
1dec: 21 b0 72     ld   hl,$72B0
1def: 35           dec  (hl)
1df0: dd cb 1f 46  bit  0,(ix+$1f)
1df4: ca b8 20     jp   z,$20B8
1df7: 35           dec  (hl)
1df8: c3 b8 20     jp   $20B8
1dfb: dd cb 12 86  res  0,(ix+$12)
1dff: dd cb 08 56  bit  2,(ix+$08)
1e03: c2 75 1d     jp   nz,$1D75
1e06: 21 b0 72     ld   hl,$72B0
1e09: 34           inc  (hl)
1e0a: dd cb 1f 46  bit  0,(ix+$1f)
1e0e: ca b8 20     jp   z,$20B8
1e11: 34           inc  (hl)
1e12: c3 b8 20     jp   $20B8
1e15: 21 df 71     ld   hl,$71DF
1e18: 3e 0f        ld   a,$0F
1e1a: be           cp   (hl)
1e1b: 77           ld   (hl),a
1e1c: c4 27 0b     call nz,$0B27
1e1f: dd 36 0a 02  ld   (ix+$0a),$02
1e23: dd 36 00 0c  ld   (ix+$00),$0C
1e27: dd cb 08 46  bit  0,(ix+$08)
1e2b: 20 25        jr   nz,$1E52
1e2d: 3a e8 72     ld   a,($72E8)
1e30: e6 02        and  $02
1e32: 32 2c 70     ld   ($702C),a
1e35: cd 69 1f     call $1F69
1e38: 3a ad 72     ld   a,($72AD)
1e3b: cb 57        bit  2,a
1e3d: 20 0c        jr   nz,$1E4B
1e3f: cb 5f        bit  3,a
1e41: ca b8 20     jp   z,$20B8
1e44: dd cb 12 86  res  0,(ix+$12)
1e48: c3 b8 20     jp   $20B8
1e4b: dd cb 12 c6  set  0,(ix+$12)
1e4f: c3 b8 20     jp   $20B8
1e52: cd 9f 23     call $239F
1e55: 3a d9 72     ld   a,($72D9)
1e58: fe 14        cp   $14
1e5a: da 75 1d     jp   c,$1D75
1e5d: dd 36 10 00  ld   (ix+$10),$00
1e61: dd 36 0a 03  ld   (ix+$0a),$03
1e65: dd 36 11 10  ld   (ix+$11),$10
1e69: dd 36 00 10  ld   (ix+$00),$10
1e6d: af           xor  a
1e6e: 32 2c 70     ld   ($702C),a
1e71: 21 ad 72     ld   hl,$72AD
1e74: cb 6e        bit  5,(hl)
1e76: c2 87 1e     jp   nz,$1E87
1e79: cb 4e        bit  1,(hl)
1e7b: c2 75 1d     jp   nz,$1D75
1e7e: dd 35 11     dec  (ix+$11)
1e81: c2 b8 20     jp   nz,$20B8
1e84: c3 75 1d     jp   $1D75
1e87: 21 bd 71     ld   hl,$71BD
1e8a: cb 6e        bit  5,(hl)
1e8c: 28 0c        jr   z,$1E9A
1e8e: cb ae        res  5,(hl)
1e90: cd 0a 0d     call $0D0A
1e93: dd 36 10 e5  ld   (ix+$10),$E5
1e97: c3 9e 1e     jp   $1E9E
1e9a: dd 36 10 ed  ld   (ix+$10),$ED
1e9e: 3a db 72     ld   a,($72DB)
1ea1: e6 01        and  $01
1ea3: 47           ld   b,a
1ea4: 3a ad 72     ld   a,($72AD)
1ea7: e6 0c        and  $0C
1ea9: 28 05        jr   z,$1EB0
1eab: 47           ld   b,a
1eac: 0f           rrca
1ead: 0f           rrca
1eae: e6 01        and  $01
1eb0: b0           or   b
1eb1: cb cf        set  1,a
1eb3: 32 db 72     ld   ($72DB),a
1eb6: dd 36 0a 01  ld   (ix+$0a),$01
1eba: dd 36 00 04  ld   (ix+$00),$04
1ebe: af           xor  a
1ebf: 32 2c 70     ld   ($702C),a
1ec2: 3e 10        ld   a,$10
1ec4: cd 27 0b     call $0B27
1ec7: 21 ad 72     ld   hl,$72AD
1eca: cb 56        bit  2,(hl)
1ecc: 28 04        jr   z,$1ED2
1ece: dd cb 12 c6  set  0,(ix+$12)
1ed2: cb 5e        bit  3,(hl)
1ed4: 28 04        jr   z,$1EDA
1ed6: dd cb 12 86  res  0,(ix+$12)
1eda: dd cb 12 4e  bit  1,(ix+$12)
1ede: 28 1c        jr   z,$1EFC
1ee0: dd cb 08 4e  bit  1,(ix+$08)
1ee4: 20 0b        jr   nz,$1EF1
1ee6: 3a d9 72     ld   a,($72D9)
1ee9: b7           or   a
1eea: 28 0c        jr   z,$1EF8
1eec: cd 8a 1f     call $1F8A
1eef: 18 1c        jr   $1F0D
1ef1: 3a d9 72     ld   a,($72D9)
1ef4: 2f           cpl
1ef5: 32 d9 72     ld   ($72D9),a
1ef8: dd cb 12 8e  res  1,(ix+$12)
1efc: dd cb 08 46  bit  0,(ix+$08)
1f00: 20 5c        jr   nz,$1F5E
1f02: 3a d9 72     ld   a,($72D9)
1f05: fe 20        cp   $20
1f07: ca 15 1e     jp   z,$1E15
1f0a: cd 69 1f     call $1F69
1f0d: 21 ad 72     ld   hl,$72AD
1f10: 3a ce 72     ld   a,($72CE)
1f13: dd cb 12 56  bit  2,(ix+$12)
1f17: 20 2a        jr   nz,$1F43
1f19: dd cb 12 5e  bit  3,(ix+$12)
1f1d: 20 09        jr   nz,$1F28
1f1f: cb 56        bit  2,(hl)
1f21: 20 20        jr   nz,$1F43
1f23: cb 5e        bit  3,(hl)
1f25: ca b8 20     jp   z,$20B8
1f28: cb 56        bit  2,(hl)
1f2a: 20 17        jr   nz,$1F43
1f2c: dd cb 08 56  bit  2,(ix+$08)
1f30: c2 b8 20     jp   nz,$20B8
1f33: fe 9c        cp   $9C
1f35: d2 b8 20     jp   nc,$20B8
1f38: dd cb 12 de  set  3,(ix+$12)
1f3c: dd cb 12 96  res  2,(ix+$12)
1f40: c3 06 1e     jp   $1E06
1f43: cb 5e        bit  3,(hl)
1f45: 20 e5        jr   nz,$1F2C
1f47: dd cb 08 5e  bit  3,(ix+$08)
1f4b: c2 b8 20     jp   nz,$20B8
1f4e: fe 04        cp   $04
1f50: da b8 20     jp   c,$20B8
1f53: dd cb 12 d6  set  2,(ix+$12)
1f57: dd cb 12 9e  res  3,(ix+$12)
1f5b: c3 ec 1d     jp   $1DEC
1f5e: 3a ad 72     ld   a,($72AD)
1f61: e6 0c        and  $0C
1f63: c2 98 1d     jp   nz,$1D98
1f66: c3 75 1d     jp   $1D75
1f69: dd 5e 10     ld   e,(ix+$10)
1f6c: 3e 12        ld   a,$12
1f6e: bb           cp   e
1f6f: 30 01        jr   nc,$1F72
1f71: 5f           ld   e,a
1f72: 16 00        ld   d,$00
1f74: 21 ad 23     ld   hl,$23AD
1f77: 19           add  hl,de
1f78: 46           ld   b,(hl)
1f79: 3a b1 72     ld   a,($72B1)
1f7c: 90           sub  b
1f7d: 32 b1 72     ld   ($72B1),a
1f80: 3a d9 72     ld   a,($72D9)
1f83: fe 20        cp   $20
1f85: c8           ret  z
1f86: dd 34 10     inc  (ix+$10)
1f89: c9           ret
1f8a: 3a d9 72     ld   a,($72D9)
1f8d: dd 34 10     inc  (ix+$10)
1f90: 2f           cpl
1f91: fe 1b        cp   $1B
1f93: 38 02        jr   c,$1F97
1f95: 3e 1a        ld   a,$1A
1f97: 5f           ld   e,a
1f98: 16 00        ld   d,$00
1f9a: 21 ad 23     ld   hl,$23AD
1f9d: 19           add  hl,de
1f9e: 3a b1 72     ld   a,($72B1)
1fa1: 86           add  a,(hl)
1fa2: 32 b1 72     ld   ($72B1),a
1fa5: c9           ret
1fa6: 21 0f 10     ld   hl,$100F
1fa9: 11 d0 1b     ld   de,$1BD0
1fac: 01 0b 03     ld   bc,$030B
1faf: cd 1d 60     call $601D
1fb2: c3 c8 1f     jp   $1FC8
1fb5: 21 ae 72     ld   hl,$72AE
1fb8: 3a bc 71     ld   a,($71BC)
1fbb: cb 47        bit  0,a
1fbd: dd 36 1b 18  ld   (ix+$1b),$18
1fc1: c2 54 20     jp   nz,$2054
1fc4: db 52        in   a,($52)
1fc6: cb 77        bit  6,a
1fc8: 21 10 00     ld   hl,$0010
1fcb: 22 c6 71     ld   ($71C6),hl
1fce: 2a cd 72     ld   hl,($72CD)
1fd1: 22 d3 71     ld   ($71D3),hl
1fd4: 2a cf 72     ld   hl,($72CF)
1fd7: 22 d5 71     ld   ($71D5),hl
1fda: 3e fe        ld   a,$FE
1fdc: cd 27 0b     call $0B27
1fdf: 3e 2a        ld   a,$2A
1fe1: cd 27 0b     call $0B27
1fe4: 3e 03        ld   a,$03
1fe6: 32 ae 72     ld   ($72AE),a
1fe9: dd 36 00 18  ld   (ix+$00),$18
1fed: dd 36 11 00  ld   (ix+$11),$00
1ff1: dd cb 08 46  bit  0,(ix+$08)
1ff5: cc 69 1f     call z,$1F69
1ff8: 3a d0 72     ld   a,($72D0)
1ffb: e6 c0        and  $C0
1ffd: fe 80        cp   $80
1fff: ca 3c 20     jp   z,$203C
2002: dd 34 11     inc  (ix+$11)
2005: dd 7e 11     ld   a,(ix+$11)
2008: fe 40        cp   $40
200a: d2 1a 20     jp   nc,$201A
200d: 3a e8 72     ld   a,($72E8)
2010: 0f           rrca
2011: 0f           rrca
2012: e6 02        and  $02
2014: 32 2c 70     ld   ($702C),a
2017: c3 b8 20     jp   $20B8
201a: fe 48        cp   $48
201c: d2 2a 20     jp   nc,$202A
201f: 0f           rrca
2020: e6 02        and  $02
2022: c6 04        add  a,$04
2024: 32 2c 70     ld   ($702C),a
2027: c3 b8 20     jp   $20B8
202a: fe 70        cp   $70
202c: ca 3c 20     jp   z,$203C
202f: e6 04        and  $04
2031: 0f           rrca
2032: 0f           rrca
2033: c6 04        add  a,$04
2035: 87           add  a,a
2036: 32 2c 70     ld   ($702C),a
2039: c3 b8 20     jp   $20B8
203c: 2a e5 72     ld   hl,($72E5)
203f: 22 c6 71     ld   ($71C6),hl
2042: 21 bc 71     ld   hl,$71BC
2045: cb 96        res  2,(hl)
2047: 23           inc  hl
2048: cb 96        res  2,(hl)
204a: 21 ad 71     ld   hl,$71AD
204d: cb f6        set  6,(hl)
204f: 3e fe        ld   a,$FE
2051: c3 27 0b     jp   $0B27
2054: 3e 0d        ld   a,$0D
2056: cd 27 0b     call $0B27
2059: 21 bc 71     ld   hl,$71BC
205c: cb 76        bit  6,(hl)
205e: cb b6        res  6,(hl)
2060: 20 02        jr   nz,$2064
2062: cb 86        res  0,(hl)
2064: cd 0a 0d     call $0D0A
2067: 21 ae 72     ld   hl,$72AE
206a: cb de        set  3,(hl)
206c: 3a c9 72     ld   a,($72C9)
206f: 32 ca 72     ld   ($72CA),a
2072: dd 36 00 2c  ld   (ix+$00),$2C
2076: af           xor  a
2077: 32 2c 70     ld   ($702C),a
207a: dd 35 1b     dec  (ix+$1b)
207d: 28 0f        jr   z,$208E
207f: 3a e4 72     ld   a,($72E4)
2082: 0f           rrca
2083: 0f           rrca
2084: 0f           rrca
2085: 9f           sbc  a,a
2086: e6 0f        and  $0F
2088: 32 cb 72     ld   ($72CB),a
208b: c3 b8 20     jp   $20B8
208e: cb 9e        res  3,(hl)
2090: dd cb 08 b6  res  6,(ix+$08)
2094: 3a ca 72     ld   a,($72CA)
2097: 32 c9 72     ld   ($72C9),a
209a: c3 b8 20     jp   $20B8
209d: dd cb 0f 7e  bit  7,(ix+$0f)
20a1: c0           ret  nz
20a2: dd cb 0f 76  bit  6,(ix+$0f)
20a6: c0           ret  nz
20a7: 3a d3 72     ld   a,($72D3)
20aa: fe 03        cp   $03
20ac: d0           ret  nc
20ad: 3e 03        ld   a,$03
20af: cd f6 05     call $05F6
20b2: d8           ret  c
20b3: 3e 08        ld   a,$08
20b5: c3 27 0b     jp   $0B27
20b8: 3a b0 72     ld   a,($72B0)
20bb: b7           or   a
20bc: ca 0d 21     jp   z,$210D
20bf: 4f           ld   c,a
20c0: 47           ld   b,a
20c1: 3a ce 72     ld   a,($72CE)
20c4: f2 d7 20     jp   p,$20D7
20c7: fe 07        cp   $07
20c9: 38 42        jr   c,$210D
20cb: d6 44        sub  $44
20cd: d2 00 21     jp   nc,$2100
20d0: 3c           inc  a
20d1: 07           rlca
20d2: e6 01        and  $01
20d4: c3 e4 20     jp   $20E4
20d7: fe 9c        cp   $9C
20d9: 30 32        jr   nc,$210D
20db: d6 5c        sub  $5C
20dd: da 00 21     jp   c,$2100
20e0: ed 44        neg
20e2: 07           rlca
20e3: 9f           sbc  a,a
20e4: 47           ld   b,a
20e5: ed 44        neg
20e7: 81           add  a,c
20e8: 32 8a 71     ld   ($718A),a
20eb: 5f           ld   e,a
20ec: 07           rlca
20ed: 9f           sbc  a,a
20ee: 57           ld   d,a
20ef: 2a c0 71     ld   hl,($71C0)
20f2: 19           add  hl,de
20f3: eb           ex   de,hl
20f4: 2a c4 71     ld   hl,($71C4)
20f7: af           xor  a
20f8: ed 52        sbc  hl,de
20fa: 30 04        jr   nc,$2100
20fc: 32 8a 71     ld   ($718A),a
20ff: 41           ld   b,c
2100: 0e 00        ld   c,$00
2102: cb 28        sra  b
2104: cb 19        rr   c
2106: 2a cd 72     ld   hl,($72CD)
2109: 09           add  hl,bc
210a: 22 cd 72     ld   ($72CD),hl
210d: 3a b1 72     ld   a,($72B1)
2110: b7           or   a
2111: ca 63 21     jp   z,$2163
2114: 4f           ld   c,a
2115: 47           ld   b,a
2116: 3a d0 72     ld   a,($72D0)
2119: f2 28 21     jp   p,$2128
211c: d6 38        sub  $38
211e: d2 56 21     jp   nc,$2156
2121: 3c           inc  a
2122: 07           rlca
2123: e6 01        and  $01
2125: c3 35 21     jp   $2135
2128: fe 78        cp   $78
212a: 30 37        jr   nc,$2163
212c: d6 50        sub  $50
212e: da 56 21     jp   c,$2156
2131: ed 44        neg
2133: 07           rlca
2134: 9f           sbc  a,a
2135: 47           ld   b,a
2136: 91           sub  c
2137: 32 8b 71     ld   ($718B),a
213a: d9           exx
213b: 5f           ld   e,a
213c: 07           rlca
213d: 9f           sbc  a,a
213e: 57           ld   d,a
213f: 01 f0 ff     ld   bc,$FFF0
2142: 2a c2 71     ld   hl,($71C2)
2145: 09           add  hl,bc
2146: 19           add  hl,de
2147: eb           ex   de,hl
2148: 2a c6 71     ld   hl,($71C6)
214b: 09           add  hl,bc
214c: af           xor  a
214d: ed 52        sbc  hl,de
214f: d9           exx
2150: 30 04        jr   nc,$2156
2152: 32 8b 71     ld   ($718B),a
2155: 41           ld   b,c
2156: 0e 00        ld   c,$00
2158: cb 28        sra  b
215a: cb 19        rr   c
215c: 2a cf 72     ld   hl,($72CF)
215f: 09           add  hl,bc
2160: 22 cf 72     ld   ($72CF),hl
2163: cd d7 19     call $19D7
2166: ef           rst  $28
2167: 21 cc 72     ld   hl,$72CC
216a: cb 1e        rr   (hl)
216c: 3a db 72     ld   a,($72DB)
216f: 0f           rrca
2170: cb 16        rl   (hl)
2172: dd 5e 00     ld   e,(ix+$00)
2175: 16 00        ld   d,$00
2177: 2a 10 84     ld   hl,($8410)
217a: 19           add  hl,de
217b: 3a e0 72     ld   a,($72E0)
217e: e6 10        and  $10
2180: 0f           rrca
2181: 0f           rrca
2182: 0f           rrca
2183: 5f           ld   e,a
2184: 19           add  hl,de
2185: 4e           ld   c,(hl)
2186: 23           inc  hl
2187: 46           ld   b,(hl)
2188: 3a 2c 70     ld   a,($702C)
218b: 0f           rrca
218c: 6f           ld   l,a
218d: 62           ld   h,d
218e: 09           add  hl,bc
218f: 7e           ld   a,(hl)
2190: 08           ex   af,af'
2191: 21 02 70     ld   hl,$7002
2194: af           xor  a
2195: be           cp   (hl)
2196: 20 fd        jr   nz,$2195
2198: 34           inc  (hl)
2199: 23           inc  hl
219a: 23           inc  hl
219b: 36 04        ld   (hl),$04
219d: 08           ex   af,af'
219e: 32 08 70     ld   ($7008),a
21a1: 3a bc 71     ld   a,($71BC)
21a4: e6 01        and  $01
21a6: f6 04        or   $04
21a8: 32 09 70     ld   ($7009),a
21ab: 2a cb 72     ld   hl,($72CB)
21ae: 22 0a 70     ld   ($700A),hl
21b1: 11 00 10     ld   de,$1000
21b4: 21 00 00     ld   hl,$0000
21b7: 3a 9d 71     ld   a,($719D)
21ba: 0f           rrca
21bb: cb 1d        rr   l
21bd: 19           add  hl,de
21be: ed 5b cd 72  ld   de,($72CD)
21c2: 19           add  hl,de
21c3: 22 0c 70     ld   ($700C),hl
21c6: 2a cf 72     ld   hl,($72CF)
21c9: 11 00 08     ld   de,$0800
21cc: 19           add  hl,de
21cd: 22 0e 70     ld   ($700E),hl
21d0: 3a 9d 71     ld   a,($719D)
21d3: e6 01        and  $01
21d5: 32 10 70     ld   ($7010),a
21d8: 21 60 01     ld   hl,$0160
21db: 22 06 70     ld   ($7006),hl
21de: 21 11 70     ld   hl,$7011
21e1: 11 12 70     ld   de,$7012
21e4: 36 00        ld   (hl),$00
21e6: cd d0 09     call $09D0
21e9: af           xor  a
21ea: d3 5a        out  ($5A),a
21ec: 3c           inc  a
21ed: d3 5a        out  ($5A),a
21ef: f7           rst  $30
21f0: cd 7e 28     call $287E
21f3: cd b7 24     call $24B7
21f6: c3 c9 0c     jp   $0CC9
21f9: b7           or   a
21fa: dd cb 0f 7e  bit  7,(ix+$0f)
21fe: c0           ret  nz
21ff: dd cb 0f 76  bit  6,(ix+$0f)
2203: c0           ret  nz
2204: dd 36 13 3b  ld   (ix+$13),$3B
2208: dd 46 1a     ld   b,(ix+$1a)
220b: cd 42 22     call $2242
220e: d0           ret  nc
220f: 20 17        jr   nz,$2228
2211: 3a ae 72     ld   a,($72AE)
2214: e6 14        and  $14
2216: c0           ret  nz
2217: 3a bc 71     ld   a,($71BC)
221a: cb 4f        bit  1,a
221c: c0           ret  nz
221d: dd 36 1a bf  ld   (ix+$1a),$BF
2221: 3e 02        ld   a,$02
2223: cd 27 0b     call $0B27
2226: b7           or   a
2227: c9           ret
2228: 3a ae 72     ld   a,($72AE)
222b: e6 14        and  $14
222d: 37           scf
222e: c0           ret  nz
222f: 21 bc 71     ld   hl,$71BC
2232: cb 4e        bit  1,(hl)
2234: c8           ret  z
2235: cb 8e        res  1,(hl)
2237: cd 0a 0d     call $0D0A
223a: 21 00 01     ld   hl,$0100
223d: 22 bc 72     ld   ($72BC),hl
2240: b7           or   a
2241: c9           ret
2242: d9           exx
2243: 21 bd 72     ld   hl,$72BD
2246: 7e           ld   a,(hl)
2247: d9           exx
2248: 21 23 07     ld   hl,$0723
224b: cd 79 22     call $2279
224e: 3e 0a        ld   a,$0A
2250: cd 79 22     call $2279
2253: d9           exx
2254: 2b           dec  hl
2255: af           xor  a
2256: ed 6f        rld  (hl)
2258: d9           exx
2259: cd 79 22     call $2279
225c: d9           exx
225d: ed 6f        rld  (hl)
225f: d9           exx
2260: cd 79 22     call $2279
2263: d9           exx
2264: ed 6f        rld  (hl)
2266: 7e           ld   a,(hl)
2267: d6 01        sub  $01
2269: 27           daa
226a: 77           ld   (hl),a
226b: d0           ret  nc
226c: 36 59        ld   (hl),$59
226e: 23           inc  hl
226f: 7e           ld   a,(hl)
2270: d6 01        sub  $01
2272: 27           daa
2273: 77           ld   (hl),a
2274: d8           ret  c
2275: 77           ld   (hl),a
2276: c0           ret  nz
2277: 37           scf
2278: c9           ret
2279: 0e 15        ld   c,$15
227b: ed 61        out  (c),h
227d: 0d           dec  c
227e: ed 69        out  (c),l
2280: 0e 61        ld   c,$61
2282: ed 41        out  (c),b
2284: 0d           dec  c
2285: c6 1c        add  a,$1C
2287: ed 79        out  (c),a
2289: d6 1c        sub  $1C
228b: 2c           inc  l
228c: c9           ret
228d: dd 7e 1b     ld   a,(ix+$1b)
2290: fe 50        cp   $50
2292: 38 21        jr   c,$22B5
2294: 11 04 00     ld   de,$0004
2297: cd e9 05     call $05E9
229a: cd f9 21     call $21F9
229d: 38 0b        jr   c,$22AA
229f: 3a e8 72     ld   a,($72E8)
22a2: e6 03        and  $03
22a4: c0           ret  nz
22a5: 3e 25        ld   a,$25
22a7: c3 27 0b     jp   $0B27
22aa: 3e 26        ld   a,$26
22ac: cd 27 0b     call $0B27
22af: 11 00 10     ld   de,$1000
22b2: cd e9 05     call $05E9
22b5: 3e 08        ld   a,$08
22b7: 32 ad 72     ld   ($72AD),a
22ba: dd 35 1b     dec  (ix+$1b)
22bd: c2 1b 1d     jp   nz,$1D1B
22c0: 3a b1 71     ld   a,($71B1)
22c3: fe 03        cp   $03
22c5: 20 1c        jr   nz,$22E3
22c7: 3e 81        ld   a,$81
22c9: 32 ae 72     ld   ($72AE),a
22cc: 3a d0 72     ld   a,($72D0)
22cf: fe 04        cp   $04
22d1: 38 10        jr   c,$22E3
22d3: 3e fd        ld   a,$FD
22d5: 32 b1 72     ld   ($72B1),a
22d8: 3a e8 72     ld   a,($72E8)
22db: e6 02        and  $02
22dd: 32 2c 70     ld   ($702C),a
22e0: c3 b8 20     jp   $20B8
22e3: 21 e1 71     ld   hl,$71E1
22e6: 11 e2 71     ld   de,$71E2
22e9: 01 4d 00     ld   bc,$004D
22ec: 36 00        ld   (hl),$00
22ee: ed b0        ldir
22f0: 21 b9 71     ld   hl,$71B9
22f3: 34           inc  (hl)
22f4: 21 ad 71     ld   hl,$71AD
22f7: cb ce        set  1,(hl)
22f9: c9           ret
22fa: dd cb 08 b6  res  6,(ix+$08)
22fe: db 58        in   a,($58)
2300: e6 40        and  $40
2302: 47           ld   b,a
2303: db 54        in   a,($54)
2305: b0           or   b
2306: e6 70        and  $70
2308: fe 50        cp   $50
230a: ca c8 1f     jp   z,$1FC8
230d: fe 60        cp   $60
230f: ca e3 22     jp   z,$22E3
2312: 21 ad 72     ld   hl,$72AD
2315: cb 46        bit  0,(hl)
2317: 28 07        jr   z,$2320
2319: 3e 02        ld   a,$02
231b: 32 b1 72     ld   ($72B1),a
231e: 18 09        jr   $2329
2320: cb 4e        bit  1,(hl)
2322: 28 05        jr   z,$2329
2324: 3e fe        ld   a,$FE
2326: 32 b1 72     ld   ($72B1),a
2329: cb 56        bit  2,(hl)
232b: 28 08        jr   z,$2335
232d: 3e fe        ld   a,$FE
232f: 32 b0 72     ld   ($72B0),a
2332: c3 b8 20     jp   $20B8
2335: cb 5e        bit  3,(hl)
2337: ca b8 20     jp   z,$20B8
233a: 3e 02        ld   a,$02
233c: 32 b0 72     ld   ($72B0),a
233f: c3 b8 20     jp   $20B8
2342: dd 7e 13     ld   a,(ix+$13)
2345: b7           or   a
2346: cc f9 21     call z,$21F9
2349: da 09 43     jp   c,$4309
234c: dd 35 13     dec  (ix+$13)
234f: 21 ad 72     ld   hl,$72AD
2352: 3a ce 72     ld   a,($72CE)
2355: fe 20        cp   $20
2357: 30 02        jr   nc,$235B
2359: cb 96        res  2,(hl)
235b: d9           exx
235c: fe 8c        cp   $8C
235e: d2 09 43     jp   nc,$4309
2361: d6 20        sub  $20
2363: 38 12        jr   c,$2377
2365: 6f           ld   l,a
2366: 26 00        ld   h,$00
2368: 0e 0c        ld   c,$0C
236a: cd 71 08     call $0871
236d: fe 08        cp   $08
236f: 30 06        jr   nc,$2377
2371: 7d           ld   a,l
2372: fe 06        cp   $06
2374: da 79 23     jp   c,$2379
2377: 3e ff        ld   a,$FF
2379: 32 ea 78     ld   ($78EA),a
237c: 08           ex   af,af'
237d: d9           exx
237e: 7e           ld   a,(hl)
237f: e6 0c        and  $0C
2381: c2 98 1d     jp   nz,$1D98
2384: 08           ex   af,af'
2385: fe 06        cp   $06
2387: 30 0c        jr   nc,$2395
2389: 3e 02        ld   a,$02
238b: 32 2c 70     ld   ($702C),a
238e: dd 36 00 00  ld   (ix+$00),$00
2392: c3 b8 20     jp   $20B8
2395: af           xor  a
2396: 32 2c 70     ld   ($702C),a
2399: 32 c9 72     ld   ($72C9),a
239c: c3 b8 20     jp   $20B8
239f: 3a df 71     ld   a,($71DF)
23a2: cb 7f        bit  7,a
23a4: c0           ret  nz
23a5: cb ff        set  7,a
23a7: 32 df 71     ld   ($71DF),a
23aa: c3 27 0b     jp   $0B27
23ad: 00           nop
23ae: 00           nop
23af: 01 00 01     ld   bc,$0100
23b2: 01 02 01     ld   bc,$0102
23b5: 02           ld   (bc),a
23b6: 02           ld   (bc),a
23b7: 02           ld   (bc),a
23b8: 03           inc  bc
23b9: 02           ld   (bc),a
23ba: 03           inc  bc
23bb: 03           inc  bc
23bc: 03           inc  bc
23bd: 03           inc  bc
23be: 03           inc  bc
23bf: 03           inc  bc
23c0: 04           inc  b
23c1: 06 08        ld   b,$08
23c3: 0a           ld   a,(bc)
23c4: 10 12        djnz $23D8
23c6: 12           ld   (de),a
23c7: 12           ld   (de),a
23c8: 1a           ld   a,(de)
23c9: 19           add  hl,de
23ca: 18 1b        jr   $23E7
23cc: 1c           inc  e
23cd: 03           inc  bc
23ce: 04           inc  b
23cf: 03           inc  bc
23d0: 04           inc  b
23d1: 04           inc  b
23d2: 21 2a 70     ld   hl,$702A
23d5: cb 46        bit  0,(hl)
23d7: c2 03 24     jp   nz,$2403
23da: 34           inc  (hl)
23db: 3a cc 72     ld   a,($72CC)
23de: 32 2b 70     ld   ($702B),a
23e1: 3a bb 71     ld   a,($71BB)
23e4: fe 03        cp   $03
23e6: ca 0b 24     jp   z,$240B
23e9: 21 71 74     ld   hl,$7471
23ec: 11 14 00     ld   de,$0014
23ef: 3a ba 71     ld   a,($71BA)
23f2: 0f           rrca
23f3: 0f           rrca
23f4: 0f           rrca
23f5: 0f           rrca
23f6: e6 07        and  $07
23f8: 3c           inc  a
23f9: 47           ld   b,a
23fa: cb 7e        bit  7,(hl)
23fc: ca 9f 24     jp   z,$249F
23ff: 19           add  hl,de
2400: 10 f8        djnz $23FA
2402: c9           ret
2403: 3a bb 71     ld   a,($71BB)
2406: fe 03        cp   $03
2408: c2 82 24     jp   nz,$2482
240b: 3a ba 71     ld   a,($71BA)
240e: 0f           rrca
240f: 0f           rrca
2410: 0f           rrca
2411: e6 0e        and  $0E
2413: c6 02        add  a,$02
2415: 47           ld   b,a
2416: 3a 2c 70     ld   a,($702C)
2419: b8           cp   b
241a: 38 16        jr   c,$2432
241c: 06 08        ld   b,$08
241e: 21 71 74     ld   hl,$7471
2421: 11 14 00     ld   de,$0014
2424: cb 7e        bit  7,(hl)
2426: c2 69 24     jp   nz,$2469
2429: 19           add  hl,de
242a: 10 f8        djnz $2424
242c: 3a 29 70     ld   a,($7029)
242f: c3 20 06     jp   $0620
2432: 21 2c 70     ld   hl,$702C
2435: 34           inc  (hl)
2436: cb 47        bit  0,a
2438: c0           ret  nz
2439: 87           add  a,a
243a: 5f           ld   e,a
243b: 87           add  a,a
243c: 87           add  a,a
243d: 83           add  a,e
243e: 5f           ld   e,a
243f: 16 00        ld   d,$00
2441: 21 72 74     ld   hl,$7472
2444: 19           add  hl,de
2445: 36 03        ld   (hl),$03
2447: 2b           dec  hl
2448: 36 80        ld   (hl),$80
244a: 2b           dec  hl
244b: 2b           dec  hl
244c: 2b           dec  hl
244d: eb           ex   de,hl
244e: 3a 2b 70     ld   a,($702B)
2451: cb 47        bit  0,a
2453: 21 ce 72     ld   hl,$72CE
2456: 7e           ld   a,(hl)
2457: 20 05        jr   nz,$245E
2459: c6 04        add  a,$04
245b: c3 60 24     jp   $2460
245e: d6 04        sub  $04
2460: 12           ld   (de),a
2461: 2b           dec  hl
2462: 1b           dec  de
2463: ed a8        ldd
2465: 3a 2b 70     ld   a,($702B)
2468: 12           ld   (de),a
2469: 21 70 74     ld   hl,$7470
246c: 06 08        ld   b,$08
246e: 11 14 00     ld   de,$0014
2471: 3a c9 72     ld   a,($72C9)
2474: fe 14        cp   $14
2476: 3a d0 72     ld   a,($72D0)
2479: 20 02        jr   nz,$247D
247b: d6 04        sub  $04
247d: 77           ld   (hl),a
247e: 19           add  hl,de
247f: 10 fc        djnz $247D
2481: c9           ret
2482: 21 71 74     ld   hl,$7471
2485: 11 14 00     ld   de,$0014
2488: 3a ba 71     ld   a,($71BA)
248b: 0f           rrca
248c: 0f           rrca
248d: 0f           rrca
248e: 0f           rrca
248f: e6 07        and  $07
2491: 3c           inc  a
2492: 47           ld   b,a
2493: 3a 29 70     ld   a,($7029)
2496: cb 7e        bit  7,(hl)
2498: ca 20 06     jp   z,$0620
249b: 19           add  hl,de
249c: 10 f8        djnz $2496
249e: c9           ret
249f: 36 80        ld   (hl),$80
24a1: 23           inc  hl
24a2: 3a bb 71     ld   a,($71BB)
24a5: 77           ld   (hl),a
24a6: 2b           dec  hl
24a7: 2b           dec  hl
24a8: eb           ex   de,hl
24a9: 21 d0 72     ld   hl,$72D0
24ac: ed a8        ldd
24ae: ed a8        ldd
24b0: ed a8        ldd
24b2: ed a8        ldd
24b4: ed a8        ldd
24b6: c9           ret
24b7: dd 21 69 74  ld   ix,$7469
24bb: 06 08        ld   b,$08
24bd: dd cb 08 7e  bit  7,(ix+$08)
24c1: ca 53 25     jp   z,$2553
24c4: c5           push bc
24c5: dd cb 08 46  bit  0,(ix+$08)
24c9: c2 d5 24     jp   nz,$24D5
24cc: dd 34 08     inc  (ix+$08)
24cf: 11 5d 25     ld   de,$255D
24d2: c3 18 25     jp   $2518
24d5: cd f6 0a     call $0AF6
24d8: dd 7e 05     ld   a,(ix+$05)
24db: 6f           ld   l,a
24dc: fe a0        cp   $A0
24de: d2 4b 25     jp   nc,$254B
24e1: dd 66 07     ld   h,(ix+$07)
24e4: dd cb 08 4e  bit  1,(ix+$08)
24e8: c2 34 25     jp   nz,$2534
24eb: 3e 78        ld   a,$78
24ed: 94           sub  h
24ee: 67           ld   h,a
24ef: cd d6 08     call $08D6
24f2: cd b2 64     call $64B2
24f5: d2 28 25     jp   nc,$2528
24f8: dd cb 08 76  bit  6,(ix+$08)
24fc: c2 28 25     jp   nz,$2528
24ff: dd 56 0a     ld   d,(ix+$0a)
2502: 1e 00        ld   e,$00
2504: cb 2a        sra  d
2506: cb 1b        rr   e
2508: dd 6e 04     ld   l,(ix+$04)
250b: dd 66 05     ld   h,(ix+$05)
250e: 19           add  hl,de
250f: dd 75 04     ld   (ix+$04),l
2512: dd 74 05     ld   (ix+$05),h
2515: 11 6c 25     ld   de,$256C
2518: dd 6e 09     ld   l,(ix+$09)
251b: 26 00        ld   h,$00
251d: 29           add  hl,hl
251e: 29           add  hl,hl
251f: 19           add  hl,de
2520: df           rst  $18
2521: cd fa 04     call $04FA
2524: c1           pop  bc
2525: c3 53 25     jp   $2553
2528: dd cb 08 ce  set  1,(ix+$08)
252c: dd 36 0a 00  ld   (ix+$0a),$00
2530: e7           rst  $20
2531: 80           add  a,b
2532: 02           ld   (bc),a
2533: 23           inc  hl
2534: dd 7e 0a     ld   a,(ix+$0a)
2537: fe 04        cp   $04
2539: ca 4b 25     jp   z,$254B
253c: dd 34 0a     inc  (ix+$0a)
253f: c6 80        add  a,$80
2541: dd 77 00     ld   (ix+$00),a
2544: cd fa 04     call $04FA
2547: c1           pop  bc
2548: c3 53 25     jp   $2553
254b: cd 7a 05     call $057A
254e: dd 36 08 00  ld   (ix+$08),$00
2552: c1           pop  bc
2553: 11 14 00     ld   de,$0014
2556: dd 19        add  ix,de
2558: 05           dec  b
2559: c2 bd 24     jp   nz,$24BD
255c: c9           ret
255d: c3 79 25     jp   $2579
2560: 00           nop
2561: c3 ec 25     jp   $25EC
2564: 00           nop
2565: c3 b5 25     jp   $25B5
2568: 00           nop
2569: c3 0e 26     jp   $260E
256c: c3 89 25     jp   $2589
256f: 00           nop
2570: c3 fd 25     jp   $25FD
2573: 00           nop
2574: c3 c5 25     jp   $25C5
2577: 00           nop
2578: c9           ret
2579: cf           rst  $08
257a: 8a           adc  a,d
257b: 02           ld   (bc),a
257c: 19           add  hl,de
257d: 00           nop
257e: 03           inc  bc
257f: 04           inc  b
2580: 04           inc  b
2581: 04           inc  b
2582: 04           inc  b
2583: 13           inc  de
2584: af           xor  a
2585: 12           ld   (de),a
2586: cd 1f 26     call $261F
2589: dd 7e 10     ld   a,(ix+$10)
258c: fe 21        cp   $21
258e: 28 06        jr   z,$2596
2590: dd 34 10     inc  (ix+$10)
2593: fe 10        cp   $10
2595: d8           ret  c
2596: d6 10        sub  $10
2598: 5f           ld   e,a
2599: 16 00        ld   d,$00
259b: 21 ad 23     ld   hl,$23AD
259e: 19           add  hl,de
259f: 5a           ld   e,d
25a0: 56           ld   d,(hl)
25a1: cb 2a        sra  d
25a3: cb 1b        rr   e
25a5: dd 6e 06     ld   l,(ix+$06)
25a8: dd 66 07     ld   h,(ix+$07)
25ab: b7           or   a
25ac: ed 52        sbc  hl,de
25ae: dd 75 06     ld   (ix+$06),l
25b1: dd 74 07     ld   (ix+$07),h
25b4: c9           ret
25b5: cf           rst  $08
25b6: 35           dec  (hl)
25b7: 03           inc  bc
25b8: 33           inc  sp
25b9: 02           ld   (bc),a
25ba: 02           ld   (bc),a
25bb: 02           ld   (bc),a
25bc: 02           ld   (bc),a
25bd: 02           ld   (bc),a
25be: 02           ld   (bc),a
25bf: 13           inc  de
25c0: af           xor  a
25c1: 12           ld   (de),a
25c2: cd 1f 26     call $261F
25c5: dd 7e 10     ld   a,(ix+$10)
25c8: e6 0e        and  $0E
25ca: 6f           ld   l,a
25cb: 26 00        ld   h,$00
25cd: 11 3c 26     ld   de,$263C
25d0: 19           add  hl,de
25d1: 7e           ld   a,(hl)
25d2: dd cb 03 46  bit  0,(ix+$03)
25d6: 28 02        jr   z,$25DA
25d8: ed 44        neg
25da: dd 86 05     add  a,(ix+$05)
25dd: dd 77 05     ld   (ix+$05),a
25e0: 23           inc  hl
25e1: 7e           ld   a,(hl)
25e2: dd 86 07     add  a,(ix+$07)
25e5: dd 77 07     ld   (ix+$07),a
25e8: dd 34 10     inc  (ix+$10)
25eb: c9           ret
25ec: cf           rst  $08
25ed: 88           adc  a,b
25ee: 02           ld   (bc),a
25ef: 19           add  hl,de
25f0: 01 03 03     ld   bc,$0303
25f3: 03           inc  bc
25f4: 03           inc  bc
25f5: 03           inc  bc
25f6: 13           inc  de
25f7: 3e 04        ld   a,$04
25f9: 12           ld   (de),a
25fa: cd 1f 26     call $261F
25fd: dd 34 10     inc  (ix+$10)
2600: dd cb 10 5e  bit  3,(ix+$10)
2604: 20 04        jr   nz,$260A
2606: dd 34 07     inc  (ix+$07)
2609: c9           ret
260a: dd 35 07     dec  (ix+$07)
260d: c9           ret
260e: cf           rst  $08
260f: 01 02 16     ld   bc,$1602
2612: 03           inc  bc
2613: 08           ex   af,af'
2614: 04           inc  b
2615: 04           inc  b
2616: 02           ld   (bc),a
2617: 02           ld   (bc),a
2618: dd 36 06 00  ld   (ix+$06),$00
261c: c3 2e 26     jp   $262E
261f: 3a c9 72     ld   a,($72C9)
2622: fe 14        cp   $14
2624: 20 08        jr   nz,$262E
2626: dd 7e 07     ld   a,(ix+$07)
2629: d6 04        sub  $04
262b: dd 77 07     ld   (ix+$07),a
262e: dd cb 03 46  bit  0,(ix+$03)
2632: c8           ret  z
2633: dd 7e 0a     ld   a,(ix+$0a)
2636: ed 44        neg
2638: dd 77 0a     ld   (ix+$0a),a
263b: c9           ret
263c: 03           inc  bc
263d: 01 01 03     ld   bc,$0301
2640: ff           rst  $38
2641: 03           inc  bc
2642: fd           db   $fd
2643: 01 fd ff     ld   bc,$FFFD
2646: ff           rst  $38
2647: fd           db   $fd
2648: 01 fd 03     ld   bc,$03FD
264b: ff           rst  $38
264c: b5           or   l
264d: 1f           rra
264e: 82           add  a,d
264f: 26 ec        ld   h,$EC
2651: 26 ec        ld   h,$EC
2653: 26 c8        ld   h,$C8
2655: 1f           rra
2656: c8           ret  z
2657: 1f           rra
2658: 72           ld   (hl),d
2659: 27           daa
265a: 7e           ld   a,(hl)
265b: 27           daa
265c: 72           ld   (hl),d
265d: 27           daa
265e: 8f           adc  a,a
265f: 27           daa
2660: c8           ret  z
2661: 1f           rra
2662: 1f           rra
2663: 1d           dec  e
2664: 05           dec  b
2665: 28 1f        jr   z,$2686
2667: 1d           dec  e
2668: a7           and  a
2669: 27           daa
266a: c8           ret  z
266b: 1f           rra
266c: db 27        in   a,($27)
266e: e9           jp   (hl)
266f: 27           daa
2670: a7           and  a
2671: 27           daa
2672: f7           rst  $30
2673: 27           daa
2674: fe 27        cp   $27
2676: 1f           rra
2677: 1d           dec  e
2678: c8           ret  z
2679: 1f           rra
267a: 1f           rra
267b: 1d           dec  e
267c: b5           or   l
267d: 1f           rra
267e: b5           or   l
267f: 1f           rra
2680: 1f           rra
2681: 1d           dec  e
2682: 3a c9 72     ld   a,($72C9)
2685: fe 24        cp   $24
2687: ca b6 26     jp   z,$26B6
268a: fe 20        cp   $20
268c: 28 3d        jr   z,$26CB
268e: cd 9f 23     call $239F
2691: 3a ad 72     ld   a,($72AD)
2694: cb 4f        bit  1,a
2696: dd cb 08 c6  set  0,(ix+$08)
269a: 21 2b 70     ld   hl,$702B
269d: cb d6        set  2,(hl)
269f: ca 1f 1d     jp   z,$1D1F
26a2: dd 36 00 24  ld   (ix+$00),$24
26a6: dd 36 0a 00  ld   (ix+$0a),$00
26aa: 3e 08        ld   a,$08
26ac: 32 2c 70     ld   ($702C),a
26af: dd 36 11 00  ld   (ix+$11),$00
26b3: c3 b8 20     jp   $20B8
26b6: 3a ad 72     ld   a,($72AD)
26b9: 0f           rrca
26ba: 38 07        jr   c,$26C3
26bc: 0f           rrca
26bd: da 2f 27     jp   c,$272F
26c0: c3 b8 20     jp   $20B8
26c3: dd 35 11     dec  (ix+$11)
26c6: 28 12        jr   z,$26DA
26c8: c3 57 27     jp   $2757
26cb: dd 36 00 24  ld   (ix+$00),$24
26cf: dd 36 11 11  ld   (ix+$11),$11
26d3: dd 36 0a 00  ld   (ix+$0a),$00
26d7: c3 b6 26     jp   $26B6
26da: 3e 02        ld   a,$02
26dc: 32 2c 70     ld   ($702C),a
26df: af           xor  a
26e0: 32 d3 72     ld   ($72D3),a
26e3: 32 d9 72     ld   ($72D9),a
26e6: 32 c9 72     ld   ($72C9),a
26e9: c3 b8 20     jp   $20B8
26ec: 3a c9 72     ld   a,($72C9)
26ef: fe 20        cp   $20
26f1: 28 22        jr   z,$2715
26f3: 21 2b 70     ld   hl,$702B
26f6: cb 46        bit  0,(hl)
26f8: 28 05        jr   z,$26FF
26fa: fe 04        cp   $04
26fc: ca c7 1e     jp   z,$1EC7
26ff: cb c6        set  0,(hl)
2701: cd 9f 23     call $239F
2704: af           xor  a
2705: 32 2c 70     ld   ($702C),a
2708: 32 d3 72     ld   ($72D3),a
270b: 32 d9 72     ld   ($72D9),a
270e: 32 da 72     ld   ($72DA),a
2711: dd 36 00 20  ld   (ix+$00),$20
2715: 21 ad 72     ld   hl,$72AD
2718: 7e           ld   a,(hl)
2719: e6 2c        and  $2C
271b: fe 24        cp   $24
271d: d2 87 1e     jp   nc,$1E87
2720: 7e           ld   a,(hl)
2721: 0f           rrca
2722: 38 29        jr   c,$274D
2724: 0f           rrca
2725: d2 b8 20     jp   nc,$20B8
2728: dd cb 08 46  bit  0,(ix+$08)
272c: c2 b8 20     jp   nz,$20B8
272f: dd 34 11     inc  (ix+$11)
2732: 3a da 72     ld   a,($72DA)
2735: 0f           rrca
2736: e6 06        and  $06
2738: 32 2c 70     ld   ($702C),a
273b: 3a e8 72     ld   a,($72E8)
273e: f6 f0        or   $F0
2740: 3c           inc  a
2741: 3e 0c        ld   a,$0C
2743: cc 27 0b     call z,$0B27
2746: 21 b1 72     ld   hl,$72B1
2749: 35           dec  (hl)
274a: c3 b8 20     jp   $20B8
274d: dd cb 08 4e  bit  1,(ix+$08)
2751: c2 b8 20     jp   nz,$20B8
2754: dd 35 11     dec  (ix+$11)
2757: 3a da 72     ld   a,($72DA)
275a: 0f           rrca
275b: e6 06        and  $06
275d: 32 2c 70     ld   ($702C),a
2760: 3a e8 72     ld   a,($72E8)
2763: f6 f0        or   $F0
2765: 3c           inc  a
2766: 3e 0c        ld   a,$0C
2768: cc 27 0b     call z,$0B27
276b: 21 b1 72     ld   hl,$72B1
276e: 34           inc  (hl)
276f: c3 b8 20     jp   $20B8
2772: dd cb 08 c6  set  0,(ix+$08)
2776: 21 2b 70     ld   hl,$702B
2779: cb ce        set  1,(hl)
277b: c3 1f 1d     jp   $1D1F
277e: 3e fe        ld   a,$FE
2780: cd 27 0b     call $0B27
2783: 3e 05        ld   a,$05
2785: 32 ae 72     ld   ($72AE),a
2788: dd 36 1b 50  ld   (ix+$1b),$50
278c: c3 8d 22     jp   $228D
278f: 3a d0 72     ld   a,($72D0)
2792: b7           or   a
2793: ca c8 1f     jp   z,$1FC8
2796: dd cb 08 c6  set  0,(ix+$08)
279a: 21 2b 70     ld   hl,$702B
279d: cb ce        set  1,(hl)
279f: 21 b1 72     ld   hl,$72B1
27a2: 35           dec  (hl)
27a3: 35           dec  (hl)
27a4: c3 1f 1d     jp   $1D1F
27a7: 21 2b 70     ld   hl,$702B
27aa: cb 46        bit  0,(hl)
27ac: 20 10        jr   nz,$27BE
27ae: 34           inc  (hl)
27af: dd 36 00 28  ld   (ix+$00),$28
27b3: af           xor  a
27b4: 32 d3 72     ld   ($72D3),a
27b7: 32 d9 72     ld   ($72D9),a
27ba: dd 36 14 08  ld   (ix+$14),$08
27be: 3a cc 72     ld   a,($72CC)
27c1: 21 b0 72     ld   hl,$72B0
27c4: cb 7e        bit  7,(hl)
27c6: 28 01        jr   z,$27C9
27c8: 2f           cpl
27c9: e6 01        and  $01
27cb: 87           add  a,a
27cc: 87           add  a,a
27cd: 47           ld   b,a
27ce: 3a e8 72     ld   a,($72E8)
27d1: 0f           rrca
27d2: e6 02        and  $02
27d4: 80           add  a,b
27d5: 32 2c 70     ld   ($702C),a
27d8: c3 b8 20     jp   $20B8
27db: 3a e8 72     ld   a,($72E8)
27de: 0f           rrca
27df: da 1f 1d     jp   c,$1D1F
27e2: 21 b0 72     ld   hl,$72B0
27e5: 34           inc  (hl)
27e6: c3 1f 1d     jp   $1D1F
27e9: 3a e8 72     ld   a,($72E8)
27ec: 0f           rrca
27ed: da 1f 1d     jp   c,$1D1F
27f0: 21 b0 72     ld   hl,$72B0
27f3: 35           dec  (hl)
27f4: c3 1f 1d     jp   $1D1F
27f7: dd cb 08 de  set  3,(ix+$08)
27fb: c3 1f 1d     jp   $1D1F
27fe: dd cb 08 d6  set  2,(ix+$08)
2802: c3 1f 1d     jp   $1D1F
2805: 3a d3 72     ld   a,($72D3)
2808: fe 02        cp   $02
280a: ca 1f 1d     jp   z,$1D1F
280d: 21 2b 70     ld   hl,$702B
2810: cb 46        bit  0,(hl)
2812: 20 0f        jr   nz,$2823
2814: 34           inc  (hl)
2815: af           xor  a
2816: 32 d3 72     ld   ($72D3),a
2819: 32 2c 70     ld   ($702C),a
281c: 32 d9 72     ld   ($72D9),a
281f: dd 36 00 1c  ld   (ix+$00),$1C
2823: fe 01        cp   $01
2825: ca c7 1e     jp   z,$1EC7
2828: 21 ad 72     ld   hl,$72AD
282b: 7e           ld   a,(hl)
282c: e6 2c        and  $2C
282e: fe 24        cp   $24
2830: d2 87 1e     jp   nc,$1E87
2833: cb 4e        bit  1,(hl)
2835: c2 15 1e     jp   nz,$1E15
2838: c3 b8 20     jp   $20B8
283b: dd 34 08     inc  (ix+$08)
283e: 21 58 07     ld   hl,$0758
2841: 22 09 75     ld   ($7509),hl
2844: 22 1d 75     ld   ($751D),hl
2847: 3e 3f        ld   a,$3F
2849: 32 0b 75     ld   ($750B),a
284c: 32 1f 75     ld   ($751F),a
284f: 21 03 03     ld   hl,$0303
2852: 22 14 75     ld   ($7514),hl
2855: 22 16 75     ld   ($7516),hl
2858: 22 28 75     ld   ($7528),hl
285b: 22 2a 75     ld   ($752A),hl
285e: 21 00 00     ld   hl,$0000
2861: 39           add  hl,sp
2862: d9           exx
2863: 31 80 7a     ld   sp,$7A80
2866: ed 5b 0d 75  ld   de,($750D)
286a: 2a 0f 75     ld   hl,($750F)
286d: 06 20        ld   b,$20
286f: e5           push hl
2870: d5           push de
2871: 10 fc        djnz $286F
2873: d9           exx
2874: f9           ld   sp,hl
2875: dd 36 09 00  ld   (ix+$09),$00
2879: dd 36 0a 7a  ld   (ix+$0a),$7A
287d: c9           ret
287e: 2a b0 72     ld   hl,($72B0)
2881: 7c           ld   a,h
2882: b5           or   l
2883: 08           ex   af,af'
2884: 21 00 00     ld   hl,$0000
2887: 22 b0 72     ld   ($72B0),hl
288a: dd 21 09 75  ld   ix,$7509
288e: 3a d8 72     ld   a,($72D8)
2891: 07           rlca
2892: da 36 29     jp   c,$2936
2895: dd cb 08 46  bit  0,(ix+$08)
2899: 28 a0        jr   z,$283B
289b: dd cb 08 b6  res  6,(ix+$08)
289f: dd cb 1c b6  res  6,(ix+$1c)
28a3: 3a cc 72     ld   a,($72CC)
28a6: ee 01        xor  $01
28a8: 32 0c 75     ld   ($750C),a
28ab: 32 20 75     ld   ($7520),a
28ae: 3a ad 72     ld   a,($72AD)
28b1: e6 0f        and  $0F
28b3: 20 04        jr   nz,$28B9
28b5: 08           ex   af,af'
28b6: ca 12 29     jp   z,$2912
28b9: 21 00 00     ld   hl,$0000
28bc: 39           add  hl,sp
28bd: d9           exx
28be: 3a 8a 71     ld   a,($718A)
28c1: ed 44        neg
28c3: 0e 00        ld   c,$00
28c5: cb 2f        sra  a
28c7: cb 19        rr   c
28c9: 47           ld   b,a
28ca: 3a 8b 71     ld   a,($718B)
28cd: 1e 00        ld   e,$00
28cf: cb 2f        sra  a
28d1: cb 1b        rr   e
28d3: 57           ld   d,a
28d4: 31 00 7a     ld   sp,$7A00
28d7: 3e 20        ld   a,$20
28d9: e1           pop  hl
28da: 09           add  hl,bc
28db: e5           push hl
28dc: e1           pop  hl
28dd: e1           pop  hl
28de: 19           add  hl,de
28df: e5           push hl
28e0: e1           pop  hl
28e1: 3d           dec  a
28e2: c2 d9 28     jp   nz,$28D9
28e5: ed 7b 12 75  ld   sp,($7512)
28e9: e1           pop  hl
28ea: 22 21 75     ld   ($7521),hl
28ed: e1           pop  hl
28ee: 22 23 75     ld   ($7523),hl
28f1: ed 73 12 75  ld   ($7512),sp
28f5: dd cb 09 be  res  7,(ix+$09)
28f9: 2a cf 72     ld   hl,($72CF)
28fc: e5           push hl
28fd: 2a cd 72     ld   hl,($72CD)
2900: e5           push hl
2901: 21 40 00     ld   hl,$0040
2904: 39           add  hl,sp
2905: cb bd        res  7,l
2907: f9           ld   sp,hl
2908: e1           pop  hl
2909: 22 0d 75     ld   ($750D),hl
290c: e1           pop  hl
290d: 22 0f 75     ld   ($750F),hl
2910: d9           exx
2911: f9           ld   sp,hl
2912: 3a 11 71     ld   a,($7111)
2915: 0f           rrca
2916: 0f           rrca
2917: 0f           rrca
2918: e6 03        and  $03
291a: c6 58        add  a,$58
291c: 32 09 75     ld   ($7509),a
291f: 32 1d 75     ld   ($751D),a
2922: dd cb 08 7e  bit  7,(ix+$08)
2926: c8           ret  z
2927: cd fa 04     call $04FA
292a: dd 21 1d 75  ld   ix,$751D
292e: dd cb 08 7e  bit  7,(ix+$08)
2932: c8           ret  z
2933: c3 fa 04     jp   $04FA
2936: 21 bc 71     ld   hl,$71BC
2939: cb 96        res  2,(hl)
293b: 23           inc  hl
293c: cb 96        res  2,(hl)
293e: dd 36 08 00  ld   (ix+$08),$00
2942: dd 36 1c 00  ld   (ix+$1c),$00
2946: c3 72 05     jp   $0572
2949: 00           nop
294a: 00           nop
294b: 00           nop
294c: 05           dec  b
294d: 00           nop
294e: 00           nop
294f: 00           nop
2950: 00           nop
2951: 20 00        jr   nz,$2953
2953: 30 00        jr   nc,$2955
2955: 50           ld   d,b
2956: 00           nop
2957: 30 00        jr   nc,$2959
2959: 00           nop
295a: 00           nop
295b: 30 00        jr   nc,$295D
295d: 20 00        jr   nz,$295F
295f: 30 00        jr   nc,$2961
2961: 30 00        jr   nc,$2963
2963: 00           nop
2964: 03           inc  bc
2965: 50           ld   d,b
2966: 00           nop
2967: 00           nop
2968: 03           inc  bc
2969: 00           nop
296a: 03           inc  bc
296b: 50           ld   d,b
296c: 00           nop
296d: 00           nop
296e: 00           nop
296f: 50           ld   d,b
2970: 00           nop
2971: 50           ld   d,b
2972: 00           nop
2973: 00           nop
2974: 00           nop
2975: 00           nop
2976: 00           nop
2977: 00           nop
2978: 00           nop
2979: 00           nop
297a: 01 00 00     ld   bc,$0000
297d: 50           ld   d,b
297e: 00           nop
297f: 00           nop
2980: 20 00        jr   nz,$2982
2982: 00           nop
2983: 00           nop
2984: 00           nop
2985: 00           nop
2986: 00           nop
2987: 00           nop
2988: 00           nop
2989: b6           or   (hl)
298a: 30 cf        jr   nc,$295B
298c: 30 e4        jr   nc,$2972
298e: 49           ld   c,c
298f: f8           ret  m
2990: 49           ld   c,c
2991: 16 4e        ld   d,$4E
2993: 27           daa
2994: 4e           ld   c,(hl)
2995: 00           nop
2996: 00           nop
2997: 00           nop
2998: 00           nop
2999: 58           ld   e,b
299a: 3d           dec  a
299b: 64           ld   h,h
299c: 3d           dec  a
299d: 1b           dec  de
299e: 3e 42        ld   a,$42
29a0: 3e 7f        ld   a,$7F
29a2: 30 93        jr   nc,$2937
29a4: 30 75        jr   nc,$2A1B
29a6: 2c           inc  l
29a7: 83           add  a,e
29a8: 2c           inc  l
29a9: f5           push af
29aa: 2c           inc  l
29ab: 11 2d 92     ld   de,$922D
29ae: 2d           dec  l
29af: ba           cp   d
29b0: 2d           dec  l
29b1: d9           exx
29b2: 2d           dec  l
29b3: eb           ex   de,hl
29b4: 2d           dec  l
29b5: aa           xor  d
29b6: 45           ld   b,l
29b7: bf           cp   a
29b8: 45           ld   b,l
29b9: 24           inc  h
29ba: 46           ld   b,(hl)
29bb: 33           inc  sp
29bc: 46           ld   b,(hl)
29bd: 7f           ld   a,a
29be: 4b           ld   c,e
29bf: 89           adc  a,c
29c0: 4b           ld   c,e
29c1: 23           inc  hl
29c2: 49           ld   c,c
29c3: 36 49        ld   (hl),$49
29c5: d4 4b e4     call nc,$E44B
29c8: 4b           ld   c,e
29c9: 50           ld   d,b
29ca: 2e 60        ld   l,$60
29cc: 2e c5        ld   l,$C5
29ce: 2e fc        ld   l,$FC
29d0: 2e 63        ld   l,$63
29d2: 4e           ld   c,(hl)
29d3: bb           cp   e
29d4: 4e           ld   c,(hl)
29d5: e5           push hl
29d6: 46           ld   b,(hl)
29d7: fc 46 c2     call m,$C246
29da: 46           ld   b,(hl)
29db: cf           rst  $08
29dc: 46           ld   b,(hl)
29dd: 41           ld   b,c
29de: 2f           cpl
29df: 5a           ld   e,d
29e0: 2f           cpl
29e1: b2           or   d
29e2: 47           ld   b,a
29e3: c3 47 6c     jp   $6C47
29e6: 2f           cpl
29e7: 84           add  a,h
29e8: 2f           cpl
29e9: b5           or   l
29ea: 2f           cpl
29eb: c3 2f f3     jp   $F32F
29ee: 2f           cpl
29ef: 04           inc  b
29f0: 30 7f        jr   nc,$2A71
29f2: 30 93        jr   nc,$2987
29f4: 30 c5        jr   nc,$29BB
29f6: 4c           ld   c,h
29f7: e2 4c 28     jp   po,$284C
29fa: 48           ld   c,b
29fb: 40           ld   b,b
29fc: 48           ld   c,b
29fd: 7e           ld   a,(hl)
29fe: 48           ld   c,b
29ff: 8e           adc  a,(hl)
2a00: 48           ld   c,b
2a01: b1           or   c
2a02: 48           ld   c,b
2a03: b6           or   (hl)
2a04: 48           ld   c,b
2a05: d1           pop  de
2a06: 48           ld   c,b
2a07: f9           ld   sp,hl
2a08: 48           ld   c,b
2a09: 21 2a 70     ld   hl,$702A
2a0c: cb 46        bit  0,(hl)
2a0e: cb c6        set  0,(hl)
2a10: c8           ret  z
2a11: cb 4e        bit  1,(hl)
2a13: 28 11        jr   z,$2A26
2a15: dd 2a 2b 70  ld   ix,($702B)
2a19: cd f6 0a     call $0AF6
2a1c: cd e6 2a     call $2AE6
2a1f: dd 6e 1e     ld   l,(ix+$1e)
2a22: dd 66 1f     ld   h,(ix+$1f)
2a25: e9           jp   (hl)
2a26: cb ce        set  1,(hl)
2a28: 3a 29 70     ld   a,($7029)
2a2b: d6 84        sub  $84
2a2d: 11 e9 72     ld   de,$72E9
2a30: cd 5c 2a     call $2A5C
2a33: 3a 8a 71     ld   a,($718A)
2a36: fe 08        cp   $08
2a38: 20 08        jr   nz,$2A42
2a3a: dd 7e 1e     ld   a,(ix+$1e)
2a3d: fe 04        cp   $04
2a3f: d4 01 2b     call nc,$2B01
2a42: 11 89 29     ld   de,$2989
2a45: dd 6e 1e     ld   l,(ix+$1e)
2a48: 26 00        ld   h,$00
2a4a: 29           add  hl,hl
2a4b: 29           add  hl,hl
2a4c: 19           add  hl,de
2a4d: 5e           ld   e,(hl)
2a4e: 23           inc  hl
2a4f: 56           ld   d,(hl)
2a50: 23           inc  hl
2a51: 7e           ld   a,(hl)
2a52: dd 77 1e     ld   (ix+$1e),a
2a55: 23           inc  hl
2a56: 7e           ld   a,(hl)
2a57: dd 77 1f     ld   (ix+$1f),a
2a5a: eb           ex   de,hl
2a5b: e9           jp   (hl)
2a5c: 6f           ld   l,a
2a5d: 26 00        ld   h,$00
2a5f: 29           add  hl,hl
2a60: 29           add  hl,hl
2a61: 29           add  hl,hl
2a62: 29           add  hl,hl
2a63: 29           add  hl,hl
2a64: 19           add  hl,de
2a65: fd 2a 2b 70  ld   iy,($702B)
2a69: ed 4b 2b 70  ld   bc,($702B)
2a6d: 22 2b 70     ld   ($702B),hl
2a70: cb 78        bit  7,b
2a72: ca d2 2a     jp   z,$2AD2
2a75: 3a b9 72     ld   a,($72B9)
2a78: d3 70        out  ($70),a
2a7a: e5           push hl
2a7b: dd e1        pop  ix
2a7d: fd 7e 05     ld   a,(iy+$05)
2a80: dd 77 1d     ld   (ix+$1d),a
2a83: fd 7e 06     ld   a,(iy+$06)
2a86: dd 77 1e     ld   (ix+$1e),a
2a89: fd 7e 07     ld   a,(iy+$07)
2a8c: dd 77 1c     ld   (ix+$1c),a
2a8f: fd 6e 00     ld   l,(iy+$00)
2a92: fd 66 01     ld   h,(iy+$01)
2a95: ed 5b c0 71  ld   de,($71C0)
2a99: af           xor  a
2a9a: ed 52        sbc  hl,de
2a9c: cb 3c        srl  h
2a9e: cb 1d        rr   l
2aa0: 1f           rra
2aa1: dd 77 04     ld   (ix+$04),a
2aa4: dd 75 05     ld   (ix+$05),l
2aa7: fd 6e 02     ld   l,(iy+$02)
2aaa: fd 66 03     ld   h,(iy+$03)
2aad: ed 5b c2 71  ld   de,($71C2)
2ab1: ed 52        sbc  hl,de
2ab3: af           xor  a
2ab4: cb 3c        srl  h
2ab6: cb 1d        rr   l
2ab8: 1f           rra
2ab9: 55           ld   d,l
2aba: 5f           ld   e,a
2abb: 21 00 78     ld   hl,$7800
2abe: ed 52        sbc  hl,de
2ac0: dd 75 06     ld   (ix+$06),l
2ac3: dd 74 07     ld   (ix+$07),h
2ac6: 3a b7 72     ld   a,($72B7)
2ac9: dd 77 03     ld   (ix+$03),a
2acc: dd 36 08 80  ld   (ix+$08),$80
2ad0: f7           rst  $30
2ad1: c9           ret
2ad2: e5           push hl
2ad3: dd e1        pop  ix
2ad5: dd 70 1e     ld   (ix+$1e),b
2ad8: dd 71 1c     ld   (ix+$1c),c
2adb: dd 36 1d ff  ld   (ix+$1d),$FF
2adf: 3a b7 72     ld   a,($72B7)
2ae2: dd 77 03     ld   (ix+$03),a
2ae5: c9           ret
2ae6: 3a ad 71     ld   a,($71AD)
2ae9: cb 77        bit  6,a
2aeb: 20 1c        jr   nz,$2B09
2aed: dd 7e 05     ld   a,(ix+$05)
2af0: fe dc        cp   $DC
2af2: 30 04        jr   nc,$2AF8
2af4: fe c4        cp   $C4
2af6: 30 09        jr   nc,$2B01
2af8: dd 7e 07     ld   a,(ix+$07)
2afb: fe dc        cp   $DC
2afd: d0           ret  nc
2afe: fe 9c        cp   $9C
2b00: d8           ret  c
2b01: dd 7e 0f     ld   a,(ix+$0f)
2b04: 06 08        ld   b,$08
2b06: cd 7f 05     call $057F
2b09: c1           pop  bc
2b0a: 3a 29 70     ld   a,($7029)
2b0d: cd 20 06     call $0620
2b10: dd 36 08 00  ld   (ix+$08),$00
2b14: 21 e1 71     ld   hl,$71E1
2b17: dd 5e 1d     ld   e,(ix+$1d)
2b1a: 3e ff        ld   a,$FF
2b1c: bb           cp   e
2b1d: c8           ret  z
2b1e: 01 00 00     ld   bc,$0000
2b21: 50           ld   d,b
2b22: cb 3b        srl  e
2b24: cb 19        rr   c
2b26: cb 3b        srl  e
2b28: cb 19        rr   c
2b2a: cb 3b        srl  e
2b2c: cb 19        rr   c
2b2e: 19           add  hl,de
2b2f: cb 19        rr   c
2b31: cb 19        rr   c
2b33: cb 19        rr   c
2b35: fd 21 3d 2b  ld   iy,$2B3D
2b39: fd 09        add  iy,bc
2b3b: fd e9        jp   (iy)
2b3d: cb 86        res  0,(hl)
2b3f: c9           ret
2b40: 00           nop
2b41: cb 8e        res  1,(hl)
2b43: c9           ret
2b44: 00           nop
2b45: cb 96        res  2,(hl)
2b47: c9           ret
2b48: 00           nop
2b49: cb 9e        res  3,(hl)
2b4b: c9           ret
2b4c: 00           nop
2b4d: cb a6        res  4,(hl)
2b4f: c9           ret
2b50: 00           nop
2b51: cb ae        res  5,(hl)
2b53: c9           ret
2b54: 00           nop
2b55: cb b6        res  6,(hl)
2b57: c9           ret
2b58: 00           nop
2b59: cb be        res  7,(hl)
2b5b: c9           ret
2b5c: 00           nop
2b5d: 08           ex   af,af'
2b5e: 26 00        ld   h,$00
2b60: 29           add  hl,hl
2b61: 11 49 29     ld   de,$2949
2b64: 19           add  hl,de
2b65: 5e           ld   e,(hl)
2b66: 23           inc  hl
2b67: 56           ld   d,(hl)
2b68: cd e9 05     call $05E9
2b6b: 08           ex   af,af'
2b6c: dd e5        push ix
2b6e: e1           pop  hl
2b6f: 11 10 00     ld   de,$0010
2b72: 19           add  hl,de
2b73: eb           ex   de,hl
2b74: dd 77 15     ld   (ix+$15),a
2b77: e6 3f        and  $3F
2b79: 4f           ld   c,a
2b7a: 06 00        ld   b,$00
2b7c: 21 14 2c     ld   hl,$2C14
2b7f: 09           add  hl,bc
2b80: 01 05 00     ld   bc,$0005
2b83: ed b0        ldir
2b85: 7e           ld   a,(hl)
2b86: 23           inc  hl
2b87: dd 77 01     ld   (ix+$01),a
2b8a: 7e           ld   a,(hl)
2b8b: dd 77 02     ld   (ix+$02),a
2b8e: dd cb 03 8e  res  1,(ix+$03)
2b92: dd 7e 0f     ld   a,(ix+$0f)
2b95: 06 08        ld   b,$08
2b97: cd 7f 05     call $057F
2b9a: dd 36 09 00  ld   (ix+$09),$00
2b9e: dd 36 08 00  ld   (ix+$08),$00
2ba2: dd 36 1e af  ld   (ix+$1e),$AF
2ba6: dd 36 1f 2b  ld   (ix+$1f),$2B
2baa: 3e 05        ld   a,$05
2bac: cd 27 0b     call $0B27
2baf: dd 34 09     inc  (ix+$09)
2bb2: dd 7e 09     ld   a,(ix+$09)
2bb5: dd be 10     cp   (ix+$10)
2bb8: ca d3 2b     jp   z,$2BD3
2bbb: 0f           rrca
2bbc: e6 0f        and  $0F
2bbe: 5f           ld   e,a
2bbf: 16 00        ld   d,$00
2bc1: dd 6e 11     ld   l,(ix+$11)
2bc4: dd 66 12     ld   h,(ix+$12)
2bc7: 19           add  hl,de
2bc8: 7e           ld   a,(hl)
2bc9: dd 77 00     ld   (ix+$00),a
2bcc: dd 6e 13     ld   l,(ix+$13)
2bcf: dd 66 14     ld   h,(ix+$14)
2bd2: e9           jp   (hl)
2bd3: 3e 10        ld   a,$10
2bd5: 01 00 00     ld   bc,$0000
2bd8: dd cb 15 76  bit  6,(ix+$15)
2bdc: 28 03        jr   z,$2BE1
2bde: dd 4e 1c     ld   c,(ix+$1c)
2be1: cd f9 05     call $05F9
2be4: 38 15        jr   c,$2BFB
2be6: d6 90        sub  $90
2be8: 6f           ld   l,a
2be9: 26 00        ld   h,$00
2beb: 29           add  hl,hl
2bec: 29           add  hl,hl
2bed: 29           add  hl,hl
2bee: 29           add  hl,hl
2bef: 29           add  hl,hl
2bf0: 11 31 75     ld   de,$7531
2bf3: 19           add  hl,de
2bf4: dd e5        push ix
2bf6: d1           pop  de
2bf7: eb           ex   de,hl
2bf8: cd d8 09     call $09D8
2bfb: dd cb 15 7e  bit  7,(ix+$15)
2bff: cc 01 2b     call z,$2B01
2c02: dd 7e 0f     ld   a,(ix+$0f)
2c05: 06 08        ld   b,$08
2c07: cd 7f 05     call $057F
2c0a: dd 36 08 00  ld   (ix+$08),$00
2c0e: 3a 29 70     ld   a,($7029)
2c11: c3 20 06     jp   $0620
2c14: 14           inc  d
2c15: 29           add  hl,hl
2c16: 2c           inc  l
2c17: fa 04 03     jp   m,$0304
2c1a: 16 14        ld   d,$14
2c1c: 33           inc  sp
2c1d: 2c           inc  l
2c1e: 2d           dec  l
2c1f: 03           inc  bc
2c20: 03           inc  bc
2c21: 16 18        ld   d,$18
2c23: 3d           dec  a
2c24: 2c           inc  l
2c25: 49           ld   c,c
2c26: 2c           inc  l
2c27: 02           ld   (bc),a
2c28: 16 f4        ld   d,$F4
2c2a: f5           push af
2c2b: f4 f5 f6     call p,$F6F5
2c2e: f5           push af
2c2f: f6 f7        or   $F7
2c31: f6 f7        or   $F7
2c33: e4 e8 e4     call po,$E4E8
2c36: e8           ret  pe
2c37: ec e8 ec     call pe,$ECE8
2c3a: f0           ret  p
2c3b: ec f0 00     call pe,$00F0
2c3e: 02           ld   (bc),a
2c3f: 00           nop
2c40: 02           ld   (bc),a
2c41: 00           nop
2c42: 02           ld   (bc),a
2c43: 00           nop
2c44: 02           ld   (bc),a
2c45: 00           nop
2c46: 02           ld   (bc),a
2c47: 00           nop
2c48: 02           ld   (bc),a
2c49: dd 5e 00     ld   e,(ix+$00)
2c4c: 16 00        ld   d,$00
2c4e: 21 9e 67     ld   hl,$679E
2c51: 19           add  hl,de
2c52: 5e           ld   e,(hl)
2c53: 23           inc  hl
2c54: 56           ld   d,(hl)
2c55: c3 36 04     jp   $0436
2c58: dd 34 12     inc  (ix+$12)
2c5b: dd 7e 12     ld   a,(ix+$12)
2c5e: dd be 1c     cp   (ix+$1c)
2c61: c0           ret  nz
2c62: dd 36 12 00  ld   (ix+$12),$00
2c66: c3 a9 2d     jp   $2DA9
2c69: 3e a8        ld   a,$A8
2c6b: dd be 05     cp   (ix+$05)
2c6e: d0           ret  nc
2c6f: dd 7e 05     ld   a,(ix+$05)
2c72: fe f8        cp   $F8
2c74: c9           ret
2c75: cf           rst  $08
2c76: 74           ld   (hl),h
2c77: 02           ld   (bc),a
2c78: 0d           dec  c
2c79: 00           nop
2c7a: 00           nop
2c7b: 04           inc  b
2c7c: 04           inc  b
2c7d: 08           ex   af,af'
2c7e: 06 13        ld   b,$13
2c80: af           xor  a
2c81: 12           ld   (de),a
2c82: c9           ret
2c83: dd cb 08 76  bit  6,(ix+$08)
2c87: 3e 87        ld   a,$87
2c89: 2e 07        ld   l,$07
2c8b: c2 5d 2b     jp   nz,$2B5D
2c8e: dd 7e 10     ld   a,(ix+$10)
2c91: dd 34 10     inc  (ix+$10)
2c94: e6 3f        and  $3F
2c96: fe 30        cp   $30
2c98: d2 e4 2c     jp   nc,$2CE4
2c9b: 5f           ld   e,a
2c9c: 16 00        ld   d,$00
2c9e: 21 69 68     ld   hl,$6869
2ca1: 19           add  hl,de
2ca2: 5a           ld   e,d
2ca3: 56           ld   d,(hl)
2ca4: cb 2a        sra  d
2ca6: cb 1b        rr   e
2ca8: dd 6e 06     ld   l,(ix+$06)
2cab: dd 66 07     ld   h,(ix+$07)
2cae: 19           add  hl,de
2caf: dd 75 06     ld   (ix+$06),l
2cb2: dd 74 07     ld   (ix+$07),h
2cb5: dd 7e 10     ld   a,(ix+$10)
2cb8: dd cb 1c 46  bit  0,(ix+$1c)
2cbc: 28 07        jr   z,$2CC5
2cbe: e6 c0        and  $C0
2cc0: fe 80        cp   $80
2cc2: c3 c7 2c     jp   $2CC7
2cc5: cb 77        bit  6,a
2cc7: 20 06        jr   nz,$2CCF
2cc9: 11 80 00     ld   de,$0080
2ccc: c3 d2 2c     jp   $2CD2
2ccf: 11 80 ff     ld   de,$FF80
2cd2: dd 6e 04     ld   l,(ix+$04)
2cd5: dd 66 05     ld   h,(ix+$05)
2cd8: 19           add  hl,de
2cd9: dd 75 04     ld   (ix+$04),l
2cdc: dd 74 05     ld   (ix+$05),h
2cdf: 1e 47        ld   e,$47
2ce1: c3 2d 04     jp   $042D
2ce4: d6 30        sub  $30
2ce6: 0f           rrca
2ce7: 0f           rrca
2ce8: e6 03        and  $03
2cea: 5f           ld   e,a
2ceb: 16 00        ld   d,$00
2ced: 21 20 68     ld   hl,$6820
2cf0: 19           add  hl,de
2cf1: 5e           ld   e,(hl)
2cf2: c3 2d 04     jp   $042D
2cf5: dd 36 08 00  ld   (ix+$08),$00
2cf9: cf           rst  $08
2cfa: 3e 02        ld   a,$02
2cfc: 0e 00        ld   c,$00
2cfe: 0c           inc  c
2cff: 02           ld   (bc),a
2d00: 02           ld   (bc),a
2d01: 08           ex   af,af'
2d02: 06 af        ld   b,$AF
2d04: dd cb 1c 7e  bit  7,(ix+$1c)
2d08: 28 02        jr   z,$2D0C
2d0a: 3e 40        ld   a,$40
2d0c: 13           inc  de
2d0d: 12           ld   (de),a
2d0e: c3 a0 2d     jp   $2DA0
2d11: dd 34 10     inc  (ix+$10)
2d14: 3a 2a 70     ld   a,($702A)
2d17: 07           rlca
2d18: 38 43        jr   c,$2D5D
2d1a: dd 7e 10     ld   a,(ix+$10)
2d1d: e6 7f        and  $7F
2d1f: 20 0c        jr   nz,$2D2D
2d21: 08           ex   af,af'
2d22: 3a ce 72     ld   a,($72CE)
2d25: dd 96 05     sub  (ix+$05)
2d28: fe 30        cp   $30
2d2a: 38 2c        jr   c,$2D58
2d2c: 08           ex   af,af'
2d2d: e6 3f        and  $3F
2d2f: fe 20        cp   $20
2d31: 20 06        jr   nz,$2D39
2d33: 11 28 68     ld   de,$6828
2d36: c3 36 04     jp   $0436
2d39: dd 7e 10     ld   a,(ix+$10)
2d3c: e6 3f        and  $3F
2d3e: cc a9 2d     call z,$2DA9
2d41: cd 69 6b     call $6B69
2d44: dd 7e 10     ld   a,(ix+$10)
2d47: 0f           rrca
2d48: 0f           rrca
2d49: e6 02        and  $02
2d4b: 5f           ld   e,a
2d4c: 16 00        ld   d,$00
2d4e: 21 24 68     ld   hl,$6824
2d51: 19           add  hl,de
2d52: 5e           ld   e,(hl)
2d53: 23           inc  hl
2d54: 56           ld   d,(hl)
2d55: c3 36 04     jp   $0436
2d58: 21 2a 70     ld   hl,$702A
2d5b: cb fe        set  7,(hl)
2d5d: 11 28 68     ld   de,$6828
2d60: 3a d0 72     ld   a,($72D0)
2d63: dd 96 07     sub  (ix+$07)
2d66: fe 10        cp   $10
2d68: 38 05        jr   c,$2D6F
2d6a: fe f0        cp   $F0
2d6c: da 36 04     jp   c,$0436
2d6f: 3a ce 72     ld   a,($72CE)
2d72: dd 96 05     sub  (ix+$05)
2d75: fe 0e        cp   $0E
2d77: d2 36 04     jp   nc,$0436
2d7a: dd 36 1e 83  ld   (ix+$1e),$83
2d7e: dd 36 1f 2c  ld   (ix+$1f),$2C
2d82: cd 36 04     call $0436
2d85: dd 36 02 0d  ld   (ix+$02),$0D
2d89: dd 36 08 80  ld   (ix+$08),$80
2d8d: dd 36 10 40  ld   (ix+$10),$40
2d91: c9           ret
2d92: cf           rst  $08
2d93: 60           ld   h,b
2d94: 01 3c 40     ld   bc,$403C
2d97: 04           inc  b
2d98: 03           inc  bc
2d99: 03           inc  bc
2d9a: 04           inc  b
2d9b: 06 dd        ld   b,$DD
2d9d: 36 12        ld   (hl),$12
2d9f: 00           nop
2da0: dd cb 1c 7e  bit  7,(ix+$1c)
2da4: c8           ret  z
2da5: dd cb 1c be  res  7,(ix+$1c)
2da9: dd 7e 03     ld   a,(ix+$03)
2dac: ee 01        xor  $01
2dae: dd 77 03     ld   (ix+$03),a
2db1: dd 7e 0a     ld   a,(ix+$0a)
2db4: ee 08        xor  $08
2db6: dd 77 0a     ld   (ix+$0a),a
2db9: c9           ret
2dba: dd cb 08 76  bit  6,(ix+$08)
2dbe: 3e 07        ld   a,$07
2dc0: 2e 09        ld   l,$09
2dc2: c2 5d 2b     jp   nz,$2B5D
2dc5: cd 69 6b     call $6B69
2dc8: cd 58 2c     call $2C58
2dcb: 3a 11 71     ld   a,($7111)
2dce: 0f           rrca
2dcf: e6 0c        and  $0C
2dd1: c6 60        add  a,$60
2dd3: dd 77 00     ld   (ix+$00),a
2dd6: c3 2d 03     jp   $032D
2dd9: cf           rst  $08
2dda: 84           add  a,h
2ddb: 02           ld   (bc),a
2ddc: 18 08        jr   $2DE6
2dde: 00           nop
2ddf: 02           ld   (bc),a
2de0: 02           ld   (bc),a
2de1: 03           inc  bc
2de2: 03           inc  bc
2de3: 13           inc  de
2de4: af           xor  a
2de5: 12           ld   (de),a
2de6: 13           inc  de
2de7: 3e 80        ld   a,$80
2de9: 12           ld   (de),a
2dea: c9           ret
2deb: dd cb 08 76  bit  6,(ix+$08)
2def: 3e 80        ld   a,$80
2df1: 2e 0a        ld   l,$0A
2df3: c2 5d 2b     jp   nz,$2B5D
2df6: dd cb 08 46  bit  0,(ix+$08)
2dfa: 20 10        jr   nz,$2E0C
2dfc: dd 7e 05     ld   a,(ix+$05)
2dff: fe 10        cp   $10
2e01: da fa 04     jp   c,$04FA
2e04: fe 90        cp   $90
2e06: d2 fa 04     jp   nc,$04FA
2e09: dd 34 08     inc  (ix+$08)
2e0c: 0e 04        ld   c,$04
2e0e: dd 7e 10     ld   a,(ix+$10)
2e11: fe 60        cp   $60
2e13: 30 16        jr   nc,$2E2B
2e15: c6 28        add  a,$28
2e17: fe 58        cp   $58
2e19: 38 02        jr   c,$2E1D
2e1b: c6 10        add  a,$10
2e1d: dd 77 0a     ld   (ix+$0a),a
2e20: cd 23 0a     call $0A23
2e23: dd 7e 10     ld   a,(ix+$10)
2e26: 0f           rrca
2e27: 0f           rrca
2e28: e6 03        and  $03
2e2a: 4f           ld   c,a
2e2b: 06 00        ld   b,$00
2e2d: 21 4b 2e     ld   hl,$2E4B
2e30: 09           add  hl,bc
2e31: 7e           ld   a,(hl)
2e32: dd 77 00     ld   (ix+$00),a
2e35: dd 7e 10     ld   a,(ix+$10)
2e38: 3c           inc  a
2e39: dd be 11     cp   (ix+$11)
2e3c: 20 07        jr   nz,$2E45
2e3e: 3a 29 70     ld   a,($7029)
2e41: dd 77 11     ld   (ix+$11),a
2e44: af           xor  a
2e45: dd 77 10     ld   (ix+$10),a
2e48: c3 fa 04     jp   $04FA
2e4b: 85           add  a,l
2e4c: 86           add  a,(hl)
2e4d: 87           add  a,a
2e4e: 86           add  a,(hl)
2e4f: 84           add  a,h
2e50: cf           rst  $08
2e51: 5c           ld   e,h
2e52: 07           rlca
2e53: 22 00 00     ld   ($0000),hl
2e56: 06 06        ld   b,$06
2e58: 06 06        ld   b,$06
2e5a: af           xor  a
2e5b: 13           inc  de
2e5c: 12           ld   (de),a
2e5d: 13           inc  de
2e5e: 12           ld   (de),a
2e5f: c9           ret
2e60: dd cb 08 46  bit  0,(ix+$08)
2e64: 20 11        jr   nz,$2E77
2e66: 3a d0 72     ld   a,($72D0)
2e69: e6 fe        and  $FE
2e6b: dd be 07     cp   (ix+$07)
2e6e: 11 4f 68     ld   de,$684F
2e71: c2 36 04     jp   nz,$0436
2e74: dd 34 08     inc  (ix+$08)
2e77: 2e 10        ld   l,$10
2e79: 01 22 0e     ld   bc,$0E22
2e7c: 11 bd 2e     ld   de,$2EBD
2e7f: cd 64 5b     call $5B64
2e82: cd a6 2e     call $2EA6
2e85: 3a 11 71     ld   a,($7111)
2e88: 47           ld   b,a
2e89: e6 1f        and  $1F
2e8b: c0           ret  nz
2e8c: 3e 00        ld   a,$00
2e8e: 16 f8        ld   d,$F8
2e90: 21 0c a0     ld   hl,$A00C
2e93: cb 68        bit  5,b
2e95: 06 00        ld   b,$00
2e97: dd 4e 1c     ld   c,(ix+$1c)
2e9a: 20 05        jr   nz,$2EA1
2e9c: 1e 02        ld   e,$02
2e9e: c3 e5 54     jp   $54E5
2ea1: 1e fc        ld   e,$FC
2ea3: c3 e5 54     jp   $54E5
2ea6: 3a 11 71     ld   a,($7111)
2ea9: c6 08        add  a,$08
2eab: e6 30        and  $30
2ead: 0f           rrca
2eae: 0f           rrca
2eaf: 0f           rrca
2eb0: 6f           ld   l,a
2eb1: 26 00        ld   h,$00
2eb3: 11 3a 68     ld   de,$683A
2eb6: 19           add  hl,de
2eb7: 5e           ld   e,(hl)
2eb8: 23           inc  hl
2eb9: 56           ld   d,(hl)
2eba: c3 36 04     jp   $0436
2ebd: 08           ex   af,af'
2ebe: 0a           ld   a,(bc)
2ebf: 0c           inc  c
2ec0: 0e 10        ld   c,$10
2ec2: 12           ld   (de),a
2ec3: 14           inc  d
2ec4: 14           inc  d
2ec5: cf           rst  $08
2ec6: f0           ret  p
2ec7: 00           nop
2ec8: 3b           dec  sp
2ec9: 01 00 04     ld   bc,$0400
2ecc: 04           inc  b
2ecd: 04           inc  b
2ece: 04           inc  b
2ecf: dd 7e 1c     ld   a,(ix+$1c)
2ed2: b7           or   a
2ed3: c8           ret  z
2ed4: dd 36 08 81  ld   (ix+$08),$81
2ed8: dd 36 09 07  ld   (ix+$09),$07
2edc: dd 36 10 40  ld   (ix+$10),$40
2ee0: dd cb 1c 4e  bit  1,(ix+$1c)
2ee4: 20 09        jr   nz,$2EEF
2ee6: dd 36 05 18  ld   (ix+$05),$18
2eea: dd 36 07 f8  ld   (ix+$07),$F8
2eee: c9           ret
2eef: dd 36 05 88  ld   (ix+$05),$88
2ef3: dd 36 07 78  ld   (ix+$07),$78
2ef7: dd 36 0a 40  ld   (ix+$0a),$40
2efb: c9           ret
2efc: dd cb 08 76  bit  6,(ix+$08)
2f00: 3e 07        ld   a,$07
2f02: 2e 11        ld   l,$11
2f04: c2 5d 2b     jp   nz,$2B5D
2f07: dd cb 08 46  bit  0,(ix+$08)
2f0b: 28 09        jr   z,$2F16
2f0d: dd 35 10     dec  (ix+$10)
2f10: 20 18        jr   nz,$2F2A
2f12: dd 36 08 80  ld   (ix+$08),$80
2f16: cd e9 09     call $09E9
2f19: dd 77 0a     ld   (ix+$0a),a
2f1c: cb 77        bit  6,a
2f1e: 20 06        jr   nz,$2F26
2f20: dd cb 03 c6  set  0,(ix+$03)
2f24: 18 04        jr   $2F2A
2f26: dd cb 03 86  res  0,(ix+$03)
2f2a: cd 23 0a     call $0A23
2f2d: 3a 11 71     ld   a,($7111)
2f30: cb 47        bit  0,a
2f32: c2 72 05     jp   nz,$0572
2f35: 0f           rrca
2f36: 0f           rrca
2f37: e6 04        and  $04
2f39: c6 ec        add  a,$EC
2f3b: dd 77 00     ld   (ix+$00),a
2f3e: c3 2d 03     jp   $032D
2f41: cf           rst  $08
2f42: e4 00 25     call po,$2500
2f45: a0           and  b
2f46: 08           ex   af,af'
2f47: 02           ld   (bc),a
2f48: 02           ld   (bc),a
2f49: 02           ld   (bc),a
2f4a: 02           ld   (bc),a
2f4b: dd 7e 1c     ld   a,(ix+$1c)
2f4e: dd 77 05     ld   (ix+$05),a
2f51: dd 36 07 80  ld   (ix+$07),$80
2f55: dd 36 08 80  ld   (ix+$08),$80
2f59: c9           ret
2f5a: cd 69 6b     call $6B69
2f5d: 3a 11 71     ld   a,($7111)
2f60: 0f           rrca
2f61: 0f           rrca
2f62: e6 03        and  $03
2f64: c6 e4        add  a,$E4
2f66: dd 77 00     ld   (ix+$00),a
2f69: c3 fa 04     jp   $04FA
2f6c: cf           rst  $08
2f6d: d0           ret  nc
2f6e: 07           rlca
2f6f: 29           add  hl,hl
2f70: a0           and  b
2f71: 00           nop
2f72: 00           nop
2f73: 00           nop
2f74: 02           ld   (bc),a
2f75: 02           ld   (bc),a
2f76: 13           inc  de
2f77: af           xor  a
2f78: 12           ld   (de),a
2f79: dd 36 03 04  ld   (ix+$03),$04
2f7d: dd 36 08 80  ld   (ix+$08),$80
2f81: cd f6 0a     call $0AF6
2f84: dd cb 08 b6  res  6,(ix+$08)
2f88: dd 7e 10     ld   a,(ix+$10)
2f8b: dd 34 10     inc  (ix+$10)
2f8e: d6 40        sub  $40
2f90: 30 0c        jr   nc,$2F9E
2f92: cd 69 6b     call $6B69
2f95: 3a 11 71     ld   a,($7111)
2f98: 0f           rrca
2f99: e6 02        and  $02
2f9b: c3 a8 2f     jp   $2FA8
2f9e: fe 18        cp   $18
2fa0: ca 02 2c     jp   z,$2C02
2fa3: 0f           rrca
2fa4: e6 0e        and  $0E
2fa6: c6 04        add  a,$04
2fa8: 5f           ld   e,a
2fa9: 16 00        ld   d,$00
2fab: 21 c6 67     ld   hl,$67C6
2fae: 19           add  hl,de
2faf: 5e           ld   e,(hl)
2fb0: 23           inc  hl
2fb1: 56           ld   d,(hl)
2fb2: c3 36 04     jp   $0436
2fb5: cf           rst  $08
2fb6: 44           ld   b,h
2fb7: 02           ld   (bc),a
2fb8: 10 07        djnz $2FC1
2fba: 60           ld   h,b
2fbb: 05           dec  b
2fbc: 05           dec  b
2fbd: 05           dec  b
2fbe: 05           dec  b
2fbf: 13           inc  de
2fc0: af           xor  a
2fc1: 12           ld   (de),a
2fc2: c9           ret
2fc3: dd cb 08 76  bit  6,(ix+$08)
2fc7: 3e c7        ld   a,$C7
2fc9: 2e 18        ld   l,$18
2fcb: c2 5d 2b     jp   nz,$2B5D
2fce: dd 7e 10     ld   a,(ix+$10)
2fd1: dd 34 10     inc  (ix+$10)
2fd4: fe 40        cp   $40
2fd6: 38 09        jr   c,$2FE1
2fd8: dd 35 10     dec  (ix+$10)
2fdb: dd 35 0a     dec  (ix+$0a)
2fde: dd 35 0a     dec  (ix+$0a)
2fe1: cd 23 0a     call $0A23
2fe4: 3a 11 71     ld   a,($7111)
2fe7: 87           add  a,a
2fe8: 87           add  a,a
2fe9: e6 0c        and  $0C
2feb: c6 44        add  a,$44
2fed: dd 77 00     ld   (ix+$00),a
2ff0: c3 2d 03     jp   $032D
2ff3: cf           rst  $08
2ff4: c0           ret  nz
2ff5: 02           ld   (bc),a
2ff6: 39           add  hl,sp
2ff7: a0           and  b
2ff8: 0c           inc  c
2ff9: 04           inc  b
2ffa: 04           inc  b
2ffb: 04           inc  b
2ffc: 04           inc  b
2ffd: dd 7e 1c     ld   a,(ix+$1c)
3000: dd 77 0a     ld   (ix+$0a),a
3003: c9           ret
3004: fd 2a 2b 70  ld   iy,($702B)
3008: 11 e0 ff     ld   de,$FFE0
300b: 3a 29 70     ld   a,($7029)
300e: d6 83        sub  $83
3010: 47           ld   b,a
3011: 05           dec  b
3012: 28 1c        jr   z,$3030
3014: fd 19        add  iy,de
3016: fd cb 00 7e  bit  7,(iy+$00)
301a: 28 f5        jr   z,$3011
301c: fd 7e 05     ld   a,(iy+$05)
301f: c6 08        add  a,$08
3021: dd 96 05     sub  (ix+$05)
3024: fe 10        cp   $10
3026: 30 e9        jr   nc,$3011
3028: dd cb 08 f6  set  6,(ix+$08)
302c: fd cb 08 f6  set  6,(iy+$08)
3030: dd 7e 05     ld   a,(ix+$05)
3033: fe 0c        cp   $0C
3035: 30 07        jr   nc,$303E
3037: dd 36 0a 04  ld   (ix+$0a),$04
303b: c3 5f 30     jp   $305F
303e: fe 94        cp   $94
3040: 38 07        jr   c,$3049
3042: dd 36 0a 0c  ld   (ix+$0a),$0C
3046: c3 5f 30     jp   $305F
3049: dd cb 08 76  bit  6,(ix+$08)
304d: 28 15        jr   z,$3064
304f: dd cb 08 c6  set  0,(ix+$08)
3053: dd cb 08 b6  res  6,(ix+$08)
3057: dd 7e 0a     ld   a,(ix+$0a)
305a: ee 08        xor  $08
305c: dd 77 0a     ld   (ix+$0a),a
305f: 3e 14        ld   a,$14
3061: cd 27 0b     call $0B27
3064: dd cb 08 46  bit  0,(ix+$08)
3068: c4 69 6b     call nz,$6B69
306b: 3a 11 71     ld   a,($7111)
306e: dd cb 08 46  bit  0,(ix+$08)
3072: 20 01        jr   nz,$3075
3074: 0f           rrca
3075: e6 1c        and  $1C
3077: c6 c0        add  a,$C0
3079: dd 77 00     ld   (ix+$00),a
307c: c3 2d 03     jp   $032D
307f: cf           rst  $08
3080: 40           ld   b,b
3081: 07           rlca
3082: 3e 20        ld   a,$20
3084: 0c           inc  c
3085: 04           inc  b
3086: 04           inc  b
3087: 05           dec  b
3088: 08           ex   af,af'
3089: af           xor  a
308a: 13           inc  de
308b: 12           ld   (de),a
308c: 13           inc  de
308d: 12           ld   (de),a
308e: 13           inc  de
308f: 12           ld   (de),a
3090: c3 a0 2d     jp   $2DA0
3093: 2e 1a        ld   l,$1A
3095: 01 3e 0c     ld   bc,$0C3E
3098: 11 15 6b     ld   de,$6B15
309b: cd 64 5b     call $5B64
309e: cd 69 2c     call $2C69
30a1: 38 06        jr   c,$30A9
30a3: cd 58 2c     call $2C58
30a6: cd 69 6b     call $6B69
30a9: 3a 11 71     ld   a,($7111)
30ac: e6 0c        and  $0C
30ae: c6 40        add  a,$40
30b0: dd 77 00     ld   (ix+$00),a
30b3: c3 2d 03     jp   $032D
30b6: cf           rst  $08
30b7: 00           nop
30b8: 01 1b 40     ld   bc,$401B
30bb: 04           inc  b
30bc: 04           inc  b
30bd: 04           inc  b
30be: 04           inc  b
30bf: 04           inc  b
30c0: 13           inc  de
30c1: af           xor  a
30c2: 12           ld   (de),a
30c3: dd cb 1c 7e  bit  7,(ix+$1c)
30c7: dd cb 1c be  res  7,(ix+$1c)
30cb: c2 b1 2d     jp   nz,$2DB1
30ce: c9           ret
30cf: dd cb 08 76  bit  6,(ix+$08)
30d3: 3e 14        ld   a,$14
30d5: c4 27 0b     call nz,$0B27
30d8: dd cb 08 b6  res  6,(ix+$08)
30dc: cd 69 2c     call $2C69
30df: 38 0f        jr   c,$30F0
30e1: dd 34 10     inc  (ix+$10)
30e4: dd 7e 10     ld   a,(ix+$10)
30e7: dd a6 1c     and  (ix+$1c)
30ea: cc b1 2d     call z,$2DB1
30ed: cd 69 6b     call $6B69
30f0: 3a 11 71     ld   a,($7111)
30f3: 0f           rrca
30f4: e6 03        and  $03
30f6: c6 39        add  a,$39
30f8: 5f           ld   e,a
30f9: c3 2d 04     jp   $042D
30fc: 21 2a 70     ld   hl,$702A
30ff: cb 46        bit  0,(hl)
3101: cb c6        set  0,(hl)
3103: c8           ret  z
3104: cb 4e        bit  1,(hl)
3106: 28 15        jr   z,$311D
3108: dd 2a 2b 70  ld   ix,($702B)
310c: cd f6 0a     call $0AF6
310f: dd cb 08 6e  bit  5,(ix+$08)
3113: cc 48 31     call z,$3148
3116: dd 6e 1e     ld   l,(ix+$1e)
3119: dd 66 1f     ld   h,(ix+$1f)
311c: e9           jp   (hl)
311d: cb ce        set  1,(hl)
311f: 3a 29 70     ld   a,($7029)
3122: d6 96        sub  $96
3124: 11 f1 75     ld   de,$75F1
3127: cd 5c 2a     call $2A5C
312a: 2a 2b 70     ld   hl,($702B)
312d: 11 09 00     ld   de,$0009
3130: 19           add  hl,de
3131: 5d           ld   e,l
3132: 54           ld   d,h
3133: 13           inc  de
3134: 36 00        ld   (hl),$00
3136: cd de 09     call $09DE
3139: 13           inc  de
313a: ed a0        ldi
313c: dd 7e 1e     ld   a,(ix+$1e)
313f: dd 77 1b     ld   (ix+$1b),a
3142: 11 7c 31     ld   de,$317C
3145: c3 45 2a     jp   $2A45
3148: 3a ad 71     ld   a,($71AD)
314b: cb 77        bit  6,a
314d: 20 20        jr   nz,$316F
314f: dd 7e 05     ld   a,(ix+$05)
3152: fe dc        cp   $DC
3154: 30 04        jr   nc,$315A
3156: fe c4        cp   $C4
3158: 30 09        jr   nc,$3163
315a: dd 7e 07     ld   a,(ix+$07)
315d: fe dc        cp   $DC
315f: d0           ret  nc
3160: fe 9c        cp   $9C
3162: d8           ret  c
3163: dd 36 08 00  ld   (ix+$08),$00
3167: dd 7e 0f     ld   a,(ix+$0f)
316a: 06 08        ld   b,$08
316c: cd 7f 05     call $057F
316f: c1           pop  bc
3170: 3a 29 70     ld   a,($7029)
3173: cd 20 06     call $0620
3176: 21 05 72     ld   hl,$7205
3179: c3 17 2b     jp   $2B17
317c: 01 37 16     ld   bc,$1637
317f: 37           scf
3180: fc 31 fc     call m,$FC31
3183: 31 db 62     ld   sp,$62DB
3186: fe 62        cp   $62
3188: f1           pop  af
3189: 31 fd 31     ld   sp,$31FD
318c: 48           ld   c,b
318d: 39           add  hl,sp
318e: 53           ld   d,e
318f: 39           add  hl,sp
3190: 31 32 fc     ld   sp,$FC32
3193: 31 46 33     ld   sp,$3346
3196: 6a           ld   l,d
3197: 33           inc  sp
3198: e8           ret  pe
3199: 31 fc 31     ld   sp,$31FC
319c: 56           ld   d,(hl)
319d: 32 84 32     ld   ($3284),a
31a0: 31 32 bc     ld   sp,$BC32
31a3: 37           scf
31a4: e8           ret  pe
31a5: 33           inc  sp
31a6: fc 31 f1     call m,$F131
31a9: 33           inc  sp
31aa: 2d           dec  l
31ab: 03           inc  bc
31ac: 30 36        jr   nc,$31E4
31ae: 3d           dec  a
31af: 36 a8        ld   (hl),$A8
31b1: 36 b5        ld   (hl),$B5
31b3: 36 37        ld   (hl),$37
31b5: 63           ld   h,e
31b6: 5b           ld   e,e
31b7: 63           ld   h,e
31b8: fa 38 03     jp   m,$0338
31bb: 39           add  hl,sp
31bc: 3e 32        ld   a,$32
31be: fc 31 4a     call m,$4A31
31c1: 32 fc 31     ld   ($31FC),a
31c4: 10 34        djnz $31FA
31c6: 24           inc  h
31c7: 34           inc  (hl)
31c8: c5           push bc
31c9: 34           inc  (hl)
31ca: de 34        sbc  a,$34
31cc: c5           push bc
31cd: 34           inc  (hl)
31ce: de 34        sbc  a,$34
31d0: 61           ld   h,c
31d1: 37           scf
31d2: 85           add  a,l
31d3: 37           scf
31d4: ac           xor  h
31d5: 35           dec  (hl)
31d6: bd           cp   l
31d7: 35           dec  (hl)
31d8: 05           dec  b
31d9: 38 13        jr   c,$31EE
31db: 38 75        jr   c,$3252
31dd: 38 9f        jr   c,$317E
31df: 38 60        jr   c,$3241
31e1: 39           add  hl,sp
31e2: 6b           ld   l,e
31e3: 39           add  hl,sp
31e4: 96           sub  (hl)
31e5: 39           add  hl,sp
31e6: b6           or   (hl)
31e7: 39           add  hl,sp
31e8: dd 36 0d 20  ld   (ix+$0d),$20
31ec: dd 36 0e 10  ld   (ix+$0e),$10
31f0: c9           ret
31f1: dd 7e 1c     ld   a,(ix+$1c)
31f4: cb bf        res  7,a
31f6: dd 77 0d     ld   (ix+$0d),a
31f9: dd 77 0e     ld   (ix+$0e),a
31fc: c9           ret
31fd: dd 36 1b 03  ld   (ix+$1b),$03
3201: dd cb 1c 7e  bit  7,(ix+$1c)
3205: 20 11        jr   nz,$3218
3207: 3a d0 72     ld   a,($72D0)
320a: dd 96 07     sub  (ix+$07)
320d: 38 09        jr   c,$3218
320f: dd be 1c     cp   (ix+$1c)
3212: 38 04        jr   c,$3218
3214: dd 36 1b 01  ld   (ix+$1b),$01
3218: dd cb 08 76  bit  6,(ix+$08)
321c: c8           ret  z
321d: dd cb 08 b6  res  6,(ix+$08)
3221: 3a c9 72     ld   a,($72C9)
3224: fe 18        cp   $18
3226: d8           ret  c
3227: dd 6e 04     ld   l,(ix+$04)
322a: dd 66 05     ld   h,(ix+$05)
322d: 22 cd 72     ld   ($72CD),hl
3230: c9           ret
3231: dd 36 0b 20  ld   (ix+$0b),$20
3235: dd 36 0c 20  ld   (ix+$0c),$20
3239: dd 36 0e 0c  ld   (ix+$0e),$0C
323d: c9           ret
323e: dd 7e 1c     ld   a,(ix+$1c)
3241: dd 77 0b     ld   (ix+$0b),a
3244: d6 02        sub  $02
3246: dd 77 0c     ld   (ix+$0c),a
3249: c9           ret
324a: dd 7e 1c     ld   a,(ix+$1c)
324d: dd 77 0c     ld   (ix+$0c),a
3250: d6 03        sub  $03
3252: dd 77 0b     ld   (ix+$0b),a
3255: c9           ret
3256: dd 7e 1c     ld   a,(ix+$1c)
3259: 07           rlca
325a: 38 0e        jr   c,$326A
325c: 07           rlca
325d: 38 16        jr   c,$3275
325f: cf           rst  $08
3260: 3b           dec  sp
3261: 07           rlca
3262: 2b           dec  hl
3263: 20 0c        jr   nz,$3271
3265: 0a           ld   a,(bc)
3266: 0a           ld   a,(bc)
3267: 00           nop
3268: 00           nop
3269: c9           ret
326a: cf           rst  $08
326b: 00           nop
326c: 03           inc  bc
326d: 34           inc  (hl)
326e: 60           ld   h,b
326f: 08           ex   af,af'
3270: 08           ex   af,af'
3271: 08           ex   af,af'
3272: 01 00 c9     ld   bc,$C900
3275: cf           rst  $08
3276: 40           ld   b,b
3277: 01 1a 60     ld   bc,$601A
327a: 08           ex   af,af'
327b: 06 06        ld   b,$06
327d: 04           inc  b
327e: 00           nop
327f: dd 36 03 04  ld   (ix+$03),$04
3283: c9           ret
3284: dd cb 1c 76  bit  6,(ix+$1c)
3288: c2 e2 32     jp   nz,$32E2
328b: dd cb 08 fe  set  7,(ix+$08)
328f: 3a d0 72     ld   a,($72D0)
3292: d6 07        sub  $07
3294: dd 96 07     sub  (ix+$07)
3297: 30 04        jr   nc,$329D
3299: dd cb 08 be  res  7,(ix+$08)
329d: dd cb 1c 7e  bit  7,(ix+$1c)
32a1: c2 1b 33     jp   nz,$331B
32a4: dd cb 08 76  bit  6,(ix+$08)
32a8: 28 13        jr   z,$32BD
32aa: dd cb 08 b6  res  6,(ix+$08)
32ae: dd 7e 10     ld   a,(ix+$10)
32b1: 3c           inc  a
32b2: cb 77        bit  6,a
32b4: 3e 01        ld   a,$01
32b6: 20 02        jr   nz,$32BA
32b8: 3e ff        ld   a,$FF
32ba: 32 b0 72     ld   ($72B0),a
32bd: dd 7e 10     ld   a,(ix+$10)
32c0: dd 34 10     inc  (ix+$10)
32c3: cb 77        bit  6,a
32c5: 20 07        jr   nz,$32CE
32c7: dd 36 0a 0c  ld   (ix+$0a),$0C
32cb: c3 d2 32     jp   $32D2
32ce: dd 36 0a 04  ld   (ix+$0a),$04
32d2: cd 69 6b     call $6B69
32d5: 11 db 32     ld   de,$32DB
32d8: c3 36 04     jp   $0436
32db: f8           ret  m
32dc: 00           nop
32dd: 03           inc  bc
32de: 3b           dec  sp
32df: 3c           inc  a
32e0: 3d           dec  a
32e1: 80           add  a,b
32e2: dd cb 08 46  bit  0,(ix+$08)
32e6: 20 0a        jr   nz,$32F2
32e8: dd cb 08 76  bit  6,(ix+$08)
32ec: 28 1a        jr   z,$3308
32ee: dd cb 08 b6  res  6,(ix+$08)
32f2: dd 34 10     inc  (ix+$10)
32f5: dd 7e 10     ld   a,(ix+$10)
32f8: d6 10        sub  $10
32fa: 38 0c        jr   c,$3308
32fc: dd 36 08 01  ld   (ix+$08),$01
3300: fe 20        cp   $20
3302: cc 63 31     call z,$3163
3305: cd 69 6b     call $6B69
3308: 11 0e 33     ld   de,$330E
330b: c3 36 04     jp   $0436
330e: fc 00 03     call m,$0300
3311: 40           ld   b,b
3312: 41           ld   b,c
3313: 42           ld   b,d
3314: fc f8 03     call m,$03F8
3317: 43           ld   b,e
3318: 44           ld   b,h
3319: 45           ld   b,l
331a: 80           add  a,b
331b: dd cb 08 46  bit  0,(ix+$08)
331f: 28 06        jr   z,$3327
3321: dd 35 08     dec  (ix+$08)
3324: cd 69 6b     call $6B69
3327: 11 40 33     ld   de,$3340
332a: dd cb 08 76  bit  6,(ix+$08)
332e: ca 36 04     jp   z,$0436
3331: dd 34 08     inc  (ix+$08)
3334: dd cb 08 b6  res  6,(ix+$08)
3338: 21 b1 72     ld   hl,$72B1
333b: 35           dec  (hl)
333c: 35           dec  (hl)
333d: c3 36 04     jp   $0436
3340: fc 00 02     call m,$0200
3343: 39           add  hl,sp
3344: 3c           inc  a
3345: 80           add  a,b
3346: dd cb 1c 7e  bit  7,(ix+$1c)
334a: 28 0f        jr   z,$335B
334c: dd cb 1c be  res  7,(ix+$1c)
3350: cf           rst  $08
3351: 51           ld   d,c
3352: 03           inc  bc
3353: 32 20 00     ld   ($0020),a
3356: 07           rlca
3357: 07           rlca
3358: 04           inc  b
3359: 00           nop
335a: c9           ret
335b: cf           rst  $08
335c: 8c           adc  a,h
335d: 02           ld   (bc),a
335e: 05           dec  b
335f: 20 00        jr   nz,$3361
3361: 08           ex   af,af'
3362: 08           ex   af,af'
3363: 08           ex   af,af'
3364: 00           nop
3365: dd 36 03 04  ld   (ix+$03),$04
3369: c9           ret
336a: 3a c9 72     ld   a,($72C9)
336d: fe 18        cp   $18
336f: cc 6f 31     call z,$316F
3372: dd cb 08 46  bit  0,(ix+$08)
3376: 20 0d        jr   nz,$3385
3378: 3a 11 71     ld   a,($7111)
337b: e6 7f        and  $7F
337d: dd be 1c     cp   (ix+$1c)
3380: 20 19        jr   nz,$339B
3382: dd 34 08     inc  (ix+$08)
3385: dd 7e 10     ld   a,(ix+$10)
3388: cb 77        bit  6,a
338a: 20 0c        jr   nz,$3398
338c: e6 1f        and  $1F
338e: cc b1 2d     call z,$2DB1
3391: dd cb 10 46  bit  0,(ix+$10)
3395: c4 69 6b     call nz,$6B69
3398: dd 34 10     inc  (ix+$10)
339b: cd 2d 03     call $032D
339e: dd cb 08 76  bit  6,(ix+$08)
33a2: 20 05        jr   nz,$33A9
33a4: dd cb 08 8e  res  1,(ix+$08)
33a8: c9           ret
33a9: dd cb 08 b6  res  6,(ix+$08)
33ad: dd cb 08 4e  bit  1,(ix+$08)
33b1: 20 20        jr   nz,$33D3
33b3: dd cb 08 ce  set  1,(ix+$08)
33b7: 2a cf 72     ld   hl,($72CF)
33ba: 11 80 ff     ld   de,$FF80
33bd: dd 7e 10     ld   a,(ix+$10)
33c0: 3d           dec  a
33c1: cb 77        bit  6,a
33c3: c0           ret  nz
33c4: cb 47        bit  0,a
33c6: 28 07        jr   z,$33CF
33c8: cb 6f        bit  5,a
33ca: 20 07        jr   nz,$33D3
33cc: 11 00 ff     ld   de,$FF00
33cf: 19           add  hl,de
33d0: 22 cf 72     ld   ($72CF),hl
33d3: dd 7e 10     ld   a,(ix+$10)
33d6: cb 77        bit  6,a
33d8: c0           ret  nz
33d9: cb 47        bit  0,a
33db: c8           ret  z
33dc: cb 6f        bit  5,a
33de: 3e 01        ld   a,$01
33e0: 20 02        jr   nz,$33E4
33e2: 3e ff        ld   a,$FF
33e4: 32 b1 72     ld   ($72B1),a
33e7: c9           ret
33e8: dd 36 0d 0c  ld   (ix+$0d),$0C
33ec: dd 36 0e 0c  ld   (ix+$0e),$0C
33f0: c9           ret
33f1: dd 36 08 00  ld   (ix+$08),$00
33f5: dd 5e 1c     ld   e,(ix+$1c)
33f8: 16 00        ld   d,$00
33fa: 21 0a 34     ld   hl,$340A
33fd: 19           add  hl,de
33fe: 19           add  hl,de
33ff: 19           add  hl,de
3400: dd e5        push ix
3402: d1           pop  de
3403: ed a0        ldi
3405: ed a0        ldi
3407: ed a0        ldi
3409: c9           ret
340a: 40           ld   b,b
340b: 02           ld   (bc),a
340c: 05           dec  b
340d: bc           cp   h
340e: 02           ld   (bc),a
340f: 0c           inc  c
3410: cf           rst  $08
3411: 9a           sbc  a,d
3412: 02           ld   (bc),a
3413: 09           add  hl,bc
3414: a0           and  b
3415: 04           inc  b
3416: 02           ld   (bc),a
3417: 02           ld   (bc),a
3418: 00           nop
3419: 0c           inc  c
341a: dd cb 1c 46  bit  0,(ix+$1c)
341e: c8           ret  z
341f: dd 36 0a 0c  ld   (ix+$0a),$0C
3423: c9           ret
3424: 3a c9 72     ld   a,($72C9)
3427: fe 18        cp   $18
3429: cc 6f 31     call z,$316F
342c: 11 b3 34     ld   de,$34B3
342f: dd cb 08 76  bit  6,(ix+$08)
3433: ca 88 34     jp   z,$3488
3436: 3a 11 71     ld   a,($7111)
3439: cb 57        bit  2,a
343b: 28 03        jr   z,$3440
343d: 11 bc 34     ld   de,$34BC
3440: cd 36 04     call $0436
3443: dd cb 08 b6  res  6,(ix+$08)
3447: dd cb 08 46  bit  0,(ix+$08)
344b: 28 21        jr   z,$346E
344d: 3a ad 72     ld   a,($72AD)
3450: cb 4f        bit  1,a
3452: 20 15        jr   nz,$3469
3454: cd 69 6b     call $6B69
3457: dd cb 1c 46  bit  0,(ix+$1c)
345b: 20 06        jr   nz,$3463
345d: 3e 03        ld   a,$03
345f: 32 b0 72     ld   ($72B0),a
3462: c9           ret
3463: 3e fd        ld   a,$FD
3465: 32 b0 72     ld   ($72B0),a
3468: c9           ret
3469: dd 36 08 02  ld   (ix+$08),$02
346d: c9           ret
346e: dd 34 08     inc  (ix+$08)
3471: dd 6e 04     ld   l,(ix+$04)
3474: dd 66 05     ld   h,(ix+$05)
3477: 22 cd 72     ld   ($72CD),hl
347a: dd 6e 06     ld   l,(ix+$06)
347d: dd 66 07     ld   h,(ix+$07)
3480: 11 00 f2     ld   de,$F200
3483: 19           add  hl,de
3484: 22 cf 72     ld   ($72CF),hl
3487: c9           ret
3488: dd cb 08 4e  bit  1,(ix+$08)
348c: ca 36 04     jp   z,$0436
348f: 3a d1 72     ld   a,($72D1)
3492: e6 2f        and  $2F
3494: 28 07        jr   z,$349D
3496: dd 36 08 80  ld   (ix+$08),$80
349a: c3 36 04     jp   $0436
349d: dd cb 1c 46  bit  0,(ix+$1c)
34a1: 20 08        jr   nz,$34AB
34a3: 3e 02        ld   a,$02
34a5: 32 b0 72     ld   ($72B0),a
34a8: c3 36 04     jp   $0436
34ab: 3e fe        ld   a,$FE
34ad: 32 b0 72     ld   ($72B0),a
34b0: c3 36 04     jp   $0436
34b3: 00           nop
34b4: 04           inc  b
34b5: 01 9a 00     ld   bc,$009A
34b8: fc 01 9b     call m,$9B01
34bb: 80           add  a,b
34bc: 00           nop
34bd: 04           inc  b
34be: 01 9c 00     ld   bc,$009C
34c1: fc 01 9d     call m,$9D01
34c4: 80           add  a,b
34c5: cf           rst  $08
34c6: de 03        sbc  a,$03
34c8: 15           dec  d
34c9: 00           nop
34ca: 00           nop
34cb: 03           inc  bc
34cc: 05           dec  b
34cd: 08           ex   af,af'
34ce: 08           ex   af,af'
34cf: dd 36 03 04  ld   (ix+$03),$04
34d3: dd 7e 1b     ld   a,(ix+$1b)
34d6: fe 14        cp   $14
34d8: c0           ret  nz
34d9: dd 36 02 17  ld   (ix+$02),$17
34dd: c9           ret
34de: dd cb 1c 7e  bit  7,(ix+$1c)
34e2: 28 29        jr   z,$350D
34e4: dd cb 08 4e  bit  1,(ix+$08)
34e8: c2 84 35     jp   nz,$3584
34eb: 3a bd 71     ld   a,($71BD)
34ee: cb 77        bit  6,a
34f0: c2 02 2c     jp   nz,$2C02
34f3: 3a ce 72     ld   a,($72CE)
34f6: d6 10        sub  $10
34f8: dd be 05     cp   (ix+$05)
34fb: 38 57        jr   c,$3554
34fd: dd cb 08 ce  set  1,(ix+$08)
3501: dd 36 0a 08  ld   (ix+$0a),$08
3505: 3e 11        ld   a,$11
3507: cd 27 0b     call $0B27
350a: c3 84 35     jp   $3584
350d: dd cb 08 46  bit  0,(ix+$08)
3511: 20 34        jr   nz,$3547
3513: dd cb 08 76  bit  6,(ix+$08)
3517: 28 5a        jr   z,$3573
3519: dd cb 08 b6  res  6,(ix+$08)
351d: 21 bc 71     ld   hl,$71BC
3520: dd 7e 1b     ld   a,(ix+$1b)
3523: fe 14        cp   $14
3525: 28 05        jr   z,$352C
3527: cb 5e        bit  3,(hl)
3529: c3 2e 35     jp   $352E
352c: cb 66        bit  4,(hl)
352e: 28 24        jr   z,$3554
3530: dd 34 08     inc  (ix+$08)
3533: 3e 11        ld   a,$11
3535: cd 27 0b     call $0B27
3538: 21 bc 71     ld   hl,$71BC
353b: cb 9e        res  3,(hl)
353d: cb a6        res  4,(hl)
353f: cd 0a 0d     call $0D0A
3542: 21 d8 72     ld   hl,$72D8
3545: cb ee        set  5,(hl)
3547: dd 34 10     inc  (ix+$10)
354a: dd 7e 10     ld   a,(ix+$10)
354d: fe 40        cp   $40
354f: 28 09        jr   z,$355A
3551: cd 69 6b     call $6B69
3554: 11 a3 35     ld   de,$35A3
3557: c3 36 04     jp   $0436
355a: 21 d8 72     ld   hl,$72D8
355d: cb ae        res  5,(hl)
355f: dd cb 1c 46  bit  0,(ix+$1c)
3563: ca 02 2c     jp   z,$2C02
3566: dd cb 1c fe  set  7,(ix+$1c)
356a: dd 36 08 80  ld   (ix+$08),$80
356e: dd 36 10 00  ld   (ix+$10),$00
3572: c9           ret
3573: dd 7e 1b     ld   a,(ix+$1b)
3576: fe 14        cp   $14
3578: 28 da        jr   z,$3554
357a: 3a d8 72     ld   a,($72D8)
357d: cb 6f        bit  5,a
357f: 28 d3        jr   z,$3554
3581: c3 30 35     jp   $3530
3584: dd 34 10     inc  (ix+$10)
3587: dd 7e 10     ld   a,(ix+$10)
358a: fe 40        cp   $40
358c: 28 06        jr   z,$3594
358e: cd 69 6b     call $6B69
3591: c3 54 35     jp   $3554
3594: dd 36 0a 00  ld   (ix+$0a),$00
3598: dd 36 10 00  ld   (ix+$10),$00
359c: dd cb 1c be  res  7,(ix+$1c)
35a0: c3 54 35     jp   $3554
35a3: 00           nop
35a4: 00           nop
35a5: 01 df 00     ld   bc,$00DF
35a8: f8           ret  m
35a9: 01 e0 80     ld   bc,$80E0
35ac: cf           rst  $08
35ad: 68           ld   l,b
35ae: 03           inc  bc
35af: 23           inc  hl
35b0: 00           nop
35b1: 00           nop
35b2: 02           ld   (bc),a
35b3: 02           ld   (bc),a
35b4: 00           nop
35b5: 18 dd        jr   $3594
35b7: 35           dec  (hl)
35b8: 05           dec  b
35b9: dd 35 05     dec  (ix+$05)
35bc: c9           ret
35bd: dd 7e 10     ld   a,(ix+$10)
35c0: dd 34 10     inc  (ix+$10)
35c3: e6 7f        and  $7F
35c5: fe 20        cp   $20
35c7: 38 12        jr   c,$35DB
35c9: fe 40        cp   $40
35cb: 38 11        jr   c,$35DE
35cd: fe 50        cp   $50
35cf: 38 04        jr   c,$35D5
35d1: fe 60        cp   $60
35d3: 38 06        jr   c,$35DB
35d5: dd 35 07     dec  (ix+$07)
35d8: c3 de 35     jp   $35DE
35db: dd 34 07     inc  (ix+$07)
35de: dd 7e 10     ld   a,(ix+$10)
35e1: 0f           rrca
35e2: e6 02        and  $02
35e4: 5f           ld   e,a
35e5: 16 00        ld   d,$00
35e7: 21 02 36     ld   hl,$3602
35ea: 19           add  hl,de
35eb: 5e           ld   e,(hl)
35ec: 23           inc  hl
35ed: 56           ld   d,(hl)
35ee: dd cb 10 5e  bit  3,(ix+$10)
35f2: 20 07        jr   nz,$35FB
35f4: dd cb 03 86  res  0,(ix+$03)
35f8: c3 36 04     jp   $0436
35fb: dd cb 03 c6  set  0,(ix+$03)
35ff: c3 36 04     jp   $0436
3602: 06 36        ld   b,$36
3604: 1b           dec  de
3605: 36 fc        ld   (hl),$FC
3607: 04           inc  b
3608: 02           ld   (bc),a
3609: 68           ld   l,b
360a: 69           ld   l,c
360b: fc fc 02     call m,$02FC
360e: 6a           ld   l,d
360f: 6b           ld   l,e
3610: fc f4 02     call m,$02F4
3613: 6c           ld   l,h
3614: 6d           ld   l,l
3615: fc ec 02     call m,$02EC
3618: 6c           ld   l,h
3619: 6d           ld   l,l
361a: 80           add  a,b
361b: fc 04 02     call m,$0204
361e: 6e           ld   l,(hl)
361f: 6f           ld   l,a
3620: fc fc 02     call m,$02FC
3623: 70           ld   (hl),b
3624: 71           ld   (hl),c
3625: fc f4 02     call m,$02F4
3628: 72           ld   (hl),d
3629: 73           ld   (hl),e
362a: fc ec 02     call m,$02EC
362d: 72           ld   (hl),d
362e: 73           ld   (hl),e
362f: 80           add  a,b
3630: e7           rst  $20
3631: 24           inc  h
3632: 07           rlca
3633: 28 dd        jr   z,$3612
3635: 36 09        ld   (hl),$09
3637: 20 dd        jr   nz,$3616
3639: 36 0e        ld   (hl),$0E
363b: 0a           ld   a,(bc)
363c: c9           ret
363d: dd 34 10     inc  (ix+$10)
3640: dd cb 08 76  bit  6,(ix+$08)
3644: 28 33        jr   z,$3679
3646: dd cb 08 b6  res  6,(ix+$08)
364a: dd cb 08 46  bit  0,(ix+$08)
364e: 20 14        jr   nz,$3664
3650: dd 34 08     inc  (ix+$08)
3653: dd 6e 04     ld   l,(ix+$04)
3656: dd 66 05     ld   h,(ix+$05)
3659: 22 cd 72     ld   ($72CD),hl
365c: dd 7e 07     ld   a,(ix+$07)
365f: d6 0e        sub  $0E
3661: 32 d0 72     ld   ($72D0),a
3664: dd 7e 10     ld   a,(ix+$10)
3667: 3c           inc  a
3668: cb 7f        bit  7,a
366a: 20 05        jr   nz,$3671
366c: 3e 01        ld   a,$01
366e: c3 73 36     jp   $3673
3671: 3e ff        ld   a,$FF
3673: 32 b1 72     ld   ($72B1),a
3676: c3 7d 36     jp   $367D
3679: dd cb 08 86  res  0,(ix+$08)
367d: dd cb 10 7e  bit  7,(ix+$10)
3681: 20 04        jr   nz,$3687
3683: af           xor  a
3684: c3 89 36     jp   $3689
3687: 3e 08        ld   a,$08
3689: dd 77 0a     ld   (ix+$0a),a
368c: cd 69 6b     call $6B69
368f: 3a 11 71     ld   a,($7111)
3692: 0f           rrca
3693: 0f           rrca
3694: e6 03        and  $03
3696: 6f           ld   l,a
3697: 26 00        ld   h,$00
3699: 11 a4 36     ld   de,$36A4
369c: 19           add  hl,de
369d: 7e           ld   a,(hl)
369e: dd 77 00     ld   (ix+$00),a
36a1: c3 2d 03     jp   $032D
36a4: 24           inc  h
36a5: 28 2c        jr   z,$36D3
36a7: 28 e7        jr   z,$3690
36a9: 30 07        jr   nc,$36B2
36ab: 29           add  hl,hl
36ac: dd 36 10 00  ld   (ix+$10),$00
36b0: dd 36 08 00  ld   (ix+$08),$00
36b4: c9           ret
36b5: dd 7e 10     ld   a,(ix+$10)
36b8: dd 34 10     inc  (ix+$10)
36bb: cb 7f        bit  7,a
36bd: 3e 0c        ld   a,$0C
36bf: 28 02        jr   z,$36C3
36c1: 3e 04        ld   a,$04
36c3: dd 77 0a     ld   (ix+$0a),a
36c6: cd 69 6b     call $6B69
36c9: dd 7e 10     ld   a,(ix+$10)
36cc: e6 7f        and  $7F
36ce: fe 78        cp   $78
36d0: 28 0f        jr   z,$36E1
36d2: fe 7a        cp   $7A
36d4: 28 12        jr   z,$36E8
36d6: fe 7c        cp   $7C
36d8: 28 07        jr   z,$36E1
36da: fe 7e        cp   $7E
36dc: 28 0a        jr   z,$36E8
36de: c3 ec 36     jp   $36EC
36e1: dd 36 02 0f  ld   (ix+$02),$0F
36e5: c3 ec 36     jp   $36EC
36e8: dd 36 02 29  ld   (ix+$02),$29
36ec: 11 f2 36     ld   de,$36F2
36ef: c3 36 04     jp   $0436
36f2: f4 04 04     call p,$0404
36f5: 30 31        jr   nc,$3728
36f7: 32 33 f4     ld   ($F433),a
36fa: fc 04 34     call m,$3404
36fd: 35           dec  (hl)
36fe: 36 37        ld   (hl),$37
3700: 80           add  a,b
3701: dd 36 08 00  ld   (ix+$08),$00
3705: e7           rst  $20
3706: fa 01 00     jp   m,$0001
3709: dd 36 0d 20  ld   (ix+$0d),$20
370d: dd 36 0e 20  ld   (ix+$0e),$20
3711: dd 36 10 00  ld   (ix+$10),$00
3715: c9           ret
3716: dd 7e 10     ld   a,(ix+$10)
3719: dd 34 10     inc  (ix+$10)
371c: cb 7f        bit  7,a
371e: 3e 0c        ld   a,$0C
3720: 28 02        jr   z,$3724
3722: 3e 04        ld   a,$04
3724: dd 77 0a     ld   (ix+$0a),a
3727: cd 69 6b     call $6B69
372a: dd cb 08 7e  bit  7,(ix+$08)
372e: 20 20        jr   nz,$3750
3730: dd 7e 10     ld   a,(ix+$10)
3733: e6 7f        and  $7F
3735: c0           ret  nz
3736: dd 36 08 80  ld   (ix+$08),$80
373a: dd 36 11 02  ld   (ix+$11),$02
373e: 3e 13        ld   a,$13
3740: cd 27 0b     call $0B27
3743: dd 7e 11     ld   a,(ix+$11)
3746: c6 04        add  a,$04
3748: dd 77 02     ld   (ix+$02),a
374b: 1e 43        ld   e,$43
374d: c3 2d 04     jp   $042D
3750: dd 35 11     dec  (ix+$11)
3753: 20 ee        jr   nz,$3743
3755: dd 36 08 00  ld   (ix+$08),$00
3759: dd 7e 0f     ld   a,(ix+$0f)
375c: 06 08        ld   b,$08
375e: c3 7f 05     jp   $057F
3761: dd 36 01 00  ld   (ix+$01),$00
3765: dd 36 0b 02  ld   (ix+$0b),$02
3769: dd 36 0c 02  ld   (ix+$0c),$02
376d: dd 36 0d 04  ld   (ix+$0d),$04
3771: dd 36 0e 04  ld   (ix+$0e),$04
3775: dd cb 1c 46  bit  0,(ix+$1c)
3779: 20 05        jr   nz,$3780
377b: dd 36 02 19  ld   (ix+$02),$19
377f: c9           ret
3780: dd 36 02 18  ld   (ix+$02),$18
3784: c9           ret
3785: 11 b3 37     ld   de,$37B3
3788: dd cb 08 76  bit  6,(ix+$08)
378c: ca 36 04     jp   z,$0436
378f: 3e 0b        ld   a,$0B
3791: cd 27 0b     call $0B27
3794: 11 00 01     ld   de,$0100
3797: cd e9 05     call $05E9
379a: 21 bc 71     ld   hl,$71BC
379d: dd cb 1c 46  bit  0,(ix+$1c)
37a1: 20 08        jr   nz,$37AB
37a3: cb de        set  3,(hl)
37a5: cd 0a 0d     call $0D0A
37a8: cd 63 31     call $3163
37ab: cb e6        set  4,(hl)
37ad: cd 0a 0d     call $0D0A
37b0: c3 33 3a     jp   $3A33
37b3: 00           nop
37b4: 04           inc  b
37b5: 01 fe 00     ld   bc,$00FE
37b8: fc 01 ff     call m,$FF01
37bb: 80           add  a,b
37bc: dd 7e 10     ld   a,(ix+$10)
37bf: dd 34 10     inc  (ix+$10)
37c2: e6 1f        and  $1F
37c4: fe 1f        cp   $1F
37c6: ca ed 37     jp   z,$37ED
37c9: d0           ret  nc
37ca: dd 6e 0f     ld   l,(ix+$0f)
37cd: 26 00        ld   h,$00
37cf: 29           add  hl,hl
37d0: 06 07        ld   b,$07
37d2: 11 2c 04     ld   de,$042C
37d5: 0f           rrca
37d6: 0f           rrca
37d7: 0f           rrca
37d8: e6 03        and  $03
37da: c6 a0        add  a,$A0
37dc: 4f           ld   c,a
37dd: d9           exx
37de: 11 00 0e     ld   de,$0E00
37e1: dd 7e 09     ld   a,(ix+$09)
37e4: dd 86 05     add  a,(ix+$05)
37e7: 47           ld   b,a
37e8: 0e 00        ld   c,$00
37ea: c3 92 03     jp   $0392
37ed: ed 5f        ld   a,r
37ef: 47           ld   b,a
37f0: 3a c0 71     ld   a,($71C0)
37f3: 4f           ld   c,a
37f4: 3a ad 72     ld   a,($72AD)
37f7: 80           add  a,b
37f8: 81           add  a,c
37f9: e6 0f        and  $0F
37fb: 87           add  a,a
37fc: 87           add  a,a
37fd: d6 1e        sub  $1E
37ff: dd 77 09     ld   (ix+$09),a
3802: c3 7a 05     jp   $057A
3805: dd cb 1c 46  bit  0,(ix+$1c)
3809: c0           ret  nz
380a: dd 36 08 00  ld   (ix+$08),$00
380e: dd 36 09 20  ld   (ix+$09),$20
3812: c9           ret
3813: dd cb 1c 46  bit  0,(ix+$1c)
3817: c2 59 38     jp   nz,$3859
381a: dd cb 08 4e  bit  1,(ix+$08)
381e: 20 19        jr   nz,$3839
3820: dd cb 08 46  bit  0,(ix+$08)
3824: 20 0c        jr   nz,$3832
3826: 3a d0 72     ld   a,($72D0)
3829: e6 fe        and  $FE
382b: dd be 07     cp   (ix+$07)
382e: c0           ret  nz
382f: dd 34 08     inc  (ix+$08)
3832: dd 35 09     dec  (ix+$09)
3835: c0           ret  nz
3836: dd 34 08     inc  (ix+$08)
3839: dd 7e 10     ld   a,(ix+$10)
383c: dd 34 10     inc  (ix+$10)
383f: fe ff        cp   $FF
3841: ca 02 2c     jp   z,$2C02
3844: e6 0f        and  $0F
3846: c0           ret  nz
3847: 06 11        ld   b,$11
3849: 0e 01        ld   c,$01
384b: 3e 04        ld   a,$04
384d: cd f9 05     call $05F9
3850: 06 11        ld   b,$11
3852: 0e 02        ld   c,$02
3854: 3e 04        ld   a,$04
3856: c3 f9 05     jp   $05F9
3859: dd cb 08 76  bit  6,(ix+$08)
385d: c8           ret  z
385e: dd cb 08 b6  res  6,(ix+$08)
3862: dd 7e 10     ld   a,(ix+$10)
3865: dd 34 10     inc  (ix+$10)
3868: e6 3f        and  $3F
386a: c0           ret  nz
386b: 3e 04        ld   a,$04
386d: 06 15        ld   b,$15
386f: dd 4e 05     ld   c,(ix+$05)
3872: c3 f9 05     jp   $05F9
3875: 3a f9 72     ld   a,($72F9)
3878: cb 3f        srl  a
387a: fe 10        cp   $10
387c: 38 02        jr   c,$3880
387e: 3e 10        ld   a,$10
3880: c6 96        add  a,$96
3882: 47           ld   b,a
3883: 3a 29 70     ld   a,($7029)
3886: b8           cp   b
3887: d2 20 06     jp   nc,$0620
388a: e7           rst  $20
388b: f1           pop  af
388c: 02           ld   (bc),a
388d: 13           inc  de
388e: dd 36 08 80  ld   (ix+$08),$80
3892: dd 36 05 70  ld   (ix+$05),$70
3896: 3a f0 72     ld   a,($72F0)
3899: d6 06        sub  $06
389b: dd 77 07     ld   (ix+$07),a
389e: c9           ret
389f: dd cb 08 76  bit  6,(ix+$08)
38a3: c2 02 2c     jp   nz,$2C02
38a6: dd 7e 10     ld   a,(ix+$10)
38a9: dd 34 10     inc  (ix+$10)
38ac: fe 20        cp   $20
38ae: 30 31        jr   nc,$38E1
38b0: 5f           ld   e,a
38b1: 16 00        ld   d,$00
38b3: 21 6e 67     ld   hl,$676E
38b6: 19           add  hl,de
38b7: 5a           ld   e,d
38b8: 56           ld   d,(hl)
38b9: cb 2a        sra  d
38bb: cb 1b        rr   e
38bd: dd 6e 06     ld   l,(ix+$06)
38c0: dd 66 07     ld   h,(ix+$07)
38c3: 19           add  hl,de
38c4: dd 75 06     ld   (ix+$06),l
38c7: dd 74 07     ld   (ix+$07),h
38ca: dd 6e 1c     ld   l,(ix+$1c)
38cd: 26 ff        ld   h,$FF
38cf: 29           add  hl,hl
38d0: 29           add  hl,hl
38d1: dd 5e 04     ld   e,(ix+$04)
38d4: dd 56 05     ld   d,(ix+$05)
38d7: 19           add  hl,de
38d8: dd 75 04     ld   (ix+$04),l
38db: dd 74 05     ld   (ix+$05),h
38de: c3 ec 38     jp   $38EC
38e1: dd 7e 07     ld   a,(ix+$07)
38e4: fe 20        cp   $20
38e6: da 02 2c     jp   c,$2C02
38e9: dd 35 07     dec  (ix+$07)
38ec: 3a 11 71     ld   a,($7111)
38ef: 0f           rrca
38f0: e6 01        and  $01
38f2: c6 f1        add  a,$F1
38f4: dd 77 00     ld   (ix+$00),a
38f7: c3 fa 04     jp   $04FA
38fa: dd 36 0b 08  ld   (ix+$0b),$08
38fe: dd 36 0c 08  ld   (ix+$0c),$08
3902: c9           ret
3903: 3a d0 72     ld   a,($72D0)
3906: dd be 07     cp   (ix+$07)
3909: d8           ret  c
390a: dd 7e 10     ld   a,(ix+$10)
390d: dd 34 10     inc  (ix+$10)
3910: e6 7f        and  $7F
3912: fe 60        cp   $60
3914: d0           ret  nc
3915: e6 1f        and  $1F
3917: c0           ret  nz
3918: 3e 04        ld   a,$04
391a: 06 17        ld   b,$17
391c: cd f9 05     call $05F9
391f: d8           ret  c
3920: d6 84        sub  $84
3922: 6f           ld   l,a
3923: 26 00        ld   h,$00
3925: 29           add  hl,hl
3926: 29           add  hl,hl
3927: 29           add  hl,hl
3928: 29           add  hl,hl
3929: 29           add  hl,hl
392a: 11 ed 72     ld   de,$72ED
392d: 19           add  hl,de
392e: dd 7e 04     ld   a,(ix+$04)
3931: 77           ld   (hl),a
3932: 23           inc  hl
3933: dd 7e 05     ld   a,(ix+$05)
3936: c6 04        add  a,$04
3938: dd cb 10 6e  bit  5,(ix+$10)
393c: 20 02        jr   nz,$3940
393e: d6 08        sub  $08
3940: 77           ld   (hl),a
3941: 23           inc  hl
3942: 23           inc  hl
3943: dd 7e 07     ld   a,(ix+$07)
3946: 77           ld   (hl),a
3947: c9           ret
3948: cf           rst  $08
3949: e4 03 16     call po,$1603
394c: 00           nop
394d: 00           nop
394e: 08           ex   af,af'
394f: 08           ex   af,af'
3950: 00           nop
3951: 00           nop
3952: c9           ret
3953: 3a 11 71     ld   a,($7111)
3956: e6 04        and  $04
3958: c6 e4        add  a,$E4
395a: dd 77 00     ld   (ix+$00),a
395d: c3 2d 03     jp   $032D
3960: cf           rst  $08
3961: e8           ret  pe
3962: 07           rlca
3963: 01 00 00     ld   bc,$0000
3966: 00           nop
3967: 00           nop
3968: 04           inc  b
3969: 04           inc  b
396a: c9           ret
396b: dd 36 08 00  ld   (ix+$08),$00
396f: 3a 11 71     ld   a,($7111)
3972: 0f           rrca
3973: 0f           rrca
3974: cb 5f        bit  3,a
3976: 20 16        jr   nz,$398E
3978: 47           ld   b,a
3979: e6 06        and  $06
397b: 28 08        jr   z,$3985
397d: c6 02        add  a,$02
397f: 28 04        jr   z,$3985
3981: dd 36 08 80  ld   (ix+$08),$80
3985: 78           ld   a,b
3986: e6 07        and  $07
3988: c6 30        add  a,$30
398a: 5f           ld   e,a
398b: c3 2d 04     jp   $042D
398e: 06 03        ld   b,$03
3990: dd 7e 0f     ld   a,(ix+$0f)
3993: c3 7f 05     jp   $057F
3996: e7           rst  $20
3997: c0           ret  nz
3998: 06 04        ld   b,$04
399a: dd 36 05 80  ld   (ix+$05),$80
399e: dd 36 07 27  ld   (ix+$07),$27
39a2: dd 36 09 07  ld   (ix+$09),$07
39a6: dd 7e 1c     ld   a,(ix+$1c)
39a9: 87           add  a,a
39aa: 87           add  a,a
39ab: d6 24        sub  $24
39ad: e6 7c        and  $7C
39af: dd 77 0a     ld   (ix+$0a),a
39b2: dd 36 10 20  ld   (ix+$10),$20
39b6: dd 35 10     dec  (ix+$10)
39b9: ca 02 2c     jp   z,$2C02
39bc: 3a 11 71     ld   a,($7111)
39bf: 47           ld   b,a
39c0: 3a 29 70     ld   a,($7029)
39c3: 80           add  a,b
39c4: e6 07        and  $07
39c6: c6 c0        add  a,$C0
39c8: dd 77 00     ld   (ix+$00),a
39cb: cd 23 0a     call $0A23
39ce: c3 fa 04     jp   $04FA
39d1: 21 2a 70     ld   hl,$702A
39d4: cb 46        bit  0,(hl)
39d6: 28 11        jr   z,$39E9
39d8: dd 2a 2b 70  ld   ix,($702B)
39dc: cd f6 0a     call $0AF6
39df: cd fb 39     call $39FB
39e2: dd 6e 1e     ld   l,(ix+$1e)
39e5: dd 66 1f     ld   h,(ix+$1f)
39e8: e9           jp   (hl)
39e9: 34           inc  (hl)
39ea: 3a 29 70     ld   a,($7029)
39ed: d6 90        sub  $90
39ef: 11 31 75     ld   de,$7531
39f2: cd 5c 2a     call $2A5C
39f5: 11 40 3a     ld   de,$3A40
39f8: c3 45 2a     jp   $2A45
39fb: 3a ad 71     ld   a,($71AD)
39fe: cb 77        bit  6,a
3a00: 20 1b        jr   nz,$3A1D
3a02: dd 7e 05     ld   a,(ix+$05)
3a05: fe dc        cp   $DC
3a07: 30 04        jr   nc,$3A0D
3a09: fe c4        cp   $C4
3a0b: 30 09        jr   nc,$3A16
3a0d: dd 7e 07     ld   a,(ix+$07)
3a10: fe dc        cp   $DC
3a12: d0           ret  nc
3a13: fe 9c        cp   $9C
3a15: d8           ret  c
3a16: dd 36 08 00  ld   (ix+$08),$00
3a1a: cd 72 05     call $0572
3a1d: c1           pop  bc
3a1e: 3a 29 70     ld   a,($7029)
3a21: cd 20 06     call $0620
3a24: 21 f9 71     ld   hl,$71F9
3a27: c3 17 2b     jp   $2B17
3a2a: 3e 10        ld   a,$10
3a2c: cd 9f 0c     call $0C9F
3a2f: af           xor  a
3a30: 32 cb 72     ld   ($72CB),a
3a33: dd 36 08 00  ld   (ix+$08),$00
3a37: cd 72 05     call $0572
3a3a: 3a 29 70     ld   a,($7029)
3a3d: c3 20 06     jp   $0620
3a40: 3d           dec  a
3a41: 3c           inc  a
3a42: 7e           ld   a,(hl)
3a43: 3a df 3a     ld   a,($3ADF)
3a46: e9           jp   (hl)
3a47: 3a 93 3a     ld   a,($3A93)
3a4a: 9d           sbc  a,l
3a4b: 3a 12 3b     ld   a,($3B12)
3a4e: 21 3b d6     ld   hl,$D63B
3a51: 3c           inc  a
3a52: e0           ret  po
3a53: 3c           inc  a
3a54: f8           ret  m
3a55: 3c           inc  a
3a56: 02           ld   (bc),a
3a57: 3d           dec  a
3a58: 1f           rra
3a59: 3d           dec  a
3a5a: 29           add  hl,hl
3a5b: 3d           dec  a
3a5c: a2           and  d
3a5d: 6b           ld   l,e
3a5e: a7           and  a
3a5f: 6b           ld   l,e
3a60: ce 6b        adc  a,$6B
3a62: ec 6b 1e     call pe,$1E6B
3a65: 6c           ld   l,h
3a66: 23           inc  hl
3a67: 6c           ld   l,h
3a68: 2e 6c        ld   l,$6C
3a6a: 33           inc  sp
3a6b: 6c           ld   l,h
3a6c: 0a           ld   a,(bc)
3a6d: 3b           dec  sp
3a6e: cf           rst  $08
3a6f: 3b           dec  sp
3a70: 39           add  hl,sp
3a71: 6c           ld   l,h
3a72: 3e 6c        ld   a,$6C
3a74: cf           rst  $08
3a75: 14           inc  d
3a76: 03           inc  bc
3a77: 35           dec  (hl)
3a78: 00           nop
3a79: 00           nop
3a7a: 02           ld   (bc),a
3a7b: 02           ld   (bc),a
3a7c: 02           ld   (bc),a
3a7d: 02           ld   (bc),a
3a7e: dd cb 08 76  bit  6,(ix+$08)
3a82: ca fa 04     jp   z,$04FA
3a85: 3e 0a        ld   a,$0A
3a87: cd 27 0b     call $0B27
3a8a: 11 05 00     ld   de,$0005
3a8d: cd d7 05     call $05D7
3a90: c3 33 3a     jp   $3A33
3a93: cf           rst  $08
3a94: 64           ld   h,h
3a95: 02           ld   (bc),a
3a96: 18 00        jr   $3A98
3a98: 00           nop
3a99: 02           ld   (bc),a
3a9a: 02           ld   (bc),a
3a9b: 02           ld   (bc),a
3a9c: 02           ld   (bc),a
3a9d: 3a 11 71     ld   a,($7111)
3aa0: e6 04        and  $04
3aa2: c6 64        add  a,$64
3aa4: dd 77 00     ld   (ix+$00),a
3aa7: dd cb 08 76  bit  6,(ix+$08)
3aab: ca 2d 03     jp   z,$032D
3aae: fd 21 09 75  ld   iy,$7509
3ab2: 21 bc 71     ld   hl,$71BC
3ab5: cb 56        bit  2,(hl)
3ab7: cb d6        set  2,(hl)
3ab9: 28 0c        jr   z,$3AC7
3abb: 23           inc  hl
3abc: cb 56        bit  2,(hl)
3abe: cb d6        set  2,(hl)
3ac0: c2 4a 3d     jp   nz,$3D4A
3ac3: fd 21 1d 75  ld   iy,$751D
3ac7: fd 36 08 80  ld   (iy+$08),$80
3acb: dd 7e 07     ld   a,(ix+$07)
3ace: fd 77 07     ld   (iy+$07),a
3ad1: dd 7e 05     ld   a,(ix+$05)
3ad4: fd 77 05     ld   (iy+$05),a
3ad7: 3e 0b        ld   a,$0B
3ad9: cd 27 0b     call $0B27
3adc: c3 33 3a     jp   $3A33
3adf: cf           rst  $08
3ae0: e8           ret  pe
3ae1: 04           inc  b
3ae2: 03           inc  bc
3ae3: 00           nop
3ae4: 00           nop
3ae5: 06 06        ld   b,$06
3ae7: 02           ld   (bc),a
3ae8: 04           inc  b
3ae9: dd cb 08 76  bit  6,(ix+$08)
3aed: 20 0d        jr   nz,$3AFC
3aef: 3a 11 71     ld   a,($7111)
3af2: e6 04        and  $04
3af4: c6 e8        add  a,$E8
3af6: dd 77 00     ld   (ix+$00),a
3af9: c3 2d 03     jp   $032D
3afc: 11 20 00     ld   de,$0020
3aff: cd d7 05     call $05D7
3b02: 3e 0b        ld   a,$0B
3b04: cd 27 0b     call $0B27
3b07: c3 33 3a     jp   $3A33
3b0a: 3a bd 71     ld   a,($71BD)
3b0d: cb 5f        bit  3,a
3b0f: c2 32 3c     jp   nz,$3C32
3b12: cf           rst  $08
3b13: e8           ret  pe
3b14: 02           ld   (bc),a
3b15: 12           ld   (de),a
3b16: 20 04        jr   nz,$3B1C
3b18: 08           ex   af,af'
3b19: 14           inc  d
3b1a: 08           ex   af,af'
3b1b: 08           ex   af,af'
3b1c: dd 36 10 00  ld   (ix+$10),$00
3b20: c9           ret
3b21: cd 2d 03     call $032D
3b24: dd cb 10 4e  bit  1,(ix+$10)
3b28: c2 7f 3b     jp   nz,$3B7F
3b2b: dd cb 08 76  bit  6,(ix+$08)
3b2f: c8           ret  z
3b30: dd cb 10 46  bit  0,(ix+$10)
3b34: c2 5f 3b     jp   nz,$3B5F
3b37: ef           rst  $28
3b38: 2a 2a 84     ld   hl,($842A)
3b3b: 3a bd 71     ld   a,($71BD)
3b3e: 07           rlca
3b3f: 30 09        jr   nc,$3B4A
3b41: 2a 40 84     ld   hl,($8440)
3b44: 07           rlca
3b45: 30 03        jr   nc,$3B4A
3b47: 2a 3e 84     ld   hl,($843E)
3b4a: 22 c4 72     ld   ($72C4),hl
3b4d: f7           rst  $30
3b4e: 21 d8 72     ld   hl,$72D8
3b51: cb e6        set  4,(hl)
3b53: dd cb 10 c6  set  0,(ix+$10)
3b57: 3e 01        ld   a,$01
3b59: 21 04 12     ld   hl,$1204
3b5c: c3 e8 43     jp   $43E8
3b5f: cd 03 0f     call $0F03
3b62: d8           ret  c
3b63: dd cb 10 ce  set  1,(ix+$10)
3b67: 3a bd 71     ld   a,($71BD)
3b6a: cb 77        bit  6,a
3b6c: 20 0d        jr   nz,$3B7B
3b6e: 3e 0b        ld   a,$0B
3b70: cd 27 0b     call $0B27
3b73: 21 bc 71     ld   hl,$71BC
3b76: cb de        set  3,(hl)
3b78: cd 0a 0d     call $0D0A
3b7b: dd 36 11 60  ld   (ix+$11),$60
3b7f: dd 35 11     dec  (ix+$11)
3b82: c0           ret  nz
3b83: 21 d8 72     ld   hl,$72D8
3b86: cb a6        res  4,(hl)
3b88: 11 2d 00     ld   de,$002D
3b8b: 01 11 08     ld   bc,$0811
3b8e: 21 04 12     ld   hl,$1204
3b91: cd c7 06     call $06C7
3b94: 3a bd 71     ld   a,($71BD)
3b97: cb 77        bit  6,a
3b99: cc 16 3a     call z,$3A16
3b9c: dd 36 1e b4  ld   (ix+$1e),$B4
3ba0: dd 36 1f 3b  ld   (ix+$1f),$3B
3ba4: dd 36 10 80  ld   (ix+$10),$80
3ba8: dd cb 03 c6  set  0,(ix+$03)
3bac: 3e 0f        ld   a,$0F
3bae: 32 cb 72     ld   ($72CB),a
3bb1: c3 c7 3b     jp   $3BC7
3bb4: dd 35 10     dec  (ix+$10)
3bb7: ca 2a 3a     jp   z,$3A2A
3bba: 3a 11 71     ld   a,($7111)
3bbd: e6 0f        and  $0F
3bbf: 3e 0b        ld   a,$0B
3bc1: cc 27 0b     call z,$0B27
3bc4: cd 69 6b     call $6B69
3bc7: 3e 01        ld   a,$01
3bc9: 32 b0 72     ld   ($72B0),a
3bcc: c3 2d 03     jp   $032D
3bcf: 3a bd 71     ld   a,($71BD)
3bd2: cb 77        bit  6,a
3bd4: cc 16 3a     call z,$3A16
3bd7: cd 2d 03     call $032D
3bda: dd cb 10 4e  bit  1,(ix+$10)
3bde: c2 12 3c     jp   nz,$3C12
3be1: dd cb 08 76  bit  6,(ix+$08)
3be5: c8           ret  z
3be6: dd cb 10 46  bit  0,(ix+$10)
3bea: c2 06 3c     jp   nz,$3C06
3bed: ef           rst  $28
3bee: 2a 42 84     ld   hl,($8442)
3bf1: 22 c4 72     ld   ($72C4),hl
3bf4: f7           rst  $30
3bf5: 21 d8 72     ld   hl,$72D8
3bf8: cb e6        set  4,(hl)
3bfa: dd cb 10 c6  set  0,(ix+$10)
3bfe: 3e 01        ld   a,$01
3c00: 21 0c 08     ld   hl,$080C
3c03: c3 e8 43     jp   $43E8
3c06: cd 03 0f     call $0F03
3c09: d8           ret  c
3c0a: dd cb 10 ce  set  1,(ix+$10)
3c0e: dd 36 11 60  ld   (ix+$11),$60
3c12: dd 35 11     dec  (ix+$11)
3c15: c0           ret  nz
3c16: 21 d8 72     ld   hl,$72D8
3c19: cb a6        res  4,(hl)
3c1b: cd 40 0f     call $0F40
3c1e: 21 bc 71     ld   hl,$71BC
3c21: 7e           ld   a,(hl)
3c22: f6 43        or   $43
3c24: 77           ld   (hl),a
3c25: 23           inc  hl
3c26: cb de        set  3,(hl)
3c28: cd 0a 0d     call $0D0A
3c2b: cd 97 0c     call $0C97
3c2e: dd 36 08 80  ld   (ix+$08),$80
3c32: dd 36 1e 9d  ld   (ix+$1e),$9D
3c36: dd 36 1f 3a  ld   (ix+$1f),$3A
3c3a: c3 93 3a     jp   $3A93
3c3d: dd 36 08 80  ld   (ix+$08),$80
3c41: 3e 02        ld   a,$02
3c43: dd 77 0b     ld   (ix+$0b),a
3c46: dd 77 0c     ld   (ix+$0c),a
3c49: dd 77 0d     ld   (ix+$0d),a
3c4c: dd 77 0e     ld   (ix+$0e),a
3c4f: dd 7e 1c     ld   a,(ix+$1c)
3c52: b7           or   a
3c53: c2 8d 3c     jp   nz,$3C8D
3c56: 3a 11 71     ld   a,($7111)
3c59: 0f           rrca
3c5a: d2 74 3a     jp   nc,$3A74
3c5d: 3a ba 71     ld   a,($71BA)
3c60: fe 70        cp   $70
3c62: d2 74 3a     jp   nc,$3A74
3c65: e7           rst  $20
3c66: 31 02 18     ld   sp,$1802
3c69: dd 36 1e 71  ld   (ix+$1e),$71
3c6d: dd 36 1f 3c  ld   (ix+$1f),$3C
3c71: 3a 11 71     ld   a,($7111)
3c74: 0f           rrca
3c75: 0f           rrca
3c76: 0f           rrca
3c77: e6 03        and  $03
3c79: c6 31        add  a,$31
3c7b: dd 77 00     ld   (ix+$00),a
3c7e: dd cb 08 76  bit  6,(ix+$08)
3c82: ca fa 04     jp   z,$04FA
3c85: 3e 01        ld   a,$01
3c87: cd 9f 0c     call $0C9F
3c8a: c3 33 3a     jp   $3A33
3c8d: fe 01        cp   $01
3c8f: 20 1c        jr   nz,$3CAD
3c91: e7           rst  $20
3c92: 2d           dec  l
3c93: 02           ld   (bc),a
3c94: 20 dd        jr   nz,$3C73
3c96: 36 1e        ld   (hl),$1E
3c98: 9e           sbc  a,(hl)
3c99: dd 36 1f 3c  ld   (ix+$1f),$3C
3c9d: c9           ret
3c9e: dd cb 08 76  bit  6,(ix+$08)
3ca2: ca fa 04     jp   z,$04FA
3ca5: 21 bd 71     ld   hl,$71BD
3ca8: cb e6        set  4,(hl)
3caa: c3 cb 3c     jp   $3CCB
3cad: fe 02        cp   $02
3caf: c2 33 3a     jp   nz,$3A33
3cb2: e7           rst  $20
3cb3: 2c           inc  l
3cb4: 02           ld   (bc),a
3cb5: 20 dd        jr   nz,$3C94
3cb7: 36 1e        ld   (hl),$1E
3cb9: bf           cp   a
3cba: dd 36 1f 3c  ld   (ix+$1f),$3C
3cbe: c9           ret
3cbf: dd cb 08 76  bit  6,(ix+$08)
3cc3: ca fa 04     jp   z,$04FA
3cc6: 21 bd 71     ld   hl,$71BD
3cc9: cb ee        set  5,(hl)
3ccb: cd 0a 0d     call $0D0A
3cce: 3e 0a        ld   a,$0A
3cd0: cd 27 0b     call $0B27
3cd3: c3 33 3a     jp   $3A33
3cd6: cf           rst  $08
3cd7: f0           ret  p
3cd8: 04           inc  b
3cd9: 04           inc  b
3cda: 00           nop
3cdb: 00           nop
3cdc: 02           ld   (bc),a
3cdd: 02           ld   (bc),a
3cde: 02           ld   (bc),a
3cdf: 02           ld   (bc),a
3ce0: dd cb 08 76  bit  6,(ix+$08)
3ce4: ca fa 04     jp   z,$04FA
3ce7: dd cb 08 b6  res  6,(ix+$08)
3ceb: 21 bc 71     ld   hl,$71BC
3cee: cb 46        bit  0,(hl)
3cf0: c2 fa 04     jp   nz,$04FA
3cf3: cb c6        set  0,(hl)
3cf5: c3 cb 3c     jp   $3CCB
3cf8: cf           rst  $08
3cf9: 30 02        jr   nc,$3CFD
3cfb: 32 00 00     ld   ($0000),a
3cfe: 02           ld   (bc),a
3cff: 02           ld   (bc),a
3d00: 02           ld   (bc),a
3d01: 02           ld   (bc),a
3d02: dd cb 08 76  bit  6,(ix+$08)
3d06: ca fa 04     jp   z,$04FA
3d09: dd cb 08 b6  res  6,(ix+$08)
3d0d: 21 bc 71     ld   hl,$71BC
3d10: cb 4e        bit  1,(hl)
3d12: c2 fa 04     jp   nz,$04FA
3d15: cb ce        set  1,(hl)
3d17: 3e cf        ld   a,$CF
3d19: 32 e3 72     ld   ($72E3),a
3d1c: c3 cb 3c     jp   $3CCB
3d1f: cf           rst  $08
3d20: 70           ld   (hl),b
3d21: 07           rlca
3d22: 1e 00        ld   e,$00
3d24: 00           nop
3d25: 02           ld   (bc),a
3d26: 02           ld   (bc),a
3d27: 02           ld   (bc),a
3d28: 02           ld   (bc),a
3d29: 3a 11 71     ld   a,($7111)
3d2c: 0f           rrca
3d2d: e6 0c        and  $0C
3d2f: c6 70        add  a,$70
3d31: dd 77 00     ld   (ix+$00),a
3d34: dd cb 08 76  bit  6,(ix+$08)
3d38: ca 2d 03     jp   z,$032D
3d3b: 3a ba 71     ld   a,($71BA)
3d3e: fe 70        cp   $70
3d40: 30 08        jr   nc,$3D4A
3d42: 3e 10        ld   a,$10
3d44: cd 9f 0c     call $0C9F
3d47: c3 33 3a     jp   $3A33
3d4a: 11 00 10     ld   de,$1000
3d4d: cd e9 05     call $05E9
3d50: 3e 0b        ld   a,$0B
3d52: cd 27 0b     call $0B27
3d55: c3 33 3a     jp   $3A33
3d58: cf           rst  $08
3d59: 55           ld   d,l
3d5a: 03           inc  bc
3d5b: 37           scf
3d5c: 20 0c        jr   nz,$3D6A
3d5e: 02           ld   (bc),a
3d5f: 02           ld   (bc),a
3d60: 03           inc  bc
3d61: 04           inc  b
3d62: 18 14        jr   $3D78
3d64: dd cb 08 76  bit  6,(ix+$08)
3d68: 3e 80        ld   a,$80
3d6a: 2e 04        ld   l,$04
3d6c: c2 5d 2b     jp   nz,$2B5D
3d6f: dd 7e 10     ld   a,(ix+$10)
3d72: b7           or   a
3d73: 20 0a        jr   nz,$3D7F
3d75: cd 4c 5b     call $5B4C
3d78: dd 7e 1c     ld   a,(ix+$1c)
3d7b: dd 77 10     ld   (ix+$10),a
3d7e: c9           ret
3d7f: dd 35 10     dec  (ix+$10)
3d82: cd 69 6b     call $6B69
3d85: 21 9a 3d     ld   hl,$3D9A
3d88: 3a 11 71     ld   a,($7111)
3d8b: 0f           rrca
3d8c: 0f           rrca
3d8d: e6 03        and  $03
3d8f: 5f           ld   e,a
3d90: 16 00        ld   d,$00
3d92: 19           add  hl,de
3d93: 7e           ld   a,(hl)
3d94: dd 77 00     ld   (ix+$00),a
3d97: c3 fa 04     jp   $04FA
3d9a: 57           ld   d,a
3d9b: 55           ld   d,l
3d9c: 56           ld   d,(hl)
3d9d: 55           ld   d,l
3d9e: 21 2a 70     ld   hl,$702A
3da1: cb 46        bit  0,(hl)
3da3: 20 37        jr   nz,$3DDC
3da5: 46           ld   b,(hl)
3da6: 34           inc  (hl)
3da7: 23           inc  hl
3da8: 7e           ld   a,(hl)
3da9: dd 77 05     ld   (ix+$05),a
3dac: 70           ld   (hl),b
3dad: 23           inc  hl
3dae: 7e           ld   a,(hl)
3daf: dd 77 07     ld   (ix+$07),a
3db2: 70           ld   (hl),b
3db3: cf           rst  $08
3db4: aa           xor  d
3db5: 00           nop
3db6: 27           daa
3db7: a0           and  b
3db8: 00           nop
3db9: 02           ld   (bc),a
3dba: 02           ld   (bc),a
3dbb: 02           ld   (bc),a
3dbc: 02           ld   (bc),a
3dbd: dd 36 08 80  ld   (ix+$08),$80
3dc1: cd 55 5d     call $5D55
3dc4: e6 03        and  $03
3dc6: 5f           ld   e,a
3dc7: 16 00        ld   d,$00
3dc9: 21 d8 3d     ld   hl,$3DD8
3dcc: 19           add  hl,de
3dcd: 7e           ld   a,(hl)
3dce: dd 77 0a     ld   (ix+$0a),a
3dd1: 3e 06        ld   a,$06
3dd3: cd 27 0b     call $0B27
3dd6: 18 38        jr   $3E10
3dd8: 09           add  hl,bc
3dd9: 0f           rrca
3dda: 09           add  hl,bc
3ddb: 0f           rrca
3ddc: cd 7c 55     call $557C
3ddf: d2 d8 54     jp   nc,$54D8
3de2: dd cb 08 76  bit  6,(ix+$08)
3de6: c2 d8 54     jp   nz,$54D8
3de9: fd 21 13 3e  ld   iy,$3E13
3ded: cd db 5c     call $5CDB
3df0: da d8 54     jp   c,$54D8
3df3: fd 21 17 3e  ld   iy,$3E17
3df7: cd f5 5c     call $5CF5
3dfa: 30 11        jr   nc,$3E0D
3dfc: dd 7e 0a     ld   a,(ix+$0a)
3dff: c6 08        add  a,$08
3e01: ed 44        neg
3e03: e6 0f        and  $0F
3e05: dd 77 0a     ld   (ix+$0a),a
3e08: 3e 14        ld   a,$14
3e0a: cd 27 0b     call $0B27
3e0d: cd 69 6b     call $6B69
3e10: c3 fa 04     jp   $04FA
3e13: 88           adc  a,b
3e14: 04           inc  b
3e15: 98           sbc  a,b
3e16: 05           dec  b
3e17: 28 00        jr   z,$3E19
3e19: 78           ld   a,b
3e1a: 00           nop
3e1b: ef           rst  $28
3e1c: ed 4b 24 84  ld   bc,($8424)
3e20: dd 7e 1c     ld   a,(ix+$1c)
3e23: e6 0f        and  $0F
3e25: 6f           ld   l,a
3e26: 26 00        ld   h,$00
3e28: 29           add  hl,hl
3e29: 09           add  hl,bc
3e2a: eb           ex   de,hl
3e2b: 06 00        ld   b,$00
3e2d: 0e 17        ld   c,$17
3e2f: 2a 2b 70     ld   hl,($702B)
3e32: 09           add  hl,bc
3e33: 70           ld   (hl),b
3e34: 23           inc  hl
3e35: 1a           ld   a,(de)
3e36: 77           ld   (hl),a
3e37: 13           inc  de
3e38: 1a           ld   a,(de)
3e39: 23           inc  hl
3e3a: 77           ld   (hl),a
3e3b: 23           inc  hl
3e3c: 70           ld   (hl),b
3e3d: 23           inc  hl
3e3e: 70           ld   (hl),b
3e3f: c3 30 00     jp   $0030
3e42: ef           rst  $28
3e43: dd 7e 17     ld   a,(ix+$17)
3e46: b7           or   a
3e47: ca 87 3f     jp   z,$3F87
3e4a: dd 35 17     dec  (ix+$17)
3e4d: dd cb 08 76  bit  6,(ix+$08)
3e51: 28 16        jr   z,$3E69
3e53: f7           rst  $30
3e54: 0e 87        ld   c,$87
3e56: dd 7e 1c     ld   a,(ix+$1c)
3e59: e6 0e        and  $0E
3e5b: 20 06        jr   nz,$3E63
3e5d: 0e c0        ld   c,$C0
3e5f: dd 36 1c 03  ld   (ix+$1c),$03
3e63: 79           ld   a,c
3e64: 2e 05        ld   l,$05
3e66: c3 5d 2b     jp   $2B5D
3e69: 21 2a 70     ld   hl,$702A
3e6c: 7e           ld   a,(hl)
3e6d: e5           push hl
3e6e: 07           rlca
3e6f: 07           rlca
3e70: d2 77 3e     jp   nc,$3E77
3e73: f7           rst  $30
3e74: c3 db 3e     jp   $3EDB
3e77: 07           rlca
3e78: 38 0a        jr   c,$3E84
3e7a: 07           rlca
3e7b: da cb 3e     jp   c,$3ECB
3e7e: dd 35 14     dec  (ix+$14)
3e81: c2 cb 3e     jp   nz,$3ECB
3e84: 2a 2b 70     ld   hl,($702B)
3e87: 01 11 00     ld   bc,$0011
3e8a: 09           add  hl,bc
3e8b: 4e           ld   c,(hl)
3e8c: 23           inc  hl
3e8d: 46           ld   b,(hl)
3e8e: 0a           ld   a,(bc)
3e8f: 23           inc  hl
3e90: be           cp   (hl)
3e91: 30 02        jr   nc,$3E95
3e93: 36 01        ld   (hl),$01
3e95: eb           ex   de,hl
3e96: 1a           ld   a,(de)
3e97: 6f           ld   l,a
3e98: 26 00        ld   h,$00
3e9a: 03           inc  bc
3e9b: 09           add  hl,bc
3e9c: 13           inc  de
3e9d: 3a 2a 70     ld   a,($702A)
3ea0: cb 6f        bit  5,a
3ea2: 0a           ld   a,(bc)
3ea3: 28 1e        jr   z,$3EC3
3ea5: 4e           ld   c,(hl)
3ea6: 06 00        ld   b,$00
3ea8: e1           pop  hl
3ea9: cb 66        bit  4,(hl)
3eab: e5           push hl
3eac: 20 07        jr   nz,$3EB5
3eae: eb           ex   de,hl
3eaf: 35           dec  (hl)
3eb0: 20 03        jr   nz,$3EB5
3eb2: 77           ld   (hl),a
3eb3: 2b           dec  hl
3eb4: 34           inc  (hl)
3eb5: 21 56 41     ld   hl,$4156
3eb8: 09           add  hl,bc
3eb9: 5e           ld   e,(hl)
3eba: 23           inc  hl
3ebb: 56           ld   d,(hl)
3ebc: f7           rst  $30
3ebd: cd 36 04     call $0436
3ec0: c3 db 3e     jp   $3EDB
3ec3: 12           ld   (de),a
3ec4: 7e           ld   a,(hl)
3ec5: dd 77 00     ld   (ix+$00),a
3ec8: 1b           dec  de
3ec9: eb           ex   de,hl
3eca: 34           inc  (hl)
3ecb: f7           rst  $30
3ecc: e1           pop  hl
3ecd: cb 5e        bit  3,(hl)
3ecf: e5           push hl
3ed0: 28 06        jr   z,$3ED8
3ed2: cd fa 04     call $04FA
3ed5: c3 db 3e     jp   $3EDB
3ed8: cd 2d 03     call $032D
3edb: e1           pop  hl
3edc: cb 56        bit  2,(hl)
3ede: ca 63 3f     jp   z,$3F63
3ee1: dd 7e 1c     ld   a,(ix+$1c)
3ee4: 4f           ld   c,a
3ee5: e6 0f        and  $0F
3ee7: fe 08        cp   $08
3ee9: d2 41 3f     jp   nc,$3F41
3eec: c5           push bc
3eed: 26 00        ld   h,$00
3eef: 6f           ld   l,a
3ef0: 07           rlca
3ef1: 07           rlca
3ef2: 85           add  a,l
3ef3: 6f           ld   l,a
3ef4: ef           rst  $28
3ef5: ed 5b 14 84  ld   de,($8414)
3ef9: 19           add  hl,de
3efa: 5e           ld   e,(hl)
3efb: 23           inc  hl
3efc: 56           ld   d,(hl)
3efd: e5           push hl
3efe: 3a ce 72     ld   a,($72CE)
3f01: 6f           ld   l,a
3f02: 26 00        ld   h,$00
3f04: 29           add  hl,hl
3f05: ed 4b c0 71  ld   bc,($71C0)
3f09: 09           add  hl,bc
3f0a: ed 52        sbc  hl,de
3f0c: 7c           ld   a,h
3f0d: b7           or   a
3f0e: 5d           ld   e,l
3f0f: e1           pop  hl
3f10: c1           pop  bc
3f11: 20 4f        jr   nz,$3F62
3f13: 23           inc  hl
3f14: 7b           ld   a,e
3f15: be           cp   (hl)
3f16: 30 4a        jr   nc,$3F62
3f18: 41           ld   b,c
3f19: 3a d0 72     ld   a,($72D0)
3f1c: cb 19        rr   c
3f1e: 5f           ld   e,a
3f1f: 23           inc  hl
3f20: 7e           ld   a,(hl)
3f21: bb           cp   e
3f22: cb 11        rl   c
3f24: 79           ld   a,c
3f25: b8           cp   b
3f26: 28 0a        jr   z,$3F32
3f28: dd cb 03 86  res  0,(ix+$03)
3f2c: dd 77 1c     ld   (ix+$1c),a
3f2f: c3 1b 3e     jp   $3E1B
3f32: 23           inc  hl
3f33: 7e           ld   a,(hl)
3f34: bb           cp   e
3f35: 30 2b        jr   nc,$3F62
3f37: f7           rst  $30
3f38: 79           ld   a,c
3f39: e6 0e        and  $0E
3f3b: c4 01 2b     call nz,$2B01
3f3e: c3 56 3e     jp   $3E56
3f41: 3a d0 72     ld   a,($72D0)
3f44: dd 46 07     ld   b,(ix+$07)
3f47: 90           sub  b
3f48: 38 19        jr   c,$3F63
3f4a: 3a ce 72     ld   a,($72CE)
3f4d: 47           ld   b,a
3f4e: dd 7e 05     ld   a,(ix+$05)
3f51: 90           sub  b
3f52: 30 02        jr   nc,$3F56
3f54: ed 44        neg
3f56: fe 08        cp   $08
3f58: 30 09        jr   nc,$3F63
3f5a: cb 96        res  2,(hl)
3f5c: dd 34 1c     inc  (ix+$1c)
3f5f: c3 1b 3e     jp   $3E1B
3f62: f7           rst  $30
3f63: dd 7e 0a     ld   a,(ix+$0a)
3f66: 07           rlca
3f67: d2 69 6b     jp   nc,$6B69
3f6a: 07           rlca
3f6b: d0           ret  nc
3f6c: b7           or   a
3f6d: 1f           rra
3f6e: 1f           rra
3f6f: dd 77 0a     ld   (ix+$0a),a
3f72: e6 0f        and  $0F
3f74: 6f           ld   l,a
3f75: dd 66 09     ld   h,(ix+$09)
3f78: dd 7e 17     ld   a,(ix+$17)
3f7b: 07           rlca
3f7c: 4f           ld   c,a
3f7d: af           xor  a
3f7e: dd 77 17     ld   (ix+$17),a
3f81: 47           ld   b,a
3f82: 5f           ld   e,a
3f83: 57           ld   d,a
3f84: c3 e5 54     jp   $54E5
3f87: 21 c1 3f     ld   hl,$3FC1
3f8a: e5           push hl
3f8b: dd 6e 18     ld   l,(ix+$18)
3f8e: dd 66 19     ld   h,(ix+$19)
3f91: dd 5e 1a     ld   e,(ix+$1a)
3f94: dd 56 1b     ld   d,(ix+$1b)
3f97: 19           add  hl,de
3f98: 7e           ld   a,(hl)
3f99: eb           ex   de,hl
3f9a: b7           or   a
3f9b: 28 16        jr   z,$3FB3
3f9d: 07           rlca
3f9e: 07           rlca
3f9f: 07           rlca
3fa0: 07           rlca
3fa1: 4f           ld   c,a
3fa2: e6 f0        and  $F0
3fa4: 79           ld   a,c
3fa5: 20 04        jr   nz,$3FAB
3fa7: c6 0f        add  a,$0F
3fa9: 18 08        jr   $3FB3
3fab: e6 0f        and  $0F
3fad: dd 77 0a     ld   (ix+$0a),a
3fb0: 1a           ld   a,(de)
3fb1: e6 0f        and  $0F
3fb3: 07           rlca
3fb4: 07           rlca
3fb5: 4f           ld   c,a
3fb6: 06 00        ld   b,$00
3fb8: 21 c6 3f     ld   hl,$3FC6
3fbb: 09           add  hl,bc
3fbc: 13           inc  de
3fbd: cd 42 41     call $4142
3fc0: e9           jp   (hl)
3fc1: 38 c4        jr   c,$3F87
3fc3: c3 4d 3e     jp   $3E4D
3fc6: c3 1d 40     jp   $401D
3fc9: 00           nop
3fca: c3 1e 40     jp   $401E
3fcd: 00           nop
3fce: c3 27 40     jp   $4027
3fd1: 00           nop
3fd2: c3 30 40     jp   $4030
3fd5: 00           nop
3fd6: c3 40 40     jp   $4040
3fd9: 00           nop
3fda: c3 50 40     jp   $4050
3fdd: 00           nop
3fde: c3 77 40     jp   $4077
3fe1: 00           nop
3fe2: c3 78 40     jp   $4078
3fe5: 00           nop
3fe6: c3 47 40     jp   $4047
3fe9: 00           nop
3fea: c3 84 40     jp   $4084
3fed: 00           nop
3fee: c3 9f 40     jp   $409F
3ff1: 00           nop
3ff2: c3 a4 40     jp   $40A4
3ff5: 00           nop
3ff6: c3 ba 40     jp   $40BA
3ff9: 00           nop
3ffa: c3 c6 40     jp   $40C6
3ffd: 00           nop
3ffe: c3 cd 40     jp   $40CD
4001: 00           nop
4002: c3 e7 40     jp   $40E7
4005: 00           nop
4006: c3 f0 40     jp   $40F0
4009: 00           nop
400a: c3 ff 40     jp   $40FF
400d: 00           nop
400e: c3 06 41     jp   $4106
4011: 00           nop
4012: c3 0d 41     jp   $410D
4015: 00           nop
4016: c3 14 41     jp   $4114
4019: 00           nop
401a: c3 2c 41     jp   $412C
401d: c9           ret
401e: 1a           ld   a,(de)
401f: 21 2a 70     ld   hl,$702A
4022: b6           or   (hl)
4023: 77           ld   (hl),a
4024: c3 42 41     jp   $4142
4027: 1a           ld   a,(de)
4028: dd 77 17     ld   (ix+$17),a
402b: cd 42 41     call $4142
402e: b7           or   a
402f: c9           ret
4030: dd 7e 0a     ld   a,(ix+$0a)
4033: b7           or   a
4034: 28 02        jr   z,$4038
4036: cb f7        set  6,a
4038: cb ff        set  7,a
403a: dd 77 0a     ld   (ix+$0a),a
403d: c3 27 40     jp   $4027
4040: 1a           ld   a,(de)
4041: dd 77 09     ld   (ix+$09),a
4044: c3 42 41     jp   $4142
4047: 21 2a 70     ld   hl,$702A
404a: 7e           ld   a,(hl)
404b: f6 20        or   $20
404d: c3 56 40     jp   $4056
4050: 21 2a 70     ld   hl,$702A
4053: 7e           ld   a,(hl)
4054: e6 df        and  $DF
4056: e6 af        and  $AF
4058: 77           ld   (hl),a
4059: dd 73 11     ld   (ix+$11),e
405c: dd 72 12     ld   (ix+$12),d
405f: dd 36 13 01  ld   (ix+$13),$01
4063: cb 6e        bit  5,(hl)
4065: eb           ex   de,hl
4066: 06 01        ld   b,$01
4068: 7e           ld   a,(hl)
4069: 28 02        jr   z,$406D
406b: 23           inc  hl
406c: 46           ld   b,(hl)
406d: c6 02        add  a,$02
406f: dd 70 14     ld   (ix+$14),b
4072: cd 4b 41     call $414B
4075: 37           scf
4076: c9           ret
4077: c9           ret
4078: 21 2a 70     ld   hl,$702A
407b: cb e6        set  4,(hl)
407d: 1a           ld   a,(de)
407e: dd 77 00     ld   (ix+$00),a
4081: c3 42 41     jp   $4142
4084: 2a 2b 70     ld   hl,($702B)
4087: 0e 0b        ld   c,$0B
4089: 09           add  hl,bc
408a: eb           ex   de,hl
408b: 7e           ld   a,(hl)
408c: 23           inc  hl
408d: 66           ld   h,(hl)
408e: 6f           ld   l,a
408f: 01 04 00     ld   bc,$0004
4092: ed b0        ldir
4094: dd cb 08 fe  set  7,(ix+$08)
4098: 3e 02        ld   a,$02
409a: cd 4b 41     call $414B
409d: 37           scf
409e: c9           ret
409f: dd cb 08 be  res  7,(ix+$08)
40a3: c9           ret
40a4: b7           or   a
40a5: 1a           ld   a,(de)
40a6: 6f           ld   l,a
40a7: 13           inc  de
40a8: 1a           ld   a,(de)
40a9: 67           ld   h,a
40aa: dd 5e 18     ld   e,(ix+$18)
40ad: dd 56 19     ld   d,(ix+$19)
40b0: ed 52        sbc  hl,de
40b2: dd 75 1a     ld   (ix+$1a),l
40b5: dd 74 1b     ld   (ix+$1b),h
40b8: 37           scf
40b9: c9           ret
40ba: dd 35 10     dec  (ix+$10)
40bd: 28 e5        jr   z,$40A4
40bf: 3e 02        ld   a,$02
40c1: cd 4b 41     call $414B
40c4: 37           scf
40c5: c9           ret
40c6: 1a           ld   a,(de)
40c7: dd 77 10     ld   (ix+$10),a
40ca: c3 42 41     jp   $4142
40cd: 1b           dec  de
40ce: 1a           ld   a,(de)
40cf: 13           inc  de
40d0: e6 f0        and  $F0
40d2: dd 7e 03     ld   a,(ix+$03)
40d5: 28 02        jr   z,$40D9
40d7: f6 02        or   $02
40d9: 37           scf
40da: 1f           rra
40db: 30 05        jr   nc,$40E2
40dd: b7           or   a
40de: 17           rla
40df: c3 e3 40     jp   $40E3
40e2: 07           rlca
40e3: dd 77 03     ld   (ix+$03),a
40e6: c9           ret
40e7: 1a           ld   a,(de)
40e8: 21 2a 70     ld   hl,$702A
40eb: a6           and  (hl)
40ec: 77           ld   (hl),a
40ed: c3 42 41     jp   $4142
40f0: dd 7e 1c     ld   a,(ix+$1c)
40f3: e6 f0        and  $F0
40f5: 0f           rrca
40f6: 0f           rrca
40f7: 0f           rrca
40f8: 6f           ld   l,a
40f9: 60           ld   h,b
40fa: 19           add  hl,de
40fb: eb           ex   de,hl
40fc: c3 a4 40     jp   $40A4
40ff: 1a           ld   a,(de)
4100: dd 77 01     ld   (ix+$01),a
4103: c3 42 41     jp   $4142
4106: 1a           ld   a,(de)
4107: dd 77 02     ld   (ix+$02),a
410a: c3 42 41     jp   $4142
410d: 1a           ld   a,(de)
410e: cd 27 0b     call $0B27
4111: c3 42 41     jp   $4142
4114: dd cb 08 e6  set  4,(ix+$08)
4118: 3e 02        ld   a,$02
411a: cd 4b 41     call $414B
411d: dd 7e 1a     ld   a,(ix+$1a)
4120: dd 77 15     ld   (ix+$15),a
4123: dd 7e 1b     ld   a,(ix+$1b)
4126: dd 77 16     ld   (ix+$16),a
4129: c3 a4 40     jp   $40A4
412c: dd cb 08 66  bit  4,(ix+$08)
4130: c8           ret  z
4131: dd cb 08 a6  res  4,(ix+$08)
4135: dd 7e 15     ld   a,(ix+$15)
4138: dd 77 1a     ld   (ix+$1a),a
413b: dd 7e 16     ld   a,(ix+$16)
413e: dd 77 1b     ld   (ix+$1b),a
4141: c9           ret
4142: 37           scf
4143: dd 34 1a     inc  (ix+$1a)
4146: c0           ret  nz
4147: dd 34 1b     inc  (ix+$1b)
414a: c9           ret
414b: dd 86 1a     add  a,(ix+$1a)
414e: dd 77 1a     ld   (ix+$1a),a
4151: d0           ret  nc
4152: dd 34 1b     inc  (ix+$1b)
4155: c9           ret
4156: 60           ld   h,b
4157: 41           ld   b,c
4158: 69           ld   l,c
4159: 41           ld   b,c
415a: 72           ld   (hl),d
415b: 41           ld   b,c
415c: 7c           ld   a,h
415d: 41           ld   b,c
415e: 83           add  a,e
415f: 41           ld   b,c
4160: 00           nop
4161: 04           inc  b
4162: 01 b0 00     ld   bc,$00B0
4165: fc 01 b1     call m,$B101
4168: 82           add  a,d
4169: 00           nop
416a: 04           inc  b
416b: 01 b2 00     ld   bc,$00B2
416e: fc 01 b3     call m,$B301
4171: 80           add  a,b
4172: f8           ret  m
4173: 00           nop
4174: 02           ld   (bc),a
4175: a4           and  h
4176: a5           and  l
4177: f8           ret  m
4178: f8           ret  m
4179: 01 a6 81     ld   bc,$81A6
417c: f0           ret  p
417d: 00           nop
417e: 03           inc  bc
417f: a7           and  a
4180: a8           xor  b
4181: a9           xor  c
4182: 81           add  a,c
4183: f0           ret  p
4184: 00           nop
4185: 03           inc  bc
4186: aa           xor  d
4187: ab           xor  e
4188: ac           xor  h
4189: 80           add  a,b
418a: 21 2a 70     ld   hl,$702A
418d: cb 4e        bit  1,(hl)
418f: 20 2f        jr   nz,$41C0
4191: cb ce        set  1,(hl)
4193: 21 00 00     ld   hl,$0000
4196: 22 c0 71     ld   ($71C0),hl
4199: 22 c2 71     ld   ($71C2),hl
419c: 22 c4 71     ld   ($71C4),hl
419f: 22 c6 71     ld   ($71C6),hl
41a2: 21 00 02     ld   hl,$0200
41a5: 01 28 1a     ld   bc,$1A28
41a8: 11 30 00     ld   de,$0030
41ab: cd c7 06     call $06C7
41ae: 3e 09        ld   a,$09
41b0: cd 74 0b     call $0B74
41b3: 3e 0a        ld   a,$0A
41b5: cd 74 0b     call $0B74
41b8: 3e 22        ld   a,$22
41ba: cd 27 0b     call $0B27
41bd: c3 84 0b     jp   $0B84
41c0: cb 56        bit  2,(hl)
41c2: 20 5a        jr   nz,$421E
41c4: cb d6        set  2,(hl)
41c6: cd 39 43     call $4339
41c9: 21 06 06     ld   hl,$0606
41cc: 01 1c 12     ld   bc,$121C
41cf: 11 2d 00     ld   de,$002D
41d2: cd c7 06     call $06C7
41d5: cd a4 43     call $43A4
41d8: cd 20 44     call $4420
41db: 11 8a 60     ld   de,$608A
41de: 21 1b 0c     ld   hl,$0C1B
41e1: cd 64 09     call $0964
41e4: 1e 80        ld   e,$80
41e6: 2e 20        ld   l,$20
41e8: cd 64 09     call $0964
41eb: dd 36 01 02  ld   (ix+$01),$02
41ef: dd 36 02 0b  ld   (ix+$02),$0B
41f3: dd 36 03 0c  ld   (ix+$03),$0C
41f7: dd 36 04 00  ld   (ix+$04),$00
41fb: dd 36 05 64  ld   (ix+$05),$64
41ff: dd 36 06 00  ld   (ix+$06),$00
4203: dd 36 07 40  ld   (ix+$07),$40
4207: dd 36 08 ff  ld   (ix+$08),$FF
420b: cd 37 0c     call $0C37
420e: 1e 08        ld   e,$08
4210: cd bd 44     call $44BD
4213: 3e 01        ld   a,$01
4215: 01 01 00     ld   bc,$0001
4218: cd f9 05     call $05F9
421b: c3 fa 1a     jp   $1AFA
421e: 21 f8 78     ld   hl,$78F8
4221: 7e           ld   a,(hl)
4222: b7           or   a
4223: 11 27 43     ld   de,$4327
4226: 28 13        jr   z,$423B
4228: 35           dec  (hl)
4229: 3e 24        ld   a,$24
422b: cd 27 0b     call $0B27
422e: 3a 11 71     ld   a,($7111)
4231: e6 08        and  $08
4233: 11 27 43     ld   de,$4327
4236: 20 03        jr   nz,$423B
4238: 11 30 43     ld   de,$4330
423b: cd 36 04     call $0436
423e: 21 e9 78     ld   hl,$78E9
4241: 4e           ld   c,(hl)
4242: 3a ea 78     ld   a,($78EA)
4245: 77           ld   (hl),a
4246: b9           cp   c
4247: c4 4d 44     call nz,$444D
424a: 3a ad 72     ld   a,($72AD)
424d: e6 70        and  $70
424f: 21 2a 70     ld   hl,$702A
4252: 20 03        jr   nz,$4257
4254: cb 9e        res  3,(hl)
4256: c9           ret
4257: cb 5e        bit  3,(hl)
4259: c0           ret  nz
425a: cb de        set  3,(hl)
425c: ef           rst  $28
425d: 2a 0c 84     ld   hl,($840C)
4260: 3a b1 71     ld   a,($71B1)
4263: 87           add  a,a
4264: 5f           ld   e,a
4265: 16 00        ld   d,$00
4267: 19           add  hl,de
4268: 5e           ld   e,(hl)
4269: 23           inc  hl
426a: 56           ld   d,(hl)
426b: 1a           ld   a,(de)
426c: 3d           dec  a
426d: 21 ea 78     ld   hl,$78EA
4270: 96           sub  (hl)
4271: da 30 00     jp   c,$0030
4274: 7e           ld   a,(hl)
4275: 6f           ld   l,a
4276: 87           add  a,a
4277: 87           add  a,a
4278: 85           add  a,l
4279: 6f           ld   l,a
427a: 26 00        ld   h,$00
427c: 13           inc  de
427d: 19           add  hl,de
427e: e5           push hl
427f: 23           inc  hl
4280: 23           inc  hl
4281: 5e           ld   e,(hl)
4282: 23           inc  hl
4283: 56           ld   d,(hl)
4284: cd 14 43     call $4314
4287: d9           exx
4288: e1           pop  hl
4289: 1e 07        ld   e,$07
428b: da f6 42     jp   c,$42F6
428e: 5e           ld   e,(hl)
428f: 23           inc  hl
4290: 56           ld   d,(hl)
4291: 21 04 cf     ld   hl,$CF04
4294: b7           or   a
4295: ed 52        sbc  hl,de
4297: 3e 01        ld   a,$01
4299: 28 4e        jr   z,$42E9
429b: 21 08 cf     ld   hl,$CF08
429e: b7           or   a
429f: ed 52        sbc  hl,de
42a1: 3e 02        ld   a,$02
42a3: 28 44        jr   z,$42E9
42a5: 21 0c cf     ld   hl,$CF0C
42a8: b7           or   a
42a9: ed 52        sbc  hl,de
42ab: 3e 03        ld   a,$03
42ad: 28 3a        jr   z,$42E9
42af: 21 9c 73     ld   hl,$739C
42b2: b7           or   a
42b3: ed 52        sbc  hl,de
42b5: 20 0b        jr   nz,$42C2
42b7: 21 bc 71     ld   hl,$71BC
42ba: cb 46        bit  0,(hl)
42bc: 20 36        jr   nz,$42F4
42be: cb c6        set  0,(hl)
42c0: 18 37        jr   $42F9
42c2: 21 94 93     ld   hl,$9394
42c5: b7           or   a
42c6: ed 52        sbc  hl,de
42c8: 20 0b        jr   nz,$42D5
42ca: 21 bc 71     ld   hl,$71BC
42cd: cb 4e        bit  1,(hl)
42cf: 20 23        jr   nz,$42F4
42d1: cb ce        set  1,(hl)
42d3: 18 24        jr   $42F9
42d5: 21 74 a3     ld   hl,$A374
42d8: b7           or   a
42d9: ed 52        sbc  hl,de
42db: c2 30 00     jp   nz,$0030
42de: 21 bc 71     ld   hl,$71BC
42e1: cb 76        bit  6,(hl)
42e3: 20 0f        jr   nz,$42F4
42e5: cb f6        set  6,(hl)
42e7: 18 10        jr   $42F9
42e9: 1e 0a        ld   e,$0A
42eb: 21 bb 71     ld   hl,$71BB
42ee: be           cp   (hl)
42ef: 28 05        jr   z,$42F6
42f1: 77           ld   (hl),a
42f2: 18 05        jr   $42F9
42f4: 1e 0b        ld   e,$0B
42f6: c3 bd 44     jp   $44BD
42f9: d9           exx
42fa: cd 21 43     call $4321
42fd: 3e 23        ld   a,$23
42ff: cd 27 0b     call $0B27
4302: cd 0a 0d     call $0D0A
4305: 1e 09        ld   e,$09
4307: 18 ed        jr   $42F6
4309: 3e fe        ld   a,$FE
430b: cd 27 0b     call $0B27
430e: 21 ad 71     ld   hl,$71AD
4311: cb ee        set  5,(hl)
4313: c9           ret
4314: 21 be 71     ld   hl,$71BE
4317: 7e           ld   a,(hl)
4318: 93           sub  e
4319: 27           daa
431a: 5f           ld   e,a
431b: 23           inc  hl
431c: 7e           ld   a,(hl)
431d: 9a           sbc  a,d
431e: 27           daa
431f: 57           ld   d,a
4320: c9           ret
4321: 72           ld   (hl),d
4322: 2b           dec  hl
4323: 73           ld   (hl),e
4324: c3 51 0c     jp   $0C51
4327: 00           nop
4328: 04           inc  b
4329: 01 70 00     ld   bc,$0070
432c: fc 01 71     call m,$7101
432f: 80           add  a,b
4330: 00           nop
4331: 04           inc  b
4332: 01 72 00     ld   bc,$0072
4335: fc 01 73     call m,$7301
4338: 80           add  a,b
4339: ef           rst  $28
433a: 0e 01        ld   c,$01
433c: d9           exx
433d: 01 08 04     ld   bc,$0408
4340: ed 5b 08 84  ld   de,($8408)
4344: 21 04 07     ld   hl,$0704
4347: c5           push bc
4348: e5           push hl
4349: c5           push bc
434a: e5           push hl
434b: d5           push de
434c: 1a           ld   a,(de)
434d: 08           ex   af,af'
434e: 13           inc  de
434f: 1a           ld   a,(de)
4350: 57           ld   d,a
4351: 08           ex   af,af'
4352: 5f           ld   e,a
4353: cd 74 43     call $4374
4356: d1           pop  de
4357: 13           inc  de
4358: 13           inc  de
4359: e1           pop  hl
435a: 2c           inc  l
435b: 2c           inc  l
435c: 2c           inc  l
435d: 2c           inc  l
435e: 7d           ld   a,l
435f: e6 3f        and  $3F
4361: 6f           ld   l,a
4362: c1           pop  bc
4363: 0d           dec  c
4364: 20 e3        jr   nz,$4349
4366: e1           pop  hl
4367: 24           inc  h
4368: 24           inc  h
4369: 24           inc  h
436a: 24           inc  h
436b: 7c           ld   a,h
436c: e6 3f        and  $3F
436e: 67           ld   h,a
436f: c1           pop  bc
4370: 10 d5        djnz $4347
4372: f7           rst  $30
4373: c9           ret
4374: 01 04 04     ld   bc,$0404
4377: c5           push bc
4378: e5           push hl
4379: d5           push de
437a: 1a           ld   a,(de)
437b: 08           ex   af,af'
437c: 13           inc  de
437d: 1a           ld   a,(de)
437e: 57           ld   d,a
437f: 08           ex   af,af'
4380: 5f           ld   e,a
4381: d9           exx
4382: cb 41        bit  0,c
4384: d9           exx
4385: 28 05        jr   z,$438C
4387: cd 4b 09     call $094B
438a: 18 03        jr   $438F
438c: cd 32 09     call $0932
438f: d1           pop  de
4390: 13           inc  de
4391: 13           inc  de
4392: 25           dec  h
4393: 7c           ld   a,h
4394: e6 3f        and  $3F
4396: 67           ld   h,a
4397: 10 e0        djnz $4379
4399: e1           pop  hl
439a: 2c           inc  l
439b: 7d           ld   a,l
439c: e6 3f        and  $3F
439e: 6f           ld   l,a
439f: c1           pop  bc
43a0: 0d           dec  c
43a1: 20 d4        jr   nz,$4377
43a3: c9           ret
43a4: 21 05 05     ld   hl,$0505
43a7: 11 a0 8b     ld   de,$8BA0
43aa: cd 64 09     call $0964
43ad: 1e a4        ld   e,$A4
43af: 06 1c        ld   b,$1C
43b1: 2c           inc  l
43b2: cd 64 09     call $0964
43b5: 10 fa        djnz $43B1
43b7: 2c           inc  l
43b8: 1e a1        ld   e,$A1
43ba: cd 64 09     call $0964
43bd: 1e a5        ld   e,$A5
43bf: 06 12        ld   b,$12
43c1: 24           inc  h
43c2: cd 64 09     call $0964
43c5: 10 fa        djnz $43C1
43c7: 24           inc  h
43c8: 1e a3        ld   e,$A3
43ca: cd 64 09     call $0964
43cd: 1e a7        ld   e,$A7
43cf: 06 1c        ld   b,$1C
43d1: 2d           dec  l
43d2: cd 64 09     call $0964
43d5: 10 fa        djnz $43D1
43d7: 2d           dec  l
43d8: 1e a2        ld   e,$A2
43da: cd 64 09     call $0964
43dd: 1e a6        ld   e,$A6
43df: 06 12        ld   b,$12
43e1: 25           dec  h
43e2: cd 64 09     call $0964
43e5: 10 fa        djnz $43E1
43e7: c9           ret
43e8: e5           push hl
43e9: 87           add  a,a
43ea: 5f           ld   e,a
43eb: 16 00        ld   d,$00
43ed: ef           rst  $28
43ee: 2a 4a 84     ld   hl,($844A)
43f1: 19           add  hl,de
43f2: 5e           ld   e,(hl)
43f3: 23           inc  hl
43f4: 56           ld   d,(hl)
43f5: e1           pop  hl
43f6: e5           push hl
43f7: 1a           ld   a,(de)
43f8: fe ff        cp   $FF
43fa: 20 09        jr   nz,$4405
43fc: e1           pop  hl
43fd: 24           inc  h
43fe: 13           inc  de
43ff: 1a           ld   a,(de)
4400: b7           or   a
4401: ca 30 00     jp   z,$0030
4404: e5           push hl
4405: 47           ld   b,a
4406: 13           inc  de
4407: d5           push de
4408: 1a           ld   a,(de)
4409: 5f           ld   e,a
440a: 16 88        ld   d,$88
440c: fe 2d        cp   $2D
440e: 28 06        jr   z,$4416
4410: fe 30        cp   $30
4412: 28 02        jr   z,$4416
4414: 16 8b        ld   d,$8B
4416: cd 64 09     call $0964
4419: 2c           inc  l
441a: 10 fa        djnz $4416
441c: d1           pop  de
441d: 13           inc  de
441e: 18 d7        jr   $43F7
4420: ef           rst  $28
4421: 3a b1 71     ld   a,($71B1)
4424: 87           add  a,a
4425: 5f           ld   e,a
4426: 16 00        ld   d,$00
4428: 2a 0c 84     ld   hl,($840C)
442b: 19           add  hl,de
442c: 5e           ld   e,(hl)
442d: 23           inc  hl
442e: 56           ld   d,(hl)
442f: 1a           ld   a,(de)
4430: 13           inc  de
4431: 47           ld   b,a
4432: 21 08 0b     ld   hl,$0B08
4435: c5           push bc
4436: d5           push de
4437: 1a           ld   a,(de)
4438: 08           ex   af,af'
4439: 13           inc  de
443a: 1a           ld   a,(de)
443b: 57           ld   d,a
443c: 08           ex   af,af'
443d: 5f           ld   e,a
443e: cd 7c 09     call $097C
4441: 2c           inc  l
4442: d1           pop  de
4443: 13           inc  de
4444: 13           inc  de
4445: 13           inc  de
4446: 13           inc  de
4447: 13           inc  de
4448: c1           pop  bc
4449: 10 ea        djnz $4435
444b: f7           rst  $30
444c: c9           ret
444d: ef           rst  $28
444e: 3a b1 71     ld   a,($71B1)
4451: 87           add  a,a
4452: 5f           ld   e,a
4453: 16 00        ld   d,$00
4455: 2a 0c 84     ld   hl,($840C)
4458: 19           add  hl,de
4459: 5e           ld   e,(hl)
445a: 23           inc  hl
445b: 56           ld   d,(hl)
445c: 1a           ld   a,(de)
445d: 3d           dec  a
445e: 21 ea 78     ld   hl,$78EA
4461: 96           sub  (hl)
4462: 30 0f        jr   nc,$4473
4464: 11 00 00     ld   de,$0000
4467: ed 53 f1 78  ld   ($78F1),de
446b: cd 90 44     call $4490
446e: 1e 0c        ld   e,$0C
4470: c3 bd 44     jp   $44BD
4473: 7e           ld   a,(hl)
4474: 6f           ld   l,a
4475: 87           add  a,a
4476: 87           add  a,a
4477: 85           add  a,l
4478: 6f           ld   l,a
4479: 26 00        ld   h,$00
447b: 13           inc  de
447c: 19           add  hl,de
447d: 23           inc  hl
447e: 23           inc  hl
447f: 5e           ld   e,(hl)
4480: 23           inc  hl
4481: 56           ld   d,(hl)
4482: ed 53 f1 78  ld   ($78F1),de
4486: e5           push hl
4487: cd 90 44     call $4490
448a: e1           pop  hl
448b: 23           inc  hl
448c: 5e           ld   e,(hl)
448d: c3 bd 44     jp   $44BD
4490: 21 f2 78     ld   hl,$78F2
4493: 11 1c 0c     ld   de,$0C1C
4496: af           xor  a
4497: cd 9a 44     call $449A
449a: 06 02        ld   b,$02
449c: ed 6f        rld  (hl)
449e: e5           push hl
449f: eb           ex   de,hl
44a0: 5f           ld   e,a
44a1: cb fb        set  7,e
44a3: 16 60        ld   d,$60
44a5: 38 08        jr   c,$44AF
44a7: 28 04        jr   z,$44AD
44a9: 37           scf
44aa: c3 af 44     jp   $44AF
44ad: 1e 30        ld   e,$30
44af: 08           ex   af,af'
44b0: cd 64 09     call $0964
44b3: eb           ex   de,hl
44b4: 1c           inc  e
44b5: 08           ex   af,af'
44b6: e1           pop  hl
44b7: 10 e3        djnz $449C
44b9: ed 6f        rld  (hl)
44bb: 2b           dec  hl
44bc: c9           ret
44bd: e5           push hl
44be: c5           push bc
44bf: f5           push af
44c0: ef           rst  $28
44c1: 7b           ld   a,e
44c2: 87           add  a,a
44c3: 4f           ld   c,a
44c4: 06 00        ld   b,$00
44c6: 2a 0a 84     ld   hl,($840A)
44c9: 09           add  hl,bc
44ca: 4e           ld   c,(hl)
44cb: 23           inc  hl
44cc: 46           ld   b,(hl)
44cd: c5           push bc
44ce: 21 06 11     ld   hl,$1106
44d1: 01 1c 07     ld   bc,$071C
44d4: 11 2d 00     ld   de,$002D
44d7: cd c7 06     call $06C7
44da: 3e 0c        ld   a,$0C
44dc: 87           add  a,a
44dd: 4f           ld   c,a
44de: 06 00        ld   b,$00
44e0: 2a 0a 84     ld   hl,($840A)
44e3: 09           add  hl,bc
44e4: 7e           ld   a,(hl)
44e5: 23           inc  hl
44e6: 66           ld   h,(hl)
44e7: 6f           ld   l,a
44e8: c1           pop  bc
44e9: b7           or   a
44ea: ed 42        sbc  hl,bc
44ec: 28 7b        jr   z,$4569
44ee: c5           push bc
44ef: 21 06 11     ld   hl,$1106
44f2: 3e 00        ld   a,$00
44f4: cd e8 43     call $43E8
44f7: ef           rst  $28
44f8: 3e 20        ld   a,$20
44fa: 32 f8 78     ld   ($78F8),a
44fd: e1           pop  hl
44fe: 7e           ld   a,(hl)
44ff: fe fe        cp   $FE
4501: 20 0b        jr   nz,$450E
4503: 23           inc  hl
4504: 5e           ld   e,(hl)
4505: 23           inc  hl
4506: 56           ld   d,(hl)
4507: ed 53 f5 78  ld   ($78F5),de
450b: 23           inc  hl
450c: 18 f0        jr   $44FE
450e: fe fd        cp   $FD
4510: 20 08        jr   nz,$451A
4512: 23           inc  hl
4513: 7e           ld   a,(hl)
4514: 32 f7 78     ld   ($78F7),a
4517: 23           inc  hl
4518: 18 e4        jr   $44FE
451a: fe fc        cp   $FC
451c: 20 1a        jr   nz,$4538
451e: e5           push hl
451f: 21 d7 71     ld   hl,$71D7
4522: 06 05        ld   b,$05
4524: 16 63        ld   d,$63
4526: 7e           ld   a,(hl)
4527: fe 3c        cp   $3C
4529: 28 09        jr   z,$4534
452b: 5f           ld   e,a
452c: e5           push hl
452d: cd 73 45     call $4573
4530: e1           pop  hl
4531: 23           inc  hl
4532: 10 f2        djnz $4526
4534: e1           pop  hl
4535: 23           inc  hl
4536: 18 c6        jr   $44FE
4538: fe fb        cp   $FB
453a: 20 1c        jr   nz,$4558
453c: e5           push hl
453d: 21 f2 78     ld   hl,$78F2
4540: ed 5b f5 78  ld   de,($78F5)
4544: cd 7e 45     call $457E
4547: ed 53 f5 78  ld   ($78F5),de
454b: 3a f7 78     ld   a,($78F7)
454e: 57           ld   d,a
454f: 1e 80        ld   e,$80
4551: cd 73 45     call $4573
4554: e1           pop  hl
4555: 23           inc  hl
4556: 18 a6        jr   $44FE
4558: fe ff        cp   $FF
455a: 28 0d        jr   z,$4569
455c: e5           push hl
455d: 5f           ld   e,a
455e: 3a f7 78     ld   a,($78F7)
4561: 57           ld   d,a
4562: cd 73 45     call $4573
4565: e1           pop  hl
4566: 23           inc  hl
4567: 18 95        jr   $44FE
4569: f7           rst  $30
456a: 6f           ld   l,a
456b: 67           ld   h,a
456c: 22 f1 78     ld   ($78F1),hl
456f: f1           pop  af
4570: c1           pop  bc
4571: e1           pop  hl
4572: c9           ret
4573: 2a f5 78     ld   hl,($78F5)
4576: 2c           inc  l
4577: 22 f5 78     ld   ($78F5),hl
457a: 2d           dec  l
457b: c3 64 09     jp   $0964
457e: af           xor  a
457f: cd 82 45     call $4582
4582: 06 02        ld   b,$02
4584: ed 6f        rld  (hl)
4586: e5           push hl
4587: eb           ex   de,hl
4588: 5f           ld   e,a
4589: cb fb        set  7,e
458b: 16 60        ld   d,$60
458d: 38 08        jr   c,$4597
458f: 28 04        jr   z,$4595
4591: 37           scf
4592: c3 97 45     jp   $4597
4595: 1e 30        ld   e,$30
4597: 08           ex   af,af'
4598: cd 64 09     call $0964
459b: eb           ex   de,hl
459c: 3e 30        ld   a,$30
459e: bd           cp   l
459f: 28 01        jr   z,$45A2
45a1: 1c           inc  e
45a2: 08           ex   af,af'
45a3: e1           pop  hl
45a4: 10 de        djnz $4584
45a6: ed 6f        rld  (hl)
45a8: 2b           dec  hl
45a9: c9           ret
45aa: cd b1 46     call $46B1
45ad: 3e 14        ld   a,$14
45af: f5           push af
45b0: cf           rst  $08
45b1: f4 02 00     call p,$0002
45b4: 00           nop
45b5: 00           nop
45b6: 04           inc  b
45b7: 04           inc  b
45b8: 04           inc  b
45b9: 08           ex   af,af'
45ba: f1           pop  af
45bb: dd 77 02     ld   (ix+$02),a
45be: c9           ret
45bf: 2e 0b        ld   l,$0B
45c1: cd 87 46     call $4687
45c4: 21 2a 70     ld   hl,$702A
45c7: cb 56        bit  2,(hl)
45c9: ca fb 45     jp   z,$45FB
45cc: 21 14 46     ld   hl,$4614
45cf: cd 9e 46     call $469E
45d2: dd 7e 11     ld   a,(ix+$11)
45d5: e6 7f        and  $7F
45d7: fe 48        cp   $48
45d9: c0           ret  nz
45da: dd cb 03 46  bit  0,(ix+$03)
45de: 2e 0c        ld   l,$0C
45e0: 28 02        jr   z,$45E4
45e2: 2e 04        ld   l,$04
45e4: af           xor  a
45e5: 26 60        ld   h,$60
45e7: dd 4e 1c     ld   c,(ix+$1c)
45ea: 06 00        ld   b,$00
45ec: dd cb 03 46  bit  0,(ix+$03)
45f0: 11 03 f8     ld   de,$F803
45f3: ca e5 54     jp   z,$54E5
45f6: 16 08        ld   d,$08
45f8: c3 e5 54     jp   $54E5
45fb: cd 2d 03     call $032D
45fe: fd 21 10 46  ld   iy,$4610
4602: cd d8 5b     call $5BD8
4605: d8           ret  c
4606: 21 2a 70     ld   hl,$702A
4609: cb d6        set  2,(hl)
460b: dd 36 11 00  ld   (ix+$11),$00
460f: c9           ret
4610: 30 30        jr   nc,$4642
4612: ff           rst  $38
4613: ff           rst  $38
4614: f4 f4 f4     call p,$F4F4
4617: f4 f4 f4     call p,$F4F4
461a: f4 f8 fc     call p,$FCF8
461d: fc fc fc     call m,$FCFC
4620: fc fc fc     call m,$FCFC
4623: f8           ret  m
4624: cd b1 46     call $46B1
4627: dd 36 13 03  ld   (ix+$13),$03
462b: cd 12 62     call $6212
462e: 3e 1c        ld   a,$1C
4630: c3 af 45     jp   $45AF
4633: 2e 0c        ld   l,$0C
4635: cd 87 46     call $4687
4638: 21 2a 70     ld   hl,$702A
463b: cb 66        bit  4,(hl)
463d: 20 10        jr   nz,$464F
463f: cd ff 5b     call $5BFF
4642: ca cc 45     jp   z,$45CC
4645: 21 2a 70     ld   hl,$702A
4648: cb e6        set  4,(hl)
464a: dd 36 11 00  ld   (ix+$11),$00
464e: c9           ret
464f: 3a b1 71     ld   a,($71B1)
4652: b7           or   a
4653: 28 0e        jr   z,$4663
4655: dd 7e 11     ld   a,(ix+$11)
4658: fe 20        cp   $20
465a: 20 07        jr   nz,$4663
465c: cd 6c 0a     call $0A6C
465f: 6f           ld   l,a
4660: cd e4 45     call $45E4
4663: 21 77 46     ld   hl,$4677
4666: cd 9e 46     call $469E
4669: cd fd 61     call $61FD
466c: c0           ret  nz
466d: 21 2a 70     ld   hl,$702A
4670: cb a6        res  4,(hl)
4672: dd 36 11 00  ld   (ix+$11),$00
4676: c9           ret
4677: f4 f4 f8     call p,$F8F4
467a: fc fc fc     call m,$FCFC
467d: fc f8 f4     call m,$F4F8
4680: f4 f4 f4     call p,$F4F4
4683: f4 f4 f4     call p,$F4F4
4686: f4 dd cb     call p,$CBDD
4689: 08           ex   af,af'
468a: 76           halt
468b: 28 06        jr   z,$4693
468d: d1           pop  de
468e: 3e 87        ld   a,$87
4690: c3 5d 2b     jp   $2B5D
4693: cd 32 5b     call $5B32
4696: dd 34 11     inc  (ix+$11)
4699: c0           ret  nz
469a: dd 34 12     inc  (ix+$12)
469d: c9           ret
469e: dd 7e 11     ld   a,(ix+$11)
46a1: 0f           rrca
46a2: 0f           rrca
46a3: 0f           rrca
46a4: e6 0f        and  $0F
46a6: 5f           ld   e,a
46a7: 16 00        ld   d,$00
46a9: 19           add  hl,de
46aa: 7e           ld   a,(hl)
46ab: dd 77 00     ld   (ix+$00),a
46ae: c3 2d 03     jp   $032D
46b1: dd 36 10 00  ld   (ix+$10),$00
46b5: dd 36 11 00  ld   (ix+$11),$00
46b9: dd 36 12 00  ld   (ix+$12),$00
46bd: dd 36 13 00  ld   (ix+$13),$00
46c1: c9           ret
46c2: cd 80 5c     call $5C80
46c5: cd 23 49     call $4923
46c8: dd 36 13 06  ld   (ix+$13),$06
46cc: c3 12 62     jp   $6212
46cf: 21 2a 70     ld   hl,$702A
46d2: cb 76        bit  6,(hl)
46d4: c2 58 49     jp   nz,$4958
46d7: cd fd 61     call $61FD
46da: c2 a4 49     jp   nz,$49A4
46dd: 21 2a 70     ld   hl,$702A
46e0: cb f6        set  6,(hl)
46e2: c3 4b 49     jp   $494B
46e5: cd b1 46     call $46B1
46e8: dd 36 15 00  ld   (ix+$15),$00
46ec: cf           rst  $08
46ed: 00           nop
46ee: 03           inc  bc
46ef: 26 60        ld   h,$60
46f1: 00           nop
46f2: 06 06        ld   b,$06
46f4: 08           ex   af,af'
46f5: 05           dec  b
46f6: cd 3f 5b     call $5B3F
46f9: c3 32 5b     jp   $5B32
46fc: 2e 13        ld   l,$13
46fe: cd 5c 47     call $475C
4701: 21 2a 70     ld   hl,$702A
4704: cb 56        bit  2,(hl)
4706: 20 27        jr   nz,$472F
4708: 0e 20        ld   c,$20
470a: cd 77 47     call $4777
470d: 38 32        jr   c,$4741
470f: ef           rst  $28
4710: 2a 4c 84     ld   hl,($844C)
4713: ed 5b 4e 84  ld   de,($844E)
4717: f7           rst  $30
4718: dd cb 03 46  bit  0,(ix+$03)
471c: 28 01        jr   z,$471F
471e: eb           ex   de,hl
471f: dd 75 13     ld   (ix+$13),l
4722: dd 74 14     ld   (ix+$14),h
4725: dd 36 09 a0  ld   (ix+$09),$A0
4729: 21 2a 70     ld   hl,$702A
472c: cb d6        set  2,(hl)
472e: c9           ret
472f: cd 3e 5c     call $5C3E
4732: 38 0d        jr   c,$4741
4734: 21 2a 70     ld   hl,$702A
4737: cb 96        res  2,(hl)
4739: cd 4c 5b     call $5B4C
473c: dd 36 09 60  ld   (ix+$09),$60
4740: c9           ret
4741: cd 69 6b     call $6B69
4744: 01 26 0e     ld   bc,$0E26
4747: cd ad 5b     call $5BAD
474a: 21 58 47     ld   hl,$4758
474d: 3a 11 71     ld   a,($7111)
4750: 0f           rrca
4751: 0f           rrca
4752: 0f           rrca
4753: e6 03        and  $03
4755: c3 a6 46     jp   $46A6
4758: 00           nop
4759: 04           inc  b
475a: 78           ld   a,b
475b: 04           inc  b
475c: e5           push hl
475d: cd 8d 47     call $478D
4760: e1           pop  hl
4761: d0           ret  nc
4762: dd 34 10     inc  (ix+$10)
4765: dd 7e 10     ld   a,(ix+$10)
4768: fe 04        cp   $04
476a: 20 06        jr   nz,$4772
476c: d1           pop  de
476d: 3e 87        ld   a,$87
476f: c3 5d 2b     jp   $2B5D
4772: dd 36 11 10  ld   (ix+$11),$10
4776: c9           ret
4777: cd 25 5b     call $5B25
477a: dd cb 03 46  bit  0,(ix+$03)
477e: 38 05        jr   c,$4785
4780: 37           scf
4781: c8           ret  z
4782: 96           sub  (hl)
4783: 18 06        jr   $478B
4785: c0           ret  nz
4786: 47           ld   b,a
4787: 3a ce 72     ld   a,($72CE)
478a: 90           sub  b
478b: b9           cp   c
478c: c9           ret
478d: b7           or   a
478e: dd cb 08 76  bit  6,(ix+$08)
4792: c8           ret  z
4793: dd cb 08 b6  res  6,(ix+$08)
4797: cd 25 5b     call $5B25
479a: dd cb 03 46  bit  0,(ix+$03)
479e: 38 0b        jr   c,$47AB
47a0: 28 0c        jr   z,$47AE
47a2: 3f           ccf
47a3: 3e 07        ld   a,$07
47a5: f5           push af
47a6: cd 27 0b     call $0B27
47a9: f1           pop  af
47aa: c9           ret
47ab: 28 f6        jr   z,$47A3
47ad: b7           or   a
47ae: 3e 14        ld   a,$14
47b0: 18 f3        jr   $47A5
47b2: dd 36 13 01  ld   (ix+$13),$01
47b6: cf           rst  $08
47b7: 48           ld   c,b
47b8: 01 2b 00     ld   bc,$002B
47bb: 00           nop
47bc: 04           inc  b
47bd: 04           inc  b
47be: 04           inc  b
47bf: 04           inc  b
47c0: c3 12 62     jp   $6212
47c3: dd cb 08 76  bit  6,(ix+$08)
47c7: 28 0e        jr   z,$47D7
47c9: dd 36 08 80  ld   (ix+$08),$80
47cd: 21 2a 70     ld   hl,$702A
47d0: cb de        set  3,(hl)
47d2: 3e 14        ld   a,$14
47d4: cd 27 0b     call $0B27
47d7: 21 2a 70     ld   hl,$702A
47da: cb 56        bit  2,(hl)
47dc: 20 0e        jr   nz,$47EC
47de: fd 21 20 48  ld   iy,$4820
47e2: cd d8 5b     call $5BD8
47e5: 38 30        jr   c,$4817
47e7: 21 2a 70     ld   hl,$702A
47ea: cb d6        set  2,(hl)
47ec: cd fd 61     call $61FD
47ef: 20 0d        jr   nz,$47FE
47f1: 21 2a 70     ld   hl,$702A
47f4: cb 5e        bit  3,(hl)
47f6: 28 06        jr   z,$47FE
47f8: cb 9e        res  3,(hl)
47fa: dd 36 12 10  ld   (ix+$12),$10
47fe: dd 7e 12     ld   a,(ix+$12)
4801: b7           or   a
4802: 28 07        jr   z,$480B
4804: dd 35 12     dec  (ix+$12)
4807: 3e 4c        ld   a,$4C
4809: 18 09        jr   $4814
480b: 21 2a 70     ld   hl,$702A
480e: cb 5e        bit  3,(hl)
4810: 28 08        jr   z,$481A
4812: 3e 5c        ld   a,$5C
4814: dd 77 00     ld   (ix+$00),a
4817: c3 2d 03     jp   $032D
481a: 21 24 48     ld   hl,$4824
481d: c3 4d 47     jp   $474D
4820: 30 30        jr   nc,$4852
4822: 10 00        djnz $4824
4824: 50           ld   d,b
4825: 54           ld   d,h
4826: 58           ld   e,b
4827: 54           ld   d,h
4828: cf           rst  $08
4829: 54           ld   d,h
482a: 02           ld   (bc),a
482b: 2d           dec  l
482c: 20 00        jr   nz,$482E
482e: 04           inc  b
482f: 04           inc  b
4830: 00           nop
4831: 04           inc  b
4832: dd 7e 1c     ld   a,(ix+$1c)
4835: b7           or   a
4836: 0e 0c        ld   c,$0C
4838: 20 02        jr   nz,$483C
483a: 0e 04        ld   c,$04
483c: dd 71 0a     ld   (ix+$0a),c
483f: c9           ret
4840: cd 4e 4e     call $4E4E
4843: 21 2a 70     ld   hl,$702A
4846: cb 56        bit  2,(hl)
4848: 3a 11 71     ld   a,($7111)
484b: 20 08        jr   nz,$4855
484d: e6 7f        and  $7F
484f: 20 07        jr   nz,$4858
4851: cb d6        set  2,(hl)
4853: 18 03        jr   $4858
4855: cd 6c 48     call $486C
4858: 21 76 48     ld   hl,$4876
485b: 11 7a 48     ld   de,$487A
485e: dd 7e 0a     ld   a,(ix+$0a)
4861: fe 04        cp   $04
4863: 28 01        jr   z,$4866
4865: eb           ex   de,hl
4866: 3a 11 71     ld   a,($7111)
4869: c3 51 47     jp   $4751
486c: e6 3f        and  $3F
486e: 20 03        jr   nz,$4873
4870: cd e3 4d     call $4DE3
4873: c3 69 6b     jp   $6B69
4876: 54           ld   d,h
4877: 58           ld   e,b
4878: 5c           ld   e,h
4879: 60           ld   h,b
487a: 60           ld   h,b
487b: 5c           ld   e,h
487c: 58           ld   e,b
487d: 54           ld   d,h
487e: cd b1 46     call $46B1
4881: cf           rst  $08
4882: f0           ret  p
4883: 06 38        ld   b,$38
4885: 20 00        jr   nz,$4887
4887: 04           inc  b
4888: 04           inc  b
4889: 00           nop
488a: 04           inc  b
488b: c3 32 48     jp   $4832
488e: dd cb 08 b6  res  6,(ix+$08)
4892: 21 2a 70     ld   hl,$702A
4895: cb 56        bit  2,(hl)
4897: 3a 11 71     ld   a,($7111)
489a: 20 08        jr   nz,$48A4
489c: e6 7f        and  $7F
489e: 20 07        jr   nz,$48A7
48a0: cb d6        set  2,(hl)
48a2: 18 03        jr   $48A7
48a4: cd 6c 48     call $486C
48a7: 21 ad 48     ld   hl,$48AD
48aa: c3 66 48     jp   $4866
48ad: f0           ret  p
48ae: f4 f8 fc     call p,$FCF8
48b1: dd 36 08 00  ld   (ix+$08),$00
48b5: c9           ret
48b6: 3a c9 72     ld   a,($72C9)
48b9: fe 28        cp   $28
48bb: c8           ret  z
48bc: 3a 11 71     ld   a,($7111)
48bf: e6 0f        and  $0F
48c1: c0           ret  nz
48c2: 06 1f        ld   b,$1F
48c4: 3e 04        ld   a,$04
48c6: c3 f9 05     jp   $05F9
48c9: 18 28        jr   $48F3
48cb: 38 48        jr   c,$4915
48cd: 58           ld   e,b
48ce: 68           ld   l,b
48cf: 78           ld   a,b
48d0: 88           adc  a,b
48d1: cf           rst  $08
48d2: d8           ret  c
48d3: 06 38        ld   b,$38
48d5: 00           nop
48d6: 00           nop
48d7: 05           dec  b
48d8: 05           dec  b
48d9: 05           dec  b
48da: 05           dec  b
48db: cd b1 46     call $46B1
48de: cd 55 5d     call $5D55
48e1: e6 07        and  $07
48e3: 5f           ld   e,a
48e4: 16 00        ld   d,$00
48e6: 21 c9 48     ld   hl,$48C9
48e9: 19           add  hl,de
48ea: 7e           ld   a,(hl)
48eb: dd 77 05     ld   (ix+$05),a
48ee: dd 36 07 68  ld   (ix+$07),$68
48f2: dd 36 13 07  ld   (ix+$13),$07
48f6: c3 12 62     jp   $6212
48f9: 21 2a 70     ld   hl,$702A
48fc: cb 5e        bit  3,(hl)
48fe: 20 17        jr   nz,$4917
4900: dd 7e 12     ld   a,(ix+$12)
4903: fe 10        cp   $10
4905: 38 09        jr   c,$4910
4907: e5           push hl
4908: 3e 07        ld   a,$07
490a: cd 27 0b     call $0B27
490d: e1           pop  hl
490e: 18 5d        jr   $496D
4910: 00           nop
4911: e6 0c        and  $0C
4913: c6 c8        add  a,$C8
4915: 18 51        jr   $4968
4917: cd fd 61     call $61FD
491a: 21 19 00     ld   hl,$0019
491d: 3a 11 71     ld   a,($7111)
4920: c3 52 47     jp   $4752
4923: cd b1 46     call $46B1
4926: dd 36 08 00  ld   (ix+$08),$00
492a: cf           rst  $08
492b: a4           and  h
492c: 07           rlca
492d: 31 00 00     ld   sp,$0000
4930: 04           inc  b
4931: 04           inc  b
4932: 06 06        ld   b,$06
4934: 18 6e        jr   $49A4
4936: 21 2a 70     ld   hl,$702A
4939: cb 56        bit  2,(hl)
493b: 20 1b        jr   nz,$4958
493d: fd 21 a7 49  ld   iy,$49A7
4941: cd d8 5b     call $5BD8
4944: 38 5e        jr   c,$49A4
4946: 21 2a 70     ld   hl,$702A
4949: cb d6        set  2,(hl)
494b: cd 32 5b     call $5B32
494e: cd 3f 5b     call $5B3F
4951: 3e 15        ld   a,$15
4953: cd 27 0b     call $0B27
4956: 18 4c        jr   $49A4
4958: cb 5e        bit  3,(hl)
495a: 20 19        jr   nz,$4975
495c: dd 7e 12     ld   a,(ix+$12)
495f: 0f           rrca
4960: e6 1c        and  $1C
4962: fe 1c        cp   $1C
4964: 30 07        jr   nc,$496D
4966: c6 a4        add  a,$A4
4968: dd 34 12     inc  (ix+$12)
496b: 18 34        jr   $49A1
496d: cb de        set  3,(hl)
496f: dd 36 08 80  ld   (ix+$08),$80
4973: 18 2f        jr   $49A4
4975: 2e 0e        ld   l,$0E
4977: 01 31 0e     ld   bc,$0E31
497a: 11 15 6b     ld   de,$6B15
497d: cd 60 5b     call $5B60
4980: dd 5e 1c     ld   e,(ix+$1c)
4983: 16 00        ld   d,$00
4985: fd 21 ac 49  ld   iy,$49AC
4989: fd 19        add  iy,de
498b: cd db 5c     call $5CDB
498e: 30 03        jr   nc,$4993
4990: cd 4c 5b     call $5B4C
4993: cd 69 6b     call $6B69
4996: 3a 11 71     ld   a,($7111)
4999: e6 04        and  $04
499b: 3e bc        ld   a,$BC
499d: 20 02        jr   nz,$49A1
499f: 3e 94        ld   a,$94
49a1: dd 77 00     ld   (ix+$00),a
49a4: c3 2d 03     jp   $032D
49a7: 18 30        jr   $49D9
49a9: 08           ex   af,af'
49aa: 08           ex   af,af'
49ab: 00           nop
49ac: 88           adc  a,b
49ad: 07           rlca
49ae: 78           ld   a,b
49af: 0b           dec  bc
49b0: 00           nop
49b1: c8           ret  z
49b2: 0d           dec  c
49b3: 90           sub  b
49b4: 0f           rrca
49b5: 00           nop
49b6: 10 04        djnz $49BC
49b8: b0           or   b
49b9: 04           inc  b
49ba: 00           nop
49bb: 60           ld   h,b
49bc: 01 80 02     ld   bc,$0280
49bf: 00           nop
49c0: 50           ld   d,b
49c1: 00           nop
49c2: 20 01        jr   nz,$49C5
49c4: 04           inc  b
49c5: 50           ld   d,b
49c6: 00           nop
49c7: 20 01        jr   nz,$49CA
49c9: 00           nop
49ca: 80           add  a,b
49cb: 04           inc  b
49cc: b0           or   b
49cd: 04           inc  b
49ce: 00           nop
49cf: e0           ret  po
49d0: 03           inc  bc
49d1: d0           ret  nc
49d2: 05           dec  b
49d3: 08           ex   af,af'
49d4: 60           ld   h,b
49d5: 00           nop
49d6: e0           ret  po
49d7: 00           nop
49d8: 78           ld   a,b
49d9: 00           nop
49da: 08           ex   af,af'
49db: 02           ld   (bc),a
49dc: 78           ld   a,b
49dd: 00           nop
49de: 08           ex   af,af'
49df: 06 a0        ld   b,$A0
49e1: 00           nop
49e2: 28 05        jr   z,$49E9
49e4: cd b1 46     call $46B1
49e7: cf           rst  $08
49e8: a8           xor  b
49e9: 01 39 a0     ld   bc,$A039
49ec: 00           nop
49ed: 04           inc  b
49ee: 04           inc  b
49ef: 08           ex   af,af'
49f0: 09           add  hl,bc
49f1: dd 36 13 04  ld   (ix+$13),$04
49f5: c3 12 62     jp   $6212
49f8: 21 2a 70     ld   hl,$702A
49fb: cb 56        bit  2,(hl)
49fd: 20 20        jr   nz,$4A1F
49ff: cd 32 5b     call $5B32
4a02: dd cb 08 b6  res  6,(ix+$08)
4a06: fd 21 5b 4b  ld   iy,$4B5B
4a0a: cd ce 5b     call $5BCE
4a0d: da cc 4a     jp   c,$4ACC
4a10: 21 2a 70     ld   hl,$702A
4a13: cb d6        set  2,(hl)
4a15: 3a b1 71     ld   a,($71B1)
4a18: fe 03        cp   $03
4a1a: 30 03        jr   nc,$4A1F
4a1c: cd 14 5c     call $5C14
4a1f: 01 39 0e     ld   bc,$0E39
4a22: 11 25 6b     ld   de,$6B25
4a25: cd 8b 5b     call $5B8B
4a28: d2 fd 4a     jp   nc,$4AFD
4a2b: 28 1b        jr   z,$4A48
4a2d: 3a 2a 70     ld   a,($702A)
4a30: e6 30        and  $30
4a32: 28 14        jr   z,$4A48
4a34: dd 36 13 05  ld   (ix+$13),$05
4a38: cd 12 62     call $6212
4a3b: cd cc 4a     call $4ACC
4a3e: 21 2a 70     ld   hl,$702A
4a41: cb ae        res  5,(hl)
4a43: cb a6        res  4,(hl)
4a45: cb de        set  3,(hl)
4a47: c9           ret
4a48: 21 2a 70     ld   hl,$702A
4a4b: cb 6e        bit  5,(hl)
4a4d: 20 74        jr   nz,$4AC3
4a4f: cb 5e        bit  3,(hl)
4a51: 28 19        jr   z,$4A6C
4a53: cd fd 61     call $61FD
4a56: 20 74        jr   nz,$4ACC
4a58: dd 36 12 00  ld   (ix+$12),$00
4a5c: dd 36 13 04  ld   (ix+$13),$04
4a60: cd 12 62     call $6212
4a63: cd cc 4a     call $4ACC
4a66: 21 2a 70     ld   hl,$702A
4a69: cb 9e        res  3,(hl)
4a6b: c9           ret
4a6c: cd 32 5b     call $5B32
4a6f: dd 34 12     inc  (ix+$12)
4a72: 21 2a 70     ld   hl,$702A
4a75: cb 66        bit  4,(hl)
4a77: 20 31        jr   nz,$4AAA
4a79: 3a b1 71     ld   a,($71B1)
4a7c: b7           or   a
4a7d: 28 1d        jr   z,$4A9C
4a7f: dd 7e 12     ld   a,(ix+$12)
4a82: fe 41        cp   $41
4a84: 20 08        jr   nz,$4A8E
4a86: cd 33 4b     call $4B33
4a89: cd 29 4b     call $4B29
4a8c: 18 0e        jr   $4A9C
4a8e: fe 81        cp   $81
4a90: 20 0a        jr   nz,$4A9C
4a92: 3a b1 71     ld   a,($71B1)
4a95: fe 02        cp   $02
4a97: 38 03        jr   c,$4A9C
4a99: cd 0e 4b     call $4B0E
4a9c: cd fd 61     call $61FD
4a9f: 20 2b        jr   nz,$4ACC
4aa1: cd cc 4a     call $4ACC
4aa4: 21 2a 70     ld   hl,$702A
4aa7: cb e6        set  4,(hl)
4aa9: c9           ret
4aaa: dd 7e 12     ld   a,(ix+$12)
4aad: fe df        cp   $DF
4aaf: 20 1b        jr   nz,$4ACC
4ab1: dd 36 12 00  ld   (ix+$12),$00
4ab5: cd 3f 5b     call $5B3F
4ab8: cd cc 4a     call $4ACC
4abb: 21 2a 70     ld   hl,$702A
4abe: cb a6        res  4,(hl)
4ac0: cb ee        set  5,(hl)
4ac2: c9           ret
4ac3: cd cd 5c     call $5CCD
4ac6: da 34 4a     jp   c,$4A34
4ac9: cd 69 6b     call $6B69
4acc: 21 2a 70     ld   hl,$702A
4acf: cb 66        bit  4,(hl)
4ad1: 21 7b 4b     ld   hl,$4B7B
4ad4: 20 0f        jr   nz,$4AE5
4ad6: dd 7e 1c     ld   a,(ix+$1c)
4ad9: b7           or   a
4ada: 21 6f 4b     ld   hl,$4B6F
4add: 28 06        jr   z,$4AE5
4adf: dd 35 1c     dec  (ix+$1c)
4ae2: 21 73 4b     ld   hl,$4B73
4ae5: 3a 11 71     ld   a,($7111)
4ae8: 0f           rrca
4ae9: 0f           rrca
4aea: e6 03        and  $03
4aec: 5f           ld   e,a
4aed: 16 00        ld   d,$00
4aef: 19           add  hl,de
4af0: 5e           ld   e,(hl)
4af1: 21 80 7a     ld   hl,$7A80
4af4: cd c0 05     call $05C0
4af7: 11 80 7a     ld   de,$7A80
4afa: c3 36 04     jp   $0436
4afd: 3a b1 71     ld   a,($71B1)
4b00: fe 03        cp   $03
4b02: 30 03        jr   nc,$4B07
4b04: cd 2b 5c     call $5C2B
4b07: 3e 8e        ld   a,$8E
4b09: 2e 01        ld   l,$01
4b0b: c3 5d 2b     jp   $2B5D
4b0e: cd 33 4b     call $4B33
4b11: d5           push de
4b12: dd 7e 05     ld   a,(ix+$05)
4b15: 82           add  a,d
4b16: 57           ld   d,a
4b17: dd 7e 07     ld   a,(ix+$07)
4b1a: 83           add  a,e
4b1b: 5f           ld   e,a
4b1c: 3a ce 72     ld   a,($72CE)
4b1f: 67           ld   h,a
4b20: 3a d0 72     ld   a,($72D0)
4b23: 6f           ld   l,a
4b24: cd 7a 0a     call $0A7A
4b27: 6f           ld   l,a
4b28: d1           pop  de
4b29: 3e 00        ld   a,$00
4b2b: 01 a0 00     ld   bc,$00A0
4b2e: 26 a0        ld   h,$A0
4b30: c3 e5 54     jp   $54E5
4b33: dd 36 1c 10  ld   (ix+$1c),$10
4b37: dd cb 03 46  bit  0,(ix+$03)
4b3b: 16 f4        ld   d,$F4
4b3d: 1e fc        ld   e,$FC
4b3f: 2e 0c        ld   l,$0C
4b41: c8           ret  z
4b42: 16 0c        ld   d,$0C
4b44: 2e 04        ld   l,$04
4b46: c9           ret
4b47: 98           sbc  a,b
4b48: 0c           inc  c
4b49: 60           ld   h,b
4b4a: 0e 78        ld   c,$78
4b4c: 03           inc  bc
4b4d: 58           ld   e,b
4b4e: 04           inc  b
4b4f: d8           ret  c
4b50: 0d           dec  c
4b51: a0           and  b
4b52: 0f           rrca
4b53: 90           sub  b
4b54: 01 70 02     ld   bc,$0270
4b57: 30 00        jr   nc,$4B59
4b59: 10 01        djnz $4B5C
4b5b: 00           nop
4b5c: 40           ld   b,b
4b5d: 00           nop
4b5e: 28 40        jr   z,$4BA0
4b60: 00           nop
4b61: 00           nop
4b62: 28 10        jr   z,$4B74
4b64: 40           ld   b,b
4b65: 00           nop
4b66: 28 10        jr   z,$4B78
4b68: 40           ld   b,b
4b69: 00           nop
4b6a: 28 10        jr   z,$4B7C
4b6c: 68           ld   l,b
4b6d: 00           nop
4b6e: 28 13        jr   z,$4B83
4b70: 14           inc  d
4b71: 15           dec  d
4b72: 14           inc  d
4b73: 2b           dec  hl
4b74: 2c           inc  l
4b75: 2d           dec  l
4b76: 2c           inc  l
4b77: 16 17        ld   d,$17
4b79: 16 17        ld   d,$17
4b7b: 2e 2f        ld   l,$2F
4b7d: 2e 2f        ld   l,$2F
4b7f: cd b1 4c     call $4CB1
4b82: dd 36 13 02  ld   (ix+$13),$02
4b86: c3 12 62     jp   $6212
4b89: 2e 0d        ld   l,$0D
4b8b: 01 21 0e     ld   bc,$0E21
4b8e: 11 1d 6b     ld   de,$6B1D
4b91: cd 64 5b     call $5B64
4b94: 21 2a 70     ld   hl,$702A
4b97: 28 02        jr   z,$4B9B
4b99: cb e6        set  4,(hl)
4b9b: cb 66        bit  4,(hl)
4b9d: 28 2c        jr   z,$4BCB
4b9f: cd fd 61     call $61FD
4ba2: 20 2b        jr   nz,$4BCF
4ba4: 06 14        ld   b,$14
4ba6: dd 4e 1c     ld   c,(ix+$1c)
4ba9: 3e 04        ld   a,$04
4bab: cd f9 05     call $05F9
4bae: 21 98 71     ld   hl,$7198
4bb1: cb c6        set  0,(hl)
4bb3: 3e 05        ld   a,$05
4bb5: cd 27 0b     call $0B27
4bb8: dd 34 09     inc  (ix+$09)
4bbb: dd 7e 09     ld   a,(ix+$09)
4bbe: fe 04        cp   $04
4bc0: 20 09        jr   nz,$4BCB
4bc2: dd 36 09 00  ld   (ix+$09),$00
4bc6: 21 2a 70     ld   hl,$702A
4bc9: cb a6        res  4,(hl)
4bcb: 1e 18        ld   e,$18
4bcd: 18 02        jr   $4BD1
4bcf: 1e 19        ld   e,$19
4bd1: c3 f1 4a     jp   $4AF1
4bd4: cd b1 4c     call $4CB1
4bd7: dd 36 09 20  ld   (ix+$09),$20
4bdb: dd 36 14 38  ld   (ix+$14),$38
4bdf: dd 36 15 01  ld   (ix+$15),$01
4be3: c9           ret
4be4: 21 2a 70     ld   hl,$702A
4be7: cb 56        bit  2,(hl)
4be9: 20 16        jr   nz,$4C01
4beb: dd 36 08 80  ld   (ix+$08),$80
4bef: fd 21 c1 4c  ld   iy,$4CC1
4bf3: cd d8 5b     call $5BD8
4bf6: da cb 4b     jp   c,$4BCB
4bf9: 21 2a 70     ld   hl,$702A
4bfc: cb d6        set  2,(hl)
4bfe: c3 cb 4b     jp   $4BCB
4c01: dd cb 08 76  bit  6,(ix+$08)
4c05: 28 2e        jr   z,$4C35
4c07: dd cb 08 b6  res  6,(ix+$08)
4c0b: dd 34 10     inc  (ix+$10)
4c0e: dd 7e 10     ld   a,(ix+$10)
4c11: fe 10        cp   $10
4c13: 20 17        jr   nz,$4C2C
4c15: 21 bc 71     ld   hl,$71BC
4c18: cb de        set  3,(hl)
4c1a: 23           inc  hl
4c1b: cb fe        set  7,(hl)
4c1d: 3e 0b        ld   a,$0B
4c1f: cd 27 0b     call $0B27
4c22: cd 0a 0d     call $0D0A
4c25: 3e 07        ld   a,$07
4c27: 2e 0f        ld   l,$0F
4c29: c3 5d 2b     jp   $2B5D
4c2c: dd 36 11 10  ld   (ix+$11),$10
4c30: 3e 07        ld   a,$07
4c32: cd 27 0b     call $0B27
4c35: 21 2a 70     ld   hl,$702A
4c38: cb 5e        bit  3,(hl)
4c3a: 28 3a        jr   z,$4C76
4c3c: 3a c9 72     ld   a,($72C9)
4c3f: fe 18        cp   $18
4c41: 28 1a        jr   z,$4C5D
4c43: dd 5e 14     ld   e,(ix+$14)
4c46: dd 56 15     ld   d,(ix+$15)
4c49: 1b           dec  de
4c4a: dd 73 14     ld   (ix+$14),e
4c4d: dd 72 15     ld   (ix+$15),d
4c50: 7a           ld   a,d
4c51: b3           or   e
4c52: 28 16        jr   z,$4C6A
4c54: cd 69 6b     call $6B69
4c57: 01 21 0e     ld   bc,$0E21
4c5a: cd ad 5b     call $5BAD
4c5d: 3a 11 71     ld   a,($7111)
4c60: e6 04        and  $04
4c62: 1e 18        ld   e,$18
4c64: 20 01        jr   nz,$4C67
4c66: 1c           inc  e
4c67: c3 f1 4a     jp   $4AF1
4c6a: 21 bd 71     ld   hl,$71BD
4c6d: cb f6        set  6,(hl)
4c6f: cb fe        set  7,(hl)
4c71: 3e 87        ld   a,$87
4c73: c3 5d 2b     jp   $2B5D
4c76: 3a 11 71     ld   a,($7111)
4c79: e6 1f        and  $1F
4c7b: c2 cb 4b     jp   nz,$4BCB
4c7e: 3e 08        ld   a,$08
4c80: 1e fc        ld   e,$FC
4c82: 16 f4        ld   d,$F4
4c84: 21 0c 60     ld   hl,$600C
4c87: dd 4e 1c     ld   c,(ix+$1c)
4c8a: 06 00        ld   b,$00
4c8c: dd cb 03 46  bit  0,(ix+$03)
4c90: 28 04        jr   z,$4C96
4c92: 16 0c        ld   d,$0C
4c94: 2e 04        ld   l,$04
4c96: cd e5 54     call $54E5
4c99: da cb 4b     jp   c,$4BCB
4c9c: dd 34 12     inc  (ix+$12)
4c9f: dd 7e 12     ld   a,(ix+$12)
4ca2: fe 08        cp   $08
4ca4: da cb 4b     jp   c,$4BCB
4ca7: 21 2a 70     ld   hl,$702A
4caa: cb de        set  3,(hl)
4cac: cb 96        res  2,(hl)
4cae: c3 cb 4b     jp   $4BCB
4cb1: cd b1 46     call $46B1
4cb4: cf           rst  $08
4cb5: cc 00 21     call z,$2100
4cb8: 00           nop
4cb9: 0c           inc  c
4cba: 08           ex   af,af'
4cbb: 08           ex   af,af'
4cbc: 04           inc  b
4cbd: 04           inc  b
4cbe: c3 32 5b     jp   $5B32
4cc1: 00           nop
4cc2: 38 04        jr   c,$4CC8
4cc4: 04           inc  b
4cc5: cd b1 46     call $46B1
4cc8: dd 36 08 00  ld   (ix+$08),$00
4ccc: cf           rst  $08
4ccd: 00           nop
4cce: 00           nop
4ccf: 27           daa
4cd0: 20 0c        jr   nz,$4CDE
4cd2: 08           ex   af,af'
4cd3: 0c           inc  c
4cd4: 24           inc  h
4cd5: 00           nop
4cd6: dd 7e 0f     ld   a,(ix+$0f)
4cd9: 21 f0 78     ld   hl,$78F0
4cdc: 4e           ld   c,(hl)
4cdd: 77           ld   (hl),a
4cde: dd 71 0f     ld   (ix+$0f),c
4ce1: c9           ret
4ce2: cd c8 4d     call $4DC8
4ce5: 38 12        jr   c,$4CF9
4ce7: 21 e1 71     ld   hl,$71E1
4cea: cb be        res  7,(hl)
4cec: cd d8 4d     call $4DD8
4cef: dd 36 08 00  ld   (ix+$08),$00
4cf3: 3a 29 70     ld   a,($7029)
4cf6: c3 20 06     jp   $0620
4cf9: 21 2a 70     ld   hl,$702A
4cfc: cb 56        bit  2,(hl)
4cfe: 20 20        jr   nz,$4D20
4d00: fd 21 0e 4e  ld   iy,$4E0E
4d04: cd d8 5b     call $5BD8
4d07: 30 05        jr   nc,$4D0E
4d09: 1e 1a        ld   e,$1A
4d0b: c3 c5 4d     jp   $4DC5
4d0e: 21 2a 70     ld   hl,$702A
4d11: cb d6        set  2,(hl)
4d13: cd 14 5c     call $5C14
4d16: 3e 15        ld   a,$15
4d18: cd 27 0b     call $0B27
4d1b: 3e 01        ld   a,$01
4d1d: 32 af 72     ld   ($72AF),a
4d20: 21 2a 70     ld   hl,$702A
4d23: cb 5e        bit  3,(hl)
4d25: 20 1a        jr   nz,$4D41
4d27: dd 7e 12     ld   a,(ix+$12)
4d2a: dd 34 12     inc  (ix+$12)
4d2d: 0f           rrca
4d2e: 0f           rrca
4d2f: e6 0f        and  $0F
4d31: fe 0d        cp   $0D
4d33: 30 06        jr   nc,$4D3B
4d35: c6 1a        add  a,$1A
4d37: 5f           ld   e,a
4d38: c3 c5 4d     jp   $4DC5
4d3b: cb de        set  3,(hl)
4d3d: dd 36 08 80  ld   (ix+$08),$80
4d41: 01 27 0e     ld   bc,$0E27
4d44: 11 2d 6b     ld   de,$6B2D
4d47: cd 8b 5b     call $5B8B
4d4a: 38 0d        jr   c,$4D59
4d4c: cd 2b 5c     call $5C2B
4d4f: cd d8 4d     call $4DD8
4d52: 2e 1b        ld   l,$1B
4d54: 3e 8e        ld   a,$8E
4d56: c3 5d 2b     jp   $2B5D
4d59: 3a 11 71     ld   a,($7111)
4d5c: e6 03        and  $03
4d5e: 20 26        jr   nz,$4D86
4d60: cd 0d 5d     call $5D0D
4d63: fd 21 12 4e  ld   iy,$4E12
4d67: fd 5e 00     ld   e,(iy+$00)
4d6a: fd 56 01     ld   d,(iy+$01)
4d6d: dd 7e 0a     ld   a,(ix+$0a)
4d70: fe 0c        cp   $0C
4d72: 28 08        jr   z,$4D7C
4d74: fd 5e 02     ld   e,(iy+$02)
4d77: fd 56 03     ld   d,(iy+$03)
4d7a: eb           ex   de,hl
4d7b: b7           or   a
4d7c: ed 52        sbc  hl,de
4d7e: 30 03        jr   nc,$4D83
4d80: cd e3 4d     call $4DE3
4d83: cd 69 6b     call $6B69
4d86: 3a 11 71     ld   a,($7111)
4d89: e6 3f        and  $3F
4d8b: 20 04        jr   nz,$4D91
4d8d: dd 36 13 20  ld   (ix+$13),$20
4d91: dd 7e 13     ld   a,(ix+$13)
4d94: b7           or   a
4d95: 28 24        jr   z,$4DBB
4d97: dd 35 13     dec  (ix+$13)
4d9a: fe 1c        cp   $1C
4d9c: 1e 29        ld   e,$29
4d9e: 30 25        jr   nc,$4DC5
4da0: fe 04        cp   $04
4da2: 38 21        jr   c,$4DC5
4da4: fe 10        cp   $10
4da6: 20 0f        jr   nz,$4DB7
4da8: dd 7e 05     ld   a,(ix+$05)
4dab: c6 ec        add  a,$EC
4dad: 4f           ld   c,a
4dae: dd 7e 07     ld   a,(ix+$07)
4db1: c6 0e        add  a,$0E
4db3: 47           ld   b,a
4db4: cd ee 4d     call $4DEE
4db7: 1e 2a        ld   e,$2A
4db9: 18 0a        jr   $4DC5
4dbb: 3a 11 71     ld   a,($7111)
4dbe: 1e 27        ld   e,$27
4dc0: e6 08        and  $08
4dc2: 20 01        jr   nz,$4DC5
4dc4: 1c           inc  e
4dc5: c3 f1 4a     jp   $4AF1
4dc8: dd 7e 05     ld   a,(ix+$05)
4dcb: c6 22        add  a,$22
4dcd: fe e4        cp   $E4
4dcf: d0           ret  nc
4dd0: dd 7e 07     ld   a,(ix+$07)
4dd3: c6 22        add  a,$22
4dd5: fe bc        cp   $BC
4dd7: c9           ret
4dd8: 06 10        ld   b,$10
4dda: dd 7e 0f     ld   a,(ix+$0f)
4ddd: cd 7f 05     call $057F
4de0: c3 d6 4c     jp   $4CD6
4de3: dd 7e 0a     ld   a,(ix+$0a)
4de6: c6 08        add  a,$08
4de8: e6 0f        and  $0F
4dea: dd 77 0a     ld   (ix+$0a),a
4ded: c9           ret
4dee: 3e 2b        ld   a,$2B
4df0: cd f9 05     call $05F9
4df3: d8           ret  c
4df4: e6 7f        and  $7F
4df6: d6 2b        sub  $2B
4df8: 87           add  a,a
4df9: 87           add  a,a
4dfa: 87           add  a,a
4dfb: 87           add  a,a
4dfc: 5f           ld   e,a
4dfd: 16 00        ld   d,$00
4dff: fd 21 91 78  ld   iy,$7891
4e03: fd 19        add  iy,de
4e05: 3a b7 72     ld   a,($72B7)
4e08: f6 10        or   $10
4e0a: fd 77 03     ld   (iy+$03),a
4e0d: c9           ret
4e0e: 00           nop
4e0f: 38 1c        jr   c,$4E2D
4e11: 00           nop
4e12: a0           and  b
4e13: 04           inc  b
4e14: 80           add  a,b
4e15: 05           dec  b
4e16: dd 36 13 00  ld   (ix+$13),$00
4e1a: cf           rst  $08
4e1b: f4 05 1f     call p,$1F05
4e1e: 00           nop
4e1f: 00           nop
4e20: 03           inc  bc
4e21: 03           inc  bc
4e22: 04           inc  b
4e23: 02           ld   (bc),a
4e24: c3 12 62     jp   $6212
4e27: cd 4e 4e     call $4E4E
4e2a: 21 2a 70     ld   hl,$702A
4e2d: cb 56        bit  2,(hl)
4e2f: 20 0e        jr   nz,$4E3F
4e31: fd 21 5f 4e  ld   iy,$4E5F
4e35: cd d8 5b     call $5BD8
4e38: 38 0f        jr   c,$4E49
4e3a: 21 2a 70     ld   hl,$702A
4e3d: cb d6        set  2,(hl)
4e3f: cd fd 61     call $61FD
4e42: 20 05        jr   nz,$4E49
4e44: 3e 05        ld   a,$05
4e46: cd 27 0b     call $0B27
4e49: 1e 38        ld   e,$38
4e4b: c3 f1 4a     jp   $4AF1
4e4e: dd cb 08 76  bit  6,(ix+$08)
4e52: c8           ret  z
4e53: f5           push af
4e54: dd cb 08 b6  res  6,(ix+$08)
4e58: 3e 14        ld   a,$14
4e5a: cd 27 0b     call $0B27
4e5d: f1           pop  af
4e5e: c9           ret
4e5f: ff           rst  $38
4e60: ff           rst  $38
4e61: 08           ex   af,af'
4e62: 00           nop
4e63: cf           rst  $08
4e64: c0           ret  nz
4e65: 01 3a 20     ld   bc,$203A
4e68: 0c           inc  c
4e69: 08           ex   af,af'
4e6a: 08           ex   af,af'
4e6b: 0c           inc  c
4e6c: 0c           inc  c
4e6d: 21 8e 66     ld   hl,$668E
4e70: 01 08 00     ld   bc,$0008
4e73: ed b0        ldir
4e75: dd 36 03 08  ld   (ix+$03),$08
4e79: dd 36 08 00  ld   (ix+$08),$00
4e7d: ef           rst  $28
4e7e: 21 bc 71     ld   hl,$71BC
4e81: cb 7e        bit  7,(hl)
4e83: 20 08        jr   nz,$4E8D
4e85: cb fe        set  7,(hl)
4e87: 2a 2c 84     ld   hl,($842C)
4e8a: c3 90 4e     jp   $4E90
4e8d: 2a 32 84     ld   hl,($8432)
4e90: 22 c4 72     ld   ($72C4),hl
4e93: f7           rst  $30
4e94: dd 36 21 01  ld   (ix+$21),$01
4e98: dd 36 27 2b  ld   (ix+$27),$2B
4e9c: dd 36 2d 03  ld   (ix+$2d),$03
4ea0: dd 36 2e 03  ld   (ix+$2e),$03
4ea4: 3e 6a        ld   a,$6A
4ea6: 06 10        ld   b,$10
4ea8: 21 00 76     ld   hl,$7600
4eab: 11 20 00     ld   de,$0020
4eae: 77           ld   (hl),a
4eaf: 3c           inc  a
4eb0: 19           add  hl,de
4eb1: 10 fb        djnz $4EAE
4eb3: 21 80 7a     ld   hl,$7A80
4eb6: 1e 3d        ld   e,$3D
4eb8: c3 c0 05     jp   $05C0
4ebb: 3a 2a 70     ld   a,($702A)
4ebe: 07           rlca
4ebf: d2 d5 4e     jp   nc,$4ED5
4ec2: 07           rlca
4ec3: d2 f3 4e     jp   nc,$4EF3
4ec6: 07           rlca
4ec7: d2 30 4f     jp   nc,$4F30
4eca: 07           rlca
4ecb: d2 1f 51     jp   nc,$511F
4ece: 07           rlca
4ecf: d2 54 51     jp   nc,$5154
4ed2: c3 72 51     jp   $5172
4ed5: 11 f7 66     ld   de,$66F7
4ed8: cd 36 04     call $0436
4edb: 3a d0 72     ld   a,($72D0)
4ede: fe 30        cp   $30
4ee0: d0           ret  nc
4ee1: 21 d8 72     ld   hl,$72D8
4ee4: cb f6        set  6,(hl)
4ee6: 21 2a 70     ld   hl,$702A
4ee9: cb fe        set  7,(hl)
4eeb: 3e 01        ld   a,$01
4eed: 21 0c 08     ld   hl,$080C
4ef0: c3 e8 43     jp   $43E8
4ef3: 11 f7 66     ld   de,$66F7
4ef6: cd 36 04     call $0436
4ef9: dd cb 08 46  bit  0,(ix+$08)
4efd: 20 07        jr   nz,$4F06
4eff: cd 03 0f     call $0F03
4f02: d8           ret  c
4f03: dd 34 08     inc  (ix+$08)
4f06: dd 35 16     dec  (ix+$16)
4f09: c0           ret  nz
4f0a: 21 d8 72     ld   hl,$72D8
4f0d: cb b6        res  6,(hl)
4f0f: cd 40 0f     call $0F40
4f12: 21 2a 70     ld   hl,$702A
4f15: cb f6        set  6,(hl)
4f17: dd 36 08 80  ld   (ix+$08),$80
4f1b: 3a bd 71     ld   a,($71BD)
4f1e: 0f           rrca
4f1f: d0           ret  nc
4f20: cb ee        set  5,(hl)
4f22: cb e6        set  4,(hl)
4f24: dd 36 10 20  ld   (ix+$10),$20
4f28: 3e fe        ld   a,$FE
4f2a: cd 27 0b     call $0B27
4f2d: c3 5e 51     jp   $515E
4f30: 0e 3a        ld   c,$3A
4f32: cd ad 5b     call $5BAD
4f35: dd cb 08 76  bit  6,(ix+$08)
4f39: 28 16        jr   z,$4F51
4f3b: 3e 07        ld   a,$07
4f3d: cd 27 0b     call $0B27
4f40: dd 35 14     dec  (ix+$14)
4f43: dd cb 08 b6  res  6,(ix+$08)
4f47: dd 7e 11     ld   a,(ix+$11)
4f4a: b7           or   a
4f4b: 20 04        jr   nz,$4F51
4f4d: dd 36 11 05  ld   (ix+$11),$05
4f51: 3a f9 72     ld   a,($72F9)
4f54: b7           or   a
4f55: cc 7b 4f     call z,$4F7B
4f58: 3d           dec  a
4f59: ca b3 4f     jp   z,$4FB3
4f5c: 3d           dec  a
4f5d: ca b9 4f     jp   z,$4FB9
4f60: 3d           dec  a
4f61: ca bf 4f     jp   z,$4FBF
4f64: 3d           dec  a
4f65: ca 3d 50     jp   z,$503D
4f68: 3d           dec  a
4f69: ca 60 50     jp   z,$5060
4f6c: 11 07 67     ld   de,$6707
4f6f: cd 36 04     call $0436
4f72: dd 35 15     dec  (ix+$15)
4f75: ca 7c 50     jp   z,$507C
4f78: c3 83 50     jp   $5083
4f7b: 3a fd 72     ld   a,($72FD)
4f7e: b7           or   a
4f7f: fa 01 51     jp   m,$5101
4f82: 2a fb 72     ld   hl,($72FB)
4f85: 7e           ld   a,(hl)
4f86: b7           or   a
4f87: 20 04        jr   nz,$4F8D
4f89: 21 bb 66     ld   hl,$66BB
4f8c: 7e           ld   a,(hl)
4f8d: cb 7f        bit  7,a
4f8f: 28 05        jr   z,$4F96
4f91: 23           inc  hl
4f92: 46           ld   b,(hl)
4f93: dd 70 15     ld   (ix+$15),b
4f96: 32 f9 72     ld   ($72F9),a
4f99: 23           inc  hl
4f9a: 22 fb 72     ld   ($72FB),hl
4f9d: 08           ex   af,af'
4f9e: 3a ce 72     ld   a,($72CE)
4fa1: dd be 05     cp   (ix+$05)
4fa4: 30 07        jr   nc,$4FAD
4fa6: dd cb 03 86  res  0,(ix+$03)
4faa: c3 b1 4f     jp   $4FB1
4fad: dd cb 03 c6  set  0,(ix+$03)
4fb1: 08           ex   af,af'
4fb2: c9           ret
4fb3: 11 80 ff     ld   de,$FF80
4fb6: c3 c2 4f     jp   $4FC2
4fb9: 11 80 00     ld   de,$0080
4fbc: c3 c2 4f     jp   $4FC2
4fbf: 11 00 00     ld   de,$0000
4fc2: 3a fe 72     ld   a,($72FE)
4fc5: d6 10        sub  $10
4fc7: 38 60        jr   c,$5029
4fc9: fe 30        cp   $30
4fcb: 30 5c        jr   nc,$5029
4fcd: 2a ed 72     ld   hl,($72ED)
4fd0: 19           add  hl,de
4fd1: 22 ed 72     ld   ($72ED),hl
4fd4: 5f           ld   e,a
4fd5: 16 00        ld   d,$00
4fd7: 21 69 68     ld   hl,$6869
4fda: 19           add  hl,de
4fdb: 5a           ld   e,d
4fdc: 56           ld   d,(hl)
4fdd: cb 2a        sra  d
4fdf: cb 1b        rr   e
4fe1: 2a ef 72     ld   hl,($72EF)
4fe4: 19           add  hl,de
4fe5: 22 ef 72     ld   ($72EF),hl
4fe8: fe 14        cp   $14
4fea: 30 06        jr   nc,$4FF2
4fec: 11 07 67     ld   de,$6707
4fef: c3 2c 50     jp   $502C
4ff2: fe 18        cp   $18
4ff4: 20 23        jr   nz,$5019
4ff6: 3e 04        ld   a,$04
4ff8: 1e f8        ld   e,$F8
4ffa: 26 80        ld   h,$80
4ffc: dd cb 03 46  bit  0,(ix+$03)
5000: 20 07        jr   nz,$5009
5002: 16 ec        ld   d,$EC
5004: 2e 0b        ld   l,$0B
5006: c3 0d 50     jp   $500D
5009: 16 14        ld   d,$14
500b: 2e 05        ld   l,$05
500d: 01 20 00     ld   bc,$0020
5010: cd e5 54     call $54E5
5013: 11 47 67     ld   de,$6747
5016: c3 2c 50     jp   $502C
5019: fe 1c        cp   $1C
501b: 30 06        jr   nc,$5023
501d: 11 47 67     ld   de,$6747
5020: c3 2c 50     jp   $502C
5023: 11 07 67     ld   de,$6707
5026: c3 2c 50     jp   $502C
5029: 11 37 67     ld   de,$6737
502c: cd 36 04     call $0436
502f: dd 34 15     inc  (ix+$15)
5032: dd 7e 15     ld   a,(ix+$15)
5035: fe 50        cp   $50
5037: ca 7c 50     jp   z,$507C
503a: c3 83 50     jp   $5083
503d: cd 69 6b     call $6B69
5040: dd cb 15 5e  bit  3,(ix+$15)
5044: 20 06        jr   nz,$504C
5046: 11 17 67     ld   de,$6717
5049: c3 4f 50     jp   $504F
504c: 11 27 67     ld   de,$6727
504f: cd 36 04     call $0436
5052: dd 34 15     inc  (ix+$15)
5055: 3a fe 72     ld   a,($72FE)
5058: fe 20        cp   $20
505a: ca 7c 50     jp   z,$507C
505d: c3 83 50     jp   $5083
5060: 11 5c 67     ld   de,$675C
5063: cd 36 04     call $0436
5066: dd 34 15     inc  (ix+$15)
5069: dd 7e 15     ld   a,(ix+$15)
506c: fe 08        cp   $08
506e: 20 04        jr   nz,$5074
5070: dd 36 28 80  ld   (ix+$28),$80
5074: fe 30        cp   $30
5076: ca 7c 50     jp   z,$507C
5079: c3 83 50     jp   $5083
507c: af           xor  a
507d: 32 f9 72     ld   ($72F9),a
5080: 32 fe 72     ld   ($72FE),a
5083: 3a 11 73     ld   a,($7311)
5086: cb 7f        bit  7,a
5088: c8           ret  z
5089: dd 21 09 73  ld   ix,$7309
508d: dd cb 08 b6  res  6,(ix+$08)
5091: 0f           rrca
5092: da bb 50     jp   c,$50BB
5095: dd 34 08     inc  (ix+$08)
5098: dd 36 10 00  ld   (ix+$10),$00
509c: 3a ec 72     ld   a,($72EC)
509f: 32 0c 73     ld   ($730C),a
50a2: dd 46 e5     ld   b,(ix-$1b)
50a5: 0f           rrca
50a6: 38 09        jr   c,$50B1
50a8: 3e e4        ld   a,$E4
50aa: dd 36 0b 00  ld   (ix+$0b),$00
50ae: c3 b7 50     jp   $50B7
50b1: 3e 1c        ld   a,$1C
50b3: dd 36 0c 00  ld   (ix+$0c),$00
50b7: 80           add  a,b
50b8: 32 0e 73     ld   ($730E),a
50bb: 3a 19 73     ld   a,($7319)
50be: fe 28        cp   $28
50c0: ca f4 50     jp   z,$50F4
50c3: 0f           rrca
50c4: e6 1e        and  $1E
50c6: 5f           ld   e,a
50c7: 16 00        ld   d,$00
50c9: 21 e3 66     ld   hl,$66E3
50cc: 19           add  hl,de
50cd: 5e           ld   e,(hl)
50ce: 23           inc  hl
50cf: 56           ld   d,(hl)
50d0: 3a 11 71     ld   a,($7111)
50d3: e6 03        and  $03
50d5: c6 04        add  a,$04
50d7: 32 0b 73     ld   ($730B),a
50da: cd 36 04     call $0436
50dd: 3a 19 73     ld   a,($7319)
50e0: 87           add  a,a
50e1: dd cb 03 46  bit  0,(ix+$03)
50e5: 20 06        jr   nz,$50ED
50e7: dd 77 0c     ld   (ix+$0c),a
50ea: c3 f0 50     jp   $50F0
50ed: dd 77 0b     ld   (ix+$0b),a
50f0: dd 34 10     inc  (ix+$10)
50f3: c9           ret
50f4: 3a 18 73     ld   a,($7318)
50f7: 06 0a        ld   b,$0A
50f9: cd 7f 05     call $057F
50fc: dd 36 08 00  ld   (ix+$08),$00
5100: c9           ret
5101: e1           pop  hl
5102: 21 d8 72     ld   hl,$72D8
5105: cb f6        set  6,(hl)
5107: dd 36 10 20  ld   (ix+$10),$20
510b: dd 36 02 3a  ld   (ix+$02),$3A
510f: dd cb 03 c6  set  0,(ix+$03)
5113: 21 2a 70     ld   hl,$702A
5116: cb ee        set  5,(hl)
5118: dd 36 0a 04  ld   (ix+$0a),$04
511c: c3 26 51     jp   $5126
511f: 3a ee 72     ld   a,($72EE)
5122: fe 78        cp   $78
5124: 30 14        jr   nc,$513A
5126: cd 69 6b     call $6B69
5129: 11 17 67     ld   de,$6717
512c: 3a 11 71     ld   a,($7111)
512f: cb 5f        bit  3,a
5131: ca 36 04     jp   z,$0436
5134: 11 27 67     ld   de,$6727
5137: c3 36 04     jp   $0436
513a: 21 2a 70     ld   hl,$702A
513d: cb e6        set  4,(hl)
513f: 3e fe        ld   a,$FE
5141: cd 27 0b     call $0B27
5144: ef           rst  $28
5145: 2a 34 84     ld   hl,($8434)
5148: 22 c4 72     ld   ($72C4),hl
514b: f7           rst  $30
514c: 3e 01        ld   a,$01
514e: 21 0c 08     ld   hl,$080C
5151: cd e8 43     call $43E8
5154: 3a 11 71     ld   a,($7111)
5157: e6 07        and  $07
5159: 37           scf
515a: cc 03 0f     call z,$0F03
515d: d8           ret  c
515e: 21 2a 70     ld   hl,$702A
5161: cb de        set  3,(hl)
5163: 3e 13        ld   a,$13
5165: cd 74 0b     call $0B74
5168: 3e 18        ld   a,$18
516a: cd 74 0b     call $0B74
516d: 3e 1b        ld   a,$1B
516f: cd 74 0b     call $0B74
5172: dd 35 10     dec  (ix+$10)
5175: c0           ret  nz
5176: 3e 14        ld   a,$14
5178: cd 74 0b     call $0B74
517b: 3e 19        ld   a,$19
517d: cd 74 0b     call $0B74
5180: 3e 1c        ld   a,$1C
5182: cd 74 0b     call $0B74
5185: cd 40 0f     call $0F40
5188: dd 36 1e 98  ld   (ix+$1e),$98
518c: dd 36 1f 51  ld   (ix+$1f),$51
5190: dd 36 10 20  ld   (ix+$10),$20
5194: dd 36 11 21  ld   (ix+$11),$21
5198: dd 35 10     dec  (ix+$10)
519b: 11 00 38     ld   de,$3800
519e: ed 4b ed 72  ld   bc,($72ED)
51a2: d9           exx
51a3: 21 6a 00     ld   hl,$006A
51a6: cd 5d 54     call $545D
51a9: 11 00 28     ld   de,$2800
51ac: ed 4b ed 72  ld   bc,($72ED)
51b0: d9           exx
51b1: 21 6c 00     ld   hl,$006C
51b4: cd 5d 54     call $545D
51b7: 11 00 30     ld   de,$3000
51ba: 2a ed 72     ld   hl,($72ED)
51bd: 01 00 f8     ld   bc,$F800
51c0: 09           add  hl,bc
51c1: 4d           ld   c,l
51c2: 44           ld   b,h
51c3: d9           exx
51c4: 21 6e 00     ld   hl,$006E
51c7: cd 5d 54     call $545D
51ca: 11 00 30     ld   de,$3000
51cd: 2a ed 72     ld   hl,($72ED)
51d0: 01 00 08     ld   bc,$0800
51d3: 09           add  hl,bc
51d4: 4d           ld   c,l
51d5: 44           ld   b,h
51d6: d9           exx
51d7: 21 70 00     ld   hl,$0070
51da: cd 5d 54     call $545D
51dd: dd cb 10 7e  bit  7,(ix+$10)
51e1: c8           ret  z
51e2: dd 35 11     dec  (ix+$11)
51e5: 28 30        jr   z,$5217
51e7: af           xor  a
51e8: 06 08        ld   b,$08
51ea: cd 7f 05     call $057F
51ed: dd 7e 11     ld   a,(ix+$11)
51f0: e6 03        and  $03
51f2: c0           ret  nz
51f3: dd cb 11 56  bit  2,(ix+$11)
51f7: 28 0f        jr   z,$5208
51f9: 3e 14        ld   a,$14
51fb: cd 74 0b     call $0B74
51fe: 3e 19        ld   a,$19
5200: cd 74 0b     call $0B74
5203: 3e 1c        ld   a,$1C
5205: c3 74 0b     jp   $0B74
5208: 3e 15        ld   a,$15
520a: cd 74 0b     call $0B74
520d: 3e 1a        ld   a,$1A
520f: cd 74 0b     call $0B74
5212: 3e 1d        ld   a,$1D
5214: c3 74 0b     jp   $0B74
5217: 21 bd 71     ld   hl,$71BD
521a: cb c6        set  0,(hl)
521c: 21 d8 72     ld   hl,$72D8
521f: cb b6        res  6,(hl)
5221: 3e 6a        ld   a,$6A
5223: 06 10        ld   b,$10
5225: cd 7f 05     call $057F
5228: 3e 14        ld   a,$14
522a: cd 74 0b     call $0B74
522d: 3e 21        ld   a,$21
522f: cd 27 0b     call $0B27
5232: 1e 00        ld   e,$00
5234: 21 80 7a     ld   hl,$7A80
5237: cd c0 05     call $05C0
523a: 1e 01        ld   e,$01
523c: 21 c0 7a     ld   hl,$7AC0
523f: cd c0 05     call $05C0
5242: 21 96 66     ld   hl,$6696
5245: 11 e9 72     ld   de,$72E9
5248: 01 13 00     ld   bc,$0013
524b: ed b0        ldir
524d: 11 07 73     ld   de,$7307
5250: 0e 12        ld   c,$12
5252: ed b0        ldir
5254: dd 36 02 3c  ld   (ix+$02),$3C
5258: 3a fb 72     ld   a,($72FB)
525b: b7           or   a
525c: 28 09        jr   z,$5267
525e: dd 35 12     dec  (ix+$12)
5261: 28 04        jr   z,$5267
5263: dd 36 02 01  ld   (ix+$02),$01
5267: dd 34 11     inc  (ix+$11)
526a: dd cb 08 76  bit  6,(ix+$08)
526e: 28 0a        jr   z,$527A
5270: 11 00 05     ld   de,$0500
5273: cd e9 05     call $05E9
5276: dd cb 08 b6  res  6,(ix+$08)
527a: dd cb 11 7e  bit  7,(ix+$11)
527e: 20 07        jr   nz,$5287
5280: dd 36 0a 40  ld   (ix+$0a),$40
5284: c3 8b 52     jp   $528B
5287: dd 36 0a 00  ld   (ix+$0a),$00
528b: cd 23 0a     call $0A23
528e: 11 80 7a     ld   de,$7A80
5291: cd 36 04     call $0436
5294: c3 97 52     jp   $5297
5297: 3a fa 72     ld   a,($72FA)
529a: 47           ld   b,a
529b: e6 07        and  $07
529d: c2 b5 52     jp   nz,$52B5
52a0: 78           ld   a,b
52a1: 0f           rrca
52a2: 0f           rrca
52a3: 0f           rrca
52a4: e6 0f        and  $0F
52a6: 5f           ld   e,a
52a7: 16 00        ld   d,$00
52a9: 21 8e 67     ld   hl,$678E
52ac: 19           add  hl,de
52ad: 4e           ld   c,(hl)
52ae: 06 18        ld   b,$18
52b0: 3e 16        ld   a,$16
52b2: cd f9 05     call $05F9
52b5: 3a f3 72     ld   a,($72F3)
52b8: 32 13 73     ld   ($7313),a
52bb: dd 21 09 73  ld   ix,$7309
52bf: dd cb 08 76  bit  6,(ix+$08)
52c3: 28 41        jr   z,$5306
52c5: dd 35 f0     dec  (ix-$10)
52c8: ca 13 53     jp   z,$5313
52cb: dd cb e8 b6  res  6,(ix-$18)
52cf: dd 7e f0     ld   a,(ix-$10)
52d2: fe 20        cp   $20
52d4: 28 0f        jr   z,$52E5
52d6: fe 10        cp   $10
52d8: 20 17        jr   nz,$52F1
52da: 21 80 7a     ld   hl,$7A80
52dd: 1e 03        ld   e,$03
52df: cd c0 05     call $05C0
52e2: c3 f1 52     jp   $52F1
52e5: dd 36 e1 06  ld   (ix-$1f),$06
52e9: 21 80 7a     ld   hl,$7A80
52ec: 1e 02        ld   e,$02
52ee: cd c0 05     call $05C0
52f1: 3a fb 72     ld   a,($72FB)
52f4: b7           or   a
52f5: 20 04        jr   nz,$52FB
52f7: dd 36 f2 03  ld   (ix-$0e),$03
52fb: 11 02 00     ld   de,$0002
52fe: cd e9 05     call $05E9
5301: 3e 07        ld   a,$07
5303: cd 27 0b     call $0B27
5306: dd cb 08 b6  res  6,(ix+$08)
530a: cd 23 0a     call $0A23
530d: 11 c0 7a     ld   de,$7AC0
5310: c3 36 04     jp   $0436
5313: dd 21 e9 72  ld   ix,$72E9
5317: 3e fe        ld   a,$FE
5319: cd 27 0b     call $0B27
531c: 21 d8 72     ld   hl,$72D8
531f: cb fe        set  7,(hl)
5321: dd 36 08 00  ld   (ix+$08),$00
5325: dd 36 28 00  ld   (ix+$28),$00
5329: 21 f9 75     ld   hl,$75F9
532c: 11 20 00     ld   de,$0020
532f: 06 15        ld   b,$15
5331: cb f6        set  6,(hl)
5333: 19           add  hl,de
5334: 10 fb        djnz $5331
5336: e7           rst  $20
5337: 51           ld   d,c
5338: 06 01        ld   b,$01
533a: dd 36 0f 02  ld   (ix+$0f),$02
533e: dd 36 2f 00  ld   (ix+$2f),$00
5342: dd 36 20 b1  ld   (ix+$20),$B1
5346: dd 36 21 03  ld   (ix+$21),$03
534a: dd 36 22 3d  ld   (ix+$22),$3D
534e: 1e 04        ld   e,$04
5350: 21 80 7a     ld   hl,$7A80
5353: cd c0 05     call $05C0
5356: 21 64 53     ld   hl,$5364
5359: 22 07 73     ld   ($7307),hl
535c: dd 36 25 80  ld   (ix+$25),$80
5360: dd 36 10 00  ld   (ix+$10),$00
5364: dd 7e 10     ld   a,(ix+$10)
5367: dd 34 10     inc  (ix+$10)
536a: fe 40        cp   $40
536c: da 85 53     jp   c,$5385
536f: d6 20        sub  $20
5371: fe 70        cp   $70
5373: 28 1e        jr   z,$5393
5375: 5f           ld   e,a
5376: e6 07        and  $07
5378: 20 0b        jr   nz,$5385
537a: 7b           ld   a,e
537b: 0f           rrca
537c: 0f           rrca
537d: 0f           rrca
537e: 5f           ld   e,a
537f: 21 80 7a     ld   hl,$7A80
5382: cd c0 05     call $05C0
5385: 11 80 7a     ld   de,$7A80
5388: cd 36 04     call $0436
538b: 11 20 00     ld   de,$0020
538e: dd 19        add  ix,de
5390: c3 2d 03     jp   $032D
5393: af           xor  a
5394: 06 0c        ld   b,$0C
5396: cd 7f 05     call $057F
5399: 2a 0d 73     ld   hl,($730D)
539c: 22 ed 72     ld   ($72ED),hl
539f: 3a 10 73     ld   a,($7310)
53a2: 32 f0 72     ld   ($72F0),a
53a5: 21 af 53     ld   hl,$53AF
53a8: 22 07 73     ld   ($7307),hl
53ab: e7           rst  $20
53ac: b1           or   c
53ad: 03           inc  bc
53ae: 3d           dec  a
53af: dd 7e 07     ld   a,(ix+$07)
53b2: fe 26        cp   $26
53b4: ca bd 53     jp   z,$53BD
53b7: dd 35 07     dec  (ix+$07)
53ba: c3 2d 03     jp   $032D
53bd: 21 e3 53     ld   hl,$53E3
53c0: 22 07 73     ld   ($7307),hl
53c3: ef           rst  $28
53c4: 2a 1a 84     ld   hl,($841A)
53c7: 11 e9 72     ld   de,$72E9
53ca: cd ca 09     call $09CA
53cd: f7           rst  $30
53ce: dd 36 10 24  ld   (ix+$10),$24
53d2: 06 1a        ld   b,$1A
53d4: 0e 11        ld   c,$11
53d6: 3e 16        ld   a,$16
53d8: cd f9 05     call $05F9
53db: 0d           dec  c
53dc: 20 f8        jr   nz,$53D6
53de: 3e 2c        ld   a,$2C
53e0: cd 27 0b     call $0B27
53e3: dd 35 10     dec  (ix+$10)
53e6: c2 2d 03     jp   nz,$032D
53e9: cd 72 05     call $0572
53ec: dd 36 0f 6a  ld   (ix+$0f),$6A
53f0: dd 36 08 80  ld   (ix+$08),$80
53f4: dd 36 02 02  ld   (ix+$02),$02
53f8: af           xor  a
53f9: 32 00 76     ld   ($7600),a
53fc: 3e 08        ld   a,$08
53fe: 32 20 76     ld   ($7620),a
5401: 21 07 54     ld   hl,$5407
5404: 22 07 73     ld   ($7307),hl
5407: dd cb 08 76  bit  6,(ix+$08)
540b: 28 16        jr   z,$5423
540d: 3e 41        ld   a,$41
540f: 32 ae 72     ld   ($72AE),a
5412: dd 7e 05     ld   a,(ix+$05)
5415: fe 58        cp   $58
5417: 28 22        jr   z,$543B
5419: 30 08        jr   nc,$5423
541b: dd 36 0a 04  ld   (ix+$0a),$04
541f: dd cb 03 86  res  0,(ix+$03)
5423: cd 69 6b     call $6B69
5426: 3a 11 71     ld   a,($7111)
5429: e6 0c        and  $0C
542b: 0f           rrca
542c: 0f           rrca
542d: 5f           ld   e,a
542e: 16 00        ld   d,$00
5430: 21 3b 59     ld   hl,$593B
5433: 19           add  hl,de
5434: 7e           ld   a,(hl)
5435: dd 77 00     ld   (ix+$00),a
5438: c3 2d 03     jp   $032D
543b: 3a 11 71     ld   a,($7111)
543e: e6 08        and  $08
5440: c6 d8        add  a,$D8
5442: dd 77 00     ld   (ix+$00),a
5445: cd 2d 03     call $032D
5448: dd cb 08 46  bit  0,(ix+$08)
544c: c0           ret  nz
544d: 3a af 72     ld   a,($72AF)
5450: 0f           rrca
5451: d0           ret  nc
5452: dd 34 08     inc  (ix+$08)
5455: 3e 30        ld   a,$30
5457: 01 00 04     ld   bc,$0400
545a: c3 f9 05     jp   $05F9
545d: 3a 11 71     ld   a,($7111)
5460: e6 04        and  $04
5462: c6 b4        add  a,$B4
5464: 4f           ld   c,a
5465: 06 02        ld   b,$02
5467: 11 11 08     ld   de,$0811
546a: d9           exx
546b: c3 e8 03     jp   $03E8
546e: 3a 29 70     ld   a,($7029)
5471: e6 7f        and  $7F
5473: d6 2b        sub  $2B
5475: 87           add  a,a
5476: 87           add  a,a
5477: 87           add  a,a
5478: 87           add  a,a
5479: 5f           ld   e,a
547a: 16 00        ld   d,$00
547c: dd 21 91 78  ld   ix,$7891
5480: dd 19        add  ix,de
5482: cd f6 0a     call $0AF6
5485: dd cb 03 66  bit  4,(ix+$03)
5489: c2 9e 3d     jp   nz,$3D9E
548c: 2a 2b 70     ld   hl,($702B)
548f: 7c           ld   a,h
5490: b5           or   l
5491: 28 45        jr   z,$54D8
5493: 2b           dec  hl
5494: 22 2b 70     ld   ($702B),hl
5497: cd 7c 55     call $557C
549a: 30 3c        jr   nc,$54D8
549c: dd cb 08 76  bit  6,(ix+$08)
54a0: 20 36        jr   nz,$54D8
54a2: cd 69 6b     call $6B69
54a5: dd 7e 01     ld   a,(ix+$01)
54a8: e6 f8        and  $F8
54aa: 0f           rrca
54ab: 0f           rrca
54ac: 5f           ld   e,a
54ad: 16 00        ld   d,$00
54af: ef           rst  $28
54b0: 2a 56 84     ld   hl,($8456)
54b3: 19           add  hl,de
54b4: 5e           ld   e,(hl)
54b5: 23           inc  hl
54b6: 56           ld   d,(hl)
54b7: 21 06 00     ld   hl,$0006
54ba: 19           add  hl,de
54bb: eb           ex   de,hl
54bc: 21 2a 70     ld   hl,$702A
54bf: 7e           ld   a,(hl)
54c0: 34           inc  (hl)
54c1: 6f           ld   l,a
54c2: 26 00        ld   h,$00
54c4: 19           add  hl,de
54c5: 7e           ld   a,(hl)
54c6: 08           ex   af,af'
54c7: f7           rst  $30
54c8: 08           ex   af,af'
54c9: fe ff        cp   $FF
54cb: 28 06        jr   z,$54D3
54cd: dd 77 00     ld   (ix+$00),a
54d0: c3 fa 04     jp   $04FA
54d3: af           xor  a
54d4: 32 2a 70     ld   ($702A),a
54d7: c9           ret
54d8: cd 7a 05     call $057A
54db: dd 36 08 00  ld   (ix+$08),$00
54df: 3a 29 70     ld   a,($7029)
54e2: c3 20 06     jp   $0620
54e5: 08           ex   af,af'
54e6: d9           exx
54e7: 3e 2b        ld   a,$2B
54e9: cd f6 05     call $05F6
54ec: d8           ret  c
54ed: f5           push af
54ee: e6 7f        and  $7F
54f0: d6 2b        sub  $2B
54f2: 87           add  a,a
54f3: 87           add  a,a
54f4: 87           add  a,a
54f5: 87           add  a,a
54f6: 5f           ld   e,a
54f7: 16 00        ld   d,$00
54f9: fd 21 91 78  ld   iy,$7891
54fd: fd 19        add  iy,de
54ff: 08           ex   af,af'
5500: 07           rlca
5501: 4f           ld   c,a
5502: 0f           rrca
5503: 0f           rrca
5504: 5f           ld   e,a
5505: 16 00        ld   d,$00
5507: e5           push hl
5508: ef           rst  $28
5509: 2a 56 84     ld   hl,($8456)
550c: 19           add  hl,de
550d: 5e           ld   e,(hl)
550e: 23           inc  hl
550f: 56           ld   d,(hl)
5510: 1a           ld   a,(de)
5511: b1           or   c
5512: fd 77 01     ld   (iy+$01),a
5515: 13           inc  de
5516: 1a           ld   a,(de)
5517: fd 77 02     ld   (iy+$02),a
551a: 13           inc  de
551b: 1a           ld   a,(de)
551c: fd 77 0b     ld   (iy+$0b),a
551f: 13           inc  de
5520: 1a           ld   a,(de)
5521: fd 77 0c     ld   (iy+$0c),a
5524: 13           inc  de
5525: 1a           ld   a,(de)
5526: fd 77 0d     ld   (iy+$0d),a
5529: 13           inc  de
552a: 1a           ld   a,(de)
552b: fd 77 0e     ld   (iy+$0e),a
552e: f7           rst  $30
552f: d9           exx
5530: dd 7e 05     ld   a,(ix+$05)
5533: 82           add  a,d
5534: fd 77 05     ld   (iy+$05),a
5537: dd 7e 07     ld   a,(ix+$07)
553a: 83           add  a,e
553b: fd 77 07     ld   (iy+$07),a
553e: 3a b7 72     ld   a,($72B7)
5541: 5f           ld   e,a
5542: 7d           ld   a,l
5543: fe 09        cp   $09
5545: 3e 00        ld   a,$00
5547: 30 01        jr   nc,$554A
5549: 3c           inc  a
554a: b3           or   e
554b: fd 77 03     ld   (iy+$03),a
554e: fd 36 08 80  ld   (iy+$08),$80
5552: fd 74 09     ld   (iy+$09),h
5555: fd 75 0a     ld   (iy+$0a),l
5558: e1           pop  hl
5559: 70           ld   (hl),b
555a: 2b           dec  hl
555b: 71           ld   (hl),c
555c: dd e5        push ix
555e: fd e5        push iy
5560: dd e1        pop  ix
5562: cd 7c 55     call $557C
5565: dd e1        pop  ix
5567: c1           pop  bc
5568: d2 72 55     jp   nc,$5572
556b: 3e 06        ld   a,$06
556d: cd 27 0b     call $0B27
5570: af           xor  a
5571: c9           ret
5572: 78           ld   a,b
5573: fd 36 08 00  ld   (iy+$08),$00
5577: cd 20 06     call $0620
557a: 37           scf
557b: c9           ret
557c: dd 7e 05     ld   a,(ix+$05)
557f: c6 02        add  a,$02
5581: fe a4        cp   $A4
5583: d0           ret  nc
5584: dd 7e 07     ld   a,(ix+$07)
5587: c6 02        add  a,$02
5589: fe 7c        cp   $7C
558b: c9           ret
558c: 3a ad 71     ld   a,($71AD)
558f: 07           rlca
5590: da 91 56     jp   c,$5691
5593: 21 2c 70     ld   hl,$702C
5596: cb 46        bit  0,(hl)
5598: c2 a3 55     jp   nz,$55A3
559b: cb c6        set  0,(hl)
559d: 2b           dec  hl
559e: 36 6c        ld   (hl),$6C
55a0: c3 68 15     jp   $1568
55a3: cb 4e        bit  1,(hl)
55a5: 20 0c        jr   nz,$55B3
55a7: cd 59 16     call $1659
55aa: 21 2b 70     ld   hl,$702B
55ad: 35           dec  (hl)
55ae: c0           ret  nz
55af: 23           inc  hl
55b0: cb ce        set  1,(hl)
55b2: c9           ret
55b3: cb 56        bit  2,(hl)
55b5: 20 29        jr   nz,$55E0
55b7: cb d6        set  2,(hl)
55b9: ef           rst  $28
55ba: 0e 00        ld   c,$00
55bc: d9           exx
55bd: 01 0a 08     ld   bc,$080A
55c0: ed 5b 2e 84  ld   de,($842E)
55c4: 21 00 03     ld   hl,$0300
55c7: cd 47 43     call $4347
55ca: ef           rst  $28
55cb: 0e 01        ld   c,$01
55cd: d9           exx
55ce: 01 0a 08     ld   bc,$080A
55d1: ed 5b 30 84  ld   de,($8430)
55d5: 21 00 03     ld   hl,$0300
55d8: cd 47 43     call $4347
55db: 3e 01        ld   a,$01
55dd: c3 35 06     jp   $0635
55e0: cb 5e        bit  3,(hl)
55e2: 20 23        jr   nz,$5607
55e4: cb de        set  3,(hl)
55e6: cd c5 16     call $16C5
55e9: 21 00 1c     ld   hl,$1C00
55ec: 01 28 04     ld   bc,$0428
55ef: 11 30 00     ld   de,$0030
55f2: cd c7 06     call $06C7
55f5: 3e 01        ld   a,$01
55f7: cd f6 05     call $05F6
55fa: 01 00 00     ld   bc,$0000
55fd: 3e 30        ld   a,$30
55ff: cd f9 05     call $05F9
5602: 3e 01        ld   a,$01
5604: c3 35 06     jp   $0635
5607: cb 66        bit  4,(hl)
5609: 20 2d        jr   nz,$5638
560b: 21 dd 71     ld   hl,$71DD
560e: cb 5e        bit  3,(hl)
5610: c8           ret  z
5611: cb d6        set  2,(hl)
5613: 21 2c 70     ld   hl,$702C
5616: cb e6        set  4,(hl)
5618: cd 97 56     call $5697
561b: 3e 01        ld   a,$01
561d: cd 20 06     call $0620
5620: 3e 30        ld   a,$30
5622: cd 20 06     call $0620
5625: cd 9b 05     call $059B
5628: 21 c9 72     ld   hl,$72C9
562b: 11 ca 72     ld   de,$72CA
562e: 01 1f 00     ld   bc,$001F
5631: 36 00        ld   (hl),$00
5633: ed b0        ldir
5635: c3 da 16     jp   $16DA
5638: cb 6e        bit  5,(hl)
563a: 20 1b        jr   nz,$5657
563c: 3a cb 71     ld   a,($71CB)
563f: d3 70        out  ($70),a
5641: cd 89 16     call $1689
5644: cd 9b 0f     call $0F9B
5647: cd ad 16     call $16AD
564a: 21 2b 70     ld   hl,$702B
564d: 35           dec  (hl)
564e: c2 30 00     jp   nz,$0030
5651: 23           inc  hl
5652: cb ee        set  5,(hl)
5654: c3 f4 15     jp   $15F4
5657: cb 76        bit  6,(hl)
5659: 20 20        jr   nz,$567B
565b: cb f6        set  6,(hl)
565d: cd a3 56     call $56A3
5660: cd fa 1a     call $1AFA
5663: cd 37 0c     call $0C37
5666: 3e 01        ld   a,$01
5668: cd f6 05     call $05F6
566b: 01 00 00     ld   bc,$0000
566e: 3e 30        ld   a,$30
5670: cd f9 05     call $05F9
5673: 01 00 01     ld   bc,$0100
5676: 3e 30        ld   a,$30
5678: c3 f9 05     jp   $05F9
567b: 21 dd 71     ld   hl,$71DD
567e: cb 66        bit  4,(hl)
5680: c8           ret  z
5681: 3e 30        ld   a,$30
5683: cd 20 06     call $0620
5686: 3e 31        ld   a,$31
5688: cd 20 06     call $0620
568b: cd 4c 1b     call $1B4C
568e: cd 41 16     call $1641
5691: 21 dd 71     ld   hl,$71DD
5694: cb c6        set  0,(hl)
5696: c9           ret
5697: af           xor  a
5698: f5           push af
5699: cd ae 56     call $56AE
569c: f1           pop  af
569d: 3c           inc  a
569e: fe 10        cp   $10
56a0: 20 f6        jr   nz,$5698
56a2: c9           ret
56a3: 3e 0f        ld   a,$0F
56a5: f5           push af
56a6: cd ae 56     call $56AE
56a9: f1           pop  af
56aa: 3d           dec  a
56ab: 20 f8        jr   nz,$56A5
56ad: c9           ret
56ae: 0f           rrca
56af: e6 07        and  $07
56b1: 5f           ld   e,a
56b2: 16 00        ld   d,$00
56b4: 21 c9 56     ld   hl,$56C9
56b7: 19           add  hl,de
56b8: 5e           ld   e,(hl)
56b9: 16 03        ld   d,$03
56bb: 21 00 00     ld   hl,$0000
56be: 01 28 1c     ld   bc,$1C28
56c1: cd c7 06     call $06C7
56c4: 3e 01        ld   a,$01
56c6: c3 35 06     jp   $0635
56c9: c7           rst  $00
56ca: c6 c5        add  a,$C5
56cc: c4 c3 c2     call nz,$C2C3
56cf: c1           pop  bc
56d0: c0           ret  nz
56d1: 21 2a 70     ld   hl,$702A
56d4: cb 4e        bit  1,(hl)
56d6: 20 49        jr   nz,$5721
56d8: cb ce        set  1,(hl)
56da: dd 36 00 f4  ld   (ix+$00),$F4
56de: dd 36 01 02  ld   (ix+$01),$02
56e2: dd 36 02 14  ld   (ix+$02),$14
56e6: dd 36 03 04  ld   (ix+$03),$04
56ea: dd 36 05 78  ld   (ix+$05),$78
56ee: 21 dd 71     ld   hl,$71DD
56f1: cb 56        bit  2,(hl)
56f3: dd 36 07 18  ld   (ix+$07),$18
56f7: 20 04        jr   nz,$56FD
56f9: dd 36 07 28  ld   (ix+$07),$28
56fd: dd 36 0b 00  ld   (ix+$0b),$00
5701: dd 36 0c 00  ld   (ix+$0c),$00
5705: cd 2d 03     call $032D
5708: ef           rst  $28
5709: 21 dd 71     ld   hl,$71DD
570c: cb 56        bit  2,(hl)
570e: 2a 38 84     ld   hl,($8438)
5711: 20 03        jr   nz,$5716
5713: 2a 36 84     ld   hl,($8436)
5716: 22 c4 72     ld   ($72C4),hl
5719: 21 08 02     ld   hl,$0208
571c: 3e 02        ld   a,$02
571e: c3 e8 43     jp   $43E8
5721: dd 7e 0c     ld   a,(ix+$0c)
5724: b7           or   a
5725: 28 04        jr   z,$572B
5727: dd 35 0c     dec  (ix+$0c)
572a: c9           ret
572b: 21 dd 71     ld   hl,$71DD
572e: cb 56        bit  2,(hl)
5730: 20 43        jr   nz,$5775
5732: 21 2a 70     ld   hl,$702A
5735: cb 56        bit  2,(hl)
5737: 20 0e        jr   nz,$5747
5739: cd 03 0f     call $0F03
573c: d8           ret  c
573d: 21 2a 70     ld   hl,$702A
5740: cb d6        set  2,(hl)
5742: dd 36 0c 80  ld   (ix+$0c),$80
5746: c9           ret
5747: cb 5e        bit  3,(hl)
5749: 20 17        jr   nz,$5762
574b: cb de        set  3,(hl)
574d: 21 dd 71     ld   hl,$71DD
5750: cb f6        set  6,(hl)
5752: dd cb 03 c6  set  0,(ix+$03)
5756: 21 08 02     ld   hl,$0208
5759: 01 18 07     ld   bc,$0718
575c: 11 2d 00     ld   de,$002D
575f: c3 c7 06     jp   $06C7
5762: dd 7e 05     ld   a,(ix+$05)
5765: fe d0        cp   $D0
5767: 30 06        jr   nc,$576F
5769: dd 34 05     inc  (ix+$05)
576c: c3 2d 03     jp   $032D
576f: 21 dd 71     ld   hl,$71DD
5772: cb de        set  3,(hl)
5774: c9           ret
5775: 21 2a 70     ld   hl,$702A
5778: cb 56        bit  2,(hl)
577a: 20 0e        jr   nz,$578A
577c: cd 03 0f     call $0F03
577f: d8           ret  c
5780: 21 2a 70     ld   hl,$702A
5783: cb d6        set  2,(hl)
5785: dd 36 0c 80  ld   (ix+$0c),$80
5789: c9           ret
578a: cb 5e        bit  3,(hl)
578c: 20 0e        jr   nz,$579C
578e: cb de        set  3,(hl)
5790: 21 08 02     ld   hl,$0208
5793: 01 18 07     ld   bc,$0718
5796: 11 2d 00     ld   de,$002D
5799: c3 c7 06     jp   $06C7
579c: dd 7e 0b     ld   a,(ix+$0b)
579f: dd 34 0b     inc  (ix+$0b)
57a2: cb 66        bit  4,(hl)
57a4: 20 1c        jr   nz,$57C2
57a6: fe 18        cp   $18
57a8: 20 0a        jr   nz,$57B4
57aa: 21 dd 71     ld   hl,$71DD
57ad: cb ee        set  5,(hl)
57af: 3e 07        ld   a,$07
57b1: c3 27 0b     jp   $0B27
57b4: fe 50        cp   $50
57b6: 21 f7 57     ld   hl,$57F7
57b9: da a1 46     jp   c,$46A1
57bc: 21 2a 70     ld   hl,$702A
57bf: cb e6        set  4,(hl)
57c1: c9           ret
57c2: cb 6e        bit  5,(hl)
57c4: 20 0f        jr   nz,$57D5
57c6: cb ee        set  5,(hl)
57c8: dd 36 02 11  ld   (ix+$02),$11
57cc: dd 36 0b 00  ld   (ix+$0b),$00
57d0: dd 36 0c 60  ld   (ix+$0c),$60
57d4: c9           ret
57d5: cb 76        bit  6,(hl)
57d7: 20 18        jr   nz,$57F1
57d9: fe 20        cp   $20
57db: da e7 57     jp   c,$57E7
57de: cb f6        set  6,(hl)
57e0: dd 36 0c 40  ld   (ix+$0c),$40
57e4: c3 72 05     jp   $0572
57e7: e6 04        and  $04
57e9: c6 b4        add  a,$B4
57eb: dd 77 00     ld   (ix+$00),a
57ee: c3 2d 03     jp   $032D
57f1: 21 dd 71     ld   hl,$71DD
57f4: cb e6        set  4,(hl)
57f6: c9           ret
57f7: f8           ret  m
57f8: fc fc fc     call m,$FCFC
57fb: fc fc fc     call m,$FCFC
57fe: fc f8 f4     call m,$F4F8
5801: 21 2a 70     ld   hl,$702A
5804: cb 4e        bit  1,(hl)
5806: 20 23        jr   nz,$582B
5808: cb ce        set  1,(hl)
580a: dd 36 00 a8  ld   (ix+$00),$A8
580e: dd 36 01 01  ld   (ix+$01),$01
5812: dd 36 02 39  ld   (ix+$02),$39
5816: dd 36 03 04  ld   (ix+$03),$04
581a: dd 36 05 88  ld   (ix+$05),$88
581e: dd 36 07 58  ld   (ix+$07),$58
5822: dd 36 09 a0  ld   (ix+$09),$A0
5826: dd 36 0a 0a  ld   (ix+$0a),$0A
582a: c9           ret
582b: cb 5e        bit  3,(hl)
582d: c0           ret  nz
582e: 21 dd 71     ld   hl,$71DD
5831: cb 6e        bit  5,(hl)
5833: 20 06        jr   nz,$583B
5835: 21 6f 4b     ld   hl,$4B6F
5838: c3 e5 4a     jp   $4AE5
583b: 21 2a 70     ld   hl,$702A
583e: cb 56        bit  2,(hl)
5840: 20 2c        jr   nz,$586E
5842: cd 69 6b     call $6B69
5845: dd 7e 07     ld   a,(ix+$07)
5848: fe 14        cp   $14
584a: 21 77 4b     ld   hl,$4B77
584d: d2 e5 4a     jp   nc,$4AE5
5850: dd 7e 05     ld   a,(ix+$05)
5853: c6 00        add  a,$00
5855: 32 0e 75     ld   ($750E),a
5858: dd 7e 07     ld   a,(ix+$07)
585b: c6 f8        add  a,$F8
585d: 32 10 75     ld   ($7510),a
5860: 21 2a 70     ld   hl,$702A
5863: cb d6        set  2,(hl)
5865: dd cb 03 c6  set  0,(ix+$03)
5869: dd 36 0a 02  ld   (ix+$0a),$02
586d: c9           ret
586e: cd 69 6b     call $6B69
5871: dd e5        push ix
5873: dd 21 09 75  ld   ix,$7509
5877: cd 69 6b     call $6B69
587a: dd e1        pop  ix
587c: dd 7e 05     ld   a,(ix+$05)
587f: fe b0        cp   $B0
5881: 21 77 4b     ld   hl,$4B77
5884: da e5 4a     jp   c,$4AE5
5887: 21 2a 70     ld   hl,$702A
588a: cb de        set  3,(hl)
588c: c9           ret
588d: 21 2a 70     ld   hl,$702A
5890: cb 46        bit  0,(hl)
5892: 20 1b        jr   nz,$58AF
5894: 34           inc  (hl)
5895: 4f           ld   c,a
5896: ef           rst  $28
5897: 2a 5a 84     ld   hl,($845A)
589a: cb 51        bit  2,c
589c: 28 03        jr   z,$58A1
589e: 2a 5c 84     ld   hl,($845C)
58a1: 11 c9 72     ld   de,$72C9
58a4: cd c8 09     call $09C8
58a7: 11 09 75     ld   de,$7509
58aa: cd d2 09     call $09D2
58ad: f7           rst  $30
58ae: c9           ret
58af: cb 57        bit  2,a
58b1: 20 31        jr   nz,$58E4
58b3: cb 77        bit  6,a
58b5: ca 03 59     jp   z,$5903
58b8: cd 69 6b     call $6B69
58bb: 3a 11 71     ld   a,($7111)
58be: e6 1c        and  $1C
58c0: c6 04        add  a,$04
58c2: 32 c9 72     ld   ($72C9),a
58c5: cd 2d 03     call $032D
58c8: dd 21 09 75  ld   ix,$7509
58cc: cd 69 6b     call $6B69
58cf: 3a 11 71     ld   a,($7111)
58d2: e6 0c        and  $0C
58d4: 0f           rrca
58d5: 0f           rrca
58d6: 5f           ld   e,a
58d7: 16 00        ld   d,$00
58d9: 21 3b 59     ld   hl,$593B
58dc: 19           add  hl,de
58dd: 7e           ld   a,(hl)
58de: 32 09 75     ld   ($7509),a
58e1: c3 2d 03     jp   $032D
58e4: cb 6f        bit  5,a
58e6: 28 1b        jr   z,$5903
58e8: dd 34 09     inc  (ix+$09)
58eb: dd 7e 09     ld   a,(ix+$09)
58ee: e6 04        and  $04
58f0: c6 6c        add  a,$6C
58f2: 32 c9 72     ld   ($72C9),a
58f5: cd 2d 03     call $032D
58f8: dd 21 09 75  ld   ix,$7509
58fc: e7           rst  $20
58fd: b1           or   c
58fe: 03           inc  bc
58ff: 3d           dec  a
5900: c3 2d 03     jp   $032D
5903: cd 2d 03     call $032D
5906: dd 21 09 75  ld   ix,$7509
590a: c3 2d 03     jp   $032D
590d: 3a ce 72     ld   a,($72CE)
5910: fe 48        cp   $48
5912: 28 0d        jr   z,$5921
5914: 3e 04        ld   a,$04
5916: 30 02        jr   nc,$591A
5918: 3e 08        ld   a,$08
591a: 21 ad 72     ld   hl,$72AD
591d: 77           ld   (hl),a
591e: c3 1f 1d     jp   $1D1F
5921: 21 af 72     ld   hl,$72AF
5924: cb c6        set  0,(hl)
5926: dd 36 0f b0  ld   (ix+$0f),$B0
592a: dd 36 01 04  ld   (ix+$01),$04
592e: 3a 11 71     ld   a,($7111)
5931: e6 08        and  $08
5933: c6 cc        add  a,$CC
5935: 32 c9 72     ld   ($72C9),a
5938: c3 2d 03     jp   $032D
593b: c0           ret  nz
593c: c4 c8 c4     call nz,$C4C8
593f: dd 21 f1 75  ld   ix,$75F1
5943: 21 2a 70     ld   hl,$702A
5946: cb 4e        bit  1,(hl)
5948: 20 29        jr   nz,$5973
594a: cb ce        set  1,(hl)
594c: 06 02        ld   b,$02
594e: dd 36 01 02  ld   (ix+$01),$02
5952: dd 36 02 11  ld   (ix+$02),$11
5956: dd 36 03 08  ld   (ix+$03),$08
595a: 11 20 00     ld   de,$0020
595d: dd 19        add  ix,de
595f: 10 ed        djnz $594E
5961: af           xor  a
5962: 32 e7 78     ld   ($78E7),a
5965: 32 ec 78     ld   ($78EC),a
5968: 32 ed 78     ld   ($78ED),a
596b: 3d           dec  a
596c: 32 b6 71     ld   ($71B6),a
596f: 32 11 71     ld   ($7111),a
5972: c9           ret
5973: cb 56        bit  2,(hl)
5975: c2 4a 5a     jp   nz,$5A4A
5978: 3a 11 71     ld   a,($7111)
597b: e6 0f        and  $0F
597d: 20 33        jr   nz,$59B2
597f: 3a e7 78     ld   a,($78E7)
5982: fe 50        cp   $50
5984: ca 2d 5a     jp   z,$5A2D
5987: ef           rst  $28
5988: 3a e7 78     ld   a,($78E7)
598b: 06 02        ld   b,$02
598d: f5           push af
598e: 87           add  a,a
598f: 5f           ld   e,a
5990: 16 00        ld   d,$00
5992: 2a 3c 84     ld   hl,($843C)
5995: 19           add  hl,de
5996: 4e           ld   c,(hl)
5997: 3e 21        ld   a,$21
5999: 91           sub  c
599a: 87           add  a,a
599b: 87           add  a,a
599c: dd 77 07     ld   (ix+$07),a
599f: 23           inc  hl
59a0: 7e           ld   a,(hl)
59a1: c6 02        add  a,$02
59a3: 87           add  a,a
59a4: 87           add  a,a
59a5: dd 77 05     ld   (ix+$05),a
59a8: f1           pop  af
59a9: 3c           inc  a
59aa: 11 20 00     ld   de,$0020
59ad: dd 19        add  ix,de
59af: 10 dc        djnz $598D
59b1: f7           rst  $30
59b2: dd 21 f1 75  ld   ix,$75F1
59b6: 06 02        ld   b,$02
59b8: c5           push bc
59b9: 3a 11 71     ld   a,($7111)
59bc: e6 04        and  $04
59be: c6 b4        add  a,$B4
59c0: dd 77 00     ld   (ix+$00),a
59c3: cd 2d 03     call $032D
59c6: 11 20 00     ld   de,$0020
59c9: dd 19        add  ix,de
59cb: c1           pop  bc
59cc: 10 ea        djnz $59B8
59ce: 3a 11 71     ld   a,($7111)
59d1: e6 0f        and  $0F
59d3: fe 01        cp   $01
59d5: c0           ret  nz
59d6: 3a e7 78     ld   a,($78E7)
59d9: 06 02        ld   b,$02
59db: c5           push bc
59dc: f5           push af
59dd: 87           add  a,a
59de: 5f           ld   e,a
59df: 16 00        ld   d,$00
59e1: ef           rst  $28
59e2: 2a 3c 84     ld   hl,($843C)
59e5: 19           add  hl,de
59e6: 4e           ld   c,(hl)
59e7: 23           inc  hl
59e8: 46           ld   b,(hl)
59e9: 79           ld   a,c
59ea: d6 03        sub  $03
59ec: 5f           ld   e,a
59ed: 87           add  a,a
59ee: 87           add  a,a
59ef: 83           add  a,e
59f0: 5f           ld   e,a
59f1: 78           ld   a,b
59f2: cb 3f        srl  a
59f4: 83           add  a,e
59f5: 5f           ld   e,a
59f6: 2a 30 84     ld   hl,($8430)
59f9: 19           add  hl,de
59fa: e5           push hl
59fb: 2a 2e 84     ld   hl,($842E)
59fe: 19           add  hl,de
59ff: eb           ex   de,hl
5a00: 68           ld   l,b
5a01: 61           ld   h,c
5a02: e5           push hl
5a03: 01 01 01     ld   bc,$0101
5a06: d9           exx
5a07: 0e 00        ld   c,$00
5a09: d9           exx
5a0a: cd 47 43     call $4347
5a0d: ef           rst  $28
5a0e: e1           pop  hl
5a0f: d1           pop  de
5a10: 01 01 01     ld   bc,$0101
5a13: d9           exx
5a14: 0e 01        ld   c,$01
5a16: d9           exx
5a17: cd 47 43     call $4347
5a1a: 21 e7 78     ld   hl,$78E7
5a1d: 34           inc  (hl)
5a1e: f1           pop  af
5a1f: 3c           inc  a
5a20: 11 20 00     ld   de,$0020
5a23: dd 19        add  ix,de
5a25: c1           pop  bc
5a26: 10 b3        djnz $59DB
5a28: 3e 29        ld   a,$29
5a2a: c3 27 0b     jp   $0B27
5a2d: 06 02        ld   b,$02
5a2f: c5           push bc
5a30: cd 72 05     call $0572
5a33: 11 20 00     ld   de,$0020
5a36: dd 19        add  ix,de
5a38: c1           pop  bc
5a39: 10 f4        djnz $5A2F
5a3b: 21 2a 70     ld   hl,$702A
5a3e: cb d6        set  2,(hl)
5a40: 3e 1e        ld   a,$1E
5a42: cd 27 0b     call $0B27
5a45: 3e 35        ld   a,$35
5a47: c3 ff 07     jp   $07FF
5a4a: 21 ed 78     ld   hl,$78ED
5a4d: 7e           ld   a,(hl)
5a4e: b7           or   a
5a4f: 28 02        jr   z,$5A53
5a51: 35           dec  (hl)
5a52: c9           ret
5a53: 2b           dec  hl
5a54: 7e           ld   a,(hl)
5a55: b7           or   a
5a56: 20 28        jr   nz,$5A80
5a58: 21 11 5b     ld   hl,$5B11
5a5b: cd f5 5a     call $5AF5
5a5e: d5           push de
5a5f: 06 cf        ld   b,$CF
5a61: cd 42 22     call $2242
5a64: d1           pop  de
5a65: 30 0b        jr   nc,$5A72
5a67: 28 09        jr   z,$5A72
5a69: 21 ec 78     ld   hl,$78EC
5a6c: 34           inc  (hl)
5a6d: 3e 38        ld   a,$38
5a6f: c3 02 08     jp   $0802
5a72: cd e9 05     call $05E9
5a75: 3a 11 71     ld   a,($7111)
5a78: e6 07        and  $07
5a7a: c0           ret  nz
5a7b: 3e 25        ld   a,$25
5a7d: c3 27 0b     jp   $0B27
5a80: fe 01        cp   $01
5a82: 20 3f        jr   nz,$5AC3
5a84: 21 b9 71     ld   hl,$71B9
5a87: 7e           ld   a,(hl)
5a88: b7           or   a
5a89: 28 25        jr   z,$5AB0
5a8b: 35           dec  (hl)
5a8c: 21 2a 70     ld   hl,$702A
5a8f: cb 5e        bit  3,(hl)
5a91: 20 07        jr   nz,$5A9A
5a93: cb de        set  3,(hl)
5a95: 3e 36        ld   a,$36
5a97: cd ff 07     call $07FF
5a9a: cd 16 0c     call $0C16
5a9d: 21 07 5b     ld   hl,$5B07
5aa0: cd f5 5a     call $5AF5
5aa3: cd e9 05     call $05E9
5aa6: 21 ed 78     ld   hl,$78ED
5aa9: 36 20        ld   (hl),$20
5aab: 3e 28        ld   a,$28
5aad: c3 27 0b     jp   $0B27
5ab0: 21 2a 70     ld   hl,$702A
5ab3: cb 9e        res  3,(hl)
5ab5: 21 ec 78     ld   hl,$78EC
5ab8: 34           inc  (hl)
5ab9: 3e 38        ld   a,$38
5abb: cd 02 08     call $0802
5abe: 3e 37        ld   a,$37
5ac0: c3 ff 07     jp   $07FF
5ac3: fe 02        cp   $02
5ac5: 20 24        jr   nz,$5AEB
5ac7: 11 01 00     ld   de,$0001
5aca: cd 14 43     call $4314
5acd: 38 0b        jr   c,$5ADA
5acf: cd 21 43     call $4321
5ad2: 21 1b 5b     ld   hl,$5B1B
5ad5: cd f5 5a     call $5AF5
5ad8: 18 98        jr   $5A72
5ada: 21 ec 78     ld   hl,$78EC
5add: 34           inc  (hl)
5ade: 23           inc  hl
5adf: 36 ff        ld   (hl),$FF
5ae1: 3e 38        ld   a,$38
5ae3: cd 02 08     call $0802
5ae6: 3e 34        ld   a,$34
5ae8: c3 ff 07     jp   $07FF
5aeb: 21 ad 71     ld   hl,$71AD
5aee: cb e6        set  4,(hl)
5af0: 3e fe        ld   a,$FE
5af2: c3 27 0b     jp   $0B27
5af5: 3a e0 71     ld   a,($71E0)
5af8: fe 05        cp   $05
5afa: 38 02        jr   c,$5AFE
5afc: 3e 04        ld   a,$04
5afe: 87           add  a,a
5aff: 5f           ld   e,a
5b00: 16 00        ld   d,$00
5b02: 19           add  hl,de
5b03: 5e           ld   e,(hl)
5b04: 23           inc  hl
5b05: 56           ld   d,(hl)
5b06: c9           ret
5b07: 00           nop
5b08: 90           sub  b
5b09: 00           nop
5b0a: 70           ld   (hl),b
5b0b: 00           nop
5b0c: 50           ld   d,b
5b0d: 00           nop
5b0e: 30 00        jr   nc,$5B10
5b10: 10 37        djnz $5B49
5b12: 00           nop
5b13: 29           add  hl,hl
5b14: 00           nop
5b15: 20 00        jr   nz,$5B17
5b17: 12           ld   (de),a
5b18: 00           nop
5b19: 04           inc  b
5b1a: 00           nop
5b1b: 00           nop
5b1c: 01 80 00     ld   bc,$0080
5b1f: 60           ld   h,b
5b20: 00           nop
5b21: 40           ld   b,b
5b22: 00           nop
5b23: 20 00        jr   nz,$5B25
5b25: dd 7e 05     ld   a,(ix+$05)
5b28: fe d0        cp   $D0
5b2a: 38 01        jr   c,$5B2D
5b2c: af           xor  a
5b2d: 21 ce 72     ld   hl,$72CE
5b30: be           cp   (hl)
5b31: c9           ret
5b32: cd 25 5b     call $5B25
5b35: dd cb 03 86  res  0,(ix+$03)
5b39: d0           ret  nc
5b3a: dd cb 03 c6  set  0,(ix+$03)
5b3e: c9           ret
5b3f: cd 25 5b     call $5B25
5b42: dd 36 0a 0c  ld   (ix+$0a),$0C
5b46: d0           ret  nc
5b47: dd 36 0a 04  ld   (ix+$0a),$04
5b4b: c9           ret
5b4c: dd 7e 03     ld   a,(ix+$03)
5b4f: ee 01        xor  $01
5b51: dd 77 03     ld   (ix+$03),a
5b54: e6 01        and  $01
5b56: dd 36 0a 0c  ld   (ix+$0a),$0C
5b5a: c8           ret  z
5b5b: dd 36 0a 04  ld   (ix+$0a),$04
5b5f: c9           ret
5b60: 26 07        ld   h,$07
5b62: 18 02        jr   $5B66
5b64: 26 87        ld   h,$87
5b66: cd ad 5b     call $5BAD
5b69: dd cb 08 76  bit  6,(ix+$08)
5b6d: c8           ret  z
5b6e: dd cb 08 b6  res  6,(ix+$08)
5b72: dd 34 10     inc  (ix+$10)
5b75: dd 36 11 10  ld   (ix+$11),$10
5b79: e5           push hl
5b7a: d5           push de
5b7b: 3e 07        ld   a,$07
5b7d: cd 27 0b     call $0B27
5b80: e1           pop  hl
5b81: cd c2 5b     call $5BC2
5b84: e1           pop  hl
5b85: c0           ret  nz
5b86: d1           pop  de
5b87: 7c           ld   a,h
5b88: c3 5d 2b     jp   $2B5D
5b8b: cd ad 5b     call $5BAD
5b8e: dd cb 08 76  bit  6,(ix+$08)
5b92: 37           scf
5b93: c8           ret  z
5b94: dd cb 08 b6  res  6,(ix+$08)
5b98: dd 34 10     inc  (ix+$10)
5b9b: dd 36 11 10  ld   (ix+$11),$10
5b9f: d5           push de
5ba0: 3e 07        ld   a,$07
5ba2: cd 27 0b     call $0B27
5ba5: e1           pop  hl
5ba6: cd c2 5b     call $5BC2
5ba9: 37           scf
5baa: c0           ret  nz
5bab: b7           or   a
5bac: c9           ret
5bad: dd 7e 11     ld   a,(ix+$11)
5bb0: b7           or   a
5bb1: dd 71 02     ld   (ix+$02),c
5bb4: c8           ret  z
5bb5: dd cb 11 4e  bit  1,(ix+$11)
5bb9: 28 03        jr   z,$5BBE
5bbb: dd 70 02     ld   (ix+$02),b
5bbe: dd 35 11     dec  (ix+$11)
5bc1: c9           ret
5bc2: 3a de 71     ld   a,($71DE)
5bc5: 5f           ld   e,a
5bc6: 16 00        ld   d,$00
5bc8: 19           add  hl,de
5bc9: dd 7e 10     ld   a,(ix+$10)
5bcc: be           cp   (hl)
5bcd: c9           ret
5bce: 3a b1 71     ld   a,($71B1)
5bd1: 87           add  a,a
5bd2: 87           add  a,a
5bd3: 5f           ld   e,a
5bd4: 16 00        ld   d,$00
5bd6: fd 19        add  iy,de
5bd8: dd 4e 05     ld   c,(ix+$05)
5bdb: 21 ce 72     ld   hl,$72CE
5bde: cd e8 5b     call $5BE8
5be1: d8           ret  c
5be2: dd 4e 07     ld   c,(ix+$07)
5be5: 21 d0 72     ld   hl,$72D0
5be8: 79           ld   a,c
5be9: fd 86 00     add  a,(iy+$00)
5bec: fd 23        inc  iy
5bee: 30 01        jr   nc,$5BF1
5bf0: 9f           sbc  a,a
5bf1: be           cp   (hl)
5bf2: d8           ret  c
5bf3: 79           ld   a,c
5bf4: fd 96 00     sub  (iy+$00)
5bf7: fd 23        inc  iy
5bf9: 30 01        jr   nc,$5BFC
5bfb: af           xor  a
5bfc: be           cp   (hl)
5bfd: 3f           ccf
5bfe: c9           ret
5bff: cd 25 5b     call $5B25
5c02: 21 cc 72     ld   hl,$72CC
5c05: cb 46        bit  0,(hl)
5c07: 38 04        jr   c,$5C0D
5c09: 28 03        jr   z,$5C0E
5c0b: af           xor  a
5c0c: c9           ret
5c0d: c8           ret  z
5c0e: 3a ad 72     ld   a,($72AD)
5c11: e6 10        and  $10
5c13: c9           ret
5c14: 3a b1 71     ld   a,($71B1)
5c17: 5f           ld   e,a
5c18: 16 00        ld   d,$00
5c1a: 21 c8 23     ld   hl,$23C8
5c1d: 19           add  hl,de
5c1e: 7e           ld   a,(hl)
5c1f: f6 80        or   $80
5c21: 3e fe        ld   a,$FE
5c23: cd 27 0b     call $0B27
5c26: 3e 1d        ld   a,$1D
5c28: c3 27 0b     jp   $0B27
5c2b: 3e fe        ld   a,$FE
5c2d: cd 27 0b     call $0B27
5c30: 3a b1 71     ld   a,($71B1)
5c33: 5f           ld   e,a
5c34: 16 00        ld   d,$00
5c36: 21 c8 23     ld   hl,$23C8
5c39: 19           add  hl,de
5c3a: 7e           ld   a,(hl)
5c3b: c3 27 0b     jp   $0B27
5c3e: ef           rst  $28
5c3f: dd 7e 15     ld   a,(ix+$15)
5c42: b7           or   a
5c43: 20 33        jr   nz,$5C78
5c45: dd 6e 13     ld   l,(ix+$13)
5c48: dd 66 14     ld   h,(ix+$14)
5c4b: 7e           ld   a,(hl)
5c4c: fe ff        cp   $FF
5c4e: 28 2c        jr   z,$5C7C
5c50: fe fe        cp   $FE
5c52: 20 0a        jr   nz,$5C5E
5c54: eb           ex   de,hl
5c55: 21 2a 70     ld   hl,$702A
5c58: cb fe        set  7,(hl)
5c5a: eb           ex   de,hl
5c5b: 23           inc  hl
5c5c: 18 ed        jr   $5C4B
5c5e: fe fd        cp   $FD
5c60: 20 07        jr   nz,$5C69
5c62: 23           inc  hl
5c63: 5e           ld   e,(hl)
5c64: 23           inc  hl
5c65: 56           ld   d,(hl)
5c66: eb           ex   de,hl
5c67: 18 e2        jr   $5C4B
5c69: dd 77 15     ld   (ix+$15),a
5c6c: 23           inc  hl
5c6d: 7e           ld   a,(hl)
5c6e: dd 77 0a     ld   (ix+$0a),a
5c71: 23           inc  hl
5c72: dd 75 13     ld   (ix+$13),l
5c75: dd 74 14     ld   (ix+$14),h
5c78: dd 35 15     dec  (ix+$15)
5c7b: 37           scf
5c7c: f5           push af
5c7d: f7           rst  $30
5c7e: f1           pop  af
5c7f: c9           ret
5c80: dd 7e 1c     ld   a,(ix+$1c)
5c83: 5f           ld   e,a
5c84: 16 00        ld   d,$00
5c86: 21 ab 49     ld   hl,$49AB
5c89: 19           add  hl,de
5c8a: 5e           ld   e,(hl)
5c8b: 21 d8 49     ld   hl,$49D8
5c8e: 19           add  hl,de
5c8f: 5e           ld   e,(hl)
5c90: 23           inc  hl
5c91: 56           ld   d,(hl)
5c92: 23           inc  hl
5c93: 7e           ld   a,(hl)
5c94: 23           inc  hl
5c95: 66           ld   h,(hl)
5c96: 6f           ld   l,a
5c97: ed 4b c2 71  ld   bc,($71C2)
5c9b: b7           or   a
5c9c: ed 42        sbc  hl,bc
5c9e: 4d           ld   c,l
5c9f: 44           ld   b,h
5ca0: 21 ef 00     ld   hl,$00EF
5ca3: b7           or   a
5ca4: ed 42        sbc  hl,bc
5ca6: cb 1c        rr   h
5ca8: cb 1d        rr   l
5caa: 65           ld   h,l
5cab: 2e 00        ld   l,$00
5cad: cb 1d        rr   l
5caf: dd 75 06     ld   (ix+$06),l
5cb2: dd 74 07     ld   (ix+$07),h
5cb5: eb           ex   de,hl
5cb6: ed 4b c0 71  ld   bc,($71C0)
5cba: b7           or   a
5cbb: ed 42        sbc  hl,bc
5cbd: cb 1c        rr   h
5cbf: cb 1d        rr   l
5cc1: 65           ld   h,l
5cc2: 2e 00        ld   l,$00
5cc4: cb 1d        rr   l
5cc6: dd 75 04     ld   (ix+$04),l
5cc9: dd 74 05     ld   (ix+$05),h
5ccc: c9           ret
5ccd: 3a b1 71     ld   a,($71B1)
5cd0: 87           add  a,a
5cd1: 87           add  a,a
5cd2: 5f           ld   e,a
5cd3: 16 00        ld   d,$00
5cd5: fd 21 47 4b  ld   iy,$4B47
5cd9: fd 19        add  iy,de
5cdb: cd 0d 5d     call $5D0D
5cde: fd 5e 00     ld   e,(iy+$00)
5ce1: fd 56 01     ld   d,(iy+$01)
5ce4: dd cb 03 46  bit  0,(ix+$03)
5ce8: 28 08        jr   z,$5CF2
5cea: fd 5e 02     ld   e,(iy+$02)
5ced: fd 56 03     ld   d,(iy+$03)
5cf0: eb           ex   de,hl
5cf1: b7           or   a
5cf2: ed 52        sbc  hl,de
5cf4: c9           ret
5cf5: cd 31 5d     call $5D31
5cf8: e5           push hl
5cf9: fd 5e 00     ld   e,(iy+$00)
5cfc: fd 56 01     ld   d,(iy+$01)
5cff: b7           or   a
5d00: ed 52        sbc  hl,de
5d02: d1           pop  de
5d03: d8           ret  c
5d04: fd 6e 02     ld   l,(iy+$02)
5d07: fd 66 03     ld   h,(iy+$03)
5d0a: ed 52        sbc  hl,de
5d0c: c9           ret
5d0d: dd 6e 04     ld   l,(ix+$04)
5d10: dd 66 05     ld   h,(ix+$05)
5d13: 7c           ld   a,h
5d14: cb 15        rl   l
5d16: cb 14        rl   h
5d18: 6c           ld   l,h
5d19: 26 00        ld   h,$00
5d1b: cb 14        rl   h
5d1d: 01 00 02     ld   bc,$0200
5d20: b7           or   a
5d21: ed 42        sbc  hl,bc
5d23: fe d0        cp   $D0
5d25: 30 04        jr   nc,$5D2B
5d27: 7c           ld   a,h
5d28: e6 01        and  $01
5d2a: 67           ld   h,a
5d2b: ed 4b c0 71  ld   bc,($71C0)
5d2f: 09           add  hl,bc
5d30: c9           ret
5d31: dd 4e 06     ld   c,(ix+$06)
5d34: dd 46 07     ld   b,(ix+$07)
5d37: 78           ld   a,b
5d38: cb 11        rl   c
5d3a: cb 10        rl   b
5d3c: 48           ld   c,b
5d3d: 06 00        ld   b,$00
5d3f: cb 10        rl   b
5d41: 21 ef 00     ld   hl,$00EF
5d44: b7           or   a
5d45: ed 42        sbc  hl,bc
5d47: fe c0        cp   $C0
5d49: 38 04        jr   c,$5D4F
5d4b: 7c           ld   a,h
5d4c: e6 01        and  $01
5d4e: 67           ld   h,a
5d4f: ed 4b c2 71  ld   bc,($71C2)
5d53: 09           add  hl,bc
5d54: c9           ret
5d55: ed 5f        ld   a,r
5d57: 21 ce 72     ld   hl,$72CE
5d5a: 86           add  a,(hl)
5d5b: 21 11 71     ld   hl,$7111
5d5e: 86           add  a,(hl)
5d5f: c9           ret
5d60: 04           inc  b
5d61: c0           ret  nz
5d62: 07           rlca
5d63: 18 84        jr   $5CE9
5d65: 08           ex   af,af'
5d66: c0           ret  nz
5d67: 07           rlca
5d68: 1c           inc  e
5d69: 84           add  a,h
5d6a: 04           inc  b
5d6b: c0           ret  nz
5d6c: 07           rlca
5d6d: 1e 84        ld   e,$84
5d6f: 08           ex   af,af'
5d70: a0           and  b
5d71: 07           rlca
5d72: 20 84        jr   nz,$5CF8
5d74: 04           inc  b
5d75: 34           inc  (hl)
5d76: 07           rlca
5d77: 22 84 3e     ld   ($3E84),hl
5d7a: 1e cd        ld   e,$CD
5d7c: 74           ld   (hl),h
5d7d: 0b           dec  bc
5d7e: 3e 01        ld   a,$01
5d80: cd 35 06     call $0635
5d83: 21 04 08     ld   hl,$0804
5d86: 01 20 08     ld   bc,$0820
5d89: 11 00 29     ld   de,$2900
5d8c: c3 1d 60     jp   $601D
5d8f: 06 70        ld   b,$70
5d91: c5           push bc
5d92: 78           ld   a,b
5d93: fe 61        cp   $61
5d95: 38 07        jr   c,$5D9E
5d97: d6 43        sub  $43
5d99: cd 74 0b     call $0B74
5d9c: 3e ff        ld   a,$FF
5d9e: fe 10        cp   $10
5da0: 30 13        jr   nc,$5DB5
5da2: 0f           rrca
5da3: 30 0d        jr   nc,$5DB2
5da5: 3e 2e        ld   a,$2E
5da7: cd 74 0b     call $0B74
5daa: 3e 2d        ld   a,$2D
5dac: cd 74 0b     call $0B74
5daf: c3 b5 5d     jp   $5DB5
5db2: cd c6 5d     call $5DC6
5db5: 3e 02        ld   a,$02
5db7: cd 35 06     call $0635
5dba: cd 83 5d     call $5D83
5dbd: c1           pop  bc
5dbe: 3a fd 70     ld   a,($70FD)
5dc1: b7           or   a
5dc2: 20 02        jr   nz,$5DC6
5dc4: 10 cb        djnz $5D91
5dc6: 3e 1e        ld   a,$1E
5dc8: cd 74 0b     call $0B74
5dcb: 3e 2f        ld   a,$2F
5dcd: c3 74 0b     jp   $0B74
5dd0: 21 73 71     ld   hl,$7173
5dd3: 34           inc  (hl)
5dd4: ef           rst  $28
5dd5: 2a 54 84     ld   hl,($8454)
5dd8: 11 16 71     ld   de,$7116
5ddb: 01 5d 00     ld   bc,$005D
5dde: ed b0        ldir
5de0: f7           rst  $30
5de1: 21 19 71     ld   hl,$7119
5de4: 11 b2 71     ld   de,$71B2
5de7: 01 03 00     ld   bc,$0003
5dea: ed b0        ldir
5dec: 3e 00        ld   a,$00
5dee: cd f6 05     call $05F6
5df1: 21 80 00     ld   hl,$0080
5df4: 22 ad 71     ld   ($71AD),hl
5df7: 3e 33        ld   a,$33
5df9: c3 f6 05     jp   $05F6
5dfc: cb 5f        bit  3,a
5dfe: 28 13        jr   z,$5E13
5e00: 0e 16        ld   c,$16
5e02: 3a 11 71     ld   a,($7111)
5e05: e6 3f        and  $3F
5e07: 28 06        jr   z,$5E0F
5e09: ee 20        xor  $20
5e0b: 20 06        jr   nz,$5E13
5e0d: 0e 17        ld   c,$17
5e0f: 79           ld   a,c
5e10: cd 02 08     call $0802
5e13: 3a fd 70     ld   a,($70FD)
5e16: b7           or   a
5e17: 3a ad 71     ld   a,($71AD)
5e1a: ca 38 5e     jp   z,$5E38
5e1d: cd 9b 05     call $059B
5e20: cd d6 06     call $06D6
5e23: cd 6b 5f     call $5F6B
5e26: 21 00 03     ld   hl,$0300
5e29: 18 c9        jr   $5DF4
5e2b: 3a 73 71     ld   a,($7173)
5e2e: 0f           rrca
5e2f: 30 9f        jr   nc,$5DD0
5e31: 3a ad 71     ld   a,($71AD)
5e34: cb 7f        bit  7,a
5e36: 20 c4        jr   nz,$5DFC
5e38: e6 73        and  $73
5e3a: c8           ret  z
5e3b: 0f           rrca
5e3c: da df 5e     jp   c,$5EDF
5e3f: 3a ce 71     ld   a,($71CE)
5e42: cd 02 08     call $0802
5e45: 3a af 72     ld   a,($72AF)
5e48: 32 77 71     ld   ($7177),a
5e4b: cd 6b 5f     call $5F6B
5e4e: 21 ad 71     ld   hl,$71AD
5e51: cb 7e        bit  7,(hl)
5e53: 28 14        jr   z,$5E69
5e55: 21 b1 71     ld   hl,$71B1
5e58: 34           inc  (hl)
5e59: 7e           ld   a,(hl)
5e5a: fe 04        cp   $04
5e5c: 38 02        jr   c,$5E60
5e5e: 36 00        ld   (hl),$00
5e60: cd 9b 05     call $059B
5e63: cd d6 06     call $06D6
5e66: c3 f1 5d     jp   $5DF1
5e69: cb 96        res  2,(hl)
5e6b: cb b6        res  6,(hl)
5e6d: cb 4e        bit  1,(hl)
5e6f: 20 18        jr   nz,$5E89
5e71: cb 66        bit  4,(hl)
5e73: 20 31        jr   nz,$5EA6
5e75: cb 6e        bit  5,(hl)
5e77: 28 42        jr   z,$5EBB
5e79: cd 9b 05     call $059B
5e7c: cd d6 06     call $06D6
5e7f: 21 b1 71     ld   hl,$71B1
5e82: 34           inc  (hl)
5e83: cd 4e 69     call $694E
5e86: c3 62 5f     jp   $5F62
5e89: cb 8e        res  1,(hl)
5e8b: 3a b1 71     ld   a,($71B1)
5e8e: fe 03        cp   $03
5e90: 38 06        jr   c,$5E98
5e92: 21 ad 71     ld   hl,$71AD
5e95: cb ee        set  5,(hl)
5e97: c9           ret
5e98: cd 9b 05     call $059B
5e9b: cd d6 06     call $06D6
5e9e: 01 00 06     ld   bc,$0600
5ea1: 3e 30        ld   a,$30
5ea3: c3 f9 05     jp   $05F9
5ea6: cb a6        res  4,(hl)
5ea8: 3a d1 71     ld   a,($71D1)
5eab: 32 74 71     ld   ($7174),a
5eae: 21 b0 71     ld   hl,$71B0
5eb1: cb c6        set  0,(hl)
5eb3: cb ce        set  1,(hl)
5eb5: cd 9b 05     call $059B
5eb8: c3 d6 06     jp   $06D6
5ebb: 3a d1 71     ld   a,($71D1)
5ebe: 32 74 71     ld   ($7174),a
5ec1: 3a b9 71     ld   a,($71B9)
5ec4: b7           or   a
5ec5: 20 59        jr   nz,$5F20
5ec7: 21 b0 71     ld   hl,$71B0
5eca: cb c6        set  0,(hl)
5ecc: cd 14 60     call $6014
5ecf: 3e 20        ld   a,$20
5ed1: cd 27 0b     call $0B27
5ed4: 3e 80        ld   a,$80
5ed6: cd 48 06     call $0648
5ed9: cd 9b 05     call $059B
5edc: c3 d6 06     jp   $06D6
5edf: cd 2d 60     call $602D
5ee2: 21 ad 71     ld   hl,$71AD
5ee5: cb 86        res  0,(hl)
5ee7: 23           inc  hl
5ee8: 23           inc  hl
5ee9: 7e           ld   a,(hl)
5eea: 23           inc  hl
5eeb: cb 86        res  0,(hl)
5eed: e6 30        and  $30
5eef: fe 30        cp   $30
5ef1: 20 2d        jr   nz,$5F20
5ef3: 3e 00        ld   a,$00
5ef5: cd 20 06     call $0620
5ef8: cd 65 07     call $0765
5efb: cd 83 5f     call $5F83
5efe: cd d6 5f     call $5FD6
5f01: 3a fd 70     ld   a,($70FD)
5f04: b7           or   a
5f05: 28 0b        jr   z,$5F12
5f07: 3e 00        ld   a,$00
5f09: cd f6 05     call $05F6
5f0c: 21 00 03     ld   hl,$0300
5f0f: c3 f4 5d     jp   $5DF4
5f12: 21 b1 71     ld   hl,$71B1
5f15: 7e           ld   a,(hl)
5f16: fe 04        cp   $04
5f18: da ec 5d     jp   c,$5DEC
5f1b: 36 00        ld   (hl),$00
5f1d: c3 ec 5d     jp   $5DEC
5f20: cd 9b 05     call $059B
5f23: cd d6 06     call $06D6
5f26: 21 77 71     ld   hl,$7177
5f29: 7e           ld   a,(hl)
5f2a: b7           or   a
5f2b: 28 0e        jr   z,$5F3B
5f2d: 36 00        ld   (hl),$00
5f2f: 21 00 03     ld   hl,$0300
5f32: 22 c2 71     ld   ($71C2),hl
5f35: 21 00 00     ld   hl,$0000
5f38: 22 c0 71     ld   ($71C0),hl
5f3b: 3a 74 71     ld   a,($7174)
5f3e: 21 af 71     ld   hl,$71AF
5f41: a6           and  (hl)
5f42: 20 1e        jr   nz,$5F62
5f44: db 50        in   a,($50)
5f46: e6 01        and  $01
5f48: 20 0e        jr   nz,$5F58
5f4a: 06 08        ld   b,$08
5f4c: 21 9d 71     ld   hl,$719D
5f4f: 11 a5 71     ld   de,$71A5
5f52: cd 86 06     call $0686
5f55: cd d6 5f     call $5FD6
5f58: 21 af 71     ld   hl,$71AF
5f5b: 7e           ld   a,(hl)
5f5c: ee 40        xor  $40
5f5e: 77           ld   (hl),a
5f5f: cd 7e 06     call $067E
5f62: cd ca 0b     call $0BCA
5f65: 21 00 05     ld   hl,$0500
5f68: c3 f4 5d     jp   $5DF4
5f6b: 06 33        ld   b,$33
5f6d: 3e 01        ld   a,$01
5f6f: cd 20 06     call $0620
5f72: 3c           inc  a
5f73: 10 fa        djnz $5F6F
5f75: 21 ad 72     ld   hl,$72AD
5f78: 11 ae 72     ld   de,$72AE
5f7b: 36 00        ld   (hl),$00
5f7d: 01 8e 08     ld   bc,$088E
5f80: ed b0        ldir
5f82: c9           ret
5f83: db 50        in   a,($50)
5f85: e6 02        and  $02
5f87: 3e 06        ld   a,$06
5f89: 06 07        ld   b,$07
5f8b: 11 9d 71     ld   de,$719D
5f8e: 21 a5 71     ld   hl,$71A5
5f91: 28 01        jr   z,$5F94
5f93: eb           ex   de,hl
5f94: 12           ld   (de),a
5f95: 70           ld   (hl),b
5f96: 21 c9 01     ld   hl,$01C9
5f99: 11 7a 01     ld   de,$017A
5f9c: 28 01        jr   z,$5F9F
5f9e: eb           ex   de,hl
5f9f: 22 9e 71     ld   ($719E),hl
5fa2: ed 53 a6 71  ld   ($71A6),de
5fa6: 21 e2 01     ld   hl,$01E2
5fa9: 11 0d 01     ld   de,$010D
5fac: 28 01        jr   z,$5FAF
5fae: eb           ex   de,hl
5faf: 22 a0 71     ld   ($71A0),hl
5fb2: ed 53 a8 71  ld   ($71A8),de
5fb6: 3e 00        ld   a,$00
5fb8: 06 03        ld   b,$03
5fba: 11 a2 71     ld   de,$71A2
5fbd: 21 aa 71     ld   hl,$71AA
5fc0: 28 01        jr   z,$5FC3
5fc2: eb           ex   de,hl
5fc3: 12           ld   (de),a
5fc4: 70           ld   (hl),b
5fc5: 21 e3 01     ld   hl,$01E3
5fc8: 11 e2 01     ld   de,$01E2
5fcb: 28 01        jr   z,$5FCE
5fcd: eb           ex   de,hl
5fce: 22 a3 71     ld   ($71A3),hl
5fd1: ed 53 ab 71  ld   ($71AB),de
5fd5: c9           ret
5fd6: 3a 9d 71     ld   a,($719D)
5fd9: d3 5c        out  ($5C),a
5fdb: 2a 9e 71     ld   hl,($719E)
5fde: 0e 11        ld   c,$11
5fe0: ed 61        out  (c),h
5fe2: 0d           dec  c
5fe3: ed 69        out  (c),l
5fe5: ed 5b a0 71  ld   de,($71A0)
5fe9: 0e 12        ld   c,$12
5feb: ed 59        out  (c),e
5fed: 0e 21        ld   c,$21
5fef: ed 61        out  (c),h
5ff1: 0d           dec  c
5ff2: ed 69        out  (c),l
5ff4: 0e 23        ld   c,$23
5ff6: ed 51        out  (c),d
5ff8: 0d           dec  c
5ff9: ed 59        out  (c),e
5ffb: 0e 31        ld   c,$31
5ffd: ed 61        out  (c),h
5fff: 0d           dec  c
6000: ed 69        out  (c),l
6002: 0e 33        ld   c,$33
6004: ed 51        out  (c),d
6006: 0d           dec  c
6007: ed 59        out  (c),e
6009: 2a a3 71     ld   hl,($71A3)
600c: 0e 41        ld   c,$41
600e: ed 61        out  (c),h
6010: 0d           dec  c
6011: ed 69        out  (c),l
6013: c9           ret
6014: 21 0b 0b     ld   hl,$0B0B
6017: 01 11 03     ld   bc,$0311
601a: 11 40 ab     ld   de,$AB40
601d: c5           push bc
601e: e5           push hl
601f: cd 64 09     call $0964
6022: 13           inc  de
6023: 2c           inc  l
6024: 0d           dec  c
6025: 20 f8        jr   nz,$601F
6027: e1           pop  hl
6028: 24           inc  h
6029: c1           pop  bc
602a: 10 f1        djnz $601D
602c: c9           ret
602d: 21 b0 71     ld   hl,$71B0
6030: cb 4e        bit  1,(hl)
6032: cb 8e        res  1,(hl)
6034: c2 c2 60     jp   nz,$60C2
6037: cd 65 07     call $0765
603a: cd 79 5d     call $5D79
603d: 3e 31        ld   a,$31
603f: cd 02 08     call $0802
6042: 3e 32        ld   a,$32
6044: cd 02 08     call $0802
6047: 3e 33        ld   a,$33
6049: cd 02 08     call $0802
604c: 21 80 02     ld   hl,$0280
604f: 22 75 71     ld   ($7175),hl
6052: 0e 00        ld   c,$00
6054: c5           push bc
6055: 3e 01        ld   a,$01
6057: cd 35 06     call $0635
605a: cd 47 08     call $0847
605d: c1           pop  bc
605e: 2a 75 71     ld   hl,($7175)
6061: 7c           ld   a,h
6062: b5           or   l
6063: 28 5d        jr   z,$60C2
6065: 2b           dec  hl
6066: 22 75 71     ld   ($7175),hl
6069: cb 15        rl   l
606b: cb 14        rl   h
606d: cb 15        rl   l
606f: cb 14        rl   h
6071: 5c           ld   e,h
6072: 16 58        ld   d,$58
6074: 21 13 15     ld   hl,$1513
6077: c5           push bc
6078: cd 64 09     call $0964
607b: c1           pop  bc
607c: db 58        in   a,($58)
607e: e6 60        and  $60
6080: 20 04        jr   nz,$6086
6082: cb c1        set  0,c
6084: 18 ce        jr   $6054
6086: cb 41        bit  0,c
6088: 28 ca        jr   z,$6054
608a: cb 77        bit  6,a
608c: 20 34        jr   nz,$60C2
608e: 21 fd 70     ld   hl,$70FD
6091: 7e           ld   a,(hl)
6092: b7           or   a
6093: 28 bf        jr   z,$6054
6095: 35           dec  (hl)
6096: 21 e0 71     ld   hl,$71E0
6099: 34           inc  (hl)
609a: cd e1 12     call $12E1
609d: 32 b9 71     ld   ($71B9),a
60a0: cd 0d 15     call $150D
60a3: cd f5 14     call $14F5
60a6: 22 b7 71     ld   ($71B7),hl
60a9: cd a4 13     call $13A4
60ac: 3a b1 71     ld   a,($71B1)
60af: fe 04        cp   $04
60b1: c0           ret  nz
60b2: 21 e1 71     ld   hl,$71E1
60b5: 11 e2 71     ld   de,$71E2
60b8: 01 4d 00     ld   bc,$004D
60bb: 36 00        ld   (hl),$00
60bd: ed b0        ldir
60bf: c3 4e 69     jp   $694E
60c2: 21 af 71     ld   hl,$71AF
60c5: 3a d2 71     ld   a,($71D2)
60c8: b6           or   (hl)
60c9: 77           ld   (hl),a
60ca: c9           ret
60cb: 11 01 71     ld   de,$7101
60ce: 21 fe 70     ld   hl,$70FE
60d1: 3e 03        ld   a,$03
60d3: 08           ex   af,af'
60d4: 1a           ld   a,(de)
60d5: 96           sub  (hl)
60d6: 38 10        jr   c,$60E8
60d8: 12           ld   (de),a
60d9: 23           inc  hl
60da: 3a fd 70     ld   a,($70FD)
60dd: 86           add  a,(hl)
60de: 2b           dec  hl
60df: fe 09        cp   $09
60e1: 38 02        jr   c,$60E5
60e3: 3e 09        ld   a,$09
60e5: 32 fd 70     ld   ($70FD),a
60e8: 3a fd 70     ld   a,($70FD)
60eb: fe 09        cp   $09
60ed: 38 06        jr   c,$60F5
60ef: af           xor  a
60f0: 12           ld   (de),a
60f1: 3e 0c        ld   a,$0C
60f3: 18 02        jr   $60F7
60f5: 3e 0d        ld   a,$0D
60f7: d3 5a        out  ($5A),a
60f9: 3c           inc  a
60fa: 3c           inc  a
60fb: d3 5a        out  ($5A),a
60fd: 01 06 00     ld   bc,$0006
6100: 09           add  hl,bc
6101: eb           ex   de,hl
6102: 09           add  hl,bc
6103: eb           ex   de,hl
6104: 08           ex   af,af'
6105: 3d           dec  a
6106: 20 cb        jr   nz,$60D3
6108: c9           ret
6109: 3a fe 70     ld   a,($70FE)
610c: b7           or   a
610d: c8           ret  z
610e: 21 00 71     ld   hl,$7100
6111: db 58        in   a,($58)
6113: 0f           rrca
6114: 0f           rrca
6115: 0f           rrca
6116: 4f           ld   c,a
6117: 06 00        ld   b,$00
6119: cd 30 61     call $6130
611c: 21 06 71     ld   hl,$7106
611f: db 58        in   a,($58)
6121: 0f           rrca
6122: 0f           rrca
6123: 0f           rrca
6124: 0f           rrca
6125: 4f           ld   c,a
6126: cd 30 61     call $6130
6129: 21 0c 71     ld   hl,$710C
612c: db 58        in   a,($58)
612e: 4f           ld   c,a
612f: 04           inc  b
6130: 7e           ld   a,(hl)
6131: cb 19        rr   c
6133: 38 10        jr   c,$6145
6135: b7           or   a
6136: c8           ret  z
6137: 36 00        ld   (hl),$00
6139: 23           inc  hl
613a: 34           inc  (hl)
613b: 23           inc  hl
613c: 34           inc  (hl)
613d: 2b           dec  hl
613e: 2b           dec  hl
613f: 3e 01        ld   a,$01
6141: 32 00 c0     ld   ($C000),a
6144: c9           ret
6145: 3c           inc  a
6146: 05           dec  b
6147: 28 04        jr   z,$614D
6149: fe 20        cp   $20
614b: 28 02        jr   z,$614F
614d: 77           ld   (hl),a
614e: c9           ret
614f: cd 9b 05     call $059B
6152: cd c6 61     call $61C6
6155: 3e 5c        ld   a,$5C
6157: cd 02 08     call $0802
615a: c3 c6 00     jp   $00C6
615d: 0e 08        ld   c,$08
615f: 21 03 71     ld   hl,$7103
6162: cd 6a 61     call $616A
6165: 0e 0a        ld   c,$0A
6167: 21 09 71     ld   hl,$7109
616a: 7e           ld   a,(hl)
616b: b7           or   a
616c: 20 0d        jr   nz,$617B
616e: 2b           dec  hl
616f: 7e           ld   a,(hl)
6170: b7           or   a
6171: c8           ret  z
6172: 35           dec  (hl)
6173: 23           inc  hl
6174: 36 06        ld   (hl),$06
6176: 0c           inc  c
6177: 79           ld   a,c
6178: d3 5a        out  ($5A),a
617a: c9           ret
617b: 3d           dec  a
617c: 77           ld   (hl),a
617d: c8           ret  z
617e: fe 03        cp   $03
6180: c0           ret  nz
6181: 79           ld   a,c
6182: d3 5a        out  ($5A),a
6184: c9           ret
6185: 11 fe 70     ld   de,$70FE
6188: 21 b4 61     ld   hl,$61B4
618b: db 50        in   a,($50)
618d: 07           rlca
618e: 07           rlca
618f: 07           rlca
6190: 07           rlca
6191: cd a8 61     call $61A8
6194: 11 04 71     ld   de,$7104
6197: 21 bc 61     ld   hl,$61BC
619a: db 50        in   a,($50)
619c: 07           rlca
619d: 07           rlca
619e: cd a8 61     call $61A8
61a1: 11 0a 71     ld   de,$710A
61a4: 21 c4 61     ld   hl,$61C4
61a7: af           xor  a
61a8: e6 03        and  $03
61aa: 87           add  a,a
61ab: 4f           ld   c,a
61ac: 06 00        ld   b,$00
61ae: 09           add  hl,bc
61af: ed a0        ldi
61b1: ed a0        ldi
61b3: c9           ret
61b4: 01 01 02     ld   bc,$0201
61b7: 01 03 01     ld   bc,$0103
61ba: 04           inc  b
61bb: 01 01 02     ld   bc,$0201
61be: 01 03 01     ld   bc,$0103
61c1: 04           inc  b
61c2: 01 06 01     ld   bc,$0106
61c5: 01 cd 3f     ld   bc,$3FCD
61c8: 07           rlca
61c9: cd 59 07     call $0759
61cc: 11 00 00     ld   de,$0000
61cf: 21 00 00     ld   hl,$0000
61d2: 01 40 40     ld   bc,$4040
61d5: c5           push bc
61d6: e5           push hl
61d7: cd 4b 09     call $094B
61da: 2c           inc  l
61db: 0d           dec  c
61dc: 20 f9        jr   nz,$61D7
61de: e1           pop  hl
61df: 24           inc  h
61e0: c1           pop  bc
61e1: 10 f2        djnz $61D5
61e3: 11 0f f0     ld   de,$F00F
61e6: 21 00 00     ld   hl,$0000
61e9: 01 40 40     ld   bc,$4040
61ec: c5           push bc
61ed: e5           push hl
61ee: cd 32 09     call $0932
61f1: 2c           inc  l
61f2: 0d           dec  c
61f3: 20 f9        jr   nz,$61EE
61f5: e1           pop  hl
61f6: 24           inc  h
61f7: c1           pop  bc
61f8: 10 f2        djnz $61EC
61fa: c3 e8 06     jp   $06E8
61fd: ef           rst  $28
61fe: cd 2e 62     call $622E
6201: 20 26        jr   nz,$6229
6203: dd 6e 14     ld   l,(ix+$14)
6206: dd 66 15     ld   h,(ix+$15)
6209: 11 0a 00     ld   de,$000A
620c: 19           add  hl,de
620d: 7e           ld   a,(hl)
620e: fe ff        cp   $FF
6210: 20 11        jr   nz,$6223
6212: ef           rst  $28
6213: dd 5e 13     ld   e,(ix+$13)
6216: cb 23        sla  e
6218: 16 00        ld   d,$00
621a: 2a 12 84     ld   hl,($8412)
621d: 19           add  hl,de
621e: 7e           ld   a,(hl)
621f: 23           inc  hl
6220: 66           ld   h,(hl)
6221: 6f           ld   l,a
6222: af           xor  a
6223: dd 75 14     ld   (ix+$14),l
6226: dd 74 15     ld   (ix+$15),h
6229: 3e 00        ld   a,$00
622b: d3 70        out  ($70),a
622d: c9           ret
622e: dd cb 08 66  bit  4,(ix+$08)
6232: 20 2e        jr   nz,$6262
6234: dd cb 08 e6  set  4,(ix+$08)
6238: dd 6e 14     ld   l,(ix+$14)
623b: dd 66 15     ld   h,(ix+$15)
623e: 7e           ld   a,(hl)
623f: dd 77 18     ld   (ix+$18),a
6242: 23           inc  hl
6243: 7e           ld   a,(hl)
6244: dd 77 19     ld   (ix+$19),a
6247: 23           inc  hl
6248: 23           inc  hl
6249: 23           inc  hl
624a: 7e           ld   a,(hl)
624b: dd 77 16     ld   (ix+$16),a
624e: 23           inc  hl
624f: 7e           ld   a,(hl)
6250: dd 77 1a     ld   (ix+$1a),a
6253: 23           inc  hl
6254: 7e           ld   a,(hl)
6255: dd 77 1b     ld   (ix+$1b),a
6258: 23           inc  hl
6259: 23           inc  hl
625a: 23           inc  hl
625b: 7e           ld   a,(hl)
625c: dd 77 17     ld   (ix+$17),a
625f: c3 c2 62     jp   $62C2
6262: dd 7e 17     ld   a,(ix+$17)
6265: b7           or   a
6266: 28 22        jr   z,$628A
6268: dd 35 17     dec  (ix+$17)
626b: dd 5e 1a     ld   e,(ix+$1a)
626e: dd 56 1b     ld   d,(ix+$1b)
6271: dd 6e 06     ld   l,(ix+$06)
6274: dd 66 07     ld   h,(ix+$07)
6277: 19           add  hl,de
6278: dd 75 06     ld   (ix+$06),l
627b: dd 74 07     ld   (ix+$07),h
627e: 01 07 00     ld   bc,$0007
6281: cd ce 62     call $62CE
6284: dd 75 1a     ld   (ix+$1a),l
6287: dd 74 1b     ld   (ix+$1b),h
628a: dd 7e 16     ld   a,(ix+$16)
628d: b7           or   a
628e: 28 32        jr   z,$62C2
6290: dd 35 16     dec  (ix+$16)
6293: dd 5e 18     ld   e,(ix+$18)
6296: dd 56 19     ld   d,(ix+$19)
6299: dd 6e 04     ld   l,(ix+$04)
629c: dd 66 05     ld   h,(ix+$05)
629f: 19           add  hl,de
62a0: dd 75 04     ld   (ix+$04),l
62a3: dd 74 05     ld   (ix+$05),h
62a6: 01 02 00     ld   bc,$0002
62a9: cd ce 62     call $62CE
62ac: dd 75 18     ld   (ix+$18),l
62af: dd 74 19     ld   (ix+$19),h
62b2: 7a           ld   a,d
62b3: b3           or   e
62b4: 28 0c        jr   z,$62C2
62b6: cb 7a        bit  7,d
62b8: dd cb 03 86  res  0,(ix+$03)
62bc: 20 04        jr   nz,$62C2
62be: dd cb 03 c6  set  0,(ix+$03)
62c2: dd 7e 16     ld   a,(ix+$16)
62c5: dd b6 17     or   (ix+$17)
62c8: c0           ret  nz
62c9: dd cb 08 a6  res  4,(ix+$08)
62cd: c9           ret
62ce: dd 6e 14     ld   l,(ix+$14)
62d1: dd 66 15     ld   h,(ix+$15)
62d4: 09           add  hl,bc
62d5: 7e           ld   a,(hl)
62d6: 23           inc  hl
62d7: 66           ld   h,(hl)
62d8: 6f           ld   l,a
62d9: 19           add  hl,de
62da: c9           ret
62db: 21 2d 63     ld   hl,$632D
62de: dd 5e 1c     ld   e,(ix+$1c)
62e1: cb bb        res  7,e
62e3: 16 00        ld   d,$00
62e5: 19           add  hl,de
62e6: 19           add  hl,de
62e7: 7e           ld   a,(hl)
62e8: dd 77 0e     ld   (ix+$0e),a
62eb: 23           inc  hl
62ec: 7e           ld   a,(hl)
62ed: dd 77 10     ld   (ix+$10),a
62f0: e7           rst  $20
62f1: 38 07        jr   c,$62FA
62f3: 2a dd cb     ld   hl,($CBDD)
62f6: 1c           inc  e
62f7: 7e           ld   a,(hl)
62f8: c8           ret  z
62f9: dd 36 02 2d  ld   (ix+$02),$2D
62fd: c9           ret
62fe: dd 36 1b 02  ld   (ix+$1b),$02
6302: 3a d0 72     ld   a,($72D0)
6305: dd be 07     cp   (ix+$07)
6308: 38 04        jr   c,$630E
630a: dd 36 1b 01  ld   (ix+$1b),$01
630e: dd 5e 10     ld   e,(ix+$10)
6311: cd 2d 04     call $042D
6314: dd cb 08 76  bit  6,(ix+$08)
6318: c8           ret  z
6319: dd cb 08 b6  res  6,(ix+$08)
631d: 3a c9 72     ld   a,($72C9)
6320: fe 18        cp   $18
6322: d8           ret  c
6323: dd 6e 04     ld   l,(ix+$04)
6326: dd 66 05     ld   h,(ix+$05)
6329: 22 cd 72     ld   ($72CD),hl
632c: c9           ret
632d: 10 0e        djnz $633D
632f: 18 0f        jr   $6340
6331: 20 10        jr   nz,$6343
6333: 30 11        jr   nc,$6346
6335: 40           ld   b,b
6336: 12           ld   (de),a
6337: 3a bd 71     ld   a,($71BD)
633a: cb 67        bit  4,a
633c: cc 6f 31     call z,$316F
633f: 3a 8a 71     ld   a,($718A)
6342: fe 08        cp   $08
6344: cc 6f 31     call z,$316F
6347: e7           rst  $20
6348: c0           ret  nz
6349: 03           inc  bc
634a: 08           ex   af,af'
634b: dd 36 08 a0  ld   (ix+$08),$A0
634f: dd 36 10 60  ld   (ix+$10),$60
6353: dd 36 11 30  ld   (ix+$11),$30
6357: dd 36 12 00  ld   (ix+$12),$00
635b: 21 ad 71     ld   hl,$71AD
635e: cb 76        bit  6,(hl)
6360: c4 6f 31     call nz,$316F
6363: dd 7e 05     ld   a,(ix+$05)
6366: fe a0        cp   $A0
6368: 30 04        jr   nc,$636E
636a: dd cb 08 ae  res  5,(ix+$08)
636e: dd 7e 07     ld   a,(ix+$07)
6371: dd 6e 06     ld   l,(ix+$06)
6374: dd cb 12 46  bit  0,(ix+$12)
6378: c2 9f 63     jp   nz,$639F
637b: dd be 11     cp   (ix+$11)
637e: 38 18        jr   c,$6398
6380: 67           ld   h,a
6381: 11 80 00     ld   de,$0080
6384: dd cb 08 76  bit  6,(ix+$08)
6388: 28 03        jr   z,$638D
638a: 11 40 00     ld   de,$0040
638d: ed 52        sbc  hl,de
638f: dd 75 06     ld   (ix+$06),l
6392: dd 74 07     ld   (ix+$07),h
6395: c3 c2 63     jp   $63C2
6398: dd cb 12 c6  set  0,(ix+$12)
639c: c3 c2 63     jp   $63C2
639f: dd be 10     cp   (ix+$10)
63a2: 30 17        jr   nc,$63BB
63a4: 67           ld   h,a
63a5: 11 80 00     ld   de,$0080
63a8: dd cb 08 76  bit  6,(ix+$08)
63ac: 28 03        jr   z,$63B1
63ae: 11 40 00     ld   de,$0040
63b1: 19           add  hl,de
63b2: dd 75 06     ld   (ix+$06),l
63b5: dd 74 07     ld   (ix+$07),h
63b8: c3 c2 63     jp   $63C2
63bb: dd cb 12 86  res  0,(ix+$12)
63bf: c3 c2 63     jp   $63C2
63c2: dd 34 05     inc  (ix+$05)
63c5: 3a 11 71     ld   a,($7111)
63c8: e6 3f        and  $3F
63ca: 3e 12        ld   a,$12
63cc: cc 27 0b     call z,$0B27
63cf: 3a 11 71     ld   a,($7111)
63d2: 0f           rrca
63d3: 0f           rrca
63d4: e6 07        and  $07
63d6: 6f           ld   l,a
63d7: 26 00        ld   h,$00
63d9: 11 7e 64     ld   de,$647E
63dc: 19           add  hl,de
63dd: 5e           ld   e,(hl)
63de: cd 2d 04     call $042D
63e1: 2a c0 71     ld   hl,($71C0)
63e4: 11 84 0e     ld   de,$0E84
63e7: dd cb 08 76  bit  6,(ix+$08)
63eb: 28 10        jr   z,$63FD
63ed: dd 36 10 60  ld   (ix+$10),$60
63f1: dd 36 11 58  ld   (ix+$11),$58
63f5: ed 52        sbc  hl,de
63f7: d2 4c 64     jp   nc,$644C
63fa: c3 0a 64     jp   $640A
63fd: dd 36 10 50  ld   (ix+$10),$50
6401: dd 36 11 20  ld   (ix+$11),$20
6405: ed 52        sbc  hl,de
6407: d2 6e 64     jp   nc,$646E
640a: dd cb 08 46  bit  0,(ix+$08)
640e: c2 4c 64     jp   nz,$644C
6411: dd cb 08 76  bit  6,(ix+$08)
6415: c8           ret  z
6416: dd cb 08 b6  res  6,(ix+$08)
641a: dd cb 08 4e  bit  1,(ix+$08)
641e: 20 15        jr   nz,$6435
6420: 21 bd 71     ld   hl,$71BD
6423: cb a6        res  4,(hl)
6425: cd 0a 0d     call $0D0A
6428: dd cb 08 ce  set  1,(ix+$08)
642c: dd 6e 04     ld   l,(ix+$04)
642f: dd 66 05     ld   h,(ix+$05)
6432: 22 cd 72     ld   ($72CD),hl
6435: 11 10 00     ld   de,$0010
6438: 3a 11 71     ld   a,($7111)
643b: e6 3f        and  $3F
643d: cc e9 05     call z,$05E9
6440: 3a ad 72     ld   a,($72AD)
6443: cb 4f        bit  1,a
6445: 28 15        jr   z,$645C
6447: dd 36 08 01  ld   (ix+$08),$01
644b: c9           ret
644c: dd cb 08 be  res  7,(ix+$08)
6450: 3a d1 72     ld   a,($72D1)
6453: 0f           rrca
6454: d2 68 64     jp   nc,$6468
6457: dd 36 08 00  ld   (ix+$08),$00
645b: c9           ret
645c: dd 7e 06     ld   a,(ix+$06)
645f: e6 80        and  $80
6461: 6f           ld   l,a
6462: dd 66 07     ld   h,(ix+$07)
6465: 22 cf 72     ld   ($72CF),hl
6468: 3e 02        ld   a,$02
646a: 32 b0 72     ld   ($72B0),a
646d: c9           ret
646e: dd cb 08 be  res  7,(ix+$08)
6472: dd cb 08 46  bit  0,(ix+$08)
6476: c2 4c 64     jp   nz,$644C
6479: dd 36 08 00  ld   (ix+$08),$00
647d: c9           ret
647e: 3e 3f        ld   a,$3F
6480: 40           ld   b,b
6481: 41           ld   b,c
6482: 42           ld   b,d
6483: 41           ld   b,c
6484: 40           ld   b,b
6485: 3f           ccf
6486: fd 7e 05     ld   a,(iy+$05)
6489: 6f           ld   l,a
648a: fd 86 0b     add  a,(iy+$0b)
648d: 30 01        jr   nc,$6490
648f: 9f           sbc  a,a
6490: ba           cp   d
6491: 3f           ccf
6492: d0           ret  nc
6493: 7d           ld   a,l
6494: fd 96 0c     sub  (iy+$0c)
6497: 30 01        jr   nc,$649A
6499: af           xor  a
649a: bb           cp   e
649b: d0           ret  nc
649c: fd 7e 07     ld   a,(iy+$07)
649f: 6f           ld   l,a
64a0: fd 86 0d     add  a,(iy+$0d)
64a3: 30 01        jr   nc,$64A6
64a5: 9f           sbc  a,a
64a6: b8           cp   b
64a7: 3f           ccf
64a8: d0           ret  nc
64a9: 7d           ld   a,l
64aa: fd 96 0e     sub  (iy+$0e)
64ad: 30 01        jr   nc,$64B0
64af: af           xor  a
64b0: b9           cp   c
64b1: c9           ret
64b2: e5           push hl
64b3: 7c           ld   a,h
64b4: cb 25        sla  l
64b6: cb 25        sla  l
64b8: 1f           rra
64b9: cb 1d        rr   l
64bb: 1f           rra
64bc: cb 1d        rr   l
64be: d3 35        out  ($35),a
64c0: 7d           ld   a,l
64c1: d3 34        out  ($34),a
64c3: db 64        in   a,($64)
64c5: 08           ex   af,af'
64c6: db 65        in   a,($65)
64c8: 67           ld   h,a
64c9: 08           ex   af,af'
64ca: cb 3c        srl  h
64cc: 1f           rra
64cd: cb 3c        srl  h
64cf: 1f           rra
64d0: 21 b8 72     ld   hl,$72B8
64d3: be           cp   (hl)
64d4: e1           pop  hl
64d5: c9           ret
64d6: dd 21 c9 72  ld   ix,$72C9
64da: 3a d1 72     ld   a,($72D1)
64dd: b7           or   a
64de: f2 de 65     jp   p,$65DE
64e1: e6 c0        and  $C0
64e3: 32 d1 72     ld   ($72D1),a
64e6: 3a ce 72     ld   a,($72CE)
64e9: d6 06        sub  $06
64eb: 6f           ld   l,a
64ec: 3a d0 72     ld   a,($72D0)
64ef: d6 08        sub  $08
64f1: dd 66 06     ld   h,(ix+$06)
64f4: cb 14        rl   h
64f6: 17           rla
64f7: 67           ld   h,a
64f8: 3e f0        ld   a,$F0
64fa: 94           sub  h
64fb: 67           ld   h,a
64fc: cb 3c        srl  h
64fe: e5           push hl
64ff: 2c           inc  l
6500: 2c           inc  l
6501: 5d           ld   e,l
6502: e5           push hl
6503: 2a c2 71     ld   hl,($71C2)
6506: 4f           ld   c,a
6507: 06 00        ld   b,$00
6509: 09           add  hl,bc
650a: 7d           ld   a,l
650b: cb 3c        srl  h
650d: 1f           rra
650e: 1f           rra
650f: 1f           rra
6510: e6 3f        and  $3F
6512: e1           pop  hl
6513: 67           ld   h,a
6514: 3a c1 71     ld   a,($71C1)
6517: 4f           ld   c,a
6518: 3a c0 71     ld   a,($71C0)
651b: cb 39        srl  c
651d: 1f           rra
651e: 85           add  a,l
651f: 1f           rra
6520: 1f           rra
6521: e6 3f        and  $3F
6523: 6f           ld   l,a
6524: eb           ex   de,hl
6525: 3a d0 72     ld   a,($72D0)
6528: dd 86 0d     add  a,(ix+$0d)
652b: 67           ld   h,a
652c: 3e 78        ld   a,$78
652e: 94           sub  h
652f: 67           ld   h,a
6530: cd d6 08     call $08D6
6533: cd b2 64     call $64B2
6536: 38 04        jr   c,$653C
6538: dd cb 08 ce  set  1,(ix+$08)
653c: eb           ex   de,hl
653d: cd b2 64     call $64B2
6540: 38 04        jr   c,$6546
6542: dd cb 08 c6  set  0,(ix+$08)
6546: eb           ex   de,hl
6547: 2c           inc  l
6548: 2c           inc  l
6549: cd b2 64     call $64B2
654c: 38 04        jr   c,$6552
654e: dd cb 08 ce  set  1,(ix+$08)
6552: eb           ex   de,hl
6553: 2c           inc  l
6554: 2c           inc  l
6555: cd b2 64     call $64B2
6558: 38 04        jr   c,$655E
655a: dd cb 08 c6  set  0,(ix+$08)
655e: e1           pop  hl
655f: 25           dec  h
6560: 54           ld   d,h
6561: cd d6 08     call $08D6
6564: eb           ex   de,hl
6565: 3a ce 72     ld   a,($72CE)
6568: c6 06        add  a,$06
656a: 6f           ld   l,a
656b: cd d6 08     call $08D6
656e: 3a d6 72     ld   a,($72D6)
6571: c6 06        add  a,$06
6573: 0f           rrca
6574: 0f           rrca
6575: e6 3f        and  $3F
6577: 47           ld   b,a
6578: cd b2 64     call $64B2
657b: 38 04        jr   c,$6581
657d: dd cb 08 d6  set  2,(ix+$08)
6581: eb           ex   de,hl
6582: cd b2 64     call $64B2
6585: 38 04        jr   c,$658B
6587: dd cb 08 de  set  3,(ix+$08)
658b: eb           ex   de,hl
658c: 25           dec  h
658d: cd b2 64     call $64B2
6590: 38 04        jr   c,$6596
6592: dd cb 08 d6  set  2,(ix+$08)
6596: eb           ex   de,hl
6597: 25           dec  h
6598: cd b2 64     call $64B2
659b: 38 04        jr   c,$65A1
659d: dd cb 08 de  set  3,(ix+$08)
65a1: eb           ex   de,hl
65a2: 10 e8        djnz $658C
65a4: 3a d1 72     ld   a,($72D1)
65a7: e6 c0        and  $C0
65a9: fe 80        cp   $80
65ab: c2 de 65     jp   nz,$65DE
65ae: fd 21 e9 72  ld   iy,$72E9
65b2: 11 20 00     ld   de,$0020
65b5: 06 0c        ld   b,$0C
65b7: cd 01 66     call $6601
65ba: fd 21 91 78  ld   iy,$7891
65be: 11 10 00     ld   de,$0010
65c1: 06 05        ld   b,$05
65c3: cd 29 66     call $6629
65c6: fd 21 31 75  ld   iy,$7531
65ca: 11 20 00     ld   de,$0020
65cd: 06 0c        ld   b,$0C
65cf: cd 73 66     call $6673
65d2: fd 21 f1 75  ld   iy,$75F1
65d6: 11 20 00     ld   de,$0020
65d9: 06 15        ld   b,$15
65db: cd 48 66     call $6648
65de: dd 21 69 74  ld   ix,$7469
65e2: 0e 0a        ld   c,$0A
65e4: fd 21 e9 72  ld   iy,$72E9
65e8: 06 0c        ld   b,$0C
65ea: 11 20 00     ld   de,$0020
65ed: dd 7e 08     ld   a,(ix+$08)
65f0: e6 c0        and  $C0
65f2: fe 80        cp   $80
65f4: cc 01 66     call z,$6601
65f7: 0d           dec  c
65f8: c8           ret  z
65f9: 11 14 00     ld   de,$0014
65fc: dd 19        add  ix,de
65fe: c3 e4 65     jp   $65E4
6601: d9           exx
6602: dd 7e 05     ld   a,(ix+$05)
6605: 4f           ld   c,a
6606: dd 86 0b     add  a,(ix+$0b)
6609: 30 01        jr   nc,$660C
660b: 9f           sbc  a,a
660c: 5f           ld   e,a
660d: 79           ld   a,c
660e: dd 96 0c     sub  (ix+$0c)
6611: 30 01        jr   nc,$6614
6613: af           xor  a
6614: 57           ld   d,a
6615: dd 7e 07     ld   a,(ix+$07)
6618: 47           ld   b,a
6619: dd 86 0d     add  a,(ix+$0d)
661c: 30 01        jr   nc,$661F
661e: 9f           sbc  a,a
661f: 4f           ld   c,a
6620: 78           ld   a,b
6621: dd 96 0e     sub  (ix+$0e)
6624: 30 01        jr   nc,$6627
6626: af           xor  a
6627: 47           ld   b,a
6628: d9           exx
6629: d9           exx
662a: fd 7e 08     ld   a,(iy+$08)
662d: e6 c0        and  $C0
662f: fe 80        cp   $80
6631: 20 0f        jr   nz,$6642
6633: cd 86 64     call $6486
6636: 30 0a        jr   nc,$6642
6638: dd cb 08 f6  set  6,(ix+$08)
663c: fd cb 08 f6  set  6,(iy+$08)
6640: d9           exx
6641: c9           ret
6642: d9           exx
6643: fd 19        add  iy,de
6645: 10 e2        djnz $6629
6647: c9           ret
6648: d9           exx
6649: fd cb 08 7e  bit  7,(iy+$08)
664d: 28 1e        jr   z,$666D
664f: cd 86 64     call $6486
6652: 30 19        jr   nc,$666D
6654: fd cb 08 f6  set  6,(iy+$08)
6658: fd 7e 1b     ld   a,(iy+$1b)
665b: dd cb 08 6e  bit  5,(ix+$08)
665f: 28 05        jr   z,$6666
6661: dd be 09     cp   (ix+$09)
6664: 30 07        jr   nc,$666D
6666: dd 77 09     ld   (ix+$09),a
6669: dd cb 08 ee  set  5,(ix+$08)
666d: d9           exx
666e: fd 19        add  iy,de
6670: 10 d6        djnz $6648
6672: c9           ret
6673: d9           exx
6674: fd 7e 08     ld   a,(iy+$08)
6677: e6 c0        and  $C0
6679: fe 80        cp   $80
667b: 20 0b        jr   nz,$6688
667d: cd 86 64     call $6486
6680: 30 06        jr   nc,$6688
6682: fd cb 08 f6  set  6,(iy+$08)
6686: d9           exx
6687: c9           ret
6688: d9           exx
6689: fd 19        add  iy,de
668b: 10 e6        djnz $6673
668d: c9           ret
668e: 00           nop
668f: 00           nop
6690: 00           nop
6691: bb           cp   e
6692: 66           ld   h,(hl)
6693: 30 00        jr   nc,$6695
6695: 40           ld   b,b
6696: 80           add  a,b
6697: 03           inc  bc
6698: 3c           inc  a
6699: 08           ex   af,af'
669a: 00           nop
669b: 78           ld   a,b
669c: 00           nop
669d: 60           ld   h,b
669e: 80           add  a,b
669f: 00           nop
66a0: 00           nop
66a1: 08           ex   af,af'
66a2: 08           ex   af,af'
66a3: 08           ex   af,af'
66a4: 08           ex   af,af'
66a5: 09           add  hl,bc
66a6: 64           ld   h,h
66a7: 00           nop
66a8: 00           nop
66a9: 54           ld   d,h
66aa: 52           ld   d,d
66ab: 9c           sbc  a,h
66ac: 03           inc  bc
66ad: 3d           dec  a
66ae: 08           ex   af,af'
66af: 00           nop
66b0: 78           ld   a,b
66b1: 00           nop
66b2: 50           ld   d,b
66b3: 80           add  a,b
66b4: 00           nop
66b5: 00           nop
66b6: 10 10        djnz $66C8
66b8: 08           ex   af,af'
66b9: 1c           inc  e
66ba: 00           nop
66bb: 04           inc  b
66bc: 04           inc  b
66bd: 80           add  a,b
66be: 20 05        jr   nz,$66C5
66c0: 01 80 18     ld   bc,$1880
66c3: 02           ld   (bc),a
66c4: 04           inc  b
66c5: 02           ld   (bc),a
66c6: 80           add  a,b
66c7: 28 02        jr   z,$66CB
66c9: 03           inc  bc
66ca: 80           add  a,b
66cb: 28 05        jr   z,$66D2
66cd: 80           add  a,b
66ce: 10 04        djnz $66D4
66d0: 01 80 20     ld   bc,$2080
66d3: 05           dec  b
66d4: 03           inc  bc
66d5: 01 04 02     ld   bc,$0204
66d8: 80           add  a,b
66d9: 28 02        jr   z,$66DD
66db: 03           inc  bc
66dc: 80           add  a,b
66dd: 18 05        jr   $66E4
66df: 02           ld   (bc),a
66e0: 04           inc  b
66e1: 02           ld   (bc),a
66e2: 00           nop
66e3: 80           add  a,b
66e4: 7a           ld   a,d
66e5: 85           add  a,l
66e6: 7a           ld   a,d
66e7: 8b           adc  a,e
66e8: 7a           ld   a,d
66e9: 92           sub  d
66ea: 7a           ld   a,d
66eb: 9a           sbc  a,d
66ec: 7a           ld   a,d
66ed: a3           and  e
66ee: 7a           ld   a,d
66ef: ad           xor  l
66f0: 7a           ld   a,d
66f1: b8           cp   b
66f2: 7a           ld   a,d
66f3: c4 7a d1     call nz,$D17A
66f6: 7a           ld   a,d
66f7: 00           nop
66f8: 08           ex   af,af'
66f9: 02           ld   (bc),a
66fa: d1           pop  de
66fb: d2 00 00     jp   nc,$0000
66fe: 02           ld   (bc),a
66ff: d3 d4        out  ($D4),a
6701: 00           nop
6702: f8           ret  m
6703: 02           ld   (bc),a
6704: d5           push de
6705: d6 80        sub  $80
6707: fc 08 02     call m,$0208
670a: cb cc        set  1,h
670c: fc 00 02     call m,$0200
670f: cd ce fc     call $FCCE
6712: f8           ret  m
6713: 02           ld   (bc),a
6714: e3           ex   (sp),hl
6715: d0           ret  nc
6716: 82           add  a,d
6717: fc 08 02     call m,$0208
671a: e0           ret  po
671b: cc fc 00     call z,$00FC
671e: 02           ld   (bc),a
671f: e1           pop  hl
6720: e2 fc f8     jp   po,$F8FC
6723: 02           ld   (bc),a
6724: e3           ex   (sp),hl
6725: e4 82 fc     call po,$FC82
6728: 08           ex   af,af'
6729: 02           ld   (bc),a
672a: d7           rst  $10
672b: cc fc 00     call z,$00FC
672e: 02           ld   (bc),a
672f: d8           ret  c
6730: d9           exx
6731: fc f8 02     call m,$02F8
6734: da db 82     jp   c,$82DB
6737: fc 08 02     call m,$0208
673a: e5           push hl
673b: e6 fc        and  $FC
673d: 00           nop
673e: 02           ld   (bc),a
673f: e7           rst  $20
6740: e8           ret  pe
6741: fc f8 02     call m,$02F8
6744: e3           ex   (sp),hl
6745: e9           jp   (hl)
6746: 82           add  a,d
6747: fc 08 02     call m,$0208
674a: ea cc f4     jp   pe,$F4CC
674d: 00           nop
674e: 03           inc  bc
674f: ef           rst  $28
6750: f0           ret  p
6751: ce ec        adc  a,$EC
6753: fc 01 ee     call m,$EE01
6756: fc f8 02     call m,$02F8
6759: cf           rst  $08
675a: d0           ret  nc
675b: 80           add  a,b
675c: fc 08 02     call m,$0208
675f: ea cc ec     jp   pe,$ECCC
6762: 00           nop
6763: 04           inc  b
6764: eb           ex   de,hl
6765: ec ed ce     call pe,$CEED
6768: fc f8 02     call m,$02F8
676b: cf           rst  $08
676c: d0           ret  nc
676d: 80           add  a,b
676e: 00           nop
676f: 00           nop
6770: 00           nop
6771: ff           rst  $38
6772: 00           nop
6773: 00           nop
6774: 00           nop
6775: ff           rst  $38
6776: 00           nop
6777: 00           nop
6778: ff           rst  $38
6779: 00           nop
677a: 00           nop
677b: ff           rst  $38
677c: 00           nop
677d: ff           rst  $38
677e: 00           nop
677f: ff           rst  $38
6780: ff           rst  $38
6781: ff           rst  $38
6782: fe ff        cp   $FF
6784: ff           rst  $38
6785: fe ff        cp   $FF
6787: ff           rst  $38
6788: fe ff        cp   $FF
678a: fe ff        cp   $FF
678c: fe fe        cp   $FE
678e: d9           exx
678f: c3 ad 97     jp   $97AD
6792: 3f           ccf
6793: 55           ld   d,l
6794: 6b           ld   l,e
6795: 81           add  a,c
6796: ce b8        adc  a,$B8
6798: a2           and  d
6799: 8c           adc  a,h
679a: 34           inc  (hl)
679b: 4a           ld   c,d
679c: 60           ld   h,b
679d: 76           halt
679e: a2           and  d
679f: 67           ld   h,a
67a0: b4           or   h
67a1: 67           ld   h,a
67a2: fc 0c 02     call m,$020C
67a5: 1c           inc  e
67a6: 1d           dec  e
67a7: f8           ret  m
67a8: 04           inc  b
67a9: 03           inc  bc
67aa: 1e 1f        ld   e,$1F
67ac: 20 f8        jr   nz,$67A6
67ae: fc 03 21     call m,$2103
67b1: 22 23 80     ld   ($8023),hl
67b4: fc 0c 02     call m,$020C
67b7: 24           inc  h
67b8: 25           dec  h
67b9: f8           ret  m
67ba: 04           inc  b
67bb: 03           inc  bc
67bc: 26 27        ld   h,$27
67be: 28 f8        jr   z,$67B8
67c0: fc 03 29     call m,$2903
67c3: 2a 2b 80     ld   hl,($802B)
67c6: d6 67        sub  $67
67c8: e3           ex   (sp),hl
67c9: 67           ld   h,a
67ca: f0           ret  p
67cb: 67           ld   h,a
67cc: fd 67        ld   iyh,a
67ce: 04           inc  b
67cf: 68           ld   l,b
67d0: 0b           dec  bc
67d1: 68           ld   l,b
67d2: 12           ld   (de),a
67d3: 68           ld   l,b
67d4: 19           add  hl,de
67d5: 68           ld   l,b
67d6: 00           nop
67d7: 00           nop
67d8: 01 d0 00     ld   bc,$00D0
67db: f8           ret  m
67dc: 01 d1 00     ld   bc,$00D1
67df: f0           ret  p
67e0: 01 d2 80     ld   bc,$80D2
67e3: 00           nop
67e4: 00           nop
67e5: 01 d3 00     ld   bc,$00D3
67e8: f8           ret  m
67e9: 01 d4 00     ld   bc,$00D4
67ec: f0           ret  p
67ed: 01 d5 80     ld   bc,$80D5
67f0: 00           nop
67f1: 00           nop
67f2: 01 d6 00     ld   bc,$00D6
67f5: f8           ret  m
67f6: 01 d7 00     ld   bc,$00D7
67f9: f0           ret  p
67fa: 01 d8 80     ld   bc,$80D8
67fd: f8           ret  m
67fe: 00           nop
67ff: 03           inc  bc
6800: d9           exx
6801: da db 80     jp   c,$80DB
6804: f8           ret  m
6805: 00           nop
6806: 03           inc  bc
6807: dc dd de     call c,$DEDD
680a: 80           add  a,b
680b: f8           ret  m
680c: 00           nop
680d: 03           inc  bc
680e: df           rst  $18
680f: e0           ret  po
6810: e1           pop  hl
6811: 80           add  a,b
6812: f8           ret  m
6813: 00           nop
6814: 03           inc  bc
6815: e2 e3 e4     jp   po,$E4E3
6818: 80           add  a,b
6819: f8           ret  m
681a: 00           nop
681b: 03           inc  bc
681c: e5           push hl
681d: e6 e7        and  $E7
681f: 80           add  a,b
6820: 45           ld   b,l
6821: 46           ld   b,(hl)
6822: 45           ld   b,l
6823: 44           ld   b,h
6824: 28 68        jr   z,$688E
6826: 31 68 00     ld   sp,$0068
6829: 04           inc  b
682a: 01 3e 00     ld   bc,$003E
682d: fc 01 3f     call m,$3F01
6830: 80           add  a,b
6831: 00           nop
6832: 04           inc  b
6833: 01 98 00     ld   bc,$0098
6836: fc 01 99     call m,$9901
6839: 80           add  a,b
683a: 42           ld   b,d
683b: 68           ld   l,b
683c: 4f           ld   c,a
683d: 68           ld   l,b
683e: 5c           ld   e,h
683f: 68           ld   l,b
6840: 4f           ld   c,a
6841: 68           ld   l,b
6842: f8           ret  m
6843: 04           inc  b
6844: 03           inc  bc
6845: 5c           ld   e,h
6846: 5d           ld   e,l
6847: 5e           ld   e,(hl)
6848: f8           ret  m
6849: fc 03 5f     call m,$5F03
684c: 60           ld   h,b
684d: 61           ld   h,c
684e: 80           add  a,b
684f: f8           ret  m
6850: 04           inc  b
6851: 03           inc  bc
6852: 62           ld   h,d
6853: 63           ld   h,e
6854: 64           ld   h,h
6855: f8           ret  m
6856: fc 03 65     call m,$6503
6859: 66           ld   h,(hl)
685a: 67           ld   h,a
685b: 80           add  a,b
685c: f8           ret  m
685d: 04           inc  b
685e: 03           inc  bc
685f: 68           ld   l,b
6860: 69           ld   l,c
6861: 6a           ld   l,d
6862: f8           ret  m
6863: fc 03 6b     call m,$6B03
6866: 6c           ld   l,h
6867: 6d           ld   l,l
6868: 80           add  a,b
6869: 02           ld   (bc),a
686a: 03           inc  bc
686b: 02           ld   (bc),a
686c: 03           inc  bc
686d: 02           ld   (bc),a
686e: 02           ld   (bc),a
686f: 02           ld   (bc),a
6870: 02           ld   (bc),a
6871: 01 02 01     ld   bc,$0102
6874: 01 01 01     ld   bc,$0101
6877: 01 01 01     ld   bc,$0101
687a: 01 00 01     ld   bc,$0100
687d: 00           nop
687e: 00           nop
687f: 00           nop
6880: 00           nop
6881: 00           nop
6882: 00           nop
6883: 00           nop
6884: 00           nop
6885: ff           rst  $38
6886: 00           nop
6887: ff           rst  $38
6888: ff           rst  $38
6889: ff           rst  $38
688a: ff           rst  $38
688b: ff           rst  $38
688c: ff           rst  $38
688d: ff           rst  $38
688e: ff           rst  $38
688f: fe ff        cp   $FF
6891: fe fe        cp   $FE
6893: fe fe        cp   $FE
6895: fd           db   $fd
6896: fe fd        cp   $FD
6898: fe 3a        cp   $3A
689a: b1           or   c
689b: 71           ld   (hl),c
689c: 87           add  a,a
689d: 5f           ld   e,a
689e: 16 00        ld   d,$00
68a0: 21 b6 68     ld   hl,$68B6
68a3: 19           add  hl,de
68a4: 5e           ld   e,(hl)
68a5: 23           inc  hl
68a6: 56           ld   d,(hl)
68a7: 1a           ld   a,(de)
68a8: fe ff        cp   $FF
68aa: c8           ret  z
68ab: d5           push de
68ac: 47           ld   b,a
68ad: 3e 30        ld   a,$30
68af: cd f9 05     call $05F9
68b2: d1           pop  de
68b3: 13           inc  de
68b4: 18 f1        jr   $68A7
68b6: c0           ret  nz
68b7: 68           ld   l,b
68b8: c3 68 c5     jp   $C568
68bb: 68           ld   l,b
68bc: c1           pop  bc
68bd: 68           ld   l,b
68be: c8           ret  z
68bf: 68           ld   l,b
68c0: ff           rst  $38
68c1: 02           ld   (bc),a
68c2: ff           rst  $38
68c3: 07           rlca
68c4: ff           rst  $38
68c5: 03           inc  bc
68c6: 05           dec  b
68c7: ff           rst  $38
68c8: ff           rst  $38
68c9: 0e 0a        ld   c,$0A
68cb: cd ec 68     call $68EC
68ce: 0e 0e        ld   c,$0E
68d0: 18 1a        jr   $68EC
68d2: 0e 00        ld   c,$00
68d4: 3a 11 71     ld   a,($7111)
68d7: cd e0 68     call $68E0
68da: 0e 02        ld   c,$02
68dc: 3a 11 71     ld   a,($7111)
68df: 0f           rrca
68e0: 0f           rrca
68e1: 0f           rrca
68e2: 0f           rrca
68e3: e6 01        and  $01
68e5: 3c           inc  a
68e6: 81           add  a,c
68e7: c3 74 0b     jp   $0B74
68ea: 0e 04        ld   c,$04
68ec: 3a 11 71     ld   a,($7111)
68ef: 0f           rrca
68f0: 0f           rrca
68f1: 0f           rrca
68f2: e6 03        and  $03
68f4: 3c           inc  a
68f5: 81           add  a,c
68f6: c3 74 0b     jp   $0B74
68f9: 0e 15        ld   c,$15
68fb: 3a 11 71     ld   a,($7111)
68fe: 18 e1        jr   $68E1
6900: 46           ld   b,(hl)
6901: 34           inc  (hl)
6902: 23           inc  hl
6903: 23           inc  hl
6904: 7e           ld   a,(hl)
6905: 87           add  a,a
6906: 4f           ld   c,a
6907: 21 3e 69     ld   hl,$693E
690a: 09           add  hl,bc
690b: 5e           ld   e,(hl)
690c: 23           inc  hl
690d: 56           ld   d,(hl)
690e: 3a 29 70     ld   a,($7029)
6911: e6 7f        and  $7F
6913: d6 30        sub  $30
6915: 87           add  a,a
6916: 87           add  a,a
6917: 87           add  a,a
6918: 87           add  a,a
6919: 4f           ld   c,a
691a: dd 21 e1 78  ld   ix,$78E1
691e: dd 09        add  ix,bc
6920: dd 22 2b 70  ld   ($702B),ix
6924: dd 73 0d     ld   (ix+$0d),e
6927: dd 72 0e     ld   (ix+$0e),d
692a: eb           ex   de,hl
692b: e9           jp   (hl)
692c: 21 2a 70     ld   hl,$702A
692f: 7e           ld   a,(hl)
6930: 0f           rrca
6931: 30 cd        jr   nc,$6900
6933: dd 2a 2b 70  ld   ix,($702B)
6937: dd 6e 0d     ld   l,(ix+$0d)
693a: dd 66 0e     ld   h,(ix+$0e)
693d: e9           jp   (hl)
693e: d1           pop  de
693f: 56           ld   d,(hl)
6940: 01 58 f9     ld   bc,$F958
6943: 68           ld   l,b
6944: d2 68 3f     jp   nc,$3F68
6947: 59           ld   e,c
6948: ea 68 8a     jp   pe,$8A68
694b: 41           ld   b,c
694c: c9           ret
694d: 68           ld   l,b
694e: ef           rst  $28
694f: 3a b1 71     ld   a,($71B1)
6952: 87           add  a,a
6953: 87           add  a,a
6954: 5f           ld   e,a
6955: 87           add  a,a
6956: 83           add  a,e
6957: 5f           ld   e,a
6958: 16 00        ld   d,$00
695a: 2a 28 84     ld   hl,($8428)
695d: 19           add  hl,de
695e: 5e           ld   e,(hl)
695f: 23           inc  hl
6960: 56           ld   d,(hl)
6961: 23           inc  hl
6962: ed 53 c0 71  ld   ($71C0),de
6966: 5e           ld   e,(hl)
6967: 23           inc  hl
6968: 56           ld   d,(hl)
6969: 23           inc  hl
696a: ed 53 c2 71  ld   ($71C2),de
696e: 5e           ld   e,(hl)
696f: 23           inc  hl
6970: 56           ld   d,(hl)
6971: 23           inc  hl
6972: ed 53 c4 71  ld   ($71C4),de
6976: 5e           ld   e,(hl)
6977: 23           inc  hl
6978: 56           ld   d,(hl)
6979: 23           inc  hl
697a: ed 53 c6 71  ld   ($71C6),de
697e: 7e           ld   a,(hl)
697f: 23           inc  hl
6980: 32 ca 71     ld   ($71CA),a
6983: 7e           ld   a,(hl)
6984: 23           inc  hl
6985: 32 cb 71     ld   ($71CB),a
6988: 5e           ld   e,(hl)
6989: 23           inc  hl
698a: 56           ld   d,(hl)
698b: ed 53 cc 71  ld   ($71CC),de
698f: f7           rst  $30
6990: c9           ret
6991: ef           rst  $28
6992: 2a d3 71     ld   hl,($71D3)
6995: cb 15        rl   l
6997: cb 14        rl   h
6999: 6c           ld   l,h
699a: 26 00        ld   h,$00
699c: cb 14        rl   h
699e: ed 5b c0 71  ld   de,($71C0)
69a2: 19           add  hl,de
69a3: 11 40 01     ld   de,$0140
69a6: af           xor  a
69a7: 3c           inc  a
69a8: ed 52        sbc  hl,de
69aa: 30 fb        jr   nc,$69A7
69ac: 3d           dec  a
69ad: 5f           ld   e,a
69ae: 16 00        ld   d,$00
69b0: 3a b1 71     ld   a,($71B1)
69b3: 4f           ld   c,a
69b4: 87           add  a,a
69b5: 81           add  a,c
69b6: 4f           ld   c,a
69b7: 42           ld   b,d
69b8: 2a 26 84     ld   hl,($8426)
69bb: 09           add  hl,bc
69bc: 7e           ld   a,(hl)
69bd: 23           inc  hl
69be: e5           push hl
69bf: cd 5e 08     call $085E
69c2: 7d           ld   a,l
69c3: ed 5b d5 71  ld   de,($71D5)
69c7: cb 13        rl   e
69c9: cb 12        rl   d
69cb: 5a           ld   e,d
69cc: 16 00        ld   d,$00
69ce: cb 12        rl   d
69d0: 21 ef 00     ld   hl,$00EF
69d3: b7           or   a
69d4: ed 52        sbc  hl,de
69d6: ed 5b c2 71  ld   de,($71C2)
69da: 19           add  hl,de
69db: 84           add  a,h
69dc: 4f           ld   c,a
69dd: 87           add  a,a
69de: 81           add  a,c
69df: 4f           ld   c,a
69e0: e1           pop  hl
69e1: 7e           ld   a,(hl)
69e2: 23           inc  hl
69e3: 66           ld   h,(hl)
69e4: 6f           ld   l,a
69e5: 09           add  hl,bc
69e6: 7e           ld   a,(hl)
69e7: 23           inc  hl
69e8: e5           push hl
69e9: f5           push af
69ea: e6 f0        and  $F0
69ec: 11 14 00     ld   de,$0014
69ef: cd 5e 08     call $085E
69f2: 22 c0 71     ld   ($71C0),hl
69f5: f1           pop  af
69f6: e6 0f        and  $0F
69f8: 11 00 01     ld   de,$0100
69fb: cd 5e 08     call $085E
69fe: 11 10 00     ld   de,$0010
6a01: 19           add  hl,de
6a02: 22 c2 71     ld   ($71C2),hl
6a05: e1           pop  hl
6a06: 1e 00        ld   e,$00
6a08: 56           ld   d,(hl)
6a09: 23           inc  hl
6a0a: ed 53 cd 72  ld   ($72CD),de
6a0e: 56           ld   d,(hl)
6a0f: ed 53 cf 72  ld   ($72CF),de
6a13: f7           rst  $30
6a14: c9           ret
6a15: 3e 01        ld   a,$01
6a17: 32 9b 71     ld   ($719B),a
6a1a: cd 82 6a     call $6A82
6a1d: db 58        in   a,($58)
6a1f: cb 6f        bit  5,a
6a21: 28 fa        jr   z,$6A1D
6a23: 21 00 00     ld   hl,$0000
6a26: 11 2d 00     ld   de,$002D
6a29: 01 28 20     ld   bc,$2028
6a2c: cd c7 06     call $06C7
6a2f: cd e0 6a     call $6AE0
6a32: db 58        in   a,($58)
6a34: 4f           ld   c,a
6a35: 3e 67        ld   a,$67
6a37: cd ef 6a     call $6AEF
6a3a: db 54        in   a,($54)
6a3c: 4f           ld   c,a
6a3d: 3e 77        ld   a,$77
6a3f: cd ef 6a     call $6AEF
6a42: db 56        in   a,($56)
6a44: 4f           ld   c,a
6a45: 3e 87        ld   a,$87
6a47: cd ef 6a     call $6AEF
6a4a: 21 0e 15     ld   hl,$150E
6a4d: db 50        in   a,($50)
6a4f: 4f           ld   c,a
6a50: cd 02 6b     call $6B02
6a53: 21 0e 16     ld   hl,$160E
6a56: db 52        in   a,($52)
6a58: 4f           ld   c,a
6a59: cd 02 6b     call $6B02
6a5c: db 58        in   a,($58)
6a5e: cb 6f        bit  5,a
6a60: 21 9b 71     ld   hl,$719B
6a63: 28 19        jr   z,$6A7E
6a65: cb 46        bit  0,(hl)
6a67: 20 17        jr   nz,$6A80
6a69: cb c6        set  0,(hl)
6a6b: cb 4e        bit  1,(hl)
6a6d: 20 06        jr   nz,$6A75
6a6f: cb ce        set  1,(hl)
6a71: 3e 21        ld   a,$21
6a73: 18 04        jr   $6A79
6a75: cb 8e        res  1,(hl)
6a77: 3e fe        ld   a,$FE
6a79: 32 00 c0     ld   ($C000),a
6a7c: 18 02        jr   $6A80
6a7e: cb 86        res  0,(hl)
6a80: 18 b0        jr   $6A32
6a82: 21 27 1f     ld   hl,$1F27
6a85: e5           push hl
6a86: cb 44        bit  0,h
6a88: 28 0a        jr   z,$6A94
6a8a: cb 45        bit  0,l
6a8c: 11 35 08     ld   de,$0835
6a8f: 28 0b        jr   z,$6A9C
6a91: 13           inc  de
6a92: 18 08        jr   $6A9C
6a94: cb 45        bit  0,l
6a96: 11 33 08     ld   de,$0833
6a99: 28 01        jr   z,$6A9C
6a9b: 13           inc  de
6a9c: cd 64 09     call $0964
6a9f: 7d           ld   a,l
6aa0: b7           or   a
6aa1: 28 03        jr   z,$6AA6
6aa3: 2d           dec  l
6aa4: 18 e0        jr   $6A86
6aa6: e1           pop  hl
6aa7: 7c           ld   a,h
6aa8: b7           or   a
6aa9: 28 03        jr   z,$6AAE
6aab: 25           dec  h
6aac: 18 d7        jr   $6A85
6aae: 21 0c 07     ld   hl,$070C
6ab1: 01 04 04     ld   bc,$0404
6ab4: ef           rst  $28
6ab5: dd 2a 52 84  ld   ix,($8452)
6ab9: c5           push bc
6aba: e5           push hl
6abb: c5           push bc
6abc: e5           push hl
6abd: 01 04 04     ld   bc,$0404
6ac0: dd 5e 00     ld   e,(ix+$00)
6ac3: dd 56 01     ld   d,(ix+$01)
6ac6: dd 23        inc  ix
6ac8: dd 23        inc  ix
6aca: cd c7 06     call $06C7
6acd: e1           pop  hl
6ace: 2c           inc  l
6acf: 2c           inc  l
6ad0: 2c           inc  l
6ad1: 2c           inc  l
6ad2: c1           pop  bc
6ad3: 0d           dec  c
6ad4: 20 e5        jr   nz,$6ABB
6ad6: e1           pop  hl
6ad7: 24           inc  h
6ad8: 24           inc  h
6ad9: 24           inc  h
6ada: 24           inc  h
6adb: c1           pop  bc
6adc: 10 db        djnz $6AB9
6ade: f7           rst  $30
6adf: c9           ret
6ae0: 3e 39        ld   a,$39
6ae2: 06 21        ld   b,$21
6ae4: c5           push bc
6ae5: f5           push af
6ae6: cd 02 08     call $0802
6ae9: f1           pop  af
6aea: 3c           inc  a
6aeb: c1           pop  bc
6aec: 10 f6        djnz $6AE4
6aee: c9           ret
6aef: 06 08        ld   b,$08
6af1: f5           push af
6af2: cb 09        rrc  c
6af4: c5           push bc
6af5: 38 01        jr   c,$6AF8
6af7: 3c           inc  a
6af8: cd 02 08     call $0802
6afb: c1           pop  bc
6afc: f1           pop  af
6afd: c6 02        add  a,$02
6aff: 10 f0        djnz $6AF1
6b01: c9           ret
6b02: 06 08        ld   b,$08
6b04: cb 09        rrc  c
6b06: 11 15 58     ld   de,$5815
6b09: 38 03        jr   c,$6B0E
6b0b: 11 11 48     ld   de,$4811
6b0e: cd 64 09     call $0964
6b11: 2c           inc  l
6b12: 10 f0        djnz $6B04
6b14: c9           ret
6b15: 02           ld   (bc),a
6b16: 04           inc  b
6b17: 06 08        ld   b,$08
6b19: 09           add  hl,bc
6b1a: 0a           ld   a,(bc)
6b1b: 0b           dec  bc
6b1c: 0c           inc  c
6b1d: 04           inc  b
6b1e: 08           ex   af,af'
6b1f: 0c           inc  c
6b20: 10 14        djnz $6B36
6b22: 18 1c        jr   $6B40
6b24: 20 10        jr   nz,$6B36
6b26: 14           inc  d
6b27: 18 1c        jr   $6B45
6b29: 20 24        jr   nz,$6B4F
6b2b: 28 30        jr   z,$6B5D
6b2d: 10 14        djnz $6B43
6b2f: 18 1c        jr   $6B4D
6b31: 20 24        jr   nz,$6B57
6b33: 28 30        jr   z,$6B65
6b35: 2a ba 71     ld   hl,($71BA)
6b38: 26 00        ld   h,$00
6b3a: 0e 10        ld   c,$10
6b3c: cd 71 08     call $0871
6b3f: db 52        in   a,($52)
6b41: e6 03        and  $03
6b43: 20 03        jr   nz,$6B48
6b45: 3c           inc  a
6b46: 18 05        jr   $6B4D
6b48: fe 01        cp   $01
6b4a: 20 01        jr   nz,$6B4D
6b4c: af           xor  a
6b4d: 85           add  a,l
6b4e: fe 08        cp   $08
6b50: 38 02        jr   c,$6B54
6b52: 3e 07        ld   a,$07
6b54: 6f           ld   l,a
6b55: 3a bb 71     ld   a,($71BB)
6b58: 87           add  a,a
6b59: 87           add  a,a
6b5a: 87           add  a,a
6b5b: 85           add  a,l
6b5c: 6f           ld   l,a
6b5d: ef           rst  $28
6b5e: ed 5b 48 84  ld   de,($8448)
6b62: 19           add  hl,de
6b63: 7e           ld   a,(hl)
6b64: 32 de 71     ld   ($71DE),a
6b67: f7           rst  $30
6b68: c9           ret
6b69: ef           rst  $28
6b6a: ed 4b 06 84  ld   bc,($8406)
6b6e: dd 6e 09     ld   l,(ix+$09)
6b71: 26 00        ld   h,$00
6b73: 54           ld   d,h
6b74: 29           add  hl,hl
6b75: dd 7e 0a     ld   a,(ix+$0a)
6b78: 87           add  a,a
6b79: 87           add  a,a
6b7a: 5f           ld   e,a
6b7b: 19           add  hl,de
6b7c: 09           add  hl,bc
6b7d: 4e           ld   c,(hl)
6b7e: 23           inc  hl
6b7f: 46           ld   b,(hl)
6b80: eb           ex   de,hl
6b81: dd 6e 04     ld   l,(ix+$04)
6b84: dd 66 05     ld   h,(ix+$05)
6b87: 09           add  hl,bc
6b88: dd 75 04     ld   (ix+$04),l
6b8b: dd 74 05     ld   (ix+$05),h
6b8e: eb           ex   de,hl
6b8f: 23           inc  hl
6b90: 4e           ld   c,(hl)
6b91: 23           inc  hl
6b92: 46           ld   b,(hl)
6b93: dd 6e 06     ld   l,(ix+$06)
6b96: dd 66 07     ld   h,(ix+$07)
6b99: 09           add  hl,bc
6b9a: dd 75 06     ld   (ix+$06),l
6b9d: dd 74 07     ld   (ix+$07),h
6ba0: f7           rst  $30
6ba1: c9           ret
6ba2: 21 ea 06     ld   hl,$06EA
6ba5: 18 2a        jr   $6BD1
6ba7: cd af 6b     call $6BAF
6baa: cd 0a 0d     call $0D0A
6bad: 18 46        jr   $6BF5
6baf: 21 2a 70     ld   hl,$702A
6bb2: cb 56        bit  2,(hl)
6bb4: 20 56        jr   nz,$6C0C
6bb6: dd cb 08 76  bit  6,(ix+$08)
6bba: 28 4e        jr   z,$6C0A
6bbc: dd cb 08 b6  res  6,(ix+$08)
6bc0: eb           ex   de,hl
6bc1: 21 bc 71     ld   hl,$71BC
6bc4: cb 46        bit  0,(hl)
6bc6: 20 42        jr   nz,$6C0A
6bc8: cb c6        set  0,(hl)
6bca: eb           ex   de,hl
6bcb: cb d6        set  2,(hl)
6bcd: c9           ret
6bce: 21 37 02     ld   hl,$0237
6bd1: e5           push hl
6bd2: cf           rst  $08
6bd3: 00           nop
6bd4: 00           nop
6bd5: 36 20        ld   (hl),$20
6bd7: 00           nop
6bd8: 04           inc  b
6bd9: 04           inc  b
6bda: 04           inc  b
6bdb: 04           inc  b
6bdc: e1           pop  hl
6bdd: dd 75 00     ld   (ix+$00),l
6be0: dd 74 01     ld   (ix+$01),h
6be3: dd 36 03 08  ld   (ix+$03),$08
6be7: dd 36 10 60  ld   (ix+$10),$60
6beb: c9           ret
6bec: cd fa 6b     call $6BFA
6bef: 11 30 00     ld   de,$0030
6bf2: cd d7 05     call $05D7
6bf5: 3e 0a        ld   a,$0A
6bf7: c3 27 0b     jp   $0B27
6bfa: 21 2a 70     ld   hl,$702A
6bfd: cb 56        bit  2,(hl)
6bff: 20 0b        jr   nz,$6C0C
6c01: dd cb 08 76  bit  6,(ix+$08)
6c05: 28 03        jr   z,$6C0A
6c07: cb d6        set  2,(hl)
6c09: c9           ret
6c0a: e1           pop  hl
6c0b: c9           ret
6c0c: e1           pop  hl
6c0d: dd 35 10     dec  (ix+$10)
6c10: 28 06        jr   z,$6C18
6c12: cd 69 6b     call $6B69
6c15: c3 fa 04     jp   $04FA
6c18: cd 7a 05     call $057A
6c1b: c3 db 54     jp   $54DB
6c1e: 21 36 02     ld   hl,$0236
6c21: 18 ae        jr   $6BD1
6c23: cd fa 6b     call $6BFA
6c26: 11 00 01     ld   de,$0100
6c29: cd e9 05     call $05E9
6c2c: 18 c7        jr   $6BF5
6c2e: 21 35 02     ld   hl,$0235
6c31: 18 9e        jr   $6BD1
6c33: cd fa 6b     call $6BFA
6c36: c3 98 13     jp   $1398
6c39: 21 e9 06     ld   hl,$06E9
6c3c: 18 93        jr   $6BD1
6c3e: cd fa 6b     call $6BFA
6c41: cd f5 6b     call $6BF5
6c44: 21 bc 72     ld   hl,$72BC
6c47: 7e           ld   a,(hl)
6c48: c6 30        add  a,$30
6c4a: 77           ld   (hl),a
6c4b: d6 60        sub  $60
6c4d: d8           ret  c
6c4e: 77           ld   (hl),a
6c4f: 23           inc  hl
6c50: 34           inc  (hl)
6c51: 3e cf        ld   a,$CF
6c53: 32 e3 72     ld   ($72E3),a
6c56: c9           ret
6c57: af           xor  a
6c58: d3 70        out  ($70),a
6c5a: 31 00 80     ld   sp,$8000
6c5d: 06 0a        ld   b,$0A
6c5f: 21 b4 6f     ld   hl,$6FB4
6c62: 7e           ld   a,(hl)
6c63: d3 00        out  ($00),a
6c65: 23           inc  hl
6c66: 7e           ld   a,(hl)
6c67: d3 02        out  ($02),a
6c69: 23           inc  hl
6c6a: 10 f6        djnz $6C62
6c6c: 3e 02        ld   a,$02
6c6e: d3 5c        out  ($5C),a
6c70: 3e 03        ld   a,$03
6c72: d3 5c        out  ($5C),a
6c74: 01 00 10     ld   bc,$1000
6c77: d9           exx
6c78: 01 00 70     ld   bc,$7000
6c7b: dd 21 82 6c  ld   ix,$6C82
6c7f: c3 22 6e     jp   $6E22
6c82: 06 5a        ld   b,$5A
6c84: c2 ec 6d     jp   nz,$6DEC
6c87: 21 00 70     ld   hl,$7000
6c8a: 11 01 70     ld   de,$7001
6c8d: 01 ff 0f     ld   bc,$0FFF
6c90: 36 00        ld   (hl),$00
6c92: ed b0        ldir
6c94: 3e 02        ld   a,$02
6c96: 32 cb 71     ld   ($71CB),a
6c99: 3e 01        ld   a,$01
6c9b: 32 00 70     ld   ($7000),a
6c9e: 3e 00        ld   a,$00
6ca0: d3 5c        out  ($5C),a
6ca2: 3e 01        ld   a,$01
6ca4: d3 5a        out  ($5A),a
6ca6: 3e 01        ld   a,$01
6ca8: d3 5c        out  ($5C),a
6caa: 21 02 70     ld   hl,$7002
6cad: 7e           ld   a,(hl)
6cae: b7           or   a
6caf: 20 fc        jr   nz,$6CAD
6cb1: 34           inc  (hl)
6cb2: 3e 0b        ld   a,$0B
6cb4: 32 04 70     ld   ($7004),a
6cb7: af           xor  a
6cb8: d3 5a        out  ($5A),a
6cba: 3c           inc  a
6cbb: d3 5a        out  ($5A),a
6cbd: 7e           ld   a,(hl)
6cbe: b7           or   a
6cbf: 20 fc        jr   nz,$6CBD
6cc1: 3a 1e 70     ld   a,($701E)
6cc4: fe c1        cp   $C1
6cc6: 06 a8        ld   b,$A8
6cc8: c2 ec 6d     jp   nz,$6DEC
6ccb: 01 00 08     ld   bc,$0800
6cce: d9           exx
6ccf: 01 00 c0     ld   bc,$C000
6cd2: dd 21 d9 6c  ld   ix,$6CD9
6cd6: c3 22 6e     jp   $6E22
6cd9: 06 60        ld   b,$60
6cdb: c2 ec 6d     jp   nz,$6DEC
6cde: 21 00 c0     ld   hl,$C000
6ce1: 11 01 c0     ld   de,$C001
6ce4: 01 ff 07     ld   bc,$07FF
6ce7: 36 00        ld   (hl),$00
6ce9: ed b0        ldir
6ceb: 21 02 c0     ld   hl,$C002
6cee: 36 aa        ld   (hl),$AA
6cf0: 3e 0c        ld   a,$0C
6cf2: d3 5c        out  ($5C),a
6cf4: 01 00 10     ld   bc,$1000
6cf7: d9           exx
6cf8: 01 00 a0     ld   bc,$A000
6cfb: dd 21 02 6d  ld   ix,$6D02
6cff: c3 22 6e     jp   $6E22
6d02: 06 5f        ld   b,$5F
6d04: c2 ec 6d     jp   nz,$6DEC
6d07: cd ca 0b     call $0BCA
6d0a: db 58        in   a,($58)
6d0c: 07           rlca
6d0d: 30 fb        jr   nc,$6D0A
6d0f: 01 00 10     ld   bc,$1000
6d12: d9           exx
6d13: 01 00 80     ld   bc,$8000
6d16: dd 21 1d 6d  ld   ix,$6D1D
6d1a: c3 25 6e     jp   $6E25
6d1d: 06 5e        ld   b,$5E
6d1f: c2 ec 6d     jp   nz,$6DEC
6d22: cd 9b 05     call $059B
6d25: db 54        in   a,($54)
6d27: cb 77        bit  6,a
6d29: 20 6d        jr   nz,$6D98
6d2b: 3e 09        ld   a,$09
6d2d: d3 5c        out  ($5C),a
6d2f: 01 3f 3f     ld   bc,$3F3F
6d32: dd 21 25 24  ld   ix,$2425
6d36: fd 21 63 62  ld   iy,$6263
6d3a: cd ee 6e     call $6EEE
6d3d: 06 63        ld   b,$63
6d3f: c2 ec 6d     jp   nz,$6DEC
6d42: 3e 08        ld   a,$08
6d44: d3 5c        out  ($5C),a
6d46: 01 3f 3f     ld   bc,$3F3F
6d49: dd 21 25 24  ld   ix,$2425
6d4d: fd 21 63 62  ld   iy,$6263
6d51: cd ee 6e     call $6EEE
6d54: 06 62        ld   b,$62
6d56: c2 ec 6d     jp   nz,$6DEC
6d59: 3e 0b        ld   a,$0B
6d5b: d3 5c        out  ($5C),a
6d5d: 01 3f 3f     ld   bc,$3F3F
6d60: dd 21 35 34  ld   ix,$3435
6d64: fd 21 65 64  ld   iy,$6465
6d68: cd ee 6e     call $6EEE
6d6b: 06 65        ld   b,$65
6d6d: c2 ec 6d     jp   nz,$6DEC
6d70: 3e 0a        ld   a,$0A
6d72: d3 5c        out  ($5C),a
6d74: 01 3f 3f     ld   bc,$3F3F
6d77: dd 21 35 34  ld   ix,$3435
6d7b: fd 21 65 64  ld   iy,$6465
6d7f: cd ee 6e     call $6EEE
6d82: 06 64        ld   b,$64
6d84: 20 66        jr   nz,$6DEC
6d86: 01 3f 1f     ld   bc,$1F3F
6d89: dd 21 15 14  ld   ix,$1415
6d8d: fd 21 61 60  ld   iy,$6061
6d91: cd ee 6e     call $6EEE
6d94: 06 66        ld   b,$66
6d96: 20 54        jr   nz,$6DEC
6d98: db 58        in   a,($58)
6d9a: 4f           ld   c,a
6d9b: 06 5b        ld   b,$5B
6d9d: cb 59        bit  3,c
6d9f: 20 4b        jr   nz,$6DEC
6da1: cb 61        bit  4,c
6da3: 20 47        jr   nz,$6DEC
6da5: cd c6 61     call $61C6
6da8: af           xor  a
6da9: dd 21 d1 6f  ld   ix,$6FD1
6dad: 01 02 a4     ld   bc,$A402
6db0: cd 0a 6e     call $6E0A
6db3: 0e 03        ld   c,$03
6db5: cd 0a 6e     call $6E0A
6db8: 20 32        jr   nz,$6DEC
6dba: dd 23        inc  ix
6dbc: 01 04 a5     ld   bc,$A504
6dbf: cd 0a 6e     call $6E0A
6dc2: 0e 05        ld   c,$05
6dc4: cd 0a 6e     call $6E0A
6dc7: 20 23        jr   nz,$6DEC
6dc9: dd 23        inc  ix
6dcb: 01 07 a6     ld   bc,$A607
6dce: cd 0a 6e     call $6E0A
6dd1: 20 19        jr   nz,$6DEC
6dd3: dd 23        inc  ix
6dd5: 01 00 a7     ld   bc,$A700
6dd8: 21 00 00     ld   hl,$0000
6ddb: 11 00 70     ld   de,$7000
6dde: cd 10 6e     call $6E10
6de1: 20 09        jr   nz,$6DEC
6de3: 3a 00 c0     ld   a,($C000)
6de6: 3c           inc  a
6de7: ca 4e 01     jp   z,$014E
6dea: 06 5d        ld   b,$5D
6dec: f5           push af
6ded: c5           push bc
6dee: cd e1 02     call $02E1
6df1: 3e 02        ld   a,$02
6df3: 32 cb 71     ld   ($71CB),a
6df6: cd ca 0b     call $0BCA
6df9: cd c6 61     call $61C6
6dfc: cd 9b 05     call $059B
6dff: af           xor  a
6e00: 32 9c 71     ld   ($719C),a
6e03: f1           pop  af
6e04: cd 02 08     call $0802
6e07: f1           pop  af
6e08: 18 fe        jr   $6E08
6e0a: 21 00 80     ld   hl,$8000
6e0d: 11 00 80     ld   de,$8000
6e10: 08           ex   af,af'
6e11: 79           ld   a,c
6e12: d3 70        out  ($70),a
6e14: 08           ex   af,af'
6e15: 86           add  a,(hl)
6e16: 23           inc  hl
6e17: 1b           dec  de
6e18: 4f           ld   c,a
6e19: 7a           ld   a,d
6e1a: b3           or   e
6e1b: 79           ld   a,c
6e1c: 20 f7        jr   nz,$6E15
6e1e: dd be 00     cp   (ix+$00)
6e21: c9           ret
6e22: af           xor  a
6e23: 18 0c        jr   $6E31
6e25: db 58        in   a,($58)
6e27: 07           rlca
6e28: 30 fb        jr   nc,$6E25
6e2a: db 58        in   a,($58)
6e2c: 07           rlca
6e2d: 38 fb        jr   c,$6E2A
6e2f: 3e 80        ld   a,$80
6e31: 5f           ld   e,a
6e32: 08           ex   af,af'
6e33: cb bb        res  7,e
6e35: fd 21 00 00  ld   iy,$0000
6e39: fd 09        add  iy,bc
6e3b: d9           exx
6e3c: 69           ld   l,c
6e3d: 60           ld   h,b
6e3e: 11 00 02     ld   de,$0200
6e41: d9           exx
6e42: 16 00        ld   d,$00
6e44: 21 c8 6f     ld   hl,$6FC8
6e47: 1c           inc  e
6e48: 7b           ld   a,e
6e49: fe 09        cp   $09
6e4b: 20 02        jr   nz,$6E4F
6e4d: 1e 00        ld   e,$00
6e4f: 19           add  hl,de
6e50: 7e           ld   a,(hl)
6e51: fd 77 01     ld   (iy+$01),a
6e54: 7b           ld   a,e
6e55: 1d           dec  e
6e56: 1c           inc  e
6e57: 20 04        jr   nz,$6E5D
6e59: 1e 08        ld   e,$08
6e5b: 18 01        jr   $6E5E
6e5d: 1d           dec  e
6e5e: 21 c8 6f     ld   hl,$6FC8
6e61: 19           add  hl,de
6e62: 5f           ld   e,a
6e63: 7e           ld   a,(hl)
6e64: fd 77 00     ld   (iy+$00),a
6e67: 1c           inc  e
6e68: 7b           ld   a,e
6e69: fe 09        cp   $09
6e6b: 20 02        jr   nz,$6E6F
6e6d: 1e 00        ld   e,$00
6e6f: fd 23        inc  iy
6e71: fd 23        inc  iy
6e73: d9           exx
6e74: 08           ex   af,af'
6e75: cb 7f        bit  7,a
6e77: 28 16        jr   z,$6E8F
6e79: 08           ex   af,af'
6e7a: 1b           dec  de
6e7b: 1b           dec  de
6e7c: 7a           ld   a,d
6e7d: b3           or   e
6e7e: 20 10        jr   nz,$6E90
6e80: db 58        in   a,($58)
6e82: 07           rlca
6e83: 30 fb        jr   nc,$6E80
6e85: db 58        in   a,($58)
6e87: 07           rlca
6e88: 38 fb        jr   c,$6E85
6e8a: 11 00 02     ld   de,$0200
6e8d: 18 01        jr   $6E90
6e8f: 08           ex   af,af'
6e90: 2b           dec  hl
6e91: 2b           dec  hl
6e92: 7c           ld   a,h
6e93: b5           or   l
6e94: d9           exx
6e95: 20 ab        jr   nz,$6E42
6e97: 08           ex   af,af'
6e98: 5f           ld   e,a
6e99: 08           ex   af,af'
6e9a: cb bb        res  7,e
6e9c: fd 21 00 00  ld   iy,$0000
6ea0: fd 09        add  iy,bc
6ea2: d9           exx
6ea3: 69           ld   l,c
6ea4: 60           ld   h,b
6ea5: 11 00 02     ld   de,$0200
6ea8: d9           exx
6ea9: 16 00        ld   d,$00
6eab: 21 c8 6f     ld   hl,$6FC8
6eae: 19           add  hl,de
6eaf: 7e           ld   a,(hl)
6eb0: fd be 00     cp   (iy+$00)
6eb3: 20 37        jr   nz,$6EEC
6eb5: 1c           inc  e
6eb6: 7b           ld   a,e
6eb7: fe 09        cp   $09
6eb9: 20 02        jr   nz,$6EBD
6ebb: 1e 00        ld   e,$00
6ebd: fd 23        inc  iy
6ebf: d9           exx
6ec0: 08           ex   af,af'
6ec1: cb 7f        bit  7,a
6ec3: 28 15        jr   z,$6EDA
6ec5: 08           ex   af,af'
6ec6: 1b           dec  de
6ec7: 7a           ld   a,d
6ec8: b3           or   e
6ec9: 20 10        jr   nz,$6EDB
6ecb: db 58        in   a,($58)
6ecd: 07           rlca
6ece: 30 fb        jr   nc,$6ECB
6ed0: db 58        in   a,($58)
6ed2: 07           rlca
6ed3: 38 fb        jr   c,$6ED0
6ed5: 11 00 02     ld   de,$0200
6ed8: 18 01        jr   $6EDB
6eda: 08           ex   af,af'
6edb: 2b           dec  hl
6edc: 7c           ld   a,h
6edd: b5           or   l
6ede: d9           exx
6edf: 20 c8        jr   nz,$6EA9
6ee1: 08           ex   af,af'
6ee2: 3c           inc  a
6ee3: 57           ld   d,a
6ee4: cb bf        res  7,a
6ee6: fe 09        cp   $09
6ee8: 7a           ld   a,d
6ee9: c2 31 6e     jp   nz,$6E31
6eec: dd e9        jp   (ix)
6eee: d9           exx
6eef: af           xor  a
6ef0: 5f           ld   e,a
6ef1: 08           ex   af,af'
6ef2: 21 00 00     ld   hl,$0000
6ef5: e5           push hl
6ef6: 26 00        ld   h,$00
6ef8: 6b           ld   l,e
6ef9: 01 c8 6f     ld   bc,$6FC8
6efc: 09           add  hl,bc
6efd: 7e           ld   a,(hl)
6efe: 57           ld   d,a
6eff: 1c           inc  e
6f00: 7b           ld   a,e
6f01: fe 09        cp   $09
6f03: 20 02        jr   nz,$6F07
6f05: 1e 00        ld   e,$00
6f07: 26 00        ld   h,$00
6f09: 6b           ld   l,e
6f0a: 09           add  hl,bc
6f0b: 1c           inc  e
6f0c: 7b           ld   a,e
6f0d: fe 09        cp   $09
6f0f: 20 02        jr   nz,$6F13
6f11: 1e 00        ld   e,$00
6f13: 7e           ld   a,(hl)
6f14: e1           pop  hl
6f15: d5           push de
6f16: e5           push hl
6f17: 5a           ld   e,d
6f18: 57           ld   d,a
6f19: cb 3c        srl  h
6f1b: 1f           rra
6f1c: cb 3c        srl  h
6f1e: 1f           rra
6f1f: e6 c0        and  $C0
6f21: b5           or   l
6f22: 6f           ld   l,a
6f23: dd e5        push ix
6f25: c1           pop  bc
6f26: ed 61        out  (c),h
6f28: 48           ld   c,b
6f29: ed 69        out  (c),l
6f2b: fd e5        push iy
6f2d: c1           pop  bc
6f2e: ed 51        out  (c),d
6f30: 48           ld   c,b
6f31: ed 59        out  (c),e
6f33: e1           pop  hl
6f34: d1           pop  de
6f35: 7c           ld   a,h
6f36: d9           exx
6f37: b8           cp   b
6f38: 28 04        jr   z,$6F3E
6f3a: d9           exx
6f3b: 24           inc  h
6f3c: 18 b7        jr   $6EF5
6f3e: 79           ld   a,c
6f3f: d9           exx
6f40: bd           cp   l
6f41: 28 05        jr   z,$6F48
6f43: 2c           inc  l
6f44: 26 00        ld   h,$00
6f46: 18 ad        jr   $6EF5
6f48: 08           ex   af,af'
6f49: 5f           ld   e,a
6f4a: 08           ex   af,af'
6f4b: 21 00 00     ld   hl,$0000
6f4e: e5           push hl
6f4f: 26 00        ld   h,$00
6f51: 6b           ld   l,e
6f52: 01 c8 6f     ld   bc,$6FC8
6f55: 09           add  hl,bc
6f56: 7e           ld   a,(hl)
6f57: 57           ld   d,a
6f58: 1c           inc  e
6f59: 7b           ld   a,e
6f5a: fe 09        cp   $09
6f5c: 20 02        jr   nz,$6F60
6f5e: 1e 00        ld   e,$00
6f60: 26 00        ld   h,$00
6f62: 6b           ld   l,e
6f63: 09           add  hl,bc
6f64: 1c           inc  e
6f65: 7b           ld   a,e
6f66: fe 09        cp   $09
6f68: 20 02        jr   nz,$6F6C
6f6a: 1e 00        ld   e,$00
6f6c: 7e           ld   a,(hl)
6f6d: e1           pop  hl
6f6e: d5           push de
6f6f: e5           push hl
6f70: 5a           ld   e,d
6f71: 57           ld   d,a
6f72: cb 3c        srl  h
6f74: 1f           rra
6f75: cb 3c        srl  h
6f77: 1f           rra
6f78: e6 c0        and  $C0
6f7a: b5           or   l
6f7b: 6f           ld   l,a
6f7c: dd e5        push ix
6f7e: c1           pop  bc
6f7f: ed 61        out  (c),h
6f81: 48           ld   c,b
6f82: ed 69        out  (c),l
6f84: fd e5        push iy
6f86: c1           pop  bc
6f87: 69           ld   l,c
6f88: 48           ld   c,b
6f89: ed 78        in   a,(c)
6f8b: bb           cp   e
6f8c: 20 06        jr   nz,$6F94
6f8e: 4d           ld   c,l
6f8f: ed 78        in   a,(c)
6f91: ba           cp   d
6f92: 28 03        jr   z,$6F97
6f94: e1           pop  hl
6f95: d1           pop  de
6f96: c9           ret
6f97: e1           pop  hl
6f98: d1           pop  de
6f99: 7c           ld   a,h
6f9a: d9           exx
6f9b: b8           cp   b
6f9c: 28 04        jr   z,$6FA2
6f9e: d9           exx
6f9f: 24           inc  h
6fa0: 18 ac        jr   $6F4E
6fa2: 79           ld   a,c
6fa3: d9           exx
6fa4: bd           cp   l
6fa5: 28 05        jr   z,$6FAC
6fa7: 2c           inc  l
6fa8: 26 00        ld   h,$00
6faa: 18 a2        jr   $6F4E
6fac: 08           ex   af,af'
6fad: 3c           inc  a
6fae: fe 09        cp   $09
6fb0: c2 f0 6e     jp   nz,$6EF0
6fb3: c9           ret
6fb4: 00           nop
6fb5: de 01        sbc  a,$01
6fb7: a0           and  b
6fb8: 02           ld   (bc),a
6fb9: b0           or   b
6fba: 03           inc  bc
6fbb: 8f           adc  a,a
6fbc: 04           inc  b
6fbd: 22 05 06     ld   ($0605),hl
6fc0: 06 1e        ld   b,$1E
6fc2: 07           rlca
6fc3: 1f           rra
6fc4: 08           ex   af,af'
6fc5: 00           nop
6fc6: 09           add  hl,bc
6fc7: 07           rlca
6fc8: 01 02 04     ld   bc,$0402
6fcb: 08           ex   af,af'
6fcc: 10 20        djnz $6FEE
6fce: 40           ld   b,b
6fcf: 80           add  a,b
6fd0: 01 81 d5     ld   bc,$D581
6fd3: 6e           ld   l,(hl)
6fd4: f1           pop  af
6fd5: 0f           rrca
6fd6: 02           ld   (bc),a
6fd7: 4a           ld   c,d
6fd8: b6           or   (hl)
6fd9: 02           ld   (bc),a
6fda: 7f           ld   a,a
6fdb: ff           rst  $38
6fdc: ff           rst  $38
6fdd: ff           rst  $38
6fde: bf           cp   a
6fdf: df           rst  $18
6fe0: 80           add  a,b
6fe1: 00           nop
6fe2: 08           ex   af,af'
6fe3: 61           ld   h,c
6fe4: 00           nop
6fe5: 40           ld   b,b
6fe6: 05           dec  b
6fe7: 00           nop
6fe8: ff           rst  $38
6fe9: ef           rst  $28
6fea: 7f           ld   a,a
6feb: ff           rst  $38
6fec: ff           rst  $38
6fed: fe ff        cp   $FF
6fef: 37           scf
6ff0: 00           nop
6ff1: 40           ld   b,b
6ff2: 80           add  a,b
6ff3: 44           ld   b,h
6ff4: 00           nop
6ff5: 00           nop
6ff6: 00           nop
6ff7: 0e ff        ld   c,$FF
6ff9: df           rst  $18
6ffa: 7f           ld   a,a
6ffb: ff           rst  $38
6ffc: 7f           ld   a,a
6ffd: ff           rst  $38
6ffe: fb           ei
6fff: ff           rst  $38
